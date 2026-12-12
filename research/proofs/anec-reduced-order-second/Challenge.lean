import Mathlib

open Real MeasureTheory
open scoped ContDiff

noncomputable section
namespace MasterConjecture

/-! ### Coordinate differential geometry on `ℝ⁴` (coordinates `x 0 = t`, `x 1, x 2, x 3` spatial).
Signature `(-+++)`, curvature conventions of Misner–Thorne–Wheeler. -/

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

/-- Riemann tensor `R^a_{bcd} = ∂_c Γ^a_{bd} - ∂_d Γ^a_{bc} + Γ^a_{ce} Γ^e_{bd} - Γ^a_{de} Γ^e_{bc}`. -/
def Riem (g : Metric) (x : Pt) (a b c d : Fin 4) : ℝ :=
  pd c (fun y => Gam g y a b d) x - pd d (fun y => Gam g y a b c) x +
    ∑ e, (Gam g x a c e * Gam g x e b d - Gam g x a d e * Gam g x e b c)

/-- Ricci tensor `R_bd = R^c_{bcd}`. -/
def Ric (g : Metric) (x : Pt) (b d : Fin 4) : ℝ := ∑ c, Riem g x c b c d

/-- Scalar curvature `R = g^{ab} R_ab`. -/
def scal (g : Metric) (x : Pt) : ℝ := ∑ i, ∑ j, (g x)⁻¹ i j * Ric g x i j

/-- Einstein tensor `G_ab = R_ab - ½ R g_ab`. -/
def Ein (g : Metric) (x : Pt) (i j : Fin 4) : ℝ := Ric g x i j - scal g x / 2 * g x i j

/-- Covariant Hessian of a scalar, `∇_i ∇_j f = ∂_i ∂_j f - Γ^k_{ij} ∂_k f`. -/
def hess (g : Metric) (f : Pt → ℝ) (x : Pt) (i j : Fin 4) : ℝ :=
  pd i (pd j f) x - ∑ k, Gam g x k i j * pd k f x

/-- d'Alembertian of a scalar, `□f = g^{ab} ∇_a ∇_b f`. -/
def box (g : Metric) (f : Pt → ℝ) (x : Pt) : ℝ := ∑ i, ∑ j, (g x)⁻¹ i j * hess g f x i j

/-- `⁽¹⁾H_ab = 2 ∇_a ∇_b R - 2 g_ab □R + ½ g_ab R² - 2 R R_ab`
(the metric variation of `∫ R² √-g`; conserved). -/
def H1 (g : Metric) (x : Pt) (i j : Fin 4) : ℝ :=
  2 * hess g (scal g) x i j - 2 * g x i j * box g (scal g) x
    + g x i j * scal g x ^ 2 / 2 - 2 * scal g x * Ric g x i j

/-- `⁽³⁾H_ab = R_a^c R_cb - ⅔ R R_ab - ½ R_cd R^cd g_ab + ¼ R² g_ab`
(conserved in conformally flat spacetimes). -/
def H3 (g : Metric) (x : Pt) (i j : Fin 4) : ℝ :=
  (∑ c, ∑ e, (g x)⁻¹ c e * Ric g x i c * Ric g x e j) - 2 / 3 * scal g x * Ric g x i j
    - 1 / 2 * (∑ c, ∑ d, ∑ e, ∑ f, (g x)⁻¹ c e * (g x)⁻¹ d f * Ric g x c d * Ric g x e f) * g x i j
    + 1 / 4 * scal g x ^ 2 * g x i j

/-- Anomaly-induced stress tensor of conformal fields in a conformally flat spacetime
(units `8πG = 1`): `T^Q_ab = -(α/6) ⁽¹⁾H_ab - β ⁽³⁾H_ab`. -/
def TQ (α β : ℝ) (g : Metric) (x : Pt) (i j : Fin 4) : ℝ :=
  -(α / 6) * H1 g x i j - β * H3 g x i j

