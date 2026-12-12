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

/-! ### Rung M4+: positive effective gravitational coupling `A_F`, static AdS₃-sliced mirror -/

/-- Schouten tensor `P_ab = (R_ab - (R/6) g_ab) / 2`. -/
def Sch (g : Metric) (x : Pt) (i j : Fin 4) : ℝ := (Ric g x i j - scal g x / 6 * g x i j) / 2

/-- `P_ab = lam g_ab + c w_a w_b` at `x`: the Schouten tensor (equivalently the Ricci tensor) has
an eigenvalue `lam` of multiplicity at least three ("perfect-fluid type"; `c = 0` or `w = 0` at
Einstein points). -/
def SchDeg (g : Metric) (x : Pt) (lam c : ℝ) (w : Fin 4 → ℝ) : Prop :=
  ∀ i j : Fin 4, Sch g x i j = lam * g x i j + c * w i * w j

/-- **Positive effective gravitational coupling `A_F[α, β]`** (definition of the locked project
`anec-effective-coupling`, verbatim): at every point the Schouten tensor is of the form
`lam g + c w ⊗ w`, and `F := 1 - (α/3) R - 4 β lam > 0`. `F` is the coefficient of
`R_ab k^a k^b` in the null-null component of `G_ab - T^Q_ab` (clause (1) of that project's root
theorem); on FRW metrics it is `1 - 2β(H² + k/a²) - (α/3)R`. The predicate does not depend on the
stress tensor. -/
def A_F (α β : ℝ) : Admissibility := fun g _ =>
  ∀ x : Pt, ∃ (lam c : ℝ) (w : Fin 4 → ℝ), SchDeg g x lam c w ∧
    0 < 1 - α / 3 * scal g x - 4 * β * lam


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

/-! ## FEFF2: the closed-form witness, polynomial layer -/

lemma contDiff_Th (c : ℝ) : ContDiff ℝ ∞ (Th c) :=
  (Real.contDiff_sinh.comp (contDiff_const.mul contDiff_id)).div (contDiff_cosh_mul c)
    (fun t => (Real.cosh_pos _).ne')

/-- Chain rule for a polynomial in `T = tanh(ct)`. -/
lemma hasDerivAt_evalTh (p : Polynomial ℝ) (c t : ℝ) :
    HasDerivAt (fun s => p.eval (Th c s))
      ((Polynomial.derivative p).eval (Th c t) * (c * (1 - Th c t ^ 2))) t :=
  HasDerivAt.comp (h₂ := fun x => p.eval x) (h := Th c) t (p.hasDerivAt (Th c t))
    (hasDerivAt_Th c t)

/-- Numerator of the derivative of `n(T)/Q(T)^(k+1)` (up to the factor `c`). -/
def dnum (n Q : Polynomial ℝ) (k : ℕ) : Polynomial ℝ :=
  (1 - Polynomial.X ^ 2) * (Polynomial.derivative n * Q
    - ((k : Polynomial ℝ) + 1) * n * Polynomial.derivative Q)

/-- `d/dt [n(T)/Q(T)^(k+1)] = c dnum(T) / Q(T)^(k+2)`, `T = tanh(ct)`. -/
lemma hasDerivAt_ratTh (n Q : Polynomial ℝ) (k : ℕ) (c t : ℝ) (hQ : Q.eval (Th c t) ≠ 0) :
    HasDerivAt (fun s => n.eval (Th c s) / Q.eval (Th c s) ^ (k + 1))
      (c * (dnum n Q k).eval (Th c t) / Q.eval (Th c t) ^ (k + 2)) t := by
  have hn := hasDerivAt_evalTh n c t
  have hq := hasDerivAt_evalTh Q c t
  have h := hn.div (hq.pow (k + 1)) (pow_ne_zero _ hQ)
  refine h.congr_deriv ?_
  simp only [dnum, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_add,
    Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_natCast,
    Pi.pow_apply, Nat.add_sub_cancel]
  rw [div_eq_div_iff (pow_ne_zero _ (pow_ne_zero _ hQ)) (pow_ne_zero _ hQ)]
  push_cast
  ring


lemma poly_bound (p : Polynomial ℝ) : ∃ M, ∀ T, |T| ≤ 1 → |p.eval T| ≤ M := by
  obtain ⟨M, hM⟩ := (isCompact_Icc (a := (-1 : ℝ)) (b := 1)).exists_bound_of_continuousOn
    (f := fun x => p.eval x) p.continuous.continuousOn
  exact ⟨M, fun T hT => by
    have := hM T ⟨(abs_le.1 hT).1, (abs_le.1 hT).2⟩
    rwa [Real.norm_eq_abs] at this⟩


section
variable {c : ℝ} (hc : 0 < c)
include hc
lemma tendsto_sinh_mul : Tendsto (fun t => Real.sinh (c * t)) atTop atTop :=
  tendsto_atTop_mono' atTop ((eventually_ge_atTop 0).mono fun t ht =>
    Real.self_le_sinh_iff.2 (mul_nonneg hc.le ht)) (tendsto_id.const_mul_atTop hc)

lemma tendsto_cosh_mul : Tendsto (fun t => Real.cosh (c * t)) atTop atTop :=
  tendsto_atTop_mono (fun t => (Real.sinh_lt_cosh _).le) (tendsto_sinh_mul hc)

lemma tendsto_cosh_mul_atBot : Tendsto (fun t => Real.cosh (c * t)) atBot atTop := by
  have h := (tendsto_cosh_mul hc).comp tendsto_neg_atBot_atTop
  refine h.congr fun t => ?_
  simp [mul_neg, Real.cosh_neg]
end

namespace Plo

/-- `q(T)` of profile `Plo` (ratio `10 ≤ β/|α| ≤ 14`). -/
def qP : Polynomial ℝ :=
  1000 - 820 * Polynomial.X ^ 2 + 485 * Polynomial.X ^ 4 - 446 * Polynomial.X ^ 6 + 289 * Polynomial.X ^ 8 - 129 * Polynomial.X ^ 10

def n1P : Polynomial ℝ :=
  Polynomial.X * qP - (1 - Polynomial.X ^ 2) * Polynomial.derivative qP

def n2P : Polynomial ℝ := dnum n1P qP 0
def n3P : Polynomial ℝ := dnum n2P qP 1
def n4P : Polynomial ℝ := dnum n3P qP 2

lemma qP_eval (T : ℝ) : qP.eval T = 1000 - 820 * T ^ 2 + 485 * T ^ 4 - 446 * T ^ 6 + 289 * T ^ 8 - 129 * T ^ 10 := by
  simp [qP]

lemma dqP_eval (T : ℝ) : (Polynomial.derivative qP).eval T = -1640 * T + 1940 * T ^ 3 - 2676 * T ^ 5 + 2312 * T ^ 7 - 1290 * T ^ 9 := by
  simp [qP]
  ring

lemma n1P_eval (T : ℝ) : n1P.eval T = 2640 * T - 4400 * T ^ 3 + 5101 * T ^ 5 - 5434 * T ^ 7 + 3891 * T ^ 9 - 1419 * T ^ 11 := by
  simp [n1P, qP]
  ring

lemma dn1P_eval (T : ℝ) : (Polynomial.derivative n1P).eval T = 2640 - 13200 * T ^ 2 + 25505 * T ^ 4 - 38038 * T ^ 6 + 35019 * T ^ 8 - 15609 * T ^ 10 := by
  simp [n1P, qP]
  ring

lemma n2P_eval (T : ℝ) : n2P.eval T = 2640000 - 13675200 * T ^ 2 + 36307000 * T ^ 4 - 67837060 * T ^ 6 + 91109725 * T ^ 8 - 82696189 * T ^ 10 + 48087416 * T ^ 12 - 19098784 * T ^ 14 + 7349003 * T ^ 16 - 2914245 * T ^ 18 + 911385 * T ^ 20 - 183051 * T ^ 22 := by
  simp only [n2P, dnum, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_add,
    Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_natCast,
    qP_eval, dqP_eval, n1P_eval, dn1P_eval]
  push_cast
  ring

lemma dn2P_eval (T : ℝ) : (Polynomial.derivative n2P).eval T = -27350400 * T + 145228000 * T ^ 3 - 407022360 * T ^ 5 + 728877800 * T ^ 7 - 826961890 * T ^ 9 + 577048992 * T ^ 11 - 267382976 * T ^ 13 + 117584048 * T ^ 15 - 52456410 * T ^ 17 + 18227700 * T ^ 19 - 4027122 * T ^ 21 := by
  have h : n2P = Polynomial.C 2640000 * Polynomial.X ^ 0
      - Polynomial.C 13675200 * Polynomial.X ^ 2
      + Polynomial.C 36307000 * Polynomial.X ^ 4
      - Polynomial.C 67837060 * Polynomial.X ^ 6
      + Polynomial.C 91109725 * Polynomial.X ^ 8
      - Polynomial.C 82696189 * Polynomial.X ^ 10
      + Polynomial.C 48087416 * Polynomial.X ^ 12
      - Polynomial.C 19098784 * Polynomial.X ^ 14
      + Polynomial.C 7349003 * Polynomial.X ^ 16
      - Polynomial.C 2914245 * Polynomial.X ^ 18
      + Polynomial.C 911385 * Polynomial.X ^ 20
      - Polynomial.C 183051 * Polynomial.X ^ 22 := by
    apply Polynomial.funext
    intro T
    rw [n2P_eval]
    simp
  rw [h]
  simp
  ring

lemma n3P_eval (T : ℝ) : n3P.eval T = -18691200000 * T + 131248672000 * T ^ 3 - 465655720000 * T ^ 5 + 1049594494400 * T ^ 7 - 1564811651000 * T ^ 9 + 1513031183520 * T ^ 11 - 874241006410 * T ^ 13 + 190084476182 * T ^ 15 + 143525736374 * T ^ 17 - 169118642204 * T ^ 19 + 82469764800 * T ^ 21 - 16413953398 * T ^ 23 - 3409240296 * T ^ 25 + 3505179342 * T ^ 27 - 1435503744 * T ^ 29 + 364637592 * T ^ 31 - 47227158 * T ^ 33 := by
  simp only [n3P, dnum, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_add,
    Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_natCast,
    qP_eval, dqP_eval, n2P_eval, dn2P_eval]
  push_cast
  ring

lemma dn3P_eval (T : ℝ) : (Polynomial.derivative n3P).eval T = -18691200000 + 393746016000 * T ^ 2 - 2328278600000 * T ^ 4 + 7347161460800 * T ^ 6 - 14083304859000 * T ^ 8 + 16643343018720 * T ^ 10 - 11365133083330 * T ^ 12 + 2851267142730 * T ^ 14 + 2439937518358 * T ^ 16 - 3213254201876 * T ^ 18 + 1731865060800 * T ^ 20 - 377520928154 * T ^ 22 - 85231007400 * T ^ 24 + 94639842234 * T ^ 26 - 41629608576 * T ^ 28 + 11303765352 * T ^ 30 - 1558496214 * T ^ 32 := by
  have h : n3P = -Polynomial.C 18691200000 * Polynomial.X ^ 1
      + Polynomial.C 131248672000 * Polynomial.X ^ 3
      - Polynomial.C 465655720000 * Polynomial.X ^ 5
      + Polynomial.C 1049594494400 * Polynomial.X ^ 7
      - Polynomial.C 1564811651000 * Polynomial.X ^ 9
      + Polynomial.C 1513031183520 * Polynomial.X ^ 11
      - Polynomial.C 874241006410 * Polynomial.X ^ 13
      + Polynomial.C 190084476182 * Polynomial.X ^ 15
      + Polynomial.C 143525736374 * Polynomial.X ^ 17
      - Polynomial.C 169118642204 * Polynomial.X ^ 19
      + Polynomial.C 82469764800 * Polynomial.X ^ 21
      - Polynomial.C 16413953398 * Polynomial.X ^ 23
      - Polynomial.C 3409240296 * Polynomial.X ^ 25
      + Polynomial.C 3505179342 * Polynomial.X ^ 27
      - Polynomial.C 1435503744 * Polynomial.X ^ 29
      + Polynomial.C 364637592 * Polynomial.X ^ 31
      - Polynomial.C 47227158 * Polynomial.X ^ 33 := by
    apply Polynomial.funext
    intro T
    rw [n3P_eval]
    simp
  rw [h]
  simp
  ring

lemma n4P_eval (T : ℝ) : n4P.eval T = -18691200000000 + 335803296000000 * T ^ 2 - 2222801410880000 * T ^ 4 + 8156395953600000 * T ^ 6 - 18611483791648000 * T ^ 8 + 26741946350060000 * T ^ 10 - 21509563908066600 * T ^ 12 + 1324433691349600 * T ^ 14 + 21038356942530230 * T ^ 16 - 31338769717407840 * T ^ 18 + 26729078111180626 * T ^ 20 - 14938368913378304 * T ^ 22 + 4970112434130960 * T ^ 24 - 221535920221744 * T ^ 26 - 833273497451984 * T ^ 28 + 573373803548880 * T ^ 30 - 225758378807830 * T ^ 32 + 63034512017064 * T ^ 34 - 15601332422430 * T ^ 36 + 4181407420032 * T ^ 38 - 1038307639986 * T ^ 40 + 188152997472 * T ^ 42 - 18276910146 * T ^ 44 := by
  simp only [n4P, dnum, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_add,
    Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_natCast,
    qP_eval, dqP_eval, n3P_eval, dn3P_eval]
  push_cast
  ring

def EN (A B T q n1 n2 n3 n4 : ℝ) : ℝ :=
  -A*T ^ 4*q ^ 8/53453440000 - A*T ^ 2*n1 ^ 2*q ^ 4/115600 + A*T ^ 2*n2*q ^ 4/115600 + A*T ^ 2*q ^ 8/26726720000 + A*n1 ^ 2*q ^ 4/115600 + 6*A*n1*n3 + 12*A*n2 ^ 2 - A*n2*q ^ 4/115600 + 2*A*n4 - A*q ^ 8/53453440000 - B*T ^ 4*q ^ 8/53453440000 + B*T ^ 2*n1 ^ 2*q ^ 4/115600 - B*T ^ 2*n2*q ^ 4/115600 + B*T ^ 2*q ^ 8/26726720000 + 4*B*n1 ^ 2*n2 - B*n1 ^ 2*q ^ 4/115600 + B*n2*q ^ 4/115600 - B*q ^ 8/53453440000 - T ^ 2*q ^ 6/231200 - 2*n2*q ^ 2 + q ^ 6/231200

def EF (A B T q n1 n2 : ℝ) : ℝ :=
  A*T ^ 2*q ^ 4/231200 - 4*A*n1 ^ 2 - 2*A*n2 - A*q ^ 4/231200 + B*T ^ 2*q ^ 4/231200 - 2*B*n1 ^ 2 - B*q ^ 4/231200 + q ^ 2

def ER (A B T q n1 n2 n3 : ℝ) : ℝ :=
  -3*A*T ^ 4*q ^ 8/213813760000 - 3*A*T ^ 2*n1 ^ 2*q ^ 4/231200 + 3*A*T ^ 2*q ^ 8/106906880000 - 18*A*n1 ^ 2*n2 + 3*A*n1 ^ 2*q ^ 4/231200 - 6*A*n1*n3 + 3*A*n2 ^ 2 - 3*A*q ^ 8/213813760000 - 3*B*T ^ 4*q ^ 8/213813760000 + 3*B*T ^ 2*n1 ^ 2*q ^ 4/231200 + 3*B*T ^ 2*q ^ 8/106906880000 - 3*B*n1 ^ 4 - 3*B*n1 ^ 2*q ^ 4/231200 - 3*B*q ^ 8/213813760000 - 3*T ^ 2*q ^ 6/462400 + 3*n1 ^ 2*q ^ 2 + 3*q ^ 6/462400

def e0N (x : ℝ) : ℝ :=
  -(275920000000000 / 289) + (2730854400000000 / 289) * x - (11328758192000000 / 289) * x ^ 2 + (29566047157440000 / 289) * x ^ 3 - (52289417558400000 / 289) * x ^ 4 + (64680405533456000 / 289) * x ^ 5 - (57246514485654000 / 289) * x ^ 6 + (34608346363662600 / 289) * x ^ 7 - (4160066420265100 / 289) * x ^ 8 - (28104452060245190 / 289) * x ^ 9 + (54402503515160265 / 289) * x ^ 10 - (275032510352768447 / 1156) * x ^ 11 + (2261754282538442481 / 9248) * x ^ 12 - (29964392548806747 / 136) * x ^ 13 + (829258994556672241 / 4624) * x ^ 14 - (617434925736505201 / 4624) * x ^ 15 + (4243746052039546119 / 46240) * x ^ 16 - (1357324928391310911 / 23120) * x ^ 17 + (8123519177708549771 / 231200) * x ^ 18 - (1138347720774867621 / 57800) * x ^ 19 + (2387073301495212339 / 231200) * x ^ 20 - (58358544127540937 / 11560) * x ^ 21 + (26477873634818313 / 11560) * x ^ 22 - (110651843534575587 / 115600) * x ^ 23 + (5271492218760211 / 14450) * x ^ 24 - (14455548544256163 / 115600) * x ^ 25 + (348224836378185 / 9248) * x ^ 26 - (221108209218783 / 23120) * x ^ 27 + (442528025372739 / 231200) * x ^ 28 - (107169154947 / 400) * x ^ 29 + (4608273662721 / 231200) * x ^ 30

def e1N (x : ℝ) : ℝ :=
  (393180108800000000 / 83521) - (4154633715648000000 / 83521) * x + (2171149898217600000 / 4913) * x ^ 2 - (305544222181417600000 / 83521) * x ^ 3 + (89903150303924160000 / 4913) * x ^ 4 - (4694777175765891448000 / 83521) * x ^ 5 + (9578466798342349972400 / 83521) * x ^ 6 - (13729664396994875047200 / 83521) * x ^ 7 + (14045145665608552383920 / 83521) * x ^ 8 - (9514042179539407507080 / 83521) * x ^ 9 + (4568461480718654461017 / 167042) * x ^ 10 + (16395469544371017355757 / 334084) * x ^ 11 - (121002117618688399512729 / 1336336) * x ^ 12 + (66832073393882954261883 / 668168) * x ^ 13 - (30661937268268119321109 / 334084) * x ^ 14 + (1026347429382426277053989 / 13363360) * x ^ 15 - (25924415117901866478399381 / 427627520) * x ^ 16 + (19491406951799384004328901 / 427627520) * x ^ 17 - (513956355503298057452129 / 15721600) * x ^ 18 + (2993453820910848751115601 / 133633600) * x ^ 19 - (7858967737213109474704673 / 534534400) * x ^ 20 + (4953999555309115055860189 / 534534400) * x ^ 21 - (15029532858417795990605343 / 2672672000) * x ^ 22 + (8792620899525146818121591 / 2672672000) * x ^ 23 - (49651685612083462827408763 / 26726720000) * x ^ 24 + (27072978203026564418774799 / 26726720000) * x ^ 25 - (7120640563257177213576403 / 13363360000) * x ^ 26 + (721147696109810744078811 / 2672672000) * x ^ 27 - (700758161751032366378637 / 5345344000) * x ^ 28 + (1626328761139934745490973 / 26726720000) * x ^ 29 - (358542893584633062388207 / 13363360000) * x ^ 30 + (149110153003493403386733 / 13363360000) * x ^ 31 - (46410570651222784468777 / 10690688000) * x ^ 32 + (16742171595230014556513 / 10690688000) * x ^ 33 - (3464058877176021654459 / 6681680000) * x ^ 34 + (519163843850952522021 / 3340840000) * x ^ 35 - (1105720690040168517567 / 26726720000) * x ^ 36 + (50837328106503379227 / 5345344000) * x ^ 37 - (4837712356608393843 / 2672672000) * x ^ 38 + (3568080306750627717 / 13363360000) * x ^ 39 - (1451094685380552969 / 53453440000) * x ^ 40 + (76686282021340161 / 53453440000) * x ^ 41

def e2N (x : ℝ) : ℝ :=
  (344900000000000000 / 83521) - (3212579925504000000 / 83521) * x + (671860808252160000 / 4913) * x ^ 2 - (19959469737598080000 / 83521) * x ^ 3 - (97578683380704000 / 4913) * x ^ 4 + (108459711536464448000 / 83521) * x ^ 5 - (331506759027403393600 / 83521) * x ^ 6 + (617659638694001352000 / 83521) * x ^ 7 - (823301264496321742520 / 83521) * x ^ 8 + (778334710721875071040 / 83521) * x ^ 9 - (806828738688529493817 / 167042) * x ^ 10 - (822803040321469842621 / 334084) * x ^ 11 + (13160956611544847972945 / 1336336) * x ^ 12 - (9756644461647153093171 / 668168) * x ^ 13 + (5110488001727130484423 / 334084) * x ^ 14 - (164701560326669020485619 / 13363360) * x ^ 15 + (3193259798794316430369771 / 427627520) * x ^ 16 - (1158479940662250781621051 / 427627520) * x ^ 17 - (11958030497743378599761 / 15721600) * x ^ 18 + (358324341627462561490449 / 133633600) * x ^ 19 - (1780066214727722343341761 / 534534400) * x ^ 20 + (337052624977153239223097 / 106906880) * x ^ 21 - (6862462785267466615829343 / 2672672000) * x ^ 22 + (5020703555315256152548151 / 2672672000) * x ^ 23 - (33673755972743876648599163 / 26726720000) * x ^ 24 + (20929798073091751965168399 / 26726720000) * x ^ 25 - (6065685650122653622222003 / 13363360000) * x ^ 26 + (658108527983197331971611 / 2672672000) * x ^ 27 - (669375951892129306833357 / 5345344000) * x ^ 28 + (1595965050641770506313373 / 26726720000) * x ^ 29 - (356517257922115922949007 / 13363360000) * x ^ 30 + (148969515864545018820333 / 13363360000) * x ^ 31 - (46410570651222784468777 / 10690688000) * x ^ 32 + (16742171595230014556513 / 10690688000) * x ^ 33 - (3464058877176021654459 / 6681680000) * x ^ 34 + (519163843850952522021 / 3340840000) * x ^ 35 - (1105720690040168517567 / 26726720000) * x ^ 36 + (50837328106503379227 / 5345344000) * x ^ 37 - (4837712356608393843 / 2672672000) * x ^ 38 + (3568080306750627717 / 13363360000) * x ^ 39 - (1451094685380552969 / 53453440000) * x ^ 40 + (76686282021340161 / 53453440000) * x ^ 41

def pN (x A B : ℝ) : ℝ := e0N x + A * e1N x + B * e2N x

def e0F (x : ℝ) : ℝ :=
  1000000 - 1640000 * x + 1642400 * x ^ 2 - 1687400 * x ^ 3 + 1544665 * x ^ 4 - 1164580 * x ^ 5 + 690806 * x ^ 6 - 382918 * x ^ 7 + 198589 * x ^ 8 - 74562 * x ^ 9 + 16641 * x ^ 10

def e1F (x : ℝ) : ℝ :=
  -(2775920000 / 289) + (5197408000 / 289) * x - (5697254000 / 289) * x ^ 2 + (4115129000 / 289) * x ^ 3 + (7293239170 / 289) * x ^ 4 - (30984478594 / 289) * x ^ 5 + (51958527640 / 289) * x ^ 6 - (103857140907 / 578) * x ^ 7 + (1071545664663 / 9248) * x ^ 8 - (347594548031 / 9248) * x ^ 9 - (195469987109 / 11560) * x ^ 10 + (192424442057 / 5780) * x ^ 11 - (3025275515493 / 115600) * x ^ 12 + (1783493848801 / 115600) * x ^ 13 - (962085918979 / 115600) * x ^ 14 + (18798748391 / 4624) * x ^ 15 - (413393170953 / 231200) * x ^ 16 + (161889922957 / 231200) * x ^ 17 - (27263796927 / 115600) * x ^ 18 + (7325251713 / 115600) * x ^ 19 - (551699073 / 46240) * x ^ 20 + (276922881 / 231200) * x ^ 21

def e2F (x : ℝ) : ℝ :=
  -(1250000000 / 289) + (1321571200 / 289) * x + (1860096000 / 289) * x ^ 2 - (8337175840 / 289) * x ^ 3 + (17425235260 / 289) * x ^ 4 - (24228992618 / 289) * x ^ 5 + (23588338624 / 289) * x ^ 6 - (31476797283 / 578) * x ^ 7 + (157565399255 / 9248) * x ^ 8 + (163770430657 / 9248) * x ^ 9 - (429705018869 / 11560) * x ^ 10 + (213585137657 / 5780) * x ^ 11 - (3025275515493 / 115600) * x ^ 12 + (1783493848801 / 115600) * x ^ 13 - (962085918979 / 115600) * x ^ 14 + (18798748391 / 4624) * x ^ 15 - (413393170953 / 231200) * x ^ 16 + (161889922957 / 231200) * x ^ 17 - (27263796927 / 115600) * x ^ 18 + (7325251713 / 115600) * x ^ 19 - (551699073 / 46240) * x ^ 20 + (276922881 / 231200) * x ^ 21

def pF (x A B : ℝ) : ℝ := e0F x + A * e1F x + B * e2F x

def e0R (x : ℝ) : ℝ :=
  (1875000000000000 / 289) - (5057356800000000 / 289) * x + (3540421152000000 / 289) * x ^ 2 + (10661902111680000 / 289) * x ^ 3 - (44988562222680000 / 289) * x ^ 4 + (99211458385152000 / 289) * x ^ 5 - (9395460504768000 / 17) * x ^ 6 + (205909636413860400 / 289) * x ^ 7 - (221274775631548575 / 289) * x ^ 8 + (198665774952775065 / 289) * x ^ 9 - (286922416125886215 / 578) * x ^ 10 + (582832112593050711 / 2312) * x ^ 11 - (409294578367872453 / 18496) * x ^ 12 - (2740408407630257367 / 18496) * x ^ 13 + (2232214341085007829 / 9248) * x ^ 14 - (1213767652839717555 / 4624) * x ^ 15 + (21539505812394478227 / 92480) * x ^ 16 - (16613473200027495183 / 92480) * x ^ 17 + (57326632407683293443 / 462400) * x ^ 18 - (7168066524988335993 / 92480) * x ^ 19 + (20398184189733694869 / 462400) * x ^ 20 - (10620476335880541237 / 462400) * x ^ 21 + (25450925328707775 / 2312) * x ^ 22 - (1126291739648276151 / 231200) * x ^ 23 + (18338853754158873 / 9248) * x ^ 24 - (169882458883013553 / 231200) * x ^ 25 + (112850153993900853 / 462400) * x ^ 26 - (385295400057969 / 5440) * x ^ 27 + (7960830352681707 / 462400) * x ^ 28 - (302683078159263 / 92480) * x ^ 29 + (199656135666261 / 462400) * x ^ 30 - (13824820988163 / 462400) * x ^ 31

def e1R (x : ℝ) : ℝ :=
  (574448884800000000 / 83521) - (3441185572992000000 / 83521) * x + (14870758207315200000 / 83521) * x ^ 2 - (71912043395174400000 / 83521) * x ^ 3 + (402583154848070520000 / 83521) * x ^ 4 - (1728910894596804024000 / 83521) * x ^ 5 + (5177136431702320737600 / 83521) * x ^ 6 - (11298770503989540443400 / 83521) * x ^ 7 + (1117700649264681035865 / 4913) * x ^ 8 - (25633331963667261070200 / 83521) * x ^ 9 + (28256131000094267723343 / 83521) * x ^ 10 - (50599276110695078108913 / 167042) * x ^ 11 + (281588280055183445193429 / 1336336) * x ^ 12 - (254612246917543072357611 / 2672672) * x ^ 13 - (14912525203036257704925 / 2672672) * x ^ 14 + (3654386782832189330084331 / 53453440) * x ^ 15 - (31127032556272886086971027 / 342102016) * x ^ 16 + (368512686642353142544181763 / 4276275200) * x ^ 17 - (118494480999560163358267719 / 1710510080) * x ^ 18 + (53963555005851068051289489 / 1069068800) * x ^ 19 - (14668832452660447646746611 / 427627520) * x ^ 20 + (4707467828003354670740337 / 213813760) * x ^ 21 - (8984784813175635678469059 / 668168000) * x ^ 22 + (42010525154147130036007521 / 5345344000) * x ^ 23 - (471944921648734246220147619 / 106906880000) * x ^ 24 + (127791873035919206626513743 / 53453440000) * x ^ 25 - (26749364355817562939537523 / 21381376000) * x ^ 26 + (16924433709296687367151887 / 26726720000) * x ^ 27 - (6624405226575249693529257 / 21381376000) * x ^ 28 + (7812463900803730964399037 / 53453440000) * x ^ 29 - (7073538947881360253114961 / 106906880000) * x ^ 30 + (4487303722893394881333 / 157216000) * x ^ 31 - (146246093029706148853203 / 12577280000) * x ^ 32 + (1114460157290343512211 / 251545600) * x ^ 33 - (334269986980674738054711 / 213813760000) * x ^ 34 + (13507159694633780095503 / 26726720000) * x ^ 35 - (3155418864508673216241 / 21381376000) * x ^ 36 + (2039860995859028120553 / 53453440000) * x ^ 37 - (181538258459160500739 / 21381376000) * x ^ 38 + (1224557739255555747 / 786080000) * x ^ 39 - (47170247737149191511 / 213813760000) * x ^ 40 + (458334290220567939 / 21381376000) * x ^ 41 - (230058846064020483 / 213813760000) * x ^ 42

def e2R (x : ℝ) : ℝ :=
  -(1171875000000000000 / 83521) + (2477946000000000000 / 83521) * x + (2177767172497920000 / 83521) * x ^ 2 - (19319578654252800000 / 83521) * x ^ 3 + (46604605484807712000 / 83521) * x ^ 4 - (56710473621089808000 / 83521) * x ^ 5 - (8491648156145116800 / 83521) * x ^ 6 + (209248253078337626400 / 83521) * x ^ 7 - (32712621648487546290 / 4913) * x ^ 8 + (972031393484747146260 / 83521) * x ^ 9 - (1297678504847690923893 / 83521) * x ^ 10 + (2714535376584767640651 / 167042) * x ^ 11 - (16949944822994373206235 / 1336336) * x ^ 12 + (14760290683542411336303 / 2672672) * x ^ 13 + (7939244700204929100081 / 2672672) * x ^ 14 - (534047968520977301365701 / 53453440) * x ^ 15 + (4619127276452047334321517 / 342102016) * x ^ 16 - (55942859999456267181830013 / 4276275200) * x ^ 17 + (3358453973722578811808037 / 342102016) * x ^ 18 - (5858541245318373470280399 / 1069068800) * x ^ 19 + (3496290289739601006868353 / 2138137600) * x ^ 20 + (945860010551658724419477 / 1069068800) * x ^ 21 - (1347814626182597667084639 / 668168000) * x ^ 22 + (11547454993641368329649121 / 5345344000) * x ^ 23 - (192431136750959861327968419 / 106906880000) * x ^ 24 + (69200453755499277163412943 / 53453440000) * x ^ 25 - (17875892865909223893786483 / 21381376000) * x ^ 26 + (13199477291470619456923887 / 26726720000) * x ^ 27 - (5761534458912283782409257 / 21381376000) * x ^ 28 + (7296982669192539462397437 / 53453440000) * x ^ 29 - (6883703396504249414321361 / 106906880000) * x ^ 30 + (4452165280413552832293 / 157216000) * x ^ 31 - (146064092026361180590803 / 12577280000) * x ^ 32 + (1114460157290343512211 / 251545600) * x ^ 33 - (334269986980674738054711 / 213813760000) * x ^ 34 + (13507159694633780095503 / 26726720000) * x ^ 35 - (3155418864508673216241 / 21381376000) * x ^ 36 + (2039860995859028120553 / 53453440000) * x ^ 37 - (181538258459160500739 / 21381376000) * x ^ 38 + (1224557739255555747 / 786080000) * x ^ 39 - (47170247737149191511 / 213813760000) * x ^ 40 + (458334290220567939 / 21381376000) * x ^ 41 - (230058846064020483 / 213813760000) * x ^ 42

def pR (x A B : ℝ) : ℝ := e0R x + A * e1R x + B * e2R x

lemma EN_eq (A B T : ℝ) :
    EN A B T (qP.eval T) (n1P.eval T) (n2P.eval T) (n3P.eval T) (n4P.eval T)
      = (1 - T ^ 2) * pN (T ^ 2) A B := by
  rw [qP_eval, n1P_eval, n2P_eval, n3P_eval, n4P_eval]
  simp only [EN, pN, e0N, e1N, e2N]
  ring

lemma EF_eq (A B T : ℝ) :
    EF A B T (qP.eval T) (n1P.eval T) (n2P.eval T) = pF (T ^ 2) A B := by
  rw [qP_eval, n1P_eval, n2P_eval]
  simp only [EF, pF, e0F, e1F, e2F]
  ring

lemma ER_eq (A B T : ℝ) :
    ER A B T (qP.eval T) (n1P.eval T) (n2P.eval T) (n3P.eval T) = pR (T ^ 2) A B := by
  rw [qP_eval, n1P_eval, n2P_eval, n3P_eval]
  simp only [ER, pR, e0R, e1R, e2R]
  ring

lemma certN1_0 (x : ℝ) :
    pN x (-2631 / 100000) (2631 / 10000) =
      (1446388497238804129644544000 / 83521) * (x - 0) ^ 0 * ((1 / 2) - x) ^ 41 + (117901012201907769433370132480 / 83521) * (x - 0) ^ 1 * ((1 / 2) - x) ^ 40 + (2848266505622289083240011530240 / 83521) * (x - 0) ^ 2 * ((1 / 2) - x) ^ 39 + (37653054906416834781608056717312 / 83521) * (x - 0) ^ 3 * ((1 / 2) - x) ^ 38 + (330973375829857507450212463935488 / 83521) * (x - 0) ^ 4 * ((1 / 2) - x) ^ 37 + (53172643869477832536152093084352512 / 2088025) * (x - 0) ^ 5 * ((1 / 2) - x) ^ 36 + (1321600348604682274431174088354430976 / 10440125) * (x - 0) ^ 6 * ((1 / 2) - x) ^ 35 + (5285954319946463536299751494276612096 / 10440125) * (x - 0) ^ 7 * ((1 / 2) - x) ^ 34 + (87907462438199704403813650264024416256 / 52200625) * (x - 0) ^ 8 * ((1 / 2) - x) ^ 33 + (251620267716482653151489173150075191296 / 52200625) * (x - 0) ^ 9 * ((1 / 2) - x) ^ 32 + (3228646434736862273120095724635387068416 / 261003125) * (x - 0) ^ 10 * ((1 / 2) - x) ^ 31 + (1556171681300895425382378172459522195456 / 52200625) * (x - 0) ^ 11 * ((1 / 2) - x) ^ 30 + (18272562684240560155674761721984591069184 / 261003125) * (x - 0) ^ 12 * ((1 / 2) - x) ^ 29 + (42149230136556208853312176809845328969728 / 261003125) * (x - 0) ^ 13 * ((1 / 2) - x) ^ 28 + (93459471689168901442602923365376237502464 / 261003125) * (x - 0) ^ 14 * ((1 / 2) - x) ^ 27 + (965492482885278601353062859907360878166016 / 1305015625) * (x - 0) ^ 15 * ((1 / 2) - x) ^ 26 + (362894464077411463943285149457484269831168 / 261003125) * (x - 0) ^ 16 * ((1 / 2) - x) ^ 25 + (3059964604728266813001613404088947737143808 / 1305015625) * (x - 0) ^ 17 * ((1 / 2) - x) ^ 24 + (23018322238665262791762728532348830156457984 / 6525078125) * (x - 0) ^ 18 * ((1 / 2) - x) ^ 23 + (30844670164586755618064825562910372389402624 / 6525078125) * (x - 0) ^ 19 * ((1 / 2) - x) ^ 22 + (2166182784582854678445361156206673081082112 / 383828125) * (x - 0) ^ 20 * ((1 / 2) - x) ^ 21 + (2306424516339314418381860238262040264606336 / 383828125) * (x - 0) ^ 21 * ((1 / 2) - x) ^ 20 + (186339860099668827263677104679227782620614592 / 32625390625) * (x - 0) ^ 22 * ((1 / 2) - x) ^ 19 + (158212321990708041002738656340880597593818976 / 32625390625) * (x - 0) ^ 23 * ((1 / 2) - x) ^ 18 + (600076961308197922719108068218793499452146264 / 163126953125) * (x - 0) ^ 24 * ((1 / 2) - x) ^ 17 + (406534020246314722155761951712091616034398972 / 163126953125) * (x - 0) ^ 25 * ((1 / 2) - x) ^ 16 + (49144493496347004371149188939725783341226204 / 32625390625) * (x - 0) ^ 26 * ((1 / 2) - x) ^ 15 + (5291626957328522302007714094159070690751478 / 6525078125) * (x - 0) ^ 27 * ((1 / 2) - x) ^ 14 + (5063005401181074246153127824243323404019193 / 13050156250) * (x - 0) ^ 28 * ((1 / 2) - x) ^ 13 + (4291006086795060943368551932919951149462381 / 26100312500) * (x - 0) ^ 29 * ((1 / 2) - x) ^ 12 + (1604175877519247818608658528027913502273303 / 26100312500) * (x - 0) ^ 30 * ((1 / 2) - x) ^ 11 + (1052780028760665027152941737829673826017913 / 52200625000) * (x - 0) ^ 31 * ((1 / 2) - x) ^ 10 + (96417153054287933942501609354574038594237 / 16704200000) * (x - 0) ^ 32 * ((1 / 2) - x) ^ 9 + (47756091449036455635659018978018426335749 / 33408400000) * (x - 0) ^ 33 * ((1 / 2) - x) ^ 8 + (2533141991271097444662837494406790698843 / 8352100000) * (x - 0) ^ 34 * ((1 / 2) - x) ^ 7 + (26740108963824221610367036932988943711 / 491300000) * (x - 0) ^ 35 * ((1 / 2) - x) ^ 6 + (1085168063157688843851437995940529495823 / 133633600000) * (x - 0) ^ 36 * ((1 / 2) - x) ^ 5 + (10513029093428274720617500342095151207 / 10690688000) * (x - 0) ^ 37 * ((1 / 2) - x) ^ 4 + (996789982604686219557118705012931319 / 10690688000) * (x - 0) ^ 38 * ((1 / 2) - x) ^ 3 + (8204617718132147377086845446391329 / 1257728000) * (x - 0) ^ 39 * ((1 / 2) - x) ^ 2 + (10295345765231940446752610278081261 / 34210201600) * (x - 0) ^ 40 * ((1 / 2) - x) ^ 1 + (18876986754169190305919728948589 / 2736816128) * (x - 0) ^ 41 * ((1 / 2) - x) ^ 0 := by
  simp only [pN, e0N, e1N, e2N]
  ring

