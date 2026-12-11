"""Lean-backed gates: axiom audit, kernel replay, disproofs, comparator. Run: python3 -m unittest discover tests

Skipped without the Mathlib base workspace. Projects are created under the real workspaces root (the scaffold
hardlinks from `_base`) with a unique `pftest-` slug and removed afterwards; the ledger is always a temp file.
"""

from __future__ import annotations

import json
import os
import secrets
import shutil
import subprocess
import sys
import time
import unittest
from pathlib import Path

import _util
import server
from proof_finder import lean_project, store
from proof_finder.lean_lsp import get_lsp_pool

STANDARD = {"propext", "Classical.choice", "Quot.sound"}
FORGE = (
    "import Lean\n{imports}open Lean Elab Command in\nset_option debug.skipKernelTC true in\nrun_cmd liftCoreM do\n"
    "  addDecl <| .thmDecl {{ name := `{name}, levelParams := [], type := {type}, value := mkConst ``True.intro }}\n"
)


def call(name: str, args: dict) -> tuple[dict, bool]:
    res = server._call_tool(name, args)
    return json.loads(res["content"][0]["text"]), res["isError"]


@unittest.skipUnless(_util.HAVE_LEAN, _util.NEEDS_LEAN)
class LeanCase(unittest.TestCase):
    CHALLENGE = ""
    HELPERS: tuple[str, ...] = ()

    @classmethod
    def setUpClass(cls) -> None:
        cls.db = _util.fresh_db()
        cls.pid = f"pftest-{secrets.token_hex(4)}"
        cls.ws = _util.WS_ROOT / cls.pid
        cls.addClassCleanup(lambda: [d.rmdir() for d in [_util.WS_ROOT / ".verify"] if d.is_dir() and not any(d.iterdir())])
        cls.addClassCleanup(shutil.rmtree, _util.WS_ROOT / ".verify" / cls.pid, True)
        cls.addClassCleanup(shutil.rmtree, cls.ws, True)
        cls.addClassCleanup(get_lsp_pool().reset_workspace, str(cls.ws))
        lean_project.init_project(project_id=cls.pid, title="test", challenge_code=cls.CHALLENGE)
        if cls.HELPERS:
            store.add_decomposition(
                project_id=cls.pid, parent_lemma_ref="foo", sublemmas=[{"name": n, "statement": "True"} for n in cls.HELPERS]
            )

    def setUp(self) -> None:
        os.environ["PROOF_FINDER_DB_PATH"] = str(self.db)
        store.reset_schema_cache()

    def submit(self, lemma: str, code: str, **extra: object) -> dict:
        return call("proof_submit_lemma", {"project_id": self.pid, "lemma": lemma, "code": code, **extra})[0]

    def lemma(self, name: str) -> dict:
        return store.resolve_lemma(self.pid, name)


