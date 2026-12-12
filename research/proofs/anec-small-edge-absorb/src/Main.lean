import Mathlib

namespace EdgeAbsorb

/-- Constant chase of the b > 0 coordinate-edge absorption (small14 sec. 13, Lemma E).
`Bad` = a|nu| int_Z psi^k (w'' + k q w')_+ v^2 (edge curvature term, wrong sign for b > 0),
`Bz` = int_Z psi^k |w'' + k q w'|, `S` = sup_Z v^2, `T1 T2 T3` = squares of the kernel term and the
two remainders of the averaged variation-of-parameters representation of v on Z,
`Gw Gv Gs` = int_W rho v^2, int_Omega rho v^2, int_Omega rho v'^2, `A` = int_Omega rho psi M_uu,
`N` = int_Omega psi M_xx dsigma, `l0 r1` = cap length and cap-top weight (sigma units), `C` = psi-variation factor. -/
theorem edge_absorb
    (a nu k D C c κ0 kK r2 N A Gw Gv Gs Bad Bz S T1 T2 T3 l0 r1 : ℝ)
    (ha : 0 < a) (hnu : 0 < nu) (hk : 0 < k) (hD : 0 < D) (hC : 1 ≤ C)
    (hl0 : 0 < l0) (hr1 : 0 < r1)
    (hN : 0 ≤ N) (hA : 0 ≤ A) (hGw : 0 ≤ Gw) (hGv : 0 ≤ Gv) (hGs : 0 ≤ Gs) (hS : 0 ≤ S)
    (hBz : Bz ≤ 2 * C * r1 / l0)
    (hBad : Bad ≤ a * nu * Bz * S)
    (hST : S ≤ 3 * (T1 + T2 + T3))
    (h1 : T1 ≤ (64 / D) * (2 * C * l0 / (r1 * D)) * Gw)
    (h2 : T2 ≤ (C * l0) ^ 2 / (a * r1 ^ 2) * 3 *
      (A * (2 * C * r1 * D / l0) * N + 16 * c ^ 2 * (C * r1 * D ^ 2 / l0) * Gs
        + r2 ^ 2 * (C * r1 * D ^ 2 / l0) * Gv))
    (h3 : T3 ≤ C * l0 * D ^ 2 / (4 * a ^ 2 * r1) * 2 * (kK ^ 2 * Gv + 100 * a ^ 2 * κ0 ^ 2 * Gs))
    (s1 : 768 * a * nu * C ^ 2 ≤ (k / 4) * D ^ 2)
    (s2 : 36 * nu * C ^ 4 * D * N ≤ 1 / 2)
    (s3 : 288 * nu * C ^ 4 * c ^ 2 * D ^ 2 + 300 * nu * C ^ 2 * D ^ 2 * a * κ0 ^ 2 ≤ a / 4)
    (s4 : 18 * nu * C ^ 4 * r2 ^ 2 * D ^ 2 + 3 * nu * C ^ 2 * D ^ 2 * kK ^ 2 / a ≤ k / 8) :
    Bad ≤ (k / 4) * Gw + A / 2 + (k / 8) * Gv + (a / 4) * Gs := by
  have hC0 : 0 < C := by linarith
  have hK : 0 ≤ 6 * a * nu * C * r1 / l0 := by positivity
  have e1 : Bad ≤ (6 * a * nu * C * r1 / l0) * (T1 + T2 + T3) := by
    calc Bad ≤ a * nu * Bz * S := hBad
      _ ≤ a * nu * (2 * C * r1 / l0) * S := by gcongr
      _ ≤ a * nu * (2 * C * r1 / l0) * (3 * (T1 + T2 + T3)) := by gcongr
      _ = (6 * a * nu * C * r1 / l0) * (T1 + T2 + T3) := by ring
  have k1 : (6 * a * nu * C * r1 / l0) * T1 ≤ (768 * a * nu * C ^ 2 / D ^ 2) * Gw := by
    calc (6 * a * nu * C * r1 / l0) * T1
        ≤ (6 * a * nu * C * r1 / l0) * ((64 / D) * (2 * C * l0 / (r1 * D)) * Gw) :=
          mul_le_mul_of_nonneg_left h1 hK
      _ = (768 * a * nu * C ^ 2 / D ^ 2) * Gw := by field_simp; ring
  have k2 : (6 * a * nu * C * r1 / l0) * T2 ≤ (36 * nu * C ^ 4 * D * N) * A
      + (288 * nu * C ^ 4 * c ^ 2 * D ^ 2) * Gs + (18 * nu * C ^ 4 * r2 ^ 2 * D ^ 2) * Gv := by
    calc (6 * a * nu * C * r1 / l0) * T2
        ≤ (6 * a * nu * C * r1 / l0) * ((C * l0) ^ 2 / (a * r1 ^ 2) * 3 *
          (A * (2 * C * r1 * D / l0) * N + 16 * c ^ 2 * (C * r1 * D ^ 2 / l0) * Gs
            + r2 ^ 2 * (C * r1 * D ^ 2 / l0) * Gv)) := mul_le_mul_of_nonneg_left h2 hK
      _ = _ := by field_simp; ring
  have k3 : (6 * a * nu * C * r1 / l0) * T3 ≤ (3 * nu * C ^ 2 * D ^ 2 * kK ^ 2 / a) * Gv
      + (300 * nu * C ^ 2 * D ^ 2 * a * κ0 ^ 2) * Gs := by
    calc (6 * a * nu * C * r1 / l0) * T3
        ≤ (6 * a * nu * C * r1 / l0) * (C * l0 * D ^ 2 / (4 * a ^ 2 * r1) * 2 *
          (kK ^ 2 * Gv + 100 * a ^ 2 * κ0 ^ 2 * Gs)) := mul_le_mul_of_nonneg_left h3 hK
      _ = _ := by field_simp; ring
  have c1 : 768 * a * nu * C ^ 2 / D ^ 2 ≤ k / 4 := by
    rw [div_le_iff₀ (by positivity)]; linarith
  have c1' := mul_le_mul_of_nonneg_right c1 hGw
  have c2 := mul_le_mul_of_nonneg_right s2 hA
  have c3 := mul_le_mul_of_nonneg_right s3 hGs
  have c4 := mul_le_mul_of_nonneg_right s4 hGv
  have e2 : (6 * a * nu * C * r1 / l0) * (T1 + T2 + T3)
      = (6 * a * nu * C * r1 / l0) * T1 + (6 * a * nu * C * r1 / l0) * T2
        + (6 * a * nu * C * r1 / l0) * T3 := by ring
  nlinarith [e1, e2, k1, k2, k3, c1', c2, c3, c4]

end EdgeAbsorb
