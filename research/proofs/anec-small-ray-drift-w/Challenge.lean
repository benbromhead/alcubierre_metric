import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# Ray drift lemma (task #467, smallgen.md sec. 6): a spherically symmetric conformally flat member
`g = psi^-2 eta`, `psi = psi(t, r)`, along a future-outgoing radial null ray (q = t - r fixed),
affine parameter `t` here (proportional to the physical affine parameter, d lam = psi^-2 dr):
* `r`   chart radius,              r' = psi^2 = Phi^2 D^2,
* `κ`   = 2 psi_q / psi (transverse), κ' = -m1,       m1 = R/3 - lam_ang,
* `Φ`   = psi / D, D = 1 + r κ,     Φ' = Φ (r R6 / D), R6 = R/6 = m1 + m2,
with |m1|, |R6| <= Λ (literal A_small bounds the real Ricci eigenvalue lam_ang and R).
Statement: if κ(0) > 0 and psi0^2 κ0^2 >= 32 Λ (1 + D0) (psi0 = Φ0 D0), the ray cannot be
continued over the affine window 0 <= t <= κ0/(8Λ) (on it κ >= 7κ0/8 > 0, so D >= 1 and Φ is
defined for any ray that reaches the end of the window): it reaches r = +infinity inside the window,
so it is null-incomplete. The hypotheses are only required on the window.
-/

theorem ray_drift_window (Λ : ℝ) (r κ Φ m1 R6 : ℝ → ℝ)
    (hΛ : 0 < Λ)
    (hr : ∀ t, 0 ≤ t → Λ * t ≤ κ 0 / 8 → HasDerivAt r (Φ t ^ 2 * (1 + r t * κ t) ^ 2) t)
    (hκ : ∀ t, 0 ≤ t → Λ * t ≤ κ 0 / 8 → HasDerivAt κ (-m1 t) t)
    (hΦ : ∀ t, 0 ≤ t → Λ * t ≤ κ 0 / 8 → HasDerivAt Φ (Φ t * (r t * R6 t / (1 + r t * κ t))) t)
    (hm1 : ∀ t, 0 ≤ t → Λ * t ≤ κ 0 / 8 → |m1 t| ≤ Λ)
    (hR6 : ∀ t, 0 ≤ t → Λ * t ≤ κ 0 / 8 → |R6 t| ≤ Λ)
    (hΦpos : ∀ t, 0 ≤ t → Λ * t ≤ κ 0 / 8 → 0 < Φ t)
    (hr0 : 0 ≤ r 0) (hκ0 : 0 < κ 0)
    (hbig : 32 * Λ * (2 + r 0 * κ 0) ≤ Φ 0 ^ 2 * (1 + r 0 * κ 0) ^ 2 * κ 0 ^ 2) :
    False := by
  sorry