/-- Perfect fluid `T_ab = (ρ + p) u_a u_b + p g_ab`, with `u_a = g_ab u^b`. -/
def fluid (g : Metric) (ρ p : Pt → ℝ) (u : Pt → Fin 4 → ℝ) (x : Pt) (i j : Fin 4) : ℝ :=
  (ρ x + p x) * (∑ c, g x i c * u x c) * (∑ c, g x j c * u x c) + p x * g x i j

/-- `k^b ∇_b k^a = k^b ∂_b k^a + Γ^a_{bc} k^b k^c` for a vector field `k`. -/
def geodAccel (g : Metric) (k : Pt → Fin 4 → ℝ) (x : Pt) (i : Fin 4) : ℝ :=
  (∑ b, k x b * pd b (fun y => k y i) x) + ∑ b, ∑ c, Gam g x i b c * k x b * k x c

/-! ### The spatially flat FRW metric -/

/-- `g = diag(-1, a(t)², a(t)², a(t)²)`. -/
def frw (a : ℝ → ℝ) : Metric :=
  fun x => Matrix.diagonal ![-1, a (x 0) ^ 2, a (x 0) ^ 2, a (x 0) ^ 2]

/-- Comoving four-velocity `u = ∂_t`. -/
def uCom : Pt → Fin 4 → ℝ := fun _ => ![1, 0, 0, 0]

/-- Radiation: perfect fluid with `ρ = ρr / a⁴`, `p = ρ / 3`, comoving. -/
def Trad (ρr : ℝ) (a : ℝ → ℝ) : Pt → Fin 4 → Fin 4 → ℝ :=
  fluid (frw a) (fun x => ρr / a (x 0) ^ 4) (fun x => ρr / a (x 0) ^ 4 / 3) uCom

/-- Null vector field `k = (1/a) ∂_t + (1/a²) ∂_x`. -/
def kvec (a : ℝ → ℝ) : Pt → Fin 4 → ℝ :=
  fun x => ![1 / a (x 0), 1 / a (x 0) ^ 2, 0, 0]

/-! ### The semiclassical model, curves, geodesics, achronality, ANEC -/

/-- Stress tensor of the model: classical radiation plus the anomaly-induced tensor of conformal
fields, `T_ab = T^rad_ab + T^Q_ab`. -/
def stress (α β ρr : ℝ) (a : ℝ → ℝ) (x : Pt) (i j : Fin 4) : ℝ :=
  Trad ρr a x i j + TQ α β (frw a) x i j

/-- Semiclassical Einstein equation `G_ab = T_ab` (units `8πG = 1`): all sixteen components at
every point of the chart. -/
def SemiclassicalEq (α β ρr : ℝ) (a : ℝ → ℝ) : Prop :=
  ∀ (x : Pt) (i j : Fin 4), Ein (frw a) x i j = stress α β ρr a x i j

/-- Velocity components `dΓ^i/dl` of a curve `Γ` in the chart. -/
def vel (Γ : ℝ → Pt) (l : ℝ) : Fin 4 → ℝ := fun i => deriv (fun s => Γ s i) l

/-- `Γ` is an affinely parametrised geodesic of `g` defined for every real value of the affine
parameter (complete in both directions): `d²Γ^i/dl² + Γ^i_{bc} (dΓ^b/dl) (dΓ^c/dl) = 0`. -/
def IsCompleteGeodesic (g : Metric) (Γ : ℝ → Pt) : Prop :=
  ∀ (l : ℝ) (i : Fin 4), DifferentiableAt ℝ (fun s => Γ s i) l ∧
    HasDerivAt (fun s => vel Γ s i)
      (-(∑ b, ∑ c, Gam g (Γ l) i b c * vel Γ l b * vel Γ l c)) l

/-- `Γ` is a null curve of `g` with nowhere vanishing tangent. -/
def IsNull (g : Metric) (Γ : ℝ → Pt) : Prop :=
  ∀ l : ℝ, vel Γ l ≠ 0 ∧ ∑ i, ∑ j, g (Γ l) i j * vel Γ l i * vel Γ l j = 0

