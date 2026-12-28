import Mathlib

noncomputable section
open Set Filter Topology MeasureTheory
open scoped ContDiff
namespace Warp

abbrev E := Fin 4 → ℝ
abbrev P := Fin 3 → ℝ
abbrev Shift := E → P

def e (i : Fin 4) : E := Pi.single i 1
def D (i : Fin 4) (f : E → ℝ) (p : E) : ℝ := fderiv ℝ f p (e i)
def N (b : Shift) (p : E) : E := Fin.cons 1 (b p)
def B (b : Shift) (p : E) (i j : Fin 3) : ℝ := D i.succ (fun q => b q j) p
def K (b : Shift) (p : E) (i j : Fin 3) : ℝ := (B b p i j + B b p j i) / 2
def A (b : Shift) (p : E) (i j : Fin 3) : ℝ := (B b p i j - B b p j i) / 2
def θ (b : Shift) (p : E) : ℝ := ∑ i, K b p i i
def S (b : Shift) (p : E) (i j : Fin 3) : ℝ := K b p i j - if i = j then θ b p / 3 else 0
def Dn (b : Shift) (f : E → ℝ) (p : E) : ℝ := fderiv ℝ f p (N b p)

abbrev Idx := Option (Fin 3)
def frame (b : Shift) (p : E) : Idx → E
  | none => N b p
  | some i => e i.succ

def g (b : Shift) (p v w : E) : ℝ :=
  -(v 0 * w 0) + ∑ i : Fin 3, (v i.succ - b p i * v 0) * (w i.succ - b p i * w 0)

def sgn : Idx → ℝ
  | none => -1
  | some _ => 1

def df (b : Shift) (p : E) (x : Idx) (f : E → ℝ) : ℝ :=
  fderiv ℝ f p (frame b p x)

def bracket (b : Shift) (p : E) (x y : Idx) : E :=
  fun k => df b p x (fun q => frame b q y k) - df b p y (fun q => frame b q x k)

def c (b : Shift) (p : E) (x y z : Idx) : ℝ :=
  g b p (bracket b p x y) (frame b p z)

-- Koszul formula in an orthonormal frame, with output index raised.
def conn (b : Shift) (p : E) (x y z : Idx) : ℝ :=
  sgn z * (c b p x y z - c b p y z x + c b p z x y) / 2

-- Output component w of R(x,y)z.
def riemann (b : Shift) (p : E) (x y z w : Idx) : ℝ :=
  df b p x (fun q => conn b q y z w) - df b p y (fun q => conn b q x z w) +
  ∑ k : Idx, (conn b p y z k * conn b p x k w -
    conn b p x z k * conn b p y k w - sgn k * c b p x y k * conn b p k z w)

def ricci (b : Shift) (p : E) (x y : Idx) : ℝ :=
  ∑ k : Idx, riemann b p k x y k

def coframe (b : Shift) (p v : E) : Idx → ℝ
  | none => v 0
  | some i => v i.succ - b p i * v 0

def ricciAt (b : Shift) (p v w : E) : ℝ :=
  ∑ x : Idx, ∑ y : Idx, coframe b p v x * coframe b p w y * ricci b p x y

def axis (b : Shift) (p : E) (i : Fin 3) (r : ℝ) : E := N b p + r • e i.succ

def nullRicci (b : Shift) (p : E) (i : Fin 3) (r : ℝ) : ℝ :=
  ricciAt b p (axis b p i r) (axis b p i r)

open scoped FourierTransform

-- Spatial shift in physical coordinates, for a common dilation of space and time.
def dilate (b : Shift) (L : ℝ) : Shift := fun x => b (L⁻¹ • x)

def six (Y : E → Fin 3 → ℝ → ℝ) (p : E) : ℝ :=
  (∑ i, (Y p i 1 + Y p i (-1))) / 6

def meanSq (f G : E → ℝ) : ℝ := ∫ p, f p ^ 2 * G p

def scaledG (b : Shift) (L : ℝ) (p : E) : ℝ := six (nullRicci (dilate b L)) (L • p)

abbrev Source := E → E →ₗ[ℝ] E →ₗ[ℝ] ℝ

def sample (b : Shift) (L : ℝ) (T : Source) (p : E) (i : Fin 3) (r : ℝ) : ℝ :=
  let k := axis (dilate b L) (L • p) i r
  T (L • p) k k

-- A single window for all six equally weighted local null directions. The
-- straight correlation lines with tangent v are timelike on the convex patch;
-- coordinate time lines need not be timelike at a large shift.
def Window (b : Shift) (T : ℝ) (f : E → ℝ) (v : E) : Prop :=
  ContDiff ℝ ∞ f ∧ HasCompactSupport f ∧ (∀ p, 0 ≤ f p) ∧ (∫ p, f p ^ 2) = 1 ∧
  v 0 = 1 ∧ ∃ (x : E) (r : ℝ), 0 < r ∧ tsupport f ⊆ Metric.ball x r ∧
    ∀ p ∈ Metric.ball x r, p 0 ∈ Ioo 0 T ∧ g b p v v < 0 ∧ six (nullRicci b) p < 0

-- K is the real symmetric difference of the dimensionless mixed kinetic
-- covariances, already averaged over the six directions and summed over
-- species with their positive weights. The coincidence value is NOT assumed
-- nonnegative. Both arguments move in the local frame at their own event.
def correlation (f : E → ℝ) (v : E) (K : E → E → ℝ) (s : ℝ) : ℂ :=
  ↑(∫ p, f p * f (p + s • v) * K p (p + s • v))

-- Positive-type comparison after timelike pullback and spatial testing.
-- Frequencies are cycles: because the SECOND argument is p+s v, the tested
-- phase is exp(+2πi νs), i.e. Mathlib Fourier frequency −ν. A and R are the
-- actual and reference densities on ν≥0, respectively. No diagonal lower
-- bound, inversion formula or frequency reflection is input.
structure Comparison (f : E → ℝ) (v : E) (K : E → E → ℝ) (A R : ℝ → ℝ) : Prop where
  regular : Continuous (Function.uncurry K)
  symm : ∀ x y, K x y = K y x
  fourier : Integrable (𝓕 (correlation f v K))
  reference : IntegrableOn R (Ioi 0)
  positive : ∀ ν ≥ (0 : ℝ), 0 ≤ A ν ∧ 0 ≤ R ν
  difference : ∀ ν ≥ (0 : ℝ), A ν - R ν = (𝓕 (correlation f v K) (-ν)).re

def penalty (R : ℝ → ℝ) : ℝ := 2 * ∫ ν in Ioi (0 : ℝ), R ν

-- Exact projected source equation on the tested patch. H and U are the local
-- corrections and matched reference stress in L⁴ units, Z an independent
-- error in physical stress units. M is the matched Einstein coefficient.
-- Minimal scalar comparison only. Pullback, positivity, matching and any
-- bounds uniform in physical masses or L remain external physical inputs.
structure WindowLaw (b : Shift) (f : E → ℝ) (L M ε C₀ C₁ : ℝ)
    (K : E → E → ℝ) (H U Z : E → ℝ) (T : Source) : Prop where
  equation : ∀ p, f p ≠ 0 → six (sample b L T) p = M * scaledG b L p +
    (H p - U p - K p p) / L ^ 4 + Z p
  localInt : Integrable (fun p => f p ^ 2 * H p)
  refInt : Integrable (fun p => f p ^ 2 * U p)
  errorInt : Integrable (fun p => f p ^ 2 * Z p)
  matched : |meanSq f H| + |meanSq f U| ≤ C₀ + C₁ * Real.log L
  error : |meanSq f Z| ≤ ε * M / L ^ 2

