import Mathlib

noncomputable section
open Set MeasureTheory
namespace IndependentTrace

/-- Necessary radial data; P,B,N are allowed to be independent in this relaxation. -/
structure Profile (b : ℝ) where
  A : ℝ → ℝ
  S : ℝ → ℝ
  d : ℝ → ℝ
  P : ℝ → ℝ
  B : ℝ → ℝ
  D : ℝ → ℝ
  N : ℝ → ℝ
  cA : Continuous A
  cS : Continuous S
  cd : Continuous d
  cP : Continuous P
  cB : Continuous B
  cD : Continuous D
  cN : Continuous N
  density : ∀ r ∈ Icc 0 b, 0 ≤ A r
  redshift : ∀ r ∈ Icc 0 b, 0 < P r
  radial : ∀ r ∈ Icc 0 b, 0 < B r ∧ B r ≤ 1
  lapse : ∀ r ∈ Icc 0 b, 0 < N r
  edge : A b = 0
  norm : N b ≤ 1
  origin : D 0 = 0
  scalar : ∀ r ∈ Ioo 0 b, HasDerivAt D (r^2 * P r * (A r - S r / 2)) r
  gradient : ∀ r ∈ Ioo 0 b, HasDerivAt N (D r / (r^2 * B r)) r

variable {b : ℝ}

def L (g : Profile b) (c r : ℝ) : ℝ :=
  (1 - 4 * c * g.A r / 3) * g.S r + (4 * c / 3) * (2 * (g.A r)^2 + (g.d r)^2)

/-- H = -h > 0. T = 2m/r³, J = Pr²F S', Z² = Weyl square. -/
structure Flux (g : Profile b) (c H : ℝ) where
  T : ℝ → ℝ
  J : ℝ → ℝ
  X : ℝ → ℝ
  Z : ℝ → ℝ
  cT : Continuous T
  cJ : Continuous J
  cX : Continuous X
  center : T 0 = g.A 0 / 3
  exterior : 4 * c * T b < 1
  regular : J 0 = 0
  terminal : J b = 0
  vacuum : g.S b = 0
  mass : ∀ r ∈ Ioo 0 b, HasDerivAt (fun s => s^3 * T s) (r^2 * g.A r) r
  shear : ∀ r ∈ Ioo 0 b, g.d r = g.S r / 2 - g.A r / 2 +
    (3 * g.D r / (r^3 * g.P r) - 3 * T r / 2)
  curvature : ∀ r ∈ Ioo 0 b, HasDerivAt g.S (J r / (r^2 * g.P r * (g.B r)^2)) r
  trace : ∀ r ∈ Ioo 0 b, HasDerivAt J (r^2 * g.P r * L g c r / H) r
  balance : ∀ r ∈ Icc 0 b, X r = (1 - 4 * c * T r) * g.D r + H * J r / 2
  virial : ∀ r ∈ Ioo 0 b, HasDerivAt X (r^2 * g.P r * (g.A r + c * (Z r)^2 / 2)) r

def Exact (g : Profile b) (c H : ℝ) : Prop :=
  (H = 0 ∧ ∀ r ∈ Icc 0 b, L g c r = 0) ∨ (0 < H ∧ Nonempty (Flux g c H))

/-- z is the projected spatial coordinate, t the normalized time. -/
def Projected (g : Profile b) (r z t : ℝ → ℝ) : Prop :=
  AbsolutelyContinuousOnInterval z 0 1 ∧ AbsolutelyContinuousOnInterval t 0 1 ∧
  z 1 - z 0 = 2 * b ∧
  ∀ᵐ s ∂volume.restrict (Icc (0 : ℝ) 1),
    r s ∈ Icc 0 b ∧ 0 ≤ deriv t s ∧ deriv z s ≤ g.N (r s) * deriv t s

open Filter Topology
variable {g : Profile b} {c H : ℝ}

private lemma increasing {a : ℝ} {f : ℝ → ℝ} (hf : Continuous f)
    (hd : ∀ x ∈ Ioo a b, ∃ v, HasDerivAt f v x ∧ 0 ≤ v) :
    MonotoneOn f (Icc a b) := by
  apply monotoneOn_of_deriv_nonneg (convex_Icc _ _) hf.continuousOn
  · rw [interior_Icc]
    intro x hx
    obtain ⟨v, hv, _⟩ := hd x hx
    exact hv.differentiableAt.differentiableWithinAt
  · rw [interior_Icc]
    intro x hx
    obtain ⟨v, hv, h⟩ := hd x hx
    rwa [hv.deriv]

