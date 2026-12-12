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

/-! ### G. The classification clauses with witnesses -/

lemma clause_N1 (α β : ℝ) (hα : α ≠ 0) (hd : β + 9 * α ≠ 0) : ¬ MC (T_anom α β) A_true := by
  rcases lt_or_gt_of_ne hd with hd | hd
  · -- β + 9α < 0: static family
    have hd' : 0 < -β + 9 * -α := by linarith
    rcases lt_or_gt_of_ne hα with hα | hα
    · obtain ⟨h, m, hh, hm, h0, h1, -⟩ := params_pos (α := -α) (β := -β) (by linarith) hd'
      exact stat_family_nec hh hm h0 h1
    · obtain ⟨h, m, hh, hm, h0, h1⟩ := params_neg (α := -α) (β := -β) (by linarith) hd'
      exact stat_family_nec hh hm h0 h1
  · rcases lt_or_gt_of_ne hα with hα | hα
    · obtain ⟨h, m, hh, hm, h0, h1⟩ := params_neg hα hd
      exact frw_family_nec hh hm h0 h1
    · obtain ⟨h, m, hh, hm, h0, h1, -⟩ := params_pos hα hd
      exact frw_family_nec hh hm h0 h1

lemma clause_W1 (α β : ℝ) (hα : 0 < α) (h1 : -9 * α < β) (h2 : β ≤ 9 / 2 * α) :
    ¬ MC (T_anomW α β) A_true := by
  rcases le_or_gt β 0 with hβ | hβ
  · obtain ⟨h, m, hh, hm, h0, h1', hr⟩ := params_pos hα (by linarith : 0 < β + 9 * α)
    exact frw_family_wec hα hh hm h0 h1' hr
      (le_trans (mul_nonpos_of_nonpos_of_nonneg hβ (sq_nonneg h)) zero_le_one)
  · have hs : 0 < Real.sqrt β := Real.sqrt_pos.mpr hβ
    have hh : 0 < (Real.sqrt β)⁻¹ := inv_pos.mpr hs
    have hsq : β * ((Real.sqrt β)⁻¹) ^ 2 = 1 := by
      rw [inv_pow, Real.sq_sqrt hβ.le]
      field_simp
    set h := (Real.sqrt β)⁻¹ with hhdef
    have hA : 2 ≤ 9 * α * h ^ 2 := by
      have : 0 ≤ (9 * α - 2 * β) * h ^ 2 := mul_nonneg (by linarith) (sq_nonneg h)
      nlinarith
    refine frw_family_wec (h := h) (m := 3 * h / 2) hα hh (by positivity) ?_ ?_ (by linarith)
      hsq.le
    · have e : 4 * α * (3 * h / 2) * (3 * h - 3 * h / 2) = 9 * α * h ^ 2 := by ring
      rw [e]
      linarith
    · have e : 4 * α * (3 * h / 2) * (2 * (3 * h / 2) - 3 * h) = 0 := by ring
      rw [e]
      linarith

lemma clause_W2 (α β : ℝ) (hα : 0 < α) (hβ : β < -9 * α) : ¬ MC (T_anomW α β) A_true := by
  obtain ⟨h, m, hh, hm, h0, h1⟩ := params_neg (α := -α) (β := -β) (by linarith) (by linarith)
  have hp : 0 < α * m * h := by positivity
  have hp2 : 0 ≤ α * m ^ 2 := by positivity
  have t0 : 0 ≤ α * m * (4 * m - 9 * h) - 2 := by nlinarith
  have t2 : 1 + β * h ^ 2 ≤ 0 := by nlinarith
  refine stat_family_wec hh hm h0 h1 t0 ?_ t2
  have p1 : 0 ≤ h * m * (-2 + 4 * -β * h ^ 2 + 4 * -α * m * (2 * m - 3 * h)) :=
    mul_nonneg (mul_pos hh hm).le h1
  have p2 : 0 ≤ h ^ 2 * (4 * α * m ^ 2 - 6 * α * m * h - 1) :=
    mul_nonneg (sq_nonneg h) (by nlinarith)
  nlinarith

lemma clause_W3 (α β : ℝ) (hα : α < 0) (hβ : β < 0) : ¬ MC (T_anomW α β) A_true := by
  have ha' : 0 < -α := by linarith
  have hb' : 0 < -β := by linarith
  have hαne : α ≠ 0 := hα.ne
  have hβne : β ≠ 0 := hβ.ne
  set h := 1 + 1 / (-α) + 1 / (-β) with hhdef
  have hh1 : 1 ≤ h := by
    have : 0 < 1 / (-α) := by positivity
    have : 0 < 1 / (-β) := by positivity
    linarith
  have hh : 0 < h := by linarith
  have hhα : 1 ≤ h * (-α) := by
    have e : h * (-α) = -α + 1 + (-α) / (-β) := by rw [hhdef]; field_simp; ring
    have : 0 < (-α) / (-β) := by positivity
    linarith
  have hhβ : 1 ≤ h * (-β) := by
    have e : h * (-β) = -β + (-β) / (-α) + 1 := by rw [hhdef]; field_simp; ring
    have : 0 < (-β) / (-α) := by positivity
    linarith
  have hA : 1 ≤ -α * h ^ 2 := by nlinarith
  have hB : 1 ≤ -β * h ^ 2 := by nlinarith
  refine stat_family_wec (h := h) (m := 3 * h / 2) hh (by positivity) ?_ ?_ ?_ ?_ (by linarith)
  · have e : 4 * -α * (3 * h / 2) * (3 * h - 3 * h / 2) = 9 * (-α * h ^ 2) := by ring
    rw [e]
    linarith
  · have e : 4 * -α * (3 * h / 2) * (2 * (3 * h / 2) - 3 * h) = 0 := by ring
    rw [e]
    linarith
  · have e : α * (3 * h / 2) * (4 * (3 * h / 2) - 9 * h) = 9 / 2 * (-α * h ^ 2) := by ring
    rw [e]
    linarith
  · have e : -2 * α * h * (3 * h / 2) * (2 * (3 * h / 2) - 3 * h) ^ 2 - 4 * β * h ^ 3 * (3 * h / 2)
        - 2 * h * (3 * h / 2) - 3 * h ^ 2 = 6 * h ^ 2 * (-β * h ^ 2 - 1) := by ring
    rw [e]
    exact mul_nonneg (by positivity) (by linarith)

/-! ### H. `α = 0` on flat FRW; no bounce for `α < 0` under the weak energy condition -/

lemma scl_eq_of_onshell {a : ℝ → ℝ} {α β : ℝ} {S Scl : Stress} (hE : FieldEq (frw a) S)
    (hdec : ∀ (x : Pt) (i j : Fin 4), S x i j = Scl x i j + TQ α β (frw a) x i j) :
    Scl = SclF α β a := by
  funext x i j
  have h1 := hdec x i j
  have h2 := hE x i j
  simp only [SclF]
  linarith

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

lemma Nfun_nonneg_of_mem {α β : ℝ} {S : Stress} (hS : S ∈ T_anom α β (frw a))
    (hE : FieldEq (frw a) S) (t : ℝ) : 0 ≤ Nfun α β a t := by
  obtain ⟨-, -, Scl, ⟨-, hnec⟩, hdec⟩ := hS
  rw [scl_eq_of_onshell hE hdec, SclF_eq ha hpos] at hnec
  have hne : a t ≠ 0 := (hpos t).ne'
  have h := hnec (fun _ => t) ![1, 1 / a t, 0, 0] (by
    simp [frw_apply, gF, Fin.sum_univ_four] <;> (try field_simp) <;> (try ring))
  rw [← rhoCl_add hpos]
  have e : (∑ i, ∑ j, diagS (rhoCl α β a) (PCl α β a) (fun _ => t) i j
      * (![1, 1 / a t, 0, 0] : Fin 4 → ℝ) i * (![1, 1 / a t, 0, 0] : Fin 4 → ℝ) j)
      = rhoCl α β a t + PCl α β a t / a t ^ 2 := by
    simp [diagS, Fin.sum_univ_four] <;> (try field_simp) <;> (try ring)
  rw [e] at h
  exact h

/-- Null geodesics of flat FRW: `a(t) dt/dl` is a non-zero constant, and
`G_ab k^a k^b = -2 Ḣ (dt/dl)²`. -/
lemma frw_null_geodesic {Γ : ℝ → Pt} (hgeo : IsCompleteGeodesic (frw a) Γ)
    (hnull : IsNull (frw a) Γ) :
    (∃ q0 c : ℝ, q0 ≠ 0 ∧ ∀ l, (∫ s in (0:ℝ)..(Γ l 0), a s) = q0 * l + c) ∧
    ∀ l, along (Ein (frw a)) Γ l = -2 * deriv (hub a) (Γ l 0) * vel Γ l 0 ^ 2 := by
  have hnl : ∀ l, -(vel Γ l 0 ^ 2) + a (Γ l 0) ^ 2 *
      (vel Γ l 1 ^ 2 + vel Γ l 2 ^ 2 + vel Γ l 3 ^ 2) = 0 := fun l => by
    have h := (hnull l).2
    have e : (∑ i, ∑ j, frw a (Γ l) i j * vel Γ l i * vel Γ l j) = -(vel Γ l 0 ^ 2)
        + a (Γ l 0) ^ 2 * (vel Γ l 1 ^ 2 + vel Γ l 2 ^ 2 + vel Γ l 3 ^ 2) := by
      simp [frw_apply, gF, Fin.sum_univ_four]
      ring
    rw [e] at h
    exact h
  constructor
  · have hτ : ∀ l, HasDerivAt (fun s => Γ s 0) (vel Γ l 0) l := fun l => (hgeo l 0).1.hasDerivAt
    have hv0 : ∀ l, HasDerivAt (fun s => vel Γ s 0) (-(a (Γ l 0) ^ 2 * hub a (Γ l 0) *
        (vel Γ l 1 ^ 2 + vel Γ l 2 ^ 2 + vel Γ l 3 ^ 2))) l := fun l => by
      have h := (hgeo l 0).2
      refine h.congr_deriv ?_
      simp only [gam_frw_apply ha hpos]
      simp [Fin.sum_univ_four, GamF]
      ring
    have hq : ∀ l, HasDerivAt (fun s => a (Γ s 0) * vel Γ s 0) 0 l := fun l => by
      have h1 : HasDerivAt (fun s => a (Γ s 0) * vel Γ s 0)
          (hub a (Γ l 0) * a (Γ l 0) * vel Γ l 0 * vel Γ l 0 + a (Γ l 0) *
            (-(a (Γ l 0) ^ 2 * hub a (Γ l 0) *
              (vel Γ l 1 ^ 2 + vel Γ l 2 ^ 2 + vel Γ l 3 ^ 2)))) l :=
        ((hasDerivAt_a ha hpos (Γ l 0)).comp l (hτ l)).mul (hv0 l)
      refine h1.congr_deriv ?_
      linear_combination (-(a (Γ l 0) * hub a (Γ l 0))) * hnl l
    have hqc : ∀ l, a (Γ l 0) * vel Γ l 0 = a (Γ 0 0) * vel Γ 0 0 := fun l =>
      is_const_of_deriv_eq_zero (fun l => (hq l).differentiableAt) (fun l => (hq l).deriv) l 0
    have hv00 : vel Γ 0 0 ≠ 0 := by
      intro h0
      have h1 := hnl 0
      rw [h0] at h1
      have ha2 : 0 < a (Γ 0 0) ^ 2 := by have := hpos (Γ 0 0); positivity
      have hsum : vel Γ 0 1 ^ 2 + vel Γ 0 2 ^ 2 + vel Γ 0 3 ^ 2 = 0 := by
        have : a (Γ 0 0) ^ 2 * (vel Γ 0 1 ^ 2 + vel Γ 0 2 ^ 2 + vel Γ 0 3 ^ 2) = 0 := by
          linarith
        rcases mul_eq_zero.mp this with h | h
        · exact absurd h ha2.ne'
        · exact h
      have z1 : vel Γ 0 1 = 0 := by
        have : vel Γ 0 1 ^ 2 = 0 := by
          nlinarith [sq_nonneg (vel Γ 0 1), sq_nonneg (vel Γ 0 2), sq_nonneg (vel Γ 0 3)]
        exact pow_eq_zero_iff two_ne_zero |>.mp this
      have z2 : vel Γ 0 2 = 0 := by
        have : vel Γ 0 2 ^ 2 = 0 := by
          nlinarith [sq_nonneg (vel Γ 0 1), sq_nonneg (vel Γ 0 2), sq_nonneg (vel Γ 0 3)]
        exact pow_eq_zero_iff two_ne_zero |>.mp this
      have z3 : vel Γ 0 3 = 0 := by
        have : vel Γ 0 3 ^ 2 = 0 := by
          nlinarith [sq_nonneg (vel Γ 0 1), sq_nonneg (vel Γ 0 2), sq_nonneg (vel Γ 0 3)]
        exact pow_eq_zero_iff two_ne_zero |>.mp this
      apply (hnull 0).1
      funext i
      fin_cases i
      · exact h0
      · exact z1
      · exact z2
      · exact z3
    have hL : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, a s) (a t) t :=
      fun t => (ha.continuous.integral_hasStrictDerivAt 0 t).hasDerivAt
    have hLτ : ∀ l, HasDerivAt (fun l => (∫ s in (0:ℝ)..(Γ l 0), a s)
        - a (Γ 0 0) * vel Γ 0 0 * l) 0 l := fun l => by
      have hLl := hL (Γ l 0)
      have h1 : HasDerivAt (fun l => ∫ s in (0:ℝ)..(Γ l 0), a s) (a (Γ l 0) * vel Γ l 0) l :=
        HasDerivAt.comp (h := fun s => Γ s 0) (h₂ := fun t => ∫ s in (0:ℝ)..t, a s) l hLl (hτ l)
      have h2 : HasDerivAt (fun l => a (Γ 0 0) * vel Γ 0 0 * l) (a (Γ 0 0) * vel Γ 0 0) l := by
        simpa using (hasDerivAt_id' l).const_mul (a (Γ 0 0) * vel Γ 0 0)
      refine (h1.sub h2).congr_deriv ?_
      rw [hqc l]
      ring
    refine ⟨a (Γ 0 0) * vel Γ 0 0, ∫ s in (0:ℝ)..(Γ 0 0), a s,
      mul_ne_zero (hpos _).ne' hv00, fun l => ?_⟩
    have := is_const_of_deriv_eq_zero (fun l => (hLτ l).differentiableAt)
      (fun l => (hLτ l).deriv) l 0
    simp only [mul_zero, sub_zero] at this
    linarith
  · intro l
    simp only [along, ein_frw ha hpos]
    simp [Fin.sum_univ_four]
    linear_combination (-(2 * deriv (hub a) (Γ l 0) + 3 * hub a (Γ l 0) ^ 2)) * hnl l

/-- `α = 0`: `N = Ḣ (4βH² − 2) ≥ 0` on a flat FRW chart that carries a complete null geodesic
forces `Ḣ ≤ 0`. -/
lemma frw_alpha0_Hdot_nonpos {β : ℝ} (hN : ∀ t, 0 ≤ Nfun 0 β a t) {q0 c : ℝ} (hq0 : q0 ≠ 0)
    {τ : ℝ → ℝ} (hLτ : ∀ l, (∫ s in (0:ℝ)..(τ l), a s) = q0 * l + c) :
    ∀ t, deriv (hub a) t ≤ 0 := by
  have hNe : ∀ t, Nfun 0 β a t = deriv (hub a) t * (4 * β * hub a t ^ 2 - 2) := fun t => by
    simp only [Nfun]
    ring
  by_contra hcon
  obtain ⟨t0, ht0⟩ := not_forall.mp hcon
  have ht0 : 0 < deriv (hub a) t0 := not_le.mp ht0
  have hf0 : 0 ≤ 4 * β * hub a t0 ^ 2 - 2 := by
    by_contra h
    have h1 := mul_neg_of_pos_of_neg ht0 (not_le.mp h)
    have h2 := hN t0
    rw [hNe] at h2
    linarith
  have hβ : 0 < β := by
    by_contra h
    have : β * hub a t0 ^ 2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (not_lt.mp h) (sq_nonneg _)
    linarith
  set Hs := Real.sqrt (1 / (2 * β)) with hHsdef
  have hHs0 : 0 < Hs := Real.sqrt_pos.mpr (by positivity)
  have hHs2 : 2 * β * Hs ^ 2 = 1 := by
    rw [hHsdef, Real.sq_sqrt (by positivity)]
    field_simp
  have hH := hasDerivAt_hub ha hpos
  have hΨ : ∀ t, HasDerivAt (fun t => 4 * β / 3 * hub a t ^ 3 - 2 * hub a t) (Nfun 0 β a t) t :=
    fun t => ((((hH t).pow 3).const_mul (4 * β / 3)).sub ((hH t).const_mul 2)).congr_deriv (by
      rw [hNe]; ring)
  have hmono : Monotone (fun t => 4 * β / 3 * hub a t ^ 3 - 2 * hub a t) :=
    monotone_of_deriv_nonneg (fun t => (hΨ t).differentiableAt)
      (fun t => by rw [(hΨ t).deriv]; exact hN t)
  have hcont : Continuous (hub a) := (hub_contDiff ha hpos).continuous
  have hL : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, a s) (a t) t :=
    fun t => (ha.continuous.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hLmono : Monotone (fun t => ∫ s in (0:ℝ)..t, a s) :=
    monotone_of_deriv_nonneg (fun t => (hL t).differentiableAt)
      (fun t => by rw [(hL t).deriv]; exact (hpos t).le)
  have eΨs : 4 * β / 3 * Hs ^ 3 - 2 * Hs = -(4 / 3) * Hs := by
    linear_combination (2 / 3 * Hs) * hHs2
  have eΨn : 4 * β / 3 * (-Hs) ^ 3 - 2 * (-Hs) = 4 / 3 * Hs := by
    linear_combination (-(2 / 3) * Hs) * hHs2
  rcases le_or_gt 0 (hub a t0) with hp | hn
  · have hge : Hs ≤ hub a t0 := by
      by_contra h
      have h := not_le.mp h
      nlinarith
    have claim : ∀ t, t ≤ t0 → Hs ≤ hub a t := by
      intro t1 ht1
      by_contra hlt
      have hlt := not_le.mp hlt
      obtain ⟨t2, ht2, e2⟩ := intermediate_value_Icc ht1 hcont.continuousOn ⟨hlt.le, hge⟩
      have m12 : 4 * β / 3 * hub a t1 ^ 3 - 2 * hub a t1
          ≤ 4 * β / 3 * hub a t2 ^ 3 - 2 * hub a t2 := hmono ht2.1
      rw [e2] at m12
      rcases le_or_gt 0 (hub a t1) with h1p | h1n
      · have k1 : hub a t1 ^ 2 + hub a t1 * Hs + Hs ^ 2 < 3 * Hs ^ 2 := by nlinarith
        have k2 := mul_lt_mul_of_pos_left k1 hβ
        have k3 : 0 < (Hs - hub a t1) *
            (2 - 4 * β / 3 * (hub a t1 ^ 2 + hub a t1 * Hs + Hs ^ 2)) :=
          mul_pos (by linarith) (by linarith)
        nlinarith
      · obtain ⟨t3, ht3, e3⟩ := intermediate_value_Icc ht2.1 hcont.continuousOn
          ⟨h1n.le, by rw [e2]; exact hHs0.le⟩
        have m32 : 4 * β / 3 * hub a t3 ^ 3 - 2 * hub a t3
            ≤ 4 * β / 3 * hub a t2 ^ 3 - 2 * hub a t2 := hmono ht3.2
        rw [e2, e3, eΨs] at m32
        norm_num at m32
        linarith
    have hW : ∀ t, HasDerivAt (fun t => (∫ s in (0:ℝ)..t, a s) - a t / Hs)
        (a t - hub a t * a t / Hs) t := fun t => (hL t).sub ((hasDerivAt_a ha hpos t).div_const Hs)
    have hWanti : AntitoneOn (fun t => (∫ s in (0:ℝ)..t, a s) - a t / Hs) (Set.Iic t0) := by
      apply antitoneOn_of_deriv_nonpos (convex_Iic t0)
      · exact fun t _ => (hW t).continuousAt.continuousWithinAt
      · exact fun t _ => (hW t).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Iic] at ht
        rw [(hW t).deriv, sub_nonpos, le_div_iff₀ hHs0]
        have := claim t ht.le
        nlinarith [hpos t]
    have hbound : ∀ t, (∫ s in (0:ℝ)..t0, a s) - a t0 / Hs ≤ ∫ s in (0:ℝ)..t, a s := by
      intro t
      have p0 : 0 < a t0 / Hs := div_pos (hpos t0) hHs0
      rcases le_total t t0 with h | h
      · have := hWanti (Set.mem_Iic.mpr h) (Set.mem_Iic.mpr le_rfl) h
        have pt : 0 < a t / Hs := div_pos (hpos t) hHs0
        simp only at this
        linarith
      · have := hLmono h
        simp only at this
        linarith
    have h1 := hLτ (((∫ s in (0:ℝ)..t0, a s) - a t0 / Hs - c - 1) / q0)
    have h2 := hbound (τ (((∫ s in (0:ℝ)..t0, a s) - a t0 / Hs - c - 1) / q0))
    rw [h1, mul_div_cancel₀ _ hq0] at h2
    linarith
  · have hge : hub a t0 ≤ -Hs := by
      by_contra h
      have h := not_le.mp h
      nlinarith
    have claim : ∀ t, t0 ≤ t → hub a t ≤ -Hs := by
      intro t1 ht1
      by_contra hlt
      have hlt := not_le.mp hlt
      obtain ⟨t2, ht2, e2⟩ := intermediate_value_Icc ht1 hcont.continuousOn ⟨hge, hlt.le⟩
      have m21 : 4 * β / 3 * hub a t2 ^ 3 - 2 * hub a t2
          ≤ 4 * β / 3 * hub a t1 ^ 3 - 2 * hub a t1 := hmono ht2.2
      rw [e2] at m21
      rcases le_or_gt (hub a t1) 0 with h1p | h1n
      · have k1 : hub a t1 ^ 2 - hub a t1 * Hs + Hs ^ 2 < 3 * Hs ^ 2 := by nlinarith
        have k2 := mul_lt_mul_of_pos_left k1 hβ
        have k3 : 0 < (Hs + hub a t1) *
            (2 - 4 * β / 3 * (hub a t1 ^ 2 - hub a t1 * Hs + Hs ^ 2)) :=
          mul_pos (by linarith) (by linarith)
        nlinarith
      · obtain ⟨t3, ht3, e3⟩ := intermediate_value_Icc ht2.2 hcont.continuousOn
          ⟨by rw [e2]; linarith, h1n.le⟩
        have m23 : 4 * β / 3 * hub a t2 ^ 3 - 2 * hub a t2
            ≤ 4 * β / 3 * hub a t3 ^ 3 - 2 * hub a t3 := hmono ht3.1
        rw [e2, e3, eΨn] at m23
        norm_num at m23
        linarith
    have hW : ∀ t, HasDerivAt (fun t => (∫ s in (0:ℝ)..t, a s) + a t / Hs)
        (a t + hub a t * a t / Hs) t := fun t => (hL t).add ((hasDerivAt_a ha hpos t).div_const Hs)
    have hWanti : AntitoneOn (fun t => (∫ s in (0:ℝ)..t, a s) + a t / Hs) (Set.Ici t0) := by
      apply antitoneOn_of_deriv_nonpos (convex_Ici t0)
      · exact fun t _ => (hW t).continuousAt.continuousWithinAt
      · exact fun t _ => (hW t).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Ici] at ht
        rw [(hW t).deriv]
        have := claim t ht.le
        have e : a t + hub a t * a t / Hs = a t * (Hs + hub a t) / Hs := by field_simp
        rw [e]
        exact div_nonpos_of_nonpos_of_nonneg
          (mul_nonpos_of_nonneg_of_nonpos (hpos t).le (by linarith)) hHs0.le
    have hbound : ∀ t, (∫ s in (0:ℝ)..t, a s) ≤ (∫ s in (0:ℝ)..t0, a s) + a t0 / Hs := by
      intro t
      have p0 : 0 < a t0 / Hs := div_pos (hpos t0) hHs0
      rcases le_total t0 t with h | h
      · have := hWanti (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr h) h
        have pt : 0 < a t / Hs := div_pos (hpos t) hHs0
        simp only at this
        linarith
      · have := hLmono h
        simp only at this
        linarith
    have h1 := hLτ (((∫ s in (0:ℝ)..t0, a s) + a t0 / Hs - c + 1) / q0)
    have h2 := hbound (τ (((∫ s in (0:ℝ)..t0, a s) + a t0 / Hs - c + 1) / q0))
    rw [h1, mul_div_cancel₀ _ hq0] at h2
    linarith

end

lemma clause_N3 (β : ℝ) : MC (T_anom 0 β) A_frw := by
  rintro g S Γ hg hS hE ⟨a, ha, hpos, rfl⟩ hgeo hnull hach hint
  have hSE : S = Ein (frw a) := by
    funext x i j
    exact (hE x i j).symm
  obtain ⟨⟨q0, c, hq0, hLτ⟩, hal⟩ := frw_null_geodesic ha hpos hgeo hnull
  have hH := frw_alpha0_Hdot_nonpos ha hpos (fun t => Nfun_nonneg_of_mem ha hpos hS hE t) hq0 hLτ
  unfold anec
  refine integral_nonneg fun l => ?_
  rw [hSE, hal l]
  have := hH (Γ l 0)
  exact mul_nonneg (by linarith) (sq_nonneg _)

lemma clause_W5 (α β : ℝ) (a : ℝ → ℝ) (S : Stress) (hα : α < 0) (ha : ContDiff ℝ ∞ a)
    (hpos : ∀ t, 0 < a t) (hS : S ∈ T_anomW α β (frw a)) (hE : FieldEq (frw a) S) (t : ℝ)
    (ht : deriv a t = 0) : deriv (deriv a) t = 0 := by
  obtain ⟨-, -, Scl, ⟨-, hwec⟩, hdec⟩ := hS
  rw [scl_eq_of_onshell hE hdec, SclF_eq ha hpos] at hwec
  have h := hwec (fun _ => t) ![1, 0, 0, 0] (by simp [frw_apply, gF, Fin.sum_univ_four])
  have e : (∑ i, ∑ j, diagS (rhoCl α β a) (PCl α β a) (fun _ => t) i j
      * (![1, 0, 0, 0] : Fin 4 → ℝ) i * (![1, 0, 0, 0] : Fin 4 → ℝ) j) = rhoCl α β a t := by
    simp [diagS, Fin.sum_univ_four]
  rw [e] at h
  have hH0 : hub a t = 0 := by simp [hub, ht]
  have hρ : rhoCl α β a t = 3 * α * deriv (hub a) t ^ 2 := by
    simp only [rhoCl, rhoQ, hH0]
    ring
  rw [hρ] at h
  have hd0 : deriv (hub a) t = 0 := by
    by_contra hc
    have hc2 : 0 < deriv (hub a) t ^ 2 := by positivity
    have := mul_neg_of_neg_of_pos hα hc2
    linarith
  have hda : HasDerivAt (deriv a) (deriv (deriv a) t) t :=
    ((contDiff_infty_iff_deriv.1 (contDiff_infty_iff_deriv.1 ha).2).1 t).hasDerivAt
  have hat : HasDerivAt a (deriv a t) t := ((contDiff_infty_iff_deriv.1 ha).1 t).hasDerivAt
  have hq : HasDerivAt (hub a) ((deriv (deriv a) t * a t - deriv a t * deriv a t) / a t ^ 2) t :=
    hda.div hat (hpos t).ne'
  have h3 := hq.deriv
  rw [hd0, ht] at h3
  have hne : a t ≠ 0 := (hpos t).ne'
  rcases div_eq_zero_iff.mp h3.symm with h4 | h4
  · have h5 : deriv (deriv a) t * a t = 0 := by linarith
    exact (mul_eq_zero.mp h5).resolve_right hne
  · exact absurd h4 (pow_ne_zero 2 hne)

/-! ## Stage 2a. The static AdS₃-sliced metric `diag(-b(x¹)² e^{-2x²}, 1, b², b² e^{-2x²})` -/

/-- `Ex w = e^{-2w}`. -/
def Ex (w : ℝ) : ℝ := Real.exp (-2 * w)

lemma Ex_pos (w : ℝ) : 0 < Ex w := Real.exp_pos _

lemma hasDerivAt_Ex (w : ℝ) : HasDerivAt Ex (-2 * Ex w) w := by
  have h : HasDerivAt (fun w : ℝ => -2 * w) (-2) w := by
    simpa using (hasDerivAt_id' w).const_mul (-2 : ℝ)
  have := h.exp
  unfold Ex
  refine this.congr_deriv ?_
  ring

lemma deriv_Ex : deriv Ex = fun w => -2 * Ex w := funext fun w => (hasDerivAt_Ex w).deriv

/-- `g = diag(-b(x¹)² e^{-2x²}, 1, b(x¹)², b(x¹)² e^{-2x²})`. -/
def adsm (b : ℝ → ℝ) : Metric :=
  fun x => Matrix.diagonal ![-(b (x 1) ^ 2 * Ex (x 2)), 1, b (x 1) ^ 2, b (x 1) ^ 2 * Ex (x 2)]

/-- Product of a function of `x¹` and a function of `x²`. -/
def lift2 (F G : ℝ → ℝ) : Pt → ℝ := fun y => F (y 1) * G (y 2)

lemma pd_lift2 (F G : ℝ → ℝ) (μ : Fin 4) :
    pd μ (lift2 F G) = lift2 (if μ = 1 then deriv F else if μ = 2 then F else fun _ => 0)
      (if μ = 2 then deriv G else G) := by
  funext x
  unfold pd lift2
  fin_cases μ
  · have h1 : ∀ s, Function.update x 0 s 1 = x 1 := fun s => Function.update_of_ne (by decide) _ _
    have h2 : ∀ s, Function.update x 0 s 2 = x 2 := fun s => Function.update_of_ne (by decide) _ _
    simp [h1, h2]
  · have h2 : ∀ s, Function.update x 1 s 2 = x 2 := fun s => Function.update_of_ne (by decide) _ _
    simp [h2]
  · have h1 : ∀ s, Function.update x 2 s 1 = x 1 := fun s => Function.update_of_ne (by decide) _ _
    simp [h1]
  · have h1 : ∀ s, Function.update x 3 s 1 = x 1 := fun s => Function.update_of_ne (by decide) _ _
    have h2 : ∀ s, Function.update x 3 s 2 = x 2 := fun s => Function.update_of_ne (by decide) _ _
    simp [h1, h2]

/-- `x¹`-factor of the metric components. -/
def gB (b : ℝ → ℝ) (i j : Fin 4) : ℝ → ℝ :=
  fun s => if i = j then (if i = 0 then -(b s ^ 2) else if i = 1 then 1 else b s ^ 2) else 0

/-- `x²`-factor of the metric components. -/
def gE (i j : Fin 4) : ℝ → ℝ :=
  fun w => if i = j ∧ (i = 0 ∨ i = 3) then Ex w else 1

lemma adsm_eq (b : ℝ → ℝ) (i j : Fin 4) :
    (fun y => adsm b y i j) = lift2 (gB b i j) (gE i j) := by
  funext y
  fin_cases i <;> fin_cases j <;> simp [adsm, lift2, gB, gE, Matrix.diagonal_apply]

lemma adsm_apply (b : ℝ → ℝ) (y : Pt) (i j : Fin 4) :
    adsm b y i j = gB b i j (y 1) * gE i j (y 2) := congrFun (adsm_eq b i j) y

lemma adsm_inv (b : ℝ → ℝ) (hpos : ∀ t, 0 < b t) (x : Pt) :
    (adsm b x)⁻¹ = Matrix.diagonal ![-(b (x 1) ^ 2 * Ex (x 2))⁻¹, 1, (b (x 1) ^ 2)⁻¹,
      (b (x 1) ^ 2 * Ex (x 2))⁻¹] := by
  have h : b (x 1) ≠ 0 := (hpos _).ne'
  have he : Ex (x 2) ≠ 0 := (Ex_pos _).ne'
  apply Matrix.inv_eq_right_inv
  rw [adsm, Matrix.diagonal_mul_diagonal]
  rw [← Matrix.diagonal_one]
  congr 1
  funext i
  fin_cases i <;> simp [h, he] <;> field_simp

lemma deriv_gE (i j : Fin 4) :
    deriv (gE i j) = fun w => if i = j ∧ (i = 0 ∨ i = 3) then -2 * Ex w else 0 := by
  funext w
  unfold gE
  split_ifs
  · exact (hasDerivAt_Ex w).deriv
  · exact deriv_const w 1

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma deriv_gB (i j : Fin 4) :
    deriv (gB b i j) = fun t => if i = j ∧ i ≠ 1 then
      (if i = 0 then -(2 * b t ^ 2 * hub b t) else 2 * b t ^ 2 * hub b t) else 0 := by
  funext t
  have h2 : HasDerivAt (fun s => b s ^ 2) (2 * b t ^ 2 * hub b t) t :=
    ((hasDerivAt_a hb hpos t).pow 2).congr_deriv (by ring)
  have h3 : HasDerivAt (fun s => -(b s ^ 2)) (-(2 * b t ^ 2 * hub b t)) t := h2.neg
  unfold gB
  fin_cases i <;> fin_cases j <;> simp [h2.deriv, h3.deriv]

/-- `x¹`-factor of the Christoffel symbols. -/
def GF (b : ℝ → ℝ) (i j k : Fin 4) : ℝ → ℝ := fun s =>
  if i = 0 then
    (if (j = 0 ∧ k = 1) ∨ (j = 1 ∧ k = 0) then hub b s
     else if (j = 0 ∧ k = 2) ∨ (j = 2 ∧ k = 0) then -1 else 0)
  else if i = 1 then
    (if j = k then (if j = 0 then b s ^ 2 * hub b s else if j = 1 then 0
      else -(b s ^ 2 * hub b s)) else 0)
  else if i = 2 then
    (if j = k then (if j = 0 then -1 else if j = 3 then 1 else 0)
     else if (j = 1 ∧ k = 2) ∨ (j = 2 ∧ k = 1) then hub b s else 0)
  else
    (if (j = 1 ∧ k = 3) ∨ (j = 3 ∧ k = 1) then hub b s
     else if (j = 2 ∧ k = 3) ∨ (j = 3 ∧ k = 2) then -1 else 0)

/-- `x²`-factor of the Christoffel symbols. -/
def GG (i j k : Fin 4) : ℝ → ℝ := fun w =>
  if (i = 1 ∨ i = 2) ∧ j = k ∧ (j = 0 ∨ j = 3) then Ex w else 1

omit hb hpos in
lemma deriv_GG (i j k : Fin 4) :
    deriv (GG i j k) = fun w =>
      if (i = 1 ∨ i = 2) ∧ j = k ∧ (j = 0 ∨ j = 3) then -2 * Ex w else 0 := by
  funext w
  unfold GG
  split_ifs
  · exact (hasDerivAt_Ex w).deriv
  · exact deriv_const w 1

lemma gam_ads (i j k : Fin 4) :
    (fun y => Gam (adsm b) y i j k) = lift2 (GF b i j k) (GG i j k) := by
  funext y
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ex (y 2) ≠ 0 := (Ex_pos _).ne'
  simp only [Gam, adsm_eq, pd_lift2, adsm_inv b hpos, lift2, deriv_gB hb hpos, deriv_gE]
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, gB, gE, GF, GG] <;>
    (try field_simp) <;> (try ring)