def windowScale (M d ε C₀ C₁ Q : ℝ) : ℝ :=
  max 1 (max (Real.sqrt (4 * (C₀ + Q) / (M * (d - ε)))) (4 * C₁ / (M * (d - ε))))

def WindowViolation (b : Shift) (T L : ℝ) (f : E → ℝ) (Y : Source) : Prop :=
  ∃ p : E, f p ≠ 0 ∧ (L • p) 0 ∈ Ioo 0 (L * T) ∧
    ∃ (i : Fin 3) (r : ℝ), (r = 1 ∨ r = -1) ∧
      let x := L • p
      let k := axis (dilate b L) x i r
      k 0 = 1 ∧ g (dilate b L) x k (N (dilate b L) x) = -1 ∧
        g (dilate b L) x k k = 0 ∧ Y x k k < 0

-- No final condition, small-amplitude, zero-curl or return assumption. Only
-- the closed test slab needs compact support. The window and its margin are
-- chosen before the size, error budgets, state and reference are supplied.
lemma K_symm (b : Shift) (p : E) (i j : Fin 3) : K b p i j = K b p j i := by
  simp only [K, add_comm]

lemma A_skew (b : Shift) (p : E) (i j : Fin 3) : A b p i j = -A b p j i := by
  unfold A; ring

lemma K_smooth {b : Shift} (hb : ContDiff ℝ ∞ b) (i j : Fin 3) :
    ContDiff ℝ ∞ (fun q => K b q i j) := by
  have hd (a d : Fin 3) : ContDiff ℝ ∞ (fun q => B b q a d) :=
    ((((contDiff_apply ℝ (fun _ : Fin 3 => ℝ) d).comp hb).fderiv_right
      (m := ∞) (by simp))).clm_apply contDiff_const
  exact ((hd i j).add (hd j i)).div_const _


lemma axis_future_null (b : Shift) (p : E) (i : Fin 3) (r : ℝ) (hr : r = 1 ∨ r = -1) :
    axis b p i r 0 = 1 ∧ g b p (axis b p i r) (N b p) = -1 ∧
    g b p (axis b p i r) (axis b p i r) = 0 := by
  rcases hr with rfl | rfl <;> simp [axis, g, N, e, Pi.single_apply, mul_ite]

lemma null_pair (b : Shift) (p : E) (i : Fin 3) :
    nullRicci b p i 1 + nullRicci b p i (-1) = 2 * (ricci b p none none + ricci b p (some i) (some i)) := by
  have hx (r : ℝ) (j : Fin 3) :
      coframe b p (axis b p i r) (some j) = if j = i then r else 0 := by
    simp [coframe, axis, N, e, Pi.single_apply, mul_ite]
  have h0 (r : ℝ) : coframe b p (axis b p i r) none = 1 := by
    simp [coframe, axis, N, e]
  simp [nullRicci, ricciAt, Fintype.sum_option, hx, h0, ite_mul, mul_ite, Finset.sum_add_distrib]
  ring

private lemma c_eval (b : Shift) (p : E) (x y z : Idx) : c b p x y z =
    match x, y, z with
    | some i, none, some j => B b p i j
    | none, some i, some j => -B b p i j
    | _, _, _ => 0 := by
  cases x <;> cases y <;> cases z <;>
    simp [c, g, bracket, df, frame, N, B, D, e, Pi.single_apply, mul_ite]

private lemma conn_eval (b : Shift) (p : E) (x y z : Idx) : conn b p x y z =
    match x, y, z with
    | some i, none, some j => K b p i j
    | none, some i, some j => -A b p i j
    | some i, some j, none => K b p i j
    | _, _, _ => 0 := by
  cases x <;> cases y <;> cases z <;> simp [conn, c_eval, sgn, K, A]
  ring


lemma normal_components (b : Shift) (p : E) :
    ricci b p none none = ∑ i : Fin 3, riemann b p (some i) none none (some i) := by
  rw [ricci, Fintype.sum_option]
  suffices riemann b p none none none none = 0 by rw [this, zero_add]
  simp [riemann, conn_eval, c_eval]

lemma tidal (b : Shift) (p : E) (i j : Fin 3) :
    riemann b p (some i) none none (some j) = -Dn b (fun q => K b q i j) p -
      (∑ k, (A b p i k * K b p k j + A b p j k * K b p i k)) -
      (∑ k, K b p i k * K b p k j) := by
  simp [riemann, Fintype.sum_option, conn_eval, c_eval, sgn, df, frame, Dn]
  conv_rhs => rw [← sub_add_eq_sub_sub, ← Finset.sum_add_distrib, sub_eq_add_neg, ← Finset.sum_neg_distrib]
  congr 1
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  unfold K A; ring

lemma gauss (b : Shift) (p : E) (k i j l : Fin 3) :
    riemann b p (some k) (some i) (some j) (some l) =
      K b p i j * K b p k l - K b p k j * K b p i l := by
  simp [riemann, Fintype.sum_option, conn_eval, c_eval, df]

lemma time_spatial (b : Shift) (p : E) (i j : Fin 3) :
    riemann b p none (some i) (some j) none = Dn b (fun q => K b q i j) p +
      (∑ k, (A b p i k * K b p k j + A b p j k * K b p i k)) +
      (∑ k, K b p i k * K b p k j) := by
  simp [riemann, Fintype.sum_option, conn_eval, c_eval, sgn, df, frame, Dn]
  conv_rhs => rw [add_assoc, ← Finset.sum_add_distrib]
  congr 1
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  unfold K A; ring

lemma spatial_ricci (b : Shift) (p : E) (i j : Fin 3) :
    ricci b p (some i) (some j) = Dn b (fun q => K b q i j) p +
      (∑ k, (A b p i k * K b p k j + A b p j k * K b p i k)) + θ b p * K b p i j := by
  simp only [ricci, Fintype.sum_option, time_spatial, gauss, Finset.sum_sub_distrib,
    ← Finset.mul_sum, θ]
  simp_rw [mul_comm (K b p i j), mul_comm (K b p i _)]
  ring


