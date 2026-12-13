import hashlib
import io
import json
import sqlite3
import tempfile
import unittest
from contextlib import redirect_stderr
from pathlib import Path

import _util  # noqa: F401
from research.publish_proofs import archive, evidence, sources


class PublicationTest(unittest.TestCase):
    def test_only_local_receipt_evidence_authorizes_release(self):
        board = sqlite3.connect(':memory:')
        self.addCleanup(board.close)
        board.executescript('''
            CREATE TABLE swarms(id, cwd);
            CREATE TABLE posts(swarm, body);
            CREATE TABLE tasks(swarm, result);
            INSERT INTO swarms VALUES ('local','/project'), ('other','/elsewhere');
            INSERT INTO posts VALUES ('local','private-two verified 8'),
              ('other','private verified 8'), ('local','private'), ('local','first receipt 9');
            INSERT INTO tasks VALUES ('local','second comparator 10');
        ''')
        rows = list(evidence(board, '/project'))
        self.assertNotIn('private verified 8', rows)
        self.assertIn('second comparator 10', rows)
        ledger = sqlite3.connect(':memory:')
        self.addCleanup(ledger.close)
        ledger.executescript('''
            CREATE TABLE projects(id, workspace_path, challenge_sha256, theorem_names_json);
            CREATE TABLE verifications(project_id,id,mode,status,exit_code,challenge_sha256,
                solution_sha256,started_at,finished_at,kernels_json,log_path);
            INSERT INTO projects VALUES ('private','/never-read','','[]'), ('first','/none','','[]');
            INSERT INTO verifications VALUES ('private',8,'plain','accepted',0,'abcdef','1234',1,2,'[]',''),
              ('first',9,'plain','rejected',1,'abcdef','1234',1,2,'[]','');
        ''')
        self.assertEqual(set(archive(ledger, rows, Path('/none'), Path('/none'))), {'README.md'})
        # An unqualified name is insufficient; a scoped named root reaches the workspace gate.
        ledger.execute('UPDATE projects SET theorem_names_json=? WHERE id=?', ('[\"Local.root\"]', 'private'))
        unrelated = rows + ['private Other.Local.root']
        self.assertEqual(set(archive(ledger, unrelated, Path('/none'), Path('/none'))), {'README.md'})
        with self.assertRaisesRegex(ValueError, 'revision mismatch: private'):
            archive(ledger, rows + ['private Local.root'], Path('/none'), Path('/none'))

    def test_private_input_withholds_whole_project_but_not_other_exports(self):
        with tempfile.TemporaryDirectory() as folder, sqlite3.connect(':memory:') as db:
            root = Path(folder)
            db.executescript('''
                CREATE TABLE projects(id, workspace_path, challenge_sha256, theorem_names_json);
                CREATE TABLE verifications(project_id,id,mode,status,exit_code,challenge_sha256,
                    solution_sha256,started_at,finished_at,kernels_json,log_path);
            ''')
            for slug in ('held', 'next'):
                project = root / slug
                project.mkdir()
                data = b'-- see /tmp/local-note.lean\n' if slug == 'held' else b'import Mathlib\n'
                (project / 'Challenge.lean').write_bytes(data)
                lock = hashlib.sha256(data).hexdigest()
                db.execute('INSERT INTO projects VALUES (?, ?, ?, ?)',
                           (slug, str(project), lock, '["Chart.result"]'))
                db.execute("INSERT INTO verifications VALUES (?,1,'plain','accepted',0,?,?,1,2,'[]','')",
                           (slug, lock, lock))
            log = io.StringIO()
            with redirect_stderr(log):
                files = archive(db, ['held Chart.result'], root, root)
                self.assertEqual(set(files), {'README.md'})
                self.assertNotIn(b'held', files['README.md'])
                self.assertIn('held', log.getvalue())
                self.assertNotIn('/tmp/', log.getvalue())
                # The next project must still reach its own integrity checks.
                with self.assertRaisesRegex(ValueError, 'next/src/Main.lean'):
                    archive(db, ['held Chart.result', 'next Chart.result'], root, root)

    def test_import_closure_and_unsafe_inputs(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            (root / 'src/Lemmas').mkdir(parents=True)
            (root / 'Challenge.lean').write_text('import Mathlib\n')
            main = root / 'src/Main.lean'
            main.write_text('import Lemmas.Foo\n')
            (root / 'src/Statements.lean').write_text('import Mathlib\n')
            (root / 'src/Lemmas/Foo.lean').write_text('import Lemmas.Bar\n')
            (root / 'src/Lemmas/Scratch.lean').write_text('private')
            helper = root / 'src/Lemmas/Bar.lean'
            helper.write_text('import Mathlib\n')
            lock = hashlib.sha256((root / 'Challenge.lean').read_bytes()).hexdigest()
            solution = hashlib.sha256(main.read_bytes()).hexdigest()
            data = sources(root, lock, solution)
            self.assertIn('src/Lemmas/Bar.lean', data)
            self.assertNotIn('src/Lemmas/Scratch.lean', data)
            for bad in [('wrong', solution), (lock, 'wrong')]:
                with self.assertRaises(ValueError):
                    sources(root, *bad)
            helper.unlink()
            helper.symlink_to(root / 'Challenge.lean')
            with self.assertRaises(ValueError):
                sources(root, lock, solution)
            helper.unlink()
            helper.write_text('import Mathlib\n-- /home/private/notes\n')
            with self.assertRaises(ValueError):
                sources(root, lock, solution)
