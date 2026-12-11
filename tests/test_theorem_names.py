"""Theorem-name extraction, lemma ids and default module paths. Run: python3 -m unittest discover tests"""

from __future__ import annotations

import unittest

import _util
from proof_finder import lean_project, store
from proof_finder.lean_project import parse_theorems_from_challenge


def names(code: str) -> list[str]:
    return [p["name"] for p in parse_theorems_from_challenge(code)]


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

    def test_unicode_names_are_not_truncated(self) -> None:
        # `part₂` used to register as `part`, so the comparator was never asked about it.
        self.assertEqual(
            names("theorem part : 1 = 1 := by sorry\ntheorem part₂ : 2 + 2 = 5 := by sorry\n"), ["part", "part₂"]
        )
        self.assertEqual(names("theorem main : True := by sorry\ntheorem main₂ : 1 = 1 := by sorry"), ["main", "main₂"])
        for name in ("erdős_conj", "α_pos", "baz!", "ok?", "A.b_c", "«weird name»", "step₁"):
            self.assertEqual(names(f"theorem {name} : True := by sorry\n"), [name])

    def test_universe_binder_is_not_part_of_the_name(self) -> None:
        parsed = parse_theorems_from_challenge("theorem foo.{u} (α : Type u) : Nonempty (List α) := by sorry\n")
        self.assertEqual(parsed[0]["name"], "foo")
        self.assertEqual(parsed[0]["statement"], "theorem foo.{u} (α : Type u) : Nonempty (List α)")

    def test_modifiers_and_attributes_are_skipped(self) -> None:
        code = (
            "nonrec theorem a : True := by sorry\n"
            "@[simp] @[aesop safe]\ntheorem b : True := by sorry\n"
            "private theorem c : True := by sorry\n"
            "protected noncomputable lemma d : True := by sorry\n"
            "namespace N\n  theorem indented : True := by sorry\nend N\n"
        )
        self.assertEqual(names(code), ["a", "b", "c", "d", "N.indented"])

    def test_two_declarations_never_collapse_to_one_name(self) -> None:
        with self.assertRaisesRegex(ValueError, "foo"):
            parse_theorems_from_challenge("theorem foo : True := by sorry\ntheorem foo : 1 = 1 := by sorry\n")

    def test_explicit_names_accept_lean_identifiers_only(self) -> None:
        code = "theorem main₂ : True := by sorry\n"
        self.assertEqual([p["name"] for p in parse_theorems_from_challenge(code, ["main₂"])], ["main₂"])
        for bad in ("foo bar", "2x", "foo;", "a b.c"):
            with self.assertRaises(ValueError):
                parse_theorems_from_challenge(code, [bad])


class LemmaIdentityTest(unittest.TestCase):
    def setUp(self) -> None:
        _util.fresh_db()
        self.ws = _util.fake_project("p")

    def decompose(self, *sub_names: str) -> list[dict]:
        return store.add_decomposition(
            project_id="p", parent_lemma_ref="foo", sublemmas=[{"name": n, "statement": "True"} for n in sub_names]
        )

    def test_existing_id_scheme_is_unchanged(self) -> None:
        self.assertEqual(store.make_lemma_id("p", "Foo.bar_1"), "p:Foo.bar_1")
        self.assertEqual([c["id"] for c in self.decompose("helper_one")], ["p:helper_one"])
        # naming an existing lemma again links it instead of failing
        self.assertEqual([c["name"] for c in self.decompose("helper_one")], ["helper_one"])

    def test_distinct_names_never_share_a_lemma_id(self) -> None:
        for first, second in (("step₁", "step₂"), ("foo'", "foo_")):
            self.decompose(first)
            with self.assertRaisesRegex(ValueError, "already used by lemma"):
                self.decompose(second)
            self.assertEqual(store.resolve_lemma("p", first)["name"], first)
            with self.assertRaises(KeyError):
                store.resolve_lemma("p", second)

    def test_blueprint_refuses_an_id_collision(self) -> None:
        with self.assertRaisesRegex(ValueError, "already used by lemma"):
            store.bulk_register_blueprint(
                project_id="p",
                modules=[
                    {"name": "bound₁", "module_path": "src/Lemmas/A.lean", "statement": "True"},
                    {"name": "bound₂", "module_path": "src/Lemmas/B.lean", "statement": "True"},
                ],
            )

    def test_colliding_root_names_are_refused_before_anything_is_written(self) -> None:
        with self.assertRaisesRegex(ValueError, "already used by lemma"):
            lean_project.init_project(
                project_id="pftest-never-created", title="t",
                challenge_code="theorem step₁ : True := by sorry\ntheorem step₂ : True := by sorry\n",
            )
        self.assertIsNone(store.get_project("pftest-never-created"))
        self.assertFalse((_util.WS_ROOT / "pftest-never-created").exists())

    def test_default_module_paths_never_merge_distinct_names(self) -> None:
        for first, second in (("foo_bar", "fooBar"), ("bound_1", "bound1"), ("Bar", "bar")):
            subs = [{"name": first, "statement": "True"}, {"name": second, "statement": "True"}]
            with self.assertRaisesRegex(ValueError, "already belongs to lemma"):
                lean_project.assign_module_paths("p", subs)
        self.decompose("helper_one")  # registered at upstream's store default, src/Lemmas/helper_one.lean
        subs = [{"name": "helper_one", "statement": "True"}, {"name": "HelperOne", "statement": "True"}]
        lean_project.assign_module_paths("p", subs)
        self.assertEqual([s["module_path"] for s in subs], ["src/Lemmas/helper_one.lean", "src/Lemmas/HelperOne.lean"])
        with self.assertRaisesRegex(ValueError, "already belongs to lemma"):
            lean_project.assign_module_paths("p", [{"name": "other", "module_path": "src/Lemmas/helper_one.lean"}])
        # every root lives in src/Main.lean; that sharing is by design
        lean_project.assign_module_paths("p", [{"name": "foo", "statement": "True"}])


if __name__ == "__main__":
    unittest.main()
