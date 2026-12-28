import Mathlib

open Set MeasureTheory
namespace Well31
private theorem solve (p k : ℝ → ℝ) (hp : Continuous p) (hk : Continuous k) :
    ∃ N : ℝ → ℝ, N 0 = 0 ∧ ∀ x, HasDerivAt N (k x - p x * N x) x := by
  let A (x : ℝ) := ∫ t in (0:ℝ)..x, p t
  have dA (x : ℝ) : HasDerivAt A (p x) x :=
    intervalIntegral.integral_hasDerivAt_right (hp.intervalIntegrable 0 x)
      (hp.stronglyMeasurableAtFilter _ _) hp.continuousAt
  have cA : Continuous A := continuous_iff_continuousAt.mpr fun x => (dA x).continuousAt
  let g (x : ℝ) := Real.exp (A x) * k x
  have cg : Continuous g := cA.rexp.mul hk
  let G (x : ℝ) := ∫ t in (0:ℝ)..x, g t
  have dG (x : ℝ) : HasDerivAt G (g x) x :=
    intervalIntegral.integral_hasDerivAt_right (cg.intervalIntegrable 0 x)
      (cg.stronglyMeasurableAtFilter _ _) cg.continuousAt
  refine ⟨fun x => Real.exp (-A x) * G x, by simp [G], fun x => ?_⟩
  apply (((dA x).neg.exp).fun_mul (dG x)).congr_deriv
  simp only [Pi.neg_apply, g, Real.exp_neg]
  field_simp
  ring

private theorem slope {g d : ℝ → ℝ} {l r : ℝ} (h : l < r)
    (dg : ∀ x, HasDerivAt g (d x) x) :
    ∃ c ∈ Ioo l r, g r - g l = d c * (r-l) := by
  obtain ⟨c,hc,eq⟩ := exists_hasDerivAt_eq_slope g d h
    (fun x _ => (dg x).continuousAt.continuousWithinAt) (fun x _ => dg x)
  exact ⟨c,hc,((eq_div_iff (by linarith : r-l ≠ 0)).mp eq).symm⟩

