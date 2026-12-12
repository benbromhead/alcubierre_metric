import Lemmas.ExactStar
import Mathlib.Analysis.ODE.ExistUnique
open Set Filter MeasureTheory FiniteMatterClock ShellCalc ShellTensor
open scoped BigOperators Interval ContDiff Topology
noncomputable section
namespace ShellMarked
private theorem hp (r : ℝ) : 0 < starU r := lt_of_lt_of_le zero_lt_one (shellProfile.2.1 _)
private theorem radAx (t r : ℝ) (h : 0 ≤ r) : rad (axis t r) = r := by simp [rad,axis,Fin.sum_univ_three,Real.sqrt_sq h]
private theorem axVel {t r : ℝ → ℝ} {s v w : ℝ} (ht : HasDerivAt t v s) (hr : HasDerivAt r w s) : vel (fun a => axis (t a) (r a)) s = axis v w := by ext i; fin_cases i <;> simp [vel,axis,ht.deriv,hr.deriv]
private theorem axSmooth {t r : ℝ → ℝ} {n : ℕ∞ω} (ht : ContDiff ℝ n t) (hr : ContDiff ℝ n r) : ContDiff ℝ n (fun s => axis (t s) (r s)) := by rw [contDiff_pi]; intro i; fin_cases i <;> simp [axis] <;> first | exact ht | exact hr | exact contDiff_const
private theorem dotAx (t r v w v' w' : ℝ) (h : 0 ≤ r) : dotG starU (axis t r) (axis v w) (axis v' w') = -1 / (starU r)^2*v*v' + (starU r)^2*w*w' := by simp [dotG,g,axis,Fin.sum_univ_four,rad,Fin.sum_univ_three,Real.sqrt_sq h] <;> rfl
private def line (x : X) (i : I) (s : ℝ) := x + s • basis i
@[simp] private theorem line0 (x : X) (i : I) : line x i 0 = x := by simp [line]
private theorem lineCont (x : X) (i : I) : Continuous (line x i) := continuous_const.add (continuous_id.smul continuous_const)
private theorem coord (x : X) (i j : I) : HasDerivAt (fun s => line x i s j) (basis i j) 0 := by
  simpa [line] using (((hasDerivAt_id (0:ℝ)).mul_const (basis i j)).const_add (x j))
