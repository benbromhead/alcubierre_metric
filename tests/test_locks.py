"""Per-project reader/writer locking of tool calls (fake handlers, no Lean). Run: python3 -m unittest discover tests"""

from __future__ import annotations

import json
import threading
import time
import unittest
from unittest import mock

import _util  # noqa: F401  (temp ledger before server import)
import server

CHECK = ("lean_check", {"project_id": "p", "rel_path": "src/Lemmas/A.lean", "code": "x"})
SUBMIT = ("proof_submit_lemma", {"project_id": "p", "lemma": "a", "code": "x"})


class ToolLockTest(unittest.TestCase):
    def setUp(self) -> None:
        self.guard = threading.Lock()
        self.active: list[str] = []
        self.overlaps: set[frozenset[str]] = set()
        self.order: list[str] = []
        self.gates: dict[str, threading.Event] = {}
        self.entered: dict[str, threading.Event] = {}
        self.threads: list[threading.Thread] = []
        tools = {name: (schema, self.fake(name)) for name, (schema, _) in server.TOOLS.items()}
        patch = mock.patch.object(server, "TOOLS", tools)
        patch.start()
        self.addCleanup(patch.stop)
        self.addCleanup(self.finish)

    def finish(self) -> None:
        for gate in self.gates.values():
            gate.set()
        for thread in self.threads:
            thread.join(10)

    def fake(self, name: str):
        def handler(args: dict) -> str:
            tag = args.pop("tag")
            with self.guard:
                self.overlaps.update(frozenset((tag, other)) for other in self.active)
                self.active.append(tag)
                self.order.append(tag)
            self.entered[tag].set()
            self.gates[tag].wait(5)
            with self.guard:
                self.active.remove(tag)
            return json.dumps({"tool": name})
        return handler

    def start(self, tag: str, call: tuple[str, dict], **override: object) -> threading.Thread:
        self.gates[tag], self.entered[tag] = threading.Event(), threading.Event()
        thread = threading.Thread(target=server._call_tool, args=(call[0], {**call[1], **override, "tag": tag}))
        thread.start()
        self.threads.append(thread)
        return thread

    def blocked(self, tag: str) -> bool:
        return not self.entered[tag].wait(0.3)

    def test_two_checks_of_one_file_serialize(self) -> None:
        self.start("a", CHECK)
        self.assertFalse(self.blocked("a"))
        self.start("b", CHECK)
        self.assertTrue(self.blocked("b"))
        self.gates["a"].set()
        self.assertTrue(self.entered["b"].wait(5))
        self.assertEqual(self.overlaps, set())

    def test_default_paths_count_as_the_same_file(self) -> None:
        self.start("a", ("lean_goal", {"line": 1, "code": "x"}))
        self.assertFalse(self.blocked("a"))
        self.start("b", ("lean_check", {"code": "x", "rel_path": "src/Scratch.lean"}))
        self.start("c", ("proof_propose_challenge", {"slug": "s", "challenge_code": "x", "plain_english": "e"}))
        self.assertTrue(self.blocked("b") and self.blocked("c"))

    def test_checks_of_different_files_or_projects_run_together(self) -> None:
        self.start("a", CHECK)
        self.start("b", CHECK, rel_path="src/Lemmas/B.lean")
        self.start("c", CHECK, project_id="q")
        self.start("d", SUBMIT, project_id="q2")
        for tag in "abcd":
            self.assertTrue(self.entered[tag].wait(5), tag)

    def test_a_submission_excludes_every_check_of_its_project(self) -> None:
        self.start("w", SUBMIT)
        self.assertFalse(self.blocked("w"))
        self.start("r", CHECK)
        self.start("w2", ("lean_check", {"project_id": "p", "code": "x", "save": True}))
        self.assertTrue(self.blocked("r") and self.blocked("w2"))
        for tag in ("w", "r", "w2"):
            self.gates[tag].set()
        time.sleep(0.3)
        self.assertEqual(self.overlaps, set())

    def test_waiting_writers_are_not_starved_by_new_readers(self) -> None:
        self.start("r1", CHECK)
        self.assertFalse(self.blocked("r1"))
        self.start("w", SUBMIT)
        self.assertTrue(self.blocked("w"))
        self.start("r2", CHECK, rel_path="src/Lemmas/B.lean")  # would be compatible with r1, but a writer is queued
        self.assertTrue(self.blocked("r2"))
        self.gates["r1"].set()
        self.assertTrue(self.entered["w"].wait(5))
        self.gates["w"].set()
        self.assertTrue(self.entered["r2"].wait(5))
        self.assertEqual(self.order, ["r1", "w", "r2"])

    def test_every_writer_tool_takes_the_project_exclusively(self) -> None:
        writers = (
            SUBMIT,
            ("proof_submit_disproof", {"project_id": "p", "code": "x", "disproof_theorem": "d"}),
            ("proof_compile_blueprint", {"project_id": "p", "modules": [{"name": "a", "statement": "True"}]}),
            ("proof_decompose", {"project_id": "p", "parent_lemma": "a", "sublemmas": [{"name": "b", "statement": "True"}]}),
            ("proof_verify", {"project_id": "p"}),
        )
        self.start("r", CHECK)
        self.assertFalse(self.blocked("r"))
        for i, call in enumerate(writers):
            self.start(f"w{i}", call)
            self.assertTrue(self.blocked(f"w{i}"), call[0])
        self.start("poll", ("proof_verify", {"project_id": "p", "verification_id": 1}))  # polling only reads the ledger
        self.assertFalse(self.blocked("poll"))


if __name__ == "__main__":
    unittest.main()
