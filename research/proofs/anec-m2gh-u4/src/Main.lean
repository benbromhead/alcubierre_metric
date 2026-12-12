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

/-! ## Proof
### ODE-level definitions (as in the verified projects) -/

/-- Hubble rate `H = ȧ/a` of a scale factor `a(t)` (cosmic time). -/
def hub (a : ℝ → ℝ) (t : ℝ) : ℝ := deriv a t / a t

/-- Trace-anomaly energy density of conformal fields in spatially flat FRW (units `8πG = 1`),
as a function of `H, Ḣ, Ḧ`; `α` multiplies the `□R`-type term, `β` the Euler-type term. -/
def rhoQ (α β H H1 H2 : ℝ) : ℝ :=
  3 * β * H ^ 4 + α * (18 * H ^ 2 * H1 + 6 * H * H2 - 3 * H1 ^ 2)

/-- The matching pressure (from the `ij` component; equivalently from conservation). -/
def pQ (α β H H1 H2 H3 : ℝ) : ℝ :=
  -β * (3 * H ^ 4 + 4 * H ^ 2 * H1) - α * (2 * H3 + 12 * H * H2 + 9 * H1 ^ 2 + 18 * H ^ 2 * H1)

/-- `a` solves the semiclassical FRW equations with anomaly coefficients `α, β` and radiation
constant `ρr` (radiation energy density `ρr / a⁴`, pressure one third of it). -/
structure IsSolution (α β : ℝ) (a : ℝ → ℝ) (ρr : ℝ) : Prop where
  smooth : ContDiff ℝ ∞ a
  pos : ∀ t, 0 < a t
  eq00 : ∀ t, 3 * hub a t ^ 2 =
    ρr / a t ^ 4 + rhoQ α β (hub a t) (deriv (hub a) t) (deriv (deriv (hub a)) t)
  eqij : ∀ t, -(2 * deriv (hub a) t + 3 * hub a t ^ 2) =
    ρr / (3 * a t ^ 4) + pQ α β (hub a t) (deriv (hub a) t) (deriv (deriv (hub a)) t)
      (deriv (deriv (deriv (hub a))) t)

/-- `R_ab k^a k^b` along the null geodesic with `k^t = 1/a` in flat FRW. -/
def Rkk (a : ℝ → ℝ) (t : ℝ) : ℝ := -2 * deriv (hub a) t / a t ^ 2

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

/-- Metric components as functions of time. -/
def gF (a : ℝ → ℝ) (t : ℝ) (i j : Fin 4) : ℝ :=
  if i = j then (if i = 0 then -1 else a t ^ 2) else 0

lemma frw_eq (a : ℝ → ℝ) (i j : Fin 4) : (fun y => frw a y i j) = lift (fun t => gF a t i j) := by
  funext y
  fin_cases i <;> fin_cases j <;> simp [frw, lift, gF, Matrix.diagonal_apply]

lemma frw_apply (a : ℝ → ℝ) (y : Pt) (i j : Fin 4) : frw a y i j = gF a (y 0) i j :=
  congrFun (frw_eq a i j) y

lemma frw_inv (a : ℝ → ℝ) (hpos : ∀ t, 0 < a t) (x : Pt) :
    (frw a x)⁻¹ = Matrix.diagonal ![-1, (a (x 0) ^ 2)⁻¹, (a (x 0) ^ 2)⁻¹, (a (x 0) ^ 2)⁻¹] := by
  have h : a (x 0) ≠ 0 := (hpos _).ne'
  apply Matrix.inv_eq_right_inv
  rw [frw, Matrix.diagonal_mul_diagonal]
  rw [← Matrix.diagonal_one]
  congr 1
  funext i
  fin_cases i <;> simp [h]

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

lemma deriv_gF (t : ℝ) (i j : Fin 4) :
    deriv (fun s => gF a s i j) t = if i = j ∧ i ≠ 0 then 2 * a t ^ 2 * hub a t else 0 := by
  have h2 : HasDerivAt (fun s => a s ^ 2) (2 * a t ^ 2 * hub a t) t :=
    ((hasDerivAt_a ha hpos t).pow 2).congr_deriv (by ring)
  fin_cases i <;> fin_cases j <;> simp [gF, h2.deriv]

/-- Christoffel symbols of flat FRW as functions of time. -/
def GamF (a : ℝ → ℝ) (t : ℝ) (i j k : Fin 4) : ℝ :=
  if i = 0 then (if j = k ∧ j ≠ 0 then a t ^ 2 * hub a t else 0)
  else (if (j = 0 ∧ k = i) ∨ (k = 0 ∧ j = i) then hub a t else 0)

lemma gam_frw (i j k : Fin 4) :
    (fun y => Gam (frw a) y i j k) = lift (fun t => GamF a t i j k) := by
  funext y
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Gam, frw_eq, pd_lift, frw_inv a hpos, lift]
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, deriv_gF ha hpos, GamF] <;> field_simp

lemma gam_frw_apply (y : Pt) (i j k : Fin 4) : Gam (frw a) y i j k = GamF a (y 0) i j k :=
  congrFun (gam_frw ha hpos i j k) y

/-- Time derivative of the Christoffel symbols. -/
def dGamF (a : ℝ → ℝ) (t : ℝ) (i j k : Fin 4) : ℝ :=
  if i = 0 then (if j = k ∧ j ≠ 0 then a t ^ 2 * (2 * hub a t ^ 2 + deriv (hub a) t) else 0)
  else (if (j = 0 ∧ k = i) ∨ (k = 0 ∧ j = i) then deriv (hub a) t else 0)

lemma deriv_GamF (i j k : Fin 4) :
    deriv (fun s => GamF a s i j k) = fun t => dGamF a t i j k := by
  funext t
  have h1 : HasDerivAt (fun s => a s ^ 2 * hub a s)
      (a t ^ 2 * (2 * hub a t ^ 2 + deriv (hub a) t)) t :=
    (((hasDerivAt_a ha hpos t).pow 2).mul (hasDerivAt_hub ha hpos t)).congr_deriv
      (by simp only [Pi.pow_apply]; ring)
  have h2 : deriv (fun s => hub a s) t = deriv (hub a) t := rfl
  have h3 : deriv (fun _ : ℝ => (0 : ℝ)) t = 0 := deriv_const t 0
  unfold GamF dGamF
  split_ifs
  · exact h1.deriv
  · exact h3
  · exact h2
  · exact h3

/-- Ricci tensor of flat FRW as a function of time. -/
def RicF (a : ℝ → ℝ) (t : ℝ) (i j : Fin 4) : ℝ :=
  if i = j then
    (if i = 0 then -3 * (deriv (hub a) t + hub a t ^ 2)
     else (deriv (hub a) t + 3 * hub a t ^ 2) * a t ^ 2)
  else 0

lemma ric_frw (y : Pt) (i j : Fin 4) : Ric (frw a) y i j = RicF a (y 0) i j := by
  simp only [Ric, Riem, gam_frw ha hpos, pd_lift, deriv_GamF ha hpos]
  simp only [gam_frw_apply ha hpos, lift]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, GamF, dGamF, RicF] <;> ring

/-- Scalar curvature of flat FRW as a function of time. -/
def scalF (a : ℝ → ℝ) (t : ℝ) : ℝ := 6 * (deriv (hub a) t + 2 * hub a t ^ 2)

lemma scal_frw : scal (frw a) = lift (scalF a) := by
  funext y
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp [scal, ric_frw ha hpos, frw_inv a hpos, Fin.sum_univ_four, Matrix.diagonal_apply, RicF,
    lift, scalF]
  field_simp
  ring

lemma ein_frw (y : Pt) (i j : Fin 4) :
    Ein (frw a) y i j = if i = j then
      (if i = 0 then 3 * hub a (y 0) ^ 2
       else -(2 * deriv (hub a) (y 0) + 3 * hub a (y 0) ^ 2) * a (y 0) ^ 2)
    else 0 := by
  simp only [Ein, ric_frw ha hpos, scal_frw ha hpos, frw_apply, lift, scalF]
  fin_cases i <;> fin_cases j <;> simp [RicF, gF] <;> ring

/-- First and second time derivatives of the scalar curvature. -/
def dscalF (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  6 * (deriv (deriv (hub a)) t + 4 * hub a t * deriv (hub a) t)

def ddscalF (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  6 * (deriv (deriv (deriv (hub a))) t + 4 * deriv (hub a) t ^ 2
    + 4 * hub a t * deriv (deriv (hub a)) t)

lemma deriv_scalF : deriv (scalF a) = dscalF a := by
  funext t
  have h : HasDerivAt (fun t => 6 * (deriv (hub a) t + 2 * hub a t ^ 2)) (dscalF a t) t :=
    (((hasDerivAt_hub1 ha hpos t).add (((hasDerivAt_hub ha hpos t).pow 2).const_mul 2)).const_mul
      6).congr_deriv (by simp only [dscalF]; ring)
  exact h.deriv

lemma deriv_dscalF : deriv (dscalF a) = ddscalF a := by
  funext t
  have h : HasDerivAt (fun t => 6 * (deriv (deriv (hub a)) t + 4 * hub a t * deriv (hub a) t))
      (ddscalF a t) t :=
    (((hasDerivAt_hub2 ha hpos t).add ((((hasDerivAt_hub ha hpos t).const_mul 4).mul
      (hasDerivAt_hub1 ha hpos t)))).const_mul 6).congr_deriv (by simp only [ddscalF]; ring)
  exact h.deriv

lemma hess_scal (y : Pt) (i j : Fin 4) :
    hess (frw a) (lift (scalF a)) y i j =
      (if i = 0 ∧ j = 0 then ddscalF a (y 0) else 0) - GamF a (y 0) 0 i j * dscalF a (y 0) := by
  simp only [hess, pd_lift, gam_frw_apply ha hpos, deriv_scalF ha hpos]
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, lift, deriv_dscalF ha hpos]

lemma box_scal (y : Pt) :
    box (frw a) (lift (scalF a)) y = -ddscalF a (y 0) - 3 * hub a (y 0) * dscalF a (y 0) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp [box, hess_scal ha hpos, frw_inv a hpos, Fin.sum_univ_four, Matrix.diagonal_apply, GamF]
  field_simp
  ring

lemma H1_frw (y : Pt) (i j : Fin 4) :
    H1 (frw a) y i j = if i = j then
      (if i = 0 then
        -18 * (6 * hub a (y 0) ^ 2 * deriv (hub a) (y 0)
          + 2 * hub a (y 0) * deriv (deriv (hub a)) (y 0) - deriv (hub a) (y 0) ^ 2)
       else 6 * (18 * hub a (y 0) ^ 2 * deriv (hub a) (y 0)
          + 12 * hub a (y 0) * deriv (deriv (hub a)) (y 0) + 9 * deriv (hub a) (y 0) ^ 2
          + 2 * deriv (deriv (deriv (hub a))) (y 0)) * a (y 0) ^ 2)
    else 0 := by
  simp only [H1, scal_frw ha hpos, hess_scal ha hpos, box_scal ha hpos, ric_frw ha hpos,
    frw_apply, lift]
  fin_cases i <;> fin_cases j <;> simp [GamF, gF, RicF, scalF, dscalF, ddscalF] <;> ring

lemma ricSq_frw (y : Pt) :
    (∑ c, ∑ d, ∑ e, ∑ f, (frw a y)⁻¹ c e * (frw a y)⁻¹ d f * Ric (frw a) y c d * Ric (frw a) y e f)
      = 36 * hub a (y 0) ^ 4 + 36 * hub a (y 0) ^ 2 * deriv (hub a) (y 0)
        + 12 * deriv (hub a) (y 0) ^ 2 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp [ric_frw ha hpos, frw_inv a hpos, Fin.sum_univ_four, Matrix.diagonal_apply, RicF]
  field_simp
  ring

lemma H3_frw (y : Pt) (i j : Fin 4) :
    H3 (frw a) y i j = if i = j then
      (if i = 0 then -3 * hub a (y 0) ^ 4
       else hub a (y 0) ^ 2 * (3 * hub a (y 0) ^ 2 + 4 * deriv (hub a) (y 0)) * a (y 0) ^ 2)
    else 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [H3, ricSq_frw ha hpos]
  simp only [ric_frw ha hpos, scal_frw ha hpos, frw_apply, frw_inv a hpos, lift]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, gF, RicF, scalF] <;>
    (try field_simp) <;> ring

lemma TQ_frw (α β : ℝ) (y : Pt) (i j : Fin 4) :
    TQ α β (frw a) y i j = if i = j then
      (if i = 0 then
        rhoQ α β (hub a (y 0)) (deriv (hub a) (y 0)) (deriv (deriv (hub a)) (y 0))
       else pQ α β (hub a (y 0)) (deriv (hub a) (y 0)) (deriv (deriv (hub a)) (y 0))
          (deriv (deriv (deriv (hub a))) (y 0)) * a (y 0) ^ 2)
    else 0 := by
  simp only [TQ, H1_frw ha hpos, H3_frw ha hpos, rhoQ, pQ]
  split_ifs <;> ring

omit ha in
lemma Trad_frw (ρr : ℝ) (y : Pt) (i j : Fin 4) :
    Trad ρr a y i j = if i = j then
      (if i = 0 then ρr / a (y 0) ^ 4 else ρr / (3 * a (y 0) ^ 4) * a (y 0) ^ 2)
    else 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Trad, fluid, frw_apply, uCom]
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, gF, h] <;> ring

/-- Components of `k` and their time derivatives. -/
def kF (a : ℝ → ℝ) (t : ℝ) : Fin 4 → ℝ := ![1 / a t, 1 / a t ^ 2, 0, 0]

def dkF (a : ℝ → ℝ) (t : ℝ) : Fin 4 → ℝ := ![-(hub a t) / a t, -2 * hub a t / a t ^ 2, 0, 0]

lemma deriv_kF (i : Fin 4) : deriv (fun s => kF a s i) = fun t => dkF a t i := by
  funext t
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
  · exact h0.deriv
  · exact h1.deriv
  · exact deriv_const t 0
  · exact deriv_const t 0

lemma geod_frw (y : Pt) (i : Fin 4) : geodAccel (frw a) (kvec a) y i = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have hk : ∀ i, (fun y => kvec a y i) = lift (fun t => kF a t i) := fun i => rfl
  simp only [geodAccel, hk, pd_lift, deriv_kF ha hpos, gam_frw_apply ha hpos, lift]
  fin_cases i <;> simp [Fin.sum_univ_four, kvec, GamF, dkF] <;> (try field_simp) <;> ring

end

/-- **Tensor-to-ODE reduction for spatially flat FRW.** For every smooth positive scale factor `a`
and the metric `g = diag(-1, a², a², a²)`:
(i) Ricci tensor, scalar curvature and Einstein tensor are diagonal with the stated components;
(ii) the anomaly tensor `T^Q = -(α/6) ⁽¹⁾H - β ⁽³⁾H` is diagonal with `T^Q_00 = rhoQ`,
`T^Q_ii = pQ · a²`;
(iii) the comoving four-velocity is unit timelike and all sixteen components of
`G_ab = T^rad_ab + T^Q_ab` hold at every point iff `a` solves the two ODEs `IsSolution α β a ρr`
of the locked project `frw-cosh-anec-violation`;
(iv) `k = (1/a, 1/a², 0, 0)` is null, affinely geodesic (`k^b ∇_b k^a = 0`), and
`R_ab k^a k^b = G_ab k^a k^b = Rkk a t = -2 Ḣ / a²`. -/
theorem frw_tensor_reduction (a : ℝ → ℝ) (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t) :
    -- (i) curvature
    (∀ x : Pt,
      Ric (frw a) x 0 0 = -3 * (deriv (hub a) (x 0) + hub a (x 0) ^ 2) ∧
      (∀ i : Fin 4, i ≠ 0 →
        Ric (frw a) x i i = (deriv (hub a) (x 0) + 3 * hub a (x 0) ^ 2) * a (x 0) ^ 2) ∧
      (∀ i j : Fin 4, i ≠ j → Ric (frw a) x i j = 0) ∧
      scal (frw a) x = 6 * (deriv (hub a) (x 0) + 2 * hub a (x 0) ^ 2) ∧
      Ein (frw a) x 0 0 = 3 * hub a (x 0) ^ 2 ∧
      (∀ i : Fin 4, i ≠ 0 →
        Ein (frw a) x i i = -(2 * deriv (hub a) (x 0) + 3 * hub a (x 0) ^ 2) * a (x 0) ^ 2) ∧
      (∀ i j : Fin 4, i ≠ j → Ein (frw a) x i j = 0)) ∧
    -- (ii) anomaly tensor
    (∀ (α β : ℝ) (x : Pt),
      TQ α β (frw a) x 0 0 =
        rhoQ α β (hub a (x 0)) (deriv (hub a) (x 0)) (deriv (deriv (hub a)) (x 0)) ∧
      (∀ i : Fin 4, i ≠ 0 →
        TQ α β (frw a) x i i =
          pQ α β (hub a (x 0)) (deriv (hub a) (x 0)) (deriv (deriv (hub a)) (x 0))
            (deriv (deriv (deriv (hub a))) (x 0)) * a (x 0) ^ 2) ∧
      (∀ i j : Fin 4, i ≠ j → TQ α β (frw a) x i j = 0)) ∧
    -- (iii) semiclassical Einstein equation with radiation ⟺ the two ODEs
    (∀ x : Pt, ∑ i, ∑ j, frw a x i j * uCom x i * uCom x j = -1) ∧
    (∀ α β ρr : ℝ,
      (∀ (x : Pt) (i j : Fin 4),
        Ein (frw a) x i j = Trad ρr a x i j + TQ α β (frw a) x i j) ↔ IsSolution α β a ρr) ∧
    -- (iv) the null geodesic and `R_kk`
    (∀ x : Pt,
      (∑ i, ∑ j, frw a x i j * kvec a x i * kvec a x j = 0) ∧
      (∀ i : Fin 4, geodAccel (frw a) (kvec a) x i = 0) ∧
      (∑ i, ∑ j, Ric (frw a) x i j * kvec a x i * kvec a x j = Rkk a (x 0)) ∧
      (∑ i, ∑ j, Ein (frw a) x i j * kvec a x i * kvec a x j = Rkk a (x 0))) := by
  refine ⟨fun x => ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, fun α β x => ⟨?_, ?_, ?_⟩, fun x => ?_,
    fun α β ρr => ⟨fun hE => ⟨ha, hpos, fun t => ?_, fun t => ?_⟩, fun hS x i j => ?_⟩,
    fun x => ⟨?_, fun i => geod_frw ha hpos x i, ?_, ?_⟩⟩
  · rw [ric_frw ha hpos]; simp [RicF]
  · intro i hi; rw [ric_frw ha hpos]; simp [RicF, hi]
  · intro i j hij; rw [ric_frw ha hpos]; simp [RicF, hij]
  · rw [scal_frw ha hpos]; rfl
  · rw [ein_frw ha hpos]; simp
  · intro i hi; rw [ein_frw ha hpos]; simp [hi]
  · intro i j hij; rw [ein_frw ha hpos]; simp [hij]
  · rw [TQ_frw ha hpos]; simp
  · intro i hi; rw [TQ_frw ha hpos]; simp [hi]
  · intro i j hij; rw [TQ_frw ha hpos]; simp [hij]
  · simp [frw_apply, uCom, gF, Fin.sum_univ_four]
  · have h := hE (fun _ => t) 0 0
    rw [ein_frw ha hpos, Trad_frw hpos, TQ_frw ha hpos] at h
    simpa using h
  · have h := hE (fun _ => t) 1 1
    rw [ein_frw ha hpos, Trad_frw hpos, TQ_frw ha hpos] at h
    simp only [↓reduceIte, one_ne_zero] at h
    have h2 : a t ^ 2 ≠ 0 := pow_ne_zero 2 (hpos t).ne'
    apply mul_right_cancel₀ h2
    rw [add_mul]
    exact h
  · rw [ein_frw ha hpos, Trad_frw hpos, TQ_frw ha hpos]
    have e0 := hS.eq00 (x 0)
    have e1 := hS.eqij (x 0)
    split_ifs
    · exact e0
    · rw [← add_mul, ← e1]
    · simp
  · have h : a (x 0) ≠ 0 := (hpos _).ne'
    simp [frw_apply, kvec, gF, Fin.sum_univ_four]
    field_simp
    ring
  · have h : a (x 0) ≠ 0 := (hpos _).ne'
    simp only [ric_frw ha hpos]
    simp [Fin.sum_univ_four, RicF, kvec, Rkk]
    field_simp
    ring
  · have h : a (x 0) ≠ 0 := (hpos _).ne'
    simp only [ein_frw ha hpos]
    simp [Fin.sum_univ_four, kvec, Rkk]
    field_simp
    ring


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

lemma hub_cosh (h : ℝ) : hub (fun t => Real.cosh (h * t)) = fun t => h * Th h t := by
  funext t
  simp only [hub, (hasDerivAt_cosh_mul h t).deriv, Th]; ring

lemma deriv_hub_cosh (h : ℝ) :
    deriv (hub (fun t => Real.cosh (h * t))) = fun t => h ^ 2 * (1 - Th h t ^ 2) := by
  funext t
  rw [hub_cosh]
  have := ((hasDerivAt_Th h t).const_mul h).deriv
  rw [this]; ring

lemma deriv2_hub_cosh (h : ℝ) :
    deriv (deriv (hub (fun t => Real.cosh (h * t)))) =
      fun t => -2 * h ^ 3 * Th h t * (1 - Th h t ^ 2) := by
  funext t
  rw [deriv_hub_cosh]
  have key : HasDerivAt (fun t => h ^ 2 * (1 - Th h t ^ 2))
      (-2 * h ^ 3 * Th h t * (1 - Th h t ^ 2)) t :=
    ((((hasDerivAt_Th h t).pow 2).const_sub 1).const_mul (h ^ 2)).congr_deriv
      (by first | (norm_num; ring) | norm_num | ring)
  exact key.deriv

lemma deriv3_hub_cosh (h : ℝ) :
    deriv (deriv (deriv (hub (fun t => Real.cosh (h * t))))) =
      fun t => -2 * h ^ 4 * (1 - Th h t ^ 2) * (1 - 3 * Th h t ^ 2) := by
  funext t
  rw [deriv2_hub_cosh]
  have hT := hasDerivAt_Th h t
  have key : HasDerivAt (fun t => -2 * h ^ 3 * Th h t * (1 - Th h t ^ 2))
      (-2 * h ^ 4 * (1 - Th h t ^ 2) * (1 - 3 * Th h t ^ 2)) t :=
    ((hT.const_mul (-2 * h ^ 3)).mul ((hT.pow 2).const_sub 1)).congr_deriv
      (by first | (norm_num; ring) | norm_num | ring)
  exact key.deriv

lemma isSolution_cosh (h : ℝ) (hh : 0 < h) :
    IsSolution (1 / (2 * h ^ 2)) (1 / h ^ 2) (fun t => Real.cosh (h * t)) (3 * h ^ 2 / 2) where
  smooth := Real.contDiff_cosh.comp (contDiff_const.mul contDiff_id)
  pos := fun t => Real.cosh_pos _
  eq00 := fun t => by
    have hne : h ≠ 0 := hh.ne'
    have e4 : (3 * h ^ 2 / 2) / Real.cosh (h * t) ^ 4 = (3 * h ^ 2 / 2) * (1 - Th h t ^ 2) ^ 2 := by
      rw [one_sub_Th_sq]; field_simp
    rw [e4, deriv2_hub_cosh, deriv_hub_cosh, hub_cosh]
    simp only [rhoQ]
    field_simp
    ring
  eqij := fun t => by
    have hne : h ≠ 0 := hh.ne'
    have e4 : (3 * h ^ 2 / 2) / (3 * Real.cosh (h * t) ^ 4) = (h ^ 2 / 2) * (1 - Th h t ^ 2) ^ 2 := by
      rw [one_sub_Th_sq]; field_simp
    rw [e4, deriv3_hub_cosh, deriv2_hub_cosh, deriv_hub_cosh, hub_cosh]
    simp only [pQ]
    field_simp
    ring

/-- `G u = u/(1+u²) + arctan u`, with `G' = 2/(1+u²)²`. -/
def Gd (u : ℝ) : ℝ := u / (1 + u ^ 2) + Real.arctan u

lemma hasDerivAt_Gd (u : ℝ) : HasDerivAt Gd (2 / (1 + u ^ 2) ^ 2) u := by
  have hpos : (1 + u ^ 2) ≠ 0 := by positivity
  have h1 : HasDerivAt (fun u : ℝ => 1 + u ^ 2) (2 * u) u := by
    simpa using ((hasDerivAt_id u).pow 2).const_add 1
  have key : HasDerivAt (fun u : ℝ => u / (1 + u ^ 2) + Real.arctan u) _ u :=
    ((hasDerivAt_id u).div h1 hpos).add (Real.hasDerivAt_arctan u)
  refine key.congr_deriv ?_
  simp only [id]; field_simp; ring

lemma tendsto_Gd_atTop : Tendsto Gd atTop (𝓝 (π / 2)) := by
  have h0 : Tendsto (fun u : ℝ => u / (1 + u ^ 2)) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds tendsto_inv_atTop_zero ?_ ?_
    · filter_upwards [eventually_ge_atTop (1 : ℝ)] with u hu
      positivity
    · filter_upwards [eventually_ge_atTop (1 : ℝ)] with u hu
      have hu0 : 0 < u := by linarith
      rw [div_le_iff₀ (by positivity), inv_mul_eq_div, le_div_iff₀ hu0]
      nlinarith
  have h2 := h0.add (Real.tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds)
  rw [zero_add] at h2
  exact h2

lemma tendsto_Gd_atBot : Tendsto Gd atBot (𝓝 (-(π / 2))) := by
  have := (tendsto_Gd_atTop.comp tendsto_neg_atBot_atTop).neg
  refine this.congr (fun u => ?_)
  simp only [Function.comp, Gd, Real.arctan_neg]
  ring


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

lemma geodesic_curve : IsCompleteGeodesic (frw a) (fun l => ![τ l, ξ l, 0, 0]) := by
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
    simp only [gam_frw_apply ha hpos]
    fin_cases i <;> simp [Fin.sum_univ_four, kvec, GamF, dkF] <;> field_simp <;> ring

lemma null_curve : IsNull (frw a) (fun l => ![τ l, ξ l, 0, 0]) := by
  intro l
  have hal : a (τ l) ≠ 0 := (hpos _).ne'
  rw [vel_curve hτ hξ]
  refine ⟨fun h0 => ?_, ?_⟩
  · have := congrFun h0 0
    simp [kvec, hal] at this
  · exact ((frw_tensor_reduction a ha hpos).2.2.2.2 _).1