lemma gam_ads_apply (y : Pt) (i j k : Fin 4) :
    Gam (adsm b) y i j k = GF b i j k (y 1) * GG i j k (y 2) :=
  congrFun (gam_ads hb hpos i j k) y

/-- Derivative of the `x¹`-factor of the Christoffel symbols. -/
def dGF (b : ℝ → ℝ) (i j k : Fin 4) : ℝ → ℝ := fun s =>
  if i = 0 then
    (if (j = 0 ∧ k = 1) ∨ (j = 1 ∧ k = 0) then deriv (hub b) s else 0)
  else if i = 1 then
    (if j = k then (if j = 0 then b s ^ 2 * (2 * hub b s ^ 2 + deriv (hub b) s) else if j = 1 then 0
      else -(b s ^ 2 * (2 * hub b s ^ 2 + deriv (hub b) s))) else 0)
  else if i = 2 then
    (if j = k then 0
     else if (j = 1 ∧ k = 2) ∨ (j = 2 ∧ k = 1) then deriv (hub b) s else 0)
  else
    (if (j = 1 ∧ k = 3) ∨ (j = 3 ∧ k = 1) then deriv (hub b) s else 0)

lemma deriv_GF (i j k : Fin 4) : deriv (GF b i j k) = dGF b i j k := by
  funext t
  have h1 : HasDerivAt (fun s => b s ^ 2 * hub b s)
      (b t ^ 2 * (2 * hub b t ^ 2 + deriv (hub b) t)) t :=
    (((hasDerivAt_a hb hpos t).pow 2).mul (hasDerivAt_hub hb hpos t)).congr_deriv
      (by simp only [Pi.pow_apply]; ring)
  have h1n : HasDerivAt (fun s => -(b s ^ 2 * hub b s))
      (-(b t ^ 2 * (2 * hub b t ^ 2 + deriv (hub b) t))) t := h1.neg
  have h2 : deriv (fun s => hub b s) t = deriv (hub b) t := rfl
  have h3 : ∀ c : ℝ, deriv (fun _ : ℝ => c) t = 0 := fun c => deriv_const t c
  unfold GF dGF
  split_ifs <;> first | exact h1.deriv | exact h1n.deriv | exact h2 | exact h3 _

/-- Ricci tensor of the AdS₃-sliced metric as a function of `(x¹, x²)`. -/
def RicA (b : ℝ → ℝ) (s w : ℝ) (i j : Fin 4) : ℝ :=
  if i = j then
    (if i = 0 then (3 * hub b s ^ 2 * b s ^ 2 + b s ^ 2 * deriv (hub b) s + 2) * Ex w
     else if i = 1 then -3 * (hub b s ^ 2 + deriv (hub b) s)
     else if i = 2 then -(3 * hub b s ^ 2 * b s ^ 2 + b s ^ 2 * deriv (hub b) s + 2)
     else -(3 * hub b s ^ 2 * b s ^ 2 + b s ^ 2 * deriv (hub b) s + 2) * Ex w)
  else 0

lemma ric_ads (y : Pt) (i j : Fin 4) : Ric (adsm b) y i j = RicA b (y 1) (y 2) i j := by
  simp only [Ric, Riem, gam_ads hb hpos, pd_lift2, deriv_GF hb hpos, deriv_GG]
  simp only [gam_ads_apply hb hpos, lift2]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, GF, dGF, GG, RicA] <;> ring

def scalA (b : ℝ → ℝ) (s : ℝ) : ℝ := -6 * (deriv (hub b) s + 2 * hub b s ^ 2 + 1 / b s ^ 2)

lemma scal_ads : scal (adsm b) = lift1 (scalA b) := by
  funext y
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ex (y 2) ≠ 0 := (Ex_pos _).ne'
  simp [scal, ric_ads hb hpos, adsm_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, RicA,
    lift1, scalA]
  field_simp
  ring

end

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

/-- The Einstein tensor is `σ_E g + (π_E − σ_E) dx¹ ⊗ dx¹`. -/
lemma ein_ads (y : Pt) (i j : Fin 4) :
    Ein (adsm b) y i j = if i = j then
      (if i = 1 then 3 * (hub b (y 1) ^ 2 + 1 / b (y 1) ^ 2)
       else (3 * hub b (y 1) ^ 2 + 2 * deriv (hub b) (y 1) + 1 / b (y 1) ^ 2)
         * (gB b i i (y 1) * gE i i (y 2)))
    else 0 := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp only [Ein, ric_ads hb hpos, scal_ads hb hpos, adsm_apply, lift1, scalA]
  fin_cases i <;> fin_cases j <;> simp [RicA, gB, gE] <;> field_simp <;> ring

def dscalA (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  -6 * (deriv (deriv (hub b)) s + 4 * hub b s * deriv (hub b) s - 2 * hub b s / b s ^ 2)

def ddscalA (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  -6 * (deriv (deriv (deriv (hub b))) s + 4 * deriv (hub b) s ^ 2
    + 4 * hub b s * deriv (deriv (hub b)) s - 2 * deriv (hub b) s / b s ^ 2
    + 4 * hub b s ^ 2 / b s ^ 2)

lemma hasDerivAt_u (t : ℝ) : HasDerivAt (fun s => 1 / b s ^ 2) (-2 * hub b t / b t ^ 2) t := by
  have h : b t ≠ 0 := (hpos t).ne'
  have hp : HasDerivAt (fun s => b s ^ 2) (2 * b t ^ 2 * hub b t) t :=
    ((hasDerivAt_a hb hpos t).pow 2).congr_deriv (by ring)
  have := hp.inv (pow_ne_zero 2 h)
  simp only [one_div]
  refine this.congr_deriv ?_
  field_simp

lemma deriv_scalA : deriv (scalA b) = dscalA b := by
  funext t
  have h : HasDerivAt (fun t => -6 * (deriv (hub b) t + 2 * hub b t ^ 2 + 1 / b t ^ 2))
      (dscalA b t) t :=
    ((((hasDerivAt_hub1 hb hpos t).add (((hasDerivAt_hub hb hpos t).pow 2).const_mul 2)).add
      (hasDerivAt_u hb hpos t)).const_mul (-6)).congr_deriv (by simp only [dscalA]; ring)
  exact h.deriv

lemma deriv_dscalA : deriv (dscalA b) = ddscalA b := by
  funext t
  have hne : b t ≠ 0 := (hpos t).ne'
  have hKu : HasDerivAt (fun t => hub b t * (1 / b t ^ 2))
      (deriv (hub b) t * (1 / b t ^ 2) + hub b t * (-2 * hub b t / b t ^ 2)) t :=
    (hasDerivAt_hub hb hpos t).mul (hasDerivAt_u hb hpos t)
  have h : HasDerivAt (fun t => -6 * (deriv (deriv (hub b)) t + 4 * hub b t * deriv (hub b) t
        - 2 * (hub b t * (1 / b t ^ 2)))) (ddscalA b t) t :=
    ((((hasDerivAt_hub2 hb hpos t).add ((((hasDerivAt_hub hb hpos t).const_mul 4).mul
      (hasDerivAt_hub1 hb hpos t)))).sub (hKu.const_mul 2)).const_mul (-6)).congr_deriv (by
        simp only [ddscalA]; ring)
  have hf : dscalA b = fun t => -6 * (deriv (deriv (hub b)) t + 4 * hub b t * deriv (hub b) t
        - 2 * (hub b t * (1 / b t ^ 2))) := by
    funext s
    simp only [dscalA]
    ring
  rw [hf]
  exact h.deriv

lemma hess_scalA (y : Pt) (i j : Fin 4) :
    hess (adsm b) (lift1 (scalA b)) y i j =
      (if i = 1 ∧ j = 1 then ddscalA b (y 1) else 0)
        - GF b 1 i j (y 1) * GG 1 i j (y 2) * dscalA b (y 1) := by
  simp only [hess, pd_lift1, gam_ads_apply hb hpos, deriv_scalA hb hpos]
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, lift1, deriv_dscalA hb hpos]

lemma box_scalA (y : Pt) :
    box (adsm b) (lift1 (scalA b)) y = ddscalA b (y 1) + 3 * hub b (y 1) * dscalA b (y 1) := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ex (y 2) ≠ 0 := (Ex_pos _).ne'
  simp [box, hess_scalA hb hpos, adsm_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, GF, GG]
  field_simp
  ring

/-- `H1_ii / g_ii` for `i ≠ 1`. -/
def h1A (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  -6 * ((1 / b s ^ 2) ^ 2 + 2 * (1 / b s ^ 2) * hub b s ^ 2 + 4 * (1 / b s ^ 2) * deriv (hub b) s
    - 18 * hub b s ^ 2 * deriv (hub b) s - 12 * hub b s * deriv (deriv (hub b)) s
    - 9 * deriv (hub b) s ^ 2 - 2 * deriv (deriv (deriv (hub b))) s)

/-- `H1_11`. -/
def h1A1 (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  18 * ((1 / b s ^ 2) ^ 2 - 2 * (1 / b s ^ 2) * hub b s ^ 2 + 6 * hub b s ^ 2 * deriv (hub b) s
    + 2 * hub b s * deriv (deriv (hub b)) s - deriv (hub b) s ^ 2)

lemma H1_ads (y : Pt) (i j : Fin 4) :
    H1 (adsm b) y i j = if i = j then
      (if i = 1 then h1A1 b (y 1) else h1A b (y 1) * (gB b i i (y 1) * gE i i (y 2)))
    else 0 := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp only [H1, scal_ads hb hpos, hess_scalA hb hpos, box_scalA hb hpos, ric_ads hb hpos,
    adsm_apply, lift1]
  fin_cases i <;> fin_cases j <;>
    simp [GF, GG, gB, gE, RicA, scalA, dscalA, ddscalA, h1A, h1A1] <;> field_simp <;> ring

lemma ricSq_ads (y : Pt) :
    (∑ c, ∑ d, ∑ e, ∑ f, (adsm b y)⁻¹ c e * (adsm b y)⁻¹ d f * Ric (adsm b) y c d
        * Ric (adsm b) y e f)
      = 12 * ((1 / b (y 1) ^ 2) ^ 2 + 3 * (1 / b (y 1) ^ 2) * hub b (y 1) ^ 2
        + (1 / b (y 1) ^ 2) * deriv (hub b) (y 1) + 3 * hub b (y 1) ^ 4
        + 3 * hub b (y 1) ^ 2 * deriv (hub b) (y 1) + deriv (hub b) (y 1) ^ 2) := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ex (y 2) ≠ 0 := (Ex_pos _).ne'
  simp [ric_ads hb hpos, adsm_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, RicA]
  field_simp
  ring

/-- `H3_ii / g_ii` for `i ≠ 1`. -/
def h3A (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  -((1 / b s ^ 2 + hub b s ^ 2) * (1 / b s ^ 2 - 3 * hub b s ^ 2 - 4 * deriv (hub b) s))

lemma H3_ads (y : Pt) (i j : Fin 4) :
    H3 (adsm b) y i j = if i = j then
      (if i = 1 then 3 * (1 / b (y 1) ^ 2 + hub b (y 1) ^ 2) ^ 2
       else h3A b (y 1) * (gB b i i (y 1) * gE i i (y 2)))
    else 0 := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ex (y 2) ≠ 0 := (Ex_pos _).ne'
  simp only [H3, ricSq_ads hb hpos]
  simp only [ric_ads hb hpos, scal_ads hb hpos, adsm_apply, adsm_inv b hpos, lift1]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, gB, gE, RicA, scalA, h3A] <;>
    (try field_simp) <;> ring

end

/-! ### AdS₃-sliced metric: classical part, conservation, energy conditions -/

/-- Tensor `σ g + (π − σ) dx¹ ⊗ dx¹` on the AdS₃-sliced metric (`σ, π` functions of `x¹`). -/
def diagA (σ pr : ℝ → ℝ) (b : ℝ → ℝ) : Stress :=
  fun y i j => if i = j then
    (if i = 1 then pr (y 1) else σ (y 1) * (gB b i i (y 1) * gE i i (y 2))) else 0

lemma diagA_eq (σ pr b : ℝ → ℝ) (i j : Fin 4) :
    (fun y => diagA σ pr b y i j) =
      lift2 (fun s => if i = j then (if i = 1 then pr s else σ s * gB b i i s) else 0)
        (gE i j) := by
  funext y
  fin_cases i <;> fin_cases j <;> simp [diagA, lift2, gE, gB] <;> ring

lemma Ex_eq (w : ℝ) : Ex w = Real.exp (-w) ^ 2 := by
  unfold Ex
  rw [← Real.exp_nat_mul]
  congr 1
  push_cast
  ring

lemma contDiff_Ex : ContDiff ℝ ∞ Ex :=
  Real.contDiff_exp.comp (contDiff_const.mul contDiff_id)

lemma contDiff_lift2 {F G : ℝ → ℝ} (hF : ContDiff ℝ ∞ F) (hG : ContDiff ℝ ∞ G) :
    ContDiff ℝ ∞ (lift2 F G) :=
  (hF.comp (contDiff_coord 1)).mul (hG.comp (contDiff_coord 2))

lemma contDiff_gE (i j : Fin 4) : ContDiff ℝ ∞ (gE i j) := by
  unfold gE
  split_ifs
  · exact contDiff_Ex
  · exact contDiff_const

/-- `Σ g_ij v^i v^j` for the AdS₃-sliced metric. -/
lemma adsm_quad (b : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    (∑ i, ∑ j, adsm b x i j * v i * v j) = -(b (x 1) ^ 2 * Ex (x 2) * v 0 ^ 2) + v 1 ^ 2
      + b (x 1) ^ 2 * v 2 ^ 2 + b (x 1) ^ 2 * Ex (x 2) * v 3 ^ 2 := by
  simp [adsm_apply, gB, gE, Fin.sum_univ_four]
  ring

lemma diagA_quad (σ pr b : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    (∑ i, ∑ j, diagA σ pr b x i j * v i * v j) =
      σ (x 1) * (-(b (x 1) ^ 2 * Ex (x 2) * v 0 ^ 2) + v 1 ^ 2
        + b (x 1) ^ 2 * v 2 ^ 2 + b (x 1) ^ 2 * Ex (x 2) * v 3 ^ 2)
      + (pr (x 1) - σ (x 1)) * v 1 ^ 2 := by
  simp [diagA, gB, gE, Fin.sum_univ_four]
  ring

lemma wec_diagA {b σ pr : ℝ → ℝ} (h0 : ∀ t, σ t ≤ 0) (h1 : ∀ t, 0 ≤ pr t - σ t) :
    WEC (adsm b) (diagA σ pr b) := by
  intro x v hv
  rw [adsm_quad] at hv
  rw [diagA_quad]
  exact add_nonneg (mul_nonneg_of_nonpos_of_nonpos (h0 _) hv) (mul_nonneg (h1 _) (sq_nonneg _))

lemma nec_diagA {b σ pr : ℝ → ℝ} (h1 : ∀ t, 0 ≤ pr t - σ t) :
    NEC (adsm b) (diagA σ pr b) := by
  intro x v hv
  rw [adsm_quad] at hv
  rw [diagA_quad, hv, mul_zero, zero_add]
  exact mul_nonneg (h1 _) (sq_nonneg _)

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma contDiff_gB (i j : Fin 4) : ContDiff ℝ ∞ (gB b i j) := by
  unfold gB
  by_cases hij : i = j
  · by_cases hi : i = 0
    · simp only [hij.symm, hi, ite_true]; exact (hb.pow 2).neg
    · by_cases hi1 : i = 1
      · simp only [hij.symm, hi1, ite_true]
        exact contDiff_const
      · simp only [hij.symm, hi, hi1, ite_true, ite_false]; exact hb.pow 2
  · simp only [hij, ite_false]; exact contDiff_const

lemma isSpacetime_ads : IsSpacetime (adsm b) where
  smooth := fun i j => by
    rw [adsm_eq]
    exact contDiff_lift2 (contDiff_gB hb hpos i j) (contDiff_gE i j)
  lorentz := fun x => ⟨Matrix.diagonal ![(b (x 1) * Real.exp (-(x 2)))⁻¹, 1, (b (x 1))⁻¹,
      (b (x 1) * Real.exp (-(x 2)))⁻¹], by
    have h : b (x 1) ≠ 0 := (hpos _).ne'
    have he : Real.exp (-(x 2)) ≠ 0 := (Real.exp_pos _).ne'
    rw [Matrix.diagonal_transpose, adsm, Matrix.diagonal_mul_diagonal,
      Matrix.diagonal_mul_diagonal]
    congr 1
    funext i
    fin_cases i <;> simp [Ex_eq] <;> field_simp⟩
  time := fun x => by
    rw [adsm_inv b hpos]
    have := hpos (x 1)
    have := Ex_pos (x 2)
    simp
    positivity

lemma deriv_diagA_factor {σ pr σ' : ℝ → ℝ} (hσ : ∀ t, HasDerivAt σ (σ' t) t) (i j : Fin 4) :
    deriv (fun s => if i = j then (if i = 1 then pr s else σ s * gB b i i s) else 0) =
      fun t => if i = j then
        (if i = 1 then deriv pr t
         else σ' t * gB b i i t + σ t * (if i = 0 then -(2 * b t ^ 2 * hub b t)
            else 2 * b t ^ 2 * hub b t)) else 0 := by
  funext t
  have h2 : HasDerivAt (fun s => b s ^ 2) (2 * b t ^ 2 * hub b t) t :=
    ((hasDerivAt_a hb hpos t).pow 2).congr_deriv (by ring)
  have h3 : HasDerivAt (fun s => -(b s ^ 2)) (-(2 * b t ^ 2 * hub b t)) t := h2.neg
  by_cases hij : i = j
  · by_cases hi1 : i = 1
    · simp [hij.symm, hi1]
    · by_cases hi0 : i = 0
      · simp only [hij.symm, hi1, hi0, ite_true, ite_false, gB]
        exact ((hσ t).mul h3).deriv
      · simp only [hij.symm, hi1, hi0, ite_true, ite_false, gB]
        exact ((hσ t).mul h2).deriv
  · simp [hij]

lemma divS_diagA {σ pr σ' : ℝ → ℝ} (hσ : ∀ t, HasDerivAt σ (σ' t) t) (x : Pt) (c : Fin 4) :
    divS (adsm b) (diagA σ pr b) x c =
      if c = 1 then deriv pr (x 1) + 3 * hub b (x 1) * (pr (x 1) - σ (x 1)) else 0 := by
  have h : b (x 1) ≠ 0 := (hpos _).ne'
  have he : Ex (x 2) ≠ 0 := (Ex_pos _).ne'
  simp only [divS, diagA_eq, pd_lift2, deriv_diagA_factor hb hpos hσ, deriv_gE,
    gam_ads_apply hb hpos, adsm_inv b hpos, lift2]
  fin_cases c <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, GF, GG, gB, gE, diagA] <;>
    (try field_simp) <;> (try ring)

lemma isStressTensor_diagA {σ pr σ' : ℝ → ℝ} (hσ : ∀ t, HasDerivAt σ (σ' t) t)
    (hs : ContDiff ℝ ∞ σ) (hp : ContDiff ℝ ∞ pr)
    (hc : ∀ t, deriv pr t + 3 * hub b t * (pr t - σ t) = 0) :
    IsStressTensor (adsm b) (diagA σ pr b) where
  smooth := fun i j => by
    rw [diagA_eq]
    refine contDiff_lift2 ?_ (contDiff_gE i j)
    by_cases hij : i = j
    · by_cases hi1 : i = 1
      · simp only [hij.symm, hi1, ite_true]
        exact hp
      · simp only [hij.symm, hi1, ite_true, ite_false]
        exact hs.mul (contDiff_gB hb hpos i i)
    · simp only [hij, ite_false]; exact contDiff_const
  symm := fun x i j => by
    unfold diagA
    by_cases hij : i = j
    · subst hij; rfl
    · simp [hij, Ne.symm hij]
  conserved := fun x c => by
    rw [divS_diagA hb hpos hσ, hc]
    simp

end

/-- `u = 1/b²`. -/
def uf (b : ℝ → ℝ) (s : ℝ) : ℝ := 1 / b s ^ 2

def sigE (b : ℝ → ℝ) (s : ℝ) : ℝ := 3 * hub b s ^ 2 + 2 * deriv (hub b) s + 1 / b s ^ 2

def piE (b : ℝ → ℝ) (s : ℝ) : ℝ := 3 * (hub b s ^ 2 + 1 / b s ^ 2)

/-- `σ` of the classical part `Ein − TQ = σ g + (π − σ) dx¹⊗dx¹` (energy density `-σ`). -/
def qA (α β : ℝ) (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  sigE b s - (-(α / 6) * h1A b s - β * h3A b s)

/-- `π` of the classical part. -/
def rA (α β : ℝ) (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  piE b s - (-(α / 6) * h1A1 b s - β * (3 * (1 / b s ^ 2 + hub b s ^ 2) ^ 2))

def SclA (α β : ℝ) (b : ℝ → ℝ) : Stress :=
  fun x i j => Ein (adsm b) x i j - TQ α β (adsm b) x i j

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma contDiff_uf : ContDiff ℝ ∞ (uf b) :=
  contDiff_const.div (hb.pow 2) (fun t => pow_ne_zero 2 (hpos t).ne')

lemma ein_ads_eq_diag : Ein (adsm b) = diagA (sigE b) (piE b) b := by
  funext y i j
  rw [ein_ads hb hpos]
  rfl

lemma SclA_eq (α β : ℝ) : SclA α β b = diagA (qA α β b) (rA α β b) b := by
  funext y i j
  simp only [SclA, ein_ads hb hpos, TQ, H1_ads hb hpos, H3_ads hb hpos, diagA, qA, rA, sigE, piE]
  split_ifs <;> ring

lemma contDiff_sigE : ContDiff ℝ ∞ (sigE b) := by
  have hH := hub_contDiff hb hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub b)) := (contDiff_infty_iff_deriv.1 hH).2
  have hU := contDiff_uf hb hpos
  have e : sigE b = fun s => 3 * hub b s ^ 2 + 2 * deriv (hub b) s + uf b s := by
    funext s
    simp only [sigE, uf]
  rw [e]
  fun_prop

lemma contDiff_piE : ContDiff ℝ ∞ (piE b) := by
  have hH := hub_contDiff hb hpos
  have hU := contDiff_uf hb hpos
  have e : piE b = fun s => 3 * (hub b s ^ 2 + uf b s) := by
    funext s
    simp only [piE, uf]
  rw [e]
  fun_prop

lemma contDiff_qA (α β : ℝ) : ContDiff ℝ ∞ (qA α β b) := by
  have hH := hub_contDiff hb hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub b)) := (contDiff_infty_iff_deriv.1 hH).2
  have hH2 : ContDiff ℝ ∞ (deriv (deriv (hub b))) := (contDiff_infty_iff_deriv.1 hH1).2
  have hH3 : ContDiff ℝ ∞ (deriv (deriv (deriv (hub b)))) := (contDiff_infty_iff_deriv.1 hH2).2
  have hU := contDiff_uf hb hpos
  have e : qA α β b = fun s => 3 * hub b s ^ 2 + 2 * deriv (hub b) s + uf b s
      - (-(α / 6) * (-6 * (uf b s ^ 2 + 2 * uf b s * hub b s ^ 2 + 4 * uf b s * deriv (hub b) s
        - 18 * hub b s ^ 2 * deriv (hub b) s - 12 * hub b s * deriv (deriv (hub b)) s
        - 9 * deriv (hub b) s ^ 2 - 2 * deriv (deriv (deriv (hub b))) s))
        - β * (-((uf b s + hub b s ^ 2) * (uf b s - 3 * hub b s ^ 2 - 4 * deriv (hub b) s)))) := by
    funext s
    simp only [qA, sigE, h1A, h3A, uf]
  rw [e]
  fun_prop

lemma contDiff_rA (α β : ℝ) : ContDiff ℝ ∞ (rA α β b) := by
  have hH := hub_contDiff hb hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub b)) := (contDiff_infty_iff_deriv.1 hH).2
  have hH2 : ContDiff ℝ ∞ (deriv (deriv (hub b))) := (contDiff_infty_iff_deriv.1 hH1).2
  have hU := contDiff_uf hb hpos
  have e : rA α β b = fun s => 3 * (hub b s ^ 2 + uf b s)
      - (-(α / 6) * (18 * (uf b s ^ 2 - 2 * uf b s * hub b s ^ 2
        + 6 * hub b s ^ 2 * deriv (hub b) s + 2 * hub b s * deriv (deriv (hub b)) s
        - deriv (hub b) s ^ 2)) - β * (3 * (uf b s + hub b s ^ 2) ^ 2)) := by
    funext s
    simp only [rA, piE, h1A1, uf]
  rw [e]
  fun_prop

lemma isStressTensor_ein_ads : IsStressTensor (adsm b) (Ein (adsm b)) := by
  rw [ein_ads_eq_diag hb hpos]
  have hs := contDiff_sigE hb hpos
  refine isStressTensor_diagA hb hpos
    (fun t => ((hs.differentiable (by simp)) t).hasDerivAt) hs (contDiff_piE hb hpos) ?_
  intro t
  have hne : b t ≠ 0 := (hpos t).ne'
  have hd : HasDerivAt (fun t => 3 * (hub b t ^ 2 + 1 / b t ^ 2))
      (3 * (2 * hub b t * deriv (hub b) t + -2 * hub b t / b t ^ 2)) t :=
    ((((hasDerivAt_hub hb hpos t).pow 2).add (hasDerivAt_u hb hpos t)).const_mul 3).congr_deriv
      (by ring)
  have hf : piE b = fun t => 3 * (hub b t ^ 2 + 1 / b t ^ 2) := rfl
  rw [hf, hd.deriv]
  simp only [sigE]
  field_simp
  ring

lemma isStressTensor_SclA (α β : ℝ) : IsStressTensor (adsm b) (SclA α β b) := by
  rw [SclA_eq hb hpos]
  have hs := contDiff_qA hb hpos α β
  refine isStressTensor_diagA hb hpos
    (fun t => ((hs.differentiable (by simp)) t).hasDerivAt) hs (contDiff_rA hb hpos α β) ?_
  intro t
  have hne : b t ≠ 0 := (hpos t).ne'
  have h0 := hasDerivAt_hub hb hpos t
  have h1 := hasDerivAt_hub1 hb hpos t
  have h2 := hasDerivAt_hub2 hb hpos t
  have hu := hasDerivAt_u hb hpos t
  have eK2 : HasDerivAt (fun t => hub b t ^ 2) (2 * hub b t * deriv (hub b) t) t :=
    (h0.pow 2).congr_deriv (by ring)
  have eu2 : HasDerivAt (fun t => (1 / b t ^ 2) ^ 2)
      (2 * (1 / b t ^ 2) * (-2 * hub b t / b t ^ 2)) t :=
    (hu.pow 2).congr_deriv (by ring)
  have euK : HasDerivAt (fun t => 1 / b t ^ 2 * hub b t ^ 2)
      (-2 * hub b t / b t ^ 2 * hub b t ^ 2 + 1 / b t ^ 2 * (2 * hub b t * deriv (hub b) t)) t :=
    hu.mul eK2
  have eKK1 : HasDerivAt (fun t => hub b t ^ 2 * deriv (hub b) t)
      (2 * hub b t * deriv (hub b) t * deriv (hub b) t
        + hub b t ^ 2 * deriv (deriv (hub b)) t) t := eK2.mul h1
  have eKK2 : HasDerivAt (fun t => hub b t * deriv (deriv (hub b)) t)
      (deriv (hub b) t * deriv (deriv (hub b)) t
        + hub b t * deriv (deriv (deriv (hub b))) t) t := h0.mul h2
  have eK1sq : HasDerivAt (fun t => deriv (hub b) t ^ 2)
      (2 * deriv (hub b) t * deriv (deriv (hub b)) t) t :=
    (h1.pow 2).congr_deriv (by ring)
  have esum : HasDerivAt (fun t => (1 / b t ^ 2 + hub b t ^ 2) ^ 2)
      (2 * (1 / b t ^ 2 + hub b t ^ 2) * (-2 * hub b t / b t ^ 2
        + 2 * hub b t * deriv (hub b) t)) t :=
    ((hu.add eK2).pow 2).congr_deriv (by simp only [Pi.add_apply]; ring)
  have hd : HasDerivAt (fun t => 3 * hub b t ^ 2 + 3 * (1 / b t ^ 2)
      + 3 * α * ((1 / b t ^ 2) ^ 2 - 2 * (1 / b t ^ 2 * hub b t ^ 2)
        + 6 * (hub b t ^ 2 * deriv (hub b) t) + 2 * (hub b t * deriv (deriv (hub b)) t)
        - deriv (hub b) t ^ 2)
      + 3 * β * (1 / b t ^ 2 + hub b t ^ 2) ^ 2)
      (3 * (2 * hub b t * deriv (hub b) t) + 3 * (-2 * hub b t / b t ^ 2)
      + 3 * α * (2 * (1 / b t ^ 2) * (-2 * hub b t / b t ^ 2)
        - 2 * (-2 * hub b t / b t ^ 2 * hub b t ^ 2
          + 1 / b t ^ 2 * (2 * hub b t * deriv (hub b) t))
        + 6 * (2 * hub b t * deriv (hub b) t * deriv (hub b) t
          + hub b t ^ 2 * deriv (deriv (hub b)) t)
        + 2 * (deriv (hub b) t * deriv (deriv (hub b)) t
          + hub b t * deriv (deriv (deriv (hub b))) t)
        - 2 * deriv (hub b) t * deriv (deriv (hub b)) t)
      + 3 * β * (2 * (1 / b t ^ 2 + hub b t ^ 2) * (-2 * hub b t / b t ^ 2
        + 2 * hub b t * deriv (hub b) t))) t :=
    (((eK2.const_mul 3).add (hu.const_mul 3)).add
      (((((eu2.sub (euK.const_mul 2)).add (eKK1.const_mul 6)).add (eKK2.const_mul 2)).sub
        eK1sq).const_mul (3 * α))).add (esum.const_mul (3 * β))
  have hf : rA α β b = fun t => 3 * hub b t ^ 2 + 3 * (1 / b t ^ 2)
      + 3 * α * ((1 / b t ^ 2) ^ 2 - 2 * (1 / b t ^ 2 * hub b t ^ 2)
        + 6 * (hub b t ^ 2 * deriv (hub b) t) + 2 * (hub b t * deriv (deriv (hub b)) t)
        - deriv (hub b) t ^ 2)
      + 3 * β * (1 / b t ^ 2 + hub b t ^ 2) ^ 2 := by
    funext s
    simp only [rA, piE, h1A1]
    ring
  rw [hf, hd.deriv]
  simp only [qA, sigE, h1A, h3A]
  field_simp
  ring

lemma ein_ads_mem_anomW {α β : ℝ} (hconf : ConfFlat (adsm b))
    (hN : ∀ t, 0 ≤ rA α β b t - qA α β b t) (hσ : ∀ t, qA α β b t ≤ 0) :
    Ein (adsm b) ∈ T_anomW α β (adsm b) := by
  refine ⟨hconf, isStressTensor_ein_ads hb hpos, SclA α β b,
    ⟨isStressTensor_SclA hb hpos α β, ?_⟩, fun x i j => by simp [SclA]⟩
  rw [SclA_eq hb hpos]
  exact wec_diagA hσ hN

lemma ein_ads_mem_anom {α β : ℝ} (hconf : ConfFlat (adsm b))
    (hN : ∀ t, 0 ≤ rA α β b t - qA α β b t) :
    Ein (adsm b) ∈ T_anom α β (adsm b) := by
  refine ⟨hconf, isStressTensor_ein_ads hb hpos, SclA α β b,
    ⟨isStressTensor_SclA hb hpos α β, ?_⟩, fun x i j => by simp [SclA]⟩
  rw [SclA_eq hb hpos]
  exact nec_diagA hN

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

