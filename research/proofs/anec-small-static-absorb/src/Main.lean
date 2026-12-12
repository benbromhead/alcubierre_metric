import Mathlib

namespace StaticAbsorb

/-- Static two-variable absorption step (small17 sec. 1), abstract reals at one value of the line
parameter x. `F1` = d/dx of the weighted static functional at k = 1 (before the correction),
`g` = |beta| d/dx Gamma1 (the x-derivative term of the static interpolation identity),
`A` = weighted integral of `psi M_xx`, `H` = Hardy gain, `x, y, z` = weighted norms of `psi_x`,
`psi e_x`, `sqrt|beta| psi d_y psi_x`, `Dl` = squared weighted distance of `psi_x` from its
window-piecewise-constant part, `W0` = uncorrected functional, `Gc` = functional correction,
`P` = weighted mass of `psi^2`.
Hypotheses: (h1) lower bound of `F1` with O(c) remainder and the explicit correlation term `KE x z`;
(h2) reverse Hardy on windows; (h3) cross-NEC window estimate WITHOUT z (static); (h4) static
interpolation with the derivative term `g`; (h5) `W0^2 <= 9 P (H + y^2)`; (h6) `Gc^2 <= d^2 P x^2`;
smallness of the constants (theta > 0 free).
Conclusion: with mu = KE/(2 theta), `F1 + mu g >= (A + H + y^2)/4`, `x^2 <= 2(C1 H + C3 CA A + C3 C2 y^2)`,
and the Riccati bound `(W0 + Gc)^2 <= 4 K P (F1 + mu g)`, K = 18 + 4 d^2 (C1 + C3 CA + C3 C2). -/
theorem static_absorb :
    ∀ (F1 A H x y z Dl g κ KE θ C1 C2 C3 CA CR rz W0 Gc P d : ℝ),
      0 ≤ A → 0 ≤ H → 0 ≤ x → 0 ≤ z → 0 ≤ κ → 0 ≤ KE → 0 < θ →
      0 ≤ C1 → 0 ≤ C2 → 0 ≤ C3 → 0 ≤ CA → 0 ≤ CR → 0 ≤ rz → 0 ≤ P → 0 ≤ d →
      A + H / 2 + y ^ 2 - κ * (x ^ 2 + y ^ 2 + H) - KE * x * z ≤ F1 →
      x ^ 2 ≤ C1 * H + C3 * Dl →
      Dl ≤ CA * A + C2 * y ^ 2 + CR * x ^ 2 →
      z ^ 2 ≤ rz * (x ^ 2 + y ^ 2 + H) + g →
      W0 ^ 2 ≤ 9 * P * (H + y ^ 2) →
      Gc ^ 2 ≤ d ^ 2 * P * x ^ 2 →
      C3 * CR ≤ 1 / 2 →
      (κ + KE * (θ + rz / θ) / 2) * (2 * C1 + 1) ≤ 1 / 4 →
      2 * (κ + KE * (θ + rz / θ) / 2) * (C3 * CA) ≤ 3 / 4 →
      (κ + KE * (θ + rz / θ) / 2) * (2 * (C3 * C2) + 1) ≤ 3 / 4 →
      (A + H + y ^ 2) / 4 ≤ F1 + KE / (2 * θ) * g ∧
      x ^ 2 ≤ 2 * (C1 * H + C3 * CA * A + C3 * C2 * y ^ 2) ∧
      (W0 + Gc) ^ 2 ≤ 4 * (18 + 4 * d ^ 2 * (C1 + C3 * CA + C3 * C2)) * P * (F1 + KE / (2 * θ) * g) := by
  intro F1 A H x y z Dl g κ KE θ C1 C2 C3 CA CR rz W0 Gc P d hA hH hx hz hκ hKE hθ hC1 hC2 hC3 hCA hCR hrz hP hd
    h1 h2 h3 h4 h5 h6 s0 s1 s2 s3
  -- step 1: x^2 bound
  have hS : 0 ≤ C1 * H + C3 * CA * A + C3 * C2 * y ^ 2 := by positivity
  have hx2 : x ^ 2 ≤ 2 * (C1 * H + C3 * CA * A + C3 * C2 * y ^ 2) := by
    have a1 : C3 * Dl ≤ C3 * (CA * A + C2 * y ^ 2 + CR * x ^ 2) := mul_le_mul_of_nonneg_left h3 hC3
    have a2 : C3 * CR * x ^ 2 ≤ (1 / 2) * x ^ 2 := mul_le_mul_of_nonneg_right s0 (sq_nonneg x)
    nlinarith
  -- step 2: correlation term
  set κ' := κ + KE * (θ + rz / θ) / 2 with hκ'
  have hQ : 0 ≤ x ^ 2 + y ^ 2 + H := by positivity
  have hxz : KE * x * z ≤ κ' * (x ^ 2 + y ^ 2 + H) - κ * (x ^ 2 + y ^ 2 + H) + KE / (2 * θ) * g := by
    have e1 : x * z ≤ θ * x ^ 2 / 2 + z ^ 2 / (2 * θ) := by
      have key : θ * x ^ 2 / 2 + z ^ 2 / (2 * θ) - x * z = (θ * x - z) ^ 2 / (2 * θ) := by
        field_simp; ring
      have : 0 ≤ (θ * x - z) ^ 2 / (2 * θ) := by positivity
      linarith
    have e2 : z ^ 2 / (2 * θ) ≤ (rz * (x ^ 2 + y ^ 2 + H) + g) / (2 * θ) :=
      div_le_div_of_nonneg_right h4 (by positivity)
    have e3 : θ * x ^ 2 ≤ θ * (x ^ 2 + y ^ 2 + H) := by
      apply mul_le_mul_of_nonneg_left _ hθ.le; nlinarith [sq_nonneg y]
    have e4 : KE * (x * z) ≤ KE * (θ * (x ^ 2 + y ^ 2 + H) / 2 + (rz * (x ^ 2 + y ^ 2 + H) + g) / (2 * θ)) := by
      apply mul_le_mul_of_nonneg_left _ hKE; linarith
    have e5 : KE * (θ * (x ^ 2 + y ^ 2 + H) / 2 + (rz * (x ^ 2 + y ^ 2 + H) + g) / (2 * θ))
        = κ' * (x ^ 2 + y ^ 2 + H) - κ * (x ^ 2 + y ^ 2 + H) + KE / (2 * θ) * g := by
      rw [hκ']; field_simp; ring
    calc KE * x * z = KE * (x * z) := by ring
      _ ≤ _ := e4
      _ = _ := e5
  have hF : A + H / 2 + y ^ 2 - κ' * (x ^ 2 + y ^ 2 + H) ≤ F1 + KE / (2 * θ) * g := by linarith
  -- step 3: absorb
  have hκ'0 : 0 ≤ κ' := by
    rw [hκ']; have : 0 ≤ rz / θ := div_nonneg hrz hθ.le; positivity
  have hB : κ' * (x ^ 2 + y ^ 2 + H) ≤ (3 / 4) * A + H / 4 + (3 / 4) * y ^ 2 := by
    have b1 : κ' * (x ^ 2 + y ^ 2 + H)
        ≤ κ' * (2 * (C1 * H + C3 * CA * A + C3 * C2 * y ^ 2) + y ^ 2 + H) :=
      mul_le_mul_of_nonneg_left (by linarith) hκ'0
    have b2 : κ' * (2 * (C1 * H + C3 * CA * A + C3 * C2 * y ^ 2) + y ^ 2 + H)
        = (κ' * (2 * C1 + 1)) * H + (2 * κ' * (C3 * CA)) * A + (κ' * (2 * (C3 * C2) + 1)) * y ^ 2 := by ring
    have b3 : (κ' * (2 * C1 + 1)) * H ≤ (1 / 4) * H := mul_le_mul_of_nonneg_right s1 hH
    have b4 : (2 * κ' * (C3 * CA)) * A ≤ (3 / 4) * A := mul_le_mul_of_nonneg_right s2 hA
    have b5 : (κ' * (2 * (C3 * C2) + 1)) * y ^ 2 ≤ (3 / 4) * y ^ 2 := mul_le_mul_of_nonneg_right s3 (sq_nonneg y)
    linarith
  have hmain : (A + H + y ^ 2) / 4 ≤ F1 + KE / (2 * θ) * g := by linarith
  refine ⟨hmain, hx2, ?_⟩
  -- step 4: Riccati bound
  have r1 : (W0 + Gc) ^ 2 ≤ 2 * W0 ^ 2 + 2 * Gc ^ 2 := by
    have h := sq_nonneg (W0 - Gc)
    have e : (W0 + Gc) ^ 2 = 2 * W0 ^ 2 + 2 * Gc ^ 2 - (W0 - Gc) ^ 2 := by ring
    linarith
  have r2 : Gc ^ 2 ≤ d ^ 2 * P * (2 * (C1 * H + C3 * CA * A + C3 * C2 * y ^ 2)) := by
    calc Gc ^ 2 ≤ d ^ 2 * P * x ^ 2 := h6
      _ ≤ _ := mul_le_mul_of_nonneg_left hx2 (by positivity)
  have r3 : C1 * H + C3 * CA * A + C3 * C2 * y ^ 2 ≤ (C1 + C3 * CA + C3 * C2) * (A + H + y ^ 2) := by
    have e : (C1 + C3 * CA + C3 * C2) * (A + H + y ^ 2) - (C1 * H + C3 * CA * A + C3 * C2 * y ^ 2)
        = C1 * (A + y ^ 2) + (C3 * CA) * (H + y ^ 2) + (C3 * C2) * (A + H) := by ring
    have f1 : 0 ≤ C1 * (A + y ^ 2) := mul_nonneg hC1 (by positivity)
    have f2 : 0 ≤ (C3 * CA) * (H + y ^ 2) := mul_nonneg (mul_nonneg hC3 hCA) (by positivity)
    have f3 : 0 ≤ (C3 * C2) * (A + H) := mul_nonneg (mul_nonneg hC3 hC2) (by positivity)
    linarith
  have r3' : d ^ 2 * P * (2 * (C1 * H + C3 * CA * A + C3 * C2 * y ^ 2))
      ≤ d ^ 2 * P * (2 * ((C1 + C3 * CA + C3 * C2) * (A + H + y ^ 2))) :=
    mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  have r4 : 9 * P * (H + y ^ 2) ≤ 9 * P * (A + H + y ^ 2) := by
    apply mul_le_mul_of_nonneg_left _ (by positivity); linarith
  have hK0 : 0 ≤ 18 + 4 * d ^ 2 * (C1 + C3 * CA + C3 * C2) := by
    have := mul_nonneg hC3 hCA; have := mul_nonneg hC3 hC2; positivity
  have e5 : (18 + 4 * d ^ 2 * (C1 + C3 * CA + C3 * C2)) * P * (A + H + y ^ 2)
      = 2 * (9 * P * (A + H + y ^ 2)) + 2 * (d ^ 2 * P * (2 * ((C1 + C3 * CA + C3 * C2) * (A + H + y ^ 2)))) := by ring
  have r6 : (18 + 4 * d ^ 2 * (C1 + C3 * CA + C3 * C2)) * P * (A + H + y ^ 2)
      ≤ (18 + 4 * d ^ 2 * (C1 + C3 * CA + C3 * C2)) * P * (4 * (F1 + KE / (2 * θ) * g)) :=
    mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  have e6 : 4 * (18 + 4 * d ^ 2 * (C1 + C3 * CA + C3 * C2)) * P * (F1 + KE / (2 * θ) * g)
      = (18 + 4 * d ^ 2 * (C1 + C3 * CA + C3 * C2)) * P * (4 * (F1 + KE / (2 * θ) * g)) := by ring
  linarith

end StaticAbsorb
