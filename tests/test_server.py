"""Drive server.py over real stdio JSON-RPC. Run: python3 -m unittest discover tests"""

from __future__ import annotations

import json
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

import _util  # noqa: F401  (temp ledger before server import)
import server

SERVER = Path(__file__).resolve().parent.parent / "server.py"
UPSTREAM_TOOLS = {
    "proof_propose_challenge", "proof_create_project", "proof_status", "lean_check", "lean_goal", "lean_search",
    "math_python", "proof_write_manuscript", "proof_review_manuscript", "proof_compile_blueprint",
    "proof_record_attempt", "proof_decompose", "proof_submit_lemma", "proof_submit_disproof", "proof_verify",
}
HERMES_LEFTOVERS = ("::proof-draft", "Open Proofs", "Setup Mathlib", "execute_code", "plugins.entries", "one click", "Phase B (bulk")


class ServerTest(unittest.TestCase):
    def setUp(self) -> None:
        self.tmp = tempfile.TemporaryDirectory()
        env = {
            **os.environ,
            "PROOF_FINDER_DB_PATH": str(Path(self.tmp.name) / "ledger.db"),
            "PROOF_FINDER_WORKSPACES_ROOT": str(Path(self.tmp.name) / "ws"),
            "HOME": self.tmp.name,  # no ~/proof-finder-template fallback, so there is never a Mathlib base
        }
        env.pop("PROOF_FINDER_MATHLIB_TEMPLATE", None)
        self.proc = subprocess.Popen(
            [sys.executable, str(SERVER)], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, env=env,
        )
        self.next_id = 0

    def tearDown(self) -> None:
        self.proc.stdin.close()
        self.assertEqual(self.proc.wait(timeout=30), 0)
        self.proc.stdout.close()
        self.tmp.cleanup()

    def send(self, payload: object) -> None:
        raw = payload if isinstance(payload, bytes) else json.dumps(payload, ensure_ascii=False).encode("utf-8")
        self.proc.stdin.write(raw + b"\n")
        self.proc.stdin.flush()

    def recv(self) -> object:
        return json.loads(self.proc.stdout.readline().decode("utf-8"))

    def rpc(self, method: str, params: object = None) -> dict:
        self.next_id += 1
        self.send({"jsonrpc": "2.0", "id": self.next_id, "method": method, "params": {} if params is None else params})
        reply = self.recv()
        self.assertEqual(reply["id"], self.next_id)
        return reply

    def call(self, name: str, args: dict) -> tuple[dict, bool]:
        res = self.rpc("tools/call", {"name": name, "arguments": args})["result"]
        return json.loads(res["content"][0]["text"]), res["isError"]

    def test_protocol_and_ledger_roundtrip(self) -> None:
        init = self.rpc("initialize", {"protocolVersion": "2025-06-18", "capabilities": {}, "clientInfo": {"name": "t"}})
        self.assertEqual(init["result"]["protocolVersion"], "2025-06-18")
        # notification: must not produce a reply (next readline must answer the following request)
        self.send({"jsonrpc": "2.0", "method": "notifications/initialized"})

        tools = {t["name"]: t for t in self.rpc("tools/list")["result"]["tools"]}
        self.assertEqual(set(tools), UPSTREAM_TOOLS | {"proof_setup", "proof_campaign"})
        self.assertEqual(tools["lean_check"]["inputSchema"]["type"], "object")

        data, is_err = self.call("proof_status", {})
        self.assertFalse(is_err)
        self.assertEqual(data["projects"], [])

        data, is_err = self.call("proof_record_attempt", {
            "project_id": "nope", "lemma": "x", "outcome": "failed", "strategy": "s", "lesson": "l",
        })
        self.assertTrue(is_err, data)

        unknown = self.rpc("tools/call", {"name": "no_such_tool", "arguments": {}})["result"]
        self.assertTrue(unknown["isError"])
        self.assertEqual(self.rpc("bogus/method")["error"]["code"], -32601)

    def test_agents_never_see_hermes_ui_instructions(self) -> None:
        tools = {t["name"]: t for t in self.rpc("tools/list")["result"]["tools"]}
        for name, tool in tools.items():
            for leftover in HERMES_LEFTOVERS:
                self.assertNotIn(leftover, tool["description"], name)
        self.assertIn("ask", tools["proof_propose_challenge"]["description"])
        attempt_props = tools["proof_record_attempt"]["inputSchema"]["properties"]
        self.assertLessEqual({"worker_id", "model"}, set(attempt_props))
        self.assertIn("referee_model", tools["proof_review_manuscript"]["inputSchema"]["required"])

        data, is_err = self.call("proof_propose_challenge", {
            "slug": "demo", "challenge_code": "theorem demo : True := by sorry\n", "plain_english": "True holds.",
            "skip_check": True,
        })
        self.assertFalse(is_err, data)
        self.assertTrue(data["proposed"])
        self.assertEqual(set(data) & {"directive", "next_step"}, set())

        for name, args in (
            ("lean_check", {"code": "example : True := trivial"}),
            ("lean_search", {"query": "add_comm"}),
            ("proof_create_project", {"project_id": "demo", "challenge_code": "theorem demo : True := by sorry\n"}),
        ):
            data, is_err = self.call(name, args)
            self.assertTrue(is_err, data)
            self.assertIn("proof_setup", data["error"], name)
            for leftover in HERMES_LEFTOVERS:
                self.assertNotIn(leftover, data["error"], name)

    def test_malformed_requests_get_an_error_reply_and_the_server_survives(self) -> None:
        self.assertEqual(self.rpc("initialize", [1])["error"]["code"], -32602)
        self.assertEqual(self.rpc("tools/call", [1])["error"]["code"], -32602)
        self.assertEqual(self.rpc("tools/call", {"name": "proof_status", "arguments": "x"})["error"]["code"], -32602)
        self.send(b'{"jsonrpc": "2.0", "id": 1, "method": "ping", "params": {"junk": "\xff\xfe"}}')
        self.assertEqual(self.recv(), {"jsonrpc": "2.0", "id": 1, "result": {}})
        self.send(b"{not json")
        self.assertEqual(self.recv()["error"]["code"], -32700)
        self.send(5)
        self.assertEqual(self.recv()["error"]["code"], -32600)
        self.assertEqual(self.rpc("ping")["result"], {})

    def test_batches_are_answered_as_one_array(self) -> None:
        self.send([
            {"jsonrpc": "2.0", "id": "a", "method": "ping"},
            {"jsonrpc": "2.0", "method": "notifications/initialized"},
            {"jsonrpc": "2.0", "id": "b", "method": "tools/call", "params": {"name": "proof_status", "arguments": {}}},
            7,
        ])
        replies = self.recv()
        self.assertIsInstance(replies, list)
        by_id = {r["id"]: r for r in replies}
        self.assertEqual(set(by_id), {"a", "b", None})
        self.assertEqual(by_id["a"]["result"], {})
        self.assertFalse(by_id["b"]["result"]["isError"])
        self.assertEqual(by_id[None]["error"]["code"], -32600)
        self.send([])
        self.assertEqual(self.recv()["error"]["code"], -32600)
        self.send([{"jsonrpc": "2.0", "method": "notifications/initialized"}])  # all notifications: no reply at all
        self.assertEqual(self.rpc("ping")["result"], {})


class InternalErrorTest(unittest.TestCase):
    def test_an_exception_becomes_a_reply_carrying_the_request_id(self) -> None:
        with mock.patch.object(server, "_handle", side_effect=RuntimeError("boom")):
            single = server._reply({"jsonrpc": "2.0", "id": 7, "method": "tools/call", "params": {}})
            batch = server._reply([{"jsonrpc": "2.0", "id": 8, "method": "ping"}])
        self.assertEqual((single["id"], single["error"]["code"]), (7, -32603))
        self.assertIn("boom", single["error"]["message"])
        self.assertEqual([(r["id"], r["error"]["code"]) for r in batch], [(8, -32603)])


if __name__ == "__main__":
    unittest.main()
