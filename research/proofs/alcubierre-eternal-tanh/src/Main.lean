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
