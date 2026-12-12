import Mathlib
import Lemmas.W2PbLayer

open Real MeasureTheory
open scoped ContDiff
open Filter
open scoped Topology

noncomputable section
namespace MasterConjecture




/-! ### Conformal height below `π` forces a negative ANEC integral (Wirtinger kernel) -/

/-- `l ↦ 1 / a(τ l)²` is integrable when the conformal time `η` (`η' = 1/a`) is bounded:
it is the derivative of the bounded monotone function `η ∘ τ`. -/
lemma integrable_inv_sq_tau {a η τ : ℝ → ℝ} {B : ℝ} (ha0 : ∀ t, 0 < a t)
    (hη : ∀ t, HasDerivAt η (1 / a t) t) (hηb : ∀ t, |η t| ≤ B)
    (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l) :
    Integrable (fun l => 1 / a (τ l) ^ 2) := by
  have hG : ∀ l, HasDerivAt (fun l => η (τ l)) (1 / a (τ l) ^ 2) l := fun l =>
    ((hη (τ l)).comp l (hτ l)).congr_deriv (by
      have := (ha0 (τ l)).ne'
      field_simp)
  have hnn : ∀ l, 0 ≤ 1 / a (τ l) ^ 2 := fun l => by
    have := ha0 (τ l)
    positivity
  have hmono : Monotone (fun l => η (τ l)) :=
    monotone_of_deriv_nonneg (fun l => (hG l).differentiableAt)
      (fun l => by rw [(hG l).deriv]; exact hnn l)
  have hba : BddAbove (Set.range fun l => η (τ l)) :=
    ⟨B, by rintro _ ⟨l, rfl⟩; exact (abs_le.mp (hηb _)).2⟩
  have hbb : BddBelow (Set.range fun l => η (τ l)) :=
    ⟨-B, by rintro _ ⟨l, rfl⟩; exact (abs_le.mp (hηb _)).1⟩
  have hT : Tendsto (fun l => η (τ l)) atTop (𝓝 (⨆ l, η (τ l))) := tendsto_atTop_ciSup hmono hba
  have hBt : Tendsto (fun l => η (τ l)) atBot (𝓝 (⨅ l, η (τ l))) := tendsto_atBot_ciInf hmono hbb
  have hI1 : IntegrableOn (fun l => 1 / a (τ l) ^ 2) (Set.Ioi 0) :=
    integrableOn_Ioi_deriv_of_nonneg (hG 0).continuousAt.continuousWithinAt
      (fun x _ => hG x) (fun x _ => hnn x) hT
  have hG2 : ∀ l, HasDerivAt (fun l => -η (τ (-l))) (1 / a (τ (-l)) ^ 2) l := fun l => by
    have := ((hG (-l)).comp l (hasDerivAt_neg l)).neg
    refine this.congr_deriv ?_
    ring
  have hG2top : Tendsto (fun l => -η (τ (-l))) atTop (𝓝 (-(⨅ l, η (τ l)))) :=
    (hBt.comp tendsto_neg_atTop_atBot).neg
  have hI2 : IntegrableOn (fun l => 1 / a (τ (-l)) ^ 2) (Set.Ioi 0) :=
    integrableOn_Ioi_deriv_of_nonneg (hG2 0).continuousAt.continuousWithinAt
      (fun x _ => hG2 x) (fun x _ => hnn (-x)) hG2top
  have hI3 : IntegrableOn (fun l => 1 / a (τ l) ^ 2) (Set.Iio 0) := by
    have := hI2.comp_neg
    simpa using this
  have hI4 : IntegrableOn (fun l => 1 / a (τ l) ^ 2) (Set.Ici 0) :=
    hI1.congr_set_ae Ioi_ae_eq_Ici.symm
  have := hI3.union hI4
  rwa [Set.Iio_union_Ici, integrableOn_univ] at this

