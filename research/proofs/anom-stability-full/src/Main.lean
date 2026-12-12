import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.NumberTheory.Harmonic.EulerMascheroni
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

open Set Filter Topology MeasureTheory

namespace AnomStabilityFull

/-! Full linear response of the conformal-anomaly model (non-local Weyl term included) for the
homogeneous shear (tensor mode `k = 0`) on a spatially flat FRW background in conformal time `η`:
`a² F u = 6γ { (log(m a) u')' - Λ[u''] } + P`, `u = g'` (Starobinsky 1981, eq. (7)), `F` the local
effective coupling `1 - 2βH² - (α/3)R`, `γ > 0` the Weyl-term coefficient, `m` the renormalisation
scale, `P` an integration constant, `Λ = log(∂_η)` the retarded logarithmic operator.
Model definitions, not quantum field theory. -/

/-- Euler's constant `γ_E`. -/
noncomputable abbrev γE : ℝ := Real.eulerMascheroniConstant

/-- Retarded logarithmic operator `Λ = log(∂_η)` (Laplace symbol `log s`) for functions on `η > 0`
with history starting at the past conformal boundary `η = 0`:
`Λ[f](η) = -(d/dη) ∫_0^η (log τ + γ_E) f(η - τ) dτ`. -/
noncomputable def Lam (f : ℝ → ℝ) (η : ℝ) : ℝ :=
  -(deriv (fun x => ∫ τ in (0:ℝ)..x, (Real.log τ + γE) * f (x - τ)) η)

/-- The full (non-local) homogeneous-shear equation on `η > 0`:
`a² F u = 6γ { (log(m a) u')' - Λ[u''] } + P`. -/
def NLShearEq (γ m : ℝ) (a F u : ℝ → ℝ) (P : ℝ) : Prop :=
  ∀ η : ℝ, 0 < η →
    a η ^ 2 * F η * u η
      = 6 * γ * (deriv (fun x => Real.log (m * a x) * deriv u x) η - Lam (deriv (deriv u)) η) + P

/-- Digamma function by its series `ψ(z) = -γ_E + Σ_{n ≥ 0} (1/(n+1) - 1/(n+z))`. -/
noncomputable def psi (z : ℂ) : ℂ :=
  -(γE : ℂ) + ∑' n : ℕ, (1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z))

/-- Characteristic function of the late-time mode `u = |η|^(-q)` (shear rate `ġ ∝ a^(q-1)`,
`g ∝ a^(q-1)` for `q ≠ 1`, `g ∝ log a` for `q = 1`) of the full non-local shear equation at an
expanding de Sitter end `a = 1/(H|η|)`: `χ(q) = q(q+1)(L - ψ(q+2)) + q - f0`, with
`L = log(m/H)` and `f0 = F/(6γH²)`. -/
noncomputable def chi (L f0 : ℝ) (q : ℂ) : ℂ :=
  q * (q + 1) * ((L : ℂ) - psi (q + 2)) + q - (f0 : ℂ)