/-- `c` restricted to `[s₁, s₂]` is an absolutely continuous curve that is almost everywhere
future-directed (`dt/ds > 0`) and timelike (`g_ab c'^a c'^b < 0`) for `g`. -/
def IsTimelikeFD (g : Metric) (c : ℝ → Pt) (s₁ s₂ : ℝ) : Prop :=
  (∀ i : Fin 4, AbsolutelyContinuousOnInterval (fun s => c s i) s₁ s₂) ∧
  ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ →
    0 < vel c s 0 ∧ ∑ i, ∑ j, g (c s) i j * vel c s i * vel c s j < 0

/-- `Γ` is achronal: no future-directed timelike curve joins two of its points. -/
def Achronal (g : Metric) (Γ : ℝ → Pt) : Prop :=
  ∀ (c : ℝ → Pt) (s₁ s₂ : ℝ), s₁ < s₂ → IsTimelikeFD g c s₁ s₂ →
    ¬ (c s₁ ∈ Set.range Γ ∧ c s₂ ∈ Set.range Γ)

/-- `S_ab (dΓ^a/dl) (dΓ^b/dl)` along `Γ`, for a tensor field `S_ab`. -/
def along (S : Pt → Fin 4 → Fin 4 → ℝ) (Γ : ℝ → Pt) (l : ℝ) : ℝ :=
  ∑ i, ∑ j, S (Γ l) i j * vel Γ l i * vel Γ l j

/-- The ANEC integral `∫ T_ab k^a k^b dl` over the whole affine parameter line. -/
def anec (T : Pt → Fin 4 → Fin 4 → ℝ) (Γ : ℝ → Pt) : ℝ := ∫ l, along T Γ l

/-! ### The cosh bounce -/

/-- Bounce rate `h = 1/√(2α)`. -/
def hC (α : ℝ) : ℝ := 1 / Real.sqrt (2 * α)

/-- Scale factor `a(t) = cosh (h t)`. -/
def aC (α : ℝ) : ℝ → ℝ := fun t => Real.cosh (hC α * t)

/-- The null curve through the origin in the `x`-direction, in its affine parameter `l`:
`t(l) = arsinh (h l) / h`, `x(l) = arctan (h l) / h`. -/
def gamC (α : ℝ) : ℝ → Pt :=
  fun l => ![Real.arsinh (hC α * l) / hC α, Real.arctan (hC α * l) / hC α, 0, 0]

/-! ### The Master Conjecture `MC[T, A]` (model classes on the chart) -/

/-- A stress tensor field in the chart: the components `T_ab(x)`. -/
abbrev Stress := Pt → Fin 4 → Fin 4 → ℝ

/-- The spacetimes of the Master Conjecture: smooth metric fields on the chart `ℝ⁴`, of Lorentzian
signature `(-+++)` at every point (congruent to `diag(-1, 1, 1, 1)`; hence symmetric and
invertible), and time-oriented by the coordinate `x 0` (`g^{00} < 0`: `dt` is timelike, so
`dt/ds > 0` selects one half of the timelike cone, as `IsTimelikeFD` presupposes). -/
structure IsSpacetime (g : Metric) : Prop where
  smooth : ∀ i j : Fin 4, ContDiff ℝ ∞ (fun x => g x i j)
  lorentz : ∀ x : Pt, ∃ P : Matrix (Fin 4) (Fin 4) ℝ,
    P.transpose * g x * P = Matrix.diagonal ![-1, 1, 1, 1]
  time : ∀ x : Pt, (g x)⁻¹ 0 0 < 0

/-- Covariant divergence `∇^a S_ab = g^{ac} (∂_c S_ab - Γ^d_{ca} S_db - Γ^d_{cb} S_ad)`. -/
def divS (g : Metric) (S : Stress) (x : Pt) (b : Fin 4) : ℝ :=
  ∑ a, ∑ c, (g x)⁻¹ a c *
    (pd c (fun y => S y a b) x - (∑ d, Gam g x d c a * S x d b) - ∑ d, Gam g x d c b * S x a d)

