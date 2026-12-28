import Mathlib

open Set MeasureTheory
namespace Well31

-- r = R*x, N(x) = m(R*x)/R. W(t) = -P(t e)/2 on a fixed field direction.
-- K(a,x) = |d_x (a f(x) e)|_H^2 / 4. The action and cutoff do not vary.
theorem mass_runaway {W f : ℝ → ℝ} {K : ℝ → ℝ → ℝ} {C : ℝ}
    (cw : Continuous W) (w0 : W 0 = 0) (wp : ∀ t ∈ Ioc (0:ℝ) 1, 0 < W t)
    (cf : Continuous f) (hf : ∀ x, f x ∈ Icc (0:ℝ) 1)
    (fin : ∀ x ≤ 1, f x = 1) (fout : ∀ x ≥ 2, f x = 0)
    (ck : ∀ a ∈ Ioc (0:ℝ) 1, Continuous (K a))
    (hk : ∀ a ∈ Ioc (0:ℝ) 1, ∀ x, 0 ≤ K a x ∧ K a x ≤ C*a^2)
    (kflat : ∀ a ∈ Ioc (0:ℝ) 1, ∀ x, x ≤ 1 ∨ 2 ≤ x → K a x = 0) :
    ∀ u ∈ Ioc (0:ℝ) (1/8), ∀ L : ℝ, 0 < L →
    ∃ (a R : ℝ) (N : ℝ → ℝ), a ∈ Ioc (0:ℝ) u ∧ L < R ∧
      (∀ x, HasDerivAt N (x^2*(K a x - R^2*W (a*f x)) - 2*x*K a x*N x) x) ∧
      (∀ x ∈ Icc (0:ℝ) 1, N x = -u*x^3/3) ∧
      (∀ x ≥ 0, -(2*u)*x ≤ N x ∧ N x ≤ 0) ∧
      (∀ x ≥ 2, N x = N 2) ∧ R * N 2 < -L := by
  sorry

end Well31