lemma anec_neg_of_profile' {a q Hf τ : ℝ → ℝ} {m0 C : ℝ} (hac : Continuous a) (hm : 0 < m0)
    (h1 : ∀ t, m0 ≤ a t)
    (hq : Continuous q) (hq0 : ∀ t, 0 < q t) (hH : ∀ t, HasDerivAt Hf (q t) t)
    (hB : ∀ t, |Hf t| ≤ C)
    (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l) (htop : Tendsto τ atTop atTop)
    (hbot : Tendsto τ atBot atBot) :
    Integrable (fun l => -2 * q (τ l) / a (τ l) ^ 2) ∧
      (∫ l, -2 * q (τ l) / a (τ l) ^ 2) < 0 := by
  have ha0 : ∀ t, 0 < a t := fun t => lt_of_lt_of_le hm (h1 t)
  have hk : 0 < 2 / m0 := by positivity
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
  have hdΨ : ∀ t, HasDerivAt (fun t => Φ t + 2 / m0 * Hf t) (-2 * q t / a t + 2 / m0 * q t) t :=
    fun t => (hΦ t).add ((hH t).const_mul (2 / m0))
  have hΨ : Monotone (fun t => Φ t + 2 / m0 * Hf t) :=
    monotone_of_deriv_nonneg (fun t => (hdΨ t).differentiableAt) (fun t => by
      rw [(hdΨ t).deriv]
      have h2 : q t / a t ≤ q t / m0 := div_le_div_of_nonneg_left (hq0 t).le hm (h1 t)
      have e : -2 * q t / a t = -2 * (q t / a t) := by ring
      have e' : 2 / m0 * q t = 2 * (q t / m0) := by ring
      rw [e, e']
      linarith)
  have hC : ∀ t, -C ≤ Hf t ∧ Hf t ≤ C := fun t => abs_le.mp (hB t)
  have hC0 : 0 ≤ C := le_trans (abs_nonneg _) (hB 0)
  have hkC : 0 ≤ 4 / m0 * C := by positivity
  have hlow : ∀ t, -(4 / m0 * C) ≤ Φ t := by
    intro t
    rcases le_total 0 t with ht | ht
    · have := hΨ ht
      simp only [hΦ0] at this
      have p1 := mul_nonneg hk.le (by linarith [(hC 0).1] : 0 ≤ Hf 0 + C)
      have p2 := mul_nonneg hk.le (by linarith [(hC t).2] : 0 ≤ C - Hf t)
      have e : 4 / m0 * C = 2 / m0 * C + 2 / m0 * C := by ring
      linarith
    · have := hΦanti.antitone ht
      linarith
  have hup : ∀ t, Φ t ≤ 4 / m0 * C := by
    intro t
    rcases le_total 0 t with ht | ht
    · have := hΦanti.antitone ht
      linarith
    · have := hΨ ht
      simp only [hΦ0] at this
      have p1 := mul_nonneg hk.le (by linarith [(hC 0).2] : 0 ≤ C - Hf 0)
      have p2 := mul_nonneg hk.le (by linarith [(hC t).1] : 0 ≤ Hf t + C)
      have e : 4 / m0 * C = 2 / m0 * C + 2 / m0 * C := by ring
      linarith
  have hbb : BddBelow (Set.range Φ) := ⟨-(4 / m0 * C), by rintro _ ⟨t, rfl⟩; exact hlow t⟩
  have hba : BddAbove (Set.range Φ) := ⟨4 / m0 * C, by rintro _ ⟨t, rfl⟩; exact hup t⟩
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

/-! ### AdS₃-sliced metric: conformal flatness, the null geodesic, achronality -/

lemma confFlat_ads {b f : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
    (hf : ∀ t, HasDerivAt f (1 / b t) t) : ConfFlat (adsm b) := by
  have hfs : ContDiff ℝ ∞ f := by
    refine contDiff_infty_iff_deriv.2 ⟨fun t => (hf t).differentiableAt, ?_⟩
    rw [show deriv f = fun t => 1 / b t from funext fun t => (hf t).deriv]
    exact contDiff_const.div hb (fun t => (hpos t).ne')
  have hcd : ∀ t, HasDerivAt (fun s => Real.cos (f s)) (-Real.sin (f t) * (1 / b t)) t :=
    fun t => (Real.hasDerivAt_cos (f t)).comp t (hf t)
  have hsd : ∀ t, HasDerivAt (fun s => Real.sin (f s)) (Real.cos (f t) * (1 / b t)) t :=
    fun t => (Real.hasDerivAt_sin (f t)).comp t (hf t)
  refine ⟨lift2 b (fun w => (Real.exp w)⁻¹),
    fun x => ![x 0, Real.cos (f (x 1)) * Real.exp (x 2), Real.sin (f (x 1)) * Real.exp (x 2), x 3],
    fun x => mul_pos (hpos _) (inv_pos.mpr (Real.exp_pos _)),
    contDiff_lift2 hb (Real.contDiff_exp.inv (fun w => (Real.exp_pos w).ne')), ?_, ?_⟩
  · intro c
    fin_cases c
    · exact contDiff_coord 0
    · exact contDiff_lift2 (Real.contDiff_cos.comp hfs) Real.contDiff_exp
    · exact contDiff_lift2 (Real.contDiff_sin.comp hfs) Real.contDiff_exp
    · exact contDiff_coord 3
  · intro x i j
    have hne : b (x 1) ≠ 0 := (hpos _).ne'
    have hW : Real.exp (x 2) ≠ 0 := (Real.exp_pos _).ne'
    have hsc := Real.sin_sq_add_cos_sq (f (x 1))
    have pc : ∀ μ : Fin 4, pd μ (fun y : Pt => Real.cos (f (y 1)) * Real.exp (y 2)) x =
        (if μ = 1 then -Real.sin (f (x 1)) * (1 / b (x 1)) else if μ = 2 then Real.cos (f (x 1))
          else 0) * Real.exp (x 2) := fun μ => by
      have h := congrFun (pd_lift2 (fun s => Real.cos (f s)) Real.exp μ) x
      simp only [lift2] at h
      refine Eq.trans h ?_
      fin_cases μ <;> simp [(hcd (x 1)).deriv, Real.deriv_exp]
    have ps : ∀ μ : Fin 4, pd μ (fun y : Pt => Real.sin (f (y 1)) * Real.exp (y 2)) x =
        (if μ = 1 then Real.cos (f (x 1)) * (1 / b (x 1)) else if μ = 2 then Real.sin (f (x 1))
          else 0) * Real.exp (x 2) := fun μ => by
      have h := congrFun (pd_lift2 (fun s => Real.sin (f s)) Real.exp μ) x
      simp only [lift2] at h
      refine Eq.trans h ?_
      fin_cases μ <;> simp [(hsd (x 1)).deriv, Real.deriv_exp]
    have hE : Ex (x 2) = ((Real.exp (x 2))⁻¹) ^ 2 := by rw [Ex_eq, Real.exp_neg]
    simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, pc, ps, pd_coord, adsm_apply, lift2]
    fin_cases i <;> fin_cases j <;>
      simp [gB, gE, Matrix.diagonal_apply, pd_coord, pc, ps, hE] <;> (try field_simp) <;>
      (try ring) <;> (first | linarith [hsc] | exact Or.inr trivial)

/-- The null geodesic of the AdS₃-sliced metric: `x¹ = s(l)`, `x⁰ = tan θ`, `x² = -log cos θ`,
`θ = f(s(l))`. -/
def gamA (f s : ℝ → ℝ) : ℝ → Pt :=
  fun l => ![Real.tan (f (s l)), s l, -Real.log (Real.cos (f (s l))), 0]

/-- Its velocity. -/
def kA (b f s : ℝ → ℝ) (l : ℝ) : Fin 4 → ℝ :=
  ![1 / (Real.cos (f (s l)) ^ 2 * b (s l) ^ 2), 1 / b (s l),
    Real.sin (f (s l)) / (Real.cos (f (s l)) * b (s l) ^ 2), 0]

lemma Ex_neg_log {c : ℝ} (hc : 0 < c) : Ex (-Real.log c) = c ^ 2 := by
  unfold Ex
  rw [show -2 * -Real.log c = Real.log c + Real.log c by ring, Real.exp_add, Real.exp_log hc]
  ring

section
variable {b f s : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
  (hf : ∀ t, HasDerivAt f (1 / b t) t) (hcos : ∀ t, 0 < Real.cos (f t))
  (hs : ∀ l, HasDerivAt s (1 / b (s l)) l)
include hpos hf hcos hs

omit hcos in
lemma hasDerivAt_theta (l : ℝ) : HasDerivAt (fun l => f (s l)) (1 / b (s l) ^ 2) l :=
  ((hf (s l)).comp l (hs l)).congr_deriv (by
    have := (hpos (s l)).ne'
    field_simp)

lemma vel_gamA (l : ℝ) : vel (gamA f s) l = kA b f s l := by
  have hc := (hcos (s l)).ne'
  have hbn := (hpos (s l)).ne'
  have hθ := hasDerivAt_theta hpos hf hs l
  funext i
  fin_cases i
  · have h0 : HasDerivAt (fun l => Real.tan (f (s l)))
        (1 / Real.cos (f (s l)) ^ 2 * (1 / b (s l) ^ 2)) l :=
      HasDerivAt.comp (h := fun l => f (s l)) (h₂ := Real.tan) l (Real.hasDerivAt_tan hc) hθ
    have h1 : HasDerivAt (fun l => Real.tan (f (s l)))
        (1 / (Real.cos (f (s l)) ^ 2 * b (s l) ^ 2)) l := h0.congr_deriv (by field_simp)
    exact h1.deriv
  · exact (hs l).deriv
  · have hcθ : HasDerivAt (fun l => Real.cos (f (s l)))
        (-Real.sin (f (s l)) * (1 / b (s l) ^ 2)) l :=
      HasDerivAt.comp (h := fun l => f (s l)) (h₂ := Real.cos) l (Real.hasDerivAt_cos _) hθ
    have h1 : HasDerivAt (fun l => -Real.log (Real.cos (f (s l))))
        (Real.sin (f (s l)) / (Real.cos (f (s l)) * b (s l) ^ 2)) l :=
      ((hcθ.log hc).neg).congr_deriv (by field_simp)
    exact h1.deriv
  · exact deriv_const l 0

include hb in
lemma geodesic_gamA : IsCompleteGeodesic (adsm b) (gamA f s) := by
  intro l i
  have hc := (hcos (s l)).ne'
  have hbn := (hpos (s l)).ne'
  have hθ := hasDerivAt_theta hpos hf hs l
  have hEx : Ex (-Real.log (Real.cos (f (s l)))) = Real.cos (f (s l)) ^ 2 := Ex_neg_log (hcos _)
  have hsc := Real.sin_sq_add_cos_sq (f (s l))
  have hcθ : HasDerivAt (fun l => Real.cos (f (s l)))
      (-Real.sin (f (s l)) * (1 / b (s l) ^ 2)) l :=
    HasDerivAt.comp (h := fun l => f (s l)) (h₂ := Real.cos) l (Real.hasDerivAt_cos _) hθ
  have hsθ : HasDerivAt (fun l => Real.sin (f (s l)))
      (Real.cos (f (s l)) * (1 / b (s l) ^ 2)) l :=
    HasDerivAt.comp (h := fun l => f (s l)) (h₂ := Real.sin) l (Real.hasDerivAt_sin _) hθ
  have hbs : HasDerivAt (fun l => b (s l)) (hub b (s l) * b (s l) * (1 / b (s l))) l :=
    (hasDerivAt_a hb hpos (s l)).comp l (hs l)
  refine ⟨?_, ?_⟩
  · have hv := vel_gamA hpos hf hcos hs l
    fin_cases i
    · exact (HasDerivAt.comp (h := fun l => f (s l)) (h₂ := Real.tan) l
        (Real.hasDerivAt_tan hc) hθ).differentiableAt
    · exact (hs l).differentiableAt
    · exact ((hcθ.log hc).neg).differentiableAt
    · exact differentiableAt_const 0
  · have e : (fun l => vel (gamA f s) l i) = fun l => kA b f s l i := by
      funext l'
      rw [vel_gamA hpos hf hcos hs]
    rw [e, vel_gamA hpos hf hcos hs]
    simp only [gam_ads_apply hb hpos]
    fin_cases i
    · have h0 := ((hcθ.pow 2).mul (hbs.pow 2)).inv
        (mul_ne_zero (pow_ne_zero 2 hc) (pow_ne_zero 2 hbn))
      refine (h0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun l' => ?_)).congr_deriv ?_
      · simp [kA]
      · simp [Fin.sum_univ_four, kA, gamA, GF, GG, hEx]
        field_simp
        ring
    · have h1 := hbs.inv hbn
      refine (h1.congr_of_eventuallyEq (Filter.Eventually.of_forall fun l' => ?_)).congr_deriv ?_
      · simp [kA]
      · simp [Fin.sum_univ_four, kA, gamA, GF, GG, hEx]
        field_simp
        clear hcθ hsθ hbs hθ hf hs hb hEx
        linear_combination (-(hub b (s l))) * hsc
    · have h2 := hsθ.div (hcθ.mul (hbs.pow 2)) (mul_ne_zero hc (pow_ne_zero 2 hbn))
      refine (h2.congr_of_eventuallyEq (Filter.Eventually.of_forall fun l' => ?_)).congr_deriv ?_
      · simp [kA]
      · simp [Fin.sum_univ_four, kA, gamA, GF, GG, hEx]
        field_simp
        clear hcθ hsθ hbs hθ hf hs hb hEx
        linear_combination (1 : ℝ) * hsc
    · refine (hasDerivAt_const l (0 : ℝ)).congr_deriv ?_
      simp [kA, gamA, GF, GG, Fin.sum_univ_four]

omit hb in
lemma null_gamA : IsNull (adsm b) (gamA f s) := by
  intro l
  have hc := (hcos (s l)).ne'
  have hbn := (hpos (s l)).ne'
  have hEx : Ex (-Real.log (Real.cos (f (s l)))) = Real.cos (f (s l)) ^ 2 := Ex_neg_log (hcos _)
  have hsc := Real.sin_sq_add_cos_sq (f (s l))
  rw [vel_gamA hpos hf hcos hs]
  refine ⟨fun h0 => ?_, ?_⟩
  · have := congrFun h0 1
    simp [kA, hbn] at this
  · rw [adsm_quad]
    simp [kA, gamA, hEx]
    field_simp
    clear hf hs hEx
    linear_combination (1 : ℝ) * hsc

include hb in
lemma along_ein_gamA (l : ℝ) :
    along (Ein (adsm b)) (gamA f s) l
      = -2 * (deriv (hub b) (s l) - 1 / b (s l) ^ 2) / b (s l) ^ 2 := by
  have hc := (hcos (s l)).ne'
  have hbn := (hpos (s l)).ne'
  have hEx : Ex (-Real.log (Real.cos (f (s l)))) = Real.cos (f (s l)) ^ 2 := Ex_neg_log (hcos _)
  have hsc := Real.sin_sq_add_cos_sq (f (s l))
  rw [ein_ads_eq_diag hb hpos]
  unfold along
  rw [vel_gamA hpos hf hcos hs, diagA_quad]
  simp [kA, gamA, hEx, sigE, piE]
  field_simp
  clear hf hs hEx hb
  linear_combination (3 * hub b (s l) ^ 2 * b (s l) ^ 2 + 2 * deriv (hub b) (s l) * b (s l) ^ 2 + 1) * hsc

end

/-- Achronality of the null geodesic of the AdS₃-sliced metric: in the conformal Minkowski
coordinates it is the straight null line `Y = T`, `X = 1`, and `e^{x²} sin f(x¹) − x⁰` strictly
decreases along almost-everywhere timelike future-directed curves. -/
lemma achronal_ads {b f s : ℝ → ℝ} {Kf : NNReal} (hpos : ∀ t, 0 < b t)
    (hf : ∀ t, HasDerivAt f (1 / b t) t) (hL : LipschitzWith Kf f)
    (hcos : ∀ t, 0 < Real.cos (f t)) : Achronal (adsm b) (gamA f s) := by
  rintro c s₁ s₂ hlt ⟨hac, htl⟩ ⟨⟨l₁, e₁⟩, ⟨l₂, e₂⟩⟩
  have h1 : AbsolutelyContinuousOnInterval (fun s => Real.sin (f (c s 1))) s₁ s₂ :=
    (Real.lipschitzWith_sin.comp hL).comp_absolutelyContinuousOnInterval (hac 1)
  obtain ⟨M, hM⟩ := (isCompact_uIcc (a := s₁) (b := s₂)).bddAbove_image (hac 2).continuousOn
  have hLipE : LipschitzOnWith ⟨Real.exp M, (Real.exp_pos M).le⟩ Real.exp (Set.Iic M) := by
    refine Convex.lipschitzOnWith_of_nnnorm_deriv_le
      (fun x _ => Real.differentiableAt_exp) (fun x hx => ?_) (convex_Iic M)
    rw [Real.deriv_exp]
    have h3 : ‖Real.exp x‖ ≤ Real.exp M := by
      rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos x)]
      exact Real.exp_le_exp.mpr hx
    exact_mod_cast h3
  have h2 : AbsolutelyContinuousOnInterval (fun s => Real.exp (c s 2)) s₁ s₂ :=
    hLipE.comp_absolutelyContinuousOnInterval
      (fun u hu => hM (Set.mem_image_of_mem _ hu)) (hac 2)
  have hFac : AbsolutelyContinuousOnInterval
      (fun s => Real.exp (c s 2) * Real.sin (f (c s 1)) - c s 0) s₁ s₂ :=
    (h2.fun_mul h1).sub (hac 0)
  have hneg : ∀ᵐ u : ℝ, u ∈ Set.Icc s₁ s₂ →
      deriv (fun s => Real.exp (c s 2) * Real.sin (f (c s 1)) - c s 0) u < 0 := by
    filter_upwards [htl, (hac 0).ae_differentiableAt, (hac 1).ae_differentiableAt,
      (hac 2).ae_differentiableAt] with u hu d0 d1 d2 huI
    have huU : u ∈ Set.uIcc s₁ s₂ := by rw [Set.uIcc_of_le hlt.le]; exact huI
    obtain ⟨hv0, hm⟩ := hu huI
    have D0 := (d0 huU).hasDerivAt
    have D1 := (d1 huU).hasDerivAt
    have D2 := (d2 huU).hasDerivAt
    have Dsin : HasDerivAt (fun s => Real.sin (f (c s 1)))
        (Real.cos (f (c u 1)) * (1 / b (c u 1) * deriv (fun s => c s 1) u)) u :=
      HasDerivAt.comp (h := fun s => f (c s 1)) (h₂ := Real.sin) u (Real.hasDerivAt_sin _)
        (HasDerivAt.comp (h := fun s => c s 1) (h₂ := f) u (hf (c u 1)) D1)
    have Dexp : HasDerivAt (fun s => Real.exp (c s 2))
        (Real.exp (c u 2) * deriv (fun s => c s 2) u) u :=
      HasDerivAt.comp (h := fun s => c s 2) (h₂ := Real.exp) u (Real.hasDerivAt_exp _) D2
    have hF : HasDerivAt (fun s => Real.exp (c s 2) * Real.sin (f (c s 1)) - c s 0)
        (Real.exp (c u 2) * deriv (fun s => c s 2) u * Real.sin (f (c u 1))
          + Real.exp (c u 2) * (Real.cos (f (c u 1)) * (1 / b (c u 1) * deriv (fun s => c s 1) u))
          - deriv (fun s => c s 0) u) u := (Dexp.mul Dsin).sub D0
    rw [hF.deriv]
    rw [adsm_quad] at hm
    have hB : 0 < b (c u 1) := hpos _
    have hW : 0 < Real.exp (c u 2) := Real.exp_pos _
    have hEW : Ex (c u 2) * Real.exp (c u 2) ^ 2 = 1 := by
      rw [Ex_eq, Real.exp_neg]
      field_simp
    have hsc := Real.sin_sq_add_cos_sq (f (c u 1))
    set v0 := deriv (fun s => c s 0) u with hv0d
    set v1 := deriv (fun s => c s 1) u with hv1d
    set v2 := deriv (fun s => c s 2) u with hv2d
    set sn := Real.sin (f (c u 1))
    set cs := Real.cos (f (c u 1))
    set W := Real.exp (c u 2)
    set B := b (c u 1)
    set E := Ex (c u 2)
    have hv0' : 0 < v0 := hv0
    have hm' : -(B ^ 2 * E * v0 ^ 2) + v1 ^ 2 + B ^ 2 * v2 ^ 2 + B ^ 2 * E * vel c u 3 ^ 2 < 0 := hm
    have hm2 : v1 ^ 2 + B ^ 2 * v2 ^ 2 < B ^ 2 * E * v0 ^ 2 := by
      have : 0 ≤ B ^ 2 * E * vel c u 3 ^ 2 :=
        mul_nonneg (mul_nonneg (sq_nonneg _) (Ex_pos _).le) (sq_nonneg _)
      linarith
    -- with `w = v1 / B`: `W² (w² + v2²) < v0²`
    have hw : (v1 / B) ^ 2 + v2 ^ 2 < E * v0 ^ 2 := by
      have e : (v1 / B) ^ 2 + v2 ^ 2 = (v1 ^ 2 + B ^ 2 * v2 ^ 2) / B ^ 2 := by field_simp
      rw [e, div_lt_iff₀ (by positivity)]
      linarith
    have hw2 : W ^ 2 * ((v1 / B) ^ 2 + v2 ^ 2) < v0 ^ 2 := by
      have := mul_lt_mul_of_pos_left hw (by positivity : 0 < W ^ 2)
      have e : W ^ 2 * (E * v0 ^ 2) = v0 ^ 2 := by
        rw [← mul_assoc, mul_comm (W ^ 2) E, hEW, one_mul]
      linarith
    have hCS : (v2 * sn + v1 / B * cs) ^ 2 ≤ (v1 / B) ^ 2 + v2 ^ 2 := by
      nlinarith [sq_nonneg (v2 * cs - v1 / B * sn)]
    have key : W * (v2 * sn + v1 / B * cs) < v0 := by
      by_contra hge
      have hge := not_lt.mp hge
      have h3 : v0 ^ 2 ≤ (W * (v2 * sn + v1 / B * cs)) ^ 2 := pow_le_pow_left₀ hv0'.le hge 2
      have h4 : (W * (v2 * sn + v1 / B * cs)) ^ 2 ≤ W ^ 2 * ((v1 / B) ^ 2 + v2 ^ 2) := by
        rw [mul_pow]
        exact mul_le_mul_of_nonneg_left hCS (sq_nonneg _)
      linarith
    have e3 : W * v2 * sn + W * (cs * (1 / B * v1)) - v0
        = W * (v2 * sn + v1 / B * cs) - v0 := by ring
    rw [e3]
    linarith
  have hlt' := ac_lt hlt hFac hneg
  have hend : ∀ l, Real.exp (gamA f s l 2) * Real.sin (f (gamA f s l 1)) - gamA f s l 0 = 0 := by
    intro l
    have hc := hcos (s l)
    have e0 : gamA f s l 0 = Real.tan (f (s l)) := rfl
    have e1' : gamA f s l 1 = s l := rfl
    have e2' : gamA f s l 2 = -Real.log (Real.cos (f (s l))) := rfl
    rw [e0, e1', e2', Real.exp_neg, Real.exp_log hc, Real.tan_eq_sin_div_cos]
    field_simp
    ring
  have z1 : Real.exp (c s₁ 2) * Real.sin (f (c s₁ 1)) - c s₁ 0 = 0 := by
    rw [← e₁]; exact hend l₁
  have z2 : Real.exp (c s₂ 2) * Real.sin (f (c s₂ 1)) - c s₂ 0 = 0 := by
    rw [← e₂]; exact hend l₂
  simp only [z1, z2, lt_self_iff_false] at hlt'

/-- An AdS₃-sliced chart with `b ≥ m₀ > 0`, `Y = K' − 1/b² > 0` with bounded primitive, and a
conformal angle `f` with `cos f > 0`, whose Einstein tensor is admitted by `T`, refutes
`MC[T, A_true]`. -/
lemma ads_counter {b f Hf : ℝ → ℝ} {m0 C : ℝ} {Kf : NNReal} (hb : ContDiff ℝ ∞ b) (hm : 0 < m0)
    (h1 : ∀ t, m0 ≤ b t) (hf : ∀ t, HasDerivAt f (1 / b t) t) (hL : LipschitzWith Kf f)
    (hcos : ∀ t, 0 < Real.cos (f t))
    (hq0 : ∀ t, 0 < deriv (hub b) t - 1 / b t ^ 2)
    (hH : ∀ t, HasDerivAt Hf (deriv (hub b) t - 1 / b t ^ 2) t) (hB : ∀ t, |Hf t| ≤ C)
    (T : MatterLaw) (hmem : Ein (adsm b) ∈ T (adsm b)) : ¬ MC T A_true := by
  have hpos : ∀ t, 0 < b t := fun t => lt_of_lt_of_le hm (h1 t)
  obtain ⟨s, hs, htop, hbot⟩ := exists_tau' hb.continuous hm h1
  have hqc : Continuous (fun t => deriv (hub b) t - 1 / b t ^ 2) :=
    ((contDiff_infty_iff_deriv.1 (hub_contDiff hb hpos)).2).continuous.sub
      (continuous_const.div (hb.continuous.pow 2) (fun t => pow_ne_zero 2 (hpos t).ne'))
  have hal : along (Ein (adsm b)) (gamA f s)
      = fun l => -2 * (deriv (hub b) (s l) - 1 / b (s l) ^ 2) / b (s l) ^ 2 :=
    funext fun l => along_ein_gamA hb hpos hf hcos hs l
  obtain ⟨hint, hneg⟩ := anec_neg_of_profile' hb.continuous hm h1 hqc hq0 hH hB hs htop hbot
  intro hMC
  have := hMC (adsm b) (Ein (adsm b)) _ (isSpacetime_ads hb hpos) hmem (fun x i j => rfl) trivial
    (geodesic_gamA hb hpos hf hcos hs) (null_gamA hpos hf hcos hs)
    (achronal_ads hpos hf hL hcos) (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

/-! ### The profile `b = b₀ cosh(c x¹)` on the AdS₃-sliced metric -/

def bA (b0 c : ℝ) : ℝ → ℝ := fun s => b0 * Real.cosh (c * s)

/-- Conformal angle `f = arctan(sinh(c s)) / (c b₀)`, `f' = 1/b`. -/
def fA (b0 c : ℝ) : ℝ → ℝ := fun t => Real.arctan (Real.sinh (c * t)) / c / b0

lemma bA_contDiff (b0 c : ℝ) : ContDiff ℝ ∞ (bA b0 c) := contDiff_const.mul (contDiff_cosh_mul c)

lemma bA_ge {b0 : ℝ} (hb0 : 0 < b0) (c t : ℝ) : b0 ≤ bA b0 c t := by
  unfold bA
  nlinarith [Real.one_le_cosh (c * t)]

lemma hub_bA {b0 : ℝ} (hb0 : b0 ≠ 0) (c : ℝ) : hub (bA b0 c) = fun s => c * Th c s := by
  funext t
  have hc' : Real.cosh (c * t) ≠ 0 := (Real.cosh_pos _).ne'
  have hd : HasDerivAt (bA b0 c) (b0 * (Real.sinh (c * t) * c)) t :=
    (hasDerivAt_cosh_mul c t).const_mul b0
  simp only [hub, hd.deriv, bA, Th]
  field_simp

lemma u_bA {b0 : ℝ} (hb0 : b0 ≠ 0) (c t : ℝ) :
    1 / bA b0 c t ^ 2 = 1 / b0 ^ 2 * (1 - Th c t ^ 2) := by
  have hc' : Real.cosh (c * t) ≠ 0 := (Real.cosh_pos _).ne'
  rw [one_sub_Th_sq]
  unfold bA
  field_simp

lemma NA_bA (α β : ℝ) {b0 : ℝ} (hb0 : b0 ≠ 0) (c t : ℝ) :
    rA α β (bA b0 c) t - qA α β (bA b0 c) t = (1 - Th c t ^ 2) *
      ((1 - Th c t ^ 2) * (-2 * (c ^ 2 - 1 / b0 ^ 2)
          * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 + 1))
        + Th c t ^ 2 * (2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (α - β) - 1))) := by
  simp only [rA, qA, piE, sigE, h1A, h1A1, h3A, hub_bA hb0, d1_aP, d2_aP, d3_aP, u_bA hb0]
  ring

lemma qA_bA (α β : ℝ) {b0 : ℝ} (hb0 : b0 ≠ 0) (c t : ℝ) :
    -(qA α β (bA b0 c) t) =
      ((1 / b0 ^ 2) ^ 2 * (α + β) + 4 * (1 / b0 ^ 2) * c ^ 2 * (α - β) - 1 / b0 ^ 2
          - 5 * α * (c ^ 2) ^ 2 - 2 * c ^ 2) * (1 - Th c t ^ 2) ^ 2
      + (2 * (1 / b0 ^ 2) * c ^ 2 * (α - β) - 1 / b0 ^ 2 - 2 * α * (c ^ 2) ^ 2
          - 4 * β * (c ^ 2) ^ 2 - 5 * c ^ 2) * (Th c t ^ 2 * (1 - Th c t ^ 2))
      + (-3 * c ^ 2 * (β * c ^ 2 + 1)) * (Th c t ^ 2) ^ 2 := by
  simp only [qA, sigE, h1A, h3A, hub_bA hb0, d1_aP, d2_aP, d3_aP, u_bA hb0]
  ring

section
variable {b0 c : ℝ} (hb0 : 0 < b0) (hc : 0 < c) (hbc : 1 < c ^ 2 * b0 ^ 2)
include hb0 hc

lemma hasDerivAt_fA (t : ℝ) : HasDerivAt (fA b0 c) (1 / bA b0 c t) t := by
  have hc' : Real.cosh (c * t) ≠ 0 := (Real.cosh_pos _).ne'
  refine ((hasDerivAt_eta c hc t).div_const b0).congr_deriv ?_
  unfold bA
  field_simp

lemma lipschitz_fA : LipschitzWith ⟨1 / b0, by positivity⟩ (fA b0 c) := by
  refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hasDerivAt_fA hb0 hc t).differentiableAt)
    (fun t => ?_)
  rw [(hasDerivAt_fA hb0 hc t).deriv]
  have hbt : 0 < bA b0 c t := lt_of_lt_of_le hb0 (bA_ge hb0 c t)
  have h3 : ‖1 / bA b0 c t‖ ≤ 1 / b0 := by
    rw [Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact one_div_le_one_div_of_le hb0 (bA_ge hb0 c t)
  exact_mod_cast h3

include hbc

lemma cb_ge : 1 ≤ c * b0 := by
  by_contra h
  have h := not_le.mp h
  have h0 : 0 < c * b0 := mul_pos hc hb0
  nlinarith

lemma cos_fA_pos (t : ℝ) : 0 < Real.cos (fA b0 c t) := by
  have hd := cb_ge hb0 hc hbc
  have hd0 : 0 < c * b0 := mul_pos hc hb0
  have ha1 := Real.arctan_lt_pi_div_two (Real.sinh (c * t))
  have ha2 := Real.neg_pi_div_two_lt_arctan (Real.sinh (c * t))
  have e : fA b0 c t = Real.arctan (Real.sinh (c * t)) / (c * b0) := by
    unfold fA
    rw [div_div]
  rw [e]
  apply Real.cos_pos_of_mem_Ioo
  constructor
  · rcases le_or_gt 0 (Real.arctan (Real.sinh (c * t))) with h | h
    · have : 0 ≤ Real.arctan (Real.sinh (c * t)) / (c * b0) := div_nonneg h hd0.le
      linarith [Real.pi_pos]
    · have h2 : -Real.arctan (Real.sinh (c * t)) / (c * b0) ≤ -Real.arctan (Real.sinh (c * t)) :=
        div_le_self (by linarith) hd
      have e2 : -Real.arctan (Real.sinh (c * t)) / (c * b0)
          = -(Real.arctan (Real.sinh (c * t)) / (c * b0)) := by ring
      linarith
  · rcases le_or_gt (Real.arctan (Real.sinh (c * t))) 0 with h | h
    · have : Real.arctan (Real.sinh (c * t)) / (c * b0) ≤ 0 :=
        div_nonpos_of_nonpos_of_nonneg h hd0.le
      linarith [Real.pi_pos]
    · have h2 : Real.arctan (Real.sinh (c * t)) / (c * b0) ≤ Real.arctan (Real.sinh (c * t)) :=
        div_le_self h.le hd
      linarith

lemma Y_bA (t : ℝ) : deriv (hub (bA b0 c)) t - 1 / bA b0 c t ^ 2
    = (c ^ 2 - 1 / b0 ^ 2) * (1 - Th c t ^ 2) := by
  rw [hub_bA hb0.ne', d1_aP, u_bA hb0.ne']
  ring

lemma ck_pos : 0 < c ^ 2 - 1 / b0 ^ 2 := by
  have h2 : 0 < b0 ^ 2 := by positivity
  rw [sub_pos, div_lt_iff₀ h2]
  exact hbc

/-- AdS₃-sliced family: membership data give a counterexample. -/
lemma ads_family (T : MatterLaw) (hmem : Ein (adsm (bA b0 c)) ∈ T (adsm (bA b0 c))) :
    ¬ MC T A_true := by
  have hk := ck_pos hb0 hc hbc
  refine ads_counter (Hf := fun t => (c - 1 / (b0 ^ 2 * c)) * Th c t)
    (C := |c - 1 / (b0 ^ 2 * c)|) (bA_contDiff b0 c) hb0 (bA_ge hb0 c)
    (hasDerivAt_fA hb0 hc) (lipschitz_fA hb0 hc) (cos_fA_pos hb0 hc hbc) (fun t => ?_)
    (fun t => ?_) (fun t => ?_) T hmem
  · rw [Y_bA hb0 hc hbc]
    exact mul_pos hk (by linarith [Th_sq_lt c t])
  · rw [Y_bA hb0 hc hbc]
    refine ((hasDerivAt_Th c t).const_mul (c - 1 / (b0 ^ 2 * c))).congr_deriv ?_
    field_simp
  · rw [abs_mul]
    have := Th_abs c t
    exact mul_le_of_le_one_right (abs_nonneg _) this

lemma ads_family_nec {α β : ℝ}
    (n0 : 0 ≤ -2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 + 1))
    (n1 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (α - β) - 1)) :
    ¬ MC (T_anom α β) A_true := by
  have hpos : ∀ t, 0 < bA b0 c t := fun t => lt_of_lt_of_le hb0 (bA_ge hb0 c t)
  refine ads_family hb0 hc hbc _ (ein_ads_mem_anom (bA_contDiff b0 c) hpos
    (confFlat_ads (bA_contDiff b0 c) hpos (hasDerivAt_fA hb0 hc)) (fun t => ?_))
  rw [NA_bA α β hb0.ne']
  have hx := Th_sq_lt c t
  have hx0 := sq_nonneg (Th c t)
  exact mul_nonneg (by linarith) (add_nonneg (mul_nonneg (by linarith) n0) (mul_nonneg hx0 n1))

lemma ads_family_wec {α β : ℝ}
    (n0 : 0 ≤ -2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 + 1))
    (n1 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (α - β) - 1))
    (p0 : 0 ≤ (1 / b0 ^ 2) ^ 2 * (α + β) + 4 * (1 / b0 ^ 2) * c ^ 2 * (α - β) - 1 / b0 ^ 2
          - 5 * α * (c ^ 2) ^ 2 - 2 * c ^ 2)
    (p1 : 0 ≤ 2 * (1 / b0 ^ 2) * c ^ 2 * (α - β) - 1 / b0 ^ 2 - 2 * α * (c ^ 2) ^ 2
          - 4 * β * (c ^ 2) ^ 2 - 5 * c ^ 2)
    (p2 : 0 ≤ -3 * c ^ 2 * (β * c ^ 2 + 1)) :
    ¬ MC (T_anomW α β) A_true := by
  have hpos : ∀ t, 0 < bA b0 c t := fun t => lt_of_lt_of_le hb0 (bA_ge hb0 c t)
  refine ads_family hb0 hc hbc _ (ein_ads_mem_anomW (bA_contDiff b0 c) hpos
    (confFlat_ads (bA_contDiff b0 c) hpos (hasDerivAt_fA hb0 hc)) (fun t => ?_) (fun t => ?_))
  · rw [NA_bA α β hb0.ne']
    have hx := Th_sq_lt c t
    have hx0 := sq_nonneg (Th c t)
    exact mul_nonneg (by linarith) (add_nonneg (mul_nonneg (by linarith) n0) (mul_nonneg hx0 n1))
  · have key := qA_bA α β hb0.ne' c t
    have hx := Th_sq_lt c t
    have hx0 := sq_nonneg (Th c t)
    have s1 := mul_nonneg p0 (sq_nonneg (1 - Th c t ^ 2))
    have s2 := mul_nonneg p1 (mul_nonneg hx0 (by linarith : 0 ≤ 1 - Th c t ^ 2))
    have s3 := mul_nonneg p2 (sq_nonneg (Th c t ^ 2))
    linarith

end

/-- `α = 0`, `β < 0`, weak-energy law. -/
lemma clause_A1 (β : ℝ) (hβ : β < 0) : ¬ MC (T_anomW 0 β) A_true := by
  have hk : 0 < -β := by linarith
  have hb0 : 0 < Real.sqrt (-β) := Real.sqrt_pos.mpr hk
  have hc : 0 < Real.sqrt (2 / (-β)) := Real.sqrt_pos.mpr (by positivity)
  have e1 : Real.sqrt (-β) ^ 2 = -β := Real.sq_sqrt hk.le
  have e2 : Real.sqrt (2 / (-β)) ^ 2 = 2 / (-β) := Real.sq_sqrt (by positivity)
  have hβne : β ≠ 0 := hβ.ne
  refine ads_family_wec hb0 hc ?_ ?_ ?_ ?_ ?_ ?_
  · rw [e1, e2]
    have : 2 / (-β) * (-β) = 2 := by field_simp
    linarith
  all_goals simp only [e1, e2]
  · have e : -2 * (2 / (-β) - 1 / (-β)) * (2 * (1 / (-β)) * (0 + β) + 4 * 0 * (2 / (-β)) + 1)
        = 2 / (-β) := by field_simp; ring
    rw [e]; positivity
  · have e : 2 * (2 / (-β) - 1 / (-β)) * (2 * (2 / (-β)) * (0 - β) - 1) = 6 / (-β) := by
      field_simp; ring
    rw [e]; positivity
  · have e : (1 / (-β)) ^ 2 * (0 + β) + 4 * (1 / (-β)) * (2 / (-β)) * (0 - β) - 1 / (-β)
        - 5 * 0 * (2 / (-β)) ^ 2 - 2 * (2 / (-β)) = 2 / (-β) := by field_simp; ring
    rw [e]; positivity
  · have e : 2 * (1 / (-β)) * (2 / (-β)) * (0 - β) - 1 / (-β) - 2 * 0 * (2 / (-β)) ^ 2
        - 4 * β * (2 / (-β)) ^ 2 - 5 * (2 / (-β)) = 9 / (-β) := by field_simp; ring
    rw [e]; positivity
  · have e : -3 * (2 / (-β)) * (β * (2 / (-β)) + 1) = 6 / (-β) := by field_simp; ring
    rw [e]; positivity

/-- `α > 0`, `β = −9α`, weak-energy law. -/
lemma clause_A2 (α : ℝ) (hα : 0 < α) : ¬ MC (T_anomW α (-9 * α)) A_true := by
  have hb0 : 0 < Real.sqrt (8 * α) := Real.sqrt_pos.mpr (by positivity)
  have hc : 0 < Real.sqrt (1 / (7 * α)) := Real.sqrt_pos.mpr (by positivity)
  have e1 : Real.sqrt (8 * α) ^ 2 = 8 * α := Real.sq_sqrt (by positivity)
  have e2 : Real.sqrt (1 / (7 * α)) ^ 2 = 1 / (7 * α) := Real.sq_sqrt (by positivity)
  have hαne : α ≠ 0 := hα.ne'
  refine ads_family_wec hb0 hc ?_ ?_ ?_ ?_ ?_ ?_
  · rw [e1, e2]
    have : 1 / (7 * α) * (8 * α) = 8 / 7 := by field_simp
    linarith
  all_goals simp only [e1, e2]
  · have e : -2 * (1 / (7 * α) - 1 / (8 * α)) * (2 * (1 / (8 * α)) * (α + -9 * α)
        + 4 * α * (1 / (7 * α)) + 1) = 3 / (196 * α) := by field_simp; ring
    rw [e]; positivity
  · have e : 2 * (1 / (7 * α) - 1 / (8 * α)) * (2 * (1 / (7 * α)) * (α - -9 * α) - 1)
        = 13 / (196 * α) := by field_simp; ring
    rw [e]; positivity
  · have e : (1 / (8 * α)) ^ 2 * (α + -9 * α) + 4 * (1 / (8 * α)) * (1 / (7 * α)) * (α - -9 * α)
        - 1 / (8 * α) - 5 * α * (1 / (7 * α)) ^ 2 - 2 * (1 / (7 * α)) = 15 / (196 * α) := by
      field_simp; ring
    rw [e]; positivity
  · have e : 2 * (1 / (8 * α)) * (1 / (7 * α)) * (α - -9 * α) - 1 / (8 * α)
        - 2 * α * (1 / (7 * α)) ^ 2 - 4 * (-9 * α) * (1 / (7 * α)) ^ 2 - 5 * (1 / (7 * α))
        = 83 / (392 * α) := by field_simp; ring
    rw [e]; positivity
  · have e : -3 * (1 / (7 * α)) * (-9 * α * (1 / (7 * α)) + 1) = 6 / (49 * α) := by
      field_simp; ring
    rw [e]; positivity

/-- Null-energy law on the region `β < α`, `β + 5α < 0` (AdS₃-sliced witnesses with `c² = 2/b₀²`). -/
lemma clause_A3 (α β : ℝ) (h1 : β < α) (h2 : β + 5 * α < 0) : ¬ MC (T_anom α β) A_true := by
  have hu : 0 < -β - 5 * α := by linarith
  have hv : 0 < α - β := by linarith
  set k := 1 / (2 * (-β - 5 * α)) + 1 / (4 * (α - β)) with hkdef
  have hk0 : 0 < k := by positivity
  have hk1 : 1 ≤ 2 * k * (-β - 5 * α) := by
    have e : 2 * k * (-β - 5 * α) = 1 + (-β - 5 * α) / (2 * (α - β)) := by
      rw [hkdef]; field_simp; ring
    have : 0 < (-β - 5 * α) / (2 * (α - β)) := by positivity
    linarith
  have hk2 : 1 ≤ 4 * k * (α - β) := by
    have e : 4 * k * (α - β) = 2 * (α - β) / (-β - 5 * α) + 1 := by
      rw [hkdef]; field_simp; ring
    have : 0 < 2 * (α - β) / (-β - 5 * α) := by positivity
    linarith
  have hb0 : 0 < Real.sqrt (1 / k) := Real.sqrt_pos.mpr (by positivity)
  have hc : 0 < Real.sqrt (2 * k) := Real.sqrt_pos.mpr (by positivity)
  have e1 : Real.sqrt (1 / k) ^ 2 = 1 / k := Real.sq_sqrt (by positivity)
  have e2 : Real.sqrt (2 * k) ^ 2 = 2 * k := Real.sq_sqrt (by positivity)
  have e3 : 1 / (1 / k) = k := by field_simp
  refine ads_family_nec hb0 hc ?_ ?_ ?_
  · rw [e1, e2]
    have : 2 * k * (1 / k) = 2 := by field_simp
    linarith
  all_goals rw [e1, e2, e3]
  · have e : -2 * (2 * k - k) * (2 * k * (α + β) + 4 * α * (2 * k) + 1)
        = 2 * k * (2 * k * (-β - 5 * α) - 1) := by ring
    rw [e]
    exact mul_nonneg (by positivity) (by linarith)
  · have e : 2 * (2 * k - k) * (2 * (2 * k) * (α - β) - 1) = 2 * k * (4 * k * (α - β) - 1) := by
      ring
    rw [e]
    exact mul_nonneg (by positivity) (by linarith)

/-! ## Stage 2b. Closed (k = +1) FRW on the hemisphere chart
`g = diag(-1, a²σ₁, a²σ₁σ₂, a²σ₁σ₂σ₃)`, `σ_i = 1 − tanh²(xⁱ)`, `a = a(x⁰)` -/

/-- `σ(x) = 1 − tanh² x = sech² x`. -/
def sg (x : ℝ) : ℝ := 1 - Real.tanh x ^ 2

lemma tanh_eq_Th (x : ℝ) : Real.tanh x = Th 1 x := by
  simp [Th, Real.tanh_eq_sinh_div_cosh]

lemma sg_eq (x : ℝ) : sg x = 1 / Real.cosh x ^ 2 := by
  have := one_sub_Th_sq 1 x
  rw [one_mul] at this
  rw [sg, tanh_eq_Th, this]

lemma sg_pos (x : ℝ) : 0 < sg x := by
  rw [sg_eq]
  have := Real.cosh_pos x
  positivity

lemma hasDerivAt_tanh (x : ℝ) : HasDerivAt Real.tanh (sg x) x := by
  have h := hasDerivAt_Th 1 x
  have e : Th 1 = Real.tanh := funext fun y => (tanh_eq_Th y).symm
  rw [e] at h
  refine h.congr_deriv ?_
  simp [sg, tanh_eq_Th]

lemma hasDerivAt_sg (x : ℝ) : HasDerivAt sg (-2 * Real.tanh x * sg x) x := by
  have h := ((hasDerivAt_tanh x).pow 2).const_sub 1
  refine h.congr_deriv ?_
  ring

lemma deriv_tanh' : deriv Real.tanh = sg := funext fun x => (hasDerivAt_tanh x).deriv

lemma deriv_neg_tanh : deriv (fun x => -Real.tanh x) = fun x => -sg x :=
  funext fun x => (hasDerivAt_tanh x).neg.deriv

lemma deriv_sg : deriv sg = fun x => -2 * Real.tanh x * sg x :=
  funext fun x => (hasDerivAt_sg x).deriv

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

/-- The hemisphere-chart metric of closed FRW. -/
def hemi (a : ℝ → ℝ) : Metric :=
  fun x => Matrix.diagonal ![-1, a (x 0) ^ 2 * sg (x 1), a (x 0) ^ 2 * sg (x 1) * sg (x 2),
    a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3)]

def gH0 (a : ℝ → ℝ) (i j : Fin 4) : ℝ → ℝ :=
  fun t => if i = j then (if i = 0 then -1 else a t ^ 2) else 0
def gH1 (i j : Fin 4) : ℝ → ℝ := fun x => if i = j ∧ i ≠ 0 then sg x else 1
def gH2 (i j : Fin 4) : ℝ → ℝ := fun x => if i = j ∧ (i = 2 ∨ i = 3) then sg x else 1
def gH3 (i j : Fin 4) : ℝ → ℝ := fun x => if i = j ∧ i = 3 then sg x else 1

lemma hemi_eq (a : ℝ → ℝ) (i j : Fin 4) :
    (fun y => hemi a y i j) = sep (gH0 a i j) (gH1 i j) (gH2 i j) (gH3 i j) := by
  funext y
  fin_cases i <;> fin_cases j <;> simp [hemi, sep, gH0, gH1, gH2, gH3, Matrix.diagonal_apply]

lemma hemi_apply (a : ℝ → ℝ) (y : Pt) (i j : Fin 4) :
    hemi a y i j = gH0 a i j (y 0) * gH1 i j (y 1) * gH2 i j (y 2) * gH3 i j (y 3) :=
  congrFun (hemi_eq a i j) y

lemma hemi_inv (a : ℝ → ℝ) (hpos : ∀ t, 0 < a t) (x : Pt) :
    (hemi a x)⁻¹ = Matrix.diagonal ![-1, (a (x 0) ^ 2 * sg (x 1))⁻¹,
      (a (x 0) ^ 2 * sg (x 1) * sg (x 2))⁻¹, (a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3))⁻¹] := by
  have h : a (x 0) ≠ 0 := (hpos _).ne'
  have h1 := (sg_pos (x 1)).ne'
  have h2 := (sg_pos (x 2)).ne'
  have h3 := (sg_pos (x 3)).ne'
  apply Matrix.inv_eq_right_inv
  rw [hemi, Matrix.diagonal_mul_diagonal]
  rw [← Matrix.diagonal_one]
  congr 1
  funext i
  fin_cases i <;> simp [h, h1, h2, h3] <;> field_simp

lemma deriv_gH1 (i j : Fin 4) :
    deriv (gH1 i j) = fun x => if i = j ∧ i ≠ 0 then -2 * Real.tanh x * sg x else 0 := by
  funext x; unfold gH1; split_ifs
  · exact (hasDerivAt_sg x).deriv
  · exact deriv_const x 1

lemma deriv_gH2 (i j : Fin 4) :
    deriv (gH2 i j) = fun x => if i = j ∧ (i = 2 ∨ i = 3) then -2 * Real.tanh x * sg x else 0 := by
  funext x; unfold gH2; split_ifs
  · exact (hasDerivAt_sg x).deriv
  · exact deriv_const x 1

lemma deriv_gH3 (i j : Fin 4) :
    deriv (gH3 i j) = fun x => if i = j ∧ i = 3 then -2 * Real.tanh x * sg x else 0 := by
  funext x; unfold gH3; split_ifs
  · exact (hasDerivAt_sg x).deriv
  · exact deriv_const x 1

/-- Factors of the Christoffel symbols. -/
def KH0 (a : ℝ → ℝ) (i j k : Fin 4) : ℝ → ℝ := fun t =>
  if i = 0 then (if j = k ∧ j ≠ 0 then a t ^ 2 * hub a t else 0)
  else if (j = 0 ∧ k = i) ∨ (k = 0 ∧ j = i) then hub a t
  else if j ≠ 0 ∧ k ≠ 0 ∧ ((j = k ∧ i ≤ j) ∨ (j = i ∧ k < i) ∨ (k = i ∧ j < i)) then 1 else 0

def KH1 (i j k : Fin 4) : ℝ → ℝ := fun x =>
  if i = 0 ∧ j = k ∧ j ≠ 0 then sg x
  else if i = 1 ∧ j = 1 ∧ k = 1 then -Real.tanh x
  else if i = 1 ∧ j = k ∧ (j = 2 ∨ j = 3) then Real.tanh x
  else if (i = 2 ∨ i = 3) ∧ ((j = i ∧ k = 1) ∨ (j = 1 ∧ k = i)) then -Real.tanh x else 1

def KH2 (i j k : Fin 4) : ℝ → ℝ := fun x =>
  if (i = 0 ∨ i = 1) ∧ j = k ∧ (j = 2 ∨ j = 3) then sg x
  else if i = 2 ∧ j = 2 ∧ k = 2 then -Real.tanh x
  else if i = 2 ∧ j = 3 ∧ k = 3 then Real.tanh x
  else if i = 3 ∧ ((j = 3 ∧ k = 2) ∨ (j = 2 ∧ k = 3)) then -Real.tanh x else 1

def KH3 (i j k : Fin 4) : ℝ → ℝ := fun x =>
  if (i = 0 ∨ i = 1 ∨ i = 2) ∧ j = 3 ∧ k = 3 then sg x
  else if i = 3 ∧ j = 3 ∧ k = 3 then -Real.tanh x else 1

lemma deriv_KH1 (i j k : Fin 4) : deriv (KH1 i j k) = fun x =>
    if i = 0 ∧ j = k ∧ j ≠ 0 then -2 * Real.tanh x * sg x
    else if i = 1 ∧ j = 1 ∧ k = 1 then -sg x
    else if i = 1 ∧ j = k ∧ (j = 2 ∨ j = 3) then sg x
    else if (i = 2 ∨ i = 3) ∧ ((j = i ∧ k = 1) ∨ (j = 1 ∧ k = i)) then -sg x else 0 := by
  funext x; unfold KH1; split_ifs
  · exact (hasDerivAt_sg x).deriv
  · exact (hasDerivAt_tanh x).neg.deriv
  · exact (hasDerivAt_tanh x).deriv
  · exact (hasDerivAt_tanh x).neg.deriv
  · exact deriv_const x 1

lemma deriv_KH2 (i j k : Fin 4) : deriv (KH2 i j k) = fun x =>
    if (i = 0 ∨ i = 1) ∧ j = k ∧ (j = 2 ∨ j = 3) then -2 * Real.tanh x * sg x
    else if i = 2 ∧ j = 2 ∧ k = 2 then -sg x
    else if i = 2 ∧ j = 3 ∧ k = 3 then sg x
    else if i = 3 ∧ ((j = 3 ∧ k = 2) ∨ (j = 2 ∧ k = 3)) then -sg x else 0 := by
  funext x; unfold KH2; split_ifs
  · exact (hasDerivAt_sg x).deriv
  · exact (hasDerivAt_tanh x).neg.deriv
  · exact (hasDerivAt_tanh x).deriv
  · exact (hasDerivAt_tanh x).neg.deriv
  · exact deriv_const x 1

lemma deriv_KH3 (i j k : Fin 4) : deriv (KH3 i j k) = fun x =>
    if (i = 0 ∨ i = 1 ∨ i = 2) ∧ j = 3 ∧ k = 3 then -2 * Real.tanh x * sg x
    else if i = 3 ∧ j = 3 ∧ k = 3 then -sg x else 0 := by
  funext x; unfold KH3; split_ifs
  · exact (hasDerivAt_sg x).deriv
  · exact (hasDerivAt_tanh x).neg.deriv
  · exact deriv_const x 1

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

lemma deriv_KH0 (i j k : Fin 4) : deriv (KH0 a i j k) = fun t =>
    if i = 0 then (if j = k ∧ j ≠ 0 then a t ^ 2 * (2 * hub a t ^ 2 + deriv (hub a) t) else 0)
    else if (j = 0 ∧ k = i) ∨ (k = 0 ∧ j = i) then deriv (hub a) t else 0 := by
  funext t
  have h1 : HasDerivAt (fun s => a s ^ 2 * hub a s)
      (a t ^ 2 * (2 * hub a t ^ 2 + deriv (hub a) t)) t :=
    (((hasDerivAt_a ha hpos t).pow 2).mul (hasDerivAt_hub ha hpos t)).congr_deriv
      (by simp only [Pi.pow_apply]; ring)
  have h2 : deriv (fun s => hub a s) t = deriv (hub a) t := rfl
  have h3 : ∀ c : ℝ, deriv (fun _ : ℝ => c) t = 0 := fun c => deriv_const t c
  unfold KH0
  split_ifs <;> first | exact h1.deriv | exact h2 | exact h3 _

lemma gam_hemi (i j k : Fin 4) :
    (fun y => Gam (hemi a) y i j k) = sep (KH0 a i j k) (KH1 i j k) (KH2 i j k) (KH3 i j k) := by
  funext y
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (sg_pos (y 1)).ne'
  have h2 := (sg_pos (y 2)).ne'
  have h3 := (sg_pos (y 3)).ne'
  simp only [Gam, hemi_eq, pd_sep, hemi_inv a hpos, sep, deriv_gH0 ha hpos, deriv_gH1, deriv_gH2,
    deriv_gH3]
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, gH0, gH1, gH2, gH3, KH0, KH1, KH2, KH3] <;>
    (try field_simp) <;> (try ring)

lemma gam_hemi_apply (y : Pt) (i j k : Fin 4) :
    Gam (hemi a) y i j k = KH0 a i j k (y 0) * KH1 i j k (y 1) * KH2 i j k (y 2) * KH3 i j k (y 3) :=
  congrFun (gam_hemi ha hpos i j k) y


lemma ric_hemi_00 (y : Pt) :
    Ric (hemi a) y 0 0 = -3 * (deriv (hub a) (y 0) + hub a (y 0) ^ 2) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_01 (y : Pt) :
    Ric (hemi a) y 0 1 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_02 (y : Pt) :
    Ric (hemi a) y 0 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_03 (y : Pt) :
    Ric (hemi a) y 0 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_10 (y : Pt) :
    Ric (hemi a) y 1 0 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_11 (y : Pt) :
    Ric (hemi a) y 1 1 = (deriv (hub a) (y 0) + 3 * hub a (y 0) ^ 2 + 2 / a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_12 (y : Pt) :
    Ric (hemi a) y 1 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_13 (y : Pt) :
    Ric (hemi a) y 1 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_20 (y : Pt) :
    Ric (hemi a) y 2 0 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_21 (y : Pt) :
    Ric (hemi a) y 2 1 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_0202 (y : Pt) :
    Riem (hemi a) y 0 2 0 2 = (deriv (hub a) (y 0) + hub a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_1212 (y : Pt) :
    Riem (hemi a) y 1 2 1 2 = (hub a (y 0) ^ 2 + 1 / a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_2222 (y : Pt) :
    Riem (hemi a) y 2 2 2 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_3232 (y : Pt) :
    Riem (hemi a) y 3 2 3 2 = (hub a (y 0) ^ 2 + 1 / a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_22 (y : Pt) :
    Ric (hemi a) y 2 2 = (deriv (hub a) (y 0) + 3 * hub a (y 0) ^ 2 + 2 / a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Fin.sum_univ_four, riem_hemi_0202 ha hpos, riem_hemi_1212 ha hpos,
    riem_hemi_2222 ha hpos, riem_hemi_3232 ha hpos]
  field_simp
  ring

lemma riem_hemi_0203 (y : Pt) :
    Riem (hemi a) y 0 2 0 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_1213 (y : Pt) :
    Riem (hemi a) y 1 2 1 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_2223 (y : Pt) :
    Riem (hemi a) y 2 2 2 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_3233 (y : Pt) :
    Riem (hemi a) y 3 2 3 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_23 (y : Pt) :
    Ric (hemi a) y 2 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Fin.sum_univ_four, riem_hemi_0203 ha hpos, riem_hemi_1213 ha hpos,
    riem_hemi_2223 ha hpos, riem_hemi_3233 ha hpos]
  ring

lemma ric_hemi_30 (y : Pt) :
    Ric (hemi a) y 3 0 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_31 (y : Pt) :
    Ric (hemi a) y 3 1 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_0302 (y : Pt) :
    Riem (hemi a) y 0 3 0 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_1312 (y : Pt) :
    Riem (hemi a) y 1 3 1 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_2322 (y : Pt) :
    Riem (hemi a) y 2 3 2 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_3332 (y : Pt) :
    Riem (hemi a) y 3 3 3 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_32 (y : Pt) :
    Ric (hemi a) y 3 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Fin.sum_univ_four, riem_hemi_0302 ha hpos, riem_hemi_1312 ha hpos,
    riem_hemi_2322 ha hpos, riem_hemi_3332 ha hpos]
  ring

lemma riem_hemi_0303 (y : Pt) :
    Riem (hemi a) y 0 3 0 3 = (deriv (hub a) (y 0) + hub a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2) * sg (y 3)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_1313 (y : Pt) :
    Riem (hemi a) y 1 3 1 3 = (hub a (y 0) ^ 2 + 1 / a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2) * sg (y 3)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_2323 (y : Pt) :
    Riem (hemi a) y 2 3 2 3 = (hub a (y 0) ^ 2 + 1 / a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2) * sg (y 3)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_3333 (y : Pt) :
    Riem (hemi a) y 3 3 3 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_33 (y : Pt) :
    Ric (hemi a) y 3 3 = (deriv (hub a) (y 0) + 3 * hub a (y 0) ^ 2 + 2 / a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2) * sg (y 3)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Fin.sum_univ_four, riem_hemi_0303 ha hpos, riem_hemi_1313 ha hpos,
    riem_hemi_2323 ha hpos, riem_hemi_3333 ha hpos]
  field_simp
  ring
/-- Ricci tensor of the hemisphere-chart metric. -/
def RicH (a : ℝ → ℝ) (y : Pt) (i j : Fin 4) : ℝ :=
  if i = j then
    (if i = 0 then -3 * (deriv (hub a) (y 0) + hub a (y 0) ^ 2)
     else (deriv (hub a) (y 0) + 3 * hub a (y 0) ^ 2 + 2 / a (y 0) ^ 2) * hemi a y i i)
  else 0

lemma ric_hemi (y : Pt) (i j : Fin 4) : Ric (hemi a) y i j = RicH a y i j := by
  fin_cases i <;> fin_cases j <;>
    simp [RicH, hemi, ric_hemi_00 ha hpos, ric_hemi_01 ha hpos, ric_hemi_02 ha hpos,
      ric_hemi_03 ha hpos, ric_hemi_10 ha hpos, ric_hemi_11 ha hpos, ric_hemi_12 ha hpos,
      ric_hemi_13 ha hpos, ric_hemi_20 ha hpos, ric_hemi_21 ha hpos, ric_hemi_22 ha hpos,
      ric_hemi_23 ha hpos, ric_hemi_30 ha hpos, ric_hemi_31 ha hpos, ric_hemi_32 ha hpos,
      ric_hemi_33 ha hpos]

/-- Scalar curvature of closed FRW as a function of time. -/
def scalH (a : ℝ → ℝ) (t : ℝ) : ℝ := 6 * (deriv (hub a) t + 2 * hub a t ^ 2 + 1 / a t ^ 2)

lemma scal_hemi : scal (hemi a) = lift (scalH a) := by
  funext y
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (sg_pos (y 1)).ne'
  have h2 := (sg_pos (y 2)).ne'
  have h3 := (sg_pos (y 3)).ne'
  simp only [scal, ric_hemi ha hpos, hemi_inv a hpos]
  simp [Fin.sum_univ_four, Matrix.diagonal_apply, RicH, hemi, lift, scalH]
  field_simp
  ring

/-- The Einstein tensor of closed FRW: `G_00 = 3(H² + 1/a²)`, `G_ii = −(2Ḣ + 3H² + 1/a²) g_ii`. -/
lemma ein_hemi (y : Pt) (i j : Fin 4) :
    Ein (hemi a) y i j = if i = j then
      (if i = 0 then 3 * (hub a (y 0) ^ 2 + 1 / a (y 0) ^ 2)
       else -(3 * hub a (y 0) ^ 2 + 2 * deriv (hub a) (y 0) + 1 / a (y 0) ^ 2) * hemi a y i i)
    else 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ein, ric_hemi ha hpos, scal_hemi ha hpos, lift, scalH, RicH]
  fin_cases i <;> fin_cases j <;> simp [hemi] <;> field_simp <;> ring

/-- First and second time derivatives of the scalar curvature of closed FRW. -/
def dscalH (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  6 * (deriv (deriv (hub a)) t + 4 * hub a t * deriv (hub a) t - 2 * hub a t / a t ^ 2)

def ddscalH (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  6 * (deriv (deriv (deriv (hub a))) t + 4 * deriv (hub a) t ^ 2
    + 4 * hub a t * deriv (deriv (hub a)) t - 2 * deriv (hub a) t / a t ^ 2
    + 4 * hub a t ^ 2 / a t ^ 2)

lemma deriv_scalH : deriv (scalH a) = dscalH a := by
  funext t
  have h : HasDerivAt (fun t => 6 * (deriv (hub a) t + 2 * hub a t ^ 2 + 1 / a t ^ 2))
      (dscalH a t) t :=
    ((((hasDerivAt_hub1 ha hpos t).add (((hasDerivAt_hub ha hpos t).pow 2).const_mul 2)).add
      (hasDerivAt_u ha hpos t)).const_mul 6).congr_deriv (by simp only [dscalH]; ring)
  exact h.deriv

lemma deriv_dscalH : deriv (dscalH a) = ddscalH a := by
  funext t
  have hne : a t ≠ 0 := (hpos t).ne'
  have hKu : HasDerivAt (fun t => hub a t * (1 / a t ^ 2))
      (deriv (hub a) t * (1 / a t ^ 2) + hub a t * (-2 * hub a t / a t ^ 2)) t :=
    (hasDerivAt_hub ha hpos t).mul (hasDerivAt_u ha hpos t)
  have h : HasDerivAt (fun t => 6 * (deriv (deriv (hub a)) t + 4 * hub a t * deriv (hub a) t
        - 2 * (hub a t * (1 / a t ^ 2)))) (ddscalH a t) t :=
    ((((hasDerivAt_hub2 ha hpos t).add ((((hasDerivAt_hub ha hpos t).const_mul 4).mul
      (hasDerivAt_hub1 ha hpos t)))).sub (hKu.const_mul 2)).const_mul 6).congr_deriv (by
        simp only [ddscalH]; ring)
  have hf : dscalH a = fun t => 6 * (deriv (deriv (hub a)) t + 4 * hub a t * deriv (hub a) t
        - 2 * (hub a t * (1 / a t ^ 2))) := by
    funext s
    simp only [dscalH]
    ring
  rw [hf]
  exact h.deriv

lemma hess_scalH (y : Pt) (i j : Fin 4) :
    hess (hemi a) (lift (scalH a)) y i j =
      (if i = 0 ∧ j = 0 then ddscalH a (y 0) else 0)
        - (if i = j ∧ i ≠ 0 then hub a (y 0) * hemi a y i i else 0) * dscalH a (y 0) := by
  simp only [hess, pd_lift, gam_hemi_apply ha hpos, deriv_scalH ha hpos]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, lift, deriv_dscalH ha hpos, KH0, KH1, KH2, KH3, hemi] <;>
    (first | (left; ring) | ring)

lemma box_scalH (y : Pt) :
    box (hemi a) (lift (scalH a)) y = -ddscalH a (y 0) - 3 * hub a (y 0) * dscalH a (y 0) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (sg_pos (y 1)).ne'
  have h2 := (sg_pos (y 2)).ne'
  have h3 := (sg_pos (y 3)).ne'
  simp only [box, hess_scalH ha hpos, hemi_inv a hpos]
  simp [Fin.sum_univ_four, Matrix.diagonal_apply, hemi]
  field_simp
  ring

/-- `⁽¹⁾H` of closed FRW: `H1_00 = −h1A1`, `H1_ii = h1A g_ii` (the polynomials of stage 2a). -/
lemma H1_hemi (y : Pt) (i j : Fin 4) :
    H1 (hemi a) y i j = if i = j then
      (if i = 0 then -h1A1 a (y 0) else h1A a (y 0) * hemi a y i i)
    else 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [H1, scal_hemi ha hpos, hess_scalH ha hpos, box_scalH ha hpos, ric_hemi ha hpos, lift]
  fin_cases i <;> fin_cases j <;>
    simp [hemi, RicH, scalH, dscalH, ddscalH, h1A, h1A1] <;> field_simp <;> ring

lemma ricSq_hemi (y : Pt) :
    (∑ c, ∑ d, ∑ e, ∑ f, (hemi a y)⁻¹ c e * (hemi a y)⁻¹ d f * Ric (hemi a) y c d
        * Ric (hemi a) y e f)
      = 12 * ((1 / a (y 0) ^ 2) ^ 2 + 3 * (1 / a (y 0) ^ 2) * hub a (y 0) ^ 2
        + (1 / a (y 0) ^ 2) * deriv (hub a) (y 0) + 3 * hub a (y 0) ^ 4
        + 3 * hub a (y 0) ^ 2 * deriv (hub a) (y 0) + deriv (hub a) (y 0) ^ 2) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (sg_pos (y 1)).ne'
  have h2 := (sg_pos (y 2)).ne'
  have h3 := (sg_pos (y 3)).ne'
  simp only [ric_hemi ha hpos, hemi_inv a hpos]
  simp [Fin.sum_univ_four, Matrix.diagonal_apply, RicH, hemi]
  field_simp
  ring

/-- `⁽³⁾H` of closed FRW: `H3_00 = −3(1/a² + H²)²`, `H3_ii = h3A g_ii`. -/
lemma H3_hemi (y : Pt) (i j : Fin 4) :
    H3 (hemi a) y i j = if i = j then
      (if i = 0 then -(3 * (1 / a (y 0) ^ 2 + hub a (y 0) ^ 2) ^ 2)
       else h3A a (y 0) * hemi a y i i)
    else 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (sg_pos (y 1)).ne'
  have h2 := (sg_pos (y 2)).ne'
  have h3 := (sg_pos (y 3)).ne'
  simp only [H3, ricSq_hemi ha hpos]
  simp only [ric_hemi ha hpos, scal_hemi ha hpos, hemi_inv a hpos, lift]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, hemi, RicH, scalH, h3A] <;>
    (try field_simp) <;> (try ring)

end

/-! ### Closed FRW: diagonal tensors, energy conditions, conservation -/

/-- `Σ g_ij v^i v^j` for the hemisphere-chart metric. -/
lemma hemi_quad (a : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    (∑ i, ∑ j, hemi a x i j * v i * v j) = -(v 0 ^ 2) + (a (x 0) ^ 2 * sg (x 1) * v 1 ^ 2
      + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * v 2 ^ 2
      + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3) * v 3 ^ 2) := by
  simp [hemi, Fin.sum_univ_four, Matrix.diagonal_apply]
  ring

/-- Diagonal tensor `S_00 = ρ(x⁰)`, `S_ii = p(x⁰) g_ii` on the hemisphere chart. -/
def diagH (ρ p a : ℝ → ℝ) : Stress :=
  fun y i j => if i = j then (if i = 0 then ρ (y 0) else p (y 0) * hemi a y i i) else 0

lemma diagH_quad (ρ p a : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    (∑ i, ∑ j, diagH ρ p a x i j * v i * v j) =
      ρ (x 0) * v 0 ^ 2 + p (x 0) * (a (x 0) ^ 2 * sg (x 1) * v 1 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * v 2 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3) * v 3 ^ 2) := by
  simp [diagH, hemi, Fin.sum_univ_four]
  ring

lemma hemi_space_nonneg (a : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    0 ≤ a (x 0) ^ 2 * sg (x 1) * v 1 ^ 2 + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * v 2 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3) * v 3 ^ 2 := by
  have s1 := sg_pos (x 1)
  have s2 := sg_pos (x 2)
  have s3 := sg_pos (x 3)
  positivity

lemma nec_diagH {ρ p a : ℝ → ℝ} (h1 : ∀ t, 0 ≤ ρ t + p t) : NEC (hemi a) (diagH ρ p a) := by
  intro x v hv
  rw [hemi_quad] at hv
  rw [diagH_quad]
  have hs := hemi_space_nonneg a x v
  have e : v 0 ^ 2 = a (x 0) ^ 2 * sg (x 1) * v 1 ^ 2 + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * v 2 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3) * v 3 ^ 2 := by linarith
  rw [e, ← add_mul]
  exact mul_nonneg (h1 _) hs

lemma wec_diagH {ρ p a : ℝ → ℝ} (h0 : ∀ t, 0 ≤ ρ t) (h1 : ∀ t, 0 ≤ ρ t + p t) :
    WEC (hemi a) (diagH ρ p a) := by
  intro x v hv
  rw [hemi_quad] at hv
  rw [diagH_quad]
  have hs := hemi_space_nonneg a x v
  have e : ρ (x 0) * v 0 ^ 2 + p (x 0) * (a (x 0) ^ 2 * sg (x 1) * v 1 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * v 2 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3) * v 3 ^ 2)
      = ρ (x 0) * (v 0 ^ 2 - (a (x 0) ^ 2 * sg (x 1) * v 1 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * v 2 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3) * v 3 ^ 2))
        + (ρ (x 0) + p (x 0)) * (a (x 0) ^ 2 * sg (x 1) * v 1 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * v 2 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3) * v 3 ^ 2) := by ring
  rw [e]
  exact add_nonneg (mul_nonneg (h0 _) (by linarith)) (mul_nonneg (h1 _) hs)

