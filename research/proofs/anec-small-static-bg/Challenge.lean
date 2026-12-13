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

theorem static_bg : ClauseSP ∧ ClauseDY ∧ ClauseLIM := by
  sorry

end StaticBG