private theorem z_axis_zero {f : E → ℝ} (hf : Differentiable ℝ f)
    (hc : HasCompactSupport f) (i : Fin 4) (hd : ∀ p, D i f p = 0) (p : E) : f p = 0 := by
  let L : ℝ → E := fun t => p + t • e i
  have hL (t : ℝ) : HasDerivAt L (e i) t := by
    simpa only [one_smul] using ((hasDerivAt_id' t).smul_const (e i)).const_add p
  have hder (t : ℝ) : HasDerivAt (f ∘ L) 0 t := by
    rw [← hd (L t)]
    exact (hf (L t)).hasFDerivAt.comp_hasDerivAt t (hL t)
  obtain ⟨M, hM⟩ := hc.isCompact.bddAbove_image (continuous_apply i).continuousOn
  let u := M - p i + 1
  have hout : f (L u) = 0 := by
    by_contra hn
    have hle : L u i ≤ M := hM ⟨L u, subset_tsupport f hn, rfl⟩
    simp [L, e, u] at hle
    linarith
  have hconst := is_const_of_deriv_eq_zero (fun t => (hder t).differentiableAt)
    (fun t => (hder t).deriv) 0 u
  simpa [L] using hconst.trans hout

lemma θ_smooth {b : Shift} (hb : ContDiff ℝ ∞ b) : ContDiff ℝ ∞ (θ b) :=
  ContDiff.sum (f := fun i q => K b q i i) (fun i _ => K_smooth hb i i)

private lemma tr_Dn {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E) :
    (∑ i, Dn b (fun q => K b q i i) p) = Dn b (θ b) p := by
  unfold Dn θ
  rw [fderiv_fun_sum (A := fun i q => K b q i i)
    (fun i _ => (K_smooth hb i i).differentiable (by simp) p), sum_apply]

private lemma tr_rotation (b : Shift) (p : E) :
    (∑ i, ∑ k, (A b p i k * K b p k i + A b p i k * K b p i k)) = 0 := by
  let f := fun i k => A b p i k * K b p k i + A b p i k * K b p i k
  have he : (∑ i, ∑ k, f i k) = -(∑ i, ∑ k, f i k) := by
    conv_lhs => rw [Finset.sum_comm]
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro k _
    unfold f
    rw [A_skew b p k i]
    ring
  change (∑ i, ∑ k, f i k) = 0
  linarith

lemma normal_ricci {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E) :
    ricci b p none none = -Dn b (θ b) p - ∑ i, ∑ j, (K b p i j)^2 := by
  rw [normal_components]
  simp only [tidal, Finset.sum_sub_distrib, Finset.sum_neg_distrib, tr_Dn hb, tr_rotation, sub_zero]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [K_symm b p j i, sq]

lemma spatial_trace {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E) :
    (∑ i, ricci b p (some i) (some i)) = Dn b (θ b) p + (θ b p)^2 := by
  simp only [spatial_ricci]
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, tr_Dn hb, tr_rotation, add_zero,
    ← Finset.mul_sum, sq]
  rfl

lemma strain_split (b : Shift) (p : E) :
    (∑ i, ∑ j, (K b p i j)^2) = (∑ i, ∑ j, (S b p i j)^2) + (θ b p)^2 / 3 := by
  have row (i : Fin 3) : (∑ j, (S b p i j)^2) =
      (∑ j, (K b p i j)^2) + ((θ b p / 3)^2 - (2 * θ b p / 3) * K b p i i) := by
    have entry (j : Fin 3) : (S b p i j)^2 = (K b p i j)^2 +
        if i = j then (θ b p / 3)^2 - (2 * θ b p / 3) * K b p i i else 0 := by
      by_cases h : i = j
      · subst j; simp only [S, ite_true]; ring
      · simp [S, h]
    simp [entry, Finset.sum_add_distrib]
  simp only [row, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
    Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  unfold θ
  push_cast
  ring

lemma null_sum {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E) :
    (∑ i, (nullRicci b p i 1 + nullRicci b p i (-1))) =
      -4 * Dn b (θ b) p - 6 * (∑ i, ∑ j, (S b p i j)^2) := by
  simp only [null_pair, ← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, normal_ricci hb, spatial_trace hb,
    strain_split]
  push_cast
  ring


lemma axis_focusing {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E)
    (h : 0 ≤ ∑ i, (nullRicci b p i 1 + nullRicci b p i (-1))) :
    Dn b (θ b) p ≤ -(3 / 2) * (∑ i, ∑ j, (S b p i j)^2) := by
  rw [null_sum hb] at h
  linarith

private def winCut (χ : ℝ → ℝ) (b : Shift) : Shift := fun p => χ (p 0) • b p

private def winNonneg (b : Shift) (T : ℝ) : Prop :=
  ∀ p : E, p 0 ∈ Ioo 0 T → 0 ≤ six (nullRicci b) p

section
variable {b : Shift} {T L M d ε C₀ C₁ Q : ℝ} {f H U Z : E → ℝ} {v : E}
  {κ : E → E → ℝ} {A R : ℝ → ℝ} {Y : Source} {χ : ℝ → ℝ}

private theorem lvw_inside (hb : ContDiff ℝ ∞ b)
    (hflat : ∀ p : E, p 0 = 0 → b p = 0) {p : E} (hp : p 0 ∈ Icc 0 T) (hθ : 0 < θ b p) :
    p ∈ closure (Function.support b ∩ {x : E | x 0 ∈ Icc 0 T}) ∧ 0 < p 0 := by
  by_contra hout
  have hzero : ∀ᶠ x in 𝓝 p, x 0 = p 0 → b x = 0 := by
    rcases hp.1.eq_or_lt with h | h
    · exact Eventually.of_forall fun x hx => hflat x (hx.trans h.symm)
    · have ho : p ∉ closure (Function.support b ∩ {x : E | x 0 ∈ Icc 0 T}) :=
        fun hm => hout ⟨hm, h⟩
      filter_upwards [isClosed_closure.isOpen_compl.mem_nhds ho] with x hx hxp
      by_contra hn
      exact hx (subset_closure ⟨hn, show x 0 ∈ Icc 0 T from hxp.symm ▸ hp⟩)
  have hB (i : Fin 3) : B b p i i = 0 := by
    let L := fun t : ℝ => p + t • e i.succ
    have hl : HasDerivAt L (e i.succ) 0 := by
      simpa only [one_smul] using ((hasDerivAt_id' (0 : ℝ)).smul_const (e i.succ)).const_add p
    have hl0 : L 0 = p := by simp [L]
    have ht : Tendsto L (𝓝 0) (𝓝 p) := hl0 ▸ hl.continuousAt.tendsto
    have he : ((fun x => b x i) ∘ L) =ᶠ[𝓝 0] (fun _ => (0 : ℝ)) := by
      filter_upwards [ht.eventually hzero] with t hh
      simp only [Function.comp_apply, hh (by simp [L, e]), Pi.zero_apply]
    have hd := (((contDiff_apply ℝ (fun _ : Fin 3 => ℝ) i).comp hb).differentiable
      (by simp) (L 0)).hasFDerivAt.comp_hasDerivAt 0 hl
    have hz := hd.unique ((hasDerivAt_const (0 : ℝ) (0 : ℝ)).congr_of_eventuallyEq he)
    rw [hl0] at hz
    exact hz
  exact hθ.ne' (by simp [θ, K, hB])

private theorem win_barrier (hb : ContDiff ℝ ∞ b)
    (hflat : ∀ p : E, p 0 = 0 → b p = 0)
    (hc : IsCompact (closure (Function.support b ∩ {p : E | p 0 ∈ Icc 0 T}))) (hn : winNonneg b T) :
    ∀ p : E, p 0 ∈ Ioo 0 T → θ b p ≤ 0 := by
  intro p hp
  by_contra! hθ
  let C := closure (Function.support b ∩ {x : E | x 0 ∈ Icc 0 T})
  have hslab : C ⊆ {x : E | x 0 ∈ Icc 0 T} :=
    closure_minimal inter_subset_right (isClosed_Icc.preimage (continuous_apply 0))
  let F := fun x : E => (T - x 0) * θ b x
  have hF : Continuous F :=
    (continuous_const.sub (continuous_apply 0)).mul (θ_smooth hb).continuous
  have hpC : p ∈ C := (lvw_inside hb hflat (Ioo_subset_Icc_self hp) hθ).1
  obtain ⟨x, hx, hm⟩ := hc.exists_isMaxOn ⟨p, hpC⟩ hF.continuousOn
  have hpos : 0 < F x := (mul_pos (sub_pos.mpr hp.2) hθ).trans_le (hm hpC)
  have hxT : x 0 ∈ Icc 0 T := hslab hx
  have hxθ : 0 < θ b x := pos_of_mul_pos_right hpos (sub_nonneg.mpr hxT.2)
  have hxt : x 0 ∈ Ioo 0 T := ⟨(lvw_inside hb hflat hxT hxθ).2,
    sub_pos.mp (pos_of_mul_pos_left hpos hxθ.le)⟩
  have hmax : IsLocalMax F x := by
    have hu : ∀ᶠ y : E in 𝓝 x, y 0 ∈ Ioo 0 T :=
      (continuous_apply 0).continuousAt.preimage_mem_nhds (isOpen_Ioo.mem_nhds hxt)
    filter_upwards [hu] with y hy
    by_cases h : 0 < θ b y
    · exact hm (lvw_inside hb hflat (Ioo_subset_Icc_self hy) h).1
    · exact (mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hy.2.le) (not_lt.mp h)).trans hpos.le
  have ht : HasFDerivAt (fun y : E => y 0) (ContinuousLinearMap.proj 0 : E →L[ℝ] ℝ) x :=
    (ContinuousLinearMap.proj 0 : E →L[ℝ] ℝ).hasFDerivAt
  have hz := hmax.hasFDerivAt_eq_zero ((ht.const_sub T).mul
    ((θ_smooth hb).differentiable (by simp) x).hasFDerivAt)
  have he := DFunLike.congr_fun hz (N b x)
  have hdn : Dn b (θ b) x ≤ 0 := by
    have hnn := hn x hxt
    unfold six at hnn
    apply (axis_focusing hb x (by linarith only [hnn])).trans
    exact mul_nonpos_of_nonpos_of_nonneg (by norm_num) (by positivity)
  have hle := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hxT.2) hdn
  simp [N] at he
  unfold Dn N at hle
  linarith only [he, hle, hxθ]

end

section
variable {b : Shift} {T L M d ε C₀ C₁ Q : ℝ} {f H U Z : E → ℝ} {v : E}
  {κ : E → E → ℝ} {A R : ℝ → ℝ} {Y : Source} {χ : ℝ → ℝ}

private theorem win_cut (hb : ContDiff ℝ ∞ b)
    (hc : IsCompact (closure (Function.support b ∩ {p : E | p 0 ∈ Icc 0 T})))
    (hχ : ContDiff ℝ ∞ χ) (hs : tsupport χ ⊆ Ioo 0 T) :
    ContDiff ℝ ∞ (winCut χ b) ∧ HasCompactSupport (winCut χ b) ∧
    (∀ p i, B (winCut χ b) p i i = χ (p 0) * B b p i i) ∧
    (∀ p, θ (winCut χ b) p = χ (p 0) * θ b p) := by
  have hcut : ContDiff ℝ ∞ (winCut χ b) :=
    (hχ.comp (contDiff_apply ℝ (fun _ : Fin 4 => ℝ) 0)).smul hb
  have hdiag (p : E) (i : Fin 3) : B (winCut χ b) p i i = χ (p 0) * B b p i i := by
    let line : ℝ → E := fun t => p + t • e i.succ
    have hl : HasDerivAt line (e i.succ) 0 := by
      simpa only [one_smul] using ((hasDerivAt_id' (0 : ℝ)).smul_const (e i.succ)).const_add p
    have he (v : Shift) (hv : ContDiff ℝ ∞ v) :
        HasDerivAt (fun t => v (line t) i) (B v p i i) 0 := by
      have hd := ((contDiff_pi.mp hv i).differentiable (by simp) (line 0)).hasFDerivAt
      simpa only [line, zero_smul, add_zero, Function.comp_def, B, D] using
        hd.comp_hasDerivAt 0 hl
    apply (he _ hcut).unique
    simpa [winCut, line, e, Pi.single_apply] using (he _ hb).const_mul (χ (p 0))
  refine ⟨hcut, ?_, hdiag, ?_⟩
  · apply hc.of_isClosed_subset isClosed_closure
    apply closure_mono
    intro p hp
    change χ (p 0) • b p ≠ 0 at hp
    have ht : χ (p 0) ≠ 0 := fun h => hp (by rw [h, zero_smul])
    exact ⟨fun h => hp (by rw [h, smul_zero]), Ioo_subset_Icc_self (hs (subset_tsupport χ ht))⟩
  · intro p
    rw [θ, θ, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [K, K, hdiag]
    ring

end

section
variable {b : Shift}

private theorem win_div_zero (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b)
    (hs : ∀ p, θ b p ≤ 0) : θ b = 0 := by
  have diag (i : Fin 3) : Integrable (fun p => B b p i i) ∧ (∫ p, B b p i i) = 0 := by
    let f : E → ℝ := fun p => b p i
    have hf : ContDiff ℝ ∞ f := (contDiff_apply ℝ (fun _ : Fin 3 => ℝ) i).comp hb
    have hcf : HasCompactSupport f := hc.comp_left (g := fun x : P => x i) rfl
    have hdf : Integrable (fun p => fderiv ℝ f p (e i.succ)) :=
      ((hf.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const).continuous.integrable_of_hasCompactSupport
        ((hcf.fderiv ℝ).comp_left (g := fun L : E →L[ℝ] ℝ => L (e i.succ)) rfl)
    refine ⟨hdf, ?_⟩
    have h := integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable
      (μ := volume) (f := fun _ : E => (1 : ℝ)) (g := f) (v := e i.succ)
      (by simp) (by simpa using hdf) (by simpa using hf.continuous.integrable_of_hasCompactSupport hcf)
      (fun _ _ => differentiableAt_const _) (fun p _ => hf.differentiable (by simp) p)
    simpa [B, D, f] using h
  have hθ : θ b = fun p => ∑ i, B b p i i := by
    funext p
    exact Finset.sum_congr rfl fun i _ => by unfold K; ring
  have hi : Integrable (θ b) := by
    rw [hθ]
    exact integrable_finsetSum _ (fun i _ => (diag i).1)
  have hz : (∫ p, θ b p) = 0 := by
    rw [hθ, integral_finsetSum _ (fun i _ => (diag i).1)]
    exact Finset.sum_eq_zero fun i _ => (diag i).2
  funext p
  by_contra hn
  have hpos := integral_pos_of_integrable_nonneg_nonzero (x := p)
    (θ_smooth hb).continuous.neg hi.neg (fun x => neg_nonneg.mpr (hs x)) (neg_ne_zero.mpr hn)
  simp [integral_neg, hz] at hpos

end

section
variable {b : Shift} {T L M d ε C₀ C₁ Q : ℝ} {f H U Z : E → ℝ} {v : E}
  {κ : E → E → ℝ} {A R : ℝ → ℝ} {Y : Source} {χ : ℝ → ℝ}

private theorem win_event (hb : ContDiff ℝ ∞ b)
    (hflat : ∀ p : E, p 0 = 0 → b p = 0)
    (hc : IsCompact (closure (Function.support b ∩ {p : E | p 0 ∈ Icc 0 T})))
    (hactive : ∃ p : E, p 0 ∈ Ioo 0 T ∧ b p ≠ 0) :
    ∃ p : E, p 0 ∈ Ioo 0 T ∧ six (nullRicci b) p < 0 := by
  by_contra h
  have hn : winNonneg b T := fun p hp => le_of_not_gt (fun hlt => h ⟨p, hp, hlt⟩)
  have hθ (p : E) (hp : p 0 ∈ Ioo 0 T) : θ b p = 0 := by
    obtain ⟨χ, hs, _, hχ, hr, hχp⟩ := exists_contDiff_tsupport_subset (n := ⊤)
      (isOpen_Ioo.mem_nhds hp)
    obtain ⟨hd, hcs, _, hmul⟩ := win_cut hb hc hχ hs
    have hle (q : E) : θ (winCut χ b) q ≤ 0 := by
      rw [hmul]
      by_cases hz : χ (q 0) = 0
      · simp [hz]
      exact mul_nonpos_of_nonneg_of_nonpos (hr (mem_range_self (q 0))).1
        (win_barrier hb hflat hc hn q (hs (subset_tsupport χ hz)))
    have heq := congrFun (win_div_zero hd hcs hle) p
    rwa [hmul, hχp, one_mul, Pi.zero_apply] at heq
  have hdiag (p : E) (hp : p 0 ∈ Ioo 0 T) (i : Fin 3) : B b p i i = 0 := by
    have hg : θ b =ᶠ[𝓝 p] Function.const E 0 := by
      filter_upwards [(continuous_apply (0 : Fin 4)).continuousAt.preimage_mem_nhds
        (isOpen_Ioo.mem_nhds hp)] with q hq using hθ q hq
    have hz : Dn b (θ b) p = 0 := by
      rw [Dn, hg.fderiv_eq, fderiv_const]
      rfl
    have hn' := hn p hp
    rw [six, le_div_iff₀ (by norm_num : (0 : ℝ) < 6), zero_mul] at hn'
    have hfocus := axis_focusing hb p hn'
    rw [hz] at hfocus
    have hle : (S b p i i)^2 ≤ ∑ k, ∑ j, (S b p k j)^2 := by
      refine le_trans ?_ (Finset.single_le_sum
        (fun k _ => Finset.sum_nonneg (fun j _ => sq_nonneg (S b p k j))) (Finset.mem_univ i))
      exact Finset.single_le_sum (fun j _ => sq_nonneg (S b p i j)) (Finset.mem_univ i)
    have heq : S b p i i = 0 := by nlinarith only [hle, hfocus]
    simp only [S, ite_true, hθ p hp, K] at heq
    linarith only [heq]
  obtain ⟨p, hp, hne⟩ := hactive
  obtain ⟨χ, hs, _, hχ, _, hχp⟩ := exists_contDiff_tsupport_subset (n := ⊤)
    (isOpen_Ioo.mem_nhds hp)
  obtain ⟨hd, hcs, hmul, _⟩ := win_cut hb hc hχ hs
  apply hne
  funext i
  have hzero (q : E) : B (winCut χ b) q i i = 0 := by
    rw [hmul]
    by_cases hz : χ (q 0) = 0
    · exact mul_eq_zero_of_left hz _
    exact mul_eq_zero_of_right _ (hdiag q (hs (subset_tsupport χ hz)) i)
  have hdi := ((contDiff_apply ℝ (fun _ : Fin 3 => ℝ) i).comp hd).differentiable (by simp)
  have hci := hcs.comp_left (g := fun w : P => w i) rfl
  simpa [winCut, hχp] using z_axis_zero hdi hci i.succ hzero p

end

section
variable {b : Shift} {T L M d ε C₀ C₁ Q : ℝ} {f H U Z : E → ℝ} {v : E}
  {κ : E → E → ℝ} {A R : ℝ → ℝ} {Y : Source} {χ : ℝ → ℝ}

private theorem win_six_cont (hb : ContDiff ℝ ∞ b) : Continuous (six (nullRicci b)) := by
  have hN : Continuous (N b) := by
    apply continuous_pi
    intro i
    cases i using Fin.cases with
    | zero => exact continuous_const
    | succ j => exact (continuous_apply j).comp hb.continuous
  have hd : Continuous (Dn b (θ b)) :=
    ((θ_smooth hb).continuous_fderiv (by simp)).clm_apply hN
  have hS (i j : Fin 3) : Continuous (fun p => S b p i j) := by
    unfold S
    split
    · exact (K_smooth hb i j).continuous.sub ((θ_smooth hb).continuous.div_const 3)
    · exact (K_smooth hb i j).continuous.sub continuous_const
  unfold six
  simp_rw [null_sum hb]
  fun_prop

private theorem win_patch (hb : ContDiff ℝ ∞ b)
    (he : ∃ p : E, p 0 ∈ Ioo 0 T ∧ six (nullRicci b) p < 0) :
    ∃ (v x : E) (r : ℝ), v 0 = 1 ∧ 0 < r ∧ ∀ p ∈ Metric.ball x r,
      p 0 ∈ Ioo 0 T ∧ g b p v v < 0 ∧ six (nullRicci b) p < 0 := by
  obtain ⟨x, ht, hn⟩ := he
  let w := N b x
  have hw : g b x w w < 0 := by simp [g, w, N]
  have hg : Continuous (fun p => g b p w w) := by
    unfold g
    refine continuous_const.add (continuous_finsetSum _ fun i _ => ?_)
    have hc : Continuous (fun p => w i.succ - b p i * w 0) :=
      continuous_const.sub (((continuous_apply i).comp hb.continuous).mul continuous_const)
    exact hc.mul hc
  have h : ∀ᶠ p in 𝓝 x, p 0 ∈ Ioo 0 T ∧ g b p w w < 0 ∧ six (nullRicci b) p < 0 :=
    ((continuous_apply 0).continuousAt.eventually (isOpen_Ioo.mem_nhds ht)).and
      ((hg.continuousAt.eventually (gt_mem_nhds hw)).and
        ((win_six_cont hb).continuousAt.eventually (gt_mem_nhds hn)))
  obtain ⟨r, hr, hp⟩ := Metric.eventually_nhds_iff.mp h
  exact ⟨w, x, r, rfl, hr, fun p hpx => hp hpx⟩

end

section
variable {b : Shift} {T L M d ε C₀ C₁ Q : ℝ} {f H U Z : E → ℝ} {v : E}
  {κ : E → E → ℝ} {A R : ℝ → ℝ} {Y : Source} {χ : ℝ → ℝ}

private theorem win_bump (hb : ContDiff ℝ ∞ b) {x : E} {r : ℝ}
    (hv : v 0 = 1) (hr : 0 < r) (hpatch : ∀ p ∈ Metric.ball x r,
      p 0 ∈ Ioo 0 T ∧ g b p v v < 0 ∧ six (nullRicci b) p < 0) :
    ∃ f : E → ℝ, Window b T f v ∧ meanSq f (six (nullRicci b)) < 0 := by
  obtain ⟨φ, hs, hc, hd, hφ, hx⟩ := exists_contDiff_tsupport_subset (n := ⊤)
    (Metric.ball_mem_nhds x hr)
  let I := ∫ p, φ p ^ 2
  have hI : 0 < I := by
    refine integral_pos_of_integrable_nonneg_nonzero (x := x) (hd.continuous.pow 2)
      ((hd.continuous.pow 2).integrable_of_hasCompactSupport ?_) (fun p => sq_nonneg _) ?_
    · simp_rw [sq]
      exact hc.mul_right (f' := φ)
    · simp [hx]
  let f := fun p => φ p / Real.sqrt I
  have hfd : ContDiff ℝ ∞ f := hd.div_const _
  have hfc : HasCompactSupport f := by
    simp only [f, div_eq_mul_inv]
    exact hc.mul_right (f' := fun _ => (Real.sqrt I)⁻¹)
  have hfs : tsupport f ⊆ Metric.ball x r := by
    simp only [f, div_eq_mul_inv]
    exact tsupport_mul_subset_left.trans hs
  have hfn (p : E) : 0 ≤ f p :=
    div_nonneg (hφ (mem_range_self p)).1 (Real.sqrt_nonneg _)
  have hnorm : (∫ p, f p ^ 2) = 1 := by
    simp only [f, div_pow, Real.sq_sqrt hI.le, integral_div]
    exact div_self hI.ne'
  refine ⟨f, ⟨hfd, hfc, hfn, hnorm, hv, x, r, hr, hfs, hpatch⟩, ?_⟩
  have hneg (p : E) (hp : f p ≠ 0) : f p ^ 2 * six (nullRicci b) p < 0 :=
    mul_neg_of_pos_of_neg (sq_pos_of_ne_zero hp)
      (hpatch p (hfs (subset_tsupport f hp))).2.2
  have hcont := ((hfd.continuous.pow 2).mul (win_six_cont hb)).neg
  rw [meanSq, ← neg_pos, ← integral_neg]
  refine integral_pos_of_integrable_nonneg_nonzero (x := x) hcont
    (hcont.integrable_of_hasCompactSupport ?_) ?_ ?_
  · simp_rw [sq]
    exact ((hfc.mul_right (f' := f)).mul_right (f' := six (nullRicci b))).neg
  · intro p
    by_cases hp : f p = 0
    · simp [hp]
    · exact neg_nonneg.mpr (hneg p hp).le
  · exact (neg_pos.mpr (hneg x (div_ne_zero (by simp [hx]) (Real.sqrt_pos.mpr hI).ne'))).ne'

end

section
variable {b : Shift} {L : ℝ}

private theorem winScale_K (hb : ContDiff ℝ ∞ b) (L : ℝ) (x : E) (i j : Fin 3) :
    K (dilate b L) x i j = L⁻¹ * K b (L⁻¹ • x) i j := by
  have hB (k l : Fin 3) : B (dilate b L) x k l = L⁻¹ * B b (L⁻¹ • x) k l := by
    have h := ((contDiff_pi.mp hb l).differentiable (by simp) (L⁻¹ • x)).hasFDerivAt
    have hD := h.comp x ((hasFDerivAt_id (𝕜 := ℝ) x).const_smul L⁻¹)
    change fderiv ℝ ((fun y => b y l) ∘ (fun z : E => L⁻¹ • z)) x (e k.succ) = _
    rw [hD.fderiv]
    simp [B, D]
  rw [K, hB, hB, K]
  ring

private theorem winScale_theta (hb : ContDiff ℝ ∞ b) (L : ℝ) :
    θ (dilate b L) = L⁻¹ • (θ b ∘ (fun z : E => L⁻¹ • z)) := by
  funext x
  simp only [θ, winScale_K hb, Pi.smul_apply, Function.comp_apply,
    smul_eq_mul, Finset.mul_sum]

private theorem winScale_normal (hb : ContDiff ℝ ∞ b) (hL : 0 < L) (p : E) :
    Dn (dilate b L) (θ (dilate b L)) (L • p) = L⁻¹ ^ 2 * Dn b (θ b) p := by
  have hd := ((θ_smooth hb).differentiable (by simp) (L⁻¹ • L • p)).hasFDerivAt
  have hc := (hd.comp (L • p) ((hasFDerivAt_id (𝕜 := ℝ) (L • p)).const_smul L⁻¹)).const_smul L⁻¹
  rw [Dn, winScale_theta hb, hc.fderiv]
  simp [N, dilate, Dn, inv_smul_smul₀ hL.ne', sq, mul_assoc]

private theorem win_scaling (hb : ContDiff ℝ ∞ b) (hL : 0 < L) (p : E) :
    scaledG b L p = six (nullRicci b) p / L ^ 2 := by
  have hs : ContDiff ℝ ∞ (dilate b L) := hb.comp (contDiff_id.const_smul L⁻¹)
  have hS (i j : Fin 3) : S (dilate b L) (L • p) i j = L⁻¹ * S b p i j := by
    rw [S, winScale_K hb, winScale_theta hb, S]
    simp only [Pi.smul_apply, Function.comp_apply, inv_smul_smul₀ hL.ne', smul_eq_mul]
    split <;> ring
  rw [scaledG, six, null_sum hs, winScale_normal hb hL, six, null_sum hb]
  simp only [hS, mul_pow, ← Finset.mul_sum]
  ring

private theorem win_scaled_mean (hb : ContDiff ℝ ∞ b) (hL : 0 < L) (f : E → ℝ) :
    meanSq f (scaledG b L) = meanSq f (six (nullRicci b)) / L ^ 2 := by
  simp only [meanSq, win_scaling hb hL, ← mul_div_assoc, integral_div]

end

section
variable {b : Shift} {T L M d ε C₀ C₁ Q : ℝ} {f H U Z : E → ℝ} {v : E}
  {κ : E → E → ℝ} {A R : ℝ → ℝ} {Y : Source} {χ : ℝ → ℝ}

private theorem win_corr (hf : Window b T f v) (hκ : Continuous (Function.uncurry κ))
    (hs : ∀ x y, κ x y = κ y x) :
    Continuous (correlation f v κ) ∧ Integrable (correlation f v κ) ∧
      Function.Even (correlation f v κ) ∧
      (correlation f v κ 0).re = meanSq f (fun p => κ p p) := by
  obtain ⟨hfd, hfc, _, _, hv, _⟩ := hf
  let F (s : ℝ) (p : E) := f p * f (p + s • v) * κ p (p + s • v)
  have hF : Continuous (Function.uncurry F) := by
    have htr : Continuous (fun z : ℝ × E => z.2 + z.1 • v) := by fun_prop
    exact ((hfd.continuous.comp continuous_snd).mul (hfd.continuous.comp htr)).mul
      (hκ.comp (continuous_snd.prodMk htr))
  have hC : Continuous (correlation f v κ) := by
    have heq : correlation f v κ = fun s => Complex.ofReal (∫ p in tsupport f, F s p) := by
      funext s
      rw [setIntegral_eq_integral_of_forall_compl_eq_zero]
      · rfl
      · intro p hp
        have hz : f p = 0 := Classical.byContradiction fun h => hp (subset_tsupport f h)
        simp [F, hz]
    rw [heq]
    exact Complex.continuous_ofReal.comp (continuous_parametric_integral_of_continuous (μ := volume) hF hfc.isCompact)
  refine ⟨hC, hC.integrable_of_hasCompactSupport ?_, ?_, ?_⟩
  · have hlag : Continuous (fun z : E × E => z.2 0 - z.1 0) := by fun_prop
    apply HasCompactSupport.intro ((hfc.isCompact.prod hfc.isCompact).image hlag)
    intro s h
    have hz : F s = 0 := by
      funext p
      by_cases hp : f p = 0
      · simp [F, hp]
      by_cases hq : f (p + s • v) = 0
      · simp [F, hq]
      exact (h ⟨(p, p + s • v), ⟨subset_tsupport f hp, subset_tsupport f hq⟩,
        by simp [hv]⟩).elim
    change Complex.ofReal (∫ p, F s p) = 0
    simp [hz]
  · intro s
    have heq : (fun p => F (-s) (p + s • v)) = F s := by
      funext p
      simp only [F, neg_smul, add_neg_cancel_right, hs (p + s • v) p, mul_comm (f p)]
    have h := integral_add_right_eq_self (μ := volume) (F (-s)) (s • v)
    rw [heq] at h
    exact congrArg Complex.ofReal h.symm
  · simp [correlation, meanSq, pow_two]

end

section
variable {b : Shift} {T L M d ε C₀ C₁ Q : ℝ} {f H U Z : E → ℝ} {v : E}
  {κ : E → E → ℝ} {A R : ℝ → ℝ} {Y : Source} {χ : ℝ → ℝ}

private theorem win_fourier {C : ℝ → ℂ} (hc : Continuous C) (hi : Integrable C)
    (he : Function.Even C) (hF : Integrable (𝓕 C)) :
    Integrable (fun ν : ℝ => (𝓕 C (-ν)).re) ∧
    (C 0).re = 2 * ∫ ν in Ioi (0 : ℝ), (𝓕 C (-ν)).re := by
  have hneg (ν : ℝ) : 𝓕 C (-ν) = 𝓕 C ν := by
    rw [← Real.fourierInv_eq_fourier_neg, Real.fourierInv_eq_fourier_comp_neg,
      show (fun x => C (-x)) = C from funext he]
  simp only [hneg]
  let F := fun x : ℝ => (𝓕 C x).re
  have hInt : Integrable F := hF.re
  refine ⟨hInt, ?_⟩
  have hinv : C 0 = ∫ x, 𝓕 C x := by
    have h := congrFun (hc.fourierInv_fourier_eq hi hF) 0
    rw [Real.fourierInv_eq] at h
    simpa using h.symm
  have hr : (C 0).re = ∫ x, F x := by
    rw [hinv]
    exact (Complex.reCLM.integral_comp_comm hF).symm
  have heq : (∫ x in Iio (0 : ℝ), F x) = ∫ x in Ioi (0 : ℝ), F x := by
    rw [← integral_indicator measurableSet_Iio, ← integral_indicator measurableSet_Ioi]
    rw [← integral_neg_eq_self ((Iio (0 : ℝ)).indicator F)]
    apply integral_congr_ae
    filter_upwards with x
    simp [Set.indicator, F, hneg]
  rw [hr, ← integral_add_compl (measurableSet_Ioi (a := (0 : ℝ))) hInt,
    compl_Ioi, integral_Iic_eq_integral_Iio, heq, two_mul]

end

section
variable {b : Shift} {T L M d ε C₀ C₁ Q : ℝ} {f H U Z : E → ℝ} {v : E}
  {κ : E → E → ℝ} {A R : ℝ → ℝ} {Y : Source} {χ : ℝ → ℝ}

private theorem win_comparison (hf : Window b T f v) (hc : Comparison f v κ A R) :
    Function.Even (correlation f v κ) ∧ IntegrableOn A (Ioi 0) ∧
      meanSq f (fun p => κ p p) = penalty A - penalty R ∧
      -penalty R ≤ meanSq f (fun p => κ p p) := by
  obtain ⟨hcont, hint, heven, hdiag⟩ := win_corr hf hc.regular hc.symm
  obtain ⟨hF, hinv⟩ := win_fourier hcont hint heven hc.fourier
  have hd : (fun ν : ℝ => (𝓕 (correlation f v κ) (-ν)).re) =ᵐ[volume.restrict (Ioi 0)]
      fun ν => A ν - R ν := by
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with ν hν using
      (hc.difference ν (le_of_lt hν)).symm
  have hA : IntegrableOn A (Ioi 0) := by
    simpa only [IntegrableOn, Pi.add_def, sub_add_cancel] using
      ((hF.restrict (s := Ioi 0)).congr hd).add hc.reference
  have he : meanSq f (fun p => κ p p) = penalty A - penalty R := by
    rw [← hdiag, hinv, integral_congr_ae hd, integral_sub hA hc.reference, mul_sub]
    rfl
  refine ⟨heven, hA, he, ?_⟩
  have hpos : 0 ≤ penalty A := mul_nonneg (by norm_num)
    (setIntegral_nonneg measurableSet_Ioi (fun ν hν => (hc.positive ν (le_of_lt hν)).1))
  rw [he, sub_eq_add_neg]
  exact le_add_of_nonneg_left hpos

end

section
variable {b : Shift} {T L M d ε C₀ C₁ Q : ℝ} {f H U Z : E → ℝ} {v : E}
  {κ : E → E → ℝ} {A R : ℝ → ℝ} {Y : Source} {χ : ℝ → ℝ}

private theorem win_integrate (hb : ContDiff ℝ ∞ b) (hf : Window b T f v)
    (hL : 0 < L) (hκ : Continuous (Function.uncurry κ))
    (hw : WindowLaw b f L M ε C₀ C₁ κ H U Z Y) :
    meanSq f (six (sample b L Y)) = M * meanSq f (scaledG b L) +
      (meanSq f H - meanSq f U - meanSq f (fun p => κ p p)) / L ^ 4 + meanSq f Z := by
  have weighted (G : E → ℝ) (hG : Continuous G) : Integrable (fun p => f p ^ 2 * G p) := by
    apply ((hf.1.continuous.pow 2).mul hG).integrable_of_hasCompactSupport
    simp only [sq]
    exact hf.2.1.mul_right.mul_right
  have hg : Continuous (scaledG b L) := by
    simp_rw [show scaledG b L = _ from funext (win_scaling hb hL)]
    exact (win_six_cont hb).div_const _
  have hk : Continuous (fun p => κ p p) := hκ.comp (continuous_id.prodMk continuous_id)
  have h₁ := (weighted _ hg).const_mul M
  have h₂ : Integrable (fun p => f p ^ 2 * H p - f p ^ 2 * U p) := hw.localInt.sub hw.refInt
  have h₃ : Integrable (fun p => (f p ^ 2 * H p - f p ^ 2 * U p - f p ^ 2 * κ p p) / L ^ 4) :=
    (h₂.sub (weighted _ hk)).div_const (L ^ 4)
  have heq : (fun p => f p ^ 2 * six (sample b L Y) p) =
      fun p => M * (f p ^ 2 * scaledG b L p) +
        (f p ^ 2 * H p - f p ^ 2 * U p - f p ^ 2 * κ p p) / L ^ 4 + f p ^ 2 * Z p := by
    funext p
    by_cases h : f p = 0
    · simp [h]
    rw [hw.equation p h]
    ring
  unfold meanSq
  rw [heq, integral_add (h₁.fun_add h₃) hw.errorInt, integral_add h₁ h₃, integral_const_mul,
    integral_div, integral_sub h₂ (weighted _ hk), integral_sub hw.localInt hw.refInt]

end

section
variable {b : Shift} {T L M d ε C₀ C₁ Q : ℝ} {f H U Z : E → ℝ} {v : E}
  {κ : E → E → ℝ} {A R : ℝ → ℝ} {Y : Source} {χ : ℝ → ℝ}

private theorem win_margin (hb : ContDiff ℝ ∞ b) (hf : Window b T f v)
    (hL : 1 ≤ L) (hg : meanSq f (scaledG b L) = -d / L ^ 2)
    (hc : Comparison f v κ A R) (hQ : penalty R ≤ Q)
    (hw : WindowLaw b f L M ε C₀ C₁ κ H U Z Y) :
    meanSq f (six (sample b L Y)) ≤
      -M * (d - ε) / L ^ 2 + (C₀ + Q + C₁ * Real.log L) / L ^ 4 := by
  have hpos : 0 < L := zero_lt_one.trans_le hL
  have hdiag := (win_comparison hf hc).2.2.2
  have hlocal : meanSq f H - meanSq f U - meanSq f (fun p => κ p p) ≤
      C₀ + Q + C₁ * Real.log L := by
    linarith only [hw.matched, le_abs_self (meanSq f H), neg_le_abs (meanSq f U), hQ, hdiag]
  rw [win_integrate hb hf hpos hc.regular hw, hg]
  calc
    _ ≤ M * (-d / L ^ 2) + (C₀ + Q + C₁ * Real.log L) / L ^ 4 + ε*M/L^2 :=
      add_le_add (add_le_add le_rfl (div_le_div_of_nonneg_right hlocal (by positivity)))
        ((le_abs_self _).trans hw.error)
    _ = _ := by ring

private theorem win_threshold (hM : 0 < M) (hd : ε < d) (h₀ : 0 ≤ C₀)
    (h₁ : 0 ≤ C₁) (hQ : 0 ≤ Q) (hsize : windowScale M d ε C₀ C₁ Q ≤ L) :
    -M * (d - ε) / L ^ 2 + (C₀ + Q + C₁ * Real.log L) / L ^ 4 ≤
      -M * (d - ε) / (2 * L ^ 2) := by
  have hdif := sub_pos.mpr hd
  have hm : 0 < M * (d - ε) := mul_pos hM hdif
  obtain ⟨hL,hs⟩ := max_le_iff.mp hsize
  obtain ⟨hroot,hlin⟩ := max_le_iff.mp hs
  have hp : 0 < L := zero_lt_one.trans_le hL
  have hsquare := pow_le_pow_left₀ (Real.sqrt_nonneg _) hroot 2
  rw [Real.sq_sqrt (div_nonneg (mul_nonneg (by norm_num) (add_nonneg h₀ hQ)) hm.le)] at hsquare
  have hconst := (div_le_iff₀ hm).mp hsquare
  have hlog := mul_le_mul_of_nonneg_left ((Real.log_le_sub_one_of_pos hp).trans
    (sub_le_self L zero_le_one)) h₁
  have hbound := mul_le_mul_of_nonneg_right ((div_le_iff₀ hm).mp hlin) hp.le
  field_simp
  linarith only [hconst, hlog, hbound]

end

section
variable {b : Shift} {T L M d ε C₀ C₁ Q : ℝ} {f H U Z : E → ℝ} {v : E}
  {κ : E → E → ℝ} {A R : ℝ → ℝ} {Y : Source} {χ : ℝ → ℝ}

private theorem win_detect (hf : Window b T f v) (hL : 0 < L)
    (hm : meanSq f (six (sample b L Y)) < 0) : WindowViolation b T L f Y := by
  obtain ⟨_,_,_,_,_,x,r,_,hs,hpatch⟩ := hf
  by_contra hn
  apply hm.not_ge
  apply integral_nonneg
  intro p
  by_cases hp : f p = 0
  · simp [hp]
  have ht := (hpatch p (hs (subset_tsupport f hp))).1
  have htime : (L • p) 0 ∈ Ioo 0 (L*T) :=
    ⟨mul_pos hL ht.1, mul_lt_mul_of_pos_left ht.2 hL⟩
  have hy (i : Fin 3) (a : ℝ) (ha : a = 1 ∨ a = -1) : 0 ≤ sample b L Y p i a := by
    apply le_of_not_gt
    intro hneg
    obtain ⟨hk,hN,hg⟩ := axis_future_null (dilate b L) (L • p) i a ha
    exact hn ⟨p,hp,htime,i,a,ha,hk,hN,hg,hneg⟩
  exact mul_nonneg (sq_nonneg _) (div_nonneg (Finset.sum_nonneg fun i _ =>
    add_nonneg (hy i 1 (Or.inl rfl)) (hy i (-1) (Or.inr rfl))) (by norm_num))

private theorem win_readout {m readout Δ : ℝ}
    (hm : m ≤ -M * (d - ε) / (2 * L ^ 2)) (hread : |readout - m| ≤ Δ)
    (hnoise : Δ ≤ M * (d - ε) / (4 * L ^ 2)) :
    readout ≤ -M * (d - ε) / (4 * L ^ 2) := by
  calc
    readout ≤ m + Δ := by linarith only [(abs_le.mp hread).2]
    _ ≤ -M * (d - ε) / (2 * L ^ 2) + M * (d - ε) / (4 * L ^ 2) := add_le_add hm hnoise
    _ = _ := by ring

end

theorem finite_window_obstruction {b : Shift} {T : ℝ} (hb : ContDiff ℝ ∞ b)
    (hflat : ∀ p : E, p 0 = 0 → b p = 0)
    (hc : IsCompact (closure (Function.support b ∩ {p : E | p 0 ∈ Icc 0 T})))
    (hactive : ∃ p : E, p 0 ∈ Ioo 0 T ∧ b p ≠ 0) :
    ∃ (f : E → ℝ) (v : E) (d : ℝ), Window b T f v ∧ 0 < d ∧
      (∀ L : ℝ, 0 < L → meanSq f (scaledG b L) = -d / L ^ 2) ∧
      (∀ (K : E → E → ℝ) (A R : ℝ → ℝ), Comparison f v K A R →
        Function.Even (correlation f v K) ∧ IntegrableOn A (Ioi 0) ∧
        meanSq f (fun p => K p p) = penalty A - penalty R ∧
        -penalty R ≤ meanSq f (fun p => K p p)) ∧
      ∀ M ε C₀ C₁ Q : ℝ, 0 < M → 0 ≤ ε → ε < d → 0 ≤ C₀ → 0 ≤ C₁ → 0 ≤ Q →
        1 ≤ windowScale M d ε C₀ C₁ Q ∧
        ∀ L : ℝ, 1 ≤ L → ∀ (K : E → E → ℝ) (A R : ℝ → ℝ) (H U Z : E → ℝ) (Y : Source),
          Comparison f v K A R → penalty R ≤ Q → WindowLaw b f L M ε C₀ C₁ K H U Z Y →
          let m := meanSq f (six (sample b L Y))
          m ≤ -M * (d - ε) / L ^ 2 + (C₀ + Q + C₁ * Real.log L) / L ^ 4 ∧
          (windowScale M d ε C₀ C₁ Q ≤ L →
            m ≤ -M * (d - ε) / (2 * L ^ 2) ∧ WindowViolation b T L f Y ∧
            ∀ readout Δ : ℝ, |readout - m| ≤ Δ → Δ ≤ M * (d - ε) / (4 * L ^ 2) →
              readout ≤ -M * (d - ε) / (4 * L ^ 2)) := by
  obtain ⟨v, x, r, hv, hr, hpatch⟩ := win_patch hb (win_event hb hflat hc hactive)
  obtain ⟨f, hf, hneg⟩ := win_bump hb hv hr hpatch
  let d := -meanSq f (six (nullRicci b))
  have hg : ∀ L : ℝ, 0 < L → meanSq f (scaledG b L) = -d / L ^ 2 := by
    intro L hL
    rw [win_scaled_mean hb hL, show -d = meanSq f (six (nullRicci b)) from neg_neg _]
  refine ⟨f, v, d, hf, neg_pos.mpr hneg, hg, fun _ _ _ => win_comparison hf, ?_⟩
  intro M ε C₀ C₁ Q hM _ hε h₀ h₁ hQ
  refine ⟨le_max_left _ _, ?_⟩
  intro L hL K A R H U Z Y hcomp hpen hw
  have hpos := zero_lt_one.trans_le hL
  have hm := win_margin hb hf hL (hg L hpos) hcomp hpen hw
  refine ⟨hm, fun hsize => ?_⟩
  have hbound := hm.trans (win_threshold hM hε h₀ h₁ hQ hsize)
  have hstrict := hbound.trans_lt (div_neg_of_neg_of_pos
    (mul_neg_of_neg_of_pos (neg_neg_of_pos hM) (sub_pos.mpr hε)) (by positivity))
  exact ⟨hbound, win_detect hf hpos hstrict, fun _ _ => win_readout hbound⟩

end Warp
end