theorem summable_terms (z : ℂ) (hz : 1 ≤ z.re) :
    Summable (fun n : ℕ => (1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z))) := by
  have hb : ∀ n : ℕ, ‖(1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z))‖ ≤ ‖z - 1‖ * (1 / ((n : ℝ) + 1) ^ 2) := by
    intro n
    have hn : (0:ℝ) < (n:ℝ) + 1 := by positivity
    have h1 : ((n : ℂ) + 1) ≠ 0 := by
      intro h
      have := congrArg Complex.re h
      simp at this
      linarith
    have hre : ((n : ℂ) + z).re = n + z.re := by simp
    have h2 : ((n : ℂ) + z) ≠ 0 := by
      intro h
      have := congrArg Complex.re h
      rw [hre] at this
      simp at this
      linarith
    have e : 1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z) = (z - 1) / (((n : ℂ) + 1) * ((n : ℂ) + z)) := by
      field_simp
      ring
    have n1 : ‖(n : ℂ) + 1‖ = (n:ℝ) + 1 := by
      have : ((n : ℂ) + 1) = (((n:ℝ) + 1 : ℝ) : ℂ) := by push_cast; ring
      rw [this, Complex.norm_real, Real.norm_of_nonneg hn.le]
    have n2 : (n:ℝ) + 1 ≤ ‖(n : ℂ) + z‖ := by
      have := Complex.re_le_norm ((n : ℂ) + z)
      rw [hre] at this
      linarith
    rw [e, norm_div, norm_mul, n1]
    rw [div_eq_mul_one_div]
    apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
    apply one_div_le_one_div_of_le (by positivity)
    nlinarith
  have hs : Summable (fun n : ℕ => ‖z - 1‖ * (1 / ((n : ℝ) + 1) ^ 2)) := by
    have h0 : Summable (fun n : ℕ => 1 / (n : ℝ) ^ 2) := Real.summable_one_div_nat_pow.mpr one_lt_two
    have h1 := (summable_nat_add_iff 1).mpr h0
    have h2 : Summable (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2) := by
      refine h1.congr ?_
      intro n
      push_cast
      rfl
    exact h2.mul_left _
  exact Summable.of_norm_bounded hs hb

