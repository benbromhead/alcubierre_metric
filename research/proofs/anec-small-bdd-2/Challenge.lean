import Mathlib

open Real MeasureTheory

noncomputable section
namespace WeightedHyperplane

/-- Points `(s, x, y)` of a null hyperplane `N = {u = u₀}` of Minkowski space with
`η = -2 ds du + dx² + dy²`: `s` is the affine parameter of the null generators, `(x, y)` are the
transverse coordinates. -/
abbrev N3 := ℝ × ℝ × ℝ

/-- The coordinate directions `∂_s`, `∂_x`, `∂_y` of the hyperplane. -/
def es : N3 := (1, 0, 0)
def ex : N3 := (0, 1, 0)
def ey : N3 := (0, 0, 1)

/-- `LD w f f'`: at every point of the hyperplane, `f'` is the derivative of `f` in the direction
`w`. -/
def LD (w : N3) (f f' : N3 → ℝ) : Prop := ∀ z, HasLineDerivAt ℝ f (f' z) z w

/-- `g` is a bounded function on the hyperplane. -/
def Bd (g : N3 → ℝ) : Prop := ∃ C : ℝ, ∀ z, |g z| ≤ C

/-- The jet on `N` of a conformal factor `ψ` (`g = ψ⁻² η`) and of a function `f`
(for the anomaly model `f = 1 - (α/3) R`):
`p = ψ`, `v = ψ_s`, `vs = ψ_ss`, `q = ψ_u`, `qs = ψ_us`, `px = ψ_x`, `py = ψ_y`, `pxx = ψ_xx`,
`pyy = ψ_yy`, `vx = ψ_sx`, `vy = ψ_sy`, `vxx = ψ_sxx`, `vyy = ψ_syy`, `f`, `fs = f_s`, `fss = f_ss`,
all restricted to `N`. -/
structure Jet where
  p : N3 → ℝ
  v : N3 → ℝ
  vs : N3 → ℝ
  q : N3 → ℝ
  qs : N3 → ℝ
  px : N3 → ℝ
  py : N3 → ℝ
  pxx : N3 → ℝ
  pyy : N3 → ℝ
  vx : N3 → ℝ
  vy : N3 → ℝ
  vxx : N3 → ℝ
  vyy : N3 → ℝ
  f : N3 → ℝ
  fs : N3 → ℝ
  fss : N3 → ℝ

/-- The sixteen functions of a jet. -/
def Jet.all (J : Jet) : List (N3 → ℝ) :=
  [J.p, J.v, J.vs, J.q, J.qs, J.px, J.py, J.pxx, J.pyy, J.vx, J.vy, J.vxx, J.vyy, J.f, J.fs, J.fss]

/-- The differential relations between the functions of a jet (those of the restriction to `N` of
a `C³` function `ψ` and a `C²` function `f` on Minkowski space; mixed partials commute). -/
structure IsJet (J : Jet) : Prop where
  p_s : LD es J.p J.v
  v_s : LD es J.v J.vs
  q_s : LD es J.q J.qs
  px_s : LD es J.px J.vx
  py_s : LD es J.py J.vy
  pxx_s : LD es J.pxx J.vxx
  pyy_s : LD es J.pyy J.vyy
  f_s : LD es J.f J.fs
  fs_s : LD es J.fs J.fss
  p_x : LD ex J.p J.px
  px_x : LD ex J.px J.pxx
  v_x : LD ex J.v J.vx
  vx_x : LD ex J.vx J.vxx
  p_y : LD ey J.p J.py
  py_y : LD ey J.py J.pyy
  v_y : LD ey J.v J.vy
  vy_y : LD ey J.vy J.vyy

/-- Transverse Laplacian `Δ⊥ψ`. -/
def lapq (J : Jet) (z : N3) : ℝ := J.pxx z + J.pyy z

/-- `h = |∇⊥ψ|²`. -/
def hq (J : Jet) (z : N3) : ℝ := J.px z ^ 2 + J.py z ^ 2

/-- `τ = ψ Δ⊥ψ + 2 ψ_s ψ_u - |∇⊥ψ|²` (screen trace of the Schouten tensor of `ψ⁻² η`). -/
def tauq (J : Jet) (z : N3) : ℝ := J.p z * lapq J z + 2 * J.v z * J.q z - hq J z

/-- The null-null component `S_cl(k, k)`, `k = ψ² ∂_s`, of `S_cl = Ein - T^Q[α, β]` on `g = ψ⁻² η`
(with `f = 1 - (α/3) R`):
`S_cl(k,k) = 2 (f - 2βτ) ψ³ ψ_ss - (ψ⁴ f_ss + 2 ψ³ ψ_s f_s) + 4β ψ⁴ |∇⊥ψ_s|²`. -/
def Sk (β : ℝ) (J : Jet) (z : N3) : ℝ :=
  2 * (J.f z - 2 * β * tauq J z) * J.p z ^ 3 * J.vs z - J.p z ^ 4 * J.fss z
    - 2 * J.p z ^ 3 * J.v z * J.fs z + 4 * β * J.p z ^ 4 * (J.vx z ^ 2 + J.vy z ^ 2)

