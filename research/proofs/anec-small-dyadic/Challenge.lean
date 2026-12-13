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
  sorry
