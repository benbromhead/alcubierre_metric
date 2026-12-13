import Mathlib

noncomputable section
open Set Filter Topology MeasureTheory
open scoped ContDiff
namespace Plane

abbrev E := Fin 4 → ℝ
abbrev P := Fin 2 → ℝ
abbrev Shift := E → P

def pt (t : ℝ) (u : P) (z : ℝ) : E := ![t, u 0, u 1, z]
def e (i : Fin 4) : E := Pi.single i 1
def D (i : Fin 4) (f : E → ℝ) (p : E) : ℝ := fderiv ℝ f p (e i)
end Plane

namespace Lens
open Plane


def AxisFlow (b : Shift) (d a : ℝ) (X : ℝ → P → P) : Prop :=
  ContDiff ℝ ∞ (Function.uncurry X) ∧ X a = id ∧
  ∀ t y, HasDerivAt (fun s => X s y) (b (pt t (X t y) (t+d))) t


abbrev Mom := Fin 3 → ℝ

def rho (p : Mom) : ℝ := Real.sqrt (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2)

def kick (i : Fin 2) (r : ℝ) : Mom := ![r * (Pi.single i (1 : ℝ) : P) 0,
  r * (Pi.single i (1 : ℝ) : P) 1, 1]

-- Hamiltonian |p| + b¹ p₀ + b² p₁, in coordinate time. The initial
-- momentum is e_z + r e_i. The exit is compared to a flat spatial ball.
structure HamiltonTilt (b : Shift) (d a : ℝ) (y : P) (i : Fin 2) (F : ℝ → P)
    (X : ℝ → ℝ → E) (Y : ℝ → ℝ → Mom) : Prop where
  sx : ContDiff ℝ ∞ (Function.uncurry X)
  sy : ContDiff ℝ ∞ (Function.uncurry Y)
  baseX : ∀ t, X 0 t = pt t (F t) (t + d)
  baseY : ∀ t, Y 0 t = ![0, 0, 1]
  startX : ∀ᶠ r in 𝓝 0, X r a = pt a y (a + d)
  startY : ∀ᶠ r in 𝓝 0, Y r a = kick i r
  vel : ∀ᶠ r in 𝓝 0, ∀ t, 0 < rho (Y r t) ∧ HasDerivAt (X r)
    ![1, b (X r t) 0 + Y r t 0 / rho (Y r t), b (X r t) 1 + Y r t 1 / rho (Y r t),
      Y r t 2 / rho (Y r t)] t
  force : ∀ᶠ r in 𝓝 0, ∀ t, HasDerivAt (Y r) (fun j : Fin 3 =>
    -(D j.succ (fun q => b q 0) (X r t) * Y r t 0 +
      D j.succ (fun q => b q 1) (X r t) * Y r t 1)) t



def distSq (a d : ℝ) (y : P) (x : E) : ℝ :=
  (x 1 - y 0)^2 + (x 2 - y 1)^2 + (x 3 - (a + d))^2

def NoAdvance (a c d : ℝ) (y : P) (X : ℝ → ℝ → E) : Prop :=
  ∀ᶠ r in 𝓝 0, distSq a d y (X r c) ≤ (c - a)^2


abbrev Mat := Matrix (Fin 2) (Fin 2) ℝ
def A (X : P → P) (y : P) : Mat := fun i j => fderiv ℝ X y (Pi.single j 1) i
def J (X : P → P) (y : P) : ℝ := (A X y).det
def traceInv (M : Mat) : ℝ := (∑ i, ∑ j, M i j ^ 2) / M.det ^ 2


theorem axis_outside {b : Shift} {d a c : ℝ} {X : ℝ → P → P}
    (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hX : AxisFlow b d a X) :
    ∃ L : Set P, IsCompact L ∧ ∀ t ∈ Icc a c, ∀ y ∉ L, X t y = y := by
  let proj : E → P := fun p => ![p 1,p 2]
  have hproj : Continuous proj := by
    apply continuous_pi
    intro i
    fin_cases i <;> simp [proj] <;> fun_prop
  refine ⟨_, hc.isCompact.image hproj, ?_⟩
  intro t ht y hy
  let v : ℝ → P → P := fun s u => b (pt s u (s+d))
  have hv (s : ℝ) : v s y = 0 := by
    by_contra h
    refine hy ⟨_,subset_tsupport b h,?_⟩
    funext i
    fin_cases i <;> rfl
  obtain ⟨k,hk⟩ := ContDiff.lipschitzWith_of_hasCompactSupport hc hb (by simp)
  have hl (s : ℝ) : LipschitzWith k (v s) := by
    apply lipschitzWith_iff_dist_le_mul.mpr
    intro u w
    refine (hk.dist_le_mul _ _).trans (mul_le_mul_of_nonneg_left ?_ k.coe_nonneg)
    apply (dist_pi_le_iff dist_nonneg).mpr
    intro i
    fin_cases i
    · simp [pt]
    · exact dist_le_pi_dist u w 0
    · exact dist_le_pi_dist u w 1
    · simp [pt]
  refine ODE_solution_unique_of_mem_Icc_right (v := v) (s := fun _ => univ)
    (f := fun s => X s y) (g := fun _ => y) (fun s _ => (hl s).lipschitzOnWith)
    (fun s _ => (hX.2.2 s y).continuousAt.continuousWithinAt)
    (fun s _ => (hX.2.2 s y).hasDerivWithinAt) (fun _ _ => mem_univ _)
    continuousOn_const ?_ (fun _ _ => mem_univ _) ?_ ht
  · intro s _
    simp only [hv]
    exact (hasDerivAt_const s y).hasDerivWithinAt
  · exact congrFun hX.2.1 y

private theorem axis_smooth {b : Shift} {d a : ℝ} {X : ℝ → P → P}
    (hX : AxisFlow b d a X) (t : ℝ) : ContDiff ℝ ∞ (X t) :=
  hX.1.comp (contDiff_const.prodMk contDiff_id)

