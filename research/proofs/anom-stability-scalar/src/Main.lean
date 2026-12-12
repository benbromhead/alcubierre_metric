import Mathlib

open Set Filter Topology

namespace AnomStabilityScalar

/-! Conformal scalar perturbations `δg_ab = 2σ g_ab`, `σ = σ(t)·cos(k·x)`, of a spatially flat FRW
solution `g = -dt² + a(t)² dx²` of the conformal-anomaly model `G_ab = S_cl,ab + T^Q_ab`,
`T^Q = -(α/6)·⁽¹⁾H - β·⁽³⁾H`, with classical matter of perfect-fluid type (no anisotropic stress;
energy density, pressure and velocity perturbations unconstrained). The perturbed metric stays
conformally flat, so the non-local Weyl term of the full quantum stress tensor does not contribute:
the mode equation is the same in the local and in the full model. Units `8πG = 1`.
Model definitions, not quantum field theory. -/

/-- Squared mass of the conformal scalar mode: `M² = (2β ä/a - 1)/α`. -/
noncomputable def Msq (α β : ℝ) (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  (2 * β * (deriv (deriv a) t / a t) - 1) / α

/-- Conformal scalar mode equation `σ̈ + 3Hσ̇ + (k²/a² + M²)σ = 0`, `H = ȧ/a` (the traceless
spatial part of the linearised field equation for `δg = 2σ g`, divided by `2α k²/a²`). -/
def ConfScalarEq (α β k : ℝ) (a σ : ℝ → ℝ) : Prop :=
  Differentiable ℝ σ ∧ ∀ t, HasDerivAt (deriv σ)
    (-(3 * (deriv a t / a t) * deriv σ t) - (k ^ 2 / a t ^ 2 + Msq α β a t) * σ t) t

theorem liouville (α β k : ℝ) (a s1 s2 : ℝ → ℝ) (ha : Differentiable ℝ a) (hpos : ∀ t, 0 < a t)
    (h1 : ConfScalarEq α β k a s1) (h2 : ConfScalarEq α β k a s2) (t0 t1 : ℝ) :
    a t1 ^ 3 * (s1 t1 * deriv s2 t1 - s2 t1 * deriv s1 t1)
      = a t0 ^ 3 * (s1 t0 * deriv s2 t0 - s2 t0 * deriv s1 t0) := by
  have hd : ∀ t, HasDerivAt (fun t => a t ^ 3 * (s1 t * deriv s2 t - s2 t * deriv s1 t)) 0 t := by
    intro t
    have da := (ha t).hasDerivAt
    have d1 := (h1.1 t).hasDerivAt
    have d2 := (h2.1 t).hasDerivAt
    have e1 := h1.2 t
    have e2 := h2.2 t
    have hW := (d1.mul e2).sub (d2.mul e1)
    have := (da.pow 3).mul hW
    convert this using 1
    have hne : a t ≠ 0 := (hpos t).ne'
    simp only [Pi.mul_apply, Pi.pow_apply, Pi.sub_apply]
    field_simp
    ring
  exact is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t1 t0

/-- **Conformal scalar sector of the anomaly model: no stability uniform in the initial time on a
contracting background, and the flat-space tachyon.**
(1) Liouville identity: for two solutions of the conformal scalar mode equation on any background
`a > 0`, `a³·(σ₁σ̇₂ - σ₂σ̇₁)` is constant in time.
(2) Hence the fundamental pair of solutions with unit data at an initial time `t₀` satisfies
`|X₁(t₁)|² + |X₂(t₁)|² ≥ 2·(a(t₀)/a(t₁))³`, `X = (σ, σ̇)`: the transfer matrix from `t₀` to `t₁` is at
least `(a(t₀)/a(t₁))^{3/2}` in norm, for every wave number, every `α ≠ 0`, `β`, and every background.
On a background that contracts by an unbounded factor it is unbounded.
(3) Flat space (`a = 1`), `α > 0`: for every `k² < 1/α` the mode `σ = exp(√(1/α - k²)·t)` solves the
equation (exponential growth). -/
theorem anom_stability_scalar :
    -- (1) Liouville identity
    (∀ (α β k : ℝ) (a s1 s2 : ℝ → ℝ), Differentiable ℝ a → (∀ t, 0 < a t) →
      ConfScalarEq α β k a s1 → ConfScalarEq α β k a s2 → ∀ t0 t1 : ℝ,
        a t1 ^ 3 * (s1 t1 * deriv s2 t1 - s2 t1 * deriv s1 t1)
          = a t0 ^ 3 * (s1 t0 * deriv s2 t0 - s2 t0 * deriv s1 t0)) ∧
    -- (2) lower bound on the transfer matrix
    (∀ (α β k : ℝ) (a s1 s2 : ℝ → ℝ), Differentiable ℝ a → (∀ t, 0 < a t) →
      ConfScalarEq α β k a s1 → ConfScalarEq α β k a s2 → ∀ t0 t1 : ℝ,
        s1 t0 = 1 → deriv s1 t0 = 0 → s2 t0 = 0 → deriv s2 t0 = 1 →
        2 * (a t0 / a t1) ^ 3
          ≤ (s1 t1 ^ 2 + deriv s1 t1 ^ 2) + (s2 t1 ^ 2 + deriv s2 t1 ^ 2)) ∧
    -- (3) flat-space tachyon for α > 0
    (∀ α β k : ℝ, 0 < α → k ^ 2 < 1 / α →
      ConfScalarEq α β k (fun _ => 1) (fun t => Real.exp (Real.sqrt (1 / α - k ^ 2) * t)) ∧
      0 < Real.sqrt (1 / α - k ^ 2)) := by
  refine ⟨liouville, ?_, ?_⟩
  · intro α β k a s1 s2 ha hpos h1 h2 t0 t1 e1 e2 e3 e4
    have hL := liouville α β k a s1 s2 ha hpos h1 h2 t0 t1
    rw [e1, e2, e3, e4] at hL
    have hp1 := hpos t1
    have hW : s1 t1 * deriv s2 t1 - s2 t1 * deriv s1 t1 = (a t0 / a t1) ^ 3 := by
      rw [div_pow]
      field_simp
      linarith
    nlinarith [sq_nonneg (s1 t1 - deriv s2 t1), sq_nonneg (s2 t1 + deriv s1 t1)]
  · intro α β k hα hk
    have hr : 0 < 1 / α - k ^ 2 := by linarith
    set r := Real.sqrt (1 / α - k ^ 2) with hrdef
    have hr2 : r ^ 2 = 1 / α - k ^ 2 := Real.sq_sqrt hr.le
    have hd : ∀ t, HasDerivAt (fun t : ℝ => Real.exp (r * t)) (Real.exp (r * t) * r) t := by
      intro t
      have := ((hasDerivAt_id t).const_mul r).exp
      simpa using this
    have hderiv : deriv (fun t : ℝ => Real.exp (r * t)) = fun t => Real.exp (r * t) * r := by
      funext t; exact (hd t).deriv
    refine ⟨⟨fun t => (hd t).differentiableAt, ?_⟩, Real.sqrt_pos.mpr hr⟩
    intro t
    rw [hderiv]
    have h2 : HasDerivAt (fun t : ℝ => Real.exp (r * t) * r) (Real.exp (r * t) * r * r) t :=
      (hd t).mul_const r
    convert h2 using 1
    unfold Msq
    simp
    field_simp
    have hα' : α ≠ 0 := hα.ne'
    have : r ^ 2 * α = 1 - k ^ 2 * α := by rw [hr2]; field_simp
    nlinarith [this, Real.exp_pos (r * t)]

end AnomStabilityScalar