private lemma rise {a x : ℝ} {f : ℝ → ℝ} (hf : Continuous f) (h : a < x)
    (hd : ∀ y ∈ Ioo a x, ∃ v, HasDerivAt f v y ∧ 0 < v) : f a < f x := by
  have hm : StrictMonoOn f (Icc a x) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _) hf.continuousOn
    rw [interior_Icc]
    intro y hy
    obtain ⟨v, hv, hp⟩ := hd y hy
    rwa [hv.deriv]
  exact hm (left_mem_Icc.mpr h.le) (right_mem_Icc.mpr h.le) h

private lemma not_max {a x v : ℝ} {f : ℝ → ℝ} (ha : a ≤ x) (hx : x < b)
    (hm : IsMaxOn f (Icc a b) x) (hd : HasDerivAt f v x) (hv : 0 < v) : False := by
  have he := hd.tendsto_slope_zero_right.eventually (lt_mem_nhds hv)
  obtain ⟨t, ht, hp⟩ := ((eventually_mem_set.mpr (Ioo_mem_nhdsGT (sub_pos.mpr hx))).and he).exists
  have hh : f (x+t) ≤ f x := hm (show x+t ∈ Icc a b from
    ⟨by linarith [ht.1], by linarith [ht.2]⟩)
  change 0 < t⁻¹ * (f (x+t) - f x) at hp
  exact hp.not_ge (mul_nonpos_of_nonneg_of_nonpos (inv_nonneg.mpr ht.1.le) (sub_nonpos.mpr hh))

