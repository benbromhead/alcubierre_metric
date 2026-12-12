import Mathlib

noncomputable section
open Set Filter Topology MeasureTheory
open scoped RealInnerProductSpace
namespace Arrival
abbrev V := EuclideanSpace ℝ (Fin 3)
abbrev Pair := V × V

def displacement (r : ℝ) (p : Pair) : V := p.2 - r • p.1

def starts (S : Set Pair) (R : ℝ) : Set Pair := {p ∈ S | ‖p.1‖ ≤ R}

/-- No competitor enters at or behind the initial plane and exits at or ahead
of the final plane with at least one strict inequality. -/
def supported (S : Set Pair) (p : Pair) (e : V) : Prop :=
  ∀ q ∈ S, ⟪e, q.1⟫ ≤ ⟪e, p.1⟫ → ⟪e, p.2⟫ ≤ ⟪e, q.2⟫ →
    ⟪e, q.1⟫ = ⟪e, p.1⟫ ∧ ⟪e, p.2⟫ = ⟪e, q.2⟫

/-- Endpoint variation and its affine flux identity. The geometric origin
of these data (null curves, parallel screens, tidal curvature) is external. -/
structure Screen (S : Set Pair) (p : Pair) (e : V) (r a b : ℝ) where
  x : ℝ → V
  y : ℝ → V
  x0 : x 0 = p.1
  y0 : y 0 = p.2
  feasible : ∀ᶠ s in 𝓝 (0 : ℝ), (x s, y s) ∈ S
  v : ℝ → V
  w : ℝ → V
  dx : ∀ s, HasDerivAt x (v s) s
  dy : ∀ s, HasDerivAt y (w s) s
  unitX : ‖v 0‖ = 1
  unitY : ‖w 0‖ = 1
  A : V
  B : V
  dv : HasDerivAt v A 0
  dw : HasDerivAt w B 0
  flux : ℝ → ℝ
  tidal : ℝ → ℝ
  df : ∀ t ∈ Icc a b, HasDerivAt flux (tidal t) t
  reg : ContinuousOn tidal (Icc a b)
  left : flux a = r * ⟪e, A⟫
  right : flux b = ⟪e, B⟫

def TwoScreens (S : Set Pair) (p : Pair) (e : V) (r a b : ℝ) : Prop :=
  ∃ U W : Screen S p e r a b, ⟪U.v 0, W.v 0⟫ = 0 ∧ ⟪U.w 0, W.w 0⟫ = 0

