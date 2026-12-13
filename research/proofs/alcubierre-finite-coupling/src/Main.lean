import Mathlib
open Filter Set MeasureTheory Topology
noncomputable section
namespace Slice
abbrev E := EuclideanSpace ℝ (Fin 3)

namespace Flow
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

def eta (a c : Index) : ℝ := if a = c then eps a else 0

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

def tensor (u b : Point → ℝ) (c d : Index) (z : Point) : ℝ :=
  ricci u b c d z - (∑ a, eps a * ricci u b a a z) / 2 * eta c d

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

def source (s : Point → Frame F) (a c : Index) (z : Point) : ℝ :=
  match a, c with
  | none, none => (s z).rho
  | some i, none | none, some i => (s z).mom i
  | some i, some j => (s z).stress i j

end Einstein

open Einstein

-- Only Einstein's equation and the coupling bound are needed on the finite slab.
-- The squared kinetic norm at y is v ↦ ‖K y v‖². No sign condition on P.
structure Coupled (u b : Point → ℝ) (Y : Point → F) (K : F → F →ₗ[ℝ] F)
    (P U : F → ℝ) (C l r : ℝ) : Prop where
  hu : ContDiff ℝ 2 u
  hb : ContDiff ℝ 2 b
  hy : ContDiff ℝ 1 Y
  hU : ContDiff ℝ 1 U
  positive : ∀ z, 0 < u z
  coupling : ∀ z, u z = U (Y z)
  nonneg : 0 ≤ C
  bound : ∀ z : Point, z.1 ∈ Icc l r → ∀ w : F,
    |fderiv ℝ U (Y z) w| ≤ C * u z * ‖K (Y z) w‖
  einstein : ∀ t ∈ Icc l r, ∀ x a c,
    tensor u b a c (t,x) = source (frame u b Y K P) a c (t,x)

def transverse (b : Point → ℝ) (z : Point) : Point := normalDir b z + (0, leg 2)

def Ray (b : Point → ℝ) (γ : ℝ → Point) (l r : ℝ) : Prop :=
  ∀ t ∈ Icc l r, (γ t).1 = t ∧ HasDerivAt γ (transverse b (γ t)) t

def wall (b : Point → ℝ) (z : Point) : ℝ :=
  (fderiv ℝ b z (0, leg 0))^2 + (fderiv ℝ b z (0, leg 1))^2 / 2

def pulse (H t : ℝ) := Real.smoothTransition t - Real.smoothTransition (t-H)

-- Proper time of the fixed physical station at (0,S,0).
def stationTime (b : Point → ℝ) (S a d : ℝ) :=
  ∫ t in a..d, Real.sqrt (1 - b (t, S • leg 1)^2)

def costConstant : ℝ := 2 * (1 + 512 * (Real.exp 1)^2)

private def sD (i : Fin 3) (f : Point → ℝ) (z : Point) : ℝ :=
  fderiv ℝ f z (0, leg i)

private def nD (b f : Point → ℝ) (z : Point) : ℝ :=
  fderiv ℝ f z (normalDir b z)

private def extr (u b : Point → ℝ) (i j : Fin 3) (z : Point) : ℝ :=
  (if i = j then nD b u z else 0) - u z *
    ((if j = 0 then sD i b z else 0) + (if i = 0 then sD j b z else 0)) / 2

section
variable {u b : Point → ℝ}

private theorem metric_n (hp : ∀ z, 0 < u z) (z v : Point) :
    metric u b z v (tetrad u b none z) = -v.1 / u z := by
  have hu := hp z
  simp [metric, tetrad, normalDir, smul_smul, mul_comm (u z) (b z)]
  field_simp

private theorem metric_s (hp : ∀ z, 0 < u z) (z v : Point) (i : Fin 3) :
    metric u b z v (tetrad u b (some i) z) =
      (v.2 i - b z * v.1 * (if i = 0 then 1 else 0)) / u z := by
  have hu := hp z
  simp [metric, tetrad, leg, real_inner_smul_right, EuclideanSpace.inner_single_right,
    PiLp.single_apply]
  field_simp