lemma contDiff_tanh : ContDiff ℝ ∞ Real.tanh := by
  have e : Real.tanh = fun x => Real.sinh x / Real.cosh x := funext Real.tanh_eq_sinh_div_cosh
  rw [e]
  exact Real.contDiff_sinh.div Real.contDiff_cosh (fun x => (Real.cosh_pos x).ne')

lemma contDiff_sg : ContDiff ℝ ∞ sg := contDiff_const.sub (contDiff_tanh.pow 2)

lemma contDiff_sep {f0 f1 f2 f3 : ℝ → ℝ} (h0 : ContDiff ℝ ∞ f0) (h1 : ContDiff ℝ ∞ f1)
    (h2 : ContDiff ℝ ∞ f2) (h3 : ContDiff ℝ ∞ f3) : ContDiff ℝ ∞ (sep f0 f1 f2 f3) :=
  (((h0.comp (contDiff_coord 0)).mul (h1.comp (contDiff_coord 1))).mul
    (h2.comp (contDiff_coord 2))).mul (h3.comp (contDiff_coord 3))

lemma contDiff_gH1 (i j : Fin 4) : ContDiff ℝ ∞ (gH1 i j) := by
  unfold gH1
  split_ifs
  · exact contDiff_sg
  · exact contDiff_const

lemma contDiff_gH2 (i j : Fin 4) : ContDiff ℝ ∞ (gH2 i j) := by
  unfold gH2
  split_ifs
  · exact contDiff_sg
  · exact contDiff_const

lemma contDiff_gH3 (i j : Fin 4) : ContDiff ℝ ∞ (gH3 i j) := by
  unfold gH3
  split_ifs
  · exact contDiff_sg
  · exact contDiff_const

lemma diagH_eq (ρ p a : ℝ → ℝ) (i j : Fin 4) :
    (fun y => diagH ρ p a y i j) =
      sep (fun t => if i = j then (if i = 0 then ρ t else p t * a t ^ 2) else 0)
        (gH1 i j) (gH2 i j) (gH3 i j) := by
  funext y
  fin_cases i <;> fin_cases j <;> simp [diagH, hemi, sep, gH1, gH2, gH3] <;> ring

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

lemma isSpacetime_hemi : IsSpacetime (hemi a) where
  smooth := fun i j => by
    rw [hemi_eq]
    exact contDiff_sep (contDiff_gH0 ha hpos i j) (contDiff_gH1 i j) (contDiff_gH2 i j)
      (contDiff_gH3 i j)
  lorentz := fun x => ⟨Matrix.diagonal ![1, Real.cosh (x 1) / a (x 0),
      Real.cosh (x 1) * Real.cosh (x 2) / a (x 0),
      Real.cosh (x 1) * Real.cosh (x 2) * Real.cosh (x 3) / a (x 0)], by
    have h : a (x 0) ≠ 0 := (hpos _).ne'
    have c1 := (Real.cosh_pos (x 1)).ne'
    have c2 := (Real.cosh_pos (x 2)).ne'
    have c3 := (Real.cosh_pos (x 3)).ne'
    rw [Matrix.diagonal_transpose, hemi, Matrix.diagonal_mul_diagonal,
      Matrix.diagonal_mul_diagonal]
    congr 1
    funext i
    fin_cases i <;> simp [sg_eq] <;> field_simp⟩
  time := fun x => by
    rw [hemi_inv a hpos]
    simp

lemma divS_diagH (ρ p : ℝ → ℝ) (x : Pt) (b : Fin 4) :
    divS (hemi a) (diagH ρ p a) x b =
      if b = 0 then -(deriv ρ (x 0) + 3 * hub a (x 0) * (ρ (x 0) + p (x 0))) else 0 := by
  have h : a (x 0) ≠ 0 := (hpos _).ne'
  have h1 := (sg_pos (x 1)).ne'
  have h2 := (sg_pos (x 2)).ne'
  have h3 := (sg_pos (x 3)).ne'
  fin_cases b
  all_goals
    simp only [divS, diagH_eq, pd_sep, gam_hemi_apply ha hpos, hemi_inv a hpos, sep, deriv_gH1,
      deriv_gH2, deriv_gH3]
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, KH0, KH1, KH2, KH3, gH1, gH2, gH3, diagH,
      hemi] <;> (try field_simp) <;> (try first | ring1 | (right; ring1))

