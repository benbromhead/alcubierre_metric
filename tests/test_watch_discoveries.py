import hashlib
import sqlite3
import subprocess
import tempfile
import unittest
from pathlib import Path

import _util  # noqa: F401  (repo imports)
from research.watch_discoveries import (archive_tree, board_items, changes, closeout_queue,
                                        interrupted_review, journal_text, proof_delta, readonly, review_commit,
                                        validate_closeout, verify_release)


class DiscoveryFeedTest(unittest.TestCase):
    def test_log_order_preserves_closeout_state_without_reviving_old_retries(self):
        with tempfile.TemporaryDirectory() as folder:
            logs = Path(folder)
            sha = 'a' * 64
            for name, state in [('20261213T210000Z.md', 'blocked'), ('044-old.md', 'open')]:
                (logs / name).write_text(f'<!-- closeout: chart {state} {sha} -->\nR8\n<!-- /closeout -->')
            self.assertEqual(closeout_queue({'chart': sha}, journal_text(logs), {}), [])

    def test_closeout_rotation_and_reopening(self):
        first = 'cauchy-chart-counterexamples'
        second = 'null-complete-bag'
        third = 'frw-classification'
        digest = 'a' * 64
        drafts = {s: digest for s in ('another', third, second, first)}
        ledger = ''
        for slug in (first, second, third, 'another'):
            self.assertEqual(closeout_queue(drafts, ledger, {})[0], slug)
            ledger += f'<!-- closeout: {slug} open {digest} -->\nR1: partial\n<!-- /closeout -->\n'
        self.assertEqual(closeout_queue(drafts, ledger, {})[0], first)
        held = ledger.replace(' open ', ' blocked ')
        self.assertEqual(closeout_queue(drafts, held + 'unrelated', {}), [])
        self.assertEqual(closeout_queue(drafts | {second: 'b' * 64}, held, {}), [second])
        self.assertEqual(closeout_queue(drafts, held, {f'{third}.review2.md': 'c' * 64}), [third])
        linked = held.replace('R1: partial', 'R1: post:123', 1)
        self.assertEqual(closeout_queue(drafts, linked, {'post:12': ['other']}), [])
        self.assertEqual(closeout_queue(drafts, linked, {'post:123': ['correction']}), [first])

    def test_revision_requires_new_digest_bound_reviews_and_disposition(self):
        old, new = 'a' * 64, 'b' * 64
        reports = {'paper.review2.md': f'<!-- review: correctness {new} -->',
                   'paper.review3.md': f'<!-- review: physics {new} -->'}
        entry = (f'<!-- closeout: paper open {new} -->\nR19a: corrected §1 from {old}\n'
                 + '\n'.join(f'{k} {hashlib.sha256(v.encode()).hexdigest()}' for k, v in reports.items())
                 + '\n<!-- /closeout -->')
        for invalid in ('', entry.replace(new, old), entry.replace('R19a', 'none')):
            with self.assertRaises(SystemExit):
                validate_closeout('paper', old, new, '', invalid, reports)
        with self.assertRaises(SystemExit):
            validate_closeout('paper', old, new, entry, entry, reports)
        stale = reports | {'paper.review3.md': f'<!-- review: physics {old} -->'}
        with self.assertRaises(SystemExit):
            validate_closeout('paper', old, new, '', entry, stale)
        with self.assertRaises(SystemExit):
            validate_closeout('paper', old, new, '', entry, {'paper.review2.md': reports['paper.review2.md']})
        validate_closeout('paper', old, new, '', entry, reports)
        partial = entry.replace('R19a:', '<!-- retry -->\nR19a: missing physics;')
        validate_closeout('paper', old, new, '', partial, {'paper.review2.md': reports['paper.review2.md']})
        with self.assertRaises(SystemExit):
            validate_closeout('paper', old, new, '', partial.replace(' open ', ' resolved '), {})
        # A partial recheck cannot be retired on the next turn by reusing the same draft hash.
        retired = f'<!-- closeout: paper blocked {new} -->\nR8: {new}, human required\n<!-- /closeout -->'
        with self.assertRaises(SystemExit):
            validate_closeout('paper', new, new, '', retired, {})

    def test_proof_drift_blocks_unchanged_or_wrong_mode(self):
        with tempfile.TemporaryDirectory() as folder:
            folder = Path(folder)
            (folder / 'README.md').write_text('index')
            expected = archive_tree(folder)
            self.assertEqual(proof_delta(expected, expected), [])
            self.assertEqual(proof_delta({}, expected), ['research/proofs/README.md'])
            with self.assertRaises(SystemExit):
                verify_release({}, expected)
            symlink = {path: entry.replace(b'100644', b'120000') for path, entry in expected.items()}
            with self.assertRaises(SystemExit):
                verify_release(symlink, expected)
            with self.assertRaises(SystemExit):
                proof_delta(expected, {})
            original = {'research/proofs/root/src/Main.lean': b'old'}
            with self.assertRaises(SystemExit):
                proof_delta(original, dict.fromkeys(original, b'new'))
            blob = subprocess.check_output(['git', 'hash-object', folder / 'README.md']).strip()
            self.assertEqual(expected['research/proofs/README.md'], b'100644 blob ' + blob)

    def test_only_the_exact_interrupted_review_can_resume(self):
        head = 'f' * 40
        message = f'DISCOVERY_SCAN_OK {head}\nUnexpected review commit ancestry or paths; refusing push'
        self.assertTrue(interrupted_review(message, head))
        self.assertFalse(interrupted_review(message, '0' * 40))
        self.assertFalse(interrupted_review(message.splitlines()[0], head))
        self.assertFalse(interrupted_review('quoted ' + message, head))

    def test_only_acknowledged_review_commits_are_publishable(self):
        sha = 'a' * 40
        self.assertEqual(review_commit(f'notes\nDISCOVERY_SCAN_OK {sha}\n'), sha)
        self.assertIsNone(review_commit('DISCOVERY_SCAN_OK unchanged'))
        for output in ('', 'DISCOVERY_SCAN_OK', 'DISCOVERY_SCAN_OK main',
                       f'DISCOVERY_SCAN_OK {sha}\nreview failed'):
            with self.assertRaises(SystemExit):
                review_commit(output)

    def test_late_flags_corrections_and_scope(self):
        db = sqlite3.connect(':memory:')
        self.addCleanup(db.close)
        db.executescript('''
            CREATE TABLE swarms(id, cwd, goal);
            CREATE TABLE posts(id, swarm, sender, body);
            CREATE TABLE post_flags(id, post);
            CREATE TABLE tasks(id, swarm, title, status, result, claimed_by);
            CREATE TABLE members(swarm, handle, role, model, session_id);
            INSERT INTO swarms VALUES ('local','/project','physics'), ('other','/other','unrelated');
            INSERT INTO posts VALUES (1,'local','a','old'), (2,'other','b','private'),
              (3,'other','swarm:local/a','outbound');
            INSERT INTO tasks VALUES (4,'local','proof','done','proved','a');
            INSERT INTO members VALUES ('local','a','worker','first','s1'),
              ('other','a','worker','private','s2');
        ''')
        self.assertEqual(dict(board_items(db, '/absent')), {})
        first = dict(board_items(db, '/project'))
        self.assertIn('post:3', first)
        self.assertEqual(first['member:local/a'], ['worker', 'first', 's1'])
        self.assertNotIn('member:other/a', first)
        db.execute("UPDATE members SET model='second' WHERE swarm='local'")
        switched = dict(board_items(db, '/project'))
        self.assertEqual(changes(first, switched), {'member:local/a': ['worker', 'second', 's1']})
        db.execute("UPDATE tasks SET claimed_by='b'")
        reassigned = dict(board_items(db, '/project'))
        self.assertEqual(changes(switched, reassigned)['task:4'][-1], 'b')
        self.assertNotIn('post:2', first)
        db.executescript('''
            INSERT INTO post_flags VALUES (1,1), (2,2);
            UPDATE tasks SET result='refuted' WHERE id=4;
        ''')
        second = dict(board_items(db, '/project'))
        delta = changes(reassigned, second)
        self.assertEqual(set(delta), {'flag:1', 'task:4'})
        self.assertIn('old', delta['flag:1'])
        self.assertIn('refuted', delta['task:4'])
        self.assertEqual(changes(second, second), {})
        self.assertEqual(changes({'paper': 'a'}, {'paper': 'b'}), {'paper': 'b'})

    def test_unavailable_ledger_is_not_initialized(self):
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / 'missing.db'
            with self.assertRaises(sqlite3.OperationalError):
                with readonly(path):
                    self.fail('missing database was opened')
            self.assertFalse(path.exists())
