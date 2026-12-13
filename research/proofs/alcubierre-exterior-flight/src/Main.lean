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
def g (b : Shift) (p v w : E) : ℝ :=
  -(v 0 * w 0) + (v 1 - b p 0 * v 0) * (w 1 - b p 0 * w 0) +
  (v 2 - b p 1 * v 0) * (w 2 - b p 1 * w 0) + v 3 * w 3

def normal (b : Shift) (p : E) : E := pt 1 (b p) 0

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



private theorem no_advance_on_label {b : Shift} {a c : ℝ}
    (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hac : a < c)
    (hcut : ∀ p, b p ≠ 0 → p 0 ∈ Ioo a c) (p : E)
    {F : ℝ → P → P} (hf : AxisFlow b (p 3 - p 0) a F)
    (hr : ∀ y i, ∃ X Y, HamiltonTilt b (p 3 - p 0) a y i (fun t => F t y) X Y ∧
      NoAdvance a c (p 3 - p 0) y X) : b p = 0 := by
  by_contra hp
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



namespace SmoothODE
set_option backward.isDefEq.respectTransparency false
set_option maxHeartbeats 800000
open scoped NNReal
variable {V W : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [NormedAddCommGroup W] [NormedSpace ℝ W]

abbrev I := ↥(Icc (0 : ℝ) 1)

private def pointApply : C(I,V →L[ℝ] W) →L[ℝ] C(I,V) →L[ℝ] C(I,W) := by
  let B : C(I,V →L[ℝ] W) →ₗ[ℝ] C(I,V) →ₗ[ℝ] C(I,W) :=
    { toFun := fun A =>
        { toFun := fun f => ⟨fun t => A t (f t), A.continuous.clm_apply f.continuous⟩
          map_add' := by intro x y; ext t; exact map_add (A t) _ _
          map_smul' := by intro c x; ext t; exact map_smul (A t) _ _ }
      map_add' := by intro A B; ext x t; rfl
      map_smul' := by intro c A; ext x t; rfl }
  refine LinearMap.mkContinuous₂ (𝕜 := ℝ) (𝕜₂ := ℝ) (𝕜₃ := ℝ) (E := C(I,V →L[ℝ] W)) (F := C(I,V)) (G := C(I,W)) (σ₂₃ := RingHom.id ℝ) (σ₁₃ := RingHom.id ℝ) B 1 ?_
  intro A f
  rw [one_mul]
  apply (ContinuousMap.norm_le _ (by positivity)).mpr
  intro t
  exact ((A t).le_opNorm (f t)).trans
    (mul_le_mul (A.norm_coe_le_norm t) (f.norm_coe_le_norm t) (norm_nonneg (f t)) (norm_nonneg A))

private theorem post_smooth {f : V → W} (hf : ContDiff ℝ ∞ f) :
    ContDiff ℝ ∞ (fun γ : C(I,V) => (⟨f,hf.continuous⟩ : C(V,W)).comp γ) := by
  rw [contDiff_infty]
  intro n
  induction n generalizing W with
  | zero => exact contDiff_zero.mpr (ContinuousMap.continuous_postcomp _)
  | succ n ih =>
    rw [Nat.cast_succ, contDiff_succ_iff_hasFDerivAt]
    have hd := contDiff_infty_iff_fderiv.mp hf
    let D : C(V,V →L[ℝ] W) := ⟨fderiv ℝ f, hd.2.continuous⟩
    refine ⟨fun x => pointApply (D.comp x), ?_, ?_⟩
    · have h₀ : ContDiff ℝ n (pointApply (V := V) (W := W)) := by
        apply ContinuousLinearMap.contDiff
      exact h₀.comp (ih hd.2)
    intro x
    rw [hasFDerivAt_iff_isLittleO, Asymptotics.isLittleO_iff]
    intro ε hε
    obtain ⟨δ, hδ, h⟩ := (Metric.continuousAt_iff (a := x) (f := fun u : C(I,V) => D.comp u)).mp (D.continuous_postcomp (X := I)).continuousAt ε hε
    filter_upwards [Metric.ball_mem_nhds x hδ] with y hy
    apply (ContinuousMap.norm_le _ (by positivity)).mpr
    intro t
    let ev : C(I,V) →L[ℝ] V := ContinuousMap.evalCLM ℝ t
    let A := D (x t)
    let g (u : C(I,V)) := f (ev u) - A (ev u)
    have hg (u : C(I,V)) : HasFDerivAt g ((D (u t) - A).comp ev) u :=
      (((hd.1 (ev u)).hasFDerivAt.sub A.hasFDerivAt).comp u ev.hasFDerivAt)
    have hb (u : C(I,V)) (hu : u ∈ Metric.ball x δ) : ‖fderiv ℝ g u‖ ≤ ε := by
      rw [(hg u).fderiv]
      apply ContinuousLinearMap.opNorm_le_bound _ hε.le
      intro z
      have hu' : ‖D.comp u - D.comp x‖ < ε := (dist_eq_norm (D.comp u) (D.comp x)) ▸ h hu
      exact ((D (u t) - A).le_opNorm (z t)).trans
        (mul_le_mul (((D.comp u - D.comp x).norm_coe_le_norm t).trans hu'.le)
          (z.norm_coe_le_norm t) (norm_nonneg _) hε.le)
    have e := (convex_ball x δ).norm_image_sub_le_of_norm_fderiv_le
      (fun u _ => (hg u).differentiableAt) hb (Metric.mem_ball_self hδ) hy
    change ‖f (ev y) - f (ev x) - A (ev (y-x))‖ ≤ ε * ‖y-x‖
    unfold g at e
    rw [map_sub, map_sub, show f (ev y) - f (ev x) - (A (ev y) - A (ev x)) =
      f (ev y) - A (ev y) - (f (ev x) - A (ev x)) by abel]
    exact e

variable [CompleteSpace V]
private def clip : ℝ → I := projIcc 0 1 zero_le_one
private lemma clipCont : Continuous clip := continuous_projIcc

private def volv : C(I,V) →L[ℝ] C(I,V) := by
  let J (u : C(I,V)) (s : ℝ) := ∫ t in (0 : ℝ)..s, u (clip t)
  have hJ (u : C(I,V)) : Continuous (J u) := by
    have h := u.continuous.comp clipCont
    exact continuous_iff_continuousAt.mpr fun s =>
      (intervalIntegral.integral_hasDerivAt_right (h.intervalIntegrable 0 s)
        (h.stronglyMeasurableAtFilter _ _) h.continuousAt).continuousAt
  let A : C(I,V) →ₗ[ℝ] C(I,V) :=
    { toFun := fun u => ⟨fun s => J u s, (hJ u).comp continuous_subtype_val⟩
      map_add' := by
        intro u v; ext s
        exact intervalIntegral.integral_add ((u.continuous.comp clipCont).intervalIntegrable _ _)
          ((v.continuous.comp clipCont).intervalIntegrable _ _)
      map_smul' := by
        intro c u; ext s
        exact intervalIntegral.integral_smul c (fun t => u (clip t)) }
  refine LinearMap.mkContinuous (E := C(I,V)) (F := C(I,V)) A 1 ?_
  intro u
  rw [one_mul]
  apply (ContinuousMap.norm_le _ (norm_nonneg u)).mpr
  intro s
  change ‖∫ t in (0 : ℝ)..s.val, u (clip t)‖ ≤ ‖u‖
  apply (intervalIntegral.norm_integral_le_of_norm_le_const (fun t _ => u.norm_coe_le_norm (clip t))).trans
  rw [sub_zero, abs_of_nonneg s.property.1]
  exact mul_le_of_le_one_right (norm_nonneg u) s.property.2

private def embed : V →L[ℝ] C(I,V) :=
  { toFun := ContinuousMap.const I
    map_add' := by intro x y; rfl
    map_smul' := by intro c x; rfl
    cont := ContinuousMap.continuous_of_continuous_uncurry _ continuous_fst }

private theorem global_cont {f : V → V} {K L : ℝ≥0} (hK : LipschitzWith K f) (hL : ∀ x, ‖f x‖ ≤ L) :
    ∃ Φ : V × ℝ → V, Continuous Φ ∧ (∀ x, Φ (x,0) = x) ∧
      (∀ x t, HasDerivAt (fun s => Φ (x,s)) (f (Φ (x,t))) t) ∧
      (∀ x t u, Φ (Φ (x,t),u) = Φ (x,t+u)) := by
  have exits (x : V) (R : ℝ) (hR : 0 < R) : ∃ α : V × ℝ → V,
      (∀ y ∈ Metric.closedBall x 1, α (y,0) = y ∧ ∀ t ∈ Ioo (-R) R,
        HasDerivAt (fun s => α (y,s)) (f (α (y,t))) t) ∧
      ContinuousOn α (Metric.closedBall x 1 ×ˢ Icc (-R) R) := by
    let z : Icc (-R) R := ⟨0, by constructor <;> linarith⟩
    have hh : IsPicardLindelof (fun _ => f) z x ⟨L*R+1, by positivity⟩ 1 L K := by
      refine ⟨fun _ _ => hK.lipschitzOnWith, fun _ _ => continuousOn_const,
        fun _ _ x _ => hL x, ?_⟩
      simp [z]
      change (L:ℝ) * R ≤ L*R+1-1
      linarith
    obtain ⟨α,hα,hc⟩ := hh.exists_forall_mem_closedBall_eq_hasDerivWithinAt_continuousOn
    simp only [NNReal.coe_one] at hα hc
    exact ⟨α,fun y hy => ⟨(hα y hy).1,fun t ht => ((hα y hy).2 t (Ioo_subset_Icc_self ht)).hasDerivAt
      (Icc_mem_nhds ht.1 ht.2)⟩,hc⟩
  choose α hα hc using exits
  let Φ (p : V × ℝ) := α p.1 (|p.2|+1) (by positivity) p
  have heq (x : V) (R : ℝ) (hR : 0 < R) (y : V) (hy : y ∈ Metric.closedBall x 1)
      (t : ℝ) (ht : t ∈ Ioo (-R) R) : Φ (y,t) = α x R hR (y,t) := by
    let S := |t|+1
    have hS : 0 < S := by unfold S; positivity
    have ht' : t ∈ Ioo (-S) S := abs_lt.mp (by unfold S; linarith)
    have hu := hα y S hS y (Metric.mem_closedBall_self (by norm_num))
    have hv := hα x R hR y hy
    exact ODE_solution_unique_of_mem_Ioo (v := fun _ => f) (s := fun _ => univ)
      (f := fun s => α y S hS (y,s)) (g := fun s => α x R hR (y,s))
      (a := -(min R S)) (b := min R S) (t₀ := 0)
      (fun _ _ => hK.lipschitzOnWith) (by constructor <;> simp [hR,hS])
      (fun s hs => ⟨hu.2 s ⟨lt_of_le_of_lt (neg_le_neg (min_le_right R S)) hs.1,
         hs.2.trans_le (min_le_right R S)⟩,mem_univ _⟩)
      (fun s hs => ⟨hv.2 s ⟨lt_of_le_of_lt (neg_le_neg (min_le_left R S)) hs.1,
         hs.2.trans_le (min_le_left R S)⟩,mem_univ _⟩)
      (hu.1.trans hv.1.symm) (show t ∈ Ioo (-(min R S)) (min R S) from
        abs_lt.mp (lt_min (abs_lt.mpr ht) (abs_lt.mpr ht')))
  have hn (_x : V) (t : ℝ) : t ∈ Ioo (-(|t|+1)) (|t|+1) := abs_lt.mp (by linarith)
  have he (x : V) (t : ℝ) : Φ =ᶠ[𝓝 (x,t)] α x (|t|+1) (by positivity) := by
    filter_upwards [prod_mem_nhds (Metric.closedBall_mem_nhds x zero_lt_one)
      (isOpen_Ioo.mem_nhds (hn x t))] with p hp using heq x _ _ p.1 hp.1 p.2 hp.2
  have h0 (x : V) : Φ (x,0) = x := (hα x (|0|+1) (by positivity) x
    (Metric.mem_closedBall_self (by norm_num))).1
  have hd (x : V) (t : ℝ) : HasDerivAt (fun s => Φ (x,s)) (f (Φ (x,t))) t := by
    rw [(he x t).eq_of_nhds]
    apply ((hα x _ (show 0 < |t|+1 by positivity) x (Metric.mem_closedBall_self (by norm_num))).2 t
      (hn x t)).congr_of_eventuallyEq
    exact (he x t).comp_tendsto (continuousAt_const.prodMk_nhds continuousAt_id)
  refine ⟨Φ, continuous_iff_continuousAt.mpr ?_, h0, hd, ?_⟩
  · rintro ⟨x,t⟩
    exact ((hc x (|t|+1) (by positivity)).continuousAt (prod_mem_nhds
      (Metric.closedBall_mem_nhds x zero_lt_one) (Icc_mem_nhds (hn x t).1 (hn x t).2))).congr (he x t).symm
  · intro x t u
    exact ODE_solution_unique_of_mem_Ioo (v := fun _ => f) (s := fun _ => univ)
      (f := fun s => Φ (Φ (x,t),s)) (g := fun s => Φ (x,t+s))
      (a := -(|u|+1)) (b := |u|+1) (t₀ := 0)
      (fun _ _ => hK.lipschitzOnWith) (abs_lt.mp (by rw [abs_zero]; positivity))
      (fun s _ => ⟨hd _ _,mem_univ _⟩)
      (fun s _ => ⟨by simpa only [Function.comp_def, one_smul] using (hd x (t+s)).scomp s ((hasDerivAt_id' s).const_add t),mem_univ _⟩)
      (by simp [h0]) (hn x u)

private theorem at_zero {f : V → V} (hf : ContDiff ℝ ∞ f) (Φ : V × ℝ → V)
    (hc : Continuous Φ) (h0 : ∀ x, Φ (x,0) = x)
    (hd : ∀ x t, HasDerivAt (fun s => Φ (x,s)) (f (Φ (x,t))) t) (x : V) :
    ContDiffAt ℝ ∞ Φ (x,0) := by
  let F : C(V,V) := ⟨f,hf.continuous⟩
  let G (p : (V × ℝ) × C(I,V)) := p.2 - embed p.1.1 - p.1.2 • volv (F.comp p.2)
  let q : (V × ℝ) × C(I,V) := ((x,0),embed x)
  have hg : ContDiffAt ℝ ∞ G q := by
    have h₁ : ContDiff ℝ ∞ (embed (V := V)) := by apply ContinuousLinearMap.contDiff
    have h₂ : ContDiff ℝ ∞ (volv (V := V)) := by apply ContinuousLinearMap.contDiff
    exact ((contDiff_snd.sub (h₁.comp contDiff_fst.fst)).sub
      (contDiff_fst.snd.smul (h₂.comp ((post_smooth hf).comp contDiff_snd)))).contDiffAt
  have hi : ((fderiv ℝ G q).comp (ContinuousLinearMap.inr ℝ (V × ℝ) C(I,V))).IsInvertible := by
    refine ⟨ContinuousLinearEquiv.refl ℝ C(I,V), ?_⟩
    have h₁ : HasFDerivAt (fun y : C(I,V) => ((x,(0:ℝ)),y))
        (ContinuousLinearMap.inr ℝ (V × ℝ) C(I,V)) (embed x) :=
      (hasFDerivAt_const _ _).prodMk (hasFDerivAt_id _)
    have h₂ := (hg.differentiableAt (by simp)).hasFDerivAt.comp (embed x) h₁
    have h₃ : HasFDerivAt (fun y : C(I,V) => y - embed x)
        (ContinuousLinearMap.id ℝ _) (embed x) := (hasFDerivAt_id _).sub_const _
    exact h₃.unique (by simpa [Function.comp_def,G] using h₂)
  let γ (p : V × ℝ) : C(I,V) := ⟨fun s => Φ (p.1,p.2*s.val), by fun_prop⟩
  have hγ : Continuous γ := by
    apply ContinuousMap.continuous_of_continuous_uncurry
    change Continuous (fun p : (V × ℝ) × I => Φ (p.1.1,p.1.2*p.2.val))
    fun_prop
  have hz : G q = 0 := by simp [G,q]
  have hp (p : V × ℝ) : G (p,γ p) = 0 := by
    unfold G; rw [sub_eq_zero]
    ext s
    change Φ (p.1,p.2*s.val) - p.1 = p.2 • ∫ t in (0:ℝ)..s.val, f (Φ (p.1,p.2*(clip t).val))
    rw [← intervalIntegral.integral_smul]
    have ht (t : ℝ) : HasDerivAt (fun u => Φ (p.1,p.2*u)) (p.2 • f (Φ (p.1,p.2*t))) t := by
      simpa only [Function.comp_def,mul_one] using (hd p.1 (p.2*t)).scomp t ((hasDerivAt_id' t).const_mul p.2)
    have he := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := s.val)
      (fun t _ => ht t) (Continuous.intervalIntegrable (by have := hf.continuous; fun_prop) _ _)
    rw [mul_zero,h0] at he
    rw [← he]
    apply intervalIntegral.integral_congr
    intro t ht
    rw [uIcc_of_le s.property.1] at ht
    simp [clip,projIcc_of_mem zero_le_one (show t ∈ Icc (0:ℝ) 1 from ⟨ht.1,ht.2.trans s.property.2⟩)]
  have ht : Tendsto (fun p => (p,γ p)) (𝓝 (x,0)) (𝓝 q) := by
    have hz' : γ (x,0) = embed x := by ext s; change Φ (x,0*s.val) = x; simp [h0]
    unfold q; rw [← hz']
    exact (continuous_id.prodMk hγ).continuousAt
  let u : I := ⟨1,by simp⟩
  have ev : ContDiff ℝ ∞ (ContinuousMap.evalCLM ℝ u (M := V)) := by apply ContinuousLinearMap.contDiff
  apply (ev.contDiffAt.comp (x,0) (hg.contDiffAt_implicitFunction (by simp) hi)).congr_of_eventuallyEq
  filter_upwards [ht.eventually (hg.eventually_apply_eq_iff_implicitFunction (by simp) hi)] with p he
  rw [Function.comp_apply,(he.mp ((hp p).trans hz.symm))]
  change Φ p = Φ (p.1,p.2*1)
  simp

theorem smooth_flow {f : V → V} (hf : ContDiff ℝ ∞ f) {K L : ℝ≥0}
    (hK : LipschitzWith K f) (hL : ∀ x, ‖f x‖ ≤ L) :
    ∃ Φ : V × ℝ → V, ContDiff ℝ ∞ Φ ∧ (∀ x, Φ (x,0) = x) ∧
      ∀ x t, HasDerivAt (fun s => Φ (x,s)) (f (Φ (x,t))) t := by
  obtain ⟨Φ,hc,h0,hd,hadd⟩ := global_cont hK hL
  refine ⟨Φ,?_,h0,hd⟩
  rw [contDiff_infty]
  intro n
  rw [contDiff_iff_contDiffAt]
  rintro ⟨x,t⟩
  let A := {s : ℝ | ContDiffAt ℝ n Φ (x,s)}
  have ha (y : V) : ContDiffAt ℝ n Φ (y,0) := (at_zero hf Φ hc h0 hd y).of_le (by simp)
  have hb (s : ℝ) (hs : s ∈ A) : ∀ᶠ u in 𝓝 s, u ∈ A :=
    (continuousAt_const.prodMk_nhds continuousAt_id).eventually
      ((show ContDiffAt ℝ n Φ (x,s) from hs).eventually (by simp))
  have hd' (s : ℝ) : ∀ᶠ u in 𝓝 s, u ∈ A → s ∈ A := by
    have hg : Continuous (fun u : ℝ => (Φ (x,u),s-u)) := by fun_prop
    have he : ContinuousAt (fun u : ℝ => (Φ (x,u),s-u)) s := hg.continuousAt
    have hl : ContDiffAt ℝ n Φ (Φ (x,s),s-s) := by rw [sub_self]; exact ha _
    filter_upwards [he.eventually (hl.eventually (by simp))] with u hu h
    have h₁ : ContDiffAt ℝ n (fun p : V × ℝ => Φ (p.1,u)) (x,s) :=
      (show ContDiffAt ℝ n Φ (x,u) from h).comp (x,s) (f := fun p : V × ℝ => (p.1,u)) (contDiffAt_fst.prodMk contDiffAt_const)
    have h₂ : ContDiffAt ℝ n (fun p : V × ℝ => (Φ (p.1,u),p.2-u)) (x,s) :=
      h₁.prodMk (contDiffAt_snd.sub contDiffAt_const)
    change ContDiffAt ℝ n Φ (x,s)
    apply (hu.comp (x,s) h₂).congr_of_eventuallyEq
    filter_upwards with p
    simp [hadd]
  have ht : IsClopen A := by
    refine ⟨isOpen_compl_iff.mp ?_, isOpen_iff_mem_nhds.mpr hb⟩
    apply isOpen_iff_mem_nhds.mpr
    intro s hs
    exact (hd' s).mono fun u hu h => hs (hu h)
  exact (show t ∈ A by rw [ht.eq_univ ⟨0,ha x⟩]; exact mem_univ _)

end SmoothODE

namespace RayConstruction
open scoped NNReal
set_option maxHeartbeats 350000

abbrev State := E × Mom
private def pole : Mom := ![0,0,1]
private def bump : ContDiffBump pole := ⟨1/4,1/2,by norm_num,by norm_num⟩
private def safe (p : Mom) := p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2 + (1-bump p)^2

private lemma safe_pos (p : Mom) : 0 < safe p := by
  have hz : bump 0 = 0 := by
    apply bump.zero_of_le_dist
    have he : ‖pole 2‖ ≤ ‖pole‖ := norm_le_pi_norm pole 2
    rw [dist_zero_left]
    change 1/2 ≤ ‖pole‖
    change ‖(1:ℝ)‖ ≤ ‖pole‖ at he
    rw [norm_one] at he; linarith
  by_contra! h
  unfold safe at h
  have he : p = 0 := by
    funext i; fin_cases i
    · change p 0 = 0; nlinarith
    · change p 1 = 0; nlinarith
    · change p 2 = 0; nlinarith [sq_nonneg (p 0),sq_nonneg (p 1),sq_nonneg (p 2),sq_nonneg (1-bump p)]
  norm_num [he,hz] at h

private def shiftPart (b : Shift) (x : E) : E := ![0,b x 0,b x 1,0]
private def unitPart (p : Mom) : E :=
  bump p • ![0,p 0 / √(safe p),p 1 / √(safe p),p 2 / √(safe p)]
private def forcePart (b : Shift) (q : State) : Mom :=
  bump q.2 • (fun j : Fin 3 => -(D j.succ (fun x => b x 0) q.1 * q.2 0 +
     D j.succ (fun x => b x 1) q.1 * q.2 1))
private def field (b : Shift) (q : State) : State :=
  (e 0 + shiftPart b q.1 + unitPart q.2, forcePart b q)

private lemma force_zero {b : Shift} (q : State) (hq : b =ᶠ[𝓝 q.1] (fun _ => 0)) :
    forcePart b q = 0 := by
  have hD (i : Fin 2) : fderiv ℝ (fun x => b x i) q.1 = 0 := by
    have he : (fun x => b x i) =ᶠ[𝓝 q.1] (fun _ => 0) := hq.mono fun x h => by simp [h]
    rw [he.fderiv_eq]; simp
  ext j; simp [forcePart,D,hD]

private theorem parts_smooth {b : Shift} (hb : ContDiff ℝ ∞ b)  :
    ContDiff ℝ ∞ (shiftPart b) ∧ ContDiff ℝ ∞ unitPart ∧ ContDiff ℝ ∞ (forcePart b) := by
  have hbump : ContDiff ℝ ∞ (⇑bump) := bump.contDiff
  have hsafe : ContDiff ℝ ∞ safe := by
    have hi (j : Fin 3) : ContDiff ℝ ∞ (fun p : Mom => p j) := contDiff_apply ℝ _ j
    exact ((((hi 0).pow 2).add ((hi 1).pow 2)).add ((hi 2).pow 2)).add
      ((contDiff_const.sub hbump).pow 2)
  have hr := hsafe.sqrt fun p => (safe_pos p).ne'
  have hR (p : Mom) := (Real.sqrt_pos.mpr (safe_pos p)).ne'
  have hs : ContDiff ℝ ∞ (shiftPart b) := by
    apply contDiff_pi.mpr; intro j; fin_cases j
    · exact contDiff_const
    · exact contDiff_pi.mp hb 0
    · exact contDiff_pi.mp hb 1
    · exact contDiff_const
  have hu : ContDiff ℝ ∞ unitPart := by
    apply hbump.smul
    have hj (j : Fin 3) : ContDiff ℝ ∞ (fun p : Mom => p j / √(safe p)) :=
      (contDiff_apply ℝ (fun _ : Fin 3 => ℝ) j).div hr hR
    apply contDiff_pi.mpr; intro j; fin_cases j
    · exact contDiff_const
    · exact hj 0
    · exact hj 1
    · exact hj 2
  have hf : ContDiff ℝ ∞ (forcePart b) := by
    have hD (i : Fin 2) (j : Fin 4) : ContDiff ℝ ∞ (D j (fun x => b x i)) :=
      ((contDiff_pi.mp hb i).fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const
    apply (hbump.comp contDiff_snd).smul
    apply contDiff_pi.mpr; intro j
    exact (((hD 0 j.succ).comp contDiff_fst |>.mul (contDiff_pi.mp contDiff_snd 0)).add
      ((hD 1 j.succ).comp contDiff_fst |>.mul (contDiff_pi.mp contDiff_snd 1))).neg
  exact ⟨hs,hu,hf⟩

private theorem parts_compact {b : Shift} (hc : HasCompactSupport b) :
    HasCompactSupport (shiftPart b) ∧ HasCompactSupport unitPart ∧ HasCompactSupport (forcePart b) := by
  have hcs : HasCompactSupport (shiftPart b) := by
    apply HasCompactSupport.intro hc
    intro x hx
    have hx0 : b x = 0 := image_eq_zero_of_notMem_tsupport hx
    unfold shiftPart; rw [hx0]; funext j; fin_cases j <;> rfl
  have hcu : HasCompactSupport unitPart := by
    apply HasCompactSupport.intro bump.hasCompactSupport
    intro p hp
    have hp0 : bump p = 0 := image_eq_zero_of_notMem_tsupport hp
    simp [unitPart,hp0]
  have hcf : HasCompactSupport (forcePart b) := by
    apply HasCompactSupport.intro (IsCompact.prod hc bump.hasCompactSupport)
    intro q hq
    by_cases hx : q.1 ∈ tsupport b
    · have hp : q.2 ∉ tsupport (⇑bump) := fun hp => hq ⟨hx,hp⟩
      simp [forcePart,image_eq_zero_of_notMem_tsupport hp]
    · apply force_zero
      filter_upwards [(isClosed_tsupport b).isOpen_compl.mem_nhds hx] with x hx
      exact image_eq_zero_of_notMem_tsupport hx
  exact ⟨hcs,hcu,hcf⟩

private theorem field_bounds {b : Shift} (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) :
    ContDiff ℝ ∞ (field b) ∧ ∃ K L : ℝ≥0, LipschitzWith K (field b) ∧ ∀ q, ‖field b q‖ ≤ L := by
  obtain ⟨hs,hu,hf⟩ := parts_smooth hb
  obtain ⟨hcs,hcu,hcf⟩ := parts_compact hc
  obtain ⟨Ks,hKs⟩ := hs.lipschitzWith_of_hasCompactSupport hcs (by simp)
  obtain ⟨Ku,hKu⟩ := hu.lipschitzWith_of_hasCompactSupport hcu (by simp)
  obtain ⟨Kf,hKf⟩ := hf.lipschitzWith_of_hasCompactSupport hcf (by simp)
  obtain ⟨Ls,hLs⟩ := hcs.exists_bound_of_continuous hs.continuous
  obtain ⟨Lu,hLu⟩ := hcu.exists_bound_of_continuous hu.continuous
  obtain ⟨Lf,hLf⟩ := hcf.exists_bound_of_continuous hf.continuous
  have hs' : LipschitzWith (Ks * 1) (fun q : State => shiftPart b q.1) := hKs.comp LipschitzWith.prod_fst
  have hu' : LipschitzWith (Ku * 1) (fun q : State => unitPart q.2) := hKu.comp LipschitzWith.prod_snd
  have hk := (((LipschitzWith.const (e 0)).add hs').add hu').prodMk hKf
  refine ⟨(((contDiff_const.add (hs.comp contDiff_fst)).add (hu.comp contDiff_snd)).prodMk hf),
    _, (max (‖e 0‖ + Ls + Lu) Lf).toNNReal, hk, ?_⟩
  intro q
  change max ‖e 0 + shiftPart b q.1 + unitPart q.2‖ ‖forcePart b q‖ ≤ _
  apply le_trans _ (Real.le_coe_toNNReal _)
  apply max_le_max _ (hLf q)
  exact (norm_add_le _ _).trans (add_le_add ((norm_add_le _ _).trans
    (add_le_add le_rfl (hLs q.1))) (hLu q.2))

private lemma lin_time {g : ℝ → ℝ} (hg : ∀ t, HasDerivAt g 1 t) (a t : ℝ) :
    g t - t = g a - a := by
  have hd (s : ℝ) : HasDerivAt (fun u => g u - u) 0 s := by
    simpa using (hg s).fun_sub (hasDerivAt_id' s)
  exact is_const_of_deriv_eq_zero (fun s => (hd s).differentiableAt)
    (fun s => (hd s).deriv) t a

private lemma pole_momentum {b : Shift} {K : ℝ≥0} (hk : LipschitzWith K (field b))
    {X : ℝ → E} {Y : ℝ → Mom} {a : ℝ} (ha : Y a = pole)
    (hY : ∀ t, HasDerivAt Y (forcePart b (X t,Y t)) t) (t : ℝ) : Y t = pole := by
  let v (s : ℝ) (p : Mom) := forcePart b (X s,p)
  have hv (s : ℝ) : LipschitzWith (1 * (K * 1)) (v s) :=
    LipschitzWith.prod_snd.comp (hk.comp (LipschitzWith.prodMk_left (X s)))
  exact ODE_solution_unique_of_mem_Ioo (v := v) (s := fun _ => univ)
    (f := Y) (g := fun _ => pole) (a := min a t - 1) (b := max a t + 1) (t₀ := a)
    (fun s _ => (hv s).lipschitzOnWith) (by constructor <;> linarith [min_le_left a t,le_max_left a t])
    (fun s _ => ⟨hY s,mem_univ _⟩)
    (fun s _ => ⟨by
      have he : v s pole = 0 := by ext j; simp [v,forcePart,pole]
      rw [he]; exact hasDerivAt_const _ _,mem_univ _⟩)
    ha (show t ∈ Ioo (min a t - 1) (max a t + 1) by constructor <;> linarith [min_le_right a t, le_max_right a t])

private lemma valid_tilts {b : Shift} {a c : ℝ} (hac : a < c)
    (hcut : ∀ x, b x ≠ 0 → x 0 ∈ Ioo a c)
    {X : ℝ → ℝ → E} {Y : ℝ → ℝ → Mom} (hc : Continuous (Function.uncurry Y))
    (hz : ∀ t, Y 0 t = pole) (hx : ∀ r t, X r t 0 = t)
    (hy : ∀ r t, HasDerivAt (Y r) (forcePart b (X r t,Y r t)) t) :
    ∀ᶠ r in 𝓝 0, ∀ t, bump (Y r t) = 1 := by
  have hs : IsOpen (Function.uncurry Y ⁻¹' Metric.ball pole bump.rIn) :=
    Metric.isOpen_ball.preimage hc
  have he : ({0} : Set ℝ) ×ˢ Icc (a-1) (c+1) ⊆ Function.uncurry Y ⁻¹' Metric.ball pole bump.rIn := by
    rintro ⟨r,t⟩ ⟨hr,_⟩
    change r = 0 at hr
    change Y r t ∈ Metric.ball pole bump.rIn
    rw [hr,hz]; exact Metric.mem_ball_self bump.rIn_pos
  obtain ⟨u,v,hu,_,hu0,hv,hsub⟩ := generalized_tube_lemma isCompact_singleton isCompact_Icc hs he
  filter_upwards [hu.mem_nhds (hu0 (mem_singleton 0))] with r hr
  have hmid (s : ℝ) (hs : s ∈ Icc (a-1) (c+1)) : bump (Y r s) = 1 :=
    bump.one_of_mem_closedBall (Metric.ball_subset_closedBall (hsub (show (r,s) ∈ u ×ˢ v from ⟨hr,hv hs⟩)))
  have hzero (s : ℝ) (hs : s < a ∨ c < s) : HasDerivAt (Y r) 0 s := by
    apply (hy r s).congr_deriv
    apply force_zero
    have hcont : Continuous (fun p : E => p 0) := continuous_apply _
    have hopen : IsOpen {p : E | p 0 < a ∨ c < p 0} := (isOpen_lt hcont continuous_const).union
      (isOpen_lt continuous_const hcont)
    have hmem : X r s ∈ {p : E | p 0 < a ∨ c < p 0} := by simp [hx,hs]
    filter_upwards [hopen.mem_nhds hmem] with x hx'
    by_contra hn
    have hh := hcut x hn
    rcases hx' with h | h
    · exact h.not_ge hh.1.le
    · exact h.not_ge hh.2.le
  have hdiff : Differentiable ℝ (Y r) := fun s => (hy r s).differentiableAt
  intro t
  by_cases ht : t < a
  · have ht' : Y r t = Y r (a-1) := isOpen_Iio.is_const_of_deriv_eq_zero isPreconnected_Iio
      hdiff.differentiableOn (fun s hs => (hzero s (.inl hs)).deriv) ht (by show a-1 < a; linarith)
    rw [ht']; exact hmid _ ⟨le_rfl,by linarith⟩
  by_cases ht' : c < t
  · have ht'' : Y r t = Y r (c+1) := isOpen_Ioi.is_const_of_deriv_eq_zero isPreconnected_Ioi
      hdiff.differentiableOn (fun s hs => (hzero s (.inr hs)).deriv) ht' (by show c < c+1; linarith)
    rw [ht'']; exact hmid _ ⟨by linarith,le_rfl⟩
  exact hmid _ ⟨by linarith,by linarith⟩

private lemma field_eq {b : Shift} {x : E} {p : Mom} (hp : bump p = 1) :
    0 < rho p ∧ (field b (x,p)).1 =
    ![1,b x 0 + p 0 / rho p,b x 1 + p 1 / rho p,p 2 / rho p] ∧
    (field b (x,p)).2 = (fun j : Fin 3 =>
      -(D j.succ (fun q => b q 0) x * p 0 + D j.succ (fun q => b q 1) x * p 1)) := by
  have he : √(safe p) = rho p := by simp [safe,hp,rho]
  refine ⟨he ▸ Real.sqrt_pos.mpr (safe_pos p),?_,?_⟩
  · ext j; fin_cases j <;> simp [field,e,shiftPart,unitPart,hp,he] <;> rfl
  · simp [field,forcePart,hp]

private lemma at_start (a d : ℝ) : ContDiff ℝ ∞ (fun y : P => pt a y (a+d)) := by
  apply contDiff_pi.mpr; intro j; fin_cases j
  · exact contDiff_const
  · exact contDiff_apply ℝ (fun _ : Fin 2 => ℝ) 0
  · exact contDiff_apply ℝ (fun _ : Fin 2 => ℝ) 1
  · exact contDiff_const

private lemma kick_smooth (i : Fin 2) : ContDiff ℝ ∞ (kick i) := by
  apply contDiff_pi.mpr; intro j; fin_cases j
  · exact contDiff_id.mul contDiff_const
  · exact contDiff_id.mul contDiff_const
  · exact contDiff_const

end RayConstruction

open RayConstruction in
theorem rays_exist (b : Shift) (a c : ℝ)
    (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hac : a < c)
    (hcut : ∀ p, b p ≠ 0 → p 0 ∈ Ioo a c) :
    ∀ d, ∃ F, AxisFlow b d a F ∧ ∀ y i, ∃ X Y,
      HamiltonTilt b d a y i (fun t => F t y) X Y := by
  intro d
  obtain ⟨hf,K,L,hK,hL⟩ := field_bounds hb hc
  obtain ⟨Φ,hΦ,h0,hd⟩ := SmoothODE.smooth_flow hf hK hL
  let S (y : P) (p : Mom) (t : ℝ) := Φ ((pt a y (a+d),p),t-a)
  let X (y : P) (p : Mom) (t : ℝ) := (S y p t).1
  let Y (y : P) (p : Mom) (t : ℝ) := (S y p t).2
  have hsa (y : P) (p : Mom) : S y p a = (pt a y (a+d),p) := by simp [S,h0]
  have hxa (y : P) (p : Mom) : X y p a = pt a y (a+d) := by simp [X,hsa]
  have hya (y : P) (p : Mom) : Y y p a = p := by simp [Y,hsa]
  have hs (y : P) (p : Mom) (t : ℝ) : HasDerivAt (S y p) (field b (S y p t)) t := by
    simpa only [Function.comp_def,one_smul,S] using
      (hd (pt a y (a+d),p) (t-a)).scomp t ((hasDerivAt_id' t).sub_const a)
  have hx (y : P) (p : Mom) (t : ℝ) : HasDerivAt (X y p) (field b (X y p t,Y y p t)).1 t :=
    (ContinuousLinearMap.fst ℝ E Mom).hasFDerivAt.comp_hasDerivAt t (hs y p t)
  have hy (y : P) (p : Mom) (t : ℝ) : HasDerivAt (Y y p) (forcePart b (X y p t,Y y p t)) t :=
    (ContinuousLinearMap.snd ℝ E Mom).hasFDerivAt.comp_hasDerivAt t (hs y p t)
  have htime (y : P) (p : Mom) (t : ℝ) : X y p t 0 = t := by
    have eg (s : ℝ) : HasDerivAt (fun u => X y p u 0) 1 s := by
      apply (hasDerivAt_pi.mp (hx y p s) 0).congr_deriv
      simp [field,e,shiftPart,unitPart]; rfl
    have eq := lin_time eg a t
    simp [hxa,pt] at eq
    exact sub_eq_zero.mp eq
  have hp (y : P) (t : ℝ) : Y y pole t = pole := pole_momentum hK (hya y pole) (hy y pole) t
  have hv (y : P) (t : ℝ) : HasDerivAt (X y pole)
      ![1,b (X y pole t) 0,b (X y pole t) 1,1] t := by
    apply (hx y pole t).congr_deriv
    rw [hp,(field_eq (b := b) (x := X y pole t) (bump.one_of_mem_closedBall
      (Metric.mem_closedBall_self bump.rIn_pos.le))).2.1]
    simp [rho,pole]
  let F (t : ℝ) (y : P) : P := ![X y pole t 1,X y pole t 2]
  have base (y : P) (t : ℝ) : X y pole t = pt t (F t y) (t+d) := by
    have eg (s : ℝ) : HasDerivAt (fun u => X y pole u 3) 1 s :=
      hasDerivAt_pi.mp (hv y s) 3
    have eq := lin_time eg a t
    rw [hxa] at eq
    change X y pole t 3 - t = a+d-a at eq
    ext j; fin_cases j
    · exact htime y pole t
    · rfl
    · rfl
    · change X y pole t 3 = t+d; linarith
  refine ⟨F, ⟨?_,?_,?_⟩,?_⟩
  · have es : ContDiff ℝ ∞ (fun p : ℝ × P => X p.2 pole p.1) :=
      (hΦ.comp ((((at_start a d).comp contDiff_snd).prodMk contDiff_const).prodMk
        (contDiff_fst.sub contDiff_const))).fst
    apply contDiff_pi.mpr; intro j; fin_cases j
    · exact contDiff_pi.mp es 1
    · exact contDiff_pi.mp es 2
  · ext y j; fin_cases j <;> simp [F,hxa,pt]
  · intro t y
    rw [← base]
    apply hasDerivAt_pi.mpr; intro j; fin_cases j
    · exact hasDerivAt_pi.mp (hv y t) 1
    · exact hasDerivAt_pi.mp (hv y t) 2
  · intro y i
    let X' (r : ℝ) := X y (kick i r)
    let Y' (r : ℝ) := Y y (kick i r)
    have hk : kick i 0 = pole := by simp [kick,pole]
    have es : ContDiff ℝ ∞ (fun p : ℝ × ℝ => S y (kick i p.1) p.2) :=
      hΦ.comp ((contDiff_const.prodMk ((kick_smooth i).comp contDiff_fst)).prodMk
        (contDiff_snd.sub contDiff_const))
    have hzp (t : ℝ) : Y' 0 t = pole := by simp [Y',hk,hp]
    have he := valid_tilts hac hcut (X := X') (Y := Y') es.snd.continuous hzp
      (fun r => htime y _) (fun r => hy y _)
    refine ⟨X',Y',es.fst,es.snd,?_,hzp,Eventually.of_forall (fun r => hxa y _),
      Eventually.of_forall (fun r => hya y _),?_,?_⟩
    · intro t; unfold X'; rw [hk,base]
    · filter_upwards [he] with r hr
      intro t
      have hh := field_eq (b := b) (x := X' r t) (hr t)
      exact ⟨hh.1,(hx y (kick i r) t).congr_deriv hh.2.1⟩
    · filter_upwards [he] with r hr
      intro t
      exact (hy y (kick i r) t).congr_deriv (field_eq (b := b) (x := X' r t) (hr t)).2.2


private theorem null_velocity (b : Shift) (x : E) (k : Mom) (h : 0 < rho k) :
    let v : E := ![1, b x 0 + k 0 / rho k, b x 1 + k 1 / rho k, k 2 / rho k]
    g b x v v = 0 ∧ g b x v (normal b x) < 0 := by
  have hs : rho k ^ 2 = k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2 := Real.sq_sqrt (by positivity)
  norm_num [g,normal,pt]
  field_simp
  linear_combination -hs

theorem null_crossing {b : Shift} {a c : ℝ}
    (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hac : a < c)
    (hcut : ∀ p, b p ≠ 0 → p 0 ∈ Ioo a c) (p : E) (hp : b p ≠ 0)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ γ : ℝ → E, ContDiff ℝ ∞ γ ∧ (∀ t, γ t 0 = t) ∧
      (∀ t, HasDerivAt γ (deriv γ t) t ∧ deriv γ t 0 = 1 ∧
        g b (γ t) (deriv γ t) (deriv γ t) = 0 ∧
        g b (γ t) (deriv γ t) (normal b (γ t)) < 0) ∧
      γ a 3 = a + (p 3 - p 0) ∧ |γ c 3 - (c + (p 3 - p 0))| < ε ∧
      (c-a)^2 < (γ c 1 - γ a 1)^2 + (γ c 2 - γ a 2)^2 + (γ c 3 - γ a 3)^2 := by
  let d := p 3 - p 0
  obtain ⟨F, hf, hr⟩ := rays_exist b a c hb hc hac hcut d
  by_contra hn
  apply hp
  apply no_advance_on_label hb hc hac hcut p hf
  intro y i
  obtain ⟨X, Y, h⟩ := hr y i
  refine ⟨X, Y, h, ?_⟩
  have hc' : Continuous (fun r => X r c 3) :=
    (contDiff_pi.mp h.sx 3).continuous.comp (continuous_id.prodMk continuous_const)
  have hnear : ∀ᶠ r in 𝓝 0, |X r c 3 - (c+d)| < ε := by
    have hct : Continuous (fun r => |X r c 3 - (c+d)|) := (hc'.sub continuous_const).abs
    have h₀ : |X 0 c 3 - (c+d)| < ε := by simpa [h.baseX,pt] using hε
    exact (hct.continuousAt (x := 0)).eventually (gt_mem_nhds h₀)
  filter_upwards [h.vel,h.startX,hnear] with r hv hs hz
  by_contra! hgt
  apply hn
  refine ⟨X r, h.sx.comp (contDiff_const.prodMk contDiff_id), ?_, ?_, ?_, hz, ?_⟩
  · intro t
    have hd (s : ℝ) : HasDerivAt (fun u => X r u 0 - u) 0 s := by
      have hh : HasDerivAt (fun u => X r u 0) 1 s := hasDerivAt_pi.mp (hv s).2 0
      simpa only [sub_self] using hh.fun_sub (hasDerivAt_id' s)
    have he := is_const_of_deriv_eq_zero (fun s => (hd s).differentiableAt)
      (fun s => (hd s).deriv) t a
    rw [hs] at he
    exact sub_eq_zero.mp (he.trans (sub_self a))
  · intro t
    rw [(hv t).2.deriv]
    exact ⟨(hv t).2, rfl, null_velocity b (X r t) (Y r t) (hv t).1⟩
  · rw [hs]; rfl
  · rw [hs]; exact hgt

theorem spacelike_null_flight {b : Shift} {a c : ℝ}
    (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hac : a < c)
    (hcut : ∀ p, b p ≠ 0 → p 0 ∈ Ioo a c) (hne : b ≠ 0) :
    ∃ γ : ℝ → E, ContDiff ℝ ∞ γ ∧ (∀ t, γ t 0 = t) ∧
      (∀ t, HasDerivAt γ (deriv γ t) t ∧ deriv γ t 0 = 1 ∧
        g b (γ t) (deriv γ t) (deriv γ t) = 0 ∧
        g b (γ t) (deriv γ t) (normal b (γ t)) < 0) ∧
      b (γ a) = 0 ∧ b (γ c) = 0 ∧
      0 < g 0 (γ a) (γ c - γ a) (γ c - γ a) ∧
      (c-a)^2 < (γ c 1 - γ a 1)^2 + (γ c 2 - γ a 2)^2 + (γ c 3 - γ a 3)^2 := by
  obtain ⟨p,hp⟩ := Function.ne_iff.mp hne
  obtain ⟨γ,hs,ht,hv,_,_,hgt⟩ := null_crossing hb hc hac hcut p hp 1 one_pos
  refine ⟨γ,hs,ht,hv,?_,?_,?_,hgt⟩
  · by_contra h
    exact (hcut _ h).1.ne (ht a).symm
  · by_contra h
    exact (hcut _ h).2.ne (ht c)
  · simp only [g,Pi.zero_apply,Pi.sub_apply,ht,zero_mul,sub_zero]
    nlinarith only [hgt]



private theorem tilt_square_bound {x e w : ℝ} (hw : 0 < w) (h1 : w ≤ 1) (he : |e| ≤ w / 2) :
    ((1-w)*x + e)^2 ≤ (1-w)*x^2 + w / 4 := by
  apply le_of_mul_le_mul_left _ hw
  have h := sq_le_sq.mpr (he.trans (le_abs_self _))
  linear_combination h + mul_nonneg (sub_nonneg.mpr h1) (sq_nonneg (w*x-e))

private theorem inward {b : Shift} {x v u h : E} {l k : ℝ}
    (hv : v 0 = 1) (hn : g b x v v = 0) (hl : 0 < l) (hk : 0 < k) (hk1 : k*l ≤ 1)
    (hu : u = normal b x - v) (hh : h 0 = 0)
    (hb : l * ‖h‖ + ‖b (x + l • u) - b x‖ ≤ k*l/2) :
    let z := x + l • u
    let w := v + ((k*l) • u + l • h)
    w 0 = 1 ∧ g b z w w < 0 ∧ g b z w (normal b z) < 0 := by
  dsimp only
  have he (j : Fin 4) : |l*h j| ≤ l * ‖h‖ := by
    rw [abs_mul,abs_of_pos hl]
    exact mul_le_mul_of_nonneg_left (by simpa using norm_le_pi_norm h j) hl.le
  have he' (j : Fin 4) (i : Fin 2) : |l*h j - (b (x + l • u) i - b x i)| ≤ k*l/2 :=
    (abs_sub _ _).trans ((add_le_add (he j) (by simpa using norm_le_pi_norm (b (x + l • u) - b x) i)).trans hb)
  have h₁ := tilt_square_bound (x := v 1 - b x 0) (mul_pos hk hl) hk1 (he' 1 0)
  have h₂ := tilt_square_bound (x := v 2 - b x 1) (mul_pos hk hl) hk1 (he' 2 1)
  have h₃ := tilt_square_bound (x := v 3) (mul_pos hk hl) hk1
    ((he 3).trans ((le_add_of_nonneg_right (norm_nonneg _)).trans hb))
  have h0 : (v + ((k*l) • u + l • h)) 0 = 1 := by
    simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul,hu,Pi.sub_apply,hv,hh]
    simp [normal,pt]
  refine ⟨h0,?_,?_⟩
  · simp only [g,h0,hv,mul_one] at hn ⊢
    have hu1 : u 1 = b x 0 - v 1 := by rw [hu]; rfl
    have hu2 : u 2 = b x 1 - v 2 := by rw [hu]; rfl
    have hu3 : u 3 = 0 - v 3 := by rw [hu]; rfl
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hu1, hu2, hu3]
    linear_combination h₁ + h₂ + h₃ + (1-k*l)*hn + (mul_pos hk hl)/4
  · simp only [g,h0]; simp [normal,pt]

-- A small exponentially weighted displacement towards the normal contracts
-- the unit relative velocity, dominating the change in shift and direction.
set_option maxHeartbeats 800000 in
theorem timelike_crossing {b : Shift} {a c : ℝ}
    (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hac : a < c)
    (hcut : ∀ p, b p ≠ 0 → p 0 ∈ Ioo a c) (p : E) (hp : b p ≠ 0)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ γ : ℝ → E, ContDiff ℝ ∞ γ ∧ (∀ t, γ t 0 = t) ∧
      (∀ t ∈ Icc a c, HasDerivAt γ (deriv γ t) t ∧ deriv γ t 0 = 1 ∧
        g b (γ t) (deriv γ t) (deriv γ t) < 0 ∧
        g b (γ t) (deriv γ t) (normal b (γ t)) < 0) ∧
      |γ a 3 - (a + (p 3 - p 0))| < ε ∧ |γ c 3 - (c + (p 3 - p 0))| < ε ∧
      (c-a)^2 < (γ c 1 - γ a 1)^2 + (γ c 2 - γ a 2)^2 + (γ c 3 - γ a 3)^2 := by
  obtain ⟨x,hx,ht,hv,ha,hc',hfar⟩ := null_crossing hb hc hac hcut p hp ε hε
  let u := fun t => normal b (x t) - deriv x t
  have hn : ContDiff ℝ ∞ (fun t => normal b (x t)) := by
    apply contDiff_pi.mpr
    intro i
    fin_cases i
    · exact contDiff_const
    · exact (contDiff_pi.mp hb 0).comp hx
    · exact (contDiff_pi.mp hb 1).comp hx
    · exact contDiff_const
  have hu : ContDiff ℝ ∞ u := hn.sub (contDiff_infty_iff_deriv.mp hx).2
  have hu0 (t : ℝ) : u t 0 = 0 := by
    change 1 - deriv x t 0 = 0
    rw [(hv t).2.1,sub_self]
  obtain ⟨hd,hdu⟩ := contDiff_infty_iff_deriv.mp hu
  obtain ⟨L,hL⟩ := ContDiff.lipschitzWith_of_hasCompactSupport hc hb (by simp)
  obtain ⟨C,hC⟩ := (isCompact_Icc (a := a) (b := c)).exists_bound_of_continuousOn
    (hdu.continuous.norm.add ((continuous_const (y := (L:ℝ))).mul hu.continuous.norm)).continuousOn
  let k := 2 * |C| + 1
  have hk : 0 < k := by unfold k; positivity
  let r := fun (δ t : ℝ) => δ * Real.exp (k*(t-c))
  let y := fun (δ t : ℝ) => x t + r δ t • u t
  have hy (t : ℝ) (j : Fin 4) : Continuous (fun δ => y δ t j) := by
    simp only [y,r,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    fun_prop
  have hy0 (t : ℝ) : y 0 t = x t := by simp [y,r]
  have near (t : ℝ) (ht' : |x t 3 - (t + (p 3 - p 0))| < ε) :
      ∀ᶠ δ in 𝓝 (0:ℝ), |y δ t 3 - (t + (p 3 - p 0))| < ε :=
    ((hy t 3).continuousAt.sub continuousAt_const).abs.eventually_lt continuousAt_const (by simpa only [Pi.sub_apply,hy0] using ht')
  have far : ∀ᶠ δ in 𝓝 (0:ℝ), (c-a)^2 <
      (y δ c 1 - y δ a 1)^2 + (y δ c 2 - y δ a 2)^2 + (y δ c 3 - y δ a 3)^2 := by
    refine continuousAt_const.eventually_lt ?_ (by simpa only [hy0] using hfar)
    fun_prop
  have small : ∀ᶠ δ in 𝓝 (0:ℝ), k*δ < 1 :=
    (continuousAt_const.mul continuousAt_id).eventually_lt continuousAt_const (by simp)
  obtain ⟨δ,hδ,hδk,h₁,h₂,h₃⟩ := ((show ∀ᶠ δ in 𝓝[>] (0:ℝ), 0 < δ from self_mem_nhdsWithin).and
    (eventually_nhdsWithin_of_eventually_nhds (small.and ((near a (by simpa [ha] using hε)).and
      ((near c hc').and far))))).exists
  have sy : ContDiff ℝ ∞ (y δ) := hx.add ((show ContDiff ℝ ∞ (r δ) by unfold r; fun_prop).smul hu)
  refine ⟨y δ,sy,?_,?_,h₁,h₂,h₃⟩
  · intro t
    simp [y,ht,hu0]
  intro t ht'
  have hr : HasDerivAt (r δ) (k * r δ t) t := by
    apply (((((hasDerivAt_id' t).sub_const c).const_mul k).exp).const_mul δ).congr_deriv
    dsimp [r]; ring
  have dy : HasDerivAt (y δ) (deriv x t + ((k * r δ t) • u t + r δ t • deriv u t)) t := by
    rw [add_comm (_ • _)]
    exact (hv t).1.add (hr.smul (hd t).hasDerivAt)
  refine ⟨(sy.differentiable (by simp) t).hasDerivAt,?_⟩
  rw [dy.deriv]
  have hrp : 0 < r δ t := by unfold r; positivity
  apply inward (hv t).2.1 (hv t).2.2.1 hrp hk _ rfl
  · have hd0 := hasDerivAt_pi.mp (hd t).hasDerivAt 0
    simp only [hu0] at hd0
    exact hd0.unique (hasDerivAt_const _ _)
  · have hbd := hL.norm_sub_le (x t + r δ t • u t) (x t)
    rw [add_sub_cancel_left,norm_smul,Real.norm_eq_abs,abs_of_pos hrp] at hbd
    apply (add_le_add_right hbd _).trans
    have hh := hC t ht'
    rw [Real.norm_eq_abs] at hh
    have HH := (le_abs_self _).trans (hh.trans (le_abs_self C))
    unfold k
    simp only [Pi.add_apply,Pi.mul_apply] at HH
    linear_combination mul_le_mul_of_nonneg_left HH hrp.le + hrp.le / 2
  · refine le_trans (mul_le_mul_of_nonneg_left ?_ hk.le) hδk.le
    exact mul_le_of_le_one_right hδ.le (Real.exp_le_one_iff.mpr
      (mul_nonpos_of_nonneg_of_nonpos hk.le (sub_nonpos.mpr ht'.2)))

-- Both static spatial endpoints lie outside the entire spacetime support.
theorem timelike_exterior {b : Shift} (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b)
    (hne : b ≠ 0) (R : ℝ) :
    ∃ (a c : ℝ) (γ : ℝ → E), a < c ∧ ContDiff ℝ ∞ γ ∧ (∀ t, γ t 0 = t) ∧
      (∀ t ∈ Icc a c, HasDerivAt γ (deriv γ t) t ∧ deriv γ t 0 = 1 ∧
        g b (γ t) (deriv γ t) (deriv γ t) < 0 ∧
        g b (γ t) (deriv γ t) (normal b (γ t)) < 0) ∧
      (∀ q ∈ tsupport b, q 0 ∈ Ioo a c ∧ q 3 ∈ Ioo (γ a 3) (γ c 3)) ∧
      γ a 3 < -R ∧ R < γ c 3 ∧
      (c-a)^2 < (γ c 1 - γ a 1)^2 + (γ c 2 - γ a 2)^2 + (γ c 3 - γ a 3)^2 := by
  obtain ⟨p,hp⟩ : ∃ p, b p ≠ 0 := by
    by_contra! h
    exact hne (funext h)
  obtain ⟨C,hC⟩ := hc.isCompact.exists_bound_of_continuousOn continuous_id.continuousOn
  let T := |C| + |R| + |p 3 - p 0| + 2
  have hT : 0 < T := by unfold T; positivity
  have hbound (q : E) (hq : q ∈ tsupport b) (i : Fin 4) : -|C| ≤ q i ∧ q i ≤ |C| := by
    rw [← abs_le, ← Real.norm_eq_abs]
    exact ((norm_le_pi_norm q i).trans (hC q hq)).trans (le_abs_self C)
  have hcut (q : E) (hq : q ∈ tsupport b) : q 0 ∈ Ioo (-T) T := by
    obtain ⟨hl,hu⟩ := hbound q hq 0
    unfold T
    constructor <;> linarith [abs_nonneg R,abs_nonneg (p 3 - p 0)]
  obtain ⟨γ,hs,ht,hv,ha,hc',hd⟩ := timelike_crossing hb hc (neg_lt_self hT)
    (fun q hq => hcut q (subset_tsupport b hq)) p hp 1 one_pos
  have hl : γ (-T) 3 < -|C| - |R| := by
    unfold T at *
    linarith [(abs_lt.mp ha).2,le_abs_self (p 3 - p 0)]
  have hu : |C| + |R| < γ T 3 := by
    unfold T at *
    linarith [(abs_lt.mp hc').1,neg_le_abs (p 3 - p 0)]
  refine ⟨-T,T,γ,neg_lt_self hT,hs,ht,hv,?_,?_,?_,hd⟩
  · intro q hq
    obtain ⟨lo,hi⟩ := hbound q hq 3
    exact ⟨hcut q hq,by constructor <;> linarith [abs_nonneg R]⟩
  · linarith [abs_nonneg C,le_abs_self R]
  · linarith [abs_nonneg C,le_abs_self R]


def stationary (p : E) (t : ℝ) : E := ![t,p 1,p 2,p 3]

def ExteriorClock (b : Shift) (p : E) : Prop :=
  stationary p (p 0) = p ∧ ∀ t, stationary p t ∉ tsupport b ∧
    HasDerivAt (stationary p) ![1,0,0,0] t ∧
    g b (stationary p t) ![1,0,0,0] ![1,0,0,0] = -1

private theorem exterior_clock {b : Shift} {p : E}
    (h : ∀ q ∈ tsupport b, q 3 ≠ p 3) : ExteriorClock b p := by
  constructor
  · ext i; fin_cases i <;> rfl
  intro t
  have hx : stationary p t ∉ tsupport b := fun hk => h _ hk rfl
  have hz : b (stationary p t) = 0 := by
    by_contra hne
    exact hx (subset_tsupport b hne)
  refine ⟨hx, ?_, ?_⟩
  · apply hasDerivAt_pi.mpr
    intro i
    fin_cases i
    · exact hasDerivAt_id' t
    · exact hasDerivAt_const t (p 1)
    · exact hasDerivAt_const t (p 2)
    · exact hasDerivAt_const t (p 3)
  · norm_num [g,hz]

theorem spacelike_flights (b : Shift) (hb : ContDiff ℝ ∞ b)
    (hc : HasCompactSupport b) (hne : b ≠ 0) :
    (∀ a c : ℝ, a < c → (∀ p, b p ≠ 0 → p 0 ∈ Ioo a c) →
      ∃ γ : ℝ → E, ContDiff ℝ ∞ γ ∧ (∀ t, γ t 0 = t) ∧
        (∀ t, HasDerivAt γ (deriv γ t) t ∧ deriv γ t 0 = 1 ∧
          g b (γ t) (deriv γ t) (deriv γ t) = 0 ∧
          g b (γ t) (deriv γ t) (normal b (γ t)) < 0) ∧
        b (γ a) = 0 ∧ b (γ c) = 0 ∧
        0 < g 0 (γ a) (γ c - γ a) (γ c - γ a) ∧
        (c-a)^2 < (γ c 1 - γ a 1)^2 + (γ c 2 - γ a 2)^2 + (γ c 3 - γ a 3)^2) ∧
    ∀ R : ℝ, ∃ (a c : ℝ) (γ : ℝ → E), a < c ∧ ContDiff ℝ ∞ γ ∧ (∀ t, γ t 0 = t) ∧
      (∀ t ∈ Icc a c, HasDerivAt γ (deriv γ t) t ∧ deriv γ t 0 = 1 ∧
        g b (γ t) (deriv γ t) (deriv γ t) < 0 ∧
        g b (γ t) (deriv γ t) (normal b (γ t)) < 0) ∧
      (∀ q ∈ tsupport b, q 0 ∈ Ioo a c ∧ q 3 ∈ Ioo (γ a 3) (γ c 3)) ∧
      γ a 3 < -R ∧ R < γ c 3 ∧ ExteriorClock b (γ a) ∧ ExteriorClock b (γ c) ∧
      0 < g 0 (γ a) (γ c - γ a) (γ c - γ a) ∧
      (c-a)^2 < (γ c 1 - γ a 1)^2 + (γ c 2 - γ a 2)^2 + (γ c 3 - γ a 3)^2 := by
  constructor
  · exact fun _ _ hac hcut => spacelike_null_flight hb hc hac hcut hne
  · intro R
    obtain ⟨a,c,γ,hac,hs,ht,hv,hsupp,ha,hc',hgt⟩ := timelike_exterior hb hc hne R
    refine ⟨a,c,γ,hac,hs,ht,hv,hsupp,ha,hc',?_,?_,?_,hgt⟩
    · exact exterior_clock fun q hq => (hsupp q hq).2.1.ne'
    · exact exterior_clock fun q hq => (hsupp q hq).2.2.ne
    · simp only [g,Pi.zero_apply,Pi.sub_apply,ht,zero_mul,sub_zero]
      nlinarith only [hgt]

-- A flat causal curve cannot satisfy the strict endpoint comparison, even if it is not straight.
theorem flat_causal_bound {a c : ℝ} (hac : a < c) {γ : ℝ → E}
    (hs : ContDiff ℝ ∞ γ)
    (hv : ∀ t ∈ Ioo a c, deriv γ t 0 = 1 ∧ g 0 (γ t) (deriv γ t) (deriv γ t) ≤ 0) :
    (γ c 1 - γ a 1)^2 + (γ c 2 - γ a 2)^2 + (γ c 3 - γ a 3)^2 ≤ (c-a)^2 := by
  let d := γ c - γ a
  let L (v : E) := d 1 * v 1 + d 2 * v 2 + d 3 * v 3
  have hd (t : ℝ) : HasDerivAt (fun s => L (γ s)) (L (deriv γ t)) t := by
    have h := hasDerivAt_pi.mp ((hs.differentiable (by simp) t).hasDerivAt)
    exact (((h 1).const_mul (d 1)).fun_add ((h 2).const_mul (d 2))).fun_add ((h 3).const_mul (d 3))
  have hc : Continuous (fun s => L (γ s)) :=
    continuous_iff_continuousAt.mpr fun t => (hd t).continuousAt
  obtain ⟨t,ht,he⟩ := exists_hasDerivAt_eq_slope _ _ hac hc.continuousOn (fun s _ => hd s)
  let v := deriv γ t
  obtain ⟨ht',hvel⟩ := hv t ht
  simp only [g,Pi.zero_apply,ht',mul_one,sub_zero] at hvel
  have hu : v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2 ≤ 1 := by unfold v; nlinarith only [hvel]
  have he' : (c-a) * L v = d 1 ^ 2 + d 2 ^ 2 + d 3 ^ 2 := by
    rw [mul_comm,show L v = _ from he,div_mul_cancel₀ _ (sub_ne_zero.mpr hac.ne')]
    simp only [L,d,Pi.sub_apply]
    ring
  change d 1 ^ 2 + d 2 ^ 2 + d 3 ^ 2 ≤ (c-a)^2
  unfold L at he'
  nlinarith only [he',mul_le_mul_of_nonneg_left hu (sq_nonneg (c-a)),
    sq_nonneg (d 1 - (c-a)*v 1), sq_nonneg (d 2 - (c-a)*v 2), sq_nonneg (d 3 - (c-a)*v 3)]

#print axioms spacelike_flights
#print axioms flat_causal_bound
end Lens
end
