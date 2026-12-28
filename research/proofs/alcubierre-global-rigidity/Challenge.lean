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
  sorry

end Flow
end Slice
end
