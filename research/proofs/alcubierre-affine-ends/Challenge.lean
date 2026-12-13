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

def off (v a ε t : ℝ) := v*t + ε*a
def factor (κ l : ℝ) := (1 - κ*l)⁻¹
def clock (κ ε l : ℝ) := ε * (-Real.log (1 - κ*l) / κ)
def gen (v a κ ε l : ℝ) : Point := axis (clock κ ε l) (off v a ε (clock κ ε l))
def K (v κ ε l : ℝ) : Point := ![ε * factor κ l, ε * factor κ l * v, 0, 0]

def alcShape (v σ R s : ℝ) := v *
  ((Real.tanh (σ * (Real.sqrt s + R)) - Real.tanh (σ * (Real.sqrt s - R))) /
   (2 * Real.tanh (σ * R)))

end Axial

open Axial Set
namespace EndFlow
variable {v : ℝ}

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
  sorry

end EndFlow
end
