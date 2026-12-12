import Mathlib

open Real MeasureTheory

noncomputable section
namespace SmallCurvaturePlane

/-- **Small-curvature rigidity along a null geodesic: compensator kernel, plane-symmetric
conformally flat metrics, and the transverse Liouville step.**
Notation along an affinely parametrised null geodesic with tangent `K` of a conformally flat metric
`g = ψ⁻² η`: `θ = K(ln u)`, `u = 1/ψ` (half the expansion of the parallel null lines), `κ = R_KK`,
`f = 1 - (α/3) R`, `τ` the trace of the Schouten tensor on the screen `K^⊥ / K`, `T = S_cl(K, K)`
the null-null component of the classical part `G - T^Q[α, β]`.
(1) Compensator kernel (weight `a`: `a⁻¹ d/dt` is the affine derivative). If
`θ' = -θ² - κ/2`, `f'' = (f - 2βτ) κ - T`, and there are functions `A, B` with
`(θ B)' = -κ τ / 2 - θ² A` (a compensator for the term `-2βτκ`), and `T ≥ 0`, `f > 0`,
`4βA ≤ f`, `|4βB| ≤ f`, and the affine parameter is onto `ℝ`, then `θ = 0`, `f' = 0`, `T = 0`,
`κ = 0` everywhere on the geodesic.
(2) Plane-symmetric case, affine parameter `l ∈ ℝ` (`ρ = ∂_{n'} ln ψ`, `pk = P(K, N)` with `N` the
second null direction of the symmetric 2-plane; `pk` = π): if `θ' = -θ² - κ/2`, `f'' = (f - 2βτ) κ - T`,
`τ' = κρ - θ(τ + 2pk)`, `ρ' = pk`, `T ≥ 0`, `f > 0`, `4β(2τ + pk + 2θρ) ≤ f` and
`|4β(τ + θρ)| ≤ f`, then `θ = 0`, `f' = 0`, `T = 0`, `κ = 0` on the whole line.
(3) Liouville step: a twice differentiable `V ≥ 0` on `ℝ` that is bounded above and satisfies
`β V'' ≥ 3 V` with `β ≠ 0` vanishes identically. -/
theorem small_curvature_plane :
    -- (1) compensator kernel
    (∀ (β : ℝ) (a θ f f1 τ κ T A B : ℝ → ℝ), Continuous a → (∀ t, 0 < a t) →
      (∀ t, HasDerivAt θ (a t * (-(θ t) ^ 2 - κ t / 2)) t) →
      (∀ t, HasDerivAt f (a t * f1 t) t) →
      (∀ t, HasDerivAt f1 (a t * ((f t - 2 * β * τ t) * κ t - T t)) t) →
      (∀ t, HasDerivAt (fun t => θ t * B t) (a t * (-(κ t) * τ t / 2 - θ t ^ 2 * A t)) t) →
      (∀ t, 0 ≤ T t) → (∀ t, 0 < f t) →
      (∀ t, 4 * β * A t ≤ f t) → (∀ t, |4 * β * B t| ≤ f t) →
      (∀ M : ℝ, ∃ t, (∫ u in (0:ℝ)..t, a u) = M) →
      ∀ t, θ t = 0 ∧ f1 t = 0 ∧ T t = 0 ∧ κ t = 0) ∧
    -- (2) plane-symmetric conformally flat metrics, null lines normal to the planes
    (∀ (β : ℝ) (θ f f1 τ ρ pk κ T : ℝ → ℝ),
      (∀ l, HasDerivAt θ (-(θ l) ^ 2 - κ l / 2) l) → (∀ l, HasDerivAt f (f1 l) l) →
      (∀ l, HasDerivAt f1 ((f l - 2 * β * τ l) * κ l - T l) l) →
      (∀ l, HasDerivAt τ (κ l * ρ l - θ l * (τ l + 2 * pk l)) l) →
      (∀ l, HasDerivAt ρ (pk l) l) →
      (∀ l, 0 ≤ T l) → (∀ l, 0 < f l) →
      (∀ l, 4 * β * (2 * τ l + pk l + 2 * θ l * ρ l) ≤ f l) →
      (∀ l, |4 * β * (τ l + θ l * ρ l)| ≤ f l) →
      ∀ l, θ l = 0 ∧ f1 l = 0 ∧ T l = 0 ∧ κ l = 0) ∧
    -- (3) Liouville step of the second-order argument on a full null plane
    (∀ (β C : ℝ) (V V1 V2 : ℝ → ℝ), β ≠ 0 →
      (∀ x, HasDerivAt V (V1 x) x) → (∀ x, HasDerivAt V1 (V2 x) x) →
      (∀ x, 0 ≤ V x) → (∀ x, V x ≤ C) → (∀ x, 3 * V x ≤ β * V2 x) →
      ∀ x, V x = 0) := by
  sorry

end SmallCurvaturePlane
