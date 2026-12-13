import Mathlib
open scoped ContDiff
open Filter Topology
noncomputable section
namespace Axial
abbrev Ix := Fin 4
abbrev Point := Ix → ℝ
abbrev Scalar := Point → ℝ
abbrev Tensor := Point → Ix → Ix → ℝ
abbrev Profile := ℝ × ℝ → ℝ

def axis (t x : ℝ) : Point := ![t,x,0,0]
def shift (B : Profile) (X : ℝ → ℝ) (p : Point) :=
  B (p 0, (p 1 - X (p 0))^2 + p 2^2 + p 3^2)
def metric (B : Profile) (X : ℝ → ℝ) : Tensor := fun p =>
  let b := shift B X p
  ![![b^2-1,-b,0,0],![-b,1,0,0],![0,0,1,0],![0,0,0,1]]
def quad (g : Tensor) (p v : Point) := ∑ i, ∑ j, g p i j * v i * v j

def inverse (B : Profile) (X : ℝ → ℝ) : Tensor := fun p =>
  let b := shift B X p
  ![![-1,-b,0,0],![-b,1-b^2,0,0],![0,0,1,0],![0,0,0,1]]

def coordD (i : Ix) (z : Scalar) (p : Point) : ℝ :=
  deriv (fun r : ℝ => z (p + r • Pi.single i (1 : ℝ))) 0

def conn (g gi : Tensor) (k i j : Ix) (p : Point) : ℝ :=
  (∑ l : Ix, gi p k l * (coordD i (fun z => g z j l) p +
    coordD j (fun z => g z i l) p - coordD l (fun z => g z i j) p)) / 2

def ric (g gi : Tensor) : Tensor := fun p i j =>
  ∑ k : Ix, (coordD k (conn g gi k i j) p - coordD j (conn g gi k i k) p +
    ∑ l : Ix, (conn g gi k i j p * conn g gi l k l p -
      conn g gi k i l p * conn g gi l j k p))

def curvature (B : Profile) (X : ℝ → ℝ) := ric (metric B X) (inverse B X)


/-- R^k{}_{i l j} in the global (t,x,y,z) chart. -/
def riemann (g gi : Tensor) (p : Point) (k i l j : Ix) : ℝ :=
  coordD l (conn g gi k i j) p - coordD j (conn g gi k i l) p +
    ∑ m : Ix, (conn g gi k m l p * conn g gi m i j p -
      conn g gi k m j p * conn g gi m i l p)

def center (v t : ℝ) := v*t
def off (v a ε t : ℝ) := v*t + ε*a
def factor (κ l : ℝ) := (1 - κ*l)⁻¹
def clock (κ ε l : ℝ) := ε * (-Real.log (1 - κ*l) / κ)
def gen (v a κ ε l : ℝ) : Point := axis (clock κ ε l) (off v a ε (clock κ ε l))
def K (v κ ε l : ℝ) : Point := ![ε * factor κ l, ε * factor κ l * v, 0, 0]
def rate (a d : ℝ) := -(2*a*d)
/-- The curve cannot even have a continuous endpoint in this chart. -/
def NoEndpoint (γ : ℝ → Point) (L : ℝ) :=
  ¬ ∃ P : ℝ → Point, ContinuousAt P L ∧ P =ᶠ[𝓝[<] L] γ

/-- In any putative regular endpoint chart, the positions, affine tangents and
    Ricci coefficients cannot all continue continuously preserving the contraction. -/
def NoRegularData (scalar : ℝ → ℝ) (L : ℝ) :=
  ¬ ∃ (P V : ℝ → Point) (A : Tensor), ContinuousAt P L ∧ ContinuousAt V L ∧
    (∀ i j, ContinuousAt (fun p => A p i j) (P L)) ∧
    (fun l => quad A (P l) (V l)) =ᶠ[𝓝[<] L] scalar


/-- Along the horizon the fixed screen vectors ∂y and ∂z are parallel to
    themselves; the diagonal tidal curvature is R^A{}_{i A j} K^i K^j. -/
def tidal (g gi : Tensor) (p k : Point) (A : Ix) :=
  ∑ i, ∑ j, riemann g gi p A i A j * k i * k j

def ParallelScreen (g gi : Tensor) (p k : Point) (A : Ix) :=
  ∀ m, (∑ i, conn g gi m i A p * k i) = 0

/-- Affinely parametrized in the full chart on the open half-line l < L. -/
def GeodesicTo (g gi : Tensor) (γ k : ℝ → Point) (L : ℝ) : Prop :=
  ∀ l < L, HasDerivAt γ (k l) l ∧ ∀ m, HasDerivAt (fun r => k r m)
    (-(∑ i, ∑ j, conn g gi m i j (γ l) * k l i * k l j)) l


def primitive (u : ℝ → ℝ) (l : ℝ) := ∫ s in (0:ℝ)..l, u s


def affineParam (κ ε t : ℝ) := (1 - Real.exp (-(κ * (ε*t)))) / κ

def along (g gi : Tensor) (γ k : ℝ → Point) (l : ℝ) := quad (ric g gi) (γ l) (k l)

/-- ε=+1 points toward the future front endpoint; ε=-1 toward the past rear endpoint.
    Affine zero is at t=0; the initial signed time component is ε. -/
structure SingularRay (g gi : Tensor) (v a κ ε d : ℝ) : Prop where
  positive : 0 < κ
  endpoint : 0 < 1 / κ
  origin : gen v a κ ε 0 = axis 0 (ε*a) ∧ K v κ ε 0 0 = ε
  covers : ∀ t, affineParam κ ε t < 1 / κ ∧ clock κ ε (affineParam κ ε t) = t ∧
    factor κ (affineParam κ ε t) = Real.exp (κ * (ε*t))
  geodesic : GeodesicTo g gi (gen v a κ ε) (K v κ ε) (1 / κ)
  sign : ∀ l < 1 / κ, 0 < ε * K v κ ε l 0
  null : ∀ l < 1 / κ, quad g (gen v a κ ε l) (K v κ ε l) = 0
  parallel : ∀ l < 1 / κ, ∀ A : Ix, A = 2 ∨ A = 3 →
    ParallelScreen g gi (gen v a κ ε l) (K v κ ε l) A ∧
    tidal g gi (gen v a κ ε l) (K v κ ε l) A = 2 * (factor κ l)^2 * d
  ricci : ∀ l < 1 / κ, along g gi (gen v a κ ε) (K v κ ε) l = 4 * (factor κ l)^2 * d
  time_escape : Tendsto (fun l => ε * gen v a κ ε l 0) (𝓝[<] (1 / κ)) atTop
  blowup : Tendsto (along g gi (gen v a κ ε) (K v κ ε)) (𝓝[<] (1 / κ)) atBot
  integrals : Tendsto (primitive (along g gi (gen v a κ ε) (K v κ ε))) (𝓝[<] (1 / κ)) atBot ∧
    Tendsto (primitive (primitive (along g gi (gen v a κ ε) (K v κ ε)))) (𝓝[<] (1 / κ)) atBot
  noEndpoint : NoEndpoint (gen v a κ ε) (1 / κ)
  noRegularData : NoRegularData (along g gi (gen v a κ ε) (K v κ ε)) (1 / κ)

def alcShape (v σ R s : ℝ) := v *
  ((Real.tanh (σ * (Real.sqrt s + R)) - Real.tanh (σ * (Real.sqrt s - R))) /
   (2 * Real.tanh (σ * R)))

def alcB (v σ R : ℝ) : Profile := fun p => alcShape v σ R p.2

structure Regular (B : Profile) (X : ℝ → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ B
  center : ContDiff ℝ ∞ X

def bs (B : Profile) (t s : ℝ) := deriv (fun r => B (t,r)) s
def speed (B : Profile) (X : ℝ → ℝ) (t x : ℝ) := 1 + B (t,(x-X t)^2)
def bx (B : Profile) (X : ℝ → ℝ) (t x : ℝ) := 2*(x-X t)*bs B t ((x-X t)^2)
def tangent (B : Profile) (X : ℝ → ℝ) (t x w : ℝ) : Point := ![w,w*speed B X t x,0,0]
def Ray (B : Profile) (X x : ℝ → ℝ) := ∀ t, HasDerivAt x (speed B X t (x t)) t

theorem ric_trace (B : Profile) (X : ℝ → ℝ) (p : Point) (i j : Ix) :
    curvature B X p i j = ∑ k, riemann (metric B X) (inverse B X) p k i k j := by
  have sym (k i j : Ix) : conn (metric B X) (inverse B X) k i j p =
      conn (metric B X) (inverse B X) k j i p := by
    have e : (fun x => metric B X x i j) = (fun x => metric B X x j i) := by
      funext x; fin_cases i <;> fin_cases j <;> rfl
    unfold conn
    congr 1
    apply Finset.sum_congr rfl
    intro l _
    rw [e, add_comm]
  unfold curvature ric riemann
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib]
  congr 1
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro l _
  rw [sym k j l]
  ring
namespace Chart

private def cf_e (i : Ix) : Point := Pi.single i (1:ℝ)

private theorem cf_line (p : Point) (i : Ix) :
    HasDerivAt (fun r : ℝ => p + r • cf_e i) (cf_e i) 0 := by
  simpa using (((hasDerivAt_id (0:ℝ)).smul_const (cf_e i)).const_add p)

private theorem cf_D {z : Scalar} (hz : ContDiff ℝ ∞ z) (i : Ix) (p : Point) :
    coordD i z p = fderiv ℝ z p (cf_e i) := by
  have h := ((hz.differentiable (by simp)) _).hasFDerivAt.comp_hasDerivAt (0:ℝ) (cf_line p i)
  simpa [coordD, Function.comp_def, cf_e] using h.deriv

private theorem cf_dir {z : Scalar} (hz : ContDiff ℝ ∞ z) (i : Ix) (p : Point) :
    HasDerivAt (fun r : ℝ => z (p + r • cf_e i)) (coordD i z p) 0 := by
  rw [cf_D hz]
  simpa [Function.comp_def] using
    ((hz.differentiable (by simp)) _).hasFDerivAt.comp_hasDerivAt (0:ℝ) (cf_line p i)

private theorem cf_smooth {z : Scalar} (hz : ContDiff ℝ ∞ z) (i : Ix) :
    ContDiff ℝ ∞ (coordD i z) := by
  rw [show coordD i z = fun p => fderiv ℝ z p (cf_e i) from funext (cf_D hz i)]
  exact (contDiff_infty_iff_fderiv.mp hz).2.clm_apply contDiff_const

private theorem cf_snd {z : Scalar} (hz : ContDiff ℝ ∞ z) (i j : Ix) (p : Point) :
    coordD i (coordD j z) p = fderiv ℝ (fderiv ℝ z) p (cf_e i) (cf_e j) := by
  rw [cf_D (cf_smooth hz j), show coordD j z = fun x => fderiv ℝ z x (cf_e j)
    from funext (cf_D hz j)]
  have hd := ((contDiff_infty_iff_fderiv.mp hz).2.differentiable (by simp)) p
  rw [fderiv_clm_apply hd (differentiableAt_const _)]
  simp

private theorem cf_symm {z : Scalar} (hz : ContDiff ℝ ∞ z) (i j : Ix) (p : Point) :
    coordD i (coordD j z) p = coordD j (coordD i z) p := by
  rw [cf_snd hz, cf_snd hz]
  exact (hz.contDiffAt.isSymmSndFDerivAt (by simp)) _ _

structure Jet where
  v : Scalar
  d : Ix → Scalar
  ok : ∀ (i : Ix) (p : Point),
    HasDerivAt (fun r : ℝ => v (p + r • cf_e i)) (d i p) 0

def c (x : ℝ) : Jet := ⟨fun _ => x, fun _ _ => 0, fun _ _ => hasDerivAt_const _ _⟩
instance : Add Jet := ⟨fun x y => ⟨fun p => x.v p + y.v p, fun i p => x.d i p + y.d i p,
  fun i p => (x.ok i p).add (y.ok i p)⟩⟩
instance : Sub Jet := ⟨fun x y => ⟨fun p => x.v p - y.v p, fun i p => x.d i p - y.d i p,
  fun i p => (x.ok i p).sub (y.ok i p)⟩⟩
instance : Neg Jet := ⟨fun x => ⟨fun p => -x.v p, fun i p => -x.d i p,
  fun i p => (x.ok i p).neg⟩⟩
instance : Mul Jet := ⟨fun x y => ⟨fun p => x.v p * y.v p,
  fun i p => x.d i p * y.v p + x.v p * y.d i p, fun i p => by
    simpa only [zero_smul, add_zero, Pi.mul_def] using (x.ok i p).mul (y.ok i p)⟩⟩

@[simp] lemma cv (r : ℝ) (p : Point) : (c r).v p = r := rfl
@[simp] lemma cd (r : ℝ) (i : Ix) (p : Point) : (c r).d i p = 0 := rfl
@[simp] lemma va (x y : Jet) (p : Point) : (x+y).v p = x.v p + y.v p := rfl
@[simp] lemma vs (x y : Jet) (p : Point) : (x-y).v p = x.v p - y.v p := rfl
@[simp] lemma vn (x : Jet) (p : Point) : (-x).v p = -x.v p := rfl
@[simp] lemma vm (x y : Jet) (p : Point) : (x*y).v p = x.v p * y.v p := rfl
@[simp] lemma da (x y : Jet) (i : Ix) (p : Point) : (x+y).d i p = x.d i p + y.d i p := rfl
@[simp] lemma ds (x y : Jet) (i : Ix) (p : Point) : (x-y).d i p = x.d i p - y.d i p := rfl
@[simp] lemma dn (x : Jet) (i : Ix) (p : Point) : (-x).d i p = -x.d i p := rfl
@[simp] lemma dm (x y : Jet) (i : Ix) (p : Point) : (x*y).d i p = x.d i p * y.v p + x.v p * y.d i p := rfl

lemma jD (x : Jet) (p : Point) (i : Ix) : coordD i x.v p = x.d i p :=
  (x.ok i p).deriv

def lift (z : Scalar) (h : ContDiff ℝ ∞ z) : Jet := ⟨z, fun i => coordD i z, fun i p => cf_dir h i p⟩

def V {z : Scalar} (h : ContDiff ℝ ∞ z) (i : Ix) := lift _ (cf_smooth h i)
def H {z : Scalar} (h : ContDiff ℝ ∞ z) (i j : Ix) := lift _ (cf_smooth (cf_smooth h j) i)

def cov (b : Jet) : Ix → Ix → Jet :=
  ![![b*b-c 1,-b,c 0,c 0],![-b,c 1,c 0,c 0],![c 0,c 0,c 1,c 0],![c 0,c 0,c 0,c 1]]
def inv (b : Jet) : Ix → Ix → Jet :=
  ![![c (-1),-b,c 0,c 0],![-b,c 1-b*b,c 0,c 0],![c 0,c 0,c 1,c 0],![c 0,c 0,c 0,c 1]]
/-- The four upper-index connection matrices, in the coordinate basis. -/
def G (b α : Jet) (v : Ix → Jet) : Ix → Ix → Ix → Jet :=
  let P := v 1 - α
  let y := v 2 * c (1/2)
  let z := v 3 * c (1/2)
  let m := c 1 + b*b
  let r := b*b*P
  ![![![r-α,-(b*P),-(b*y),-(b*z)],
       ![-(b*P),P,y,z],![-(b*y),y,-α,c 0],![-(b*z),z,c 0,-α]],
    ![![b*r-b*P-v 0,-r-α,-(m*y),-(m*z)],
       ![-r-α,b*P,b*y,b*z],![-(m*y),b*y,-(b*α),c 0],![-(m*z),b*z,c 0,-(b*α)]],
    ![![-(b*v 2),y,-α,c 0],![y,c 0,c 0,c 0],![-α,c 0,c 0,c 0],![c 0,c 0,c 0,c 0]],
    ![![-(b*v 3),z,c 0,-α],![z,c 0,c 0,c 0],![c 0,c 0,c 0,c 0],![-α,c 0,c 0,c 0]]]


variable {z : Scalar}
def S (b : Jet) (i j l : Ix) (p : Point) := (cov b j l).d i p

def symbol (b : Jet) (k i j : Ix) (p : Point) :=
  (∑ l, (inv b k l).v p * (S b i j l p + S b j i l p - S b l i j p)) / 2

set_option maxHeartbeats 2000000 in
lemma g0 (h : ContDiff ℝ ∞ z) (p : Point) (i j : Ix) :
    symbol (lift z h) 0 i j p = (G (lift z h) (c 0) (V h) 0 i j).v p := by
  fin_cases i <;> fin_cases j <;>
    simp [symbol, Fin.sum_univ_four, S, G, inv, cov, V, lift] <;> ring

set_option maxHeartbeats 2000000 in
lemma g1 (h : ContDiff ℝ ∞ z) (p : Point) (i j : Ix) :
    symbol (lift z h) 1 i j p = (G (lift z h) (c 0) (V h) 1 i j).v p := by
  fin_cases i <;> fin_cases j <;>
    simp [symbol, Fin.sum_univ_four, S, G, inv, cov, V, lift] <;> ring

set_option maxHeartbeats 2000000 in
lemma g2 (h : ContDiff ℝ ∞ z) (p : Point) (i j : Ix) :
    symbol (lift z h) 2 i j p = (G (lift z h) (c 0) (V h) 2 i j).v p := by
  fin_cases i <;> fin_cases j <;>
    simp [symbol, Fin.sum_univ_four, S, G, inv, cov, V, lift] <;> ring

set_option maxHeartbeats 2000000 in
lemma g3 (h : ContDiff ℝ ∞ z) (p : Point) (i j : Ix) :
    symbol (lift z h) 3 i j p = (G (lift z h) (c 0) (V h) 3 i j).v p := by
  fin_cases i <;> fin_cases j <;>
    simp [symbol, Fin.sum_univ_four, S, G, inv, cov, V, lift] <;> ring

variable {B : Profile} {X : ℝ → ℝ}

lemma smooth (h : Regular B X) : ContDiff ℝ ∞ (shift B X) := by
  have hx := h.center
  exact h.smooth.comp (f := fun p : Point =>
    (p 0, (p 1-X (p 0))^2+p 2^2+p 3^2)) (by fun_prop)