lemma isStressTensor_diagH {ρ p : ℝ → ℝ} (hρ : ContDiff ℝ ∞ ρ) (hp : ContDiff ℝ ∞ p)
    (hc : ∀ t, deriv ρ t + 3 * hub a t * (ρ t + p t) = 0) :
    IsStressTensor (hemi a) (diagH ρ p a) where
  smooth := fun i j => by
    rw [diagH_eq]
    refine contDiff_sep ?_ (contDiff_gH1 i j) (contDiff_gH2 i j) (contDiff_gH3 i j)
    by_cases hij : i = j
    · by_cases hi : i = 0
      · simp only [hij.symm, hi, ite_true]; exact hρ
      · simp only [hij.symm, hi, ite_true, ite_false]; exact hp.mul (ha.pow 2)
    · simp only [hij, ite_false]; exact contDiff_const
  symm := fun x i j => by
    unfold diagH
    by_cases hij : i = j
    · subst hij; rfl
    · simp [hij, Ne.symm hij]
  conserved := fun x b => by
    rw [divS_diagH ha hpos, hc]
    simp

lemma ein_hemi_eq_diag : Ein (hemi a) = diagH (piE a) (fun t => -sigE a t) a := by
  funext y i j
  rw [ein_hemi ha hpos]
  rfl

/-- The classical part of the on-shell stress tensor on closed FRW. -/
def SclH (α β : ℝ) (a : ℝ → ℝ) : Stress :=
  fun x i j => Ein (hemi a) x i j - TQ α β (hemi a) x i j

/-- On closed FRW the classical part has energy density `rA(−α, −β)` and pressure `−qA(−α, −β)`
(the polynomials of the static AdS₃-sliced mirror). -/
lemma SclH_eq (α β : ℝ) :
    SclH α β a = diagH (rA (-α) (-β) a) (fun t => -qA (-α) (-β) a t) a := by
  funext y i j
  simp only [SclH, ein_hemi ha hpos, TQ, H1_hemi ha hpos, H3_hemi ha hpos, diagH, qA, rA, sigE, piE]
  split_ifs <;> ring

