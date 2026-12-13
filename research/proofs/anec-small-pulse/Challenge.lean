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

theorem static_pulse : ClauseAB ∧ ClauseC := by
  sorry

end StaticPulse
