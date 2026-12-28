import Mathlib
open Filter Set MeasureTheory Topology
noncomputable section
namespace Slice
abbrev E := EuclideanSpace ℝ (Fin 3)

namespace Flow
open scoped ContDiff

def leg (i : Fin 3) : E := EuclideanSpace.single i 1

def normalDir (b : ℝ × E → ℝ) (z : ℝ × E) : ℝ × E := (1, b z • leg 0)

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

-- K = ∂t + b∂x + ∂z. For g=metric u b the vector u² K is the
-- negative gradient of t−z. The parameter s below is affine, not coordinate time.
def FullRay (u b : Point → ℝ) (γ : ℝ → Point) : Prop :=
  ∀ s, HasDerivAt γ (u (γ s)^2 • transverse b (γ s)) s

-- In the g-orthonormal tetrad, u² K = u (e_none + e_(some 2)).
def affineRicci (u b : Point → ℝ) (γ : ℝ → Point) (s : ℝ) : ℝ :=
  let p := γ s
  u p ^ 2 * (ricci u b none none p + ricci u b none (some 2) p +
    ricci u b (some 2) none p + ricci u b (some 2) (some 2) p)

def phase (p : Point) := p.1 - p.2 2

-- Euler–Lagrange equation for g(v,v)/2. The derivative on the right
-- varies only the base event, holding the tangent v = γ′(s) fixed.
def NullGeodesic (u b : Point → ℝ) (γ : ℝ → Point) : Prop :=
  ContDiff ℝ 2 γ ∧
  ∀ s, let v := deriv γ s
    0 < v.1 ∧ metric u b (γ s) v v = 0 ∧
      ∀ D : Point, HasDerivAt (fun r => metric u b (γ r) (deriv γ r) D)
        (fderiv ℝ (fun p => metric u b p v v) (γ s) D / 2) s

def Achronal (u b : Point → ℝ) (γ : ℝ → Point) : Prop :=
  ∀ (c : ℝ → Point) (a d : ℝ), a < d → AbsolutelyContinuousOnInterval c a d →
    (∀ᵐ t ∂volume.restrict (Ioc a d), ∃ v : Point, HasDerivAt c v t ∧
      0 < v.1 ∧ metric u b (c t) v v < 0) →
    c a ∈ range γ → c d ∈ range γ → False

def AffineNullLine (u b : Point → ℝ) (γ : ℝ → Point) : Prop :=
  NullGeodesic u b γ ∧ (∀ s, phase (γ s) = phase (γ 0)) ∧ Achronal u b γ

def tentIntegral (r : ℝ → ℝ) (T : ℝ) : ℝ :=
  ∫ s in (-T)..T, (1 - |s| / T)^2 * r s

def rawIntegral (r : ℝ → ℝ) (T : ℝ) : ℝ := ∫ s in (-T)..T, r s

-- Nonnegative limsup for the squared tents OR nonnegative liminf for raw
-- centered integrals. No improper integral or finite limiting value is assumed.
def Averaged (r : ℝ → ℝ) : Prop :=
  (∀ δ : ℝ, 0 < δ → ∃ᶠ T in atTop, -δ ≤ tentIntegral r T) ∨
  (∀ δ : ℝ, 0 < δ → ∀ᶠ T in atTop, -δ ≤ rawIntegral r T)

def Deficit (r : ℝ → ℝ) : Prop :=
  ∃ δ : ℝ, 0 < δ ∧ (∀ᶠ T in atTop, tentIntegral r T < -δ) ∧
    (∃ᶠ T in atTop, rawIntegral r T < -δ)

def CompleteANEC (u b : Point → ℝ) : Prop :=
  ∀ p : Point, ∃ γ : ℝ → Point, γ 0 = p ∧ FullRay u b γ ∧ Averaged (affineRicci u b γ)

def RigidAt (u b : Point → ℝ) (p : Point) : Prop :=
  fderiv ℝ b p (0,leg 0) = 0 ∧ fderiv ℝ b p (0,leg 1) = 0 ∧
    fderiv ℝ u p (transverse b p) = 0

-- Arbitrary affine velocity, not its direction divided by coordinate speed.
-- The sign eps raises the corresponding index in the orthonormal frame.
def ricciAt (u b : Point → ℝ) (p v : Point) : ℝ :=
  let c := fun a => eps a * metric u b p v (tetrad u b a p)
  ∑ a, ∑ d, c a * c d * ricci u b a d p

-- All future null initial data admit an affine geodesic on the whole real line.
-- Averaging is required only on achronal lines. There is no special-ray input.
def CompleteNullANEC (u b : Point → ℝ) : Prop :=
  (∀ p v : Point, 0 < v.1 → metric u b p v v = 0 →
    ∃ γ : ℝ → Point, γ 0 = p ∧ deriv γ 0 = v ∧ NullGeodesic u b γ) ∧
  (∀ γ : ℝ → Point, NullGeodesic u b γ → Achronal u b γ →
    Averaged (fun s => ricciAt u b (γ s) (deriv γ s)))

def translated (b : Point → ℝ) (p : Point) : Point :=
  (p.1, p.2 - (∫ t in (0 : ℝ)..p.1, b (t,0)) • leg 0)

private def sD (i : Fin 3) (f : Point → ℝ) (z : Point) : ℝ :=
  fderiv ℝ f z (0, leg i)

private def grB (u b : Point → ℝ) (γ : ℝ → Point) (s : ℝ) : ℝ :=
  let p := γ s
  u p * (fderiv ℝ u p (transverse b p) - u p * sD 0 b p / 2)

private def grC (u b : Point → ℝ) (γ : ℝ → Point) (s : ℝ) : ℝ :=
  let p := γ s
  u p ^ 4 * (sD 0 b p ^ 2 + sD 1 b p ^ 2) / 2

private def grEnergy (B C : ℝ → ℝ) (s : ℝ) := 2 * (B s)^2 + C s

private structure GRData (r B C : ℝ → ℝ) : Prop where
  cr : Continuous r
  cB : Continuous B
  cC : Continuous C
  nonneg : ∀ s, 0 ≤ C s
  ode : ∀ s, HasDerivAt B ((r s + grEnergy B C s)/2) s
private def grAxis (b : Point → ℝ) (i : Fin 3) : Prop :=
  i = 0 → (∀ p : Point, b p = b (p.1,0)) ∧ ∀ p j, sD j b p = 0

private def grK (b : Point → ℝ) (i : Fin 3) (ε : ℝ) (p : Point) : Point :=
  normalDir b p + (0, ε • leg i)

private def grRay (u b : Point → ℝ) (i : Fin 3) (ε : ℝ) (γ : ℝ → Point) : Prop :=
  ∀ s, HasDerivAt γ (u (γ s)^2 • grK b i ε (γ s)) s

private def grJ (i : Fin 3) : Fin 3 := if i = 1 then 2 else 1
private def grI (i : Fin 3) : Fin 3 := if i = 0 then 2 else 0

private def grOpt (u b : Point → ℝ) (i : Fin 3) (ε : ℝ) (p : Point) : ℝ :=
  fderiv ℝ u p (grK b i ε p) - u p * sD 0 b p / 2

private def grRayB (u b : Point → ℝ) (i : Fin 3) (ε : ℝ) (γ : ℝ → Point) (s : ℝ) :=
  u (γ s) * grOpt u b i ε (γ s)

private def grRayC (u b : Point → ℝ) (i : Fin 3) (γ : ℝ → Point) (s : ℝ) :=
  let p := γ s
  u p ^ 4 * (sD 0 b p ^ 2 + sD (grJ i) b p ^ 2) / 2

private def grRic (u b : Point → ℝ) (i : Fin 3) (ε : ℝ) (p : Point) :=
  ricci u b none none p + ε * ricci u b none (some i) p +
    ε * ricci u b (some i) none p + ricci u b (some i) (some i) p

private def grScreen (u b : Point → ℝ) (i : Fin 3) (ε : ℝ) (a : Fin 3) (p : Point) :=
  riemann u b (some a) none none (some a) p +
  ε * riemann u b (some a) none (some i) (some a) p +
  ε * riemann u b (some a) (some i) none (some a) p +
  riemann u b (some a) (some i) (some i) (some a) p


private def ct_screenProd (u b : Point → ℝ) (i : Fin 3) (c d : Index) (z : Point) :=
  ∑ k, eps k * (conn u b c d k z * conn u b (some i) k (some i) z -
    conn u b (some i) d k z * conn u b c k (some i) z -
    bracket u b (some i) c k z * conn u b k d (some i) z)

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

section
variable {u b : Point → ℝ} {γ : ℝ → Point} {r B C : ℝ → ℝ} {A : ℝ}
  {i a : Fin 3} {ε : ℝ}

private theorem gr_trace (u b : Point → ℝ) (i : Fin 3) (ε : ℝ) (p : Point) :
    grRic u b i ε p = grScreen u b i ε (grI i) p + grScreen u b i ε (grJ i) p := by
  have left (a c d : Index) : riemann u b a a c d p = 0 := by
    have h (k : Index) : bracket u b a a k p = 0 := by linarith [ct_bracket_skew u b a a k p]
    simp [riemann, h]
  have right (a c d : Index) : riemann u b a c d d p = 0 := by
    have h (k : Index) : conn u b k d d = 0 := by
      funext w
      change conn u b k d d w = 0
      linarith [ct_conn_skew u b k d d w]
    rw [riemann, h c, h a]
    have hD (i : Index) : D u b i 0 p = 0 := by simp [D]
    rw [hD, hD, sub_zero, zero_add]
    apply Finset.sum_eq_zero
    intro k _
    rw [h k, ct_conn_skew u b c d k, ct_conn_skew u b a d k]
    simp [mul_comm]
  have swap (a c : Index) :
      riemann u b a c c a p = riemann u b c a a c p := by
    have skew (d e f : Index) : D u b d (conn u b e f d) p = -D u b d (conn u b e d f) p := by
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

  fin_cases i <;>
    norm_num [grRic, grScreen, grI, grJ, ricci, Fintype.sum_option, Fin.sum_univ_three,
      eps, left, right, swap none] <;> ring

