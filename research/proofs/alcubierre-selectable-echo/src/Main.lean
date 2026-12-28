import Mathlib

open Real Set Filter Topology
noncomputable section
namespace Echo31

abbrev Event := ℝ × ℝ × ℝ × ℝ
def A (t : ℝ) : Event := (t,0,0,0)
def B (t : ℝ) : Event := (t,4,0,0)
def S (t : ℝ) := smoothTransition (t-1)
def mask (x y z : ℝ) := smoothTransition (2 - ((x-2)^2 + y^2 + z^2))
def shift (d t x y z : ℝ) := d * deriv S t * mask x y z
-- Squared norm in j of the tangent (1,v,w,r).
def normJ (d t x y z v w r : ℝ) := -1 + (v-shift d t x y z)^2 + w^2 + r^2

def Arc (d : ℝ) (nullOnly : Bool) (p q : Event) : Prop :=
  p.1 < q.1 ∧ ∃ x y z : ℝ → ℝ,
    p = (p.1,x p.1,y p.1,z p.1) ∧ q = (q.1,x q.1,y q.1,z q.1) ∧
    ContinuousOn x (Icc p.1 q.1) ∧ ContinuousOn y (Icc p.1 q.1) ∧ ContinuousOn z (Icc p.1 q.1) ∧
    ∀ t ∈ Ioo p.1 q.1, ∃ v w r : ℝ,
      HasDerivAt x v t ∧ HasDerivAt y w t ∧ HasDerivAt z r t ∧
      let n := normJ d t (x t) (y t) (z t) v w r
      n ≤ 0 ∧ (nullOnly = true → n = 0)

def Earliest (d arrival echo : ℝ) : Prop :=
  Arc d true (A 0) (B arrival) ∧ Arc d true (B arrival) (A echo) ∧
  (∀ s, Relation.TransGen (Arc d false) (A 0) (B s) → arrival ≤ s) ∧
  (∀ s t, Relation.TransGen (Arc d false) (A 0) (B s) →
    Relation.TransGen (Arc d false) (B s) (A t) → echo ≤ t)

private theorem ds (t : ℝ) : HasDerivAt S (deriv S t) t := by
  have h : Differentiable ℝ smoothTransition :=
    (smoothTransition.contDiff (n := 1)).differentiable (by simp)
  exact (h.comp (differentiable_id.sub_const 1) t).hasDerivAt

private theorem off {t : ℝ} (ht : t < 1 ∨ 2 < t) : deriv S t = 0 := by
  rcases ht with h|h
  · have he : S =ᶠ[𝓝 t] fun _ => (0:ℝ) := by
      filter_upwards [eventually_lt_nhds h] with s hs
      exact smoothTransition.zero_of_nonpos (by linarith : s-1 ≤ 0)
    exact ((hasDerivAt_const t (0:ℝ)).congr_of_eventuallyEq he).deriv
  · have he : S =ᶠ[𝓝 t] fun _ => (1:ℝ) := by
      filter_upwards [eventually_gt_nhds h] with s hs
      exact smoothTransition.one_of_one_le (by linarith : 1 ≤ s-1)
    exact ((hasDerivAt_const t (1:ℝ)).congr_of_eventuallyEq he).deriv

