import Mathlib

/- #266. Scratch Lean core, not a comparator receipt. Coordinates 0,1,2,3 = t,x,y,z.
   External inputs (escape-energy §2–3): flat intrinsic spatial metric, K_xx = -β_x,
   K_xy = -β_y/2, K_xz = -β_z/2, all other independent entries zero;
   G_nn=(tr²K-|K|²)/2. The bare/Einstein projections below are the Jordan
   improvement and conformal transformation formulas, not derived field equations.
   The label map is supplied: physically common normal-flow labels and proper time
   with unit volume Jacobian on the sampled window. F and A are read on those
   labels, extended continuously with F positive outside the window. No claim
   of quantized subvacuum matter, operational preparation or a global spacetime.
   The compact smooth control at the end tests nonvacuity of these analytic inputs. -/

open MeasureTheory Set Filter Topology
open scoped ContDiff
noncomputable section
namespace TunableSample
abbrev Point := Fin 4 → ℝ
abbrev Scalar := Point → ℝ

def partialD (β : Scalar) (p : Point) (i : Fin 4) : ℝ :=
  deriv (fun u : ℝ => β (p + u • Pi.single i (1 : ℝ))) 0

def adm (β : Scalar) (p : Point) : ℝ :=
  let xx := -partialD β p 1
  let xy := -partialD β p 2 / 2
  let xz := -partialD β p 3 / 2
  ((xx + 0 + 0)^2 - (xx^2 + 2*xy^2 + 2*xz^2))/2

def avg (W f : Scalar) := ∫ p, W p * f p

def effective (β : Scalar) (X : Point → Point) (k : ℝ) : Scalar :=
  fun p => adm β (X p) / k

def bare (β : Scalar) (X : Point → Point) (F A : Scalar) (k : ℝ) : Scalar :=
  fun p => F p * (adm β (X p) - 2 * A p * partialD β (X p) 1) / k

def einstein (β : Scalar) (X : Point → Point) (F A : Scalar) (k : ℝ) : Scalar :=
  fun p => (3 * A p ^ 2 - 2 * A p * partialD β (X p) 1 + adm β (X p)) / (k * F p)

structure Patch (B : ℝ → Scalar) (X : ℝ → Point → Point) (W F A : Scalar)
    (c d k : ℝ) : Prop where
  coupling : 0 < k
  slope : d ≠ 0
  window : Continuous W
  compact : HasCompactSupport W
  nonneg : ∀ p, 0 ≤ W p
  normal : (∫ p, W p) = 1
  fc : Continuous F
  fp : ∀ p, 0 < F p
  ac : Continuous A
  margin : ∀ p ∈ Function.support W, d^2 / 4 < 3 * A p ^ 2
  patch : ∀ l ∈ Icc (0 : ℝ) 1, ∀ p ∈ Function.support W,
    ∀ᶠ q in 𝓝 (X l p), B l q = l * (c + d * q 2)

variable {B : ℝ → Scalar} {X : ℝ → Point → Point} {W F A : Scalar} {c d k : ℝ}