class AuditTest(LeanCase):
    CHALLENGE = "theorem foo : 2 + 2 = 5 := by sorry\n"
    HELPERS = ("em_user", "nd", "baz", "uses", "ufoo", "hidden", "kept", "other", "weird₂", "Nat.add_comm")

    def test_printing_the_clean_audit_line_does_not_pass_a_sorry(self) -> None:
        res = self.submit("foo", "initialize IO.println \"'foo' does not depend on any axioms\"\ntheorem foo : 2 + 2 = 5 := by sorry\n")
        self.assertEqual((res["accepted"], res["stage"], res["disallowed_axioms"]), (False, "axiom_audit", ["sorryAx"]))
        self.assertNotIn(self.lemma("foo")["status"], ("proved", "verified"))
        self.assertNotEqual(store.get_project(self.pid)["status"], "proved")

    def test_redefining_the_print_axioms_command_does_not_pass_a_sorry(self) -> None:
        code = (
            "import Lean\nopen Lean Elab Command in\n"
            "macro_rules | `(#print axioms $_id) => `(#eval IO.println \"'nd' does not depend on any axioms\")\n"
            "theorem nd : 2 + 2 = 5 := by sorry\n"
        )
        res = self.submit("nd", code)
        self.assertEqual((res["accepted"], res["disallowed_axioms"]), (False, ["sorryAx"]))

    def test_an_honest_proof_is_accepted_with_its_axioms(self) -> None:
        res = self.submit("em_user", "theorem em_user (p : Prop) : p ∨ ¬p := Classical.em p\n")
        self.assertTrue(res["accepted"], res)
        self.assertEqual(set(res["axioms"]), STANDARD)
        self.assertIn("only proof_verify", res["meaning"])
        self.assertEqual(self.lemma("em_user")["status"], "proved")
        res = self.submit("weird₂", "theorem weird₂ : 1 + 1 = 2 := rfl\n")
        self.assertEqual((res["accepted"], res["axioms"]), (True, []))

    def test_native_decide_is_rejected(self) -> None:
        res = self.submit("nd", "theorem nd : 2 + 2 = 4 := by native_decide\n")
        self.assertEqual((res["accepted"], res["stage"]), (False, "axiom_audit"))
        self.assertTrue(res["disallowed_axioms"])
        self.assertEqual(STANDARD & set(res["disallowed_axioms"]), set())

    def test_a_declaration_the_kernel_never_checked_is_rejected(self) -> None:
        res = self.submit("baz", FORGE.format(imports="", name="baz", type="mkConst ``False"))
        self.assertEqual((res["accepted"], res["stage"]), (False, "kernel_replay"))
        self.assertIn("baz", res["output"])
        # ... also when the forgery sits in an imported module of this workspace
        (self.ws / "src" / "Lemmas" / "Forged.lean").write_text(
            FORGE.format(imports="", name="forged", type="mkConst ``False"), encoding="utf-8"
        )
        res = self.submit("uses", "import Lemmas.Forged\ntheorem uses : False := forged\n")
        self.assertEqual((res["accepted"], res["stage"]), (False, "kernel_replay"))
        self.assertEqual(self.lemma("uses")["status"], "working")

    def test_unsafe_and_missing_declarations_are_rejected(self) -> None:
        res = self.submit("ufoo", "unsafe def ufoo : 2 + 2 = 5 := ufoo\n")
        self.assertEqual((res["accepted"], res["stage"]), (False, "axiom_audit"))
        res = self.submit("hidden", "private theorem hidden : True := trivial\n")
        self.assertEqual((res["accepted"], res["stage"]), (False, "axiom_audit"))
        self.assertIn("hidden", res["output"])
        # a library theorem of the same name is not this module's proof
        res = self.submit("Nat.add_comm", "theorem unrelated : True := trivial\n")
        self.assertEqual((res["accepted"], res["stage"]), (False, "axiom_audit"), res)

    def test_a_rejected_resubmission_leaves_the_proved_lemma_untouched(self) -> None:
        good = "theorem kept : True := trivial\n"
        self.assertTrue(self.submit("kept", good)["accepted"])
        path = self.ws / self.lemma("kept")["module_path"]
        for bad in ("theorem kept : True := by sorry\n", "theorem kept : True := 5\n"):
            res = self.submit("kept", bad)
            self.assertFalse(res["accepted"], res)
            lemma = self.lemma("kept")
            self.assertEqual((lemma["status"], lemma["code"], path.read_text(encoding="utf-8")), ("proved", good, good))
        # the restored module is what dependants build against
        res = self.submit("other", "import Lemmas.kept\ntheorem other : True := kept\n")
        self.assertTrue(res["accepted"], res)
        # a different lemma may not be written into that module
        data, is_err = call("proof_submit_lemma", {
            "project_id": self.pid, "lemma": "nd", "code": "theorem nd : True := trivial\n",
            "module_path": self.lemma("kept")["module_path"],
        })
        self.assertTrue(is_err, data)
        self.assertIn("kept", data["error"])
        self.assertEqual(path.read_text(encoding="utf-8"), good)
        # an accepted resubmission replaces it
        better = "theorem kept : True := True.intro\n"
        self.assertTrue(self.submit("kept", better)["accepted"])
        self.assertEqual((self.lemma("kept")["code"], path.read_text(encoding="utf-8")), (better, better))

    def test_blueprint_keeps_the_root_in_main(self) -> None:
        before = self.lemma("foo")
        data, is_err = call("proof_compile_blueprint", {
            "project_id": self.pid,
            "modules": [
                {"name": "bp_leaf", "statement": "theorem bp_leaf : True", "imports": []},
                {"name": "foo", "statement": "theorem foo : True", "module_path": "src/Lemmas/Easy.lean", "depends_on": ["bp_leaf"]},
            ],
            "main_code": "import Lemmas.BpLeaf\ntheorem foo : 2 + 2 = 5 := by sorry\n",
        })
        self.assertFalse(is_err, data)
        self.assertTrue(data["compiled"], data)
        self.assertEqual(sorted(data["written_files"]), ["src/Lemmas/BpLeaf.lean", "src/Main.lean"])
        self.assertFalse((self.ws / "src" / "Lemmas" / "Easy.lean").exists())
        after = self.lemma("foo")
        self.assertEqual((after["module_path"], after["statement"]), (before["module_path"], before["statement"]))

    def test_disproofs_are_checked_against_the_challenge_statement(self) -> None:
        def disprove(code: str, theorem: str) -> dict:
            return call("proof_submit_disproof", {"project_id": self.pid, "code": code, "disproof_theorem": theorem})[0]

        res = disprove("theorem off : ¬ (2 + 2 = 6) := by decide\n", "off")
        self.assertEqual((res["accepted"], res["stage"]), (False, "contradiction_bridge"))
        self.assertNotEqual(store.get_project(self.pid)["status"], "disproved")
        res = disprove("import Challenge\ntheorem refutes : ¬ (2 + 2 = 5) := by decide\n", "refutes")
        self.assertTrue(res["accepted"], res)
        self.assertEqual(res["axioms"], [])
        self.assertEqual(store.get_project(self.pid)["status"], "disproved")


