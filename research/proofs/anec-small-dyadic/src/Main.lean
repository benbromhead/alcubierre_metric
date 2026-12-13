import Mathlib

/-!
# Dyadic scale iteration (task #569, smallgen.md sec. 9.6, Theorem BG): the load-bearing step of the
bounded-geometry rigidity theorem. A(L,S) = int over the null tube {|x_perp| <= L, |sigma| <= S} of psi^2 psi_k^2
obeys kappa0 A(L,S) <= (C/L) A(2L,2S) + C L^4/S and A(L,S) <= C1 L^3 S. Along the dyadic scales
(2^n L, 2^n S) put a n := A(2^n L, 2^n S): then a n <= q 2^-n a(n+1) + eps 8^n with q = C/(kappa0 L) and
eps = C L^4/(kappa0 S), and a n <= B 16^n with B = C1 L^3 S.
Clause 1: then a 0 <= K(q) eps with K depending on q only (not on B), so A(L,S) <= K' / S.
Clause 2: A nondecreasing in S with A(S) <= K/S for all S >= L > 0 forces A(L) <= 0.
-/

theorem dyadic_rigidity :
    (∀ q : ℝ, 0 ≤ q → ∃ K : ℝ, ∀ (a : ℕ → ℝ) (B ε : ℝ), 0 ≤ ε → (∀ n, 0 ≤ a n) →
      (∀ n, a n ≤ B * 16 ^ n) → (∀ n, a n ≤ q / 2 ^ n * a (n + 1) + ε * 8 ^ n) →
      a 0 ≤ K * ε) ∧
    (∀ (A : ℝ → ℝ) (L K : ℝ), 0 < L → (∀ S, L ≤ S → A L ≤ A S) →
      (∀ S, L ≤ S → A S ≤ K / S) → A L ≤ 0) := by
  refine ⟨?_, ?_⟩
  · intro q hq
    obtain ⟨n0, hn0⟩ := pow_unbounded_of_one_lt (32 * q) (by norm_num : (1:ℝ) < 2)
    -- backward constants
    let Kseq : ℕ → ℝ := fun j => Nat.rec (2 * 16 ^ n0) (fun _ k => q * k + 8 ^ n0) j
    refine ⟨Kseq n0, ?_⟩
    intro a B ε hε ha hB hrec
    -- step 1: beyond n0 the coefficient is <= 1/32
    have hsmall : ∀ n, n0 ≤ n → a n ≤ (1 / 32) * a (n + 1) + ε * 8 ^ n := by
      intro n hn
      have h2 : (2:ℝ) ^ n0 ≤ 2 ^ n := pow_le_pow_right₀ (by norm_num) hn
      have hq' : q / 2 ^ n ≤ 1 / 32 := by
        rw [div_le_iff₀ (by positivity)]; nlinarith
      have := hrec n
      have h3 : q / 2 ^ n * a (n + 1) ≤ 1 / 32 * a (n + 1) :=
        mul_le_mul_of_nonneg_right hq' (ha _)
      linarith
    -- step 2: a n0 <= 2 eps 16^n0
    have hn0bd : a n0 ≤ 2 * ε * 16 ^ n0 := by
      by_contra hcon
      rw [not_le] at hcon
      set δ := a n0 / 16 ^ n0 - 2 * ε with hδ
      have h16 : (0:ℝ) < 16 ^ n0 := by positivity
      have hδpos : 0 < δ := by
        rw [hδ, sub_pos, lt_div_iff₀ h16]; linarith
      have grow : ∀ m : ℕ, (16:ℝ) ^ (n0 + m) * (2 * ε + 2 ^ m * δ) ≤ a (n0 + m) := by
        intro m
        induction m with
        | zero =>
          simp only [add_zero, pow_zero, one_mul]
          rw [hδ]; field_simp; linarith
        | succ m ih =>
          have hs := hsmall (n0 + m) (by omega)
          have e1 : n0 + (m + 1) = n0 + m + 1 := by omega
          rw [e1]
          have h8 : (8:ℝ) ^ (n0 + m) ≤ 16 ^ (n0 + m) :=
            pow_le_pow_left₀ (by norm_num) (by norm_num) _
          have hp : (16:ℝ) ^ (n0 + m + 1) = 16 * 16 ^ (n0 + m) := by ring
          have hp2 : (2:ℝ) ^ (m + 1) = 2 * 2 ^ m := by ring
          rw [hp, hp2]
          have hεe : ε * 8 ^ (n0 + m) ≤ ε * 16 ^ (n0 + m) := mul_le_mul_of_nonneg_left h8 hε
          nlinarith
      -- contradiction with the a-priori bound
      have hBnn : 0 ≤ B := by
        have := hB 0; have := ha 0; simp at *; linarith
      obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt (B / δ) (by norm_num : (1:ℝ) < 2)
      have h1 := grow m
      have h2 := hB (n0 + m)
      have h16m : (0:ℝ) < 16 ^ (n0 + m) := by positivity
      have h3 : B < 2 ^ m * δ := by rwa [div_lt_iff₀ hδpos] at hm
      have h4 : (16:ℝ) ^ (n0 + m) * (2 * ε + 2 ^ m * δ) ≤ B * 16 ^ (n0 + m) := le_trans h1 h2
      have h5 : B * 16 ^ (n0 + m) < (16:ℝ) ^ (n0 + m) * (2 * ε + 2 ^ m * δ) := by
        rw [mul_comm]; apply mul_lt_mul_of_pos_left _ h16m; linarith
      linarith
    -- step 3: backward induction from n0 to 0
    have hback : ∀ j, j ≤ n0 → a (n0 - j) ≤ Kseq j * ε := by
      intro j
      induction j with
      | zero =>
        intro _
        rw [Nat.sub_zero]
        show a n0 ≤ (2 * 16 ^ n0) * ε
        linarith [hn0bd]
      | succ j ih =>
        intro hj
        have ih' := ih (by omega)
        have e : n0 - j = n0 - (j + 1) + 1 := by omega
        rw [e] at ih'
        have hr := hrec (n0 - (j + 1))
        have h2 : (1:ℝ) ≤ 2 ^ (n0 - (j + 1)) := one_le_pow₀ (by norm_num)
        have hq2 : q / 2 ^ (n0 - (j + 1)) ≤ q := div_le_self hq h2
        have h3 : q / 2 ^ (n0 - (j + 1)) * a (n0 - (j + 1) + 1) ≤ q * a (n0 - (j + 1) + 1) :=
          mul_le_mul_of_nonneg_right hq2 (ha _)
        have h8 : (8:ℝ) ^ (n0 - (j + 1)) ≤ 8 ^ n0 :=
          pow_le_pow_right₀ (by norm_num) (by omega)
        have h4 : ε * 8 ^ (n0 - (j + 1)) ≤ ε * 8 ^ n0 := mul_le_mul_of_nonneg_left h8 hε
        have h5 : q * a (n0 - (j + 1) + 1) ≤ q * (Kseq j * ε) := mul_le_mul_of_nonneg_left ih' hq
        have hK : Kseq (j + 1) = q * Kseq j + 8 ^ n0 := rfl
        rw [hK]
        nlinarith
    have := hback n0 le_rfl
    simpa using this
  · intro A L K hL hmono hbd
    by_contra hcon
    rw [not_le] at hcon
    -- choose S large with K / S < A L
    obtain ⟨S, hS1, hS2⟩ : ∃ S, L ≤ S ∧ K / S < A L := by
      refine ⟨max L ((|K| + 1) / A L), le_max_left _ _, ?_⟩
      have hSpos : 0 < max L ((|K| + 1) / A L) := lt_of_lt_of_le hL (le_max_left _ _)
      rw [div_lt_iff₀ hSpos]
      have h1 : (|K| + 1) / A L ≤ max L ((|K| + 1) / A L) := le_max_right _ _
      have h2 : |K| + 1 ≤ A L * max L ((|K| + 1) / A L) := by
        rw [div_le_iff₀ hcon] at h1; linarith
      linarith [le_abs_self K]
    have := hbd S hS1
    have := hmono S hS1
    linarith