lemma piE_conserved (t : ℝ) : deriv (piE a) t + 3 * hub a t * (piE a t - sigE a t) = 0 := by
  have h := (isStressTensor_ein_ads ha hpos).conserved (fun _ => t) 1
  rw [ein_ads_eq_diag ha hpos, divS_diagA ha hpos (σ' := deriv (sigE a))
    (fun s => ((contDiff_sigE ha hpos).differentiable (by simp) s).hasDerivAt)] at h
  simpa using h

lemma rA_conserved (α β : ℝ) (t : ℝ) :
    deriv (rA α β a) t + 3 * hub a t * (rA α β a t - qA α β a t) = 0 := by
  have h := (isStressTensor_SclA ha hpos α β).conserved (fun _ => t) 1
  rw [SclA_eq ha hpos, divS_diagA ha hpos (σ' := deriv (qA α β a))
    (fun s => ((contDiff_qA ha hpos α β).differentiable (by simp) s).hasDerivAt)] at h
  simpa using h

/-- Contracted Bianchi identity on closed FRW. -/
lemma isStressTensor_ein_hemi : IsStressTensor (hemi a) (Ein (hemi a)) := by
  rw [ein_hemi_eq_diag ha hpos]
  refine isStressTensor_diagH ha hpos (contDiff_piE ha hpos) (contDiff_sigE ha hpos).neg ?_
  intro t
  have := piE_conserved ha hpos t
  show deriv (piE a) t + 3 * hub a t * (piE a t + -sigE a t) = 0
  linear_combination this

lemma isStressTensor_SclH (α β : ℝ) : IsStressTensor (hemi a) (SclH α β a) := by
  rw [SclH_eq ha hpos]
  refine isStressTensor_diagH ha hpos (contDiff_rA ha hpos (-α) (-β))
    (contDiff_qA ha hpos (-α) (-β)).neg ?_
  intro t
  have := rA_conserved ha hpos (-α) (-β) t
  show deriv (rA (-α) (-β) a) t + 3 * hub a t * (rA (-α) (-β) a t + -qA (-α) (-β) a t) = 0
  linear_combination this

lemma ein_hemi_mem_anom {α β : ℝ} (hconf : ConfFlat (hemi a))
    (hN : ∀ t, 0 ≤ rA (-α) (-β) a t - qA (-α) (-β) a t) :
    Ein (hemi a) ∈ T_anom α β (hemi a) := by
  refine ⟨hconf, isStressTensor_ein_hemi ha hpos, SclH α β a,
    ⟨isStressTensor_SclH ha hpos α β, ?_⟩, fun x i j => by simp [SclH]⟩
  rw [SclH_eq ha hpos]
  refine nec_diagH (fun t => ?_)
  show 0 ≤ rA (-α) (-β) a t + -qA (-α) (-β) a t
  linarith [hN t]

lemma ein_hemi_mem_anomW {α β : ℝ} (hconf : ConfFlat (hemi a))
    (hN : ∀ t, 0 ≤ rA (-α) (-β) a t - qA (-α) (-β) a t) (hρ : ∀ t, 0 ≤ rA (-α) (-β) a t) :
    Ein (hemi a) ∈ T_anomW α β (hemi a) := by
  refine ⟨hconf, isStressTensor_ein_hemi ha hpos, SclH α β a,
    ⟨isStressTensor_SclH ha hpos α β, ?_⟩, fun x i j => by simp [SclH]⟩
  rw [SclH_eq ha hpos]
  refine wec_diagH hρ (fun t => ?_)
  show 0 ≤ rA (-α) (-β) a t + -qA (-α) (-β) a t
  linarith [hN t]

end

/-! ### Closed FRW: conformal flatness (the standard map of the Einstein static universe to
Minkowski space, on the hemisphere `y₄ > 0`, for conformal time `|η| < π/2`) -/

/-- `sech x`. -/
def sc (x : ℝ) : ℝ := (Real.cosh x)⁻¹

lemma sc_pos (x : ℝ) : 0 < sc x := inv_pos.mpr (Real.cosh_pos x)

lemma sc_sq (x : ℝ) : sc x ^ 2 = 1 - Real.tanh x ^ 2 := by
  have h := sg_eq x
  unfold sg at h
  rw [h]
  unfold sc
  rw [inv_pow, one_div]

lemma hasDerivAt_sc (x : ℝ) : HasDerivAt sc (-(Real.tanh x * sc x)) x := by
  have hc : Real.cosh x ≠ 0 := (Real.cosh_pos x).ne'
  have h := (Real.hasDerivAt_cosh x).inv hc
  refine h.congr_deriv ?_
  rw [Real.tanh_eq_sinh_div_cosh]
  unfold sc
  field_simp

lemma deriv_sc : deriv sc = fun x => -(Real.tanh x * sc x) :=
  funext fun x => (hasDerivAt_sc x).deriv

lemma contDiff_sc : ContDiff ℝ ∞ sc := Real.contDiff_cosh.inv (fun x => (Real.cosh_pos x).ne')

/-- Embedding coordinates of the unit three-sphere in the hemisphere chart. -/
def y1H : Pt → ℝ := sep (fun _ => 1) (fun x => -Real.tanh x) (fun _ => 1) (fun _ => 1)
def y2H : Pt → ℝ := sep (fun _ => 1) sc (fun x => -Real.tanh x) (fun _ => 1)
def y3H : Pt → ℝ := sep (fun _ => 1) sc sc (fun x => -Real.tanh x)
def y4H : Pt → ℝ := sep (fun _ => 1) sc sc sc

lemma contDiff_y1H : ContDiff ℝ ∞ y1H :=
  contDiff_sep contDiff_const contDiff_tanh.neg contDiff_const contDiff_const
lemma contDiff_y2H : ContDiff ℝ ∞ y2H :=
  contDiff_sep contDiff_const contDiff_sc contDiff_tanh.neg contDiff_const
lemma contDiff_y3H : ContDiff ℝ ∞ y3H :=
  contDiff_sep contDiff_const contDiff_sc contDiff_sc contDiff_tanh.neg
lemma contDiff_y4H : ContDiff ℝ ∞ y4H :=
  contDiff_sep contDiff_const contDiff_sc contDiff_sc contDiff_sc

lemma y4H_pos (y : Pt) : 0 < y4H y := by
  have h1 := sc_pos (y 1)
  have h2 := sc_pos (y 2)
  have h3 := sc_pos (y 3)
  simp only [y4H, sep]
  positivity

lemma pd_y1H (μ : Fin 4) (x : Pt) : pd μ y1H x = if μ = 1 then -sg (x 1) else 0 := by
  rw [y1H, pd_sep]
  fin_cases μ <;> simp [sep, deriv_neg_tanh, deriv_tanh']

lemma pd_y2H (μ : Fin 4) (x : Pt) : pd μ y2H x =
    if μ = 1 then Real.tanh (x 1) * sc (x 1) * Real.tanh (x 2)
    else if μ = 2 then -(sc (x 1) * sg (x 2)) else 0 := by
  rw [y2H, pd_sep]
  fin_cases μ <;> simp [sep, deriv_neg_tanh, deriv_tanh', deriv_sc] <;> (try ring)

lemma pd_y3H (μ : Fin 4) (x : Pt) : pd μ y3H x =
    if μ = 1 then Real.tanh (x 1) * sc (x 1) * sc (x 2) * Real.tanh (x 3)
    else if μ = 2 then sc (x 1) * (Real.tanh (x 2) * sc (x 2)) * Real.tanh (x 3)
    else if μ = 3 then -(sc (x 1) * sc (x 2) * sg (x 3)) else 0 := by
  rw [y3H, pd_sep]
  fin_cases μ <;> simp [sep, deriv_neg_tanh, deriv_tanh', deriv_sc] <;> (try ring)

lemma pd_y4H (μ : Fin 4) (x : Pt) : pd μ y4H x =
    if μ = 1 then -(Real.tanh (x 1) * sc (x 1) * sc (x 2) * sc (x 3))
    else if μ = 2 then -(sc (x 1) * (Real.tanh (x 2) * sc (x 2)) * sc (x 3))
    else if μ = 3 then -(sc (x 1) * sc (x 2) * (Real.tanh (x 3) * sc (x 3))) else 0 := by
  rw [y4H, pd_sep]
  fin_cases μ <;> simp [sep, deriv_sc] <;> (try ring)

lemma differentiableAt_update {f : Pt → ℝ} (hf : ContDiff ℝ ∞ f) (x : Pt) (μ : Fin 4) (t : ℝ) :
    DifferentiableAt ℝ (fun s => f (Function.update x μ s)) t :=
  ((hf.differentiable (by simp)).differentiableAt).comp t
    (hasDerivAt_update x μ t).differentiableAt

lemma pd_add {f g : Pt → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (μ : Fin 4) (x : Pt) :
    pd μ (fun y => f y + g y) x = pd μ f x + pd μ g x :=
  ((differentiableAt_update hf x μ (x μ)).hasDerivAt.add
    (differentiableAt_update hg x μ (x μ)).hasDerivAt).deriv

lemma pd_div {f g : Pt → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (μ : Fin 4) (x : Pt)
    (hx : g x ≠ 0) :
    pd μ (fun y => f y / g y) x = (pd μ f x * g x - f x * pd μ g x) / g x ^ 2 := by
  have h0 : g (Function.update x μ (x μ)) ≠ 0 := by rwa [Function.update_eq_self]
  have h := ((differentiableAt_update hf x μ (x μ)).hasDerivAt.div
    (differentiableAt_update hg x μ (x μ)).hasDerivAt h0).deriv
  simp only [Function.update_eq_self] at h
  exact h

/-- Pull-back of the Minkowski metric under the projective map `X = N / D` from the null cone
`⟨Z, Z⟩ = 0` of `ℝ^{2,4}`, `Z = (c, s, y₁, …, y₄)`, `N = (s, y₁, y₂, y₃)`, `D = c + y₄`. -/
lemma conf_alg (c s y1 y2 y3 y4 ci si y1i y2i y3i y4i cj sj y1j y2j y3j y4j : ℝ)
    (h0 : c ^ 2 + s ^ 2 = y1 ^ 2 + y2 ^ 2 + y3 ^ 2 + y4 ^ 2)
    (hi : c * ci + s * si = y1 * y1i + y2 * y2i + y3 * y3i + y4 * y4i)
    (hj : c * cj + s * sj = y1 * y1j + y2 * y2j + y3 * y3j + y4 * y4j) :
    -((si * (c + y4) - s * (ci + y4i)) * (sj * (c + y4) - s * (cj + y4j)))
      + (y1i * (c + y4) - y1 * (ci + y4i)) * (y1j * (c + y4) - y1 * (cj + y4j))
      + (y2i * (c + y4) - y2 * (ci + y4i)) * (y2j * (c + y4) - y2 * (cj + y4j))
      + (y3i * (c + y4) - y3 * (ci + y4i)) * (y3j * (c + y4) - y3 * (cj + y4j))
    = (c + y4) ^ 2 *
        (-(ci * cj) - si * sj + y1i * y1j + y2i * y2j + y3i * y3j + y4i * y4j) := by
  linear_combination (-(ci + y4i) * (cj + y4j)) * h0 + ((c + y4) * (cj + y4j)) * hi
    + ((c + y4) * (ci + y4i)) * hj

lemma conf_div (A D n0 n1 n2 n3 m0 m1 m2 m3 R : ℝ) (hD : D ≠ 0)
    (key : -(n0 * m0) + n1 * m1 + n2 * m2 + n3 * m3 = D ^ 2 * R) :
    (A * D) ^ 2 * (-(n0 / D ^ 2 * (m0 / D ^ 2)) + n1 / D ^ 2 * (m1 / D ^ 2)
      + n2 / D ^ 2 * (m2 / D ^ 2) + n3 / D ^ 2 * (m3 / D ^ 2)) = A ^ 2 * R := by
  have e : (A * D) ^ 2 * (-(n0 / D ^ 2 * (m0 / D ^ 2)) + n1 / D ^ 2 * (m1 / D ^ 2)
      + n2 / D ^ 2 * (m2 / D ^ 2) + n3 / D ^ 2 * (m3 / D ^ 2))
      = A ^ 2 * ((-(n0 * m0) + n1 * m1 + n2 * m2 + n3 * m3) / D ^ 2) := by
    field_simp
  rw [e, key]
  field_simp

lemma eta_sum (F G : Fin 4 → ℝ) :
    (∑ a, ∑ b, (Matrix.diagonal ![-1, 1, 1, 1] : Matrix (Fin 4) (Fin 4) ℝ) a b * F a * G b)
      = -(F 0 * G 0) + F 1 * G 1 + F 2 * G 2 + F 3 * G 3 := by
  simp [Fin.sum_univ_four, Matrix.diagonal_apply]

/-- The unit-sphere identities of the hemisphere chart, as polynomial identities. -/
lemma hemi_sphere (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    (-T1) ^ 2 + (-(S1 * T2)) ^ 2 + (-(S1 * S2 * T3)) ^ 2 + (S1 * S2 * S3) ^ 2 = 1 := by
  linear_combination (S2 ^ 2 * S3 ^ 2 + S2 ^ 2 * T3 ^ 2 + T2 ^ 2) * r1
    + (-(S3 ^ 2 * T1 ^ 2) + S3 ^ 2 - T1 ^ 2 * T3 ^ 2 + T3 ^ 2) * r2
    + (T1 ^ 2 * T2 ^ 2 - T1 ^ 2 - T2 ^ 2 + 1) * r3

lemma hemi_o1 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    (0 : ℝ) = (-T1) * (-(1 - T1 ^ 2)) + (-(S1 * T2)) * (T1 * S1 * T2) + (-(S1 * S2 * T3)) * (T1 * S1 * S2 * T3) + (S1 * S2 * S3) * (-(T1 * S1 * S2 * S3)) := by
  linear_combination (S2^2*S3^2*T1 + S2^2*T1*T3^2 + T1*T2^2) * r1 + (-S3^2*T1^3 + S3^2*T1 - T1^3*T3^2 + T1*T3^2) * r2 + (T1^3*T2^2 - T1^3 - T1*T2^2 + T1) * r3

lemma hemi_o2 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    (0 : ℝ) = (-T1) * 0 + (-(S1 * T2)) * (-(S1 * (1 - T2 ^ 2))) + (-(S1 * S2 * T3)) * (S1 * (T2 * S2) * T3) + (S1 * S2 * S3) * (-(S1 * (T2 * S2) * S3)) := by
  linear_combination (S2^2*S3^2*T2 + S2^2*T2*T3^2 + T2^3 - T2) * r1 + (-S3^2*T1^2*T2 + S3^2*T2 - T1^2*T2*T3^2 + T2*T3^2) * r2 + (T1^2*T2^3 - T1^2*T2 - T2^3 + T2) * r3

lemma hemi_o3 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    (0 : ℝ) = (-T1) * 0 + (-(S1 * T2)) * 0 + (-(S1 * S2 * T3)) * (-(S1 * S2 * (1 - T3 ^ 2))) + (S1 * S2 * S3) * (-(S1 * S2 * (T3 * S3))) := by
  linear_combination (S2^2*S3^2*T3 + S2^2*T3^3 - S2^2*T3) * r1 + (-S3^2*T1^2*T3 + S3^2*T3 - T1^2*T3^3 + T1^2*T3 + T3^3 - T3) * r2 + (T1^2*T2^2*T3 - T1^2*T3 - T2^2*T3 + T3) * r3

lemma hemi_m11 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    (-(1 - T1 ^ 2)) * (-(1 - T1 ^ 2)) + (T1 * S1 * T2) * (T1 * S1 * T2) + (T1 * S1 * S2 * T3) * (T1 * S1 * S2 * T3) + (-(T1 * S1 * S2 * S3)) * (-(T1 * S1 * S2 * S3)) = 1 - T1 ^ 2 := by
  linear_combination (S2^2*S3^2*T1^2 + S2^2*T1^2*T3^2 + T1^2*T2^2) * r1 + (-S3^2*T1^4 + S3^2*T1^2 - T1^4*T3^2 + T1^2*T3^2) * r2 + (T1^4*T2^2 - T1^4 - T1^2*T2^2 + T1^2) * r3

lemma hemi_m12 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    (-(1 - T1 ^ 2)) * 0 + (T1 * S1 * T2) * (-(S1 * (1 - T2 ^ 2))) + (T1 * S1 * S2 * T3) * (S1 * (T2 * S2) * T3) + (-(T1 * S1 * S2 * S3)) * (-(S1 * (T2 * S2) * S3)) = 0 := by
  linear_combination (S2^2*S3^2*T1*T2 + S2^2*T1*T2*T3^2 + T1*T2^3 - T1*T2) * r1 + (-S3^2*T1^3*T2 + S3^2*T1*T2 - T1^3*T2*T3^2 + T1*T2*T3^2) * r2 + (T1^3*T2^3 - T1^3*T2 - T1*T2^3 + T1*T2) * r3

lemma hemi_m13 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    (-(1 - T1 ^ 2)) * 0 + (T1 * S1 * T2) * 0 + (T1 * S1 * S2 * T3) * (-(S1 * S2 * (1 - T3 ^ 2))) + (-(T1 * S1 * S2 * S3)) * (-(S1 * S2 * (T3 * S3))) = 0 := by
  linear_combination (S2^2*S3^2*T1*T3 + S2^2*T1*T3^3 - S2^2*T1*T3) * r1 + (-S3^2*T1^3*T3 + S3^2*T1*T3 - T1^3*T3^3 + T1^3*T3 + T1*T3^3 - T1*T3) * r2 + (T1^3*T2^2*T3 - T1^3*T3 - T1*T2^2*T3 + T1*T3) * r3

lemma hemi_m22 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    0 * 0 + (-(S1 * (1 - T2 ^ 2))) * (-(S1 * (1 - T2 ^ 2))) + (S1 * (T2 * S2) * T3) * (S1 * (T2 * S2) * T3) + (-(S1 * (T2 * S2) * S3)) * (-(S1 * (T2 * S2) * S3)) = (1 - T1 ^ 2) * (1 - T2 ^ 2) := by
  linear_combination (S2^2*S3^2*T2^2 + S2^2*T2^2*T3^2 + T2^4 - 2*T2^2 + 1) * r1 + (-S3^2*T1^2*T2^2 + S3^2*T2^2 - T1^2*T2^2*T3^2 + T2^2*T3^2) * r2 + (T1^2*T2^4 - T1^2*T2^2 - T2^4 + T2^2) * r3

lemma hemi_m23 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    0 * 0 + (-(S1 * (1 - T2 ^ 2))) * 0 + (S1 * (T2 * S2) * T3) * (-(S1 * S2 * (1 - T3 ^ 2))) + (-(S1 * (T2 * S2) * S3)) * (-(S1 * S2 * (T3 * S3))) = 0 := by
  linear_combination (S2^2*S3^2*T2*T3 + S2^2*T2*T3^3 - S2^2*T2*T3) * r1 + (-S3^2*T1^2*T2*T3 + S3^2*T2*T3 - T1^2*T2*T3^3 + T1^2*T2*T3 + T2*T3^3 - T2*T3) * r2 + (T1^2*T2^3*T3 - T1^2*T2*T3 - T2^3*T3 + T2*T3) * r3

lemma hemi_m33 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    0 * 0 + 0 * 0 + (-(S1 * S2 * (1 - T3 ^ 2))) * (-(S1 * S2 * (1 - T3 ^ 2))) + (-(S1 * S2 * (T3 * S3))) * (-(S1 * S2 * (T3 * S3))) = (1 - T1 ^ 2) * (1 - T2 ^ 2) * (1 - T3 ^ 2) := by
  linear_combination (S2^2*S3^2*T3^2 + S2^2*T3^4 - 2*S2^2*T3^2 + S2^2) * r1 + (-S3^2*T1^2*T3^2 + S3^2*T3^2 - T1^2*T3^4 + 2*T1^2*T3^2 - T1^2 + T3^4 - 2*T3^2 + 1) * r2 + (T1^2*T2^2*T3^2 - T1^2*T3^2 - T2^2*T3^2 + T3^2) * r3

lemma hemi_hi (x : Pt) (μ : Fin 4) (c s ia : ℝ) :
    c * (if μ = 0 then -s * ia else 0) + s * (if μ = 0 then c * ia else 0)
      = y1H x * pd μ y1H x + y2H x * pd μ y2H x + y3H x * pd μ y3H x + y4H x * pd μ y4H x := by
  have r1 := sc_sq (x 1)
  have r2 := sc_sq (x 2)
  have r3 := sc_sq (x 3)
  have o1 := hemi_o1 _ _ _ _ _ _ r1 r2 r3
  have o2 := hemi_o2 _ _ _ _ _ _ r1 r2 r3
  have o3 := hemi_o3 _ _ _ _ _ _ r1 r2 r3
  simp only [pd_y1H, pd_y2H, pd_y3H, pd_y4H]
  simp only [y1H, y2H, y3H, y4H, sep, sg, one_mul, mul_one]
  fin_cases μ <;> simp
  · ring
  · linear_combination o1
  · linear_combination o2
  · linear_combination o3

lemma hemi_hR (x : Pt) (i j : Fin 4) (c s ia : ℝ) (hsc : s ^ 2 + c ^ 2 = 1) :
    -((if i = 0 then -s * ia else 0) * (if j = 0 then -s * ia else 0))
      - (if i = 0 then c * ia else 0) * (if j = 0 then c * ia else 0)
      + pd i y1H x * pd j y1H x + pd i y2H x * pd j y2H x + pd i y3H x * pd j y3H x
      + pd i y4H x * pd j y4H x
    = if i = j then (if i = 0 then -(ia ^ 2) else if i = 1 then sg (x 1)
        else if i = 2 then sg (x 1) * sg (x 2) else sg (x 1) * sg (x 2) * sg (x 3)) else 0 := by
  have r1 := sc_sq (x 1)
  have r2 := sc_sq (x 2)
  have r3 := sc_sq (x 3)
  have m11 := hemi_m11 _ _ _ _ _ _ r1 r2 r3
  have m12 := hemi_m12 _ _ _ _ _ _ r1 r2 r3
  have m13 := hemi_m13 _ _ _ _ _ _ r1 r2 r3
  have m22 := hemi_m22 _ _ _ _ _ _ r1 r2 r3
  have m23 := hemi_m23 _ _ _ _ _ _ r1 r2 r3
  have m33 := hemi_m33 _ _ _ _ _ _ r1 r2 r3
  simp only [pd_y1H, pd_y2H, pd_y3H, pd_y4H, sg]
  fin_cases i <;> fin_cases j <;> simp
  all_goals first
    | linear_combination (-(ia ^ 2)) * hsc
    | linear_combination m11
    | linear_combination m12
    | linear_combination m13
    | linear_combination m22
    | linear_combination m23
    | linear_combination m33

lemma confFlat_hemi {a η : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
    (hη : ∀ t, HasDerivAt η (1 / a t) t) (hcos : ∀ t, 0 < Real.cos (η t)) :
    ConfFlat (hemi a) := by
  have hηs : ContDiff ℝ ∞ η := by
    refine contDiff_infty_iff_deriv.2 ⟨fun t => (hη t).differentiableAt, ?_⟩
    rw [show deriv η = fun t => 1 / a t from funext fun t => (hη t).deriv]
    exact contDiff_const.div ha (fun t => (hpos t).ne')
  have hcd : ∀ t, HasDerivAt (fun s => Real.cos (η s)) (-Real.sin (η t) * (1 / a t)) t :=
    fun t => (Real.hasDerivAt_cos (η t)).comp t (hη t)
  have hsd : ∀ t, HasDerivAt (fun s => Real.sin (η s)) (Real.cos (η t) * (1 / a t)) t :=
    fun t => (Real.hasDerivAt_sin (η t)).comp t (hη t)
  have hC : ContDiff ℝ ∞ (fun y : Pt => Real.cos (η (y 0))) :=
    contDiff_lift (Real.contDiff_cos.comp hηs)
  have hS : ContDiff ℝ ∞ (fun y : Pt => Real.sin (η (y 0))) :=
    contDiff_lift (Real.contDiff_sin.comp hηs)
  have hDs : ContDiff ℝ ∞ (fun y : Pt => Real.cos (η (y 0)) + y4H y) := hC.add contDiff_y4H
  have hDpos : ∀ y : Pt, 0 < Real.cos (η (y 0)) + y4H y :=
    fun y => add_pos (hcos _) (y4H_pos y)
  refine ⟨fun y => a (y 0) * (Real.cos (η (y 0)) + y4H y),
    fun y => ![Real.sin (η (y 0)) / (Real.cos (η (y 0)) + y4H y),
      y1H y / (Real.cos (η (y 0)) + y4H y), y2H y / (Real.cos (η (y 0)) + y4H y),
      y3H y / (Real.cos (η (y 0)) + y4H y)],
    fun y => mul_pos (hpos _) (hDpos y), (contDiff_lift ha).mul hDs, ?_, ?_⟩
  · intro A
    fin_cases A
    · exact hS.div hDs (fun y => (hDpos y).ne')
    · exact contDiff_y1H.div hDs (fun y => (hDpos y).ne')
    · exact contDiff_y2H.div hDs (fun y => (hDpos y).ne')
    · exact contDiff_y3H.div hDs (fun y => (hDpos y).ne')
  · intro x i j
    have hne : a (x 0) ≠ 0 := (hpos _).ne'
    have hD : Real.cos (η (x 0)) + y4H x ≠ 0 := (hDpos x).ne'
    have hsc := Real.sin_sq_add_cos_sq (η (x 0))
    have r1 := sc_sq (x 1)
    have r2 := sc_sq (x 2)
    have r3 := sc_sq (x 3)
    have pC : ∀ μ : Fin 4, pd μ (fun y : Pt => Real.cos (η (y 0))) x =
        if μ = 0 then -Real.sin (η (x 0)) * (1 / a (x 0)) else 0 := fun μ => by
      rw [pd_time (fun t => Real.cos (η t)) μ x, (hcd (x 0)).deriv]
    have pS : ∀ μ : Fin 4, pd μ (fun y : Pt => Real.sin (η (y 0))) x =
        if μ = 0 then Real.cos (η (x 0)) * (1 / a (x 0)) else 0 := fun μ => by
      rw [pd_time (fun t => Real.sin (η t)) μ x, (hsd (x 0)).deriv]
    have pD : ∀ μ : Fin 4, pd μ (fun y : Pt => Real.cos (η (y 0)) + y4H y) x =
        pd μ (fun y : Pt => Real.cos (η (y 0))) x + pd μ y4H x :=
      fun μ => pd_add hC contDiff_y4H μ x
    have p0 : ∀ μ : Fin 4,
        pd μ (fun y : Pt => Real.sin (η (y 0)) / (Real.cos (η (y 0)) + y4H y)) x =
        (pd μ (fun y : Pt => Real.sin (η (y 0))) x * (Real.cos (η (x 0)) + y4H x)
          - Real.sin (η (x 0)) * (pd μ (fun y : Pt => Real.cos (η (y 0))) x + pd μ y4H x))
          / (Real.cos (η (x 0)) + y4H x) ^ 2 := fun μ => by
      rw [pd_div hS hDs μ x hD, pD]
    have p1 : ∀ μ : Fin 4,
        pd μ (fun y : Pt => y1H y / (Real.cos (η (y 0)) + y4H y)) x =
        (pd μ y1H x * (Real.cos (η (x 0)) + y4H x)
          - y1H x * (pd μ (fun y : Pt => Real.cos (η (y 0))) x + pd μ y4H x))
          / (Real.cos (η (x 0)) + y4H x) ^ 2 := fun μ => by
      rw [pd_div contDiff_y1H hDs μ x hD, pD]
    have p2 : ∀ μ : Fin 4,
        pd μ (fun y : Pt => y2H y / (Real.cos (η (y 0)) + y4H y)) x =
        (pd μ y2H x * (Real.cos (η (x 0)) + y4H x)
          - y2H x * (pd μ (fun y : Pt => Real.cos (η (y 0))) x + pd μ y4H x))
          / (Real.cos (η (x 0)) + y4H x) ^ 2 := fun μ => by
      rw [pd_div contDiff_y2H hDs μ x hD, pD]
    have p3 : ∀ μ : Fin 4,
        pd μ (fun y : Pt => y3H y / (Real.cos (η (y 0)) + y4H y)) x =
        (pd μ y3H x * (Real.cos (η (x 0)) + y4H x)
          - y3H x * (pd μ (fun y : Pt => Real.cos (η (y 0))) x + pd μ y4H x))
          / (Real.cos (η (x 0)) + y4H x) ^ 2 := fun μ => by
      rw [pd_div contDiff_y3H hDs μ x hD, pD]
    have h0 : Real.cos (η (x 0)) ^ 2 + Real.sin (η (x 0)) ^ 2
        = y1H x ^ 2 + y2H x ^ 2 + y3H x ^ 2 + y4H x ^ 2 := by
      have := hemi_sphere _ _ _ _ _ _ r1 r2 r3
      simp only [y1H, y2H, y3H, y4H, sep, one_mul, mul_one]
      linarith
    have hi : ∀ μ : Fin 4, Real.cos (η (x 0)) * pd μ (fun y : Pt => Real.cos (η (y 0))) x
        + Real.sin (η (x 0)) * pd μ (fun y : Pt => Real.sin (η (y 0))) x
        = y1H x * pd μ y1H x + y2H x * pd μ y2H x + y3H x * pd μ y3H x + y4H x * pd μ y4H x := by
      intro μ
      rw [pC, pS]
      exact hemi_hi x μ _ _ _
    have hR : -(pd i (fun y : Pt => Real.cos (η (y 0))) x * pd j (fun y : Pt => Real.cos (η (y 0))) x)
        - pd i (fun y : Pt => Real.sin (η (y 0))) x * pd j (fun y : Pt => Real.sin (η (y 0))) x
        + pd i y1H x * pd j y1H x + pd i y2H x * pd j y2H x + pd i y3H x * pd j y3H x
        + pd i y4H x * pd j y4H x
        = if i = j then (if i = 0 then -((1 / a (x 0)) ^ 2) else if i = 1 then sg (x 1)
            else if i = 2 then sg (x 1) * sg (x 2) else sg (x 1) * sg (x 2) * sg (x 3)) else 0 := by
      simp only [pC, pS]
      exact hemi_hR x i j _ _ _ hsc
    have hg : hemi a x i j = a (x 0) ^ 2 *
        (if i = j then (if i = 0 then -((1 / a (x 0)) ^ 2) else if i = 1 then sg (x 1)
            else if i = 2 then sg (x 1) * sg (x 2) else sg (x 1) * sg (x 2) * sg (x 3)) else 0) := by
      fin_cases i <;> fin_cases j <;> simp [hemi] <;> field_simp
    rw [eta_sum (fun A => pd i (fun y : Pt => (![Real.sin (η (y 0)) / (Real.cos (η (y 0)) + y4H y),
      y1H y / (Real.cos (η (y 0)) + y4H y), y2H y / (Real.cos (η (y 0)) + y4H y),
      y3H y / (Real.cos (η (y 0)) + y4H y)] : Fin 4 → ℝ) A) x)
      (fun B => pd j (fun y : Pt => (![Real.sin (η (y 0)) / (Real.cos (η (y 0)) + y4H y),
      y1H y / (Real.cos (η (y 0)) + y4H y), y2H y / (Real.cos (η (y 0)) + y4H y),
      y3H y / (Real.cos (η (y 0)) + y4H y)] : Fin 4 → ℝ) B) x)]
    rw [hg, ← hR]
    have key := conf_alg _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ h0 (hi i) (hi j)
    have fin := conf_div (a (x 0)) _ _ _ _ _ _ _ _ _ _ hD key
    refine Eq.trans fin.symm ?_
    show _ = (a (x 0) * (Real.cos (η (x 0)) + y4H x)) ^ 2 * (-(pd i (fun y : Pt => Real.sin (η (y 0)) / (Real.cos (η (y 0)) + y4H y)) x * pd j (fun y : Pt => Real.sin (η (y 0)) / (Real.cos (η (y 0)) + y4H y)) x)
      + pd i (fun y : Pt => y1H y / (Real.cos (η (y 0)) + y4H y)) x * pd j (fun y : Pt => y1H y / (Real.cos (η (y 0)) + y4H y)) x
      + pd i (fun y : Pt => y2H y / (Real.cos (η (y 0)) + y4H y)) x * pd j (fun y : Pt => y2H y / (Real.cos (η (y 0)) + y4H y)) x
      + pd i (fun y : Pt => y3H y / (Real.cos (η (y 0)) + y4H y)) x * pd j (fun y : Pt => y3H y / (Real.cos (η (y 0)) + y4H y)) x)
    rw [p0, p0, p1, p1, p2, p2, p3, p3]

/-! ### Closed FRW: the null geodesic through the hemisphere centre, achronality -/

/-- The Gudermannian function `gd x = arctan (sinh x)`; `gd' = sech`. -/
def gd (x : ℝ) : ℝ := Real.arctan (Real.sinh x)

lemma hasDerivAt_gd (x : ℝ) : HasDerivAt gd (sc x) x := by
  have hc : Real.cosh x ≠ 0 := (Real.cosh_pos x).ne'
  have h := (Real.hasDerivAt_arctan (Real.sinh x)).comp x (Real.hasDerivAt_sinh x)
  refine h.congr_deriv ?_
  have e : 1 + Real.sinh x ^ 2 = Real.cosh x ^ 2 := by rw [Real.cosh_sq]; ring
  rw [e]
  unfold sc
  field_simp

lemma lipschitz_gd : LipschitzWith 1 gd := by
  refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hasDerivAt_gd t).differentiableAt)
    (fun t => ?_)
  rw [(hasDerivAt_gd t).deriv, ← NNReal.coe_le_coe, coe_nnnorm, Real.norm_eq_abs,
    abs_of_pos (sc_pos t), NNReal.coe_one]
  unfold sc
  rw [inv_eq_one_div, div_le_one (Real.cosh_pos t)]
  exact Real.one_le_cosh t

lemma cosh_arsinh_tan {θ : ℝ} (hc : 0 < Real.cos θ) :
    Real.cosh (Real.arsinh (Real.tan θ)) = 1 / Real.cos θ := by
  rw [Real.cosh_arsinh]
  have e : 1 + Real.tan θ ^ 2 = (1 / Real.cos θ) ^ 2 := by
    have := Real.sin_sq_add_cos_sq θ
    have hne := hc.ne'
    rw [Real.tan_eq_sin_div_cos]
    field_simp
    linarith
  rw [e, Real.sqrt_sq (by positivity)]

lemma tanh_arsinh_tan {θ : ℝ} (hc : 0 < Real.cos θ) :
    Real.tanh (Real.arsinh (Real.tan θ)) = Real.sin θ := by
  have hne := hc.ne'
  rw [Real.tanh_eq_sinh_div_cosh, Real.sinh_arsinh, cosh_arsinh_tan hc, Real.tan_eq_sin_div_cos]
  field_simp

lemma sc_arsinh_tan {θ : ℝ} (hc : 0 < Real.cos θ) :
    sc (Real.arsinh (Real.tan θ)) = Real.cos θ := by
  have hne := hc.ne'
  unfold sc
  rw [cosh_arsinh_tan hc]
  field_simp

lemma sg_arsinh_tan {θ : ℝ} (hc : 0 < Real.cos θ) :
    sg (Real.arsinh (Real.tan θ)) = Real.cos θ ^ 2 := by
  have h := sc_sq (Real.arsinh (Real.tan θ))
  rw [sc_arsinh_tan hc] at h
  unfold sg
  linarith

lemma gd_arsinh_tan {θ : ℝ} (h1 : -(π / 2) < θ) (h2 : θ < π / 2) :
    gd (Real.arsinh (Real.tan θ)) = θ := by
  unfold gd
  rw [Real.sinh_arsinh, Real.arctan_tan h1 h2]

lemma sg_zero : sg 0 = 1 := by simp [sg]

/-- The null geodesic of closed FRW through the centre of the hemisphere: `x⁰ = τ(l)`,
`x¹ = arsinh (tan θ)` (i.e. `tanh x¹ = sin θ`), `θ = η(τ(l))`. -/
def gamH (η τ : ℝ → ℝ) : ℝ → Pt :=
  fun l => ![τ l, Real.arsinh (Real.tan (η (τ l))), 0, 0]

/-- Its velocity. -/
def kH (a η τ : ℝ → ℝ) (l : ℝ) : Fin 4 → ℝ :=
  ![1 / a (τ l), 1 / (a (τ l) ^ 2 * Real.cos (η (τ l))), 0, 0]

section
variable {a η τ : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
  (hη : ∀ t, HasDerivAt η (1 / a t) t) (hcos : ∀ t, 0 < Real.cos (η t))
  (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l)
include hpos hη hcos hτ

omit hcos in
lemma hasDerivAt_thetaH (l : ℝ) : HasDerivAt (fun l => η (τ l)) (1 / a (τ l) ^ 2) l :=
  ((hη (τ l)).comp l (hτ l)).congr_deriv (by
    have := (hpos (τ l)).ne'
    field_simp)

lemma hasDerivAt_xiH (l : ℝ) : HasDerivAt (fun l => Real.arsinh (Real.tan (η (τ l))))
    (1 / (a (τ l) ^ 2 * Real.cos (η (τ l)))) l := by
  have hc := (hcos (τ l)).ne'
  have han := (hpos (τ l)).ne'
  have hθ := hasDerivAt_thetaH hpos hη hτ l
  have h0 : HasDerivAt (fun l => Real.tan (η (τ l)))
      (1 / Real.cos (η (τ l)) ^ 2 * (1 / a (τ l) ^ 2)) l :=
    HasDerivAt.comp (h := fun l => η (τ l)) (h₂ := Real.tan) l (Real.hasDerivAt_tan hc) hθ
  have h1 := HasDerivAt.comp (h := fun l => Real.tan (η (τ l))) (h₂ := Real.arsinh) l
    (Real.hasDerivAt_arsinh _) h0
  refine h1.congr_deriv ?_
  have e := cosh_arsinh_tan (hcos (τ l))
  rw [Real.cosh_arsinh] at e
  rw [e]
  field_simp

lemma vel_gamH (l : ℝ) : vel (gamH η τ) l = kH a η τ l := by
  funext i
  fin_cases i
  · exact (hτ l).deriv
  · exact (hasDerivAt_xiH hpos hη hcos hτ l).deriv
  · exact deriv_const l 0
  · exact deriv_const l 0

include ha in
lemma geodesic_gamH : IsCompleteGeodesic (hemi a) (gamH η τ) := by
  intro l i
  have hc := (hcos (τ l)).ne'
  have han := (hpos (τ l)).ne'
  have hθ := hasDerivAt_thetaH hpos hη hτ l
  have htanh := tanh_arsinh_tan (hcos (τ l))
  have hsg := sg_arsinh_tan (hcos (τ l))
  have hcθ : HasDerivAt (fun l => Real.cos (η (τ l)))
      (-Real.sin (η (τ l)) * (1 / a (τ l) ^ 2)) l :=
    HasDerivAt.comp (h := fun l => η (τ l)) (h₂ := Real.cos) l (Real.hasDerivAt_cos _) hθ
  have hbs : HasDerivAt (fun l => a (τ l)) (hub a (τ l) * a (τ l) * (1 / a (τ l))) l :=
    (hasDerivAt_a ha hpos (τ l)).comp l (hτ l)
  refine ⟨?_, ?_⟩
  · fin_cases i
    · exact (hτ l).differentiableAt
    · exact (hasDerivAt_xiH hpos hη hcos hτ l).differentiableAt
    · exact differentiableAt_const 0
    · exact differentiableAt_const 0
  · have e : (fun l => vel (gamH η τ) l i) = fun l => kH a η τ l i := by
      funext l'
      rw [vel_gamH hpos hη hcos hτ]
    rw [e, vel_gamH hpos hη hcos hτ]
    simp only [gam_hemi_apply ha hpos]
    fin_cases i
    · have h0 := hbs.inv han
      refine (h0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun l' => ?_)).congr_deriv ?_
      · simp [kH]
      · simp [Fin.sum_univ_four, kH, gamH, KH0, KH1, KH2, KH3, hsg, htanh, sg_zero]
        field_simp
    · have h1 := ((hbs.pow 2).mul hcθ).inv (mul_ne_zero (pow_ne_zero 2 han) hc)
      refine (h1.congr_of_eventuallyEq (Filter.Eventually.of_forall fun l' => ?_)).congr_deriv ?_
      · simp [kH]
      · simp [Fin.sum_univ_four, kH, gamH, KH0, KH1, KH2, KH3, hsg, htanh, sg_zero]
        field_simp
        ring
    · refine (hasDerivAt_const l (0 : ℝ)).congr_deriv ?_
      simp [kH, gamH, KH0, KH1, KH2, KH3, Fin.sum_univ_four]
    · refine (hasDerivAt_const l (0 : ℝ)).congr_deriv ?_
      simp [kH, gamH, KH0, KH1, KH2, KH3, Fin.sum_univ_four]

lemma null_gamH : IsNull (hemi a) (gamH η τ) := by
  intro l
  have hc := (hcos (τ l)).ne'
  have han := (hpos (τ l)).ne'
  have hsg := sg_arsinh_tan (hcos (τ l))
  rw [vel_gamH hpos hη hcos hτ]
  refine ⟨fun h0 => ?_, ?_⟩
  · have := congrFun h0 0
    simp [kH, han] at this
  · rw [hemi_quad]
    simp [kH, gamH, hsg]
    field_simp
    ring

include ha in
lemma along_ein_gamH (l : ℝ) :
    along (Ein (hemi a)) (gamH η τ) l
      = -2 * (deriv (hub a) (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2 := by
  have hc := (hcos (τ l)).ne'
  have han := (hpos (τ l)).ne'
  have hsg := sg_arsinh_tan (hcos (τ l))
  rw [ein_hemi_eq_diag ha hpos]
  unfold along
  rw [vel_gamH hpos hη hcos hτ, diagH_quad]
  simp [kH, gamH, hsg, sigE, piE, sg_zero]
  field_simp
  ring

end

/-- Achronality of the null geodesic through the hemisphere centre: `gd(x¹) − η(x⁰)` vanishes on
it and strictly decreases along almost-everywhere timelike future-directed curves (in the conformal
Einstein-static picture `gd(x¹) − π/2` is the polar angle and `η` the conformal time). -/
lemma achronal_hemi {a η τ : ℝ → ℝ} {K : NNReal} (hpos : ∀ t, 0 < a t)
    (hη : ∀ t, HasDerivAt η (1 / a t) t) (hL : LipschitzWith K η)
    (hηI : ∀ t, η t ∈ Set.Ioo (-(π / 2)) (π / 2)) : Achronal (hemi a) (gamH η τ) := by
  rintro c s₁ s₂ hlt ⟨hac, htl⟩ ⟨⟨l₁, e₁⟩, ⟨l₂, e₂⟩⟩
  have hFac : AbsolutelyContinuousOnInterval (fun s => gd (c s 1) - η (c s 0)) s₁ s₂ :=
    (lipschitz_gd.comp_absolutelyContinuousOnInterval (hac 1)).sub
      (hL.comp_absolutelyContinuousOnInterval (hac 0))
  have hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ → deriv (fun s => gd (c s 1) - η (c s 0)) s < 0 := by
    filter_upwards [htl, (hac 0).ae_differentiableAt, (hac 1).ae_differentiableAt]
      with s hs d0 d1 hsI
    have hsU : s ∈ Set.uIcc s₁ s₂ := by rw [Set.uIcc_of_le hlt.le]; exact hsI
    obtain ⟨hv0, hm⟩ := hs hsI
    have D0 := (d0 hsU).hasDerivAt
    have D1 := (d1 hsU).hasDerivAt
    have D2 := (hη (c s 0)).comp s D0
    have D3 := (hasDerivAt_gd (c s 1)).comp s D1
    have hF : HasDerivAt (fun s => gd (c s 1) - η (c s 0))
        (sc (c s 1) * deriv (fun s => c s 1) s - 1 / a (c s 0) * deriv (fun s => c s 0) s) s :=
      D3.sub D2
    rw [hF.deriv]
    have hC : 0 < a (c s 0) := hpos _
    have hS : 0 < sc (c s 1) := sc_pos _
    have s1 := sg_pos (c s 1)
    have s2 := sg_pos (c s 2)
    have s3 := sg_pos (c s 3)
    rw [hemi_quad] at hm
    have hsq : sg (c s 1) = sc (c s 1) ^ 2 := by rw [sc_sq]; rfl
    have hv0' : 0 < deriv (fun s => c s 0) s := hv0
    have hm' : -(deriv (fun s => c s 0) s ^ 2)
        + (a (c s 0) ^ 2 * sg (c s 1) * deriv (fun s => c s 1) s ^ 2
        + a (c s 0) ^ 2 * sg (c s 1) * sg (c s 2) * vel c s 2 ^ 2
        + a (c s 0) ^ 2 * sg (c s 1) * sg (c s 2) * sg (c s 3) * vel c s 3 ^ 2) < 0 := hm
    have p2 : 0 ≤ a (c s 0) ^ 2 * sg (c s 1) * sg (c s 2) * vel c s 2 ^ 2 := by positivity
    have p3 : 0 ≤ a (c s 0) ^ 2 * sg (c s 1) * sg (c s 2) * sg (c s 3) * vel c s 3 ^ 2 := by
      positivity
    have key : a (c s 0) * sc (c s 1) * deriv (fun s => c s 1) s < deriv (fun s => c s 0) s := by
      by_contra hge
      have hge := not_lt.mp hge
      have h2 : deriv (fun s => c s 0) s ^ 2
          ≤ (a (c s 0) * sc (c s 1) * deriv (fun s => c s 1) s) ^ 2 :=
        pow_le_pow_left₀ hv0'.le hge 2
      have e3 : (a (c s 0) * sc (c s 1) * deriv (fun s => c s 1) s) ^ 2
          = a (c s 0) ^ 2 * sg (c s 1) * deriv (fun s => c s 1) s ^ 2 := by rw [hsq]; ring
      rw [e3] at h2
      linarith
    have key2 : sc (c s 1) * deriv (fun s => c s 1) s
        < deriv (fun s => c s 0) s / a (c s 0) := by
      rw [lt_div_iff₀ hC]
      linarith
    have e2 : 1 / a (c s 0) * deriv (fun s => c s 0) s
        = deriv (fun s => c s 0) s / a (c s 0) := by ring
    rw [e2]
    linarith
  have hlt' := ac_lt hlt hFac hneg
  have hend : ∀ l, gd (gamH η τ l 1) - η (gamH η τ l 0) = 0 := by
    intro l
    have e0 : gamH η τ l 0 = τ l := rfl
    have e1' : gamH η τ l 1 = Real.arsinh (Real.tan (η (τ l))) := rfl
    rw [e0, e1', gd_arsinh_tan (hηI (τ l)).1 (hηI (τ l)).2, sub_self]
  have z1 : gd (c s₁ 1) - η (c s₁ 0) = 0 := by
    rw [← e₁]; exact hend l₁
  have z2 : gd (c s₂ 1) - η (c s₂ 0) = 0 := by
    rw [← e₂]; exact hend l₂
  simp only [z1, z2, lt_self_iff_false] at hlt'

/-- A closed FRW chart with `a ≥ m₀ > 0`, `Y = Ḣ − 1/a² > 0` with bounded primitive, and conformal
time `|η| < π/2`, whose Einstein tensor is admitted by `T`, refutes `MC[T, A_true]`. -/
lemma hemi_counter {a η Hf : ℝ → ℝ} {m0 C : ℝ} {K : NNReal} (ha : ContDiff ℝ ∞ a) (hm : 0 < m0)
    (h1 : ∀ t, m0 ≤ a t) (hη : ∀ t, HasDerivAt η (1 / a t) t) (hL : LipschitzWith K η)
    (hηI : ∀ t, η t ∈ Set.Ioo (-(π / 2)) (π / 2))
    (hq0 : ∀ t, 0 < deriv (hub a) t - 1 / a t ^ 2)
    (hH : ∀ t, HasDerivAt Hf (deriv (hub a) t - 1 / a t ^ 2) t) (hB : ∀ t, |Hf t| ≤ C)
    (T : MatterLaw) (hmem : Ein (hemi a) ∈ T (hemi a)) : ¬ MC T A_true := by
  have hpos : ∀ t, 0 < a t := fun t => lt_of_lt_of_le hm (h1 t)
  have hcos : ∀ t, 0 < Real.cos (η t) := fun t => Real.cos_pos_of_mem_Ioo (hηI t)
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau' ha.continuous hm h1
  have hqc : Continuous (fun t => deriv (hub a) t - 1 / a t ^ 2) :=
    ((contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2).continuous.sub
      (continuous_const.div (ha.continuous.pow 2) (fun t => pow_ne_zero 2 (hpos t).ne'))
  have hal : along (Ein (hemi a)) (gamH η τ)
      = fun l => -2 * (deriv (hub a) (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2 :=
    funext fun l => along_ein_gamH ha hpos hη hcos hτ l
  obtain ⟨hint, hneg⟩ := anec_neg_of_profile' ha.continuous hm h1 hqc hq0 hH hB hτ htop hbot
  intro hMC
  have := hMC (hemi a) (Ein (hemi a)) _ (isSpacetime_hemi ha hpos) hmem (fun x i j => rfl) trivial
    (geodesic_gamH ha hpos hη hcos hτ) (null_gamH hpos hη hcos hτ)
    (achronal_hemi hpos hη hL hηI) (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

/-! ### The closed bounce `a = a₀ cosh(c t)` on the hemisphere chart -/

lemma rA_bA (α β : ℝ) {b0 : ℝ} (hb0 : b0 ≠ 0) (c t : ℝ) :
    rA α β (bA b0 c) t =
      (3 * (1 / b0 ^ 2) + 3 * α * ((1 / b0 ^ 2) ^ 2 - (c ^ 2) ^ 2) + 3 * β * (1 / b0 ^ 2) ^ 2)
          * (1 - Th c t ^ 2) ^ 2
      + (3 * (1 / b0 ^ 2 + c ^ 2) + 6 * α * c ^ 2 * (c ^ 2 - 1 / b0 ^ 2)
          + 6 * β * (1 / b0 ^ 2) * c ^ 2) * (Th c t ^ 2 * (1 - Th c t ^ 2))
      + (3 * c ^ 2 + 3 * β * (c ^ 2) ^ 2) * (Th c t ^ 2) ^ 2 := by
  simp only [rA, piE, h1A1, hub_bA hb0, d1_aP, d2_aP, u_bA hb0]
  ring

section
variable {b0 c : ℝ} (hb0 : 0 < b0) (hc : 0 < c) (hbc : 1 < c ^ 2 * b0 ^ 2)
include hb0 hc hbc

/-- The conformal time of the bounce stays in `(−π/2, π/2)` (conformal height `π/(a₀c) < π`). -/
lemma fA_mem (t : ℝ) : fA b0 c t ∈ Set.Ioo (-(π / 2)) (π / 2) := by
  have hd := cb_ge hb0 hc hbc
  have hd0 : 0 < c * b0 := mul_pos hc hb0
  have ha1 := Real.arctan_lt_pi_div_two (Real.sinh (c * t))
  have ha2 := Real.neg_pi_div_two_lt_arctan (Real.sinh (c * t))
  have e : fA b0 c t = Real.arctan (Real.sinh (c * t)) / (c * b0) := by
    unfold fA
    rw [div_div]
  rw [e]
  constructor
  · rcases le_or_gt 0 (Real.arctan (Real.sinh (c * t))) with h | h
    · have : 0 ≤ Real.arctan (Real.sinh (c * t)) / (c * b0) := div_nonneg h hd0.le
      linarith [Real.pi_pos]
    · have h2 : -Real.arctan (Real.sinh (c * t)) / (c * b0) ≤ -Real.arctan (Real.sinh (c * t)) :=
        div_le_self (by linarith) hd
      have e2 : -Real.arctan (Real.sinh (c * t)) / (c * b0)
          = -(Real.arctan (Real.sinh (c * t)) / (c * b0)) := by ring
      linarith
  · rcases le_or_gt (Real.arctan (Real.sinh (c * t))) 0 with h | h
    · have : Real.arctan (Real.sinh (c * t)) / (c * b0) ≤ 0 :=
        div_nonpos_of_nonpos_of_nonneg h hd0.le
      linarith [Real.pi_pos]
    · have h2 : Real.arctan (Real.sinh (c * t)) / (c * b0) ≤ Real.arctan (Real.sinh (c * t)) :=
        div_le_self h.le hd
      linarith

/-- Closed cosh family: membership data give a counterexample. -/
lemma hemi_family (T : MatterLaw) (hmem : Ein (hemi (bA b0 c)) ∈ T (hemi (bA b0 c))) :
    ¬ MC T A_true := by
  have hk := ck_pos hb0 hc hbc
  refine hemi_counter (Hf := fun t => (c - 1 / (b0 ^ 2 * c)) * Th c t)
    (C := |c - 1 / (b0 ^ 2 * c)|) (bA_contDiff b0 c) hb0 (bA_ge hb0 c)
    (hasDerivAt_fA hb0 hc) (lipschitz_fA hb0 hc) (fA_mem hb0 hc hbc) (fun t => ?_)
    (fun t => ?_) (fun t => ?_) T hmem
  · rw [Y_bA hb0 hc hbc]
    exact mul_pos hk (by linarith [Th_sq_lt c t])
  · rw [Y_bA hb0 hc hbc]
    refine ((hasDerivAt_Th c t).const_mul (c - 1 / (b0 ^ 2 * c))).congr_deriv ?_
    field_simp
  · rw [abs_mul]
    have := Th_abs c t
    exact mul_le_of_le_one_right (abs_nonneg _) this

omit hc hbc in
lemma hemi_N_nonneg {α β : ℝ}
    (n0 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 - 1))
    (n1 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (β - α) - 1)) (t : ℝ) :
    0 ≤ rA (-α) (-β) (bA b0 c) t - qA (-α) (-β) (bA b0 c) t := by
  have h := NA_bA (-α) (-β) hb0.ne' c t
  have e : rA (-α) (-β) (bA b0 c) t - qA (-α) (-β) (bA b0 c) t = (1 - Th c t ^ 2) *
      ((1 - Th c t ^ 2)
          * (2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 - 1))
        + Th c t ^ 2 * (2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (β - α) - 1))) := by
    rw [h]
    ring
  rw [e]
  have hx := Th_sq_lt c t
  have hx0 := sq_nonneg (Th c t)
  exact mul_nonneg (by linarith) (add_nonneg (mul_nonneg (by linarith) n0) (mul_nonneg hx0 n1))

lemma hemi_family_nec {α β : ℝ}
    (n0 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 - 1))
    (n1 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (β - α) - 1)) :
    ¬ MC (T_anom α β) A_true := by
  have hpos : ∀ t, 0 < bA b0 c t := fun t => lt_of_lt_of_le hb0 (bA_ge hb0 c t)
  exact hemi_family hb0 hc hbc _ (ein_hemi_mem_anom (bA_contDiff b0 c) hpos
    (confFlat_hemi (bA_contDiff b0 c) hpos (hasDerivAt_fA hb0 hc)
      (fun t => Real.cos_pos_of_mem_Ioo (fA_mem hb0 hc hbc t))) (hemi_N_nonneg hb0 n0 n1))

lemma hemi_family_wec {α β : ℝ}
    (n0 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 - 1))
    (n1 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (β - α) - 1))
    (p0 : 0 ≤ 3 * (1 / b0 ^ 2 - (1 / b0 ^ 2) ^ 2 * (α + β) + α * (c ^ 2) ^ 2))
    (p1 : 0 ≤ 3 * (1 / b0 ^ 2 + c ^ 2 - 2 * (1 / b0 ^ 2) * c ^ 2 * (β - α) - 2 * α * (c ^ 2) ^ 2))
    (p2 : 0 ≤ 3 * c ^ 2 * (1 - β * c ^ 2)) :
    ¬ MC (T_anomW α β) A_true := by
  have hpos : ∀ t, 0 < bA b0 c t := fun t => lt_of_lt_of_le hb0 (bA_ge hb0 c t)
  refine hemi_family hb0 hc hbc _ (ein_hemi_mem_anomW (bA_contDiff b0 c) hpos
    (confFlat_hemi (bA_contDiff b0 c) hpos (hasDerivAt_fA hb0 hc)
      (fun t => Real.cos_pos_of_mem_Ioo (fA_mem hb0 hc hbc t))) (hemi_N_nonneg hb0 n0 n1)
    (fun t => ?_))
  have h := rA_bA (-α) (-β) hb0.ne' c t
  have e : rA (-α) (-β) (bA b0 c) t =
      3 * (1 / b0 ^ 2 - (1 / b0 ^ 2) ^ 2 * (α + β) + α * (c ^ 2) ^ 2) * (1 - Th c t ^ 2) ^ 2
      + 3 * (1 / b0 ^ 2 + c ^ 2 - 2 * (1 / b0 ^ 2) * c ^ 2 * (β - α) - 2 * α * (c ^ 2) ^ 2)
          * (Th c t ^ 2 * (1 - Th c t ^ 2))
      + 3 * c ^ 2 * (1 - β * c ^ 2) * (Th c t ^ 2) ^ 2 := by
    rw [h]
    ring
  rw [e]
  have hx := Th_sq_lt c t
  have hx0 := sq_nonneg (Th c t)
  exact add_nonneg (add_nonneg (mul_nonneg p0 (sq_nonneg _))
    (mul_nonneg p1 (mul_nonneg hx0 (by linarith)))) (mul_nonneg p2 (sq_nonneg _))

end

/-- Null-energy law on the region `α < β`, `0 < β + 5α` (closed bounces with `c² = 2/a₀²`); it
contains `α = 0`, `β > 0` and the half-line `β = −9α`, `α < 0`. -/
lemma clause_H3 (α β : ℝ) (h1 : α < β) (h2 : 0 < β + 5 * α) : ¬ MC (T_anom α β) A_true := by
  have hv : 0 < β - α := by linarith
  set k := 1 / (2 * (β + 5 * α)) + 1 / (4 * (β - α)) with hkdef
  have hk0 : 0 < k := by positivity
  have hk1 : 1 ≤ 2 * k * (β + 5 * α) := by
    have e : 2 * k * (β + 5 * α) = 1 + (β + 5 * α) / (2 * (β - α)) := by
      rw [hkdef]; field_simp; ring
    have : 0 < (β + 5 * α) / (2 * (β - α)) := by positivity
    linarith
  have hk2 : 1 ≤ 4 * k * (β - α) := by
    have e : 4 * k * (β - α) = 2 * (β - α) / (β + 5 * α) + 1 := by
      rw [hkdef]; field_simp; ring
    have : 0 < 2 * (β - α) / (β + 5 * α) := by positivity
    linarith
  have hb0 : 0 < Real.sqrt (1 / k) := Real.sqrt_pos.mpr (by positivity)
  have hc : 0 < Real.sqrt (2 * k) := Real.sqrt_pos.mpr (by positivity)
  have e1 : Real.sqrt (1 / k) ^ 2 = 1 / k := Real.sq_sqrt (by positivity)
  have e2 : Real.sqrt (2 * k) ^ 2 = 2 * k := Real.sq_sqrt (by positivity)
  have e3 : 1 / (1 / k) = k := by field_simp
  refine hemi_family_nec hb0 hc ?_ ?_ ?_
  · rw [e1, e2]
    have : 2 * k * (1 / k) = 2 := by field_simp
    linarith
  all_goals rw [e1, e2, e3]
  · have e : 2 * (2 * k - k) * (2 * k * (α + β) + 4 * α * (2 * k) - 1)
        = 2 * k * (2 * k * (β + 5 * α) - 1) := by ring
    rw [e]
    exact mul_nonneg (by positivity) (by linarith)
  · have e : 2 * (2 * k - k) * (2 * (2 * k) * (β - α) - 1) = 2 * k * (4 * k * (β - α) - 1) := by
      ring
    rw [e]
    exact mul_nonneg (by positivity) (by linarith)

/-- Weak-energy law, `α ≥ 0`, `β ≥ 2α`, `β > 0` (closed bounce `a₀² = 2β`, `c² = 1/β`). -/
lemma clause_HW1 (α β : ℝ) (hα : 0 ≤ α) (h2 : 2 * α ≤ β) (hβ : 0 < β) :
    ¬ MC (T_anomW α β) A_true := by
  have hb0 : 0 < Real.sqrt (2 * β) := Real.sqrt_pos.mpr (by positivity)
  have hc : 0 < Real.sqrt (1 / β) := Real.sqrt_pos.mpr (by positivity)
  have e1 : Real.sqrt (2 * β) ^ 2 = 2 * β := Real.sq_sqrt (by positivity)
  have e2 : Real.sqrt (1 / β) ^ 2 = 1 / β := Real.sq_sqrt (by positivity)
  have hβne : β ≠ 0 := hβ.ne'
  refine hemi_family_wec hb0 hc ?_ ?_ ?_ ?_ ?_ ?_
  · rw [e1, e2]
    have : 1 / β * (2 * β) = 2 := by field_simp
    linarith
  all_goals simp only [e1, e2]
  · have key : 0 ≤ 5 * α / β ^ 2 := by positivity
    convert key using 1
    field_simp
    ring
  · have key : 0 ≤ (β - 2 * α) / β ^ 2 := div_nonneg (by linarith) (by positivity)
    convert key using 1
    field_simp
    ring
  · have key : 0 ≤ 3 * (β + 3 * α) / (4 * β ^ 2) := by positivity
    convert key using 1
    field_simp
    ring
  · have key : 0 ≤ 3 * (β - 2 * α) / (2 * β ^ 2) :=
      div_nonneg (mul_nonneg (by norm_num) (by linarith)) (by positivity)
    convert key using 1
    field_simp
    ring
  · have key : (0 : ℝ) ≤ 0 := le_refl 0
    convert key using 1
    field_simp
    ring

/-- Weak-energy law, `α < 0`, `β > 6|α|` (closed bounce with `c² = 2/(3β + 6α)`,
`1/a₀² = (3β − 2α)/(2(β + α)(3β + 6α))`). -/
lemma clause_HW2 (α β : ℝ) (hα : α < 0) (h6 : -6 * α < β) : ¬ MC (T_anomW α β) A_true := by
  have hD1 : 0 < β + α := by linarith
  have hD2 : 0 < β + 2 * α := by linarith
  have hD1n : β + α ≠ 0 := hD1.ne'
  have hD2n : β + 2 * α ≠ 0 := hD2.ne'
  have h6' : 0 < β + 6 * α := by linarith
  have hN : 0 < 3 * β - 2 * α := by linarith
  set kk := (3 * β - 2 * α) / (2 * (β + α) * (3 * (β + 2 * α))) with hkk
  set cc := 2 / (3 * (β + 2 * α)) with hcc
  have hk0 : 0 < kk := by positivity
  have hc0 : 0 < cc := by positivity
  have hCK : cc - kk = (β + 6 * α) / (2 * (β + α) * (3 * (β + 2 * α))) := by
    rw [hkk, hcc]; field_simp; ring
  have hCKpos : 0 < cc - kk := by rw [hCK]; positivity
  have E0 : 2 * kk * (α + β) + 4 * α * cc - 1 = 0 := by
    rw [hkk, hcc]; field_simp; ring
  have E1 : 2 * cc * (β - α) - 1 = (β - 10 * α) / (3 * (β + 2 * α)) := by
    rw [hcc]; field_simp; ring
  have P0 : 3 * (kk - kk ^ 2 * (α + β) + α * cc ^ 2)
      = 3 * (9 * β - 2 * α) * (β + 6 * α) / (4 * (β + α) * (3 * (β + 2 * α)) ^ 2) := by
    rw [hkk, hcc]; field_simp; ring
  have P1 : 3 * (kk + cc - 2 * kk * cc * (β - α) - 2 * α * cc ^ 2)
      = 3 * (9 * β - 2 * α) * (β + 6 * α) / (2 * (β + α) * (3 * (β + 2 * α)) ^ 2) := by
    rw [hkk, hcc]; field_simp; ring
  have P2 : 3 * cc * (1 - β * cc) = 6 * (β + 6 * α) / (3 * (β + 2 * α)) ^ 2 := by
    rw [hcc]; field_simp; ring
  have h9 : 0 < 9 * β - 2 * α := by linarith
  have h10 : 0 < β - 10 * α := by linarith
  have hb0 : 0 < Real.sqrt (1 / kk) := Real.sqrt_pos.mpr (by positivity)
  have hc : 0 < Real.sqrt cc := Real.sqrt_pos.mpr hc0
  have e1 : Real.sqrt (1 / kk) ^ 2 = 1 / kk := Real.sq_sqrt (by positivity)
  have e2 : Real.sqrt cc ^ 2 = cc := Real.sq_sqrt hc0.le
  have e3 : 1 / (1 / kk) = kk := by field_simp
  refine hemi_family_wec hb0 hc ?_ ?_ ?_ ?_ ?_ ?_
  · rw [e1, e2]
    have e : cc * (1 / kk) = cc / kk := by ring
    rw [e, lt_div_iff₀ hk0]
    linarith
  all_goals simp only [e1, e2, e3]
  · rw [E0]; simp
  · rw [E1]
    exact mul_nonneg (by linarith) (by positivity)
  · rw [P0]; positivity
  · rw [P1]; positivity
  · rw [P2]; positivity

/-- `T_anom 0 0 g ⊆ T_clNEC g`, hence `MC[T_anom 0 0, A_true]`. -/
lemma MC_anom_zero : MC (T_anom 0 0) A_true := by
  intro g S Γ hg hS hE hA hgeo hnull hach hint
  obtain ⟨_, _, Scl, hScl, hEq⟩ := hS
  have hSS : S = Scl := by
    funext x i j
    rw [hEq x i j]
    simp [TQ]
  rw [hSS] at hE hint ⊢
  exact MC_clNEC g Scl Γ hg hScl hE hA hgeo hnull hach hint

lemma anomW_subset (α β : ℝ) (g : Metric) : T_anomW α β g ⊆ T_anom α β g := by
  rintro S ⟨hc, hS, Scl, ⟨hScl, hW⟩, hEq⟩
  exact ⟨hc, hS, Scl, ⟨hScl, fun x v hv => hW x v hv.le⟩, hEq⟩

lemma MC_anomW_zero : MC (T_anomW 0 0) A_true := by
  intro g S Γ hg hS hE hA hgeo hnull hach hint
  exact MC_anom_zero g S Γ hg (anomW_subset 0 0 g hS) hE hA hgeo hnull hach hint

/-- **Rung M2 of the Master Conjecture: complete classification under the null-energy law, and
the weak-energy law.**
(I) `MC[T_anom α β, A_true]` is true if and only if `α = 0` and `β = 0`: for every other pair of
anomaly coefficients the conformal-anomaly model whose classical part obeys the null energy
condition admits an on-shell spacetime of the chart with a complete achronal null geodesic of
negative ANEC integral.
(W) `MC[T_anomW α β, A_true]` (classical part obeying the weak energy condition) is false whenever
`α > 0`, or `α = 0` and `β ≠ 0`, or `α < 0` and (`β < 0` or `β > −6α`).
(W0) `MC[T_anomW 0 0, A_true]` is true.
The statement leaves `MC[T_anomW α β, A_true]` undecided exactly on `α < 0`, `0 ≤ β ≤ −6α`. -/
theorem m2_iff :
    (∀ α β : ℝ, MC (T_anom α β) A_true ↔ (α = 0 ∧ β = 0)) ∧
    (∀ α β : ℝ, (0 < α ∨ (α = 0 ∧ β ≠ 0) ∨ (α < 0 ∧ (β < 0 ∨ -6 * α < β))) →
      ¬ MC (T_anomW α β) A_true) ∧
    MC (T_anomW 0 0) A_true := by
  refine ⟨fun α β => ⟨fun hMC => ?_, ?_⟩, ?_, MC_anomW_zero⟩
  · by_contra hne
    rcases lt_trichotomy α 0 with hα | hα | hα
    · by_cases hd : β + 9 * α = 0
      · exact clause_H3 α β (by linarith) (by linarith) hMC
      · exact clause_N1 α β hα.ne hd hMC
    · subst hα
      rcases lt_trichotomy β 0 with hβ | hβ | hβ
      · exact clause_A3 0 β hβ (by linarith) hMC
      · exact hne ⟨rfl, hβ⟩
      · exact clause_H3 0 β hβ (by linarith) hMC
    · by_cases hd : β + 9 * α = 0
      · exact clause_A3 α β (by linarith) (by linarith) hMC
      · exact clause_N1 α β hα.ne' hd hMC
  · rintro ⟨rfl, rfl⟩
    exact MC_anom_zero
  · rintro α β (hα | ⟨rfl, hβ⟩ | ⟨hα, hβ | hβ⟩)
    · rcases le_or_gt β (9 / 2 * α) with h | h
      · rcases lt_trichotomy β (-9 * α) with h' | h' | h'
        · exact clause_W2 α β hα h'
        · rw [h']
          exact clause_A2 α hα
        · exact clause_W1 α β hα h' h
      · exact clause_HW1 α β hα.le (by linarith) (by linarith)
    · rcases lt_or_gt_of_ne hβ with h | h
      · exact clause_A1 β h
      · exact clause_HW1 0 β le_rfl (by linarith) h
    · exact clause_W3 α β hα hβ
    · exact clause_HW2 α β hα hβ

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

lemma deriv_Ep : deriv Ep = fun w => 2 * Ep w := funext fun w => (hasDerivAt_Ep w).deriv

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

lemma horo_apply (a : ℝ → ℝ) (y : Pt) (i j : Fin 4) :
    horo a y i j = gH0 a i j (y 0) * gO1 i j (y 1) * 1 * 1 :=
  congrFun (horo_eq a i j) y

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

lemma nec_diagO {ρ p a : ℝ → ℝ} (h1 : ∀ t, 0 ≤ ρ t + p t) : NEC (horo a) (diagO ρ p a) := by
  intro x v hv
  rw [horo_quad] at hv
  rw [diagO_quad]
  have hs := horo_space_nonneg a x v
  have e : v 0 ^ 2 = a (x 0) ^ 2 * v 1 ^ 2 + a (x 0) ^ 2 * Ep (x 1) * v 2 ^ 2
        + a (x 0) ^ 2 * Ep (x 1) * v 3 ^ 2 := by linarith
  rw [e, ← add_mul]
  exact mul_nonneg (h1 _) hs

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

/-- An open FRW chart with `a ≥ m₀ > 0`, `Ḣ + 1/a² > 0` with bounded primitive and globally
Lipschitz conformal time, whose Einstein tensor is admitted by `T`, refutes `MC[T, A_true]`. -/
lemma horo_counter {a η Hf : ℝ → ℝ} {m0 C : ℝ} {K : NNReal} (ha : ContDiff ℝ ∞ a) (hm : 0 < m0)
    (h1 : ∀ t, m0 ≤ a t) (hη : ∀ t, HasDerivAt η (1 / a t) t) (hL : LipschitzWith K η)
    (hq0 : ∀ t, 0 < deriv (hub a) t + 1 / a t ^ 2)
    (hH : ∀ t, HasDerivAt Hf (deriv (hub a) t + 1 / a t ^ 2) t) (hB : ∀ t, |Hf t| ≤ C)
    (T : MatterLaw) (hmem : Ein (horo a) ∈ T (horo a)) : ¬ MC T A_true := by
  have hpos : ∀ t, 0 < a t := fun t => lt_of_lt_of_le hm (h1 t)
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau' ha.continuous hm h1
  have hξ : ∀ l, HasDerivAt (fun l => η (τ l)) (1 / a (τ l) ^ 2) l :=
    fun l => ((hη (τ l)).comp l (hτ l)).congr_deriv (by
      have := (hpos (τ l)).ne'
      field_simp)
  have hqc : Continuous (fun t => deriv (hub a) t + 1 / a t ^ 2) :=
    ((contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2).continuous.add
      (continuous_const.div (ha.continuous.pow 2) (fun t => pow_ne_zero 2 (hpos t).ne'))
  have hal : along (Ein (horo a)) (fun l => ![τ l, η (τ l), 0, 0])
      = fun l => -2 * (deriv (hub a) (τ l) + 1 / a (τ l) ^ 2) / a (τ l) ^ 2 :=
    funext fun l => along_ein_curveO ha hpos hτ hξ l
  obtain ⟨hint, hneg⟩ := anec_neg_of_profile' ha.continuous hm h1 hqc hq0 hH hB hτ htop hbot
  intro hMC
  have := hMC (horo a) (Ein (horo a)) _ (isSpacetime_horo ha hpos) hmem (fun x i j => rfl) trivial
    (geodesic_curveO ha hpos hτ hξ) (null_curveO hpos hτ hξ)
    (achronal_horo hpos hη hL (τ := τ) (ξ := fun l => η (τ l)) (fun l => rfl))
    (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

/-! ### The open bounce `a = a₀ cosh(c t)` -/

lemma NO_bA (α β : ℝ) {b0 : ℝ} (hb0 : b0 ≠ 0) (c t : ℝ) :
    rhoO α β (bA b0 c) t + pO α β (bA b0 c) t = (1 - Th c t ^ 2) *
      ((1 - Th c t ^ 2) * (2 * (1 / b0 ^ 2 + c ^ 2)
          * (-2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 - 1))
        + Th c t ^ 2 * (-2 * (1 / b0 ^ 2 + c ^ 2) * (2 * c ^ 2 * (α - β) + 1))) := by
  simp only [rhoO, pO, rhoEO, pEO, h1O, h1O1, h3O, hub_bA hb0, d1_aP, d2_aP, d3_aP, u_bA hb0]
  ring

lemma rhoO_bA (α β : ℝ) {b0 : ℝ} (hb0 : b0 ≠ 0) (c t : ℝ) :
    rhoO α β (bA b0 c) t =
      3 * (-(1 / b0 ^ 2) ^ 2 * (α + β) - 1 / b0 ^ 2 + α * (c ^ 2) ^ 2) * (1 - Th c t ^ 2) ^ 2
      + -3 * (2 * (1 / b0 ^ 2) * c ^ 2 * (α - β) + 1 / b0 ^ 2 + 2 * α * (c ^ 2) ^ 2 - c ^ 2)
          * (Th c t ^ 2 * (1 - Th c t ^ 2))
      + 3 * c ^ 2 * (1 - β * c ^ 2) * (Th c t ^ 2) ^ 2 := by
  simp only [rhoO, rhoEO, h1O1, hub_bA hb0, d1_aP, d2_aP, u_bA hb0]
  ring

section
variable {b0 c : ℝ} (hb0 : 0 < b0) (hc : 0 < c)
include hb0 hc

lemma YO_bA (t : ℝ) : deriv (hub (bA b0 c)) t + 1 / bA b0 c t ^ 2
    = (c ^ 2 + 1 / b0 ^ 2) * (1 - Th c t ^ 2) := by
  rw [hub_bA hb0.ne', d1_aP, u_bA hb0.ne']
  ring

/-- Open cosh family: membership data give a counterexample. -/
lemma horo_family (T : MatterLaw) (hmem : Ein (horo (bA b0 c)) ∈ T (horo (bA b0 c))) :
    ¬ MC T A_true := by
  have hk : 0 < c ^ 2 + 1 / b0 ^ 2 := by positivity
  refine horo_counter (Hf := fun t => (c + 1 / (b0 ^ 2 * c)) * Th c t)
    (C := |c + 1 / (b0 ^ 2 * c)|) (bA_contDiff b0 c) hb0 (bA_ge hb0 c)
    (hasDerivAt_fA hb0 hc) (lipschitz_fA hb0 hc) (fun t => ?_)
    (fun t => ?_) (fun t => ?_) T hmem
  · rw [YO_bA hb0 hc]
    exact mul_pos hk (by linarith [Th_sq_lt c t])
  · rw [YO_bA hb0 hc]
    refine ((hasDerivAt_Th c t).const_mul (c + 1 / (b0 ^ 2 * c))).congr_deriv ?_
    field_simp
  · rw [abs_mul]
    have := Th_abs c t
    exact mul_le_of_le_one_right (abs_nonneg _) this

lemma horo_family_wec {α β : ℝ}
    (n0 : 0 ≤ 2 * (1 / b0 ^ 2 + c ^ 2) * (-2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 - 1))
    (n1 : 0 ≤ -2 * (1 / b0 ^ 2 + c ^ 2) * (2 * c ^ 2 * (α - β) + 1))
    (p0 : 0 ≤ 3 * (-(1 / b0 ^ 2) ^ 2 * (α + β) - 1 / b0 ^ 2 + α * (c ^ 2) ^ 2))
    (p1 : 0 ≤ -3 * (2 * (1 / b0 ^ 2) * c ^ 2 * (α - β) + 1 / b0 ^ 2 + 2 * α * (c ^ 2) ^ 2
      - c ^ 2))
    (p2 : 0 ≤ 3 * c ^ 2 * (1 - β * c ^ 2)) :
    ¬ MC (T_anomW α β) A_true := by
  have hpos : ∀ t, 0 < bA b0 c t := fun t => lt_of_lt_of_le hb0 (bA_ge hb0 c t)
  refine horo_family hb0 hc _ (ein_horo_mem_anomW (bA_contDiff b0 c) hpos
    (confFlat_horo (bA_contDiff b0 c) hpos (hasDerivAt_fA hb0 hc)) (fun t => ?_) (fun t => ?_))
  · rw [NO_bA α β hb0.ne']
    have hx := Th_sq_lt c t
    have hx0 := sq_nonneg (Th c t)
    exact mul_nonneg (by linarith) (add_nonneg (mul_nonneg (by linarith) n0) (mul_nonneg hx0 n1))
  · rw [rhoO_bA α β hb0.ne']
    have hx := Th_sq_lt c t
    have hx0 := sq_nonneg (Th c t)
    exact add_nonneg (add_nonneg (mul_nonneg p0 (sq_nonneg _))
      (mul_nonneg p1 (mul_nonneg hx0 (by linarith)))) (mul_nonneg p2 (sq_nonneg _))

end

/-- Weak-energy law, `α < 0`, `0 ≤ β < |α|` (open bounce with `c² = 1/(β − α)`,
`1/a₀² = 5/(2(−α − β))`). -/
lemma clause_OW (α β : ℝ) (hα : α < 0) (h0 : 0 ≤ β) (h1 : β < -α) :
    ¬ MC (T_anomW α β) A_true := by
  have hA : 0 < -α - β := by linarith
  have hB : 0 < β - α := by linarith
  have hAn : -α - β ≠ 0 := hA.ne'
  have hBn : β - α ≠ 0 := hB.ne'
  set kk := 5 / (2 * (-α - β)) with hkk
  set cc := 1 / (β - α) with hcc
  have hk0 : 0 < kk := by positivity
  have hc0 : 0 < cc := by positivity
  have N0 : 2 * (kk + cc) * (-2 * kk * (α + β) + 4 * α * cc - 1)
      = 4 * β * (-7 * α + 3 * β) / ((-α - β) * (β - α) ^ 2) := by
    rw [hkk, hcc]; field_simp; ring
  have N1 : -2 * (kk + cc) * (2 * cc * (α - β) + 1)
      = (-7 * α + 3 * β) / ((-α - β) * (β - α)) := by
    rw [hkk, hcc]; field_simp; ring
  have P0 : 3 * (-kk ^ 2 * (α + β) - kk + α * cc ^ 2)
      = 3 * (11 * α ^ 2 - 34 * α * β + 15 * β ^ 2) / (4 * (-α - β) * (β - α) ^ 2) := by
    rw [hkk, hcc]; field_simp; ring
  have P1 : -3 * (2 * kk * cc * (α - β) + kk + 2 * α * cc ^ 2 - cc)
      = 3 * (11 * α ^ 2 - 6 * α * β + 3 * β ^ 2) / (2 * (-α - β) * (β - α) ^ 2) := by
    rw [hkk, hcc]; field_simp; ring
  have P2 : 3 * cc * (1 - β * cc) = 3 * (-α) / (β - α) ^ 2 := by
    rw [hcc]; field_simp; ring
  have h7 : 0 < -7 * α + 3 * β := by linarith
  have hq0 : 0 < 11 * α ^ 2 - 34 * α * β + 15 * β ^ 2 := by nlinarith [mul_nonneg h0 hA.le]
  have hq1 : 0 < 11 * α ^ 2 - 6 * α * β + 3 * β ^ 2 := by nlinarith [mul_nonneg h0 hA.le]
  have hb0 : 0 < Real.sqrt (1 / kk) := Real.sqrt_pos.mpr (by positivity)
  have hc : 0 < Real.sqrt cc := Real.sqrt_pos.mpr hc0
  have e1 : Real.sqrt (1 / kk) ^ 2 = 1 / kk := Real.sq_sqrt (by positivity)
  have e2 : Real.sqrt cc ^ 2 = cc := Real.sq_sqrt hc0.le
  have e3 : 1 / (1 / kk) = kk := by field_simp
  refine horo_family_wec hb0 hc ?_ ?_ ?_ ?_ ?_
  all_goals simp only [e1, e2, e3]
  · rw [N0]; positivity
  · rw [N1]; positivity
  · rw [P0]; positivity
  · rw [P1]; positivity
  · rw [P2]
    have : 0 < -α := by linarith
    positivity

/-- **Rung M2 under the weak-energy law, with the open (k = −1) witnesses.**
(W) `MC[T_anomW α β, A_true]` (classical part obeying the weak energy condition) is false whenever
`α > 0`, or `α = 0` and `β ≠ 0`, or `α < 0` and (`β < −α` or `β > −6α`);
(W0) `MC[T_anomW 0 0, A_true]` is true;
(I) for comparison, under the null-energy law `MC[T_anom α β, A_true]` is true if and only if
`α = 0` and `β = 0`.
The statement leaves `MC[T_anomW α β, A_true]` undecided exactly on `α < 0`, `−α ≤ β ≤ −6α`. -/
theorem m2_wec :
    (∀ α β : ℝ, (0 < α ∨ (α = 0 ∧ β ≠ 0) ∨ (α < 0 ∧ (β < -α ∨ -6 * α < β))) →
      ¬ MC (T_anomW α β) A_true) ∧
    MC (T_anomW 0 0) A_true ∧
    (∀ α β : ℝ, MC (T_anom α β) A_true ↔ (α = 0 ∧ β = 0)) := by
  refine ⟨?_, MC_anomW_zero, m2_iff.1⟩
  rintro α β (hα | h0 | ⟨hα, hβ | hβ⟩)
  · exact m2_iff.2.1 α β (Or.inl hα)
  · exact m2_iff.2.1 α β (Or.inr (Or.inl h0))
  · rcases lt_or_ge β 0 with h | h
    · exact m2_iff.2.1 α β (Or.inr (Or.inr ⟨hα, Or.inl h⟩))
    · exact clause_OW α β hα h hβ
  · exact m2_iff.2.1 α β (Or.inr (Or.inr ⟨hα, Or.inr hβ⟩))

/-! ## Stage 2d. Closed FRW with `1/a² = K s (1 + δ s)`, `s = sech²(ct)`: weak-energy witnesses
for `α < 0`, `4|α| < β ≤ 6|α|` (a deformation of the cosh bounce towards de Sitter) -/

lemma contDiff_Th (h : ℝ) : ContDiff ℝ ∞ (Th h) := by
  show ContDiff ℝ ∞ (fun t => Real.sinh (h * t) / Real.cosh (h * t))
  exact (Real.contDiff_sinh.comp (contDiff_const.mul contDiff_id)).div
    (Real.contDiff_cosh.comp (contDiff_const.mul contDiff_id)) (fun t => (Real.cosh_pos _).ne')

/-- `D = 1 + δ sech²(ct)`. -/
def Dd (δ c t : ℝ) : ℝ := 1 + δ * (1 - Th c t ^ 2)

/-- `E = 1/D`. -/
def Ed (δ c t : ℝ) : ℝ := 1 / Dd δ c t

/-- `u = 1/a² = K sech²(ct) (1 + δ sech²(ct))`. -/
def uD (K δ c t : ℝ) : ℝ := K * (1 - Th c t ^ 2) * Dd δ c t

/-- The scale factor `a = u^(-1/2)`. -/
def aD (K δ c : ℝ) : ℝ → ℝ := fun t => Real.exp (-(1 / 2) * Real.log (uD K δ c t))

lemma Dd_ge {δ : ℝ} (hδ : 0 ≤ δ) (c t : ℝ) : 1 ≤ Dd δ c t := by
  unfold Dd
  have := Th_sq_lt c t
  nlinarith [mul_nonneg hδ (by linarith : (0 : ℝ) ≤ 1 - Th c t ^ 2)]

lemma Dd_le {δ : ℝ} (hδ : 0 ≤ δ) (c t : ℝ) : Dd δ c t ≤ 1 + δ := by
  unfold Dd
  nlinarith [mul_nonneg hδ (sq_nonneg (Th c t))]

lemma uD_pos {K δ : ℝ} (hK : 0 < K) (hδ : 0 ≤ δ) (c t : ℝ) : 0 < uD K δ c t := by
  unfold uD
  have h1 := Th_sq_lt c t
  have h2 := Dd_ge hδ c t
  exact mul_pos (mul_pos hK (by linarith)) (by linarith)

lemma hasDerivAt_Dd (δ c t : ℝ) :
    HasDerivAt (Dd δ c) (-2 * δ * c * Th c t * (1 - Th c t ^ 2)) t := by
  have h := ((((hasDerivAt_Th c t).pow 2).const_sub 1).const_mul δ).const_add 1
  exact h.congr_deriv (by ring)

lemma hasDerivAt_Ed {δ : ℝ} (hδ : 0 ≤ δ) (c t : ℝ) :
    HasDerivAt (Ed δ c) (2 * δ * c * Th c t * (1 - Th c t ^ 2) * Ed δ c t ^ 2) t := by
  have hD : Dd δ c t ≠ 0 := (lt_of_lt_of_le one_pos (Dd_ge hδ c t)).ne'
  have h := (hasDerivAt_Dd δ c t).inv hD
  have e : Ed δ c = fun t => (Dd δ c t)⁻¹ := funext fun s => by simp [Ed]
  rw [e]
  refine h.congr_deriv ?_
  simp only [Ed]
  field_simp

lemma hasDerivAt_uD (K δ c t : ℝ) :
    HasDerivAt (uD K δ c)
      (-2 * c * Th c t * (K * (1 - Th c t ^ 2)) * (1 + 2 * δ * (1 - Th c t ^ 2))) t := by
  have hs : HasDerivAt (fun t => 1 - Th c t ^ 2) (-(2 * Th c t * (c * (1 - Th c t ^ 2)))) t := by
    have h := ((hasDerivAt_Th c t).pow 2).const_sub 1
    exact h.congr_deriv (by ring)
  have h := (hs.const_mul K).mul (hasDerivAt_Dd δ c t)
  refine h.congr_deriv ?_
  simp only [Dd]
  ring

lemma aD_contDiff {K δ : ℝ} (hK : 0 < K) (hδ : 0 ≤ δ) (c : ℝ) : ContDiff ℝ ∞ (aD K δ c) := by
  have hT := contDiff_Th c
  have hu : ContDiff ℝ ∞ (uD K δ c) := by
    unfold uD Dd
    fun_prop
  exact Real.contDiff_exp.comp (contDiff_const.mul (hu.log (fun t => (uD_pos hK hδ c t).ne')))

lemma aD_pos (K δ c t : ℝ) : 0 < aD K δ c t := Real.exp_pos _

lemma aD_inv_sq {K δ : ℝ} (hK : 0 < K) (hδ : 0 ≤ δ) (c t : ℝ) :
    1 / aD K δ c t ^ 2 = uD K δ c t := by
  have hu := uD_pos hK hδ c t
  unfold aD
  rw [← Real.exp_nat_mul, one_div, ← Real.exp_neg]
  have e : -(((2 : ℕ) : ℝ) * (-(1 / 2) * Real.log (uD K δ c t))) = Real.log (uD K δ c t) := by
    push_cast
    ring
  rw [e, Real.exp_log hu]

lemma hub_aD {K δ : ℝ} (hK : 0 < K) (hδ : 0 ≤ δ) (c : ℝ) :
    hub (aD K δ c) = fun t => c * Th c t * (2 - Ed δ c t) := by
  funext t
  have hu := uD_pos hK hδ c t
  have hD : Dd δ c t ≠ 0 := (lt_of_lt_of_le one_pos (Dd_ge hδ c t)).ne'
  have hs : (1 : ℝ) - Th c t ^ 2 ≠ 0 := by have := Th_sq_lt c t; linarith
  have hKn : K ≠ 0 := hK.ne'
  have hd := (((hasDerivAt_uD K δ c t).log hu.ne').const_mul (-(1 / 2))).exp
  have he : Real.exp (-(1 / 2) * Real.log (uD K δ c t)) ≠ 0 := (Real.exp_pos _).ne'
  have e1 : hub (aD K δ c) t = -(1 / 2) *
      (-2 * c * Th c t * (K * (1 - Th c t ^ 2)) * (1 + 2 * δ * (1 - Th c t ^ 2))
        / uD K δ c t) := by
    show deriv (aD K δ c) t / Real.exp (-(1 / 2) * Real.log (uD K δ c t)) = _
    rw [show deriv (aD K δ c) t = _ from hd.deriv]
    exact mul_div_cancel_left₀ _ he
  rw [e1]
  simp only [Ed, uD]
  field_simp
  simp only [Dd]
  ring

lemma d1_aD {δ : ℝ} (hδ : 0 ≤ δ) (c : ℝ) :
    deriv (fun t => c * Th c t * (2 - Ed δ c t)) =
      fun t => c ^ 2 * (1 - Th c t ^ 2) * (2 - Ed δ c t - 2 * δ * Th c t ^ 2 * Ed δ c t ^ 2) := by
  funext t
  have hT := hasDerivAt_Th c t
  have hE := hasDerivAt_Ed hδ c t
  have h : HasDerivAt (fun t => c * Th c t * (2 - Ed δ c t))
      (c ^ 2 * (1 - Th c t ^ 2) * (2 - Ed δ c t - 2 * δ * Th c t ^ 2 * Ed δ c t ^ 2)) t :=
    ((hT.const_mul c).mul (hE.const_sub 2)).congr_deriv (by ring)
  exact h.deriv

lemma d2_aD {δ : ℝ} (hδ : 0 ≤ δ) (c : ℝ) :
    deriv (fun t => c ^ 2 * (1 - Th c t ^ 2) * (2 - Ed δ c t - 2 * δ * Th c t ^ 2 * Ed δ c t ^ 2)) =
      fun t => 2 * c ^ 3 * Th c t * (1 - Th c t ^ 2) *
      (4 * δ ^ 2 * Th c t ^ 4 * Ed δ c t ^ 3 - 4 * δ ^ 2 * Th c t ^ 2 * Ed δ c t ^ 3
      + 5 * δ * Th c t ^ 2 * Ed δ c t ^ 2 - 3 * δ * Ed δ c t ^ 2 + Ed δ c t - 2) := by
  funext t
  have hT := hasDerivAt_Th c t
  have hE := hasDerivAt_Ed hδ c t
  have hS : HasDerivAt (fun t => 1 - Th c t ^ 2) (-(2 * Th c t * (c * (1 - Th c t ^ 2)))) t :=
    ((hT.pow 2).const_sub 1).congr_deriv (by ring)
  have h : HasDerivAt (fun t => c ^ 2 * (1 - Th c t ^ 2) * (2 - Ed δ c t - 2 * δ * Th c t ^ 2 * Ed δ c t ^ 2))
      (2 * c ^ 3 * Th c t * (1 - Th c t ^ 2) *
      (4 * δ ^ 2 * Th c t ^ 4 * Ed δ c t ^ 3 - 4 * δ ^ 2 * Th c t ^ 2 * Ed δ c t ^ 3
      + 5 * δ * Th c t ^ 2 * Ed δ c t ^ 2 - 3 * δ * Ed δ c t ^ 2 + Ed δ c t - 2)) t :=
    ((hS.const_mul (c ^ 2)).mul ((hE.const_sub 2).sub
      (((hT.pow 2).const_mul (2 * δ)).mul (hE.pow 2)))).congr_deriv (by
        simp only [Pi.pow_apply, Pi.mul_apply, Pi.sub_apply, Pi.add_apply]; ring)
  exact h.deriv

lemma d3_aD {δ : ℝ} (hδ : 0 ≤ δ) (c : ℝ) :
    deriv (fun t => 2 * c ^ 3 * Th c t * (1 - Th c t ^ 2) *
      (4 * δ ^ 2 * Th c t ^ 4 * Ed δ c t ^ 3 - 4 * δ ^ 2 * Th c t ^ 2 * Ed δ c t ^ 3
      + 5 * δ * Th c t ^ 2 * Ed δ c t ^ 2 - 3 * δ * Ed δ c t ^ 2 + Ed δ c t - 2)) =
      fun t => -2 * c ^ 4 * (1 - Th c t ^ 2) *
      (24 * δ ^ 3 * Th c t ^ 8 * Ed δ c t ^ 4 - 48 * δ ^ 3 * Th c t ^ 6 * Ed δ c t ^ 4 +
        24 * δ ^ 3 * Th c t ^ 4 * Ed δ c t ^ 4 + 48 * δ ^ 2 * Th c t ^ 6 * Ed δ c t ^ 3 -
        72 * δ ^ 2 * Th c t ^ 4 * Ed δ c t ^ 3 + 24 * δ ^ 2 * Th c t ^ 2 * Ed δ c t ^ 3 +
        27 * δ * Th c t ^ 4 * Ed δ c t ^ 2 - 26 * δ * Th c t ^ 2 * Ed δ c t ^ 2 +
        3 * δ * Ed δ c t ^ 2 + 3 * Th c t ^ 2 * Ed δ c t - Ed δ c t - 6 * Th c t ^ 2 + 2) := by
  funext t
  have hT := hasDerivAt_Th c t
  have hE := hasDerivAt_Ed hδ c t
  have hS : HasDerivAt (fun t => 1 - Th c t ^ 2) (-(2 * Th c t * (c * (1 - Th c t ^ 2)))) t :=
    ((hT.pow 2).const_sub 1).congr_deriv (by ring)
  have hP := (((((((hT.pow 4).const_mul (4 * δ ^ 2)).mul (hE.pow 3)).sub
      (((hT.pow 2).const_mul (4 * δ ^ 2)).mul (hE.pow 3))).add
      (((hT.pow 2).const_mul (5 * δ)).mul (hE.pow 2))).sub ((hE.pow 2).const_mul (3 * δ))).add hE).sub_const 2
  have h : HasDerivAt (fun t => 2 * c ^ 3 * Th c t * (1 - Th c t ^ 2) *
      (4 * δ ^ 2 * Th c t ^ 4 * Ed δ c t ^ 3 - 4 * δ ^ 2 * Th c t ^ 2 * Ed δ c t ^ 3
      + 5 * δ * Th c t ^ 2 * Ed δ c t ^ 2 - 3 * δ * Ed δ c t ^ 2 + Ed δ c t - 2))
      (-2 * c ^ 4 * (1 - Th c t ^ 2) *
      (24 * δ ^ 3 * Th c t ^ 8 * Ed δ c t ^ 4 - 48 * δ ^ 3 * Th c t ^ 6 * Ed δ c t ^ 4 +
        24 * δ ^ 3 * Th c t ^ 4 * Ed δ c t ^ 4 + 48 * δ ^ 2 * Th c t ^ 6 * Ed δ c t ^ 3 -
        72 * δ ^ 2 * Th c t ^ 4 * Ed δ c t ^ 3 + 24 * δ ^ 2 * Th c t ^ 2 * Ed δ c t ^ 3 +
        27 * δ * Th c t ^ 4 * Ed δ c t ^ 2 - 26 * δ * Th c t ^ 2 * Ed δ c t ^ 2 +
        3 * δ * Ed δ c t ^ 2 + 3 * Th c t ^ 2 * Ed δ c t - Ed δ c t - 6 * Th c t ^ 2 + 2)) t :=
    (((hT.const_mul (2 * c ^ 3)).mul hS).mul hP).congr_deriv (by
        simp only [Pi.pow_apply, Pi.mul_apply, Pi.sub_apply, Pi.add_apply]; ring)
  exact h.deriv

/-- Numerator polynomials of the classical part on the deformed bounce (`s = sech²`, `C = c²`). -/
def yNp (C K δ s : ℝ) : ℝ := C * (1 - 2 * δ + 5 * δ * s + 2 * δ ^ 2 * s ^ 2) - K * (1 + δ * s) ^ 3

def xNp (C K δ s : ℝ) : ℝ := C * (1 - s) * (1 + 2 * δ * s) ^ 2 + K * s * (1 + δ * s) ^ 3

def NaP (C K δ s : ℝ) : ℝ :=
  C ^ 2 * (-18 * s ^ 5 * δ ^ 4 + 8 * s ^ 4 * δ ^ 4 - 78 * s ^ 4 * δ ^ 3 + 36 * s ^ 3 * δ ^ 3 -
    126 * s ^ 3 * δ ^ 2 + 16 * s ^ 2 * δ ^ 3 + 136 * s ^ 2 * δ ^ 2 - 21 * s ^ 2 * δ -
    34 * s * δ ^ 2 + 13 * s * δ - 3 * s - 2 * δ + 1) + C * (6 * K * s ^ 6 * δ ^ 5 -
    4 * K * s ^ 5 * δ ^ 5 + 27 * K * s ^ 5 * δ ^ 4 - 18 * K * s ^ 4 * δ ^ 4 +
    47 * K * s ^ 4 * δ ^ 3 - 31 * K * s ^ 3 * δ ^ 3 + 39 * K * s ^ 3 * δ ^ 2 -
    25 * K * s ^ 2 * δ ^ 2 + 15 * K * s ^ 2 * δ - 9 * K * s * δ + 2 * K * s - K) +
    K ^ 2 * (s ^ 7 * δ ^ 6 + 6 * s ^ 6 * δ ^ 5 + 15 * s ^ 5 * δ ^ 4 + 20 * s ^ 4 * δ ^ 3 +
    15 * s ^ 3 * δ ^ 2 + 6 * s ^ 2 * δ + s)

def RaP (C K δ s : ℝ) : ℝ :=
  C ^ 2 * (-36 * s ^ 5 * δ ^ 4 + 32 * s ^ 4 * δ ^ 4 - 132 * s ^ 4 * δ ^ 3 + 184 * s ^ 3 * δ ^ 3
    - 89 * s ^ 3 * δ ^ 2 - 64 * s ^ 2 * δ ^ 3 + 120 * s ^ 2 * δ ^ 2 - 20 * s ^ 2 * δ -
    44 * s * δ ^ 2 + 18 * s * δ - 3 * s - 4 * δ + 2) + C * (8 * K * s ^ 6 * δ ^ 5 -
    8 * K * s ^ 5 * δ ^ 5 + 32 * K * s ^ 5 * δ ^ 4 - 32 * K * s ^ 4 * δ ^ 4 +
    50 * K * s ^ 4 * δ ^ 3 - 50 * K * s ^ 3 * δ ^ 3 + 38 * K * s ^ 3 * δ ^ 2 -
    38 * K * s ^ 2 * δ ^ 2 + 14 * K * s ^ 2 * δ - 14 * K * s * δ + 2 * K * s - 2 * K) +
    K ^ 2 * (s ^ 7 * δ ^ 6 + 6 * s ^ 6 * δ ^ 5 + 15 * s ^ 5 * δ ^ 4 + 20 * s ^ 4 * δ ^ 3 +
    15 * s ^ 3 * δ ^ 2 + 6 * s ^ 2 * δ + s)

def GN (δ s : ℝ) : ℝ :=
  320 * s ^ 6 * δ ^ 7 - 296 * s ^ 6 * δ ^ 6 + 56 * s ^ 6 * δ ^ 5 + 6 * s ^ 6 * δ ^ 4 +
    1920 * s ^ 5 * δ ^ 6 - 816 * s ^ 5 * δ ^ 5 - 24 * s ^ 5 * δ ^ 4 - 24 * s ^ 5 * δ ^ 3 +
    4240 * s ^ 4 * δ ^ 5 + 88 * s ^ 4 * δ ^ 4 - 104 * s ^ 4 * δ ^ 3 - 80 * s ^ 4 * δ ^ 2 +
    3920 * s ^ 3 * δ ^ 4 + 1960 * s ^ 3 * δ ^ 3 + 628 * s ^ 3 * δ ^ 2 + 30 * s ^ 3 * δ +
    640 * s ^ 2 * δ ^ 3 + 820 * s ^ 2 * δ ^ 2 + 526 * s ^ 2 * δ + 160 * s ^ 2 - 720 * s * δ ^ 2
    - 372 * s * δ - 126 * s - 240 * δ - 80

def GR (δ s : ℝ) : ℝ :=
  160 * s ^ 6 * δ ^ 7 - 148 * s ^ 6 * δ ^ 6 + 28 * s ^ 6 * δ ^ 5 + 3 * s ^ 6 * δ ^ 4 +
    960 * s ^ 5 * δ ^ 6 - 248 * s ^ 5 * δ ^ 5 - 72 * s ^ 5 * δ ^ 4 - 22 * s ^ 5 * δ ^ 3 +
    1840 * s ^ 4 * δ ^ 5 + 548 * s ^ 4 * δ ^ 4 + 136 * s ^ 4 * δ ^ 3 - 15 * s ^ 4 * δ ^ 2 +
    1040 * s ^ 3 * δ ^ 4 + 720 * s ^ 3 * δ ^ 3 + 336 * s ^ 3 * δ ^ 2 + 70 * s ^ 3 * δ -
    320 * s ^ 2 * δ ^ 3 - 32 * s ^ 2 * δ ^ 2 + 58 * s ^ 2 * δ + 40 * s ^ 2 - 480 * s * δ ^ 2 -
    204 * s * δ - 42 * s - 120 * δ - 40

lemma GN_nonpos {δ s : ℝ} (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 20) (hs0 : 0 ≤ s) (hs1 : s ≤ 1) :
    GN δ s ≤ 0 := by
  have hs2 : s ^ 2 ≤ s := by nlinarith
  have u7_6 : δ ^ 7 * s ^ 6 ≤ (1 / 20) ^ 7 := by
    have h1 : δ ^ 7 ≤ (1 / 20) ^ 7 := pow_le_pow_left₀ hδ0 hδ1 7
    have h2 : s ^ 6 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 6 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 7)]
  have n6_6 : (0 : ℝ) ≤ δ ^ 6 * s ^ 6 := by positivity
  have u6_5 : δ ^ 6 * s ^ 5 ≤ (1 / 20) ^ 6 := by
    have h1 : δ ^ 6 ≤ (1 / 20) ^ 6 := pow_le_pow_left₀ hδ0 hδ1 6
    have h2 : s ^ 5 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 5 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 6)]
  have u5_6 : δ ^ 5 * s ^ 6 ≤ (1 / 20) ^ 5 := by
    have h1 : δ ^ 5 ≤ (1 / 20) ^ 5 := pow_le_pow_left₀ hδ0 hδ1 5
    have h2 : s ^ 6 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 6 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 5)]
  have n5_5 : (0 : ℝ) ≤ δ ^ 5 * s ^ 5 := by positivity
  have u5_4 : δ ^ 5 * s ^ 4 ≤ (1 / 20) ^ 5 := by
    have h1 : δ ^ 5 ≤ (1 / 20) ^ 5 := pow_le_pow_left₀ hδ0 hδ1 5
    have h2 : s ^ 4 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 4 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 5)]
  have u4_6 : δ ^ 4 * s ^ 6 ≤ (1 / 20) ^ 4 := by
    have h1 : δ ^ 4 ≤ (1 / 20) ^ 4 := pow_le_pow_left₀ hδ0 hδ1 4
    have h2 : s ^ 6 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 6 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 4)]
  have n4_5 : (0 : ℝ) ≤ δ ^ 4 * s ^ 5 := by positivity
  have u4_4 : δ ^ 4 * s ^ 4 ≤ (1 / 20) ^ 4 := by
    have h1 : δ ^ 4 ≤ (1 / 20) ^ 4 := pow_le_pow_left₀ hδ0 hδ1 4
    have h2 : s ^ 4 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 4 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 4)]
  have u4_3 : δ ^ 4 * s ^ 3 ≤ (1 / 20) ^ 4 := by
    have h1 : δ ^ 4 ≤ (1 / 20) ^ 4 := pow_le_pow_left₀ hδ0 hδ1 4
    have h2 : s ^ 3 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 3 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 4)]
  have n3_5 : (0 : ℝ) ≤ δ ^ 3 * s ^ 5 := by positivity
  have n3_4 : (0 : ℝ) ≤ δ ^ 3 * s ^ 4 := by positivity
  have u3_3 : δ ^ 3 * s ^ 3 ≤ (1 / 20) ^ 3 := by
    have h1 : δ ^ 3 ≤ (1 / 20) ^ 3 := pow_le_pow_left₀ hδ0 hδ1 3
    have h2 : s ^ 3 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 3 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 3)]
  have u3_2 : δ ^ 3 * s ^ 2 ≤ (1 / 20) ^ 3 := by
    have h1 : δ ^ 3 ≤ (1 / 20) ^ 3 := pow_le_pow_left₀ hδ0 hδ1 3
    have h2 : s ^ 2 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 2 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 3)]
  have n2_4 : (0 : ℝ) ≤ δ ^ 2 * s ^ 4 := by positivity
  have u2_3 : δ ^ 2 * s ^ 3 ≤ (1 / 20) ^ 2 := by
    have h1 : δ ^ 2 ≤ (1 / 20) ^ 2 := pow_le_pow_left₀ hδ0 hδ1 2
    have h2 : s ^ 3 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 3 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 2)]
  have u2_2 : δ ^ 2 * s ^ 2 ≤ (1 / 20) ^ 2 := by
    have h1 : δ ^ 2 ≤ (1 / 20) ^ 2 := pow_le_pow_left₀ hδ0 hδ1 2
    have h2 : s ^ 2 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 2 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 2)]
  have n2_1 : (0 : ℝ) ≤ δ ^ 2 * s ^ 1 := by positivity
  have u1_3 : δ ^ 1 * s ^ 3 ≤ (1 / 20) ^ 1 := by
    have h1 : δ ^ 1 ≤ (1 / 20) ^ 1 := pow_le_pow_left₀ hδ0 hδ1 1
    have h2 : s ^ 3 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 3 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 1)]
  have u1_2 : δ ^ 1 * s ^ 2 ≤ (1 / 20) ^ 1 := by
    have h1 : δ ^ 1 ≤ (1 / 20) ^ 1 := pow_le_pow_left₀ hδ0 hδ1 1
    have h2 : s ^ 2 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 2 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 1)]
  have n1_1 : (0 : ℝ) ≤ δ ^ 1 * s ^ 1 := by positivity
  have n1_0 : (0 : ℝ) ≤ δ ^ 1 * s ^ 0 := by positivity
  unfold GN
  linarith [u7_6, n6_6, u6_5, u5_6, n5_5, u5_4, u4_6, n4_5, u4_4, u4_3, n3_5, n3_4, u3_3, u3_2, n2_4, u2_3, u2_2, n2_1, u1_3, u1_2, n1_1, n1_0]

lemma GR_nonpos {δ s : ℝ} (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 20) (hs0 : 0 ≤ s) (hs1 : s ≤ 1) :
    GR δ s ≤ 0 := by
  have hs2 : s ^ 2 ≤ s := by nlinarith
  have u7_6 : δ ^ 7 * s ^ 6 ≤ (1 / 20) ^ 7 := by
    have h1 : δ ^ 7 ≤ (1 / 20) ^ 7 := pow_le_pow_left₀ hδ0 hδ1 7
    have h2 : s ^ 6 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 6 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 7)]
  have n6_6 : (0 : ℝ) ≤ δ ^ 6 * s ^ 6 := by positivity
  have u6_5 : δ ^ 6 * s ^ 5 ≤ (1 / 20) ^ 6 := by
    have h1 : δ ^ 6 ≤ (1 / 20) ^ 6 := pow_le_pow_left₀ hδ0 hδ1 6
    have h2 : s ^ 5 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 5 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 6)]
  have u5_6 : δ ^ 5 * s ^ 6 ≤ (1 / 20) ^ 5 := by
    have h1 : δ ^ 5 ≤ (1 / 20) ^ 5 := pow_le_pow_left₀ hδ0 hδ1 5
    have h2 : s ^ 6 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 6 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 5)]
  have n5_5 : (0 : ℝ) ≤ δ ^ 5 * s ^ 5 := by positivity
  have u5_4 : δ ^ 5 * s ^ 4 ≤ (1 / 20) ^ 5 := by
    have h1 : δ ^ 5 ≤ (1 / 20) ^ 5 := pow_le_pow_left₀ hδ0 hδ1 5
    have h2 : s ^ 4 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 4 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 5)]
  have u4_6 : δ ^ 4 * s ^ 6 ≤ (1 / 20) ^ 4 := by
    have h1 : δ ^ 4 ≤ (1 / 20) ^ 4 := pow_le_pow_left₀ hδ0 hδ1 4
    have h2 : s ^ 6 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 6 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 4)]
  have n4_5 : (0 : ℝ) ≤ δ ^ 4 * s ^ 5 := by positivity
  have u4_4 : δ ^ 4 * s ^ 4 ≤ (1 / 20) ^ 4 := by
    have h1 : δ ^ 4 ≤ (1 / 20) ^ 4 := pow_le_pow_left₀ hδ0 hδ1 4
    have h2 : s ^ 4 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 4 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 4)]
  have u4_3 : δ ^ 4 * s ^ 3 ≤ (1 / 20) ^ 4 := by
    have h1 : δ ^ 4 ≤ (1 / 20) ^ 4 := pow_le_pow_left₀ hδ0 hδ1 4
    have h2 : s ^ 3 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 3 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 4)]
  have n3_5 : (0 : ℝ) ≤ δ ^ 3 * s ^ 5 := by positivity
  have u3_4 : δ ^ 3 * s ^ 4 ≤ (1 / 20) ^ 3 := by
    have h1 : δ ^ 3 ≤ (1 / 20) ^ 3 := pow_le_pow_left₀ hδ0 hδ1 3
    have h2 : s ^ 4 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 4 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 3)]
  have u3_3 : δ ^ 3 * s ^ 3 ≤ (1 / 20) ^ 3 := by
    have h1 : δ ^ 3 ≤ (1 / 20) ^ 3 := pow_le_pow_left₀ hδ0 hδ1 3
    have h2 : s ^ 3 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 3 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 3)]
  have n3_2 : (0 : ℝ) ≤ δ ^ 3 * s ^ 2 := by positivity
  have n2_4 : (0 : ℝ) ≤ δ ^ 2 * s ^ 4 := by positivity
  have u2_3 : δ ^ 2 * s ^ 3 ≤ (1 / 20) ^ 2 := by
    have h1 : δ ^ 2 ≤ (1 / 20) ^ 2 := pow_le_pow_left₀ hδ0 hδ1 2
    have h2 : s ^ 3 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 3 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 2)]
  have n2_2 : (0 : ℝ) ≤ δ ^ 2 * s ^ 2 := by positivity
  have n2_1 : (0 : ℝ) ≤ δ ^ 2 * s ^ 1 := by positivity
  have u1_3 : δ ^ 1 * s ^ 3 ≤ (1 / 20) ^ 1 := by
    have h1 : δ ^ 1 ≤ (1 / 20) ^ 1 := pow_le_pow_left₀ hδ0 hδ1 1
    have h2 : s ^ 3 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 3 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 1)]
  have u1_2 : δ ^ 1 * s ^ 2 ≤ (1 / 20) ^ 1 := by
    have h1 : δ ^ 1 ≤ (1 / 20) ^ 1 := pow_le_pow_left₀ hδ0 hδ1 1
    have h2 : s ^ 2 ≤ 1 := pow_le_one₀ hs0 hs1
    have h3 : (0 : ℝ) ≤ s ^ 2 := by positivity
    nlinarith [mul_le_mul h1 h2 h3 (by positivity : (0 : ℝ) ≤ (1 / 20) ^ 1)]
  have n1_1 : (0 : ℝ) ≤ δ ^ 1 * s ^ 1 := by positivity
  have n1_0 : (0 : ℝ) ≤ δ ^ 1 * s ^ 0 := by positivity
  unfold GR
  linarith [u7_6, n6_6, u6_5, u5_6, n5_5, u5_4, u4_6, n4_5, u4_4, u4_3, n3_5, u3_4, u3_3, n3_2, n2_4, u2_3, n2_2, n2_1, u1_3, u1_2, n1_1, n1_0]