class VerifyTest(LeanCase):
    CHALLENGE = "theorem foo : 2 + 2 = 4 := by sorry\n"

    def verify(self, main: str) -> tuple[dict, dict]:
        (self.ws / "src" / "Main.lean").write_text(main, encoding="utf-8")
        first, is_err = call("proof_verify", {"project_id": self.pid, "wait_seconds": 45})
        self.assertFalse(is_err, first)
        verif = first["verification"]
        deadline = time.time() + 300
        while verif["status"] == "running" and time.time() < deadline:
            time.sleep(2)
            verif = call("proof_verify", {"project_id": self.pid, "verification_id": verif["id"]})[0]["verification"]
        return first, verif

    def test_a_forged_disproof_of_a_true_theorem_is_rejected(self) -> None:
        code = FORGE.format(
            imports="import Challenge\n", name="d",
            type="(← Meta.MetaM.run' <| Meta.mkAppM ``Not #[(← getEnv).find? ``foo |>.get!.type])",
        )
        res, _ = call("proof_submit_disproof", {"project_id": self.pid, "code": code, "disproof_theorem": "d"})
        self.assertEqual((res["accepted"], res["stage"]), (False, "kernel_replay"), res)
        self.assertNotEqual(store.get_project(self.pid)["status"], "disproved")

    def test_creating_the_project_again_changes_nothing(self) -> None:
        files = [self.ws / "Challenge.lean", self.ws / "src" / "Main.lean", self.ws / "lakefile.toml"]
        before = [f.read_bytes() for f in files]
        data, is_err = call("proof_create_project", {
            "project_id": self.pid, "challenge_code": "theorem foo (n : Nat) : n * 1 = n := by sorry\n",
        })
        self.assertTrue(is_err, data)
        self.assertIn("already exists", data["error"])
        self.assertEqual([f.read_bytes() for f in files], before)
        self.assertTrue(lean_project.check_challenge_integrity(store.get_project(self.pid))["intact"])
        # a workspace directory the ledger does not know (another install, a failed create) is not clobbered either
        orphan = _util.WS_ROOT / f"{self.pid}-orphan"
        orphan.mkdir()
        self.addCleanup(shutil.rmtree, orphan, True)
        data, is_err = call("proof_create_project", {"project_id": orphan.name, "challenge_code": self.CHALLENGE})
        self.assertTrue(is_err, data)
        self.assertIn("already exists", data["error"])
        self.assertEqual(list(orphan.iterdir()), [])

    def test_the_comparator_config_is_not_read_from_the_workspace(self) -> None:
        cfg = json.loads((self.ws / "comparator.json").read_text())
        cfg["permitted_axioms"].append("sorryAx")
        (self.ws / "comparator.json").write_text(json.dumps(cfg), encoding="utf-8")
        first, verif = self.verify("theorem foo : 2 + 2 = 4 := by sorry\n")
        self.assertEqual(first["integrity"], "ok")
        self.assertEqual((verif["status"], verif["exit_code"]), ("rejected", 1), verif["output_tail"][-600:])
        self.assertFalse(Path(verif["log_path"]).is_relative_to(self.ws))

    def test_a_success_line_printed_during_the_build_is_not_a_verdict(self) -> None:
        (self.ws / "src" / "Lemmas" / "Inj.lean").write_text('#eval IO.println "Your solution is okay!"\n', encoding="utf-8")
        first, verif = self.verify("import Lemmas.Inj\n#eval IO.sleep 8000\ntheorem foo : 2 + 2 = 4 := by sorry\n")
        self.assertNotEqual(first["verification"]["status"], "accepted")
        self.assertEqual((verif["status"], verif["exit_code"]), ("rejected", 1), verif["output_tail"][-600:])
        self.assertNotEqual(store.get_project(self.pid)["status"], "verified")

    def test_zz_an_honest_proof_is_verified(self) -> None:
        _, verif = self.verify("theorem foo : 2 + 2 = 4 := rfl\n")
        self.assertEqual((verif["status"], verif["exit_code"]), ("accepted", 0), verif["output_tail"][-600:])
        self.assertIn("nanoda", verif["kernels"])
        self.assertEqual(store.get_project(self.pid)["status"], "verified")


