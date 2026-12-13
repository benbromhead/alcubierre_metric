import Mathlib
open Filter Set MeasureTheory Topology
noncomputable section
namespace Slice
abbrev E := EuclideanSpace ℝ (Fin 3)
def div3 (g : E → E) (x : E) := ∑ i : Fin 3, fderiv ℝ g x (EuclideanSpace.single i 1) i

def snap {F : Type*} (f : ℝ × E → F) (x : E) := f (0, x)
def past {F : Type*} (f : ℝ × E → F) (x v : E) (s : ℝ) := f (-s, x + s • v)

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

def vel (Y : ℝ × E → F) (x : E) := fderiv ℝ Y (0, x) (1, 0)
def kinetic (K : F → F →ₗ[ℝ] F) (Y : ℝ × E → F) (x : E) :=
  ‖K (snap Y x) (vel Y x)‖ ^ 2 +
  ∑ i : Fin 3, ‖K (snap Y x) (fderiv ℝ (snap Y) x (EuclideanSpace.single i 1))‖ ^ 2


structure ScalarPreflight (U : ℝ × E → ℝ) (Y : ℝ × E → F) (q : E → ℝ) (g : E → E)
    (K : F → F →ₗ[ℝ] F) (P : F → ℝ) (p : F) : Prop where
  hu : ContDiff ℝ 2 U
  hy : ContDiff ℝ 1 Y
  hq : ContDiff ℝ 1 q
  hg : ContDiff ℝ 1 g
  hK : ∀ a, Function.Injective (K a)
  hpos : ∀ t ≤ 0, ∀ x, 0 < U (t, x)
  hjet : ∀ x t v, fderiv ℝ U (0, x) (t, v) = t * q x + inner ℝ (g x) v
  hnull : ∀ x v : E, ‖v‖ = 1 → ∀ s > 0,
    2 * deriv (deriv (past U x v)) s = past U x v s * ‖K (past Y x v s) (deriv (past Y x v) s)‖ ^ 2
  hcomp : ∀ x v : E, ‖v‖ = 1 → ¬ IntegrableOn (fun s => (past U x v s ^ 2)⁻¹) (Ici 0)
  ham : ∀ x, 2 * snap U x * div3 g x + 3 * (q x ^ 2 - ‖g x‖ ^ 2) =
    snap U x ^ 2 * kinetic K Y x / 2 + P (snap Y x)
  mom : ∀ x v, 2 * snap U x * fderiv ℝ q x v =
    snap U x ^ 2 * inner ℝ (K (snap Y x) (vel Y x)) (K (snap Y x) (fderiv ℝ (snap Y) x v))
  pot : ∀ᶠ a in 𝓝 p, 0 ≤ P a
  afU : Tendsto (snap U) (cocompact E) (𝓝 1)
  afY : Tendsto (snap Y) (cocompact E) (𝓝 p)
  afQ : Tendsto (fun x : E => ‖x‖ * q x) (cocompact E) (𝓝 0)

def VacuumData (U : ℝ × E → ℝ) (Y : ℝ × E → F) (q : E → ℝ) (g : E → E)
    (P : F → ℝ) (p : F) (x : E) : Prop :=
  snap U x = 1 ∧ q x = 0 ∧ g x = 0 ∧ snap Y x = p ∧ vel Y x = 0 ∧
    fderiv ℝ (snap Y) x = 0 ∧ P (snap Y x) = 0

end Slice
namespace Slice.Flow
open Real
def hamDensity (u b : ℝ × E → ℝ) (z : ℝ × E) : ℝ :=
  let d (f : ℝ × E → ℝ) (i : Fin 3) (w : ℝ × E) :=
    fderiv ℝ f w (0, EuclideanSpace.single i 1)
  let q := fderiv ℝ u z (1, EuclideanSpace.single 0 (b z))
  2 * u z * (∑ i, d (d u i) i z) - 3 * (∑ i, d u i z ^ 2) + 3 * q ^ 2 -
    2 * u z * q * d b 0 z - u z ^ 2 * (d b 1 z ^ 2 + d b 2 z ^ 2) / 4


end Slice.Flow
namespace Slice.Flow
open scoped ContDiff

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

structure Frame (F : Type*) where
  w : F
  a : Fin 3 → F
  potential : ℝ

def leg (i : Fin 3) : E := EuclideanSpace.single i 1

def normalDir (b : ℝ × E → ℝ) (z : ℝ × E) : ℝ × E := (1, b z • leg 0)

def frame (u b : ℝ × E → ℝ) (Y : ℝ × E → F) (K : F → F →ₗ[ℝ] F)
    (P : F → ℝ) (z : ℝ × E) : Frame F :=
  ⟨u z • K (Y z) (fderiv ℝ Y z (normalDir b z)),
   fun i => u z • K (Y z) (fderiv ℝ Y z (0, leg i)), P (Y z)⟩

def Frame.rho (s : Frame F) :=
  (‖s.w‖ ^ 2 + ∑ i, ‖s.a i‖ ^ 2) / 2 + s.potential

def Frame.mom (s : Frame F) : E := WithLp.toLp 2 (fun i => inner ℝ s.w (s.a i))

def Frame.stress (s : Frame F) (i j : Fin 3) :=
  inner ℝ (s.a i) (s.a j) + if i = j then ‖s.w‖ ^ 2 - s.rho else 0

def Frame.trace (s : Frame F) := (∑ i, s.stress i i) - s.rho

def weight (u : ℝ × E → ℝ) (z : ℝ × E) := (u z ^ 4)⁻¹

def energy (u : ℝ × E → ℝ) (s : ℝ × E → Frame F) (z : ℝ × E) := weight u z * (s z).rho

def current (u b : ℝ × E → ℝ) (s : ℝ × E → Frame F) (z : ℝ × E) :=
  weight u z • ((b z * (s z).rho) • leg 0 - (s z).mom)

def work (u b : ℝ × E → ℝ) (s : ℝ × E → Frame F) (z : ℝ × E) :=
  weight u z * (fderiv ℝ u z (normalDir b z) / u z * (s z).trace -
    ∑ i, fderiv ℝ b z (0, leg i) * (s z).stress i 0)

def Balance (u b : ℝ × E → ℝ) (s : ℝ × E → Frame F) (T : ℝ) : Prop :=
  ∀ t ∈ Icc 0 T, ∀ x, fderiv ℝ (energy u s) (t,x) (1,0) +
    div3 (fun y => current u b s (t,y)) x = work u b s (t,x)

def tanhWall (σ R : ℝ) (V X : ℝ → ℝ) (z : ℝ × E) :=
  let r := ‖z.2 - EuclideanSpace.single 0 (X z.1)‖
  V z.1 * ((Real.tanh (σ * (r + R)) - Real.tanh (σ * (r - R))) / (2 * Real.tanh (σ * R)))

structure ScalarSlab (u b : ℝ × E → ℝ) (Y : ℝ × E → F) (q : E → ℝ) (g : E → E)
    (K : F → F →ₗ[ℝ] F) (P : F → ℝ) (p : F) (A : F → ℝ)
    (V X : ℝ → ℝ) (σ R T : ℝ) : Prop where
  initial : ScalarPreflight u Y q g K P p
  coupling : ∀ z, u z = A (Y z)
  regular : ContDiff ℝ 2 A
  positive : ∀ z, 0 < u z
  width : 0 < σ
  radius : 0 < R
  duration : 0 < T
  pulse : ContDiff ℝ ∞ V
  preflight : ∀ t ≤ 0, V t = 0
  shift : b = tanhWall σ R V X
  shiftReg : ContDiff ℝ 1 b
  densityReg : ContDiff ℝ 1 (energy u (frame u b Y K P))
  currentReg : ContDiff ℝ 1 (current u b (frame u b Y K P))
  conserved : Balance u b (frame u b Y K P) T
  ham : ∀ t ∈ Icc 0 T, ∀ x, hamDensity u b (t,x) = (frame u b Y K P (t,x)).rho

end Slice.Flow

open Set MeasureTheory Filter Topology Real
open scoped RealInnerProductSpace
namespace Slice

private lemma sum_eval (L : E →L[ℝ] ℝ) (v : E) :
    ∑ i : Fin 3, L (EuclideanSpace.single i 1) * v i = L v := by
  have h := (EuclideanSpace.basisFun (Fin 3) ℝ).sum_repr v
  simp only [EuclideanSpace.basisFun_repr, EuclideanSpace.basisFun_apply] at h
  simpa only [map_sum, map_smul, smul_eq_mul, mul_comm] using congrArg L h

private lemma div_cont {F : E → E} (hF : ContDiff ℝ 1 F) : Continuous (div3 F) := by
  apply continuous_finsetSum
  intro i _
  exact (PiLp.continuous_apply 2 (fun _ : Fin 3 => ℝ) i).comp
    ((hF.continuous_fderiv one_ne_zero).clm_apply continuous_const)

private lemma parts {F : E → E} {a : E → ℝ} (hF : ContDiff ℝ 1 F)
    (ha : ContDiff ℝ 1 a) (hc : HasCompactSupport a) :
    (∫ x, a x * div3 F x) = -(∫ x, fderiv ℝ a x (F x)) := by
  let e (i : Fin 3) : E := EuclideanSpace.single i 1
  let p (i : Fin 3) : E →L[ℝ] ℝ := PiLp.proj 2 (fun _ => ℝ) i
  have h1 (i : Fin 3) : Integrable (fun x => fderiv ℝ a x (e i) * F x i) := by
    have hs : HasCompactSupport (fun x => fderiv ℝ a x (e i)) :=
      (hc.fderiv ℝ).comp_left (g := fun L : E →L[ℝ] ℝ => L (e i)) rfl
    exact (((ha.continuous_fderiv one_ne_zero).clm_apply continuous_const).mul
      ((p i).continuous.comp hF.continuous)).integrable_of_hasCompactSupport hs.mul_right
  have h2 (i : Fin 3) : Integrable (fun x => a x * fderiv ℝ F x (e i) i) := by
    exact (ha.continuous.mul ((p i).continuous.comp
      ((hF.continuous_fderiv one_ne_zero).clm_apply continuous_const))).integrable_of_hasCompactSupport hc.mul_right
  have hi (i : Fin 3) : (∫ x, a x * fderiv ℝ F x (e i) i) =
      -(∫ x, fderiv ℝ a x (e i) * F x i) := by
    have he (x : E) : fderiv ℝ (fun y => F y i) x = (p i).comp (fderiv ℝ F x) :=
      ((p i).hasFDerivAt.comp x ((hF.differentiable one_ne_zero x).hasFDerivAt)).fderiv
    have h2' : Integrable (fun x => a x * fderiv ℝ (fun y => F y i) x (e i)) := by
      simp_rw [he]; exact h2 i
    have ht := integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable (f := a)
      (g := fun y => F y i) (v := e i) (h1 i) h2'
      ((ha.continuous.mul ((p i).continuous.comp hF.continuous)).integrable_of_hasCompactSupport hc.mul_right)
      (fun x _ => ha.differentiable one_ne_zero x)
      (fun x _ => (p i).differentiableAt.comp x (hF.differentiable one_ne_zero x))
    simp_rw [he] at ht; exact ht
  simp only [div3, Finset.mul_sum, ← sum_eval (fderiv ℝ a _) (F _)]
  rw [integral_finsetSum _ (fun i _ => h2 i), integral_finsetSum _ (fun i _ => h1 i), ← Finset.sum_neg_distrib]
  exact Finset.sum_congr rfl (fun i _ => hi i)

private def bump : ContDiffBump (0:E) := ⟨1, 2, by norm_num, by norm_num⟩
private def cut (t : ℝ) (x : E) := bump (t⁻¹ • x)
private lemma cut_diff (t : ℝ) : ContDiff ℝ 1 (cut t) := by
  exact (bump.contDiff (n:=1)).comp (f := fun x : E => t⁻¹ • x) (by fun_prop)
