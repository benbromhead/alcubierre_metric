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


open scoped ContDiff
namespace Mission
noncomputable section
open Filter Topology
namespace PulseFlat
open Filter Set MeasureTheory
open scoped Topology
set_option maxHeartbeats 1200000
set_option linter.unusedSimpArgs false

abbrev P := ℝ × ℝ

theorem smoothInt {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {F : P × ℝ → E} (h : ContDiff ℝ ∞ F) (a b : ℝ) :
    ContDiff ℝ ∞ (fun x : P => ∫ s in a..b, F (x,s)) := by
  apply contDiff_infty.mpr
  intro n
  induction n using Nat.strong_induction_on generalizing E with
  | h n ih =>
    let D := fun p : P × ℝ => (fderiv ℝ F p).comp (ContinuousLinearMap.inl ℝ P ℝ)
    have hd : ContDiff ℝ ∞ D :=
      (contDiff_infty_iff_fderiv.mp h).2.clm_comp contDiff_const
    have der : ∀ x : P, HasFDerivAt (fun p => ∫ s in a..b, F (p,s)) (∫ s in a..b, D (x,s)) x := by
      intro x
      obtain ⟨C,hC⟩ := ((isCompact_closedBall x 1).prod (isCompact_uIcc (a:=a) (b:=b))).exists_bound_of_continuousOn hd.continuous.continuousOn
      have c : ∀ y : P, Continuous (fun s : ℝ => F (y,s)) := fun y => h.continuous.comp (continuous_const.prodMk continuous_id)
      apply hasFDerivAt_integral_of_dominated_of_fderiv_le'' (F := fun p s => F (p,s))
        (F' := fun p s => D (p,s)) (bound := fun _ => C) (Metric.closedBall_mem_nhds x zero_lt_one)
      · exact Eventually.of_forall fun y => (c y).aestronglyMeasurable
      · exact (c x).intervalIntegrable a b
      · exact (hd.continuous.comp (continuous_const.prodMk continuous_id)).aestronglyMeasurable
      · filter_upwards [ae_restrict_mem measurableSet_uIoc] with t ht y hy using hC (y,t) ⟨hy, uIoc_subset_uIcc ht⟩
      · exact intervalIntegrable_const
      · exact Eventually.of_forall fun t y _ => ((h.differentiable (by simp) (y,t)).hasFDerivAt.comp y
          ((hasFDerivAt_id y).prodMk (hasFDerivAt_const t y)))
    cases n with
    | zero => simpa [contDiff_zero] using (show Continuous (fun x : P => ∫ s in a..b, F (x,s)) from
        continuous_iff_continuousAt.mpr fun x => (der x).continuousAt)
    | succ k =>
      rw [Nat.cast_succ, contDiff_succ_iff_hasFDerivAt]
      exact ⟨_, ih k (by omega) hd, der⟩

variable {K : P → ℝ}

def T (K : P → ℝ) (p : P) := fderiv ℝ K p (1,0)
def R (K : P → ℝ) (p : P) := fderiv ℝ K p (0,1)
def D (K : P → ℝ) (p : P) := ∫ s in (0:ℝ)..1, R (R K) (p.1,s*p.2)
def Sym (K : P → ℝ) := ∀ t r : ℝ, K (t,-r) = K (t,r)

theorem smT (h : ContDiff ℝ ∞ K) : ContDiff ℝ ∞ (T K) :=
  (contDiff_infty_iff_fderiv.mp h).2.clm_apply contDiff_const
theorem smR (h : ContDiff ℝ ∞ K) : ContDiff ℝ ∞ (R K) :=
  (contDiff_infty_iff_fderiv.mp h).2.clm_apply contDiff_const
theorem smD (h : ContDiff ℝ ∞ K) : ContDiff ℝ ∞ (D K) :=
  smoothInt (F := fun z => R (R K) (z.1.1,z.2*z.1.2)) ((smR (smR h)).comp (by fun_prop)) _ _

theorem derT (h : ContDiff ℝ ∞ K) (t r : ℝ) : HasDerivAt (fun x => K (x,r)) (T K (t,r)) t :=
  ((h.differentiable (by simp) (t,r)).hasFDerivAt.comp_hasDerivAt t
    ((hasDerivAt_id' t).prodMk (hasDerivAt_const t r)))
theorem derR (h : ContDiff ℝ ∞ K) (t r : ℝ) : HasDerivAt (fun x => K (t,x)) (R K (t,r)) r :=
  ((h.differentiable (by simp) (t,r)).hasFDerivAt.comp_hasDerivAt r
    ((hasDerivAt_const r t).prodMk (hasDerivAt_id' r)))

theorem symT (h : ContDiff ℝ ∞ K) (e : Sym K) : Sym (T K) := by
  intro t r
  rw [← (derT h t (-r)).deriv, ← (derT h t r).deriv, show (fun x => K (x,-r)) = fun x => K (x,r) from funext fun x => e x r]

theorem oddR (h : ContDiff ℝ ∞ K) (e : Sym K) (t r : ℝ) : R K (t,-r) = -R K (t,r) := by
  have d : HasDerivAt (fun x => K (t,-x)) (R K (t,-r) * -1) r :=
    (derR h t (-r)).comp r (hasDerivAt_id' r).neg
  rw [show (fun x => K (t,-x)) = fun x => K (t,x) from funext (e t)] at d
  linarith [d.unique (derR h t r)]

theorem R_eq (h : ContDiff ℝ ∞ K) (e : Sym K) (t r : ℝ) : R K (t,r) = D K (t,r) * r := by
  have d : ∀ s : ℝ, HasDerivAt (fun u => R K (t,u*r)) (R (R K) (t,s*r)*r) s := by
    intro s
    simpa only [one_mul, Function.comp_def] using (derR (smR h) t (s*r)).comp s ((hasDerivAt_id' s).mul_const r)
  have z := oddR h e t 0
  rw [neg_zero] at z
  unfold D
  rw [← intervalIntegral.integral_mul_const, intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => d x)
    ((show Continuous (fun s : ℝ => R (R K) (t,s*r)*r) from ((smR (smR h)).continuous.comp (by fun_prop)).mul continuous_const).intervalIntegrable _ _)]
  simp only [one_mul, zero_mul]
  linarith

theorem symD (h : ContDiff ℝ ∞ K) (e : Sym K) : Sym (D K) := by
  intro t r
  by_cases hr : r = 0
  · simp [hr]
  apply mul_right_cancel₀ hr
  rw [← R_eq h e t r]
  have z := R_eq h e t (-r)
  rw [oddR h e] at z
  linarith

def Q (p : Point) := (p 1 + 100)^2 + p 2 ^ 2 + p 3 ^ 2
def J (p : Point) : P := (p 0, distA p)
def π' (i : Ix) : Point →L[ℝ] ℝ := ContinuousLinearMap.proj i
def B (p : Point) : Point →L[ℝ] ℝ := (p 1 + 100) • π' 1 + p 2 • π' 2 + p 3 • π' 3

theorem B_apply (p y : Point) : B p y = (p 1 + 100)*y 1 + p 2*y 2 + p 3*y 3 := rfl
theorem Qsq (p : Point) : distA p ^ 2 = Q p := Real.sq_sqrt (by positivity)
theorem dQ (p : Point) : HasFDerivAt Q ((2:ℝ) • B p) p := by
  have a : ∀ i, HasFDerivAt (fun w : Point => w i) (π' i) p := fun i => hasFDerivAt_apply i p
  have d := ((((a 1).add_const (100:ℝ)).pow 2).add
    ((a 2).pow 2)).add ((a 3).pow 2)
  convert d using 1
  · rfl
  ext y
  simp [B,π',nsmul_eq_mul]
  ring

theorem cJ : Continuous J := by unfold J distA; fun_prop

theorem Jbound (p : Point) (hp : distA p = 0) :
    (fun y => J y - J p) =O[𝓝 p] (fun y => y-p) := by
  have q := Qsq p
  unfold Q at q
  rw [hp] at q
  have x : p 1 + 100 = 0 := by nlinarith [sq_nonneg (p 2), sq_nonneg (p 3)]
  have y : p 2 = 0 := by nlinarith [sq_nonneg (p 1 + 100), sq_nonneg (p 3)]
  have z : p 3 = 0 := by nlinarith [sq_nonneg (p 1 + 100), sq_nonneg (p 2)]
  refine Asymptotics.isBigO_iff.mpr ⟨2, Eventually.of_forall fun w => ?_⟩
  simp only [J, Prod.norm_def, Prod.fst_sub, Prod.snd_sub, hp, sub_zero]
  refine max_le ((norm_le_pi_norm (w-p) 0).trans ?_) ?_
  · linarith [norm_nonneg (w-p)]
  rw [Real.norm_eq_abs, abs_of_nonneg (show 0 ≤ distA w from Real.sqrt_nonneg _)]
  have u : ∀ i, (w i - p i)^2 ≤ ‖w-p‖^2 := fun i => by
    simpa only [Real.norm_eq_abs, sq_abs,Pi.sub_apply] using pow_le_pow_left₀ (norm_nonneg _) (norm_le_pi_norm (w-p) i) 2
  have u1 := u 1; have u2 := u 2; have u3 := u 3
  rw [show p 1 = -100 by linarith, sub_neg_eq_add] at u1
  rw [y, sub_zero] at u2
  rw [z, sub_zero] at u3
  have v := Qsq w
  unfold Q at v
  nlinarith [norm_nonneg (w-p)]

theorem splitD (h : ContDiff ℝ ∞ K) (e : Sym K) (p : P) (u : P) :
    fderiv ℝ K p u = T K p * u.1 + D K p * p.2 * u.2 := by
  have a : u = u.1 • ((1,0) : P) + u.2 • ((0,1) : P) := by ext <;> simp
  conv => lhs; rw [a, map_add, map_smul, map_smul]
  rw [← R_eq h e p.1 p.2]
  unfold T R
  simp only [smul_eq_mul]; ring

theorem liftDer (h : ContDiff ℝ ∞ K) (e : Sym K) (p : Point) :
    HasFDerivAt (K ∘ J) (T K (J p) • π' 0 + D K (J p) • B p) p := by
  have d := (h.differentiable (by simp) (J p)).hasFDerivAt
  by_cases hp : distA p = 0
  · have m : IsLocalMin Q p := Eventually.of_forall fun w => by
      change Q p ≤ Q w
      rw [← Qsq, ← Qsq, hp]; nlinarith [sq_nonneg (distA w)]
    have b : B p = 0 := by
      have z := m.fderiv_eq_zero
      rw [(dQ p).fderiv, smul_eq_zero] at z
      exact z.resolve_left (by norm_num)
    rw [b, smul_zero, add_zero, hasFDerivAt_iff_isLittleO]
    have d' := ((hasFDerivAt_iff_isLittleO.mp d).comp_tendsto (cJ.tendsto p)).trans_isBigO (Jbound p hp)
    simpa only [Function.comp_def, splitD h e, J, hp, mul_zero, zero_mul, add_zero,
      smul_apply,smul_eq_mul,π',ContinuousLinearMap.proj_apply,Prod.fst_sub,Pi.sub_apply] using d'
  · have q : Q p ≠ 0 := by rw [← Qsq]; exact pow_ne_zero _ hp
    have j := (hasFDerivAt_apply (0 : Ix) p).prodMk ((dQ p).sqrt q)
    convert d.comp p j using 1
    ext y
    rw [ContinuousLinearMap.comp_apply, splitD h e]
    simp only [J, ContinuousLinearMap.prod_apply, add_apply, smul_apply,
      smul_eq_mul,π',ContinuousLinearMap.proj_apply]
    change _ = _ + D K (p 0,distA p) * distA p * (1 / (2 * distA p) * (2 * B p y))
    field_simp

theorem liftSmooth (h : ContDiff ℝ ∞ K) (e : Sym K) : ContDiff ℝ ∞ (K ∘ J) := by
  apply contDiff_infty.mpr
  intro n
  induction n generalizing K with
  | zero => simpa [contDiff_zero] using h.continuous.comp cJ
  | succ n ih =>
    rw [Nat.cast_succ, contDiff_succ_iff_hasFDerivAt]
    refine ⟨_, ?_, liftDer h e⟩
    exact ((ih (smT h) (symT h e)).smul contDiff_const).add
      ((ih (smD h) (symD h e)).smul (show ContDiff ℝ (n : ℕ∞ω) B by unfold B; fun_prop))

def vec (i : Ix) : Point := Pi.single i (1 : ℝ)

theorem lineD (h : ContDiff ℝ ∞ K) (e : Sym K) (p : Point) (i : Ix) :
    HasDerivAt (fun x : ℝ => (K ∘ J) (p + x • vec i))
      (T K (J p) * vec i 0 + D K (J p) * B p (vec i)) 0 := by
  have d : HasDerivAt (fun x : ℝ => p + x • vec i) (vec i) 0 := by
    simpa using ((hasDerivAt_id' (0:ℝ)).smul_const (vec i)).const_add p
  have d' : HasFDerivAt (K ∘ J) (T K (J p) • π' 0 + D K (J p) • B p) (p + (0:ℝ) • vec i) := by
    simpa using liftDer h e p
  exact d'.comp_hasDerivAt 0 d

theorem coordLift (h : ContDiff ℝ ∞ K) (e : Sym K) (p : Point) (i : Ix) :
    coordD i (K ∘ J) p = T K (J p) * vec i 0 + D K (J p) * B p (vec i) :=
  (lineD h e p i).deriv

theorem coordT (h : ContDiff ℝ ∞ K) (e : Sym K) : coordD 0 (K ∘ J) = T K ∘ J := by
  funext p
  simp [coordLift h e, vec, B_apply, Pi.single_apply]

theorem coordX (h : ContDiff ℝ ∞ K) (e : Sym K) (p : Point) (i : Ix) (hi : i ≠ 0) :
    coordD i (coordD i (K ∘ J)) p = D (D K) (J p) * (B p (vec i))^2 + D K (J p) := by
  have a : ∀ x : ℝ, B (p + x • vec i) (vec i) = B p (vec i) + x := by
    intro x
    fin_cases i <;> simp_all [vec, B_apply, Pi.single_apply]
    ring
  have b : vec i 0 = 0 := by simp [vec,Pi.single_apply, Ne.symm hi]
  have d := (lineD (smD h) (symD h e) p i).mul ((hasDerivAt_id' (0:ℝ)).const_add (B p (vec i)))
  change deriv (fun x : ℝ => coordD i (K ∘ J) (p + x • vec i)) 0 = _
  simp only [coordLift h e, b, mul_zero, zero_add, a]
  simpa [Pi.mul_def, Function.comp_def, b, pow_two, mul_assoc] using d.deriv

theorem liftedPDE (h : ContDiff ℝ ∞ K) (e : Sym K) (p : Point) :
    divWave (fun _ => minkShift 0) (K ∘ J) p =
      -T (T K) (J p) + 3 * D K (J p) + D (D K) (J p) * (distA p)^2 := by
  have m : coordD 0 (fun y => -coordD 0 (K ∘ J) y) p = -coordD 0 (coordD 0 (K ∘ J)) p := by
    simp [coordD,deriv.neg]
  simp [divWave, minkShift, Fin.sum_univ_succ]
  rw [m, coordT h e, coordT (smT h) (symT h e),
    coordX h e p 1 (by decide), coordX h e p 2 (by decide), coordX h e p 3 (by decide), Qsq]
  simp [B_apply,vec,Pi.single_apply,Q]
  ring

variable {v : ℝ → ℝ}

def A (v : ℝ → ℝ) (x : ℝ) := x * v |x|
def F (v : ℝ → ℝ) (x : ℝ) := ∫ u in (0:ℝ)..x, A v u
def H (v : ℝ → ℝ) (p : P) := (∫ s in (-1:ℝ)..1, A v (p.1+s*p.2)) / 2

theorem smEven (h : ContDiff ℝ ∞ (fun p => v (distA p))) : ContDiff ℝ ∞ (fun x => v |x|) := by
  have a : ContDiff ℝ ∞ (fun x : ℝ => mark (x-100) 0) := by unfold mark; apply contDiff_pi.mpr; intro i; fin_cases i <;> simp <;> fun_prop
  have s := h.comp a
  simp [Function.comp_def, mark, distA, Real.sqrt_sq_eq_abs] at s
  exact s

theorem smA (h : ContDiff ℝ ∞ (fun p => v (distA p))) : ContDiff ℝ ∞ (A v) :=
  contDiff_id.mul (smEven h)

theorem smH (h : ContDiff ℝ ∞ (A v)) : ContDiff ℝ ∞ (H v) :=
  (smoothInt (F := fun z => A v (z.1.1+z.2*z.1.2)) (h.comp (by fun_prop)) (-1) 1).div_const 2

theorem oddA (v : ℝ → ℝ) (x : ℝ) : A v (-x) = -A v x := by simp [A]

theorem evenF (v : ℝ → ℝ) (x : ℝ) : F v (-x) = F v x := by
  have s := intervalIntegral.integral_comp_neg (a:=0) (b:=x) (A v)
  simp only [neg_zero,oddA,intervalIntegral.integral_neg] at s
  unfold F
  rw [intervalIntegral.integral_symm, ← s, neg_neg]

theorem derF (h : ContDiff ℝ ∞ (A v)) (x : ℝ) : HasDerivAt (F v) (A v x) x :=
  intervalIntegral.integral_hasDerivAt_right (h.continuous.intervalIntegrable _ _)
    h.continuous.stronglyMeasurable.stronglyMeasurableAtFilter h.continuous.continuousAt

theorem H_eq (h : ContDiff ℝ ∞ (A v)) (t r : ℝ) :
    2 * H v (t,r) * r = F v (t+r) - F v (t-r) := by
  have d : ∀ s : ℝ, HasDerivAt (fun u => F v (t+u*r)) (A v (t+s*r)*r) s := by
    intro s
    simpa only [Function.comp_def,one_mul] using
      (derF h (t+s*r)).comp s (((hasDerivAt_id' s).mul_const r).const_add t)
  have c : Continuous (fun s : ℝ => A v (t+s*r)*r) := (h.continuous.comp (by fun_prop)).mul continuous_const
  have a := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := -1) (b:=1) (fun x _ => d x) (c.intervalIntegrable _ _)
  rw [intervalIntegral.integral_mul_const, one_mul, neg_one_mul, ← sub_eq_add_neg] at a
  unfold H
  dsimp only
  linarith

theorem symH (h : ContDiff ℝ ∞ (A v)) : Sym (H v) := by
  intro t r
  by_cases hr : r = 0
  · simp [hr]
  apply mul_right_cancel₀ hr
  have b := H_eq h t (-r)
  rw [sub_neg_eq_add, ← sub_eq_add_neg] at b
  linarith [H_eq h t r]

theorem T_eq (h : ContDiff ℝ ∞ (A v)) (t r : ℝ) :
    2 * T (H v) (t,r) * r = A v (t+r) - A v (t-r) := by
  have a := ((derT (smH h) t r).const_mul 2).mul_const r
  have b := ((derF h (t+r)).comp t ((hasDerivAt_id' t).add_const r)).sub
    ((derF h (t-r)).comp t ((hasDerivAt_id' t).sub_const r))
  simp only [Pi.mul_def, H_eq h] at a
  simpa using a.unique b

theorem R_formula (h : ContDiff ℝ ∞ (A v)) (t r : ℝ) :
    2 * R (H v) (t,r) * r + 2 * H v (t,r) = A v (t+r) + A v (t-r) := by
  have a := ((derR (smH h) t r).const_mul 2).mul (hasDerivAt_id' r)
  have b := ((derF h (t+r)).comp r ((hasDerivAt_id' r).const_add t)).sub
    ((derF h (t-r)).comp r ((hasDerivAt_id' r).const_sub t))
  simp only [Pi.mul_def, H_eq h] at a
  simpa using a.unique b

theorem planeWave (h : ContDiff ℝ ∞ (A v)) (t r : ℝ) :
    2 * T (T (H v)) (t,r) * r = 2 * R (R (H v)) (t,r) * r + 4 * R (H v) (t,r) := by
  have d : ∀ x : ℝ, HasDerivAt (A v) (deriv (A v) x) x := fun x =>
    (h.differentiable (by simp) x).hasDerivAt
  have a := ((derT (smT (smH h)) t r).const_mul 2).mul_const r
  have b := ((d (t+r)).comp t ((hasDerivAt_id' t).add_const r)).sub
    ((d (t-r)).comp t ((hasDerivAt_id' t).sub_const r))
  have c := (((derR (smR (smH h)) t r).const_mul 2).mul (hasDerivAt_id' r)).add
    ((derR (smH h) t r).const_mul 2)
  have g := ((d (t+r)).comp r ((hasDerivAt_id' r).const_add t)).add
    ((d (t-r)).comp r ((hasDerivAt_id' r).const_sub t))
  simp only [T_eq h] at a
  simp only [Pi.mul_def,Pi.add_def,R_formula h] at c
  linarith [a.unique b,c.unique g]

theorem radialPDE (h : ContDiff ℝ ∞ (A v)) (t r : ℝ) :
    T (T (H v)) (t,r) = 3 * D (H v) (t,r) + D (D (H v)) (t,r) * r^2 := by
  have k := smH h
  have e := symH h
  have l : Continuous (fun s : ℝ => T (T (H v)) (t,s)) := (smT (smT k)).continuous.comp (by fun_prop)
  have a : Continuous (fun s : ℝ => D (H v) (t,s)) := (smD k).continuous.comp (by fun_prop)
  have b : Continuous (fun s : ℝ => D (D (H v)) (t,s)) := (smD (smD k)).continuous.comp (by fun_prop)
  refine congrFun (Continuous.ext_on (dense_compl_singleton (0:ℝ)) l (((continuous_const (y := (3:ℝ))).mul a).add (b.mul (continuous_id'.pow 2))) ?_) r
  intro s hs
  have hs' : s ≠ 0 := hs
  have d := (derR (smD k) t s).mul (hasDerivAt_id' s)
  simp only [Pi.mul_def,← R_eq k e] at d
  have z := (derR (smR k) t s).unique d
  rw [R_eq (smD k) (symD k e)] at z
  have w := planeWave h t s
  rw [z, R_eq k e] at w
  change T (T (H v)) (t,s) = 3 * D (H v) (t,s) + D (D (H v)) (t,s) * s^2
  apply mul_right_cancel₀ hs'
  linarith

theorem init (h : ContDiff ℝ ∞ (fun p => v (distA p))) (r : ℝ) :
    H v (0,r) = 0 ∧ T (H v) (0,r) = v |r| := by
  have h' := smA h
  have k := smH h'
  have c : Continuous (fun s : ℝ => H v (0,s)) := k.continuous.comp (by fun_prop)
  have d : Continuous (fun s : ℝ => T (H v) (0,s)) := (smT k).continuous.comp (by fun_prop)
  constructor
  · refine congrFun (Continuous.ext_on (dense_compl_singleton (0:ℝ)) c (continuous_const (y := (0:ℝ))) ?_) r
    intro s hs
    apply mul_right_cancel₀ (show s ≠ 0 from hs)
    have a := H_eq h' 0 s
    simp only [zero_add,zero_sub,evenF] at a
    linarith
  · refine congrFun (Continuous.ext_on (dense_compl_singleton (0:ℝ)) d (smEven h).continuous ?_) r
    intro s hs
    apply mul_right_cancel₀ (show s ≠ 0 from hs)
    have a := T_eq h' 0 s
    simp only [zero_add,zero_sub,oddA,A,abs_neg] at a
    linarith

theorem H_sample (h : ContDiff ℝ ∞ (A v)) {t r : ℝ} (ht : 0 < t) (hr : 0 < r) :
    H v (t,r) = sample v 1 r t := by
  have b : F v |r-t| = F v (t-r) := by
    rw [abs_sub_comm]
    rcases le_total 0 (t-r) with h | h
    · rw [abs_of_nonneg h]
    · rw [abs_of_nonpos h,evenF]
  have c := intervalIntegral.integral_add_adjacent_intervals (μ := volume) (h.continuous.intervalIntegrable 0 |r-t|)
    (h.continuous.intervalIntegrable |r-t| (r+t))
  change F v |r-t| + (∫ s in |r-t|..r+t, A v s) = F v (r+t) at c
  have e : (∫ s in |r-t|..r+t, s*v s) = (∫ s in |r-t|..r+t, A v s) := by
    apply intervalIntegral.integral_congr
    intro s hs
    have hn : 0 ≤ s := by rcases mem_uIcc.mp hs with k|k <;> linarith [abs_nonneg (r-t)]
    simp [A,abs_of_nonneg hn]
  rw [b,add_comm r t] at c
  unfold sample
  rw [e,add_comm r t]
  field_simp
  linarith [H_eq h t r]

def U (v : ℝ → ℝ) : Scalar := H v ∘ J

theorem flat (h : ContDiff ℝ ∞ (fun p => v (distA p))) :
    ContDiff ℝ ∞ (U v) ∧
    (∀ p : Point, p 0 = 0 → U v p = 0 ∧ coordD 0 (U v) p = v (distA p)) ∧
    (∀ p : Point, divWave (fun _ => minkShift 0) (U v) p = 0) ∧
    (∀ p : Point, 0 < p 0 → 0 < distA p → U v p = sample v 1 (distA p) (p 0)) := by
  have a := smA h
  have k := smH a
  have e := symH a
  refine ⟨liftSmooth k e, ?_, ?_, fun p ht hr => H_sample a ht hr⟩
  · intro p hp
    unfold U
    rw [coordT k e]
    simpa only [Function.comp_apply,J,hp,abs_of_nonneg (show 0 ≤ distA p from Real.sqrt_nonneg _)] using init h (distA p)
  · intro p
    rw [U,liftedPDE k e]
    unfold J
    rw [radialPDE a]
    ring

def packet (ρ x : ℝ) := expNegInvGlue (1 - x^2 / ρ^2)

theorem packet_ok {ρ : ℝ} (hρ : 0 < ρ) :
    ContDiff ℝ ∞ (packet ρ) ∧
    (∀ r, 0 ≤ packet ρ r) ∧ 0 < packet ρ 0 ∧ (∀ r, ρ ≤ |r| → packet ρ r = 0) ∧
    ContDiff ℝ ∞ (fun p => packet ρ (distA p)) := by
  refine ⟨expNegInvGlue.contDiff.comp (show ContDiff ℝ ∞ (fun x : ℝ => 1 - x^2 / ρ^2) by fun_prop),
    fun r => expNegInvGlue.nonneg _, expNegInvGlue.pos_of_pos (by simp), ?_, ?_⟩
  · intro r hr
    apply expNegInvGlue.zero_of_nonpos
    exact sub_nonpos.mpr ((one_le_div (by positivity : 0 < ρ^2)).mpr (by simpa using pow_le_pow_left₀ hρ.le hr 2))
  · simp only [packet, Qsq]
    exact expNegInvGlue.contDiff.comp (show ContDiff ℝ ∞ (fun p => 1 - Q p / ρ^2) by unfold Q; fun_prop)

theorem flatInputs {ρ : ℝ} (hρ : 0 < ρ) (I f : ℝ → ℝ) :
    let v := packet ρ
    let z := U v
    ContDiff ℝ ∞ v ∧ (∀ r, 0 ≤ v r) ∧ 0 < v 0 ∧ (∀ r, ρ ≤ |r| → v r = 0) ∧
    ContDiff ℝ ∞ (fun p => v (distA p)) ∧
    ContDiff ℝ ∞ z ∧
    (∀ p : Point, p 0 = 0 → z p = 0 ∧ coordD 0 z p = v (distA p)) ∧
    (∀ p, slab p → divWave (fun _ => minkShift 0) z p = 0) ∧
    (∀ p : Point, p 0 ∈ Set.Ioc (0 : ℝ) 120 → 0 < distA p → z p = sample v 1 (distA p) (p 0)) ∧
    (∀ p, slab p → divWave (jInv I f 0) z p = 0) := by
  obtain ⟨s,n,c,l,g⟩ := packet_ok hρ
  obtain ⟨d,w,m,k⟩ := flat g
  refine ⟨s,n,c,l,g,d,w,fun p _ => m p,fun p ht => k p ht.1,?_⟩
  have e : jInv I f 0 = fun _ => minkShift 0 := by
    funext p
    simp [jInv,beta,minkShift]
  rw [e]
  exact fun p _ => m p

def atTime (t : ℝ) (x : Fin 3 → ℝ) : Point := ![t,x 0,x 1,x 2]

theorem spacePacket {ρ : ℝ} (hρ : 0 < ρ) (t : ℝ) :
    ContDiff ℝ ∞ (fun x => packet ρ (distA (atTime t x))) ∧
    HasCompactSupport (fun x => packet ρ (distA (atTime t x))) := by
  obtain ⟨_,_,_,s,g⟩ := packet_ok hρ
  constructor
  · have a : ContDiff ℝ ∞ (atTime t) := by
      apply contDiff_pi.mpr
      intro i
      fin_cases i <;> simp [atTime] <;> fun_prop
    exact g.comp a
  · apply HasCompactSupport.intro (isCompact_closedBall (![-100,0,0] : Fin 3 → ℝ) ρ)
    intro x hx
    apply s
    by_contra! hr
    apply hx
    rw [Metric.mem_closedBall, dist_eq_norm, pi_norm_le_iff_of_nonneg hρ.le]
    have z := pow_le_pow_left₀ (abs_nonneg _) hr.le 2
    rw [sq_abs, Qsq] at z
    simp [Q,atTime] at z
    intro i
    rw [Real.norm_eq_abs]
    apply abs_le_of_sq_le_sq _ hρ.le
    fin_cases i <;> simp <;> nlinarith [sq_nonneg (x 0 + 100), sq_nonneg (x 1), sq_nonneg (x 2)]


end PulseFlat
end
end Mission


open scoped ContDiff
namespace Mission
noncomputable section
open Filter Topology
namespace PulseSeed
open Filter Set MeasureTheory Real
open scoped Topology
set_option maxHeartbeats 1200000
set_option linter.unusedSimpArgs false

variable {P : Type} [NormedAddCommGroup P] [NormedSpace ℝ P] [FiniteDimensional ℝ P]

def d (f : P → ℝ) (u x : P) := fderiv ℝ f x u

omit [FiniteDimensional ℝ P] in
theorem sd {f : P → ℝ} (h : ContDiff ℝ ∞ f) (u : P) : ContDiff ℝ ∞ (d f u) :=
  (contDiff_infty_iff_fderiv.mp h).2.clm_apply contDiff_const

def it (a b : ℝ) (f : P × ℝ → ℝ) (x : P) := ∫ s in a..b, f (x,s)

theorem integralDeriv {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {F : P × ℝ → E} (h : ContDiff ℝ ∞ F) (a b : ℝ) :
    ∀ x : P, HasFDerivAt (fun p => ∫ s in a..b, F (p,s))
      (∫ s in a..b, (fderiv ℝ F (x,s)).comp (ContinuousLinearMap.inl ℝ P ℝ)) x := by
    let D := fun p : P × ℝ => (fderiv ℝ F p).comp (ContinuousLinearMap.inl ℝ P ℝ)
    have hd : ContDiff ℝ ∞ D :=
      (contDiff_infty_iff_fderiv.mp h).2.clm_comp contDiff_const
    have der : ∀ x : P, HasFDerivAt (fun p => ∫ s in a..b, F (p,s)) (∫ s in a..b, D (x,s)) x := by
      intro x
      obtain ⟨C,hC⟩ := ((isCompact_closedBall x 1).prod (isCompact_uIcc (a:=a) (b:=b))).exists_bound_of_continuousOn hd.continuous.continuousOn
      have c : ∀ y : P, Continuous (fun s : ℝ => F (y,s)) := fun y => h.continuous.comp (continuous_const.prodMk continuous_id)
      apply hasFDerivAt_integral_of_dominated_of_fderiv_le'' (F := fun p s => F (p,s))
        (F' := fun p s => D (p,s)) (bound := fun _ => C) (Metric.closedBall_mem_nhds x zero_lt_one)
      · exact Eventually.of_forall fun y => (c y).aestronglyMeasurable
      · exact (c x).intervalIntegrable a b
      · exact (hd.continuous.comp (continuous_const.prodMk continuous_id)).aestronglyMeasurable
      · filter_upwards [ae_restrict_mem measurableSet_uIoc] with t ht y hy using hC (y,t) ⟨hy, uIoc_subset_uIcc ht⟩
      · exact intervalIntegrable_const
      · exact Eventually.of_forall fun t y _ => ((h.differentiable (by simp) (y,t)).hasFDerivAt.comp y
          ((hasFDerivAt_id y).prodMk (hasFDerivAt_const t y)))
    exact der

theorem smoothInt {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {F : P × ℝ → E} (h : ContDiff ℝ ∞ F) (a b : ℝ) :
    ContDiff ℝ ∞ (fun x : P => ∫ s in a..b, F (x,s)) := by
  apply contDiff_infty.mpr
  intro n
  induction n using Nat.strong_induction_on generalizing E with
  | h n ih =>
    let D := fun p : P × ℝ => (fderiv ℝ F p).comp (ContinuousLinearMap.inl ℝ P ℝ)
    have hd : ContDiff ℝ ∞ D :=
      (contDiff_infty_iff_fderiv.mp h).2.clm_comp contDiff_const
    have der := integralDeriv h a b
    cases n with
    | zero => simpa [contDiff_zero] using (show Continuous (fun x : P => ∫ s in a..b, F (x,s)) from
        continuous_iff_continuousAt.mpr fun x => (der x).continuousAt)
    | succ k =>
      rw [Nat.cast_succ, contDiff_succ_iff_hasFDerivAt]
      exact ⟨_, ih k (by omega) hd, der⟩

theorem dit {f : P × ℝ → ℝ} (h : ContDiff ℝ ∞ f) (a b : ℝ) (u : P) :
    d (it a b f) u = it a b (d f (u,0)) := by
  funext x
  let D := fun p : P × ℝ => (fderiv ℝ f p).comp (ContinuousLinearMap.inl ℝ P ℝ)
  have hd : ContDiff ℝ ∞ D := (contDiff_infty_iff_fderiv.mp h).2.clm_comp contDiff_const
  have c : Continuous (fun s => D (x,s)) := hd.continuous.comp (continuous_const.prodMk continuous_id)
  unfold d it
  rw [(integralDeriv h a b x).fderiv]
  exact ContinuousLinearMap.intervalIntegral_apply (c.intervalIntegrable a b) u

abbrev Z := (Point × ℝ) × ℝ
abbrev X := Fin 3 → ℝ

def av (f : Z → ℝ) := it 0 π (it 0 (2*π) f)

theorem sav {f : Z → ℝ} (h : ContDiff ℝ ∞ f) : ContDiff ℝ ∞ (av f) :=
  smoothInt (F := it 0 (2*π) f) (smoothInt h _ _) _ _

def v (i : Ix) : Point := Pi.single i 1
def V (i : Ix) : Z := ((v i,0),0)
def Y : Z := ((0,1),0)
def B : Z := (0,1)

theorem dav {f : Z → ℝ} (h : ContDiff ℝ ∞ f) (i : Ix) : coordD i (av f) = av (d f (V i)) := by
  have e : coordD i (av f) = d (av f) (v i) := by
    funext p
    have j : HasDerivAt (fun x : ℝ => p + x • v i) (v i) 0 := by
      simpa using ((hasDerivAt_id' (0:ℝ)).smul_const (v i)).const_add p
    have w := (sav h).differentiable (by simp) (p+(0:ℝ) • v i)
    have l := (w.hasFDerivAt.comp_hasDerivAt 0 j).deriv
    simpa [coordD,Function.comp_def,v,d] using l
  rw [e,av,dit (f := it 0 (2*π) f) (smoothInt h _ _),dit h]
  rfl

variable {f g : Z → ℝ}

theorem av_add (h : ContDiff ℝ ∞ f) (k : ContDiff ℝ ∞ g) (p : Point) :
    av (fun z => f z + g z) p = av f p + av g p := by
  have t : ∀ (a : Z → ℝ), ContDiff ℝ ∞ a → ∀ r : ℝ,
      IntervalIntegrable (fun s => a ((p,r),s)) volume 0 (2*π) := fun a ha r =>
    (show Continuous (fun s => a ((p,r),s)) from ha.continuous.comp (by fun_prop)).intervalIntegrable _ _
  have u : ∀ (a : Z → ℝ), ContDiff ℝ ∞ a → IntervalIntegrable (fun r => it 0 (2*π) a (p,r)) volume 0 π :=
    fun a ha => (show Continuous (fun r => it 0 (2*π) a (p,r)) from
      (smoothInt ha 0 (2*π)).continuous.comp (by fun_prop)).intervalIntegrable _ _
  unfold av it
  simp_rw [intervalIntegral.integral_add (t f h _) (t g k _)]
  exact intervalIntegral.integral_add (u f h) (u g k)

theorem d_path {c : ℝ → Z} {w : Z} {s : ℝ} (h : ContDiff ℝ ∞ f) (hc : HasDerivAt c w s) :
    HasDerivAt (fun x => f (c x)) (d f w (c s)) s :=
  ((h.differentiable (by simp) (c s)).hasFDerivAt.comp_hasDerivAt s hc)

theorem av_theta (h : ContDiff ℝ ∞ f) (p : Point) (b : ∀ s, f ((p,π),s) = f ((p,0),s)) :
    av (d f Y) p = 0 := by
  let u := it 0 (2*π) f
  have k : ContDiff ℝ ∞ u := smoothInt h _ _
  have d' : ∀ r : ℝ, HasDerivAt (fun y => u (p,y)) (it 0 (2*π) (d f Y) (p,r)) r := by
    intro r
    have l := (k.differentiable (by simp) (p,r)).hasFDerivAt.comp_hasDerivAt r
      ((hasDerivAt_const r p).prodMk (hasDerivAt_id' r))
    change HasDerivAt _ (d (it 0 (2*π) f) (0,1) (p,r)) _ at l
    rw [dit h] at l
    exact l
  have c : Continuous (fun r => it 0 (2*π) (d f Y) (p,r)) := (smoothInt (sd h Y) 0 (2*π)).continuous.comp (by fun_prop)
  change (∫ r in (0:ℝ)..π, it 0 (2*π) (d f Y) (p,r)) = 0
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun r _ => d' r) (c.intervalIntegrable _ _)]
  unfold u it
  simp_rw [b,sub_self]

theorem av_phi (h : ContDiff ℝ ∞ f) (p : Point) (b : ∀ r, f ((p,r),2*π) = f ((p,r),0)) :
    av (d f B) p = 0 := by
  have v : ∀ r : ℝ, it 0 (2*π) (d f B) (p,r) = 0 := by
    intro r
    have c : Continuous (fun s => d f B ((p,r),s)) := (sd h B).continuous.comp (by fun_prop)
    unfold it B
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun s => f ((p,r),s))
      (fun s _ => d_path h ((hasDerivAt_const s (p,r)).prodMk (hasDerivAt_id' s))) (c.intervalIntegrable _ _), b,sub_self]
  change (∫ r in (0:ℝ)..π, it 0 (2*π) (d f B) (p,r)) = 0
  simp [v]

def e (i : Fin 3) : X := Pi.single i 1
def L (b : ℝ) := cos b • e 0 + sin b • e 2
def O (b : ℝ) := (-sin b) • e 0 + cos b • e 2
def N (a b : ℝ) := sin a • L b + cos a • e 1
def M (a b : ℝ) := cos a • L b + (-sin a) • e 1

theorem derL (b : ℝ) : HasDerivAt L (O b) b :=
  ((hasDerivAt_cos b).smul_const _).fun_add ((hasDerivAt_sin b).smul_const _)
theorem derO (b : ℝ) : HasDerivAt O (-L b) b := by
  rw [L,neg_add_rev,add_comm]
  simpa only [neg_smul] using! ((hasDerivAt_sin b).neg.smul_const (e 0)).fun_add ((hasDerivAt_cos b).smul_const (e 2))
theorem derN (a b : ℝ) : HasDerivAt (fun r => N r b) (M a b) a :=
  ((hasDerivAt_sin a).smul_const _).fun_add ((hasDerivAt_cos a).smul_const _)
theorem derM (a b : ℝ) : HasDerivAt (fun r => M r b) (-N a b) a := by
  rw [N,neg_add_rev,add_comm]
  simpa only [neg_smul] using! ((hasDerivAt_cos a).smul_const (L b)).fun_add ((hasDerivAt_sin a).neg.smul_const (e 1))
theorem derNb (a b : ℝ) : HasDerivAt (N a) (sin a • O b) b :=
  ((derL b).const_smul (sin a)).add_const (cos a • e 1)

def site (p : Point) (a b : ℝ) : X := ![p 1,p 2,p 3] + p 0 • N a b

theorem trace2 (h : X →L[ℝ] X →L[ℝ] ℝ) (u w : X) (c s : ℝ) (k : c^2+s^2=1) :
    h (c • u + s • w) (c • u + s • w) + h ((-s) • u + c • w) ((-s) • u + c • w) = h u u + h w w := by
  simp only [map_add,map_smul,add_apply,smul_apply,smul_eq_mul]
  linear_combination (h u u + h w w) * k

theorem trace3 (h : X →L[ℝ] X →L[ℝ] ℝ) (a b : ℝ) :
    h (N a b) (N a b) + h (M a b) (M a b) + h (O b) (O b) = h (e 0) (e 0) + h (e 1) (e 1) + h (e 2) (e 2) := by
  have i := trace2 h (L b) (e 1) (cos a) (-sin a) (by nlinarith [sin_sq_add_cos_sq a])
  rw [neg_neg] at i
  have j := trace2 h (e 0) (e 2) (cos b) (sin b) (by linarith [sin_sq_add_cos_sq b])
  unfold M N O L at *
  linarith

variable {G : X → ℝ}

def K (G : X → ℝ) (z : Z) := sin z.1.2 * (z.1.1 0 * G (site z.1.1 z.1.2 z.2))
def T (G : X → ℝ) (z : Z) := sin z.1.2 * fderiv ℝ G (site z.1.1 z.1.2 z.2) (M z.1.2 z.2)
def R (G : X → ℝ) (z : Z) := fderiv ℝ G (site z.1.1 z.1.2 z.2) (O z.2)
def Hess (G : X → ℝ) (x : X) := fderiv ℝ (fderiv ℝ G) x

theorem sSite : ContDiff ℝ ∞ (fun z : Z => site z.1.1 z.1.2 z.2) := by
  unfold site N L
  have a : ContDiff ℝ ∞ (fun z : Z => (![z.1.1 1,z.1.1 2,z.1.1 3] : X)) := by
    apply contDiff_pi.mpr; intro i; fin_cases i <;> simp <;> fun_prop
  exact a.add (by fun_prop)

theorem sK (h : ContDiff ℝ ∞ G) : ContDiff ℝ ∞ (K G) :=
  (show ContDiff ℝ ∞ (fun z : Z => sin z.1.2) by fun_prop).mul
    ((show ContDiff ℝ ∞ (fun z : Z => z.1.1 0) by fun_prop).mul (h.comp sSite))
theorem sT (h : ContDiff ℝ ∞ G) : ContDiff ℝ ∞ (T G) :=
  (show ContDiff ℝ ∞ (fun z : Z => sin z.1.2) by fun_prop).mul
    (((contDiff_infty_iff_fderiv.mp h).2.comp sSite).clm_apply (show ContDiff ℝ ∞ (fun z : Z => M z.1.2 z.2) by unfold M L; fun_prop))
theorem sR (h : ContDiff ℝ ∞ G) : ContDiff ℝ ∞ (R G) :=
  ((contDiff_infty_iff_fderiv.mp h).2.comp sSite).clm_apply (show ContDiff ℝ ∞ (fun z : Z => O z.2) by unfold O; fun_prop)

theorem siteLin (p : Point) (a b : ℝ) (i : Ix) :
    HasDerivAt (fun u : ℝ => site (p + u • v i) a b) (site (v i) a b) 0 := by
  have z : (fun u : ℝ => site (p + u • v i) a b) = (fun u : ℝ => site p a b + u • site (v i) a b) := by
    funext u; ext j; simp only [site,Pi.add_apply,Pi.smul_apply,smul_eq_mul]; fin_cases j <;> simp <;> ring
  rw [z]
  simpa using ((hasDerivAt_id' (0:ℝ)).smul_const (site (v i) a b)).const_add (site p a b)

theorem timeLin (p : Point) (i : Ix) :
    HasDerivAt (fun u : ℝ => (p + u • v i) 0) (v i 0) 0 := by
  simpa using ((hasDerivAt_id' (0:ℝ)).mul_const (v i 0)).const_add (p 0)

theorem dLine (h : ContDiff ℝ ∞ f) (p : Point) (a b : ℝ) (i : Ix) :
    HasDerivAt (fun u : ℝ => f ((p + u • v i,a),b)) (d f (V i) ((p,a),b)) 0 := by
  have l : HasDerivAt (fun u : ℝ => p + u • v i) (v i) 0 := by
    simpa using ((hasDerivAt_id' (0:ℝ)).smul_const (v i)).const_add p
  simpa only [Function.comp_apply,zero_smul,add_zero] using! d_path h ((l.prodMk (hasDerivAt_const 0 a)).prodMk (hasDerivAt_const 0 b))

theorem dK (h : ContDiff ℝ ∞ G) (p : Point) (a b : ℝ) (i : Ix) :
    d (K G) (V i) ((p,a),b) = sin a * (v i 0 * G (site p a b) + p 0 * fderiv ℝ G (site p a b) (site (v i) a b)) := by
  have u := siteLin p a b i
  have k := (h.differentiable (by simp) (site (p+(0:ℝ) • v i) a b)).hasFDerivAt.comp_hasDerivAt 0 u
  simpa only [Function.comp_apply,zero_smul,add_zero] using! (dLine (sK h) p a b i).unique (((timeLin p i).fun_mul k).const_mul (sin a))

theorem ddK (h : ContDiff ℝ ∞ G) (p : Point) (a b : ℝ) (i : Ix) :
    d (d (K G) (V i)) (V i) ((p,a),b) = sin a *
      (2 * v i 0 * fderiv ℝ G (site p a b) (site (v i) a b) +
        p 0 * Hess G (site p a b) (site (v i) a b) (site (v i) a b)) := by
  have u := siteLin p a b i
  have k := (h.differentiable (by simp) (site (p+(0:ℝ) • v i) a b)).hasFDerivAt.comp_hasDerivAt 0 u
  have w := ((contDiff_infty_iff_fderiv.mp h).2.differentiable (by simp) (site (p+(0:ℝ) • v i) a b)).hasFDerivAt.comp_hasDerivAt 0 u
  have e := dLine (sd (sK h) (V i)) p a b i
  simp only [dK h] at e
  have r := e.unique (((k.const_mul (v i 0)).fun_add
    ((timeLin p i).fun_mul (w.clm_apply (hasDerivAt_const 0 (site (v i) a b))))).const_mul (sin a))
  simp only [zero_smul,add_zero,map_zero,Function.comp_apply] at r
  rw [r,Hess]; ring

theorem dT (h : ContDiff ℝ ∞ G) (p : Point) (a b : ℝ) :
    d (T G) Y ((p,a),b) = cos a * fderiv ℝ G (site p a b) (M a b) + sin a *
      (p 0 * Hess G (site p a b) (M a b) (M a b) - fderiv ℝ G (site p a b) (N a b)) := by
  have u : HasDerivAt (fun r => site p r b) (p 0 • M a b) a :=
    ((derN a b).const_smul (p 0)).const_add (![p 1,p 2,p 3] : X)
  have k := ((contDiff_infty_iff_fderiv.mp h).2.differentiable (by simp) (site p a b)).hasFDerivAt.comp_hasDerivAt a u
  have e := d_path (sT h) (((hasDerivAt_const a p).prodMk (hasDerivAt_id' a)).prodMk (hasDerivAt_const a b))
  have w := e.unique ((hasDerivAt_sin a).fun_mul (k.clm_apply (derM a b)))
  simpa only [Function.comp_apply,Hess,Y,map_neg,map_smul,smul_apply,smul_eq_mul,sub_eq_add_neg] using w

theorem dR (h : ContDiff ℝ ∞ G) (p : Point) (a b : ℝ) :
    d (R G) B ((p,a),b) = sin a * (p 0 * Hess G (site p a b) (O b) (O b)) - fderiv ℝ G (site p a b) (L b) := by
  have u : HasDerivAt (fun s => site p a s) (p 0 • sin a • O b) b :=
    ((derNb a b).const_smul (p 0)).const_add (![p 1,p 2,p 3] : X)
  have k := ((contDiff_infty_iff_fderiv.mp h).2.differentiable (by simp) (site p a b)).hasFDerivAt.comp_hasDerivAt b u
  have e := d_path (sR h) ((hasDerivAt_const b (p,a)).prodMk (hasDerivAt_id' b))
  have w := e.unique (k.clm_apply (derO b))
  simp only [Function.comp_apply,map_neg,map_smul,smul_apply,smul_eq_mul] at w
  rw [B,w,Hess]; ring

theorem balance (h : ContDiff ℝ ∞ G) (p : Point) (a b : ℝ) :
    d (d (K G) (V 1)) (V 1) ((p,a),b) + d (d (K G) (V 2)) (V 2) ((p,a),b) + d (d (K G) (V 3)) (V 3) ((p,a),b) =
    d (d (K G) (V 0)) (V 0) ((p,a),b) + d (T G) Y ((p,a),b) + d (R G) B ((p,a),b) := by
  have w0 : site (v 0) a b = N a b := by ext j; simp only [site,Pi.add_apply,Pi.smul_apply,smul_eq_mul]; fin_cases j <;> simp [v,Pi.single_apply]
  have w1 : site (v 1) a b = e 0 := by ext j; simp only [site,Pi.add_apply,Pi.smul_apply,smul_eq_mul]; fin_cases j <;> simp [v,e,Pi.single_apply]
  have w2 : site (v 2) a b = e 1 := by ext j; simp only [site,Pi.add_apply,Pi.smul_apply,smul_eq_mul]; fin_cases j <;> simp [v,e,Pi.single_apply]
  have w3 : site (v 3) a b = e 2 := by ext j; simp only [site,Pi.add_apply,Pi.smul_apply,smul_eq_mul]; fin_cases j <;> simp [v,e,Pi.single_apply]
  have lin : ∀ l : X →L[ℝ] ℝ, cos a * l (M a b) + sin a * l (N a b) = l (L b) := by
    intro l
    simp only [M,N,map_add,map_smul,smul_eq_mul]
    linear_combination l (L b) * sin_sq_add_cos_sq a
  simp only [ddK h,dT h,dR h,w0,w1,w2,w3]
  simp [v,Pi.single_apply]
  linear_combination -sin a * p 0 * trace3 (Hess G (site p a b)) a b - lin (fderiv ℝ G (site p a b))

theorem angularWave (h : ContDiff ℝ ∞ G) (p : Point) : divWave (fun _ => minkShift 0) (av (K G)) p = 0 := by
  let k := K G
  let A := fun i => d (d k (V i)) (V i)
  have s : ∀ i, ContDiff ℝ ∞ (A i) := fun i => sd (sd (sK h) _) _
  have u := sd (sT h) Y
  have w := sd (sR h) B
  have z : (fun q => A 1 q + A 2 q + A 3 q) = (fun q => A 0 q + d (T G) Y q + d (R G) B q) := by
    funext q
    rcases q with ⟨⟨p,a⟩,b⟩
    exact balance h p a b
  have j := congrArg (fun l => av l p) z
  rw [av_add ((s 1).add (s 2)) (s 3), av_add (s 1) (s 2), av_add ((s 0).add u) w, av_add (s 0) u,
    av_theta (sT h) p (by intro b; simp [T]), av_phi (sR h) p (by intro a; simp [R,O,site,N,L])] at j
  have m : coordD 0 (fun y => -coordD 0 (av k) y) p = -coordD 0 (coordD 0 (av k)) p := by
    simp [coordD,deriv.neg]
  simp [divWave,minkShift,Fin.sum_univ_succ]
  unfold k at m
  rw [m]
  have dd : ∀ i, coordD i (coordD i (av (K G))) p = av (A i) p := by
    intro i; rw [dav (sK h),dav (sd (sK h) _)]
  rw [dd,dd,dd,dd]
  linarith

theorem avSin (p : Point) (k : ℝ) (ha : ∀ a b, f ((p,a),b) = sin a * k) : av f p = 4*π*k := by
  unfold av it
  simp_rw [ha,intervalIntegral.integral_const,sub_zero,smul_eq_mul,intervalIntegral.integral_const_mul,
    intervalIntegral.integral_mul_const]
  simp; ring

theorem angularInit (h : ContDiff ℝ ∞ G) (p : Point) (hp : p 0 = 0) :
    av (K G) p = 0 ∧ coordD 0 (av (K G)) p = 4*π*G ![p 1,p 2,p 3] := by
  rw [dav (sK h)]
  constructor
  · unfold av it; simp [K,hp]
  · apply avSin
    intro a b
    rw [dK h]
    simp [v,Pi.single_apply,hp,site]

def profile (a y : ℝ) := smoothTransition (y-10) * (1-a*y) - smoothTransition (-y-10) * (1+a*y)
def vel (a : ℝ) (x : X) :=
  deriv (profile a) (x 1) * smoothTransition (190^2-(x 0^2+x 1^2+x 2^2)) / (4*π)

theorem sProfile (a : ℝ) : ContDiff ℝ ∞ (profile a) := by
  have c : ContDiff ℝ ∞ smoothTransition := smoothTransition.contDiff
  unfold profile; fun_prop

theorem sVel (a : ℝ) : ContDiff ℝ ∞ (vel a) := by
  have c : ContDiff ℝ ∞ smoothTransition := smoothTransition.contDiff
  have j : ContDiff ℝ ∞ (deriv (profile a)) := (contDiff_infty_iff_deriv.mp (sProfile a)).2
  unfold vel; fun_prop

theorem profile_hi (a y : ℝ) (h : 11 ≤ y) : profile a y = 1-a*y := by
  rw [profile,smoothTransition.one_of_one_le (by linarith),smoothTransition.zero_of_nonpos (by linarith)]; ring

theorem profile_lo (a y : ℝ) (h : y ≤ -11) : profile a y = -(1+a*y) := by
  rw [profile,smoothTransition.zero_of_nonpos (by linarith),smoothTransition.one_of_one_le (by linarith)]; ring

theorem speed_zero (a y : ℝ) (h : |y| < 10) : deriv (profile a) y = 0 := by
  obtain ⟨l,r⟩ := abs_lt.mp h
  have j : profile a =ᶠ[𝓝 y] (fun _ => 0) := by
    filter_upwards [Ioo_mem_nhds l r] with z hz
    obtain ⟨l',r'⟩ := hz
    simp [profile,smoothTransition.zero_of_nonpos (show z-10 ≤ 0 by linarith),smoothTransition.zero_of_nonpos (show -z-10 ≤ 0 by linarith)]
  rw [j.deriv_eq]; simp

theorem speed_active (a : ℝ) : deriv (profile a) 20 = -a := by
  have j : profile a =ᶠ[𝓝 20] fun y => 1-a*y := by
    filter_upwards [le_mem_nhds (show (11:ℝ)<20 by norm_num)] with z hz using profile_hi a z hz
  rw [j.deriv_eq]
  simp

def length2 (x : X) := x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2

theorem rad_sq (p : Point) : rad p ^ 2 = p 1 ^ 2 + p 2 ^ 2 + p 3 ^ 2 := Real.sq_sqrt (by positivity)

theorem siteBound (p : Point) (r s : ℝ) : length2 (site p r s) ≤ 2*(rad p ^ 2 + p 0 ^ 2) := by
  have k : length2 (N r s) = 1 := by
    simp [length2,N,L,e,Pi.single_apply]
    linear_combination sin r ^ 2 * sin_sq_add_cos_sq s + sin_sq_add_cos_sq r
  let n := N r s
  have b : length2 (site p r s) ≤ 2*(rad p ^ 2 + p 0 ^ 2 * length2 n) := by
    rw [rad_sq]
    unfold length2 site
    simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    simp
    unfold n
    nlinarith [sq_nonneg (p 1-p 0*N r s 0),sq_nonneg (p 2-p 0*N r s 1),sq_nonneg (p 3-p 0*N r s 2)]
  simpa [n,k] using b

theorem angularPlateau (a : ℝ) (p : Point) (ht : 99 < p 0) (ht' : p 0 < 122) (hr : rad p < 43) :
    av (K (vel a)) p = 1-a*p 0 := by
  have hrs : rad p ^ 2 < 43^2 := pow_lt_pow_left₀ hr (show 0 ≤ rad p from sqrt_nonneg _) (by decide)
  have hy : |p 2| < 43 := by
    rw [rad_sq] at hrs
    exact abs_lt.mpr (by constructor <;> nlinarith [sq_nonneg (p 1),sq_nonneg (p 3)])
  have c : ∀ r s, vel a (site p r s) = deriv (profile a) (p 2 + p 0*cos r) / (4*π) := by
    intro r s
    have w : 1 ≤ 190^2-length2 (site p r s) := by nlinarith [siteBound p r s]
    unfold length2 at w
    rw [vel,smoothTransition.one_of_one_le w,mul_one]
    have m : site p r s 1 = p 2 + p 0*cos r := by
      simp only [site,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
      simp [N,L,e,Pi.single_apply]
    rw [m]
  let l := fun r => -(profile a (p 2 + p 0*cos r))/2
  let j := it 0 (2*π) (K (vel a))
  have d' : ∀ r, HasDerivAt l (j (p,r)) r := by
    intro r
    have u := ((hasDerivAt_cos r).const_mul (p 0)).const_add (p 2)
    have v := (((sProfile a).differentiable (by simp) (p 2 + p 0*cos r)).hasDerivAt.comp r u).neg.div_const 2
    convert v using 1
    · rfl
    · unfold j it K
      dsimp only
      simp_rw [c,intervalIntegral.integral_const,sub_zero,smul_eq_mul]
      field_simp
      ring
  have q : Continuous (fun r => j (p,r)) := (smoothInt (sK (sVel a)) 0 (2*π)).continuous.comp (by fun_prop)
  change (∫ r in (0:ℝ)..π, j (p,r)) = _
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun r _ => d' r) (q.intervalIntegrable _ _)]
  obtain ⟨yl,yr⟩ := abs_lt.mp hy
  simp only [l,cos_pi,cos_zero,mul_one,mul_neg,←sub_eq_add_neg]
  rw [profile_lo a _ (by linarith),profile_hi a _ (by linarith)]
  ring

variable {w u : Scalar} {Ω : ℝ → ℝ} {a : ℝ}

def omega (a t : ℝ) := 1 - a*t*smoothTransition (124-t)

theorem omega_ok (ha : 0 < a) (h : 123*a < 1/4) :
    ContDiff ℝ ∞ (omega a) ∧ (∀ t, 0 < omega a t) ∧
    (∀ t ∈ Set.Icc (-3 : ℝ) 123, omega a t = 1-a*t) := by
  refine ⟨?_, ?_, ?_⟩
  · have c : ContDiff ℝ ∞ smoothTransition := smoothTransition.contDiff
    unfold omega; fun_prop
  · intro t
    unfold omega
    by_cases ht : 124 ≤ t
    · rw [smoothTransition.zero_of_nonpos (by linarith)]; norm_num
    have z : a*t ≤ 124*a := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_right z (smoothTransition.nonneg (124-t)),
      mul_le_mul_of_nonneg_left (smoothTransition.le_one (124-t)) ha.le]
  · intro t ht
    rw [omega,smoothTransition.one_of_one_le (by linarith [ht.2]),mul_one]

def scale (Ω : ℝ → ℝ) (p : Point) := Ω (p 0)

theorem sScale (h : ContDiff ℝ ∞ Ω) : ContDiff ℝ ∞ (scale Ω) := h.comp (by fun_prop)

theorem line (h : ContDiff ℝ ∞ w) (p : Point) (i : Ix) :
    HasDerivAt (fun x : ℝ => w (p+x • v i)) (coordD i w p) 0 := by
  have j : HasDerivAt (fun x : ℝ => p + x • v i) (v i) 0 := by
    simpa using ((hasDerivAt_id' (0:ℝ)).smul_const (v i)).const_add p
  exact ((h.differentiable (by simp) (p+(0:ℝ) • v i)).hasFDerivAt.comp_hasDerivAt 0 j).differentiableAt.hasDerivAt

theorem scd (h : ContDiff ℝ ∞ w) (i : Ix) : ContDiff ℝ ∞ (coordD i w) := by
  have e : coordD i w = d w (v i) := by
    funext p
    have j : HasDerivAt (fun x : ℝ => p + x • v i) (v i) 0 := by
      simpa using ((hasDerivAt_id' (0:ℝ)).smul_const (v i)).const_add p
    have r := (h.differentiable (by simp) (p+(0:ℝ) • v i)).hasFDerivAt.comp_hasDerivAt 0 j
    simpa only [zero_smul,add_zero,d] using (line h p i).unique r
  rw [e]; exact sd h _

theorem cmul (hw : ContDiff ℝ ∞ w) (hu : ContDiff ℝ ∞ u) (i : Ix) (p : Point) :
    coordD i (fun y => w y * u y) p = coordD i w p * u p + w p * coordD i u p := by
  simpa only [coordD,v,zero_smul,add_zero] using ((line hw p i).fun_mul (line hu p i)).deriv

theorem csub (hw : ContDiff ℝ ∞ w) (hu : ContDiff ℝ ∞ u) (i : Ix) (p : Point) :
    coordD i (fun y => w y - u y) p = coordD i w p - coordD i u p :=
  ((line hw p i).fun_sub (line hu p i)).deriv

theorem scaleD (h : ContDiff ℝ ∞ Ω) (i : Ix) :
    coordD i (scale Ω) = fun p => deriv Ω (p 0) * v i 0 := by
  funext p
  have j := ((h.differentiable (by simp) ((p+(0:ℝ) • v i) 0)).hasDerivAt.comp (h := fun x : ℝ => (p+x • v i) 0) 0 (timeLin p i)).deriv
  simpa only [zero_smul,add_zero,Function.comp_def,coordD,v,scale] using j

theorem scaleDD (h : ContDiff ℝ ∞ Ω) (l : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1-a*t)
    (p : Point) (hp : slab p) (i : Ix) : coordD i (coordD i (scale Ω)) p = 0 := by
  rw [scaleD h]
  have z : Ω =ᶠ[𝓝 (p 0)] (fun x => 1-a*x) := by
    filter_upwards [Ioo_mem_nhds hp.1 hp.2] with y hy using l y ⟨by linarith [hy.1],by linarith [hy.2]⟩
  have e : (fun r : ℝ => deriv Ω ((p+r • v i) 0) * v i 0) =ᶠ[𝓝 0] (fun _ => -a * v i 0) := by
    have c : Tendsto (fun r : ℝ => (p+r • v i) 0) (𝓝 0) (𝓝 (p 0)) := by
      simpa using (timeLin p i).continuousAt.tendsto
    filter_upwards [c.eventually z.eventuallyEq_nhds] with r hr
    rw [hr.deriv_eq]; simp
  exact e.deriv_eq.trans (by simp)

theorem conformal (hw : ContDiff ℝ ∞ w) (h : ContDiff ℝ ∞ Ω) (o : ∀ t, 0 < Ω t)
    (l : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1-a*t)
    (p : Point) (hp : slab p) (I f : ℝ → ℝ) :
    divWave (flux I f Ω 0 (fun _ => 1)) (w / scale Ω) p = scale Ω p * divWave (fun _ => minkShift 0) w p := by
  let c := scale Ω
  let q := w / c
  have hs := sScale h
  have hc : ∀ y, c y ≠ 0 := fun y => (o (y 0)).ne'
  have hq : ContDiff ℝ ∞ q := hw.div hs hc
  have eq : (fun y => q y * c y) = w := funext fun y => div_mul_cancel₀ _ (hc y)
  have b : ∀ i, (fun y => c y^2 * coordD i q y) = fun y => c y * coordD i w y - w y * coordD i c y := by
    intro i; funext y
    have j := cmul hq hs i y
    change coordD i (fun y => q y * c y) y = _ at j
    rw [eq] at j
    have u := congrFun eq y
    change q y * c y = w y at u
    rw [j]
    change _ = c y * (coordD i q y * c y + q y * coordD i c y) - w y * coordD i c y
    rw [← u]; ring
  have r : ∀ i, coordD i (fun y => c y^2 * coordD i q y) p = c p * coordD i (coordD i w) p := by
    intro i
    rw [b, csub (hs.mul (scd hw i)) (hw.mul (scd hs i)),cmul hs (scd hw i),cmul hw (scd hs i),scaleDD h l p hp]
    unfold c; ring
  have z : flux I f Ω 0 (fun _ => 1) = fun y i j => c y^2 * minkShift 0 i j := by
    funext y i j
    have e : jInv I f 0 y = minkShift 0 := by simp [jInv,beta,minkShift]
    simp only [flux,einInv,e,factor,scale,c,mul_one]
    have hy := hc y
    unfold c scale at hy
    field_simp
  rw [z]
  simp [divWave,minkShift,Fin.sum_univ_succ]
  rw [show w / scale Ω = q from rfl]
  have n : coordD 0 (fun y => -(c y ^ 2 * coordD 0 q y)) p = -coordD 0 (fun y => c y^2 * coordD 0 q y) p := by simp [coordD,deriv.neg]
  have m : coordD 0 (fun y => -coordD 0 w y) p = -coordD 0 (coordD 0 w) p := by simp [coordD,deriv.neg]
  rw [n,m,r,r,r,r]
  unfold c; ring

def q (a : ℝ) : Scalar := av (K (vel a)) / scale (omega a)

theorem seed (I f : ℝ → ℝ) (ha : 0 < a) (h : 123*a < 1/4) :
    ContDiff ℝ ∞ (omega a) ∧ (∀ t, 0 < omega a t) ∧
    (∀ t ∈ Set.Icc (-3 : ℝ) 123, omega a t = 1-a*t) ∧
    ContDiff ℝ ∞ (q a) ∧
    (∀ p : Point, p 0 = 0 → q a p = 0) ∧
    (∀ p : Point, p 0 = 0 → (|p 2| < 10 ∨ 190 < rad p) → coordD 0 (q a) p = 0) ∧
    (∃ p : Point, p 0 = 0 ∧ coordD 0 (q a) p ≠ 0) ∧
    (∀ p : Point, 99 < p 0 → p 0 < 122 → rad p < 43 → q a p = 1) ∧
    (∀ p, slab p → divWave (flux I f (omega a) 0 (fun _ => 1)) (q a) p = 0) := by
  obtain ⟨s,o,l⟩ := omega_ok ha h
  have k := sav (sK (sVel a))
  have c : ∀ p, scale (omega a) p ≠ 0 := fun p => (o (p 0)).ne'
  have d : ContDiff ℝ ∞ (q a) := k.div (sScale s) c
  have z : ∀ p : Point, p 0 = 0 → q a p = 0 := by
    intro p hp
    simp [q,(angularInit (sVel a) p hp).1]
  have eq : (fun p => q a p * scale (omega a) p) = av (K (vel a)) :=
    funext fun p => div_mul_cancel₀ _ (c p)
  have init : ∀ p : Point, p 0 = 0 → coordD 0 (q a) p = 4*π*vel a ![p 1,p 2,p 3] := by
    intro p hp
    have v := cmul d (sScale s) 0 p
    rw [eq,(angularInit (sVel a) p hp).2,z p hp] at v
    simpa [scale,hp,omega] using v.symm
  refine ⟨s,o,l,d,z,?_,?_,?_,?_⟩
  · intro p hp h'
    rw [init p hp]
    rcases h' with b|b
    · simp [vel,speed_zero a (p 2) b]
    · have t : 190^2 - (p 1^2+p 2^2+p 3^2) ≤ 0 := by nlinarith [rad_sq p]
      simp [vel,smoothTransition.zero_of_nonpos t]
  · refine ⟨![0,0,20,0],rfl,?_⟩
    rw [init _ rfl]
    simp [vel,speed_active]
    norm_num [smoothTransition.one_of_one_le (show (1:ℝ) ≤ 35700 by norm_num),ha.ne',pi_ne_zero]
  · intro p u v w
    rw [q,Pi.div_apply,angularPlateau a p u v w,div_eq_one_iff_eq (c p)]
    exact (l _ ⟨by linarith, by linarith⟩).symm
  · intro p hp
    rw [q,conformal k s o l p hp,angularWave (sVel a),mul_zero]

theorem seedInstance : ∃ (a : ℝ) (Ω : ℝ → ℝ) (Q : Scalar),
    (0 < a ∧ 123*a < 1/4) ∧ ContDiff ℝ ∞ Ω ∧ (∀ t, 0 < Ω t) ∧
    (∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1-a*t) ∧
    ContDiff ℝ ∞ Q ∧ (∀ p : Point, p 0 = 0 → Q p = 0) ∧
    (∀ p : Point, p 0 = 0 → (|p 2| < 10 ∨ 190 < rad p) → coordD 0 Q p = 0) ∧
    (∃ p : Point, p 0 = 0 ∧ coordD 0 Q p ≠ 0) ∧
    (∀ p : Point, 99 < p 0 → p 0 < 122 → rad p < 43 → Q p = 1) ∧
    (∀ (I f : ℝ → ℝ) p, slab p → divWave (flux I f Ω 0 (fun _ => 1)) Q p = 0) := by
  let a : ℝ := 1/1000
  have ha : 0 < a := by norm_num [a]
  have h : 123*a < 1/4 := by norm_num [a]
  obtain ⟨s,o,l,d,z,r,b,w,_⟩ := seed 0 0 ha h
  exact ⟨a,omega a,q a,⟨ha,h⟩,s,o,l,d,z,r,b,w,fun I f => (seed I f ha h).2.2.2.2.2.2.2.2⟩


end PulseSeed
end
end Mission


open scoped ContDiff
namespace Mission
noncomputable section
open Filter Topology
namespace PulseCollar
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
private theorem rc_cone (c : ℝ) (p r : Point)
    (h : (p 1 - r 1)^2 + (p 2 - r 2)^2 + (p 3 - r 3)^2 ≤ (p 0 - r 0)^2) :
    ((c • p) 1 - (c • r) 1)^2 + ((c • p) 2 - (c • r) 2)^2 +
      ((c • p) 3 - (c • r) 3)^2 ≤ ((c • p) 0 - (c • r) 0)^2 := by
  simp only [Pi.smul_apply, smul_eq_mul, ← mul_sub, mul_pow]
  simpa only [mul_add] using mul_le_mul_of_nonneg_left h (sq_nonneg c)

private theorem ld_local {p : Point} {z w : Scalar} (h : z =ᶠ[𝓝 p] w) (i : Ix) :
    coordD i z p = coordD i w p := by
  let l := fun r : ℝ => p + r • Pi.single i (1 : ℝ)
  have hc : Continuous l := by unfold l; fun_prop
  have ht : Tendsto l (𝓝 0) (𝓝 p) := by simpa [l] using (hc.tendsto 0)
  exact (h.comp_tendsto ht).deriv_eq

private theorem ld_wave_local {p : Point} {A B : Tensor} {z w : Scalar}
    (hA : A =ᶠ[𝓝 p] B) (hz : z =ᶠ[𝓝 p] w) : divWave A z p = divWave B w p := by
  apply Finset.sum_congr rfl
  intro i _
  apply ld_local
  filter_upwards [hA, hz.eventuallyEq_nhds] with r hr he
  simp only [hr, ld_local he]
/-- At the expanding inner boundary, the energy removed per unit area is
nonnegative in either direction. Here n points away from the origin. -/
theorem boundaryLoss {I f : ℝ → ℝ} (P : Pulse I f) (m : ℝ) (p : Point) (hr : 18 ≤ rad p)
    (s v x y z a b c : ℝ) (hs : s^2 = 1) (hn : a^2 + b^2 + c^2 = 1) :
    let e := (v^2 + x^2 + y^2 + z^2) / 2
    0 ≤ e - s * (beta I f m p * a * e - v * (a*x + b*y + c*z)) := by
  simp only [beta, P.exterior _ hr, mul_zero, zero_mul]
  have hu : s^2 * v^2 * (a^2 + b^2 + c^2) = v^2 := by rw [hs, hn, one_mul, mul_one]
  linarith only [hu, sq_nonneg (x + s*v*a), sq_nonneg (y + s*v*b), sq_nonneg (z + s*v*c)]


private def spatial (p : Point) : EuclideanSpace ℝ (Fin 3) :=
  WithLp.toLp 2 ![p 1, p 2, p 3]

private theorem radial (p q : Point) : |rad p - rad q| ≤ rad (p-q) := by
  simpa [spatial, EuclideanSpace.norm_eq, rad, Fin.sum_univ_three, Real.norm_eq_abs,
    sq_abs, add_assoc] using abs_norm_sub_norm_le (spatial p) (spatial q)

private theorem radiusContinuous : Continuous rad := by unfold rad; fun_prop

private theorem wave_zero (A : Tensor) (p : Point) : divWave A (fun _ => 0) p = 0 := by
  simp [divWave, coordD, deriv_const']

private theorem seed_deriv {G : Scalar} (hG : ContDiff ℝ ∞ G) (p : Point) (ht : p 0 = 0) :
    coordD 0 (fun q => q 0 * G q) p = G p := by
  let l := fun r : ℝ => p + r • Pi.single (0 : Ix) (1 : ℝ)
  have hd : DifferentiableAt ℝ (fun r => G (l r)) 0 :=
    (hG.differentiable (by simp) _).comp 0 (by unfold l; fun_prop)
  change deriv (fun r => l r 0 * G (l r)) 0 = _
  have hl (r : ℝ) : l r 0 = r := by simp [l, ht]
  simp_rw [hl]
  rw [deriv_fun_mul (c := fun x : ℝ => x) differentiableAt_id hd]
  simp [l]

def during (p : Point) := -2 < p 0 ∧ p 0 < 122

def moat (R H : ℝ) (p : Point) := R < rad p ∧ rad p < 2*H-R

private theorem moat_open {R H : ℝ} {p : Point} (h : moat R H p) : ∀ᶠ q in 𝓝 p, moat R H q :=
  (radiusContinuous.tendsto p).eventually (Ioo_mem_nhds h.1 h.2)

/-- Flat Comparison only, with equal data on the entire initial plane. -/
theorem exterior {I f : ℝ → ℝ} {H R : ℝ} {z G : Scalar} (cmp : Comparison I f 0)
    (hH : R + 123 < H) (hz : ContDiff ℝ ∞ z) (hG : ContDiff ℝ ∞ G)
    (hi : ∀ p : Point, p 0 = 0 → z p = 0 ∧ coordD 0 z p = G p)
    (hg : ∀ p, moat R H p → G p = 0)
    (hw : ∀ p, during p → moat R H p → divWave (jInv I f 0) z p = 0)
    (p : Point) (ht : during p) (hb : rad p < H) (hr : R + |p 0| < rad p) : z p = 0 := by
  by_cases hzero : p 0 = 0
  · exact (hi p hzero).1
  have hab : |p 0| < 123 := abs_lt.mpr ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have hp : moat R H p := ⟨by linarith [abs_nonneg (p 0)], by linarith⟩
  let w : Scalar := fun y => y 0 * G y
  have hs : ContDiff ℝ ∞ w := (by fun_prop : ContDiff ℝ ∞ (fun y : Point => y 0)).mul hG
  have he (q : Point) (hq : moat R H q) : w =ᶠ[𝓝 q] fun _ => 0 := by
    filter_upwards [moat_open hq] with y hy
    simp [w, hg y hy]
  suffices z p = w p from this.trans (he _ hp).eq_of_nhds
  by_contra hne
  let c := p 0
  let x := c⁻¹ • p
  have hx : x 0 = 1 := inv_mul_cancel₀ hzero
  have hcx : c • x = p := smul_inv_smul₀ hzero p
  obtain ⟨r, hr0, hrt, hd, J, hj, hj', hcone⟩ := cmp (fun y => z (c • y)) (fun y => w (c • y))
    (hz.comp (contDiff_id.const_smul c)) (hs.comp (contDiff_id.const_smul c)) (by
      intro y hy
      have hy' : (c • y) 0 = 0 := by simp [hy]
      obtain ⟨hz0, hdz⟩ := hi _ hy'
      exact ⟨by simp [w, hz0, hy'], by rw [rc_coord, rc_coord, hdz, seed_deriv hG _ hy']⟩)
    x (by rw [hx]; norm_num) (by rwa [hcx])
  rw [hx] at hrt
  have hJ : J = 0 := le_antisymm (by simpa using hj') hj
  rw [hJ, sub_zero] at hcone
  have hscaled := rc_cone c x r hcone
  rw [hcx] at hscaled
  have htime : during (c • r) := by
    change -2 < p 0 * r 0 ∧ p 0 * r 0 < 122
    constructor
    · linarith [mul_lt_mul_of_pos_right ht.1 hr0]
    · linarith [mul_lt_mul_of_pos_right ht.2 hr0]
  have hh : rad (p - c • r) ≤ |p 0 - (c • r) 0| := by
    apply Real.sqrt_le_iff.mpr
    rw [sq_abs]
    exact ⟨abs_nonneg _, hscaled⟩
  have hdt : |p 0 - (c • r) 0| ≤ |p 0| := by
    change |p 0 - p 0 * r 0| ≤ |p 0|
    rw [← mul_one_sub, abs_mul, abs_of_pos (sub_pos.mpr hrt)]
    exact mul_le_of_le_one_right (abs_nonneg _) (by linarith)
  obtain ⟨h1,h2⟩ := abs_le.mp (((radial p _).trans hh).trans hdt)
  have hm : moat R H (c • r) := ⟨by linarith, by linarith⟩
  apply hd
  rw [rc_wave, rc_wave, hw _ htime hm, ld_wave_local (A := jInv I f 0) .rfl (he _ hm), wave_zero]

def strip (p : Point) := -3 < p 0 ∧ p 0 < 123

def wide (p : Point) := Real.smoothTransition (2*p 0 + 5) * Real.smoothTransition (245 - 2*p 0)

private theorem during_open {p : Point} (hp : during p) : ∀ᶠ q in 𝓝 p, during q :=
  ((continuous_apply (A := fun _ : Ix => ℝ) 0).tendsto p).eventually (Ioo_mem_nhds hp.1 hp.2)

private theorem extend {W : Scalar} (hs : ContDiffOn ℝ ∞ W {p | strip p}) :
    ContDiff ℝ ∞ (fun p => wide p * W p) ∧
    ∀ p, during p → (fun y => wide y * W y) =ᶠ[𝓝 p] W := by
  have hc : Continuous (fun p : Point => p 0) := continuous_apply _
  have hS : ContDiff ℝ ∞ Real.smoothTransition := Real.smoothTransition.contDiff
  have hw : ContDiff ℝ ∞ wide := (hS.comp (f := fun p : Point => 2*p 0 + 5) (by fun_prop)).mul
    (hS.comp (f := fun p : Point => 245 - 2*p 0) (by fun_prop))
  constructor
  · rw [contDiff_iff_contDiffAt]
    intro p
    by_cases hp : strip p
    · exact hw.contDiffAt.mul (hs.contDiffAt ((hc.tendsto p).eventually (Ioo_mem_nhds hp.1 hp.2)))
    apply (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
    unfold strip at hp
    push Not at hp
    by_cases hlo : -3 < p 0
    · filter_upwards [(hc.tendsto p).eventually (lt_mem_nhds (show 245/2 < p 0 by linarith [hp hlo]))] with q hq
      simp [wide, Real.smoothTransition.zero_of_nonpos (show 245 - 2*q 0 ≤ 0 by linarith)]
    · filter_upwards [(hc.tendsto p).eventually (gt_mem_nhds (show p 0 < -5/2 by linarith))] with q hq
      simp [wide, Real.smoothTransition.zero_of_nonpos (show 2*q 0 + 5 ≤ 0 by linarith)]
  · intro p hp
    filter_upwards [during_open hp] with q hq
    simp [wide, Real.smoothTransition.one_of_one_le (show 1 ≤ 2*q 0 + 5 by linarith [hq.1]),
      Real.smoothTransition.one_of_one_le (show 1 ≤ 245 - 2*q 0 by linarith [hq.2])]

/-- Data and coefficient tensor of the lift agree with those at a nearest image.
Only separation of nonzero images and comparison with the origin are used. -/
def Lift (I f : ℝ → ℝ) (m H : ℝ) (g G : Scalar) (A : Tensor) : Prop :=
  ∀ p : Point, ∃ c : Point, c 0 = 0 ∧ (c = 0 ∨ 2*H ≤ rad c) ∧ rad (p-c) ≤ rad p ∧
    A p = jInv I f m (p-c) ∧ G p = g (p-c)

private theorem Lift.central {I f : ℝ → ℝ} {m H : ℝ} {g G : Scalar} {A : Tensor}
    (L : Lift I f m H g G A) (p : Point) (hp : rad p < H) :
    A p = jInv I f m p ∧ G p = g p := by
  obtain ⟨c, _, hc, hb, ha, hg⟩ := L p
  rcases hc with rfl | hc
  · simpa using And.intro ha hg
  · linarith [(abs_le.mp (radial p c)).1]

private theorem Lift.outer {I f : ℝ → ℝ} {m H R : ℝ} {g G : Scalar} {A : Tensor}
    (L : Lift I f m H g G A) (P : Pulse I f) (hR : 18 < R)
    (hg : ∀ p, R < rad p → g p = 0) (p : Point) (hp : moat R H p) :
    A p = jInv I f 0 p ∧ G p = 0 := by
  obtain ⟨c, _, hc, _, ha, hG⟩ := L p
  have hr : R < rad (p-c) := by
    rcases hc with rfl | hc
    · simpa using hp.1
    · linarith [(abs_le.mp (radial p c)).1, hp.2]
  exact ⟨ha.trans (by simp [jInv, beta, P.exterior _ (hR.trans hr).le]), hG.trans (hg _ hr)⟩

/-- Localize a smooth lifted periodic solution on the extended strip. No
smallness or sign condition on m. The flat Comparison is #162 at drift 0. -/
theorem globalize {I f : ℝ → ℝ} {m H R : ℝ} {g G W : Scalar} {A : Tensor}
    (P : Pulse I f) (cmp : Comparison I f 0) (hR : 18 < R) (hH : R + 123 < H)
    (hg : ∀ p, R < rad p → g p = 0) (L : Lift I f m H g G A)
    (hG : ContDiff ℝ ∞ G) (hs : ContDiffOn ℝ ∞ W {p | strip p})
    (hi : ∀ p : Point, p 0 = 0 → W p = 0 ∧ coordD 0 W p = G p)
    (hw : ∀ p, strip p → divWave A W p = 0) :
    ∃ u : Scalar, ContDiff ℝ ∞ u ∧
      (∀ p : Point, p 0 = 0 → u p = 0 ∧ coordD 0 u p = g p) ∧
      (∀ p, slab p → divWave (jInv I f m) u p = 0) ∧
      (∀ p, R + |p 0| < rad p → u p = 0) ∧
      (∀ p, ¬during p → u p = 0) ∧
      (∀ p, slab p → rad p < H → u p = W p) := by
  let z : Scalar := fun p => wide p * W p
  obtain ⟨hz, he⟩ := extend hs
  have hz0 (p : Point) (hp : p 0 = 0) : z p = 0 ∧ coordD 0 z p = G p := by
    have hy : z =ᶠ[𝓝 p] W := he _ (by simp [during, hp])
    rw [hy.eq_of_nhds, ld_local hy]
    exact hi _ hp
  have hzflat (p : Point) (ht : during p) (hm : moat R H p) : divWave (jInv I f 0) z p = 0 := by
    have ha : A =ᶠ[𝓝 p] jInv I f 0 := by
      filter_upwards [moat_open hm] with q hq using (L.outer P hR hg q hq).1
    exact (ld_wave_local ha.symm (he _ ht)).trans (hw _ ⟨by linarith [ht.1], by linarith [ht.2]⟩)
  have hvan := exterior cmp hH hz hG hz0 (fun p h => (L.outer P hR hg p h).2) hzflat
  let b : Scalar := fun p => band (p 0) * z p
  have hb : ContDiff ℝ ∞ b := by
    have hS : ContDiff ℝ ∞ Real.smoothTransition := Real.smoothTransition.contDiff
    exact ((hS.comp (f := fun p : Point => p 0 + 2) (by fun_prop)).mul
      (hS.comp (f := fun p : Point => 122 - p 0) (by fun_prop))).mul hz
  let u : Scalar := fun p => if rad p < H then b p else 0
  have outside (p : Point) (ht : ¬during p) : u p = 0 := by
    unfold during at ht
    push Not at ht
    by_cases hlo : -2 < p 0
    · simp [u, b, band, Real.smoothTransition.zero_of_nonpos (show 122 - p 0 ≤ 0 by linarith [ht hlo])]
    · simp [u, b, band, Real.smoothTransition.zero_of_nonpos (show p 0 + 2 ≤ 0 by linarith)]
  have vanish (p : Point) (hr : R + |p 0| < rad p) : u p = 0 := by
    by_cases ht : during p
    · by_cases hp : rad p < H
      · have heq : z p = 0 := hvan p ht hp hr
        simp [u, hp, b, heq]
      · simp [u, hp]
    · exact outside _ ht
  have collar (p : Point) (hp : ¬rad p < H) : u =ᶠ[𝓝 p] fun _ => 0 := by
    filter_upwards [(radiusContinuous.tendsto p).eventually
      (lt_mem_nhds (show R + 123 < rad p by linarith))] with q hq
    by_cases ht : during q
    · exact vanish q (by linarith [abs_lt.mpr (show -123 < q 0 ∧ q 0 < 123 from
        ⟨by linarith [ht.1], by linarith [ht.2]⟩)])
    · exact outside q ht
  have inner (p : Point) (hp : rad p < H) : u =ᶠ[𝓝 p] b := by
    filter_upwards [(radiusContinuous.tendsto p).eventually (gt_mem_nhds hp)] with q hq
    exact ite_eq_left hq
  have agree (p : Point) (ht : slab p) (hp : rad p < H) : u =ᶠ[𝓝 p] W := by
    refine (inner p hp).trans (EventuallyEq.trans ?_ (he p ⟨by linarith [ht.1], by linarith [ht.2]⟩))
    have hc : Continuous (fun p : Point => p 0) := continuous_apply _
    filter_upwards [(hc.tendsto p).eventually (Ioo_mem_nhds ht.1 ht.2)] with q hq
    simp [b, band, z, Real.smoothTransition.one_of_one_le (show 1 ≤ q 0 + 2 by linarith [hq.1]),
      Real.smoothTransition.one_of_one_le (show 1 ≤ 122 - q 0 by linarith [hq.2])]
  refine ⟨u, ?_, ?_, ?_, vanish, outside, fun p ht hp => (agree p ht hp).eq_of_nhds⟩
  · rw [contDiff_iff_contDiffAt]
    intro p
    by_cases hp : rad p < H
    · exact hb.contDiffAt.congr_of_eventuallyEq (inner p hp)
    · exact contDiffAt_const.congr_of_eventuallyEq (collar p hp)
  · intro p ht
    by_cases hp : rad p < H
    · have h := agree p (by norm_num [slab, ht]) hp
      rw [h.eq_of_nhds, ld_local h, ← (L.central p hp).2]
      exact hi p ht
    · have h := collar p hp
      rw [h.eq_of_nhds, ld_local h, hg p (by linarith)]
      simp [coordD, deriv_const']
  · intro p ht
    by_cases hp : rad p < H
    · have ha : A =ᶠ[𝓝 p] jInv I f m := by
        filter_upwards [(radiusContinuous.tendsto p).eventually (gt_mem_nhds hp)] with q hq
          using (L.central q hq).1
      exact (ld_wave_local ha.symm (agree _ ht hp)).trans (hw _ ⟨by linarith [ht.1], by linarith [ht.2]⟩)
    · exact (ld_wave_local .rfl (collar _ hp)).trans (wave_zero _ _)


/-- Central half-open cube, with time left untouched. -/
def lattice (H : ℝ) (p : Point) : Point := fun i =>
  if i = 0 then 0 else (2*H) * (⌊p i / (2*H) + 1/2⌋ : ℤ)

def fold (H : ℝ) (p : Point) := p - lattice H p

def cube (H : ℝ) (p : Point) : Prop := ∀ i : Ix, i ≠ 0 → |p i| ≤ H

def periodic {E : Type*} (H : ℝ) (F : Point → E) : Prop :=
  ∀ i : Ix, i ≠ 0 → Function.Periodic F ((2*H) • Pi.single i (1:ℝ))

private theorem rad_coord (p : Point) (i : Ix) (hi : i ≠ 0) : |p i| ≤ rad p := by
  apply Real.le_sqrt_of_sq_le
  rw [sq_abs]
  fin_cases i
  · exact (hi rfl).elim
  · change p 1 ^ 2 ≤ _
    linarith [sq_nonneg (p 2), sq_nonneg (p 3)]
  · change p 2 ^ 2 ≤ _
    linarith [sq_nonneg (p 1), sq_nonneg (p 3)]
  · change p 3 ^ 2 ≤ _
    linarith [sq_nonneg (p 1), sq_nonneg (p 2)]

theorem fold_cube {H : ℝ} (hH : 0 < H) (p : Point) : cube H (fold H p) := by
  intro i hi
  have h : 0 < 2*H := by positivity
  let k := ⌊p i / (2*H) + 1/2⌋
  have h₁ : (k:ℝ) - 1/2 ≤ p i / (2*H) := by linarith [show (k:ℝ) ≤ p i / (2*H) + 1/2 from Int.floor_le _]
  have h₂ : p i / (2*H) < (k:ℝ) + 1/2 := by linarith [show p i / (2*H) + 1/2 < (k:ℝ) + 1 from Int.lt_floor_add_one _]
  simp only [fold, Pi.sub_apply, lattice, ite_eq_right hi]
  change |p i - 2*H*(k:ℝ)| ≤ H
  exact abs_le.mpr ⟨by linarith [(div_lt_iff₀ h).mp h₂, (le_div_iff₀ h).mp h₁],
    by linarith [(div_lt_iff₀ h).mp h₂, (le_div_iff₀ h).mp h₁]⟩

private theorem lattice_gap {H : ℝ} (hH : 0 < H) (p q : Point) (i : Ix)
    (hne : lattice H p i ≠ lattice H q i) : 2*H ≤ |lattice H p i - lattice H q i| := by
  have hi : i ≠ 0 := by intro he; simp [lattice, he] at hne
  simp only [lattice, ite_eq_right hi] at hne ⊢
  let k := ⌊p i/(2*H) + 1/2⌋ - ⌊q i/(2*H) + 1/2⌋
  have hk : k ≠ 0 := by
    intro he
    exact hne (by rw [sub_eq_zero.mp he])
  have ha : (1:ℝ) ≤ |(k:ℝ)| := by exact_mod_cast Int.one_le_abs hk
  rw [← mul_sub, ← Int.cast_sub, abs_mul, abs_of_pos (show 0 < 2*H by positivity)]
  exact le_mul_of_one_le_right (by positivity) ha

private theorem lattice_zero (H : ℝ) : lattice H 0 = 0 := by
  funext i
  have h : ⌊(1:ℝ)/2⌋ = 0 := Int.floor_eq_zero_iff.mpr (by norm_num)
  simp only [lattice, Pi.zero_apply, zero_div, zero_add, h, Int.cast_zero, mul_zero, ite_self]

private theorem lattice_bound {H : ℝ} (hH : 0 < H) (p : Point) (i : Ix)
    (hne : lattice H p i ≠ 0) : 2*H ≤ |lattice H p i| := by
  simpa [lattice_zero] using lattice_gap hH p 0 i (by simpa [lattice_zero] using hne)

private theorem nearest {H : ℝ} (hH : 0 < H) (p : Point) : rad (fold H p) ≤ rad p := by
  have hs (i : Ix) (hi : i ≠ 0) : (fold H p i)^2 ≤ (p i)^2 := by
    rw [sq_le_sq]
    by_cases hc : lattice H p i = 0
    · simp [fold, hc]
    · have hb := fold_cube hH p i hi
      change |p i - lattice H p i| ≤ H at hb
      have ht := abs_sub_abs_le_abs_sub (lattice H p i) (p i)
      rw [abs_sub_comm] at ht
      exact hb.trans (by linarith [lattice_bound hH p i hc])
  exact Real.sqrt_le_sqrt (add_le_add (add_le_add (hs 1 (by decide)) (hs 2 (by decide))) (hs 3 (by decide)))

theorem fold_periodic {H : ℝ} (hH : 0 < H) : periodic H (fold H) := by
  intro i hi p
  funext j
  by_cases he : j = i
  · subst j
    have ha : (p i + 2*H)/(2*H) + 1/2 = p i/(2*H) + 1/2 + 1 := by
      rw [add_div, div_self (by positivity : 2*H ≠ 0)]
      ring
    simp only [fold, lattice, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
      Pi.single_eq_same, ite_eq_right hi, mul_one, ha, Int.floor_add_one, Int.cast_add, Int.cast_one]
    ring
  · simp [fold, lattice, Pi.single_eq_of_ne he]

theorem as_lift {H : ℝ} (hH : 0 < H) (I f : ℝ → ℝ) (m : ℝ) (g : Scalar) :
    Lift I f m H g (g ∘ fold H) (jInv I f m ∘ fold H) := by
  intro p
  refine ⟨lattice H p, by simp [lattice], ?_, nearest hH p, rfl, rfl⟩
  by_cases hz : lattice H p = 0
  · exact Or.inl hz
  · right
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hz
    have hi0 : i ≠ 0 := by intro he; simp [he, lattice] at hi
    exact (lattice_bound hH p i hi).trans (rad_coord _ i hi0)

/-- Use one fixed lattice point from a neighboring tile. If the nearest
lattice point differs, then both representatives are outside the support. -/
private theorem chart {H R : ℝ} (hH : 0 < H) {F : Scalar} (hf : ∀ p, R < rad p → F p = 0)
    (p q : Point) (hq : ∀ i : Ix, i ≠ 0 → |q i - lattice H p i| < 2*H-R) :
    (F ∘ fold H) q = F (q - lattice H p) := by
  by_cases he : lattice H q = lattice H p
  · simp [fold, he]
  obtain ⟨i, hi⟩ := Function.ne_iff.mp he
  have hi0 : i ≠ 0 := by intro he; simp [he, lattice] at hi
  have hgap := lattice_gap hH q p i hi
  have ht := abs_sub_le (lattice H q i) (q i) (lattice H p i)
  rw [abs_sub_comm (lattice H q i) (q i)] at ht
  have hb := fold_cube hH q i hi0
  change |q i - lattice H q i| ≤ H at hb
  have h1 : R < rad (fold H q) := lt_of_lt_of_le
    (show R < |q i - lattice H q i| by linarith [hq i hi0]) (rad_coord (fold H q) i hi0)
  have h2 : R < rad (q - lattice H p) := lt_of_lt_of_le
    (show R < |q i - lattice H p i| by linarith [hq i hi0]) (rad_coord (q - lattice H p) i hi0)
  exact (hf _ h1).trans (hf _ h2).symm

private theorem chart_near {H R : ℝ} (hH : 0 < H) (hR : R < H) {F : Scalar}
    (hf : ∀ p, R < rad p → F p = 0) (p x : Point) (hx : cube H (x - lattice H p)) :
    F ∘ fold H =ᶠ[𝓝 x] fun y => F (y - lattice H p) := by
  have h : ∀ᶠ y in 𝓝 x, ∀ i : Ix, i ≠ 0 → |y i - lattice H p i| < 2*H-R := by
    rw [Filter.eventually_all]
    intro i
    by_cases hi : i = 0
    · exact Eventually.of_forall fun _ hne => (hne hi).elim
    have hc : Continuous (fun y : Point => |y i - lattice H p i|) := by fun_prop
    have hl : |x i - lattice H p i| < 2*H-R := (hx i hi).trans_lt (by linarith)
    exact ((hc.tendsto x).eventually (gt_mem_nhds hl)).mono fun _ h => fun _ => h
  exact h.mono fun y hy => chart hH hf p y hy

/-- In particular the composed function is smooth at the discontinuities
of the floor map. No claim of continuity for fold itself is used. -/
theorem periodize_smooth {H R : ℝ} (hH : 0 < H) (hR : R < H) {F : Scalar}
    (hs : ContDiff ℝ ∞ F) (hf : ∀ p, R < rad p → F p = 0) : ContDiff ℝ ∞ (F ∘ fold H) := by
  apply contDiff_iff_contDiffAt.mpr
  intro x
  have he := chart_near hH hR hf x x (fold_cube hH x)
  exact (hs.comp (f := fun y => y - lattice H x) (by fun_prop)).contDiffAt.congr_of_eventuallyEq he

theorem central {H R : ℝ} (hH : 0 < H) (hR : R < H) {F : Scalar}
    (hf : ∀ p, R < rad p → F p = 0) (x : Point) (hx : cube H x) :
    F ∘ fold H =ᶠ[𝓝 x] F := by
  simpa only [lattice_zero, sub_zero] using chart_near hH hR hf 0 x (by simpa only [lattice_zero, sub_zero] using hx)

private theorem smooth_inverse {I f : ℝ → ℝ} {m H : ℝ}
    (hb : ContDiff ℝ ∞ (beta I f m ∘ fold H)) : ContDiff ℝ ∞ (jInv I f m ∘ fold H) := by
  rw [contDiff_pi]
  intro i
  rw [contDiff_pi]
  intro j
  have hn := hb.neg
  have hr : ContDiff ℝ ∞ (fun p => (1:ℝ) - (beta I f m (fold H p))^2) :=
    contDiff_const.sub (hb.pow 2)
  fin_cases i <;> fin_cases j <;> first | exact hn | exact hr | exact contDiff_const

/-- All inputs needed from spatial periodization. The chart and collar include
germs at every point of the closed cube, not merely almost everywhere. -/
structure Prepared (I f : ℝ → ℝ) (m H R : ℝ) (g G B : Scalar) (A : Tensor) : Prop where
  lift : Lift I f m H g G A
  gSmooth : ContDiff ℝ ∞ G
  bSmooth : ContDiff ℝ ∞ B
  aSmooth : ContDiff ℝ ∞ A
  gPeriodic : periodic H G
  bPeriodic : periodic H B
  aPeriodic : periodic H A
  inverse : ∀ p, A p = ![![-1, -B p, 0, 0], ![-B p, 1 - (B p)^2, 0, 0],
    ![0, 0, 1, 0], ![0, 0, 0, 1]]
  agree : ∀ p, cube H p → G =ᶠ[𝓝 p] g ∧ B =ᶠ[𝓝 p] beta I f m ∧ A =ᶠ[𝓝 p] jInv I f m
  collar : ∀ p, cube H p → R < rad p →
    G =ᶠ[𝓝 p] (fun _ => 0) ∧ B =ᶠ[𝓝 p] (fun _ => 0) ∧ A =ᶠ[𝓝 p] (fun _ => minkShift 0)

theorem prepare {I f : ℝ → ℝ} (P : Pulse I f) (m : ℝ) {H R : ℝ}
    (hR : 18 < R) (hH : R < H) {g : Scalar} (hs : ContDiff ℝ ∞ g)
    (hg : ∀ p, R < rad p → g p = 0) :
    Prepared I f m H R g (g ∘ fold H) (beta I f m ∘ fold H) (jInv I f m ∘ fold H) := by
  have h0 : 0 < H := by linarith
  have hβ (p : Point) (hp : R < rad p) : beta I f m p = 0 := by
    simp [beta, P.exterior _ (hR.trans hp).le]
  have hsb := periodize_smooth h0 hH (beta_smooth P m) hβ
  have he (p : Point) (hp : cube H p) : jInv I f m ∘ fold H =ᶠ[𝓝 p] jInv I f m := by
    filter_upwards [central h0 hH hβ p hp] with q hq
    change beta I f m (fold H q) = beta I f m q at hq
    simp only [Function.comp_apply, jInv, hq]
  refine ⟨as_lift h0 I f m g, periodize_smooth h0 hH hs hg, hsb, smooth_inverse hsb,
    (fun i hi => (fold_periodic h0 i hi).comp g),
    (fun i hi => (fold_periodic h0 i hi).comp (beta I f m)),
    (fun i hi => (fold_periodic h0 i hi).comp (jInv I f m)),
    (fun _ => rfl), (fun p hp => ⟨central h0 hH hg p hp, central h0 hH hβ p hp, he p hp⟩), ?_⟩
  intro p hp hr
  have hc : Continuous rad := by unfold rad; fun_prop
  have hm := (hc.tendsto p).eventually (lt_mem_nhds hr)
  refine ⟨(central h0 hH hg p hp).trans (hm.mono hg),
    (central h0 hH hβ p hp).trans (hm.mono hβ), (he p hp).trans ?_⟩
  filter_upwards [hm] with q hq
  simp [jInv, hβ q hq, minkShift]


/-- Periodize before solving. No lift or support conclusions are supplied by
an oracle: it suffices to solve the scalar equation with the explicit data
and coefficient on the extended strip. -/
theorem from_periodic {I f : ℝ → ℝ} (P : Pulse I f) (cmp : Comparison I f 0) (m : ℝ)
    {H R : ℝ} (hR : 18 < R) (hH : R + 123 < H) {g W : Scalar}
    (hgs : ContDiff ℝ ∞ g) (hg : ∀ p, R < rad p → g p = 0)
    (hs : ContDiffOn ℝ ∞ W {p | strip p})
    (hi : ∀ p : Point, p 0 = 0 → W p = 0 ∧ coordD 0 W p = g (fold H p))
    (hw : ∀ p, strip p → divWave (jInv I f m ∘ fold H) W p = 0) :
    ∃ u : Scalar, ContDiff ℝ ∞ u ∧
      (∀ p : Point, p 0 = 0 → u p = 0 ∧ coordD 0 u p = g p) ∧
      (∀ p, slab p → divWave (jInv I f m) u p = 0) ∧
      (∀ p, R + |p 0| < rad p → u p = 0) ∧
      (∀ p, ¬during p → u p = 0) ∧
      (∀ p, slab p → rad p < H → u p = W p) := by
  have h := prepare P m hR (show R < H by linarith) hgs hg
  exact globalize P cmp hR hH hg h.lift h.gSmooth hs hi hw

def xyz (p : Point) : Fin 3 → ℝ := ![p 1, p 2, p 3]

theorem compact_prepare {I f : ℝ → ℝ} (P : Pulse I f) {g : (Fin 3 → ℝ) → ℝ}
    (hs : ContDiff ℝ ∞ g) (hk : HasCompactSupport g) :
    ∃ R : ℝ, 18 < R ∧ ContDiff ℝ ∞ (g ∘ xyz) ∧ (∀ p, R < rad p → (g ∘ xyz) p = 0) ∧
      ∀ m : ℝ, Prepared I f m (R+124) R (g ∘ xyz) ((g ∘ xyz) ∘ fold (R+124))
        (beta I f m ∘ fold (R+124)) (jInv I f m ∘ fold (R+124)) := by
  let r := fun x : Fin 3 → ℝ => Real.sqrt (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2)
  have hc : Continuous r := by unfold r; fun_prop
  obtain ⟨M, hM⟩ := hk.isCompact.exists_bound_of_continuousOn hc.continuousOn
  let R := max M 19
  have hr : 18 < R := by unfold R; exact lt_of_lt_of_le (by norm_num) (le_max_right _ _)
  have hx : ContDiff ℝ ∞ xyz := by
    rw [contDiff_pi]
    intro i
    fin_cases i <;> simp [xyz] <;> fun_prop
  have hg (p : Point) (hp : R < rad p) : (g ∘ xyz) p = 0 := by
    by_contra hn
    have h := hM (xyz p) (subset_closure (show xyz p ∈ Function.support g from hn))
    have hle : rad p ≤ M := le_trans (le_abs_self (r (xyz p))) (by simpa only [Real.norm_eq_abs] using h)
    exact not_lt_of_ge (hle.trans (le_max_left _ _)) hp
  exact ⟨R, hr, hs.comp hx, hg, fun m => prepare P m hr (by linarith) (hs.comp hx) hg⟩

end PulseCollar
end
end Mission

open Filter Topology intervalIntegral
open scoped BoundedContinuousFunction NNReal ContDiff
noncomputable section
namespace Mission.Galerkin

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- An unbounded principal operator may be controlled only in quadratic form.
No bound on the norm of F (or F') is needed. -/
theorem energy_bound {T K δ : ℝ} (hT : 0 ≤ T) (hK : 0 ≤ K) (hδ : 0 ≤ δ)
    (V F R : ℝ → E) (hinit : ‖V 0‖ ≤ δ)
    (hd : ∀ t ∈ Set.Icc (0:ℝ) T, HasDerivAt V (F t + R t) t)
    (hform : ∀ t ∈ Set.Icc (0:ℝ) T, 2 * inner ℝ (V t) (F t) ≤ K * ‖V t‖ ^ 2)
    (hres : ∀ t ∈ Set.Icc (0:ℝ) T, ‖R t‖ ≤ δ)
    (t : ℝ) (ht : t ∈ Set.Icc (0:ℝ) T) :
    ‖V t‖ ≤ Real.sqrt (2 * Real.exp ((K+1)*T)) * δ := by
  let W (s : ℝ) := (‖V s‖^2 + δ^2) / Real.exp ((K+1)*s)
  let W' (s : ℝ) := (2 * inner ℝ (V s) (F s + R s) * Real.exp ((K+1)*s) -
    (‖V s‖^2 + δ^2) * (Real.exp ((K+1)*s) * (K+1))) / Real.exp ((K+1)*s)^2
  have derivW (s : ℝ) (hs : s ∈ Set.Icc (0:ℝ) T) : HasDerivAt W (W' s) s := by
    have he : HasDerivAt (fun x => Real.exp ((K+1)*x)) (Real.exp ((K+1)*s)*(K+1)) s := by
      simpa using ((hasDerivAt_id s).const_mul (K+1)).exp
    exact (((hd s hs).norm_sq).add_const (δ^2)).div he (Real.exp_pos _).ne'
  have anti : AntitoneOn W (Set.Icc (0:ℝ) T) := by
    apply antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc 0 T)
      (fun s hs => (derivW s hs).continuousAt.continuousWithinAt)
      (fun s hs => (derivW s (interior_subset hs)).hasDerivWithinAt)
    intro s hs
    have hs' := interior_subset hs
    have hinner : inner ℝ (V s) (R s) ≤ ‖V s‖ * δ :=
      (le_abs_self _).trans ((abs_real_inner_le_norm _ _).trans
        (mul_le_mul_of_nonneg_left (hres s hs') (norm_nonneg _)))
    have hx : 2 * inner ℝ (V s) (F s + R s) ≤ (‖V s‖^2 + δ^2) * (K+1) := by
      rw [inner_add_right]
      nlinarith [hform s hs', sq_nonneg (‖V s‖-δ), mul_nonneg hK (sq_nonneg δ)]
    apply div_nonpos_of_nonpos_of_nonneg _ (sq_nonneg _)
    apply sub_nonpos.mpr
    rw [mul_comm (Real.exp _), ← mul_assoc]
    exact mul_le_mul_of_nonneg_right hx (Real.exp_pos _).le
  have hw := anti (show (0:ℝ) ∈ Set.Icc 0 T from ⟨le_rfl, hT⟩) ht ht.1
  simp only [W, mul_zero, Real.exp_zero, div_one] at hw
  have he := Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left ht.2 (show 0 ≤ K+1 by linarith))
  have hy : ‖V t‖^2 + δ^2 ≤ (2*δ^2) * Real.exp ((K+1)*T) :=
    ((div_le_iff₀ (Real.exp_pos _)).mp hw).trans
      (mul_le_mul (by nlinarith [norm_nonneg (V 0)]) he (Real.exp_pos _).le (by positivity))
  apply le_of_sq_le_sq _ (by positivity)
  rw [mul_pow, Real.sq_sqrt (by positivity)]
  nlinarith [sq_nonneg δ]

/-- From uniform projected defects in a fixed Sobolev Hilbert space to a
continuous limit and an explicit uniform tail estimate. -/
theorem uniform_limit [CompleteSpace E] {T K : ℝ} (hT : 0 ≤ T) (hK : 0 ≤ K)
    (V F R : ℕ → ℝ → E) (v : E) (e : ℕ → ℝ)
    (he : ∀ n, 0 ≤ e n) (he0 : Tendsto e atTop (𝓝 0))
    (hi : ∀ N n, N ≤ n → ‖V n 0 - v‖ ≤ e N)
    (hd : ∀ n t, t ∈ Set.Icc (0:ℝ) T → HasDerivAt (V n) (F n t + R n t) t)
    (hf : ∀ n m t, t ∈ Set.Icc (0:ℝ) T →
      2 * inner ℝ (V n t - V m t) (F n t - F m t) ≤ K * ‖V n t - V m t‖^2)
    (hr : ∀ N n, N ≤ n → ∀ t ∈ Set.Icc (0:ℝ) T, ‖R n t‖ ≤ e N) :
    ∃ W : ℝ → E, ContinuousOn W (Set.Icc 0 T) ∧ W 0 = v ∧
      TendstoUniformlyOn V W atTop (Set.Icc 0 T) ∧
      ∀ n t, t ∈ Set.Icc (0:ℝ) T →
        ‖W t - V n t‖ ≤ Real.sqrt (2 * Real.exp ((K+1)*T)) * (2 * e n) := by
  let b (n : ℕ) := Real.sqrt (2 * Real.exp ((K+1)*T)) * (2 * e n)
  have hb : Tendsto b atTop (𝓝 0) := by
    simpa [b] using (he0.const_mul (2:ℝ)).const_mul (Real.sqrt (2 * Real.exp ((K+1)*T)))
  have pair (t : ℝ) (ht : t ∈ Set.Icc (0:ℝ) T) (n m N : ℕ) (hn : N ≤ n) (hm : N ≤ m) :
      dist (V n t) (V m t) ≤ b N := by
    rw [dist_eq_norm]
    apply energy_bound hT hK (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) (he N))
      (fun x => V n x - V m x) (fun x => F n x - F m x) (fun x => R n x - R m x)
      _ _ (hf n m) _ t ht
    · rw [← sub_sub_sub_cancel_right (V n 0) (V m 0) v]
      exact (norm_sub_le _ _).trans (by linarith [hi N n hn, hi N m hm])
    · intro s hs
      simpa only [Pi.sub_def, add_sub_add_comm] using (hd n s hs).sub (hd m s hs)
    · intro s hs
      exact (norm_sub_le _ _).trans (by linarith [hr N n hn s hs, hr N m hm s hs])
  have ex (t : ℝ) : ∃ y : E, t ∈ Set.Icc (0:ℝ) T → Tendsto (fun n => V n t) atTop (𝓝 y) := by
    by_cases ht : t ∈ Set.Icc (0:ℝ) T
    · obtain ⟨y, hy⟩ := cauchySeq_tendsto_of_complete (u := fun n => V n t)
        (cauchySeq_of_le_tendsto_0 b (pair t ht) hb)
      exact ⟨y, fun _ => hy⟩
    · exact ⟨v, fun h => (ht h).elim⟩
  choose W hW using ex
  have tail (n : ℕ) (t : ℝ) (ht : t ∈ Set.Icc (0:ℝ) T) : dist (W t) (V n t) ≤ b n := by
    apply le_of_tendsto ((hW t ht).dist (tendsto_const_nhds (x := V n t)))
    exact (eventually_ge_atTop n).mono fun m hm => pair t ht m n n hm le_rfl
  have hu : TendstoUniformlyOn V W atTop (Set.Icc 0 T) := by
    rw [Metric.tendstoUniformlyOn_iff]
    intro ε hε
    exact (hb.eventually (gt_mem_nhds hε)).mono fun n hn t ht => (tail n t ht).trans_lt hn
  refine ⟨W, hu.continuousOn (Eventually.frequently (Eventually.of_forall fun n t ht =>
    (hd n t ht).continuousAt.continuousWithinAt)), ?_, hu, ?_⟩
  · apply dist_le_zero.mp
    have h := (hW 0 ⟨le_rfl, hT⟩).dist (tendsto_const_nhds (x := v))
    exact le_of_tendsto_of_tendsto h he0 (Eventually.of_forall fun n => by
      simpa only [dist_eq_norm] using hi n n le_rfl)
  · exact fun n t ht => by simpa only [dist_eq_norm] using tail n t ht

end Mission.Galerkin
namespace Mission.PulseModes

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

omit [CompleteSpace E] in
private lemma integral_control {B d t : ℝ} (hd : 0 ≤ d)
    (g : ℝ → E) (hg : ∀ s, ‖g s‖ ≤ Real.exp (2 * B * |s|) * B * d) :
    ‖∫ s in (0:ℝ)..t, g s‖ ≤ Real.exp (2 * B * |t|) * (1/2) * d := by
  have aux (a : ℝ) (ha : 0 ≤ a) (f : ℝ → E)
      (hf : ∀ s, ‖f s‖ ≤ Real.exp (2 * B * |s|) * B * d) :
      ‖∫ s in (0:ℝ)..a, f s‖ ≤ Real.exp (2 * B * a) * (1/2) * d := by
    let F (s : ℝ) := Real.exp (2 * B * s) * (1/2) * d
    let F' (s : ℝ) := Real.exp (2 * B * s) * B * d
    have hF' : IntervalIntegrable F' MeasureTheory.volume 0 a :=
      (show Continuous F' by unfold F'; fun_prop).intervalIntegrable _ _
    have hF (s : ℝ) : HasDerivAt F (F' s) s := by
      unfold F F'
      convert (((hasDerivAt_id' s).const_mul (2*B)).exp.mul_const (1/2)).mul_const d using 1
      ring
    refine (norm_integral_le_of_norm_le (g := F') ha
      (Eventually.of_forall (fun s hs => ?_)) hF').trans ?_
    · simpa only [F', abs_of_pos hs.1] using hf s
    · rw [integral_eq_sub_of_hasDerivAt (fun s _ => hF s) hF']
      exact sub_le_self _ (by unfold F; positivity)
  rcases le_total 0 t with ht|ht
  · rw [abs_of_nonneg ht]; exact aux t ht g hg
  · rw [abs_of_nonpos ht, integral_symm, norm_neg]
    have h := aux (-t) (neg_nonneg.mpr ht) (fun s => g (-s))
      (fun s => by simpa only [abs_neg] using hg (-s))
    simpa only [integral_comp_neg, neg_neg, neg_zero] using h

/-- Global non-autonomous linear ODE via exponentially weighted bounded functions.
No uniform-in-dimension bound on B is required. -/
theorem solve_linear (A : ℝ → E →L[ℝ] E) (hA : Continuous A)
    {B : ℝ} (hB : 0 ≤ B) (hbound : ∀ t, ‖A t‖ ≤ B) (x : E) :
    ∃ y : ℝ → E, y 0 = x ∧ ∀ t, HasDerivAt y (A t (y t)) t := by
  let w (s : ℝ) := Real.exp (2 * B * |s|)
  have hw : Continuous w := by unfold w; fun_prop
  have wp (t : ℝ) : 0 < w t := Real.exp_pos _
  let G (y : ℝ →ᵇ E) (s : ℝ) := A s (w s • y s)
  have hG (y : ℝ →ᵇ E) : Continuous (G y) :=
    hA.clm_apply (hw.smul y.continuous)
  let H (y : ℝ →ᵇ E) (t : ℝ) := x + ∫ s in (0:ℝ)..t, G y s
  have dH (y : ℝ →ᵇ E) (t : ℝ) : HasDerivAt (H y) (G y t) t :=
    (integral_hasDerivAt_right ((hG y).intervalIntegrable 0 t)
      (hG y).stronglyMeasurable.stronglyMeasurableAtFilter
      (hG y).continuousAt).const_add x
  let U (y : ℝ →ᵇ E) (t : ℝ) := (w t)⁻¹ • H y t
  have cU (y : ℝ →ᵇ E) : Continuous (U y) :=
    (hw.inv₀ fun t => (wp t).ne').smul (continuous_iff_continuousAt.mpr
      fun t => (dH y t).continuousAt)
  have lip (y z : ℝ →ᵇ E) (t : ℝ) : dist (U y t) (U z t) ≤ (1/2) * dist y z := by
    unfold U H
    rw [dist_eq_norm, ← smul_sub, add_sub_add_left_eq_sub,
      ← integral_sub ((hG y).intervalIntegrable _ _) ((hG z).intervalIntegrable _ _),
      norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr (wp t).le),
      inv_mul_le_iff₀ (wp t), ← mul_assoc]
    apply integral_control dist_nonneg
    intro s
    unfold G
    rw [← map_sub, ← smul_sub]
    refine ((A s).le_opNorm _).trans ?_
    rw [norm_smul, Real.norm_of_nonneg (wp s).le, ← dist_eq_norm]
    have hh : dist (y s) (z s) ≤ dist y z := BoundedContinuousFunction.dist_coe_le_dist s
    calc
      _ ≤ B * (w s * dist y z) := mul_le_mul (hbound s)
        (mul_le_mul_of_nonneg_left hh (wp s).le) (by positivity) hB
      _ = _ := by unfold w; ring
  have bd (y : ℝ →ᵇ E) (t : ℝ) : ‖U y t‖ ≤ (1/2) * dist y 0 + ‖x‖ := by
    have hu : ‖U 0 t‖ ≤ ‖x‖ := by
      have hz (s : ℝ) : G 0 s = 0 := by
        change A s (w s • (0:E)) = 0
        rw [smul_zero, map_zero]
      simp only [U, H, hz,
        intervalIntegral.integral_zero, add_zero, norm_smul,
        Real.norm_of_nonneg (inv_nonneg.mpr (wp t).le)]
      exact mul_le_of_le_one_left (norm_nonneg _) (inv_le_one_of_one_le₀
        (Real.one_le_exp (show 0 ≤ 2 * B * |t| by positivity)))
    simpa only [dist_zero_right] using
      (dist_triangle (U y t) (U 0 t) 0).trans (add_le_add (lip y 0 t) (by simpa using hu))
  let P (y : ℝ →ᵇ E) := BoundedContinuousFunction.mkOfBound ⟨U y, cU y⟩
    ((1/2) * dist y 0 + ‖x‖ + ((1/2) * dist y 0 + ‖x‖))
    (fun s t => (dist_le_norm_add_norm _ _).trans (add_le_add (bd y s) (bd y t)))
  have hc : ContractingWith (1/2 : ℝ≥0) P := by
    refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun y z => ?_⟩
    rw [BoundedContinuousFunction.dist_le (by positivity)]
    intro t
    change dist (U y t) (U z t) ≤ _
    simpa using lip y z t
  let y := ContractingWith.fixedPoint P hc
  have hy (t : ℝ) : (w t)⁻¹ • H y t = y t :=
    congrArg (fun f : ℝ →ᵇ E => f t) hc.fixedPoint_isFixedPt
  refine ⟨H y, by simp [H], fun t => ?_⟩
  have hw' : w t • y t = H y t := by
    rw [← hy t, smul_inv_smul₀ (wp t).ne']
  rw [← hw']
  exact dH y t

/-- Time separated smooth coefficients: the stationary part and the cutoff part. -/
theorem pulse_ode {I f : ℝ → ℝ} (h : Pulse I f) (m : ℝ)
    (D C : E →L[ℝ] E) (x : E) :
    ∃ y : ℝ → E, ContDiff ℝ ∞ y ∧ y 0 = x ∧
      ∀ t, HasDerivAt y (D (y t) - (m * deriv I t) • C (y t)) t := by
  let A (t : ℝ) := D - (m * deriv I t) • C
  have hc : ContDiff ℝ ∞ (deriv I) := (contDiff_infty_iff_deriv.mp h.smooth).2
  have hA : ContDiff ℝ ∞ A := contDiff_const.sub ((contDiff_const.mul hc).smul contDiff_const)
  obtain ⟨B, hb⟩ := (isCompact_Icc (a := (100:ℝ)) (b := 101)).exists_bound_of_continuousOn
    hA.continuous.continuousOn
  have hbound (t : ℝ) : ‖A t‖ ≤ max ‖D‖ B := by
    by_cases ht : t ∈ Set.Icc (100:ℝ) 101
    · exact (hb t ht).trans (le_max_right _ _)
    have hz : deriv I t = 0 := by
      rcases not_and_or.mp ht with ht|ht
      · have he : I =ᶠ[𝓝 t] fun _ => 0 := (gt_mem_nhds (lt_of_not_ge ht)).mono
          (fun x hx => h.early x (le_of_lt hx))
        rw [he.deriv_eq, deriv_const]
      · have he : I =ᶠ[𝓝 t] fun _ => 1 := (lt_mem_nhds (lt_of_not_ge ht)).mono
          (fun x hx => h.late x (le_of_lt hx))
        rw [he.deriv_eq, deriv_const]
    simp [A, hz]
  obtain ⟨y, h0, hy⟩ := solve_linear A hA.continuous
    ((norm_nonneg _).trans (le_max_left _ _)) hbound x
  refine ⟨y, contDiff_infty.mpr ?_, h0, hy⟩
  intro n
  have dy : Differentiable ℝ y := fun t => (hy t).differentiableAt
  induction n with
  | zero => simpa using dy.continuous
  | succ n ih =>
    rw [Nat.cast_succ, contDiff_succ_iff_deriv]
    refine ⟨dy, by simp, ?_⟩
    rw [show deriv y = (fun t => A t (y t)) from funext fun t => (hy t).deriv]
    exact (contDiff_infty.mp hA n).clm_apply ih

abbrev Space := Fin 3 → ℝ
abbrev Mode := Fin 3 → ℤ

def cube (n : ℕ) : Finset Mode := Fintype.piFinset fun _ => Finset.Icc (-(n:ℤ)) (n:ℤ)

abbrev State (n : ℕ) := ↥(cube n) → Bool → ℂ

def freq (L : ℝ) (k : Mode) (i : Fin 3) : ℂ :=
  Complex.I * ((2 * Real.pi / L * k i : ℝ) : ℂ)

/-- False indexes displacement, true the normal velocity. -/
def free (L : ℝ) (n : ℕ) : State n →ₗ[ℂ] State n where
  toFun y k b := if b then ∑ i, freq L k i * (freq L k i * y k false) else y k true
  map_add' y z := by
    funext k b
    cases b <;> simp [mul_add, Finset.sum_add_distrib]
  map_smul' a y := by
    funext k b
    cases b <;> simp [Finset.mul_sum, mul_left_comm]

def shift (L : ℝ) (F : Mode → ℂ) (n : ℕ) : State n →ₗ[ℂ] State n where
  toFun y k b := if b then freq L k 0 * ∑ l : ↥(cube n), F (k.val - l.val) * y l true
    else ∑ l : ↥(cube n), F (k.val - l.val) * (freq L l 0 * y l false)
  map_add' y z := by
    funext k b
    cases b <;> simp [mul_add, Finset.sum_add_distrib]
  map_smul' a y := by
    funext k b
    cases b <;> simp [Finset.mul_sum, mul_left_comm]

def Z {n : ℕ} (L : ℝ) (y : State n) (k : ↥(cube n)) (i : Fin 3) :=
  freq L k i * y k false

/-- The three rows are Nw=V, NV=div Z−β₁V, NZᵢ=∂ᵢV−βᵢZ₁,
with the last two variable products differentiated in conservative form
using the exact gradient constraint on every mode. -/
def Equations {n : ℕ} (L : ℝ) (F : Mode → ℂ) (c : ℝ → ℝ) (y : ℝ → State n) : Prop :=
  ∀ (t : ℝ) (k : ↥(cube n)),
    HasDerivAt (fun s => y s k false)
      (y t k true - c t * ∑ l : ↥(cube n), F (k.val - l.val) * Z L (y t) l 0) t ∧
    HasDerivAt (fun s => y s k true)
      ((∑ i, freq L k i * Z L (y t) k i) -
        c t * (freq L k 0 * ∑ l : ↥(cube n), F (k.val - l.val) * y t l true)) t ∧
    ∀ i : Fin 3, HasDerivAt (fun s => Z L (y s) k i)
      (freq L k i * y t k true -
        c t * (freq L k i * ∑ l : ↥(cube n), F (k.val - l.val) * Z L (y t) l 0)) t

def init (G : Mode → ℂ) (n : ℕ) : State n := fun k b => if b then G k else 0

def rhs {n : ℕ} (L : ℝ) (F : Mode → ℂ) (a : ℝ) (x : State n) : State n :=
  free L n x - a • shift L F n x

theorem modes {I f : ℝ → ℝ} (h : Pulse I f) (m L : ℝ) (F G : Mode → ℂ) (n : ℕ) :
    ∃ y : ℝ → State n, ContDiff ℝ ∞ y ∧
      (∀ k : ↥(cube n), y 0 k false = 0 ∧ y 0 k true = G k ∧ ∀ i, Z L (y 0) k i = 0) ∧
      Equations L F (fun t => m * deriv I t) y ∧ y 0 = init G n ∧
      ∀ t, HasDerivAt y (rhs L F (m * deriv I t) (y t)) t := by
  let D := LinearMap.toContinuousLinearMap ((free L n).restrictScalars ℝ)
  let C := LinearMap.toContinuousLinearMap ((shift L F n).restrictScalars ℝ)
  let x := init G n
  obtain ⟨y, hs, h0, hy⟩ := pulse_ode h m D C x
  refine ⟨y, hs, by simp [h0, x, init, Z], ?_, h0, hy⟩
  intro t k
  have hk := hasDerivAt_pi.mp (hasDerivAt_pi.mp (hy t) k)
  have hw := hk false
  have hv := hk true
  simp only [Pi.sub_apply, Pi.smul_apply, Complex.real_smul] at hw hv
  refine ⟨hw, hv, fun i => ?_⟩
  unfold Z
  convert hw.const_mul (freq L k i) using 1
  change _ = freq L k i * (y t k true - (((m * deriv I t : ℝ) : ℂ) *
    ∑ l : ↥(cube n), F (k.val - l.val) * (freq L l 0 * y t l false)))
  ring

/-- Normalized Fourier coefficient on the cube of side L centered at zero. -/
def coeff (L : ℝ) (u : Space → ℝ) (k : Mode) : ℂ :=
  (((L ^ 3 : ℝ) : ℂ))⁻¹ *
    ∫ x in Set.Icc (fun _ => -L / 2) (fun _ => L / 2),
      (u x : ℂ) * Complex.exp (-(∑ i, freq L k i * x i))

def profile (f : ℝ → ℝ) (x : Space) :=
  f (Real.sqrt (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2))

def packet (v : ℝ → ℝ) (x : Space) :=
  v (Real.sqrt ((x 0 + 100) ^ 2 + x 1 ^ 2 + x 2 ^ 2))

/-- The choice of R and of the cube is independent of m and n. -/
theorem packet_modes {I f : ℝ → ℝ} (h : Pulse I f) (v : ℝ → ℝ)
    (hg : HasCompactSupport (packet v)) :
    ∃ R L : ℝ, 18 < R ∧ (∀ x, packet v x ≠ 0 → ‖x‖ ≤ R) ∧
      L = 2 * (R + 124) ∧ R + 123 < L / 2 ∧
      ∀ (m : ℝ) (n : ℕ), ∃ y : ℝ → State n, ContDiff ℝ ∞ y ∧
        (∀ k : ↥(cube n), y 0 k false = 0 ∧ y 0 k true = coeff L (packet v) k ∧
          ∀ i, Z L (y 0) k i = 0) ∧
        Equations L (coeff L (profile f)) (fun t => m * deriv I t) y := by
  obtain ⟨C, hb⟩ := hg.exists_bound_of_continuousOn (continuous_id.continuousOn)
  let R := max 19 C
  let L := 2 * (R + 124)
  refine ⟨R, L, lt_of_lt_of_le (by norm_num : (18:ℝ) < 19) (le_max_left _ _),
    fun x hx => ?_, rfl, by unfold L; linarith, ?_⟩
  · exact (hb x (subset_tsupport (packet v) hx)).trans (le_max_right _ _)
  · intro m n
    obtain ⟨y, hs, h0, he, _⟩ := modes h m L (coeff L (profile f)) (coeff L (packet v)) n
    exact ⟨y, hs, h0, he⟩

abbrev Block := EuclideanSpace ℂ (Fin 5)
abbrev H := lp (fun _ : Mode => Block) 2

def cut (n : ℕ) (x : H) : H := by
  refine ⟨fun k => if k ∈ cube n then x k else 0, ?_⟩
  apply memℓp_gen
  apply summable_of_ne_finset_zero (s := cube n)
  intro k hk
  simp [hk]

lemma cut_apply (n : ℕ) (x : H) (k : Mode) : cut n x k = if k ∈ cube n then x k else 0 := rfl

lemma hasSum_sq (x : H) : HasSum (fun k : Mode => ‖x k‖ ^ 2) (‖x‖ ^ 2) := by
  simpa using lp.hasSum_norm (p := 2) (by norm_num) x

lemma cut_contract (n : ℕ) (x : H) : ‖cut n x‖ ≤ ‖x‖ := by
  apply le_of_sq_le_sq _ (norm_nonneg _)
  refine hasSum_le (fun k => ?_) (hasSum_sq _) (hasSum_sq _)
  rw [cut_apply]
  split <;> simp

lemma cut_inner (n : ℕ) {x : H} (hx : cut n x = x) (y : H) :
    inner ℝ x (cut n y) = inner ℝ x y := by
  rw [lp.inner_eq_tsum, lp.inner_eq_tsum]
  apply tsum_congr
  intro k
  rw [cut_apply]
  split
  · rfl
  · rename_i hk
    have hz : x k = 0 := by rw [← hx, cut_apply]; simp [hk]
    simp [hz]

lemma norm_outside {N n : ℕ} (h : N ≤ n) {k : Mode} (hk : k ∉ cube n) :
    (N : ℝ) ≤ ‖k‖ := by
  have hn : (N : ℝ) ≤ n := by exact_mod_cast h
  refine hn.trans (le_of_not_gt fun hlt => hk ?_)
  rw [cube, Fintype.mem_piFinset]
  intro i
  rw [Finset.mem_Icc]
  have hi := (norm_le_pi_norm k i).trans hlt.le
  rw [Int.norm_eq_abs, abs_le] at hi
  exact_mod_cast hi

/-- One derivative buys the actual cutoff tail, in any adjacent grades. -/
lemma cut_tail {N n : ℕ} (h : N ≤ n) {x z : H}
    (hw : ∀ k : Mode, (‖k‖ + 1) * ‖x k‖ ≤ ‖z k‖) :
    ‖cut n x - x‖ ≤ (1 / ((N:ℝ) + 1)) * ‖z‖ := by
  rw [one_div, le_inv_mul_iff₀ (by positivity), ← Real.norm_of_nonneg
    (show 0 ≤ (N:ℝ) + 1 by positivity), ← norm_smul]
  apply le_of_sq_le_sq _ (norm_nonneg _)
  refine hasSum_le (fun k => ?_) (hasSum_sq _) (hasSum_sq _)
  rw [lp.coeFn_smul, Pi.smul_apply, norm_smul, lp.coeFn_sub, Pi.sub_apply, cut_apply]
  split
  · simp
  · rename_i hk
    refine le_trans ?_ (pow_le_pow_left₀ (by positivity : 0 ≤ (‖k‖ + 1) * ‖x k‖) (hw k) 2)
    rw [zero_sub, norm_neg, Real.norm_of_nonneg (by positivity)]
    exact pow_le_pow_left₀ (by positivity)
      (mul_le_mul_of_nonneg_right (add_le_add_left (norm_outside h hk) 1) (norm_nonneg _)) _

lemma cut_smul (n : ℕ) (a : ℝ) (x : H) : cut n (a • x) = a • cut n x := by
  apply Subtype.ext
  funext k
  rw [cut_apply, lp.coeFn_smul, lp.coeFn_smul, Pi.smul_apply, Pi.smul_apply, cut_apply]
  split <;> simp

variable {X : Type*} [AddCommGroup X] [Module ℝ X]

/-- Rescaled Fourier coordinates for the derivative Hilbert norms. -/
def Grades (J : ℕ → X →ₗ[ℝ] H) (b : ℝ) : Prop :=
  ∀ (j : ℕ) (u : X) (k : Mode), (‖k‖ + 1) * ‖J j u k‖ ≤ b * ‖J (j+1) u k‖

def rate (J : ℕ → X →ₗ[ℝ] H) (v : X) (K C : ℕ → ℝ) (T b : ℝ) (j : ℕ) :=
  b * ‖J (j+1) v‖ + b * (C (j+1) *
    (Real.sqrt (2 * Real.exp ((K (j+2)+1)*T)) * ‖J (j+2) v‖))

lemma graded_tail {J : ℕ → X →ₗ[ℝ] H} {b : ℝ} (hb : 0 ≤ b) (h : Grades J b)
    {N n : ℕ} (hn : N ≤ n) (j : ℕ) (u : X) :
    ‖cut n (J j u) - J j u‖ ≤ (1 / ((N:ℝ)+1)) * (b * ‖J (j+1) u‖) := by
  have hw (k : Mode) : (‖k‖ + 1) * ‖J j u k‖ ≤ ‖(b • J (j+1) u : H) k‖ := by
    rw [lp.coeFn_smul, Pi.smul_apply, norm_smul, Real.norm_of_nonneg hb]
    exact h j u k
  simpa only [norm_smul, Real.norm_of_nonneg hb] using cut_tail hn hw

/-- The square root of the ordered derivative weight of degree one. -/
def omega (L : ℝ) (k : Mode) : ℝ := Real.sqrt (1 + ∑ i, ‖freq L k i‖^2)

theorem derivative_coordinates (J : ℕ → X →ₗ[ℝ] H) (D : Fin 3 → X →ₗ[ℝ] X)
    (L : ℝ) (hL : 0 < L)
    (scale : ∀ j u k, J (j+1) u k = omega L k • J j u k)
    (diag : ∀ j i u k, J j (D i u) k = freq L k i • J j u k) :
    Grades J (1 + L / (2 * Real.pi)) ∧
    ∀ j x y, inner ℝ (J (j+1) x) (J (j+1) y) =
      inner ℝ (J j x) (J j y) + ∑ i, inner ℝ (J j (D i x)) (J j (D i y)) := by
  have op (k : Mode) : 0 ≤ omega L k := Real.sqrt_nonneg _
  have osq (k : Mode) : omega L k ^ 2 = 1 + ∑ i, ‖freq L k i‖^2 :=
    Real.sq_sqrt (by positivity)
  constructor
  · intro j u k
    rw [scale, norm_smul, Real.norm_of_nonneg (op k), ← mul_assoc]
    apply mul_le_mul_of_nonneg_right _ (norm_nonneg _)
    have h1 : 1 ≤ omega L k := by
      apply le_of_sq_le_sq _ (op k)
      rw [osq, one_pow]
      exact le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => sq_nonneg _)
    rw [add_mul, one_mul, add_comm ‖k‖]
    apply add_le_add h1
    rw [pi_norm_le_iff_of_nonneg (mul_nonneg (by positivity) (op k))]
    intro i
    have hi : ‖freq L k i‖ ≤ omega L k := by
      apply le_of_sq_le_sq _ (op k)
      rw [osq]
      exact le_add_of_nonneg_of_le zero_le_one (Finset.single_le_sum
        (f := fun a => ‖freq L k a‖^2) (fun a _ => sq_nonneg _) (Finset.mem_univ i))
    have eq : ‖k i‖ = L / (2 * Real.pi) * ‖freq L k i‖ := by
      rw [freq, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, norm_mul,
        Real.norm_of_nonneg (by positivity : 0 ≤ 2 * Real.pi / L), Int.norm_cast_real]
      field_simp [Real.pi_pos.ne']
    rw [eq]
    exact mul_le_mul_of_nonneg_left hi (by positivity)
  have normrec (j : ℕ) (x : X) : ‖J (j+1) x‖^2 =
      ‖J j x‖^2 + ∑ i, ‖J j (D i x)‖^2 := by
    have hs : HasSum (fun k => ‖J j x k‖^2 + ∑ i, ‖J j (D i x) k‖^2)
        (‖J j x‖^2 + ∑ i, ‖J j (D i x)‖^2) := by
      simpa [Fin.sum_univ_succ] using (hasSum_sq (J j x)).add
        ((hasSum_sq (J j (D 0 x))).add ((hasSum_sq (J j (D 1 x))).add (hasSum_sq (J j (D 2 x)))))
    apply (hasSum_sq (J (j+1) x)).unique
    refine hs.congr_fun fun k => ?_
    rw [scale, norm_smul, Real.norm_of_nonneg (op k), mul_pow, osq, add_mul, one_mul,
      Finset.sum_mul]
    simp only [diag, norm_smul, mul_pow]
  intro j x y
  have hs := normrec j (x + y)
  have hx := normrec j x
  have hy := normrec j y
  simp only [map_add, norm_add_sq_real, Finset.sum_add_distrib, ← Finset.mul_sum] at hs
  linarith

/-- Ordered derivative words, including the identity at each step, give
weights (1+∑ᵢ|ξᵢ|²)^j. The commutator indexed by i::w has the derivative
on a coefficient, not an extra derivative on the argument. -/
theorem derivative_estimates (J : ℕ → X →ₗ[ℝ] H) (D : Fin 3 → X →ₗ[ℝ] X)
    (A : List (Fin 3) → ℝ → X →ₗ[ℝ] X)
    (recip : ∀ j x y, inner ℝ (J (j+1) x) (J (j+1) y) =
      inner ℝ (J j x) (J j y) + ∑ i, inner ℝ (J j (D i x)) (J j (D i y)))
    (comm : ∀ i w t x, D i (A w t x) = A w t (D i x) + A (i::w) t x)
    (base : ∀ w, ∃ c : ℝ, 0 ≤ c ∧ ∀ t u, ‖J 0 (A w t u)‖ ≤ c * ‖J 1 u‖)
    (energy : ∃ k : ℝ, 0 ≤ k ∧ ∀ t u,
      |2 * inner ℝ (J 0 u) (J 0 (A [] t u))| ≤ k * ‖J 0 u‖^2) :
    ∃ K C : ℕ → ℝ, (∀ j, 0 ≤ K j) ∧ (∀ j, 0 ≤ C j) ∧
      (∀ j t u, |2 * inner ℝ (J j u) (J j (A [] t u))| ≤ K j * ‖J j u‖^2) ∧
      (∀ j t u, ‖J j (A [] t u)‖ ≤ C j * ‖J (j+1) u‖) := by
  have sq (j : ℕ) (u : X) : ‖J (j+1) u‖^2 = ‖J j u‖^2 + ∑ i, ‖J j (D i u)‖^2 := by
    simpa only [real_inner_self_eq_norm_sq] using recip j u u
  have inc (j : ℕ) (u : X) : ‖J j u‖ ≤ ‖J (j+1) u‖ := by
    apply le_of_sq_le_sq _ (norm_nonneg _)
    rw [sq]; exact le_add_of_nonneg_right (Finset.sum_nonneg fun i _ => sq_nonneg _)
  have dinc (j : ℕ) (i : Fin 3) (u : X) : ‖J j (D i u)‖ ≤ ‖J (j+1) u‖ := by
    apply le_of_sq_le_sq _ (norm_nonneg _)
    rw [sq]
    exact le_add_of_nonneg_of_le (sq_nonneg _) (Finset.single_le_sum
      (f := fun a : Fin 3 => ‖J j (D a u)‖^2) (fun a _ => sq_nonneg _) (Finset.mem_univ i))
  have g (j : ℕ) : ∀ w, ∃ c : ℝ, 0 ≤ c ∧ ∀ t u,
      ‖J j (A w t u)‖ ≤ c * ‖J (j+1) u‖ := by
    induction j with
    | zero => exact base
    | succ j ih =>
      choose c cp ch using ih
      intro w
      let M := c w ^ 2 + ∑ i : Fin 3, (c w + c (i::w))^2
      have mp : 0 ≤ M := by unfold M; positivity
      refine ⟨Real.sqrt M, Real.sqrt_nonneg _, fun t u => ?_⟩
      apply le_of_sq_le_sq _ (by positivity)
      rw [sq, mul_pow, Real.sq_sqrt mp]
      unfold M
      rw [add_mul, Finset.sum_mul, ← mul_pow]
      apply add_le_add (pow_le_pow_left₀ (norm_nonneg _)
        ((ch w t u).trans (mul_le_mul_of_nonneg_left (inc (j+1) u) (cp w))) _)
      apply Finset.sum_le_sum
      intro i _
      rw [comm, map_add, ← mul_pow, add_mul]
      apply pow_le_pow_left₀ (norm_nonneg _)
      exact (norm_add_le _ _).trans (add_le_add
        ((ch w t (D i u)).trans (mul_le_mul_of_nonneg_left (dinc (j+1) i u) (cp w)))
        ((ch (i::w) t u).trans (mul_le_mul_of_nonneg_left (inc (j+1) u) (cp (i::w)))))
  choose C cp hg using g
  have e (j : ℕ) : ∃ k : ℝ, 0 ≤ k ∧ ∀ t u,
      |2 * inner ℝ (J j u) (J j (A [] t u))| ≤ k * ‖J j u‖^2 := by
    induction j with
    | zero => exact energy
    | succ j ih =>
      obtain ⟨k, kp, hk⟩ := ih
      have mp : 0 ≤ k + ∑ i : Fin 3, (k + 2 * C j [i]) :=
        add_nonneg kp (Finset.sum_nonneg fun i _ =>
          add_nonneg kp (mul_nonneg (by norm_num) (cp j [i])))
      refine ⟨_, mp, fun t u => ?_⟩
      rw [recip, mul_add, Finset.mul_sum, add_mul, Finset.sum_mul]
      refine (abs_add_le _ _).trans (add_le_add ((hk t u).trans
        (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) (inc j u) _) kp)) ?_)
      refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
      rw [comm, map_add, inner_add_right, mul_add, add_mul]
      refine (abs_add_le _ _).trans (add_le_add ((hk t (D i u)).trans
        (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) (dinc j i u) _) kp)) ?_)
      rw [abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
      calc
        _ ≤ 2 * (‖J (j+1) u‖ * (C j [i] * ‖J (j+1) u‖)) := by
          exact mul_le_mul_of_nonneg_left ((abs_real_inner_le_norm _ _).trans
            (mul_le_mul (dinc j i u) (hg j [i] t u) (norm_nonneg _) (norm_nonneg _)))
            (by norm_num)
        _ = _ := by ring
  choose K kp hk using e
  exact ⟨K, fun j => C j [], kp, fun j => cp j [], hk, fun j => hg j []⟩

/-- The unprojected operator is the same at every cutoff. Assumptions on
D, P, J and A are spatial identities/estimates, not evolution hypotheses. -/
theorem mode_limit {I f : ℝ → ℝ} (pulse : Pulse I f) (m L : ℝ) (F G : Mode → ℂ)
    (v : X) (J : ℕ → X →ₗ[ℝ] H) (P : ∀ n, State n →ₗ[ℝ] X) (A : ℝ → X →ₗ[ℝ] X)
    {T b : ℝ} (hT : 0 ≤ T) (hb : 0 ≤ b) (hg : Grades J b)
    (K C : ℕ → ℝ) (hK : ∀ j, 0 ≤ K j) (hC : ∀ j, 0 ≤ C j)
    (band : ∀ n j x, cut n (J j (P n x)) = J j (P n x))
    (data : ∀ n j, J j (P n (init G n)) = cut n (J j v))
    (symbol : ∀ n j x t, J j (P n (rhs L F (m * deriv I t) x)) =
      cut n (J j (A t (P n x))))
    (form : ∀ j t u, |2 * inner ℝ (J j u) (J j (A t u))| ≤ K j * ‖J j u‖^2)
    (growth : ∀ j t u, ‖J j (A t u)‖ ≤ C j * ‖J (j+1) u‖) :
    ∃ y : ∀ n, ℝ → State n,
      (∀ n, ContDiff ℝ ∞ (y n) ∧ y n 0 = init G n ∧
        Equations L F (fun t => m * deriv I t) (y n)) ∧
      ∀ σ : ℝ, |σ| = 1 → ∀ j : ℕ, ∃ W : ℝ → H,
        ContinuousOn W (Set.Icc 0 T) ∧ W 0 = J j v ∧
        TendstoUniformlyOn (fun n t => J j (P n (y n (σ*t)))) W atTop (Set.Icc 0 T) ∧
        ∀ n t, t ∈ Set.Icc (0:ℝ) T →
          ‖W t - J j (P n (y n (σ*t)))‖ ≤ Real.sqrt (2 * Real.exp ((K j+1)*T)) *
            (2 * ((1/((n:ℝ)+1)) * rate J v K C T b j)) := by
  choose y hs hinit he h0 hd using modes pulse m L F G
  refine ⟨y, fun n => ⟨hs n, h0 n, he n⟩, ?_⟩
  intro σ hσ j
  let U (n : ℕ) (t : ℝ) := P n (y n (σ*t))
  let B (t : ℝ) := σ • A (σ*t)
  have hnorm (u : H) : ‖σ • u‖ = ‖u‖ := by
    rw [norm_smul, Real.norm_eq_abs, hσ, one_mul]
  have hform (l : ℕ) (t : ℝ) (u : X) :
      2 * inner ℝ (J l u) (J l (B t u)) ≤ K l * ‖J l u‖^2 := by
    apply (le_abs_self _).trans
    simp only [B, LinearMap.smul_apply, map_smul, inner_smul_right]
    rw [mul_left_comm, abs_mul, hσ, one_mul]
    exact form l _ _
  have hgrowth (l : ℕ) (t : ℝ) (u : X) :
      ‖J l (B t u)‖ ≤ C l * ‖J (l+1) u‖ := by
    simp only [B, LinearMap.smul_apply, map_smul, hnorm]
    exact growth l _ _
  have hi (l n : ℕ) : J l (U n 0) = cut n (J l v) := by
    simp only [U, mul_zero, h0, data]
  have hd' (l n : ℕ) (t : ℝ) : HasDerivAt (fun s => J l (U n s))
      (cut n (J l (B t (U n t)))) t := by
    let E := LinearMap.toContinuousLinearMap ((J l).comp (P n))
    have q := E.hasFDerivAt.comp_hasDerivAt t ((hd n (σ*t)).scomp t
      ((hasDerivAt_id' t).const_mul σ))
    simp only [mul_one, map_smul] at q
    unfold B U
    rw [LinearMap.smul_apply, map_smul, cut_smul, ← symbol]
    exact q
  have high (n : ℕ) (t : ℝ) (ht : t ∈ Set.Icc (0:ℝ) T) :
      ‖J (j+2) (U n t)‖ ≤ Real.sqrt (2 * Real.exp ((K (j+2)+1)*T)) * ‖J (j+2) v‖ := by
    apply Galerkin.energy_bound hT (hK (j+2)) (norm_nonneg (J (j+2) v))
      (fun s => J (j+2) (U n s)) (fun s => cut n (J (j+2) (B s (U n s))))
      (fun _ => 0) _ _ _ _ t ht
    · rw [hi]; exact cut_contract _ _
    · intro s _; rw [add_zero]; exact hd' _ _ _
    · intro s _
      rw [cut_inner n (band n _ _)]
      exact hform _ _ _
    · intro _ _; simp
  have cp := hC (j+1)
  apply Galerkin.uniform_limit hT (hK j) (fun n t => J j (U n t))
    (fun n t => J j (B t (U n t)))
    (fun n t => cut n (J j (B t (U n t))) - J j (B t (U n t)))
    (J j v) (fun N => (1/((N:ℝ)+1)) * rate J v K C T b j)
  · intro N; unfold rate; positivity
  · simpa using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).mul_const (rate J v K C T b j)
  · intro N n hn
    rw [hi]
    exact (graded_tail hb hg hn j v).trans
      (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (by positivity)) (by positivity))
  · intro n t _; rw [add_sub_cancel]; exact hd' _ _ _
  · intro n r t _
    simpa only [map_sub] using hform j t (U n t - U r t)
  · intro N n hn t ht
    refine (graded_tail hb hg hn j (B t (U n t))).trans ?_
    refine mul_le_mul_of_nonneg_left (le_add_of_nonneg_of_le (by positivity) ?_) (by positivity)
    exact mul_le_mul_of_nonneg_left ((hgrowth (j+1) t (U n t)).trans
      (mul_le_mul_of_nonneg_left (high n t ht) cp)) hb

end Mission.PulseModes
end



open Filter Topology
open scoped ContDiff
noncomputable section
namespace Mission.PulseModes

/-- Explicit, common type on both sides of the two independent bridges. -/
def encode (L : ℝ) (j n : ℕ) (x : State n) : H := by
  let a (k : ↥(cube n)) : Block := WithLp.toLp 2
    ![x k false, x k true, Z L x k 0, Z L x k 1, Z L x k 2]
  refine ⟨fun k => if hk : k ∈ cube n then omega L k ^ j • a ⟨k,hk⟩ else 0, ?_⟩
  apply memℓp_gen
  apply summable_of_ne_finset_zero (s := cube n)
  intro k hk
  simp [hk]

lemma cut_encode (L : ℝ) (j n : ℕ) (x : State n) :
    cut n (encode L j n x) = encode L j n x := by
  apply Subtype.ext
  funext k
  rw [cut_apply]
  split
  · rfl
  · rename_i hk
    simp [encode, hk]

def Spatial (I : ℝ → ℝ) (m L : ℝ) (F G : Mode → ℂ) : Prop :=
  ∃ (X : Type) (_ : AddCommGroup X) (_ : Module ℝ X)
      (J : ℕ → X →ₗ[ℝ] H) (D : Fin 3 → X →ₗ[ℝ] X)
      (A : List (Fin 3) → ℝ → X →ₗ[ℝ] X) (P : ∀ n, State n →ₗ[ℝ] X) (v : X),
    (∀ j u k, J (j+1) u k = omega L k • J j u k) ∧
    (∀ j i u k, J j (D i u) k = freq L k i • J j u k) ∧
    (∀ i w t x, D i (A w t x) = A w t (D i x) + A (i::w) t x) ∧
    (∀ w, ∃ c : ℝ, 0 ≤ c ∧ ∀ t u, ‖J 0 (A w t u)‖ ≤ c * ‖J 1 u‖) ∧
    (∃ k : ℝ, 0 ≤ k ∧ ∀ t u,
      |2 * inner ℝ (J 0 u) (J 0 (A [] t u))| ≤ k * ‖J 0 u‖^2) ∧
    (∀ n j x, J j (P n x) = encode L j n x) ∧
    (∀ n j, J j (P n (init G n)) = cut n (J j v)) ∧
    (∀ n j x t, J j (P n (rhs L F (m * deriv I t) x)) = cut n (J j (A [] t (P n x))))

def Sequence (I : ℝ → ℝ) (m L : ℝ) (F G : Mode → ℂ) : Prop :=
  ∃ y : ∀ n, ℝ → State n,
    (∀ n, ContDiff ℝ ∞ (y n) ∧ y n 0 = init G n ∧
      Equations L F (fun t => m * deriv I t) (y n)) ∧
    ∀ σ : ℝ, |σ| = 1 → ∀ j : ℕ, ∃ W : ℝ → H,
      ContinuousOn W (Set.Icc 0 123) ∧
      TendstoUniformlyOn (fun n t => encode L j n (y n (σ*t))) W atTop (Set.Icc 0 123)

theorem sequence_of_spatial {I f : ℝ → ℝ} (pulse : Pulse I f) {m L : ℝ} (hL : 0 < L)
    {F G : Mode → ℂ} (hs : Spatial I m L F G) : Sequence I m L F G := by
  obtain ⟨X, add, mod, J, D, A, P, v, scale, diag, comm, base, energy, enc, data, symbol⟩ := hs
  obtain ⟨grades, reci⟩ := derivative_coordinates J D L hL scale diag
  obtain ⟨K, C, kp, cp, form, growth⟩ := derivative_estimates J D A reci comm base energy
  have band (n j : ℕ) (x : State n) : cut n (J j (P n x)) = J j (P n x) := by
    rw [enc, cut_encode]
  obtain ⟨y, hy, lim⟩ := mode_limit pulse m L F G v J P (A [])
    (by norm_num : (0:ℝ) ≤ 123) (by positivity) grades K C kp cp band data symbol form growth
  refine ⟨y, hy, fun σ hσ j => ?_⟩
  obtain ⟨W, hc, _, hu, _⟩ := lim σ hσ j
  exact ⟨W, hc, by simpa only [enc] using hu⟩

/-- No periodicity or support of W is required for the collar result. -/
def StripSolution (I f : ℝ → ℝ) (m H₀ : ℝ) (g : Space → ℝ) : Prop :=
  ∃ W : Scalar, ContDiffOn ℝ ∞ W {p | PulseCollar.strip p} ∧
    (∀ p : Point, p 0 = 0 → W p = 0 ∧
      coordD 0 W p = (g ∘ PulseCollar.xyz) (PulseCollar.fold H₀ p)) ∧
    ∀ p, PulseCollar.strip p → divWave (jInv I f m ∘ PulseCollar.fold H₀) W p = 0

/-- Instantiate both bridge predicates with the same prepared R. -/
def OnPrepared (I f : ℝ → ℝ) (m : ℝ) (g : Space → ℝ)
    (target : ℝ → ℝ → (Mode → ℂ) → (Mode → ℂ) → Prop) : Prop :=
  ∀ R : ℝ, 18 < R → (∀ p, R < rad p → (g ∘ PulseCollar.xyz) p = 0) →
    PulseCollar.Prepared I f m (R+124) R (g ∘ PulseCollar.xyz)
      ((g ∘ PulseCollar.xyz) ∘ PulseCollar.fold (R+124))
      (beta I f m ∘ PulseCollar.fold (R+124)) (jInv I f m ∘ PulseCollar.fold (R+124)) →
    let L := 2 * (R + 124)
    target (R+124) L (coeff L (profile f)) (coeff L g)

theorem from_two_bridges {I f : ℝ → ℝ} (pulse : Pulse I f) (cmp : Comparison I f 0)
    (m : ℝ) {g : Space → ℝ} (smooth : ContDiff ℝ ∞ g) (compact : HasCompactSupport g)
    (spatial : OnPrepared I f m g (fun _ L F G => Spatial I m L F G))
    (reconstruct : OnPrepared I f m g (fun H₀ L F G =>
      Sequence I m L F G → StripSolution I f m H₀ g)) :
    ∃ u : Scalar, ContDiff ℝ ∞ u ∧
      (∀ p : Point, p 0 = 0 → u p = 0 ∧ coordD 0 u p = (g ∘ PulseCollar.xyz) p) ∧
      (∀ p, slab p → divWave (jInv I f m) u p = 0) := by
  obtain ⟨R, hR, hgs, hg, hp⟩ := PulseCollar.compact_prepare pulse smooth compact
  have seq := sequence_of_spatial pulse (by linarith : 0 < 2 * (R + 124))
    (spatial R hR hg (hp m))
  obtain ⟨W, hs, hi, hw⟩ := reconstruct R hR hg (hp m) seq
  obtain ⟨u, hu, hd, he, _⟩ := PulseCollar.from_periodic pulse cmp m hR
    (by linarith : R + 123 < R + 124) hgs hg hs hi hw
  exact ⟨u, hu, hd, he⟩

end Mission.PulseModes
end


open scoped ContDiff
namespace Mission
noncomputable section
open Filter Topology

namespace PulseJoint

def I (t : ℝ) := Real.smoothTransition (t - 100)
def f (r : ℝ) := 1 - Real.smoothTransition (r - 17)

theorem pulse : Pulse I f := by
  have h : ContDiff ℝ ∞ Real.smoothTransition := Real.smoothTransition.contDiff
  refine ⟨by unfold I; fun_prop, ?_, ?_, ?_, by unfold f; fun_prop, ?_, ?_, ?_⟩
  · intro s t hst
    apply Real.smoothTransition.monotone
    linarith
  · intro t ht; exact Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr ht)
  · intro t ht; exact Real.smoothTransition.one_of_one_le (by linarith)
  · intro r _
    exact ⟨sub_nonneg.mpr (Real.smoothTransition.le_one _), sub_le_self _ (Real.smoothTransition.nonneg _)⟩
  · intro r hr
    rw [f,Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr hr.2),sub_zero]
  · intro r hr
    rw [f,Real.smoothTransition.one_of_one_le (by linarith),sub_self]

def peak := sSup (deriv I '' Set.Icc (100:ℝ) 101)
def μ := 1 / (1 + |peak|)
def ρ := μ / 10000
def a : ℝ := 1 / 1000

theorem size : 0 < μ ∧ μ ≤ 1 ∧ 0 < ρ ∧ ρ < μ / 2 := by
  have h : 0 < μ := by unfold μ; positivity
  refine ⟨h, ?_, by unfold ρ; positivity, by unfold ρ; linarith⟩
  unfold μ
  rw [div_le_iff₀ (by positivity)]
  linarith [abs_nonneg peak]

theorem speed (t : ℝ) : μ * deriv I t < 1 := by
  by_cases ht : t ∈ Set.Icc (100:ℝ) 101
  · have c := (contDiff_infty_iff_deriv.mp pulse.smooth).2.continuous
    have z : deriv I t ≤ peak := le_csSup (isCompact_Icc.image c).bddAbove (Set.mem_image_of_mem _ ht)
    unfold μ
    rw [div_mul_eq_mul_div,div_lt_iff₀ (by positivity)]
    linarith [le_abs_self peak]
  · have hz : deriv I t = 0 := by
      rcases not_and_or.mp ht with h|h
      · have e : I =ᶠ[𝓝 t] fun _ => 0 := (gt_mem_nhds (lt_of_not_ge h)).mono fun x hx => pulse.early x (le_of_lt hx)
        rw [e.deriv_eq,deriv_const]
      · have e : I =ᶠ[𝓝 t] fun _ => 1 := (lt_mem_nhds (lt_of_not_ge h)).mono fun x hx => pulse.late x (le_of_lt hx)
        rw [e.deriv_eq,deriv_const]
    rw [hz,mul_zero]; norm_num

def v := PulseFlat.packet ρ
def g (x : Fin 3 → ℝ) := v (distA (PulseFlat.atTime 0 x))
def U := PulseFlat.U v
def Ω := PulseSeed.omega a
def q := PulseSeed.q a

theorem prepared : ContDiff ℝ ∞ g ∧ HasCompactSupport g :=
  PulseFlat.spacePacket size.2.2.1 0

theorem same_packet (p : Point) : (g ∘ PulseCollar.xyz) p = v (distA p) := rfl

def Shift : Prop :=
  ∃ u : Scalar, ContDiff ℝ ∞ u ∧
    (∀ p : Point, p 0 = 0 → u p = 0 ∧ coordD 0 u p = (g ∘ PulseCollar.xyz) p) ∧
    (∀ p, slab p → divWave (jInv I f μ) u p = 0)

theorem complete (shift : Shift) : ∃ u : Bool → Scalar, Inputs I f v Ω a μ ρ q U u ∧ u false = U := by
  have ha : 0 < a := by norm_num [a]
  have h : 123*a < 1/4 := by norm_num [a]
  obtain ⟨s,o,l,qs,qz,sd,ac,pl,fs⟩ := PulseSeed.seed I f ha h
  obtain ⟨vp,vn,vc,vs,_,us,ud,um,uk,uf⟩ := PulseFlat.flatInputs size.2.2.1 I f
  obtain ⟨w,ws,wd,wf⟩ := shift
  let u : Bool → Scalar := fun b => if b then w else U
  refine ⟨u, ⟨pulse,⟨ha,h⟩,s,o,l,size,speed,vp,vn,vc,vs,qs,?_,qz,sd,ac,?_,pl,fs,?_,us,ud,um,uk⟩,rfl⟩
  · rintro (_|_)
    · exact us
    · exact ws
  · rintro (_|_) p hp
    · exact ud p hp
    · exact wd p hp
  · rintro (_|_) p hp
    · exact uf p hp
    · exact wf p hp

def Conclusions (u : Bool → Scalar) (h ε : ℝ) : Prop :=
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
      probe u ε false σ (mark 20 t) = 0)

def Achieved : Prop :=
  ∃ u : Bool → Scalar, Inputs I f v Ω a μ ρ q U u ∧ u false = U ∧
    ∀ h ε : ℝ, 0 < h → 0 < ε → Conclusions u h ε

theorem from_shift (shift : Shift) : Achieved := by
  obtain ⟨u,L,r⟩ := complete shift
  exact ⟨u,L,r,fun h ε hh hε => Mission.one.2 I f v Ω a μ ρ h ε q U u L hh hε⟩

open PulseModes in
theorem from_bridges
    (spatial : OnPrepared I f μ g (fun _ L F G => Spatial I μ L F G))
    (reconstruct : OnPrepared I f μ g (fun H₀ L F G => Sequence I μ L F G → StripSolution I f μ H₀ g)) :
    Achieved := by
  have cmp : Comparison I f 0 := Mission.one.1 I f 0 pulse le_rfl
  exact from_shift (from_two_bridges pulse cmp μ prepared.1 prepared.2 spatial reconstruct)

end PulseJoint
end
end Mission


open scoped ContDiff
namespace Mission
noncomputable section
open Filter Topology
namespace PulseModes
open Filter Topology MeasureTheory FourierTransform
open scoped SchwartzMap RealInnerProductSpace

theorem summable_mode_inv : Summable (fun k : Mode => ((1+‖k‖)^6)⁻¹) := by
  let a (n : ℤ) := ((1 + ‖n‖)^2)⁻¹
  have ha : Summable a := by
    have hp := (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr (by decide : 1 < 2))
    rw [summable_int_iff_summable_nat_and_neg]
    constructor <;> simpa [a, one_div, add_comm] using hp
  have ha0 : 0 ≤ a := fun n => by unfold a; positivity
  have hs := ha.mul_of_nonneg (ha.mul_of_nonneg ha ha0 ha0) ha0
    (fun p => mul_nonneg (ha0 p.1) (ha0 p.2))
  have hi : Function.Injective (fun k : Mode => (k 0, k 1, k 2)) := by
    intro k l he
    simp only [Prod.mk.injEq] at he
    funext i
    fin_cases i
    · exact he.1
    · exact he.2.1
    · exact he.2.2
  refine Summable.of_nonneg_of_le (fun k => by positivity) (fun k => ?_) (hs.comp_injective hi)
  change ((1+‖k‖)^6)⁻¹ ≤ a (k 0) * (a (k 1) * a (k 2))
  have hn (i : Fin 3) : ((1+‖k‖)^2)⁻¹ ≤ a (k i) :=
    inv_anti₀ (by positivity) (pow_le_pow_left₀ (by positivity)
      (add_le_add_right (norm_le_pi_norm k i) 1) 2)
  rw [show (1+‖k‖)^6 = (1+‖k‖)^2 * ((1+‖k‖)^2 * (1+‖k‖)^2) by ring,
    mul_inv, mul_inv]
  exact mul_le_mul (hn 0) (mul_le_mul (hn 1) (hn 2) (by positivity) (ha0 _))
    (by positivity) (ha0 _)


private abbrev Vec3 := EuclideanSpace ℝ (Fin 3)

private def samplePoint (L : ℝ) (k : Mode) : Vec3 :=
  WithLp.toLp 2 fun i => (k i : ℝ) / L

private lemma samplePoint_bound {L : ℝ} (hL : 0 < L) (k : Mode) :
    ‖k‖ ≤ L * ‖samplePoint L k‖ := by
  rw [pi_norm_le_iff_of_nonneg (by positivity)]
  intro i
  have hi := PiLp.norm_apply_le (samplePoint L k) i
  change ‖(k i : ℝ) / L‖ ≤ _ at hi
  rw [norm_div, Int.norm_cast_real, Real.norm_of_nonneg hL.le] at hi
  rw [mul_comm]
  exact (div_le_iff₀ hL).mp hi

private lemma sample_rapid {L : ℝ} (hL : 0 < L) (F : 𝓢(Vec3, ℂ)) (j : ℕ) :
    Summable (fun k : Mode => (1+‖k‖)^j * ‖F (samplePoint L k)‖) := by
  let n := j+6
  let C := (1+L)^n * max ((SchwartzMap.seminorm ℝ 0 0) F) ((SchwartzMap.seminorm ℝ n 0) F)
  refine Summable.of_nonneg_of_le (fun _ => by positivity) (fun k => ?_)
    (summable_mode_inv.mul_left C)
  rw [← div_eq_mul_inv, le_div_iff₀ (by positivity), mul_right_comm, ← pow_add]
  let x := samplePoint L k
  have hx : ‖k‖ ≤ L * ‖x‖ := samplePoint_bound hL k
  change (1+‖k‖)^n * ‖F x‖ ≤ C
  rcases le_total ‖x‖ 1 with h|h
  · exact mul_le_mul (pow_le_pow_left₀ (by positivity) (by nlinarith : 1+‖k‖ ≤ 1+L) n)
      ((F.norm_le_seminorm ℝ x).trans (le_max_left _ _)) (norm_nonneg _) (by positivity)
  calc
    _ ≤ ((1+L)*‖x‖)^n * ‖F x‖ := mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ (by positivity) (by nlinarith) n) (norm_nonneg _)
    _ ≤ C := by
      rw [mul_pow, mul_assoc]
      exact mul_le_mul_of_nonneg_left ((F.norm_pow_mul_le_seminorm ℝ n x).trans
        (le_max_right _ _)) (by positivity)

private lemma sample_transform {L : ℝ} {h : Space → ℝ}
    (hz : ∀ x ∉ Set.Icc (fun _ => -L / 2) (fun _ => L / 2), h x = 0)
    (F : 𝓢(Vec3, ℂ)) (hF : ∀ x, F (WithLp.toLp 2 x) = (h x : ℂ)) (k : Mode) :
    coeff L h k = (((L ^ 3 : ℝ) : ℂ))⁻¹ * (𝓕 F) (samplePoint L k) := by
  unfold coeff
  congr 1
  rw [setIntegral_eq_integral_of_forall_compl_eq_zero (by
      intro x hx; simp [hz x hx]), SchwartzMap.fourier_coe, Real.fourier_eq',
    ← (PiLp.volume_preserving_toLp (Fin 3)).integral_comp
      (MeasurableEquiv.toLp 2 Space).measurableEmbedding]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  simp only [hF, smul_eq_mul]
  rw [mul_comm]
  congr 2
  rw [PiLp.inner_apply]
  simp only [samplePoint, WithLp.ofLp_toLp, Real.inner_apply, freq]
  push_cast
  rw [Finset.mul_sum, Finset.sum_mul, ← Finset.sum_neg_distrib]
  exact Finset.sum_congr rfl fun i _ => by ring

theorem coeff_rapid {R H₀ : ℝ} (hH : 0 < H₀) (hRH : R < H₀) {h : Space → ℝ}
    (hs : ContDiff ℝ ∞ h)
    (hz : ∀ x, R < Real.sqrt (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2) → h x = 0) (j : ℕ) :
    Summable (fun k : Mode => (1+‖k‖)^j * ‖coeff (2*H₀) h k‖) := by
  let L := 2*H₀
  let u : Vec3 → ℂ := fun x => (h x.ofLp : ℂ)
  have us : ContDiff ℝ ∞ u := Complex.ofRealCLM.contDiff.comp
    (hs.comp (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 3 => ℝ)).contDiff)
  have hz' (x : Vec3) (hx : h x.ofLp ≠ 0) : ‖x‖ ≤ R := by
    have hr := le_of_not_gt (mt (hz x.ofLp) hx)
    simpa [EuclideanSpace.norm_eq, Fin.sum_univ_three, Real.norm_eq_abs, sq_abs, add_assoc] using hr
  have uc : HasCompactSupport u := by
    apply HasCompactSupport.of_support_subset_isCompact (isCompact_closedBall (0 : Vec3) R)
    intro x hx
    rw [Metric.mem_closedBall, dist_zero_right]
    exact hz' x (by simpa [Function.mem_support, u] using hx)
  have hc (x : Space) (hx : x ∉ Set.Icc (fun _ => -L / 2) (fun _ => L / 2)) : h x = 0 := by
    by_contra hn
    apply hx
    have hr (i : Fin 3) : |x i| ≤ H₀ := by
      rw [← Real.norm_eq_abs]
      exact (PiLp.norm_apply_le (WithLp.toLp 2 x) i).trans ((hz' _ hn).trans hRH.le)
    constructor <;> intro i <;> unfold L <;> linarith [abs_le.mp (hr i)]
  let F := uc.toSchwartzMap us
  have hF (x : Space) : F (WithLp.toLp 2 x) = (h x : ℂ) := rfl
  refine ((sample_rapid (L := L) (by unfold L; positivity) (𝓕 F) j).mul_left
    ‖(((L ^ 3 : ℝ) : ℂ))⁻¹‖).congr fun k => ?_
  rw [sample_transform hc F hF, norm_mul, mul_left_comm]


theorem xyz_rapid {R : ℝ} (hR : 18 < R) {h : Space → ℝ} (hs : ContDiff ℝ ∞ h)
    (hz : ∀ p : Point, R < rad p → (h ∘ PulseCollar.xyz) p = 0) (j : ℕ) :
    Summable (fun k : Mode => (1 + ‖k‖)^j * ‖coeff (2*(R+124)) h k‖) := by
  refine coeff_rapid (R := R) (by linarith) (by linarith) hs (fun x hx => ?_) j
  have he : PulseCollar.xyz ![(0:ℝ), x 0, x 1, x 2] = x := by
    funext i; fin_cases i <;> rfl
  simpa only [Function.comp_apply, he] using hz ![(0:ℝ), x 0, x 1, x 2] hx

private lemma profile_smooth_decay {I f : ℝ → ℝ} (P : Pulse I f) :
    ContDiff ℝ ∞ (profile f) := by
  let r (x : Space) := Real.sqrt (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2)
  apply contDiff_iff_contDiffAt.mpr
  intro x
  by_cases hr : r x < 17
  · have hc : Continuous r := by unfold r; fun_prop
    apply (contDiffAt_const (c := (1:ℝ))).congr_of_eventuallyEq
    filter_upwards [(hc.tendsto x).eventually (gt_mem_nhds hr)] with y hy
    exact P.core (r y) ⟨Real.sqrt_nonneg _, hy.le⟩
  · have hsq : ContDiff ℝ ∞ (fun y : Space => y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2) := by
      fun_prop
    have hn : x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 ≠ 0 := by
      intro he
      exact hr (by norm_num [r, he])
    exact P.radial.contDiffAt.comp x (hsq.contDiffAt.sqrt hn)

theorem profile_rapid {I f : ℝ → ℝ} (P : Pulse I f) {H₀ : ℝ} (hH : 18 < H₀) (j : ℕ) :
    Summable (fun k : Mode => (1+‖k‖)^j * ‖coeff (2*H₀) (profile f) k‖) :=
  coeff_rapid (by linarith) hH (profile_smooth_decay P) (fun _ hr => P.exterior _ hr.le) j

end PulseModes
end
end Mission


open Filter Topology
open scoped ContDiff ComplexConjugate
noncomputable section
namespace Mission.PulseModes

namespace Discrete

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedSpace ℝ E] [IsScalarTower ℝ ℂ E]

def rapid (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] : Submodule ℝ (Mode → E) where
  carrier := {x | ∀ j : ℕ, Summable (fun k : Mode => (1+‖k‖)^j * ‖x k‖)}
  zero_mem' := by intro j; simp
  add_mem' := by
    intro x y hx hy j
    refine Summable.of_nonneg_of_le (fun k => by positivity) ?_ ((hx j).add (hy j))
    intro k
    rw [Pi.add_apply, ← mul_add]
    exact mul_le_mul_of_nonneg_left (norm_add_le _ _) (by positivity)
  smul_mem' := by
    intro a x hx j
    refine ((hx j).mul_left ‖a‖).congr fun k => ?_
    rw [Pi.smul_apply, norm_smul, mul_left_comm]

abbrev X := ↥(rapid Block)
abbrev S := ↥(rapid ℂ)

lemma fast {Y : Type} [NormedAddCommGroup Y] [NormedSpace ℝ Y]
    (x : ↥(rapid Y)) (j : ℕ) : Summable fun k : Mode => (1+‖k‖)^j * ‖x.val k‖ :=
  x.property j

lemma fast0 {Y : Type} [NormedAddCommGroup Y] [NormedSpace ℝ Y]
    (x : ↥(rapid Y)) : Summable fun k : Mode => ‖x.val k‖ := by simpa using fast x 0

lemma fadd (L : ℝ) (k l : Mode) (i : Fin 3) :
    freq L (k+l) i = freq L k i + freq L l i := by simp [freq, mul_add]

lemma fbound (L : ℝ) (k : Mode) (i : Fin 3) :
    ‖freq L k i‖ ≤ ‖2*Real.pi/L‖ * (1+‖k‖) := by
  rw [freq, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, norm_mul, Int.norm_cast_real]
  exact mul_le_mul_of_nonneg_left
    ((norm_le_pi_norm k i).trans (le_add_of_nonneg_left zero_le_one)) (norm_nonneg _)

omit [IsScalarTower ℝ ℂ E] in
lemma dfreq (L : ℝ) (i : Fin 3) (x : ↥(rapid E)) :
    (fun k => freq L k i • x.val k) ∈ rapid E := by
  intro j
  refine Summable.of_nonneg_of_le (fun k => by positivity) ?_
    ((fast x (j+1)).mul_left ‖2*Real.pi/L‖)
  intro k
  rw [norm_smul, pow_succ]
  calc
    _ ≤ (1+‖k‖)^j * ((‖2*Real.pi/L‖ * (1+‖k‖)) * ‖x.val k‖) := by gcongr; exact fbound _ _ _
    _ = _ := by ring

def D (L : ℝ) (i : Fin 3) : ↥(rapid E) →ₗ[ℝ] ↥(rapid E) where
  toFun x := ⟨_, dfreq L i x⟩
  map_add' := by
    intro x y; apply Subtype.ext; funext k
    change freq L k i • (x.val k + y.val k) = _
    exact smul_add _ _ _
  map_smul' := by
    intro a x; apply Subtype.ext; funext k
    exact smul_comm (freq L k i) a (x.val k)

def mat (Q : Block →ₗ[ℂ] Block) : X →ₗ[ℝ] X where
  toFun x := ⟨fun k => Q (x.val k), by
    intro j
    let B := LinearMap.toContinuousLinearMap Q
    refine Summable.of_nonneg_of_le (fun k => by positivity) ?_ ((fast x j).mul_left ‖B‖)
    intro k
    rw [mul_left_comm ‖B‖]
    exact mul_le_mul_of_nonneg_left (B.le_opNorm _) (by positivity)⟩
  map_add' := by intro x y; apply Subtype.ext; funext k; exact Q.map_add _ _
  map_smul' := by intro a x; apply Subtype.ext; funext k; exact (Q.restrictScalars ℝ).map_smul a _

lemma double (f : S) (x : X) (j : ℕ) :
    Summable (fun p : Mode × Mode => (1+‖p.1‖)^j * ‖f.val p.2 • x.val (p.1-p.2)‖) := by
  have h := (fast f j).mul_of_nonneg (fast x j) (fun k => by positivity) (fun k => by positivity)
  let e : Mode × Mode ≃ Mode × Mode := Equiv.prodComm Mode Mode |>.trans
    (Equiv.prodShear (Equiv.refl _) (fun r => Equiv.subRight r))
  refine Summable.of_nonneg_of_le (fun p => by positivity) ?_ (h.comp_injective e.injective)
  rintro ⟨k,r⟩
  change (1+‖k‖)^j * ‖f.val r • x.val (k-r)‖ ≤
    (1+‖r‖)^j * ‖f.val r‖ * ((1+‖k-r‖)^j * ‖x.val (k-r)‖)
  have hk : 1+‖k‖ ≤ (1+‖r‖)*(1+‖k-r‖) := by
    have a := norm_add_le r (k-r)
    rw [add_sub_cancel] at a
    nlinarith [mul_nonneg (norm_nonneg r) (norm_nonneg (k-r))]
  rw [norm_smul]
  calc
    _ ≤ ((1+‖r‖)*(1+‖k-r‖))^j * (‖f.val r‖ * ‖x.val (k-r)‖) := by gcongr
    _ = _ := by rw [mul_pow]; ring

lemma conv_sum (f : S) (x : X) (k : Mode) :
    Summable (fun r => ‖f.val r • x.val (k-r)‖) := by simpa using (double f x 0).prod_factor k

def M (f : S) : X →ₗ[ℝ] X where
  toFun x := ⟨fun k => ∑' r, f.val r • x.val (k-r), by
    intro j
    refine Summable.of_nonneg_of_le (fun k => by positivity) ?_ (double f x j).prod
    intro k
    simp only [tsum_mul_left]
    exact mul_le_mul_of_nonneg_left (norm_tsum_le_tsum_norm (conv_sum f x k)) (by positivity)⟩
  map_add' := by
    intro x y; apply Subtype.ext; funext k
    change ∑' r, f.val r • (x.val (k-r) + y.val (k-r)) = _
    simp_rw [smul_add]
    exact ((conv_sum f x k).of_norm.tsum_add (conv_sum f y k).of_norm)
  map_smul' := by
    intro a x; apply Subtype.ext; funext k
    change ∑' r, f.val r • (a • x.val (k-r)) = a • ∑' r, f.val r • x.val (k-r)
    simp_rw [smul_comm _ a]
    exact (conv_sum f x k).of_norm.tsum_const_smul a

lemma product (L : ℝ) (i : Fin 3) (f : S) (x : X) :
    D L i (M f x) = M f (D L i x) + M (D L i f) x := by
  apply Subtype.ext; funext k
  change freq L k i • (∑' r, f.val r • x.val (k-r)) = _
  have h := (conv_sum f (D L i x) k).of_norm.tsum_add (conv_sum (D L i f) x k).of_norm
  rw [← (conv_sum f x k).of_norm.tsum_const_smul]
  refine Eq.trans ?_ h
  refine tsum_congr fun r => ?_
  change freq L k i • (f.val r • x.val (k-r)) =
    f.val r • (freq L (k-r) i • x.val (k-r)) + (freq L r i * f.val r) • x.val (k-r)
  have hk : freq L k i = freq L (k-r) i + freq L r i := by rw [← fadd, sub_add_cancel]
  rw [hk, add_smul, mul_smul, smul_comm (freq L (k-r) i)]

lemma obound (L : ℝ) (k : Mode) :
    omega L k ≤ (1+3*‖2*Real.pi/L‖)*(1+‖k‖) := by
  apply Real.sqrt_le_iff.mpr
  refine ⟨by positivity, ?_⟩
  have hh := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => pow_le_pow_left₀ (norm_nonneg _) (fbound L k i) 2)
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
    Nat.cast_ofNat] at hh
  have hc := norm_nonneg (2*Real.pi/L)
  have hk := norm_nonneg k
  let z := ‖2*Real.pi/L‖*(1+‖k‖)
  have hz : 0 ≤ z := by unfold z; positivity
  change _ ≤ _ * z^2 at hh
  rw [add_mul, one_mul, mul_assoc]
  change _ ≤ (1+‖k‖+3*z)^2
  nlinarith [mul_nonneg hz hk]

def J (L : ℝ) (j : ℕ) : X →ₗ[ℝ] H where
  toFun x := ⟨fun k => omega L k ^ j • x.val k, by
    apply Memℓp.of_exponent_ge (q := 1) _ (by norm_num)
    apply memℓp_gen
    simp only [ENNReal.toReal_one, Real.rpow_one]
    refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) ?_
      ((fast x j).mul_left ((1+3*‖2*Real.pi/L‖)^j))
    intro k
    rw [norm_smul, Real.norm_of_nonneg (pow_nonneg (show 0 ≤ omega L k from Real.sqrt_nonneg _) _),
      ← mul_assoc, ← mul_pow]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (Real.sqrt_nonneg _)
      (obound L k) j) (norm_nonneg _)⟩
  map_add' := by intro x y; apply Subtype.ext; funext k; exact smul_add _ (x.val k) (y.val k)
  map_smul' := by intro a x; apply Subtype.ext; funext k; exact smul_comm _ a (x.val k)

lemma jval (L : ℝ) (j : ℕ) (x : X) (k : Mode) : J L j x k = omega L k ^ j • x.val k := rfl
lemma jzero (L : ℝ) (x : X) (k : Mode) : J L 0 x k = x.val k := by simp [jval]

lemma n0_le (L : ℝ) (x : X) : ‖J L 0 x‖ ≤ ‖J L 1 x‖ := by
  apply le_of_sq_le_sq _ (norm_nonneg _)
  refine hasSum_le (fun k => ?_) (hasSum_sq _) (hasSum_sq _)
  rw [jzero, jval, norm_smul, pow_one, mul_pow, Real.norm_eq_abs, sq_abs,
    omega, Real.sq_sqrt (by positivity)]
  exact le_mul_of_one_le_left (by positivity)
    (le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => sq_nonneg _))

lemma nd_le (L : ℝ) (i : Fin 3) (x : X) : ‖J L 0 (D L i x)‖ ≤ ‖J L 1 x‖ := by
  apply le_of_sq_le_sq _ (norm_nonneg _)
  refine hasSum_le (fun k => ?_) (hasSum_sq _) (hasSum_sq _)
  rw [jzero, jval, norm_smul, pow_one, mul_pow, Real.norm_eq_abs, sq_abs,
    omega, Real.sq_sqrt (by positivity)]
  change ‖freq L k i • x.val k‖^2 ≤ _
  rw [norm_smul, mul_pow]
  exact mul_le_mul_of_nonneg_right (le_add_of_nonneg_of_le zero_le_one
    (Finset.single_le_sum (f := fun a => ‖freq L k a‖^2) (fun _ _ => sq_nonneg _)
      (Finset.mem_univ i))) (sq_nonneg _)

lemma mat_le (L : ℝ) (Q : Block →ₗ[ℂ] Block) (x : X) :
    ‖J L 0 (mat Q x)‖ ≤ ‖LinearMap.toContinuousLinearMap Q‖ * ‖J L 0 x‖ := by
  let B := LinearMap.toContinuousLinearMap Q
  apply le_of_sq_le_sq _ (by positivity)
  rw [mul_pow]
  refine hasSum_le (fun k => ?_) (hasSum_sq _) ((hasSum_sq _).mul_left _)
  rw [jzero, jzero, ← mul_pow]
  exact pow_le_pow_left₀ (norm_nonneg _) (B.le_opNorm _) _

def move (r : Mode) (a : ℂ) (x : H) : H := by
  refine ⟨fun k => a • x (k-r), memℓp_gen ?_⟩
  have h := ((hasSum_sq x).summable.comp_injective (Equiv.subRight r).injective).mul_left (‖a‖^2)
  refine h.congr fun k => ?_
  simp [norm_smul, mul_pow]

lemma move_norm (r : Mode) (a : ℂ) (x : H) : ‖move r a x‖ = ‖a‖*‖x‖ := by
  refine (sq_eq_sq₀ (norm_nonneg _) (by positivity)).mp ?_
  rw [mul_pow]
  apply (hasSum_sq _).unique
  have h := ((Equiv.subRight r).hasSum_iff.mpr (hasSum_sq x)).mul_left (‖a‖^2)
  refine h.congr_fun fun k => ?_
  change ‖a • x (k-r)‖^2 = ‖a‖^2 * ‖x (k-r)‖^2
  rw [norm_smul, mul_pow]

lemma move_sum (L : ℝ) (f : S) (x : X) :
    HasSum (fun r => move r (f.val r) (J L 0 x)) (J L 0 (M f x)) := by
  have hs : Summable (fun r => move r (f.val r) (J L 0 x)) :=
    Summable.of_norm_bounded ((fast0 f).mul_right ‖J L 0 x‖) (fun r => (move_norm _ _ _).le)
  suffices h : ∑' r, move r (f.val r) (J L 0 x) = J L 0 (M f x) by rw [← h]; exact hs.hasSum
  apply Subtype.ext; funext k
  let ev : H →L[ℝ] Block := (lp.evalₗ (𝕜 := ℝ) (fun _ : Mode => Block) 2 k).mkContinuous 1
    (fun u => by simpa using lp.norm_apply_le_norm (by norm_num : (2:ENNReal) ≠ 0) u k)
  have he := ev.hasSum hs.hasSum
  change _ = J L 0 (M f x) k
  rw [jzero]
  refine he.unique ?_
  change HasSum (fun r => f.val r • J L 0 x (k-r)) _
  simp_rw [jzero]
  exact (conv_sum f x k).of_norm.hasSum

lemma conv_le (L : ℝ) (f : S) (x : X) :
    ‖J L 0 (M f x)‖ ≤ (∑' r, ‖f.val r‖) * ‖J L 0 x‖ := by
  rw [← (move_sum L f x).tsum_eq, ← tsum_mul_right]
  have h : Summable (fun r => ‖move r (f.val r) (J L 0 x)‖) := by
    simp_rw [move_norm]; exact (fast0 f).mul_right _
  simpa only [move_norm] using norm_tsum_le_tsum_norm h

lemma reblock (x y : Block) : inner ℝ x y = (inner ℂ x y).re := by
  rw [PiLp.inner_apply, PiLp.inner_apply, Complex.re_sum]
  exact Finset.sum_congr rfl fun i _ => rfl

lemma move_adj (r : Mode) (a : ℂ) (x y : H) :
    inner ℝ x (move r a y) = inner ℝ (move (-r) (conj a) x) y := by
  rw [lp.inner_eq_tsum, lp.inner_eq_tsum]
  rw [← (Equiv.addRight r).tsum_eq (fun k => inner ℝ (x k) (move r a y k))]
  apply tsum_congr
  intro k
  change inner ℝ (x (k+r)) (a • y (k+r-r)) = inner ℝ (conj a • x (k- -r)) (y k)
  rw [add_sub_cancel_right, sub_neg_eq_add, reblock,
    reblock, inner_smul_right, inner_smul_left]
  simp

lemma M_adj (L : ℝ) (f : S) (hf : ∀ k, f.val (-k) = conj (f.val k)) (x y : X) :
    inner ℝ (J L 0 x) (J L 0 (M f y)) = inner ℝ (J L 0 (M f x)) (J L 0 y) := by
  rw [real_inner_comm (J L 0 y) (J L 0 (M f x))]
  have h1 := (innerSL ℝ (J L 0 x)).hasSum (move_sum L f y)
  have h2 := (innerSL ℝ (J L 0 y)).hasSum (move_sum L f x)
  refine h1.unique ?_
  refine ((Equiv.neg Mode).hasSum_iff.mpr h2).congr_fun fun k => ?_
  change inner ℝ (J L 0 x) (move k (f.val k) (J L 0 y)) =
    inner ℝ (J L 0 y) (move (-k) (f.val (-k)) (J L 0 x))
  rw [move_adj, hf, real_inner_comm]

lemma D_skew (L : ℝ) (i : Fin 3) (x y : X) :
    inner ℝ (J L 0 x) (J L 0 (D L i y)) = - inner ℝ (J L 0 (D L i x)) (J L 0 y) := by
  rw [lp.inner_eq_tsum, lp.inner_eq_tsum, ← tsum_neg]
  refine tsum_congr fun k => ?_
  simp only [jzero]
  change inner ℝ (x.val k) (freq L k i • y.val k) = -inner ℝ (freq L k i • x.val k) (y.val k)
  rw [reblock, reblock, inner_smul_right, inner_smul_left]
  simp [freq]

lemma adv_cancel (L : ℝ) (f : S) (hf : ∀ k, f.val (-k) = conj (f.val k)) (x : X) :
    2 * inner ℝ (J L 0 x) (J L 0 (M f (D L 0 x))) =
      -inner ℝ (J L 0 x) (J L 0 (M (D L 0 f) x)) := by
  have h := D_skew L 0 x (M f x)
  rw [product, map_add, inner_add_right, real_inner_comm _ (J L 0 (D L 0 x)),
    ← M_adj L f hf] at h
  linarith

abbrev Q := Block →ₗ[ℂ] Block

def unit (a b : Fin 5) : Q where
  toFun x := WithLp.toLp 2 (fun i => if i = a then x b else 0)
  map_add' := by intro x y; ext i; by_cases hi : i = a <;> simp [hi]
  map_smul' := by intro c x; ext i; by_cases hi : i = a <;> simp [hi]

def swap (i : Fin 3) : Q := unit 1 i.succ.succ + unit i.succ.succ 1

def lower (i : Fin 3) : Q := unit i.succ.succ 2 + if i = 0 then unit 1 1 else 0

lemma adj_unit (a b : Fin 5) (x y : Block) :
    inner ℝ x (unit a b y) = inner ℝ (unit b a x) y := by
  simp [PiLp.inner_apply, unit, apply_ite, inner_zero_right]

lemma adj_swap (L : ℝ) (i : Fin 3) (x y : X) :
    inner ℝ (J L 0 x) (J L 0 (mat (swap i) y)) =
      inner ℝ (J L 0 (mat (swap i) x)) (J L 0 y) := by
  rw [lp.inner_eq_tsum, lp.inner_eq_tsum]
  refine tsum_congr fun k => ?_
  simp only [jzero]
  change inner ℝ (x.val k) (swap i (y.val k)) = inner ℝ (swap i (x.val k)) (y.val k)
  simp only [swap, LinearMap.add_apply, inner_add_left, inner_add_right, adj_unit]
  rw [add_comm]

lemma d_mat (L : ℝ) (i : Fin 3) (q : Q) (x : X) : D L i (mat q x) = mat q (D L i x) := by
  apply Subtype.ext; funext k
  exact (q.map_smul (freq L k i) (x.val k)).symm

lemma d_d (L : ℝ) (i j : Fin 3) (x : ↥(rapid E)) : D L i (D L j x) = D L j (D L i x) := by
  apply Subtype.ext; funext k
  exact smul_comm (freq L k i) (freq L k j) (x.val k)

lemma swap_cancel (L : ℝ) (i : Fin 3) (x : X) :
    inner ℝ (J L 0 x) (J L 0 (mat (swap i) (D L i x))) = 0 := by
  have h := D_skew L i x (mat (swap i) x)
  rw [d_mat, real_inner_comm _ (J L 0 (D L i x)), ← adj_swap] at h
  linarith

noncomputable def freeOp (L : ℝ) : X →ₗ[ℝ] X := mat (unit 0 1) +
  ∑ i : Fin 3, (mat (swap i)).comp (D L i)

def loss (L : ℝ) (f : S) : X →ₗ[ℝ] X :=
  ∑ i : Fin 3, (M (D L i f)).comp (mat (lower i))

def transport (L : ℝ) (f : S) : X →ₗ[ℝ] X := (M f).comp (D L 0) + loss L f

def kernel (L : ℝ) (f : S) : List (Fin 3) → S
  | [] => f
  | i::w => D L i (kernel L f w)

def op (L : ℝ) (f : S) (c : ℝ → ℝ) (w : List (Fin 3)) (t : ℝ) : X →ₗ[ℝ] X :=
  (if w = [] then freeOp L else 0) - c t • transport L (kernel L f w)

lemma d_free (L : ℝ) (i : Fin 3) (x : X) :
    D L i (freeOp L x) = freeOp L (D L i x) := by
  simp only [freeOp, LinearMap.add_apply, LinearMap.sum_apply, LinearMap.comp_apply,
    map_add, map_sum, d_mat]
  exact congrArg (_ + ·) (Finset.sum_congr rfl fun j _ => by rw [d_d L i j])

lemma d_loss (L : ℝ) (i : Fin 3) (f : S) (x : X) :
    D L i (loss L f x) = loss L f (D L i x) + loss L (D L i f) x := by
  simp only [loss, LinearMap.sum_apply, LinearMap.comp_apply, map_sum, product, d_mat]
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun j _ => by rw [d_d L i j]

lemma d_transport (L : ℝ) (i : Fin 3) (f : S) (x : X) :
    D L i (transport L f x) = transport L f (D L i x) + transport L (D L i f) x := by
  simp only [transport, LinearMap.add_apply, LinearMap.comp_apply, map_add, product, d_loss]
  rw [d_d L i 0, add_add_add_comm]

lemma d_op (L : ℝ) (f : S) (c : ℝ → ℝ) (i : Fin 3) (w : List (Fin 3)) (t : ℝ) (x : X) :
    D L i (op L f c w t x) = op L f c w t (D L i x) + op L f c (i::w) t x := by
  cases w <;> simp [op, kernel, map_sub, map_smul, d_free, d_transport, smul_add] <;> abel

def mass (f : S) := ∑' r, ‖f.val r‖
def size (q : Q) := ‖LinearMap.toContinuousLinearMap q‖
def freeC := size (unit 0 1) + ∑ i, size (swap i)
def lossC (L : ℝ) (f : S) := ∑ i, mass (D L i f) * size (lower i)

lemma mass_nn (f : S) : 0 ≤ mass f := tsum_nonneg fun _ => norm_nonneg _
lemma size_nn (q : Q) : 0 ≤ size q := norm_nonneg _
lemma loss_nn (L : ℝ) (f : S) : 0 ≤ lossC L f :=
  Finset.sum_nonneg fun _ _ => mul_nonneg (mass_nn _) (size_nn _)
lemma free_nn : 0 ≤ freeC := add_nonneg (size_nn _) (Finset.sum_nonneg fun _ _ => size_nn _)

lemma free_le (L : ℝ) (x : X) : ‖J L 0 (freeOp L x)‖ ≤ freeC * ‖J L 1 x‖ := by
  simp only [freeOp, freeC, LinearMap.add_apply, LinearMap.sum_apply, LinearMap.comp_apply,
    map_add, map_sum, add_mul, Finset.sum_mul]
  refine (norm_add_le _ _).trans (add_le_add ((mat_le _ _ _).trans
    (mul_le_mul_of_nonneg_left (n0_le L x) (size_nn _))) ?_)
  exact (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => (mat_le _ _ _).trans
    (mul_le_mul_of_nonneg_left (nd_le L i x) (size_nn _)))

lemma loss_le (L : ℝ) (f : S) (x : X) :
    ‖J L 0 (loss L f x)‖ ≤ lossC L f * ‖J L 0 x‖ := by
  simp only [loss, lossC, LinearMap.sum_apply, LinearMap.comp_apply, map_sum, Finset.sum_mul]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [mul_assoc]
  exact (conv_le _ _ _).trans (mul_le_mul_of_nonneg_left (mat_le _ _ _) (mass_nn _))

lemma op_le (L : ℝ) (f : S) (c : ℝ → ℝ) {d : ℝ} (hd : 0 ≤ d) (hc : ∀ t, ‖c t‖ ≤ d)
    (w : List (Fin 3)) : ∃ b : ℝ, 0 ≤ b ∧ ∀ t x, ‖J L 0 (op L f c w t x)‖ ≤ b * ‖J L 1 x‖ := by
  let g := kernel L f w
  refine ⟨freeC + d * (mass g + lossC L g), add_nonneg free_nn
    (mul_nonneg hd (add_nonneg (mass_nn _) (loss_nn _ _))), fun t x => ?_⟩
  rw [op, LinearMap.sub_apply, LinearMap.smul_apply, map_sub, map_smul, add_mul]
  refine (norm_sub_le _ _).trans (add_le_add ?_ ?_)
  · split
    · exact free_le _ _
    · rw [LinearMap.zero_apply, map_zero, norm_zero]; exact mul_nonneg free_nn (norm_nonneg _)
  · rw [norm_smul, mul_assoc]
    refine mul_le_mul (hc t) ?_ (norm_nonneg _) hd
    rw [transport, LinearMap.add_apply, LinearMap.comp_apply, map_add, add_mul]
    exact (norm_add_le _ _).trans (add_le_add
      ((conv_le _ _ _).trans (mul_le_mul_of_nonneg_left (nd_le _ _ _) (mass_nn _)))
      ((loss_le _ _ _).trans (mul_le_mul_of_nonneg_left (n0_le _ _) (loss_nn _ _))))

lemma op_bound (L : ℝ) (f : S) (hf : ∀ k, f.val (-k) = conj (f.val k))
    (c : ℝ → ℝ) {d : ℝ} (hd : 0 ≤ d) (hc : ∀ t, ‖c t‖ ≤ d) :
    ∃ b : ℝ, 0 ≤ b ∧ ∀ t x,
      |2 * inner ℝ (J L 0 x) (J L 0 (op L f c [] t x))| ≤ b * ‖J L 0 x‖^2 := by
  refine ⟨2*size (unit 0 1) + d*(mass (D L 0 f) + 2*lossC L f),
    add_nonneg (mul_nonneg (by norm_num) (size_nn _)) (mul_nonneg hd
      (add_nonneg (mass_nn _) (mul_nonneg (by norm_num) (loss_nn _ _)))), fun t x => ?_⟩
  have bound (z : X) (b : ℝ) (hz : ‖J L 0 z‖ ≤ b * ‖J L 0 x‖) :
      |inner ℝ (J L 0 x) (J L 0 z)| ≤ b * ‖J L 0 x‖^2 := by
    refine (abs_real_inner_le_norm _ _).trans ?_
    rw [sq, mul_left_comm]
    exact mul_le_mul_of_nonneg_left hz (norm_nonneg _)
  have twice (z : X) (b : ℝ) (hz : ‖J L 0 z‖ ≤ b * ‖J L 0 x‖) :
      |2 * inner ℝ (J L 0 x) (J L 0 z)| ≤ 2*b * ‖J L 0 x‖^2 := by
    rw [abs_mul, abs_of_pos (by norm_num : (0:ℝ)<2), mul_assoc]
    exact mul_le_mul_of_nonneg_left (bound z b hz) (by norm_num)
  simp only [op, kernel, ite_true, LinearMap.sub_apply, LinearMap.smul_apply,
    map_sub, map_smul, inner_sub_right, real_inner_smul_right, mul_sub, add_mul]
  refine (abs_sub _ _).trans (add_le_add ?_ ?_)
  · simp only [freeOp, LinearMap.add_apply, LinearMap.sum_apply, LinearMap.comp_apply,
      map_add, map_sum, inner_add_right, inner_sum, swap_cancel, Finset.sum_const_zero, add_zero]
    exact twice _ _ (mat_le _ _ _)
  · rw [mul_left_comm, abs_mul, mul_assoc]
    refine mul_le_mul (by simpa using hc t) ?_ (abs_nonneg _) hd
    rw [transport, LinearMap.add_apply, LinearMap.comp_apply, map_add, inner_add_right,
      mul_add, adv_cancel L f hf, add_mul]
    refine (abs_add_le _ _).trans (add_le_add ?_ (twice _ _ (loss_le _ _ _)))
    rw [abs_neg]
    exact bound _ _ (conv_le _ _ _)

def pack (L : ℝ) (k : Mode) (w v : ℂ) : Block := WithLp.toLp 2
  ![w,v,freq L k 0 * w,freq L k 1 * w,freq L k 2 * w]

def P (L : ℝ) (n : ℕ) : State n →ₗ[ℝ] X where
  toFun x := ⟨fun k => if h : k ∈ cube n then pack L k (x ⟨k,h⟩ false) (x ⟨k,h⟩ true) else 0, by
    intro j
    apply summable_of_ne_finset_zero (s := cube n)
    intro k hk
    simp [hk]⟩
  map_add' := by
    intro x y; apply Subtype.ext; funext k
    by_cases h : k ∈ cube n
    · ext i; fin_cases i <;> simp [pack, h, mul_add]
    · simp [h]
  map_smul' := by
    intro a x; apply Subtype.ext; funext k
    by_cases h : k ∈ cube n
    · ext i; fin_cases i <;> simp [pack, h, Complex.real_smul, mul_left_comm]
    · simp [h]

lemma p_in (L : ℝ) {n : ℕ} (x : State n) (k : ↥(cube n)) :
    (P L n x).val k = pack L k (x k false) (x k true) := by simp [P, k.property]

lemma p_out (L : ℝ) {n : ℕ} (x : State n) (k : Mode) (hk : k ∉ cube n) :
    (P L n x).val k = 0 := by simp [P, hk]

lemma jp (L : ℝ) (n j : ℕ) (x : State n) : J L j (P L n x) = encode L j n x := by
  apply Subtype.ext; funext k
  rw [jval]
  by_cases hk : k ∈ cube n <;> simp [P, pack, encode, Z, hk]

def seed (L : ℝ) (g : S) : X := by
  refine ⟨fun k => pack L k 0 (g.val k), ?_⟩
  intro j
  refine ((fast g j).mul_right ‖pack L 0 0 1‖).congr fun k => ?_
  have h : pack L k 0 (g.val k) = g.val k • pack L 0 0 1 := by
    ext i; fin_cases i <;> simp [pack]
  dsimp only
  rw [h, norm_smul, mul_assoc]

lemma seed_cut (L : ℝ) (g : S) (n j : ℕ) :
    J L j (P L n (init g.val n)) = cut n (J L j (seed L g)) := by
  apply Subtype.ext; funext k
  rw [cut_apply, jval, jval]
  by_cases h : k ∈ cube n <;> simp [P, seed, init, h]

lemma M_fin (n : ℕ) (f : S) (x : X) (hx : ∀ k ∉ cube n, x.val k = 0) (k : Mode) :
    (M f x).val k = ∑ l : ↥(cube n), f.val (k-l.val) • x.val l := by
  change (∑' r, f.val r • x.val (k-r)) = _
  rw [← (Equiv.subLeft k).tsum_eq (fun r => f.val r • x.val (k-r))]
  simp only [Equiv.subLeft_apply, sub_sub_cancel]
  rw [tsum_eq_sum (s := cube n) (fun l hl => by simp [hx l hl])]
  exact (Finset.sum_attach (cube n) (fun l => f.val (k-l) • x.val l)).symm

lemma dval (L : ℝ) (i : Fin 3) (x : X) (k : Mode) :
    (D L i x).val k = freq L k i • x.val k := rfl
lemma sval (L : ℝ) (i : Fin 3) (f : S) (k : Mode) :
    (D L i f).val k = freq L k i * f.val k := rfl
lemma matval (q : Q) (x : X) (k : Mode) : (mat q x).val k = q (x.val k) := rfl
lemma sumval (x : Fin 3 → X) (k : Mode) : (∑ i, x i).val k = ∑ i, (x i).val k := by
  simp [Fin.sum_univ_three]

lemma free_pack (L : ℝ) (k : Mode) (w v : ℂ) :
    unit 0 1 (pack L k w v) + ∑ i, swap i (freq L k i • pack L k w v) =
    pack L k v (∑ i, freq L k i * (freq L k i * w)) := by
  ext i; fin_cases i <;> simp [unit, swap, Fin.sum_univ_three, pack, Fin.succ]

lemma adv_pack (L : ℝ) (k l : Mode) (a w v : ℂ) :
    a • (freq L l 0 • pack L l w v) +
      (∑ i, (freq L (k-l) i * a) • lower i (pack L l w v)) =
    pack L k (a * (freq L l 0 * w)) (freq L k 0 * (a * v)) := by
  have sub (i : Fin 3) : freq L (k-l) i = freq L k i - freq L l i :=
    eq_sub_of_add_eq (by rw [← fadd, sub_add_cancel])
  ext i; fin_cases i <;> simp [unit, lower, Fin.sum_univ_three, pack, Fin.succ, sub] <;> ring

lemma pack_sum (L : ℝ) {n : ℕ} (k : Mode) (a b : ↥(cube n) → ℂ) :
    (∑ l, pack L k (a l) (freq L k 0 * b l)) =
      pack L k (∑ l, a l) (freq L k 0 * ∑ l, b l) := by
  ext i; fin_cases i <;> simp [pack, Finset.mul_sum]

lemma time_pack (L : ℝ) (k : Mode) (a : ℝ) (w v z u : ℂ) :
    pack L k w v - a • pack L k z u = pack L k (w-a • z) (v-a • u) := by
  ext i; fin_cases i <;> simp [pack, Complex.real_smul] <;> ring

lemma free_symbol (L : ℝ) (n : ℕ) (x : State n) (k : ↥(cube n)) :
    (freeOp L (P L n x)).val k = (P L n (free L n x)).val k := by
  simp only [freeOp, LinearMap.add_apply, LinearMap.sum_apply, LinearMap.comp_apply,
    Submodule.coe_add, Pi.add_apply, sumval, matval, dval, p_in]
  exact free_pack L k (x k false) (x k true)

lemma adv_symbol (L : ℝ) (f : S) (n : ℕ) (x : State n) (k : ↥(cube n)) :
    (transport L f (P L n x)).val k = (P L n (shift L f.val n x)).val k := by
  have hd (l : Mode) (h : l ∉ cube n) : (D L 0 (P L n x)).val l = 0 := by
    rw [dval, p_out L x l h, smul_zero]
  have hm (i : Fin 3) (l : Mode) (h : l ∉ cube n) : (mat (lower i) (P L n x)).val l = 0 := by
    rw [matval, p_out L x l h, map_zero]
  have hsum (i : Fin 3) := M_fin n (D L i f) _ (hm i) k
  simp only [transport, loss, LinearMap.add_apply, LinearMap.sum_apply, LinearMap.comp_apply,
    Submodule.coe_add, Pi.add_apply, sumval, M_fin n f _ hd, hsum, matval, dval, sval, p_in]
  rw [Finset.sum_comm (s := Finset.univ (α := Fin 3)), ← Finset.sum_add_distrib]
  simp_rw [adv_pack]
  rw [pack_sum]
  rfl

lemma symbol (L : ℝ) (f : S) (c : ℝ → ℝ) (n j : ℕ) (x : State n) (t : ℝ) :
    J L j (P L n (rhs L f.val (c t) x)) = cut n (J L j (op L f c [] t (P L n x))) := by
  apply Subtype.ext; funext k
  rw [cut_apply, jval, jval]
  by_cases hk : k ∈ cube n
  · let a : ↥(cube n) := ⟨k,hk⟩
    simp only [hk, ↓reduceIte]
    apply congrArg (fun y : Block => omega L k ^ j • y)
    simp only [rhs, op, kernel, ite_true, LinearMap.sub_apply, LinearMap.smul_apply,
      map_sub, map_smul, Submodule.coe_sub, Submodule.coe_smul_of_tower, Pi.sub_apply,
      Pi.smul_apply]
    rw [free_symbol L n x a, adv_symbol L f n x a]
  · simp [hk, p_out L _ k hk]

lemma conjugate (L : ℝ) (h : Space → ℝ) (k : Mode) :
    coeff L h (-k) = conj (coeff L h k) := by
  unfold coeff
  rw [map_mul, map_inv₀, Complex.conj_ofReal, ← integral_conj]
  congr 1
  apply MeasureTheory.integral_congr_ae
  exact Filter.Eventually.of_forall fun x => by
    have h2 : conj (2:ℂ) = 2 := by
      rw [show (2:ℂ) = 1+1 by norm_num, map_add, map_one]
    simp [freq, ← Complex.exp_conj, h2]

lemma realize (L : ℝ) (I : ℝ → ℝ) (m : ℝ) (f g : S)
    (hf : ∀ k, f.val (-k) = conj (f.val k))
    {d : ℝ} (hd : 0 ≤ d) (hc : ∀ t, ‖m * deriv I t‖ ≤ d) :
    Spatial I m L f.val g.val := by
  let c := fun t => m * deriv I t
  refine ⟨X, inferInstance, inferInstance, J L, D L, op L f c, P L, seed L g, ?_, ?_,
    d_op L f c, op_le L f c hd hc, op_bound L f hf c hd hc, jp L, seed_cut L g,
    symbol L f c⟩
  · intro j x k
    rw [jval, jval, pow_succ', mul_smul]
  · intro j i x k
    rw [jval, jval, dval, smul_comm]

lemma bounded_pulse {I f : ℝ → ℝ} (pulse : Pulse I f) (m : ℝ) :
    ∃ d : ℝ, 0 ≤ d ∧ ∀ t, ‖m * deriv I t‖ ≤ d := by
  have hs : Continuous (fun t => m * deriv I t) :=
    continuous_const.mul (pulse.smooth.continuous_deriv (by simp))
  obtain ⟨b, hb⟩ := (isCompact_Icc (a := (100:ℝ)) (b := 101)).exists_bound_of_continuousOn
    hs.continuousOn
  refine ⟨max b 0, le_max_right _ _, fun t => ?_⟩
  by_cases ht : t ∈ Set.Icc (100:ℝ) 101
  · exact (hb t ht).trans (le_max_left _ _)
  have hz : deriv I t = 0 := by
    rcases not_and_or.mp ht with ht|ht
    · have he : I =ᶠ[𝓝 t] fun _ => 0 := (gt_mem_nhds (lt_of_not_ge ht)).mono
        (fun x hx => pulse.early x (le_of_lt hx))
      rw [he.deriv_eq, deriv_const]
    · have he : I =ᶠ[𝓝 t] fun _ => 1 := (lt_mem_nhds (lt_of_not_ge ht)).mono
        (fun x hx => pulse.late x (le_of_lt hx))
      rw [he.deriv_eq, deriv_const]
  simp [hz]

end Discrete

/-- Discharges the first argument to from_two_bridges for the given smooth
compact data, for every real m. The support hypothesis is supplied by OnPrepared. -/
theorem spatial {I f : ℝ → ℝ} (pulse : Pulse I f) (m : ℝ) {g : Space → ℝ}
    (smooth : ContDiff ℝ ∞ g) :
    OnPrepared I f m g (fun _ L F G => Spatial I m L F G) := by
  intro R hR hg _
  let L := 2 * (R + 124)
  let F : Discrete.S := ⟨coeff L (profile f), profile_rapid pulse (H₀ := R+124) (by linarith)⟩
  let G : Discrete.S := ⟨coeff L g, xyz_rapid hR smooth hg⟩
  obtain ⟨d, hd, hc⟩ := Discrete.bounded_pulse pulse m
  exact Discrete.realize L I m F G (Discrete.conjugate _ _) hd hc

/-- The actual convergent Fourier trajectory family for the common cube. -/
theorem sequences {I f : ℝ → ℝ} (pulse : Pulse I f) (m : ℝ) {g : Space → ℝ}
    (smooth : ContDiff ℝ ∞ g) :
    OnPrepared I f m g (fun _ L F G => Sequence I m L F G) := by
  intro R hR hg hp
  exact sequence_of_spatial pulse (by linarith : 0 < 2 * (R + 124))
    (spatial pulse m smooth R hR hg hp)

/-- Only the smooth scalar reconstruction remains. -/
theorem from_reconstruction {I f : ℝ → ℝ} (pulse : Pulse I f) (cmp : Comparison I f 0)
    (m : ℝ) {g : Space → ℝ} (smooth : ContDiff ℝ ∞ g) (compact : HasCompactSupport g)
    (reconstruct : OnPrepared I f m g (fun H₀ L F G =>
      Sequence I m L F G → StripSolution I f m H₀ g)) :
    ∃ u : Scalar, ContDiff ℝ ∞ u ∧
      (∀ p : Point, p 0 = 0 → u p = 0 ∧ coordD 0 u p = (g ∘ PulseCollar.xyz) p) ∧
      (∀ p, slab p → divWave (jInv I f m) u p = 0) :=
  from_two_bridges pulse cmp m smooth compact (spatial pulse m smooth) reconstruct

end Mission.PulseModes
end

open scoped ContDiff
namespace Mission
noncomputable section
open Filter Topology
namespace PulseModes
namespace Reconstruct
abbrev Arr := ℝ → Mode → ℂ

def Good (U : Arr) : Prop := ∀ j : ℕ, ∃ B : Mode → ℝ, Summable B ∧
  ∀ t ∈ Set.Ioo (-123 : ℝ) 123, ∀ k, (1+‖k‖)^j * ‖U t k‖ ≤ B k

def Sol (I : ℝ → ℝ) (m L : ℝ) (F G : Mode → ℂ) : Prop :=
  ∃ W V : Arr, Good W ∧ Good V ∧ (∀ k, W 0 k = 0 ∧ V 0 k = G k) ∧
    ∀ t ∈ Set.Ioo (-123:ℝ) 123, ∀ k,
    HasDerivAt (fun s => W s k)
      (V t k - (m * deriv I t : ℝ) * ∑' l, F (k-l) * (freq L l 0 * W t l)) t ∧
    HasDerivAt (fun s => V s k)
      ((∑ i, freq L k i * (freq L k i * W t k)) -
        (m * deriv I t : ℝ) * (freq L k 0 * ∑' l, F (k-l) * V t l)) t

private abbrev slabT := Set.Ioo (-123:ℝ) 123
private abbrev fullT := Set.Icc (-123:ℝ) 123
private abbrev halfT := Set.Icc (0:ℝ) 123

private lemma join_signs {U : ℕ → ℝ → H}
    (hu : ∀ σ : ℝ, |σ| = 1 → ∃ W : ℝ → H, ContinuousOn W halfT ∧
      TendstoUniformlyOn (fun n t => U n (σ*t)) W atTop halfT) :
    ∃ X : ℝ → H, ContinuousOn X fullT ∧ TendstoUniformlyOn U X atTop fullT := by
  obtain ⟨P, cp, up⟩ := hu 1 (by norm_num)
  obtain ⟨M, cm, um⟩ := hu (-1) (by norm_num)
  simp only [one_mul] at up
  simp only [neg_one_mul] at um
  let X (t : ℝ) := if 0 ≤ t then P t else M (-t)
  have he : P 0 = M (-0) := by
    simpa using tendsto_nhds_unique (up.tendsto_at (x := 0) (by norm_num [halfT]))
      (by simpa using um.tendsto_at (x := 0) (by norm_num [halfT]) :
        Tendsto (fun n => U n 0) atTop (𝓝 (M 0)))
  refine ⟨X, ?_, ?_⟩
  · have c1 : ContinuousOn X halfT := cp.congr (fun t ht => by simp [X, ht.1])
    have c2 : ContinuousOn X (Set.Icc (-123:ℝ) 0) := by
      have cm' : ContinuousOn (fun t => M (-t)) (Set.Icc (-123:ℝ) 0) :=
        cm.comp continuousOn_id.neg (fun t ht => ⟨neg_nonneg.mpr ht.2, neg_le.mp ht.1⟩)
      apply cm'.congr
      intro t ht
      unfold X
      split
      · rename_i h
        exact (le_antisymm ht.2 h) ▸ he
      · rfl
    exact (c2.union_of_isClosed c1 isClosed_Icc isClosed_Icc).mono fun t ht =>
      (le_total t 0).imp (fun h => ⟨ht.1, h⟩) (fun h => ⟨h, ht.2⟩)
  · rw [Metric.tendstoUniformlyOn_iff] at up um ⊢
    intro ε hε
    filter_upwards [up ε hε, um ε hε] with n hp hm t ht
    by_cases ht0 : 0 ≤ t
    · simpa only [X, ht0, ↓reduceIte] using hp t ⟨ht0, ht.2⟩
    · simpa only [X, ht0, ↓reduceIte, neg_neg] using
        hm (-t) ⟨neg_nonneg.mpr (le_of_not_ge ht0), neg_le.mp ht.1⟩

private lemma pass_deriv {U : ℕ → ℝ → H} {X : ℝ → H}
    (cx : ContinuousOn X fullT) (hu : TendstoUniformlyOn U X atTop fullT)
    {A : H → ℂ} (ca : Continuous A) {D : ℝ × H → ℂ} (cd : Continuous D)
    (hd : ∀ᶠ n in atTop, ∀ t, HasDerivAt (fun s => A (U n s)) (D (t, U n t)) t)
    {t : ℝ} (ht : t ∈ slabT) :
    HasDerivAt (fun s => A (X s)) (D (t, X t)) t := by
  have ht' : fullT ∈ 𝓝 t := Icc_mem_nhds ht.1 ht.2
  have cxt := cx.continuousAt ht'
  let p := (atTop : Filter ℕ) ×ˢ 𝓝 t
  have h1 : Tendsto (fun q : ℕ × ℝ => X q.2) p (𝓝 (X t)) := cxt.tendsto.comp tendsto_snd
  have h2 : Tendsto (fun q : ℕ × ℝ => U q.1 q.2) p (𝓝 (X t)) := by
    rw [Metric.tendsto_nhds] at h1 ⊢
    intro ε hε
    have h := (Metric.tendstoUniformlyOn_iff.mp hu (ε/2) (by positivity)).prod_mk
      (show ∀ᶠ s in 𝓝 t, s ∈ fullT from ht')
    filter_upwards [h, h1 (ε/2) (by positivity)] with q hq hx
    exact lt_of_le_of_lt (dist_triangle _ (X q.2) _)
      (by rw [dist_comm (U q.1 q.2)]; linarith [hq.1 q.2 hq.2])
  refine hasDerivAt_of_tendstoUniformlyOnFilter (l := atTop)
    (f := fun n s => A (U n s)) (f' := fun n s => D (s, U n s)) (g' := fun s => D (s, X s)) ?_
    ((hd.prod_inl (𝓝 t)).mono fun q h => h q.2) ?_
  · rw [tendstoUniformlyOnFilter_iff_tendsto]
    exact ((cd.continuousAt.tendsto.comp (tendsto_snd.prodMk_nhds h1)).prodMk_nhds
      (cd.continuousAt.tendsto.comp (tendsto_snd.prodMk_nhds h2))).mono_right (nhds_le_uniformity _)
  · exact Eventually.mono ht' fun s hs => ca.continuousAt.tendsto.comp (hu.tendsto_at hs)

private def row (k : Mode) (i : Fin 5) (x : H) : ℂ := x k i

private lemma row_cont (k : Mode) (i : Fin 5) : Continuous (row k i) :=
  (PiLp.continuous_apply 2 (fun _ : Fin 5 => ℂ) i).comp
    (lp.evalCLM ℂ (fun _ : Mode => Block) 2 k).continuous

private lemma row_bound (k : Mode) (i : Fin 5) (x : H) : ‖row k i x‖ ≤ ‖x‖ :=
  (PiLp.norm_apply_le (x k) i).trans (lp.norm_apply_le_norm (by norm_num) x k)

private def mix (F : Mode → ℂ) (k : Mode) (i : Fin 5) (x : H) :=
  ∑' l, F (k-l) * row l i x

private lemma mix_cont {F : Mode → ℂ} (hF : Summable fun k => ‖F k‖) (k : Mode) (i : Fin 5) :
    Continuous (mix F k i) := by
  rw [continuous_iff_continuousAt]
  intro x
  have h := (hF.comp_injective (show Function.Injective (fun l => k-l) from
    fun a b he => sub_right_inj.mp he)).mul_right (‖x‖+1)
  apply tendsto_tsum_of_dominated_convergence (f := fun y l => F (k-l) * row l i y)
    (g := fun l => F (k-l) * row l i x) h
  · intro l
    exact ((row_cont l i).const_mul (F (k-l))).tendsto x
  · filter_upwards [continuous_norm.continuousAt.eventually (gt_mem_nhds
      (show ‖x‖ < ‖x‖+1 by linarith))] with y hy l
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_left ((row_bound l i y).trans hy.le) (norm_nonneg _)

private lemma inside_eventually (k : Mode) : ∀ᶠ n in atTop, k ∈ cube n := by
  obtain ⟨N, hn⟩ := exists_nat_gt ‖k‖
  exact (eventually_ge_atTop N).mono fun n nh => by
    by_contra hk
    exact hn.not_ge (norm_outside nh hk)

private lemma grade_bound {L : ℝ} (hL : 0 < L) (k : Mode) :
    1 + ‖k‖ ≤ (1 + L / (2 * Real.pi)) * omega L k := by
  have op : 0 ≤ omega L k := Real.sqrt_nonneg _
  have osq : omega L k ^ 2 = 1 + ∑ i, ‖freq L k i‖^2 := Real.sq_sqrt (by positivity)
  have h1 : 1 ≤ omega L k := by
    apply le_of_sq_le_sq _ op
    rw [osq, one_pow]
    exact le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => sq_nonneg _)
  rw [add_mul, one_mul]
  apply add_le_add h1
  rw [pi_norm_le_iff_of_nonneg (mul_nonneg (by positivity) op)]
  intro i
  have hi : ‖freq L k i‖ ≤ omega L k := by
    apply le_of_sq_le_sq _ op
    rw [osq]
    exact le_add_of_nonneg_of_le zero_le_one (Finset.single_le_sum
      (f := fun a => ‖freq L k a‖^2) (fun a _ => sq_nonneg _) (Finset.mem_univ i))
  have eq : ‖k i‖ = L / (2 * Real.pi) * ‖freq L k i‖ := by
    rw [freq, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, norm_mul,
      Real.norm_of_nonneg (by positivity : 0 ≤ 2 * Real.pi / L), Int.norm_cast_real]
    field_simp [Real.pi_pos.ne']
  rw [eq]
  exact mul_le_mul_of_nonneg_left hi (by positivity)

private lemma limit_good {L : ℝ} (hL : 0 < L) {y : ∀ n, ℝ → State n} {X : ℝ → H}
    (u0 : TendstoUniformlyOn (fun n t => encode L 0 n (y n t)) X atTop fullT)
    (lim : ∀ j, ∃ Y : ℝ → H, ContinuousOn Y fullT ∧
      TendstoUniformlyOn (fun n t => encode L j n (y n t)) Y atTop fullT)
    (i : Fin 5) : Good (fun t k => row k i (X t)) := by
  intro j
  let b := 1 + L / (2 * Real.pi)
  let d := j+6
  obtain ⟨Y, cy, uy⟩ := lim d
  obtain ⟨C, hc⟩ := isCompact_Icc.exists_bound_of_continuousOn cy
  refine ⟨_, summable_mode_inv.mul_left (b^d * C), ?_⟩
  intro t ht k
  have ht' : t ∈ fullT := Set.Ioo_subset_Icc_self ht
  have he : row k i (Y t) = omega L k ^ d • row k i (X t) := by
    apply tendsto_nhds_unique ((row_cont k i).continuousAt.tendsto.comp (uy.tendsto_at ht'))
    refine (tendsto_const_nhds.smul ((row_cont k i).continuousAt.tendsto.comp
      (u0.tendsto_at ht'))).congr' ?_
    filter_upwards [inside_eventually k] with n hn
    simp [row, encode, hn]
  have hp : 0 ≤ omega L k := Real.sqrt_nonneg _
  have hb : 0 ≤ b := by unfold b; positivity
  have hm := (row_bound k i (Y t)).trans (hc t ht')
  rw [he, norm_smul, Real.norm_of_nonneg (pow_nonneg hp d)] at hm
  rw [← div_eq_mul_inv, le_div_iff₀ (by positivity), mul_right_comm, ← pow_add]
  calc
    _ ≤ (b * omega L k)^d * ‖row k i (X t)‖ := mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ (by positivity) (grade_bound hL k) d) (norm_nonneg _)
    _ ≤ b^d * C := by rw [mul_pow, mul_assoc]; exact mul_le_mul_of_nonneg_left hm (by positivity)

private lemma row_encode {L : ℝ} {n : ℕ} (x : State n) (k : ↥(cube n)) (i : Fin 5) :
    row k i (encode L 0 n x) = ![x k false, x k true, Z L x k 0, Z L x k 1, Z L x k 2] i := by
  simp [row, encode, k.property]

private lemma mix_encode (L : ℝ) {n : ℕ} (x : State n) (F : Mode → ℂ) (k : Mode) (i : Fin 5) :
    mix F k i (encode L 0 n x) = ∑ l : ↥(cube n), F (k-l.val) *
      ![x l false, x l true, Z L x l 0, Z L x l 1, Z L x l 2] i := by
  unfold mix
  rw [tsum_eq_sum (s := cube n) (fun l hl => by simp [row, encode, hl]), ← Finset.sum_coe_sort]
  exact Finset.sum_congr rfl fun l _ => by rw [row_encode]

private def dW (I : ℝ → ℝ) (m : ℝ) (F : Mode → ℂ) (k : Mode) (p : ℝ × H) :=
  row k 1 p.2 - (m * deriv I p.1 : ℝ) * mix F k 2 p.2

private def dV (I : ℝ → ℝ) (m L : ℝ) (F : Mode → ℂ) (k : Mode) (p : ℝ × H) :=
  (∑ i, freq L k i * (freq L k i * row k 0 p.2)) -
    (m * deriv I p.1 : ℝ) * (freq L k 0 * mix F k 1 p.2)

private lemma finite_rows {I : ℝ → ℝ} {m L : ℝ} {F : Mode → ℂ} {n : ℕ} {y : ℝ → State n}
    (hy : Equations L F (fun t => m * deriv I t) y) (k : ↥(cube n)) (t : ℝ) :
    HasDerivAt (fun s => row k 0 (encode L 0 n (y s))) (dW I m F k (t, encode L 0 n (y t))) t ∧
    HasDerivAt (fun s => row k 1 (encode L 0 n (y s))) (dV I m L F k (t, encode L 0 n (y t))) t := by
  simp only [dW, dV, row_encode, mix_encode]
  exact ⟨(hy t k).1, (hy t k).2.1⟩

theorem sol_of_sequence {I f : ℝ → ℝ} (P : Pulse I f) {m L : ℝ} (hL : 0 < L)
    {F G : Mode → ℂ} (hF : Summable fun k => ‖F k‖) (seq : Sequence I m L F G) :
    Sol I m L F G := by
  obtain ⟨y, hy, lim⟩ := seq
  have limits (j : ℕ) : ∃ Y : ℝ → H, ContinuousOn Y fullT ∧
      TendstoUniformlyOn (fun n t => encode L j n (y n t)) Y atTop fullT :=
    join_signs fun σ hs => lim σ hs j
  obtain ⟨X, cx, ux⟩ := limits 0
  let U (n : ℕ) (t : ℝ) := encode L 0 n (y n t)
  have hr (k : Mode) (i : Fin 5) (t : ℝ) (ht : t ∈ fullT) :
      Tendsto (fun n => row k i (U n t)) atTop (𝓝 (row k i (X t))) :=
    (row_cont k i).continuousAt.tendsto.comp (ux.tendsto_at ht)
  refine ⟨fun t k => row k 0 (X t), fun t k => row k 1 (X t),
    limit_good hL ux limits 0, limit_good hL ux limits 1, ?_, ?_⟩
  · intro k
    have ht : (0:ℝ) ∈ fullT := by norm_num [fullT]
    constructor
    · refine tendsto_nhds_unique (hr k 0 0 ht) (tendsto_const_nhds.congr' ?_)
      filter_upwards [inside_eventually k] with n hn
      simp [U, (hy n).2.1, row, encode, hn, init]
    · refine tendsto_nhds_unique (hr k 1 0 ht) (tendsto_const_nhds.congr' ?_)
      filter_upwards [inside_eventually k] with n hn
      simp [U, (hy n).2.1, row, encode, hn, init]
  intro t ht k
  have hz (l : Mode) : row l 2 (X t) = freq L l 0 * row l 0 (X t) := by
    have ht' : t ∈ fullT := Set.Ioo_subset_Icc_self ht
    refine tendsto_nhds_unique (hr l 2 t ht')
      ((tendsto_const_nhds.mul (hr l 0 t ht')).congr' ?_)
    filter_upwards [inside_eventually l] with n hn
    simp [U, row, encode, hn, Z]
  have ci : Continuous (deriv I) := (contDiff_infty_iff_deriv.mp P.smooth).2.continuous
  have cw : Continuous (dW I m F k) := by
    unfold dW
    exact ((row_cont k 1).comp continuous_snd).sub
      ((Complex.continuous_ofReal.comp (continuous_const.mul (ci.comp continuous_fst))).mul
        ((mix_cont hF k 2).comp continuous_snd))
  have cv : Continuous (dV I m L F k) := by
    unfold dV
    exact (continuous_finsetSum _ fun i _ => continuous_const.mul
      (continuous_const.mul ((row_cont k 0).comp continuous_snd))).sub
      ((Complex.continuous_ofReal.comp (continuous_const.mul (ci.comp continuous_fst))).mul
        (continuous_const.mul ((mix_cont hF k 1).comp continuous_snd)))
  have dw := pass_deriv cx ux (row_cont k 0) cw ((inside_eventually k).mono
    (fun n hn s => (finite_rows (hy n).2.2 ⟨k,hn⟩ s).1)) ht
  have dv := pass_deriv cx ux (row_cont k 1) cv ((inside_eventually k).mono
    (fun n hn s => (finite_rows (hy n).2.2 ⟨k,hn⟩ s).2)) ht
  simp only [dW, mix, hz] at dw
  exact ⟨dw, dv⟩

end Reconstruct
end PulseModes
end
end Mission

noncomputable section
open Filter Topology MeasureTheory UnitAddTorus
open scoped ContDiff
namespace Mission.PulseModes

namespace Reconstruct
open PulseCollar
abbrev Tor := UnitAddTorus (Fin 3)

def phase (L : ℝ) (k : Mode) (x : Space) : ℂ := Complex.exp (∑ i, freq L k i * x i)

def proj (x : Space) : Tor := fun i => (x i : UnitAddCircle)

def embed (x : Space) : Point := ![0,x 0,x 1,x 2]

private theorem embed_xyz (x : Space) : xyz (embed x) = x := by
  funext i; fin_cases i <;> rfl

private theorem cube_embed {H : ℝ} (x : Space) (hx : ∀ i, |x i| ≤ H) : PulseCollar.cube H (embed x) := by
  intro i hi
  fin_cases i
  · exact (hi rfl).elim
  · exact hx 0
  · exact hx 1
  · exact hx 2

attribute [local instance] instMeasureSpaceUnitAddCircle

local instance : IsProbabilityMeasure (volume : Measure UnitAddCircle) :=
  inferInstanceAs (IsProbabilityMeasure (AddCircle.haarAddCircle (T := 1)))
local instance : (volume : Measure UnitAddCircle).IsOpenPosMeasure :=
  inferInstanceAs (AddCircle.haarAddCircle (T := 1)).IsOpenPosMeasure

local instance : (volume : Measure Tor).IsOpenPosMeasure :=
  inferInstanceAs (Measure.pi (fun _ : Fin 3 => AddCircle.haarAddCircle (T := 1))).IsOpenPosMeasure

theorem basis_sum (f : C(Tor, ℂ)) (hs : Summable (fun k : Mode => ‖mFourierCoeff f k‖)) (x : Tor) :
    HasSum (fun k => mFourierCoeff f k * mFourier k x) (f x) := by
  let a (k : Mode) := mFourierCoeff f k • mFourier k
  have ha : Summable a := Summable.of_norm (by simpa only [a, norm_smul, mFourier_norm, mul_one] using hs)
  let T := ContinuousMap.toLp (α := Tor) (E := ℂ) 2 volume ℂ
  have ht : HasSum (fun k => T (a k)) (T f) := by
    simpa only [a, map_smul, mFourierBasis_repr, mFourierCoeff_toLp, coe_mFourierBasis, T, mFourierLp]
      using (mFourierBasis (d := Fin 3)).hasSum_repr (T f)
  have he : (∑' k, a k) = f := ContinuousMap.toLp_injective (p := 2) (𝕜 := ℂ) volume
    ((T.hasSum ha.hasSum).unique ht)
  exact ContinuousMap.hasSum_apply (he ▸ ha.hasSum : HasSum a f) x

private theorem proj_quotient : IsQuotientMap proj := by
  let c : ℝ → UnitAddCircle := fun x => x
  have hs : Function.Surjective c := QuotientAddGroup.mk_surjective
  have ho : IsOpenMap c := QuotientAddGroup.isOpenMap_coe
  have hc : Continuous c := AddCircle.continuous_mk' 1
  exact (IsOpenMap.piMap (f := fun _ : Fin 3 => c) (fun _ => ho) (Eventually.of_forall fun _ => hs)).isQuotientMap
    (continuous_pi fun i => hc.comp (continuous_apply i)) (Function.Surjective.piMap fun _ => hs)

private theorem proj_fold {H : ℝ} (hH : 0 < H) {x y : Space} (he : proj x = proj y) :
    fold H (embed ((2*H) • x)) = fold H (embed ((2*H) • y)) := by
  have hv (i : Fin 3) : ∃ n : ℤ, y i = x i + n := by
    have h : (x i : UnitAddCircle) = (y i : UnitAddCircle) := congrFun he i
    obtain ⟨n, hn⟩ := AddSubgroup.mem_zmultiples_iff.mp (QuotientAddGroup.eq.mp h)
    use n
    simp only [zsmul_eq_mul, mul_one] at hn
    linarith
  have hl (i : Fin 3) : 2*H*x i - 2*H*(⌊2*H*x i/(2*H) + 1/2⌋ : ℤ) =
      2*H*y i - 2*H*(⌊2*H*y i/(2*H) + 1/2⌋ : ℤ) := by
    obtain ⟨n, hn⟩ := hv i
    have hr (s : ℝ) : 2*H*s/(2*H) = s := by field_simp
    rw [hr, hr, hn, add_right_comm (x i) (n:ℝ), Int.floor_add_intCast, Int.cast_add]
    ring
  funext i
  fin_cases i
  · rfl
  · exact hl 0
  · exact hl 1
  · exact hl 2

private theorem descend {H : ℝ} (hH : 0 < H) {g : Space → ℝ}
    (hc : Continuous ((g ∘ xyz) ∘ fold H)) :
    ∃ f : C(Tor, ℂ), ∀ x : Space, f (proj x) = (g (xyz (fold H (embed ((2*H) • x)))) : ℂ) := by
  let a : Space → ℂ := fun x => g (xyz (fold H (embed ((2*H) • x))))
  have he : Continuous (fun x : Space => embed ((2*H) • x)) := by
    apply continuous_pi
    intro i
    fin_cases i <;> simp [embed] <;> fun_prop
  have ha : Continuous a := Complex.continuous_ofReal.comp (hc.comp he)
  obtain ⟨r,hr⟩ := proj_quotient.surjective.hasRightInverse
  have ht : (a ∘ r) ∘ proj = a := by
    funext x
    exact congrArg (fun p => (g (xyz p) : ℂ)) (proj_fold hH (hr (proj x)))
  exact ⟨⟨a ∘ r, proj_quotient.continuous_iff.mpr (ht.symm ▸ ha)⟩, fun x => congrFun ht x⟩

private theorem phase_proj {L : ℝ} (hL : 0 < L) (x : Space) (k : Mode) :
    phase L k (L • x) = mFourier k (proj x) := by
  unfold phase
  rw [Complex.exp_sum]
  change _ = ∏ i, fourier (k i) (proj x i)
  apply Finset.prod_congr rfl
  intro i _
  rw [show proj x i = (x i : UnitAddCircle) from rfl, fourier_coe_apply]
  congr 1
  simp only [freq, Pi.smul_apply, smul_eq_mul, Complex.ofReal_mul, Complex.ofReal_div,
    Complex.ofReal_ofNat, Complex.ofReal_intCast, Complex.ofReal_one]
  field_simp [Complex.ofReal_ne_zero.mpr hL.ne']


private theorem phase_neg (L : ℝ) (k : Mode) (x : Space) :
    phase L (-k) x = Complex.exp (-(∑ i, freq L k i * x i)) := by
  simp [phase, freq, Finset.sum_neg_distrib]

private theorem match_coeff {R H : ℝ} (hH : 0 < H) (hR : R < H) {g : Space → ℝ}
    (hg : ∀ p : Point, R < rad p → (g ∘ xyz) p = 0)
    (f : C(Tor, ℂ)) (hf : ∀ x : Space, f (proj x) = (g (xyz (fold H (embed ((2*H) • x)))) : ℂ))
    (k : Mode) : mFourierCoeff f k = coeff (2*H) g k := by
  let L := 2*H
  have hL : 0 < L := by unfold L; positivity
  let u : Space → ℂ := fun x => (g x : ℂ) * phase L (-k) x
  let S : Set Space := {x | ∀ i, x i ∈ Set.Ioc (-(1:ℝ)/2) (-1/2 + 1)}
  have hS : MeasurableSet S := by
    simp only [S, Set.ofPred_forall]
    exact MeasurableSet.iInter (fun i => (measurable_pi_apply i) measurableSet_Ioc)
  have hb (x : Space) (hx : u x ≠ 0) (i : Fin 3) : |x i| < H := by
    by_contra! h
    have hr : R < rad (embed x) := hR.trans_le (h.trans (by
      fin_cases i
      · exact PulseCollar.rad_coord (embed x) 1 (by decide)
      · exact PulseCollar.rad_coord (embed x) 2 (by decide)
      · exact PulseCollar.rad_coord (embed x) 3 (by decide)))
    have hz : g x = 0 := by simpa [embed_xyz] using hg _ hr
    exact hx (by simp [u, hz])
  rw [mFourierCoeff_eq_integral f k (fun _ => -1/2)]
  calc
    _ = ∫ x in S, u (L • x) := by
      apply setIntegral_congr_fun hS
      intro x hx
      have hp : PulseCollar.cube H (embed (L • x)) := by
        apply cube_embed
        intro i
        change |2*H*x i| ≤ H
        exact abs_le.mpr ⟨by nlinarith [(hx i).1], by nlinarith [(hx i).2]⟩
      have he : g (xyz (fold H (embed (L • x)))) = g (L • x) := by
        simpa only [Function.comp_apply, embed_xyz] using (central hH hR hg _ hp).eq_of_nhds
      change mFourier (-k) (proj x) * f (proj x) = (g (L • x) : ℂ) * phase L (-k) (L • x)
      rw [hf, phase_proj hL, mul_comm]
      exact congrArg (fun a : ℝ => (a:ℂ) * mFourier (-k) (proj x)) he
    _ = ∫ x, u (L • x) := by
      apply setIntegral_eq_integral_of_forall_compl_eq_zero
      intro x hx
      by_contra hn
      apply hx
      intro i
      have h : |2*H*x i| < H := hb (L • x) hn i
      obtain ⟨h₁,h₂⟩ := abs_lt.mp h
      exact ⟨by nlinarith, by nlinarith⟩
    _ = (L ^ 3)⁻¹ • ∫ x, u x := by
      simpa only [Space, Module.finrank_pi, Fintype.card_fin] using
        volume.integral_comp_smul_of_nonneg u L (hR := hL.le)
    _ = coeff (2*H) g k := by
      have he : (∫ x in Set.Icc (fun _ => -L/2) (fun _ => L/2), u x) = ∫ x, u x := by
        apply setIntegral_eq_integral_of_forall_compl_eq_zero
        intro x hx
        by_contra hn
        apply hx
        exact ⟨fun i => by change -L/2 ≤ x i; unfold L; linarith [(abs_lt.mp (hb x hn i)).1],
          fun i => by change x i ≤ L/2; unfold L; linarith [(abs_lt.mp (hb x hn i)).2]⟩
      rw [← he]
      simp only [coeff, u, phase_neg, Complex.real_smul, Complex.ofReal_inv, L]

theorem invert {R H : ℝ} (hH : 0 < H) (hR : R < H) {g : Space → ℝ}
    (hg : ∀ p : Point, R < rad p → (g ∘ xyz) p = 0)
    (hc : Continuous ((g ∘ xyz) ∘ fold H)) (ha : Summable (fun k => ‖coeff (2*H) g k‖))
    (p : Point) : HasSum (fun k => coeff (2*H) g k * phase (2*H) k (xyz p))
      (g (xyz (fold H p)) : ℂ) := by
  obtain ⟨f, hf⟩ := descend hH hc
  have he := match_coeff hH hR hg f hf
  let x := (2*H)⁻¹ • xyz p
  have hx : (2*H) • x = xyz p := smul_inv_smul₀ (by positivity) _
  have hp : xyz (fold H (embed (xyz p))) = xyz (fold H p) := by
    funext i
    fin_cases i <;> rfl
  have h := basis_sum f (by simpa only [he] using ha) (proj x)
  simp only [hf, he, ← phase_proj (show 0 < 2*H by positivity), hx, hp] at h
  exact h


abbrev times := Set.Ioo (-123:ℝ) 123
private theorem ld_local {p : Point} {z w : Scalar} (h : z =ᶠ[𝓝 p] w) (i : Ix) :
    coordD i z p = coordD i w p := by
  let l := fun r : ℝ => p + r • Pi.single i (1 : ℝ)
  have hc : Continuous l := by unfold l; fun_prop
  have ht : Tendsto l (𝓝 0) (𝓝 p) := by simpa [l] using (hc.tendsto 0)
  exact (h.comp_tendsto ht).deriv_eq

def Rapid (F : Mode → ℂ) := ∀ j : ℕ, Summable (fun k => (1+‖k‖)^j * ‖F k‖)

def D (L : ℝ) (i : Fin 3) (U : Arr) : Arr := fun t k => freq L k i * U t k

def conv (F : Mode → ℂ) (U : Arr) : Arr := fun t k => ∑' l, F (k-l) * U t l

def scale (c : ℝ → ℂ) (U : Arr) : Arr := fun t k => c t * U t k

def Dt (U V : Arr) := ∀ t ∈ times, ∀ k, HasDerivAt (fun s => U s k) (V t k) t

def Jet : ℕ → Arr → Prop
  | 0, U => Good U ∧ ∀ k, ContinuousOn (fun t => U t k) times
  | n+1, U => Jet n U ∧ ∃ V, Jet n V ∧ Dt U V

variable {U V : Arr} {F : Mode → ℂ} {n : ℕ}

lemma Jet.good (h : Jet n U) : Good U := by
  induction n with
  | zero => exact h.1
  | succ n ih => exact ih h.1

lemma Good.env (h : Good U) : ∃ B : Mode → ℝ, Summable B ∧ ∀ t ∈ times, ∀ k, ‖U t k‖ ≤ B k := by
  simpa using h 0

lemma Good.absSum (h : Good U) {t : ℝ} (ht : t ∈ times) : Summable (fun k => ‖U t k‖) := by
  obtain ⟨B,hB,hb⟩ := h.env
  exact hB.of_nonneg_of_le (fun _ => by positivity) (hb _ ht)

lemma Rapid.absSum (h : Rapid F) : Summable (fun k => ‖F k‖) := by simpa using h 0

lemma Jet.add (h : Jet n U) (g : Jet n V) : Jet n (U + V) := by
  induction n generalizing U V with
  | zero =>
    refine ⟨fun j => ?_, fun k => (h.2 k).add (g.2 k)⟩
    obtain ⟨B,hB,hb⟩ := h.1 j
    obtain ⟨C,hC,hc⟩ := g.1 j
    refine ⟨_, hB.add hC, fun t ht k => ?_⟩
    exact (mul_le_mul_of_nonneg_left (norm_add_le _ _) (by positivity : 0 ≤ (1+‖k‖)^j)).trans
      (by rw [mul_add]; exact add_le_add (hb t ht k) (hc t ht k))
  | succ n ih =>
    obtain ⟨U',hU',dU⟩ := h.2
    obtain ⟨V',hV',dV⟩ := g.2
    exact ⟨ih h.1 g.1, U'+V', ih hU' hV', fun t ht k => (dU t ht k).add (dV t ht k)⟩

lemma Jet.scaleBy (h : Jet n U) {c : ℝ → ℂ} (hc : ContDiff ℝ ∞ c) : Jet n (scale c U) := by
  induction n generalizing U c with
  | zero =>
    refine ⟨fun j => ?_, fun k => hc.continuous.continuousOn.mul (h.2 k)⟩
    obtain ⟨B,hB,hb⟩ := h.1 j
    obtain ⟨A,hA⟩ := (isCompact_Icc (a := (-123:ℝ)) (b := 123)).exists_bound_of_continuousOn hc.continuous.continuousOn
    refine ⟨_, hB.mul_left |A|, fun t ht k => ?_⟩
    simp only [scale, norm_mul, mul_left_comm ((1+‖k‖)^j) ‖c t‖]
    exact mul_le_mul ((hA t (Set.Ioo_subset_Icc_self ht)).trans (le_abs_self _)) (hb _ ht k)
      (by positivity) (abs_nonneg _)
  | succ n ih =>
    obtain ⟨U',hU',dU⟩ := h.2
    obtain ⟨dc, hc'⟩ := contDiff_infty_iff_deriv.mp hc
    exact ⟨ih h.1 hc, _, (ih h.1 hc').add (ih hU' hc),
      fun t ht k => (dc t).hasDerivAt.mul (dU t ht k)⟩

lemma Jet.spatial (h : Jet n U) (L : ℝ) (i : Fin 3) : Jet n (D L i U) := by
  induction n generalizing U with
  | zero =>
    refine ⟨fun j => ?_, fun k => continuousOn_const.mul (h.2 k)⟩
    obtain ⟨B,hB,hb⟩ := h.1 (j+1)
    refine ⟨_, hB.mul_left ‖2*Real.pi/L‖, fun t ht k => ?_⟩
    have hf : ‖freq L k i‖ ≤ ‖2*Real.pi/L‖ * (1 + ‖k‖) := by
      rw [freq, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, norm_mul, Int.norm_cast_real]
      exact mul_le_mul_of_nonneg_left ((norm_le_pi_norm k i).trans (by linarith)) (norm_nonneg _)
    rw [D, norm_mul]
    calc
      _ ≤ (1+‖k‖)^j * (‖2*Real.pi/L‖*(1+‖k‖) * ‖U t k‖) := by gcongr
      _ = ‖2*Real.pi/L‖ * ((1+‖k‖)^(j+1) * ‖U t k‖) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (hb t ht k) (norm_nonneg _)
  | succ n ih =>
    obtain ⟨U',hU',dU⟩ := h.2
    exact ⟨ih h.1, _, ih hU', fun t ht k => (dU t ht k).const_mul _⟩

private def shear : (Mode × Mode) ≃ (Mode × Mode) where
  toFun x := (x.1 - x.2, x.2)
  invFun x := (x.1 + x.2, x.2)
  left_inv x := by simp
  right_inv x := by simp

private lemma major (h : Rapid F) (g : Good U) (j : ℕ) :
    ∃ B : Mode × Mode → ℝ, Summable B ∧ ∀ t ∈ times, ∀ k l,
      (1+‖k‖)^j * ‖F (k-l) * U t l‖ ≤ B (k,l) := by
  obtain ⟨C,hC,hc⟩ := g j
  have hp : 0 ≤ C := fun k => le_trans (by positivity) (hc 0 (by norm_num [times]) k)
  have hs := (h j).mul_of_nonneg hC (fun k => by change 0 ≤ _; positivity) hp
  refine ⟨_, hs.comp_injective shear.injective, fun t ht k l => ?_⟩
  have hkl : 1+‖k‖ ≤ (1+‖k-l‖)*(1+‖l‖) := by
    have h₀ := norm_add_le (k-l) l
    rw [sub_add_cancel] at h₀
    nlinarith [mul_nonneg (norm_nonneg (k-l)) (norm_nonneg l)]
  rw [norm_mul]
  calc
    _ ≤ ((1+‖k-l‖)*(1+‖l‖))^j * (‖F (k-l)‖ * ‖U t l‖) := by gcongr
    _ = ((1+‖k-l‖)^j * ‖F (k-l)‖) * ((1+‖l‖)^j * ‖U t l‖) := by rw [mul_pow]; ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (hc _ ht _) (by positivity)

lemma Good.convEnv (g : Good U) (h : Rapid F) (k : Mode) :
    ∃ B : Mode → ℝ, Summable B ∧ ∀ l t, t ∈ times → ‖F (k-l) * U t l‖ ≤ B l := by
  obtain ⟨B,hB,hb⟩ := major h g 0
  exact ⟨_, hB.prod_factor k, fun l t ht => by simpa using hb t ht k l⟩

lemma Good.convSum (g : Good U) (h : Rapid F) (k : Mode) {t : ℝ} (ht : t ∈ times) :
    Summable (fun l => ‖F (k-l) * U t l‖) := by
  obtain ⟨B,hB,hb⟩ := g.convEnv h k
  exact hB.of_nonneg_of_le (fun _ => norm_nonneg _) (fun l => hb l t ht)

lemma Jet.convolution (g : Jet n U) (h : Rapid F) : Jet n (conv F U) := by
  induction n generalizing U with
  | zero =>
    constructor
    · intro j
      obtain ⟨B,hB,hb⟩ := major h g.1 j
      refine ⟨_, hB.prod, fun t ht k => ?_⟩
      have hs := g.1.convSum h k ht
      unfold conv
      refine (mul_le_mul_of_nonneg_left (norm_tsum_le_tsum_norm hs) (by positivity)).trans ?_
      rw [← tsum_mul_left]
      exact (hs.mul_left _).tsum_le_tsum (hb t ht k) (hB.prod_factor k)
    · intro k
      obtain ⟨B,hB,hb⟩ := g.1.convEnv h k
      exact continuousOn_tsum (f := fun l t => F (k-l) * U t l)
        (fun l => continuousOn_const.mul (g.2 l)) hB hb
  | succ n ih =>
    obtain ⟨V,hV,dV⟩ := g.2
    refine ⟨ih g.1, _, ih hV, fun t ht k => ?_⟩
    obtain ⟨B,hB,hb⟩ := hV.good.convEnv h k
    exact hasDerivAt_tsum_of_isPreconnected (g := fun l s => F (k-l) * U s l)
      (g' := fun l s => F (k-l) * V s l) hB isOpen_Ioo (convex_Ioo _ _).isPreconnected
      (fun l s hs => (dV s hs l).const_mul _) hb ht (g.good.convSum h k ht).of_norm ht


/-- Open symmetric cylinder. -/
def cyl := {p : Point | p 0 ∈ times}

def col (i : Ix) : Point →L[ℝ] ℂ := Complex.ofRealCLM.comp (ContinuousLinearMap.proj i)

def diffRow (a b c d : ℂ) : Point →L[ℝ] ℂ :=
  a • col 0 + b • col 1 + c • col 2 + d • col 3

def term (L : ℝ) (U : Arr) (k : Mode) (p : Point) := U (p 0) k * phase L k (xyz p)

def syn (L : ℝ) (U : Arr) (p : Point) := ∑' k, term L U k p

lemma phase_norm (L : ℝ) (k : Mode) (x : Space) : ‖phase L k x‖ = 1 := by
  simp [phase, Complex.norm_exp, Fin.sum_univ_three, freq]

lemma term_norm (L : ℝ) (U : Arr) (k : Mode) (p : Point) : ‖term L U k p‖ = ‖U (p 0) k‖ := by
  rw [term, norm_mul, phase_norm, mul_one]

lemma Good.series (h : Good U) (L : ℝ) {p : Point} (hp : p ∈ cyl) :
    HasSum (fun k => term L U k p) (syn L U p) := by
  apply Summable.hasSum
  apply Summable.of_norm
  simpa only [term_norm] using h.absSum (t := p 0) hp

private def rowTerm (L : ℝ) (U V : Arr) (k : Mode) (p : Point) :=
  diffRow (term L V k p) (term L (D L 0 U) k p) (term L (D L 1 U) k p) (term L (D L 2 U) k p)

lemma Dt.termDeriv (hd : Dt U V) (L : ℝ) (k : Mode) (p : Point) (hp : p ∈ cyl) :
    HasFDerivAt (term L U k) (rowTerm L U V k p) p := by
  let A : Point →L[ℝ] ℂ := diffRow 0 (freq L k 0) (freq L k 1) (freq L k 2)
  have e (q : Point) : phase L k (xyz q) = Complex.exp (A q) := by
    simp [phase, A, diffRow, col, xyz, Fin.sum_univ_three]
  have ht := (hd _ hp k).hasFDerivAt.comp p
    ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Ix => ℝ) 0).hasFDerivAt)
  have hh := ht.fun_mul (A.hasFDerivAt.cexp)
  unfold term
  simp_rw [e]
  convert hh using 1
  · rfl
  apply ContinuousLinearMap.ext
  intro q
  simp [rowTerm, diffRow, col, term, e, A, D, Complex.real_smul]
  ring

private lemma envelope (L : ℝ) (h : Good U) (i : Ix) :
    ∃ B : Mode → ℝ, Summable B ∧ ∀ k p, p ∈ cyl → ‖term L U k p • col i‖ ≤ B k := by
  obtain ⟨B,hB,hb⟩ := h.env
  refine ⟨_, hB.mul_right ‖col i‖, fun k p hp => ?_⟩
  rw [norm_smul, term_norm]
  exact mul_le_mul_of_nonneg_right (hb _ hp k) (norm_nonneg _)

lemma cyl_open : IsOpen cyl := isOpen_Ioo.preimage (continuous_apply 0)
lemma cyl_conn : IsPreconnected cyl :=
  ((convex_Ioo (-123:ℝ) 123).linear_preimage (ContinuousLinearMap.proj (R := ℝ)
    (φ := fun _ : Ix => ℝ) 0).toLinearMap).isPreconnected

lemma syn_deriv (L : ℝ) (h : Jet n U) (g : Jet n V) (hd : Dt U V) (p : Point) (hp : p ∈ cyl) :
    HasFDerivAt (syn L U) (diffRow (syn L V p) (syn L (D L 0 U) p)
      (syn L (D L 1 U) p) (syn L (D L 2 U) p)) p := by
  obtain ⟨A,ha,a⟩ := envelope L g.good 0
  obtain ⟨B,hb,b⟩ := envelope L (h.spatial L 0).good 1
  obtain ⟨C,hc,c⟩ := envelope L (h.spatial L 1).good 2
  obtain ⟨E,he,d⟩ := envelope L (h.spatial L 2).good 3
  have bd (k : Mode) (q : Point) (hq : q ∈ cyl) : ‖rowTerm L U V k q‖ ≤ A k + B k + C k + E k := by
    unfold rowTerm diffRow
    exact (norm_add_le _ _).trans (add_le_add ((norm_add_le _ _).trans (add_le_add
      ((norm_add_le _ _).trans (add_le_add (a k q hq) (b k q hq))) (c k q hq))) (d k q hq))
  have hder := hasFDerivAt_tsum_of_isPreconnected (((ha.add hb).add hc).add he)
    cyl_open cyl_conn (hd.termDeriv L) bd hp (h.good.series L hp).summable hp
  have hs := ((((g.good.series L hp).smul_const (col 0)).add
    (((h.spatial L 0).good.series L hp).smul_const (col 1))).add
    (((h.spatial L 1).good.series L hp).smul_const (col 2))).add
    (((h.spatial L 2).good.series L hp).smul_const (col 3))
  convert hder using 1
  · rfl
  exact hs.tsum_eq.symm

lemma Jet.smooth (h : Jet n U) (L : ℝ) : ContDiffOn ℝ n (syn L U) cyl := by
  induction n generalizing U with
  | zero =>
    rw [Nat.cast_zero, contDiffOn_zero]
    obtain ⟨B,hB,hb⟩ := h.good.env
    refine continuousOn_tsum (f := term L U) (fun k => ?_) hB (fun k p hp => ?_)
    · have hc : Continuous (fun p : Point => phase L k (xyz p)) := by
        simp [phase, xyz, Fin.sum_univ_three]; fun_prop
      have ht : ContinuousOn (fun p : Point => U (p 0) k) cyl :=
        (h.2 k).comp (f := fun p : Point => p 0) (continuous_apply 0).continuousOn (fun _ hp => hp)
      exact ht.mul hc.continuousOn
    · rw [term_norm]; exact hb _ hp k
  | succ n ih =>
    obtain ⟨V,hV,hd⟩ := h.2
    have hder := syn_deriv L h.1 hV hd
    rw [Nat.cast_succ, contDiffOn_succ_iff_fderiv_of_isOpen cyl_open]
    refine ⟨fun p hp => (hder p hp).differentiableAt.differentiableWithinAt, by simp, ?_⟩
    have hr : ContDiffOn ℝ n (fun p => diffRow (syn L V p) (syn L (D L 0 U) p)
        (syn L (D L 1 U) p) (syn L (D L 2 U) p)) cyl :=
      ((((ih hV).smul contDiffOn_const).add ((ih (h.1.spatial L 0)).smul contDiffOn_const)).add
        ((ih (h.1.spatial L 1)).smul contDiffOn_const)).add ((ih (h.1.spatial L 2)).smul contDiffOn_const)
    exact hr.congr (fun p hp => (hder p hp).fderiv)


lemma syn_add {p : Point} (hp : p ∈ cyl) (L : ℝ) (h : Good U) (g : Good V) :
    syn L (U+V) p = syn L U p + syn L V p := by
  exact (((h.series L hp).add (g.series L hp)).congr_fun (f := fun k => term L U k p + term L V k p)
      (g := fun k => term L (U+V) k p) (fun k => by simp [term, add_mul])).tsum_eq

lemma syn_scale (p : Point) (L : ℝ) (c : ℝ → ℂ) :
    syn L (scale c U) p = c (p 0) * syn L U p := by
  simp only [syn, term, scale, mul_assoc, tsum_mul_left]

lemma phase_split (L : ℝ) (k l : Mode) (x : Space) :
    phase L (k-l) x * phase L l x = phase L k x := by
  unfold phase
  rw [← Complex.exp_add, ← Finset.sum_add_distrib]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  simp [freq]
  ring

lemma syn_conv {p : Point} (hp : p ∈ cyl) (L : ℝ) (h : Rapid F) (g : Good U) :
    syn L (conv F U) p = (∑' k, F k * phase L k (xyz p)) * syn L U p := by
  let a := fun k => F k * phase L k (xyz p)
  let b := fun k => term L U k p
  have ha : Summable (fun k => ‖a k‖) := by simpa only [a, norm_mul, phase_norm, mul_one] using h.absSum
  have hb : Summable (fun k => ‖b k‖) := by simpa only [b, term_norm] using g.absSum (t := p 0) hp
  let X := fun x : Mode × Mode => a x.1 * b x.2
  have hx : Summable (fun c => X (shear c)) := (summable_mul_of_summable_norm ha hb).comp_injective shear.injective
  change _ = (∑' k, a k) * (∑' k, b k)
  rw [tsum_mul_tsum_of_summable_norm ha hb, ← shear.tsum_eq X, hx.tsum_prod]
  apply tsum_congr
  intro k
  rw [term, conv, ← tsum_mul_right]
  apply tsum_congr
  intro l
  change _ = (F (k-l) * phase L (k-l) (xyz p)) * (U (p 0) l * phase L l (xyz p))
  rw [← phase_split L k l]
  ring

def sourceW (L : ℝ) (F : Mode → ℂ) (c : ℝ → ℂ) (W V : Arr) := V + scale c (conv F (D L 0 W))

def flux1 (L : ℝ) (F : Mode → ℂ) (c : ℝ → ℂ) (W V : Arr) := D L 0 W + scale c (conv F V)

def sourceV (L : ℝ) (F : Mode → ℂ) (c : ℝ → ℂ) (W V : Arr) :=
  D L 0 (flux1 L F c W V) + D L 1 (D L 1 W) + D L 2 (D L 2 W)

def speed (I : ℝ → ℝ) (m t : ℝ) : ℂ := -((m * deriv I t : ℝ) : ℂ)

lemma regular {W V : Arr} {L : ℝ} {c : ℝ → ℂ} (hc : ContDiff ℝ ∞ c) (hF : Rapid F)
    (hw : Good W) (hv : Good V) (dw : Dt W (sourceW L F c W V)) (dv : Dt V (sourceV L F c W V)) :
    ∀ n, Jet n W ∧ Jet n V := by
  intro n
  induction n with
  | zero =>
    exact ⟨⟨hw, fun k t ht => (dw t ht k).continuousAt.continuousWithinAt⟩,
      ⟨hv, fun k t ht => (dv t ht k).continuousAt.continuousWithinAt⟩⟩
  | succ n ih =>
    have hw' := ih.2.add (((ih.1.spatial L 0).convolution hF).scaleBy hc)
    have hx := (ih.1.spatial L 0).add ((ih.2.convolution hF).scaleBy hc)
    have hv' := ((hx.spatial L 0).add ((ih.1.spatial L 1).spatial L 1)).add ((ih.1.spatial L 2).spatial L 2)
    exact ⟨⟨ih.1, _, hw', dw⟩, ⟨ih.2, _, hv', dv⟩⟩

lemma exact_modal {I : ℝ → ℝ} {m L : ℝ} {F G : Mode → ℂ} (hs : Sol I m L F G) :
    ∃ W V : Arr, Good W ∧ Good V ∧ (∀ k, W 0 k = 0 ∧ V 0 k = G k) ∧
    Dt W (sourceW L F (speed I m) W V) ∧ Dt V (sourceV L F (speed I m) W V) := by
  obtain ⟨W,V,hW,hV,hi,he⟩ := hs
  refine ⟨W,V,hW,hV,hi,fun t ht k => ?_, fun t ht k => ?_⟩
  · convert (he t ht k).1 using 1
    simp [sourceW, scale, conv, speed, D, sub_eq_add_neg]
  · convert (he t ht k).2 using 1
    simp only [sourceV, flux1, Pi.add_apply, scale, conv, D, speed, Fin.sum_univ_three]
    ring


def field (L : ℝ) (U : Arr) : Scalar := fun p => (syn L U p).re

lemma coord_sum (L : ℝ) (h : Jet n U) (g : Jet n V) (hd : Dt U V) (i : Ix) {p : Point} (hp : p ∈ cyl) :
    coordD i (field L U) p = (diffRow (syn L V p) (syn L (D L 0 U) p) (syn L (D L 1 U) p)
      (syn L (D L 2 U) p) (Pi.single i 1)).re := by
  let e : Point := Pi.single i (1:ℝ)
  have he : HasDerivAt (fun r : ℝ => p + r • e) e 0 := by
    simpa using (((hasDerivAt_id (0:ℝ)).smul_const e).const_add p)
  have hq' := (Complex.reCLM.hasFDerivAt.comp (p + (0:ℝ) • e)
    (syn_deriv L h g hd _ (show p + (0:ℝ) • e ∈ cyl by simpa using hp))).comp_hasDerivAt 0 he
  simpa [coordD, field, Function.comp_def, e] using hq'.deriv

lemma coord_time (L : ℝ) (h : Jet n U) (g : Jet n V) (hd : Dt U V) {p : Point} (hp : p ∈ cyl) :
    coordD 0 (field L U) p = field L V p := by
  rw [coord_sum L h g hd _ hp]
  simp [diffRow, col, field]

lemma coord_space (L : ℝ) (h : Jet 1 U) (i : Fin 3) {p : Point} (hp : p ∈ cyl) :
    coordD i.succ (field L U) p = field L (D L i U) p := by
  obtain ⟨V,hV,hd⟩ := h.2
  rw [coord_sum L h.1 hV hd _ hp]
  fin_cases i <;> simp [diffRow, col, field]

lemma field_shift {I f : ℝ → ℝ} {m L H₀ : ℝ} (hF : Rapid F)
    (hφ : ∀ p : Point, HasSum (fun k => F k * phase L k (xyz p))
      (profile f (xyz (fold H₀ p)) : ℂ))
    (hc : ContDiff ℝ ∞ (speed I m)) (hu : Jet 0 U) (hv : Jet 0 V) {p : Point} (hp : p ∈ cyl) :
    field L (U + scale (speed I m) (conv F V)) p = field L U p - beta I f m (fold H₀ p) * field L V p := by
  have ht : fold H₀ p 0 = p 0 := by simp [fold, lattice]
  have he : profile f (xyz (fold H₀ p)) = f (rad (fold H₀ p)) := rfl
  unfold field
  rw [syn_add hp L hu.good ((hv.convolution hF).scaleBy hc).good,
    syn_scale, syn_conv hp L hF hv.good, (hφ p).tsum_eq, he]
  simp [Complex.mul_re, speed, beta, ht]
  ring


private lemma flux_rows {I f : ℝ → ℝ} {m H₀ : ℝ} {w v a b c : Scalar} {p : Point}
    (hN : coordD 0 w p = v p - beta I f m (fold H₀ p) * coordD 1 w p)
    (hA : a p = coordD 1 w p - beta I f m (fold H₀ p) * v p)
    (hB : b p = coordD 2 w p) (hC : c p = coordD 3 w p) (i : Ix) :
    (∑ j : Ix, jInv I f m (fold H₀ p) i j * coordD j w p) = ![-v p, a p, b p, c p] i := by
  fin_cases i <;> simp [jInv, Fin.sum_univ_four, hN, hA, hB, hC] <;> ring

private lemma conservative {I f : ℝ → ℝ} {m H₀ : ℝ} {w v a b c : Scalar} {p : Point} (hp : p ∈ cyl)
    (hr : ∀ q ∈ cyl, ∀ i : Ix, (∑ j : Ix, jInv I f m (fold H₀ q) i j * coordD j w q) =
      ![-v q, a q, b q, c q] i)
    (hv : coordD 0 v p = coordD 1 a p + coordD 2 b p + coordD 3 c p) :
    divWave (jInv I f m ∘ fold H₀) w p = 0 := by
  have h (i : Ix) : coordD i (fun q => ∑ j : Ix, (jInv I f m ∘ fold H₀) q i j * coordD j w q) p =
      coordD i (fun q => ![-v q, a q, b q, c q] i) p := by
    apply ld_local
    filter_upwards [cyl_open.mem_nhds hp] with q hq using hr _ hq i
  have hn : coordD 0 (fun q => -v q) p = -(coordD 0 v p) := by simp [coordD]
  unfold divWave
  rw [Fin.sum_univ_four, h, h, h, h]
  change coordD 0 (fun q => -v q) p + coordD 1 a p + coordD 2 b p + coordD 3 c p = 0
  rw [hn,hv]
  ring

lemma derive {I f : ℝ → ℝ} {m L H₀ : ℝ} {G : Mode → ℂ} {g : Space → ℝ}
    (P : Pulse I f) (hF : Rapid F)
    (hφ : ∀ p : Point, HasSum (fun k => F k * phase L k (xyz p)) (profile f (xyz (fold H₀ p)) : ℂ))
    (hG : ∀ p : Point, HasSum (fun k => G k * phase L k (xyz p)) (g (xyz (fold H₀ p)) : ℂ))
    (hs : Sol I m L F G) : StripSolution I f m H₀ g := by
  obtain ⟨W,V,hW,hV,hi,dw,dv⟩ := exact_modal hs
  have hI := (contDiff_infty_iff_deriv.mp P.smooth).2
  have hc : ContDiff ℝ ∞ (speed I m) := (Complex.ofRealCLM.contDiff.comp (contDiff_const.mul hI)).neg
  have hj := regular hc hF hW hV dw dv
  have hw := (hj 0).1
  have hv := (hj 0).2
  have hw' : Jet 0 (sourceW L F (speed I m) W V) := hv.add (((hw.spatial L 0).convolution hF).scaleBy hc)
  let X := flux1 L F (speed I m) W V
  let Y := D L 1 W
  let Z := D L 2 W
  have hx (n : ℕ) : Jet n X := ((hj n).1.spatial L 0).add (((hj n).2.convolution hF).scaleBy hc)
  have hy (n : ℕ) : Jet n Y := (hj n).1.spatial L 1
  have hz (n : ℕ) : Jet n Z := (hj n).1.spatial L 2
  have hv' : Jet 0 (sourceV L F (speed I m) W V) :=
    (((hx 0).spatial L 0).add ((hy 0).spatial L 1)).add ((hz 0).spatial L 2)
  have hsub : {p | PulseCollar.strip p} ⊆ cyl := fun p hp => ⟨by linarith [hp.1], hp.2⟩
  refine ⟨field L W, ?_, ?_, ?_⟩
  · have hsm : ContDiffOn ℝ ∞ (syn L W) cyl := contDiffOn_infty.mpr fun n => (hj n).1.smooth L
    exact (Complex.reCLM.contDiff.comp_contDiffOn hsm).mono hsub
  · intro p hp
    have hp' : p ∈ cyl := by change p 0 ∈ times; norm_num [hp,times]
    constructor
    · simp [field, syn, term, hp, fun k => (hi k).1]
    · rw [coord_time L hw hw' dw hp']
      have hz0 (k : Mode) : sourceW L F (speed I m) W V 0 k = G k := by
        simp [sourceW, scale, conv, D, fun l => (hi l).1, (hi k).2]
      simp only [field, syn, term, hp, hz0, (hG p).tsum_eq, Complex.ofReal_re, Function.comp_apply]
  · intro p hp
    have hq := hsub hp
    refine conservative (v := field L V) (a := field L X) (b := field L Y) (c := field L Z) hq ?_ ?_
    · intro q hqq i
      apply flux_rows _ _ _ _ i
      · erw [coord_time L hw hw' dw hqq, coord_space L (hj 1).1 0 hqq]
        exact field_shift hF hφ hc hv (hw.spatial L 0) hqq
      · erw [coord_space L (hj 1).1 0 hqq]
        exact field_shift hF hφ hc (hw.spatial L 0) hv hqq
      · exact (coord_space L (hj 1).1 1 hqq).symm
      · exact (coord_space L (hj 1).1 2 hqq).symm
    · erw [coord_time L hv hv' dv hq, coord_space L (hx 1) 0 hq, coord_space L (hy 1) 1 hq,
        coord_space L (hz 1) 2 hq]
      change field L (D L 0 X + D L 1 Y + D L 2 Z) p = _
      unfold field
      rw [syn_add hq L (((hx 0).spatial L 0).add ((hy 0).spatial L 1)).good ((hz 0).spatial L 2).good,
        syn_add hq L ((hx 0).spatial L 0).good ((hy 0).spatial L 1).good, Complex.add_re, Complex.add_re]



end Reconstruct

open Reconstruct

theorem reconstruct {I f : ℝ → ℝ} (pulse : Pulse I f) (m : ℝ) {g : Space → ℝ}
    (smooth : ContDiff ℝ ∞ g) : OnPrepared I f m g (fun H₀ L F G =>
      Sequence I m L F G → StripSolution I f m H₀ g) := by
  intro R hR hg hp
  dsimp only
  intro seq
  have hH : 18 < R+124 := by linarith
  have h0 : 0 < R+124 := by linarith
  have hL : 0 < 2*(R+124) := by linarith
  have hF : Rapid (coeff (2*(R+124)) (profile f)) := profile_rapid pulse hH
  have hG : Rapid (coeff (2*(R+124)) g) := xyz_rapid hR smooth hg
  have hf : ∀ p : Point, 18 < rad p → (profile f ∘ PulseCollar.xyz) p = 0 :=
    fun p h => pulse.exterior _ h.le
  have hx : ContDiff ℝ ∞ PulseCollar.xyz := by
    rw [contDiff_pi]
    intro i
    fin_cases i <;> simp [PulseCollar.xyz] <;> fun_prop
  have hc := PulseCollar.periodize_smooth h0 hH ((profile_smooth_decay pulse).comp hx) hf
  exact derive pulse hF (invert h0 hH hf hc.continuous hF.absSum)
    (invert h0 (by linarith : R < R+124) hg hp.gSmooth.continuous hG.absSum)
    (sol_of_sequence pulse hL hF.absSum seq)

end Mission.PulseModes
end

open scoped ContDiff
namespace Mission
noncomputable section
open Filter Topology

namespace PulseRoot
open MeasureTheory Filter

theorem half_lower {r s : ℝ} (hr : 0 < r) (hs : s ∈ Set.Icc (0:ℝ) (r/2)) :
    Real.exp (-4/3) ≤ PulseFlat.packet r s := by
  have m : s^2 / r^2 ≤ 1/4 :=
    (div_le_iff₀ (by positivity : 0 < r^2)).mpr (by nlinarith [hs.1,hs.2])
  have z : 3/4 ≤ 1 - s^2/r^2 := by linarith
  rw [PulseFlat.packet,expNegInvGlue,ite_eq_right (by linarith),Real.exp_le_exp]
  have b := one_div_le_one_div_of_le (show (0:ℝ) < 3/4 by norm_num) z
  rw [one_div (1 - s^2 / r^2)] at b
  linarith

theorem signal {r t ε : ℝ} (hr : 0 < r) (hrt : r < 1) (ht : 119 ≤ t) (ht' : t ≤ 120)
    (he : 0 < ε) (σ : Bool)
    (hv : ContDiff ℝ ∞ (PulseFlat.packet r)) (hn : ∀ s, 0 ≤ PulseFlat.packet r s) :
    ε * Real.exp (-4/3) * r^2 / 1920 ≤ sgn σ * sample (PulseFlat.packet r) (sgn σ * ε) t t := by
  let C := Real.exp (-4/3)
  have ct : Continuous (fun s => s*PulseFlat.packet r s) := continuous_id.mul hv.continuous
  have h0 : 0 ≤ r/2 := by linarith
  have hm := intervalIntegral.integral_mono_on (μ := volume) h0
    ((show Continuous (fun s : ℝ => s*C) by fun_prop).intervalIntegrable _ _)
    (ct.intervalIntegrable _ _) (fun s hs => mul_le_mul_of_nonneg_left (half_lower hr hs) hs.1)
  rw [intervalIntegral.integral_mul_const,integral_id] at hm
  have h2 : r/2 ≤ t+t := by linarith
  have hi : 0 ≤ᵐ[volume.restrict (Set.Ioc 0 (t+t))] (fun s => s*PulseFlat.packet r s) := by
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with s hs using mul_nonneg hs.1.le (hn s)
  have h3 := hm.trans (intervalIntegral.integral_mono_interval le_rfl h0 h2 hi (ct.intervalIntegrable _ _))
  have hc : 0 < C := Real.exp_pos _
  have htp : 0 < t := by linarith
  unfold sample
  rw [sub_self,abs_zero]
  calc
    _ ≤ ε / (2*t) * ((r/2)^2 / 2 * C) := by
      change ε * C * r^2 / 1920 ≤ _
      field_simp
      nlinarith [mul_le_mul_of_nonneg_left ht' (sq_nonneg r)]
    _ ≤ ε / (2*t) * (∫ s in (0:ℝ)..t+t, s*PulseFlat.packet r s) :=
      mul_le_mul_of_nonneg_left (by simpa using h3) (by positivity)
    _ = _ := by cases σ <;> simp only [sgn, Bool.false_eq_true, ite_false, ite_true] <;> field_simp

theorem clock {I f v Ω : ℝ → ℝ} {a μ ρ : ℝ} {q U : Scalar} {u : Bool → Scalar}
    (L : Inputs I f v Ω a μ ρ q U u) :
    (∫ t in (120-μ)..120, Ω t) = μ * (1 - 120*a + a*μ/2) ∧
    0 < (∫ t in (120-μ)..120, Ω t) := by
  obtain ⟨hp,hu,_⟩ := L.size
  have z : ∀ t ∈ Set.uIcc (120-μ) 120, Ω t = 1-a*t := by
    rw [Set.uIcc_of_le (by linarith)]
    exact fun t ht => L.affine t ⟨by linarith [ht.1],by linarith [ht.2]⟩
  have eq : (∫ t in (120-μ)..120, Ω t) = μ * (1 - 120*a + a*μ/2) := by
    rw [intervalIntegral.integral_congr z, intervalIntegral.integral_sub intervalIntegrable_const
      ((show Continuous (fun t : ℝ => a*t) by fun_prop).intervalIntegrable _ _),
      intervalIntegral.integral_const,intervalIntegral.integral_const_mul,integral_id,smul_eq_mul]
    ring
  exact ⟨eq, eq.symm ▸ mul_pos hp (by nlinarith [L.scale.1,L.scale.2])⟩

open PulseSeed in
theorem selector_at (a : ℝ) (ha : 0 < a) (h : 123*a < 1/4) :
    coordD 0 (PulseSeed.q a) ![0,0,20,0] = -a := by
  let p : Point := ![0,0,20,0]
  obtain ⟨s,o,_,d,z,_⟩ := PulseSeed.seed 0 0 ha h
  have c : ∀ y, scale (omega a) y ≠ 0 := fun y => (o (y 0)).ne'
  have eq : (fun y => PulseSeed.q a y * scale (omega a) y) = av (K (vel a)) :=
    funext fun y => div_mul_cancel₀ _ (c y)
  have j := cmul d (sScale s) 0 p
  rw [eq,(angularInit (sVel a) p rfl).2,z p rfl] at j
  simp [p,vel,speed_active,omega,scale] at j
  norm_num [Real.smoothTransition.one_of_one_le (show (1:ℝ) ≤ 35700 by norm_num),Real.pi_ne_zero] at j
  rw [← j]
  field_simp

theorem wave :
    ∀ (I f : ℝ → ℝ) (m : ℝ) (g : (Fin 3 → ℝ) → ℝ),
      Pulse I f → ContDiff ℝ ∞ g → HasCompactSupport g →
      ∃ z : Scalar, ContDiff ℝ ∞ z ∧
        (∀ p : Point, p 0 = 0 → z p = 0 ∧ coordD 0 z p = g ![p 1,p 2,p 3]) ∧
        ∀ p : Point, slab p → divWave (jInv I f m) z p = 0 := by
  intro I f m g pulse smooth compact
  exact PulseModes.from_reconstruction pulse (Mission.one.1 I f 0 pulse le_rfl) m smooth compact
    (PulseModes.reconstruct pulse m smooth)

open PulseJoint in
theorem complete {m : ℝ} (hm : 0 < m) (hb : m ≤ PulseJoint.μ) :
    ∃ u : Bool → Scalar, Inputs I f (PulseFlat.packet (m/10000)) Ω a m (m/10000) q
      (PulseFlat.U (PulseFlat.packet (m/10000))) u ∧ u false = PulseFlat.U (PulseFlat.packet (m/10000)) := by
  let r := m/10000
  have hr : 0 < r := by unfold r; positivity
  have ha : 0 < a := by norm_num [a]
  have h : 123*a < 1/4 := by norm_num [a]
  obtain ⟨s,o,l,qs,qz,sd,ac,pl,fs⟩ := PulseSeed.seed I f ha h
  obtain ⟨vp,vn,vc,vs,_,us,ud,um,uk,uf⟩ := PulseFlat.flatInputs hr I f
  obtain ⟨sm,cp⟩ := PulseFlat.spacePacket hr 0
  obtain ⟨w,ws,wd,wf⟩ := wave I f m _ pulse sm cp
  let u : Bool → Scalar := fun b => if b then w else PulseFlat.U (PulseFlat.packet r)
  have sp : ∀ t, m * deriv I t < 1 := fun t =>
    lt_of_le_of_lt (mul_le_mul_of_nonneg_right hb pulse.mono.deriv_nonneg) (speed t)
  refine ⟨u, ⟨pulse,⟨ha,h⟩,s,o,l,⟨hm,hb.trans size.2.1,hr,by linarith⟩,sp,vp,vn,vc,vs,qs,?_,qz,sd,ac,?_,pl,fs,?_,us,ud,um,uk⟩,rfl⟩
  · rintro (_|_)
    · exact us
    · exact ws
  · rintro (_|_) p hp
    · exact ud p hp
    · exact wd p hp
  · rintro (_|_) p hp
    · exact uf p hp
    · exact wf p hp

end PulseRoot

open PulseJoint in
/-- Unconditional realization in the exact auxiliary #162 coordinate model. The first
conjunct is finite propagation. The next gives all real drift amplitudes for the
zero-displacement, compact smooth velocity problem on the open slab. The final
conjunct constructs ONE common set of unsigned fields, with u false exactly U.
For each pair of positive loading magnitudes the law is fixed before both Boolean
choices. Selector and probe time derivatives and the signed reading refer to the
scalar coordinates of this model. The clock interval integrates the explicitly
given affine-on-slab factor; it is not a dynamical observer or detector theorem.
No positivity of the material block, global physical development, stability,
comparison between different extensions, or uniformly resolvable signal is asserted.
The alternate extension of the fields has equal values on the slab and differs off
it; this is not a failure of uniqueness within the wave evolution interval. -/
theorem realized :
    (∀ (J g : ℝ → ℝ) (m : ℝ), Pulse J g → 0 ≤ m → Comparison J g m) ∧
    (∀ (I f : ℝ → ℝ) (m : ℝ) (g : (Fin 3 → ℝ) → ℝ),
      Pulse I f → ContDiff ℝ ∞ g → HasCompactSupport g →
      ∃ z : Scalar, ContDiff ℝ ∞ z ∧
        (∀ p : Point, p 0 = 0 → z p = 0 ∧ coordD 0 z p = g ![p 1,p 2,p 3]) ∧
        ∀ p : Point, slab p → divWave (jInv I f m) z p = 0) ∧
    ∃ (I f v Ω : ℝ → ℝ) (a μ ρ : ℝ) (q U : Scalar) (u : Bool → Scalar),
    I = (fun t => Real.smoothTransition (t - 100)) ∧
    f = (fun r => 1 - Real.smoothTransition (r - 17)) ∧
    a = 1/1000 ∧ μ = 1 / (1 + |sSup (deriv I '' Set.Icc (100:ℝ) 101)|) ∧ ρ = μ / 10000 ∧
    v = (fun r => expNegInvGlue (1 - r^2 / ρ^2)) ∧
    Ω = (fun t => 1 - a*t*Real.smoothTransition (124-t)) ∧
    Inputs I f v Ω a μ ρ q U u ∧ u false = U ∧
    coordD 0 q ![0,0,20,0] = -a ∧
    (∫ t in (120-μ)..120, Ω t) = μ * (1 - 120*a + a*μ/2) ∧
    0 < (∫ t in (120-μ)..120, Ω t) ∧
    ∀ h ε : ℝ, 0 < h → 0 < ε →
    (∀ s σ : Bool, coordD 0 (probe u ε s σ) (mark (-100) 0) = (sgn σ * ε) * Real.exp (-1)) ∧
    (∀ σ : Bool, ε * Real.exp (-4/3) * ρ^2 / 1920 ≤
      sgn σ * probe u ε true σ (mark 20 (120 - μ))) ∧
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
  obtain ⟨u,L,off⟩ := PulseRoot.complete size.1 le_rfl
  obtain ⟨time,pos⟩ := PulseRoot.clock L
  refine ⟨Mission.one.1,PulseRoot.wave,I,f,v,Ω,a,μ,ρ,q,U,u,rfl,rfl,rfl,rfl,rfl,rfl,rfl,L,off,
    PulseRoot.selector_at a L.scale.1 L.scale.2,time,pos,?_⟩
  intro h ε hh hε
  have res := Mission.one.2 I f v Ω a μ ρ h ε q U u L hh hε
  refine ⟨?_,?_,res⟩
  · intro s σ
    have j := (L.data s (mark (-100) 0) rfl).2
    have z : distA (mark (-100) 0) = 0 := by norm_num [distA,mark]
    unfold probe
    rw [ld_scale,j,z]
    simp [PulseFlat.packet,expNegInvGlue]
  · intro σ
    obtain ⟨_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,read,_⟩ := res
    obtain ⟨hp,hu,hr,hs⟩ := size
    rw [read true σ _ ⟨by linarith,by linarith⟩,pulse.late _ (by linarith)]
    simp only [drift,ite_true,mul_one]
    exact PulseRoot.signal hr (by linarith) (by linarith) (by linarith) hε σ L.packet L.nonneg

end
end Mission


open scoped ContDiff
namespace Mission
noncomputable section
open Filter Topology
namespace PulseBounds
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
private theorem rc_cone (c : ℝ) (p r : Point)
    (h : (p 1 - r 1)^2 + (p 2 - r 2)^2 + (p 3 - r 3)^2 ≤ (p 0 - r 0)^2) :
    ((c • p) 1 - (c • r) 1)^2 + ((c • p) 2 - (c • r) 2)^2 +
      ((c • p) 3 - (c • r) 3)^2 ≤ ((c • p) 0 - (c • r) 0)^2 := by
  simp only [Pi.smul_apply, smul_eq_mul, ← mul_sub, mul_pow]
  simpa only [mul_add] using mul_le_mul_of_nonneg_left h (sq_nonneg c)

private theorem ld_local {p : Point} {z w : Scalar} (h : z =ᶠ[𝓝 p] w) (i : Ix) :
    coordD i z p = coordD i w p := by
  let l := fun r : ℝ => p + r • Pi.single i (1 : ℝ)
  have hc : Continuous l := by unfold l; fun_prop
  have ht : Tendsto l (𝓝 0) (𝓝 p) := by simpa [l] using (hc.tendsto 0)
  exact (h.comp_tendsto ht).deriv_eq

private theorem ld_wave_local {p : Point} {A B : Tensor} {z w : Scalar}
    (hA : A =ᶠ[𝓝 p] B) (hz : z =ᶠ[𝓝 p] w) : divWave A z p = divWave B w p := by
  apply Finset.sum_congr rfl
  intro i _
  apply ld_local
  filter_upwards [hA, hz.eventuallyEq_nhds] with r hr he
  simp only [hr, ld_local he]

private def spatial (p : Point) : EuclideanSpace ℝ (Fin 3) :=
  WithLp.toLp 2 ![p 1, p 2, p 3]

private theorem radial (p q : Point) : |rad p - rad q| ≤ rad (p-q) := by
  simpa [spatial, EuclideanSpace.norm_eq, rad, Fin.sum_univ_three, Real.norm_eq_abs,
    sq_abs, add_assoc] using abs_norm_sub_norm_le (spatial p) (spatial q)

private theorem radiusContinuous : Continuous rad := by unfold rad; fun_prop

private theorem wave_zero (A : Tensor) (p : Point) : divWave A (fun _ => 0) p = 0 := by
  simp [divWave, coordD, deriv_const']

private theorem seed_deriv {G : Scalar} (hG : ContDiff ℝ ∞ G) (p : Point) (ht : p 0 = 0) :
    coordD 0 (fun q => q 0 * G q) p = G p := by
  let l := fun r : ℝ => p + r • Pi.single (0 : Ix) (1 : ℝ)
  have hd : DifferentiableAt ℝ (fun r => G (l r)) 0 :=
    (hG.differentiable (by simp) _).comp 0 (by unfold l; fun_prop)
  change deriv (fun r => l r 0 * G (l r)) 0 = _
  have hl (r : ℝ) : l r 0 = r := by simp [l, ht]
  simp_rw [hl]
  rw [deriv_fun_mul (c := fun x : ℝ => x) differentiableAt_id hd]
  simp [l]

private theorem vanish {I f : ℝ → ℝ} {z : Scalar} (cmp : Comparison I f 0)
    (hz : ContDiff ℝ ∞ z) (h0 : ∀ p : Point, p 0 = 0 → z p = 0)
    (hg : ∀ p : Point, p 0 = 0 → 190 < rad p → coordD 0 z p = 0)
    (hw : ∀ p, slab p → 190 < rad p → divWave (jInv I f 0) z p = 0)
    (p : Point) (ht : slab p) (hr : 400 < rad p) : z p = 0 := by
  by_cases hzero : p 0 = 0
  · exact h0 p hzero
  let reset (x : Point) : Point := ![0, x 1, x 2, x 3]
  let G (x : Point) := coordD 0 z (reset x)
  have hG : ContDiff ℝ ∞ G := by
    apply (PulseSeed.scd hz 0).comp (f := reset)
    apply contDiff_pi.mpr
    intro i; fin_cases i <;> simp [reset] <;> fun_prop
  have hi (x : Point) (hx : x 0 = 0) : z x = 0 ∧ coordD 0 z x = G x := by
    have he : reset x = x := by funext i; fin_cases i <;> simp [reset,hx]
    exact ⟨h0 x hx, by unfold G; rw [he]⟩
  let w : Scalar := fun y => y 0 * G y
  have hs : ContDiff ℝ ∞ w := (by fun_prop : ContDiff ℝ ∞ (fun y : Point => y 0)).mul hG
  have he (q : Point) (hq : 190 < rad q) : w =ᶠ[𝓝 q] fun _ => 0 := by
    filter_upwards [(radiusContinuous.tendsto q).eventually (lt_mem_nhds hq)] with y hy
    exact mul_eq_zero_of_right _ (hg (reset y) rfl hy)
  have hp : 190 < rad p := by linarith
  have hab : |p 0| < 123 := abs_lt.mpr ⟨by linarith [ht.1], by linarith [ht.2]⟩
  suffices z p = w p from this.trans (he _ hp).eq_of_nhds
  by_contra hne
  let c := p 0
  let x := c⁻¹ • p
  have hx : x 0 = 1 := inv_mul_cancel₀ hzero
  have hcx : c • x = p := smul_inv_smul₀ hzero p
  obtain ⟨r, hr0, hrt, hd, J, hj, hj', hcone⟩ := cmp (fun y => z (c • y)) (fun y => w (c • y))
    (hz.comp (contDiff_id.const_smul c)) (hs.comp (contDiff_id.const_smul c)) (by
      intro y hy
      have hy' : (c • y) 0 = 0 := by simp [hy]
      obtain ⟨hz0, hdz⟩ := hi _ hy'
      exact ⟨by simp [w, hz0, hy'], by rw [rc_coord, rc_coord, hdz, seed_deriv hG _ hy']⟩)
    x (by rw [hx]; norm_num) (by rwa [hcx])
  rw [hx] at hrt
  have hJ : J = 0 := le_antisymm (by simpa using hj') hj
  rw [hJ, sub_zero] at hcone
  have hscaled := rc_cone c x r hcone
  rw [hcx] at hscaled
  have htime : slab (c • r) := by
    change -1 < p 0 * r 0 ∧ p 0 * r 0 < 121
    constructor
    · linarith [mul_lt_mul_of_pos_right ht.1 hr0]
    · linarith [mul_lt_mul_of_pos_right ht.2 hr0]
  have hh : rad (p - c • r) ≤ |p 0 - (c • r) 0| := by
    apply Real.sqrt_le_iff.mpr
    rw [sq_abs]
    exact ⟨abs_nonneg _, hscaled⟩
  have hdt : |p 0 - (c • r) 0| ≤ |p 0| := by
    change |p 0 - p 0 * r 0| ≤ |p 0|
    rw [← mul_one_sub, abs_mul, abs_of_pos (sub_pos.mpr hrt)]
    exact mul_le_of_le_one_right (abs_nonneg _) (by linarith)
  obtain ⟨h1,h2⟩ := abs_le.mp (((radial p _).trans hh).trans hdt)
  have hm : 190 < rad (c • r) := by linarith
  apply hd
  rw [rc_wave, rc_wave, hw _ htime hm, ld_wave_local (A := jInv I f 0) .rfl (he _ hm), wave_zero]

variable {I f v Ω : ℝ → ℝ} {a μ ρ : ℝ} {q U : Scalar} {u : Bool → Scalar}

private theorem q_vanish (d : Inputs I f v Ω a μ ρ q U u) (p : Point)
    (ht : slab p) (hr : 400 < rad p) : q p = 0 := by
  let w : Scalar := fun x => q x * PulseSeed.scale Ω x
  have hw : ContDiff ℝ ∞ w := d.qsmooth.mul (PulseSeed.sScale d.conformal)
  have he : w / PulseSeed.scale Ω = q := funext fun x =>
    mul_div_cancel_right₀ (q x) (d.positive (x 0)).ne'
  suffices w p = 0 from (mul_eq_zero.mp this).resolve_right (d.positive (p 0)).ne'
  refine vanish (intrinsicComparison d.pulse le_rfl) hw (fun x hx => by simp [w, d.qzero x hx])
    ?_ ?_ p ht hr
  · intro x hx hx'
    unfold w
    rw [PulseSeed.cmul d.qsmooth (PulseSeed.sScale d.conformal), d.seed x hx (.inr hx'), d.qzero x hx]
    ring
  · intro x hx _
    have h := PulseSeed.conformal hw d.conformal d.positive d.affine x hx I f
    rw [he, d.freeSeed x hx] at h
    have hflat : jInv I f 0 = fun _ => minkShift 0 := by
      funext r; simp [jInv,beta,minkShift]
    rw [hflat]
    exact (mul_eq_zero.mp h.symm).resolve_left (d.positive (x 0)).ne'

private theorem probe_vanish (d : Inputs I f v Ω a μ ρ q U u) (s : Bool) (p : Point)
    (ht : slab p) (hr : 400 < rad p) : u s p = 0 := by
  refine vanish (intrinsicComparison d.pulse le_rfl) (d.usmooth s) (fun x hx => (d.data s x hx).1)
    ?_ ?_ p ht hr
  · intro x hx hx'
    rw [(d.data s x hx).2]
    apply d.support
    by_contra! h
    have hd : distA x < 1 := by linarith [le_abs_self (distA x), d.size.2.1, d.size.2.2.2]
    have hsq := (Real.sqrt_lt' (by norm_num : (0:ℝ) < 1)).mp hd
    have hh := PulseSeed.rad_sq x
    nlinarith [sq_nonneg (x 1 + 200), sq_nonneg (x 2), sq_nonneg (x 3)]
  · intro x hx hx'
    refine (ld_wave_local (z := u s) ?_ .rfl).trans (d.freeWave s x hx)
    filter_upwards [(radiusContinuous.tendsto x).eventually (lt_mem_nhds hx')] with r hr'
    simp [jInv, beta, d.pulse.exterior _ (show 18 ≤ rad r by linarith)]

private def trim (z : Scalar) (p : Point) :=
  Real.smoothTransition (500^2 - (p 0^2 + (p 1^2 + p 2^2 + p 3^2))) * z p

private theorem trim_smooth {z : Scalar} (hz : ContDiff ℝ ∞ z) : ContDiff ℝ ∞ (trim z) :=
  (Real.smoothTransition.contDiff.comp (f := fun p : Point =>
    500^2 - (p 0^2 + (p 1^2 + p 2^2 + p 3^2))) (by fun_prop)).mul hz

private theorem trim_eq (z : Scalar) (p : Point) (ht : |p 0| ≤ 122) (hr : rad p ≤ 400) :
    trim z p = z p := by
  have h := pow_le_pow_left₀ (abs_nonneg _) ht 2
  rw [sq_abs] at h
  have hs : 1 ≤ 500^2 - (p 0^2 + (p 1^2 + p 2^2 + p 3^2)) := by
    linarith [(Real.sqrt_le_iff.mp hr).2]
  simp [trim, Real.smoothTransition.one_of_one_le hs]

private theorem trim_slab {z : Scalar} (hz : ∀ p, slab p → 400 < rad p → z p = 0)
    {p : Point} (hp : slab p) : trim z =ᶠ[𝓝 p] z := by
  have hc : Continuous (fun r : Point => r 0) := continuous_apply _
  filter_upwards [(hc.tendsto p).eventually (Ioo_mem_nhds hp.1 hp.2)] with r hr
  rcases le_or_gt (rad r) 400 with h|h
  · exact trim_eq z r (abs_le.mpr ⟨by linarith [hr.1], by linarith [hr.2]⟩) h
  · simp [trim, hz r hr h]

private theorem trim_zero (z : Scalar) {p : Point} (hp : 500 < ‖p‖) : trim z p = 0 := by
  apply mul_eq_zero_of_left
  apply Real.smoothTransition.zero_of_nonpos
  by_contra! h
  apply hp.not_ge
  rw [pi_norm_le_iff_of_nonneg (by norm_num)]
  intro i
  rw [Real.norm_eq_abs]
  apply abs_le_of_sq_le_sq _ (by norm_num)
  fin_cases i <;> simp <;> linarith [sq_nonneg (p 0), sq_nonneg (p 1), sq_nonneg (p 2), sq_nonneg (p 3)]

private theorem trim_bound {z : Scalar} (hz : ContDiff ℝ ∞ z) {θ : ℝ → ℝ} (hθ : Continuous θ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ p i, |θ (p 0) * coordD i (trim z) p| ≤ C := by
  let A (p : Point) (i : Ix) := θ (p 0) * coordD i (trim z) p
  have hc : Continuous A := continuous_pi fun i =>
    (hθ.comp (continuous_apply 0)).mul (PulseSeed.scd (trim_smooth hz) i).continuous
  obtain ⟨C, hC⟩ := (isCompact_closedBall (0 : Point) 500).exists_bound_of_continuousOn hc.continuousOn
  refine ⟨max C 0, le_max_right _ _, ?_⟩
  intro p i
  rcases le_or_gt ‖p‖ 500 with hp|hp
  · have hb := hC p (by simpa [Metric.mem_closedBall] using hp)
    rw [← Real.norm_eq_abs]
    exact ((norm_le_pi_norm (A p) i).trans hb).trans (le_max_left _ _)
  · have he : trim z =ᶠ[𝓝 p] fun _ => 0 := by
      filter_upwards [continuous_norm.continuousAt.eventually (lt_mem_nhds hp)] with r hr
      exact trim_zero z hr
    rw [ld_local he]
    simp [coordD]

private theorem trim_inputs (d : Inputs I f v Ω a μ ρ q U u) :
    Inputs I f v Ω a μ ρ (trim q) U (fun s => trim (u s)) := by
  have init (p : Point) (ht : p 0 = 0) : slab p := by norm_num [slab, ht]
  have zq {p} (hp : slab p) := trim_slab (q_vanish d) hp
  have zu (s : Bool) {p} (hp : slab p) := trim_slab (probe_vanish d s) hp
  refine ⟨d.pulse, d.scale, d.conformal, d.positive, d.affine, d.size, d.speed, d.packet,
    d.nonneg, d.center, d.support, trim_smooth d.qsmooth, fun s => trim_smooth (d.usmooth s),
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, d.uniformSmooth, d.uniformData, d.minkowski, d.kirchhoff⟩
  · intro p ht
    exact (zq (init p ht)).eq_of_nhds.trans (d.qzero p ht)
  · intro p ht h
    exact (ld_local (zq (init p ht)) 0).trans (d.seed p ht h)
  · obtain ⟨p, hp, ha⟩ := d.active
    exact ⟨p, hp, by rwa [ld_local (zq (init p hp))]⟩
  · intro s p ht
    rw [(zu s (init p ht)).eq_of_nhds, ld_local (zu s (init p ht))]
    exact d.data s p ht
  · intro p ht ht' hr
    exact (trim_eq q p (abs_le.mpr ⟨by linarith, ht'.le⟩) (by linarith)).trans
      (d.plateau p ht ht' hr)
  · intro p hp
    exact (ld_wave_local .rfl (zq hp)).trans (d.freeSeed p hp)
  · intro s p hp
    exact (ld_wave_local .rfl (zu s hp)).trans (d.freeWave s p hp)

theorem compact_inputs (d : Inputs I f v Ω a μ ρ q U u) :
    ∃ q' : Scalar, ∃ u' : Bool → Scalar, Inputs I f v Ω a μ ρ q' U u' ∧
      HasCompactSupport q' ∧ (∀ s, HasCompactSupport (u' s)) ∧
      (∀ p, slab p → q' p = q p ∧ ∀ s, u' s p = u s p) ∧
      ∃ C : ℝ, 0 ≤ C ∧ (∀ p i, |coordD i q' p| ≤ C) ∧ (∀ p i, |Ω (p 0) * coordD i q' p| ≤ C) ∧
        (∀ s p i, |coordD i (u' s) p| ≤ C) := by
  have support (z : Scalar) : HasCompactSupport (trim z) := by
    apply HasCompactSupport.intro (isCompact_closedBall (0 : Point) 500)
    intro p hp
    exact trim_zero z (by simpa [Metric.mem_closedBall] using hp)
  obtain ⟨A, hA, ha⟩ := trim_bound d.qsmooth (continuous_const (y := (1:ℝ)))
  obtain ⟨B, _, hq⟩ := trim_bound d.qsmooth d.conformal.continuous
  obtain ⟨D, _, hd⟩ := trim_bound (d.usmooth false) (continuous_const (y := (1:ℝ)))
  obtain ⟨E, _, he⟩ := trim_bound (d.usmooth true) (continuous_const (y := (1:ℝ)))
  refine ⟨_, _, trim_inputs d, support q, fun s => support (u s),
    fun p hp => ⟨(trim_slab (q_vanish d) hp).eq_of_nhds,
      fun s => (trim_slab (probe_vanish d s) hp).eq_of_nhds⟩,
    max (max A B) (max D E), hA.trans ((le_max_left _ _).trans (le_max_left _ _)),
    fun p i => (by simpa using ha p i : |coordD i (trim q) p| ≤ A).trans
      ((le_max_left _ _).trans (le_max_left _ _)),
    fun p i => (hq p i).trans ((le_max_right _ _).trans (le_max_left _ _)), ?_⟩
  rintro (_|_) p i
  · exact (by simpa using hd p i : |coordD i (trim (u false)) p| ≤ D).trans
      ((le_max_left _ _).trans (le_max_right _ _))
  · exact (by simpa using he p i : |coordD i (trim (u true)) p| ≤ E).trans
      ((le_max_right _ _).trans (le_max_right _ _))

theorem bounded_inputs (d : Inputs I f v Ω a μ ρ q U u) :
    ∃ q' : Scalar, ∃ u' : Bool → Scalar, Inputs I f v Ω a μ ρ q' U u' ∧
      ∃ C : ℝ, 0 ≤ C ∧ (∀ p i, |Ω (p 0) * coordD i q' p| ≤ C) ∧
        (∀ s p i, |coordD i (u' s) p| ≤ C) := by
  obtain ⟨z, w, hz, _, _, _, C, hC, _, hq, hu⟩ := compact_inputs d
  exact ⟨z, w, hz, C, hC, hq, hu⟩

end PulseBounds
namespace PulsePositive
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

def window (p : Point) := p 0 ∈ Set.Ioo (-2 : ℝ) 122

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

/-- In the affine window (Ω'/Ω)' = −(Ω'/Ω)². -/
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

private theorem bg_near {p : Point} (hp : window p) (i : Ix) :
    ∀ᶠ r : ℝ in 𝓝 0, window (p + r • Pi.single i (1 : ℝ)) := by
  have hc : Continuous (fun r : ℝ => (p + r • Pi.single i (1 : ℝ) : Point) 0) := by fun_prop
  exact hc.continuousAt.eventually (Ioo_mem_nhds (by simpa using hp.1) (by simpa using hp.2))

private theorem bg_dΩ {Ω : ℝ → ℝ} {a : ℝ}
    (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (p : Point) (hp : window p) (i : Ix) :
    HasDerivAt (fun r : ℝ => Ω ((p + r • Pi.single i (1 : ℝ) : Point) 0))
      (-(a * bg_t i)) 0 := by
  have ht : HasDerivAt (fun r : ℝ => (p + r • Pi.single i (1 : ℝ) : Point) 0)
      (bg_t i : ℝ) 0 := by
    simpa [Pi.single_apply, bg_t, eq_comm] using
      (((hasDerivAt_id (0 : ℝ)).mul_const ((Pi.single i (1 : ℝ) : Point) 0)).const_add (p 0))
  apply ((ht.const_mul a).const_sub 1).congr_of_eventuallyEq
  filter_upwards [bg_near hp i] with r hr
  exact aff _ ⟨(by norm_num : (-3:ℝ) ≤ -2).trans hr.1.le,
    hr.2.le.trans (by norm_num : (122:ℝ) ≤ 123)⟩

private theorem bg_dmetric {I f Ω : ℝ → ℝ} {a : ℝ}
    (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (p : Point) (hp : window p) (i j l : Ix) :
    coordD i (fun z => ein I f Ω 0 z j l) p =
      2 * Ω (p 0) * (-(a * bg_t i)) * bg_η j l := by
  have h := (((bg_dΩ aff p hp i).pow 2).mul_const (bg_η j l : ℝ)).deriv
  simpa [coordD, ein, jordan, beta, bg_diag] using h

private theorem bg_conn {I f Ω : ℝ → ℝ} {a : ℝ}
    (pos : ∀ t, 0 < Ω t)
    (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (p : Point) (hp : window p) (k i j : Ix) :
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
    (p : Point) (hp : window p) (d k i j : Ix) :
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

theorem base_window {I f Ω : ℝ → ℝ} {a : ℝ}
    (pos : ∀ t, 0 < Ω t) (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (p : Point) (hp : window p) : curvature I f Ω 0 p = base a Ω p := by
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


variable {I f Ω : ℝ → ℝ} {a : ℝ}

def Joint (z : ℝ → Scalar) := ContDiff ℝ ∞ (fun x : ℝ × Point => z x.1 x.2)

lemma joint_coord {z : ℝ → Scalar} (h : Joint z) (i : Ix) :
    Joint (fun t => coordD i (z t)) := by
  let Z (x : ℝ × Point) := z x.1 x.2
  let e : ℝ × Point := (0, cf_e i)
  have he (x : ℝ × Point) : HasDerivAt (fun r : ℝ => x + r • e) e 0 := by
    simpa using (((hasDerivAt_id (0:ℝ)).smul_const e).const_add x)
  have hz : ContDiff ℝ ∞ Z := h
  have eq : (fun x : ℝ × Point => coordD i (z x.1) x.2) =
      fun x => fderiv ℝ Z x e := by
    funext x
    have d := ((hz.differentiable (by simp)) _).hasFDerivAt.comp_hasDerivAt (0:ℝ) (he x)
    simpa [coordD, Function.comp_def, Z, e, cf_e] using d.deriv
  unfold Joint
  rw [eq]
  exact (contDiff_infty_iff_fderiv.mp hz).2.clm_apply contDiff_const

lemma joint_beta (h : Pulse I f) : Joint (beta I f) := by
  have hc : ContDiff ℝ ∞ (fun x : ℝ × Point => x.1 * beta I f 1 x.2) :=
    contDiff_fst.mul ((beta_smooth h 1).comp contDiff_snd)
  unfold Joint
  simpa [beta, mul_assoc] using hc

lemma joint_g (h : Pulse I f) (ho : ContDiff ℝ ∞ Ω) (i j : Ix) :
    Joint (fun t p => ein I f Ω t p i j) := by
  have hz := joint_beta h
  unfold Joint at *
  apply ContDiff.mul
  · exact (ho.comp (by fun_prop : ContDiff ℝ ∞ (fun x : ℝ × Point => x.2 0))).pow 2
  fin_cases i <;> fin_cases j <;> first | exact (hz.pow 2).sub contDiff_const | exact hz.neg | exact contDiff_const

lemma joint_gi (h : Pulse I f) (ho : ContDiff ℝ ∞ Ω) (hp : ∀ t, 0 < Ω t) (i j : Ix) :
    Joint (fun t p => einInv I f Ω t p i j) := by
  have hz := joint_beta h
  unfold Joint at *
  apply ContDiff.mul
  · exact ((ho.comp (by fun_prop : ContDiff ℝ ∞ (fun x : ℝ × Point => x.2 0))).pow 2).inv
      (fun x => pow_ne_zero _ (hp _).ne')
  fin_cases i <;> fin_cases j <;> first | exact contDiff_const.sub (hz.pow 2) | exact hz.neg | exact contDiff_const

lemma joint_conn (h : Pulse I f) (ho : ContDiff ℝ ∞ Ω) (hp : ∀ t, 0 < Ω t) (k i j : Ix) :
    Joint (fun t => conn (ein I f Ω t) (einInv I f Ω t) k i j) := by
  unfold Joint conn
  apply ContDiff.div_const
  apply ContDiff.sum
  intro l _
  exact (joint_gi h ho hp k l).mul (((joint_coord (joint_g h ho j l) i).add
    (joint_coord (joint_g h ho i l) j)).sub (joint_coord (joint_g h ho i j) l))

lemma joint_ric (h : Pulse I f) (ho : ContDiff ℝ ∞ Ω) (hp : ∀ t, 0 < Ω t) (i j : Ix) :
    Joint (fun t p => curvature I f Ω t p i j) := by
  unfold Joint curvature ric
  apply ContDiff.sum
  intro k _
  apply ContDiff.add
  · exact (joint_coord (joint_conn h ho hp k i j) k).sub
      (joint_coord (joint_conn h ho hp k i k) j)
  apply ContDiff.sum
  intro l _
  exact ((joint_conn h ho hp k i j).mul (joint_conn h ho hp l k l)).sub
    ((joint_conn h ho hp k i l).mul (joint_conn h ho hp l j k))

lemma cd_sum (z : Ix → Scalar) (hz : ∀ i, ContDiff ℝ ∞ (z i)) (i : Ix) (p : Point) :
    coordD i (fun x => ∑ k, z k x) p = ∑ k, coordD i (z k) p := by
  have h := HasDerivAt.sum (u := Finset.univ) (fun k _ => cf_dir (hz k) i p)
  rw [show (∑ k, fun r : ℝ => z k (p + r • cf_e i)) =
      (fun r => ∑ k, z k (p + r • cf_e i)) from by funext; rw [Finset.sum_apply]] at h
  exact h.deriv

lemma smooth_g (h : Pulse I f) (ho : ContDiff ℝ ∞ Ω) (m : ℝ) (i j : Ix) :
    ContDiff ℝ ∞ (fun p => ein I f Ω m p i j) :=
  (joint_g h ho i j).comp (f := fun p : Point => (m,p)) (by fun_prop)

lemma smooth_conn (h : Pulse I f) (ho : ContDiff ℝ ∞ Ω) (hp : ∀ t, 0 < Ω t)
    (m : ℝ) (k i j : Ix) : ContDiff ℝ ∞ (conn (ein I f Ω m) (einInv I f Ω m) k i j) :=
  (joint_conn h ho hp k i j).comp (f := fun p : Point => (m,p)) (by fun_prop)

lemma trace_expand (g gi : Tensor)
    (si : ∀ p i j, gi p i j = gi p j i) (p : Point) (i : Ix) :
    (∑ k, conn g gi k i k p) =
    (∑ k, ∑ l, gi p k l * coordD i (fun x => g x k l) p) / 2 := by
  have eq : (∑ k, ∑ l, gi p k l * coordD k (fun x => g x i l) p) =
      ∑ k, ∑ l, gi p k l * coordD l (fun x => g x i k) p := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun k _ => by rw [si p k l]
  simp only [conn, mul_sub, mul_add, Finset.sum_sub_distrib, Finset.sum_add_distrib,
    ← Finset.sum_div]
  rw [eq, add_sub_cancel_right]

lemma trace_contract (h : Pulse I f) (ho : ContDiff ℝ ∞ Ω) (hp : ∀ t, 0 < Ω t)
    (m : ℝ) (p : Point) (i : Ix) :
    (∑ k, conn (ein I f Ω m) (einInv I f Ω m) k i k p) =
      4 * coordD i (fun x => Real.log (Ω (x 0))) p := by
  let g := ein I f Ω m
  let gi := einInv I f Ω m
  have si (x : Point) (k l : Ix) : gi x k l = gi x l k := by fin_cases k <;> fin_cases l <;> rfl
  let F (x : Point) := ∑ k, ∑ l, gi p k l * g x k l
  have H (k l : Ix) : ContDiff ℝ ∞ (fun x => gi p k l * g x k l) :=
    contDiff_const.mul (smooth_g h ho m k l)
  have id : coordD i F p = (∑ k, ∑ l, gi p k l * coordD i (fun x => g x k l) p) := by
    rw [cd_sum (fun k x => ∑ l, gi p k l * g x k l) (fun k => ContDiff.sum fun l _ => H k l)]
    apply Finset.sum_congr rfl
    intro k _
    rw [cd_sum (fun l x => gi p k l * g x k l) (H k)]
    exact Finset.sum_congr rfl fun l _ => deriv_const_mul_field _
  have poly : F = fun x => factor Ω p * Ω (x 0)^2 *
      (4 - (beta I f m x - beta I f m p)^2) := by
    funext x
    simp [F, gi, g, ein, einInv, jordan, minkShift, jInv, Fin.sum_univ_four]
    ring
  rw [trace_expand g gi si, ← id, poly]
  have hΩ : ContDiff ℝ ∞ (fun x : Point => Ω (x 0)) := ho.comp (by fun_prop)
  have d := cf_dir hΩ i p
  have db := cf_dir (beta_smooth h m) i p
  have dF := (((d.pow 2).const_mul (factor Ω p)).mul
    (((db.sub_const (beta I f m p)).pow 2).const_sub 4)).deriv
  have dlog := (d.log (hp _).ne').deriv
  simp only [coordD, cf_e, Pi.mul_def, Pi.pow_apply] at dF dlog ⊢
  rw [dF, dlog]
  simp only [zero_smul, add_zero, sub_self, factor]
  have hn := (hp (p 0)).ne'
  field_simp
  ring

lemma ric_symm (h : Pulse I f) (ho : ContDiff ℝ ∞ Ω) (hp : ∀ t, 0 < Ω t)
    (m : ℝ) (p : Point) (i j : Ix) : curvature I f Ω m p i j = curvature I f Ω m p j i := by
  let Γ := conn (ein I f Ω m) (einInv I f Ω m)
  have sym (k a b : Ix) : Γ k a b = Γ k b a := by
    have e : (fun x => ein I f Ω m x a b) = (fun x => ein I f Ω m x b a) := by
      funext x; fin_cases a <;> fin_cases b <;> rfl
    funext x
    unfold Γ conn
    apply congrArg (· / 2)
    exact Finset.sum_congr rfl fun l _ => by rw [e, add_comm]
  have tr (a b : Ix) : (∑ k, coordD b (Γ k a k) p) =
      4 * coordD b (coordD a (fun x => Real.log (Ω (x 0)))) p := by
    rw [← cd_sum (fun k => Γ k a k) (fun k => smooth_conn h ho hp m k a k)]
    simp only [Γ, trace_contract h ho hp]
    exact deriv_const_mul_field _
  have swap : (∑ k, ∑ l, Γ k i l p * Γ l j k p) =
      (∑ k, ∑ l, Γ k j l p * Γ l i k p) := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun k _ => mul_comm _ _
  have log : ContDiff ℝ ∞ (fun x : Point => Real.log (Ω (x 0))) :=
    (ho.comp (f := fun x : Point => x 0) (by fun_prop)).log fun _ => (hp _).ne'
  unfold curvature ric
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib]
  rw [tr i j, tr j i, cf_symm log j i p, swap]
  simp only [← show Γ = conn (ein I f Ω m) (einInv I f Ω m) from rfl, sym _ i j]

lemma outside (h : Pulse I f) (m : ℝ) (Ω : ℝ → ℝ) (p : Point) (hr : 18 < rad p) :
    curvature I f Ω m p = curvature I f Ω 0 p := by
  have hc : Continuous rad := by unfold rad; fun_prop
  have he : ∀ᶠ q in 𝓝 p, 18 < rad q := hc.continuousAt.eventually (lt_mem_nhds hr)
  unfold curvature
  apply ld_ric
  · filter_upwards [he] with q hq
    funext i j
    simp [ein, jordan, beta, h.exterior _ hq.le]
  · filter_upwards [he] with q hq
    funext i j
    simp [einInv, jInv, beta, h.exterior _ hq.le]

lemma small_shift (h : Pulse I f) (ho : ContDiff ℝ ∞ Ω) (hp : ∀ t, 0 < Ω t)
    (ha : 0 < a) : ∃ δ : ℝ, 0 < δ ∧ ∀ μ : ℝ, |μ| < δ → ∀ p : Point, window p →
      ∀ i j : Ix, |Ω (p 0)^2 * (curvature I f Ω μ p i j - curvature I f Ω 0 p i j)|
        ≤ a^2/32 := by
  let S (x : ℝ × Point) (i j : Ix) := Ω (x.2 0)^2 * curvature I f Ω x.1 x.2 i j
  have hc : Continuous S := by
    apply continuous_pi; intro i; apply continuous_pi; intro j
    exact ((ho.continuous.comp (by fun_prop : Continuous (fun x : ℝ × Point => x.2 0))).pow 2).mul
      (joint_ric h ho hp i j).continuous
  let K : Set (ℝ × Point) := Metric.closedBall 0 123
  have hu := (isCompact_closedBall (0:ℝ × Point) 123).uniformContinuousOn_of_continuous hc.continuousOn
  obtain ⟨d, hd, hd'⟩ := Metric.uniformContinuousOn_iff.mp hu (a^2/32) (by positivity)
  refine ⟨min d 1, lt_min hd zero_lt_one, fun μ hμ p ht i j => ?_⟩
  by_cases hr : 18 < rad p
  · rw [outside h μ Ω p hr]; simp; positivity
  have hh := Real.sqrt_le_iff.mp (show rad p ≤ 18 by exact le_of_not_gt hr)
  have hb : ‖p‖ ≤ 123 := by
    rw [pi_norm_le_iff_of_nonneg (by norm_num)]
    intro k; rw [Real.norm_eq_abs]
    fin_cases k
    · change |p 0| ≤ 123; rw [abs_le]; constructor <;> linarith [ht.1, ht.2]
    all_goals apply le_of_sq_le_sq _ (by norm_num); rw [sq_abs]
    · change p 1 ^ 2 ≤ 123^2; linarith [hh.2, sq_nonneg (p 2), sq_nonneg (p 3)]
    · change p 2 ^ 2 ≤ 123^2; linarith [hh.2, sq_nonneg (p 1), sq_nonneg (p 3)]
    · change p 3 ^ 2 ≤ 123^2; linarith [hh.2, sq_nonneg (p 1), sq_nonneg (p 2)]
  have mem (c : ℝ) (hc : |c| ≤ 1) : (c,p) ∈ K := by
    rw [show K = Metric.closedBall (0:ℝ × Point) 123 from rfl, Metric.mem_closedBall,
      dist_zero_right, Prod.norm_def, Real.norm_eq_abs]
    exact max_le (by linarith) hb
  have hdist : dist (μ,p) ((0:ℝ),p) < d := by
    rw [Prod.dist_eq, dist_zero_right, Real.norm_eq_abs, dist_self]
    exact max_lt ((lt_min_iff.mp hμ).1) hd
  have hnorm := hd' _ (mem μ (lt_min_iff.mp hμ).2.le) _ (mem 0 (by simp)) hdist
  rw [dist_eq_norm] at hnorm
  have bound := (norm_le_pi_norm ((S (μ,p) - S (0,p)) i) j).trans
    ((norm_le_pi_norm (S (μ,p) - S (0,p)) i).trans hnorm.le)
  simpa only [S, Pi.sub_apply, Real.norm_eq_abs, mul_sub] using bound

lemma coercive (A : Ix → Ix → ℝ) (a : ℝ) (Ω : ℝ → ℝ) (p : Point)
    (hb : ∀ i j, |A i j - base a Ω p i j| ≤ a^2 * factor Ω p / 8) (x : Point) :
    a^2 * factor Ω p / 2 * (∑ i, x i ^ 2) ≤ star x ⬝ᵥ (Matrix.of A).mulVec x := by
  let d := a^2 * factor Ω p
  have hd : 0 ≤ d := by unfold d factor; positivity
  have term (i j : Ix) :
      (if i = j then d * x i ^ 2 else 0) - d / 16 * (x i ^ 2 + x j ^ 2) ≤
      x i * (A i j * x j) := by
    have h₁ : d/8 * |x i * x j| ≤ d/16 * (x i ^ 2 + x j ^ 2) := by
      have hx : 2 * |x i * x j| ≤ x i ^ 2 + x j ^ 2 := by
        rw [abs_mul]; nlinarith [sq_nonneg (|x i|-|x j|), sq_abs (x i), sq_abs (x j)]
      nlinarith [mul_le_mul_of_nonneg_left hx hd]
    have h₂ : |(A i j - base a Ω p i j) * (x i * x j)| ≤ d/16 * (x i ^ 2 + x j ^ 2) := by
      rw [abs_mul]
      exact (mul_le_mul_of_nonneg_right (hb i j) (abs_nonneg _)).trans h₁
    have h₃ : (if i = j then d * x i ^ 2 else 0) ≤ base a Ω p i j * (x i * x j) := by
      by_cases h : i = j
      · subst j; simp only [base, ite_true]; split
        · change d * _ ≤ d * 3 * _; nlinarith [mul_nonneg hd (sq_nonneg (x i))]
        · change d * _ ≤ d * 1 * _; exact le_of_eq (by ring)
      · simp [base,h]
    linarith only [(abs_le.mp h₂).1, h₃]
  have h := Finset.sum_le_sum (s := Finset.univ) (fun i _ =>
    Finset.sum_le_sum (s := Finset.univ) (fun j _ => term i j))
  simp only [dotProduct, Matrix.mulVec, Matrix.of_apply, Pi.star_apply, star_trivial, Finset.mul_sum]
  refine le_trans ?_ h
  change (∑ i, d / 2 * x i ^ 2) ≤ _
  simp only [Fin.sum_univ_four]
  norm_num
  exact le_of_eq (by ring)

lemma material_symm (pulse : Pulse I f) (ho : ContDiff ℝ ∞ Ω) (hp : ∀ t, 0 < Ω t)
    (a μ h ε : ℝ) (q : Scalar) (u : Bool → Scalar) (p : Point) (c : ℝ) :
    (Matrix.of (law I f Ω a μ h ε q u p c)).IsHermitian := by
  apply Matrix.IsHermitian.ext
  intro i j
  have b : base a Ω p j i = base a Ω p i j := by
    by_cases hi : i = j
    · rw [hi]
    · simp [base, hi, Ne.symm hi]
  have r (z : Scalar) : rankOne z p j i = rankOne z p i j := mul_comm _ _
  simp only [star_trivial, Matrix.of_apply, law]
  rw [b, r, r, r, ric_symm pulse ho hp 0 p j i, ric_symm pulse ho hp μ p j i]

lemma posdef (pulse : Pulse I f) (ho : ContDiff ℝ ∞ Ω) (hp : ∀ t, 0 < Ω t)
    (ha : 0 < a) (μ h ε : ℝ) (q : Scalar) (u : Bool → Scalar) (p : Point) (c : ℝ)
    (hb : ∀ i j, |law I f Ω a μ h ε q u p c i j - base a Ω p i j| ≤ a^2 * factor Ω p / 8) :
    (Matrix.of (law I f Ω a μ h ε q u p c)).PosDef := by
  apply Matrix.PosDef.of_dotProduct_mulVec_pos (material_symm pulse ho hp _ _ _ _ _ _ _ _)
  intro x hx
  have he : ∃ i, x i ≠ 0 := by
    by_contra! hn
    exact hx (funext hn)
  obtain ⟨i, hi⟩ := he
  have hs := Finset.sum_pos' (s := Finset.univ) (f := fun k => x k ^ 2)
    (fun k _ => sq_nonneg _) ⟨i, Finset.mem_univ i, sq_pos_of_ne_zero hi⟩
  have hf : 0 < factor Ω p := inv_pos.mpr (pow_pos (hp _) _)
  exact lt_of_lt_of_le (by positivity) (coercive _ _ _ _ hb x)

lemma band_support {p : Point} (hb : band (p 0) ≠ 0) : window p := by
  by_contra hw
  unfold window at hw
  rw [Set.mem_Ioo] at hw
  rcases not_and_or.mp hw with h|h
  · exact hb (by simp [band, Real.smoothTransition.zero_of_nonpos
      (show p 0 + 2 ≤ 0 by linarith)])
  · exact hb (by simp [band, Real.smoothTransition.zero_of_nonpos
      (show 122 - p 0 ≤ 0 by linarith)])

lemma band_norm (t : ℝ) : |band t| ≤ 1 := by
  rw [band, abs_mul, abs_of_nonneg (Real.smoothTransition.nonneg _),
    abs_of_nonneg (Real.smoothTransition.nonneg _)]
  simpa using mul_le_mul (Real.smoothTransition.le_one (t+2))
    (Real.smoothTransition.le_one (122-t)) (Real.smoothTransition.nonneg _) zero_le_one

lemma entry_bound (hp : ∀ t, 0 < Ω t)
    (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t)
    (μ h ε C : ℝ) (q : Scalar) (u : Bool → Scalar)
    (shift : ∀ p : Point, window p → ∀ i j : Ix,
      |Ω (p 0)^2 * (curvature I f Ω μ p i j - curvature I f Ω 0 p i j)| ≤ a^2/32)
    (hq : ∀ p : Point, ∀ i, |Ω (p 0) * coordD i q p| ≤ C)
    (hu : ∀ s p i, |coordD i (u s) p| ≤ C) (hc : 0 ≤ C)
    (hh : 0 < h) (hqsmall : h*C^2 ≤ a^2/32) (husmall : ε^2*C^2 ≤ a^2/32)
    (p : Point) (c : ℝ) (i j : Ix) :
    |law I f Ω a μ h ε q u p c i j - base a Ω p i j| ≤ a^2 * factor Ω p / 8 := by
  have hn := (hp (p 0)).ne'
  have g0 : 0 ≤ gate c := Real.smoothTransition.nonneg _
  have g1 : gate c ≤ 1 := Real.smoothTransition.le_one _
  have hs : |band (p 0) * gate c * (Ω (p 0)^2 *
      (curvature I f Ω μ p i j - curvature I f Ω 0 p i j))| ≤ a^2/32 := by
    by_cases hb : band (p 0) = 0
    · rw [hb, zero_mul, zero_mul, abs_zero]; positivity
    rw [abs_mul, abs_mul, abs_of_nonneg g0]
    exact (mul_le_of_le_one_left (abs_nonneg _)
      ((mul_le_of_le_one_left g0 (band_norm _)).trans g1)).trans
      (shift p (band_support hb) i j)
  have hq' : |h * ((Ω (p 0) * coordD i q p) * (Ω (p 0) * coordD j q p))| ≤ a^2/32 := by
    rw [abs_mul, abs_of_pos hh, abs_mul]
    exact (mul_le_mul_of_nonneg_left
      ((mul_le_mul (hq _ _) (hq _ _) (abs_nonneg _) hc).trans (sq C).symm.le) hh.le).trans hqsmall
  have r (s : Bool) : |rankOne (u s) p i j| ≤ C^2 := by
    rw [rankOne, abs_mul, sq]
    exact mul_le_mul (hu _ _ _) (hu _ _ _) (abs_nonneg _) hc
  have hu' : |ε^2 * ((1-gate c)*rankOne (u false) p i j +
      gate c*rankOne (u true) p i j)| ≤ a^2/32 := by
    rw [abs_mul, abs_of_nonneg (sq_nonneg _)]
    refine le_trans (mul_le_mul_of_nonneg_left ?_ (sq_nonneg _)) husmall
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_mul, abs_of_nonneg (sub_nonneg.mpr g1), abs_of_nonneg g0]
    exact (add_le_add (mul_le_mul_of_nonneg_left (r false) (sub_nonneg.mpr g1))
      (mul_le_mul_of_nonneg_left (r true) g0)).trans (le_of_eq (by ring))
  have eq : Ω (p 0)^2 * (law I f Ω a μ h ε q u p c i j - base a Ω p i j) =
      band (p 0) * gate c * (Ω (p 0)^2 * (curvature I f Ω μ p i j - curvature I f Ω 0 p i j)) -
      h * ((Ω (p 0) * coordD i q p) * (Ω (p 0) * coordD j q p)) -
      ε^2 * ((1-gate c)*rankOne (u false) p i j + gate c*rankOne (u true) p i j) := by
    simp only [law, rankOne, factor]
    by_cases hb : band (p 0) = 0
    · rw [hb]; field_simp; ring
    · rw [base_window hp aff p (band_support hb)]; field_simp; ring
  have bound : |Ω (p 0)^2 * (law I f Ω a μ h ε q u p c i j - base a Ω p i j)| ≤ a^2 / 8 := by
    rw [eq]
    exact (abs_sub _ _).trans ((add_le_add ((abs_sub _ _).trans (add_le_add hs hq')) hu').trans
      (by linarith [sq_nonneg a]))
  rw [abs_mul, abs_of_nonneg (sq_nonneg _)] at bound
  have hf : 0 < factor Ω p := inv_pos.mpr (sq_pos_of_ne_zero hn)
  have b := mul_le_mul_of_nonneg_left bound hf.le
  rw [← mul_assoc, show factor Ω p * Ω (p 0)^2 = 1 from inv_mul_cancel₀ (pow_ne_zero _ hn), one_mul] at b
  exact b.trans (le_of_eq (by ring))

/-- Re-use the compact off-field as the Minkowski witness. -/
lemma compact_flat {v : ℝ → ℝ} {m ρ : ℝ} {q U : Scalar} {u : Bool → Scalar}
    (d : Inputs I f v Ω a m ρ q U u) (same : ∀ p, slab p → u false p = U p) :
    Inputs I f v Ω a m ρ q (u false) u := by
  refine { d with
    uniformSmooth := d.usmooth false
    uniformData := d.data false
    minkowski := ?_
    kirchhoff := ?_ }
  · intro p hp
    have e : jInv I f (drift m false) = fun _ => minkShift 0 := by
      funext x; simp [jInv, drift, beta, minkShift]
    rw [← e]; exact d.freeWave _ _ hp
  · intro p ht hr
    rw [same p ⟨by linarith [ht.1], by linarith [ht.2]⟩]
    exact d.kirchhoff p ht hr

theorem adaptive (pulse : Pulse I f) (ho : ContDiff ℝ ∞ Ω) (hp : ∀ t, 0 < Ω t)
    (ha : 0 < a) (aff : ∀ t ∈ Set.Icc (-3 : ℝ) 123, Ω t = 1 - a * t) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ m : ℝ, |m| < δ → ∀ (q : Scalar) (u : Bool → Scalar) (C : ℝ),
      0 ≤ C → (∀ p : Point, ∀ i, |Ω (p 0) * coordD i q p| ≤ C) →
      (∀ s p i, |coordD i (u s) p| ≤ C) →
      ∃ h ε : ℝ, 0 < h ∧ 0 < ε ∧
        ∀ p c, (Matrix.of (law I f Ω a m h ε q u p c)).PosDef := by
  obtain ⟨δ,hd,shift⟩ := small_shift pulse ho hp ha
  refine ⟨δ,hd,?_⟩
  intro m hm q u C hc hq hu
  let h := a^2/32 / (1+C^2)
  have hh : 0 < h := by unfold h; positivity
  have he : h*C^2 ≤ a^2/32 := by
    have one : 0 < 1+C^2 := by positivity
    have hh' : h*(1+C^2) = a^2/32 := div_mul_cancel₀ _ one.ne'
    exact (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left zero_le_one) hh.le).trans hh'.le
  refine ⟨h,Real.sqrt h,hh,Real.sqrt_pos.mpr hh,fun p c => ?_⟩
  exact posdef pulse ho hp ha _ _ _ _ _ _ _
    (entry_bound hp aff m h _ C q u (shift m hm) hq hu hc hh he
      (by rw [Real.sq_sqrt hh.le]; exact he) p c)


end PulsePositive
namespace PulsePositive

open PulseJoint in
/-- One small strictly positive shift, then one compact tuple and one positive
pair of loading magnitudes, simultaneously for all settings and p,c. -/
theorem realized :
    ∃ (m h ε : ℝ) (q U : Scalar) (u : Bool → Scalar),
      0 < m ∧ m ≤ PulseJoint.μ ∧ 0 < h ∧ 0 < ε ∧
      Inputs I f (PulseFlat.packet (m/10000)) Ω a m (m/10000) q U u ∧
      u false = U ∧ (∀ p, slab p → q p = PulseJoint.q p) ∧
      (∀ p c, (Matrix.of (law I f Ω a m h ε q u p c)).PosDef) ∧
      (∀ p, 0 < factor Ω p) ∧
      (∀ s σ : Bool, Loaded I f Ω (drift m s) h (law I f Ω a m h ε q u)
        (selector q s) (probe u ε s σ)) := by
  obtain ⟨_, d₀, _⟩ := PulseRoot.complete PulseJoint.size.1 le_rfl
  obtain ⟨δ,hd,choice⟩ := adaptive d₀.pulse d₀.conformal d₀.positive d₀.scale.1 d₀.affine
  let m := min PulseJoint.μ (δ/2)
  have hm : 0 < m := lt_min PulseJoint.size.1 (by positivity)
  have hm' : m ≤ PulseJoint.μ := min_le_left _ _
  have hδ : |m| < δ := by
    rw [abs_of_pos hm]
    exact lt_of_le_of_lt (min_le_right _ _) (by linarith)
  obtain ⟨w,d,off⟩ := PulseRoot.complete hm hm'
  obtain ⟨z,u,du,_,_,same,C,hc,_,hq,hu⟩ := PulseBounds.compact_inputs d
  have dc := compact_flat du (fun p hp => (same p hp).2 false |>.trans (congrFun off p))
  obtain ⟨h,ε,hh,he,pd⟩ := choice m hδ z u C hc hq hu
  have fac (p : Point) : 0 < factor Ω p := inv_pos.mpr (pow_pos (dc.positive _) _)
  obtain ⟨_,_,_,_,_,_,load,_⟩ := Mission.one.2 _ _ _ _ _ _ _ _ _ _ _ _ dc hh he
  exact ⟨m,h,ε,z,u false,u,hm,hm',hh,he,dc,rfl,fun p hp => (same p hp).1,pd,fac,load⟩

end PulsePositive
end
end Mission

open scoped ContDiff
namespace Mission
noncomputable section
open Filter Topology
open PulseJoint in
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
  obtain ⟨m,h,ε,Q,W,u,_,_,hh,hε,L,_,hq,hpos,hfactor,hload⟩ := PulsePositive.realized
  obtain ⟨time,pos⟩ := PulseRoot.clock L
  have d : coordD 0 Q ![0,0,20,0] = -a := by
    let p : Point := ![0,0,20,0]
    have e : Q =ᶠ[𝓝 p] q := by
      have hp : p 0 ∈ Set.Ioo (-1 : ℝ) 121 := by norm_num [p]
      filter_upwards [(continuous_apply (0:Ix) : Continuous (fun y : Point => y 0)).continuousAt.eventually
        (isOpen_Ioo.mem_nhds hp)] with y hy using hq y hy
    exact (ld_local e 0).trans (PulseRoot.selector_at a L.scale.1 L.scale.2)
  obtain ⟨_,_,_,_,_,_,_,data,_,_,stations,hon,hoff,gap,margin,no,_,_,hread,hplus,hminus,quiet⟩ :=
    Mission.one.2 I f (PulseFlat.packet (m/10000)) Ω a m (m/10000) h ε Q W u L hh hε
  refine ⟨Mission.one.1,PulseRoot.wave,I,f,PulseFlat.packet (m/10000),Ω,a,m,m/10000,h,ε,Q,W,u,
    rfl,rfl,rfl,rfl,rfl,rfl,L,hh,hε,hfactor,hpos,hload,d,time,pos,data,?_,?_,stations,hon,hoff,gap,
    margin,no,hread,hplus,hminus,quiet⟩
  · intro s σ
    rw [(data s σ (mark (-100) 0) rfl).2.2.2.1]
    have z : distA (mark (-100) 0) = 0 := by norm_num [distA,mark]
    simp [z,PulseFlat.packet,expNegInvGlue]
  · intro σ
    obtain ⟨hp,hu,hr,_⟩ := L.size
    rw [hread true σ _ ⟨by linarith,by linarith⟩,pulse.late _ (by linarith)]
    simp only [drift,ite_true,mul_one]
    exact PulseRoot.signal hr (by linarith) (by linarith) (by linarith) hε σ L.packet L.nonneg

end
end Mission