lemma certN1_1 (x : ℝ) :
    pN x (-2631 / 100000) (2631 / 10000) =
      (1266813136815341625230085484927722192896 / 83521) * (x - (1 / 2)) ^ 0 * ((3 / 4) - x) ^ 41 + (1256816239061661528894036268279615346180096 / 2088025) * (x - (1 / 2)) ^ 1 * ((3 / 4) - x) ^ 40 + (122327067114492497989790107775489532344926208 / 10440125) * (x - (1 / 2)) ^ 2 * ((3 / 4) - x) ^ 39 + (1557093358636754368488246839834627924299874304 / 10440125) * (x - (1 / 2)) ^ 3 * ((3 / 4) - x) ^ 38 + (14574620229495888544866267962598404676267278336 / 10440125) * (x - (1 / 2)) ^ 4 * ((3 / 4) - x) ^ 37 + (2673445088720703920360124346105418941976025235456 / 261003125) * (x - (1 / 2)) ^ 5 * ((3 / 4) - x) ^ 36 + (16003636409018457656132568945497780141020111962112 / 261003125) * (x - (1 / 2)) ^ 6 * ((3 / 4) - x) ^ 35 + (80306332435005687981970017013751245158117260918784 / 261003125) * (x - (1 / 2)) ^ 7 * ((3 / 4) - x) ^ 34 + (68880325461305297743686714144545290517162360045568 / 52200625) * (x - (1 / 2)) ^ 8 * ((3 / 4) - x) ^ 33 + (75322106577897895478817773979907142535375622897664 / 15353125) * (x - (1 / 2)) ^ 9 * ((3 / 4) - x) ^ 32 + (104305106067203815969352154274902817130670497467465728 / 6525078125) * (x - (1 / 2)) ^ 10 * ((3 / 4) - x) ^ 31 + (300333608993191361279696880543312863263029849223593984 / 6525078125) * (x - (1 / 2)) ^ 11 * ((3 / 4) - x) ^ 30 + (769172674101596867958632341252583408763937607758512128 / 6525078125) * (x - (1 / 2)) ^ 12 * ((3 / 4) - x) ^ 29 + (1761070911967658605964749404008992982635693767029489664 / 6525078125) * (x - (1 / 2)) ^ 13 * ((3 / 4) - x) ^ 28 + (3619127879933306331514741291215838586864492834138947584 / 6525078125) * (x - (1 / 2)) ^ 14 * ((3 / 4) - x) ^ 27 + (33484342000527525065321056324525268704804625995891769344 / 32625390625) * (x - (1 / 2)) ^ 15 * ((3 / 4) - x) ^ 26 + (279628507651244314961539324393914962578673515983670134784 / 163126953125) * (x - (1 / 2)) ^ 16 * ((3 / 4) - x) ^ 25 + (422335366653119797636513222346001776291874294823922533376 / 163126953125) * (x - (1 / 2)) ^ 17 * ((3 / 4) - x) ^ 24 + (577593258518554640715531721384611873749531891681216485376 / 163126953125) * (x - (1 / 2)) ^ 18 * ((3 / 4) - x) ^ 23 + (715910942983859681923203648588402449203248526159664167936 / 163126953125) * (x - (1 / 2)) ^ 19 * ((3 / 4) - x) ^ 22 + (804577328010553761812782955800746343500395827892563763456 / 163126953125) * (x - (1 / 2)) ^ 20 * ((3 / 4) - x) ^ 21 + (819921551692908568838290516842164797091892063938110578816 / 163126953125) * (x - (1 / 2)) ^ 21 * ((3 / 4) - x) ^ 20 + (757395407749139268605772213756745976080509771776477056896 / 163126953125) * (x - (1 / 2)) ^ 22 * ((3 / 4) - x) ^ 19 + (633712436700079398093004340731380714099039589882495087296 / 163126953125) * (x - (1 / 2)) ^ 23 * ((3 / 4) - x) ^ 18 + (479699500173086986410273342000368999071482215552914952456 / 163126953125) * (x - (1 / 2)) ^ 24 * ((3 / 4) - x) ^ 17 + (327976876464946644260242176528296097054474834235796991076 / 163126953125) * (x - (1 / 2)) ^ 25 * ((3 / 4) - x) ^ 16 + (202108576355222620028053257641058224326786363547071410896 / 163126953125) * (x - (1 / 2)) ^ 26 * ((3 / 4) - x) ^ 15 + (111948455455288398455329330519536388279530574230841802056 / 163126953125) * (x - (1 / 2)) ^ 27 * ((3 / 4) - x) ^ 14 + (55550012161280942193323892482623524298698624237398601106 / 163126953125) * (x - (1 / 2)) ^ 28 * ((3 / 4) - x) ^ 13 + (24591813438370550343567173441734251784729864661293839641 / 163126953125) * (x - (1 / 2)) ^ 29 * ((3 / 4) - x) ^ 12 + (9663728325859680155677289905622462885487865880572181461 / 163126953125) * (x - (1 / 2)) ^ 30 * ((3 / 4) - x) ^ 11 + (6700269275211468189042135333082967565679218926562140777 / 326253906250) * (x - (1 / 2)) ^ 31 * ((3 / 4) - x) ^ 10 + (65075818624140471048593006518285164542990575121734262669 / 10440125000000) * (x - (1 / 2)) ^ 32 * ((3 / 4) - x) ^ 9 + (34259605400144914431124074262573286902537860184921961813 / 20880250000000) * (x - (1 / 2)) ^ 33 * ((3 / 4) - x) ^ 8 + (3864263305230162555208541125118130424307322922149273909 / 10440125000000) * (x - (1 / 2)) ^ 34 * ((3 / 4) - x) ^ 7 + (1471423899060117438828069113280288514409167675916735553 / 20880250000000) * (x - (1 / 2)) ^ 35 * ((3 / 4) - x) ^ 6 + (926749133942897178211091250722797096852015268327269387 / 83521000000000) * (x - (1 / 2)) ^ 36 * ((3 / 4) - x) ^ 5 + (234730850457321660295868846472080693699481614956663499 / 167042000000000) * (x - (1 / 2)) ^ 37 * ((3 / 4) - x) ^ 4 + (22958464476830214541369985196885552222212548866549049 / 167042000000000) * (x - (1 / 2)) ^ 38 * ((3 / 4) - x) ^ 3 + (3252573971607471606372447896096315824040185226824653 / 334084000000000) * (x - (1 / 2)) ^ 39 * ((3 / 4) - x) ^ 2 + (1187021763685166013387935631702197037598552458566249 / 2672672000000000) * (x - (1 / 2)) ^ 40 * ((3 / 4) - x) ^ 1 + (52340961229108496140066931776631411535619444821761 / 5345344000000000) * (x - (1 / 2)) ^ 41 * ((3 / 4) - x) ^ 0 := by
  simp only [pN, e0N, e1N, e2N]
  ring

lemma certN1_2 (x : ℝ) :
    pN x (-2631 / 100000) (2631 / 10000) =
      (52340961229108496140066931776631411535619444821761 / 5345344000000000) * (x - (3 / 4)) ^ 0 * (1 - x) ^ 41 + (14983713229816911380543883924057669302528824673843 / 41760500000000) * (x - (3 / 4)) ^ 1 * (1 - x) ^ 40 + (16501979583773852978178223385029568850442553356431 / 2610031250000) * (x - (3 / 4)) ^ 2 * (1 - x) ^ 39 + (744458635801746731861650484604065895378922875574183 / 10440125000000) * (x - (3 / 4)) ^ 3 * (1 - x) ^ 38 + (1509363052682607370493825366006202084501935163838589 / 2610031250000) * (x - (3 / 4)) ^ 4 * (1 - x) ^ 37 + (93870209871297513209587533097400754788650661152063 / 26100312500) * (x - (3 / 4)) ^ 5 * (1 - x) ^ 36 + (5844241055352062273662496553212325054103406354430783 / 326253906250) * (x - (3 / 4)) ^ 6 * (1 - x) ^ 35 + (12086952507120555101478514905848163809274222284432148 / 163126953125) * (x - (3 / 4)) ^ 7 * (1 - x) ^ 34 + (43163160110968008342468583472896562822140109631395176 / 163126953125) * (x - (3 / 4)) ^ 8 * (1 - x) ^ 33 + (139568454576551475165237325911771474049234311002604672 / 163126953125) * (x - (3 / 4)) ^ 9 * (1 - x) ^ 32 + (430778617483378248686097110399814446613891381865431168 / 163126953125) * (x - (3 / 4)) ^ 10 * (1 - x) ^ 31 + (1316390413849572102238787432786137369841143459848259584 / 163126953125) * (x - (3 / 4)) ^ 11 * (1 - x) ^ 30 + (3976859880459315027459998348266741212674628749399006208 / 163126953125) * (x - (3 / 4)) ^ 12 * (1 - x) ^ 29 + (11510784536720628245337638150776145559331637880961744896 / 163126953125) * (x - (3 / 4)) ^ 13 * (1 - x) ^ 28 + (30841933043187619909984881467568114309439279067896512512 / 163126953125) * (x - (3 / 4)) ^ 14 * (1 - x) ^ 27 + (14958253521308202156002456006309158103514995261612490752 / 32625390625) * (x - (3 / 4)) ^ 15 * (1 - x) ^ 26 + (162392770057810111814576458476679720350698984794429325312 / 163126953125) * (x - (3 / 4)) ^ 16 * (1 - x) ^ 25 + (314620708693701506196999044658311097420681858055797735424 / 163126953125) * (x - (3 / 4)) ^ 17 * (1 - x) ^ 24 + (543956487028662343392705450038937648640584388458387079168 / 163126953125) * (x - (3 / 4)) ^ 18 * (1 - x) ^ 23 + (840560192712726962737943671086620650830049925547023138816 / 163126953125) * (x - (3 / 4)) ^ 19 * (1 - x) ^ 22 + (1163108327692230550183037779709986432447340208602346422272 / 163126953125) * (x - (3 / 4)) ^ 20 * (1 - x) ^ 21 + (1443643668838169868756961657452806085284534371416522358784 / 163126953125) * (x - (3 / 4)) ^ 21 * (1 - x) ^ 20 + (1609351663659438764223438433125974171743922579691450400768 / 163126953125) * (x - (3 / 4)) ^ 22 * (1 - x) ^ 19 + (1612615814170525474973170854273755682281008880924833611776 / 163126953125) * (x - (3 / 4)) ^ 23 * (1 - x) ^ 18 + (1452752840215768371958196311137732034560092060356247027712 / 163126953125) * (x - (3 / 4)) ^ 24 * (1 - x) ^ 17 + (235231572308152198837525671472604347863216367286536372224 / 32625390625) * (x - (3 / 4)) ^ 25 * (1 - x) ^ 16 + (854891550577976336912396938708949073007819698064601382912 / 163126953125) * (x - (3 / 4)) ^ 26 * (1 - x) ^ 15 + (556920323254179764253017187107765983107762113262129250304 / 163126953125) * (x - (3 / 4)) ^ 27 * (1 - x) ^ 14 + (324380442438951969342837597323278268839438417421934788608 / 163126953125) * (x - (3 / 4)) ^ 28 * (1 - x) ^ 13 + (168373865272678015784039037395529581582203612623919906816 / 163126953125) * (x - (3 / 4)) ^ 29 * (1 - x) ^ 12 + (77554696197174531223875347519108704976466660293867470848 / 163126953125) * (x - (3 / 4)) ^ 30 * (1 - x) ^ 11 + (31528324264144628003634183308447949095982646974719459328 / 163126953125) * (x - (3 / 4)) ^ 31 * (1 - x) ^ 10 + (11234875144828416324103608785754596057927448021618917376 / 163126953125) * (x - (3 / 4)) ^ 32 * (1 - x) ^ 9 + (3478704558949129399502184963567284436895596947022282752 / 163126953125) * (x - (3 / 4)) ^ 33 * (1 - x) ^ 8 + (925515842595501587244632341807453524756157119651119104 / 163126953125) * (x - (3 / 4)) ^ 34 * (1 - x) ^ 7 + (41701360990809214594868575208754771637946474437804032 / 32625390625) * (x - (3 / 4)) ^ 35 * (1 - x) ^ 6 + (39005916953719260022526806204364645208325535305826304 / 163126953125) * (x - (3 / 4)) ^ 36 * (1 - x) ^ 5 + (5896690575494209491756141372960279018148903966998528 / 163126953125) * (x - (3 / 4)) ^ 37 * (1 - x) ^ 4 + (692190393277661645599220891330613030943807940591616 / 163126953125) * (x - (3 / 4)) ^ 38 * (1 - x) ^ 3 + (59200985581317674945484421605083036072601213468672 / 163126953125) * (x - (3 / 4)) ^ 39 * (1 - x) ^ 2 + (3281848662974303244266236487043050472067188129792 / 163126953125) * (x - (3 / 4)) ^ 40 * (1 - x) ^ 1 + (12250379410332510292954219612182851499327488 / 22578125) * (x - (3 / 4)) ^ 41 * (1 - x) ^ 0 := by
  simp only [pN, e0N, e1N, e2N]
  ring

lemma pN1_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pN x (-2631 / 100000) (2631 / 10000) := by
  rcases le_total x (1 / 2) with hs0 | hs0
  · rw [certN1_0 x]
    have ha : 0 ≤ x - 0 := by linarith
    have hb : 0 ≤ (1 / 2) - x := by linarith
    generalize x - 0 = a at *
    generalize (1 / 2) - x = b at *
    positivity
  rcases le_total x (3 / 4) with hs1 | hs1
  · rw [certN1_1 x]
    have ha : 0 ≤ x - (1 / 2) := by linarith
    have hb : 0 ≤ (3 / 4) - x := by linarith
    generalize x - (1 / 2) = a at *
    generalize (3 / 4) - x = b at *
    positivity
  rw [certN1_2 x]
  have ha : 0 ≤ x - (3 / 4) := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - (3 / 4) = a at *
  generalize 1 - x = b at *
  positivity

lemma certF1_0 (x : ℝ) :
    pF x (-2631 / 100000) (2631 / 10000) - (3082019 / 250) =
      (7399160309 / 72250) * (x - 0) ^ 0 * (1 - x) ^ 21 + (89632761049 / 72250) * (x - 0) ^ 1 * (1 - x) ^ 20 + (20692658347 / 2890) * (x - 0) ^ 2 * (1 - x) ^ 19 + (3884623349223 / 144500) * (x - 0) ^ 3 * (1 - x) ^ 18 + (224305778836513 / 2890000) * (x - 0) ^ 4 * (1 - x) ^ 17 + (1425670160497261 / 7225000) * (x - 0) ^ 5 * (1 - x) ^ 16 + (1734663954058153 / 3612500) * (x - 0) ^ 6 * (1 - x) ^ 15 + (64130027720365547 / 57800000) * (x - 0) ^ 7 * (1 - x) ^ 14 + (424271314136126773 / 184960000) * (x - 0) ^ 8 * (1 - x) ^ 13 + (933529338158077801 / 231200000) * (x - 0) ^ 9 * (1 - x) ^ 12 + (13637662118746845703 / 2312000000) * (x - 0) ^ 10 * (1 - x) ^ 11 + (102244855362789133 / 14450000) * (x - 0) ^ 11 * (1 - x) ^ 10 + (160426267509283148581 / 23120000000) * (x - 0) ^ 12 * (1 - x) ^ 9 + (32064905347524654353 / 5780000000) * (x - 0) ^ 13 * (1 - x) ^ 8 + (41658980027188857649 / 11560000000) * (x - 0) ^ 14 * (1 - x) ^ 7 + (10932484936553160691 / 5780000000) * (x - 0) ^ 15 * (1 - x) ^ 6 + (1836195433663674527 / 2312000000) * (x - 0) ^ 16 * (1 - x) ^ 5 + (1515046693209021491 / 5780000000) * (x - 0) ^ 17 * (1 - x) ^ 4 + (380525916842332227 / 5780000000) * (x - 0) ^ 18 * (1 - x) ^ 3 + (17104984651717817 / 1445000000) * (x - 0) ^ 19 * (1 - x) ^ 2 + (31113721942490801 / 23120000000) * (x - 0) ^ 20 * (1 - x) ^ 1 + (221393152 / 3125) * (x - 0) ^ 21 * (1 - x) ^ 0 := by
  simp only [pF, e0F, e1F, e2F]
  ring

