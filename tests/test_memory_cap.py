"""Every runner command lands in one memory-capped systemd slice. Run: python3 -m unittest discover tests

Uses a throwaway slice so the cap under test never touches the shared one that live servers use.
"""

from __future__ import annotations

import os
import secrets
import subprocess
import unittest
from unittest import mock

import _util  # noqa: F401  (temp ledger before proof_finder import)
from proof_finder import runner

ALLOC = 'exec python3 -c "x = bytearray(int(\'$1\') << 20); print(\'ok\')"'


SIGKILLED = -9  # Popen's return code for a process the kernel OOM-killed

def tearDownModule() -> None:
    subprocess.run(["systemctl", "--user", "revert", "pftestprobe.slice"], capture_output=True)


@unittest.skipUnless(runner._memory_scope("1G", "pftestprobe.slice"), "no systemd user slice with a memory controller")
class MemoryCapTest(unittest.TestCase):
    def setUp(self) -> None:
        self.slice = f"pftest{secrets.token_hex(4)}.slice"
        self.addCleanup(subprocess.run, ["systemctl", "--user", "revert", self.slice], capture_output=True)
        self.addCleanup(subprocess.run, ["systemctl", "--user", "stop", self.slice], capture_output=True)
        env = {"PROOF_FINDER_MEMORY_MAX": "64M", "PROOF_FINDER_MEMORY_SLICE": self.slice}
        patch = mock.patch.dict(os.environ, env)
        patch.start()
        self.addCleanup(patch.stop)
        self.runner = runner.LeanRunner(runner.RunnerConfig(mode="local"))

    def test_a_command_over_the_cap_is_killed_and_one_under_it_runs(self) -> None:
        rc, out, _ = self.runner.run_bash(ALLOC, args=["8"])
        self.assertEqual((rc, out.strip()), (0, "ok"))
        rc, out, _ = self.runner.run_bash(ALLOC, args=["200"])
        self.assertEqual((rc, out.strip()), (SIGKILLED, ""))

    def test_the_cap_is_shared_by_long_lived_and_one_shot_commands(self) -> None:
        # The LSP server (spawn_bash) holds 40M; a one-shot 40M command must not fit beside it under 64M.
        proc = self.runner.spawn_bash('exec python3 -c "x = bytearray(40 << 20); print(1, flush=True); input()"')
        try:
            self.assertEqual(proc.stdout.readline().strip(), b"1")
            rc, _, _ = self.runner.run_bash(ALLOC, args=["40"])
            # Either one may be the victim; if it was the long-lived one, it is dead by now.
            killed = rc == SIGKILLED or proc.wait(timeout=10) == SIGKILLED
        finally:
            proc.kill()
            proc.communicate()
        self.assertTrue(killed, "neither process was OOM-killed")

    def test_off_runs_uncapped(self) -> None:
        with mock.patch.dict(os.environ, {"PROOF_FINDER_MEMORY_MAX": "off"}):
            rc, out, _ = runner.LeanRunner(runner.RunnerConfig(mode="local")).run_bash(ALLOC, args=["200"])
        self.assertEqual((rc, out.strip()), (0, "ok"))


if __name__ == "__main__":
    unittest.main()
