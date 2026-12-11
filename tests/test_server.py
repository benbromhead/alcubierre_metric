"""Drive server.py over real stdio JSON-RPC. Run: python3 -m unittest discover tests"""

from __future__ import annotations

import json
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

SERVER = Path(__file__).resolve().parent.parent / "server.py"
UPSTREAM_TOOLS = {
    "proof_propose_challenge", "proof_create_project", "proof_status", "lean_check", "lean_goal", "lean_search",
    "math_python", "proof_write_manuscript", "proof_review_manuscript", "proof_compile_blueprint",
    "proof_record_attempt", "proof_decompose", "proof_submit_lemma", "proof_submit_disproof", "proof_verify",
}


class ServerTest(unittest.TestCase):
    def setUp(self) -> None:
        self.tmp = tempfile.TemporaryDirectory()
        env = {
            **os.environ,
            "PROOF_FINDER_DB_PATH": str(Path(self.tmp.name) / "ledger.db"),
            "PROOF_FINDER_WORKSPACES_ROOT": str(Path(self.tmp.name) / "ws"),
        }
        self.proc = subprocess.Popen(
            [sys.executable, str(SERVER)], stdin=subprocess.PIPE, stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL, text=True, env=env,
        )
        self.next_id = 0

    def tearDown(self) -> None:
        self.proc.stdin.close()
        self.assertEqual(self.proc.wait(timeout=30), 0)
        self.proc.stdout.close()
        self.tmp.cleanup()

    def rpc(self, method: str, params: dict | None = None) -> dict:
        self.next_id += 1
        self.proc.stdin.write(json.dumps({"jsonrpc": "2.0", "id": self.next_id, "method": method, "params": params or {}}) + "\n")
        self.proc.stdin.flush()
        reply = json.loads(self.proc.stdout.readline())
        self.assertEqual(reply["id"], self.next_id)
        return reply

    def call(self, name: str, args: dict) -> tuple[dict, bool]:
        res = self.rpc("tools/call", {"name": name, "arguments": args})["result"]
        return json.loads(res["content"][0]["text"]), res["isError"]

    def test_protocol_and_ledger_roundtrip(self) -> None:
        init = self.rpc("initialize", {"protocolVersion": "2025-06-18", "capabilities": {}, "clientInfo": {"name": "t"}})
        self.assertEqual(init["result"]["protocolVersion"], "2025-06-18")
        # notification: must not produce a reply (next readline must answer the following request)
        self.proc.stdin.write(json.dumps({"jsonrpc": "2.0", "method": "notifications/initialized"}) + "\n")

        tools = {t["name"]: t for t in self.rpc("tools/list")["result"]["tools"]}
        self.assertEqual(set(tools), UPSTREAM_TOOLS | {"proof_setup"})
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


if __name__ == "__main__":
    unittest.main()