set_option maxHeartbeats 1800000 in
private theorem gr_products (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hi : grAxis b i) (_he : ε = 1 ∨ ε = -1) (ha : a ≠ i) (p : Point) :
    ct_screenProd u b a none none p + ε * ct_screenProd u b a none (some i) p +
      ε * ct_screenProd u b a (some i) none p + ct_screenProd u b a (some i) (some i) p =
    (if a = 0 then u p * sD 0 b p * (ct_nD b u p + ε * sD i u p) - u p ^ 2 * sD 0 b p ^ 2 +
      u p ^ 2 * sD (grJ i) b p ^ 2 / 4 else -(3 * u p ^ 2 * sD (grJ i) b p ^ 2 / 4)) := by
  -- The mixed terms are linear in ε; no normalization is needed for this identity.
  have flip (k : Index) := ct_bracket_skew u b (some a) none k p
  simp only [ct_screenProd, Fintype.sum_option, Fin.sum_univ_three, eps, flip,
    ct_conn_ann, ct_conn_nns hu hb hp, ct_conn_nsn hu hb hp, ct_conn_nss hu hb hp,
    ct_conn_sns hu hb hp, ct_conn_ssn hu hb hp, ct_conn_sss hu hb hp,
    ct_bracket_nsn hu hb hp, ct_bracket_nss hu hb hp, ct_bracket_ssn hu hb hp, ct_bracket_sss hu hb hp, ct_extr]
  fin_cases i
  · have hz := (hi rfl).2 p
    fin_cases a <;> first | exact (ha rfl).elim | (norm_num [grJ, hz]; ring)
  all_goals fin_cases a <;> first | exact (ha rfl).elim | (norm_num [grJ]; ring)

end

section
variable {u b : Point → ℝ} {γ : ℝ → Point} {r B C : ℝ → ℝ} {A : ℝ}
  {i a : Fin 3} {ε : ℝ}

private theorem gr_screen (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hi : grAxis b i) (he : ε = 1 ∨ ε = -1) (ha : a ≠ i) (p : Point) :
    grScreen u b i ε a p = u p * (fderiv ℝ (ct_extr u b a a) p (grK b i ε p) +
      ε * fderiv ℝ (sD i u) p (grK b i ε p)) +
    (if a = 0 then u p * sD 0 b p * (ct_nD b u p + ε * sD i u p) - u p ^ 2 * sD 0 b p ^ 2 +
      u p ^ 2 * sD (grJ i) b p ^ 2 / 4 else -(3 * u p ^ 2 * sD (grJ i) b p ^ 2 / 4)) := by
  have hnn : conn u b none none (some a) = -conn u b (some i) (some i) (some a) := by
    funext w
    simp [ct_conn_nns hu hb hp, ct_conn_sss hu hb hp, ha.symm]
  have hni : conn u b none (some i) (some a) = -conn u b (some i) none (some a) := by
    funext w
    by_cases h : i = 0
    · simp [ct_conn_nss hu hb hp, ct_conn_sns hu hb hp, ct_extr, (hi h).2 w, ha.symm]
    · simp [ct_conn_nss hu hb hp, ct_conn_sns hu hb hp, ct_extr, h, ha.symm, neg_div]
  have han : conn u b (some a) none (some a) = -ct_extr u b a a :=
    funext (ct_conn_sns hu hb hp a a)
  have hai : conn u b (some a) (some i) (some a) = -sD i u := by
    funext w
    simp [ct_conn_sss hu hb hp, ha]
  have dir : grK b i ε p = normalDir b p + ε • ((0,leg i) : Point) := by simp [grK, Prod.smul_mk]
  rw [← gr_products hu hb hp hi he ha]
  have unfoldR (c d : Index) : riemann u b (some a) c d (some a) p =
      D u b (some a) (conn u b c d (some a)) p - D u b c (conn u b (some a) d (some a)) p +
      ct_screenProd u b a c d p := rfl
  simp only [grScreen, unfoldR, hnn, hni, han, hai, D, tetrad, fderiv_neg, neg_apply,
    dir, map_smul, smul_eq_mul, map_add]
  rcases he with rfl | rfl <;> ring

private theorem gr_contract (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hi : grAxis b i) (he : ε = 1 ∨ ε = -1) (p : Point) :
    grRic u b i ε p = 2 * u p * fderiv ℝ (grOpt u b i ε) p (grK b i ε p) +
      u p * sD 0 b p * fderiv ℝ u p (grK b i ε p) - u p ^ 2 * sD 0 b p ^ 2 -
      u p ^ 2 * sD (grJ i) b p ^ 2 / 2 := by
  have hI : grI i ≠ i := by fin_cases i <;> decide
  have hJ : grJ i ≠ i := by fin_cases i <;> decide
  have hJ0 : grJ i ≠ 0 := by fin_cases i <;> decide
  have hdir (w : Point) : fderiv ℝ u w (grK b i ε w) = ct_nD b u w + ε * sD i u w := by
    have h : grK b i ε w = normalDir b w + ε • ((0,leg i) : Point) := by simp [grK, Prod.smul_mk]
    rw [h, map_add, map_smul]
    rfl
  have heq : grOpt u b i ε = fun w => (1/2 : ℝ) •
      (ct_extr u b (grI i) (grI i) w + ct_extr u b (grJ i) (grJ i) w) + ε • sD i u w := by
    funext w
    rw [grOpt, hdir]
    by_cases h : i = 0
    · simp [ct_extr, (hi h).2 w]
      ring
    · simp [ct_extr, grI, h, hJ0]
      ring
  have hD := ((((ct_extr_diff hu hb (grI i) p).hasFDerivAt.fun_add
    (ct_extr_diff hu hb (grJ i) p).hasFDerivAt).fun_const_smul (1/2 : ℝ)).fun_add
    ((ct_sD_diff hu i p).hasFDerivAt.fun_const_smul ε))
  rw [gr_trace, gr_screen hu hb hp hi he hI, gr_screen hu hb hp hi he hJ, heq, hD.fderiv, hdir]
  simp only [add_apply, smul_apply, smul_eq_mul, ite_eq_right hJ0]
  by_cases h : i = 0
  · simp only [(hi h).2 p]
    split_ifs <;> ring
  · rw [show grI i = 0 from ite_eq_right h, ite_eq_left rfl]
    ring

end

section
variable {u b : Point → ℝ} {γ : ℝ → Point} {r B C : ℝ → ℝ} {A : ℝ}
  {i a : Fin 3} {ε : ℝ}

private theorem gr_ray_transport (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hi : grAxis b i) (he : ε = 1 ∨ ε = -1) (hγ : grRay u b i ε γ) :
    GRData (fun s => u (γ s) ^ 2 * grRic u b i ε (γ s)) (grRayB u b i ε γ) (grRayC u b i γ) := by
  have hcont : Continuous γ := continuous_iff_continuousAt.mpr fun s => (hγ s).continuousAt
  have hK : ContDiff ℝ 1 (grK b i ε) := by
    have hb' : ContDiff ℝ 1 b := hb.of_le (by norm_num)
    unfold grK normalDir
    fun_prop
  have hu' : ContDiff ℝ 1 u := hu.of_le (by norm_num)
  have hdu : ContDiff ℝ 1 (fderiv ℝ u) := hu.fderiv_right (by norm_num)
  have hdb (j) : ContDiff ℝ 1 (sD j b) :=
    (hb.fderiv_right (by norm_num)).clm_apply contDiff_const
  have hopt : ContDiff ℝ 1 (grOpt u b i ε) := by
    unfold grOpt
    have h := hdb 0
    fun_prop
  have hr : Continuous (grRic u b i ε) := by
    rw [funext (gr_contract hu hb hp hi he)]
    have hdo := hopt.continuous_fderiv (by norm_num)
    have h₀ := (hdb 0).continuous
    have h₁ := (hdb (grJ i)).continuous
    fun_prop
  refine ⟨((hu.continuous.comp hcont).pow 2).mul (hr.comp hcont),
    (hu.continuous.comp hcont).mul (hopt.continuous.comp hcont), ?_, ?_, ?_⟩
  · have h₀ := (hdb 0).continuous
    have h₁ := (hdb (grJ i)).continuous
    unfold grRayC
    fun_prop
  · intro s
    unfold grRayC
    dsimp only
    positivity
  · intro s
    have h₁ := (hu.differentiable (by norm_num) (γ s)).hasFDerivAt.comp_hasDerivAt s (hγ s)
    have h₂ := (hopt.differentiable (by norm_num) (γ s)).hasFDerivAt.comp_hasDerivAt s (hγ s)
    convert h₁.mul h₂ using 1
    · rfl
    simp only [gr_contract hu hb hp hi he, grEnergy, grRayB, grRayC, Function.comp_apply,
      map_smul, smul_eq_mul]
    unfold grOpt
    ring

private theorem gr_transport (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hγ : FullRay u b γ) :
    GRData (affineRicci u b γ) (grB u b γ) (grC u b γ) := by
  have hi : grAxis b 2 := fun h => by contradiction
  have h : grRay u b 2 1 γ := by simpa [grRay, grK, FullRay, transverse] using hγ
  convert gr_ray_transport hu hb hp hi (Or.inl rfl) h using 1
  · funext s; simp [affineRicci, grRic]
  · funext s; simp [grRayB, grOpt, grB, grK, transverse]
  · rfl

