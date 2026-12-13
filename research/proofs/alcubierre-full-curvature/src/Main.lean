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

def scalar (b : Shift) (p : E) : ℝ :=
  ∑ k : Idx, sgn k * ricci b p k k

def traceTerm (b : Shift) (p : E) : ℝ :=
  ricci b p none none + scalar b p / 3

def electric (b : Shift) (p : E) (i j : Fin 3) : ℝ :=
  riemann b p (some i) none none (some j) + ricci b p (some i) (some j) / 2 -
    (if i = j then traceTerm b p / 2 else 0)

def coframe (b : Shift) (p v : E) : Idx → ℝ
  | none => v 0
  | some i => v i.succ - b p i * v 0

def ricciAt (b : Shift) (p v w : E) : ℝ :=
  ∑ x : Idx, ∑ y : Idx, coframe b p v x * coframe b p w y * ricci b p x y

def axis (b : Shift) (p : E) (i : Fin 3) (r : ℝ) : E := N b p + r • e i.succ

def nullRicci (b : Shift) (p : E) (i : Fin 3) (r : ℝ) : ℝ :=
  ricciAt b p (axis b p i r) (axis b p i r)


-- The whole six-direction trace is negative at one event, and a specific
-- future null direction at that event has negative Ricci contraction.
def AxisViolation (b : Shift) : Prop :=
  ∃ p, (∑ i, (nullRicci b p i 1 + nullRicci b p i (-1))) < 0 ∧
    ∃ (i : Fin 3) (r : ℝ), (r = 1 ∨ r = -1) ∧
      let v := axis b p i r
      v 0 = 1 ∧ g b p v (N b p) = -1 ∧ g b p v v = 0 ∧ ricciAt b p v v < 0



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

lemma frame_metric (b : Shift) (p : E) (x y : Idx) :
    g b p (frame b p x) (frame b p y) = if x = y then sgn x else 0 := by
  cases x <;> cases y <;> simp [g, frame, N, e, Pi.single_apply, sgn, eq_comm]

lemma frame_components (b : Shift) (p v : E) :
    ∑ x : Idx, coframe b p v x • frame b p x = v := by
  funext i
  cases i using Fin.cases <;>
    simp [Fintype.sum_option, Finset.sum_apply, coframe, frame, N, e, Pi.single_apply, mul_comm]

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

lemma frame_coordinates (b : Shift) (p : E) (x y : Idx) :
    coframe b p (frame b p x) y = if x = y then 1 else 0 := by
  cases x <;> cases y <;> simp [coframe, frame, N, e, Pi.single_apply, eq_comm]

lemma conn_torsion_free (b : Shift) (p : E) (x y z : Idx) :
    conn b p x y z - conn b p y x z = coframe b p (bracket b p x y) z := by
  cases x <;> cases y <;> cases z <;>
    simp [conn_eval, coframe, bracket, df, frame, N, K, A, B, D] <;> ring

lemma conn_metric (b : Shift) (p : E) (x y z : Idx) :
    df b p x (fun q => g b q (frame b q y) (frame b q z)) =
      sgn z * conn b p x y z + sgn y * conn b p x z y := by
  simp only [frame_metric, df, fderiv_const_apply, zero_apply]
  cases x <;> cases y <;> cases z <;> simp [conn_eval, sgn, K, A]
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

lemma electric_eq {b : Shift} (_hb : ContDiff ℝ ∞ b) (p : E) (i j : Fin 3) :
    2 * electric b p i j = -Dn b (fun q => K b q i j) p -
      (∑ k, (A b p i k * K b p k j + A b p j k * K b p i k)) + θ b p * K b p i j -
      2 * (∑ k, K b p i k * K b p k j) - (if i = j then traceTerm b p else 0) := by
  rw [electric, tidal, spatial_ricci]
  split <;> ring

lemma flat_control (p : E) (x y z w : Idx) : riemann 0 p x y z w = 0 := by
  have hc (q : E) (a d k : Idx) : conn 0 q a d k = 0 := by
    cases a <;> cases d <;> cases k <;> simp [conn_eval, K, A, B, D]
  simp [riemann, hc, df]

