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

structure Pulse (B : Profile) (X : ℝ → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ B
  center : ContDiff ℝ ∞ X
  nonneg : ∀ t s, 0 ≤ s → 0 ≤ B (t,s)
  anti : ∀ t, AntitoneOn (fun s => B (t,s)) (Set.Ici (0:ℝ))
  finite : ∃ T : ℝ, 0 < T ∧ ∀ t, T ≤ |t| → ∀ s, 0 ≤ s → B (t,s) = 0

def bs (B : Profile) (t s : ℝ) := deriv (fun r => B (t,r)) s
def axis (t x : ℝ) : Point := ![t,x,0,0]
def shift (B : Profile) (X : ℝ → ℝ) (p : Point) :=
  B (p 0, (p 1 - X (p 0))^2 + p 2^2 + p 3^2)
def speed (B : Profile) (X : ℝ → ℝ) (t x : ℝ) := 1 + B (t,(x-X t)^2)
def bx (B : Profile) (X : ℝ → ℝ) (t x : ℝ) := 2*(x-X t)*bs B t ((x-X t)^2)
def tangent (B : Profile) (X : ℝ → ℝ) (t x w : ℝ) : Point := ![w,w*speed B X t x,0,0]
def Ray (B : Profile) (X x : ℝ → ℝ) := ∀ t, HasDerivAt x (speed B X t (x t)) t

def metric (B : Profile) (X : ℝ → ℝ) : Tensor := fun p =>
  let b := shift B X p
  ![![b^2-1,-b,0,0],![-b,1,0,0],![0,0,1,0],![0,0,0,1]]
def quad (g : Tensor) (p v : Point) := ∑ i, ∑ j, g p i j * v i * v j

def Nonuniform (B : Profile) := ∃ t s : ℝ, 0 ≤ s ∧ B (t,s) ≠ B (t,0)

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

def Geodesic (B : Profile) (X : ℝ → ℝ) (γ v : ℝ → Point) : Prop :=
  (∀ l, HasDerivAt γ (v l) l) ∧ ∀ l k, HasDerivAt (fun r => v r k)
    (-(∑ i, ∑ j, conn (metric B X) (inverse B X) k i j (γ l) * v l i * v l j)) l

def normal (B : Profile) (X : ℝ → ℝ) (p : Point) : Point := ![1,shift B X p,0,0]

def einstein (B : Profile) (X : ℝ → ℝ) : Tensor := fun p i j =>
  curvature B X p i j - metric B X p i j *
    (∑ k, ∑ l, inverse B X p k l * curvature B X p k l) / 2

open MeasureTheory

def vel (C : ℝ → Point) (s : ℝ) : Point := fun i => deriv (fun r => C r i) s

def Timelike (g : Tensor) (C : ℝ → Point) (a b : ℝ) := a < b ∧
  (∀ i, AbsolutelyContinuousOnInterval (fun s => C s i) a b) ∧
  ∀ᵐ s ∂volume.restrict (Set.Icc a b), 0 ≤ vel C s 0 ∧ quad g (C s) (vel C s) < 0

def Achronal (g : Tensor) (γ : ℝ → Point) :=
  ∀ (p q : ℝ) (C : ℝ → Point) (a b : ℝ), C a = γ p → C b = γ q → ¬ Timelike g C a b


open MeasureTheory

def path (x T : ℝ → ℝ) (l : ℝ) := axis (T l) (x (T l))
def velocity (B : Profile) (X x w T : ℝ → ℝ) (l : ℝ) := tangent B X (T l) (x (T l)) (w (T l))
def nullRicci (B : Profile) (X x w T : ℝ → ℝ) (l : ℝ) :=
  quad (curvature B X) (path x T l) (velocity B X x w T l)
def drift (B : Profile) (X x : ℝ → ℝ) (t : ℝ) := B (t,(x t - X t)^2)

/-- Complete affine parametrization, normalized at coordinate time zero. -/
structure CompleteLine (B : Profile) (X x w T : ℝ → ℝ) : Prop where
  ray : Ray B X x
  smooth : ContDiff ℝ ∞ x ∧ ContDiff ℝ ∞ w ∧ ContDiff ℝ ∞ T
  positive : ∀ t, 0 < w t
  normalized : w 0 = 1 ∧ T 0 = 0
  covers : Function.Bijective T
  weight : ∀ t, HasDerivAt w (-bx B X t (x t) * w t) t
  clock : ∀ l, HasDerivAt T (w (T l)) l
  affine : Geodesic B X (path x T) (velocity B X x w T)
  null : ∀ l, 0 < velocity B X x w T l 0 ∧ quad (metric B X) (path x T l) (velocity B X x w T l) = 0
  achronal : Achronal (metric B X) (path x T)
  contraction : ∀ l, nullRicci B X x w T l = 4 * (w (T l))^2 * bs B (T l) ((x (T l)-X (T l))^2)
  nonpositive : ∀ l, nullRicci B X x w T l ≤ 0
  integrable : Integrable (nullRicci B X x w T)
  integral : (∫ l, nullRicci B X x w T l) = 4 * ∫ t, w t * bs B t ((x t-X t)^2)
  finiteGain : Integrable (drift B X x)
  gain : ∃ R : ℝ, 0 < R ∧ (∀ t, R ≤ |t| → ∀ s, 0 ≤ s → B (t,s) = 0) ∧
    ∀ a b : ℝ, a ≤ -R → R ≤ b → x b - x a - (b-a) = ∫ t, drift B X x t

def Crosses (B : Profile) (X x : ℝ → ℝ) := ∃ t : ℝ, bs B t ((x t-X t)^2) < 0

def StrictEffect (B : Profile) (X x w T : ℝ → ℝ) :=
  (∫ l, nullRicci B X x w T l) < 0 ∧ 0 < (∫ t, drift B X x t) ∧
  ∃ R : ℝ, 0 < R ∧ (∀ t, R ≤ |t| → ∀ s, 0 ≤ s → B (t,s) = 0) ∧
    ∀ a b : ℝ, a ≤ -R → R ≤ b → b-a < x b-x a

/-- For every prescribed separation, a second complete axial ray stays farther
out during the pulse. The same strictly positive displacement margin works for
all requested separations, all endpoint times beyond the pulse, and independent
common spatial translations u and v of the two temporal ends. The rays have
different endpoints; this is not a claim of general gauge invariance. -/
def RelativeGain (B : Profile) (X x : ℝ → ℝ) :=
  ∃ R δ : ℝ, 0 < R ∧ 0 < δ ∧ (∀ t, R ≤ |t| → ∀ s, 0 ≤ s → B (t,s) = 0) ∧
    ∀ C : ℝ, 0 < C → ∃ y w T : ℝ → ℝ, CompleteLine B X y w T ∧
      (∀ t ∈ Set.Icc (-R) R, y t + C < x t ∧ |x t - X t| + C < |y t - X t|) ∧
      ∀ a b : ℝ, a ≤ -R → R ≤ b → ∀ u v : ℝ,
        (y b + v) - (y a + u) + δ ≤ (x b + v) - (x a + u)

theorem axial_obstruction {B : Profile} {X : ℝ → ℝ} (h : Pulse B X) :
    (∀ t z : ℝ, ∃ x : ℝ → ℝ, x t = z ∧ Ray B X x) ∧
    (∀ x : ℝ → ℝ, Ray B X x → ∃ w T : ℝ → ℝ, CompleteLine B X x w T) ∧
    (∀ x w T : ℝ → ℝ, CompleteLine B X x w T → Crosses B X x →
      StrictEffect B X x w T ∧ RelativeGain B X x) ∧
    (∀ t z : ℝ, quad (metric B X) (axis t z) (normal B X (axis t z)) = -1 ∧
      quad (einstein B X) (axis t z) (normal B X (axis t z)) = 0) ∧
    (Nonuniform B → ∃ x w T : ℝ → ℝ,
      CompleteLine B X x w T ∧ Crosses B X x ∧ StrictEffect B X x w T ∧ RelativeGain B X x) := by
  sorry
end Axial
end
