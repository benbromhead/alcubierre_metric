import Mathlib

open Filter Set Topology
open scoped ContDiff
noncomputable section
namespace Warp

abbrev E := EuclideanSpace ℝ (Fin 3)

def axis (i : Fin 3) : E := EuclideanSpace.single i 1

def center (a : ℝ) : E := a • axis 1

def patch (a ρ : ℝ) := Metric.ball (center a) ρ

-- Proper half-turn about y. Both the observation point and the null direction turn.
def turn (q : E) : E := WithLp.toLp 2 (fun i => if i = 1 then q i else -q i)

def diagonal (ε : ℝ) : E := (1 / Real.sqrt 2) • (ε • axis 0 + axis 1)

def wallPeak (V : ℝ → ℝ) (j : ℕ) (t : ℝ) : ℝ :=
  sSup ((fun s => |iteratedDeriv j V s|) '' Icc 0 t)

def wallRecord (V : ℝ → ℝ) (j : ℕ) (t : ℝ) : Prop :=
  0 < t ∧ iteratedDeriv j V t ≠ 0 ∧
    ∀ s ∈ Icc 0 t, |iteratedDeriv j V s| ≤ |iteratedDeriv j V t|

-- Causal finite part D(θ log(t/ℓ)) on a smooth source zero in the past.
-- Only t>0 is tested. The value assigned to the integrand at τ=0 is immaterial.
def logResp (ℓ : ℝ) (g : ℝ → ℝ) (t : ℝ) : ℝ :=
  g t * Real.log (t / ℓ) + ∫ τ in (0 : ℝ)..t, (g (t - τ) - g t) / τ

def wallDir (u : E) (f : E → ℝ) (x : E) : ℝ := fderiv ℝ f x u

def wallLap (f : E → ℝ) (x : E) : ℝ :=
  ∑ i : Fin 3, wallDir (axis i) (wallDir (axis i) f) x

-- Coefficient of D^j for the spatially tested flat null contraction, D=∂t.
-- For l=(1,u), ‖u‖=1, L=∂u, Z=∂x, Δ=spatial Laplacian:
-- Q_lt=−Δ−D L, Q_lx=−D Z+u_x(−D²+Δ)−L Z, Q_ll=−(D+L)², Q_tx=−D Z.
-- The operator is 2 c₂ Q_lt Q_lx + (c₀−2 c₂/3) Q_ll Q_tx. The c's absorb
-- the factor 2 from the retarded logarithm and the overall residual sign.
def wallA (F : ℝ → ℝ) (c₂ c₀ : ℝ) (j : ℕ) (q u : E) : ℝ :=
  let f := fun x : E => F ‖x‖
  let L := wallDir u
  let Z := wallDir (axis 0)
  let b := c₀ - 2 * c₂ / 3
  match j with
  | 0 => 2 * c₂ * (wallLap (L (Z f)) q - u 0 * wallLap (wallLap f) q)
  | 1 => 2 * c₂ * (wallLap (Z f) q - u 0 * L (wallLap f) q + L (L (Z f)) q) +
         b * L (L (Z f)) q
  | 2 => 2 * c₂ * (u 0 * wallLap f q + L (Z f) q) + 2 * b * L (Z f) q
  | 3 => 2 * c₂ * u 0 * L f q + b * Z f q
  | _ => 0

abbrev WallCoeff := ℕ → E → E → ℝ
abbrev WallKernel := ℕ → E → E → ℝ → ℝ → ℝ
abbrev WallTest := E → E → ℝ → ℝ

-- Differentiate the entire translated wall term, not just V.
def wallTerm (V X : ℝ → ℝ) (A : WallCoeff) (j : ℕ) (q u : E) : ℝ → ℝ :=
  iteratedDeriv j (fun s => V s * A j (q - X s • axis 0) u)

-- A conditional model for the remaining source evaluated on n+u, n=∂t+b∂x,
-- b=V(t) F(|q−X(t)e_x|). B is the spatially tested finite contact response,
-- R the regular retarded kernels after spatial testing and the product rule,
-- H the entire nonlinear correction, including variation of the null vectors.
-- No formal derivation from vacuum data, field equations, spectral measures,
-- or renormalization axioms is asserted. Their required inputs are this specific
-- response law, nonzero net spin-two weight, contact covariance, regularity,
-- and the quantitative finite-past-jet bound below, not log dominance.
def wallResponse (V X F : ℝ → ℝ) (ℓ c₂ c₀ : ℝ) (K : ℕ) (B : WallCoeff)
    (R : WallKernel) (H : WallTest) (q u : E) (t : ℝ) : ℝ :=
  (∑ j ∈ Finset.range (K + 1), wallTerm V X B j q u t) +
  (∑ j ∈ Finset.range 4, logResp ℓ (wallTerm V X (wallA F c₂ c₀) j q u) t) +
  (∑ j ∈ Finset.range 4, ∫ s in (0 : ℝ)..t, R j q u t s * iteratedDeriv j V s) + H q u t

