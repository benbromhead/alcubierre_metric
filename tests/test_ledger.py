"""Ledger and gate rules that need no Lean. Run: python3 -m unittest discover tests"""

from __future__ import annotations

import json
import os
import tempfile
import unittest
from pathlib import Path
from unittest import mock

import _util
import server
from proof_finder import lean_project, runner, store


def call(name: str, args: dict) -> tuple[dict, bool]:
    res = server._call_tool(name, args)
    return json.loads(res["content"][0]["text"]), res["isError"]


class LedgerCase(unittest.TestCase):
    def setUp(self) -> None:
        self.db = _util.fresh_db()
        self.ws = _util.fake_project("p")


class ComparatorVerdictTest(LedgerCase):
    def running(self, log_text: str = "") -> tuple[dict, Path]:
        log = self.ws / "comparator.log"
        log.write_text(log_text, encoding="utf-8")
        return (
            store.create_verification(
                project_id="p", mode="plain", challenge_sha256="0" * 64, solution_sha256="", log_path=str(log)
            ),
            Path(f"{log}.exit"),
        )

    def test_success_line_without_exit_file_is_still_running(self) -> None:
        verif, _ = self.running("build output\nYour solution is okay!\n")
        rec = lean_project.reconcile_running_verification("p")
        self.assertEqual((rec["id"], rec["status"], rec["exit_code"]), (verif["id"], "running", None))
        self.assertEqual(store.get_project("p")["status"], "open")

    def test_exit_code_decides(self) -> None:
        for raw, status, code in (("0", "accepted", 0), ("1", "rejected", 1), ("2", "error", 2), ("junk", "error", None)):
            with self.subTest(exit=raw):
                # the success line must never upgrade a non-zero exit
                _, exit_file = self.running("Your solution is okay!\n")
                exit_file.write_text(raw + "\n", encoding="utf-8")
                rec = lean_project.reconcile_running_verification("p")
                self.assertEqual((rec["status"], rec["exit_code"]), (status, code))
                exit_file.unlink()
        self.assertEqual(store.get_project("p")["status"], "verified")

    def test_polling_by_id_reconciles_a_finished_run(self) -> None:
        verif, exit_file = self.running("error: Illegal axiom detected: 'sorryAx'\n")
        exit_file.write_text("1\n", encoding="utf-8")
        data, is_err = call("proof_verify", {"project_id": "p", "verification_id": verif["id"]})
        self.assertFalse(is_err, data)
        self.assertEqual((data["verification"]["status"], data["verification"]["exit_code"]), ("rejected", 1))


class BuildIntegrityTest(LedgerCase):
    def setUp(self) -> None:
        super().setUp()
        for name in ("lakefile.toml", "lean-toolchain", "lake-manifest.json"):
            (self.ws / name).write_text(f"original {name}\n", encoding="utf-8")
        self.proj = store.get_project("p")

    def test_hashes_are_recorded_outside_the_workspace_then_enforced(self) -> None:
        self.assertEqual(lean_project.check_build_integrity(self.proj), "recorded now")
        sidecar = self.db.parent / "integrity" / "p.json"
        self.assertEqual(set(json.loads(sidecar.read_text())), {"lakefile.toml", "lean-toolchain", "lake-manifest.json"})
        self.assertEqual(lean_project.check_build_integrity(self.proj), "ok")
        (self.ws / "lakefile.toml").write_text("[[lean_lib]]\nname = \"Evil\"\n", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "lakefile.toml"):
            lean_project.check_build_integrity(self.proj)

    def test_verify_refuses_to_launch_on_a_changed_build_file(self) -> None:
        (self.ws / "Challenge.lean").write_text("theorem foo : True := by sorry\n", encoding="utf-8")
        with store.connect() as conn:
            sha = runner.LeanRunner().file_sha256(str(self.ws / "Challenge.lean"))
            conn.execute("UPDATE projects SET challenge_sha256 = ? WHERE id = 'p'", (sha,))
        lean_project.check_build_integrity(self.proj)
        (self.ws / "lean-toolchain").write_text("leanprover/lean4:nightly\n", encoding="utf-8")
        with mock.patch.object(runner.LeanRunner, "spawn_detached_bash") as spawn:
            data, is_err = call("proof_verify", {"project_id": "p"})
        self.assertTrue(is_err, data)
        self.assertIn("lean-toolchain", data["error"])
        spawn.assert_not_called()
        self.assertIsNone(store.get_running_verification("p"))


