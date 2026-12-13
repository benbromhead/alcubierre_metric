import Mathlib

/-!
# Static members without decay: coefficient bounds from literal A_small and the dyadic iteration (task #607)

Physics reading (hand bridge in local://swarm/r2/pulse.md sec. 5, not certified here):
static g = psi^-2 eta (rest frame), lamt = R/6 - N the eigenvalue of g^-1 Ric on d_t, 2 psi mu + lamt the eigenvalue on a
principal axis of D^2 psi (mu the Hessian eigenvalue), e = -(a/3) R, kappa_c = 6e - 4b(R/6 + N) the coefficient of the
B_k split of Theorem I; |b R| <= 4c is clause (AB) of `anec-small-pulse`.

Clause SP: literal A_small bounds the conformal gradient, the Hessian and kappa_c:
|b N| <= 5c/3, |b psi mu| <= c, |kappa_c| <= 34c/3.

Clause DY (dyadic iteration with geometric gain r < 1): a n = A(L_n, S_n) along the dyadic scales obeys
a n <= q r^n a(n+1) + eps g^n and the a priori bound a n <= B G^n (g <= G); then a 0 <= K eps with K depending on
(q, r, g, G) only (not on B, eps, a).

Clause LIM: a nonnegative tube integral A(L,S), monotone in both arguments, that is arbitrarily small at arbitrarily
large scales vanishes for L, S >= 1.
-/

namespace StaticBG

def ClauseSP : Prop :=
  ∀ (a b c R N e lamt mu psi : ℝ), 0 < psi → lamt = R / 6 - N → e = -(a / 3) * R →
    |a * R| ≤ c → |b * lamt| ≤ c → |b * R| ≤ 4 * c → |b * (2 * psi * mu + lamt)| ≤ c →
    |b * N| ≤ 5 * c / 3 ∧ |b * (psi * mu)| ≤ c ∧ |6 * e - 4 * b * (R / 6 + N)| ≤ 34 * c / 3

def ClauseDY : Prop :=
  ∀ q r g G : ℝ, 0 ≤ q → 0 < r → r < 1 → 0 ≤ g → g ≤ G → 1 ≤ G →
    ∃ K : ℝ, ∀ (a : ℕ → ℝ) (B ε : ℝ), 0 ≤ ε → (∀ n, 0 ≤ a n) →
      (∀ n, a n ≤ B * G ^ n) → (∀ n, a n ≤ q * r ^ n * a (n + 1) + ε * g ^ n) →
      a 0 ≤ K * ε

def ClauseLIM : Prop :=
  ∀ A : ℝ → ℝ → ℝ,
    (∀ L L' S S' : ℝ, 1 ≤ L → L ≤ L' → 1 ≤ S → S ≤ S' → A L S ≤ A L' S') →
    (∀ L S : ℝ, 0 ≤ A L S) →
    (∀ δ > 0, ∀ L0 S0 : ℝ, ∃ L S : ℝ, L0 ≤ L ∧ S0 ≤ S ∧ A L S ≤ δ) →
    ∀ L S : ℝ, 1 ≤ L → 1 ≤ S → A L S = 0

theorem clauseSP : ClauseSP := by
  intro a b c R N e lamt mu psi hpsi hl he haR hbl hbR hbm
  have h1 := abs_le.mp haR
  have h2 := abs_le.mp hbl
  have h3 := abs_le.mp hbR
  have h4 := abs_le.mp hbm
  have eN : b * N = b * R / 6 - b * lamt := by rw [hl]; ring
  have eM : b * (psi * mu) = (b * (2 * psi * mu + lamt) - b * lamt) / 2 := by ring
  have eK : 6 * e - 4 * b * (R / 6 + N) = -2 * (a * R) - (4 / 3) * (b * R) + 4 * (b * lamt) := by
    rw [he, hl]; ring
  refine ⟨?_, ?_, ?_⟩
  · rw [eN, abs_le]; constructor <;> linarith
  · rw [eM, abs_le]; constructor <;> linarith
  · rw [eK, abs_le]; constructor <;> linarith

theorem clauseDY : ClauseDY := by
  intro q r g G hq hr0 hr1 hg hgG hG
  have hGpos : 0 < G := by linarith
  obtain ⟨n0, hn0⟩ := exists_pow_lt_of_lt_one (show (0:ℝ) < 1 / (2 * (q * G + 1)) by positivity) hr1
  have hsmall : ∀ n, n0 ≤ n → q * r ^ n * G ≤ 1 / 2 := by
    intro n hn
    have hrn : r ^ n ≤ r ^ n0 := pow_le_pow_of_le_one hr0.le hr1.le hn
    have hqG : 0 ≤ q * G := by positivity
    have hpos : 0 < q * G + 1 := by linarith
    have h1 : r ^ n0 * (2 * (q * G + 1)) < 1 := by
      rw [lt_div_iff₀ (by positivity)] at hn0; exact hn0
    have h2 : q * G * r ^ n ≤ q * G * r ^ n0 := mul_le_mul_of_nonneg_left hrn hqG
    have h3 : 0 ≤ r ^ n0 := by positivity
    nlinarith
  set Q := max q 1 with hQ
  set H := max g 1 with hH
  have hQ1 : 1 ≤ Q := le_max_right _ _
  have hqQ : q ≤ Q := le_max_left _ _
  have hH1 : 1 ≤ H := le_max_right _ _
  have hgH : g ≤ H := le_max_left _ _
  refine ⟨Q ^ n0 * (2 * G ^ n0 + n0 * H ^ n0), ?_⟩
  intro a B ε hε ha hB hrec
  -- forward halving for n ≥ n0
  have hfw : ∀ m : ℕ, ∀ n, n0 ≤ n → a n ≤ ((1 / 2 : ℝ) ^ m * B + 2 * ε) * G ^ n := by
    intro m
    induction m with
    | zero =>
      intro n _
      have := hB n
      have hGn : 0 ≤ G ^ n := by positivity
      simp only [pow_zero, one_mul]
      nlinarith
    | succ m ih =>
      intro n hn
      set X := (1 / 2 : ℝ) ^ m * B + 2 * ε with hX
      have hnext := ih (n + 1) (by omega)
      have hGn1 : 0 < G ^ (n + 1) := by positivity
      have hX0 : 0 ≤ X := by
        by_contra hneg
        push_neg at hneg
        have : X * G ^ (n + 1) < 0 := mul_neg_of_neg_of_pos hneg hGn1
        linarith [ha (n + 1)]
      have hqr : 0 ≤ q * r ^ n := by positivity
      have hA : q * r ^ n * a (n + 1) ≤ q * r ^ n * (X * G ^ (n + 1)) :=
        mul_le_mul_of_nonneg_left hnext hqr
      have hB2 : q * r ^ n * (X * G ^ (n + 1)) = (q * r ^ n * G) * (X * G ^ n) := by ring
      have hXG : 0 ≤ X * G ^ n := by positivity
      have hC : (q * r ^ n * G) * (X * G ^ n) ≤ (1 / 2) * (X * G ^ n) :=
        mul_le_mul_of_nonneg_right (hsmall n hn) hXG
      have hgn : g ^ n ≤ G ^ n := pow_le_pow_left₀ hg hgG n
      have hD : ε * g ^ n ≤ ε * G ^ n := mul_le_mul_of_nonneg_left hgn hε
      have hrec' := hrec n
      have hexp : ((1 / 2 : ℝ) ^ (m + 1) * B + 2 * ε) * G ^ n = (1 / 2) * (X * G ^ n) + ε * G ^ n := by
        rw [hX]; ring
      rw [hexp]
      linarith
  -- limit m → ∞ at n0
  have hn0bound : a n0 ≤ 2 * ε * G ^ n0 := by
    have hlim : Filter.Tendsto (fun m : ℕ => ((1 / 2 : ℝ) ^ m * B + 2 * ε) * G ^ n0) Filter.atTop
        (nhds ((0 * B + 2 * ε) * G ^ n0)) := by
      apply Filter.Tendsto.mul_const
      apply Filter.Tendsto.add_const
      apply Filter.Tendsto.mul_const
      exact tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
    have := ge_of_tendsto' hlim (fun m => hfw m n0 le_rfl)
    simpa using this
  -- backward induction
  have hbw : ∀ j : ℕ, j ≤ n0 → a (n0 - j) ≤ Q ^ j * (2 * G ^ n0 + j * H ^ n0) * ε := by
    intro j
    induction j with
    | zero =>
      intro _
      simp only [Nat.sub_zero, pow_zero, one_mul, Nat.cast_zero, zero_mul, add_zero]
      linarith
    | succ j ih =>
      intro hj
      have hprev := ih (by omega)
      set n := n0 - (j + 1) with hn
      have hn1 : n + 1 = n0 - j := by omega
      have hrec' := hrec n
      rw [hn1] at hrec'
      have hrn : r ^ n ≤ 1 := pow_le_one₀ hr0.le hr1.le
      have hrn0 : 0 ≤ r ^ n := by positivity
      have han : 0 ≤ a (n0 - j) := ha _
      have hA : q * r ^ n * a (n0 - j) ≤ Q * a (n0 - j) := by
        have : q * r ^ n ≤ Q := by
          calc q * r ^ n ≤ q * 1 := mul_le_mul_of_nonneg_left hrn hq
            _ ≤ Q := by linarith
        exact mul_le_mul_of_nonneg_right this han
      have hgn : g ^ n ≤ H ^ n0 := by
        calc g ^ n ≤ H ^ n := pow_le_pow_left₀ hg hgH n
          _ ≤ H ^ n0 := pow_le_pow_right₀ hH1 (by omega)
      have hD : ε * g ^ n ≤ ε * H ^ n0 := mul_le_mul_of_nonneg_left hgn hε
      have hQj : 1 ≤ Q ^ (j + 1) := one_le_pow₀ hQ1
      have hHn : 0 ≤ H ^ n0 := by positivity
      have hGn : 0 ≤ G ^ n0 := by positivity
      have hQj0 : 0 ≤ Q ^ j := by positivity
      have hstep : Q * a (n0 - j) ≤ Q * (Q ^ j * (2 * G ^ n0 + j * H ^ n0) * ε) :=
        mul_le_mul_of_nonneg_left hprev (by linarith)
      have hE : ε * H ^ n0 ≤ Q ^ (j + 1) * H ^ n0 * ε := by
        have : 0 ≤ H ^ n0 * ε := by positivity
        nlinarith
      have hfin : Q * (Q ^ j * (2 * G ^ n0 + j * H ^ n0) * ε) + Q ^ (j + 1) * H ^ n0 * ε
          = Q ^ (j + 1) * (2 * G ^ n0 + ((j + 1 : ℕ) : ℝ) * H ^ n0) * ε := by
        push_cast; ring
      linarith
  have := hbw n0 le_rfl
  simpa using this

theorem clauseLIM : ClauseLIM := by
  intro A hmono hnn hsm L S hL hS
  by_contra hne
  have hpos : 0 < A L S := lt_of_le_of_ne (hnn L S) (Ne.symm hne)
  obtain ⟨L', S', hL', hS', hA⟩ := hsm (A L S / 2) (by linarith) L S
  have := hmono L L' S S' hL hL' hS hS'
  linarith

theorem static_bg : ClauseSP ∧ ClauseDY ∧ ClauseLIM := ⟨clauseSP, clauseDY, clauseLIM⟩

end StaticBG