theorem im_psi_pos (z : ℂ) (hz : 1 ≤ z.re) (hy : z.im ≠ 0) : 0 < z.im * (psi z).im := by
  have hs := summable_terms z hz
  have him : (psi z).im = ∑' n : ℕ, (1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z)).im := by
    unfold psi
    rw [Complex.add_im]
    have : (-(γE : ℂ)).im = 0 := by simp
    rw [this, zero_add]
    exact Complex.imCLM.map_tsum hs
  have hterm : ∀ n : ℕ, (1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z)).im
      = z.im / Complex.normSq ((n : ℂ) + z) := by
    intro n
    have e1 : (1 / ((n : ℂ) + 1)).im = 0 := by
      have : (1 / ((n : ℂ) + 1)) = ((1 / ((n:ℝ) + 1) : ℝ) : ℂ) := by push_cast; ring
      rw [this, Complex.ofReal_im]
    rw [Complex.sub_im, e1, one_div, Complex.inv_im]
    simp
    ring
  have hs' : Summable (fun n : ℕ => z.im * (z.im / Complex.normSq ((n : ℂ) + z))) := by
    have := (hs.mapL Complex.imCLM).mul_left z.im
    refine this.congr ?_
    intro n
    simp only [Complex.imCLM_apply]
    rw [hterm n]
  rw [him]
  simp_rw [hterm]
  rw [← tsum_mul_left]
  have hnn : ∀ n : ℕ, 0 ≤ z.im * (z.im / Complex.normSq ((n : ℂ) + z)) := by
    intro n
    rw [← mul_div_assoc]
    exact div_nonneg (mul_self_nonneg _) (Complex.normSq_nonneg _)
  have h0 : 0 < z.im * (z.im / Complex.normSq (((0:ℕ) : ℂ) + z)) := by
    have hz0 : z ≠ 0 := by
      intro h
      rw [h] at hy
      simp at hy
    rw [← mul_div_assoc]
    apply div_pos (mul_self_pos.mpr hy)
    simpa using Complex.normSq_pos.mpr hz0
  exact lt_of_lt_of_le h0 (hs'.le_tsum 0 (fun j _ => hnn j))

/-- Real series of `ψ(x+2)`. -/
noncomputable def rser (x : ℝ) : ℝ := ∑' n : ℕ, (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2)))

theorem psi_ofReal (x : ℝ) : psi ((x : ℂ) + 2) = ((-γE + rser x : ℝ) : ℂ) := by
  unfold psi rser
  rw [Complex.ofReal_add, Complex.ofReal_neg, Complex.ofReal_tsum]
  congr 1
  congr 1
  funext n
  push_cast
  ring

theorem hasSum_three : HasSum (fun n : ℕ => (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (1 + 2)))) (3 / 2) := by
  have hnn : ∀ n : ℕ, 0 ≤ (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (1 + 2))) := by
    intro n
    have h1 : (0:ℝ) < (n:ℝ) + 1 := by positivity
    rw [sub_nonneg]
    apply one_div_le_one_div_of_le h1
    linarith
  rw [hasSum_iff_tendsto_nat_of_nonneg hnn]
  have hpart : ∀ N : ℕ, ∑ n ∈ Finset.range N, (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (1 + 2)))
      = 3 / 2 - 1 / ((N : ℝ) + 1) - 1 / ((N : ℝ) + 2) := by
    intro N
    induction N with
    | zero => norm_num
    | succ k ih =>
      rw [Finset.sum_range_succ, ih]
      have h1 : (0:ℝ) < (k:ℝ) + 1 := by positivity
      push_cast
      field_simp
      ring
  simp_rw [hpart]
  have t1 : Tendsto (fun N : ℕ => 1 / ((N : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_right atTop (1:ℝ) tendsto_natCast_atTop_atTop)
  have t2 : Tendsto (fun N : ℕ => 1 / ((N : ℝ) + 2)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_right atTop (2:ℝ) tendsto_natCast_atTop_atTop)
  have := (tendsto_const_nhds (x := (3:ℝ) / 2)).sub t1 |>.sub t2
  simpa using this

theorem rser_one : rser 1 = 3 / 2 := hasSum_three.tsum_eq

theorem rser_ge (x : ℝ) (hx : 1 ≤ x) : 3 / 2 ≤ rser x := by
  have hnn : ∀ n : ℕ, 0 ≤ (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2))) := by
    intro n
    have h1 : (0:ℝ) < (n:ℝ) + 1 := by positivity
    rw [sub_nonneg]
    apply one_div_le_one_div_of_le h1
    linarith
  have hle : ∀ n : ℕ, (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2))) ≤ (x + 1) * (1 / ((n : ℝ) + 1) ^ 2) := by
    intro n
    have h1 : (0:ℝ) < (n:ℝ) + 1 := by positivity
    have h2 : (0:ℝ) < (n:ℝ) + (x + 2) := by linarith
    have e : 1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2)) = (x + 1) * (1 / (((n:ℝ) + 1) * ((n : ℝ) + (x + 2)))) := by
      field_simp
      ring
    rw [e]
    apply mul_le_mul_of_nonneg_left _ (by linarith)
    apply one_div_le_one_div_of_le (by positivity)
    nlinarith
  have hs : Summable (fun n : ℕ => (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2)))) := by
    have h0 : Summable (fun n : ℕ => 1 / (n : ℝ) ^ 2) := Real.summable_one_div_nat_pow.mpr one_lt_two
    have h1 := (summable_nat_add_iff 1).mpr h0
    have h2 : Summable (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2) := by
      refine h1.congr ?_
      intro n
      push_cast
      rfl
    exact Summable.of_nonneg_of_le hnn hle (h2.mul_left _)
  have hcmp : ∀ n : ℕ, (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (1 + 2))) ≤ (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2))) := by
    intro n
    have h3 : (0:ℝ) < (n:ℝ) + (1 + 2) := by positivity
    apply sub_le_sub_left
    apply one_div_le_one_div_of_le h3
    linarith
  exact hasSum_le hcmp hasSum_three hs.hasSum

theorem chi_ofReal (L f0 x : ℝ) :
    chi L f0 (x : ℂ) = ((x * (x + 1) * (L - (-γE + rser x)) + x - f0 : ℝ) : ℂ) := by
  unfold chi
  rw [psi_ofReal]
  push_cast
  ring