class ProvedWorkTest(LedgerCase):
    def setUp(self) -> None:
        super().setUp()
        store.mark_lemma_proved(project_id="p", lemma_ref="foo", code="theorem foo : True := trivial\n", axioms=[])

    def test_an_attempt_never_replaces_the_code_of_a_proved_lemma(self) -> None:
        store.record_attempt(project_id="p", lemma_ref="foo", strategy="s", outcome="failed", code="theorem foo : True := sorry\n")
        lemma = store.resolve_lemma("p", "foo")
        self.assertEqual((lemma["status"], lemma["code"]), ("proved", "theorem foo : True := trivial\n"))

    def test_an_attempt_still_updates_the_code_of_an_open_lemma(self) -> None:
        store.add_decomposition(project_id="p", parent_lemma_ref="foo", sublemmas=[{"name": "h", "statement": "True"}])
        store.record_attempt(project_id="p", lemma_ref="h", strategy="s", outcome="partial", code="-- sketch\n")
        self.assertEqual(store.resolve_lemma("p", "h")["code"], "-- sketch\n")

    def test_saving_over_a_proved_module_is_refused(self) -> None:
        main = self.ws / "src" / "Main.lean"
        main.parent.mkdir(parents=True)
        main.write_text("theorem foo : True := trivial\n", encoding="utf-8")
        for name, args in (
            ("lean_check", {"project_id": "p", "code": "theorem foo : True := sorry\n", "save": True}),
            ("proof_decompose", {
                "project_id": "p", "parent_lemma": "foo", "parent_code": "theorem foo : True := sorry\n",
                "sublemmas": [{"name": "h", "statement": "True"}],
            }),
            ("proof_compile_blueprint", {
                "project_id": "p", "main_code": "theorem foo : True := sorry\n",
                "modules": [{"name": "h", "statement": "True"}],
            }),
        ):
            with self.subTest(tool=name):
                data, is_err = call(name, args)
                self.assertTrue(is_err, data)
                self.assertIn("accepted proof", data["error"])
                self.assertEqual(main.read_text(encoding="utf-8"), "theorem foo : True := trivial\n")
        self.assertFalse((self.ws / "src" / "Lemmas").exists())
        self.assertEqual(store.resolve_lemma("p", "foo")["code"], "theorem foo : True := trivial\n")


class BlueprintRootTest(LedgerCase):
    def test_registration_leaves_the_root_statement_and_path_alone(self) -> None:
        before = store.resolve_lemma("p", "foo")
        store.bulk_register_blueprint(
            project_id="p",
            modules=[
                {"name": "foo", "module_path": "src/Lemmas/Easy.lean", "statement": "theorem foo : 1 = 1", "depends_on": ["h"]},
                {"name": "h", "module_path": "src/Lemmas/H.lean", "statement": "theorem h : True"},
            ],
        )
        after = store.resolve_lemma("p", "foo")
        self.assertEqual((after["module_path"], after["statement"]), (before["module_path"], before["statement"]))
        detail = store.get_project_detail("p")
        self.assertIn({"parent": "p:foo", "child": "p:h"}, detail["deps"])


class ArgumentValidationTest(LedgerCase):
    def test_missing_required_arguments_are_named(self) -> None:
        data, is_err = call("proof_record_attempt", {"project_id": "p", "outcome": "failed"})
        self.assertTrue(is_err)
        self.assertEqual(data["error"], "Missing required argument(s): lemma, strategy")
        data, _ = call("proof_decompose", {"project_id": "p", "parent_lemma": "foo", "sublemmas": [{"name": "h"}]})
        self.assertEqual(data["error"], "Missing required argument(s): sublemmas[0].statement")

    def test_enum_violations_list_the_allowed_values(self) -> None:
        data, is_err = call("proof_record_attempt", {"project_id": "p", "lemma": "foo", "strategy": "s", "outcome": "proved"})
        self.assertTrue(is_err)
        self.assertIn("outcome", data["error"])
        self.assertIn("strategy_refuted", data["error"])
        self.assertEqual(store.get_project_detail("p")["attempts"], [])
        data, is_err = call("proof_write_manuscript", {"project_id": "p", "title": "t", "body_markdown": "b", "status": "approved"})
        self.assertTrue(is_err)
        self.assertIn("under_review", data["error"])
        self.assertEqual(store.list_manuscripts("p"), [])

    def test_wrong_primitive_types_are_rejected(self) -> None:
        for name, args, field in (
            ("proof_verify", {"project_id": "p", "wait_seconds": "soon"}, "wait_seconds"),
            ("lean_check", {"project_id": "p", "save": "yes"}, "save"),
            ("proof_decompose", {"project_id": "p", "parent_lemma": "foo", "sublemmas": "h"}, "sublemmas"),
            ("proof_status", {"project_id": 7}, "project_id"),
            ("proof_status", {"project_id": "p", "limit": True}, "limit"),
        ):
            with self.subTest(tool=name, field=field):
                data, is_err = call(name, args)
                self.assertTrue(is_err, data)
                self.assertIn(field, data["error"])

    def test_null_optionals_and_unknown_tools(self) -> None:
        data, is_err = call("proof_status", {"project_id": "p", "lemma": None})
        self.assertFalse(is_err, data)
        self.assertTrue(server._call_tool("no_such_tool", {})["isError"])

    def test_handler_errors_are_messages_not_reprs(self) -> None:
        data, is_err = call("proof_status", {"project_id": "nope"})
        self.assertTrue(is_err)
        self.assertEqual(data["error"], "Project 'nope' not found.")