/-- `S` is a smooth, symmetric, covariantly conserved tensor field for `g`. -/
structure IsStressTensor (g : Metric) (S : Stress) : Prop where
  smooth : ∀ i j : Fin 4, ContDiff ℝ ∞ (fun x => S x i j)
  symm : ∀ (x : Pt) (i j : Fin 4), S x i j = S x j i
  conserved : ∀ (x : Pt) (b : Fin 4), divS g S x b = 0

/-- A matter law: the set `T g` of stress tensors admitted on the metric `g`. -/
abbrev MatterLaw := Metric → Set Stress

/-- An admissibility criterion: a predicate on pairs (metric, stress tensor). -/
abbrev Admissibility := Metric → Stress → Prop

/-- Einstein equation `G_ab = S_ab` (units `8πG = 1`): all sixteen components at every point. -/
def FieldEq (g : Metric) (S : Stress) : Prop := ∀ (x : Pt) (i j : Fin 4), Ein g x i j = S x i j

/-- **The Master Conjecture `MC[T, A]`**: on every spacetime `g` with a stress tensor `S ∈ T g`
solving the Einstein equation and admissible for `A`, every affinely complete, achronal null
geodesic along which `S_ab k^a k^b` is integrable has non-negative ANEC integral. -/
def MC (T : MatterLaw) (A : Admissibility) : Prop :=
  ∀ (g : Metric) (S : Stress) (Γ : ℝ → Pt),
    IsSpacetime g → S ∈ T g → FieldEq g S → A g S →
    IsCompleteGeodesic g Γ → IsNull g Γ → Achronal g Γ →
    Integrable (along S Γ) → 0 ≤ anec S Γ

/-- The broadest matter law: every smooth symmetric conserved tensor. -/
def T_any : MatterLaw := fun g => {S | IsStressTensor g S}

/-- No admissibility restriction. -/
def A_true : Admissibility := fun _ _ => True

/-- Pointwise null energy condition: `S_ab v^a v^b ≥ 0` for every null vector `v` at every point. -/
def NEC (g : Metric) (S : Stress) : Prop :=
  ∀ (x : Pt) (v : Fin 4 → ℝ), ∑ i, ∑ j, g x i j * v i * v j = 0 →
    0 ≤ ∑ i, ∑ j, S x i j * v i * v j

/-- Classical matter: stress tensors obeying the pointwise null energy condition. -/
def T_clNEC : MatterLaw := fun g => {S | IsStressTensor g S ∧ NEC g S}

/-- `g` is locally conformally flat: the pull-back of `Ω² η` (`η = diag(-1, 1, 1, 1)`) under a
smooth map `φ : ℝ⁴ → ℝ⁴`, with `Ω > 0` smooth. -/
def ConfFlat (g : Metric) : Prop :=
  ∃ (Ω : Pt → ℝ) (φ : Pt → Pt), (∀ x, 0 < Ω x) ∧ ContDiff ℝ ∞ Ω ∧
    (∀ a : Fin 4, ContDiff ℝ ∞ (fun x => φ x a)) ∧
    ∀ (x : Pt) (i j : Fin 4), g x i j = Ω x ^ 2 * ∑ a, ∑ b,
      (Matrix.diagonal ![-1, 1, 1, 1] : Matrix (Fin 4) (Fin 4) ℝ) a b *
        pd i (fun y => φ y a) x * pd j (fun y => φ y b) x

/-- The conformal-anomaly model with coefficients `α, β`: on a conformally flat `g`, the stress
tensors `S = S_cl + T^Q[α, β; g]` with `S_cl` classical matter obeying the null energy condition and
`T^Q = -(α/6) ⁽¹⁾H - β ⁽³⁾H`. -/
def T_anom (α β : ℝ) : MatterLaw := fun g =>
  {S | ConfFlat g ∧ IsStressTensor g S ∧
    ∃ Scl : Stress, Scl ∈ T_clNEC g ∧ ∀ (x : Pt) (i j : Fin 4), S x i j = Scl x i j + TQ α β g x i j}


/-! ### Rung M3 at second order on general backgrounds (lane RO2) -/

