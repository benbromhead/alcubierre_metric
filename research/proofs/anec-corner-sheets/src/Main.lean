import Mathlib

/-!
# anec-corner-sheets (task #519, corner {α = 0, β < 0}, NEC law): sheet algebra of Theorems A′ and B

corner3.md §3 (A′ case analysis) and §3.1 (B2–B4). Units: AdS_L factors u_A = a + p·X − (m/2) η(X,X) with
|du_A|² + 2 m u_A = 1/L². A centred factor on a hyperboloid η(X − X₀, X − X₀) = σR² (σ = +1 one-sheeted,
σ = −1 two-sheeted) has |du_A|² = σ m² R² there. Spatial vectors are `Fin 3 → ℝ`, `dot3` the Euclidean product.
-/

namespace Corner3H

/-- Euclidean dot product on ℝ³. -/
def dot3 (a b : Fin 3 → ℝ) : ℝ := ∑ i, a i * b i

/-- Statement (seven clauses):
(1) one-sheeted hyperboloid: the totally-geodesic relation u₁ = −mR² and the AdS normalisation
    m²R² + 2mu₁ = 1/L² are incompatible;
(2) timelike hyperplane: a normal gradient p with ⟨p,n⟩ = 0 cannot have p² = 1/L²;
(3) two-sheeted sheet: −m²R² + 2mu₁ = 1/L², u₁ = mR², u₁ > 0 force m = 1/(LR) and u₁ = R/L;
(4) radial null derivative on a sheet: with P − X₀ = R(cosh χ, sinh χ ω), |ω| = 1, k = (1, ω),
    −η(P − X₀, k)/(LR) = e^{−χ}/L, and along P + s k: −η = R² + 2 s R e^{−χ};