lemma metric_jet (h : Regular B X) (j l : Ix) :
    (fun x => metric B X x j l) = (cov (lift _ (smooth h)) j l).v := by
  funext p; fin_cases j <;> fin_cases l <;> simp [metric, cov, lift, sq]

lemma inverse_jet (h : Regular B X) (k l : Ix) (p : Point) :
    inverse B X p k l = (inv (lift _ (smooth h)) k l).v p := by
  fin_cases k <;> fin_cases l <;> simp [inverse, inv, lift, sq]

lemma actual_G (h : Regular B X) (k i j : Ix) :
    conn (metric B X) (inverse B X) k i j =
      (G (lift _ (smooth h)) (c 0) (V (smooth h)) k i j).v := by
  funext p
  have he : symbol (lift _ (smooth h)) k i j p =
      (G (lift _ (smooth h)) (c 0) (V (smooth h)) k i j).v p := by
    fin_cases k
    · exact g0 (smooth h) _ _ _
    · exact g1 (smooth h) _ _ _
    · exact g2 (smooth h) _ _ _
    · exact g3 (smooth h) _ _ _
  rw [← he, conn, symbol]
  apply congrArg (· / 2)
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [inverse_jet h, metric_jet h, metric_jet h, metric_jet h, jD, jD, jD]
  rfl

/-- Ricci in the coordinate basis. First assemble normal-space components
and shear back the temporal row and column by ∂₀ = n - B∂₁. -/
def R (b α : Jet) (v : Ix → Jet) (w : Ix → Ix → Jet) : Ix → Ix → Jet :=
  let p := v 1
  let y := v 2
  let z := v 3
  let t := c (1/2)
  let X := w 0 1 + b*w 1 1 + p*p
  let W := (y*y+z*z)*t
  let nn := -X - W + α*p + c 3*α*α
  let n1 := (w 2 2 + w 3 3)*t
  let x1 := X - W - c 3*α*p + α*α
  let x2 := (w 0 2 + b*w 1 2)*t + (p-α)*y
  let x3 := (w 0 3 + b*w 1 3)*t + (p-α)*z
  let q := α*α - α*p
  let r := n1 - b*x1
  let s := -(w 1 2 * t) - b*x2
  let u := -(w 1 3 * t) - b*x3
  ![![nn - c 2*b*n1 + b*b*x1,r,s,u],![r,x1,x2,x3],
    ![s,x2,y*y*t+q,y*z*t],![u,x3,y*z*t,z*z*t+q]]

def contraction (Γ : Ix → Ix → Ix → Jet) (i j : Ix) (p : Point) :=
  ∑ k, ((Γ k i j).d k p - (Γ k i k).d j p +
    ∑ l, ((Γ k i j).v p * (Γ l k l).v p - (Γ k i l).v p * (Γ l j k).v p))

lemma exchange (h : ContDiff ℝ ∞ z) (i j : Ix) :
    coordD i (coordD j z) = coordD j (coordD i z) := funext (cf_symm h i j)


set_option maxHeartbeats 4000000 in
lemma r0 (h : ContDiff ℝ ∞ z) (p : Point) (j : Ix) :
    contraction (G (lift _ h) (c 0) (V h)) 0 j p =
      (R (lift _ h) (c 0) (V h) (H h) 0 j).v p := by
  fin_cases j <;>
    simp [contraction, Fin.sum_univ_four, G, R, H, V, lift, exchange h] <;> ring

set_option maxHeartbeats 4000000 in
lemma r1 (h : ContDiff ℝ ∞ z) (p : Point) (j : Ix) :
    contraction (G (lift _ h) (c 0) (V h)) 1 j p =
      (R (lift _ h) (c 0) (V h) (H h) 1 j).v p := by
  fin_cases j <;>
    simp [contraction, Fin.sum_univ_four, G, R, H, V, lift, exchange h] <;> ring

set_option maxHeartbeats 4000000 in
lemma r2 (h : ContDiff ℝ ∞ z) (p : Point) (j : Ix) :
    contraction (G (lift _ h) (c 0) (V h)) 2 j p =
      (R (lift _ h) (c 0) (V h) (H h) 2 j).v p := by
  fin_cases j <;>
    simp [contraction, Fin.sum_univ_four, G, R, H, V, lift, exchange h] <;> ring

set_option maxHeartbeats 4000000 in
lemma r3 (h : ContDiff ℝ ∞ z) (p : Point) (j : Ix) :
    contraction (G (lift _ h) (c 0) (V h)) 3 j p =
      (R (lift _ h) (c 0) (V h) (H h) 3 j).v p := by
  fin_cases j <;>
    simp [contraction, Fin.sum_univ_four, G, R, H, V, lift] <;> ring

lemma actual_R (h : Regular B X) (i j : Ix) (p : Point) :
    curvature B X p i j = (R (lift _ (smooth h)) (c 0) (V (smooth h)) (H (smooth h)) i j).v p := by
  have he : contraction (G (lift _ (smooth h)) (c 0) (V (smooth h))) i j p =
      (R (lift _ (smooth h)) (c 0) (V (smooth h)) (H (smooth h)) i j).v p := by
    fin_cases i
    · exact r0 (smooth h) _ _
    · exact r1 (smooth h) _ _
    · exact r2 (smooth h) _ _
    · exact r3 (smooth h) _ _
  rw [← he, curvature, ric, contraction]
  simp only [actual_G h, jD]

end Chart

variable {B : Profile} {X : ℝ → ℝ}

theorem metric_inverse (B : Profile) (X : ℝ → ℝ) (p : Point) (i j : Ix) :
    (∑ k, metric B X p i k * inverse B X p k j) = if i = j then 1 else 0 := by
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, metric, inverse] <;> ring

theorem quad_metric (B : Profile) (X : ℝ → ℝ) (p v : Point) :
    quad (metric B X) p v = -(v 0)^2 + (v 1 - shift B X p * v 0)^2 + (v 2)^2 + (v 3)^2 := by
  simp [quad, metric, Fin.sum_univ_four]; ring

lemma speed_shift (B : Profile) (X : ℝ → ℝ) (t x : ℝ) :
    speed B X t x = 1 + shift B X (axis t x) := by simp [speed, shift, axis]

theorem axial_null (t x w : ℝ) : quad (metric B X) (axis t x) (tangent B X t x w) = 0 := by
  rw [quad_metric]; simp [tangent, speed_shift]; ring

namespace Chart