/-- **Wirtinger kernel.** Scale factor `a ≥ m₀ > 0` with Hubble rate `H` (`ȧ = H a`, `Ḣ = H1`),
conformal time `η` (`η' = 1/a`) with `|η| ≤ θ₀ < π/2` (conformal height below `π`), `H` and
`Y = Ḣ − 1/a²` bounded, `a → ∞` at both ends, `τ` the cosmic time along a null geodesic in its
affine parameter (`τ' = 1/a(τ)`). Then `R_kk = −2Y/a²` is integrable along the geodesic and its
integral is negative. Identity behind it: with `Φ = −2(H/a − tan η / a²)`,
`−2Y/a = Φ' − 2 (H − tan η / a)² / a`. -/
theorem anec_neg_of_height {a H H1 η τ : ℝ → ℝ} {m0 θ0 CY CH : ℝ}
    (hm : 0 < m0) (h1 : ∀ t, m0 ≤ a t)
    (hda : ∀ t, HasDerivAt a (H t * a t) t) (hH : ∀ t, HasDerivAt H (H1 t) t)
    (hH1c : Continuous H1)
    (hη : ∀ t, HasDerivAt η (1 / a t) t) (hθ0 : θ0 < π / 2) (hηb : ∀ t, |η t| ≤ θ0)
    (hY : ∀ t, |H1 t - 1 / a t ^ 2| ≤ CY) (hHb : ∀ t, |H t| ≤ CH)
    (hatop : Tendsto a atTop atTop) (habot : Tendsto a atBot atTop)
    (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l) (htop : Tendsto τ atTop atTop)
    (hbot : Tendsto τ atBot atBot) :
    Integrable (fun l => -2 * (H1 (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2) ∧
      (∫ l, -2 * (H1 (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2) < 0 := by
  have ha0 : ∀ t, 0 < a t := fun t => lt_of_lt_of_le hm (h1 t)
  have hac : Continuous a := continuous_iff_continuousAt.2 fun t => (hda t).continuousAt
  have hτc : Continuous τ := continuous_iff_continuousAt.2 fun l => (hτ l).continuousAt
  have hk0 : 0 < Real.cos θ0 :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos, abs_nonneg (η 0), hηb 0], hθ0⟩
  have hkge : ∀ t, Real.cos θ0 ≤ Real.cos (η t) := fun t => by
    rw [← Real.cos_abs (η t)]
    exact Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith [Real.pi_pos]) (hηb t)
  have hk : ∀ t, 0 < Real.cos (η t) := fun t => lt_of_lt_of_le hk0 (hkge t)
  -- integrability
  have hfc : Continuous (fun l => -2 * (H1 (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2) := by
    have hden : Continuous fun l => a (τ l) ^ 2 := (hac.comp hτc).pow 2
    have hne : ∀ l, a (τ l) ^ 2 ≠ 0 := fun l => pow_ne_zero 2 (ha0 _).ne'
    exact (continuous_const.mul ((hH1c.comp hτc).sub (continuous_const.div hden hne))).div hden hne
  have hinv := integrable_inv_sq_tau ha0 hη hηb hτ
  have hint : Integrable (fun l => -2 * (H1 (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2) := by
    refine Integrable.mono' (hinv.const_mul (2 * CY)) hfc.aestronglyMeasurable
      (Filter.Eventually.of_forall fun l => ?_)
    have hnn : 0 ≤ 1 / a (τ l) ^ 2 := by
      have := ha0 (τ l)
      positivity
    have e : -2 * (H1 (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2
        = (-2 * (H1 (τ l) - 1 / a (τ l) ^ 2)) * (1 / a (τ l) ^ 2) := by ring
    rw [Real.norm_eq_abs, e, abs_mul, abs_of_nonneg hnn]
    refine mul_le_mul_of_nonneg_right ?_ hnn
    rw [abs_mul]
    have e2 : |(-2 : ℝ)| = 2 := by norm_num
    rw [e2]
    linarith [hY (τ l)]
  refine ⟨hint, ?_⟩
  set f : ℝ → ℝ := fun l => -2 * (H1 (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2 with hf
  -- the boundary function `Φ` and the non-negative remainder `P`
  set Φ : ℝ → ℝ :=
    fun t => -2 * (H t / a t - Real.sin (η t) / (Real.cos (η t) * a t ^ 2)) with hΦ
  set P : ℝ → ℝ :=
    fun t => (H t - Real.sin (η t) / (Real.cos (η t) * a t)) ^ 2 / a t with hP
  have hΦd : ∀ t, HasDerivAt Φ (-2 * (H1 t - 1 / a t ^ 2) / a t + 2 * P t) t := fun t => by
    have han := (ha0 t).ne'
    have hkn := (hk t).ne'
    have hs : HasDerivAt (fun t => Real.sin (η t)) (Real.cos (η t) * (1 / a t)) t :=
      (Real.hasDerivAt_sin (η t)).comp t (hη t)
    have hc : HasDerivAt (fun t => Real.cos (η t)) (-Real.sin (η t) * (1 / a t)) t :=
      (Real.hasDerivAt_cos (η t)).comp t (hη t)
    have hd1 := (hH t).div (hda t) han
    have hd2 := hs.div (hc.mul ((hda t).pow 2)) (mul_ne_zero hkn (pow_ne_zero 2 han))
    have hd := (hd1.sub hd2).const_mul (-2)
    refine hd.congr_deriv ?_
    simp only [hP, Pi.pow_apply, Pi.mul_apply]
    field_simp
    ring
  set g : ℝ → ℝ := fun l => 2 * P (τ l) / a (τ l) with hg
  have hFd : ∀ l, HasDerivAt (fun l => Φ (τ l)) (f l + g l) l := fun l => by
    refine ((hΦd (τ l)).comp l (hτ l)).congr_deriv ?_
    have han := (ha0 (τ l)).ne'
    simp only [hf, hg]
    field_simp
  have hg0 : ∀ l, 0 ≤ g l := fun l => by
    have := ha0 (τ l)
    simp only [hg, hP]
    positivity
  -- a primitive of `f`
  set Pf : ℝ → ℝ := fun l => ∫ x in (0:ℝ)..l, f x with hPf
  have hPfd : ∀ l, HasDerivAt Pf (f l) l :=
    fun l => (hfc.integral_hasStrictDerivAt 0 l).hasDerivAt
  set M : ℝ → ℝ := fun l => Φ (τ l) - Pf l with hM
  have hMd : ∀ l, HasDerivAt M (g l) l := fun l => by
    refine ((hFd l).sub (hPfd l)).congr_deriv ?_
    ring
  have hMmono : Monotone M :=
    monotone_of_deriv_nonneg (fun l => (hMd l).differentiableAt)
      (fun l => by rw [(hMd l).deriv]; exact hg0 l)
  -- `Φ → 0` at both ends
  have hΦb : ∀ t, ‖Φ t‖ ≤ 2 * (CH + 1 / (Real.cos θ0 * m0)) * (a t)⁻¹ := fun t => by
    have hat := ha0 t
    have hkt := hk t
    have hs : |Real.sin (η t)| ≤ 1 := Real.abs_sin_le_one _
    have e : Φ t = -2 * ((H t - Real.sin (η t) / (Real.cos (η t) * a t)) * (a t)⁻¹) := by
      simp only [hΦ]
      field_simp
    rw [Real.norm_eq_abs, e, abs_mul, abs_mul, abs_of_pos (inv_pos.mpr hat)]
    have e2 : |(-2 : ℝ)| = 2 := by norm_num
    rw [e2]
    have hb1 : |Real.sin (η t) / (Real.cos (η t) * a t)| ≤ 1 / (Real.cos θ0 * m0) := by
      rw [abs_div, abs_of_pos (mul_pos hkt hat)]
      exact div_le_div₀ zero_le_one hs (mul_pos hk0 hm) (mul_le_mul (hkge t) (h1 t) hm.le hkt.le)
    have hb2 : |H t - Real.sin (η t) / (Real.cos (η t) * a t)| ≤ CH + 1 / (Real.cos θ0 * m0) :=
      (abs_sub _ _).trans (add_le_add (hHb t) hb1)
    have := mul_le_mul_of_nonneg_right hb2 (inv_pos.mpr hat).le
    linarith
  have hΦtop : Tendsto Φ atTop (𝓝 0) := by
    refine squeeze_zero_norm hΦb ?_
    have := hatop.inv_tendsto_atTop.const_mul (2 * (CH + 1 / (Real.cos θ0 * m0)))
    simpa using this
  have hΦbot : Tendsto Φ atBot (𝓝 0) := by
    refine squeeze_zero_norm hΦb ?_
    have := habot.inv_tendsto_atTop.const_mul (2 * (CH + 1 / (Real.cos θ0 * m0)))
    simpa using this
  have hFtop : Tendsto (fun l => Φ (τ l)) atTop (𝓝 0) := hΦtop.comp htop
  have hFbot : Tendsto (fun l => Φ (τ (-l))) atTop (𝓝 0) :=
    hΦbot.comp (hbot.comp tendsto_neg_atTop_atBot)
  have hPflim : Tendsto (fun l => Pf l - Pf (-l)) atTop (𝓝 (∫ x, f x)) := by
    have h := intervalIntegral_tendsto_integral hint tendsto_neg_atTop_atBot tendsto_id
    refine h.congr fun l => ?_
    have hi : ∀ p q : ℝ, IntervalIntegrable f volume p q := fun p q => hfc.intervalIntegrable p q
    simp only [hPf, id]
    rw [intervalIntegral.integral_interval_sub_left (hi 0 l) (hi 0 (-l))]
  have hDlim : Tendsto (fun l => M l - M (-l)) atTop (𝓝 (0 - 0 - ∫ x, f x)) := by
    have := (hFtop.sub hFbot).sub hPflim
    refine this.congr fun l => ?_
    simp only [hM]
    ring
  have hDmono : Monotone (fun l => M l - M (-l)) := fun p q hpq =>
    sub_le_sub (hMmono hpq) (hMmono (neg_le_neg hpq))
  have hDle : ∀ l, M l - M (-l) ≤ 0 - 0 - ∫ x, f x := fun l => hDmono.ge_of_tendsto hDlim l
  have hI0 : (∫ x, f x) ≤ 0 := by
    have := hDle 0
    rw [neg_zero, sub_self] at this
    linarith
  rcases hI0.lt_or_eq with h | h
  · exact h
  · exfalso
    have key : ∀ p : ℝ, 0 ≤ p → M p = M (-p) := fun p hp => by
      have h1' := hDle p
      have h2' : M (-p) ≤ M p := hMmono (by linarith)
      rw [h] at h1'
      linarith
    have hconst : ∀ l, M l = M 0 := by
      intro l
      rcases le_total 0 l with hl | hl
      · have h1' := key l hl
        have h2' : M (-l) ≤ M 0 := hMmono (by linarith)
        have h3' : M 0 ≤ M l := hMmono hl
        linarith
      · have h1' := key (-l) (by linarith)
        rw [neg_neg] at h1'
        have h2' : M l ≤ M 0 := hMmono hl
        have h3' : M 0 ≤ M (-l) := hMmono (by linarith)
        linarith
    have hgz : ∀ l, g l = 0 := fun l => by
      have h1' : HasDerivAt M 0 l := by
        have e : M = fun _ => M 0 := funext hconst
        rw [e]
        exact hasDerivAt_const l _
      exact (hMd l).unique h1'
    have hsurj : Function.Surjective τ := hτc.surjective htop hbot
    have hHt : ∀ t, H t = Real.sin (η t) / (Real.cos (η t) * a t) := fun t => by
      obtain ⟨l, rfl⟩ := hsurj t
      have han := (ha0 (τ l)).ne'
      have h0 : 2 * ((H (τ l) - Real.sin (η (τ l)) / (Real.cos (η (τ l)) * a (τ l))) ^ 2
          / a (τ l)) / a (τ l) = 0 := hgz l
      have hsq : (H (τ l) - Real.sin (η (τ l)) / (Real.cos (η (τ l)) * a (τ l))) ^ 2 = 0 := by
        rcases div_eq_zero_iff.mp h0 with h' | h'
        · have h'' : (H (τ l) - Real.sin (η (τ l)) / (Real.cos (η (τ l)) * a (τ l))) ^ 2
              / a (τ l) = 0 := by linarith
          rcases div_eq_zero_iff.mp h'' with h3 | h3
          · exact h3
          · exact absurd h3 han
        · exact absurd h' han
      have := pow_eq_zero_iff (two_ne_zero) |>.mp hsq
      linarith
    have hKd : ∀ t, HasDerivAt (fun t => a t * Real.cos (η t)) 0 t := fun t => by
      have hc : HasDerivAt (fun t => Real.cos (η t)) (-Real.sin (η t) * (1 / a t)) t :=
        (Real.hasDerivAt_cos (η t)).comp t (hη t)
      refine ((hda t).mul hc).congr_deriv ?_
      have han := (ha0 t).ne'
      have hkn := (hk t).ne'
      rw [hHt t]
      field_simp
      ring
    have hKc : ∀ t, a t * Real.cos (η t) = a 0 * Real.cos (η 0) := fun t =>
      is_const_of_deriv_eq_zero (fun t => (hKd t).differentiableAt) (fun t => (hKd t).deriv) t 0
    obtain ⟨t, ht⟩ := (hatop.eventually_gt_atTop (a 0 * Real.cos (η 0) / Real.cos θ0)).exists
    have h3 : a 0 * Real.cos (η 0) < a t * Real.cos θ0 := by
      rwa [div_lt_iff₀ hk0] at ht
    have h4 : a t * Real.cos θ0 ≤ a t * Real.cos (η t) :=
      mul_le_mul_of_nonneg_left (hkge t) (ha0 t).le
    linarith [hKc t]



/-! ### The counterexample on the hemisphere chart -/

/-- On closed FRW the Schouten tensor is `lam g + c w ⊗ w` with `lam = (H² + 1/a²)/2`,
`c = −(Ḣ − 1/a²)`, `w = dt`. -/
lemma schDeg_hemi {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t) (x : Pt) :
    SchDeg (hemi a) x ((hub a (x 0) ^ 2 + 1 / a (x 0) ^ 2) / 2)
      (-(deriv (hub a) (x 0) - 1 / a (x 0) ^ 2)) ![1, 0, 0, 0] := by
  intro i j
  have h : a (x 0) ≠ 0 := (hpos _).ne'
  unfold Sch
  rw [ric_hemi ha hpos, scal_hemi ha hpos]
  fin_cases i <;> fin_cases j <;> simp [RicH, hemi, lift, scalH] <;> field_simp <;> ring

/-! ### The static AdS₃-sliced mirror -/

/-- On the AdS₃-sliced metric the Schouten tensor is `lam g + c w ⊗ w` with
`lam = −(K² + 1/b²)/2`, `c = −(K′ − 1/b²)`, `w = dx¹` (`K = b′/b`). -/
lemma schDeg_ads {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t) (x : Pt) :
    SchDeg (adsm b) x (-(hub b (x 1) ^ 2 + 1 / b (x 1) ^ 2) / 2)
      (-(deriv (hub b) (x 1) - 1 / b (x 1) ^ 2)) ![0, 1, 0, 0] := by
  intro i j
  have h : b (x 1) ≠ 0 := (hpos _).ne'
  have hE : Ex (x 2) ≠ 0 := (Ex_pos _).ne'
  unfold Sch
  rw [ric_ads hb hpos, scal_ads hb hpos]
  fin_cases i <;> fin_cases j <;> simp [RicA, adsm, lift1, scalA] <;> field_simp <;> ring

namespace Pa

theorem witness_clause (α β : ℝ) (hα : α < 0) (hr1 : 7 * (-α) ≤ β) (hr2 : β ≤ (17 / 2) * (-α)) :
    ¬ MC (T_anomW α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x) := by
  have hden : 0 < β - (-1595 / 1346) * α := by nlinarith
  have hc : 0 < Real.sqrt ((12844107 / 67300000) / (β - (-1595 / 1346) * α)) := Real.sqrt_pos.2 (by positivity)
  have hc2 : Real.sqrt ((12844107 / 67300000) / (β - (-1595 / 1346) * α)) ^ 2 = (12844107 / 67300000) / (β - (-1595 / 1346) * α) :=
    Real.sq_sqrt (by positivity)
  set c := Real.sqrt ((12844107 / 67300000) / (β - (-1595 / 1346) * α)) with hcdef
  have hAe : α * c ^ 2 = (12844107 / 67300000) * α / (β - (-1595 / 1346) * α) := by rw [hc2]; ring
  have hA1 : (-1641 / 50000) ≤ α * c ^ 2 := by rw [hAe, le_div_iff₀ hden]; nlinarith
  have hA2 : α * c ^ 2 ≤ (-2609 / 100000) := by rw [hAe, div_le_iff₀ hden]; nlinarith
  have hne : β - (-1595 / 1346) * α ≠ 0 := hden.ne'
  have h3 : (β - (-1595 / 1346) * α) * c ^ 2 = (12844107 / 67300000) := by
    rw [hc2]; exact mul_div_cancel₀ _ hne
  have hB : β * c ^ 2 = (-1595 / 1346) * (α * c ^ 2) + (12844107 / 67300000) := by
    linear_combination h3
  have ha : ContDiff ℝ ∞ (aW c) := contDiff_aW hc
  have hpos : ∀ t, 0 < aW c t := aW_pos hc
  have hm : (0 : ℝ) < 616 / 1001 / c := by positivity
  have h1 : ∀ t, 616 / 1001 / c ≤ aW c t := aW_ge hc
  have hη : ∀ t, HasDerivAt (etaW c) (1 / aW c t) t := hasDerivAt_etaW hc
  have hθ0 : (1261335 / 1261568) * (π / 2) < π / 2 := by linarith [Real.pi_pos]
  have hηb : ∀ t, |etaW c t| ≤ (1261335 / 1261568) * (π / 2) := etaW_abs hc
  have hηI : ∀ t, etaW c t ∈ Set.Ioo (-(π / 2)) (π / 2) := fun t => by
    have := abs_le.1 (hηb t)
    constructor <;> linarith [Real.pi_pos]
  have hcos : ∀ t, 0 < Real.cos (etaW c t) := fun t => Real.cos_pos_of_mem_Ioo (hηI t)
  have hN := N_aW_nonneg hc hA1 hA2 hB
  have hρ := R_aW_nonneg hc hA1 hA2 hB
  have hmem : Ein (hemi (aW c)) ∈ T_anomW α β (hemi (aW c)) :=
    ein_hemi_mem_anomW ha hpos (confFlat_hemi ha hpos hη hcos) hN hρ
  have hF := F_aW_pos hc hA1 hA2 hB
  have hadm : A_F α β (hemi (aW c)) (Ein (hemi (aW c))) ∧
      ∀ x : Pt, 0 < 1 - α / 3 * scal (hemi (aW c)) x := by
    refine ⟨fun x => ⟨_, _, _, schDeg_hemi ha hpos x, ?_⟩, fun x => ?_⟩
    · rw [scal_hemi ha hpos]
      exact hF (x 0)
    · rw [scal_hemi ha hpos]
      have h2 := hF (x 0)
      have h3 : 0 ≤ 4 * β * ((hub (aW c) (x 0) ^ 2 + 1 / aW c (x 0) ^ 2) / 2) := by
        have := hpos (x 0)
        have : 0 ≤ β := by linarith
        positivity
      show 0 < 1 - α / 3 * scalH (aW c) (x 0)
      linarith
  obtain ⟨CH, hHb⟩ := hub_aW_bound hc
  obtain ⟨CY, hY⟩ := Y_aW_bound hc
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau' ha.continuous hm h1
  have hH1c : Continuous (deriv (hub (aW c))) :=
    ((contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2).continuous
  obtain ⟨hint, hneg⟩ := anec_neg_of_height hm h1 (hasDerivAt_a ha hpos)
    (hasDerivAt_hub ha hpos) hH1c hη hθ0 hηb hY hHb (aW_atTop hc) (aW_atBot hc) hτ htop hbot
  have hal : along (Ein (hemi (aW c))) (gamH (etaW c) τ)
      = fun l => -2 * (deriv (hub (aW c)) (τ l) - 1 / aW c (τ l) ^ 2) / aW c (τ l) ^ 2 :=
    funext fun l => along_ein_gamH ha hpos hη hcos hτ l
  intro hMC
  have := hMC (hemi (aW c)) (Ein (hemi (aW c))) (gamH (etaW c) τ) (isSpacetime_hemi ha hpos)
    hmem (fun x i j => rfl) hadm (geodesic_gamH ha hpos hη hcos hτ) (null_gamH hpos hη hcos hτ)
    (achronal_hemi hpos hη (lipschitz_etaW hc) hηI) (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

end Pa

namespace Pa

/-- Clause (1) of the static root theorem. -/
theorem static_witness_clause (α β : ℝ) (hα : 0 < α) (hr1 : 7 * α ≤ -β)
    (hr2 : -β ≤ (17 / 2) * α) :
    ¬ MC (T_anom α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x) := by
  have hden : 0 < (-β) - (-1595 / 1346) * (-α) := by nlinarith
  have hne : (-β) - (-1595 / 1346) * (-α) ≠ 0 := hden.ne'
  have hc : 0 < Real.sqrt ((12844107 / 67300000) / ((-β) - (-1595 / 1346) * (-α))) := Real.sqrt_pos.2 (by positivity)
  have hc2 : Real.sqrt ((12844107 / 67300000) / ((-β) - (-1595 / 1346) * (-α))) ^ 2 = (12844107 / 67300000) / ((-β) - (-1595 / 1346) * (-α)) :=
    Real.sq_sqrt (by positivity)
  set c := Real.sqrt ((12844107 / 67300000) / ((-β) - (-1595 / 1346) * (-α))) with hcdef
  have hAe : (-α) * c ^ 2 = (12844107 / 67300000) * (-α) / ((-β) - (-1595 / 1346) * (-α)) := by rw [hc2]; ring
  have hA1 : (-1641 / 50000) ≤ (-α) * c ^ 2 := by rw [hAe, le_div_iff₀ hden]; nlinarith
  have hA2 : (-α) * c ^ 2 ≤ (-2609 / 100000) := by rw [hAe, div_le_iff₀ hden]; nlinarith
  have h3 : ((-β) - (-1595 / 1346) * (-α)) * c ^ 2 = (12844107 / 67300000) := by
    rw [hc2]; exact mul_div_cancel₀ _ hne
  have hB : (-β) * c ^ 2 = (-1595 / 1346) * ((-α) * c ^ 2) + (12844107 / 67300000) := by
    linear_combination h3
  have ha : ContDiff ℝ ∞ (aW c) := contDiff_aW hc
  have hpos : ∀ t, 0 < aW c t := aW_pos hc
  have hm : (0 : ℝ) < 616 / 1001 / c := by positivity
  have h1 : ∀ t, 616 / 1001 / c ≤ aW c t := aW_ge hc
  have hη : ∀ t, HasDerivAt (etaW c) (1 / aW c t) t := hasDerivAt_etaW hc
  have hθ0 : (1261335 / 1261568) * (π / 2) < π / 2 := by linarith [Real.pi_pos]
  have hηb : ∀ t, |etaW c t| ≤ (1261335 / 1261568) * (π / 2) := etaW_abs hc
  have hcos : ∀ t, 0 < Real.cos (etaW c t) := fun t => by
    have := abs_le.1 (hηb t)
    exact Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
  have hN0 := N_aW_nonneg hc hA1 hA2 hB
  have hN : ∀ t, 0 ≤ rA α β (aW c) t - qA α β (aW c) t := fun t => by
    have := hN0 t
    simp only [neg_neg] at this
    exact this
  have hmem : Ein (adsm (aW c)) ∈ T_anom α β (adsm (aW c)) :=
    ein_ads_mem_anom ha hpos (confFlat_ads ha hpos hη) hN
  have hF := F_aW_pos hc hA1 hA2 hB
  have hadm : A_F α β (adsm (aW c)) (Ein (adsm (aW c))) ∧
      ∀ x : Pt, 0 < 1 - α / 3 * scal (adsm (aW c)) x := by
    refine ⟨fun x => ⟨_, _, _, schDeg_ads ha hpos x, ?_⟩, fun x => ?_⟩
    · rw [scal_ads ha hpos]
      have h2 := hF (x 1)
      simp only [lift1, scalA]
      simp only [scalH] at h2
      linarith
    · rw [scal_ads ha hpos]
      have h2 := hF (x 1)
      simp only [lift1, scalA]
      simp only [scalH] at h2
      have h4 : 0 ≤ (-β) * (hub (aW c) (x 1) ^ 2 + 1 / aW c (x 1) ^ 2) := by
        have := hpos (x 1)
        have : 0 ≤ -β := by linarith
        positivity
      nlinarith
  obtain ⟨CH, hHb⟩ := hub_aW_bound hc
  obtain ⟨CY, hY⟩ := Y_aW_bound hc
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau' ha.continuous hm h1
  have hH1c : Continuous (deriv (hub (aW c))) :=
    ((contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2).continuous
  obtain ⟨hint, hneg⟩ := anec_neg_of_height hm h1 (hasDerivAt_a ha hpos)
    (hasDerivAt_hub ha hpos) hH1c hη hθ0 hηb hY hHb (aW_atTop hc) (aW_atBot hc) hτ htop hbot
  have hal : along (Ein (adsm (aW c))) (gamA (etaW c) τ)
      = fun l => -2 * (deriv (hub (aW c)) (τ l) - 1 / aW c (τ l) ^ 2) / aW c (τ l) ^ 2 :=
    funext fun l => along_ein_gamA ha hpos hη hcos hτ l
  intro hMC
  have := hMC (adsm (aW c)) (Ein (adsm (aW c))) (gamA (etaW c) τ) (isSpacetime_ads ha hpos)
    hmem (fun x i j => rfl) hadm (geodesic_gamA ha hpos hη hcos hτ) (null_gamA hpos hη hcos hτ)
    (achronal_ads hpos hη (lipschitz_etaW hc) hcos) (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

end Pa

namespace Pb

theorem witness_clause (α β : ℝ) (hα : α < 0) (hr1 : (17 / 2) * (-α) ≤ β) (hr2 : β ≤ 10 * (-α)) :
    ¬ MC (T_anomW α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x) := by
  have hden : 0 < β - (-29 / 22) * α := by nlinarith
  have hc : 0 < Real.sqrt ((105623 / 550000) / (β - (-29 / 22) * α)) := Real.sqrt_pos.2 (by positivity)
  have hc2 : Real.sqrt ((105623 / 550000) / (β - (-29 / 22) * α)) ^ 2 = (105623 / 550000) / (β - (-29 / 22) * α) :=
    Real.sq_sqrt (by positivity)
  set c := Real.sqrt ((105623 / 550000) / (β - (-29 / 22) * α)) with hcdef
  have hAe : α * c ^ 2 = (105623 / 550000) * α / (β - (-29 / 22) * α) := by rw [hc2]; ring
  have hA1 : (-1337 / 50000) ≤ α * c ^ 2 := by rw [hAe, le_div_iff₀ hden]; nlinarith
  have hA2 : α * c ^ 2 ≤ (-553 / 25000) := by rw [hAe, div_le_iff₀ hden]; nlinarith
  have hne : β - (-29 / 22) * α ≠ 0 := hden.ne'
  have h3 : (β - (-29 / 22) * α) * c ^ 2 = (105623 / 550000) := by
    rw [hc2]; exact mul_div_cancel₀ _ hne
  have hB : β * c ^ 2 = (-29 / 22) * (α * c ^ 2) + (105623 / 550000) := by
    linear_combination h3
  have ha : ContDiff ℝ ∞ (aW c) := contDiff_aW hc
  have hpos : ∀ t, 0 < aW c t := aW_pos hc
  have hm : (0 : ℝ) < 615 / 1001 / c := by positivity
  have h1 : ∀ t, 615 / 1001 / c ≤ aW c t := aW_ge hc
  have hη : ∀ t, HasDerivAt (etaW c) (1 / aW c t) t := hasDerivAt_etaW hc
  have hθ0 : (628277 / 629760) * (π / 2) < π / 2 := by linarith [Real.pi_pos]
  have hηb : ∀ t, |etaW c t| ≤ (628277 / 629760) * (π / 2) := etaW_abs hc
  have hηI : ∀ t, etaW c t ∈ Set.Ioo (-(π / 2)) (π / 2) := fun t => by
    have := abs_le.1 (hηb t)
    constructor <;> linarith [Real.pi_pos]
  have hcos : ∀ t, 0 < Real.cos (etaW c t) := fun t => Real.cos_pos_of_mem_Ioo (hηI t)
  have hN := N_aW_nonneg hc hA1 hA2 hB
  have hρ := R_aW_nonneg hc hA1 hA2 hB
  have hmem : Ein (hemi (aW c)) ∈ T_anomW α β (hemi (aW c)) :=
    ein_hemi_mem_anomW ha hpos (confFlat_hemi ha hpos hη hcos) hN hρ
  have hF := F_aW_pos hc hA1 hA2 hB
  have hadm : A_F α β (hemi (aW c)) (Ein (hemi (aW c))) ∧
      ∀ x : Pt, 0 < 1 - α / 3 * scal (hemi (aW c)) x := by
    refine ⟨fun x => ⟨_, _, _, schDeg_hemi ha hpos x, ?_⟩, fun x => ?_⟩
    · rw [scal_hemi ha hpos]
      exact hF (x 0)
    · rw [scal_hemi ha hpos]
      have h2 := hF (x 0)
      have h3 : 0 ≤ 4 * β * ((hub (aW c) (x 0) ^ 2 + 1 / aW c (x 0) ^ 2) / 2) := by
        have := hpos (x 0)
        have : 0 ≤ β := by linarith
        positivity
      show 0 < 1 - α / 3 * scalH (aW c) (x 0)
      linarith
  obtain ⟨CH, hHb⟩ := hub_aW_bound hc
  obtain ⟨CY, hY⟩ := Y_aW_bound hc
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau' ha.continuous hm h1
  have hH1c : Continuous (deriv (hub (aW c))) :=
    ((contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2).continuous
  obtain ⟨hint, hneg⟩ := anec_neg_of_height hm h1 (hasDerivAt_a ha hpos)
    (hasDerivAt_hub ha hpos) hH1c hη hθ0 hηb hY hHb (aW_atTop hc) (aW_atBot hc) hτ htop hbot
  have hal : along (Ein (hemi (aW c))) (gamH (etaW c) τ)
      = fun l => -2 * (deriv (hub (aW c)) (τ l) - 1 / aW c (τ l) ^ 2) / aW c (τ l) ^ 2 :=
    funext fun l => along_ein_gamH ha hpos hη hcos hτ l
  intro hMC
  have := hMC (hemi (aW c)) (Ein (hemi (aW c))) (gamH (etaW c) τ) (isSpacetime_hemi ha hpos)
    hmem (fun x i j => rfl) hadm (geodesic_gamH ha hpos hη hcos hτ) (null_gamH hpos hη hcos hτ)
    (achronal_hemi hpos hη (lipschitz_etaW hc) hηI) (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

end Pb

namespace Pb

/-- Clause (1) of the static root theorem. -/
theorem static_witness_clause (α β : ℝ) (hα : 0 < α) (hr1 : (17 / 2) * α ≤ -β)
    (hr2 : -β ≤ 10 * α) :
    ¬ MC (T_anom α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x) := by
  have hden : 0 < (-β) - (-29 / 22) * (-α) := by nlinarith
  have hne : (-β) - (-29 / 22) * (-α) ≠ 0 := hden.ne'
  have hc : 0 < Real.sqrt ((105623 / 550000) / ((-β) - (-29 / 22) * (-α))) := Real.sqrt_pos.2 (by positivity)
  have hc2 : Real.sqrt ((105623 / 550000) / ((-β) - (-29 / 22) * (-α))) ^ 2 = (105623 / 550000) / ((-β) - (-29 / 22) * (-α)) :=
    Real.sq_sqrt (by positivity)
  set c := Real.sqrt ((105623 / 550000) / ((-β) - (-29 / 22) * (-α))) with hcdef
  have hAe : (-α) * c ^ 2 = (105623 / 550000) * (-α) / ((-β) - (-29 / 22) * (-α)) := by rw [hc2]; ring
  have hA1 : (-1337 / 50000) ≤ (-α) * c ^ 2 := by rw [hAe, le_div_iff₀ hden]; nlinarith
  have hA2 : (-α) * c ^ 2 ≤ (-553 / 25000) := by rw [hAe, div_le_iff₀ hden]; nlinarith
  have h3 : ((-β) - (-29 / 22) * (-α)) * c ^ 2 = (105623 / 550000) := by
    rw [hc2]; exact mul_div_cancel₀ _ hne
  have hB : (-β) * c ^ 2 = (-29 / 22) * ((-α) * c ^ 2) + (105623 / 550000) := by
    linear_combination h3
  have ha : ContDiff ℝ ∞ (aW c) := contDiff_aW hc
  have hpos : ∀ t, 0 < aW c t := aW_pos hc
  have hm : (0 : ℝ) < 615 / 1001 / c := by positivity
  have h1 : ∀ t, 615 / 1001 / c ≤ aW c t := aW_ge hc
  have hη : ∀ t, HasDerivAt (etaW c) (1 / aW c t) t := hasDerivAt_etaW hc
  have hθ0 : (628277 / 629760) * (π / 2) < π / 2 := by linarith [Real.pi_pos]
  have hηb : ∀ t, |etaW c t| ≤ (628277 / 629760) * (π / 2) := etaW_abs hc
  have hcos : ∀ t, 0 < Real.cos (etaW c t) := fun t => by
    have := abs_le.1 (hηb t)
    exact Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
  have hN0 := N_aW_nonneg hc hA1 hA2 hB
  have hN : ∀ t, 0 ≤ rA α β (aW c) t - qA α β (aW c) t := fun t => by
    have := hN0 t
    simp only [neg_neg] at this
    exact this
  have hmem : Ein (adsm (aW c)) ∈ T_anom α β (adsm (aW c)) :=
    ein_ads_mem_anom ha hpos (confFlat_ads ha hpos hη) hN
  have hF := F_aW_pos hc hA1 hA2 hB
  have hadm : A_F α β (adsm (aW c)) (Ein (adsm (aW c))) ∧
      ∀ x : Pt, 0 < 1 - α / 3 * scal (adsm (aW c)) x := by
    refine ⟨fun x => ⟨_, _, _, schDeg_ads ha hpos x, ?_⟩, fun x => ?_⟩
    · rw [scal_ads ha hpos]
      have h2 := hF (x 1)
      simp only [lift1, scalA]
      simp only [scalH] at h2
      linarith
    · rw [scal_ads ha hpos]
      have h2 := hF (x 1)
      simp only [lift1, scalA]
      simp only [scalH] at h2
      have h4 : 0 ≤ (-β) * (hub (aW c) (x 1) ^ 2 + 1 / aW c (x 1) ^ 2) := by
        have := hpos (x 1)
        have : 0 ≤ -β := by linarith
        positivity
      nlinarith
  obtain ⟨CH, hHb⟩ := hub_aW_bound hc
  obtain ⟨CY, hY⟩ := Y_aW_bound hc
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau' ha.continuous hm h1
  have hH1c : Continuous (deriv (hub (aW c))) :=
    ((contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2).continuous
  obtain ⟨hint, hneg⟩ := anec_neg_of_height hm h1 (hasDerivAt_a ha hpos)
    (hasDerivAt_hub ha hpos) hH1c hη hθ0 hηb hY hHb (aW_atTop hc) (aW_atBot hc) hτ htop hbot
  have hal : along (Ein (adsm (aW c))) (gamA (etaW c) τ)
      = fun l => -2 * (deriv (hub (aW c)) (τ l) - 1 / aW c (τ l) ^ 2) / aW c (τ l) ^ 2 :=
    funext fun l => along_ein_gamA ha hpos hη hcos hτ l
  intro hMC
  have := hMC (adsm (aW c)) (Ein (adsm (aW c))) (gamA (etaW c) τ) (isSpacetime_ads ha hpos)
    hmem (fun x i j => rfl) hadm (geodesic_gamA ha hpos hη hcos hτ) (null_gamA hpos hη hcos hτ)
    (achronal_ads hpos hη (lipschitz_etaW hc) hcos) (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

end Pb

/-- **Positive effective gravitational coupling does not rescue the Master Conjecture: the
interval `7 |α| ≤ |β| ≤ 10 |α|`, closed FRW and its static AdS₃ mirror.**
(1)–(3) For every `α < 0` and every `β` with `7 |α| ≤ β ≤ 10 |α|`:
`MC[T_anomW α β, A_F[α, β] ∧ f > 0]`, `MC[T_anomW α β, A_F[α, β]]` and `MC[T_anom α β, A_F[α, β]]`
are false (closed FRW witnesses on the hemisphere chart; classical part obeys the weak energy
condition, `F > 0` and `f = 1 - (α/3) R > 0` everywhere, complete achronal null geodesic with
integrable stress tensor and negative ANEC integral).
(4)–(5) For every `α > 0` and every `β` with `7 α ≤ -β ≤ 10 α`:
`MC[T_anom α β, A_F[α, β] ∧ f > 0]` and `MC[T_anom α β, A_F[α, β]]` are false (static AdS₃-sliced
mirror witnesses; classical part obeys the null energy condition). -/
theorem effective_coupling_wide2 :
    (∀ α β : ℝ, α < 0 → 7 * (-α) ≤ β → β ≤ 10 * (-α) →
      ¬ MC (T_anomW α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x)) ∧
    (∀ α β : ℝ, α < 0 → 7 * (-α) ≤ β → β ≤ 10 * (-α) → ¬ MC (T_anomW α β) (A_F α β)) ∧
    (∀ α β : ℝ, α < 0 → 7 * (-α) ≤ β → β ≤ 10 * (-α) → ¬ MC (T_anom α β) (A_F α β)) ∧
    (∀ α β : ℝ, 0 < α → 7 * α ≤ -β → -β ≤ 10 * α →
      ¬ MC (T_anom α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x)) ∧
    (∀ α β : ℝ, 0 < α → 7 * α ≤ -β → -β ≤ 10 * α → ¬ MC (T_anom α β) (A_F α β)) := by
  have h1 : ∀ α β : ℝ, α < 0 → 7 * (-α) ≤ β → β ≤ 10 * (-α) →
      ¬ MC (T_anomW α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x) := by
    intro α β hα h7 h10
    rcases le_total β (17 / 2 * (-α)) with h | h
    · exact Pa.witness_clause α β hα h7 h
    · exact Pb.witness_clause α β hα h h10
  have h4 : ∀ α β : ℝ, 0 < α → 7 * α ≤ -β → -β ≤ 10 * α →
      ¬ MC (T_anom α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x) := by
    intro α β hα h7 h10
    rcases le_total (-β) (17 / 2 * α) with h | h
    · exact Pa.static_witness_clause α β hα h7 h
    · exact Pb.static_witness_clause α β hα h h10
  refine ⟨h1, fun α β hα h7 h10 hMC => h1 α β hα h7 h10 ?_,
    fun α β hα h7 h10 hMC => h1 α β hα h7 h10 ?_, h4,
    fun α β hα h7 h10 hMC => h4 α β hα h7 h10 ?_⟩
  · intro g S Γ hg hS hE hA hG hN hAc hI
    exact hMC g S Γ hg hS hE hA.1 hG hN hAc hI
  · intro g S Γ hg hS hE hA hG hN hAc hI
    exact hMC g S Γ hg (anomW_subset α β g hS) hE hA.1 hG hN hAc hI
  · intro g S Γ hg hS hE hA hG hN hAc hI
    exact hMC g S Γ hg hS hE hA.1 hG hN hAc hI

end MasterConjecture