theorem clause1 (h γ m F0 c : ℝ) (hh : 0 < h) (hm : 0 < m) :
    NLShearEq γ m (fun η => 1 / (h * η)) (fun _ => F0) (fun η => c * η ^ 2)
        (c * (F0 / h ^ 2 - 12 * γ * (Real.log (m / h) + γE - 1))) := by
  intro η hη
  have hu1 : deriv (fun η : ℝ => c * η ^ 2) = fun η => 2 * c * η := by
    funext x
    have : HasDerivAt (fun η : ℝ => c * η ^ 2) (c * (2 * x)) x := by
      simpa using ((hasDerivAt_id x).pow 2).const_mul c
    rw [this.deriv]; ring
  have hu2 : deriv (deriv (fun η : ℝ => c * η ^ 2)) = fun _ => 2 * c := by
    rw [hu1]
    funext x
    have : HasDerivAt (fun η : ℝ => 2 * c * η) (2 * c * 1) x := (hasDerivAt_id x).const_mul (2 * c)
    rw [this.deriv]; ring
  have hint : (fun x : ℝ => ∫ τ in (0:ℝ)..x, (Real.log τ + γE) * (2 * c))
      = fun x => (x * Real.log x - x + γE * x) * (2 * c) := by
    funext x
    rw [intervalIntegral.integral_mul_const, intervalIntegral.integral_add
      intervalIntegral.intervalIntegrable_log' intervalIntegrable_const, integral_log]
    simp
    exact Or.inl (mul_comm _ _)
  have hLam : Lam (deriv (deriv (fun η : ℝ => c * η ^ 2))) η = -((Real.log η + γE) * (2 * c)) := by
    unfold Lam
    rw [hu2]
    simp only []
    rw [hint]
    have hd : HasDerivAt (fun x : ℝ => (x * Real.log x - x + γE * x) * (2 * c))
        ((1 * Real.log η + η * η⁻¹ - 1 + γE * 1) * (2 * c)) η :=
      (((((hasDerivAt_id η).mul (Real.hasDerivAt_log hη.ne')).sub (hasDerivAt_id η)).add
        ((hasDerivAt_id η).const_mul γE)).mul_const (2 * c))
    rw [hd.deriv]
    field_simp
    ring
  have hlog : deriv (fun x : ℝ => Real.log (m * (1 / (h * x))) * deriv (fun η : ℝ => c * η ^ 2) x) η
      = 2 * c * Real.log (m * (1 / (h * η))) - 2 * c := by
    rw [hu1]
    have hinner : HasDerivAt (fun x : ℝ => m * (1 / (h * x))) (m * (-(h * 1) / (h * η) ^ 2)) η := by
      have h1 : HasDerivAt (fun x : ℝ => h * x) (h * 1) η := (hasDerivAt_id η).const_mul h
      have h2 := (h1.inv (by positivity : h * η ≠ 0))
      have h3 := h2.const_mul m
      simpa [one_div] using h3
    have hpos : m * (1 / (h * η)) ≠ 0 := by positivity
    have hl := hinner.log hpos
    have hlin : HasDerivAt (fun x : ℝ => 2 * c * x) (2 * c * 1) η := (hasDerivAt_id η).const_mul (2 * c)
    have hprod : HasDerivAt (fun x : ℝ => Real.log (m * (1 / (h * x))) * (2 * c * x))
        (m * (-(h * 1) / (h * η) ^ 2) / (m * (1 / (h * η))) * (2 * c * η)
          + Real.log (m * (1 / (h * η))) * (2 * c * 1)) η := hl.mul hlin
    show deriv (fun x : ℝ => Real.log (m * (1 / (h * x))) * (2 * c * x)) η = _
    rw [hprod.deriv]
    field_simp
    ring
  rw [hlog, hLam]
  have e1 : Real.log (m * (1 / (h * η))) = Real.log (m / h) - Real.log η := by
    rw [show m * (1 / (h * η)) = (m / h) / η by field_simp]
    rw [Real.log_div (by positivity) hη.ne']
  rw [e1]
  field_simp
  ring

theorem clause2 (L f0 : ℝ) (q : ℂ) (hf : f0 ≤ 0) (hq : -(1/2) < q.re) (hchi : chi L f0 q = 0) :
    q.im = 0 := by
  by_contra hy
  have hz : 1 ≤ (q + 2).re := by simp; linarith
  have hy' : (q + 2).im ≠ 0 := by simpa using hy
  have hpos := im_psi_pos (q + 2) hz hy'
  have hpos' : 0 < q.im * (psi (q + 2)).im := by simpa using hpos
  have hre := congrArg Complex.re hchi
  have him := congrArg Complex.im hchi
  simp only [chi, Complex.add_re, Complex.sub_re, Complex.mul_re, Complex.add_im, Complex.sub_im,
    Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.one_re, Complex.one_im,
    Complex.zero_re, Complex.zero_im] at hre him
  set x := q.re
  set y := q.im
  set pr := (psi (q + 2)).re
  set pi' := (psi (q + 2)).im
  have key : y * pi' * ((x ^ 2 + x - y ^ 2) ^ 2 + y ^ 2 * (2 * x + 1) ^ 2) + y ^ 2 * (x ^ 2 + y ^ 2)
      - f0 * (y ^ 2 * (2 * x + 1)) = 0 := by
    linear_combination (y * (y * (2 * x + 1))) * hre - (y * (x ^ 2 + x - y ^ 2)) * him
  have hy2 : 0 < y ^ 2 := by positivity
  have hd : 0 < 2 * x + 1 := by linarith
  have h1 : 0 < y * pi' * ((x ^ 2 + x - y ^ 2) ^ 2 + y ^ 2 * (2 * x + 1) ^ 2) := by
    apply mul_pos hpos'
    have : 0 < y ^ 2 * (2 * x + 1) ^ 2 := by positivity
    nlinarith [sq_nonneg (x ^ 2 + x - y ^ 2)]
  have h2 : 0 ≤ y ^ 2 * (x ^ 2 + y ^ 2) := by positivity
  have h3 : 0 ≤ -(f0 * (y ^ 2 * (2 * x + 1))) := by
    have : 0 ≤ y ^ 2 * (2 * x + 1) := by positivity
    nlinarith
  linarith

theorem clause3 (L f0 x : ℝ) (hf : f0 ≤ 0) (hL : L < 1 - γE + f0 / 2) (hx : 1 ≤ x) :
    chi L f0 (x : ℂ) ≠ 0 := by
  rw [chi_ofReal]
  intro h
  have h0 : x * (x + 1) * (L - (-γE + rser x)) + x - f0 = 0 := by exact_mod_cast h
  have hr := rser_ge x hx
  have hxx : 0 < x * (x + 1) := by positivity
  have hb : x * (x + 1) * (L - (-γE + rser x)) < x * (x + 1) * (f0 / 2 - 1 / 2) := by
    apply mul_lt_mul_of_pos_left _ hxx
    linarith
  nlinarith [mul_nonneg (sub_nonneg.mpr hx) (by linarith : (0:ℝ) ≤ x + 2), mul_nonneg (sub_nonneg.mpr hx) (by linarith : (0:ℝ) ≤ x)]

theorem clause4 (L f0 : ℝ) : chi L f0 1 = ((2 * (L - (1 - γE + f0 / 2)) : ℝ) : ℂ) := by
  have := chi_ofReal L f0 1
  rw [rser_one] at this
  rw [show ((1:ℝ) : ℂ) = 1 by simp] at this
  rw [this]
  push_cast
  ring

theorem rterm_nonneg (x : ℝ) (hx : 1 ≤ x) (n : ℕ) :
    0 ≤ (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2))) := by
  have h1 : (0:ℝ) < (n:ℝ) + 1 := by positivity
  rw [sub_nonneg]
  apply one_div_le_one_div_of_le h1
  linarith

theorem rterm_le (x : ℝ) (hx : 1 ≤ x) (n : ℕ) :
    (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2))) ≤ (x + 1) * (1 / ((n : ℝ) + 1) ^ 2) := by
  have h1 : (0:ℝ) < (n:ℝ) + 1 := by positivity
  have h2 : (0:ℝ) < (n:ℝ) + (x + 2) := by linarith
  have e : 1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2)) = (x + 1) * (1 / (((n:ℝ) + 1) * ((n : ℝ) + (x + 2)))) := by
    field_simp
    ring
  rw [e]
  apply mul_le_mul_of_nonneg_left _ (by linarith)
  apply one_div_le_one_div_of_le (by positivity)
  nlinarith