-- RICCI-AT. Pure pointwise tetrad decomposition, no derivative or curvature computations.
private theorem gr_ricciAt (hp : ∀ p, 0 < u p) (b : Point → ℝ) (i : Fin 3) (he : ε = 1 ∨ ε = -1)
    (p : Point) : ricciAt u b p (u p ^ 2 • grK b i ε p) = u p ^ 2 * grRic u b i ε p := by
  let v := u p ^ 2 • grK b i ε p
  let c := fun a => eps a * metric u b p v (tetrad u b a p)
  have h₀ : v.1 = u p ^ 2 := by simp [v, grK, normalDir]
  have hv : v.2 - (b p * v.1) • leg 0 = u p ^ 2 • ε • leg i := by
    rw [h₀]
    simp only [v, grK, normalDir, Prod.smul_snd, Prod.snd_add, smul_add, smul_smul]
    rw [mul_comm (b p)]
    abel
  have hne := (hp p).ne'
  have cn : c none = u p := by
    simp only [c, eps, metric, h₀, tetrad, normalDir, Prod.smul_fst, Prod.smul_snd,
      smul_eq_mul, mul_one, smul_smul, mul_comm (b p) (u p), sub_self, inner_zero_right]
    field_simp
    ring
  have cs (j : Fin 3) : c (some j) = if i = j then u p * ε else 0 := by
    have hij : inner ℝ (leg i) (leg j) = if i = j then 1 else 0 := by
      simp [leg, EuclideanSpace.inner_single_left]
    simp only [c, eps, metric, hv, tetrad, Prod.smul_fst, Prod.smul_snd, smul_zero,
      mul_zero, zero_smul, sub_zero, neg_zero, zero_add, one_mul, real_inner_smul_left,
      real_inner_smul_right, hij]
    split <;> field_simp
    ring
  change (∑ a, ∑ d, c a * c d * ricci u b a d p) = _
  simp [Fintype.sum_option, cn, cs, ite_mul, mul_ite, Finset.sum_add_distrib, grRic]
  rcases he with rfl | rfl <;> ring

end

section
variable {u b : Point → ℝ} {γ : ℝ → Point} {r B C : ℝ → ℝ} {A : ℝ}
  {i a : Fin 3} {ε : ℝ}

