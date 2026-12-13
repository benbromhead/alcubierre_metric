import Mathlib

noncomputable section
open Set
namespace OpticalSquare

/-- D = C² − E₄ from the mixed Einstein components (−A,q,(A−q−S)/2,(A−q−S)/2). -/
def anomaly (A q S : ℝ) : ℝ :=
  2 * (A^2 + q^2 + 2 * ((A-q-S)/2)^2 - S^2/3)

/-- Euler boundary flux in optical radius, without setting it to zero at the edge. -/
def flux (L t y : ℝ) : ℝ := 8 * (y^2-1) * (t-y) / L

def weyl (L t dt : ℝ) : ℝ := 4/3 * (dt + (1-t^2)/L)^2

/-- Necessary optical radial data, not a sufficiency claim for realizability.
    In a metric L=r/N, x=√F, t=dL/dρ, w=N²r², p=r², J=p dS/dρ. -/
structure Jet (b : ℝ) where
  L : ℝ → ℝ
  t : ℝ → ℝ
  dt : ℝ → ℝ
  x : ℝ → ℝ
  z : ℝ → ℝ
  w : ℝ → ℝ
  p : ℝ → ℝ
  S : ℝ → ℝ
  J : ℝ → ℝ
  A : ℝ → ℝ
  q : ℝ → ℝ
  cw : ContinuousOn w (Icc 0 b)
  cp : ContinuousOn p (Icc 0 b)
  cS : ContinuousOn S (Icc 0 b)
  cJ : ContinuousOn J (Icc 0 b)
  cA : ContinuousOn A (Icc 0 b)
  cq : ContinuousOn q (Icc 0 b)
  ce : ContinuousOn (fun s => flux (L s) (t s) (x s)) (Icc 0 b)
  cz : ContinuousOn (fun s => flux (L s) (t s) (z s)) (Icc 0 b)
  axis : L 0 = 0
  center : J 0 = 0
  edge : J b = 0 ∧ S b = 0 ∧ q b = 0
  pos : ∀ s ∈ Ioc 0 b, 0 < L s ∧ 0 < x s ∧ 0 < z s ∧ 0 < w s ∧ 0 < p s
  rr : ∀ s ∈ Ioc 0 b, p s * q s = 3 * x s ^ 2 - 2 * t s * x s - 1
  root : ∀ s ∈ Ioc 0 b, 3 * z s ^ 2 - 2 * t s * z s = 1
  radial : ∀ s ∈ Ioo 0 b, HasDerivAt L (t s) s
  optical : ∀ s ∈ Ioo 0 b, HasDerivAt t (dt s) s
  smooth : ∀ s ∈ Ioo 0 b, DifferentiableAt ℝ z s
  scalar : ∀ s ∈ Ioo 0 b, HasDerivAt S (J s / p s) s
  euler : ∀ s ∈ Ioo 0 b, HasDerivAt (fun r => flux (L r) (t r) (x r))
    (w s * anomaly (A s) (q s) (S s) - weyl (L s) (t s) (dt s)) s

variable {b : ℝ}

def V (g : Jet b) (s : ℝ) : ℝ :=
  flux (g.L s) (g.t s) (g.z s) - flux (g.L s) (g.t s) (g.x s)

def corrected (g : Jet b) (s : ℝ) : ℝ :=
  4/3 * (g.dt s + (1-g.t s^2 + 3*(g.z s^2-1)) / g.L s)^2

/-- Exact trace with H = −h; no density sign, lapse or derivative bound. -/
def Exact (g : Jet b) (c H : ℝ) : Prop :=
  ∀ s ∈ Ioo 0 b, HasDerivAt g.J
    (g.w s * (g.S s + c * anomaly (g.A s) (g.q s) (g.S s)) / H) s

private lemma slope_root {z t : ℝ} (hz : 0 < z) (h : 3*z^2-2*t*z=1) :
    t = (3*z^2-1)/(2*z) := by
  apply (eq_div_iff (by positivity : 2*z ≠ 0)).2
  linarith

