import Mathlib

open scoped ContDiff

namespace Mission

/-- Cumulative monotone longitudinal translation and stationary spatial cutoff. -/
structure Pulse (I f : ℝ → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ I
  mono : Monotone I
  early : ∀ u ≤ (100 : ℝ), I u = 0
  late : ∀ u ≥ (101 : ℝ), I u = 1
  radial : ContDiff ℝ ∞ f
  range : ∀ r ≥ (0 : ℝ), f r ∈ Set.Icc (0 : ℝ) 1
  core : ∀ r ∈ Set.Icc (0 : ℝ) 17, f r = 1
  exterior : ∀ r ≥ (18 : ℝ), f r = 0

/-- Projected causal envelope including arbitrary concatenations of uniform and
cutoff segments. x is longitudinal position, y the norm of the two transverse
coordinates, and J the integrated longitudinal drift. Launch is in the closed
radius-R ball about (−100,0,0); reception is at (20,0,0). -/
structure Mixed (I : ℝ → ℝ) (m R t : ℝ) (x y J : ℝ → ℝ) : Prop where
  time : 0 ≤ t
  cx : ContinuousOn x (Set.Icc 0 t)
  cy : ContinuousOn y (Set.Icc 0 t)
  cJ : ContinuousOn J (Set.Icc 0 t)
  nonneg : ∀ u ∈ Set.Icc (0 : ℝ) t, 0 ≤ y u
  launch : (x 0 + 100)^2 + y 0 ^ 2 ≤ R^2
  start : J 0 = 0
  finish : x t = 20 ∧ y t = 0
  arc : ∀ a b : ℝ, 0 ≤ a → a ≤ b → b ≤ t →
    0 ≤ J b - J a ∧ J b - J a ≤ m * (I b - I a) ∧
    (x b - x a - (J b - J a))^2 + (y b - y a)^2 ≤ (b - a)^2
  plateau : ∀ a b : ℝ, 0 ≤ a → a ≤ b → b ≤ t →
    (∀ u ∈ Set.Icc a b, x u ^ 2 + y u ^ 2 ≤ 17^2) →
    J b - J a = m * (I b - I a)

/-- For the actual cutoff pulse the instantaneous drift, not merely its
upper bound, is prescribed. Radius zero specifies a point launch. -/
def arrivals (I f : ℝ → ℝ) (m R : ℝ) : Set ℝ :=
  {t | ∃ x y J : ℝ → ℝ, Mixed I m R t x y J ∧
    ∀ u ∈ Set.Ioo (0 : ℝ) t,
      HasDerivAt J (m * deriv I u * f (Real.sqrt (x u ^ 2 + y u ^ 2))) u}

/-- Radial Kirchhoff expression in three space dimensions for zero displacement
and initial velocity e*v, at translated separation r and time t. -/
noncomputable def sample (v : ℝ → ℝ) (e r t : ℝ) : ℝ :=
  e * (t / (2 * r * t)) * ∫ s in |r - t|..(r + t), s * v s

noncomputable section

abbrev Ix := Fin 4
abbrev Point := Ix → ℝ
abbrev Scalar := Point → ℝ
abbrev Tensor := Point → Ix → Ix → ℝ
abbrev Material := Point → ℝ → Ix → Ix → ℝ

def coordD (i : Ix) (z : Scalar) (p : Point) : ℝ :=
  deriv (fun r : ℝ => z (p + r • Pi.single i (1 : ℝ))) 0

def mark (x t : ℝ) : Point := ![t, x, 0, 0]

def rad (p : Point) : ℝ := Real.sqrt (p 1 ^ 2 + p 2 ^ 2 + p 3 ^ 2)
def distA (p : Point) : ℝ := Real.sqrt ((p 1 + 100)^2 + p 2 ^ 2 + p 3 ^ 2)
def slab (p : Point) : Prop := p 0 ∈ Set.Ioo (-1 : ℝ) 121

def sgn (s : Bool) : ℝ := if s then 1 else -1
def drift (μ : ℝ) (s : Bool) : ℝ := if s then μ else 0

def beta (I f : ℝ → ℝ) (m : ℝ) (p : Point) : ℝ := m * deriv I (p 0) * f (rad p)
def minkShift (b : ℝ) : Ix → Ix → ℝ :=
  ![![b^2 - 1, -b, 0, 0], ![-b, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1]]
def jordan (I f : ℝ → ℝ) (m : ℝ) : Tensor := fun p => minkShift (beta I f m p)
def jInv (I f : ℝ → ℝ) (m : ℝ) : Tensor := fun p =>
  let b := beta I f m p
  ![![-1, -b, 0, 0], ![-b, 1 - b^2, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1]]

def factor (Ω : ℝ → ℝ) (p : Point) : ℝ := (Ω (p 0) ^ 2)⁻¹
def ein (I f Ω : ℝ → ℝ) (m : ℝ) : Tensor :=
  fun p i j => Ω (p 0) ^ 2 * jordan I f m p i j
def einInv (I f Ω : ℝ → ℝ) (m : ℝ) : Tensor :=
  fun p i j => factor Ω p * jInv I f m p i j

/-- Connection Γ^k_ij and coordinate Ricci, with all four indices summed where indicated. -/
def conn (g gi : Tensor) (k i j : Ix) (p : Point) : ℝ :=
  (∑ l : Ix, gi p k l * (coordD i (fun z => g z j l) p +
    coordD j (fun z => g z i l) p - coordD l (fun z => g z i j) p)) / 2

def ric (g gi : Tensor) : Tensor := fun p i j =>
  ∑ k : Ix, (coordD k (conn g gi k i j) p - coordD j (conn g gi k i k) p +
    ∑ l : Ix, (conn g gi k i j p * conn g gi l k l p -
      conn g gi k i l p * conn g gi l j k p))

def curvature (I f Ω : ℝ → ℝ) (m : ℝ) : Tensor := ric (ein I f Ω m) (einInv I f Ω m)

/-- Divergence in coordinate density form. For j, √(-det j)=1; for G, Ω⁴. -/
def divWave (A : Tensor) (z : Scalar) (p : Point) : ℝ :=
  ∑ i : Ix, coordD i (fun r => ∑ j : Ix, A r i j * coordD j z r) p

def flux (I f Ω : ℝ → ℝ) (m : ℝ) (w : Scalar) : Tensor :=
  fun p i j => Ω (p 0) ^ 4 * w p * einInv I f Ω m p i j

def gate (c : ℝ) : ℝ := Real.smoothTransition (c + 1/2)
def band (t : ℝ) : ℝ := Real.smoothTransition (t + 2) * Real.smoothTransition (122 - t)
def rankOne (z : Scalar) : Tensor := fun p i j => coordD i z p * coordD j z p

def base (a : ℝ) (Ω : ℝ → ℝ) : Tensor := fun p i j =>
  a^2 * factor Ω p * (if i = j then (if i = 0 then 3 else 1) else 0)

/-- The material kinetic block of ONE law, written before choosing either sign.
The two other blocks are h and factor Ω. The material coordinates are Φ=id. -/
def law (I f Ω : ℝ → ℝ) (a μ h ε : ℝ) (q : Scalar) (u : Bool → Scalar) : Material :=
  fun p c i j =>
    let b := base a Ω p i j
    let R := curvature I f Ω 0 p i j
    let V := rankOne (u false) p i j
    b + band (p 0) * (R + gate c * (curvature I f Ω μ p i j - R) - b) -
      h * rankOne q p i j - ε^2 * factor Ω p *
        (V + gate c * (rankOne (u true) p i j - V))

def selector (q : Scalar) (s : Bool) : Scalar := fun p => sgn s * q p
def probe (u : Bool → Scalar) (ε : ℝ) (s σ : Bool) : Scalar :=
  fun p => (sgn σ * ε) * u s p

/-- Trace-reversed kinetic source in the identity material chart: dΦ is the
identity, while χ and ψ are actual coordinate functions with their own gradients. -/
def pull (H : Material) (Ω : ℝ → ℝ) (h : ℝ) (χ ψ : Scalar) : Tensor :=
  fun p i j => H p (χ p) i j + h * rankOne χ p i j + factor Ω p * rankOne ψ p i j

/-- The uniform drift changes only the longitudinal argument of a flat wave. -/
def trans (I : ℝ → ℝ) (m : ℝ) (p : Point) : Point :=
  ![p 0, p 1 - m * I (p 0), p 2, p 3]

def translated (I : ℝ → ℝ) (m : ℝ) (U : Scalar) : Scalar :=
  fun p => U (trans I m p)

/-- Finite propagation for arbitrary smooth scalar pairs with equal Cauchy
data, not tied to any packet, emitter, receiver or desired wave value.
The projected cone contains the chronological past in the cutoff metric. -/
def Comparison (I f : ℝ → ℝ) (m : ℝ) : Prop :=
  ∀ z w : Scalar, ContDiff ℝ ∞ z → ContDiff ℝ ∞ w →
    (∀ r : Point, r 0 = 0 → z r = w r ∧ coordD 0 z r = coordD 0 w r) →
    ∀ p : Point, p 0 ∈ Set.Ioc (0 : ℝ) 120 → z p ≠ w p →
      ∃ q : Point, 0 < q 0 ∧ q 0 < p 0 ∧
        divWave (jInv I f m) z q ≠ divWave (jInv I f m) w q ∧
        ∃ J : ℝ, 0 ≤ J ∧ J ≤ m * (I (p 0) - I (q 0)) ∧
          (p 1 - q 1 - J)^2 + (p 2 - q 2)^2 + (p 3 - q 3)^2 ≤ (p 0 - q 0)^2

/-- Unsigned data. U is a separate Minkowski wave, not the cutoff solution.
The linear equations on the open slab, the flat radial representation at
positive time through 120 away from its center, and the all-point Comparison
principle through 120 are inputs. Neither translation of the wave equation
nor agreement between the two probe profiles on a spacetime region is assumed. -/
structure Inputs (I f v Ω : ℝ → ℝ) (a μ ρ : ℝ) (q U : Scalar) (u : Bool → Scalar) : Prop where
  pulse : Pulse I f
  scale : 0 < a ∧ 123 * a < 1/4
  conformal : ContDiff ℝ ∞ Ω
  positive : ∀ t, 0 < Ω t
  affine : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t
  size : 0 < μ ∧ μ ≤ 1 ∧ 0 < ρ ∧ ρ < μ / 2
  speed : ∀ t, μ * deriv I t < 1
  packet : ContDiff ℝ ∞ v
  nonneg : ∀ r : ℝ, 0 ≤ v r
  center : 0 < v 0
  support : ∀ r : ℝ, ρ ≤ |r| → v r = 0
  qsmooth : ContDiff ℝ ∞ q
  usmooth : ∀ s, ContDiff ℝ ∞ (u s)
  qzero : ∀ p : Point, p 0 = 0 → q p = 0
  seed : ∀ p : Point, p 0 = 0 → (|p 2| < 10 ∨ 190 < rad p) → coordD 0 q p = 0
  active : ∃ p : Point, p 0 = 0 ∧ coordD 0 q p ≠ 0
  data : ∀ s (p : Point), p 0 = 0 → u s p = 0 ∧ coordD 0 (u s) p = v (distA p)
  plateau : ∀ p : Point, 99 < p 0 → p 0 < 122 → rad p < 43 → q p = 1
  freeSeed : ∀ p, slab p → divWave (flux I f Ω 0 (fun _ => 1)) q p = 0
  freeWave : ∀ s p, slab p → divWave (jInv I f (drift μ s)) (u s) p = 0
  uniformSmooth : ContDiff ℝ ∞ U
  uniformData : ∀ p : Point, p 0 = 0 → U p = 0 ∧ coordD 0 U p = v (distA p)
  minkowski : ∀ p, slab p → divWave (fun _ => minkShift 0) U p = 0
  kirchhoff : ∀ p : Point, p 0 ∈ Set.Ioc (0 : ℝ) 120 → 0 < distA p →
    U p = sample v 1 (distA p) (p 0)
  comparison : ∀ s, Comparison I f (drift μ s)

/-- All dynamical statements use the same material block H. The selector force
is zero componentwise, stronger than vanishing after contraction. -/
structure Loaded (I f Ω : ℝ → ℝ) (m h : ℝ) (H : Material) (χ ψ : Scalar) : Prop where
  source : ∀ p, slab p → pull H Ω h χ ψ p = curvature I f Ω m p
  force : ∀ p, slab p → ∀ i j, deriv (fun c => H p c i j) (χ p) = 0
  selectorEq : ∀ p, slab p → divWave (flux I f Ω m (fun _ => h)) χ p = 0
  probeEq : ∀ p, slab p → divWave (flux I f Ω m (factor Ω)) ψ p = 0

/- Analytical consistency control, not a formal existence premise in disguise.
Choose a=1/1000, μ=1/4, ρ=μ/10000 for the reduced inputs only. Use a smooth
positive Ω extending 1-at from [-3,123]. Let I' be twice the indicator of
[100.25,100.75] convolved with a nonnegative unit mollifier of radius 1/8,
I its primitive from the past, f(r)=1-I(83+r). Then μ sup I' ≤ 1/2.
Take v(r)=exp(-1/(1-(r/ρ)^2)) for |r|<ρ, zero elsewhere. Its radial
extension is smooth. For q solve the flat wave for Ωq with zero displacement
and velocity B(y) times a radial cutoff equal to 1 through 180, 0 from 190.
Choose B smooth, zero for |y|≤10, equal to -a on 55≤|y|≤170, and integral
2-110a on [-55,55] (add a bump near 40). On the requested tube the spherical
mean reduces to half the integral from y-t to y+t: the endpoints have
opposite signs and absolute values between 56 and 165. This gives Ωq=1-at
and the freeSeed equation follows from Ω''=0. Keep the seed q uncut on
[-2,122], through the full transition of both probe cutoffs.

Use smooth linear wave evolution for U and both u, with the same radial
velocity. Keep U unchanged, cut both u by one time factor equal to 1 through
[-1,121] and zero off (-2,121.5). Their difference propagates from the
pulse support, radius ≤ 18+(121.5-100)+μ ≤ 40.5 < 41, and vanishes before
100. This particular common cutoff preserves the bound globally, but the
linear wave equations are imposed only for −1<t<121. The theorem derives
the needed slab agreement and exhibits another smooth extension, unchanged
on that slab, which violates global agreement before 100. This is conditional
on any one input instance. It is not a counterexample to uniqueness within
the wave evolution interval or two evolutions of one fixed law beyond it.
Translation is a smooth diffeomorphism with unit Jacobian, the identity
near t=0. The translated regularity, initial data and uniform-shift equation
are conclusions, not further linear-solution hypotheses.

Analytical input Comparison (not proved here) concerns arbitrary smooth pairs
and query times 0<t≤120, not the whole slab. Each cutoff metric has Cauchy
time t by complete Euclidean slices and bounded causal speeds. For arbitrary
smooth z,w set b=z-w, N=∂t+β∂₁, v=N b and z_i=∂ᵢ b. With F=□_j b, the
unit-volume wave identity and its first-order reduction read
  N v − Σᵢ ∂ᵢ z_i = −(∂₁β)v − F,
  N z_i − ∂ᵢ v = −(∂ᵢβ) z_1,       N b = v.
The system is symmetric hyperbolic: its principal symbol has eigenvalues
ξ(N), ξ(N)±|ξ_sp|, positive for timelike covectors oriented as dt.
Equality of smooth initial data gives zero data for the entire system.

If b(p)≠0 choose p' slightly earlier on the same vertical line with
positive time and b(p')≠0. This line is timelike since |β|<1. Suppose F
vanishes at every positive-time point chronologically before p. Then F
vanishes on J⁻(p') at positive times by push-up. Apply Bär, Theorem 5.3
(https://arxiv.org/pdf/1310.0738, §5.2), directly on this backward cone
from 0 to each time t₁ strictly between 0 and t(p'). The estimate applies
to arbitrary smooth sections, without compact spatial support. Its initial
term and its spacetime source integral both vanish. Values of F on t=0
alone have zero integration measure; a nonzero value there in the strict
past of p would in any event persist to positive times by continuity.
No inference from a closed support merely touching t=0 from below is used.
Thus the section vanishes in each slice interior, giving b(p')=0 by
continuity along the vertical line, a contradiction. Hence some q at
strictly positive time before p has actual nonzero source. Integrate the
longitudinal shift along a causal arc from q to p to obtain J; monotonicity
of I and 0≤f≤1 give the two bounds on J. Integrating the residual spatial
velocity of norm at most one gives the projected cone inequality. This
argument specifies neither a receiver nor a packet.

For the actual pair, a forcing point must lie where the two metrics can
differ: they agree on open sets before 100, after 101 and inside radius 17.
Outside the forward reach of the data the translated field vanishes on a
neighborhood by the flat Kirchhoff formula. Both facts are consequences to
be proved, not supplied aperture or support hypotheses. At t=0 use the
displacement data, not division by zero in the radial representation.

Physical positive definiteness needs stricter choices, not these illustrative
numbers: fix the smooth templates first, then take a small, h=a^32, μ=a^431,
ρ=μ/10000 and ε sufficiently small after the profile derivative bounds.
The same support controls persist. This is an auxiliary all-space slab
theorem. Apply the physical program only on the strict interior diamond
−1<t<121, |x|+2|t|<600 within the initial plateaus. Outside it the local
formulas are not a proposed asymptotically flat solution. No global
material chart is required. -/

/-- Conditional 3+1 mission. Derive translation, agreement on the slab and
non-implication of global agreement. Compute the unshifted Ricci tensor
directly. The single inverse-design law encodes both Ricci branches,
the unsigned selector and probe profiles, and the fixed loading magnitudes
before the two signs are chosen. It does not solve for general Cauchy data.
Neither a signed wave equation, a switched seed equation, Einstein's equation
nor a signed reading is supplied as a hypothesis.
External: existence of smooth unsigned linear profiles satisfying the
specified initial data, equations, seed plateau and flat radial formula;
generic finite propagation through time 120; validity of inverse/density
formulas, the coordinate action interpretation, target
positivity, Bianchi for the remaining material equations, Cauchy extension,
physical geodesic clock calibration and comparison of arbitrary altered
developments. The formal result does not certify a complete four-dimensional
history, global stability, or a physical detector. -/
theorem one (I f v Ω : ℝ → ℝ) (a μ ρ h ε : ℝ) (q U : Scalar) (u : Bool → Scalar)
    (L : Inputs I f v Ω a μ ρ q U u) (hh : 0 < h) (hε : 0 < ε) :
    (∀ s, ContDiff ℝ ∞ (translated I (drift μ s) U)) ∧
    (∀ s (p : Point), p 0 = 0 →
      translated I (drift μ s) U p = 0 ∧
      coordD 0 (translated I (drift μ s) U) p = v (distA p)) ∧
    (∀ s p, slab p →
      divWave (jInv I (fun _ => 1) (drift μ s)) (translated I (drift μ s) U) p = 0) ∧
    (∀ p : Point, slab p → p 0 < 100 ∨ 41 < rad p → u true p = u false p) ∧
    (∃ u' : Bool → Scalar, Inputs I f v Ω a μ ρ q U u' ∧
      (∀ s p, slab p → u' s p = u s p) ∧
      ∃ p : Point, p 0 < 100 ∧ u' true p ≠ u' false p) ∧
    (∀ p : Point, slab p → curvature I f Ω 0 p = base a Ω p) ∧
    (∀ s σ : Bool, Loaded I f Ω (drift μ s) h (law I f Ω a μ h ε q u)
      (selector q s) (probe u ε s σ)) ∧
    (∀ s σ : Bool, ∀ p : Point, p 0 = 0 →
      selector q s p = 0 ∧ probe u ε s σ p = 0 ∧
      coordD 0 (selector q s) p = sgn s * coordD 0 q p ∧
      coordD 0 (probe u ε s σ) p = (sgn σ * ε) * v (distA p) ∧
      ((|p 2| < 10 ∨ 190 < rad p) → coordD 0 (selector q s) p = 0) ∧
      (ρ ≤ distA p → coordD 0 (probe u ε s σ) p = 0) ∧
      jordan I f (drift μ s) p = minkShift 0) ∧
    (∃ p : Point, p 0 = 0 ∧ 0 < h * coordD 0 (selector q true) p ^ 2 ∧
      coordD 0 (selector q true) p ≠ coordD 0 (selector q false) p) ∧
    (∀ s : Bool, coordD 0 (probe u ε s false) (mark (-100) 0) < 0 ∧
      0 < coordD 0 (probe u ε s true) (mark (-100) 0)) ∧
    (∀ s : Bool, ∀ t : ℝ, jordan I f (drift μ s) (mark (-100) t) = minkShift 0 ∧
      jordan I f (drift μ s) (mark 20 t) = minkShift 0) ∧
    IsLeast (arrivals I f μ 0) (120 - μ) ∧
    IsLeast (arrivals I f 0 0) 120 ∧
    120 - μ < 120 - μ / 2 ∧ 120 - μ / 2 < 120 - ρ ∧
    (∀ t : ℝ, t ≤ 120 - μ / 2 → t ∉ arrivals I f 0 ρ) ∧
    (∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (R t : ℝ) (x y J : ℝ → ℝ),
      0 ≤ R → Mixed I m R t x y J → 120 - R - m ≤ t) ∧
    (∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (t : ℝ) (x y J : ℝ → ℝ),
      Mixed I m ρ t x y J → t ≤ 120 →
      101 ≤ t ∧ ∀ w ∈ Set.Icc (100 : ℝ) 101, x w ^ 2 + y w ^ 2 < 17^2) ∧
    (∀ s σ : Bool, ∀ t ∈ Set.Ioc (0 : ℝ) 120,
      probe u ε s σ (mark 20 t) = sample v (sgn σ * ε) (120 - drift μ s * I t) t) ∧
    0 < probe u ε true true (mark 20 (120 - μ)) ∧
    probe u ε true false (mark 20 (120 - μ)) < 0 ∧
    (∀ σ : Bool, ∀ t : ℝ, 0 ≤ t → t ≤ 120 - μ / 2 →
      probe u ε false σ (mark 20 t) = 0) := by
  sorry

end
end Mission
