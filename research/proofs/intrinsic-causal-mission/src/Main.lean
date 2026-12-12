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
The linear equations on the open slab and the flat radial representation
at positive time through 120 away from its center are inputs. Comparison,
translation of the wave equation and agreement of the two probe profiles
on the specified part of the slab are conclusions. -/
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


open MeasureTheory Filter Topology Set
open scoped ContDiff
noncomputable section
namespace CapsuleEnergy

def ramp (x : ℝ) := (max x 0)^2

theorem ramp_deriv (x : ℝ) : HasDerivAt ramp (2 * max x 0) x := by
  rcases lt_trichotomy x 0 with hx | rfl | hx
  · rw [max_eq_right hx.le, mul_zero]
    refine (hasDerivAt_const x (0 : ℝ)).congr_of_eventuallyEq ?_
    filter_upwards [gt_mem_nhds hx] with y hy
    simp [ramp, max_eq_right hy.le]
  · rw [max_self, mul_zero, hasDerivAt_iff_tendsto_slope_zero]
    have he : (fun t : ℝ => t⁻¹ • (ramp (0 + t) - ramp 0)) = (fun t : ℝ => max t 0) := by
      funext t
      rcases le_or_gt t 0 with ht | ht
      · simp [ramp, max_eq_right ht]
      · simp [ramp, max_eq_left ht.le, sq, ← mul_assoc, inv_mul_cancel₀ ht.ne']
    rw [he]
    have hc : Continuous (fun t : ℝ => max t 0) := by fun_prop
    simpa only [max_self] using (hc.tendsto 0).mono_left
      (nhdsWithin_le_nhds (a := (0 : ℝ)) (s := ({0} : Set ℝ)ᶜ))
  · rw [max_eq_left hx.le]
    have hd : HasDerivAt (fun y : ℝ => y^2) (2*x) x := by simpa using hasDerivAt_pow 2 x
    refine hd.congr_of_eventuallyEq ?_
    filter_upwards [lt_mem_nhds hx] with y hy using by simp [ramp, max_eq_left hy.le]

theorem ramp_C1 : ContDiff ℝ 1 ramp := by
  refine contDiff_one_iff_deriv.mpr ⟨fun x => (ramp_deriv x).differentiableAt, ?_⟩
  rw [show deriv ramp = fun x => 2 * max x 0 from funext fun x => (ramp_deriv x).deriv]
  fun_prop

def energy (u w x y z : ℝ) := (u^2 + w^2 + x^2 + y^2 + z^2) / 2

def gap (R L H Y Z : ℝ) := R^2 - ramp L - ramp H - Y^2 - Z^2

/-- The energy flux contracted with the differential of the capsule gap.
L = left endpoint minus x, H = x minus right endpoint. No division by energy. -/
theorem gap_flux (R L H Y Z a b u w x y z : ℝ)
    (hR : 0 ≤ R) (hb : 0 ≤ b) (ha : b ≤ a) (hg : 0 < gap R L H Y Z) :
    2*R*(-energy u w x y z) - 2*max L 0*((a-b)*energy u w x y z + w*x) -
      2*max H 0*(b*energy u w x y z - w*x) - 2*Y*(-w*y) - 2*Z*(-w*z) ≤ 0 := by
  let l := max L 0
  let r := max H 0
  have hl : 0 ≤ l := le_max_right _ _
  have hr : 0 ≤ r := le_max_right _ _
  have hd : (l-r)^2 + Y^2 + Z^2 < R^2 := by
    change 0 < R^2 - l^2 - r^2 - Y^2 - Z^2 at hg
    linarith [mul_nonneg hl hr]
  have hp : 0 < R := lt_of_le_of_ne hR (by
    intro he
    rw [← he] at hd
    nlinarith [sq_nonneg (l-r), sq_nonneg Y, sq_nonneg Z])
  have he : 0 ≤ energy u w x y z := by unfold energy; positivity
  have hmain : 0 ≤ R * energy u w x y z + w*((l-r)*x-Y*y-Z*z) := by
    apply nonneg_of_mul_nonneg_left _ hp
    unfold energy
    linarith only [mul_nonneg (sq_nonneg w) (sub_nonneg.mpr hd.le),
      sq_nonneg (R*u), sq_nonneg ((l-r)*w+R*x), sq_nonneg (Y*w-R*y), sq_nonneg (Z*w-R*z)]
  dsimp [l,r] at hmain hl hr
  linarith only [hmain, mul_nonneg hl (mul_nonneg (sub_nonneg.mpr ha) he),
    mul_nonneg hr (mul_nonneg hb he)]

/-- Actual chain rule along the spacetime direction (E, βE−πgx, −πgy, −πgz).
Here a=mI', b=β, R=T−t. Works at both joins and at zero gap as well. -/
theorem cutoff_derivative (R L H Y Z : ℝ → ℝ) (s a b u w x y z : ℝ)
    (hr : 0 ≤ R s) (hb : 0 ≤ b) (ha : b ≤ a)
    (dR : HasDerivAt R (-energy u w x y z) s)
    (dL : HasDerivAt L ((a-b)*energy u w x y z + w*x) s)
    (dH : HasDerivAt H (b*energy u w x y z - w*x) s)
    (dY : HasDerivAt Y (-w*y) s) (dZ : HasDerivAt Z (-w*z) s) :
    deriv (fun t => ramp (gap (R t) (L t) (H t) (Y t) (Z t))) s ≤ 0 := by
  have d := ((((dR.pow 2).sub ((ramp_deriv _).comp s dL)).sub
    ((ramp_deriv _).comp s dH)).sub (dY.pow 2)).sub (dZ.pow 2)
  have h := ((ramp_deriv _).comp s d).deriv
  dsimp only [Function.comp_def, Pi.sub_apply, Pi.pow_apply] at h
  norm_num only [Nat.cast_ofNat, Nat.reduceSub, pow_one] at h
  unfold gap
  rw [h]
  rcases le_or_gt (gap (R s) (L s) (H s) (Y s) (Z s)) 0 with hg | hg
  · unfold gap at hg
    rw [max_eq_right hg, mul_zero, zero_mul]
  · exact mul_nonpos_of_nonneg_of_nonpos (mul_nonneg (by norm_num) (le_max_right _ _))
      (gap_flux _ _ _ _ _ a b u w x y z hr hb ha hg)

/-- Expansion of div(E,βE−πgx,−πgy,−πgz), substituting the wave and gradient
equations. D below is spatial div g, and p,q,r are the components of ∇π. -/
def bulk (u w x y z bx by' bz S : ℝ) : ℝ :=
  bx*(energy u w x y z - w^2 - x^2) - by'*x*y - bz*x*z + u*w - w*S

theorem balance (u w x y z bx by' bz S D p q r : ℝ) :
    u*w + w*(D-bx*w-S) + x*(p-bx*x) + y*(q-by'*x) + z*(r-bz*x) +
      bx*energy u w x y z - w*D - p*x - q*y - r*z = bulk u w x y z bx by' bz S := by
  unfold bulk
  ring

theorem weighted_bound (u w x y z bx by' bz S B W dW : ℝ)
    (hx : |bx| ≤ B) (hy : |by'| ≤ B) (hz : |bz| ≤ B)
    (hW : 0 ≤ W) (hd : dW ≤ 0) (hs : W*S = 0) :
    dW + W*(bulk u w x y z bx by' bz S - (2+3*B)*energy u w x y z) ≤
      -W*energy u w x y z := by
  let e := energy u w x y z
  have hE : 0 ≤ e := by unfold e energy; positivity
  have est (c v : ℝ) (hc : |c| ≤ B) (hv : |v| ≤ e) : |c*v| ≤ B*e := by
    rw [abs_mul]
    exact mul_le_mul hc hv (abs_nonneg _) ((abs_nonneg _).trans hc)
  have h1 := est bx (e-w^2-x^2) hx (by
    unfold e energy; rw [abs_le]; constructor <;> nlinarith)
  have h2 := est by' (x*y) hy (by
    unfold e energy; rw [abs_le]; constructor <;> nlinarith [sq_nonneg (x+y), sq_nonneg (x-y)])
  have h3 := est bz (x*z) hz (by
    unfold e energy; rw [abs_le]; constructor <;> nlinarith [sq_nonneg (x+z), sq_nonneg (x-z)])
  have hw : u*w ≤ e := by unfold e energy; nlinarith [sq_nonneg (u-w)]
  have hb : bulk u w x y z bx by' bz S + w*S ≤ (1+3*B)*e := by
    unfold bulk
    dsimp only [e] at *
    linarith only [(abs_le.mp h1).2, (abs_le.mp h2).1, (abs_le.mp h3).1, hw]
  dsimp only [e] at hb
  linarith only [hd, mul_le_mul_of_nonneg_left hb hW, congrArg (fun r => w*r) hs]

abbrev P := Fin 4 → ℝ

def divergence (J : P → P) (x : P) := ∑ i, (fderiv ℝ J x (Pi.single i 1)) i

/-- Spacetime integration of the exponentially damped current, no Gronwall
black box. All faces have zero flux. Each interior point has zero divergence. -/
theorem box_barrier (a b : P) (hab : a ≤ b) (J : P → P) (hJ : ContDiff ℝ 1 J)
    (hb : ∀ i (x : P), x i = a i ∨ x i = b i → J x i = 0)
    (hs : ∀ x ∈ Icc a b, divergence J x ≤ 0) (p : P) (hp : Icc a b ∈ 𝓝 p) :
    divergence J p = 0 := by
  have hc : Continuous (divergence J) := by
    unfold divergence
    apply continuous_finsetSum
    intro i _
    exact (continuous_apply i).comp ((hJ.continuous_fderiv one_ne_zero).clm_apply continuous_const)
  have hz : ∫ x in Icc a b, divergence J x = 0 := by
    unfold divergence
    rw [integral_divergence_of_hasFDerivAt_off_countable a b hab J (fderiv ℝ J)
      ∅ countable_empty hJ.continuous.continuousOn
      (fun x _ => (hJ.differentiable one_ne_zero x).hasFDerivAt) hc.integrableOn_Icc]
    refine Finset.sum_eq_zero fun i _ => ?_
    have h1 (x : Fin 3 → ℝ) : J (i.insertNth (a i) x) i = 0 := hb i _ (Or.inl (by simp))
    have h2 (x : Fin 3 → ℝ) : J (i.insertNth (b i) x) i = 0 := hb i _ (Or.inr (by simp))
    simp [h1,h2]
  by_contra hne
  have hn : 0 ≤ᵐ[volume.restrict (Icc a b)] fun x => -divergence J x :=
    ae_restrict_of_forall_mem measurableSet_Icc (fun x hx => neg_nonneg.mpr (hs x hx))
  have hpos : 0 < ∫ x in Icc a b, -divergence J x := by
    rw [setIntegral_pos_iff_support_of_nonneg_ae hn hc.neg.integrableOn_Icc]
    exact Measure.measure_pos_of_mem_nhds _
      (inter_mem (hc.neg.continuousAt.eventually_ne (neg_ne_zero.mpr hne)) hp)
  rw [integral_neg, hz, neg_zero] at hpos
  exact lt_irrefl _ hpos

end CapsuleEnergy
end

open CapsuleEnergy Filter Topology Set

def normal (b u : Scalar) : Scalar := fun x => coordD 0 u x + b x * coordD 1 u x

def en (b u : Scalar) : Scalar := fun x =>
  energy (u x) (normal b u x) (coordD 1 u x) (coordD 2 u x) (coordD 3 u x)

def current (b u : Scalar) : Point → Point := fun x =>
  ![en b u x, b x * en b u x - normal b u x * coordD 1 u x,
    -normal b u x * coordD 2 u x, -normal b u x * coordD 3 u x]

def weight (I : ℝ → ℝ) (m : ℝ) (p : Point) : Scalar := fun x =>
  ramp (gap (p 0 - x 0) (p 1 - m * (I (p 0) - I (x 0)) - x 1)
    (x 1 - p 1) (x 2 - p 2) (x 3 - p 3))

def damped (B : ℝ) (W : Scalar) (Q : Point → Point) : Point → Point := fun x =>
  (Real.exp (-(2+3*B)*x 0) * W x) • Q x

theorem box_local (a b : P) (hab : a ≤ b) (J : P → P) (hJ : ContDiff ℝ 1 J)
    (hb : ∀ i (x : P), x ∈ Icc a b → x i = a i ∨ x i = b i → J x i = 0)
    (hs : ∀ x ∈ Icc a b, divergence J x ≤ 0) (p : P) (hp : Icc a b ∈ 𝓝 p) :
    divergence J p = 0 := by
  have hc : Continuous (divergence J) := by
    unfold divergence
    apply continuous_finsetSum
    intro i _
    exact (continuous_apply i).comp ((hJ.continuous_fderiv one_ne_zero).clm_apply continuous_const)
  have hz : ∫ x in Icc a b, divergence J x = 0 := by
    unfold divergence
    rw [integral_divergence_of_hasFDerivAt_off_countable a b hab J (fderiv ℝ J)
      ∅ countable_empty hJ.continuous.continuousOn
      (fun x _ => (hJ.differentiable one_ne_zero x).hasFDerivAt) hc.integrableOn_Icc]
    refine Finset.sum_eq_zero fun i _ => ?_
    have face (z : ℝ) (hz : z = a i ∨ z = b i) :
        ∫ x in Icc (a ∘ i.succAbove) (b ∘ i.succAbove), J (i.insertNth z x) i = 0 := by
      apply setIntegral_eq_zero_of_forall_eq_zero
      intro x hx
      have hz' : a i ≤ z ∧ z ≤ b i := by rcases hz with rfl | rfl <;> simp [hab i]
      exact hb i _ ⟨Fin.le_insertNth_iff.mpr ⟨hz'.1, hx.1⟩,
        Fin.insertNth_le_iff.mpr ⟨hz'.2, hx.2⟩⟩ (by simpa using hz)
    rw [face _ (Or.inr rfl), face _ (Or.inl rfl), sub_zero]
  by_contra hne
  have hn : 0 ≤ᵐ[volume.restrict (Icc a b)] fun x => -divergence J x :=
    ae_restrict_of_forall_mem measurableSet_Icc (fun x hx => neg_nonneg.mpr (hs x hx))
  have hpos : 0 < ∫ x in Icc a b, -divergence J x := by
    rw [setIntegral_pos_iff_support_of_nonneg_ae hn hc.neg.integrableOn_Icc]
    exact Measure.measure_pos_of_mem_nhds _
      (inter_mem (hc.neg.continuousAt.eventually_ne (neg_ne_zero.mpr hne)) hp)
  rw [integral_neg, hz, neg_zero] at hpos
  exact lt_irrefl _ hpos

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

private theorem cf_ns {b u : Scalar} (hb : ContDiff ℝ ∞ b) (hu : ContDiff ℝ ∞ u) :
    ContDiff ℝ ∞ (normal b u) :=
  (cf_smooth hu 0).add (hb.mul (cf_smooth hu 1))

private theorem cf_es {b u : Scalar} (hb : ContDiff ℝ ∞ b) (hu : ContDiff ℝ ∞ u) :
    ContDiff ℝ ∞ (en b u) := by
  have hn := cf_ns hb hu
  have h1 := cf_smooth hu 1
  have h2 := cf_smooth hu 2
  have h3 := cf_smooth hu 3
  exact (((((hu.pow 2).add (hn.pow 2)).add (h1.pow 2)).add (h2.pow 2)).add (h3.pow 2)).div_const 2

theorem current_C1 {b u : Scalar} (hb : ContDiff ℝ ∞ b) (hu : ContDiff ℝ ∞ u) :
    ContDiff ℝ 1 (current b u) := by
  have hn := cf_ns hb hu
  have he := cf_es hb hu
  have h1 := cf_smooth hu 1
  have h2 := cf_smooth hu 2
  have h3 := cf_smooth hu 3
  apply ContDiff.of_le (n := ∞) _ (by simp)
  apply contDiff_pi.mpr
  intro i
  fin_cases i
  · exact he
  · exact (hb.mul he).sub (hn.mul h1)
  · exact hn.neg.mul h2
  · exact hn.neg.mul h3

private theorem cf_sub {u v : Scalar} (hu : ContDiff ℝ ∞ u) (hv : ContDiff ℝ ∞ v) (i : Ix) :
    coordD i (u - v) = coordD i u - coordD i v := by
  funext x
  exact ((cf_dir hu i x).sub (cf_dir hv i x)).deriv

private theorem cf_comm {b u : Scalar} (hb : ContDiff ℝ ∞ b) (hu : ContDiff ℝ ∞ u)
    (i : Ix) (x : Point) : normal b (coordD i u) x =
    coordD i (normal b u) x - coordD i b x * coordD 1 u x := by
  have h := ((cf_dir (cf_smooth hu 0) i x).fun_add
    ((cf_dir hb i x).fun_mul (cf_dir (cf_smooth hu 1) i x))).deriv
  simp only [zero_smul, add_zero] at h
  change coordD i (normal b u) x = _ at h
  rw [h]
  unfold normal
  rw [cf_symm hu 0 i, cf_symm hu 1 i]
  ring

private theorem cf_normal_sub {b z w : Scalar}
    (hz : ContDiff ℝ ∞ z) (hw : ContDiff ℝ ∞ w) :
    normal b (z - w) = normal b z - normal b w := by
  funext p
  simp only [normal, cf_sub hz hw, Pi.sub_apply]
  ring

private def cf_flux (A : Tensor) (u : Scalar) (i : Ix) : Scalar :=
  fun y => ∑ j : Ix, A y i j * coordD j u y

private theorem cf_rows (I f : ℝ → ℝ) (m : ℝ) (u : Scalar) :
    cf_flux (jInv I f m) u =
      ![fun y => -normal (beta I f m) u y,
        fun y => coordD 1 u y - beta I f m y * normal (beta I f m) u y,
        coordD 2 u, coordD 3 u] := by
  funext i y
  fin_cases i <;> norm_num [cf_flux, jInv, Fin.sum_univ_four, normal] <;> ring

private theorem cf_wave {I f : ℝ → ℝ} {m : ℝ} {u : Scalar}
    (hb : ContDiff ℝ ∞ (beta I f m)) (hu : ContDiff ℝ ∞ u) (x : Point) :
    let b := beta I f m
    divWave (jInv I f m) u x =
      -normal b (normal b u) x - coordD 1 b x * normal b u x +
      coordD 1 (coordD 1 u) x + coordD 2 (coordD 2 u) x + coordD 3 (coordD 3 u) x := by
  let b := beta I f m
  have hn := cf_ns hb hu
  have h0 : coordD 0 (fun y => -normal b u y) x = -coordD 0 (normal b u) x :=
    (cf_dir hn 0 x).fun_neg.deriv
  have h1 := ((cf_dir (cf_smooth hu 1) 1 x).fun_sub
    ((cf_dir hb 1 x).fun_mul (cf_dir hn 1 x))).deriv
  simp only [zero_smul, add_zero] at h1
  change coordD 1 (fun y => coordD 1 u y - b y * normal b u y) x = _ at h1
  change (∑ i : Ix, coordD i (cf_flux (jInv I f m) u i) x) = _
  rw [cf_rows, Fin.sum_univ_four]
  change coordD 0 (fun y => -normal b u y) x +
    coordD 1 (fun y => coordD 1 u y - b y * normal b u y) x +
    coordD 2 (coordD 2 u) x + coordD 3 (coordD 3 u) x = _
  rw [h0, h1]
  dsimp only [normal, b]
  ring

private theorem cf_wave_sub {I f : ℝ → ℝ} {m : ℝ} {z w : Scalar}
    (hb : ContDiff ℝ ∞ (beta I f m)) (hz : ContDiff ℝ ∞ z) (hw : ContDiff ℝ ∞ w)
    (x : Point) : divWave (jInv I f m) z x - divWave (jInv I f m) w x =
      divWave (jInv I f m) (z - w) x := by
  have hu : ContDiff ℝ ∞ (z - w) := hz.sub hw
  rw [cf_wave hb hz, cf_wave hb hw, cf_wave hb hu]
  simp only [cf_normal_sub hz hw, cf_normal_sub (cf_ns hb hz) (cf_ns hb hw),
    cf_sub hz hw, cf_sub (cf_smooth hz _) (cf_smooth hw _), Pi.sub_apply]
  ring

private theorem cf_d_en {b u : Scalar} (hb : ContDiff ℝ ∞ b) (hu : ContDiff ℝ ∞ u)
    (i : Ix) (x : Point) : coordD i (en b u) x =
      u x * coordD i u x + normal b u x * coordD i (normal b u) x +
      coordD 1 u x * coordD i (coordD 1 u) x +
      coordD 2 u x * coordD i (coordD 2 u) x +
      coordD 3 u x * coordD i (coordD 3 u) x := by
  have h := ((((((cf_dir hu i x).fun_pow 2).fun_add
    ((cf_dir (cf_ns hb hu) i x).fun_pow 2)).fun_add
    ((cf_dir (cf_smooth hu 1) i x).fun_pow 2)).fun_add
    ((cf_dir (cf_smooth hu 2) i x).fun_pow 2)).fun_add
    ((cf_dir (cf_smooth hu 3) i x).fun_pow 2)).div_const 2
  refine h.deriv.trans ?_
  simp only [zero_smul, add_zero, Nat.cast_ofNat, Nat.reduceSub, pow_one]
  ring

private theorem cf_n_en {b u : Scalar} (hb : ContDiff ℝ ∞ b) (hu : ContDiff ℝ ∞ u)
    (x : Point) : normal b (en b u) x =
      u x * normal b u x + normal b u x * normal b (normal b u) x +
      coordD 1 u x * normal b (coordD 1 u) x +
      coordD 2 u x * normal b (coordD 2 u) x +
      coordD 3 u x * normal b (coordD 3 u) x := by
  change coordD 0 (en b u) x + b x * coordD 1 (en b u) x = _
  rw [cf_d_en hb hu, cf_d_en hb hu]
  unfold normal
  ring

private theorem cf_trace {Q : Point → Point} (h : ContDiff ℝ 1 Q) (x : Point) :
    divergence Q x = ∑ i : Ix, coordD i (fun r => Q r i) x := by
  apply Finset.sum_congr rfl
  intro i _
  have hd := (h.differentiable one_ne_zero _).hasFDerivAt.comp_hasDerivAt (0:ℝ) (cf_line x i)
  have he := (hasFDerivAt_apply (𝕜 := ℝ) i _).comp_hasDerivAt (0:ℝ) hd
  simpa [coordD, Function.comp_def, cf_e] using he.deriv.symm

private theorem cf_div {b u : Scalar} (hb : ContDiff ℝ ∞ b) (hu : ContDiff ℝ ∞ u)
    (x : Point) : divergence (current b u) x =
      normal b (en b u) x + coordD 1 b x * en b u x -
      normal b u x * (coordD 1 (coordD 1 u) x + coordD 2 (coordD 2 u) x + coordD 3 (coordD 3 u) x) -
      coordD 1 (normal b u) x * coordD 1 u x - coordD 2 (normal b u) x * coordD 2 u x -
      coordD 3 (normal b u) x * coordD 3 u x := by
  have hn := cf_ns hb hu
  have h1 := (((cf_dir hb 1 x).fun_mul (cf_dir (cf_es hb hu) 1 x)).fun_sub
    ((cf_dir hn 1 x).fun_mul (cf_dir (cf_smooth hu 1) 1 x))).deriv
  have h2 := ((cf_dir hn 2 x).fun_neg.fun_mul (cf_dir (cf_smooth hu 2) 2 x)).deriv
  have h3 := ((cf_dir hn 3 x).fun_neg.fun_mul (cf_dir (cf_smooth hu 3) 3 x)).deriv
  simp only [zero_smul, add_zero] at h1 h2 h3
  change coordD 1 (fun y => current b u y 1) x = _ at h1
  change coordD 2 (fun y => current b u y 2) x = _ at h2
  change coordD 3 (fun y => current b u y 3) x = _ at h3
  rw [cf_trace (current_C1 hb hu), Fin.sum_univ_four, h1, h2, h3]
  rw [show (fun r => current b u r 0) = en b u from rfl]
  unfold normal
  ring

theorem current_law {I f : ℝ → ℝ} {m : ℝ} {z w : Scalar}
    (hb : ContDiff ℝ ∞ (beta I f m)) (hz : ContDiff ℝ ∞ z) (hw : ContDiff ℝ ∞ w)
    (x : Point) :
    let b := beta I f m
    let u := z - w
    divergence (current b u) x = bulk (u x) (normal b u x)
      (coordD 1 u x) (coordD 2 u x) (coordD 3 u x)
      (coordD 1 b x) (coordD 2 b x) (coordD 3 b x)
      (divWave (jInv I f m) z x - divWave (jInv I f m) w x) := by
  dsimp only
  have hu : ContDiff ℝ ∞ (z - w) := hz.sub hw
  rw [cf_div hb hu, cf_n_en hb hu, cf_comm hb hu 1, cf_comm hb hu 2, cf_comm hb hu 3,
    cf_wave_sub hb hz hw, cf_wave hb hu]
  unfold bulk en
  ring

theorem damped_C1 {W : Scalar} {Q : Point → Point} (B : ℝ)
    (hW : ContDiff ℝ 1 W) (hQ : ContDiff ℝ 1 Q) : ContDiff ℝ 1 (damped B W Q) := by
  have he : ContDiff ℝ 1 (fun x : Fin 4 → ℝ => Real.exp (-(2+3*B)*x 0)) := by fun_prop
  exact (he.mul hW).smul hQ

private theorem cb_div_prod {W : Scalar} {Q : Point → Point} (x : Point)
    (hw : DifferentiableAt ℝ W x) (hq : DifferentiableAt ℝ Q x) :
    divergence (W • Q) x = W x * divergence Q x + fderiv ℝ W x (Q x) := by
  have decomp : (∑ i : Fin 4, Q x i • (Pi.single i 1 : Point)) = Q x := by
    funext j
    simp [Finset.sum_apply, Pi.single_apply]
  have pair := congrArg (fderiv ℝ W x) decomp
  rw [map_sum] at pair
  simp only [map_smul,smul_eq_mul] at pair
  unfold divergence
  rw [(hw.hasFDerivAt.smul hq.hasFDerivAt).fderiv]
  simp only [add_apply, smul_apply,
    ContinuousLinearMap.smulRight_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
    Finset.sum_add_distrib, ← Finset.mul_sum]
  rw [← pair]
  exact congrArg (_ + ·) (Finset.sum_congr rfl (fun _ _ => mul_comm _ _))

theorem damped_div {W : Scalar} {Q : Point → Point} (B : ℝ)
    (hW : ContDiff ℝ 1 W) (hQ : ContDiff ℝ 1 Q) (x : Point) :
    divergence (damped B W Q) x = Real.exp (-(2+3*B)*x 0) *
      (fderiv ℝ W x (Q x) + W x * (divergence Q x - (2+3*B)*Q x 0)) := by
  let π₀ : Point →L[ℝ] ℝ := ContinuousLinearMap.proj 0
  have hd := ((π₀.hasFDerivAt (x := x)).const_mul (-(2+3*B))).exp.mul
    (hW.differentiable one_ne_zero x).hasFDerivAt
  change divergence (((fun z => Real.exp (-(2+3*B)*π₀ z)) * W) • Q) x = _
  rw [cb_div_prod x hd.differentiableAt (hQ.differentiable one_ne_zero x), hd.fderiv]
  simp only [add_apply, smul_apply,
    Pi.mul_apply, smul_eq_mul, π₀, ContinuousLinearMap.proj_apply]
  ring

theorem beta_smooth {I f : ℝ → ℝ} (h : Pulse I f) (m : ℝ) :
    ContDiff ℝ ∞ (beta I f m) := by
  have hrad : ContDiff ℝ ∞ (fun x : Point => f (rad x)) := by
    apply contDiff_iff_contDiffAt.mpr
    intro x
    by_cases hr : rad x < 17
    · have hc : Continuous rad := by unfold rad; fun_prop
      apply (contDiffAt_const (c := (1:ℝ))).congr_of_eventuallyEq
      filter_upwards [(hc.tendsto x).eventually (gt_mem_nhds hr)] with y hy
      exact h.core _ ⟨Real.sqrt_nonneg _, hy.le⟩
    · have hsq : ContDiff ℝ ∞ (fun y : Fin 4 → ℝ => y 1 ^ 2 + y 2 ^ 2 + y 3 ^ 2) := by
        fun_prop
      have hn : x 1 ^ 2 + x 2 ^ 2 + x 3 ^ 2 ≠ 0 := by
        intro he
        exact hr (by norm_num [rad,he])
      exact h.radial.contDiffAt.comp x (hsq.contDiffAt.sqrt hn)
  have ht : ContDiff ℝ ∞ (fun p : Point => p 0) :=
    contDiff_apply (𝕜 := ℝ) (fun _ : Fin 4 => ℝ) 0
  exact (contDiff_const.mul ((contDiff_infty_iff_deriv.mp h.smooth).2.comp ht)).mul hrad

theorem grad_bound {b : Scalar} (hb : ContDiff ℝ ∞ b) (a d : Point) :
    ∃ B : ℝ, ∀ x ∈ Set.Icc a d, |coordD 1 b x| ≤ B ∧ |coordD 2 b x| ≤ B ∧
      |coordD 3 b x| ≤ B := by
  obtain ⟨B,hB⟩ := (isCompact_Icc (a := a) (b := d)).exists_bound_of_continuousOn
    (hb.continuous_fderiv (by simp)).continuousOn
  refine ⟨B, fun x hx => ?_⟩
  have bound (i : Ix) : |coordD i b x| ≤ B := by
    let e : Point := Pi.single i 1
    have he : HasDerivAt (fun r : ℝ => x + r • e) e 0 := by
      simpa using ((hasDerivAt_id' (0:ℝ)).smul_const e).const_add x
    have hb' : HasFDerivAt b (fderiv ℝ b x) (x + (0:ℝ) • e) := by
      simpa using (hb.differentiable (by simp) x).hasFDerivAt
    have h : coordD i b x = fderiv ℝ b x e := (hb'.comp_hasDerivAt 0 he).deriv
    rw [h, ← Real.norm_eq_abs]
    exact ((fderiv ℝ b x).le_opNorm e).trans (by simpa [e, Pi.norm_single] using hB x hx)
  exact ⟨bound 1,bound 2,bound 3⟩


theorem weight_C1 {I f : ℝ → ℝ} (h : Pulse I f) (m : ℝ) (p : Point) :
    ContDiff ℝ 1 (weight I m p) := by
  have hI : ContDiff ℝ 1 I := h.smooth.of_le (by simp)
  have hr := ramp_C1
  unfold weight gap
  fun_prop

theorem weight_flux {I f : ℝ → ℝ} {m : ℝ} (h : Pulse I f) (hm : 0 ≤ m)
    (p x : Point) (u : Scalar) (ht : x 0 ≤ p 0) :
    fderiv ℝ (weight I m p) x (current (beta I f m) u x) ≤ 0 := by
  let b := beta I f m
  let Q := current b u x
  let γ : ℝ → Point := fun s => x + s • Q
  have hγ : HasDerivAt γ Q 0 := by
    simpa [γ] using (((hasDerivAt_id' (0 : ℝ)).smul_const Q).const_add x)
  have hz : γ 0 = x := by simp [γ]
  have hd := ((weight_C1 h m p).differentiable one_ne_zero x).hasFDerivAt
  rw [← (hd.comp_hasDerivAt_of_eq 0 hγ hz.symm).deriv]
  have dc (i : Ix) : HasDerivAt (fun s => γ s i) (Q i) 0 := by
    simpa [γ] using (((hasDerivAt_id' (0 : ℝ)).mul_const (Q i)).const_add (x i))
  have dI := ((h.smooth.differentiable (by simp) (x 0)).hasDerivAt).comp_of_eq 0
    (dc 0) (by rw [hz])
  have dL := ((((dI.const_sub (I (p 0))).const_mul m).const_sub (p 1))).sub (dc 1)
  have eq : -(m * -(deriv I (x 0) * Q 0)) - Q 1 =
      (m * deriv I (x 0) - b x) * en b u x + normal b u x * coordD 1 u x := by
    change -(m * -(deriv I (x 0) * en b u x)) -
      (b x * en b u x - normal b u x * coordD 1 u x) = _
    ring
  rw [eq] at dL
  have ha : 0 ≤ m * deriv I (x 0) := mul_nonneg hm h.mono.deriv_nonneg
  have hf := h.range (rad x) (Real.sqrt_nonneg _)
  exact cutoff_derivative (fun s => p 0 - γ s 0)
    (fun s => p 1 - m * (I (p 0) - I (γ s 0)) - γ s 1)
    (fun s => γ s 1 - p 1) (fun s => γ s 2 - p 2) (fun s => γ s 3 - p 3)
    0 (m * deriv I (x 0)) (b x) (u x) (normal b u x) (coordD 1 u x) (coordD 2 u x)
    (coordD 3 u x) (by rw [hz]; exact sub_nonneg.mpr ht) (mul_nonneg ha hf.1)
    (mul_le_of_le_one_right ha hf.2) ((dc 0).const_sub (p 0)) dL ((dc 1).sub_const (p 1))
    ((dc 2).sub_const (p 2)) ((dc 3).sub_const (p 3))

private theorem cw_projection (d A : ℝ) (ha : 0 ≤ A) :
    ∃ J : ℝ, 0 ≤ J ∧ J ≤ A ∧ (d - J)^2 = ramp (d - A) + ramp (-d) := by
  rcases le_or_gt d 0 with hd | hd
  · exact ⟨0, le_rfl, ha, by simp [ramp, max_eq_right (sub_nonpos.mpr (hd.trans ha)),
      max_eq_left (neg_nonneg.mpr hd)]⟩
  rcases le_or_gt d A with h | h
  · exact ⟨d, hd.le, h, by simp [ramp, max_eq_right (sub_nonpos.mpr h),
      max_eq_right (neg_nonpos.mpr hd.le)]⟩
  exact ⟨A, ha, le_rfl, by simp [ramp, max_eq_left (sub_nonneg.mpr h.le),
    max_eq_right (neg_nonpos.mpr hd.le)]⟩

theorem weight_cone {I f : ℝ → ℝ} {m : ℝ} (h : Pulse I f) (hm : 0 ≤ m)
    (p x : Point) (ht : x 0 ≤ p 0) (hp : 0 < weight I m p x) :
    ∃ J : ℝ, 0 ≤ J ∧ J ≤ m * (I (p 0) - I (x 0)) ∧
      (p 1 - x 1 - J)^2 + (p 2 - x 2)^2 + (p 3 - x 3)^2 ≤ (p 0 - x 0)^2 := by
  obtain ⟨J,hJ,hA,hq⟩ := cw_projection (p 1 - x 1) _ (mul_nonneg hm (sub_nonneg.mpr (h.mono ht)))
  refine ⟨J,hJ,hA,?_⟩
  have hg : 0 < gap (p 0 - x 0) (p 1 - m * (I (p 0) - I (x 0)) - x 1)
      (x 1 - p 1) (x 2 - p 2) (x 3 - p 3) := by
    by_contra! hn
    simp [weight, ramp, max_eq_right hn] at hp
  rw [sub_right_comm (p 1) (x 1) (m * (I (p 0) - I (x 0))), neg_sub] at hq
  unfold gap at hg
  linarith only [hg, hq]

theorem weight_vertical {I f : ℝ → ℝ} {m : ℝ} (h : Pulse I f) (hm : 0 ≤ m)
    (p : Point) (t : ℝ) (ht : t < p 0) :
    0 < weight I m p (Function.update p 0 t) := by
  have hn := neg_nonpos.mpr (mul_nonneg hm (sub_nonneg.mpr (h.mono ht.le)))
  have hh := sq_pos_of_pos (sub_pos.mpr ht)
  simpa [weight, gap, ramp, max_eq_right hn, max_eq_left hh.le] using sq_pos_of_pos hh


private theorem ce_base (u b : Scalar)
    (hi : ∀ x : Point, x 0 = 0 → u x = 0 ∧ coordD 0 u x = 0)
    (x : Point) (hx : x 0 = 0) : current b u x 0 = 0 := by
  have hd (i : Ix) (hn : i ≠ 0) : coordD i u x = 0 := by
    have hc : (fun r : ℝ => u (x + r • Pi.single i (1 : ℝ))) = fun _ => (0 : ℝ) := by
      funext r
      exact (hi _ (by simp [Pi.single_eq_of_ne hn.symm, hx])).1
    rw [coordD, hc, deriv_const']
  change en b u x = 0
  simp [en, energy, normal, (hi x hx).1, (hi x hx).2,
    hd 1 (by decide), hd 2 (by decide), hd 3 (by decide)]

private theorem ce_top (I : ℝ → ℝ) (m : ℝ) (p x : Point) (ht : x 0 = p 0) :
    weight I m p x = 0 := by
  have hh (l h y z : ℝ) : gap 0 l h y z ≤ 0 := by
    unfold gap ramp
    nlinarith [sq_nonneg (max l 0), sq_nonneg (max h 0)]
  simp only [weight, ht, sub_self]
  exact show ramp _ = 0 from by rw [ramp, max_eq_right (hh _ _ _ _), zero_pow (by decide)]

private theorem ce_spatial {I f : ℝ → ℝ} {m : ℝ} (h : Pulse I f) (hm : 0 ≤ m)
    (p x : Point) (ht : p 0 ≤ 120) (htx : 0 ≤ x 0) (hxp : x 0 ≤ p 0)
    (J : ℝ) (hj : 0 ≤ J) (hJ : J ≤ m * (I (p 0) - I (x 0)))
    (hs : (p 1 - x 1 - J)^2 + (p 2 - x 2)^2 + (p 3 - x 3)^2 ≤ (p 0 - x 0)^2)
    (i : Ix) (hi : i ≠ 0) : p i - (121+m) < x i ∧ x i < p i + (121+m) := by
  have hp : I (p 0) ≤ 1 := (h.mono ht).trans_eq (h.late 120 (by norm_num))
  have hx : 0 ≤ I (x 0) := (h.early 0 (by norm_num)).symm.trans_le (h.mono htx)
  have hjm := hJ.trans (mul_le_of_le_one_right hm (show I (p 0) - I (x 0) ≤ 1 by linarith))
  have hd {d : ℝ} (hd : d^2 ≤ (p 0 - x 0)^2) : -120 ≤ d ∧ d ≤ 120 := by
    apply abs_le.mp
    rw [sq_le_sq] at hd
    rw [abs_of_nonneg (sub_nonneg.mpr hxp)] at hd
    linarith
  have h1 := hd (d := p 1 - x 1 - J) (by linarith [sq_nonneg (p 2 - x 2), sq_nonneg (p 3 - x 3)])
  have h2 := hd (d := p 2 - x 2) (by linarith [sq_nonneg (p 1 - x 1 - J), sq_nonneg (p 3 - x 3)])
  have h3 := hd (d := p 3 - x 3) (by linarith [sq_nonneg (p 1 - x 1 - J), sq_nonneg (p 2 - x 2)])
  fin_cases i
  · exact (hi rfl).elim
  · change p 1 - (121+m) < x 1 ∧ x 1 < p 1 + (121+m)
    constructor <;> linarith
  · change p 2 - (121+m) < x 2 ∧ x 2 < p 2 + (121+m)
    constructor <;> linarith
  · change p 3 - (121+m) < x 3 ∧ x 3 < p 3 + (121+m)
    constructor <;> linarith

private theorem ce_en (b u : Scalar) (x : Point) : (u x)^2 / 2 ≤ en b u x := by
  unfold en energy
  linarith only [sq_nonneg (normal b u x), sq_nonneg (coordD 1 u x),
    sq_nonneg (coordD 2 u x), sq_nonneg (coordD 3 u x)]

theorem cap_close {I f : ℝ → ℝ} {m : ℝ} (h : Pulse I f) (hm : 0 ≤ m)
    (p : Point) (ht : p 0 ∈ Set.Ioc (0 : ℝ) 120) (u : Scalar) (hu : ContDiff ℝ ∞ u)
    (hi : ∀ x : Point, x 0 = 0 → u x = 0 ∧ coordD 0 u x = 0)
    (Hcone : ∀ x : Point, x 0 ≤ p 0 → 0 < weight I m p x →
      ∃ J : ℝ, 0 ≤ J ∧ J ≤ m * (I (p 0) - I (x 0)) ∧
        (p 1 - x 1 - J)^2 + (p 2 - x 2)^2 + (p 3 - x 3)^2 ≤ (p 0 - x 0)^2)
    (Hvert : ∀ t : ℝ, t < p 0 → 0 < weight I m p (Function.update p 0 t))
    (Dreg : ∀ B, ContDiff ℝ 1 (damped B (weight I m p) (current (beta I f m) u)))
    (est : ∀ a d : Point, a ≤ d → a 0 = 0 → d 0 = p 0 → ∃ B : ℝ, ∀ x ∈ Set.Icc a d,
      divergence (damped B (weight I m p) (current (beta I f m) u)) x ≤
        -Real.exp (-(2+3*B)*x 0) * weight I m p x * en (beta I f m) u x) : u p = 0 := by
  let a : Point := fun i => if i = 0 then 0 else p i - (121+m)
  let d : Point := fun i => if i = 0 then p 0 else p i + (121+m)
  have ha : a 0 = 0 := by simp [a]
  have hd : d 0 = p 0 := by simp [d]
  have had : a ≤ d := by
    intro i
    by_cases hi : i = 0
    · rw [hi, ha, hd]; exact ht.1.le
    · simp only [a, d, ite_eq_right hi]; linarith
  obtain ⟨B, he⟩ := est a d had ha hd
  let F := damped B (weight I m p) (current (beta I f m) u)
  have hs : ∀ x ∈ Icc a d, divergence F x ≤ 0 := by
    intro x hx
    have hW : 0 ≤ weight I m p x := sq_nonneg _
    have hE : 0 ≤ en (beta I f m) u x := le_trans (by positivity) (ce_en _ _ _)
    exact (he x hx).trans (mul_nonpos_of_nonpos_of_nonneg
      (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (Real.exp_pos _).le) hW) hE)
  have hb : ∀ i (x : Point), x ∈ Icc a d → x i = a i ∨ x i = d i → F x i = 0 := by
    intro i x hx hedge
    by_cases h0 : i = 0
    · subst i
      rcases hedge with hbot | htop
      · simp only [F, damped, Pi.smul_apply, ce_base u _ hi x (hbot.trans ha), smul_zero]
      · simp [F, damped, ce_top I m p x (htop.trans hd)]
    have hw : weight I m p x = 0 := by
      by_contra hw
      have htx : 0 ≤ x 0 := ha ▸ hx.1 0
      have hxp : x 0 ≤ p 0 := (hx.2 0).trans_eq hd
      obtain ⟨J, hj, hJ, hsq⟩ := Hcone x hxp (lt_of_le_of_ne (sq_nonneg _) (Ne.symm hw))
      have hxi := ce_spatial h hm p x ht.2 htx hxp J hj hJ hsq i h0
      simp only [a, d, ite_eq_right h0] at hedge
      exact hedge.elim hxi.1.ne' hxi.2.ne
    simp [F, damped, hw]
  have interior (t : ℝ) (ht' : t ∈ Ioo 0 (p 0)) : Icc a d ∈ 𝓝 (Function.update p 0 t) := by
    apply pi_Icc_mem_nhds
    · intro i
      by_cases hi : i = 0
      · rw [hi, ha, Function.update_self]; exact ht'.1
      · simp only [a, ite_eq_right hi, Function.update_of_ne hi]; linarith
    · intro i
      by_cases hi : i = 0
      · rw [hi, hd, Function.update_self]; exact ht'.2
      · simp only [d, ite_eq_right hi, Function.update_of_ne hi]; linarith
  have hv : (fun t => u (Function.update p 0 t)) =ᶠ[𝓝[<] (p 0)] (fun _ => 0) := by
    filter_upwards [Ioo_mem_nhdsLT ht.1] with t htime
    have hn := interior t htime
    have hz := box_local a d had F (Dreg B) hb hs _ hn
    have hle := hz.symm.trans_le (he _ (mem_of_mem_nhds hn))
    by_contra hne
    have hpos := lt_of_lt_of_le (div_pos (sq_pos_of_ne_zero hne) (by norm_num : (0:ℝ) < 2))
      (ce_en (beta I f m) u (Function.update p 0 t))
    exact not_lt.mpr hle (mul_neg_of_neg_of_pos
      (mul_neg_of_neg_of_pos (neg_neg_of_pos (Real.exp_pos _)) (Hvert t htime.2)) hpos)
  have hc : Continuous (fun t => u (Function.update p 0 t)) :=
    hu.continuous.comp ((continuous_update (A := fun _ : Ix => ℝ) 0).comp
      ((continuous_const (y := p)).prodMk continuous_id))
  simpa only [Function.update_eq_self] using tendsto_nhds_unique
    ((hc.tendsto (p 0)).mono_left nhdsWithin_le_nhds) (tendsto_const_nhds.congr' hv.symm)

/-- A mismatch of arbitrary smooth fields with equal Cauchy data forces a
strictly earlier nonzero residual in the moving capsule. No mission instance
or smallness bound on the nonnegative drift is required. -/
theorem intrinsicComparison {I f : ℝ → ℝ} {m : ℝ} (h : Pulse I f) (hm : 0 ≤ m) :
    Comparison I f m := by
  intro z w hz hw hi p ht hd
  by_contra hnone
  let u := z - w
  let b := beta I f m
  have hu : ContDiff ℝ ∞ u := hz.sub hw
  have hb : ContDiff ℝ ∞ b := beta_smooth h m
  have hiu (x : Point) (htx : x 0 = 0) : u x = 0 ∧ coordD 0 u x = 0 := by
    obtain ⟨he, he'⟩ := hi x htx
    simp only [u, cf_sub hz hw, Pi.sub_apply, he, he', sub_self, and_self]
  have hW := weight_C1 h m p
  have hQ := current_C1 hb hu
  apply hd
  apply sub_eq_zero.mp
  refine cap_close h hm p ht u hu hiu (weight_cone h hm p) (weight_vertical h hm p)
    (fun B => damped_C1 B hW hQ) ?_
  intro a d _ ha hd'
  obtain ⟨B, hB⟩ := grad_bound hb a d
  refine ⟨B, fun x hx => ?_⟩
  obtain ⟨h1, h2, h3⟩ := hB x hx
  have hx0 : 0 ≤ x 0 := ha ▸ hx.1 0
  have hxp : x 0 ≤ p 0 := (hx.2 0).trans_eq hd'
  -- At the bottom face the normal derivative is zero, so the residual
  -- drops out of the energy identity even if it does not vanish there.
  let S := if x 0 = 0 then 0 else divWave (jInv I f m) z x - divWave (jInv I f m) w x
  have hsource : weight I m p x * S = 0 := by
    rcases hx0.eq_or_lt with he | hpos
    · simp [S, he.symm]
    rcases hxp.eq_or_lt with he | hlt
    · rw [ce_top I m p x he, zero_mul]
    by_cases hzero : weight I m p x = 0
    · rw [hzero, zero_mul]
    have hwpos := lt_of_le_of_ne (show 0 ≤ weight I m p x from sq_nonneg _) (Ne.symm hzero)
    have he : divWave (jInv I f m) z x = divWave (jInv I f m) w x := by
      by_contra hne
      exact hnone ⟨x, hpos, hlt, hne, weight_cone h hm p x hxp hwpos⟩
    simp [S, he]
  have hbulk : divergence (current b u) x = bulk (u x) (normal b u x)
      (coordD 1 u x) (coordD 2 u x) (coordD 3 u x)
      (coordD 1 b x) (coordD 2 b x) (coordD 3 b x) S := by
    by_cases he : x 0 = 0
    · have hen : en b u x = 0 := ce_base u b hiu x he
      have hn : normal b u x = 0 := by
        unfold en energy at hen
        nlinarith only [hen, sq_nonneg (u x), sq_nonneg (coordD 1 u x),
          sq_nonneg (coordD 2 u x), sq_nonneg (coordD 3 u x)]
      have hl := current_law (I := I) (f := f) (m := m) (z := z) (w := w) hb hz hw x
      dsimp only at hl
      rw [show divergence (current b u) x = _ from hl]
      simp only [bulk, show normal (beta I f m) (z - w) x = 0 from hn, zero_mul, b, u]
    · exact (current_law hb hz hw x).trans (by simp only [S, ite_eq_right he, b, u])
  rw [damped_div B hW hQ, hbulk]
  have hbound := weighted_bound (u x) (normal b u x) (coordD 1 u x) (coordD 2 u x)
    (coordD 3 u x) _ _ _ S B (weight I m p x) _ h1 h2 h3 (sq_nonneg _)
    (weight_flux h hm p x u hxp) hsource
  exact (mul_le_mul_of_nonneg_left hbound (Real.exp_pos (-(2+3*B)*x 0)).le).trans_eq
    (by change _ * (-weight I m p x * en b u x) = _; unfold b; ring)

end
end Mission

namespace Mission
noncomputable section

private theorem rc_coord (i : Ix) (z : Scalar) (c : ℝ) (p : Point) :
    coordD i (fun r => z (c • r)) p = c * coordD i z (c • p) := by
  unfold coordD
  simp_rw [smul_add, ← mul_smul]
  simpa only [mul_zero, smul_eq_mul] using
    deriv_comp_mul_left c (fun x : ℝ => z (c • p + x • Pi.single i (1 : ℝ))) 0

private theorem rc_const (i : Ix) (z : Scalar) (c : ℝ) (p : Point) :
    coordD i (fun r => c * z r) p = c * coordD i z p := by
  unfold coordD
  exact deriv_const_mul_field c

/-- The flat comparison operator scales without differentiating coefficients. -/
private theorem rc_wave (I f : ℝ → ℝ) (z : Scalar) (c : ℝ) (p : Point) :
    divWave (jInv I f 0) (fun r => z (c • r)) p =
      c^2 * divWave (jInv I f 0) z (c • p) := by
  have hflat : jInv I f 0 = fun _ => minkShift 0 := by
    funext r
    simp [jInv, beta, minkShift]
  rw [hflat]
  unfold divWave
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  let w : Scalar := fun r => ∑ j : Ix, minkShift 0 i j * coordD j z r
  have hw : (fun r : Point => ∑ j : Ix, minkShift 0 i j * coordD j (fun x => z (c • x)) r) =
      (fun r => c * w (c • r)) := by
    funext r
    unfold w
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by rw [rc_coord]; ring
  rw [hw, rc_const, rc_coord, sq, mul_assoc]

open Filter Topology in
private theorem rc_local {p : Point} {A B : Tensor} (z : Scalar) (he : A =ᶠ[𝓝 p] B) :
    divWave A z p = divWave B z p := by
  unfold divWave
  refine Finset.sum_congr rfl fun i _ => ?_
  have hc : Continuous (fun r : ℝ => p + r • Pi.single i (1 : ℝ)) := by fun_prop
  have ht : Tendsto (fun r : ℝ => p + r • Pi.single i (1 : ℝ)) (𝓝 0) (𝓝 p) := by
    simpa using hc.tendsto 0
  unfold coordD
  apply Filter.EventuallyEq.deriv_eq
  filter_upwards [ht.eventually he] with r hr
  rw [hr]

open Filter Topology in
private theorem rc_source {I f v Ω : ℝ → ℝ} {a μ ρ : ℝ} {q U : Scalar} {u : Bool → Scalar}
    (L : Inputs I f v Ω a μ ρ q U u) {p : Point} (hp : slab p)
    (h : divWave (jInv I f 0) (u true) p ≠ divWave (jInv I f 0) (u false) p) :
    100 ≤ p 0 ∧ rad p ≤ 18 := by
  have bad : ¬ beta I f 0 =ᶠ[𝓝 p] beta I f μ := by
    intro he
    apply h
    refine (rc_local (u true) ?_).trans ((L.freeWave true p hp).trans (L.freeWave false p hp).symm)
    change jInv I f 0 =ᶠ[𝓝 p] jInv I f μ
    filter_upwards [he] with r hr
    simp only [jInv, hr]
  constructor
  · by_contra! ht
    apply bad
    have hI : I =ᶠ[𝓝 (p 0)] fun _ => 0 :=
      (gt_mem_nhds ht).mono fun t hu => L.pulse.early t hu.le
    have hc : Continuous (fun r : Point => r 0) := continuous_apply _
    filter_upwards [(hc.tendsto p).eventually hI.deriv] with r hr
    simp [beta, hr.trans (deriv_const _ _)]
  · by_contra! hr
    apply bad
    have hc : Continuous rad := by unfold rad; fun_prop
    filter_upwards [(hc.tendsto p).eventually (lt_mem_nhds hr)] with r hlt
    simp [beta, L.pulse.exterior _ hlt.le]

private theorem rc_cone (c : ℝ) (p r : Point)
    (h : (p 1 - r 1)^2 + (p 2 - r 2)^2 + (p 3 - r 3)^2 ≤ (p 0 - r 0)^2) :
    ((c • p) 1 - (c • r) 1)^2 + ((c • p) 2 - (c • r) 2)^2 +
      ((c • p) 3 - (c • r) 3)^2 ≤ ((c • p) 0 - (c • r) 0)^2 := by
  simp only [Pi.smul_apply, smul_eq_mul, ← mul_sub, mul_pow]
  simpa only [mul_add] using mul_le_mul_of_nonneg_left h (sq_nonneg c)

private theorem rc_radius (p r : Point) (ht : r 0 ≤ p 0) (hp : p 0 < 121)
    (hr : 100 ≤ r 0) (hw : rad r ≤ 18)
    (h : (p 1 - r 1)^2 + (p 2 - r 2)^2 + (p 3 - r 3)^2 ≤ (p 0 - r 0)^2) :
    rad p < 41 := by
  have hs : (p 0 - r 0)^2 ≤ (21 : ℝ)^2 :=
    pow_le_pow_left₀ (sub_nonneg.mpr ht) (by linarith) 2
  have hs' := (Real.sqrt_le_iff.mp hw).2
  apply (Real.sqrt_lt' (by norm_num : (0 : ℝ) < 41)).mpr
  linarith [sq_nonneg (p 1 - 2 * r 1), sq_nonneg (p 2 - 2 * r 2), sq_nonneg (p 3 - 2 * r 3)]

/-- Rescale the target to time one, including a time reversal for negative times.
Only the off comparison is needed; it applies to arbitrary smooth pairs. -/
theorem local_common {I f v Ω : ℝ → ℝ} {a μ ρ : ℝ} {q U : Scalar} {u : Bool → Scalar}
    (L : Inputs I f v Ω a μ ρ q U u) (p : Point) (hp : slab p)
    (hc : p 0 < 100 ∨ 41 < rad p) : u true p = u false p := by
  by_cases hzero : p 0 = 0
  · exact (L.data true p hzero).1.trans (L.data false p hzero).1.symm
  by_contra hne
  let c := p 0
  let x := c⁻¹ • p
  have hx : x 0 = 1 := by
    change (p 0)⁻¹ * p 0 = 1
    exact inv_mul_cancel₀ hzero
  have hcx : c • x = p := smul_inv_smul₀ hzero p
  have hsm (s : Bool) : ContDiff ℝ ∞ (fun r : Point => u s (c • r)) :=
    (L.usmooth s).comp (contDiff_id.const_smul c)
  have hcmp : Comparison I f 0 := intrinsicComparison L.pulse le_rfl
  obtain ⟨r, hr, hrt, hd, J, hj, hj', hcone⟩ := hcmp _ _ (hsm true) (hsm false) (by
    intro y hy
    have hy' : (c • y) 0 = 0 := by simp [hy]
    obtain ⟨hz, hdz⟩ := L.data true _ hy'
    obtain ⟨hw, hdw⟩ := L.data false _ hy'
    exact ⟨hz.trans hw.symm, by rw [rc_coord, rc_coord, hdz, hdw]⟩)
    x (by rw [hx]; norm_num) (by rwa [hcx])
  rw [hx] at hrt
  have hJ : J = 0 := le_antisymm (by simpa using hj') hj
  rw [hJ, sub_zero] at hcone
  have hscaled := rc_cone c x r hcone
  rw [hcx] at hscaled
  have hsl : slab (c • r) := by
    change -1 < p 0 * r 0 ∧ p 0 * r 0 < 121
    constructor
    · linarith [mul_lt_mul_of_pos_right hp.1 hr]
    · linarith [mul_lt_mul_of_pos_right hp.2 hr]
  rw [rc_wave, rc_wave] at hd
  obtain ⟨hstart, hrad⟩ := rc_source L hsl (fun h => hd (congrArg (fun b => c^2 * b) h))
  have hpositive : 0 ≤ c := by
    change 100 ≤ c * r 0 at hstart
    by_contra! hn
    linarith [mul_neg_of_neg_of_pos hn hr]
  have hle : (c • r) 0 ≤ p 0 := mul_le_of_le_one_right hpositive hrt.le
  exact hc.elim (fun h => (not_lt_of_ge (hstart.trans hle)) h)
    (fun h => (not_lt_of_ge h.le) (rc_radius p _ hle hp.2 hstart hrad hscaled))


open Filter Topology

private def ru_e (i : Ix) : Point := Pi.single i (1 : ℝ)

private theorem ru_trans (I : ℝ → ℝ) (m : ℝ) (p : Point) :
    trans I m p = p - (m * I (p 0)) • ru_e 1 := by
  funext i
  fin_cases i <;> simp [trans, ru_e]

private theorem ru_line (p : Point) (i : Ix) :
    HasDerivAt (fun r : ℝ => p + r • ru_e i) (ru_e i) 0 := by
  simpa using (((hasDerivAt_id (0:ℝ)).smul_const (ru_e i)).const_add p)

private theorem ru_coord {z : Scalar} (hz : ContDiff ℝ ∞ z) (i : Ix) (p : Point) :
    coordD i z p = fderiv ℝ z p (ru_e i) := by
  have h := ((hz.differentiable (by simp)) _).hasFDerivAt.comp_hasDerivAt (0:ℝ) (ru_line p i)
  simpa [coordD, Function.comp_def, ru_e] using h.deriv

private theorem ru_smooth_coord {z : Scalar} (hz : ContDiff ℝ ∞ z) (i : Ix) :
    ContDiff ℝ ∞ (coordD i z) := by
  rw [show coordD i z = fun p => fderiv ℝ z p (ru_e i) from funext (ru_coord hz i)]
  exact (contDiff_infty_iff_fderiv.mp hz).2.clm_apply contDiff_const

private theorem ru_smooth {I : ℝ → ℝ} {z : Scalar}
    (hI : ContDiff ℝ ∞ I) (hz : ContDiff ℝ ∞ z) (m : ℝ) :
    ContDiff ℝ ∞ (translated I m z) := by
  apply hz.comp (f := trans I m)
  rw [show trans I m = fun p => p - (m * I (p 0)) • ru_e 1 from funext (ru_trans I m)]
  have ht : ContDiff ℝ ∞ (fun p : Point => I (p 0)) := hI.comp (by fun_prop : ContDiff ℝ ∞ (fun p : Point => p 0))
  exact contDiff_id.sub ((contDiff_const.mul ht).smul contDiff_const)

private theorem ru_chain {I : ℝ → ℝ} {z : Scalar}
    (hI : ContDiff ℝ ∞ I) (hz : ContDiff ℝ ∞ z) (m : ℝ) (i : Ix) (p : Point) :
    coordD i (translated I m z) p = coordD i z (trans I m p) -
      (if i = 0 then m * deriv I (p 0) else 0) * coordD 1 z (trans I m p) := by
  have ht : HasDerivAt (fun r : ℝ => (p + r • ru_e i) 0) (ru_e i 0) 0 := by
    simpa using (((hasDerivAt_id (0:ℝ)).mul_const (ru_e i 0)).const_add (p 0))
  have hi := ((hI.differentiable (by simp)) _).hasDerivAt.comp (0:ℝ) ht
  have hs := (ru_line p i).sub ((hi.const_mul m).smul_const (ru_e 1))
  have h := ((hz.differentiable (by simp)) _).hasFDerivAt.comp_hasDerivAt (0:ℝ) hs
  rw [ru_coord hz, ru_coord hz]
  simp only [coordD, translated, ru_trans]
  refine h.deriv.trans ?_
  by_cases hi0 : i = 0
  · simp [hi0, ru_e]
  · simp [hi0, ru_e, Ne.symm hi0]

private def ru_row (A : Tensor) (z : Scalar) (i : Ix) : Scalar :=
  fun p => ∑ j : Ix, A p i j * coordD j z p

private def ru_flat : Tensor := fun _ => minkShift 0

private theorem ru_row_smooth {z : Scalar} (hz : ContDiff ℝ ∞ z) (i : Ix) :
    ContDiff ℝ ∞ (ru_row ru_flat z i) := by
  unfold ru_row ru_flat
  simp only [Fin.sum_univ_four]
  exact (((contDiff_const.mul (ru_smooth_coord hz 0)).add
    (contDiff_const.mul (ru_smooth_coord hz 1))).add
    (contDiff_const.mul (ru_smooth_coord hz 2))).add
    (contDiff_const.mul (ru_smooth_coord hz 3))

/-- Uniform-shift flux is the flat flux with b times its time row added
to its longitudinal row. The time row itself has no b term. -/
private theorem ru_rows {I : ℝ → ℝ} {z : Scalar}
    (hI : ContDiff ℝ ∞ I) (hz : ContDiff ℝ ∞ z) (m : ℝ) (i : Ix) :
    ru_row (jInv I (fun _ => 1) m) (translated I m z) i =
      fun p => translated I m (ru_row ru_flat z i) p +
        (if i = 1 then m * deriv I (p 0) else 0) * translated I m (ru_row ru_flat z 0) p := by
  funext p
  unfold ru_row
  simp only [Fin.sum_univ_four, ru_chain hI hz]
  fin_cases i <;> norm_num [jInv, beta, ru_flat, minkShift, translated, Fin.sum_univ_four] <;> ring

private theorem ru_dir {z : Scalar} (hz : ContDiff ℝ ∞ z) (p : Point) (i : Ix) :
    HasDerivAt (fun r : ℝ => z (p + r • ru_e i)) (coordD i z p) 0 := by
  rw [ru_coord hz]
  simpa [Function.comp_def] using
    ((hz.differentiable (by simp)) _).hasFDerivAt.comp_hasDerivAt (0:ℝ) (ru_line p i)

private theorem ru_dx {I : ℝ → ℝ} {z w : Scalar}
    (hz : ContDiff ℝ ∞ z) (hw : ContDiff ℝ ∞ w) (m : ℝ) (p : Point) :
    coordD 1 (fun r => z r + (m * deriv I (r 0)) * w r) p =
      coordD 1 z p + (m * deriv I (p 0)) * coordD 1 w p := by
  have h := (ru_dir hz p 1).add ((ru_dir hw p 1).const_mul (m * deriv I (p 0)))
  apply HasDerivAt.deriv
  apply h.congr_of_eventuallyEq
  filter_upwards with r
  simp [ru_e]

private theorem ru_wave {I : ℝ → ℝ} {z : Scalar}
    (hI : ContDiff ℝ ∞ I) (hz : ContDiff ℝ ∞ z) (m : ℝ) (p : Point) :
    divWave (jInv I (fun _ => 1) m) (translated I m z) p = divWave ru_flat z (trans I m p) := by
  change (∑ i : Ix, coordD i (ru_row _ _ i) p) =
    ∑ i : Ix, coordD i (ru_row _ _ i) (trans I m p)
  simp only [Fin.sum_univ_four, ru_rows hI hz]
  norm_num only [show (0:Ix) ≠ 1 by decide, show (2:Ix) ≠ 1 by decide,
    show (3:Ix) ≠ 1 by decide, ite_true, ite_false, zero_mul, add_zero]
  rw [ru_dx (ru_smooth hI (ru_row_smooth hz 1) m) (ru_smooth hI (ru_row_smooth hz 0) m)]
  simp [ru_chain hI (ru_row_smooth hz _)]

theorem uniform_pull {I f v Ω : ℝ → ℝ} {a μ ρ : ℝ} {q U : Scalar} {u : Bool → Scalar}
    (L : Inputs I f v Ω a μ ρ q U u) :
    (∀ s, ContDiff ℝ ∞ (translated I (drift μ s) U)) ∧
    (∀ s (p : Point), p 0 = 0 →
      translated I (drift μ s) U p = 0 ∧
      coordD 0 (translated I (drift μ s) U) p = v (distA p)) ∧
    (∀ s p, slab p →
      divWave (jInv I (fun _ => 1) (drift μ s)) (translated I (drift μ s) U) p = 0) := by
  refine ⟨fun s => ru_smooth L.pulse.smooth L.uniformSmooth _, ?_, ?_⟩
  · intro s p hp
    have he : I =ᶠ[𝓝 (p 0)] fun _ => 0 :=
      (gt_mem_nhds (show p 0 < 100 by linarith)).mono fun t ht => L.pulse.early t ht.le
    have hd : deriv I (p 0) = 0 := he.deriv_eq.trans (deriv_const _ _)
    have hT : trans I (drift μ s) p = p := by
      rw [ru_trans, he.eq_of_nhds, mul_zero, zero_smul, sub_zero]
    rw [ru_chain L.pulse.smooth L.uniformSmooth]
    simpa [translated, hT, hd] using L.uniformData p hp
  · intro s p hp
    rw [ru_wave L.pulse.smooth L.uniformSmooth]
    exact L.minkowski _ hp


open Filter Topology

private theorem rx_local {p : Point} {z w : Scalar} (h : z =ᶠ[𝓝 p] w) (i : Ix) :
    coordD i z p = coordD i w p := by
  let l := fun r : ℝ => p + r • Pi.single i (1 : ℝ)
  have hc : Continuous l := by unfold l; fun_prop
  have ht : Tendsto l (𝓝 0) (𝓝 p) := by simpa [l] using (hc.tendsto 0)
  exact (h.comp_tendsto ht).deriv_eq

private theorem rx_wave {p : Point} {z w : Scalar} (A : Tensor) (h : z =ᶠ[𝓝 p] w) :
    divWave A z p = divWave A w p := by
  apply Finset.sum_congr rfl
  intro i _
  apply rx_local
  filter_upwards [h.eventuallyEq_nhds] with r hr
  simp only [rx_local hr]

/-- Modify just one template in −4<t<−2, |x|<1. The target discrepancy
at the center is arbitrary, regardless of the original two values. -/
private theorem rx_prescribe {I f v Ω : ℝ → ℝ} {a μ ρ : ℝ} {q U : Scalar} {u : Bool → Scalar}
    (L : Inputs I f v Ω a μ ρ q U u) (d : ℝ) :
    ∃ u' : Bool → Scalar, Inputs I f v Ω a μ ρ q U u' ∧
      (∀ s p, slab p → u' s p = u s p) ∧
      u' true (mark 0 (-3)) - u' false (mark 0 (-3)) = d := by
  let b : Scalar := fun p => Real.smoothTransition (-2 - p 0) * Real.smoothTransition (4 + p 0) *
    Real.smoothTransition (1 - (p 1 ^ 2 + p 2 ^ 2 + p 3 ^ 2))
  have hb : ContDiff ℝ ∞ b := by
    unfold b
    exact ((Real.smoothTransition.contDiff.comp (by fun_prop : ContDiff ℝ ∞ (fun p : Point => -2 - p 0))).mul
      (Real.smoothTransition.contDiff.comp (by fun_prop : ContDiff ℝ ∞ (fun p : Point => 4 + p 0)))).mul
      (Real.smoothTransition.contDiff.comp (by fun_prop : ContDiff ℝ ∞
        (fun p : Point => 1 - (p 1 ^ 2 + p 2 ^ 2 + p 3 ^ 2))))
  let c := d + u false (mark 0 (-3)) - u true (mark 0 (-3))
  let u' : Bool → Scalar := fun s p => u s p + (if s then c else 0) * b p
  have agree (s : Bool) (p : Point) (hp : -2 < p 0) : u' s =ᶠ[𝓝 p] u s := by
    have ht : ∀ᶠ x : Point in 𝓝 p, -2 < x 0 :=
      (continuous_apply (0 : Ix)).continuousAt.eventually (lt_mem_nhds hp)
    filter_upwards [ht] with x hx
    simp [u', b, Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr hx.le)]
  refine ⟨u', { L with usmooth := ?_, data := ?_, freeWave := ?_ }, ?_, ?_⟩
  · exact fun s => (L.usmooth s).add (contDiff_const.mul hb)
  · intro s p hp
    have he := agree s p (by linarith)
    rw [he.eq_of_nhds, rx_local he]
    exact L.data s p hp
  · intro s p hp
    rw [rx_wave _ (agree s p (by linarith [hp.1]))]
    exact L.freeWave s p hp
  · exact fun s p hp => (agree s p (by linarith [hp.1])).eq_of_nhds
  · have hb1 : b (mark 0 (-3)) = 1 := by norm_num [b, mark, Real.smoothTransition.one]
    simp only [u', hb1, ite_true, Bool.false_eq_true, ite_false, c]
    ring

theorem global_counter {I f v Ω : ℝ → ℝ} {a μ ρ : ℝ} {q U : Scalar} {u : Bool → Scalar}
    (L : Inputs I f v Ω a μ ρ q U u) :
    ∃ u' : Bool → Scalar, Inputs I f v Ω a μ ρ q U u' ∧
      (∀ s p, slab p → u' s p = u s p) ∧
      ∃ p : Point, p 0 < 100 ∧ u' true p ≠ u' false p := by
  obtain ⟨u', hL, same, hd⟩ := rx_prescribe L 1
  refine ⟨u', hL, same, mark 0 (-3), by norm_num [mark], ?_⟩
  exact sub_ne_zero.mp (hd.trans_ne one_ne_zero)


open Filter Topology

private def bg_η (i j : Ix) : ℤ := if i = j then (if i = 0 then -1 else 1) else 0
private def bg_t (i : Ix) : ℤ := if i = 0 then 1 else 0

/-- Coefficients of Γ after factoring out Ω'/Ω. -/
private def bg_c (k i j : Ix) : ℤ :=
  if i = 0 then (if k = j then 1 else 0)
  else if j = 0 then (if k = i then 1 else 0)
  else if k = 0 ∧ i = j then 1 else 0

private theorem bg_conn_coeff (k i j : Ix) :
    (∑ l : Ix, bg_η k l * (bg_t i * bg_η j l + bg_t j * bg_η i l - bg_t l * bg_η i j)) =
    bg_c k i j := by
  rw [Fin.sum_univ_four]
  fin_cases k <;> fin_cases i <;> fin_cases j <;> decide

/-- In the affine slab (Ω'/Ω)' = −(Ω'/Ω)². -/
private theorem bg_ric_coeff (i j : Ix) :
    (∑ k : Ix, (-bg_t k * bg_c k i j - -bg_t j * bg_c k i k +
      ∑ l : Ix, (bg_c k i j * bg_c l k l - bg_c k i l * bg_c l j k))) =
    (if i = j then (if i = 0 then 3 else 1) else 0) := by
  simp only [Fin.sum_univ_four]
  fin_cases i <;> fin_cases j <;> decide

private theorem bg_diag (i j : Ix) : minkShift 0 i j = (bg_η i j : ℝ) := by
  fin_cases i <;> fin_cases j <;> norm_num [bg_η, minkShift]

private theorem bg_inv (I f : ℝ → ℝ) (p : Point) (i j : Ix) :
    jInv I f 0 p i j = (bg_η i j : ℝ) := by
  rw [← bg_diag]
  simp [jInv, minkShift, beta]

private theorem bg_near {p : Point} (hp : slab p) (i : Ix) :
    ∀ᶠ r : ℝ in 𝓝 0, slab (p + r • Pi.single i (1 : ℝ)) := by
  have hc : Continuous (fun r : ℝ => (p + r • Pi.single i (1 : ℝ) : Point) 0) := by fun_prop
  exact hc.continuousAt.eventually (Ioo_mem_nhds (by simpa using hp.1) (by simpa using hp.2))

private theorem bg_dΩ {Ω : ℝ → ℝ} {a : ℝ}
    (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (p : Point) (hp : slab p) (i : Ix) :
    HasDerivAt (fun r : ℝ => Ω ((p + r • Pi.single i (1 : ℝ) : Point) 0))
      (-(a * bg_t i)) 0 := by
  have ht : HasDerivAt (fun r : ℝ => (p + r • Pi.single i (1 : ℝ) : Point) 0)
      (bg_t i : ℝ) 0 := by
    simpa [Pi.single_apply, bg_t, eq_comm] using
      (((hasDerivAt_id (0 : ℝ)).mul_const ((Pi.single i (1 : ℝ) : Point) 0)).const_add (p 0))
  apply ((ht.const_mul a).const_sub 1).congr_of_eventuallyEq
  filter_upwards [bg_near hp i] with r hr
  exact aff _ ⟨(by norm_num : (-3:ℝ) ≤ -1).trans hr.1.le,
    hr.2.le.trans (by norm_num : (121:ℝ) ≤ 123)⟩

private theorem bg_dmetric {I f Ω : ℝ → ℝ} {a : ℝ}
    (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (p : Point) (hp : slab p) (i j l : Ix) :
    coordD i (fun z => ein I f Ω 0 z j l) p =
      2 * Ω (p 0) * (-(a * bg_t i)) * bg_η j l := by
  have h := (((bg_dΩ aff p hp i).pow 2).mul_const (bg_η j l : ℝ)).deriv
  simpa [coordD, ein, jordan, beta, bg_diag] using h

private theorem bg_conn {I f Ω : ℝ → ℝ} {a : ℝ}
    (pos : ∀ t, 0 < Ω t)
    (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (p : Point) (hp : slab p) (k i j : Ix) :
    conn (ein I f Ω 0) (einInv I f Ω 0) k i j p =
      (-a * (Ω (p 0))⁻¹) * bg_c k i j := by
  have hΩ := (pos (p 0)).ne'
  rw [← bg_conn_coeff, conn]
  simp only [einInv, factor, bg_inv, bg_dmetric aff p hp, Int.cast_sum, Int.cast_mul,
    Int.cast_sub, Int.cast_add]
  rw [div_eq_iff (by norm_num : (2:ℝ) ≠ 0), Finset.mul_sum, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro l _
  field_simp
  ring

private theorem bg_dconn {I f Ω : ℝ → ℝ} {a : ℝ}
    (pos : ∀ t, 0 < Ω t)
    (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (p : Point) (hp : slab p) (d k i j : Ix) :
    coordD d (conn (ein I f Ω 0) (einInv I f Ω 0) k i j) p =
      a^2 * factor Ω p * (-(bg_t d : ℝ) * bg_c k i j) := by
  have hi := (bg_dΩ aff p hp d).inv (pos _).ne'
  have hc := (hi.const_mul (-a)).mul_const (bg_c k i j : ℝ)
  have hd := hc.congr_of_eventuallyEq (f₁ := fun r : ℝ =>
    conn (ein I f Ω 0) (einInv I f Ω 0) k i j (p + r • Pi.single d (1 : ℝ))) (by
      filter_upwards [bg_near hp d] with r hr
      exact bg_conn pos aff _ hr k i j)
  rw [coordD, hd.deriv]
  simp only [zero_smul, add_zero, factor, div_eq_mul_inv]
  ring

theorem base_actual {I f Ω : ℝ → ℝ} {a : ℝ}
    (pos : ∀ t, 0 < Ω t) (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (p : Point) (hp : slab p) : curvature I f Ω 0 p = base a Ω p := by
  funext i j
  have hs := congrArg (fun z : ℤ => (z : ℝ)) (bg_ric_coeff i j)
  push_cast at hs
  unfold curvature ric base
  simp only [bg_dconn pos aff p hp, bg_conn pos aff p hp]
  rw [← hs, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  rw [mul_add, mul_sub, Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro l _
  unfold factor
  rw [← inv_pow]
  ring

section
open Filter Topology

theorem ld_scale (c : ℝ) (z : Scalar) (i : Ix) (p : Point) :
    coordD i (fun x => c*z x) p = c*coordD i z p := by
  unfold coordD
  exact deriv_const_mul_field c

private theorem ld_local {p : Point} {z w : Scalar} (h : z =ᶠ[𝓝 p] w) (i : Ix) :
    coordD i z p = coordD i w p := by
  let l := fun r : ℝ => p + r • Pi.single i (1 : ℝ)
  have hc : Continuous l := by unfold l; fun_prop
  have ht : Tendsto l (𝓝 0) (𝓝 p) := by simpa [l] using (hc.tendsto 0)
  exact (h.comp_tendsto ht).deriv_eq

private theorem ld_conn {g gi g' gi' : Tensor} {p : Point}
    (a : g =ᶠ[𝓝 p] g') (b : gi =ᶠ[𝓝 p] gi') (k i j : Ix) :
    conn g gi k i j p = conn g' gi' k i j p := by
  have d (m n l : Ix) : coordD m (fun q => g q n l) p = coordD m (fun q => g' q n l) p := by
    apply ld_local
    filter_upwards [a] with q hq using congrArg (fun z => z n l) hq
  unfold conn
  simp only [b.eq_of_nhds, d]

private theorem ld_ric {g gi g' gi' : Tensor} {p : Point}
    (a : g =ᶠ[𝓝 p] g') (b : gi =ᶠ[𝓝 p] gi') : ric g gi p = ric g' gi' p := by
  have d (m k i j : Ix) : coordD m (conn g gi k i j) p = coordD m (conn g' gi' k i j) p := by
    apply ld_local
    filter_upwards [a.eventuallyEq_nhds, b.eventuallyEq_nhds] with q hq hq' using ld_conn hq hq' k i j
  funext i j
  simp only [ric, d, ld_conn a b]

private theorem ld_wave_local {p : Point} {A B : Tensor} {z w : Scalar}
    (hA : A =ᶠ[𝓝 p] B) (hz : z =ᶠ[𝓝 p] w) : divWave A z p = divWave B w p := by
  apply Finset.sum_congr rfl
  intro i _
  apply ld_local
  filter_upwards [hA, hz.eventuallyEq_nhds] with r hr he
  simp only [hr, ld_local he]

private theorem ld_wave_scale (C c : ℝ) (A : Tensor) (z : Scalar) (p : Point) :
    divWave (fun r i j => C * A r i j) (fun x => c * z x) p = C*c*divWave A z p := by
  unfold divWave
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [← ld_scale]
  congr 1
  funext r
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [ld_scale]
  ring

variable {I f v Ω : ℝ → ℝ} {a μ ρ : ℝ} {q U : Scalar} {u : Bool → Scalar}

private theorem ld_split (L : Inputs I f v Ω a μ ρ q U u) {p : Point} (hp : slab p) :
    (q =ᶠ[𝓝 p] fun _ => 1) ∨
    ((∀ᶠ z in 𝓝 p, ∀ m : ℝ, beta I f m z = 0) ∧ u true =ᶠ[𝓝 p] u false) := by
  have cr : Continuous rad := by unfold rad; fun_prop
  have ct : Continuous (fun z : Point => z 0) := continuous_apply _
  by_cases h : 99 < p 0 ∧ rad p < 43
  · left
    have ht : p 0 < 122 := hp.2.trans (by norm_num)
    filter_upwards [ct.continuousAt.eventually (lt_mem_nhds h.1),
      ct.continuousAt.eventually (gt_mem_nhds ht), cr.continuousAt.eventually (gt_mem_nhds h.2)]
      with z hz hz' hz'' using L.plateau z hz hz' hz''
  right
  have e : ∀ᶠ z in 𝓝 p, z 0 < 100 ∨ 41 < rad z := by
    by_cases ht : p 0 < 100
    · filter_upwards [ct.continuousAt.eventually (gt_mem_nhds ht)] with z hz using Or.inl hz
    have hr : 41 < rad p := by push Not at h; linarith [h (by linarith)]
    filter_upwards [cr.continuousAt.eventually (lt_mem_nhds hr)] with z hz using Or.inr hz
  have hs : ∀ᶠ z in 𝓝 p, slab z :=
    ct.continuousAt.eventually (Ioo_mem_nhds hp.1 hp.2)
  refine ⟨?_, (hs.and e).mono fun z hz => local_common L z hz.1 hz.2⟩
  filter_upwards [e] with z hz
  intro m
  rcases hz with ht|hr
  · have hI : I =ᶠ[𝓝 (z 0)] fun _ => 0 := by
      filter_upwards [gt_mem_nhds ht] with t ht using L.pulse.early t ht.le
    simp only [beta, hI.deriv_eq, deriv_const, mul_zero, zero_mul]
  · rw [beta, L.pulse.exterior _ (by linarith), mul_zero]

private theorem ld_law (L : Inputs I f v Ω a μ ρ q U u) (h ε : ℝ) (s : Bool)
    {p : Point} (hp : slab p) (i j : Ix) :
    (fun c => law I f Ω a μ h ε q u p c i j) =ᶠ[𝓝 (selector q s p)]
      fun _ => curvature I f Ω (drift μ s) p i j - h * rankOne q p i j -
        ε^2 * factor Ω p * rankOne (u s) p i j := by
  have hb : band (p 0) = 1 := by
    rw [band, Real.smoothTransition.one_of_one_le (by linarith [hp.1] : 1 ≤ p 0 + 2),
      Real.smoothTransition.one_of_one_le (by linarith [hp.2] : 1 ≤ 122 - p 0), one_mul]
  rcases ld_split L hp with hq|⟨hm,hu⟩
  · cases s
    · have hc : selector q false p < -1/2 := by norm_num [selector,sgn,hq.eq_of_nhds]
      filter_upwards [gt_mem_nhds hc] with c hc
      have hg : gate c = 0 := Real.smoothTransition.zero_of_nonpos (by linarith)
      simp only [law, hb, hg, drift, Bool.false_eq_true, ite_false, zero_mul, add_zero, one_mul]
      ring
    · have hc : 1/2 < selector q true p := by norm_num [selector,sgn,hq.eq_of_nhds]
      filter_upwards [lt_mem_nhds hc] with c hc
      have hg : gate c = 1 := Real.smoothTransition.one_of_one_le (by linarith)
      simp only [law, hb, hg, drift, ite_true, one_mul]
      ring
  have hc (m : ℝ) : curvature I f Ω m p = curvature I f Ω 0 p := by
    apply ld_ric
    · filter_upwards [hm] with z hz
      funext b c
      simp only [ein, jordan, hz]
    · filter_upwards [hm] with z hz
      funext b c
      simp only [einInv, jInv, hz]
  have hr : rankOne (u true) p i j = rankOne (u false) p i j := by
    simp only [rankOne, ld_local hu]
  filter_upwards with c
  cases s <;> simp only [law, hb, hc μ, hc (drift μ _), hr, sub_self, mul_zero, add_zero, one_mul] <;> ring

private theorem ld_seed (L : Inputs I f v Ω a μ ρ q U u) (m : ℝ) {p : Point} (hp : slab p) :
    divWave (flux I f Ω m (fun _ => 1)) q p = 0 := by
  rcases ld_split L hp with hq|⟨hm,_⟩
  · rw [ld_wave_local (EventuallyEq.rfl) hq]
    simp [divWave, coordD]
  · have hA : flux I f Ω m (fun _ => 1) =ᶠ[𝓝 p] flux I f Ω 0 (fun _ => 1) := by
      filter_upwards [hm] with z hz
      funext i j
      simp only [flux, einInv, jInv, hz]
    rw [ld_wave_local hA EventuallyEq.rfl, L.freeSeed p hp]

private theorem ld_rank (z : Scalar) (c : ℝ) (p : Point) (i j : Ix) :
    rankOne (fun x => c * z x) p i j = c^2 * rankOne z p i j := by
  rw [rankOne, ld_scale, ld_scale, rankOne]
  ring

theorem loaded_all (L : Inputs I f v Ω a μ ρ q U u) (h ε : ℝ) :
    ∀ s σ : Bool, Loaded I f Ω (drift μ s) h (law I f Ω a μ h ε q u)
      (selector q s) (probe u ε s σ) := by
  intro s σ
  constructor
  · intro p hp
    funext i j
    have hs (t : Bool) : sgn t ^ 2 = 1 := by cases t <;> norm_num [sgn]
    rw [pull, (ld_law L h ε s hp i j).eq_of_nhds]
    unfold selector probe
    rw [ld_rank, ld_rank, mul_pow, hs s, hs σ]
    ring
  · intro p hp i j
    rw [(ld_law L h ε s hp i j).deriv_eq, deriv_const]
  · intro p hp
    have hA : flux I f Ω (drift μ s) (fun _ => h) =
        fun r i j => h * flux I f Ω (drift μ s) (fun _ => 1) r i j := by
      funext r i j; unfold flux; ring
    unfold selector
    rw [hA, ld_wave_scale, ld_seed L _ hp, mul_zero]
  · intro p hp
    have hA : flux I f Ω (drift μ s) (factor Ω) =
        fun r i j => 1 * jInv I f (drift μ s) r i j := by
      funext r i j
      unfold flux einInv factor
      have hΩ := L.positive (r 0)
      field_simp
    unfold probe
    rw [hA, ld_wave_scale, L.freeWave s p hp, mul_zero]

end


open Filter Topology in
private theorem tr_coordD {p : Point} {z w : Scalar} (i : Ix) (hz : z =ᶠ[𝓝 p] w) :
    coordD i z p = coordD i w p := by
  have hc : Continuous (fun r : ℝ => p + r • Pi.single i (1 : ℝ)) := by fun_prop
  have ht : Tendsto (fun r : ℝ => p + r • Pi.single i (1 : ℝ)) (𝓝 0) (𝓝 p) := by
    simpa using hc.tendsto 0
  exact (hz.comp_tendsto ht).deriv_eq

open Filter Topology in
private theorem tr_wave {p : Point} {A B : Tensor} {z w : Scalar}
    (ha : A =ᶠ[𝓝 p] B) (hz : z =ᶠ[𝓝 p] w) : divWave A z p = divWave B w p := by
  unfold divWave
  refine Finset.sum_congr rfl fun i _ => tr_coordD i ?_
  filter_upwards [ha, hz.eventuallyEq_nhds] with r hr he
  exact Finset.sum_congr rfl fun j _ => by rw [hr, tr_coordD j he]

open Filter Topology in
/-- A nonzero residual for the cutoff operator acting on a uniform solution
requires a point in the pulse interval and outside the open plateau. -/
private theorem tr_rim {I f : ℝ → ℝ} {m : ℝ} {z : Scalar} {p : Point}
    (P : Pulse I f) (h : divWave (jInv I f m) z p ≠ 0)
    (hu : divWave (jInv I (fun _ => 1) m) z p = 0) :
    p 0 ∈ Set.Icc (100 : ℝ) 101 ∧ 17 ≤ rad p := by
  have bad : ¬ beta I f m =ᶠ[𝓝 p] beta I (fun _ => 1) m := by
    intro hb
    apply h
    refine Eq.trans (tr_wave ?_ EventuallyEq.rfl) hu
    filter_upwards [hb] with r hr
    simp only [jInv, hr]
  constructor
  · by_contra hn
    have hd : ∀ᶠ t in 𝓝 (p 0), deriv I t = 0 := by
      rcases lt_or_ge (p 0) 100 with he | he
      · have hI : I =ᶠ[𝓝 (p 0)] fun _ => 0 := (gt_mem_nhds he).mono fun t ht => P.early t ht.le
        filter_upwards [hI.deriv] with t ht using ht.trans (deriv_const t _)
      · have hl : 101 < p 0 := lt_of_not_ge fun hle => hn ⟨he, hle⟩
        have hI : I =ᶠ[𝓝 (p 0)] fun _ => 1 := (lt_mem_nhds hl).mono fun t ht => P.late t ht.le
        filter_upwards [hI.deriv] with t ht using ht.trans (deriv_const t _)
    apply bad
    have hc : Continuous (fun r : Point => r 0) := continuous_apply _
    filter_upwards [(hc.tendsto p).eventually hd] with r hr
    simp [beta, hr]
  · by_contra! hr
    apply bad
    have hc : Continuous rad := by unfold rad; fun_prop
    filter_upwards [(hc.tendsto p).eventually (gt_mem_nhds hr)] with r hlt
    simp [beta, P.core (rad r) ⟨Real.sqrt_nonneg _, hlt.le⟩]

open Filter Topology in
/-- Outside the translated forward ball, Kirchhoff vanishes on a neighborhood.
Thus no cutoff wave operator, even with different coefficients, can see a source. -/
private theorem tr_forward {I f v Ω : ℝ → ℝ} {a μ ρ : ℝ} {q U : Scalar} {u : Bool → Scalar}
    (L : Inputs I f v Ω a μ ρ q U u) {m : ℝ} {p : Point}
    (ht : p 0 ∈ Set.Ioo (0 : ℝ) 120)
    (h : divWave (jInv I f m) (translated I m U) p ≠ 0) :
    distA (trans I m p) ≤ p 0 + ρ := by
  by_contra! hfar
  have hI := L.pulse.smooth.continuous
  have hc : Continuous (fun r : Point => distA (trans I m r)) := by
    change Continuous (fun r : Point => Real.sqrt ((r 1 - m * I (r 0) + 100)^2 + r 2^2 + r 3^2))
    fun_prop
  have hc' : Continuous (fun r : Point => r 0 + ρ) := by fun_prop
  have htime : Continuous (fun r : Point => r 0) := continuous_apply _
  have hz : translated I m U =ᶠ[𝓝 p] fun _ => 0 := by
    filter_upwards [hc'.continuousAt.eventually_lt hc.continuousAt hfar,
      (htime.tendsto p).eventually (Ioo_mem_nhds ht.1 ht.2)] with r hr hrT
    have hpos : 0 < distA (trans I m r) := by linarith [hrT.1, L.size.2.2.1]
    have he : Set.EqOn (fun x : ℝ => x * v x) (fun _ => 0)
        (Set.uIcc |distA (trans I m r) - r 0| (distA (trans I m r) + r 0)) := by
      rw [abs_of_nonneg (by linarith [L.size.2.2.1] : 0 ≤ distA (trans I m r) - r 0),
        Set.uIcc_of_le (by linarith [hrT.1])]
      intro x hx
      change x * v x = 0
      rw [L.support x (by linarith [hx.1, le_abs_self x]), mul_zero]
    change U (trans I m r) = 0
    rw [L.kirchhoff (trans I m r) ⟨hrT.1, hrT.2.le⟩ hpos]
    change sample v 1 (distA (trans I m r)) (r 0) = 0
    unfold sample
    rw [intervalIntegral.integral_congr he]
    simp
  apply h
  rw [tr_wave EventuallyEq.rfl hz]
  simp [divWave, coordD]

private theorem tr_no_source (x y z w t d J ρ : ℝ)
    (hw : w ∈ Set.Icc (100 : ℝ) 101) (ht : w ≤ t) (htc : t ≤ 120)
    (hd : d ≤ 1) (hj : J ≤ 1) (hr : ρ ∈ Set.Icc (0:ℝ) (1/2))
    (incoming : (x+100-d)^2+y^2+z^2 ≤ (w+ρ)^2)
    (outgoing : (20-x-J)^2+y^2+z^2 ≤ (t-w)^2) : x^2+y^2+z^2 < 17^2 := by
  have h : x+100-d ≤ w+ρ := by nlinarith [sq_nonneg y,sq_nonneg z,hw.1,hr.1]
  have hx : x ≤ 5/2 := by linarith [hw.2,hr.2]
  have ht2 : (t-w)^2 ≤ 400 := by nlinarith [hw.1]
  have dx : 33/2 ≤ 20-x-J := by linarith
  have xl : -1 ≤ x := by nlinarith [sq_nonneg y,sq_nonneg z]
  have ht3 : y^2+z^2 ≤ 400-(33/2)^2 := by nlinarith
  nlinarith

/-- Exact receiver transfer from generic two-field forcing support and the
flat radial integral. No receiver-specific propagation premise is used. -/
theorem transfer {I f v Ω : ℝ → ℝ} {a μ ρ : ℝ} {q U : Scalar} {u : Bool → Scalar}
    (L : Inputs I f v Ω a μ ρ q U u) (s : Bool) (t : ℝ) (ht : t ∈ Set.Ioc (0 : ℝ) 120) :
    u s (mark 20 t) = translated I (drift μ s) U (mark 20 t) := by
  obtain ⟨hsm, hdata, hwave⟩ := uniform_pull L
  by_contra hne
  obtain ⟨p, hp0, hpt, hdiff, J, _, hJ, hout⟩ := intrinsicComparison L.pulse
    (show 0 ≤ drift μ s by cases s <;> simp [drift, L.size.1.le]) _ _
    (L.usmooth s) (hsm s) (fun r hr => by
      obtain ⟨hz, hd⟩ := L.data s r hr
      obtain ⟨hw, he⟩ := hdata s r hr
      exact ⟨hz.trans hw.symm, hd.trans he.symm⟩) (mark 20 t) ht hne
  change p 0 < t at hpt
  change J ≤ drift μ s * (I t - I (p 0)) at hJ
  change (20 - p 1 - J)^2 + (0 - p 2)^2 + (0 - p 3)^2 ≤ (t - p 0)^2 at hout
  rw [zero_sub, zero_sub, neg_sq, neg_sq] at hout
  have hp : slab p := ⟨by linarith, by linarith [ht.2]⟩
  rw [L.freeWave s p hp, ne_comm] at hdiff
  obtain ⟨hwhen, hwall⟩ := tr_rim L.pulse hdiff (hwave s p hp)
  have hf := tr_forward L ⟨hp0, hpt.trans_le ht.2⟩ hdiff
  change Real.sqrt ((p 1 - drift μ s * I (p 0) + 100)^2 + p 2^2 + p 3^2) ≤ p 0 + ρ at hf
  rw [sub_add_eq_add_sub] at hf
  obtain ⟨hμ, hmax, hρ, hsmall⟩ := L.size
  have hm : 0 ≤ drift μ s ∧ drift μ s ≤ 1 := by cases s <;> simp [drift, hμ.le, hmax]
  have hI (r : ℝ) : I r ≤ 1 := by
    rcases le_total r 101 with hr | hr
    · exact (L.pulse.mono hr).trans_eq (L.pulse.late 101 le_rfl)
    · exact (L.pulse.late r hr).le
  have hi0 : 0 ≤ I (p 0) := (L.pulse.early 100 le_rfl).symm.le.trans (L.pulse.mono hwhen.1)
  have hd := (mul_le_of_le_one_right hm.1 (hI (p 0))).trans hm.2
  have hj := hJ.trans ((mul_le_of_le_one_right hm.1
    ((sub_le_self _ hi0).trans (hI t))).trans hm.2)
  exact (not_lt_of_ge hwall) ((Real.sqrt_lt' (by norm_num : (0 : ℝ) < 17)).mpr
    (tr_no_source _ _ _ _ _ _ _ _ hwhen hpt.le ht.2 hd hj ⟨hρ.le, by linarith⟩
      (Real.sqrt_le_iff.mp hf).2 hout))


open Filter Topology

/-- The comparison of PDE solutions to these integrals via finite propagation,
and the realization of the pulse by a matter system, are external bridges. -/
theorem co_channel (I f v : ℝ → ℝ) (μ ρ ε : ℝ) (P : Pulse I f)
    (hμ : 0 < μ) (hmax : μ ≤ 1) (hρ : 0 < ρ) (hsmall : ρ < μ / 2)
    (hε : 0 < ε) (hv : Continuous v) (hn : ∀ s : ℝ, 0 ≤ v s)
    (hpos : 0 < v 0) (hsupp : ∀ s : ℝ, ρ ≤ |s| → v s = 0) :
    IsLeast (arrivals I f μ 0) (120 - μ) ∧
    IsLeast (arrivals I f 0 0) 120 ∧
    120 - μ < 120 - μ / 2 ∧ 120 - μ / 2 < 120 - ρ ∧
    (∀ t : ℝ, t ≤ 120 - μ / 2 → t ∉ arrivals I f 0 ρ) ∧
    (∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (R t : ℝ) (x y J : ℝ → ℝ),
      0 ≤ R → Mixed I m R t x y J → 120 - R - m ≤ t) ∧
    (∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (t : ℝ) (x y J : ℝ → ℝ),
      Mixed I m ρ t x y J → t ≤ 120 →
      101 ≤ t ∧ ∀ u ∈ Set.Icc (100 : ℝ) 101, x u ^ 2 + y u ^ 2 < 17^2) ∧
    0 < sample v ε (120 - μ) (120 - μ) ∧
    sample v (-ε) (120 - μ) (120 - μ) < 0 ∧
    (∀ (e t : ℝ), 0 ≤ t → t ≤ 120 - μ / 2 → sample v e 120 t = 0) := by
  have hI (u : ℝ) : 0 ≤ I u ∧ I u ≤ 1 := by
    constructor
    · by_cases h : u ≤ 100
      · rw [P.early u h]
      · exact (P.early 100 le_rfl) ▸ P.mono (le_of_not_ge h)
    · by_cases h : 101 ≤ u
      · rw [P.late u h]
      · exact (P.late 101 le_rfl) ▸ P.mono (le_of_not_ge h)
  have speed (a b X Y : ℝ) (hab : a ≤ b) (h : X^2 + Y^2 ≤ (b-a)^2) : X ≤ b-a := by
    have hs : X^2 ≤ (b-a)^2 := by linarith [sq_nonneg Y]
    exact (le_abs_self X).trans ((sq_le_sq.mp hs).trans_eq (abs_of_nonneg (sub_nonneg.mpr hab)))
  have lead {m R t : ℝ} {x y J : ℝ → ℝ} (hm : m ∈ Set.Icc (0 : ℝ) μ)
      (hr : 0 ≤ R) (H : Mixed I m R t x y J) (u : ℝ) (hu : u ∈ Set.Icc (0 : ℝ) t) :
      x u ≤ -100 + R + u + m := by
    have hs := speed 0 R (x 0 + 100) (y 0) hr (by simpa using H.launch)
    obtain ⟨_, hj, ha⟩ := H.arc 0 u le_rfl hu.1 hu.2
    rw [P.early 0 (by norm_num), sub_zero] at hj
    have hju := hj.trans (mul_le_of_le_one_right hm.1 (hI u).2)
    linarith [speed _ _ _ _ hu.1 ha]
  have bound : ∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (R t : ℝ) (x y J : ℝ → ℝ),
      0 ≤ R → Mixed I m R t x y J → 120 - R - m ≤ t := by
    intro m hm R t x y J hr H
    have hp := lead hm hr H t ⟨H.time, le_rfl⟩
    rw [H.finish.1] at hp
    linarith
  have aperture : ∀ m ∈ Set.Icc (0 : ℝ) μ, ∀ (t : ℝ) (x y J : ℝ → ℝ),
      Mixed I m ρ t x y J → t ≤ 120 →
      101 ≤ t ∧ ∀ u ∈ Set.Icc (100 : ℝ) 101, x u ^ 2 + y u ^ 2 < 17^2 := by
    intro m hm t x y J H ht
    have hlate : 101 ≤ t := by linarith [bound m hm ρ t x y J hρ.le H, hm.2]
    refine ⟨hlate, ?_⟩
    rintro u ⟨hlo, hhi⟩
    have hut := hhi.trans hlate
    have hxu : x u ≤ 5/2 := by
      linarith [lead hm hρ.le H u ⟨by linarith, hut⟩, hm.2]
    obtain ⟨_, hj, ha⟩ := H.arc u t (by linarith) hut le_rfl
    have hj1 : J t - J u ≤ 1 := hj.trans ((mul_le_of_le_one_right hm.1
      (show I t - I u ≤ 1 by linarith [(hI t).2, (hI u).1])).trans (hm.2.trans hmax))
    rw [H.finish.1, H.finish.2, zero_sub, neg_sq] at ha
    have hxl : -1 ≤ x u := by linarith [speed _ _ _ _ hut ha]
    have hx : x u ^2 ≤ (5/2:ℝ)^2 := by nlinarith
    have hy : (33/2:ℝ)^2 ≤ (20 - x u - (J t - J u))^2 := by
      exact pow_le_pow_left₀ (by norm_num) (by linarith) 2
    have hb : (t-u)^2 ≤ (20:ℝ)^2 := pow_le_pow_left₀ (sub_nonneg.mpr hut) (by linarith) 2
    linarith
  have least (m : ℝ) (hm : m ∈ Set.Icc (0 : ℝ) μ) : IsLeast (arrivals I f m 0) (120 - m) := by
    let x : ℝ → ℝ := fun u => -100 + u + m * I u
    have hc := P.smooth.continuous
    have h0 := P.early 0 (by norm_num)
    have hm1 := hm.2.trans hmax
    have H : Mixed I m 0 (120-m) x (fun _ => 0) (fun u => m * I u) := by
      refine ⟨by linarith, ?_, continuousOn_const, (continuous_const.mul hc).continuousOn,
        fun _ _ => le_rfl, ?_, ?_, ?_, ?_, ?_⟩
      · exact ((continuous_const.add continuous_id).add (continuous_const.mul hc)).continuousOn
      · simp only [x, h0]; linarith
      · rw [h0, mul_zero]
      · exact ⟨by unfold x; rw [P.late _ (by linarith)]; ring, rfl⟩
      · intro a b _ hab _
        refine ⟨sub_nonneg.mpr (mul_le_mul_of_nonneg_left (P.mono hab) hm.1),
          le_of_eq (mul_sub _ _ _).symm, le_of_eq ?_⟩
        unfold x; ring
      · intros; ring
    refine ⟨⟨x, fun _ => 0, fun u => m * I u, H, ?_⟩, ?_⟩
    · intro u _
      have hd := ((P.smooth.differentiable (by simp)) u).hasDerivAt.const_mul m
      suffices h : deriv I u = 0 ∨ f (Real.sqrt (x u ^ 2 + (0:ℝ)^2)) = 1 by
        rcases h with h|h
        · simpa [h] using hd
        · rw [h, mul_one]; exact hd
      by_cases he : u < 100
      · left
        have hl : I =ᶠ[𝓝 u] fun _ => 0 := (gt_mem_nhds he).mono fun v hv => P.early v hv.le
        exact hl.deriv_eq.trans (deriv_const u _)
      by_cases hl : 101 < u
      · left
        have hh : I =ᶠ[𝓝 u] fun _ => 1 := (lt_mem_nhds hl).mono fun v hv => P.late v hv.le
        exact hh.deriv_eq.trans (deriv_const u _)
      right
      apply P.core
      refine ⟨Real.sqrt_nonneg _, Real.sqrt_le_iff.mpr ⟨by norm_num, ?_⟩⟩
      have ha : 0 ≤ x u := by unfold x; linarith [mul_nonneg hm.1 (hI u).1]
      have hb : x u ≤ 2 := by unfold x; linarith [mul_le_of_le_one_right hm.1 (hI u).2]
      nlinarith
    · rintro t ⟨X, Y, J, HX, _⟩
      simpa using bound m hm 0 t X Y J le_rfl HX
  have hr : 0 < 120 - μ := by linarith
  have hp : 0 < ∫ s in |(120 - μ) - (120 - μ)|..((120 - μ) + (120 - μ)), s * v s := by
    rw [sub_self, abs_zero]
    have hb := add_pos hr hr
    apply intervalIntegral.integral_pos hb (continuous_id.mul hv).continuousOn
    · exact fun s hs => mul_nonneg hs.1.le (hn s)
    · have hev : ∀ᶠ s in 𝓝[>] (0:ℝ), 0 < v s :=
        (hv.continuousWithinAt.eventually (lt_mem_nhds hpos))
      obtain ⟨s, hs, hs'⟩ := ((show ∀ᶠ s in 𝓝[>] (0:ℝ), s ∈ Set.Ioo 0 _ from Ioo_mem_nhdsGT hb).and hev).exists
      exact ⟨s, ⟨hs.1.le,hs.2.le⟩, mul_pos hs.1 hs'⟩
  refine ⟨least μ ⟨hμ.le, le_rfl⟩, by simpa using least 0 ⟨le_rfl,hμ.le⟩,
    by linarith, by linarith, ?_, bound, aperture, ?_, ?_, ?_⟩
  · rintro t ht ⟨x,y,J,H,_⟩
    linarith [bound 0 ⟨le_rfl,hμ.le⟩ ρ t x y J hρ.le H]
  · exact mul_pos (mul_pos hε (by positivity)) hp
  · exact mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (neg_lt_zero.mpr hε) (by positivity)) hp
  · intro e t ht hmaxT
    have hz : Set.EqOn (fun s : ℝ => s * v s) (fun _ => 0) (Set.uIcc |120 - t| (120 + t)) := by
      rw [abs_of_nonneg (by linarith : 0 ≤ 120 - t), Set.uIcc_of_le (by linarith)]
      intro s hs
      change s * v s = 0
      rw [hsupp s (by linarith [hs.1, le_abs_self s]), mul_zero]
    unfold sample
    rw [intervalIntegral.integral_congr hz]
    simp

theorem co_initial {I f : ℝ → ℝ} (P : Pulse I f) (m : ℝ) (p : Point) (h : p 0 = 0) :
    jordan I f m p = minkShift 0 := by
  have he : I =ᶠ[𝓝 (p 0)] fun _ => 0 :=
    (gt_mem_nhds (show p 0 < 100 by linarith)).mono fun t ht => P.early _ ht.le
  have hd : deriv I (p 0) = 0 := he.deriv_eq.trans (deriv_const _ _)
  simp [jordan, beta, hd]

theorem co_station {I f : ℝ → ℝ} (P : Pulse I f) (m x t : ℝ) (hx : 18 ≤ |x|) :
    jordan I f m (mark x t) = minkShift 0 := by
  have hr : rad (mark x t) = |x| := by simp [rad, mark, Real.sqrt_sq_eq_abs]
  simp [jordan, beta, hr, P.exterior _ hx]

theorem co_radius {I f : ℝ → ℝ} (P : Pulse I f) {μ : ℝ} (hμ : 0 < μ) (hmax : μ ≤ 1)
    (s : Bool) (t : ℝ) :
    distA (mark (20 - drift μ s * I t) t) = 120 - drift μ s * I t ∧
    0 < 120 - drift μ s * I t := by
  have hI : I t ≤ 1 := by
    by_cases h : 101 ≤ t
    · exact (P.late t h).le
    · exact (P.mono (le_of_not_ge h)).trans_eq (P.late 101 le_rfl)
  have ha : 0 < 120 - drift μ s * I t := by
    cases s
    · norm_num [drift]
    · simp only [drift, ite_true]
      linarith [mul_le_of_le_one_right hμ.le hI]
  refine ⟨?_, ha⟩
  have hx : 20 - drift μ s * I t + 100 = 120 - drift μ s * I t := by ring
  simp [distA, mark, Real.sqrt_sq_eq_abs, hx, abs_of_pos ha]

/-- The first conjunct gives all-point finite propagation for every pulse
and nonnegative drift, independently of any mission data or even the
existence of an Inputs instance. The second conjunct is the conditional
3+1 mission. Derive translation, agreement on the specified part of the
slab and non-implication of global agreement. Compute the unshifted Ricci tensor
directly. The single inverse-design law encodes both Ricci branches,
the unsigned selector and probe profiles, and the fixed loading magnitudes
before the two signs are chosen. It does not solve for general Cauchy data.
Neither a signed wave equation, a switched seed equation, Einstein's equation
nor a signed reading is supplied as a hypothesis.
External: existence of smooth unsigned linear profiles satisfying the
specified initial data, equations, seed plateau and flat radial formula;
validity of inverse/density
formulas, the coordinate action interpretation, target
positivity, Bianchi for the remaining material equations, Cauchy extension,
physical geodesic clock calibration and comparison of arbitrary altered
developments. The formal result does not certify a complete four-dimensional
history, global stability, or a physical detector. -/
theorem one :
    (∀ (J g : ℝ → ℝ) (m : ℝ), Pulse J g → 0 ≤ m → Comparison J g m) ∧
    ∀ (I f v Ω : ℝ → ℝ) (a μ ρ h ε : ℝ) (q U : Scalar) (u : Bool → Scalar)
      (L : Inputs I f v Ω a μ ρ q U u) (hh : 0 < h) (hε : 0 < ε),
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
  refine ⟨fun _ _ _ h hm => intrinsicComparison h hm, ?_⟩
  intro I f v Ω a μ ρ h ε q U u L hh hε
  obtain ⟨hsm, hdata, hwave⟩ := uniform_pull L
  refine ⟨hsm, hdata, hwave, local_common L, global_counter L, ?_⟩
  refine ⟨fun p hp => base_actual L.positive L.affine p hp, ?_⟩
  obtain ⟨hμ, hmax, hρ, hsmall⟩ := L.size
  obtain ⟨hon, hoff, hgap, hmargin, hno, hbound, hap, hp, hn, hz⟩ :=
    co_channel I f v μ ρ ε L.pulse hμ hmax hρ hsmall hε L.packet.continuous
      L.nonneg L.center L.support
  have initialProbe (s σ : Bool) (p : Point) (h0 : p 0 = 0) :
      coordD 0 (probe u ε s σ) p = (sgn σ * ε) * v (distA p) := by
    unfold probe
    rw [ld_scale, (L.data s p h0).2]
  have reading : ∀ s σ : Bool, ∀ t ∈ Set.Ioc (0 : ℝ) 120,
      probe u ε s σ (mark 20 t) = sample v (sgn σ * ε) (120 - drift μ s * I t) t := by
    intro s σ t ht
    obtain ⟨hr, hrpos⟩ := co_radius L.pulse hμ hmax s t
    have hd : 0 < distA (mark (20 - drift μ s * I t) t) := hr.symm ▸ hrpos
    have hU := L.kirchhoff (mark (20 - drift μ s * I t) t) ht hd
    rw [hr] at hU
    unfold probe
    rw [transfer L s t ht]
    change (sgn σ * ε) * U (mark (20 - drift μ s * I t) t) = _
    rw [hU]
    change (sgn σ * ε) * sample v 1 (120 - drift μ s * I t) t = _
    unfold sample
    ring
  have first (σ : Bool) :
      probe u ε true σ (mark 20 (120 - μ)) = sample v (sgn σ * ε) (120 - μ) (120 - μ) := by
    rw [reading true σ _ ⟨by linarith, by linarith⟩, L.pulse.late _ (by linarith)]
    simp [drift]
  refine ⟨loaded_all L h ε, ?_, ?_, ?_, ?_, hon, hoff, hgap, hmargin, hno, hbound, hap,
    reading, ?_, ?_, ?_⟩
  · intro s σ p h0
    refine ⟨?_, ?_, ld_scale _ _ _ _, initialProbe s σ p h0, ?_, ?_,
      co_initial L.pulse _ p h0⟩
    · simp [selector, L.qzero p h0]
    · simp [probe, (L.data s p h0).1]
    · intro hseed
      unfold selector
      rw [ld_scale, L.seed p h0 hseed, mul_zero]
    · intro hs
      rw [initialProbe s σ p h0, L.support _ (hs.trans (le_abs_self _)), mul_zero]
  · obtain ⟨p, h0, hact⟩ := L.active
    refine ⟨p, h0, ?_, ?_⟩
    · unfold selector
      rw [ld_scale]
      simpa [sgn] using mul_pos hh (sq_pos_of_ne_zero hact)
    · unfold selector
      rw [ld_scale, ld_scale]
      simp only [sgn, ite_true, Bool.false_eq_true, ite_false, one_mul, neg_mul]
      exact fun hx => hact (by linarith)
  · intro s
    rw [initialProbe s false _ rfl, initialProbe s true _ rfl]
    have hA : distA (mark (-100) 0) = 0 := by norm_num [distA, mark]
    rw [hA]
    simpa [sgn] using And.intro (mul_neg_of_neg_of_pos (neg_lt_zero.mpr hε) L.center)
      (mul_pos hε L.center)
  · intro s t
    exact ⟨co_station L.pulse _ _ _ (by norm_num), co_station L.pulse _ _ _ (by norm_num)⟩
  · rw [first]
    simpa [sgn] using hp
  · rw [first]
    simpa [sgn] using hn
  · intro σ t ht htime
    rcases ht.eq_or_lt with he | hlt
    · subst t
      simp [probe, (L.data false (mark 20 0) rfl).1]
    · rw [reading false σ t ⟨hlt, by linarith⟩]
      simpa [drift] using hz (sgn σ * ε) t ht htime


end
end Mission
