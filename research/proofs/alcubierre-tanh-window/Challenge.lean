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

def coframe (b : Shift) (p v : E) : Idx → ℝ
  | none => v 0
  | some i => v i.succ - b p i * v 0

def ricciAt (b : Shift) (p v w : E) : ℝ :=
  ∑ x : Idx, ∑ y : Idx, coframe b p v x * coframe b p w y * ricci b p x y

def axis (b : Shift) (p : E) (i : Fin 3) (r : ℝ) : E := N b p + r • e i.succ

def nullRicci (b : Shift) (p : E) (i : Fin 3) (r : ℝ) : ℝ :=
  ricciAt b p (axis b p i r) (axis b p i r)

open scoped FourierTransform

-- Units: coordinates p use the inverse steepness ℓ, a = R/ℓ, C = v/cosh² a.
-- The normalized tanh profile is cosh² a / (cosh² a + sinh² r). Subtracting
-- the center speed v gives the following exact comoving shift, not a boost.
def slip (a v r : ℝ) : ℝ := v * Real.sinh r ^ 2 / (Real.cosh a ^ 2 + Real.sinh r ^ 2)

def radial (a v : ℝ) : Shift := fun p =>
  Pi.single 0 (-slip a v (Real.sqrt (p 1 ^ 2 + p 2 ^ 2 + p 3 ^ 2)))

-- The sampling variable s is proper time in units D = ℓ/4000.
def shoulder (a v : ℝ) : ℝ := Real.arsinh (Real.cosh a ^ 2 / v) / 2

def visit (q : ℝ) (x : ℝ → ℝ) (s : ℝ) : E := ![s / 4000, x s, q, 0]

def half : Set ℝ := Icc (-(1/2)) (1/2)

def Grazing (a v : ℝ) (x : ℝ → ℝ) : Prop :=
  x 0 = 0 ∧ ∀ s ∈ half, HasDerivAt x
    (-slip a v (Real.sqrt (x s ^ 2 + shoulder a v ^ 2)) / 4000) s

-- Actual opposed axial pair, equally weighted. The scalar-curvature trace
-- correction drops out on each of these null vectors.
def axial (b : Shift) (p : E) : ℝ := (nullRicci b p 0 1 + nullRicci b p 0 (-1)) / 2

abbrev Kernel := ℝ → ℝ → ℝ

-- Midpoint m and signed lag t = s−s′, both in units D. The two roots
-- together carry a factor 630; their diagonal integrates to one.
def root (s : ℝ) : ℝ := (max (1/4 - s^2) 0)^2

def lag (J : Kernel) (t : ℝ) : ℝ :=
  ∫ m in half, 630 * root (m + t/2) * root (m - t/2) * J m t

def mode (J : Kernel) (ν : ℝ) : ℝ := (𝓕 (fun t => (lag J t : ℂ)) ν).re

-- Negative-frequency tail of the future boundary value (t−i0)⁻⁴ in cycles.
def pole (P : Kernel) (ν : ℝ) : ℝ :=
  (2 * Real.pi)^4 / 6 * ∫ w in Ioi ν, (w - ν)^3 * mode P w

-- log(−(t−i0)² y²) = 2 log(|t| y) + iπ sign(t), y = D/ℓP.
-- The imaginary jump contributes the sine term with a PLUS sign.
def logMode (B : Kernel) (y ν : ℝ) : ℝ :=
  2 * ∫ t in Ioo (0 : ℝ) 1, lag B t *
    (2 * Real.log (t*y) * Real.cos (2*Real.pi*ν*t) + Real.pi * Real.sin (2*Real.pi*ν*t))

-- Normalized local parametrix P/(t−i0)^4 + B log(−(t−i0)² y²).
-- Jet envelopes from the even analytic bounds 220 and 25/32 at radius 8/5.
-- No estimates on the Fourier integrals themselves are assumed.
structure LocalJets (P B : Kernel) : Prop where
  poleJet : ∃ c : ℝ → ℝ, ContinuousOn c half ∧ ∀ m ∈ half, |c m| ≤ 86 ∧
    ∀ t : ℝ, |t| ≤ 1 → |P m t - (16 + c m * t^2)| ≤ 56 * t^4
  logJet : ∀ m ∈ half, ∀ t : ℝ, |t| ≤ 1 → |B m t| ≤ 1 ∧ |B m t - B m 0| ≤ t^2

-- Real even two-slot data on the tested square, extended continuously.
-- The Fourier assumptions are qualitative; the clamped polynomial need not
-- be Schwartz. No positivity of the parametrix is imposed.
structure SampleKernel (J : Kernel) : Prop where
  regular : Continuous (Function.uncurry J)
  symmetric : ∀ m, Function.Even (J m)

structure TestedComparison (P B K : Kernel) (y : ℝ) (spectrum : ℝ → ℝ) : Prop where
  poleKernel : SampleKernel P
  logKernel : SampleKernel B
  difference : SampleKernel K
  jets : LocalJets P B
  poleInt : Integrable (𝓕 (fun t => (lag P t : ℂ)))
  fourth : Integrable (fun ν : ℝ => ν^4 * mode P ν)
  diffInt : Integrable (𝓕 (fun t => (lag K t : ℂ)))
  split : ∀ ν : ℝ, 0 ≤ ν → spectrum ν = mode K ν + pole P ν + logMode B y ν
  positive : ∀ ν : ℝ, 0 ≤ ν → 0 ≤ spectrum ν

-- One massless minimal scalar, subtraction length ℓP, M = 1/(8πℓP²).
-- K is 8π²D⁴ times the smooth, symmetric, paired null difference kernel.
-- The matched higher-curvature terms vanish in this prescription; S is the
-- remaining physical NEC source in the same opposed average. These identities
-- and the local comparison data are inputs, not a construction of a state.
theorem tanh_window_obstruction {a v ℓ ℓP : ℝ} (ha : 3 ≤ a) (hv : 1 ≤ v)
    (hmax : v ≤ Real.cosh a ^ 2) (hl : 0 < ℓ) (hp : 0 < ℓP)
    {x : ℝ → ℝ} (hx : Grazing a v x) {P B K : Kernel} {spectrum S : ℝ → ℝ}
    (hc : TestedComparison P B K (ℓ / (4000 * ℓP)) spectrum)
    (hs : ∀ s ∈ half, 0 ≤ S s)
    (hlaw : ∀ s ∈ half, axial (radial a v) (visit (shoulder a v) x s) / ℓ^2 / (8 * Real.pi * ℓP^2) =
      K s 0 / (8 * Real.pi^2 * (ℓ/4000)^4) + S s) :
    ℓ < 10^9 * ℓP := by
  sorry

end Warp
end
