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
lemma K_symm (b : Shift) (p : E) (i j : Fin 3) : K b p i j = K b p j i := by
  simp only [K, add_comm]

lemma A_skew (b : Shift) (p : E) (i j : Fin 3) : A b p i j = -A b p j i := by
  unfold A; ring

lemma null_pair (b : Shift) (p : E) (i : Fin 3) :
    nullRicci b p i 1 + nullRicci b p i (-1) = 2 * (ricci b p none none + ricci b p (some i) (some i)) := by
  have hx (r : ℝ) (j : Fin 3) :
      coframe b p (axis b p i r) (some j) = if j = i then r else 0 := by
    simp [coframe, axis, N, e, Pi.single_apply, mul_ite]
  have h0 (r : ℝ) : coframe b p (axis b p i r) none = 1 := by
    simp [coframe, axis, N, e]
  simp [nullRicci, ricciAt, Fintype.sum_option, hx, h0, ite_mul, mul_ite, Finset.sum_add_distrib]
  ring

private lemma c_eval (b : Shift) (p : E) (x y z : Idx) : c b p x y z =
    match x, y, z with
    | some i, none, some j => B b p i j
    | none, some i, some j => -B b p i j
    | _, _, _ => 0 := by
  cases x <;> cases y <;> cases z <;>
    simp [c, g, bracket, df, frame, N, B, D, e, Pi.single_apply, mul_ite]

private lemma conn_eval (b : Shift) (p : E) (x y z : Idx) : conn b p x y z =
    match x, y, z with
    | some i, none, some j => K b p i j
    | none, some i, some j => -A b p i j
    | some i, some j, none => K b p i j
    | _, _, _ => 0 := by
  cases x <;> cases y <;> cases z <;> simp [conn, c_eval, sgn, K, A]
  ring


lemma normal_components (b : Shift) (p : E) :
    ricci b p none none = ∑ i : Fin 3, riemann b p (some i) none none (some i) := by
  rw [ricci, Fintype.sum_option]
  suffices riemann b p none none none none = 0 by rw [this, zero_add]
  simp [riemann, conn_eval, c_eval]

lemma tidal (b : Shift) (p : E) (i j : Fin 3) :
    riemann b p (some i) none none (some j) = -Dn b (fun q => K b q i j) p -
      (∑ k, (A b p i k * K b p k j + A b p j k * K b p i k)) -
      (∑ k, K b p i k * K b p k j) := by
  simp [riemann, Fintype.sum_option, conn_eval, c_eval, sgn, df, frame, Dn]
  conv_rhs => rw [← sub_add_eq_sub_sub, ← Finset.sum_add_distrib, sub_eq_add_neg, ← Finset.sum_neg_distrib]
  congr 1
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  unfold K A; ring

lemma gauss (b : Shift) (p : E) (k i j l : Fin 3) :
    riemann b p (some k) (some i) (some j) (some l) =
      K b p i j * K b p k l - K b p k j * K b p i l := by
  simp [riemann, Fintype.sum_option, conn_eval, c_eval, df]

lemma time_spatial (b : Shift) (p : E) (i j : Fin 3) :
    riemann b p none (some i) (some j) none = Dn b (fun q => K b q i j) p +
      (∑ k, (A b p i k * K b p k j + A b p j k * K b p i k)) +
      (∑ k, K b p i k * K b p k j) := by
  simp [riemann, Fintype.sum_option, conn_eval, c_eval, sgn, df, frame, Dn]
  conv_rhs => rw [add_assoc, ← Finset.sum_add_distrib]
  congr 1
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  unfold K A; ring

lemma spatial_ricci (b : Shift) (p : E) (i j : Fin 3) :
    ricci b p (some i) (some j) = Dn b (fun q => K b q i j) p +
      (∑ k, (A b p i k * K b p k j + A b p j k * K b p i k)) + θ b p * K b p i j := by
  simp only [ricci, Fintype.sum_option, time_spatial, gauss, Finset.sum_sub_distrib,
    ← Finset.mul_sum, θ]
  simp_rw [mul_comm (K b p i j), mul_comm (K b p i _)]
  ring

open scoped Real

private def twW (m t : ℝ) : ℝ := 630 * root (m + t/2) * root (m - t/2)
private def twF (t : ℝ) : ℝ := ∫ m in half, twW m t
private def twLag (J : Kernel) (t : ℝ) : ℂ := lag J t
private def twMass (f : ℝ → ℝ) := 2 * ∫ ν in Ioi (0 : ℝ), f ν
private def twFD (f : ℝ → ℝ) (t : ℝ) := (f (2*t) - 4*f t + 3*f 0) / (12*t^4)
private def twMult (t ν : ℝ) := (4/3 : ℝ) * (Real.sin (π * ν * t) / t)^4

private def twDamp (ε ν : ℝ) := Real.exp (-2 * π * ε * ν)
private def twAbel (ε : ℝ) (f : ℝ → ℝ) := twMass (fun ν => twDamp ε ν * f ν)
private def twOsc (trig : ℝ → ℝ) (F : ℝ → ℝ) (ν : ℝ) :=
  ∫ t in Ioo (0 : ℝ) 1, F t * trig (2 * π * ν * t)
private def twPoisson (ε t : ℝ) := ε / (ε^2 + t^2)
private def twConj (ε t : ℝ) := t / (ε^2 + t^2)
private def twCore (ε t : ℝ) := 2 / π * twPoisson ε t * Real.log t + twConj ε t

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_axial (f : E → ℝ) (p : E) :
    axial (fun y => Pi.single 0 (f y)) p = -(D 2 f p ^ 2 + D 3 f p ^ 2) := by
  rw [axial, null_pair, normal_components, spatial_ricci]
  simp only [tidal, θ, Fin.sum_univ_three]
  norm_num [Warp.K, A, Warp.B, Pi.single_apply, Dn, D]
  ring

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_slip (a v r : ℝ) : HasDerivAt (slip a v)
    (v * Real.cosh a ^ 2 * Real.sinh (2*r) / (Real.cosh a ^ 2 + Real.sinh r ^ 2)^2) r := by
  have hs := (Real.hasDerivAt_sinh r).pow 2
  have hp : 0 < Real.cosh a ^ 2 + Real.sinh r ^ 2 :=
    add_pos_of_pos_of_nonneg (sq_pos_of_pos (Real.cosh_pos a)) (sq_nonneg _)
  have h := (hs.const_mul v).div (hs.const_add (Real.cosh a ^ 2)) hp.ne'
  convert h using 1
  · rfl
  simp only [Real.sinh_two_mul, Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one]
  ring