private lemma boundary (hb : 0 < b) (g : Jet b) :
    V g 0 = 0 ∧ V g b = 0 ∧ ∀ s ∈ Icc 0 b, 0 ≤ V g s := by
  have h0 : V g 0 = 0 := by simp [V, flux, g.axis]
  refine ⟨h0, ?_, ?_⟩
  · have h : b ∈ Ioc 0 b := ⟨hb, le_rfl⟩
    obtain ⟨_,hx,hz,_⟩ := g.pos b h
    have q := g.rr b h
    rw [g.edge.2.2, mul_zero] at q
    have z := g.root b h
    have he : (g.x b - g.z b) * (3*g.z b*g.x b + 1) = 0 := by
      linear_combination -g.z b * q - g.x b * z
    have he' := sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_right (by positivity))
    simp [V, he']
  · intro s hs
    rcases hs.1.eq_or_lt with es|h
    · rw [← es, h0]
    have hi : s ∈ Ioc 0 b := ⟨h, hs.2⟩
    obtain ⟨hl,hx,hz,_⟩ := g.pos s hi
    have root := g.root s hi
    have ht : 0 < g.x s + 2*g.z s - g.t s := by
      apply pos_of_mul_pos_right _ hz.le
      nlinarith [mul_pos hz hx, sq_nonneg (g.z s)]
    have eq : V g s = 8*(g.x s-g.z s)^2*(g.x s+2*g.z s-g.t s)/g.L s := by
      unfold V flux
      rw [slope_root hz root]
      field_simp
      ring
    rw [eq]
    positivity

private lemma calibration (g : Jet b) (s : ℝ) (hs : s ∈ Ioo 0 b) :
    HasDerivAt (V g)
      (corrected g s - g.w s * anomaly (g.A s) (g.q s) (g.S s)) s := by
  have hi : s ∈ Ioc 0 b := ⟨hs.1,hs.2.le⟩
  obtain ⟨hl,_,hz,_⟩ := g.pos s hi
  have dz := (g.smooth s hs).hasDerivAt
  have df := ((((dz.pow 2).sub_const 1).const_mul 8).mul
    ((g.optical s hs).sub dz)).div (g.radial s hs) hl.ne'
  convert! df.sub (g.euler s hs) using 1
  simp only [corrected, weyl, Pi.mul_apply, Pi.sub_apply, Pi.pow_apply]
  rw [slope_root hz (g.root s hi)]
  field_simp
  ring

/-- A positive weighted maximum cannot belong to either component. -/
private lemma comparePair {u v α β : ℝ → ℝ}
    (hu : ContinuousOn u (Icc 0 b)) (hv : ContinuousOn v (Icc 0 b))
    (ub : u b = 0) (vb : v b = 0)
    (ca : ContinuousOn α (Ioc 0 b)) (cb : ContinuousOn β (Ioc 0 b))
    (du : ∀ s ∈ Ioo 0 b, ∃ d, HasDerivAt u d s ∧ 0 ≤ α s ∧ -α s*v s ≤ d)
    (dv : ∀ s ∈ Ioo 0 b, ∃ d, HasDerivAt v d s ∧ 0 ≤ β s ∧ -β s*u s ≤ d)
    (s : ℝ) (hs : s ∈ Ioo 0 b) : u s ≤ 0 := by
  by_contra! bad
  let l := s/2
  have hl : 0 < l := half_pos hs.1
  have hls : l < s := half_lt_self hs.1
  have sub : Icc l b ⊆ Ioc 0 b := fun _ h => ⟨hl.trans_le h.1,h.2⟩
  have sub' : Icc l b ⊆ Icc 0 b := fun _ h => ⟨(hl.trans_le h.1).le,h.2⟩
  obtain ⟨k,hk⟩ := isCompact_Icc.bddAbove_image ((ca.mono sub).sup (cb.mono sub))
  let f := fun x => (x-l) * Real.exp (k*x)
  let m := fun x => max (f x*u x) (f x*v x)
  have cf : Continuous f := by unfold f; fun_prop
  have cm : ContinuousOn m (Icc l b) :=
    (cf.continuousOn.mul (hu.mono sub')).sup (cf.continuousOn.mul (hv.mono sub'))
  have hsi : s ∈ Icc l b := ⟨hls.le, hs.2.le⟩
  obtain ⟨x,hx,hm⟩ := isCompact_Icc.exists_isMaxOn ⟨s,hsi⟩ cm
  have mx : 0 < m x :=
    lt_of_lt_of_le (mul_pos (mul_pos (sub_pos.mpr hls) (Real.exp_pos _)) bad)
      ((le_max_left _ _).trans (hm hsi))
  have hxl : l < x := hx.1.lt_of_ne (by rintro rfl; simp [m,f] at mx)
  have hxb : x < b := hx.2.lt_of_ne (by rintro rfl; simp [m, ub,vb] at mx)
  have fx : 0 < f x := mul_pos (sub_pos.mpr hxl) (Real.exp_pos _)
  have hki : max (α x) (β x) ≤ k := hk ⟨x,hx,rfl⟩
  have df : HasDerivAt f (Real.exp (k*x) + f x * k) x := by
    convert! (((hasDerivAt_id' x).sub_const l).mul
      (((hasDerivAt_id' x).const_mul k).exp)) using 1
    dsimp [f]
    ring
  have exclude (a d : ℝ) (y z : ℝ → ℝ) (hy : HasDerivAt y d x)
      (ha : 0 ≤ a) (ha' : a ≤ k) (hdy : -a*z x ≤ d) (hzy : z x ≤ y x)
      (hyx : f x*y x = m x) (hyall : ∀ t, f t*y t ≤ m t) : False := by
    have py : 0 < y x := pos_of_mul_pos_right (hyx.symm ▸ mx : 0 < f x*y x) fx.le
    have hm' : IsMaxOn (fun t => f t*y t) (Icc l b) x := by
      intro t ht
      exact (hyall t).trans ((hm ht).trans_eq hyx.symm)
    have dz := (hm'.isLocalMax (Icc_mem_nhds hxl hxb)).hasDerivAt_eq_zero (df.mul hy)
    have hp : 0 ≤ k*y x+d := by
      linarith [mul_le_mul_of_nonneg_left hzy ha, mul_le_mul_of_nonneg_right ha' py.le]
    linarith [mul_nonneg fx.le hp, mul_pos (Real.exp_pos (k*x)) py]
  have hxi : x ∈ Ioo 0 b := ⟨hl.trans hxl,hxb⟩
  rcases le_total (v x) (u x) with h|h
  · obtain ⟨d,hd,ha,ha'⟩ := du x hxi
    exact exclude _ _ u v hd ha ((le_max_left _ _).trans hki) ha' h
      (max_eq_left (mul_le_mul_of_nonneg_left h fx.le)).symm (fun _ => le_max_left _ _)
  · obtain ⟨d,hd,ha,ha'⟩ := dv x hxi
    exact exclude _ _ v u hd ha ((le_max_right _ _).trans hki) ha' h
      (max_eq_right (mul_le_mul_of_nonneg_left h fx.le)).symm (fun _ => le_max_right _ _)

private lemma extendZero (hb : 0 < b) {f : ℝ → ℝ} (hf : ContinuousOn f (Icc 0 b))
    (zero : ∀ x ∈ Ioo 0 b, f x = 0) (s : ℝ) (hs : s ∈ Icc 0 b) : f s = 0 := by
  have hc : s ∈ closure (Ioo 0 b) := by rwa [closure_Ioo hb.ne]
  have := mem_closure_iff_nhdsWithin_neBot.mp hc
  have h := (hf s hs).mono Ioo_subset_Icc_self
  exact tendsto_nhds_unique h (tendsto_const_nhds.congr'
    (Filter.eventuallyEq_of_mem self_mem_nhdsWithin (fun x hx => (zero x hx).symm)))

private lemma dzero {f : ℝ → ℝ} (hz : ∀ x ∈ Ioo 0 b, f x = 0)
    {s d : ℝ} (hs : s ∈ Ioo 0 b) (hd : HasDerivAt f d s) : d = 0 := by
  exact hd.unique ((hasDerivAt_const s (0:ℝ)).congr_of_eventuallyEq
    (Filter.eventuallyEq_of_mem (Ioo_mem_nhds hs.1 hs.2) hz))

theorem signed_rigidity (hb : 0 < b) (g : Jet b) :
    (V g 0 = 0 ∧ V g b = 0 ∧ ∀ s ∈ Icc 0 b, 0 ≤ V g s) ∧
    (∀ s ∈ Ioo 0 b, HasDerivAt (V g)
      (corrected g s - g.w s * anomaly (g.A s) (g.q s) (g.S s)) s) ∧
    ∀ c H : ℝ, 0 ≤ c → 0 < H → Exact g c H →
      ∀ s ∈ Icc 0 b, g.S s = 0 ∧ (0 < c → g.A s = 0 ∧ g.q s = 0) := by
  obtain ⟨v0,vb,vpos⟩ := boundary hb g
  refine ⟨⟨v0,vb,vpos⟩,calibration g,?_⟩
  intro c H hc hH exactLaw
  let Y := fun s => H*g.J s + c*V g s
  have cY : ContinuousOn Y (Icc 0 b) := by
    exact (continuousOn_const.mul g.cJ).add (continuousOn_const.mul (g.cz.sub g.ce))
  have y0 : Y 0 = 0 := by simp [Y, v0, g.center]
  have yb : Y b = 0 := by simp [Y, vb, g.edge.1]
  have dY (s : ℝ) (hs : s ∈ Ioo 0 b) :
      HasDerivAt Y (g.w s * g.S s + c * corrected g s) s := by
    convert! ((exactLaw s hs).const_mul H).add ((calibration g s hs).const_mul c) using 1
    field_simp
    ring
  have cB (s : ℝ) : 0 ≤ c * corrected g s := by unfold corrected; positivity
  have spos (s : ℝ) (hs : s ∈ Ioo 0 b) : 0 ≤ g.S s := by
    apply neg_nonpos.mp
    have a : ContinuousOn (fun t => 1/(H*g.p t)) (Ioc 0 b) :=
      continuousOn_const.div (continuousOn_const.mul (g.cp.mono Ioc_subset_Icc_self))
        (fun t ht => (mul_pos hH (g.pos t ht).2.2.2.2).ne')
    refine comparePair (u := fun t => -(g.S t)) (v := Y) g.cS.neg cY
      (by simp [g.edge.2.1]) yb a (g.cw.mono Ioc_subset_Icc_self) ?_ ?_ s hs
    · intro t ht
      have hp := (g.pos t ⟨ht.1,ht.2.le⟩).2.2.2.2
      refine ⟨_,(g.scalar t ht).neg,by positivity,?_⟩
      have hv := mul_nonneg hc (vpos t ⟨ht.1.le,ht.2.le⟩)
      dsimp [Y]
      field_simp
      linarith
    · intro t ht
      refine ⟨_, dY t ht, (g.pos t ⟨ht.1,ht.2.le⟩).2.2.2.1.le,?_⟩
      linarith [cB t]
  have mono : MonotoneOn Y (Icc 0 b) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _) cY
    · rw [interior_Icc]
      exact fun s hs => (dY s hs).differentiableAt.differentiableWithinAt
    · rw [interior_Icc]
      intro s hs
      rw [(dY s hs).deriv]
      exact add_nonneg (mul_nonneg (g.pos s ⟨hs.1,hs.2.le⟩).2.2.2.1.le (spos s hs)) (cB s)
  have yz (s : ℝ) (hs : s ∈ Ioo 0 b) : Y s = 0 := by
    have hi : s ∈ Icc 0 b := ⟨hs.1.le,hs.2.le⟩
    exact le_antisymm ((mono hi ⟨hb.le,le_rfl⟩ hs.2.le).trans_eq yb)
      (y0.symm.trans_le (mono ⟨le_rfl,hb.le⟩ hi hs.1.le))
  have sz (s : ℝ) (hs : s ∈ Ioo 0 b) : g.S s = 0 := by
    have h := dzero yz hs (dY s hs)
    have hw := (g.pos s ⟨hs.1,hs.2.le⟩).2.2.2.1
    exact le_antisymm (le_of_mul_le_mul_left (by linarith [cB s] : g.w s*g.S s ≤ g.w s*0) hw)
      (spos s hs)
  have jz (s : ℝ) (hs : s ∈ Ioo 0 b) : g.J s = 0 := by
    have h := dzero sz hs (g.scalar s hs)
    have hp := (g.pos s ⟨hs.1,hs.2.le⟩).2.2.2.2
    exact (div_eq_zero_iff.mp h).resolve_right hp.ne'
  intro s hs
  refine ⟨extendZero hb g.cS sz s hs,?_⟩
  intro hc'
  have aq (t : ℝ) (ht : t ∈ Ioo 0 b) : g.A t = 0 ∧ g.q t = 0 := by
    have h := dzero jz ht (exactLaw t ht)
    have hw := (g.pos t ⟨ht.1,ht.2.le⟩).2.2.2.1
    rw [sz t ht, zero_add] at h
    have hd := (mul_eq_zero.mp ((mul_eq_zero.mp
      ((div_eq_zero_iff.mp h).resolve_right hH.ne')).resolve_left hw.ne')).resolve_left hc'.ne'
    unfold anomaly at hd
    constructor <;> nlinarith [sq_nonneg (g.A t),sq_nonneg (g.q t),
      sq_nonneg ((g.A t-g.q t)/2)]
  exact ⟨extendZero hb g.cA (fun t ht => (aq t ht).1) s hs,
    extendZero hb g.cq (fun t ht => (aq t ht).2) s hs⟩

end OpticalSquare