private theorem tetrad_deriv (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (a : Index) (z v : Point) :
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

private theorem bracket_skew (u b : Point → ℝ) (a c d : Index) (z : Point) :
    bracket u b a c d z = -bracket u b c a d z := by
  unfold bracket
  rw [VectorField.lieBracket_swap]
  simp only [metric, Prod.fst_neg, Prod.snd_neg, neg_mul, mul_neg, neg_smul, ← neg_sub',
    inner_neg_left]
  ring

private theorem conn_skew (u b : Point → ℝ) (a c d : Index) (z : Point) :
    conn u b a c d z = -conn u b a d c z := by
  unfold conn
  linarith only [bracket_skew u b a c d z, bracket_skew u b a d c z, bracket_skew u b c d a z]

private theorem bracket_nn (u b : Point → ℝ) (a : Index) (z : Point) :
    bracket u b none none a z = 0 := by
  linarith only [bracket_skew u b none none a z]

private theorem conn_ann (u b : Point → ℝ) (a : Index) (z : Point) :
    conn u b a none none z = 0 := by
  linarith only [conn_skew u b a none none z]

variable (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ z, 0 < u z)
include hu hb hp

private theorem bracket_nsn (i : Fin 3) (z : Point) :
    bracket u b none (some i) none z = sD i u z := by
  rw [bracket, metric_n hp, VectorField.lieBracket, tetrad_deriv hu hb,
    tetrad_deriv hu hb]
  simp only [tetrad, map_smul, smul_eq_mul]
  have hz := hp z
  simp [sD, normalDir, leg, eq_comm]
  field_simp

private theorem bracket_nss (i j : Fin 3) (z : Point) :
    bracket u b none (some i) (some j) z =
      (if i = j then nD b u z else 0) - (if j = 0 then u z * sD i b z else 0) := by
  rw [bracket, metric_s hp, VectorField.lieBracket, tetrad_deriv hu hb,
    tetrad_deriv hu hb]
  simp only [tetrad, map_smul, smul_eq_mul]
  have hz := hp z
  have hl (l m : Fin 3) : leg l m = if l = m then 1 else 0 := by
    simp [leg, PiLp.single_apply, eq_comm]
  simp only [sD, nD, normalDir, hl, Prod.fst_sub, Prod.snd_sub, Prod.smul_snd, Prod.smul_fst,
    Prod.fst_add, Prod.snd_add, smul_eq_mul, PiLp.sub_apply, PiLp.add_apply, PiLp.smul_apply,
    mul_zero, zero_add, mul_one, zero_sub, mul_ite, eq_comm (a := 0) (b := j)]
  split_ifs <;> field_simp <;> ring

private theorem bracket_ssn (i j : Fin 3) (z : Point) :
    bracket u b (some i) (some j) none z = 0 := by
  rw [bracket, metric_n hp, VectorField.lieBracket, tetrad_deriv hu hb,
    tetrad_deriv hu hb]
  simp only [tetrad, map_smul, smul_eq_mul]
  simp

private theorem bracket_sss (i j k : Fin 3) (z : Point) :
    bracket u b (some i) (some j) (some k) z =
      (if j = k then sD i u z else 0) - (if i = k then sD j u z else 0) := by
  rw [bracket, metric_s hp, VectorField.lieBracket, tetrad_deriv hu hb,
    tetrad_deriv hu hb]
  simp only [tetrad, map_smul, smul_eq_mul]
  have hz := hp z
  simp [sD, leg, PiLp.single_apply, eq_comm]
  split_ifs <;> field_simp <;> ring

private theorem conn_nns (i : Fin 3) (z : Point) :
    conn u b none none (some i) z = -sD i u z := by
  rw [conn, bracket_nn, bracket_nsn hu hb hp, bracket_skew u b (some i) none,
    bracket_nsn hu hb hp]
  ring

private theorem conn_nsn (i : Fin 3) (z : Point) :
    conn u b none (some i) none z = sD i u z := by
  rw [conn_skew, conn_nns hu hb hp, neg_neg]

private theorem conn_nss (i j : Fin 3) (z : Point) :
    conn u b none (some i) (some j) z = u z *
      ((if i = 0 then sD j b z else 0) - (if j = 0 then sD i b z else 0)) / 2 := by
  rw [conn, bracket_nss hu hb hp, bracket_ssn hu hb hp, bracket_skew u b (some j) none,
    bracket_nss hu hb hp]
  simp only [eq_comm]
  split_ifs <;> ring

private theorem conn_sns (i j : Fin 3) (z : Point) :
    conn u b (some i) none (some j) z = -extr u b i j z := by
  rw [conn, bracket_skew u b (some i) none, bracket_nss hu hb hp,
    bracket_nss hu hb hp, bracket_ssn hu hb hp, extr]
  simp only [eq_comm]
  split_ifs <;> ring

private theorem conn_ssn (i j : Fin 3) (z : Point) :
    conn u b (some i) (some j) none z = extr u b i j z := by
  rw [conn_skew, conn_sns hu hb hp, neg_neg]

private theorem conn_sss (i j k : Fin 3) (z : Point) :
    conn u b (some i) (some j) (some k) z =
      (if i = j then sD k u z else 0) - (if i = k then sD j u z else 0) := by
  rw [conn, bracket_sss hu hb hp, bracket_sss hu hb hp, bracket_sss hu hb hp]
  simp only [eq_comm]
  ring


-- Contract both middle curvature slots with the normal plus leg 2.
-- The two other legs give the whole trace by curvature skew-symmetry.
private def screen (u b : Point → ℝ) (i : Fin 3) (z : Point) : ℝ :=
  riemann u b (some i) none none (some i) z +
  riemann u b (some i) none (some 2) (some i) z +
  riemann u b (some i) (some 2) none (some i) z +
  riemann u b (some i) (some 2) (some 2) (some i) z

omit hu hb hp in
private theorem screen_trace (u b : Point → ℝ) (z : Point) :
    tensor u b none none z + tensor u b none (some 2) z +
    tensor u b (some 2) none z + tensor u b (some 2) (some 2) z =
    screen u b 0 z + screen u b 1 z := by
  have left (a c d : Index) : riemann u b a a c d z = 0 := by
    have h (k : Index) : bracket u b a a k z = 0 := by linarith [bracket_skew u b a a k z]
    simp [riemann, h]
  have right (a c d : Index) : riemann u b a c d d z = 0 := by
    have h (k : Index) : conn u b k d d = 0 := by
      funext w
      change conn u b k d d w = 0
      linarith [conn_skew u b k d d w]
    rw [riemann, h c, h a]
    have hD (i : Index) : D u b i 0 z = 0 := by simp [D]
    rw [hD, hD, sub_zero, zero_add]
    apply Finset.sum_eq_zero
    intro k _
    rw [h k, conn_skew u b c d k, conn_skew u b a d k]
    simp [mul_comm]
  have swap (a c : Index) :
      riemann u b a c c a z = riemann u b c a a c z := by
    have skew (d e f : Index) : D u b d (conn u b e f d) z = -D u b d (conn u b e d f) z := by
      have h : conn u b e f d = -conn u b e d f := funext (conn_skew u b e f d)
      rw [D, h, fderiv_neg, neg_apply, D]
    unfold riemann
    congr 1
    · rw [skew a c c, skew c a a]
      ring
    · apply Finset.sum_congr rfl
      intro k _
      rw [bracket_skew u b a c k, conn_skew u b k c a, conn_skew u b a k a,
        conn_skew u b c k a, conn_skew u b c k c, conn_skew u b a k c]
      ring

  simp [tensor, eta, eps]
  simp only [ricci, Fintype.sum_option, Fin.sum_univ_three, eps, left, right, screen]
  rw [swap none (some 2)]
  ring

private def screenProd (u b : Point → ℝ) (i : Fin 3) (c d : Index) (z : Point) :=
  ∑ k, eps k * (conn u b c d k z * conn u b (some i) k (some i) z -
    conn u b (some i) d k z * conn u b c k (some i) z -
    bracket u b (some i) c k z * conn u b k d (some i) z)

set_option maxHeartbeats 1300000 in
private theorem screen_prod (i : Fin 3) (hi : i ≠ 2) (z : Point) :
    screenProd u b i none none z + screenProd u b i none (some 2) z +
    screenProd u b i (some 2) none z + screenProd u b i (some 2) (some 2) z =
    (if i = 0 then u z * sD 0 b z * (nD b u z + sD 2 u z) - u z ^ 2 * sD 0 b z ^ 2 +
      u z ^ 2 * sD 1 b z ^ 2 / 4 else -(3 * u z ^ 2 * sD 1 b z ^ 2 / 4)) := by
  have flip (k : Index) := bracket_skew u b (some i) none k z
  simp only [screenProd, Fintype.sum_option, Fin.sum_univ_three, eps, flip,
    conn_ann, conn_nns hu hb hp, conn_nsn hu hb hp, conn_nss hu hb hp,
    conn_sns hu hb hp, conn_ssn hu hb hp, conn_sss hu hb hp,
    bracket_nsn hu hb hp, bracket_nss hu hb hp, bracket_ssn hu hb hp, bracket_sss hu hb hp, extr]
  fin_cases i
  · norm_num
    ring
  · norm_num
    ring
  · exact (hi rfl).elim

-- The derivative terms pair off before any connection derivatives are expanded.
private theorem screen_eq (i : Fin 3) (hi : i ≠ 2) (z : Point) :
    screen u b i z = u z * (fderiv ℝ (extr u b i i) z (transverse b z) +
      fderiv ℝ (sD 2 u) z (transverse b z)) +
    (if i = 0 then u z * sD 0 b z * (nD b u z + sD 2 u z) - u z ^ 2 * sD 0 b z ^ 2 +
      u z ^ 2 * sD 1 b z ^ 2 / 4 else -(3 * u z ^ 2 * sD 1 b z ^ 2 / 4)) := by
  have hnn : conn u b none none (some i) = -conn u b (some 2) (some 2) (some i) := by
    funext w
    simp [conn_nns hu hb hp, conn_sss hu hb hp, hi.symm]
  have hnz : conn u b none (some 2) (some i) = -conn u b (some 2) none (some i) := by
    funext w
    simp [conn_nss hu hb hp, conn_sns hu hb hp, extr, hi.symm, neg_div]
  have hin : conn u b (some i) none (some i) = -extr u b i i := funext (conn_sns hu hb hp i i)
  have hiz : conn u b (some i) (some 2) (some i) = -sD 2 u := by
    funext w
    simp [conn_sss hu hb hp, hi]
  rw [← screen_prod hu hb hp i hi]
  have unfoldR (c d : Index) : riemann u b (some i) c d (some i) z =
      D u b (some i) (conn u b c d (some i)) z - D u b c (conn u b (some i) d (some i)) z +
      screenProd u b i c d z := rfl
  simp only [screen, unfoldR, hnn, hnz, hin, hiz, D, tetrad, fderiv_neg, neg_apply,
    map_smul, smul_eq_mul, transverse, map_add]
  ring

end

private theorem sD_diff {f : Point → ℝ} (hf : ContDiff ℝ 2 f) (i : Fin 3) :
    Differentiable ℝ (sD i f) := by
  have hd : ContDiff ℝ 1 (fderiv ℝ f) := hf.fderiv_right (by norm_num)
  exact (hd.differentiable one_ne_zero).clm_apply (differentiable_const (0, leg i))

private theorem extr_diff {u b : Point → ℝ} (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b)
    (i : Fin 3) : Differentiable ℝ (extr u b i i) := by
  have hd : ContDiff ℝ 1 (fderiv ℝ u) := hu.fderiv_right (by norm_num)
  have hn : Differentiable ℝ (normalDir b) := (differentiable_const (1 : ℝ)).prodMk
    ((hb.differentiable (by decide)).smul (differentiable_const (leg 0)))
  have hnu : Differentiable ℝ (nD b u) := (hd.differentiable one_ne_zero).clm_apply hn
  have hs := sD_diff hb 0
  have hu' := hu.differentiable (by decide)
  unfold extr
  by_cases hi : i = 0 <;> simp [hi] <;> fun_prop

private theorem source_null {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (u b : Point → ℝ) (Y : Point → F) (K : F → F →ₗ[ℝ] F) (P : F → ℝ) (z : Point) :
    let s := frame u b Y K P
    source s none none z + source s none (some 2) z + source s (some 2) none z +
      source s (some 2) (some 2) z = u z ^ 2 * ‖K (Y z) (fderiv ℝ Y z (transverse b z))‖ ^ 2 := by
  intro s
  calc
    _ = ‖(s z).w + (s z).a 2‖ ^ 2 := by
      simp [source, Frame.mom, Frame.stress, norm_add_sq_real]
      ring
    _ = _ := by
      simp only [s, frame, transverse, map_add, ← smul_add, norm_smul, Real.norm_eq_abs,
        mul_pow, sq_abs]

theorem coupled_ray_data {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    {u b : Point → ℝ} {Y : Point → F} {K : F → F →ₗ[ℝ] F} {P U : F → ℝ}
    {C l r : ℝ} (h : Coupled u b Y K P U C l r) {γ : ℝ → Point} (hγ : Ray b γ l r) :
    ContinuousOn (fun t => wall b (γ t)) (Icc l r) ∧
    ∃ p : ℝ → ℝ, ∀ t ∈ Icc l r, ∃ q k Z : ℝ,
      p t = 2*q-k ∧ |q| ≤ C*Z ∧ k^2 ≤ wall b (γ t) ∧
      HasDerivAt p (wall b (γ t) + Z^2 - 2*q^2) t := by
  have hd := h.hu.differentiable (by decide)
  have hs := sD_diff h.hu 2
  have he := extr_diff h.hu h.hb
  constructor
  · have hw : Continuous (wall b) := ((sD_diff h.hb 0).continuous.pow 2).add
      (((sD_diff h.hb 1).continuous.pow 2).div_const 2)
    exact hw.comp_continuousOn (fun t ht => (hγ t ht).2.continuousAt.continuousWithinAt)
  -- Keep the trace in the numerator so its derivative matches screen_eq directly.
  refine ⟨fun t => (extr u b 0 0 (γ t) + extr u b 1 1 (γ t) + 2 * sD 2 u (γ t)) / u (γ t), ?_⟩
  intro t ht
  obtain ⟨htime, hvel⟩ := hγ t ht
  let z := γ t
  let v := transverse b z
  have hz : z.1 ∈ Icc l r := htime.symm ▸ ht
  have hu := h.positive z
  have hv : fderiv ℝ u z v = nD b u z + sD 2 u z := map_add _ _ _
  refine ⟨fderiv ℝ u z v / u z, sD 0 b z, ‖K (Y z) (fderiv ℝ Y z v)‖, ?_, ?_, ?_, ?_⟩
  · rw [hv]
    change (extr u b 0 0 z + extr u b 1 1 z + 2 * sD 2 u z) / u z = _
    norm_num [extr]
    field_simp
    ring
  · have hchain : fderiv ℝ u z v = fderiv ℝ U (Y z) (fderiv ℝ Y z v) := by
      have hc : u = U ∘ Y := funext h.coupling
      rw [hc, fderiv_comp z (h.hU.differentiable one_ne_zero _) (h.hy.differentiable one_ne_zero _)]
      rfl
    rw [hchain, abs_div, abs_of_pos hu, div_le_iff₀ hu]
    exact (h.bound z hz _).trans_eq (by ring)
  · exact le_add_of_nonneg_right (div_nonneg (sq_nonneg _) (by norm_num))
  · have heq := screen_trace u b z
    have hEin (a c : Index) : tensor u b a c z = source (frame u b Y K P) a c z :=
      h.einstein z.1 hz z.2 a c
    simp only [hEin, source_null] at heq
    rw [screen_eq h.hu h.hb h.positive 0 (by decide),
      screen_eq h.hu h.hb h.positive 1 (by decide)] at heq
    norm_num only [ite_true, show (1 : Fin 3) ≠ 0 by decide, ite_false] at heq
    have along (f : Point → ℝ) (hf : Differentiable ℝ f) :
        HasDerivAt (f ∘ γ) (fderiv ℝ f z v) t := (hf z).hasFDerivAt.comp_hasDerivAt t hvel
    have hp := (((along _ (he 0)).add (along _ (he 1))).add
      ((along _ hs).const_mul 2)).div (along _ hd) hu.ne'
    convert hp using 1
    · rfl
    change (sD 0 b z ^ 2 + sD 1 b z ^ 2 / 2) + ‖K (Y z) (fderiv ℝ Y z v)‖ ^ 2 -
        2 * (fderiv ℝ u z v / u z) ^ 2 =
      ((fderiv ℝ (extr u b 0 0) z v + fderiv ℝ (extr u b 1 1) z v + 2 * fderiv ℝ (sD 2 u) z v) * u z -
        (extr u b 0 0 z + extr u b 1 1 z + 2 * sD 2 u z) * fderiv ℝ u z v) / u z ^ 2
    rw [hv]
    norm_num [extr]
    field_simp
    unfold v
    linear_combination 2 * heq

private theorem ray_barrier_nonneg {C q k Z w : ℝ}
    (hq : |q| ≤ C*Z) (hk : k^2 ≤ w) (hδ : 0 < 1 - 2*C^2) (s : ℝ) :
    0 ≤ (1 - 2*C^2) * (2*s*(2*q-k) + s^2*(w + Z^2 - 2*q^2)) + (1 + 2*C^2) := by
  let δ := 1 - 2*C^2
  have hq2 : q^2 ≤ (C*Z)^2 := sq_le_sq.mpr (hq.trans (le_abs_self _))
  have hsq : - (s*q) ≤ |s| * (C*Z) := by
    exact (neg_le_abs _).trans (by rw [abs_mul]; gcongr)
  have hδ' : 0 ≤ δ := hδ.le
  have hs : 0 ≤ δ^2 * s^2 * Z^2 + 4*δ*s*q + 4*C^2 := by
    have h := sq_nonneg (δ * |s| * Z - 2*C)
    rw [sub_sq, mul_pow, mul_pow, sq_abs] at h
    linarith only [h, mul_le_mul_of_nonneg_left hsq hδ']
  change 0 ≤ δ * (2*s*(2*q-k) + s^2*(w + Z^2 - 2*q^2)) + (1 + 2*C^2)
  have h₁ := mul_nonneg hδ' (sq_nonneg (s*k - 1))
  have h₂ := mul_le_mul_of_nonneg_left hk (mul_nonneg hδ' (sq_nonneg s))
  have h₃ := mul_le_mul_of_nonneg_left hq2 (mul_nonneg hδ' (sq_nonneg s))
  dsimp [δ] at hs h₁ h₂ h₃ ⊢
  linarith only [hs, h₁, h₂, h₃]

private theorem ray_barrier_strict {x y a δ β : ℝ} {p : ℝ → ℝ}
    (hxy : x < y) (ha : a ∈ Icc x y) (hβ : 0 < β)
    (hp : ∀ t ∈ Icc x y, DifferentiableAt ℝ p t)
    (hb : ∀ t ∈ Icc x y, ∀ s : ℝ, 0 ≤ δ * (2*s*p t + s^2*deriv p t) + β) :
    δ*((x-a)^2*p x) + β*(x-a) < δ*((y-a)^2*p y) + β*(y-a) := by
  let f := fun t => δ*((t-a)^2*p t) + β*(t-a)
  have hf (t) (ht : t ∈ Icc x y) :
      HasDerivAt f (δ * (2*(t-a)*p t + (t-a)^2*deriv p t) + β) t := by
    have hs := (hasDerivAt_id' t).sub_const a
    convert ((((hs.pow 2).mul (hp t ht).hasDerivAt).const_mul δ).add (hs.const_mul β)) using 1
    simp
  have hdiff : DifferentiableOn ℝ f (Icc x y) := fun t ht =>
    (hf t ht).differentiableAt.differentiableWithinAt
  have hmono : MonotoneOn f (Icc x y) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc x y) hdiff.continuousOn (hdiff.mono interior_subset)
    intro t ht
    rw [(hf t (interior_subset ht)).deriv]
    exact hb t (interior_subset ht) _
  change f x < f y
  by_contra! hle
  have hc : HasDerivWithinAt f 0 (Icc x y) a := by
    have heq (t) (ht : t ∈ Icc x y) : f t = f x :=
      le_antisymm ((hmono ht (right_mem_Icc.mpr hxy.le) ht.2).trans hle)
        (hmono (left_mem_Icc.mpr hxy.le) ht ht.1)
    exact (hasDerivAt_const a (f x)).hasDerivWithinAt.congr heq (heq a ha)
  have hu := uniqueDiffOn_Icc hxy a ha
  have hz := (hc.derivWithin hu).symm.trans ((hf a ha).hasDerivWithinAt.derivWithin hu)
  exact hβ.ne (by simpa using hz)

theorem finite_ray_bound {l m n r C : ℝ} (hC : 0 ≤ C) (hl : l < m) (hm : m < n) (hr : n < r)
    {W : ℝ → ℝ} (hw : ContinuousOn W (Icc l r))
    (hd : ∃ p : ℝ → ℝ, ∀ t ∈ Icc l r, ∃ q k Z : ℝ,
      p t = 2*q-k ∧ |q| ≤ C*Z ∧ k^2 ≤ W t ∧ HasDerivAt p (W t + Z^2 - 2*q^2) t) :
    let G := ∫ t in m..n, W t
    let E := 1 / (m-l) + 1 / (r-n)
    0 ≤ G ∧ 0 < E ∧ (G-E) / (2 * (G+E)) < C^2 := by
  obtain ⟨p, hp⟩ := hd
  intro G E
  have hsub : Icc m n ⊆ Icc l r := Icc_subset_Icc hl.le hr.le
  have hG : 0 ≤ G := by
    apply intervalIntegral.integral_nonneg hm.le
    intro t ht
    obtain ⟨_, k, _, _, _, hk, _⟩ := hp t (hsub ht)
    exact (sq_nonneg k).trans hk
  have hml := sub_pos.mpr hl
  have hrn := sub_pos.mpr hr
  have hE : 0 < E := add_pos (one_div_pos.mpr hml) (one_div_pos.mpr hrn)
  refine ⟨hG, hE, (div_lt_iff₀ (mul_pos zero_lt_two (add_pos_of_nonneg_of_pos hG hE))).mpr ?_⟩
  let δ := 1 - 2*C^2
  let β := 1 + 2*C^2
  have hβ : 0 < β := add_pos_of_pos_of_nonneg zero_lt_one (mul_nonneg zero_le_two (pow_nonneg hC 2))
  suffices h : δ*G < β*E by
    dsimp [δ, β] at h
    linarith only [h]
  by_cases hδ : 0 < δ
  · have hdiff (t) (ht : t ∈ Icc l r) : DifferentiableAt ℝ p t := by
      obtain ⟨_, _, _, _, _, _, hd⟩ := hp t ht
      exact hd.differentiableAt
    have hbar (t) (ht : t ∈ Icc l r) (s : ℝ) :
        0 ≤ δ * (2*s*p t + s^2*deriv p t) + β := by
      obtain ⟨q, k, Z, he, hq, hk, hd⟩ := hp t ht
      rw [he, hd.deriv]
      exact ray_barrier_nonneg hq hk hδ s
    have hcost : G ≤ p n - p m := by
      apply intervalIntegral.integral_le_sub_of_hasDeriv_right_of_le (g' := deriv p) hm.le
        (fun t ht => (hdiff t (hsub ht)).continuousAt.continuousWithinAt)
        (fun t ht => (hdiff t (hsub (Ioo_subset_Icc_self ht))).hasDerivAt.hasDerivWithinAt)
        ((hw.mono hsub).integrableOn_Icc)
      intro t ht
      obtain ⟨q, _, Z, _, hq, _, hd⟩ := hp t (hsub (Ioo_subset_Icc_self ht))
      rw [hd.deriv]
      have hq2 : q^2 ≤ (C*Z)^2 := sq_le_sq.mpr (hq.trans (le_abs_self _))
      have hz := mul_nonneg hδ.le (sq_nonneg Z)
      dsimp [δ] at hz
      linarith only [hq2, hz]
    have hleft : -(δ*p m) < β * (1 / (m-l)) := by
      have h₁ : Icc l m ⊆ Icc l r := Icc_subset_Icc le_rfl (hm.trans hr).le
      have h := ray_barrier_strict hl (left_mem_Icc.mpr hl.le) hβ
        (fun t ht => hdiff t (h₁ ht)) (fun t ht => hbar t (h₁ ht))
      simp at h
      rw [← mul_div_assoc, lt_div_iff₀ hml]
      apply lt_of_mul_lt_mul_right _ hml.le
      linarith only [h]
    have hright : δ*p n < β * (1 / (r-n)) := by
      have h₂ : Icc n r ⊆ Icc l r := Icc_subset_Icc (hl.trans hm).le le_rfl
      have h := ray_barrier_strict hr (right_mem_Icc.mpr hr.le) hβ
        (fun t ht => hdiff t (h₂ ht)) (fun t ht => hbar t (h₂ ht))
      simp at h
      rw [← mul_div_assoc, lt_div_iff₀ hrn]
      apply lt_of_mul_lt_mul_right _ hrn.le
      linarith only [h]
    dsimp [E]
    linarith only [hleft, hright, mul_le_mul_of_nonneg_left hcost hδ.le]
  · exact lt_of_le_of_lt (mul_nonpos_of_nonpos_of_nonneg (not_lt.mp hδ) hG) (mul_pos hβ hE)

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


private def grazingPoint (t x y z : ℝ) : Point :=
  (t, x • leg 0 + y • leg 1 + z • leg 2)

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

open Real in
private theorem grazingRadius {σ R : ℝ} (hσ : 0 < σ) :
    ∃ y : ℝ, 0 < y ∧ 1/2 ≤ σ*y ∧ sinh (σ*y) = cosh (σ*R) := by
  let y := arsinh (cosh (σ*R)) / σ
  have he : sinh (σ*y) = cosh (σ*R) := by
    rw [show σ*y = arsinh (cosh (σ*R)) from mul_div_cancel₀ _ hσ.ne',sinh_arsinh]
  have hh : exp (1/2) ≤ 2 := by
    have h : exp (1/2) * exp (1/2) = exp 1 := by rw [← exp_add]; norm_num
    nlinarith [exp_one_lt_d9]
  have hm : sinh (1/2) ≤ sinh (σ*y) := by
    rw [he,sinh_eq]
    linarith [exp_pos (-(1/2)),one_le_cosh (σ*R)]
  exact ⟨y,div_pos (arsinh_pos_iff.mpr (cosh_pos _)) hσ,sinh_strictMono.le_iff_le.mp hm,he⟩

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
    (σ*v/(8*exp 1))^2/2 ≤ wall b (grazingPoint t x y z) := by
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
  unfold wall
  have hsq := pow_le_pow_left₀ (by positivity) hl 2
  rw [neg_sq] at hsq
  exact le_add_of_nonneg_of_le (sq_nonneg _) (by linarith)

private theorem grazingRay {b : Point → ℝ} {V X : ℝ → ℝ} {σ R v l r c : ℝ}
    (hb : ContDiff ℝ 2 b) (hσ : 0 < σ) (hR : 0 < R) (hshift : b = tanhWall σ R V X)
    (hv : 1 < v) (hX : ∀ t, HasDerivAt X (V t) t) (hm : ∀ t, |V t| ≤ 2*v)
    (hc : c ∈ Icc l r) (y : ℝ) :
    ∃ x : ℝ → ℝ, Ray b (fun t => grazingPoint t (x t) y (t-c)) l r ∧
      ∀ m n, Icc m n ⊆ Icc l r → c ∈ Icc m n → (∀ t ∈ Icc m n, v/2 ≤ V t ∧ V t ≤ v) →
      ∀ t ∈ Icc m n, |x t - X t| ≤ v * |t-c| := by
  have hb' : ∀ p, ‖b p‖ ≤ 2*v := fun p => by
    rw [Real.norm_eq_abs]
    exact (grazingMag hσ hR hshift p).1.trans (hm p.1)
  obtain ⟨x,hx,hd⟩ := grazingODE hb ⟨_,hb'⟩ hc y (X c)
  let γ := fun t => grazingPoint t (x t) y (t-c)
  refine ⟨x,?_,?_⟩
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

private theorem grazingWindow {l r H a : ℝ} (hH : 1 < H) (hl : l ≤ 1/2) (hr : H ≤ r)
    (ha : 0 < a) (hlarge : 2 < a*H) :
    let c := (H + 1/2)/2
    let h := 1/(2*a)
    let m := c-h
    let n := c+h
    1/2 < m ∧ m < n ∧ n < H ∧
      (a*H-2)*(1/(m-l)+1/(r-n)) ≤ 8*a := by
  let c := (H + 1/2)/2
  let h := 1/(2*a)
  have hh : 0 < h := by unfold h; positivity
  have he : a*h = 1/2 := by unfold h; field_simp
  have hm : 1/2 < c-h := by
    apply lt_of_mul_lt_mul_left _ ha.le
    unfold c
    nlinarith
  have hn : c+h < H := by unfold c at *; linarith
  refine ⟨hm,by linarith,hn,?_⟩
  change (a*H-2)*(1/(c-h-l)+1/(r-(c+h))) ≤ 8*a
  rw [mul_add,← mul_div_assoc,← mul_div_assoc,mul_one]
  calc
    _ ≤ 4*a + 4*a := by
      apply add_le_add
      · apply (div_le_iff₀ (by linarith : 0 < c-h-l)).mpr
        unfold c
        nlinarith
      · apply (div_le_iff₀ (by linarith : 0 < r-(c+h))).mpr
        unfold c
        nlinarith
    _ = _ := by ring

private theorem grazingIntegral {b : Point → ℝ} {γ : ℝ → Point} {a l m n r : ℝ}
    (hb : ContDiff ℝ 2 b) (hγ : Ray b γ l r) (ha : 0 < a) (hmn : m < n)
    (hs : Icc m n ⊆ Icc l r) (hlen : n-m = 1/a)
    (hw : ∀ t ∈ Icc m n, (a/(8*Real.exp 1))^2/2 ≤ wall b (γ t)) :
    8*a ≤ 1024*(Real.exp 1)^2*(∫ t in m..n, wall b (γ t)) := by
  have hc : ContinuousOn γ (Icc m n) := fun t ht =>
    (hγ t (hs ht)).2.continuousAt.continuousWithinAt
  have hf := hb.continuous_fderiv (by norm_num)
  have hd : Continuous (wall b) := by unfold wall; fun_prop
  have hi : IntervalIntegrable (fun t => wall b (γ t)) volume m n := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le hmn.le]
    exact hd.comp_continuousOn hc
  have h := intervalIntegral.integral_mono_on hmn.le intervalIntegrable_const hi hw
  rw [intervalIntegral.integral_const,smul_eq_mul,hlen] at h
  calc
    _ = 1024*(Real.exp 1)^2 * (1/a * ((a/(8*Real.exp 1))^2/2)) := by field_simp; ring
    _ ≤ _ := mul_le_mul_of_nonneg_left h (by positivity)

theorem station_grazing {b : Point → ℝ} {l r : ℝ} {V X : ℝ → ℝ} {σ R v H S : ℝ}
    (hb : ContDiff ℝ 2 b) (hσ : 0 < σ) (hR : 0 < R) (hv : 1 < v) (hH : 1 < H) (hS : 0 < S)
    (hl : l ≤ 1/2) (hr : H ≤ r) (hX : ∀ t, HasDerivAt X (V t) t)
    (hV : ∀ t, V t = v * (pulse H t - pulse H (t-((H+1)+4*S))))
    (hshift : b = tanhWall σ R V X) (hlarge : 2 < σ*(v*H)) :
    ∃ (γ : ℝ → Point) (m n : ℝ), l < m ∧ m < n ∧ n < r ∧ Ray b γ l r ∧
      let G := ∫ t in m..n, wall b (γ t)
      let E := 1 / (m-l) + 1 / (r-n)
      (σ*(v*H)-2)*E ≤ 1024*(Real.exp 1)^2*G := by
  have hv' : 0 < v := by linarith
  have ha := mul_pos hσ hv'
  rw [← mul_assoc] at hlarge
  let c := (H + 1/2)/2
  let h := 1/(2*(σ*v))
  let m := c-h
  let n := c+h
  have hh : 0 < h := by unfold h; positivity
  obtain ⟨hm,hmn,hn,hE⟩ : 1/2 < m ∧ m < n ∧ n < H ∧
      (σ*v*H-2)*(1/(m-l)+1/(r-n)) ≤ 8*(σ*v) := grazingWindow hH hl hr ha hlarge
  have hlm := hl.trans_lt hm
  have hnr := hn.trans_le hr
  have hs : Icc m n ⊆ Icc l r := Icc_subset_Icc hlm.le hnr.le
  have hc : c ∈ Icc m n := by unfold m n; constructor <;> linarith
  obtain ⟨hM,hvel⟩ := grazingPulse hv hH hS hV
  have hvn : ∀ t ∈ Icc m n, v/2 ≤ V t ∧ V t ≤ v :=
    fun t ht => hvel t (Icc_subset_Icc hm.le hn.le ht)
  obtain ⟨y,hy,hy',hu⟩ := grazingRadius (R := R) hσ
  obtain ⟨x,hγ,hbound⟩ := grazingRay hb hσ hR hshift hv hX hM (hs hc) y
  refine ⟨fun t => grazingPoint t (x t) y (t-c),m,n,hlm,hmn,hnr,hγ,?_⟩
  rw [← mul_assoc σ v H]
  apply hE.trans
  apply grazingIntegral hb hγ ha hmn hs
  · unfold n m h
    ring
  intro t ht
  have ht' : |t-c| ≤ h := by
    rw [abs_le]
    unfold m n at ht
    constructor <;> linarith [ht.1,ht.2]
  have hh' : σ * (v*h) = 1/2 := by unfold h; field_simp
  apply grazingWall hb hσ hR hshift hv (hvn t ht).1 hy hy' hu
  · rw [← hh']
    exact mul_le_mul_of_nonneg_left ((hbound m n hs hc hvn t ht).trans
      (mul_le_mul_of_nonneg_left ht' hv'.le)) hσ.le
  · rw [← hh']
    exact mul_le_mul_of_nonneg_left (ht'.trans (le_mul_of_one_le_left hh.le hv.le)) hσ.le

open Real in
-- (d) CouplingFormal: station clock; combine (a),(b) for every ray, then (c)
-- and this lemma to prove the unchanged root finite_coupling_cost in Main.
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

private theorem price_distance {C D : ℝ} (hd : 0 < D)
    (hlarge : 2 < D → ∃ G E : ℝ, 0 ≤ G ∧ 0 < E ∧ (G-E)/(2*(G+E)) < C^2 ∧
      (D-2)*E ≤ 1024*(Real.exp 1)^2*G) :
    (1-2*C^2)*D < (1+2*C^2)*costConstant := by
  have hcost : 2 < costConstant := by
    unfold costConstant
    linarith [sq_pos_of_pos (Real.exp_pos 1)]
  have hpos : 0 < costConstant := by linarith
  by_cases hs : 0 < 1-2*C^2
  · by_cases hh : 2 < D
    · obtain ⟨G,E,hG,hE,hCG,hGE⟩ := hlarge hh
      have hCE : (1-2*C^2)*G < (1+2*C^2)*E := by
        linarith only [(div_lt_iff₀ (by positivity)).mp hCG]
      have ha : (1-2*C^2)*(D-2) < 1024*(Real.exp 1)^2*(1+2*C^2) := by
        apply lt_of_mul_lt_mul_right _ hE.le
        calc
          _ = (1-2*C^2)*((D-2)*E) := mul_assoc _ _ _
          _ ≤ (1-2*C^2)*(1024*(Real.exp 1)^2*G) := mul_le_mul_of_nonneg_left hGE hs.le
          _ = 1024*(Real.exp 1)^2*((1-2*C^2)*G) := by ring
          _ < 1024*(Real.exp 1)^2*((1+2*C^2)*E) := mul_lt_mul_of_pos_left hCE (by positivity)
          _ = _ := (mul_assoc _ _ _).symm
      unfold costConstant
      linarith only [ha,sq_nonneg C]
    · nlinarith only [hh,hcost,mul_nonneg (sq_nonneg C) hd.le,
        mul_nonneg (sq_nonneg C) hpos.le]
  · exact lt_of_le_of_lt (mul_nonpos_of_nonpos_of_nonneg (le_of_not_gt hs) hd.le) (by positivity)

-- The second conclusion uses only the outbound slab of the signed station program.
-- It does not assume a grazing ray, a curvature formula or a shear estimate.
theorem finite_coupling_cost
    {u b : Point → ℝ} {Y : Point → F} {K : F → F →ₗ[ℝ] F} {P U : F → ℝ}
    {C l r : ℝ} (h : Coupled u b Y K P U C l r) :
    (∀ (γ : ℝ → Point) (m n : ℝ), l < m → m < n → n < r → Ray b γ l r →
      let G := ∫ t in m..n, wall b (γ t)
      let E := 1 / (m-l) + 1 / (r-n)
      (G-E) / (2 * (G+E)) < C^2) ∧
    ∀ (V X : ℝ → ℝ) (σ R v H S : ℝ), 0 < σ → 0 < R → 1 < v → 1 < H → 0 < S →
      l ≤ 1/2 → H ≤ r → (∀ t, HasDerivAt X (V t) t) →
      (∀ t, V t = v * (pulse H t - pulse H (t-((H+1)+4*S)))) →
      b = tanhWall σ R V X →
      let d := v*H
      let f := ((H+1)+4*S)+(H+1)
      (σ*d - costConstant) / (2 * (σ*d + costConstant)) < C^2 ∧
      stationTime b S (-2*S-2*d) (-2*S) = 2*d ∧
      ((∀ t ∈ Icc (-2*S) (f+2*S), |b (t, S • leg 1)| ≤ 1/2) →
        (1-2*C^2)*σ / ((1+2*C^2)*costConstant) <
          stationTime b S (-2*S) (f+2*S) / stationTime b S (-2*S-2*d) (-2*S)) ∧
      ((∀ x t : ℝ, |b (t, x • leg 0 + S • leg 1)| ≤ 1/2) →
        let ρ := stationTime b S (-2*S) (f+2*S) / stationTime b S (-2*S-2*d) (-2*S)
        1 < σ*d*ρ ∧ (1-costConstant*ρ) / (2*(1+costConstant*ρ)) < C^2) := by
  have bound := fun (γ : ℝ → Point) (m n : ℝ) (hl : l < m) (hm : m < n) (hr : n < r)
      (hγ : Ray b γ l r) => finite_ray_bound h.nonneg hl hm hr
        (coupled_ray_data h hγ).1 (coupled_ray_data h hγ).2
  refine ⟨fun γ m n hl hm hr hγ => (bound γ m n hl hm hr hγ).2.2, ?_⟩
  intro V X σ R v H S hσ hR hv hH hS hl hr hX hV hshift
  let d := v*H
  let f := ((H+1)+4*S)+(H+1)
  let τ := stationTime b S (-2*S) (f+2*S)
  have hd : 0 < d := mul_pos (by linarith) (by linarith)
  have hp : 0 < costConstant := by unfold costConstant; positivity
  have hprice : (1-2*C^2)*(σ*d) < (1+2*C^2)*costConstant := by
    apply price_distance (by positivity)
    intro hlarge
    obtain ⟨γ,m,n,ha,hb,hc,hγ,hG⟩ := station_grazing h.hb hσ hR hv hH hS hl hr hX hV hshift hlarge
    obtain ⟨hg,he,hcg⟩ := bound γ m n ha hb hc hγ
    exact ⟨_,_,hg,he,hcg,hG⟩
  have hc : (σ*d - costConstant) / (2 * (σ*d + costConstant)) < C^2 := by
    rw [div_lt_iff₀ (by positivity)]
    linarith only [hprice]
  obtain ⟨hcal,ht,hwide⟩ := station_clock h.hb hσ hR hv hH hS hV hshift
  refine ⟨hc, hcal, ?_, ?_⟩
  · intro hweak
    have ht2 : 2 < τ := lt_trans (by linarith : 2 < 2+4*S) (ht hweak)
    change _ < τ / stationTime b S (-2*S-2*d) (-2*S)
    rw [hcal, div_lt_div_iff₀ (by positivity) (by positivity)]
    linarith only [hprice,mul_lt_mul_of_pos_right ht2
      (show 0 < (1+2*C^2)*costConstant by positivity)]
  · intro hweak
    have htime : 2+4*S < τ := ht fun t _ => by simpa using hweak 0 t
    have hστ : 2 < σ*τ := by
      linarith only [hwide hweak, hσ, mul_lt_mul_of_pos_left htime hσ]
    have hτ : 0 < τ := by linarith
    have hρ : 0 < τ/(2*d) := by positivity
    have hrho : 1 < σ*d*(τ/(2*d)) := by
      rw [← mul_div_assoc, lt_div_iff₀ (by positivity)]
      linarith only [mul_lt_mul_of_pos_right hστ hd]
    dsimp only
    rw [hcal]
    refine ⟨hrho, lt_trans ?_ hc⟩
    change (1-costConstant*(τ/(2*d))) / (2*(1+costConstant*(τ/(2*d)))) < _
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]
    linarith only [mul_lt_mul_of_pos_left hrho hp]

end Flow
end Slice
end