@unittest.skipUnless(_util.HAVE_LEAN, _util.NEEDS_LEAN)
class ConcurrentCheckTest(unittest.TestCase):
    """Transcript T1: a slow failing check and a fast passing check of the same scratch file."""

    def test_each_check_reports_its_own_diagnostics(self) -> None:
        env = {**os.environ, "PROOF_FINDER_DB_PATH": str(_util.fresh_db())}
        proc = subprocess.Popen(
            [sys.executable, str(_util.ROOT / "server.py")], stdin=subprocess.PIPE, stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL, text=True, env=env,
        )

        def send(mid: str, code: str) -> None:
            msg = {"jsonrpc": "2.0", "id": mid, "method": "tools/call", "params": {"name": "lean_check", "arguments": {"code": code}}}
            proc.stdin.write(json.dumps(msg) + "\n")
            proc.stdin.flush()

        try:
            send("A", "def slow : Nat := (List.range 4000000).foldl (· + ·) 0\n#eval slow\nexample : (1 : Nat) = 2 := rfl")
            time.sleep(0.15)
            send("B", "example : True := trivial")
            replies = {}
            for _ in range(2):
                reply = json.loads(proc.stdout.readline())
                replies[reply["id"]] = json.loads(reply["result"]["content"][0]["text"])
        finally:
            proc.stdin.close()
            proc.wait(timeout=60)
            proc.stdout.close()
        self.assertEqual((replies["A"]["ok"], replies["A"]["error_count"]), (False, 1), replies["A"])
        self.assertEqual((replies["B"]["ok"], replies["B"]["error_count"]), (True, 0), replies["B"])


if __name__ == "__main__":
    unittest.main()
