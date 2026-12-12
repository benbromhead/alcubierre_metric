import Mathlib

open Real
open scoped ContDiff

noncomputable section
namespace ConformalTransfer

/-! Coordinate calculus on the chart `ℝ⁴`, definitions copied verbatim from the locked Challenge of
`frw-cosh-tensor-counterexample` (`Pt`, `Metric`, `pd`, `Gam`, `vel`). -/

/-- Points of the coordinate chart. -/
abbrev Pt := Fin 4 → ℝ

/-- A metric field in the chart: the matrix `g_ab(x)`. -/
abbrev Metric := Pt → Matrix (Fin 4) (Fin 4) ℝ

/-- Coordinate partial derivative `∂_μ f` at `x`. -/
def pd (μ : Fin 4) (f : Pt → ℝ) (x : Pt) : ℝ :=
  deriv (fun s => f (Function.update x μ s)) (x μ)

/-- Christoffel symbols `Γ^i_{jk} = ½ g^{il} (∂_j g_{lk} + ∂_k g_{lj} - ∂_l g_{jk})`. -/
def Gam (g : Metric) (x : Pt) (i j k : Fin 4) : ℝ :=
  ∑ l, (g x)⁻¹ i l *
    (pd j (fun y => g y l k) x + pd k (fun y => g y l j) x - pd l (fun y => g y j k) x) / 2

/-- Velocity components `dΓ^i/dl` of a curve `Γ` in the chart. -/
def vel (Γ : ℝ → Pt) (l : ℝ) : Fin 4 → ℝ := fun i => deriv (fun s => Γ s i) l

/-- The conformally rescaled metric `Ω² g`. -/
def conf (Ω : Pt → ℝ) (g : Metric) : Metric := fun x => Ω x ^ 2 • g x

/-- `Γ` satisfies the affinely parametrised geodesic equation of `g` at parameter value `l`:
`d²Γ^i/dl² + Γ^i_{bc} (dΓ^b/dl) (dΓ^c/dl) = 0`. -/
def GeodAt (g : Metric) (Γ : ℝ → Pt) (l : ℝ) : Prop :=
  ∀ i : Fin 4, DifferentiableAt ℝ (fun s => Γ s i) l ∧
    HasDerivAt (fun s => vel Γ s i)
      (-(∑ b, ∑ c, Gam g (Γ l) i b c * vel Γ l b * vel Γ l c)) l

/-- The tangent of `Γ` at `l` is a non-zero null vector of `g`. -/
def NullAt (g : Metric) (Γ : ℝ → Pt) (l : ℝ) : Prop :=
  vel Γ l ≠ 0 ∧ ∑ i, ∑ j, g (Γ l) i j * vel Γ l i * vel Γ l j = 0

/-- The cotangent covector `g_ab dΓ^b/dl` of `Γ` at `l`. -/
def covel (g : Metric) (Γ : ℝ → Pt) (l : ℝ) : Fin 4 → ℝ :=
  fun i => ∑ j, g (Γ l) i j * vel Γ l j

/-- **Kernels of the conformal transfer of the Hadamard condition and of the identification of the
conformal-vacuum stress tensor.**

(1) Christoffel symbols of `Ω² g`: for a `C¹` metric field with invertible matrix at every point (no
symmetry or signature assumed) and a `C¹` positive `Ω`,
`Γ̂^i_{jk} = Γ^i_{jk} + (δ^i_k ∂_jΩ + δ^i_j ∂_kΩ - g_{jk} g^{il} ∂_lΩ) / Ω`.

(2) Conformal invariance of null bicharacteristic strips: if `γ` is an affinely parametrised null
geodesic of `g` on an open parameter set `J`, and `φ` maps an open set `I` into `J` with
`φ' = Ω⁻²∘γ∘φ` on `I`, then on `I` the curve `γ ∘ φ` is an affinely parametrised null geodesic of
`Ω² g`, and its cotangent covector `ĝ_ab d(γ∘φ)^b/ds` at `s` equals the cotangent covector
`g_ab dγ^b/dl` of `γ` at `l = φ s`.

