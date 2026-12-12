import Mathlib

open Set Filter Topology MeasureTheory

namespace AnomStabilityAllScales

/-! Flat FRW bounces `a = cosh(ht)` of the conformal-anomaly model `G = S_cl + T^Q`,
`T^Q = -(α/6)·⁽¹⁾H - β·⁽³⁾H` (units `8πG = 1`), and the characteristic function of the full non-local
homogeneous-shear equation at their future de Sitter end (definitions `psi`, `chi` verbatim from
project `anom-stability-full`; `Feff`, `Ncl` verbatim from project `anom-stability`).
Model definitions, not quantum field theory. -/

/-- Euler's constant `γ_E`. -/
noncomputable abbrev γE : ℝ := Real.eulerMascheroniConstant

/-- Digamma function by its series `ψ(z) = -γ_E + Σ_{n ≥ 0} (1/(n+1) - 1/(n+z))`. -/
noncomputable def psi (z : ℂ) : ℂ :=
  -(γE : ℂ) + ∑' n : ℕ, (1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z))

/-- Characteristic function of the late-time mode `u = |η|^(-q)` (shear rate `ġ ∝ a^(q-1)`,
`g ∝ a^(q-1)` for `q ≠ 1`, `g ∝ log a` for `q = 1`) of the full non-local shear equation at an
expanding de Sitter end `a = 1/(H|η|)`: `χ(q) = q(q+1)(L - ψ(q+2)) + q - f0`, with
`L = log(m/H)` and `f0 = F/(6γH²)`. -/
noncomputable def chi (L f0 : ℝ) (q : ℂ) : ℂ :=
  q * (q + 1) * ((L : ℂ) - psi (q + 2)) + q - (f0 : ℂ)