private theorem second_nonpos {g v : ℝ → ℝ} {a : ℝ} (hm : IsLocalMax g 0)
    (hd : ∀ t, HasDerivAt g (v t) t) (ha : HasDerivAt v a 0) : a ≤ 0 := by
  by_contra! ha0
  have hv := hm.hasDerivAt_eq_zero (hd 0)
  have hn : ∀ᶠ t in 𝓝[>] (0 : ℝ), g t ≤ g 0 :=
    (show ∀ᶠ t in 𝓝 (0 : ℝ), g t ≤ g 0 from hm).filter_mono nhdsWithin_le_nhds
  have he : ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < v t ∧ g t ≤ g 0 := by
    filter_upwards [ha.tendsto_slope_zero_right.eventually (lt_mem_nhds ha0), hn,
      self_mem_nhdsWithin] with t ht hg hpos
    have ht0 : 0 < t := hpos
    simp only [zero_add, hv, sub_zero, smul_eq_mul] at ht
    exact ⟨pos_of_mul_pos_right ht (inv_nonneg.mpr ht0.le), hg⟩
  obtain ⟨b, hb, hsub⟩ := mem_nhdsGT_iff_exists_Ioc_subset.mp he
  have hb0 : 0 < b := hb
  have hc : Continuous g := continuous_iff_continuousAt.mpr fun t => (hd t).continuousAt
  obtain ⟨t, ht, hsl⟩ := exists_hasDerivAt_eq_slope g v hb0 hc.continuousOn (fun t _ => hd t)
  have ht' : 0 < v t := (hsub (show t ∈ Ioc 0 b from ⟨ht.1, ht.2.le⟩)).1
  have hb' : g b ≤ g 0 := (hsub (show b ∈ Ioc 0 b from ⟨hb0, le_rfl⟩)).2
  rw [hsl, sub_zero] at ht'
  exact (not_lt_of_ge (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hb') hb0.le)) ht'

private theorem screen_bound {S : Set Pair} {p : Pair} {e : V} {r a b R : ℝ}
    (hr : 1 < r) (hp : ‖p.1‖ < R)
    (he : displacement r p = ‖displacement r p‖ • e)
    (hm : IsMaxOn (fun q => ‖displacement r q‖) (starts S R) p)
    (hab : a < b) (U : Screen S p e r a b) :
    ‖displacement r p‖ * (∫ t in a..b, U.tidal t) ≤ -(r-1)^2 := by
  let z := U.y - r • U.x
  let v := U.w - r • U.v
  have dz (t : ℝ) : HasDerivAt z (v t) t := (U.dy t).sub ((U.dx t).const_smul r)
  have dv : HasDerivAt v (U.B - r • U.A) 0 := U.dw.sub (U.dv.const_smul r)
  have hz : z 0 = displacement r p := by
    change U.y 0 - r • U.x 0 = _
    rw [U.x0,U.y0]; rfl
  have hi : ∀ᶠ t in 𝓝 (0:ℝ), ‖U.x t‖ < R :=
    (U.dx 0).continuousAt.norm.eventually (gt_mem_nhds (by simpa only [U.x0] using hp))
  have hmax : IsLocalMax (fun t => ‖z t‖^2) 0 := by
    filter_upwards [U.feasible, hi] with t ht h
    rw [hz]
    exact pow_le_pow_left₀ (norm_nonneg _) (hm (show (U.x t,U.y t) ∈ starts S R from ⟨ht,h.le⟩)) 2
  have h := second_nonpos hmax (fun t => (dz t).norm_sq)
    (((dz 0).inner ℝ dv).const_mul 2)
  rw [hz,he,real_inner_smul_left,inner_sub_right,real_inner_smul_right,
    real_inner_self_eq_norm_sq] at h
  have hn : r-1 ≤ ‖v 0‖ := by
    have hn := norm_sub_norm_le (r • U.v 0) (U.w 0)
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (by linarith : 0 < r),U.unitX,U.unitY,
      mul_one,norm_sub_rev] at hn
    exact hn
  have hreg : ContinuousOn U.tidal (uIcc a b) := by rw [uIcc_of_le hab.le]; exact U.reg
  have hd : ∀ t ∈ uIcc a b, HasDerivAt U.flux (U.tidal t) t := by
    rw [uIcc_of_le hab.le]; exact U.df
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd hreg.intervalIntegrable, U.left,U.right]
  linarith only [h, pow_le_pow_left₀ (sub_nonneg.mpr hr.le) hn 2]

