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

/-- Unsigned data. U is the Minkowski reference field. The linear equations
hold on the open slab. The radial representation is required at positive
time through 120 away from its center. -/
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

/-- All dynamical statements use the same material block H. The selector force
is zero componentwise, stronger than vanishing after contraction. -/
structure Loaded (I f Ω : ℝ → ℝ) (m h : ℝ) (H : Material) (χ ψ : Scalar) : Prop where
  source : ∀ p, slab p → pull H Ω h χ ψ p = curvature I f Ω m p
  force : ∀ p, slab p → ∀ i j, deriv (fun c => H p c i j) (χ p) = 0
  selectorEq : ∀ p, slab p → divWave (flux I f Ω m (fun _ => h)) χ p = 0
  probeEq : ∀ p, slab p → divWave (flux I f Ω m (factor Ω)) ψ p = 0

/-- A single positive material law in the auxiliary #162 model. Comparison concerns
all nonnegative drifts. Smooth linear evolution concerns every real drift, compact
smooth spatial velocity and zero displacement, on the specified open slab. The last
conjunct has a single witness, including its drift, two positive load magnitudes and
unsigned fields. The material law is fixed before either Boolean choice. PosDef
concerns its real 4×4 material block everywhere on the target chart; the selector
and probe kinetic coefficients are positive as well. The equalities of Loaded are
required only on the slab. No uniform spectral bound, global physical spacetime,
nonlinear evolution, stability, observer or detector response is asserted. The clock
interval integrates the affine factor, and readings and calibrations are scalar
coordinate values, with no lower bound independent of the chosen small parameters. -/
theorem positive_realized :
    (∀ (J g : ℝ → ℝ) (m : ℝ), Pulse J g → 0 ≤ m → Comparison J g m) ∧
    (∀ (I f : ℝ → ℝ) (m : ℝ) (g : (Fin 3 → ℝ) → ℝ),
      Pulse I f → ContDiff ℝ ∞ g → HasCompactSupport g →
      ∃ z : Scalar, ContDiff ℝ ∞ z ∧
        (∀ p : Point, p 0 = 0 → z p = 0 ∧ coordD 0 z p = g ![p 1,p 2,p 3]) ∧
        ∀ p : Point, slab p → divWave (jInv I f m) z p = 0) ∧
    ∃ (I f v Ω : ℝ → ℝ) (a μ ρ h ε : ℝ) (q U : Scalar) (u : Bool → Scalar),
    let H := law I f Ω a μ h ε q u
    I = (fun t => Real.smoothTransition (t - 100)) ∧
    f = (fun r => 1 - Real.smoothTransition (r - 17)) ∧
    a = 1/1000 ∧ ρ = μ/10000 ∧
    v = (fun r => expNegInvGlue (1 - r^2 / ρ^2)) ∧
    Ω = (fun t => 1 - a*t*Real.smoothTransition (124-t)) ∧
    Inputs I f v Ω a μ ρ q U u ∧
    0 < h ∧ 0 < ε ∧ (∀ p, 0 < factor Ω p) ∧
    (∀ p c, (Matrix.of (H p c)).PosDef) ∧
    (∀ s σ : Bool, Loaded I f Ω (drift μ s) h H (selector q s) (probe u ε s σ)) ∧
    coordD 0 q ![0,0,20,0] = -a ∧
    (∫ t in (120-μ)..120, Ω t) = μ * (1 - 120*a + a*μ/2) ∧
    0 < (∫ t in (120-μ)..120, Ω t) ∧
    (∀ s σ : Bool, ∀ p : Point, p 0 = 0 →
      selector q s p = 0 ∧ probe u ε s σ p = 0 ∧
      coordD 0 (selector q s) p = sgn s * coordD 0 q p ∧
      coordD 0 (probe u ε s σ) p = (sgn σ * ε) * v (distA p) ∧
      ((|p 2| < 10 ∨ 190 < rad p) → coordD 0 (selector q s) p = 0) ∧
      (ρ ≤ distA p → coordD 0 (probe u ε s σ) p = 0) ∧
      jordan I f (drift μ s) p = minkShift 0) ∧
    (∀ s σ : Bool, coordD 0 (probe u ε s σ) (mark (-100) 0) = (sgn σ * ε) * Real.exp (-1)) ∧
    (∀ σ : Bool, ε * Real.exp (-4/3) * ρ^2 / 1920 ≤
      sgn σ * probe u ε true σ (mark 20 (120 - μ))) ∧
    (∀ s : Bool, ∀ t : ℝ, jordan I f (drift μ s) (mark (-100) t) = minkShift 0 ∧
      jordan I f (drift μ s) (mark 20 t) = minkShift 0) ∧
    IsLeast (arrivals I f μ 0) (120 - μ) ∧
    IsLeast (arrivals I f 0 0) 120 ∧
    120 - μ < 120 - μ / 2 ∧ 120 - μ / 2 < 120 - ρ ∧
    (∀ t : ℝ, t ≤ 120 - μ / 2 → t ∉ arrivals I f 0 ρ) ∧
    (∀ s σ : Bool, ∀ t ∈ Set.Ioc (0 : ℝ) 120,
      probe u ε s σ (mark 20 t) = sample v (sgn σ * ε) (120 - drift μ s * I t) t) ∧
    0 < probe u ε true true (mark 20 (120 - μ)) ∧
    probe u ε true false (mark 20 (120 - μ)) < 0 ∧
    (∀ σ : Bool, ∀ t : ℝ, 0 ≤ t → t ≤ 120 - μ / 2 →
      probe u ε false σ (mark 20 t) = 0) := by
  sorry

end
end Mission