private theorem gr_nulld {p v : Point} (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hn : metric u b p v v = 0) (D : Point) :
    fderiv ℝ (fun z => metric u b z v v) p D / 2 =
      -(v.1 * metric u b p v (0,leg 0)) * fderiv ℝ b p D := by
  have hu2 : DifferentiableAt ℝ (fun z => u z ^ 2) p :=
    (hu.differentiable (by norm_num) p).pow 2
  have hw := (((hb.differentiable (by norm_num) p).hasFDerivAt.mul_const v.1).smul_const
    (leg 0)).const_sub v.2
  have hnum := (hw.inner ℝ hw).const_add (-(v.1 * v.1))
  have hg : DifferentiableAt ℝ (fun z => metric u b z v v) p := by
    simp only [metric, div_eq_mul_inv]
    exact hnum.differentiableAt.mul (hu2.inv (pow_ne_zero 2 (hp p).ne'))
  have hmul := hg.hasFDerivAt.mul hu2.hasFDerivAt
  have he : (fun z => metric u b z v v) * (fun z => u z ^ 2) =
      (fun z => -(v.1 * v.1) + inner ℝ (v.2 - (b z * v.1) • leg 0)
        (v.2 - (b z * v.1) • leg 0)) := by
    ext z
    exact div_mul_cancel₀ _ (pow_ne_zero 2 (hp z).ne')
  rw [he] at hmul
  have h := congrArg (fun L : Point →L[ℝ] ℝ => L D) (hmul.unique hnum)
  simp only [hn, zero_smul, zero_add, smul_apply, smul_eq_mul,
    ContinuousLinearMap.comp_apply, fderivInnerCLM_apply, ContinuousLinearMap.prod_apply,
    neg_apply, ContinuousLinearMap.smulRight_apply, inner_neg_left, inner_neg_right,
    real_inner_smul_left, real_inner_smul_right, real_inner_comm (leg 0)] at h
  have hp' := hp p
  conv_rhs => simp only [metric, mul_zero, neg_zero, zero_add, zero_smul, sub_zero,
    real_inner_comm (leg 0)]
  field_simp
  rw [mul_comm (b p) v.1] at h
  linear_combination h

private theorem gr_mom_zero {f r : ℝ → ℝ} (hf : Continuous f) (hr : r 0 = 0)
    (hd : ∀ t, HasDerivAt r (-(f t * r t)) t) (s : ℝ) : r s = 0 := by
  let F := fun t => ∫ x in (0 : ℝ)..t, f x
  have hF (t : ℝ) : HasDerivAt F (f t) t :=
    intervalIntegral.integral_hasDerivAt_right (hf.intervalIntegrable 0 t)
      (hf.stronglyMeasurableAtFilter _ _) hf.continuousAt
  have hz (t : ℝ) : HasDerivAt (fun x => Real.exp (F x) * r x) 0 t := by
    convert (hF t).exp.mul (hd t) using 1
    ring
  have h := is_const_of_deriv_eq_zero (fun t => (hz t).differentiableAt)
    (fun t => (hz t).deriv) s 0
  simpa only [hr, mul_zero, mul_eq_zero, Real.exp_ne_zero, false_or] using h

private theorem gr_momentum (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hi : grAxis b i) (hγ : NullGeodesic u b γ)
    (hv : deriv γ 0 = u (γ 0)^2 • grK b i ε (γ 0)) :
    ∀ s j, metric u b (γ s) (deriv γ s) (0,leg j) = ε * (leg i) j := by
  let m := fun j s => metric u b (γ s) (deriv γ s) (0,leg j)
  have init (j : Fin 3) : m j 0 = ε * (leg i) j := by
    have h0 := hp (γ 0)
    simp only [m, hv, metric, grK, normalDir, Prod.smul_fst, Prod.smul_snd,
      Prod.fst_add, Prod.snd_add, smul_eq_mul, mul_zero, neg_zero, zero_add, add_zero,
      mul_one, zero_smul, sub_zero, smul_add, smul_smul]
    rw [mul_comm (b (γ 0)), add_sub_cancel_left, real_inner_smul_left]
    simp only [leg, EuclideanSpace.inner_single_right, one_mul, conj_trivial]
    field_simp
  have dm (j : Fin 3) (s : ℝ) : HasDerivAt (m j)
      (-((deriv γ s).1 * m 0 s) * sD j b (γ s)) s := by
    have h := (hγ.2 s).2.2 (0,leg j)
    rw [gr_nulld hu hb hp (hγ.2 s).2.1] at h
    exact h
  have hz (j : Fin 3) (s : ℝ) : HasDerivAt (m j) 0 s := by
    by_cases hi0 : i = 0
    · simpa only [(hi hi0).2, mul_zero] using dm j s
    let f := fun t => (deriv γ t).1 * sD 0 b (γ t)
    have hf : Continuous f :=
      (hγ.1.continuous_deriv (by norm_num)).fst.mul
        (((hb.continuous_fderiv (by norm_num)).comp hγ.1.continuous).clm_apply continuous_const)
    have hm : m 0 0 = 0 := by
      rw [init]
      simp [leg, EuclideanSpace.single, Ne.symm hi0]
    have h0 : m 0 s = 0 := by
      apply gr_mom_zero hf hm _ s
      intro t
      convert dm 0 t using 1
      dsimp [f]
      ring
    simpa only [h0, mul_zero, neg_zero, zero_mul] using dm j s
  intro s j
  exact (is_const_of_deriv_eq_zero (fun t => (hz j t).differentiableAt)
    (fun t => (hz j t).deriv) s 0).trans (init j)

end

section
variable {u b : Point → ℝ} {γ : ℝ → Point} {r B C : ℝ → ℝ} {A : ℝ}
  {i a : Fin 3} {ε : ℝ}

private theorem gip_shift (b : Point → ℝ) (i : Fin 3) (ε a : ℝ) (p : Point) :
    (a • grK b i ε p).2 - (b p * (a • grK b i ε p).1) • leg 0 = a • ε • leg i := by
  simp [grK, normalDir, smul_add, smul_smul, mul_comm (b p), add_sub_cancel_left]

private theorem gip_null (u b : Point → ℝ) (i : Fin 3) (he : ε = 1 ∨ ε = -1)
    (a : ℝ) (p : Point) : metric u b p (a • grK b i ε p) (a • grK b i ε p) = 0 := by
  rw [metric, gip_shift, real_inner_smul_left, real_inner_smul_right,
    real_inner_smul_left, real_inner_smul_right]
  rcases he with rfl | rfl <;> simp [grK, normalDir, leg]

private theorem gr_project (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hi : grAxis b i) (he : ε = 1 ∨ ε = -1) (h : CompleteNullANEC u b) (p : Point) :
    ∃ γ : ℝ → Point, γ 0 = p ∧ NullGeodesic u b γ ∧ grRay u b i ε γ := by
  have ht (q : Point) : 0 < (u q ^ 2 • grK b i ε q).1 := by
    simpa [grK, normalDir] using sq_pos_of_pos (hp q)
  obtain ⟨δ, hδ, hv, hg⟩ := h.1 p _ (ht p) (gip_null u b i he _ p)
  rw [← hδ] at hv
  have hm := gr_momentum hu hb hp hi hg hv
  refine ⟨δ, hδ, hg, fun s => ?_⟩
  let z := δ s
  let v := deriv δ s
  let w := u z ^ 2 • grK b i ε z
  have hs : v.2 - (b z * v.1) • leg 0 = w.2 - (b z * w.1) • leg 0 := by
    unfold w
    rw [gip_shift]
    ext j
    have hcomp := hm s j
    have hu0 : u z ^ 2 ≠ 0 := (sq_pos_of_pos (hp z)).ne'
    change metric u b z v (0,leg j) = _ at hcomp
    simp only [metric, mul_zero, neg_zero, zero_smul, sub_zero, zero_add] at hcomp
    have hinner := (div_eq_iff hu0).mp hcomp
    simpa [leg, EuclideanSpace.inner_single_right, mul_comm, mul_left_comm, mul_assoc] using hinner
  have hvn : -(v.1 * v.1) + inner ℝ (v.2 - (b z * v.1) • leg 0) (v.2 - (b z * v.1) • leg 0) = 0 :=
    (div_eq_zero_iff.mp (hg.2 s).2.1).resolve_right (sq_pos_of_pos (hp z)).ne'
  have hwn : -(w.1 * w.1) + inner ℝ (w.2 - (b z * w.1) • leg 0) (w.2 - (b z * w.1) • leg 0) = 0 :=
    (div_eq_zero_iff.mp (gip_null u b i he (u z ^ 2) z)).resolve_right (sq_pos_of_pos (hp z)).ne'
  rw [hs] at hvn
  have htime : v.1 = w.1 := by
    apply (sq_eq_sq₀ (hg.2 s).1.le (ht z).le).mp
    change v.1 ^ 2 = w.1 ^ 2
    linarith only [hvn, hwn]
  rw [htime] at hs
  have heq : v = w := Prod.ext htime (sub_left_inj.mp hs)
  change HasDerivAt δ w s
  rw [← heq]
  exact (hg.1.differentiable (by norm_num) s).hasDerivAt

private theorem gr_geodesic (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hγ : FullRay u b γ) :
    ContDiff ℝ 2 γ ∧
    (∀ s, let v := deriv γ s
      0 < v.1 ∧ metric u b (γ s) v v = 0 ∧ phase (γ s) = phase (γ 0) ∧
        ∀ D : Point, HasDerivAt (fun r => metric u b (γ r) (deriv γ r) D)
          (fderiv ℝ (fun p => metric u b p v v) (γ s) D / 2) s) := by
  have hd : Differentiable ℝ γ := fun s => (hγ s).differentiableAt
  have hv : deriv γ = fun s => u (γ s)^2 • transverse b (γ s) :=
    funext fun s => (hγ s).deriv
  have hs : ContDiff ℝ 1 γ := by
    apply contDiff_one_iff_deriv.mpr
    refine ⟨hd, ?_⟩
    rw [hv]
    have hg := hd.continuous
    have huc := hu.continuous
    have hbc := hb.continuous
    unfold transverse normalDir
    fun_prop
  have hph (s : ℝ) : HasDerivAt (phase ∘ γ) 0 s := by
    let F : Point →L[ℝ] ℝ := ContinuousLinearMap.fst ℝ ℝ E -
      (EuclideanSpace.proj 2).comp (ContinuousLinearMap.snd ℝ ℝ E)
    have he : F (u (γ s)^2 • transverse b (γ s)) = 0 := by
      rw [map_smul]
      change u (γ s)^2 • phase (transverse b (γ s)) = 0
      simp [phase, transverse, normalDir, leg]
    rw [← he]
    exact F.hasFDerivAt.comp_hasDerivAt s (hγ s)
  have hK (s : ℝ) : deriv γ s = u (γ s)^2 • grK b 2 1 (γ s) := by
    simp [hv, grK, transverse]
  have hpair (s : ℝ) (D : Point) : metric u b (γ s) (deriv γ s) D = -D.1 + D.2 2 := by
    rw [hK, metric, gip_shift, real_inner_smul_left, one_smul]
    apply (div_eq_iff (sq_pos_of_pos (hp (γ s))).ne').mpr
    simp [grK, normalDir, leg, EuclideanSpace.inner_single_left]
    ring
  constructor
  · rw [show (2 : ℕ∞ω) = 1 + 1 by norm_num, contDiff_succ_iff_deriv]
    refine ⟨hd, by simp, ?_⟩
    rw [hv]
    have hu1 : ContDiff ℝ 1 u := hu.of_le (by norm_num)
    have hb1 : ContDiff ℝ 1 b := hb.of_le (by norm_num)
    unfold transverse normalDir
    fun_prop
  intro s v
  have hnull : metric u b (γ s) v v = 0 := by
    unfold v
    rw [hK]
    exact gip_null u b 2 (.inl rfl) _ _
  refine ⟨?_, hnull, ?_, ?_⟩
  · simpa [v, hv, transverse, normalDir] using sq_pos_of_pos (hp (γ s))
  · exact is_const_of_deriv_eq_zero (fun t => (hph t).differentiableAt)
      (fun t => (hph t).deriv) s 0
  intro D
  have hmin : IsLocalMin (fun z => metric u b z v v) (γ s) := by
    refine Eventually.of_forall fun z => ?_
    change metric u b (γ s) v v ≤ metric u b z v v
    rw [hnull, metric]
    apply div_nonneg _ (sq_nonneg _)
    have hs2 : (v.2 - (b z * v.1) • leg 0) 2 = v.1 := by
      simp [v, hv, transverse, normalDir, leg]
    generalize v.2 - (b z * v.1) • leg 0 = y at hs2 ⊢
    have hsq := real_inner_self_nonneg (x := y - v.1 • leg 2)
    have hleft : inner ℝ (leg 2) y = v.1 := by simpa [leg, EuclideanSpace.inner_single_left] using hs2
    have hright : inner ℝ y (leg 2) = v.1 := (real_inner_comm _ _).trans hleft
    have hone : inner ℝ (leg 2) (leg 2) = 1 := by simp [leg]
    simp only [inner_sub_left, inner_sub_right, real_inner_smul_left,
      real_inner_smul_right, hleft, hright, hone] at hsq
    change 0 ≤ -(v.1 * v.1) + inner ℝ y y
    linarith only [hsq]
  simp only [hpair, hmin.fderiv_eq_zero, zero_apply, zero_div]
  exact hasDerivAt_const _ _

end

section
variable {u b : Point → ℝ}

private theorem gr_translation (hb : ContDiff ℝ 2 b) :
    ContDiff ℝ 2 (translated b) ∧
    (∀ p v : Point, fderiv ℝ (translated b) p v =
      (v.1, v.2 - (v.1 * b (p.1,0)) • leg 0)) ∧
    Function.LeftInverse (translated (-b)) (translated b) ∧
    Function.RightInverse (translated (-b)) (translated b) := by
  let F : ℝ → ℝ := fun t => ∫ s in (0 : ℝ)..t, b (s,0)
  have hB : ContDiff ℝ 1 (fun s : ℝ => b (s,0)) :=
    (hb.of_le (m := 1) (by norm_num)).comp (contDiff_id.prodMk contDiff_const)
  have hd : ∀ t, HasDerivAt F (b (t,0)) t := fun t =>
    intervalIntegral.integral_hasDerivAt_right (hB.continuous.intervalIntegrable 0 t)
      (hB.continuous.stronglyMeasurableAtFilter _ _) hB.continuous.continuousAt
  have hF : ContDiff ℝ (1+1) F := by
    rw [contDiff_succ_iff_deriv]
    refine ⟨fun t => (hd t).differentiableAt,by simp,?_⟩
    rw [show deriv F = fun t => b (t,0) from funext fun t => (hd t).deriv]
    exact hB
  refine ⟨?_,?_,?_,?_⟩
  · exact contDiff_fst.prodMk (contDiff_snd.sub ((hF.comp contDiff_fst).smul contDiff_const))
  · intro p v
    have h₁ := hasFDerivAt_fst (𝕜 := ℝ) (p := p)
    have h₂ := ((hd p.1).comp_hasFDerivAt p h₁).smul_const (leg 0)
    have h := h₁.prodMk (hasFDerivAt_snd.sub h₂)
    simp only [Pi.sub_apply] at h
    change ((fderiv ℝ (fun q : Point => (q.1, q.2 - ((F ∘ Prod.fst) q) • leg 0)) p) v) = _
    rw [h.fderiv]
    simp [mul_comm]
  · intro p
    simp [translated,intervalIntegral.integral_neg]
  · intro p
    simp [translated,intervalIntegral.integral_neg]

private theorem gr_pullback (hb : ContDiff ℝ 2 b) (hh : ∀ p : Point, b p = b (p.1,0)) (hc : ∀ p, u p = u 0) :
    ContDiff ℝ 2 (translated b) ∧ ContDiff ℝ 2 (translated (-b)) ∧
    Function.LeftInverse (translated (-b)) (translated b) ∧
    Function.RightInverse (translated (-b)) (translated b) ∧
    ∀ p v w : Point,
      metric u b p v w = metric (fun _ => u 0) 0 (translated b p)
        (fderiv ℝ (translated b) p v) (fderiv ℝ (translated b) p w) := by
  obtain ⟨ht,hd,hl,hr⟩ := gr_translation hb
  refine ⟨ht,(gr_translation hb.neg).1,hl,hr,?_⟩
  intro p v w
  rw [hd,hd]
  simp [metric,hh p,hc p,mul_comm]

end

section
variable {u b : Point → ℝ}

private theorem pgGiLegs (L : Point →L[ℝ] ℝ) (h : ∀ i, L (0,leg i) = 0) (x : E) :
    L (0,x) = 0 := by
  have he : ((0,x) : Point) = ∑ i : Fin 3, x i • ((0,leg i) : Point) := by
    ext j <;> simp [leg,PiLp.single_apply,Fin.sum_univ_three]
    fin_cases j <;> simp
  rw [he,map_sum]
  simp only [map_smul,h,smul_zero,Finset.sum_const_zero]

private theorem pgGiLine (hb : ContDiff ℝ 2 b) (p v : Point)
    (h : ∀ q, fderiv ℝ b q v = 0) : b (p+v) = b p := by
  let F := fun s : ℝ => p+s • v
  have hd : ∀ s, HasDerivAt (b ∘ F) 0 s := by
    intro s
    have he : HasDerivAt F v s := by
      simpa only [F,one_smul] using ((hasDerivAt_id' s).smul_const v).const_add p
    rw [← h (F s)]
    exact (hb.differentiable (by norm_num) _).hasFDerivAt.comp_hasDerivAt s he
  obtain ⟨s,_,he⟩ := exists_hasDerivAt_eq_slope (b ∘ F) (fun _ => 0) zero_lt_one
    (fun s _ => (hd s).continuousAt.continuousWithinAt) (fun s _ => hd s)
  simpa [F,sub_eq_zero] using he.symm

private theorem gr_homogeneity (hb : ContDiff ℝ 2 b) (h : ∀ p i, sD i b p = 0) :
    ∀ p : Point, b p = b (p.1,0) := by
  intro p
  have he := pgGiLine hb (p.1,0) (0,p.2) (fun q => pgGiLegs _ (h q) p.2)
  simpa using he

private theorem gr_const (hu : ContDiff ℝ 2 u) (b : Point → ℝ)
    (hpos : ∀ p, fderiv ℝ u p (normalDir b p + (0,leg 2)) = 0)
    (hneg : ∀ p, fderiv ℝ u p (normalDir b p - (0,leg 2)) = 0)
    (hy : ∀ p, fderiv ℝ u p (normalDir b p + (0,leg 1)) = 0)
    (hx : ∀ p, fderiv ℝ u p (normalDir b p + (0,leg 0)) = 0) :
    ∀ p, u p = u 0 := by
  intro p
  rw [← zero_add p]
  apply pgGiLine hu
  intro q
  have h₁ := hpos q
  have h₂ := hneg q
  rw [map_add] at h₁
  rw [map_sub] at h₂
  have hn : fderiv ℝ u q (normalDir b q) = 0 := by linarith
  have hs : ∀ i, fderiv ℝ u q (0,leg i) = 0 := by
    intro i
    fin_cases i
    · simpa [map_add,hn] using hx q
    · simpa [map_add,hn] using hy q
    · simpa [hn] using h₁
  have he : p = p.1 • normalDir b q + (0, p.2 - p.1 • (normalDir b q).2) := by
    ext <;> simp [normalDir]
  rw [he,map_add,map_smul,hn,smul_zero,pgGiLegs _ hs,add_zero]

private theorem gr_straight (hb : ContDiff ℝ 2 b) (hh : ∀ p : Point, b p = b (p.1,0)) (p v : Point) :
    let W := v.2 - (b p * v.1) • leg 0
    ∃ γ : ℝ → Point, γ 0 = p ∧ deriv γ 0 = v ∧ ContDiff ℝ 2 γ ∧
      ∀ s, deriv γ s = (v.1, W + (b (γ s) * v.1) • leg 0) := by
  intro W
  let D : Point := (v.1,W)
  let line : ℝ → Point := fun s => translated b p + s • D
  let γ := translated (-b) ∘ line
  obtain ⟨ht,hd,_⟩ := gr_translation hb.neg
  have h₀ : γ 0 = p := by
    simpa [γ,line] using (gr_translation hb).2.2.1 p
  have hvel : ∀ s, deriv γ s = (v.1, W + (b (γ s) * v.1) • leg 0) := by
    intro s
    have hline : HasDerivAt line D s := by
      simpa only [line,one_smul] using ((hasDerivAt_id' s).smul_const D).const_add (translated b p)
    have he := ((ht.differentiable (by norm_num) (line s)).hasFDerivAt.comp_hasDerivAt s hline).deriv
    refine he.trans ?_
    rw [hd,hh (γ s)]
    simp [γ,D,translated,mul_comm]
  refine ⟨γ,h₀,?_,ht.comp (by unfold line; fun_prop),hvel⟩
  rw [hvel,h₀]
  simp [W]

end

section
variable {u b : Point → ℝ} {γ : ℝ → Point} {r B C : ℝ → ℝ} {A : ℝ}
  {i a : Fin 3} {ε : ℝ}

private theorem lvgi_ac {c : ℝ → Point} {f : Point → ℝ} {a d : ℝ}
    (hf : ContDiff ℝ 2 f) (had : a < d) (hc : AbsolutelyContinuousOnInterval c a d)
    (hd : ∀ᵐ t ∂volume.restrict (Ioc a d), 0 < deriv (f ∘ c) t) : f (c d) ≠ f (c a) := by
  obtain ⟨R, hR⟩ :=
    (isCompact_uIcc.image_of_continuousOn hc.continuousOn).isBounded.subset_closedBall (0 : Point)
  obtain ⟨K, hK⟩ := hf.contDiffOn.exists_lipschitzOnWith (by norm_num)
    (convex_closedBall (0 : Point) R) (isCompact_closedBall _ _)
  have hfc := hK.comp_absolutelyContinuousOnInterval (fun t ht => hR ⟨t, ht, rfl⟩) hc
  intro heq
  have hz := hfc.integral_deriv_eq_sub
  rw [intervalIntegral.integral_of_le had.le, Function.comp_apply, Function.comp_apply,
    heq, sub_self] at hz
  have hne : (ae (volume.restrict (Ioc a d))).NeBot := by
    rw [ae_neBot, Ne, Measure.restrict_eq_zero, Real.volume_Ioc]
    exact (ENNReal.ofReal_pos.mpr (sub_pos.mpr had)).ne'
  have hz' : deriv (f ∘ c) =ᵐ[volume.restrict (Ioc a d)] 0 :=
    (integral_eq_zero_iff_of_nonneg_ae (hd.mono fun _ ht => ht.le)
      hfc.intervalIntegrable_deriv.1).mp hz
  obtain ⟨t, ht, ht'⟩ := (hd.and hz').exists
  exact ht.ne' ht'

private theorem lvgi_time (hp : ∀ p, 0 < u p) (he : ε = 1 ∨ ε = -1)
    (i : Fin 3) {p v : Point} (hv : 0 < v.1) (hm : metric u b p v v < 0) :
    0 < v.1 - ε * (v.2 - (b p * v.1) • leg 0) i := by
  let W := v.2 - (b p * v.1) • leg 0
  have hW : ‖W‖ ^ 2 < v.1 ^ 2 := by
    rw [metric, div_lt_iff₀ (pow_pos (hp p) 2), zero_mul, real_inner_self_eq_norm_sq] at hm
    simpa only [sq, neg_add_lt_iff_lt_add, add_zero, W] using hm
  have hwi : |W i| < v.1 := by
    rw [← Real.norm_eq_abs]
    exact (PiLp.norm_apply_le W i).trans_lt ((le_abs_self _).trans_lt (abs_lt_of_sq_lt_sq hW hv.le))
  apply sub_pos.mpr
  rcases he with rfl | rfl
  · rw [one_mul]; exact (le_abs_self _).trans_lt hwi
  · rw [neg_one_mul]; exact (neg_le_abs _).trans_lt hwi

private theorem gr_achronal (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hi : grAxis b i) (he : ε = 1 ∨ ε = -1) (hγ : grRay u b i ε γ) : Achronal u b γ := by
  obtain ⟨ht, hd, _⟩ := gr_translation hb
  let L : Point →L[ℝ] ℝ := ContinuousLinearMap.fst ℝ ℝ E -
    ε • (PiLp.proj 2 (fun _ : Fin 3 => ℝ) i).comp (ContinuousLinearMap.snd ℝ ℝ E)
  let F := L ∘ translated b
  have hF : ContDiff ℝ 2 F := L.contDiff.comp ht
  have dF {c : ℝ → Point} {t : ℝ} {v : Point} (hv : HasDerivAt c v t) :
      HasDerivAt (F ∘ c) (v.1 - ε * (v.2 - (b (c t) * v.1) • leg 0) i) t := by
    have h := (L.hasFDerivAt.comp (c t)
      (ht.differentiable (by norm_num) (c t)).hasFDerivAt).comp_hasDerivAt t hv
    apply h.congr_deriv
    rw [ContinuousLinearMap.comp_apply, hd]
    change v.1 - ε * (v.2 - (v.1 * b ((c t).1,0)) • leg 0) i = _
    by_cases hi0 : i = 0
    · rw [mul_comm v.1, ← (hi hi0).1 (c t)]
    · simp [leg, EuclideanSpace.single, hi0]
  have hzero (s : ℝ) : HasDerivAt (F ∘ γ) 0 s := by
    apply (dF (hγ s)).congr_deriv
    simp only [grK, normalDir, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
      add_zero, mul_zero, smul_eq_mul, mul_one, smul_add, smul_smul]
    rw [mul_comm (b (γ s)), add_sub_cancel_left]
    rcases he with rfl | rfl <;> simp [leg, EuclideanSpace.single]
  intro c a d had hc hv ha hd'
  obtain ⟨s, hs⟩ := ha
  obtain ⟨r, hr⟩ := hd'
  apply lvgi_ac hF had hc
  · filter_upwards [hv] with t ht'
    obtain ⟨v, hvt, hpos, hneg⟩ := ht'
    rw [(dF hvt).deriv]
    exact lvgi_time hp he i hpos hneg
  · rw [← hs, ← hr]
    exact is_const_of_deriv_eq_zero (fun s => (hzero s).differentiableAt)
      (fun s => (hzero s).deriv) r s

end

section
variable {u b : Point → ℝ} {γ : ℝ → Point} {r B C : ℝ → ℝ} {A : ℝ}
  {i a : Fin 3} {ε : ℝ}

private theorem grTent_half (h : GRData r B C) (T a l d : ℝ) (hld : l ≤ d)
    (hw : ∀ s ∈ Ioo l d, 1 - |s| / T = 1 + a * s) :
    (∫ s in l..d, (1 - |s| / T)^2 * r s + (1 - |s| / T)^2 * grEnergy B C s / 2) ≤
      (2 * (1 + a * d)^2 * B d + 4 * a^2 * d) -
      (2 * (1 + a * l)^2 * B l + 4 * a^2 * l) := by
  let χ (s : ℝ) := 1 + a * s
  let F (s : ℝ) := 2 * χ s ^ 2 * B s + 4 * a^2 * s
  let D (s : ℝ) := 4 * a * χ s * B s + χ s ^ 2 * (r s + grEnergy B C s) + 4 * a^2
  have hB := h.cB
  have hr := h.cr
  have hC := h.cC
  refine intervalIntegral.integral_le_sub_of_hasDeriv_right_of_le (g := F) (g' := D) hld
    ?_ ?_ ?_ ?_
  · unfold F χ
    fun_prop
  · intro s _
    have hc : HasDerivAt χ a s := by
      simpa [χ] using ((hasDerivAt_id' s).const_mul a).const_add 1
    apply HasDerivAt.hasDerivWithinAt
    unfold F D
    convert ((((hc.pow 2).const_mul 2).mul (h.ode s)).add
      ((hasDerivAt_id' s).const_mul (4 * a^2))) using 1
    simp only [Pi.pow_apply]
    ring
  · apply Continuous.integrableOn_Icc
    unfold grEnergy
    fun_prop
  · intro s hs
    rw [hw s hs]
    change χ s ^ 2 * r s + χ s ^ 2 * grEnergy B C s / 2 ≤ D s
    unfold D grEnergy
    linarith only [sq_nonneg (χ s * B s + 2 * a), mul_nonneg (sq_nonneg (χ s)) (h.nonneg s)]

private theorem gr_tent_bound (h : GRData r B C) {T : ℝ} (ht : 0 < T) :
    tentIntegral r T + tentIntegral (grEnergy B C) T / 2 ≤ 8 / T := by
  have hE : Continuous (grEnergy B C) := (continuous_const.mul (h.cB.pow 2)).add h.cC
  have hw : Continuous (fun s : ℝ => (1 - |s| / T)^2) := by fun_prop
  have hr : Continuous (fun s => (1 - |s| / T)^2 * r s) := hw.mul h.cr
  have hc : Continuous (fun s => (1 - |s| / T)^2 * grEnergy B C s / 2) := (hw.mul hE).div_const 2
  have hf : Continuous (fun s => (1 - |s| / T)^2 * r s + (1 - |s| / T)^2 * grEnergy B C s / 2) :=
    hr.add hc
  have hL := grTent_half h T T⁻¹ (-T) 0 (by linarith) (by
    intro s hs
    rw [abs_of_neg hs.2]
    ring)
  have hR := grTent_half h T (-T⁻¹) 0 T ht.le (by
    intro s hs
    rw [abs_of_pos hs.1]
    ring)
  unfold tentIntegral
  rw [← intervalIntegral.integral_div,
    ← intervalIntegral.integral_add (hr.intervalIntegrable _ _) (hc.intervalIntegrable _ _),
    ← intervalIntegral.integral_add_adjacent_intervals (hf.intervalIntegrable (-T) 0)
      (hf.intervalIntegrable 0 T)]
  refine (add_le_add hL hR).trans_eq ?_
  field_simp
  ring

private theorem gr_tent_gap (h : GRData r B C) (ha : 0 < A)
    (he : 0 < rawIntegral (grEnergy B C) A) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ᶠ T in atTop, tentIntegral r T < -δ := by
  refine ⟨rawIntegral (grEnergy B C) A / 16, by positivity, ?_⟩
  filter_upwards [eventually_gt_atTop (2 * A),
    eventually_gt_atTop (128 / rawIntegral (grEnergy B C) A)] with T hT hlarge
  have ht : 0 < T := by linarith
  have hAT : A ≤ T := by linarith
  have hE : Continuous (grEnergy B C) := (continuous_const.mul (h.cB.pow 2)).add h.cC
  have hn (s : ℝ) : 0 ≤ grEnergy B C s :=
    add_nonneg (by positivity) (h.nonneg s)
  have hw : Continuous (fun s : ℝ => (1 - |s| / T)^2) := by fun_prop
  have hlow : rawIntegral (grEnergy B C) A / 4 ≤ tentIntegral (grEnergy B C) T := by
    unfold rawIntegral tentIntegral
    rw [← intervalIntegral.integral_div]
    have hAA : -A ≤ A := by linarith
    refine le_trans ?_ (intervalIntegral.integral_mono_interval (neg_le_neg hAT) hAA hAT
      (Eventually.of_forall (fun s => mul_nonneg (sq_nonneg _) (hn s)))
      ((hw.mul hE).intervalIntegrable _ _))
    apply intervalIntegral.integral_mono_on hAA ((hE.div_const 4).intervalIntegrable _ _)
      ((hw.mul hE).intervalIntegrable _ _)
    intro s hs
    have h₁ : |s| / T ≤ 1 / 2 := (div_le_iff₀ ht).2 (by linarith [abs_le.mpr hs])
    have h₂ : 1 / 4 ≤ (1 - |s| / T)^2 := by nlinarith
    simp only [Pi.mul_apply]
    linarith only [mul_le_mul_of_nonneg_right h₂ (hn s)]
  have hsmall : 8 / T < rawIntegral (grEnergy B C) A / 16 := by
    rw [div_lt_iff₀ ht]
    linarith only [(div_lt_iff₀ he).mp hlarge]
  linarith only [gr_tent_bound h ht, hlow, hsmall]

end

section
variable {u b : Point → ℝ} {γ : ℝ → Point} {r B C : ℝ → ℝ} {A : ℝ}
  {i a : Fin 3} {ε : ℝ}

private theorem cf_raw_blowup {F D : ℝ → ℝ} (hd : ∀ t, HasDerivAt F (D t) t)
    (hg : ∀ᶠ t in atTop, 0 < F t ∧ (F t)^2/16 ≤ D t) : False := by
  obtain ⟨a,ha⟩ := eventually_atTop.mp hg
  let b := a + 16*(F a)⁻¹
  have hv : 0 < F a := (ha a le_rfl).1
  have hab : a < b := lt_add_of_pos_right _ (by positivity)
  have hi (t : ℝ) (ht : a ≤ t) := (hd t).inv (ha t ht).1.ne'
  obtain ⟨t,ht,he⟩ := exists_hasDerivAt_eq_slope F⁻¹ (fun t => -D t / (F t)^2) hab
    (fun x hx => (hi x hx.1).continuousAt.continuousWithinAt) (fun x hx => hi x hx.1.le)
  have hs : (F⁻¹ b - F⁻¹ a) / (b-a) ≤ -(1/16:ℝ) := by
    rw [← he, div_le_iff₀ (pow_pos (ha t ht.1.le).1 2)]
    linarith only [(ha t ht.1.le).2]
  rw [div_le_iff₀ (sub_pos.mpr hab), Pi.inv_apply, Pi.inv_apply] at hs
  have hp := inv_pos.mpr (ha b hab.le).1
  unfold b at hs hp
  linarith only [hs,hp]

private theorem cf_mass_cont (h : GRData r B C) : Continuous (grEnergy B C) :=
  (continuous_const.mul (h.cB.pow 2)).add h.cC

private theorem gr_raw_gap (h : GRData r B C) (ha : 0 < A)
    (he : 0 < rawIntegral (grEnergy B C) A) :
    ∃ δ : ℝ, 0 < δ ∧ ∃ᶠ T in atTop, rawIntegral r T < -δ := by
  let G := grEnergy B C
  let F := rawIntegral G
  have hc : Continuous G := cf_mass_cont h
  have hD (t : ℝ) : HasDerivAt F (G t + G (-t)) t := by
    let P := fun x : ℝ => ∫ y in (0:ℝ)..x, G y
    have hP (x : ℝ) : HasDerivAt P (G x) x :=
      intervalIntegral.integral_hasDerivAt_right (hc.intervalIntegrable _ _)
        (hc.stronglyMeasurableAtFilter _ _) hc.continuousAt
    have hF : F = fun x => P x - P (-x) := funext fun x =>
      (intervalIntegral.integral_interval_sub_left (hc.intervalIntegrable 0 x)
        (hc.intervalIntegrable 0 (-x)) (μ := volume)).symm
    rw [hF]
    simpa using! (hP t).sub ((hP (-t)).comp t (hasDerivAt_id' t).neg)
  have hsq (t : ℝ) : (B t - B (-t))^2 ≤ G t + G (-t) := by
    unfold G grEnergy
    linarith only [h.nonneg t, h.nonneg (-t), sq_nonneg (B t + B (-t))]
  have hm : Monotone F := monotone_of_hasDerivAt_nonneg
    (f' := fun t => G t + G (-t)) hD (fun t => (sq_nonneg _).trans (hsq t))
  change 0 < F A at he
  refine ⟨min A (F A / 2), lt_min ha (by positivity), ?_⟩
  by_contra hn
  apply cf_raw_blowup (D := fun t => G t + G (-t)) hD
  filter_upwards [not_frequently.mp hn, eventually_ge_atTop A] with t ht hat
  have hFt := hm hat
  refine ⟨he.trans_le hFt, le_trans ?_ (hsq t)⟩
  have hdiff (s : ℝ) : HasDerivAt (fun y => 2*B y) (r s + G s) s := by
    convert (h.ode s).const_mul 2 using 1
    unfold G; ring
  have hsum : rawIntegral r t + F t = 2*B t - 2*B (-t) := by
    unfold F rawIntegral
    rw [← intervalIntegral.integral_add (h.cr.intervalIntegrable _ _) (hc.intervalIntegrable _ _)]
    exact intervalIntegral.integral_eq_sub_of_hasDerivAt (f' := fun s => r s + G s)
      (fun s _ => hdiff s) ((h.cr.add hc).intervalIntegrable _ _)
  have hq : F t/4 ≤ B t - B (-t) := by
    linarith only [ht,hsum,hFt,min_le_right A (F A / 2)]
  have hq' := pow_le_pow_left₀ (by linarith only [he,hFt] : 0 ≤ F t/4) hq 2
  linarith only [hq']

private theorem gr_dichotomy (h : GRData r B C) :
    (∀ s, B s = 0 ∧ C s = 0) ∨ Deficit r := by
  by_cases hz : ∀ s, B s = 0 ∧ C s = 0
  · exact Or.inl hz
  right
  obtain ⟨s,hs⟩ := not_forall.mp hz
  have hn (t : ℝ) : 0 ≤ grEnergy B C t :=
    add_nonneg (mul_nonneg zero_le_two (sq_nonneg _)) (h.nonneg t)
  have he : 0 < grEnergy B C s := by
    by_contra! hc
    unfold grEnergy at hc
    exact hs ⟨by nlinarith [h.nonneg s], by nlinarith [h.nonneg s]⟩
  let A := |s| + 1
  have ha : 0 < A := by unfold A; positivity
  have hi : 0 < rawIntegral (grEnergy B C) A := by
    apply intervalIntegral.integral_pos (by linarith : -A < A) (cf_mass_cont h).continuousOn
      (fun t _ => hn t)
    exact ⟨s, abs_le.mp (by unfold A; linarith), he⟩
  obtain ⟨a,hap,hta⟩ := gr_tent_gap h ha hi
  obtain ⟨d,hd,hrd⟩ := gr_raw_gap h ha hi
  exact ⟨min a d, lt_min hap hd,
    hta.mono (fun _ ht => ht.trans_le (neg_le_neg (min_le_left a d))),
    hrd.mono (fun _ ht => ht.trans_le (neg_le_neg (min_le_right a d)))⟩

private theorem gr_incompatible (ha : Averaged r) (hd : Deficit r) : False := by
  obtain ⟨δ,hδ,ht,hr⟩ := hd
  rcases ha with h | h
  · obtain ⟨_,hl,hu⟩ := ((h δ hδ).and_eventually ht).exists
    exact hu.not_ge hl
  · obtain ⟨_,hu,hl⟩ := (hr.and_eventually (h δ hδ)).exists
    exact hu.not_ge hl

end

section
variable {u b : Point → ℝ} {γ : ℝ → Point} {r B C : ℝ → ℝ} {A : ℝ}
  {i a : Fin 3} {ε : ℝ}

private theorem gr_zero_iff (hp : ∀ p, 0 < u p) (b : Point → ℝ) (γ : ℝ → Point) :
    (∀ s, grB u b γ s = 0 ∧ grC u b γ s = 0) ↔ ∀ s, RigidAt u b (γ s) := by
  constructor
  · intro h s
    obtain ⟨hB, hC⟩ := h s
    have hne := (hp (γ s)).ne'
    have hs : sD 0 b (γ s) ^ 2 + sD 1 b (γ s) ^ 2 = 0 := by
      exact (mul_eq_zero.mp ((div_eq_zero_iff.mp hC).resolve_right (by norm_num))).resolve_left
        (pow_ne_zero 4 hne)
    obtain ⟨h₀, h₁⟩ := (add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)).mp hs
    have h₀' := sq_eq_zero_iff.mp h₀
    refine ⟨h₀', sq_eq_zero_iff.mp h₁, ?_⟩
    simpa only [grB, h₀', mul_zero, zero_div, sub_zero, mul_eq_zero, hne, false_or] using hB
  · intro h s
    obtain ⟨h₀, h₁, hd⟩ := h s
    simp [grB, grC, sD, h₀, h₁, hd]

private theorem grJac_constant {f : ℝ → ℝ} (h : ∀ s, HasDerivAt f 0 s) (s : ℝ) :
    f s = f 0 :=
  is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) s 0

private theorem grJac_scale (hu : ContDiff ℝ 2 u) {a : ℝ → ℝ}
    (hd : ∀ s, HasDerivAt γ (a s • transverse b (γ s)) s)
    (hr : ∀ s, RigidAt u b (γ s)) (s : ℝ) : u (γ s) = u (γ 0) := by
  apply grJac_constant (f := u ∘ γ) _ s
  intro t
  have h := (hu.differentiable (by norm_num) (γ t)).hasFDerivAt.comp_hasDerivAt t (hd t)
  exact h.congr_deriv (by rw [map_smul, (hr t).2.2, smul_zero])

private theorem gr_flat (hu : ContDiff ℝ 2 u) (hγ : FullRay u b γ)
    (h : GRData (affineRicci u b γ) (grB u b γ) (grC u b γ))
    (hz : ∀ s, grB u b γ s = 0 ∧ grC u b γ s = 0)
    (hr : ∀ s, RigidAt u b (γ s)) :
    ∀ s, u (γ s) = u (γ 0) ∧ (γ s).1 = (γ 0).1 + u (γ 0)^2 * s ∧
      affineRicci u b γ s = 0 := by
  have hc := grJac_scale (a := fun t => u (γ t)^2) hu hγ hr
  have ht (s : ℝ) : HasDerivAt (fun t => (γ t).1 - u (γ 0)^2 * t) 0 s := by
    have hf := (ContinuousLinearMap.fst ℝ ℝ E).hasFDerivAt.comp_hasDerivAt s (hγ s)
    apply (hf.fun_sub ((hasDerivAt_id' s).const_mul (u (γ 0)^2))).congr_deriv
    simp [hc, transverse, normalDir]
  have hB : grB u b γ = fun _ => 0 := funext (fun t => (hz t).1)
  intro s
  refine ⟨hc s, ?_, ?_⟩
  · have he := grJac_constant ht s
    simpa only [mul_zero, sub_zero, sub_eq_iff_eq_add] using he
  · have hd := h.ode s
    rw [hB] at hd
    have he := hd.unique (hasDerivAt_const s (0 : ℝ))
    simpa [grEnergy, (hz s).2] using he

private theorem gr_fiber (hb : ContDiff ℝ 2 b) (hr : ∀ p, RigidAt u b p) :
    ∀ p, b p = b (p.1, p.2 2 • leg 2) := by
  intro p
  let q : Point := (p.1, p.2 2 • leg 2)
  let v : Point := p.2 0 • ((0,leg 0) : Point) + p.2 1 • ((0,leg 1) : Point)
  have hp : q + v = p := by
    apply Prod.ext
    · simp [q, v]
    · ext i
      fin_cases i <;> simp [q, v, leg]
  let L : ℝ → Point := fun t => q + t • v
  have hd (t : ℝ) : HasDerivAt L v t := by
    simpa only [one_smul] using ((hasDerivAt_id' t).smul_const v).const_add q
  have hz (t : ℝ) : HasDerivAt (b ∘ L) 0 t := by
    apply ((hb.differentiable (by norm_num) (L t)).hasFDerivAt.comp_hasDerivAt t (hd t)).congr_deriv
    unfold v
    rw [map_add, map_smul, map_smul, (hr (L t)).1, (hr (L t)).2.1]
    simp
  simpa only [Function.comp_apply, L, one_smul, hp, zero_smul, add_zero] using grJac_constant hz 1

private theorem gr_decay (hf : ∀ p, b p = b (p.1, p.2 2 • leg 2))
    (hd : ∀ t z : ℝ, Tendsto (fun x : ℝ => b (t, x • leg 0 + z • leg 2)) atTop (𝓝 0)) :
    b = 0 := by
  funext p
  have he : (fun x : ℝ => b (p.1, x • leg 0 + p.2 2 • leg 2)) = fun _ => b p := by
    funext x
    rw [hf (p.1, _), hf p]
    simp [leg]
  have h := hd p.1 (p.2 2)
  rw [he] at h
  exact tendsto_nhds_unique tendsto_const_nhds h

private theorem gr_exists (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b)
    (hr : ∀ p, RigidAt u b p) (hf : ∀ p, b p = b (p.1, p.2 2 • leg 2))
    (p : Point) : ∃ γ : ℝ → Point, γ 0 = p ∧ FullRay u b γ := by
  let a := u p ^ 2
  let f : ℝ → ℝ := fun s => a * b (p.1 + a*s, (p.2 2 + a*s) • leg 2)
  let F : ℝ → ℝ := fun s => ∫ t in (0 : ℝ)..s, f t
  let γ : ℝ → Point := fun s => (p.1 + a*s, p.2 + (F s • leg 0 + (a*s) • leg 2))
  have h0 : γ 0 = p := by simp [γ, F]
  have hcont : Continuous f := by
    unfold f
    exact continuous_const.mul (hb.continuous.comp (by fun_prop))
  have hF (s : ℝ) : HasDerivAt F (f s) s :=
    intervalIntegral.integral_hasDerivAt_right (hcont.intervalIntegrable 0 s)
      (hcont.stronglyMeasurableAtFilter _ _) hcont.continuousAt
  have hγ (s : ℝ) : HasDerivAt γ (a • transverse b (γ s)) s := by
    have ha : HasDerivAt (fun t => a*t) a s := by simpa using (hasDerivAt_id' s).const_mul a
    have he : f s = a * b (γ s) := by
      rw [hf (γ s)]
      simp [f, γ, leg]
    apply ((ha.const_add p.1).prodMk ((((hF s).smul_const (leg 0)).fun_add
      (ha.smul_const (leg 2))).const_add p.2)).congr_deriv
    simp [he, transverse, normalDir, smul_add, smul_smul]
  refine ⟨γ, h0, fun s => ?_⟩
  have hc := grJac_scale (a := fun _ => a) hu hγ (fun t => hr (γ t)) s
  rw [hc, h0]
  exact hγ s

end

section
variable {u b : Point → ℝ} {γ : ℝ → Point}

private theorem gr_space_deriv (hb : ContDiff ℝ 2 b) (hh : ∀ p : Point, b p = b (p.1,0)) (p v : Point) :
    fderiv ℝ b p v = v.1 * fderiv ℝ b p (1,0) := by
  have he : b ∘ (fun z : Point => (z.1, p.2)) = b := by
    funext z
    exact (hh (z.1, p.2)).trans (hh z).symm
  have hd := ((hb.differentiable (by norm_num)) p).hasFDerivAt.comp p
    ((hasFDerivAt_fst (𝕜 := ℝ)).prodMk (hasFDerivAt_const p.2 p))
  rw [he] at hd
  calc
    fderiv ℝ b p v = fderiv ℝ b p (v.1, 0) := DFunLike.congr_fun hd.fderiv v
    _ = fderiv ℝ b p (v.1 • ((1, 0) : Point)) := by simp
    _ = _ := by rw [map_smul, smul_eq_mul]

private theorem gr_inertial (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hh : ∀ p : Point, b p = b (p.1,0)) (hc : ∀ p, u p = u 0)
    {p v : Point} (hv : 0 < v.1) (hn : metric u b p v v = 0)
    (hs : ContDiff ℝ 2 γ)
    (hd : ∀ s, deriv γ s = (v.1, v.2 - (b p * v.1) • leg 0 + (b (γ s) * v.1) • leg 0)) :
    NullGeodesic u b γ := by
  refine ⟨hs, fun s => ?_⟩
  dsimp only
  have hnull : metric u b (γ s) (deriv γ s) (deriv γ s) = 0 := by
    simpa only [metric, hd, add_sub_cancel_right, hc] using hn
  refine ⟨by rw [hd]; exact hv, hnull, fun D => ?_⟩
  rw [gr_nulld hu hb hp hnull, gr_space_deriv hb hh _ D]
  have db := ((hb.differentiable (by norm_num)) (γ s)).hasFDerivAt.comp_hasDerivAt s
    ((hs.differentiable (by norm_num)) s).hasDerivAt
  rw [gr_space_deriv hb hh _ (deriv γ s), hd] at db
  let W := v.2 - (b p * v.1) • leg 0
  have d := ((((db.mul_const D.1).mul_const (inner ℝ W (leg 0))).const_sub
    (inner ℝ W D.2)).const_add (-(v.1 * D.1))).div_const (u 0 ^ 2)
  simp only [metric, hd, add_sub_cancel_right, hc, mul_zero, zero_smul, sub_zero,
    neg_zero, zero_add, inner_sub_right, real_inner_smul_right]
  convert d using 1
  dsimp [W]
  ring

end

section
variable {u b : Point → ℝ}

private theorem gr_flat_ricci (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b)
    (hh : ∀ p : Point, b p = b (p.1,0)) (hc : ∀ p, u p = u 0) (p v : Point) : ricciAt u b p v = 0 := by
  have hdu (z : Point) : fderiv ℝ u z = 0 := by
    rw [show u = fun _ => u 0 from funext hc]
    simp
  have hbr (a c d : Index) (z : Point) : bracket u b a c d z = 0 := by
    unfold bracket VectorField.lieBracket
    rw [ct_tetrad_deriv hu hb, ct_tetrad_deriv hu hb, hdu]
    have hs (i : Fin 3) : fderiv ℝ b z (tetrad u b (some i) z) = 0 := by
      rw [gr_space_deriv hb hh]
      simp [tetrad]
    cases a <;> cases c <;> simp [hs, metric]
  have hconn (a c d : Index) : conn u b a c d = fun _ => 0 := by
    funext z
    simp [conn, hbr]
  simp [ricciAt, ricci, riemann, D, hconn]

end

section
variable {u b : Point → ℝ} {γ : ℝ → Point}

private theorem gr_reverse (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (hh : ∀ p : Point, b p = b (p.1,0)) (hc : ∀ p, u p = u 0) :
    CompleteNullANEC u b := by
  constructor
  · intro p v hv hn
    obtain ⟨γ, h0, hv0, hs, hd⟩ := gr_straight hb hh p v
    exact ⟨γ, h0, hv0, gr_inertial hu hb hp hh hc hv hn hs hd⟩
  · intro γ _ _
    right
    intro δ hδ
    exact Eventually.of_forall fun T => by
      simpa [rawIntegral, gr_flat_ricci hu hb hh hc] using hδ.le

end

private theorem gr_core {u b : Point → ℝ}
    (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p) :
    (∀ γ : ℝ → Point, FullRay u b γ → AffineNullLine u b γ ∧
      ((∀ s, RigidAt u b (γ s) ∧ u (γ s) = u (γ 0) ∧
        (γ s).1 = (γ 0).1 + u (γ 0)^2 * s ∧ affineRicci u b γ s = 0) ∨
       Deficit (affineRicci u b γ))) ∧
    (CompleteANEC u b ↔ ∀ p, RigidAt u b p) ∧
    (CompleteANEC u b →
      (∀ p, b p = b (p.1, p.2 2 • leg 2)) ∧
      ((∀ t z : ℝ, Tendsto (fun x : ℝ => b (t, x • leg 0 + z • leg 2)) atTop (𝓝 0)) → b = 0)) := by
  have hline : ∀ γ : ℝ → Point, FullRay u b γ → AffineNullLine u b γ ∧
      ((∀ s, RigidAt u b (γ s) ∧ u (γ s) = u (γ 0) ∧
        (γ s).1 = (γ 0).1 + u (γ 0)^2 * s ∧ affineRicci u b γ s = 0) ∨
       Deficit (affineRicci u b γ)) := by
    intro γ hγ
    obtain ⟨hc, hgeo⟩ := gr_geodesic hu hb hp hγ
    have hray : grRay u b 2 1 γ := by simpa [grRay, grK, transverse, FullRay] using hγ
    refine ⟨⟨⟨hc, ?_⟩, fun s => (hgeo s).2.2.1,
      gr_achronal hb hp (i := 2) (fun h => False.elim (by contradiction)) (.inl rfl) hray⟩, ?_⟩
    · intro s
      exact ⟨(hgeo s).1, (hgeo s).2.1, (hgeo s).2.2.2⟩
    · have hd := gr_transport hu hb hp hγ
      rcases gr_dichotomy hd with hz | hdef
      · have hr := (gr_zero_iff hp b γ).mp hz
        exact .inl fun s => ⟨hr s, gr_flat hu hγ hd hz hr s⟩
      · exact .inr hdef
  have hr : CompleteANEC u b → ∀ p, RigidAt u b p := by
    intro h p
    obtain ⟨γ, rfl, hγ, ha⟩ := h p
    rcases (hline γ hγ).2 with hflat | hdef
    · exact (hflat 0).1
    · exact (gr_incompatible ha hdef).elim
  refine ⟨hline, ⟨hr, ?_⟩, ?_⟩
  · intro h p
    obtain ⟨γ, h0, hγ⟩ := gr_exists hu hb h (gr_fiber hb h) p
    refine ⟨γ, h0, hγ, .inl ?_⟩
    have hs := fun s => h (γ s)
    have hf := gr_flat hu hγ (gr_transport hu hb hp hγ) ((gr_zero_iff hp b γ).mpr hs) hs
    have hz : affineRicci u b γ = fun _ => 0 := funext fun s => (hf s).2.2
    intro δ hδ
    rw [hz]
    exact (Eventually.of_forall fun T => by simpa [tentIntegral] using hδ.le).frequently
  · intro h
    have hf := gr_fiber hb (hr h)
    exact ⟨hf, gr_decay hf⟩

private theorem gr_direction {u b : Point → ℝ} {i : Fin 3} {ε : ℝ}
    (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p)
    (h : CompleteNullANEC u b) (hi : grAxis b i) (he : ε = 1 ∨ ε = -1) :
    ∀ p, sD 0 b p = 0 ∧ sD (grJ i) b p = 0 ∧ fderiv ℝ u p (grK b i ε p) = 0 := by
  intro p
  obtain ⟨γ, rfl, hgeo, hγ⟩ := gr_project hu hb hp hi he h p
  have ha := h.2 γ hgeo (gr_achronal hb hp hi he hγ)
  have hr : (fun s => ricciAt u b (γ s) (deriv γ s)) =
      (fun s => u (γ s)^2 * grRic u b i ε (γ s)) := by
    funext s
    rw [(hγ s).deriv, gr_ricciAt hp b i he]
  rw [hr] at ha
  rcases gr_dichotomy (gr_ray_transport hu hb hp hi he hγ) with hz | hdef
  · obtain ⟨hB, hC⟩ := hz 0
    have hu0 := (hp (γ 0)).ne'
    have hsq : sD 0 b (γ 0) ^ 2 + sD (grJ i) b (γ 0) ^ 2 = 0 := by
      simpa [grRayC, hu0] using hC
    have h0 : sD 0 b (γ 0) = 0 := by nlinarith [sq_nonneg (sD (grJ i) b (γ 0))]
    refine ⟨h0, ?_, ?_⟩
    · simpa [h0] using hsq
    · simpa [grRayB, grOpt, h0, hu0] using hB
  · exact (gr_incompatible ha hdef).elim

private theorem gr_forward {u b : Point → ℝ}
    (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p) (h : CompleteNullANEC u b) :
    (∀ p : Point, b p = b (p.1,0)) ∧ (∀ p, u p = u 0) := by
  have hi2 : grAxis b 2 := fun h => False.elim (by contradiction)
  have hi1 : grAxis b 1 := fun h => False.elim (by contradiction)
  have hz := gr_direction hu hb hp h hi2 (ε := 1) (.inl rfl)
  have hy := gr_direction hu hb hp h hi1 (ε := 1) (.inl rfl)
  have hd : ∀ p j, sD j b p = 0 := by
    intro p j
    fin_cases j
    · exact (hz p).1
    · exact (hz p).2.1
    · exact (hy p).2.1
  have hh := gr_homogeneity hb hd
  have hx := gr_direction hu hb hp h (i := 0) (fun _ => ⟨hh, hd⟩) (ε := 1) (.inl rfl)
  have hn := gr_direction hu hb hp h hi2 (ε := -1) (.inr rfl)
  refine ⟨hh, gr_const hu b ?_ ?_ ?_ ?_⟩
  · exact fun p => by simpa [grK] using (hz p).2.2
  · exact fun p => by simpa [grK, sub_eq_add_neg] using (hn p).2.2
  · exact fun p => by simpa [grK] using (hy p).2.2
  · exact fun p => by simpa [grK] using (hx p).2.2

theorem global_invariant_rigidity {u b : Point → ℝ}
    (hu : ContDiff ℝ 2 u) (hb : ContDiff ℝ 2 b) (hp : ∀ p, 0 < u p) :
    (∀ γ : ℝ → Point, FullRay u b γ → AffineNullLine u b γ ∧
      ((∀ s, RigidAt u b (γ s) ∧ u (γ s) = u (γ 0) ∧
        (γ s).1 = (γ 0).1 + u (γ 0)^2 * s ∧ affineRicci u b γ s = 0) ∨
       Deficit (affineRicci u b γ))) ∧
    (CompleteANEC u b ↔ ∀ p, RigidAt u b p) ∧
    (CompleteANEC u b →
      (∀ p, b p = b (p.1, p.2 2 • leg 2)) ∧
      ((∀ t z : ℝ, Tendsto (fun x : ℝ => b (t, x • leg 0 + z • leg 2)) atTop (𝓝 0)) → b = 0)) ∧
    (CompleteNullANEC u b ↔ (∀ p : Point, b p = b (p.1,0)) ∧ (∀ p, u p = u 0)) ∧
    (CompleteNullANEC u b →
      ContDiff ℝ 2 (translated b) ∧ ContDiff ℝ 2 (translated (-b)) ∧
      Function.LeftInverse (translated (-b)) (translated b) ∧
      Function.RightInverse (translated (-b)) (translated b) ∧
      ∀ p v w : Point,
        metric u b p v w = metric (fun _ => u 0) 0 (translated b p)
          (fderiv ℝ (translated b) p v) (fderiv ℝ (translated b) p w)) := by
  obtain ⟨hline, hiff, hf⟩ := gr_core hu hb hp
  have hforward := gr_forward hu hb hp
  exact ⟨hline, hiff, hf, ⟨hforward, fun h => gr_reverse hu hb hp h.1 h.2⟩,
    fun h => gr_pullback hb (hforward h).1 (hforward h).2⟩

end Flow
end Slice
end