private theorem lower {N k p : ℝ → ℝ} {u : ℝ} (hu : 0 < u) (h0 : N 0 = 0)
    (hp : Continuous p) (hn : ∀ x ≥ 0, 0 ≤ p x)
    (hk : ∀ x ≥ 0, -u*x^2 ≤ k x)
    (hd : ∀ x, HasDerivAt N (k x - p x * N x) x) (x : ℝ) (hx : 0 ≤ x) :
    -u*x^3/3 ≤ N x := by
  let A (x : ℝ) := ∫ t in (0:ℝ)..x, p t
  have dA (t : ℝ) : HasDerivAt A (p t) t :=
    intervalIntegral.integral_hasDerivAt_right (hp.intervalIntegrable 0 t)
      (hp.stronglyMeasurableAtFilter _ _) hp.continuousAt
  have dc (t : ℝ) : HasDerivAt (fun y => u*y^3/3) (u*t^2) t := by
    apply ((((hasDerivAt_id' t).pow 3).const_mul u).div_const 3).congr_deriv
    ring
  rcases hx.eq_or_lt with rfl|h
  · simp [h0]
  obtain ⟨t,ht,he⟩ := slope h (fun s => (dA s).exp.fun_mul ((hd s).fun_add (dc s)))
  have hpos : 0 ≤ p t * (u*t^3/3) := mul_nonneg (hn t ht.1.le) (by have := ht.1; positivity)
  have hg : 0 ≤ Real.exp (A t) * (k t + u*t^2 + p t * (u*t^3/3)) * (x-0) :=
    mul_nonneg (mul_nonneg (Real.exp_pos _).le (by linarith only [hk t ht.1.le,hpos])) (by linarith)
  simp only [h0,zero_pow,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,mul_zero,zero_div,add_zero,sub_zero] at he
  apply le_of_sub_nonneg
  apply nonneg_of_mul_nonneg_right _ (Real.exp_pos (A x))
  linarith only [he,hg]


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
  intro u hu L hL
  obtain ⟨up,us⟩ := hu
  let B := 8*L/u
  have bp : 0 < B := by unfold B; positivity
  have tiny : Continuous (fun t : ℝ => C*t^2 + W t * B^2) := by fun_prop
  obtain ⟨δ,hδ,ball⟩ := Metric.continuousAt_iff.mp (tiny.continuousAt (x := 0))
    (u/256) (by positivity)
  let z := min u (δ/2)
  have zp : 0 < z := by unfold z; positivity
  have zu : z ≤ u := min_le_left _ _
  have z1 : z ≤ 1 := by linarith
  obtain ⟨a,ha,hm⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr zp.le) cw.continuousOn
  have wa : 0 < W a := lt_of_lt_of_le (wp z ⟨zp,z1⟩) (hm (right_mem_Icc.mpr zp.le))
  have ap : 0 < a := ha.1.lt_of_ne (by intro h; rw [← h,w0] at wa; exact lt_irrefl _ wa)
  have ai : a ∈ Ioc (0:ℝ) 1 := ⟨ap,ha.2.trans z1⟩
  have hb := ball (x := a) (by
    rw [Real.dist_eq,sub_zero,abs_of_pos ap]
    linarith only [ha.2,show z ≤ δ/2 from min_le_right _ _,hδ])
  simp only [Real.dist_eq,w0,zero_pow,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,mul_zero,
    zero_mul,add_zero,sub_zero] at hb
  have cpos : 0 ≤ C*a^2 := (hk a ai 0).1.trans (hk a ai 0).2
  have hsmall := (abs_lt.mp hb).2
  have kb : C*a^2 ≤ u/256 := by linarith only [hsmall,mul_nonneg wa.le (sq_nonneg B)]
  let R := Real.sqrt (u / W a)
  have rr : R^2*W a = u := by rw [show R^2 = u/W a from Real.sq_sqrt (by positivity)]; field_simp
  have br : B < R := Real.lt_sqrt_of_sq_lt ((lt_div_iff₀ wa).mpr (by linarith only [cpos,hsmall,up]))
  have big : 8*L < R*u := (div_lt_iff₀ up).mp br
  have rp := bp.trans br
  let p (x : ℝ) := 2*x*K a x
  let k (x : ℝ) := x^2*(K a x - R^2*W (a*f x))
  have ca := ck a ai
  have cp : Continuous p := by unfold p; fun_prop
  have cv : Continuous k := by unfold k; fun_prop
  obtain ⟨N,h0,hd⟩ := solve p k cp cv
  have hW (x : ℝ) : 0 ≤ R^2*W (a*f x) ∧ R^2*W (a*f x) ≤ u := by
    have hax := mul_nonneg ap.le (hf x).1
    have haz := (mul_le_of_le_one_right ap.le (hf x).2).trans ha.2
    have lw : 0 ≤ W (a*f x) := by
      rcases hax.eq_or_lt with eq|lt
      · rw [← eq,w0]
      exact (wp _ ⟨lt,haz.trans z1⟩).le
    exact ⟨mul_nonneg (sq_nonneg _) lw,
      (mul_le_mul_of_nonneg_left (hm (show a*f x ∈ Icc 0 z from ⟨hax,haz⟩)) (sq_nonneg R)).trans rr.le⟩
  have lo (x : ℝ) (hx : 0 ≤ x) := lower up h0 cp
    (fun t ht => mul_nonneg (by positivity) (hk a ai t).1)
    (fun t _ => show -u*t^2 ≤ k t by
      unfold k; rw [mul_comm (-u)]; exact mul_le_mul_of_nonneg_left
        (by linarith only [(hW t).2,(hk a ai t).1]) (sq_nonneg t)) hd x hx
  have core (x : ℝ) (hx : x ∈ Icc (0:ℝ) 1) : N x = -u*x^3/3 := by
    rcases hx.1.eq_or_lt with rfl|lt
    · simp [h0]
    have dc (t : ℝ) : HasDerivAt (fun y => u*y^3/3) (u*t^2) t := by
      apply ((((hasDerivAt_id' t).pow 3).const_mul u).div_const 3).congr_deriv
      ring
    obtain ⟨t,ht,eq⟩ := slope lt (fun s => (hd s).fun_add (dc s))
    have t1 := ht.2.le.trans hx.2
    simp only [k,p,kflat a ai t (.inl t1),fin t t1,mul_one,rr,h0] at eq
    linarith only [eq]
  have shell (x : ℝ) (hx : x ∈ Icc (1:ℝ) 2) : N x ≤ -u/4 := by
    have c1 := core 1 ⟨zero_le_one,le_rfl⟩
    rcases hx.1.eq_or_lt with rfl|lt
    · linarith
    obtain ⟨t,ht,eq⟩ := slope lt hd
    have tp : 0 ≤ t := by linarith only [ht.1]
    have t2 := ht.2.le.trans hx.2
    have nlo : -1 ≤ N t := by
      have cub : t^3 ≤ (2:ℝ)^3 := by gcongr
      linarith only [lo t tp,mul_le_mul_of_nonneg_left cub up.le,us]
    have htK := (hk a ai t).1
    have rate : k t - p t * N t ≤ u/12 := by
      unfold k p
      have sum : t^2+2*t ≤ 8 := by nlinarith [sq_nonneg t]
      linarith only [mul_le_mul_of_nonneg_right sum htK,(hk a ai t).2,kb,
        mul_nonneg (sq_nonneg t) (hW t).1,
        mul_le_mul_of_nonneg_left nlo (show 0 ≤ 2*t*K a t by positivity),up]
    linarith only [eq,c1,mul_le_mul_of_nonneg_right rate (sub_nonneg.mpr lt.le),
      mul_le_mul_of_nonneg_left hx.2 up.le]
  have tail (x : ℝ) (hx : 2 ≤ x) : N x = N 2 := by
    rcases hx.eq_or_lt with rfl|lt
    · rfl
    obtain ⟨t,ht,eq⟩ := slope lt hd
    simpa [p,k,kflat a ai t (.inr ht.1.le),fout t ht.1.le,w0,sub_eq_zero] using eq
  have weak (x : ℝ) (hx : 0 ≤ x) (h2 : x ≤ 2) : -(2*u)*x ≤ N x := by
    have sq : x^2 ≤ (2:ℝ)^2 := by gcongr
    linarith only [lo x hx,mul_le_mul_of_nonneg_right sq (mul_nonneg up.le hx),mul_nonneg up.le hx]
  have n2 := shell 2 ⟨by norm_num,le_rfl⟩
  refine ⟨a,R,N,⟨ap,ha.2.trans zu⟩,?_,hd,core,?_,tail,?_⟩
  · linarith only [big,mul_le_mul_of_nonneg_left us rp.le,hL]
  · intro x hx
    rcases le_total x 2 with h|h
    · refine ⟨weak x hx h,?_⟩
      rcases le_total x 1 with h1|h1
      · rw [core x ⟨hx,h1⟩]; exact div_nonpos_of_nonpos_of_nonneg
          (mul_nonpos_of_nonpos_of_nonneg (by linarith) (by positivity)) (by norm_num)
      linarith only [shell x ⟨h1,h⟩,up]
    rw [tail x h]
    exact ⟨by linarith only [weak 2 (by norm_num) le_rfl,mul_le_mul_of_nonneg_left h up.le],
      by linarith only [n2,up]⟩
  · linarith only [big,mul_le_mul_of_nonneg_left n2 rp.le,hL]

end Well31
