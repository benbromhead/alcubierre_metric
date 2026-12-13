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
  sorry
end Axial
end