(3) Friedmann–Robertson–Walker uniqueness: two pairs `(ρ₁, p₁)`, `(ρ₂, p₂)` obeying the same
continuity equation `ρ' + 3 (a'/a) (ρ + p) = 0` and having the same trace `-ρ + 3p = A` differ by
radiation: `ρ₁ - ρ₂ = C / a⁴`, `p₁ - p₂ = C / (3 a⁴)` for one constant `C`.

(4) Locality rigidity: a functional `F` of smooth positive scale factors that is constant in time for
every scale factor, depends at time `t` only on the germ of the scale factor at `t`, and vanishes
identically on one reference scale factor `r`, vanishes identically on every scale factor. -/
theorem conformal_wavefront_transfer :
    (∀ (g : Metric) (Ω : Pt → ℝ),
      (∀ i j : Fin 4, ContDiff ℝ 1 (fun x => g x i j)) → (∀ x, (g x).det ≠ 0) →
      ContDiff ℝ 1 Ω → (∀ x, 0 < Ω x) →
      ∀ (x : Pt) (i j k : Fin 4),
        Gam (conf Ω g) x i j k = Gam g x i j k +
          ((if i = k then pd j Ω x else 0) + (if i = j then pd k Ω x else 0)
            - g x j k * ∑ l, (g x)⁻¹ i l * pd l Ω x) / Ω x) ∧
    (∀ (g : Metric) (Ω : Pt → ℝ) (γ : ℝ → Pt) (φ : ℝ → ℝ) (I J : Set ℝ),
      (∀ i j : Fin 4, ContDiff ℝ 1 (fun x => g x i j)) → (∀ x, (g x).det ≠ 0) →
      ContDiff ℝ 1 Ω → (∀ x, 0 < Ω x) →
      IsOpen I → IsOpen J → Set.MapsTo φ I J →
      (∀ l ∈ J, GeodAt g γ l ∧ NullAt g γ l) →
      (∀ s ∈ I, HasDerivAt φ (1 / Ω (γ (φ s)) ^ 2) s) →
      ∀ s ∈ I, GeodAt (conf Ω g) (γ ∘ φ) s ∧ NullAt (conf Ω g) (γ ∘ φ) s ∧
        covel (conf Ω g) (γ ∘ φ) s = covel g γ (φ s)) ∧
    (∀ (a A ρ₁ p₁ ρ₂ p₂ : ℝ → ℝ),
      (∀ t, 0 < a t) → Differentiable ℝ a → Differentiable ℝ ρ₁ → Differentiable ℝ ρ₂ →
      (∀ t, deriv ρ₁ t + 3 * (deriv a t / a t) * (ρ₁ t + p₁ t) = 0) →
      (∀ t, deriv ρ₂ t + 3 * (deriv a t / a t) * (ρ₂ t + p₂ t) = 0) →
      (∀ t, -ρ₁ t + 3 * p₁ t = A t) → (∀ t, -ρ₂ t + 3 * p₂ t = A t) →
      ∃ C : ℝ, ∀ t, ρ₁ t - ρ₂ t = C / a t ^ 4 ∧ p₁ t - p₂ t = C / (3 * a t ^ 4)) ∧
    (∀ F : (ℝ → ℝ) → ℝ → ℝ,
      (∀ a : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ∀ t s, F a t = F a s) →
      (∀ a b : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ContDiff ℝ ∞ b → (∀ t, 0 < b t) →
        ∀ t, a =ᶠ[nhds t] b → F a t = F b t) →
      ∀ r : ℝ → ℝ, ContDiff ℝ ∞ r → (∀ t, 0 < r t) → (∀ t, F r t = 0) →
      ∀ a : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ∀ t, F a t = 0) := by
  sorry

end ConformalTransfer
