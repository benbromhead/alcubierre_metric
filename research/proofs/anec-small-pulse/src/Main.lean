import Mathlib

/-!
# Static (steadily moving) localized conformally flat members: the decisive steps

Physics reading (hand bridge in local://swarm/r2/pulse.md, not certified here):
g = psi^-2 eta on R^4, psi(x - v t, y, z) after a boost is static psi(x,y,z).
`P` is the matrix of g^-1 Ric in the rest-frame eta-orthonormal chart basis (index 0 = time).
For static psi, P = 2 psi eta^-1 Hess psi + (R/6 - N) Id is block-diagonal
diag(R/6 - N, 2 psi D^2 psi + (R/6 - N) I_3): a SYMMETRIC real matrix whose first column is
(R/6 - N) e_0, with trace R.  A_small(c): |a R| <= c and |b lam| <= c for every real eigenvalue lam.
K = -6(1+e) + b((14/3) R + 80 N), e = -(a/3) R, is the coefficient of the integrated NEC identity
(Theorem I, smallgen.md).

Clause (AB): these hypotheses force K <= -6 + 82 c + 18 |b R|, |b R| <= 4 c, |b (R/6 - N)| <= c,
and K < 0 whenever 77 c < 3 (every (a, b), a = 0 included).

Clause (C): the tube limit. I L S = integral of psi^2 psi_k^2 over the spatial tube
{|x_perp| <= L, |sigma| <= S} of R^3 (sigma along the spatial part of the null k); NEC + Theorem I with
a tube cut-off give kappa I L S <= C L^2 / S + C / L, kappa = -sup K. Then I == 0.
-/

namespace StaticPulse

/-- Clause (AB): real-eigenvalue bounds for a static member give K < 0. -/
def ClauseAB : Prop :=
  ∀ (P : Matrix (Fin 4) (Fin 4) ℝ) (a b c R N e : ℝ),
    P.transpose = P →
    (∀ i : Fin 4, P i 0 = if i = 0 then R / 6 - N else 0) →
    P.trace = R →
    e = -(a / 3) * R →
    |a * R| ≤ c →
    (∀ (lam : ℝ) (v : Fin 4 → ℝ), v ≠ 0 → P.mulVec v = lam • v → |b * lam| ≤ c) →
    (|b * (R / 6 - N)| ≤ c ∧ |b * R| ≤ 4 * c ∧
      -6 * (1 + e) + b * ((14 / 3) * R + 80 * N) ≤ -6 + 82 * c + 18 * |b * R| ∧
      (77 * c < 3 → -6 * (1 + e) + b * ((14 / 3) * R + 80 * N) < 0))

/-- Clause (C): monotone nonnegative tube integrals bounded by C L^2/S + C/L vanish. -/
def ClauseC : Prop :=
  ∀ (I : ℝ → ℝ → ℝ) (kappa C : ℝ), 0 < kappa →
    (∀ L L' S S' : ℝ, 1 ≤ L → L ≤ L' → 1 ≤ S → S ≤ S' → I L S ≤ I L' S') →
    (∀ L S : ℝ, 0 ≤ I L S) →
    (∀ L S : ℝ, 1 ≤ L → 1 ≤ S → kappa * I L S ≤ C * L ^ 2 / S + C / L) →
    ∀ L S : ℝ, 1 ≤ L → 1 ≤ S → I L S = 0

theorem clauseAB : ClauseAB := by
  intro P a b c R N e hT hcol htr he haR hA
  have hH : P.IsHermitian := by
    unfold Matrix.IsHermitian
    rw [Matrix.conjTranspose_eq_transpose_of_trivial, hT]
  -- e_0 is an eigenvector with eigenvalue R/6 - N
  have hmu : |b * (R / 6 - N)| ≤ c := by
    apply hA (R / 6 - N) (Pi.single 0 1)
    · intro h
      have := congrFun h 0
      simp at this
    · rw [Matrix.mulVec_single_one]
      funext i
      simp only [Matrix.col_apply, hcol, Pi.smul_apply, smul_eq_mul]
      by_cases hi : i = 0
      · subst hi; simp
      · simp [hi]
  have hev : ∀ i, |b * hH.eigenvalues i| ≤ c := by
    intro i
    apply hA (hH.eigenvalues i) (hH.eigenvectorBasis i).ofLp
    · intro h0
      have h1 : ‖hH.eigenvectorBasis i‖ = 1 := (hH.eigenvectorBasis).orthonormal.1 i
      have h2 : hH.eigenvectorBasis i = 0 := by
        apply PiLp.ext
        intro j
        exact congrFun h0 j
      rw [h2, norm_zero] at h1
      exact zero_ne_one h1
    · rw [hH.mulVec_eigenvectorBasis i]
  have hRsum : R = ∑ i, hH.eigenvalues i := by
    rw [← htr, hH.trace_eq_sum_eigenvalues]
    simp
  have hbR : |b * R| ≤ 4 * c := by
    rw [hRsum, Finset.mul_sum]
    calc |∑ i, b * hH.eigenvalues i| ≤ ∑ i, |b * hH.eigenvalues i| :=
          Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ _i : Fin 4, c := Finset.sum_le_sum (fun i _ => hev i)
      _ = 4 * c := by simp
  have hK : -6 * (1 + e) + b * ((14 / 3) * R + 80 * N) ≤ -6 + 82 * c + 18 * |b * R| := by
    have hN : b * N = b * R / 6 - b * (R / 6 - N) := by ring
    have h1 := abs_le.mp hmu
    have h2 := abs_le.mp haR
    have h3 := abs_le.mp (le_refl |b * R|)
    have hexp : -6 * (1 + e) + b * ((14 / 3) * R + 80 * N)
        = -6 + 2 * (a * R) + 18 * (b * R) - 80 * (b * (R / 6 - N)) := by
      rw [he]; ring
    rw [hexp]
    have := le_abs_self (b * R)
    linarith [h1.1, h2.2]
  refine ⟨hmu, hbR, hK, ?_⟩
  intro hc
  linarith

theorem clauseC : ClauseC := by
  intro I kappa C hk hmono hnn hbd L S hL hS
  by_contra hne
  have hpos : 0 < I L S := lt_of_le_of_ne (hnn L S) (Ne.symm hne)
  set d := kappa * I L S with hd
  have hdpos : 0 < d := mul_pos hk hpos
  -- choose L' with |C| / L' < d / 2
  set L' := max L (4 * |C| / d + 1) with hL'
  have hL'1 : 1 ≤ L' := le_trans hL (le_max_left _ _)
  have hL'pos : 0 < L' := by linarith
  have hCL : C / L' < d / 2 := by
    rw [div_lt_iff₀ hL'pos]
    have : 4 * |C| / d + 1 ≤ L' := le_max_right _ _
    have h4 : 4 * |C| < d * L' := by
      have := (div_lt_iff₀ hdpos).mp (show 4 * |C| / d < L' by linarith)
      linarith
    nlinarith [le_abs_self C, abs_nonneg C]
  set S' := max S (4 * |C| * L' ^ 2 / d + 1) with hS'
  have hS'1 : 1 ≤ S' := le_trans hS (le_max_left _ _)
  have hS'pos : 0 < S' := by linarith
  have hCS : C * L' ^ 2 / S' < d / 2 := by
    rw [div_lt_iff₀ hS'pos]
    have : 4 * |C| * L' ^ 2 / d + 1 ≤ S' := le_max_right _ _
    have h4 : 4 * |C| * L' ^ 2 < d * S' := by
      have := (div_lt_iff₀ hdpos).mp (show 4 * |C| * L' ^ 2 / d < S' by linarith)
      linarith
    have hL2 : 0 ≤ L' ^ 2 := sq_nonneg _
    nlinarith [le_abs_self C, abs_nonneg C, mul_le_mul_of_nonneg_right (le_abs_self C) hL2]
  have hmon := hmono L L' S S' hL (le_max_left _ _) hS (le_max_left _ _)
  have hb := hbd L' S' hL'1 hS'1
  have : d ≤ kappa * I L' S' := by
    rw [hd]; exact mul_le_mul_of_nonneg_left hmon hk.le
  linarith

theorem static_pulse : ClauseAB ∧ ClauseC := ⟨clauseAB, clauseC⟩

end StaticPulse