/-- `|Ric v|² = g^{ce} (R_{ic} v^i) (R_{ej} v^j)`: the squared `g`-norm of the covector `Ric(v, ·)`
at `x`. -/
def ricSqV (g : Metric) (x : Pt) (v : Fin 4 → ℝ) : ℝ :=
  ∑ c, ∑ e, (g x)⁻¹ c e * (∑ i, Ric g x i c * v i) * (∑ j, Ric g x e j * v j)

/-- **Rung M3 at second order, general backgrounds.**
(1) On any metric and any null vector `v`:
`T^Q_ab v^a v^b = -(α/3) (v^a v^b ∇_a ∇_b R - R R_vv) - β (|Ric v|² - (2/3) R R_vv)`.
(2) Hence on shell (`G = S`, `S = S_cl + T^Q[α, β; g]`), along a complete null geodesic `Γ`: the
curvature scalar is twice differentiable along `Γ` and
`(1 - (α/3 + 2β/3) R) S_kk = S_cl,kk - (α/3) d²R/dl² - β |Ric k|²` at every point of `Γ`.
(3) `β = 0`, any metric, exact (no expansion): if `S_cl,kk ≥ 0` along `Γ`, the effective coupling
`1 - (α/3) R` is positive along `Γ`, and `Γ` carries a globally defined differentiable `θ` with
`θ' ≤ -θ²/2 - R_kk` (a regular expansion), then `θ = 0`, `S_kk = 0`, `S_cl,kk = 0`, `α dR/dl = 0`
along `Γ` and the ANEC integral is `0`.
(3') In particular for the ladder's law `T_anom α 0`: the ANEC integral is `0`.
(4) Second-order kernel for a one-parameter family (`ε` = expansion parameter, `l` = affine
parameter; `κ = S_kk`, `ν = S_cl,kk`, `r2 = d²R/dl²`, `p = |Ric k|²`, `c` the coefficient of `S_kk`,
related for `0 < ε < ε₀` by the identity (2) with `α, β` replaced by `ε α, ε β`; `ν ≥ -C ε³`, where
`C = 0` for exact solutions of `G = S_cl + ε T^Q[g]` and `C > 0` allows the equation truncated at
second order). If `κ = ε κ1 + ε² κ2 + o(ε²)`, `r2 = d0 + ε d1 + o(ε)`, `p = ε p1 + o(ε)`, `c → c0`
pointwise as `ε → 0+`, then `κ1 + (α/3) d0 ≥ 0`; where this vanishes,
`κ2 + (α/3) d1 - c0 κ1 + β p1 ≥ 0`; and if `κ1 = 0`, `d0 = 0`, `p1 = 0` on the whole line and `d1` is
the second derivative of a bounded function (the first-order curvature scalar along the line), then
the second-order ANEC coefficient `∫ κ2` is `≥ 0`. -/
theorem ro_second_order_rung :
    -- (1) the anomaly tensor on a null vector, any metric
    (∀ (α β : ℝ) (g : Metric) (x : Pt) (v : Fin 4 → ℝ),
      ∑ i, ∑ j, g x i j * v i * v j = 0 →
      ∑ i, ∑ j, TQ α β g x i j * v i * v j =
        -(α / 3) * ((∑ i, ∑ j, hess g (scal g) x i j * v i * v j)
            - scal g x * ∑ i, ∑ j, Ric g x i j * v i * v j)
        - β * (ricSqV g x v - 2 / 3 * scal g x * ∑ i, ∑ j, Ric g x i j * v i * v j)) ∧
    -- (2) on shell along a complete null geodesic
    (∀ (α β : ℝ) (g : Metric) (S Scl : Stress) (Γ : ℝ → Pt), IsSpacetime g → FieldEq g S →
      (∀ (x : Pt) (i j : Fin 4), S x i j = Scl x i j + TQ α β g x i j) →
      IsCompleteGeodesic g Γ → IsNull g Γ →
      (∀ l, DifferentiableAt ℝ (fun s => scal g (Γ s)) l) ∧
      (∀ l, DifferentiableAt ℝ (deriv (fun s => scal g (Γ s))) l) ∧
      (∀ l, (1 - (α / 3 + 2 * β / 3) * scal g (Γ l)) * along S Γ l =
        along Scl Γ l - α / 3 * deriv (deriv (fun s => scal g (Γ s))) l
          - β * ricSqV g (Γ l) (vel Γ l))) ∧
    -- (3) β = 0: positive effective coupling, exact rigidity
    (∀ (α : ℝ) (g : Metric) (S Scl : Stress) (Γ : ℝ → Pt) (θ : ℝ → ℝ), IsSpacetime g →
      FieldEq g S → (∀ (x : Pt) (i j : Fin 4), S x i j = Scl x i j + TQ α 0 g x i j) →
      IsCompleteGeodesic g Γ → IsNull g Γ → (∀ l, 0 ≤ along Scl Γ l) →
      (∀ l, 0 < 1 - α / 3 * scal g (Γ l)) →
      Differentiable ℝ θ → (∀ l, deriv θ l ≤ -(θ l) ^ 2 / 2 - along (Ric g) Γ l) →
      (∀ l, θ l = 0) ∧ (∀ l, along S Γ l = 0) ∧ (∀ l, along Scl Γ l = 0) ∧
      (∀ l, α * deriv (fun s => scal g (Γ s)) l = 0) ∧ anec S Γ = 0) ∧
    -- (3') the ladder's law `T_anom α 0`
    (∀ (α : ℝ) (g : Metric) (S : Stress) (Γ : ℝ → Pt) (θ : ℝ → ℝ), IsSpacetime g →
      S ∈ T_anom α 0 g → FieldEq g S → IsCompleteGeodesic g Γ → IsNull g Γ →
      (∀ l, 0 < 1 - α / 3 * scal g (Γ l)) →
      Differentiable ℝ θ → (∀ l, deriv θ l ≤ -(θ l) ^ 2 / 2 - along (Ric g) Γ l) →
      anec S Γ = 0) ∧
    -- (4) second-order kernel
    (∀ (α β ε₀ : ℝ) (κ ν r2 p c : ℝ → ℝ → ℝ) (κ1 κ2 d0 d1 p1 c0 : ℝ → ℝ), 0 < ε₀ →
      (∀ ε l, 0 < ε → ε < ε₀ →
        (1 - ε * c ε l) * κ ε l = ν ε l - ε * (α / 3) * r2 ε l - ε * β * p ε l) →
      (∀ l, ∃ C : ℝ, ∀ ε, 0 < ε → ε < ε₀ → -(C * ε ^ 3) ≤ ν ε l) →
      (∀ l, Filter.Tendsto (fun ε => (κ ε l - ε * κ1 l - ε ^ 2 * κ2 l) / ε ^ 2)
        (nhdsWithin 0 (Set.Ioi 0)) (nhds 0)) →
      (∀ l, Filter.Tendsto (fun ε => (r2 ε l - d0 l - ε * d1 l) / ε)
        (nhdsWithin 0 (Set.Ioi 0)) (nhds 0)) →
      (∀ l, Filter.Tendsto (fun ε => p ε l / ε) (nhdsWithin 0 (Set.Ioi 0)) (nhds (p1 l))) →
      (∀ l, Filter.Tendsto (fun ε => c ε l) (nhdsWithin 0 (Set.Ioi 0)) (nhds (c0 l))) →
      (∀ l, 0 ≤ κ1 l + α / 3 * d0 l) ∧
      (∀ l, κ1 l + α / 3 * d0 l = 0 → 0 ≤ κ2 l + α / 3 * d1 l - c0 l * κ1 l + β * p1 l) ∧
      (∀ (R1 dR1 : ℝ → ℝ) (C : ℝ), (∀ l, κ1 l = 0) → (∀ l, d0 l = 0) → (∀ l, p1 l = 0) →
        (∀ l, HasDerivAt R1 (dR1 l) l) → (∀ l, HasDerivAt dR1 (d1 l) l) →
        (∀ l, |R1 l| ≤ C) → Integrable d1 → Integrable κ2 → 0 ≤ ∫ l, κ2 l)) := by
  sorry

end MasterConjecture