theorem summable_sq : Summable (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2) := by
  have h0 : Summable (fun n : ℕ => 1 / (n : ℝ) ^ 2) := Real.summable_one_div_nat_pow.mpr one_lt_two
  have h1 := (summable_nat_add_iff 1).mpr h0
  refine h1.congr ?_
  intro n
  push_cast
  rfl

theorem rser_summable (x : ℝ) (hx : 1 ≤ x) :
    Summable (fun n : ℕ => (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2)))) :=
  Summable.of_nonneg_of_le (rterm_nonneg x hx) (rterm_le x hx) (summable_sq.mul_left _)

theorem rser_continuousOn (B : ℝ) : ContinuousOn rser (Icc 1 B) := by
  unfold rser
  apply continuousOn_tsum (u := fun n : ℕ => (B + 1) * (1 / ((n : ℝ) + 1) ^ 2))
  · intro n
    apply ContinuousOn.sub continuousOn_const
    apply ContinuousOn.div continuousOn_const (by fun_prop)
    intro y hy
    have : (0:ℝ) ≤ (n:ℝ) := by positivity
    have := hy.1
    linarith
  · exact summable_sq.mul_left _
  · intro n y hy
    rw [Real.norm_of_nonneg (rterm_nonneg y hy.1 n)]
    refine (rterm_le y hy.1 n).trans ?_
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    linarith [hy.2]

