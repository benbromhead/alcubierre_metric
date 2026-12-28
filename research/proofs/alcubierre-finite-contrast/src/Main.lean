import Mathlib
open Filter Set MeasureTheory Topology
noncomputable section
namespace Slice
abbrev E := EuclideanSpace ℝ (Fin 3)

namespace Flow
open scoped ContDiff

def leg (i : Fin 3) : E := EuclideanSpace.single i 1

def normalDir (b : ℝ × E → ℝ) (z : ℝ × E) : ℝ × E := (1, b z • leg 0)

def tanhWall (σ R : ℝ) (V X : ℝ → ℝ) (z : ℝ × E) :=
  let r := ‖z.2 - EuclideanSpace.single 0 (X z.1)‖
  V z.1 * ((Real.tanh (σ * (r + R)) - Real.tanh (σ * (r - R))) / (2 * Real.tanh (σ * R)))

namespace Einstein

abbrev Point := ℝ × E
abbrev Index := Option (Fin 3)

-- none labels the future normal; some i labels the spatial leg i.
def eps : Index → ℝ
  | none => -1
  | some _ => 1

def metric (u b : Point → ℝ) (z v w : Point) : ℝ :=
  (-(v.1 * w.1) + inner ℝ (v.2 - (b z * v.1) • leg 0)
    (w.2 - (b z * w.1) • leg 0)) / u z ^ 2

def tetrad (u b : Point → ℝ) (a : Index) (z : Point) : Point :=
  u z • (match a with
    | none => normalDir b z
    | some i => (0, leg i))

def D (u b : Point → ℝ) (a : Index) (f : Point → ℝ) (z : Point) : ℝ :=
  fderiv ℝ f z (tetrad u b a z)

-- C_acd = g([e_a,e_c],e_d), Γ_acd = g(∇_{e_a} e_c,e_d) by Koszul.
def bracket (u b : Point → ℝ) (a c d : Index) (z : Point) : ℝ :=
  metric u b z (VectorField.lieBracket ℝ (tetrad u b a) (tetrad u b c) z) (tetrad u b d z)

def conn (u b : Point → ℝ) (a c d : Index) (z : Point) : ℝ :=
  (bracket u b a c d z - bracket u b c d a z + bracket u b d a c z) / 2

-- g(R(e_a,e_c)e_d,e_f), R(X,Y) = [∇_X,∇_Y] - ∇_[X,Y].
def riemann (u b : Point → ℝ) (a c d f : Index) (z : Point) : ℝ :=
  D u b a (conn u b c d f) z - D u b c (conn u b a d f) z +
  ∑ k, eps k * (conn u b c d k z * conn u b a k f z -
    conn u b a d k z * conn u b c k f z - bracket u b a c k z * conn u b k d f z)

def ricci (u b : Point → ℝ) (c d : Index) (z : Point) : ℝ :=
  ∑ a, eps a * riemann u b a c d a z

end Einstein

open Einstein

def transverse (b : Point → ℝ) (z : Point) : Point := normalDir b z + (0, leg 2)

def Ray (b : Point → ℝ) (γ : ℝ → Point) (l r : ℝ) : Prop :=
  ∀ t ∈ Icc l r, (γ t).1 = t ∧ HasDerivAt γ (transverse b (γ t)) t

def pulse (H t : ℝ) := Real.smoothTransition t - Real.smoothTransition (t-H)

-- Proper time of the fixed physical station at (0,S,0).
def stationTime (b : Point → ℝ) (S a d : ℝ) :=
  ∫ t in a..d, Real.sqrt (1 - b (t, S • leg 1)^2)

-- Only the contraction in the single null direction e_none + e_(some 2)
-- of the orthonormal tetrad for metric u b is required, on the outbound slab.
def TransverseNCC (u b : Point → ℝ) (H : ℝ) : Prop :=
  ∀ t ∈ Icc (0 : ℝ) (H+1), ∀ x : E,
    0 ≤ ricci u b none none (t,x) + ricci u b none (some 2) (t,x) +
      ricci u b (some 2) none (t,x) + ricci u b (some 2) (some 2) (t,x)

-- The ray passes the half-height contour at t=c. Choose the outbound pulse
-- endpoint toward which the initial directional derivative of u is nonnegative.
def contrastEnd (u b : Point → ℝ) (H : ℝ) (p : Point) : ℝ :=
  if 0 ≤ fderiv ℝ u p (transverse b p) then H+1 else 0


private def sD (i : Fin 3) (f : Point → ℝ) (z : Point) : ℝ :=
  fderiv ℝ f z (0, leg i)

private def grazingPoint (t x y z : ℝ) : Point :=
  (t, x • leg 0 + y • leg 1 + z • leg 2)

private def contrastTrack (x : ℝ → ℝ) (c y : ℝ) (t : ℝ) : Point :=
  grazingPoint t (x t) y (t-c)

private def Guarded (k Q : ℝ → ℝ) (T : ℝ) : Prop :=
  ∀ s ∈ Icc (0 : ℝ) T, 0 ≤ k s ∧ Q s ∈ Icc (1/2) 1 ∧
    ∃ q : ℝ, HasDerivAt Q q s ∧ k s * Q s ≤ q

private def Optical (w k j p : ℝ → ℝ) (T : ℝ) : Prop :=
  ∀ s ∈ Icc (0 : ℝ) T, 0 < w s ∧ HasDerivAt w (p s + k s * w s / 2) s ∧
    ∃ g : ℝ, HasDerivAt p g s ∧ j s ^ 2 * w s / 4 ≤ g + k s * p s / 2

open Real in
private theorem alcRatio (a b : ℝ) (hb : 0 < b) :
    (tanh (a + b) - tanh (a - b)) / (2 * tanh b) =
      cosh b ^ 2 / (sinh a ^ 2 + cosh b ^ 2) := by
  have hc := cosh_pos b
  have hs := sinh_pos_iff.mpr hb
  have hp := cosh_pos (a + b)
  have hm := cosh_pos (a - b)
  have hprod : cosh (a + b) * cosh (a - b) = sinh a ^ 2 + cosh b ^ 2 := by
    rw [cosh_add, cosh_sub, ← sq_sub_sq, mul_pow, mul_pow, cosh_sq a, cosh_sq b]
    ring
  rw [tanh_eq_sinh_div_cosh, tanh_eq_sinh_div_cosh, tanh_eq_sinh_div_cosh,
    div_sub_div _ _ hp.ne' hm.ne', ← sinh_sub,
    show a + b - (a - b) = 2*b by ring, sinh_two_mul, ← hprod]
  field_simp


open Real in
private theorem grazingShape {b : Point → ℝ} {V X : ℝ → ℝ} {σ R : ℝ}
    (hσ : 0 < σ) (hR : 0 < R) (hshift : b = tanhWall σ R V X) (p : Point) :
    b p = V p.1 * (cosh (σ*R)^2 /
      (sinh (σ * ‖p.2 - EuclideanSpace.single 0 (X p.1)‖)^2 + cosh (σ*R)^2)) := by
  rw [hshift,tanhWall]
  rw [mul_add,mul_sub,alcRatio _ _ (mul_pos hσ hR)]

open Real in
private theorem grazingMag {b : Point → ℝ} {V X : ℝ → ℝ} {σ R : ℝ}
    (hσ : 0 < σ) (hR : 0 < R) (hshift : b = tanhWall σ R V X) (p : Point) :
    |b p| ≤ |V p.1| ∧ (0 ≤ V p.1 → 0 ≤ b p ∧ b p ≤ V p.1) := by
  rw [grazingShape hσ hR hshift p]
  have hc := cosh_pos (σ*R)
  have he : ∀ a : ℝ, 0 ≤ cosh (σ*R)^2 / (sinh a ^ 2 + cosh (σ*R)^2) ∧
      cosh (σ*R)^2 / (sinh a ^ 2 + cosh (σ*R)^2) ≤ 1 := by
    intro a
    exact ⟨by positivity, (div_le_one (by positivity)).mpr (le_add_of_nonneg_left (sq_nonneg _))⟩
  constructor
  · rw [abs_mul,abs_of_nonneg (he _).1]
    exact mul_le_of_le_one_right (abs_nonneg _) (he _).2
  · intro hv
    exact ⟨mul_nonneg hv (he _).1, mul_le_of_le_one_right hv (he _).2⟩

private theorem grazingNorm (t x y z X : ℝ) :
    ‖(grazingPoint t x y z).2 - EuclideanSpace.single 0 X‖ ^ 2 =
      (x-X)^2 + y^2 + z^2 := by
  simp [grazingPoint,leg,EuclideanSpace.real_norm_sq_eq,Fin.sum_univ_three]

private def ct_nD (b f : Point → ℝ) (z : Point) : ℝ :=
  fderiv ℝ f z (normalDir b z)

private def ct_extr (u b : Point → ℝ) (i j : Fin 3) (z : Point) : ℝ :=
  (if i = j then ct_nD b u z else 0) - u z *
    ((if j = 0 then sD i b z else 0) + (if i = 0 then sD j b z else 0)) / 2

section
variable {u b : Point → ℝ}

private theorem ct_metric_n (hp : ∀ z, 0 < u z) (z v : Point) :
    metric u b z v (tetrad u b none z) = -v.1 / u z := by
  have hu := hp z
  simp [metric, tetrad, normalDir, smul_smul, mul_comm (u z) (b z)]
  field_simp