section
variable {K δ : ℝ} (hK : 0 < K) (hδ : 0 ≤ δ)
include hK hδ

/-- `Ḣ − 1/a²` on the deformed bounce. -/
lemma Y_aD (c t : ℝ) :
    deriv (hub (aD K δ c)) t - 1 / aD K δ c t ^ 2
      = (1 - Th c t ^ 2) * yNp (c ^ 2) K δ (1 - Th c t ^ 2) / Dd δ c t ^ 2 := by
  have hD : Dd δ c t ≠ 0 := (lt_of_lt_of_le one_pos (Dd_ge hδ c t)).ne'
  rw [hub_aD hK hδ, d1_aD hδ, aD_inv_sq hK hδ]
  simp only [uD, Ed, yNp]
  field_simp
  simp only [Dd]
  ring

/-- `ρ + p` of the classical part on the deformed bounce (hemisphere chart, coefficients `α, β`). -/
lemma N_aD (α β c t : ℝ) :
    rA (-α) (-β) (aD K δ c) t - qA (-α) (-β) (aD K δ c) t
      = (1 - Th c t ^ 2) * (-2 * yNp (c ^ 2) K δ (1 - Th c t ^ 2) * Dd δ c t ^ 2
          + 4 * β * yNp (c ^ 2) K δ (1 - Th c t ^ 2) * xNp (c ^ 2) K δ (1 - Th c t ^ 2)
          - 4 * α * NaP (c ^ 2) K δ (1 - Th c t ^ 2)) / Dd δ c t ^ 4 := by
  have hD : Dd δ c t ≠ 0 := (lt_of_lt_of_le one_pos (Dd_ge hδ c t)).ne'
  simp only [rA, qA, piE, sigE, h1A, h1A1, h3A, hub_aD hK hδ, d1_aD hδ, d2_aD hδ, d3_aD hδ,
    aD_inv_sq hK hδ]
  simp only [uD, Ed, yNp, xNp, NaP]
  field_simp
  simp only [Dd]
  ring

