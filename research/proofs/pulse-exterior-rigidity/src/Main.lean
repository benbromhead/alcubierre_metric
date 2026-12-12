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

omit [CompleteSpace H] in
private theorem flat_zero (e : EndData Ω) (h : flat e) : (∫ x, e.rho x) = 0 := by
  obtain ⟨c, hc⟩ := h
  have hconst : Integrable (fun _ : Space => c) := e.finite.congr hc
  have hc0 : c = 0 := by
    rcases integrable_const_iff.mp hconst with hzero | hfin
    · exact hzero
    · exact False.elim ((measure_lt_top (volume : Measure Space) Set.univ).ne
        (measure_univ_of_isAddLeftInvariant volume))
  rw [integral_congr_ae (show e.rho =ᵐ[volume] fun _ => c from hc), hc0]
  simp

omit [CompleteSpace H] in
private theorem ground_expect (e : EndData Ω) (hu : ‖Ω‖ = 1)
    (hz : (∫ x, e.rho x) = 0) (A : H →L[ℂ] H) :
    expect e A = ⟪Ω, A Ω⟫_ℂ := by
  have hs : HasSum (fun i => ⟪e.v i, A (e.v i)⟫_ℂ) (1 * ⟪Ω, A Ω⟫_ℂ) := by
    refine (e.traceOne.mul_right _).congr_fun ?_
    intro i
    have hq := le_hasSum e.hamiltonian i (fun j _ => e.positive j)
    obtain ⟨c, hc⟩ := e.ground i (le_antisymm (hq.trans_eq hz) (e.positive i))
    rw [hc, map_smul, inner_smul_left, inner_smul_right, inner_smul_left,
      inner_smul_right, inner_self_eq_norm_sq_to_K, hu]
    simp [mul_assoc]
  simpa [expect] using hs.tsum_eq

private theorem rigid (E : Experiment G D Ω)
    (hin : (∫ x, E.incoming.rho x) = 0) (hout : (∫ x, E.outgoing.rho x) = 0) :
    ∀ A, E.π (E.α A) = E.π A := by
  intro A
  apply ContinuousLinearMap.ext
  intro x
  refine E.cyclic.induction_on x (isClosed_eq (E.π (E.α A)).continuous (E.π A).continuous) ?_
  intro d
  apply ext_inner_left ℂ
  intro y
  refine E.cyclic.induction_on y (isClosed_eq (continuous_id.inner continuous_const)
    (continuous_id.inner continuous_const)) ?_
  intro a
  obtain ⟨e, he⟩ := E.adjoints a
  have ht := E.transport (E.exterior e * (A * E.exterior d))
  rw [ground_expect _ E.unit hin, ground_expect _ E.unit hout] at ht
  simpa only [map_mul, E.fixed, he, mul_apply_eq_comp,
    ContinuousLinearMap.adjoint_inner_right] using ht

theorem localized_scattering (E : Experiment G D Ω) :
    (∀ (e : EndData Ω) (A : H →L[ℂ] H), Summable (fun i => ⟪e.v i, A (e.v i)⟫_ℂ)) ∧
    (change E → 0 < (∫ x, E.incoming.rho x) + (∫ x, E.outgoing.rho x)) ∧
    (flat E.incoming → flat E.outgoing →
      (∀ A, E.π (E.α A) = E.π A) ∧ ¬ lostCommutation E) := by
  refine ⟨?_, ?_, ?_⟩
  · intro e A
    refine Summable.of_norm_bounded (e.traceOne.summable.norm.mul_left ‖A‖) ?_
    intro i
    refine (norm_inner_le_norm _ _).trans ((mul_le_mul_of_nonneg_left
      (A.le_opNorm (e.v i)) (norm_nonneg (e.v i))).trans ?_)
    rw [inner_self_eq_norm_sq_to_K, norm_pow, RCLike.norm_ofReal, abs_norm, sq]
    exact le_of_eq (mul_left_comm _ _ _)
  · rintro ⟨A, hA⟩
    have hi := HasSum.nonneg E.incoming.positive E.incoming.hamiltonian
    have ho := HasSum.nonneg E.outgoing.positive E.outgoing.hamiltonian
    by_contra! h
    exact hA (rigid E (by linarith) (by linarith) A)
  · intro hi ho
    have h := rigid E (flat_zero _ hi) (flat_zero _ ho)
    refine ⟨h, ?_⟩
    rintro ⟨A, B, hab, hnot⟩
    rw [h B] at hnot
    exact hnot hab

end Pulse
end