private theorem compact_diagonal {f : P → P} (hf : ContDiff ℝ ∞ f) {L : Set P} (hL : IsCompact L)
    (ho : ∀ y ∉ L, f y = y) (hd : ∀ y i, A f y i i ≤ 1) : f = id := by
  funext y i
  let ℓ : ℝ → P := fun s => y + s • (Pi.single i (1:ℝ) : P)
  let g : ℝ → ℝ := fun s => f (ℓ s) i - ℓ s i
  have hg (s : ℝ) : HasDerivAt g (A f (ℓ s) i i - 1) s := by
    have hl : HasDerivAt ℓ (Pi.single i 1) s := by
      simpa only [one_smul] using ((hasDerivAt_id' s).smul_const (Pi.single i (1:ℝ) : P)).const_add y
    have h₁ := hasDerivAt_pi.mp (((hf.differentiable (by simp) _).hasFDerivAt).comp_hasDerivAt s hl) i
    have h₂ := hasDerivAt_pi.mp hl i
    rw [Pi.single_eq_same] at h₂
    exact h₁.sub h₂
  have hm : Antitone g := antitone_of_deriv_nonpos (fun s => (hg s).differentiableAt)
    (fun s => by rw [(hg s).deriv]; exact sub_nonpos.mpr (hd _ _))
  obtain ⟨C,hC⟩ := hL.exists_bound_of_continuousOn (continuous_apply i).continuousOn
  let R := |C| + |y i| + 1
  have hR : 0 < R := by unfold R; positivity
  have hout (s : ℝ) (hs : |s| = R) : g s = 0 := by
    have hm' : ℓ s ∉ L := by
      intro hx
      have hl := hC _ hx
      simp [ℓ] at hl
      unfold R at hs
      have htri := abs_sub (y i+s) (y i)
      rw [add_sub_cancel_left] at htri
      linarith [le_abs_self C]
    simp [g,ho _ hm']
  have h₁ := hm hR.le
  have h₂ := hm (neg_nonpos.mpr hR.le)
  rw [hout R (abs_of_pos hR)] at h₁
  rw [hout (-R) (by rw [abs_neg,abs_of_pos hR])] at h₂
  simpa [g,ℓ] using (sub_eq_zero.mp (show f (ℓ 0) i - ℓ 0 i = 0 from le_antisymm h₂ h₁))


theorem axis_A_id (y : P) : A id y = 1 := by
  ext i j
  simp [A, fderiv_id, Pi.single_apply, Matrix.one_apply]

private theorem axis_spatial {X : ℝ → P → P} (hx : ContDiff ℝ ∞ (Function.uncurry X))
    (t : ℝ) (y w : P) : fderiv ℝ (X t) y w =
      fderiv ℝ (Function.uncurry X) (t,y) (0,w) := by
  have hd := ((hx.differentiable (by simp) (t,y)).hasFDerivAt).comp y
    (hasFDerivAt_prodMk_right (𝕜 := ℝ) t y)
  exact congrArg (fun f : P →L[ℝ] P => f w) hd.fderiv

theorem axis_A_cont {X : ℝ → P → P} (hx : ContDiff ℝ ∞ (Function.uncurry X)) :
    Continuous (Function.uncurry (fun t => A (X t))) := by
  apply continuous_matrix
  intro i j
  simp only [Function.uncurry, A, axis_spatial hx]
  exact (continuous_apply i).comp ((hx.continuous_fderiv (by simp)).clm_apply continuous_const)

set_option maxHeartbeats 1200000 in
private theorem axis_mixed {X : ℝ → P → P} (hx : ContDiff ℝ ∞ (Function.uncurry X))
    (t : ℝ) (y w : P) :
    HasDerivAt (fun s => fderiv ℝ (X s) y w)
      (deriv (fun r : ℝ => fderiv ℝ (Function.uncurry X) (t,y+r • w) (1,0)) 0) t := by
  have hdf := (hx.fderiv_right (m:=∞) (by simp)).differentiable (by simp)
  have h₁ : HasDerivAt (fun s => (s,y)) (1,0) t :=
    (hasDerivAt_id' t).prodMk (hasDerivAt_const _ _)
  have h₂ : HasDerivAt (fun r : ℝ => (t,y+r • w)) (0,w) 0 := by
    simpa only [one_smul] using ((hasDerivAt_const (0:ℝ) t).prodMk
      (((hasDerivAt_id' (0:ℝ)).smul_const w).const_add y))
  have hd := ((hdf (t,y)).hasFDerivAt.comp_hasDerivAt t h₁).clm_apply
    (hasDerivAt_const _ ((0:ℝ),w))
  have he := ((hdf _).hasFDerivAt.comp_hasDerivAt 0 h₂).clm_apply
    (hasDerivAt_const _ ((1:ℝ),(0:P)))
  have hsym := (hx.contDiffAt (x := (t,y))).isSymmSndFDerivAt (by simp)
  simp only [Function.comp_def,map_zero,add_zero] at hd
  simp only [Function.comp_def,map_zero,add_zero,zero_smul] at he
  simp only [axis_spatial hx,he.deriv]
  rw [hsym.eq]
  exact hd


private theorem axis_variation {X : ℝ → P → P} {b : Shift} {d a : ℝ} (hb : ContDiff ℝ ∞ b)
    (hX : AxisFlow b d a X) (t : ℝ) (y : P) (i j : Fin 2) :
    HasDerivAt (fun s => A (X s) y i j)
      (D 1 (fun q => b q i) (pt t (X t y) (t+d)) * A (X t) y 0 j +
       D 2 (fun q => b q i) (pt t (X t y) (t+d)) * A (X t) y 1 j) t := by
  let w : P := Pi.single j 1
  have he (z : P) : fderiv ℝ (Function.uncurry X) (t,z) (1,0) = b (pt t (X t z) (t+d)) := by
    have hl : HasDerivAt (fun s => (s,z)) (1,0) t :=
      (hasDerivAt_id' t).prodMk (hasDerivAt_const _ _)
    exact (((hX.1.differentiable (by simp) _).hasFDerivAt).comp_hasDerivAt t hl).unique (hX.2.2 t z)
  have hmix := axis_mixed hX.1 t y w
  simp_rw [he] at hmix
  let v := fderiv ℝ (X t) y w
  have hline : HasDerivAt (fun r : ℝ => X t (y+r • w)) v 0 := by
    have h := (((axis_smooth hX t).differentiable (by simp) _).hasFDerivAt).comp_hasDerivAt 0
      (((hasDerivAt_id' (0:ℝ)).smul_const w).const_add y)
    simpa only [v,Function.comp_def,one_smul,zero_smul,add_zero] using h
  have hpt : HasDerivAt (fun r : ℝ => pt t (X t (y+r • w)) (t+d)) (pt 0 v 0) 0 := by
    apply hasDerivAt_pi.mpr
    intro k
    fin_cases k
    · exact hasDerivAt_const _ _
    · exact hasDerivAt_pi.mp hline 0
    · exact hasDerivAt_pi.mp hline 1
    · exact hasDerivAt_const _ _
  have hdb := ((hb.differentiable (by simp) _).hasFDerivAt).comp_hasDerivAt 0 hpt
  have hd := hdb.deriv
  simp only [Function.comp_def,zero_smul,add_zero] at hd
  rw [hd] at hmix
  have hv : pt 0 v 0 = v 0 • e 1 + v 1 • e 2 := by
    funext k; fin_cases k <;> norm_num [pt,e,Pi.single_apply]
  rw [hv,map_add,map_smul,map_smul] at hmix
  have hm := hasDerivAt_pi.mp hmix i
  unfold D
  rw [fderiv_apply (hb.differentiable (by simp) _) i]
  simpa only [A,v,w,Pi.add_apply,Pi.smul_apply,smul_eq_mul,mul_comm,
    ContinuousLinearMap.comp_apply,ContinuousLinearMap.proj_apply] using hm


theorem axis_pos {b : Shift} {a d : ℝ} {X : ℝ → P → P}
    (hb : ContDiff ℝ ∞ b) (hX : AxisFlow b d a X) (y : P) (t : ℝ) : 0 < J (X t) y := by
  let p := fun s => pt s (X s y) (s+d)
  let θ := fun s => D 1 (fun q => b q 0) (p s) + D 2 (fun q => b q 1) (p s)
  have hp : Continuous p := by
    have h : Continuous (fun s => X s y) :=
      continuous_iff_continuousAt.mpr (fun s => (hX.2.2 s y).continuousAt)
    apply continuous_pi
    intro i
    fin_cases i
    · exact continuous_id
    · exact (continuous_apply 0).comp h
    · exact (continuous_apply 1).comp h
    · exact continuous_id.add continuous_const
  have hD (i : Fin 4) (k : Fin 2) : Continuous (D i (fun q => b q k)) :=
    ((contDiff_pi.mp hb k).continuous_fderiv (by simp)).clm_apply continuous_const
  have hθ : Continuous θ := ((hD 1 0).add (hD 2 1)).comp hp
  have hd (s : ℝ) : HasDerivAt (fun r => J (X r) y) (θ s * J (X s) y) s := by
    have h := axis_variation hb hX s y
    have hs := ((h 0 0).mul (h 1 1)).sub ((h 0 1).mul (h 1 0))
    simp only [θ,p,J,Matrix.det_fin_two]
    convert hs using 1; ring
  let I := fun s => ∫ r in a..s, θ r
  have h₀ (s : ℝ) : HasDerivAt (fun r => J (X r) y * Real.exp (-I r)) 0 s := by
    have hi : HasDerivAt I (θ s) s := intervalIntegral.integral_hasDerivAt_right
      (hθ.intervalIntegrable _ _) (hθ.stronglyMeasurableAtFilter _ _) hθ.continuousAt
    convert (hd s).mul (hi.fun_neg.exp) using 1; ring
  have he := is_const_of_deriv_eq_zero (fun s => (h₀ s).differentiableAt) (fun s => (h₀ s).deriv) t a
  have hinit : J (X a) y = 1 := by rw [J,hX.2.1,axis_A_id,Matrix.det_one]
  have hgt : 0 < J (X t) y * Real.exp (-I t) := by rw [he,hinit]; positivity
  exact pos_of_mul_pos_left hgt (Real.exp_pos _).le




theorem displacement_compact {f : P → P} {L : Set P} (hL : IsCompact L)
    (hf : ∀ y ∉ L, f y = y) : HasCompactSupport (f - id) := by
  exact HasCompactSupport.intro hL fun y hy => sub_eq_zero.mpr (hf y hy)

theorem matrix_outside {f : P → P} {L : Set P} (hL : IsCompact L)
    (hf : ∀ y ∉ L, f y = y) {y : P} (hy : y ∉ L) : A f y = 1 := by
  have he : f =ᶠ[𝓝 y] id := by
    filter_upwards [hL.isClosed.isOpen_compl.mem_nhds hy] with z hz using hf z hz
  ext i j
  simp [A, he.fderiv_eq, fderiv_id, Pi.single_apply, Matrix.one_apply]

private def partialP (i : Fin 2) (f : P → ℝ) (y : P) : ℝ :=
  fderiv ℝ f y (Pi.single i 1)

private theorem smooth_partialP {f : P → ℝ} (hf : ContDiff ℝ ∞ f) (i : Fin 2) :
    ContDiff ℝ ∞ (partialP i f) :=
  (hf.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const

private def wedge (f g : P → ℝ) (y : P) : ℝ :=
  partialP 0 f y * partialP 1 g y - partialP 1 f y * partialP 0 g y

-- Only f needs compact support; g may be a full coordinate of the map.
private theorem wedge_integral {f g : P → ℝ} (hf : ContDiff ℝ ∞ f)
    (hg : ContDiff ℝ ∞ g) (hc : HasCompactSupport f) :
    Integrable (wedge f g) ∧ (∫ y, wedge f g y) = 0 := by
  have hprod (i j : Fin 2) : Integrable (fun y => partialP i f y * partialP j g y) :=
    ((smooth_partialP hf i).continuous.mul (smooth_partialP hg j).continuous).integrable_of_hasCompactSupport
      (hc.fderiv_apply ℝ (Pi.single i 1)).mul_right
  have hm (y : P) : partialP 0 (partialP 1 g) y = partialP 1 (partialP 0 g) y := by
    have h := (hg.fderiv_right (m := ∞) (by simp)).differentiable (by simp) y
    have he (i j : Fin 2) : partialP i (partialP j g) y =
        fderiv ℝ (fderiv ℝ g) y (Pi.single i 1) (Pi.single j 1) := by
      unfold partialP
      rw [fderiv_clm_apply h (differentiableAt_const (Pi.single j 1))]
      simp
    rw [he, he]
    exact (hg.contDiffAt.isSymmSndFDerivAt (by simp)).eq _ _
  have hi (i j : Fin 2) : (∫ y, f y * partialP i (partialP j g) y) =
      -(∫ y, partialP i f y * partialP j g y) := by
    have hj := smooth_partialP hg j
    apply integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable
      (f := f) (g := partialP j g) (v := Pi.single i 1)
    · exact hprod i j
    · exact (hf.continuous.mul (smooth_partialP hj i).continuous).integrable_of_hasCompactSupport hc.mul_right
    · exact (hf.continuous.mul hj.continuous).integrable_of_hasCompactSupport hc.mul_right
    · exact fun y _ => hf.differentiable (by simp) y
    · exact fun y _ => hj.differentiable (by simp) y
  refine ⟨(hprod 0 1).sub (hprod 1 0), ?_⟩
  unfold wedge
  rw [integral_sub (hprod 0 1) (hprod 1 0), sub_eq_zero]
  apply neg_injective
  rw [← hi, ← hi, funext hm]

-- Expand det DX - 1 as two alternating products, each containing a compact displacement.
theorem area_identity {X : P → P} (hx : ContDiff ℝ ∞ X) (hc : HasCompactSupport (X - id)) :
    (∫ y, J X y - 1) = 0 := by
  let d (i : Fin 2) (y : P) := (X - id : P → P) y i
  have hd (i : Fin 2) : ContDiff ℝ ∞ (d i) := contDiff_pi.mp (hx.sub contDiff_id) i
  have hs (i : Fin 2) : HasCompactSupport (d i) := hc.comp_left (g := fun v : P => v i) rfl
  obtain ⟨h₀, e₀⟩ := wedge_integral (hd 0) (contDiff_pi.mp hx 1) (hs 0)
  obtain ⟨h₁, e₁⟩ := wedge_integral (hd 1) (contDiff_apply ℝ (fun _ : Fin 2 => ℝ) 0) (hs 1)
  have he (y : P) : J X y - 1 = wedge (d 0) (fun q => X q 1) y - wedge (d 1) (fun q => q 0) y := by
    have hX := hx.differentiable (by simp) y
    have hD : DifferentiableAt ℝ (X - id) y := hX.sub differentiableAt_id
    have hπ := (hasFDerivAt_apply (𝕜 := ℝ) 0 y).fderiv
    simp only [J, Matrix.det_fin_two, A, wedge, partialP, d, fderiv_apply hD, fderiv_apply hX,
      fderiv_sub hX differentiableAt_id, fderiv_id, hπ, ContinuousLinearMap.comp_apply,
      ContinuousLinearMap.proj_apply, sub_apply]
    norm_num [Pi.single_apply]
    ring
  simp_rw [he]
  rw [integral_sub h₀ h₁, e₀, e₁, sub_zero]


open scoped Matrix

private def defect (M : Mat) : ℝ := traceInv M + 2*(M.det - 1) - 2

private theorem defect_properties (M : Mat) (h : 0 < M.det) :
    0 ≤ defect M ∧ (defect M = 0 → Mᵀ * M = 1 ∧ ∀ i, M i i ≤ 1) := by
  have he : defect M * M.det^2 = (M 0 0 - M 1 1)^2 + (M 0 1 + M 1 0)^2 +
      2 * M.det * (M.det - 1)^2 := by
    unfold defect traceInv
    simp only [Fin.sum_univ_two]
    field_simp
    rw [Matrix.det_fin_two]
    ring
  have h₀ := sq_nonneg (M 0 0 - M 1 1)
  have h₁ := sq_nonneg (M 0 1 + M 1 0)
  have h₂ := mul_nonneg (show 0 ≤ 2 * M.det by linarith) (sq_nonneg (M.det - 1))
  constructor
  · exact nonneg_of_mul_nonneg_left (he.ge.trans' (add_nonneg (add_nonneg h₀ h₁) h₂)) (sq_pos_of_pos h)
  intro hz
  rw [hz, zero_mul] at he
  have e₀ : M 0 0 = M 1 1 := sub_eq_zero.mp (sq_eq_zero_iff.mp (by linarith only [h₀,h₁,h₂,he]))
  have e₁ : M 0 1 = -M 1 0 := eq_neg_of_add_eq_zero_left (sq_eq_zero_iff.mp (by linarith only [h₀,h₁,h₂,he]))
  have e₂ : M.det = 1 := by
    have H : 2 * M.det * (M.det - 1)^2 = 0 := by linarith only [h₀,h₁,h₂,he]
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp ((mul_eq_zero.mp H).resolve_left (by positivity)))
  rw [Matrix.det_fin_two, e₀, e₁] at e₂
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_two, e₀, e₁] <;> nlinarith
  · intro i
    fin_cases i <;> simp [e₀] <;> nlinarith [sq_nonneg (M 1 0)]

theorem lens_rigid {a c : ℝ} {M : ℝ → P → Mat} (hac : a < c)
    (hm : Continuous (Function.uncurry M))
    (hp : ∀ t ∈ Icc a c, ∀ y, 0 < (M t y).det)
    {L : Set P} (hL : IsCompact L) (hout : ∀ t ∈ Icc a c, ∀ y ∉ L, M t y = 1)
    (ha : ∀ t ∈ Icc a c, (∫ y, (M t y).det - 1) = 0)
    (ht : ∀ y, (∫ t in a..c, traceInv (M t y)) ≤ 2*(c-a)) :
    ∀ t ∈ Icc a c, ∀ y, (M t y)ᵀ * M t y = 1 ∧ ∀ i, M t y i i ≤ 1 := by
  let f (t : ℝ) (y : P) := (M t y).det - 1
  let G (y : P) := ∫ t in a..c, f t y
  have hf : Continuous (Function.uncurry f) := hm.matrix_det.sub continuous_const
  have hz (t : ℝ) (ht : t ∈ Icc a c) (y : P) (hy : y ∉ L) : f t y = 0 := by
    simp [f,hout t ht y hy]
  have hg (y : P) (hy : y ∉ L) : G y = 0 := by
    unfold G
    rw [intervalIntegral.integral_of_le hac.le, ← integral_Icc_eq_integral_Ioc]
    rw [setIntegral_congr_fun measurableSet_Icc (g := fun _ => 0) (fun t h => hz t h y hy)]
    simp
  have hI : Integrable (Function.uncurry f) ((volume.restrict (Icc a c)).prod (volume.restrict L)) := by
    rw [Measure.prod_restrict]
    exact ContinuousOn.integrableOn_compact (isCompact_Icc.prod hL) hf.continuousOn
  have hi : (∫ y, G y) = 0 := by
    rw [← setIntegral_eq_integral_of_forall_compl_eq_zero hg]
    have e : G = fun y => ∫ t in Icc a c, f t y := by
      ext y
      rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hac.le]
    rw [e, ← integral_integral_swap hI]
    rw [setIntegral_congr_fun measurableSet_Icc (g := fun _ => 0) (fun t h =>
      (setIntegral_eq_integral_of_forall_compl_eq_zero (hz t h)).trans (ha t h))]
    simp
  have hgc : Continuous G :=
    intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (f := fun y t => f t y) (hf.comp continuous_swap) a c
  have hgs : HasCompactSupport G := HasCompactSupport.of_support_subset_isCompact hL
    (fun y hy => by by_contra h; exact hy (hg y h))
  have hdef (y : P) : ContinuousOn (fun t => defect (M t y)) (Icc a c) ∧
      (∫ t in a..c, defect (M t y)) ≤ 2 * G y := by
    have cm : Continuous (fun t => M t y) := hm.comp (continuous_id.prodMk continuous_const)
    have ctr : ContinuousOn (fun t => traceInv (M t y)) (Icc a c) := by
      have num : Continuous (fun t => ∑ i, ∑ j, M t y i j ^ 2) :=
        continuous_finsetSum _ (fun i _ => continuous_finsetSum _ (fun j _ => (cm.matrix_elem i j).pow 2))
      exact num.continuousOn.div (cm.matrix_det.pow 2).continuousOn
        (fun t ht => (sq_pos_of_pos (hp t ht y)).ne')
    have cf : Continuous (fun t => 2 * ((M t y).det - 1)) :=
      continuous_const.mul (cm.matrix_det.sub continuous_const)
    refine ⟨(ctr.add cf.continuousOn).sub continuousOn_const, ?_⟩
    rw [← uIcc_of_le hac.le] at ctr
    have j := ctr.intervalIntegrable (μ := volume)
    have k := cf.intervalIntegrable (μ := volume) a c
    unfold defect G f
    rw [intervalIntegral.integral_sub (j.add k) intervalIntegrable_const,
      intervalIntegral.integral_add j k, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const, smul_eq_mul]
    linarith only [ht y]
  have hgn : 0 ≤ G := by
    intro y
    change 0 ≤ G y
    have hj : 0 ≤ ∫ t in a..c, defect (M t y) := intervalIntegral.integral_nonneg hac.le
      (fun t ht => (defect_properties _ (hp t ht y)).1)
    linarith only [hj, (hdef y).2]
  intro t ht' y
  apply (defect_properties _ (hp t ht' y)).2
  by_contra hne
  have hpos := intervalIntegral.integral_pos hac (hdef y).1
    (fun s hs => (defect_properties _ (hp s (Ioc_subset_Icc_self hs) y)).1)
    ⟨t, ht', lt_of_le_of_ne (defect_properties _ (hp t ht' y)).1 (Ne.symm hne)⟩
  have gy : G y ≠ 0 := by linarith only [hpos, (hdef y).2]
  exact hi.not_gt (hgc.integral_pos_of_hasCompactSupport_nonneg_nonzero hgs hgn gy)



section

-- First slot is the tilt, second is time.
set_option maxHeartbeats 600000 in
private lemma commute_tilt {f : ℝ → ℝ → ℝ} (h : ContDiff ℝ ∞ (Function.uncurry f))
    {t : ℝ} {v : ℝ → ℝ} {w : ℝ} (ht : ∀ᶠ r in 𝓝 0, HasDerivAt (f r) (v r) t)
    (hr : HasDerivAt v w 0) : HasDerivAt (fun s => deriv (fun r => f r s) 0) w t := by
  let g := Function.uncurry f
  have hd := h.differentiable (by simp)
  have h2 := (h.fderiv_right (m := ∞) (by simp)).differentiable (by simp)
  have hx (s : ℝ) : deriv (fun r => f r s) 0 = fderiv ℝ g (0,s) (1,0) :=
    ((hd (0,s)).hasFDerivAt.comp_hasDerivAt (f := fun r => (r,s)) (l := g) 0
      ((hasDerivAt_id' (0 : ℝ)).prodMk (hasDerivAt_const 0 s))).deriv
  have hy : HasDerivAt (fun r => fderiv ℝ g (r,t) (0,1)) w 0 := by
    apply hr.congr_of_eventuallyEq
    filter_upwards [ht] with r htr
    exact ((hd (r,t)).hasFDerivAt.comp_hasDerivAt (f := fun s => (r,s)) (l := g) t
      ((hasDerivAt_const t r).prodMk (hasDerivAt_id' t))).unique htr
  have hu := ((h2 (0,t)).hasFDerivAt.comp_hasDerivAt (f := fun r => (r,t)) 0
    ((hasDerivAt_id' (0 : ℝ)).prodMk (hasDerivAt_const 0 t))).clm_apply
      (hasDerivAt_const (0 : ℝ) ((0,1) : ℝ × ℝ))
  have hv := ((h2 (0,t)).hasFDerivAt.comp_hasDerivAt (f := fun s => ((0 : ℝ),s)) t
    ((hasDerivAt_const t (0 : ℝ)).prodMk (hasDerivAt_id' t))).clm_apply
      (hasDerivAt_const t ((1,0) : ℝ × ℝ))
  simp only [hx]
  apply hv.congr_deriv
  rw [← hu.unique hy]
  simp only [map_zero, add_zero, Function.comp_apply]
  exact h.contDiffAt.isSymmSndFDerivAt (by simp) _ _

def vary {n : ℕ} (X : ℝ → ℝ → Fin n → ℝ) (j : Fin n) (t : ℝ) : ℝ :=
  deriv (fun r => X r t j) 0

lemma vary_has {n : ℕ} {X : ℝ → ℝ → Fin n → ℝ}
    (h : ContDiff ℝ ∞ (Function.uncurry X)) (j : Fin n) (t : ℝ) :
    HasDerivAt (fun r => X r t j) (vary X j t) 0 := by
  have hd := (contDiff_pi.mp h j).differentiable (by simp) (0,t)
  exact (hd.hasFDerivAt.comp_hasDerivAt 0
    ((hasDerivAt_id' (0 : ℝ)).prodMk (hasDerivAt_const 0 t))).differentiableAt.hasDerivAt

private lemma const_zero {f : ℝ → ℝ} (hf : ∀ t, HasDerivAt f 0 t) (a t : ℝ) :
    f t = f a := is_const_of_deriv_eq_zero (fun s => (hf s).differentiableAt)
      (fun s => (hf s).deriv) t a

variable {b : Shift} {d a c : ℝ} {y : P} {i : Fin 2} {f : ℝ → P}
    {X : ℝ → ℝ → E} {Y : ℝ → ℝ → Mom}

lemma vary_start (h : HamiltonTilt b d a y i f X Y) (j : Fin 4) : vary X j a = 0 := by
  apply HasDerivAt.deriv
  apply (hasDerivAt_const (0 : ℝ) (pt a y (a+d) j)).congr_of_eventuallyEq
  filter_upwards [h.startX] with r hr
  rw [hr]

lemma vary_startP (h : HamiltonTilt b d a y i f X Y) (j : Fin 2) :
    vary Y j.castSucc a = (Pi.single i 1 : P) j := by
  have hd := (hasDerivAt_id' (0 : ℝ)).mul_const ((Pi.single i 1 : P) j)
  rw [one_mul] at hd
  apply HasDerivAt.deriv
  apply hd.congr_of_eventuallyEq
  filter_upwards [h.startY] with r hr
  rw [hr]
  fin_cases j <;> rfl

lemma vary_rho (h : HamiltonTilt b d a y i f X Y) (t : ℝ) :
    HasDerivAt (fun r => rho (Y r t)) (vary Y 2 t) 0 := by
  have hy (j : Fin 3) := vary_has h.sy j t
  have hh := (((hy 0).fun_pow 2).fun_add ((hy 1).fun_pow 2)).fun_add ((hy 2).fun_pow 2)
  apply (hh.sqrt (by norm_num [h.baseY])).congr_deriv
  norm_num [h.baseY]

lemma vary_z (h : HamiltonTilt b d a y i f X Y) (t : ℝ) : vary X 3 t = 0 := by
  have hz (s : ℝ) : HasDerivAt (vary X 3) 0 s := by
    apply commute_tilt (f := fun r t => X r t 3) (contDiff_pi.mp h.sx 3) (v := fun r => Y r s 2 / rho (Y r s))
    · filter_upwards [h.vel] with r hr
      exact hasDerivAt_pi.mp (hr s).2 3
    · apply ((vary_has h.sy 2 s).fun_div (vary_rho h s) (by norm_num [rho, h.baseY])).congr_deriv
      norm_num [rho, h.baseY]
  exact (const_zero hz a t).trans (vary_start h 3)

lemma vary_time (h : HamiltonTilt b d a y i f X Y) (t : ℝ) : vary X 0 t = 0 := by
  have hz (s : ℝ) : HasDerivAt (vary X 0) 0 s := by
    apply commute_tilt (f := fun r t => X r t 0) (contDiff_pi.mp h.sx 0) (v := fun _ => 1)
    · filter_upwards [h.vel] with r hr
      exact hasDerivAt_pi.mp (hr s).2 0
    · exact hasDerivAt_const _ _
  exact (const_zero hz a t).trans (vary_start h 0)

private lemma vary_X (h : HamiltonTilt b d a y i f X Y) (t : ℝ) :
    HasDerivAt (fun r => X r t) (fun j => vary X j t) 0 :=
  hasDerivAt_pi.mpr fun j => vary_has h.sx j t

private lemma vary_b (hb : ContDiff ℝ ∞ b) (h : HamiltonTilt b d a y i f X Y) (t : ℝ) (j : Fin 2) :
    HasDerivAt (fun r => b (X r t) j)
      (D 1 (fun q => b q j) (pt t (f t) (t+d)) * vary X 1 t +
       D 2 (fun q => b q j) (pt t (f t) (t+d)) * vary X 2 t) 0 := by
  apply (((contDiff_pi.mp hb j).differentiable (by simp) _).hasFDerivAt.comp_hasDerivAt 0
    (vary_X h t)).congr_deriv
  have hv : (fun j => vary X j t) = vary X 1 t • e 1 + vary X 2 t • e 2 := by
    funext k; fin_cases k <;> norm_num [e, Pi.single_apply, vary_time h, vary_z h]
  rw [hv, map_add, map_smul, map_smul, h.baseX]
  simp [D, mul_comm]

theorem tilt_position (hb : ContDiff ℝ ∞ b) (h : HamiltonTilt b d a y i f X Y)
    (t : ℝ) (j : Fin 2) :
    HasDerivAt (vary X j.castSucc.succ)
      (D 1 (fun q => b q j) (pt t (f t) (t+d)) * vary X 1 t +
       D 2 (fun q => b q j) (pt t (f t) (t+d)) * vary X 2 t + vary Y j.castSucc t) t := by
  apply commute_tilt (f := fun r s => X r s j.castSucc.succ) (contDiff_pi.mp h.sx _)
    (v := fun r => b (X r t) j + Y r t j.castSucc / rho (Y r t))
  · filter_upwards [h.vel] with r hr
    have hh := hasDerivAt_pi.mp (hr t).2 j.castSucc.succ
    fin_cases j <;> exact hh
  · apply (vary_b hb h t j).fun_add
    apply ((vary_has h.sy j.castSucc t).fun_div (vary_rho h t)
      (by norm_num [rho, h.baseY])).congr_deriv
    fin_cases j <;> norm_num [rho, h.baseY]

theorem tilt_momentum (hb : ContDiff ℝ ∞ b) (h : HamiltonTilt b d a y i f X Y)
    (t : ℝ) (j : Fin 3) :
    HasDerivAt (vary Y j)
      (-(D j.succ (fun q => b q 0) (pt t (f t) (t+d)) * vary Y 0 t +
         D j.succ (fun q => b q 1) (pt t (f t) (t+d)) * vary Y 1 t)) t := by
  apply commute_tilt (f := fun r s => Y r s j) (contDiff_pi.mp h.sy _)
    (v := fun r => -(D j.succ (fun q => b q 0) (X r t) * Y r t 0 +
      D j.succ (fun q => b q 1) (X r t) * Y r t 1))
  · filter_upwards [h.force] with r hr
    exact hasDerivAt_pi.mp (hr t) j
  · have hd (k : Fin 2) : ContDiff ℝ ∞ (D j.succ (fun q => b q k)) :=
      ((contDiff_pi.mp hb k).fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const
    have he (k : Fin 2) := ((hd k).differentiable (by simp) _).hasFDerivAt.comp_hasDerivAt 0
      (vary_X h t)
    apply ((((he 0).fun_mul (vary_has h.sy 0 t)).fun_add
        ((he 1).fun_mul (vary_has h.sy 1 t))).fun_neg).congr_deriv
    simp [h.baseY, h.baseX]

variable {F : ℝ → P → P}

-- The adjoint momentum variation pairs constantly with a transported column.
lemma tilt_column (hb : ContDiff ℝ ∞ b) (ha : A (F a) y = 1)
    (hd : ∀ t (k j : Fin 2), HasDerivAt (fun s => A (F s) y k j)
      (D 1 (fun q => b q k) (pt t (F t y) (t+d)) * A (F t) y 0 j +
       D 2 (fun q => b q k) (pt t (F t y) (t+d)) * A (F t) y 1 j) t)
    (h : HamiltonTilt b d a y i (fun t => F t y) X Y) (t : ℝ) (j : Fin 2) :
    vary Y 0 t * A (F t) y 0 j + vary Y 1 t * A (F t) y 1 j = (Pi.single i 1 : P) j := by
  have hz (s : ℝ) : HasDerivAt (fun r =>
      vary Y 0 r * A (F r) y 0 j + vary Y 1 r * A (F r) y 1 j) 0 s := by
    apply (((tilt_momentum hb h s 0).fun_mul (hd s 0 j)).fun_add
      ((tilt_momentum hb h s 1).fun_mul (hd s 1 j))).congr_deriv
    norm_num
    ring
  refine (const_zero hz a t).trans ?_
  rw [ha, show vary Y 0 a = _ from vary_startP h 0, show vary Y 1 a = _ from vary_startP h 1]
  fin_cases j <;> norm_num [Matrix.one_apply] <;> rfl

-- Green's identity for the linearized Hamilton equations, valid for different tilts.
private lemma tilt_pair {j : Fin 2} {U : ℝ → ℝ → E} {V : ℝ → ℝ → Mom}
    (hb : ContDiff ℝ ∞ b) (h : HamiltonTilt b d a y i f X Y)
    (k : HamiltonTilt b d a y j f U V) (t : ℝ) :
    HasDerivAt (fun r => vary Y 0 r * vary U 1 r + vary Y 1 r * vary U 2 r)
      (vary Y 0 t * vary V 0 t + vary Y 1 t * vary V 1 t) t := by
  apply (((tilt_momentum hb h t 0).fun_mul (tilt_position hb k t 0)).fun_add
    ((tilt_momentum hb h t 1).fun_mul (tilt_position hb k t 1))).congr_deriv
  norm_num
  ring

theorem tilt_gram (c : ℝ) {j : Fin 2} {U : ℝ → ℝ → E} {V : ℝ → ℝ → Mom}
    (hb : ContDiff ℝ ∞ b) (h : HamiltonTilt b d a y i f X Y)
    (k : HamiltonTilt b d a y j f U V) :
    (∫ t in a..c, vary Y 0 t * vary V 0 t + vary Y 1 t * vary V 1 t) =
    vary Y 0 c * vary U 1 c + vary Y 1 c * vary U 2 c := by
  have hy (l : Fin 3) : Continuous (vary Y l) :=
    continuous_iff_continuousAt.mpr fun t => (tilt_momentum hb h t l).continuousAt
  have hv (l : Fin 3) : Continuous (vary V l) :=
    continuous_iff_continuousAt.mpr fun t => (tilt_momentum hb k t l).continuousAt
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => tilt_pair hb h k t)
    (((hy 0).mul (hv 0) |>.add ((hy 1).mul (hv 1))).intervalIntegrable a c)]
  simp [vary_start k]

theorem tilt_diagonal (hb : ContDiff ℝ ∞ b) (h : HamiltonTilt b d a y i f X Y)
    (he : ∀ j : Fin 2, deriv (fun r => Y r c j.castSucc) 0 = (Pi.single i 1 : P) j) :
    vary X i.castSucc.succ c = ∫ t in a..c, (vary Y 0 t)^2 + (vary Y 1 t)^2 := by
  simp only [pow_two]
  rw [tilt_gram c hb h h, show vary Y 0 c = _ from he 0, show vary Y 1 c = _ from he 1]
  fin_cases i <;> norm_num [Pi.single_apply]

end

private lemma tilt_cofactor (M : Mat) (x y u v : ℝ)
    (h : x * M 0 0 + y * M 1 0 = u) (k : x * M 0 1 + y * M 1 1 = v) :
    (x^2 + y^2) * M.det^2 = (u * M 1 1 - v * M 1 0)^2 + (v * M 0 0 - u * M 0 1)^2 := by
  rw [← h, ← k, Matrix.det_fin_two]
  ring

theorem tilt_trace {a c : ℝ} {M : ℝ → Mat} {Y : Fin 2 → ℝ → ℝ → Mom}
    (hp : ∀ t, 0 < (M t).det) (hy : ∀ i j, Continuous (vary (Y i) j))
    (hcol : ∀ i t (j : Fin 2), vary (Y i) 0 t * M t 0 j + vary (Y i) 1 t * M t 1 j = (Pi.single i 1 : P) j)
    (hd : ∀ i, (∫ t in a..c, (vary (Y i) 0 t)^2 + (vary (Y i) 1 t)^2) ≤ c-a) :
    (∫ t in a..c, traceInv (M t)) ≤ 2*(c-a) := by
  let q (i : Fin 2) (t : ℝ) := (vary (Y i) 0 t)^2 + (vary (Y i) 1 t)^2
  have hi (i : Fin 2) : IntervalIntegrable (q i) volume a c :=
    (((hy i 0).pow 2).add ((hy i 1).pow 2)).intervalIntegrable a c
  have he : (fun t => traceInv (M t)) = fun t => q 0 t + q 1 t := by
    funext t
    apply (div_eq_iff (pow_ne_zero 2 (hp t).ne')).mpr
    unfold q
    rw [add_mul, tilt_cofactor _ _ _ _ _ (hcol 0 t 0) (hcol 0 t 1),
      tilt_cofactor _ _ _ _ _ (hcol 1 t 0) (hcol 1 t 1)]
    norm_num [Fin.sum_univ_two, Pi.single_apply]
    ring
  rw [he, intervalIntegral.integral_add (hi 0) (hi 1), two_mul]
  exact add_le_add (hd 0) (hd 1)



section
private lemma long_prod {u v : ℝ → ℝ} (hu : ContDiffAt ℝ ∞ u 0) (hv : ContDiffAt ℝ ∞ v 0) :
    HasDerivAt (deriv (fun r => u r * v r))
      (deriv (deriv u) 0 * v 0 + deriv u 0 * deriv v 0 +
      (deriv u 0 * deriv v 0 + u 0 * deriv (deriv v) 0)) 0 := by
  have du := (hu.derivWithin (m := ∞) (by simp)).differentiableAt (by simp)
  have dv := (hv.derivWithin (m := ∞) (by simp)).differentiableAt (by simp)
  apply ((du.hasDerivAt.fun_mul (hv.differentiableAt (by simp)).hasDerivAt).fun_add
    ((hu.differentiableAt (by simp)).hasDerivAt.fun_mul dv.hasDerivAt)).congr_of_eventuallyEq
  filter_upwards [hu.of_le (m := 1) (by simp) |>.eventually (by simp), hv.of_le (m := 1) (by simp) |>.eventually (by simp)] with r hr hs
  exact ((hr.differentiableAt (by simp)).hasDerivAt.fun_mul (hs.differentiableAt (by simp)).hasDerivAt).deriv

private lemma long_speed {u v z : ℝ → ℝ} (hu : ContDiffAt ℝ ∞ u 0)
    (hv : ContDiffAt ℝ ∞ v 0) (hz : ContDiffAt ℝ ∞ z 0)
    (hu0 : u 0 = 0) (hv0 : v 0 = 0) (hz0 : z 0 = 1) :
    HasDerivAt (deriv (fun r => z r / Real.sqrt (u r ^ 2 + v r ^ 2 + z r ^ 2)))
      (-(deriv u 0 ^ 2 + deriv v 0 ^ 2)) 0 := by
  let R := fun r => Real.sqrt (u r ^ 2 + v r ^ 2 + z r ^ 2)
  have hR : ContDiffAt ℝ ∞ R 0 := (((hu.pow 2).add (hv.pow 2)).add (hz.pow 2)).sqrt
    (by norm_num [hu0,hv0,hz0])
  let g := fun r => (R r * (R r + z r))⁻¹
  have hg : ContDiffAt ℝ ∞ g 0 := (hR.mul (hR.add hz)).inv (by norm_num [R,hu0,hv0,hz0])
  have g0 : g 0 = 2⁻¹ := by norm_num [g,R,hu0,hv0,hz0]
  let f := fun r => u r * u r + v r * v r
  have hf : ContDiffAt ℝ ∞ f 0 := (hu.mul hu).add (hv.mul hv)
  have df := ((hu.differentiableAt (by simp)).hasDerivAt.fun_mul
    (hu.differentiableAt (by simp)).hasDerivAt).fun_add
    ((hv.differentiableAt (by simp)).hasDerivAt.fun_mul (hv.differentiableAt (by simp)).hasDerivAt)
  have ddf := (long_prod hu hu).fun_add (long_prod hv hv)
  have ef : deriv f =ᶠ[𝓝 0] fun r => deriv (fun s => u s * u s) r + deriv (fun s => v s * v s) r := by
    filter_upwards [hu.of_le (m := 1) (by simp) |>.eventually (by simp), hv.of_le (m := 1) (by simp) |>.eventually (by simp)] with r hr hs
    exact deriv_add ((hr.differentiableAt (by simp)).mul (hr.differentiableAt (by simp)))
      ((hs.differentiableAt (by simp)).mul (hs.differentiableAt (by simp)))
  have eq : (fun r => z r / R r) =ᶠ[𝓝 0] fun r => 1 - f r * g r := by
    filter_upwards [hR.continuousAt.eventually_ne (show R 0 ≠ 0 by norm_num [R,hu0,hv0,hz0]),
      (hR.add hz).continuousAt.eventually_ne (show R 0 + z 0 ≠ 0 by norm_num [R,hu0,hv0,hz0])] with r hr hs
    have sq : R r ^ 2 = _ := Real.sq_sqrt (show 0 ≤ u r ^ 2 + v r ^ 2 + z r ^ 2 by positivity)
    dsimp [g,f] at *
    field_simp
    nlinarith
  have eq' : deriv (fun r => z r / R r) =ᶠ[𝓝 0] fun r => -deriv (fun s => f s * g s) r := by
    apply eq.deriv.trans
    filter_upwards [(hf.mul hg).of_le (m := 1) (by simp) |>.eventually (by simp)] with r hr
    exact ((hr.differentiableAt (by simp)).hasDerivAt.const_sub 1).deriv
  apply HasDerivAt.congr_of_eventuallyEq _ eq'
  apply (long_prod hf hg).fun_neg.congr_deriv
  rw [ef.deriv_eq, ddf.deriv, g0]
  dsimp [f]
  rw [df.deriv,hu0,hv0]
  ring

private lemma long_smooth {f : ℝ → ℝ → ℝ} (hf : ContDiff ℝ ∞ (Function.uncurry f)) :
    ContDiff ℝ ∞ (Function.uncurry (fun r t => deriv (fun x => f x t) r)) := by
  convert (hf.fderiv_right (m := ∞) (by simp)).clm_apply
    (contDiff_const (c := ((1,0) : ℝ × ℝ))) using 1
  funext ⟨r,t⟩
  exact (((hf.differentiable (by simp)) (r,t)).hasFDerivAt.comp_hasDerivAt
    (f := fun x => (x,t)) r ((hasDerivAt_id' r).prodMk (hasDerivAt_const r t))).deriv

private lemma long_commute {f : ℝ → ℝ → ℝ} (hf : ContDiff ℝ ∞ (Function.uncurry f))
    (t : ℝ) {v : ℝ → ℝ} {w : ℝ} (ht : ∀ᶠ r in 𝓝 0, HasDerivAt (f r) (v r) t)
    (hv : ContDiffAt ℝ ∞ v 0) (hw : HasDerivAt (deriv v) w 0) :
    HasDerivAt (fun s => deriv (deriv (fun r => f r s)) 0) w t := by
  apply commute_tilt (f := fun r s => deriv (fun x => f x s) r) (long_smooth hf) _ hw
  filter_upwards [eventually_eventually_nhds.mpr ht, hv.of_le (m := 1) (by simp) |>.eventually (by simp)] with r hr hd
  let g := fun x s => f (x+r) s
  have hg : ContDiff ℝ ∞ (Function.uncurry g) :=
    hf.comp ((contDiff_fst.add contDiff_const).prodMk contDiff_snd)
  have he (s : ℝ) : deriv (fun x => g x s) 0 = deriv (fun x => f x s) r := by
    have hx : ContDiff ℝ ∞ (fun x => f x s) := hf.comp (contDiff_id.prodMk contDiff_const)
    simpa [g,Function.comp_def] using (((hx.differentiable (by simp)) (0+r)).hasDerivAt.comp 0
      ((hasDerivAt_id' (0 : ℝ)).add_const r)).deriv
  simp_rw [← he]
  apply commute_tilt hg (v := fun x => v (x+r))
  · exact (show Tendsto (fun x : ℝ => x+r) (𝓝 0) (𝓝 r) by
      simpa using (continuousAt_id (x := (0 : ℝ))).add_const r |>.tendsto).eventually hr
  · simpa [Function.comp_def] using ((hd.differentiableAt (by simp)).hasDerivAt.comp_of_eq 0
      ((hasDerivAt_id' (0 : ℝ)).add_const r) (by simp))

theorem tilt_longitudinal {b : Shift} {d a : ℝ} {y : P} {i : Fin 2} {F : ℝ → P}
    {X : ℝ → ℝ → E} {Y : ℝ → ℝ → Mom} (h : HamiltonTilt b d a y i F X Y) (c : ℝ) :
    HasDerivAt (deriv (fun ε => X ε c 3))
      (-(∫ t in a..c, ∑ j : Fin 2, (deriv (fun ε => Y ε t j.castSucc) 0)^2)) 0 := by
  let Z := fun t => deriv (deriv (fun r => X r t 3)) 0
  have dz (t : ℝ) : HasDerivAt Z (-((vary Y 0 t)^2 + (vary Y 1 t)^2)) t := by
    have hy (j : Fin 3) : ContDiffAt ℝ ∞ (fun r => Y r t j) 0 :=
      ((contDiff_pi.mp h.sy j).comp (contDiff_id.prodMk (contDiff_const (c := t)))).contDiffAt
    apply long_commute (f := fun r s => X r s 3) (contDiff_pi.mp h.sx 3) t
      (v := fun r => Y r t 2 / rho (Y r t))
    · filter_upwards [h.vel] with r hr
      exact hasDerivAt_pi.mp (hr t).2 3
    · exact (hy 2).div ((((hy 0).pow 2).add ((hy 1).pow 2)).add ((hy 2).pow 2) |>.sqrt
        (by norm_num [h.baseY])) (by norm_num [rho,h.baseY])
    · exact long_speed (hy 0) (hy 1) (hy 2) (by simp [h.baseY]) (by simp [h.baseY]) (by simp [h.baseY])
  have cy (j : Fin 3) : Continuous (vary Y j) :=
    (long_smooth (f := fun r s => Y r s j) (contDiff_pi.mp h.sy j)).continuous.comp
      (continuous_const.prodMk continuous_id)
  have za : Z a = 0 := by
    have eq : (fun r => X r a 3) =ᶠ[𝓝 0] fun _ => pt a y (a+d) 3 := by
      filter_upwards [h.startX] with r hr using congrFun hr 3
    exact eq.deriv.deriv_eq.trans (by simp)
  have hx : ContDiff ℝ ∞ (fun r => X r c 3) :=
    (contDiff_pi.mp h.sx 3).comp (contDiff_id.prodMk contDiff_const)
  apply ((hx.contDiffAt.derivWithin (m := ∞) (by simp)).differentiableAt (by simp)).hasDerivAt.congr_deriv
  have int := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => dz t)
    ((((cy 0).pow 2).add ((cy 1).pow 2)).neg.intervalIntegrable a c)
  rw [za,sub_zero,intervalIntegral.integral_neg] at int
  simp only [Fin.sum_univ_two]
  exact int.symm
end




private lemma max_second_nonpos {f g : ℝ → ℝ} {q : ℝ} (hf : ∀ r, HasDerivAt f (g r) r)
    (hg : HasDerivAt g q 0) (hm : IsLocalMax f 0) : q ≤ 0 := by
  by_contra! hq
  have hz := hm.hasDerivAt_eq_zero (hf 0)
  have hs : ∀ᶠ r in 𝓝[>] (0 : ℝ), 0 < g r ∧ f r ≤ f 0 := by
    have hu : ∀ᶠ r in 𝓝 0, f r ≤ f 0 := hm
    filter_upwards [hg.tendsto_slope_zero_right.eventually (lt_mem_nhds hq),
      hu.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with r hr hf' hpos
    simp only [zero_add, hz, sub_zero, smul_eq_mul] at hr
    exact ⟨pos_of_mul_pos_right hr (inv_nonneg.mpr (le_of_lt hpos)), hf'⟩
  obtain ⟨r, hr, hsub⟩ := mem_nhdsGT_iff_exists_Ioc_subset.mp hs
  have hle := (hsub (show r ∈ Ioc (0 : ℝ) r from ⟨hr, le_rfl⟩)).2
  have hcont : Continuous f := continuous_iff_continuousAt.mpr fun t => (hf t).continuousAt
  obtain ⟨t, ht, he⟩ := exists_hasDerivAt_eq_slope f g hr hcont.continuousOn (fun x _ => hf x)
  have hpos := (hsub (show t ∈ Ioc (0 : ℝ) r from ⟨ht.1, ht.2.le⟩)).1
  rw [he] at hpos
  exact hpos.not_ge (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hle) (sub_nonneg.mpr (le_of_lt hr)))

section
variable {b : Shift} {d a c : ℝ} {y : P} {i : Fin 2} {f : ℝ → P}
    {X : ℝ → ℝ → E} {Y : ℝ → ℝ → Mom}

theorem endpoint_ball_sq (h : HamiltonTilt b d a y i f X Y) (hc : f c = y)
    (hn : NoAdvance a c d y X) :
    (deriv (fun r => X r c 1) 0)^2 + (deriv (fun r => X r c 2) 0)^2 ≤
      -(c-a) * deriv (deriv (fun r => X r c 3)) 0 := by
  let x (j : Fin 4) (r : ℝ) := X r c j
  let G (j : Fin 4) (u r : ℝ) := 2 * (x j r - u) * deriv (x j) r
  have hx (j : Fin 4) : ContDiff ℝ ∞ (x j) :=
    (contDiff_pi.mp h.sx j).comp (contDiff_id.prodMk contDiff_const)
  have hdx (j : Fin 4) (r : ℝ) := ((hx j).differentiable (by simp) r).hasDerivAt
  have h₁ (j : Fin 4) (u r : ℝ) : HasDerivAt (fun s => (x j s - u)^2) (G j u r) r := by
    simpa [G] using ((hdx j r).sub_const u).fun_pow 2
  have h₂ (j : Fin 4) (u : ℝ) : HasDerivAt (G j u)
      (2 * deriv (x j) 0 * deriv (x j) 0 + 2 * (x j 0 - u) * deriv (deriv (x j)) 0) 0 := by
    have h' := ((contDiff_infty_iff_deriv.mp (hx j)).2.differentiable (by simp) 0).hasDerivAt
    exact (((hdx j 0).sub_const u).const_mul 2).mul h'
  have he : distSq a d y (X 0 c) = (c - a)^2 := by
    simp [h.baseX c, hc, distSq, pt]
  have hm : IsLocalMax (fun r => distSq a d y (X r c)) 0 := by
    filter_upwards [hn] with r hr
    exact hr.trans_eq he.symm
  have hbnd := max_second_nonpos (fun r =>
    ((h₁ 1 (y 0) r).add (h₁ 2 (y 1) r)).add (h₁ 3 (a+d) r))
    (((h₂ 1 (y 0)).add (h₂ 2 (y 1))).add (h₂ 3 (a+d))) hm
  have hv (j : Fin 4) : x j 0 = pt c y (c + d) j := by simp [x, h.baseX c, hc]
  rw [hv 1, hv 2, hv 3] at hbnd
  simp [pt] at hbnd
  change (deriv (x 1) 0)^2 + (deriv (x 2) 0)^2 ≤ -(c-a) * deriv (deriv (x 3)) 0
  nlinarith [sq_nonneg (deriv (x 3) 0)]


theorem no_advance_column (h : HamiltonTilt b d a y i f X Y) (hc : f c = y)
    (hn : NoAdvance a c d y X) :
    (vary X 1 c)^2 + (vary X 2 c)^2 ≤ (c-a) *
      (∫ t in a..c, (vary Y 0 t)^2 + (vary Y 1 t)^2) := by
  have hsq := endpoint_ball_sq h hc hn
  rw [(tilt_longitudinal h c).deriv, neg_mul_neg] at hsq
  simp only [Fin.sum_univ_two] at hsq
  exact hsq

theorem no_advance_diag (hac : a < c) (hb : ContDiff ℝ ∞ b)
    (h : HamiltonTilt b d a y i f X Y) (hc : f c = y)
    (he : ∀ j : Fin 2, deriv (fun r => Y r c j.castSucc) 0 = (Pi.single i 1 : P) j)
    (hn : NoAdvance a c d y X) :
    (∫ t in a..c, (vary Y 0 t)^2 + (vary Y 1 t)^2) ≤ c-a := by
  have hs := no_advance_column h hc hn
  rw [← tilt_diagonal hb h he] at hs ⊢
  have hle : (vary X i.castSucc.succ c)^2 ≤ (vary X 1 c)^2 + (vary X 2 c)^2 := by
    fin_cases i
    · exact le_add_of_nonneg_right (sq_nonneg _)
    · exact le_add_of_nonneg_left (sq_nonneg _)
  by_contra! ht
  exact (hle.trans hs).not_gt (by rw [sq]; exact mul_lt_mul_of_pos_right ht ((sub_pos.mpr hac).trans ht))

end


private theorem axis_exit {b : Shift} {d a c : ℝ} {F : ℝ → P → P}
    (hr : ∀ y i, ∃ X Y, HamiltonTilt b d a y i (fun t => F t y) X Y ∧ NoAdvance a c d y X) :
    F c = id := by
  funext y i
  obtain ⟨X, Y, h, hn⟩ := hr y i
  have h₀ := hn.self_of_nhds
  rw [h.baseX] at h₀
  simp [distSq,pt] at h₀
  change F c y i = y i
  apply sub_eq_zero.mp
  apply sq_eq_zero_iff.mp
  fin_cases i <;> norm_num <;> nlinarith [sq_nonneg (F c y 0 - y 0), sq_nonneg (F c y 1 - y 1)]

private theorem axis_trace {b : Shift} {d a c : ℝ} {F : ℝ → P → P}
    (hb : ContDiff ℝ ∞ b) (hac : a < c) (hf : AxisFlow b d a F)
    (hr : ∀ y i, ∃ X Y, HamiltonTilt b d a y i (fun t => F t y) X Y ∧ NoAdvance a c d y X)
    (y : P) : (∫ t in a..c, traceInv (A (F t) y)) ≤ 2*(c-a) := by
  have he := axis_exit hr
  have ha : A (F a) y = 1 := by rw [hf.2.1, axis_A_id]
  choose X Y h hn using hr y
  have hk (i t j) := tilt_column hb ha (fun s => axis_variation hb hf s y) (h i) t j
  refine tilt_trace (M := fun t => A (F t) y) (Y := Y) (axis_pos hb hf y) ?_ hk ?_
  · intro i j
    exact continuous_iff_continuousAt.mpr fun t => (tilt_momentum hb (h i) t j).continuousAt
  · intro i
    apply no_advance_diag hac hb (h i) (congrFun he y) _ (hn i)
    intro j
    have e := hk i c j
    rw [he, axis_A_id] at e
    fin_cases j <;> norm_num [Matrix.one_apply] at e <;> exact e

theorem no_advance_rigidity (b : Shift) (a c : ℝ)
    (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hac : a < c)
    (hcut : ∀ p, b p ≠ 0 → p 0 ∈ Ioo a c)
    (hrays : ∀ d, ∃ F, AxisFlow b d a F ∧ ∀ y i, ∃ X Y,
      HamiltonTilt b d a y i (fun t => F t y) X Y ∧ NoAdvance a c d y X) :
    b = 0 := by
  funext p
  by_contra hp
  obtain ⟨F, hf, hr⟩ := hrays (p 3 - p 0)
  obtain ⟨L, hL, ho⟩ := axis_outside (c := c) hb hc hf
  have hh := lens_rigid (M := fun t => A (F t)) hac (axis_A_cont hf.1)
    (fun t _ y => axis_pos hb hf y t) hL
    (fun t ht _ hy => matrix_outside hL (ho t ht) hy)
    (fun t ht => area_identity (axis_smooth hf t) (displacement_compact hL (ho t ht)))
    (axis_trace hb hac hf hr)
  have hid (t : ℝ) (ht : t ∈ Icc a c) : F t = id :=
    compact_diagonal (axis_smooth hf t) hL (ho t ht) (fun y => (hh t ht y).2)
  let y : P := ![p 1, p 2]
  have h₀ := hcut p hp
  have he : (fun s => F s y) =ᶠ[𝓝 (p 0)] fun _ => y := by
    filter_upwards [Ioo_mem_nhds h₀.1 h₀.2] with t ht using congrFun (hid t (Ioo_subset_Icc_self ht)) y
  have hv := (hf.2.2 (p 0) y).unique ((hasDerivAt_const (p 0) y).congr_of_eventuallyEq he)
  have hz : pt (p 0) (F (p 0) y) (p 0 + (p 3 - p 0)) = p := by
    rw [he.eq_of_nhds, add_sub_cancel]
    ext i; fin_cases i <;> rfl
  rw [hz] at hv
  exact hp hv


theorem flat_control (a c : ℝ) :
    ∀ d, ∃ F, AxisFlow 0 d a F ∧ ∀ y i, ∃ X Y,
      HamiltonTilt 0 d a y i (fun t => F t y) X Y ∧ NoAdvance a c d y X := by
  intro d
  refine ⟨fun _ => id, ⟨contDiff_snd, rfl, fun s y => hasDerivAt_const s y⟩, ?_⟩
  intro y i
  let k := kick i
  let v (j : Fin 3) (r : ℝ) := k r j / rho (k r)
  let X (r t : ℝ) : E := ![t, y 0 + (t-a) * v 0 r, y 1 + (t-a) * v 1 r,
    a + d + (t-a) * v 2 r]
  have hk (j : Fin 3) : ContDiff ℝ ∞ (fun r => k r j) := by
    fin_cases j <;> simp [k,kick] <;> fun_prop
  have hp (r : ℝ) : 0 < (k r 0)^2 + (k r 1)^2 + (k r 2)^2 := by
    change 0 < (k r 0)^2 + (k r 1)^2 + (1:ℝ)^2
    positivity
  have hr (r : ℝ) : 0 < rho (k r) := Real.sqrt_pos.mpr (hp r)
  have hv (j : Fin 3) : ContDiff ℝ ∞ (v j) :=
    (hk j).div (((((hk 0).pow 2).add ((hk 1).pow 2)).add ((hk 2).pow 2)).sqrt
      (fun r => (hp r).ne')) (fun r => (hr r).ne')
  refine ⟨X, fun r _ => k r, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · apply contDiff_pi.mpr
    intro j
    fin_cases j <;> simp [Function.uncurry, X] <;> fun_prop
  · exact (contDiff_pi.mpr hk).comp contDiff_fst
  · intro t
    ext j; fin_cases j <;> norm_num [X,pt,v,k,kick,rho]; ring
  · intro t
    ext j; fin_cases j <;> simp [k,kick]
  · exact Eventually.of_forall fun r => by ext j; fin_cases j <;> simp [pt,X]
  · exact Eventually.of_forall fun _ => rfl
  · refine Eventually.of_forall fun r t => ⟨hr r, ?_⟩
    have h (j : Fin 3) (u : ℝ) : HasDerivAt (fun s => u + (s-a) * v j r) (v j r) t := by
      simpa only [one_mul] using (((hasDerivAt_id' t).sub_const a).mul_const (v j r)).const_add u
    apply hasDerivAt_pi.mpr
    intro j
    fin_cases j
    · exact hasDerivAt_id' t
    · simp only [Pi.zero_apply,zero_add]
      exact h 0 (y 0)
    · simp only [Pi.zero_apply,zero_add]
      exact h 1 (y 1)
    · exact h 2 (a+d)
  · refine Eventually.of_forall fun r t => ?_
    convert hasDerivAt_const t (k r) using 1
    ext j; simp [D]
  · refine Eventually.of_forall fun r => le_of_eq ?_
    have he : rho (k r)^2 = (k r 0)^2 + (k r 1)^2 + (k r 2)^2 := Real.sq_sqrt (hp r).le
    norm_num [distSq, X, v]
    have hne := (hr r).ne'
    field_simp
    linear_combination -(c-a)^2 * he



private def spin (r : ℝ) (y : P) : P :=
  ![Real.cos r * y 0 - Real.sin r * y 1, Real.sin r * y 0 + Real.cos r * y 1]

private lemma spin_rad (r : ℝ) (y : P) :
    spin r y 0 ^ 2 + spin r y 1 ^ 2 = y 0 ^ 2 + y 1 ^ 2 := by
  simp [spin]
  linear_combination (y 0 ^ 2 + y 1 ^ 2) * Real.sin_sq_add_cos_sq r

private lemma spin_deriv {r : ℝ → ℝ} {v t : ℝ} (h : HasDerivAt r v t) (y : P) :
    HasDerivAt (fun s => spin (r s) y)
      ![-v * spin (r t) y 1, v * spin (r t) y 0] t := by
  apply hasDerivAt_pi.mpr
  intro i
  fin_cases i
  · convert (h.cos.mul_const (y 0)).fun_sub (h.sin.mul_const (y 1)) using 1
    rfl
    change -v * spin (r t) y 1 = _
    simp [spin]; ring
  · convert (h.sin.mul_const (y 0)).fun_add (h.cos.mul_const (y 1)) using 1
    rfl
    change v * spin (r t) y 0 = _
    simp [spin]; ring

set_option maxHeartbeats 1000000 in
theorem untilted_control : ∃ (b : Shift) (a c : ℝ), ContDiff ℝ ∞ b ∧
    HasCompactSupport b ∧ b ≠ 0 ∧ a < c ∧ (∀ p, b p ≠ 0 → p 0 ∈ Ioo a c) ∧
    ∀ d, ∃ X, AxisFlow b d a X ∧ X c = id := by
  let f : ContDiffBump (0 : ℝ) := ⟨1, 2, by norm_num, by norm_num⟩
  let w : ℝ → ℝ := fun t => t * f t
  have hf : ContDiff ℝ ∞ (⇑f) := f.contDiff
  have hw : ContDiff ℝ ∞ w := contDiff_id.mul hf
  obtain ⟨hd, hs⟩ := contDiff_infty_iff_deriv.mp hw
  have hcut (t : ℝ) (ht : 2 < |t|) : w t = 0 := by
    have hz : f t = 0 := f.zero_of_le_dist (by rw [dist_zero_right, Real.norm_eq_abs]; exact ht.le)
    simp [w,hz]
  have hstop (t : ℝ) (ht : 2 < |t|) : deriv w t = 0 := by
    have he : w =ᶠ[𝓝 t] (fun _ => (0 : ℝ)) := by
      filter_upwards [continuous_abs.continuousAt.eventually (lt_mem_nhds ht)] with s h
      exact hcut s h
    rw [he.deriv_eq, deriv_const]
  let R : E → ℝ := fun p => p 1 ^ 2 + p 2 ^ 2 + (p 3 - p 0) ^ 2
  let b : Shift := fun p => ![-(deriv w (p 0) * f (R p)) * p 2, (deriv w (p 0) * f (R p)) * p 1]
  have ht (p : E) (hp : b p ≠ 0) : p 0 ∈ Ioo (-3 : ℝ) 3 := by
    have h : |p 0| ≤ 2 := by
      by_contra! hn
      apply hp
      ext i; fin_cases i <;> simp [b, hstop _ hn]
    rw [abs_le] at h
    exact ⟨by linarith, by linarith⟩
  refine ⟨b, -3, 3, ?_, ?_, ?_, by norm_num, ht, ?_⟩
  · apply contDiff_pi.mpr
    intro i
    fin_cases i <;> simp [b,R] <;> fun_prop
  · apply HasCompactSupport.of_support_subset_isCompact (isCompact_closedBall (0 : E) 5)
    intro p hp
    change b p ≠ 0 at hp
    have hR : R p < 2 := by
      by_contra! hn
      have hz : f (R p) = 0 := f.zero_of_le_dist (by
        rw [dist_zero_right, Real.norm_eq_abs]; exact hn.trans (le_abs_self _))
      apply hp
      ext i; fin_cases i <;> simp [b, hz]
    obtain ⟨hl,hu⟩ := ht p hp
    dsimp [R] at hR
    rw [Metric.mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 5)]
    intro i
    rw [Real.norm_eq_abs, abs_le]
    fin_cases i <;> norm_num <;> constructor <;>
      nlinarith [sq_nonneg (p 1), sq_nonneg (p 2), sq_nonneg (p 3 - p 0)]
  · have hf0 : f 0 = 1 := f.one_of_mem_closedBall (Metric.mem_closedBall_self f.rIn_pos.le)
    have hf1 : f 1 = 1 := f.one_of_mem_closedBall (by norm_num [Metric.mem_closedBall, f])
    have h0 : deriv w 0 = 1 := by
      have h := ((hasDerivAt_id' (0 : ℝ)).fun_mul ((hf.differentiable (by simp) 0).hasDerivAt)).deriv
      simpa [w,hf0] using h
    intro hb
    have h := congrFun (congrFun hb ![0,1,0,0]) 1
    norm_num [b,R,h0,hf1] at h
  · intro d
    let q : P → ℝ := fun y => f (y 0 ^ 2 + y 1 ^ 2 + d ^ 2)
    let X : ℝ → P → P := fun t y => spin (w t * q y) y
    have hI (t : ℝ) (ht : 2 < |t|) : X t = id := by
      ext y i
      fin_cases i <;> simp [X, hcut t ht, spin]
    refine ⟨X, ⟨?_, hI _ (by norm_num), ?_⟩, hI _ (by norm_num)⟩
    · apply contDiff_pi.mpr
      intro i
      fin_cases i <;> simp [Function.uncurry, X, q, spin] <;> fun_prop
    · intro t y
      have he : f (R (pt t (X t y) (t+d))) = q y := by
        simp [R, pt, X, spin_rad, q]
      unfold b
      rw [he]
      exact spin_deriv ((hd t).hasDerivAt.mul_const (q y)) y


#print axioms no_advance_rigidity
#print axioms flat_control
#print axioms untilted_control
end Lens
end
