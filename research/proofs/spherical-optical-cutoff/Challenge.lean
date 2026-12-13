import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic

noncomputable section
open Set
namespace PositiveTrace

/-- t = proper radius / a, r = area radius / a, n = log lapse, s = h S / 2.
    The independent coefficient q is fixed by a² q = h and 6 q = ε. -/
structure Profile (L a q h c M : ℝ) where
  r : ℝ → ℝ
  u : ℝ → ℝ
  n : ℝ → ℝ
  v : ℝ → ℝ
  s : ℝ → ℝ
  du : ℝ → ℝ
  dv : ℝ → ℝ
  ds : ℝ → ℝ
  A : ℝ → ℝ
  d : ℝ → ℝ
  J : ℝ → ℝ
  cn : Continuous n
  center : r 0 = 0
  regular : J 0 = 0
  vacuum : s L = 0
  endSlope : 0 ≤ v L
  exterior : 2 * M = a * r L * (1 - Real.exp (2 * n L))
  radius : ∀ t ∈ Ioc 0 L, 0 < r t
  speed : ∀ t ∈ Icc 0 L, 0 < u t ∧ u t ≤ 1
  dr : ∀ t ∈ Icc 0 L, HasDerivAt r (u t) t
  dn : ∀ t ∈ Icc 0 L, HasDerivAt n (v t) t
  ddu : ∀ t ∈ Icc 0 L, HasDerivAt u (du t) t
  ddv : ∀ t ∈ Icc 0 L, HasDerivAt v (dv t) t
  dds : ∀ t ∈ Icc 0 L, HasDerivAt s (ds t) t
  density : ∀ t ∈ Icc 0 L, 0 ≤ A t
  ceiling : ∀ t ∈ Icc 0 L, s t ≤ 3 * q ∧ 4 * c * s t ≤ 3 * h
  scalar : ∀ t ∈ Icc 0 L, r t ^ 2 * s t = q *
    (1 - 2 * r t * du t - r t ^ 2 * dv t - (r t * v t + u t) ^ 2)
  flux : ∀ t ∈ Icc 0 L, J t = Real.exp (n t) * r t ^ 2 * (v t - ds t)
  traceLaw : ∀ t ∈ Icc 0 L, HasDerivAt J (a ^ 2 * Real.exp (n t) * r t ^ 2 *
    (A t * (1 - 4 * c * s t / (3 * h)) + 4 * c * A t ^ 2 / 3 + 2 * c * d t ^ 2 / 3)) t

variable {L a q h c M : ℝ}

def optical (g : Profile L a q h c M) (t : ℝ) : ℝ :=
  ∫ x in (0 : ℝ)..t, Real.exp (-g.n x)

theorem optical_cutoff (ε : ℝ) (g : Profile L a q h c M)
    (hL : 0 < L) (ha : 0 < a) (hq : 0 < q) (hc : 0 ≤ c) (hM : 0 ≤ M)
    (scale : a ^ 2 * q = h) (cut : 6 * q = ε) (cap : ε ≤ 3 / 2) :
    (∀ t ∈ Icc 0 L, g.n t ≤ g.n L + g.s t) ∧
    a * g.r L + M ≤ a * optical g L + 4 * a * q ∧
    (optical g L < g.r L → M ^ 2 < 8 * h * ε / 3) := by
  sorry

end PositiveTrace
