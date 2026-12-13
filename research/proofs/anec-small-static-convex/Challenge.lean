import Mathlib

/-!
# Static members with alpha = 0: NEC + A_small force convexity; convexity + null completeness force rigidity (task #637)

Physics reading (hand bridge in local://swarm/r2/pulse.md sec. 6, not certified here):
static g = psi(X)^-2 eta, a = alpha = 0 (so e = 0), S = D^2 psi (spatial Hessian, symmetric 3x3) at a point,
q = b psi, g = 4 b mu', mu' = -R/6 - N. For k = d_t + v (v spatial; homogeneous of degree 2 in v):
psi E_kk = (2 + g) v.Sv + 4 b psi |Sv|^2 (Theorem N, static form). Literal A_small: every real eigenvalue lam_i of S satisfies
|b psi lam_i| <= c (from |b(2 psi lam_i + lam_t)| <= c and |b lam_t| <= c, halved), and |g| <= 28c/3.

Clause EIG: then NEC in every null direction forces S to be positive semidefinite: psi is convex.
Clause LINE: along a null line t -> (t, x0 + t n), f(t) = psi, f'' >= 0, and the affine parameter lam (lam' = f^-2)
unbounded in both directions (A_complete) force f' == 0.
-/

namespace StaticConvex

def ClauseEIG : Prop :=
  ∀ (S : Matrix (Fin 3) (Fin 3) ℝ) (g q c : ℝ), S.transpose = S → c < 3 / 20 → |g| ≤ 28 * c / 3 →
    (∀ (lam : ℝ) (v : Fin 3 → ℝ), v ≠ 0 → S.mulVec v = lam • v → |q * lam| ≤ c) →
    (∀ v : Fin 3 → ℝ, 0 ≤ (2 + g) * (v ⬝ᵥ S.mulVec v) + 4 * q * (S.mulVec v ⬝ᵥ S.mulVec v)) →
    ∀ v : Fin 3 → ℝ, 0 ≤ v ⬝ᵥ S.mulVec v

def ClauseLINE : Prop :=
  ∀ (f f1 f2 lam : ℝ → ℝ),
    (∀ t, HasDerivAt f (f1 t) t) → (∀ t, HasDerivAt f1 (f2 t) t) → (∀ t, 0 ≤ f2 t) →
    (∀ t, 0 < f t) → (∀ t, HasDerivAt lam ((f t)⁻¹ ^ 2) t) →
    (∀ T : ℝ, ∃ t, T ≤ lam t) → (∀ T : ℝ, ∃ t, lam t ≤ T) →
    ∀ t, f1 t = 0

theorem static_convex : ClauseEIG ∧ ClauseLINE := by
  sorry

end StaticConvex