lemma pF1_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pF x (-2631 / 100000) (2631 / 10000) - (3082019 / 250) := by
  rw [certF1_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma pF1_pos (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 < pF x (-2631 / 100000) (2631 / 10000) := by
  have := pF1_cert x h0 h1
  linarith

lemma certR1_0 (x : ℝ) :
    pR x (-2631 / 100000) (2631 / 10000) =
      (218440937340912000 / 83521) * (x - 0) ^ 0 * (1 - x) ^ 42 + (8455428438143723520 / 83521) * (x - 0) ^ 1 * (1 - x) ^ 41 + (159799821520945172160 / 83521) * (x - 0) ^ 2 * (1 - x) ^ 40 + (1966133816661692006784 / 83521) * (x - 0) ^ 3 * (1 - x) ^ 39 + (17708799111929212196622 / 83521) * (x - 0) ^ 4 * (1 - x) ^ 38 + (3111254033013476946111966 / 2088025) * (x - 0) ^ 5 * (1 - x) ^ 37 + (88770450011790312362892918 / 10440125) * (x - 0) ^ 6 * (1 - x) ^ 36 + (1690648000549669662522242919 / 41760500) * (x - 0) ^ 7 * (1 - x) ^ 35 + (273980166826101285255858215769 / 1670420000) * (x - 0) ^ 8 * (1 - x) ^ 34 + (479272207556547243899410055253 / 835210000) * (x - 0) ^ 9 * (1 - x) ^ 33 + (7323133084939902196703669129091 / 4176050000) * (x - 0) ^ 10 * (1 - x) ^ 32 + (78901613136766280325591991683441 / 16704200000) * (x - 0) ^ 11 * (1 - x) ^ 31 + (1509568159504796338945522484685627 / 133633600000) * (x - 0) ^ 12 * (1 - x) ^ 30 + (379339062130275121548978603147243 / 15721600000) * (x - 0) ^ 13 * (1 - x) ^ 29 + (6180891731495976605692371733362087 / 133633600000) * (x - 0) ^ 14 * (1 - x) ^ 28 + (427001616652030270293789388709753229 / 5345344000000) * (x - 0) ^ 15 * (1 - x) ^ 27 + (21329643045396231044913073361432425791 / 171051008000000) * (x - 0) ^ 16 * (1 - x) ^ 26 + (18855514395516952035470007115038968403 / 106906880000000) * (x - 0) ^ 17 * (1 - x) ^ 25 + (9684439528263783086617788342359544921 / 42762752000000) * (x - 0) ^ 18 * (1 - x) ^ 24 + (14130669161469806115071587316088561243 / 53453440000000) * (x - 0) ^ 19 * (1 - x) ^ 23 + (120066641323006036542472575547575315597 / 427627520000000) * (x - 0) ^ 20 * (1 - x) ^ 22 + (14510585696324516147487368724985490229 / 53453440000000) * (x - 0) ^ 21 * (1 - x) ^ 21 + (31927409816784540649642110828696880923 / 133633600000000) * (x - 0) ^ 22 * (1 - x) ^ 20 + (102274958782425922930702636760769692949 / 534534400000000) * (x - 0) ^ 23 * (1 - x) ^ 19 + (2978666011599947585735720414899606999863 / 21381376000000000) * (x - 0) ^ 24 * (1 - x) ^ 18 + (1923170247759694323735689675949896763 / 20880250000000) * (x - 0) ^ 25 * (1 - x) ^ 17 + (59013576927986512786002190480218181743 / 1069068800000000) * (x - 0) ^ 26 * (1 - x) ^ 16 + (15996072369480603315765261029580889017 / 534534400000000) * (x - 0) ^ 27 * (1 - x) ^ 15 + (31291133280768259614312819755052880143 / 2138137600000000) * (x - 0) ^ 28 * (1 - x) ^ 14 + (4299728456910643201518190028890227063 / 668168000000000) * (x - 0) ^ 29 * (1 - x) ^ 13 + (796754529902623572576538459669524633 / 314432000000000) * (x - 0) ^ 30 * (1 - x) ^ 12 + (59410529923327653240032545183202289 / 66816800000000) * (x - 0) ^ 31 * (1 - x) ^ 11 + (118177985888180322965231402590110549 / 427627520000000) * (x - 0) ^ 32 * (1 - x) ^ 10 + (40363766166873174620322032111742009 / 534534400000000) * (x - 0) ^ 33 * (1 - x) ^ 9 + (96045006047692360642923149527057851 / 5345344000000000) * (x - 0) ^ 34 * (1 - x) ^ 8 + (9830601554209393426696971810916797 / 2672672000000000) * (x - 0) ^ 35 * (1 - x) ^ 7 + (681527629763137680765666737288073 / 1069068800000000) * (x - 0) ^ 36 * (1 - x) ^ 6 + (48936371851754644011841708387221 / 534534400000000) * (x - 0) ^ 37 * (1 - x) ^ 5 + (45199764331164949379102500377 / 4276275200000) * (x - 0) ^ 38 * (1 - x) ^ 4 + (627189461290922201298449262231 / 668168000000000) * (x - 0) ^ 39 * (1 - x) ^ 3 + (1278474556363287426710291339043 / 21381376000000000) * (x - 0) ^ 40 * (1 - x) ^ 2 + (55718034797930022606417 / 23120000000) * (x - 0) ^ 41 * (1 - x) ^ 1 + (456127914228267 / 10000) * (x - 0) ^ 42 * (1 - x) ^ 0 := by
  simp only [pR, e0R, e1R, e2R]
  ring

lemma pR1_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pR x (-2631 / 100000) (2631 / 10000) := by
  rw [certR1_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma certN2_0 (x : ℝ) :
    pN x (-1813 / 100000) (12691 / 50000) =
      (1480564155334897499635712000 / 83521) * (x - 0) ^ 0 * ((1 / 2) - x) ^ 41 + (114714873458068223528229928960 / 83521) * (x - 0) ^ 1 * ((1 / 2) - x) ^ 40 + (14002545562742812580569558286336 / 417605) * (x - 0) ^ 2 * ((1 / 2) - x) ^ 39 + (190019573449780716156249106808832 / 417605) * (x - 0) ^ 3 * ((1 / 2) - x) ^ 38 + (8661865609653306841669871339569152 / 2088025) * (x - 0) ^ 4 * ((1 / 2) - x) ^ 37 + (58285671954069823076143656446459904 / 2088025) * (x - 0) ^ 5 * ((1 / 2) - x) ^ 36 + (1531538026920626157821307257058492416 / 10440125) * (x - 0) ^ 6 * ((1 / 2) - x) ^ 35 + (6533391019756784313527526644261060608 / 10440125) * (x - 0) ^ 7 * ((1 / 2) - x) ^ 34 + (23301565448291745266964776141191118848 / 10440125) * (x - 0) ^ 8 * ((1 / 2) - x) ^ 33 + (356250029810258153623095206283493507072 / 52200625) * (x - 0) ^ 9 * ((1 / 2) - x) ^ 32 + (956009905819768411950545560967145586688 / 52200625) * (x - 0) ^ 10 * ((1 / 2) - x) ^ 31 + (11513409912624461054381297743775217483776 / 261003125) * (x - 0) ^ 11 * ((1 / 2) - x) ^ 30 + (25401760830234050902297786280180865564672 / 261003125) * (x - 0) ^ 12 * ((1 / 2) - x) ^ 29 + (52118022305832628273650825672253350346752 / 261003125) * (x - 0) ^ 13 * ((1 / 2) - x) ^ 28 + (100139314155794426523618512885333147779072 / 261003125) * (x - 0) ^ 14 * ((1 / 2) - x) ^ 27 + (179891945508752281665927289343504335044608 / 261003125) * (x - 0) ^ 15 * ((1 / 2) - x) ^ 26 + (299899528545867549870861620887615221824512 / 261003125) * (x - 0) ^ 16 * ((1 / 2) - x) ^ 25 + (459665566581489641284576654326148950441472 / 261003125) * (x - 0) ^ 17 * ((1 / 2) - x) ^ 24 + (25694166838269365981776788792747429132288 / 10440125) * (x - 0) ^ 18 * ((1 / 2) - x) ^ 23 + (4066429970366001333671986146313698241456128 / 1305015625) * (x - 0) ^ 19 * ((1 / 2) - x) ^ 22 + (1366107850502694217341588560509354079342336 / 383828125) * (x - 0) ^ 20 * ((1 / 2) - x) ^ 21 + (1403794968527565335677428998976153254892928 / 383828125) * (x - 0) ^ 21 * ((1 / 2) - x) ^ 20 + (110098133326923679290353290881571223202485312 / 32625390625) * (x - 0) ^ 22 * ((1 / 2) - x) ^ 19 + (91079891780303141754179590612008940418740896 / 32625390625) * (x - 0) ^ 23 * ((1 / 2) - x) ^ 18 + (337280478126398505816949730119525206537227304 / 163126953125) * (x - 0) ^ 24 * ((1 / 2) - x) ^ 17 + (223272307258030770909996615786346337436077892 / 163126953125) * (x - 0) ^ 25 * ((1 / 2) - x) ^ 16 + (26368407569546398349001908864825626503651684 / 32625390625) * (x - 0) ^ 26 * ((1 / 2) - x) ^ 15 + (2770908241591770278691023932079901910403498 / 6525078125) * (x - 0) ^ 27 * ((1 / 2) - x) ^ 14 + (20662731616667119397635486256861110800259 / 104401250) * (x - 0) ^ 28 * ((1 / 2) - x) ^ 13 + (425478370008872899171566843678424780608679 / 5220062500) * (x - 0) ^ 29 * ((1 / 2) - x) ^ 12 + (154116991072243674780776949823655280035557 / 5220062500) * (x - 0) ^ 30 * ((1 / 2) - x) ^ 11 + (97651592217574124134886720649065075721547 / 10440125000) * (x - 0) ^ 31 * ((1 / 2) - x) ^ 10 + (8601344764995124677460701580554716592279 / 3340840000) * (x - 0) ^ 32 * ((1 / 2) - x) ^ 9 + (20409545647476406454874054253615440108331 / 33408400000) * (x - 0) ^ 33 * ((1 / 2) - x) ^ 8 + (1034098401167271244040419607367270501749 / 8352100000) * (x - 0) ^ 34 * ((1 / 2) - x) ^ 7 + (10415423706508417867279805516538553649 / 491300000) * (x - 0) ^ 35 * ((1 / 2) - x) ^ 6 + (404373752473080805581976990047905441921 / 133633600000) * (x - 0) ^ 36 * ((1 / 2) - x) ^ 5 + (94542407137600405804378459912386547073 / 267267200000) * (x - 0) ^ 37 * ((1 / 2) - x) ^ 4 + (1761804617859193761590512036775658109 / 53453440000) * (x - 0) ^ 38 * ((1 / 2) - x) ^ 3 + (586063930654017078825963900931651 / 251545600) * (x - 0) ^ 39 * ((1 / 2) - x) ^ 2 + (3847484391917101728040366078040003 / 34210201600) * (x - 0) ^ 40 * ((1 / 2) - x) ^ 1 + (38241587882207445633900954882639 / 13684080640) * (x - 0) ^ 41 * ((1 / 2) - x) ^ 0 := by
  simp only [pN, e0N, e1N, e2N]
  ring

lemma certN2_1 (x : ℝ) :
    pN x (-1813 / 100000) (12691 / 50000) =
      (38241587882207445633900954882639 / 13684080640) * (x - (1 / 2)) ^ 0 * (1 - x) ^ 41 + (31187821280745504897729138069539 / 267267200) * (x - (1 / 2)) ^ 1 * (1 - x) ^ 40 + (2671467620302476208596551072535753 / 1069068800) * (x - (1 / 2)) ^ 2 * (1 - x) ^ 39 + (967473792697811861273155293000279733 / 26726720000) * (x - (1 / 2)) ^ 3 * (1 - x) ^ 38 + (26280906366048375218270982327113157007 / 66816800000) * (x - (1 / 2)) ^ 4 * (1 - x) ^ 37 + (22534975635427514074668824238251044963 / 6681680000) * (x - (1 / 2)) ^ 5 * (1 - x) ^ 36 + (785630032145028354257617106115976734493 / 33408400000) * (x - (1 / 2)) ^ 6 * (1 - x) ^ 35 + (1136717813262578256894242443649333294531 / 8352100000) * (x - (1 / 2)) ^ 7 * (1 - x) ^ 34 + (5546719974520831550963288760866489401567 / 8352100000) * (x - (1 / 2)) ^ 8 * (1 - x) ^ 33 + (722136497491196286401956242463283914307 / 261003125) * (x - (1 / 2)) ^ 9 * (1 - x) ^ 32 + (103820348708389462277936694424305825913047 / 10440125000) * (x - (1 / 2)) ^ 10 * (1 - x) ^ 31 + (8118777775824013690832901763045085826008 / 261003125) * (x - (1 / 2)) ^ 11 * (1 - x) ^ 30 + (445311634971943222699525800014504637928989 / 5220062500) * (x - (1 / 2)) ^ 12 * (1 - x) ^ 29 + (269373580891515509785286974488902082334038 / 1305015625) * (x - (1 / 2)) ^ 13 * (1 - x) ^ 28 + (2890847215592955606491991832970583065585118 / 6525078125) * (x - (1 / 2)) ^ 14 * (1 - x) ^ 27 + (27648440600029196282152997027101806191761776 / 32625390625) * (x - (1 / 2)) ^ 15 * (1 - x) ^ 26 + (236629960286876328131302240601594926223331852 / 163126953125) * (x - (1 / 2)) ^ 16 * (1 - x) ^ 25 + (363785325667084652997234323339386505856571296 / 163126953125) * (x - (1 / 2)) ^ 17 * (1 - x) ^ 24 + (504003037648586558978440402918962401267748288 / 163126953125) * (x - (1 / 2)) ^ 18 * (1 - x) ^ 23 + (631288383363981097981659746895391780663896704 / 163126953125) * (x - (1 / 2)) ^ 19 * (1 - x) ^ 22 + (717129806897080910601022288635580435404418752 / 163126953125) * (x - (1 / 2)) ^ 20 * (1 - x) ^ 21 + (43598117167521423892517103232581968964525568 / 9595703125) * (x - (1 / 2)) ^ 21 * (1 - x) ^ 20 + (699139100740536592416258145774759487065049088 / 163126953125) * (x - (1 / 2)) ^ 22 * (1 - x) ^ 19 + (603777287518066600607916706191736600389361664 / 163126953125) * (x - (1 / 2)) ^ 23 * (1 - x) ^ 18 + (478678577562874589635114689583116646795290112 / 163126953125) * (x - (1 / 2)) ^ 24 * (1 - x) ^ 17 + (349082100229720886448340206303080322850553856 / 163126953125) * (x - (1 / 2)) ^ 25 * (1 - x) ^ 16 + (234339973444450368223797893185037819098636288 / 163126953125) * (x - (1 / 2)) ^ 26 * (1 - x) ^ 15 + (144665749083940994597150232150049167630925824 / 163126953125) * (x - (1 / 2)) ^ 27 * (1 - x) ^ 14 + (81876113419847715965080966734729986186166272 / 163126953125) * (x - (1 / 2)) ^ 28 * (1 - x) ^ 13 + (42263653337000126653840560165586364895461376 / 163126953125) * (x - (1 / 2)) ^ 29 * (1 - x) ^ 12 + (19755217913680887370724294419126859219468288 / 163126953125) * (x - (1 / 2)) ^ 30 * (1 - x) ^ 11 + (8287717015105861235206147181460421863276544 / 163126953125) * (x - (1 / 2)) ^ 31 * (1 - x) ^ 10 + (3088001851229379355407404434336778763763712 / 163126953125) * (x - (1 / 2)) ^ 32 * (1 - x) ^ 9 + (1009602375908293472618763826500224298254336 / 163126953125) * (x - (1 / 2)) ^ 33 * (1 - x) ^ 8 + (285565941084605947203881306872859945074688 / 163126953125) * (x - (1 / 2)) ^ 34 * (1 - x) ^ 7 + (68696480431039167924704571864240613228544 / 163126953125) * (x - (1 / 2)) ^ 35 * (1 - x) ^ 6 + (13755848004189478093764439986718535319552 / 163126953125) * (x - (1 / 2)) ^ 36 * (1 - x) ^ 5 + (2227900050190731376997289566044837380096 / 163126953125) * (x - (1 / 2)) ^ 37 * (1 - x) ^ 4 + (280106371093047020412487137846034956288 / 163126953125) * (x - (1 / 2)) ^ 38 * (1 - x) ^ 3 + (25628832713365777049352886094506491904 / 163126953125) * (x - (1 / 2)) ^ 39 * (1 - x) ^ 2 + (1517110053913974177125708885143846912 / 163126953125) * (x - (1 / 2)) ^ 40 * (1 - x) ^ 1 + (1206540890429219858297730891776 / 4515625) * (x - (1 / 2)) ^ 41 * (1 - x) ^ 0 := by
  simp only [pN, e0N, e1N, e2N]
  ring

lemma pN2_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pN x (-1813 / 100000) (12691 / 50000) := by
  rcases le_total x (1 / 2) with hs0 | hs0
  · rw [certN2_0 x]
    have ha : 0 ≤ x - 0 := by linarith
    have hb : 0 ≤ (1 / 2) - x := by linarith
    generalize x - 0 = a at *
    generalize (1 / 2) - x = b at *
    positivity
  rw [certN2_1 x]
  have ha : 0 ≤ x - (1 / 2) := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - (1 / 2) = a at *
  generalize 1 - x = b at *
  positivity

lemma certF2_0 (x : ℝ) :
    pF x (-1813 / 100000) (12691 / 50000) - (2489533 / 1000) =
      (5592306040963072 / 36125) * (x - 0) ^ 0 * ((1 / 2) - x) ^ 21 + (17386341311184896 / 7225) * (x - 0) ^ 1 * ((1 / 2) - x) ^ 20 + (126613507439591424 / 7225) * (x - 0) ^ 2 * ((1 / 2) - x) ^ 19 + (14306299634221252608 / 180625) * (x - 0) ^ 3 * ((1 / 2) - x) ^ 18 + (2634686926354669568 / 10625) * (x - 0) ^ 4 * ((1 / 2) - x) ^ 17 + (512994049374397288448 / 903125) * (x - 0) ^ 5 * ((1 / 2) - x) ^ 16 + (177025246131051995136 / 180625) * (x - 0) ^ 6 * ((1 / 2) - x) ^ 15 + (46748342152615460096 / 36125) * (x - 0) ^ 7 * ((1 / 2) - x) ^ 14 + (1199540152024591401528 / 903125) * (x - 0) ^ 8 * ((1 / 2) - x) ^ 13 + (59169859777686922076 / 53125) * (x - 0) ^ 9 * ((1 / 2) - x) ^ 12 + (4056666609882538877592 / 4515625) * (x - 0) ^ 10 * ((1 / 2) - x) ^ 11 + (3996817103621634672136 / 4515625) * (x - 0) ^ 11 * ((1 / 2) - x) ^ 10 + (22872266413459665695483 / 22578125) * (x - 0) ^ 12 * ((1 / 2) - x) ^ 9 + (47556926486921959740863 / 45156250) * (x - 0) ^ 13 * ((1 / 2) - x) ^ 8 + (15858153377571414018601 / 18062500) * (x - 0) ^ 14 * ((1 / 2) - x) ^ 7 + (4098368613638400907597 / 7225000) * (x - 0) ^ 15 * ((1 / 2) - x) ^ 6 + (1621843613459458869411 / 5780000) * (x - 0) ^ 16 * ((1 / 2) - x) ^ 5 + (1209323485112222293751 / 11560000) * (x - 0) ^ 17 * ((1 / 2) - x) ^ 4 + (329931001025259601909 / 11560000) * (x - 0) ^ 18 * ((1 / 2) - x) ^ 3 + (623330573360051233619 / 115600000) * (x - 0) ^ 19 * ((1 / 2) - x) ^ 2 + (58436956510321519479 / 92480000) * (x - 0) ^ 20 * ((1 / 2) - x) ^ 1 + (1282357839932006303 / 36992000) * (x - 0) ^ 21 * ((1 / 2) - x) ^ 0 := by
  simp only [pF, e0F, e1F, e2F]
  ring

lemma certF2_1 (x : ℝ) :
    pF x (-1813 / 100000) (12691 / 50000) - (2489533 / 1000) =
      (1282357839932006303 / 36992000) * (x - (1 / 2)) ^ 0 * (1 - x) ^ 21 + (1190790885664674099 / 1445000) * (x - (1 / 2)) ^ 1 * (1 - x) ^ 20 + (15701059965668997133 / 1700000) * (x - (1 / 2)) ^ 2 * (1 - x) ^ 19 + (1877635317590779232033 / 28900000) * (x - (1 / 2)) ^ 3 * (1 - x) ^ 18 + (273826956193318927631 / 850000) * (x - (1 / 2)) ^ 4 * (1 - x) ^ 17 + (8658929606811199392383 / 7225000) * (x - (1 / 2)) ^ 5 * (1 - x) ^ 16 + (25112315659732812043881 / 7225000) * (x - (1 / 2)) ^ 6 * (1 - x) ^ 15 + (72775912543054321432667 / 9031250) * (x - (1 / 2)) ^ 7 * (1 - x) ^ 14 + (685953774707925682140243 / 45156250) * (x - (1 / 2)) ^ 8 * (1 - x) ^ 13 + (531744930617954631250956 / 22578125) * (x - (1 / 2)) ^ 9 * (1 - x) ^ 12 + (682931941974044766968726 / 22578125) * (x - (1 / 2)) ^ 10 * (1 - x) ^ 11 + (145864275612453675851008 / 4515625) * (x - (1 / 2)) ^ 11 * (1 - x) ^ 10 + (25921024082377339433772 / 903125) * (x - (1 / 2)) ^ 12 * (1 - x) ^ 9 + (477841201735000090126496 / 22578125) * (x - (1 / 2)) ^ 13 * (1 - x) ^ 8 + (290634212045766570801184 / 22578125) * (x - (1 / 2)) ^ 14 * (1 - x) ^ 7 + (144298604974542895993984 / 22578125) * (x - (1 / 2)) ^ 15 * (1 - x) ^ 6 + (11509106154628964682816 / 4515625) * (x - (1 / 2)) ^ 16 * (1 - x) ^ 5 + (3597218820348046314496 / 4515625) * (x - (1 / 2)) ^ 17 * (1 - x) ^ 4 + (4241585588863595398656 / 22578125) * (x - (1 / 2)) ^ 18 * (1 - x) ^ 3 + (708928256105990764544 / 22578125) * (x - (1 / 2)) ^ 19 * (1 - x) ^ 2 + (74719755767413668864 / 22578125) * (x - (1 / 2)) ^ 20 * (1 - x) ^ 1 + (515443229196288 / 3125) * (x - (1 / 2)) ^ 21 * (1 - x) ^ 0 := by
  simp only [pF, e0F, e1F, e2F]
  ring

lemma pF2_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pF x (-1813 / 100000) (12691 / 50000) - (2489533 / 1000) := by
  rcases le_total x (1 / 2) with hs0 | hs0
  · rw [certF2_0 x]
    have ha : 0 ≤ x - 0 := by linarith
    have hb : 0 ≤ (1 / 2) - x := by linarith
    generalize x - 0 = a at *
    generalize (1 / 2) - x = b at *
    positivity
  rw [certF2_1 x]
  have ha : 0 ≤ x - (1 / 2) := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - (1 / 2) = a at *
  generalize 1 - x = b at *
  positivity

lemma pF2_pos (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 < pF x (-1813 / 100000) (12691 / 50000) := by
  have := pF2_cert x h0 h1
  linarith

lemma certR2_0 (x : ℝ) :
    pR x (-1813 / 100000) (12691 / 50000) =
      (234014929218576000 / 83521) * (x - 0) ^ 0 * (1 - x) ^ 42 + (9058391860138536960 / 83521) * (x - 0) ^ 1 * (1 - x) ^ 41 + (856067739694194384192 / 417605) * (x - 0) ^ 2 * (1 - x) ^ 40 + (2106633339272214832512 / 83521) * (x - 0) ^ 3 * (1 - x) ^ 39 + (474320692371201267563706 / 2088025) * (x - 0) ^ 4 * (1 - x) ^ 38 + (3332832319627466344188042 / 2088025) * (x - 0) ^ 5 * (1 - x) ^ 37 + (95077029004494708071780322 / 10440125) * (x - 0) ^ 6 * (1 - x) ^ 36 + (1810547889967083050022666693 / 41760500) * (x - 0) ^ 7 * (1 - x) ^ 35 + (58680861846752059298807712423 / 334084000) * (x - 0) ^ 8 * (1 - x) ^ 34 + (513302231886644662148876894847 / 835210000) * (x - 0) ^ 9 * (1 - x) ^ 33 + (313796334287051230779256398099 / 167042000) * (x - 0) ^ 10 * (1 - x) ^ 32 + (84553054418308395246632132482431 / 16704200000) * (x - 0) ^ 11 * (1 - x) ^ 31 + (1618419788084537000149225937813061 / 133633600000) * (x - 0) ^ 12 * (1 - x) ^ 30 + (406902172004725428268819914036477 / 15721600000) * (x - 0) ^ 13 * (1 - x) ^ 29 + (6633630155341217436542739496711209 / 133633600000) * (x - 0) ^ 14 * (1 - x) ^ 28 + (91705631348328292421746287640489863 / 1069068800000) * (x - 0) ^ 15 * (1 - x) ^ 27 + (4583234408811391145825291753480339421 / 34210201600000) * (x - 0) ^ 16 * (1 - x) ^ 26 + (4053447906036399934038427573013893017 / 21381376000000) * (x - 0) ^ 17 * (1 - x) ^ 25 + (10413536626907461322252689626391292823 / 42762752000000) * (x - 0) ^ 18 * (1 - x) ^ 24 + (3039850124289334390365341190131184753 / 10690688000000) * (x - 0) ^ 19 * (1 - x) ^ 23 + (129177833425771150830588843796523349027 / 427627520000000) * (x - 0) ^ 20 * (1 - x) ^ 22 + (3122934384268764262995932382101156031 / 10690688000000) * (x - 0) ^ 21 * (1 - x) ^ 21 + (34361937249930755012632168831815332853 / 133633600000000) * (x - 0) ^ 22 * (1 - x) ^ 20 + (110088287442007326241445584967748458139 / 534534400000000) * (x - 0) ^ 23 * (1 - x) ^ 19 + (3206637415053210696805513144354273439193 / 21381376000000000) * (x - 0) ^ 24 * (1 - x) ^ 18 + (2070634075111676694716959011859515843 / 20880250000000) * (x - 0) ^ 25 * (1 - x) ^ 17 + (63546776596799049172313902817279543073 / 1069068800000000) * (x - 0) ^ 26 * (1 - x) ^ 16 + (17226544574603403879933888251388950967 / 534534400000000) * (x - 0) ^ 27 * (1 - x) ^ 15 + (33698856327995220670207131693210899073 / 2138137600000000) * (x - 0) ^ 28 * (1 - x) ^ 14 + (4629949202461265601380477115822553593 / 668168000000000) * (x - 0) ^ 29 * (1 - x) ^ 13 + (857603253070086556573347290488632663 / 314432000000000) * (x - 0) ^ 30 * (1 - x) ^ 12 + (63896469932226085041873554304089439 / 66816800000000) * (x - 0) ^ 31 * (1 - x) ^ 11 + (126926936393661360146069193562629339 / 427627520000000) * (x - 0) ^ 32 * (1 - x) ^ 10 + (43259717327194893886655705382220599 / 534534400000000) * (x - 0) ^ 33 * (1 - x) ^ 9 + (102619421815092509363349069024810261 / 5345344000000000) * (x - 0) ^ 34 * (1 - x) ^ 8 + (10459511818294506440619869199854067 / 2672672000000000) * (x - 0) ^ 35 * (1 - x) ^ 7 + (721198203892985138268972900588903 / 1069068800000000) * (x - 0) ^ 36 * (1 - x) ^ 6 + (51439770203538141570894805496091 / 534534400000000) * (x - 0) ^ 37 * (1 - x) ^ 5 + (235714575403429631701637199411 / 21381376000000) * (x - 0) ^ 38 * (1 - x) ^ 4 + (648585539034665217641656562841 / 668168000000000) * (x - 0) ^ 39 * (1 - x) ^ 3 + (1310745260899143904708066000173 / 21381376000000000) * (x - 0) ^ 40 * (1 - x) ^ 2 + (11338664604543560923083 / 4624000000) * (x - 0) ^ 41 * (1 - x) ^ 1 + (2309360340879687 / 50000) * (x - 0) ^ 42 * (1 - x) ^ 0 := by
  simp only [pR, e0R, e1R, e2R]
  ring

lemma pR2_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pR x (-1813 / 100000) (12691 / 50000) := by
  rw [certR2_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma interp {p : ℝ → ℝ → ℝ → ℝ} (hp : ∀ x A B, p x A B = p x 0 0 + A * (p x 1 0 - p x 0 0)
      + B * (p x 0 1 - p x 0 0)) (x A : ℝ) :
    p x A ((-464 / 409) * A + (4770003 / 20450000)) = (((-1813 / 100000) - A) * (50000 / 409)) * p x (-2631 / 100000) (2631 / 10000)
      + (1 - (((-1813 / 100000) - A) * (50000 / 409))) * p x (-1813 / 100000) (12691 / 50000) := by
  rw [hp x A, hp x (-2631 / 100000), hp x (-1813 / 100000)]
  ring

lemma pN_affine (x A B : ℝ) : pN x A B = pN x 0 0 + A * (pN x 1 0 - pN x 0 0)
    + B * (pN x 0 1 - pN x 0 0) := by
  simp only [pN]; ring

lemma pF_affine (x A B : ℝ) : pF x A B = pF x 0 0 + A * (pF x 1 0 - pF x 0 0)
    + B * (pF x 0 1 - pF x 0 0) := by
  simp only [pF]; ring

lemma pR_affine (x A B : ℝ) : pR x A B = pR x 0 0 + A * (pR x 1 0 - pR x 0 0)
    + B * (pR x 0 1 - pR x 0 0) := by
  simp only [pR]; ring

section
variable {x A : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) (hA1 : (-2631 / 100000) ≤ A) (hA2 : A ≤ (-1813 / 100000))
include h0 h1 hA1 hA2

lemma pN_nonneg : 0 ≤ pN x A ((-464 / 409) * A + (4770003 / 20450000)) := by
  rw [interp pN_affine]
  have hm0 : 0 ≤ (((-1813 / 100000) - A) * (50000 / 409)) := by nlinarith
  have hm1 : 0 ≤ 1 - (((-1813 / 100000) - A) * (50000 / 409)) := by nlinarith
  have := pN1_cert x h0 h1
  have := pN2_cert x h0 h1
  positivity

lemma pR_nonneg : 0 ≤ pR x A ((-464 / 409) * A + (4770003 / 20450000)) := by
  rw [interp pR_affine]
  have hm0 : 0 ≤ (((-1813 / 100000) - A) * (50000 / 409)) := by nlinarith
  have hm1 : 0 ≤ 1 - (((-1813 / 100000) - A) * (50000 / 409)) := by nlinarith
  have := pR1_cert x h0 h1
  have := pR2_cert x h0 h1
  positivity

lemma pF_pos : 0 < pF x A ((-464 / 409) * A + (4770003 / 20450000)) := by
  rw [interp pF_affine]
  have hm0 : 0 ≤ (((-1813 / 100000) - A) * (50000 / 409)) := by nlinarith
  have hm1 : 0 ≤ 1 - (((-1813 / 100000) - A) * (50000 / 409)) := by nlinarith
  have e1 := pF1_pos x h0 h1
  have e2 := pF2_pos x h0 h1
  rcases hm0.lt_or_eq with h | h
  · have := mul_pos h e1
    have := mul_nonneg hm1 e2.le
    linarith
  · rw [← h]
    simp only [zero_mul, sub_zero, one_mul, zero_add]
    exact e2

end

lemma qx_eq (T : ℝ) : qP.eval T = 1000 - 820 * (T ^ 2) + 485 * (T ^ 2) ^ 2 - 446 * (T ^ 2) ^ 3 + 289 * (T ^ 2) ^ 4 - 129 * (T ^ 2) ^ 5 := by
  rw [qP_eval]
  ring

lemma certQlo (x : ℝ) : 1000 - 820 * x + 485 * x ^ 2 - 446 * x ^ 3 + 289 * x ^ 4 - 129 * x ^ 5 - 378 = 622 * (x - 0) ^ 0 * (1 - x) ^ 5 + 2290 * (x - 0) ^ 1 * (1 - x) ^ 4 + 3425 * (x - 0) ^ 2 * (1 - x) ^ 3 + 2309 * (x - 0) ^ 3 * (1 - x) ^ 2 + 682 * (x - 0) ^ 4 * (1 - x) ^ 1 + 1 * (x - 0) ^ 5 * (1 - x) ^ 0 := by
  ring

lemma certQhi (x : ℝ) : 1001 - (1000 - 820 * x + 485 * x ^ 2 - 446 * x ^ 3 + 289 * x ^ 4 - 129 * x ^ 5) = 1 * (x - 0) ^ 0 * (1 - x) ^ 5 + 825 * (x - 0) ^ 1 * (1 - x) ^ 4 + 2805 * (x - 0) ^ 2 * (1 - x) ^ 3 + 3921 * (x - 0) ^ 3 * (1 - x) ^ 2 + 2433 * (x - 0) ^ 4 * (1 - x) ^ 1 + 622 * (x - 0) ^ 5 * (1 - x) ^ 0 := by
  ring

lemma qP_bounds (T : ℝ) (hT : T ^ 2 ≤ 1) : 378 ≤ qP.eval T ∧ qP.eval T ≤ 1001 := by
  rw [qx_eq]
  have hx0 : 0 ≤ T ^ 2 := sq_nonneg T
  generalize T ^ 2 = x at *
  have c1 := certQlo x
  have c2 := certQhi x
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  have p1 : 0 ≤ 622 * (x - 0) ^ 0 * (1 - x) ^ 5 + 2290 * (x - 0) ^ 1 * (1 - x) ^ 4 + 3425 * (x - 0) ^ 2 * (1 - x) ^ 3 + 2309 * (x - 0) ^ 3 * (1 - x) ^ 2 + 682 * (x - 0) ^ 4 * (1 - x) ^ 1 + 1 * (x - 0) ^ 5 * (1 - x) ^ 0 := by
    generalize x - 0 = a at *
    generalize 1 - x = b at *
    positivity
  have p2 : 0 ≤ 1 * (x - 0) ^ 0 * (1 - x) ^ 5 + 825 * (x - 0) ^ 1 * (1 - x) ^ 4 + 2805 * (x - 0) ^ 2 * (1 - x) ^ 3 + 3921 * (x - 0) ^ 3 * (1 - x) ^ 2 + 2433 * (x - 0) ^ 4 * (1 - x) ^ 1 + 622 * (x - 0) ^ 5 * (1 - x) ^ 0 := by
    generalize x - 0 = a at *
    generalize 1 - x = b at *
    positivity
  constructor <;> linarith

lemma qP_pos (c t : ℝ) : 0 < qP.eval (Th c t) := by
  have := (qP_bounds (Th c t) (Th_sq_lt c t).le).1
  linarith

def aW (c : ℝ) : ℝ → ℝ := fun t => 680 / c * Real.cosh (c * t) / qP.eval (Th c t)

lemma r_bound (y : ℝ) (h0 : 0 ≤ y) (h1 : y ≤ 1) : |(81977 / 256) + (-7661 / 128) * y ^ 1 + (7859 / 160) * y ^ 2 + (-1729 / 80) * y ^ 3 + (129 / 10) * y ^ 4| ≤ (593543 / 1280) := by
  have p1 : 0 ≤ y ^ 1 := pow_nonneg h0 1
  have q1 : y ^ 1 ≤ 1 := pow_le_one₀ h0 h1
  have p2 : 0 ≤ y ^ 2 := pow_nonneg h0 2
  have q2 : y ^ 2 ≤ 1 := pow_le_one₀ h0 h1
  have p3 : 0 ≤ y ^ 3 := pow_nonneg h0 3
  have q3 : y ^ 3 ≤ 1 := pow_le_one₀ h0 h1
  have p4 : 0 ≤ y ^ 4 := pow_nonneg h0 4
  have q4 : y ^ 4 ≤ 1 := pow_le_one₀ h0 h1
  rw [abs_le]
  constructor <;> linarith

section
variable {c : ℝ} (hc : 0 < c)
include hc

lemma aW_ge_cosh (t : ℝ) : 680 / 1001 / c * Real.cosh (c * t) ≤ aW c t := by
  have hq := qP_bounds (Th c t) (Th_sq_lt c t).le
  have hC := Real.cosh_pos (c * t)
  unfold aW
  rw [show 680 / 1001 / c * Real.cosh (c * t) = 680 / c * Real.cosh (c * t) / 1001 by
    field_simp]
  exact div_le_div_of_nonneg_left (by positivity) (by linarith) hq.2

lemma aW_ge (t : ℝ) : 680 / 1001 / c ≤ aW c t := by
  have h := aW_ge_cosh hc t
  have h1 := Real.one_le_cosh (c * t)
  have h0 : 0 < 680 / 1001 / c := by positivity
  nlinarith

lemma aW_pos (t : ℝ) : 0 < aW c t := lt_of_lt_of_le (by positivity) (aW_ge hc t)

lemma contDiff_aW : ContDiff ℝ ∞ (aW c) := by
  have hT := contDiff_Th c
  have e : (fun t => qP.eval (Th c t)) = fun t => 1000 - 820 * Th c t ^ 2 + 485 * Th c t ^ 4 - 446 * Th c t ^ 6 + 289 * Th c t ^ 8 - 129 * Th c t ^ 10 :=
    funext fun t => qP_eval _
  have hq : ContDiff ℝ ∞ (fun t => qP.eval (Th c t)) := by
    rw [e]
    fun_prop
  exact (contDiff_const.mul (contDiff_cosh_mul c)).div hq (fun t => (qP_pos c t).ne')

lemma hasDerivAt_aW (t : ℝ) :
    HasDerivAt (aW c) (c * (n1P.eval (Th c t) / qP.eval (Th c t)) * aW c t) t := by
  have hq := (qP_pos c t).ne'
  have hC := (Real.cosh_pos (c * t)).ne'
  have h := ((hasDerivAt_cosh_mul c t).const_mul (680 / c)).div
    (hasDerivAt_evalTh qP c t) hq
  unfold aW
  refine h.congr_deriv ?_
  simp only [n1P, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
    Polynomial.eval_one, Polynomial.eval_pow]
  unfold Th
  field_simp

lemma hub_aW : hub (aW c) = fun t => c ^ 1 * (n1P.eval (Th c t) / qP.eval (Th c t) ^ (0 + 1)) := by
  funext t
  unfold hub
  rw [(hasDerivAt_aW hc t).deriv]
  have := (aW_pos hc t).ne'
  field_simp
  simp

end

lemma deriv_cratTh (n : Polynomial ℝ) (k m : ℕ) (c : ℝ) :
    deriv (fun t => c ^ m * (n.eval (Th c t) / qP.eval (Th c t) ^ (k + 1)))
      = fun t => c ^ (m + 1) * ((dnum n qP k).eval (Th c t) / qP.eval (Th c t) ^ (k + 2)) := by
  funext t
  refine (((hasDerivAt_ratTh n qP k c t (qP_pos c t).ne').const_mul (c ^ m)).congr_deriv ?_).deriv
  ring

lemma d1_aW {c : ℝ} (hc : 0 < c) :
    deriv (hub (aW c)) = fun t => c ^ 2 * (n2P.eval (Th c t) / qP.eval (Th c t) ^ (1 + 1)) := by
  rw [hub_aW hc, deriv_cratTh]
  rfl

lemma d2_aW {c : ℝ} (hc : 0 < c) :
    deriv (deriv (hub (aW c))) = fun t => c ^ 3 * (n3P.eval (Th c t) / qP.eval (Th c t) ^ (2 + 1)) := by
  rw [d1_aW hc, deriv_cratTh]
  rfl

lemma d3_aW {c : ℝ} (hc : 0 < c) :
    deriv (deriv (deriv (hub (aW c)))) = fun t => c ^ 4 * (n4P.eval (Th c t) / qP.eval (Th c t) ^ 4) := by
  rw [d2_aW hc, deriv_cratTh]
  rfl

lemma u_aW {c : ℝ} (hc : 0 < c) (t : ℝ) :
    1 / aW c t ^ 2 = c ^ 2 / 462400 * (1 - Th c t ^ 2) * qP.eval (Th c t) ^ 2 := by
  have hq := (qP_pos c t).ne'
  have hC := (Real.cosh_pos (c * t)).ne'
  rw [one_sub_Th_sq]
  unfold aW
  field_simp
  ring

lemma N_aW {c : ℝ} (hc : 0 < c) (α β t : ℝ) :
    rA (-α) (-β) (aW c) t - qA (-α) (-β) (aW c) t
      = c ^ 2 * EN (α * c ^ 2) (β * c ^ 2) (Th c t) (qP.eval (Th c t)) (n1P.eval (Th c t))
        (n2P.eval (Th c t)) (n3P.eval (Th c t)) (n4P.eval (Th c t)) / qP.eval (Th c t) ^ 4 := by
  have hq := (qP_pos c t).ne'
  simp only [rA, qA, piE, sigE, h1A, h1A1, h3A]
  rw [d3_aW hc, d2_aW hc, d1_aW hc, hub_aW hc, u_aW hc]
  simp only [EN]
  field_simp
  ring

lemma R_aW {c : ℝ} (hc : 0 < c) (α β t : ℝ) :
    rA (-α) (-β) (aW c) t
      = c ^ 2 * ER (α * c ^ 2) (β * c ^ 2) (Th c t) (qP.eval (Th c t)) (n1P.eval (Th c t))
        (n2P.eval (Th c t)) (n3P.eval (Th c t)) / qP.eval (Th c t) ^ 4 := by
  have hq := (qP_pos c t).ne'
  simp only [rA, piE, h1A1]
  rw [d2_aW hc, d1_aW hc, hub_aW hc, u_aW hc]
  simp only [ER]
  field_simp
  ring

lemma F_aW {c : ℝ} (hc : 0 < c) (α β t : ℝ) :
    1 - α / 3 * scalH (aW c) t - 4 * β * ((hub (aW c) t ^ 2 + 1 / aW c t ^ 2) / 2)
      = EF (α * c ^ 2) (β * c ^ 2) (Th c t) (qP.eval (Th c t)) (n1P.eval (Th c t))
        (n2P.eval (Th c t)) / qP.eval (Th c t) ^ 2 := by
  have hq := (qP_pos c t).ne'
  simp only [scalH]
  rw [d1_aW hc, hub_aW hc, u_aW hc]
  simp only [EF]
  field_simp
  ring

section
variable {c α β : ℝ} (hc : 0 < c) (hA1 : (-2631 / 100000) ≤ α * c ^ 2) (hA2 : α * c ^ 2 ≤ (-1813 / 100000))
  (hB : β * c ^ 2 = (-464 / 409) * (α * c ^ 2) + (4770003 / 20450000))
include hc hA1 hA2 hB

lemma N_aW_nonneg (t : ℝ) : 0 ≤ rA (-α) (-β) (aW c) t - qA (-α) (-β) (aW c) t := by
  rw [N_aW hc, EN_eq, hB]
  have hx := Th_sq_lt c t
  have := pN_nonneg (sq_nonneg (Th c t)) hx.le hA1 hA2
  have := qP_pos c t
  have : 0 < 1 - Th c t ^ 2 := by linarith
  positivity

lemma R_aW_nonneg (t : ℝ) : 0 ≤ rA (-α) (-β) (aW c) t := by
  rw [R_aW hc, ER_eq, hB]
  have hx := Th_sq_lt c t
  have := pR_nonneg (sq_nonneg (Th c t)) hx.le hA1 hA2
  have := qP_pos c t
  positivity

lemma F_aW_pos (t : ℝ) :
    0 < 1 - α / 3 * scalH (aW c) t - 4 * β * ((hub (aW c) t ^ 2 + 1 / aW c t ^ 2) / 2) := by
  rw [F_aW hc, EF_eq, hB]
  have hx := Th_sq_lt c t
  have := pF_pos (sq_nonneg (Th c t)) hx.le hA1 hA2
  have := qP_pos c t
  positivity

end

def etaW (c : ℝ) (t : ℝ) : ℝ :=
  1 / 680 * ((174023 / 256) * Real.arctan (Real.sinh (c * t))
    + Th c t * (Real.cosh (c * t))⁻¹ * ((81977 / 256) + (-7661 / 128) * Th c t ^ 2 + (7859 / 160) * Th c t ^ 4 + (-1729 / 80) * Th c t ^ 6 + (129 / 10) * Th c t ^ 8))

lemma etaW_neg (c t : ℝ) : etaW c (-t) = -etaW c t := by
  unfold etaW Th
  simp only [mul_neg, Real.sinh_neg, Real.cosh_neg, Real.arctan_neg]
  ring

section
variable {c : ℝ} (hc : 0 < c)
include hc

lemma hasDerivAt_etaW (t : ℝ) : HasDerivAt (etaW c) (1 / aW c t) t := by
  have hC := (Real.cosh_pos (c * t)).ne'
  have hq := (qP_pos c t).ne'
  have hA : HasDerivAt (fun t => Real.arctan (Real.sinh (c * t))) (c * (Real.cosh (c * t))⁻¹) t := by
    have h2 := (Real.hasDerivAt_arctan (Real.sinh (c * t))).comp t (hasDerivAt_sinh_mul c t)
    refine h2.congr_deriv ?_
    have e : 1 + Real.sinh (c * t) ^ 2 = Real.cosh (c * t) ^ 2 := by rw [Real.cosh_sq]; ring
    rw [e]
    field_simp
  have hS : HasDerivAt (fun t => (Real.cosh (c * t))⁻¹) (-(c * Th c t * (Real.cosh (c * t))⁻¹)) t := by
    refine ((hasDerivAt_cosh_mul c t).inv hC).congr_deriv ?_
    unfold Th
    field_simp
  have hT := hasDerivAt_Th c t
  have hr := (((((hasDerivAt_const t ((81977 / 256) : ℝ)).add ((hT.pow 2).const_mul ((-7661 / 128) : ℝ))).add ((hT.pow 4).const_mul ((7859 / 160) : ℝ))).add ((hT.pow 6).const_mul ((-1729 / 80) : ℝ))).add ((hT.pow 8).const_mul ((129 / 10) : ℝ)))
  have h := ((hA.const_mul (174023 / 256)).add ((hT.mul hS).mul hr)).const_mul (1 / 680)
  unfold etaW
  refine h.congr_deriv ?_
  simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat,
    show (2 : ℕ) - 1 = 1 from rfl, show (4 : ℕ) - 1 = 3 from rfl, show (6 : ℕ) - 1 = 5 from rfl, show (8 : ℕ) - 1 = 7 from rfl, pow_one]
  unfold aW
  rw [qP_eval]
  field_simp
  ring

lemma etaW_mono : Monotone (etaW c) :=
  monotone_of_deriv_nonneg (fun t => (hasDerivAt_etaW hc t).differentiableAt)
    (fun t => by rw [(hasDerivAt_etaW hc t).deriv]; exact (one_div_pos.2 (aW_pos hc t)).le)

lemma etaW_tendsto : Tendsto (etaW c) atTop (𝓝 ((174023 / 174080) * (π / 2))) := by
  have h1 : Tendsto (fun t => Real.arctan (Real.sinh (c * t))) atTop (𝓝 (π / 2)) :=
    (tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds).comp (tendsto_sinh_mul hc)
  have hz : Tendsto (fun t => (593543 / 1280) * (Real.cosh (c * t))⁻¹) atTop (𝓝 0) := by
    simpa using ((tendsto_cosh_mul hc).inv_tendsto_atTop).const_mul ((593543 / 1280) : ℝ)
  have h2 : Tendsto (fun t => Th c t * (Real.cosh (c * t))⁻¹ * ((81977 / 256) + (-7661 / 128) * Th c t ^ 2 + (7859 / 160) * Th c t ^ 4 + (-1729 / 80) * Th c t ^ 6 + (129 / 10) * Th c t ^ 8)) atTop (𝓝 0) := by
    refine squeeze_zero_norm (fun t => ?_) hz
    have hT := Th_sq_lt c t
    have hTa := Th_abs c t
    have hC := Real.cosh_pos (c * t)
    have hr : |(81977 / 256) + (-7661 / 128) * Th c t ^ 2 + (7859 / 160) * Th c t ^ 4 + (-1729 / 80) * Th c t ^ 6 + (129 / 10) * Th c t ^ 8| ≤ (593543 / 1280) := by
      have e : ((81977 / 256) + (-7661 / 128) * Th c t ^ 2 + (7859 / 160) * Th c t ^ 4 + (-1729 / 80) * Th c t ^ 6 + (129 / 10) * Th c t ^ 8) = (81977 / 256) + (-7661 / 128) * (Th c t ^ 2) ^ 1 + (7859 / 160) * (Th c t ^ 2) ^ 2 + (-1729 / 80) * (Th c t ^ 2) ^ 3 + (129 / 10) * (Th c t ^ 2) ^ 4 := by ring
      rw [e]
      exact r_bound _ (sq_nonneg _) hT.le
    rw [Real.norm_eq_abs, abs_mul, abs_mul, abs_of_pos (inv_pos.2 hC)]
    have hi : 0 < (Real.cosh (c * t))⁻¹ := inv_pos.2 hC
    calc |Th c t| * (Real.cosh (c * t))⁻¹ * |(81977 / 256) + (-7661 / 128) * Th c t ^ 2 + (7859 / 160) * Th c t ^ 4 + (-1729 / 80) * Th c t ^ 6 + (129 / 10) * Th c t ^ 8|
        ≤ 1 * (Real.cosh (c * t))⁻¹ * (593543 / 1280) := by gcongr
      _ = (593543 / 1280) * (Real.cosh (c * t))⁻¹ := by ring
  have h := ((h1.const_mul (174023 / 256)).add h2).const_mul (1 / 680)
  have e : ((174023 / 174080) * (π / 2) : ℝ) = 1 / 680 * ((174023 / 256) * (π / 2) + 0) := by ring
  rw [e]
  exact h

lemma etaW_le (t : ℝ) : etaW c t ≤ (174023 / 174080) * (π / 2) :=
  (etaW_mono hc).ge_of_tendsto (etaW_tendsto hc) t

lemma etaW_abs (t : ℝ) : |etaW c t| ≤ (174023 / 174080) * (π / 2) := by
  have h1 := etaW_le hc t
  have h2 := etaW_le hc (-t)
  rw [etaW_neg] at h2
  rw [abs_le]
  constructor <;> linarith

lemma lipschitz_etaW : LipschitzWith ⟨1001 * c / 680, by positivity⟩ (etaW c) := by
  refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hasDerivAt_etaW hc t).differentiableAt)
    (fun t => ?_)
  rw [(hasDerivAt_etaW hc t).deriv]
  have ha := aW_pos hc t
  have hg := aW_ge hc t
  have h3 : ‖1 / aW c t‖ ≤ 1001 * c / 680 := by
    rw [Real.norm_eq_abs, abs_of_pos (one_div_pos.2 ha), div_le_iff₀ ha]
    have h5 : 1001 * c / 680 * (680 / 1001 / c) = 1 := by field_simp
    nlinarith [mul_le_mul_of_nonneg_left hg (by positivity : (0:ℝ) ≤ 1001 * c / 680)]
  exact_mod_cast h3

lemma aW_atTop : Tendsto (aW c) atTop atTop :=
  tendsto_atTop_mono (aW_ge_cosh hc) ((tendsto_cosh_mul hc).const_mul_atTop (by positivity))

lemma aW_atBot : Tendsto (aW c) atBot atTop :=
  tendsto_atTop_mono (aW_ge_cosh hc) ((tendsto_cosh_mul_atBot hc).const_mul_atTop (by positivity))

lemma hub_aW_bound : ∃ C, ∀ t, |hub (aW c) t| ≤ C := by
  obtain ⟨M, hM⟩ := poly_bound n1P
  refine ⟨c * (M / 378), fun t => ?_⟩
  have hq := qP_bounds (Th c t) (Th_sq_lt c t).le
  have h1 := hM (Th c t) (Th_abs c t)
  have hM0 : 0 ≤ M := (abs_nonneg _).trans h1
  rw [hub_aW hc]
  simp only [pow_one, zero_add]
  rw [abs_mul, abs_of_pos hc, abs_div, abs_of_pos (by linarith : (0:ℝ) < qP.eval (Th c t))]
  exact mul_le_mul_of_nonneg_left (div_le_div₀ hM0 h1 (by norm_num) hq.1) hc.le

lemma Y_aW_bound : ∃ C, ∀ t, |deriv (hub (aW c)) t - 1 / aW c t ^ 2| ≤ C := by
  obtain ⟨M, hM⟩ := poly_bound n2P
  refine ⟨c ^ 2 * (M / 378 ^ 2) + (1001 * c / 680) ^ 2, fun t => ?_⟩
  have hq := qP_bounds (Th c t) (Th_sq_lt c t).le
  have h1 := hM (Th c t) (Th_abs c t)
  have hM0 : 0 ≤ M := (abs_nonneg _).trans h1
  have ha := aW_pos hc t
  have hg := aW_ge hc t
  have hu : |1 / aW c t ^ 2| ≤ (1001 * c / 680) ^ 2 := by
    rw [abs_of_pos (by positivity), one_div, ← inv_pow]
    have : (aW c t)⁻¹ ≤ 1001 * c / 680 := by
      rw [inv_le_comm₀ ha (by positivity)]
      have e : (1001 * c / 680)⁻¹ = 680 / 1001 / c := by field_simp
      rw [e]; exact hg
    exact pow_le_pow_left₀ (inv_pos.2 ha).le this 2
  have hd : |deriv (hub (aW c)) t| ≤ c ^ 2 * (M / 378 ^ 2) := by
    rw [d1_aW hc]
    simp only
    rw [abs_mul, abs_of_pos (by positivity), abs_div,
      abs_of_pos (pow_pos (by linarith : (0:ℝ) < qP.eval (Th c t)) _)]
    refine mul_le_mul_of_nonneg_left (div_le_div₀ hM0 h1 (by norm_num) ?_) (by positivity)
    exact pow_le_pow_left₀ (by norm_num) hq.1 _
  calc |deriv (hub (aW c)) t - 1 / aW c t ^ 2|
      ≤ |deriv (hub (aW c)) t| + |1 / aW c t ^ 2| := abs_sub _ _
    _ ≤ _ := add_le_add hd hu

end

end Plo

namespace Pmid

/-- `q(T)` of profile `Pmid` (ratio `14 ≤ β/|α| ≤ 20`). -/
def qP : Polynomial ℝ :=
  1000 - 558 * Polynomial.X ^ 2 + 223 * Polynomial.X ^ 4 - 195 * Polynomial.X ^ 6 + 109 * Polynomial.X ^ 8 - 57 * Polynomial.X ^ 10

def n1P : Polynomial ℝ :=
  Polynomial.X * qP - (1 - Polynomial.X ^ 2) * Polynomial.derivative qP

def n2P : Polynomial ℝ := dnum n1P qP 0
def n3P : Polynomial ℝ := dnum n2P qP 1
def n4P : Polynomial ℝ := dnum n3P qP 2

lemma qP_eval (T : ℝ) : qP.eval T = 1000 - 558 * T ^ 2 + 223 * T ^ 4 - 195 * T ^ 6 + 109 * T ^ 8 - 57 * T ^ 10 := by
  simp [qP]

lemma dqP_eval (T : ℝ) : (Polynomial.derivative qP).eval T = -1116 * T + 892 * T ^ 3 - 1170 * T ^ 5 + 872 * T ^ 7 - 570 * T ^ 9 := by
  simp [qP]
  ring

lemma n1P_eval (T : ℝ) : n1P.eval T = 2116 * T - 2566 * T ^ 3 + 2285 * T ^ 5 - 2237 * T ^ 7 + 1551 * T ^ 9 - 627 * T ^ 11 := by
  simp [n1P, qP]
  ring

lemma dn1P_eval (T : ℝ) : (Polynomial.derivative n1P).eval T = 2116 - 7698 * T ^ 2 + 11425 * T ^ 4 - 15659 * T ^ 6 + 13959 * T ^ 8 - 6897 * T ^ 10 := by
  simp [n1P, qP]
  ring

lemma n2P_eval (T : ℝ) : n2P.eval T = 2116000 - 8633272 * T ^ 2 + 17958496 * T ^ 4 - 28289996 * T ^ 6 + 34442939 * T ^ 8 - 29116373 * T ^ 10 + 15065551 * T ^ 12 - 4534369 * T ^ 14 + 1388881 * T ^ 16 - 514479 * T ^ 18 + 152361 * T ^ 20 - 35739 * T ^ 22 := by
  simp only [n2P, dnum, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_add,
    Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_natCast,
    qP_eval, dqP_eval, n1P_eval, dn1P_eval]
  push_cast
  ring

lemma dn2P_eval (T : ℝ) : (Polynomial.derivative n2P).eval T = -17266544 * T + 71833984 * T ^ 3 - 169739976 * T ^ 5 + 275543512 * T ^ 7 - 291163730 * T ^ 9 + 180786612 * T ^ 11 - 63481166 * T ^ 13 + 22222096 * T ^ 15 - 9260622 * T ^ 17 + 3047220 * T ^ 19 - 786258 * T ^ 21 := by
  have h : n2P = Polynomial.C 2116000 * Polynomial.X ^ 0
      - Polynomial.C 8633272 * Polynomial.X ^ 2
      + Polynomial.C 17958496 * Polynomial.X ^ 4
      - Polynomial.C 28289996 * Polynomial.X ^ 6
      + Polynomial.C 34442939 * Polynomial.X ^ 8
      - Polynomial.C 29116373 * Polynomial.X ^ 10
      + Polynomial.C 15065551 * Polynomial.X ^ 12
      - Polynomial.C 4534369 * Polynomial.X ^ 14
      + Polynomial.C 1388881 * Polynomial.X ^ 16
      - Polynomial.C 514479 * Polynomial.X ^ 18
      + Polynomial.C 152361 * Polynomial.X ^ 20
      - Polynomial.C 35739 * Polynomial.X ^ 22 := by
    apply Polynomial.funext
    intro T
    rw [n2P_eval]
    simp
  rw [h]
  simp
  ring

lemma n3P_eval (T : ℝ) : n3P.eval T = -12543632000 * T + 70967940448 * T ^ 3 - 211661526512 * T ^ 5 + 423808202768 * T ^ 7 - 582392149504 * T ^ 9 + 524642648444 * T ^ 11 - 282461435254 * T ^ 13 + 66637253036 * T ^ 15 + 20976221894 * T ^ 17 - 29825938604 * T ^ 19 + 15333646624 * T ^ 21 - 3663364556 * T ^ 23 + 37381344 * T ^ 25 + 222221712 * T ^ 27 - 100843146 * T ^ 29 + 27447552 * T ^ 31 - 4074246 * T ^ 33 := by
  simp only [n3P, dnum, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_add,
    Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_natCast,
    qP_eval, dqP_eval, n2P_eval, dn2P_eval]
  push_cast
  ring

lemma dn3P_eval (T : ℝ) : (Polynomial.derivative n3P).eval T = -12543632000 + 212903821344 * T ^ 2 - 1058307632560 * T ^ 4 + 2966657419376 * T ^ 6 - 5241529345536 * T ^ 8 + 5771069132884 * T ^ 10 - 3671998658302 * T ^ 12 + 999558795540 * T ^ 14 + 356595772198 * T ^ 16 - 566692833476 * T ^ 18 + 322006579104 * T ^ 20 - 84257384788 * T ^ 22 + 934533600 * T ^ 24 + 5999986224 * T ^ 26 - 2924451234 * T ^ 28 + 850874112 * T ^ 30 - 134450118 * T ^ 32 := by
  have h : n3P = -Polynomial.C 12543632000 * Polynomial.X ^ 1
      + Polynomial.C 70967940448 * Polynomial.X ^ 3
      - Polynomial.C 211661526512 * Polynomial.X ^ 5
      + Polynomial.C 423808202768 * Polynomial.X ^ 7
      - Polynomial.C 582392149504 * Polynomial.X ^ 9
      + Polynomial.C 524642648444 * Polynomial.X ^ 11
      - Polynomial.C 282461435254 * Polynomial.X ^ 13
      + Polynomial.C 66637253036 * Polynomial.X ^ 15
      + Polynomial.C 20976221894 * Polynomial.X ^ 17
      - Polynomial.C 29825938604 * Polynomial.X ^ 19
      + Polynomial.C 15333646624 * Polynomial.X ^ 21
      - Polynomial.C 3663364556 * Polynomial.X ^ 23
      + Polynomial.C 37381344 * Polynomial.X ^ 25
      + Polynomial.C 222221712 * Polynomial.X ^ 27
      - Polynomial.C 100843146 * Polynomial.X ^ 29
      + Polynomial.C 27447552 * Polynomial.X ^ 31
      - Polynomial.C 4074246 * Polynomial.X ^ 33 := by
    apply Polynomial.funext
    intro T
    rw [n3P_eval]
    simp
  rw [h]
  simp
  ring

lemma n4P_eval (T : ℝ) : n4P.eval T = -12543632000000 + 190450720064000 * T ^ 2 - 1086644859018048 * T ^ 4 + 3573273261977216 * T ^ 6 - 7573118059584080 * T ^ 8 + 10462287804538896 * T ^ 10 - 8843197258727384 * T ^ 12 + 3166317376400288 * T ^ 14 + 2306090167132626 * T ^ 16 - 4549722017137888 * T ^ 18 + 3874400963664058 * T ^ 20 - 2101738677221520 * T ^ 22 + 707390100532858 * T ^ 24 - 93800120974384 * T ^ 26 - 45009031894254 * T ^ 28 + 36666130842176 * T ^ 30 - 13850115425354 * T ^ 32 + 3224553429888 * T ^ 34 - 582925439250 * T ^ 36 + 132730432560 * T ^ 38 - 32672938194 * T ^ 40 + 6258041856 * T ^ 42 - 696696066 * T ^ 44 := by
  simp only [n4P, dnum, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_add,
    Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_natCast,
    qP_eval, dqP_eval, n3P_eval, dn3P_eval]
  push_cast
  ring

def EN (A B T q n1 n2 n3 n4 : ℝ) : ℝ :=
  -A*T ^ 4*q ^ 8/83405440000 - A*T ^ 2*n1 ^ 2*q ^ 4/144400 + A*T ^ 2*n2*q ^ 4/144400 + A*T ^ 2*q ^ 8/41702720000 + A*n1 ^ 2*q ^ 4/144400 + 6*A*n1*n3 + 12*A*n2 ^ 2 - A*n2*q ^ 4/144400 + 2*A*n4 - A*q ^ 8/83405440000 - B*T ^ 4*q ^ 8/83405440000 + B*T ^ 2*n1 ^ 2*q ^ 4/144400 - B*T ^ 2*n2*q ^ 4/144400 + B*T ^ 2*q ^ 8/41702720000 + 4*B*n1 ^ 2*n2 - B*n1 ^ 2*q ^ 4/144400 + B*n2*q ^ 4/144400 - B*q ^ 8/83405440000 - T ^ 2*q ^ 6/288800 - 2*n2*q ^ 2 + q ^ 6/288800

def EF (A B T q n1 n2 : ℝ) : ℝ :=
  A*T ^ 2*q ^ 4/288800 - 4*A*n1 ^ 2 - 2*A*n2 - A*q ^ 4/288800 + B*T ^ 2*q ^ 4/288800 - 2*B*n1 ^ 2 - B*q ^ 4/288800 + q ^ 2

def ER (A B T q n1 n2 n3 : ℝ) : ℝ :=
  -3*A*T ^ 4*q ^ 8/333621760000 - 3*A*T ^ 2*n1 ^ 2*q ^ 4/288800 + 3*A*T ^ 2*q ^ 8/166810880000 - 18*A*n1 ^ 2*n2 + 3*A*n1 ^ 2*q ^ 4/288800 - 6*A*n1*n3 + 3*A*n2 ^ 2 - 3*A*q ^ 8/333621760000 - 3*B*T ^ 4*q ^ 8/333621760000 + 3*B*T ^ 2*n1 ^ 2*q ^ 4/288800 + 3*B*T ^ 2*q ^ 8/166810880000 - 3*B*n1 ^ 4 - 3*B*n1 ^ 2*q ^ 4/288800 - 3*B*q ^ 8/333621760000 - 3*T ^ 2*q ^ 6/577600 + 3*n1 ^ 2*q ^ 2 + 3*q ^ 6/577600

def e0N (x : ℝ) : ℝ :=
  -(277752000000000 / 361) + (2225441616000000 / 361) * x - (7158358042272000 / 361) * x ^ 2 + (15451085441091776 / 361) * x ^ 3 - (23427218222270304 / 361) * x ^ 4 + (25477423856079936 / 361) * x ^ 5 - (514519865859263758 / 9025) * x ^ 6 + (350759729155696938 / 9025) * x ^ 7 - (85164624399964761 / 3610) * x ^ 8 + (97779728335057589 / 9025) * x ^ 9 - (123544344911664081 / 72200) * x ^ 10 - (219993610548882891 / 72200) * x ^ 11 + (1246129083925423109 / 288800) * x ^ 12 - (112944864218844153 / 28880) * x ^ 13 + (863196979601567337 / 288800) * x ^ 14 - (145378948637012939 / 72200) * x ^ 15 + (2203223647844268 / 1805) * x ^ 16 - (1955593516119129 / 2888) * x ^ 17 + (5066286677620189 / 14440) * x ^ 18 - (493971023067201 / 2888) * x ^ 19 + (2263827286998417 / 28880) * x ^ 20 - (1220712245984169 / 36100) * x ^ 21 + (1975867241561751 / 144400) * x ^ 22 - (74600494448877 / 14440) * x ^ 23 + (65057593276187 / 36100) * x ^ 24 - (2192456309733 / 3800) * x ^ 25 + (16743587787 / 100) * x ^ 26 - (1067581728 / 25) * x ^ 27 + (1432253421 / 160) * x ^ 28 - (545022999 / 400) * x ^ 29 + (95004009 / 800) * x ^ 30

def e1N (x : ℝ) : ℝ :=
  (260491188768000000 / 130321) + (113455824173568000 / 130321) * x - (10817322355986046080 / 130321) * x ^ 2 - (4041121645797292416 / 130321) * x ^ 3 + (288467487130793251264 / 130321) * x ^ 4 - (30511560908971092144152 / 3258025) * x ^ 5 + (13448689337960598749584 / 651605) * x ^ 6 - (96142053612179372504468 / 3258025) * x ^ 7 + (9836752136727029278519339 / 325802500) * x ^ 8 - (7406712856084797788146161 / 325802500) * x ^ 9 + (3857722529796471436791639 / 325802500) * x ^ 10 - (503630831086491543856761 / 162901250) * x ^ 11 - (579917069608396941714677 / 521284000) * x ^ 12 + (5295138162440590544592437 / 2606420000) * x ^ 13 - (8909910686601338566611491 / 5212840000) * x ^ 14 + (3076829075772055666167027 / 2606420000) * x ^ 15 - (62886643972636953898940337 / 83405440000) * x ^ 16 + (7745735430832341527434869 / 16681088000) * x ^ 17 - (5738491042251300051935359 / 20851360000) * x ^ 18 + (3250488894670378053344871 / 20851360000) * x ^ 19 - (3521566320189752244387453 / 41702720000) * x ^ 20 + (1829064805015835513694629 / 41702720000) * x ^ 21 - (18278028567095609728159 / 834054400) * x ^ 22 + (220095515340942659256179 / 20851360000) * x ^ 23 - (409570832598077694118839 / 83405440000) * x ^ 24 + (184516564827066689051231 / 83405440000) * x ^ 25 - (10092435107122947952271 / 10425680000) * x ^ 26 + (858520383543427355659 / 2085136000) * x ^ 27 - (3544179998458798929987 / 20851360000) * x ^ 28 + (1417367264496635778843 / 20851360000) * x ^ 29 - (274000317284345757361 / 10425680000) * x ^ 30 + (101914234598286513043 / 10425680000) * x ^ 31 - (57784068937365129731 / 16681088000) * x ^ 32 + (96411289151684463991 / 83405440000) * x ^ 33 - (394265094222553809 / 1097440000) * x ^ 34 + (5948387528785299 / 57760000) * x ^ 35 - (163226905480791 / 6080000) * x ^ 36 + (79552467549 / 12800) * x ^ 37 - (196446789243 / 160000) * x ^ 38 + (31007361087 / 160000) * x ^ 39 - (13935588057 / 640000) * x ^ 40 + (855036081 / 640000) * x ^ 41

def e2N (x : ℝ) : ℝ :=
  (347190000000000000 / 130321) - (2618560716865536000 / 130321) * x + (7114775021332710912 / 130321) * x ^ 2 - (10115600270892713728 / 130321) * x ^ 3 - (586709815146652128 / 130321) * x ^ 4 + (997097354138261221752 / 3258025) * x ^ 5 - (541273474883012106304 / 651605) * x ^ 6 + (4575882308681286991588 / 3258025) * x ^ 7 - (585319983742195545137261 / 325802500) * x ^ 8 + (598933648010579878511339 / 325802500) * x ^ 9 - (490171833755524737471061 / 325802500) * x ^ 10 + (154413759054860054926039 / 162901250) * x ^ 11 - (202151691156502808091337 / 521284000) * x ^ 12 - (62968136683652595149763 / 2606420000) * x ^ 13 + (1249540232475317278699509 / 5212840000) * x ^ 14 - (736610985767364448862573 / 2606420000) * x ^ 15 + (18586627616210827084458063 / 83405440000) * x ^ 16 - (2290009417282637007387531 / 16681088000) * x ^ 17 + (1458280349845843436944641 / 20851360000) * x ^ 18 - (615429532139471010479129 / 20851360000) * x ^ 19 + (375816888698602077042947 / 41702720000) * x ^ 20 - (14545736181610299041371 / 41702720000) * x ^ 21 - (1912549825647726869087 / 834054400) * x ^ 22 + (50369439858715918683379 / 20851360000) * x ^ 23 - (148011964011857399846839 / 83405440000) * x ^ 24 + (91666274405897273051231 / 83405440000) * x ^ 25 - (6325288971640333249871 / 10425680000) * x ^ 26 + (638690448760296780619 / 2085136000) * x ^ 27 - (2989098021949194031587 / 20851360000) * x ^ 28 + (1304428697876908122843 / 20851360000) * x ^ 29 - (265803041115888869761 / 10425680000) * x ^ 30 + (101260516876562773843 / 10425680000) * x ^ 31 - (57784068937365129731 / 16681088000) * x ^ 32 + (96411289151684463991 / 83405440000) * x ^ 33 - (394265094222553809 / 1097440000) * x ^ 34 + (5948387528785299 / 57760000) * x ^ 35 - (163226905480791 / 6080000) * x ^ 36 + (79552467549 / 12800) * x ^ 37 - (196446789243 / 160000) * x ^ 38 + (31007361087 / 160000) * x ^ 39 - (13935588057 / 640000) * x ^ 40 + (855036081 / 640000) * x ^ 41

def pN (x A B : ℝ) : ℝ := e0N x + A * e1N x + B * e2N x

def e0F (x : ℝ) : ℝ :=
  1000000 - 1116000 * x + 757364 * x ^ 2 - 638868 * x ^ 3 + 485349 * x ^ 4 - 322614 * x ^ 5 + 150251 * x ^ 6 - 67932 * x ^ 7 + 34111 * x ^ 8 - 12426 * x ^ 9 + 3249 * x ^ 10

def e1F (x : ℝ) : ℝ :=
  -(2777752000 / 361) + (3807775920 / 361) * x - (3525417584 / 361) * x ^ 2 + (4114359328 / 361) * x ^ 3 - (84363392381 / 18050) * x ^ 4 - (10980037645 / 722) * x ^ 5 + (52540383121 / 1444) * x ^ 6 - (707694928803 / 18050) * x ^ 7 + (7848755291911 / 288800) * x ^ 8 - (3918109009163 / 288800) * x ^ 9 + (513574998721 / 144400) * x ^ 10 + (110837742071 / 144400) * x ^ 11 - (352863209371 / 288800) * x ^ 12 + (178953301567 / 288800) * x ^ 13 - (4233645653 / 14440) * x ^ 14 + (9125355451 / 72200) * x ^ 15 - (14292977911 / 288800) * x ^ 16 + (5117286091 / 288800) * x ^ 17 - (43821249 / 7600) * x ^ 18 + (632691 / 400) * x ^ 19 - (252909 / 800) * x ^ 20 + (29241 / 800) * x ^ 21

def e2F (x : ℝ) : ℝ :=
  -(1250000000 / 361) + (807276768 / 361) * x + (1600193264 / 361) * x ^ 2 - (4575286112 / 361) * x ^ 3 + (393937601119 / 18050) * x ^ 4 - (19428927853 / 722) * x ^ 5 + (35874500441 / 1444) * x ^ 6 - (318694541403 / 18050) * x ^ 7 + (2987856791111 / 288800) * x ^ 8 - (1205514577163 / 288800) * x ^ 9 - (4125859679 / 144400) * x ^ 10 + (214051974071 / 144400) * x ^ 11 - (352863209371 / 288800) * x ^ 12 + (178953301567 / 288800) * x ^ 13 - (4233645653 / 14440) * x ^ 14 + (9125355451 / 72200) * x ^ 15 - (14292977911 / 288800) * x ^ 16 + (5117286091 / 288800) * x ^ 17 - (43821249 / 7600) * x ^ 18 + (632691 / 400) * x ^ 19 - (252909 / 800) * x ^ 20 + (29241 / 800) * x ^ 21

def pF (x A B : ℝ) : ℝ := e0F x + A * e1F x + B * e2F x

def e0R (x : ℝ) : ℝ :=
  (1875000000000000 / 361) - (3303415152000000 / 361) * x + (371148913632000 / 361) * x ^ 2 + (7426671648756672 / 361) * x ^ 3 - (19611405825524208 / 361) * x ^ 4 + (33299312958776952 / 361) * x ^ 5 - (1088567008123522737 / 9025) * x ^ 6 + (1173914640095213544 / 9025) * x ^ 7 - (4393470721882598943 / 36100) * x ^ 8 + (3636278050034023149 / 36100) * x ^ 9 - (10556458653790437579 / 144400) * x ^ 10 + (35165699419254903 / 760) * x ^ 11 - (14697310659047991981 / 577600) * x ^ 12 + (6766890415414332483 / 577600) * x ^ 13 - (2150672153634338199 / 577600) * x ^ 14 - (89886911392646079 / 577600) * x ^ 15 + (205210242798844977 / 144400) * x ^ 16 - (41035426967606967 / 28880) * x ^ 17 + (14853273085872951 / 14440) * x ^ 18 - (9150167511082131 / 14440) * x ^ 19 + (19831882471547121 / 57760) * x ^ 20 - (47599927137482283 / 288800) * x ^ 21 + (20576148676495281 / 288800) * x ^ 22 - (8165616558151563 / 288800) * x ^ 23 + (1509352976390277 / 144400) * x ^ 24 - (515315569311903 / 144400) * x ^ 25 + (8486137936917 / 7600) * x ^ 26 - (63041744097 / 200) * x ^ 27 + (123971647203 / 1600) * x ^ 28 - (24753939309 / 1600) * x ^ 29 + (3555150021 / 1600) * x ^ 30 - (285012027 / 1600) * x ^ 31

def e1R (x : ℝ) : ℝ :=
  (578644630128000000 / 130321) - (2118333847595328000 / 130321) * x + (2610457340332029120 / 130321) * x ^ 2 + (8768007037745027328 / 130321) * x ^ 3 - (6042729741383956320 / 130321) * x ^ 4 - (4468681177055248811256 / 3258025) * x ^ 5 + (20197301539745045308812 / 3258025) * x ^ 6 - (47894995613814014146956 / 3258025) * x ^ 7 + (31362715833248493403025517 / 1303210000) * x ^ 8 - (796914122126515084660419 / 26064200) * x ^ 9 + (416498107952227388335233 / 13032100) * x ^ 10 - (36576824318456595799804083 / 1303210000) * x ^ 11 + (215955067920088242685318623 / 10425680000) * x ^ 12 - (16464835740414207515614323 / 1303210000) * x ^ 13 + (25171731168846399870375321 / 4170272000) * x ^ 14 - (7781776442350672259245293 / 4170272000) * x ^ 15 - (26208214168668766016353203 / 333621760000) * x ^ 16 + (102605311300142745318172023 / 166810880000) * x ^ 17 - (186508764860053474366043343 / 333621760000) * x ^ 18 + (3144229273507698085852869 / 8340544000) * x ^ 19 - (7499799107041421362381677 / 33362176000) * x ^ 20 + (10321849921029648664608723 / 83405440000) * x ^ 21 - (10650534450584199303595737 / 166810880000) * x ^ 22 + (1301115898539897958250631 / 41702720000) * x ^ 23 - (970883562799596356748213 / 66724352000) * x ^ 24 + (217350936411433347504621 / 33362176000) * x ^ 25 - (938031801634607381848197 / 333621760000) * x ^ 26 + (24500655603380526483849 / 20851360000) * x ^ 27 - (39785002417280122360131 / 83405440000) * x ^ 28 + (1572141127850045476929 / 8340544000) * x ^ 29 - (1211840279734109090619 / 16681088000) * x ^ 30 + (284727474950628920253 / 10425680000) * x ^ 31 - (3319239841636590650997 / 333621760000) * x ^ 32 + (577997450757765168969 / 166810880000) * x ^ 33 - (15165052357511826417 / 13344870400) * x ^ 34 + (152185337180842347 / 438976000) * x ^ 35 - (44994258785116881 / 462080000) * x ^ 36 + (301521491349849 / 12160000) * x ^ 37 - (7145115801633 / 1280000) * x ^ 38 + (68236245099 / 64000) * x ^ 39 - (82779019443 / 512000) * x ^ 40 + (22185936207 / 1280000) * x ^ 41 - (2565108243 / 2560000) * x ^ 42

def e2R (x : ℝ) : ℝ :=
  -(1171875000000000000 / 130321) + (1513643940000000000 / 130321) * x + (2511590534885605632 / 130321) * x ^ 2 - (10516359729505936128 / 130321) * x ^ 3 + (18392479458105238752 / 130321) * x ^ 4 - (419327675974884018744 / 3258025) * x ^ 5 - (150791437088208073812 / 3258025) * x ^ 6 + (1364438933211080797896 / 3258025) * x ^ 7 - (1200319978033652371865283 / 1303210000) * x ^ 8 + (7372361078559471431961 / 5212840) * x ^ 9 - (22767330136595762190771 / 13032100) * x ^ 10 + (2362801868029173151018017 / 1303210000) * x ^ 11 - (16730890565947950768294177 / 10425680000) * x ^ 12 + (787885820241850713060801 / 651605000) * x ^ 13 - (3145226063100093031093719 / 4170272000) * x ^ 14 + (1476970000231584273109827 / 4170272000) * x ^ 15 - (25648906381976554433281203 / 333621760000) * x ^ 16 - (11172962335555176994493577 / 166810880000) * x ^ 17 + (36504620007393013886244657 / 333621760000) * x ^ 18 - (797664978258244700495931 / 8340544000) * x ^ 19 + (2090770131472068171688083 / 33362176000) * x ^ 20 - (2700195330644708849212077 / 83405440000) * x ^ 21 + (2144687704850043726849063 / 166810880000) * x ^ 22 - (138271776012534968944569 / 41702720000) * x ^ 23 - (12782007645545286686133 / 66724352000) * x ^ 24 + (32778754341436369315821 / 33362176000) * x ^ 25 - (284542093954603253310597 / 333621760000) * x ^ 26 + (11355011757042326341449 / 20851360000) * x ^ 27 - (24731156613055580612931 / 83405440000) * x ^ 28 + (1204381066984415582049 / 8340544000) * x ^ 29 - (1069001327770298802939 / 16681088000) * x ^ 30 + (272506107455684015253 / 10425680000) * x ^ 31 - (3290476261880746126197 / 333621760000) * x ^ 32 + (577997450757765168969 / 166810880000) * x ^ 33 - (15165052357511826417 / 13344870400) * x ^ 34 + (152185337180842347 / 438976000) * x ^ 35 - (44994258785116881 / 462080000) * x ^ 36 + (301521491349849 / 12160000) * x ^ 37 - (7145115801633 / 1280000) * x ^ 38 + (68236245099 / 64000) * x ^ 39 - (82779019443 / 512000) * x ^ 40 + (22185936207 / 1280000) * x ^ 41 - (2565108243 / 2560000) * x ^ 42

def pR (x A B : ℝ) : ℝ := e0R x + A * e1R x + B * e2R x

lemma EN_eq (A B T : ℝ) :
    EN A B T (qP.eval T) (n1P.eval T) (n2P.eval T) (n3P.eval T) (n4P.eval T)
      = (1 - T ^ 2) * pN (T ^ 2) A B := by
  rw [qP_eval, n1P_eval, n2P_eval, n3P_eval, n4P_eval]
  simp only [EN, pN, e0N, e1N, e2N]
  ring

lemma EF_eq (A B T : ℝ) :
    EF A B T (qP.eval T) (n1P.eval T) (n2P.eval T) = pF (T ^ 2) A B := by
  rw [qP_eval, n1P_eval, n2P_eval]
  simp only [EF, pF, e0F, e1F, e2F]
  ring

lemma ER_eq (A B T : ℝ) :
    ER A B T (qP.eval T) (n1P.eval T) (n2P.eval T) (n3P.eval T) = pR (T ^ 2) A B := by
  rw [qP_eval, n1P_eval, n2P_eval, n3P_eval]
  simp only [ER, pR, e0R, e1R, e2R]
  ring

lemma certN1_0 (x : ℝ) :
    pN x (-2229 / 100000) (15603 / 50000) =
      (4990223248002712154469826560 / 130321) * (x - 0) ^ 0 * ((1 / 2) - x) ^ 41 + (4667132233226794616426833379328 / 3258025) * (x - 0) ^ 1 * ((1 / 2) - x) ^ 40 + (10337223919564212384890013591011328 / 407253125) * (x - 0) ^ 2 * ((1 / 2) - x) ^ 39 + (116500294436369132680370588980609024 / 407253125) * (x - 0) ^ 3 * ((1 / 2) - x) ^ 38 + (189062846716469317571901104997793792 / 81450625) * (x - 0) ^ 4 * ((1 / 2) - x) ^ 37 + (1560419745558783920445431658208821248 / 107171875) * (x - 0) ^ 5 * ((1 / 2) - x) ^ 36 + (150911821573286709924304456246594895872 / 2036265625) * (x - 0) ^ 6 * ((1 / 2) - x) ^ 35 + (129412272738652044823281053688704008192 / 407253125) * (x - 0) ^ 7 * ((1 / 2) - x) ^ 34 + (301209521122641610985271796822234986708992 / 254533203125) * (x - 0) ^ 8 * ((1 / 2) - x) ^ 33 + (998693891430723492492719083070687314706432 / 254533203125) * (x - 0) ^ 9 * ((1 / 2) - x) ^ 32 + (3001271218425719874786879343493159946551296 / 254533203125) * (x - 0) ^ 10 * ((1 / 2) - x) ^ 31 + (8255905621704308093557641445061288687304704 / 254533203125) * (x - 0) ^ 11 * ((1 / 2) - x) ^ 30 + (833508235517424445393725842323477651521536 / 10181328125) * (x - 0) ^ 12 * ((1 / 2) - x) ^ 29 + (48130086773459224492947253635383212582371328 / 254533203125) * (x - 0) ^ 13 * ((1 / 2) - x) ^ 28 + (101260286866178000760355657156718618545553408 / 254533203125) * (x - 0) ^ 14 * ((1 / 2) - x) ^ 27 + (193183143496240155487375567713162662221840384 / 254533203125) * (x - 0) ^ 15 * ((1 / 2) - x) ^ 26 + (333100483560483050176127430887107053628783616 / 254533203125) * (x - 0) ^ 16 * ((1 / 2) - x) ^ 25 + (103616936817024687705292246689009188655412736 / 50906640625) * (x - 0) ^ 17 * ((1 / 2) - x) ^ 24 + (726181043887783462919205716234259627904386048 / 254533203125) * (x - 0) ^ 18 * ((1 / 2) - x) ^ 23 + (48266703051123806370815738802732728377554432 / 13396484375) * (x - 0) ^ 19 * ((1 / 2) - x) ^ 22 + (1043554048273037521453951920455151308708567424 / 254533203125) * (x - 0) ^ 20 * ((1 / 2) - x) ^ 21 + (1070225222263595029934677095805039985457043136 / 254533203125) * (x - 0) ^ 21 * ((1 / 2) - x) ^ 20 + (197865003686846045025872115207908549057043776 / 50906640625) * (x - 0) ^ 22 * ((1 / 2) - x) ^ 19 + (824287258642359204594910396919907736433559968 / 254533203125) * (x - 0) ^ 23 * ((1 / 2) - x) ^ 18 + (618790070811151480029516702419564622781630948 / 254533203125) * (x - 0) ^ 24 * ((1 / 2) - x) ^ 17 + (418243782846740540145942479745723420981737954 / 254533203125) * (x - 0) ^ 25 * ((1 / 2) - x) ^ 16 + (254244748018992701311854314601704956455035656 / 254533203125) * (x - 0) ^ 26 * ((1 / 2) - x) ^ 15 + (27755142426339204533800178500264980810581492 / 50906640625) * (x - 0) ^ 27 * ((1 / 2) - x) ^ 14 + (67868128349847175331718695466673092537241997 / 254533203125) * (x - 0) ^ 28 * ((1 / 2) - x) ^ 13 + (59304754174700190386619021663301662091482629 / 509066406250) * (x - 0) ^ 29 * ((1 / 2) - x) ^ 12 + (23062324066849178954123185345672431065908127 / 509066406250) * (x - 0) ^ 30 * ((1 / 2) - x) ^ 11 + (15888248291506775544666043741588281150085601 / 1018132812500) * (x - 0) ^ 31 * ((1 / 2) - x) ^ 10 + (15417036376633257975945032905304599198077101 / 3258025000000) * (x - 0) ^ 32 * ((1 / 2) - x) ^ 9 + (40823137762029008859436516618876955496039289 / 32580250000000) * (x - 0) ^ 33 * ((1 / 2) - x) ^ 8 + (4670024549273687162682394759876139001906157 / 16290125000000) * (x - 0) ^ 34 * ((1 / 2) - x) ^ 7 + (1820574330734604026344336831629320083540477 / 32580250000000) * (x - 0) ^ 35 * ((1 / 2) - x) ^ 6 + (62438053533762847963675868366401893362913 / 6859000000000) * (x - 0) ^ 36 * ((1 / 2) - x) ^ 5 + (62882250764029012806786001859440776609759 / 52128400000000) * (x - 0) ^ 37 * ((1 / 2) - x) ^ 4 + (32562526050806579083182642782279299807077 / 260642000000000) * (x - 0) ^ 38 * ((1 / 2) - x) ^ 3 + (4944320552995418190499138346536778349249 / 521284000000000) * (x - 0) ^ 39 * ((1 / 2) - x) ^ 2 + (1957125516221202927349422192070058849511 / 4170272000000000) * (x - 0) ^ 40 * ((1 / 2) - x) ^ 1 + (94657107988154876621459734829747441583 / 8340544000000000) * (x - 0) ^ 41 * ((1 / 2) - x) ^ 0 := by
  simp only [pN, e0N, e1N, e2N]
  ring

lemma certN1_1 (x : ℝ) :
    pN x (-2229 / 100000) (15603 / 50000) =
      (94657107988154876621459734829747441583 / 8340544000000000) * (x - (1 / 2)) ^ 0 * (1 - x) ^ 41 + (60119247227910844191575841748424570481 / 130321000000000) * (x - (1 / 2)) ^ 1 * (1 - x) ^ 40 + (125730856009345753273793738577221457333 / 13718000000000) * (x - (1 / 2)) ^ 2 * (1 - x) ^ 39 + (7721923160328226427334154650067627994421 / 65160500000000) * (x - (1 / 2)) ^ 3 * (1 - x) ^ 38 + (145952473172767264326620115844826799634413 / 130321000000000) * (x - (1 / 2)) ^ 4 * (1 - x) ^ 37 + (2683365141864632757216294763699110807591 / 325802500000) * (x - (1 / 2)) ^ 5 * (1 - x) ^ 36 + (798128516429232588900055339491468709558961 / 16290125000000) * (x - (1 / 2)) ^ 6 * (1 - x) ^ 35 + (61583621271018393883896212843845657309879 / 254533203125) * (x - (1 / 2)) ^ 7 * (1 - x) ^ 34 + (16454056350378698204438437043593432225596317 / 16290125000000) * (x - (1 / 2)) ^ 8 * (1 - x) ^ 33 + (919380692430853531857066134066039455938322 / 254533203125) * (x - (1 / 2)) ^ 9 * (1 - x) ^ 32 + (11374298086288760354522288458839436026891203 / 1018132812500) * (x - (1 / 2)) ^ 10 * (1 - x) ^ 31 + (7660551380620087516401355052882685605640898 / 254533203125) * (x - (1 / 2)) ^ 11 * (1 - x) ^ 30 + (36130770921101722280944278595208041097616761 / 509066406250) * (x - (1 / 2)) ^ 12 * (1 - x) ^ 29 + (37414495025567473462995224352982480176819536 / 254533203125) * (x - (1 / 2)) ^ 13 * (1 - x) ^ 28 + (68167303861687594141735516250616434223209524 / 254533203125) * (x - (1 / 2)) ^ 14 * (1 - x) ^ 27 + (109282852114954346840483667856567568562774656 / 254533203125) * (x - (1 / 2)) ^ 15 * (1 - x) ^ 26 + (153971576386662156135474900426016337066149342 / 254533203125) * (x - (1 / 2)) ^ 16 * (1 - x) ^ 25 + (190178424605869318649398263917547413394146432 / 254533203125) * (x - (1 / 2)) ^ 17 * (1 - x) ^ 24 + (205301833887049266458898233790313729417162624 / 254533203125) * (x - (1 / 2)) ^ 18 * (1 - x) ^ 23 + (193515664667916741836237238319436384081213696 / 254533203125) * (x - (1 / 2)) ^ 19 * (1 - x) ^ 22 + (160803211463200097391561419317601478076903936 / 254533203125) * (x - (1 / 2)) ^ 20 * (1 - x) ^ 21 + (122976232154486721375672186460813096345319424 / 254533203125) * (x - (1 / 2)) ^ 21 * (1 - x) ^ 20 + (96741572225220702584601725323636740050724864 / 254533203125) * (x - (1 / 2)) ^ 22 * (1 - x) ^ 19 + (89755096018478942572991164190661565787209728 / 254533203125) * (x - (1 / 2)) ^ 23 * (1 - x) ^ 18 + (96973441079349697520053575907363679308726272 / 254533203125) * (x - (1 / 2)) ^ 24 * (1 - x) ^ 17 + (5561859019400648379151583114521133351632896 / 13396484375) * (x - (1 / 2)) ^ 25 * (1 - x) ^ 16 + (104662531110835394438191837475970193068785664 / 254533203125) * (x - (1 / 2)) ^ 26 * (1 - x) ^ 15 + (90594901548675423923754789275850768605773824 / 254533203125) * (x - (1 / 2)) ^ 27 * (1 - x) ^ 14 + (67874175815623780749111097155616169671262208 / 254533203125) * (x - (1 / 2)) ^ 28 * (1 - x) ^ 13 + (43970371772274802573163507801096135683080192 / 254533203125) * (x - (1 / 2)) ^ 29 * (1 - x) ^ 12 + (24634036558148092468292456303021313178468352 / 254533203125) * (x - (1 / 2)) ^ 30 * (1 - x) ^ 11 + (11921766559106351198646787414122265971785728 / 254533203125) * (x - (1 / 2)) ^ 31 * (1 - x) ^ 10 + (4967883261201292769456832819994176581009408 / 254533203125) * (x - (1 / 2)) ^ 32 * (1 - x) ^ 9 + (93274858562589205897261464589582838267904 / 13396484375) * (x - (1 / 2)) ^ 33 * (1 - x) ^ 8 + (536467969669106040162030241579826795249664 / 254533203125) * (x - (1 / 2)) ^ 34 * (1 - x) ^ 7 + (27211583021463066931521171498170220281856 / 50906640625) * (x - (1 / 2)) ^ 35 * (1 - x) ^ 6 + (28393795371498432432049616025809703665664 / 254533203125) * (x - (1 / 2)) ^ 36 * (1 - x) ^ 5 + (4750853101400379321266621074011328610304 / 254533203125) * (x - (1 / 2)) ^ 37 * (1 - x) ^ 4 + (613022022797353124934847381803230035968 / 254533203125) * (x - (1 / 2)) ^ 38 * (1 - x) ^ 3 + (57285022092602232788487054666605002752 / 254533203125) * (x - (1 / 2)) ^ 39 * (1 - x) ^ 2 + (3451130066780873271958515955003293696 / 254533203125) * (x - (1 / 2)) ^ 40 * (1 - x) ^ 1 + (2230777755029140712800326254592 / 5640625) * (x - (1 / 2)) ^ 41 * (1 - x) ^ 0 := by
  simp only [pN, e0N, e1N, e2N]
  ring

lemma pN1_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pN x (-2229 / 100000) (15603 / 50000) := by
  rcases le_total x (1 / 2) with hs0 | hs0
  · rw [certN1_0 x]
    have ha : 0 ≤ x - 0 := by linarith
    have hb : 0 ≤ (1 / 2) - x := by linarith
    generalize x - 0 = a at *
    generalize (1 / 2) - x = b at *
    positivity
  rw [certN1_1 x]
  have ha : 0 ≤ x - (1 / 2) := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - (1 / 2) = a at *
  generalize 1 - x = b at *
  positivity

lemma certF1_0 (x : ℝ) :
    pF x (-2229 / 100000) (15603 / 50000) - (10101781 / 1000) =
      (29194349139 / 361000) * (x - 0) ^ 0 * (1 - x) ^ 21 + (9431219872107 / 9025000) * (x - 0) ^ 1 * (1 - x) ^ 20 + (5663772126017 / 902500) * (x - 0) ^ 2 * (1 - x) ^ 19 + (105572216038177 / 4512500) * (x - 0) ^ 3 * (1 - x) ^ 18 + (113144438960018163 / 1805000000) * (x - 0) ^ 4 * (1 - x) ^ 17 + (127612642171972023 / 902500000) * (x - 0) ^ 5 * (1 - x) ^ 16 + (1170574916687086361 / 3610000000) * (x - 0) ^ 6 * (1 - x) ^ 15 + (2882152344666665793 / 3610000000) * (x - 0) ^ 7 * (1 - x) ^ 14 + (53809342427320441343 / 28880000000) * (x - 0) ^ 8 * (1 - x) ^ 13 + (13288939369196997191 / 3610000000) * (x - 0) ^ 9 * (1 - x) ^ 12 + (21312698809646171769 / 3610000000) * (x - 0) ^ 10 * (1 - x) ^ 11 + (27547109356871563709 / 3610000000) * (x - 0) ^ 11 * (1 - x) ^ 10 + (7190689229441532013 / 902500000) * (x - 0) ^ 12 * (1 - x) ^ 9 + (6081167309850370551 / 902500000) * (x - 0) ^ 13 * (1 - x) ^ 8 + (16657649211705822189 / 3610000000) * (x - 0) ^ 14 * (1 - x) ^ 7 + (2298374743987259909 / 902500000) * (x - 0) ^ 15 * (1 - x) ^ 6 + (1011222475253764629 / 902500000) * (x - 0) ^ 16 * (1 - x) ^ 5 + (347634797321871517 / 902500000) * (x - 0) ^ 17 * (1 - x) ^ 4 + (45094368933097627 / 451250000) * (x - 0) ^ 18 * (1 - x) ^ 3 + (4151978320309557 / 225625000) * (x - 0) ^ 19 * (1 - x) ^ 2 + (3856737649293543 / 1805000000) * (x - 0) ^ 20 * (1 - x) ^ 1 + (2915354459 / 25000) * (x - 0) ^ 21 * (1 - x) ^ 0 := by
  simp only [pF, e0F, e1F, e2F]
  ring

lemma pF1_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pF x (-2229 / 100000) (15603 / 50000) - (10101781 / 1000) := by
  rw [certF1_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma pF1_pos (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 < pF x (-2229 / 100000) (15603 / 50000) := by
  have := pF1_cert x h0 h1
  linarith

lemma certR1_0 (x : ℝ) :
    pR x (-2229 / 100000) (15603 / 50000) =
      (298281698694446880 / 130321) * (x - 0) ^ 0 * (1 - x) ^ 42 + (296371596616851720528 / 3258025) * (x - 0) ^ 1 * (1 - x) ^ 41 + (719026376505436284844866 / 407253125) * (x - 0) ^ 2 * (1 - x) ^ 40 + (72650675140505959865016 / 3258025) * (x - 0) ^ 3 * (1 - x) ^ 39 + (83909507618972351803090401 / 407253125) * (x - 0) ^ 4 * (1 - x) ^ 38 + (12090924815218267921267970469 / 8145062500) * (x - 0) ^ 5 * (1 - x) ^ 37 + (5655982938565778141771796321 / 651605000) * (x - 0) ^ 6 * (1 - x) ^ 36 + (689641775814269695617881570127 / 16290125000) * (x - 0) ^ 7 * (1 - x) ^ 35 + (22892415738654896372117646967341309 / 130321000000000) * (x - 0) ^ 8 * (1 - x) ^ 34 + (20505494622223250889596969758370889 / 32580250000000) * (x - 0) ^ 9 * (1 - x) ^ 33 + (256701263393131673927833000482252699 / 130321000000000) * (x - 0) ^ 10 * (1 - x) ^ 32 + (141633152916283127164424710700945073 / 26064200000000) * (x - 0) ^ 11 * (1 - x) ^ 31 + (29215568197016375905495250784507717 / 2194880000000) * (x - 0) ^ 12 * (1 - x) ^ 30 + (15180975977125822501165190617158007137 / 521284000000000) * (x - 0) ^ 13 * (1 - x) ^ 29 + (119234661382742199476327912908473203367 / 2085136000000000) * (x - 0) ^ 14 * (1 - x) ^ 28 + (210939100251359378710039631171346960243 / 2085136000000000) * (x - 0) ^ 15 * (1 - x) ^ 27 + (1079285933133480626560119610466780739561 / 6672435200000000) * (x - 0) ^ 16 * (1 - x) ^ 26 + (97724599044620733438864374618388100449 / 417027200000000) * (x - 0) ^ 17 * (1 - x) ^ 25 + (1780122997338241056886207464649205919 / 5776000000000) * (x - 0) ^ 18 * (1 - x) ^ 24 + (768343617398174265849567245308896254511 / 2085136000000000) * (x - 0) ^ 19 * (1 - x) ^ 23 + (104495502014461361058044903228380892313 / 260642000000000) * (x - 0) ^ 20 * (1 - x) ^ 22 + (8281046786934078160280803504088201787 / 20851360000000) * (x - 0) ^ 21 * (1 - x) ^ 21 + (149393283206678122738027072929888109047 / 417027200000000) * (x - 0) ^ 22 * (1 - x) ^ 20 + (8070461309907579666639825823241177097 / 27436000000000) * (x - 0) ^ 23 * (1 - x) ^ 19 + (114540131912584327343561390820951168957 / 521284000000000) * (x - 0) ^ 24 * (1 - x) ^ 18 + (77745416027746051926850485812093203173 / 521284000000000) * (x - 0) ^ 25 * (1 - x) ^ 17 + (957535385699153690809677012747774507 / 10425680000000) * (x - 0) ^ 26 * (1 - x) ^ 16 + (333676756149270976955996647669316373 / 6516050000000) * (x - 0) ^ 27 * (1 - x) ^ 15 + (26881047431759116937629594813704127047 / 1042568000000000) * (x - 0) ^ 28 * (1 - x) ^ 14 + (1522847366426451541584150373919217861 / 130321000000000) * (x - 0) ^ 29 * (1 - x) ^ 13 + (618754823556062582727359701658715249 / 130321000000000) * (x - 0) ^ 30 * (1 - x) ^ 12 + (44857563722169894159445620749978349 / 26064200000000) * (x - 0) ^ 31 * (1 - x) ^ 11 + (3604570190331665695801373746944063 / 6516050000000) * (x - 0) ^ 32 * (1 - x) ^ 10 + (5098283321531044581280063858903767 / 32580250000000) * (x - 0) ^ 33 * (1 - x) ^ 9 + (264701261958329026572891054316113 / 6859000000000) * (x - 0) ^ 34 * (1 - x) ^ 8 + (267107511386106179087986413165717 / 32580250000000) * (x - 0) ^ 35 * (1 - x) ^ 7 + (9624849575811569044105605723243 / 6516050000000) * (x - 0) ^ 36 * (1 - x) ^ 6 + (1440410087203523369466184735551 / 6516050000000) * (x - 0) ^ 37 * (1 - x) ^ 5 + (434954447414538455808803419533 / 16290125000000) * (x - 0) ^ 38 * (1 - x) ^ 4 + (20330164948099851651080698911 / 8145062500000) * (x - 0) ^ 39 * (1 - x) ^ 3 + (22023521070067940688356763789 / 130321000000000) * (x - 0) ^ 40 * (1 - x) ^ 2 + (663038923618930822299 / 90250000) * (x - 0) ^ 41 * (1 - x) ^ 1 + (478854805915431 / 3125) * (x - 0) ^ 42 * (1 - x) ^ 0 := by
  simp only [pR, e0R, e1R, e2R]
  ring

lemma pR1_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pR x (-2229 / 100000) (15603 / 50000) := by
  rw [certR1_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma certN2_0 (x : ℝ) :
    pN x (-1517 / 100000) (1517 / 5000) =
      (58806456125760 / 6859) * (x - 0) ^ 0 * (1 - x) ^ 41 + (69739745195066304 / 171475) * (x - 0) ^ 1 * (1 - x) ^ 40 + (31001247889576830636 / 4286875) * (x - 0) ^ 2 * (1 - x) ^ 39 + (1627317550554349096664 / 21434375) * (x - 0) ^ 3 * (1 - x) ^ 38 + (12356609111815684984926 / 21434375) * (x - 0) ^ 4 * (1 - x) ^ 37 + (7736802405013041161176857 / 2143437500) * (x - 0) ^ 5 * (1 - x) ^ 36 + (21545325714560943255466091 / 1071718750) * (x - 0) ^ 6 * (1 - x) ^ 35 + (433264941405258378258603471 / 4286875000) * (x - 0) ^ 7 * (1 - x) ^ 34 + (769354192755397255834204558863 / 1714750000000) * (x - 0) ^ 8 * (1 - x) ^ 33 + (1472146469320165423404873898921 / 857375000000) * (x - 0) ^ 9 * (1 - x) ^ 32 + (9594889255110898756474376180443 / 1714750000000) * (x - 0) ^ 10 * (1 - x) ^ 31 + (5312932487341949361440582655871 / 342950000000) * (x - 0) ^ 11 * (1 - x) ^ 30 + (1055782039343343212279904035689 / 28880000000) * (x - 0) ^ 12 * (1 - x) ^ 29 + (126871096102861571033760146238271 / 1714750000000) * (x - 0) ^ 13 * (1 - x) ^ 28 + (3555416856762485539622387108456069 / 27436000000000) * (x - 0) ^ 14 * (1 - x) ^ 27 + (5463894105751099879627329592234201 / 27436000000000) * (x - 0) ^ 15 * (1 - x) ^ 26 + (24111085880965820991378820384488727 / 87795200000000) * (x - 0) ^ 16 * (1 - x) ^ 25 + (1930657283620423770711550780780343 / 5487200000000) * (x - 0) ^ 17 * (1 - x) ^ 24 + (631214210330064507650141254455227 / 1444000000000) * (x - 0) ^ 18 * (1 - x) ^ 23 + (14900440035027102190753872770839577 / 27436000000000) * (x - 0) ^ 19 * (1 - x) ^ 22 + (4611086137632772935446574227841307 / 6859000000000) * (x - 0) ^ 20 * (1 - x) ^ 21 + (109977986670637074929891248301973 / 137180000000) * (x - 0) ^ 21 * (1 - x) ^ 20 + (4863974107890500660543631016722389 / 5487200000000) * (x - 0) ^ 22 * (1 - x) ^ 19 + (79802158354336057991679368010551 / 90250000000) * (x - 0) ^ 23 * (1 - x) ^ 18 + (5376312778502843124296560518889299 / 6859000000000) * (x - 0) ^ 24 * (1 - x) ^ 17 + (4205511549995202739011189952789111 / 6859000000000) * (x - 0) ^ 25 * (1 - x) ^ 16 + (57923073359395674800201485385617 / 137180000000) * (x - 0) ^ 26 * (1 - x) ^ 15 + (87858670126277784118301456777119 / 342950000000) * (x - 0) ^ 27 * (1 - x) ^ 14 + (1885374653615539714232498915873329 / 13718000000000) * (x - 0) ^ 28 * (1 - x) ^ 13 + (3518827963015567535016561888911 / 53585937500) * (x - 0) ^ 29 * (1 - x) ^ 12 + (48470555779636311901015364734743 / 1714750000000) * (x - 0) ^ 30 * (1 - x) ^ 11 + (3815568504378756130052076538243 / 342950000000) * (x - 0) ^ 31 * (1 - x) ^ 10 + (173903231635607788808907844183 / 42868750000) * (x - 0) ^ 32 * (1 - x) ^ 9 + (18402950887758791833810769742 / 13396484375) * (x - 0) ^ 33 * (1 - x) ^ 8 + (38428958725637650983057729291 / 90250000000) * (x - 0) ^ 34 * (1 - x) ^ 7 + (12563709284874015636865293261 / 107171875000) * (x - 0) ^ 35 * (1 - x) ^ 6 + (2363752996474871856504820581 / 85737500000) * (x - 0) ^ 36 * (1 - x) ^ 5 + (454486638065287290296620077 / 85737500000) * (x - 0) ^ 37 * (1 - x) ^ 4 + (169650227757742520085904131 / 214343750000) * (x - 0) ^ 38 * (1 - x) ^ 3 + (4581943091511616786714101 / 53585937500) * (x - 0) ^ 39 * (1 - x) ^ 2 + (10155504021063610156480323 / 1714750000000) * (x - 0) ^ 40 * (1 - x) ^ 1 + (44443078540399584423 / 225625000) * (x - 0) ^ 41 * (1 - x) ^ 0 := by
  simp only [pN, e0N, e1N, e2N]
  ring

lemma pN2_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pN x (-1517 / 100000) (1517 / 5000) := by
  rw [certN2_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma certF2_0 (x : ℝ) :
    pF x (-1517 / 100000) (1517 / 5000) - (2920759 / 1000) =
      (315043332489216 / 2375) * (x - 0) ^ 0 * ((1 / 2) - x) ^ 21 + (25639068838920192 / 11875) * (x - 0) ^ 1 * ((1 / 2) - x) ^ 20 + (979982855948730368 / 59375) * (x - 0) ^ 2 * ((1 / 2) - x) ^ 19 + (4665263924074512384 / 59375) * (x - 0) ^ 3 * ((1 / 2) - x) ^ 18 + (386446931917298120704 / 1484375) * (x - 0) ^ 4 * ((1 / 2) - x) ^ 17 + (943344256445701075968 / 1484375) * (x - 0) ^ 5 * ((1 / 2) - x) ^ 16 + (1751938550990226674944 / 1484375) * (x - 0) ^ 6 * ((1 / 2) - x) ^ 15 + (2524375425048502129664 / 1484375) * (x - 0) ^ 7 * ((1 / 2) - x) ^ 14 + (2868960879442425059032 / 1484375) * (x - 0) ^ 8 * ((1 / 2) - x) ^ 13 + (529817574508931775244 / 296875) * (x - 0) ^ 9 * ((1 / 2) - x) ^ 12 + (2146228825838384283828 / 1484375) * (x - 0) ^ 10 * ((1 / 2) - x) ^ 11 + (353460162243996947554 / 296875) * (x - 0) ^ 11 * ((1 / 2) - x) ^ 10 + (3253943536119203772929 / 2968750) * (x - 0) ^ 12 * ((1 / 2) - x) ^ 9 + (6060728673369421848189 / 5937500) * (x - 0) ^ 13 * ((1 / 2) - x) ^ 8 + (491362641417306946671 / 593750) * (x - 0) ^ 14 * ((1 / 2) - x) ^ 7 + (3199425221374367241541 / 5937500) * (x - 0) ^ 15 * ((1 / 2) - x) ^ 6 + (2584889120118181204721 / 9500000) * (x - 0) ^ 16 * ((1 / 2) - x) ^ 5 + (9876194091034182373969 / 95000000) * (x - 0) ^ 17 * ((1 / 2) - x) ^ 4 + (2763079934224698730857 / 95000000) * (x - 0) ^ 18 * ((1 / 2) - x) ^ 3 + (1070115269993826597281 / 190000000) * (x - 0) ^ 19 * ((1 / 2) - x) ^ 2 + (513728499741003080367 / 760000000) * (x - 0) ^ 20 * ((1 / 2) - x) ^ 1 + (57681273619078141763 / 1520000000) * (x - 0) ^ 21 * ((1 / 2) - x) ^ 0 := by
  simp only [pF, e0F, e1F, e2F]
  ring

lemma certF2_1 (x : ℝ) :
    pF x (-1517 / 100000) (1517 / 5000) - (2920759 / 1000) =
      (57681273619078141763 / 1520000000) * (x - (1 / 2)) ^ 0 * (1 - x) ^ 21 + (43598640391227368541 / 47500000) * (x - (1 / 2)) ^ 1 * (1 - x) ^ 20 + (994682001293500339363 / 95000000) * (x - (1 / 2)) ^ 2 * (1 - x) ^ 19 + (1780737419237419563753 / 23750000) * (x - (1 / 2)) ^ 3 * (1 - x) ^ 18 + (17978335851136445583197 / 47500000) * (x - (1 / 2)) ^ 4 * (1 - x) ^ 17 + (4255840184483094411211 / 2968750) * (x - (1 / 2)) ^ 5 * (1 - x) ^ 16 + (5026302983763587771471 / 1187500) * (x - (1 / 2)) ^ 6 * (1 - x) ^ 15 + (14828767284106653715522 / 1484375) * (x - (1 / 2)) ^ 7 * (1 - x) ^ 14 + (113816509278425695248611 / 5937500) * (x - (1 / 2)) ^ 8 * (1 - x) ^ 13 + (8978976046833944697496 / 296875) * (x - (1 / 2)) ^ 9 * (1 - x) ^ 12 + (58660490485685961239784 / 1484375) * (x - (1 / 2)) ^ 10 * (1 - x) ^ 11 + (670568834404186439152 / 15625) * (x - (1 / 2)) ^ 11 * (1 - x) ^ 10 + (57526020569235504192864 / 1484375) * (x - (1 / 2)) ^ 12 * (1 - x) ^ 9 + (43079194556498308202368 / 1484375) * (x - (1 / 2)) ^ 13 * (1 - x) ^ 8 + (5317629819216648986752 / 296875) * (x - (1 / 2)) ^ 14 * (1 - x) ^ 7 + (13384219703273444733952 / 1484375) * (x - (1 / 2)) ^ 15 * (1 - x) ^ 6 + (5407509033005899611136 / 1484375) * (x - (1 / 2)) ^ 16 * (1 - x) ^ 5 + (1711369869120756232192 / 1484375) * (x - (1 / 2)) ^ 17 * (1 - x) ^ 4 + (408621303194677993472 / 1484375) * (x - (1 / 2)) ^ 18 * (1 - x) ^ 3 + (69195217497597837312 / 1484375) * (x - (1 / 2)) ^ 19 * (1 - x) ^ 2 + (7402907257208881152 / 1484375) * (x - (1 / 2)) ^ 20 * (1 - x) ^ 1 + (791375242330112 / 3125) * (x - (1 / 2)) ^ 21 * (1 - x) ^ 0 := by
  simp only [pF, e0F, e1F, e2F]
  ring

lemma pF2_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pF x (-1517 / 100000) (1517 / 5000) - (2920759 / 1000) := by
  rcases le_total x (1 / 2) with hs0 | hs0
  · rw [certF2_0 x]
    have ha : 0 ≤ x - 0 := by linarith
    have hb : 0 ≤ (1 / 2) - x := by linarith
    generalize x - 0 = a at *
    generalize (1 / 2) - x = b at *
    positivity
  rw [certF2_1 x]
  have ha : 0 ≤ x - (1 / 2) := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - (1 / 2) = a at *
  generalize 1 - x = b at *
  positivity

lemma pF2_pos (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 < pF x (-1517 / 100000) (1517 / 5000) := by
  have := pF2_cert x h0 h1
  linarith

lemma certR2_0 (x : ℝ) :
    pR x (-1517 / 100000) (1517 / 5000) =
      (16450004524260960 / 6859) * (x - 0) ^ 0 * (1 - x) ^ 42 + (16349928205726667376 / 171475) * (x - 0) ^ 1 * (1 - x) ^ 41 + (7934688801523372324446 / 4286875) * (x - 0) ^ 2 * (1 - x) ^ 40 + (501108333212478404360088 / 21434375) * (x - 0) ^ 3 * (1 - x) ^ 39 + (4630083317187588647988297 / 21434375) * (x - 0) ^ 4 * (1 - x) ^ 38 + (3335711429844354418042892421 / 2143437500) * (x - 0) ^ 5 * (1 - x) ^ 37 + (7801677632578180691664815829 / 857375000) * (x - 0) ^ 6 * (1 - x) ^ 36 + (38049974539335920301070296273 / 857375000) * (x - 0) ^ 7 * (1 - x) ^ 35 + (1263076950615476332418954694365289 / 6859000000000) * (x - 0) ^ 8 * (1 - x) ^ 34 + (1131449940071098802723100547911669 / 1714750000000) * (x - 0) ^ 9 * (1 - x) ^ 33 + (14165755905136565877470086480253679 / 6859000000000) * (x - 0) ^ 10 * (1 - x) ^ 32 + (7817018731447233892996135599006693 / 1371800000000) * (x - 0) ^ 11 * (1 - x) ^ 31 + (1612759332493006064578341199917297 / 115520000000) * (x - 0) ^ 12 * (1 - x) ^ 30 + (838193732979835032228861880335617877 / 27436000000000) * (x - 0) ^ 13 * (1 - x) ^ 29 + (6584807367817350860148593787050629707 / 109744000000000) * (x - 0) ^ 14 * (1 - x) ^ 28 + (11651880227761655029019362205599988103 / 109744000000000) * (x - 0) ^ 15 * (1 - x) ^ 27 + (59631149832680520593859318086185571781 / 351180800000000) * (x - 0) ^ 16 * (1 - x) ^ 26 + (5400516899200830625484618034047228829 / 21948800000000) * (x - 0) ^ 17 * (1 - x) ^ 25 + (1869499216893265229235688004414310681 / 5776000000000) * (x - 0) ^ 18 * (1 - x) ^ 24 + (42477799006238423992339592906785303731 / 109744000000000) * (x - 0) ^ 19 * (1 - x) ^ 23 + (5778073348397586711783633178419998373 / 13718000000000) * (x - 0) ^ 20 * (1 - x) ^ 22 + (457976493994641549658410775555827207 / 1097440000000) * (x - 0) ^ 21 * (1 - x) ^ 21 + (8263309280214432973275210336961796187 / 21948800000000) * (x - 0) ^ 22 * (1 - x) ^ 20 + (446453873244061464241275659909090637 / 1444000000000) * (x - 0) ^ 23 * (1 - x) ^ 19 + (6336911297311354883051981249446793097 / 27436000000000) * (x - 0) ^ 24 * (1 - x) ^ 18 + (4301467418441515319158491570934251633 / 27436000000000) * (x - 0) ^ 25 * (1 - x) ^ 17 + (10595455154337618992852602499296707 / 109744000000) * (x - 0) ^ 26 * (1 - x) ^ 16 + (18459172173171627758633442599470983 / 342950000000) * (x - 0) ^ 27 * (1 - x) ^ 15 + (1486709958202578411171582506931570987 / 54872000000000) * (x - 0) ^ 28 * (1 - x) ^ 14 + (84188461566665916452663275141125081 / 6859000000000) * (x - 0) ^ 29 * (1 - x) ^ 13 + (34184541315678542517370825395017229 / 6859000000000) * (x - 0) ^ 30 * (1 - x) ^ 12 + (2475906837685130084450110025734329 / 1371800000000) * (x - 0) ^ 31 * (1 - x) ^ 11 + (198693725423055801570665963827923 / 342950000000) * (x - 0) ^ 32 * (1 - x) ^ 10 + (280545791390105302939647265327107 / 1714750000000) * (x - 0) ^ 33 * (1 - x) ^ 9 + (14533748752803270556425039095373 / 361000000000) * (x - 0) ^ 34 * (1 - x) ^ 8 + (14625974345397859805743021318857 / 1714750000000) * (x - 0) ^ 35 * (1 - x) ^ 7 + (525314100064147952724847203903 / 342950000000) * (x - 0) ^ 36 * (1 - x) ^ 6 + (78321065023088792450969455971 / 342950000000) * (x - 0) ^ 37 * (1 - x) ^ 5 + (23551619015356502085784538793 / 857375000000) * (x - 0) ^ 38 * (1 - x) ^ 4 + (1095947576256475336000261131 / 428687500000) * (x - 0) ^ 39 * (1 - x) ^ 3 + (1181981080845731427884836569 / 6859000000000) * (x - 0) ^ 40 * (1 - x) ^ 2 + (3366991298500807897269 / 451250000) * (x - 0) ^ 41 * (1 - x) ^ 1 + (96976555455618 / 625) * (x - 0) ^ 42 * (1 - x) ^ 0 := by
  simp only [pR, e0R, e1R, e2R]
  ring

lemma pR2_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pR x (-1517 / 100000) (1517 / 5000) := by
  rw [certR2_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma interp {p : ℝ → ℝ → ℝ → ℝ} (hp : ∀ x A B, p x A B = p x 0 0 + A * (p x 1 0 - p x 0 0)
      + B * (p x 0 1 - p x 0 0)) (x A : ℝ) :
    p x A ((-433 / 356) * A + (10144179 / 35600000)) = (((-1517 / 100000) - A) * (12500 / 89)) * p x (-2229 / 100000) (15603 / 50000)
      + (1 - (((-1517 / 100000) - A) * (12500 / 89))) * p x (-1517 / 100000) (1517 / 5000) := by
  rw [hp x A, hp x (-2229 / 100000), hp x (-1517 / 100000)]
  ring

lemma pN_affine (x A B : ℝ) : pN x A B = pN x 0 0 + A * (pN x 1 0 - pN x 0 0)
    + B * (pN x 0 1 - pN x 0 0) := by
  simp only [pN]; ring

lemma pF_affine (x A B : ℝ) : pF x A B = pF x 0 0 + A * (pF x 1 0 - pF x 0 0)
    + B * (pF x 0 1 - pF x 0 0) := by
  simp only [pF]; ring

lemma pR_affine (x A B : ℝ) : pR x A B = pR x 0 0 + A * (pR x 1 0 - pR x 0 0)
    + B * (pR x 0 1 - pR x 0 0) := by
  simp only [pR]; ring

section
variable {x A : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) (hA1 : (-2229 / 100000) ≤ A) (hA2 : A ≤ (-1517 / 100000))
include h0 h1 hA1 hA2

lemma pN_nonneg : 0 ≤ pN x A ((-433 / 356) * A + (10144179 / 35600000)) := by
  rw [interp pN_affine]
  have hm0 : 0 ≤ (((-1517 / 100000) - A) * (12500 / 89)) := by nlinarith
  have hm1 : 0 ≤ 1 - (((-1517 / 100000) - A) * (12500 / 89)) := by nlinarith
  have := pN1_cert x h0 h1
  have := pN2_cert x h0 h1
  positivity

lemma pR_nonneg : 0 ≤ pR x A ((-433 / 356) * A + (10144179 / 35600000)) := by
  rw [interp pR_affine]
  have hm0 : 0 ≤ (((-1517 / 100000) - A) * (12500 / 89)) := by nlinarith
  have hm1 : 0 ≤ 1 - (((-1517 / 100000) - A) * (12500 / 89)) := by nlinarith
  have := pR1_cert x h0 h1
  have := pR2_cert x h0 h1
  positivity

lemma pF_pos : 0 < pF x A ((-433 / 356) * A + (10144179 / 35600000)) := by
  rw [interp pF_affine]
  have hm0 : 0 ≤ (((-1517 / 100000) - A) * (12500 / 89)) := by nlinarith
  have hm1 : 0 ≤ 1 - (((-1517 / 100000) - A) * (12500 / 89)) := by nlinarith
  have e1 := pF1_pos x h0 h1
  have e2 := pF2_pos x h0 h1
  rcases hm0.lt_or_eq with h | h
  · have := mul_pos h e1
    have := mul_nonneg hm1 e2.le
    linarith
  · rw [← h]
    simp only [zero_mul, sub_zero, one_mul, zero_add]
    exact e2

end

lemma qx_eq (T : ℝ) : qP.eval T = 1000 - 558 * (T ^ 2) + 223 * (T ^ 2) ^ 2 - 195 * (T ^ 2) ^ 3 + 109 * (T ^ 2) ^ 4 - 57 * (T ^ 2) ^ 5 := by
  rw [qP_eval]
  ring

lemma certQlo (x : ℝ) : 1000 - 558 * x + 223 * x ^ 2 - 195 * x ^ 3 + 109 * x ^ 4 - 57 * x ^ 5 - 521 = 479 * (x - 0) ^ 0 * (1 - x) ^ 5 + 1837 * (x - 0) ^ 1 * (1 - x) ^ 4 + 2781 * (x - 0) ^ 2 * (1 - x) ^ 3 + 1916 * (x - 0) ^ 3 * (1 - x) ^ 2 + 551 * (x - 0) ^ 4 * (1 - x) ^ 1 + 1 * (x - 0) ^ 5 * (1 - x) ^ 0 := by
  ring

lemma certQhi (x : ℝ) : 1001 - (1000 - 558 * x + 223 * x ^ 2 - 195 * x ^ 3 + 109 * x ^ 4 - 57 * x ^ 5) = 1 * (x - 0) ^ 0 * (1 - x) ^ 5 + 563 * (x - 0) ^ 1 * (1 - x) ^ 4 + 2019 * (x - 0) ^ 2 * (1 - x) ^ 3 + 2884 * (x - 0) ^ 3 * (1 - x) ^ 2 + 1849 * (x - 0) ^ 4 * (1 - x) ^ 1 + 479 * (x - 0) ^ 5 * (1 - x) ^ 0 := by
  ring

lemma qP_bounds (T : ℝ) (hT : T ^ 2 ≤ 1) : 521 ≤ qP.eval T ∧ qP.eval T ≤ 1001 := by
  rw [qx_eq]
  have hx0 : 0 ≤ T ^ 2 := sq_nonneg T
  generalize T ^ 2 = x at *
  have c1 := certQlo x
  have c2 := certQhi x
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  have p1 : 0 ≤ 479 * (x - 0) ^ 0 * (1 - x) ^ 5 + 1837 * (x - 0) ^ 1 * (1 - x) ^ 4 + 2781 * (x - 0) ^ 2 * (1 - x) ^ 3 + 1916 * (x - 0) ^ 3 * (1 - x) ^ 2 + 551 * (x - 0) ^ 4 * (1 - x) ^ 1 + 1 * (x - 0) ^ 5 * (1 - x) ^ 0 := by
    generalize x - 0 = a at *
    generalize 1 - x = b at *
    positivity
  have p2 : 0 ≤ 1 * (x - 0) ^ 0 * (1 - x) ^ 5 + 563 * (x - 0) ^ 1 * (1 - x) ^ 4 + 2019 * (x - 0) ^ 2 * (1 - x) ^ 3 + 2884 * (x - 0) ^ 3 * (1 - x) ^ 2 + 1849 * (x - 0) ^ 4 * (1 - x) ^ 1 + 479 * (x - 0) ^ 5 * (1 - x) ^ 0 := by
    generalize x - 0 = a at *
    generalize 1 - x = b at *
    positivity
  constructor <;> linarith

lemma qP_pos (c t : ℝ) : 0 < qP.eval (Th c t) := by
  have := (qP_bounds (Th c t) (Th_sq_lt c t).le).1
  linarith

def aW (c : ℝ) : ℝ → ℝ := fun t => 760 / c * Real.cosh (c * t) / qP.eval (Th c t)

lemma r_bound (y : ℝ) (h0 : 0 ≤ y) (h1 : y ≤ 1) : |(61577 / 256) + (-9847 / 384) * y ^ 1 + (11561 / 480) * y ^ 2 + (-577 / 80) * y ^ 3 + (57 / 10) * y ^ 4| ≤ (1164197 / 3840) := by
  have p1 : 0 ≤ y ^ 1 := pow_nonneg h0 1
  have q1 : y ^ 1 ≤ 1 := pow_le_one₀ h0 h1
  have p2 : 0 ≤ y ^ 2 := pow_nonneg h0 2
  have q2 : y ^ 2 ≤ 1 := pow_le_one₀ h0 h1
  have p3 : 0 ≤ y ^ 3 := pow_nonneg h0 3
  have q3 : y ^ 3 ≤ 1 := pow_le_one₀ h0 h1
  have p4 : 0 ≤ y ^ 4 := pow_nonneg h0 4
  have q4 : y ^ 4 ≤ 1 := pow_le_one₀ h0 h1
  rw [abs_le]
  constructor <;> linarith

section
variable {c : ℝ} (hc : 0 < c)
include hc

lemma aW_ge_cosh (t : ℝ) : 760 / 1001 / c * Real.cosh (c * t) ≤ aW c t := by
  have hq := qP_bounds (Th c t) (Th_sq_lt c t).le
  have hC := Real.cosh_pos (c * t)
  unfold aW
  rw [show 760 / 1001 / c * Real.cosh (c * t) = 760 / c * Real.cosh (c * t) / 1001 by
    field_simp]
  exact div_le_div_of_nonneg_left (by positivity) (by linarith) hq.2

lemma aW_ge (t : ℝ) : 760 / 1001 / c ≤ aW c t := by
  have h := aW_ge_cosh hc t
  have h1 := Real.one_le_cosh (c * t)
  have h0 : 0 < 760 / 1001 / c := by positivity
  nlinarith

lemma aW_pos (t : ℝ) : 0 < aW c t := lt_of_lt_of_le (by positivity) (aW_ge hc t)

lemma contDiff_aW : ContDiff ℝ ∞ (aW c) := by
  have hT := contDiff_Th c
  have e : (fun t => qP.eval (Th c t)) = fun t => 1000 - 558 * Th c t ^ 2 + 223 * Th c t ^ 4 - 195 * Th c t ^ 6 + 109 * Th c t ^ 8 - 57 * Th c t ^ 10 :=
    funext fun t => qP_eval _
  have hq : ContDiff ℝ ∞ (fun t => qP.eval (Th c t)) := by
    rw [e]
    fun_prop
  exact (contDiff_const.mul (contDiff_cosh_mul c)).div hq (fun t => (qP_pos c t).ne')

lemma hasDerivAt_aW (t : ℝ) :
    HasDerivAt (aW c) (c * (n1P.eval (Th c t) / qP.eval (Th c t)) * aW c t) t := by
  have hq := (qP_pos c t).ne'
  have hC := (Real.cosh_pos (c * t)).ne'
  have h := ((hasDerivAt_cosh_mul c t).const_mul (760 / c)).div
    (hasDerivAt_evalTh qP c t) hq
  unfold aW
  refine h.congr_deriv ?_
  simp only [n1P, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
    Polynomial.eval_one, Polynomial.eval_pow]
  unfold Th
  field_simp

lemma hub_aW : hub (aW c) = fun t => c ^ 1 * (n1P.eval (Th c t) / qP.eval (Th c t) ^ (0 + 1)) := by
  funext t
  unfold hub
  rw [(hasDerivAt_aW hc t).deriv]
  have := (aW_pos hc t).ne'
  field_simp
  simp

end

lemma deriv_cratTh (n : Polynomial ℝ) (k m : ℕ) (c : ℝ) :
    deriv (fun t => c ^ m * (n.eval (Th c t) / qP.eval (Th c t) ^ (k + 1)))
      = fun t => c ^ (m + 1) * ((dnum n qP k).eval (Th c t) / qP.eval (Th c t) ^ (k + 2)) := by
  funext t
  refine (((hasDerivAt_ratTh n qP k c t (qP_pos c t).ne').const_mul (c ^ m)).congr_deriv ?_).deriv
  ring

lemma d1_aW {c : ℝ} (hc : 0 < c) :
    deriv (hub (aW c)) = fun t => c ^ 2 * (n2P.eval (Th c t) / qP.eval (Th c t) ^ (1 + 1)) := by
  rw [hub_aW hc, deriv_cratTh]
  rfl

lemma d2_aW {c : ℝ} (hc : 0 < c) :
    deriv (deriv (hub (aW c))) = fun t => c ^ 3 * (n3P.eval (Th c t) / qP.eval (Th c t) ^ (2 + 1)) := by
  rw [d1_aW hc, deriv_cratTh]
  rfl

lemma d3_aW {c : ℝ} (hc : 0 < c) :
    deriv (deriv (deriv (hub (aW c)))) = fun t => c ^ 4 * (n4P.eval (Th c t) / qP.eval (Th c t) ^ 4) := by
  rw [d2_aW hc, deriv_cratTh]
  rfl

lemma u_aW {c : ℝ} (hc : 0 < c) (t : ℝ) :
    1 / aW c t ^ 2 = c ^ 2 / 577600 * (1 - Th c t ^ 2) * qP.eval (Th c t) ^ 2 := by
  have hq := (qP_pos c t).ne'
  have hC := (Real.cosh_pos (c * t)).ne'
  rw [one_sub_Th_sq]
  unfold aW
  field_simp
  ring

lemma N_aW {c : ℝ} (hc : 0 < c) (α β t : ℝ) :
    rA (-α) (-β) (aW c) t - qA (-α) (-β) (aW c) t
      = c ^ 2 * EN (α * c ^ 2) (β * c ^ 2) (Th c t) (qP.eval (Th c t)) (n1P.eval (Th c t))
        (n2P.eval (Th c t)) (n3P.eval (Th c t)) (n4P.eval (Th c t)) / qP.eval (Th c t) ^ 4 := by
  have hq := (qP_pos c t).ne'
  simp only [rA, qA, piE, sigE, h1A, h1A1, h3A]
  rw [d3_aW hc, d2_aW hc, d1_aW hc, hub_aW hc, u_aW hc]
  simp only [EN]
  field_simp
  ring

lemma R_aW {c : ℝ} (hc : 0 < c) (α β t : ℝ) :
    rA (-α) (-β) (aW c) t
      = c ^ 2 * ER (α * c ^ 2) (β * c ^ 2) (Th c t) (qP.eval (Th c t)) (n1P.eval (Th c t))
        (n2P.eval (Th c t)) (n3P.eval (Th c t)) / qP.eval (Th c t) ^ 4 := by
  have hq := (qP_pos c t).ne'
  simp only [rA, piE, h1A1]
  rw [d2_aW hc, d1_aW hc, hub_aW hc, u_aW hc]
  simp only [ER]
  field_simp
  ring

lemma F_aW {c : ℝ} (hc : 0 < c) (α β t : ℝ) :
    1 - α / 3 * scalH (aW c) t - 4 * β * ((hub (aW c) t ^ 2 + 1 / aW c t ^ 2) / 2)
      = EF (α * c ^ 2) (β * c ^ 2) (Th c t) (qP.eval (Th c t)) (n1P.eval (Th c t))
        (n2P.eval (Th c t)) / qP.eval (Th c t) ^ 2 := by
  have hq := (qP_pos c t).ne'
  simp only [scalH]
  rw [d1_aW hc, hub_aW hc, u_aW hc]
  simp only [EF]
  field_simp
  ring

section
variable {c α β : ℝ} (hc : 0 < c) (hA1 : (-2229 / 100000) ≤ α * c ^ 2) (hA2 : α * c ^ 2 ≤ (-1517 / 100000))
  (hB : β * c ^ 2 = (-433 / 356) * (α * c ^ 2) + (10144179 / 35600000))
include hc hA1 hA2 hB

lemma N_aW_nonneg (t : ℝ) : 0 ≤ rA (-α) (-β) (aW c) t - qA (-α) (-β) (aW c) t := by
  rw [N_aW hc, EN_eq, hB]
  have hx := Th_sq_lt c t
  have := pN_nonneg (sq_nonneg (Th c t)) hx.le hA1 hA2
  have := qP_pos c t
  have : 0 < 1 - Th c t ^ 2 := by linarith
  positivity

lemma R_aW_nonneg (t : ℝ) : 0 ≤ rA (-α) (-β) (aW c) t := by
  rw [R_aW hc, ER_eq, hB]
  have hx := Th_sq_lt c t
  have := pR_nonneg (sq_nonneg (Th c t)) hx.le hA1 hA2
  have := qP_pos c t
  positivity

lemma F_aW_pos (t : ℝ) :
    0 < 1 - α / 3 * scalH (aW c) t - 4 * β * ((hub (aW c) t ^ 2 + 1 / aW c t ^ 2) / 2) := by
  rw [F_aW hc, EF_eq, hB]
  have hx := Th_sq_lt c t
  have := pF_pos (sq_nonneg (Th c t)) hx.le hA1 hA2
  have := qP_pos c t
  positivity

end

def etaW (c : ℝ) (t : ℝ) : ℝ :=
  1 / 760 * ((194423 / 256) * Real.arctan (Real.sinh (c * t))
    + Th c t * (Real.cosh (c * t))⁻¹ * ((61577 / 256) + (-9847 / 384) * Th c t ^ 2 + (11561 / 480) * Th c t ^ 4 + (-577 / 80) * Th c t ^ 6 + (57 / 10) * Th c t ^ 8))

lemma etaW_neg (c t : ℝ) : etaW c (-t) = -etaW c t := by
  unfold etaW Th
  simp only [mul_neg, Real.sinh_neg, Real.cosh_neg, Real.arctan_neg]
  ring

section
variable {c : ℝ} (hc : 0 < c)
include hc

lemma hasDerivAt_etaW (t : ℝ) : HasDerivAt (etaW c) (1 / aW c t) t := by
  have hC := (Real.cosh_pos (c * t)).ne'
  have hq := (qP_pos c t).ne'
  have hA : HasDerivAt (fun t => Real.arctan (Real.sinh (c * t))) (c * (Real.cosh (c * t))⁻¹) t := by
    have h2 := (Real.hasDerivAt_arctan (Real.sinh (c * t))).comp t (hasDerivAt_sinh_mul c t)
    refine h2.congr_deriv ?_
    have e : 1 + Real.sinh (c * t) ^ 2 = Real.cosh (c * t) ^ 2 := by rw [Real.cosh_sq]; ring
    rw [e]
    field_simp
  have hS : HasDerivAt (fun t => (Real.cosh (c * t))⁻¹) (-(c * Th c t * (Real.cosh (c * t))⁻¹)) t := by
    refine ((hasDerivAt_cosh_mul c t).inv hC).congr_deriv ?_
    unfold Th
    field_simp
  have hT := hasDerivAt_Th c t
  have hr := (((((hasDerivAt_const t ((61577 / 256) : ℝ)).add ((hT.pow 2).const_mul ((-9847 / 384) : ℝ))).add ((hT.pow 4).const_mul ((11561 / 480) : ℝ))).add ((hT.pow 6).const_mul ((-577 / 80) : ℝ))).add ((hT.pow 8).const_mul ((57 / 10) : ℝ)))
  have h := ((hA.const_mul (194423 / 256)).add ((hT.mul hS).mul hr)).const_mul (1 / 760)
  unfold etaW
  refine h.congr_deriv ?_
  simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat,
    show (2 : ℕ) - 1 = 1 from rfl, show (4 : ℕ) - 1 = 3 from rfl, show (6 : ℕ) - 1 = 5 from rfl, show (8 : ℕ) - 1 = 7 from rfl, pow_one]
  unfold aW
  rw [qP_eval]
  field_simp
  ring

lemma etaW_mono : Monotone (etaW c) :=
  monotone_of_deriv_nonneg (fun t => (hasDerivAt_etaW hc t).differentiableAt)
    (fun t => by rw [(hasDerivAt_etaW hc t).deriv]; exact (one_div_pos.2 (aW_pos hc t)).le)

lemma etaW_tendsto : Tendsto (etaW c) atTop (𝓝 ((194423 / 194560) * (π / 2))) := by
  have h1 : Tendsto (fun t => Real.arctan (Real.sinh (c * t))) atTop (𝓝 (π / 2)) :=
    (tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds).comp (tendsto_sinh_mul hc)
  have hz : Tendsto (fun t => (1164197 / 3840) * (Real.cosh (c * t))⁻¹) atTop (𝓝 0) := by
    simpa using ((tendsto_cosh_mul hc).inv_tendsto_atTop).const_mul ((1164197 / 3840) : ℝ)
  have h2 : Tendsto (fun t => Th c t * (Real.cosh (c * t))⁻¹ * ((61577 / 256) + (-9847 / 384) * Th c t ^ 2 + (11561 / 480) * Th c t ^ 4 + (-577 / 80) * Th c t ^ 6 + (57 / 10) * Th c t ^ 8)) atTop (𝓝 0) := by
    refine squeeze_zero_norm (fun t => ?_) hz
    have hT := Th_sq_lt c t
    have hTa := Th_abs c t
    have hC := Real.cosh_pos (c * t)
    have hr : |(61577 / 256) + (-9847 / 384) * Th c t ^ 2 + (11561 / 480) * Th c t ^ 4 + (-577 / 80) * Th c t ^ 6 + (57 / 10) * Th c t ^ 8| ≤ (1164197 / 3840) := by
      have e : ((61577 / 256) + (-9847 / 384) * Th c t ^ 2 + (11561 / 480) * Th c t ^ 4 + (-577 / 80) * Th c t ^ 6 + (57 / 10) * Th c t ^ 8) = (61577 / 256) + (-9847 / 384) * (Th c t ^ 2) ^ 1 + (11561 / 480) * (Th c t ^ 2) ^ 2 + (-577 / 80) * (Th c t ^ 2) ^ 3 + (57 / 10) * (Th c t ^ 2) ^ 4 := by ring
      rw [e]
      exact r_bound _ (sq_nonneg _) hT.le
    rw [Real.norm_eq_abs, abs_mul, abs_mul, abs_of_pos (inv_pos.2 hC)]
    have hi : 0 < (Real.cosh (c * t))⁻¹ := inv_pos.2 hC
    calc |Th c t| * (Real.cosh (c * t))⁻¹ * |(61577 / 256) + (-9847 / 384) * Th c t ^ 2 + (11561 / 480) * Th c t ^ 4 + (-577 / 80) * Th c t ^ 6 + (57 / 10) * Th c t ^ 8|
        ≤ 1 * (Real.cosh (c * t))⁻¹ * (1164197 / 3840) := by gcongr
      _ = (1164197 / 3840) * (Real.cosh (c * t))⁻¹ := by ring
  have h := ((h1.const_mul (194423 / 256)).add h2).const_mul (1 / 760)
  have e : ((194423 / 194560) * (π / 2) : ℝ) = 1 / 760 * ((194423 / 256) * (π / 2) + 0) := by ring
  rw [e]
  exact h

lemma etaW_le (t : ℝ) : etaW c t ≤ (194423 / 194560) * (π / 2) :=
  (etaW_mono hc).ge_of_tendsto (etaW_tendsto hc) t

lemma etaW_abs (t : ℝ) : |etaW c t| ≤ (194423 / 194560) * (π / 2) := by
  have h1 := etaW_le hc t
  have h2 := etaW_le hc (-t)
  rw [etaW_neg] at h2
  rw [abs_le]
  constructor <;> linarith

lemma lipschitz_etaW : LipschitzWith ⟨1001 * c / 760, by positivity⟩ (etaW c) := by
  refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hasDerivAt_etaW hc t).differentiableAt)
    (fun t => ?_)
  rw [(hasDerivAt_etaW hc t).deriv]
  have ha := aW_pos hc t
  have hg := aW_ge hc t
  have h3 : ‖1 / aW c t‖ ≤ 1001 * c / 760 := by
    rw [Real.norm_eq_abs, abs_of_pos (one_div_pos.2 ha), div_le_iff₀ ha]
    have h5 : 1001 * c / 760 * (760 / 1001 / c) = 1 := by field_simp
    nlinarith [mul_le_mul_of_nonneg_left hg (by positivity : (0:ℝ) ≤ 1001 * c / 760)]
  exact_mod_cast h3

lemma aW_atTop : Tendsto (aW c) atTop atTop :=
  tendsto_atTop_mono (aW_ge_cosh hc) ((tendsto_cosh_mul hc).const_mul_atTop (by positivity))

lemma aW_atBot : Tendsto (aW c) atBot atTop :=
  tendsto_atTop_mono (aW_ge_cosh hc) ((tendsto_cosh_mul_atBot hc).const_mul_atTop (by positivity))

lemma hub_aW_bound : ∃ C, ∀ t, |hub (aW c) t| ≤ C := by
  obtain ⟨M, hM⟩ := poly_bound n1P
  refine ⟨c * (M / 521), fun t => ?_⟩
  have hq := qP_bounds (Th c t) (Th_sq_lt c t).le
  have h1 := hM (Th c t) (Th_abs c t)
  have hM0 : 0 ≤ M := (abs_nonneg _).trans h1
  rw [hub_aW hc]
  simp only [pow_one, zero_add]
  rw [abs_mul, abs_of_pos hc, abs_div, abs_of_pos (by linarith : (0:ℝ) < qP.eval (Th c t))]
  exact mul_le_mul_of_nonneg_left (div_le_div₀ hM0 h1 (by norm_num) hq.1) hc.le

lemma Y_aW_bound : ∃ C, ∀ t, |deriv (hub (aW c)) t - 1 / aW c t ^ 2| ≤ C := by
  obtain ⟨M, hM⟩ := poly_bound n2P
  refine ⟨c ^ 2 * (M / 521 ^ 2) + (1001 * c / 760) ^ 2, fun t => ?_⟩
  have hq := qP_bounds (Th c t) (Th_sq_lt c t).le
  have h1 := hM (Th c t) (Th_abs c t)
  have hM0 : 0 ≤ M := (abs_nonneg _).trans h1
  have ha := aW_pos hc t
  have hg := aW_ge hc t
  have hu : |1 / aW c t ^ 2| ≤ (1001 * c / 760) ^ 2 := by
    rw [abs_of_pos (by positivity), one_div, ← inv_pow]
    have : (aW c t)⁻¹ ≤ 1001 * c / 760 := by
      rw [inv_le_comm₀ ha (by positivity)]
      have e : (1001 * c / 760)⁻¹ = 760 / 1001 / c := by field_simp
      rw [e]; exact hg
    exact pow_le_pow_left₀ (inv_pos.2 ha).le this 2
  have hd : |deriv (hub (aW c)) t| ≤ c ^ 2 * (M / 521 ^ 2) := by
    rw [d1_aW hc]
    simp only
    rw [abs_mul, abs_of_pos (by positivity), abs_div,
      abs_of_pos (pow_pos (by linarith : (0:ℝ) < qP.eval (Th c t)) _)]
    refine mul_le_mul_of_nonneg_left (div_le_div₀ hM0 h1 (by norm_num) ?_) (by positivity)
    exact pow_le_pow_left₀ (by norm_num) hq.1 _
  calc |deriv (hub (aW c)) t - 1 / aW c t ^ 2|
      ≤ |deriv (hub (aW c)) t| + |1 / aW c t ^ 2| := abs_sub _ _
    _ ≤ _ := add_le_add hd hu

end

end Pmid

namespace Phi

/-- `q(T)` of profile `Phi` (ratio `20 ≤ β/|α| ≤ 28`). -/
def qP : Polynomial ℝ :=
  1000 - 388 * Polynomial.X ^ 2 + 101 * Polynomial.X ^ 4 - 88 * Polynomial.X ^ 6 + 38 * Polynomial.X ^ 8 - 24 * Polynomial.X ^ 10

def n1P : Polynomial ℝ :=
  Polynomial.X * qP - (1 - Polynomial.X ^ 2) * Polynomial.derivative qP

def n2P : Polynomial ℝ := dnum n1P qP 0
def n3P : Polynomial ℝ := dnum n2P qP 1
def n4P : Polynomial ℝ := dnum n3P qP 2

lemma qP_eval (T : ℝ) : qP.eval T = 1000 - 388 * T ^ 2 + 101 * T ^ 4 - 88 * T ^ 6 + 38 * T ^ 8 - 24 * T ^ 10 := by
  simp [qP]

lemma dqP_eval (T : ℝ) : (Polynomial.derivative qP).eval T = -776 * T + 404 * T ^ 3 - 528 * T ^ 5 + 304 * T ^ 7 - 240 * T ^ 9 := by
  simp [qP]
  ring

lemma n1P_eval (T : ℝ) : n1P.eval T = 1776 * T - 1568 * T ^ 3 + 1033 * T ^ 5 - 920 * T ^ 7 + 582 * T ^ 9 - 264 * T ^ 11 := by
  simp [n1P, qP]
  ring

lemma dn1P_eval (T : ℝ) : (Polynomial.derivative n1P).eval T = 1776 - 4704 * T ^ 2 + 5165 * T ^ 4 - 6440 * T ^ 6 + 5238 * T ^ 8 - 2904 * T ^ 10 := by
  simp [n1P, qP]
  ring

lemma n2P_eval (T : ℝ) : n2P.eval T = 1776000 - 5790912 * T ^ 2 + 9250168 * T ^ 4 - 11937860 * T ^ 6 + 12943369 * T ^ 8 - 10231797 * T ^ 10 + 4906604 * T ^ 12 - 1096948 * T ^ 14 + 253412 * T ^ 16 - 88164 * T ^ 18 + 22464 * T ^ 20 - 6336 * T ^ 22 := by
  simp only [n2P, dnum, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_add,
    Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_natCast,
    qP_eval, dqP_eval, n1P_eval, dn1P_eval]
  push_cast
  ring

lemma dn2P_eval (T : ℝ) : (Polynomial.derivative n2P).eval T = -11581824 * T + 37000672 * T ^ 3 - 71627160 * T ^ 5 + 103546952 * T ^ 7 - 102317970 * T ^ 9 + 58879248 * T ^ 11 - 15357272 * T ^ 13 + 4054592 * T ^ 15 - 1586952 * T ^ 17 + 449280 * T ^ 19 - 139392 * T ^ 21 := by
  have h : n2P = Polynomial.C 1776000 * Polynomial.X ^ 0
      - Polynomial.C 5790912 * Polynomial.X ^ 2
      + Polynomial.C 9250168 * Polynomial.X ^ 4
      - Polynomial.C 11937860 * Polynomial.X ^ 6
      + Polynomial.C 12943369 * Polynomial.X ^ 8
      - Polynomial.C 10231797 * Polynomial.X ^ 10
      + Polynomial.C 4906604 * Polynomial.X ^ 12
      - Polynomial.C 1096948 * Polynomial.X ^ 14
      + Polynomial.C 253412 * Polynomial.X ^ 16
      - Polynomial.C 88164 * Polynomial.X ^ 18
      + Polynomial.C 22464 * Polynomial.X ^ 20
      - Polynomial.C 6336 * Polynomial.X ^ 22 := by
    apply Polynomial.funext
    intro T
    rw [n2P_eval]
    simp
  rw [h]
  simp
  ring

lemma n3P_eval (T : ℝ) : n3P.eval T = -8825472000 * T + 39897388288 * T ^ 3 - 97314327616 * T ^ 5 + 169140264256 * T ^ 7 - 212447120440 * T ^ 9 + 179225198256 * T ^ 11 - 89685607354 * T ^ 13 + 20555993458 * T ^ 15 + 2082634380 * T ^ 17 - 4504379724 * T ^ 19 + 2443769336 * T ^ 21 - 608273768 * T ^ 23 + 32786256 * T ^ 25 + 11905008 * T ^ 27 - 6202944 * T ^ 29 + 1748736 * T ^ 31 - 304128 * T ^ 33 := by
  simp only [n3P, dnum, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_add,
    Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_natCast,
    qP_eval, dqP_eval, n2P_eval, dn2P_eval]
  push_cast
  ring

lemma dn3P_eval (T : ℝ) : (Polynomial.derivative n3P).eval T = -8825472000 + 119692164864 * T ^ 2 - 486571638080 * T ^ 4 + 1183981849792 * T ^ 6 - 1912024083960 * T ^ 8 + 1971477180816 * T ^ 10 - 1165912895602 * T ^ 12 + 308339901870 * T ^ 14 + 35404784460 * T ^ 16 - 85583214756 * T ^ 18 + 51319156056 * T ^ 20 - 13990296664 * T ^ 22 + 819656400 * T ^ 24 + 321435216 * T ^ 26 - 179885376 * T ^ 28 + 54210816 * T ^ 30 - 10036224 * T ^ 32 := by
  have h : n3P = -Polynomial.C 8825472000 * Polynomial.X ^ 1
      + Polynomial.C 39897388288 * Polynomial.X ^ 3
      - Polynomial.C 97314327616 * Polynomial.X ^ 5
      + Polynomial.C 169140264256 * Polynomial.X ^ 7
      - Polynomial.C 212447120440 * Polynomial.X ^ 9
      + Polynomial.C 179225198256 * Polynomial.X ^ 11
      - Polynomial.C 89685607354 * Polynomial.X ^ 13
      + Polynomial.C 20555993458 * Polynomial.X ^ 15
      + Polynomial.C 2082634380 * Polynomial.X ^ 17
      - Polynomial.C 4504379724 * Polynomial.X ^ 19
      + Polynomial.C 2443769336 * Polynomial.X ^ 21
      - Polynomial.C 608273768 * Polynomial.X ^ 23
      + Polynomial.C 32786256 * Polynomial.X ^ 25
      + Polynomial.C 11905008 * Polynomial.X ^ 27
      - Polynomial.C 6202944 * Polynomial.X ^ 29
      + Polynomial.C 1748736 * Polynomial.X ^ 31
      - Polynomial.C 304128 * Polynomial.X ^ 33 := by
    apply Polynomial.funext
    intro T
    rw [n3P_eval]
    simp
  rw [h]
  simp
  ring

lemma n4P_eval (T : ℝ) : n4P.eval T = -8825472000000 + 111396221184000 * T ^ 2 - 532896727904768 * T ^ 4 + 1527080237331968 * T ^ 6 - 2945225520409856 * T ^ 8 + 3832512822199008 * T ^ 10 - 3173437635176488 * T ^ 12 + 1387309014528288 * T ^ 14 + 81515075855566 * T ^ 16 - 602743711755768 * T ^ 18 + 523048730445426 * T ^ 20 - 274569270699392 * T ^ 22 + 89132015217680 * T ^ 24 - 14031377065728 * T ^ 26 - 1698346270512 * T ^ 28 + 2092318742016 * T ^ 30 - 806396521120 * T ^ 32 + 165860140416 * T ^ 34 - 20804848992 * T ^ 36 + 3684750336 * T ^ 38 - 863723520 * T ^ 40 + 167878656 * T ^ 42 - 21897216 * T ^ 44 := by
  simp only [n4P, dnum, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_add,
    Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_natCast,
    qP_eval, dqP_eval, n3P_eval, dn3P_eval]
  push_cast
  ring

def EN (A B T q n1 n2 n3 n4 : ℝ) : ℝ :=
  -4*A*T ^ 4*q ^ 8/454331269681 - 4*A*T ^ 2*n1 ^ 2*q ^ 4/674041 + 4*A*T ^ 2*n2*q ^ 4/674041 + 8*A*T ^ 2*q ^ 8/454331269681 + 4*A*n1 ^ 2*q ^ 4/674041 + 6*A*n1*n3 + 12*A*n2 ^ 2 - 4*A*n2*q ^ 4/674041 + 2*A*n4 - 4*A*q ^ 8/454331269681 - 4*B*T ^ 4*q ^ 8/454331269681 + 4*B*T ^ 2*n1 ^ 2*q ^ 4/674041 - 4*B*T ^ 2*n2*q ^ 4/674041 + 8*B*T ^ 2*q ^ 8/454331269681 + 4*B*n1 ^ 2*n2 - 4*B*n1 ^ 2*q ^ 4/674041 + 4*B*n2*q ^ 4/674041 - 4*B*q ^ 8/454331269681 - 2*T ^ 2*q ^ 6/674041 - 2*n2*q ^ 2 + 2*q ^ 6/674041

def EF (A B T q n1 n2 : ℝ) : ℝ :=
  2*A*T ^ 2*q ^ 4/674041 - 4*A*n1 ^ 2 - 2*A*n2 - 2*A*q ^ 4/674041 + 2*B*T ^ 2*q ^ 4/674041 - 2*B*n1 ^ 2 - 2*B*q ^ 4/674041 + q ^ 2

def ER (A B T q n1 n2 n3 : ℝ) : ℝ :=
  -3*A*T ^ 4*q ^ 8/454331269681 - 6*A*T ^ 2*n1 ^ 2*q ^ 4/674041 + 6*A*T ^ 2*q ^ 8/454331269681 - 18*A*n1 ^ 2*n2 + 6*A*n1 ^ 2*q ^ 4/674041 - 6*A*n1*n3 + 3*A*n2 ^ 2 - 3*A*q ^ 8/454331269681 - 3*B*T ^ 4*q ^ 8/454331269681 + 6*B*T ^ 2*n1 ^ 2*q ^ 4/674041 + 6*B*T ^ 2*q ^ 8/454331269681 - 3*B*n1 ^ 4 - 6*B*n1 ^ 2*q ^ 4/674041 - 3*B*q ^ 8/454331269681 - 3*T ^ 2*q ^ 6/674041 + 3*n1 ^ 2*q ^ 2 + 3*q ^ 6/674041

def e0N (x : ℝ) : ℝ :=
  -(394193632000000000 / 674041) + (2614324857216000000 / 674041) * x - (6373339123448192000 / 674041) * x ^ 2 + (11285744455977130496 / 674041) * x ^ 3 - (14344334290737410432 / 674041) * x ^ 4 + (13369670186109385600 / 674041) * x ^ 5 - (8747118700361823344 / 674041) * x ^ 6 + (4916107950239161896 / 674041) * x ^ 7 - (2794141334366277146 / 674041) * x ^ 8 + (1400497044645709456 / 674041) * x ^ 9 - (555367009091530688 / 674041) * x ^ 10 + (126420726944583056 / 674041) * x ^ 11 + (11394609055443138 / 674041) * x ^ 12 - (34682790109864640 / 674041) * x ^ 13 + (31793239646156776 / 674041) * x ^ 14 - (21296875853206368 / 674041) * x ^ 15 + (12046979474892696 / 674041) * x ^ 16 - (5838702735711936 / 674041) * x ^ 17 + (2592047834650176 / 674041) * x ^ 18 - (1089619242514944 / 674041) * x ^ 19 + (428381193653472 / 674041) * x ^ 20 - (159817789280768 / 674041) * x ^ 21 + (56149370157696 / 674041) * x ^ 22 - (18706086071808 / 674041) * x ^ 23 + (5777179499648 / 674041) * x ^ 24 - (1652664904704 / 674041) * x ^ 25 + (437381904384 / 674041) * x ^ 26 - (106560258048 / 674041) * x ^ 27 + (22781067264 / 674041) * x ^ 28 - (3630956544 / 674041) * x ^ 29 + (382205952 / 674041) * x ^ 30

def e1N (x : ℝ) : ℝ :=
  (388726379939825408000000 / 454331269681) + (3493033757046493260288000 / 454331269681) * x - (52006448729150560699438080 / 454331269681) * x ^ 2 + (162031687878776128334354432 / 454331269681) * x ^ 3 - (126946672341693170293480704 / 454331269681) * x ^ 4 - (435922426266669193031859904 / 454331269681) * x ^ 5 + (1449648007295643233790272880 / 454331269681) * x ^ 6 - (2147670824498863711022425600 / 454331269681) * x ^ 7 + (2085092572658114425785898536 / 454331269681) * x ^ 8 - (1501835310072414459984713180 / 454331269681) * x ^ 9 + (793115635186200949203330592 / 454331269681) * x ^ 10 - (271946007349790557851649648 / 454331269681) * x ^ 11 + (35821237223258710278919484 / 454331269681) * x ^ 12 + (18661307024005105743127672 / 454331269681) * x ^ 13 - (18583775396357577613104720 / 454331269681) * x ^ 14 + (11039218843823908793744960 / 454331269681) * x ^ 15 - (5520142781853917073236788 / 454331269681) * x ^ 16 + (2714977893934653481436452 / 454331269681) * x ^ 17 - (1332054531783226638202304 / 454331269681) * x ^ 18 + (627676043847371399916992 / 454331269681) * x ^ 19 - (282810745103542218709632 / 454331269681) * x ^ 20 + (121617272565894870598720 / 454331269681) * x ^ 21 - (50274615055189793598464 / 454331269681) * x ^ 22 + (20012660863828645197056 / 454331269681) * x ^ 23 - (7679989932049718397568 / 454331269681) * x ^ 24 + (2836480132101190548352 / 454331269681) * x ^ 25 - (1015847956143522706432 / 454331269681) * x ^ 26 + (355076817669540275200 / 454331269681) * x ^ 27 - (121282576412658805760 / 454331269681) * x ^ 28 + (40266750417505516544 / 454331269681) * x ^ 29 - (12996802611784863744 / 454331269681) * x ^ 30 + (4116152955717382144 / 454331269681) * x ^ 31 - (1273597470378705920 / 454331269681) * x ^ 32 + (380145720081384448 / 454331269681) * x ^ 33 - (106824647718961152 / 454331269681) * x ^ 34 + (34123042455552 / 553387661) * x ^ 35 - (6813695553306624 / 454331269681) * x ^ 36 + (1516480551714816 / 454331269681) * x ^ 37 - (299663735390208 / 454331269681) * x ^ 38 + (49399354884096 / 454331269681) * x ^ 39 - (6017450508288 / 454331269681) * x ^ 40 + (440301256704 / 454331269681) * x ^ 41

def e2N (x : ℝ) : ℝ :=
  (788387264000000000000000 / 454331269681) - (4952679526183391870976000 / 454331269681) * x + (10147158890513768789901312 / 454331269681) * x ^ 2 - (12108194802783628925657088 / 454331269681) * x ^ 3 + (1329003065958877259673600 / 454331269681) * x ^ 4 + (27634912397221603397017088 / 454331269681) * x ^ 5 - (68130287776980903973531392 / 454331269681) * x ^ 6 + (100214396810630627686263392 / 454331269681) * x ^ 7 - (111859366692157340450729776 / 454331269681) * x ^ 8 + (103039198621803089998666100 / 454331269681) * x ^ 9 - (79030384256680053687674880 / 454331269681) * x ^ 10 + (50532199402968317006664432 / 454331269681) * x ^ 11 - (26711817907366169243021500 / 454331269681) * x ^ 12 + (11176942103386496506438728 / 454331269681) * x ^ 13 - (2680203561898529156186416 / 454331269681) * x ^ 14 - (901952823295863474659136 / 454331269681) * x ^ 15 + (1542694476597148760602028 / 454331269681) * x ^ 16 - (1081058451486974540849820 / 454331269681) * x ^ 17 + (549344395510374852086336 / 454331269681) * x ^ 18 - (242097719231940399477824 / 454331269681) * x ^ 19 + (95576987304448230990080 / 454331269681) * x ^ 20 - (32745666760289816009920 / 454331269681) * x ^ 21 + (9213940173907511924224 / 454331269681) * x ^ 22 - (1585883130918893806336 / 454331269681) * x ^ 23 - (312873450691606048896 / 454331269681) * x ^ 24 + (510356079805039982464 / 454331269681) * x ^ 25 - (335947461751428441088 / 454331269681) * x ^ 26 + (171373445082694214656 / 454331269681) * x ^ 27 - (76144269390471670784 / 454331269681) * x ^ 28 + (30856531077049515008 / 454331269681) * x ^ 29 - (11545357547678355456 / 454331269681) * x ^ 30 + (3980128285172789248 / 454331269681) * x ^ 31 - (1273597470378705920 / 454331269681) * x ^ 32 + (380145720081384448 / 454331269681) * x ^ 33 - (106824647718961152 / 454331269681) * x ^ 34 + (34123042455552 / 553387661) * x ^ 35 - (6813695553306624 / 454331269681) * x ^ 36 + (1516480551714816 / 454331269681) * x ^ 37 - (299663735390208 / 454331269681) * x ^ 38 + (49399354884096 / 454331269681) * x ^ 39 - (6017450508288 / 454331269681) * x ^ 40 + (440301256704 / 454331269681) * x ^ 41

def pN (x A B : ℝ) : ℝ := e0N x + A * e1N x + B * e2N x

def e0F (x : ℝ) : ℝ :=
  1000000 - 776000 * x + 352544 * x ^ 2 - 254376 * x ^ 3 + 154489 * x ^ 4 - 95264 * x ^ 5 + 34044 * x ^ 6 - 11536 * x ^ 7 + 5668 * x ^ 8 - 1824 * x ^ 9 + 576 * x ^ 10

def e1F (x : ℝ) : ℝ :=
  -(4394193632000 / 674041) + (4406448449920 / 674041) * x - (3172130517872 / 674041) * x ^ 2 + (4297881154760 / 674041) * x ^ 3 - (3671813502338 / 674041) * x ^ 4 + (439233395830 / 674041) * x ^ 5 + (3960874675880 / 674041) * x ^ 6 - (5054827070952 / 674041) * x ^ 7 + (3321698765110 / 674041) * x ^ 8 - (1718272669990 / 674041) * x ^ 9 + (596686316432 / 674041) * x ^ 10 - (82257056848 / 674041) * x ^ 11 - (43113301744 / 674041) * x ^ 12 + (18328598960 / 674041) * x ^ 13 - (7532978752 / 674041) * x ^ 14 + (2818410432 / 674041) * x ^ 15 - (956273952 / 674041) * x ^ 16 + (294789152 / 674041) * x ^ 17 - (87645696 / 674041) * x ^ 18 + (23915520 / 674041) * x ^ 19 - (4866048 / 674041) * x ^ 20 + (663552 / 674041) * x ^ 21

def e2F (x : ℝ) : ℝ :=
  -(2000000000000 / 674041) + (851912109568 / 674041) * x + (1789663229952 / 674041) * x ^ 2 - (3534502226880 / 674041) * x ^ 3 + (5004497521024 / 674041) * x ^ 4 - (5239324766738 / 674041) * x ^ 5 + (4288463994208 / 674041) * x ^ 6 - (2655553865976 / 674041) * x ^ 7 + (1484408591966 / 674041) * x ^ 8 - (725652931750 / 674041) * x ^ 9 + (212709424208 / 674041) * x ^ 10 + (3157418672 / 674041) * x ^ 11 - (43113301744 / 674041) * x ^ 12 + (18328598960 / 674041) * x ^ 13 - (7532978752 / 674041) * x ^ 14 + (2818410432 / 674041) * x ^ 15 - (956273952 / 674041) * x ^ 16 + (294789152 / 674041) * x ^ 17 - (87645696 / 674041) * x ^ 18 + (23915520 / 674041) * x ^ 19 - (4866048 / 674041) * x ^ 20 + (663552 / 674041) * x ^ 21

def pF (x A B : ℝ) : ℝ := e0F x + A * e1F x + B * e2F x

def e0R (x : ℝ) : ℝ :=
  (3000000000000000000 / 674041) - (3605868164352000000 / 674041) * x - (635237149390848000 / 674041) * x ^ 2 + (6171288585850816512 / 674041) * x ^ 3 - (11778783432059412480 / 674041) * x ^ 4 + (15752986080019538880 / 674041) * x ^ 5 - (16717225279859352768 / 674041) * x ^ 6 + (14651964291094153728 / 674041) * x ^ 7 - (11309045090659003704 / 674041) * x ^ 8 + (7984949857439891907 / 674041) * x ^ 9 - (5032303823216768496 / 674041) * x ^ 10 + (2809536533338288272 / 674041) * x ^ 11 - (1407898100989914621 / 674041) * x ^ 12 + (653196876357353229 / 674041) * x ^ 13 - (273220794852295236 / 674041) * x ^ 14 + (92104634975459316 / 674041) * x ^ 15 - (20876075200422300 / 674041) * x ^ 16 - (283360588620804 / 674041) * x ^ 17 + (3600315920035584 / 674041) * x ^ 18 - (2888122513912416 / 674041) * x ^ 19 + (1711550614348368 / 674041) * x ^ 20 - (808500367552080 / 674041) * x ^ 21 + (323950739157696 / 674041) * x ^ 22 - (112283184344256 / 674041) * x ^ 23 + (36724898357184 / 674041) * x ^ 24 - (11144766606528 / 674041) * x ^ 25 + (3135070213632 / 674041) * x ^ 26 - (815913243648 / 674041) * x ^ 27 + (194011987968 / 674041) * x ^ 28 - (39618035712 / 674041) * x ^ 29 + (6019743744 / 674041) * x ^ 30 - (573308928 / 674041) * x ^ 31

def e1R (x : ℝ) : ℝ :=
  (1299122360632013568000000 / 454331269681) - (3051804979860579944448000 / 454331269681) * x - (1894582809602503333754880 / 454331269681) * x ^ 2 + (48033053403992130873421824 / 454331269681) * x ^ 3 - (143722131402461766263787072 / 454331269681) * x ^ 4 + (165582060607969975673966784 / 454331269681) * x ^ 5 + (84251652156391918892154624 / 454331269681) * x ^ 6 - (596968793391438218900642568 / 454331269681) * x ^ 7 + (1075526024407896773818939875 / 454331269681) * x ^ 8 - (1287775740642025678168197300 / 454331269681) * x ^ 9 + (1230043400368452868239450033 / 454331269681) * x ^ 10 - (990493820812057477755187536 / 454331269681) * x ^ 11 + (679825660643951838823692576 / 454331269681) * x ^ 12 - (397366358035594132899210090 / 454331269681) * x ^ 13 + (195182134666639688315326146 / 454331269681) * x ^ 14 - (76662413765213725475010408 / 454331269681) * x ^ 15 + (20982445000035056606696373 / 454331269681) * x ^ 16 - (1960243397135570915840466 / 454331269681) * x ^ 17 - (1697879876329948887787275 / 454331269681) * x ^ 18 + (1382143016389510598290272 / 454331269681) * x ^ 19 - (776513802261168739598304 / 454331269681) * x ^ 20 + (382787645722143543260160 / 454331269681) * x ^ 21 - (171297830936634661598640 / 454331269681) * x ^ 22 + (71335757616658294617216 / 454331269681) * x ^ 23 - (27900432376791992094816 / 454331269681) * x ^ 24 + (10426493823760776431808 / 454331269681) * x ^ 25 - (3724432594887838775712 / 454331269681) * x ^ 26 + (1560468487873695744 / 553387661) * x ^ 27 - (427097984073437131776 / 454331269681) * x ^ 28 + (138200863419077942784 / 454331269681) * x ^ 29 - (43375042070909917440 / 454331269681) * x ^ 30 + (13337531355049807872 / 454331269681) * x ^ 31 - (4084820529117251328 / 454331269681) * x ^ 32 + (1240307392845067776 / 454331269681) * x ^ 33 - (365227775850259200 / 454331269681) * x ^ 34 + (101129749181227008 / 454331269681) * x ^ 35 - (26121535056986112 / 454331269681) * x ^ 36 + (6247632078766080 / 454331269681) * x ^ 37 - (1362108215328768 / 454331269681) * x ^ 38 + (261797317705728 / 454331269681) * x ^ 39 - (41562604044288 / 454331269681) * x ^ 40 + (4843313823744 / 454331269681) * x ^ 41 - (330225942528 / 454331269681) * x ^ 42

def e2R (x : ℝ) : ℝ :=
  -(3000000000000000000000000 / 454331269681) + (2555736328704000000000000 / 454331269681) * x + (4824674008034549972140032 / 454331269681) * x ^ 2 - (12890460347107033505071104 / 454331269681) * x ^ 3 + (17127949578151532909740032 / 454331269681) * x ^ 4 - (12624709353463177134071808 / 454331269681) * x ^ 5 - (3243518985769183898743296 / 454331269681) * x ^ 6 + (27150798565827685589219328 / 454331269681) * x ^ 7 - (50227040126686125623072064 / 454331269681) * x ^ 8 + (65121643402431528829789824 / 454331269681) * x ^ 9 - (69278865890299060779338739 / 454331269681) * x ^ 10 + (63193189952919264784099296 / 454331269681) * x ^ 11 - (50357859836964057230917224 / 454331269681) * x ^ 12 + (35424946944048931176809706 / 454331269681) * x ^ 13 - (22050919873709128600709010 / 454331269681) * x ^ 14 + (11969076122528592957085032 / 454331269681) * x ^ 15 - (5452032078854844840883083 / 454331269681) * x ^ 16 + (1920916785721445759323998 / 454331269681) * x ^ 17 - (361176497407751601076347 / 454331269681) * x ^ 18 - (151173588532658577953184 / 454331269681) * x ^ 19 + (218047061145932782858656 / 454331269681) * x ^ 20 - (147131298393681223523136 / 454331269681) * x ^ 21 + (70963529336619018053520 / 454331269681) * x ^ 22 - (26720168156014269818496 / 454331269681) * x ^ 23 + (8085701540053685216928 / 454331269681) * x ^ 24 - (1921719127775110198848 / 454331269681) * x ^ 25 + (200458872536952516960 / 454331269681) * x ^ 26 + (155346689331406848 / 553387661) * x ^ 27 - (115809847343086593024 / 454331269681) * x ^ 28 + (63211732054186188288 / 454331269681) * x ^ 29 - (28374039169603770624 / 454331269681) * x ^ 30 + (11141299695215235072 / 454331269681) * x ^ 31 - (3897786607118436096 / 454331269681) * x ^ 32 + (1240307392845067776 / 454331269681) * x ^ 33 - (365227775850259200 / 454331269681) * x ^ 34 + (101129749181227008 / 454331269681) * x ^ 35 - (26121535056986112 / 454331269681) * x ^ 36 + (6247632078766080 / 454331269681) * x ^ 37 - (1362108215328768 / 454331269681) * x ^ 38 + (261797317705728 / 454331269681) * x ^ 39 - (41562604044288 / 454331269681) * x ^ 40 + (4843313823744 / 454331269681) * x ^ 41 - (330225942528 / 454331269681) * x ^ 42

def pR (x A B : ℝ) : ℝ := e0R x + A * e1R x + B * e2R x

lemma EN_eq (A B T : ℝ) :
    EN A B T (qP.eval T) (n1P.eval T) (n2P.eval T) (n3P.eval T) (n4P.eval T)
      = (1 - T ^ 2) * pN (T ^ 2) A B := by
  rw [qP_eval, n1P_eval, n2P_eval, n3P_eval, n4P_eval]
  simp only [EN, pN, e0N, e1N, e2N]
  ring

lemma EF_eq (A B T : ℝ) :
    EF A B T (qP.eval T) (n1P.eval T) (n2P.eval T) = pF (T ^ 2) A B := by
  rw [qP_eval, n1P_eval, n2P_eval]
  simp only [EF, pF, e0F, e1F, e2F]
  ring

lemma ER_eq (A B T : ℝ) :
    ER A B T (qP.eval T) (n1P.eval T) (n2P.eval T) (n3P.eval T) = pR (T ^ 2) A B := by
  rw [qP_eval, n1P_eval, n2P_eval, n3P_eval]
  simp only [ER, pR, e0R, e1R, e2R]
  ring

lemma certN1_0 (x : ℝ) :
    pN x (-1759 / 100000) (1759 / 5000) =
      (4814272545146471073280 / 454331269681) * (x - 0) ^ 0 * (1 - x) ^ 41 + (3893804858399252333666432 / 11358281742025) * (x - 0) ^ 1 * (1 - x) ^ 40 + (1544410213211910558059430368 / 283957043550625) * (x - 0) ^ 2 * (1 - x) ^ 39 + (83443391284600799740273295456 / 1419785217753125) * (x - 0) ^ 3 * (1 - x) ^ 38 + (712315795139180452814971065336 / 1419785217753125) * (x - 0) ^ 4 * (1 - x) ^ 37 + (5141851039620620380963058527842 / 1419785217753125) * (x - 0) ^ 5 * (1 - x) ^ 36 + (63872621071982291740321964618119 / 2839570435506250) * (x - 0) ^ 6 * (1 - x) ^ 35 + (13598563955198155201009792317949 / 113582817420250) * (x - 0) ^ 7 * (1 - x) ^ 34 + (617100188585863950576309888611219 / 1135828174202500) * (x - 0) ^ 8 * (1 - x) ^ 33 + (23883863167397018351114984627104603 / 11358281742025000) * (x - 0) ^ 9 * (1 - x) ^ 32 + (9903550931014782318443399423798229 / 1419785217753125) * (x - 0) ^ 10 * (1 - x) ^ 31 + (56733549627332322691420715105000743 / 2839570435506250) * (x - 0) ^ 11 * (1 - x) ^ 30 + (565975989226143770279066846359366331 / 11358281742025000) * (x - 0) ^ 12 * (1 - x) ^ 29 + (1239630823771362930221576329353934609 / 11358281742025000) * (x - 0) ^ 13 * (1 - x) ^ 28 + (240446668338983576719199808246669811 / 1135828174202500) * (x - 0) ^ 14 * (1 - x) ^ 27 + (2081586220942362103356596280463371647 / 5679140871012500) * (x - 0) ^ 15 * (1 - x) ^ 26 + (810110223097488194303166736556849261 / 1419785217753125) * (x - 0) ^ 16 * (1 - x) ^ 25 + (9125359250456753273506824054548337563 / 11358281742025000) * (x - 0) ^ 17 * (1 - x) ^ 24 + (1458828279679309093317302617209826612 / 1419785217753125) * (x - 0) ^ 18 * (1 - x) ^ 23 + (1697707961529448634755179121539555781 / 1419785217753125) * (x - 0) ^ 19 * (1 - x) ^ 22 + (14368162274907041809191099657462124337 / 11358281742025000) * (x - 0) ^ 20 * (1 - x) ^ 21 + (13764254433783810714870465117693215657 / 11358281742025000) * (x - 0) ^ 21 * (1 - x) ^ 20 + (5930285105735776293090853236936076763 / 5679140871012500) * (x - 0) ^ 22 * (1 - x) ^ 19 + (4553495547847814052817350211897286117 / 5679140871012500) * (x - 0) ^ 23 * (1 - x) ^ 18 + (3077005405419444609247098746825695843 / 5679140871012500) * (x - 0) ^ 24 * (1 - x) ^ 17 + (143980729796806168245789239082822321 / 454331269681000) * (x - 0) ^ 25 * (1 - x) ^ 16 + (222529713025836621695673919996752383 / 1419785217753125) * (x - 0) ^ 26 * (1 - x) ^ 15 + (35928395680589279057129732148736131 / 567914087101250) * (x - 0) ^ 27 * (1 - x) ^ 14 + (223771264852456181314143097343337149 / 11358281742025000) * (x - 0) ^ 28 * (1 - x) ^ 13 + (50390793017564404951890412173724459 / 11358281742025000) * (x - 0) ^ 29 * (1 - x) ^ 12 + (1124210168404439245225419179081481 / 1135828174202500) * (x - 0) ^ 30 * (1 - x) ^ 11 + (4081334560375089107550039575080721 / 5679140871012500) * (x - 0) ^ 31 * (1 - x) ^ 10 + (1901374570860262603830708238901441 / 2839570435506250) * (x - 0) ^ 32 * (1 - x) ^ 9 + (5000946605338345240698406439361921 / 11358281742025000) * (x - 0) ^ 33 * (1 - x) ^ 8 + (298605585836513774364347038362784 / 1419785217753125) * (x - 0) ^ 34 * (1 - x) ^ 7 + (108138307243817100631446642699112 / 1419785217753125) * (x - 0) ^ 35 * (1 - x) ^ 6 + (241209850283168409920525883742071 / 11358281742025000) * (x - 0) ^ 36 * (1 - x) ^ 5 + (51470073556402200000286319062667 / 11358281742025000) * (x - 0) ^ 37 * (1 - x) ^ 4 + (4092929629581135566302407665163 / 5679140871012500) * (x - 0) ^ 38 * (1 - x) ^ 3 + (459341951724311733084472212609 / 5679140871012500) * (x - 0) ^ 39 * (1 - x) ^ 2 + (8140872691315511755698064806 / 1419785217753125) * (x - 0) ^ 40 * (1 - x) ^ 1 + (407748502521421741656 / 2106378125) * (x - 0) ^ 41 * (1 - x) ^ 0 := by
  simp only [pN, e0N, e1N, e2N]
  ring

lemma pN1_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pN x (-1759 / 100000) (1759 / 5000) := by
  rw [certN1_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma certF1_0 (x : ℝ) :
    pF x (-1759 / 100000) (1759 / 5000) - (451893 / 50) =
      (2082148889731 / 33702050) * (x - 0) ^ 0 * (1 - x) ^ 21 + (717049961998687 / 842551250) * (x - 0) ^ 1 * (1 - x) ^ 20 + (22817527909495463 / 4212756250) * (x - 0) ^ 2 * (1 - x) ^ 19 + (178354420269572139 / 8425512500) * (x - 0) ^ 3 * (1 - x) ^ 18 + (391884461738412251 / 6740410000) * (x - 0) ^ 4 * (1 - x) ^ 17 + (2174179449238272969 / 16851025000) * (x - 0) ^ 5 * (1 - x) ^ 16 + (3795322264586471 / 13480820) * (x - 0) ^ 6 * (1 - x) ^ 15 + (2850457090620713967 / 4212756250) * (x - 0) ^ 7 * (1 - x) ^ 14 + (54271766641116023359 / 33702050000) * (x - 0) ^ 8 * (1 - x) ^ 13 + (27836407583416112161 / 8425512500) * (x - 0) ^ 9 * (1 - x) ^ 12 + (92919181117217951713 / 16851025000) * (x - 0) ^ 10 * (1 - x) ^ 11 + (62362515931972035609 / 8425512500) * (x - 0) ^ 11 * (1 - x) ^ 10 + (269825270731873327863 / 33702050000) * (x - 0) ^ 12 * (1 - x) ^ 9 + (58968444798122111183 / 8425512500) * (x - 0) ^ 13 * (1 - x) ^ 8 + (4164589713806377269 / 842551250) * (x - 0) ^ 14 * (1 - x) ^ 7 + (5909330309199540169 / 2106378125) * (x - 0) ^ 15 * (1 - x) ^ 6 + (42622437192983926529 / 33702050000) * (x - 0) ^ 16 * (1 - x) ^ 5 + (3736074488371790963 / 8425512500) * (x - 0) ^ 17 * (1 - x) ^ 4 + (393446085401798813 / 3370205000) * (x - 0) ^ 18 * (1 - x) ^ 3 + (91509477489308821 / 4212756250) * (x - 0) ^ 19 * (1 - x) ^ 2 + (42876600463388421 / 16851025000) * (x - 0) ^ 20 * (1 - x) ^ 1 + (3517948749 / 25000) * (x - 0) ^ 21 * (1 - x) ^ 0 := by
  simp only [pF, e0F, e1F, e2F]
  ring

lemma pF1_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pF x (-1759 / 100000) (1759 / 5000) - (451893 / 50) := by
  rw [certF1_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma pF1_pos (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 < pF x (-1759 / 100000) (1759 / 5000) := by
  have := pF1_cert x h0 h1
  linarith

lemma certR1_0 (x : ℝ) :
    pR x (-1759 / 100000) (1759 / 5000) =
      (943871437676482881338880 / 454331269681) * (x - 0) ^ 0 * (1 - x) ^ 42 + (954122167226952734636395008 / 11358281742025) * (x - 0) ^ 1 * (1 - x) ^ 41 + (470868447848116018817489840448 / 283957043550625) * (x - 0) ^ 2 * (1 - x) ^ 40 + (30233742556036268688310479418752 / 1419785217753125) * (x - 0) ^ 3 * (1 - x) ^ 39 + (283950189291616853562138281737422 / 1419785217753125) * (x - 0) ^ 4 * (1 - x) ^ 38 + (2078950336942158923626224499782426 / 1419785217753125) * (x - 0) ^ 5 * (1 - x) ^ 37 + (12351166277480842810254270440015496 / 1419785217753125) * (x - 0) ^ 6 * (1 - x) ^ 36 + (244790868447528122692761713221312719 / 5679140871012500) * (x - 0) ^ 7 * (1 - x) ^ 35 + (8254332424629248558598680488062603243 / 45433126968100000) * (x - 0) ^ 8 * (1 - x) ^ 34 + (15020738295269198544910251732972866589 / 22716563484050000) * (x - 0) ^ 9 * (1 - x) ^ 33 + (23875476000366885843512387363049132753 / 11358281742025000) * (x - 0) ^ 10 * (1 - x) ^ 32 + (16725943427946236353336960621057458999 / 2839570435506250) * (x - 0) ^ 11 * (1 - x) ^ 31 + (83233424692920583273240547321014009779 / 5679140871012500) * (x - 0) ^ 12 * (1 - x) ^ 30 + (739909581793355333066090131756036536087 / 22716563484050000) * (x - 0) ^ 13 * (1 - x) ^ 29 + (737901439020106801778323425932786403 / 11358281742025) * (x - 0) ^ 14 * (1 - x) ^ 28 + (265216999431130079258671120016692182273 / 2271656348405000) * (x - 0) ^ 15 * (1 - x) ^ 27 + (8615822316273313726850150562415518579477 / 45433126968100000) * (x - 0) ^ 16 * (1 - x) ^ 26 + (1268078268888362919991149428364952124697 / 4543312696810000) * (x - 0) ^ 17 * (1 - x) ^ 25 + (847225031317617062862324706777165393719 / 2271656348405000) * (x - 0) ^ 18 * (1 - x) ^ 24 + (643321612323506196046538927350003571391 / 1419785217753125) * (x - 0) ^ 19 * (1 - x) ^ 23 + (11381504305416574429547245865427493368741 / 22716563484050000) * (x - 0) ^ 20 * (1 - x) ^ 22 + (11460504762776248788797846672907012060579 / 22716563484050000) * (x - 0) ^ 21 * (1 - x) ^ 21 + (5255362714113205114193051313264134861697 / 11358281742025000) * (x - 0) ^ 22 * (1 - x) ^ 20 + (4388875326651387557630527921166126235669 / 11358281742025000) * (x - 0) ^ 23 * (1 - x) ^ 19 + (13341487636664638491034668067402051869201 / 45433126968100000) * (x - 0) ^ 24 * (1 - x) ^ 18 + (4608287779272097260171867664593925125867 / 22716563484050000) * (x - 0) ^ 25 * (1 - x) ^ 17 + (722362893660178620067728159501210586689 / 5679140871012500) * (x - 0) ^ 26 * (1 - x) ^ 16 + (205131018624232263140159528558394849717 / 2839570435506250) * (x - 0) ^ 27 * (1 - x) ^ 15 + (421020727858379238874515492003302984769 / 11358281742025000) * (x - 0) ^ 28 * (1 - x) ^ 14 + (15563520920089713821087934505323203517 / 908662539362000) * (x - 0) ^ 29 * (1 - x) ^ 13 + (40315341398069575028639341040706221001 / 5679140871012500) * (x - 0) ^ 30 * (1 - x) ^ 12 + (5965523879053309863554188995889924107 / 2271656348405000) * (x - 0) ^ 31 * (1 - x) ^ 11 + (39156945716811909922864809671105104707 / 45433126968100000) * (x - 0) ^ 32 * (1 - x) ^ 10 + (1131632201192858857486325049201020307 / 4543312696810000) * (x - 0) ^ 33 * (1 - x) ^ 9 + (713270305464730453920629629138049571 / 11358281742025000) * (x - 0) ^ 34 * (1 - x) ^ 8 + (19379770450488211245493014514138107 / 1419785217753125) * (x - 0) ^ 35 * (1 - x) ^ 7 + (57225289579630401554588874562926717 / 22716563484050000) * (x - 0) ^ 36 * (1 - x) ^ 6 + (351461098921185395961766338021273 / 908662539362000) * (x - 0) ^ 37 * (1 - x) ^ 5 + (545683702780169014621226326094133 / 11358281742025000) * (x - 0) ^ 38 * (1 - x) ^ 4 + (10526247401546460571796515902237 / 2271656348405000) * (x - 0) ^ 39 * (1 - x) ^ 3 + (3694069678241224164721589140419 / 11358281742025000) * (x - 0) ^ 40 * (1 - x) ^ 2 + (124324794534793066224111 / 8425512500) * (x - 0) ^ 41 * (1 - x) ^ 1 + (1621077277595643 / 5000) * (x - 0) ^ 42 * (1 - x) ^ 0 := by
  simp only [pR, e0R, e1R, e2R]
  ring

lemma pR1_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pR x (-1759 / 100000) (1759 / 5000) := by
  rw [certR1_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma certN2_0 (x : ℝ) :
    pN x (-619 / 50000) (4333 / 12500) =
      (2771458702392961448960 / 454331269681) * (x - 0) ^ 0 * (1 - x) ^ 41 + (2893783975309868267246848 / 11358281742025) * (x - 0) ^ 1 * (1 - x) ^ 40 + (6946304192187483782394346944 / 1419785217753125) * (x - 0) ^ 2 * (1 - x) ^ 39 + (85473386227549975403683273152 / 1419785217753125) * (x - 0) ^ 3 * (1 - x) ^ 38 + (773656708510460910949209436208 / 1419785217753125) * (x - 0) ^ 4 * (1 - x) ^ 37 + (5527271396963321857916577835668 / 1419785217753125) * (x - 0) ^ 5 * (1 - x) ^ 36 + (32365382986621813802140105224419 / 1419785217753125) * (x - 0) ^ 6 * (1 - x) ^ 35 + (158568767326206373280210330996497 / 1419785217753125) * (x - 0) ^ 7 * (1 - x) ^ 34 + (1316155810286938469560467442400223 / 2839570435506250) * (x - 0) ^ 8 * (1 - x) ^ 33 + (9335170073503713144541662898920983 / 5679140871012500) * (x - 0) ^ 9 * (1 - x) ^ 32 + (7125371408791324018385810308094546 / 1419785217753125) * (x - 0) ^ 10 * (1 - x) ^ 31 + (18863466535607155735582914976319979 / 1419785217753125) * (x - 0) ^ 11 * (1 - x) ^ 30 + (174493317712247721096732659734229543 / 5679140871012500) * (x - 0) ^ 12 * (1 - x) ^ 29 + (355367826909481562586956303298130949 / 5679140871012500) * (x - 0) ^ 13 * (1 - x) ^ 28 + (2573246207800125159640200560968247 / 22716563484050) * (x - 0) ^ 14 * (1 - x) ^ 27 + (523289449537838533265607146559309659 / 2839570435506250) * (x - 0) ^ 15 * (1 - x) ^ 26 + (387417988919039122154447555466996056 / 1419785217753125) * (x - 0) ^ 16 * (1 - x) ^ 25 + (2116825711234117690957392520701654423 / 5679140871012500) * (x - 0) ^ 17 * (1 - x) ^ 24 + (674944460604088694132108415403805856 / 1419785217753125) * (x - 0) ^ 18 * (1 - x) ^ 23 + (6477857516450349862225863338057986 / 11358281742025) * (x - 0) ^ 19 * (1 - x) ^ 22 + (3657844020376417754462688425022579557 / 5679140871012500) * (x - 0) ^ 20 * (1 - x) ^ 21 + (3867495335342893713258247421209180733 / 5679140871012500) * (x - 0) ^ 21 * (1 - x) ^ 20 + (1897508199997505482782259926348298839 / 2839570435506250) * (x - 0) ^ 22 * (1 - x) ^ 19 + (1713130814199945410777582239630602553 / 2839570435506250) * (x - 0) ^ 23 * (1 - x) ^ 18 + (1414307027364566118505781271923453387 / 2839570435506250) * (x - 0) ^ 24 * (1 - x) ^ 17 + (85192861422307121930358122887804901 / 227165634840500) * (x - 0) ^ 25 * (1 - x) ^ 16 + (366046229367957593310997814050066598 / 1419785217753125) * (x - 0) ^ 26 * (1 - x) ^ 15 + (46140342660070156808916794882814439 / 283957043550625) * (x - 0) ^ 27 * (1 - x) ^ 14 + (536146496274253068520811661458187857 / 5679140871012500) * (x - 0) ^ 28 * (1 - x) ^ 13 + (288376136738105071259155298921327591 / 5679140871012500) * (x - 0) ^ 29 * (1 - x) ^ 12 + (71783950892458682701677101727643041 / 2839570435506250) * (x - 0) ^ 30 * (1 - x) ^ 11 + (32854942050375346784428206298807413 / 2839570435506250) * (x - 0) ^ 31 * (1 - x) ^ 10 + (6820692299504192506605298102876671 / 1419785217753125) * (x - 0) ^ 32 * (1 - x) ^ 9 + (10092517796658603855394018937066933 / 5679140871012500) * (x - 0) ^ 33 * (1 - x) ^ 8 + (814516864173416284796312624075512 / 1419785217753125) * (x - 0) ^ 34 * (1 - x) ^ 7 + (224318013395996773874753721820904 / 1419785217753125) * (x - 0) ^ 35 * (1 - x) ^ 6 + (8219607515950535179580599850043 / 227165634840500) * (x - 0) ^ 36 * (1 - x) ^ 5 + (37930145854789182548255005410567 / 5679140871012500) * (x - 0) ^ 37 * (1 - x) ^ 4 + (2704120514186717716919916406983 / 2839570435506250) * (x - 0) ^ 38 * (1 - x) ^ 3 + (279034209902783461400780245173 / 2839570435506250) * (x - 0) ^ 39 * (1 - x) ^ 2 + (9260806157455739758951079484 / 1419785217753125) * (x - 0) ^ 40 * (1 - x) ^ 1 + (440122378726514333808 / 2106378125) * (x - 0) ^ 41 * (1 - x) ^ 0 := by
  simp only [pN, e0N, e1N, e2N]
  ring

lemma pN2_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pN x (-619 / 50000) (4333 / 12500) := by
  rw [certN2_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma certF2_0 (x : ℝ) :
    pF x (-619 / 50000) (4333 / 12500) - (2651573 / 1000) =
      (8748754075036418048 / 84255125) * (x - 0) ^ 0 * ((1 / 2) - x) ^ 21 + (3668052516053502918656 / 2106378125) * (x - 0) ^ 1 * ((1 / 2) - x) ^ 20 + (28900176871770969604096 / 2106378125) * (x - 0) ^ 2 * ((1 / 2) - x) ^ 19 + (141881724073712156278784 / 2106378125) * (x - 0) ^ 3 * ((1 / 2) - x) ^ 18 + (485260157015132767830016 / 2106378125) * (x - 0) ^ 4 * ((1 / 2) - x) ^ 17 + (1224399537567741181370368 / 2106378125) * (x - 0) ^ 5 * ((1 / 2) - x) ^ 16 + (2354488518462972673933312 / 2106378125) * (x - 0) ^ 6 * ((1 / 2) - x) ^ 15 + (3518339287626360046559232 / 2106378125) * (x - 0) ^ 7 * ((1 / 2) - x) ^ 14 + (4143380002672956931443712 / 2106378125) * (x - 0) ^ 8 * ((1 / 2) - x) ^ 13 + (3923274229615740650366464 / 2106378125) * (x - 0) ^ 9 * ((1 / 2) - x) ^ 12 + (3143081482354047339718656 / 2106378125) * (x - 0) ^ 10 * ((1 / 2) - x) ^ 11 + (2394893685878338783379456 / 2106378125) * (x - 0) ^ 11 * ((1 / 2) - x) ^ 10 + (1986549436314346250337792 / 2106378125) * (x - 0) ^ 12 * ((1 / 2) - x) ^ 9 + (1754807569911508757783296 / 2106378125) * (x - 0) ^ 13 * ((1 / 2) - x) ^ 8 + (1420811872858241433046528 / 2106378125) * (x - 0) ^ 14 * ((1 / 2) - x) ^ 7 + (188873803307256656023808 / 421275625) * (x - 0) ^ 15 * ((1 / 2) - x) ^ 6 + (97908595708673810749632 / 421275625) * (x - 0) ^ 16 * ((1 / 2) - x) ^ 5 + (192011558596562217225952 / 2106378125) * (x - 0) ^ 17 * ((1 / 2) - x) ^ 4 + (55058275954902568272128 / 2106378125) * (x - 0) ^ 18 * ((1 / 2) - x) ^ 3 + (10907365472414429656384 / 2106378125) * (x - 0) ^ 19 * ((1 / 2) - x) ^ 2 + (1336948797691561093696 / 2106378125) * (x - 0) ^ 20 * ((1 / 2) - x) ^ 1 + (3061636103725877728 / 84255125) * (x - 0) ^ 21 * ((1 / 2) - x) ^ 0 := by
  simp only [pF, e0F, e1F, e2F]
  ring

lemma certF2_1 (x : ℝ) :
    pF x (-619 / 50000) (4333 / 12500) - (2651573 / 1000) =
      (3061636103725877728 / 84255125) * (x - (1 / 2)) ^ 0 * (1 - x) ^ 21 + (1877769111220610520704 / 2106378125) * (x - (1 / 2)) ^ 1 * (1 - x) ^ 20 + (21723771742995418196544 / 2106378125) * (x - (1 / 2)) ^ 2 * (1 - x) ^ 19 + (157735729342342803109504 / 2106378125) * (x - (1 / 2)) ^ 3 * (1 - x) ^ 18 + (161427080944850750144096 / 421275625) * (x - (1 / 2)) ^ 4 * (1 - x) ^ 17 + (619559586844105194404864 / 421275625) * (x - (1 / 2)) ^ 5 * (1 - x) ^ 16 + (1852978926867689555850496 / 421275625) * (x - (1 / 2)) ^ 6 * (1 - x) ^ 15 + (22140261905591535310903296 / 2106378125) * (x - (1 / 2)) ^ 7 * (1 - x) ^ 14 + (42994015949208837753116416 / 2106378125) * (x - (1 / 2)) ^ 8 * (1 - x) ^ 13 + (68613499104992812500877312 / 2106378125) * (x - (1 / 2)) ^ 9 * (1 - x) ^ 12 + (90625144180488602261121024 / 2106378125) * (x - (1 / 2)) ^ 10 * (1 - x) ^ 11 + (99420752295756977207703552 / 2106378125) * (x - (1 / 2)) ^ 11 * (1 - x) ^ 10 + (18126273636084136566840832 / 421275625) * (x - (1 / 2)) ^ 12 * (1 - x) ^ 9 + (68465269305905248055197696 / 2106378125) * (x - (1 / 2)) ^ 13 * (1 - x) ^ 8 + (42595347974301454400733184 / 2106378125) * (x - (1 / 2)) ^ 14 * (1 - x) ^ 7 + (21599081724939736003444736 / 2106378125) * (x - (1 / 2)) ^ 15 * (1 - x) ^ 6 + (8784957923163522932269056 / 2106378125) * (x - (1 / 2)) ^ 16 * (1 - x) ^ 5 + (2797571110721299897679872 / 2106378125) * (x - (1 / 2)) ^ 17 * (1 - x) ^ 4 + (671962592818405604130816 / 2106378125) * (x - (1 / 2)) ^ 18 * (1 - x) ^ 3 + (114477558196806942982144 / 2106378125) * (x - (1 / 2)) ^ 19 * (1 - x) ^ 2 + (12328129120160055558144 / 2106378125) * (x - (1 / 2)) ^ 20 * (1 - x) ^ 1 + (935911096582144 / 3125) * (x - (1 / 2)) ^ 21 * (1 - x) ^ 0 := by
  simp only [pF, e0F, e1F, e2F]
  ring

lemma pF2_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pF x (-619 / 50000) (4333 / 12500) - (2651573 / 1000) := by
  rcases le_total x (1 / 2) with hs0 | hs0
  · rw [certF2_0 x]
    have ha : 0 ≤ x - 0 := by linarith
    have hb : 0 ≤ (1 / 2) - x := by linarith
    generalize x - 0 = a at *
    generalize (1 / 2) - x = b at *
    positivity
  rw [certF2_1 x]
  have ha : 0 ≤ x - (1 / 2) := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - (1 / 2) = a at *
  generalize 1 - x = b at *
  positivity

lemma pF2_pos (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 < pF x (-619 / 50000) (4333 / 12500) := by
  have := pF2_cert x h0 h1
  linarith

lemma certR2_0 (x : ℝ) :
    pR x (-619 / 50000) (4333 / 12500) =
      (966119865175375672028160 / 454331269681) * (x - 0) ^ 0 * (1 - x) ^ 42 + (976755828515760508322374656 / 11358281742025) * (x - 0) ^ 1 * (1 - x) ^ 41 + (2410368934061763121404047443584 / 1419785217753125) * (x - 0) ^ 2 * (1 - x) ^ 40 + (30954012300127402691935467323136 / 1419785217753125) * (x - 0) ^ 3 * (1 - x) ^ 39 + (290714542072748738865749190878796 / 1419785217753125) * (x - 0) ^ 4 * (1 - x) ^ 38 + (425690495167986737058356073208884 / 283957043550625) * (x - 0) ^ 5 * (1 - x) ^ 37 + (12645154670267367928172350864676688 / 1419785217753125) * (x - 0) ^ 6 * (1 - x) ^ 36 + (125309080507888226019826692733784091 / 2839570435506250) * (x - 0) ^ 7 * (1 - x) ^ 35 + (4225494729220751885687822461216641639 / 22716563484050000) * (x - 0) ^ 8 * (1 - x) ^ 34 + (7689595081867915510563587665931833929 / 11358281742025000) * (x - 0) ^ 9 * (1 - x) ^ 33 + (12223326409067531070936298188737434119 / 5679140871012500) * (x - 0) ^ 10 * (1 - x) ^ 32 + (8563699552035573770980099628553539619 / 1419785217753125) * (x - 0) ^ 11 * (1 - x) ^ 31 + (42619609460393944405990775147829322761 / 2839570435506250) * (x - 0) ^ 12 * (1 - x) ^ 30 + (75782284728647384370007677206718286983 / 2271656348405000) * (x - 0) ^ 13 * (1 - x) ^ 29 + (94482210029386125877781730291384119856 / 1419785217753125) * (x - 0) ^ 14 * (1 - x) ^ 28 + (679265804574241609209120750662326664793 / 5679140871012500) * (x - 0) ^ 15 * (1 - x) ^ 27 + (4413922664642871604194765424520114144001 / 22716563484050000) * (x - 0) ^ 16 * (1 - x) ^ 26 + (649733596454220629332730824850804026029 / 2271656348405000) * (x - 0) ^ 17 * (1 - x) ^ 25 + (2170799791750674336229215840516138989199 / 5679140871012500) * (x - 0) ^ 18 * (1 - x) ^ 24 + (659431902862642716730477069965153361098 / 1419785217753125) * (x - 0) ^ 19 * (1 - x) ^ 23 + (5834046264261901739713023474603971307273 / 11358281742025000) * (x - 0) ^ 20 * (1 - x) ^ 22 + (1175054512516744787594220547749016532979 / 2271656348405000) * (x - 0) ^ 21 * (1 - x) ^ 21 + (2694476510605677280000735639074517581669 / 5679140871012500) * (x - 0) ^ 22 * (1 - x) ^ 20 + (2250416141845810516877959181009609808537 / 5679140871012500) * (x - 0) ^ 23 * (1 - x) ^ 19 + (6841298738228082586590886971558976230333 / 22716563484050000) * (x - 0) ^ 24 * (1 - x) ^ 18 + (472618769008717484634004265214754716459 / 2271656348405000) * (x - 0) ^ 25 * (1 - x) ^ 17 + (370408469922723388433486038483275592131 / 2839570435506250) * (x - 0) ^ 26 * (1 - x) ^ 16 + (105174792686706447447457078414243691937 / 1419785217753125) * (x - 0) ^ 27 * (1 - x) ^ 15 + (8633009510798033648933731259085092769 / 227165634840500) * (x - 0) ^ 28 * (1 - x) ^ 14 + (199397938285248950186826498974018375193 / 11358281742025000) * (x - 0) ^ 29 * (1 - x) ^ 13 + (20652104974448903146912196699932072449 / 2839570435506250) * (x - 0) ^ 30 * (1 - x) ^ 12 + (15271165482301150720187921679493452339 / 5679140871012500) * (x - 0) ^ 31 * (1 - x) ^ 11 + (4006655669518007331095947972821671883 / 4543312696810000) * (x - 0) ^ 32 * (1 - x) ^ 10 + (115688637015853735637583748754348643 / 454331269681000) * (x - 0) ^ 33 * (1 - x) ^ 9 + (364198962299252225482802814106352127 / 5679140871012500) * (x - 0) ^ 34 * (1 - x) ^ 8 + (19765444711093095898310528115481746 / 1419785217753125) * (x - 0) ^ 35 * (1 - x) ^ 7 + (5827807505366321804033586028432029 / 2271656348405000) * (x - 0) ^ 36 * (1 - x) ^ 6 + (4466702579573940926496446646513189 / 11358281742025000) * (x - 0) ^ 37 * (1 - x) ^ 5 + (55381160397231919918291180139973 / 1135828174202500) * (x - 0) ^ 38 * (1 - x) ^ 4 + (26657571040033140624725656054821 / 5679140871012500) * (x - 0) ^ 39 * (1 - x) ^ 3 + (1867549647825951222438942093297 / 5679140871012500) * (x - 0) ^ 40 * (1 - x) ^ 2 + (62744625380246205369069 / 4212756250) * (x - 0) ^ 41 * (1 - x) ^ 1 + (4084954682543541 / 12500) * (x - 0) ^ 42 * (1 - x) ^ 0 := by
  simp only [pR, e0R, e1R, e2R]
  ring

lemma pR2_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pR x (-619 / 50000) (4333 / 12500) := by
  rw [certR2_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma interp {p : ℝ → ℝ → ℝ → ℝ} (hp : ∀ x A B, p x A B = p x 0 0 + A * (p x 1 0 - p x 0 0)
      + B * (p x 0 1 - p x 0 0)) (x A : ℝ) :
    p x A ((-516 / 521) * A + (1088821 / 3256250)) = (((-619 / 50000) - A) * (100000 / 521)) * p x (-1759 / 100000) (1759 / 5000)
      + (1 - (((-619 / 50000) - A) * (100000 / 521))) * p x (-619 / 50000) (4333 / 12500) := by
  rw [hp x A, hp x (-1759 / 100000), hp x (-619 / 50000)]
  ring

lemma pN_affine (x A B : ℝ) : pN x A B = pN x 0 0 + A * (pN x 1 0 - pN x 0 0)
    + B * (pN x 0 1 - pN x 0 0) := by
  simp only [pN]; ring

lemma pF_affine (x A B : ℝ) : pF x A B = pF x 0 0 + A * (pF x 1 0 - pF x 0 0)
    + B * (pF x 0 1 - pF x 0 0) := by
  simp only [pF]; ring

lemma pR_affine (x A B : ℝ) : pR x A B = pR x 0 0 + A * (pR x 1 0 - pR x 0 0)
    + B * (pR x 0 1 - pR x 0 0) := by
  simp only [pR]; ring

section
variable {x A : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) (hA1 : (-1759 / 100000) ≤ A) (hA2 : A ≤ (-619 / 50000))
include h0 h1 hA1 hA2

lemma pN_nonneg : 0 ≤ pN x A ((-516 / 521) * A + (1088821 / 3256250)) := by
  rw [interp pN_affine]
  have hm0 : 0 ≤ (((-619 / 50000) - A) * (100000 / 521)) := by nlinarith
  have hm1 : 0 ≤ 1 - (((-619 / 50000) - A) * (100000 / 521)) := by nlinarith
  have := pN1_cert x h0 h1
  have := pN2_cert x h0 h1
  positivity

lemma pR_nonneg : 0 ≤ pR x A ((-516 / 521) * A + (1088821 / 3256250)) := by
  rw [interp pR_affine]
  have hm0 : 0 ≤ (((-619 / 50000) - A) * (100000 / 521)) := by nlinarith
  have hm1 : 0 ≤ 1 - (((-619 / 50000) - A) * (100000 / 521)) := by nlinarith
  have := pR1_cert x h0 h1
  have := pR2_cert x h0 h1
  positivity

lemma pF_pos : 0 < pF x A ((-516 / 521) * A + (1088821 / 3256250)) := by
  rw [interp pF_affine]
  have hm0 : 0 ≤ (((-619 / 50000) - A) * (100000 / 521)) := by nlinarith
  have hm1 : 0 ≤ 1 - (((-619 / 50000) - A) * (100000 / 521)) := by nlinarith
  have e1 := pF1_pos x h0 h1
  have e2 := pF2_pos x h0 h1
  rcases hm0.lt_or_eq with h | h
  · have := mul_pos h e1
    have := mul_nonneg hm1 e2.le
    linarith
  · rw [← h]
    simp only [zero_mul, sub_zero, one_mul, zero_add]
    exact e2

end

lemma qx_eq (T : ℝ) : qP.eval T = 1000 - 388 * (T ^ 2) + 101 * (T ^ 2) ^ 2 - 88 * (T ^ 2) ^ 3 + 38 * (T ^ 2) ^ 4 - 24 * (T ^ 2) ^ 5 := by
  rw [qP_eval]
  ring

lemma certQlo (x : ℝ) : 1000 - 388 * x + 101 * x ^ 2 - 88 * x ^ 3 + 38 * x ^ 4 - 24 * x ^ 5 - 638 = 362 * (x - 0) ^ 0 * (1 - x) ^ 5 + 1422 * (x - 0) ^ 1 * (1 - x) ^ 4 + 2169 * (x - 0) ^ 2 * (1 - x) ^ 3 + 1507 * (x - 0) ^ 3 * (1 - x) ^ 2 + 423 * (x - 0) ^ 4 * (1 - x) ^ 1 + 1 * (x - 0) ^ 5 * (1 - x) ^ 0 := by
  ring

lemma certQhi (x : ℝ) : 1001 - (1000 - 388 * x + 101 * x ^ 2 - 88 * x ^ 3 + 38 * x ^ 4 - 24 * x ^ 5) = 1 * (x - 0) ^ 0 * (1 - x) ^ 5 + 393 * (x - 0) ^ 1 * (1 - x) ^ 4 + 1461 * (x - 0) ^ 2 * (1 - x) ^ 3 + 2123 * (x - 0) ^ 3 * (1 - x) ^ 2 + 1392 * (x - 0) ^ 4 * (1 - x) ^ 1 + 362 * (x - 0) ^ 5 * (1 - x) ^ 0 := by
  ring

lemma qP_bounds (T : ℝ) (hT : T ^ 2 ≤ 1) : 638 ≤ qP.eval T ∧ qP.eval T ≤ 1001 := by
  rw [qx_eq]
  have hx0 : 0 ≤ T ^ 2 := sq_nonneg T
  generalize T ^ 2 = x at *
  have c1 := certQlo x
  have c2 := certQhi x
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  have p1 : 0 ≤ 362 * (x - 0) ^ 0 * (1 - x) ^ 5 + 1422 * (x - 0) ^ 1 * (1 - x) ^ 4 + 2169 * (x - 0) ^ 2 * (1 - x) ^ 3 + 1507 * (x - 0) ^ 3 * (1 - x) ^ 2 + 423 * (x - 0) ^ 4 * (1 - x) ^ 1 + 1 * (x - 0) ^ 5 * (1 - x) ^ 0 := by
    generalize x - 0 = a at *
    generalize 1 - x = b at *
    positivity
  have p2 : 0 ≤ 1 * (x - 0) ^ 0 * (1 - x) ^ 5 + 393 * (x - 0) ^ 1 * (1 - x) ^ 4 + 1461 * (x - 0) ^ 2 * (1 - x) ^ 3 + 2123 * (x - 0) ^ 3 * (1 - x) ^ 2 + 1392 * (x - 0) ^ 4 * (1 - x) ^ 1 + 362 * (x - 0) ^ 5 * (1 - x) ^ 0 := by
    generalize x - 0 = a at *
    generalize 1 - x = b at *
    positivity
  constructor <;> linarith

lemma qP_pos (c t : ℝ) : 0 < qP.eval (Th c t) := by
  have := (qP_bounds (Th c t) (Th_sq_lt c t).le).1
  linarith

def aW (c : ℝ) : ℝ → ℝ := fun t => 821 / c * Real.cosh (c * t) / qP.eval (Th c t)

lemma r_bound (y : ℝ) (h0 : 0 ≤ y) (h1 : y ≤ 1) : |(11465 / 64) + (-317 / 32) * y ^ 1 + (491 / 40) * y ^ 2 + (-41 / 20) * y ^ 3 + (12 / 5) * y ^ 4| ≤ (65847 / 320) := by
  have p1 : 0 ≤ y ^ 1 := pow_nonneg h0 1
  have q1 : y ^ 1 ≤ 1 := pow_le_one₀ h0 h1
  have p2 : 0 ≤ y ^ 2 := pow_nonneg h0 2
  have q2 : y ^ 2 ≤ 1 := pow_le_one₀ h0 h1
  have p3 : 0 ≤ y ^ 3 := pow_nonneg h0 3
  have q3 : y ^ 3 ≤ 1 := pow_le_one₀ h0 h1
  have p4 : 0 ≤ y ^ 4 := pow_nonneg h0 4
  have q4 : y ^ 4 ≤ 1 := pow_le_one₀ h0 h1
  rw [abs_le]
  constructor <;> linarith

section
variable {c : ℝ} (hc : 0 < c)
include hc

lemma aW_ge_cosh (t : ℝ) : 821 / 1001 / c * Real.cosh (c * t) ≤ aW c t := by
  have hq := qP_bounds (Th c t) (Th_sq_lt c t).le
  have hC := Real.cosh_pos (c * t)
  unfold aW
  rw [show 821 / 1001 / c * Real.cosh (c * t) = 821 / c * Real.cosh (c * t) / 1001 by
    field_simp]
  exact div_le_div_of_nonneg_left (by positivity) (by linarith) hq.2

lemma aW_ge (t : ℝ) : 821 / 1001 / c ≤ aW c t := by
  have h := aW_ge_cosh hc t
  have h1 := Real.one_le_cosh (c * t)
  have h0 : 0 < 821 / 1001 / c := by positivity
  nlinarith

lemma aW_pos (t : ℝ) : 0 < aW c t := lt_of_lt_of_le (by positivity) (aW_ge hc t)

lemma contDiff_aW : ContDiff ℝ ∞ (aW c) := by
  have hT := contDiff_Th c
  have e : (fun t => qP.eval (Th c t)) = fun t => 1000 - 388 * Th c t ^ 2 + 101 * Th c t ^ 4 - 88 * Th c t ^ 6 + 38 * Th c t ^ 8 - 24 * Th c t ^ 10 :=
    funext fun t => qP_eval _
  have hq : ContDiff ℝ ∞ (fun t => qP.eval (Th c t)) := by
    rw [e]
    fun_prop
  exact (contDiff_const.mul (contDiff_cosh_mul c)).div hq (fun t => (qP_pos c t).ne')

lemma hasDerivAt_aW (t : ℝ) :
    HasDerivAt (aW c) (c * (n1P.eval (Th c t) / qP.eval (Th c t)) * aW c t) t := by
  have hq := (qP_pos c t).ne'
  have hC := (Real.cosh_pos (c * t)).ne'
  have h := ((hasDerivAt_cosh_mul c t).const_mul (821 / c)).div
    (hasDerivAt_evalTh qP c t) hq
  unfold aW
  refine h.congr_deriv ?_
  simp only [n1P, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
    Polynomial.eval_one, Polynomial.eval_pow]
  unfold Th
  field_simp

lemma hub_aW : hub (aW c) = fun t => c ^ 1 * (n1P.eval (Th c t) / qP.eval (Th c t) ^ (0 + 1)) := by
  funext t
  unfold hub
  rw [(hasDerivAt_aW hc t).deriv]
  have := (aW_pos hc t).ne'
  field_simp
  simp

end

lemma deriv_cratTh (n : Polynomial ℝ) (k m : ℕ) (c : ℝ) :
    deriv (fun t => c ^ m * (n.eval (Th c t) / qP.eval (Th c t) ^ (k + 1)))
      = fun t => c ^ (m + 1) * ((dnum n qP k).eval (Th c t) / qP.eval (Th c t) ^ (k + 2)) := by
  funext t
  refine (((hasDerivAt_ratTh n qP k c t (qP_pos c t).ne').const_mul (c ^ m)).congr_deriv ?_).deriv
  ring

lemma d1_aW {c : ℝ} (hc : 0 < c) :
    deriv (hub (aW c)) = fun t => c ^ 2 * (n2P.eval (Th c t) / qP.eval (Th c t) ^ (1 + 1)) := by
  rw [hub_aW hc, deriv_cratTh]
  rfl

lemma d2_aW {c : ℝ} (hc : 0 < c) :
    deriv (deriv (hub (aW c))) = fun t => c ^ 3 * (n3P.eval (Th c t) / qP.eval (Th c t) ^ (2 + 1)) := by
  rw [d1_aW hc, deriv_cratTh]
  rfl

lemma d3_aW {c : ℝ} (hc : 0 < c) :
    deriv (deriv (deriv (hub (aW c)))) = fun t => c ^ 4 * (n4P.eval (Th c t) / qP.eval (Th c t) ^ 4) := by
  rw [d2_aW hc, deriv_cratTh]
  rfl

lemma u_aW {c : ℝ} (hc : 0 < c) (t : ℝ) :
    1 / aW c t ^ 2 = c ^ 2 / 674041 * (1 - Th c t ^ 2) * qP.eval (Th c t) ^ 2 := by
  have hq := (qP_pos c t).ne'
  have hC := (Real.cosh_pos (c * t)).ne'
  rw [one_sub_Th_sq]
  unfold aW
  field_simp
  ring

lemma N_aW {c : ℝ} (hc : 0 < c) (α β t : ℝ) :
    rA (-α) (-β) (aW c) t - qA (-α) (-β) (aW c) t
      = c ^ 2 * EN (α * c ^ 2) (β * c ^ 2) (Th c t) (qP.eval (Th c t)) (n1P.eval (Th c t))
        (n2P.eval (Th c t)) (n3P.eval (Th c t)) (n4P.eval (Th c t)) / qP.eval (Th c t) ^ 4 := by
  have hq := (qP_pos c t).ne'
  simp only [rA, qA, piE, sigE, h1A, h1A1, h3A]
  rw [d3_aW hc, d2_aW hc, d1_aW hc, hub_aW hc, u_aW hc]
  simp only [EN]
  field_simp
  ring

lemma R_aW {c : ℝ} (hc : 0 < c) (α β t : ℝ) :
    rA (-α) (-β) (aW c) t
      = c ^ 2 * ER (α * c ^ 2) (β * c ^ 2) (Th c t) (qP.eval (Th c t)) (n1P.eval (Th c t))
        (n2P.eval (Th c t)) (n3P.eval (Th c t)) / qP.eval (Th c t) ^ 4 := by
  have hq := (qP_pos c t).ne'
  simp only [rA, piE, h1A1]
  rw [d2_aW hc, d1_aW hc, hub_aW hc, u_aW hc]
  simp only [ER]
  field_simp
  ring

lemma F_aW {c : ℝ} (hc : 0 < c) (α β t : ℝ) :
    1 - α / 3 * scalH (aW c) t - 4 * β * ((hub (aW c) t ^ 2 + 1 / aW c t ^ 2) / 2)
      = EF (α * c ^ 2) (β * c ^ 2) (Th c t) (qP.eval (Th c t)) (n1P.eval (Th c t))
        (n2P.eval (Th c t)) / qP.eval (Th c t) ^ 2 := by
  have hq := (qP_pos c t).ne'
  simp only [scalH]
  rw [d1_aW hc, hub_aW hc, u_aW hc]
  simp only [EF]
  field_simp
  ring

section
variable {c α β : ℝ} (hc : 0 < c) (hA1 : (-1759 / 100000) ≤ α * c ^ 2) (hA2 : α * c ^ 2 ≤ (-619 / 50000))
  (hB : β * c ^ 2 = (-516 / 521) * (α * c ^ 2) + (1088821 / 3256250))
include hc hA1 hA2 hB

lemma N_aW_nonneg (t : ℝ) : 0 ≤ rA (-α) (-β) (aW c) t - qA (-α) (-β) (aW c) t := by
  rw [N_aW hc, EN_eq, hB]
  have hx := Th_sq_lt c t
  have := pN_nonneg (sq_nonneg (Th c t)) hx.le hA1 hA2
  have := qP_pos c t
  have : 0 < 1 - Th c t ^ 2 := by linarith
  positivity

lemma R_aW_nonneg (t : ℝ) : 0 ≤ rA (-α) (-β) (aW c) t := by
  rw [R_aW hc, ER_eq, hB]
  have hx := Th_sq_lt c t
  have := pR_nonneg (sq_nonneg (Th c t)) hx.le hA1 hA2
  have := qP_pos c t
  positivity

lemma F_aW_pos (t : ℝ) :
    0 < 1 - α / 3 * scalH (aW c) t - 4 * β * ((hub (aW c) t ^ 2 + 1 / aW c t ^ 2) / 2) := by
  rw [F_aW hc, EF_eq, hB]
  have hx := Th_sq_lt c t
  have := pF_pos (sq_nonneg (Th c t)) hx.le hA1 hA2
  have := qP_pos c t
  positivity

end

def etaW (c : ℝ) (t : ℝ) : ℝ :=
  1 / 821 * ((52535 / 64) * Real.arctan (Real.sinh (c * t))
    + Th c t * (Real.cosh (c * t))⁻¹ * ((11465 / 64) + (-317 / 32) * Th c t ^ 2 + (491 / 40) * Th c t ^ 4 + (-41 / 20) * Th c t ^ 6 + (12 / 5) * Th c t ^ 8))

lemma etaW_neg (c t : ℝ) : etaW c (-t) = -etaW c t := by
  unfold etaW Th
  simp only [mul_neg, Real.sinh_neg, Real.cosh_neg, Real.arctan_neg]
  ring

section
variable {c : ℝ} (hc : 0 < c)
include hc

lemma hasDerivAt_etaW (t : ℝ) : HasDerivAt (etaW c) (1 / aW c t) t := by
  have hC := (Real.cosh_pos (c * t)).ne'
  have hq := (qP_pos c t).ne'
  have hA : HasDerivAt (fun t => Real.arctan (Real.sinh (c * t))) (c * (Real.cosh (c * t))⁻¹) t := by
    have h2 := (Real.hasDerivAt_arctan (Real.sinh (c * t))).comp t (hasDerivAt_sinh_mul c t)
    refine h2.congr_deriv ?_
    have e : 1 + Real.sinh (c * t) ^ 2 = Real.cosh (c * t) ^ 2 := by rw [Real.cosh_sq]; ring
    rw [e]
    field_simp
  have hS : HasDerivAt (fun t => (Real.cosh (c * t))⁻¹) (-(c * Th c t * (Real.cosh (c * t))⁻¹)) t := by
    refine ((hasDerivAt_cosh_mul c t).inv hC).congr_deriv ?_
    unfold Th
    field_simp
  have hT := hasDerivAt_Th c t
  have hr := (((((hasDerivAt_const t ((11465 / 64) : ℝ)).add ((hT.pow 2).const_mul ((-317 / 32) : ℝ))).add ((hT.pow 4).const_mul ((491 / 40) : ℝ))).add ((hT.pow 6).const_mul ((-41 / 20) : ℝ))).add ((hT.pow 8).const_mul ((12 / 5) : ℝ)))
  have h := ((hA.const_mul (52535 / 64)).add ((hT.mul hS).mul hr)).const_mul (1 / 821)
  unfold etaW
  refine h.congr_deriv ?_
  simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat,
    show (2 : ℕ) - 1 = 1 from rfl, show (4 : ℕ) - 1 = 3 from rfl, show (6 : ℕ) - 1 = 5 from rfl, show (8 : ℕ) - 1 = 7 from rfl, pow_one]
  unfold aW
  rw [qP_eval]
  field_simp
  ring

lemma etaW_mono : Monotone (etaW c) :=
  monotone_of_deriv_nonneg (fun t => (hasDerivAt_etaW hc t).differentiableAt)
    (fun t => by rw [(hasDerivAt_etaW hc t).deriv]; exact (one_div_pos.2 (aW_pos hc t)).le)

lemma etaW_tendsto : Tendsto (etaW c) atTop (𝓝 ((52535 / 52544) * (π / 2))) := by
  have h1 : Tendsto (fun t => Real.arctan (Real.sinh (c * t))) atTop (𝓝 (π / 2)) :=
    (tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds).comp (tendsto_sinh_mul hc)
  have hz : Tendsto (fun t => (65847 / 320) * (Real.cosh (c * t))⁻¹) atTop (𝓝 0) := by
    simpa using ((tendsto_cosh_mul hc).inv_tendsto_atTop).const_mul ((65847 / 320) : ℝ)
  have h2 : Tendsto (fun t => Th c t * (Real.cosh (c * t))⁻¹ * ((11465 / 64) + (-317 / 32) * Th c t ^ 2 + (491 / 40) * Th c t ^ 4 + (-41 / 20) * Th c t ^ 6 + (12 / 5) * Th c t ^ 8)) atTop (𝓝 0) := by
    refine squeeze_zero_norm (fun t => ?_) hz
    have hT := Th_sq_lt c t
    have hTa := Th_abs c t
    have hC := Real.cosh_pos (c * t)
    have hr : |(11465 / 64) + (-317 / 32) * Th c t ^ 2 + (491 / 40) * Th c t ^ 4 + (-41 / 20) * Th c t ^ 6 + (12 / 5) * Th c t ^ 8| ≤ (65847 / 320) := by
      have e : ((11465 / 64) + (-317 / 32) * Th c t ^ 2 + (491 / 40) * Th c t ^ 4 + (-41 / 20) * Th c t ^ 6 + (12 / 5) * Th c t ^ 8) = (11465 / 64) + (-317 / 32) * (Th c t ^ 2) ^ 1 + (491 / 40) * (Th c t ^ 2) ^ 2 + (-41 / 20) * (Th c t ^ 2) ^ 3 + (12 / 5) * (Th c t ^ 2) ^ 4 := by ring
      rw [e]
      exact r_bound _ (sq_nonneg _) hT.le
    rw [Real.norm_eq_abs, abs_mul, abs_mul, abs_of_pos (inv_pos.2 hC)]
    have hi : 0 < (Real.cosh (c * t))⁻¹ := inv_pos.2 hC
    calc |Th c t| * (Real.cosh (c * t))⁻¹ * |(11465 / 64) + (-317 / 32) * Th c t ^ 2 + (491 / 40) * Th c t ^ 4 + (-41 / 20) * Th c t ^ 6 + (12 / 5) * Th c t ^ 8|
        ≤ 1 * (Real.cosh (c * t))⁻¹ * (65847 / 320) := by gcongr
      _ = (65847 / 320) * (Real.cosh (c * t))⁻¹ := by ring
  have h := ((h1.const_mul (52535 / 64)).add h2).const_mul (1 / 821)
  have e : ((52535 / 52544) * (π / 2) : ℝ) = 1 / 821 * ((52535 / 64) * (π / 2) + 0) := by ring
  rw [e]
  exact h

lemma etaW_le (t : ℝ) : etaW c t ≤ (52535 / 52544) * (π / 2) :=
  (etaW_mono hc).ge_of_tendsto (etaW_tendsto hc) t

lemma etaW_abs (t : ℝ) : |etaW c t| ≤ (52535 / 52544) * (π / 2) := by
  have h1 := etaW_le hc t
  have h2 := etaW_le hc (-t)
  rw [etaW_neg] at h2
  rw [abs_le]
  constructor <;> linarith

lemma lipschitz_etaW : LipschitzWith ⟨1001 * c / 821, by positivity⟩ (etaW c) := by
  refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hasDerivAt_etaW hc t).differentiableAt)
    (fun t => ?_)
  rw [(hasDerivAt_etaW hc t).deriv]
  have ha := aW_pos hc t
  have hg := aW_ge hc t
  have h3 : ‖1 / aW c t‖ ≤ 1001 * c / 821 := by
    rw [Real.norm_eq_abs, abs_of_pos (one_div_pos.2 ha), div_le_iff₀ ha]
    have h5 : 1001 * c / 821 * (821 / 1001 / c) = 1 := by field_simp
    nlinarith [mul_le_mul_of_nonneg_left hg (by positivity : (0:ℝ) ≤ 1001 * c / 821)]
  exact_mod_cast h3

lemma aW_atTop : Tendsto (aW c) atTop atTop :=
  tendsto_atTop_mono (aW_ge_cosh hc) ((tendsto_cosh_mul hc).const_mul_atTop (by positivity))

lemma aW_atBot : Tendsto (aW c) atBot atTop :=
  tendsto_atTop_mono (aW_ge_cosh hc) ((tendsto_cosh_mul_atBot hc).const_mul_atTop (by positivity))

lemma hub_aW_bound : ∃ C, ∀ t, |hub (aW c) t| ≤ C := by
  obtain ⟨M, hM⟩ := poly_bound n1P
  refine ⟨c * (M / 638), fun t => ?_⟩
  have hq := qP_bounds (Th c t) (Th_sq_lt c t).le
  have h1 := hM (Th c t) (Th_abs c t)
  have hM0 : 0 ≤ M := (abs_nonneg _).trans h1
  rw [hub_aW hc]
  simp only [pow_one, zero_add]
  rw [abs_mul, abs_of_pos hc, abs_div, abs_of_pos (by linarith : (0:ℝ) < qP.eval (Th c t))]
  exact mul_le_mul_of_nonneg_left (div_le_div₀ hM0 h1 (by norm_num) hq.1) hc.le

lemma Y_aW_bound : ∃ C, ∀ t, |deriv (hub (aW c)) t - 1 / aW c t ^ 2| ≤ C := by
  obtain ⟨M, hM⟩ := poly_bound n2P
  refine ⟨c ^ 2 * (M / 638 ^ 2) + (1001 * c / 821) ^ 2, fun t => ?_⟩
  have hq := qP_bounds (Th c t) (Th_sq_lt c t).le
  have h1 := hM (Th c t) (Th_abs c t)
  have hM0 : 0 ≤ M := (abs_nonneg _).trans h1
  have ha := aW_pos hc t
  have hg := aW_ge hc t
  have hu : |1 / aW c t ^ 2| ≤ (1001 * c / 821) ^ 2 := by
    rw [abs_of_pos (by positivity), one_div, ← inv_pow]
    have : (aW c t)⁻¹ ≤ 1001 * c / 821 := by
      rw [inv_le_comm₀ ha (by positivity)]
      have e : (1001 * c / 821)⁻¹ = 821 / 1001 / c := by field_simp
      rw [e]; exact hg
    exact pow_le_pow_left₀ (inv_pos.2 ha).le this 2
  have hd : |deriv (hub (aW c)) t| ≤ c ^ 2 * (M / 638 ^ 2) := by
    rw [d1_aW hc]
    simp only
    rw [abs_mul, abs_of_pos (by positivity), abs_div,
      abs_of_pos (pow_pos (by linarith : (0:ℝ) < qP.eval (Th c t)) _)]
    refine mul_le_mul_of_nonneg_left (div_le_div₀ hM0 h1 (by norm_num) ?_) (by positivity)
    exact pow_le_pow_left₀ (by norm_num) hq.1 _
  calc |deriv (hub (aW c)) t - 1 / aW c t ^ 2|
      ≤ |deriv (hub (aW c)) t| + |1 / aW c t ^ 2| := abs_sub _ _
    _ ≤ _ := add_le_add hd hu

end

end Phi



/-! ### Conformal height below `π` forces a negative ANEC integral (Wirtinger kernel) -/

/-- `l ↦ 1 / a(τ l)²` is integrable when the conformal time `η` (`η' = 1/a`) is bounded:
it is the derivative of the bounded monotone function `η ∘ τ`. -/
lemma integrable_inv_sq_tau {a η τ : ℝ → ℝ} {B : ℝ} (ha0 : ∀ t, 0 < a t)
    (hη : ∀ t, HasDerivAt η (1 / a t) t) (hηb : ∀ t, |η t| ≤ B)
    (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l) :
    Integrable (fun l => 1 / a (τ l) ^ 2) := by
  have hG : ∀ l, HasDerivAt (fun l => η (τ l)) (1 / a (τ l) ^ 2) l := fun l =>
    ((hη (τ l)).comp l (hτ l)).congr_deriv (by
      have := (ha0 (τ l)).ne'
      field_simp)
  have hnn : ∀ l, 0 ≤ 1 / a (τ l) ^ 2 := fun l => by
    have := ha0 (τ l)
    positivity
  have hmono : Monotone (fun l => η (τ l)) :=
    monotone_of_deriv_nonneg (fun l => (hG l).differentiableAt)
      (fun l => by rw [(hG l).deriv]; exact hnn l)
  have hba : BddAbove (Set.range fun l => η (τ l)) :=
    ⟨B, by rintro _ ⟨l, rfl⟩; exact (abs_le.mp (hηb _)).2⟩
  have hbb : BddBelow (Set.range fun l => η (τ l)) :=
    ⟨-B, by rintro _ ⟨l, rfl⟩; exact (abs_le.mp (hηb _)).1⟩
  have hT : Tendsto (fun l => η (τ l)) atTop (𝓝 (⨆ l, η (τ l))) := tendsto_atTop_ciSup hmono hba
  have hBt : Tendsto (fun l => η (τ l)) atBot (𝓝 (⨅ l, η (τ l))) := tendsto_atBot_ciInf hmono hbb
  have hI1 : IntegrableOn (fun l => 1 / a (τ l) ^ 2) (Set.Ioi 0) :=
    integrableOn_Ioi_deriv_of_nonneg (hG 0).continuousAt.continuousWithinAt
      (fun x _ => hG x) (fun x _ => hnn x) hT
  have hG2 : ∀ l, HasDerivAt (fun l => -η (τ (-l))) (1 / a (τ (-l)) ^ 2) l := fun l => by
    have := ((hG (-l)).comp l (hasDerivAt_neg l)).neg
    refine this.congr_deriv ?_
    ring
  have hG2top : Tendsto (fun l => -η (τ (-l))) atTop (𝓝 (-(⨅ l, η (τ l)))) :=
    (hBt.comp tendsto_neg_atTop_atBot).neg
  have hI2 : IntegrableOn (fun l => 1 / a (τ (-l)) ^ 2) (Set.Ioi 0) :=
    integrableOn_Ioi_deriv_of_nonneg (hG2 0).continuousAt.continuousWithinAt
      (fun x _ => hG2 x) (fun x _ => hnn (-x)) hG2top
  have hI3 : IntegrableOn (fun l => 1 / a (τ l) ^ 2) (Set.Iio 0) := by
    have := hI2.comp_neg
    simpa using this
  have hI4 : IntegrableOn (fun l => 1 / a (τ l) ^ 2) (Set.Ici 0) :=
    hI1.congr_set_ae Ioi_ae_eq_Ici.symm
  have := hI3.union hI4
  rwa [Set.Iio_union_Ici, integrableOn_univ] at this

/-- **Wirtinger kernel.** Scale factor `a ≥ m₀ > 0` with Hubble rate `H` (`ȧ = H a`, `Ḣ = H1`),
conformal time `η` (`η' = 1/a`) with `|η| ≤ θ₀ < π/2` (conformal height below `π`), `H` and
`Y = Ḣ − 1/a²` bounded, `a → ∞` at both ends, `τ` the cosmic time along a null geodesic in its
affine parameter (`τ' = 1/a(τ)`). Then `R_kk = −2Y/a²` is integrable along the geodesic and its
integral is negative. Identity behind it: with `Φ = −2(H/a − tan η / a²)`,
`−2Y/a = Φ' − 2 (H − tan η / a)² / a`. -/
theorem anec_neg_of_height {a H H1 η τ : ℝ → ℝ} {m0 θ0 CY CH : ℝ}
    (hm : 0 < m0) (h1 : ∀ t, m0 ≤ a t)
    (hda : ∀ t, HasDerivAt a (H t * a t) t) (hH : ∀ t, HasDerivAt H (H1 t) t)
    (hH1c : Continuous H1)
    (hη : ∀ t, HasDerivAt η (1 / a t) t) (hθ0 : θ0 < π / 2) (hηb : ∀ t, |η t| ≤ θ0)
    (hY : ∀ t, |H1 t - 1 / a t ^ 2| ≤ CY) (hHb : ∀ t, |H t| ≤ CH)
    (hatop : Tendsto a atTop atTop) (habot : Tendsto a atBot atTop)
    (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l) (htop : Tendsto τ atTop atTop)
    (hbot : Tendsto τ atBot atBot) :
    Integrable (fun l => -2 * (H1 (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2) ∧
      (∫ l, -2 * (H1 (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2) < 0 := by
  have ha0 : ∀ t, 0 < a t := fun t => lt_of_lt_of_le hm (h1 t)
  have hac : Continuous a := continuous_iff_continuousAt.2 fun t => (hda t).continuousAt
  have hτc : Continuous τ := continuous_iff_continuousAt.2 fun l => (hτ l).continuousAt
  have hk0 : 0 < Real.cos θ0 :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos, abs_nonneg (η 0), hηb 0], hθ0⟩
  have hkge : ∀ t, Real.cos θ0 ≤ Real.cos (η t) := fun t => by
    rw [← Real.cos_abs (η t)]
    exact Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith [Real.pi_pos]) (hηb t)
  have hk : ∀ t, 0 < Real.cos (η t) := fun t => lt_of_lt_of_le hk0 (hkge t)
  -- integrability
  have hfc : Continuous (fun l => -2 * (H1 (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2) := by
    have hden : Continuous fun l => a (τ l) ^ 2 := (hac.comp hτc).pow 2
    have hne : ∀ l, a (τ l) ^ 2 ≠ 0 := fun l => pow_ne_zero 2 (ha0 _).ne'
    exact (continuous_const.mul ((hH1c.comp hτc).sub (continuous_const.div hden hne))).div hden hne
  have hinv := integrable_inv_sq_tau ha0 hη hηb hτ
  have hint : Integrable (fun l => -2 * (H1 (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2) := by
    refine Integrable.mono' (hinv.const_mul (2 * CY)) hfc.aestronglyMeasurable
      (Filter.Eventually.of_forall fun l => ?_)
    have hnn : 0 ≤ 1 / a (τ l) ^ 2 := by
      have := ha0 (τ l)
      positivity
    have e : -2 * (H1 (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2
        = (-2 * (H1 (τ l) - 1 / a (τ l) ^ 2)) * (1 / a (τ l) ^ 2) := by ring
    rw [Real.norm_eq_abs, e, abs_mul, abs_of_nonneg hnn]
    refine mul_le_mul_of_nonneg_right ?_ hnn
    rw [abs_mul]
    have e2 : |(-2 : ℝ)| = 2 := by norm_num
    rw [e2]
    linarith [hY (τ l)]
  refine ⟨hint, ?_⟩
  set f : ℝ → ℝ := fun l => -2 * (H1 (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2 with hf
  -- the boundary function `Φ` and the non-negative remainder `P`
  set Φ : ℝ → ℝ :=
    fun t => -2 * (H t / a t - Real.sin (η t) / (Real.cos (η t) * a t ^ 2)) with hΦ
  set P : ℝ → ℝ :=
    fun t => (H t - Real.sin (η t) / (Real.cos (η t) * a t)) ^ 2 / a t with hP
  have hΦd : ∀ t, HasDerivAt Φ (-2 * (H1 t - 1 / a t ^ 2) / a t + 2 * P t) t := fun t => by
    have han := (ha0 t).ne'
    have hkn := (hk t).ne'
    have hs : HasDerivAt (fun t => Real.sin (η t)) (Real.cos (η t) * (1 / a t)) t :=
      (Real.hasDerivAt_sin (η t)).comp t (hη t)
    have hc : HasDerivAt (fun t => Real.cos (η t)) (-Real.sin (η t) * (1 / a t)) t :=
      (Real.hasDerivAt_cos (η t)).comp t (hη t)
    have hd1 := (hH t).div (hda t) han
    have hd2 := hs.div (hc.mul ((hda t).pow 2)) (mul_ne_zero hkn (pow_ne_zero 2 han))
    have hd := (hd1.sub hd2).const_mul (-2)
    refine hd.congr_deriv ?_
    simp only [hP, Pi.pow_apply, Pi.mul_apply]
    field_simp
    ring
  set g : ℝ → ℝ := fun l => 2 * P (τ l) / a (τ l) with hg
  have hFd : ∀ l, HasDerivAt (fun l => Φ (τ l)) (f l + g l) l := fun l => by
    refine ((hΦd (τ l)).comp l (hτ l)).congr_deriv ?_
    have han := (ha0 (τ l)).ne'
    simp only [hf, hg]
    field_simp
  have hg0 : ∀ l, 0 ≤ g l := fun l => by
    have := ha0 (τ l)
    simp only [hg, hP]
    positivity
  -- a primitive of `f`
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
  -- `Φ → 0` at both ends
  have hΦb : ∀ t, ‖Φ t‖ ≤ 2 * (CH + 1 / (Real.cos θ0 * m0)) * (a t)⁻¹ := fun t => by
    have hat := ha0 t
    have hkt := hk t
    have hs : |Real.sin (η t)| ≤ 1 := Real.abs_sin_le_one _
    have e : Φ t = -2 * ((H t - Real.sin (η t) / (Real.cos (η t) * a t)) * (a t)⁻¹) := by
      simp only [hΦ]
      field_simp
    rw [Real.norm_eq_abs, e, abs_mul, abs_mul, abs_of_pos (inv_pos.mpr hat)]
    have e2 : |(-2 : ℝ)| = 2 := by norm_num
    rw [e2]
    have hb1 : |Real.sin (η t) / (Real.cos (η t) * a t)| ≤ 1 / (Real.cos θ0 * m0) := by
      rw [abs_div, abs_of_pos (mul_pos hkt hat)]
      exact div_le_div₀ zero_le_one hs (mul_pos hk0 hm) (mul_le_mul (hkge t) (h1 t) hm.le hkt.le)
    have hb2 : |H t - Real.sin (η t) / (Real.cos (η t) * a t)| ≤ CH + 1 / (Real.cos θ0 * m0) :=
      (abs_sub _ _).trans (add_le_add (hHb t) hb1)
    have := mul_le_mul_of_nonneg_right hb2 (inv_pos.mpr hat).le
    linarith
  have hΦtop : Tendsto Φ atTop (𝓝 0) := by
    refine squeeze_zero_norm hΦb ?_
    have := hatop.inv_tendsto_atTop.const_mul (2 * (CH + 1 / (Real.cos θ0 * m0)))
    simpa using this
  have hΦbot : Tendsto Φ atBot (𝓝 0) := by
    refine squeeze_zero_norm hΦb ?_
    have := habot.inv_tendsto_atTop.const_mul (2 * (CH + 1 / (Real.cos θ0 * m0)))
    simpa using this
  have hFtop : Tendsto (fun l => Φ (τ l)) atTop (𝓝 0) := hΦtop.comp htop
  have hFbot : Tendsto (fun l => Φ (τ (-l))) atTop (𝓝 0) :=
    hΦbot.comp (hbot.comp tendsto_neg_atTop_atBot)
  have hPflim : Tendsto (fun l => Pf l - Pf (-l)) atTop (𝓝 (∫ x, f x)) := by
    have h := intervalIntegral_tendsto_integral hint tendsto_neg_atTop_atBot tendsto_id
    refine h.congr fun l => ?_
    have hi : ∀ p q : ℝ, IntervalIntegrable f volume p q := fun p q => hfc.intervalIntegrable p q
    simp only [hPf, id]
    rw [intervalIntegral.integral_interval_sub_left (hi 0 l) (hi 0 (-l))]
  have hDlim : Tendsto (fun l => M l - M (-l)) atTop (𝓝 (0 - 0 - ∫ x, f x)) := by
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
    have hHt : ∀ t, H t = Real.sin (η t) / (Real.cos (η t) * a t) := fun t => by
      obtain ⟨l, rfl⟩ := hsurj t
      have han := (ha0 (τ l)).ne'
      have h0 : 2 * ((H (τ l) - Real.sin (η (τ l)) / (Real.cos (η (τ l)) * a (τ l))) ^ 2
          / a (τ l)) / a (τ l) = 0 := hgz l
      have hsq : (H (τ l) - Real.sin (η (τ l)) / (Real.cos (η (τ l)) * a (τ l))) ^ 2 = 0 := by
        rcases div_eq_zero_iff.mp h0 with h' | h'
        · have h'' : (H (τ l) - Real.sin (η (τ l)) / (Real.cos (η (τ l)) * a (τ l))) ^ 2
              / a (τ l) = 0 := by linarith
          rcases div_eq_zero_iff.mp h'' with h3 | h3
          · exact h3
          · exact absurd h3 han
        · exact absurd h' han
      have := pow_eq_zero_iff (two_ne_zero) |>.mp hsq
      linarith
    have hKd : ∀ t, HasDerivAt (fun t => a t * Real.cos (η t)) 0 t := fun t => by
      have hc : HasDerivAt (fun t => Real.cos (η t)) (-Real.sin (η t) * (1 / a t)) t :=
        (Real.hasDerivAt_cos (η t)).comp t (hη t)
      refine ((hda t).mul hc).congr_deriv ?_
      have han := (ha0 t).ne'
      have hkn := (hk t).ne'
      rw [hHt t]
      field_simp
      ring
    have hKc : ∀ t, a t * Real.cos (η t) = a 0 * Real.cos (η 0) := fun t =>
      is_const_of_deriv_eq_zero (fun t => (hKd t).differentiableAt) (fun t => (hKd t).deriv) t 0
    obtain ⟨t, ht⟩ := (hatop.eventually_gt_atTop (a 0 * Real.cos (η 0) / Real.cos θ0)).exists
    have h3 : a 0 * Real.cos (η 0) < a t * Real.cos θ0 := by
      rwa [div_lt_iff₀ hk0] at ht
    have h4 : a t * Real.cos θ0 ≤ a t * Real.cos (η t) :=
      mul_le_mul_of_nonneg_left (hkge t) (ha0 t).le
    linarith [hKc t]



/-! ### The static AdS₃-sliced mirror -/

/-- On the AdS₃-sliced metric the Schouten tensor is `lam g + c w ⊗ w` with
`lam = −(K² + 1/b²)/2`, `c = −(K′ − 1/b²)`, `w = dx¹` (`K = b′/b`). -/
lemma schDeg_ads {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t) (x : Pt) :
    SchDeg (adsm b) x (-(hub b (x 1) ^ 2 + 1 / b (x 1) ^ 2) / 2)
      (-(deriv (hub b) (x 1) - 1 / b (x 1) ^ 2)) ![0, 1, 0, 0] := by
  intro i j
  have h : b (x 1) ≠ 0 := (hpos _).ne'
  have hE : Ex (x 2) ≠ 0 := (Ex_pos _).ne'
  unfold Sch
  rw [ric_ads hb hpos, scal_ads hb hpos]
  fin_cases i <;> fin_cases j <;> simp [RicA, adsm, lift1, scalA] <;> field_simp <;> ring

namespace Plo

/-- Clause (1) of the static root theorem. -/
theorem static_witness_clause (α β : ℝ) (hα : 0 < α) (hr1 : 10 * α ≤ -β)
    (hr2 : -β ≤ 14 * α) :
    ¬ MC (T_anom α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x) := by
  have hden : 0 < (-β) - (-464 / 409) * (-α) := by nlinarith
  have hne : (-β) - (-464 / 409) * (-α) ≠ 0 := hden.ne'
  have hc : 0 < Real.sqrt ((4770003 / 20450000) / ((-β) - (-464 / 409) * (-α))) := Real.sqrt_pos.2 (by positivity)
  have hc2 : Real.sqrt ((4770003 / 20450000) / ((-β) - (-464 / 409) * (-α))) ^ 2 = (4770003 / 20450000) / ((-β) - (-464 / 409) * (-α)) :=
    Real.sq_sqrt (by positivity)
  set c := Real.sqrt ((4770003 / 20450000) / ((-β) - (-464 / 409) * (-α))) with hcdef
  have hAe : (-α) * c ^ 2 = (4770003 / 20450000) * (-α) / ((-β) - (-464 / 409) * (-α)) := by rw [hc2]; ring
  have hA1 : (-2631 / 100000) ≤ (-α) * c ^ 2 := by rw [hAe, le_div_iff₀ hden]; nlinarith
  have hA2 : (-α) * c ^ 2 ≤ (-1813 / 100000) := by rw [hAe, div_le_iff₀ hden]; nlinarith
  have h3 : ((-β) - (-464 / 409) * (-α)) * c ^ 2 = (4770003 / 20450000) := by
    rw [hc2]; exact mul_div_cancel₀ _ hne
  have hB : (-β) * c ^ 2 = (-464 / 409) * ((-α) * c ^ 2) + (4770003 / 20450000) := by
    linear_combination h3
  have ha : ContDiff ℝ ∞ (aW c) := contDiff_aW hc
  have hpos : ∀ t, 0 < aW c t := aW_pos hc
  have hm : (0 : ℝ) < 680 / 1001 / c := by positivity
  have h1 : ∀ t, 680 / 1001 / c ≤ aW c t := aW_ge hc
  have hη : ∀ t, HasDerivAt (etaW c) (1 / aW c t) t := hasDerivAt_etaW hc
  have hθ0 : (174023 / 174080) * (π / 2) < π / 2 := by linarith [Real.pi_pos]
  have hηb : ∀ t, |etaW c t| ≤ (174023 / 174080) * (π / 2) := etaW_abs hc
  have hcos : ∀ t, 0 < Real.cos (etaW c t) := fun t => by
    have := abs_le.1 (hηb t)
    exact Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
  have hN0 := N_aW_nonneg hc hA1 hA2 hB
  have hN : ∀ t, 0 ≤ rA α β (aW c) t - qA α β (aW c) t := fun t => by
    have := hN0 t
    simp only [neg_neg] at this
    exact this
  have hmem : Ein (adsm (aW c)) ∈ T_anom α β (adsm (aW c)) :=
    ein_ads_mem_anom ha hpos (confFlat_ads ha hpos hη) hN
  have hF := F_aW_pos hc hA1 hA2 hB
  have hadm : A_F α β (adsm (aW c)) (Ein (adsm (aW c))) ∧
      ∀ x : Pt, 0 < 1 - α / 3 * scal (adsm (aW c)) x := by
    refine ⟨fun x => ⟨_, _, _, schDeg_ads ha hpos x, ?_⟩, fun x => ?_⟩
    · rw [scal_ads ha hpos]
      have h2 := hF (x 1)
      simp only [lift1, scalA]
      simp only [scalH] at h2
      linarith
    · rw [scal_ads ha hpos]
      have h2 := hF (x 1)
      simp only [lift1, scalA]
      simp only [scalH] at h2
      have h4 : 0 ≤ (-β) * (hub (aW c) (x 1) ^ 2 + 1 / aW c (x 1) ^ 2) := by
        have := hpos (x 1)
        have : 0 ≤ -β := by linarith
        positivity
      nlinarith
  obtain ⟨CH, hHb⟩ := hub_aW_bound hc
  obtain ⟨CY, hY⟩ := Y_aW_bound hc
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau' ha.continuous hm h1
  have hH1c : Continuous (deriv (hub (aW c))) :=
    ((contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2).continuous
  obtain ⟨hint, hneg⟩ := anec_neg_of_height hm h1 (hasDerivAt_a ha hpos)
    (hasDerivAt_hub ha hpos) hH1c hη hθ0 hηb hY hHb (aW_atTop hc) (aW_atBot hc) hτ htop hbot
  have hal : along (Ein (adsm (aW c))) (gamA (etaW c) τ)
      = fun l => -2 * (deriv (hub (aW c)) (τ l) - 1 / aW c (τ l) ^ 2) / aW c (τ l) ^ 2 :=
    funext fun l => along_ein_gamA ha hpos hη hcos hτ l
  intro hMC
  have := hMC (adsm (aW c)) (Ein (adsm (aW c))) (gamA (etaW c) τ) (isSpacetime_ads ha hpos)
    hmem (fun x i j => rfl) hadm (geodesic_gamA ha hpos hη hcos hτ) (null_gamA hpos hη hcos hτ)
    (achronal_ads hpos hη (lipschitz_etaW hc) hcos) (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

end Plo

namespace Pmid

/-- Clause (1) of the static root theorem. -/
theorem static_witness_clause (α β : ℝ) (hα : 0 < α) (hr1 : 14 * α ≤ -β)
    (hr2 : -β ≤ 20 * α) :
    ¬ MC (T_anom α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x) := by
  have hden : 0 < (-β) - (-433 / 356) * (-α) := by nlinarith
  have hne : (-β) - (-433 / 356) * (-α) ≠ 0 := hden.ne'
  have hc : 0 < Real.sqrt ((10144179 / 35600000) / ((-β) - (-433 / 356) * (-α))) := Real.sqrt_pos.2 (by positivity)
  have hc2 : Real.sqrt ((10144179 / 35600000) / ((-β) - (-433 / 356) * (-α))) ^ 2 = (10144179 / 35600000) / ((-β) - (-433 / 356) * (-α)) :=
    Real.sq_sqrt (by positivity)
  set c := Real.sqrt ((10144179 / 35600000) / ((-β) - (-433 / 356) * (-α))) with hcdef
  have hAe : (-α) * c ^ 2 = (10144179 / 35600000) * (-α) / ((-β) - (-433 / 356) * (-α)) := by rw [hc2]; ring
  have hA1 : (-2229 / 100000) ≤ (-α) * c ^ 2 := by rw [hAe, le_div_iff₀ hden]; nlinarith
  have hA2 : (-α) * c ^ 2 ≤ (-1517 / 100000) := by rw [hAe, div_le_iff₀ hden]; nlinarith
  have h3 : ((-β) - (-433 / 356) * (-α)) * c ^ 2 = (10144179 / 35600000) := by
    rw [hc2]; exact mul_div_cancel₀ _ hne
  have hB : (-β) * c ^ 2 = (-433 / 356) * ((-α) * c ^ 2) + (10144179 / 35600000) := by
    linear_combination h3
  have ha : ContDiff ℝ ∞ (aW c) := contDiff_aW hc
  have hpos : ∀ t, 0 < aW c t := aW_pos hc
  have hm : (0 : ℝ) < 760 / 1001 / c := by positivity
  have h1 : ∀ t, 760 / 1001 / c ≤ aW c t := aW_ge hc
  have hη : ∀ t, HasDerivAt (etaW c) (1 / aW c t) t := hasDerivAt_etaW hc
  have hθ0 : (194423 / 194560) * (π / 2) < π / 2 := by linarith [Real.pi_pos]
  have hηb : ∀ t, |etaW c t| ≤ (194423 / 194560) * (π / 2) := etaW_abs hc
  have hcos : ∀ t, 0 < Real.cos (etaW c t) := fun t => by
    have := abs_le.1 (hηb t)
    exact Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
  have hN0 := N_aW_nonneg hc hA1 hA2 hB
  have hN : ∀ t, 0 ≤ rA α β (aW c) t - qA α β (aW c) t := fun t => by
    have := hN0 t
    simp only [neg_neg] at this
    exact this
  have hmem : Ein (adsm (aW c)) ∈ T_anom α β (adsm (aW c)) :=
    ein_ads_mem_anom ha hpos (confFlat_ads ha hpos hη) hN
  have hF := F_aW_pos hc hA1 hA2 hB
  have hadm : A_F α β (adsm (aW c)) (Ein (adsm (aW c))) ∧
      ∀ x : Pt, 0 < 1 - α / 3 * scal (adsm (aW c)) x := by
    refine ⟨fun x => ⟨_, _, _, schDeg_ads ha hpos x, ?_⟩, fun x => ?_⟩
    · rw [scal_ads ha hpos]
      have h2 := hF (x 1)
      simp only [lift1, scalA]
      simp only [scalH] at h2
      linarith
    · rw [scal_ads ha hpos]
      have h2 := hF (x 1)
      simp only [lift1, scalA]
      simp only [scalH] at h2
      have h4 : 0 ≤ (-β) * (hub (aW c) (x 1) ^ 2 + 1 / aW c (x 1) ^ 2) := by
        have := hpos (x 1)
        have : 0 ≤ -β := by linarith
        positivity
      nlinarith
  obtain ⟨CH, hHb⟩ := hub_aW_bound hc
  obtain ⟨CY, hY⟩ := Y_aW_bound hc
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau' ha.continuous hm h1
  have hH1c : Continuous (deriv (hub (aW c))) :=
    ((contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2).continuous
  obtain ⟨hint, hneg⟩ := anec_neg_of_height hm h1 (hasDerivAt_a ha hpos)
    (hasDerivAt_hub ha hpos) hH1c hη hθ0 hηb hY hHb (aW_atTop hc) (aW_atBot hc) hτ htop hbot
  have hal : along (Ein (adsm (aW c))) (gamA (etaW c) τ)
      = fun l => -2 * (deriv (hub (aW c)) (τ l) - 1 / aW c (τ l) ^ 2) / aW c (τ l) ^ 2 :=
    funext fun l => along_ein_gamA ha hpos hη hcos hτ l
  intro hMC
  have := hMC (adsm (aW c)) (Ein (adsm (aW c))) (gamA (etaW c) τ) (isSpacetime_ads ha hpos)
    hmem (fun x i j => rfl) hadm (geodesic_gamA ha hpos hη hcos hτ) (null_gamA hpos hη hcos hτ)
    (achronal_ads hpos hη (lipschitz_etaW hc) hcos) (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

end Pmid

namespace Phi

/-- Clause (1) of the static root theorem. -/
theorem static_witness_clause (α β : ℝ) (hα : 0 < α) (hr1 : 20 * α ≤ -β)
    (hr2 : -β ≤ 28 * α) :
    ¬ MC (T_anom α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x) := by
  have hden : 0 < (-β) - (-516 / 521) * (-α) := by nlinarith
  have hne : (-β) - (-516 / 521) * (-α) ≠ 0 := hden.ne'
  have hc : 0 < Real.sqrt ((1088821 / 3256250) / ((-β) - (-516 / 521) * (-α))) := Real.sqrt_pos.2 (by positivity)
  have hc2 : Real.sqrt ((1088821 / 3256250) / ((-β) - (-516 / 521) * (-α))) ^ 2 = (1088821 / 3256250) / ((-β) - (-516 / 521) * (-α)) :=
    Real.sq_sqrt (by positivity)
  set c := Real.sqrt ((1088821 / 3256250) / ((-β) - (-516 / 521) * (-α))) with hcdef
  have hAe : (-α) * c ^ 2 = (1088821 / 3256250) * (-α) / ((-β) - (-516 / 521) * (-α)) := by rw [hc2]; ring
  have hA1 : (-1759 / 100000) ≤ (-α) * c ^ 2 := by rw [hAe, le_div_iff₀ hden]; nlinarith
  have hA2 : (-α) * c ^ 2 ≤ (-619 / 50000) := by rw [hAe, div_le_iff₀ hden]; nlinarith
  have h3 : ((-β) - (-516 / 521) * (-α)) * c ^ 2 = (1088821 / 3256250) := by
    rw [hc2]; exact mul_div_cancel₀ _ hne
  have hB : (-β) * c ^ 2 = (-516 / 521) * ((-α) * c ^ 2) + (1088821 / 3256250) := by
    linear_combination h3
  have ha : ContDiff ℝ ∞ (aW c) := contDiff_aW hc
  have hpos : ∀ t, 0 < aW c t := aW_pos hc
  have hm : (0 : ℝ) < 821 / 1001 / c := by positivity
  have h1 : ∀ t, 821 / 1001 / c ≤ aW c t := aW_ge hc
  have hη : ∀ t, HasDerivAt (etaW c) (1 / aW c t) t := hasDerivAt_etaW hc
  have hθ0 : (52535 / 52544) * (π / 2) < π / 2 := by linarith [Real.pi_pos]
  have hηb : ∀ t, |etaW c t| ≤ (52535 / 52544) * (π / 2) := etaW_abs hc
  have hcos : ∀ t, 0 < Real.cos (etaW c t) := fun t => by
    have := abs_le.1 (hηb t)
    exact Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
  have hN0 := N_aW_nonneg hc hA1 hA2 hB
  have hN : ∀ t, 0 ≤ rA α β (aW c) t - qA α β (aW c) t := fun t => by
    have := hN0 t
    simp only [neg_neg] at this
    exact this
  have hmem : Ein (adsm (aW c)) ∈ T_anom α β (adsm (aW c)) :=
    ein_ads_mem_anom ha hpos (confFlat_ads ha hpos hη) hN
  have hF := F_aW_pos hc hA1 hA2 hB
  have hadm : A_F α β (adsm (aW c)) (Ein (adsm (aW c))) ∧
      ∀ x : Pt, 0 < 1 - α / 3 * scal (adsm (aW c)) x := by
    refine ⟨fun x => ⟨_, _, _, schDeg_ads ha hpos x, ?_⟩, fun x => ?_⟩
    · rw [scal_ads ha hpos]
      have h2 := hF (x 1)
      simp only [lift1, scalA]
      simp only [scalH] at h2
      linarith
    · rw [scal_ads ha hpos]
      have h2 := hF (x 1)
      simp only [lift1, scalA]
      simp only [scalH] at h2
      have h4 : 0 ≤ (-β) * (hub (aW c) (x 1) ^ 2 + 1 / aW c (x 1) ^ 2) := by
        have := hpos (x 1)
        have : 0 ≤ -β := by linarith
        positivity
      nlinarith
  obtain ⟨CH, hHb⟩ := hub_aW_bound hc
  obtain ⟨CY, hY⟩ := Y_aW_bound hc
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau' ha.continuous hm h1
  have hH1c : Continuous (deriv (hub (aW c))) :=
    ((contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2).continuous
  obtain ⟨hint, hneg⟩ := anec_neg_of_height hm h1 (hasDerivAt_a ha hpos)
    (hasDerivAt_hub ha hpos) hH1c hη hθ0 hηb hY hHb (aW_atTop hc) (aW_atBot hc) hτ htop hbot
  have hal : along (Ein (adsm (aW c))) (gamA (etaW c) τ)
      = fun l => -2 * (deriv (hub (aW c)) (τ l) - 1 / aW c (τ l) ^ 2) / aW c (τ l) ^ 2 :=
    funext fun l => along_ein_gamA ha hpos hη hcos hτ l
  intro hMC
  have := hMC (adsm (aW c)) (Ein (adsm (aW c))) (gamA (etaW c) τ) (isSpacetime_ads ha hpos)
    hmem (fun x i j => rfl) hadm (geodesic_gamA ha hpos hη hcos hτ) (null_gamA hpos hη hcos hτ)
    (achronal_ads hpos hη (lipschitz_etaW hc) hcos) (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

end Phi

/-- **Positive effective gravitational coupling does not rescue the Master Conjecture: the
static mirror on the interval `10 α ≤ -β ≤ 28 α`.** For every `α > 0` and every `β` with
`10 α ≤ -β ≤ 28 α`:
(1) `MC[T_anom α β, A_F[α, β] ∧ f > 0]` is false: there is a spacetime of the chart carrying a
member of the conformal-anomaly model whose classical part obeys the null energy condition,
solving the Einstein equation, with positive effective coupling `F > 0` and positive scalar
coupling `f = 1 - (α/3) R > 0` at every point, and a complete achronal null geodesic along which
the stress tensor is integrable with negative ANEC integral;
(2) hence `MC[T_anom α β, A_F[α, β]]` is false. -/
theorem effective_coupling_static_wide :
    (∀ α β : ℝ, 0 < α → 10 * α ≤ -β → -β ≤ 28 * α →
      ¬ MC (T_anom α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x)) ∧
    (∀ α β : ℝ, 0 < α → 10 * α ≤ -β → -β ≤ 28 * α → ¬ MC (T_anom α β) (A_F α β)) := by
  have h1 : ∀ α β : ℝ, 0 < α → 10 * α ≤ -β → -β ≤ 28 * α →
      ¬ MC (T_anom α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x) := by
    intro α β hα h10 h28
    rcases le_total (-β) (14 * α) with h | h
    · exact Plo.static_witness_clause α β hα h10 h
    rcases le_total (-β) (20 * α) with h' | h'
    · exact Pmid.static_witness_clause α β hα h h'
    · exact Phi.static_witness_clause α β hα h' h28
  refine ⟨h1, fun α β hα h10 h28 hMC => h1 α β hα h10 h28 ?_⟩
  intro g S Γ hg hS hE hA hG hN hAc hI
  exact hMC g S Γ hg hS hE hA.1 hG hN hAc hI

end MasterConjecture
