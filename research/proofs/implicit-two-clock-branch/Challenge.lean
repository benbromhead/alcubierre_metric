import Mathlib

open Filter Topology

/-- An implicit field equation and an implicit fixed-areal-radius endpoint.
Only derivatives of ambient maps are supplied, not derivatives along a branch. -/
theorem compactClockLift28
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    (Φ : ℝ × E → F) (D : ℝ × E →L[ℝ] F) (v : E)
    (h0 : Φ (0, 0) = 0) (hd : HasStrictFDerivAt Φ D (0, 0))
    (hi : (D.comp (ContinuousLinearMap.inr ℝ ℝ E)).IsInvertible) (hv : D (1, v) = 0)
    (R I U V : ℝ) (hr : 0 < R)
    (A J N : E × ℝ → ℝ) (DA DJ DN : E × ℝ →L[ℝ] ℝ)
    (ha0 : A (0, R) = R) (ha : HasStrictFDerivAt A DA (0, R))
    (hav : DA (v, 0) = R * V) (hal : DA (0, 1) = 1)
    (hj0 : J (0, R) = R) (hj : HasFDerivAt J DJ (0, R))
    (hjv : DJ (v, 0) = I) (hjl : DJ (0, 1) = 1)
    (hn0 : N (0, R) = 1) (hn : HasFDerivAt N DN (0, R))
    (hnv : DN (v, 0) = -U) (hnl : DN (0, 1) = 0)
    (hinf : I - R * V < 0) (hrec : I - R * (U + V) < 0) :
    ∃ (γ : ℝ → E) (l : ℝ → ℝ), γ 0 = 0 ∧ l 0 = R ∧
      HasDerivAt γ v 0 ∧ HasDerivAt l (-(R * V)) 0 ∧
      (∀ᶠ t in 𝓝 (0 : ℝ), ContinuousAt γ t ∧ ContinuousAt l t ∧
        Φ (t, γ t) = 0 ∧ A (γ t, l t) = R ∧ 0 < l t) ∧
      (∀ᶠ p in 𝓝 ((0, 0) : ℝ × E), Φ p = 0 ↔ γ p.1 = p.2) ∧
      HasDerivAt (fun t => J (γ t, l t)) (I - R * V) 0 ∧
      HasDerivAt (fun t => N (γ t, l t) * J (γ t, l t)) (I - R * (U + V)) 0 ∧
      (∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < J (γ t, l t) ∧ J (γ t, l t) < R ∧
        0 < N (γ t, l t) * J (γ t, l t) ∧ N (γ t, l t) * J (γ t, l t) < R) := by sorry
