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
  refine ⟨?_, ?_⟩
  · intro q A Hkk M hq hA hnec
    have hA0 : Tendsto (fun n : ℕ => A n / ((n : ℝ) + 1) ^ 2) atTop (𝓝 0) := by
      have hinv : Tendsto (fun n : ℕ => M / ((n : ℝ) + 1) ^ 2) atTop (𝓝 0) := by
        have h1 : Tendsto (fun n : ℕ => ((n : ℝ) + 1) ^ 2) atTop atTop := by
          have : Tendsto (fun n : ℕ => (n : ℝ) + 1) atTop atTop :=
            tendsto_atTop_add_const_right _ 1 tendsto_natCast_atTop_atTop
          exact (tendsto_pow_atTop (by norm_num : (2:ℕ) ≠ 0)).comp this
        exact Tendsto.div_atTop tendsto_const_nhds h1
      rw [tendsto_zero_iff_abs_tendsto_zero] at hinv ⊢
      refine squeeze_zero (fun n => abs_nonneg _) (fun n => ?_) hinv
      simp only [Function.comp_apply]
      have hp : (0 : ℝ) < ((n : ℝ) + 1) ^ 2 := by positivity
      rw [abs_div, abs_div, abs_of_pos hp]
      have hM : |A n| ≤ |M| := (hA n).trans (le_abs_self M)
      exact div_le_div_of_nonneg_right hM hp.le
    have hlim : Tendsto (fun n => 2 * q n + A n / ((n : ℝ) + 1) ^ 2) atTop (𝓝 (2 * Hkk + 0)) :=
      (hq.const_mul 2).add hA0
    have := ge_of_tendsto' hlim hnec
    linarith
  · intro G Q hG hQ
    apply is_const_of_fderiv_eq_zero hG
    intro z
    have key : ∀ d, fderiv ℝ G z d = 0 := by
      intro d
      by_contra hp
      have hpos : 0 < |Q z d| + 1 := by positivity
      have h := hQ z d ((|Q z d| + 1) / (2 * fderiv ℝ G z d))
        (div_ne_zero hpos.ne' (mul_ne_zero two_ne_zero hp))
      have h2 : 2 * ((|Q z d| + 1) / (2 * fderiv ℝ G z d)) * fderiv ℝ G z d = |Q z d| + 1 := by
        field_simp
      have hle := le_abs_self (Q z d)
      linarith
    exact ContinuousLinearMap.ext key

end RobinsonRigid
