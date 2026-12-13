import Mathlib

open MeasureTheory Set Real Filter Topology

noncomputable section
namespace Joint28

def symbol (d z : ℝ) : ℝ := d + (1 - d) * (1 + z ^ 2 * (2 * log z - 1))

def shell (μ : Measure ℝ) (z : ℝ) : ℝ := ∫ y, sinc (z * y) ∂μ

def numerator (μ : Measure ℝ) (c z : ℝ) : ℝ :=
  shell μ z * ((∫ t in (0 : ℝ)..2 * π, sinc (z * t)) - c * (2 * π) * sinc (z * (2 * π)))

def shift (μ : Measure ℝ) (M c d : ℝ) : ℝ :=
  4 * M / π * (∫ z in Ioi (0 : ℝ), numerator μ c z / symbol d z) - (1 - c) * M / 2

def weight (μ ν : Measure ℝ) (z : ℝ) : ℝ := z^2 * shell μ z * shell ν z

def sampled (μ ν : Measure ℝ) (d w r : ℝ) : ℝ :=
  w * (∫ z in Ioi (0 : ℝ), weight μ ν z / symbol d z) + r

/-- One field operator with two source coordinates, one sampled observable, and
an implicitly calibrated endpoint on the first branch. All derivative data are
ambient. The positive-gap threshold precedes the nonlinear problem data. -/
theorem simultaneous_branches (A B ν : Measure ℝ)
    [IsProbabilityMeasure A] [IsProbabilityMeasure B] [IsProbabilityMeasure ν]
    (hA : ∀ᵐ y ∂A, y ∈ Icc (4 : ℝ) 5)
    (hB : ∀ᵐ y ∂B, y ∈ Icc (3/2 : ℝ) 2)
    (hν : ∀ᵐ y ∂ν, y ∈ Ioc (0 : ℝ) 1)
    (hint : Integrable (fun y : ℝ => y⁻¹) ν)
    (M m C : ℝ) (hM : 0 < M) (hm : 0 < m) :
    ∃ e ∈ Ioc (0 : ℝ) (1/2), ∀ d ∈ Ioo (0 : ℝ) e,
      (∀ z > (0 : ℝ), d ≤ symbol d z) ∧ symbol d 1 = d ∧
      (∀ c : ℝ, IntegrableOn (fun z => numerator A c z / symbol d z) (Ioi 0)) ∧
      IntegrableOn (fun z => weight A ν z / symbol d z) (Ioi 0) ∧
      IntegrableOn (fun z => weight B ν z / symbol d z) (Ioi 0) ∧
      ∀ {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
        [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
        (Φ : (ℝ × ℝ) × E → F) (D : (ℝ × ℝ) × E →L[ℝ] F) (a b : E),
        Φ (0, 0) = 0 → HasStrictFDerivAt Φ D (0, 0) →
        (D.comp (ContinuousLinearMap.inr ℝ (ℝ × ℝ) E)).IsInvertible →
        D ((1, 0), a) = 0 → D ((0, 1), b) = 0 →
        ∀ (Q : E → ℝ) (DQ : E →L[ℝ] ℝ) (w u v : ℝ),
        Q 0 = 0 → HasFDerivAt Q DQ 0 → m ≤ w → |u| ≤ |C| → |v| ≤ |C| →
        DQ a = sampled A ν d (M*w) u → DQ b = sampled B ν d (M*w) v →
        ∀ (R I U V δ : ℝ) (P J N : E × ℝ → ℝ) (DP DJ DN : E × ℝ →L[ℝ] ℝ),
        0 < R → P (0, R) = R → HasStrictFDerivAt P DP (0, R) →
        DP (a, 0) = R * V → DP (0, 1) = 1 →
        J (0, R) = R → HasFDerivAt J DJ (0, R) → DJ (a, 0) = I → DJ (0, 1) = 1 →
        N (0, R) = 1 → HasFDerivAt N DN (0, R) → DN (a, 0) = -U → DN (0, 1) = 0 →
        δ ≤ M/3 → I - R * V = shift A M (1/3) d + δ →
        I - R * (U + V) = shift A M 1 d →
        ∃ (γ η : ℝ → E) (l : ℝ → ℝ), γ 0 = 0 ∧ η 0 = 0 ∧ l 0 = R ∧
          HasDerivAt γ a 0 ∧ HasDerivAt η b 0 ∧ HasDerivAt l (-(R * V)) 0 ∧
          (∀ᶠ p in 𝓝 ((0, 0) : ℝ × E),
            (Φ ((p.1, 0), p.2) = 0 ↔ γ p.1 = p.2) ∧
            (Φ ((0, p.1), p.2) = 0 ↔ η p.1 = p.2)) ∧
          (∀ᶠ t in 𝓝[>] (0 : ℝ), ContinuousAt γ t ∧ ContinuousAt η t ∧ ContinuousAt l t ∧
            Φ ((t, 0), γ t) = 0 ∧ Φ ((0, t), η t) = 0 ∧
            Q (γ t) < 0 ∧ 0 < Q (η t) ∧
            P (γ t, l t) = R ∧ 0 < l t ∧ 0 < J (γ t, l t) ∧ J (γ t, l t) < R ∧
            0 < N (γ t, l t) * J (γ t, l t) ∧ N (γ t, l t) * J (γ t, l t) < R) := by
  sorry

end Joint28
