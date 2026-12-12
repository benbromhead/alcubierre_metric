import Mathlib

open Real MeasureTheory

noncomputable section
namespace PlaneQ

/-- `N = η(dψ, dψ) = -2 ψ_s ψ_u` along the geodesic. -/
def NQ (p q : ℝ → ℝ) (l : ℝ) : ℝ := -2 * p l * q l

/-- Data of a plane-symmetric conformally flat metric `g = ψ(s,u)⁻² η`, `η = -2 ds du + dx² + dy²`,
along one complete null geodesic of the family `s = const` (or, with the roles of `s` and `u`
exchanged, `u = const`), as functions of its affine parameter `l ∈ ℝ` (`d/dl = ψ² ∂` along the line):
`ψ`; `q`, `r` the first and second chart derivatives of `ψ` along the line; `p` the chart derivative
in the other null direction; `lam = λ⊥ = -2ψψ_su + 6ψ_sψ_u` the double (real) transverse Ricci
eigenvalue, whence `∂p = ψ_su = (6pq - lam)/(2ψ)`; `w` the second chart derivative in the other null
direction. `perp` and `pair` are the `β`-clause of literal `A_small[α, β; c]` on the geodesic: the two
remaining Ricci eigenvalues are `2λ⊥ + 3N ± 2ψ √(ψ_ss ψ_uu)`, real iff `ψ_ss ψ_uu ≥ 0`. -/
structure QLine (β c : ℝ) (ψ q r p lam w : ℝ → ℝ) : Prop where
  pos : ∀ l, 0 < ψ l
  dψ : ∀ l, HasDerivAt ψ (ψ l ^ 2 * q l) l
  dq : ∀ l, HasDerivAt q (ψ l ^ 2 * r l) l
  dp : ∀ l, HasDerivAt p (ψ l * (6 * p l * q l - lam l) / 2) l
  rcont : Continuous r
  perp : ∀ l, |β| * |lam l| ≤ c
  pair : ∀ l, 0 ≤ w l * r l →
    |β| * |2 * lam l + 3 * NQ p q l + 2 * ψ l * Real.sqrt (w l * r l)| ≤ c ∧
    |β| * |2 * lam l + 3 * NQ p q l - 2 * ψ l * Real.sqrt (w l * r l)| ≤ c

/-- **Theorem Q (plane-symmetric conformally flat metrics): literal small curvature and null
completeness bound the conformal gradient; uniform small-curvature rigidity.**
(1) Along a complete null geodesic (`QLine`, all functions defined for every real affine parameter):
at every point where the second derivative of `ψ` along the line is positive, `|β| |N| ≤ c`.
(Otherwise the Ricci pair is complex there, `|N|` is non-decreasing along the half line on which `ψ`
increases, `ψ` stays convex and `1/ψ` reaches `0` at a finite affine parameter.)
(2) Two complete null geodesics through one point, one of each family (the data of the second are
those of the first with the two null directions exchanged at the common point `l = 0`):
`|β| |N| ≤ c` at that point. No energy condition and no sign of `β` is used in (1), (2).
(3) Rigidity with the uniform constant `c ≤ 3/20`: along a complete null geodesic with
`f = 1 - (α/3) R ≥ 1 - c/3`, `f' = f1`, `f1' = (f + 2βN) κ - T` (`κ = R_kk = 2ψ³r`, `T ≥ 0` the
null-null component of the classical part `G - T^Q[α, β]`; primes are affine derivatives),
`|β| |λ⊥| ≤ c` and `|β| |N| ≤ c`: `ψ` is constant on the geodesic (`q = 0`, `r = 0`).
(4) The hypotheses are satisfiable: Minkowski space (`ψ ≡ 1`), every `β` and `c ≥ 0`. -/
theorem plane_q :
    -- (1) Theorem Q on one complete null geodesic
    (∀ (β c : ℝ) (ψ q r p lam w : ℝ → ℝ), QLine β c ψ q r p lam w →
      ∀ l, 0 < r l → |β| * |NQ p q l| ≤ c) ∧
    -- (2) two complete null geodesics through one point
    (∀ (β c : ℝ) (ψ₁ q₁ r₁ p₁ lam₁ w₁ ψ₂ q₂ r₂ p₂ lam₂ w₂ : ℝ → ℝ),
      QLine β c ψ₁ q₁ r₁ p₁ lam₁ w₁ → QLine β c ψ₂ q₂ r₂ p₂ lam₂ w₂ →
      q₂ 0 = p₁ 0 → p₂ 0 = q₁ 0 → r₂ 0 = w₁ 0 →
      |β| * |NQ p₁ q₁ 0| ≤ c) ∧
    -- (3) rigidity with uniform `c ≤ 3/20`
    (∀ (β c : ℝ) (ψ q r p lam f f1 T : ℝ → ℝ), c ≤ 3 / 20 →
      (∀ l, 0 < ψ l) →
      (∀ l, HasDerivAt ψ (ψ l ^ 2 * q l) l) →
      (∀ l, HasDerivAt q (ψ l ^ 2 * r l) l) →
      (∀ l, HasDerivAt p (ψ l * (6 * p l * q l - lam l) / 2) l) →
      (∀ l, HasDerivAt f (f1 l) l) →
      (∀ l, HasDerivAt f1 ((f l + 2 * β * NQ p q l) * (2 * ψ l ^ 3 * r l) - T l) l) →
      (∀ l, 0 ≤ T l) → (∀ l, 1 - c / 3 ≤ f l) →
      (∀ l, |β| * |lam l| ≤ c) → (∀ l, |β| * |NQ p q l| ≤ c) →
      ∀ l, q l = 0 ∧ r l = 0) ∧
    -- (4) satisfiable
    (∀ β c : ℝ, 0 ≤ c →
      QLine β c (fun _ => 1) (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun _ => 0)) := by
  sorry

end PlaneQ
