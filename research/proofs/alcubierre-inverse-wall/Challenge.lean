import Mathlib

noncomputable section
open Set Filter Topology
open scoped ContDiff
namespace InverseWall

abbrev I := Fin 4
abbrev E := I → ℝ
abbrev Form := I → I → ℝ

def e (i : I) : E := Pi.single i 1
def d (i : I) (f : E → ℝ) (p : E) := fderiv ℝ f p (e i)
def jet : List I → (E → ℝ) → E → ℝ
  | [], f => f
  | i :: w, f => d i (jet w f)

def dot (v w : E) := ∑ i, v i * w i
def pair (M : Form) (v w : E) := ∑ i, ∑ j, M i j * v i * w j
def unitForm : Form := fun i j => e i j

def radiusSq (p : E) := p 1 ^ 2 + p 2 ^ 2 + p 3 ^ 2
def weight (μ : ℝ) (p : E) := Real.exp (-μ * Real.sqrt (1 + radiusSq p))
def slab (T : ℝ) : Set E := {p | |p 0| < T}

structure Wall (T μ : ℝ) (b : E → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ b
  off : ∀ p, p 0 ≤ 0 → b p = 0
  decay : ∀ w : List I, ∃ C : ℝ, ∀ p ∈ slab (T+1), |jet w b p| ≤ C * weight μ p

-- Coordinate metric u⁻² (−dt² + (dx¹−b dt)² + (dx²)² + (dx³)²) and inverse.
def g (u b : E → ℝ) (i j : I) (p : E) :=
  (-e i 0 * e j 0 + (e i 1 - b p * e i 0) * (e j 1 - b p * e j 0) +
    e i 2 * e j 2 + e i 3 * e j 3) / u p ^ 2

def gi (u b : E → ℝ) (i j : I) (p : E) :=
  u p ^ 2 * (-(e i 0 + b p * e i 1) * (e j 0 + b p * e j 1) +
    e i 1 * e j 1 + e i 2 * e j 2 + e i 3 * e j 3)

def gamma (u b : E → ℝ) (k i j : I) (p : E) :=
  (∑ l, gi u b k l p * (d i (g u b j l) p + d j (g u b i l) p - d l (g u b i j) p)) / 2

def ric (u b : E → ℝ) (i j : I) (p : E) :=
  ∑ k, (d k (gamma u b k i j) p - d j (gamma u b k i k) p +
    ∑ l, (gamma u b k k l p * gamma u b l i j p - gamma u b k j l p * gamma u b l i k p))

def c (T : ℝ) := (2*T + 3)^2 + 2
def den (T : ℝ) (p : E) (i : I) :=
  c T + radiusSq p - (p 0 + (T+2))^2 + if i = 0 then 0 else 1 - 2*p i

def fields (T ε : ℝ) (p : E) : E := fun i => ε / den T p i

def decode (T ε : ℝ) (y : E) : E :=
  let x : E := fun i => (1 + ε / y 0 - ε / y i) / 2
  fun i => if i = 0 then Real.sqrt (c T + radiusSq x - ε / y 0) - (T+2) else x i

def B (y : E) := 1 - dot y y / 6
def U₀ (y : E) := (Real.sqrt (B y))⁻¹
def P₀ (T ε : ℝ) (y : E) := -2 * c T * (∑ i, y i ^ 4) / (ε^2 * B y ^ 2)
def H₀ (y : E) : Form := fun i j => unitForm i j / B y + y i * y j / (6 * B y ^ 2)

def boost (τ L : ℝ) (t : ℝ) := Real.exp (L * (t-τ)) * expNegInvGlue (t-τ)
def scale (T ε μ τ A L : ℝ) (p : E) :=
  U₀ (fields T ε p) + A * boost τ L (p 0) * weight μ p

structure Regular (T ε : ℝ) (U P : E → ℝ) (H : E → Form) : Prop where
  smoothU : ContDiff ℝ ∞ U
  smoothP : ContDiff ℝ ∞ P
  smoothH : ContDiff ℝ ∞ H
  exterior : ∃ R : ℝ, ∀ y : E, R ≤ ‖y‖ → U y = 1 ∧ P y = 0 ∧ H y = unitForm
  positive : ∀ y, 1 ≤ U y
  symmetric : ∀ y i j, H y i j = H y j i
  elliptic : ∃ m M : ℝ, 0 < m ∧ ∀ y v, m * dot v v ≤ pair (H y) v v ∧ pair (H y) v v ≤ M * dot v v
  vacuum : ∀ᶠ y in 𝓝[≠] (0 : E), P y < 0
  jets : ∀ w, jet w U 0 = jet w U₀ 0 ∧ jet w P 0 = jet w (P₀ T ε) 0 ∧
    ∀ i j, jet w (fun y => H y i j) 0 = jet w (fun y => H₀ y i j) 0

structure Realizes (T ε μ τ A L : ℝ) (b U P : E → ℝ) (H : E → Form) (p : E) : Prop where
  smooth : ContDiffAt ℝ ∞ (fields T ε) p
  inverse : decode T ε (fields T ε p) = p
  smoothInverse : ContDiffAt ℝ ∞ (decode T ε) (fields T ε p)
  rank : Function.Bijective (fderiv ℝ (fields T ε) p)
  coupling : U (fields T ε p) = scale T ε μ τ A L p
  kinetic : ∀ v : E, v ≠ 0 →
    0 < pair (H (fields T ε p)) (fderiv ℝ (fields T ε) p v) (fderiv ℝ (fields T ε) p v)
  einstein : ∀ i j, let Y := fields T ε; let u := U ∘ Y
    ric u b i j p = pair (H (Y p)) (fderiv ℝ Y p (e i)) (fderiv ℝ Y p (e j)) + P (Y p) * g u b i j p

theorem finite_wall_realization {T ε μ τ : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1)
    (hμ : 0 < μ) (hτ : τ ∈ Ioo (-T) 0) {b : E → ℝ} (hb : Wall T μ b) :
    ∃ (A L : ℝ) (U P : E → ℝ) (H : E → Form), 0 < A ∧ 0 < L ∧
      Regular T ε U P H ∧ ∀ p ∈ slab (T+1/2), Realizes T ε μ τ A L b U P H p := by
  sorry

end InverseWall
end