/-- A finite advance forces a globally supported pair and a strict negative
integrated trace for every pair of admissible screen variations there.
Existence of two variations is an explicit premise, not a vacuous universal. -/
theorem advance (S : Set Pair) (T δ R : ℝ) (hT : 0 < T) (hδ : 0 < δ) (hR : 0 < R)
    (compact : IsCompact (starts S R))
    (witness : ∃ y : V, ((0 : V),y) ∈ S ∧ T + δ ≤ ‖y‖)
    (tail : ∀ p ∈ S, R ≤ ‖p.1‖ → ‖p.2 - p.1‖ ≤ T + δ / 4)
    (variation : ∀ (r : ℝ) (p : Pair) (e : V), 1 < r → p ∈ S → ‖p.1‖ < R →
      ‖e‖ = 1 → displacement r p = ‖displacement r p‖ • e →
      IsMaxOn (fun q => ‖displacement r q‖) (starts S R) p →
      ∃ a b : ℝ, a < b ∧ TwoScreens S p e r a b) :
    let r := 1 + δ / (2 * R)
    ∃ (p : Pair) (e : V), p ∈ S ∧ ‖p.1‖ < R ∧ ‖e‖ = 1 ∧
      displacement r p = ‖displacement r p‖ • e ∧ T + δ / 2 ≤ ⟪e, p.2 - p.1⟫ ∧
      supported S p e ∧ IsMaxOn (fun q => ‖displacement r q‖) (starts S R) p ∧
      (∃ a b : ℝ, a < b ∧ TwoScreens S p e r a b) ∧
      ∀ a b : ℝ, a < b → ∀ U W : Screen S p e r a b,
        ‖displacement r p‖ * (∫ t in a..b, U.tidal t + W.tidal t) ≤ -2 * (r-1)^2 := by
  let r := 1 + δ / (2*R)
  have hr : 1 < r := by unfold r; exact lt_add_of_pos_right _ (by positivity)
  have hs : 0 < r-1 := sub_pos.mpr hr
  have hdr : (r-1)*R = δ/2 := by
    unfold r
    rw [add_sub_cancel_left]
    field_simp
  obtain ⟨y,hy,hg⟩ := witness
  have hy' : ((0:V),y) ∈ starts S R := ⟨hy, by simpa using hR.le⟩
  have hc : Continuous (fun q => ‖displacement r q‖) := by unfold displacement; fun_prop
  obtain ⟨p,hp,hm⟩ := compact.exists_isMaxOn ⟨_,hy'⟩ hc.continuousOn
  have hgain : T + δ ≤ ‖displacement r p‖ := by
    have h := hm hy'
    simp only [mem_ofPred_eq,displacement,smul_zero,sub_zero] at h
    exact hg.trans h
  have hd : 0 < ‖displacement r p‖ := by linarith
  let e := ‖displacement r p‖⁻¹ • displacement r p
  have he : ‖e‖ = 1 := by
    unfold e
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hd),inv_mul_cancel₀ hd.ne']
  have heq : displacement r p = ‖displacement r p‖ • e := by
    unfold e
    rw [smul_smul,mul_inv_cancel₀ hd.ne',one_smul]
  have hinner : ⟪e,p.2⟫ - r * ⟪e,p.1⟫ = ‖displacement r p‖ := by
    rw [← real_inner_smul_right, ← inner_sub_right]
    change ⟪e,displacement r p⟫ = _
    conv_lhs => rw [heq,real_inner_smul_right,real_inner_self_eq_norm_sq,he]
    ring
  have hlow : T + δ / 2 ≤ ⟪e, p.2 - p.1⟫ := by
    have hl := (abs_le.mp (abs_real_inner_le_norm e p.1)).1
    rw [he,one_mul] at hl
    rw [inner_sub_right]
    linarith only [hinner,hgain,hdr,mul_le_mul_of_nonneg_left
      (show -R ≤ ⟪e,p.1⟫ from (neg_le_neg hp.2).trans hl) hs.le]
  have inside (q : Pair) (hq : q ∈ S) (hl : T + δ/2 ≤ ⟪e,q.2-q.1⟫) : ‖q.1‖ < R := by
    by_contra! h
    have hi := real_inner_le_norm e (q.2-q.1)
    rw [he,one_mul] at hi
    linarith [tail q hq h]
  have hp' := inside p hp.1 hlow
  refine ⟨p,e,hp.1,hp',he,heq,hlow,?_,hm,variation r p e hr hp.1 hp' he heq hm,?_⟩
  · intro q hq hx hy
    have hq' : ‖q.1‖ < R := inside q hq (by rw [inner_sub_right] at hlow ⊢; linarith)
    have hmax : ‖displacement r q‖ ≤ ‖displacement r p‖ := hm (show q ∈ starts S R from ⟨hq,hq'.le⟩)
    have hle := real_inner_le_norm e (displacement r q)
    rw [he,one_mul,displacement,inner_sub_right,real_inner_smul_right] at hle
    change ⟪e,q.2⟫ - r * ⟪e,q.1⟫ ≤ ‖displacement r q‖ at hle
    have hz := mul_le_mul_of_nonneg_left hx hs.le
    constructor <;> linarith only [hinner,hle,hmax,hx,hy,hz]
  · intro a b hab U W
    have hu : ContinuousOn U.tidal (uIcc a b) := by rw [uIcc_of_le hab.le]; exact U.reg
    have hw : ContinuousOn W.tidal (uIcc a b) := by rw [uIcc_of_le hab.le]; exact W.reg
    rw [intervalIntegral.integral_add hu.intervalIntegrable hw.intervalIntegrable, mul_add]
    linarith only [screen_bound hr hp' heq hm hab U, screen_bound hr hp' heq hm hab W]

end Arrival