private lemma cut_one {t : ℝ} (ht : 0 < t) (x : E) (hx : ‖x‖ ≤ t) : cut t x = 1 := by
  apply bump.one_of_mem_closedBall
  rw [Metric.mem_closedBall, dist_zero_right, norm_smul, Real.norm_of_nonneg (by positivity : 0 ≤ t⁻¹)]
  change t⁻¹ * ‖x‖ ≤ 1
  rwa [inv_mul_le_iff₀ ht, mul_one]
private lemma cut_zero {t : ℝ} (ht : 0 < t) (x : E) (hx : 2*t ≤ ‖x‖) : cut t x = 0 := by
  apply bump.zero_of_le_dist
  rw [dist_zero_right, norm_smul, Real.norm_of_nonneg (by positivity : 0 ≤ t⁻¹)]
  change 2 ≤ t⁻¹ * ‖x‖
  rwa [le_inv_mul_iff₀ ht, mul_comm]
private lemma cut_cpt {t : ℝ} (ht : 0 < t) : HasCompactSupport (cut t) := by
  apply HasCompactSupport.intro (isCompact_closedBall (0:E) (2*t))
  intro x hx
  rw [Metric.mem_closedBall, dist_zero_right, not_le] at hx
  exact cut_zero ht x hx.le

set_option maxHeartbeats 900000 in
private lemma cut_bound {F : E → E} {t ε C : ℝ} (ht : 0 < t) (hε : 0 < ε)
    (hC : ∀ x, ‖fderiv ℝ bump x‖ ≤ C)
    (htail : ∀ x : E, t ≤ ‖x‖ → ‖x‖ ^ 2 * ‖F x‖ ≤ ε) :
    ‖∫ x, fderiv ℝ (cut t) x (F x)‖ ≤ 8 * C * ε * volume.real (Metric.ball (0:E) 1) := by
  have hC0 := (norm_nonneg _).trans (hC 0)
  have ho : ∀ x ∉ Metric.closedBall (0:E) (2*t), fderiv ℝ (cut t) x (F x) = 0 := by
    intro x hx
    rw [Metric.mem_closedBall, dist_zero_right, not_le] at hx
    have he : cut t =ᶠ[𝓝 x] fun _ => 0 :=
      (continuousAt_id.norm.eventually (lt_mem_nhds hx)).mono (fun y hy => cut_zero ht y hy.le)
    rw [he.fderiv_eq, fderiv_const_apply]; rfl
  rw [← setIntegral_eq_integral_of_forall_compl_eq_zero ho]
  have hb (x : E) (_ : x ∈ Metric.closedBall (0:E) (2*t)) :
      ‖fderiv ℝ (cut t) x (F x)‖ ≤ C * ε / t^3 := by
    by_cases hx : ‖x‖ < t
    · have he : cut t =ᶠ[𝓝 x] fun _ => 1 :=
        (continuousAt_id.norm.eventually (gt_mem_nhds hx)).mono (fun y hy => cut_one ht y hy.le)
      rw [he.fderiv_eq, fderiv_const_apply, zero_apply, norm_zero]
      positivity
    have hxt := le_of_not_gt hx
    have hd := ((bump.contDiff (n:=1)).differentiable (by simp) (t⁻¹ • x)).hasFDerivAt.comp x
      ((hasFDerivAt_id (𝕜:=ℝ) x).const_smul t⁻¹)
    have heq : cut t = (⇑bump) ∘ (fun x : E => t⁻¹ • x) := rfl
    rw [heq]
    rw [hd.fderiv, ContinuousLinearMap.comp_apply, smul_apply, ContinuousLinearMap.id_apply]
    refine ((fderiv ℝ bump _).le_opNorm _).trans ?_
    rw [norm_smul, Real.norm_of_nonneg (by positivity : 0 ≤ t⁻¹)]
    have hf : ‖F x‖ ≤ ε / t^2 := by
      rw [le_div_iff₀ (by positivity), mul_comm]
      exact (mul_le_mul_of_nonneg_right (by gcongr : t^2 ≤ ‖x‖^2) (norm_nonneg _)).trans (htail x hxt)
    calc
      _ ≤ C * (t⁻¹ * (ε / t^2)) := by gcongr; apply hC
      _ = _ := by field_simp
  refine (norm_setIntegral_le_of_norm_le_const measure_closedBall_lt_top hb).trans ?_
  rw [Measure.addHaar_real_closedBall volume _ (by positivity), finrank_euclideanSpace, Fintype.card_fin]
  apply le_of_eq; field_simp; ring

private lemma div_zero {F : E → E} (hF : ContDiff ℝ 1 F) (hn : ∀ x, 0 ≤ div3 F x)
    (hd : ∀ ε : ℝ, 0 < ε → ∃ T, ∀ x : E, T < ‖x‖ → ‖x‖ ^ 2 * ‖F x‖ ≤ ε)
    (y : E) : div3 F y = 0 := by
  by_contra hy
  let s := ‖y‖ + 1
  have hs : 0 < s := by unfold s; positivity
  have hi (t : ℝ) (ht : 0 < t) : Integrable (fun x => cut t x * div3 F x) :=
    ((cut_diff t).continuous.mul (div_cont hF)).integrable_of_hasCompactSupport (cut_cpt ht).mul_right
  have hpos : 0 < ∫ x, cut s x * div3 F x := by
    apply integral_pos_of_integrable_nonneg_nonzero ((cut_diff s).continuous.mul (div_cont hF)) (hi s hs)
      (fun x => mul_nonneg bump.nonneg (hn x)) (x := y)
    rwa [Pi.mul_apply, cut_one hs y (by unfold s; linarith), one_mul]
  obtain ⟨C,hC⟩ := (bump.hasCompactSupport.fderiv ℝ).exists_bound_of_continuous
    ((bump.contDiff (n:=1)).continuous_fderiv (by simp))
  have htend : Tendsto (fun ε : ℝ => 8 * C * ε * volume.real (Metric.ball (0:E) 1))
      (𝓝[>] 0) (𝓝 0) := by
    simpa using ((tendsto_const_nhds (x := 8*C)).mul
      (show Tendsto (fun x : ℝ => x) (𝓝[>] 0) (𝓝 0) from nhdsWithin_le_nhds)).mul_const
      (volume.real (Metric.ball (0:E) 1))
  apply hpos.not_ge
  apply ge_of_tendsto htend
  filter_upwards [self_mem_nhdsWithin] with ε (hε : 0 < ε)
  obtain ⟨T,hT⟩ := hd ε hε
  let t := max (2*s) (T+1)
  have hts : 2*s ≤ t := le_max_left _ _
  have ht : 0 < t := by linarith
  calc
    _ ≤ ∫ x, cut t x * div3 F x := by
      apply integral_mono (hi s hs) (hi t ht)
      intro x
      apply mul_le_mul_of_nonneg_right _ (hn x)
      by_cases hx : ‖x‖ ≤ t
      · rw [cut_one ht x hx]; exact bump.le_one
      · rw [cut_zero hs x (by linarith)]; exact bump.nonneg
    _ ≤ _ := by
      rw [parts hF (cut_diff t) (cut_cpt ht)]
      exact (neg_le_abs _).trans (cut_bound ht hε hC (fun x hx => hT x
        (lt_of_lt_of_le (by unfold t; exact lt_max_of_lt_right (by linarith)) hx)))

private lemma div_prod {x : E} {a b : E → ℝ} {A B : E →L[ℝ] ℝ} {g : E → E}
    (ha : HasFDerivAt a A x) (hb : HasFDerivAt b B x) (hg : DifferentiableAt ℝ g x) :
    div3 (fun y => a y • g y + b y • y) x =
      a x * div3 g x + A (g x) + 3 * b x + B x := by
  have hd := (ha.smul hg.hasFDerivAt).add (hb.smul (hasFDerivAt_id (𝕜:=ℝ) x))
  unfold div3
  change (∑ i : Fin 3, fderiv ℝ (a • g + b • (id : E → E)) x (EuclideanSpace.single i 1) i) = _
  rw [hd.fderiv]
  simp only [add_apply, smul_apply, ContinuousLinearMap.smulRight_apply,
    ContinuousLinearMap.id_apply, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul,
    EuclideanSpace.single, PiLp.single_apply, ite_true, id_eq, mul_one,
    Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat]
  rw [← Finset.mul_sum, sum_eval, sum_eval]; ring