private theorem tw_radial (a v q : ℝ) (hq : 0 < q) (x : ℝ → ℝ) (s : ℝ) :
    let r := Real.sqrt (x s ^ 2 + q ^ 2)
    axial (radial a v) (visit q x s) = -(deriv (slip a v) r * (q / r)) ^ 2 := by
  let p := visit q x s
  let W := fun y : E => y 1 ^ 2 + y 2 ^ 2 + y 3 ^ 2
  have he : W p = x s ^ 2 + q ^ 2 := by simp [W, p, visit]
  have hw : W p ≠ 0 := by rw [he]; positivity
  have hd := (((hasFDerivAt_apply (𝕜 := ℝ) 1 p).pow 2).add
    ((hasFDerivAt_apply (𝕜 := ℝ) 2 p).pow 2)).add ((hasFDerivAt_apply (𝕜 := ℝ) 3 p).pow 2)
  have hs := (tw_slip a v (Real.sqrt (W p))).differentiableAt.hasDerivAt
  have hf := (hs.comp_hasFDerivAt p (hd.sqrt hw)).neg
  let f := fun y : E => -slip a v (Real.sqrt (W y))
  have dy : D 2 f p = -(deriv (slip a v) (Real.sqrt (W p)) * (q / Real.sqrt (W p))) := by
    unfold D
    rw [show fderiv ℝ f p = _ from hf.fderiv]
    simp [W, p, visit, e, nsmul_eq_mul]
    ring_nf
    simp
  have dz : D 3 f p = 0 := by
    unfold D
    rw [show fderiv ℝ f p = _ from hf.fderiv]
    simp [W, p, visit, e, nsmul_eq_mul]
  change axial (fun y => Pi.single 0 (f y)) p = _
  rw [tw_axial, dy, dz, he, neg_sq, zero_pow (by decide : 2 ≠ 0), add_zero]

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_shoulder (a : ℝ) (hv : 1 ≤ v) (hmax : v ≤ Real.cosh a ^ 2) :
    let q := shoulder a v
    0 < q ∧ v * Real.sinh (2*q) = Real.cosh a ^ 2 ∧
    1/3 ≤ Real.tanh q ∧ Real.tanh q ≤ q := by
  let q := shoulder a v
  have hvp : 0 < v := lt_of_lt_of_le zero_lt_one hv
  have he : Real.sinh (2*q) = Real.cosh a ^ 2 / v := by
    rw [show 2*q = Real.arsinh (Real.cosh a ^ 2 / v) by unfold q shoulder; ring,
      Real.sinh_arsinh]
  have h1 : 1 ≤ Real.sinh (2*q) := by rw [he]; exact (one_le_div hvp).mpr hmax
  have hq : 0 < q := by
    have := Real.sinh_pos_iff.mp (zero_lt_one.trans_le h1)
    linarith
  refine ⟨hq, ?_, ?_, ?_⟩
  · rw [he, mul_div_cancel₀ _ hvp.ne']
  · change 1/3 ≤ Real.tanh q
    rw [Real.tanh_eq_sinh_div_cosh, le_div_iff₀ (Real.cosh_pos q)]
    rw [Real.sinh_two_mul] at h1
    by_contra! h
    have hs := Real.sinh_pos_iff.mpr hq
    have h3 : 0 < Real.cosh q - 3 * Real.sinh q := by linarith
    have h2 : 0 < Real.cosh q - Real.sinh q := by linarith
    nlinarith [Real.cosh_sq_sub_sinh_sq q, mul_pos (Real.cosh_pos q) h3, mul_pos hs h2]
  · obtain ⟨c, hc, h⟩ := exists_hasDerivAt_eq_slope Real.sinh Real.cosh hq
      Real.continuous_sinh.continuousOn (fun t _ => Real.hasDerivAt_sinh t)
    have hcq : Real.cosh c ≤ Real.cosh q := Real.cosh_le_cosh.mpr (by
      rw [abs_of_pos hc.1, abs_of_pos hq]; exact hc.2.le)
    rw [h, Real.sinh_zero, sub_zero, sub_zero, div_le_iff₀ hq] at hcq
    change Real.tanh q ≤ q
    rw [Real.tanh_eq_sinh_div_cosh, div_le_iff₀ (Real.cosh_pos q), mul_comm]
    exact hcq

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem lvtw_sinh {r : ℝ} (hq : 0 < q) (hr : q ≤ r)
    (hgap : r - q ≤ Real.tanh q / 256) : Real.sinh r ≤ (256/255) * Real.sinh q := by
  have hh : Real.tanh q * Real.cosh r ≤ Real.sinh r := by
    rw [Real.tanh_eq_sinh_div_cosh, div_mul_eq_mul_div, div_le_iff₀ (Real.cosh_pos _)]
    have h := Real.sinh_nonneg_iff.mpr (sub_nonneg.mpr hr)
    rw [Real.sinh_sub] at h
    linarith only [h]
  rcases hr.eq_or_lt with h | h
  · subst r; linarith only [Real.sinh_pos_iff.mpr hq]
  obtain ⟨c, hc, hder⟩ := exists_hasDerivAt_eq_slope Real.sinh Real.cosh h
    Real.continuous_sinh.continuousOn (fun t _ => Real.hasDerivAt_sinh t)
  have hcr : Real.cosh c ≤ Real.cosh r := by
    rw [Real.cosh_le_cosh, abs_of_pos (hq.trans hc.1), abs_of_pos (hq.trans h)]
    exact hc.2.le
  rw [eq_div_iff (sub_pos.mpr h).ne'] at hder
  linarith only [hder, mul_le_mul_of_nonneg_right hcr (sub_nonneg.mpr hr),
    mul_le_mul_of_nonneg_left hgap (Real.cosh_pos r).le, hh]

private theorem tw_tube (hv : 1 ≤ v) (hq : 0 < q)
    (he : v * Real.sinh (2*q) = Real.cosh a ^ 2) (hu : Real.tanh q ≤ q)
    {z : ℝ} (hz : |z| ≤ Real.tanh q / 16) :
    let r := Real.sqrt (z ^ 2 + q ^ 2)
    |slip a v r| ≤ 1 ∧ 1/6 ≤ (deriv (slip a v) r * (q / r)) ^ 2 := by
  intro r
  have hv0 : 0 < v := zero_lt_one.trans_le hv
  have hr : q ≤ r := Real.le_sqrt_of_sq_le (le_add_of_nonneg_left (sq_nonneg z))
  have hr0 := hq.trans_le hr
  have hu0 : 0 ≤ Real.tanh q := by linarith only [hz, abs_nonneg z]
  have hgap : r - q ≤ Real.tanh q / 256 := by
    apply le_of_mul_le_mul_right _ hq
    have hz2 := sq_le_sq' (abs_le.mp hz).1 (abs_le.mp hz).2
    have hr2 : r^2 = z^2 + q^2 := Real.sq_sqrt (by positivity)
    nlinarith only [hz2, hr2, mul_le_mul_of_nonneg_left hu hu0,
      mul_nonneg (sub_nonneg.mpr hr) hr0.le]
  have hfrac : 99/100 ≤ q / r := by
    rw [le_div_iff₀ hr0]
    linarith only [hq, hu, hgap]
  have hsq : v * Real.sinh r ^ 2 ≤ 51/100 * Real.cosh a ^ 2 := by
    have hs := lvtw_sinh hq hr hgap
    have hp := Real.sinh_pos_iff.mpr hq
    calc
      _ ≤ v * ((256/255) * Real.sinh q) ^ 2 := mul_le_mul_of_nonneg_left
        ((sq_le_sq₀ (Real.sinh_pos_iff.mpr hr0).le (by positivity)).mpr hs) hv0.le
      _ ≤ _ := by
        rw [← he, Real.sinh_two_mul]
        linarith only [mul_le_mul_of_nonneg_left (Real.sinh_lt_cosh q).le
          (mul_pos hv0 hp).le, mul_nonneg hv0.le (sq_nonneg (Real.sinh q))]
  have ha := pow_pos (Real.cosh_pos a) 2
  have hd := add_pos_of_pos_of_nonneg ha (sq_nonneg (Real.sinh r))
  constructor
  · unfold slip
    rw [abs_of_nonneg (by positivity), div_le_iff₀ hd]
    linarith only [hsq, ha, sq_nonneg (Real.sinh r)]
  have hder : 43/100 ≤ deriv (slip a v) r := by
    rw [(tw_slip a v r).deriv, le_div_iff₀ (pow_pos hd 2)]
    have hupp : Real.cosh a ^ 2 + Real.sinh r ^ 2 ≤ 151/100 * Real.cosh a ^ 2 := by
      linarith only [hsq, mul_le_mul_of_nonneg_right hv (sq_nonneg (Real.sinh r))]
    have hlow : Real.cosh a ^ 2 ≤ v * Real.sinh (2*r) := by
      rw [← he]
      exact mul_le_mul_of_nonneg_left (Real.sinh_le_sinh.mpr (by linarith only [hr])) hv0.le
    linarith only [((sq_le_sq₀ hd.le (by positivity)).mpr hupp),
      mul_le_mul_of_nonneg_left hlow ha.le, sq_nonneg (Real.cosh a ^ 2)]
  have hl := mul_le_mul hder hfrac (by norm_num) (by linarith only [hder])
  exact le_trans (by norm_num : (1:ℝ)/6 ≤ (43/100 * (99/100))^2)
    ((sq_le_sq₀ (by norm_num) (by linarith only [hl])).mpr hl)

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_residence (hv : 1 ≤ v) (hmax : v ≤ Real.cosh a ^ 2)
    (hx : Grazing a v x) (hs : s ∈ half) : |x s| ≤ Real.tanh (shoulder a v) / 16 := by
  let q := shoulder a v
  obtain ⟨hq, he, hu, huq⟩ := tw_shoulder a hv hmax
  let f (r : ℝ) := x (r * s)
  let d (r : ℝ) := -slip a v (Real.sqrt (f r ^ 2 + q ^ 2)) / 4000 * s
  have hs' : |s| ≤ 1/2 := abs_le.mpr hs
  have hd (r : ℝ) (hr : r ∈ Icc (0 : ℝ) 1) : HasDerivAt f (d r) r := by
    have hmem : r * s ∈ half := by
      apply abs_le.mp
      rw [abs_mul, abs_of_nonneg hr.1]
      exact (mul_le_of_le_one_left (abs_nonneg _) hr.2).trans hs'
    simpa only [one_mul] using! (hx.2 _ hmem).comp r ((hasDerivAt_id' r).mul_const s)
  have hc : ContinuousOn f (Icc 0 1) := fun r hr => (hd r hr).continuousAt.continuousWithinAt
  let A := Real.tanh q / 16
  have hA : 1/48 ≤ A := by unfold A q; linarith only [hu]
  let U := {r : ℝ | r ∈ Icc (0 : ℝ) 1 ∧ A ≤ |f r|}
  have hU : IsCompact U := isCompact_Icc.of_isClosed_subset
    (isClosed_Icc.isClosed_le continuousOn_const hc.abs) (fun _ h => h.1)
  by_contra! hbad
  obtain ⟨t, ht, hmin⟩ := hU.exists_isLeast ⟨1, ⟨le_rfl.trans zero_le_one, le_rfl⟩,
    by simpa [A, q, f] using hbad.le⟩
  have hf : f 0 = 0 := by simp [f, hx.1]
  have ht0 : 0 < t := by
    refine ht.1.1.lt_of_ne fun heq => ?_
    have h := ht.2
    rw [← heq, hf, abs_zero] at h
    linarith only [h, hA]
  have ht1 := ht.1.2
  obtain ⟨c, hc', heq⟩ := exists_hasDerivAt_eq_slope f d ht0
    (hc.mono (Icc_subset_Icc_right ht1)) (fun r hr => hd r ⟨hr.1.le, hr.2.le.trans ht1⟩)
  have hfc : |f c| ≤ A := by
    by_contra! h
    exact hc'.2.not_ge (hmin (show c ∈ U from ⟨⟨hc'.1.le, hc'.2.le.trans ht1⟩, h.le⟩))
  have hdc : |d c| ≤ 1/4000 * (1/2) := by
    unfold d
    rw [abs_mul, abs_div, abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 4000)]
    exact mul_le_mul (div_le_div_of_nonneg_right (tw_tube hv hq he huq hfc).1 (by norm_num))
      hs' (abs_nonneg _) (by norm_num)
  rw [hf, sub_zero, sub_zero, eq_div_iff ht0.ne'] at heq
  have hft := ht.2
  rw [← heq, abs_mul, abs_of_pos ht0] at hft
  linarith only [hA, hft, hdc, mul_le_of_le_one_right (abs_nonneg (d c)) ht1]

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_signal (hv : 1 ≤ v) (hmax : v ≤ Real.cosh a ^ 2)
    (hx : Grazing a v x) (hs : s ∈ half) :
    axial (radial a v) (visit (shoulder a v) x s) ≤ -(1/6 : ℝ) := by
  obtain ⟨hq, he, _, hu⟩ := tw_shoulder a hv hmax
  rw [tw_radial a v _ hq x s]
  exact neg_le_neg (tw_tube hv hq he hu (tw_residence hv hmax hx hs)).2

private theorem tw_source (hv : 1 ≤ v) (hmax : v ≤ Real.cosh a ^ 2)
    (hl : 0 < ℓ) (hp : 0 < ℓP) (hx : Grazing a v x) (hs : ∀ s ∈ half, 0 ≤ S s)
    (hlaw : ∀ s ∈ half, axial (radial a v) (visit (shoulder a v) x s) / ℓ^2 / (8 * π * ℓP^2) =
      K s 0 / (8 * π^2 * (ℓ/4000)^4) + S s) :
    ∀ s ∈ half, K s 0 ≤ -(π * (ℓ/ℓP)^2 / (6 * 4000^4)) := by
  intro s hsh
  have h := tw_signal hv hmax hx hsh
  apply (div_le_div_iff_of_pos_right (show 0 < 8 * π^2 * (ℓ/4000)^4 by positivity)).mp
  calc
    _ ≤ axial (radial a v) (visit (shoulder a v) x s) / ℓ^2 / (8 * π * ℓP^2) := by
      rw [hlaw s hsh]
      exact le_add_of_nonneg_right (hs s hsh)
    _ ≤ -(1/6 : ℝ) / ℓ^2 / (8 * π * ℓP^2) := by gcongr
    _ = _ := by field_simp

end

section

private theorem tw_weight_cont : Continuous (Function.uncurry twW) := by
  unfold Function.uncurry twW root
  fun_prop

private theorem tw_weight_active {m t : ℝ} (hw : twW m t ≠ 0) :
    0 < 1/4 - (m + t/2)^2 ∧ 0 < 1/4 - (m - t/2)^2 := by
  constructor <;> by_contra! h <;> exact hw (by unfold twW root; rw [max_eq_right h]; simp)

private theorem tw_mono (m t : ℝ) : 0 ≤ twW m t ∧ twW m t ≤ twW m 0 := by
  have hn (s : ℝ) : 0 ≤ twW m s := by unfold twW root; positivity
  refine ⟨hn t, ?_⟩
  by_cases hz : twW m t = 0
  · exact hz.le.trans (hn 0)
  obtain ⟨ha, hb⟩ := tw_weight_active hz
  let A := 1/4 - (m + t/2)^2
  let B := 1/4 - (m - t/2)^2
  let C := max (1/4 - m^2) 0
  have hab : (A+B)/2 ≤ C := by
    apply le_trans _ (le_max_left _ _)
    unfold A B
    nlinarith [sq_nonneg t]
  have hprod : A*B ≤ C*C := by
    calc
      _ ≤ (A+B)/2 * ((A+B)/2) := by nlinarith [sq_nonneg (A-B)]
      _ ≤ C*C := mul_self_le_mul_self (by unfold A B; positivity) hab
  simp only [twW, root, max_eq_left ha.le, max_eq_left hb.le, zero_div, add_zero, sub_zero,
    mul_assoc, ← mul_pow]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (mul_nonneg ha.le hb.le) hprod 2) (by norm_num)

private theorem tw_weight_zero {m t : ℝ} (ht : 1 < |t|) : twW m t = 0 := by
  by_contra hn
  obtain ⟨ha, hb⟩ := tw_weight_active hn
  nlinarith [sq_nonneg m, sq_abs t]

private theorem tw_weight_int {f : ℝ → ℝ} (hf : ContinuousOn f half) (t : ℝ) :
    IntegrableOn (fun m => twW m t * f m) half := by
  have hw : Continuous (fun m => twW m t) :=
    tw_weight_cont.comp (f := fun m : ℝ => (m,t)) (by fun_prop)
  exact (hw.continuousOn.mul hf).integrableOn_compact isCompact_Icc

end

section
variable {t : ℝ}

private theorem tw_exact (ht : t ∈ Icc (0 : ℝ) 1) :
    twF t = 1 - 6*t^2 + 21*t^4 - 21*t^5 + 6*t^7 - t^9 := by
  let b := (1-t)/2
  let c := (1-t^2)^2/16
  let d := (1+t^2)/2
  let poly := fun m : ℝ => 630 * (m^4 - d*m^2 + c)^2
  have hw : (fun m => twW m t) = (Icc (-b) b).indicator poly := by
    funext m
    unfold twW root
    by_cases hm : m ∈ Icc (-b) b
    · rw [Set.indicator_of_mem hm]
      have h1 : 0 ≤ 1/4 - (m+t/2)^2 := by
        nlinarith [sq_le_sq' (a := m+t/2) (b := (1/2 : ℝ))
          (by dsimp [b] at hm; linarith [hm.1, ht.1]) (by dsimp [b] at hm; linarith [hm.2])]
      have h2 : 0 ≤ 1/4 - (m-t/2)^2 := by
        nlinarith [sq_le_sq' (a := m-t/2) (b := (1/2 : ℝ))
          (by dsimp [b] at hm; linarith [hm.1]) (by dsimp [b] at hm; linarith [hm.2, ht.1])]
      rw [max_eq_left h1, max_eq_left h2]
      dsimp [poly, c, d]
      ring
    · rw [Set.indicator_of_notMem hm]
      rw [mem_Icc, not_and_or] at hm
      unfold b at hm
      rcases hm with hm | hm
      · have h : 1/4 - (m-t/2)^2 ≤ 0 := by
          nlinarith [show m-t/2 < -(1/2 : ℝ) by linarith]
        rw [max_eq_right h]
        simp
      · have h : 1/4 - (m+t/2)^2 ≤ 0 := by
          nlinarith [show 1/2 < m+t/2 by linarith]
        rw [max_eq_right h]
        simp
  have hsub : Icc (-b) b ⊆ half := by
    unfold half
    exact Icc_subset_Icc (by unfold b; linarith [ht.1]) (by unfold b; linarith [ht.1])
  have hb : -b ≤ b := by unfold b; linarith [ht.2]
  let prim := fun m : ℝ => 70*m^9 - 180*d*m^7 + 126*(d^2+2*c)*m^5 - 420*d*c*m^3 + 630*c^2*m
  have hd (m : ℝ) : HasDerivAt prim (poly m) m := by
    have hm := hasDerivAt_id' m
    convert (((((hm.pow 9).const_mul 70).sub ((hm.pow 7).const_mul (180*d))).add
      ((hm.pow 5).const_mul (126*(d^2+2*c)))).sub ((hm.pow 3).const_mul (420*d*c))).add
      (hm.const_mul (630*c^2)) using 1
    dsimp [poly]
    ring
  unfold twF
  rw [hw, setIntegral_indicator measurableSet_Icc, inter_eq_self_of_subset_right hsub,
    integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hb,
    intervalIntegral.integral_eq_sub_of_hasDerivAt (fun m _ => hd m)
      ((show Continuous poly by unfold poly; fun_prop).intervalIntegrable (-b) b)]
  dsimp [prim, b, c, d]
  ring

end

section
variable {t : ℝ}

private theorem tw_loss_int (u : ℝ) : IntegrableOn (fun m => twW m u) half := by
  simpa using tw_weight_int (f := fun _ => 1) continuousOn_const u

private theorem tw_mass : twF 0 = 1 := by
  simpa using tw_exact (t := 0) (by simp)

private theorem tw_weight_le (t : ℝ) : twF t ≤ 1 := by
  rw [← tw_mass]
  exact integral_mono (tw_loss_int t) (tw_loss_int 0) (fun m => (tw_mono m t).2)

private theorem tw_loss (ht : t ∈ Icc (0 : ℝ) 1) :
    (∫ m in half, |twW m 0 - twW m t|) ≤ 6*t^2 := by
  have hw (m : ℝ) : |twW m 0 - twW m t| = twW m 0 - twW m t :=
    abs_of_nonneg (sub_nonneg.mpr (tw_mono m t).2)
  simp_rw [hw]
  rw [integral_sub (tw_loss_int 0) (tw_loss_int t)]
  change twF 0 - twF t ≤ _
  rw [tw_mass, tw_exact ht]
  have h0 := ht.1
  have h1 : 0 ≤ 1 - t := sub_nonneg.mpr ht.2
  have h2 : 0 ≤ 6 - t^2 := by nlinarith [ht.2]
  linarith only [show 0 ≤ 21*t^4*(1-t) + t^7*(6-t^2) by positivity]

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_lag_cont (hj : SampleKernel J) : Continuous (lag J) := by
  refine continuous_parametric_integral_of_continuous (μ := volume) (s := half)
    (f := fun t m => twW m t * J m t) ?_ isCompact_Icc
  change Continuous (fun z : ℝ × ℝ => twW z.2 z.1 * J z.2 z.1)
  exact (tw_weight_cont.comp (continuous_snd.prodMk continuous_fst)).mul
    (hj.regular.comp (continuous_snd.prodMk continuous_fst))

private theorem tw_lag_even (hj : SampleKernel J) : Function.Even (lag J) := by
  intro t
  unfold lag
  apply integral_congr_ae
  filter_upwards with m
  rw [hj.symmetric m t, neg_div, ← sub_eq_add_neg, sub_neg_eq_add]
  ring

private theorem tw_lag_int (hj : SampleKernel J) : Integrable (twLag J) := by
  apply Continuous.integrable_of_hasCompactSupport (Complex.continuous_ofReal.comp (tw_lag_cont hj))
  apply HasCompactSupport.of_support_subset_isCompact (isCompact_Icc (a := -1) (b := 1))
  intro t ht
  by_contra h
  have ht' : 1 < |t| := lt_of_not_ge (fun hle => h (abs_le.mp hle))
  apply ht
  change ((∫ m in half, twW m t * J m t : ℝ) : ℂ) = 0
  simp [tw_weight_zero ht']

private theorem tw_mean (hj : SampleKernel J) {c : ℝ} (h : ∀ m ∈ half, J m 0 ≤ c) :
    lag J 0 ≤ c := by
  have hJ : Continuous (fun m => J m 0) := hj.regular.comp (continuous_id.prodMk continuous_const)
  calc
    lag J 0 ≤ ∫ m in half, twW m 0 * c :=
      setIntegral_mono_on (tw_weight_int hJ.continuousOn 0)
        (tw_weight_int continuousOn_const 0) measurableSet_Icc
        (fun m hm => mul_le_mul_of_nonneg_left (h m hm) (tw_mono m 0).1)
    _ = c := by
      rw [integral_mul_const]
      exact (congrArg (· * c) tw_mass).trans (one_mul c)


end

section
variable {t : ℝ} {P B : Kernel}

private theorem twContact_int (u : ℝ) : Integrable (fun m => twW m u) (volume.restrict half) := by
  simpa only [IntegrableOn, mul_one] using tw_weight_int (f := fun _ => 1) continuousOn_const u

private theorem twContact_est {J : Kernel} (hJ : SampleKernel J) (ht : t ∈ Icc (0 : ℝ) 1)
    {c : ℝ → ℝ} (hc : ContinuousOn c half) (k d r C : ℝ) (hr : 0 ≤ r) (hC : 0 ≤ C)
    (hj : ∀ m ∈ half, |J m t - (k + c m * d)| ≤ r ∧ |c m * d| ≤ C) :
    |lag J t - k * twF t - (∫ m in half, twW m 0 * c m) * d| ≤ r + 6*t^2*C := by
  have hcont : Continuous (fun m => J m t) :=
    hJ.regular.comp (continuous_id.prodMk continuous_const)
  have h1 := (twContact_int t).mul_const r
  have h2 : Integrable (fun m => |twW m 0 - twW m t| * C) (volume.restrict half) :=
    ((twContact_int 0).sub (twContact_int t)).abs.mul_const C
  have hi : Integrable (fun m => twW m t * J m t - k * twW m t) (volume.restrict half) :=
    Integrable.sub (tw_weight_int hcont.continuousOn t) ((twContact_int t).const_mul k)
  change |(∫ m in half, twW m t * J m t) - k * (∫ m in half, twW m t) - _| ≤ _
  rw [← integral_const_mul, ← integral_mul_const,
    ← integral_sub (tw_weight_int hcont.continuousOn t) ((twContact_int t).const_mul k),
    ← integral_sub hi (Integrable.mul_const (tw_weight_int hc 0) d),
    ← Real.norm_eq_abs]
  refine (norm_integral_le_of_norm_le (h1.add h2) ?_).trans ?_
  · filter_upwards [ae_restrict_mem (show MeasurableSet half from measurableSet_Icc)] with m hm
    obtain ⟨hjr, hjC⟩ := hj m hm
    rw [Real.norm_eq_abs, show twW m t * J m t - k * twW m t - twW m 0 * c m * d =
      twW m t * (J m t - (k + c m * d)) - (twW m 0 - twW m t) * (c m * d) by ring]
    refine (abs_sub _ _).trans ?_
    rw [abs_mul, abs_mul, abs_of_nonneg (tw_mono m t).1]
    exact add_le_add (mul_le_mul_of_nonneg_left hjr (tw_mono m t).1)
      (mul_le_mul_of_nonneg_left hjC (abs_nonneg _))
  · simp only [Pi.add_apply, integral_add h1 h2, integral_mul_const]
    exact add_le_add (mul_le_of_le_one_left hr (tw_weight_le t))
      (mul_le_mul_of_nonneg_right (tw_loss ht) hC)

private theorem tw_contact (hp : SampleKernel P) (hj : LocalJets P B) :
    ∃ c : ℝ, ∀ t ∈ Icc (0 : ℝ) 1, |lag P t - 16*twF t - c*t^2| ≤ 572*t^4 := by
  obtain ⟨c, hc, hjc⟩ := hj.poleJet
  refine ⟨∫ m in half, twW m 0 * c m, fun t ht => ?_⟩
  have h := twContact_est hp ht hc 16 (t^2) (56*t^4) (86*t^2) (by positivity) (by positivity)
    (fun m hm => by
      obtain ⟨hb, he⟩ := hjc m hm
      refine ⟨he t (by rw [abs_of_nonneg ht.1]; exact ht.2), ?_⟩
      rw [abs_mul, abs_of_nonneg (sq_nonneg t)]
      exact mul_le_mul_of_nonneg_right hb (sq_nonneg t))
  exact h.trans_eq (by ring)

private theorem tw_log_jet (hb : SampleKernel B) (hj : LocalJets P B)
    (ht : t ∈ Icc (0 : ℝ) 1) : |lag B t| ≤ 1 ∧ |lag B t - lag B 0| ≤ 7*t^2 := by
  have hjet (m : ℝ) (hm : m ∈ half) := hj.logJet m hm t (by rw [abs_of_nonneg ht.1]; exact ht.2)
  constructor
  · change |∫ m in half, twW m t * B m t| ≤ 1
    rw [← Real.norm_eq_abs]
    refine (norm_integral_le_of_norm_le (twContact_int t) ?_).trans (tw_weight_le t)
    filter_upwards [ae_restrict_mem (show MeasurableSet half from measurableSet_Icc)] with m hm
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (tw_mono m t).1]
    exact mul_le_of_le_one_right (tw_mono m t).1 (hjet m hm).1
  · have hc : Continuous (fun m => B m 0) :=
      hb.regular.comp (continuous_id.prodMk continuous_const)
    have h := twContact_est hb ht hc.continuousOn 0 1 (t^2) 1 (sq_nonneg t) zero_le_one
      (fun m hm => by
        simp only [mul_one, zero_add]
        exact ⟨(hjet m hm).2, (hj.logJet m hm 0 (by norm_num)).1⟩)
    simp only [zero_mul, sub_zero, mul_one] at h
    exact h.trans_eq (by ring)

end

section
variable {P B : Kernel}

private theorem tw_fd_small : ∀ᶠ t : ℝ in 𝓝[>] 0, 0 < t ∧ t < 1/2 :=
  inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds (by norm_num)))

private theorem tw_flat_limit : Tendsto (twFD twF) (𝓝[>] (0 : ℝ)) (𝓝 21) := by
  let f : ℝ → ℝ := fun t => 21 - 49*t + 62*t^3 - 127/3*t^5
  have hf : Continuous f := by unfold f; fun_prop
  have h0 : f 0 = 21 := by norm_num [f]
  have hlim : Tendsto f (𝓝[>] (0 : ℝ)) (𝓝 21) := h0 ▸ hf.continuousWithinAt
  apply hlim.congr'
  filter_upwards [tw_fd_small] with t ⟨ht, hu⟩
  unfold twFD f
  rw [tw_exact (show 2*t ∈ Icc (0:ℝ) 1 from ⟨by linarith, by linarith⟩),
    tw_exact (show t ∈ Icc (0:ℝ) 1 from ⟨ht.le, by linarith⟩),
    tw_exact (show (0:ℝ) ∈ Icc 0 1 by simp)]
  field_simp
  ring

private theorem tw_bound (hp : SampleKernel P) (hj : LocalJets P B) {L : ℝ}
    (hl : Tendsto (twFD (lag P)) (𝓝[>] (0 : ℝ)) (𝓝 L)) : L ≤ 1290 := by
  obtain ⟨c, hc⟩ := tw_contact hp hj
  have hb : L - 16*21 ≤ 572*20/12 := by
    apply le_of_tendsto (hl.sub (tw_flat_limit.const_mul 16))
    filter_upwards [tw_fd_small] with t ⟨ht, hu⟩
    have h2 := (abs_le.mp (hc (2*t) ⟨by linarith, by linarith⟩)).2
    have h1 := (abs_le.mp (hc t ⟨ht.le, by linarith⟩)).1
    have h0 := (abs_le.mp (hc 0 (by simp))).2
    change twFD (lag P) t - 16 * twFD twF t ≤ _
    unfold twFD
    rw [← mul_div_assoc, ← sub_div, div_le_iff₀ (by positivity)]
    linarith only [h2, h1, h0]
  linarith

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_mode_int (hi : Integrable (𝓕 (twLag J))) : Integrable (mode J) := by
  exact hi.re

private theorem tw_inversion (hj : SampleKernel J) (hi : Integrable (𝓕 (twLag J))) (t : ℝ) :
    lag J t = 2 * ∫ ν in Ioi (0 : ℝ), Real.cos (2*π*ν*t) * mode J ν := by
  have hlag : Continuous (twLag J) := Complex.continuous_ofReal.comp (tw_lag_cont hj)
  have heven : (fun x => twLag J (-x)) = twLag J := by
    funext x
    simp only [twLag, tw_lag_even hj x]
  have hsym (ν : ℝ) : 𝓕 (twLag J) (-ν) = 𝓕 (twLag J) ν := by
    rw [← Real.fourierInv_eq_fourier_neg, Real.fourierInv_eq_fourier_comp_neg, heven]
  let F : ℝ → ℂ := fun ν => Complex.exp (↑(2 * π * (ν * t)) * Complex.I) * 𝓕 (twLag J) ν
  have hF : Integrable F := by
    apply hi.bdd_mul (c := 1)
    · exact (by fun_prop : Continuous (fun ν : ℝ => Complex.exp
        (↑(2 * π * (ν * t)) * Complex.I))).aestronglyMeasurable
    · exact Eventually.of_forall (fun ν => (Complex.norm_exp_ofReal_mul_I _).le)
  have ht : twLag J t = ∫ ν, F ν := by
    have h := congrFun (hlag.fourierInv_fourier_eq (tw_lag_int hj) hi) t
    simpa only [Real.fourierInv_eq', Real.inner_apply, smul_eq_mul] using h.symm
  have hs : (∫ ν, F ν) = ∫ ν in Ioi (0 : ℝ), F ν + F (-ν) := by
    rw [integral_add hF.restrict hF.comp_neg.restrict, integral_comp_neg_Ioi, neg_zero,
      ← compl_Ioi, integral_add_compl measurableSet_Ioi hF]
  have hreal : lag J t = ∫ ν in Ioi (0 : ℝ), (F ν + F (-ν)).re := by
    have ha := (hF.restrict (s := Ioi (0 : ℝ))).add hF.comp_neg.restrict
    exact (congrArg Complex.re (ht.trans hs)).trans (integral_re ha).symm
  rw [hreal, ← integral_const_mul]
  apply setIntegral_congr_fun measurableSet_Ioi
  intro ν _
  change (F ν + F (-ν)).re = 2 * (Real.cos (2*π*ν*t) * (𝓕 (twLag J) ν).re)
  simp only [F, hsym, neg_mul, mul_neg, Complex.add_re, Complex.mul_re,
    Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im, Real.cos_neg, Real.sin_neg,
    ← mul_assoc]
  ring

private theorem tw_diagonal (hj : SampleKernel J) (hi : Integrable (𝓕 (twLag J))) :
    twMass (mode J) = lag J 0 := by
  simpa only [twMass, mul_zero, Real.cos_zero, one_mul] using (tw_inversion hj hi 0).symm

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_pole_slice (w c : ℝ) (hw : 0 < w) :
    (∫ ν in Ioi (0 : ℝ), (Iio w).indicator (fun x => (w-x)^3*c) ν) = w^4*c/4 := by
  rw [setIntegral_indicator measurableSet_Iio, Ioi_inter_Iio, integral_mul_const,
    ← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le hw.le,
    intervalIntegral.integral_comp_sub_left (fun x => x^3) w, sub_self, sub_zero, integral_pow]
  norm_num
  ring

private theorem tw_pole_mass (hi : Integrable (𝓕 (twLag P)))
    (hf : Integrable (fun ν : ℝ => ν^4 * mode P ν)) :
    IntegrableOn (pole P) (Ioi 0) ∧
      twMass (pole P) = (2*π)^4 / 12 * ∫ ν in Ioi (0 : ℝ), ν^4 * mode P ν := by
  let μ := volume.restrict (Ioi (0 : ℝ))
  let k := fun ν w : ℝ => if ν < w then (w-ν)^3 * mode P w else 0
  have hm : Integrable (mode P) μ := (show Integrable (mode P) volume from hi.re).integrableOn
  have hk : AEStronglyMeasurable (Function.uncurry k) (μ.prod μ) := by
    have hp : Continuous (fun p : ℝ × ℝ => (p.2-p.1)^3) := by fun_prop
    exact (hp.aestronglyMeasurable.mul hm.aestronglyMeasurable.comp_snd).indicator
      (measurableSet_lt measurable_fst measurable_snd)
  have habs : Integrable (Function.uncurry k) (μ.prod μ) := by
    rw [integrable_prod_iff' hk]
    constructor
    · filter_upwards [ae_restrict_mem measurableSet_Ioi] with w hw
      change Integrable ((Iio w).indicator (fun x => (w-x)^3 * mode P w)) μ
      rw [integrable_indicator_iff measurableSet_Iio]
      unfold IntegrableOn μ
      rw [Measure.restrict_restrict measurableSet_Iio, Iio_inter_Ioi]
      exact (show Continuous (fun x : ℝ => (w-x)^3 * mode P w) by fun_prop).integrableOn_Icc.mono_set
        Ioo_subset_Icc_self
    · refine (hf.norm.div_const 4).integrableOn.congr ?_
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with w hw
      have he : (fun ν => ‖k ν w‖) = (Iio w).indicator (fun x => (w-x)^3 * |mode P w|) := by
        funext ν
        by_cases h : ν < w
        · simp [k, h, abs_of_pos (sub_pos.mpr h)]
        · simp [k, h]
      change ‖w^4 * mode P w‖ / 4 = ∫ ν in Ioi (0 : ℝ), ‖k ν w‖
      rw [he, tw_pole_slice w _ hw, Real.norm_eq_abs, abs_mul, abs_of_nonneg (by positivity : 0 ≤ w^4)]
  have hs : pole P =ᵐ[μ] (fun ν => (2*π)^4/6 * ∫ w, k ν w ∂μ) := by
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with ν hν
    change pole P ν = (2*π)^4/6 *
      ∫ w in Ioi (0 : ℝ), (Ioi ν).indicator (fun x => (x-ν)^3 * mode P x) w
    rw [setIntegral_indicator measurableSet_Ioi, Ioi_inter_Ioi, max_eq_right (le_of_lt hν)]
    rfl
  refine ⟨(habs.integral_prod_left.const_mul _).congr hs.symm, ?_⟩
  have hw : (fun w => ∫ ν, k ν w ∂μ) =ᵐ[μ] (fun w => w^4 * mode P w / 4) := by
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with w hw
    exact tw_pole_slice w (mode P w) hw
  rw [twMass, integral_congr_ae hs, integral_const_mul, integral_integral_swap habs,
    integral_congr_ae hw, integral_div]
  unfold μ
  ring

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_fd_integral (hp : SampleKernel P) (hi : Integrable (𝓕 (twLag P)))
    (ht : 0 < t) : twFD (lag P) t = ∫ ν in Ioi (0 : ℝ), twMult t ν * mode P ν := by
  let f := fun s ν : ℝ => Real.cos (2*π*ν*s) * mode P ν
  have hint (s : ℝ) : IntegrableOn (f s) (Ioi 0) := by
    apply Integrable.integrableOn
    apply (tw_mode_int hi).bdd_mul (c := 1)
    · exact (by fun_prop : Continuous (fun ν : ℝ => Real.cos (2*π*ν*s))).aestronglyMeasurable
    · exact Eventually.of_forall (fun ν => by rw [Real.norm_eq_abs]; exact Real.abs_cos_le_one _)
  have he (s : ℝ) : lag P s = 2 * ∫ ν in Ioi (0 : ℝ), f s ν := tw_inversion hp hi s
  have hsub : IntegrableOn (fun ν => 2 * f (2*t) ν - 4*2 * f t ν) (Ioi 0) :=
    ((hint (2*t)).const_mul 2).sub ((hint t).const_mul (4*2))
  rw [twFD, he, he, he, ← mul_assoc 4, ← mul_assoc 3,
    ← integral_const_mul, ← integral_const_mul, ← integral_const_mul,
    ← integral_sub ((hint _).const_mul _) ((hint _).const_mul _),
    ← integral_add hsub ((hint _).const_mul _),
    ← integral_div]
  apply setIntegral_congr_fun measurableSet_Ioi
  intro ν _
  have hc (x : ℝ) : Real.cos (2*x) = 1 - 2 * Real.sin x ^ 2 := by
    rw [Real.cos_two_mul, Real.sin_sq]
    ring
  simp only [f, twMult, mul_zero, Real.cos_zero, one_mul]
  rw [show 2*π*ν*(2*t) = 2*(2*(π*ν*t)) by ring, show 2*π*ν*t = 2*(π*ν*t) by ring,
    Real.cos_two_mul, hc]
  field_simp [ht.ne']
  ring

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_mult_limit (hf : Integrable (fun ν : ℝ => ν^4 * mode P ν)) :
    Tendsto (fun t => ∫ ν in Ioi (0 : ℝ), twMult t ν * mode P ν) (𝓝[>] (0 : ℝ))
      (𝓝 ((2*π)^4 / 12 * ∫ ν in Ioi (0 : ℝ), ν^4 * mode P ν)) := by
  let G := fun ν : ℝ => (2*π)^4 / 12 * (ν^4 * mode P ν)
  have hG : Integrable G := hf.const_mul _
  rw [← integral_const_mul]
  have hlim : Tendsto (fun t : ℝ => ∫ ν in Ioi (0 : ℝ),
      Real.sinc (π * ν * t)^4 * G ν) (𝓝[>] 0) (𝓝 (∫ ν in Ioi (0 : ℝ), G ν)) := by
    refine tendsto_integral_filter_of_dominated_convergence (fun ν => ‖G ν‖) ?_ ?_
      hG.norm.integrableOn ?_
    · refine Eventually.of_forall fun t => ?_
      have hc : Continuous (fun ν : ℝ => Real.sinc (π * ν * t)^4) := by fun_prop
      exact hc.aestronglyMeasurable.mul hG.aestronglyMeasurable.restrict
    · refine Eventually.of_forall fun t => Eventually.of_forall fun ν => ?_
      rw [norm_mul, norm_pow, Real.norm_eq_abs]
      exact mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ (abs_nonneg _) (Real.abs_sinc_le_one _))
    · refine Eventually.of_forall fun ν => ?_
      have hc : Continuous (fun t : ℝ => Real.sinc (π * ν * t)^4 * G ν) := by fun_prop
      simpa using (hc.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
  apply hlim.congr'
  filter_upwards [self_mem_nhdsWithin] with t ht
  apply setIntegral_congr_fun measurableSet_Ioi
  intro ν hν
  have ht' : 0 < t := ht
  have hν' : 0 < ν := hν
  dsimp only
  rw [Real.sinc_of_ne_zero (show π * ν * t ≠ 0 by positivity)]
  unfold twMult G
  field_simp
  ring

private theorem tw_pole_bound (hp : SampleKernel P) (hj : LocalJets P B)
    (hi : Integrable (𝓕 (twLag P))) (hf : Integrable (fun ν : ℝ => ν^4 * mode P ν)) :
    IntegrableOn (pole P) (Ioi 0) ∧ twMass (pole P) ≤ 1290 := by
  obtain ⟨hInt, he⟩ := tw_pole_mass hi hf
  refine ⟨hInt, he.symm ▸ ?_⟩
  apply tw_bound hp hj
  apply (tw_mult_limit hf).congr'
  filter_upwards [self_mem_nhdsWithin] with t ht using (tw_fd_integral hp hi ht).symm

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_damp_int (he : 0 < ε) : IntegrableOn (twDamp ε) (Ioi 0) := by
  exact integrableOn_exp_mul_Ioi (a := -2 * π * ε)
    (mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (by norm_num) Real.pi_pos) he) 0

private theorem tw_laplace (he : 0 < ε) (t : ℝ) :
    (∫ ν in Ioi (0 : ℝ), twDamp ε ν * Real.cos (2*π*ν*t)) = twPoisson ε t / (2*π) ∧
    (∫ ν in Ioi (0 : ℝ), twDamp ε ν * Real.sin (2*π*ν*t)) = twConj ε t / (2*π) := by
  let z : ℂ := ⟨-2 * π * ε, 2 * π * t⟩
  have hz : z.re < 0 := mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (by norm_num) Real.pi_pos) he
  have hi := integrableOn_exp_mul_complex_Ioi hz 0
  have hI : (∫ ν in Ioi (0 : ℝ), Complex.exp (z * ν)) = -z⁻¹ := by
    rw [integral_exp_mul_complex_Ioi hz]
    simp [div_eq_mul_inv]
  have hr := Complex.reCLM.integral_comp_comm hi
  have hm := Complex.imCLM.integral_comp_comm hi
  rw [hI] at hr hm
  have hre (ν : ℝ) : (z * ν).re = -2 * π * ε * ν := by
    rw [mul_comm, Complex.re_ofReal_mul, mul_comm]
  have him (ν : ℝ) : (z * ν).im = 2 * π * ν * t := by
    rw [mul_comm, Complex.im_ofReal_mul]
    change ν * (2 * π * t) = _
    ring
  simp only [Complex.reCLM_apply, Complex.exp_re, hre, him, Complex.neg_re, Complex.inv_re] at hr
  simp only [Complex.imCLM_apply, Complex.exp_im, hre, him, Complex.neg_im, Complex.inv_im] at hm
  have hs : Complex.normSq z = (2 * π)^2 * (ε^2 + t^2) := by
    rw [Complex.normSq_apply]
    dsimp [z]
    ring
  unfold twDamp twPoisson twConj
  rw [hr, hm, hs]
  dsimp [z]
  constructor <;> field_simp

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_osc_swap {F trig : ℝ → ℝ} (he : 0 < ε)
    (hf : IntegrableOn F (Ioo 0 1)) (ht : Continuous trig) (hb : ∀ x, |trig x| ≤ 1) :
    IntegrableOn (fun ν => twDamp ε ν * twOsc trig F ν) (Ioi 0) ∧
    (∫ ν in Ioi (0 : ℝ), twDamp ε ν * twOsc trig F ν) =
      ∫ t in Ioo (0 : ℝ) 1, F t * (∫ ν in Ioi (0 : ℝ), twDamp ε ν * trig (2*π*ν*t)) := by
  let G (ν t : ℝ) := twDamp ε ν * F t * trig (2*π*ν*t)
  have hG : Integrable (Function.uncurry G)
      ((volume.restrict (Ioi (0 : ℝ))).prod (volume.restrict (Ioo (0 : ℝ) 1))) := by
    have hc : Continuous (fun z : ℝ × ℝ => trig (2 * π * z.1 * z.2)) := by fun_prop
    exact (Integrable.mul_prod (tw_damp_int he) hf).mul_bdd hc.aestronglyMeasurable
      (c := 1) (Eventually.of_forall fun z => (Real.norm_eq_abs _).trans_le (hb _))
  have hleft (ν : ℝ) : (∫ t in Ioo (0 : ℝ) 1, G ν t) = twDamp ε ν * twOsc trig F ν := by
    unfold G twOsc
    simp_rw [mul_assoc (twDamp ε ν)]
    rw [integral_const_mul]
  constructor
  · simpa only [IntegrableOn, Function.uncurry_apply_pair, hleft] using hG.integral_prod_left
  · simp_rw [← hleft]
    rw [integral_integral_swap hG]
    apply integral_congr_ae
    filter_upwards with t
    unfold G
    simp_rw [mul_comm (twDamp ε _) (F t), mul_assoc (F t)]
    rw [integral_const_mul]

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_kernel_int (he : 0 < ε) :
    IntegrableOn (twPoisson ε) (Ioo 0 1) ∧ IntegrableOn (twConj ε) (Ioo 0 1) ∧
    IntegrableOn (fun t => twPoisson ε t * Real.log t) (Ioo (0 : ℝ) 1) ∧
    IntegrableOn (twCore ε) (Ioo 0 1) := by
  have hd (t : ℝ) : ε^2 + t^2 ≠ 0 := by positivity
  have hp : Continuous (twPoisson ε) := continuous_const.div
    (continuous_const.add (continuous_id.pow 2)) hd
  have hc : Continuous (twConj ε) := continuous_id.div
    (continuous_const.add (continuous_id.pow 2)) hd
  have hj := hc.integrableOn_Icc (a := 0) (b := 1) (μ := volume)
  have hl : IntegrableOn (fun t => twPoisson ε t * Real.log t) (Ioo (0 : ℝ) 1) :=
    (intervalIntegral.intervalIntegrable_log'.continuousOn_mul hp.continuousOn).1.mono_set
      Ioo_subset_Ioc_self
  refine ⟨hp.integrableOn_Icc.mono_set Ioo_subset_Icc_self, hj.mono_set Ioo_subset_Icc_self,
    hl, ?_⟩
  unfold twCore
  simp_rw [mul_assoc]
  exact (Integrable.const_mul hl (2/π)).add (hj.mono_set Ioo_subset_Icc_self)

private theorem tw_log_int {F : ℝ → ℝ} (hf : Continuous F) (hy : 0 < y) :
    IntegrableOn (fun t => F t * Real.log (t*y)) (Ioo (0 : ℝ) 1) := by
  have h : IntervalIntegrable (fun t => Real.log t + Real.log y) volume 0 1 :=
    intervalIntegral.intervalIntegrable_log'.add intervalIntegrable_const
  apply ((h.continuousOn_mul hf.continuousOn).1.mono_set Ioo_subset_Ioc_self).congr_fun _
    measurableSet_Ioo
  intro t ht
  simp only [Real.log_mul ht.1.ne' hy.ne']

end

section
variable {ε y : ℝ} {B : Kernel}

private theorem tw_log_identity (hb : SampleKernel B) (hy : 0 < y) (he : 0 < ε) :
    IntegrableOn (fun ν => twDamp ε ν * logMode B y ν) (Ioi 0) ∧
    twAbel ε (logMode B y) =
      2 * (∫ t in Ioo (0 : ℝ) 1, lag B t * twCore ε t) +
      4 / π * Real.log y * (∫ t in Ioo (0 : ℝ) 1, lag B t * twPoisson ε t) := by
  have hB := tw_lag_cont hb
  have hi : IntegrableOn (lag B) (Ioo 0 1) :=
    hB.continuousOn.integrableOn_Icc.mono_set Ioo_subset_Icc_self
  let F := fun t => lag B t * Real.log (t*y)
  have hf : IntegrableOn F (Ioo 0 1) := tw_log_int hB hy
  obtain ⟨hc, hcos⟩ := tw_osc_swap he hf Real.continuous_cos Real.abs_cos_le_one
  obtain ⟨hs, hsin⟩ := tw_osc_swap he hi Real.continuous_sin Real.abs_sin_le_one
  have split : (fun ν => twDamp ε ν * logMode B y ν) = fun ν =>
      4 * (twDamp ε ν * twOsc Real.cos F ν) + 2 * π * (twDamp ε ν * twOsc Real.sin (lag B) ν) := by
    funext ν
    have hfc := hf.mul_continuousOn_of_subset
      (show ContinuousOn (fun t => Real.cos (2*π*ν*t)) (Icc 0 1) by fun_prop)
      measurableSet_Ioo isCompact_Icc Ioo_subset_Icc_self
    have hfs := hi.mul_continuousOn_of_subset
      (show ContinuousOn (fun t => Real.sin (2*π*ν*t)) (Icc 0 1) by fun_prop)
      measurableSet_Ioo isCompact_Icc Ioo_subset_Icc_self
    unfold logMode twOsc
    have h : (fun t => lag B t * (2 * Real.log (t*y) * Real.cos (2*π*ν*t) + π * Real.sin (2*π*ν*t))) =
        fun t => 2 * (F t * Real.cos (2*π*ν*t)) + π * (lag B t * Real.sin (2*π*ν*t)) := by
      funext t; unfold F; ring
    rw [h, integral_add (hfc.const_mul 2) (hfs.const_mul π), integral_const_mul, integral_const_mul]
    ring
  unfold twAbel twMass
  rw [split]
  refine ⟨(hc.const_mul 4).add (hs.const_mul (2*π)), ?_⟩
  rw [integral_add (hc.const_mul 4) (hs.const_mul (2*π)), integral_const_mul, integral_const_mul,
    hcos, hsin, mul_add, ← mul_assoc, ← mul_assoc]
  have hmul {g : ℝ → ℝ} (hg : IntegrableOn g (Ioo 0 1)) :=
    hg.continuousOn_mul_of_subset hB.continuousOn isCompact_Icc measurableSet_Ioo Ioo_subset_Icc_self
  obtain ⟨hp, hj, _, hk⟩ := tw_kernel_int he
  have hpo : Continuous (twPoisson ε) := by
    unfold twPoisson
    exact continuous_const.div (by fun_prop) (fun t => by positivity)
  have hcp := hf.mul_continuousOn_of_subset
    (show ContinuousOn (fun t => twPoisson ε t / (2*π)) (Icc 0 1) by fun_prop)
    measurableSet_Ioo isCompact_Icc Ioo_subset_Icc_self
  have hsj := hmul (g := fun t => twConj ε t / (2*π)) (hj.div_const (2*π))
  simp_rw [(fun t => (tw_laplace he t).1), (fun t => (tw_laplace he t).2)]
  rw [← integral_const_mul, ← integral_const_mul, ← integral_const_mul, ← integral_const_mul,
    ← integral_add (Integrable.const_mul (hmul hk) 2) (Integrable.const_mul (hmul hp) (4/π*Real.log y))]
  rw [← integral_add (hcp.const_mul (2*4)) (hsj.const_mul (2*(2*π)))]
  apply setIntegral_congr_fun measurableSet_Ioo
  intro t ht
  dsimp only [F, twCore]
  rw [Real.log_mul ht.1.ne' hy.ne']
  field_simp [Real.pi_ne_zero]
  ring

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_poisson_mass (he : 0 < ε) :
    (∫ t in Ioo (0 : ℝ) 1, twPoisson ε t) = π/2 - Real.arctan ε := by
  have hc : Continuous (twPoisson ε) :=
    continuous_const.div (continuous_const.add (continuous_id.pow 2))
      (fun t => show ε^2 + t^2 ≠ 0 by positivity)
  rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le zero_le_one,
    intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun t => Real.arctan (t / ε)) _ (hc.intervalIntegrable _ _)]
  · simp [Real.arctan_inv_of_pos he]
  · intro t _
    convert ((hasDerivAt_id' t).div_const ε).arctan using 1
    unfold twPoisson
    field_simp

private theorem tw_conj_mass (he : 0 < ε) :
    (∫ t in Ioo (0 : ℝ) 1, twConj ε t) = Real.log (1+ε^2)/2 - Real.log ε := by
  have hc : Continuous (twConj ε) :=
    continuous_id.div (continuous_const.add (continuous_id.pow 2))
      (fun t => show ε^2 + t^2 ≠ 0 by positivity)
  rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le zero_le_one,
    intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun t => Real.log (ε^2 + t^2) / 2) _ (hc.intervalIntegrable _ _)]
  · simp only [one_pow, zero_pow (by decide : 2 ≠ 0), add_zero, Real.log_pow, add_comm (ε^2) 1]
    norm_num
  · intro t _
    convert ((((hasDerivAt_id' t).pow 2).const_add (ε^2)).log
      (show ε^2 + t^2 ≠ 0 by positivity)).div_const 2 using 1
    norm_num [twConj]
    ring

end

section
variable {ε : ℝ}

private theorem tw_log_scale (he : 0 < ε) (he' : ε ≤ 1) :
    |∫ t in Ioo (0 : ℝ) 1, twPoisson ε t * Real.log (t/ε)| ≤ 2 := by
  have hp : Continuous (twPoisson ε) := by
    unfold twPoisson
    exact continuous_const.div (by fun_prop) (fun t => by positivity)
  have hp₀ (t : ℝ) : 0 ≤ twPoisson ε t := by unfold twPoisson; positivity
  have hsmall : (∫ t in (0 : ℝ)..ε, Real.log (t/ε)) = -ε := by
    rw [intervalIntegral.integral_comp_div Real.log he.ne', zero_div, div_self he.ne',
      integral_log_from_zero, Real.log_one, smul_eq_mul]
    ring
  have hs : IntervalIntegrable (fun t => Real.log (t/ε)) volume 0 ε := by
    by_contra h
    rw [intervalIntegral.integral_undef h] at hsmall
    exact he.ne' (by linarith)
  have ht (t : ℝ) (h : t ∈ uIcc ε 1) : 0 < t := by
    rw [uIcc_of_le he'] at h
    exact he.trans_le h.1
  have hl : ContinuousOn (fun t => Real.log (t/ε)) (uIcc ε 1) :=
    (continuousOn_id.div_const ε).log (fun t h => (div_pos (ht t h) he).ne')
  let g (t : ℝ) := ε / t^2 * Real.log (t/ε)
  have hg : IntervalIntegrable g volume ε 1 :=
    ((continuousOn_const.div (continuousOn_id.pow 2)
      (fun t h => (sq_pos_of_pos (ht t h)).ne')).mul hl).intervalIntegrable
  have hlarge : (∫ t in ε..1, g t) ≤ 1 := by
    let F (t : ℝ) := -ε * (Real.log (t/ε) + 1) / t
    have hd (t : ℝ) (h : t ∈ uIcc ε 1) : HasDerivAt F (g t) t := by
      have h₀ := ht t h
      have hdlog := ((hasDerivAt_id' t).div_const ε).log (div_pos h₀ he).ne'
      convert ((hdlog.add_const 1).const_mul (-ε)).div (hasDerivAt_id' t) h₀.ne' using 1
      dsimp [g]
      field_simp
      ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd hg]
    dsimp [F]
    rw [div_self he.ne', Real.log_one, zero_add, mul_one, neg_div, div_self he.ne', div_one]
    have hn := Real.log_nonneg ((one_le_div he).mpr he')
    nlinarith
  rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le zero_le_one, ← Real.norm_eq_abs]
  refine (intervalIntegral.norm_integral_le_integral_norm zero_le_one).trans ?_
  simp only [Real.norm_eq_abs]
  have hi := (hs.continuousOn_mul hp.continuousOn).abs
  have hj := (hl.intervalIntegrable (μ := volume) |>.continuousOn_mul hp.continuousOn).abs
  rw [← intervalIntegral.integral_add_adjacent_intervals hi hj, show (2 : ℝ) = 1 + 1 by norm_num]
  apply add_le_add
  · refine (intervalIntegral.integral_mono_on_of_le_Ioo he.le hi
      (hs.const_mul (-ε⁻¹)) ?_).trans ?_
    · intro t h
      have hn := Real.log_nonpos (div_pos h.1 he).le (div_le_one_of_le₀ h.2.le he.le)
      rw [abs_mul, abs_of_nonneg (hp₀ t), abs_of_nonpos hn, neg_mul, ← mul_neg]
      apply mul_le_mul_of_nonneg_right _ (neg_nonneg.mpr hn)
      exact (div_le_div_of_nonneg_left he.le (sq_pos_of_pos he)
        (le_add_of_nonneg_right (sq_nonneg t))).trans_eq (by field_simp)
    · rw [intervalIntegral.integral_const_mul, hsmall]
      exact le_of_eq (by field_simp)
  · refine (intervalIntegral.integral_mono_on he' hj hg ?_).trans hlarge
    intro t h
    have hn := Real.log_nonneg ((one_le_div he).mpr h.1)
    rw [abs_mul, abs_of_nonneg (hp₀ t), abs_of_nonneg hn]
    exact mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_left he.le
      (sq_pos_of_pos (he.trans_le h.1)) (le_add_of_nonneg_left (sq_nonneg ε))) hn

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_core_mass (he : 0 < ε) (he' : ε ≤ 1) :
    |∫ t in Ioo (0 : ℝ) 1, twCore ε t| ≤ 4 := by
  obtain ⟨hp, hc, hl, _⟩ := tw_kernel_int he
  let L := ∫ t in Ioo (0 : ℝ) 1, twPoisson ε t * Real.log (t/ε)
  have hL : L = (∫ t in Ioo (0 : ℝ) 1, twPoisson ε t * Real.log t) -
      (π/2 - Real.arctan ε) * Real.log ε := by
    rw [← tw_poisson_mass he, ← integral_mul_const, ← integral_sub hl (hp.mul_const _)]
    apply setIntegral_congr_fun measurableSet_Ioo
    intro t ht
    simp only [Real.log_div ht.1.ne' he.ne', mul_sub]
  have hmass : (∫ t in Ioo (0 : ℝ) 1, twCore ε t) =
      2 / π * (L - Real.arctan ε * Real.log ε) + Real.log (1+ε^2)/2 := by
    simp only [twCore, mul_assoc]
    rw [integral_add (hl.const_mul _) hc, integral_const_mul, tw_conj_mass he, hL]
    field_simp
    ring
  have hlog : |Real.arctan ε * Real.log ε| ≤ 1 := by
    rw [abs_mul, abs_of_nonneg (Real.arctan_nonneg.mpr he.le),
      abs_of_nonpos (Real.log_nonpos he.le he')]
    refine (mul_le_mul_of_nonneg_right (Real.arctan_le_self he.le)
      (neg_nonneg.mpr (Real.log_nonpos he.le he'))).trans ?_
    rw [← Real.log_inv]
    apply (mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos (inv_pos.mpr he)) he.le).trans
    rw [mul_sub, mul_inv_cancel₀ he.ne', mul_one]
    linarith
  have hscale : |L - Real.arctan ε * Real.log ε| ≤ 3 := by
    have h : |L| ≤ 2 := tw_log_scale he he'
    exact (abs_sub _ _).trans (by linarith)
  have hrest : |Real.log (1+ε^2)/2| ≤ 1 := by
    rw [abs_of_nonneg (div_nonneg (Real.log_nonneg (by linarith [sq_nonneg ε])) (by norm_num))]
    nlinarith [Real.log_le_sub_one_of_pos (show 0 < 1+ε^2 by positivity)]
  rw [hmass]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_of_nonneg (show 0 ≤ 2 / π by positivity)]
  have hpi : 2 / π ≤ 1 := (div_le_iff₀ Real.pi_pos).mpr (by linarith [Real.pi_gt_three])
  linarith [mul_le_of_le_one_left (abs_nonneg (L - Real.arctan ε * Real.log ε)) hpi]

end

section
variable {t ε : ℝ}

-- The quadratic jet absorbs even the logarithmic singularity pointwise.
private theorem tw_remainder_core (he : 0 < ε) (ht : t ∈ Ioo (0 : ℝ) 1) :
    t^2 * |twCore ε t| ≤ 2 := by
  have ht0 := ht.1
  have hp : 0 ≤ twPoisson ε t := by unfold twPoisson; positivity
  have hc : 0 ≤ twConj ε t := by unfold twConj; positivity
  have hpt : t^2 * twPoisson ε t ≤ t := by
    rw [twPoisson, ← mul_div_assoc, div_le_iff₀ (by positivity)]
    rw [show t^2 * ε = t * (ε * t) by ring]
    exact mul_le_mul_of_nonneg_left (by nlinarith [sq_nonneg (ε - t)]) ht0.le
  have hct : t^2 * twConj ε t ≤ t := by
    rw [twConj, ← mul_div_assoc, div_le_iff₀ (by positivity), mul_comm (t^2)]
    exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (sq_nonneg ε)) ht0.le
  have hlog : t * |Real.log t| ≤ 1 := by
    rw [abs_of_nonpos (Real.log_nonpos ht0.le ht.2.le), ← Real.log_inv]
    calc
      _ ≤ t * t⁻¹ := mul_le_mul_of_nonneg_left
        ((Real.log_le_sub_one_of_pos (inv_pos.mpr ht0)).trans (sub_le_self _ zero_le_one)) ht0.le
      _ = 1 := mul_inv_cancel₀ ht0.ne'
  unfold twCore
  calc
    _ ≤ t^2 * (|2 / π * twPoisson ε t * Real.log t| + |twConj ε t|) :=
      mul_le_mul_of_nonneg_left (abs_add_le _ _) (sq_nonneg _)
    _ = 2 / π * (t^2 * twPoisson ε t) * |Real.log t| + t^2 * twConj ε t := by
      rw [abs_mul, abs_of_nonneg hc, abs_of_nonneg (show 0 ≤ 2 / π * twPoisson ε t by positivity)]
      ring
    _ ≤ 1 * t * |Real.log t| + t := by
      have : 2 / π ≤ 1 := (div_le_one Real.pi_pos).mpr Real.two_le_pi
      gcongr
    _ ≤ 2 := by rw [one_mul]; linarith [ht.2]

-- This bound is uniform over all positive damping parameters.
private theorem tw_log_remainder {F : ℝ → ℝ} (hf : Continuous F)
    (hj : ∀ t ∈ Icc (0 : ℝ) 1, |F t| ≤ 1 ∧ |F t - F 0| ≤ 7*t^2)
    (he : 0 < ε) (he' : ε ≤ 1) :
    |(∫ t in Ioo (0 : ℝ) 1, F t * twCore ε t) - F 0 * (∫ t in Ioo (0 : ℝ) 1, twCore ε t)| ≤ 14 ∧
    |∫ t in Ioo (0 : ℝ) 1, F t * twPoisson ε t| ≤ π/2 := by
  obtain ⟨hp, _, _, hc⟩ := tw_kernel_int he
  have hF : ∀ᵐ t ∂volume.restrict (Ioo (0 : ℝ) 1), ‖F t‖ ≤ 1 := by
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with t ht
    exact (hj t (Ioo_subset_Icc_self ht)).1
  have hFc := Integrable.bdd_mul hc hf.aestronglyMeasurable hF
  have h0c := Integrable.const_mul hc (F 0)
  have hFp := Integrable.bdd_mul hp hf.aestronglyMeasurable hF
  constructor
  · rw [← integral_const_mul, ← integral_sub hFc h0c, ← Real.norm_eq_abs]
    refine (norm_setIntegral_le_of_norm_le_const (C := 14) (by simp) ?_).trans (by
      norm_num [Real.volume_real_Ioo])
    intro t ht
    rw [Real.norm_eq_abs, ← sub_mul, abs_mul]
    calc
      _ ≤ 7*t^2 * |twCore ε t| := mul_le_mul_of_nonneg_right
        (hj t (Ioo_subset_Icc_self ht)).2 (abs_nonneg _)
      _ ≤ 14 := by rw [mul_assoc]; linarith [tw_remainder_core he ht]
  · refine abs_integral_le_integral_abs.trans
      ((setIntegral_mono_on hFp.abs hp measurableSet_Ioo ?_).trans ?_)
    · intro t ht
      have hpos : 0 ≤ twPoisson ε t := by unfold twPoisson; positivity
      rw [abs_mul, abs_of_nonneg hpos]
      exact mul_le_of_le_one_left hpos (hj t (Ioo_subset_Icc_self ht)).1
    · rw [tw_poisson_mass he]
      exact sub_le_self _ (Real.arctan_nonneg.mpr he.le)

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_log_bound (hb : SampleKernel B) (hj : LocalJets P B) (hy : 0 < y)
    (he : 0 < ε) (he' : ε ≤ 1) :
    IntegrableOn (fun ν => twDamp ε ν * logMode B y ν) (Ioi 0) ∧
    twAbel ε (logMode B y) ≤ 36 + 2 * |Real.log y| := by
  obtain ⟨hi,heq⟩ := tw_log_identity hb hy he
  refine ⟨hi, ?_⟩
  rw [heq]
  obtain ⟨hr,hs⟩ := tw_log_remainder (tw_lag_cont hb) (fun _ ht => tw_log_jet hb hj ht) he he'
  have h₀ := (tw_log_jet hb hj (left_mem_Icc.mpr zero_le_one)).1
  have hcore : |lag B 0 * (∫ t in Ioo (0 : ℝ) 1, twCore ε t)| ≤ 4 := by
    rw [abs_mul]
    exact (mul_le_mul h₀ (tw_core_mass he he') (abs_nonneg _) zero_le_one).trans_eq (one_mul _)
  have hmain := (abs_le.mp hr).2
  have hscale : (4 / π) * Real.log y * (∫ t in Ioo (0 : ℝ) 1, lag B t * twPoisson ε t) ≤
      2 * |Real.log y| := by
    refine (le_abs_self _).trans ?_
    rw [abs_mul, abs_mul, abs_of_pos (show 0 < (4:ℝ) / π by positivity)]
    calc
      _ ≤ (4 / π) * |Real.log y| * (π/2) := mul_le_mul_of_nonneg_left hs (by positivity)
      _ = _ := by field_simp; ring
  linarith only [hmain,(abs_le.mp hcore).2,hscale]

end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_abel_bound (he : 0 < ε) :
    ∀ᵐ ν ∂volume.restrict (Ioi (0 : ℝ)), ‖twDamp ε ν‖ ≤ 1 := by
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with ν hν
  have : 0 < ν := hν
  rw [twDamp, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _), Real.exp_le_one_iff]
  exact mul_nonpos_of_nonpos_of_nonneg
    (mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg (by norm_num)
      Real.pi_pos.le) he.le) this.le

private theorem tw_abel_int {f : ℝ → ℝ} (hf : IntegrableOn f (Ioi 0)) (he : 0 < ε) :
    IntegrableOn (fun ν => twDamp ε ν * f ν) (Ioi 0) := by
  have hd : Continuous (twDamp ε) := by unfold twDamp; fun_prop
  exact Integrable.bdd_mul hf hd.aestronglyMeasurable (tw_abel_bound he)

private theorem tw_abel_limit {f : ℝ → ℝ} (hf : IntegrableOn f (Ioi 0)) :
    Tendsto (fun ε => twAbel ε f) (𝓝[>] (0 : ℝ)) (𝓝 (twMass f)) := by
  unfold twAbel twMass
  apply tendsto_const_nhds.mul
  apply tendsto_integral_filter_of_dominated_convergence (fun ν => ‖f ν‖)
  · filter_upwards [self_mem_nhdsWithin] with ε he
    exact (tw_abel_int hf he).aestronglyMeasurable
  · filter_upwards [self_mem_nhdsWithin] with ε he
    filter_upwards [tw_abel_bound he] with ν hν
    rw [norm_mul]
    exact mul_le_of_le_one_left (norm_nonneg _) hν
  · exact Integrable.norm hf
  · filter_upwards with ν
    have hc : Continuous (fun ε => twDamp ε ν * f ν) := by unfold twDamp; fun_prop
    simpa [twDamp] using hc.continuousWithinAt (x := 0) (s := Ioi 0) |>.tendsto


end

section
variable {a v q s t ε y ℓ ℓP : ℝ} {x spectrum S : ℝ → ℝ} {P B K J : Kernel}

private theorem tw_comparison (hc : TestedComparison P B K y spectrum) (hy : 0 < y) :
    -(1400 + 2 * |Real.log y|) ≤ lag K 0 := by
  have hk : IntegrableOn (mode K) (Ioi 0) := (tw_mode_int (J := K) hc.diffInt).integrableOn
  obtain ⟨hp, hmass⟩ := tw_pole_bound hc.poleKernel hc.jets hc.poleInt hc.fourth
  have h : -(36 + 2 * |Real.log y|) ≤ twMass (mode K) + twMass (pole P) := by
    apply ge_of_tendsto ((tw_abel_limit hk).add (tw_abel_limit hp))
    filter_upwards [eventually_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
      (ge_mem_nhds (show (0 : ℝ) < 1 by norm_num))] with ε he he'
    obtain ⟨hb, hlog⟩ := tw_log_bound hc.logKernel hc.jets hy he he'
    have hpos : 0 ≤ ∫ ν in Ioi (0 : ℝ),
        twDamp ε ν * mode K ν + twDamp ε ν * pole P ν + twDamp ε ν * logMode B y ν := by
      apply integral_nonneg_of_ae
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with ν hν
      have hn : 0 ≤ ν := le_of_lt hν
      change 0 ≤ _ + _ + _
      rw [← mul_add, ← mul_add, ← hc.split ν hn]
      exact mul_nonneg (Real.exp_pos _).le (hc.positive ν hn)
    have hki := tw_abel_int hk he
    have hpi := tw_abel_int hp he
    rw [integral_add (f := fun ν => twDamp ε ν * mode K ν + twDamp ε ν * pole P ν)
      (hki.add hpi) hb, integral_add hki hpi] at hpos
    unfold twAbel twMass at hlog ⊢
    linarith only [hpos, hlog]
  rw [tw_diagonal hc.difference hc.diffInt] at h
  linarith only [h, hmass]

end

section

private theorem tw_threshold {x : ℝ} (hx : 0 < x)
    (h : π * x^2 / (6 * 4000^4) ≤ 1400 + 2 * |Real.log (x/4000)|) : x < 10^9 := by
  by_contra! hx'
  have hlog : |Real.log (x/4000)| ≤ 36 + x/40000000 := by
    rw [abs_of_nonneg (Real.log_nonneg (by linarith : 1 ≤ x/4000)),
      show x/4000 = 10^4 * (x/40000000) by ring,
      Real.log_mul (by norm_num) (by positivity), Real.log_pow]
    norm_num
    linarith only [Real.log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 10),
      Real.log_le_sub_one_of_pos (by positivity : 0 < x/40000000)]
  have hpi := mul_le_mul_of_nonneg_right Real.pi_gt_three.le (sq_nonneg x)
  have hsq := mul_le_mul_of_nonneg_right hx' hx.le
  linarith only [h, hlog, hpi, hsq, hx']

end

theorem tanh_window_obstruction {a v ℓ ℓP : ℝ} (ha : 3 ≤ a) (hv : 1 ≤ v)
    (hmax : v ≤ Real.cosh a ^ 2) (hl : 0 < ℓ) (hp : 0 < ℓP)
    {x : ℝ → ℝ} (hx : Grazing a v x) {P B K : Kernel} {spectrum S : ℝ → ℝ}
    (hc : TestedComparison P B K (ℓ / (4000 * ℓP)) spectrum)
    (hs : ∀ s ∈ half, 0 ≤ S s)
    (hlaw : ∀ s ∈ half, axial (radial a v) (visit (shoulder a v) x s) / ℓ^2 / (8 * Real.pi * ℓP^2) =
      K s 0 / (8 * Real.pi^2 * (ℓ/4000)^4) + S s) :
    ℓ < 10^9 * ℓP := by
  have hlow := tw_comparison hc (by positivity)
  have hhigh := tw_mean hc.difference (tw_source hv hmax hl hp hx hs hlaw)
  have h := neg_le_neg_iff.mp (hlow.trans hhigh)
  rw [show ℓ / (4000 * ℓP) = ℓ / ℓP / 4000 by ring] at h
  exact (div_lt_iff₀ hp).mp (tw_threshold (div_pos hl hp) h)

end Warp
end
