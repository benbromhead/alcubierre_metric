import Mathlib

open Real MeasureTheory Filter Topology

noncomputable section
namespace WghKernel

/-! ### RefD's globally hyperbolic small-curvature witness `W_GH` (audit-D.md §3.7)
Minkowski space in null coordinates `p = (s, u, x, y)` (`p 0 = s`, `p 1 = u`, `p 2 = x`,
`p 3 = y`), `η = −2 ds du + dx² + dy²`. The witness is `g = e^{2w} η`, `w = G_γ(F)`,
`G_γ(F) = F + γF²`, `F = ε f(s) eˣ`, `f(s) = exp(−s²/(2ℓ²))`, anomaly coefficients `α = −1`, `β`.
By exact computer algebra (NOT Lean; RefD script f, re-run RefB3 #502, brackets GH2/RefD #574):
for every `η`-null `n`, `(Ein − T^Q[−1, β])(n,n) = ξ² P + (ln f)'' n_s² Q`, `ξ = n_s f'/f + n_x`,
`P = 2F e^{−2G} Pbr`, `Q = −2F e^{−2G} Qbr`, with the brackets below (verbatim from the locked
`anec-m2-gh-3`; jets `g₀ = G(F), …, g₄ = G''''(F)`). -/

/-- The bracket `Pbr` (with `g₀ = G(F)`, …, `g₄ = G''''(F)`). -/
def Pbr (β F g0 g1 g2 g3 g4 : ℝ) : ℝ :=
  2*β*F^3*g1^4 - 2*β*F^3*g1^2*g2 - 2*β*F^2*g1^3 + 6*F^3*g1^4 - 6*F^3*g1^2*g2 - 4*F^3*g1*g3
    + 2*F^3*g2^2 + F^3*g4 - 6*F^2*g1^3 - 8*F^2*g1*g2 + 6*F^2*g3 + F*g1^2*Real.exp (2*g0)
    - 2*F*g1^2 - F*g2*Real.exp (2*g0) + 7*F*g2 - g1*Real.exp (2*g0) + g1

/-- The bracket `Qbr`. -/
def Qbr (β F g0 g1 g2 g3 : ℝ) : ℝ :=
  2*β*F^2*g1*g2 + 2*β*F*g1^2 - 2*F^2*g1*g2 - F^2*g3 - 2*F*g1^2 - 3*F*g2
    + g1*Real.exp (2*g0) - g1

/-- The profile `G_γ(F) = F + γ F²`. -/
def Gg (γ F : ℝ) : ℝ := F + γ * F ^ 2

/-- `P(F) = 2F e^{−2G} Pbr` for `G = G_γ` (`G' = 1 + 2γF`, `G'' = 2γ`, `G''' = G'''' = 0`). -/
def Pc (β γ F : ℝ) : ℝ :=
  2 * F * Real.exp (-2 * Gg γ F) * Pbr β F (Gg γ F) (1 + 2 * γ * F) (2 * γ) 0 0

/-- `Q(F) = −2F e^{−2G} Qbr` for `G = G_γ`. -/
def Qc (β γ F : ℝ) : ℝ :=
  -(2 * F * Real.exp (-2 * Gg γ F) * Qbr β F (Gg γ F) (1 + 2 * γ * F) (2 * γ) 0)

/-- Chronological relation of Minkowski space: `q − p` is future timelike
(`Δs > 0`, `Δu > 0`, `Δx² + Δy² < 2 Δs Δu`), i.e. `q ∈ I⁺(p)`. -/
def Chr (p q : Fin 4 → ℝ) : Prop :=
  0 < q 0 - p 0 ∧ 0 < q 1 - p 1 ∧
    (q 2 - p 2) ^ 2 + (q 3 - p 3) ^ 2 < 2 * (q 0 - p 0) * (q 1 - p 1)

/-- Causal relation of Minkowski space: `q − p` is future causal or zero, i.e. `q ∈ J⁺(p)`. -/
def Cau (p q : Fin 4 → ℝ) : Prop :=
  0 ≤ q 0 - p 0 ∧ 0 ≤ q 1 - p 1 ∧
    (q 2 - p 2) ^ 2 + (q 3 - p 3) ^ 2 ≤ 2 * (q 0 - p 0) * (q 1 - p 1)

/-- `e(σ) = d₀/(1 + σ²)`; `e(σ)(∂_s + ∂_u) = d(σ) ∂_t` with `d(σ) = √2 d₀/(1 + σ²)`. -/
def eD (d0 σ : ℝ) : ℝ := d0 / (1 + σ ^ 2)

/-- The point `(s, 0, 0, 0)` of the null line `Γ₀ = {u = x = y = 0}`. -/
def axisPt (s : ℝ) : Fin 4 → ℝ := ![s, 0, 0, 0]

/-- RefD's pinched neighbourhood `U_d = I⁺({Γ₀(σ) − d(σ)∂_t}) ∩ I⁻({Γ₀(σ) + d(σ)∂_t})`. -/
def Ud (d0 : ℝ) : Set (Fin 4 → ℝ) :=
  {p | (∃ σ : ℝ, Chr ![σ - eD d0 σ, -eD d0 σ, 0, 0] p) ∧
    ∃ σ : ℝ, Chr p ![σ + eD d0 σ, eD d0 σ, 0, 0]}

/-- `F/ε = f(s) eˣ` for the Gaussian profile `f(s) = exp(−s²/(2ℓ²))`. -/
def Fhat (ℓ : ℝ) (p : Fin 4 → ℝ) : ℝ :=
  Real.exp (-(p 0) ^ 2 / (2 * ℓ ^ 2)) * Real.exp (p 2)

/-- `w = G_γ(F)` on the axis `Γ₀` (`x = 0`), as a function of `s`. -/
def wAx (γ ε ℓ s : ℝ) : ℝ := Gg γ (ε * Real.exp (-s ^ 2 / (2 * ℓ ^ 2)))

/-- `ψ = e^{−w}` on the axis. -/
def psiAx (γ ε ℓ s : ℝ) : ℝ := Real.exp (-wAx γ ε ℓ s)

/-- Affine parameter of `Γ₀` for `e^{2w} η`: `λ(s) = ∫₀ˢ e^{2w}`. -/
def lamAx (γ ε ℓ s : ℝ) : ℝ := ∫ σ in (0 : ℝ)..s, Real.exp (2 * wAx γ ε ℓ σ)

/-- The `ħ`-family (RO4 §3): `α = ε α̂`, `a = |α̂|`, length `λ = √(ε a)`,
`F_ε = δ(ε) f(s/λ) e^{x/λ}` with the flat amplitude `δ(ε) = expNegInvGlue ε = e^{−1/ε}`. -/
def Feps (a ℓ ε : ℝ) (p : Fin 4 → ℝ) : ℝ :=
  expNegInvGlue ε * Real.exp (-(p 0) ^ 2 / (2 * ℓ ^ 2 * (ε * a))) *
    Real.exp (p 2 / Real.sqrt (ε * a))

/-- The null quadratic form of RO4 §2 (family F on the half-line `u = u₁`), in the null
components `n^u = nu ≥ 0`, `n^v = nv ≥ 0`: `(q″u²/2) nv² + q nu² + 2 (q′u + κ) nu nv`. -/
def Hq (q0 q1 q2 u κ nu nv : ℝ) : ℝ :=
  q2 * u ^ 2 / 2 * nv ^ 2 + q0 * nu ^ 2 + 2 * (q1 * u + κ) * nu * nv

/-- **Kernel of the globally hyperbolic small-curvature witness `W_GH` (RefD, audit-D.md §3.7).**
(1) Sign kernel (whole wedge): if `1/4 < γ < β/3` there is `F₀ > 0` with `P ≥ 0`, `Q ≤ 0` on
`(0, F₀]`, hence `ξ² P + L n_s² Q ≥ 0` for every `L ≤ 0` (`L = (ln f)''`, log-concave `f`).
(2) Sharpness: if `P ≥ 0`, `Q ≤ 0` on some `(0, F₀]`, then `1/4 ≤ γ ≤ β/3`, so `β ≥ 3/4`.
(3) `U_d` (`d₀ > 0`) is open, contains `Γ₀`, is causally convex in Minkowski space, satisfies
`x² + y² < 2d₀(√(1+s²) + 2d₀)`, and no two points of `Γ₀` are chronologically related.
(4) `f(s) eˣ (1 + s²)` is bounded on `U_d` (Gaussian `f`).
(5) On `Γ₀` (`γ ≥ 0`, `ε > 0`): the affine parameter `λ(s) = ∫₀ˢ e^{2w}` is a bijection
`ℝ → ℝ`; `2ψψ''` and `ψ'²` are integrable; `∫ 2ψψ'' = −2∫ψ'² < 0`.
(6) `ħ`-family: for every `F₀ > 0` and small `ε > 0`, `F_ε (1 + (s/λ)²) ≤ F₀` on all of `U_d`.
(7) `ħ`-family: `G_γ(F_ε(p)) = o(εᴺ)` as `ε → 0⁺` for every point `p` and every `N`; for `ε > 0`
the amplitude is positive and on `Γ₀` `F_ε = δ(ε) exp(−s²/(2(ℓλ)²))` (the form of (5)).
(8) Ratio lemma (RO4 §2, family F): if `q″ → Q > 0`, `q′/v → Q`, `q/v² → Q/2` as `v → −∞`
and `u > 0`, then for all sufficiently negative `v` the null form `Hq` is negative at some
`nu, nv ≥ 0`. -/
theorem wgh_kernel :
    -- (1) sign kernel on the whole wedge
    (∀ β γ : ℝ, 1 / 4 < γ → γ < β / 3 → ∃ F0 : ℝ, 0 < F0 ∧ ∀ F : ℝ, 0 < F → F ≤ F0 →
      0 ≤ Pc β γ F ∧ Qc β γ F ≤ 0 ∧
      ∀ ξ ns L : ℝ, L ≤ 0 → 0 ≤ ξ ^ 2 * Pc β γ F + L * ns ^ 2 * Qc β γ F) ∧
    -- (2) sharpness
    (∀ β γ F0 : ℝ, 0 < F0 → (∀ F : ℝ, 0 < F → F ≤ F0 → 0 ≤ Pc β γ F ∧ Qc β γ F ≤ 0) →
      1 / 4 ≤ γ ∧ γ ≤ β / 3 ∧ 3 / 4 ≤ β) ∧
    -- (3) the domain `U_d`
    (∀ d0 : ℝ, 0 < d0 →
      IsOpen (Ud d0) ∧ (∀ s : ℝ, axisPt s ∈ Ud d0) ∧
      (∀ p q z : Fin 4 → ℝ, p ∈ Ud d0 → q ∈ Ud d0 → Cau p z → Cau z q → z ∈ Ud d0) ∧
      (∀ p ∈ Ud d0, p 2 ^ 2 + p 3 ^ 2 < 2 * d0 * (Real.sqrt (1 + p 0 ^ 2) + 2 * d0)) ∧
      (∀ s₁ s₂ : ℝ, ¬ Chr (axisPt s₁) (axisPt s₂))) ∧
    -- (4) amplitude bound on `U_d`
    (∀ d0 ℓ : ℝ, 0 < d0 → 0 < ℓ → ∃ C : ℝ, ∀ p ∈ Ud d0, Fhat ℓ p * (1 + p 0 ^ 2) ≤ C) ∧
    -- (5) completeness of the axis and the negative ANEC integral
    (∀ γ ε ℓ : ℝ, 0 ≤ γ → 0 < ε → 0 < ℓ →
      Function.Bijective (lamAx γ ε ℓ) ∧
      Integrable (fun s => 2 * psiAx γ ε ℓ s * deriv (deriv (psiAx γ ε ℓ)) s) ∧
      Integrable (fun s => deriv (psiAx γ ε ℓ) s ^ 2) ∧
      ∫ s, 2 * psiAx γ ε ℓ s * deriv (deriv (psiAx γ ε ℓ)) s
        = -2 * ∫ s, deriv (psiAx γ ε ℓ) s ^ 2 ∧
      ∫ s, 2 * psiAx γ ε ℓ s * deriv (deriv (psiAx γ ε ℓ)) s < 0) ∧
    -- (6) the `ħ`-family stays in the sign region on all of `U_d`
    (∀ a d0 ℓ F0 : ℝ, 0 < a → 0 < d0 → 0 < ℓ → 0 < F0 → ∃ ε₁ : ℝ, 0 < ε₁ ∧
      ∀ ε : ℝ, 0 < ε → ε < ε₁ → ∀ p ∈ Ud d0,
        Feps a ℓ ε p * (1 + p 0 ^ 2 / (ε * a)) ≤ F0) ∧
    -- (7) the `ħ`-family is flat at `ε = 0` (all Taylor coefficients vanish)
    (∀ a ℓ γ : ℝ, 0 < a → 0 < ℓ →
      (∀ (p : Fin 4 → ℝ) (N : ℕ),
        Tendsto (fun ε => Gg γ (Feps a ℓ ε p) / ε ^ N) (𝓝[>] 0) (𝓝 0)) ∧
      ∀ ε : ℝ, 0 < ε → 0 < expNegInvGlue ε ∧ ∀ s : ℝ,
        Feps a ℓ ε (axisPt s) =
          expNegInvGlue ε * Real.exp (-s ^ 2 / (2 * (ℓ * Real.sqrt (ε * a)) ^ 2))) ∧
    -- (8) ratio lemma for family F
    (∀ (q0 q1 q2 : ℝ → ℝ) (Q u κ : ℝ), 0 < Q → 0 < u →
      Tendsto q2 atBot (𝓝 Q) → Tendsto (fun v => q1 v / v) atBot (𝓝 Q) →
      Tendsto (fun v => q0 v / v ^ 2) atBot (𝓝 (Q / 2)) →
      ∀ᶠ v in atBot, ∃ nu nv : ℝ, 0 ≤ nu ∧ 0 ≤ nv ∧
        Hq (q0 v) (q1 v) (q2 v) u κ nu nv < 0) := by
  sorry

end WghKernel
