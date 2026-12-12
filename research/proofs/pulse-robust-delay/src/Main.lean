import Mathlib

open scoped ContDiff

namespace Delay

structure Pulse (I f : ℝ → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ I
  mono : Monotone I
  early : ∀ u ≤ (100 : ℝ), I u = 0
  late : ∀ u ≥ (101 : ℝ), I u = 1
  radial : ContDiff ℝ ∞ f
  range : ∀ r ≥ (0 : ℝ), f r ∈ Set.Icc (0 : ℝ) 1
  core : ∀ r ∈ Set.Icc (0 : ℝ) 17, f r = 1
  exterior : ∀ r ≥ (18 : ℝ), f r = 0

noncomputable section
abbrev Pos := ℝ × (Fin 3 → ℝ)
def P : Pos := (80, ![20,0,0])
def Q : Pos := (120, ![-20,0,0])
def diamond (c : Pos) (δ : ℝ) : Set Pos :=
  {p | |p.1 - c.1| + Real.sqrt ((p.2 0 - c.2 0)^2 + (p.2 1 - c.2 1)^2 + (p.2 2 - c.2 2)^2) < δ}

def rad (p : Pos) : ℝ := Real.sqrt (p.2 0 ^ 2 + p.2 1 ^ 2 + p.2 2 ^ 2)
def beta (I f : ℝ → ℝ) (m : ℝ) (p : Pos) : ℝ := m * deriv I p.1 * f (rad p)

/-- Coordinate time is the parameter. J is accumulated longitudinal drift.
E is an arbitrary continuous increasing extra length allowance of total cost at
most η. At η=0 the arc condition is exactly a 1-Lipschitz path after subtracting
J longitudinally. At η>0 this envelope includes any integrable nonnegative
excess-speed bound of integral at most η; it also allows singular continuous E. -/
structure Trip (b : Pos → ℝ) (η : ℝ) (p q : Pos) (x y z J E : ℝ → ℝ) : Prop where
  time : p.1 ≤ q.1
  cx : ContinuousOn x (Set.Icc p.1 q.1)
  cy : ContinuousOn y (Set.Icc p.1 q.1)
  cz : ContinuousOn z (Set.Icc p.1 q.1)
  cJ : ContinuousOn J (Set.Icc p.1 q.1)
  cE : ContinuousOn E (Set.Icc p.1 q.1)
  start : x p.1 = p.2 0 ∧ y p.1 = p.2 1 ∧ z p.1 = p.2 2
  stop : x q.1 = q.2 0 ∧ y q.1 = q.2 1 ∧ z q.1 = q.2 2
  drift : ∀ t ∈ Set.Ioo p.1 q.1, HasDerivAt J (b (t, ![x t, y t, z t])) t
  extra : MonotoneOn E (Set.Icc p.1 q.1)
  cost : E q.1 - E p.1 ≤ η
  arc : ∀ s t : ℝ, p.1 ≤ s → s ≤ t → t ≤ q.1 →
    (x t - x s - (J t - J s))^2 + (y t - y s)^2 + (z t - z s)^2 ≤
      (t - s + (E t - E s))^2

def Reach (b : Pos → ℝ) (η : ℝ) (p q : Pos) : Prop :=
  ∃ x y z J E : ℝ → ℝ, Trip b η p q x y z J E

def Gap (b : Pos → ℝ) (δ η : ℝ) : Prop :=
  ∀ p ∈ diamond P δ, ∀ q ∈ diamond Q δ, ¬ Reach b η p q

variable {b : Pos → ℝ} {p q : Pos} {δ η m : ℝ} {I f x y z J E : ℝ → ℝ}

private lemma Trip.gain (T : Trip b η p q x y z J E) {s t k : ℝ}
    (hs : p.1 ≤ s) (hst : s ≤ t) (ht : t ≤ q.1)
    (h : ∀ u ∈ Set.Ioo s t, k ≤ b (u, ![x u,y u,z u])) :
    k * (t-s) ≤ J t - J s := by
  rcases hst.eq_or_lt with he | he
  · simp [he]
  obtain ⟨u, hu, hd⟩ := exists_hasDerivAt_eq_slope J
    (fun u => b (u, ![x u,y u,z u])) he (T.cJ.mono (Set.Icc_subset_Icc hs ht))
    (fun u hu => T.drift u ⟨lt_of_le_of_lt hs hu.1, lt_of_lt_of_le hu.2 ht⟩)
  exact (le_div_iff₀ (sub_pos.mpr he)).mp ((h u hu).trans_eq hd)

private lemma Trip.inc (T : Trip b η p q x y z J E) (hb : ∀ w, 0 ≤ b w)
    {s t : ℝ} (hs : p.1 ≤ s) (hst : s ≤ t) (ht : t ≤ q.1) : J s ≤ J t := by
  simpa [sub_nonneg] using T.gain hs hst ht (k := 0) (fun _ _ => hb _)

private lemma Trip.long (T : Trip b η p q x y z J E)
    {s t : ℝ} (hs : p.1 ≤ s) (hst : s ≤ t) (ht : t ≤ q.1) :
    0 ≤ x t - x s - (J t - J s) + (t-s+(E t-E s)) := by
  have he := T.extra (show s ∈ Set.Icc p.1 q.1 from ⟨hs,hst.trans ht⟩)
    ⟨hs.trans hst,ht⟩ hst
  have h : -(x t - x s - (J t-J s)) ≤ t-s+(E t-E s) := by
    apply le_of_sq_le_sq _ (by linarith)
    nlinarith only [T.arc s t hs hst ht, sq_nonneg (y t-y s), sq_nonneg (z t-z s)]
  linarith

private lemma nearAxis {p : Pos} {a c : ℝ} (ha : a+c=100)
    (h : p ∈ diamond (a, ![c,0,0]) δ) :
    |p.1-a| < δ ∧ |p.2 0+p.1-100| < δ ∧ p.2 1 ^ 2 + p.2 2 ^ 2 ≤ δ^2 := by
  simp [diamond] at h
  let w := (p.2 0-c)^2 + p.2 1 ^ 2 + p.2 2 ^ 2
  have hw : 0 ≤ w := by unfold w; positivity
  have he := Real.sq_sqrt hw
  have hx : |p.2 0-c| ≤ Real.sqrt w := by
    apply le_of_sq_le_sq _ (Real.sqrt_nonneg _)
    rw [sq_abs,he]
    unfold w
    nlinarith only [sq_nonneg (p.2 1), sq_nonneg (p.2 2)]
  change |p.1-a| + Real.sqrt w < δ at h
  refine ⟨by linarith [Real.sqrt_nonneg w], abs_lt.mpr ?_, ?_⟩
  · constructor <;> linarith [neg_abs_le (p.1-a),le_abs_self (p.1-a),
      neg_abs_le (p.2 0-c),le_abs_self (p.2 0-c)]
  · have hle : Real.sqrt w ≤ δ := by linarith [abs_nonneg (p.1-a)]
    have he' := (sq_le_sq₀ (Real.sqrt_nonneg w) ((Real.sqrt_nonneg w).trans hle)).mpr hle
    rw [he] at he'
    unfold w at he'
    nlinarith only [he',sq_nonneg (p.2 0-c)]

private lemma Trip.tube (T : Trip b η p q x y z J E) (hb : ∀ w, 0 ≤ b w)
    (hd : δ ≤ 1) (he : η ≤ 1) (hp : p ∈ diamond P δ) (hq : q ∈ diamond Q δ) :
    p.1 ≤ 100 ∧ 101 ≤ q.1 ∧ J q.1 - J p.1 < 2*δ+η ∧
    ∀ u ∈ Set.Icc (100 : ℝ) 101,
      |x u + u - 100| < δ+η ∧ y u ^ 2 + z u ^ 2 ≤ 2*δ^2+92*(2*δ+η) := by
  obtain ⟨hp1,hpx,hpy⟩ := nearAxis (a:=80) (c:=20) (by norm_num) hp
  obtain ⟨hq1,hqx,_⟩ := nearAxis (a:=120) (c:=-20) (by norm_num) hq
  rw [← T.start.1] at hpx
  rw [← T.start.2.1, ← T.start.2.2] at hpy
  rw [← T.stop.1] at hqx
  have h1 := (abs_lt.mp hpx).1
  have h2 := (abs_lt.mp hqx).2
  have h3 := (abs_lt.mp hp1).1
  have h4 := (abs_lt.mp hp1).2
  have h5 := (abs_lt.mp hq1).1
  have hcost := T.cost
  have ha : p.1 ≤ 100 := by linarith
  have hz : 101 ≤ q.1 := by linarith
  refine ⟨ha,hz,by linarith [T.long le_rfl T.time le_rfl],?_⟩
  intro u hu
  have hpu := ha.trans hu.1
  have huq := hu.2.trans hz
  have i1 := T.inc hb le_rfl hpu huq
  have i2 := T.inc hb hpu huq le_rfl
  have e1 := T.extra (Set.left_mem_Icc.mpr T.time) ⟨hpu,huq⟩ hpu
  have e2 := T.extra ⟨hpu,huq⟩ (Set.right_mem_Icc.mpr T.time) huq
  have b1 := T.long le_rfl hpu huq
  have b2 := T.long hpu huq le_rfl
  refine ⟨abs_lt.mpr (by constructor <;> linarith),?_⟩
  let r := u-p.1+(E u-E p.1)
  let a := x u-x p.1-(J u-J p.1)
  have hr : r ≤ 23 := by unfold r; linarith [hu.2]
  have h0 : 0 ≤ a+r := b1
  have hsum : a+r ≤ 2*δ+η := by unfold a r; linarith
  have hA : a^2+(y u-y p.1)^2+(z u-z p.1)^2 ≤ r^2 := T.arc _ _ le_rfl hpu huq
  nlinarith only [hpy, hsum, hA, sq_nonneg (a+r), mul_le_mul_of_nonneg_right hr h0,
    sq_nonneg (y u - 2*y p.1), sq_nonneg (z u - 2*z p.1)]

private lemma betaPos (H : Pulse I f) (hm : 0 ≤ m) (p : Pos) : 0 ≤ beta I f m p :=
  mul_nonneg (mul_nonneg hm H.mono.deriv_nonneg) (H.range _ (Real.sqrt_nonneg _)).1

private lemma Trip.core (T : Trip (beta I f m) η p q x y z J E) (H : Pulse I f)
    (hm : 0 ≤ m) (ha : p.1 ≤ 100) (hz : 101 ≤ q.1)
    (hc : ∀ u ∈ Set.Icc (100 : ℝ) 101, x u ^ 2 + y u ^ 2 + z u ^ 2 ≤ 289) :
    m ≤ J q.1 - J p.1 := by
  have hs := H.smooth.differentiable (by simp)
  have hder : ∀ u ∈ Set.Ioo (100 : ℝ) 101,
      HasDerivAt (fun t => J t - m*I t) 0 u := by
    intro u hu
    have h := T.drift u ⟨ha.trans_lt hu.1, hu.2.trans_le hz⟩
    have hr : f (rad (u, ![x u, y u, z u])) = 1 := by
      apply H.core
      refine ⟨Real.sqrt_nonneg _, Real.sqrt_le_iff.mpr ⟨by norm_num,?_⟩⟩
      change x u ^ 2 + y u ^ 2 + z u ^ 2 ≤ (17 : ℝ)^2
      norm_num
      exact hc u ⟨hu.1.le,hu.2.le⟩
    rw [beta, hr, mul_one] at h
    have hdiff := h.sub ((hs u).hasDerivAt.const_mul m)
    simp at hdiff
    exact hdiff
  have hcon := T.cJ.mono (Set.Icc_subset_Icc ha hz)
  obtain ⟨u, _, he⟩ := exists_hasDerivAt_eq_slope _ (fun _ => 0) (by norm_num : (100:ℝ)<101)
    (hcon.sub (continuousOn_const.mul H.smooth.continuous.continuousOn)) hder
  norm_num [H.late 101 le_rfl, H.early 100 le_rfl] at he
  linarith [T.inc (betaPos H hm) le_rfl ha (show (100:ℝ) ≤ q.1 by linarith),
    T.inc (betaPos H hm) (show p.1 ≤ 101 by linarith) hz le_rfl]

private lemma axis (H : Pulse I f) {e a t : ℝ} (he : 0 ≤ e) (heta : e ≤ η)
    (ha : 0 ≤ a) (ha1 : a ≤ 1) (h0 : 0 ≤ m-e) (h17 : m-e ≤ 17) (ht : 101 ≤ t) :
    Reach (beta I f m) η (80, ![20-a,0,0]) (t, ![100-t-a+(m-e),0,0]) := by
  let X := fun s : ℝ => 100-s-a+(m-e)*I s
  have hI := H.smooth.continuous
  have h8 := H.early 80 (by norm_num)
  have h1 := H.late t ht
  have hx : Continuous X := by unfold X; fun_prop
  refine ⟨X, fun _ => 0, fun _ => 0, fun s => m*I s, fun s => e*I s,
    show (80 : ℝ) ≤ t by linarith, hx.continuousOn, continuousOn_const, continuousOn_const,
    (continuous_const.mul hI).continuousOn,(continuous_const.mul hI).continuousOn,
    by norm_num [X,h8],by simp [X,h1],?_,?_,?_,?_⟩
  · intro s _
    have ds := ((H.smooth.differentiable (by simp)) s).hasDerivAt.const_mul m
    have h0' (hd : deriv I s = 0) :
        HasDerivAt (fun u => m*I u) (beta I f m (s, ![X s,0,0])) s := by
      simpa [beta, hd] using ds
    by_cases hlo : s < 100
    · apply h0'
      have h : Filter.EventuallyEq (nhds s) I (fun _ => (0:ℝ)) :=
        Filter.eventually_of_mem (gt_mem_nhds hlo) (fun u hu => H.early u (le_of_lt hu))
      rw [h.deriv_eq, deriv_const]
    by_cases hhi : 101 < s
    · apply h0'
      have h : Filter.EventuallyEq (nhds s) I (fun _ => (1:ℝ)) :=
        Filter.eventually_of_mem (lt_mem_nhds hhi) (fun u hu => H.late u (le_of_lt hu))
      rw [h.deriv_eq, deriv_const]
    have hIs : 0 ≤ I s := by linarith [H.mono (le_of_not_gt hlo), H.early 100 le_rfl]
    have hIt : I s ≤ 1 := by linarith [H.mono (le_of_not_gt hhi), H.late 101 le_rfl]
    have hX : |X s| ≤ 17 := by
      unfold X
      rw [abs_le]
      constructor <;> linarith [mul_nonneg h0 hIs, mul_le_mul_of_nonneg_left hIt h0]
    simpa [beta,rad,Real.sqrt_sq_eq_abs,H.core _ ⟨abs_nonneg _,hX⟩] using ds
  · intro s _ u _ hsu
    exact mul_le_mul_of_nonneg_left (H.mono hsu) he
  · simpa [h1,h8] using heta
  · intro s u _ _ _
    unfold X
    exact le_of_eq (by ring)

private lemma gapIff (H : Pulse I f) (hm : 0 ≤ m) (hd : δ ∈ Set.Ioc (0:ℝ) 1)
    (he : η ∈ Set.Icc (0:ℝ) 1) : Gap (beta I f m) δ η ↔ 2 * δ + η ≤ m := by
  constructor
  · intro g
    by_contra! h
    let e := min m η
    let a := (m-e)/2
    have ha : 0 ≤ a := by unfold a e; linarith [min_le_left m η]
    have ha' : a < δ := by
      unfold a e
      rcases le_total m η with hl|hl
      · rw [min_eq_left hl]; linarith [hd.1]
      · rw [min_eq_right hl]; linarith
    have hw := axis (m:=m) H (le_min hm he.1) (min_le_right m η) ha
      (ha'.le.trans hd.2) (sub_nonneg.mpr (min_le_left m η))
      (by change m-e ≤ 17; unfold a at ha'; linarith [hd.2]) (by norm_num : (101:ℝ) ≤ 120)
    change Reach _ _ _ ((120 : ℝ), ![100-120-a+(m-e),0,0]) at hw
    rw [show 100-120-a+(m-e) = -20+a by unfold a; ring] at hw
    apply g _ _ _ _ hw
    · simp [diamond,P,Real.sqrt_sq_eq_abs,abs_of_nonneg ha,ha']
    · simp [diamond,Q,Real.sqrt_sq_eq_abs,abs_of_nonneg ha,ha']
  · rintro h p hp q hq ⟨x,y,z,J,E,T⟩
    obtain ⟨ha,hz,hb,ht⟩ := T.tube (betaPos H hm) hd.2 he.2 hp hq
    apply (not_lt_of_ge h) (lt_of_le_of_lt (T.core H hm ha hz ?_) hb)
    intro u hu
    obtain ⟨hx,hy⟩ := ht u hu
    have hδ := (sq_le_sq₀ hd.1.le zero_le_one).mpr hd.2
    have h1 : -3 ≤ x u := by linarith [(abs_lt.mp hx).1, hu.2, hd.2, he.2]
    have h2 : x u ≤ 3 := by linarith [(abs_lt.mp hx).2, hu.1, hd.2, he.2]
    nlinarith only [hδ, hy, hd.2, he.2, mul_nonneg (sub_nonneg.mpr h1) (sub_nonneg.mpr h2)]

private lemma centerTube (u x R j k l : ℝ) (hu : 0 ≤ u) (hu1 : u ≤ 1)
    (hj : 0 ≤ j) (hk : 0 ≤ k) (hR : 0 ≤ R)
    (hl : 0 ≤ l) (hL : l < Real.sqrt 978 - u)
    (hp : (x-20-j)^2 + R ≤ (20+u)^2) (hq : (-20-x-k)^2 + R ≤ l^2) :
    x^2 + R < 289 := by
  have hS := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 978)
  have hS0 := Real.sqrt_nonneg 978
  have hl2 := (sq_lt_sq₀ hl (by linarith : 0 ≤ Real.sqrt 978 - u)).mpr hL
  have h1 : 31 ≤ Real.sqrt 978 := by nlinarith
  have h2 : (20+u)^2 + l^2 < 1378 := by
    nlinarith only [hl2, hS, mul_le_mul_of_nonneg_right h1 hu, hu,
      mul_le_mul_of_nonneg_right hu1 hu]
  have hx : x ≤ 20 := by
    by_contra! he
    nlinarith only [he,hk,hq,hR,h2,sq_nonneg (20+u),sq_nonneg (x+k-20)]
  have hm : (x-20)^2 + R ≤ (20+u)^2 := by
    nlinarith only [hp, mul_nonneg hj (sub_nonneg.mpr hx), sq_nonneg j]
  by_contra! he
  have hxp : 0 ≤ x := by nlinarith only [he, hm, hu1, mul_le_mul_of_nonneg_right hu1 hu]
  nlinarith only [hm,hq,h2,he,mul_nonneg hxp hk, hk, sq_nonneg k]

private lemma arrival (H : Pulse I f) (hm : 0 ≤ m) (t : ℝ)
    (h : Reach (beta I f m) 0 P (t, Q.2)) : 120 + min m (Real.sqrt 978 - 20) ≤ t := by
  obtain ⟨x,y,z,J,E,T⟩ := h
  have ht : (80:ℝ) ≤ t := T.time
  have h0 : x 80 = 20 ∧ y 80 = 0 ∧ z 80 = 0 := T.start
  have h1 : x t = -20 ∧ y t = 0 ∧ z t = 0 := T.stop
  have ec : E t - E 80 ≤ 0 := T.cost
  have hj : J 80 ≤ J t := T.inc (betaPos H hm) le_rfl T.time le_rfl
  have hd : J t - J 80 ≤ t - 120 := by
    have hl := T.long le_rfl T.time le_rfl
    change 0 ≤ x t - x 80 - (J t - J 80) + (t-80+(E t-E 80)) at hl
    linarith only [hl,ec,h0.1,h1.1]
  have hl : 120 ≤ t := by linarith
  by_contra! hlt
  have htm : t < 120 + m := by linarith [min_le_left m (Real.sqrt 978 - 20)]
  have hts : t < 100 + Real.sqrt 978 := by linarith [min_le_right m (Real.sqrt 978 - 20)]
  have hJ : m ≤ J t - J 80 := by
    apply T.core H hm (show (80:ℝ) ≤ 100 by norm_num) (show 101 ≤ t by linarith)
    intro c hc
    have hpc : P.1 ≤ c := by change (80:ℝ) ≤ c; linarith [hc.1]
    have hcq : c ≤ (t,Q.2).1 := by change c ≤ t; linarith [hc.2]
    have hE1 : E 80 ≤ E c := T.extra (Set.left_mem_Icc.mpr T.time) ⟨hpc,hcq⟩ hpc
    have hE2 : E c ≤ E t := T.extra ⟨hpc,hcq⟩ (Set.right_mem_Icc.mpr T.time) hcq
    have hA := T.arc _ _ le_rfl hpc hcq
    have hB := T.arc _ _ hpc hcq le_rfl
    change (x c - x 80 - (J c-J 80))^2 + (y c-y 80)^2 + (z c-z 80)^2 ≤
      (c-80+(E c-E 80))^2 at hA
    change (x t - x c - (J t-J c))^2 + (y t-y c)^2 + (z t-z c)^2 ≤
      (t-c+(E t-E c))^2 at hB
    rw [h0.1,h0.2.1,h0.2.2,show E c - E 80 = 0 by linarith] at hA
    rw [h1.1,h1.2.1,h1.2.2,show E t - E c = 0 by linarith] at hB
    have hm1 : J 80 ≤ J c := T.inc (betaPos H hm) le_rfl hpc hcq
    have hm2 : J c ≤ J t := T.inc (betaPos H hm) hpc hcq le_rfl
    have hres := centerTube (c-100) (x c) (y c ^ 2 + z c ^ 2) (J c-J 80) (J t-J c) (t-c)
      (by linarith [hc.1]) (by linarith [hc.2]) (sub_nonneg.mpr hm1) (sub_nonneg.mpr hm2)
      (by positivity) (sub_nonneg.mpr hcq) (by linarith) (by linarith only [hA]) (by linarith only [hB])
    linarith only [hres]
  linarith

private lemma continuousGap (hb : Continuous b) (hn : ∀ p, 0 ≤ b p)
    (hc : ∃ s ∈ Set.Ioo (100 : ℝ) 101, 0 < b (s, ![100-s,0,0])) :
    ∃ δ ∈ Set.Ioc (0 : ℝ) 1, Gap b δ δ := by
  obtain ⟨s,hs,hc⟩ := hc
  let w : Pos := (s, ![100-s,0,0])
  change 0 < b w at hc
  obtain ⟨ε,hε,he⟩ := Metric.continuousAt_iff.mp (hb.continuousAt (x:=w))
    (b w / 2) (half_pos hc)
  obtain ⟨a,ha,ha'⟩ := exists_between (lt_min (half_pos hε) (sub_pos.mpr hs.2))
  obtain ⟨δ,hd,hd'⟩ := exists_between (lt_min (lt_min zero_lt_one (show 0 < ε/4 by positivity))
    (lt_min (show 0 < ε^2/278 by positivity) (show 0 < (b w / 2) * a / 3 by positivity)))
  obtain ⟨ha1,ha2⟩ := lt_min_iff.mp ha'
  obtain ⟨hd1,hd2⟩ := lt_min_iff.mp hd'
  obtain ⟨h1,h2⟩ := lt_min_iff.mp hd1
  obtain ⟨h3,h4⟩ := lt_min_iff.mp hd2
  refine ⟨δ,⟨hd,h1.le⟩,?_⟩
  rintro p hp q hq ⟨x,y,z,J,E,T⟩
  obtain ⟨hP,hQ,hJ,ht⟩ := T.tube hn h1.le h1.le hp hq
  have hgain : b w / 2 * (s+a-s) ≤ J (s+a) - J s := by
    apply T.gain (hP.trans hs.1.le) (show s ≤ s+a by linarith) (show s+a ≤ q.1 by linarith)
    intro u hu
    obtain ⟨hx,hy⟩ := ht u ⟨hs.1.le.trans hu.1.le, by linarith [hu.2]⟩
    have hyz : y u ^ 2 + z u ^ 2 < ε^2 := by
      nlinarith only [h3,hy,mul_le_mul_of_nonneg_right h1.le hd.le]
    have hw : dist ((u, ![x u,y u,z u]) : Pos) w < ε := by
      rw [Prod.dist_eq, max_lt_iff, dist_pi_lt_iff hε]
      constructor
      · change dist u s < ε
        rw [Real.dist_eq,abs_lt]
        constructor <;> linarith [hu.1,hu.2]
      · intro i
        fin_cases i
        · change dist (x u) (100-s) < ε
          rw [Real.dist_eq,abs_lt]
          constructor <;> linarith [(abs_lt.mp hx).1,(abs_lt.mp hx).2,hu.1,hu.2]
        · change dist (y u) 0 < ε
          rw [Real.dist_eq, sub_zero]
          apply (sq_lt_sq₀ (abs_nonneg _) hε.le).mp
          rw [sq_abs]
          nlinarith only [hyz,sq_nonneg (z u)]
        · change dist (z u) 0 < ε
          rw [Real.dist_eq, sub_zero]
          apply (sq_lt_sq₀ (abs_nonneg _) hε.le).mp
          rw [sq_abs]
          nlinarith only [hyz,sq_nonneg (y u)]
    have he' := he hw
    rw [Real.dist_eq, abs_lt] at he'
    linarith only [he'.1]
  have i1 := T.inc hn le_rfl (hP.trans hs.1.le) (hs.2.le.trans hQ)
  have i2 := T.inc hn (show p.1 ≤ s+a by linarith [hs.1]) (show s+a ≤ q.1 by linarith) le_rfl
  linarith only [hgain,i1,i2,h4,hJ]

/-- First: a positive encounter along the reference null line suffices for a
robust gap even without radiality. Second: the exact gap threshold for the
radial pulse. Third: a center-to-center arrival bound attained for the entire
small and moderate amplitude range, including the flat control m=0.
No causal regularity beyond Trip, no source equation, energy condition,
flat-net axiom, or quantum scattering statement is part of this theorem. -/
theorem robust_delay :
    (∀ b : Pos → ℝ, Continuous b → (∀ p, 0 ≤ b p) →
      (∃ s ∈ Set.Ioo (100 : ℝ) 101, 0 < b (s, ![100-s,0,0])) →
      ∃ δ ∈ Set.Ioc (0 : ℝ) 1, Gap b δ δ) ∧
    ∀ (I f : ℝ → ℝ) (m : ℝ), Pulse I f → 0 ≤ m →
      (∀ δ ∈ Set.Ioc (0 : ℝ) 1, ∀ η ∈ Set.Icc (0 : ℝ) 1,
        Gap (beta I f m) δ η ↔ 2 * δ + η ≤ m) ∧
      (∀ t : ℝ, Reach (beta I f m) 0 P (t, Q.2) →
        120 + min m (Real.sqrt 978 - 20) ≤ t) ∧
      (m ≤ Real.sqrt 978 - 20 → Reach (beta I f m) 0 P (120 + m, Q.2)) := by
  refine ⟨fun _ hb hn hc => continuousGap hb hn hc, ?_⟩
  intro I f m H hm
  refine ⟨fun _ hd _ he => gapIff H hm hd he, arrival H hm, ?_⟩
  intro hms
  have hS := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 978)
  have hS0 := Real.sqrt_nonneg 978
  have hw := axis (m:=m) (a:=0) H le_rfl (le_refl 0) le_rfl zero_le_one
    (by simpa using hm) (by nlinarith) (show 101 ≤ 120 + m by linarith)
  rw [show 100 - (120+m) - 0 + (m-0) = -20 by ring, sub_zero] at hw
  exact hw

end
end Delay