lemma line_radial {f : ℝ → ℝ} (hf : ContDiff ℝ ∞ f) (i : Ix) (p : Point) (s : ℝ)
    (z : Scalar) (he : ∀ r : ℝ, z (p + r • Pi.single i (1:ℝ)) = f (s+r^2)) :
    coordD i z p = 0 ∧ coordD i (coordD i z) p = 2 * deriv f s := by
  have h (r : ℝ) : coordD i z (p+r • Pi.single i (1:ℝ)) = deriv f (s+r^2) * (2*r) := by
    have hv := (((hasDerivAt_id' (0:ℝ)).const_add r).pow 2).const_add s
    have hd := ((hf.differentiable (by simp)) _).hasDerivAt.comp 0 hv
    unfold coordD
    simp_rw [add_assoc, ← add_smul, he]
    simpa [Function.comp_def, Pi.pow_def] using hd.deriv
  refine ⟨by simpa using h 0, ?_⟩
  have hd := ((contDiff_infty_iff_deriv.mp hf).2.differentiable (by simp))
  have h1 := (hd _).hasDerivAt.comp 0 (((hasDerivAt_id' (0:ℝ)).pow 2).const_add s)
  have hh := h1.fun_mul ((hasDerivAt_id' (0:ℝ)).const_mul 2)
  rw [coordD]
  simp_rw [h]
  simpa [Function.comp_def, Pi.pow_def, mul_comm] using hh.deriv

lemma transverse (h : Regular B X) (t x : ℝ) :
    coordD 2 (shift B X) (axis t x) = 0 ∧ coordD 3 (shift B X) (axis t x) = 0 ∧
    coordD 2 (coordD 2 (shift B X)) (axis t x) = 2*bs B t ((x-X t)^2) ∧
    coordD 3 (coordD 3 (shift B X)) (axis t x) = 2*bs B t ((x-X t)^2) := by
  have hf : ContDiff ℝ ∞ (fun s => B (t,s)) := h.smooth.comp (by fun_prop)
  have hy := line_radial hf 2 (axis t x) ((x-X t)^2) (shift B X) (by
    intro r; simp [shift, axis])
  have hz := line_radial hf 3 (axis t x) ((x-X t)^2) (shift B X) (by
    intro r; simp [shift, axis])
  exact ⟨hy.1, hz.1, hy.2, hz.2⟩

lemma longitudinal (h : Regular B X) (t x : ℝ) :
    coordD 1 (shift B X) (axis t x) = bx B X t x := by
  have hf : ContDiff ℝ ∞ (fun s => B (t,s)) := h.smooth.comp (by fun_prop)
  have hv := (((hasDerivAt_id' (0:ℝ)).const_add x).sub_const (X t)).pow 2
  have hd := ((hf.differentiable (by simp)) _).hasDerivAt.comp 0 hv
  simpa [coordD, shift, axis, Pi.single_apply, bx, bs, Function.comp_def, Pi.pow_def,
    mul_comm] using hd.deriv

lemma speed_derivative {x : ℝ → ℝ} (h : Regular B X) (hx : Ray B X x) (t : ℝ) :
    HasDerivAt (fun s => speed B X s (x s))
      (coordD 0 (shift B X) (axis t (x t)) + speed B X t (x t) * bx B X t (x t)) t := by
  have hd : HasDerivAt (fun s => axis s (x s)) (cf_e 0 + speed B X t (x t) • cf_e 1) t := by
    apply hasDerivAt_pi.mpr
    intro i
    fin_cases i <;> simp [axis, cf_e]
    all_goals first | exact hx t | exact hasDerivAt_id' _ | exact hasDerivAt_const _ _
  have he := (((smooth h).differentiable (by simp)) _).hasFDerivAt.comp_hasDerivAt t hd
  simp_rw [speed_shift B X] at he ⊢
  rw [← longitudinal h, cf_D (smooth h) 0, cf_D (smooth h) 1]
  simpa only [Function.comp_def, map_add, map_smul, smul_eq_mul] using he.const_add 1

lemma conn_null (h : Regular B X) (t x w : ℝ) (k : Ix) :
    (∑ i, ∑ j, conn (metric B X) (inverse B X) k i j (axis t x) *
      tangent B X t x w i * tangent B X t x w j) =
    ![w^2 * bx B X t x, -(w^2 * coordD 0 (shift B X) (axis t x)), 0, 0] k := by
  obtain ⟨hy,hz,_,_⟩ := transverse h t x
  fin_cases k <;> simp [Fin.sum_univ_four, actual_G h, G, lift, V, tangent, speed_shift,
    hy, hz, longitudinal h] <;> ring

end Chart

open Chart in
theorem axial_ric (h : Regular B X) (t x w : ℝ) :
    quad (curvature B X) (axis t x) (tangent B X t x w) = 4*w^2*bs B t ((x-X t)^2) := by
  obtain ⟨hy,hz,hyy,hzz⟩ := transverse h t x
  simp [quad, Fin.sum_univ_four, actual_R h, R, H, V, lift, tangent, speed_shift, hy, hz, hyy, hzz]
  ring


def radial (f : ℝ → ℝ) : Profile := fun p => f p.2

variable {a v κ ε d l : ℝ} {f : ℝ → ℝ}

lemma denom (hk : 0 < κ) (hl : l < 1 / κ) : 0 < 1 - κ*l := by
  rw [sub_pos, mul_comm]; exact (lt_div_iff₀ hk).mp hl

lemma dclock (hk : 0 < κ) (hl : l < 1 / κ) :
    HasDerivAt (clock κ ε) (ε * factor κ l) l := by
  have h := (((hasDerivAt_id' l).const_mul κ).const_sub 1).log (denom hk hl).ne'
  unfold clock factor
  convert (h.neg.div_const κ).const_mul ε using 1
  field_simp

lemma dfactor (hk : 0 < κ) (hl : l < 1 / κ) :
    HasDerivAt (factor κ) (κ * (factor κ l)^2) l := by
  have h := (((hasDerivAt_id' l).const_mul κ).const_sub 1).inv (denom hk hl).ne'
  unfold factor
  convert h using 1
  simp [div_eq_mul_inv]

lemma dgen (hk : 0 < κ) (hl : l < 1 / κ) : HasDerivAt (gen v a κ ε) (K v κ ε l) l := by
  have ht := dclock (ε := ε) hk hl
  apply hasDerivAt_pi.mpr
  intro i
  fin_cases i <;> simp [gen, K, axis, off]
  · exact ht
  · simpa only [mul_comm v] using ht.const_mul v
  · exact hasDerivAt_const _ _
  · exact hasDerivAt_const _ _

lemma approaching (hk : 0 < κ) :
    Tendsto (fun l => 1 - κ*l) (𝓝[<] (1 / κ)) (𝓝[>] 0) := by
  rw [tendsto_nhdsWithin_iff]
  constructor
  · have h : Continuous (fun l : ℝ => 1 - κ*l) := by fun_prop
    simpa [hk.ne'] using (h.continuousWithinAt (s := Set.Iio (1 / κ)) (x := 1 / κ)).tendsto
  · exact eventually_mem_nhdsWithin.mono fun _ hl => denom hk hl

lemma clock_inf (hk : 0 < κ) (he : ε^2 = 1) :
    Tendsto (fun l => ε * gen v a κ ε l 0) (𝓝[<] (1 / κ)) atTop := by
  have h := Real.tendsto_log_nhdsGT_zero.comp (approaching hk)
  have q := (h.const_mul_atBot_of_neg (show (-1:ℝ) < 0 by norm_num)).atTop_div_const hk
  simpa only [gen, axis, Matrix.cons_val_zero, clock, ← mul_assoc, ← sq, he, one_mul,
    Function.comp_def, neg_mul] using q

lemma factor_inf (hk : 0 < κ) : Tendsto (factor κ) (𝓝[<] (1 / κ)) atTop :=
  tendsto_inv_nhdsGT_zero.comp (approaching hk)

lemma tidal_inf (hk : 0 < κ) (hd : d < 0) :
    Tendsto (fun l => 4 * (factor κ l)^2 * d) (𝓝[<] (1 / κ)) atBot := by
  have q := ((factor_inf hk).atTop_mul_atTop₀ (factor_inf hk)).const_mul_atTop_of_neg
    (show 4*d < 0 by linarith)
  exact q.congr' (.of_forall fun l => by ring)

lemma no_endpoint (hk : 0 < κ) (he : ε^2 = 1) : NoEndpoint (gen v a κ ε) (1 / κ) := by
  rintro ⟨P, hp, eq⟩
  have q : Tendsto (gen v a κ ε) (𝓝[<] (1 / κ)) (𝓝 (P (1 / κ))) :=
    hp.continuousWithinAt.tendsto.congr' eq
  exact not_tendsto_nhds_of_tendsto_atTop (clock_inf hk he) _
    (tendsto_const_nhds.mul (tendsto_pi_nhds.mp q 0))

lemma no_data {scalar : ℝ → ℝ} {L : ℝ} (hs : Tendsto scalar (𝓝[<] L) atBot) :
    NoRegularData scalar L := by
  rintro ⟨P,V,A,hp,hv,ha,eq⟩
  have q : ContinuousAt (fun l => quad A (P l) (V l)) L := by
    unfold ContinuousAt quad
    apply tendsto_finsetSum
    intro i _
    apply tendsto_finsetSum
    intro j _
    exact (((ha i j).comp hp).mul ((continuous_apply i).continuousAt.comp hv)).mul
      ((continuous_apply j).continuousAt.comp hv)
  exact not_tendsto_nhds_of_tendsto_atBot hs _ (q.continuousWithinAt.tendsto.congr' eq)
open Chart in
set_option maxHeartbeats 3000000 in
theorem axial_screen (h : Regular B X) (t x w : ℝ) (A : Ix) (hA : A = 2 ∨ A = 3) :
    ParallelScreen (metric B X) (inverse B X) (axis t x) (tangent B X t x w) A ∧
    tidal (metric B X) (inverse B X) (axis t x) (tangent B X t x w) A =
      2*w^2*bs B t ((x-X t)^2) := by
  obtain ⟨hy,hz,hyy,hzz⟩ := transverse h t x
  constructor
  · intro m
    rcases hA with rfl | rfl <;> fin_cases m <;>
      simp [Fin.sum_univ_four, actual_G h, G, V, lift, tangent, hy, hz]
  · rcases hA with rfl | rfl <;>
      simp [tidal, riemann, Fin.sum_univ_four, actual_G h, jD, G, V, lift,
        tangent, speed_shift, hy, hz, hyy, hzz] <;> ring

lemma regular_radial (hf : ContDiff ℝ ∞ f) (v : ℝ) : Regular (radial f) (center v) :=
  ⟨hf.comp contDiff_snd, by unfold center; fun_prop⟩

lemma off_sq (he : ε^2 = 1) (t : ℝ) : (off v a ε t - center v t)^2 = a^2 := by
  simp [off, center, mul_pow, he]

lemma off_speed (he : ε^2 = 1) (hb : f (a^2) = v - 1) (t : ℝ) :
    speed (radial f) (center v) t (off v a ε t) = v := by
  simp [speed, off_sq he, radial, hb]

theorem off_ray (he : ε^2 = 1) (hb : f (a^2) = v - 1) :
    Ray (radial f) (center v) (off v a ε) := by
  intro t
  rw [off_speed he hb]
  unfold off
  simpa using ((hasDerivAt_id' t).const_mul v).add_const (ε*a)

lemma K_eq (he : ε^2 = 1) (hb : f (a^2) = v - 1) (l : ℝ) :
    K v κ ε l = tangent (radial f) (center v) (clock κ ε l)
      (off v a ε (clock κ ε l)) (ε * factor κ l) := by
  rw [tangent, off_speed he hb]; rfl

lemma off_conn (hf : ContDiff ℝ ∞ f) (he : ε^2 = 1) (hb : f (a^2) = v - 1)
    (hk : κ = rate a (deriv f (a^2))) (l : ℝ) (m : Ix) :
    -(∑ i, ∑ j, conn (metric (radial f) (center v)) (inverse (radial f) (center v))
      m i j (gen v a κ ε l) * K v κ ε l i * K v κ ε l j) =
    ![ε * (κ * (factor κ l)^2), ε * (κ * (factor κ l)^2) * v, 0, 0] m := by
  have h := regular_radial hf v
  let t := clock κ ε l
  have ht := Chart.speed_derivative h (off_ray he hb) t
  simp_rw [off_speed he hb] at ht
  have hs := ht.unique (hasDerivAt_const _ _)
  have hz := eq_neg_of_add_eq_zero_left hs
  rw [K_eq he hb, gen, Chart.conn_null h]
  dsimp only [t] at hz
  rw [hz]
  fin_cases m <;> simp [bx, off_sq he, bs, radial, mul_pow, he]
  all_goals simp only [off, center, add_sub_cancel_left, hk, rate]; ring

theorem off_geo (hf : ContDiff ℝ ∞ f) (he : ε^2 = 1) (hb : f (a^2) = v - 1)
    (hk : κ = rate a (deriv f (a^2))) (hp : 0 < κ) :
    GeodesicTo (metric (radial f) (center v)) (inverse (radial f) (center v))
      (gen v a κ ε) (K v κ ε) (1 / κ) := by
  intro l hl
  refine ⟨dgen hp hl, ?_⟩
  intro m
  rw [off_conn hf he hb hk]
  have hw := (dfactor hp hl).const_mul ε
  fin_cases m <;> simp [K]
  · exact hw
  · exact hw.mul_const v
  · exact hasDerivAt_const _ _
  · exact hasDerivAt_const _ _
lemma primitive_eq {u F : ℝ → ℝ} (hk : 0 < κ)
    (hf : ∀ x < 1 / κ, HasDerivAt F (u x) x)
    (hc : ∀ x < 1 / κ, ContinuousAt u x) (hzero : F 0 = 0)
    (hl : l < 1 / κ) : primitive u l = F l := by
  have sub : ∀ x ∈ Set.uIcc 0 l, x < 1 / κ := fun x hx =>
    lt_of_le_of_lt hx.2 (max_lt (one_div_pos.mpr hk) hl)
  have hu : ContinuousOn u (Set.uIcc 0 l) := fun x hx => (hc x (sub x hx)).continuousWithinAt
  rw [primitive, intervalIntegral.integral_eq_sub_of_hasDerivAt (f := F)
    (fun x hx => hf x (sub x hx)) hu.intervalIntegrable, hzero, sub_zero]

lemma near_endpoint_lt (_hk : 0 < κ) : ∀ᶠ l in 𝓝[<] (1 / κ), l < 1 / κ :=
  eventually_mem_nhdsWithin

lemma primitive_divergence {u : ℝ → ℝ} (hk : 0 < κ) (hd : d < 0)
    (hu : ∀ l < 1 / κ, u l = 4 * (factor κ l)^2 * d) :
    Tendsto (primitive u) (𝓝[<] (1 / κ)) atBot ∧
    Tendsto (primitive (primitive u)) (𝓝[<] (1 / κ)) atBot := by
  let c := 4*d / κ
  have hc : c < 0 := div_neg_of_neg_of_pos (by linarith) hk
  have h1 (x : ℝ) (hx : x < 1 / κ) :
      primitive u x = c * (factor κ x - 1) := by
    apply primitive_eq (F := fun y => c * (factor κ y - 1)) hk _ _ _ hx
    · intro y hy
      rw [hu y hy]
      convert ((dfactor hk hy).sub_const 1).const_mul c using 1
      dsimp [c]; field_simp
    · intro y hy
      have e : (fun z => 4 * (factor κ z)^2 * d) =ᶠ[𝓝 y] u :=
        (gt_mem_nhds hy).mono (fun z hz => (hu z hz).symm)
      exact ((continuousAt_const.mul ((dfactor hk hy).continuousAt.pow 2)).mul
        continuousAt_const).congr e
    · simp [factor]
  have h2 (x : ℝ) (hx : x < 1 / κ) :
      primitive (primitive u) x = c * (clock κ 1 x - x) := by
    apply primitive_eq (F := fun y => c * (clock κ 1 y - y)) hk _ _ _ hx
    · intro y hy
      rw [h1 y hy]
      simpa using (((dclock (ε := 1) hk hy).sub (hasDerivAt_id' y)).const_mul c)
    · intro y hy
      have e : (fun z => c * (factor κ z - 1)) =ᶠ[𝓝 y] primitive u :=
        (gt_mem_nhds hy).mono (fun z hz => (h1 z hz).symm)
      exact (((dfactor hk hy).sub_const 1).const_mul c).continuousAt.congr e
    · simp [clock]
  have ht : Tendsto (clock κ 1) (𝓝[<] (1 / κ)) atTop := by
    simpa [gen, axis] using clock_inf (a := 0) (v := 0) hk (show (1:ℝ)^2 = 1 by norm_num)
  have h1' : Tendsto (fun x => factor κ x - 1) (𝓝[<] (1 / κ)) atTop := by
    apply tendsto_atTop.mpr
    intro b
    filter_upwards [(factor_inf hk).eventually (eventually_ge_atTop (b+1))] with x hx
    linarith
  have h2' : Tendsto (fun x => clock κ 1 x - x) (𝓝[<] (1 / κ)) atTop := by
    apply tendsto_atTop.mpr
    intro b
    filter_upwards [ht.eventually (eventually_ge_atTop (b+1/κ)), near_endpoint_lt hk] with x hx hx'
    linarith
  exact ⟨(h1'.const_mul_atTop_of_neg hc).congr' ((near_endpoint_lt hk).mono fun x hx => (h1 x hx).symm),
    (h2'.const_mul_atTop_of_neg hc).congr' ((near_endpoint_lt hk).mono fun x hx => (h2 x hx).symm)⟩
theorem clock_covers (hk : 0 < κ) (he : ε^2 = 1) (t : ℝ) :
    affineParam κ ε t < 1 / κ ∧ clock κ ε (affineParam κ ε t) = t ∧
    factor κ (affineParam κ ε t) = Real.exp (κ * (ε*t)) := by
  have hd : 1 - κ * affineParam κ ε t = Real.exp (-(κ * (ε*t))) := by
    rw [affineParam, mul_div_cancel₀ _ hk.ne', sub_sub_cancel]
  refine ⟨?_, ?_, ?_⟩
  · rw [affineParam, div_lt_div_iff_of_pos_right hk]
    exact sub_lt_self _ (Real.exp_pos _)
  · rw [clock, hd, Real.log_exp, neg_neg, mul_div_cancel_left₀ _ hk.ne', ← mul_assoc, ← sq, he, one_mul]
  · rw [factor, hd, Real.exp_neg, inv_inv]

theorem simple_horizon (hf : ContDiff ℝ ∞ f) (ha : 0 < a)
    (hb : f (a^2) = v - 1) (hd : deriv f (a^2) < 0) (he : ε^2 = 1) :
    SingularRay (metric (radial f) (center v)) (inverse (radial f) (center v)) v a
      (rate a (deriv f (a^2))) ε (deriv f (a^2)) := by
  let κ := rate a (deriv f (a^2))
  have hk : 0 < κ := neg_pos.mpr (mul_neg_of_pos_of_neg (by positivity) hd)
  have h := regular_radial hf v
  have hric (l : ℝ) : along (metric (radial f) (center v)) (inverse (radial f) (center v))
      (gen v a κ ε) (K v κ ε) l = 4 * (factor κ l)^2 * deriv f (a^2) := by
    rw [along, K_eq he hb, gen, ← curvature, axial_ric h, off_sq he, mul_pow, he, one_mul]; rfl
  have hlim := (tidal_inf hk hd).congr' (.of_forall fun l => (hric l).symm)
  refine ⟨hk, one_div_pos.mpr hk, ?_, clock_covers hk he, off_geo hf he hb rfl hk,
    ?_, ?_, ?_, fun l _ => hric l, clock_inf hk he, hlim,
    primitive_divergence hk hd (fun l _ => hric l), no_endpoint hk he, no_data hlim⟩
  · simp [gen, off, clock, factor, K]
  · intro l hl
    simp only [K, Matrix.cons_val_zero, ← mul_assoc, ← sq, he, one_mul]
    exact inv_pos.mpr (denom hk hl)
  · intro l _
    rw [K_eq he hb, gen, axial_null]
  · intro l _ A hA
    rw [K_eq he hb, gen]
    have q := axial_screen h (clock κ ε l) (off v a ε (clock κ ε l)) (ε * factor κ l) A hA
    rw [off_sq he, mul_pow, he, one_mul] at q
    exact q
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
theorem alcShape_eq {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) (v : ℝ) :
    alcShape v σ R = fun s => (v * cosh (σ * R) ^ 2) /
        (sinh (σ * √s) ^ 2 + cosh (σ * R) ^ 2) := by
  funext s
  rw [alcShape, mul_add, mul_sub, alcRatio _ _ (mul_pos hσ hR), mul_div_assoc]

open Real in
theorem alcShape_strict {v σ R s : ℝ} (hv : 0 < v) (hσ : 0 < σ) (hR : 0 < R) (hs : 0 < s) :
    deriv (alcShape v σ R) s < 0 := by
  have hc := cosh_pos (σ * R)
  have hq := sqrt_pos_of_pos hs
  have hx := sinh_pos_iff.mpr (mul_pos hσ hq)
  have hy := cosh_pos (σ * √s)
  have hd := (((hasDerivAt_sqrt hs.ne').const_mul σ).sinh.pow 2).add_const (cosh (σ*R)^2)
  rw [alcShape_eq hσ hR]
  refine ((hasDerivAt_const s (v * cosh (σ*R)^2)).div hd
    (by dsimp; positivity)).deriv.trans_lt ?_
  simp only [Pi.pow_apply, zero_mul, zero_sub, Nat.cast_ofNat, show 2 - 1 = (1 : ℕ) by decide, pow_one]
  exact div_neg_of_neg_of_pos (neg_neg_of_pos (by positivity)) (by positivity)

open Real in
theorem alcHorizon {v σ R : ℝ} (hv : 1 < v) (hσ : 0 < σ) (hR : 0 < R) :
    ∃ a : ℝ, 0 < a ∧ alcShape v σ R (a^2) = v - 1 ∧
      deriv (alcShape v σ R) (a^2) < 0 ∧ ContDiffOn ℝ ∞ (alcShape v σ R) (Set.Ioi 0) := by
  have hc := cosh_pos (σ * R)
  have hv' := sub_pos.mpr hv
  let a := arsinh (cosh (σ * R) / √(v - 1)) / σ
  have ha : 0 < a := div_pos (arsinh_pos_iff.mpr (by positivity)) hσ
  refine ⟨a, ha, ?_, alcShape_strict (by linarith) hσ hR (by positivity), ?_⟩
  · rw [alcShape_eq hσ hR]
    dsimp only
    rw [sqrt_sq ha.le, show σ * a = arsinh (cosh (σ * R) / √(v - 1))
      from mul_div_cancel₀ _ hσ.ne', sinh_arsinh, div_pow, sq_sqrt hv'.le]
    field_simp
    ring
  · rw [alcShape_eq hσ hR]
    intro s hs
    have hs' : 0 < s := hs
    apply ContDiffAt.contDiffWithinAt
    exact contDiffAt_const.div ((((contDiffAt_const.mul
      (contDiffAt_id.sqrt hs'.ne')).sinh.pow 2).add contDiffAt_const)) (by dsimp; positivity)

open Real FormalMultilinearSeries in
private theorem alcEvenCosh :
    ∃ f : ℝ → ℝ, ContDiff ℝ ∞ f ∧ (∀ x : ℝ, f (x^2) = cosh x) ∧ ∀ s, -1 ≤ f s := by
  let p := ofScalars ℝ (fun n => (1 : ℝ) / (Nat.factorial (2 * n) : ℝ))
  have hrad : p.radius = ⊤ := by
    apply p.radius_eq_top_of_summable_norm
    intro r
    refine ((hasSum_cosh (√(r : ℝ))).congr_fun ?_).summable
    intro n
    rw [pow_mul, sq_sqrt r.coe_nonneg]
    simp only [p, ofScalars_norm, Real.norm_eq_abs, abs_of_pos (by positivity :
      (0:ℝ) < 1 / (Nat.factorial (2 * n) : ℝ))]
    ring
  have hsq : ∀ x : ℝ, p.sum (x^2) = cosh x := by
    intro x
    unfold FormalMultilinearSeries.sum
    refine ((hasSum_cosh x).congr_fun ?_).tsum_eq
    intro n
    simp only [p, ofScalars_apply_eq, smul_eq_mul, pow_mul]
    ring
  have hnegsq : ∀ x : ℝ, p.sum (-(x^2)) = cos x := by
    intro x
    unfold FormalMultilinearSeries.sum
    refine ((hasSum_cos x).congr_fun ?_).tsum_eq
    intro n
    rw [← neg_one_mul (x^2)]
    simp only [p, ofScalars_apply_eq, smul_eq_mul, pow_mul, mul_pow]
    ring
  refine ⟨p.sum, contDiff_iff_contDiffAt.mpr ?_, hsq, ?_⟩
  · intro s
    apply ((p.hasFPowerSeriesOnBall (by rw [hrad]; exact ENNReal.zero_lt_top)).analyticAt_of_mem
      ?_).contDiffAt
    rw [Metric.mem_eball, hrad]
    exact (edist_ne_top _ _).lt_top
  · intro s
    rcases le_total 0 s with h | h
    · rw [← sq_sqrt h, hsq]
      exact le_trans (by norm_num : (-1:ℝ) ≤ 0) (cosh_pos _).le
    · rw [show s = -((√(-s))^2) by rw [sq_sqrt (neg_nonneg.mpr h), neg_neg], hnegsq]
      exact neg_one_le_cos _

open Real in
theorem alcSmoothExtension {v σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) :
    ∃ F : ℝ → ℝ, ContDiff ℝ ∞ F ∧ ∀ s, 0 ≤ s → F s = alcShape v σ R s := by
  obtain ⟨f, hf, hsq, hlo⟩ := alcEvenCosh
  refine ⟨fun s => v * cosh (σ * R)^2 /
    ((f ((2 * σ)^2 * s) - 1) / 2 + cosh (σ * R)^2), ?_, ?_⟩
  · have h := sinh_pos_iff.mpr (mul_pos hσ hR)
    refine contDiff_const.div
      ((((hf.comp (contDiff_const.mul contDiff_id)).sub contDiff_const).div_const 2).add
        contDiff_const) ?_
    intro s
    rw [cosh_sq]
    exact ne_of_gt (by linarith [hlo ((2 * σ)^2 * s), sq_pos_of_pos h])
  · intro s hs
    rw [alcShape_eq hσ hR]
    dsimp only
    rw [show (2 * σ)^2 * s = (2 * (σ * √s))^2 by
      rw [← mul_assoc, mul_pow (2*σ), sq_sqrt hs], hsq, cosh_two_mul, cosh_sq (σ * √s)]
    ring

theorem alcShift_smooth {v σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) :
    ContDiff ℝ ∞ (fun p : Fin 4 → ℝ =>
      alcShape v σ R ((p 1 - v * p 0)^2 + p 2^2 + p 3^2)) := by
  obtain ⟨F, hF, he⟩ := alcSmoothExtension (v := v) hσ hR
  have heq : (fun p : Fin 4 → ℝ => alcShape v σ R ((p 1 - v * p 0)^2 + p 2^2 + p 3^2)) =
      F ∘ (fun p => (p 1 - v * p 0)^2 + p 2^2 + p 3^2) := by
    funext p
    exact (he _ (by positivity)).symm
  rw [heq]
  apply hF.comp
  fun_prop

theorem alcFront {v σ R : ℝ} (hv : 1 < v) (hσ : 0 < σ) (hR : 0 < R) :
    ∃ a : ℝ, 0 < a ∧ 1 + alcShape v σ R (a^2) = v ∧
      (∀ b : ℝ, 0 < b → 1 + alcShape v σ R (b^2) = v → b = a) ∧
      ∀ t : ℝ, deriv (fun x => alcShape v σ R ((x - v * t)^2)) (v * t + a) < 0 := by
  obtain ⟨a, ha, he, hd, hc⟩ := alcHorizon hv hσ hR
  refine ⟨a, ha, by linarith, ?_, ?_⟩
  · intro b hb hbv
    have hanti : StrictAntiOn (alcShape v σ R) (Set.Ioi 0) := by
      apply strictAntiOn_of_deriv_neg (convex_Ioi _) hc.continuousOn
      exact fun s hs => alcShape_strict (by linarith) hσ hR (interior_subset hs)
    have hsq := hanti.injOn (show b^2 ∈ Set.Ioi (0:ℝ) from sq_pos_of_pos hb)
      (show a^2 ∈ Set.Ioi (0:ℝ) from sq_pos_of_pos ha) (by linarith)
    nlinarith
  · intro t
    have hh := ((hc.contDiffAt (isOpen_Ioi.mem_nhds (sq_pos_of_pos ha))).differentiableAt
      (by simp)).hasDerivAt
    have hx : HasDerivAt (fun x : ℝ => (x - v * t)^2) (2 * a) (v * t + a) := by
      simpa using! (((hasDerivAt_id' (v * t + a)).sub_const (v * t)).pow 2)
    have hy : HasDerivAt (alcShape v σ R) (deriv (alcShape v σ R) (a^2))
        ((v * t + a - v * t)^2) := by simpa using hh
    exact (hy.comp (v * t + a) hx).deriv.trans_lt (mul_neg_of_neg_of_pos hd (by positivity))

/-- On the literal Alcubierre profile (including r=0), constant superluminal
    coordinate motion has a future-incomplete front and past-incomplete rear
    axial generator, with divergent parallel curvature on both. -/
theorem eternal_alcubierre {v σ R : ℝ} (hv : 1 < v) (hσ : 0 < σ) (hR : 0 < R) :
    let B := alcB v σ R
    let X := center v
    let g := metric B X
    let gi := inverse B X
    ContDiff ℝ ∞ (shift B X) ∧
    (∀ p w, quad g p w = -(w 0)^2 + (w 1 - shift B X p * w 0)^2 + (w 2)^2 + (w 3)^2) ∧
    (∀ p i j, (∑ k, g p i k * gi p k j) = if i = j then 1 else 0) ∧
    (∀ p i j, ric g gi p i j = ∑ k, riemann g gi p k i k j) ∧
    ∃ a : ℝ, 0 < a ∧ alcShape v σ R (a^2) = v - 1 ∧
      let d := deriv (alcShape v σ R) (a^2)
      d < 0 ∧ ∀ ε : ℝ, ε^2 = 1 → SingularRay g gi v a (rate a d) ε d := by
  obtain ⟨a, ha, hb, hd, _⟩ := alcHorizon hv hσ hR
  obtain ⟨F, hf, he⟩ := alcSmoothExtension (v := v) hσ hR
  have heq : shift (alcB v σ R) (center v) = shift (radial F) (center v) := by
    funext p
    unfold shift alcB radial
    exact (he _ (by positivity)).symm
  have hg : metric (alcB v σ R) (center v) = metric (radial F) (center v) := by
    unfold metric; rw [heq]
  have hi : inverse (alcB v σ R) (center v) = inverse (radial F) (center v) := by
    unfold inverse; rw [heq]
  have he' : F =ᶠ[𝓝 (a^2)] alcShape v σ R :=
    (lt_mem_nhds (show 0 < a^2 by positivity)).mono fun x hx => he x (le_of_lt hx)
  dsimp only
  refine ⟨?_, quad_metric _ _, metric_inverse _ _, ric_trace _ _, a, ha, hb, hd, ?_⟩
  · rw [heq]; exact Chart.smooth (regular_radial hf v)
  · intro ε hε
    rw [hg, hi, ← he'.deriv_eq]
    exact simple_horizon hf ha ((he _ (sq_nonneg _)).trans hb) (he'.deriv_eq.trans_lt hd) hε

#print axioms eternal_alcubierre
end Axial
end

open Filter Topology Set
open scoped ContDiff
noncomputable section
namespace EndFlow

structure Curve where
  q : ℝ → ℝ
  y : ℝ → ℝ
  z : ℝ → ℝ
  P : ℝ → ℝ
  b : ℝ → ℝ
  c : ℝ → ℝ
  w : ℝ → ℝ
  l : ℝ → ℝ

def Curve.s (x : Curve) (t : ℝ) := x.q t ^ 2 + x.y t ^ 2 + x.z t ^ 2
def Curve.n (x : Curve) (t : ℝ) := x.P t / x.w t
def Curve.j (x : Curve) (t : ℝ) := x.b t / x.w t
def Curve.k (x : Curve) (t : ℝ) := x.c t / x.w t
def Curve.u (x : Curve) (U : ℝ → ℝ) (t : ℝ) := U (x.s t)
def coef (U : ℝ → ℝ) (s : ℝ) := 2 * deriv U s
def Curve.g (x : Curve) (U : ℝ → ℝ) (t : ℝ) := coef U (x.s t)
def Curve.h (x : Curve) (U : ℝ → ℝ) (t : ℝ) := x.n t * x.g U t * (x.n t * x.q t + x.j t * x.y t + x.k t * x.z t)

structure Shape (U : ℝ → ℝ) (v a : ℝ) : Prop where
  smooth : ContDiff ℝ ∞ U
  hv : 1 < v
  ha : 0 < a
  pole : U (a^2) = 1
  bounds : ∀ s ≥ 0, 0 ≤ U s ∧ U s ≤ v
  mono : StrictMonoOn U (Ici 0)
  grad : ∀ s > 0, 0 < coef U s
  bounded : ∃ C : ℝ, 0 < C ∧ ∀ s r : ℝ, r^2 ≤ s → |coef U s * r| ≤ C

structure Dynamics (x : Curve) (U : ℝ → ℝ) (E L : ℝ) : Prop where
  pos : ∀ t > 0, 0 < x.w t
  energy : ∀ t > 0, x.w t = E + x.u U t * x.P t
  shell : ∀ t > 0, x.n t ^ 2 + x.j t ^ 2 + x.k t ^ 2 ≤ 1
  dq : ∀ t > 0, HasDerivAt x.q (x.n t - x.u U t) t
  dy : ∀ t > 0, HasDerivAt x.y (x.j t) t
  dz : ∀ t > 0, HasDerivAt x.z (x.k t) t
  dP : ∀ t > 0, HasDerivAt x.P (x.P t * (x.g U t * x.q t)) t
  db : ∀ t > 0, HasDerivAt x.b (x.P t * (x.g U t * x.y t)) t
  dc : ∀ t > 0, HasDerivAt x.c (x.P t * (x.g U t * x.z t)) t
  dw : ∀ t > 0, HasDerivAt x.w (x.h U t * x.w t) t
  dn : ∀ t > 0, HasDerivAt x.n (x.n t * (x.g U t * x.q t) - x.h U t * x.n t) t
  dj : ∀ t > 0, HasDerivAt x.j (x.n t * (x.g U t * x.y t) - x.h U t * x.j t) t
  dk : ∀ t > 0, HasDerivAt x.k (x.n t * (x.g U t * x.z t) - x.h U t * x.k t) t
  dl : ∀ t > 0, HasDerivAt x.l (1 / x.w t) t
  finite : Tendsto x.l atTop (𝓝 L)
  bounded : ∃ C : ℝ, 0 < C ∧ ∀ t > 0, |x.h U t| ≤ C ∧ |deriv x.n t| ≤ C

structure Escaped (x : Curve) : Prop where
  w : Tendsto x.w atTop atTop
  P : Tendsto x.P atTop atTop
  q : ∃ Q : ℝ, 0 ≤ Q ∧ Tendsto x.q atTop (𝓝 Q)
  n : Tendsto x.n atTop (𝓝 1)

structure Front (x : Curve) (U : ℝ → ℝ) (a : ℝ) : Prop where
  q : Tendsto x.q atTop (𝓝 a)
  y : Tendsto x.y atTop (𝓝 0)
  z : Tendsto x.z atTop (𝓝 0)
  n : Tendsto x.n atTop (𝓝 1)
  j : Tendsto x.j atTop (𝓝 0)
  k : Tendsto x.k atTop (𝓝 0)
  u : Tendsto (x.u U) atTop (𝓝 1)
  h : Tendsto (x.h U) atTop (𝓝 (coef U (a^2) * a))

end EndFlow
end


namespace EndFlow
open Filter Topology Set MeasureTheory
noncomputable section

private theorem tail_mono {f : ℝ → ℝ}
    (hd : ∀ᶠ t in atTop, ∃ d, HasDerivAt f d t ∧ 0 ≤ d) :
    ∃ A, MonotoneOn f (Ici A) := by
  obtain ⟨A,hA⟩ := eventually_atTop.mp hd
  have hs : ∀ t ∈ Ici A, DifferentiableAt ℝ f t ∧ 0 ≤ deriv f t := by
    intro t ht
    obtain ⟨d,hd',h⟩ := hA t ht
    exact ⟨hd'.differentiableAt, hd'.deriv.symm ▸ h⟩
  exact ⟨A, monotoneOn_of_deriv_nonneg (convex_Ici A)
    (fun t ht => (hs t ht).1.continuousAt.continuousWithinAt)
    (fun t ht => (hs t (interior_subset ht)).1.differentiableWithinAt)
    (fun t ht => (hs t (interior_subset ht)).2)⟩

private theorem tail_limit {f : ℝ → ℝ} {B : ℝ}
    (hd : ∀ᶠ t in atTop, ∃ d, HasDerivAt f d t ∧ 0 ≤ d)
    (hb : ∃ᶠ t in atTop, f t ≤ B) : ∃ b, Tendsto f atTop (𝓝 b) := by
  obtain ⟨A,hm⟩ := tail_mono hd
  have h : Monotone (fun t => f (max A t)) :=
    fun x y hxy => hm (mem_Ici.mpr (le_max_left A x)) (mem_Ici.mpr (le_max_left A y)) (max_le_max_left A hxy)
  have b : BddAbove (range (fun t => f (max A t))) := by
    refine ⟨B, ?_⟩
    rintro _ ⟨t,rfl⟩
    obtain ⟨s,hs,hB⟩ := frequently_atTop.mp hb (max A t)
    exact (hm (mem_Ici.mpr (le_max_left A t)) (mem_Ici.mpr ((le_max_left A t).trans hs)) hs).trans hB
  refine ⟨_, (tendsto_atTop_ciSup h b).congr' ?_⟩
  filter_upwards [eventually_ge_atTop A] with t ht
  exact congrArg f (max_eq_right ht)

-- A nonnegative density dominated by a convergent primitive's derivative
-- cannot keep spikes if its own growth is bounded by the same derivative.
private theorem tail_decay {H f : ℝ → ℝ} {L C : ℝ}
    (hL : Tendsto H atTop (𝓝 L))
    (hd : ∀ᶠ t in atTop, ∃ d e, HasDerivAt H d t ∧ HasDerivAt f e t ∧
      0 ≤ f t ∧ f t ≤ d ∧ e ≤ C * d) : Tendsto f atTop (𝓝 0) := by
  have hC := hL.const_mul C
  obtain ⟨b,hb⟩ := tail_limit (f := fun t => C * H t - f t) (B := C * L + 1)
    (by
      filter_upwards [hd] with t ht
      obtain ⟨d,e,h1,h2,_,_,he⟩ := ht
      exact ⟨_, (h1.const_mul C).sub h2, sub_nonneg.mpr he⟩)
    (by
      apply Eventually.frequently
      filter_upwards [hd, hC.eventually_lt_const (lt_add_one _)] with t ht h
      obtain ⟨_,_,_,_,h0,_⟩ := ht
      exact (sub_le_self _ h0).trans h.le)
  have hf : Tendsto f atTop (𝓝 (C * L - b)) := by
    simpa using hC.sub hb
  suffices C * L - b = 0 by rwa [this] at hf
  apply le_antisymm _ (ge_of_tendsto hf (by
    filter_upwards [hd] with t ht
    obtain ⟨_,_,_,_,h,_⟩ := ht
    exact h))
  by_contra! hp
  let r := (C * L - b) / 2
  have hr : 0 < r := half_pos hp
  obtain ⟨A,hm⟩ := tail_mono (f := fun t => H t - r * t) (by
    filter_upwards [hd, hf.eventually_const_lt (half_lt_self hp)] with t ht h
    obtain ⟨d,_,h1,_,_,h2,_⟩ := ht
    exact ⟨_, h1.sub ((hasDerivAt_id' t).const_mul r), sub_nonneg.mpr (by
      rw [mul_one]; exact h.le.trans h2)⟩)
  obtain ⟨t,ht,h1,h2⟩ := ((eventually_ge_atTop A).and
    ((hL.eventually_lt_const (lt_add_one _)).and
    ((tendsto_id.const_mul_atTop hr).eventually (eventually_gt_atTop (L + 1 - (H A - r * A)))))).exists
  have h := hm (mem_Ici.mpr (le_refl A)) (mem_Ici.mpr ht) ht
  change L + 1 - (H A - r * A) < r * t at h2
  linarith

variable {x : Curve} {U : ℝ → ℝ} {v a E L : ℝ}

private theorem frequency_escape (D : Dynamics x U E L) : Tendsto x.w atTop atTop := by
  obtain ⟨C,_,hC⟩ := D.bounded
  have hi : Tendsto x.w⁻¹ atTop (𝓝 0) := by
    apply tail_decay (C := C) D.finite
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
    have hw := D.pos t ht
    refine ⟨_, _, D.dl t ht, (D.dw t ht).inv hw.ne', inv_nonneg.mpr hw.le,
      by simp, ?_⟩
    have hh := (abs_le.mp (hC t ht).1).1
    rw [← neg_mul, sq, mul_div_mul_right _ _ hw.ne', ← mul_div_assoc, mul_one]
    exact div_le_div_of_nonneg_right (by linarith) hw.le
  have hp : Tendsto x.w⁻¹ atTop (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨hi, ?_⟩
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
    exact inv_pos.mpr (D.pos t ht)
  simpa using hp.inv_tendsto_nhdsGT_zero

theorem escape_ratio (S : Shape U v a) (D : Dynamics x U E L) :
    ∀ᶠ t in atTop, 0 < x.P t ∧ 1 / (2*v) ≤ x.n t ∧ x.n t ≤ 1 := by
  filter_upwards [eventually_gt_atTop (0 : ℝ),
    (frequency_escape D).eventually (eventually_gt_atTop (2 * E))] with t ht he
  have hw := D.pos t ht
  have hv : 0 < v := lt_trans zero_lt_one S.hv
  have hu : 0 ≤ x.u U t ∧ x.u U t ≤ v := S.bounds _ (by unfold Curve.s; positivity)
  have hE := D.energy t ht
  have hp : 0 < x.P t := by
    by_contra! hn
    linarith [mul_nonpos_of_nonneg_of_nonpos hu.1 hn]
  refine ⟨hp, ?_, ?_⟩
  · rw [Curve.n, div_le_div_iff₀ (by positivity) hw]
    nlinarith [mul_le_mul_of_nonneg_right hu.2 hp.le]
  · nlinarith [D.shell t ht, sq_nonneg (x.j t), sq_nonneg (x.k t)]

private theorem momentum_escape (S : Shape U v a) (D : Dynamics x U E L) :
    Tendsto x.P atTop atTop := by
  have hv : 0 < v := lt_trans zero_lt_one S.hv
  apply tendsto_atTop_mono' _ _ ((frequency_escape D).const_mul_atTop
    (show 0 < 1 / (2*v) by positivity))
  filter_upwards [escape_ratio S D, eventually_gt_atTop (0 : ℝ)] with t h ht
  exact (le_div_iff₀ (D.pos t ht)).mp h.2.1

private theorem frequent_nonneg (S : Shape U v a) (D : Dynamics x U E L) :
    ∃ᶠ t in atTop, 0 ≤ x.q t := by
  intro hq
  have hp := momentum_escape S D
  obtain ⟨A,hm⟩ := tail_mono (f := -x.P) (by
    filter_upwards [hq, eventually_gt_atTop (0 : ℝ), hp.eventually (eventually_gt_atTop 0)]
      with t hn ht htP
    have hneg := lt_of_not_ge hn
    have hg : 0 < x.g U t := S.grad _ (by
      unfold Curve.s
      have hs := sq_pos_of_neg hneg
      positivity)
    exact ⟨_, (D.dP t ht).neg, neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos htP.le
      (mul_nonpos_of_nonneg_of_nonpos hg.le hneg.le))⟩)
  obtain ⟨t,ht,h⟩ := ((eventually_ge_atTop A).and (hp.eventually (eventually_gt_atTop (x.P A)))).exists
  exact h.not_ge (neg_le_neg_iff.mp (hm (mem_Ici.mpr (le_refl A)) (mem_Ici.mpr ht) ht))

-- n (q' + u) = n² and un = 1-E/w. The correction works for every sign of E.
private theorem deficit_bound (S : Shape U v a) (D : Dynamics x U E L) :
    ∀ᶠ t in atTop, 0 ≤ 1 - x.n t ^ 2 ∧
      1 - x.n t ^ 2 ≤ (2*v*|E|) * (1 / x.w t) - (x.n t - x.u U t) := by
  have hv : 0 < v := lt_trans zero_lt_one S.hv
  filter_upwards [eventually_gt_atTop (0 : ℝ), escape_ratio S D] with t ht hn
  have hw := D.pos t ht
  have hn0 : 0 < x.n t := lt_of_lt_of_le (by positivity) hn.2.1
  have hD : 0 ≤ 1 - x.n t ^ 2 := by
    nlinarith [sq_nonneg (x.j t), sq_nonneg (x.k t), D.shell t ht]
  have hE : x.u U t * x.n t = 1 - E * (1 / x.w t) := by
    rw [Curve.n]
    field_simp
    linarith [D.energy t ht]
  have h1 : E * (1 / x.w t) ≤ x.n t * (2*v*|E| * (1 / x.w t)) := by
    calc
      _ ≤ |E| * (1 / x.w t) := mul_le_mul_of_nonneg_right (le_abs_self E) (by positivity)
      _ ≤ x.n t * (2*v) * (|E| * (1 / x.w t)) := le_mul_of_one_le_left (by positivity)
        ((div_le_iff₀ (by positivity)).mp hn.2.1)
      _ = _ := by ring
  refine ⟨hD, (mul_le_mul_iff_right₀ hn0).mp ?_⟩
  linarith only [h1, hE, mul_le_of_le_one_left hD hn.2.2]

theorem escape_with_deficit (S : Shape U v a) (D : Dynamics x U E L) :
    Escaped x ∧ ∃ A : ℝ, IntegrableOn (fun t => 1 - x.n t ^ 2) (Ioi A) := by
  let B := 2*v*|E|
  let H := fun t => B * x.l t - x.q t
  let d := fun t => B * (1 / x.w t) - (x.n t - x.u U t)
  have hd : ∀ᶠ t in atTop, HasDerivAt H (d t) t ∧ 0 ≤ 1 - x.n t ^ 2 ∧ 1 - x.n t ^ 2 ≤ d t := by
    filter_upwards [eventually_gt_atTop (0 : ℝ), deficit_bound S D] with t ht h
    exact ⟨((D.dl t ht).const_mul B).sub (D.dq t ht), h⟩
  have hl := D.finite.const_mul B
  have hq := frequent_nonneg S D
  obtain ⟨b,hb⟩ := tail_limit (f := H) (B := B * L + 1)
    (hd.mono fun t h => ⟨_,h.1,h.2.1.trans h.2.2⟩)
    ((hq.and_eventually (hl.eventually_lt_const (lt_add_one _))).mono
      fun t h => (sub_le_self _ h.1).trans h.2.le)
  have hQ : Tendsto x.q atTop (𝓝 (B * L - b)) := by simpa [H] using hl.sub hb
  have hv : 0 < v := lt_trans zero_lt_one S.hv
  have hn : ∀ᶠ t in atTop, 0 < x.n t ∧ x.n t ≤ 1 := (escape_ratio S D).mono
    fun t h => ⟨lt_of_lt_of_le (by positivity) h.2.1, h.2.2⟩
  refine ⟨⟨frequency_escape D, momentum_escape S D,
    ⟨_,ge_of_tendsto_of_frequently hQ hq,hQ⟩,?_⟩,?_⟩
  · obtain ⟨C,hC,hC'⟩ := D.bounded
    have hsq : Tendsto (fun t => (1 - x.n t)^2) atTop (𝓝 0) := by
      apply tail_decay (C := 2*C) hb
      filter_upwards [hd,hn,eventually_gt_atTop (0 : ℝ)] with t h ht ht0
      have dn := (D.dn t ht0).differentiableAt.hasDerivAt
      refine ⟨_,_,h.1,(dn.const_sub 1).pow 2, sq_nonneg _,?_,?_⟩
      · exact le_trans (by nlinarith [ht.1,ht.2]) h.2.2
      · have hlower := (abs_le.mp (hC' t ht0).2).1
        have hx : 1 - x.n t ≤ d t := le_trans (by nlinarith [ht.1,ht.2]) h.2.2
        norm_num
        nlinarith only [mul_le_mul_of_nonneg_left (neg_le.mp hlower) (sub_nonneg.mpr ht.2),
          mul_le_mul_of_nonneg_left hx hC.le]
    have hroot : Tendsto (fun t => 1 - x.n t) atTop (𝓝 0) := by
      have h := hsq.sqrt
      rw [Real.sqrt_zero] at h
      exact h.congr' (hn.mono fun t ht => Real.sqrt_sq (sub_nonneg.mpr ht.2))
    simpa using (tendsto_const_nhds (x := (1 : ℝ))).sub hroot
  · obtain ⟨A,hA⟩ := eventually_atTop.mp (hd.and (eventually_gt_atTop (0 : ℝ)))
    refine ⟨A, ?_⟩
    have hi : IntegrableOn d (Ioi A) := integrableOn_Ioi_deriv_of_nonneg'
      (fun t ht => (hA t ht).1.1)
      (fun t ht => (hA t (le_of_lt ht)).1.2.1.trans (hA t (le_of_lt ht)).1.2.2) hb
    have hc : ContinuousOn x.n (Ioi A) := fun t ht =>
      (D.dn t (hA t (le_of_lt ht)).2).continuousAt.continuousWithinAt
    refine Integrable.mono' hi ((continuousOn_const.sub (hc.pow 2)).aestronglyMeasurable measurableSet_Ioi) ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
    have h := (hA t (le_of_lt ht)).1.2
    rw [Real.norm_eq_abs, abs_of_nonneg h.1]
    exact h.2

theorem escape (S : Shape U v a) (D : Dynamics x U E L) : Escaped x :=
  (escape_with_deficit S D).1

end
end EndFlow

open Filter Topology Set
noncomputable section
namespace EndFlow

private theorem vanishing_limit_of_derivative {f g : ℝ → ℝ} {a b : ℝ}
    (hf : Tendsto f atTop (𝓝 a)) (hg : Tendsto g atTop (𝓝 b))
    (hd : ∀ᶠ t in atTop, HasDerivAt f (g t) t) : b = 0 := by
  have hs : Tendsto (fun t => f (t + 1) - f t) atTop (𝓝 0) := by
    simpa [Function.comp_def] using (hf.comp
      (tendsto_atTop_add_const_right atTop 1 tendsto_id)).sub hf
  refine tendsto_nhds_unique ?_ hs
  rw [tendsto_iff_forall_eventually_mem]
  intro s h
  obtain ⟨T,hT⟩ := eventually_atTop.1 (hd.and (hg.eventually h))
  filter_upwards [eventually_ge_atTop T] with t ht
  obtain ⟨x,hx,he⟩ := exists_hasDerivAt_eq_slope f g (show t < t + 1 by linarith)
    (fun u hu => (hT u (ht.trans hu.1)).1.continuousAt.continuousWithinAt)
    (fun u hu => (hT u (ht.trans hu.1.le)).1)
  have hm := (hT x (ht.trans hx.1.le)).2
  have hm' : g x ∈ s := hm
  simpa [he] using hm'

private theorem vanish_sq_control {f g : ℝ → ℝ}
    (hg : Tendsto g atTop (𝓝 0)) (hle : ∀ᶠ t in atTop, f t ^ 2 ≤ g t) :
    Tendsto f atTop (𝓝 0) := by
  rw [tendsto_zero_iff_abs_tendsto_zero]
  exact squeeze_zero' (Eventually.of_forall fun _ => abs_nonneg _)
    (hle.mono fun _ h => Real.abs_le_sqrt h) (by simpa using hg.sqrt)

variable {x : Curve} {U : ℝ → ℝ} {v a E L : ℝ}

theorem Shape.s_lim (S : Shape U v a) (hu : Tendsto (x.u U) atTop (𝓝 1)) :
    Tendsto x.s atTop (𝓝 (a ^ 2)) := by
  have hs (t : ℝ) : 0 ≤ x.s t := by unfold Curve.s; positivity
  have ha := sq_nonneg a
  rw [← S.pole] at hu
  apply tendsto_order.2
  constructor
  · intro r hr
    by_cases h : 0 ≤ r
    · exact (hu.eventually (lt_mem_nhds (S.mono h ha hr))).mono fun t ht =>
        (S.mono.lt_iff_lt h (hs t)).1 ht
    · exact Eventually.of_forall fun t => (lt_of_not_ge h).trans_le (hs t)
  · intro r hr
    have h := ha.trans hr.le
    exact (hu.eventually (gt_mem_nhds (S.mono ha h hr))).mono fun t ht =>
      (S.mono.lt_iff_lt (hs t) h).1 ht

theorem Shape.coef_cont (S : Shape U v a) : Continuous (coef U) :=
  continuous_const.mul (S.smooth.continuous_deriv (by simp))

private theorem shift_lim (D : Dynamics x U E L) (A : Escaped x) :
    Tendsto (x.u U) atTop (𝓝 1) := by
  have hu : Tendsto (fun t => (1 - E / x.w t) / x.n t) atTop (𝓝 1) := by
    simpa only [sub_zero, div_one] using! ((tendsto_const_nhds (x := (1 : ℝ))).sub (A.w.const_div_atTop E)).div A.n one_ne_zero
  refine hu.congr' ?_
  filter_upwards [eventually_gt_atTop (0 : ℝ), A.n.eventually (lt_mem_nhds zero_lt_one)] with t ht hn
  apply (div_eq_iff (ne_of_gt hn)).2
  unfold Curve.n
  field_simp [(D.pos t ht).ne']
  linarith only [D.energy t ht]

theorem transverse (S : Shape U v a) (D : Dynamics x U E L) (A : Escaped x) :
    Front x U a := by
  obtain ⟨Q,hQ,hq⟩ := A.q
  have hu := shift_lim D A
  have hs := S.s_lim hu
  have hg : Tendsto (x.g U) atTop (𝓝 (coef U (a^2))) :=
    S.coef_cont.continuousAt.tendsto.comp hs
  have hdef : Tendsto (fun t => 1 - x.n t ^ 2) atTop (𝓝 0) := by
    simpa using! (tendsto_const_nhds (x := (1 : ℝ))).sub (A.n.pow 2)
  have hj : Tendsto x.j atTop (𝓝 0) := by
    apply vanish_sq_control hdef
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
    linarith only [D.shell t ht, sq_nonneg (x.k t)]
  have hk : Tendsto x.k atTop (𝓝 0) := by
    apply vanish_sq_control hdef
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
    linarith only [D.shell t ht, sq_nonneg (x.j t)]
  have hv : Tendsto (fun t => x.j t ^ 2 + x.k t ^ 2) atTop (𝓝 0) := by
    simpa using! (hj.pow 2).add (hk.pow 2)
  have hr : Tendsto (fun t => x.y t ^ 2 + x.z t ^ 2) atTop (𝓝 (a^2 - Q^2)) := by
    refine (hs.sub (hq.pow 2)).congr' (Eventually.of_forall fun t => ?_)
    unfold Curve.s
    ring
  let d := fun t => x.j t * x.y t + x.k t * x.z t
  have hd : Tendsto d atTop (𝓝 0) := by
    have hvr := hv.mul hr
    rw [zero_mul] at hvr
    apply vanish_sq_control hvr
    apply Eventually.of_forall
    intro t
    dsimp [d]
    linarith only [sq_nonneg (x.j t * x.z t - x.k t * x.y t)]
  have hh : Tendsto (x.h U) atTop (𝓝 (coef U (a^2) * Q)) := by
    simpa [d, ← add_assoc] using! (A.n.mul hg).mul ((A.n.mul hq).add hd)
  let dd := fun t => x.j t ^ 2 + x.k t ^ 2 + x.n t * x.g U t * (x.y t ^ 2 + x.z t ^ 2) - x.h U t * d t
  have hdd : Tendsto dd atTop (𝓝 (coef U (a^2) * (a^2 - Q^2))) := by
    simpa [dd] using! (hv.add ((A.n.mul hg).mul hr)).sub (hh.mul hd)
  have hz : coef U (a^2) * (a^2 - Q^2) = 0 := by
    apply vanishing_limit_of_derivative hd hdd
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
    convert ((D.dj t ht).mul (D.dy t ht)).add ((D.dk t ht).mul (D.dz t ht)) using 1
    dsimp [dd, d]
    ring
  have he := (mul_eq_zero.mp hz).resolve_left (S.grad _ (sq_pos_of_pos S.ha)).ne'
  rw [he] at hr
  have hy : Tendsto x.y atTop (𝓝 0) :=
    vanish_sq_control hr (Eventually.of_forall fun t => le_add_of_nonneg_right (sq_nonneg _))
  have hz' : Tendsto x.z atTop (𝓝 0) :=
    vanish_sq_control hr (Eventually.of_forall fun t => le_add_of_nonneg_left (sq_nonneg _))
  have heq := (sq_eq_sq₀ S.ha.le hQ).mp (sub_eq_zero.mp he)
  subst Q
  exact ⟨hq, hy, hz', A.n, hj, hk, hu, hh⟩


theorem Shape.radius_lim (S : Shape U v a) (hu : Tendsto (x.u U) atTop (𝓝 1)) :
    Tendsto (fun t => Real.sqrt (x.s t)) atTop (𝓝 a) := by
  simpa only [Real.sqrt_sq S.ha.le] using (S.s_lim hu).sqrt

/-- Applies on the entire positive-time domain, even before the front regime. -/
theorem angular_zero (S : Shape U v a) (D : Dynamics x U E L) (A : Escaped x)
    (t : ℝ) (ht : 0 < t) : x.y t * x.c t - x.z t * x.b t = 0 := by
  have F := transverse S D A
  let J := fun u => x.y u * x.c u - x.z u * x.b u
  have hJ (u : ℝ) (hu : 0 < u) : HasDerivAt J 0 u := by
    convert ((D.dy u hu).mul (D.dc u hu)).sub ((D.dz u hu).mul (D.db u hu)) using 1
    unfold Curve.j Curve.k
    ring
  have hconst : ∀ᶠ u in atTop, J u = J t := by
    filter_upwards [eventually_gt_atTop t] with u hu
    obtain ⟨m,_,he⟩ := exists_hasDerivAt_eq_slope J (fun _ => 0) hu
      (fun r hr => (hJ r (ht.trans_le hr.1)).continuousAt.continuousWithinAt)
      (fun r hr => hJ r (ht.trans hr.1))
    exact sub_eq_zero.mp ((div_eq_zero_iff.mp he.symm).resolve_right (sub_ne_zero.mpr hu.ne'))
  let R := fun u => x.y u ^ 2 + x.z u ^ 2
  let B := fun u => x.b u ^ 2 + x.c u ^ 2
  let M := fun u => x.y u * x.b u + x.z u * x.c u
  let G := fun u => x.P u * x.g U u
  have hR : Tendsto R atTop (𝓝 0) := by simpa [R] using! (F.y.pow 2).add (F.z.pow 2)
  have hG : ∀ᶠ u in atTop, 0 < G u := by
    filter_upwards [A.P.eventually (eventually_gt_atTop 0),
      (S.s_lim F.u).eventually (lt_mem_nhds (sq_pos_of_pos S.ha))] with u hP hs
    exact mul_pos hP (S.grad _ hs)
  obtain ⟨T,hT⟩ := eventually_atTop.1 ((eventually_gt_atTop (0 : ℝ)).and hG)
  have dM (u : ℝ) (hu : T ≤ u) : HasDerivAt M (B u / x.w u + G u * R u) u := by
    have h := (hT u hu).1
    convert ((D.dy u h).mul (D.db u h)).add ((D.dz u h).mul (D.dc u h)) using 1
    dsimp [B,G,R,Curve.j,Curve.k]
    ring
  have mM : MonotoneOn M (Ici T) := monotoneOn_of_hasDerivWithinAt_nonneg
    (convex_Ici T) (fun u hu => (dM u hu).continuousAt.continuousWithinAt)
    (fun u hu => (dM u (interior_subset hu)).hasDerivWithinAt) (by
      intro u hu
      obtain ⟨hp,hg⟩ := hT u (interior_subset hu)
      have hw := D.pos u hp
      dsimp [B,R]
      positivity)
  have hM (u : ℝ) (hu : T ≤ u) : M u ≤ 0 := by
    by_contra! hp
    have dR (v : ℝ) (hv : u ≤ v) : HasDerivAt R (2 * M v / x.w v) v := by
      have h := (hT v (hu.trans hv)).1
      convert ((D.dy v h).pow 2).add ((D.dz v h).pow 2) using 1
      dsimp [M, Curve.j, Curve.k]
      ring
    have mR : MonotoneOn R (Ici u) := monotoneOn_of_hasDerivWithinAt_nonneg
      (convex_Ici u) (fun v hv => (dR v hv).continuousAt.continuousWithinAt)
      (fun v hv => (dR v (interior_subset hv)).hasDerivWithinAt) (by
        intro v hv
        have huv : u ≤ v := interior_subset hv
        have hm := hp.trans_le (mM hu (hu.trans huv) huv)
        have hw := D.pos v (hT v (hu.trans huv)).1
        positivity)
    have hr : R u ≤ 0 := ge_of_tendsto hR ((eventually_ge_atTop u).mono fun v hv =>
      mR (le_refl u) hv hv)
    unfold R at hr
    have hy : x.y u = 0 := by nlinarith [sq_nonneg (x.z u)]
    have hz : x.z u = 0 := by nlinarith [sq_nonneg (x.y u)]
    simp [M,hy,hz] at hp
  have dB (u : ℝ) (hu : T ≤ u) : HasDerivAt B (2 * G u * M u) u := by
    have h := (hT u hu).1
    convert ((D.db u h).pow 2).add ((D.dc u h).pow 2) using 1
    dsimp [G,M]
    ring
  have mB : AntitoneOn B (Ici T) := antitoneOn_of_hasDerivWithinAt_nonpos
    (convex_Ici T) (fun u hu => (dB u hu).continuousAt.continuousWithinAt)
    (fun u hu => (dB u (interior_subset hu)).hasDerivWithinAt) (by
      intro u hu
      have htu : T ≤ u := interior_subset hu
      exact mul_nonpos_of_nonneg_of_nonpos (mul_pos zero_lt_two (hT u htu).2).le (hM u htu))
  have hh : J t ^ 2 ≤ 0 := by
    have h := hR.mul_const (B T)
    rw [zero_mul] at h
    refine ge_of_tendsto h ?_
    filter_upwards [hconst, eventually_ge_atTop T] with u he hu
    rw [← he]
    apply le_trans _ (mul_le_mul_of_nonneg_left (mB (le_refl T) hu hu) (show 0 ≤ R u by unfold R; positivity))
    dsimp [R,B,J]
    linarith only [sq_nonneg (x.y u * x.b u + x.z u * x.c u)]
  exact sq_eq_zero_iff.mp (le_antisymm hh (sq_nonneg _))
end EndFlow
end

noncomputable section
namespace EndFlow
open Axial
variable {x : Curve} {U : ℝ → ℝ} {v a σ R : ℝ}

/-- The radial coefficient is the physical derivative divided by radius. -/
theorem radial_deriv (hU : ContDiff ℝ ∞ U) (r : ℝ) :
    HasDerivAt (fun t : ℝ => U (t^2)) (coef U (r^2) * r) r := by
  have h := ((hU.differentiable (by simp)) (r^2)).hasDerivAt.comp r
    ((hasDerivAt_id' r).pow 2)
  simp only [Function.comp_def, Pi.pow_apply, Nat.cast_ofNat, show 2-1 = (1:ℕ) from rfl,
    pow_one, mul_one] at h
  convert h using 1
  unfold coef; ring

theorem radial_coef (hU : ContDiff ℝ ∞ U) {r : ℝ} (hr : 0 < r) :
    coef U (r^2) = deriv (fun t : ℝ => U (t^2)) r / r := by
  rw [(radial_deriv hU r).deriv, mul_div_cancel_right₀ _ hr.ne']

open Real in
private theorem radial_formula (hσ : 0 < σ) (hR : 0 < R)
    (hU : ContDiff ℝ ∞ U) (he : ∀ s ≥ 0, U s = v - alcShape v σ R s) (r : ℝ) :
    coef U (r^2) * r = 2 * σ * v * cosh (σ*R)^2 *
      (sinh (σ*r) * cosh (σ*r)) / (sinh (σ*r)^2 + cosh (σ*R)^2)^2 := by
  have heq : (fun t : ℝ => U (t^2)) = fun t : ℝ =>
      v - v * cosh (σ*R)^2 / (sinh (σ*t)^2 + cosh (σ*R)^2) := by
    funext t
    rw [he _ (sq_nonneg t), alcShape_eq hσ hR]
    dsimp only
    rw [sqrt_sq_eq_abs]
    rcases le_total 0 t with ht | ht
    · rw [abs_of_nonneg ht]
    · rw [abs_of_nonpos ht, mul_neg, sinh_neg, neg_sq]
  have hd := (((hasDerivAt_id' r).const_mul σ).sinh.pow 2).add_const (cosh (σ*R)^2)
  have hc := cosh_pos (σ*R)
  have h := ((hasDerivAt_const r (v * cosh (σ*R)^2)).div hd (by dsimp; positivity)).const_sub v
  rw [← (radial_deriv hU r).deriv, heq]
  refine h.deriv.trans ?_
  simp only [Pi.pow_apply]; ring

open Real in
private theorem radial_bound (hv : 0 < v) (hσ : 0 < σ) (hR : 0 < R)
    (hU : ContDiff ℝ ∞ U) (he : ∀ s ≥ 0, U s = v - alcShape v σ R s)
    (s r : ℝ) (hr : r^2 ≤ s) : |coef U s * r| ≤ 2 * σ * v * cosh (σ*R)^2 := by
  have hs := (sq_nonneg r).trans hr
  have hc := cosh_pos (σ*R)
  have ht := cosh_pos (σ*√s)
  have hy := sinh_nonneg_iff.mpr (mul_nonneg hσ.le (sqrt_nonneg s))
  have lim : |coef U s * r| ≤ |coef U s * √s| := by
    rw [abs_mul, abs_mul, abs_of_nonneg (sqrt_nonneg s), ← sqrt_sq_eq_abs r]
    exact mul_le_mul_of_nonneg_left (sqrt_le_sqrt hr) (abs_nonneg _)
  have heq := radial_formula hσ hR hU he (√s)
  rw [sq_sqrt hs] at heq
  refine lim.trans ?_
  rw [heq, abs_of_nonneg (by positivity), div_le_iff₀ (by positivity)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  have hc' : 1 ≤ cosh (σ*R)^2 := by nlinarith [one_le_cosh (σ*R)]
  have ht' : cosh (σ*√s)^2 ≤ sinh (σ*√s)^2 + cosh (σ*R)^2 := by
    rw [cosh_sq]; linarith
  calc
    _ ≤ cosh (σ*√s) * cosh (σ*√s) := mul_le_mul_of_nonneg_right (sinh_lt_cosh _).le ht.le
    _ ≤ sinh (σ*√s)^2 + cosh (σ*R)^2 := by rw [← sq]; exact ht'
    _ ≤ _ := by nlinarith [sq_nonneg (sinh (σ*√s))]

open Real in
theorem alcShape_exists (hv : 1 < v) (hσ : 0 < σ) (hR : 0 < R) :
    ∃ U a, Shape U v a ∧ ∀ s ≥ 0, U s = v - alcShape v σ R s := by
  obtain ⟨F, hf, hf'⟩ := alcSmoothExtension (v := v) hσ hR
  obtain ⟨a, ha, hp, _⟩ := alcHorizon hv hσ hR
  let U : ℝ → ℝ := fun s => v - F s
  have hU : ContDiff ℝ ∞ U := contDiff_const.sub hf
  have he (s : ℝ) (hs : 0 ≤ s) : U s = v - alcShape v σ R s := by rw [← hf' s hs]
  have hv' : 0 < v := by linarith
  have hc := cosh_pos (σ*R)
  have hd (s : ℝ) (hs : 0 < s) : 0 < deriv U s := by
    have h : F =ᶠ[𝓝 s] alcShape v σ R :=
      (lt_mem_nhds hs).mono fun t ht => hf' t (le_of_lt ht)
    rw [((hf.differentiable (by simp) s).hasDerivAt.const_sub v).deriv, h.deriv_eq]
    exact neg_pos.mpr (alcShape_strict hv' hσ hR hs)
  have hm : StrictMonoOn U (Ici 0) := by
    apply strictMonoOn_of_deriv_pos (convex_Ici _) hU.continuous.continuousOn
    rw [interior_Ici]; exact hd
  refine ⟨U, a, ⟨hU, hv, ha, ?_, ?_, hm, fun s hs => mul_pos (by norm_num) (hd s hs),
    2 * σ * v * cosh (σ*R)^2, by positivity, radial_bound hv' hσ hR hU he⟩, he⟩
  · rw [he _ (sq_nonneg a), hp]; ring
  · intro s hs
    constructor
    · have h0 : U 0 = 0 := by
        rw [he 0 le_rfl, alcShape_eq hσ hR]
        simp [hc.ne']
      exact h0.symm.le.trans (hm.monotoneOn self_mem_Ici hs hs)
    · rw [he s hs, alcShape_eq hσ hR]
      apply sub_le_self; dsimp; positivity

private structure Steady (f : Scalar) : Prop where
  smooth : ContDiff ℝ ∞ f
  time : ∀ p q : Point, (∀ i : Ix, i ≠ 0 → p i = q i) → f p = f q

private theorem Steady.partial {f : Scalar} (h : Steady f) (i : Ix) : Steady (coordD i f) := by
  refine ⟨Chart.cf_smooth h.smooth i, ?_⟩
  intro p q hpq
  unfold coordD
  congr 1
  funext r
  apply h.time
  intro j hj; simp only [Pi.add_apply, hpq j hj]

private theorem steady_conn {g gi : Tensor}
    (hg : ∀ i j, Steady (fun p => g p i j)) (hi : ∀ i j, Steady (fun p => gi p i j))
    (k i j : Ix) : Steady (conn g gi k i j) := by
  constructor
  · unfold conn
    refine ContDiff.div_const (ContDiff.sum ?_) _
    intro l _
    exact (hi k l).smooth.mul ((((hg j l).partial i).smooth.add
      ((hg i l).partial j).smooth).sub ((hg i j).partial l).smooth)
  · intro p q hpq
    unfold conn
    apply congrArg (· / 2)
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [(hi k l).time p q hpq, ((hg j l).partial i).time p q hpq,
      ((hg i l).partial j).time p q hpq, ((hg i j).partial l).time p q hpq]

private theorem steady_curvature (hU : ContDiff ℝ ∞ U) (i j : Ix) :
    Steady (fun p => curvature (fun z => -U z.2) (fun _ => 0) p i j) := by
  let B : Profile := fun z => -U z.2
  let X : ℝ → ℝ := fun _ => 0
  have hb : Steady (shift B X) := by
    refine ⟨Chart.smooth ⟨(hU.comp contDiff_snd).neg, contDiff_const⟩, ?_⟩
    intro p q h; simp only [shift, B, X, h 1 (by decide), h 2 (by decide), h 3 (by decide)]
  have hg (i j : Ix) : Steady (fun p => metric B X p i j) := by
    constructor
    · have hh := hb.smooth
      fin_cases i <;> fin_cases j <;> simp [metric] <;> fun_prop
    · intro p q h; unfold metric; rw [hb.time p q h]
  have hi (i j : Ix) : Steady (fun p => inverse B X p i j) := by
    constructor
    · have hh := hb.smooth
      fin_cases i <;> fin_cases j <;> simp [inverse] <;> fun_prop
    · intro p q h; unfold inverse; rw [hb.time p q h]
  have H := steady_conn hg hi
  change Steady (fun p => ric (metric B X) (inverse B X) p i j)
  constructor
  · unfold ric
    refine ContDiff.sum ?_
    intro k _
    refine ((((H k i j).partial k).smooth.sub ((H k i k).partial j).smooth).add (ContDiff.sum ?_))
    intro l _
    exact ((H k i j).smooth.mul (H l k l).smooth).sub ((H k i l).smooth.mul (H l j k).smooth)
  · intro p q hpq
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [((H k i j).partial k).time p q hpq, ((H k i k).partial j).time p q hpq]
    congr 1
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [(H k i j).time p q hpq, (H l k l).time p q hpq,
      (H k i l).time p q hpq, (H l j k).time p q hpq]

theorem stationary_Ric (hU : ContDiff ℝ ∞ U) (t T q y z : ℝ) :
    curvature (fun p => -U p.2) (fun _ => 0) ![t+T,q,y,z] =
      curvature (fun p => -U p.2) (fun _ => 0) ![t,q,y,z] := by
  funext i j
  apply (steady_curvature hU i j).time
  intro k hk; fin_cases k <;> simp_all

private theorem pole_Ric (S : Shape U v a) :
    quad (curvature (fun p => -U p.2) (fun _ => 0)) (axis 0 a) ![1,0,0,0] =
      -2 * coef U (a^2) := by
  let B : Profile := fun p => -U p.2
  let X : ℝ → ℝ := fun _ => 0
  have h : Regular B X := ⟨(S.smooth.comp contDiff_snd).neg, contDiff_const⟩
  have ht : tangent B X 0 a 1 = ![1,0,0,0] := by simp [tangent, speed, B, X, S.pole]
  rw [← ht, axial_ric h]
  change 4 * (1:ℝ)^2 * deriv (-U) ((a-0)^2) = _
  rw [deriv.neg, sub_zero, coef]; ring

theorem normalized_Ric (S : Shape U v a) (A : Front x U a) :
    Tendsto (fun t => quad (curvature (fun p => -U p.2) (fun _ => 0))
      ![t,x.q t,x.y t,x.z t] ![1,x.n t - x.u U t,x.j t,x.k t]) atTop
      (𝓝 (-2 * coef U (a^2))) := by
  have hp : Tendsto (fun t => (![0,x.q t,x.y t,x.z t] : Point)) atTop (𝓝 (axis 0 a)) := by
    apply tendsto_pi_nhds.mpr
    intro i; fin_cases i <;> simp [axis]
    · exact A.q
    · exact A.y
    · exact A.z
  have hV : Tendsto (fun t => (![1,x.n t - x.u U t,x.j t,x.k t] : Point)) atTop
      (𝓝 ![1,0,0,0]) := by
    apply tendsto_pi_nhds.mpr
    intro i; fin_cases i <;> simp
    · simpa using A.n.sub A.u
    · exact A.j
    · exact A.k
  rw [← pole_Ric S]
  unfold quad
  apply tendsto_finsetSum
  intro i _
  apply tendsto_finsetSum
  intro j _
  refine Tendsto.mul (Tendsto.mul ?_ (tendsto_pi_nhds.mp hV i)) (tendsto_pi_nhds.mp hV j)
  have hc := (steady_curvature S.smooth i j).smooth.continuous.tendsto (axis 0 a)
  refine (hc.comp hp).congr' (Eventually.of_forall fun t => ?_)
  simpa [Function.comp_def] using congrFun (congrFun
    (stationary_Ric S.smooth 0 t (x.q t) (x.y t) (x.z t)).symm i) j

theorem quad_scale_Ric (g : Tensor) (p k : Point) (c : ℝ) :
    quad g p (c • k) = c^2 * quad g p k := by
  simp only [quad, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  ring

theorem blowup_Ric (S : Shape U v a) (A : Front x U a) (hw : Tendsto x.w atTop atTop) :
    Tendsto (fun t => quad (curvature (fun p => -U p.2) (fun _ => 0))
      ![t,x.q t,x.y t,x.z t] (x.w t • ![1,x.n t - x.u U t,x.j t,x.k t])) atTop atBot := by
  have hc := S.grad _ (sq_pos_of_pos S.ha)
  have hn : -2 * coef U (a^2) < 0 := mul_neg_of_neg_of_pos (by norm_num) hc
  simpa only [quad_scale_Ric, sq] using (hw.atTop_mul_atTop₀ hw).atTop_mul_neg hn (normalized_Ric S A)

theorem scaled_Ric (S : Shape U v a) (A : Front x U a) {L : ℝ}
    (hrate : Tendsto (fun t => x.w t * (L - x.l t)) atTop (𝓝 (1 / (coef U (a^2) * a)))) :
    Tendsto (fun t => (L - x.l t)^2 * quad (curvature (fun p => -U p.2) (fun _ => 0))
      ![t,x.q t,x.y t,x.z t] (x.w t • ![1,x.n t - x.u U t,x.j t,x.k t])) atTop
      (𝓝 (-2 / (a * (coef U (a^2) * a)))) := by
  have hc := S.grad _ (sq_pos_of_pos S.ha)
  have ha := S.ha
  have he : -2 / (a * (coef U (a^2) * a)) = (1 / (coef U (a^2) * a))^2 *
      (-2 * coef U (a^2)) := by field_simp
  rw [he]
  refine ((hrate.pow 2).mul (normalized_Ric S A)).congr' (Eventually.of_forall fun t => ?_)
  simp only [quad_scale_Ric, mul_pow]; ring

end EndFlow
end


open Filter Topology Set
open scoped ContDiff
noncomputable section
namespace EndFlow
variable {x : Curve} {U : ℝ → ℝ} {v a E L : ℝ}
open Axial

private theorem du_dt (S : Shape U v a) {t : ℝ}
    (hq : HasDerivAt x.q (x.n t - x.u U t) t)
    (hy : HasDerivAt x.y (x.j t) t) (hz : HasDerivAt x.z (x.k t) t) :
    HasDerivAt (x.u U) (x.g U t * ((x.n t - x.u U t) * x.q t + x.j t * x.y t + x.k t * x.z t)) t := by
  have ds := ((hq.pow 2).add (hy.pow 2)).add (hz.pow 2)
  have hu := ((S.smooth.differentiable (by simp)) (x.s t)).hasDerivAt
  convert hu.comp t ds using 1
  all_goals first | rfl | (simp [Curve.g, coef, Curve.s]; ring)

private theorem dynConst {f : ℝ → ℝ} (hd : ∀ t > 0, HasDerivAt f 0 t) {t : ℝ} (ht : 0 < t) :
    f t = f 1 :=
  isOpen_Ioi.is_const_of_deriv_eq_zero isPreconnected_Ioi
    (fun z hz => (hd z hz).differentiableAt.differentiableWithinAt)
    (fun z hz => (hd z hz).deriv) ht (show (0:ℝ) < 1 by norm_num)

private theorem dynBound (S : Shape U v a)
    (sh : ∀ t > 0, x.n t ^ 2 + x.j t ^ 2 + x.k t ^ 2 ≤ 1)
    (dn : ∀ t > 0, HasDerivAt x.n (x.n t * (x.g U t * x.q t) - x.h U t * x.n t) t) :
    ∃ C : ℝ, 0 < C ∧ ∀ t > 0, |x.h U t| ≤ C ∧ |deriv x.n t| ≤ C := by
  obtain ⟨C,hC,H⟩ := S.bounded
  refine ⟨4*C, by positivity, ?_⟩
  intro t ht
  have h := sh t ht
  have hn := (sq_le_one_iff_abs_le_one (x.n t)).mp (by nlinarith [sq_nonneg (x.j t), sq_nonneg (x.k t)])
  have hj := (sq_le_one_iff_abs_le_one (x.j t)).mp (by nlinarith [sq_nonneg (x.n t), sq_nonneg (x.k t)])
  have hk := (sq_le_one_iff_abs_le_one (x.k t)).mp (by nlinarith [sq_nonneg (x.n t), sq_nonneg (x.j t)])
  have hb {r m : ℝ} (hr : r^2 ≤ x.s t) (hm : |m| ≤ 1) : |m * (x.g U t * r)| ≤ C := by
    rw [abs_mul]
    exact (mul_le_of_le_one_left (abs_nonneg _) hm).trans (H _ _ hr)
  have hq := hb (show x.q t ^ 2 ≤ x.s t by unfold Curve.s; nlinarith [sq_nonneg (x.y t), sq_nonneg (x.z t)]) hn
  have hy := hb (show x.y t ^ 2 ≤ x.s t by unfold Curve.s; nlinarith [sq_nonneg (x.q t), sq_nonneg (x.z t)]) hj
  have hz := hb (show x.z t ^ 2 ≤ x.s t by unfold Curve.s; nlinarith [sq_nonneg (x.q t), sq_nonneg (x.y t)]) hk
  have hh : |x.h U t| ≤ 3*C := by
    rw [show x.h U t = x.n t * (x.n t * (x.g U t * x.q t) + x.j t * (x.g U t * x.y t) + x.k t * (x.g U t * x.z t)) by unfold Curve.h; ring, abs_mul]
    apply (mul_le_of_le_one_left (abs_nonneg _) hn).trans
    refine (abs_add_le _ _).trans <| (add_le_add ((abs_add_le _ _).trans (add_le_add hq hy)) hz).trans ?_
    linarith
  refine ⟨by linarith, ?_⟩
  rw [(dn t ht).deriv]
  refine (abs_sub _ _).trans <| (add_le_add hq ?_).trans (show C + 3*C ≤ 4*C by linarith)
  rw [abs_mul]
  exact (mul_le_of_le_one_right (abs_nonneg _) hn).trans hh

private theorem deriveDynamics (S : Shape U v a)
    (pos : ∀ t > 0, 0 < x.w t)
    (causal : x.P 1 ^ 2 + x.b 1 ^ 2 + x.c 1 ^ 2 ≤ x.w 1 ^ 2)
    (dq : ∀ t > 0, HasDerivAt x.q (x.n t - x.u U t) t)
    (dy : ∀ t > 0, HasDerivAt x.y (x.j t) t)
    (dz : ∀ t > 0, HasDerivAt x.z (x.k t) t)
    (dP : ∀ t > 0, HasDerivAt x.P (x.P t * (x.g U t * x.q t)) t)
    (db : ∀ t > 0, HasDerivAt x.b (x.P t * (x.g U t * x.y t)) t)
    (dc : ∀ t > 0, HasDerivAt x.c (x.P t * (x.g U t * x.z t)) t)
    (dw : ∀ t > 0, HasDerivAt x.w (x.h U t * x.w t) t)
    (dl : ∀ t > 0, HasDerivAt x.l (1 / x.w t) t)
    (finite : Tendsto x.l atTop (𝓝 L)) : ∃ E, Dynamics x U E L := by
  have normConst : ∀ t > 0, HasDerivAt (fun t => x.P t ^ 2 + x.b t ^ 2 + x.c t ^ 2 - x.w t ^ 2) 0 t := by
    intro t ht
    have hw := (pos t ht).ne'
    convert ((((dP t ht).pow 2).add ((db t ht).pow 2)).add ((dc t ht).pow 2)).sub ((dw t ht).pow 2) using 1
    simp [Curve.h, Curve.n, Curve.j, Curve.k]
    field_simp
    ring
  have sh : ∀ t > 0, x.n t ^ 2 + x.j t ^ 2 + x.k t ^ 2 ≤ 1 := by
    intro t ht
    simp only [Curve.n, Curve.j, Curve.k, div_pow, ← add_div]
    rw [div_le_iff₀ (sq_pos_of_pos (pos t ht))]
    have he := dynConst normConst ht
    linarith
  have dn' (f r : ℝ → ℝ) (df : ∀ t > 0, HasDerivAt f (x.P t * (x.g U t * r t)) t) :
      ∀ t > 0, HasDerivAt (fun t => f t / x.w t)
        (x.n t * (x.g U t * r t) - x.h U t * (f t / x.w t)) t := by
    intro t ht
    have hw := (pos t ht).ne'
    convert (df t ht).div (dw t ht) hw using 1
    unfold Curve.n
    field_simp
  refine ⟨x.w 1 - x.u U 1 * x.P 1, pos, ?_, sh, dq, dy, dz, dP, db, dc, dw,
    dn' _ _ dP, dn' _ _ db, dn' _ _ dc, dl, finite, dynBound S sh (dn' _ _ dP)⟩
  intro t ht
  apply sub_eq_iff_eq_add.mp
  apply dynConst (f := fun r => x.w r - x.u U r * x.P r) _ ht
  intro r hr
  have hu := du_dt S (dq r hr) (dy r hr) (dz r hr)
  have hw := (pos r hr).ne'
  convert (dw r hr).sub (hu.mul (dP r hr)) using 1
  unfold Curve.h Curve.n
  field_simp
  ring

theorem affineRate (S : Shape U v a) (D : Dynamics x U E L) (A : Escaped x) (F : Front x U a) :
    Tendsto (fun t => (L - x.l t) * x.w t) atTop (𝓝 ((coef U (a^2) * a)⁻¹)) := by
  have hκ := mul_pos (S.grad _ (sq_pos_of_pos S.ha)) S.ha
  have hf : Tendsto (fun t => L - x.l t) atTop (𝓝 0) := by
    simpa using (tendsto_const_nhds (x := L)).sub D.finite
  have hl : Tendsto (fun t => (x.w t)⁻¹ / (L - x.l t)) atTop (𝓝 (coef U (a^2) * a)) := by
    apply HasDerivAt.lhopital_zero_atTop_on_Ioi (a := 0)
      (f' := fun t => -(x.h U t * x.w t) / (x.w t)^2) (g' := fun t => -(1 / x.w t))
      (fun t ht => (D.dw t ht).inv (D.pos t ht).ne')
      (fun t ht => (D.dl t ht).const_sub L)
      (fun t ht => neg_ne_zero.mpr (one_div_ne_zero (D.pos t ht).ne')) A.w.inv_tendsto_atTop hf
    refine F.h.congr' ?_
    filter_upwards [eventually_gt_atTop (0:ℝ)] with t ht
    have hw := (D.pos t ht).ne'
    field_simp
  simpa [div_eq_mul_inv, mul_comm] using hl.inv₀ hκ.ne'

private theorem clockInverse {r : ℝ} {f w : ℝ → ℝ} (hr : r < L)
    (df : ∀ s ∈ Ioo r L, HasDerivAt f (w s) s) (pos : ∀ s ∈ Ioo r L, 0 < w s)
    (hf : Tendsto f (𝓝[<] L) atTop) :
    ∃ (T : ℝ) (l : ℝ → ℝ), (∀ t > 0, l t ∈ Ioo r L ∧ f (l t) = t + T ∧ HasDerivAt l (1 / w (l t)) t) ∧
      Tendsto l atTop (𝓝 L) ∧ (∀ᶠ s in 𝓝[<] L, l (f s - T) = s) := by
  obtain ⟨b,hrb,hbL⟩ := exists_between hr
  let F := fun s => f s - f b
  have dF (s : ℝ) (hs : s ∈ Ioo r L) : HasDerivAt F (w s) s := (df s hs).sub_const _
  have hc : ContinuousOn F (Ioo r L) := fun s hs => (dF s hs).continuousAt.continuousWithinAt
  have hm : StrictMonoOn F (Ioo r L) := strictMonoOn_of_deriv_pos (convex_Ioo _ _) hc (by
    intro s hs
    rw [(dF s (interior_subset hs)).deriv]
    exact pos s (interior_subset hs))
  have ht : Tendsto F (𝓝[<] L) atTop := by
    apply tendsto_atTop.mpr
    intro t
    filter_upwards [hf.eventually (eventually_ge_atTop (t + f b))] with s hs using le_sub_iff_add_le.mpr hs
  have H : ∀ t ∈ Ioi (0:ℝ), ∃ s ∈ Ioo b L, F s = t := by
    intro t ht0
    obtain ⟨d,⟨hbd,hdL⟩,hd⟩ := ((show ∀ᶠ d in 𝓝[<] L, d ∈ Ioo b L from Ioo_mem_nhdsLT hbL).and
      (ht.eventually (eventually_gt_atTop t))).exists
    obtain ⟨s,hs,he⟩ := intermediate_value_Icc hbd.le (hc.mono <| Icc_subset_Ioo hrb hdL)
      (show t ∈ Icc (F b) (F d) from ⟨by simpa [F] using (le_of_lt ht0), hd.le⟩)
    have hbs := hs.1.lt_of_ne (by intro e; subst s; simp [F] at he; exact (ne_of_gt ht0) he.symm)
    exact ⟨s,⟨hbs,hs.2.trans_lt hdL⟩,he⟩
  choose! l hl he using H
  have hl' (t : ℝ) (ht : t ∈ Ioi (0:ℝ)) : l t ∈ Ioo r L := ⟨hrb.trans (hl t ht).1,(hl t ht).2⟩
  have hi (s : ℝ) (hs : s ∈ Ioo b L) : l (F s) = s := by
    have hsr : s ∈ Ioo r L := ⟨hrb.trans hs.1,hs.2⟩
    have hp : F s ∈ Ioi (0:ℝ) := by
      change 0 < F s
      exact (show F b = 0 by simp [F]) ▸ hm ⟨hrb,hbL⟩ hsr hs.1
    exact hm.injOn (hl' _ hp) hsr (he _ hp)
  have ml : StrictMonoOn l (Ioi 0) := by
    intro t ht u hu htu
    apply (hm.lt_iff_lt (hl' t ht) (hl' u hu)).mp
    rwa [he t ht, he u hu]
  refine ⟨f b, l, ?_, ?_, ?_⟩
  · intro t hp
    have hlt := hl' t hp
    refine ⟨hlt, sub_eq_iff_eq_add.mp (he t hp), ?_⟩
    rw [one_div]
    apply HasDerivAt.of_local_left_inverse _ (dF (l t) hlt) (pos _ hlt).ne'
    · filter_upwards [lt_mem_nhds hp] with u hu using he u hu
    · apply ml.continuousAt_of_image_mem_nhds (lt_mem_nhds hp)
      refine mem_of_superset (isOpen_Ioo.mem_nhds (hl t hp)) ?_
      intro s hs
      refine ⟨F s, ?_, hi s hs⟩
      change 0 < F s
      simpa only [show F b = 0 by simp [F]] using hm ⟨hrb,hbL⟩ ⟨hrb.trans hs.1,hs.2⟩ hs.1
  · apply tendsto_order.mpr
    constructor
    · intro c hc'
      obtain ⟨s,hcs,hsL⟩ := exists_between (max_lt hbL hc')
      filter_upwards [eventually_gt_atTop (0:ℝ),eventually_gt_atTop (F s)] with t hp ht'
      apply (lt_of_le_of_lt (le_max_right b c) hcs).trans
      apply (hm.lt_iff_lt ⟨hrb.trans ((le_max_left _ _).trans_lt hcs),hsL⟩ (hl' t hp)).mp
      rwa [he t hp]
    · intro c hc'
      filter_upwards [eventually_gt_atTop (0:ℝ)] with t hp using (hl t hp).2.trans hc'
  · filter_upwards [Ioo_mem_nhdsLT hbL] with s hs using hi s hs

private theorem gradU (S : Shape U v a) (p : Point) (i : Ix) :
    coordD i (shift (fun b => -U b.2) (fun _ => 0)) p =
    -coef U ((p 1)^2+(p 2)^2+(p 3)^2) * ![0,p 1,p 2,p 3] i := by
  have hu := S.smooth.differentiable (by simp)
  have d (m : Ix) : HasDerivAt (fun r : ℝ => p m + r * (Pi.single i (1:ℝ) : Point) m) ((Pi.single i (1:ℝ) : Point) m) 0 := by
    simpa using (((hasDerivAt_id' (0:ℝ)).mul_const ((Pi.single i (1:ℝ) : Point) m)).const_add (p m))
  have hs := (((d 1).pow 2).add ((d 2).pow 2)).add ((d 3).pow 2)
  have hd := ((hu _).hasDerivAt.comp 0 hs).neg.deriv
  simp [coordD, shift, Function.comp_def, Pi.pow_def, coef] at hd ⊢
  rw [hd]
  fin_cases i <;> simp <;> ring

open Axial.Chart in
set_option maxHeartbeats 1200000 in
private theorem accel (S : Shape U v a) (p k : Point) (m : Ix) :
    let B : Profile := fun b => -U b.2
    let s := (p 1)^2+(p 2)^2+(p 3)^2
    let P := k 1 + U s * k 0
    let J := coef U s * (P * p 1 + k 2 * p 2 + k 3 * p 3)
    let D := coef U s * (k 1 * p 1 + k 2 * p 2 + k 3 * p 3)
    (-(∑ i, ∑ j, conn (metric B (fun _ => 0)) (inverse B (fun _ => 0)) m i j p * k i * k j)) =
    ![P * J, P * k 0 * (coef U s * p 1) - U s * (P * J) - D * k 0,
      P * k 0 * (coef U s * p 2), P * k 0 * (coef U s * p 3)] m := by
  have reg : Regular (fun b => -U b.2) (fun _ => 0) := ⟨(S.smooth.comp contDiff_snd).neg, contDiff_const⟩
  dsimp only
  fin_cases m <;> simp [Fin.sum_univ_four, actual_G reg, G, lift, V, gradU S] <;>
    simp [shift] <;> ring

variable {r T : ℝ} {γ V : ℝ → Point} {l : ℝ → ℝ}

/-- An oriented causal geodesic on an arbitrary nonempty open affine interval.
    The endpoint parameter is finite, but there is no spacetime event limit. -/
structure AffineEnd (B : Profile) (γ V : ℝ → Point) (r L ε : ℝ) : Prop where
  interval : r < L
  oriented : ∀ s ∈ Ioo r L, 0 < ε * V s 0
  causal : ∀ s ∈ Ioo r L, quad (metric B (fun _ => 0)) (γ s) (V s) ≤ 0
  velocity : ∀ s ∈ Ioo r L, HasDerivAt γ (V s) s
  geodesic : ∀ s ∈ Ioo r L, ∀ m, HasDerivAt (fun u => V u m)
    (-(∑ i, ∑ j, conn (metric B (fun _ => 0)) (inverse B (fun _ => 0)) m i j (γ s) * V s i * V s j)) s
  noLimit : ¬ ∃ p, Tendsto γ (𝓝[<] L) (𝓝 p)

private abbrev FutureEnd (B : Profile) (γ V : ℝ → Point) (r L : ℝ) := AffineEnd B γ V r L 1

private theorem AffineEnd.future {B : Profile} (G : AffineEnd B γ V r L 1) : ∀ s ∈ Ioo r L, 0 < V s 0 := by
  simpa only [one_mul] using G.oriented


private theorem AffineEnd.escape (G : AffineEnd (fun b => -U b.2) γ V r L 1) (S : Shape U v a) :
    Tendsto (fun s => γ s 0) (𝓝[<] L) atTop := by
  let f := fun s => γ s 0
  let C := 1 + v
  have hC : 0 < C := add_pos one_pos (lt_trans zero_lt_one S.hv)
  have d (i : Ix) (s : ℝ) (hs : s ∈ Ioo r L) : HasDerivAt (fun u => γ u i) (V s i) s :=
    hasDerivAt_pi.mp (G.velocity s hs) i
  have hmono {g h : ℝ → ℝ} (dg : ∀ s ∈ Ioo r L, HasDerivAt g (h s) s)
      (hn : ∀ s ∈ Ioo r L, 0 ≤ h s) : MonotoneOn g (Ioo r L) :=
    monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ioo _ _)
      (fun s hs => (dg s hs).continuousAt.continuousWithinAt)
      (fun s hs => (dg s (interior_subset hs)).hasDerivWithinAt) (fun s hs => hn s (interior_subset hs))
  have mt : MonotoneOn f (Ioo r L) := hmono (d 0) (fun s hs => (G.future s hs).le)
  have hun : ¬ BddAbove (f '' Ioo r L) := by
    rintro ⟨B,hB⟩
    obtain ⟨b,hb⟩ := nonempty_Ioo.mpr G.interval
    have hf := MonotoneOn.tendsto_nhdsWithin_Ioo_left (nonempty_Ioo.mpr G.interval) mt ⟨B,hB⟩
    have hv (s : ℝ) (hs : s ∈ Ioo r L) (i : Ix) : |V s i| ≤ C * V s 0 := by
      have h := G.causal s hs
      rw [quad_metric] at h
      simp only [shift, sub_zero, neg_mul, sub_neg_eq_add] at h
      let u := U ((γ s 1)^2 + (γ s 2)^2 + (γ s 3)^2)
      obtain ⟨hl,hu⟩ := S.bounds ((γ s 1)^2 + (γ s 2)^2 + (γ s 3)^2) (by positivity)
      have ht := G.future s hs
      have ht' : V s 0 ≤ C * V s 0 := le_mul_of_one_le_left ht.le (by unfold C; linarith [S.hv])
      have hy : |V s 2| ≤ V s 0 := by
        apply (sq_le_sq₀ (abs_nonneg _) ht.le).mp
        rw [sq_abs]; nlinarith [sq_nonneg (V s 3),sq_nonneg (V s 1 + u * V s 0)]
      have hz : |V s 3| ≤ V s 0 := by
        apply (sq_le_sq₀ (abs_nonneg _) ht.le).mp
        rw [sq_abs]; nlinarith [sq_nonneg (V s 2),sq_nonneg (V s 1 + u * V s 0)]
      have hq : |V s 1 + u * V s 0| ≤ V s 0 := by
        apply (sq_le_sq₀ (abs_nonneg _) ht.le).mp
        rw [sq_abs]; nlinarith [sq_nonneg (V s 2),sq_nonneg (V s 3)]
      fin_cases i
      · exact (abs_of_pos ht).le.trans ht'
      · change |V s 1| ≤ C * V s 0
        unfold C
        rw [abs_le] at hq ⊢
        constructor <;> linarith [mul_le_mul_of_nonneg_right hu ht.le, mul_nonneg hl ht.le]
      · exact hy.trans ht'
      · exact hz.trans ht'
    have lim (i : Ix) : ∃ x, Tendsto (fun s => γ s i) (𝓝[<] L) (𝓝 x) := by
      let A := fun s => C * f s + γ s i
      let D := fun s => C * f s - γ s i
      have ma : MonotoneOn A (Ioo r L) := hmono (fun s hs => ((d 0 s hs).const_mul C).add (d i s hs))
        (fun s hs => by linarith [(abs_le.mp (hv s hs i)).1])
      have md : MonotoneOn D (Ioo r L) := hmono (fun s hs => ((d 0 s hs).const_mul C).sub (d i s hs))
        (fun s hs => sub_nonneg.mpr (abs_le.mp (hv s hs i)).2)
      have ba : BddAbove (A '' Ioo r L) := by
        refine ⟨max (A b) (2*C*B - D b), ?_⟩
        rintro _ ⟨s,hs,rfl⟩
        rcases le_total s b with h | h
        · exact (ma hs hb h).trans (le_max_left _ _)
        · apply le_max_of_le_right
          have hh := md hb hs h
          unfold D at hh
          unfold A D
          linarith [mul_le_mul_of_nonneg_left (show f s ≤ B from hB (mem_image_of_mem f hs)) hC.le]
      have ha := MonotoneOn.tendsto_nhdsWithin_Ioo_left (nonempty_Ioo.mpr G.interval) ma ba
      exact ⟨_, by simpa only [A,add_sub_cancel_left] using ha.sub (hf.const_mul C)⟩
    choose p hp using lim
    exact G.noLimit ⟨p,tendsto_pi_nhds.mpr hp⟩
  apply tendsto_atTop.mpr
  intro c
  obtain ⟨s,hs,hc⟩ : ∃ s ∈ Ioo r L, c < f s := by
    by_contra! h
    exact hun ⟨c,by rintro _ ⟨s,hs,rfl⟩; exact h s hs⟩
  filter_upwards [Ioo_mem_nhdsLT hs.2] with t ht using hc.le.trans (mt hs ⟨hs.1.trans ht.1,ht.2⟩ ht.1.le)


private def pull (U : ℝ → ℝ) (γ V : ℝ → Point) (l : ℝ → ℝ) : Curve where
  q := fun t => γ (l t) 1
  y := fun t => γ (l t) 2
  z := fun t => γ (l t) 3
  P := fun t => V (l t) 1 + U ((γ (l t) 1)^2 + (γ (l t) 2)^2 + (γ (l t) 3)^2) * V (l t) 0
  b := fun t => V (l t) 2
  c := fun t => V (l t) 3
  w := fun t => V (l t) 0
  l := l

set_option maxHeartbeats 1200000 in
private theorem pullDynamics (S : Shape U v a) (G : FutureEnd (fun b => -U b.2) γ V r L)
    (hl : ∀ t > 0, l t ∈ Ioo r L ∧ γ (l t) 0 = t + T ∧ HasDerivAt l (1 / V (l t) 0) t)
    (hL : Tendsto l atTop (𝓝 L)) : ∃ E, Dynamics (pull U γ V l) U E L := by
  let x := pull U γ V l
  have hp (t : ℝ) (ht : 0 < t) : 0 < x.w t := G.future _ (hl t ht).1
  have dγ (t : ℝ) (ht : 0 < t) (m : Ix) :
      HasDerivAt (fun u => γ (l u) m) (V (l t) m * (1 / x.w t)) t :=
    (hasDerivAt_pi.mp (G.velocity _ (hl t ht).1) m).comp t (hl t ht).2.2
  have dq (t : ℝ) (ht : 0 < t) : HasDerivAt x.q (x.n t - x.u U t) t := by
    have hw : V (l t) 0 ≠ 0 := (hp t ht).ne'
    convert dγ t ht 1 using 1
    · rfl
    simp only [x, Curve.n, Curve.u, Curve.s, pull]
    field_simp
    ring
  have dy (t : ℝ) (ht : 0 < t) : HasDerivAt x.y (x.j t) t := by
    simpa only [mul_one_div] using! dγ t ht 2
  have dz (t : ℝ) (ht : 0 < t) : HasDerivAt x.z (x.k t) t := by
    simpa only [mul_one_div] using! dγ t ht 3
  let J := fun t => x.g U t * (x.P t * x.q t + x.b t * x.y t + x.c t * x.z t)
  let D := fun t => x.g U t * (V (l t) 1 * x.q t + x.b t * x.y t + x.c t * x.z t)
  have dV (t : ℝ) (ht : 0 < t) (m : Ix) :
      HasDerivAt (fun u => V (l u) m)
      (![x.P t * J t, x.P t * x.w t * (x.g U t * x.q t) - x.u U t * (x.P t * J t) - D t * x.w t,
        x.P t * x.w t * (x.g U t * x.y t), x.P t * x.w t * (x.g U t * x.z t)] m * (1 / x.w t)) t := by
    have hv := G.geodesic _ (hl t ht).1 m
    rw [accel S] at hv
    exact hv.comp t (hl t ht).2.2
  have dw (t : ℝ) (ht : 0 < t) : HasDerivAt x.w (x.h U t * x.w t) t := by
    have hw := (hp t ht).ne'
    convert dV t ht 0 using 1
    · rfl
    simp only [Matrix.cons_val_zero, J, Curve.h, Curve.n, Curve.j, Curve.k]
    field_simp
  apply deriveDynamics (x := x) S hp _ dq dy dz _ _ _ dw (fun t ht => (hl t ht).2.2) hL
  · have h := G.causal _ (hl 1 one_pos).1
    rw [quad_metric] at h
    simp only [shift, sub_zero, neg_mul, sub_neg_eq_add] at h
    simp only [x,pull]
    linarith
  · intro t ht
    have hw := (hp t ht).ne'
    have hP : x.P t = V (l t) 1 + x.u U t * x.w t := rfl
    have du := du_dt S (dq t ht) (dy t ht) (dz t ht)
    convert (dV t ht 1).add (du.mul (dV t ht 0)) using 1
    · rfl
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, D, Curve.n, Curve.j, Curve.k, ← show x.w t = V (l t) 0 from rfl]
    rw [show V (l t) 1 = x.P t - x.u U t * x.w t by linarith]
    field_simp
    ring
  · intro t ht
    have hw := (hp t ht).ne'
    convert dV t ht 2 using 1
    · rfl
    simp
    field_simp
  · intro t ht
    have hw := (hp t ht).ne'
    convert dV t ht 3 using 1
    · rfl
    simp
    field_simp

end EndFlow
end

open Axial
noncomputable section
namespace EndFlow
variable {γ V : ℝ → Point} {U : ℝ → ℝ} {v a r L T : ℝ} {l : ℝ → ℝ}

/-- Endpoint conclusions stated entirely in the original affine parameter. -/
structure EndpointLaw (B : Profile) (γ V : ℝ → Point) (r L a κ ε : ℝ) : Prop where
  time : Tendsto (fun s => ε * γ s 0) (𝓝[<] L) atTop
  front : Tendsto (fun s => ε * γ s 1) (𝓝[<] L) (𝓝 a)
  y : Tendsto (fun s => γ s 2) (𝓝[<] L) (𝓝 0)
  z : Tendsto (fun s => γ s 3) (𝓝[<] L) (𝓝 0)
  angular : ∀ s ∈ Ioo r L, γ s 2 * V s 3 - γ s 3 * V s 2 = 0
  clock : Tendsto (fun s => (L - s) * (ε * V s 0)) (𝓝[<] L) (𝓝 κ⁻¹)
  scaled : Tendsto (fun s => (L - s)^2 * quad (curvature B (fun _ => 0)) (γ s) (V s))
    (𝓝[<] L) (𝓝 (-2 / (a * κ)))
  divergent : Tendsto (fun s => quad (curvature B (fun _ => 0)) (γ s) (V s)) (𝓝[<] L) atBot

private theorem angular_const (S : Shape U v a) (G : FutureEnd (fun b => -U b.2) γ V r L)
    {s t : ℝ} (hs : s ∈ Ioo r L) (ht : t ∈ Ioo r L) :
    γ s 2 * V s 3 - γ s 3 * V s 2 = γ t 2 * V t 3 - γ t 3 * V t 2 := by
  let J := fun s => γ s 2 * V s 3 - γ s 3 * V s 2
  have dJ (u : ℝ) (hu : u ∈ Ioo r L) : HasDerivAt J 0 u := by
    have dy := hasDerivAt_pi.mp (G.velocity u hu) 2
    have dz := hasDerivAt_pi.mp (G.velocity u hu) 3
    have db := G.geodesic u hu 2
    have dc := G.geodesic u hu 3
    rw [accel S] at db dc
    convert (dy.mul dc).sub (dz.mul db) using 1
    simp
    ring
  exact isOpen_Ioo.is_const_of_deriv_eq_zero isPreconnected_Ioo
    (fun z hz => (dJ z hz).differentiableAt.differentiableWithinAt)
    (fun z hz => (dJ z hz).deriv) hs ht

private theorem ric_time_pull (S : Shape U v a) (t : ℝ) (ht : γ (l t) 0 = t + T) (hw : 0 < V (l t) 0) :
    let x := pull U γ V l
    let C := curvature (fun b => -U b.2) (fun _ => 0)
    quad C ![t,x.q t,x.y t,x.z t] (x.w t • ![1,x.n t - x.u U t,x.j t,x.k t]) =
    quad C (γ (l t)) (V (l t)) := by
  let x := pull U γ V l
  have ep : γ (l t) = ![t+T,x.q t,x.y t,x.z t] := by
    funext i; fin_cases i
    · exact ht
    all_goals rfl
  have ek : V (l t) = x.w t • ![1,x.n t - x.u U t,x.j t,x.k t] := by
    funext i
    fin_cases i <;> simp [x,pull,Curve.n,Curve.j,Curve.k,Curve.s,Curve.u] <;> field_simp; ring
  dsimp only
  rw [ep, ek]
  unfold quad
  rw [stationary_Ric S.smooth]

private theorem endLaw (S : Shape U v a) (G : FutureEnd (fun b => -U b.2) γ V r L) :
    EndpointLaw (fun b => -U b.2) γ V r L a (coef U (a^2)*a) 1 := by
  obtain ⟨T,l,hl,hL,hi⟩ := clockInverse (f := fun s => γ s 0) (w := fun s => V s 0) G.interval
    (fun s hs => hasDerivAt_pi.mp (G.velocity s hs) 0) G.future (G.escape S)
  let x := pull U γ V l
  obtain ⟨E,D⟩ := pullDynamics S G hl hL
  have A := escape S D
  have F := transverse S D A
  have H := affineRate S D A F
  have R := scaled_Ric S F (L := L) (by simpa only [mul_comm,one_div] using H)
  have B := blowup_Ric S F A.w
  have hx : ∀ᶠ t in atTop,
      quad (curvature (fun b => -U b.2) (fun _ => 0)) ![t,x.q t,x.y t,x.z t]
        (x.w t • ![1,x.n t - x.u U t,x.j t,x.k t]) =
      quad (curvature (fun b => -U b.2) (fun _ => 0)) (γ (l t)) (V (l t)) := by
    filter_upwards [eventually_gt_atTop (0:ℝ)] with t ht using
      ric_time_pull S t (hl t ht).2.1 (G.future _ (hl t ht).1)
  have transfer {f : ℝ → ℝ} {b : Filter ℝ} (h : Tendsto (fun t => f (l t)) atTop b) :
      Tendsto f (𝓝[<] L) b := by
    have hT : Tendsto (fun s => γ s 0 - T) (𝓝[<] L) atTop := by
      apply tendsto_atTop.mpr
      intro c
      filter_upwards [(G.escape S).eventually (eventually_ge_atTop (c + T))] with s hs using le_sub_iff_add_le.mpr hs
    exact (h.comp hT).congr' (hi.mono fun s hs => congrArg f hs)
  refine ⟨by simpa only [one_mul] using G.escape S, ?_, transfer F.y, transfer F.z, ?_, ?_, transfer ?_, transfer (B.congr' hx)⟩
  · simp only [one_mul]; exact transfer F.q
  · intro s hs
    rw [angular_const S G hs (hl 1 one_pos).1]
    exact angular_zero S D A 1 one_pos
  · simp only [one_mul]; exact transfer H
  · exact R.congr' (hx.mono fun t h => congrArg ((L - l t)^2 * ·) h)

private theorem diff_central (f : Scalar) (c : ℝ) (hf : ∀ p : Point, f (-p) = c * f p)
    (i : Ix) (p : Point) : coordD i f (-p) = -(c * coordD i f p) := by
  let F := fun r : ℝ => f (p + r • Pi.single i (1:ℝ))
  have he : (fun r : ℝ => f (-p + r • Pi.single i (1:ℝ))) = fun r => c * F (-r) := by
    funext r
    rw [show -p + r • Pi.single i (1:ℝ) = -(p + (-r) • Pi.single i (1:ℝ)) by simp [add_comm], hf]
  rw [coordD,he,deriv_const_mul_field,deriv_comp_neg]
  simp [F,coordD]

private theorem central_conn (p : Point) (k i j : Ix) :
    let B : Profile := fun b => -U b.2
    let X := fun _ : ℝ => (0:ℝ)
    conn (metric B X) (inverse B X) k i j (-p) = -conn (metric B X) (inverse B X) k i j p := by
  let B : Profile := fun b => -U b.2
  let X := fun _ : ℝ => (0:ℝ)
  have hs (z : Point) : shift B X (-z) = shift B X z := by simp [shift,B,X]
  have hg (a b : Ix) (z : Point) : metric B X (-z) a b = 1 * metric B X z a b := by
    unfold metric; rw [hs, one_mul]
  have hi : inverse B X (-p) = inverse B X p := by unfold inverse; rw [hs]
  change conn (metric B X) (inverse B X) k i j (-p) = -conn (metric B X) (inverse B X) k i j p
  rw [conn,conn,← neg_div,← Finset.sum_neg_distrib]
  congr 1
  apply Finset.sum_congr rfl
  intro m _
  rw [hi,diff_central _ 1 (hg j m),diff_central _ 1 (hg i m),diff_central _ 1 (hg i j)]
  ring

private theorem central_ric (p k : Point) :
    let B : Profile := fun b => -U b.2
    quad (curvature B (fun _ => 0)) (-p) (-k) = quad (curvature B (fun _ => 0)) p k := by
  let B : Profile := fun b => -U b.2
  let X := fun _ : ℝ => (0:ℝ)
  have hd (a b c d : Ix) : coordD d (conn (metric B X) (inverse B X) a b c) (-p) =
      coordD d (conn (metric B X) (inverse B X) a b c) p := by
    simpa only [neg_one_mul,neg_neg] using diff_central (conn (metric B X) (inverse B X) a b c) (-1)
      (fun z => by rw [neg_one_mul]; exact central_conn z a b c) d p
  have he : curvature B X (-p) = curvature B X p := by
    funext i j
    unfold curvature ric
    have hh (a b c : Ix) : conn (metric B X) (inverse B X) a b c (-p) =
        -conn (metric B X) (inverse B X) a b c p := central_conn _ _ _ _
    simp only [hd,hh,neg_mul_neg]
  change quad (curvature B X) (-p) (-k) = quad (curvature B X) p k
  simp only [quad,he,Pi.neg_apply,mul_neg,neg_mul,neg_neg]

private theorem opposite (G : AffineEnd (fun b => -U b.2) γ V r L (-1)) :
    FutureEnd (fun b => -U b.2) (-γ) (-V) r L := by
  refine ⟨G.interval, ?_, ?_, ?_, ?_, ?_⟩
  · simpa only [Pi.neg_apply,one_mul,neg_one_mul] using G.oriented
  · intro s hs
    have h := G.causal s hs
    rw [quad_metric] at h ⊢
    simp only [shift,Pi.neg_apply,sub_zero,neg_sq] at h ⊢
    ring_nf at h ⊢
    exact h
  · exact fun s hs => (G.velocity s hs).neg
  · intro s hs m
    convert (G.geodesic s hs m).neg using 1
    have h (i j : Ix) := central_conn (U := U) (γ s) m i j
    dsimp only at h
    simp only [Pi.neg_apply,h,neg_mul,mul_neg,Finset.sum_neg_distrib,neg_neg]
  · rintro ⟨p,hp⟩
    exact G.noLimit ⟨-p, by simpa using hp.neg⟩

private theorem signedLaw {ε : ℝ} (S : Shape U v a) (hε : ε^2 = 1)
    (G : AffineEnd (fun b => -U b.2) γ V r L ε) :
    EndpointLaw (fun b => -U b.2) γ V r L a (coef U (a^2)*a) ε := by
  rcases sq_eq_one_iff.mp hε with e | e
  · subst ε; exact endLaw S G
  subst ε
  have H := endLaw S (opposite G)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simpa only [Pi.neg_apply,one_mul,neg_one_mul] using H.time
  · simpa only [Pi.neg_apply,one_mul,neg_one_mul] using H.front
  · simpa using H.y.neg
  · simpa using H.z.neg
  · simpa only [Pi.neg_apply,neg_mul_neg] using H.angular
  · simpa only [Pi.neg_apply,one_mul,neg_one_mul] using H.clock
  · simpa only [Pi.neg_apply,central_ric] using H.scaled
  · simpa only [Pi.neg_apply,central_ric] using H.divergent

private theorem witness {ε : ℝ} (S : Shape U v a) (hε : ε^2 = 1) :
    let κ := coef U (a^2) * a
    AffineEnd (fun b => -U b.2) (gen 0 a κ ε) (K 0 κ ε) 0 (1 / κ) ε := by
  have hd : deriv (-U) (a^2) < 0 := by
    rw [deriv.neg]
    have h := S.grad _ (sq_pos_of_pos S.ha)
    unfold coef at h; linarith
  have hb : (-U) (a^2) = 0 - 1 := by simp [S.pole]
  have H := simple_horizon (f := -U) S.smooth.neg S.ha hb hd hε
  rw [show Axial.center 0 = fun _ => 0 by funext t; simp [Axial.center],
    show rate a (deriv (-U) (a^2)) = coef U (a^2) * a by rw [rate,deriv.neg,coef]; ring] at H
  refine ⟨H.endpoint, fun s h => H.sign _ h.2, fun s h => (H.null _ h.2).le,
    fun s h => (H.geodesic _ h.2).1, fun s h => (H.geodesic _ h.2).2, ?_⟩
  rintro ⟨p,hp⟩
  exact not_tendsto_nhds_of_tendsto_atTop H.time_escape (ε * p 0)
    ((tendsto_pi_nhds.mp hp 0).const_mul ε)

private theorem end_congr {B C : Profile} {ε : ℝ}
    (hg : metric B (fun _ => 0) = metric C (fun _ => 0))
    (hi : inverse B (fun _ => 0) = inverse C (fun _ => 0))
    (G : AffineEnd B γ V r L ε) : AffineEnd C γ V r L ε := by
  refine ⟨G.interval,G.oriented,?_,G.velocity,?_,G.noLimit⟩
  · rw [← hg]; exact G.causal
  · rw [← hg,← hi]; exact G.geodesic

/-- The original three-dimensional Alcubierre wall, in comoving coordinates.
    The upper affine endpoint is arbitrary (reverse affine parameter to treat a lower end).
    No axial, momentum, profile-limit, or coordinate-time escape assumption is made. -/
theorem all_ends {σ R : ℝ} (hv : 1 < v) (hσ : 0 < σ) (hR : 0 < R) :
    let B : Profile := fun p => alcShape v σ R p.2 - v
    ∃ a κ : ℝ, 0 < a ∧ 0 < κ ∧ alcShape v σ R (a^2) = v - 1 ∧
      κ = deriv (fun b => v - alcShape v σ R (b^2)) a ∧
      ∀ ε : ℝ, ε^2 = 1 →
        AffineEnd B (gen 0 a κ ε) (K 0 κ ε) 0 (1 / κ) ε ∧
        ∀ (γ V : ℝ → Point) (r L : ℝ), AffineEnd B γ V r L ε → EndpointLaw B γ V r L a κ ε := by
  obtain ⟨U,a,S,he⟩ := alcShape_exists hv hσ hR
  let B : Profile := fun p => alcShape v σ R p.2 - v
  let C : Profile := fun b => -U b.2
  have hs : shift B (fun _ => 0) = shift C (fun _ => 0) := by
    funext p
    unfold shift B C
    rw [he _ (by positivity)]; ring
  have hg : metric B (fun _ => 0) = metric C (fun _ => 0) := by unfold metric; rw [hs]
  have hi : inverse B (fun _ => 0) = inverse C (fun _ => 0) := by unfold inverse; rw [hs]
  refine ⟨a,coef U (a^2)*a,S.ha,mul_pos (S.grad _ (sq_pos_of_pos S.ha)) S.ha,?_,?_,?_⟩
  · linarith [he (a^2) (sq_nonneg _),S.pole]
  · rw [← (radial_deriv S.smooth a).deriv]
    congr 1
    exact funext fun b => he _ (sq_nonneg b)
  intro ε hε
  refine ⟨end_congr hg.symm hi.symm (witness S hε),?_⟩
  intro γ V r L G
  have H := signedLaw S hε (end_congr hg hi G)
  refine ⟨H.time,H.front,H.y,H.z,H.angular,H.clock,?_,?_⟩
  · change Tendsto (fun s => (L - s)^2 * quad (curvature B (fun _ => 0)) (γ s) (V s)) _ _
    unfold curvature
    rw [hg,hi]; exact H.scaled
  · change Tendsto (fun s => quad (curvature B (fun _ => 0)) (γ s) (V s)) _ _
    unfold curvature
    rw [hg,hi]; exact H.divergent

#print axioms all_ends

end EndFlow
end