omit ha hpos in
lemma along_curve (S : Pt → Fin 4 → Fin 4 → ℝ) (l : ℝ) :
    along S (fun l => ![τ l, ξ l, 0, 0]) l =
      ∑ i, ∑ j, S (![τ l, ξ l, 0, 0]) i j * kvec a (![τ l, ξ l, 0, 0]) i
        * kvec a (![τ l, ξ l, 0, 0]) j := by
  simp only [along, vel_curve hτ hξ]

lemma along_ric_curve (l : ℝ) :
    along (Ric (frw a)) (fun l => ![τ l, ξ l, 0, 0]) l = Rkk a (τ l) := by
  rw [along_curve hτ hξ]
  exact ((frw_tensor_reduction a ha hpos).2.2.2.2 _).2.2.1

lemma along_stress_curve {α β ρr : ℝ} (hE : SemiclassicalEq α β ρr a) (l : ℝ) :
    along (stress α β ρr a) (fun l => ![τ l, ξ l, 0, 0]) l = Rkk a (τ l) := by
  rw [along_curve hτ hξ]
  simp only [← hE _ _ _]
  exact ((frw_tensor_reduction a ha hpos).2.2.2.2 _).2.2.2

end curve

/-! ### Capstone part 2: the cosh bounce -/

lemma contDiff_cosh_mul (h : ℝ) : ContDiff ℝ ∞ (fun t => Real.cosh (h * t)) :=
  Real.contDiff_cosh.comp (contDiff_const.mul contDiff_id)

lemma sqrt_ne (x : ℝ) : √(1 + x ^ 2) ≠ 0 := (Real.sqrt_pos.mpr (by positivity)).ne'

lemma h_mul_div (h x : ℝ) (hh : 0 < h) : h * (x / h) = x := by
  field_simp

lemma hasDerivAt_tau (h : ℝ) (hh : 0 < h) (l : ℝ) :
    HasDerivAt (fun l => Real.arsinh (h * l) / h)
      (1 / (fun t => Real.cosh (h * t)) (Real.arsinh (h * l) / h)) l := by
  have hs := sqrt_ne (h * l)
  have h1 : HasDerivAt (fun l => h * l) h l := by simpa using (hasDerivAt_id l).const_mul h
  have h2 : HasDerivAt (fun l => Real.arsinh (h * l)) ((√(1 + (h * l) ^ 2))⁻¹ * h) l :=
    (Real.hasDerivAt_arsinh (h * l)).comp l h1
  have h3 := h2.div_const h
  refine h3.congr_deriv ?_
  simp only [h_mul_div h _ hh, Real.cosh_arsinh]
  field_simp

lemma hasDerivAt_xi (h : ℝ) (hh : 0 < h) (l : ℝ) :
    HasDerivAt (fun l => Real.arctan (h * l) / h)
      (1 / (fun t => Real.cosh (h * t)) (Real.arsinh (h * l) / h) ^ 2) l := by
  have hp : (1 + (h * l) ^ 2) ≠ 0 := by positivity
  have h1 : HasDerivAt (fun l => h * l) h l := by simpa using (hasDerivAt_id l).const_mul h
  have h2 : HasDerivAt (fun l => Real.arctan (h * l)) (1 / (1 + (h * l) ^ 2) * h) l :=
    (Real.hasDerivAt_arctan (h * l)).comp l h1
  have h3 := h2.div_const h
  refine h3.congr_deriv ?_
  simp only [h_mul_div h _ hh, Real.cosh_arsinh]
  rw [Real.sq_sqrt (by positivity)]
  field_simp

lemma rkk_cosh_curve (h : ℝ) (hh : 0 < h) (l : ℝ) :
    Rkk (fun t => Real.cosh (h * t)) (Real.arsinh (h * l) / h) =
      -2 * h ^ 2 / (1 + (h * l) ^ 2) ^ 2 := by
  have hs := sqrt_ne (h * l)
  have hS2 : √(1 + (h * l) ^ 2) ^ 2 = 1 + (h * l) ^ 2 := Real.sq_sqrt (by positivity)
  simp only [Rkk]
  rw [deriv_hub_cosh]
  simp only
  have e4 : √(1 + (h * l) ^ 2) ^ 4 = (1 + (h * l) ^ 2) ^ 2 := by
    have : √(1 + (h * l) ^ 2) ^ 4 = (√(1 + (h * l) ^ 2) ^ 2) ^ 2 := by ring
    rw [this, hS2]
  rw [one_sub_Th_sq, h_mul_div h _ hh, Real.cosh_arsinh, ← e4]
  field_simp

lemma integral_cosh (h : ℝ) (hh : 0 < h) (t : ℝ) :
    (∫ s in (0:ℝ)..t, Real.cosh (h * s)) = Real.sinh (h * t) / h := by
  have hd : ∀ x ∈ Set.uIcc (0:ℝ) t,
      HasDerivAt (fun s => Real.sinh (h * s) / h) (Real.cosh (h * x)) x := by
    intro x _
    exact ((hasDerivAt_sinh_mul h x).div_const h).congr_deriv (by field_simp)
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd
    ((Real.continuous_cosh.comp (continuous_const.mul continuous_id)).intervalIntegrable _ _)]
  simp

lemma time_bijective (h : ℝ) (hh : 0 < h) :
    Function.Bijective (fun l : ℝ => Real.arsinh (h * l) / h) := by
  constructor
  · intro x y hxy
    exact mul_left_cancel₀ hh.ne' (Real.arsinh_injective ((div_left_inj' hh.ne').mp hxy))
  · intro y
    refine ⟨Real.sinh (h * y) / h, ?_⟩
    show Real.arsinh (h * (Real.sinh (h * y) / h)) / h = y
    rw [h_mul_div h _ hh, Real.arsinh_sinh]
    field_simp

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

/-- Conformal time of the cosh bounce, `η(t) = arctan (sinh (h t)) / h`, has derivative `1/a`. -/
lemma hasDerivAt_eta (h : ℝ) (hh : 0 < h) (t : ℝ) :
    HasDerivAt (fun t => Real.arctan (Real.sinh (h * t)) / h) (1 / Real.cosh (h * t)) t := by
  have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
  have h2 := (Real.hasDerivAt_arctan (Real.sinh (h * t))).comp t (hasDerivAt_sinh_mul h t)
  have h3 : HasDerivAt (fun t => Real.arctan (Real.sinh (h * t)) / h)
      (1 / (1 + Real.sinh (h * t) ^ 2) * (Real.cosh (h * t) * h) / h) t := h2.div_const h
  refine h3.congr_deriv ?_
  have e : 1 + Real.sinh (h * t) ^ 2 = Real.cosh (h * t) ^ 2 := by rw [Real.cosh_sq]; ring
  rw [e]
  field_simp

lemma lipschitz_eta (h : ℝ) (hh : 0 < h) :
    LipschitzWith 1 (fun t => Real.arctan (Real.sinh (h * t)) / h) := by
  refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hasDerivAt_eta h hh t).differentiableAt)
    (fun t => ?_)
  rw [(hasDerivAt_eta h hh t).deriv, ← NNReal.coe_le_coe, coe_nnnorm, Real.norm_eq_abs,
    abs_of_pos (by have := Real.cosh_pos (h * t); positivity)]
  have := Real.one_le_cosh (h * t)
  rw [NNReal.coe_one, div_le_one (Real.cosh_pos _)]
  exact this

lemma achronal_cosh (h : ℝ) (hh : 0 < h) :
    Achronal (frw (fun t => Real.cosh (h * t)))
      (fun l => ![Real.arsinh (h * l) / h, Real.arctan (h * l) / h, 0, 0]) := by
  rintro c s₁ s₂ hlt ⟨hac, htl⟩ ⟨⟨l₁, e₁⟩, ⟨l₂, e₂⟩⟩
  have hFac : AbsolutelyContinuousOnInterval
      (fun s => c s 1 - Real.arctan (Real.sinh (h * c s 0)) / h) s₁ s₂ := by
    have h1 := (lipschitz_eta h hh).comp_absolutelyContinuousOnInterval (hac 0)
    exact (hac 1).sub h1
  have hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ →
      deriv (fun s => c s 1 - Real.arctan (Real.sinh (h * c s 0)) / h) s < 0 := by
    filter_upwards [htl, (hac 0).ae_differentiableAt, (hac 1).ae_differentiableAt]
      with s hs d0 d1 hsI
    have hsU : s ∈ Set.uIcc s₁ s₂ := by rw [Set.uIcc_of_le hlt.le]; exact hsI
    obtain ⟨hv0, hm⟩ := hs hsI
    have D0 := (d0 hsU).hasDerivAt
    have D1 := (d1 hsU).hasDerivAt
    have D2 := (hasDerivAt_eta h hh (c s 0)).comp s D0
    have hF : HasDerivAt (fun s => c s 1 - Real.arctan (Real.sinh (h * c s 0)) / h)
        (deriv (fun s => c s 1) s - 1 / Real.cosh (h * c s 0) * deriv (fun s => c s 0) s) s :=
      D1.sub D2
    rw [hF.deriv]
    have hC : 0 < Real.cosh (h * c s 0) := Real.cosh_pos _
    have e : (∑ i, ∑ j, frw (fun t => Real.cosh (h * t)) (c s) i j * vel c s i * vel c s j)
        = -(vel c s 0 ^ 2) + Real.cosh (h * c s 0) ^ 2 *
          (vel c s 1 ^ 2 + vel c s 2 ^ 2 + vel c s 3 ^ 2) := by
      simp [frw_apply, gF, Fin.sum_univ_four]
      ring
    rw [e] at hm
    have hv0' : 0 < deriv (fun s => c s 0) s := hv0
    have hm' : -(deriv (fun s => c s 0) s ^ 2) + Real.cosh (h * c s 0) ^ 2 *
          (deriv (fun s => c s 1) s ^ 2 + vel c s 2 ^ 2 + vel c s 3 ^ 2) < 0 := hm
    have key : Real.cosh (h * c s 0) * deriv (fun s => c s 1) s < deriv (fun s => c s 0) s := by
      by_contra hge
      push_neg at hge
      have h2 : deriv (fun s => c s 0) s ^ 2
          ≤ (Real.cosh (h * c s 0) * deriv (fun s => c s 1) s) ^ 2 :=
        pow_le_pow_left₀ hv0'.le hge 2
      nlinarith [mul_nonneg (sq_nonneg (Real.cosh (h * c s 0))) (sq_nonneg (vel c s 2)),
        mul_nonneg (sq_nonneg (Real.cosh (h * c s 0))) (sq_nonneg (vel c s 3))]
    have key2 : deriv (fun s => c s 1) s < deriv (fun s => c s 0) s / Real.cosh (h * c s 0) := by
      rw [lt_div_iff₀ hC]
      linarith
    have e2 : 1 / Real.cosh (h * c s 0) * deriv (fun s => c s 0) s
        = deriv (fun s => c s 0) s / Real.cosh (h * c s 0) := by ring
    rw [e2]
    linarith
  have hF0 : ∀ l : ℝ, Real.arctan (h * l) / h
      - Real.arctan (Real.sinh (h * (Real.arsinh (h * l) / h))) / h = 0 := by
    intro l
    rw [h_mul_div h _ hh, Real.sinh_arsinh, sub_self]
  have hlt' := ac_lt hlt hFac hneg
  have z1 : c s₁ 1 - Real.arctan (Real.sinh (h * c s₁ 0)) / h = 0 := by
    rw [← e₁]; exact hF0 l₁
  have z2 : c s₂ 1 - Real.arctan (Real.sinh (h * c s₂ 0)) / h = 0 := by
    rw [← e₂]; exact hF0 l₂
  simp only [z1, z2, lt_self_iff_false] at hlt'

/-! ### Capstone part 4: the ANEC integral -/

/-- Antiderivative of `-2h²/(1+(hl)²)²`. -/
def Fb (h l : ℝ) : ℝ := -h * Gd (h * l)

lemma hasDerivAt_Fb (h l : ℝ) :
    HasDerivAt (Fb h) (-2 * h ^ 2 / (1 + (h * l) ^ 2) ^ 2) l := by
  have hp : (1 + (h * l) ^ 2) ≠ 0 := by positivity
  have h1 : HasDerivAt (fun l => h * l) h l := by simpa using (hasDerivAt_id l).const_mul h
  have key : HasDerivAt (fun l => -h * Gd (h * l)) _ l :=
    ((hasDerivAt_Gd (h * l)).comp l h1).const_mul (-h)
  refine key.congr_deriv ?_
  field_simp

lemma tendsto_Fb_atTop (h : ℝ) (hh : 0 < h) : Tendsto (Fb h) atTop (𝓝 (-h * (π / 2))) :=
  (tendsto_Gd_atTop.comp (tendsto_id.const_mul_atTop hh)).const_mul (-h)

lemma tendsto_Fb_atBot (h : ℝ) (hh : 0 < h) : Tendsto (Fb h) atBot (𝓝 (-h * (-(π / 2)))) :=
  (tendsto_Gd_atBot.comp (tendsto_id.const_mul_atBot hh)).const_mul (-h)

lemma integrable_kernel (h : ℝ) (hh : 0 < h) :
    Integrable (fun l : ℝ => -2 * h ^ 2 / (1 + (h * l) ^ 2) ^ 2) := by
  have hI : IntegrableOn (fun l : ℝ => -2 * h ^ 2 / (1 + (h * l) ^ 2) ^ 2) (Set.Ioi 0) := by
    refine integrableOn_Ioi_deriv_of_nonpos (g := Fb h) (l := -h * (π / 2))
      (hasDerivAt_Fb h 0).continuousAt.continuousWithinAt (fun x _ => hasDerivAt_Fb h x) ?_
      (tendsto_Fb_atTop h hh)
    intro x _
    have : 0 < (1 + (h * x) ^ 2) ^ 2 := by positivity
    apply div_nonpos_of_nonpos_of_nonneg _ this.le
    nlinarith [sq_nonneg h]
  have hI' : IntegrableOn (fun l : ℝ => -2 * h ^ 2 / (1 + (h * l) ^ 2) ^ 2) (Set.Iio 0) := by
    have := hI.comp_neg
    simpa using this
  have hI'' : IntegrableOn (fun l : ℝ => -2 * h ^ 2 / (1 + (h * l) ^ 2) ^ 2) (Set.Ici 0) :=
    hI.congr_set_ae Ioi_ae_eq_Ici.symm
  have := hI'.union hI''
  rwa [Set.Iio_union_Ici, integrableOn_univ] at this

lemma integral_kernel (h : ℝ) (hh : 0 < h) :
    (∫ l : ℝ, -2 * h ^ 2 / (1 + (h * l) ^ 2) ^ 2) = -π * h := by
  rw [integral_of_hasDerivAt_of_tendsto (hasDerivAt_Fb h) (integrable_kernel h hh)
    (tendsto_Fb_atBot h hh) (tendsto_Fb_atTop h hh)]
  ring

/-! ### Assembly -/

lemma hC_pos {α : ℝ} (hα : 0 < α) : 0 < hC α := by
  unfold hC
  have : 0 < Real.sqrt (2 * α) := Real.sqrt_pos.mpr (by positivity)
  positivity

lemma semiclassical_cosh {α : ℝ} (hα : 0 < α) :
    SemiclassicalEq α (2 * α) (3 / (4 * α)) (aC α) := by
  have hh := hC_pos hα
  have hsq : hC α ^ 2 = 1 / (2 * α) := by
    unfold hC
    rw [div_pow, one_pow, Real.sq_sqrt (by positivity)]
  have e1 : 1 / (2 * hC α ^ 2) = α := by rw [hsq]; field_simp
  have e2 : 1 / hC α ^ 2 = 2 * α := by rw [hsq]; field_simp
  have e3 : 3 * hC α ^ 2 / 2 = 3 / (4 * α) := by rw [hsq]; field_simp; ring
  have hsol := isSolution_cosh (hC α) hh
  rw [e1, e2, e3] at hsol
  have hred := (frw_tensor_reduction (aC α) (contDiff_cosh_mul _) (fun t => Real.cosh_pos _)).2.2.2.1
    α (2 * α) (3 / (4 * α))
  intro x i j
  exact hred.2 hsol x i j

/-- **Tensor-level counterexample to achronal ANEC in the semiclassical FRW model.**
(1) For every `α > 0`, with `β = 2α`, `h = 1/√(2α)`, `a(t) = cosh (h t)`, radiation constant
`ρr = 3/(4α) > 0` and `g = diag(-1, a², a², a²)` on `ℝ⁴`: `a` is smooth and positive; all sixteen
components of `G_ab = T^rad_ab + T^Q_ab` hold at every point; the vector field
`k = (1/a, 1/a², 0, 0)` is null and affinely geodesic; the curve `gamC α` passes through the origin,
has tangent `k`, is an affinely parametrised null geodesic defined for all values of its affine
parameter, reaches cosmic time `t` at affine parameter `∫₀ᵗ a`, and its cosmic time is a bijection
`ℝ → ℝ`; it is achronal with respect to absolutely continuous future-directed timelike curves of `g`;
`T_ab k^a k^b = R_ab k^a k^b = -2h²/(1 + h² l²)²` along it, this is integrable, and the ANEC integral
is `-π h < 0`.
(2) Hence the statement "for all `α, β > 0`, `ρr ≥ 0` and smooth positive `a` solving the
semiclassical Einstein equation, every complete achronal null geodesic with integrable
`T_ab k^a k^b` has non-negative ANEC integral" is false. -/
theorem frw_cosh_tensor_counterexample :
    (∀ α : ℝ, 0 < α →
      0 < 3 / (4 * α) ∧
      ContDiff ℝ ∞ (aC α) ∧ (∀ t, 0 < aC α t) ∧
      SemiclassicalEq α (2 * α) (3 / (4 * α)) (aC α) ∧
      (∀ x : Pt, (∑ i, ∑ j, frw (aC α) x i j * kvec (aC α) x i * kvec (aC α) x j = 0) ∧
        ∀ i : Fin 4, geodAccel (frw (aC α)) (kvec (aC α)) x i = 0) ∧
      gamC α 0 = 0 ∧
      (∀ l : ℝ, vel (gamC α) l = kvec (aC α) (gamC α l)) ∧
      IsCompleteGeodesic (frw (aC α)) (gamC α) ∧
      IsNull (frw (aC α)) (gamC α) ∧
      (∀ t : ℝ, gamC α (∫ s in (0:ℝ)..t, aC α s) 0 = t) ∧
      Function.Bijective (fun l : ℝ => gamC α l 0) ∧
      Achronal (frw (aC α)) (gamC α) ∧
      (∀ l : ℝ, along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α) l =
        -2 * hC α ^ 2 / (1 + (hC α * l) ^ 2) ^ 2) ∧
      (∀ l : ℝ, along (Ric (frw (aC α))) (gamC α) l =
        along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α) l) ∧
      Integrable (along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α)) ∧
      anec (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α) = -π * hC α ∧
      anec (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α) < 0) ∧
    ¬ (∀ (α β ρr : ℝ) (a : ℝ → ℝ) (Γ : ℝ → Pt), 0 < α → 0 < β → 0 ≤ ρr →
        ContDiff ℝ ∞ a → (∀ t, 0 < a t) → SemiclassicalEq α β ρr a →
        IsCompleteGeodesic (frw a) Γ → IsNull (frw a) Γ → Achronal (frw a) Γ →
        Integrable (along (stress α β ρr a) Γ) → 0 ≤ anec (stress α β ρr a) Γ) := by
  have main : ∀ α : ℝ, 0 < α →
      0 < 3 / (4 * α) ∧
      ContDiff ℝ ∞ (aC α) ∧ (∀ t, 0 < aC α t) ∧
      SemiclassicalEq α (2 * α) (3 / (4 * α)) (aC α) ∧
      (∀ x : Pt, (∑ i, ∑ j, frw (aC α) x i j * kvec (aC α) x i * kvec (aC α) x j = 0) ∧
        ∀ i : Fin 4, geodAccel (frw (aC α)) (kvec (aC α)) x i = 0) ∧
      gamC α 0 = 0 ∧
      (∀ l : ℝ, vel (gamC α) l = kvec (aC α) (gamC α l)) ∧
      IsCompleteGeodesic (frw (aC α)) (gamC α) ∧
      IsNull (frw (aC α)) (gamC α) ∧
      (∀ t : ℝ, gamC α (∫ s in (0:ℝ)..t, aC α s) 0 = t) ∧
      Function.Bijective (fun l : ℝ => gamC α l 0) ∧
      Achronal (frw (aC α)) (gamC α) ∧
      (∀ l : ℝ, along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α) l =
        -2 * hC α ^ 2 / (1 + (hC α * l) ^ 2) ^ 2) ∧
      (∀ l : ℝ, along (Ric (frw (aC α))) (gamC α) l =
        along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α) l) ∧
      Integrable (along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α)) ∧
      anec (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α) = -π * hC α ∧
      anec (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α) < 0 := by
    intro α hα
    have hh := hC_pos hα
    have ha : ContDiff ℝ ∞ (aC α) := contDiff_cosh_mul _
    have hpos : ∀ t, 0 < aC α t := fun t => Real.cosh_pos _
    have hτ := hasDerivAt_tau (hC α) hh
    have hξ := hasDerivAt_xi (hC α) hh
    have hE := semiclassical_cosh hα
    have hred := frw_tensor_reduction (aC α) ha hpos
    have hstress : ∀ l : ℝ, along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α) l =
        -2 * hC α ^ 2 / (1 + (hC α * l) ^ 2) ^ 2 := fun l =>
      (along_stress_curve ha hpos hτ hξ hE l).trans (rkk_cosh_curve (hC α) hh l)
    have hfun : along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α) =
        fun l : ℝ => -2 * hC α ^ 2 / (1 + (hC α * l) ^ 2) ^ 2 := funext hstress
    have hval : anec (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α) = -π * hC α := by
      unfold anec
      rw [hfun]
      exact integral_kernel (hC α) hh
    refine ⟨by positivity, ha, hpos, hE, fun x => ⟨(hred.2.2.2.2 x).1, (hred.2.2.2.2 x).2.1⟩,
      ?_, vel_curve hτ hξ, geodesic_curve ha hpos hτ hξ, null_curve ha hpos hτ hξ, fun t => ?_,
      time_bijective (hC α) hh, achronal_cosh (hC α) hh, hstress, fun l => ?_, ?_, hval, ?_⟩
    · funext i
      fin_cases i <;> simp [gamC]
    · show Real.arsinh (hC α * (∫ s in (0:ℝ)..t, Real.cosh (hC α * s))) / hC α = t
      rw [integral_cosh (hC α) hh, h_mul_div _ _ hh, Real.arsinh_sinh]
      field_simp
    · rw [hstress l]
      exact (along_ric_curve ha hpos hτ hξ l).trans (rkk_cosh_curve (hC α) hh l)
    · rw [hfun]
      exact integrable_kernel (hC α) hh
    · rw [hval]
      nlinarith [Real.pi_pos]
  refine ⟨main, fun H => ?_⟩
  obtain ⟨h0, ha, hpos, hE, -, -, -, hgeo, hnull, -, -, hach, -, -, hint, -, hneg⟩ := main 1 one_pos
  exact absurd (H 1 (2 * 1) _ _ _ one_pos (by norm_num) h0.le ha hpos hE hgeo hnull hach hint)
    (not_le.mpr hneg)

/-! ### Master Conjecture: proofs -/

lemma contDiff_lift {F : ℝ → ℝ} (hF : ContDiff ℝ ∞ F) : ContDiff ℝ ∞ (lift F) :=
  hF.comp ((contDiff_pi (𝕜 := ℝ) (Φ := fun x : Pt => x)).1 contDiff_id 0)

lemma contDiff_coord (k : Fin 4) : ContDiff ℝ ∞ (fun y : Pt => y k) :=
  (contDiff_pi (𝕜 := ℝ) (Φ := fun x : Pt => x)).1 contDiff_id k

lemma pd_time (F : ℝ → ℝ) (μ : Fin 4) (x : Pt) :
    pd μ (fun y => F (y 0)) x = if μ = 0 then deriv F (x 0) else 0 := by
  have h := congrFun (pd_lift F μ) x
  simp only [lift] at h
  refine Eq.trans h ?_
  split_ifs <;> rfl

lemma pd_coord (k μ : Fin 4) (x : Pt) :
    pd μ (fun y : Pt => y k) x = if μ = k then 1 else 0 := by
  unfold pd
  split_ifs with h
  · subst h; simp
  · have : ∀ s, Function.update x μ s k = x k := fun s => Function.update_of_ne (Ne.symm h) _ _
    simp [this]

/-- Diagonal tensor field depending on time only: `S_00 = ρ`, `S_ii = P`. -/
def diagS (ρ P : ℝ → ℝ) : Stress :=
  fun y i j => if i = j then (if i = 0 then ρ (y 0) else P (y 0)) else 0

lemma diagS_eq (ρ P : ℝ → ℝ) (i j : Fin 4) :
    (fun y => diagS ρ P y i j) =
      lift (fun t => if i = j then (if i = 0 then ρ t else P t) else 0) := rfl

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

lemma isSpacetime_frw : IsSpacetime (frw a) where
  smooth := fun i j => by
    rw [frw_eq]
    apply contDiff_lift
    unfold gF
    by_cases hij : i = j
    · by_cases hi : i = 0
      · simp only [hij.symm, hi, ite_true]; exact contDiff_const
      · simp only [hij.symm, hi, ite_true, ite_false]; exact ha.pow 2
    · simp only [hij, ite_false]; exact contDiff_const
  lorentz := fun x => ⟨Matrix.diagonal ![1, (a (x 0))⁻¹, (a (x 0))⁻¹, (a (x 0))⁻¹], by
    have h : a (x 0) ≠ 0 := (hpos _).ne'
    rw [Matrix.diagonal_transpose, frw, Matrix.diagonal_mul_diagonal, Matrix.diagonal_mul_diagonal]
    congr 1
    funext i
    fin_cases i <;> simp <;> field_simp⟩
  time := fun x => by
    rw [frw_inv a hpos]
    simp

lemma divS_diag (ρ P : ℝ → ℝ) (x : Pt) (b : Fin 4) :
    divS (frw a) (diagS ρ P) x b =
      if b = 0 then -(deriv ρ (x 0) + 3 * hub a (x 0) * (ρ (x 0) + P (x 0) / a (x 0) ^ 2))
      else 0 := by
  have h : a (x 0) ≠ 0 := (hpos _).ne'
  simp only [divS, diagS_eq, pd_lift, gam_frw_apply ha hpos, frw_inv a hpos, lift]
  fin_cases b <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, GamF, diagS] <;> field_simp <;> ring

