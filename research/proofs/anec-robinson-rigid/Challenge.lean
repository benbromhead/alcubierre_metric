import Mathlib

open Filter Topology

namespace RobinsonRigid

/-- Kernel of Theorem R (twist.md sec. 6.1, steps 2 and 4).
Clause 1 (blow-down limit, Lemma AC): if the rescaled NEC density `2 * q n + A n / (n+1)^2` is nonnegative,
the anomaly remainder `A n` is bounded and the Einstein part `q n` converges to `Hkk`, then `Hkk >= 0`.
Clause 2 (homogeneous null-convexity): if `G : R x R -> R` is differentiable and for every point `z`, every
direction `d` and every nonzero `a` the quantity `Q z d - 2 a G'(z) d` is nonnegative (this is `u^2 H_kk` for the
null vector with parameters `a`, `d`; `Q z d` stands for the Hessian term `G''(z)(d,d)`, which does not depend on `a`),
then `G` is constant. -/
theorem robinson_kernel :
    (∀ (q A : ℕ → ℝ) (Hkk M : ℝ), Tendsto q atTop (𝓝 Hkk) → (∀ n, |A n| ≤ M) →
        (∀ n, 0 ≤ 2 * q n + A n / ((n : ℝ) + 1) ^ 2) → 0 ≤ Hkk) ∧
    (∀ (G : ℝ × ℝ → ℝ) (Q : ℝ × ℝ → ℝ × ℝ → ℝ), Differentiable ℝ G →
        (∀ z d : ℝ × ℝ, ∀ a : ℝ, a ≠ 0 → 0 ≤ Q z d - 2 * a * fderiv ℝ G z d) →
        ∀ z w, G z = G w) := by
  sorry

end RobinsonRigid