private lemma normD (x : E) (hx : 0 < ‖x‖) :
    HasFDerivAt (fun y : E => ‖y‖) (‖x‖⁻¹ • innerSL ℝ x) x := by
  have hd := (hasFDerivAt_id (𝕜:=ℝ) x).norm_sq.sqrt (by simpa using pow_ne_zero 2 hx.ne')
  simp only [id_eq, Real.sqrt_sq (norm_nonneg _)] at hd
  convert hd using 1
  ext y
  simp only [smul_apply, ContinuousLinearMap.comp_apply, ContinuousLinearMap.id_apply, smul_eq_mul]
  field_simp; ring

private def flux (s : ℝ) (q : E → ℝ) (g : E → E) (x : E) : E :=
  let a := expNegInvGlue (‖x‖ - s) * ‖x‖⁻¹
  a • g x + (a * q x * ‖x‖⁻¹) • x

private lemma flux_id (s : ℝ) (q : E → ℝ) (g : E → E) (x : E)
    (hx : 0 < ‖x‖) (hq : DifferentiableAt ℝ q x) (hg : DifferentiableAt ℝ g x)
    {d : ℝ} (hd : HasDerivAt expNegInvGlue d (‖x‖ - s)) :
    div3 (flux s q g) x =
      expNegInvGlue (‖x‖ - s) / ‖x‖^2 * (‖x‖ * (div3 g x + fderiv ℝ q x (‖x‖⁻¹ • x)) +
        (q x - ‖x‖⁻¹ * ⟪x, g x⟫)) + d / ‖x‖ * (q x + ‖x‖⁻¹ * ⟪x,g x⟫) := by
  have hr := normD x hx
  have hi := (hasDerivAt_inv hx.ne').comp_hasFDerivAt x hr
  have ha := (hd.comp_hasFDerivAt x (hr.sub_const s)).mul hi
  have hb := (ha.mul hq.hasFDerivAt).mul hi
  refine (div_prod ha hb hg).trans ?_
  simp only [add_apply, smul_apply, smul_eq_mul, Pi.mul_apply,
    Function.comp_apply, innerSL_apply_apply, real_inner_self_eq_norm_sq, map_smul]
  field_simp
  ring

private lemma stress_lower (r q z w u l k : ℝ) (hr : 0 < r) (hz : |w| ≤ z) (hq : z ≤ q)
    (hu : 6 * r * q < u) (hs : 0 ≤ 2 * u * l + 3 * (q^2 - z^2))
    (hk : 0 < k) (hd : ℝ) (hdd : 0 < hd) :
    0 ≤ k * (r*l+(q-w)) + hd * (q+w) ∧
    (k * (r*l+(q-w)) + hd * (q+w) = 0 → q = 0) := by
  have hw := (le_abs_self w).trans (hz.trans hq)
  have hn := (neg_le_abs w).trans (hz.trans hq)
  have hu0 : 0 < u := lt_of_le_of_lt (by have := (abs_nonneg _).trans (hz.trans hq); positivity) hu
  have hb : 0 ≤ u - 3*r*(q+w) := by nlinarith [mul_nonneg hr.le (sub_nonneg.mpr hw)]
  have hzw : 0 ≤ z^2 - w^2 := by nlinarith [abs_nonneg w, sq_abs w]
  have h : u * (q-w) ≤ 2*u*(r*l+(q-w)) := by
    linarith only [mul_nonneg hr.le hs, mul_nonneg hr.le hzw, mul_nonneg (sub_nonneg.mpr hw) hb]
  have hL : 0 ≤ r*l+(q-w) := nonneg_of_mul_nonneg_right
    ((mul_nonneg hu0.le (sub_nonneg.mpr hw)).trans h) (by positivity)
  have hR : 0 ≤ q+w := by linarith
  constructor
  · positivity
  intro he
  have e1 : r*l+(q-w) = 0 := by
    by_contra he1
    have h1 := mul_pos hk (lt_of_le_of_ne hL (Ne.symm he1))
    linarith only [h1, he, mul_nonneg hdd.le hR]
  rw [e1,mul_zero] at h
  have hw' := nonpos_of_mul_nonpos_right h hu0
  have e2 : q+w = 0 := by
    rw [e1,mul_zero,zero_add] at he
    exact (mul_eq_zero.mp he).resolve_left hdd.ne'
  linarith

private lemma flux_good {s : ℝ} {q : E → ℝ} {g : E → E} {x : E}
    (hs : 0 < s) (hx : s < ‖x‖) (hq : DifferentiableAt ℝ q x) (hg : DifferentiableAt ℝ g x)
    (hc : ‖g x‖ ≤ q x) {u : ℝ} (hu : 6 * ‖x‖ * q x < u)
    (he : 0 ≤ 2 * u * div3 g x + 3 * (q x ^ 2 - ‖g x‖ ^ 2) + 2 * u * fderiv ℝ q x (‖x‖⁻¹ • x)) :
    0 ≤ div3 (flux s q g) x ∧ (div3 (flux s q g) x = 0 → q x = 0) := by
  have hr := hs.trans hx
  have hp := sub_pos.mpr hx
  have hd : HasDerivAt expNegInvGlue (Real.exp (-(‖x‖ - s)⁻¹) * -(-( (‖x‖ - s)^2)⁻¹)) (‖x‖ - s) := by
    refine (hasDerivAt_inv hp.ne').neg.exp.congr_of_eventuallyEq ?_
    filter_upwards [lt_mem_nhds hp] with y hy
    simp [expNegInvGlue, not_le.mpr hy]
  have hw : |‖x‖⁻¹ * ⟪x,g x⟫| ≤ ‖g x‖ := by
    rw [abs_mul, abs_of_pos (inv_pos.mpr hr), inv_mul_le_iff₀ hr]
    exact abs_real_inner_le_norm _ _
  rw [flux_id s q g x hr hq hg hd]
  have hk := expNegInvGlue.pos_of_pos hp
  apply stress_lower _ _ _ _ _ _ _ hr hw hc hu
  · linarith only [he]
  · positivity
  · rw [neg_neg]; positivity

private lemma flux_off {s : ℝ} (q : E → ℝ) (g : E → E) (x : E) (hx : ‖x‖ < s) :
    flux s q g =ᶠ[𝓝 x] fun _ => 0 := by
  filter_upwards [continuousAt_id.norm.eventually (gt_mem_nhds hx)] with y hy
  change ‖y‖ < s at hy
  simp [flux, expNegInvGlue.zero_of_nonpos (sub_nonpos.mpr hy.le)]

private lemma flux_diff {s : ℝ} {q : E → ℝ} {g : E → E} (hs : 0 < s)
    (hq : ContDiff ℝ 1 q) (hg : ContDiff ℝ 1 g) : ContDiff ℝ 1 (flux s q g) := by
  rw [contDiff_iff_contDiffAt]
  intro x
  by_cases hx : ‖x‖ < s
  · exact contDiffAt_const.congr_of_eventuallyEq (flux_off q g x hx)
  have hp := hs.trans_le (le_of_not_gt hx)
  have hn : ContDiffAt ℝ 1 (fun y : E => ‖y‖) x :=
    contDiffAt_id.norm ℝ (norm_pos_iff.mp hp)
  have ha := ((expNegInvGlue.contDiff (n:=1)).contDiffAt.comp x
    (hn.sub (contDiffAt_const (c:=s)))).mul (hn.inv hp.ne')
  exact (ha.smul hg.contDiffAt).add (((ha.mul hq.contDiffAt).mul (hn.inv hp.ne')).smul contDiffAt_id)

private lemma flux_tail {s : ℝ} {q : E → ℝ} {g : E → E} (hc : ∀ x, ‖g x‖ ≤ q x)
    (hdec : Tendsto (fun x : E => ‖x‖ * q x) (cocompact E) (𝓝 0)) :
    ∀ ε : ℝ, 0 < ε → ∃ T, ∀ x : E, T < ‖x‖ → ‖x‖ ^ 2 * ‖flux s q g x‖ ≤ ε := by
  intro ε hε
  obtain ⟨K,hK,hout⟩ := mem_cocompact.mp (hdec.eventually (gt_mem_nhds (half_pos hε)))
  obtain ⟨L,hL⟩ := (Metric.isBounded_iff_subset_closedBall (0:E)).mp hK.isBounded
  refine ⟨max L 0, ?_⟩
  intro x hx
  have hr := (max_lt_iff.mp hx).2
  have hd : ‖x‖ * q x < ε / 2 := by
    apply hout
    intro h
    have hb := hL h
    rw [Metric.mem_closedBall, dist_zero_right] at hb
    exact (max_lt_iff.mp hx).1.not_ge hb
  have hq := (norm_nonneg _).trans (hc x)
  have hk : expNegInvGlue (‖x‖ - s) ≤ 1 := by
    unfold expNegInvGlue
    split_ifs with h
    · norm_num
    · exact Real.exp_le_one_iff.mpr (neg_nonpos.mpr (inv_nonneg.mpr (le_of_not_ge h)))
  let a := expNegInvGlue (‖x‖ - s) * ‖x‖⁻¹
  have ha : 0 ≤ a := mul_nonneg (expNegInvGlue.nonneg _) (by positivity)
  calc
    _ ≤ ‖x‖^2 * (‖a • g x‖ + ‖(a * q x * ‖x‖⁻¹) • x‖) :=
      mul_le_mul_of_nonneg_left (norm_add_le _ _) (sq_nonneg _)
    _ ≤ ‖x‖^2 * (a * q x + a * q x * ‖x‖⁻¹ * ‖x‖) := by
      rw [norm_smul, norm_smul, Real.norm_of_nonneg ha, Real.norm_of_nonneg (by positivity : 0 ≤ a*q x*‖x‖⁻¹)]
      gcongr; apply hc
    _ = expNegInvGlue (‖x‖ - s) * (2 * ‖x‖ * q x) := by unfold a; field_simp; ring
    _ ≤ 1 * (2 * ‖x‖ * q x) := by gcongr
    _ ≤ ε := by linarith only [hd]

theorem exterior (R : ℝ) (hR : 0 ≤ R) (u q : E → ℝ) (g : E → E)
    (hq : ContDiff ℝ 1 q) (hg : ContDiff ℝ 1 g) (hcone : ∀ x, ‖g x‖ ≤ q x)
    (hdec : Tendsto (fun x : E => ‖x‖ * q x) (cocompact E) (𝓝 0))
    (hgood : ∀ x : E, R < ‖x‖ → 6 * ‖x‖ * q x < u x ∧
      0 ≤ 2 * u x * div3 g x + 3 * (q x ^ 2 - ‖g x‖ ^ 2) + 2 * u x * fderiv ℝ q x (‖x‖⁻¹ • x)) :
    ∀ x, R < ‖x‖ → q x = 0 := by
  intro y hy
  obtain ⟨s,hRs,hsy⟩ := exists_between hy
  have hs := hR.trans_lt hRs
  have hF := flux_diff hs hq hg
  have hsign (x : E) (hx : s < ‖x‖) :
      0 ≤ div3 (flux s q g) x ∧ (div3 (flux s q g) x = 0 → q x = 0) := by
    obtain ⟨hu,he⟩ := hgood x (hRs.trans hx)
    exact flux_good hs hx (hq.differentiable one_ne_zero x) (hg.differentiable one_ne_zero x) (hcone x) hu he
  apply (hsign y hsy).2
  refine div_zero hF ?_ (flux_tail hcone hdec) y
  intro x
  by_cases hx : s < ‖x‖
  · exact (hsign x hx).1
  have hz : Metric.ball (0:E) s ⊆ {x | div3 (flux s q g) x = 0} := by
    intro z hz
    rw [Metric.mem_ball, dist_zero_right] at hz
    change div3 (flux s q g) z = 0
    simp [div3, (flux_off q g z hz).fderiv_eq]
  have hz' := closure_minimal hz (isClosed_eq (div_cont hF) continuous_const)
  rw [closure_ball _ hs.ne'] at hz'
  exact le_of_eq (Eq.symm (hz' (show x ∈ Metric.closedBall (0:E) s by
    rw [Metric.mem_closedBall, dist_zero_right]; exact not_lt.mp hx)))

end Slice

namespace Slice

theorem affine_nonpos {f : ℝ → ℝ} {d : ℝ} (hc : ContinuousOn f (Ici 0))
    (hp : ∀ s ≥ 0, 0 < f s) (h0 : HasDerivAt f d 0)
    (hd : DifferentiableOn ℝ f (Ioi 0)) (hdd : DifferentiableOn ℝ (deriv f) (Ioi 0))
    (hn : ∀ s > 0, 0 ≤ deriv (deriv f) s)
    (hcomp : ¬ IntegrableOn (fun s => (f s ^ 2)⁻¹) (Ici 0)) : d ≤ 0 := by
  by_contra! h
  have hconv : ConvexOn ℝ (Ici 0) f := by
    apply convexOn_of_deriv2_nonneg (convex_Ici _) hc
    · rwa [interior_Ici]
    · rwa [interior_Ici]
    · rw [interior_Ici]; exact hn
  have hci : ContinuousOn (fun s => (f s ^ 2)⁻¹) (Ici 0) :=
    (hc.pow 2).inv₀ fun s hs => pow_ne_zero _ (hp s hs).ne'
  apply hcomp
  rw [← Icc_union_Ioi_eq_Ici (zero_le_one' ℝ)]
  apply IntegrableOn.union (hci.mono Icc_subset_Ici_self).integrableOn_Icc
  have bound := (integrableOn_Ioi_rpow_of_lt (a := (-2 : ℝ)) (c := 1) (by norm_num) (by norm_num))
  apply (Integrable.const_mul bound (d ^ 2)⁻¹).mono'
    ((hci.mono (Ioi_subset_Ici (by norm_num : (0:ℝ) ≤ 1))).aestronglyMeasurable measurableSet_Ioi)
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with s hs
  have hs0 : 0 < s := lt_trans zero_lt_one hs
  have hsl := hconv.le_slope_of_hasDerivAt (mem_Ici.mpr le_rfl) (mem_Ici.mpr hs0.le) hs0 h0
  rw [slope_def_field, sub_zero, le_div_iff₀ hs0] at hsl
  have hl : d*s ≤ f s := by linarith [hp 0 le_rfl]
  change ‖(f s ^ 2)⁻¹‖ ≤ (d ^ 2)⁻¹ * s ^ (-2 : ℝ)
  rw [Real.norm_of_nonneg (by positivity), Real.rpow_neg hs0.le, Real.rpow_two,
    ← mul_inv, ← mul_pow]
  exact inv_anti₀ (by positivity) (pow_le_pow_left₀ (by positivity) hl 2)

theorem exterior_const {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (f : E → F) (p : F) (hf : Tendsto f (cocompact E) (𝓝 p))
    {R : ℝ} (hR : 0 ≤ R) (hd : ∀ y : E, R < ‖y‖ → HasFDerivAt (𝕜 := ℝ) f 0 y)
    {x : E} (hx : R < ‖x‖) : f x = p := by
  let r : ℝ → E := fun t => t • x
  have htop : Tendsto r atTop (cocompact E) := by
    rw [← Metric.cobounded_eq_cocompact, ← tendsto_norm_atTop_iff_cobounded]
    refine (tendsto_id.atTop_mul_const (hR.trans_lt hx)).congr' ?_
    filter_upwards [eventually_ge_atTop (0:ℝ)] with t ht
    simp [r, norm_smul, abs_of_nonneg ht]
  have hline : ∀ t ∈ Ici (1:ℝ), HasFDerivAt (𝕜 := ℝ) (f ∘ r) 0 t := by
    intro t ht
    have ht1 : 1 ≤ t := ht
    have htx : R < ‖r t‖ := by
      rw [show r t = t • x from rfl, norm_smul, Real.norm_of_nonneg (by linarith)]
      exact hx.trans_le (le_mul_of_one_le_left (norm_nonneg _) ht1)
    simpa [r] using (hd (r t) htx).comp t ((hasDerivAt_id' t).smul_const x).hasFDerivAt
  have hc : ∀ᶠ t in atTop, (f ∘ r) t = f x := by
    filter_upwards [eventually_ge_atTop (1:ℝ)] with t ht
    have he := (convex_Ici (1:ℝ)).is_const_of_fderivWithin_eq_zero
      (f := f ∘ r) (𝕜 := ℝ) (fun s hs => (hline s hs).differentiableAt.differentiableWithinAt)
      (fun s hs => (hline s hs).hasFDerivWithinAt.fderivWithin (uniqueDiffOn_Ici _ s hs))
      (mem_Ici.mpr ht) (mem_Ici.mpr le_rfl)
    simpa [r] using he
  exact tendsto_nhds_unique tendsto_const_nhds ((hf.comp htop).congr' hc)

theorem on_boundary {s : Set E} (hs : IsClosed s) (x : E)
    (hout : ∀ y : E, ‖x‖ < ‖y‖ → y ∈ s) : x ∈ s := by
  have h : (Metric.closedBall (0:E) ‖x‖)ᶜ ⊆ s := fun y hy => hout y (by simpa using hy)
  apply closure_minimal h hs
  rw [closure_compl]
  by_cases hx : ‖x‖ = 0
  · simp [hx, interior_singleton]
  · simp [interior_closedBall _ hx]


theorem cone (U : ℝ × E → ℝ) (q : E → ℝ) (g : E → E)
    (hu : ContDiff ℝ 2 U)
    (hpos : ∀ t ≤ 0, ∀ x, 0 < U (t, x))
    (hjet : ∀ x t v, fderiv ℝ U (0, x) (t, v) = t * q x + inner ℝ (g x) v)
    (hn : ∀ x v : E, ‖v‖ = 1 → ∀ s > 0, 0 ≤ deriv (deriv (past U x v)) s)
    (hcomp : ∀ x v : E, ‖v‖ = 1 → ¬ IntegrableOn (fun s => (past U x v s ^ 2)⁻¹) (Ici 0)) :
    ∀ x, ‖g x‖ ≤ q x := by
  intro x
  have hdir (v : E) (hv : ‖v‖ = 1) : inner ℝ (g x) v ≤ q x := by
    have hr : HasDerivAt (fun s : ℝ => (-s, x + s • v)) (-1, v) 0 := by
      simpa using (hasDerivAt_id' (0:ℝ)).neg.prodMk (((hasDerivAt_id' (0:ℝ)).smul_const v).const_add x)
    have h0 : HasDerivAt (past U x v) (-1 * q x + inner ℝ (g x) v) 0 := by
      rw [← hjet x (-1) v]
      convert ((hu.differentiable (by norm_num) _).hasFDerivAt.comp_hasDerivAt (0:ℝ) hr) using 1 <;> first | rfl | simp
    have hd : ContDiff ℝ (1 + 1) (past U x v) := by
      unfold past
      exact hu.comp (f := fun s : ℝ => (-s, x + s • v)) (by fun_prop)
    have h := affine_nonpos hd.continuous.continuousOn (fun s hs => hpos _ (neg_nonpos.mpr hs) _) h0
      (hd.differentiable (by norm_num)).differentiableOn
      (hd.deriv'.differentiable one_ne_zero).differentiableOn (hn x v hv) (hcomp x v hv)
    linarith
  by_cases h : g x = 0
  · simpa [h] using hdir ((EuclideanSpace.basisFun _ ℝ) 0) ((EuclideanSpace.basisFun _ ℝ).norm_eq_one _)
  have hne := norm_ne_zero_iff.mpr h
  have hd := hdir (‖g x‖⁻¹ • g x) (by rw [norm_smul_of_nonneg (by positivity), inv_mul_cancel₀ hne])
  rwa [real_inner_smul_right, real_inner_self_eq_norm_sq, sq, ← mul_assoc, inv_mul_cancel₀ hne, one_mul] at hd

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]


theorem kinetic_out (K : F → F →ₗ[ℝ] F) (Y : ℝ × E → F) (x v : E) (hv : ‖v‖ = 1) :
    0 ≤ kinetic K Y x + 2 * inner ℝ (K (snap Y x) (vel Y x)) (K (snap Y x) (fderiv ℝ (snap Y) x v)) := by
  let B := K (snap Y x)
  let a := B (vel Y x)
  let d := fderiv ℝ (snap Y) x
  let e := fun i : Fin 3 => (EuclideanSpace.single i (1:ℝ) : E)
  have hr : ∑ i, v i • e i = v := by
    simpa [EuclideanSpace.basisFun_apply, EuclideanSpace.basisFun_repr, e] using
      (EuclideanSpace.basisFun _ ℝ).sum_repr v
  have hh : ∑ i, v i * inner ℝ a (B (d (e i))) = inner ℝ a (B (d v)) := by
    conv => rhs; rw [← hr]
    simp [map_sum, map_smul, inner_sum, real_inner_smul_right]
  have hn : ∑ i, v i ^ 2 = 1 := by rw [← EuclideanSpace.real_norm_sq_eq, hv, one_pow]
  have h : 0 ≤ ∑ i, ‖v i • a + B (d (e i))‖ ^ 2 := Finset.sum_nonneg fun i _ => sq_nonneg _
  simp only [norm_add_sq_real, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs, real_inner_smul_left,
    Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.mul_sum, hn, hh, one_mul] at h
  change 0 ≤ ‖a‖ ^ 2 + (∑ i, ‖B (d (e i))‖ ^ 2) + 2 * inner ℝ a (B (d v))
  rwa [add_right_comm]

theorem kinetic_zero (K : F → F →ₗ[ℝ] F) (hK : ∀ a, Function.Injective (K a))
    (Y : ℝ × E → F) (x : E) (hz : kinetic K Y x ≤ 0) :
    vel Y x = 0 ∧ fderiv ℝ (snap Y) x = 0 := by
  let a := snap Y x
  let e := fun i : Fin 3 => (EuclideanSpace.single i (1:ℝ) : E)
  let d := fderiv ℝ (snap Y) x
  have hnn (i : Fin 3) (_ : i ∈ Finset.univ) : 0 ≤ ‖K a (d (e i))‖ ^ 2 := sq_nonneg _
  have hsum := Finset.sum_nonneg hnn
  change ‖K a (vel Y x)‖ ^ 2 + (∑ i, ‖K a (d (e i))‖ ^ 2) ≤ 0 at hz
  have hv := sq_nonneg ‖K a (vel Y x)‖
  have hl (z : F) (h : ‖K a z‖ ^ 2 = 0) : z = 0 := by
    apply hK a
    rw [map_zero]
    exact norm_eq_zero.mp (sq_eq_zero_iff.mp h)
  refine ⟨hl _ (by linarith), ?_⟩
  have hs := (Finset.sum_eq_zero_iff_of_nonneg hnn).mp (by linarith)
  apply ContinuousLinearMap.ext
  intro v
  have hr : ∑ i, v i • e i = v := by
    simpa [EuclideanSpace.basisFun_apply, EuclideanSpace.basisFun_repr, e] using
      (EuclideanSpace.basisFun _ ℝ).sum_repr v
  have he (i) : d (e i) = 0 := hl _ (hs i (Finset.mem_univ i))
  change d v = 0
  rw [← hr]
  simp [map_sum, he]

theorem snap_diff (Y : ℝ × E → F) (hy : ContDiff ℝ 1 Y) : Differentiable ℝ (snap Y) := by
  exact (hy.differentiable one_ne_zero).comp (f := fun x : E => ((0:ℝ), x)) (by fun_prop)

theorem snap_grad (U : ℝ × E → ℝ) (q : E → ℝ) (g : E → E) (hu : ContDiff ℝ 2 U)
    (hjet : ∀ x t v, fderiv ℝ U (0, x) (t, v) = t * q x + inner ℝ (g x) v) :
    ∀ x, HasGradientAt (snap U) (g x) x := by
  intro x
  have hp : HasFDerivAt (fun y : E => ((0:ℝ), y)) (ContinuousLinearMap.inr ℝ ℝ E) x := by
    exact (hasFDerivAt_const (𝕜 := ℝ) (0:ℝ) x).prodMk (hasFDerivAt_id x)
  apply ((hu.differentiable (by norm_num) _).hasFDerivAt.comp x hp).congr_fderiv
  ext v
  simp [hjet, InnerProductSpace.toDual_apply_apply]


theorem scalar_rigidity
    {U : ℝ × E → ℝ} {Y : ℝ × E → F} {q : E → ℝ} {g : E → E}
    {K : F → F →ₗ[ℝ] F} {P : F → ℝ} {p : F} (h : ScalarPreflight U Y q g K P p) :
    ∀ x, VacuumData U Y q g P p x := by
  have hp (x) : 0 < snap U x := h.hpos 0 le_rfl x
  have hn (x v : E) (hv : ‖v‖ = 1) (s : ℝ) (hs : 0 < s) : 0 ≤ deriv (deriv (past U x v)) s := by
    have hu : 0 < past U x v s := h.hpos _ (neg_nonpos.mpr hs.le) _
    apply nonneg_of_mul_nonneg_right _ (show (0:ℝ) < 2 by norm_num)
    rw [h.hnull x v hv s hs]
    positivity
  have hc := cone U q g h.hu h.hpos h.hjet hn h.hcomp
  have hd := snap_grad U q g h.hu h.hjet
  have hy := snap_diff Y h.hy
  obtain ⟨V, hV, hVo, hpV⟩ := mem_nhds_iff.mp h.pot
  let A := {x : E | 6 * ‖x‖ * q x < snap U x ∧ snap Y x ∈ V}
  have hU : Continuous (snap U) := (show Differentiable ℝ (snap U) from fun x => (hd x).differentiableAt).continuous
  have ha : IsOpen A := (isOpen_lt ((continuous_const.mul continuous_norm).mul h.hq.continuous) hU).inter
    (hVo.preimage hy.continuous)
  have he : A ∈ cocompact E := by
    filter_upwards [((h.afQ.const_mul 6).eventually_lt h.afU (by norm_num)),
      h.afY (hVo.mem_nhds hpV)] with x hx hx'
    exact ⟨by simpa [mul_assoc] using hx, hx'⟩
  have vac (R : ℝ) (hR : 0 ≤ R) (haR : ∀ x : E, R < ‖x‖ → x ∈ A) :
      ∀ x : E, R < ‖x‖ → VacuumData U Y q g P p x := by
    have hq : ∀ x : E, R < ‖x‖ → q x = 0 := by
      apply exterior R hR (snap U) q g h.hq h.hg hc h.afQ
      intro x hx
      have hv : ‖‖x‖⁻¹ • x‖ = 1 := by
        rw [norm_smul_of_nonneg (by positivity), inv_mul_cancel₀ (hR.trans_lt hx).ne']
      refine ⟨(haR x hx).1, ?_⟩
      rw [h.ham x, h.mom x]
      have hP : 0 ≤ P (snap Y x) := hV (haR x hx).2
      linarith only [hP, mul_nonneg (sq_nonneg (snap U x)) (kinetic_out K Y x _ hv)]
    have hg (x : E) (hx : R < ‖x‖) : g x = 0 := norm_le_zero_iff.mp ((hc x).trans_eq (hq x hx))
    have hm (x : E) (hx : R < ‖x‖) : vel Y x = 0 ∧ fderiv ℝ (snap Y) x = 0 ∧ P (snap Y x) = 0 := by
      have heq : g =ᶠ[𝓝 x] fun _ => 0 := by
        filter_upwards [continuous_norm.continuousAt.eventually (lt_mem_nhds hx)] with y hy'
        exact hg y hy'
      have hdg : fderiv ℝ g x = 0 := heq.fderiv_eq.trans (hasFDerivAt_const (0:E) x).fderiv
      have h0 := h.ham x
      simp [div3, hdg, hq x hx, hg x hx] at h0
      have hP : 0 ≤ P (snap Y x) := hV (haR x hx).2
      have hk : kinetic K Y x ≤ 0 := nonpos_of_mul_nonpos_right (by linarith) (sq_pos_of_pos (hp x))
      obtain ⟨ht, hdx⟩ := kinetic_zero K h.hK Y x hk
      refine ⟨ht, hdx, ?_⟩
      simpa [kinetic, ht, hdx] using h0.symm
    intro x hx
    have hu0 (y : E) (hy' : R < ‖y‖) : HasFDerivAt (𝕜 := ℝ) (snap U) 0 y := by
      simpa [hg y hy'] using (hd y).hasFDerivAt
    have hy0 (y : E) (hy' : R < ‖y‖) : HasFDerivAt (𝕜 := ℝ) (snap Y) 0 y :=
      (hy y).hasFDerivAt.congr_fderiv (hm y hy').2.1
    exact ⟨exterior_const _ _ h.afU hR hu0 hx, hq x hx, hg x hx,
      exterior_const _ _ h.afY hR hy0 hx, hm x hx⟩
  have hall : ∀ x, x ∈ A := by
    by_contra! hbad
    obtain ⟨C, hC, hs⟩ := mem_cocompact.mp he
    have hcut : IsCompact Aᶜ := hC.of_isClosed_subset ha.isClosed_compl (compl_subset_comm.mp hs)
    obtain ⟨x, hx, hmax⟩ := hcut.exists_isMaxOn hbad continuous_norm.continuousOn
    have houter := vac ‖x‖ (norm_nonneg x) (fun y hy' => by
      by_contra hyA
      exact (not_le.mpr hy') (hmax (show y ∈ Aᶜ from hyA)))
    have hqx : q x = 0 := on_boundary (isClosed_eq h.hq.continuous continuous_const) x
      (fun y hy' => (houter y hy').2.1)
    have hyx : snap Y x = p := on_boundary (isClosed_eq hy.continuous continuous_const) x
      (fun y hy' => (houter y hy').2.2.2.1)
    exact hx ⟨by simpa [hqx] using hp x, hyx ▸ hpV⟩
  have hv := vac 0 le_rfl (fun y _ => hall y)
  have htime : Continuous (vel Y) :=
    ((h.hy.continuous_fderiv one_ne_zero).comp
      (show Continuous (fun x : E => ((0:ℝ), x)) by fun_prop)).clm_apply continuous_const
  have hspace : Continuous (fderiv ℝ (snap Y)) :=
    (h.hy.comp (f := fun x : E => ((0:ℝ), x)) (by fun_prop)).continuous_fderiv one_ne_zero
  intro x
  have houter (y : E) (hy' : ‖x‖ < ‖y‖) := hv y ((norm_nonneg _).trans_lt hy')
  have hx : snap Y x = p := on_boundary (isClosed_eq hy.continuous continuous_const) x
    (fun y hy' => (houter y hy').2.2.2.1)
  refine ⟨on_boundary (isClosed_eq hU continuous_const) x (fun y h' => (houter y h').1),
    on_boundary (isClosed_eq h.hq.continuous continuous_const) x (fun y h' => (houter y h').2.1),
    on_boundary (isClosed_eq h.hg.continuous continuous_const) x (fun y h' => (houter y h').2.2.1),
    hx, on_boundary (isClosed_eq htime continuous_const) x (fun y h' => (houter y h').2.2.2.2.1),
    on_boundary (isClosed_eq hspace continuous_const) x (fun y h' => (houter y h').2.2.2.2.2.1), ?_⟩
  have hv0 := hv ((EuclideanSpace.basisFun _ ℝ) 0)
    (by rw [(EuclideanSpace.basisFun _ ℝ).norm_eq_one]; exact zero_lt_one)
  rw [hx, ← hv0.2.2.2.1]
  exact hv0.2.2.2.2.2.2

end Slice

namespace Slice

private lemma along_time {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f : ℝ × E → F} (hf : ContDiff ℝ 1 f) (t : ℝ) (x : E) :
    HasDerivAt (fun s => f (s,x)) (fderiv ℝ f (t,x) (1,0)) t :=
  (hf.differentiable one_ne_zero (t,x)).hasFDerivAt.comp_hasDerivAt t
    ((hasDerivAt_id t).prodMk (hasDerivAt_const t x))

private lemma moving_integral {f : ℝ × E → ℝ} (hf : ContDiff ℝ 1 f)
    {r : ℝ → ℝ} (hr : Continuous r) (hoff : ∀ z, r z.1 < ‖z.2‖ → f z = 0) (t : ℝ) :
    Integrable (fun x => fderiv ℝ f (t,x) (1,0)) ∧
    HasDerivAt (fun s => ∫ x, f (s,x)) (∫ x, fderiv ℝ f (t,x) (1,0)) t := by
  let S := Icc (t-1) (t+1)
  have hS : S ∈ 𝓝 t := Icc_mem_nhds (by linarith) (by linarith)
  have hK : IsCompact S := isCompact_Icc
  obtain ⟨B,hB⟩ := hK.bddAbove_image hr.continuousOn
  let K := Metric.closedBall (0:E) B
  have hK' : IsCompact K := isCompact_closedBall _ _
  have hn (s : ℝ) (hs : s ∈ S) (x : E) (hx : x ∉ K) : r s < ‖x‖ := by
    rw [show K = Metric.closedBall (0:E) B from rfl, Metric.mem_closedBall, dist_zero_right, not_le] at hx
    exact lt_of_le_of_lt (hB (mem_image_of_mem _ hs)) hx
  let D (z : ℝ × E) := fderiv ℝ f z (1,0)
  have hD : Continuous D := (hf.continuous_fderiv one_ne_zero).clm_apply continuous_const
  obtain ⟨A,hA⟩ := (hK.prod hK').exists_bound_of_continuousOn hD.continuousOn
  have hf' (s : ℝ) : Continuous (fun x => f (s,x)) :=
    hf.continuous.comp (continuous_const.prodMk continuous_id)
  refine hasDerivAt_integral_of_dominated_loc_of_deriv_le (F := fun s x => f (s,x))
    (F' := fun s x => D (s,x)) (bound := K.indicator (fun _ => A)) hS
    (.of_forall fun s => (hf' s).aestronglyMeasurable)
    ((hf' t).integrable_of_hasCompactSupport (HasCompactSupport.intro hK' fun x hx =>
      hoff (t,x) (hn t (mem_of_mem_nhds hS) x hx)))
    ((hD.comp (continuous_const.prodMk continuous_id)).aestronglyMeasurable)
    (.of_forall ?_) ((continuousOn_const.integrableOn_compact hK').integrable_indicator hK'.measurableSet)
    (.of_forall fun x s _ => along_time hf s x)
  intro x s hs
  by_cases hx : x ∈ K
  · rw [indicator_of_mem hx]; exact hA (s,x) ⟨hs,hx⟩
  have he : f =ᶠ[𝓝 (s,x)] fun _ => 0 := by
    filter_upwards [((isOpen_lt (hr.comp continuous_fst) continuous_snd.norm).mem_nhds
      (show (s,x) ∈ {z : ℝ × E | r z.1 < ‖z.2‖} from hn s hs x hx))] with z hz
    exact hoff z hz
  unfold D
  rw [indicator_of_notMem hx, he.fderiv_eq, fderiv_const_apply, zero_apply, norm_zero]

private def cone_cut (R c : ℝ) (z : ℝ × E) := expNegInvGlue ((R - c*z.1)^2 - ‖z.2‖^2)

private lemma cone_cut_diff (R c : ℝ) : ContDiff ℝ 1 (cone_cut R c) := by
  exact (expNegInvGlue.contDiff (n:=1)).comp
    (((contDiff_const.sub (contDiff_const.mul contDiff_fst)).pow 2).sub (contDiff_snd.norm_sq ℝ))

private lemma cone_cut_off {R c : ℝ} (z : ℝ × E) (h : |R - c*z.1| < ‖z.2‖) :
    cone_cut R c z = 0 := by
  apply expNegInvGlue.zero_of_nonpos
  rw [sub_nonpos, sq_le_sq, abs_of_nonneg (norm_nonneg _)]
  exact h.le

private lemma cone_cut_cpt (R c t : ℝ) : HasCompactSupport (fun x => cone_cut R c (t,x)) := by
  apply HasCompactSupport.intro (isCompact_closedBall (0:E) |R - c*t|)
  intro x hx
  rw [Metric.mem_closedBall, dist_zero_right, not_le] at hx
  exact cone_cut_off (t,x) hx

private lemma glue_increasing : Monotone expNegInvGlue := by
  intro a b hab
  by_cases ha : a ≤ 0
  · rw [expNegInvGlue.zero_of_nonpos ha]; exact expNegInvGlue.nonneg _
  have h := lt_of_not_ge ha
  simp only [expNegInvGlue, ite_eq_right ha, ite_eq_right (not_le.mpr (h.trans_le hab)),
    Real.exp_le_exp, neg_le_neg_iff]
  simpa only [one_div] using one_div_le_one_div_of_le h hab

set_option maxHeartbeats 500000 in
private lemma cone_point {R c M t : ℝ} {ρ : ℝ × E → ℝ} {J : E → E}
    (hρ : ContDiff ℝ 1 ρ) (hr : 0 ≤ R - c*t) (x : E)
    (hb : ‖x‖ ≤ R - c*t → ‖J x‖ ≤ c * ρ (t,x) ∧
      fderiv ℝ ρ (t,x) (1,0) + div3 J x ≤ M * ρ (t,x)) :
    fderiv ℝ (cone_cut R c * ρ) (t,x) (1,0) ≤
      M * (cone_cut R c (t,x) * ρ (t,x)) -
      (cone_cut R c (t,x) * div3 J x + fderiv ℝ (fun y => cone_cut R c (t,y)) x (J x)) := by
  let r := R - c*t
  let d := deriv expNegInvGlue (r^2 - ‖x‖^2)
  have hg : HasDerivAt expNegInvGlue d (r^2 - ‖x‖^2) :=
    ((expNegInvGlue.contDiff (n:=1)).differentiable (by simp) _).hasDerivAt
  have ht : HasDerivAt (fun s => cone_cut R c (s,x)) (d * (2 * r * -c)) t := by
    have h := hg.comp t ((((hasDerivAt_id t).const_mul c).const_sub R).pow 2 |>.sub_const (‖x‖^2))
    simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, id_eq, mul_one] at h
    exact h
  have hs := hg.comp_hasFDerivAt x ((hasFDerivAt_id (𝕜:=ℝ) x).norm_sq.const_sub (r^2))
  have hs' : fderiv ℝ (fun y => cone_cut R c (t,y)) x (J x) = d * -(2 * ⟪x,J x⟫) := by
    erw [hs.fderiv]
    simp only [smul_apply, neg_apply, smul_eq_mul, ContinuousLinearMap.comp_apply,
      ContinuousLinearMap.id_apply, innerSL_apply_apply, id_eq, nsmul_eq_mul, Nat.cast_ofNat]
  have ht' := (along_time ((cone_cut_diff R c).mul hρ) t x).unique (ht.mul (along_time hρ t x))
  erw [ht', hs']
  by_cases hx : ‖x‖ ≤ r
  · obtain ⟨hj,he⟩ := hb hx
    have hc : 0 ≤ cone_cut R c (t,x) := expNegInvGlue.nonneg _
    have hd : 0 ≤ d := glue_increasing.deriv_nonneg
    have hflux : -⟪x,J x⟫ ≤ r * (c * ρ (t,x)) :=
      (neg_le_abs _).trans ((abs_real_inner_le_norm _ _).trans
        (mul_le_mul hx hj (norm_nonneg _) hr))
    linarith only [mul_le_mul_of_nonneg_left he hc, mul_le_mul_of_nonneg_left hflux hd]
  have h0 : cone_cut R c (t,x) = 0 :=
    cone_cut_off (t,x) (by rw [abs_of_nonneg hr]; exact lt_of_not_ge hx)
  have hd : d = 0 := by
    apply IsLocalMin.deriv_eq_zero
    exact Filter.Eventually.of_forall fun y => h0.le.trans (expNegInvGlue.nonneg y)
  simp [h0, hd]

private lemma cone_balance {R c M t : ℝ} {ρ : ℝ × E → ℝ} {J : E → E}
    (hρ : ContDiff ℝ 1 ρ) (hJ : ContDiff ℝ 1 J) (hr : 0 ≤ R - c*t)
    (hb : ∀ x, ‖x‖ ≤ R - c*t → ‖J x‖ ≤ c * ρ (t,x) ∧
      fderiv ℝ ρ (t,x) (1,0) + div3 J x ≤ M * ρ (t,x)) :
    (∫ x, fderiv ℝ (cone_cut R c * ρ) (t,x) (1,0)) ≤ M * ∫ x, cone_cut R c (t,x) * ρ (t,x) := by
  let a (x : E) := cone_cut R c (t,x)
  have ha : ContDiff ℝ 1 a := (cone_cut_diff R c).comp (contDiff_const.prodMk contDiff_id)
  have hk : HasCompactSupport a := cone_cut_cpt R c t
  have h1 : Integrable (fun x => M * (a x * ρ (t,x))) :=
    ((ha.continuous.mul (hρ.continuous.comp (continuous_const.prodMk continuous_id))).integrable_of_hasCompactSupport
      hk.mul_right).const_mul M
  have h2 : Integrable (fun x => a x * div3 J x) :=
    (ha.continuous.mul (div_cont hJ)).integrable_of_hasCompactSupport hk.mul_right
  have h3 : Integrable (fun x => fderiv ℝ a x (J x)) := by
    apply ((ha.continuous_fderiv one_ne_zero).clm_apply hJ.continuous).integrable_of_hasCompactSupport
    apply (hk.fderiv ℝ).mono
    intro x hx h
    exact hx (by change fderiv ℝ a x (J x) = 0; rw [h]; rfl)
  have h4 := (moving_integral ((cone_cut_diff R c).mul hρ)
    (r := fun s => |R - c*s|) (by fun_prop)
    (fun z hz => by rw [cone_cut_off z hz,zero_mul]) t).1
  refine (integral_mono h4 (h1.sub (h2.add h3)) (fun x => cone_point hρ hr x (hb x))).trans ?_
  simp only [Pi.sub_apply, Pi.add_apply]
  erw [integral_sub h1 (h2.add h3), integral_add h2 h3, parts hJ ha hk, neg_add_cancel,
    sub_zero, integral_const_mul]

private lemma cone_density {R c M b : ℝ} {ρ : ℝ × E → ℝ} {J : ℝ × E → E}
    (hρ : ContDiff ℝ 1 ρ) (hJ : ContDiff ℝ 1 J)
    (hr : ∀ t ∈ Ico 0 b, 0 ≤ R - c*t) (hi : ∀ x, ρ (0,x) = 0)
    (hb : ∀ t ∈ Ico 0 b, ∀ x, ‖x‖ ≤ R - c*t → 0 ≤ ρ (t,x) ∧
      ‖J (t,x)‖ ≤ c * ρ (t,x) ∧ fderiv ℝ ρ (t,x) (1,0) +
      div3 (fun y => J (t,y)) x ≤ M * ρ (t,x)) :
    ∀ t ∈ Ico 0 b, ∀ x, ‖x‖ < R - c*t → ρ (t,x) = 0 := by
  let H (t : ℝ) := ∫ x, cone_cut R c (t,x) * ρ (t,x)
  let D (t : ℝ) := ∫ x, fderiv ℝ (cone_cut R c * ρ) (t,x) (1,0)
  have hD (t : ℝ) : HasDerivAt H (D t) t :=
    (moving_integral ((cone_cut_diff R c).mul hρ) (r := fun s => |R - c*s|)
      (by fun_prop) (fun z hz => by rw [cone_cut_off z hz,zero_mul]) t).2
  have hM (t : ℝ) (ht : t ∈ Ico 0 b) : D t ≤ M * H t :=
    cone_balance hρ (hJ.comp (contDiff_const.prodMk contDiff_id)) (hr t ht)
      (fun x hx => (hb t ht x hx).2)
  let W (t : ℝ) := Real.exp (-M*t) * H t
  have hW (t : ℝ) : HasDerivAt W
      (Real.exp (-M*t) * (-M * 1) * H t + Real.exp (-M*t) * D t) t :=
    ((hasDerivAt_id t).const_mul (-M)).exp.mul (hD t)
  have hanti : AntitoneOn W (Ico 0 b) := by
    have hw : Differentiable ℝ W := fun t => (hW t).differentiableAt
    refine antitoneOn_of_deriv_nonpos (convex_Ico _ _) hw.continuous.continuousOn hw.differentiableOn ?_
    intro t ht
    rw [(hW t).deriv]
    linarith only [mul_le_mul_of_nonneg_left (hM t (interior_subset ht)) (Real.exp_pos (-M*t)).le]
  intro t ht x hx
  have hle := hanti (left_mem_Ico.mpr (ht.1.trans_lt ht.2)) ht ht.1
  have h0 : H 0 = 0 := by simp [H,hi]
  change Real.exp (-M*t) * H t ≤ Real.exp (-M*0) * H 0 at hle
  rw [h0,mul_zero] at hle
  have hle' := nonpos_of_mul_nonpos_right hle (Real.exp_pos _)
  have hw : Continuous (fun y => cone_cut R c (t,y) * ρ (t,y)) :=
    ((cone_cut_diff R c).mul hρ).continuous.comp (continuous_const.prodMk continuous_id)
  have hn (y : E) : 0 ≤ cone_cut R c (t,y) * ρ (t,y) := by
    by_cases hy : ‖y‖ ≤ R - c*t
    · exact mul_nonneg (expNegInvGlue.nonneg _) (hb t ht y hy).1
    rw [cone_cut_off (t,y) (by rw [abs_of_nonneg (hr t ht)]; exact lt_of_not_ge hy), zero_mul]
  by_contra hne
  have hwx : 0 < cone_cut R c (t,x) :=
    expNegInvGlue.pos_of_pos (sub_pos.mpr ((sq_lt_sq₀ (norm_nonneg x) (hr t ht)).mpr hx))
  exact hle'.not_gt (integral_pos_of_integrable_nonneg_nonzero hw
    (hw.integrable_of_hasCompactSupport (cone_cut_cpt R c t).mul_right) hn
    (x := x) (mul_ne_zero hwx.ne' hne))

set_option maxHeartbeats 600000 in
theorem cone_zero {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (Y : ℝ × E → F) (hy : ContDiff ℝ 1 Y) (p : F) (Good : Set F) (hGood : Good ∈ 𝓝 p)
    (ρ : ℝ × E → ℝ) (J : ℝ × E → E) (hρ : ContDiff ℝ 1 ρ) (hJ : ContDiff ℝ 1 J)
    (T : ℝ) (hT : 0 ≤ T) (c : ℝ) (hc : 0 < c) (C : ℝ × E → ℝ) (hC : Continuous C)
    (hinit : ∀ x, Y (0,x) = p ∧ ρ (0,x) = 0)
    (hbound : ∀ t ∈ Icc 0 T, ∀ x, Y (t,x) ∈ Good → 0 ≤ ρ (t,x) ∧
      ‖J (t,x)‖ ≤ c * ρ (t,x) ∧ fderiv ℝ ρ (t,x) (1,0) +
      div3 (fun y => J (t,y)) x ≤ C (t,x) * ρ (t,x) ∧
      (ρ (t,x) = 0 → fderiv ℝ Y (t,x) (1,0) = 0)) :
    ∀ t ∈ Icc 0 T, ∀ x, Y (t,x) = p ∧ ρ (t,x) = 0 := by
  intro t ht x
  let R := ‖x‖ + c*T
  let K := {z : ℝ × E | z.1 ∈ Icc 0 T ∧ ‖z.2‖ ≤ R - c*z.1}
  have hK : IsCompact K := by
    refine ((isCompact_Icc (a := (0:ℝ)) (b := T)).prod (isCompact_closedBall (0:E) R)).of_isClosed_subset
      ((isClosed_Icc.preimage continuous_fst).inter (isClosed_le continuous_snd.norm
        (continuous_const.sub (continuous_const.mul continuous_fst)))) ?_
    rintro ⟨s,y⟩ ⟨hs,hy'⟩
    refine ⟨hs, ?_⟩
    rw [Metric.mem_closedBall, dist_zero_right]
    exact hy'.trans (sub_le_self _ (mul_nonneg hc.le hs.1))
  have hbase : (0,x) ∈ K := by
    refine ⟨left_mem_Icc.mpr hT, ?_⟩
    change ‖x‖ ≤ ‖x‖ + c*T - c*0
    simpa only [mul_zero,sub_zero] using le_add_of_nonneg_right (a := ‖x‖) (mul_nonneg hc.le hT)
  obtain ⟨z₀,_,hM⟩ := hK.exists_isMaxOn ⟨_,hbase⟩ hC.continuousOn
  let M := C z₀
  have step (b : ℝ) (hb : b ∈ Icc 0 T)
      (hbefore : ∀ s ∈ Ico 0 b, ∀ y : E, ‖y‖ ≤ R - c*s → Y (s,y) ∈ Good)
      (y : E) (hyb : ‖y‖ ≤ R - c*b) : Y (b,y) = p ∧ ρ (b,y) = 0 := by
    rcases hb.1.eq_or_lt with he | hpos
    · subst b; exact hinit y
    have hsT {s : ℝ} (hs : s ∈ Ico 0 b) : s ∈ Icc 0 T := ⟨hs.1,hs.2.le.trans hb.2⟩
    have hry (s : ℝ) (hs : s ∈ Ico 0 b) : ‖y‖ < R - c*s :=
      hyb.trans_lt (sub_lt_sub_left (mul_lt_mul_of_pos_left hs.2 hc) _)
    have hz : EqOn (fun s => ρ (s,y)) (fun _ => 0) (Ico 0 b) := by
      have hden := cone_density (R:=R) (c:=c) (b:=b) (M:=M) hρ hJ
        (fun s hs => (norm_nonneg y).trans (hry s hs).le) (fun z => (hinit z).2)
        (fun s hs z hz => by
          obtain ⟨hn,hj,he,_⟩ := hbound s (hsT hs) z (hbefore s hs z hz)
          have hm : C (s,z) ≤ M := hM (show (s,z) ∈ K from ⟨hsT hs,hz⟩)
          exact ⟨hn,hj,he.trans (mul_le_mul_of_nonneg_right hm hn)⟩)
      exact fun s hs => hden s hs y (hry s hs)
    have hyder (s : ℝ) (hs : s ∈ Ico 0 b) : HasDerivAt (fun u => Y (u,y)) 0 s := by
      have hd := (hbound s (hsT hs) y (hbefore s hs y (hry s hs).le)).2.2.2 (hz hs)
      exact hd ▸ along_time hy s y
    have hconst : EqOn (fun s => Y (s,y)) (fun _ => p) (Ico 0 b) := by
      intro s hs
      have hn := (convex_Ico (𝕜:=ℝ) 0 b).norm_image_sub_le_of_norm_deriv_le
        (f:=fun u => Y (u,y)) (C:=0) (fun u hu => (hyder u hu).differentiableAt)
        (fun u hu => by rw [(hyder u hu).deriv,norm_zero]) (left_mem_Ico.mpr hpos) hs
      rw [zero_mul] at hn
      exact (sub_eq_zero.mp (norm_eq_zero.mp (le_antisymm hn (norm_nonneg _)))).trans (hinit y).1
    have hmem : b ∈ closure (Ico 0 b) := by
      rw [closure_Ico hpos.ne]; exact right_mem_Icc.mpr hpos.le
    exact ⟨hconst.closure (hy.continuous.comp (continuous_id.prodMk continuous_const))
        continuous_const hmem,
      hz.closure (hρ.continuous.comp (continuous_id.prodMk continuous_const)) continuous_const hmem⟩
  have hstay : ∀ z ∈ K, Y z ∈ interior Good := by
    by_contra! hex
    let B := K ∩ (Y ⁻¹' interior Good)ᶜ
    have hB : IsCompact B := hK.inter_right (isOpen_interior.preimage hy.continuous).isClosed_compl
    obtain ⟨z,hz,hbad⟩ := hex
    obtain ⟨⟨b,y⟩,⟨⟨hb,hyb⟩,hout⟩,hmin⟩ :=
      hB.exists_isMinOn ⟨z,hz,hbad⟩ continuous_fst.continuousOn
    have he : Y (b,y) = p := by
      refine (step b hb ?_ y hyb).1
      intro s hs w hw
      apply interior_subset
      by_contra hnot
      have hsw : (s,w) ∈ B := ⟨⟨⟨hs.1,hs.2.le.trans hb.2⟩,hw⟩,hnot⟩
      exact hs.2.not_ge (hmin hsw)
    apply hout
    change Y (b,y) ∈ interior Good
    rw [he]
    exact mem_interior_iff_mem_nhds.mpr hGood
  refine step t ht (fun s hs y hy' =>
    interior_subset (hstay (s,y) ⟨⟨hs.1,hs.2.le.trans ht.2⟩,hy'⟩)) x ?_
  unfold R
  linarith only [mul_le_mul_of_nonneg_left ht.2 hc.le]

end Slice

namespace Slice
open Real
namespace Flow

def profile (σ R r : ℝ) : ℝ :=
  (1 + cosh (2 * σ * R)) / (cosh (2 * σ * r) + cosh (2 * σ * R))

def wall (σ R : ℝ) (V X : ℝ → ℝ) (z : ℝ × E) : ℝ :=
  V z.1 * profile σ R ‖z.2 - EuclideanSpace.single 0 (X z.1)‖

theorem profile_eq_tanh {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) (r : ℝ) :
    profile σ R r = (tanh (σ*(r+R)) - tanh (σ*(r-R))) / (2 * tanh (σ*R)) := by
  let a := σ*r
  let c := σ*R
  have h₁ : 1 + cosh (2*c) = 2 * cosh c ^ 2 := by
    rw [cosh_two_mul]; linarith [cosh_sq_sub_sinh_sq c]
  have h₂ : cosh (2*a) + cosh (2*c) = 2 * cosh (a+c) * cosh (a-c) := by
    rw [show 2*a = (a+c)+(a-c) by ring, show 2*c = (a+c)-(a-c) by ring, cosh_add (a+c) (a-c), cosh_sub (a+c) (a-c)]; ring
  have h₃ : sinh (a+c) * cosh (a-c) - cosh (a+c) * sinh (a-c) = 2 * sinh c * cosh c := by
    rw [← sinh_sub, show a+c-(a-c) = 2*c by ring, sinh_two_mul]
  unfold profile
  rw [mul_assoc 2 σ R, mul_assoc 2 σ r, mul_add σ, mul_sub σ, h₁, h₂]
  change _ = (tanh (a+c) - tanh (a-c)) / (2 * tanh c)
  have hs := sinh_pos_iff.mpr (show 0 < c from mul_pos hσ hR)
  simp only [tanh_eq_sinh_div_cosh]
  rw [div_sub_div _ _ (cosh_pos _).ne' (cosh_pos _).ne', h₃]
  field_simp

theorem wall_bound (σ R : ℝ) (V X : ℝ → ℝ) (z : ℝ × E) : |wall σ R V X z| ≤ |V z.1| := by
  unfold wall profile
  rw [abs_mul, abs_of_pos (by positivity : 0 < (1 + cosh (2*σ*R)) / _)]
  apply mul_le_of_le_one_right (abs_nonneg _)
  rw [div_le_iff₀ (by positivity), one_mul]
  exact add_le_add_left (one_le_cosh _) _

private theorem wall_transverse {σ R : ℝ} {V X : ℝ → ℝ} {b : ℝ × E → ℝ}
    (hσ : 0 < σ) (hb : ContDiff ℝ 1 b) (hw : b = wall σ R V X) (t : ℝ)
    (hz : ∀ x, fderiv ℝ b (t,x) (0, EuclideanSpace.single 1 1) = 0) : V t = 0 := by
  let c : E := EuclideanSpace.single 0 (X t)
  let e : E := EuclideanSpace.single 1 1
  let γ := fun r : ℝ => (t, c + r • e)
  have hγ : HasDerivAt γ (0,e) 1 := by
    simpa only [one_smul, id_eq] using (hasDerivAt_const (1:ℝ) t).prodMk
      (((hasDerivAt_id (1:ℝ)).smul_const e).const_add c)
  have h₀ := (hb.differentiable one_ne_zero (γ 1)).hasFDerivAt.comp_hasDerivAt 1 hγ
  rw [show fderiv ℝ b (γ 1) (0,e) = 0 from hz _] at h₀
  let C := cosh (2*σ*R)
  have hC : 0 < C := cosh_pos _
  have hd := ((hasDerivAt_id (1:ℝ)).const_mul (2*σ)).cosh.add_const C
  have hp := ((hasDerivAt_const (1:ℝ) (1+C)).div hd (by positivity)).const_mul (V t)
  have heq : (b ∘ γ) =ᶠ[𝓝 (1:ℝ)] fun r => V t * ((1+C) / (cosh (2*σ*r)+C)) := by
    filter_upwards [lt_mem_nhds (show (0:ℝ) < 1 by norm_num)] with r hr
    rw [hw]
    change V t * profile σ R ‖c + r • e - c‖ = _
    have he : ‖e‖ = 1 := by simp [e, EuclideanSpace.single, PiLp.norm_single]
    rw [add_sub_cancel_left, norm_smul, he, mul_one, Real.norm_of_nonneg hr.le]
    rfl
  have he := (hp.congr_of_eventuallyEq heq).unique h₀
  simp only [id_eq, mul_one, zero_mul, zero_sub] at he
  have hs := sinh_pos_iff.mpr (show 0 < 2*σ by positivity)
  exact (mul_eq_zero.mp he).resolve_right
    (div_ne_zero (neg_ne_zero.mpr (by positivity)) (by positivity))

theorem noFlight {σ R T : ℝ} {V X : ℝ → ℝ} {u b ρ : ℝ × E → ℝ}
    (hσ : 0 < σ) (hT : 0 < T) (hb : ContDiff ℝ 1 b)
    (hw : b = wall σ R V X)
    (hh : ∀ t ∈ Icc 0 T, ∀ x, hamDensity u b (t,x) = ρ (t,x))
    (hu1 : ∀ t ∈ Icc 0 T, ∀ x, u (t,x) = 1)
    (hρ : ∀ t ∈ Icc 0 T, ∀ x, ρ (t,x) = 0) : ∀ t ∈ Icc 0 T, V t = 0 := by
  have hzero (t : ℝ) (ht : t ∈ Ioo 0 T) (x : E) :
      fderiv ℝ b (t,x) (0, EuclideanSpace.single 1 1) = 0 := by
    have hc : u =ᶠ[𝓝 (t,x)] fun _ => 1 := by
      filter_upwards [continuousAt_fst.eventually (isOpen_Ioo.eventually_mem ht)] with z hz
      exact hu1 _ (Ioo_subset_Icc_self hz) _
    have hd (i : Fin 3) :
        (fun z => fderiv ℝ u z (0, EuclideanSpace.single i 1)) =ᶠ[𝓝 (t,x)] fun _ => 0 := by
      filter_upwards [hc.fderiv (𝕜:=ℝ)] with z hz
      rw [hz, fderiv_const_apply]; rfl
    have hd₂ (i : Fin 3) : fderiv ℝ (fun z => fderiv ℝ u z (0, EuclideanSpace.single i 1)) (t,x) = 0 :=
      (hd i).fderiv_eq.trans (fderiv_const_apply _)
    have he := (hh t (Ioo_subset_Icc_self ht) x).trans (hρ t (Ioo_subset_Icc_self ht) x)
    simp only [hamDensity, hd₂, hc.fderiv_eq, hc.eq_of_nhds,
      fderiv_const_apply, zero_apply, zero_pow (by decide : 2 ≠ 0),
      Finset.sum_const_zero, one_pow, mul_zero, sub_zero, add_zero, one_mul] at he
    nlinarith [sq_nonneg (fderiv ℝ b (t,x) (0, EuclideanSpace.single 2 1))]
  intro t ht
  apply wall_transverse hσ hb hw t
  intro x
  have hz : EqOn (fun s => fderiv ℝ b (s,x) (0, EuclideanSpace.single 1 1))
      (fun _ => 0) (Ioo 0 T) := fun s hs => hzero s hs x
  apply hz.closure _ continuous_const
  · rwa [closure_Ioo hT.ne]
  · exact ((hb.continuous_fderiv one_ne_zero).comp (continuous_id.prodMk continuous_const)).clm_apply continuous_const

end Flow

end Slice

namespace Slice.Flow
variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

private theorem frame_bounds (s : Frame F) (hp : 0 ≤ s.potential) :
    0 ≤ s.rho ∧ ‖s.mom‖ ≤ s.rho ∧ |s.trace| ≤ 4 * s.rho ∧
    (∀ i, |s.stress i 0| ≤ 3 * s.rho) ∧ (s.rho = 0 → s.w = 0 ∧ s.a 0 = 0) := by
  let d := ∑ i, ‖s.a i‖ ^ 2
  have hn (i : Fin 3) (_ : i ∈ Finset.univ) : 0 ≤ ‖s.a i‖ ^ 2 := sq_nonneg _
  have hd : 0 ≤ d := Finset.sum_nonneg hn
  have hi (i : Fin 3) : ‖s.a i‖ ^ 2 ≤ d := Finset.single_le_sum hn (Finset.mem_univ i)
  have hw := sq_nonneg ‖s.w‖
  have he : ‖s.w‖ ^ 2 + d ≤ 2 * s.rho := by unfold Frame.rho d; linarith
  have hr : 0 ≤ s.rho := by linarith
  refine ⟨hr, ?_, ?_, ?_, ?_⟩
  · apply (sq_le_sq₀ (norm_nonneg _) hr).mp
    rw [EuclideanSpace.real_norm_sq_eq]
    calc
      _ ≤ ∑ i, ‖s.w‖ ^ 2 * ‖s.a i‖ ^ 2 := by
        apply Finset.sum_le_sum
        intro i _
        rw [← mul_pow]
        exact sq_le_sq.mpr ((abs_real_inner_le_norm s.w (s.a i)).trans (le_abs_self _))
      _ = ‖s.w‖ ^ 2 * d := (Finset.mul_sum ..).symm
      _ ≤ _ := by nlinarith only [sq_nonneg (‖s.w‖ ^ 2 - d),
            pow_le_pow_left₀ (add_nonneg hw hd) he 2]
  · have ht : s.trace = d + 3 * (‖s.w‖ ^ 2 - s.rho) - s.rho := by
      simp [Frame.trace, Frame.stress, Finset.sum_add_distrib, d, mul_sub]
    rw [ht, abs_le]; constructor <;> linarith
  · intro i
    have hia : |inner ℝ (s.a i) (s.a 0)| ≤ 2 * s.rho := by
      apply (abs_real_inner_le_norm _ _).trans
      nlinarith only [he, hw, hi i, hi 0, sq_nonneg (‖s.a i‖ - ‖s.a 0‖)]
    unfold Frame.stress
    refine (abs_add_le _ _).trans ?_
    split_ifs
    · have : |‖s.w‖^2 - s.rho| ≤ s.rho := abs_le.mpr ⟨by linarith, by linarith⟩
      linarith
    · rw [abs_zero]; linarith
  · intro hz
    constructor <;> apply norm_eq_zero.mp <;> apply sq_eq_zero_iff.mp <;>
      linarith [hi 0, sq_nonneg ‖s.a 0‖]

private def coefficient (u b : ℝ × E → ℝ) (z : ℝ × E) :=
  4 * |fderiv ℝ u z (normalDir b z) / u z| + 3 * ∑ i, |fderiv ℝ b z (0, leg i)|

private theorem coefficient_cont {u b : ℝ × E → ℝ} (hu : ContDiff ℝ 2 u)
    (hb : ContDiff ℝ 1 b) (hpos : ∀ z, 0 < u z) : Continuous (coefficient u b) := by
  have hd : Continuous (normalDir b) := continuous_const.prodMk (hb.continuous.smul continuous_const)
  have ha := ((hu.continuous_fderiv (by norm_num)).clm_apply hd).div hu.continuous
    (fun z => (hpos z).ne')
  exact (continuous_const.mul ha.abs).add (continuous_const.mul
    (continuous_finsetSum _ fun i _ => ((hb.continuous_fderiv one_ne_zero).clm_apply continuous_const).abs))

private theorem work_bound (u b : ℝ × E → ℝ) (s : ℝ × E → Frame F) (z : ℝ × E)
    (ht : |(s z).trace| ≤ 4 * (s z).rho) (hb : ∀ i, |(s z).stress i 0| ≤ 3 * (s z).rho) :
    work u b s z ≤ coefficient u b z * energy u s z := by
  let r := (s z).rho
  let a := fderiv ℝ u z (normalDir b z) / u z
  let d (i : Fin 3) := fderiv ℝ b z (0, leg i)
  have hsum : |∑ i, d i * (s z).stress i 0| ≤ (∑ i, |d i|) * (3*r) := by
    apply (Finset.abs_sum_le_sum_abs _ _).trans
    rw [Finset.sum_mul]
    exact Finset.sum_le_sum (fun i _ => by rw [abs_mul]; exact mul_le_mul_of_nonneg_left (hb i) (abs_nonneg _))
  unfold work energy
  rw [mul_left_comm (coefficient u b z)]
  apply mul_le_mul_of_nonneg_left _ (show 0 ≤ weight u z by unfold weight; positivity)
  apply (le_abs_self _).trans
  apply (abs_sub _ _).trans
  rw [abs_mul]
  apply (add_le_add (mul_le_mul_of_nonneg_left ht (abs_nonneg a)) hsum).trans
  change |a| * (4*r) + (∑ i, |d i|) * (3*r) ≤ (4*|a| + 3 * ∑ i, |d i|) * r
  exact le_of_eq (by ring)

private theorem current_bound (u b : ℝ × E → ℝ) (s : ℝ × E → Frame F) (z : ℝ × E)
    (B : ℝ) (hb : |b z| ≤ B) (hr : 0 ≤ (s z).rho) (hm : ‖(s z).mom‖ ≤ (s z).rho) :
    ‖current u b s z‖ ≤ (B + 1) * energy u s z := by
  have hleg : ‖leg 0‖ = 1 := by
    simp [leg]
  have hw : 0 ≤ weight u z := by unfold weight; positivity
  unfold current energy
  rw [norm_smul_of_nonneg hw, mul_left_comm (B+1)]
  apply mul_le_mul_of_nonneg_left _ hw
  apply (norm_sub_le _ _).trans
  rw [norm_smul, Real.norm_eq_abs, abs_mul, abs_of_nonneg hr, hleg, mul_one, add_mul, one_mul]
  exact add_le_add (mul_le_mul_of_nonneg_right hb hr) hm

private theorem marker_zero {u b : ℝ × E → ℝ} {Y : ℝ × E → F} {K : F → F →ₗ[ℝ] F}
    {P : F → ℝ} {z : ℝ × E} (hu : 0 < u z) (hK : Function.Injective (K (Y z)))
    (hw : (frame u b Y K P z).w = 0) (ha : (frame u b Y K P z).a 0 = 0) :
    fderiv ℝ Y z (1,0) = 0 := by
  have h (v : ℝ × E) (hv : u z • K (Y z) (fderiv ℝ Y z v) = 0) : fderiv ℝ Y z v = 0 := by
    apply hK
    rw [map_zero]
    exact (smul_eq_zero.mp hv).resolve_left hu.ne'
  rw [show ((1,0) : ℝ × E) = normalDir b z - b z • ((0, leg 0) : ℝ × E) by
        ext <;> simp [normalDir], map_sub, map_smul, h _ hw, h _ ha, smul_zero, sub_zero]

private theorem initial_energy {u b : ℝ × E → ℝ} {Y : ℝ × E → F} {q : E → ℝ} {g : E → E}
    {K : F → F →ₗ[ℝ] F} {P : F → ℝ} {p : F} (hy : ContDiff ℝ 1 Y) (x : E)
    (hv : VacuumData u Y q g P p x) : energy u (frame u b Y K P) (0,x) = 0 := by
  obtain ⟨_, _, _, _, ht, hd, hp⟩ := hv
  have hi : HasFDerivAt (fun y : E => ((0:ℝ), y)) (ContinuousLinearMap.inr ℝ ℝ E) x :=
    (hasFDerivAt_const (𝕜 := ℝ) (0:ℝ) x).prodMk (hasFDerivAt_id x)
  have he : fderiv ℝ (snap Y) x = (fderiv ℝ Y (0,x)).comp (ContinuousLinearMap.inr ℝ ℝ E) :=
    ((hy.differentiable one_ne_zero _).hasFDerivAt.comp x hi).fderiv
  have hs (v : E) : fderiv ℝ Y (0,x) (0,v) = 0 := by
    change (fderiv ℝ Y (0,x)).comp (ContinuousLinearMap.inr ℝ ℝ E) v = _
    rw [← he, hd]; rfl
  have hn : fderiv ℝ Y (0,x) (normalDir b (0,x)) = 0 := by
    unfold vel at ht
    rw [show normalDir b (0,x) = ((1,0):ℝ × E) + (0,b (0,x) • leg 0) by simp [normalDir],
      map_add, ht, hs, zero_add]
  unfold snap at hp
  simp [energy, Frame.rho, frame, hn, hs, hp]

end Slice.Flow

namespace Slice.Flow
variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

theorem scalar_no_flight
    {u b : ℝ × E → ℝ} {Y : ℝ × E → F} {q : E → ℝ} {g : E → E}
    {K : F → F →ₗ[ℝ] F} {P : F → ℝ} {p : F} {A : F → ℝ}
    {V X : ℝ → ℝ} {σ R T : ℝ} (h : ScalarSlab u b Y q g K P p A V X σ R T) :
    (∀ x, VacuumData u Y q g P p x) ∧
      ∀ t ∈ Icc 0 T, V t = 0 ∧ ∀ x, Y (t,x) = p ∧ u (t,x) = 1 ∧ (frame u b Y K P (t,x)).rho = 0 := by
  have hvac := scalar_rigidity h.initial
  have hA : A p = 1 := by
    rw [← (hvac 0).2.2.2.1]
    exact (h.coupling (0,0)).symm.trans (hvac 0).1
  have hwall : b = wall σ R V X := by
    funext z
    rw [h.shift, wall, profile_eq_tanh h.width h.radius]
    rfl
  let s := frame u b Y K P
  have hw (z : ℝ × E) : 0 < weight u z := by
    have := h.positive z
    unfold weight; positivity
  have hz (z : ℝ × E) (he : energy u s z = 0) : (s z).rho = 0 :=
    (mul_eq_zero.mp he).resolve_left (hw z).ne'
  obtain ⟨B,hB⟩ := (isCompact_Icc (a:=(0:ℝ)) (b:=T)).exists_bound_of_continuousOn
    h.pulse.continuous.continuousOn
  have hB0 := (norm_nonneg _).trans (hB 0 ⟨le_rfl,h.duration.le⟩)
  have he : ∀ t ∈ Icc 0 T, ∀ x, Y (t,x) = p ∧ energy u s (t,x) = 0 := by
    refine cone_zero Y h.initial.hy p {y | 0 ≤ P y} h.initial.pot (energy u s) (current u b s)
      h.densityReg h.currentReg T h.duration.le (B+1) (by linarith) (coefficient u b)
      (coefficient_cont h.initial.hu h.shiftReg h.positive) ?_ ?_
    · intro x
      exact ⟨(hvac x).2.2.2.1, initial_energy h.initial.hy x (hvac x)⟩
    intro t ht x hx
    have hb : |b (t,x)| ≤ B := by
      rw [hwall]
      exact (wall_bound σ R V X (t,x)).trans (hB t ht)
    obtain ⟨hr,hm,htr,hst,hzero⟩ := frame_bounds (s (t,x)) hx
    refine ⟨mul_nonneg (hw _).le hr, current_bound u b s _ B hb hr hm,
      (h.conserved t ht x).le.trans (work_bound u b s _ htr hst), ?_⟩
    intro he
    obtain ⟨htime,hspace⟩ := hzero (hz _ he)
    exact marker_zero (P:=P) (b:=b) (Y:=Y) (K:=K) (h.positive (t,x))
      (h.initial.hK _) htime hspace
  have hu : ∀ t ∈ Icc 0 T, ∀ x, u (t,x) = 1 := by
    intro t ht x
    rw [h.coupling, (he t ht x).1, hA]
  have hr (t) (ht : t ∈ Icc 0 T) (x) : (s (t,x)).rho = 0 := hz _ (he t ht x).2
  have hv := noFlight (ρ := fun z => (s z).rho) h.width h.duration h.shiftReg hwall h.ham hu hr
  exact ⟨hvac, fun t ht => ⟨hv t ht, fun x => ⟨(he t ht x).1, hu t ht x, hr t ht x⟩⟩⟩

end Slice.Flow