/-- `G = ψ³ ψ_s (6 f - 4β (ψ Δ⊥ψ - |∇⊥ψ|² + ψ_s ψ_u))`. -/
def Gq (β : ℝ) (J : Jet) (z : N3) : ℝ :=
  J.p z ^ 3 * J.v z * (6 * J.f z - 4 * β * (J.p z * lapq J z - hq J z + J.v z * J.q z))

/-- `U = ψ⁴ f`. -/
def Uq (J : Jet) (z : N3) : ℝ := J.p z ^ 4 * J.f z

/-- The components of `J = 2β ∇⊥(ψ⁴ ψ_s²) - 20β ψ³ ψ_s² ∇⊥ψ = 4β ψ⁴ ψ_s ∇⊥ψ_s - 12β ψ³ ψ_s² ∇⊥ψ`. -/
def J1q (β : ℝ) (J : Jet) (z : N3) : ℝ :=
  4 * β * J.p z ^ 4 * J.v z * J.vx z - 12 * β * J.p z ^ 3 * J.v z ^ 2 * J.px z
def J2q (β : ℝ) (J : Jet) (z : N3) : ℝ :=
  4 * β * J.p z ^ 4 * J.v z * J.vy z - 12 * β * J.p z ^ 3 * J.v z ^ 2 * J.py z

/-- `B = 7 ψ Δ⊥ψ + 6 |∇⊥ψ|² + 3 ψ_u ψ_s + ψ ψ_us`. -/
def Bq (J : Jet) (z : N3) : ℝ :=
  7 * J.p z * lapq J z + 6 * hq J z + 3 * J.q z * J.v z + J.p z * J.qs z

/-- **Weighted null-energy identity, hyperplane Liouville theorem, and Theorem B.**
(1) Weighted identity: for every jet, `G`, `U`, `J₁`, `J₂` are differentiable in the directions
`∂_s` (`U` twice), `∂_x`, `∂_y` and
`S_cl(k,k) = ∂_s G - ∂_s² U + ∂_x J₁ + ∂_y J₂ - (6 f - 4β B) ψ² ψ_s²`.
(2) Divergence-form Liouville theorem on `ℝ³`: if `δ D ≤ ∂_s G - ∂_s² U + ∂_x J₁ + ∂_y J₂` with
`δ > 0`, `D ≥ 0`, `G² ≤ K² D`, `J_i = 2β ∂_i F - D m_i`, `|F| ≤ M₂ D`, and all the functions
involved are continuous and bounded, then `D = 0` everywhere.
(3) Theorem B: a jet with all sixteen functions continuous and bounded by `C`, `ψ > 0`,
`S_cl(k,k) ≥ 0` and `6 f - 4β B ≥ δ > 0` everywhere on the hyperplane has `ψ_s = 0` on it. -/
theorem weighted_hyperplane :
    -- (1) weighted identity
    (∀ (J : Jet) (β : ℝ), IsJet J →
      ∃ Gs Us Uss J1x J2y : N3 → ℝ,
        LD es (Gq β J) Gs ∧ LD es (Uq J) Us ∧ LD es Us Uss ∧
        LD ex (J1q β J) J1x ∧ LD ey (J2q β J) J2y ∧
        ∀ z, Sk β J z = Gs z - Uss z + J1x z + J2y z
          - (6 * J.f z - 4 * β * Bq J z) * J.p z ^ 2 * J.v z ^ 2) ∧
    -- (2) divergence-form Liouville theorem with a bounded transverse flux
    (∀ (D G Gs U Us Uss J1 J1x J2 J2y F Fx Fy m1 m2 : N3 → ℝ) (β δ K M2 : ℝ),
      0 < δ →
      LD es G Gs → LD es U Us → LD es Us Uss → LD ex J1 J1x → LD ey J2 J2y →
      LD ex F Fx → LD ey F Fy →
      (∀ g ∈ [D, G, Gs, U, Us, Uss, J1, J1x, J2, J2y, F, Fx, Fy, m1, m2], Continuous g ∧ Bd g) →
      (∀ z, J1 z = 2 * β * Fx z - D z * m1 z) → (∀ z, J2 z = 2 * β * Fy z - D z * m2 z) →
      (∀ z, 0 ≤ D z) → (∀ z, G z ^ 2 ≤ K ^ 2 * D z) → (∀ z, |F z| ≤ M2 * D z) →
      (∀ z, δ * D z ≤ Gs z - Uss z + J1x z + J2y z) →
      ∀ z, D z = 0) ∧
    -- (3) Theorem B
    (∀ (J : Jet) (β δ C : ℝ), IsJet J → 0 < δ →
      (∀ g ∈ J.all, Continuous g ∧ ∀ z, |g z| ≤ C) →
      (∀ z, 0 < J.p z) →
      (∀ z, 0 ≤ Sk β J z) →
      (∀ z, δ ≤ 6 * J.f z - 4 * β * Bq J z) →
      ∀ z, J.v z = 0) := by
  sorry

end WeightedHyperplane
