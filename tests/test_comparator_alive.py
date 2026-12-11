"""A finished comparator is reported dead, so a stale 'running' verification can be retried.

The liveness probe greps for the log path; its own command-substitution subshell carries that path too and
used to count as a live comparator. Run: python3 -m unittest discover tests
"""

from __future__ import annotations

import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

import _util  # noqa: F401  (temp ledger before proof_finder import)
from proof_finder import lean_project, runner


class ComparatorAliveTest(unittest.TestCase):
    def setUp(self) -> None:
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.log = Path(self.tmp.name) / "comparator-paranoid-1-2.log"
        self.log.write_text("Build completed successfully.\n")
        self.runner = runner.LeanRunner(runner.RunnerConfig(mode="local"))

    def test_dead_comparator_is_reported_dead(self) -> None:
        dead = subprocess.Popen([sys.executable, "-c", "pass"])
        dead.wait()
        Path(f"{self.log}.pid").write_text(str(dead.pid))
        for _ in range(5):  # the false positive was a race the probe lost almost always
            self.assertIs(lean_project._is_comparator_alive(self.runner, str(self.log)), False)

    def test_live_comparator_is_reported_alive(self) -> None:
        live = subprocess.Popen([sys.executable, "-c", "import time; time.sleep(30)", str(self.log)])
        self.addCleanup(live.kill)
        self.assertIs(lean_project._is_comparator_alive(self.runner, str(self.log)), True)


if __name__ == "__main__":
    unittest.main()