private lemma zeroLaw (hc : 0 ≤ c) (he : ∀ r ∈ Icc 0 b, L g c r = 0)
    (r : ℝ) (hr : r ∈ Icc 0 b) : g.S r ≤ 0 := by
  have hk : 4 * c * g.A r < 3 := by
    by_contra! hh
    obtain ⟨s, hs, hs'⟩ := intermediate_value_Icc' hr.2
      (show Continuous (fun s => 4*c*g.A s) from continuous_const.mul g.cA).continuousOn
      (show (3:ℝ) ∈ Icc (4*c*g.A b) (4*c*g.A r) from ⟨by rw [g.edge]; norm_num, hh⟩)
    change 4*c*g.A s = 3 at hs'
    have ce : 0 < c := hc.lt_of_ne (by rintro h; rw [← h] at hs'; norm_num at hs')
    have ae : g.A s ≠ 0 := by intro h; rw [h] at hs'; norm_num at hs'
    have hz := he s ⟨hr.1.trans hs.1, hs.2⟩
    unfold L at hz
    rw [hs', show (1:ℝ)-3/3 = 0 by norm_num, zero_mul, zero_add] at hz
    exact (show 0 < 4*c/3*(2*(g.A s)^2+(g.d s)^2) by positivity).ne hz.symm
  by_contra! hs
  have ho : 0 < 1-4*c*g.A r/3 := by linarith
  exact (show 0 < L g c r by unfold L; positivity).ne (he r hr).symm

private lemma outerL {x A y : ℝ} (hc : 0 ≤ c) (ha : 0 ≤ A) (hx : 0 < x)
    (hy : -3 ≤ 8*c*y) :
    0 < (1-4*c*A/3)*(2*x) + 4*c/3*(2*A^2+(x-A/2+y)^2) := by
  rcases le_or_gt x A with h | h
  · have ht : 0 ≤ (4*c/3)*(2*A*(A-x)+(x-A/2+y)^2) := by
      have := sub_nonneg.mpr h
      positivity
    linarith only [ht,hx]
  · have ht : 0 ≤ (4*c/3)*(x-3*A/2+y)^2 := by positivity
    linarith only [ht, mul_le_mul_of_nonneg_right hy ha, h, hx]

private lemma fluxSign (hb : 0 < b) (hc : 0 ≤ c) (F : Flux g c H) :
    ∀ r ∈ Icc 0 b, 0 ≤ F.X r ∧ (4*c*F.T r = 1 → 0 < r → 0 < F.X r) := by
  have h0 : (0:ℝ) ∈ Icc 0 b := left_mem_Icc.mpr hb.le
  have x0 : F.X 0 = 0 := by rw [F.balance 0 h0, g.origin, F.regular]; ring
  have mx : MonotoneOn F.X (Icc 0 b) := by
    apply increasing F.cX
    intro r hr
    have hp := g.redshift r (Ioo_subset_Icc_self hr)
    have ha := g.density r (Ioo_subset_Icc_self hr)
    exact ⟨_, F.virial r hr, by positivity⟩
  intro r hr
  refine ⟨x0 ▸ mx h0 hr hr.1, ?_⟩
  intro he hpos
  obtain ⟨s,hs,hm⟩ := isCompact_Icc.exists_isMinOn ⟨0,h0⟩ g.cP.continuousOn
  have hp := g.redshift s hs
  have hT : 0 < F.T r := by
    by_contra! hn
    linarith [mul_nonpos_of_nonneg_of_nonpos hc hn]
  have mm : MonotoneOn (fun y => F.X y - g.P s * (y^3 * F.T y)) (Icc 0 b) := by
    apply increasing (F.cX.sub (continuous_const.mul ((continuous_id.pow 3).mul F.cT)))
    intro y hy
    have hy' := Ioo_subset_Icc_self hy
    have hyP := g.redshift y hy'
    have ha := g.density y hy'
    refine ⟨_, (F.virial y hy).sub ((F.mass y hy).const_mul (g.P s)), ?_⟩
    have hd : 0 ≤ g.P y - g.P s := sub_nonneg.mpr (hm hy')
    ring_nf
    linarith only [show 0 ≤ y^2 * (g.P y-g.P s) * g.A y by positivity,
      show 0 ≤ y^2 * g.P y * c * (F.Z y)^2 by positivity]
  have hl := mm h0 hr hr.1
  simp only [x0, zero_pow (by decide : 3 ≠ 0), zero_mul, mul_zero, sub_zero] at hl
  exact lt_of_lt_of_le (show 0 < g.P s * (r^3 * F.T r) by positivity) (sub_nonneg.mp hl)

private lemma lastThreshold (hb : 0 < b) (F : Flux g c H) :
    ∃ t ∈ Ico 0 b, (t = 0 ∨ 4*c*F.T t = 1) ∧ 4*c*F.T t ≤ 1 ∧
      ∀ r ∈ Ioo t b, 4*c*F.T r < 1 := by
  have hC : Continuous (fun r => 4*c*F.T r) := continuous_const.mul F.cT
  let E := Icc 0 b ∩ ({0} ∪ {r | 4*c*F.T r = 1})
  have hE : IsCompact E := isCompact_Icc.inter_right
    (isClosed_singleton.union (isClosed_eq hC continuous_const))
  obtain ⟨t,ht,hm⟩ := hE.exists_isMaxOn
    ⟨0, left_mem_Icc.mpr hb.le, Or.inl rfl⟩ continuous_id.continuousOn
  have ht' : t = 0 ∨ 4*c*F.T t = 1 := ht.2
  have htB : t < b := ht.1.2.lt_of_ne (by
    intro h; rw [h] at ht'; exact ht'.elim hb.ne' F.exterior.ne)
  have he : ∀ r ∈ Icc t b, 1 ≤ 4*c*F.T r → r = t ∧ 4*c*F.T r = 1 := by
    intro r hr h
    obtain ⟨s, hs, hs'⟩ := intermediate_value_Icc' hr.2 hC.continuousOn
      (show (1:ℝ) ∈ Icc (4*c*F.T b) (4*c*F.T r) from ⟨F.exterior.le,h⟩)
    have hh : s ≤ t := hm (show s ∈ E from
      ⟨⟨ht.1.1.trans (hr.1.trans hs.1), hs.2⟩, Or.inr hs'⟩)
    have hrs := hs.1.antisymm (hh.trans hr.1)
    exact ⟨(hs.1.trans hh).antisymm hr.1, hrs.symm ▸ hs'⟩
  refine ⟨t,⟨ht.1.1,htB⟩,ht',?_,?_⟩
  · by_contra! h
    exact h.ne (he t (left_mem_Icc.mpr htB.le) h.le).2.symm
  · intro r hr
    exact lt_of_not_ge fun h => hr.1.ne' (he r (Ioo_subset_Icc_self hr) h).1

private lemma jump (hb : 0 < b) (hc : 0 ≤ c) (hH : 0 < H) (F : Flux g c H)
    {t : ℝ} (ht : t ∈ Ico 0 b) (he : t = 0 ∨ 4*c*F.T t = 1)
    (hp : 0 < t) : 0 < F.J t := by
  have eq := he.resolve_left hp.ne'
  have htc : t ∈ Icc 0 b := ⟨ht.1,ht.2.le⟩
  have hx := (fluxSign hb hc F t htc).2 eq hp
  rw [F.balance t htc, eq, sub_self, zero_mul, zero_add] at hx
  exact (mul_pos_iff_of_pos_left hH).mp (by linarith)

private lemma positiveL_rise (hH : 0 < H) (F : Flux g c H)
    {a x : ℝ} (ha : a ≤ x) (hx : x ∈ Ico 0 b)
    (hm : IsMaxOn g.S (Icc a b) x) (hj : F.J x = 0) (hl : 0 < L g c x) : False := by
  have hC : Continuous (L g c) := by
    unfold L
    have := g.cA
    have := g.cS
    have := g.cd
    fun_prop
  have hh : {r | 0 < L g c r} ∈ 𝓝[>] x :=
    nhdsWithin_le_nhds (hC.continuousAt.preimage_mem_nhds (Ioi_mem_nhds hl))
  obtain ⟨d, hd, hsub⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp hh
  have hx' : x < min d b := lt_min hd hx.2
  have hinc : g.S x < g.S (min d b) := by
    apply rise g.cS hx'
    intro r hr
    have hro : r ∈ Ioo 0 b := ⟨hx.1.trans_lt hr.1, hr.2.trans_le (min_le_right _ _)⟩
    have hjr : 0 < F.J r := by
      rw [← hj]
      apply rise F.cJ hr.1
      intro s hs
      have hso : s ∈ Ioo 0 b := ⟨hx.1.trans_lt hs.1, hs.2.trans hro.2⟩
      have hsL : 0 < L g c s := hsub ⟨hs.1,hs.2.trans (hr.2.trans_le (min_le_left _ _))⟩
      have hp := g.redshift s (Ioo_subset_Icc_self hso)
      have hs0 := hso.1
      exact ⟨_,F.trace s hso,by positivity⟩
    have hr0 := hro.1
    have hp := g.redshift r (Ioo_subset_Icc_self hro)
    have hB := (g.radial r (Ioo_subset_Icc_self hro)).1
    exact ⟨_,F.curvature r hro,by positivity⟩
  exact hinc.not_ge (hm (show min d b ∈ Icc a b from ⟨ha.trans hx'.le,min_le_right _ _⟩))

private lemma outerSign (hb : 0 < b) (hc : 0 ≤ c) (hH : 0 < H) (F : Flux g c H)
    {t : ℝ} (ht : t ∈ Ico 0 b) (he : t = 0 ∨ 4*c*F.T t = 1)
    (hk : 4*c*F.T t ≤ 1) (ho : ∀ r ∈ Ioo t b, 4*c*F.T r < 1) :
    ∀ r ∈ Icc t b, g.S r ≤ 0 := by
  obtain ⟨x,hx,hm⟩ := isCompact_Icc.exists_isMaxOn
    ⟨t,left_mem_Icc.mpr ht.2.le⟩ g.cS.continuousOn
  intro r hr
  refine (show g.S r ≤ g.S x from hm hr).trans ?_
  by_contra! hS
  have hxb : x < b := hx.2.lt_of_ne (by intro heq; rw [heq,F.vacuum] at hS; exact lt_irrefl _ hS)
  have hxo : x ∈ Ico 0 b := ⟨ht.1.trans hx.1,hxb⟩
  rcases hx.1.eq_or_lt with hx0 | htx
  · subst x
    rcases ht.1.eq_or_lt with h0 | hpos
    · subst t
      apply positiveL_rise hH F le_rfl hxo hm F.regular
      rw [F.center] at hk
      have hK : 0 ≤ 1 - 4*c*g.A 0/3 := by linarith
      unfold L
      rcases hK.eq_or_lt with h | h
      · have hcp : 0 < c := hc.lt_of_ne (by intro hh; rw [← hh] at h; norm_num at h)
        have ha : g.A 0 ≠ 0 := by intro hh; rw [hh] at h; norm_num at h
        positivity
      · positivity
    · have hj := jump hb hc hH F ht he hpos
      have hp := g.redshift t ⟨ht.1,hxb.le⟩
      have hB := (g.radial t ⟨ht.1,hxb.le⟩).1
      exact not_max le_rfl hxb hm (F.curvature t ⟨hpos,hxb⟩) (by positivity)
  · have hi : x ∈ Ioo 0 b := ⟨ht.1.trans_lt htx,hxb⟩
    have hi' := Ioo_subset_Icc_self hi
    have hp := g.redshift x hi'
    have hB := (g.radial x hi').1
    have hx0 := hi.1
    have hj : F.J x = 0 := by
      have heq := (hm.isLocalMax (Icc_mem_nhds htx hxb)).hasDerivAt_eq_zero (F.curvature x hi)
      exact (div_eq_zero_iff.mp heq).resolve_right (by positivity)
    apply positiveL_rise hH F hx.1 hxo hm hj
    have hX := (fluxSign hb hc F x hi').1
    rw [F.balance x hi',hj,mul_zero,zero_div,add_zero] at hX
    have htX := ho x ⟨htx,hxb⟩
    have hD := (mul_nonneg_iff_of_pos_left (sub_pos.mpr htX)).mp hX
    have hy : -3 ≤ 8*c*(3*g.D x/(x^3*g.P x) - 3*F.T x/2) := by
      have hn : 0 ≤ 8*c*(3*g.D x/(x^3*g.P x)) := by positivity
      linarith only [hn,htX]
    have hh := outerL hc (g.density x hi') (show 0 < g.S x / 2 by positivity) hy
    unfold L
    rw [F.shear x hi]
    linarith only [hh]

private lemma weighted {a x K v : ℝ} {f : ℝ → ℝ} (ha : a ≤ x) (hx : x < b)
    (hm : IsMaxOn (fun r => Real.exp (K*r)*f r) (Icc a b) x)
    (hd : HasDerivAt f v x) (hp : 0 < K*f x + v) : False := by
  have hde := (((hasDerivAt_id' x).const_mul K).exp).mul hd
  apply not_max ha hx hm hde
  linarith only [mul_pos (Real.exp_pos (K*x)) hp]

private lemma terminalSign (hc : 0 ≤ c) (hH : 0 < H) (F : Flux g c H)
    {l : ℝ} (hl : l ∈ Ioo 0 b) (hn : ∀ r ∈ Icc l b, g.S r ≤ 0) : g.S l = 0 := by
  let w := fun r => r^2 * g.P r
  let p := fun r => w r * (g.B r)^2
  have cw : Continuous w := (continuous_id.pow 2).mul g.cP
  have cp : Continuous p := cw.mul (g.cB.pow 2)
  have hw : ∀ r ∈ Icc l b, 0 < w r := by
    intro r hr
    exact mul_pos (pow_pos (hl.1.trans_le hr.1) _) (g.redshift r ⟨hl.1.le.trans hr.1,hr.2⟩)
  have hP : ∀ r ∈ Icc l b, 0 < p r := by
    intro r hr
    exact mul_pos (hw r hr) (pow_pos (g.radial r ⟨hl.1.le.trans hr.1,hr.2⟩).1 _)
  have hl' : l ∈ Icc l b := left_mem_Icc.mpr hl.2.le
  obtain ⟨u,hu,hmin⟩ := isCompact_Icc.exists_isMinOn ⟨l,hl'⟩ cp.continuousOn
  obtain ⟨v,hv,hmax⟩ := isCompact_Icc.exists_isMaxOn ⟨l,hl'⟩ cw.continuousOn
  let K := max (1/p u) (w v/H) + 1
  have hK : ∀ r ∈ Icc l b, 1/p r < K ∧ w r/H < K := by
    intro r hr
    have h₁ := one_div_le_one_div_of_le (hP u hu) (show p u ≤ p r from hmin hr)
    have h₂ := div_le_div_of_nonneg_right (show w r ≤ w v from hmax hr) hH.le
    unfold K
    constructor
    · exact lt_add_of_le_of_pos (h₁.trans (le_max_left _ _)) one_pos
    · exact lt_add_of_le_of_pos (h₂.trans (le_max_right _ _)) one_pos
  let e := fun r => Real.exp (K*r)
  have ce : Continuous e := by unfold e; fun_prop
  have pe : ∀ r, 0 < e r := fun _ => Real.exp_pos _
  obtain ⟨x,hx,hU⟩ := isCompact_Icc.exists_isMaxOn ⟨l,hl'⟩
    (show Continuous (fun r => e r * (-g.S r)) from ce.mul g.cS.neg).continuousOn
  obtain ⟨y,hy,hV⟩ := isCompact_Icc.exists_isMaxOn ⟨l,hl'⟩
    (show Continuous (fun r => e r * F.J r) from ce.mul F.cJ).continuousOn
  refine (hn l hl').antisymm ?_
  by_contra! hneg
  have hxU : 0 < e x * (-g.S x) := lt_of_lt_of_le (mul_pos (pe l) (neg_pos.mpr hneg)) (hU hl')
  rcases le_or_gt (e y * F.J y) (e x * (-g.S x)) with h | h
  · have hxb := hx.2.lt_of_ne (by intro hh; rw [hh,F.vacuum] at hxU; simp at hxU)
    have hJ : F.J x ≤ -g.S x := le_of_mul_le_mul_left ((hV hx).trans h) (pe x)
    have hxS := (mul_pos_iff_of_pos_left (pe x)).mp hxU
    have h₁ := div_le_div_of_nonneg_right hJ (hP x hx).le
    have h₂ := mul_lt_mul_of_pos_right (hK x hx).1 hxS
    refine weighted (K := K) (f := -g.S) hx.1 hxb hU
      (F.curvature x ⟨hl.1.trans_le hx.1,hxb⟩).neg ?_
    change 0 < K * (-g.S x) + -(F.J x / p x)
    rw [div_eq_mul_one_div (-g.S x), mul_comm (-g.S x)] at h₁
    exact sub_pos.mpr (h₁.trans_lt h₂)
  · have hyV := hxU.trans h
    have hyb := hy.2.lt_of_ne (by intro hh; rw [hh,F.terminal] at hyV; simp at hyV)
    have hJ : -g.S y < F.J y := lt_of_mul_lt_mul_left ((hU hy).trans_lt h) (pe y).le
    have hyJ := (mul_pos_iff_of_pos_left (pe y)).mp hyV
    have hyA := g.density y ⟨hl.1.le.trans hy.1,hy.2⟩
    have hL : g.S y ≤ L g c y := by
      unfold L
      linarith only [show 0 ≤ 4*c/3*(2*(g.A y)^2+(g.d y)^2) by positivity,
        mul_nonpos_of_nonneg_of_nonpos (mul_nonneg hc hyA) (hn y hy)]
    have h₁ := mul_lt_mul_of_pos_left (show -F.J y < L g c y by linarith) (div_pos (hw y hy) hH)
    have h₂ := mul_lt_mul_of_pos_right (hK y hy).2 hyJ
    refine weighted (K := K) (f := F.J) hy.1 hyb hV
      (F.trace y ⟨hl.1.trans_le hy.1,hyb⟩) ?_
    change 0 < K * F.J y + w y * L g c y / H
    rw [← div_mul_eq_mul_div]
    linarith only [h₁,h₂]

private lemma fluxRigidity (hb : 0 < b) (hc : 0 ≤ c) (hH : 0 < H) (F : Flux g c H) :
    ∀ r ∈ Icc 0 b, g.S r = 0 ∧ (0 < c → g.A r = 0) := by
  obtain ⟨t,ht,he,hk,ho⟩ := lastThreshold hb F
  have hn := outerSign hb hc hH F ht he hk ho
  have hz : EqOn g.S (fun _ => 0) (Ioo t b) := by
    intro l hl
    apply terminalSign hc hH F ⟨ht.1.trans_lt hl.1,hl.2⟩
    intro r hr
    exact hn r ⟨hl.1.le.trans hr.1,hr.2⟩
  have hj : EqOn F.J (fun _ => 0) (Ioo t b) := by
    intro r hr
    have hi : r ∈ Ioo 0 b := ⟨ht.1.trans_lt hr.1,hr.2⟩
    have hp := g.redshift r (Ioo_subset_Icc_self hi)
    have hB := (g.radial r (Ioo_subset_Icc_self hi)).1
    have hr0 := hi.1
    have hd := (hz.eventuallyEq_of_mem (Ioo_mem_nhds hr.1 hr.2)).hasDerivAt_iff.mp
      (F.curvature r hi)
    exact (div_eq_zero_iff.mp (hd.unique (hasDerivAt_const r (0:ℝ)))).resolve_right (by positivity)
  have hjc := hj.closure F.cJ continuous_const
  rw [closure_Ioo ht.2.ne] at hjc
  have ht0 : t = 0 := by
    by_contra ht'
    exact (jump hb hc hH F ht he (ht.1.lt_of_ne (Ne.symm ht'))).ne'
      (hjc (left_mem_Icc.mpr ht.2.le))
  subst t
  have hsc := hz.closure g.cS continuous_const
  rw [closure_Ioo hb.ne] at hsc
  intro r hr
  refine ⟨hsc hr, fun hcp => ?_⟩
  have hA : EqOn g.A (fun _ => 0) (Ioo 0 b) := by
    intro y hy
    have hd := (hj.eventuallyEq_of_mem (Ioo_mem_nhds hy.1 hy.2)).hasDerivAt_iff.mp
      (F.trace y hy)
    have heq := hd.unique (hasDerivAt_const y (0 : ℝ))
    have hp := g.redshift y (Ioo_subset_Icc_self hy)
    have hy0 := hy.1
    have hs : g.S y = 0 := hz hy
    change g.A y = 0
    by_contra ha
    unfold L at heq
    rw [hs,mul_zero,zero_add] at heq
    apply (ne_of_gt _ ) heq
    positivity
  have hac := hA.closure g.cA continuous_const
  rw [closure_Ioo hb.ne] at hac
  exact hac hr

theorem independent_obstruction (hb : 0 < b) (g : Profile b) (c H : ℝ)
    (hc : 0 ≤ c) (law : Exact g c H) :
    (∀ r ∈ Icc 0 b, g.S r ≤ 0) ∧
    (0 < H → ∀ r ∈ Icc 0 b, g.S r = 0 ∧ (0 < c → g.A r = 0)) ∧
    MonotoneOn g.N (Icc 0 b) ∧
    (∀ r ∈ Icc 0 b, g.N r * g.B r ≤ g.N b ∧ g.N r ≤ 1) ∧
    (∀ r z t, Projected g r z t → 2 * b / g.N b ≤ t 1 - t 0) := by
  have hs : ∀ r ∈ Icc 0 b, g.S r ≤ 0 := by
    rcases law with ⟨_,he⟩ | ⟨hH,⟨F⟩⟩
    · exact zeroLaw hc he
    · exact fun r hr => (fluxRigidity hb hc hH F r hr).1.le
  have hm : MonotoneOn g.D (Icc 0 b) := by
    apply increasing g.cD
    intro r hr
    have hi := Ioo_subset_Icc_self hr
    have hp := g.redshift r hi
    have hq : 0 ≤ g.A r - g.S r/2 := by linarith [g.density r hi, hs r hi]
    exact ⟨_,g.scalar r hr,by positivity⟩
  have hn : MonotoneOn g.N (Icc 0 b) := by
    apply increasing g.cN
    intro r hr
    have hi := Ioo_subset_Icc_self hr
    have hd : 0 ≤ g.D r := g.origin ▸ hm (left_mem_Icc.mpr hb.le) hi hi.1
    have hB := (g.radial r hi).1
    exact ⟨_,g.gradient r hr,by positivity⟩
  have hu : ∀ r ∈ Icc 0 b, g.N r ≤ g.N b := fun r hr =>
    hn hr (right_mem_Icc.mpr hb.le) hr.2
  refine ⟨hs,?_,hn,?_,?_⟩
  · intro hH
    rcases law with ⟨he,_⟩ | ⟨_,⟨F⟩⟩
    · exact (hH.ne' he).elim
    · exact fluxRigidity hb hc hH F
  · intro r hr
    exact ⟨(mul_le_of_le_one_right (g.lapse r hr).le (g.radial r hr).2).trans (hu r hr),
      (hu r hr).trans g.norm⟩
  · rintro r z t ⟨hz,ht,hspan,hspeed⟩
    have hle := intervalIntegral.integral_mono_ae_restrict (show (0 : ℝ) ≤ 1 by norm_num)
      hz.intervalIntegrable_deriv (ht.intervalIntegrable_deriv.const_mul (g.N b))
      (by
        filter_upwards [hspeed] with s hs'
        exact hs'.2.2.trans (mul_le_mul_of_nonneg_right (hu _ hs'.1) hs'.2.1))
    rw [hz.integral_deriv_eq_sub, hspan, intervalIntegral.integral_const_mul,
      ht.integral_deriv_eq_sub, mul_comm (g.N b)] at hle
    exact (div_le_iff₀ (g.lapse b (right_mem_Icc.mpr hb.le))).mpr hle

end IndependentTrace