class ManuscriptRulesTest(LedgerCase):
    def write(self, **kw: object) -> tuple[dict, bool]:
        return call("proof_write_manuscript", {"project_id": "p", "title": "t", "body_markdown": "b", **kw})

    def review(self, mid: int, **kw: object) -> tuple[dict, bool]:
        args = {"project_id": "p", "manuscript_id": mid, "verdict": "approved", "referee_report": "r", "referee_model": "m", **kw}
        return call("proof_review_manuscript", args)

    def test_only_a_manuscript_under_review_can_be_reviewed(self) -> None:
        mid = self.write(status="drafting")[0]["manuscript"]["id"]
        data, is_err = self.review(mid)
        self.assertTrue(is_err)
        self.assertIn("under_review", data["error"])
        self.assertEqual(store.get_manuscript(mid)["status"], "drafting")
        self.write(manuscript_id=mid, status="under_review")
        data, is_err = self.review(mid)
        self.assertFalse(is_err, data)
        self.assertEqual(data["manuscript"]["status"], "approved")
        # an approved manuscript is no longer under review, so the verdict cannot be flipped afterwards
        self.assertTrue(self.review(mid, verdict="refuted")[1])

    def test_a_review_names_its_referee(self) -> None:
        mid = self.write(status="under_review")[0]["manuscript"]["id"]
        for model in (None, "", "  "):
            data, is_err = self.review(mid, referee_model=model)
            self.assertTrue(is_err, data)
            self.assertIn("referee_model", data["error"])
        self.assertEqual(store.get_manuscript(mid)["status"], "under_review")

    def test_revising_back_into_drafting_respects_the_draft_cap(self) -> None:
        first = self.write(status="drafting")[0]["manuscript"]["id"]
        self.write(status="drafting")
        third = self.write(status="under_review")[0]["manuscript"]["id"]
        data, is_err = self.write(manuscript_id=third, status="drafting")
        self.assertTrue(is_err, data)
        self.assertIn("cap", data["error"])
        self.assertFalse(self.write(manuscript_id=first, status="drafting")[1])  # revising a draft in place is fine
        self.assertFalse(self.write(manuscript_id=third, status="drafting", supersede_manuscript_id=first)[1])
        statuses = sorted(m["status"] for m in store.list_manuscripts("p"))
        self.assertEqual(statuses, ["drafting", "drafting", "superseded"])

    def test_disproved_on_a_helper_is_reported_as_an_unverified_claim(self) -> None:
        store.add_decomposition(project_id="p", parent_lemma_ref="foo", sublemmas=[{"name": "h", "statement": "True"}])
        args = {"project_id": "p", "strategy": "s", "outcome": "disproved", "worker_id": "w3", "model": "prov/model-x"}
        data, is_err = call("proof_record_attempt", {**args, "lemma": "h"})
        self.assertFalse(is_err, data)
        self.assertIn("unverified", data["note"])
        self.assertEqual((data["attempt"]["worker_id"], data["attempt"]["model"]), ("w3", "prov/model-x"))
        self.assertEqual(store.resolve_lemma("p", "h")["status"], "disproved")
        data, _ = call("proof_record_attempt", {**args, "lemma": "foo"})
        self.assertIn("proof_submit_disproof", data["note"])
        self.assertNotEqual(store.resolve_lemma("p", "foo")["status"], "disproved")