private theorem bound {d : ℝ} (hd : 0 ≤ d) {p q : Event} (h : Arc d false p q) :
    q.2.1 - p.2.1 ≤ q.1 - p.1 + d * (S q.1 - S p.1) ∧ p.2.1 - q.2.1 ≤ q.1-p.1 := by
  obtain ⟨lt,x,y,z,hp,hq,cx,_,_,hc⟩ := h
  have xp : p.2.1 = x p.1 := congrArg (fun e : Event => e.2.1) hp
  have xq : q.2.1 = x q.1 := congrArg (fun e : Event => e.2.1) hq
  rw [xp,xq]
  have speed (t : ℝ) (ht : t ∈ Ioo p.1 q.1) :
      ∃ v, HasDerivAt x v t ∧ v ≤ 1+d*deriv S t ∧ -1 ≤ v := by
    obtain ⟨v,w,r,dx,_,_,hca,_⟩ := hc t ht
    have sm : Monotone S := fun a b hab => smoothTransition.monotone (sub_le_sub_right hab 1)
    have hp' := mul_nonneg hd (sm.deriv_nonneg (x := t))
    have low : 0 ≤ shift d t (x t) (y t) (z t) := mul_nonneg hp' (smoothTransition.nonneg _)
    have up : shift d t (x t) (y t) (z t) ≤ d*deriv S t :=
      mul_le_of_le_one_right hp' (smoothTransition.le_one _)
    unfold normJ at hca
    have sq : (v-shift d t (x t) (y t) (z t))^2 ≤ 1 := by
      linarith only [hca,sq_nonneg w,sq_nonneg r]
    refine ⟨v,dx,?_,?_⟩
    · nlinarith only [sq,up,sq_nonneg (v-shift d t (x t) (y t) (z t)-1)]
    · nlinarith only [sq,low,sq_nonneg (v-shift d t (x t) (y t) (z t)+1)]
  have dd : DifferentiableOn ℝ x (Ioo p.1 q.1) := by
    intro t ht
    obtain ⟨_,hv,_⟩ := speed t ht
    exact hv.differentiableAt.differentiableWithinAt
  have cd : Differentiable ℝ S := fun t => (ds t).differentiableAt
  constructor
  · obtain ⟨c,hc',he⟩ := exists_deriv_eq_slope (fun t => x t - d*S t) lt
      (cx.sub (continuousOn_const.mul cd.continuous.continuousOn))
      (dd.sub (cd.const_mul d).differentiableOn)
    obtain ⟨v,hv,up,_⟩ := speed c hc'
    rw [(hv.fun_sub ((ds c).const_mul d)).deriv] at he
    linarith only [(eq_div_iff (sub_pos.mpr lt).ne').mp he,
      mul_le_mul_of_nonneg_right up (sub_nonneg.mpr lt.le)]
  · obtain ⟨c,hc',he⟩ := exists_deriv_eq_slope x lt cx dd
    obtain ⟨v,hv,_,lo⟩ := speed c hc'
    rw [hv.deriv] at he
    linarith only [(eq_div_iff (sub_pos.mpr lt).ne').mp he,
      mul_le_mul_of_nonneg_right lo (sub_nonneg.mpr lt.le)]

private theorem chain {d : ℝ} (hd : 0 ≤ d) {p q : Event}
    (h : Relation.TransGen (Arc d false) p q) :
    q.2.1 - p.2.1 ≤ q.1 - p.1 + d * (S q.1 - S p.1) ∧ p.2.1 - q.2.1 ≤ q.1-p.1 := by
  induction h with
  | single a => exact bound hd a
  | tail _ a ih =>
    obtain ⟨h1,h2⟩ := bound hd a
    constructor <;> linarith only [ih.1,ih.2,h1,h2]

private theorem sharp {d : ℝ} (hd : 0 ≤ d) (hu : d ≤ 1/2) : Earliest d (4-d) (8-d) := by
  have s0 : S 0 = 0 := smoothTransition.zero_of_nonpos (by norm_num : (0:ℝ)-1 ≤ 0)
  have s4 : S (4-d) = 1 := smoothTransition.one_of_one_le (by linarith : 1 ≤ 4-d-1)
  have arrival (s : ℝ) (h : Relation.TransGen (Arc d false) (A 0) (B s)) : 4-d ≤ s := by
    have he := (chain hd h).1
    change 4 - (0:ℝ) ≤ s - 0 + d * (S s - S 0) at he
    rw [s0] at he
    linarith only [he,mul_le_of_le_one_right hd (show S s ≤ 1 from smoothTransition.le_one _)]
  refine ⟨?_,?_,arrival,?_⟩
  · have cs : Continuous S := continuous_iff_continuousAt.mpr fun t => (ds t).continuousAt
    refine ⟨show (0:ℝ) < 4-d by linarith, fun t => t+d*S t,fun _ => 0,fun _ => 0,
      by simp [A,s0],by simp [B,s4],(continuous_id.add (cs.const_mul d)).continuousOn,
      continuousOn_const,continuousOn_const,?_⟩
    intro t _
    have sh : shift d t (t+d*S t) 0 0 = d * deriv S t := by
      rcases lt_or_ge t 1 with lo|lo
      · simp [shift,off (Or.inl lo)]
      rcases lt_or_ge 2 t with hi|hi
      · simp [shift,off (Or.inr hi)]
      have dl := mul_nonneg hd (show 0 ≤ S t from smoothTransition.nonneg _)
      have du := mul_le_of_le_one_right hd (show S t ≤ 1 from smoothTransition.le_one _)
      have hm : mask (t+d*S t) 0 0 = 1 := by
        apply smoothTransition.one_of_one_le
        nlinarith only [mul_nonneg (show 0 ≤ t+d*S t-1 by linarith) (show 0 ≤ 3-(t+d*S t) by linarith)]
      rw [shift,hm,mul_one]
    refine ⟨1+d*deriv S t,0,0,(hasDerivAt_id' t).fun_add ((ds t).const_mul d),
      hasDerivAt_const t _,hasDerivAt_const t _,?_⟩
    norm_num [normJ,sh]
  · refine ⟨show 4-d < 8-d by linarith,fun t => 8-d-t,fun _ => 0,fun _ => 0,
      by simp [B]; ring,by simp [A],(continuous_const.sub continuous_id).continuousOn,
      continuousOn_const,continuousOn_const,?_⟩
    intro t ht
    have gt : 4-d < t := ht.1
    have he := off (Or.inr (show 2 < t by linarith))
    refine ⟨-1,0,0,(hasDerivAt_id' t).const_sub (8-d),hasDerivAt_const t _,hasDerivAt_const t _,?_⟩
    norm_num [normJ,shift,he]
  · intro s t ha hb
    have he := (chain hd hb).2
    change 4 - (0:ℝ) ≤ t-s at he
    linarith only [he,arrival s ha]

theorem clock_gain : Earliest 0 4 8 ∧
    ∀ d ∈ Ioc (0:ℝ) (1/2), Earliest d (4-d) (8-d) ∧ 8-d < 8 ∧
      (∀ t, normJ d t 0 0 0 0 0 0 = -1 ∧ normJ d t 4 0 0 0 0 0 = -1) ∧
      (∀ t x y z, t < 1 ∨ 2 < t ∨ 2 ≤ (x-2)^2+y^2+z^2 → shift d t x y z = 0) := by
  refine ⟨by simpa using sharp (d:=0) le_rfl (by norm_num),?_⟩
  intro d hd
  refine ⟨sharp hd.1.le hd.2,by linarith [hd.1],?_,?_⟩
  · intro t
    have h0 : mask 0 0 0 = 0 := smoothTransition.zero_of_nonpos (by norm_num)
    have h4 : mask 4 0 0 = 0 := smoothTransition.zero_of_nonpos (by norm_num)
    norm_num [normJ,shift,h0,h4]
  · intro t x y z ht
    rcases ht with h|h|h
    · simp [shift,off (Or.inl h)]
    · simp [shift,off (Or.inr h)]
    have hz : mask x y z = 0 := smoothTransition.zero_of_nonpos (sub_nonpos.mpr h)
    simp [shift,hz]

end Echo31
end