(5) a spacelike D = (D⁰, D⃗) admits unit ω with −D⁰ + ω·D⃗ > 0 and unit ω with −D⁰ + ω·D⃗ < 0;
(6) τ₁(1, ω₁) − τ₂(1, ω₂) with unit ω's has η-norm 2τ₁τ₂(1 − ω₁·ω₂) (spacelike when τᵢ > 0, ω₁ ≠ ω₂);
(7) null box: for Λ, ε > 0 and ρ = √(Λε), e^{θ} = √(Λ/ε): ρ e^{θ} ≤ √2 Λ and ρ e^{−θ} ≤ √2 ε. -/
theorem corner_sheets :
    (∀ L m R u₁ : ℝ, 0 < L → u₁ = -m * R ^ 2 → m ^ 2 * R ^ 2 + 2 * m * u₁ = 1 / L ^ 2 → False) ∧
    (∀ L p : ℝ, 0 < L → p = 0 → p ^ 2 = 1 / L ^ 2 → False) ∧
    (∀ L m R u₁ : ℝ, 0 < L → 0 < R → 0 < u₁ → u₁ = m * R ^ 2 →
      -(m ^ 2 * R ^ 2) + 2 * m * u₁ = 1 / L ^ 2 → m = 1 / (L * R) ∧ u₁ = R / L) ∧
    (∀ (L R χ s : ℝ) (ω : Fin 3 → ℝ), 0 < L → 0 < R → dot3 ω ω = 1 →
      (-(-(R * Real.cosh χ) * 1 + R * Real.sinh χ * dot3 ω ω)) / (L * R) = Real.exp (-χ) / L ∧
      -(-(R * Real.cosh χ + s) ^ 2 + (R * Real.sinh χ + s) ^ 2 * dot3 ω ω)
        = R ^ 2 + 2 * s * R * Real.exp (-χ)) ∧
    (∀ (D0 : ℝ) (D : Fin 3 → ℝ), D0 ^ 2 < dot3 D D →
      (∃ ω : Fin 3 → ℝ, dot3 ω ω = 1 ∧ 0 < -D0 + dot3 ω D) ∧
      (∃ ω : Fin 3 → ℝ, dot3 ω ω = 1 ∧ -D0 + dot3 ω D < 0)) ∧
    (∀ (τ₁ τ₂ : ℝ) (ω₁ ω₂ : Fin 3 → ℝ), dot3 ω₁ ω₁ = 1 → dot3 ω₂ ω₂ = 1 →
      -(τ₁ - τ₂) ^ 2 + dot3 (fun i => τ₁ * ω₁ i - τ₂ * ω₂ i) (fun i => τ₁ * ω₁ i - τ₂ * ω₂ i)
        = 2 * τ₁ * τ₂ * (1 - dot3 ω₁ ω₂)) ∧
    (∀ Λ ε : ℝ, 0 < Λ → 0 < ε →
      Real.sqrt (Λ * ε) * Real.sqrt (Λ / ε) ≤ Real.sqrt 2 * Λ ∧
      Real.sqrt (Λ * ε) / Real.sqrt (Λ / ε) ≤ Real.sqrt 2 * ε) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro L m R u₁ hL hu h
    rw [hu] at h
    have : 0 < 1 / L ^ 2 := by positivity
    nlinarith [sq_nonneg (m * R)]
  · intro L p hL hp h
    rw [hp] at h
    have : 0 < 1 / L ^ 2 := by positivity
    linarith [show (0:ℝ) ^ 2 = 0 by norm_num]
  · intro L m R u₁ hL hR hu1 hu h
    rw [hu] at h hu1
    have hm : 0 < m := by
      by_contra hc; push Not at hc
      nlinarith [sq_nonneg R, mul_nonpos_of_nonpos_of_nonneg hc (sq_nonneg R)]
    have h2 : (m * R) ^ 2 = (1 / L) ^ 2 := by rw [div_pow, one_pow]; nlinarith
    have h3 : m * R = 1 / L := by
      have := (sq_eq_sq₀ (by positivity) (by positivity)).mp h2
      exact this
    refine ⟨?_, ?_⟩
    · field_simp
      field_simp at h3
      linarith
    · rw [hu]
      field_simp
      field_simp at h3
      nlinarith
  · intro L R χ s ω hL hR hω
    rw [hω]
    refine ⟨?_, ?_⟩
    · rw [← Real.cosh_sub_sinh]
      field_simp
      ring
    · have h1 : Real.cosh χ ^ 2 - Real.sinh χ ^ 2 = 1 := by
        rw [← Real.cosh_sq_sub_sinh_sq χ]
      rw [← Real.cosh_sub_sinh]
      nlinarith [h1]
  · intro D0 D hD
    have hpos : 0 < dot3 D D := lt_of_le_of_lt (sq_nonneg D0) hD
    set n := Real.sqrt (dot3 D D) with hn
    have hn0 : 0 < n := Real.sqrt_pos.mpr hpos
    have hnn : n * n = dot3 D D := Real.mul_self_sqrt hpos.le
    have habs : |D0| < n := by
      rw [hn]; exact (Real.lt_sqrt (abs_nonneg _)).mpr (by rw [sq_abs]; exact hD)
    have hD0 := abs_lt.mp habs
    refine ⟨⟨fun i => D i / n, ?_, ?_⟩, ⟨fun i => -(D i / n), ?_, ?_⟩⟩
    · simp only [dot3, Fin.sum_univ_three] at hnn ⊢
      field_simp; linarith
    · have : dot3 (fun i => D i / n) D = n := by
        simp only [dot3, Fin.sum_univ_three] at hnn ⊢
        field_simp; linarith
      rw [this]; linarith
    · simp only [dot3, Fin.sum_univ_three] at hnn ⊢
      field_simp; linarith
    · have : dot3 (fun i => -(D i / n)) D = -n := by
        simp only [dot3, Fin.sum_univ_three] at hnn ⊢
        field_simp; linarith
      rw [this]; linarith
  · intro τ₁ τ₂ ω₁ ω₂ h1 h2
    simp only [dot3, Fin.sum_univ_three] at h1 h2 ⊢
    linear_combination (τ₁ ^ 2) * h1 + (τ₂ ^ 2) * h2
  · intro Λ ε hΛ hε
    have e1 : Real.sqrt (Λ * ε) * Real.sqrt (Λ / ε) = Λ := by
      rw [← Real.sqrt_mul (by positivity)]
      rw [show Λ * ε * (Λ / ε) = Λ ^ 2 by field_simp]
      exact Real.sqrt_sq hΛ.le
    have e2 : Real.sqrt (Λ * ε) / Real.sqrt (Λ / ε) = ε := by
      rw [← Real.sqrt_div' (Λ * ε) (by positivity : (0:ℝ) ≤ Λ / ε)]
      rw [show Λ * ε / (Λ / ε) = ε ^ 2 by field_simp]
      exact Real.sqrt_sq hε.le
    have s2 : 1 ≤ Real.sqrt 2 := by
      rw [show (1:ℝ) = Real.sqrt 1 by simp]
      exact Real.sqrt_le_sqrt (by norm_num)
    rw [e1, e2]
    constructor <;> nlinarith

end Corner3H
