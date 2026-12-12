import Mathlib

open Set Filter Topology MeasureTheory

namespace AnomStability

/-! Spatially flat FRW metric `g = diag(-1, a², a², a²)`, units `8πG = 1`, `H = ȧ/a` the Hubble
function, quantum stress tensor `T^Q = -(α/6)·⁽¹⁾H - β·⁽³⁾H` as in round 1. All objects below are
explicit functions of `H` (model definitions, not quantum field theory). -/

/-- Coefficient of `g̈` in the linearised tensor-mode equation of the local model (Starobinsky 1981,
eq. (7), left-hand side): `1 - 2βH² - (α/3)R`, `R = 6(Ḣ + 2H²)`. -/
noncomputable def Feff (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * H t ^ 2 - 2 * α * (deriv H t + 2 * H t ^ 2)

/-- `ρ + p` of the classical source `S_cl := Ein - T^Q` on flat FRW; `S_cl` obeys the null energy
condition iff `0 ≤ Ncl`. -/
noncomputable def Ncl (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * deriv H t * (1 - 2 * β * H t ^ 2)
    + α * (12 * deriv H t ^ 2 + 6 * H t * deriv (deriv H) t + 2 * deriv (deriv (deriv H)) t)

/-- Smallness functional: `0 < Geff` iff `2βH² + 6αḢ < 1`. -/
noncomputable def Geff (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * H t ^ 2 - 6 * α * deriv H t

/-- The round-1 cosh bounce: `a = cosh(ht)`, `H = h·tanh(ht)`, `h = 1/√(2α)`, `β = 2α`. -/
noncomputable def hC (α : ℝ) : ℝ := 1 / Real.sqrt (2 * α)
noncomputable def aC (α : ℝ) (t : ℝ) : ℝ := Real.cosh (hC α * t)
noncomputable def HC (α : ℝ) (t : ℝ) : ℝ := hC α * Real.tanh (hC α * t)

/-- Null completeness of flat FRW: the affine parameter `λ = ∫ a dt` diverges at both ends. -/
def NullComplete (a : ℝ → ℝ) : Prop := ¬ IntegrableOn a (Ioi 0) ∧ ¬ IntegrableOn a (Iio 0)

/-- Homogeneous shear (Bianchi-I, `k = 0` tensor) mode `g_ij = a² diag(e^{2g}, e^{-2g}, 1)` to
first order in `g`, local model: `d/dt (a³ · Feff · ġ) = 0` on the set `I`. -/
def ShearEq (α β : ℝ) (a H g : ℝ → ℝ) (I : Set ℝ) : Prop :=
  ∀ t ∈ I, HasDerivAt (fun s => a s ^ 3 * Feff α β H s * deriv g s) 0 t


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

theorem hC_sq {α : ℝ} (hα : 0 < α) : α * hC α ^ 2 = 1 / 2 := by
  unfold hC
  have h2 : (0 : ℝ) ≤ 2 * α := by positivity
  rw [div_pow, Real.sq_sqrt h2]
  field_simp

theorem deriv_HC (α : ℝ) :
    deriv (HC α) = fun t => hC α ^ 2 * (1 - Real.tanh (hC α * t) ^ 2) := by
  funext t
  have := (hasDerivAt_tanh_mul (hC α) t).const_mul (hC α)
  have h2 : HasDerivAt (HC α) (hC α ^ 2 * (1 - Real.tanh (hC α * t) ^ 2)) t := by
    have e : HC α = fun y => hC α * Real.tanh (hC α * y) := rfl
    rw [e]
    convert this using 1; ring
  exact h2.deriv

theorem deriv2_HC (α : ℝ) :
    deriv (deriv (HC α)) = fun t =>
      -2 * hC α ^ 3 * Real.tanh (hC α * t) * (1 - Real.tanh (hC α * t) ^ 2) := by
  rw [deriv_HC]
  funext t
  have hT := hasDerivAt_tanh_mul (hC α) t
  have := (((hT.pow 2).const_sub 1).const_mul (hC α ^ 2))
  have h2 : HasDerivAt (fun t => hC α ^ 2 * (1 - Real.tanh (hC α * t) ^ 2))
      (-2 * hC α ^ 3 * Real.tanh (hC α * t) * (1 - Real.tanh (hC α * t) ^ 2)) t := by
    convert this using 1; ring
  exact h2.deriv

theorem deriv3_HC (α : ℝ) :
    deriv (deriv (deriv (HC α))) = fun t =>
      -2 * hC α ^ 4 * (1 - Real.tanh (hC α * t) ^ 2) * (1 - 3 * Real.tanh (hC α * t) ^ 2) := by
  rw [deriv2_HC]
  funext t
  have hT := hasDerivAt_tanh_mul (hC α) t
  have := ((hT.mul ((hT.pow 2).const_sub 1)).const_mul (-2 * hC α ^ 3))
  have h2 : HasDerivAt (fun t => -2 * hC α ^ 3 * Real.tanh (hC α * t) * (1 - Real.tanh (hC α * t) ^ 2))
      (-2 * hC α ^ 4 * (1 - Real.tanh (hC α * t) ^ 2) * (1 - 3 * Real.tanh (hC α * t) ^ 2)) t := by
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

theorem Feff_cosh {α : ℝ} (hα : 0 < α) (t : ℝ) :
    Feff α (2 * α) (HC α) t = -3 * Real.tanh (hC α * t) ^ 2 := by
  have hh := hC_sq hα
  unfold Feff
  rw [deriv_HC]
  simp only [HC]
  linear_combination (-2 - 6 * Real.tanh (hC α * t) ^ 2) * hh

theorem tanh_ne_zero {x : ℝ} (hx : x ≠ 0) : Real.tanh x ≠ 0 := by
  rw [Real.tanh_eq_sinh_div_cosh]
  exact div_ne_zero (fun h => hx (Real.sinh_eq_zero.1 h)) (Real.cosh_pos _).ne'

theorem hC_pos {α : ℝ} (hα : 0 < α) : 0 < hC α := by
  unfold hC; positivity

theorem clause1 (α : ℝ) (hα : 0 < α) (t : ℝ) :
    HasDerivAt (aC α) (HC α t * aC α t) t ∧ 0 < aC α t ∧
      Feff α (2 * α) (HC α) t = -3 * Real.tanh (hC α * t) ^ 2 ∧
      Geff α (2 * α) (HC α) t = Real.tanh (hC α * t) ^ 2 - 2 ∧
      Ncl α (2 * α) (HC α) t = 1 / (α * Real.cosh (hC α * t) ^ 4) := by
  have hh := hC_sq hα
  have hc : Real.cosh (hC α * t) ≠ 0 := (Real.cosh_pos _).ne'
  refine ⟨?_, Real.cosh_pos _, Feff_cosh hα t, ?_, ?_⟩
  · have h1 : HasDerivAt (fun s => hC α * s) (hC α) t := by
      simpa using (hasDerivAt_id t).const_mul (hC α)
    have hcs : HasDerivAt (fun s => Real.cosh (hC α * s)) (Real.sinh (hC α * t) * hC α) t :=
      (Real.hasDerivAt_cosh _).comp t h1
    have e : HC α t * aC α t = Real.sinh (hC α * t) * hC α := by
      simp only [HC, aC]
      rw [Real.tanh_eq_sinh_div_cosh]
      field_simp
    rw [e]
    exact hcs
  · unfold Geff
    rw [deriv_HC]
    simp only [HC]
    linear_combination (-6 + 2 * Real.tanh (hC α * t) ^ 2) * hh
  · unfold Ncl
    rw [deriv3_HC, deriv2_HC, deriv_HC]
    simp only [HC]
    have hT := one_sub_tanh_sq (hC α * t)
    have e1 : (1 : ℝ) / (α * Real.cosh (hC α * t) ^ 4)
        = 2 * hC α ^ 2 * (1 - Real.tanh (hC α * t) ^ 2) ^ 2 := by
      rw [hT]
      have h2 : hC α ^ 2 = 1 / (2 * α) := by
        field_simp; linarith
      rw [h2]
      field_simp
    rw [e1]
    linear_combination (hC α ^ 2 * (1 - Real.tanh (hC α * t) ^ 2) * (8 - 4 * Real.tanh (hC α * t) ^ 2)) * hh

theorem aF_ne {α : ℝ} (hα : 0 < α) {t : ℝ} (ht : t ≠ 0) :
    aC α t ^ 3 * Feff α (2 * α) (HC α) t ≠ 0 := by
  rw [Feff_cosh hα]
  have h1 : hC α * t ≠ 0 := mul_ne_zero (hC_pos hα).ne' ht
  have h2 := tanh_ne_zero h1
  have h3 : 0 < aC α t := Real.cosh_pos _
  have : aC α t ^ 3 * (-3 * Real.tanh (hC α * t) ^ 2) = -(3 * (aC α t ^ 3 * Real.tanh (hC α * t) ^ 2)) := by ring
  rw [this]
  exact neg_ne_zero.2 (by positivity)

theorem clause2 (α : ℝ) (hα : 0 < α) (g : ℝ → ℝ)
    (hS : ShearEq α (2 * α) (aC α) (HC α) g (Iio 0))
    (hne : ∃ t1 : ℝ, t1 < 0 ∧ deriv g t1 ≠ 0) :
    Tendsto (fun t => |deriv g t|) (𝓝[<] 0) atTop := by
  obtain ⟨t1, ht1, hg1⟩ := hne
  set φ : ℝ → ℝ := fun s => aC α s ^ 3 * Feff α (2 * α) (HC α) s * deriv g s with hφ
  have hconst : ∀ t, t < 0 → φ t = φ t1 := by
    intro t ht
    exact isOpen_Iio.is_const_of_deriv_eq_zero (convex_Iio (0:ℝ)).isPreconnected
      (fun x hx => (hS x hx).differentiableAt.differentiableWithinAt)
      (fun x hx => (hS x hx).deriv) ht ht1
  have hc : φ t1 ≠ 0 := mul_ne_zero (aF_ne hα ht1.ne) hg1
  set D : ℝ → ℝ := fun t => 3 * (Real.cosh (hC α * t) ^ 3 * Real.tanh (hC α * t) ^ 2) with hD
  have hDcont : Continuous D := by
    have e : D = fun t => 3 * (Real.cosh (hC α * t) ^ 3 * (Real.sinh (hC α * t) / Real.cosh (hC α * t)) ^ 2) := by
      funext t; simp only [hD, Real.tanh_eq_sinh_div_cosh]
    rw [e]
    have hcc : Continuous fun t : ℝ => Real.cosh (hC α * t) := Real.continuous_cosh.comp (continuous_const.mul continuous_id)
    have hsc : Continuous fun t : ℝ => Real.sinh (hC α * t) := Real.continuous_sinh.comp (continuous_const.mul continuous_id)
    exact continuous_const.mul ((hcc.pow 3).mul ((hsc.div hcc (fun t => (Real.cosh_pos _).ne')).pow 2))
  have hD0 : D 0 = 0 := by simp [hD]
  have hDpos : ∀ t, t ≠ 0 → 0 < D t := by
    intro t ht
    have h1 : hC α * t ≠ 0 := mul_ne_zero (hC_pos hα).ne' ht
    have h2 := tanh_ne_zero h1
    have h3 : 0 < Real.cosh (hC α * t) := Real.cosh_pos _
    simp only [hD]; positivity
  have hDt : Tendsto D (𝓝[<] 0) (𝓝[>] 0) := by
    rw [tendsto_nhdsWithin_iff]
    refine ⟨?_, ?_⟩
    · have := hDcont.tendsto 0
      rw [hD0] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with t ht
      exact hDpos t (ne_of_lt ht)
  have hinv : Tendsto (fun t => |φ t1| * (D t)⁻¹) (𝓝[<] 0) atTop :=
    (tendsto_inv_nhdsGT_zero.comp hDt).const_mul_atTop (abs_pos.2 hc)
  refine hinv.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with t ht
  have ht' : t < 0 := ht
  have h1 := hconst t ht'
  have hDt' := hDpos t ht'.ne
  have hF := Feff_cosh hα t
  have e : φ t = -(D t) * deriv g t := by
    simp only [hφ, hD, hF, aC]; ring
  have e2 : deriv g t = -(φ t1) / D t := by
    field_simp
    rw [← h1, e]; ring
  rw [e2, abs_div, abs_neg, abs_of_pos hDt', div_eq_mul_inv]

theorem clause2' (α : ℝ) (hα : 0 < α) (g : ℝ → ℝ)
    (hS : ShearEq α (2 * α) (aC α) (HC α) g univ) (t : ℝ) (ht : t ≠ 0) : deriv g t = 0 := by
  set φ : ℝ → ℝ := fun s => aC α s ^ 3 * Feff α (2 * α) (HC α) s * deriv g s with hφ
  have hconst : φ t = φ 0 :=
    is_const_of_deriv_eq_zero (fun x => (hS x (mem_univ x)).differentiableAt)
      (fun x => (hS x (mem_univ x)).deriv) t 0
  have h0 : φ 0 = 0 := by
    simp only [hφ, Feff_cosh hα]; simp
  rw [h0] at hconst
  rcases mul_eq_zero.1 hconst with h | h
  · exact absurd h (aF_ne hα ht)
  · exact h

theorem clause4 (α β : ℝ) (H : ℝ → ℝ) (hα : α < 0) (hH : ContDiff ℝ 3 H)
    (hN : ∀ t, 0 ≤ Ncl α β H t)
    (h0p : Tendsto H atTop (𝓝 0)) (h0m : Tendsto H atBot (𝓝 0))
    (h1p : Tendsto (deriv H) atTop (𝓝 0)) (h1m : Tendsto (deriv H) atBot (𝓝 0))
    (h2p : Tendsto (deriv (deriv H)) atTop (𝓝 0)) (h2m : Tendsto (deriv (deriv H)) atBot (𝓝 0)) :
    ∀ t, H t = 0 := by
  have hd1 : ContDiff ℝ 2 (deriv H) := hH.iterate_deriv' 2 1
  have hd2 : ContDiff ℝ 1 (deriv (deriv H)) := hd1.iterate_deriv' 1 1
  have dH : ∀ t, HasDerivAt H (deriv H t) t := fun t =>
    (hH.differentiable (by norm_num) t).hasDerivAt
  have dH1 : ∀ t, HasDerivAt (deriv H) (deriv (deriv H) t) t := fun t =>
    (hd1.differentiable (by norm_num) t).hasDerivAt
  have dH2 : ∀ t, HasDerivAt (deriv (deriv H)) (deriv (deriv (deriv H)) t) t := fun t =>
    (hd2.differentiable (by norm_num) t).hasDerivAt
  set Ψ : ℝ → ℝ := fun t => -2 * H t + 4 / 3 * β * H t ^ 3 + 2 * α * deriv (deriv H) t
    + 6 * α * (H t * deriv H t) with hΨ
  have dΨ : ∀ t, HasDerivAt Ψ (Ncl α β H t - 6 * α * deriv H t ^ 2) t := by
    intro t
    have := ((((dH t).const_mul (-2)).add (((dH t).pow 3).const_mul (4 / 3 * β))).add
      ((dH2 t).const_mul (2 * α))).add (((dH t).mul (dH1 t)).const_mul (6 * α))
    convert this using 1
    unfold Ncl; ring
  have hmono : Monotone Ψ := by
    refine monotone_of_deriv_nonneg (fun t => (dΨ t).differentiableAt) (fun t => ?_)
    rw [(dΨ t).deriv]
    have := hN t
    nlinarith [sq_nonneg (deriv H t)]
  have hΨp : Tendsto Ψ atTop (𝓝 0) := by
    have := (((h0p.const_mul (-2)).add ((h0p.pow 3).const_mul (4 / 3 * β))).add
      (h2p.const_mul (2 * α))).add ((h0p.mul h1p).const_mul (6 * α))
    simpa [hΨ] using this
  have hΨm : Tendsto Ψ atBot (𝓝 0) := by
    have := (((h0m.const_mul (-2)).add ((h0m.pow 3).const_mul (4 / 3 * β))).add
      (h2m.const_mul (2 * α))).add ((h0m.mul h1m).const_mul (6 * α))
    simpa [hΨ] using this
  have hΨ0 : ∀ t, Ψ t = 0 := fun t =>
    le_antisymm (hmono.ge_of_tendsto hΨp t) (hmono.le_of_tendsto hΨm t)
  have hu : ∀ t, deriv H t = 0 := by
    intro t
    have e : Ψ = fun _ => 0 := funext hΨ0
    have h1 : HasDerivAt Ψ 0 t := by rw [e]; exact hasDerivAt_const t 0
    have h2 := (dΨ t).unique h1
    have := hN t
    have hsq : deriv H t ^ 2 = 0 := by nlinarith [sq_nonneg (deriv H t)]
    exact pow_eq_zero_iff (by norm_num) |>.1 hsq
  intro t
  have hconst : ∀ s, H s = H t := fun s =>
    is_const_of_deriv_eq_zero (fun x => (dH x).differentiableAt) hu s t
  have : Tendsto H atTop (𝓝 (H t)) := by
    have e : H = fun _ => H t := funext hconst
    rw [e]; exact tendsto_const_nhds
  exact tendsto_nhds_unique this h0p

theorem maxp {u u' u'' p c : ℝ → ℝ} (hu : ∀ t, HasDerivAt u (u' t) t)
    (hu' : ∀ t, HasDerivAt u' (u'' t) t) (hc : ∀ t, 0 < c t)
    (hineq : ∀ t, c t * u t ≤ u'' t + p t * u' t) {t1 : ℝ} (h0 : 0 < u t1) (h1 : 0 ≤ u' t1) :
    ∀ t, t1 ≤ t → u t1 ≤ u t := by
  intro t2 ht2
  by_contra hlt
  push_neg at hlt
  have hcont : Continuous u := continuous_iff_continuousAt.2 fun t => (hu t).continuousAt
  have hcont' : Continuous u' := continuous_iff_continuousAt.2 fun t => (hu' t).continuousAt
  obtain ⟨m, hm, hmax⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.2 ht2) hcont.continuousOn
  have hmax' : ∀ x ∈ Icc t1 t2, u x ≤ u m := fun x hx => hmax hx
  have hum : u t1 ≤ u m := hmax' t1 (left_mem_Icc.2 ht2)
  have hm2 : m < t2 := lt_of_le_of_ne hm.2 (fun h => by rw [h] at hum; linarith)
  have hum0 : 0 < u m := lt_of_lt_of_le h0 hum
  have hu'm : 0 ≤ u' m := by
    rcases eq_or_lt_of_le hm.1 with h | h
    · rw [← h]; exact h1
    · have hloc : IsLocalMax u m := by
        have : Icc t1 t2 ∈ 𝓝 m := Icc_mem_nhds h hm2
        filter_upwards [this] with x hx using hmax' x hx
      exact (hloc.hasDerivAt_eq_zero (hu m)).ge
  have hev : ∀ᶠ x in 𝓝[>] m, 0 < u' x := by
    rcases eq_or_lt_of_le hu'm with h | h
    · have hpos : 0 < u'' m := by
        have h3 := hineq m
        rw [← h] at h3
        have h4 := mul_pos (hc m) hum0
        linarith
      have hs := hasDerivAt_iff_tendsto_slope.1 (hu' m)
      have hs' : ∀ᶠ x in 𝓝[≠] m, 0 < slope u' m x := hs.eventually (lt_mem_nhds hpos)
      have hs'' : ∀ᶠ x in 𝓝[>] m, 0 < slope u' m x :=
        hs'.filter_mono (nhdsWithin_mono _ (fun x hx => ne_of_gt hx))
      filter_upwards [hs'', self_mem_nhdsWithin] with x hx hxm
      rw [slope_def_field, ← h, sub_zero] at hx
      have hxm' : 0 < x - m := sub_pos.2 hxm
      exact (div_pos_iff_of_pos_right hxm').1 hx
    · exact (hcont'.continuousAt.eventually (lt_mem_nhds h)).filter_mono nhdsWithin_le_nhds
  obtain ⟨b, hb, hsub⟩ := mem_nhdsGT_iff_exists_Ioo_subset.1 hev
  have hmx : m < min b t2 := lt_min hb hm2
  have hxI : min b t2 ∈ Icc t1 t2 := ⟨le_trans hm.1 hmx.le, min_le_right _ _⟩
  obtain ⟨ξ, hξ, hξe⟩ := exists_hasDerivAt_eq_slope u u' hmx hcont.continuousOn (fun y _ => hu y)
  have hξpos : 0 < u' ξ := hsub ⟨hξ.1, lt_of_lt_of_le hξ.2 (min_le_left _ _)⟩
  rw [hξe] at hξpos
  have h5 := (div_pos_iff_of_pos_right (sub_pos.2 hmx)).1 hξpos
  linarith [hmax' _ hxI]

theorem clause3 (α β : ℝ) (a H : ℝ → ℝ) (hα : 0 < α) (hβ : 0 < β) (hH : ContDiff ℝ 3 H)
    (ha : ∀ t, 0 < a t) (hda : ∀ t, HasDerivAt a (H t * a t) t)
    (hN : ∀ t, 0 ≤ Ncl α β H t) (hG : ∀ t, 0 < Geff α β H t) (hc : NullComplete a) :
    ∀ t, H t = 0 := by
  have hd1 : ContDiff ℝ 2 (deriv H) := hH.iterate_deriv' 2 1
  have hd2 : ContDiff ℝ 1 (deriv (deriv H)) := hd1.iterate_deriv' 1 1
  have hHd : Differentiable ℝ H := hH.differentiable (by norm_num)
  have dH : ∀ t, HasDerivAt H (deriv H t) t := fun t => (hHd t).hasDerivAt
  have dH1 : ∀ t, HasDerivAt (deriv H) (deriv (deriv H) t) t := fun t =>
    (hd1.differentiable (by norm_num) t).hasDerivAt
  have dH2 : ∀ t, HasDerivAt (deriv (deriv H)) (deriv (deriv (deriv H)) t) t := fun t =>
    (hd2.differentiable (by norm_num) t).hasDerivAt
  have hineq : ∀ t, Geff α β H t / α * deriv H t ≤
      deriv (deriv (deriv H)) t + 3 * H t * deriv (deriv H) t := by
    intro t
    have h1 := hN t
    unfold Ncl at h1
    unfold Geff
    rw [div_mul_eq_mul_div, div_le_iff₀ hα]
    linarith
  have hcpos : ∀ t, 0 < Geff α β H t / α := fun t => div_pos (hG t) hα
  set K : ℝ := 1 / β + 1 with hKdef
  have hKpos : 0 < K := by positivity
  have hK2 : 1 ≤ β * K ^ 2 := by
    have e : β * K ^ 2 = 1 / β + 2 + β := by
      rw [hKdef]; field_simp; ring
    rw [e]
    have : 0 < 1 / β := by positivity
    linarith
  have hbound : ∀ t, 0 ≤ deriv H t → H t ^ 2 < K ^ 2 := by
    intro t hut
    have h1 := hG t
    unfold Geff at h1
    have h2 := mul_nonneg hα.le hut
    by_contra hcon
    push_neg at hcon
    have h3 : β * K ^ 2 ≤ β * H t ^ 2 := mul_le_mul_of_nonneg_left hcon hβ.le
    linarith
  have hu_le : ∀ t, deriv H t ≤ 0 := by
    intro t1
    by_contra hpos
    push_neg at hpos
    rcases le_or_gt 0 (deriv (deriv H) t1) with h1 | h1
    · have hge := maxp dH1 dH2 hcpos hineq hpos h1
      have hgrow : ∀ t, t1 ≤ t → deriv H t1 * (t - t1) ≤ H t - H t1 := by
        intro t ht
        exact (convex_Ici t1).mul_sub_le_image_sub_of_le_deriv hH.continuous.continuousOn
          hHd.differentiableOn (fun x hx => by rw [interior_Ici] at hx; exact hge x hx.le)
          t1 (Set.mem_Ici.2 le_rfl) t ht ht
      have ht : t1 ≤ t1 + |K - H t1| / deriv H t1 :=
        le_add_of_nonneg_right (div_nonneg (abs_nonneg _) hpos.le)
      have h3 := hgrow _ ht
      have h4 : deriv H t1 * (t1 + |K - H t1| / deriv H t1 - t1) = |K - H t1| := by
        field_simp; ring
      have h5 : K ≤ H (t1 + |K - H t1| / deriv H t1) := by
        have := le_abs_self (K - H t1); linarith
      have h6 := hbound _ (le_trans hpos.le (hge _ ht))
      nlinarith
    · have hge := maxp (u := fun s => deriv H (-s)) (u' := fun s => -deriv (deriv H) (-s))
        (u'' := fun s => deriv (deriv (deriv H)) (-s)) (p := fun s => -(3 * H (-s)))
        (c := fun s => Geff α β H (-s) / α)
        (fun s => ((dH1 (-s)).comp s (hasDerivAt_neg' s)).congr_deriv (by ring))
        (fun s => (((dH2 (-s)).comp s (hasDerivAt_neg' s)).neg).congr_deriv (by ring))
        (fun s => hcpos (-s))
        (fun s => by
          have := hineq (-s)
          have e : -(3 * H (-s)) * -deriv (deriv H) (-s) = 3 * H (-s) * deriv (deriv H) (-s) := by ring
          simp only [e]; exact this)
        (t1 := -t1) (by simpa using hpos) (by simp only [neg_neg]; linarith)
      have hge' : ∀ t, t ≤ t1 → deriv H t1 ≤ deriv H t := by
        intro t ht
        have := hge (-t) (neg_le_neg ht)
        simpa using this
      have hgrow : ∀ t, t ≤ t1 → deriv H t1 * (t1 - t) ≤ H t1 - H t := by
        intro t ht
        exact (convex_Iic t1).mul_sub_le_image_sub_of_le_deriv hH.continuous.continuousOn
          hHd.differentiableOn (fun x hx => by rw [interior_Iic] at hx; exact hge' x hx.le)
          t ht t1 (Set.mem_Iic.2 le_rfl) ht
      have ht : t1 - |K + H t1| / deriv H t1 ≤ t1 :=
        sub_le_self _ (div_nonneg (abs_nonneg _) hpos.le)
      have h3 := hgrow _ ht
      have h4 : deriv H t1 * (t1 - (t1 - |K + H t1| / deriv H t1)) = |K + H t1| := by
        field_simp; ring
      have h5 : H (t1 - |K + H t1| / deriv H t1) ≤ -K := by
        have := le_abs_self (K + H t1); linarith
      have h6 := hbound _ (le_trans hpos.le (hge' _ ht))
      nlinarith
  have hanti : Antitone H := antitone_of_deriv_nonpos hHd hu_le
  have hacont : Continuous a := continuous_iff_continuousAt.2 fun t => (hda t).continuousAt
  have hder : ∀ (η x : ℝ), HasDerivAt (fun x => a x * Real.exp (η * x))
      ((H x + η) * a x * Real.exp (η * x)) x := by
    intro η x
    have h1 : HasDerivAt (fun x => Real.exp (η * x)) (Real.exp (η * x) * η) x := by
      have h0 : HasDerivAt (fun x => η * x) η x := by simpa using (hasDerivAt_id x).const_mul η
      exact (Real.hasDerivAt_exp (η * x)).comp x h0
    have := (hda x).mul h1
    convert this using 1; ring
  intro t0
  by_contra hne
  rcases lt_or_gt_of_ne hne with hneg | hpos
  · apply hc.1
    set η : ℝ := -H t0 with hη
    have hηpos : 0 < η := by rw [hη]; linarith
    set s0 : ℝ := max t0 0 with hs0
    have hHs : ∀ t, s0 ≤ t → H t + η ≤ 0 := fun t ht => by
      have := hanti (le_trans (le_max_left t0 0) ht); rw [hη]; linarith
    have hanti2 : AntitoneOn (fun x => a x * Real.exp (η * x)) (Ici s0) := by
      apply antitoneOn_of_deriv_nonpos (convex_Ici s0)
      · exact (continuous_iff_continuousAt.2 fun x => (hder η x).continuousAt).continuousOn
      · exact fun x _ => (hder η x).differentiableAt.differentiableWithinAt
      · intro x hx
        rw [interior_Ici] at hx
        rw [(hder η x).deriv]
        exact mul_nonpos_of_nonpos_of_nonneg
          (mul_nonpos_of_nonpos_of_nonneg (hHs x hx.le) (ha x).le) (Real.exp_pos _).le
    have hint : IntegrableOn a (Ioi s0) := by
      have hI : IntegrableOn (fun t => (a s0 * Real.exp (η * s0)) * Real.exp (-η * t)) (Ioi s0) :=
        (exp_neg_integrableOn_Ioi s0 hηpos).const_mul _
      refine Integrable.mono' hI hacont.aestronglyMeasurable
        (ae_restrict_of_forall_mem measurableSet_Ioi fun t ht => ?_)
      rw [Real.norm_of_nonneg (ha t).le]
      have h1 : a t * Real.exp (η * t) ≤ a s0 * Real.exp (η * s0) :=
        hanti2 (Set.mem_Ici.2 le_rfl) (Set.mem_Ici.2 (le_of_lt ht)) (le_of_lt ht)
      have hexp : Real.exp (η * t) * Real.exp (-η * t) = 1 := by
        rw [← Real.exp_add]; ring_nf; exact Real.exp_zero
      calc a t = a t * Real.exp (η * t) * Real.exp (-η * t) := by rw [mul_assoc, hexp, mul_one]
        _ ≤ a s0 * Real.exp (η * s0) * Real.exp (-η * t) :=
          mul_le_mul_of_nonneg_right h1 (Real.exp_pos _).le
    have hI2 : IntegrableOn a (Icc 0 s0) := hacont.integrableOn_Icc
    refine (hI2.union hint).mono_set (fun x hx => ?_)
    rcases le_or_gt x s0 with h | h
    · exact Or.inl ⟨le_of_lt hx, h⟩
    · exact Or.inr h
  · apply hc.2
    set η : ℝ := H t0 with hη
    set s0 : ℝ := min t0 0 with hs0
    have hHs : ∀ t, t ≤ s0 → 0 ≤ H t + -η := fun t ht => by
      have := hanti (le_trans ht (min_le_left t0 0)); rw [hη]; linarith
    have hmono2 : MonotoneOn (fun x => a x * Real.exp (-η * x)) (Iic s0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Iic s0)
      · exact (continuous_iff_continuousAt.2 fun x => (hder (-η) x).continuousAt).continuousOn
      · exact fun x _ => (hder (-η) x).differentiableAt.differentiableWithinAt
      · intro x hx
        rw [interior_Iic] at hx
        rw [(hder (-η) x).deriv]
        exact mul_nonneg (mul_nonneg (hHs x hx.le) (ha x).le) (Real.exp_pos _).le
    have hint : IntegrableOn a (Iic s0) := by
      have hI : IntegrableOn (fun t => (a s0 * Real.exp (-η * s0)) * Real.exp (η * t)) (Iic s0) :=
        (integrableOn_exp_mul_Iic hpos s0).const_mul _
      refine Integrable.mono' hI hacont.aestronglyMeasurable
        (ae_restrict_of_forall_mem measurableSet_Iic fun t ht => ?_)
      rw [Real.norm_of_nonneg (ha t).le]
      have h1 : a t * Real.exp (-η * t) ≤ a s0 * Real.exp (-η * s0) :=
        hmono2 ht (Set.mem_Iic.2 le_rfl) ht
      have hexp : Real.exp (-η * t) * Real.exp (η * t) = 1 := by
        rw [← Real.exp_add]; ring_nf; exact Real.exp_zero
      calc a t = a t * Real.exp (-η * t) * Real.exp (η * t) := by rw [mul_assoc, hexp, mul_one]
        _ ≤ a s0 * Real.exp (-η * s0) * Real.exp (η * t) :=
          mul_le_mul_of_nonneg_right h1 (Real.exp_pos _).le
    have hI2 : IntegrableOn a (Icc s0 0) := hacont.integrableOn_Icc
    refine (hint.union hI2).mono_set (fun x hx => ?_)
    rcases le_or_gt x s0 with h | h
    · exact Or.inl h
    · exact Or.inr ⟨le_of_lt h, le_of_lt hx⟩

theorem anom_stability :
    -- (1) the cosh background: Hubble function, Feff, Geff, Ncl
    (∀ α : ℝ, 0 < α → ∀ t : ℝ,
      HasDerivAt (aC α) (HC α t * aC α t) t ∧ 0 < aC α t ∧
      Feff α (2 * α) (HC α) t = -3 * Real.tanh (hC α * t) ^ 2 ∧
      Geff α (2 * α) (HC α) t = Real.tanh (hC α * t) ^ 2 - 2 ∧
      Ncl α (2 * α) (HC α) t = 1 / (α * Real.cosh (hC α * t) ^ 4)) ∧
    -- (2) shear instability of the cosh background: blow-up at the bounce
    (∀ α : ℝ, 0 < α → ∀ g : ℝ → ℝ, ShearEq α (2 * α) (aC α) (HC α) g (Iio 0) →
      (∃ t1 : ℝ, t1 < 0 ∧ deriv g t1 ≠ 0) →
      Tendsto (fun t => |deriv g t|) (𝓝[<] 0) atTop) ∧
    -- (2') a solution regular through the bounce has no shear
    (∀ α : ℝ, 0 < α → ∀ g : ℝ → ℝ, ShearEq α (2 * α) (aC α) (HC α) g univ →
      ∀ t : ℝ, t ≠ 0 → deriv g t = 0) ∧
    -- (3) α > 0: NEC source, 2βH² + 6αḢ < 1 everywhere, null complete ⇒ Minkowski
    (∀ (α β : ℝ) (a H : ℝ → ℝ), 0 < α → 0 < β → ContDiff ℝ 3 H →
      (∀ t, 0 < a t) → (∀ t, HasDerivAt a (H t * a t) t) →
      (∀ t, 0 ≤ Ncl α β H t) → (∀ t, 0 < Geff α β H t) → NullComplete a →
      ∀ t, H t = 0) ∧
    -- (4) α < 0: NEC source, asymptotically flat at both ends ⇒ Minkowski
    (∀ (α β : ℝ) (H : ℝ → ℝ), α < 0 → ContDiff ℝ 3 H →
      (∀ t, 0 ≤ Ncl α β H t) →
      Tendsto H atTop (𝓝 0) → Tendsto H atBot (𝓝 0) →
      Tendsto (deriv H) atTop (𝓝 0) → Tendsto (deriv H) atBot (𝓝 0) →
      Tendsto (deriv (deriv H)) atTop (𝓝 0) → Tendsto (deriv (deriv H)) atBot (𝓝 0) →
      ∀ t, H t = 0) := by
  exact ⟨clause1, clause2, clause2', clause3, clause4⟩

end AnomStability
