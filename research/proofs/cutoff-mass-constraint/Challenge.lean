import Mathlib

open MeasureTheory Filter Topology

noncomputable section
namespace ADM28

abbrev Space := EuclideanSpace ℝ (Fin 3)

def cut (u : ℝ) := Real.smoothTransition (2 - u)

def flux (g : ℝ → ℝ) (R : ℝ) : ℝ :=
  ∫ u in (0 : ℝ)..2, cut u * (deriv g (R * u) * R)

def pair (X A : Space → ℝ) (R : ℝ) : ℝ :=
  R * ∫ k : Space, X k * A (R • k)

def vacuum (X Y A B : Space → ℝ) (R : ℝ) : ℝ :=
  pair X A R + pair Y B R - 2 * Real.log R * pair Y A R

def energy (μ : Measure Space) (ρ : Space → ℝ) (R : ℝ) : ℝ :=
  ∫ x, cut (‖x‖ / R) * ρ x ∂μ

def dominant (t : Fin 4 → Fin 4 → ℝ) : Prop :=
  ∀ i j, 0 ≤ t 0 0 + t i 0 + t 0 j + t i j ∧
    0 ≤ t 0 0 + t i 0 - t 0 j - t i j ∧
    0 ≤ t 0 0 - t i 0 + t 0 j - t i j ∧
    0 ≤ t 0 0 - t i 0 - t 0 j + t i j

/-- A regular signed mass jet, a two-channel static response and an emerging
material tensor. Only finite-radius balances are assumed, not their limits. -/
theorem cutoff_mass (G M : ℝ) (hG : 0 < G) (g : ℝ → ℝ)
    (hg : ContDiff ℝ 1 g) (hc : g 0 = 0) (hend : Tendsto g atTop (𝓝 M))
    (X Y A B : Space → ℝ) (hx : MemLp X 2) (hy : MemLp Y 2)
    (ha : MemLp A 2) (hb : MemLp B 2)
    (μ : Measure Space) [IsLocallyFiniteMeasure μ]
    (T : Space → Fin 4 → Fin 4 → ℝ) (ht : LocallyIntegrable (fun x => T x 0 0) μ)
    (eqn : ∀ᶠ R in atTop, flux g R =
      G * (energy μ (fun x => T x 0 0) R + vacuum X Y A B R)) :
    Tendsto (flux g) atTop (𝓝 M) ∧ Tendsto (vacuum X Y A B) atTop (𝓝 0) ∧
    Tendsto (energy μ (fun x => T x 0 0)) atTop (𝓝 (M / G)) ∧
    ((∀ᵐ x ∂μ, dominant (T x)) → 0 ≤ M ∧ (M = 0 → ∀ᵐ x ∂μ, T x = 0)) := by
  sorry

end ADM28