private theorem ct_metric_s (hp : ∀ z, 0 < u z) (z v : Point) (i : Fin 3) :
    metric u b z v (tetrad u b (some i) z) =
      (v.2 i - b z * v.1 * (if i = 0 then 1 else 0)) / u z := by
  have hu := hp z
  simp [metric, tetrad, leg, real_inner_smul_right, EuclideanSpace.inner_single_right,
    PiLp.single_apply]
  field_simp

private theorem ct_tetrad_deriv (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (a : Index) (z v : Point) :
    fderiv ℝ (tetrad u b a) z v = match a with
    | none => u z • ((0, fderiv ℝ b z v • leg 0) : Point) + fderiv ℝ u z v • normalDir b z
    | some i => fderiv ℝ u z v • ((0, leg i) : Point) := by
  cases a with
  | some i =>
    change fderiv ℝ (fun y => u y • ((0, leg i) : Point)) z v = _
    rw [fderiv_fun_smul (hu.differentiable (by decide) z) (differentiableAt_const _)]
    simp
  | none =>
    have hb' := hb.differentiable (by decide) z
    have hsp : DifferentiableAt ℝ (fun y => b y • leg 0) z := hb'.smul (differentiableAt_const _)
    have ht : DifferentiableAt ℝ (fun _ : Point => (1 : ℝ)) z := differentiableAt_const _
    change fderiv ℝ (fun y => u y • (1, b y • leg 0)) z v = _
    rw [fderiv_fun_smul (hu.differentiable (by decide) z) (ht.prodMk hsp),
      ht.fderiv_prodMk hsp, fderiv_fun_smul hb' (differentiableAt_const _)]
    simp [normalDir]

private theorem ct_bracket_skew (u b : Point → ℝ) (a c d : Index) (z : Point) :
    bracket u b a c d z = -bracket u b c a d z := by
  unfold bracket
  rw [VectorField.lieBracket_swap]
  simp only [metric, Prod.fst_neg, Prod.snd_neg, neg_mul, mul_neg, neg_smul, ← neg_sub',
    inner_neg_left]
  ring

private theorem ct_conn_skew (u b : Point → ℝ) (a c d : Index) (z : Point) :
    conn u b a c d z = -conn u b a d c z := by
  unfold conn
  linarith only [ct_bracket_skew u b a c d z, ct_bracket_skew u b a d c z, ct_bracket_skew u b c d a z]

private theorem ct_bracket_nn (u b : Point → ℝ) (a : Index) (z : Point) :
    bracket u b none none a z = 0 := by
  linarith only [ct_bracket_skew u b none none a z]

private theorem ct_conn_ann (u b : Point → ℝ) (a : Index) (z : Point) :
    conn u b a none none z = 0 := by
  linarith only [ct_conn_skew u b a none none z]

variable (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ z, 0 < u z)
include hu hb hp

private theorem ct_bracket_nsn (i : Fin 3) (z : Point) :
    bracket u b none (some i) none z = sD i u z := by
  rw [bracket, ct_metric_n hp, VectorField.lieBracket, ct_tetrad_deriv hu hb,
    ct_tetrad_deriv hu hb]
  simp only [tetrad, map_smul, smul_eq_mul]
  have hz := hp z
  simp [sD, normalDir, leg, eq_comm]
  field_simp

private theorem ct_bracket_nss (i j : Fin 3) (z : Point) :
    bracket u b none (some i) (some j) z =
      (if i = j then ct_nD b u z else 0) - (if j = 0 then u z * sD i b z else 0) := by
  rw [bracket, ct_metric_s hp, VectorField.lieBracket, ct_tetrad_deriv hu hb,
    ct_tetrad_deriv hu hb]
  simp only [tetrad, map_smul, smul_eq_mul]
  have hz := hp z
  have hl (l m : Fin 3) : leg l m = if l = m then 1 else 0 := by
    simp [leg, PiLp.single_apply, eq_comm]
  simp only [sD, ct_nD, normalDir, hl, Prod.fst_sub, Prod.snd_sub, Prod.smul_snd, Prod.smul_fst,
    Prod.fst_add, Prod.snd_add, smul_eq_mul, PiLp.sub_apply, PiLp.add_apply, PiLp.smul_apply,
    mul_zero, zero_add, mul_one, zero_sub, mul_ite, eq_comm (a := 0) (b := j)]
  split_ifs <;> field_simp <;> ring

private theorem ct_bracket_ssn (i j : Fin 3) (z : Point) :
    bracket u b (some i) (some j) none z = 0 := by
  rw [bracket, ct_metric_n hp, VectorField.lieBracket, ct_tetrad_deriv hu hb,
    ct_tetrad_deriv hu hb]
  simp only [tetrad, map_smul, smul_eq_mul]
  simp

private theorem ct_bracket_sss (i j k : Fin 3) (z : Point) :
    bracket u b (some i) (some j) (some k) z =
      (if j = k then sD i u z else 0) - (if i = k then sD j u z else 0) := by
  rw [bracket, ct_metric_s hp, VectorField.lieBracket, ct_tetrad_deriv hu hb,
    ct_tetrad_deriv hu hb]
  simp only [tetrad, map_smul, smul_eq_mul]
  have hz := hp z
  simp [sD, leg, PiLp.single_apply, eq_comm]
  split_ifs <;> field_simp <;> ring

private theorem ct_conn_nns (i : Fin 3) (z : Point) :
    conn u b none none (some i) z = -sD i u z := by
  rw [conn, ct_bracket_nn, ct_bracket_nsn hu hb hp, ct_bracket_skew u b (some i) none,
    ct_bracket_nsn hu hb hp]
  ring

private theorem ct_conn_nsn (i : Fin 3) (z : Point) :
    conn u b none (some i) none z = sD i u z := by
  rw [ct_conn_skew, ct_conn_nns hu hb hp, neg_neg]

private theorem ct_conn_nss (i j : Fin 3) (z : Point) :
    conn u b none (some i) (some j) z = u z *
      ((if i = 0 then sD j b z else 0) - (if j = 0 then sD i b z else 0)) / 2 := by
  rw [conn, ct_bracket_nss hu hb hp, ct_bracket_ssn hu hb hp, ct_bracket_skew u b (some j) none,
    ct_bracket_nss hu hb hp]
  simp only [eq_comm]
  split_ifs <;> ring

private theorem ct_conn_sns (i j : Fin 3) (z : Point) :
    conn u b (some i) none (some j) z = -ct_extr u b i j z := by
  rw [conn, ct_bracket_skew u b (some i) none, ct_bracket_nss hu hb hp,
    ct_bracket_nss hu hb hp, ct_bracket_ssn hu hb hp, ct_extr]
  simp only [eq_comm]
  split_ifs <;> ring

private theorem ct_conn_ssn (i j : Fin 3) (z : Point) :
    conn u b (some i) (some j) none z = ct_extr u b i j z := by
  rw [ct_conn_skew, ct_conn_sns hu hb hp, neg_neg]

private theorem ct_conn_sss (i j k : Fin 3) (z : Point) :
    conn u b (some i) (some j) (some k) z =
      (if i = j then sD k u z else 0) - (if i = k then sD j u z else 0) := by
  rw [conn, ct_bracket_sss hu hb hp, ct_bracket_sss hu hb hp, ct_bracket_sss hu hb hp]
  simp only [eq_comm]
  ring


-- Contract both middle curvature slots with the normal plus leg 2.
-- The two other legs give the whole trace by curvature skew-symmetry.
private def ct_screen (u b : Point → ℝ) (i : Fin 3) (z : Point) : ℝ :=
  riemann u b (some i) none none (some i) z +
  riemann u b (some i) none (some 2) (some i) z +
  riemann u b (some i) (some 2) none (some i) z +
  riemann u b (some i) (some 2) (some 2) (some i) z

omit hu hb hp in
private theorem ct_screen_trace (u b : Point → ℝ) (z : Point) :
    ricci u b none none z + ricci u b none (some 2) z +
    ricci u b (some 2) none z + ricci u b (some 2) (some 2) z =
    ct_screen u b 0 z + ct_screen u b 1 z := by
  have left (a c d : Index) : riemann u b a a c d z = 0 := by
    have h (k : Index) : bracket u b a a k z = 0 := by linarith [ct_bracket_skew u b a a k z]
    simp [riemann, h]
  have right (a c d : Index) : riemann u b a c d d z = 0 := by
    have h (k : Index) : conn u b k d d = 0 := by
      funext w
      change conn u b k d d w = 0
      linarith [ct_conn_skew u b k d d w]
    rw [riemann, h c, h a]
    have hD (i : Index) : D u b i 0 z = 0 := by simp [D]
    rw [hD, hD, sub_zero, zero_add]
    apply Finset.sum_eq_zero
    intro k _
    rw [h k, ct_conn_skew u b c d k, ct_conn_skew u b a d k]
    simp [mul_comm]
  have swap (a c : Index) :
      riemann u b a c c a z = riemann u b c a a c z := by
    have skew (d e f : Index) : D u b d (conn u b e f d) z = -D u b d (conn u b e d f) z := by
      have h : conn u b e f d = -conn u b e d f := funext (ct_conn_skew u b e f d)
      rw [D, h, fderiv_neg, neg_apply, D]
    unfold riemann
    congr 1
    · rw [skew a c c, skew c a a]
      ring
    · apply Finset.sum_congr rfl
      intro k _
      rw [ct_bracket_skew u b a c k, ct_conn_skew u b k c a, ct_conn_skew u b a k a,
        ct_conn_skew u b c k a, ct_conn_skew u b c k c, ct_conn_skew u b a k c]
      ring

  simp only [ricci, Fintype.sum_option, Fin.sum_univ_three, eps, left, right, ct_screen]
  rw [swap none (some 2)]
  ring

private def ct_screenProd (u b : Point → ℝ) (i : Fin 3) (c d : Index) (z : Point) :=
  ∑ k, eps k * (conn u b c d k z * conn u b (some i) k (some i) z -
    conn u b (some i) d k z * conn u b c k (some i) z -
    bracket u b (some i) c k z * conn u b k d (some i) z)

set_option maxHeartbeats 1300000 in
private theorem ct_screen_prod (i : Fin 3) (hi : i ≠ 2) (z : Point) :
    ct_screenProd u b i none none z + ct_screenProd u b i none (some 2) z +
    ct_screenProd u b i (some 2) none z + ct_screenProd u b i (some 2) (some 2) z =
    (if i = 0 then u z * sD 0 b z * (ct_nD b u z + sD 2 u z) - u z ^ 2 * sD 0 b z ^ 2 +
      u z ^ 2 * sD 1 b z ^ 2 / 4 else -(3 * u z ^ 2 * sD 1 b z ^ 2 / 4)) := by
  have flip (k : Index) := ct_bracket_skew u b (some i) none k z
  simp only [ct_screenProd, Fintype.sum_option, Fin.sum_univ_three, eps, flip,
    ct_conn_ann, ct_conn_nns hu hb hp, ct_conn_nsn hu hb hp, ct_conn_nss hu hb hp,
    ct_conn_sns hu hb hp, ct_conn_ssn hu hb hp, ct_conn_sss hu hb hp,
    ct_bracket_nsn hu hb hp, ct_bracket_nss hu hb hp, ct_bracket_ssn hu hb hp, ct_bracket_sss hu hb hp, ct_extr]
  fin_cases i
  · norm_num
    ring
  · norm_num
    ring
  · exact (hi rfl).elim

-- The derivative terms pair off before any connection derivatives are expanded.
private theorem ct_screen_eq (i : Fin 3) (hi : i ≠ 2) (z : Point) :
    ct_screen u b i z = u z * (fderiv ℝ (ct_extr u b i i) z (transverse b z) +
      fderiv ℝ (sD 2 u) z (transverse b z)) +
    (if i = 0 then u z * sD 0 b z * (ct_nD b u z + sD 2 u z) - u z ^ 2 * sD 0 b z ^ 2 +
      u z ^ 2 * sD 1 b z ^ 2 / 4 else -(3 * u z ^ 2 * sD 1 b z ^ 2 / 4)) := by
  have hnn : conn u b none none (some i) = -conn u b (some 2) (some 2) (some i) := by
    funext w
    simp [ct_conn_nns hu hb hp, ct_conn_sss hu hb hp, hi.symm]
  have hnz : conn u b none (some 2) (some i) = -conn u b (some 2) none (some i) := by
    funext w
    simp [ct_conn_nss hu hb hp, ct_conn_sns hu hb hp, ct_extr, hi.symm, neg_div]
  have hin : conn u b (some i) none (some i) = -ct_extr u b i i := funext (ct_conn_sns hu hb hp i i)
  have hiz : conn u b (some i) (some 2) (some i) = -sD 2 u := by
    funext w
    simp [ct_conn_sss hu hb hp, hi]
  rw [← ct_screen_prod hu hb hp i hi]
  have unfoldR (c d : Index) : riemann u b (some i) c d (some i) z =
      D u b (some i) (conn u b c d (some i)) z - D u b c (conn u b (some i) d (some i)) z +
      ct_screenProd u b i c d z := rfl
  simp only [ct_screen, unfoldR, hnn, hnz, hin, hiz, D, tetrad, fderiv_neg, neg_apply,
    map_smul, smul_eq_mul, transverse, map_add]
  ring

end

private theorem ct_sD_diff {f : Point → ℝ} (hf : ContDiff ℝ 2 f) (i : Fin 3) :
    Differentiable ℝ (sD i f) := by
  have hd : ContDiff ℝ 1 (fderiv ℝ f) := hf.fderiv_right (by norm_num)
  exact (hd.differentiable one_ne_zero).clm_apply (differentiable_const (0, leg i))

private theorem ct_extr_diff {u b : Point → ℝ} (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b)
    (i : Fin 3) : Differentiable ℝ (ct_extr u b i i) := by
  have hd : ContDiff ℝ 1 (fderiv ℝ u) := hu.fderiv_right (by norm_num)
  have hn : Differentiable ℝ (normalDir b) := (differentiable_const (1 : ℝ)).prodMk
    ((hb.differentiable (by decide)).smul (differentiable_const (leg 0)))
  have hnu : Differentiable ℝ (ct_nD b u) := (hd.differentiable one_ne_zero).clm_apply hn
  have hs := ct_sD_diff hb 0
  have hu' := hu.differentiable (by decide)
  unfold ct_extr
  by_cases hi : i = 0 <;> simp [hi] <;> fun_prop

private theorem contrast_transport {u b : Point → ℝ} {H : ℝ}
    (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hn : TransverseNCC u b H)
    {γ : ℝ → Point} (hγ : Ray b γ 0 (H+1)) {c ε T : ℝ}
    (he : ε = 1 ∨ ε = -1) (hi : ∀ s ∈ Icc (0 : ℝ) T, c+ε*s ∈ Icc (0 : ℝ) (H+1))
    (hk : sD 0 b (γ c) = 0)
    (hs : 0 ≤ ε * fderiv ℝ u (γ c) (transverse b (γ c))) :
    let Z := fun s => γ (c+ε*s)
    ∃ p : ℝ → ℝ, 0 ≤ p 0 ∧ Optical (u ∘ Z) (fun s => ε * sD 0 b (Z s))
      (sD 1 b ∘ Z) p T := by
  intro Z
  let P : Point → ℝ := fun z => (ct_extr u b 0 0 z + ct_extr u b 1 1 z + 2 * sD 2 u z) / 2
  have hP (z : Point) : P z + sD 0 b z * u z / 2 = fderiv ℝ u z (transverse b z) := by
    have hv : fderiv ℝ u z (transverse b z) = ct_nD b u z + sD 2 u z := map_add _ _ _
    rw [hv]
    norm_num [P, ct_extr]
    ring
  refine ⟨fun s => ε * P (Z s), ?_, ?_⟩
  · have h := hP (γ c)
    simp only [hk, zero_mul, zero_div, add_zero] at h
    simpa only [Z, mul_zero, add_zero, h] using hs
  intro s hs'
  let t := c + ε*s
  let z := γ t
  let v := transverse b z
  have ht : t ∈ Icc (0 : ℝ) (H+1) := hi s hs'
  obtain ⟨htime, hvel⟩ := hγ t ht
  have hz : z.1 ∈ Icc (0 : ℝ) (H+1) := htime.symm ▸ ht
  have along (f : Point → ℝ) (hf : Differentiable ℝ f) :
      HasDerivAt (f ∘ γ) (fderiv ℝ f z v) t := (hf z).hasFDerivAt.comp_hasDerivAt t hvel
  have htime' : HasDerivAt (fun r => c + ε*r) ε s := by
    simpa using ((hasDerivAt_id' s).const_mul ε).const_add c
  refine ⟨hp z, ?_, ?_⟩
  · have hw := (along u (hu.differentiable (by decide))).comp s htime'
    change HasDerivAt (u ∘ Z) (ε * P z + ε * sD 0 b z * u z / 2) s
    rw [show ε * P z + ε * sD 0 b z * u z / 2 = fderiv ℝ u z v * ε by
      unfold v; rw [← hP]; ring]
    exact hw
  · let g := (fderiv ℝ (ct_extr u b 0 0) z v + fderiv ℝ (ct_extr u b 1 1) z v +
        2 * fderiv ℝ (sD 2 u) z v) / 2
    have hext := ct_extr_diff hu hb
    have hder : HasDerivAt (P ∘ γ) g t :=
      (((along _ (hext 0)).add (along _ (hext 1))).add
        ((along _ (ct_sD_diff hu 2)).const_mul 2)).div_const 2
    refine ⟨g, ?_, ?_⟩
    · have hh := (hder.comp s htime').const_mul ε
      rw [show ε * (g * ε) = g by rcases he with h|h <;> rw [h] <;> ring] at hh
      exact hh
    · change sD 1 b z ^ 2 * u z / 4 ≤ g + ε * sD 0 b z * (ε * P z) / 2
      rw [show ε * sD 0 b z * (ε * P z) = sD 0 b z * P z by
        rcases he with h|h <;> rw [h] <;> ring]
      have hN := hn z.1 hz z.2
      rw [ct_screen_trace, ct_screen_eq hu hb hp 0 (by decide),
        ct_screen_eq hu hb hp 1 (by decide)] at hN
      norm_num only [ite_true, show (1 : Fin 3) ≠ 0 by decide, ite_false] at hN
      apply (mul_le_mul_iff_right₀ (hp z)).mp
      norm_num [P, ct_extr, g, v]
      linarith only [hN, sq_nonneg (u z * sD 0 b z)]

private theorem contrast_increment {f : ℝ → ℝ} {a b c : ℝ} (hab : a ≤ b)
    (hd : ∀ s ∈ Icc a b, ∃ g, HasDerivAt f g s ∧ c ≤ g) :
    f a + c * (b-a) ≤ f b := by
  have hf : DifferentiableOn ℝ f (Icc a b) := fun s hs =>
    (hd s hs).choose_spec.1.differentiableAt.differentiableWithinAt
  have hle (s) (hs : s ∈ interior (Icc a b)) : c ≤ deriv f s := by
    obtain ⟨g, hg, h⟩ := hd s (interior_subset hs)
    rw [hg.deriv]
    exact h
  have h := (convex_Icc a b).mul_sub_le_image_sub_of_le_deriv hf.continuousOn
    (hf.mono interior_subset) hle a (left_mem_Icc.mpr hab) b (right_mem_Icc.mpr hab) hab
  linarith only [h]

private theorem contrast_growth {w k j p Q : ℝ → ℝ} {T h J : ℝ}
    (hh : 0 < h) (ht : h ≤ T) (hl : 0 ≤ J)
    (hp : 0 ≤ p 0) (ho : Optical w k j p T) (hq : Guarded k Q T)
    (hj : ∀ s ∈ Icc (0 : ℝ) h, J ≤ j s ^ 2) :
    w 0 * (1 + J*h*(T-h)/8) ≤ w T := by
  have h0 := left_mem_Icc.mpr (hh.le.trans ht)
  have hw0 := (ho 0 h0).1
  have hpos (s) (hs : s ∈ Icc (0 : ℝ) T) : 0 ≤ p s := by
    apply nonneg_of_mul_nonneg_right _ (ho s hs).1
    have hm := contrast_increment (f := w * p) (c := 0) hs.1 (by
      intro t ht
      obtain ⟨hw, hd, g, hg, hge⟩ := ho t ⟨ht.1, ht.2.trans hs.2⟩
      refine ⟨_, hd.mul hg, ?_⟩
      have hge' : 0 ≤ g + k t * p t / 2 := le_trans (by positivity) hge
      linarith only [sq_nonneg (p t), mul_nonneg hw.le hge'])
    simp only [Pi.mul_apply, zero_mul, add_zero] at hm
    exact (mul_nonneg hw0.le hp).trans hm
  have hw (s) (hs : s ∈ Icc (0 : ℝ) T) : w 0 ≤ w s := by
    have hm := contrast_increment (f := w) (c := 0) hs.1 (by
      intro t ht
      have ht' : t ∈ Icc (0 : ℝ) T := ⟨ht.1, ht.2.trans hs.2⟩
      exact ⟨_, (ho t ht').2.1, add_nonneg (hpos t ht')
        (div_nonneg (mul_nonneg (hq t ht').1 (ho t ht').1.le) zero_le_two)⟩)
    simpa using hm
  have hqp (s) (hs : s ∈ Icc (0 : ℝ) T) :
      ∃ g, HasDerivAt (Q * p) g s ∧ j s ^ 2 * w s / 8 ≤ g := by
    obtain ⟨hw, _, g, hg, hge⟩ := ho s hs
    obtain ⟨hk, hQ, q, hd, hqe⟩ := hq s hs
    have hQ0 : 0 ≤ Q s := le_trans (by norm_num) hQ.1
    refine ⟨_, hd.mul hg, ?_⟩
    linarith only [mul_le_mul_of_nonneg_left hge hQ0,
      mul_le_mul_of_nonneg_right hqe (hpos s hs),
      mul_nonneg (mul_nonneg hk hQ0) (hpos s hs),
      mul_le_mul_of_nonneg_right hQ.1 (mul_nonneg (sq_nonneg (j s)) hw.le)]
  have hhQ : J*w 0/8*h ≤ Q h * p h := by
    have hm := contrast_increment (f := Q * p) (c := J*w 0/8) hh.le (by
      intro s hs
      have hs' : s ∈ Icc (0 : ℝ) T := ⟨hs.1, hs.2.trans ht⟩
      obtain ⟨g, hg, hge⟩ := hqp s hs'
      refine ⟨g, hg, le_trans ?_ hge⟩
      exact div_le_div_of_nonneg_right ((mul_le_mul_of_nonneg_left (hw s hs') hl).trans
        (mul_le_mul_of_nonneg_right (hj s hs) (ho s hs').1.le)) (by norm_num))
    simp only [Pi.mul_apply, sub_zero] at hm
    exact le_trans (le_add_of_nonneg_left (mul_nonneg (le_trans (by norm_num) (hq 0 h0).2.1.1) hp)) hm
  have htail := contrast_increment (f := w) (c := J*w 0/8*h) ht (by
    intro s hs
    have hs' : s ∈ Icc (0 : ℝ) T := ⟨hh.le.trans hs.1, hs.2⟩
    have hm := contrast_increment (f := Q * p) (c := 0) hs.1 (by
      intro t ht
      have ht' : t ∈ Icc (0 : ℝ) T := ⟨hh.le.trans ht.1, ht.2.trans hs.2⟩
      obtain ⟨g, hg, hge⟩ := hqp t ht'
      exact ⟨g, hg, le_trans (div_nonneg (mul_nonneg (sq_nonneg _) (ho t ht').1.le)
        (by norm_num)) hge⟩)
    simp only [Pi.mul_apply, zero_mul, add_zero] at hm
    refine ⟨_, (ho s hs').2.1, ?_⟩
    exact (hhQ.trans hm).trans ((mul_le_of_le_one_left (hpos s hs') (hq s hs').2.1.2).trans
      (le_add_of_nonneg_right (div_nonneg (mul_nonneg (hq s hs').1 (ho s hs').1.le) zero_le_two))))
  linarith only [hw h ⟨hh.le, ht⟩, htail]

section
open Real

private def shieldGap (σ R u : ℝ) :=
  1 - cosh (σ*R)^2 / (sinh (σ * √u)^2 + cosh (σ*R)^2)

private theorem shieldGap_data {σ R y u : ℝ} (hσ : 0 < σ) (hy : 0 < y)
    (he : sinh (σ*y) = cosh (σ*R)) (hu : y^2 ≤ u) :
    shieldGap σ R u ∈ Icc (1/2) 1 ∧ ∃ q : ℝ, 0 ≤ q ∧ HasDerivAt (shieldGap σ R) q u := by
  have hp := (sq_pos_of_pos hy).trans_le hu
  have hB := cosh_pos (σ*R)
  have hs : cosh (σ*R) ≤ sinh (σ * √u) := by
    rw [← he]
    exact sinh_strictMono.monotone (mul_le_mul_of_nonneg_left
      ((le_sqrt hy.le hp.le).mpr hu) hσ.le)
  have hA := hB.trans_le hs
  constructor
  · unfold shieldGap
    have hhalf : cosh (σ*R)^2 / (sinh (σ * √u)^2 + cosh (σ*R)^2) ≤ 1/2 := by
      rw [div_le_iff₀ (by positivity)]
      linarith [pow_le_pow_left₀ hB.le hs 2]
    exact ⟨by linarith, sub_le_self _ (by positivity)⟩
  · have hd := (((hasDerivAt_sqrt hp.ne').const_mul σ).sinh.fun_pow 2).add_const (cosh (σ*R)^2)
    have hg := ((hasDerivAt_const u (cosh (σ*R)^2)).fun_div hd (by dsimp; positivity)).const_sub 1
    refine ⟨_, ?_, hg⟩
    simp only [zero_mul, zero_sub, neg_div, neg_neg]
    positivity

private theorem shield_formula {b : Point → ℝ} {V X : ℝ → ℝ} {σ R : ℝ}
    (hσ : 0 < σ) (hR : 0 < R) (hshift : b = tanhWall σ R V X) (t x y z : ℝ) :
    b (grazingPoint t x y z) = V t * (1 - shieldGap σ R ((x-X t)^2 + y^2 + z^2)) := by
  rw [grazingShape hσ hR hshift, shieldGap, sub_sub_cancel,
    ← grazingNorm t x y z (X t), sqrt_sq (norm_nonneg _)]
  rfl

private theorem shield_slope {b : Point → ℝ} {V X : ℝ → ℝ} {σ R : ℝ}
    (hb : ContDiff ℝ 2 b) (hσ : 0 < σ) (hR : 0 < R) (hshift : b = tanhWall σ R V X)
    {t x y z q : ℝ} (hq : HasDerivAt (shieldGap σ R) q ((x-X t)^2 + y^2 + z^2)) :
    sD 0 b (grazingPoint t x y z) = -V t * (x-X t) * (2*q) := by
  have hp : HasDerivAt (fun r => grazingPoint t r y z) (0,leg 0) x := by
    simpa only [grazingPoint,one_smul,id_eq] using (hasDerivAt_const x t).prodMk
      ((((hasDerivAt_id' x).smul_const (leg 0)).add_const (y • leg 1)).add_const (z • leg 2))
  have hd := (hb.differentiable (by norm_num) _).hasFDerivAt.comp_hasDerivAt x hp
  have hf : b ∘ (fun r => grazingPoint t r y z) = fun r =>
      V t * (1 - shieldGap σ R ((r-X t)^2 + y^2 + z^2)) :=
    funext (fun r => shield_formula hσ hR hshift t r y z)
  rw [hf] at hd
  have dr := ((((hasDerivAt_id' x).sub_const (X t)).fun_pow 2).add_const (y^2)).add_const (z^2)
  have hg := ((hq.comp x dr).const_sub 1).const_mul (V t)
  rw [sD, hd.unique hg]
  norm_num
  ring

private theorem contrast_shield {b : Point → ℝ} {V X x : ℝ → ℝ} {σ R H c : ℝ}
    (hb : ContDiff ℝ 2 b) (hσ : 0 < σ) (hR : 0 < R)
    (hX : ∀ t, HasDerivAt X (V t) t) (hshift : b = tanhWall σ R V X)
    (hc : c ∈ Icc (0 : ℝ) (H+1)) (hx : x c = X c) :
    let y := Real.arsinh (Real.cosh (σ*R)) / σ
    let γ := contrastTrack x c y
    (∀ t ∈ Icc (0 : ℝ) (H+1), HasDerivAt x (b (γ t)) t ∧ 0 ≤ V t) →
    sD 0 b (γ c) = 0 ∧
    ∀ ε T : ℝ, (ε = 1 ∨ ε = -1) →
      (∀ s ∈ Icc (0 : ℝ) T, c+ε*s ∈ Icc (0 : ℝ) (H+1)) →
      ∃ Q : ℝ → ℝ, Guarded (fun s => ε * sD 0 b (γ (c+ε*s))) Q T := by
  intro y γ hγ
  have hy : 0 < y := div_pos (arsinh_pos_iff.mpr (cosh_pos _)) hσ
  have he : sinh (σ*y) = cosh (σ*R) := by
    rw [show σ*y = arsinh (cosh (σ*R)) from mul_div_cancel₀ _ hσ.ne', sinh_arsinh]
  let a := fun t => x t - X t
  let r := fun t => (a t)^2 + y^2 + (t-c)^2
  let G := fun t => shieldGap σ R (r t)
  have hdata (t : ℝ) : G t ∈ Icc (1/2) 1 ∧
      ∃ q : ℝ, 0 ≤ q ∧ HasDerivAt (shieldGap σ R) q (r t) := by
    apply shieldGap_data hσ hy he
    unfold r
    linarith [sq_nonneg (a t), sq_nonneg (t-c)]
  have ha (t : ℝ) (ht : t ∈ Icc (0 : ℝ) (H+1)) : HasDerivAt a (-V t * G t) t := by
    have hh := (hγ t ht).1.fun_sub (hX t)
    have hval : b (γ t) = V t * (1 - G t) := shield_formula hσ hR hshift t (x t) y (t-c)
    rw [hval, show V t * (1 - G t) - V t = -V t * G t by ring] at hh
    exact hh
  have hanti : AntitoneOn a (Icc (0 : ℝ) (H+1)) := by
    refine antitoneOn_of_deriv_nonpos (convex_Icc _ _)
      (fun t ht => (ha t ht).continuousAt.continuousWithinAt)
      (fun t ht => (ha t (interior_subset ht)).differentiableAt.differentiableWithinAt) ?_
    intro t ht
    have ht' := interior_subset ht
    rw [(ha t ht').deriv]
    exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (hγ t ht').2)
      ((by norm_num : (0:ℝ) ≤ 1/2).trans (hdata t).1.1)
  have hc0 : a c = 0 := sub_eq_zero.mpr hx
  have hslope (t q : ℝ) (hq : HasDerivAt (shieldGap σ R) q (r t)) :
      sD 0 b (γ t) = -V t * a t * (2*q) :=
    shield_slope hb hσ hR hshift (t := t) (x := x t) (y := y) (z := t-c) hq
  constructor
  · obtain ⟨q,_,hq⟩ := (hdata c).2
    rw [hslope c q hq, hc0, mul_zero, zero_mul]
  intro ε T hε hi
  let τ := fun s => c+ε*s
  refine ⟨G ∘ τ, ?_⟩
  intro s hs
  have ht : τ s ∈ Icc (0 : ℝ) (H+1) := hi s hs
  obtain ⟨hG,q,hq,hg⟩ := hdata (τ s)
  have hv := (hγ (τ s) ht).2
  have hl : ε * a (τ s) ≤ 0 := by
    rcases hε with h|h
    · have hcs : c ≤ τ s := by unfold τ; rw [h]; linarith [hs.1]
      rw [h, one_mul]
      exact (hanti hc ht hcs).trans_eq hc0
    · have hsc : τ s ≤ c := by unfold τ; rw [h]; linarith [hs.1]
      rw [h, neg_one_mul, neg_nonpos]
      exact hc0.symm.le.trans (hanti ht hc hsc)
  change 0 ≤ ε * sD 0 b (γ (τ s)) ∧ _
  rw [hslope (τ s) q hg]
  refine ⟨?_, hG, ?_⟩
  · rw [show ε * (-V (τ s) * a (τ s) * (2*q)) = -(ε * a (τ s)) * V (τ s) * (2*q) by ring]
    exact mul_nonneg (mul_nonneg (neg_nonneg.mpr hl) hv) (by positivity)
  · have hτ : HasDerivAt τ ε s := by
      simpa only [mul_one] using (((hasDerivAt_id' s).const_mul ε).const_add c)
    have hr := (((ha (τ s) ht).fun_pow 2).add_const (y^2)).fun_add
      (((hasDerivAt_id' (τ s)).sub_const c).fun_pow 2)
    have hQ := (hg.comp (τ s) hr).comp s hτ
    refine ⟨_, hQ, ?_⟩
    change ε * sD 0 b (γ (τ s)) * G (τ s) ≤ _
    rw [hslope (τ s) q hg]
    have hτs : τ s - c = ε*s := by unfold τ; ring
    simp only [hτs, Nat.cast_ofNat, show 2-1=(1:ℕ) by decide, pow_one, mul_one]
    have hs0 := hs.1
    have hsq : 0 ≤ 2*q*s*ε^2 := by positivity
    linear_combination hsq

end

private theorem contrast_oriented {u b : Point → ℝ} {σ v H : ℝ}
    (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hn : TransverseNCC u b H)
    (hσ : 0 < σ) (hv : 1 < v) (hH : 1 < H)
    {γ : ℝ → Point} (hγ : Ray b γ 0 (H+1)) :
    let c := (H+1/2)/2
    let h := H / (2*(2+σ*(v*H)))
    (sD 0 b (γ c) = 0) →
    (∀ ε T : ℝ, (ε = 1 ∨ ε = -1) →
      (∀ s ∈ Icc (0 : ℝ) T, c+ε*s ∈ Icc (0 : ℝ) (H+1)) →
      ∃ Q : ℝ → ℝ, Guarded (fun s => ε * sD 0 b (γ (c+ε*s))) Q T) →
    (∀ t ∈ Icc (c-h) (c+h), (σ*v/(8*Real.exp 1))^2 ≤ (sD 1 b (γ t))^2) →
    let z := σ*(v*H)
    1 + z^2 / (4096*(Real.exp 1)^2*(2+z)) ≤
      u (γ (contrastEnd u b H (γ c))) / u (γ c) := by
  intro c h hk hguard hj z
  have hH0 : 0 < H := by linarith only [hH]
  have hv0 : 0 < v := by linarith only [hv]
  have hz : 0 < z := by unfold z; positivity
  have hh : 0 < h := by unfold h; positivity
  have hh' : h ≤ H/4 := by
    change H / (2*(2+z)) ≤ H/4
    rw [div_le_iff₀ (by positivity)]
    linarith only [mul_pos hH0 hz]
  have hc : H/2 ≤ c ∧ c ≤ (H+1) - H/2 := by unfold c; constructor <;> linarith
  obtain ⟨ε, T, he, hs, ht, hend, hi⟩ :
      ∃ ε T : ℝ, (ε = 1 ∨ ε = -1) ∧ 0 ≤ ε * fderiv ℝ u (γ c) (transverse b (γ c)) ∧
        H/2 ≤ T ∧ c+ε*T = contrastEnd u b H (γ c) ∧
        ∀ s ∈ Icc (0 : ℝ) T, c+ε*s ∈ Icc (0 : ℝ) (H+1) := by
    unfold contrastEnd
    split_ifs with hd
    · refine ⟨1, H+1-c, Or.inl rfl, by simpa using hd, by linarith, by ring, ?_⟩
      intro s hst
      constructor <;> linarith [hst.1, hst.2]
    · refine ⟨-1, c, Or.inr rfl, by linarith only [hd], hc.1, by ring, ?_⟩
      intro s hst
      constructor <;> linarith [hst.1, hst.2]
  obtain ⟨p, hp0, ho⟩ := contrast_transport hu hb hp hn hγ he hi hk hs
  obtain ⟨Q, hq⟩ := hguard ε T he hi
  let J := (σ*v/(8*Real.exp 1))^2
  have hJ : 0 ≤ J := sq_nonneg _
  have hbound : ∀ s ∈ Icc (0 : ℝ) h, J ≤ (sD 1 b (γ (c+ε*s)))^2 := by
    intro s hsh
    apply hj
    rcases he with rfl | rfl <;> constructor <;> linarith [hsh.1, hsh.2]
  have hg := contrast_growth hh (by linarith only [hh', ht, hH0]) hJ hp0 ho hq hbound
  simp only [Function.comp_apply, mul_zero, add_zero, hend] at hg
  apply (le_div_iff₀ (hp _)).mpr
  rw [mul_comm]
  apply le_trans _ hg
  apply mul_le_mul_of_nonneg_left _ (hp _).le
  apply add_le_add_right
  calc
    z^2 / (4096*(Real.exp 1)^2*(2+z)) = J*h*(H/4)/8 := by
      unfold J h z
      field_simp
      ring
    _ ≤ J*h*(T-h)/8 := by gcongr; linarith only [hh', ht]

open Real in
theorem station_clock {b : Point → ℝ} {V X : ℝ → ℝ} {σ R v H S : ℝ}
    (hb : ContDiff ℝ 2 b) (hσ : 0 < σ) (hR : 0 < R) (hv : 1 < v) (hH : 1 < H) (hS : 0 < S)
    (hV : ∀ t, V t = v * (pulse H t - pulse H (t-((H+1)+4*S))))
    (hshift : b = tanhWall σ R V X) :
    let d := v*H
    let f := ((H+1)+4*S)+(H+1)
    stationTime b S (-2*S-2*d) (-2*S) = 2*d ∧
      ((∀ t ∈ Icc (-2*S) (f+2*S), |b (t, S • leg 1)| ≤ 1/2) →
        2 + 4*S < stationTime b S (-2*S) (f+2*S)) ∧
      ((∀ x t : ℝ, |b (t, x • leg 0 + S • leg 1)| ≤ 1/2) → 1/2 < σ*S) := by
  dsimp only
  have hv0 : 0 < v := by linarith
  have hH0 : 0 < H := by linarith
  have off (t : ℝ) (ht : t ≤ 0) : pulse H t = 0 := by
    rw [pulse, smoothTransition.zero_of_nonpos ht,
      smoothTransition.zero_of_nonpos (show t-H ≤ 0 by linarith), sub_zero]
  refine ⟨?_, ?_, ?_⟩
  · have ht : -2*S - 2*(v*H) ≤ -2*S := sub_le_self _ (by positivity)
    have hor : EqOn (fun t => √(1 - b (t, S • leg 1)^2)) (fun _ => 1)
        (uIcc (-2*S - 2*(v*H)) (-2*S)) := by
      rw [uIcc_of_le ht]
      intro t h
      have h0 : V t = 0 := by
        rw [hV t, off t (by linarith [h.2]), off _ (by linarith [h.2]), sub_zero, mul_zero]
      simp [hshift, tanhWall, h0]
    rw [stationTime, intervalIntegral.integral_congr hor, intervalIntegral.integral_const,
      smul_eq_mul]
    ring
  · intro hh
    have hc : Continuous (fun t => √(1 - b (t, S • leg 1)^2)) :=
      (continuous_const.sub ((hb.continuous.comp (continuous_id.prodMk continuous_const)).pow 2)).sqrt
    calc
      _ < ∫ _t in (-2*S)..(((H+1)+4*S)+(H+1)+2*S), (1:ℝ)/2 := by
        rw [intervalIntegral.integral_const, smul_eq_mul]; linarith
      _ ≤ _ := by
        apply intervalIntegral.integral_mono_on (by linarith) intervalIntegrable_const
          (hc.intervalIntegrable _ _)
        intro t ht
        apply le_sqrt_of_sq_le
        obtain ⟨hl,hr⟩ := abs_le.mp (hh t ht)
        nlinarith
  · intro hh
    have hon : V 1 = v := by
      rw [hV, off (1-((H+1)+4*S)) (by linarith), pulse, smoothTransition.one_of_one_le le_rfl,
        smoothTransition.zero_of_nonpos (show 1-H ≤ 0 by linarith)]
      ring
    have hs : EuclideanSpace.single 0 (X 1) = X 1 • leg 0 := by
      ext i
      simp [leg, PiLp.single_apply]
    have hy : ‖S • leg 1‖ = S := by
      simp [norm_smul, leg, Real.norm_of_nonneg hS.le, EuclideanSpace.single]
    have bound := (abs_le.mp (hh (X 1) 1)).2
    rw [hshift, tanhWall] at bound
    dsimp only at bound
    rw [hon, hs, add_sub_cancel_left, hy, mul_add, mul_sub,
      alcRatio _ _ (mul_pos hσ hR), ← mul_div_assoc, div_le_iff₀ (by positivity)] at bound
    by_contra! hsmall
    have hc : cosh (2*(σ*S)) ≤ cosh 1 := cosh_le_cosh.mpr (by
      rw [abs_of_pos (by positivity), abs_one]; linarith)
    rw [cosh_two_mul, cosh_sq, cosh_eq 1] at hc
    have hlow : 1 ≤ cosh (σ*R)^2 := by rw [cosh_sq]; exact le_add_of_nonneg_left (sq_nonneg _)
    have hh' := exp_le_one_iff.mpr (show (-1:ℝ) ≤ 0 by norm_num)
    nlinarith [exp_one_lt_three]

private theorem grazingODE {b : Point → ℝ} (hb : ContDiff ℝ 2 b)
    (hm : ∃ M : ℝ, ∀ p, ‖b p‖ ≤ M) {c l r : ℝ} (hc : c ∈ Icc l r) (y x₀ : ℝ) :
    ∃ x : ℝ → ℝ, x c = x₀ ∧ ∀ t ∈ Icc l r,
      HasDerivAt x (b (grazingPoint t (x t) y (t-c))) t := by
  let f : ℝ → ℝ → ℝ := fun t u => b (grazingPoint t u y (t-c))
  obtain ⟨M,hM⟩ := hm
  let L := M.toNNReal
  let a := ((L : ℝ) * max (r+1-c) (c-(l-1))).toNNReal
  let s : Icc (l-1) (r+1) := ⟨c, by constructor <;> linarith [hc.1,hc.2]⟩
  have hf : ContDiff ℝ 1 (Function.uncurry f) := by
    apply (hb.of_le (m := 1) (by norm_num)).comp
      (f := fun q : ℝ × ℝ => grazingPoint q.1 q.2 y (q.1-c))
    unfold grazingPoint
    fun_prop
  obtain ⟨k,hk⟩ := LocallyLipschitzOn.exists_lipschitzOnWith_of_compact
    (isCompact_Icc (a := l-1) (b := r+1) |>.prod (isCompact_closedBall x₀ a))
    hf.locallyLipschitz.locallyLipschitzOn
  have hsol : IsPicardLindelof f s x₀ a 0 L k := by
    constructor
    · intro t ht
      apply lipschitzOnWith_iff_dist_le_mul.mpr
      intro u hu v hv
      simpa only [Function.uncurry, Prod.dist_eq, dist_self, max_eq_right dist_nonneg] using
        hk.dist_le_mul (t,u) ⟨ht,hu⟩ (t,v) ⟨ht,hv⟩
    · intro u _
      exact (hf.continuous.comp (continuous_id.prodMk (continuous_const (y := u)))).continuousOn
    · exact fun _ _ _ _ => (hM _).trans (Real.le_coe_toNNReal _)
    · rw [NNReal.coe_zero, sub_zero]
      exact Real.le_coe_toNNReal _
  obtain ⟨x,hx,hx'⟩ := hsol.exists_eq_forall_mem_Icc_hasDerivWithinAt
    (Metric.mem_closedBall_self (x := x₀) (by simp))
  refine ⟨x,hx,fun t ht => ?_⟩
  have h : t ∈ Ioo (l-1) (r+1) := by constructor <;> linarith [ht.1,ht.2]
  exact (hx' t (Ioo_subset_Icc_self h)).hasDerivAt (Icc_mem_nhds h.1 h.2)

open Real in
private theorem grazingPulse {V : ℝ → ℝ} {v H S : ℝ} (hv : 1 < v) (hH : 1 < H) (hS : 0 < S)
    (hV : ∀ t, V t = v * (pulse H t - pulse H (t-((H+1)+4*S)))) :
    (∀ t, |V t| ≤ 2*v) ∧ ∀ t ∈ Icc (1/2) H, v/2 ≤ V t ∧ V t ≤ v := by
  have hv' : 0 < v := by linarith
  have hs : smoothTransition (1/2) = 1/2 := by
    unfold smoothTransition
    rw [show (1 : ℝ) - 1/2 = 1/2 by norm_num]
    have hp := expNegInvGlue.pos_of_pos (show 0 < (1:ℝ)/2 by norm_num)
    field_simp
    ring
  constructor
  · intro t
    rw [hV, abs_mul, abs_of_pos hv', mul_comm 2]
    apply mul_le_mul_of_nonneg_left _ hv'.le
    have hp : ∀ s, |pulse H s| ≤ 1 := by
      intro s
      unfold pulse
      rw [abs_le]
      constructor <;> linarith [smoothTransition.nonneg s, smoothTransition.le_one s,
        smoothTransition.nonneg (s-H),smoothTransition.le_one (s-H)]
    exact (abs_sub _ _).trans (by linarith [hp t,hp (t-((H+1)+4*S))])
  · intro t ht
    rw [hV, pulse, pulse, smoothTransition.zero_of_nonpos (sub_nonpos.mpr ht.2),
      smoothTransition.zero_of_nonpos (show t-((H+1)+4*S) ≤ 0 by linarith [ht.2]),
      smoothTransition.zero_of_nonpos (show t-((H+1)+4*S)-H ≤ 0 by linarith [ht.2]),
      sub_zero,sub_zero,sub_zero]
    have h := smoothTransition.monotone ht.1
    rw [hs] at h
    constructor <;> nlinarith [smoothTransition.le_one t]

open Real in
private theorem grazingRadius {σ R : ℝ} (hσ : 0 < σ) :
    let y := arsinh (cosh (σ*R)) / σ
    0 < y ∧ 1/2 ≤ σ*y ∧ sinh (σ*y) = cosh (σ*R) := by
  let y := arsinh (cosh (σ*R)) / σ
  have he : sinh (σ*y) = cosh (σ*R) := by
    rw [show σ*y = arsinh (cosh (σ*R)) from mul_div_cancel₀ _ hσ.ne',sinh_arsinh]
  have hh : exp (1/2) ≤ 2 := by
    have h : exp (1/2) * exp (1/2) = exp 1 := by rw [← exp_add]; norm_num
    nlinarith [exp_one_lt_d9]
  have hm : sinh (1/2) ≤ sinh (σ*y) := by
    rw [he,sinh_eq]
    linarith [exp_pos (-(1/2)),one_le_cosh (σ*R)]
  exact ⟨div_pos (arsinh_pos_iff.mpr (cosh_pos _)) hσ,sinh_strictMono.le_iff_le.mp hm,he⟩

open Real in
private theorem grazingRatio {a u B : ℝ} (hb : 1 ≤ B) (hu : sinh u = B)
    (ha : u ≤ a) (hd : a ≤ u + 1/2) :
    1/(2*exp 1) ≤ B^2 / (sinh a ^ 2 + B^2) ∧
    1 ≤ 2 * sinh a * cosh a / (sinh a ^ 2 + B^2) := by
  have hB : 0 < B := by linarith
  have hs : B ≤ sinh a := hu ▸ sinh_strictMono.monotone ha
  have he : 1 ≤ exp 1 := by linarith [add_one_le_exp 1]
  have hc : cosh (2*a) ≤ exp 1 * cosh (2*u) := by
    rw [cosh_eq,cosh_eq,mul_div_assoc',mul_add,← exp_add,← exp_add]
    gcongr <;> linarith
  have h0 : cosh (2*u) = 2*B^2+1 := by rw [cosh_two_mul,cosh_sq,hu]; ring
  have h1 : cosh (2*a) = 2*sinh a ^ 2+1 := by rw [cosh_two_mul,cosh_sq]; ring
  rw [h0,h1] at hc
  constructor
  · apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
    nlinarith [mul_le_mul_of_nonneg_right he (show 0 ≤ 2*B^2-1 by nlinarith)]
  · apply (one_le_div (by positivity)).mpr
    have hh : sinh a ≤ cosh a := by rw [sinh_eq,cosh_eq]; linarith [exp_pos (-a)]
    nlinarith

open Real in
private theorem grazingDeriv {b : Point → ℝ} {V X : ℝ → ℝ} {σ R : ℝ}
    (hb : ContDiff ℝ 2 b) (hσ : 0 < σ) (hR : 0 < R) (hshift : b = tanhWall σ R V X)
    {t x y z ρ : ℝ} (hr : 0 < ρ) (he : (x-X t)^2 + y^2 + z^2 = ρ^2) :
    let a := σ*ρ
    let B := cosh (σ*R)
    let D := sinh a ^ 2 + B^2;
    -fderiv ℝ b (grazingPoint t x y z) (0,leg 1) =
      V t * (B^2/D) * (2*sinh a*cosh a/D) * σ * (y/ρ) := by
  have hp : HasDerivAt (fun s => grazingPoint t x s z) (0,leg 1) y := by
    simpa only [grazingPoint,one_smul,id_eq] using (hasDerivAt_const y t).prodMk
      ((((hasDerivAt_id' y).smul_const (leg 1)).const_add (x • leg 0)).add_const (z • leg 2))
  have hd := ((hb.differentiable (by norm_num) (grazingPoint t x y z)).hasFDerivAt).comp_hasDerivAt y hp
  have hf : b ∘ (fun s => grazingPoint t x s z) = fun s =>
      V t * (cosh (σ*R)^2 / (sinh (σ * √((x-X t)^2 + s^2 + z^2))^2 + cosh (σ*R)^2)) := by
    funext s
    rw [Function.comp_apply,grazingShape hσ hR hshift,← grazingNorm t x s z (X t),
      sqrt_sq (norm_nonneg _)]
    rfl
  rw [hf] at hd
  have hq : HasDerivAt (fun s => √((x-X t)^2 + s^2 + z^2)) (y/ρ) y := by
    have h := ((((hasDerivAt_id' y).pow 2).const_add ((x-X t)^2)).add_const (z^2)).sqrt
      (by simp only [Pi.pow_apply,he]; positivity)
    simp only [Pi.pow_apply,he,sqrt_sq hr.le,Nat.cast_ofNat,show 2-1=(1:ℕ) by decide,pow_one,mul_one] at h
    convert h using 1
    field_simp
  have hc := cosh_pos (σ*R)
  have hD := ((hq.const_mul σ).sinh.pow 2).add_const (cosh (σ*R)^2)
  have h2 := ((hasDerivAt_const y (cosh (σ*R)^2)).div hD (by dsimp; positivity)).const_mul (V t)
  rw [hd.unique h2]
  simp only [Pi.pow_apply,he,sqrt_sq hr.le,Nat.cast_ofNat,show 2-1=(1:ℕ) by decide,pow_one]
  field_simp
  ring

open Real in
private theorem grazingWall {b : Point → ℝ} {V X : ℝ → ℝ} {σ R v : ℝ}
    (hb : ContDiff ℝ 2 b) (hσ : 0 < σ) (hR : 0 < R) (hshift : b = tanhWall σ R V X)
    {t x y z : ℝ} (hv : 1 < v) (hV : v/2 ≤ V t) (hy : 0 < y) (hy' : 1/2 ≤ σ*y)
    (hu : sinh (σ*y) = cosh (σ*R)) (hx : σ*|x-X t| ≤ 1/2) (hz : σ*|z| ≤ 1/2) :
    (σ*v/(8*exp 1))^2 ≤ (sD 1 b (grazingPoint t x y z))^2 := by
  let ρ := ‖(grazingPoint t x y z).2 - EuclideanSpace.single 0 (X t)‖
  have he : (x-X t)^2+y^2+z^2 = ρ^2 := (grazingNorm _ _ _ _ _).symm
  have hry : y ≤ ρ := by nlinarith [show 0 ≤ ρ from norm_nonneg _,sq_nonneg (x-X t),sq_nonneg z]
  have hr := hy.trans_le hry
  have hur := mul_le_mul_of_nonneg_left hry hσ.le
  have hdr : σ*ρ ≤ σ*y + 1/2 := by
    have hq : (σ*ρ)^2 = (σ*|x-X t|)^2 + (σ*y)^2 + (σ*|z|)^2 := by
      simp only [mul_pow,sq_abs,← he]; ring
    have hxx := pow_le_pow_left₀ (by positivity) hx 2
    have hzz := pow_le_pow_left₀ (by positivity) hz 2
    nlinarith
  obtain ⟨hf,hg⟩ := grazingRatio (one_le_cosh _) hu hur hdr
  have hyr : 1/2 ≤ y/ρ := by
    apply (le_div_iff₀ hr).mpr
    apply le_of_mul_le_mul_left _ hσ
    nlinarith
  have hv' : 0 < v := by linarith
  have hl : σ*v/(8*exp 1) ≤ -fderiv ℝ b (grazingPoint t x y z) (0,leg 1) := by
    rw [grazingDeriv hb hσ hR hshift hr he]
    calc
      _ = v/2 * (1/(2*exp 1)) * 1 * σ * (1/2) := by ring
      _ ≤ _ := mul_le_mul (mul_le_mul_of_nonneg_right
        (mul_le_mul (mul_le_mul hV hf (by positivity) (by linarith)) hg zero_le_one
          (mul_nonneg (by linarith) (by positivity))) hσ.le) hyr (by norm_num)
        (mul_nonneg (mul_nonneg (mul_nonneg (by linarith) (by positivity))
          (by linarith)) hσ.le)
  have hsq := pow_le_pow_left₀ (by positivity) hl 2
  rw [neg_sq] at hsq
  exact hsq

private theorem grazingRay {b : Point → ℝ} {V X : ℝ → ℝ} {σ R v l r c : ℝ}
    (hb : ContDiff ℝ 2 b) (hσ : 0 < σ) (hR : 0 < R) (hshift : b = tanhWall σ R V X)
    (hv : 1 < v) (hX : ∀ t, HasDerivAt X (V t) t) (hm : ∀ t, |V t| ≤ 2*v)
    (hc : c ∈ Icc l r) (y : ℝ) :
    ∃ x : ℝ → ℝ, x c = X c ∧ Ray b (fun t => grazingPoint t (x t) y (t-c)) l r ∧
      (∀ t ∈ Icc l r, HasDerivAt x (b (contrastTrack x c y t)) t) ∧
      ∀ m n, Icc m n ⊆ Icc l r → c ∈ Icc m n → (∀ t ∈ Icc m n, v/2 ≤ V t ∧ V t ≤ v) →
      ∀ t ∈ Icc m n, |x t - X t| ≤ v * |t-c| := by
  have hb' : ∀ p, ‖b p‖ ≤ 2*v := fun p => by
    rw [Real.norm_eq_abs]
    exact (grazingMag hσ hR hshift p).1.trans (hm p.1)
  obtain ⟨x,hx,hd⟩ := grazingODE hb ⟨_,hb'⟩ hc y (X c)
  let γ := fun t => grazingPoint t (x t) y (t-c)
  refine ⟨x,hx,?_,hd,?_⟩
  · intro t ht
    refine ⟨rfl,?_⟩
    convert
      (hasDerivAt_id' t).prodMk ((((hd t ht).smul_const (leg 0)).add_const (y • leg 1)).add
        (((hasDerivAt_id' t).sub_const c).smul_const (leg 2))) using 1
    · simp [grazingPoint]
    · simp [transverse,normalDir]
  · intro m n hs hc' hV t ht
    have hf : ∀ s ∈ Icc m n, HasDerivWithinAt (fun u => x u - X u) (b (γ s)-V s) (Icc m n) s :=
      fun s h => ((hd s (hs h)).sub (hX s)).hasDerivWithinAt
    have hl : ∀ s ∈ Icc m n, ‖b (γ s)-V s‖ ≤ v := by
      intro s h
      obtain ⟨hv₀,hv₁⟩ := hV s h
      have h' : 0 ≤ V s := by linarith
      obtain ⟨h₀,h₁⟩ := (grazingMag hσ hR hshift (γ s)).2 h'
      change b (γ s) ≤ V s at h₁
      rw [Real.norm_eq_abs,abs_le]
      constructor <;> linarith
    simpa only [Real.norm_eq_abs,hx,sub_self,sub_zero] using
      (convex_Icc m n).norm_image_sub_le_of_norm_hasDerivWithin_le hf hl hc' ht

private theorem contrast_crossing {b : Point → ℝ} {V X : ℝ → ℝ} {σ R v H S : ℝ}
    (hb : ContDiff ℝ 2 b) (hσ : 0 < σ) (hR : 0 < R) (hv : 1 < v) (hH : 1 < H) (hS : 0 < S)
    (hX : ∀ t, HasDerivAt X (V t) t)
    (hV : ∀ t, V t = v * (pulse H t - pulse H (t-((H+1)+4*S))))
    (hshift : b = tanhWall σ R V X) :
    let c := (H+1/2)/2
    let y := Real.arsinh (Real.cosh (σ*R)) / σ
    let h := H / (2*(2+σ*(v*H)))
    ∃ x : ℝ → ℝ, let γ := contrastTrack x c y
      x c = X c ∧ Ray b γ 0 (H+1) ∧
      (∀ t ∈ Icc (0 : ℝ) (H+1), HasDerivAt x (b (γ t)) t ∧ 0 ≤ V t) ∧
      ∀ t ∈ Icc (c-h) (c+h), (σ*v/(8*Real.exp 1))^2 ≤ (sD 1 b (γ t))^2 := by
  intro c y h
  have hv' : 0 < v := by linarith
  have hH' : 0 < H := by linarith
  have hh : 0 < h := by unfold h; positivity
  have hpad : h ≤ H/4 := by
    unfold h
    apply (div_le_iff₀ (by positivity)).mpr
    nlinarith [mul_pos hH' (mul_pos hσ (mul_pos hv' hH'))]
  have hm : 1/2 ≤ c-h := by unfold c; linarith
  have hn : c+h ≤ H := by unfold c; linarith
  have hs : Icc (c-h) (c+h) ⊆ Icc (0:ℝ) (H+1) := Icc_subset_Icc (by linarith) (by linarith)
  have hc : c ∈ Icc (c-h) (c+h) := by constructor <;> linarith
  obtain ⟨hM,hvel⟩ := grazingPulse hv hH hS hV
  have hvn : ∀ t ∈ Icc (c-h) (c+h), v/2 ≤ V t ∧ V t ≤ v :=
    fun t ht => hvel t (Icc_subset_Icc hm hn ht)
  obtain ⟨hy,hy',hu⟩ := grazingRadius (R := R) hσ
  obtain ⟨x,hx,hγ,hd,hbound⟩ := grazingRay hb hσ hR hshift hv hX hM (hs hc) y
  refine ⟨x,hx,hγ,?_,?_⟩
  · intro t ht
    refine ⟨hd t ht,?_⟩
    have ht' : t-((H+1)+4*S) ≤ 0 := by linarith [ht.2]
    rw [hV,pulse,pulse,Real.smoothTransition.zero_of_nonpos ht',
      Real.smoothTransition.zero_of_nonpos (show t-((H+1)+4*S)-H ≤ 0 by linarith),
      sub_zero,sub_zero]
    exact mul_nonneg hv'.le (sub_nonneg.mpr (Real.smoothTransition.monotone (by linarith)))
  intro t ht
  have ht' : |t-c| ≤ h := by rw [abs_le]; constructor <;> linarith [ht.1,ht.2]
  have hh' : σ * (v*h) ≤ 1/2 := by
    unfold h
    rw [← mul_div_assoc,← mul_div_assoc, div_le_iff₀ (by positivity)]
    linarith
  apply grazingWall hb hσ hR hshift hv (hvn t ht).1 hy hy' hu
  · exact le_trans (mul_le_mul_of_nonneg_left ((hbound _ _ hs hc hvn t ht).trans
      (mul_le_mul_of_nonneg_left ht' hv'.le)) hσ.le) hh'
  · exact le_trans (mul_le_mul_of_nonneg_left (ht'.trans
      (le_mul_of_one_le_left hh.le hv.le)) hσ.le) hh'

theorem finite_contrast
    {u b : Point → ℝ} {V X : ℝ → ℝ} {σ R v H S : ℝ}
    (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hn : TransverseNCC u b H)
    (hσ : 0 < σ) (hR : 0 < R) (hv : 1 < v) (hH : 1 < H) (hS : 0 < S)
    (hX : ∀ t, HasDerivAt X (V t) t)
    (hV : ∀ t, V t = v * (pulse H t - pulse H (t-((H+1)+4*S))))
    (hshift : b = tanhWall σ R V X) :
    let d := v*H
    let f := ((H+1)+4*S)+(H+1)
    let ρ := stationTime b S (-2*S) (f+2*S) / stationTime b S (-2*S-2*d) (-2*S)
    let z := σ*d
    let c := (H+1/2)/2
    let y := Real.arsinh (Real.cosh (σ*R)) / σ
    let p : Point := (c, X c • leg 0 + y • leg 1)
    let e := contrastEnd u b H p
    let K := 4096 * (Real.exp 1)^2
    ∃ γ : ℝ → Point, Ray b γ 0 (H+1) ∧ γ c = p ∧
      1 + z^2 / (K*(2+z)) ≤ u (γ e) / u p ∧
      stationTime b S (-2*S-2*d) (-2*S) = 2*d ∧
      ((∀ x t : ℝ, |b (t, x • leg 0 + S • leg 1)| ≤ 1/2) →
        1 < z*ρ ∧ 1 + 1/(K*ρ*(1+2*ρ)) < u (γ e) / u p ∧
        ∀ m M : ℝ, 0 < m → (∀ t ∈ Icc (0 : ℝ) (H+1), ∀ x : E, u (t,x) ∈ Icc m M) →
          m < K*ρ*(1+2*ρ)*(M-m)) := by
  intro d f ρ z c y p e K
  have hv' : 0 < v := by linarith
  have hH' : 0 < H := by linarith
  have hd : 0 < d := mul_pos hv' hH'
  have hz : 0 < z := mul_pos hσ hd
  have hK : 0 < K := by unfold K; positivity
  have hc : c ∈ Icc (0:ℝ) (H+1) := by unfold c; constructor <;> linarith
  obtain ⟨x,hx,hγ,hdx,hwall⟩ := contrast_crossing hb hσ hR hv hH hS hX hV hshift
  let γ := contrastTrack x c y
  have hmid : γ c = p := by
    change x c = X c at hx
    simp [γ,contrastTrack,grazingPoint,p,hx]
  obtain ⟨hk,hq⟩ := contrast_shield hb hσ hR hX hshift hc hx hdx
  have hgain : 1 + z^2/(K*(2+z)) ≤ u (γ e) / u p := by
    unfold e
    rw [← hmid]
    exact contrast_oriented hu hb hp hn hσ hv hH hγ hk hq hwall
  obtain ⟨hcal,ht,hwide⟩ := station_clock hb hσ hR hv hH hS hV hshift
  refine ⟨γ,hγ,hmid,hgain,hcal,?_⟩
  intro hweak
  let τ := stationTime b S (-2*S) (f+2*S)
  have htime : 2+4*S < τ := ht fun t _ => by simpa using hweak 0 t
  have hστ : 2 < σ*τ := by
    linarith only [hwide hweak,hσ,mul_lt_mul_of_pos_left htime hσ]
  have hτ : 0 < τ := by linarith
  have hρeq : ρ = τ/(2*d) := by unfold ρ; rw [hcal]
  have hρ : 0 < ρ := hρeq.symm ▸ div_pos hτ (by positivity)
  have hrho : 1 < z*ρ := by
    rw [hρeq,← mul_div_assoc,lt_div_iff₀ (by positivity)]
    unfold z
    linarith only [mul_lt_mul_of_pos_right hστ hd]
  have hratio : 1 + 1/(K*ρ*(1+2*ρ)) < u (γ e) / u p := by
    refine lt_of_lt_of_le (add_lt_add_right ?_ 1) hgain
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]
    have hz' : 2+z < z^2*ρ*(1+2*ρ) := by
      nlinarith only [mul_lt_mul_of_pos_left hrho hz,hrho]
    linarith only [mul_lt_mul_of_pos_left hz' hK]
  refine ⟨hrho,hratio,?_⟩
  intro m M hm hbound
  have he : e ∈ Icc (0:ℝ) (H+1) := by
    unfold e contrastEnd
    split <;> constructor <;> linarith
  have hlow : m ≤ u p := (hbound c hc p.2).1
  have hupp : u (γ e) ≤ M := by
    have ht' : (γ e).1 ∈ Icc (0:ℝ) (H+1) := by rw [(hγ e he).1]; exact he
    exact (hbound (γ e).1 ht' (γ e).2).2
  have hM := (hp _).trans_le hupp
  have hcomp : 1 + 1/(K*ρ*(1+2*ρ)) < M/m := hratio.trans_le (by gcongr)
  rw [lt_div_iff₀ hm,add_mul,one_mul,div_mul_eq_mul_div,one_mul] at hcomp
  have hf : m/(K*ρ*(1+2*ρ)) < M-m := by linarith only [hcomp]
  rw [mul_comm]
  exact (div_lt_iff₀ (by positivity)).mp hf



end Flow
end Slice
end