lemma isStressTensor_diag {ρ P : ℝ → ℝ} (hρ : ContDiff ℝ ∞ ρ) (hP : ContDiff ℝ ∞ P)
    (hc : ∀ t, deriv ρ t + 3 * hub a t * (ρ t + P t / a t ^ 2) = 0) :
    IsStressTensor (frw a) (diagS ρ P) where
  smooth := fun i j => by
    rw [diagS_eq]
    apply contDiff_lift
    by_cases hij : i = j
    · by_cases hi : i = 0
      · simp only [hij.symm, hi, ite_true]; exact hρ
      · simp only [hij.symm, hi, ite_true, ite_false]; exact hP
    · simp only [hij, ite_false]; exact contDiff_const
  symm := fun x i j => by
    unfold diagS
    by_cases hij : i = j
    · subst hij; rfl
    · simp [hij, Ne.symm hij]
  conserved := fun x b => by
    rw [divS_diag ha hpos, hc]
    simp

lemma ein_eq_diag : Ein (frw a) =
    diagS (fun t => 3 * hub a t ^ 2)
      (fun t => -(2 * deriv (hub a) t + 3 * hub a t ^ 2) * a t ^ 2) := by
  funext y i j
  rw [ein_frw ha hpos]
  rfl

/-- Contracted Bianchi identity for flat FRW: the Einstein tensor is a stress tensor. -/
lemma isStressTensor_ein : IsStressTensor (frw a) (Ein (frw a)) := by
  rw [ein_eq_diag ha hpos]
  have hH := hub_contDiff ha hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub a)) := (contDiff_infty_iff_deriv.1 hH).2
  refine isStressTensor_diag ha hpos (contDiff_const.mul (hH.pow 2))
    (((contDiff_const.mul hH1).add (contDiff_const.mul (hH.pow 2))).neg.mul (ha.pow 2)) ?_
  intro t
  have hne : a t ≠ 0 := (hpos t).ne'
  have h : HasDerivAt (fun t => 3 * hub a t ^ 2) (6 * hub a t * deriv (hub a) t) t :=
    (((hasDerivAt_hub ha hpos t).pow 2).const_mul 3).congr_deriv (by ring)
  rw [h.deriv]
  field_simp
  ring

lemma trad_eq_diag (ρr : ℝ) : Trad ρr a =
    diagS (fun t => ρr / a t ^ 4) (fun t => ρr / (3 * a t ^ 4) * a t ^ 2) := by
  funext y i j
  rw [Trad_frw hpos]
  rfl

/-- The radiation fluid is conserved in flat FRW. -/
lemma isStressTensor_Trad (ρr : ℝ) : IsStressTensor (frw a) (Trad ρr a) := by
  rw [trad_eq_diag ha hpos]
  have h4 : ∀ t, a t ^ 4 ≠ 0 := fun t => pow_ne_zero 4 (hpos t).ne'
  refine isStressTensor_diag ha hpos (contDiff_const.div (ha.pow 4) h4)
    ((contDiff_const.div (contDiff_const.mul (ha.pow 4))
      (fun t => mul_ne_zero three_ne_zero (h4 t))).mul (ha.pow 2)) ?_
  intro t
  have hne : a t ≠ 0 := (hpos t).ne'
  have h : HasDerivAt (fun t => ρr / a t ^ 4) (-4 * ρr * hub a t / a t ^ 4) t := by
    have := (((hasDerivAt_a ha hpos t).pow 4).inv (h4 t)).const_mul ρr
    simp only [div_eq_mul_inv]
    refine this.congr_deriv ?_
    simp only [Pi.pow_apply]
    push_cast
    field_simp <;> ring
  rw [h.deriv]
  field_simp
  ring

omit ha in
lemma nec_Trad {ρr : ℝ} (hρ : 0 ≤ ρr) : NEC (frw a) (Trad ρr a) := by
  intro x v _
  have h : 0 < a (x 0) := hpos _
  have e : (∑ i, ∑ j, Trad ρr a x i j * v i * v j) = ρr / a (x 0) ^ 4 * v 0 ^ 2 +
      ρr / (3 * a (x 0) ^ 4) * a (x 0) ^ 2 * (v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2) := by
    simp only [Trad_frw hpos]
    simp [Fin.sum_univ_four]
    ring
  rw [e]
  positivity

