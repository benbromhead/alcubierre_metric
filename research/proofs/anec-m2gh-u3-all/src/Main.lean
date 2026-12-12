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

/-! ### Rung M2 over the whole `(α, β)` plane: additional definitions -/

/-- Weak energy condition: `S_ab v^a v^b ≥ 0` for every causal (timelike or null) vector `v`. -/
def WEC (g : Metric) (S : Stress) : Prop :=
  ∀ (x : Pt) (v : Fin 4 → ℝ), ∑ i, ∑ j, g x i j * v i * v j ≤ 0 →
    0 ≤ ∑ i, ∑ j, S x i j * v i * v j

/-- Classical matter obeying the weak energy condition. -/
def T_clWEC : MatterLaw := fun g => {S | IsStressTensor g S ∧ WEC g S}

/-- The conformal-anomaly model whose classical part obeys the weak energy condition:
`S = S_cl + T^Q[α, β; g]` on a conformally flat `g`, with `S_cl ∈ T_clWEC g`. -/
def T_anomW (α β : ℝ) : MatterLaw := fun g =>
  {S | ConfFlat g ∧ IsStressTensor g S ∧
    ∃ Scl : Stress, Scl ∈ T_clWEC g ∧ ∀ (x : Pt) (i j : Fin 4), S x i j = Scl x i j + TQ α β g x i j}

/-- Admissibility criterion "the metric is a spatially flat FRW metric of the chart". -/
def A_frw : Admissibility := fun g _ =>
  ∃ a : ℝ → ℝ, ContDiff ℝ ∞ a ∧ (∀ t, 0 < a t) ∧ g = frw a

/-! ### Global hyperbolicity (verbatim from the locked Challenge of `anec-m2-globally-hyperbolic`) -/

/-- `c` restricted to `[s₁, s₂]` is an absolutely continuous curve that is almost everywhere
future-directed (`dt/ds > 0`) and causal (`g_ab c'^a c'^b ≤ 0`) for `g`. -/
def IsCausalFD (g : Metric) (c : ℝ → Pt) (s₁ s₂ : ℝ) : Prop :=
  (∀ i : Fin 4, AbsolutelyContinuousOnInterval (fun s => c s i) s₁ s₂) ∧
  ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ →
    0 < vel c s 0 ∧ ∑ i, ∑ j, g (c s) i j * vel c s i * vel c s j ≤ 0

/-- The coordinate `x 0` is a Cauchy time function of the chart: every future-directed causal curve
(parametrised by `ℝ`, causal on every compact parameter interval) along which `x 0` stays bounded
above has a future end point in the chart, and every such curve along which `x 0` stays bounded
below has a past end point. Equivalently: every causal curve without future end point reaches
arbitrarily late values of `x 0` and every causal curve without past end point arbitrarily early
ones, so each level set of `x 0` is met exactly once by every inextendible causal curve. -/
def CauchyTime (g : Metric) : Prop :=
  ∀ c : ℝ → Pt, (∀ s₁ s₂ : ℝ, s₁ < s₂ → IsCausalFD g c s₁ s₂) →
    (BddAbove (Set.range fun s => c s 0) → ∃ p : Pt, Filter.Tendsto c Filter.atTop (nhds p)) ∧
    (BddBelow (Set.range fun s => c s 0) → ∃ p : Pt, Filter.Tendsto c Filter.atBot (nhds p))

/-- Admissibility criterion "globally hyperbolic, with the chart time `x 0` a Cauchy time
function". -/
def A_gh : Admissibility := fun g _ => CauchyTime g

/-- The conformal-anomaly model whose classical part is a non-negative cosmological constant only:
the members `S = -Λ g + T^Q[α, β; g]`, `Λ ≥ 0`, of the weak-energy law. -/
def T_anomL (α β : ℝ) : MatterLaw := fun g =>
  {S | S ∈ T_anomW α β g ∧
    ∃ Λ : ℝ, 0 ≤ Λ ∧ ∀ (x : Pt) (i j : Fin 4), S x i j = -Λ * g x i j + TQ α β g x i j}

/-! ## Proof
### ODE-level definitions (as in the verified projects) -/

/-- Hubble rate `H = ȧ/a` of a scale factor `a(t)` (cosmic time). -/
def hub (a : ℝ → ℝ) (t : ℝ) : ℝ := deriv a t / a t

/-! ### Proof -/

/-- Lift of a function of time to the chart. -/
def lift (F : ℝ → ℝ) : Pt → ℝ := fun y => F (y 0)

lemma pd_lift (F : ℝ → ℝ) (μ : Fin 4) :
    pd μ (lift F) = lift (if μ = 0 then deriv F else fun _ => 0) := by
  funext x
  unfold pd lift
  split_ifs with h
  · subst h; simp
  · have : ∀ s, Function.update x μ s 0 = x 0 := fun s => Function.update_of_ne (Ne.symm h) _ _
    simp [this]

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