lemma flat_projections (p : E) (i j : Fin 3) (r : ℝ) :
    electric 0 p i j = 0 ∧ nullRicci 0 p i r = 0 := by
  simp [electric, traceTerm, scalar, nullRicci, ricciAt, ricci, flat_control]

lemma compact_example : ∃ b : Shift, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ b ≠ 0 := by
  let f : ContDiffBump (0 : E) := ⟨1, 2, by norm_num, by norm_num⟩
  let v : P := fun _ => 1
  refine ⟨(f : E → ℝ) • (fun _ => v), f.contDiff.smul contDiff_const,
    f.hasCompactSupport.smul_right, ?_⟩
  intro h
  have h0 := congrFun (congrFun h 0) (0 : Fin 3)
  have hf : f 0 = 1 := f.one_of_mem_closedBall (Metric.mem_closedBall_self f.rIn_pos.le)
  simp [hf, v] at h0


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

private theorem z_partial {f : E → ℝ} (hf : ContDiff ℝ ∞ f) (i : Fin 4) :
    ContDiff ℝ ∞ (D i f) :=
  (hf.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const

private theorem z_cross {f g : E → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (hc : HasCompactSupport f) (i j : Fin 4) :
    (∫ p, D i f p * D j g p) = ∫ p, D j f p * D i g p := by
  have hm (p : E) : D i (D j g) p = D j (D i g) p := by
    have h := (hg.fderiv_right (m := ∞) (by simp)).differentiable (by simp) p
    have he (k l : Fin 4) : D k (D l g) p = fderiv ℝ (fderiv ℝ g) p (e k) (e l) := by
      unfold D
      rw [fderiv_clm_apply h (differentiableAt_const (e l))]
      simp
    rw [he, he]
    exact (hg.contDiffAt.isSymmSndFDerivAt (by simp)).eq _ _
  have hi (k l : Fin 4) : (∫ p, f p * D k (D l g) p) = -(∫ p, D k f p * D l g p) := by
    have hl := z_partial hg l
    apply integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable (f := f) (g := D l g) (v := e k)
    · exact ((z_partial hf k).continuous.mul hl.continuous).integrable_of_hasCompactSupport
        (hc.fderiv_apply ℝ (e k)).mul_right
    · exact (hf.continuous.mul (z_partial hl k).continuous).integrable_of_hasCompactSupport hc.mul_right
    · exact (hf.continuous.mul hl.continuous).integrable_of_hasCompactSupport hc.mul_right
    · exact fun p _ => hf.differentiable (by simp) p
    · exact fun p _ => hl.differentiable (by simp) p
  apply neg_injective
  rw [← hi, ← hi, funext hm]

-- Each pair of spatial components satisfies the planar Cauchy-Riemann equations.
theorem shift_zero {b : Shift} (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b)
    (hs : ∀ p i j, S b p i j = 0) : b = 0 := by
  funext p i
  obtain ⟨j, hji⟩ := exists_ne i
  let f := fun q => b q i
  let g := fun q => b q j
  have hf : ContDiff ℝ ∞ f := contDiff_pi.mp hb i
  have hg : ContDiff ℝ ∞ g := contDiff_pi.mp hb j
  have hfc : HasCompactSupport f := hc.comp_left (g := fun v : P => v i) rfl
  have diag (q : E) (k : Fin 3) : B b q k k = θ b q / 3 := by
    have h := hs q k k
    rw [S, ite_eq_left rfl, K] at h
    linarith only [h]
  have h₁ (q : E) : D i.succ f q = D j.succ g q := (diag q i).trans (diag q j).symm
  have h₂ (q : E) : D j.succ f q = -D i.succ g q := by
    have h := hs q j i
    rw [S, ite_eq_right hji, K] at h
    change B b q j i = -B b q i j
    linarith only [h]
  apply z_axis_zero (hf.differentiable (by simp)) hfc i.succ _ p
  intro q
  by_contra hn
  have hpos : 0 < ∫ x, D i.succ f x * D j.succ g x := by
    have hd := (z_partial hf i.succ).continuous.mul (z_partial hg j.succ).continuous
    apply integral_pos_of_integrable_nonneg_nonzero hd
      (hd.integrable_of_hasCompactSupport (hfc.fderiv_apply ℝ (e i.succ)).mul_right) _
      (show D i.succ f q * D j.succ g q ≠ 0 by rw [← h₁]; exact mul_ne_zero hn hn)
    intro x
    change 0 ≤ D i.succ f x * D j.succ g x
    rw [h₁]
    exact mul_self_nonneg _
  rw [z_cross hf hg hfc] at hpos
  apply hpos.not_ge
  apply integral_nonpos
  intro x
  change D j.succ f x * D i.succ g x ≤ 0
  rw [h₂, neg_mul]
  exact neg_nonpos.mpr (mul_self_nonneg _)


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

lemma θ_decay {b : Shift} (hc : HasCompactSupport b) :
    Tendsto (θ b) (cocompact E) (𝓝 0) := by
  apply tendsto_const_nhds.congr'
  filter_upwards [hc.isCompact.compl_mem_cocompact] with p hp
  have hd (i : Fin 3) : fderiv ℝ (fun q => b q i) p = 0 := by
    have hl : (fun q => b q i) =ᶠ[𝓝 p] (fun _ => (0 : ℝ)) :=
      (notMem_tsupport_iff_eventuallyEq.mp hp).fun_comp (fun v : P => v i)
    rw [hl.fderiv_eq, fderiv_const_apply]
  simp [θ, K, B, D, hd]

-- Tilt by a strictly growing or falling exponential, according to the sign at p.
lemma expansion_zero {b : Shift} (hb : ContDiff ℝ ∞ b)
    (hc : Tendsto (θ b) (cocompact E) (𝓝 0))
    (h : ∀ p, Dn b (θ b) p ≤ 0) : θ b = 0 := by
  funext p
  change θ b p = 0
  by_contra hn
  let a := θ b p
  let ε := a^2 / 2
  have he : 0 < ε := half_pos (sq_pos_of_ne_zero hn)
  let F : E → ℝ := fun q => a * θ b q - ε * Real.exp (a * (q 0 - p 0))
  have hp : 0 < F p := by
    simp only [F, sub_self, mul_zero, Real.exp_zero, mul_one]
    change 0 < a * a - ε
    unfold ε at *
    linarith [sq a]
  have hF : Continuous F := by
    have hθ := (θ_smooth hb).continuous
    unfold F
    fun_prop
  have hout : ∀ᶠ q in cocompact E, F q ≤ F p := by
    have hl : Tendsto (fun q => a * θ b q) (cocompact E) (𝓝 0) := by
      simpa using hc.const_mul a
    filter_upwards [hl.eventually (gt_mem_nhds hp)] with q hq
    exact (sub_le_self _ (mul_nonneg he.le (Real.exp_pos _).le)).trans (le_of_lt hq)
  obtain ⟨q, _, hq⟩ := hF.continuousOn.exists_isMaxOn' isClosed_univ (mem_univ p)
    (hout.filter_mono inf_le_left)
  have ht := ((hasFDerivAt_apply (𝕜 := ℝ) 0 q).sub_const (p 0)).const_mul a
  have hθ := ((θ_smooth hb).differentiable (by simp) q).hasFDerivAt
  have hzero := (hq.isLocalMax univ_mem).hasFDerivAt_eq_zero
    ((hθ.const_mul a).fun_sub (ht.exp.const_mul ε))
  have hdir := DFunLike.congr_fun hzero (N b q)
  simp only [sub_apply, smul_apply, smul_eq_mul, ContinuousLinearMap.proj_apply,
    zero_apply] at hdir
  have htime : N b q 0 = 1 := rfl
  rw [htime, mul_one] at hdir
  have hd : Dn b (θ b) q = ε * Real.exp (a * (q 0 - p 0)) := by
    apply mul_left_cancel₀ (show a ≠ 0 from hn)
    unfold Dn
    linarith
  exact (not_lt_of_ge (h q)) (hd.symm ▸ mul_pos he (Real.exp_pos _))

lemma axis_focusing {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E)
    (h : 0 ≤ ∑ i, (nullRicci b p i 1 + nullRicci b p i (-1))) :
    Dn b (θ b) p ≤ -(3 / 2) * (∑ i, ∑ j, (S b p i j)^2) := by
  rw [null_sum hb] at h
  linarith

theorem axis_rigidity {b : Shift} (hb : ContDiff ℝ ∞ b)
    (hdec : Tendsto (θ b) (cocompact E) (𝓝 0))
    (hsum : ∀ p, 0 ≤ ∑ i, (nullRicci b p i 1 + nullRicci b p i (-1))) :
    (∀ p i j, S b p i j = 0) ∧ ∀ p i j, K b p i j = 0 := by
  have hf (p : E) := axis_focusing hb p (hsum p)
  have hnn (p : E) (i : Fin 3) : 0 ≤ ∑ j, (S b p i j)^2 :=
    Finset.sum_nonneg (fun _ _ => sq_nonneg _)
  have hn (p : E) : 0 ≤ ∑ i, ∑ j, (S b p i j)^2 :=
    Finset.sum_nonneg (fun i _ => hnn p i)
  have ht := expansion_zero hb hdec (fun p => by linarith [hf p, hn p])
  have hs (p : E) (i j : Fin 3) : S b p i j = 0 := by
    have h := hf p
    simp only [Dn, ht, fderiv_zero, Pi.zero_apply, zero_apply] at h
    have h0 : (∑ i, ∑ j, (S b p i j)^2) = 0 := by linarith [hn p]
    have hr := (Finset.sum_eq_zero_iff_of_nonneg (fun k _ => hnn p k)).mp h0 i (Finset.mem_univ i)
    exact sq_eq_zero_iff.mp ((Finset.sum_eq_zero_iff_of_nonneg
      (fun k _ => sq_nonneg (S b p i k))).mp hr j (Finset.mem_univ j))
  exact ⟨hs, fun p i j => by simpa [S, ht] using hs p i j⟩

theorem axis_violation_decay {b : Shift} (hb : ContDiff ℝ ∞ b)
    (hdec : Tendsto (θ b) (cocompact E) (𝓝 0)) (hne : ∃ p i j, K b p i j ≠ 0) :
    ∃ p, (∑ i, (nullRicci b p i 1 + nullRicci b p i (-1))) < 0 ∧
      ∃ i, nullRicci b p i 1 < 0 ∨ nullRicci b p i (-1) < 0 := by
  obtain ⟨p, hp⟩ : ∃ p, (∑ i, (nullRicci b p i 1 + nullRicci b p i (-1))) < 0 := by
    by_contra! h
    obtain ⟨q, i, j, hq⟩ := hne
    exact hq ((axis_rigidity hb hdec h).2 q i j)
  refine ⟨p, hp, ?_⟩
  by_contra! h
  exact hp.not_ge (Finset.sum_nonneg fun i _ => add_nonneg (h i).1 (h i).2)

theorem axis_violation {b : Shift} (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b)
    (hne : b ≠ 0) : ∃ p, (∑ i, (nullRicci b p i 1 + nullRicci b p i (-1))) < 0 ∧
      ∃ i, nullRicci b p i 1 < 0 ∨ nullRicci b p i (-1) < 0 := by
  apply axis_violation_decay hb (θ_decay hc)
  by_contra! h
  apply hne
  apply shift_zero hb hc
  intro p i j
  simp [S, θ, h]


lemma S_trace (b : Shift) (p : E) : (∑ i, S b p i i) = 0 := by
  simp [S, Finset.sum_sub_distrib, θ]
  ring

def shearEnergy (b : Shift) (p : E) : ℝ := ∑ i, ∑ j, (S b p i j)^2

lemma shearEntry_sq_le (b : Shift) (p : E) (i j : Fin 3) :
    (S b p i j)^2 ≤ shearEnergy b p := by
  calc
    _ ≤ ∑ k, (S b p i k)^2 := Finset.single_le_sum (fun _ _ => sq_nonneg _) (Finset.mem_univ j)
    _ ≤ _ := Finset.single_le_sum (fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _)
      (Finset.mem_univ i)

lemma shearEnergy_off {b : Shift} {p : E} (hp : p ∉ tsupport b) : shearEnergy b p = 0 := by
  have h (j : Fin 3) : p ∉ tsupport (fun q => b q j) := by
    apply notMem_tsupport_iff_eventuallyEq.mpr
    filter_upwards [notMem_tsupport_iff_eventuallyEq.mp hp] with q hq
    simp [hq]
  simp [shearEnergy, S, θ, K, B, D, fun j => fderiv_of_notMem_tsupport ℝ (h j)]

private lemma weighted_max {b : Shift} (hc : HasCompactSupport b)
    {f c : E → ℝ} (hf : Differentiable ℝ f) (hc' : Continuous c)
    (hoff : ∀ p ∉ tsupport b, f p = 0)
    (hd : ∀ p, Dn b f p ≤ c p * f p) (p : E) : f p ≤ 0 := by
  by_contra! hp
  have hmem : p ∈ tsupport b := by
    by_contra h
    exact hp.ne' (hoff p h)
  have hk : IsCompact (tsupport b) := hc
  obtain ⟨z, _, hz⟩ := hk.exists_isMaxOn ⟨p, hmem⟩ hc'.continuousOn
  let a := -(c z + 1)
  let w : E → ℝ := fun q => Real.exp (a * q 0)
  have hw (q : E) : HasFDerivAt w (w q • (a • ContinuousLinearMap.proj (R := ℝ)
      (φ := fun _ : Fin 4 => ℝ) 0)) q :=
    ((hasFDerivAt_apply (𝕜 := ℝ) 0 q).const_mul a).exp
  let g : E → ℝ := fun q => w q * f q
  have hg : Continuous g := (continuous_iff_continuousAt.mpr fun q =>
    (hw q).continuousAt).mul hf.continuous
  obtain ⟨y, hy, hmax⟩ := hk.exists_isMaxOn ⟨p, hmem⟩ hg.continuousOn
  have hpos : 0 < g y := lt_of_lt_of_le (mul_pos (Real.exp_pos _) hp) (hmax hmem)
  have hfy : 0 < f y := pos_of_mul_pos_right hpos (Real.exp_pos _).le
  have hm : IsLocalMax g y := by
    filter_upwards with q
    by_cases hq : q ∈ tsupport b
    · exact hmax hq
    · change w q * f q ≤ g y
      rw [hoff q hq, mul_zero]
      exact hpos.le
  have he := congrArg (fun L : E →L[ℝ] ℝ => L (N b y))
    (((hw y).mul (hf y).hasFDerivAt).fderiv.symm.trans hm.fderiv_eq_zero)
  change w y * Dn b f y + f y * (w y * (a * (N b y 0))) = 0 at he
  rw [show N b y 0 = 1 from rfl, mul_one] at he
  have hd' : Dn b f y + a * f y = 0 := by
    apply (mul_eq_zero.mp (show w y * (Dn b f y + a * f y) = 0 by linarith only [he])).resolve_left
    exact (Real.exp_pos _).ne'
  dsimp [a] at hd'
  linarith only [hd', hd y, mul_le_mul_of_nonneg_right (hz hy) hfy.le, hfy]

private lemma rot_shear (b : Shift) (p : E) (i j : Fin 3) :
    (∑ k, (A b p i k * S b p k j + A b p j k * S b p i k)) =
    ∑ k, (A b p i k * K b p k j + A b p j k * K b p i k) := by
  simp only [S, mul_sub, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    mul_ite, mul_zero, Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  rw [A_skew b p i j]
  ring

private lemma sq_shear (b : Shift) (p : E) (i j : Fin 3) :
    (∑ k, S b p i k * S b p k j) = (∑ k, K b p i k * K b p k j) -
      2 * (θ b p / 3) * K b p i j + (if i = j then (θ b p / 3)^2 else 0) := by
  simp only [S, mul_sub, sub_mul, Finset.sum_sub_distrib, mul_ite, ite_mul,
    zero_mul, mul_zero, Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  split <;> ring

private lemma third_diff {b : Shift} (hb : ContDiff ℝ ∞ b) :
    Differentiable ℝ (fun q => θ b q / 3) := by
  simp only [θ, div_eq_mul_inv]
  exact (Differentiable.fun_sum fun k _ =>
    (K_smooth hb k k).differentiable (by simp)).mul_const _

private lemma S_diff {b : Shift} (hb : ContDiff ℝ ∞ b) (i j : Fin 3) :
    Differentiable ℝ (fun q => S b q i j) := by
  have h (k l : Fin 3) := (K_smooth hb k l).differentiable (by simp)
  unfold S θ
  by_cases hij : i = j
  · simp only [ite_eq_left hij]
    exact (h i j).sub (third_diff hb)
  · simp only [ite_eq_right hij, sub_zero]
    exact h i j

private lemma shear_evolution {b : Shift} (hb : ContDiff ℝ ∞ b)
    (he : ∀ p i j, electric b p i j = 0) (p : E) (i j : Fin 3) :
    Dn b (fun q => S b q i j) p =
    -(∑ k, (A b p i k * S b p k j + A b p j k * S b p i k)) -
    θ b p / 3 * S b p i j - 2 * (∑ k, S b p i k * S b p k j) +
    (if i = j then (θ b p / 3)^2 - traceTerm b p - Dn b (fun q => θ b q / 3) p else 0) := by
  have h := electric_eq hb p i j
  rw [he] at h
  rw [rot_shear, sq_shear]
  unfold S
  by_cases hij : i = j
  · have hk := (K_smooth hb i j).differentiable (by simp) p
    have ht := third_diff hb p
    simp only [ite_eq_left hij, Dn, fderiv_fun_sub hk ht, sub_apply] at h ⊢
    linarith only [h]
  · simp only [ite_eq_right hij, sub_zero] at h ⊢
    linarith only [h]

private lemma skew_contract (b : Shift) (p : E) (v : P) :
    (∑ i, v i * (∑ k, A b p i k * v k)) = 0 := by
  simp only [Finset.mul_sum]
  suffices h : (∑ i, ∑ k, v i * (A b p i k * v k)) =
      -(∑ i, ∑ k, v i * (A b p i k * v k)) by linarith
  conv_lhs => rw [Finset.sum_comm]
  simp only [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun i _ => ?_
  rw [A_skew b p i k]
  ring

private lemma rotation_contract (b : Shift) (p : E) :
    (∑ i, ∑ j, S b p i j * ∑ k,
      (A b p i k * S b p k j + A b p j k * S b p i k)) = 0 := by
  simp only [Finset.sum_add_distrib, mul_add]
  rw [Finset.sum_comm]
  exact add_eq_zero_iff_eq_neg.mpr (by
    rw [Finset.sum_eq_zero (fun j _ => skew_contract b p (fun i => S b p i j)),
      Finset.sum_eq_zero (fun i _ => skew_contract b p (S b p i)), neg_zero])

lemma shearEnergy_diff {b : Shift} (hb : ContDiff ℝ ∞ b) :
    Differentiable ℝ (shearEnergy b) :=
  Differentiable.fun_sum fun i _ => Differentiable.fun_sum fun j _ => (S_diff hb i j).pow 2

private lemma dn_shearEnergy {b : Shift} (hb : ContDiff ℝ ∞ b) (p : E) :
    Dn b (shearEnergy b) p =
    2 * ∑ i, ∑ j, S b p i j * Dn b (fun q => S b q i j) p := by
  have h (i : Fin 3) : Differentiable ℝ (fun q => ∑ j, S b q i j ^ 2) :=
    Differentiable.fun_sum fun j _ => (S_diff hb i j).pow 2
  unfold Dn shearEnergy
  rw [fderiv_fun_sum (fun i _ => h i p), sum_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [fderiv_fun_sum (A := fun j q => S b q i j ^ 2) (fun j _ => (S_diff hb i j p).pow 2),
    sum_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [fderiv_fun_pow _ (S_diff hb i j p)]
  simp [mul_assoc]

lemma shear_energy_eq {b : Shift} (hb : ContDiff ℝ ∞ b)
    (he : ∀ p i j, electric b p i j = 0) (p : E) :
    Dn b (shearEnergy b) p = -2 * (θ b p / 3) * shearEnergy b p -
      4 * ∑ i, ∑ j, S b p i j * ∑ k, S b p i k * S b p k j := by
  let d := (θ b p / 3)^2 - traceTerm b p - Dn b (fun q => θ b q / 3) p
  have h (i j : Fin 3) :
      S b p i j * Dn b (fun q => S b q i j) p =
      -(S b p i j * ∑ k, (A b p i k * S b p k j + A b p j k * S b p i k)) -
      θ b p / 3 * (S b p i j)^2 - 2 * (S b p i j * ∑ k, S b p i k * S b p k j) +
      (if i = j then S b p i j * d else 0) := by
    rw [shear_evolution hb he]
    dsimp [d]
    split <;> ring
  rw [dn_shearEnergy hb]
  have hr := rotation_contract b p
  simp only [Finset.sum_add_distrib] at hr
  simp only [h, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_neg_distrib,
    Finset.sum_ite_eq, Finset.mem_univ, ite_true, ← Finset.mul_sum, ← Finset.sum_mul,
    S_trace, hr, shearEnergy]
  ring

private lemma cubic_bound (b : Shift) (p : E) :
    -(∑ i, ∑ j, S b p i j * ∑ k, S b p i k * S b p k j) ≤
    (∑ i, ∑ j, ∑ _ : Fin 3, |S b p i j|) * shearEnergy b p := by
  simp only [Finset.mul_sum, Finset.sum_mul, ← Finset.sum_neg_distrib]
  refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => Finset.sum_le_sum fun k _ => ?_
  refine (neg_le_abs _).trans ?_
  rw [abs_mul, abs_mul]
  apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
  nlinarith only [sq_abs (S b p i k), sq_abs (S b p k j),
    sq_nonneg (|S b p i k| - |S b p k j|), shearEntry_sq_le b p i k, shearEntry_sq_le b p k j]

theorem shear_zero_of_electric {b : Shift} (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b)
    (he : ∀ p i j, electric b p i j = 0) : ∀ p i j, S b p i j = 0 := by
  let c : E → ℝ := fun p => -2 * (θ b p / 3) + 4 * (∑ i, ∑ j, ∑ _ : Fin 3, |S b p i j|)
  have hc' : Continuous c := by
    have ht := (third_diff hb).continuous
    have hs (i j : Fin 3) := (S_diff hb i j).continuous
    exact (continuous_const.mul ht).add (continuous_const.mul
      (continuous_finsetSum _ fun i _ => continuous_finsetSum _ fun j _ =>
        continuous_finsetSum _ fun _ _ => (hs i j).abs))
  have hd (p : E) : Dn b (shearEnergy b) p ≤ c p * shearEnergy b p := by
    rw [shear_energy_eq hb he p]
    dsimp only [c]
    linarith only [cubic_bound b p]
  intro p i j
  have h := weighted_max hc (shearEnergy_diff hb) hc' (fun _ h => shearEnergy_off h) hd p
  exact sq_eq_zero_iff.mp (le_antisymm ((shearEntry_sq_le b p i j).trans h) (sq_nonneg _))


private lemma violation_witness {b : Shift}
    (h : ∃ p, (∑ i, (nullRicci b p i 1 + nullRicci b p i (-1))) < 0 ∧
      ∃ i, nullRicci b p i 1 < 0 ∨ nullRicci b p i (-1) < 0) : AxisViolation b := by
  obtain ⟨p, hp, i, hi⟩ := h
  obtain ⟨r, hr, hn⟩ : ∃ r : ℝ, (r = 1 ∨ r = -1) ∧ nullRicci b p i r < 0 :=
    hi.elim (fun h => ⟨1, Or.inl rfl, h⟩) (fun h => ⟨-1, Or.inr rfl, h⟩)
  obtain ⟨ht, hf, hz⟩ := axis_future_null b p i r hr
  exact ⟨p, hp, i, r, hr, ht, hf, hz, hn⟩

theorem full_obstruction :
  ∀ b : Shift, ContDiff ℝ ∞ b →
    (Tendsto (θ b) (cocompact E) (𝓝 0) → (∃ p i j, K b p i j ≠ 0) → AxisViolation b) ∧
    (HasCompactSupport b → b ≠ 0 → (∃ p i j, electric b p i j ≠ 0) ∧ AxisViolation b) := by
  intro b hb
  constructor
  · exact fun hdec hk => violation_witness (axis_violation_decay hb hdec hk)
  · intro hc hne
    refine ⟨?_, violation_witness (axis_violation hb hc hne)⟩
    by_contra! h
    exact hne (shift_zero hb hc (shear_zero_of_electric hb hc h))

#print axioms full_obstruction
end Warp
end
