"""Lean documents are closed after each check (open files kept the elaborated state in RAM: OOM).

No Lean needed: the session's transport is replaced by a recorder. Run: python3 -m unittest tests.test_lsp_close
"""

from __future__ import annotations

import os
import select
import signal
import threading
import unittest
from unittest.mock import patch

from proof_finder.lean_lsp import LeanLspSession
from proof_finder.runner import LeanRunner, load_runner_config

ERR = {"severity": 1, "message": "boom", "range": {"start": {"line": 0, "character": 0}, "end": {"line": 0, "character": 1}}}


class FakeSession(LeanLspSession):
    def __init__(self) -> None:  # no server process
        self.workspace_path = "/ws"
        self._state_lock = threading.Lock()
        self._docs = {}
        self.sent: list[tuple[str, dict]] = []
        self.diags: list[dict] = []

    alive = True

    def _send(self, payload: dict) -> None:
        self.sent.append((payload["method"], payload["params"]))

    def _request(self, method: str, params: dict, timeout: float = 30.0) -> dict:
        self.sent.append((method, params))
        if method == "textDocument/waitForDiagnostics":
            self._handle_message({"method": "textDocument/publishDiagnostics",
                                  "params": {"uri": params["uri"], "version": params["version"], "diagnostics": self.diags}})
        return {"result": {"goals": ["g"], "rendered": "g"}}

    def methods(self) -> list[str]:
        return [m.split("/")[-1] for m, _ in self.sent]


class CloseAfterCheckTest(unittest.TestCase):
    @unittest.skipUnless(hasattr(os, "pidfd_open"), "requires Linux pidfds")
    def test_close_kills_launcher_and_group_member(self) -> None:
        with patch.dict(os.environ, PROOF_FINDER_RUNNER_MODE="local", PROOF_FINDER_MEMORY_MAX="off"):
            proc = LeanRunner(load_runner_config()).spawn_bash("sleep 30 & echo $!; wait")
        with proc:
            session = object.__new__(LeanLspSession)
            session._proc, session._closed = proc, False
            child = int(proc.stdout.readline())
            self.assertNotEqual(child, proc.pid)
            self.assertEqual(os.getpgid(child), proc.pid)
            fd = os.pidfd_open(child)
            try:
                poll = select.poll()
                poll.register(fd, select.POLLIN)
                self.assertFalse(poll.poll(0))
                session.close()
                self.assertEqual(proc.returncode, -signal.SIGKILL)
                self.assertTrue(poll.poll(2000), "group member survived launcher shutdown")
            finally:
                os.close(fd)

    def test_check_closes_and_cache_survives_the_close(self) -> None:
        s = FakeSession()
        s.diags = [ERR]
        first = s.check_code("src/A.lean", "x")
        self.assertEqual(s.methods(), ["didOpen", "waitForDiagnostics", "didClose"])
        # The server clears a closed file's diagnostics; that must not wipe the cached result.
        s._handle_message({"method": "textDocument/publishDiagnostics", "params": {"uri": "file:///ws/src/A.lean", "diagnostics": []}})
        s.sent.clear()
        again = s.check_code("src/A.lean", "x")
        self.assertEqual(s.sent, [])
        self.assertEqual((again["error_count"], again["diagnostics"]), (first["error_count"], first["diagnostics"]))
        self.assertEqual(first["error_count"], 1)

    def test_changed_text_reopens_with_a_newer_version(self) -> None:
        s = FakeSession()
        s.check_code("src/A.lean", "x")
        s.sent.clear()
        s.diags = [ERR]
        self.assertEqual(s.check_code("src/A.lean", "y")["error_count"], 1)
        self.assertEqual(s.methods(), ["didOpen", "waitForDiagnostics", "didClose"])
        self.assertEqual(s.sent[0][1]["textDocument"]["version"], 2)

    def test_a_failed_check_is_closed_and_not_cached(self) -> None:
        s = FakeSession()
        s.check_code("src/A.lean", "x")
        ok = s._request
        s._request = lambda *a, **k: (_ for _ in ()).throw(RuntimeError("server died"))
        with self.assertRaises(RuntimeError):
            s.check_code("src/A.lean", "y")
        self.assertEqual(s.methods()[-1], "didClose")
        s._request = ok
        s.sent.clear()
        s.check_code("src/A.lean", "y")
        self.assertIn("waitForDiagnostics", s.methods())

    def test_goal_reopens_the_cached_text_and_closes_it(self) -> None:
        s = FakeSession()
        s.check_code("src/A.lean", "x")
        s.sent.clear()
        out = s.get_goal("src/A.lean", 1, 1)
        self.assertEqual(out["goals"], ["g"])
        self.assertEqual(s.methods(), ["didOpen", "waitForDiagnostics", "plainGoal", "plainTermGoal", "didClose"])
        self.assertEqual(s.sent[0][1]["textDocument"]["text"], "x")


if __name__ == "__main__":
    unittest.main()