lemma hub_contDiff : ContDiff ℝ ∞ (hub a) :=
  ((contDiff_infty_iff_deriv.1 ha).2).div ha (fun t => (hpos t).ne')

lemma hasDerivAt_a (t : ℝ) : HasDerivAt a (hub a t * a t) t := by
  have h := ((contDiff_infty_iff_deriv.1 ha).1 t).hasDerivAt
  have e : hub a t * a t = deriv a t := by unfold hub; field_simp [(hpos t).ne']
  rwa [e]

lemma hasDerivAt_hub (t : ℝ) : HasDerivAt (hub a) (deriv (hub a) t) t :=
  ((contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).1 t).hasDerivAt

lemma hasDerivAt_hub1 (t : ℝ) : HasDerivAt (deriv (hub a)) (deriv (deriv (hub a)) t) t :=
  ((contDiff_infty_iff_deriv.1 (contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2).1 t).hasDerivAt

lemma hasDerivAt_hub2 (t : ℝ) :
    HasDerivAt (deriv (deriv (hub a))) (deriv (deriv (deriv (hub a))) t) t :=
  ((contDiff_infty_iff_deriv.1 (contDiff_infty_iff_deriv.1
    (contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2).2).1 t).hasDerivAt

/-- Components of `k` and their time derivatives. -/
def kF (a : ℝ → ℝ) (t : ℝ) : Fin 4 → ℝ := ![1 / a t, 1 / a t ^ 2, 0, 0]

def dkF (a : ℝ → ℝ) (t : ℝ) : Fin 4 → ℝ := ![-(hub a t) / a t, -2 * hub a t / a t ^ 2, 0, 0]

end

open Filter
open scoped Topology

/-! ### Proof part 1: the field equations -/

/-- `tanh (h t)` written as `sinh / cosh`. -/
def Th (h t : ℝ) : ℝ := Real.sinh (h * t) / Real.cosh (h * t)

lemma hasDerivAt_cosh_mul (h t : ℝ) :
    HasDerivAt (fun t => Real.cosh (h * t)) (Real.sinh (h * t) * h) t :=
  (Real.hasDerivAt_cosh (h * t)).comp t (by simpa using (hasDerivAt_id t).const_mul h)

lemma hasDerivAt_sinh_mul (h t : ℝ) :
    HasDerivAt (fun t => Real.sinh (h * t)) (Real.cosh (h * t) * h) t :=
  (Real.hasDerivAt_sinh (h * t)).comp t (by simpa using (hasDerivAt_id t).const_mul h)

lemma hasDerivAt_Th (h t : ℝ) : HasDerivAt (Th h) (h * (1 - Th h t ^ 2)) t := by
  have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
  have key : HasDerivAt (fun t => Real.sinh (h * t) / Real.cosh (h * t)) _ t :=
    (hasDerivAt_sinh_mul h t).div (hasDerivAt_cosh_mul h t) hc
  refine key.congr_deriv ?_
  simp only [Th]; field_simp

lemma one_sub_Th_sq (h t : ℝ) : 1 - Th h t ^ 2 = 1 / Real.cosh (h * t) ^ 2 := by
  have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
  have e := Real.cosh_sq (h * t)
  unfold Th; field_simp; linarith

/-! ### Capstone part 1: curves with tangent `k` in a general flat FRW metric -/

section curve
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

lemma hasDerivAt_kF (t : ℝ) (i : Fin 4) : HasDerivAt (fun s => kF a s i) (dkF a t i) t := by
  have h : a t ≠ 0 := (hpos t).ne'
  have h0 : HasDerivAt (fun s => 1 / a s) (-(hub a t) / a t) t := by
    have := (hasDerivAt_a ha hpos t).inv h
    simp only [one_div]
    refine this.congr_deriv ?_
    field_simp
  have h1 : HasDerivAt (fun s => 1 / a s ^ 2) (-2 * hub a t / a t ^ 2) t := by
    have hp : HasDerivAt (fun s => a s ^ 2) (2 * a t ^ 2 * hub a t) t :=
      ((hasDerivAt_a ha hpos t).pow 2).congr_deriv (by ring)
    have := hp.inv (pow_ne_zero 2 h)
    simp only [one_div]
    refine this.congr_deriv ?_
    field_simp
  fin_cases i
  · exact h0
  · exact h1
  · exact hasDerivAt_const t 0
  · exact hasDerivAt_const t 0

variable {τ ξ : ℝ → ℝ} (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l)
  (hξ : ∀ l, HasDerivAt ξ (1 / a (τ l) ^ 2) l)
include hτ hξ

omit ha hpos in
lemma vel_curve (l : ℝ) :
    vel (fun l => ![τ l, ξ l, 0, 0]) l = kvec a (![τ l, ξ l, 0, 0]) := by
  funext i
  fin_cases i
  · exact (hτ l).deriv
  · exact (hξ l).deriv
  · exact deriv_const l 0
  · exact deriv_const l 0

end curve

/-! ### Capstone part 2: the cosh bounce -/

lemma contDiff_cosh_mul (h : ℝ) : ContDiff ℝ ∞ (fun t => Real.cosh (h * t)) :=
  Real.contDiff_cosh.comp (contDiff_const.mul contDiff_id)

/-! ### Capstone part 3: achronality -/

/-- An absolutely continuous function with a.e. negative derivative strictly decreases. -/
lemma ac_lt {F : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hF : AbsolutelyContinuousOnInterval F a b)
    (hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc a b → deriv F s < 0) : F b < F a := by
  have hGi : Integrable (deriv F) (volume.restrict (Set.Ioc a b)) := by
    have := hF.intervalIntegrable_deriv
    rwa [intervalIntegrable_iff_integrableOn_Ioc_of_le hab.le] at this
  have hint : (∫ s in Set.Ioc a b, deriv F s) = F b - F a := by
    rw [← intervalIntegral.integral_of_le hab.le]
    exact hF.integral_deriv_eq_sub
  have hneg' : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), deriv F s < 0 := by
    rw [ae_restrict_iff' measurableSet_Ioc]
    filter_upwards [hneg] with s hs hs'
    exact hs (Set.Ioc_subset_Icc_self hs')
  have hpos : 0 < ∫ s in Set.Ioc a b, (-(deriv F)) s := by
    rw [integral_pos_iff_support_of_nonneg_ae
      (hneg'.mono fun s hs => by simpa using hs.le) hGi.neg]
    by_contra h0
    have h1 : (volume.restrict (Set.Ioc a b)) (Function.support (-(deriv F))) = 0 :=
      le_antisymm (not_lt.mp h0) bot_le
    have h2 : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), s ∉ Function.support (-(deriv F)) :=
      measure_eq_zero_iff_ae_notMem.mp h1
    have h3 : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), False := by
      filter_upwards [h2, hneg'] with s hs1 hs2
      exact hs1 (by simpa [Function.mem_support] using hs2.ne)
    rw [Filter.eventually_false_iff_eq_bot, ae_eq_bot, Measure.restrict_eq_zero,
      Real.volume_Ioc, ENNReal.ofReal_eq_zero] at h3
    linarith
  have e : (∫ s in Set.Ioc a b, (-(deriv F)) s) = -∫ s in Set.Ioc a b, deriv F s :=
    integral_neg _
  rw [e, hint] at hpos
  linarith

/-! ### Capstone part 4: the ANEC integral -/

/-! ### Assembly -/

/-! ### Master Conjecture: proofs -/

lemma contDiff_coord (k : Fin 4) : ContDiff ℝ ∞ (fun y : Pt => y k) :=
  (contDiff_pi (𝕜 := ℝ) (Φ := fun x : Pt => x)).1 contDiff_id k

lemma pd_coord (k μ : Fin 4) (x : Pt) :
    pd μ (fun y : Pt => y k) x = if μ = k then 1 else 0 := by
  unfold pd
  split_ifs with h
  · subst h; simp
  · have : ∀ s, Function.update x μ s k = x k := fun s => Function.update_of_ne (Ne.symm h) _ _
    simp [this]

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

end

/-! ## M2 classification: proofs
### A. The classical part `Ein − TQ` on flat FRW -/

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

end

/-! ### B. Null rays of a chart with `a ≥ 1`: affine parameter and the ANEC integral -/

/-! ### C. The profile `cosh(m t)^(h/m)` and the flat FRW witnesses -/

lemma Th_sq_lt (m t : ℝ) : Th m t ^ 2 < 1 := by
  have h1 := one_sub_Th_sq m t
  have h2 : 0 < 1 / Real.cosh (m * t) ^ 2 := by
    have := Real.cosh_pos (m * t)
    positivity
  linarith

lemma Th_abs (m t : ℝ) : |Th m t| ≤ 1 :=
  (sq_le_one_iff_abs_le_one _).mp (Th_sq_lt m t).le

/-! ### D. The static plane-symmetric metric `diag(-b(x¹)², 1, b², b²)` -/

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

end

/-! ### E. Static metric: spacetime, conservation, null rays, achronality -/

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

variable {τ ξ : ℝ → ℝ} (hτ : ∀ l, HasDerivAt τ (1 / b (τ l)) l)
  (hξ : ∀ l, HasDerivAt ξ (1 / b (τ l) ^ 2) l)
include hτ hξ

end

/-! ### F. The classical part on the static metric and the static witnesses -/

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

end

/-! ### G. The classification clauses with witnesses -/

/-! ### H. `α = 0` on flat FRW; no bounce for `α < 0` under the weak energy condition -/

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

end

/-! ## Stage 2a. The static AdS₃-sliced metric `diag(-b(x¹)² e^{-2x²}, 1, b², b² e^{-2x²})` -/

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

end

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma hasDerivAt_u (t : ℝ) : HasDerivAt (fun s => 1 / b s ^ 2) (-2 * hub b t / b t ^ 2) t := by
  have h : b t ≠ 0 := (hpos t).ne'
  have hp : HasDerivAt (fun s => b s ^ 2) (2 * b t ^ 2 * hub b t) t :=
    ((hasDerivAt_a hb hpos t).pow 2).congr_deriv (by ring)
  have := hp.inv (pow_ne_zero 2 h)
  simp only [one_div]
  refine this.congr_deriv ?_
  field_simp

end

/-! ### AdS₃-sliced metric: classical part, conservation, energy conditions -/

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

end

/-- `u = 1/b²`. -/
def uf (b : ℝ → ℝ) (s : ℝ) : ℝ := 1 / b s ^ 2

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma contDiff_uf : ContDiff ℝ ∞ (uf b) :=
  contDiff_const.div (hb.pow 2) (fun t => pow_ne_zero 2 (hpos t).ne')

end

/-! ### Null rays with `a ≥ m₀ > 0` (generalisation of part B) -/

lemma exists_tau' {a : ℝ → ℝ} {m0 : ℝ} (hc : Continuous a) (hm : 0 < m0) (h1 : ∀ t, m0 ≤ a t) :
    ∃ τ : ℝ → ℝ, (∀ l, HasDerivAt τ (1 / a (τ l)) l) ∧ Tendsto τ atTop atTop ∧
      Tendsto τ atBot atBot := by
  have hL : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, a s) (a t) t :=
    fun t => (hc.integral_hasStrictDerivAt 0 t).hasDerivAt
  set L : ℝ → ℝ := fun t => ∫ s in (0:ℝ)..t, a s with hLdef
  have hmono : StrictMono L :=
    strictMono_of_deriv_pos (fun t => by rw [(hL t).deriv]; linarith [h1 t])
  have hd : ∀ t, HasDerivAt (fun t => L t - m0 * t) (a t - m0 * 1) t :=
    fun t => (hL t).sub ((hasDerivAt_id' t).const_mul m0)
  have hsub : Monotone (fun t => L t - m0 * t) :=
    monotone_of_deriv_nonneg (fun t => (hd t).differentiableAt)
      (fun t => by rw [(hd t).deriv]; linarith [h1 t])
  have hL0 : L 0 = 0 := by simp [hLdef]
  have hge : ∀ t, 0 ≤ t → m0 * t ≤ L t := fun t ht => by
    have := hsub ht
    simp only [hL0] at this
    linarith
  have hle : ∀ t, t ≤ 0 → L t ≤ m0 * t := fun t ht => by
    have := hsub ht
    simp only [hL0] at this
    linarith
  have htop : Tendsto L atTop atTop :=
    tendsto_atTop_mono' atTop ((eventually_ge_atTop 0).mono hge) (tendsto_id.const_mul_atTop hm)
  have hbot : Tendsto L atBot atBot :=
    tendsto_atBot_mono' atBot ((eventually_le_atBot 0).mono hle) (tendsto_id.const_mul_atBot hm)
  have hcont : Continuous L := continuous_iff_continuousAt.2 fun t => (hL t).continuousAt
  have hsurj : Function.Surjective L := hcont.surjective htop hbot
  let e : ℝ ≃o ℝ := hmono.orderIsoOfSurjective L hsurj
  have he : ∀ l, L (e.symm l) = l := fun l => e.apply_symm_apply l
  refine ⟨e.symm, fun l => ?_, e.symm.tendsto_atTop, e.symm.tendsto_atBot⟩
  have hne : a (e.symm l) ≠ 0 := (lt_of_lt_of_le hm (h1 _)).ne'
  have := HasDerivAt.of_local_left_inverse (e.symm.continuous.continuousAt) (hL (e.symm l)) hne
    (Filter.Eventually.of_forall he)
  simpa [one_div] using this

/-! ### AdS₃-sliced metric: conformal flatness, the null geodesic, achronality -/

section
variable {b f s : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
  (hf : ∀ t, HasDerivAt f (1 / b t) t) (hcos : ∀ t, 0 < Real.cos (f t))
  (hs : ∀ l, HasDerivAt s (1 / b (s l)) l)
include hpos hf hcos hs

include hb in
include hb in
end

/-! ### The profile `b = b₀ cosh(c x¹)` on the AdS₃-sliced metric -/

section
variable {b0 c : ℝ} (hb0 : 0 < b0) (hc : 0 < c) (hbc : 1 < c ^ 2 * b0 ^ 2)
include hb0 hc

include hbc

end

/-! ## Stage 2b. Closed (k = +1) FRW on the hemisphere chart
`g = diag(-1, a²σ₁, a²σ₁σ₂, a²σ₁σ₂σ₃)`, `σ_i = 1 − tanh²(xⁱ)`, `a = a(x⁰)` -/

/-- Separable function `f₀(x⁰) f₁(x¹) f₂(x²) f₃(x³)`. -/
def sep (f0 f1 f2 f3 : ℝ → ℝ) : Pt → ℝ := fun y => f0 (y 0) * f1 (y 1) * f2 (y 2) * f3 (y 3)

lemma pd_sep (f0 f1 f2 f3 : ℝ → ℝ) (μ : Fin 4) :
    pd μ (sep f0 f1 f2 f3) = sep (if μ = 0 then deriv f0 else f0) (if μ = 1 then deriv f1 else f1)
      (if μ = 2 then deriv f2 else f2) (if μ = 3 then deriv f3 else f3) := by
  funext x
  unfold pd sep
  fin_cases μ
  · have h1 : ∀ s, Function.update x 0 s 1 = x 1 := fun s => Function.update_of_ne (by decide) _ _
    have h2 : ∀ s, Function.update x 0 s 2 = x 2 := fun s => Function.update_of_ne (by decide) _ _
    have h3 : ∀ s, Function.update x 0 s 3 = x 3 := fun s => Function.update_of_ne (by decide) _ _
    simp [h1, h2, h3]
  · have h0 : ∀ s, Function.update x 1 s 0 = x 0 := fun s => Function.update_of_ne (by decide) _ _
    have h2 : ∀ s, Function.update x 1 s 2 = x 2 := fun s => Function.update_of_ne (by decide) _ _
    have h3 : ∀ s, Function.update x 1 s 3 = x 3 := fun s => Function.update_of_ne (by decide) _ _
    simp [h0, h2, h3]
  · have h0 : ∀ s, Function.update x 2 s 0 = x 0 := fun s => Function.update_of_ne (by decide) _ _
    have h1 : ∀ s, Function.update x 2 s 1 = x 1 := fun s => Function.update_of_ne (by decide) _ _
    have h3 : ∀ s, Function.update x 2 s 3 = x 3 := fun s => Function.update_of_ne (by decide) _ _
    simp [h0, h1, h3]
  · have h0 : ∀ s, Function.update x 3 s 0 = x 0 := fun s => Function.update_of_ne (by decide) _ _
    have h1 : ∀ s, Function.update x 3 s 1 = x 1 := fun s => Function.update_of_ne (by decide) _ _
    have h2 : ∀ s, Function.update x 3 s 2 = x 2 := fun s => Function.update_of_ne (by decide) _ _
    simp [h0, h1, h2]

def gH0 (a : ℝ → ℝ) (i j : Fin 4) : ℝ → ℝ :=
  fun t => if i = j then (if i = 0 then -1 else a t ^ 2) else 0
section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

lemma deriv_gH0 (i j : Fin 4) :
    deriv (gH0 a i j) = fun t => if i = j ∧ i ≠ 0 then 2 * a t ^ 2 * hub a t else 0 := by
  funext t
  have h2 : HasDerivAt (fun s => a s ^ 2) (2 * a t ^ 2 * hub a t) t :=
    ((hasDerivAt_a ha hpos t).pow 2).congr_deriv (by ring)
  unfold gH0
  fin_cases i <;> fin_cases j <;> simp [h2.deriv]

end

/-! ### Closed FRW: diagonal tensors, energy conditions, conservation -/

lemma contDiff_sep {f0 f1 f2 f3 : ℝ → ℝ} (h0 : ContDiff ℝ ∞ f0) (h1 : ContDiff ℝ ∞ f1)
    (h2 : ContDiff ℝ ∞ f2) (h3 : ContDiff ℝ ∞ f3) : ContDiff ℝ ∞ (sep f0 f1 f2 f3) :=
  (((h0.comp (contDiff_coord 0)).mul (h1.comp (contDiff_coord 1))).mul
    (h2.comp (contDiff_coord 2))).mul (h3.comp (contDiff_coord 3))

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

lemma contDiff_gH0 (i j : Fin 4) : ContDiff ℝ ∞ (gH0 a i j) := by
  unfold gH0
  by_cases hij : i = j
  · by_cases hi : i = 0
    · simp only [hij.symm, hi, ite_true]; exact contDiff_const
    · simp only [hij.symm, hi, ite_true, ite_false]; exact ha.pow 2
  · simp only [hij, ite_false]; exact contDiff_const

end

/-! ### Closed FRW: conformal flatness (the standard map of the Einstein static universe to
Minkowski space, on the hemisphere `y₄ > 0`, for conformal time `|η| < π/2`) -/

/-- Pull-back of the Minkowski metric under the projective map `X = N / D` from the null cone
`⟨Z, Z⟩ = 0` of `ℝ^{2,4}`, `Z = (c, s, y₁, …, y₄)`, `N = (s, y₁, y₂, y₃)`, `D = c + y₄`. -/
lemma eta_sum (F G : Fin 4 → ℝ) :
    (∑ a, ∑ b, (Matrix.diagonal ![-1, 1, 1, 1] : Matrix (Fin 4) (Fin 4) ℝ) a b * F a * G b)
      = -(F 0 * G 0) + F 1 * G 1 + F 2 * G 2 + F 3 * G 3 := by
  simp [Fin.sum_univ_four, Matrix.diagonal_apply]

/-! ### Closed FRW: the null geodesic through the hemisphere centre, achronality -/

section
variable {a η τ : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
  (hη : ∀ t, HasDerivAt η (1 / a t) t) (hcos : ∀ t, 0 < Real.cos (η t))
  (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l)
include hpos hη hcos hτ

include ha in
include ha in
end

/-! ### The closed bounce `a = a₀ cosh(c t)` on the hemisphere chart -/

section
variable {b0 c : ℝ} (hb0 : 0 < b0) (hc : 0 < c) (hbc : 1 < c ^ 2 * b0 ^ 2)
include hb0 hc hbc

end

/-- Weak-energy law, `α < 0`, `β > 6|α|` (closed bounce with `c² = 2/(3β + 6α)`,
`1/a₀² = (3β − 2α)/(2(β + α)(3β + 6α))`). -/
lemma anomW_subset (α β : ℝ) (g : Metric) : T_anomW α β g ⊆ T_anom α β g := by
  rintro S ⟨hc, hS, Scl, ⟨hScl, hW⟩, hEq⟩
  exact ⟨hc, hS, Scl, ⟨hScl, fun x v hv => hW x v hv.le⟩, hEq⟩

/-! ## Stage 2c. Open (k = −1) FRW on the horospheric chart
`g = diag(-1, a², a² e^{2x¹}, a² e^{2x¹})`, `a = a(x⁰)` -/

/-- `Ep w = e^{2w}`. -/
def Ep (w : ℝ) : ℝ := Real.exp (2 * w)

lemma Ep_pos (w : ℝ) : 0 < Ep w := Real.exp_pos _

lemma hasDerivAt_Ep (w : ℝ) : HasDerivAt Ep (2 * Ep w) w := by
  have h : HasDerivAt (fun w : ℝ => 2 * w) 2 w := by
    simpa using (hasDerivAt_id' w).const_mul (2 : ℝ)
  have := h.exp
  unfold Ep
  refine this.congr_deriv ?_
  ring

lemma Ep_eq (w : ℝ) : Ep w = Real.exp w ^ 2 := by
  unfold Ep
  rw [← Real.exp_nat_mul]
  congr 1 <;> push_cast <;> ring

lemma contDiff_Ep : ContDiff ℝ ∞ Ep :=
  Real.contDiff_exp.comp (contDiff_const.mul contDiff_id)

/-- The horospheric-chart metric of open FRW. -/
def horo (a : ℝ → ℝ) : Metric :=
  fun x => Matrix.diagonal ![-1, a (x 0) ^ 2, a (x 0) ^ 2 * Ep (x 1), a (x 0) ^ 2 * Ep (x 1)]

def gO1 (i j : Fin 4) : ℝ → ℝ := fun x => if i = j ∧ (i = 2 ∨ i = 3) then Ep x else 1

lemma horo_eq (a : ℝ → ℝ) (i j : Fin 4) :
    (fun y => horo a y i j) = sep (gH0 a i j) (gO1 i j) (fun _ => 1) (fun _ => 1) := by
  funext y
  fin_cases i <;> fin_cases j <;> simp [horo, sep, gH0, gO1, Matrix.diagonal_apply]

lemma horo_inv (a : ℝ → ℝ) (hpos : ∀ t, 0 < a t) (x : Pt) :
    (horo a x)⁻¹ = Matrix.diagonal ![-1, (a (x 0) ^ 2)⁻¹,
      (a (x 0) ^ 2 * Ep (x 1))⁻¹, (a (x 0) ^ 2 * Ep (x 1))⁻¹] := by
  have h : a (x 0) ≠ 0 := (hpos _).ne'
  have h1 := (Ep_pos (x 1)).ne'
  apply Matrix.inv_eq_right_inv
  rw [horo, Matrix.diagonal_mul_diagonal]
  rw [← Matrix.diagonal_one]
  congr 1
  funext i
  fin_cases i <;> simp [h, h1] <;> field_simp

lemma deriv_gO1 (i j : Fin 4) :
    deriv (gO1 i j) = fun x => if i = j ∧ (i = 2 ∨ i = 3) then 2 * Ep x else 0 := by
  funext x; unfold gO1; split_ifs
  · exact (hasDerivAt_Ep x).deriv
  · exact deriv_const x 1

lemma deriv_one_fun : deriv (fun _ : ℝ => (1 : ℝ)) = fun _ => 0 := funext fun x => deriv_const x 1

/-- Factors of the Christoffel symbols. -/
def KO0 (a : ℝ → ℝ) (i j k : Fin 4) : ℝ → ℝ := fun t =>
  if i = 0 then (if j = k ∧ j ≠ 0 then a t ^ 2 * hub a t else 0)
  else if (j = 0 ∧ k = i) ∨ (k = 0 ∧ j = i) then hub a t
  else if i = 1 ∧ j = k ∧ (j = 2 ∨ j = 3) then -1
  else if (i = 2 ∨ i = 3) ∧ ((j = 1 ∧ k = i) ∨ (k = 1 ∧ j = i)) then 1 else 0

def KO1 (i j k : Fin 4) : ℝ → ℝ := fun x =>
  if (i = 0 ∨ i = 1) ∧ j = k ∧ (j = 2 ∨ j = 3) then Ep x else 1

lemma deriv_KO1 (i j k : Fin 4) : deriv (KO1 i j k) = fun x =>
    if (i = 0 ∨ i = 1) ∧ j = k ∧ (j = 2 ∨ j = 3) then 2 * Ep x else 0 := by
  funext x; unfold KO1; split_ifs
  · exact (hasDerivAt_Ep x).deriv
  · exact deriv_const x 1

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

lemma deriv_KO0 (i j k : Fin 4) : deriv (KO0 a i j k) = fun t =>
    if i = 0 then (if j = k ∧ j ≠ 0 then a t ^ 2 * (2 * hub a t ^ 2 + deriv (hub a) t) else 0)
    else if (j = 0 ∧ k = i) ∨ (k = 0 ∧ j = i) then deriv (hub a) t else 0 := by
  funext t
  have h1 : HasDerivAt (fun s => a s ^ 2 * hub a s)
      (a t ^ 2 * (2 * hub a t ^ 2 + deriv (hub a) t)) t :=
    (((hasDerivAt_a ha hpos t).pow 2).mul (hasDerivAt_hub ha hpos t)).congr_deriv
      (by simp only [Pi.pow_apply]; ring)
  have h2 : deriv (fun s => hub a s) t = deriv (hub a) t := rfl
  have h3 : ∀ c : ℝ, deriv (fun _ : ℝ => c) t = 0 := fun c => deriv_const t c
  unfold KO0
  split_ifs <;> first | exact h1.deriv | exact h2 | exact h3 _

lemma gam_horo (i j k : Fin 4) :
    (fun y => Gam (horo a) y i j k)
      = sep (KO0 a i j k) (KO1 i j k) (fun _ => 1) (fun _ => 1) := by
  funext y
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (Ep_pos (y 1)).ne'
  simp only [Gam, horo_eq, pd_sep, horo_inv a hpos, sep, deriv_gH0 ha hpos, deriv_gO1,
    deriv_one_fun]
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, gH0, gO1, KO0, KO1] <;>
    (try field_simp) <;> (try ring)

lemma gam_horo_apply (y : Pt) (i j k : Fin 4) :
    Gam (horo a) y i j k = KO0 a i j k (y 0) * KO1 i j k (y 1) * 1 * 1 :=
  congrFun (gam_horo ha hpos i j k) y

/-- Ricci tensor of the horospheric-chart metric. -/
def RicO (a : ℝ → ℝ) (y : Pt) (i j : Fin 4) : ℝ :=
  if i = j then
    (if i = 0 then -3 * (deriv (hub a) (y 0) + hub a (y 0) ^ 2)
     else (deriv (hub a) (y 0) + 3 * hub a (y 0) ^ 2 - 2 / a (y 0) ^ 2) * horo a y i i)
  else 0

lemma ric_horo (y : Pt) (i j : Fin 4) : Ric (horo a) y i j = RicO a y i j := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_horo ha hpos, pd_sep, deriv_KO0 ha hpos, deriv_KO1, deriv_one_fun]
  simp only [gam_horo_apply ha hpos, sep]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, KO0, KO1, RicO, horo] <;> (try field_simp) <;> (try ring)

/-- Scalar curvature of open FRW as a function of time. -/
def scalO (a : ℝ → ℝ) (t : ℝ) : ℝ := 6 * (deriv (hub a) t + 2 * hub a t ^ 2 - 1 / a t ^ 2)

lemma scal_horo : scal (horo a) = lift (scalO a) := by
  funext y
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (Ep_pos (y 1)).ne'
  simp only [scal, ric_horo ha hpos, horo_inv a hpos]
  simp [Fin.sum_univ_four, Matrix.diagonal_apply, RicO, horo, lift, scalO]
  field_simp
  ring

/-- The Einstein tensor of open FRW: `G_00 = 3(H² − 1/a²)`, `G_ii = −(2Ḣ + 3H² − 1/a²) g_ii`. -/
lemma ein_horo (y : Pt) (i j : Fin 4) :
    Ein (horo a) y i j = if i = j then
      (if i = 0 then 3 * (hub a (y 0) ^ 2 - 1 / a (y 0) ^ 2)
       else -(3 * hub a (y 0) ^ 2 + 2 * deriv (hub a) (y 0) - 1 / a (y 0) ^ 2) * horo a y i i)
    else 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ein, ric_horo ha hpos, scal_horo ha hpos, lift, scalO, RicO]
  fin_cases i <;> fin_cases j <;> simp [horo] <;> field_simp <;> ring

def dscalO (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  6 * (deriv (deriv (hub a)) t + 4 * hub a t * deriv (hub a) t + 2 * hub a t / a t ^ 2)

def ddscalO (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  6 * (deriv (deriv (deriv (hub a))) t + 4 * deriv (hub a) t ^ 2
    + 4 * hub a t * deriv (deriv (hub a)) t + 2 * deriv (hub a) t / a t ^ 2
    - 4 * hub a t ^ 2 / a t ^ 2)

lemma deriv_scalO : deriv (scalO a) = dscalO a := by
  funext t
  have h : HasDerivAt (fun t => 6 * (deriv (hub a) t + 2 * hub a t ^ 2 - 1 / a t ^ 2))
      (dscalO a t) t :=
    ((((hasDerivAt_hub1 ha hpos t).add (((hasDerivAt_hub ha hpos t).pow 2).const_mul 2)).sub
      (hasDerivAt_u ha hpos t)).const_mul 6).congr_deriv (by simp only [dscalO]; ring)
  exact h.deriv

lemma deriv_dscalO : deriv (dscalO a) = ddscalO a := by
  funext t
  have hne : a t ≠ 0 := (hpos t).ne'
  have hKu : HasDerivAt (fun t => hub a t * (1 / a t ^ 2))
      (deriv (hub a) t * (1 / a t ^ 2) + hub a t * (-2 * hub a t / a t ^ 2)) t :=
    (hasDerivAt_hub ha hpos t).mul (hasDerivAt_u ha hpos t)
  have h : HasDerivAt (fun t => 6 * (deriv (deriv (hub a)) t + 4 * hub a t * deriv (hub a) t
        + 2 * (hub a t * (1 / a t ^ 2)))) (ddscalO a t) t :=
    ((((hasDerivAt_hub2 ha hpos t).add ((((hasDerivAt_hub ha hpos t).const_mul 4).mul
      (hasDerivAt_hub1 ha hpos t)))).add (hKu.const_mul 2)).const_mul 6).congr_deriv (by
        simp only [ddscalO]; ring)
  have hf : dscalO a = fun t => 6 * (deriv (deriv (hub a)) t + 4 * hub a t * deriv (hub a) t
        + 2 * (hub a t * (1 / a t ^ 2))) := by
    funext s
    simp only [dscalO]
    ring
  rw [hf]
  exact h.deriv

lemma hess_scalO (y : Pt) (i j : Fin 4) :
    hess (horo a) (lift (scalO a)) y i j =
      (if i = 0 ∧ j = 0 then ddscalO a (y 0) else 0)
        - (if i = j ∧ i ≠ 0 then hub a (y 0) * horo a y i i else 0) * dscalO a (y 0) := by
  simp only [hess, pd_lift, gam_horo_apply ha hpos, deriv_scalO ha hpos]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, lift, deriv_dscalO ha hpos, KO0, KO1, horo] <;>
    (first | (left; ring) | ring)

lemma box_scalO (y : Pt) :
    box (horo a) (lift (scalO a)) y = -ddscalO a (y 0) - 3 * hub a (y 0) * dscalO a (y 0) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (Ep_pos (y 1)).ne'
  simp only [box, hess_scalO ha hpos, horo_inv a hpos]
  simp [Fin.sum_univ_four, Matrix.diagonal_apply, horo]
  field_simp
  ring

/-- `−H1_00` on open FRW. -/
def h1O1 (a : ℝ → ℝ) (s : ℝ) : ℝ :=
  18 * ((1 / a s ^ 2) ^ 2 + 2 * (1 / a s ^ 2) * hub a s ^ 2 + 6 * hub a s ^ 2 * deriv (hub a) s
    + 2 * hub a s * deriv (deriv (hub a)) s - deriv (hub a) s ^ 2)

/-- `H1_ii / g_ii` on open FRW. -/
def h1O (a : ℝ → ℝ) (s : ℝ) : ℝ :=
  -6 * ((1 / a s ^ 2) ^ 2 - 2 * (1 / a s ^ 2) * hub a s ^ 2 - 4 * (1 / a s ^ 2) * deriv (hub a) s
    - 18 * hub a s ^ 2 * deriv (hub a) s - 12 * hub a s * deriv (deriv (hub a)) s
    - 9 * deriv (hub a) s ^ 2 - 2 * deriv (deriv (deriv (hub a))) s)

lemma H1_horo (y : Pt) (i j : Fin 4) :
    H1 (horo a) y i j = if i = j then
      (if i = 0 then -h1O1 a (y 0) else h1O a (y 0) * horo a y i i)
    else 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [H1, scal_horo ha hpos, hess_scalO ha hpos, box_scalO ha hpos, ric_horo ha hpos, lift]
  fin_cases i <;> fin_cases j <;>
    simp [horo, RicO, scalO, dscalO, ddscalO, h1O, h1O1] <;> field_simp <;> ring

lemma ricSq_horo (y : Pt) :
    (∑ c, ∑ d, ∑ e, ∑ f, (horo a y)⁻¹ c e * (horo a y)⁻¹ d f * Ric (horo a) y c d
        * Ric (horo a) y e f)
      = 12 * ((1 / a (y 0) ^ 2) ^ 2 - 3 * (1 / a (y 0) ^ 2) * hub a (y 0) ^ 2
        - (1 / a (y 0) ^ 2) * deriv (hub a) (y 0) + 3 * hub a (y 0) ^ 4
        + 3 * hub a (y 0) ^ 2 * deriv (hub a) (y 0) + deriv (hub a) (y 0) ^ 2) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (Ep_pos (y 1)).ne'
  simp only [ric_horo ha hpos, horo_inv a hpos]
  simp [Fin.sum_univ_four, Matrix.diagonal_apply, RicO, horo]
  field_simp
  ring

/-- `H3_ii / g_ii` on open FRW. -/
def h3O (a : ℝ → ℝ) (s : ℝ) : ℝ :=
  (hub a s ^ 2 - 1 / a s ^ 2) * (1 / a s ^ 2 + 3 * hub a s ^ 2 + 4 * deriv (hub a) s)

lemma H3_horo (y : Pt) (i j : Fin 4) :
    H3 (horo a) y i j = if i = j then
      (if i = 0 then -(3 * (hub a (y 0) ^ 2 - 1 / a (y 0) ^ 2) ^ 2)
       else h3O a (y 0) * horo a y i i)
    else 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (Ep_pos (y 1)).ne'
  simp only [H3, ricSq_horo ha hpos]
  simp only [ric_horo ha hpos, scal_horo ha hpos, horo_inv a hpos, lift]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, horo, RicO, scalO, h3O] <;>
    (try field_simp) <;> (try ring)

end

/-! ### Open FRW: diagonal tensors, energy conditions, conservation -/

lemma horo_quad (a : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    (∑ i, ∑ j, horo a x i j * v i * v j) = -(v 0 ^ 2) + (a (x 0) ^ 2 * v 1 ^ 2
      + a (x 0) ^ 2 * Ep (x 1) * v 2 ^ 2 + a (x 0) ^ 2 * Ep (x 1) * v 3 ^ 2) := by
  simp [horo, Fin.sum_univ_four, Matrix.diagonal_apply]
  ring

/-- Diagonal tensor `S_00 = ρ(x⁰)`, `S_ii = p(x⁰) g_ii` on the horospheric chart. -/
def diagO (ρ p a : ℝ → ℝ) : Stress :=
  fun y i j => if i = j then (if i = 0 then ρ (y 0) else p (y 0) * horo a y i i) else 0

lemma diagO_quad (ρ p a : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    (∑ i, ∑ j, diagO ρ p a x i j * v i * v j) =
      ρ (x 0) * v 0 ^ 2 + p (x 0) * (a (x 0) ^ 2 * v 1 ^ 2
        + a (x 0) ^ 2 * Ep (x 1) * v 2 ^ 2 + a (x 0) ^ 2 * Ep (x 1) * v 3 ^ 2) := by
  simp [diagO, horo, Fin.sum_univ_four]
  ring

lemma horo_space_nonneg (a : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    0 ≤ a (x 0) ^ 2 * v 1 ^ 2 + a (x 0) ^ 2 * Ep (x 1) * v 2 ^ 2
        + a (x 0) ^ 2 * Ep (x 1) * v 3 ^ 2 := by
  have s1 := Ep_pos (x 1)
  positivity

lemma wec_diagO {ρ p a : ℝ → ℝ} (h0 : ∀ t, 0 ≤ ρ t) (h1 : ∀ t, 0 ≤ ρ t + p t) :
    WEC (horo a) (diagO ρ p a) := by
  intro x v hv
  rw [horo_quad] at hv
  rw [diagO_quad]
  have hs := horo_space_nonneg a x v
  have e : ρ (x 0) * v 0 ^ 2 + p (x 0) * (a (x 0) ^ 2 * v 1 ^ 2
        + a (x 0) ^ 2 * Ep (x 1) * v 2 ^ 2 + a (x 0) ^ 2 * Ep (x 1) * v 3 ^ 2)
      = ρ (x 0) * (v 0 ^ 2 - (a (x 0) ^ 2 * v 1 ^ 2
        + a (x 0) ^ 2 * Ep (x 1) * v 2 ^ 2 + a (x 0) ^ 2 * Ep (x 1) * v 3 ^ 2))
        + (ρ (x 0) + p (x 0)) * (a (x 0) ^ 2 * v 1 ^ 2
        + a (x 0) ^ 2 * Ep (x 1) * v 2 ^ 2 + a (x 0) ^ 2 * Ep (x 1) * v 3 ^ 2) := by ring
  rw [e]
  exact add_nonneg (mul_nonneg (h0 _) (by linarith)) (mul_nonneg (h1 _) hs)

lemma contDiff_gO1 (i j : Fin 4) : ContDiff ℝ ∞ (gO1 i j) := by
  unfold gO1
  split_ifs
  · exact contDiff_Ep
  · exact contDiff_const

lemma diagO_eq (ρ p a : ℝ → ℝ) (i j : Fin 4) :
    (fun y => diagO ρ p a y i j) =
      sep (fun t => if i = j then (if i = 0 then ρ t else p t * a t ^ 2) else 0)
        (gO1 i j) (fun _ => 1) (fun _ => 1) := by
  funext y
  fin_cases i <;> fin_cases j <;> simp [diagO, horo, sep, gO1] <;> ring

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

lemma isSpacetime_horo : IsSpacetime (horo a) where
  smooth := fun i j => by
    rw [horo_eq]
    exact contDiff_sep (contDiff_gH0 ha hpos i j) (contDiff_gO1 i j) contDiff_const
      contDiff_const
  lorentz := fun x => ⟨Matrix.diagonal ![1, (a (x 0))⁻¹, (a (x 0) * Real.exp (x 1))⁻¹,
      (a (x 0) * Real.exp (x 1))⁻¹], by
    have h : a (x 0) ≠ 0 := (hpos _).ne'
    have he : Real.exp (x 1) ≠ 0 := (Real.exp_pos _).ne'
    rw [Matrix.diagonal_transpose, horo, Matrix.diagonal_mul_diagonal,
      Matrix.diagonal_mul_diagonal]
    congr 1
    funext i
    fin_cases i <;> simp [Ep_eq] <;> field_simp⟩
  time := fun x => by
    rw [horo_inv a hpos]
    simp

lemma divS_diagO (ρ p : ℝ → ℝ) (x : Pt) (b : Fin 4) :
    divS (horo a) (diagO ρ p a) x b =
      if b = 0 then -(deriv ρ (x 0) + 3 * hub a (x 0) * (ρ (x 0) + p (x 0))) else 0 := by
  have h : a (x 0) ≠ 0 := (hpos _).ne'
  have h1 := (Ep_pos (x 1)).ne'
  fin_cases b
  all_goals
    simp only [divS, diagO_eq, pd_sep, gam_horo_apply ha hpos, horo_inv a hpos, sep, deriv_gO1,
      deriv_one_fun]
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, KO0, KO1, gO1, diagO,
      horo] <;> (try field_simp) <;> (try first | ring1 | (right; ring1))

lemma isStressTensor_diagO {ρ p : ℝ → ℝ} (hρ : ContDiff ℝ ∞ ρ) (hp : ContDiff ℝ ∞ p)
    (hc : ∀ t, deriv ρ t + 3 * hub a t * (ρ t + p t) = 0) :
    IsStressTensor (horo a) (diagO ρ p a) where
  smooth := fun i j => by
    rw [diagO_eq]
    refine contDiff_sep ?_ (contDiff_gO1 i j) contDiff_const contDiff_const
    by_cases hij : i = j
    · by_cases hi : i = 0
      · simp only [hij.symm, hi, ite_true]; exact hρ
      · simp only [hij.symm, hi, ite_true, ite_false]; exact hp.mul (ha.pow 2)
    · simp only [hij, ite_false]; exact contDiff_const
  symm := fun x i j => by
    unfold diagO
    by_cases hij : i = j
    · subst hij; rfl
    · simp [hij, Ne.symm hij]
  conserved := fun x b => by
    rw [divS_diagO ha hpos, hc]
    simp

end

/-- Energy density and pressure of the Einstein tensor and of the classical part on open FRW. -/
def rhoEO (a : ℝ → ℝ) (s : ℝ) : ℝ := 3 * (hub a s ^ 2 - 1 / a s ^ 2)

def pEO (a : ℝ → ℝ) (s : ℝ) : ℝ := -(3 * hub a s ^ 2 + 2 * deriv (hub a) s - 1 / a s ^ 2)

def rhoO (α β : ℝ) (a : ℝ → ℝ) (s : ℝ) : ℝ :=
  rhoEO a s - (α / 6 * h1O1 a s + β * (3 * (hub a s ^ 2 - 1 / a s ^ 2) ^ 2))

def pO (α β : ℝ) (a : ℝ → ℝ) (s : ℝ) : ℝ :=
  pEO a s - (-(α / 6) * h1O a s - β * h3O a s)

/-- The classical part of the on-shell stress tensor on open FRW. -/
def SclO (α β : ℝ) (a : ℝ → ℝ) : Stress :=
  fun x i j => Ein (horo a) x i j - TQ α β (horo a) x i j

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

lemma ein_horo_eq_diag : Ein (horo a) = diagO (rhoEO a) (pEO a) a := by
  funext y i j
  rw [ein_horo ha hpos]
  rfl

lemma SclO_eq (α β : ℝ) : SclO α β a = diagO (rhoO α β a) (pO α β a) a := by
  funext y i j
  simp only [SclO, ein_horo ha hpos, TQ, H1_horo ha hpos, H3_horo ha hpos, diagO, rhoO, pO,
    rhoEO, pEO]
  split_ifs <;> ring

lemma contDiff_rhoEO : ContDiff ℝ ∞ (rhoEO a) := by
  have hH := hub_contDiff ha hpos
  have hU := contDiff_uf ha hpos
  have e : rhoEO a = fun s => 3 * (hub a s ^ 2 - uf a s) := by
    funext s
    simp only [rhoEO, uf]
  rw [e]
  fun_prop

lemma contDiff_pEO : ContDiff ℝ ∞ (pEO a) := by
  have hH := hub_contDiff ha hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub a)) := (contDiff_infty_iff_deriv.1 hH).2
  have hU := contDiff_uf ha hpos
  have e : pEO a = fun s => -(3 * hub a s ^ 2 + 2 * deriv (hub a) s - uf a s) := by
    funext s
    simp only [pEO, uf]
  rw [e]
  fun_prop

lemma contDiff_rhoO (α β : ℝ) : ContDiff ℝ ∞ (rhoO α β a) := by
  have hH := hub_contDiff ha hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub a)) := (contDiff_infty_iff_deriv.1 hH).2
  have hH2 : ContDiff ℝ ∞ (deriv (deriv (hub a))) := (contDiff_infty_iff_deriv.1 hH1).2
  have hU := contDiff_uf ha hpos
  have e : rhoO α β a = fun s => 3 * (hub a s ^ 2 - uf a s)
      - (α / 6 * (18 * (uf a s ^ 2 + 2 * uf a s * hub a s ^ 2
        + 6 * hub a s ^ 2 * deriv (hub a) s + 2 * hub a s * deriv (deriv (hub a)) s
        - deriv (hub a) s ^ 2)) + β * (3 * (hub a s ^ 2 - uf a s) ^ 2)) := by
    funext s
    simp only [rhoO, rhoEO, h1O1, uf]
  rw [e]
  fun_prop

lemma contDiff_pO (α β : ℝ) : ContDiff ℝ ∞ (pO α β a) := by
  have hH := hub_contDiff ha hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub a)) := (contDiff_infty_iff_deriv.1 hH).2
  have hH2 : ContDiff ℝ ∞ (deriv (deriv (hub a))) := (contDiff_infty_iff_deriv.1 hH1).2
  have hH3 : ContDiff ℝ ∞ (deriv (deriv (deriv (hub a)))) := (contDiff_infty_iff_deriv.1 hH2).2
  have hU := contDiff_uf ha hpos
  have e : pO α β a = fun s => -(3 * hub a s ^ 2 + 2 * deriv (hub a) s - uf a s)
      - (-(α / 6) * (-6 * (uf a s ^ 2 - 2 * uf a s * hub a s ^ 2 - 4 * uf a s * deriv (hub a) s
        - 18 * hub a s ^ 2 * deriv (hub a) s - 12 * hub a s * deriv (deriv (hub a)) s
        - 9 * deriv (hub a) s ^ 2 - 2 * deriv (deriv (deriv (hub a))) s))
        - β * ((hub a s ^ 2 - uf a s) * (uf a s + 3 * hub a s ^ 2 + 4 * deriv (hub a) s))) := by
    funext s
    simp only [pO, pEO, h1O, h3O, uf]
  rw [e]
  fun_prop

/-- Contracted Bianchi identity on open FRW. -/
lemma isStressTensor_ein_horo : IsStressTensor (horo a) (Ein (horo a)) := by
  rw [ein_horo_eq_diag ha hpos]
  refine isStressTensor_diagO ha hpos (contDiff_rhoEO ha hpos) (contDiff_pEO ha hpos) ?_
  intro t
  have hne : a t ≠ 0 := (hpos t).ne'
  have hd : HasDerivAt (fun t => 3 * (hub a t ^ 2 - 1 / a t ^ 2))
      (3 * (2 * hub a t * deriv (hub a) t - -2 * hub a t / a t ^ 2)) t :=
    ((((hasDerivAt_hub ha hpos t).pow 2).sub (hasDerivAt_u ha hpos t)).const_mul 3).congr_deriv
      (by ring)
  have hf : rhoEO a = fun t => 3 * (hub a t ^ 2 - 1 / a t ^ 2) := rfl
  rw [hf, hd.deriv]
  simp only [pEO]
  field_simp
  ring

lemma isStressTensor_SclO (α β : ℝ) : IsStressTensor (horo a) (SclO α β a) := by
  rw [SclO_eq ha hpos]
  refine isStressTensor_diagO ha hpos (contDiff_rhoO ha hpos α β) (contDiff_pO ha hpos α β) ?_
  intro t
  have hne : a t ≠ 0 := (hpos t).ne'
  have h0 := hasDerivAt_hub ha hpos t
  have h1 := hasDerivAt_hub1 ha hpos t
  have h2 := hasDerivAt_hub2 ha hpos t
  have hu := hasDerivAt_u ha hpos t
  have eK2 : HasDerivAt (fun t => hub a t ^ 2) (2 * hub a t * deriv (hub a) t) t :=
    (h0.pow 2).congr_deriv (by ring)
  have eu2 : HasDerivAt (fun t => (1 / a t ^ 2) ^ 2)
      (2 * (1 / a t ^ 2) * (-2 * hub a t / a t ^ 2)) t :=
    (hu.pow 2).congr_deriv (by ring)
  have euK : HasDerivAt (fun t => 1 / a t ^ 2 * hub a t ^ 2)
      (-2 * hub a t / a t ^ 2 * hub a t ^ 2 + 1 / a t ^ 2 * (2 * hub a t * deriv (hub a) t)) t :=
    hu.mul eK2
  have eKK1 : HasDerivAt (fun t => hub a t ^ 2 * deriv (hub a) t)
      (2 * hub a t * deriv (hub a) t * deriv (hub a) t
        + hub a t ^ 2 * deriv (deriv (hub a)) t) t := eK2.mul h1
  have eKK2 : HasDerivAt (fun t => hub a t * deriv (deriv (hub a)) t)
      (deriv (hub a) t * deriv (deriv (hub a)) t
        + hub a t * deriv (deriv (deriv (hub a))) t) t := h0.mul h2
  have eK1sq : HasDerivAt (fun t => deriv (hub a) t ^ 2)
      (2 * deriv (hub a) t * deriv (deriv (hub a)) t) t :=
    (h1.pow 2).congr_deriv (by ring)
  have esum : HasDerivAt (fun t => (hub a t ^ 2 - 1 / a t ^ 2) ^ 2)
      (2 * (hub a t ^ 2 - 1 / a t ^ 2) * (2 * hub a t * deriv (hub a) t
        - -2 * hub a t / a t ^ 2)) t :=
    ((eK2.sub hu).pow 2).congr_deriv (by simp only [Pi.sub_apply]; ring)
  have hd : HasDerivAt (fun t => 3 * hub a t ^ 2 - 3 * (1 / a t ^ 2)
      - 3 * α * ((1 / a t ^ 2) ^ 2 + 2 * (1 / a t ^ 2 * hub a t ^ 2)
        + 6 * (hub a t ^ 2 * deriv (hub a) t) + 2 * (hub a t * deriv (deriv (hub a)) t)
        - deriv (hub a) t ^ 2)
      - 3 * β * (hub a t ^ 2 - 1 / a t ^ 2) ^ 2)
      (3 * (2 * hub a t * deriv (hub a) t) - 3 * (-2 * hub a t / a t ^ 2)
      - 3 * α * (2 * (1 / a t ^ 2) * (-2 * hub a t / a t ^ 2)
        + 2 * (-2 * hub a t / a t ^ 2 * hub a t ^ 2
          + 1 / a t ^ 2 * (2 * hub a t * deriv (hub a) t))
        + 6 * (2 * hub a t * deriv (hub a) t * deriv (hub a) t
          + hub a t ^ 2 * deriv (deriv (hub a)) t)
        + 2 * (deriv (hub a) t * deriv (deriv (hub a)) t
          + hub a t * deriv (deriv (deriv (hub a))) t)
        - 2 * deriv (hub a) t * deriv (deriv (hub a)) t)
      - 3 * β * (2 * (hub a t ^ 2 - 1 / a t ^ 2) * (2 * hub a t * deriv (hub a) t
        - -2 * hub a t / a t ^ 2))) t :=
    (((eK2.const_mul 3).sub (hu.const_mul 3)).sub
      (((((eu2.add (euK.const_mul 2)).add (eKK1.const_mul 6)).add (eKK2.const_mul 2)).sub
        eK1sq).const_mul (3 * α))).sub (esum.const_mul (3 * β))
  have hf : rhoO α β a = fun t => 3 * hub a t ^ 2 - 3 * (1 / a t ^ 2)
      - 3 * α * ((1 / a t ^ 2) ^ 2 + 2 * (1 / a t ^ 2 * hub a t ^ 2)
        + 6 * (hub a t ^ 2 * deriv (hub a) t) + 2 * (hub a t * deriv (deriv (hub a)) t)
        - deriv (hub a) t ^ 2)
      - 3 * β * (hub a t ^ 2 - 1 / a t ^ 2) ^ 2 := by
    funext s
    simp only [rhoO, rhoEO, h1O1]
    ring
  rw [hf, hd.deriv]
  simp only [pO, pEO, h1O, h3O]
  field_simp
  ring

lemma ein_horo_mem_anomW {α β : ℝ} (hconf : ConfFlat (horo a))
    (hN : ∀ t, 0 ≤ rhoO α β a t + pO α β a t) (hρ : ∀ t, 0 ≤ rhoO α β a t) :
    Ein (horo a) ∈ T_anomW α β (horo a) := by
  refine ⟨hconf, isStressTensor_ein_horo ha hpos, SclO α β a,
    ⟨isStressTensor_SclO ha hpos α β, ?_⟩, fun x i j => by simp [SclO]⟩
  rw [SclO_eq ha hpos]
  exact wec_diagO hρ hN

end

/-! ### Open FRW: conformal flatness, the null ray, achronality -/

/-- Open FRW is conformally flat: `T = e^{−x¹} sinh η`, `X = e^{−x¹} cosh η` (Milne coordinates),
`Ω = a e^{x¹}`. -/
lemma confFlat_horo {a η : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
    (hη : ∀ t, HasDerivAt η (1 / a t) t) : ConfFlat (horo a) := by
  have hηs : ContDiff ℝ ∞ η := by
    refine contDiff_infty_iff_deriv.2 ⟨fun t => (hη t).differentiableAt, ?_⟩
    rw [show deriv η = fun t => 1 / a t from funext fun t => (hη t).deriv]
    exact contDiff_const.div ha (fun t => (hpos t).ne')
  have hshd : ∀ t, HasDerivAt (fun s => Real.sinh (η s)) (Real.cosh (η t) * (1 / a t)) t :=
    fun t => (Real.hasDerivAt_sinh (η t)).comp t (hη t)
  have hchd : ∀ t, HasDerivAt (fun s => Real.cosh (η s)) (Real.sinh (η t) * (1 / a t)) t :=
    fun t => (Real.hasDerivAt_cosh (η t)).comp t (hη t)
  have hem : ∀ w : ℝ, HasDerivAt (fun w : ℝ => (Real.exp w)⁻¹) (-(Real.exp w)⁻¹) w := fun w => by
    have := (Real.hasDerivAt_exp w).inv (Real.exp_pos w).ne'
    refine this.congr_deriv ?_
    have he : Real.exp w ≠ 0 := (Real.exp_pos w).ne'
    field_simp
  have hems : ContDiff ℝ ∞ (fun w : ℝ => (Real.exp w)⁻¹) :=
    Real.contDiff_exp.inv (fun w => (Real.exp_pos w).ne')
  refine ⟨sep a Real.exp (fun _ => 1) (fun _ => 1),
    fun x => ![sep (fun s => Real.sinh (η s)) (fun w => (Real.exp w)⁻¹) (fun _ => 1) (fun _ => 1) x,
      sep (fun s => Real.cosh (η s)) (fun w => (Real.exp w)⁻¹) (fun _ => 1) (fun _ => 1) x,
      x 2, x 3],
    fun x => by
      have := hpos (x 0)
      have := Real.exp_pos (x 1)
      simp only [sep]
      positivity,
    contDiff_sep ha Real.contDiff_exp contDiff_const contDiff_const, ?_, ?_⟩
  · intro c
    fin_cases c
    · exact contDiff_sep (Real.contDiff_sinh.comp hηs) hems contDiff_const contDiff_const
    · exact contDiff_sep (Real.contDiff_cosh.comp hηs) hems contDiff_const contDiff_const
    · exact contDiff_coord 2
    · exact contDiff_coord 3
  · intro x i j
    have hne : a (x 0) ≠ 0 := (hpos _).ne'
    have hW : Real.exp (x 1) ≠ 0 := (Real.exp_pos _).ne'
    have hcs := Real.cosh_sq (η (x 0))
    have ps : ∀ μ : Fin 4, pd μ (sep (fun s => Real.sinh (η s)) (fun w => (Real.exp w)⁻¹)
        (fun _ => 1) (fun _ => 1)) x =
        (if μ = 0 then Real.cosh (η (x 0)) * (1 / a (x 0))
          else if μ = 1 then -Real.sinh (η (x 0)) else 0) * (Real.exp (x 1))⁻¹ := fun μ => by
      rw [pd_sep]
      fin_cases μ <;> simp [sep, (hshd (x 0)).deriv, (hem (x 1)).deriv]
    have pc : ∀ μ : Fin 4, pd μ (sep (fun s => Real.cosh (η s)) (fun w => (Real.exp w)⁻¹)
        (fun _ => 1) (fun _ => 1)) x =
        (if μ = 0 then Real.sinh (η (x 0)) * (1 / a (x 0))
          else if μ = 1 then -Real.cosh (η (x 0)) else 0) * (Real.exp (x 1))⁻¹ := fun μ => by
      rw [pd_sep]
      fin_cases μ <;> simp [sep, (hchd (x 0)).deriv, (hem (x 1)).deriv]
    rw [eta_sum (fun A => pd i (fun y : Pt => (![sep (fun s => Real.sinh (η s))
        (fun w => (Real.exp w)⁻¹) (fun _ => 1) (fun _ => 1) y,
      sep (fun s => Real.cosh (η s)) (fun w => (Real.exp w)⁻¹) (fun _ => 1) (fun _ => 1) y,
      y 2, y 3] : Fin 4 → ℝ) A) x)
      (fun B => pd j (fun y : Pt => (![sep (fun s => Real.sinh (η s))
        (fun w => (Real.exp w)⁻¹) (fun _ => 1) (fun _ => 1) y,
      sep (fun s => Real.cosh (η s)) (fun w => (Real.exp w)⁻¹) (fun _ => 1) (fun _ => 1) y,
      y 2, y 3] : Fin 4 → ℝ) B) x)]
    show _ = (sep a Real.exp (fun _ => 1) (fun _ => 1) x) ^ 2 *
      (-(pd i (sep (fun s => Real.sinh (η s)) (fun w => (Real.exp w)⁻¹) (fun _ => 1)
          (fun _ => 1)) x * pd j (sep (fun s => Real.sinh (η s)) (fun w => (Real.exp w)⁻¹)
          (fun _ => 1) (fun _ => 1)) x)
        + pd i (sep (fun s => Real.cosh (η s)) (fun w => (Real.exp w)⁻¹) (fun _ => 1)
          (fun _ => 1)) x * pd j (sep (fun s => Real.cosh (η s)) (fun w => (Real.exp w)⁻¹)
          (fun _ => 1) (fun _ => 1)) x
        + pd i (fun y : Pt => y 2) x * pd j (fun y : Pt => y 2) x
        + pd i (fun y : Pt => y 3) x * pd j (fun y : Pt => y 3) x)
    rw [ps, ps, pc, pc]
    simp only [pd_coord, sep, mul_one]
    clear ps pc hshd hchd hem hems hηs hη
    fin_cases i <;> fin_cases j <;> simp [horo, Ep_eq] <;> (try field_simp) <;>
      (try first
        | ring1
        | (right; ring1)
        | linear_combination (1 : ℝ) * hcs
        | linear_combination (-1 : ℝ) * hcs)

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
  {τ ξ : ℝ → ℝ} (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l)
  (hξ : ∀ l, HasDerivAt ξ (1 / a (τ l) ^ 2) l)
include ha hpos hτ hξ

lemma geodesic_curveO : IsCompleteGeodesic (horo a) (fun l => ![τ l, ξ l, 0, 0]) := by
  intro l i
  have hal : a (τ l) ≠ 0 := (hpos _).ne'
  refine ⟨?_, ?_⟩
  · fin_cases i
    · exact (hτ l).differentiableAt
    · exact (hξ l).differentiableAt
    · exact differentiableAt_const 0
    · exact differentiableAt_const 0
  · have e : (fun s => vel (fun l => ![τ l, ξ l, 0, 0]) s i) = fun s => kF a (τ s) i := by
      funext s
      rw [vel_curve hτ hξ]
      rfl
    rw [e, vel_curve hτ hξ]
    have key := (hasDerivAt_kF ha hpos (τ l) i).comp l (hτ l)
    refine key.congr_deriv ?_
    simp only [gam_horo_apply ha hpos]
    fin_cases i <;> simp [Fin.sum_univ_four, kvec, KO0, KO1, dkF] <;> (try field_simp) <;>
      (try ring)

omit ha in
lemma null_curveO : IsNull (horo a) (fun l => ![τ l, ξ l, 0, 0]) := by
  intro l
  have hal : a (τ l) ≠ 0 := (hpos _).ne'
  rw [vel_curve hτ hξ]
  refine ⟨fun h0 => ?_, ?_⟩
  · have := congrFun h0 0
    simp [kvec, hal] at this
  · rw [horo_quad]
    simp [kvec]
    field_simp
    ring

lemma along_ein_curveO (l : ℝ) :
    along (Ein (horo a)) (fun l => ![τ l, ξ l, 0, 0]) l
      = -2 * (deriv (hub a) (τ l) + 1 / a (τ l) ^ 2) / a (τ l) ^ 2 := by
  have hal : a (τ l) ≠ 0 := (hpos _).ne'
  rw [ein_horo_eq_diag ha hpos]
  unfold along
  rw [vel_curve hτ hξ, diagO_quad]
  simp [kvec, rhoEO, pEO]
  field_simp
  ring

end

/-- Achronality of the rays `x¹ = η(x⁰)` of the horospheric chart. -/
lemma achronal_horo {a η : ℝ → ℝ} {K : NNReal} (hpos : ∀ t, 0 < a t)
    (hη : ∀ t, HasDerivAt η (1 / a t) t) (hL : LipschitzWith K η)
    {τ ξ : ℝ → ℝ} (hξ : ∀ l, ξ l = η (τ l)) :
    Achronal (horo a) (fun l => ![τ l, ξ l, 0, 0]) := by
  rintro c s₁ s₂ hlt ⟨hac, htl⟩ ⟨⟨l₁, e₁⟩, ⟨l₂, e₂⟩⟩
  have hFac : AbsolutelyContinuousOnInterval (fun s => c s 1 - η (c s 0)) s₁ s₂ :=
    (hac 1).sub (hL.comp_absolutelyContinuousOnInterval (hac 0))
  have hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ → deriv (fun s => c s 1 - η (c s 0)) s < 0 := by
    filter_upwards [htl, (hac 0).ae_differentiableAt, (hac 1).ae_differentiableAt]
      with s hs d0 d1 hsI
    have hsU : s ∈ Set.uIcc s₁ s₂ := by rw [Set.uIcc_of_le hlt.le]; exact hsI
    obtain ⟨hv0, hm⟩ := hs hsI
    have D0 := (d0 hsU).hasDerivAt
    have D1 := (d1 hsU).hasDerivAt
    have D2 := (hη (c s 0)).comp s D0
    have hF : HasDerivAt (fun s => c s 1 - η (c s 0))
        (deriv (fun s => c s 1) s - 1 / a (c s 0) * deriv (fun s => c s 0) s) s :=
      D1.sub D2
    rw [hF.deriv]
    have hC : 0 < a (c s 0) := hpos _
    have hE := Ep_pos (c s 1)
    rw [horo_quad] at hm
    have hv0' : 0 < deriv (fun s => c s 0) s := hv0
    have hm' : -(deriv (fun s => c s 0) s ^ 2) + (a (c s 0) ^ 2 * deriv (fun s => c s 1) s ^ 2
        + a (c s 0) ^ 2 * Ep (c s 1) * vel c s 2 ^ 2
        + a (c s 0) ^ 2 * Ep (c s 1) * vel c s 3 ^ 2) < 0 := hm
    have p2 : 0 ≤ a (c s 0) ^ 2 * Ep (c s 1) * vel c s 2 ^ 2 := by positivity
    have p3 : 0 ≤ a (c s 0) ^ 2 * Ep (c s 1) * vel c s 3 ^ 2 := by positivity
    have key : a (c s 0) * deriv (fun s => c s 1) s < deriv (fun s => c s 0) s := by
      by_contra hge
      have hge := not_lt.mp hge
      have h2 : deriv (fun s => c s 0) s ^ 2
          ≤ (a (c s 0) * deriv (fun s => c s 1) s) ^ 2 :=
        pow_le_pow_left₀ hv0'.le hge 2
      rw [mul_pow] at h2
      linarith
    have key2 : deriv (fun s => c s 1) s < deriv (fun s => c s 0) s / a (c s 0) := by
      rw [lt_div_iff₀ hC]
      linarith
    have e2 : 1 / a (c s 0) * deriv (fun s => c s 0) s
        = deriv (fun s => c s 0) s / a (c s 0) := by ring
    rw [e2]
    linarith
  have hlt' := ac_lt hlt hFac hneg
  have z1 : c s₁ 1 - η (c s₁ 0) = 0 := by
    rw [← e₁]; simp [hξ]
  have z2 : c s₂ 1 - η (c s₂ 0) = 0 := by
    rw [← e₂]; simp [hξ]
  simp only [z1, z2, lt_self_iff_false] at hlt'

/-! ### The open bounce `a = a₀ cosh(c t)` -/

section
variable {b0 c : ℝ} (hb0 : 0 < b0) (hc : 0 < c)
include hb0 hc

end

/-- Weak-energy law, `α < 0`, `0 ≤ β < |α|` (open bounce with `c² = 1/(β − α)`,
`1/a₀² = 5/(2(−α − β))`). -/
lemma ac_le {F : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hF : AbsolutelyContinuousOnInterval F a b)
    (hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc a b → deriv F s ≤ 0) : F b ≤ F a := by
  have hint : (∫ s in Set.Ioc a b, deriv F s) = F b - F a := by
    rw [← intervalIntegral.integral_of_le hab]
    exact hF.integral_deriv_eq_sub
  have hneg' : ∀ᵐ s ∂(volume.restrict (Set.Ioc a b)), deriv F s ≤ 0 := by
    rw [ae_restrict_iff' measurableSet_Ioc]
    filter_upwards [hneg] with s hs hs'
    exact hs (Set.Ioc_subset_Icc_self hs')
  have h0 : (∫ s in Set.Ioc a b, deriv F s) ≤ 0 := integral_nonpos_of_ae hneg'
  linarith

lemma causal_lip {c : ℝ → Pt} {i : Fin 4} {C s₁ s₂ : ℝ} (h12 : s₁ ≤ s₂)
    (hac0 : AbsolutelyContinuousOnInterval (fun s => c s 0) s₁ s₂)
    (haci : AbsolutelyContinuousOnInterval (fun s => c s i) s₁ s₂)
    (hae : ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ → |vel c s i| ≤ C * vel c s 0) :
    |c s₂ i - c s₁ i| ≤ C * (c s₂ 0 - c s₁ 0) := by
  have hC0 : AbsolutelyContinuousOnInterval (fun s => C * c s 0) s₁ s₂ := hac0.const_mul C
  have hup : AbsolutelyContinuousOnInterval (fun s => c s i - C * c s 0) s₁ s₂ := haci.sub hC0
  have hdn : AbsolutelyContinuousOnInterval (fun s => -(c s i) - C * c s 0) s₁ s₂ :=
    haci.neg.sub hC0
  have key : ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ →
      deriv (fun s => c s i - C * c s 0) s ≤ 0 ∧ deriv (fun s => -(c s i) - C * c s 0) s ≤ 0 := by
    filter_upwards [hae, hac0.ae_differentiableAt, haci.ae_differentiableAt] with s hs d0 di hsI
    have hsU : s ∈ Set.uIcc s₁ s₂ := by rw [Set.uIcc_of_le h12]; exact hsI
    have D0 := (d0 hsU).hasDerivAt
    have Di := (di hsU).hasDerivAt
    have h1 : HasDerivAt (fun s => c s i - C * c s 0)
        (deriv (fun s => c s i) s - C * deriv (fun s => c s 0) s) s := Di.sub (D0.const_mul C)
    have h2 : HasDerivAt (fun s => -(c s i) - C * c s 0)
        (-(deriv (fun s => c s i) s) - C * deriv (fun s => c s 0) s) s :=
      Di.neg.sub (D0.const_mul C)
    rw [h1.deriv, h2.deriv]
    have hb := abs_le.mp (hs hsI)
    simp only [vel] at hb
    constructor <;> linarith [hb.1, hb.2]
  have e1 := ac_le h12 hup (key.mono fun s hs hsI => (hs hsI).1)
  have e2 := ac_le h12 hdn (key.mono fun s hs hsI => (hs hsI).2)
  rw [abs_le]
  constructor <;> linarith

lemma causal_time_mono {g : Metric} {c : ℝ → Pt}
    (hc : ∀ s₁ s₂ : ℝ, s₁ < s₂ → IsCausalFD g c s₁ s₂) : StrictMono (fun s => c s 0) := by
  intro s₁ s₂ h
  obtain ⟨hac, hae⟩ := hc s₁ s₂ h
  have hF : AbsolutelyContinuousOnInterval (fun s => -(c s 0)) s₁ s₂ := (hac 0).neg
  have hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ → deriv (fun s => -(c s 0)) s < 0 := by
    filter_upwards [hae] with s hs hsI
    have h0 : 0 < deriv (fun s => c s 0) s := (hs hsI).1
    have e : deriv (fun s => -(c s 0)) s = -deriv (fun s => c s 0) s := deriv.neg
    rw [e]
    linarith
  have := ac_lt h hF hneg
  simp only at this ⊢
  linarith

lemma tendsto_of_clock {x τ : ℝ → ℝ} {C s₀ : ℝ} (hC : 0 ≤ C)
    (hmono : ∀ s₁ s₂, s₀ ≤ s₁ → s₁ ≤ s₂ → τ s₁ ≤ τ s₂) (hbdd : BddAbove (Set.range τ))
    (hlip : ∀ s₁ s₂, s₀ ≤ s₁ → s₁ ≤ s₂ → |x s₂ - x s₁| ≤ C * (τ s₂ - τ s₁)) :
    ∃ p : ℝ, Tendsto x atTop (𝓝 p) := by
  obtain ⟨B, hB⟩ := hbdd
  have hB' : ∀ s, τ s ≤ B := fun s => hB ⟨s, rfl⟩
  have hτm : Monotone (fun s => τ (max s s₀)) := fun a b hab =>
    hmono _ _ (le_max_right _ _) (max_le_max_right s₀ hab)
  have hτb : BddAbove (Set.range fun s => τ (max s s₀)) :=
    ⟨B, by rintro _ ⟨s, rfl⟩; exact hB' _⟩
  have hτt := tendsto_atTop_ciSup hτm hτb
  have hGm : Antitone (fun s => x (max s s₀) - C * τ (max s s₀)) := fun a b hab => by
    have h := (abs_le.mp (hlip _ _ (le_max_right a s₀) (max_le_max_right s₀ hab))).2
    show x (max b s₀) - C * τ (max b s₀) ≤ x (max a s₀) - C * τ (max a s₀)
    linarith
  have hGb : BddBelow (Set.range fun s => x (max s s₀) - C * τ (max s s₀)) := by
    refine ⟨x s₀ + C * τ s₀ - 2 * C * B, ?_⟩
    rintro _ ⟨s, rfl⟩
    have h := (abs_le.mp (hlip s₀ (max s s₀) le_rfl (le_max_right _ _))).1
    have h2 : C * τ (max s s₀) ≤ C * B := mul_le_mul_of_nonneg_left (hB' _) hC
    show x s₀ + C * τ s₀ - 2 * C * B ≤ x (max s s₀) - C * τ (max s s₀)
    linarith
  have hGt := tendsto_atTop_ciInf hGm hGb
  refine ⟨_, ((hGt.add (hτt.const_mul C)).congr' ?_)⟩
  filter_upwards [eventually_ge_atTop s₀] with s hs
  show x (max s s₀) - C * τ (max s s₀) + C * τ (max s s₀) = x s
  rw [max_eq_left hs]
  ring

lemma tendsto_of_clock_bot {x τ : ℝ → ℝ} {C s₀ : ℝ} (hC : 0 ≤ C)
    (hmono : ∀ s₁ s₂, s₁ ≤ s₂ → s₂ ≤ s₀ → τ s₁ ≤ τ s₂) (hbdd : BddBelow (Set.range τ))
    (hlip : ∀ s₁ s₂, s₁ ≤ s₂ → s₂ ≤ s₀ → |x s₂ - x s₁| ≤ C * (τ s₂ - τ s₁)) :
    ∃ p : ℝ, Tendsto x atBot (𝓝 p) := by
  obtain ⟨B, hB⟩ := hbdd
  obtain ⟨p, hp⟩ := tendsto_of_clock (x := fun s => x (-s)) (τ := fun s => -τ (-s)) (C := C)
    (s₀ := -s₀) hC
    (fun s₁ s₂ h1 h2 => by
      have := hmono (-s₂) (-s₁) (by linarith) (by linarith)
      show -τ (-s₁) ≤ -τ (-s₂)
      linarith)
    ⟨-B, by
      rintro _ ⟨s, rfl⟩
      have := hB ⟨-s, rfl⟩
      show -τ (-s) ≤ -B
      linarith⟩
    (fun s₁ s₂ h1 h2 => by
      have := hlip (-s₂) (-s₁) (by linarith) (by linarith)
      rw [abs_sub_comm] at this
      show |x (-s₂) - x (-s₁)| ≤ C * (-τ (-s₂) - -τ (-s₁))
      linarith)
  refine ⟨p, ?_⟩
  have := hp.comp tendsto_neg_atBot_atTop
  simpa [Function.comp_def] using this

lemma endpoint_top {c : ℝ → Pt} (hmono : Monotone fun s => c s 0)
    (hb : BddAbove (Set.range fun s => c s 0)) {C : Fin 4 → ℝ} (hC : ∀ i, 0 ≤ C i) (s₀ : ℝ)
    (hlip : ∀ i : Fin 4, i ≠ 0 → ∀ s₁ s₂, s₀ ≤ s₁ → s₁ ≤ s₂ →
      |c s₂ i - c s₁ i| ≤ C i * (c s₂ 0 - c s₁ 0)) :
    ∃ p : Pt, Tendsto c atTop (𝓝 p) := by
  have hall : ∀ i : Fin 4, ∃ p : ℝ, Tendsto (fun s => c s i) atTop (𝓝 p) := by
    intro i
    by_cases hi : i = 0
    · subst hi
      exact ⟨_, tendsto_atTop_ciSup hmono hb⟩
    · exact tendsto_of_clock (hC i) (fun s₁ s₂ _ h => hmono h) hb (hlip i hi)
  choose p hp using hall
  exact ⟨p, tendsto_pi_nhds.mpr hp⟩

lemma endpoint_bot {c : ℝ → Pt} (hmono : Monotone fun s => c s 0)
    (hb : BddBelow (Set.range fun s => c s 0)) {C : Fin 4 → ℝ} (hC : ∀ i, 0 ≤ C i) (s₀ : ℝ)
    (hlip : ∀ i : Fin 4, i ≠ 0 → ∀ s₁ s₂, s₁ ≤ s₂ → s₂ ≤ s₀ →
      |c s₂ i - c s₁ i| ≤ C i * (c s₂ 0 - c s₁ 0)) :
    ∃ p : Pt, Tendsto c atBot (𝓝 p) := by
  have hall : ∀ i : Fin 4, ∃ p : ℝ, Tendsto (fun s => c s i) atBot (𝓝 p) := by
    intro i
    by_cases hi : i = 0
    · subst hi
      exact ⟨_, tendsto_atBot_ciInf hmono hb⟩
    · exact tendsto_of_clock_bot (hC i) (fun s₁ s₂ h _ => hmono h) hb (hlip i hi)
  choose p hp using hall
  exact ⟨p, tendsto_pi_nhds.mpr hp⟩

lemma abs_le_of_sq_bound {k w v : ℝ} (hk : 0 < k) (hv : 0 ≤ v) (h : k ^ 2 * w ^ 2 ≤ v ^ 2) :
    |w| ≤ 1 / k * v := by
  have h1 : k * |w| ≤ v := by
    by_contra hlt
    have hlt : v < k * |w| := not_le.mp hlt
    have := pow_lt_pow_left₀ hlt hv (by norm_num : (2:ℕ) ≠ 0)
    rw [mul_pow, sq_abs] at this
    linarith
  rw [div_mul_eq_mul_div, one_mul, le_div_iff₀ hk]
  linarith [mul_comm k |w|]


/-! ### N. Open FRW charts with `a` bounded below are globally hyperbolic -/

lemma cauchyTime_horo {a : ℝ → ℝ} {m0 : ℝ} (hm0 : 0 < m0) (h1 : ∀ t, m0 ≤ a t) :
    CauchyTime (horo a) := by
  have hs0 : 0 < m0 := hm0
  intro γ hcaus
  have hmono : StrictMono (fun s => γ s 0) := causal_time_mono hcaus
  have hb : ∀ s, 0 < vel γ s 0 → (∑ i, ∑ j, horo a (γ s) i j * vel γ s i * vel γ s j ≤ 0) →
      m0 ^ 2 * vel γ s 1 ^ 2 ≤ vel γ s 0 ^ 2 ∧
      ∀ i : Fin 4, i ≠ 0 → i ≠ 1 →
        (m0 * Real.exp (γ s 1)) ^ 2 * vel γ s i ^ 2 ≤ vel γ s 0 ^ 2 := by
    intro s hv0 hm
    rw [horo_quad] at hm
    have he2 : Ep (γ s 1) = Real.exp (γ s 1) ^ 2 := by
      unfold Ep; rw [two_mul, Real.exp_add]; ring
    rw [he2] at hm
    have hE := Real.exp_pos (γ s 1)
    have ha2 : m0 ^ 2 ≤ a (γ s 0) ^ 2 := pow_le_pow_left₀ hm0.le (h1 _) 2
    have q1 : m0 ^ 2 * vel γ s 1 ^ 2 ≤ a (γ s 0) ^ 2 * vel γ s 1 ^ 2 :=
      mul_le_mul_of_nonneg_right ha2 (sq_nonneg _)
    have q2 : ∀ w : ℝ, m0 ^ 2 * Real.exp (γ s 1) ^ 2 * w ^ 2 ≤
        a (γ s 0) ^ 2 * Real.exp (γ s 1) ^ 2 * w ^ 2 := fun w =>
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right ha2 (sq_nonneg _)) (sq_nonneg _)
    have p1 : 0 ≤ a (γ s 0) ^ 2 * vel γ s 1 ^ 2 := by positivity
    have p2 : 0 ≤ a (γ s 0) ^ 2 * Real.exp (γ s 1) ^ 2 * vel γ s 2 ^ 2 := by positivity
    have p3 : 0 ≤ a (γ s 0) ^ 2 * Real.exp (γ s 1) ^ 2 * vel γ s 3 ^ 2 := by positivity
    refine ⟨by linarith, fun i hi0 hi1 => ?_⟩
    rw [mul_pow]
    fin_cases i
    · exact absurd rfl hi0
    · exact absurd rfl hi1
    · show m0 ^ 2 * Real.exp (γ s 1) ^ 2 * vel γ s 2 ^ 2 ≤ _
      linarith [q2 (vel γ s 2)]
    · show m0 ^ 2 * Real.exp (γ s 1) ^ 2 * vel γ s 3 ^ 2 ≤ _
      linarith [q2 (vel γ s 3)]
  have hlip1 : ∀ s₁ s₂, s₁ ≤ s₂ →
      |γ s₂ 1 - γ s₁ 1| ≤ 1 / m0 * (γ s₂ 0 - γ s₁ 0) := by
    intro s₁ s₂ h12
    rcases eq_or_lt_of_le h12 with rfl | hlt
    · simp
    obtain ⟨hac, hae⟩ := hcaus s₁ s₂ hlt
    refine causal_lip h12 (hac 0) (hac 1) ?_
    filter_upwards [hae] with s hs hsI
    obtain ⟨hv0, hm⟩ := hs hsI
    exact abs_le_of_sq_bound hs0 hv0.le (hb s hv0 hm).1
  have hlip2 : ∀ (m : ℝ) (i : Fin 4), i ≠ 0 → i ≠ 1 → ∀ s₁ s₂, s₁ ≤ s₂ →
      (∀ s ∈ Set.Icc s₁ s₂, m ≤ γ s 1) →
      |γ s₂ i - γ s₁ i| ≤ 1 / (m0 * Real.exp m) * (γ s₂ 0 - γ s₁ 0) := by
    intro m i hi0 hi1 s₁ s₂ h12 hm1
    rcases eq_or_lt_of_le h12 with rfl | hlt
    · simp
    obtain ⟨hac, hae⟩ := hcaus s₁ s₂ hlt
    refine causal_lip h12 (hac 0) (hac i) ?_
    filter_upwards [hae] with s hs hsI
    obtain ⟨hv0, hm⟩ := hs hsI
    have hk : 0 < m0 * Real.exp m := mul_pos hs0 (Real.exp_pos _)
    refine abs_le_of_sq_bound hk hv0.le (le_trans ?_ ((hb s hv0 hm).2 i hi0 hi1))
    have hle : m0 * Real.exp m ≤ m0 * Real.exp (γ s 1) :=
      mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (hm1 s hsI)) hs0.le
    exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hk.le hle 2) (sq_nonneg _)
  constructor
  · rintro ⟨B, hB⟩
    have hB' : ∀ s, γ s 0 ≤ B := fun s => hB ⟨s, rfl⟩
    obtain ⟨m, hm1⟩ : ∃ m : ℝ, ∀ s, 0 ≤ s → m ≤ γ s 1 := by
      refine ⟨γ 0 1 - 1 / m0 * (B - γ 0 0), fun s hs => ?_⟩
      have h := (abs_le.mp (hlip1 0 s hs)).1
      have h2 : 1 / m0 * (γ s 0 - γ 0 0) ≤ 1 / m0 * (B - γ 0 0) :=
        mul_le_mul_of_nonneg_left (by linarith [hB' s]) (by positivity)
      linarith
    refine endpoint_top hmono.monotone ⟨B, hB⟩
      (C := fun i => if i = 1 then 1 / m0 else 1 / (m0 * Real.exp m))
      (fun i => by split_ifs <;> positivity) 0 ?_
    intro i hi s₁ s₂ h1 h12
    by_cases hi1 : i = 1
    · subst hi1
      simpa using hlip1 s₁ s₂ h12
    · simp only [if_neg hi1]
      exact hlip2 m i hi hi1 s₁ s₂ h12 (fun s hs => hm1 s (h1.trans hs.1))
  · rintro ⟨B, hB⟩
    have hB' : ∀ s, B ≤ γ s 0 := fun s => hB ⟨s, rfl⟩
    obtain ⟨m, hm1⟩ : ∃ m : ℝ, ∀ s, s ≤ 0 → m ≤ γ s 1 := by
      refine ⟨γ 0 1 - 1 / m0 * (γ 0 0 - B), fun s hs => ?_⟩
      have h := (abs_le.mp (hlip1 s 0 hs)).2
      have h2 : 1 / m0 * (γ 0 0 - γ s 0) ≤ 1 / m0 * (γ 0 0 - B) :=
        mul_le_mul_of_nonneg_left (by linarith [hB' s]) (by positivity)
      linarith
    refine endpoint_bot hmono.monotone ⟨B, hB⟩
      (C := fun i => if i = 1 then 1 / m0 else 1 / (m0 * Real.exp m))
      (fun i => by split_ifs <;> positivity) 0 ?_
    intro i hi s₁ s₂ h12 h2
    by_cases hi1 : i = 1
    · subst hi1
      simpa using hlip1 s₁ s₂ h12
    · simp only [if_neg hi1]
      exact hlip2 m i hi hi1 s₁ s₂ h12 (fun s hs => hm1 s (hs.2.trans h2))


/-! ### X. Polynomials as coefficient lists -/

/-- Horner evaluation of the coefficient list `l` (constant term first). -/
def pl : List ℝ → ℝ → ℝ
  | [], _ => 0
  | c :: cs, x => c + x * pl cs x

/-- Derivative of `pl l` at `x`. -/
def dpl : List ℝ → ℝ → ℝ
  | [], _ => 0
  | _ :: cs, x => pl cs x + x * dpl cs x

lemma hasDerivAt_pl (l : List ℝ) (x : ℝ) : HasDerivAt (pl l) (dpl l x) x := by
  induction l with
  | nil => simpa [pl, dpl] using hasDerivAt_const x (0 : ℝ)
  | cons c cs ih =>
    have := (hasDerivAt_const x c).add ((hasDerivAt_id x).mul ih)
    refine this.congr_deriv ?_
    simp [dpl]

lemma continuous_pl (l : List ℝ) : Continuous (pl l) :=
  continuous_iff_continuousAt.2 fun x => (hasDerivAt_pl l x).continuousAt

lemma pl_abs_le (l : List ℝ) {x : ℝ} (hx : |x| ≤ 1) : |pl l x| ≤ pl (l.map abs) 1 := by
  induction l with
  | nil => simp [pl]
  | cons c cs ih =>
    simp only [pl, List.map_cons, one_mul]
    calc |c + x * pl cs x| ≤ |c| + |x| * |pl cs x| := by
          rw [← abs_mul]; exact abs_add_le _ _
      _ ≤ |c| + 1 * pl (cs.map abs) 1 := by
          gcongr
      _ = |c| + pl (cs.map abs) 1 := by ring

/-- A list with non-negative entries. -/
def NonnegL (l : List ℝ) : Prop := ∀ c ∈ l, 0 ≤ c

lemma pl_nonneg {l : List ℝ} (hl : NonnegL l) {x : ℝ} (hx : 0 ≤ x) : 0 ≤ pl l x := by
  induction l with
  | nil => simp [pl]
  | cons c cs ih =>
    simp only [pl]
    have h1 := hl c (by simp)
    have h2 := ih (fun d hd => hl d (by simp [hd]))
    positivity

lemma dpl_nonneg {l : List ℝ} (hl : NonnegL l) {x : ℝ} (hx : 0 ≤ x) : 0 ≤ dpl l x := by
  induction l with
  | nil => simp [dpl]
  | cons c cs ih =>
    simp only [dpl]
    have hcs : NonnegL cs := fun d hd => hl d (by simp [hd])
    have h1 := pl_nonneg hcs hx
    have h2 := ih hcs
    positivity

lemma pl_mono {l : List ℝ} (hl : NonnegL l) {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) :
    pl l x ≤ pl l y := by
  induction l with
  | nil => simp [pl]
  | cons c cs ih =>
    simp only [pl]
    have hcs : NonnegL cs := fun d hd => hl d (by simp [hd])
    have h1 := ih hcs
    have h2 := pl_nonneg hcs hx
    nlinarith

lemma dpl_mono {l : List ℝ} (hl : NonnegL l) {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) :
    dpl l x ≤ dpl l y := by
  induction l with
  | nil => simp [dpl]
  | cons c cs ih =>
    simp only [dpl]
    have hcs : NonnegL cs := fun d hd => hl d (by simp [hd])
    have h1 := ih hcs
    have h2 := dpl_nonneg hcs hx
    have h3 := pl_mono hcs hx hxy
    nlinarith

lemma pl_ge_head {c : ℝ} {cs : List ℝ} (hl : NonnegL (c :: cs)) {x : ℝ} (hx : 0 ≤ x) :
    c ≤ pl (c :: cs) x := by
  simp only [pl]
  have hcs : NonnegL cs := fun d hd => hl d (List.mem_cons_of_mem c hd)
  have := pl_nonneg hcs hx
  nlinarith

/-! ### V. The ANEC kernel for a static profile with sign-changing `K'` -/

/-- A non-negative derivative of a bounded function is integrable on `ℝ`. -/
lemma integrable_of_deriv_bdd {F f : ℝ → ℝ} {C : ℝ} (hF : ∀ l, HasDerivAt F (f l) l)
    (hf : ∀ l, 0 ≤ f l) (hb : ∀ l, |F l| ≤ C) : Integrable f := by
  have hmono : Monotone F := monotone_of_deriv_nonneg (fun l => (hF l).differentiableAt)
    (fun l => by rw [(hF l).deriv]; exact hf l)
  have hba : BddAbove (Set.range F) := ⟨C, by rintro _ ⟨l, rfl⟩; exact (abs_le.mp (hb _)).2⟩
  have hbb : BddBelow (Set.range F) := ⟨-C, by rintro _ ⟨l, rfl⟩; exact (abs_le.mp (hb _)).1⟩
  have hT : Filter.Tendsto F Filter.atTop (nhds (⨆ l, F l)) := tendsto_atTop_ciSup hmono hba
  have hBt : Filter.Tendsto F Filter.atBot (nhds (⨅ l, F l)) := tendsto_atBot_ciInf hmono hbb
  have hI1 : IntegrableOn f (Set.Ioi 0) :=
    integrableOn_Ioi_deriv_of_nonneg (hF 0).continuousAt.continuousWithinAt
      (fun x _ => hF x) (fun x _ => hf x) hT
  have hG2 : ∀ l, HasDerivAt (fun l => -F (-l)) (f (-l)) l := fun l => by
    have := ((hF (-l)).comp l (hasDerivAt_neg l)).neg
    refine this.congr_deriv ?_
    ring
  have hG2top : Filter.Tendsto (fun l => -F (-l)) Filter.atTop (nhds (-(⨅ l, F l))) :=
    (hBt.comp Filter.tendsto_neg_atTop_atBot).neg
  have hI2 : IntegrableOn (fun l => f (-l)) (Set.Ioi 0) :=
    integrableOn_Ioi_deriv_of_nonneg (hG2 0).continuousAt.continuousWithinAt
      (fun x _ => hG2 x) (fun x _ => hf (-x)) hG2top
  have hI3 : IntegrableOn f (Set.Iio 0) := by
    have := hI2.comp_neg
    simpa using this
  have hI4 : IntegrableOn f (Set.Ici 0) := hI1.congr_set_ae Ioi_ae_eq_Ici.symm
  have := hI3.union hI4
  rwa [Set.Iio_union_Ici, integrableOn_univ] at this


/-- **Bounce ANEC kernel (open FRW).** A scale factor `a ≥ m₀ > 0` with Hubble rate `H`
(`ȧ = H a`, `Ḣ = H1`), `H` bounded, `a → ∞` at both ends, `2|Ḣ + 1/a²| ≤ q a` for the derivative `q`
of a bounded function; `τ` the cosmic time along a null ray in its affine parameter
(`τ' = 1/a(τ)`). Then `R_kk = −2(Ḣ + 1/a²)/a²` is integrable along the ray and its integral is
negative, whatever the sign of `Ḣ + 1/a²`. Identity: with `Φ = −2H/a`,
`−2(Ḣ + 1/a²)/a = Φ' − 2(H² + 1/a²)/a`. -/
theorem anec_neg_bounce {a H H1 Q q τ : ℝ → ℝ} {m0 CH CQ : ℝ}
    (hm : 0 < m0) (h1 : ∀ t, m0 ≤ a t) (hda : ∀ t, HasDerivAt a (H t * a t) t)
    (hH : ∀ t, HasDerivAt H (H1 t) t) (hH1c : Continuous H1) (hHb : ∀ t, |H t| ≤ CH)
    (hatop : Filter.Tendsto a Filter.atTop Filter.atTop)
    (habot : Filter.Tendsto a Filter.atBot Filter.atTop)
    (hQ : ∀ t, HasDerivAt Q (q t) t) (hQb : ∀ t, |Q t| ≤ CQ)
    (hdom : ∀ t, 2 * |H1 t + 1 / a t ^ 2| ≤ q t * a t)
    (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l) (htop : Filter.Tendsto τ Filter.atTop Filter.atTop)
    (hbot : Filter.Tendsto τ Filter.atBot Filter.atBot) :
    Integrable (fun l => -2 * (H1 (τ l) + 1 / a (τ l) ^ 2) / a (τ l) ^ 2) ∧
      (∫ l, -2 * (H1 (τ l) + 1 / a (τ l) ^ 2) / a (τ l) ^ 2) < 0 := by
  have ha0 : ∀ t, 0 < a t := fun t => lt_of_lt_of_le hm (h1 t)
  have hac : Continuous a := continuous_iff_continuousAt.2 fun t => (hda t).continuousAt
  have hτc : Continuous τ := continuous_iff_continuousAt.2 fun l => (hτ l).continuousAt
  have hq0 : ∀ t, 0 ≤ q t := fun t => by
    have h2 := hdom t
    have h3 : 0 ≤ q t * a t := le_trans (by positivity) h2
    exact nonneg_of_mul_nonneg_left h3 (ha0 t)
  have hG : ∀ l, HasDerivAt (fun l => Q (τ l)) (q (τ l) / a (τ l)) l := fun l =>
    ((hQ (τ l)).comp l (hτ l)).congr_deriv (by ring)
  have hnn : ∀ l, 0 ≤ q (τ l) / a (τ l) := fun l => div_nonneg (hq0 _) (ha0 _).le
  have hmaj : Integrable (fun l => q (τ l) / a (τ l)) :=
    integrable_of_deriv_bdd hG hnn (fun l => hQb (τ l))
  have hfc : Continuous (fun l => -2 * (H1 (τ l) + 1 / a (τ l) ^ 2) / a (τ l) ^ 2) := by
    have hden : Continuous fun l => a (τ l) ^ 2 := (hac.comp hτc).pow 2
    have hne : ∀ l, a (τ l) ^ 2 ≠ 0 := fun l => pow_ne_zero 2 (ha0 _).ne'
    exact (continuous_const.mul ((hH1c.comp hτc).add (continuous_const.div hden hne))).div
      hden hne
  have hint : Integrable (fun l => -2 * (H1 (τ l) + 1 / a (τ l) ^ 2) / a (τ l) ^ 2) := by
    refine Integrable.mono' hmaj hfc.aestronglyMeasurable
      (Filter.Eventually.of_forall fun l => ?_)
    have hal := ha0 (τ l)
    have hd := hdom (τ l)
    rw [Real.norm_eq_abs, abs_div, abs_mul, abs_of_pos (by positivity : (0:ℝ) < a (τ l) ^ 2)]
    have e2 : |(-2 : ℝ)| = 2 := by norm_num
    rw [e2, div_le_div_iff₀ (by positivity) hal]
    nlinarith [abs_nonneg (H1 (τ l) + 1 / a (τ l) ^ 2)]
  refine ⟨hint, ?_⟩
  set f : ℝ → ℝ := fun l => -2 * (H1 (τ l) + 1 / a (τ l) ^ 2) / a (τ l) ^ 2 with hf
  set Φ : ℝ → ℝ := fun t => -2 * H t / a t with hΦ
  have hΦd : ∀ t, HasDerivAt Φ (-2 * (H1 t - H t ^ 2) / a t) t := fun t => by
    have han := (ha0 t).ne'
    refine (((hH t).const_mul (-2)).div (hda t) han).congr_deriv ?_
    field_simp
    ring
  set g : ℝ → ℝ := fun l => 2 * (H (τ l) ^ 2 + 1 / a (τ l) ^ 2) / a (τ l) ^ 2 with hg
  have hFd : ∀ l, HasDerivAt (fun l => Φ (τ l)) (f l + g l) l := fun l => by
    refine ((hΦd (τ l)).comp l (hτ l)).congr_deriv ?_
    have han := (ha0 (τ l)).ne'
    simp only [hf, hg]
    field_simp
    ring
  have hg0 : ∀ l, 0 < g l := fun l => by
    have := ha0 (τ l)
    simp only [hg]
    positivity
  set Pf : ℝ → ℝ := fun l => ∫ x in (0:ℝ)..l, f x with hPf
  have hPfd : ∀ l, HasDerivAt Pf (f l) l :=
    fun l => (hfc.integral_hasStrictDerivAt 0 l).hasDerivAt
  set M : ℝ → ℝ := fun l => Φ (τ l) - Pf l with hM
  have hMd : ∀ l, HasDerivAt M (g l) l := fun l => by
    refine ((hFd l).sub (hPfd l)).congr_deriv ?_
    ring
  have hMmono : Monotone M :=
    monotone_of_deriv_nonneg (fun l => (hMd l).differentiableAt)
      (fun l => by rw [(hMd l).deriv]; exact (hg0 l).le)
  have hCH : 0 ≤ CH := le_trans (abs_nonneg _) (hHb 0)
  have hΦb : ∀ t, ‖Φ t‖ ≤ 2 * CH * (a t)⁻¹ := fun t => by
    have hat := ha0 t
    have e : Φ t = -2 * (H t * (a t)⁻¹) := by simp only [hΦ]; field_simp
    rw [Real.norm_eq_abs, e, abs_mul, abs_mul, abs_of_pos (inv_pos.mpr hat)]
    have e2 : |(-2 : ℝ)| = 2 := by norm_num
    rw [e2]
    have := mul_le_mul_of_nonneg_right (hHb t) (inv_pos.mpr hat).le
    linarith
  have hΦtop : Filter.Tendsto Φ Filter.atTop (nhds 0) := by
    refine squeeze_zero_norm hΦb ?_
    simpa using hatop.inv_tendsto_atTop.const_mul (2 * CH)
  have hΦbot : Filter.Tendsto Φ Filter.atBot (nhds 0) := by
    refine squeeze_zero_norm hΦb ?_
    simpa using habot.inv_tendsto_atTop.const_mul (2 * CH)
  have hFtop : Filter.Tendsto (fun l => Φ (τ l)) Filter.atTop (nhds 0) := hΦtop.comp htop
  have hFbot : Filter.Tendsto (fun l => Φ (τ (-l))) Filter.atTop (nhds 0) :=
    hΦbot.comp (hbot.comp Filter.tendsto_neg_atTop_atBot)
  have hPflim : Filter.Tendsto (fun l => Pf l - Pf (-l)) Filter.atTop (nhds (∫ x, f x)) := by
    have h := intervalIntegral_tendsto_integral hint Filter.tendsto_neg_atTop_atBot
      Filter.tendsto_id
    refine h.congr fun l => ?_
    have hi : ∀ p q : ℝ, IntervalIntegrable f volume p q := fun p q => hfc.intervalIntegrable p q
    simp only [hPf, id]
    rw [intervalIntegral.integral_interval_sub_left (hi 0 l) (hi 0 (-l))]
  have hDlim : Filter.Tendsto (fun l => M l - M (-l)) Filter.atTop (nhds (0 - 0 - ∫ x, f x)) := by
    have := (hFtop.sub hFbot).sub hPflim
    refine this.congr fun l => ?_
    simp only [hM]
    ring
  have hDmono : Monotone (fun l => M l - M (-l)) := fun p q hpq =>
    sub_le_sub (hMmono hpq) (hMmono (neg_le_neg hpq))
  have hDle : ∀ l, M l - M (-l) ≤ 0 - 0 - ∫ x, f x := fun l => hDmono.ge_of_tendsto hDlim l
  have hMs : StrictMono M := strictMono_of_deriv_pos (fun l => by rw [(hMd l).deriv]; exact hg0 l)
  have h1' := hDle 1
  have h2' : M (-1) < M 1 := hMs (by norm_num)
  linarith

lemma contDiff_Th (k : ℝ) : ContDiff ℝ ∞ (Th k) := by
  have hs : ContDiff ℝ ∞ (fun t => Real.sinh (k * t)) :=
    Real.contDiff_sinh.comp (contDiff_const.mul contDiff_id)
  exact hs.div (contDiff_cosh_mul k) (fun t => (Real.cosh_pos _).ne')

lemma cosh_ge_exp_half (y : ℝ) : Real.exp y / 2 ≤ Real.cosh y ∧ Real.exp (-y) / 2 ≤ Real.cosh y := by
  rw [Real.cosh_eq]
  have := Real.exp_pos y
  have := Real.exp_pos (-y)
  constructor <;> linarith

/-- `¬MC` for the weak-energy law gives `¬MC` for the null-energy law. -/
lemma not_MC_anom_of_anomW {α β : ℝ} {A : Admissibility} (h : ¬ MC (T_anomW α β) A) :
    ¬ MC (T_anom α β) A := by
  intro hMC
  apply h
  intro g S Γ hs hmem
  exact hMC g S Γ hs (anomW_subset α β g hmem)

namespace U3Ode
open Real Set


/-! ### The vacuum + Λ bounce equation of the anomaly model on open FRW (`α = -1`, `β = -r`)

Variables: `h = H = ȧ/a`, `p = Ḣ`, `q = Ḧ`, `u = 1/a² = exp (-2 la)`, `la = ln a`.
`ρ_cl + p_cl = 0` on the open FRW chart is the third-order equation `d³H/dt³ = F r H Ḣ Ḧ u`. -/

/-- Right-hand side of `d³H/dt³ = F` (the equation `ρ_cl + p_cl = 0`, `α = -1`, `β = -r`, `k = -1`). -/
def F (r h p q u : ℝ) : ℝ :=
  -2 * h ^ 2 * p * r - 2 * h ^ 2 * r * u + 2 * h ^ 2 * u - 3 * h * q - 6 * p ^ 2 + 2 * p * r * u
    - 2 * p * u - p + 2 * r * u ^ 2 + 2 * u ^ 2 - u

/-- The first integral `ρ_cl / 3` (with `X = H² - u`): `X + r X² + u² + 2uH² + 6H²Ḣ + 2HḦ - Ḣ²`. -/
def Lf (r h p q u : ℝ) : ℝ :=
  (h ^ 2 - u) + r * (h ^ 2 - u) ^ 2 + u ^ 2 + 2 * u * h ^ 2 + 6 * h ^ 2 * p + 2 * h * q - p ^ 2

/-- The Lyapunov-type quantity `V = 2Ḧ + 6HḢ + (2 - 2(r-1)u)H + (4r/3)H³`. -/
def Vf (r h p q u : ℝ) : ℝ := 2 * q + 6 * (h * p) + (2 - 2 * (r - 1) * u) * h + 4 * r / 3 * h ^ 3

/-- The constant `C(r) = (r-1)²/6 + 4(r+1)`. -/
def Cc (r : ℝ) : ℝ := (r - 1) ^ 2 / 6 + 4 * (r + 1)

/-- `u = 1/a² = exp (-2 ln a)`. -/
def uf (la : ℝ → ℝ) (t : ℝ) : ℝ := Real.exp (-2 * la t)

/-- `V` along a curve `(h, p, q, la)`. -/
def Vs (r : ℝ) (h p q la : ℝ → ℝ) (t : ℝ) : ℝ := Vf r (h t) (p t) (q t) (uf la t)

/-- The bound `V(t₀) · exp (C u(t₀) / (2 r (1 - u(t₀))))`. -/
def Vmax (r : ℝ) (h p q la : ℝ → ℝ) (t0 : ℝ) : ℝ :=
  Vs r h p q la t0 * Real.exp (Cc r / (2 * (r * (1 - uf la t0))) * uf la t0)

/-- `(h, p, q, la)` solves the bounce problem on `[0, T)`: `ln a` has derivative `H`, `H' = p`,
`p' = q`, `q' = F r h p q u`, with the time-symmetric bounce data `H = Ḣ = Ḧ = 0`, `a = 1` at
`t = 0`. -/
structure IsSol (r T : ℝ) (h p q la : ℝ → ℝ) : Prop where
  h0 : h 0 = 0
  p0 : p 0 = 0
  q0 : q 0 = 0
  la0 : la 0 = 0
  dh : ∀ t, 0 ≤ t → t < T → HasDerivAt h (p t) t
  dp : ∀ t, 0 ≤ t → t < T → HasDerivAt p (q t) t
  dq : ∀ t, 0 ≤ t → t < T → HasDerivAt q (F r (h t) (p t) (q t) (uf la t)) t
  dla : ∀ t, 0 ≤ t → t < T → HasDerivAt la (h t) t

lemma le_of_hasDerivAt_nonneg {f f' : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hd : ∀ x, a ≤ x → x ≤ b → HasDerivAt f (f' x) x)
    (h0 : ∀ x, a < x → x < b → 0 ≤ f' x) : f a ≤ f b := by
  have hc : ContinuousOn f (Icc a b) := fun x hx =>
    (hd x hx.1 hx.2).continuousAt.continuousWithinAt
  refine monotoneOn_of_deriv_nonneg (convex_Icc a b) hc ?_ ?_ (left_mem_Icc.2 hab)
    (right_mem_Icc.2 hab) hab
  · intro x hx
    rw [interior_Icc] at hx
    exact (hd x hx.1.le hx.2.le).differentiableAt.differentiableWithinAt
  · intro x hx
    rw [interior_Icc] at hx
    rw [(hd x hx.1.le hx.2.le).deriv]
    exact h0 x hx.1 hx.2

lemma ge_of_hasDerivAt_nonpos {f f' : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hd : ∀ x, a ≤ x → x ≤ b → HasDerivAt f (f' x) x)
    (h0 : ∀ x, a < x → x < b → f' x ≤ 0) : f b ≤ f a := by
  have hc : ContinuousOn f (Icc a b) := fun x hx =>
    (hd x hx.1 hx.2).continuousAt.continuousWithinAt
  refine antitoneOn_of_deriv_nonpos (convex_Icc a b) hc ?_ ?_ (left_mem_Icc.2 hab)
    (right_mem_Icc.2 hab) hab
  · intro x hx
    rw [interior_Icc] at hx
    exact (hd x hx.1.le hx.2.le).differentiableAt.differentiableWithinAt
  · intro x hx
    rw [interior_Icc] at hx
    rw [(hd x hx.1.le hx.2.le).deriv]
    exact h0 x hx.1 hx.2

lemma lt_of_hasDerivAt_pos {f f' : ℝ → ℝ} {a b : ℝ} (hab : a < b)
    (hd : ∀ x, a ≤ x → x ≤ b → HasDerivAt f (f' x) x)
    (h0 : ∀ x, a < x → x < b → 0 < f' x) : f a < f b := by
  have hc : ContinuousOn f (Icc a b) := fun x hx =>
    (hd x hx.1 hx.2).continuousAt.continuousWithinAt
  refine strictMonoOn_of_deriv_pos (convex_Icc a b) hc ?_ (left_mem_Icc.2 hab.le)
    (right_mem_Icc.2 hab.le) hab
  intro x hx
  rw [interior_Icc] at hx
  rw [(hd x hx.1.le hx.2.le).deriv]
  exact h0 x hx.1 hx.2

lemma hV_id (r h p q u : ℝ) : h * Vf r h p q u
    = p ^ 2 + Lf r h p q u + u - (r + 1) * u ^ 2 + h ^ 2 + r * h ^ 4 / 3 := by
  unfold Vf Lf; ring

lemma P_pos {r u : ℝ} (hr : 0 < r) (hu0 : 0 < u) (hu1 : u < 1) :
    0 < r + u - (r + 1) * u ^ 2 := by
  have e : r + u - (r + 1) * u ^ 2 = (1 - u) * (r + (r + 1) * u) := by ring
  rw [e]
  exact mul_pos (sub_pos.2 hu1) (by positivity)

/-- **A priori estimates for the vacuum + Λ bounce of the anomaly model (`α < 0`, `β = rα`, `r > 0`).**
For every `r > 0`, every `T` and every solution on `[0, T)` of the bounce problem:
(1) the first integral is constant, `Lf = r` (so `ρ_cl = 3r > 0`);
(2) for `0 < t < T`: `H > 0`, `ln a > 0` (so `u < 1`) and `V > 0`;
(3) for `0 < t < T`: `V ≤ C t`, `r H³ ≤ 3 C t`, `Ḣ² ≤ H C t` (bounds depending only on `r` and `t`:
no blow-up in finite time);
(4) for `0 < t₀ ≤ t < T`: `V(t) ≤ Vmax(t₀)`, `r (1 - u(t₀)) ≤ H(t) Vmax(t₀)` (a positive lower bound for
`H` that does not depend on `t` or `T`), `Ḣ² ≤ H Vmax(t₀)`, `r H³ ≤ 3 Vmax(t₀)`. -/
theorem u3_ode_estimates (r T : ℝ) (hr : 0 < r) (h p q la : ℝ → ℝ) (hs : IsSol r T h p q la) :
    (∀ t, 0 ≤ t → t < T → Lf r (h t) (p t) (q t) (uf la t) = r) ∧
    (∀ t, 0 < t → t < T → 0 < h t ∧ 0 < la t ∧ 0 < Vs r h p q la t) ∧
    (∀ t, 0 < t → t < T → Vs r h p q la t ≤ Cc r * t ∧ r * h t ^ 3 ≤ 3 * (Cc r * t) ∧
      p t ^ 2 ≤ h t * (Cc r * t)) ∧
    (∀ t0 t, 0 < t0 → t0 ≤ t → t < T →
      Vs r h p q la t ≤ Vmax r h p q la t0 ∧
      r * (1 - uf la t0) ≤ h t * Vmax r h p q la t0 ∧
      p t ^ 2 ≤ h t * Vmax r h p q la t0 ∧
      r * h t ^ 3 ≤ 3 * Vmax r h p q la t0) := by
  rcases le_or_gt T 0 with hT | hT
  · exact ⟨fun t a b => by exfalso; linarith, fun t a b => by exfalso; linarith,
      fun t a b => by exfalso; linarith, fun t0 t a b c => by exfalso; linarith⟩
  have e0 : uf la 0 = 1 := by simp [uf, hs.la0]
  have upos : ∀ t, 0 < uf la t := fun t => Real.exp_pos _
  have Cpos : 0 < Cc r := by unfold Cc; positivity
  have hu : ∀ t, 0 ≤ t → t < T → HasDerivAt (uf la) (-2 * h t * uf la t) t := by
    intro t h1 h2
    have := ((hs.dla t h1 h2).const_mul (-2)).exp
    exact this.congr_deriv (by simp only [uf]; ring)
  -- the first integral
  have hL : ∀ t, 0 ≤ t → t < T →
      HasDerivAt (fun s => Lf r (h s) (p s) (q s) (uf la s)) ((fun _ => (0:ℝ)) t) t := by
    intro t h1 h2
    have dh := hs.dh t h1 h2
    have dp := hs.dp t h1 h2
    have dq := hs.dq t h1 h2
    have du := hu t h1 h2
    have dX := (dh.mul dh).sub du
    have tot := ((((((dX.add ((dX.mul dX).const_mul r)).add (du.mul du)).add
      ((du.mul (dh.mul dh)).const_mul 2)).add (((dh.mul dh).mul dp).const_mul 6)).add
      ((dh.mul dq).const_mul 2)).sub (dp.mul dp))
    have e : (fun s => Lf r (h s) (p s) (q s) (uf la s)) = fun s =>
        (h s * h s - uf la s) + r * ((h s * h s - uf la s) * (h s * h s - uf la s))
          + uf la s * uf la s + 2 * (uf la s * (h s * h s)) + 6 * (h s * h s * p s)
          + 2 * (h s * q s) - p s * p s := by
      funext s; simp only [Lf]; ring
    rw [e]
    exact tot.congr_deriv (by simp only [F, Pi.add_apply, Pi.mul_apply, Pi.sub_apply]; ring)
  have hLr : ∀ t, 0 ≤ t → t < T → Lf r (h t) (p t) (q t) (uf la t) = r := by
    intro t h1 h2
    have hd : ∀ x, 0 ≤ x → x ≤ t →
        HasDerivAt (fun s => Lf r (h s) (p s) (q s) (uf la s)) ((fun _ => (0:ℝ)) x) x :=
      fun x a b => hL x a (lt_of_le_of_lt b h2)
    have a1 := le_of_hasDerivAt_nonneg h1 hd (fun _ _ _ => le_rfl)
    have a2 := ge_of_hasDerivAt_nonpos h1 hd (fun _ _ _ => le_rfl)
    have z : Lf r (h 0) (p 0) (q 0) (uf la 0) = r := by
      rw [hs.h0, hs.p0, hs.q0, e0]; unfold Lf; ring
    linarith
  have hVid : ∀ t, 0 ≤ t → t < T → h t * Vs r h p q la t
      = p t ^ 2 + r + uf la t - (r + 1) * uf la t ^ 2 + h t ^ 2 + r * h t ^ 4 / 3 := by
    intro t h1 h2
    show h t * Vf r (h t) (p t) (q t) (uf la t) = _
    rw [hV_id, hLr t h1 h2]
  -- positivity of `H` just after the bounce
  have hc : F r (h 0) (p 0) (q 0) (uf la 0) = 2 * r + 1 := by
    rw [hs.h0, hs.p0, hs.q0, e0]; unfold F; ring
  have hq0 := hs.dq 0 le_rfl hT
  rw [hc] at hq0
  have ev := (hasDerivAt_iff_tendsto_slope.1 hq0).eventually
    (lt_mem_nhds (by linarith : (0:ℝ) < 2 * r + 1))
  rw [eventually_nhdsWithin_iff] at ev
  obtain ⟨δ, hδ, hball⟩ := Metric.eventually_nhds_iff.1 ev
  have qpos : ∀ t, 0 < t → t < δ → 0 < q t := by
    intro t h1 h2
    have := hball (y := t) (by rw [Real.dist_eq, sub_zero, abs_of_pos h1]; exact h2)
      (by simp [h1.ne'])
    rw [slope_def_field, hs.q0, sub_zero, sub_zero] at this
    have := mul_pos this h1
    rwa [div_mul_cancel₀ _ h1.ne'] at this
  obtain ⟨ε, hε0, hεδ, hεT⟩ : ∃ ε, 0 < ε ∧ ε < δ ∧ ε < T :=
    ⟨min δ T / 2, half_pos (lt_min hδ hT),
      lt_of_lt_of_le (half_lt_self (lt_min hδ hT)) (min_le_left _ _),
      lt_of_lt_of_le (half_lt_self (lt_min hδ hT)) (min_le_right _ _)⟩
  have ppos : ∀ t, 0 < t → t ≤ ε → 0 < p t := by
    intro t h1 h2
    have := lt_of_hasDerivAt_pos h1 (f := p) (f' := q)
      (fun x a b => hs.dp x a (by linarith)) (fun x a b => qpos x a (by linarith))
    rwa [hs.p0] at this
  have hpos1 : ∀ t, 0 < t → t ≤ ε → 0 < h t := by
    intro t h1 h2
    have := lt_of_hasDerivAt_pos h1 (f := h) (f' := p)
      (fun x a b => hs.dh x a (by linarith)) (fun x a b => ppos x a (by linarith))
    rwa [hs.h0] at this
  have hcont : ∀ a b, 0 ≤ a → b < T → ContinuousOn h (Icc a b) := fun a b ha hb x hx =>
    (hs.dh x (ha.trans hx.1) (lt_of_le_of_lt hx.2 hb)).continuousAt.continuousWithinAt
  -- `H` has no zero after the bounce
  have hpos : ∀ t, 0 < t → t < T → 0 < h t := by
    intro t1 h1 h2
    by_contra hneg
    push_neg at hneg
    rcases le_or_gt t1 ε with hle | hgt
    · linarith [hpos1 t1 h1 hle]
    have hc1 := hcont ε t1 hε0.le h2
    have hSc : IsCompact (Icc ε t1 ∩ h ⁻¹' Iic 0) :=
      isCompact_Icc.of_isClosed_subset
        (hc1.preimage_isClosed_of_isClosed isClosed_Icc isClosed_Iic) inter_subset_left
    obtain ⟨s, hsS, hsmin⟩ := hSc.exists_isLeast ⟨t1, ⟨hgt.le, le_rfl⟩, hneg⟩
    have hs1 : ε ≤ s := hsS.1.1
    have hs2 : s ≤ t1 := hsS.1.2
    have hsle : h s ≤ 0 := hsS.2
    have hsT : s < T := lt_of_le_of_lt hs2 h2
    have hnn : ∀ x, 0 ≤ x → x < s → 0 ≤ h x := by
      intro x a b
      rcases le_or_gt x ε with c | c
      · rcases eq_or_lt_of_le a with e | e
        · rw [← e, hs.h0]
        · exact (hpos1 x e c).le
      · by_contra hx
        push_neg at hx
        have := hsmin ⟨⟨c.le, b.le.trans hs2⟩, hx.le⟩
        linarith
    have hs0 : h s = 0 := by
      by_contra hne
      have hlt : h s < 0 := lt_of_le_of_ne hsle hne
      obtain ⟨x, hx, hx0⟩ := intermediate_value_Icc' hs1 (hcont ε s hε0.le hsT)
        ⟨hlt.le, (hpos1 ε hε0 le_rfl).le⟩
      have h3 := hsmin ⟨⟨hx.1, hx.2.trans hs2⟩, hx0.le⟩
      have h4 : x = s := le_antisymm hx.2 h3
      rw [h4] at hx0
      exact hne hx0
    have hla_ε : 0 < la ε := by
      have := lt_of_hasDerivAt_pos hε0 (f := la) (f' := h)
        (fun x a b => hs.dla x a (by linarith)) (fun x a b => hpos1 x a b.le)
      rwa [hs.la0] at this
    have hla_s : la ε ≤ la s := le_of_hasDerivAt_nonneg hs1 (f := la) (f' := h)
      (fun x a b => hs.dla x (by linarith) (by linarith)) (fun x a b => hnn x (by linarith) b)
    have hus : uf la s < 1 := by
      simp only [uf]
      calc Real.exp (-2 * la s) < Real.exp 0 := Real.exp_lt_exp.2 (by linarith)
        _ = 1 := Real.exp_zero
    have hid := hVid s (by linarith) hsT
    rw [hs0] at hid
    have := P_pos hr (upos s) hus
    nlinarith [sq_nonneg (p s)]
  have lapos : ∀ t, 0 < t → t < T → 0 < la t := by
    intro t h1 h2
    have := lt_of_hasDerivAt_pos h1 (f := la) (f' := h)
      (fun x a b => hs.dla x a (by linarith)) (fun x a b => hpos x a (by linarith))
    rwa [hs.la0] at this
  have ult : ∀ t, 0 < t → t < T → uf la t < 1 := fun t h1 h2 => by
    have := lapos t h1 h2
    simp only [uf]
    calc Real.exp (-2 * la t) < Real.exp 0 := Real.exp_lt_exp.2 (by linarith)
      _ = 1 := Real.exp_zero
  have Vpos : ∀ t, 0 < t → t < T → 0 < Vs r h p q la t := by
    intro t h1 h2
    have hid := hVid t h1.le h2
    have hP := P_pos hr (upos t) (ult t h1 h2)
    have hh := hpos t h1 h2
    have a4 : 0 ≤ r * h t ^ 4 / 3 := by positivity
    have : 0 < h t * Vs r h p q la t := by
      rw [hid]; linarith [sq_nonneg (p t), sq_nonneg (h t)]
    exact (pos_iff_pos_of_mul_pos this).1 hh
  -- derivative of `V`
  have hVd : ∀ t, 0 ≤ t → t < T → HasDerivAt (Vs r h p q la)
      (4 * (r + 1) * uf la t ^ 2 + 2 * (r - 1) * uf la t * p t - 2 * uf la t - 6 * p t ^ 2) t := by
    intro t h1 h2
    have dh := hs.dh t h1 h2
    have dp := hs.dp t h1 h2
    have dq := hs.dq t h1 h2
    have du := hu t h1 h2
    have tot := (((dq.const_mul 2).add ((dh.mul dp).const_mul 6)).add
      (((du.const_mul (2 * (r - 1))).const_sub 2).mul dh)).add
      (((dh.mul dh).mul dh).const_mul (4 * r / 3))
    have e : Vs r h p q la = fun s => 2 * q s + 6 * (h s * p s)
        + (2 - 2 * (r - 1) * uf la s) * h s + 4 * r / 3 * (h s * h s * h s) := by
      funext s; simp only [Vs, Vf]; ring
    rw [e]
    exact tot.congr_deriv (by simp only [F, Pi.add_apply, Pi.mul_apply, Pi.sub_apply]; ring)
  have Vd_le : ∀ (u pp : ℝ), 4 * (r + 1) * u ^ 2 + 2 * (r - 1) * u * pp - 2 * u - 6 * pp ^ 2
      ≤ Cc r * u ^ 2 - 2 * u := by
    intro u pp; unfold Cc; nlinarith [sq_nonneg (pp - (r - 1) * u / 6)]
  have V0 : Vs r h p q la 0 = 0 := by
    simp only [Vs]; rw [hs.h0, hs.p0, hs.q0]; unfold Vf; ring
  have VleCt : ∀ t, 0 < t → t < T → Vs r h p q la t ≤ Cc r * t := by
    intro t h1 h2
    have := le_of_hasDerivAt_nonneg h1.le (f := fun s => Cc r * s - Vs r h p q la s)
      (f' := fun x => Cc r - (4 * (r + 1) * uf la x ^ 2 + 2 * (r - 1) * uf la x * p x
        - 2 * uf la x - 6 * p x ^ 2))
      (fun x a b => (((hasDerivAt_id x).const_mul (Cc r)).sub
        (hVd x a (by linarith))).congr_deriv (by ring))
      (fun x a b => by
        have h3 := Vd_le (uf la x) (p x)
        have hu1 := ult x a (by linarith)
        have hu0 := upos x
        have hu2 : uf la x ^ 2 ≤ 1 := by nlinarith
        nlinarith [mul_nonneg Cpos.le (sub_nonneg.2 hu2)])
    rw [V0] at this
    linarith
  have hB : ∀ t, 0 < t → t < T → ∀ W, Vs r h p q la t ≤ W →
      r * h t ^ 3 ≤ 3 * W ∧ p t ^ 2 ≤ h t * W := by
    intro t h1 h2 W hW
    have hid := hVid t h1.le h2
    have hP := P_pos hr (upos t) (ult t h1 h2)
    have hh := hpos t h1 h2
    have hW' : h t * Vs r h p q la t ≤ h t * W := mul_le_mul_of_nonneg_left hW hh.le
    have a4 : 0 ≤ r * h t ^ 4 / 3 := by positivity
    constructor
    · have : h t * (r * h t ^ 3) ≤ h t * (3 * W) := by
        nlinarith [hid, hP, hW', sq_nonneg (p t), sq_nonneg (h t)]
      exact le_of_mul_le_mul_left this hh
    · nlinarith [hid, hP, hW', sq_nonneg (h t), a4]
  -- the uniform bounds after a time `t₀ > 0`
  have tail : ∀ t0 t, 0 < t0 → t0 ≤ t → t < T →
      Vs r h p q la t ≤ Vmax r h p q la t0 ∧
      r * (1 - uf la t0) ≤ h t * Vs r h p q la t := by
    intro t0 t h0 h01 h2
    have hu0 := ult t0 h0 (by linarith)
    obtain ⟨m, hm⟩ : ∃ m, m = r * (1 - uf la t0) := ⟨_, rfl⟩
    have hmpos : 0 < m := by rw [hm]; exact mul_pos hr (sub_pos.2 hu0)
    have umono : ∀ x, t0 ≤ x → x < T → uf la x ≤ uf la t0 := by
      intro x a b
      have := le_of_hasDerivAt_nonneg a (f := la) (f' := h)
        (fun y c d => hs.dla y (by linarith) (by linarith))
        (fun y c d => (hpos y (by linarith) (by linarith)).le)
      simp only [uf]; exact Real.exp_le_exp.2 (by linarith)
    have hmV : ∀ x, t0 ≤ x → x < T → m ≤ h x * Vs r h p q la x := by
      intro x a b
      have hx0 : 0 < x := by linarith
      rw [hVid x hx0.le b, hm]
      have h1 := umono x a b
      have h3 := upos x
      have h4 := ult x hx0 b
      have h5 : 0 ≤ (1 - uf la x) * ((r + 1) * uf la x) :=
        mul_nonneg (by linarith) (mul_nonneg (by linarith) h3.le)
      have a4 : 0 ≤ r * h x ^ 4 / 3 := by positivity
      nlinarith [sq_nonneg (p x), sq_nonneg (h x), mul_nonneg hr.le (sub_nonneg.2 h1)]
    have Φanti := ge_of_hasDerivAt_nonpos h01
      (f := fun s => Vs r h p q la s * Real.exp (Cc r / (2 * m) * uf la s))
      (f' := fun x => (4 * (r + 1) * uf la x ^ 2 + 2 * (r - 1) * uf la x * p x - 2 * uf la x
          - 6 * p x ^ 2) * Real.exp (Cc r / (2 * m) * uf la x)
        + Vs r h p q la x * (Real.exp (Cc r / (2 * m) * uf la x)
          * (Cc r / (2 * m) * (-2 * h x * uf la x))))
      (fun x a b => (hVd x (by linarith) (by linarith)).mul
        (((hu x (by linarith) (by linarith)).const_mul (Cc r / (2 * m))).exp))
      (fun x a b => by
        have hx0 : 0 < x := by linarith
        have hxT : x < T := by linarith
        have hE := Real.exp_pos (Cc r / (2 * m) * uf la x)
        have h1 := Vd_le (uf la x) (p x)
        have h3 := hmV x a.le hxT
        have h4 : Cc r ≤ Cc r / m * (h x * Vs r h p q la x) := by
          rw [div_mul_eq_mul_div, le_div_iff₀ hmpos]
          exact mul_le_mul_of_nonneg_left h3 Cpos.le
        have hu1 := ult x hx0 hxT
        have hu0' := upos x
        have h5 : (4 * (r + 1) * uf la x ^ 2 + 2 * (r - 1) * uf la x * p x - 2 * uf la x
            - 6 * p x ^ 2) - Cc r / m * (h x * Vs r h p q la x) * uf la x ≤ 0 := by
          nlinarith [mul_le_mul_of_nonneg_right h4 hu0'.le,
            mul_nonneg Cpos.le (mul_nonneg hu0'.le (sub_nonneg.2 hu1.le))]
        have e : (4 * (r + 1) * uf la x ^ 2 + 2 * (r - 1) * uf la x * p x - 2 * uf la x
              - 6 * p x ^ 2) * Real.exp (Cc r / (2 * m) * uf la x)
            + Vs r h p q la x * (Real.exp (Cc r / (2 * m) * uf la x)
              * (Cc r / (2 * m) * (-2 * h x * uf la x)))
            = Real.exp (Cc r / (2 * m) * uf la x)
              * ((4 * (r + 1) * uf la x ^ 2 + 2 * (r - 1) * uf la x * p x - 2 * uf la x
                - 6 * p x ^ 2) - Cc r / m * (h x * Vs r h p q la x) * uf la x) := by ring
        rw [e]
        exact mul_nonpos_of_nonneg_of_nonpos hE.le h5)
    have hE1 : 1 ≤ Real.exp (Cc r / (2 * m) * uf la t) :=
      Real.one_le_exp (mul_nonneg (div_nonneg Cpos.le (by linarith)) (upos t).le)
    have hVt := Vpos t (by linarith) h2
    have h6 : Vs r h p q la t ≤ Vs r h p q la t * Real.exp (Cc r / (2 * m) * uf la t) :=
      le_mul_of_one_le_right hVt.le hE1
    have h7 := hmV t h01 h2
    subst hm
    exact ⟨le_trans h6 Φanti, h7⟩
  refine ⟨hLr, fun t h1 h2 => ⟨hpos t h1 h2, lapos t h1 h2, Vpos t h1 h2⟩,
    fun t h1 h2 => ⟨VleCt t h1 h2, hB t h1 h2 _ (VleCt t h1 h2)⟩, ?_⟩
  intro t0 t h0 h01 h2
  obtain ⟨a, b⟩ := tail t0 t h0 h01 h2
  have ht : 0 < t := by linarith
  have hh := hpos t ht h2
  obtain ⟨c, d⟩ := hB t ht h2 _ a
  exact ⟨a, le_trans b (mul_le_mul_of_nonneg_left a hh.le), d, c⟩


open scoped ContDiff

/-! ### Global existence for the bounce problem -/

/-- The vector field of the bounce equation in the variables `x = (h, p, q, ln a)`. -/
def fld (r : ℝ) (x : Fin 4 → ℝ) : Fin 4 → ℝ :=
  ![x 1, x 2, F r (x 0) (x 1) (x 2) (Real.exp (-2 * x 3)), x 0]

lemma cd_coord (i : Fin 4) : ContDiff ℝ ∞ (fun x : Fin 4 → ℝ => x i) :=
  contDiff_pi.1 (contDiff_id (𝕜 := ℝ) (E := Fin 4 → ℝ)) i

lemma contDiff_fld (r : ℝ) : ContDiff ℝ ∞ (fld r) := by
  refine contDiff_pi.2 fun i => ?_
  fin_cases i
  · show ContDiff ℝ ∞ (fun x : Fin 4 → ℝ => x 1)
    exact cd_coord 1
  · show ContDiff ℝ ∞ (fun x : Fin 4 → ℝ => x 2)
    exact cd_coord 2
  · have h0 := cd_coord 0
    have h1 := cd_coord 1
    have h2 := cd_coord 2
    have h3 : ContDiff ℝ ∞ (fun x : Fin 4 → ℝ => Real.exp (-2 * x 3)) :=
      (contDiff_const.mul (cd_coord 3)).exp
    show ContDiff ℝ ∞ (fun x : Fin 4 → ℝ => F r (x 0) (x 1) (x 2) (Real.exp (-2 * x 3)))
    unfold F
    fun_prop
  · show ContDiff ℝ ∞ (fun x : Fin 4 → ℝ => x 0)
    exact cd_coord 0

/-- Coordinatewise clamp to `[-R, R]`. -/
def cl (R : ℝ) (x : Fin 4 → ℝ) : Fin 4 → ℝ := fun i => max (-R) (min R (x i))

lemma cl_norm_le {R : ℝ} (hR : 0 ≤ R) (x : Fin 4 → ℝ) : ‖cl R x‖ ≤ R := by
  rw [pi_norm_le_iff_of_nonneg hR]
  intro i
  rw [Real.norm_eq_abs, abs_le]
  constructor
  · exact le_max_left _ _
  · exact max_le (by linarith) (min_le_left _ _)

lemma cl_eq_self {R : ℝ} {x : Fin 4 → ℝ} (hx : ‖x‖ ≤ R) : cl R x = x := by
  have hR : 0 ≤ R := le_trans (norm_nonneg _) hx
  funext i
  have := (pi_norm_le_iff_of_nonneg hR).1 hx i
  rw [Real.norm_eq_abs, abs_le] at this
  simp only [cl]
  rw [min_eq_right this.2, max_eq_right this.1]

lemma lipschitz_cl (R : ℝ) : LipschitzWith 1 (cl R) := by
  refine LipschitzWith.of_dist_le_mul fun x y => ?_
  rw [NNReal.coe_one, one_mul, dist_pi_le_iff dist_nonneg]
  intro i
  have h1 : LipschitzWith 1 (fun a : ℝ => max (-R) (min R a)) :=
    (LipschitzWith.id.const_min R).const_max (-R)
  have := h1.dist_le_mul (x i) (y i)
  rw [NNReal.coe_one, one_mul] at this
  exact this.trans (dist_le_pi_dist x y i)

/-- A `C¹` vector field composed with the clamp is globally Lipschitz and bounded. -/
lemma trunc_lip_bdd (r R : ℝ) (hR : 0 ≤ R) :
    ∃ K L : NNReal, LipschitzWith K (fun x => fld r (cl R x)) ∧ ∀ x, ‖fld r (cl R x)‖ ≤ L := by
  have hc : ContDiff ℝ 1 (fld r) := (contDiff_fld r).of_le (by exact_mod_cast le_top)
  have hcomp : IsCompact (Metric.closedBall (0 : Fin 4 → ℝ) R) := isCompact_closedBall 0 R
  obtain ⟨C, hC⟩ := hcomp.exists_bound_of_continuousOn
    (hc.continuous_fderiv one_ne_zero).continuousOn
  obtain ⟨L, hL⟩ := hcomp.exists_bound_of_continuousOn (contDiff_fld r).continuous.continuousOn
  have hmem : ∀ x, cl R x ∈ Metric.closedBall (0 : Fin 4 → ℝ) R := fun x => by
    rw [mem_closedBall_zero_iff]; exact cl_norm_le hR x
  have hlip : LipschitzOnWith (Real.toNNReal C) (fld r) (Metric.closedBall (0 : Fin 4 → ℝ) R) := by
    refine Convex.lipschitzOnWith_of_nnnorm_fderiv_le (𝕜 := ℝ) (fun x _ => ?_) (fun x hx => ?_)
      (convex_closedBall 0 R)
    · exact (hc.differentiable one_ne_zero).differentiableAt
    · have := hC x hx
      rw [← NNReal.coe_le_coe, coe_nnnorm]
      exact this.trans (Real.le_coe_toNNReal C)
  refine ⟨Real.toNNReal C, Real.toNNReal L, ?_, fun x => ?_⟩
  · refine LipschitzWith.of_dist_le_mul fun x y => ?_
    have h1 := hlip.dist_le_mul _ (hmem x) _ (hmem y)
    have h2 := (lipschitz_cl R).dist_le_mul x y
    rw [NNReal.coe_one, one_mul] at h2
    exact h1.trans (mul_le_mul_of_nonneg_left h2 (NNReal.coe_nonneg _))
  · exact (hL _ (hmem x)).trans (Real.le_coe_toNNReal L)

/-- Gluing a compatible family of curves on the intervals `[-(n+1), n+1]`. -/
lemma glue {E : Type*} (γ : ℕ → ℝ → E)
    (h : ∀ n m : ℕ, n ≤ m → ∀ t : ℝ, |t| ≤ n + 1 → γ n t = γ m t) :
    ∃ Γ : ℝ → E, ∀ (n : ℕ) (t : ℝ), |t| ≤ n + 1 → Γ t = γ n t := by
  refine ⟨fun t => γ ⌈|t|⌉₊ t, fun n t ht => ?_⟩
  rcases le_total ⌈|t|⌉₊ n with hk | hk
  · exact h _ _ hk t (le_trans (Nat.le_ceil _) (by linarith))
  · exact (h _ _ hk t ht).symm

/-- Global solutions of an autonomous ODE with globally Lipschitz, bounded right-hand side. -/
lemma global_sol {g : (Fin 4 → ℝ) → (Fin 4 → ℝ)} {K L : NNReal} (hK : LipschitzWith K g)
    (hL : ∀ x, ‖g x‖ ≤ L) (x₀ : Fin 4 → ℝ) :
    ∃ γ : ℝ → (Fin 4 → ℝ), γ 0 = x₀ ∧ ∀ t, HasDerivAt γ (g (γ t)) t := by
  have loc : ∀ n : ℕ, ∃ α : ℝ → (Fin 4 → ℝ), α 0 = x₀ ∧
      ∀ t ∈ Icc (-((n : ℝ) + 1)) ((n : ℝ) + 1),
        HasDerivWithinAt α (g (α t)) (Icc (-((n : ℝ) + 1)) ((n : ℝ) + 1)) t := by
    intro n
    have h0 : (0 : ℝ) ∈ Icc (-((n : ℝ) + 1)) ((n : ℝ) + 1) := by
      constructor <;> linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
    have hPL : IsPicardLindelof (fun _ : ℝ => g) (⟨0, h0⟩ : Icc (-((n : ℝ) + 1)) ((n : ℝ) + 1))
        x₀ (L * ((n : NNReal) + 1)) 0 L K :=
      { lipschitzOnWith := fun t _ => hK.lipschitzOnWith
        continuousOn := fun x _ => continuousOn_const
        norm_le := fun t _ x _ => hL x
        mul_max_le := by
          have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
          simp only [sub_zero, zero_sub, neg_neg, max_self, NNReal.coe_mul, NNReal.coe_add,
            NNReal.coe_natCast, NNReal.coe_one, NNReal.coe_zero]
          exact le_rfl }
    obtain ⟨α, hα0, hα⟩ := hPL.exists_eq_forall_mem_Icc_hasDerivWithinAt
      (x := x₀) (Metric.mem_closedBall_self (by simp))
    exact ⟨α, hα0, hα⟩
  choose α hα0 hα using loc
  have hcont : ∀ n : ℕ, ContinuousOn (α n) (Icc (-((n : ℝ) + 1)) ((n : ℝ) + 1)) :=
    fun n t ht => (hα n t ht).continuousWithinAt
  have hder : ∀ (n : ℕ) (t : ℝ), t ∈ Ioo (-((n : ℝ) + 1)) ((n : ℝ) + 1) →
      HasDerivAt (α n) (g (α n t)) t := fun n t ht =>
    (hα n t (Ioo_subset_Icc_self ht)).hasDerivAt (Icc_mem_nhds ht.1 ht.2)
  have hcompat : ∀ n m : ℕ, n ≤ m → ∀ t : ℝ, |t| ≤ n + 1 → α n t = α m t := by
    intro n m hnm t ht
    have hnm' : (n : ℝ) ≤ m := Nat.cast_le.2 hnm
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have hsub : Icc (-((n : ℝ) + 1)) ((n : ℝ) + 1) ⊆ Icc (-((m : ℝ) + 1)) ((m : ℝ) + 1) :=
      Icc_subset_Icc (by linarith) (by linarith)
    have hsub' : Ioo (-((n : ℝ) + 1)) ((n : ℝ) + 1) ⊆ Ioo (-((m : ℝ) + 1)) ((m : ℝ) + 1) :=
      Ioo_subset_Ioo (by linarith) (by linarith)
    have := ODE_solution_unique_of_mem_Icc (v := fun _ : ℝ => g) (s := fun _ => univ) (K := K)
      (f := α n) (g := α m) (a := -((n : ℝ) + 1)) (b := (n : ℝ) + 1) (t₀ := 0)
      (fun t _ => hK.lipschitzOnWith) (by constructor <;> linarith) (hcont n)
      (fun t ht => hder n t ht) (fun t _ => mem_univ _) ((hcont m).mono hsub)
      (fun t ht => hder m t (hsub' ht)) (fun t _ => mem_univ _) (by rw [hα0, hα0])
    exact this (abs_le.1 ht)
  obtain ⟨Γ, hΓ⟩ := glue α hcompat
  refine ⟨Γ, by rw [hΓ 0 0 (by simp), hα0], fun t => ?_⟩
  set n := ⌈|t|⌉₊ with hn
  have htn : |t| < (n : ℝ) + 1 := lt_of_le_of_lt (Nat.le_ceil _) (by linarith)
  have hmem : t ∈ Ioo (-((n : ℝ) + 1)) ((n : ℝ) + 1) := abs_lt.1 htn
  have heq : Γ =ᶠ[nhds t] α n := by
    filter_upwards [Ioo_mem_nhds hmem.1 hmem.2] with s hs
    exact hΓ n s (abs_le.2 ⟨hs.1.le, hs.2.le⟩)
  rw [hΓ n t htn.le]
  exact (hder n t hmem).congr_of_eventuallyEq heq

/-! ### From curves in `ℝ⁴` to solutions of the bounce problem; the a priori radius -/

lemma isSol_of_curve {r T : ℝ} {γ : ℝ → Fin 4 → ℝ} (h0 : γ 0 = 0)
    (hd : ∀ t, 0 ≤ t → t < T → HasDerivAt γ (fld r (γ t)) t) :
    IsSol r T (fun t => γ t 0) (fun t => γ t 1) (fun t => γ t 2) (fun t => γ t 3) where
  h0 := by simp [h0]
  p0 := by simp [h0]
  q0 := by simp [h0]
  la0 := by simp [h0]
  dh := fun t a b => hasDerivAt_pi.1 (hd t a b) 0
  dp := fun t a b => hasDerivAt_pi.1 (hd t a b) 1
  dq := fun t a b => hasDerivAt_pi.1 (hd t a b) 2
  dla := fun t a b => hasDerivAt_pi.1 (hd t a b) 3

def Mb (r T : ℝ) : ℝ := Cc r * T
def B0 (r T : ℝ) : ℝ := 1 + 3 * Mb r T / r
def B1 (r T : ℝ) : ℝ := 1 + B0 r T * Mb r T
def B2 (r T : ℝ) : ℝ := (5 * Mb r T + 6 * B0 r T * B1 r T + (2 * r + 4) * B0 r T) / 2
/-- The a priori radius on `[0, T)`. -/
def Rb (r T : ℝ) : ℝ := B0 r T + B1 r T + B2 r T + B0 r T * T

lemma Cc_pos {r : ℝ} (hr : 0 < r) : 0 < Cc r := by unfold Cc; positivity

lemma Mb_nonneg {r T : ℝ} (hr : 0 < r) (hT : 0 ≤ T) : 0 ≤ Mb r T :=
  mul_nonneg (Cc_pos hr).le hT

lemma B0_pos {r T : ℝ} (hr : 0 < r) (hT : 0 ≤ T) : 0 < B0 r T := by
  have := Mb_nonneg hr hT
  unfold B0; positivity

lemma B1_pos {r T : ℝ} (hr : 0 < r) (hT : 0 ≤ T) : 0 < B1 r T := by
  have := Mb_nonneg hr hT
  have := B0_pos hr hT
  unfold B1; positivity

lemma B2_nonneg {r T : ℝ} (hr : 0 < r) (hT : 0 ≤ T) : 0 ≤ B2 r T := by
  have := Mb_nonneg hr hT
  have := B0_pos hr hT
  have := B1_pos hr hT
  unfold B2; positivity

lemma Rb_nonneg {r T : ℝ} (hr : 0 < r) (hT : 0 ≤ T) : 0 ≤ Rb r T := by
  have := B0_pos hr hT
  have := B1_pos hr hT
  have := B2_nonneg hr hT
  unfold Rb; positivity

/-- `r h³ ≤ 3 M`, `h ≥ 0` give `h ≤ 1 + 3 M / r`. -/
lemma cube_bound {r h M : ℝ} (hr : 0 < r) (hh : 0 ≤ h) (h3 : r * h ^ 3 ≤ 3 * M) :
    h ≤ 1 + 3 * M / r := by
  rw [← sub_le_iff_le_add', le_div_iff₀ hr]
  rcases le_total h 1 with h1 | h1
  · have : 0 ≤ M := by
      have : 0 ≤ r * h ^ 3 := by positivity
      linarith
    nlinarith
  · have : h ≤ h ^ 3 := by nlinarith [mul_nonneg hh (mul_nonneg (sub_nonneg.2 h1) (by linarith : (0:ℝ) ≤ h + 1))]
    nlinarith

lemma abs_le_of_sq {p B : ℝ} (hB : 0 ≤ B) (h : p ^ 2 ≤ B) : |p| ≤ 1 + B := by
  rw [abs_le]
  constructor <;> nlinarith [sq_nonneg (p - 1), sq_nonneg (p + 1)]

/-- A priori bound on `[0, T')`, `T' ≤ T`, for a curve solving the true equation there. -/
lemma bound_fwd {r T T' : ℝ} (hr : 0 < r) (hT : 0 ≤ T) (hT' : T' ≤ T) {γ : ℝ → Fin 4 → ℝ}
    (h0 : γ 0 = 0) (hd : ∀ t, 0 ≤ t → t < T' → HasDerivAt γ (fld r (γ t)) t) :
    ∀ t, 0 ≤ t → t < T' → ‖γ t‖ ≤ Rb r T := by
  have hsol := isSol_of_curve h0 hd
  obtain ⟨-, e2, e3, -⟩ := u3_ode_estimates r T' hr _ _ _ _ hsol
  have hM := Mb_nonneg hr hT
  have hB0 := B0_pos hr hT
  have hB1 := B1_pos hr hT
  have hB2 := B2_nonneg hr hT
  have hC := Cc_pos hr
  have hRb := Rb_nonneg hr hT
  have hhb : ∀ s, 0 ≤ s → s < T' → γ s 0 ≤ B0 r T := by
    intro s hs0 hsT
    rcases eq_or_lt_of_le hs0 with rfl | hs
    · rw [h0]; exact hB0.le
    · obtain ⟨hh, -, -⟩ := e2 s hs hsT
      obtain ⟨-, h3, -⟩ := e3 s hs hsT
      have : Cc r * s ≤ Mb r T := by unfold Mb; exact mul_le_mul_of_nonneg_left (by linarith) hC.le
      exact cube_bound hr hh.le (by linarith)
  intro t ht0 htT
  rcases eq_or_lt_of_le ht0 with rfl | hpos
  · rw [h0, norm_zero]; exact hRb
  obtain ⟨hh, hla, hV⟩ := e2 t hpos htT
  obtain ⟨hV', h3, hp2⟩ := e3 t hpos htT
  have hCt : Cc r * t ≤ Mb r T := by unfold Mb; exact mul_le_mul_of_nonneg_left (by linarith) hC.le
  have b0 := hhb t ht0 htT
  have b1 : |γ t 1| ≤ B1 r T := by
    unfold B1
    refine abs_le_of_sq (by positivity) ?_
    calc γ t 1 ^ 2 ≤ γ t 0 * (Cc r * t) := hp2
      _ ≤ B0 r T * Mb r T := mul_le_mul b0 hCt (by positivity) hB0.le
  have hu0 : 0 < uf (fun t => γ t 3) t := Real.exp_pos _
  have hu1 : uf (fun t => γ t 3) t < 1 := by
    show Real.exp (-2 * γ t 3) < 1
    have := Real.exp_lt_exp.2 (show -2 * γ t 3 < 0 by linarith)
    rwa [Real.exp_zero] at this
  have b2 : |γ t 2| ≤ B2 r T := by
    simp only [Vs, Vf] at hV hV'
    set u := uf (fun t => γ t 3) t
    have hp := abs_le.1 b1
    have hhp1 : γ t 0 * γ t 1 ≤ B0 r T * B1 r T := by nlinarith
    have hhp2 : -(B0 r T * B1 r T) ≤ γ t 0 * γ t 1 := by nlinarith
    have hw1 : (2 - 2 * (r - 1) * u) * γ t 0 ≤ (2 * r + 4) * B0 r T := by
      have : 2 - 2 * (r - 1) * u ≤ 2 * r + 4 := by nlinarith
      nlinarith
    have hw2 : -((2 * r + 4) * B0 r T) ≤ (2 - 2 * (r - 1) * u) * γ t 0 := by
      have : -(2 * r + 4) ≤ 2 - 2 * (r - 1) * u := by nlinarith
      nlinarith
    have hc3 : 4 * r / 3 * γ t 0 ^ 3 ≤ 4 * Mb r T := by nlinarith
    have hc0 : 0 ≤ 4 * r / 3 * γ t 0 ^ 3 := by positivity
    unfold B2
    rw [abs_le]
    constructor <;> linarith
  have b3 : γ t 3 ≤ B0 r T * T := by
    have hmono := le_of_hasDerivAt_nonneg (f := fun s => B0 r T * s - γ s 3)
      (f' := fun s => B0 r T * 1 - γ s 0) ht0
      (fun x hx0 hxt => ((hasDerivAt_id x).const_mul (B0 r T)).sub
        (hasDerivAt_pi.1 (hd x hx0 (lt_of_le_of_lt hxt htT)) 3))
      (fun x hx0 hxt => by
        have := hhb x hx0.le (lt_trans hxt htT)
        show 0 ≤ B0 r T * 1 - γ x 0
        linarith)
    simp only [h0, Pi.zero_apply, mul_zero, sub_zero] at hmono
    nlinarith
  rw [pi_norm_le_iff_of_nonneg hRb]
  intro i
  rw [Real.norm_eq_abs]
  have hT0 : 0 ≤ B0 r T * T := by positivity
  unfold Rb
  fin_cases i
  · show |γ t 0| ≤ _
    rw [abs_of_pos hh]; linarith
  · show |γ t 1| ≤ _
    linarith
  · show |γ t 2| ≤ _
    linarith
  · show |γ t 3| ≤ _
    rw [abs_of_pos hla]; linarith

/-- No exit: a global solution of the truncated equation with radius `R > Rb r T` solves the true
equation on `[0, T)` and obeys the a priori bound there. -/
lemma no_exit {r R T : ℝ} (hr : 0 < r) (hT : 0 < T) (hR : Rb r T < R) {γ : ℝ → Fin 4 → ℝ}
    (h0 : γ 0 = 0) (hd : ∀ t, HasDerivAt γ (fld r (cl R (γ t))) t) :
    ∀ t, 0 ≤ t → t < T → ‖γ t‖ ≤ Rb r T := by
  have hcont : Continuous γ := continuous_iff_continuousAt.2 fun t => (hd t).continuousAt
  have hRb := Rb_nonneg hr hT.le
  have key : ∀ T', T' ≤ T → (∀ t, 0 ≤ t → t < T' → ‖γ t‖ ≤ R) →
      ∀ t, 0 ≤ t → t < T' → ‖γ t‖ ≤ Rb r T := fun T' hT' hin =>
    bound_fwd hr hT.le hT' h0 (fun t a b => by
      have := hd t
      rwa [cl_eq_self (hin t a b)] at this)
  have claim : ∀ t, 0 ≤ t → t < T → ‖γ t‖ ≤ R := by
    by_contra hcon
    push_neg at hcon
    obtain ⟨t, ht0, htT, htR⟩ := hcon
    set S : Set ℝ := {s | 0 ≤ s ∧ R ≤ ‖γ s‖} with hS
    have hSne : S.Nonempty := ⟨t, ht0, htR.le⟩
    have hSb : BddBelow S := ⟨0, fun s hs => hs.1⟩
    have hScl : IsClosed S :=
      (isClosed_le continuous_const continuous_id).inter
        (isClosed_le continuous_const hcont.norm)
    have hmem : sInf S ∈ S := hScl.csInf_mem hSne hSb
    have hle : sInf S ≤ t := csInf_le hSb ⟨ht0, htR.le⟩
    have hbelow : ∀ s, 0 ≤ s → s < sInf S → ‖γ s‖ ≤ R := by
      intro s hs0 hs
      by_contra hc
      push_neg at hc
      exact absurd (csInf_le hSb ⟨hs0, hc.le⟩) (not_le.2 hs)
    have hb := key (sInf S) (hle.trans htT.le) hbelow
    have hpos : 0 < sInf S := by
      rcases eq_or_lt_of_le hmem.1 with h | h
      · have := hmem.2
        rw [← h, h0, norm_zero] at this
        linarith
      · exact h
    have hcl : IsClosed {s | ‖γ s‖ ≤ Rb r T} := isClosed_le hcont.norm continuous_const
    have hsub : Ico 0 (sInf S) ⊆ {s | ‖γ s‖ ≤ Rb r T} := fun s hs => hb s hs.1 hs.2
    have hclos := hcl.closure_subset_iff.2 hsub
    rw [closure_Ico hpos.ne] at hclos
    have : ‖γ (sInf S)‖ ≤ Rb r T := hclos ⟨hpos.le, le_rfl⟩
    linarith [hmem.2]
  exact key T le_rfl claim

/-! ### Time reversal -/

/-- The time-reversal map `(h, p, q, ln a) ↦ (-h, p, -q, ln a)`. -/
def Sx (x : Fin 4 → ℝ) : Fin 4 → ℝ := ![-x 0, x 1, -x 2, x 3]

lemma norm_Sx (x : Fin 4 → ℝ) : ‖Sx x‖ = ‖x‖ := by
  apply le_antisymm
  · rw [pi_norm_le_iff_of_nonneg (norm_nonneg _)]
    intro i
    fin_cases i <;> simp [Sx] <;> exact norm_le_pi_norm x _
  · rw [pi_norm_le_iff_of_nonneg (norm_nonneg _)]
    intro i
    have := norm_le_pi_norm (Sx x) i
    fin_cases i <;> simpa [Sx] using this

lemma fld_Sx (r : ℝ) (x : Fin 4 → ℝ) :
    fld r (Sx x) = ![fld r x 0, -(fld r x 1), fld r x 2, -(fld r x 3)] := by
  funext i
  fin_cases i <;> simp [fld, Sx, F] <;> ring

lemma clamp_neg {R : ℝ} (hR : 0 ≤ R) (a : ℝ) :
    max (-R) (min R (-a)) = -max (-R) (min R a) := by
  rcases le_total a R with h1 | h1 <;> rcases le_total (-R) a with h2 | h2 <;>
    rcases le_total a (-R) with h3 | h3 <;> rcases le_total R a with h4 | h4 <;>
    simp [max_def, min_def] <;> split_ifs <;> linarith

lemma cl_Sx {R : ℝ} (hR : 0 ≤ R) (x : Fin 4 → ℝ) : cl R (Sx x) = Sx (cl R x) := by
  funext i
  fin_cases i <;> simp [cl, Sx, clamp_neg hR]

lemma refl_sol {g : (Fin 4 → ℝ) → (Fin 4 → ℝ)}
    (hg : ∀ x, g (Sx x) = ![g x 0, -(g x 1), g x 2, -(g x 3)]) {γ : ℝ → Fin 4 → ℝ}
    (hd : ∀ t, HasDerivAt γ (g (γ t)) t) :
    ∀ t, HasDerivAt (fun s => Sx (γ (-s))) (g (Sx (γ (-t)))) t := by
  intro t
  have hc : ∀ i, HasDerivAt (fun s => γ (-s) i) (-(g (γ (-t)) i)) t := fun i => by
    have h1 : HasDerivAt (fun s => γ (-s) i) (g (γ (-t)) i * -1) t :=
      (hasDerivAt_pi.1 (hd (-t)) i).comp t (hasDerivAt_neg t)
    exact h1.congr_deriv (by ring)
  rw [hg]
  refine hasDerivAt_pi.2 fun i => ?_
  fin_cases i
  · show HasDerivAt (fun s => -(γ (-s) 0)) (g (γ (-t)) 0) t
    exact (hc 0).neg.congr_deriv (neg_neg _)
  · show HasDerivAt (fun s => γ (-s) 1) (-(g (γ (-t)) 1)) t
    exact hc 1
  · show HasDerivAt (fun s => -(γ (-s) 2)) (g (γ (-t)) 2) t
    exact (hc 2).neg.congr_deriv (neg_neg _)
  · show HasDerivAt (fun s => γ (-s) 3) (-(g (γ (-t)) 3)) t
    exact hc 3

/-! ### The global solution -/

lemma fld_lipOn (r ρ : ℝ) :
    ∃ K : NNReal, LipschitzOnWith K (fld r) (Metric.closedBall (0 : Fin 4 → ℝ) ρ) := by
  have hc : ContDiff ℝ 1 (fld r) := (contDiff_fld r).of_le (by exact_mod_cast le_top)
  obtain ⟨C, hC⟩ := (isCompact_closedBall (0 : Fin 4 → ℝ) ρ).exists_bound_of_continuousOn
    (hc.continuous_fderiv one_ne_zero).continuousOn
  refine ⟨Real.toNNReal C, Convex.lipschitzOnWith_of_nnnorm_fderiv_le (𝕜 := ℝ)
    (fun x _ => (hc.differentiable one_ne_zero).differentiableAt) (fun x hx => ?_)
    (convex_closedBall 0 ρ)⟩
  rw [← NNReal.coe_le_coe, coe_nnnorm]
  exact (hC x hx).trans (Real.le_coe_toNNReal C)

lemma trunc_Sx (r : ℝ) {R : ℝ} (hR : 0 ≤ R) (x : Fin 4 → ℝ) :
    fld r (cl R (Sx x))
      = ![fld r (cl R x) 0, -(fld r (cl R x) 1), fld r (cl R x) 2, -(fld r (cl R x) 3)] := by
  rw [cl_Sx hR, fld_Sx]

lemma Sx_zero : Sx 0 = 0 := by
  funext i
  fin_cases i <;> simp [Sx]

lemma local_true_sol {r : ℝ} (hr : 0 < r) (n : ℕ) :
    ∃ γ : ℝ → Fin 4 → ℝ, γ 0 = 0 ∧ Continuous γ ∧
      ∀ t, |t| < (n : ℝ) + 1 → ‖γ t‖ ≤ Rb r ((n : ℝ) + 1) ∧ HasDerivAt γ (fld r (γ t)) t := by
  have hT : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hRb := Rb_nonneg hr hT.le
  have hR0 : 0 ≤ Rb r ((n : ℝ) + 1) + 1 := by linarith
  obtain ⟨K, L, hK, hL⟩ := trunc_lip_bdd r (Rb r ((n : ℝ) + 1) + 1) hR0
  obtain ⟨γ, h0, hd⟩ := global_sol hK hL 0
  have hcont : Continuous γ := continuous_iff_continuousAt.2 fun t => (hd t).continuousAt
  have f1 := no_exit hr hT (lt_add_one _) h0 hd
  have hd' := refl_sol (g := fun x => fld r (cl (Rb r ((n : ℝ) + 1) + 1) x)) (trunc_Sx r hR0) hd
  have f2 := no_exit hr hT (lt_add_one _) (γ := fun s => Sx (γ (-s)))
    (by simp [h0, Sx_zero]) hd'
  refine ⟨γ, h0, hcont, fun t ht => ?_⟩
  have hb : ‖γ t‖ ≤ Rb r ((n : ℝ) + 1) := by
    rcases le_total 0 t with h | h
    · exact f1 t h (by rwa [abs_of_nonneg h] at ht)
    · have := f2 (-t) (by linarith) (by rwa [abs_of_nonpos h] at ht)
      rw [neg_neg] at this
      rwa [norm_Sx] at this
  refine ⟨hb, ?_⟩
  have := hd t
  rwa [cl_eq_self (by linarith : ‖γ t‖ ≤ Rb r ((n : ℝ) + 1) + 1)] at this

/-- The bounce problem has a solution on the whole real line. -/
lemma exists_true_sol {r : ℝ} (hr : 0 < r) :
    ∃ γ : ℝ → Fin 4 → ℝ, γ 0 = 0 ∧ ∀ t, HasDerivAt γ (fld r (γ t)) t := by
  choose α hα0 hαc hα using local_true_sol hr
  have hcompat : ∀ n m : ℕ, n ≤ m → ∀ t : ℝ, |t| ≤ n + 1 → α n t = α m t := by
    intro n m hnm t ht
    have hnm' : (n : ℝ) ≤ m := Nat.cast_le.2 hnm
    have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    obtain ⟨K, hK⟩ := fld_lipOn r (max (Rb r ((n : ℝ) + 1)) (Rb r ((m : ℝ) + 1)))
    have := ODE_solution_unique_of_mem_Icc (v := fun _ : ℝ => fld r)
      (s := fun _ => Metric.closedBall (0 : Fin 4 → ℝ)
        (max (Rb r ((n : ℝ) + 1)) (Rb r ((m : ℝ) + 1)))) (K := K)
      (f := α n) (g := α m) (a := -((n : ℝ) + 1)) (b := (n : ℝ) + 1) (t₀ := 0)
      (fun t _ => hK) (by constructor <;> linarith) (hαc n).continuousOn
      (fun t ht => (hα n t (abs_lt.2 ht)).2)
      (fun t ht => by
        rw [mem_closedBall_zero_iff]
        exact ((hα n t (abs_lt.2 ht)).1).trans (le_max_left _ _))
      (hαc m).continuousOn
      (fun t ht => (hα m t (lt_of_lt_of_le (abs_lt.2 ht) (by linarith))).2)
      (fun t ht => by
        rw [mem_closedBall_zero_iff]
        exact ((hα m t (lt_of_lt_of_le (abs_lt.2 ht) (by linarith))).1).trans (le_max_right _ _))
      (by rw [hα0, hα0])
    exact this (abs_le.1 ht)
  obtain ⟨Γ, hΓ⟩ := glue α hcompat
  refine ⟨Γ, by rw [hΓ 0 0 (by simp), hα0], fun t => ?_⟩
  have htn : |t| < ((⌈|t|⌉₊ : ℕ) : ℝ) + 1 := lt_of_le_of_lt (Nat.le_ceil _) (by linarith)
  have hmem : t ∈ Ioo (-(((⌈|t|⌉₊ : ℕ) : ℝ) + 1)) (((⌈|t|⌉₊ : ℕ) : ℝ) + 1) := abs_lt.1 htn
  have heq : Γ =ᶠ[nhds t] α ⌈|t|⌉₊ := by
    filter_upwards [Ioo_mem_nhds hmem.1 hmem.2] with s hs
    exact hΓ _ s (abs_le.2 ⟨hs.1.le, hs.2.le⟩)
  rw [hΓ _ t htn.le]
  exact (hα _ t htn).2.congr_of_eventuallyEq heq

/-- Uniform bounds on `[0, ∞)` for a global solution of the bounce problem. -/
lemma fwd_bounds {r : ℝ} (hr : 0 < r) {γ : ℝ → Fin 4 → ℝ} (h0 : γ 0 = 0)
    (hd : ∀ t, HasDerivAt γ (fld r (γ t)) t) :
    ∃ c CH CP : ℝ, 0 < c ∧ ∀ t, 0 ≤ t →
      Lf r (γ t 0) (γ t 1) (γ t 2) (Real.exp (-2 * γ t 3)) = r ∧ c * (t - 1) ≤ γ t 3 ∧
        0 ≤ γ t 3 ∧ |γ t 0| ≤ CH ∧ |γ t 1| ≤ CP := by
  have est := fun T : ℝ => u3_ode_estimates r T hr _ _ _ _
    (isSol_of_curve (T := T) h0 (fun t _ _ => hd t))
  have hC := Cc_pos hr
  obtain ⟨h1pos, la1pos, V1pos⟩ := (est 2).2.1 1 one_pos (by norm_num)
  set W := Vmax r (fun t => γ t 0) (fun t => γ t 1) (fun t => γ t 2) (fun t => γ t 3) 1 with hW
  set u1 := uf (fun t => γ t 3) 1 with hu1def
  have hu1 : u1 < 1 := by
    show Real.exp (-2 * γ 1 3) < 1
    have := Real.exp_lt_exp.2 (show -2 * γ 1 3 < 0 by linarith)
    rwa [Real.exp_zero] at this
  have hWpos : 0 < W := mul_pos V1pos (Real.exp_pos _)
  have hcpos : 0 < r * (1 - u1) / W := div_pos (mul_pos hr (by linarith)) hWpos
  have hCH1 : 1 + 3 * Cc r / r ≤ 1 + 3 * Cc r / r + 3 * W / r := by
    have : 0 ≤ 3 * W / r := by positivity
    linarith
  have hCH2 : 1 + 3 * W / r ≤ 1 + 3 * Cc r / r + 3 * W / r := by
    have : 0 ≤ 3 * Cc r / r := by positivity
    linarith
  have hCH0 : 0 < 1 + 3 * Cc r / r + 3 * W / r := by positivity
  refine ⟨r * (1 - u1) / W, 1 + 3 * Cc r / r + 3 * W / r,
    1 + (1 + 3 * Cc r / r + 3 * W / r) * (Cc r + W), hcpos, fun t ht0 => ?_⟩
  have hL : Lf r (γ t 0) (γ t 1) (γ t 2) (Real.exp (-2 * γ t 3)) = r :=
    (est (t + 1)).1 t ht0 (by linarith)
  refine ⟨hL, ?_⟩
  rcases eq_or_lt_of_le ht0 with rfl | hpos
  · simp only [h0, Pi.zero_apply, abs_zero]
    refine ⟨by nlinarith, le_rfl, hCH0.le, by positivity⟩
  obtain ⟨hhp, hlap, hVp⟩ := (est (t + 1)).2.1 t hpos (by linarith)
  rcases le_total t 1 with ht1 | ht1
  · obtain ⟨-, h3, hp2⟩ := (est (t + 1)).2.2.1 t hpos (by linarith)
    have hhb : γ t 0 ≤ 1 + 3 * Cc r / r + 3 * W / r :=
      (cube_bound hr hhp.le (by nlinarith : r * γ t 0 ^ 3 ≤ 3 * Cc r)).trans hCH1
    refine ⟨by nlinarith, hlap.le, by rw [abs_of_pos hhp]; exact hhb, ?_⟩
    refine abs_le_of_sq (by positivity) ?_
    calc γ t 1 ^ 2 ≤ γ t 0 * (Cc r * t) := hp2
      _ ≤ (1 + 3 * Cc r / r + 3 * W / r) * (Cc r + W) := by
        apply mul_le_mul hhb _ (by positivity) hCH0.le
        nlinarith
  · obtain ⟨-, hlow, hp2, h3⟩ := (est (t + 1)).2.2.2 1 t one_pos ht1 (by linarith)
    have hhb : γ t 0 ≤ 1 + 3 * Cc r / r + 3 * W / r := (cube_bound hr hhp.le h3).trans hCH2
    refine ⟨?_, hlap.le, by rw [abs_of_pos hhp]; exact hhb, ?_⟩
    · have hmono := le_of_hasDerivAt_nonneg (f := fun s => γ s 3 - r * (1 - u1) / W * s)
        (f' := fun s => γ s 0 - r * (1 - u1) / W * 1) ht1
        (fun x _ _ => (hasDerivAt_pi.1 (hd x) 3).sub
          ((hasDerivAt_id x).const_mul (r * (1 - u1) / W)))
        (fun x hx1 hxt => by
          obtain ⟨-, hlow', -, -⟩ := (est (t + 1)).2.2.2 1 x one_pos hx1.le (by linarith)
          have : r * (1 - u1) / W ≤ γ x 0 := by rw [div_le_iff₀ hWpos]; exact hlow'
          show 0 ≤ γ x 0 - r * (1 - u1) / W * 1
          linarith)
      have hmono' : γ 1 3 - r * (1 - u1) / W * 1 ≤ γ t 3 - r * (1 - u1) / W * t := hmono
      nlinarith
    · refine abs_le_of_sq (by positivity) ?_
      calc γ t 1 ^ 2 ≤ γ t 0 * W := hp2
        _ ≤ (1 + 3 * Cc r / r + 3 * W / r) * (Cc r + W) := by
          apply mul_le_mul hhb _ hWpos.le hCH0.le
          linarith

lemma smooth_of_sol {r : ℝ} {γ : ℝ → Fin 4 → ℝ} (hd : ∀ t, HasDerivAt γ (fld r (γ t)) t) :
    ContDiff ℝ ∞ γ := by
  have hderiv : deriv γ = fun t => fld r (γ t) := funext fun t => (hd t).deriv
  have key : ∀ n : ℕ, ContDiff ℝ n γ := by
    intro n
    induction n with
    | zero =>
      have := (contDiff_zero (𝕜 := ℝ) (f := γ)).2
        (continuous_iff_continuousAt.2 fun t => (hd t).continuousAt)
      exact_mod_cast this
    | succ n ih =>
      have e : ((n + 1 : ℕ) : WithTop ℕ∞) = (n : WithTop ℕ∞) + 1 := by norm_cast
      rw [e, contDiff_succ_iff_deriv]
      refine ⟨fun t => (hd t).differentiableAt, fun h => ?_, ?_⟩
      · simp at h
      · rw [hderiv]
        exact ((contDiff_fld r).of_le (by exact_mod_cast le_top)).comp ih
  exact contDiff_infty.2 key

/-- **Existence of the vacuum + Λ bounce.** For every `r > 0` the bounce problem has a smooth solution
on the whole real line, with `Lf = r`, `ln a ≥ c (|t| - 1)` for some `c > 0`, and bounded `H`, `Ḣ`. -/
theorem bounce_exists {r : ℝ} (hr : 0 < r) :
    ∃ (γ : ℝ → Fin 4 → ℝ) (c CH CP : ℝ), ContDiff ℝ ∞ γ ∧ γ 0 = 0 ∧
      (∀ t, HasDerivAt γ (fld r (γ t)) t) ∧ 0 < c ∧
      ∀ t, Lf r (γ t 0) (γ t 1) (γ t 2) (Real.exp (-2 * γ t 3)) = r ∧
        c * (|t| - 1) ≤ γ t 3 ∧ |γ t 0| ≤ CH ∧ |γ t 1| ≤ CP := by
  obtain ⟨γ, h0, hd⟩ := exists_true_sol hr
  obtain ⟨c1, CH1, CP1, hc1, b1⟩ := fwd_bounds hr h0 hd
  have hd' := refl_sol (g := fld r) (fld_Sx r) hd
  obtain ⟨c2, CH2, CP2, hc2, b2⟩ := fwd_bounds hr (γ := fun s => Sx (γ (-s)))
    (by simp [h0, Sx_zero]) hd'
  have hc : 0 < min c1 c2 := lt_min hc1 hc2
  refine ⟨γ, min c1 c2, max CH1 CH2, max CP1 CP2, smooth_of_sol hd, h0, hd, hc, fun t => ?_⟩
  rcases le_total 0 t with ht | ht
  · obtain ⟨hL, hl, hl0, hh, hp⟩ := b1 t ht
    refine ⟨hL, ?_, hh.trans (le_max_left _ _), hp.trans (le_max_left _ _)⟩
    rw [abs_of_nonneg ht]
    rcases le_total 1 t with h1 | h1
    · exact (mul_le_mul_of_nonneg_right (min_le_left _ _) (by linarith)).trans hl
    · have : min c1 c2 * (t - 1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hc.le (by linarith)
      linarith
  · obtain ⟨hL, hl, hl0, hh, hp⟩ := b2 (-t) (by linarith)
    rw [neg_neg] at hL hl hl0 hh hp
    have hL' : Lf r (-(γ t 0)) (γ t 1) (-(γ t 2)) (Real.exp (-2 * γ t 3)) = r := hL
    have hl' : c2 * (-t - 1) ≤ γ t 3 := hl
    have hl0' : 0 ≤ γ t 3 := hl0
    have hh' : |-(γ t 0)| ≤ CH2 := hh
    have hp' : |γ t 1| ≤ CP2 := hp
    rw [abs_neg] at hh'
    have e : Lf r (γ t 0) (γ t 1) (γ t 2) (Real.exp (-2 * γ t 3))
        = Lf r (-(γ t 0)) (γ t 1) (-(γ t 2)) (Real.exp (-2 * γ t 3)) := by
      unfold Lf; ring
    refine ⟨e.trans hL', ?_, hh'.trans (le_max_right _ _), hp'.trans (le_max_right _ _)⟩
    rw [abs_of_nonpos ht]
    rcases le_total 1 (-t) with h1 | h1
    · exact (mul_le_mul_of_nonneg_right (min_le_right _ _) (by linarith)).trans hl'
    · have : min c1 c2 * (-t - 1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hc.le (by linarith)
      linarith

end U3Ode

/-! ### The vacuum + Λ bounce as an open FRW scale factor -/

open U3Ode

/-- The scale factor `a(t) = σ exp (ℓ (t/σ))`. -/
def aB (σ : ℝ) (ℓ : ℝ → ℝ) : ℝ → ℝ := fun t => σ * Real.exp (ℓ (t / σ))

lemma scale_deriv {f f' : ℝ → ℝ} {σ : ℝ} (n m : ℕ) (hm : m = n + 1)
    (hf : ∀ s, HasDerivAt f (f' s) s) :
    deriv (fun t => f (t / σ) / σ ^ n) = fun t => f' (t / σ) / σ ^ m := by
  funext t
  have h1 : HasDerivAt (fun t => f (t / σ)) (f' (t / σ) * (1 / σ)) t :=
    (hf (t / σ)).comp t ((hasDerivAt_id t).div_const σ)
  rw [(h1.div_const (σ ^ n)).deriv, hm, pow_succ]
  ring

section bounce
variable {r σ : ℝ} {γ : ℝ → Fin 4 → ℝ} (hσ : 0 < σ)
  (hd : ∀ t, HasDerivAt γ (fld r (γ t)) t)
include hσ hd

lemma hub_aB : hub (aB σ fun s => γ s 3) = fun t => γ (t / σ) 0 / σ ^ 1 := by
  funext t
  have h3 : HasDerivAt (fun s => γ s 3) (γ (t / σ) 0) (t / σ) := hasDerivAt_pi.1 (hd (t / σ)) 3
  have h1 := h3.comp t ((hasDerivAt_id t).div_const σ)
  have h2 : HasDerivAt (aB σ fun s => γ s 3)
      (σ * (Real.exp (γ (t / σ) 3) * (γ (t / σ) 0 * (1 / σ)))) t := (h1.exp).const_mul σ
  unfold hub
  rw [h2.deriv]
  simp only [aB]
  have := Real.exp_pos (γ (t / σ) 3)
  field_simp

lemma d1_aB : deriv (hub (aB σ fun s => γ s 3)) = fun t => γ (t / σ) 1 / σ ^ 2 := by
  rw [hub_aB hσ hd]
  exact scale_deriv (f := fun s => γ s 0) (f' := fun s => γ s 1) 1 2 rfl
    (fun s => hasDerivAt_pi.1 (hd s) 0)

lemma d2_aB : deriv (deriv (hub (aB σ fun s => γ s 3))) = fun t => γ (t / σ) 2 / σ ^ 3 := by
  rw [d1_aB hσ hd]
  exact scale_deriv (f := fun s => γ s 1) (f' := fun s => γ s 2) 2 3 rfl
    (fun s => hasDerivAt_pi.1 (hd s) 1)

lemma d3_aB : deriv (deriv (deriv (hub (aB σ fun s => γ s 3)))) = fun t =>
    F r (γ (t / σ) 0) (γ (t / σ) 1) (γ (t / σ) 2) (Real.exp (-2 * γ (t / σ) 3)) / σ ^ 4 := by
  rw [d2_aB hσ hd]
  exact scale_deriv (f := fun s => γ s 2)
    (f' := fun s => F r (γ s 0) (γ s 1) (γ s 2) (Real.exp (-2 * γ s 3))) 3 4 rfl
    (fun s => hasDerivAt_pi.1 (hd s) 2)

omit hd in
lemma u_aB (t : ℝ) :
    1 / aB σ (fun s => γ s 3) t ^ 2 = Real.exp (-2 * γ (t / σ) 3) / σ ^ 2 := by
  simp only [aB]
  rw [show -2 * γ (t / σ) 3 = -(γ (t / σ) 3 + γ (t / σ) 3) by ring, Real.exp_neg, Real.exp_add]
  have := Real.exp_pos (γ (t / σ) 3)
  field_simp

lemma N_aB (t : ℝ) : rhoO (-σ ^ 2) (r * -σ ^ 2) (aB σ fun s => γ s 3) t
    + pO (-σ ^ 2) (r * -σ ^ 2) (aB σ fun s => γ s 3) t = 0 := by
  simp only [rhoO, pO, rhoEO, pEO, h1O1, h1O, h3O]
  rw [d3_aB hσ hd, d2_aB hσ hd, d1_aB hσ hd, hub_aB hσ hd, u_aB hσ t]
  beta_reduce
  unfold F
  field_simp
  ring

lemma R_aB (t : ℝ) : rhoO (-σ ^ 2) (r * -σ ^ 2) (aB σ fun s => γ s 3) t
    = 3 * Lf r (γ (t / σ) 0) (γ (t / σ) 1) (γ (t / σ) 2) (Real.exp (-2 * γ (t / σ) 3)) / σ ^ 2 := by
  simp only [rhoO, rhoEO, h1O1]
  rw [d2_aB hσ hd, d1_aB hσ hd, hub_aB hσ hd, u_aB hσ t]
  beta_reduce
  unfold Lf
  field_simp
  ring

end bounce

/-- A general open-FRW counterexample: a smooth scale factor with `a ≥ m₀ cosh² (k t)`, bounded
`H` and bounded `Ḣ + 1/a²`, whose Einstein tensor lies in the matter law `T`, violates `MC[T, A_gh]`
(the ANEC integral along the null ray `x¹ = η(x⁰)` is `-2 ∫ (H² + 1/a²)/a dt < 0`). -/
theorem open_counter_general {T : MatterLaw} {a : ℝ → ℝ} {m0 CH CY k : ℝ} (ha : ContDiff ℝ ∞ a)
    (hpos : ∀ t, 0 < a t) (hm0 : 0 < m0) (hk : 0 < k)
    (hgrow : ∀ t, m0 * Real.cosh (k * t) ^ 2 ≤ a t)
    (hmem : ConfFlat (horo a) → Ein (horo a) ∈ T (horo a))
    (hHb : ∀ t, |hub a t| ≤ CH)
    (hY : ∀ t, |deriv (hub a) t + 1 / a t ^ 2| ≤ CY) :
    ¬ MC T A_gh := by
  have hc1 : ∀ t, 1 ≤ Real.cosh (k * t) := fun t => Real.one_le_cosh _
  have hlow : ∀ t, m0 * Real.cosh (k * t) ≤ a t := fun t => by
    have h0 := hc1 t
    have h2 := hgrow t
    have h3 : Real.cosh (k * t) ≤ Real.cosh (k * t) ^ 2 := by nlinarith
    have h4 := mul_le_mul_of_nonneg_left h3 hm0.le
    linarith
  have h1 : ∀ t, m0 ≤ a t := fun t => by
    have h0 := hc1 t
    have h2 := hlow t
    have h4 := mul_le_mul_of_nonneg_left h0 hm0.le
    linarith
  have hda := hasDerivAt_a ha hpos
  have hH := hasDerivAt_hub ha hpos
  have hH1c : Continuous (deriv (hub a)) :=
    ((contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2).continuous
  have hCY0 : 0 ≤ CY := le_trans (abs_nonneg _) (hY 0)
  have hatop : Filter.Tendsto a Filter.atTop Filter.atTop := by
    refine Filter.tendsto_atTop_mono (fun t => le_trans ?_ (hlow t))
      (f := fun t => m0 / 2 * Real.exp (k * t)) ?_
    · have := (cosh_ge_exp_half (k * t)).1
      nlinarith
    · exact (Real.tendsto_exp_atTop.comp (Filter.tendsto_id.const_mul_atTop hk)).const_mul_atTop
        (by positivity)
  have habot : Filter.Tendsto a Filter.atBot Filter.atTop := by
    refine Filter.tendsto_atTop_mono (fun t => le_trans ?_ (hlow t))
      (f := fun t => m0 / 2 * Real.exp (-(k * t))) ?_
    · have := (cosh_ge_exp_half (k * t)).2
      nlinarith
    · have h2 : Filter.Tendsto (fun t => -(k * t)) Filter.atBot Filter.atTop :=
        Filter.tendsto_neg_atBot_atTop.comp (Filter.tendsto_id.const_mul_atBot hk)
      exact (Real.tendsto_exp_atTop.comp h2).const_mul_atTop (by positivity)
  set M := 2 * CY / (k * m0) with hM
  have hM0 : 0 ≤ M := by positivity
  set Q : ℝ → ℝ := fun t => M * Th k t with hQdef
  set q : ℝ → ℝ := fun t => M * (k * (1 - Th k t ^ 2)) with hqdef
  have hQ : ∀ t, HasDerivAt Q (q t) t := fun t => (hasDerivAt_Th k t).const_mul M
  have hQb : ∀ t, |Q t| ≤ M := fun t => by
    simp only [hQdef, abs_mul, abs_of_nonneg hM0]
    have := Th_abs k t
    nlinarith
  have hdom : ∀ t, 2 * |deriv (hub a) t + 1 / a t ^ 2| ≤ q t * a t := fun t => by
    have h2 := hY t
    have h3 := hgrow t
    have hc := Real.cosh_pos (k * t)
    have e1 : 1 - Th k t ^ 2 = 1 / Real.cosh (k * t) ^ 2 := one_sub_Th_sq k t
    have hq0 : 0 ≤ q t := by
      simp only [hqdef]
      rw [e1]
      positivity
    have e : q t * (m0 * Real.cosh (k * t) ^ 2) = 2 * CY := by
      simp only [hqdef, hM]
      rw [e1]
      field_simp
    nlinarith [mul_le_mul_of_nonneg_left h3 hq0]
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau' ha.continuous hm0 h1
  have hηc : Continuous (fun s => 1 / a s) :=
    continuous_const.div ha.continuous (fun t => (hpos t).ne')
  have hη : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, 1 / a s) (1 / a t) t :=
    fun t => (hηc.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hLip : LipschitzWith (Real.toNNReal (1 / m0)) (fun t => ∫ s in (0:ℝ)..t, 1 / a s) := by
    refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hη t).differentiableAt) (fun t => ?_)
    rw [(hη t).deriv, ← NNReal.coe_le_coe, coe_nnnorm, Real.norm_eq_abs,
      abs_of_pos (by have := hpos t; positivity), Real.coe_toNNReal _ (by positivity)]
    exact one_div_le_one_div_of_le hm0 (h1 t)
  have hξ : ∀ l, HasDerivAt (fun l => ∫ s in (0:ℝ)..(τ l), 1 / a s) (1 / a (τ l) ^ 2) l :=
    fun l => ((hη (τ l)).comp l (hτ l)).congr_deriv (by
      have := (hpos (τ l)).ne'
      field_simp)
  have hconf : ConfFlat (horo a) := confFlat_horo ha hpos hη
  have hal : along (Ein (horo a)) (fun l => ![τ l, ∫ s in (0:ℝ)..(τ l), 1 / a s, 0, 0])
      = fun l => -2 * (deriv (hub a) (τ l) + 1 / a (τ l) ^ 2) / a (τ l) ^ 2 := by
    funext l
    rw [along_ein_curveO ha hpos hτ hξ l]
  obtain ⟨hint, hneg⟩ :=
    anec_neg_bounce hm0 h1 hda hH hH1c hHb hatop habot hQ hQb hdom hτ htop hbot
  intro hMC
  have := hMC (horo a) (Ein (horo a)) _ (isSpacetime_horo ha hpos) (hmem hconf) (fun x i j => rfl)
    (cauchyTime_horo hm0 h1) (geodesic_curveO ha hpos hτ hξ) (null_curveO hpos hτ hξ)
    (achronal_horo hpos hη hLip (τ := τ) (ξ := fun l => ∫ s in (0:ℝ)..(τ l), 1 / a s)
      (fun l => rfl))
    (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

/-- If the classical part of an open FRW metric has `ρ = Λ`, `p = -Λ`, then the Einstein tensor is
`-Λ g + T^Q`. -/
lemma horo_vac {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t) {α β Λ : ℝ}
    (hρ : ∀ t, rhoO α β a t = Λ) (hp : ∀ t, pO α β a t = -Λ) (x : Pt) (i j : Fin 4) :
    Ein (horo a) x i j = -Λ * horo a x i j + TQ α β (horo a) x i j := by
  have h := congrFun (congrFun (congrFun (SclO_eq ha hpos α β) x) i) j
  simp only [SclO] at h
  have e : diagO (rhoO α β a) (pO α β a) a x i j = -Λ * horo a x i j := by
    simp only [diagO, hρ, hp]
    fin_cases i <;> fin_cases j <;> simp [horo]
  linarith

/-- **The vacuum + Λ bounce violates the Master Conjecture** (`α = -σ²`, `β = r α`, `r > 0`). -/
theorem bounce_counter_all {σ r : ℝ} (hσ : 0 < σ) (hr : 0 < r) :
    ¬ MC (T_anomL (-σ ^ 2) (r * -σ ^ 2)) A_gh := by
  obtain ⟨γ, c, CH, CP, hsm, -, hd, hc, hb⟩ := bounce_exists hr
  have hapos : ∀ t, 0 < aB σ (fun s => γ s 3) t := fun t => mul_pos hσ (Real.exp_pos _)
  have ha : ContDiff ℝ ∞ (aB σ fun s => γ s 3) :=
    contDiff_const.mul (Real.contDiff_exp.comp
      ((contDiff_pi.1 hsm 3).comp (contDiff_id.div_const σ)))
  have hN := N_aB (r := r) hσ hd
  have hR : ∀ t, rhoO (-σ ^ 2) (r * -σ ^ 2) (aB σ fun s => γ s 3) t = 3 * r / σ ^ 2 := fun t => by
    rw [R_aB hσ hd t, (hb (t / σ)).1]
  have hΛ : 0 ≤ 3 * r / σ ^ 2 := by positivity
  have hkpos : 0 < c / (2 * σ) := by positivity
  refine open_counter_general (m0 := σ * Real.exp (-c)) (CH := CH / σ)
    (CY := (CP + Real.exp (2 * c)) / σ ^ 2) (k := c / (2 * σ)) ha hapos (by positivity) hkpos
    (fun t => ?_) (fun hconf => ?_) (fun t => ?_) (fun t => ?_)
  · have h1 := (hb (t / σ)).2.1
    have e1 : |t / σ| = |t| / σ := by rw [abs_div, abs_of_pos hσ]
    have hcosh : Real.cosh (c / (2 * σ) * t) ≤ Real.exp (c / (2 * σ) * |t|) := by
      rw [Real.cosh_eq]
      have h2 : Real.exp (c / (2 * σ) * t) ≤ Real.exp (c / (2 * σ) * |t|) :=
        Real.exp_le_exp.2 (mul_le_mul_of_nonneg_left (le_abs_self t) hkpos.le)
      have h3 : Real.exp (-(c / (2 * σ) * t)) ≤ Real.exp (c / (2 * σ) * |t|) :=
        Real.exp_le_exp.2 (by have := neg_le_abs t; nlinarith)
      linarith
    have hc0 : 0 < Real.cosh (c / (2 * σ) * t) := Real.cosh_pos _
    have hsq : Real.cosh (c / (2 * σ) * t) ^ 2 ≤ Real.exp (c * |t / σ|) := by
      have e2 : Real.exp (c * |t / σ|) = Real.exp (c / (2 * σ) * |t|) ^ 2 := by
        rw [sq, ← Real.exp_add]
        congr 1
        rw [e1]
        field_simp
        ring
      rw [e2]
      exact pow_le_pow_left₀ hc0.le hcosh 2
    calc σ * Real.exp (-c) * Real.cosh (c / (2 * σ) * t) ^ 2
        ≤ σ * Real.exp (-c) * Real.exp (c * |t / σ|) :=
          mul_le_mul_of_nonneg_left hsq (by positivity)
      _ = σ * Real.exp (c * (|t / σ| - 1)) := by
          rw [mul_assoc, ← Real.exp_add]
          congr 2
          ring
      _ ≤ σ * Real.exp (γ (t / σ) 3) :=
          mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 h1) hσ.le
  · refine ⟨ein_horo_mem_anomW ha hapos hconf (fun t => (hN t).ge)
      (fun t => by rw [hR t]; exact hΛ), 3 * r / σ ^ 2, hΛ, ?_⟩
    exact horo_vac ha hapos hR (fun t => by
      have := hN t
      rw [hR t] at this
      linarith)
  · rw [hub_aB hσ hd]
    show |γ (t / σ) 0 / σ ^ 1| ≤ CH / σ
    rw [pow_one, abs_div, abs_of_pos hσ]
    exact div_le_div_of_nonneg_right (hb (t / σ)).2.2.1 hσ.le
  · rw [d1_aB hσ hd, u_aB hσ t]
    show |γ (t / σ) 1 / σ ^ 2 + Real.exp (-2 * γ (t / σ) 3) / σ ^ 2| ≤ _
    have h1 := (hb (t / σ)).2.1
    have hp := (hb (t / σ)).2.2.2
    have hU : Real.exp (-2 * γ (t / σ) 3) ≤ Real.exp (2 * c) :=
      Real.exp_le_exp.2 (by nlinarith [abs_nonneg (t / σ)])
    have hU0 := Real.exp_pos (-2 * γ (t / σ) 3)
    rw [← add_div, abs_div, abs_of_pos (by positivity : (0:ℝ) < σ ^ 2)]
    apply div_le_div_of_nonneg_right _ (by positivity)
    calc |γ (t / σ) 1 + Real.exp (-2 * γ (t / σ) 3)|
        ≤ |γ (t / σ) 1| + |Real.exp (-2 * γ (t / σ) 3)| := abs_add_le _ _
      _ ≤ CP + Real.exp (2 * c) := by rw [abs_of_pos hU0]; linarith

/-- **Rung M2 under global hyperbolicity: the whole quadrant `α < 0`, `β < 0`.**
For every `α < 0` and every `β < 0` the Master Conjecture on globally hyperbolic charts (`x 0` a Cauchy
time function) is false for the conformal-anomaly model, already when the classical part is a
non-negative cosmological constant only (`T_anomL`: `S = -Λ g + T^Q[α, β; g]`, `Λ ≥ 0`), hence also for
the weak-energy law `T_anomW α β` and for the null-energy law `T_anom α β`. The witness is an open
(`k = -1`) FRW bounce solving the vacuum + `Λ` equation of the model, with `Λ = -3β/α² > 0`. -/
theorem m2gh_open_neg_all :
    (∀ α β : ℝ, α < 0 → β < 0 → ¬ MC (T_anomL α β) A_gh) ∧
    (∀ α β : ℝ, α < 0 → β < 0 → ¬ MC (T_anomW α β) A_gh) ∧
    (∀ α β : ℝ, α < 0 → β < 0 → ¬ MC (T_anom α β) A_gh) := by
  have key : ∀ α β : ℝ, α < 0 → β < 0 → ¬ MC (T_anomL α β) A_gh := by
    intro α β hα hβ
    have hσ : 0 < Real.sqrt (-α) := Real.sqrt_pos.mpr (by linarith)
    have hsq : Real.sqrt (-α) ^ 2 = -α := Real.sq_sqrt (by linarith)
    have hr : 0 < β / α := div_pos_of_neg_of_neg hβ hα
    have hαe : α = -Real.sqrt (-α) ^ 2 := by rw [hsq]; ring
    have hβe : β = β / α * -Real.sqrt (-α) ^ 2 := by
      rw [hsq]
      have : α ≠ 0 := hα.ne
      field_simp
    generalize Real.sqrt (-α) = σ at hσ hαe hβe
    generalize β / α = r at hr hβe
    rw [hβe, hαe]
    exact bounce_counter_all hσ hr
  have hLW : ∀ α β : ℝ, ¬ MC (T_anomL α β) A_gh → ¬ MC (T_anomW α β) A_gh :=
    fun α β h hMC => h (fun g S Γ hs hmem => hMC g S Γ hs hmem.1)
  exact ⟨key, fun α β hα hβ => hLW α β (key α β hα hβ),
    fun α β hα hβ => not_MC_anom_of_anomW (hLW α β (key α β hα hβ))⟩

end MasterConjecture
