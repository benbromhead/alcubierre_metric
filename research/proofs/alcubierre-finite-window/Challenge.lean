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

-- Spatial shift in physical coordinates, for a common dilation of space and time.
def dilate (b : Shift) (L : ℝ) : Shift := fun x => b (L⁻¹ • x)

def six (Y : E → Fin 3 → ℝ → ℝ) (p : E) : ℝ :=
  (∑ i, (Y p i 1 + Y p i (-1))) / 6

def meanSq (f G : E → ℝ) : ℝ := ∫ p, f p ^ 2 * G p

def scaledG (b : Shift) (L : ℝ) (p : E) : ℝ := six (nullRicci (dilate b L)) (L • p)

abbrev Source := E → E →ₗ[ℝ] E →ₗ[ℝ] ℝ

def sample (b : Shift) (L : ℝ) (T : Source) (p : E) (i : Fin 3) (r : ℝ) : ℝ :=
  let k := axis (dilate b L) (L • p) i r
  T (L • p) k k

-- A single window for all six equally weighted local null directions. The
-- straight correlation lines with tangent v are timelike on the convex patch;
-- coordinate time lines need not be timelike at a large shift.
def Window (b : Shift) (T : ℝ) (f : E → ℝ) (v : E) : Prop :=
  ContDiff ℝ ∞ f ∧ HasCompactSupport f ∧ (∀ p, 0 ≤ f p) ∧ (∫ p, f p ^ 2) = 1 ∧
  v 0 = 1 ∧ ∃ (x : E) (r : ℝ), 0 < r ∧ tsupport f ⊆ Metric.ball x r ∧
    ∀ p ∈ Metric.ball x r, p 0 ∈ Ioo 0 T ∧ g b p v v < 0 ∧ six (nullRicci b) p < 0

-- K is the real symmetric difference of the dimensionless mixed kinetic
-- covariances, already averaged over the six directions and summed over
-- species with their positive weights. The coincidence value is NOT assumed
-- nonnegative. Both arguments move in the local frame at their own event.
def correlation (f : E → ℝ) (v : E) (K : E → E → ℝ) (s : ℝ) : ℂ :=
  ↑(∫ p, f p * f (p + s • v) * K p (p + s • v))

-- Positive-type comparison after timelike pullback and spatial testing.
-- Frequencies are cycles: because the SECOND argument is p+s v, the tested
-- phase is exp(+2πi νs), i.e. Mathlib Fourier frequency −ν. A and R are the
-- actual and reference densities on ν≥0, respectively. No diagonal lower
-- bound, inversion formula or frequency reflection is input.
structure Comparison (f : E → ℝ) (v : E) (K : E → E → ℝ) (A R : ℝ → ℝ) : Prop where
  regular : Continuous (Function.uncurry K)
  symm : ∀ x y, K x y = K y x
  fourier : Integrable (𝓕 (correlation f v K))
  reference : IntegrableOn R (Ioi 0)
  positive : ∀ ν ≥ (0 : ℝ), 0 ≤ A ν ∧ 0 ≤ R ν
  difference : ∀ ν ≥ (0 : ℝ), A ν - R ν = (𝓕 (correlation f v K) (-ν)).re

def penalty (R : ℝ → ℝ) : ℝ := 2 * ∫ ν in Ioi (0 : ℝ), R ν

-- Exact projected source equation on the tested patch. H and U are the local
-- corrections and matched reference stress in L⁴ units, Z an independent
-- error in physical stress units. M is the matched Einstein coefficient.
-- Minimal scalar comparison only. Pullback, positivity, matching and any
-- bounds uniform in physical masses or L remain external physical inputs.
structure WindowLaw (b : Shift) (f : E → ℝ) (L M ε C₀ C₁ : ℝ)
    (K : E → E → ℝ) (H U Z : E → ℝ) (T : Source) : Prop where
  equation : ∀ p, f p ≠ 0 → six (sample b L T) p = M * scaledG b L p +
    (H p - U p - K p p) / L ^ 4 + Z p
  localInt : Integrable (fun p => f p ^ 2 * H p)
  refInt : Integrable (fun p => f p ^ 2 * U p)
  errorInt : Integrable (fun p => f p ^ 2 * Z p)
  matched : |meanSq f H| + |meanSq f U| ≤ C₀ + C₁ * Real.log L
  error : |meanSq f Z| ≤ ε * M / L ^ 2

def windowScale (M d ε C₀ C₁ Q : ℝ) : ℝ :=
  max 1 (max (Real.sqrt (4 * (C₀ + Q) / (M * (d - ε)))) (4 * C₁ / (M * (d - ε))))

def WindowViolation (b : Shift) (T L : ℝ) (f : E → ℝ) (Y : Source) : Prop :=
  ∃ p : E, f p ≠ 0 ∧ (L • p) 0 ∈ Ioo 0 (L * T) ∧
    ∃ (i : Fin 3) (r : ℝ), (r = 1 ∨ r = -1) ∧
      let x := L • p
      let k := axis (dilate b L) x i r
      k 0 = 1 ∧ g (dilate b L) x k (N (dilate b L) x) = -1 ∧
        g (dilate b L) x k k = 0 ∧ Y x k k < 0

-- No final condition, small-amplitude, zero-curl or return assumption. Only
-- the closed test slab needs compact support. The window and its margin are
-- chosen before the size, error budgets, state and reference are supplied.
theorem finite_window_obstruction {b : Shift} {T : ℝ} (hb : ContDiff ℝ ∞ b)
    (hflat : ∀ p : E, p 0 = 0 → b p = 0)
    (hc : IsCompact (closure (Function.support b ∩ {p : E | p 0 ∈ Icc 0 T})))
    (hactive : ∃ p : E, p 0 ∈ Ioo 0 T ∧ b p ≠ 0) :
    ∃ (f : E → ℝ) (v : E) (d : ℝ), Window b T f v ∧ 0 < d ∧
      (∀ L : ℝ, 0 < L → meanSq f (scaledG b L) = -d / L ^ 2) ∧
      (∀ (K : E → E → ℝ) (A R : ℝ → ℝ), Comparison f v K A R →
        Function.Even (correlation f v K) ∧ IntegrableOn A (Ioi 0) ∧
        meanSq f (fun p => K p p) = penalty A - penalty R ∧
        -penalty R ≤ meanSq f (fun p => K p p)) ∧
      ∀ M ε C₀ C₁ Q : ℝ, 0 < M → 0 ≤ ε → ε < d → 0 ≤ C₀ → 0 ≤ C₁ → 0 ≤ Q →
        1 ≤ windowScale M d ε C₀ C₁ Q ∧
        ∀ L : ℝ, 1 ≤ L → ∀ (K : E → E → ℝ) (A R : ℝ → ℝ) (H U Z : E → ℝ) (Y : Source),
          Comparison f v K A R → penalty R ≤ Q → WindowLaw b f L M ε C₀ C₁ K H U Z Y →
          let m := meanSq f (six (sample b L Y))
          m ≤ -M * (d - ε) / L ^ 2 + (C₀ + Q + C₁ * Real.log L) / L ^ 4 ∧
          (windowScale M d ε C₀ C₁ Q ≤ L →
            m ≤ -M * (d - ε) / (2 * L ^ 2) ∧ WindowViolation b T L f Y ∧
            ∀ readout Δ : ℝ, |readout - m| ≤ Δ → Δ ≤ M * (d - ε) / (4 * L ^ 2) →
              readout ≤ -M * (d - ε) / (4 * L ^ 2)) := by
  sorry

end Warp
end
