import Mathlib

open Real Filter Topology Set

noncomputable section
namespace CovariantPump

/-- `Qf T k = η_ab v^a v^b` with `v^a = T^{ab} k_b`, `η = diag(-1,1,1,1)` (orthonormal components). -/
def Qf (T : Fin 4 → Fin 4 → ℝ) (k : Fin 4 → ℝ) : ℝ :=
  -(∑ b, T 0 b * k b) ^ 2 + (∑ b, T 1 b * k b) ^ 2 + (∑ b, T 2 b * k b) ^ 2
    + (∑ b, T 3 b * k b) ^ 2

/-- `Sf T k = T^{ab} k_a k_b`. -/
def Sf (T : Fin 4 → Fin 4 → ℝ) (k : Fin 4 → ℝ) : ℝ := ∑ a, ∑ b, T a b * k a * k b

/-- `k` is a null covector of `η = diag(-1,1,1,1)`. -/
def IsNull (k : Fin 4 → ℝ) : Prop := k 0 ^ 2 = k 1 ^ 2 + k 2 ^ 2 + k 3 ^ 2

/-- Hawking–Ellis canonical forms (arXiv:1702.05915, sec. 2.1), as `T^{ab}` in an orthonormal frame. -/
def typeI (ρ p1 p2 p3 : ℝ) : Fin 4 → Fin 4 → ℝ := !![ρ, 0, 0, 0; 0, p1, 0, 0; 0, 0, p2, 0; 0, 0, 0, p3]
def typeII (μ f p2 p3 : ℝ) : Fin 4 → Fin 4 → ℝ :=
  !![μ + f, f, 0, 0; f, -μ + f, 0, 0; 0, 0, p2, 0; 0, 0, 0, p3]
def typeIII (ρ f p : ℝ) : Fin 4 → Fin 4 → ℝ := !![ρ, 0, f, 0; 0, -ρ, f, 0; f, f, -ρ, 0; 0, 0, 0, p]
def typeIV (ρ f p1 p2 : ℝ) : Fin 4 → Fin 4 → ℝ := !![ρ, f, 0, 0; f, -ρ, 0, 0; 0, 0, p1, 0; 0, 0, 0, p2]

/-- (A) Pump bound: for every Hawking–Ellis canonical form whose real eigenvalues and real parts of
complex eigenvalues have modulus `≤ Λ` (the parameter `f` is FREE: null-dust, type III and imaginary
parts are unbounded), and every null `k`: `η(Tk, Tk) ≥ -2 Λ |T(k,k)|`.
(B) Covariant line rigidity. Along one complete null line (`ψ > 0`, `∫ψ⁻² = ∞` at both ends), with
NEC in the form `0 ≤ (2+2e)ψ'' - 2ψ'e' - ψe'' + (β/ψ) nP`, `|e| ≤ 1/4` and `β · nP ≤ 0`: `ψ' ≡ 0`. -/
theorem covariant_pump :
    (∀ (Λ : ℝ) (k : Fin 4 → ℝ), IsNull k →
      (∀ ρ p1 p2 p3 : ℝ, |ρ| ≤ Λ → |p1| ≤ Λ → |p2| ≤ Λ → |p3| ≤ Λ →
        -2 * Λ * |Sf (typeI ρ p1 p2 p3) k| ≤ Qf (typeI ρ p1 p2 p3) k) ∧
      (∀ μ f p2 p3 : ℝ, |μ| ≤ Λ → |p2| ≤ Λ → |p3| ≤ Λ →
        -2 * Λ * |Sf (typeII μ f p2 p3) k| ≤ Qf (typeII μ f p2 p3) k) ∧
      (∀ ρ f p : ℝ, |ρ| ≤ Λ → |p| ≤ Λ →
        -2 * Λ * |Sf (typeIII ρ f p) k| ≤ Qf (typeIII ρ f p) k) ∧
      (∀ ρ f p1 p2 : ℝ, |ρ| ≤ Λ → |p1| ≤ Λ → |p2| ≤ Λ →
        -2 * Λ * |Sf (typeIV ρ f p1 p2) k| ≤ Qf (typeIV ρ f p1 p2) k)) ∧
    (∀ (β : ℝ) (ψ ψ1 ψ2 e e1 e2 nP : ℝ → ℝ),
      (∀ u, HasDerivAt ψ (ψ1 u) u) → (∀ u, HasDerivAt ψ1 (ψ2 u) u) →
      (∀ u, HasDerivAt e (e1 u) u) → (∀ u, HasDerivAt e1 (e2 u) u) →
      (∀ u, 0 < ψ u) → (∀ u, |e u| ≤ 1 / 4) → (∀ u, β * nP u ≤ 0) →
      (∀ u, 0 ≤ (2 + 2 * e u) * ψ2 u - 2 * ψ1 u * e1 u - ψ u * e2 u + β / ψ u * nP u) →
      Tendsto (fun t => ∫ u in (0:ℝ)..t, 1 / ψ u ^ 2) atTop atTop →
      Tendsto (fun t => ∫ u in t..(0:ℝ), 1 / ψ u ^ 2) atBot atTop →
      ∀ u, ψ1 u = 0) := by
  sorry

end CovariantPump