/-- Flat FRW is conformally flat (conformal time `η = ∫ dt/a`). -/
lemma confFlat_frw : ConfFlat (frw a) := by
  have hc : Continuous (fun s => 1 / a s) :=
    continuous_const.div ha.continuous (fun t => (hpos t).ne')
  have hη : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, 1 / a s) (1 / a t) t :=
    fun t => (hc.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hηs : ContDiff ℝ ∞ (fun t => ∫ s in (0:ℝ)..t, 1 / a s) := by
    refine contDiff_infty_iff_deriv.2 ⟨fun t => (hη t).differentiableAt, ?_⟩
    rw [show deriv (fun t => ∫ s in (0:ℝ)..t, 1 / a s) = fun t => 1 / a t from
      funext fun t => (hη t).deriv]
    exact contDiff_const.div ha (fun t => (hpos t).ne')
  refine ⟨lift a, fun x => ![∫ s in (0:ℝ)..(x 0), 1 / a s, x 1, x 2, x 3], fun x => hpos _,
    contDiff_lift ha, ?_, ?_⟩
  · intro b
    fin_cases b
    · exact contDiff_lift hηs
    · exact contDiff_coord 1
    · exact contDiff_coord 2
    · exact contDiff_coord 3
  · intro x i j
    have hne : a (x 0) ≠ 0 := (hpos _).ne'
    have p0 : ∀ μ : Fin 4, pd μ (fun y : Pt => ∫ s in (0:ℝ)..(y 0), 1 / a s) x =
        if μ = 0 then 1 / a (x 0) else 0 := fun μ => by
      rw [pd_time (fun t => ∫ s in (0:ℝ)..t, 1 / a s) μ x, (hη (x 0)).deriv]
    simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, p0, pd_coord, frw_apply, lift]
    fin_cases i <;> fin_cases j <;> simp [gF, Matrix.diagonal_apply, pd_coord, p0] <;> field_simp

/-- Every flat FRW solution of the semiclassical equation with radiation `ρr ≥ 0` is a member of the
anomaly model. -/
lemma stress_mem_anom {α β ρr : ℝ} (hρ : 0 ≤ ρr) (hE : SemiclassicalEq α β ρr a) :
    stress α β ρr a ∈ T_anom α β (frw a) := by
  have hS : stress α β ρr a = Ein (frw a) := by
    funext x i j
    exact (hE x i j).symm
  refine ⟨confFlat_frw ha hpos, ?_, Trad ρr a,
    ⟨isStressTensor_Trad ha hpos ρr, nec_Trad hpos hρ⟩, fun x i j => rfl⟩
  rw [hS]
  exact isStressTensor_ein ha hpos

end

/-- Achronality of the rays `x = η(t)` in a flat FRW chart with globally Lipschitz conformal time. -/
lemma achronal_conf {a η : ℝ → ℝ} {K : NNReal} (hpos : ∀ t, 0 < a t)
    (hη : ∀ t, HasDerivAt η (1 / a t) t) (hL : LipschitzWith K η)
    {τ ξ : ℝ → ℝ} (hξ : ∀ l, ξ l = η (τ l)) :
    Achronal (frw a) (fun l => ![τ l, ξ l, 0, 0]) := by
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
    have e : (∑ i, ∑ j, frw a (c s) i j * vel c s i * vel c s j)
        = -(vel c s 0 ^ 2) + a (c s 0) ^ 2 *
          (vel c s 1 ^ 2 + vel c s 2 ^ 2 + vel c s 3 ^ 2) := by
      simp [frw_apply, gF, Fin.sum_univ_four]
      ring
    rw [e] at hm
    have hv0' : 0 < deriv (fun s => c s 0) s := hv0
    have hm' : -(deriv (fun s => c s 0) s ^ 2) + a (c s 0) ^ 2 *
          (deriv (fun s => c s 1) s ^ 2 + vel c s 2 ^ 2 + vel c s 3 ^ 2) < 0 := hm
    have key : a (c s 0) * deriv (fun s => c s 1) s < deriv (fun s => c s 0) s := by
      by_contra hge
      have hge := not_lt.mp hge
      have h2 : deriv (fun s => c s 0) s ^ 2
          ≤ (a (c s 0) * deriv (fun s => c s 1) s) ^ 2 :=
        pow_le_pow_left₀ hv0'.le hge 2
      nlinarith [mul_nonneg (sq_nonneg (a (c s 0))) (sq_nonneg (vel c s 2)),
        mul_nonneg (sq_nonneg (a (c s 0))) (sq_nonneg (vel c s 3))]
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


lemma MC_clNEC : MC T_clNEC A_true := by
  intro g S Γ _ hS _ _ _ hnull _ _
  exact integral_nonneg fun l => hS.2 (Γ l) (vel Γ l) (hnull l).2

/-! ## M2 classification: proofs
### A. The classical part `Ein − TQ` on flat FRW -/

/-- `ρ + p` of the classical part `Ein − TQ` on flat FRW. -/
def Nfun (α β : ℝ) (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * deriv (hub a) t + 4 * β * hub a t ^ 2 * deriv (hub a) t
    + α * (12 * deriv (hub a) t ^ 2 + 6 * hub a t * deriv (deriv (hub a)) t
      + 2 * deriv (deriv (deriv (hub a))) t)

/-- Energy density of the classical part on flat FRW. -/
def rhoCl (α β : ℝ) (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  3 * hub a t ^ 2 - rhoQ α β (hub a t) (deriv (hub a) t) (deriv (deriv (hub a)) t)

/-- Spatial component `S_ii = p a²` of the classical part on flat FRW. -/
def PCl (α β : ℝ) (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  (-(2 * deriv (hub a) t + 3 * hub a t ^ 2)
    - pQ α β (hub a t) (deriv (hub a) t) (deriv (deriv (hub a)) t)
        (deriv (deriv (deriv (hub a))) t)) * a t ^ 2

/-- The classical part of the on-shell stress tensor. -/
def SclF (α β : ℝ) (a : ℝ → ℝ) : Stress :=
  fun x i j => Ein (frw a) x i j - TQ α β (frw a) x i j

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

lemma SclF_eq (α β : ℝ) : SclF α β a = diagS (rhoCl α β a) (PCl α β a) := by
  funext y i j
  simp only [SclF, ein_frw ha hpos, TQ_frw ha hpos, diagS, rhoCl, PCl]
  split_ifs <;> ring

omit ha in
lemma rhoCl_add (α β : ℝ) (t : ℝ) : rhoCl α β a t + PCl α β a t / a t ^ 2 = Nfun α β a t := by
  have h : a t ≠ 0 := (hpos t).ne'
  simp only [rhoCl, PCl, Nfun, rhoQ, pQ]
  field_simp
  ring

lemma isStressTensor_SclF (α β : ℝ) : IsStressTensor (frw a) (SclF α β a) := by
  rw [SclF_eq ha hpos]
  have hH := hub_contDiff ha hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub a)) := (contDiff_infty_iff_deriv.1 hH).2
  have hH2 : ContDiff ℝ ∞ (deriv (deriv (hub a))) := (contDiff_infty_iff_deriv.1 hH1).2
  have hH3 : ContDiff ℝ ∞ (deriv (deriv (deriv (hub a)))) := (contDiff_infty_iff_deriv.1 hH2).2
  refine isStressTensor_diag ha hpos ?_ ?_ ?_
  · unfold rhoCl rhoQ
    fun_prop
  · unfold PCl pQ
    fun_prop
  · intro t
    have hne : a t ≠ 0 := (hpos t).ne'
    have h0 := hasDerivAt_hub ha hpos t
    have h1 := hasDerivAt_hub1 ha hpos t
    have h2 := hasDerivAt_hub2 ha hpos t
    have e1 : HasDerivAt (fun t => 3 * hub a t ^ 2) (6 * hub a t * deriv (hub a) t) t :=
      ((h0.pow 2).const_mul 3).congr_deriv (by ring)
    have e2 : HasDerivAt (fun t => 3 * β * hub a t ^ 4)
        (12 * β * hub a t ^ 3 * deriv (hub a) t) t :=
      ((h0.pow 4).const_mul (3 * β)).congr_deriv (by ring)
    have e3 : HasDerivAt (fun t => 18 * (hub a t ^ 2 * deriv (hub a) t))
        (36 * hub a t * deriv (hub a) t ^ 2 + 18 * hub a t ^ 2 * deriv (deriv (hub a)) t) t :=
      (((h0.pow 2).mul h1).const_mul 18).congr_deriv (by simp only [Pi.pow_apply]; ring)
    have e4 : HasDerivAt (fun t => 6 * (hub a t * deriv (deriv (hub a)) t))
        (6 * deriv (hub a) t * deriv (deriv (hub a)) t
          + 6 * hub a t * deriv (deriv (deriv (hub a))) t) t :=
      ((h0.mul h2).const_mul 6).congr_deriv (by ring)
    have e5 : HasDerivAt (fun t => 3 * deriv (hub a) t ^ 2)
        (6 * deriv (hub a) t * deriv (deriv (hub a)) t) t :=
      ((h1.pow 2).const_mul 3).congr_deriv (by ring)
    have hd : HasDerivAt (fun t => 3 * hub a t ^ 2 - (3 * β * hub a t ^ 4 +
          α * (18 * (hub a t ^ 2 * deriv (hub a) t) + 6 * (hub a t * deriv (deriv (hub a)) t)
            - 3 * deriv (hub a) t ^ 2)))
        (6 * hub a t * deriv (hub a) t - (12 * β * hub a t ^ 3 * deriv (hub a) t +
          α * (36 * hub a t * deriv (hub a) t ^ 2 + 18 * hub a t ^ 2 * deriv (deriv (hub a)) t
            + 6 * hub a t * deriv (deriv (deriv (hub a))) t))) t :=
      (e1.sub (e2.add (((e3.add e4).sub e5).const_mul α))).congr_deriv (by ring)
    have hf : rhoCl α β a = fun t => 3 * hub a t ^ 2 - (3 * β * hub a t ^ 4 +
          α * (18 * (hub a t ^ 2 * deriv (hub a) t) + 6 * (hub a t * deriv (deriv (hub a)) t)
            - 3 * deriv (hub a) t ^ 2)) := by
      funext s
      simp only [rhoCl, rhoQ]
      ring
    rw [hf, hd.deriv]
    simp only [PCl, pQ]
    field_simp
    ring

omit ha in
lemma wec_diag {ρ P : ℝ → ℝ} (h0 : ∀ t, 0 ≤ ρ t) (h1 : ∀ t, 0 ≤ ρ t + P t / a t ^ 2) :
    WEC (frw a) (diagS ρ P) := by
  intro x v hv
  have ha0 : a (x 0) ≠ 0 := (hpos (x 0)).ne'
  have e1 : (∑ i, ∑ j, frw a x i j * v i * v j)
      = -(v 0 ^ 2) + a (x 0) ^ 2 * (v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2) := by
    simp [frw_apply, gF, Fin.sum_univ_four]
    ring
  have e2 : (∑ i, ∑ j, diagS ρ P x i j * v i * v j)
      = ρ (x 0) * (v 0 ^ 2 - a (x 0) ^ 2 * (v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2))
        + (ρ (x 0) + P (x 0) / a (x 0) ^ 2) * (a (x 0) ^ 2 * (v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2)) := by
    simp [diagS, Fin.sum_univ_four]
    field_simp
    ring
  rw [e1] at hv
  rw [e2]
  have hs : 0 ≤ a (x 0) ^ 2 * (v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2) := by positivity
  exact add_nonneg (mul_nonneg (h0 _) (by linarith)) (mul_nonneg (h1 _) hs)

omit ha in
lemma nec_diag {ρ P : ℝ → ℝ} (h1 : ∀ t, 0 ≤ ρ t + P t / a t ^ 2) :
    NEC (frw a) (diagS ρ P) := by
  intro x v hv
  have ha0 : a (x 0) ≠ 0 := (hpos (x 0)).ne'
  have e1 : (∑ i, ∑ j, frw a x i j * v i * v j)
      = -(v 0 ^ 2) + a (x 0) ^ 2 * (v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2) := by
    simp [frw_apply, gF, Fin.sum_univ_four]
    ring
  have e2 : (∑ i, ∑ j, diagS ρ P x i j * v i * v j)
      = ρ (x 0) * (v 0 ^ 2 - a (x 0) ^ 2 * (v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2))
        + (ρ (x 0) + P (x 0) / a (x 0) ^ 2) * (a (x 0) ^ 2 * (v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2)) := by
    simp [diagS, Fin.sum_univ_four]
    field_simp
    ring
  rw [e1] at hv
  rw [e2]
  have hs : 0 ≤ a (x 0) ^ 2 * (v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2) := by positivity
  have hz : v 0 ^ 2 - a (x 0) ^ 2 * (v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2) = 0 := by linarith
  rw [hz, mul_zero, zero_add]
  exact mul_nonneg (h1 _) hs

lemma ein_mem_anom {α β : ℝ} (hN : ∀ t, 0 ≤ Nfun α β a t) :
    Ein (frw a) ∈ T_anom α β (frw a) := by
  refine ⟨confFlat_frw ha hpos, isStressTensor_ein ha hpos, SclF α β a,
    ⟨isStressTensor_SclF ha hpos α β, ?_⟩, fun x i j => by simp [SclF]⟩
  rw [SclF_eq ha hpos]
  exact nec_diag hpos (fun t => by rw [rhoCl_add hpos]; exact hN t)

lemma ein_mem_anomW {α β : ℝ} (hN : ∀ t, 0 ≤ Nfun α β a t) (hρ : ∀ t, 0 ≤ rhoCl α β a t) :
    Ein (frw a) ∈ T_anomW α β (frw a) := by
  refine ⟨confFlat_frw ha hpos, isStressTensor_ein ha hpos, SclF α β a,
    ⟨isStressTensor_SclF ha hpos α β, ?_⟩, fun x i j => by simp [SclF]⟩
  rw [SclF_eq ha hpos]
  exact wec_diag hpos hρ (fun t => by rw [rhoCl_add hpos]; exact hN t)

end

/-! ### B. Null rays of a chart with `a ≥ 1`: affine parameter and the ANEC integral -/

lemma exists_tau {a : ℝ → ℝ} (hc : Continuous a) (h1 : ∀ t, 1 ≤ a t) :
    ∃ τ : ℝ → ℝ, (∀ l, HasDerivAt τ (1 / a (τ l)) l) ∧ Tendsto τ atTop atTop ∧
      Tendsto τ atBot atBot := by
  have hL : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, a s) (a t) t :=
    fun t => (hc.integral_hasStrictDerivAt 0 t).hasDerivAt
  set L : ℝ → ℝ := fun t => ∫ s in (0:ℝ)..t, a s with hLdef
  have hmono : StrictMono L :=
    strictMono_of_deriv_pos (fun t => by rw [(hL t).deriv]; linarith [h1 t])
  have hd : ∀ t, HasDerivAt (fun t => L t - t) (a t - 1) t :=
    fun t => (hL t).sub (hasDerivAt_id' t)
  have hsub : Monotone (fun t => L t - t) :=
    monotone_of_deriv_nonneg (fun t => (hd t).differentiableAt)
      (fun t => by rw [(hd t).deriv]; linarith [h1 t])
  have hL0 : L 0 = 0 := by simp [hLdef]
  have hge : ∀ t, 0 ≤ t → t ≤ L t := fun t ht => by
    have := hsub ht
    simp only [hL0] at this
    linarith
  have hle : ∀ t, t ≤ 0 → L t ≤ t := fun t ht => by
    have := hsub ht
    simp only [hL0] at this
    linarith
  have htop : Tendsto L atTop atTop :=
    tendsto_atTop_mono' atTop ((eventually_ge_atTop 0).mono hge) tendsto_id
  have hbot : Tendsto L atBot atBot :=
    tendsto_atBot_mono' atBot ((eventually_le_atBot 0).mono hle) tendsto_id
  have hcont : Continuous L := continuous_iff_continuousAt.2 fun t => (hL t).continuousAt
  have hsurj : Function.Surjective L := hcont.surjective htop hbot
  let e : ℝ ≃o ℝ := hmono.orderIsoOfSurjective L hsurj
  have he : ∀ l, L (e.symm l) = l := fun l => e.apply_symm_apply l
  refine ⟨e.symm, fun l => ?_, e.symm.tendsto_atTop, e.symm.tendsto_atBot⟩
  have hne : a (e.symm l) ≠ 0 := (lt_of_lt_of_le one_pos (h1 _)).ne'
  have := HasDerivAt.of_local_left_inverse (e.symm.continuous.continuousAt) (hL (e.symm l)) hne
    (Filter.Eventually.of_forall he)
  simpa [one_div] using this

lemma anec_neg_of_profile {a q Hf τ : ℝ → ℝ} {C : ℝ} (hac : Continuous a) (h1 : ∀ t, 1 ≤ a t)
    (hq : Continuous q) (hq0 : ∀ t, 0 < q t) (hH : ∀ t, HasDerivAt Hf (q t) t)
    (hB : ∀ t, |Hf t| ≤ C)
    (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l) (htop : Tendsto τ atTop atTop)
    (hbot : Tendsto τ atBot atBot) :
    Integrable (fun l => -2 * q (τ l) / a (τ l) ^ 2) ∧
      (∫ l, -2 * q (τ l) / a (τ l) ^ 2) < 0 := by
  have ha0 : ∀ t, 0 < a t := fun t => lt_of_lt_of_le one_pos (h1 t)
  have hφc : Continuous (fun s => -2 * q s / a s) :=
    (continuous_const.mul hq).div hac (fun t => (ha0 t).ne')
  have hΦ : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, -2 * q s / a s) (-2 * q t / a t) t :=
    fun t => (hφc.integral_hasStrictDerivAt 0 t).hasDerivAt
  set Φ : ℝ → ℝ := fun t => ∫ s in (0:ℝ)..t, -2 * q s / a s with hΦdef
  have hΦ0 : Φ 0 = 0 := by simp [hΦdef]
  have hneg : ∀ t, -2 * q t / a t < 0 := fun t =>
    div_neg_of_neg_of_pos (by linarith [hq0 t]) (ha0 t)
  have hΦanti : StrictAnti Φ :=
    strictAnti_of_deriv_neg (fun t => by rw [(hΦ t).deriv]; exact hneg t)
  have hdΨ : ∀ t, HasDerivAt (fun t => Φ t + 2 * Hf t) (-2 * q t / a t + 2 * q t) t :=
    fun t => (hΦ t).add ((hH t).const_mul 2)
  have hΨ : Monotone (fun t => Φ t + 2 * Hf t) :=
    monotone_of_deriv_nonneg (fun t => (hdΨ t).differentiableAt) (fun t => by
      rw [(hdΨ t).deriv]
      have h2 : q t / a t ≤ q t := div_le_self (hq0 t).le (h1 t)
      have e : -2 * q t / a t = -2 * (q t / a t) := by ring
      rw [e]
      linarith)
  have hC : ∀ t, -C ≤ Hf t ∧ Hf t ≤ C := fun t => abs_le.mp (hB t)
  have hC0 : 0 ≤ C := le_trans (abs_nonneg _) (hB 0)
  have hlow : ∀ t, -4 * C ≤ Φ t := by
    intro t
    rcases le_total 0 t with ht | ht
    · have := hΨ ht
      simp only [hΦ0] at this
      linarith [(hC 0).1, (hC t).2]
    · have := hΦanti.antitone ht
      linarith
  have hup : ∀ t, Φ t ≤ 4 * C := by
    intro t
    rcases le_total 0 t with ht | ht
    · have := hΦanti.antitone ht
      linarith
    · have := hΨ ht
      simp only [hΦ0] at this
      linarith [(hC 0).2, (hC t).1]
  have hbb : BddBelow (Set.range Φ) := ⟨-4 * C, by rintro _ ⟨t, rfl⟩; exact hlow t⟩
  have hba : BddAbove (Set.range Φ) := ⟨4 * C, by rintro _ ⟨t, rfl⟩; exact hup t⟩
  have hT : Tendsto Φ atTop (𝓝 (⨅ t, Φ t)) := tendsto_atTop_ciInf hΦanti.antitone hbb
  have hBt : Tendsto Φ atBot (𝓝 (⨆ t, Φ t)) := tendsto_atBot_ciSup hΦanti.antitone hba
  have hF : ∀ l, HasDerivAt (fun l => Φ (τ l)) (-2 * q (τ l) / a (τ l) ^ 2) l := fun l => by
    have := (hΦ (τ l)).comp l (hτ l)
    refine this.congr_deriv ?_
    have := (ha0 (τ l)).ne'
    field_simp
  have hFtop : Tendsto (fun l => Φ (τ l)) atTop (𝓝 (⨅ t, Φ t)) := hT.comp htop
  have hFbot : Tendsto (fun l => Φ (τ l)) atBot (𝓝 (⨆ t, Φ t)) := hBt.comp hbot
  have hnp : ∀ l, -2 * q (τ l) / a (τ l) ^ 2 ≤ 0 := fun l =>
    (div_neg_of_neg_of_pos (by linarith [hq0 (τ l)]) (by have := ha0 (τ l); positivity)).le
  have hI1 : IntegrableOn (fun l => -2 * q (τ l) / a (τ l) ^ 2) (Set.Ioi 0) :=
    integrableOn_Ioi_deriv_of_nonpos (hF 0).continuousAt.continuousWithinAt
      (fun x _ => hF x) (fun x _ => hnp x) hFtop
  have hG : ∀ l, HasDerivAt (fun l => -Φ (τ (-l))) (-2 * q (τ (-l)) / a (τ (-l)) ^ 2) l :=
    fun l => by
      have := ((hF (-l)).comp l (hasDerivAt_neg l)).neg
      refine this.congr_deriv ?_
      ring
  have hGtop : Tendsto (fun l => -Φ (τ (-l))) atTop (𝓝 (-(⨆ t, Φ t))) :=
    (hFbot.comp tendsto_neg_atTop_atBot).neg
  have hI2 : IntegrableOn (fun l => -2 * q (τ (-l)) / a (τ (-l)) ^ 2) (Set.Ioi 0) :=
    integrableOn_Ioi_deriv_of_nonpos (hG 0).continuousAt.continuousWithinAt
      (fun x _ => hG x) (fun x _ => hnp (-x)) hGtop
  have hI3 : IntegrableOn (fun l => -2 * q (τ l) / a (τ l) ^ 2) (Set.Iio 0) := by
    have := hI2.comp_neg
    simpa using this
  have hI4 : IntegrableOn (fun l => -2 * q (τ l) / a (τ l) ^ 2) (Set.Ici 0) :=
    hI1.congr_set_ae Ioi_ae_eq_Ici.symm
  have hint : Integrable (fun l => -2 * q (τ l) / a (τ l) ^ 2) := by
    have := hI3.union hI4
    rwa [Set.Iio_union_Ici, integrableOn_univ] at this
  refine ⟨hint, ?_⟩
  rw [integral_of_hasDerivAt_of_tendsto hF hint hFbot hFtop]
  have h1' : (⨅ t, Φ t) ≤ Φ 1 := ciInf_le hbb 1
  have h2' : Φ 0 ≤ ⨆ t, Φ t := le_ciSup hba 0
  have := hΦanti zero_lt_one
  linarith

/-- A flat FRW chart with `a ≥ 1`, `Ḣ > 0` and bounded `H` whose Einstein tensor is admitted by the
matter law `T` refutes `MC[T, A_true]`. -/
lemma frw_counter {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (h1 : ∀ t, 1 ≤ a t) {C : ℝ}
    (hq0 : ∀ t, 0 < deriv (hub a) t) (hB : ∀ t, |hub a t| ≤ C) (T : MatterLaw)
    (hmem : Ein (frw a) ∈ T (frw a)) : ¬ MC T A_true := by
  have hpos : ∀ t, 0 < a t := fun t => lt_of_lt_of_le one_pos (h1 t)
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau ha.continuous h1
  have hηc : Continuous (fun s => 1 / a s) :=
    continuous_const.div ha.continuous (fun t => (hpos t).ne')
  have hη : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, 1 / a s) (1 / a t) t :=
    fun t => (hηc.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hξ : ∀ l, HasDerivAt (fun l => ∫ s in (0:ℝ)..(τ l), 1 / a s) (1 / a (τ l) ^ 2) l :=
    fun l => ((hη (τ l)).comp l (hτ l)).congr_deriv (by
      have := (hpos (τ l)).ne'
      field_simp)
  have hLip : LipschitzWith 1 (fun t => ∫ s in (0:ℝ)..t, 1 / a s) := by
    refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hη t).differentiableAt) (fun t => ?_)
    rw [(hη t).deriv, ← NNReal.coe_le_coe, coe_nnnorm, Real.norm_eq_abs,
      abs_of_pos (by have := hpos t; positivity), NNReal.coe_one, div_le_one (hpos t)]
    exact h1 t
  have hach := achronal_conf (a := a) (η := fun t => ∫ s in (0:ℝ)..t, 1 / a s) (K := 1) hpos hη
    hLip (τ := τ) (ξ := fun l => ∫ s in (0:ℝ)..(τ l), 1 / a s) (fun l => rfl)
  have hal : along (Ein (frw a)) (fun l => ![τ l, (∫ s in (0:ℝ)..(τ l), 1 / a s), 0, 0])
      = fun l => -2 * deriv (hub a) (τ l) / a (τ l) ^ 2 := by
    funext l
    rw [along_curve hτ hξ]
    exact ((frw_tensor_reduction a ha hpos).2.2.2.2 _).2.2.2
  obtain ⟨hint, hneg⟩ := anec_neg_of_profile ha.continuous h1
    ((contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2).continuous hq0
    (fun t => hasDerivAt_hub ha hpos t) hB hτ htop hbot
  intro hMC
  have := hMC (frw a) (Ein (frw a)) _ (isSpacetime_frw ha hpos) hmem (fun x i j => rfl) trivial
    (geodesic_curve ha hpos hτ hξ) (null_curve ha hpos hτ hξ) hach (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

/-! ### C. The profile `cosh(m t)^(h/m)` and the flat FRW witnesses -/

/-- `aP h m t = cosh(m t)^(h/m)`. -/
def aP (h m : ℝ) : ℝ → ℝ := fun t => Real.exp (h / m * Real.log (Real.cosh (m * t)))

lemma aP_contDiff (h m : ℝ) : ContDiff ℝ ∞ (aP h m) :=
  Real.contDiff_exp.comp (contDiff_const.mul
    ((contDiff_cosh_mul m).log (fun t => (Real.cosh_pos _).ne')))

lemma aP_ge {h m : ℝ} (hh : 0 ≤ h) (hm : 0 < m) (t : ℝ) : 1 ≤ aP h m t :=
  Real.one_le_exp (mul_nonneg (div_nonneg hh hm.le) (Real.log_nonneg (Real.one_le_cosh _)))

lemma hub_aP (h : ℝ) {m : ℝ} (hm : m ≠ 0) : hub (aP h m) = fun t => h * Th m t := by
  funext t
  have hc : Real.cosh (m * t) ≠ 0 := (Real.cosh_pos _).ne'
  have hd : HasDerivAt (aP h m) (Real.exp (h / m * Real.log (Real.cosh (m * t))) *
      (h / m * (Real.sinh (m * t) * m / Real.cosh (m * t)))) t :=
    (((hasDerivAt_cosh_mul m t).log hc).const_mul (h / m)).exp
  have he := (Real.exp_pos (h / m * Real.log (Real.cosh (m * t)))).ne'
  simp only [hub, hd.deriv, aP, Th]
  field_simp

lemma d1_aP (h m : ℝ) : deriv (fun t => h * Th m t) = fun t => h * m * (1 - Th m t ^ 2) := by
  funext t
  rw [((hasDerivAt_Th m t).const_mul h).deriv]
  ring

lemma d2_aP (h m : ℝ) : deriv (fun t => h * m * (1 - Th m t ^ 2)) =
    fun t => -2 * h * m ^ 2 * Th m t * (1 - Th m t ^ 2) := by
  funext t
  have key : HasDerivAt (fun t => h * m * (1 - Th m t ^ 2))
      (-2 * h * m ^ 2 * Th m t * (1 - Th m t ^ 2)) t :=
    ((((hasDerivAt_Th m t).pow 2).const_sub 1).const_mul (h * m)).congr_deriv
      (by first | (norm_num; ring) | norm_num | ring)
  exact key.deriv

lemma d3_aP (h m : ℝ) : deriv (fun t => -2 * h * m ^ 2 * Th m t * (1 - Th m t ^ 2)) =
    fun t => -2 * h * m ^ 3 * (1 - Th m t ^ 2) * (1 - 3 * Th m t ^ 2) := by
  funext t
  have hT := hasDerivAt_Th m t
  have key : HasDerivAt (fun t => -2 * h * m ^ 2 * Th m t * (1 - Th m t ^ 2))
      (-2 * h * m ^ 3 * (1 - Th m t ^ 2) * (1 - 3 * Th m t ^ 2)) t :=
    ((hT.const_mul (-2 * h * m ^ 2)).mul ((hT.pow 2).const_sub 1)).congr_deriv
      (by first | (norm_num; ring) | norm_num | ring)
  exact key.deriv

lemma Th_sq_lt (m t : ℝ) : Th m t ^ 2 < 1 := by
  have h1 := one_sub_Th_sq m t
  have h2 : 0 < 1 / Real.cosh (m * t) ^ 2 := by
    have := Real.cosh_pos (m * t)
    positivity
  linarith

lemma Th_abs (m t : ℝ) : |Th m t| ≤ 1 :=
  (sq_le_one_iff_abs_le_one _).mp (Th_sq_lt m t).le

lemma Nfun_aP (α β h : ℝ) {m : ℝ} (hm : m ≠ 0) (t : ℝ) :
    Nfun α β (aP h m) t = h * m * (1 - Th m t ^ 2) *
      ((-2 + 4 * α * m * (3 * h - m)) * (1 - Th m t ^ 2)
        + (-2 + 4 * β * h ^ 2 + 4 * α * m * (2 * m - 3 * h)) * Th m t ^ 2) := by
  simp only [Nfun, hub_aP h hm, d1_aP, d2_aP, d3_aP]
  ring

lemma rhoCl_aP (α β h : ℝ) {m : ℝ} (hm : m ≠ 0) (t : ℝ) :
    rhoCl α β (aP h m) t = 3 * α * h ^ 2 * m ^ 2 * (1 - Th m t ^ 2) ^ 2
      + h ^ 2 * (3 + 6 * α * m * (2 * m - 3 * h)) * (Th m t ^ 2 * (1 - Th m t ^ 2))
      + 3 * h ^ 2 * (1 - β * h ^ 2) * (Th m t ^ 2) ^ 2 := by
  simp only [rhoCl, rhoQ, hub_aP h hm, d1_aP, d2_aP]
  ring

lemma Nfun_aP_nonneg {α β h m : ℝ} (hh : 0 < h) (hm : 0 < m)
    (h0 : 0 ≤ -2 + 4 * α * m * (3 * h - m))
    (h1 : 0 ≤ -2 + 4 * β * h ^ 2 + 4 * α * m * (2 * m - 3 * h)) (t : ℝ) :
    0 ≤ Nfun α β (aP h m) t := by
  rw [Nfun_aP α β h hm.ne']
  have hx := Th_sq_lt m t
  have hx0 := sq_nonneg (Th m t)
  exact mul_nonneg (mul_nonneg (mul_nonneg hh.le hm.le) (by linarith))
    (add_nonneg (mul_nonneg h0 (by linarith)) (mul_nonneg h1 hx0))

lemma deriv_hub_aP_pos {h m : ℝ} (hh : 0 < h) (hm : 0 < m) (t : ℝ) :
    0 < deriv (hub (aP h m)) t := by
  rw [hub_aP h hm.ne', d1_aP]
  have hx := Th_sq_lt m t
  exact mul_pos (mul_pos hh hm) (by linarith)

lemma hub_aP_abs {h m : ℝ} (hh : 0 < h) (hm : 0 < m) (t : ℝ) : |hub (aP h m) t| ≤ h := by
  rw [hub_aP h hm.ne']
  simp only [abs_mul, abs_of_pos hh]
  have := Th_abs m t
  nlinarith

/-- Flat FRW, null-energy law. -/
lemma frw_family_nec {α β h m : ℝ} (hh : 0 < h) (hm : 0 < m)
    (h0 : 0 ≤ -2 + 4 * α * m * (3 * h - m))
    (h1 : 0 ≤ -2 + 4 * β * h ^ 2 + 4 * α * m * (2 * m - 3 * h)) :
    ¬ MC (T_anom α β) A_true :=
  frw_counter (aP_contDiff h m) (aP_ge hh.le hm) (deriv_hub_aP_pos hh hm) (hub_aP_abs hh hm) _
    (ein_mem_anom (aP_contDiff h m) (fun t => lt_of_lt_of_le one_pos (aP_ge hh.le hm t))
      (Nfun_aP_nonneg hh hm h0 h1))

/-- Flat FRW, weak-energy law. -/
lemma frw_family_wec {α β h m : ℝ} (hα : 0 < α) (hh : 0 < h) (hm : 0 < m)
    (h0 : 0 ≤ -2 + 4 * α * m * (3 * h - m))
    (h1 : 0 ≤ -2 + 4 * β * h ^ 2 + 4 * α * m * (2 * m - 3 * h))
    (hr : 3 * h ≤ 2 * m) (hβ : β * h ^ 2 ≤ 1) :
    ¬ MC (T_anomW α β) A_true := by
  refine frw_counter (aP_contDiff h m) (aP_ge hh.le hm) (deriv_hub_aP_pos hh hm)
    (hub_aP_abs hh hm) _
    (ein_mem_anomW (aP_contDiff h m) (fun t => lt_of_lt_of_le one_pos (aP_ge hh.le hm t))
      (Nfun_aP_nonneg hh hm h0 h1) (fun t => ?_))
  rw [rhoCl_aP α β h hm.ne']
  have hx := Th_sq_lt m t
  have hx0 := sq_nonneg (Th m t)
  have c1 : 0 ≤ 3 + 6 * α * m * (2 * m - 3 * h) := by
    have : 0 ≤ α * m * (2 * m - 3 * h) := mul_nonneg (mul_nonneg hα.le hm.le) (by linarith)
    linarith
  have t1 : 0 ≤ 3 * α * h ^ 2 * m ^ 2 * (1 - Th m t ^ 2) ^ 2 := by positivity
  have t2 : 0 ≤ h ^ 2 * (3 + 6 * α * m * (2 * m - 3 * h)) * (Th m t ^ 2 * (1 - Th m t ^ 2)) :=
    mul_nonneg (mul_nonneg (sq_nonneg h) c1) (mul_nonneg hx0 (by linarith))
  have t3 : 0 ≤ 3 * h ^ 2 * (1 - β * h ^ 2) * (Th m t ^ 2) ^ 2 :=
    mul_nonneg (mul_nonneg (by positivity) (by linarith)) (sq_nonneg _)
  linarith

/-- Parameters for `α > 0`, `β + 9α > 0`. -/
lemma params_pos {α β : ℝ} (hα : 0 < α) (hd : 0 < β + 9 * α) :
    ∃ h m : ℝ, 0 < h ∧ 0 < m ∧ 0 ≤ -2 + 4 * α * m * (3 * h - m) ∧
      0 ≤ -2 + 4 * β * h ^ 2 + 4 * α * m * (2 * m - 3 * h) ∧ 3 * h ≤ 2 * m := by
  set d := β + 9 * α with hdd
  set s := d / (18 * α + d) with hs
  have hden : 0 < 18 * α + d := by positivity
  have hs0 : 0 < s := div_pos hd hden
  have hs1 : s < 1 := by rw [hs, div_lt_one hden]; linarith
  have hsd : (18 * α + d) * s = d := by rw [hs]; field_simp
  have hq : 9 * α * s < d / 2 := by nlinarith
  set u := 4 * α * s with hu
  have hu0 : 0 < u := by positivity
  set h := 1 + 1 / u + 1 / d with hh
  have hh1 : 1 ≤ h := by
    have : 0 < 1 / u := by positivity
    have : 0 < 1 / d := by positivity
    linarith
  have hhu : 1 ≤ h * u := by
    have e : h * u = u + 1 + u / d := by rw [hh]; field_simp
    have : 0 < u / d := by positivity
    linarith
  have hhd : 1 ≤ h * d := by
    have e : h * d = d + d / u + 1 := by rw [hh]; field_simp
    have : 0 < d / u := by positivity
    linarith
  have hh0 : 0 < h := by linarith
  have hsq : h ≤ h ^ 2 := by nlinarith
  refine ⟨h, (3 - s) * h, hh0, by nlinarith, ?_, ?_, by nlinarith⟩
  · have e : 4 * α * ((3 - s) * h) * (3 * h - (3 - s) * h) = u * (3 - s) * h ^ 2 := by
      rw [hu]; ring
    rw [e]
    have a1 : 0 ≤ u * h ^ 2 * (1 - s) := mul_nonneg (by positivity) (by linarith)
    have a2 : 0 ≤ 2 * u * (h ^ 2 - h) := mul_nonneg (by positivity) (by linarith)
    have : 2 * u * h ≤ u * (3 - s) * h ^ 2 := by linarith
    nlinarith
  · have e : 4 * β * h ^ 2 + 4 * α * ((3 - s) * h) * (2 * ((3 - s) * h) - 3 * h)
        = 4 * h ^ 2 * (d - 9 * α * s + 2 * α * s ^ 2) := by
      rw [hdd]; ring
    have hQ : d / 2 ≤ d - 9 * α * s + 2 * α * s ^ 2 := by nlinarith [sq_nonneg s]
    have : 2 * (h * d) ≤ 4 * h ^ 2 * (d - 9 * α * s + 2 * α * s ^ 2) := by nlinarith
    linarith

/-- Parameters for `α < 0`, `β + 9α > 0`. -/
lemma params_neg {α β : ℝ} (hα : α < 0) (hd : 0 < β + 9 * α) :
    ∃ h m : ℝ, 0 < h ∧ 0 < m ∧ 0 ≤ -2 + 4 * α * m * (3 * h - m) ∧
      0 ≤ -2 + 4 * β * h ^ 2 + 4 * α * m * (2 * m - 3 * h) := by
  set d := β + 9 * α with hdd
  set s := d / (d - 22 * α) with hs
  have hden : 0 < d - 22 * α := by linarith
  have hs0 : 0 < s := div_pos hd hden
  have hs1 : s < 1 := by rw [hs, div_lt_one hden]; linarith
  have hsd : (d - 22 * α) * s = d := by rw [hs]; field_simp
  have hq : -11 * α * s < d / 2 := by nlinarith
  set u := -4 * α * s with hu
  have hu0 : 0 < u := by
    have : 0 < -α := by linarith
    have : 0 < -α * s := by positivity
    linarith
  set h := 1 + 1 / u + 1 / d with hh
  have hh1 : 1 ≤ h := by
    have : 0 < 1 / u := by positivity
    have : 0 < 1 / d := by positivity
    linarith
  have hhu : 1 ≤ h * u := by
    have e : h * u = u + 1 + u / d := by rw [hh]; field_simp
    have : 0 < u / d := by positivity
    linarith
  have hhd : 1 ≤ h * d := by
    have e : h * d = d + d / u + 1 := by rw [hh]; field_simp
    have : 0 < d / u := by positivity
    linarith
  have hh0 : 0 < h := by linarith
  have hsq : h ≤ h ^ 2 := by nlinarith
  refine ⟨h, (3 + s) * h, hh0, by nlinarith, ?_, ?_⟩
  · have e : 4 * α * ((3 + s) * h) * (3 * h - (3 + s) * h) = u * (3 + s) * h ^ 2 := by
      rw [hu]; ring
    rw [e]
    have a1 : 0 ≤ u * h ^ 2 * (1 + s) := mul_nonneg (by positivity) (by linarith)
    have a2 : 0 ≤ 2 * u * (h ^ 2 - h) := mul_nonneg (by positivity) (by linarith)
    have : 2 * u * h ≤ u * (3 + s) * h ^ 2 := by linarith
    nlinarith
  · have e : 4 * β * h ^ 2 + 4 * α * ((3 + s) * h) * (2 * ((3 + s) * h) - 3 * h)
        = 4 * h ^ 2 * (d + 9 * α * s + 2 * α * s ^ 2) := by
      rw [hdd]; ring
    have hQ : d / 2 ≤ d + 9 * α * s + 2 * α * s ^ 2 := by nlinarith [sq_nonneg s]
    have : 2 * (h * d) ≤ 4 * h ^ 2 * (d + 9 * α * s + 2 * α * s ^ 2) := by nlinarith
    linarith

/-! ### D. The static plane-symmetric metric `diag(-b(x¹)², 1, b², b²)` -/

/-- `g = diag(-b(x¹)², 1, b(x¹)², b(x¹)²)`. -/
def stat (b : ℝ → ℝ) : Metric :=
  fun x => Matrix.diagonal ![-(b (x 1) ^ 2), 1, b (x 1) ^ 2, b (x 1) ^ 2]

/-- Lift of a function of `x¹` to the chart. -/
def lift1 (F : ℝ → ℝ) : Pt → ℝ := fun y => F (y 1)

lemma pd_lift1 (F : ℝ → ℝ) (μ : Fin 4) :
    pd μ (lift1 F) = lift1 (if μ = 1 then deriv F else fun _ => 0) := by
  funext x
  unfold pd lift1
  split_ifs with h
  · subst h; simp
  · have : ∀ s, Function.update x μ s 1 = x 1 := fun s => Function.update_of_ne (Ne.symm h) _ _
    simp [this]

lemma pd_space1 (F : ℝ → ℝ) (μ : Fin 4) (x : Pt) :
    pd μ (fun y => F (y 1)) x = if μ = 1 then deriv F (x 1) else 0 := by
  have h := congrFun (pd_lift1 F μ) x
  simp only [lift1] at h
  refine Eq.trans h ?_
  split_ifs <;> rfl

lemma contDiff_lift1 {F : ℝ → ℝ} (hF : ContDiff ℝ ∞ F) : ContDiff ℝ ∞ (lift1 F) :=
  hF.comp (contDiff_coord 1)

def gS (b : ℝ → ℝ) (s : ℝ) (i j : Fin 4) : ℝ :=
  if i = j then (if i = 0 then -(b s ^ 2) else if i = 1 then 1 else b s ^ 2) else 0

lemma stat_eq (b : ℝ → ℝ) (i j : Fin 4) :
    (fun y => stat b y i j) = lift1 (fun s => gS b s i j) := by
  funext y
  fin_cases i <;> fin_cases j <;> simp [stat, lift1, gS, Matrix.diagonal_apply]

lemma stat_apply (b : ℝ → ℝ) (y : Pt) (i j : Fin 4) : stat b y i j = gS b (y 1) i j :=
  congrFun (stat_eq b i j) y

lemma stat_inv (b : ℝ → ℝ) (hpos : ∀ t, 0 < b t) (x : Pt) :
    (stat b x)⁻¹ =
      Matrix.diagonal ![-(b (x 1) ^ 2)⁻¹, 1, (b (x 1) ^ 2)⁻¹, (b (x 1) ^ 2)⁻¹] := by
  have h : b (x 1) ≠ 0 := (hpos _).ne'
  apply Matrix.inv_eq_right_inv
  rw [stat, Matrix.diagonal_mul_diagonal]
  rw [← Matrix.diagonal_one]
  congr 1
  funext i
  fin_cases i <;> simp [h]

/-- Diagonal tensor field depending on `x¹` only. -/
def diagT (p0 p1 p2 : ℝ → ℝ) : Stress :=
  fun y i j => if i = j then (if i = 0 then p0 (y 1) else if i = 1 then p1 (y 1) else p2 (y 1))
    else 0

lemma diagT_eq (p0 p1 p2 : ℝ → ℝ) (i j : Fin 4) :
    (fun y => diagT p0 p1 p2 y i j) =
      lift1 (fun s => if i = j then (if i = 0 then p0 s else if i = 1 then p1 s else p2 s)
        else 0) := rfl

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma deriv_gS (t : ℝ) (i j : Fin 4) :
    deriv (fun s => gS b s i j) t = if i = j ∧ i ≠ 1 then
      (if i = 0 then -(2 * b t ^ 2 * hub b t) else 2 * b t ^ 2 * hub b t) else 0 := by
  have h2 : HasDerivAt (fun s => b s ^ 2) (2 * b t ^ 2 * hub b t) t :=
    ((hasDerivAt_a hb hpos t).pow 2).congr_deriv (by ring)
  have h3 : HasDerivAt (fun s => -(b s ^ 2)) (-(2 * b t ^ 2 * hub b t)) t := h2.neg
  fin_cases i <;> fin_cases j <;> simp [gS, h2.deriv, h3.deriv]

/-- Christoffel symbols of the static metric as functions of `x¹`. -/
def GamS (b : ℝ → ℝ) (s : ℝ) (i j k : Fin 4) : ℝ :=
  if i = 1 then
    (if j = k ∧ j ≠ 1 then (if j = 0 then b s ^ 2 * hub b s else -(b s ^ 2 * hub b s)) else 0)
  else (if (j = 1 ∧ k = i) ∨ (k = 1 ∧ j = i) then hub b s else 0)

lemma gam_stat (i j k : Fin 4) :
    (fun y => Gam (stat b) y i j k) = lift1 (fun s => GamS b s i j k) := by
  funext y
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp only [Gam, stat_eq, pd_lift1, stat_inv b hpos, lift1]
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, deriv_gS hb hpos, GamS] <;>
    (try field_simp) <;> (try ring)

lemma gam_stat_apply (y : Pt) (i j k : Fin 4) : Gam (stat b) y i j k = GamS b (y 1) i j k :=
  congrFun (gam_stat hb hpos i j k) y

def dGamS (b : ℝ → ℝ) (s : ℝ) (i j k : Fin 4) : ℝ :=
  if i = 1 then
    (if j = k ∧ j ≠ 1 then
      (if j = 0 then b s ^ 2 * (2 * hub b s ^ 2 + deriv (hub b) s)
       else -(b s ^ 2 * (2 * hub b s ^ 2 + deriv (hub b) s))) else 0)
  else (if (j = 1 ∧ k = i) ∨ (k = 1 ∧ j = i) then deriv (hub b) s else 0)

lemma deriv_GamS (i j k : Fin 4) :
    deriv (fun s => GamS b s i j k) = fun t => dGamS b t i j k := by
  funext t
  have h1 : HasDerivAt (fun s => b s ^ 2 * hub b s)
      (b t ^ 2 * (2 * hub b t ^ 2 + deriv (hub b) t)) t :=
    (((hasDerivAt_a hb hpos t).pow 2).mul (hasDerivAt_hub hb hpos t)).congr_deriv
      (by simp only [Pi.pow_apply]; ring)
  have h1n : HasDerivAt (fun s => -(b s ^ 2 * hub b s))
      (-(b t ^ 2 * (2 * hub b t ^ 2 + deriv (hub b) t))) t := h1.neg
  have h2 : deriv (fun s => hub b s) t = deriv (hub b) t := rfl
  have h3 : deriv (fun _ : ℝ => (0 : ℝ)) t = 0 := deriv_const t 0
  unfold GamS dGamS
  split_ifs
  · exact h1.deriv
  · exact h1n.deriv
  · exact h3
  · exact h2
  · exact h3

def RicS (b : ℝ → ℝ) (s : ℝ) (i j : Fin 4) : ℝ :=
  if i = j then
    (if i = 0 then (3 * hub b s ^ 2 + deriv (hub b) s) * b s ^ 2
     else if i = 1 then -3 * (hub b s ^ 2 + deriv (hub b) s)
     else -(3 * hub b s ^ 2 + deriv (hub b) s) * b s ^ 2)
  else 0

lemma ric_stat (y : Pt) (i j : Fin 4) : Ric (stat b) y i j = RicS b (y 1) i j := by
  simp only [Ric, Riem, gam_stat hb hpos, pd_lift1, deriv_GamS hb hpos]
  simp only [gam_stat_apply hb hpos, lift1]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, GamS, dGamS, RicS] <;> ring

def scalS (b : ℝ → ℝ) (s : ℝ) : ℝ := -6 * (deriv (hub b) s + 2 * hub b s ^ 2)

lemma scal_stat : scal (stat b) = lift1 (scalS b) := by
  funext y
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp [scal, ric_stat hb hpos, stat_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, RicS,
    lift1, scalS]
  field_simp
  ring

lemma ein_stat (y : Pt) (i j : Fin 4) :
    Ein (stat b) y i j = if i = j then
      (if i = 0 then -(3 * hub b (y 1) ^ 2 + 2 * deriv (hub b) (y 1)) * b (y 1) ^ 2
       else if i = 1 then 3 * hub b (y 1) ^ 2
       else (3 * hub b (y 1) ^ 2 + 2 * deriv (hub b) (y 1)) * b (y 1) ^ 2)
    else 0 := by
  simp only [Ein, ric_stat hb hpos, scal_stat hb hpos, stat_apply, lift1, scalS]
  fin_cases i <;> fin_cases j <;> simp [RicS, gS] <;> ring

def dscalS (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  -6 * (deriv (deriv (hub b)) s + 4 * hub b s * deriv (hub b) s)

def ddscalS (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  -6 * (deriv (deriv (deriv (hub b))) s + 4 * deriv (hub b) s ^ 2
    + 4 * hub b s * deriv (deriv (hub b)) s)

lemma deriv_scalS : deriv (scalS b) = dscalS b := by
  funext t
  have h : HasDerivAt (fun t => -6 * (deriv (hub b) t + 2 * hub b t ^ 2)) (dscalS b t) t :=
    (((hasDerivAt_hub1 hb hpos t).add (((hasDerivAt_hub hb hpos t).pow 2).const_mul 2)).const_mul
      (-6)).congr_deriv (by simp only [dscalS]; ring)
  exact h.deriv

lemma deriv_dscalS : deriv (dscalS b) = ddscalS b := by
  funext t
  have h : HasDerivAt (fun t => -6 * (deriv (deriv (hub b)) t + 4 * hub b t * deriv (hub b) t))
      (ddscalS b t) t :=
    (((hasDerivAt_hub2 hb hpos t).add ((((hasDerivAt_hub hb hpos t).const_mul 4).mul
      (hasDerivAt_hub1 hb hpos t)))).const_mul (-6)).congr_deriv (by simp only [ddscalS]; ring)
  exact h.deriv

lemma hess_scalS (y : Pt) (i j : Fin 4) :
    hess (stat b) (lift1 (scalS b)) y i j =
      (if i = 1 ∧ j = 1 then ddscalS b (y 1) else 0) - GamS b (y 1) 1 i j * dscalS b (y 1) := by
  simp only [hess, pd_lift1, gam_stat_apply hb hpos, deriv_scalS hb hpos]
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, lift1, deriv_dscalS hb hpos]

lemma box_scalS (y : Pt) :
    box (stat b) (lift1 (scalS b)) y = ddscalS b (y 1) + 3 * hub b (y 1) * dscalS b (y 1) := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp [box, hess_scalS hb hpos, stat_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, GamS]
  field_simp
  ring

lemma H1_stat (y : Pt) (i j : Fin 4) :
    H1 (stat b) y i j = if i = j then
      (if i = 0 then
        -6 * (18 * hub b (y 1) ^ 2 * deriv (hub b) (y 1)
          + 12 * hub b (y 1) * deriv (deriv (hub b)) (y 1) + 9 * deriv (hub b) (y 1) ^ 2
          + 2 * deriv (deriv (deriv (hub b))) (y 1)) * b (y 1) ^ 2
       else if i = 1 then
        18 * (6 * hub b (y 1) ^ 2 * deriv (hub b) (y 1)
          + 2 * hub b (y 1) * deriv (deriv (hub b)) (y 1) - deriv (hub b) (y 1) ^ 2)
       else 6 * (18 * hub b (y 1) ^ 2 * deriv (hub b) (y 1)
          + 12 * hub b (y 1) * deriv (deriv (hub b)) (y 1) + 9 * deriv (hub b) (y 1) ^ 2
          + 2 * deriv (deriv (deriv (hub b))) (y 1)) * b (y 1) ^ 2)
    else 0 := by
  simp only [H1, scal_stat hb hpos, hess_scalS hb hpos, box_scalS hb hpos, ric_stat hb hpos,
    stat_apply, lift1]
  fin_cases i <;> fin_cases j <;> simp [GamS, gS, RicS, scalS, dscalS, ddscalS] <;> ring

lemma ricSq_stat (y : Pt) :
    (∑ c, ∑ d, ∑ e, ∑ f, (stat b y)⁻¹ c e * (stat b y)⁻¹ d f * Ric (stat b) y c d
        * Ric (stat b) y e f)
      = 36 * hub b (y 1) ^ 4 + 36 * hub b (y 1) ^ 2 * deriv (hub b) (y 1)
        + 12 * deriv (hub b) (y 1) ^ 2 := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp [ric_stat hb hpos, stat_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, RicS]
  field_simp
  ring

lemma H3_stat (y : Pt) (i j : Fin 4) :
    H3 (stat b) y i j = if i = j then
      (if i = 0 then
        -(hub b (y 1) ^ 2 * (3 * hub b (y 1) ^ 2 + 4 * deriv (hub b) (y 1))) * b (y 1) ^ 2
       else if i = 1 then 3 * hub b (y 1) ^ 4
       else hub b (y 1) ^ 2 * (3 * hub b (y 1) ^ 2 + 4 * deriv (hub b) (y 1)) * b (y 1) ^ 2)
    else 0 := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp only [H3, ricSq_stat hb hpos]
  simp only [ric_stat hb hpos, scal_stat hb hpos, stat_apply, stat_inv b hpos, lift1]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, gS, RicS, scalS] <;>
    (try field_simp) <;> ring

lemma TQ_stat (α β : ℝ) (y : Pt) (i j : Fin 4) :
    TQ α β (stat b) y i j = if i = j then
      (if i = 0 then
        -(pQ α β (hub b (y 1)) (deriv (hub b) (y 1)) (deriv (deriv (hub b)) (y 1))
          (deriv (deriv (deriv (hub b))) (y 1))) * b (y 1) ^ 2
       else if i = 1 then
        -(rhoQ α β (hub b (y 1)) (deriv (hub b) (y 1)) (deriv (deriv (hub b)) (y 1)))
       else pQ α β (hub b (y 1)) (deriv (hub b) (y 1)) (deriv (deriv (hub b)) (y 1))
          (deriv (deriv (deriv (hub b))) (y 1)) * b (y 1) ^ 2)
    else 0 := by
  simp only [TQ, H1_stat hb hpos, H3_stat hb hpos, rhoQ, pQ]
  split_ifs <;> ring

end

/-! ### E. Static metric: spacetime, conservation, null rays, achronality -/

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma isSpacetime_stat : IsSpacetime (stat b) where
  smooth := fun i j => by
    rw [stat_eq]
    apply contDiff_lift1
    unfold gS
    by_cases hij : i = j
    · by_cases hi : i = 0
      · simp only [hij.symm, hi, ite_true]; exact (hb.pow 2).neg
      · by_cases hi1 : i = 1
        · simp only [hij.symm, hi1, ite_true]
          exact contDiff_const
        · simp only [hij.symm, hi, hi1, ite_true, ite_false]; exact hb.pow 2
    · simp only [hij, ite_false]; exact contDiff_const
  lorentz := fun x => ⟨Matrix.diagonal ![(b (x 1))⁻¹, 1, (b (x 1))⁻¹, (b (x 1))⁻¹], by
    have h : b (x 1) ≠ 0 := (hpos _).ne'
    rw [Matrix.diagonal_transpose, stat, Matrix.diagonal_mul_diagonal,
      Matrix.diagonal_mul_diagonal]
    congr 1
    funext i
    fin_cases i <;> simp <;> field_simp⟩
  time := fun x => by
    rw [stat_inv b hpos]
    have := hpos (x 1)
    simp
    positivity

lemma divS_diagT (p0 p1 p2 : ℝ → ℝ) (x : Pt) (c : Fin 4) :
    divS (stat b) (diagT p0 p1 p2) x c =
      if c = 1 then deriv p1 (x 1) + 3 * hub b (x 1) * p1 (x 1)
        + hub b (x 1) * (p0 (x 1) - 2 * p2 (x 1)) / b (x 1) ^ 2
      else 0 := by
  have h : b (x 1) ≠ 0 := (hpos _).ne'
  simp only [divS, diagT_eq, pd_lift1, gam_stat_apply hb hpos, stat_inv b hpos, lift1]
  fin_cases c <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, GamS, diagT] <;> field_simp <;> ring

lemma isStressTensor_diagT {p0 p1 p2 : ℝ → ℝ} (h0 : ContDiff ℝ ∞ p0) (h1 : ContDiff ℝ ∞ p1)
    (h2 : ContDiff ℝ ∞ p2)
    (hc : ∀ t, deriv p1 t + 3 * hub b t * p1 t + hub b t * (p0 t - 2 * p2 t) / b t ^ 2 = 0) :
    IsStressTensor (stat b) (diagT p0 p1 p2) where
  smooth := fun i j => by
    rw [diagT_eq]
    apply contDiff_lift1
    by_cases hij : i = j
    · by_cases hi : i = 0
      · simp only [hij.symm, hi, ite_true]; exact h0
      · by_cases hi1 : i = 1
        · simp only [hij.symm, hi1, ite_true]
          exact h1
        · simp only [hij.symm, hi, hi1, ite_true, ite_false]; exact h2
    · simp only [hij, ite_false]; exact contDiff_const
  symm := fun x i j => by
    unfold diagT
    by_cases hij : i = j
    · subst hij; rfl
    · simp [hij, Ne.symm hij]
  conserved := fun x c => by
    rw [divS_diagT hb hpos, hc]
    simp

lemma ein_stat_eq_diag : Ein (stat b) =
    diagT (fun s => -(3 * hub b s ^ 2 + 2 * deriv (hub b) s) * b s ^ 2)
      (fun s => 3 * hub b s ^ 2)
      (fun s => (3 * hub b s ^ 2 + 2 * deriv (hub b) s) * b s ^ 2) := by
  funext y i j
  rw [ein_stat hb hpos]
  rfl

lemma isStressTensor_ein_stat : IsStressTensor (stat b) (Ein (stat b)) := by
  rw [ein_stat_eq_diag hb hpos]
  have hH := hub_contDiff hb hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub b)) := (contDiff_infty_iff_deriv.1 hH).2
  refine isStressTensor_diagT hb hpos (by fun_prop) (by fun_prop) (by fun_prop) ?_
  intro t
  have hne : b t ≠ 0 := (hpos t).ne'
  have h : HasDerivAt (fun t => 3 * hub b t ^ 2) (6 * hub b t * deriv (hub b) t) t :=
    (((hasDerivAt_hub hb hpos t).pow 2).const_mul 3).congr_deriv (by ring)
  rw [h.deriv]
  field_simp
  ring

/-- Static metric: conformally flat, `g = b² φ^* η` with `φ = (x⁰, ∫ dx¹/b, x², x³)`. -/
lemma confFlat_stat : ConfFlat (stat b) := by
  have hc : Continuous (fun s => 1 / b s) :=
    continuous_const.div hb.continuous (fun t => (hpos t).ne')
  have hη : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, 1 / b s) (1 / b t) t :=
    fun t => (hc.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hηs : ContDiff ℝ ∞ (fun t => ∫ s in (0:ℝ)..t, 1 / b s) := by
    refine contDiff_infty_iff_deriv.2 ⟨fun t => (hη t).differentiableAt, ?_⟩
    rw [show deriv (fun t => ∫ s in (0:ℝ)..t, 1 / b s) = fun t => 1 / b t from
      funext fun t => (hη t).deriv]
    exact contDiff_const.div hb (fun t => (hpos t).ne')
  refine ⟨lift1 b, fun x => ![x 0, ∫ s in (0:ℝ)..(x 1), 1 / b s, x 2, x 3], fun x => hpos _,
    contDiff_lift1 hb, ?_, ?_⟩
  · intro c
    fin_cases c
    · exact contDiff_coord 0
    · exact contDiff_lift1 hηs
    · exact contDiff_coord 2
    · exact contDiff_coord 3
  · intro x i j
    have hne : b (x 1) ≠ 0 := (hpos _).ne'
    have p0 : ∀ μ : Fin 4, pd μ (fun y : Pt => ∫ s in (0:ℝ)..(y 1), 1 / b s) x =
        if μ = 1 then 1 / b (x 1) else 0 := fun μ => by
      rw [pd_space1 (fun t => ∫ s in (0:ℝ)..t, 1 / b s) μ x, (hη (x 1)).deriv]
    simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, p0, pd_coord, stat_apply, lift1]
    fin_cases i <;> fin_cases j <;> simp [gS, Matrix.diagonal_apply, pd_coord, p0] <;> field_simp

/-- Components of the null field `k = (1/b², 1/b, 0, 0)` as functions of `x¹`. -/
def kFS (b : ℝ → ℝ) (s : ℝ) : Fin 4 → ℝ := ![1 / b s ^ 2, 1 / b s, 0, 0]

def dkFS (b : ℝ → ℝ) (s : ℝ) : Fin 4 → ℝ := ![-2 * hub b s / b s ^ 2, -(hub b s) / b s, 0, 0]

lemma hasDerivAt_kFS (t : ℝ) (i : Fin 4) : HasDerivAt (fun s => kFS b s i) (dkFS b t i) t := by
  have h : b t ≠ 0 := (hpos t).ne'
  have h0 : HasDerivAt (fun s => 1 / b s) (-(hub b t) / b t) t := by
    have := (hasDerivAt_a hb hpos t).inv h
    simp only [one_div]
    refine this.congr_deriv ?_
    field_simp
  have h1 : HasDerivAt (fun s => 1 / b s ^ 2) (-2 * hub b t / b t ^ 2) t := by
    have hp : HasDerivAt (fun s => b s ^ 2) (2 * b t ^ 2 * hub b t) t :=
      ((hasDerivAt_a hb hpos t).pow 2).congr_deriv (by ring)
    have := hp.inv (pow_ne_zero 2 h)
    simp only [one_div]
    refine this.congr_deriv ?_
    field_simp
  fin_cases i
  · exact h1
  · exact h0
  · exact hasDerivAt_const t 0
  · exact hasDerivAt_const t 0

variable {τ ξ : ℝ → ℝ} (hτ : ∀ l, HasDerivAt τ (1 / b (τ l)) l)
  (hξ : ∀ l, HasDerivAt ξ (1 / b (τ l) ^ 2) l)
include hτ hξ

omit hb hpos in
lemma vel_curveS (l : ℝ) : vel (fun l => ![ξ l, τ l, 0, 0]) l = kFS b (τ l) := by
  funext i
  fin_cases i
  · exact (hξ l).deriv
  · exact (hτ l).deriv
  · exact deriv_const l 0
  · exact deriv_const l 0

lemma geodesic_curveS : IsCompleteGeodesic (stat b) (fun l => ![ξ l, τ l, 0, 0]) := by
  intro l i
  have hal : b (τ l) ≠ 0 := (hpos _).ne'
  refine ⟨?_, ?_⟩
  · fin_cases i
    · exact (hξ l).differentiableAt
    · exact (hτ l).differentiableAt
    · exact differentiableAt_const 0
    · exact differentiableAt_const 0
  · have e : (fun s => vel (fun l => ![ξ l, τ l, 0, 0]) s i) = fun s => kFS b (τ s) i := by
      funext s
      rw [vel_curveS hτ hξ]
    rw [e, vel_curveS hτ hξ]
    have key := (hasDerivAt_kFS hb hpos (τ l) i).comp l (hτ l)
    refine key.congr_deriv ?_
    simp only [gam_stat_apply hb hpos]
    fin_cases i <;> simp [Fin.sum_univ_four, kFS, GamS, dkFS] <;> field_simp <;> ring

omit hb in
lemma null_curveS : IsNull (stat b) (fun l => ![ξ l, τ l, 0, 0]) := by
  intro l
  have hal : b (τ l) ≠ 0 := (hpos _).ne'
  rw [vel_curveS hτ hξ]
  refine ⟨fun h0 => ?_, ?_⟩
  · have := congrFun h0 1
    simp [kFS, hal] at this
  · simp [stat_apply, gS, kFS, Fin.sum_univ_four]
    field_simp
    ring

lemma along_ein_curveS (l : ℝ) :
    along (Ein (stat b)) (fun l => ![ξ l, τ l, 0, 0]) l
      = -2 * deriv (hub b) (τ l) / b (τ l) ^ 2 := by
  have hal : b (τ l) ≠ 0 := (hpos _).ne'
  simp only [along, vel_curveS hτ hξ, ein_stat hb hpos]
  simp [Fin.sum_univ_four, kFS]
  field_simp
  ring

end

/-- Achronality of the rays `x⁰ = ζ(x¹)` of the static chart (`ζ' = 1/b`, `ζ` Lipschitz). -/
lemma achronal_stat {b ζ : ℝ → ℝ} {K : NNReal} (hpos : ∀ t, 0 < b t)
    (hζ : ∀ t, HasDerivAt ζ (1 / b t) t) (hL : LipschitzWith K ζ)
    {τ ξ : ℝ → ℝ} (hξ : ∀ l, ξ l = ζ (τ l)) :
    Achronal (stat b) (fun l => ![ξ l, τ l, 0, 0]) := by
  rintro c s₁ s₂ hlt ⟨hac, htl⟩ ⟨⟨l₁, e₁⟩, ⟨l₂, e₂⟩⟩
  have hFac : AbsolutelyContinuousOnInterval (fun s => ζ (c s 1) - c s 0) s₁ s₂ :=
    (hL.comp_absolutelyContinuousOnInterval (hac 1)).sub (hac 0)
  have hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ → deriv (fun s => ζ (c s 1) - c s 0) s < 0 := by
    filter_upwards [htl, (hac 0).ae_differentiableAt, (hac 1).ae_differentiableAt]
      with s hs d0 d1 hsI
    have hsU : s ∈ Set.uIcc s₁ s₂ := by rw [Set.uIcc_of_le hlt.le]; exact hsI
    obtain ⟨hv0, hm⟩ := hs hsI
    have D0 := (d0 hsU).hasDerivAt
    have D1 := (d1 hsU).hasDerivAt
    have D2 := (hζ (c s 1)).comp s D1
    have hF : HasDerivAt (fun s => ζ (c s 1) - c s 0)
        (1 / b (c s 1) * deriv (fun s => c s 1) s - deriv (fun s => c s 0) s) s :=
      D2.sub D0
    rw [hF.deriv]
    have hC : 0 < b (c s 1) := hpos _
    have e : (∑ i, ∑ j, stat b (c s) i j * vel c s i * vel c s j)
        = -(b (c s 1) ^ 2 * vel c s 0 ^ 2) + vel c s 1 ^ 2 + b (c s 1) ^ 2 *
          (vel c s 2 ^ 2 + vel c s 3 ^ 2) := by
      simp [stat_apply, gS, Fin.sum_univ_four]
      ring
    rw [e] at hm
    have hv0' : 0 < deriv (fun s => c s 0) s := hv0
    have hm' : -(b (c s 1) ^ 2 * deriv (fun s => c s 0) s ^ 2) + deriv (fun s => c s 1) s ^ 2
        + b (c s 1) ^ 2 * (vel c s 2 ^ 2 + vel c s 3 ^ 2) < 0 := hm
    have key : deriv (fun s => c s 1) s < b (c s 1) * deriv (fun s => c s 0) s := by
      by_contra hge
      have hge := not_lt.mp hge
      have h2 : (b (c s 1) * deriv (fun s => c s 0) s) ^ 2 ≤ deriv (fun s => c s 1) s ^ 2 :=
        pow_le_pow_left₀ (mul_nonneg hC.le hv0'.le) hge 2
      nlinarith [mul_nonneg (sq_nonneg (b (c s 1))) (sq_nonneg (vel c s 2)),
        mul_nonneg (sq_nonneg (b (c s 1))) (sq_nonneg (vel c s 3))]
    have key2 : deriv (fun s => c s 1) s / b (c s 1) < deriv (fun s => c s 0) s := by
      rw [div_lt_iff₀ hC]
      linarith
    have e2 : 1 / b (c s 1) * deriv (fun s => c s 1) s
        = deriv (fun s => c s 1) s / b (c s 1) := by ring
    rw [e2]
    linarith
  have hlt' := ac_lt hlt hFac hneg
  have z1 : ζ (c s₁ 1) - c s₁ 0 = 0 := by
    rw [← e₁]; simp [hξ]
  have z2 : ζ (c s₂ 1) - c s₂ 0 = 0 := by
    rw [← e₂]; simp [hξ]
  simp only [z1, z2, lt_self_iff_false] at hlt'

/-- A static chart with `b ≥ 1`, `K' > 0` and bounded `K = b'/b` whose Einstein tensor is
admitted by the matter law `T` refutes `MC[T, A_true]`. -/
lemma stat_counter {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (h1 : ∀ t, 1 ≤ b t) {C : ℝ}
    (hq0 : ∀ t, 0 < deriv (hub b) t) (hB : ∀ t, |hub b t| ≤ C) (T : MatterLaw)
    (hmem : Ein (stat b) ∈ T (stat b)) : ¬ MC T A_true := by
  have hpos : ∀ t, 0 < b t := fun t => lt_of_lt_of_le one_pos (h1 t)
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau hb.continuous h1
  have hηc : Continuous (fun s => 1 / b s) :=
    continuous_const.div hb.continuous (fun t => (hpos t).ne')
  have hη : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, 1 / b s) (1 / b t) t :=
    fun t => (hηc.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hξ : ∀ l, HasDerivAt (fun l => ∫ s in (0:ℝ)..(τ l), 1 / b s) (1 / b (τ l) ^ 2) l :=
    fun l => ((hη (τ l)).comp l (hτ l)).congr_deriv (by
      have := (hpos (τ l)).ne'
      field_simp)
  have hLip : LipschitzWith 1 (fun t => ∫ s in (0:ℝ)..t, 1 / b s) := by
    refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hη t).differentiableAt) (fun t => ?_)
    rw [(hη t).deriv, ← NNReal.coe_le_coe, coe_nnnorm, Real.norm_eq_abs,
      abs_of_pos (by have := hpos t; positivity), NNReal.coe_one, div_le_one (hpos t)]
    exact h1 t
  have hach := achronal_stat (b := b) (ζ := fun t => ∫ s in (0:ℝ)..t, 1 / b s) (K := 1) hpos hη
    hLip (τ := τ) (ξ := fun l => ∫ s in (0:ℝ)..(τ l), 1 / b s) (fun l => rfl)
  have hal : along (Ein (stat b)) (fun l => ![(∫ s in (0:ℝ)..(τ l), 1 / b s), τ l, 0, 0])
      = fun l => -2 * deriv (hub b) (τ l) / b (τ l) ^ 2 :=
    funext fun l => along_ein_curveS hb hpos hτ hξ l
  obtain ⟨hint, hneg⟩ := anec_neg_of_profile hb.continuous h1
    ((contDiff_infty_iff_deriv.1 (hub_contDiff hb hpos)).2).continuous hq0
    (fun t => hasDerivAt_hub hb hpos t) hB hτ htop hbot
  intro hMC
  have := hMC (stat b) (Ein (stat b)) _ (isSpacetime_stat hb hpos) hmem (fun x i j => rfl) trivial
    (geodesic_curveS hb hpos hτ hξ) (null_curveS hpos hτ hξ) hach (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

/-! ### F. The classical part on the static metric and the static witnesses -/

/-- Transverse pressure `σ` of the classical part `Ein − TQ` on the static metric
(`S_cl = diag(-σ b², π, σ b², σ b²)`; the energy density is `-σ`). -/
def sigS (α β : ℝ) (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  3 * hub b s ^ 2 + 2 * deriv (hub b) s
    - pQ α β (hub b s) (deriv (hub b) s) (deriv (deriv (hub b)) s)
        (deriv (deriv (deriv (hub b))) s)

/-- Pressure `π` along `x¹` of the classical part on the static metric. -/
def piS (α β : ℝ) (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  3 * hub b s ^ 2 + rhoQ α β (hub b s) (deriv (hub b) s) (deriv (deriv (hub b)) s)

def SclS (α β : ℝ) (b : ℝ → ℝ) : Stress :=
  fun x i j => Ein (stat b) x i j - TQ α β (stat b) x i j

lemma piS_sub (α β : ℝ) (b : ℝ → ℝ) (t : ℝ) :
    piS α β b t - sigS α β b t = Nfun (-α) (-β) b t := by
  simp only [piS, sigS, Nfun, rhoQ, pQ]
  ring

lemma wec_diagT {b σ pr : ℝ → ℝ} (h0 : ∀ t, σ t ≤ 0) (h1 : ∀ t, 0 ≤ pr t - σ t) :
    WEC (stat b) (diagT (fun s => -(σ s) * b s ^ 2) pr (fun s => σ s * b s ^ 2)) := by
  intro x v hv
  have e1 : (∑ i, ∑ j, stat b x i j * v i * v j)
      = -(b (x 1) ^ 2 * v 0 ^ 2) + v 1 ^ 2 + b (x 1) ^ 2 * (v 2 ^ 2 + v 3 ^ 2) := by
    simp [stat_apply, gS, Fin.sum_univ_four]
    ring
  have e2 : (∑ i, ∑ j, diagT (fun s => -(σ s) * b s ^ 2) pr (fun s => σ s * b s ^ 2) x i j
        * v i * v j)
      = σ (x 1) * (-(b (x 1) ^ 2 * v 0 ^ 2) + v 1 ^ 2 + b (x 1) ^ 2 * (v 2 ^ 2 + v 3 ^ 2))
        + (pr (x 1) - σ (x 1)) * v 1 ^ 2 := by
    simp [diagT, Fin.sum_univ_four]
    ring
  rw [e1] at hv
  rw [e2]
  exact add_nonneg (mul_nonneg_of_nonpos_of_nonpos (h0 _) hv) (mul_nonneg (h1 _) (sq_nonneg _))

lemma nec_diagT {b σ pr : ℝ → ℝ} (h1 : ∀ t, 0 ≤ pr t - σ t) :
    NEC (stat b) (diagT (fun s => -(σ s) * b s ^ 2) pr (fun s => σ s * b s ^ 2)) := by
  intro x v hv
  have e1 : (∑ i, ∑ j, stat b x i j * v i * v j)
      = -(b (x 1) ^ 2 * v 0 ^ 2) + v 1 ^ 2 + b (x 1) ^ 2 * (v 2 ^ 2 + v 3 ^ 2) := by
    simp [stat_apply, gS, Fin.sum_univ_four]
    ring
  have e2 : (∑ i, ∑ j, diagT (fun s => -(σ s) * b s ^ 2) pr (fun s => σ s * b s ^ 2) x i j
        * v i * v j)
      = σ (x 1) * (-(b (x 1) ^ 2 * v 0 ^ 2) + v 1 ^ 2 + b (x 1) ^ 2 * (v 2 ^ 2 + v 3 ^ 2))
        + (pr (x 1) - σ (x 1)) * v 1 ^ 2 := by
    simp [diagT, Fin.sum_univ_four]
    ring
  rw [e1] at hv
  rw [e2, hv, mul_zero, zero_add]
  exact mul_nonneg (h1 _) (sq_nonneg _)

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma SclS_eq (α β : ℝ) : SclS α β b =
    diagT (fun s => -(sigS α β b s) * b s ^ 2) (piS α β b) (fun s => sigS α β b s * b s ^ 2) := by
  funext y i j
  simp only [SclS, ein_stat hb hpos, TQ_stat hb hpos, diagT, sigS, piS]
  split_ifs <;> ring

lemma isStressTensor_SclS (α β : ℝ) : IsStressTensor (stat b) (SclS α β b) := by
  rw [SclS_eq hb hpos]
  have hH := hub_contDiff hb hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub b)) := (contDiff_infty_iff_deriv.1 hH).2
  have hH2 : ContDiff ℝ ∞ (deriv (deriv (hub b))) := (contDiff_infty_iff_deriv.1 hH1).2
  have hH3 : ContDiff ℝ ∞ (deriv (deriv (deriv (hub b)))) := (contDiff_infty_iff_deriv.1 hH2).2
  refine isStressTensor_diagT hb hpos ?_ ?_ ?_ ?_
  · unfold sigS pQ
    fun_prop
  · unfold piS rhoQ
    fun_prop
  · unfold sigS pQ
    fun_prop
  · intro t
    have hne : b t ≠ 0 := (hpos t).ne'
    have h0 := hasDerivAt_hub hb hpos t
    have h1 := hasDerivAt_hub1 hb hpos t
    have h2 := hasDerivAt_hub2 hb hpos t
    have e1 : HasDerivAt (fun t => 3 * hub b t ^ 2) (6 * hub b t * deriv (hub b) t) t :=
      ((h0.pow 2).const_mul 3).congr_deriv (by ring)
    have e2 : HasDerivAt (fun t => 3 * β * hub b t ^ 4)
        (12 * β * hub b t ^ 3 * deriv (hub b) t) t :=
      ((h0.pow 4).const_mul (3 * β)).congr_deriv (by ring)
    have e3 : HasDerivAt (fun t => 18 * (hub b t ^ 2 * deriv (hub b) t))
        (36 * hub b t * deriv (hub b) t ^ 2 + 18 * hub b t ^ 2 * deriv (deriv (hub b)) t) t :=
      (((h0.pow 2).mul h1).const_mul 18).congr_deriv (by simp only [Pi.pow_apply]; ring)
    have e4 : HasDerivAt (fun t => 6 * (hub b t * deriv (deriv (hub b)) t))
        (6 * deriv (hub b) t * deriv (deriv (hub b)) t
          + 6 * hub b t * deriv (deriv (deriv (hub b))) t) t :=
      ((h0.mul h2).const_mul 6).congr_deriv (by ring)
    have e5 : HasDerivAt (fun t => 3 * deriv (hub b) t ^ 2)
        (6 * deriv (hub b) t * deriv (deriv (hub b)) t) t :=
      ((h1.pow 2).const_mul 3).congr_deriv (by ring)
    have hd : HasDerivAt (fun t => 3 * hub b t ^ 2 + (3 * β * hub b t ^ 4 +
          α * (18 * (hub b t ^ 2 * deriv (hub b) t) + 6 * (hub b t * deriv (deriv (hub b)) t)
            - 3 * deriv (hub b) t ^ 2)))
        (6 * hub b t * deriv (hub b) t + (12 * β * hub b t ^ 3 * deriv (hub b) t +
          α * (36 * hub b t * deriv (hub b) t ^ 2 + 18 * hub b t ^ 2 * deriv (deriv (hub b)) t
            + 6 * hub b t * deriv (deriv (deriv (hub b))) t))) t :=
      (e1.add (e2.add (((e3.add e4).sub e5).const_mul α))).congr_deriv (by ring)
    have hf : piS α β b = fun t => 3 * hub b t ^ 2 + (3 * β * hub b t ^ 4 +
          α * (18 * (hub b t ^ 2 * deriv (hub b) t) + 6 * (hub b t * deriv (deriv (hub b)) t)
            - 3 * deriv (hub b) t ^ 2)) := by
      funext s
      simp only [piS, rhoQ]
      ring
    rw [hf, hd.deriv]
    simp only [sigS, pQ]
    field_simp
    ring

lemma ein_stat_mem_anom {α β : ℝ} (hN : ∀ t, 0 ≤ Nfun (-α) (-β) b t) :
    Ein (stat b) ∈ T_anom α β (stat b) := by
  refine ⟨confFlat_stat hb hpos, isStressTensor_ein_stat hb hpos, SclS α β b,
    ⟨isStressTensor_SclS hb hpos α β, ?_⟩, fun x i j => by simp [SclS]⟩
  rw [SclS_eq hb hpos]
  exact nec_diagT (fun t => by rw [piS_sub]; exact hN t)

lemma ein_stat_mem_anomW {α β : ℝ} (hN : ∀ t, 0 ≤ Nfun (-α) (-β) b t)
    (hσ : ∀ t, sigS α β b t ≤ 0) : Ein (stat b) ∈ T_anomW α β (stat b) := by
  refine ⟨confFlat_stat hb hpos, isStressTensor_ein_stat hb hpos, SclS α β b,
    ⟨isStressTensor_SclS hb hpos α β, ?_⟩, fun x i j => by simp [SclS]⟩
  rw [SclS_eq hb hpos]
  exact wec_diagT hσ (fun t => by rw [piS_sub]; exact hN t)

end

lemma sigS_aP (α β h : ℝ) {m : ℝ} (hm : m ≠ 0) (t : ℝ) :
    -(sigS α β (aP h m) t) = h * m * (α * m * (4 * m - 9 * h) - 2) * (1 - Th m t ^ 2) ^ 2
      + (-2 * α * h * m * (2 * m - 3 * h) ^ 2 - 4 * β * h ^ 3 * m - 2 * h * m - 3 * h ^ 2)
          * (Th m t ^ 2 * (1 - Th m t ^ 2))
      + (-3 * h ^ 2 * (1 + β * h ^ 2)) * (Th m t ^ 2) ^ 2 := by
  simp only [sigS, pQ, hub_aP h hm, d1_aP, d2_aP, d3_aP]
  ring

/-- Static family, null-energy law. -/
lemma stat_family_nec {α β h m : ℝ} (hh : 0 < h) (hm : 0 < m)
    (h0 : 0 ≤ -2 + 4 * (-α) * m * (3 * h - m))
    (h1 : 0 ≤ -2 + 4 * (-β) * h ^ 2 + 4 * (-α) * m * (2 * m - 3 * h)) :
    ¬ MC (T_anom α β) A_true :=
  stat_counter (aP_contDiff h m) (aP_ge hh.le hm) (deriv_hub_aP_pos hh hm) (hub_aP_abs hh hm) _
    (ein_stat_mem_anom (aP_contDiff h m) (fun t => lt_of_lt_of_le one_pos (aP_ge hh.le hm t))
      (Nfun_aP_nonneg hh hm h0 h1))

/-- Static family, weak-energy law. -/
lemma stat_family_wec {α β h m : ℝ} (hh : 0 < h) (hm : 0 < m)
    (h0 : 0 ≤ -2 + 4 * (-α) * m * (3 * h - m))
    (h1 : 0 ≤ -2 + 4 * (-β) * h ^ 2 + 4 * (-α) * m * (2 * m - 3 * h))
    (t0 : 0 ≤ α * m * (4 * m - 9 * h) - 2)
    (c1 : 0 ≤ -2 * α * h * m * (2 * m - 3 * h) ^ 2 - 4 * β * h ^ 3 * m - 2 * h * m - 3 * h ^ 2)
    (t2 : 1 + β * h ^ 2 ≤ 0) :
    ¬ MC (T_anomW α β) A_true := by
  refine stat_counter (aP_contDiff h m) (aP_ge hh.le hm) (deriv_hub_aP_pos hh hm)
    (hub_aP_abs hh hm) _
    (ein_stat_mem_anomW (aP_contDiff h m) (fun t => lt_of_lt_of_le one_pos (aP_ge hh.le hm t))
      (Nfun_aP_nonneg hh hm h0 h1) (fun t => ?_))
  have key := sigS_aP α β h hm.ne' t
  have hx := Th_sq_lt m t
  have hx0 := sq_nonneg (Th m t)
  have s1 : 0 ≤ h * m * (α * m * (4 * m - 9 * h) - 2) * (1 - Th m t ^ 2) ^ 2 :=
    mul_nonneg (mul_nonneg (mul_nonneg hh.le hm.le) t0) (sq_nonneg _)
  have s2 : 0 ≤ (-2 * α * h * m * (2 * m - 3 * h) ^ 2 - 4 * β * h ^ 3 * m - 2 * h * m
      - 3 * h ^ 2) * (Th m t ^ 2 * (1 - Th m t ^ 2)) :=
    mul_nonneg c1 (mul_nonneg hx0 (by linarith))
  have s3 : 0 ≤ (-3 * h ^ 2 * (1 + β * h ^ 2)) * (Th m t ^ 2) ^ 2 :=
    mul_nonneg (by nlinarith [sq_nonneg h]) (sq_nonneg _)
  linarith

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



/-! ### R. The two-scale static profile `b = (cosh (8 ε x) / cosh (ε x) ^ 8) ^ (7/15)` -/

lemma Th_two (c x : ℝ) : Th (2 * c) x = 2 * Th c x / (1 + Th c x ^ 2) := by
  have hc : 0 < Real.cosh (c * x) := Real.cosh_pos _
  have hs : Real.cosh (c * x) ^ 2 + Real.sinh (c * x) ^ 2 ≠ 0 := by
    nlinarith [sq_nonneg (Real.sinh (c * x)), mul_pos hc hc]
  unfold Th
  rw [show 2 * c * x = 2 * (c * x) by ring, Real.sinh_two_mul, Real.cosh_two_mul]
  field_simp
  try ring

def N8U (T : ℝ) : ℝ := 8 * T + 56 * T ^ 3 + 56 * T ^ 5 + 8 * T ^ 7

def D8U (T : ℝ) : ℝ := 1 + 28 * T ^ 2 + 70 * T ^ 4 + 28 * T ^ 6 + T ^ 8

lemma D8U_pos (T : ℝ) : 0 < D8U T := by unfold D8U; positivity

lemma Th_eight (c x : ℝ) : Th (8 * c) x = N8U (Th c x) / D8U (Th c x) := by
  rw [show 8 * c = 2 * (2 * (2 * c)) by ring, Th_two, Th_two, Th_two]
  have hD := D8U_pos (Th c x)
  unfold N8U D8U at *
  generalize Th c x = T at *
  have h1 : 0 < 1 + T ^ 2 := by positivity
  have h2 : 0 < (1 + T ^ 2) ^ 2 + (2 * T) ^ 2 := by positivity
  field_simp
  ring

lemma cosh_two_bounds (y : ℝ) :
    Real.cosh y ^ 2 ≤ Real.cosh (2 * y) ∧ Real.cosh (2 * y) ≤ 2 * Real.cosh y ^ 2 := by
  have e := Real.cosh_two_mul y
  have e2 := Real.cosh_sq y
  constructor <;> nlinarith [sq_nonneg (Real.sinh y)]

lemma ratio_bounds (y : ℝ) :
    Real.cosh y ^ 8 ≤ Real.cosh (8 * y) ∧ Real.cosh (8 * y) ≤ 128 * Real.cosh y ^ 8 := by
  obtain ⟨a1, a2⟩ := cosh_two_bounds y
  obtain ⟨b1, b2⟩ := cosh_two_bounds (2 * y)
  obtain ⟨c1, c2⟩ := cosh_two_bounds (2 * (2 * y))
  rw [show 8 * y = 2 * (2 * (2 * y)) by ring]
  have p0 := Real.cosh_pos y
  have p1 := Real.cosh_pos (2 * y)
  have p2 := Real.cosh_pos (2 * (2 * y))
  constructor
  · calc Real.cosh y ^ 8 = ((Real.cosh y ^ 2) ^ 2) ^ 2 := by ring
      _ ≤ (Real.cosh (2 * y) ^ 2) ^ 2 := by gcongr
      _ ≤ Real.cosh (2 * (2 * y)) ^ 2 := by gcongr
      _ ≤ Real.cosh (2 * (2 * (2 * y))) := c1
  · calc Real.cosh (2 * (2 * (2 * y))) ≤ 2 * Real.cosh (2 * (2 * y)) ^ 2 := c2
      _ ≤ 2 * (2 * Real.cosh (2 * y) ^ 2) ^ 2 := by gcongr
      _ ≤ 2 * (2 * (2 * Real.cosh y ^ 2) ^ 2) ^ 2 := by gcongr
      _ = 128 * Real.cosh y ^ 8 := by ring

/-- The ratio `cosh (8 ε x) / cosh (ε x) ^ 8 ∈ [1, 128]`. -/
def rW (ε x : ℝ) : ℝ := Real.cosh (8 * ε * x) / Real.cosh (ε * x) ^ 8

/-- The profile `b = rW ^ (7/15)`. -/
def bW (ε : ℝ) : ℝ → ℝ := fun x => Real.exp (7 / 15 * Real.log (rW ε x))

lemma rW_ge (ε x : ℝ) : 1 ≤ rW ε x := by
  have h := (ratio_bounds (ε * x)).1
  rw [show 8 * (ε * x) = 8 * ε * x by ring] at h
  have hp : 0 < Real.cosh (ε * x) ^ 8 := by have := Real.cosh_pos (ε * x); positivity
  unfold rW
  rw [le_div_iff₀ hp]
  linarith

lemma rW_le (ε x : ℝ) : rW ε x ≤ 128 := by
  have h := (ratio_bounds (ε * x)).2
  rw [show 8 * (ε * x) = 8 * ε * x by ring] at h
  have hp : 0 < Real.cosh (ε * x) ^ 8 := by have := Real.cosh_pos (ε * x); positivity
  unfold rW
  rw [div_le_iff₀ hp]
  linarith

lemma bW_ge (ε x : ℝ) : 1 ≤ bW ε x :=
  Real.one_le_exp (mul_nonneg (by norm_num) (Real.log_nonneg (rW_ge ε x)))

lemma bW_le (ε x : ℝ) : bW ε x ≤ 128 := by
  unfold bW
  have h0 := Real.log_nonneg (rW_ge ε x)
  have h1 : Real.log (rW ε x) ≤ Real.log 128 :=
    Real.log_le_log (by linarith [rW_ge ε x]) (rW_le ε x)
  calc Real.exp (7 / 15 * Real.log (rW ε x)) ≤ Real.exp (Real.log 128) :=
        Real.exp_le_exp.mpr (by linarith)
    _ = 128 := Real.exp_log (by norm_num)

lemma bW_contDiff (ε : ℝ) : ContDiff ℝ ∞ (bW ε) := by
  have hq : ContDiff ℝ ∞ (fun x => Real.cosh (8 * ε * x) / Real.cosh (ε * x) ^ 8) :=
    (contDiff_cosh_mul (8 * ε)).div ((contDiff_cosh_mul ε).pow 8)
      (fun x => pow_ne_zero 8 (Real.cosh_pos _).ne')
  exact Real.contDiff_exp.comp (contDiff_const.mul
    (hq.log (fun x => by have := rW_ge ε x; unfold rW at this; linarith)))

lemma hasDerivAt_bW (ε x : ℝ) :
    HasDerivAt (bW ε) (bW ε x * (56 / 15 * ε * (Th (8 * ε) x - Th ε x))) x := by
  have hc8 : Real.cosh (8 * ε * x) ≠ 0 := (Real.cosh_pos _).ne'
  have hc1 : Real.cosh (ε * x) ≠ 0 := (Real.cosh_pos _).ne'
  have hr : Real.cosh (8 * ε * x) / Real.cosh (ε * x) ^ 8 ≠ 0 := by
    have := rW_ge ε x; unfold rW at this; linarith
  have hq := (hasDerivAt_cosh_mul (8 * ε) x).div ((hasDerivAt_cosh_mul ε x).pow 8)
    (pow_ne_zero 8 hc1)
  have hd := ((hq.log hr).const_mul (7 / 15)).exp
  refine hd.congr_deriv ?_
  norm_num only [bW, rW, Th, Pi.div_apply, Pi.pow_apply]
  field_simp
  ring

lemma hub_bW (ε : ℝ) : hub (bW ε) = fun x => 56 / 15 * ε * (Th (8 * ε) x - Th ε x) := by
  funext x
  have hb : bW ε x ≠ 0 := (lt_of_lt_of_le one_pos (bW_ge ε x)).ne'
  simp only [hub, (hasDerivAt_bW ε x).deriv]
  field_simp

lemma d1_bW (ε : ℝ) : deriv (fun x => 56 / 15 * ε * (Th (8 * ε) x - Th ε x)) =
    fun x => 56 / 15 * ε * (8 * ε * (1 - Th (8 * ε) x ^ 2) - ε * (1 - Th ε x ^ 2)) := by
  funext x
  exact (((hasDerivAt_Th (8 * ε) x).sub (hasDerivAt_Th ε x)).const_mul (56 / 15 * ε)).deriv

lemma d2_bW (ε : ℝ) :
    deriv (fun x => 56 / 15 * ε * (8 * ε * (1 - Th (8 * ε) x ^ 2) - ε * (1 - Th ε x ^ 2))) =
    fun x => 56 / 15 * ε * (-2 * (8 * ε) ^ 2 * Th (8 * ε) x * (1 - Th (8 * ε) x ^ 2)
      + 2 * ε ^ 2 * Th ε x * (1 - Th ε x ^ 2)) := by
  funext x
  have h8 := hasDerivAt_Th (8 * ε) x
  have h1 := hasDerivAt_Th ε x
  have key := ((((h8.pow 2).const_sub 1).const_mul (8 * ε)).sub
    (((h1.pow 2).const_sub 1).const_mul ε)).const_mul (56 / 15 * ε)
  refine (key.congr_deriv ?_).deriv
  norm_num only [Pi.pow_apply]
  ring

lemma d3_bW (ε : ℝ) :
    deriv (fun x => 56 / 15 * ε * (-2 * (8 * ε) ^ 2 * Th (8 * ε) x * (1 - Th (8 * ε) x ^ 2)
      + 2 * ε ^ 2 * Th ε x * (1 - Th ε x ^ 2))) =
    fun x => 56 / 15 * ε * (-2 * (8 * ε) ^ 3 * (1 - Th (8 * ε) x ^ 2) * (1 - 3 * Th (8 * ε) x ^ 2)
      + 2 * ε ^ 3 * (1 - Th ε x ^ 2) * (1 - 3 * Th ε x ^ 2)) := by
  funext x
  have h8 := hasDerivAt_Th (8 * ε) x
  have h1 := hasDerivAt_Th ε x
  have key := ((((h8.const_mul (-2 * (8 * ε) ^ 2)).mul ((h8.pow 2).const_sub 1))).add
    ((h1.const_mul (2 * ε ^ 2)).mul ((h1.pow 2).const_sub 1))).const_mul (56 / 15 * ε)
  refine (key.congr_deriv ?_).deriv
  norm_num only [Pi.pow_apply]
  ring

def QU (w r : ℝ) : ℝ :=
  w^17*(-3136*r - 5715) + w^16*(-326144*r - 656695) + w^15*(-12092416*r - 29517240) + w^14*(-209359360*r - 615433080) + w^13*(-1802484992*r - 6067151620) + w^12*(-7532245504*r - 31868209620) + w^11*(-12629299200*r - 92612197160) + w^10*(-624314880*r - 130097526440) + w^9*(22600681600*r - 37466678050) + w^8*(23110889984*r + 107499400230) + w^7*(152528186040 - 384599040*r) + w^6*(97367886840 - 13231085056*r) + w^5*(30492084380 - 7224051968*r) + w^4*(4256150540 - 1813235200*r) + w^3*(495955880 - 240945152*r) + w^2*(66933160 - 8605184*r) + w*(1075648*r + 3185245) + 2905

def EU (T8 T r : ℝ) : ℝ :=
  10976*T^4*r/375 + 2667*T^4/50 - 21952*T^3*T8*r/375 - 588*T^3*T8/25 - 76832*T^2*T8^2*r/375 - 9408*T^2*T8^2/25 + 76832*T^2*r/375 + 21742*T^2/75 + 175616*T*T8^3*r/375 - 37632*T*T8^3/25 - 153664*T*T8*r/375 + 7644*T*T8/5 - 87808*T8^4*r/375 - 5376*T8^4/25 + 76832*T8^2*r/375 + 16576*T8^2/75 + 4067/150

lemma QU_cert0 (w r : ℝ) :
    QU w r * ((1/32) ^ 17 * (29 / 4)) =
      (2905 * (7 / 2 - r) + 2905 * (r + 15 / 4)) * (w - 0) ^ 0 * (1/32 - w) ^ 17 +
      (731885/32 * (7 / 2 - r) + 8530333/32 * (r + 15 / 4)) * (w - 0) ^ 1 * (1/32 - w) ^ 16 +
      (8670725/128 * (7 / 2 - r) + 499972949/128 * (r + 15 / 4)) * (w - 0) ^ 2 * (1/32 - w) ^ 15 +
      (1186370325/4096 * (7 / 2 - r) + 117008920021/4096 * (r + 15 / 4)) * (w - 0) ^ 3 * (1/32 - w) ^ 14 +
      (746298726435/262144 * (7 / 2 - r) + 34645922685251/262144 * (r + 15 / 4)) * (w - 0) ^ 4 * (1/32 - w) ^ 13 +
      (149535445317495/8388608 * (7 / 2 - r) + 3595575276463911/8388608 * (r + 15 / 4)) * (w - 0) ^ 5 * (1/32 - w) ^ 12 +
      (9229895605477135/134217728 * (7 / 2 - r) + 138202875354547487/134217728 * (r + 15 / 4)) * (w - 0) ^ 6 * (1/32 - w) ^ 11 +
      (777308091061052375/4294967296 * (7 / 2 - r) + 8128359911078912567/4294967296 * (r + 15 / 4)) * (w - 0) ^ 7 * (1/32 - w) ^ 10 +
      (189998385852971424595/549755813888 * (7 / 2 - r) + 1491256872668235247763/549755813888 * (r + 15 / 4)) * (w - 0) ^ 8 * (1/32 - w) ^ 9 +
      (8716851572888515202015/17592186044416 * (7 / 2 - r) + 53882538031120405574319/17592186044416 * (r + 15 / 4)) * (w - 0) ^ 9 * (1/32 - w) ^ 8 +
      (76373182488407026395035/140737488355328 * (7 / 2 - r) + 384609722873628403886219/140737488355328 * (r + 15 / 4)) * (w - 0) ^ 10 * (1/32 - w) ^ 7 +
      (2055904020655271744228795/4503599627370496 * (7 / 2 - r) + 8647120770576466400144187/4503599627370496 * (r + 15 / 4)) * (w - 0) ^ 11 * (1/32 - w) ^ 6 +
      (84620199268892764318658795/288230376151711744 * (7 / 2 - r) + 302923196281264816891476555/288230376151711744 * (r + 15 / 4)) * (w - 0) ^ 12 * (1/32 - w) ^ 5 +
      (1310487420515574458147689295/9223372036854775808 * (7 / 2 - r) + 4052084403426768061508069567/9223372036854775808 * (r + 15 / 4)) * (w - 0) ^ 13 * (1/32 - w) ^ 4 +
      (7403698509897542948528329665/147573952589676412928 * (7 / 2 - r) + 20007010115022944534331841393/147573952589676412928 * (r + 15 / 4)) * (w - 0) ^ 14 * (1/32 - w) ^ 3 +
      (57686240988320431967487747465/4722366482869645213696 * (7 / 2 - r) + 137541553725190292563162812393/4722366482869645213696 * (r + 15 / 4)) * (w - 0) ^ 15 * (1/32 - w) ^ 2 +
      (2218949922500273888032402396745/1208925819614629174706176 * (7 / 2 - r) + 4704881496031203605567704793545/1208925819614629174706176 * (r + 15 / 4)) * (w - 0) ^ 16 * (1/32 - w) ^ 1 +
      (4966437094524710545246232887485/38685626227668133590597632 * (7 / 2 - r) + 9426089872816596025628126795757/38685626227668133590597632 * (r + 15 / 4)) * (w - 0) ^ 17 * (1/32 - w) ^ 0 := by
  simp only [QU]
  ring

lemma QU_piece0 {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1/32) (hr1 : -15 / 4 ≤ r) (hr2 : r ≤ 7 / 2) :
    0 ≤ QU w r := by
  have hp : (0 : ℝ) < (1/32) ^ 17 * (29 / 4) := by norm_num
  have hx : 0 ≤ w - 0 := by linarith
  have hy : 0 ≤ 1/32 - w := by linarith
  have hu : 0 ≤ 7 / 2 - r := by linarith
  have hv : 0 ≤ r + 15 / 4 := by linarith
  have key := QU_cert0 w r
  have hR : 0 ≤ QU w r * ((1/32) ^ 17 * (29 / 4)) := by
    rw [key]
    generalize w - 0 = x at *
    generalize 1/32 - w = y at *
    generalize 7 / 2 - r = u at *
    generalize r + 15 / 4 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma QU_cert1 (w r : ℝ) :
    QU w r * ((1/32) ^ 17 * (29 / 4)) =
      (4966437094524710545246232887485/38685626227668133590597632 * (7 / 2 - r) + 9426089872816596025628126795757/38685626227668133590597632 * (r + 15 / 4)) * (w - 1/32) ^ 0 * (1/16 - w) ^ 17 +
      (48926231846915697060667520739325/19342813113834066795298816 * (7 / 2 - r) + 84965423901382874746594878831149/19342813113834066795298816 * (r + 15 / 4)) * (w - 1/32) ^ 1 * (1/16 - w) ^ 16 +
      (28190710779921345435825945742445/1208925819614629174706176 * (7 / 2 - r) + 44897957718532331953681282107037/1208925819614629174706176 * (r + 15 / 4)) * (w - 1/32) ^ 2 * (1/16 - w) ^ 15 +
      (80788787933144786056134132175185/604462909807314587353088 * (7 / 2 - r) + 118256933015518539472063604431937/604462909807314587353088 * (r + 15 / 4)) * (w - 1/32) ^ 3 * (1/16 - w) ^ 14 +
      (322563289261474969809418396080775/604462909807314587353088 * (7 / 2 - r) + 434816278873433895898252121644823/604462909807314587353088 * (r + 15 / 4)) * (w - 1/32) ^ 4 * (1/16 - w) ^ 13 +
      (476222151109754443561636094711855/302231454903657293676544 * (7 / 2 - r) + 592246505048931045920913656901439/302231454903657293676544 * (r + 15 / 4)) * (w - 1/32) ^ 5 * (1/16 - w) ^ 12 +
      (269299967549113780553074588317695/75557863725914323419136 * (7 / 2 - r) + 309490515935602967855904279594767/75557863725914323419136 * (r + 15 / 4)) * (w - 1/32) ^ 6 * (1/16 - w) ^ 11 +
      (238395999794656955813157375807155/37778931862957161709568 * (7 / 2 - r) + 253558236987761335832825085192067/37778931862957161709568 * (r + 15 / 4)) * (w - 1/32) ^ 7 * (1/16 - w) ^ 10 +
      (669115802801678805385068715094095/75557863725914323419136 * (7 / 2 - r) + 659531519945625186494395403658335/75557863725914323419136 * (r + 15 / 4)) * (w - 1/32) ^ 8 * (1/16 - w) ^ 9 +
      (374376986600732213169920458730015/37778931862957161709568 * (7 / 2 - r) + 342396860320386733979504860395055/37778931862957161709568 * (r + 15 / 4)) * (w - 1/32) ^ 9 * (1/16 - w) ^ 8 +
      (41766026598287166170578223350115/4722366482869645213696 * (7 / 2 - r) + 35482061784356054266407498695219/4722366482869645213696 * (r + 15 / 4)) * (w - 1/32) ^ 10 * (1/16 - w) ^ 7 +
      (14783585968710393938479886320655/2361183241434822606848 * (7 / 2 - r) + 11677817644797637787509226654495/2361183241434822606848 * (r + 15 / 4)) * (w - 1/32) ^ 11 * (1/16 - w) ^ 6 +
      (8201265536731449903004246189535/2361183241434822606848 * (7 / 2 - r) + 6029023330670079566694949856495/2361183241434822606848 * (r + 15 / 4)) * (w - 1/32) ^ 12 * (1/16 - w) ^ 5 +
      (1745554162217603340983236826455/1180591620717411303424 * (7 / 2 - r) + 1195177855083326838115819696615/1180591620717411303424 * (r + 15 / 4)) * (w - 1/32) ^ 13 * (1/16 - w) ^ 4 +
      (137674624039713140909574471265/295147905179352825856 * (7 / 2 - r) + 87861771016601750419872104785/295147905179352825856 * (r + 15 / 4)) * (w - 1/32) ^ 14 * (1/16 - w) ^ 3 +
      (15169011889069536754809006365/147573952589676412928 * (7 / 2 - r) + 9028847965030797752608459597/147573952589676412928 * (r + 15 / 4)) * (w - 1/32) ^ 15 * (1/16 - w) ^ 2 +
      (8339537978753211159640325005/590295810358705651712 * (7 / 2 - r) + 4632335539127743908107044285/590295810358705651712 * (r + 15 / 4)) * (w - 1/32) ^ 16 * (1/16 - w) ^ 1 +
      (269178700177466125177594925/295147905179352825856 * (7 / 2 - r) + 139608126795820472124146525/295147905179352825856 * (r + 15 / 4)) * (w - 1/32) ^ 17 * (1/16 - w) ^ 0 := by
  simp only [QU]
  ring

lemma QU_piece1 {w r : ℝ} (h0 : 1/32 ≤ w) (h1 : w ≤ 1/16) (hr1 : -15 / 4 ≤ r) (hr2 : r ≤ 7 / 2) :
    0 ≤ QU w r := by
  have hp : (0 : ℝ) < (1/32) ^ 17 * (29 / 4) := by norm_num
  have hx : 0 ≤ w - 1/32 := by linarith
  have hy : 0 ≤ 1/16 - w := by linarith
  have hu : 0 ≤ 7 / 2 - r := by linarith
  have hv : 0 ≤ r + 15 / 4 := by linarith
  have key := QU_cert1 w r
  have hR : 0 ≤ QU w r * ((1/32) ^ 17 * (29 / 4)) := by
    rw [key]
    generalize w - 1/32 = x at *
    generalize 1/16 - w = y at *
    generalize 7 / 2 - r = u at *
    generalize r + 15 / 4 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp


lemma QU_cert2 (w r : ℝ) :
    QU w r * ((1/16) ^ 17 * (29 / 4)) =
      (269178700177466125177594925/295147905179352825856 * (7 / 2 - r) + 139608126795820472124146525/295147905179352825856 * (r + 15 / 4)) * (w - 1/16) ^ 0 * (1/8 - w) ^ 17 +
      (2694287865148780612208508085/147573952589676412928 * (7 / 2 - r) + 1243839463729550085112214245/147573952589676412928 * (r + 15 / 4)) * (w - 1/16) ^ 1 * (1/8 - w) ^ 16 +
      (1579031285925646737284769965/9223372036854775808 * (7 / 2 - r) + 648719532506216634740153053/9223372036854775808 * (r + 15 / 4)) * (w - 1/16) ^ 2 * (1/8 - w) ^ 15 +
      (4607300093002157973495911545/4611686018427387904 * (7 / 2 - r) + 1683967577993338047246734185/4611686018427387904 * (r + 15 / 4)) * (w - 1/16) ^ 3 * (1/8 - w) ^ 14 +
      (18745756786810355666360135095/4611686018427387904 * (7 / 2 - r) + 6093567288667702290947869255/4611686018427387904 * (r + 15 / 4)) * (w - 1/16) ^ 4 * (1/8 - w) ^ 13 +
      (28224645925222487670586757495/2305843009213693952 * (7 / 2 - r) + 8157091620353958804922864775/2305843009213693952 * (r + 15 / 4)) * (w - 1/16) ^ 5 * (1/8 - w) ^ 12 +
      (16288596903387973368443914655/576460752303423488 * (7 / 2 - r) + 4184058885877390947212001455/576460752303423488 * (r + 15 / 4)) * (w - 1/16) ^ 6 * (1/8 - w) ^ 11 +
      (14724308177643461029210272395/288230376151711744 * (7 / 2 - r) + 3360922692805243066569770843/288230376151711744 * (r + 15 / 4)) * (w - 1/16) ^ 7 * (1/8 - w) ^ 10 +
      (42223229179966585458664210655/576460752303423488 * (7 / 2 - r) + 8563402216718007852126227695/576460752303423488 * (r + 15 / 4)) * (w - 1/16) ^ 8 * (1/8 - w) ^ 9 +
      (24147248342385233148254635975/288230376151711744 * (7 / 2 - r) + 4351987232542168170235027415/288230376151711744 * (r + 15 / 4)) * (w - 1/16) ^ 9 * (1/8 - w) ^ 8 +
      (2754579300806313733653443555/36028797018963968 * (7 / 2 - r) + 441352489795795334047775923/36028797018963968 * (r + 15 / 4)) * (w - 1/16) ^ 10 * (1/8 - w) ^ 7 +
      (997296742591894206778799015/18014398509481984 * (7 / 2 - r) + 142176862238713148709750455/18014398509481984 * (r + 15 / 4)) * (w - 1/16) ^ 11 * (1/8 - w) ^ 6 +
      (566047281566282840012786255/18014398509481984 * (7 / 2 - r) + 71900055355185029699756383/18014398509481984 * (r + 15 / 4)) * (w - 1/16) ^ 12 * (1/8 - w) ^ 5 +
      (123289201547029996404728095/9007199254740992 * (7 / 2 - r) + 13981971416232798095493551/9007199254740992 * (r + 15 / 4)) * (w - 1/16) ^ 13 * (1/8 - w) ^ 4 +
      (9952631438155167842088705/2251799813685248 * (7 / 2 - r) + 1010671430011073415942641/2251799813685248 * (r + 15 / 4)) * (w - 1/16) ^ 14 * (1/8 - w) ^ 3 +
      (1122503122619134103627525/1125899906842624 * (7 / 2 - r) + 102468586475094083734837/1125899906842624 * (r + 15 / 4)) * (w - 1/16) ^ 15 * (1/8 - w) ^ 2 +
      (631764896385624643604605/4503599627370496 * (7 / 2 - r) + 52108058880583653843629/4503599627370496 * (r + 15 / 4)) * (w - 1/16) ^ 16 * (1/8 - w) ^ 1 +
      (20876558433966286789605/2251799813685248 * (7 / 2 - r) + 1565831291808656662293/2251799813685248 * (r + 15 / 4)) * (w - 1/16) ^ 17 * (1/8 - w) ^ 0 := by
  simp only [QU]
  ring

lemma QU_piece2 {w r : ℝ} (h0 : 1/16 ≤ w) (h1 : w ≤ 1/8) (hr1 : -15 / 4 ≤ r) (hr2 : r ≤ 7 / 2) :
    0 ≤ QU w r := by
  have hp : (0 : ℝ) < (1/16) ^ 17 * (29 / 4) := by norm_num
  have hx : 0 ≤ w - 1/16 := by linarith
  have hy : 0 ≤ 1/8 - w := by linarith
  have hu : 0 ≤ 7 / 2 - r := by linarith
  have hv : 0 ≤ r + 15 / 4 := by linarith
  have key := QU_cert2 w r
  have hR : 0 ≤ QU w r * ((1/16) ^ 17 * (29 / 4)) := by
    rw [key]
    generalize w - 1/16 = x at *
    generalize 1/8 - w = y at *
    generalize 7 / 2 - r = u at *
    generalize r + 15 / 4 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma QU_cert3 (w r : ℝ) :
    QU w r * ((1/8) ^ 17 * (29 / 4)) =
      (20876558433966286789605/2251799813685248 * (7 / 2 - r) + 1565831291808656662293/2251799813685248 * (r + 15 / 4)) * (w - 1/8) ^ 0 * (1/4 - w) ^ 17 +
      (216469791873327991332625/1125899906842624 * (7 / 2 - r) + 13874668500828917966657/1125899906842624 * (r + 15 / 4)) * (w - 1/8) ^ 1 * (1/4 - w) ^ 16 +
      (131506796175557030202365/70368744177664 * (7 / 2 - r) + 7348105209579157500973/70368744177664 * (r + 15 / 4)) * (w - 1/8) ^ 2 * (1/4 - w) ^ 15 +
      (397931209199896014583965/35184372088832 * (7 / 2 - r) + 19926228398779265399693/35184372088832 * (r + 15 / 4)) * (w - 1/8) ^ 3 * (1/4 - w) ^ 14 +
      (1679592992468962032806575/35184372088832 * (7 / 2 - r) + 77998517083902857840447/35184372088832 * (r + 15 / 4)) * (w - 1/8) ^ 4 * (1/4 - w) ^ 13 +
      (2623889768271602398311995/17592186044416 * (7 / 2 - r) + 117392256778404275446603/17592186044416 * (r + 15 / 4)) * (w - 1/8) ^ 5 * (1/4 - w) ^ 12 +
      (1571228783048741635488095/4398046511104 * (7 / 2 - r) + 70341271858915947857519/4398046511104 * (r + 15 / 4)) * (w - 1/8) ^ 6 * (1/4 - w) ^ 11 +
      (1473680836455680627572295/2199023255552 * (7 / 2 - r) + 68283863197692500468503/2199023255552 * (r + 15 / 4)) * (w - 1/8) ^ 7 * (1/4 - w) ^ 10 +
      (4383927624012279819342055/4398046511104 * (7 / 2 - r) + 216001334734014385352951/4398046511104 * (r + 15 / 4)) * (w - 1/8) ^ 8 * (1/4 - w) ^ 9 +
      (2600248264405961454415835/2199023255552 * (7 / 2 - r) + 138910517537436472227307/2199023255552 * (r + 15 / 4)) * (w - 1/8) ^ 9 * (1/4 - w) ^ 8 +
      (307535456356115688070835/274877906944 * (7 / 2 - r) + 18037228435746300975491/274877906944 * (r + 15 / 4)) * (w - 1/8) ^ 10 * (1/4 - w) ^ 7 +
      (115394296945502950944035/137438953472 * (7 / 2 - r) + 7481614206571709465651/137438953472 * (r + 15 / 4)) * (w - 1/8) ^ 11 * (1/4 - w) ^ 6 +
      (67847445742004627409575/137438953472 * (7 / 2 - r) + 4875905389395065743799/137438953472 * (r + 15 / 4)) * (w - 1/8) ^ 12 * (1/4 - w) ^ 5 +
      (15300458970382832893795/68719476736 * (7 / 2 - r) + 1218607682600157161971/68719476736 * (r + 15 / 4)) * (w - 1/8) ^ 13 * (1/4 - w) ^ 4 +
      (1278126384801504391585/17179869184 * (7 / 2 - r) + 112586611557873471121/17179869184 * (r + 15 / 4)) * (w - 1/8) ^ 14 * (1/4 - w) ^ 3 +
      (149080407755594656745/8589934592 * (7 / 2 - r) + 14477989062746331673/8589934592 * (r + 15 / 4)) * (w - 1/8) ^ 15 * (1/4 - w) ^ 2 +
      (86718477157615468405/34359738368 * (7 / 2 - r) + 9249526171806410149/34359738368 * (r + 15 / 4)) * (w - 1/8) ^ 16 * (1/4 - w) ^ 1 +
      (2959727496200006465/17179869184 * (7 / 2 - r) + 345299118280396913/17179869184 * (r + 15 / 4)) * (w - 1/8) ^ 17 * (1/4 - w) ^ 0 := by
  simp only [QU]
  ring

lemma QU_piece3 {w r : ℝ} (h0 : 1/8 ≤ w) (h1 : w ≤ 1/4) (hr1 : -15 / 4 ≤ r) (hr2 : r ≤ 7 / 2) :
    0 ≤ QU w r := by
  have hp : (0 : ℝ) < (1/8) ^ 17 * (29 / 4) := by norm_num
  have hx : 0 ≤ w - 1/8 := by linarith
  have hy : 0 ≤ 1/4 - w := by linarith
  have hu : 0 ≤ 7 / 2 - r := by linarith
  have hv : 0 ≤ r + 15 / 4 := by linarith
  have key := QU_cert3 w r
  have hR : 0 ≤ QU w r * ((1/8) ^ 17 * (29 / 4)) := by
    rw [key]
    generalize w - 1/8 = x at *
    generalize 1/4 - w = y at *
    generalize 7 / 2 - r = u at *
    generalize r + 15 / 4 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp


lemma QU_cert4 (w r : ℝ) :
    QU w r * ((1/4) ^ 17 * (29 / 4)) =
      (2959727496200006465/17179869184 * (7 / 2 - r) + 345299118280396913/17179869184 * (r + 15 / 4)) * (w - 1/4) ^ 0 * (1/2 - w) ^ 17 +
      (32113812574292430655/8589934592 * (7 / 2 - r) + 4180364430246916207/8589934592 * (r + 15 / 4)) * (w - 1/4) ^ 1 * (1/2 - w) ^ 16 +
      (20401962932125708865/536870912 * (7 / 2 - r) + 2952899282202149617/536870912 * (r + 15 / 4)) * (w - 1/4) ^ 2 * (1/2 - w) ^ 15 +
      (64509018962647720555/268435456 * (7 / 2 - r) + 10337292440669624923/268435456 * (r + 15 / 4)) * (w - 1/4) ^ 3 * (1/2 - w) ^ 14 +
      (284252270543950391155/268435456 * (7 / 2 - r) + 50200857276553206787/268435456 * (r + 15 / 4)) * (w - 1/4) ^ 4 * (1/2 - w) ^ 13 +
      (463103087753341266245/134217728 * (7 / 2 - r) + 89719329782860280405/134217728 * (r + 15 / 4)) * (w - 1/4) ^ 5 * (1/2 - w) ^ 12 +
      (288868653763044371195/33554432 * (7 / 2 - r) + 61112378565746175371/33554432 * (r + 15 / 4)) * (w - 1/4) ^ 6 * (1/2 - w) ^ 11 +
      (281868878708347509665/16777216 * (7 / 2 - r) + 64832842351209813617/16777216 * (r + 15 / 4)) * (w - 1/4) ^ 7 * (1/2 - w) ^ 10 +
      (871174103080876076795/33554432 * (7 / 2 - r) + 216955950121959740683/33554432 * (r + 15 / 4)) * (w - 1/4) ^ 8 * (1/2 - w) ^ 9 +
      (536085762317167859125/16777216 * (7 / 2 - r) + 143988816603511932101/16777216 * (r + 15 / 4)) * (w - 1/4) ^ 9 * (1/2 - w) ^ 8 +
      (65681014870692723215/2097152 * (7 / 2 - r) + 18957551588013314143/2097152 * (r + 15 / 4)) * (w - 1/4) ^ 10 * (1/2 - w) ^ 7 +
      (25490042996769131765/1048576 * (7 / 2 - r) + 7879307193791314181/1048576 * (r + 15 / 4)) * (w - 1/4) ^ 11 * (1/2 - w) ^ 6 +
      (15475601722967353835/1048576 * (7 / 2 - r) + 5107024240701090043/1048576 * (r + 15 / 4)) * (w - 1/4) ^ 12 * (1/2 - w) ^ 5 +
      (3597514378872025405/524288 * (7 / 2 - r) + 1263706713598338509/524288 * (r + 15 / 4)) * (w - 1/4) ^ 13 * (1/2 - w) ^ 4 +
      (309229816981985445/131072 * (7 / 2 - r) + 115306236795481109/131072 * (r + 15 / 4)) * (w - 1/4) ^ 14 * (1/2 - w) ^ 3 +
      (37045098949329935/65536 * (7 / 2 - r) + 14625439107117631/65536 * (r + 15 / 4)) * (w - 1/4) ^ 15 * (1/2 - w) ^ 2 +
      (22089350207058385/262144 * (7 / 2 - r) + 9211120321366529/262144 * (r + 15 / 4)) * (w - 1/4) ^ 16 * (1/2 - w) ^ 1 +
      (771267016893135/131072 * (7 / 2 - r) + 338911886411007/131072 * (r + 15 / 4)) * (w - 1/4) ^ 17 * (1/2 - w) ^ 0 := by
  simp only [QU]
  ring

lemma QU_piece4 {w r : ℝ} (h0 : 1/4 ≤ w) (h1 : w ≤ 1/2) (hr1 : -15 / 4 ≤ r) (hr2 : r ≤ 7 / 2) :
    0 ≤ QU w r := by
  have hp : (0 : ℝ) < (1/4) ^ 17 * (29 / 4) := by norm_num
  have hx : 0 ≤ w - 1/4 := by linarith
  have hy : 0 ≤ 1/2 - w := by linarith
  have hu : 0 ≤ 7 / 2 - r := by linarith
  have hv : 0 ≤ r + 15 / 4 := by linarith
  have key := QU_cert4 w r
  have hR : 0 ≤ QU w r * ((1/4) ^ 17 * (29 / 4)) := by
    rw [key]
    generalize w - 1/4 = x at *
    generalize 1/2 - w = y at *
    generalize 7 / 2 - r = u at *
    generalize r + 15 / 4 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma QU_cert5 (w r : ℝ) :
    QU w r * ((1/2) ^ 17 * (29 / 4)) =
      (771267016893135/131072 * (7 / 2 - r) + 338911886411007/131072 * (r + 15 / 4)) * (w - 1/2) ^ 0 * (1 - w) ^ 17 +
      (4311316913622875/32768 * (7 / 2 - r) + 2018346471398707/32768 * (r + 15 / 4)) * (w - 1/2) ^ 1 * (1 - w) ^ 16 +
      (703526602863415/512 * (7 / 2 - r) + 350382368743829/512 * (r + 15 / 4)) * (w - 1/2) ^ 2 * (1 - w) ^ 15 +
      (1139024699646285/128 * (7 / 2 - r) + 602656710574937/128 * (r + 15 / 4)) * (w - 1/2) ^ 3 * (1 - w) ^ 14 +
      (160024031140475/4 * (7 / 2 - r) + 22457467225441 * (r + 15 / 4)) * (w - 1/2) ^ 4 * (1 - w) ^ 13 +
      (264866113155115/2 * (7 / 2 - r) + 157544945560607/2 * (r + 15 / 4)) * (w - 1/2) ^ 5 * (1 - w) ^ 12 +
      (334050354096020 * (7 / 2 - r) + 210276534602612 * (r + 15 / 4)) * (w - 1/2) ^ 6 * (1 - w) ^ 11 +
      (655297886473360 * (7 / 2 - r) + 435996928230224 * (r + 15 / 4)) * (w - 1/2) ^ 7 * (1 - w) ^ 10 +
      (1011109817801920 * (7 / 2 - r) + 710182447866560 * (r + 15 / 4)) * (w - 1/2) ^ 8 * (1 - w) ^ 9 +
      (1232575186958080 * (7 / 2 - r) + 912755543356160 * (r + 15 / 4)) * (w - 1/2) ^ 9 * (1 - w) ^ 8 +
      (1185107027517440 * (7 / 2 - r) + 923995855314944 * (r + 15 / 4)) * (w - 1/2) ^ 10 * (1 - w) ^ 7 +
      (891605142568960 * (7 / 2 - r) + 730774476390400 * (r + 15 / 4)) * (w - 1/2) ^ 11 * (1 - w) ^ 6 +
      (516808934686720 * (7 / 2 - r) + 444460698173440 * (r + 15 / 4)) * (w - 1/2) ^ 12 * (1 - w) ^ 5 +
      (224910030929920 * (7 / 2 - r) + 202470231900160 * (r + 15 / 4)) * (w - 1/2) ^ 13 * (1 - w) ^ 4 +
      (70461203415040 * (7 / 2 - r) + 66169927106560 * (r + 15 / 4)) * (w - 1/2) ^ 14 * (1 - w) ^ 3 +
      (14797168967680 * (7 / 2 - r) + 14415722184704 * (r + 15 / 4)) * (w - 1/2) ^ 15 * (1 - w) ^ 2 +
      (1819321303040 * (7 / 2 - r) + 1819321303040 * (r + 15 / 4)) * (w - 1/2) ^ 16 * (1 - w) ^ 1 +
      (93952409600 * (7 / 2 - r) + 93952409600 * (r + 15 / 4)) * (w - 1/2) ^ 17 * (1 - w) ^ 0 := by
  simp only [QU]
  ring

lemma QU_piece5 {w r : ℝ} (h0 : 1/2 ≤ w) (h1 : w ≤ 1) (hr1 : -15 / 4 ≤ r) (hr2 : r ≤ 7 / 2) :
    0 ≤ QU w r := by
  have hp : (0 : ℝ) < (1/2) ^ 17 * (29 / 4) := by norm_num
  have hx : 0 ≤ w - 1/2 := by linarith
  have hy : 0 ≤ 1 - w := by linarith
  have hu : 0 ≤ 7 / 2 - r := by linarith
  have hv : 0 ≤ r + 15 / 4 := by linarith
  have key := QU_cert5 w r
  have hR : 0 ≤ QU w r * ((1/2) ^ 17 * (29 / 4)) := by
    rw [key]
    generalize w - 1/2 = x at *
    generalize 1 - w = y at *
    generalize 7 / 2 - r = u at *
    generalize r + 15 / 4 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp



lemma Nfun_bW (ε r x : ℝ) (hε : ε ≠ 0) :
    Nfun (9 / (64 * ε ^ 2)) (r * (9 / (64 * ε ^ 2))) (bW ε) x
      = ε ^ 2 * EU (Th (8 * ε) x) (Th ε x) r := by
  simp only [Nfun, hub_bW, d1_bW, d2_bW, d3_bW, EU]
  field_simp
  ring

lemma EU_eq (T r : ℝ) :
    EU (N8U T / D8U T) T r * (750 * D8U T ^ 4) = 7 * (1 - T ^ 2) * QU (T ^ 2) r := by
  have hD := (D8U_pos T).ne'
  unfold N8U D8U at *
  simp only [EU, QU]
  field_simp
  ring

lemma QU_nonneg {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1) (hr1 : -15 / 4 ≤ r) (hr2 : r ≤ 7 / 2) :
    0 ≤ QU w r := by
  rcases le_total w (1 / 32) with h | h
  · exact QU_piece0 h0 h hr1 hr2
  rcases le_total w (1 / 16) with h' | h'
  · exact QU_piece1 h h' hr1 hr2
  rcases le_total w (1 / 8) with h'' | h''
  · exact QU_piece2 h' h'' hr1 hr2
  rcases le_total w (1 / 4) with h3 | h3
  · exact QU_piece3 h'' h3 hr1 hr2
  rcases le_total w (1 / 2) with h4 | h4
  · exact QU_piece4 h3 h4 hr1 hr2
  · exact QU_piece5 h4 h1 hr1 hr2

lemma Nfun_bW_nonneg {ε r : ℝ} (hε : 0 < ε) (hr1 : -15 / 4 ≤ r) (hr2 : r ≤ 7 / 2) (x : ℝ) :
    0 ≤ Nfun (9 / (64 * ε ^ 2)) (r * (9 / (64 * ε ^ 2))) (bW ε) x := by
  rw [Nfun_bW ε r x hε.ne', Th_eight]
  have hT := Th_sq_lt ε x
  generalize Th ε x = T at *
  have hD := D8U_pos T
  have key := EU_eq T r
  have hQ := QU_nonneg (sq_nonneg T) hT.le hr1 hr2
  have h7 : 0 ≤ 7 * (1 - T ^ 2) * QU (T ^ 2) r :=
    mul_nonneg (mul_nonneg (by norm_num) (by linarith)) hQ
  have hp : 0 < 750 * D8U T ^ 4 := by positivity
  rw [← key] at h7
  exact mul_nonneg (sq_nonneg ε) (nonneg_of_mul_nonneg_left h7 hp)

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

/-- **Static ANEC kernel.** A profile `b ≥ 1` with `b' = K b`, `K → 0` at both ends, `K ≢ 0`, and
`|K'| ≤ q` for the derivative `q` of a bounded function; `τ` the coordinate `x¹` along a null ray in
its affine parameter (`τ' = 1/b(τ)`). Then `R_kk = −2 K'/b²` is integrable along the ray and its
integral is negative. Identity: with `Φ = −2K/b`, `−2K'/b = Φ' − 2K²/b`. -/
theorem anec_neg_static {b K K1 Q q τ : ℝ → ℝ} {CQ t0 : ℝ}
    (h1 : ∀ t, 1 ≤ b t) (hdb : ∀ t, HasDerivAt b (K t * b t) t)
    (hK : ∀ t, HasDerivAt K (K1 t) t) (hK1c : Continuous K1)
    (hQ : ∀ t, HasDerivAt Q (q t) t) (hQb : ∀ t, |Q t| ≤ CQ) (hdom : ∀ t, |K1 t| ≤ q t)
    (hKtop : Filter.Tendsto K Filter.atTop (nhds 0))
    (hKbot : Filter.Tendsto K Filter.atBot (nhds 0)) (hK0 : K t0 ≠ 0)
    (hτ : ∀ l, HasDerivAt τ (1 / b (τ l)) l) (htop : Filter.Tendsto τ Filter.atTop Filter.atTop)
    (hbot : Filter.Tendsto τ Filter.atBot Filter.atBot) :
    Integrable (fun l => -2 * K1 (τ l) / b (τ l) ^ 2) ∧
      (∫ l, -2 * K1 (τ l) / b (τ l) ^ 2) < 0 := by
  have hb0 : ∀ t, 0 < b t := fun t => lt_of_lt_of_le one_pos (h1 t)
  have hbc : Continuous b := continuous_iff_continuousAt.2 fun t => (hdb t).continuousAt
  have hτc : Continuous τ := continuous_iff_continuousAt.2 fun l => (hτ l).continuousAt
  have hq0 : ∀ t, 0 ≤ q t := fun t => (abs_nonneg _).trans (hdom t)
  have hG : ∀ l, HasDerivAt (fun l => Q (τ l)) (q (τ l) / b (τ l)) l := fun l =>
    ((hQ (τ l)).comp l (hτ l)).congr_deriv (by ring)
  have hnn : ∀ l, 0 ≤ q (τ l) / b (τ l) := fun l => div_nonneg (hq0 _) (hb0 _).le
  have hmaj : Integrable (fun l => q (τ l) / b (τ l)) :=
    integrable_of_deriv_bdd hG hnn (fun l => hQb (τ l))
  have hfc : Continuous (fun l => -2 * K1 (τ l) / b (τ l) ^ 2) := by
    have hden : Continuous fun l => b (τ l) ^ 2 := (hbc.comp hτc).pow 2
    exact (continuous_const.mul (hK1c.comp hτc)).div hden
      (fun l => pow_ne_zero 2 (hb0 _).ne')
  have hint : Integrable (fun l => -2 * K1 (τ l) / b (τ l) ^ 2) := by
    refine Integrable.mono' (hmaj.const_mul 2) hfc.aestronglyMeasurable
      (Filter.Eventually.of_forall fun l => ?_)
    have hbl := hb0 (τ l)
    have hb1 := h1 (τ l)
    have hd := hdom (τ l)
    rw [Real.norm_eq_abs, abs_div, abs_mul, abs_of_pos (by positivity : (0:ℝ) < b (τ l) ^ 2)]
    have e2 : |(-2 : ℝ)| = 2 := by norm_num
    rw [e2, div_le_iff₀ (by positivity)]
    have hq := hq0 (τ l)
    have : q (τ l) / b (τ l) * b (τ l) ^ 2 = q (τ l) * b (τ l) := by field_simp; try ring
    nlinarith [mul_le_mul_of_nonneg_left hb1 hq]
  refine ⟨hint, ?_⟩
  set f : ℝ → ℝ := fun l => -2 * K1 (τ l) / b (τ l) ^ 2 with hf
  set Φ : ℝ → ℝ := fun t => -2 * K t / b t with hΦ
  have hΦd : ∀ t, HasDerivAt Φ (-2 * K1 t / b t + 2 * (K t ^ 2 / b t)) t := fun t => by
    have hbn := (hb0 t).ne'
    refine (((hK t).const_mul (-2)).div (hdb t) hbn).congr_deriv ?_
    field_simp
    ring
  set g : ℝ → ℝ := fun l => 2 * (K (τ l) ^ 2 / b (τ l)) / b (τ l) with hg
  have hFd : ∀ l, HasDerivAt (fun l => Φ (τ l)) (f l + g l) l := fun l => by
    refine ((hΦd (τ l)).comp l (hτ l)).congr_deriv ?_
    have hbn := (hb0 (τ l)).ne'
    simp only [hf, hg]
    field_simp
    try ring
  have hg0 : ∀ l, 0 ≤ g l := fun l => by
    have := hb0 (τ l)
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
      (fun l => by rw [(hMd l).deriv]; exact hg0 l)
  have hΦb : ∀ t, ‖Φ t‖ ≤ 2 * ‖K t‖ := fun t => by
    have hbt := hb0 t
    have hb1 := h1 t
    simp only [hΦ, Real.norm_eq_abs, abs_div, abs_mul, abs_of_pos hbt]
    have e2 : |(-2 : ℝ)| = 2 := by norm_num
    rw [e2, div_le_iff₀ hbt]
    nlinarith [abs_nonneg (K t)]
  have hΦtop : Filter.Tendsto Φ Filter.atTop (nhds 0) := by
    refine squeeze_zero_norm hΦb ?_
    simpa using (hKtop.norm.const_mul 2)
  have hΦbot : Filter.Tendsto Φ Filter.atBot (nhds 0) := by
    refine squeeze_zero_norm hΦb ?_
    simpa using (hKbot.norm.const_mul 2)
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
  have hI0 : (∫ x, f x) ≤ 0 := by
    have := hDle 0
    rw [neg_zero, sub_self] at this
    linarith
  rcases hI0.lt_or_eq with h | h
  · exact h
  · exfalso
    have key : ∀ p : ℝ, 0 ≤ p → M p = M (-p) := fun p hp => by
      have h1' := hDle p
      have h2' : M (-p) ≤ M p := hMmono (by linarith)
      rw [h] at h1'
      linarith
    have hconst : ∀ l, M l = M 0 := by
      intro l
      rcases le_total 0 l with hl | hl
      · have h1' := key l hl
        have h2' : M (-l) ≤ M 0 := hMmono (by linarith)
        have h3' : M 0 ≤ M l := hMmono hl
        linarith
      · have h1' := key (-l) (by linarith)
        rw [neg_neg] at h1'
        have h2' : M l ≤ M 0 := hMmono hl
        have h3' : M 0 ≤ M (-l) := hMmono (by linarith)
        linarith
    have hgz : ∀ l, g l = 0 := fun l => by
      have h1' : HasDerivAt M 0 l := by
        have e : M = fun _ => M 0 := funext hconst
        rw [e]
        exact hasDerivAt_const l _
      exact (hMd l).unique h1'
    have hsurj : Function.Surjective τ := hτc.surjective htop hbot
    obtain ⟨l, hl⟩ := hsurj t0
    have h0 := hgz l
    simp only [hg, hl] at h0
    have hbt := hb0 t0
    have : K t0 ^ 2 = 0 := by
      field_simp at h0
      nlinarith [sq_nonneg (K t0)]
    exact hK0 (pow_eq_zero_iff two_ne_zero |>.mp this)

/-! ### U. Static charts with bounded profile are globally hyperbolic -/

lemma cauchyTime_stat {b : ℝ → ℝ} {B : ℝ} (hpos : ∀ t, 0 < b t) (hB : ∀ t, b t ≤ B) :
    CauchyTime (stat b) := by
  have hC : 1 < B + 1 := by linarith [hpos 0, hB 0]
  intro γ hcaus
  have hmono : StrictMono (fun s => γ s 0) := causal_time_mono hcaus
  have hb : ∀ s, 0 < vel γ s 0 → (∑ i, ∑ j, stat b (γ s) i j * vel γ s i * vel γ s j ≤ 0) →
      ∀ i : Fin 4, i ≠ 0 → (1 / (B + 1)) ^ 2 * vel γ s i ^ 2 ≤ vel γ s 0 ^ 2 := by
    intro s hv0 hm i hi0
    have e : (∑ i, ∑ j, stat b (γ s) i j * vel γ s i * vel γ s j)
        = -(b (γ s 1) ^ 2 * vel γ s 0 ^ 2) + vel γ s 1 ^ 2 + b (γ s 1) ^ 2 *
          (vel γ s 2 ^ 2 + vel γ s 3 ^ 2) := by
      simp [stat_apply, gS, Fin.sum_univ_four]
      ring
    rw [e] at hm
    have hbp := hpos (γ s 1)
    have hbB : b (γ s 1) ≤ B + 1 := by linarith [hB (γ s 1)]
    have hb2 : b (γ s 1) ^ 2 ≤ (B + 1) ^ 2 := pow_le_pow_left₀ hbp.le hbB 2
    have p2 := sq_nonneg (vel γ s 2)
    have p3 := sq_nonneg (vel γ s 3)
    have p0 := sq_nonneg (vel γ s 0)
    have hbsq : 0 < b (γ s 1) ^ 2 := by positivity
    have hC1 : 1 ≤ (B + 1) ^ 2 := by nlinarith
    have h23 : vel γ s 2 ^ 2 + vel γ s 3 ^ 2 ≤ vel γ s 0 ^ 2 := by
      have h2 : b (γ s 1) ^ 2 * (vel γ s 2 ^ 2 + vel γ s 3 ^ 2)
          ≤ b (γ s 1) ^ 2 * vel γ s 0 ^ 2 := by nlinarith [sq_nonneg (vel γ s 1)]
      exact le_of_mul_le_mul_left h2 hbsq
    have hall : vel γ s i ^ 2 ≤ (B + 1) ^ 2 * vel γ s 0 ^ 2 := by
      fin_cases i
      · exact absurd rfl hi0
      · show vel γ s 1 ^ 2 ≤ _
        nlinarith [mul_nonneg hbsq.le (add_nonneg p2 p3), mul_le_mul_of_nonneg_right hb2 p0]
      · show vel γ s 2 ^ 2 ≤ _
        nlinarith
      · show vel γ s 3 ^ 2 ≤ _
        nlinarith
    have hCp : 0 < (B + 1) ^ 2 := by positivity
    rw [div_pow, one_pow, div_mul_eq_mul_div, one_mul, div_le_iff₀ hCp]
    linarith [mul_comm (vel γ s 0 ^ 2) ((B + 1) ^ 2)]
  have hlip : ∀ i : Fin 4, i ≠ 0 → ∀ s₁ s₂, s₁ ≤ s₂ →
      |γ s₂ i - γ s₁ i| ≤ 1 / (1 / (B + 1)) * (γ s₂ 0 - γ s₁ 0) := by
    intro i hi s₁ s₂ h12
    rcases eq_or_lt_of_le h12 with rfl | hlt
    · simp
    obtain ⟨hac, hae⟩ := hcaus s₁ s₂ hlt
    refine causal_lip h12 (hac 0) (hac i) ?_
    filter_upwards [hae] with s hs hsI
    obtain ⟨hv0, hm⟩ := hs hsI
    exact abs_le_of_sq_bound (by positivity) hv0.le (hb s hv0 hm i hi)
  constructor
  · intro hB'
    exact endpoint_top hmono.monotone hB' (C := fun _ => 1 / (1 / (B + 1)))
      (fun _ => by positivity) 0 (fun i hi s₁ s₂ _ h12 => hlip i hi s₁ s₂ h12)
  · intro hB'
    exact endpoint_bot hmono.monotone hB' (C := fun _ => 1 / (1 / (B + 1)))
      (fun _ => by positivity) 0 (fun i hi s₁ s₂ h12 _ => hlip i hi s₁ s₂ h12)

/-! ### W. Bounds along the profile, the witness, the root theorem -/

lemma D_props {T : ℝ} (h : T ^ 2 < 1) :
    (2 * T / (1 + T ^ 2)) ^ 2 < 1 ∧ T ^ 2 ≤ (2 * T / (1 + T ^ 2)) ^ 2 ∧
      2 * T / (1 + T ^ 2) = T * (2 / (1 + T ^ 2)) := by
  have h1 : 0 < 1 + T ^ 2 := by positivity
  refine ⟨?_, ?_, by ring⟩
  · rw [div_pow, div_lt_one (by positivity)]
    nlinarith [sq_nonneg (1 - T ^ 2), sq_nonneg T]
  · rw [div_pow, le_div_iff₀ (by positivity)]
    nlinarith [sq_nonneg T, mul_nonneg (sq_nonneg T) (sq_nonneg T)]

lemma Th8_props (c t : ℝ) :
    Th c t ^ 2 ≤ Th (8 * c) t ^ 2 ∧ 0 ≤ Th c t * Th (8 * c) t := by
  rw [show 8 * c = 2 * (2 * (2 * c)) by ring, Th_two, Th_two, Th_two]
  have h0 := Th_sq_lt c t
  generalize Th c t = T at *
  obtain ⟨a1, a2, a3⟩ := D_props h0
  set T2 := 2 * T / (1 + T ^ 2) with hT2
  obtain ⟨b1, b2, b3⟩ := D_props a1
  set T4 := 2 * T2 / (1 + T2 ^ 2) with hT4
  obtain ⟨c1, c2, c3⟩ := D_props b1
  have p1 : 0 < 2 / (1 + T ^ 2) := by positivity
  have p2 : 0 < 2 / (1 + T2 ^ 2) := by positivity
  have p3 : 0 < 2 / (1 + T4 ^ 2) := by positivity
  refine ⟨le_trans a2 (le_trans b2 c2), ?_⟩
  have hTT2 : 0 ≤ T * T2 := by rw [a3, ← mul_assoc]; exact mul_nonneg (mul_self_nonneg T) p1.le
  have hTT4 : 0 ≤ T * T4 := by rw [b3, ← mul_assoc]; exact mul_nonneg hTT2 p2.le
  rw [c3, ← mul_assoc]
  exact mul_nonneg hTT4 p3.le

lemma KW_abs (c t : ℝ) : |Th (8 * c) t - Th c t| ≤ 1 - Th c t ^ 2 := by
  obtain ⟨h1, h2⟩ := Th8_props c t
  have h3 := Th_sq_lt (8 * c) t
  have h4 := Th_sq_lt c t
  generalize Th c t = T at *
  generalize Th (8 * c) t = S at *
  rw [abs_le]
  rcases le_total 0 T with hT | hT
  · rcases eq_or_lt_of_le hT with h | h
    · subst h
      constructor <;> nlinarith [sq_nonneg S]
    · have hS0 : 0 ≤ S := by
        by_contra hneg
        push_neg at hneg
        nlinarith [mul_pos h (neg_pos.mpr hneg)]
      have hS : T ≤ S := by
        by_contra hlt
        push_neg at hlt
        nlinarith [mul_pos (sub_pos.mpr hlt) (show 0 < T + S by linarith)]
      have hS1 : S ≤ 1 := by nlinarith
      constructor <;> nlinarith
  · rcases eq_or_lt_of_le hT with h | h
    · subst h
      constructor <;> nlinarith [sq_nonneg S]
    · have hS0 : S ≤ 0 := by
        by_contra hneg
        push_neg at hneg
        nlinarith [mul_pos (neg_pos.mpr h) hneg]
      have hS : S ≤ T := by
        by_contra hlt
        push_neg at hlt
        nlinarith [mul_pos (sub_pos.mpr hlt) (show 0 < -(T + S) by linarith)]
      have hS1 : -1 ≤ S := by nlinarith
      constructor <;> nlinarith

lemma one_sub_Th_sq_le (c t : ℝ) : 1 - Th c t ^ 2 ≤ 1 / (1 + (c * t) ^ 2) := by
  rw [one_sub_Th_sq]
  have hs : (c * t) ^ 2 ≤ Real.sinh (c * t) ^ 2 := by
    rcases le_total 0 (c * t) with h | h
    · have := Real.self_le_sinh_iff.mpr h
      nlinarith
    · have := Real.self_le_sinh_iff.mpr (neg_nonneg.mpr h)
      rw [Real.sinh_neg] at this
      nlinarith
  have hc := Real.cosh_sq (c * t)
  apply one_div_le_one_div_of_le (by positivity)
  linarith

lemma tendsto_inv_one_add_sq {c : ℝ} (hc : c ≠ 0) :
    Filter.Tendsto (fun t => 1 / (1 + (c * t) ^ 2)) Filter.atTop (nhds 0) ∧
      Filter.Tendsto (fun t => 1 / (1 + (c * t) ^ 2)) Filter.atBot (nhds 0) := by
  have hc2 : 0 < c ^ 2 := by positivity
  have htop : Filter.Tendsto (fun t => 1 + (c * t) ^ 2) Filter.atTop Filter.atTop := by
    have h := (Filter.tendsto_pow_atTop (two_ne_zero)).const_mul_atTop hc2
    refine Filter.tendsto_atTop_add_const_left _ 1 (h.congr fun t => ?_)
    ring
  have h1 : Filter.Tendsto (fun t => 1 / (1 + (c * t) ^ 2)) Filter.atTop (nhds 0) := by
    refine htop.inv_tendsto_atTop.congr fun t => ?_
    simp [one_div]
  refine ⟨h1, ?_⟩
  have := h1.comp Filter.tendsto_neg_atBot_atTop
  refine this.congr fun t => ?_
  simp only [Function.comp]
  ring

section
variable {ε : ℝ} (hε : 0 < ε)
include hε

/-- `K = b'/b` of the profile. -/
def KW (ε : ℝ) (t : ℝ) : ℝ := 56 / 15 * ε * (Th (8 * ε) t - Th ε t)

/-- `K'` of the profile. -/
def K1W (ε : ℝ) (t : ℝ) : ℝ := 56 / 15 * ε * (8 * ε * (1 - Th (8 * ε) t ^ 2) - ε * (1 - Th ε t ^ 2))

omit hε in
lemma hasDerivAt_KW (t : ℝ) : HasDerivAt (KW ε) (K1W ε t) t :=
  ((hasDerivAt_Th (8 * ε) t).sub (hasDerivAt_Th ε t)).const_mul (56 / 15 * ε)

omit hε in
lemma continuous_Th (c : ℝ) : Continuous (Th c) :=
  continuous_iff_continuousAt.2 fun t => (hasDerivAt_Th c t).continuousAt

omit hε in
lemma continuous_K1W : Continuous (K1W ε) := by
  unfold K1W
  have := continuous_Th (8 * ε)
  have := continuous_Th ε
  fun_prop

lemma K1W_abs (t : ℝ) : |K1W ε t| ≤ 9 * (56 / 15 * ε) * (ε * (1 - Th ε t ^ 2)) := by
  obtain ⟨h1, -⟩ := Th8_props ε t
  have h3 := Th_sq_lt (8 * ε) t
  have h4 := Th_sq_lt ε t
  unfold K1W
  generalize Th ε t = T at *
  generalize Th (8 * ε) t = S at *
  have hk : 0 < 56 / 15 * ε := by positivity
  rw [abs_mul, abs_of_pos hk,
    show 9 * (56 / 15 * ε) * (ε * (1 - T ^ 2)) = 56 / 15 * ε * (9 * (ε * (1 - T ^ 2))) by ring]
  apply mul_le_mul_of_nonneg_left _ hk.le
  rw [abs_le]
  constructor <;> nlinarith [mul_nonneg hε.le (by linarith : (0:ℝ) ≤ S ^ 2 - T ^ 2),
    mul_nonneg hε.le (by linarith : (0:ℝ) ≤ 1 - S ^ 2), mul_nonneg hε.le (by linarith : (0:ℝ) ≤ 1 - T ^ 2)]

lemma KW_bound (t : ℝ) : ‖KW ε t‖ ≤ 56 / 15 * ε * (1 / (1 + (ε * t) ^ 2)) := by
  have hk : 0 < 56 / 15 * ε := by positivity
  unfold KW
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos hk]
  exact mul_le_mul_of_nonneg_left ((KW_abs ε t).trans (one_sub_Th_sq_le ε t)) hk.le

lemma KW_tendsto : Filter.Tendsto (KW ε) Filter.atTop (nhds 0) ∧
    Filter.Tendsto (KW ε) Filter.atBot (nhds 0) := by
  obtain ⟨h1, h2⟩ := tendsto_inv_one_add_sq hε.ne'
  constructor
  · refine squeeze_zero_norm (KW_bound hε) ?_
    simpa using h1.const_mul (56 / 15 * ε)
  · refine squeeze_zero_norm (KW_bound hε) ?_
    simpa using h2.const_mul (56 / 15 * ε)

lemma KW_ne : KW ε 1 ≠ 0 := by
  intro h
  unfold KW at h
  have hk : 56 / 15 * ε ≠ 0 := by positivity
  have h' : Th (8 * ε) 1 = Th ε 1 := by
    have := (mul_eq_zero.mp h).resolve_left hk
    linarith
  rw [Th_eight] at h'
  have hT := Th_sq_lt ε 1
  have hpos : 0 < Th ε 1 := by
    unfold Th
    have := Real.cosh_pos (ε * 1)
    have : 0 < Real.sinh (ε * 1) := Real.sinh_pos_iff.mpr (by linarith)
    positivity
  generalize Th ε 1 = T at *
  have hD := D8U_pos T
  rw [div_eq_iff hD.ne'] at h'
  unfold N8U D8U at h'
  have hT2 : 0 < 1 - T ^ 2 := by linarith
  nlinarith [mul_pos hpos hT2, pow_pos hpos 3, pow_pos hpos 5, pow_pos hpos 7,
    mul_pos (pow_pos hpos 3) hT2, mul_pos (pow_pos hpos 5) hT2]

/-- The static witness refutes `MC[T, A_gh]` for any matter law admitting its Einstein tensor. -/
lemma static_counter_gh (T : MatterLaw) (hmem : Ein (stat (bW ε)) ∈ T (stat (bW ε))) :
    ¬ MC T A_gh := by
  have hb : ContDiff ℝ ∞ (bW ε) := bW_contDiff ε
  have h1 : ∀ t, 1 ≤ bW ε t := bW_ge ε
  have hpos : ∀ t, 0 < bW ε t := fun t => lt_of_lt_of_le one_pos (h1 t)
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau hb.continuous h1
  have hηc : Continuous (fun s => 1 / bW ε s) :=
    continuous_const.div hb.continuous (fun t => (hpos t).ne')
  have hη : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, 1 / bW ε s) (1 / bW ε t) t :=
    fun t => (hηc.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hξ : ∀ l, HasDerivAt (fun l => ∫ s in (0:ℝ)..(τ l), 1 / bW ε s) (1 / bW ε (τ l) ^ 2) l :=
    fun l => ((hη (τ l)).comp l (hτ l)).congr_deriv (by
      have := (hpos (τ l)).ne'
      field_simp)
  have hLip : LipschitzWith 1 (fun t => ∫ s in (0:ℝ)..t, 1 / bW ε s) := by
    refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hη t).differentiableAt) (fun t => ?_)
    rw [(hη t).deriv, ← NNReal.coe_le_coe, coe_nnnorm, Real.norm_eq_abs,
      abs_of_pos (by have := hpos t; positivity), NNReal.coe_one, div_le_one (hpos t)]
    exact h1 t
  have hach := achronal_stat (b := bW ε) (ζ := fun t => ∫ s in (0:ℝ)..t, 1 / bW ε s) (K := 1)
    hpos hη hLip (τ := τ) (ξ := fun l => ∫ s in (0:ℝ)..(τ l), 1 / bW ε s) (fun l => rfl)
  have hd1 : deriv (hub (bW ε)) = K1W ε := by
    rw [hub_bW, d1_bW]
    rfl
  have hal : along (Ein (stat (bW ε)))
      (fun l => ![(∫ s in (0:ℝ)..(τ l), 1 / bW ε s), τ l, 0, 0])
      = fun l => -2 * K1W ε (τ l) / bW ε (τ l) ^ 2 := by
    funext l
    rw [along_ein_curveS hb hpos hτ hξ l, hd1]
  have hdb : ∀ t, HasDerivAt (bW ε) (KW ε t * bW ε t) t := fun t =>
    (hasDerivAt_bW ε t).congr_deriv (by unfold KW; ring)
  have hQ : ∀ t, HasDerivAt (fun t => 9 * (56 / 15 * ε) * Th ε t)
      (9 * (56 / 15 * ε) * (ε * (1 - Th ε t ^ 2))) t :=
    fun t => (hasDerivAt_Th ε t).const_mul _
  have hQb : ∀ t, |9 * (56 / 15 * ε) * Th ε t| ≤ 9 * (56 / 15 * ε) := fun t => by
    have hk : 0 < 9 * (56 / 15 * ε) := by positivity
    rw [abs_mul, abs_of_pos hk]
    have := Th_abs ε t
    nlinarith
  obtain ⟨hKt, hKb⟩ := KW_tendsto hε
  obtain ⟨hint, hneg⟩ := anec_neg_static h1 hdb (hasDerivAt_KW) continuous_K1W hQ hQb
    (K1W_abs hε) hKt hKb (KW_ne hε) hτ htop hbot
  intro hMC
  have := hMC (stat (bW ε)) (Ein (stat (bW ε))) _ (isSpacetime_stat hb hpos) hmem
    (fun x i j => rfl) (cauchyTime_stat hpos (bW_le ε))
    (geodesic_curveS hb hpos hτ hξ) (null_curveS hpos hτ hξ) hach (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

end

theorem m2gh_static :
    ∀ α β : ℝ, α < 0 → 7 / 2 * α ≤ β → β ≤ -(15 / 4) * α → ¬ MC (T_anom α β) A_gh := by
  intro α β hα h1 h2
  have hs : 0 < Real.sqrt (-α) := Real.sqrt_pos.mpr (by linarith)
  have hsq : Real.sqrt (-α) ^ 2 = -α := Real.sq_sqrt (by linarith)
  set ε := 3 / (8 * Real.sqrt (-α)) with hεdef
  have hε : 0 < ε := by positivity
  have hA : -α = 9 / (64 * ε ^ 2) := by
    rw [hεdef, div_pow, mul_pow, hsq]
    have : α ≠ 0 := hα.ne
    field_simp
    ring
  have hr1 : -15 / 4 ≤ β / α := by
    rw [le_div_iff_of_neg hα]
    linarith
  have hr2 : β / α ≤ 7 / 2 := by
    rw [div_le_iff_of_neg hα]
    linarith
  have hB : -β = β / α * (9 / (64 * ε ^ 2)) := by
    rw [← hA]
    have hα0 : α ≠ 0 := hα.ne
    field_simp
  have hN : ∀ t, 0 ≤ Nfun (-α) (-β) (bW ε) t := fun t => by
    rw [hA, hB]
    exact Nfun_bW_nonneg hε hr1 hr2 t
  have hb := bW_contDiff ε
  have hpos : ∀ t, 0 < bW ε t := fun t => lt_of_lt_of_le one_pos (bW_ge ε t)
  exact static_counter_gh hε _ (ein_stat_mem_anom hb hpos hN)

end MasterConjecture