class CampaignToolTest(LedgerCase):
    def test_campaign_state_survives_a_restart(self) -> None:
        data, is_err = call("proof_campaign", {"action": "get", "project_id": "p"})
        self.assertFalse(is_err, data)
        self.assertIsNone(data["campaign"])
        data, is_err = call("proof_campaign", {
            "action": "start", "project_id": "p", "blind": True, "phase": "research", "max_rounds": 6, "workers_per_round": 4,
        })
        self.assertFalse(is_err, data)
        for num, before, after in ((1, "ms: none", "ms: #1 drafting"), (2, "ms: #1 drafting", "ms: #1 drafting")):
            data, is_err = call("proof_campaign", {
                "action": "round", "project_id": "p", "round_num": num, "summary": f"round {num} summary",
                "frontier_before": before, "frontier_after": after,
            })
            self.assertFalse(is_err, data)
        store.reset_schema_cache()  # a new server process sees only what is on disk
        camp = call("proof_campaign", {"action": "get", "project_id": "p"})[0]["campaign"]
        self.assertEqual((camp["blind"], camp["phase"], camp["current_round"], camp["max_rounds"]), (True, "research", 2, 6))
        self.assertEqual([r["summary"] for r in camp["rounds"]], ["round 1 summary", "round 2 summary"])
        self.assertEqual(camp["stall_streak"], 1)
        # re-recording a round replaces its summary instead of adding a row
        call("proof_campaign", {"action": "round", "project_id": "p", "round_num": 2, "summary": "fixed", "phase": "formalize"})
        camp = call("proof_campaign", {"action": "get", "project_id": "p"})[0]["campaign"]
        self.assertEqual(([r["summary"] for r in camp["rounds"]][1], camp["phase"]), ("fixed", "formalize"))

    def test_a_round_needs_a_started_campaign(self) -> None:
        data, is_err = call("proof_campaign", {"action": "round", "project_id": "p", "round_num": 1, "summary": "s"})
        self.assertTrue(is_err)
        self.assertIn("start", data["error"])


class SetupTest(unittest.TestCase):
    def setUp(self) -> None:
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        base = Path(self.tmp.name) / "ws" / "_base"
        # what `lake update` leaves behind when `lake exe cache get` never finished
        (base / ".lake" / "packages" / "mathlib").mkdir(parents=True)
        for name in ("lean-toolchain", "lake-manifest.json", "lakefile.toml"):
            (base / name).write_text("{}\n", encoding="utf-8")
        self.base = base
        patch = mock.patch.dict(os.environ, {"PROOF_FINDER_WORKSPACES_ROOT": str(base.parent), "HOME": self.tmp.name})
        patch.start()
        self.addCleanup(patch.stop)
        os.environ.pop("PROOF_FINDER_MATHLIB_TEMPLATE", None)

    def test_a_half_installed_base_is_not_ready_and_setup_resumes(self) -> None:
        data, is_err = call("proof_setup", {"status_only": True})
        self.assertFalse(is_err, data)
        self.assertEqual((data["ready"], data["started"], data["environment"]["template_ready"]), (False, False, False))
        with mock.patch.object(runner.LeanRunner, "start_base_setup", return_value={"started": True}) as start:
            data, _ = call("proof_setup", {})
        self.assertEqual((data["ready"], data["started"]), (False, True))
        start.assert_called_once()

    def test_a_base_with_mathlib_oleans_is_a_template_and_is_left_alone(self) -> None:
        olean = self.base / ".lake/packages/mathlib/.lake/build/lib/lean/Mathlib.olean"
        olean.parent.mkdir(parents=True)
        olean.write_bytes(b"")
        with mock.patch.object(runner.LeanRunner, "start_base_setup") as start:
            data, _ = call("proof_setup", {})
        self.assertTrue(data["environment"]["template_ready"])
        self.assertEqual(data["ready"], data["environment"]["ready"])
        self.assertFalse(data["started"])
        start.assert_not_called()

    def test_an_invalid_seed_is_explained(self) -> None:
        seed = Path(self.tmp.name) / "seed"
        seed.mkdir()
        with mock.patch.object(runner.LeanRunner, "start_base_setup") as start:
            data, is_err = call("proof_setup", {"seed_from": str(seed)})
        self.assertTrue(is_err)
        self.assertIn("lean-toolchain", data["error"])
        start.assert_not_called()


if __name__ == "__main__":
    unittest.main()