/-- Energy density of the classical part on the deformed bounce. -/
lemma rho_aD (α β c t : ℝ) :
    rA (-α) (-β) (aD K δ c) t
      = (3 * xNp (c ^ 2) K δ (1 - Th c t ^ 2) * Dd δ c t ^ 2
          - 3 * β * xNp (c ^ 2) K δ (1 - Th c t ^ 2) ^ 2
          - 3 * α * (1 - Th c t ^ 2) * RaP (c ^ 2) K δ (1 - Th c t ^ 2)) / Dd δ c t ^ 4 := by
  have hD : Dd δ c t ≠ 0 := (lt_of_lt_of_le one_pos (Dd_ge hδ c t)).ne'
  simp only [rA, piE, h1A1, hub_aD hK hδ, d1_aD hδ, d2_aD hδ, aD_inv_sq hK hδ]
  simp only [uD, Ed, xNp, RaP]
  field_simp
  simp only [Dd]
  ring

end

/-- The specialisation `α = −A`, `β = A(4 + 40δ)`, `c² = 1/β`, `K = (1 − 2δ)/β`. -/
lemma witD_Y {A δ : ℝ} (hA : 0 < A) (hδ : 0 ≤ δ) (s : ℝ) :
    yNp (1 / (A * (4 + 40 * δ))) ((1 - 2 * δ) / (A * (4 + 40 * δ))) δ s
      = δ * s * (2 + 6 * δ - δ * s + 6 * δ ^ 2 * s - δ ^ 2 * s ^ 2 + 2 * δ ^ 3 * s ^ 2)
        / (A * (4 + 40 * δ)) := by
  have h1 : A ≠ 0 := hA.ne'
  have h2 : (4 : ℝ) + 40 * δ ≠ 0 := by positivity
  unfold yNp
  field_simp
  ring

lemma witD_N {A δ : ℝ} (hA : 0 < A) (hδ : 0 ≤ δ) (s : ℝ) :
    -2 * yNp (1 / (A * (4 + 40 * δ))) ((1 - 2 * δ) / (A * (4 + 40 * δ))) δ s * (1 + δ * s) ^ 2
      + 4 * (A * (4 + 40 * δ))
          * yNp (1 / (A * (4 + 40 * δ))) ((1 - 2 * δ) / (A * (4 + 40 * δ))) δ s
          * xNp (1 / (A * (4 + 40 * δ))) ((1 - 2 * δ) / (A * (4 + 40 * δ))) δ s
      - 4 * (-A) * NaP (1 / (A * (4 + 40 * δ))) ((1 - 2 * δ) / (A * (4 + 40 * δ))) δ s
    = 2 * δ ^ 2 * s * A * (-GN δ s) / (A * (4 + 40 * δ)) ^ 2 := by
  have h1 : A ≠ 0 := hA.ne'
  have h2 : (4 : ℝ) + 40 * δ ≠ 0 := by positivity
  unfold yNp xNp NaP GN
  field_simp
  ring

lemma witD_R {A δ : ℝ} (hA : 0 < A) (hδ : 0 ≤ δ) (s : ℝ) :
    3 * xNp (1 / (A * (4 + 40 * δ))) ((1 - 2 * δ) / (A * (4 + 40 * δ))) δ s * (1 + δ * s) ^ 2
      - 3 * (A * (4 + 40 * δ))
          * xNp (1 / (A * (4 + 40 * δ))) ((1 - 2 * δ) / (A * (4 + 40 * δ))) δ s ^ 2
      - 3 * (-A) * s * RaP (1 / (A * (4 + 40 * δ))) ((1 - 2 * δ) / (A * (4 + 40 * δ))) δ s
    = 3 * δ ^ 2 * s ^ 2 * A * (-GR δ s) / (A * (4 + 40 * δ)) ^ 2 := by
  have h1 : A ≠ 0 := hA.ne'
  have h2 : (4 : ℝ) + 40 * δ ≠ 0 := by positivity
  unfold xNp RaP GR
  field_simp
  ring

/-- Comparison of the conformal time with the Gudermannian: if `1/a ≤ c sech(ct)` then
`|∫₀ᵗ dt/a| < π/2`. -/
lemma eta_mem_of_le {a : ℝ → ℝ} {c : ℝ} (hac : Continuous a) (hpos : ∀ t, 0 < a t)
    (hle : ∀ t, 1 / a t ≤ c / Real.cosh (c * t)) (t : ℝ) :
    (∫ s in (0:ℝ)..t, 1 / a s) ∈ Set.Ioo (-(π / 2)) (π / 2) := by
  have hηc : Continuous (fun s => 1 / a s) := continuous_const.div hac (fun t => (hpos t).ne')
  have hη : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, 1 / a s) (1 / a t) t :=
    fun t => (hηc.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hG : ∀ t, HasDerivAt (fun t => Real.arctan (Real.sinh (c * t)))
      (c / Real.cosh (c * t)) t := by
    intro t
    have hc' : Real.cosh (c * t) ≠ 0 := (Real.cosh_pos _).ne'
    have h2 := (Real.hasDerivAt_arctan (Real.sinh (c * t))).comp t (hasDerivAt_sinh_mul c t)
    refine h2.congr_deriv ?_
    have e : 1 + Real.sinh (c * t) ^ 2 = Real.cosh (c * t) ^ 2 := by rw [Real.cosh_sq]; ring
    rw [e]
    field_simp
  have hmono : Monotone (fun t => ∫ s in (0:ℝ)..t, 1 / a s) :=
    monotone_of_deriv_nonneg (fun t => (hη t).differentiableAt)
      (fun t => by rw [(hη t).deriv]; exact (div_pos one_pos (hpos t)).le)
  have hd : ∀ t, HasDerivAt
      (fun t => Real.arctan (Real.sinh (c * t)) - ∫ s in (0:ℝ)..t, 1 / a s)
      (c / Real.cosh (c * t) - 1 / a t) t := fun t => (hG t).sub (hη t)
  have hmono2 : Monotone
      (fun t => Real.arctan (Real.sinh (c * t)) - ∫ s in (0:ℝ)..t, 1 / a s) :=
    monotone_of_deriv_nonneg (fun t => (hd t).differentiableAt)
      (fun t => by rw [(hd t).deriv]; linarith [hle t])
  have h0 : (∫ s in (0:ℝ)..(0:ℝ), 1 / a s) = 0 := intervalIntegral.integral_same
  have hG0 : Real.arctan (Real.sinh (c * 0)) = 0 := by simp
  have hpi := Real.pi_pos
  rcases le_total 0 t with ht | ht
  · have m1 : (∫ s in (0:ℝ)..(0:ℝ), 1 / a s) ≤ ∫ s in (0:ℝ)..t, 1 / a s := hmono ht
    have m2 : Real.arctan (Real.sinh (c * 0)) - (∫ s in (0:ℝ)..(0:ℝ), 1 / a s)
        ≤ Real.arctan (Real.sinh (c * t)) - ∫ s in (0:ℝ)..t, 1 / a s := hmono2 ht
    rw [h0] at m1
    rw [h0, hG0] at m2
    have := Real.arctan_lt_pi_div_two (Real.sinh (c * t))
    exact ⟨by linarith, by linarith⟩
  · have m1 : (∫ s in (0:ℝ)..t, 1 / a s) ≤ ∫ s in (0:ℝ)..(0:ℝ), 1 / a s := hmono ht
    have m2 : Real.arctan (Real.sinh (c * t)) - (∫ s in (0:ℝ)..t, 1 / a s)
        ≤ Real.arctan (Real.sinh (c * 0)) - ∫ s in (0:ℝ)..(0:ℝ), 1 / a s := hmono2 ht
    rw [h0] at m1
    rw [h0, hG0] at m2
    have := Real.neg_pi_div_two_lt_arctan (Real.sinh (c * t))
    exact ⟨by linarith, by linarith⟩

/-- A bounded primitive of `Ḣ − 1/a²` on the deformed bounce. -/
def HfD (K δ c : ℝ) (t : ℝ) : ℝ :=
  c * Th c t * (2 - Ed δ c t) - K / c * (Th c t + δ * (Th c t - Th c t ^ 3 / 3))

section
variable {K δ c : ℝ} (hK : 0 < K) (hδ : 0 ≤ δ) (hc : 0 < c)
include hK hδ hc

lemma aD_ge (t : ℝ) : Real.exp (-(1 / 2) * Real.log (K * (1 + δ))) ≤ aD K δ c t := by
  unfold aD
  apply Real.exp_le_exp.mpr
  have hu := uD_pos hK hδ c t
  have hle : uD K δ c t ≤ K * (1 + δ) := by
    unfold uD
    have h1 := Th_sq_lt c t
    have h2 := Dd_le hδ c t
    have h3 := Dd_ge hδ c t
    have h4 : (1 - Th c t ^ 2) ≤ 1 := by nlinarith [sq_nonneg (Th c t)]
    have h5 : K * (1 - Th c t ^ 2) ≤ K := by nlinarith
    have h6 : K * (1 - Th c t ^ 2) * Dd δ c t ≤ K * (1 + δ) :=
      mul_le_mul h5 h2 (by linarith) hK.le
    exact h6
  have := Real.log_le_log hu hle
  linarith

lemma aD_inv_le (hKc : K * (1 + δ) ≤ c ^ 2) (t : ℝ) :
    1 / aD K δ c t ≤ c / Real.cosh (c * t) := by
  have ha := aD_pos K δ c t
  have hch := Real.cosh_pos (c * t)
  by_contra h
  have h := not_le.mp h
  have h2 := pow_lt_pow_left₀ h (by positivity) two_ne_zero
  have e1 : (1 / aD K δ c t) ^ 2 = uD K δ c t := by
    rw [one_div_pow]
    exact aD_inv_sq hK hδ c t
  have e2 : (c / Real.cosh (c * t)) ^ 2 = c ^ 2 * (1 - Th c t ^ 2) := by
    rw [one_sub_Th_sq, div_pow]
    ring
  rw [e1, e2] at h2
  have h1 := Th_sq_lt c t
  have h3 := Dd_le hδ c t
  have h4 : uD K δ c t ≤ K * (1 + δ) * (1 - Th c t ^ 2) := by
    unfold uD
    nlinarith [mul_nonneg hK.le (by linarith : (0 : ℝ) ≤ 1 - Th c t ^ 2)]
  nlinarith [mul_le_mul_of_nonneg_right hKc (by linarith : (0 : ℝ) ≤ 1 - Th c t ^ 2)]

lemma hasDerivAt_HfD (t : ℝ) :
    HasDerivAt (HfD K δ c) (deriv (hub (aD K δ c)) t - 1 / aD K δ c t ^ 2) t := by
  have hT := hasDerivAt_Th c t
  have hE := hasDerivAt_Ed hδ c t
  have h1 : HasDerivAt (fun t => c * Th c t * (2 - Ed δ c t))
      (deriv (fun t => c * Th c t * (2 - Ed δ c t)) t) t :=
    ((hT.const_mul c).mul (hE.const_sub 2)).differentiableAt.hasDerivAt
  have h2 : HasDerivAt (fun t => K / c * (Th c t + δ * (Th c t - Th c t ^ 3 / 3)))
      (K * (1 - Th c t ^ 2) * (1 + δ * (1 - Th c t ^ 2))) t := by
    have h := ((hT.add ((hT.sub ((hT.pow 3).div_const 3)).const_mul δ)).const_mul (K / c))
    refine h.congr_deriv ?_
    have hcn := hc.ne'
    field_simp
    ring
  have h := h1.sub h2
  rw [hub_aD hK hδ, aD_inv_sq hK hδ]
  exact h

lemma HfD_abs (t : ℝ) : |HfD K δ c t| ≤ 2 * c + K / c * (1 + 2 * δ) := by
  have hT' := abs_le.mp (Th_abs c t)
  have hD := Dd_ge hδ c t
  have hDp : 0 < Dd δ c t := by linarith
  have hE0 : 0 < Ed δ c t := by unfold Ed; positivity
  have hE1 : Ed δ c t ≤ 1 := by
    unfold Ed
    rw [div_le_one hDp]
    exact hD
  have hKc : 0 ≤ K / c := by positivity
  have h1 : |c * Th c t * (2 - Ed δ c t)| ≤ 2 * c := by
    rw [abs_mul, abs_mul, abs_of_pos hc, abs_of_pos (by linarith : 0 < 2 - Ed δ c t)]
    have ht := Th_abs c t
    have hn := abs_nonneg (Th c t)
    nlinarith [mul_nonneg hc.le hn, mul_nonneg (mul_nonneg hc.le hn) hE0.le]
  have h3 : Th c t ^ 3 ≤ 1 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hT'.2)
      (by nlinarith [sq_nonneg (Th c t + 1 / 2)] : (0 : ℝ) ≤ Th c t ^ 2 + Th c t + 1)]
  have h4 : -1 ≤ Th c t ^ 3 := by
    nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ Th c t + 1)
      (by nlinarith [sq_nonneg (Th c t - 1 / 2)] : (0 : ℝ) ≤ Th c t ^ 2 - Th c t + 1)]
  have h2 : |K / c * (Th c t + δ * (Th c t - Th c t ^ 3 / 3))| ≤ K / c * (1 + 2 * δ) := by
    rw [abs_mul, abs_of_nonneg hKc]
    apply mul_le_mul_of_nonneg_left _ hKc
    rw [abs_le]
    constructor
    · nlinarith [mul_nonneg hδ (by linarith : (0 : ℝ) ≤ Th c t - Th c t ^ 3 / 3 + 2)]
    · nlinarith [mul_nonneg hδ (by linarith : (0 : ℝ) ≤ 2 - (Th c t - Th c t ^ 3 / 3))]
  have h5 := abs_sub (c * Th c t * (2 - Ed δ c t))
    (K / c * (Th c t + δ * (Th c t - Th c t ^ 3 / 3)))
  unfold HfD
  linarith

/-- Deformed closed family: a weak-energy witness. -/
lemma hemiD_wec {α β : ℝ} (hKc : K * (1 + δ) ≤ c ^ 2)
    (hY : ∀ s : ℝ, 0 < s → s ≤ 1 → 0 < yNp (c ^ 2) K δ s)
    (hN : ∀ s : ℝ, 0 < s → s ≤ 1 → 0 ≤ -2 * yNp (c ^ 2) K δ s * (1 + δ * s) ^ 2
      + 4 * β * yNp (c ^ 2) K δ s * xNp (c ^ 2) K δ s - 4 * α * NaP (c ^ 2) K δ s)
    (hR : ∀ s : ℝ, 0 < s → s ≤ 1 → 0 ≤ 3 * xNp (c ^ 2) K δ s * (1 + δ * s) ^ 2
      - 3 * β * xNp (c ^ 2) K δ s ^ 2 - 3 * α * s * RaP (c ^ 2) K δ s) :
    ¬ MC (T_anomW α β) A_true := by
  have ha := aD_contDiff hK hδ c
  have hpos : ∀ t, 0 < aD K δ c t := aD_pos K δ c
  have hm : 0 < Real.exp (-(1 / 2) * Real.log (K * (1 + δ))) := Real.exp_pos _
  have hs : ∀ t, 0 < 1 - Th c t ^ 2 ∧ 1 - Th c t ^ 2 ≤ 1 :=
    fun t => ⟨by linarith [Th_sq_lt c t], by nlinarith [sq_nonneg (Th c t)]⟩
  have hDp : ∀ t, 0 < Dd δ c t := fun t => lt_of_lt_of_le one_pos (Dd_ge hδ c t)
  have hηc : Continuous (fun s => 1 / aD K δ c s) :=
    continuous_const.div ha.continuous (fun t => (hpos t).ne')
  have hη : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, 1 / aD K δ c s) (1 / aD K δ c t) t :=
    fun t => (hηc.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hηI := eta_mem_of_le ha.continuous hpos (aD_inv_le hK hδ hc hKc)
  have hLip : LipschitzWith ⟨1 / Real.exp (-(1 / 2) * Real.log (K * (1 + δ))), by positivity⟩
      (fun t => ∫ s in (0:ℝ)..t, 1 / aD K δ c s) := by
    refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hη t).differentiableAt) (fun t => ?_)
    rw [(hη t).deriv]
    have h3 : ‖1 / aD K δ c t‖ ≤ 1 / Real.exp (-(1 / 2) * Real.log (K * (1 + δ))) := by
      rw [Real.norm_eq_abs, abs_of_pos (by have := hpos t; positivity)]
      exact one_div_le_one_div_of_le hm (aD_ge hK hδ hc t)
    exact_mod_cast h3
  have hcos : ∀ t, 0 < Real.cos (∫ s in (0:ℝ)..t, 1 / aD K δ c s) :=
    fun t => Real.cos_pos_of_mem_Ioo (hηI t)
  refine hemi_counter (Hf := HfD K δ c) (C := 2 * c + K / c * (1 + 2 * δ)) ha hm
    (aD_ge hK hδ hc) hη hLip hηI (fun t => ?_) (hasDerivAt_HfD hK hδ hc) (HfD_abs hK hδ hc) _
    (ein_hemi_mem_anomW ha hpos (confFlat_hemi ha hpos hη hcos) (fun t => ?_) (fun t => ?_))
  · rw [Y_aD hK hδ]
    exact div_pos (mul_pos (hs t).1 (hY _ (hs t).1 (hs t).2)) (pow_pos (hDp t) 2)
  · rw [N_aD hK hδ]
    refine div_nonneg (mul_nonneg (hs t).1.le ?_) (pow_pos (hDp t) 4).le
    have := hN _ (hs t).1 (hs t).2
    unfold Dd
    exact this
  · rw [rho_aD hK hδ]
    refine div_nonneg ?_ (pow_pos (hDp t) 4).le
    have := hR _ (hs t).1 (hs t).2
    unfold Dd
    exact this

end

/-- Weak-energy law, `α < 0`, `4|α| < β ≤ 6|α|`: closed FRW with
`1/a² = K sech²(ct)(1 + δ sech²(ct))`, `δ = (β − 4|α|)/(40|α|)`, `c² = 1/β`, `K = (1 − 2δ)/β`. -/
lemma clause_HW3 (α β : ℝ) (hα : α < 0) (h4 : -4 * α < β) (h6 : β ≤ -6 * α) :
    ¬ MC (T_anomW α β) A_true := by
  obtain ⟨A, hA, rfl⟩ : ∃ A : ℝ, 0 < A ∧ α = -A := ⟨-α, by linarith, by ring⟩
  obtain ⟨δ, hδ0, hδ1, rfl⟩ : ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1 / 20 ∧ β = A * (4 + 40 * δ) := by
    refine ⟨(β - 4 * A) / (40 * A), div_pos (by linarith) (by linarith), ?_, ?_⟩
    · rw [div_le_iff₀ (by linarith)]
      linarith
    · field_simp
      ring
  have hB : 0 < A * (4 + 40 * δ) := by positivity
  have hc : 0 < Real.sqrt (1 / (A * (4 + 40 * δ))) := Real.sqrt_pos.mpr (by positivity)
  have e2 : Real.sqrt (1 / (A * (4 + 40 * δ))) ^ 2 = 1 / (A * (4 + 40 * δ)) :=
    Real.sq_sqrt (by positivity)
  have hK : 0 < (1 - 2 * δ) / (A * (4 + 40 * δ)) := div_pos (by linarith) hB
  have hds : ∀ s : ℝ, 0 < s → s ≤ 1 → δ * s ≤ 1 / 20 := fun s hs0 hs1 => by nlinarith
  refine hemiD_wec hK hδ0.le hc ?_ ?_ ?_ ?_
  · rw [e2]
    have e : (1 - 2 * δ) / (A * (4 + 40 * δ)) * (1 + δ)
        = (1 - 2 * δ) * (1 + δ) / (A * (4 + 40 * δ)) := by ring
    rw [e]
    gcongr
    nlinarith [sq_nonneg δ]
  · intro s hs0 hs1
    rw [e2, witD_Y hA hδ0.le]
    refine div_pos (mul_pos (mul_pos hδ0 hs0) ?_) hB
    have h1 := hds s hs0 hs1
    have h2 : δ ^ 2 * s ^ 2 ≤ 1 / 400 := by
      have := pow_le_pow_left₀ (mul_nonneg hδ0.le hs0.le) h1 2
      rw [mul_pow] at this
      norm_num at this
      linarith
    have h3 : (0 : ℝ) ≤ 6 * δ ^ 2 * s := by positivity
    have h4' : (0 : ℝ) ≤ 2 * δ ^ 3 * s ^ 2 := by positivity
    linarith
  · intro s hs0 hs1
    rw [e2, witD_N hA hδ0.le]
    have h := GN_nonpos hδ0.le hδ1 hs0.le hs1
    refine div_nonneg (mul_nonneg (by positivity) (by linarith)) (by positivity)
  · intro s hs0 hs1
    rw [e2, witD_R hA hδ0.le]
    have h := GR_nonpos hδ0.le hδ1 hs0.le hs1
    refine div_nonneg (mul_nonneg (by positivity) (by linarith)) (by positivity)

/-- **Rung M2 of the Master Conjecture under the weak-energy law, final form.**
(W) `MC[T_anomW α β, A_true]` (classical part obeying the weak energy condition) is false whenever
`α > 0`, or `α = 0` and `β ≠ 0`, or `α < 0` and (`β < −α` or `β > −4α`);
(W0) `MC[T_anomW 0 0, A_true]` is true;
(I) under the null-energy law `MC[T_anom α β, A_true]` is true if and only if `α = 0` and `β = 0`.
The statement leaves `MC[T_anomW α β, A_true]` undecided exactly on `α < 0`, `−α ≤ β ≤ −4α`. -/
theorem m2_wec_final :
    (∀ α β : ℝ, (0 < α ∨ (α = 0 ∧ β ≠ 0) ∨ (α < 0 ∧ (β < -α ∨ -4 * α < β))) →
      ¬ MC (T_anomW α β) A_true) ∧
    MC (T_anomW 0 0) A_true ∧
    (∀ α β : ℝ, MC (T_anom α β) A_true ↔ (α = 0 ∧ β = 0)) := by
  refine ⟨?_, MC_anomW_zero, m2_iff.1⟩
  rintro α β (hα | h0 | ⟨hα, hβ | hβ⟩)
  · exact m2_wec.1 α β (Or.inl hα)
  · exact m2_wec.1 α β (Or.inr (Or.inl h0))
  · exact m2_wec.1 α β (Or.inr (Or.inr ⟨hα, Or.inl hβ⟩))
  · rcases le_or_gt β (-6 * α) with h | h
    · exact clause_HW3 α β hα hβ h
    · exact m2_wec.1 α β (Or.inr (Or.inr ⟨hα, Or.inr h⟩))

end MasterConjecture