-- Only local conditions at each fixed test. No bounds over all space.
def wallContacts (a ρ : ℝ) (K : ℕ) (B : WallCoeff) : Prop :=
  ∀ j ≤ K, ∀ q ∈ patch a ρ, ∀ u : E, ‖u‖ = 1 →
    ContDiffAt ℝ ∞ (fun x => B j x u) q ∧ (3 < j → B j (turn q) (turn u) = -B j q u)

def wallRegular (a ρ : ℝ) (R : WallKernel) : Prop :=
  ∀ q ∈ patch a ρ, ∀ u : E, ‖u‖ = 1 → ∀ j < 4, ∃ δ : ℝ, 0 < δ ∧
    ContinuousOn (fun z : ℝ × ℝ => R j q u z.1 z.2)
      {z | 0 ≤ z.2 ∧ z.2 ≤ z.1 ∧ z.1 ≤ δ}

def wallQuadratic (V : ℝ → ℝ) (a ρ : ℝ) (H : WallTest) : Prop :=
  ∀ q ∈ patch a ρ, ∀ u : E, ‖u‖ = 1 → ∃ (r : ℕ) (C : ℝ), 0 ≤ C ∧
    ∀ᶠ t in 𝓝[>] (0 : ℝ), |H q u t| ≤ C * (⨆ j : Fin (r+1), wallPeak V j t)^2

-- The highest active time contact on the patch, with floor 3. If N=3 the
-- two witnesses must be the explicit opposite shears at the same event.
def wallOrder (a ρ : ℝ) (K : ℕ) (B : WallCoeff) (N : ℕ) (q u : E) : Prop :=
  ((N = 3 ∧ q = center a ∧ turn q = q ∧ u = diagonal 1 ∧ turn u = diagonal (-1)) ∨
    (3 < N ∧ N ≤ K ∧ B N q u ≠ 0)) ∧
  ∀ j ≤ K, N < j → ∀ x ∈ patch a ρ, ∀ w : E, ‖w‖ = 1 → B j x w = 0

-- Fixed rotation-paired observations, at all sufficiently early absolute
-- records of the selected derivative. Actual such observations accumulate at 0.
theorem wall_obstruction {V X F : ℝ → ℝ} {a ρ ℓ c₂ : ℝ} (c₀ : ℝ)
    {K : ℕ} {B : WallCoeff} {R : WallKernel} {H : WallTest}
    (hV : ContDiff ℝ ∞ V) (hpast : ∀ t ≤ (0 : ℝ), V t = 0)
    (hstart : ∀ T > (0 : ℝ), ∃ t ∈ Ioo 0 T, V t ≠ 0)
    (hX : ContDiff ℝ ∞ X) (hX0 : X 0 = 0) (hρ : 0 < ρ) (ha : ρ < a)
    (hF : ∀ r > (0 : ℝ), ContDiffAt ℝ ∞ F r) (hwall : deriv F a ≠ 0)
    (hℓ : 0 < ℓ) (hc : c₂ ≠ 0) (hB : wallContacts a ρ K B)
    (hR : wallRegular a ρ R) (hH : wallQuadratic V a ρ H) :
    let S := wallResponse V X F ℓ c₂ c₀ K B R H
    ∃ (N : ℕ) (q u : E), q ∈ patch a ρ ∧ turn q ∈ patch a ρ ∧
      ‖u‖ = 1 ∧ ‖turn u‖ = 1 ∧ wallOrder a ρ K B N q u ∧
      (∀ᶠ t in 𝓝[>] (0 : ℝ), wallRecord V N t → S q u t * S (turn q) (turn u) t < 0) ∧
      ∀ δ > (0 : ℝ), ∃ t ∈ Ioo 0 δ, wallRecord V N t ∧ S q u t * S (turn q) (turn u) t < 0 := by
  sorry

end Warp
end
