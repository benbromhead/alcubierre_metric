import Mathlib

/-!
# Frozen-scalaron kernel (round 2, task #435, `anec-boost-frozen`)

Canonical-form algebra behind Theorem F of `boost.md`. At a point of a spacetime, write the trace-adjusted
Ricci tensor `A = Ric - (R/3) g` in a Hawking–Ellis canonical orthonormal frame (arXiv:1702.05915 §2.1,
eqs. 2.9, 2.11, 2.16, 2.18; upper indices `T^{ab}`, `η = diag(-1,1,1,1)`). Where the scalar curvature has
vanishing Hessian, the classical part of the anomaly model satisfies `S_cl(k,k) = B(k,k)` for null `k`,
with `B = (1+e) A + b A η A` (`e = -(α/3) R`, `b = β`). The clauses say: under the spectral condition,
NEC of `B` forces NEC of `A` for types I and II, and `B` always violates NEC for genuine types III and IV.
Clause 5 is the arithmetic that turns literal small curvature into the spectral condition.
Physics enters only through these explicit definitions; nothing here is a statement about quantum fields.
-/

namespace BoostFrozen

open Matrix

/-- Minkowski metric `η = diag(-1, 1, 1, 1)`. -/
def eta : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![-1, 1, 1, 1]

/-- Quadratic form `T^{ab} k_a k_b` of an upper-index tensor on a vector `k^a` (`k_a = η k`). -/
def form (T : Matrix (Fin 4) (Fin 4) ℝ) (k : Fin 4 → ℝ) : ℝ :=
  dotProduct (eta *ᵥ k) (T *ᵥ (eta *ᵥ k))

/-- `k` is a null vector of `η`. -/
def IsNull (k : Fin 4 → ℝ) : Prop := k 0 ^ 2 = k 1 ^ 2 + k 2 ^ 2 + k 3 ^ 2

/-- Null energy condition of an upper-index symmetric tensor. -/
def NEC (T : Matrix (Fin 4) (Fin 4) ℝ) : Prop := ∀ k : Fin 4 → ℝ, IsNull k → 0 ≤ form T k

/-- `B = (1+e) T + b T η T`: the null-null part of `S_cl` at a point with frozen scalaron. -/
def Bmap (e b : ℝ) (T : Matrix (Fin 4) (Fin 4) ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (1 + e) • T + b • (T * eta * T)

/-- Hawking–Ellis type I (eq. 2.9). -/
def typeI (ρ p1 p2 p3 : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![ρ, 0, 0, 0; 0, p1, 0, 0; 0, 0, p2, 0; 0, 0, 0, p3]

/-- Hawking–Ellis type II (eq. 2.11). -/
def typeII (μ f p2 p3 : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![μ + f, f, 0, 0; f, -μ + f, 0, 0; 0, 0, p2, 0; 0, 0, 0, p3]

/-- Hawking–Ellis type III (eq. 2.16). -/
def typeIII (ρ f p : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![ρ, 0, f, 0; 0, -ρ, f, 0; f, f, -ρ, 0; 0, 0, 0, p]

/-- Hawking–Ellis type IV (eq. 2.18). -/
def typeIV (ρ f p1 p2 : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![ρ, f, 0, 0; f, -ρ, 0, 0; 0, 0, p1, 0; 0, 0, 0, p2]

/-- **Frozen-scalaron kernel.**
(1) type I and (2) type II: under the spectral condition, NEC of `B` implies NEC of the tensor;
(3) type III and (4) type IV with `f ≠ 0`: `B` violates NEC whenever `1 + e - 2 b ρ ≠ 0`;
(5) literal smallness `|α||R| ≤ c`, `|β||x|, |β||y| ≤ c + |β||R|/2`, `c (7 + 3|β|/|α|) < 3` gives the
spectral inequality `0 < 1 - α R/3 + β (x + y)`. -/
theorem frozen_kernel :
    (∀ e b ρ p1 p2 p3 : ℝ, 0 < 1 + e + b * (p1 - ρ) → 0 < 1 + e + b * (p2 - ρ) →
        0 < 1 + e + b * (p3 - ρ) → NEC (Bmap e b (typeI ρ p1 p2 p3)) → NEC (typeI ρ p1 p2 p3)) ∧
    (∀ e b μ f p2 p3 : ℝ, 0 < 1 + e - 2 * b * μ → 0 < 1 + e + b * (p2 - μ) →
        0 < 1 + e + b * (p3 - μ) → NEC (Bmap e b (typeII μ f p2 p3)) → NEC (typeII μ f p2 p3)) ∧
    (∀ e b ρ f p : ℝ, 1 + e - 2 * b * ρ ≠ 0 → f ≠ 0 → ¬ NEC (Bmap e b (typeIII ρ f p))) ∧
    (∀ e b ρ f p1 p2 : ℝ, 1 + e - 2 * b * ρ ≠ 0 → f ≠ 0 → ¬ NEC (Bmap e b (typeIV ρ f p1 p2))) ∧
    (∀ α β c R x y : ℝ, α ≠ 0 → |α| * |R| ≤ c → |β| * |x| ≤ c + |β| * |R| / 2 →
        |β| * |y| ≤ c + |β| * |R| / 2 → c * (7 + 3 * |β| / |α|) < 3 →
        0 < 1 - α * R / 3 + β * (x + y)) := by
  sorry

end BoostFrozen
