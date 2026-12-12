import Mathlib

open scoped InnerProductSpace
open MeasureTheory
noncomputable section
namespace Pulse

abbrev Space := EuclideanSpace ℝ (Fin 3)

-- Pure or countable normal mixture, with probabilities absorbed in the vectors.
-- Each q n is its component's free energy quadratic form; no spectral gap.
structure EndData {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] (Ω : H) where
  v : ℕ → H
  q : ℕ → ℝ
  traceOne : HasSum (fun i => ⟪v i, v i⟫_ℂ) 1
  positive : ∀ i, 0 ≤ q i
  ground : ∀ i, q i = 0 → ∃ c : ℂ, v i = c • Ω
  rho : Space → ℝ
  finite : Integrable rho
  hamiltonian : HasSum q (∫ x, rho x)

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  {Ω : H}

def expect (e : EndData Ω) (A : H →L[ℂ] H) : ℂ := ∑' i, ⟪e.v i, A (e.v i)⟫_ℂ

-- Algebra elements may be noncommutative; π is their common reference representation.
-- α takes the perturbed outgoing observable back to the initial algebra relative to free evolution.
structure Experiment (G D : Type) [Monoid G] (Ω : H) where
  incoming : EndData Ω
  outgoing : EndData Ω
  unit : ‖Ω‖ = 1
  π : G →* (H →L[ℂ] H)
  α : G →* G
  transport : ∀ A, expect incoming (π (α A)) = expect outgoing (π A)
  exterior : D → G
  fixed : ∀ d, α (exterior d) = exterior d
  adjoints : ∀ d, ∃ e, π (exterior e) = ContinuousLinearMap.adjoint (π (exterior d))
  cyclic : DenseRange (fun d => π (exterior d) Ω)

variable {G D : Type} [Monoid G]

def change (E : Experiment G D Ω) : Prop := ∃ A, E.π (E.α A) ≠ E.π A

def lostCommutation (E : Experiment G D Ω) : Prop :=
  ∃ A B, Commute (E.π A) (E.π B) ∧ ¬ Commute (E.π A) (E.π (E.α B))

-- Flat end equations may contain a spatially constant vacuum offset, not assumed zero.
def flat (e : EndData Ω) : Prop := ∃ c : ℝ, ∀ᵐ x, e.rho x = c

theorem localized_scattering (E : Experiment G D Ω) :
    (∀ (e : EndData Ω) (A : H →L[ℂ] H), Summable (fun i => ⟪e.v i, A (e.v i)⟫_ℂ)) ∧
    (change E → 0 < (∫ x, E.incoming.rho x) + (∫ x, E.outgoing.rho x)) ∧
    (flat E.incoming → flat E.outgoing →
      (∀ A, E.π (E.α A) = E.π A) ∧ ¬ lostCommutation E) := by sorry

end Pulse
end