private theorem rDer (x : X) (i : Fin 3) (h : 0 < rad x) : HasDerivAt (fun s => rad (line x i.succ s)) (x i.succ / rad x) 0 := by
  have hS := HasDerivAt.fun_sum (u := (Finset.univ : Finset (Fin 3))) (fun j _ => (coord x i.succ j.succ).pow 2)
  have hP : 0 < ∑ j : Fin 3, x j.succ ^ 2 := Real.sqrt_pos.mp h
  have hT := hS.sqrt (by simpa using hP.ne')
  convert hT using 1 <;> simp [basis, mul_ite, rad, Pi.pow_apply] <;> ring
private theorem Bcore (x : X) (h : rad x < 1) (i : I) : B i x = 0 := by
  have hh : ∀ᶠ y in 𝓝 x, rad y < 1 := radCont.continuousAt.eventually_lt continuousAt_const h
  apply HasDerivAt.deriv; apply (hasDerivAt_const 0 (starU 0)).congr_of_eventuallyEq
  exact ((show Tendsto (line x i) (𝓝 0) (𝓝 x) by simpa using (lineCont x i).tendsto 0).eventually hh).mono fun t ht => shellProfile.2.2.2.2.1 _ ht.le
private theorem Bax (t r : ℝ) (hr : 0 ≤ r) (i : Fin 3) : B i.succ (axis t r) = if i = 0 then deriv starU r else 0 := by
  rcases hr.eq_or_lt with h|h
  · subst r; rw [Bcore _ (by rw [radAx _ _ le_rfl]; norm_num)]; simp [(U_der 0).deriv,H]
  · have hR := rDer (axis t r) i (by simpa [radAx _ _ h.le] using h)
    have hd := ((shellProfile.1.differentiable (by simp) (rad (line (axis t r) i.succ 0))).hasDerivAt.comp 0 hR).deriv
    change deriv _ 0 = _; refine hd.trans ?_; rw [line0,radAx _ _ h.le]; fin_cases i <;> simp [axis,h.ne']
private theorem contract (t r v w v' w' : ℝ) (h : 0 ≤ r) (a : I) : (∑ b, ∑ c, conn starU (axis t r) a b c * axis v w b * axis v' w' c) = axis (-(deriv starU r) / starU r * (v*w' + w*v')) (-(deriv starU r) / (starU r)^5*v*v' + deriv starU r / starU r*w*w') a := by
  have b1 : B 1 (axis t r) = deriv starU r := Bax t r h 0
  have b2 : B 2 (axis t r) = 0 := Bax t r h 1
  have b3 : B 3 (axis t r) = 0 := Bax t r h 2
  have hu : U (axis t r) = starU r := congrArg starU (radAx t r h)
  fin_cases a <;> simp [connC,C,M,Fin.sum_univ_four,axis,show B 1 ![t,r,0,0] = _ from b1,show B 2 ![t,r,0,0] = 0 from b2,show B 3 ![t,r,0,0] = 0 from b3,show U ![t,r,0,0] = _ from hu] <;> ring
private theorem surveyInv : ∃ q : ℝ ≃o ℝ, (∀ r, q (surveyLength starU r) = r) ∧ (∀ s, HasDerivAt q (1/starU (q s)) s) ∧ ContDiff ℝ 2 q := by
  let S := surveyLength starU
  have dS (r : ℝ) : HasDerivAt S (starU r) r := (shellProfile.1.continuous.integral_hasStrictDerivAt 0 r).hasDerivAt
  have mono : StrictMono S := strictMono_of_deriv_pos fun x => (dS x).deriv ▸ hp x
  have bound (x y : ℝ) (h : x ≤ y) : y-x ≤ S y-S x := by
    have e := intervalIntegral.integral_add_adjacent_intervals (shellProfile.1.continuous.intervalIntegrable (μ := volume) 0 x) (shellProfile.1.continuous.intervalIntegrable x y)
    have f := intervalIntegral.integral_mono_on h (continuous_const.intervalIntegrable (μ := volume) x y) (shellProfile.1.continuous.intervalIntegrable x y) (fun z _ => shellProfile.2.1 z)
    simp only [intervalIntegral.integral_const,smul_eq_mul,mul_one] at f; dsimp [S,surveyLength]; linarith
  have z : S 0 = 0 := by simp [S,surveyLength]
  have surj : Function.Surjective S := by
    intro y; have h := abs_nonneg y
    obtain ⟨x,_,e⟩ := intermediate_value_Icc (show -|y| ≤ |y| by linarith) ((continuous_iff_continuousAt.mpr fun x => (dS x).continuousAt).continuousOn) (show y ∈ Icc (S (-|y|)) (S |y|) from ⟨by linarith [bound (-|y|) 0 (by linarith),neg_abs_le y],by linarith [bound 0 |y| h,le_abs_self y]⟩)
    exact ⟨x,e⟩
  let e := mono.orderIsoOfSurjective S surj
  let q := e.symm
  have hq (s : ℝ) : HasDerivAt q (1/starU (q s)) s := by simpa [one_div] using (HasDerivAt.of_local_left_inverse (f := S) q.continuous.continuousAt (dS (q s)) (hp _).ne' (Eventually.of_forall fun y => e.apply_symm_apply y))
  have eqd : deriv q = fun s => 1/starU (q s) := funext fun s => (hq s).deriv
  have diff : Differentiable ℝ q := fun s => (hq s).differentiableAt
  have c1 : ContDiff ℝ 1 q := contDiff_one_iff_deriv.mpr ⟨diff,eqd ▸ continuous_const.div (shellProfile.1.continuous.comp q.continuous) (fun s => (hp _).ne')⟩
  refine ⟨q,e.symm_apply_apply,hq,(contDiff_succ_iff_deriv (n := (1:ℕ∞ω))).mpr ⟨diff,by simp,?_⟩⟩
  rw [eqd]; exact contDiff_const.div ((shellProfile.1.of_le (by simp)).comp c1) (fun s => (hp _).ne')
private theorem emitter (R : ℝ) (hR : 2 < R) : ∃ (e : ℝ → X) (ε : ℝ), 0 < ε ∧ e 0 = axis 0 R ∧ vel e 0 = axis (starU R) 0 ∧ ContDiffOn ℝ 2 e (Ioo (-ε) ε) ∧ ∀ s ∈ Ioo (-ε) ε, geodAt starU e s ∧ dotG starU (e s) (vel e s) (vel e s) = -1 ∧ 0 < vel e s 0 := by
  let G (p : ℝ × ℝ × ℝ) : ℝ × ℝ × ℝ := (starU p.2.1 * Real.cosh p.2.2, Real.sinh p.2.2 / starU p.2.1, deriv starU p.2.1 * Real.cosh p.2.2 / (starU p.2.1)^2)
  have cU : ContDiff ℝ 1 starU := shellProfile.1.of_le (by simp)
  have cD : ContDiff ℝ 1 (deriv starU) := (contDiff_infty_iff_deriv.mp shellProfile.1).2.of_le (by simp)
  have cg : ContDiff ℝ 1 G := by
    dsimp [G]; apply ContDiff.prodMk; · fun_prop
    apply ContDiff.prodMk <;> apply ContDiff.div <;> first | fun_prop | exact fun p => (hp _).ne' | exact fun p => pow_ne_zero _ (hp _).ne'
  obtain ⟨p,p0,δ,hδ,hd⟩ := (cg.contDiffAt (x := ((0,R,0) : ℝ × ℝ × ℝ))).exists_forall_mem_closedBall_exists_eq_forall_mem_Ioo_hasDerivAt₀ 0
  simp only [zero_sub,zero_add] at hd
  have hz : (0:ℝ) ∈ Ioo (-δ) δ := ⟨by linarith,hδ⟩
  have pos : ∀ᶠ s in 𝓝 (0:ℝ), 0 < (p s).2.1 := ((hd 0 hz).continuousAt.snd.fst).eventually (lt_mem_nhds (by change 0 < (p 0).2.1; rw [p0]; dsimp; linarith))
  obtain ⟨η,hη,hpos⟩ := Metric.eventually_nhds_iff.mp pos
  let ε := min δ η
  have hε : 0 < ε := lt_min hδ hη
  let S := Ioo (-ε) ε
  have sub (s : ℝ) (hs : s ∈ S) : s ∈ Ioo (-δ) δ := ⟨lt_of_le_of_lt (neg_le_neg (min_le_left ..)) hs.1,lt_of_lt_of_le hs.2 (min_le_left ..)⟩
  have hr (s : ℝ) (hs : s ∈ S) : 0 ≤ (p s).2.1 := (hpos (by rw [Real.dist_eq,sub_zero,abs_lt]; exact ⟨lt_of_le_of_lt (neg_le_neg (min_le_right ..)) hs.1,lt_of_lt_of_le hs.2 (min_le_right ..)⟩)).le
  have h (s : ℝ) (hs : s ∈ S) := hd s (sub s hs)
  have dp : DifferentiableOn ℝ p S := fun s hs => (h s hs).differentiableAt.differentiableWithinAt
  have cp1 : ContDiffOn ℝ 1 p S := (contDiffOn_succ_iff_deriv_of_isOpen (n := (0:ℕ∞ω)) isOpen_Ioo).mpr ⟨dp,by simp, (contDiffOn_zero.mpr (cg.continuous.comp_continuousOn dp.continuousOn)).congr fun s hs => (h s hs).deriv⟩
  have cp2 : ContDiffOn ℝ 2 p S := (contDiffOn_succ_iff_deriv_of_isOpen (n := (1:ℕ∞ω)) isOpen_Ioo).mpr ⟨dp,by simp, (cg.comp_contDiffOn cp1).congr fun s hs => (h s hs).deriv⟩
  let t (s : ℝ) := (p s).1
  let r (s : ℝ) := (p s).2.1
  let z (s : ℝ) := (p s).2.2
  let v (s : ℝ) := starU (r s) * Real.cosh (z s)
  let w (s : ℝ) := Real.sinh (z s) / starU (r s)
  let k (s : ℝ) := deriv starU (r s) * Real.cosh (z s) / (starU (r s))^2
  have dt (s : ℝ) (hs : s ∈ S) : HasDerivAt t (v s) s := (hasFDerivAt_fst (𝕜 := ℝ) (p := p s)).comp_hasDerivAt s (h s hs)
  have dp2 (s : ℝ) (hs : s ∈ S) : HasDerivAt (fun y => (p y).2) ((G (p s)).2) s := (hasFDerivAt_snd (𝕜 := ℝ) (p := p s)).comp_hasDerivAt s (h s hs)
  have dr (s : ℝ) (hs : s ∈ S) : HasDerivAt r (w s) s := (hasFDerivAt_fst (𝕜 := ℝ) (p := (p s).2)).comp_hasDerivAt (f := fun y => (p y).2) s (dp2 s hs)
  have dz (s : ℝ) (hs : s ∈ S) : HasDerivAt z (k s) s := (hasFDerivAt_snd (𝕜 := ℝ) (p := (p s).2)).comp_hasDerivAt (f := fun y => (p y).2) s (dp2 s hs)
  let e (s : ℝ) := axis (t s) (r s)
  have hv (s : ℝ) (hs : s ∈ S) : vel e s = axis (v s) (w s) := axVel (dt s hs) (dr s hs)
  have h0 : (0:ℝ) ∈ S := ⟨by linarith,hε⟩
  refine ⟨e,ε,hε,by simp [e,t,r,p0],by rw [hv 0 h0]; simp [v,w,r,z,p0],?_,?_⟩
  · rw [contDiffOn_pi]; intro i; fin_cases i <;> simp [e,axis,t,r] <;> first | exact cp2.fst | exact cp2.snd.fst | exact contDiffOn_const
  · intro s hs
    have dU := ((shellProfile.1.differentiable (by simp) (r s)).hasDerivAt.comp s (dr s hs))
    have dv := dU.mul ((Real.hasDerivAt_cosh _).comp s (dz s hs))
    have dw := (((Real.hasDerivAt_sinh _).comp s (dz s hs)).div dU (hp (r s)).ne')
    have near : ∀ᶠ y in 𝓝 s, y ∈ S := isOpen_Ioo.mem_nhds hs
    have HH (a : I) : deriv (fun y => vel e y a) s = deriv (fun y => axis (v y) (w y) a) s := Filter.EventuallyEq.deriv_eq (f₁ := fun y => vel e y a) (f := fun y => axis (v y) (w y) a) (near.mono fun y hy => congrFun (hv y hy) a)
    have dV : deriv v s = deriv starU (r s) * w s * Real.cosh (z s) + starU (r s) * (Real.sinh (z s) * k s) := dv.deriv
    have dW : deriv w s = ((Real.cosh (z s)*k s) * starU (r s) - Real.sinh (z s) * (deriv starU (r s)*w s)) / (starU (r s))^2 := dw.deriv
    refine ⟨?_,?_,?_⟩
    · intro a; change deriv _ s + _ = 0; rw [HH,hv s hs,show e s = axis (t s) (r s) from rfl,contract _ _ _ _ _ _ (hr s hs)]; fin_cases a <;> simp [axis,dV,dW] <;> dsimp only [v,w,k,r,z] <;> field_simp [(hp (p s).2.1).ne'] <;> ring
    · rw [hv s hs]; change dotG starU (axis (t s) (r s)) _ _ = _; rw [dotAx _ _ _ _ _ _ (hr s hs)]; dsimp [v,w]; calc _ = -(Real.cosh (z s))^2 + (Real.sinh (z s))^2 := by dsimp only [r,z]; field_simp [(hp (p s).2.1).ne'] <;> ring
                                                                                           _ = -1 := by linarith [Real.cosh_sq_sub_sinh_sq (z s)]
    · rw [hv s hs]; exact mul_pos (hp _) (Real.cosh_pos _)
end ShellMarked
open ShellMarked
theorem markedStar (R : ℝ) (hR : 2 < R) : MarkedExperiment starU (surveyLength starU R) R := by
  obtain ⟨q,inv,dq,cq⟩ := surveyInv
  let L := surveyLength starU R
  have q0 : q 0 = 0 := by simpa [surveyLength] using inv 0
  have qL : q L = R := inv R
  have hq (s : ℝ) (hs : s ∈ Icc 0 L) : 0 ≤ q s := q0 ▸ q.monotone hs.1
  let σ (s : ℝ) := axis 0 (q s)
  let V (s : ℝ) := axis (starU (q s)) 0
  let w (s : ℝ) := 1 / starU (q s)
  have ds (s : ℝ) : vel σ s = axis 0 (w s) := axVel (hasDerivAt_const s 0) (dq s)
  have c (s : ℝ) : vel (clock starU) s = axis (starU 0) 0 := axVel (by simpa only [one_mul,id_eq] using (hasDerivAt_id s).mul_const (starU 0)) (hasDerivAt_const s 0)
  have dU (s : ℝ) : HasDerivAt (fun y => starU (q y)) (deriv starU (q s)*w s) s := (shellProfile.1.differentiable (by simp) (q s)).hasDerivAt.comp s (dq s)
  have dw (s : ℝ) : deriv w s = -(deriv starU (q s)*w s) / (starU (q s))^2 := ((hasDerivAt_const s (1:ℝ)).div (dU s) (hp _).ne').deriv.trans (by simp)
  have dV (s : ℝ) : vel V s = axis (deriv starU (q s)*w s) 0 := axVel (dU s) (hasDerivAt_const s 0)
  have uc : deriv starU 0 = 0 := by simp [(U_der 0).deriv,H]
  obtain ⟨e,ε,hε,e0,ev,ce,ge⟩ := emitter R hR
  refine ⟨axSmooth (contDiff_id.mul contDiff_const) contDiff_const,?_,σ,V,e,ε,hε,axSmooth contDiff_const cq,axSmooth ((shellProfile.1.of_le (by simp)).comp (cq.of_le (by norm_num))) contDiff_const,?_,?_,?_,?_,?_,?_,?_,?_,?_,ce,ge⟩
  · intro s; constructor
    · intro a; simp only [c,clock,contract _ _ _ _ _ _ (le_refl (0:ℝ)),uc]; fin_cases a <;> simp [axis]
    · rw [c]; change dotG starU (axis _ 0) _ _ = _; rw [dotAx _ _ _ _ _ _ le_rfl]; field_simp [(hp 0).ne'] <;> ring
  · simp [σ,clock,q0]
  · simp [σ,qL,L] at * <;> rfl
  · rw [ds]; simp [w,q0]
  · rw [ds,c]; change dotG starU (axis 0 _) _ _ = 0; rw [dotAx _ _ _ _ _ _ (by rw [q0])]; ring
  · intro s hs; constructor
    · intro a; simp only [ds,σ,contract _ _ _ _ _ _ (hq s hs)]; fin_cases a <;> simp [axis,dw] <;> dsimp only [w] <;> field_simp [(hp _).ne'] <;> ring
    · rw [ds]; change dotG starU (axis 0 _) _ _ = _; rw [dotAx _ _ _ _ _ _ (hq s hs)]; dsimp only [w]; field_simp [(hp _).ne'] <;> ring
  · rw [c]; simp [V,q0]
  · intro s hs a; rw [dV,ds]; change _ + (∑ b, ∑ c, conn starU (axis 0 (q s)) a b c * _ * axis (starU (q s)) 0 c) = 0; rw [contract _ _ _ _ _ _ (hq s hs)]; fin_cases a <;> simp [axis,w] <;> field_simp [(hp _).ne'] <;> ring
  · simpa only [σ,inv] using e0
  · simpa only [V,inv] using ev
end
