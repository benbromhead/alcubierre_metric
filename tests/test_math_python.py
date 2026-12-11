"""math_python sandboxing. Run: python3 -m unittest discover tests"""

from __future__ import annotations

import os
import shutil
import subprocess
import tempfile
import time
import unittest
from pathlib import Path
from unittest import mock

import _util
from proof_finder.runner import LeanRunner, RunnerConfig

BWRAP_OK = bool(shutil.which("bwrap")) and subprocess.run(
    ["bwrap", "--unshare-all", "--ro-bind", "/", "/", "true"], capture_output=True
).returncode == 0
VENV = _util.WS_ROOT / ".pyvenv" / "bin" / "python"


def run(code: str, timeout: float = 30.0, root: Path = _util.WS_ROOT) -> dict:
    return LeanRunner(RunnerConfig(workspaces_root=str(root))).run_math_python(code, timeout=timeout)


@unittest.skipUnless(BWRAP_OK, "needs a working bwrap (see README: AppArmor profile)")
class SandboxTest(unittest.TestCase):
    def test_runs_and_reports_the_sandbox(self) -> None:
        res = run("print(6 * 7)")
        self.assertEqual((res["ok"], res["stdout"].strip(), res["sandbox"]), (True, "42", "bwrap"))
        self.assertNotIn("error", res)

    @unittest.skipUnless(VENV.exists(), "needs the math venv")
    def test_the_venv_packages_import_inside_the_sandbox(self) -> None:
        with mock.patch.dict(os.environ, {"PYTHONPATH": "/nonexistent", "PYTHONHOME": "/nonexistent"}):
            res = run("import sympy, numpy, mpmath, z3\nprint(sympy.factorint(360)[2], numpy.arange(3).sum())")
        self.assertEqual((res["ok"], res["stdout"].strip()), (True, "3 3"), res["stderr"])

    def test_host_files_network_and_processes_are_out_of_reach(self) -> None:
        home = Path.home()
        probe = (
            "import os, socket\n"
            f"print('home', sorted(os.listdir({str(home)!r})))\n"
            f"print('here', os.path.exists({str(Path(__file__).resolve())!r}))\n"
            "print('run', os.listdir('/run'))\n"
            "print('pids', len([p for p in os.listdir('/proc') if p.isdigit()]))\n"
            "try:\n    socket.create_connection(('1.1.1.1', 53), 2); print('net open')\n"
            "except OSError: print('net blocked')\n"
            "try:\n    open('/etc/pf-probe', 'w'); print('fs writable')\n"
            "except OSError: print('fs read-only')\n"
        )
        res = run(probe)
        out = dict(line.split(" ", 1) for line in res["stdout"].splitlines())
        self.assertTrue(res["ok"], res)
        visible_home = eval(out["home"])
        self.assertLessEqual(set(visible_home), {_util.WS_ROOT.relative_to(home).parts[0]} if home in _util.WS_ROOT.parents else set())
        if home in Path(__file__).resolve().parents:
            self.assertEqual(out["here"], "False")
        self.assertEqual((out["run"], out["net"], out["fs"]), ("[]", "blocked", "read-only"))
        self.assertLess(int(out["pids"]), 5)

    def test_a_timeout_kills_the_child(self) -> None:
        def sandboxes() -> set[str]:
            return set(subprocess.run(["pgrep", "-f", "bwrap --unshare-all"], capture_output=True, text=True).stdout.split())

        before = sandboxes()
        res = run("import time\nprint('started', flush=True)\ntime.sleep(60)", timeout=2)
        self.assertEqual((res["ok"], res["timed_out"]), (False, True))
        time.sleep(0.5)
        self.assertEqual(sandboxes() - before, set())


class NoSandboxTest(unittest.TestCase):
    """bwrap missing from PATH: refuse, unless the user opted in."""

    def setUp(self) -> None:
        self.tmp = Path(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, self.tmp, True)
        bin_dir = self.tmp / "bin"
        bin_dir.mkdir()
        for tool in ("bash", "python3", "mktemp", "rm", "dirname", "readlink", "setsid"):
            if shutil.which(tool):
                (bin_dir / tool).symlink_to(shutil.which(tool))
        env = {"PATH": str(bin_dir), "HOME": str(self.tmp)}  # fake HOME: no ~/.elan/bin on PATH either
        patch = mock.patch.dict(os.environ, env)
        patch.start()
        self.addCleanup(patch.stop)
        os.environ.pop("PROOF_FINDER_UNSANDBOXED_PYTHON", None)
        self.witness = self.tmp / "ran"
        self.code = f"open({str(self.witness)!r}, 'w').close()\nprint('ran')"

    def test_refuses_to_run_unsandboxed(self) -> None:
        res = run(self.code, root=self.tmp)
        self.assertEqual((res["ok"], res["sandbox"], res["stdout"]), (False, "unavailable", ""))
        self.assertIn("bwrap", res["error"])
        self.assertIn("PROOF_FINDER_UNSANDBOXED_PYTHON", res["error"])
        self.assertFalse(self.witness.exists())

    def test_opt_in_runs_without_a_sandbox_and_says_so(self) -> None:
        os.environ["PROOF_FINDER_UNSANDBOXED_PYTHON"] = "1"
        res = run(self.code, root=self.tmp)
        self.assertEqual((res["ok"], res["sandbox"], res["stdout"].strip()), (True, "none", "ran"))
        self.assertTrue(self.witness.exists())

    def test_opt_in_timeout_leaves_no_orphan(self) -> None:
        os.environ["PROOF_FINDER_UNSANDBOXED_PYTHON"] = "1"
        pidfile = self.tmp / "pid"
        res = run(f"import os, time\nopen({str(pidfile)!r}, 'w').write(str(os.getpid()))\ntime.sleep(60)", timeout=2, root=self.tmp)
        self.assertTrue(res["timed_out"])
        time.sleep(0.5)
        self.assertFalse(Path(f"/proc/{pidfile.read_text()}").exists())


if __name__ == "__main__":
    unittest.main()
