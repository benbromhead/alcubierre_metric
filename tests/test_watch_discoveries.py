import sqlite3
import tempfile
import unittest
from pathlib import Path

import _util  # noqa: F401  (repo imports)
from research.watch_discoveries import board_items, changes, readonly


class DiscoveryFeedTest(unittest.TestCase):
    def test_late_flags_corrections_and_scope(self):
        db = sqlite3.connect(':memory:')
        self.addCleanup(db.close)
        db.executescript('''
            CREATE TABLE swarms(id, cwd, goal);
            CREATE TABLE posts(id, swarm, sender, body);
            CREATE TABLE post_flags(id, post);
            CREATE TABLE tasks(id, swarm, title, status, result);
            INSERT INTO swarms VALUES ('local','/project','physics'), ('other','/other','unrelated');
            INSERT INTO posts VALUES (1,'local','a','old'), (2,'other','b','private'),
              (3,'other','swarm:local/a','outbound');
            INSERT INTO tasks VALUES (4,'local','proof','done','proved');
        ''')
        self.assertEqual(dict(board_items(db, '/absent')), {})
        first = dict(board_items(db, '/project'))
        self.assertIn('post:3', first)
        self.assertNotIn('post:2', first)
        db.executescript('''
            INSERT INTO post_flags VALUES (1,1), (2,2);
            UPDATE tasks SET result='refuted' WHERE id=4;
        ''')
        second = dict(board_items(db, '/project'))
        delta = changes(first, second)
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