theorem rser_lower (N : ℕ) (hN : 1 ≤ N) :
    (∑ i ∈ Finset.range N, 1 / ((i : ℝ) + 1)) - 1 ≤ rser (N : ℝ) := by
  have hN' : (1:ℝ) ≤ (N:ℝ) := by exact_mod_cast hN
  have h1 : ∑ n ∈ Finset.range N, (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + ((N:ℝ) + 2))) ≤ rser (N : ℝ) :=
    (rser_summable (N:ℝ) hN').sum_le_tsum (Finset.range N) (fun i _ => rterm_nonneg (N:ℝ) hN' i)
  have h2 : ∑ n ∈ Finset.range N, 1 / ((n : ℝ) + ((N:ℝ) + 2)) ≤ 1 := by
    have hb : ∀ n ∈ Finset.range N, 1 / ((n : ℝ) + ((N:ℝ) + 2)) ≤ 1 / (N:ℝ) := by
      intro n _
      have : (0:ℝ) ≤ (n:ℝ) := by positivity
      apply one_div_le_one_div_of_le (by linarith)
      linarith
    refine (Finset.sum_le_sum hb).trans ?_
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    have : (N:ℝ) ≠ 0 := by linarith
    field_simp
    exact le_refl _
  rw [Finset.sum_sub_distrib] at h1
  linarith

