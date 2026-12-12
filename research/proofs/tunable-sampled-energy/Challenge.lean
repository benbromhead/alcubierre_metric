import Mathlib
open MeasureTheory Set Filter Topology
open scoped ContDiff
noncomputable section
namespace TunableSample
abbrev Point := Fin 4 → ℝ
abbrev Scalar := Point → ℝ

def partialD (β : Scalar) (p : Point) (i : Fin 4) : ℝ :=
  deriv (fun u : ℝ => β (p + u • Pi.single i (1 : ℝ))) 0

def adm (β : Scalar) (p : Point) : ℝ :=
  let xx := -partialD β p 1
  let xy := -partialD β p 2 / 2
  let xz := -partialD β p 3 / 2
  ((xx + 0 + 0)^2 - (xx^2 + 2*xy^2 + 2*xz^2))/2

def avg (W f : Scalar) := ∫ p, W p * f p

def effective (β : Scalar) (X : Point → Point) (k : ℝ) : Scalar :=
  fun p => adm β (X p) / k

def bare (β : Scalar) (X : Point → Point) (F A : Scalar) (k : ℝ) : Scalar :=
  fun p => F p * (adm β (X p) - 2 * A p * partialD β (X p) 1) / k

def einstein (β : Scalar) (X : Point → Point) (F A : Scalar) (k : ℝ) : Scalar :=
  fun p => (3 * A p ^ 2 - 2 * A p * partialD β (X p) 1 + adm β (X p)) / (k * F p)

structure Patch (B : ℝ → Scalar) (X : ℝ → Point → Point) (W F A : Scalar)
    (c d k : ℝ) : Prop where
  coupling : 0 < k
  slope : d ≠ 0
  window : Continuous W
  compact : HasCompactSupport W
  nonneg : ∀ p, 0 ≤ W p
  normal : (∫ p, W p) = 1
  fc : Continuous F
  fp : ∀ p, 0 < F p
  ac : Continuous A
  margin : ∀ p ∈ Function.support W, d^2 / 4 < 3 * A p ^ 2
  patch : ∀ l ∈ Icc (0 : ℝ) 1, ∀ p ∈ Function.support W,
    ∀ᶠ q in 𝓝 (X l p), B l q = l * (c + d * q 2)

variable {B : ℝ → Scalar} {X : ℝ → Point → Point} {W F A : Scalar} {c d k : ℝ}
theorem tune (H : Patch B X W F A c d k) (z : ℝ)
    (hz : z ∈ Icc (-(d^2)/(4*k)) 0) :
    ∃ l ∈ Icc (0 : ℝ) 1, avg W (effective (B l) (X l) k) = z ∧
      avg W (bare (B l) (X l) F A k) = z * avg W F ∧
      0 < avg W (einstein (B l) (X l) F A k) ∧
      (z < 0 → avg W (bare (B l) (X l) F A k) < 0) := by
  sorry
end TunableSample
