import Mathlib

/-!
# Static members with alpha != 0: NEC under a scalaron-scale smoothness condition gives a Pucci inequality;
# Pucci subsolutions with growth below the critical exponent are constant (task #663)

Physics reading (hand bridge in local://swarm/r2/pulse.md sec. 7, not certified here):
static g = psi^-2 eta, H = psi(2 - e), T = D^2 H = 2 S - U with S = D^2 psi, U = D^2(psi e). tau1..tau3 are the eigenvalues
of T, M the spectral radius of S. NEC + literal A_small give tau_i >= -A M with A = 43c/3; the smoothness condition
||U|| <= kappa M (curvature varies slowly on the scalaron length) gives M <= max|tau_i| / (2 - kappa).

Clause PUC: then 0 <= tr T and every tau_i >= -eps' tr T, eps' = eps/(1 - 2 eps), eps = A/(2 - kappa) < 1/2.
Clause BAR: the radial barrier B r^alpha (B > 0) is a strict supersolution of lambda_min + eps' tr when
(alpha - 1) + eps'(alpha + 1) < 0 (radial eigenvalue B alpha(alpha-1) r^(alpha-2), tangential B alpha r^(alpha-2) twice).
Clause HAD: the Hadamard step. If m is nondecreasing on [r1, inf), and for every r2 > r >= r1
m r <= m r1 + max 0 (m r2 - m r1) * (r^alpha - r1^alpha)/(r2^alpha - r1^alpha), with m r2 <= C r2^beta, 0 < beta < alpha,
then m r = m r1 for r >= r1.
-/

namespace StaticPucci

def ClausePUC : Prop :=
  ∀ (t1 t2 t3 M A κ : ℝ), 0 ≤ A → 0 ≤ κ → κ < 1 → 0 ≤ M → A / (2 - κ) < 1 / 2 →
    -(A * M) ≤ t1 → -(A * M) ≤ t2 → -(A * M) ≤ t3 →
    (2 - κ) * M ≤ max |t1| (max |t2| |t3|) →
    0 ≤ t1 + t2 + t3 ∧
      (∀ t ∈ ({t1, t2, t3} : Set ℝ),
        -((A / (2 - κ)) / (1 - 2 * (A / (2 - κ)))) * (t1 + t2 + t3) ≤ t)

def ClauseBAR : Prop :=
  ∀ (α ε B r : ℝ), 0 ≤ ε → 0 < α → 0 < B → 0 < r → (α - 1) + ε * (α + 1) < 0 →
    B * α * (α - 1) * r ^ (α - 2) + ε * (B * α * (α - 1) * r ^ (α - 2) + 2 * (B * α * r ^ (α - 2))) < 0

def ClauseHAD : Prop :=
  ∀ (m : ℝ → ℝ) (r1 C α β : ℝ), 0 < r1 → 0 < β → β < α →
    (∀ x y, r1 ≤ x → x ≤ y → m x ≤ m y) →
    (∀ r2, r1 ≤ r2 → m r2 ≤ C * r2 ^ β) →
    (∀ r r2, r1 ≤ r → r < r2 →
      m r ≤ m r1 + max 0 (m r2 - m r1) * ((r ^ α - r1 ^ α) / (r2 ^ α - r1 ^ α))) →
    ∀ r, r1 ≤ r → m r = m r1

theorem static_pucci : ClausePUC ∧ ClauseBAR ∧ ClauseHAD := by
  sorry

end StaticPucci