theorem clause5 (L f0 : ℝ) (hL : 1 - γE + f0 / 2 < L) : ∃ x : ℝ, 1 < x ∧ chi L f0 (x : ℂ) = 0 := by
  obtain ⟨N, hN1, hNK⟩ : ∃ N : ℕ, 1 ≤ N ∧ L + γE + 2 + |f0| ≤ ∑ i ∈ Finset.range N, 1 / ((i : ℝ) + 1) := by
    have := (Real.tendsto_sum_range_one_div_nat_succ_atTop.eventually_ge_atTop (L + γE + 2 + |f0|)).and
      (eventually_ge_atTop 1)
    obtain ⟨N, h1, h2⟩ := this.exists
    exact ⟨N, h2, h1⟩
  have hB : (1:ℝ) ≤ (N:ℝ) := by exact_mod_cast hN1
  have hr := rser_lower N hN1
  set B : ℝ := (N:ℝ)
  set cf : ℝ → ℝ := fun x => x * (x + 1) * (L - (-γE + rser x)) + x - f0 with hcf
  have hcont : ContinuousOn cf (Icc 1 B) := by
    have := rser_continuousOn B
    simp only [hcf]
    fun_prop
  have hc1 : 0 < cf 1 := by
    simp only [hcf]
    rw [rser_one]
    linarith
  have hcB : cf B < 0 := by
    simp only [hcf]
    have hrB : L + γE + 1 + |f0| ≤ rser B := by linarith
    have hBB : 0 < B * (B + 1) := by positivity
    have h1 : B * (B + 1) * (L - (-γE + rser B)) ≤ B * (B + 1) * (-(1 + |f0|)) := by
      apply mul_le_mul_of_nonneg_left _ hBB.le
      linarith
    have habs : -f0 ≤ |f0| := neg_le_abs f0
    have habs0 : 0 ≤ |f0| := abs_nonneg f0
    nlinarith [mul_nonneg (sub_nonneg.mpr hB) habs0, mul_nonneg hBB.le habs0]
  have hmem : (0:ℝ) ∈ Icc (cf B) (cf 1) := ⟨hcB.le, hc1.le⟩
  obtain ⟨x, hx, hx0⟩ := intermediate_value_Icc' hB hcont hmem
  refine ⟨x, ?_, ?_⟩
  · rcases eq_or_lt_of_le hx.1 with h | h
    · rw [← h] at hx0
      linarith
    · exact h
  · rw [chi_ofReal]
    have : x * (x + 1) * (L - (-γE + rser x)) + x - f0 = 0 := hx0
    exact_mod_cast this

