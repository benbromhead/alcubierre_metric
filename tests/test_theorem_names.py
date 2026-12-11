"""Theorem-name extraction from Challenge.lean. Run: python3 -m unittest discover tests"""

from __future__ import annotations

import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from proof_finder.lean_project import parse_theorems_from_challenge  # noqa: E402


class TheoremNameTest(unittest.TestCase):
    def test_primed_names_keep_their_primes(self) -> None:
        code = (
            "import Mathlib\n\n"
            "theorem add_comm' (a b : ℕ) : a + b = b + a := by\n  sorry\n\n"
            "namespace Foo\ntheorem bar'' : True := by\n  sorry\nend Foo\n"
        )
        parsed = parse_theorems_from_challenge(code)
        self.assertEqual([p["name"] for p in parsed], ["add_comm'", "Foo.bar''"])
        self.assertEqual(parsed[0]["statement"], "theorem add_comm' (a b : ℕ) : a + b = b + a")


if __name__ == "__main__":
    unittest.main()