/-- Local effective coupling on flat FRW (`Feff` of project `anom-stability`):
`F = 1 - 2βH² - (α/3)R`, `R = 6(Ḣ + 2H²)`. -/
noncomputable def Feff (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * H t ^ 2 - 2 * α * (deriv H t + 2 * H t ^ 2)

/-- `ρ + p` of the classical source `S_cl := Ein - T^Q` on flat FRW (`Ncl` of project
`anom-stability`); `S_cl` obeys the null energy condition iff `0 ≤ Ncl`. -/
noncomputable def Ncl (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * deriv H t * (1 - 2 * β * H t ^ 2)
    + α * (12 * deriv H t ^ 2 + 6 * H t * deriv (deriv H) t + 2 * deriv (deriv (deriv H)) t)

/-- Hubble function `H = h·tanh(ht)` of the bounce `a = cosh(ht)`. -/
noncomputable def HW (h : ℝ) (t : ℝ) : ℝ := h * Real.tanh (h * t)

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

theorem hasDerivAt_tanh_mul (h t : ℝ) :
    HasDerivAt (fun s => Real.tanh (h * s)) (h * (1 - Real.tanh (h * t) ^ 2)) t := by
  have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
  have h1 : HasDerivAt (fun s => h * s) h t := by simpa using (hasDerivAt_id t).const_mul h
  have hs : HasDerivAt (fun s => Real.sinh (h * s)) (Real.cosh (h * t) * h) t :=
    (Real.hasDerivAt_sinh _).comp t h1
  have hcs : HasDerivAt (fun s => Real.cosh (h * s)) (Real.sinh (h * t) * h) t :=
    (Real.hasDerivAt_cosh _).comp t h1
  have hq := hs.div hcs hc
  have e : (fun s => Real.tanh (h * s)) = fun s => Real.sinh (h * s) / Real.cosh (h * s) := by
    funext s; exact Real.tanh_eq_sinh_div_cosh _
  rw [e]
  convert hq using 1
  rw [Real.tanh_eq_sinh_div_cosh]
  field_simp
  try ring

theorem deriv_HW (h : ℝ) :
    deriv (HW h) = fun t => h ^ 2 * (1 - Real.tanh (h * t) ^ 2) := by
  funext t
  have := (hasDerivAt_tanh_mul h t).const_mul h
  have h2 : HasDerivAt (HW h) (h ^ 2 * (1 - Real.tanh (h * t) ^ 2)) t := by
    have e : HW h = fun y => h * Real.tanh (h * y) := rfl
    rw [e]
    convert this using 1; ring
  exact h2.deriv

theorem deriv2_HW (h : ℝ) :
    deriv (deriv (HW h)) = fun t =>
      -2 * h ^ 3 * Real.tanh (h * t) * (1 - Real.tanh (h * t) ^ 2) := by
  rw [deriv_HW]
  funext t
  have hT := hasDerivAt_tanh_mul h t
  have := (((hT.pow 2).const_sub 1).const_mul (h ^ 2))
  have h2 : HasDerivAt (fun t => h ^ 2 * (1 - Real.tanh (h * t) ^ 2))
      (-2 * h ^ 3 * Real.tanh (h * t) * (1 - Real.tanh (h * t) ^ 2)) t := by
    convert this using 1; ring
  exact h2.deriv

theorem deriv3_HW (h : ℝ) :
    deriv (deriv (deriv (HW h))) = fun t =>
      -2 * h ^ 4 * (1 - Real.tanh (h * t) ^ 2) * (1 - 3 * Real.tanh (h * t) ^ 2) := by
  rw [deriv2_HW]
  funext t
  have hT := hasDerivAt_tanh_mul h t
  have := ((hT.mul ((hT.pow 2).const_sub 1)).const_mul (-2 * h ^ 3))
  have h2 : HasDerivAt (fun t => -2 * h ^ 3 * Real.tanh (h * t) * (1 - Real.tanh (h * t) ^ 2))
      (-2 * h ^ 4 * (1 - Real.tanh (h * t) ^ 2) * (1 - 3 * Real.tanh (h * t) ^ 2)) t := by
    convert this using 1
    · funext s; simp only [Pi.mul_apply, Pi.pow_apply]; ring
    · simp only [Pi.pow_apply]; ring
  exact h2.deriv

theorem one_sub_tanh_sq (x : ℝ) : 1 - Real.tanh x ^ 2 = 1 / Real.cosh x ^ 2 := by
  have hc : Real.cosh x ≠ 0 := (Real.cosh_pos _).ne'
  rw [Real.tanh_eq_sinh_div_cosh]
  field_simp
  have := Real.cosh_sq x
  linarith

theorem Feff_HW (α β h t : ℝ) :
    Feff α β (HW h) t = 1 - 2 * α * h ^ 2 - (2 * β + 2 * α) * h ^ 2 * Real.tanh (h * t) ^ 2 := by
  unfold Feff
  rw [deriv_HW]
  simp only [HW]
  ring

theorem Ncl_HW (α β h t : ℝ) :
    Ncl α β (HW h) t = h ^ 2 * (1 - Real.tanh (h * t) ^ 2)
      * (-2 + 8 * α * h ^ 2 + (4 * β - 12 * α) * h ^ 2 * Real.tanh (h * t) ^ 2) := by
  unfold Ncl
  rw [deriv3_HW, deriv2_HW, deriv_HW]
  simp only [HW]
  ring

/-- **The per-datum full-response reading admits ANEC-violating bounces at every renormalisation
scale.** For all anomaly coefficients `0 < α < β`, every Weyl coefficient `γ > 0` and every scale
`m > 0` there is `h₀ > 0` such that for every `h ≥ h₀` the flat FRW bounce `a = cosh(ht)`,
`H = h·tanh(ht)` satisfies:
(a) closed forms `F = 1 - 2αh² - (2β+2α)h²T²`, `ρ+p = h²(1-T²)(-2 + 8αh² + (4β-12α)h²T²)` for the
classical source, `Ḣ = h²(1-T²)` (`T = tanh(ht)`);
(b) the classical source obeys the null energy condition (`ρ+p ≥ 0`), `F < 0` at all times, and
`Ḣ > 0` (so `R_kk = -2Ḣ/a² < 0` at every point: ANEC is violated pointwise);
(c) at its future de Sitter end (`H → h`, `F → 1 - (2β+4α)h²`) the characteristic function `χ` of the
full non-local shear equation, with `L = log(m/h)` and `f0 = (1 - (2β+4α)h²)/(6γh²)`, has no zero with
`Re q ≥ 1`: every zero with `Re q > -1/2` is real and smaller than `1`. -/
theorem anom_stability_all_scales :
    ∀ α β γ m : ℝ, 0 < α → α < β → 0 < γ → 0 < m →
      ∃ h0 : ℝ, 0 < h0 ∧ ∀ h : ℝ, h0 ≤ h →
        (∀ t : ℝ,
          Feff α β (HW h) t = 1 - 2 * α * h ^ 2 - (2 * β + 2 * α) * h ^ 2 * Real.tanh (h * t) ^ 2 ∧
          Ncl α β (HW h) t = h ^ 2 * (1 - Real.tanh (h * t) ^ 2)
            * (-2 + 8 * α * h ^ 2 + (4 * β - 12 * α) * h ^ 2 * Real.tanh (h * t) ^ 2) ∧
          deriv (HW h) t = h ^ 2 * (1 - Real.tanh (h * t) ^ 2) ∧
          0 ≤ Ncl α β (HW h) t ∧ Feff α β (HW h) t < 0 ∧ 0 < deriv (HW h) t) ∧
        (∀ q : ℂ, -(1 / 2) < q.re →
          chi (Real.log (m / h)) ((1 - (2 * β + 4 * α) * h ^ 2) / (6 * γ * h ^ 2)) q = 0 →
            q.im = 0 ∧ q.re < 1) := by
  intro α β γ m hα hαβ hγ hm
  have hβα : 0 < β - α := by linarith
  set κ : ℝ := (2 * β + 4 * α) / (12 * γ) with hκ
  set h1 : ℝ := m * Real.exp (κ + γE - 1) with hh1
  have hh1pos : 0 < h1 := by positivity
  refine ⟨1 + 1 / α + 1 / (β - α) + h1, by positivity, ?_⟩
  intro h hh
  have hinvα : 0 < 1 / α := by positivity
  have hinvβ : 0 < 1 / (β - α) := by positivity
  have hpos : 0 < h := by linarith
  have hge1 : 1 + 1 / α ≤ h := by linarith
  have hge2 : 1 + 1 / (β - α) ≤ h := by linarith
  have hge3 : h1 ≤ h := by linarith
  -- α h² ≥ 4 and (β-α) h² ≥ 4
  have hA : 4 ≤ α * h ^ 2 := by
    have e : α * (1 + 1 / α) ^ 2 = α + 2 + 1 / α := by field_simp; ring
    have h2 : (1 + 1 / α) ^ 2 ≤ h ^ 2 := pow_le_pow_left₀ (by positivity) hge1 2
    have h3 : α * (1 + 1 / α) ^ 2 ≤ α * h ^ 2 := mul_le_mul_of_nonneg_left h2 hα.le
    have h4 : 2 ≤ α + 1 / α := by
      have : 0 ≤ (α - 1) ^ 2 / α := by positivity
      have e2 : (α - 1) ^ 2 / α = α + 1 / α - 2 := by field_simp; ring
      linarith
    linarith
  have hB : 4 ≤ (β - α) * h ^ 2 := by
    have e : (β - α) * (1 + 1 / (β - α)) ^ 2 = (β - α) + 2 + 1 / (β - α) := by field_simp; ring
    have h2 : (1 + 1 / (β - α)) ^ 2 ≤ h ^ 2 := pow_le_pow_left₀ (by positivity) hge2 2
    have h3 : (β - α) * (1 + 1 / (β - α)) ^ 2 ≤ (β - α) * h ^ 2 := mul_le_mul_of_nonneg_left h2 hβα.le
    have h4 : 2 ≤ (β - α) + 1 / (β - α) := by
      have : 0 ≤ ((β - α) - 1) ^ 2 / (β - α) := by positivity
      have e2 : ((β - α) - 1) ^ 2 / (β - α) = (β - α) + 1 / (β - α) - 2 := by field_simp; ring
      linarith
    linarith
  refine ⟨?_, ?_⟩
  · intro t
    have hF := Feff_HW α β h t
    have hN := Ncl_HW α β h t
    have hD : deriv (HW h) t = h ^ 2 * (1 - Real.tanh (h * t) ^ 2) := by rw [deriv_HW]
    have hx0 : 0 ≤ Real.tanh (h * t) ^ 2 := sq_nonneg _
    have hx1 : 0 < 1 - Real.tanh (h * t) ^ 2 := by
      rw [one_sub_tanh_sq]; positivity
    set x := Real.tanh (h * t) ^ 2 with hx
    have hh2 : 0 < h ^ 2 := by positivity
    refine ⟨hF, hN, hD, ?_, ?_, ?_⟩
    · rw [hN]
      have hbr : 0 ≤ -2 + 8 * α * h ^ 2 + (4 * β - 12 * α) * h ^ 2 * x := by
        have e : -2 + 8 * α * h ^ 2 + (4 * β - 12 * α) * h ^ 2 * x
            = (1 - x) * (-2 + 8 * α * h ^ 2) + x * (-2 + 4 * ((β - α) * h ^ 2)) := by ring
        rw [e]
        have t1 : 0 ≤ (1 - x) * (-2 + 8 * α * h ^ 2) := mul_nonneg hx1.le (by linarith)
        have t2 : 0 ≤ x * (-2 + 4 * ((β - α) * h ^ 2)) := mul_nonneg hx0 (by linarith)
        linarith
      exact mul_nonneg (mul_nonneg hh2.le hx1.le) hbr
    · rw [hF]
      have : 0 ≤ (2 * β + 2 * α) * h ^ 2 * x := by
        apply mul_nonneg (mul_nonneg (by linarith) hh2.le) hx0
      linarith
    · rw [hD]
      exact mul_pos hh2 hx1
  · intro q hq hchi
    set f0 : ℝ := (1 - (2 * β + 4 * α) * h ^ 2) / (6 * γ * h ^ 2) with hf0
    have hden : 0 < 6 * γ * h ^ 2 := by positivity
    have hnum : 1 - (2 * β + 4 * α) * h ^ 2 ≤ 0 := by nlinarith [hA, hB]
    have hf0le : f0 ≤ 0 := div_nonpos_of_nonpos_of_nonneg hnum hden.le
    have him := clause2 (Real.log (m / h)) f0 q hf0le hq hchi
    refine ⟨him, ?_⟩
    by_contra hge
    rw [not_lt] at hge
    have hqe : q = ((q.re : ℝ) : ℂ) := by
      apply Complex.ext <;> simp [him]
    -- threshold inequality
    have hL : Real.log (m / h) < 1 - γE + f0 / 2 := by
      have hmh : m / h ≤ Real.exp (-(κ + γE - 1)) := by
        rw [div_le_iff₀ hpos]
        have : m = h1 * Real.exp (-(κ + γE - 1)) := by
          rw [hh1, mul_assoc, ← Real.exp_add]; simp
        rw [this]
        have hexp : 0 < Real.exp (-(κ + γE - 1)) := Real.exp_pos _
        nlinarith [mul_le_mul_of_nonneg_right hge3 hexp.le]
      have hlog : Real.log (m / h) ≤ -(κ + γE - 1) := by
        have := Real.log_le_log (by positivity : 0 < m / h) hmh
        rwa [Real.log_exp] at this
      have hf : -κ < f0 / 2 := by
        have e : f0 / 2 = 1 / (12 * γ * h ^ 2) - κ := by
          rw [hf0, hκ]; field_simp; ring
        rw [e]
        have : 0 < 1 / (12 * γ * h ^ 2) := by positivity
        linarith
      linarith
    have := clause3 (Real.log (m / h)) f0 q.re hf0le hL hge
    rw [← hqe] at this
    exact this hchi

end AnomStabilityAllScales