/-- **Full-response stability of the anomaly model at de Sitter ends (homogeneous shear).**
(1) Contracting de Sitter, `a = 1/(hη)` on `η > 0` (Hubble rate `-h`; `η → 0⁺` is the infinite
past), constant `F = F0`: for every Weyl coefficient `γ`, every renormalisation scale `m > 0` and
every `F0`, `u = c η²` solves the full non-local shear equation with history starting at the past
conformal boundary; its shear rate `ġ = u/a` equals `c/(h² a³)`; the scale factor decreases; and the
amplification of the shear rate up to any fixed time from earlier initial times is unbounded.
(2) Expanding de Sitter end with `F ≤ 0` (`f0 = F/(6γH²) ≤ 0`): every zero of the characteristic
function with `Re q > -1/2` is real.
(3) If moreover `log(m/H) < 1 - γ_E + f0/2` (i.e. `m < m_c := H·exp(1 - γ_E + F/(12γH²))`), the
characteristic function has no real zero `q ≥ 1`: no late-time mode with non-decaying shear rate.
(4) The threshold is sharp: `χ(1) = 2(log(m/H) - (1 - γ_E + f0/2))`, so `q = 1` (constant shear
rate, `g ∝ log a`) is a zero exactly at `m = m_c`.
(5) Above the threshold (`m > m_c`, any sign of `F`) the characteristic function has a real zero
`q > 1`: a late-time mode whose shear rate `ġ ∝ a^(q-1)` grows exponentially in cosmic time. -/
theorem anom_stability_full :
    -- (1) contracting de Sitter: exact growing solution for all parameters
    (∀ h γ m F0 c : ℝ, 0 < h → 0 < m →
      NLShearEq γ m (fun η => 1 / (h * η)) (fun _ => F0) (fun η => c * η ^ 2)
        (c * (F0 / h ^ 2 - 12 * γ * (Real.log (m / h) + γE - 1))) ∧
      (∀ η : ℝ, 0 < η → c * η ^ 2 / (1 / (h * η)) = c / (h ^ 2 * (1 / (h * η)) ^ 3)) ∧
      (∀ η0 η1 : ℝ, 0 < η0 → η0 < η1 → 1 / (h * η1) < 1 / (h * η0)) ∧
      (c ≠ 0 → ∀ η1 M : ℝ, 0 < η1 → ∃ η0 : ℝ, 0 < η0 ∧ η0 < η1 ∧
        M * |c * η0 ^ 2 / (1 / (h * η0))| < |c * η1 ^ 2 / (1 / (h * η1))|)) ∧
    -- (2) expanding de Sitter end, F ≤ 0: all characteristic exponents with Re q > -1/2 are real
    (∀ (L f0 : ℝ) (q : ℂ), f0 ≤ 0 → -(1 / 2) < q.re → chi L f0 q = 0 → q.im = 0) ∧
    -- (3) below the threshold there is no exponent q ≥ 1
    (∀ L f0 x : ℝ, f0 ≤ 0 → L < 1 - γE + f0 / 2 → 1 ≤ x → chi L f0 (x : ℂ) ≠ 0) ∧
    -- (4) the threshold is sharp
    (∀ L f0 : ℝ, chi L f0 1 = ((2 * (L - (1 - γE + f0 / 2)) : ℝ) : ℂ)) ∧
    -- (5) above the threshold there is a growing mode
    (∀ L f0 : ℝ, 1 - γE + f0 / 2 < L → ∃ x : ℝ, 1 < x ∧ chi L f0 (x : ℂ) = 0) := by
  refine ⟨?_, clause2, clause3, clause4, clause5⟩
  intro h γ m F0 c hh hm
  refine ⟨clause1 h γ m F0 c hh hm, ?_, ?_, ?_⟩
  · intro η hη
    field_simp
  · intro η0 η1 h0 h01
    apply one_div_lt_one_div_of_lt (by positivity)
    exact mul_lt_mul_of_pos_left h01 hh
  · intro hc η1 M hη1
    have e : ∀ η : ℝ, 0 < η → |c * η ^ 2 / (1 / (h * η))| = |c| * h * η ^ 3 := by
      intro η hη
      have : c * η ^ 2 / (1 / (h * η)) = c * (h * η ^ 3) := by field_simp
      rw [this, abs_mul, abs_of_pos (by positivity : 0 < h * η ^ 3)]
      ring
    have hcpos : 0 < |c| := abs_pos.mpr hc
    -- choose η0 small
    obtain ⟨η0, h0, h01, hlt⟩ : ∃ η0 : ℝ, 0 < η0 ∧ η0 < η1 ∧ M * η0 ^ 3 < η1 ^ 3 := by
      by_cases hM : M ≤ 0
      · refine ⟨η1 / 2, by positivity, by linarith, ?_⟩
        have : M * (η1 / 2) ^ 3 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hM (by positivity)
        have : 0 < η1 ^ 3 := by positivity
        linarith
      · rw [not_le] at hM
        refine ⟨η1 / (2 * (M + 1)), by positivity, ?_, ?_⟩
        · rw [div_lt_iff₀ (by positivity)]
          nlinarith
        · have hM1 : 0 < M + 1 := by linarith
          have : M * (η1 / (2 * (M + 1))) ^ 3 = η1 ^ 3 * (M / (8 * (M + 1) ^ 3)) := by
            field_simp
            ring
          rw [this]
          have hfrac : M / (8 * (M + 1) ^ 3) < 1 := by
            rw [div_lt_one (by positivity)]
            nlinarith [pow_pos hM1 2, pow_pos hM1 3]
          have : 0 < η1 ^ 3 := by positivity
          nlinarith
    refine ⟨η0, h0, h01, ?_⟩
    rw [e η0 h0, e η1 hη1]
    have : 0 < |c| * h := by positivity
    nlinarith

end AnomStabilityFull