private theorem slopes (H : Patch B X W F A c d k) {l : ℝ} (hl : l ∈ Icc (0 : ℝ) 1)
    {p : Point} (hp : p ∈ Function.support W) :
    adm (B l) (X l p) = -(l^2*d^2)/4 ∧ partialD (B l) (X l p) 1 = 0 := by
  have h (i : Fin 4) : partialD (B l) (X l p) i =
      l * (d * (if (2 : Fin 4) = i then 1 else 0)) := by
    let v : Point := Pi.single i 1
    have ct : Continuous (fun u : ℝ => X l p + u • v) := by fun_prop
    have lim : Tendsto (fun u : ℝ => X l p + u • v) (𝓝 0) (𝓝 (X l p)) := by
      simpa using ct.continuousAt (x := 0) |>.tendsto
    have he : (fun u : ℝ => B l (X l p + u • v)) =ᶠ[𝓝 0]
        (fun u => l * (c + d * (X l p 2 + u * v 2))) := by
      filter_upwards [lim.eventually (H.patch l hl p hp)] with u hu
      simpa using hu
    have hd := (((((hasDerivAt_id' (0 : ℝ)).mul_const (v 2)).const_add
      (X l p 2)).const_mul d).const_add c).const_mul l
    change deriv (fun u : ℝ => B l (X l p + u • v)) 0 = _
    rw [he.deriv_eq, hd.deriv]
    simp [v, Pi.single_apply]
  simp [adm, h]
  ring

private theorem avg_eq {f g : Scalar} (h : ∀ p ∈ Function.support W, f p = g p) :
    avg W f = avg W g := by
  apply integral_congr_ae
  filter_upwards with p
  by_cases hp : W p = 0
  · simp [hp]
  · rw [h p hp]

private theorem avg_pos (H : Patch B X W F A c d k) {f : Scalar} (hc : Continuous f)
    (hf : ∀ p ∈ Function.support W, 0 < f p) : 0 < avg W f := by
  obtain ⟨p, hp⟩ : ∃ p, W p ≠ 0 := by
    by_contra! h
    simpa [h] using H.normal
  have nn : 0 ≤ fun p => W p * f p := by
    intro q
    by_cases hq : W q = 0
    · simp [hq]
    · exact mul_nonneg (H.nonneg q) (hf q hq).le
  exact (H.window.mul hc).integral_pos_of_hasCompactSupport_nonneg_nonzero
    H.compact.mul_right nn (mul_ne_zero hp (hf p hp).ne')

private theorem avg_mul (W f : Scalar) (z : ℝ) :
    avg W (fun p => z * f p) = z * avg W f := by
  unfold avg
  rw [← integral_const_mul]
  apply integral_congr_ae
  filter_upwards with p
  ring

/-- Exact sampled contrasts including a positive remaining Einstein energy. -/
theorem projections (H : Patch B X W F A c d k) (l : ℝ) (hl : l ∈ Icc (0 : ℝ) 1) :
    avg W (effective (B l) (X l) k) = -(l^2*d^2)/(4*k) ∧
    avg W (bare (B l) (X l) F A k) = -(l^2*d^2)/(4*k) * avg W F ∧
    avg W (einstein (B l) (X l) F A k) =
      avg W (fun p => 3*A p^2/(k*F p)) - l^2*d^2/(4*k) * avg W (fun p => 1/F p) ∧
    0 < avg W (einstein (B l) (X l) F A k) ∧
    (0 < l → avg W (bare (B l) (X l) F A k) < 0 ∧
      avg W (einstein (B l) (X l) F A k) < avg W (fun p => 3*A p^2/(k*F p))) := by
  have hk := H.coupling
  have hd := H.slope
  have hF := H.fp
  have he : avg W (effective (B l) (X l) k) = -(l^2*d^2)/(4*k) := by
    calc
      _ = avg W (fun _ => -(l^2*d^2)/(4*k)) := by
        apply avg_eq
        intro p hp
        rw [effective, (slopes H hl hp).1]
        ring
      _ = _ := by rw [avg, integral_mul_const, H.normal, one_mul]
  have hb : avg W (bare (B l) (X l) F A k) = -(l^2*d^2)/(4*k) * avg W F := by
    rw [← avg_mul]
    apply avg_eq
    intro p hp
    rw [bare, (slopes H hl hp).1, (slopes H hl hp).2]
    ring
  let f : Scalar := fun p => (3*A p^2-l^2*d^2/4)/(k*F p)
  have hs : avg W (einstein (B l) (X l) F A k) = avg W f := by
    apply avg_eq
    intro p hp
    rw [einstein, (slopes H hl hp).1, (slopes H hl hp).2]
    dsimp [f]
    ring
  have hden : ∀ p, k * F p ≠ 0 := fun p => (mul_pos hk (hF p)).ne'
  have cf : Continuous f :=
    ((continuous_const.mul (H.ac.pow 2)).sub continuous_const).div
      (continuous_const.mul H.fc) hden
  have ci : Continuous (fun p => 1/F p) :=
    continuous_const.div H.fc (fun p => (hF p).ne')
  have cb : Continuous (fun p => 3*A p^2/(k*F p)) :=
    (continuous_const.mul (H.ac.pow 2)).div (continuous_const.mul H.fc) hden
  have hsplit : avg W f = avg W (fun p => 3*A p^2/(k*F p)) -
      l^2*d^2/(4*k) * avg W (fun p => 1/F p) := by
    rw [← avg_mul]
    unfold avg
    have ib : Integrable (fun p => W p * (3*A p^2/(k*F p))) volume :=
      (H.window.mul cb).integrable_of_hasCompactSupport H.compact.mul_right
    have cc : Continuous (fun p => l^2*d^2/(4*k) * (1/F p)) := continuous_const.mul ci
    have ic : Integrable (fun p => W p * (l^2*d^2/(4*k) * (1/F p))) volume :=
      (H.window.mul cc).integrable_of_hasCompactSupport H.compact.mul_right
    rw [← integral_sub ib ic]
    apply integral_congr_ae
    filter_upwards with p
    dsimp [f]
    ring
  refine ⟨he,hb,hs.trans hsplit,?_,?_⟩
  · rw [hs]
    apply avg_pos H cf
    intro p hp
    have hsq : l^2 ≤ 1 := by nlinarith [hl.1,hl.2]
    exact div_pos (sub_pos.mpr (lt_of_le_of_lt
      (div_le_div_of_nonneg_right (by simpa using mul_le_mul_of_nonneg_right hsq (sq_nonneg d))
        (by norm_num : (0 : ℝ) ≤ 4)) (H.margin p hp))) (mul_pos hk (hF p))
  · intro hlp
    rw [hb, hs, hsplit, neg_div, neg_mul]
    have pf := avg_pos H H.fc (fun p _ => hF p)
    have pi' := avg_pos H ci (fun p _ => one_div_pos.mpr (hF p))
    exact ⟨neg_lt_zero.mpr (by positivity), sub_lt_self _ (by positivity)⟩

/-- Every signed target between the negative floor and zero, including both ends. -/
theorem tune (H : Patch B X W F A c d k) (z : ℝ)
    (hz : z ∈ Icc (-(d^2)/(4*k)) 0) :
    ∃ l ∈ Icc (0 : ℝ) 1, avg W (effective (B l) (X l) k) = z ∧
      avg W (bare (B l) (X l) F A k) = z * avg W F ∧
      0 < avg W (einstein (B l) (X l) F A k) ∧
      (z < 0 → avg W (bare (B l) (X l) F A k) < 0) := by
  have hk := H.coupling
  have hd := H.slope
  have hn := neg_nonneg.mpr hz.2
  have hp : 0 < d^2 := by positivity
  let x := -z * (4*k) / d^2
  have hx : 0 ≤ x := by unfold x; positivity
  have hu : x ≤ 1 := by
    have h := (div_le_iff₀ (show 0 < 4*k by positivity)).mp hz.1
    apply (div_le_iff₀ hp).mpr
    nlinarith
  have hl : Real.sqrt x ∈ Icc (0 : ℝ) 1 := ⟨Real.sqrt_nonneg _, Real.sqrt_le_one.mpr hu⟩
  have ht : -((Real.sqrt x)^2*d^2)/(4*k) = z := by
    rw [Real.sq_sqrt hx]
    unfold x
    field_simp
  obtain ⟨e,b,_,p,_⟩ := projections H _ hl
  rw [ht] at e b
  exact ⟨_,hl,e,b,p,fun h => b.trans_lt (mul_neg_of_neg_of_pos h
    (avg_pos H H.fc (fun q _ => H.fp q)))⟩

end TunableSample
