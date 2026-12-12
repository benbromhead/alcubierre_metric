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


/-! ### Rung M4+: positive effective gravitational coupling `A_F` -/

/-- Admissibility criterion "the metric is a spatially flat FRW metric of the chart". -/
def A_frw : Admissibility := fun g _ =>
  ∃ a : ℝ → ℝ, ContDiff ℝ ∞ a ∧ (∀ t, 0 < a t) ∧ g = frw a

/-- Schouten tensor `P_ab = (R_ab - (R/6) g_ab) / 2`. -/
def Sch (g : Metric) (x : Pt) (i j : Fin 4) : ℝ := (Ric g x i j - scal g x / 6 * g x i j) / 2

/-- `P_ab = lam g_ab + c w_a w_b` at `x`: the Schouten tensor (equivalently the Ricci tensor) has
an eigenvalue `lam` of multiplicity at least three ("perfect-fluid type"; `c = 0` or `w = 0` at
Einstein points). -/
def SchDeg (g : Metric) (x : Pt) (lam c : ℝ) (w : Fin 4 → ℝ) : Prop :=
  ∀ i j : Fin 4, Sch g x i j = lam * g x i j + c * w i * w j

/-- **Positive effective gravitational coupling `A_F[α, β]`**: at every point the Schouten tensor
is of the form `lam g + c w ⊗ w`, and `F := 1 - (α/3) R - 4 β lam > 0`. By clause (1) of the
theorem below, `F` is the coefficient of `R_ab k^a k^b` in the null-null component of
`G_ab - T^Q_ab`; on flat FRW it is `1 - 2βH² - (α/3)R` (clause (2)). The predicate does not depend
on the stress tensor. -/
def A_F (α β : ℝ) : Admissibility := fun g _ =>
  ∀ x : Pt, ∃ (lam c : ℝ) (w : Fin 4 → ℝ), SchDeg g x lam c w ∧
    0 < 1 - α / 3 * scal g x - 4 * β * lam

/-- Hubble rate `H = ȧ/a` of a scale factor `a(t)` (cosmic time). -/
def hub (a : ℝ → ℝ) (t : ℝ) : ℝ := deriv a t / a t

/-- The effective coupling on flat FRW: `F_eff = 1 - 2βH² - 2α(Ḣ + 2H²) = 1 - 2βH² - (α/3)R`.
For `β = 0` it is `f := 1 - (α/3)R`. -/
def Feff (α β : ℝ) (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * hub a t ^ 2 - 2 * α * (deriv (hub a) t + 2 * hub a t ^ 2)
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


lemma contDiff_cosh_mul (h : ℝ) : ContDiff ℝ ∞ (fun t => Real.cosh (h * t)) :=
  Real.contDiff_cosh.comp (contDiff_const.mul contDiff_id)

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

end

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

end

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

end
/-! ### Kernel: weighted Riccati inequality and flat-FRW effective-coupling rigidity -/

/-- If `w' ≤ -c a w²` on the whole line (`c > 0`, `a > 0` continuous) and the primitive of `a`
takes every real value, then `w ≡ 0`. -/
theorem riccati_weight {w w' a : ℝ → ℝ} {c : ℝ} (hc : 0 < c)
    (hw : ∀ t, HasDerivAt w (w' t) t) (ha : Continuous a) (hapos : ∀ t, 0 < a t)
    (hineq : ∀ t, w' t ≤ -c * a t * w t ^ 2)
    (hsurj : ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) : ∀ t, w t = 0 := by
  set A : ℝ → ℝ := fun t => ∫ s in (0:ℝ)..t, a s with hA
  have hAd : ∀ t, HasDerivAt A (a t) t := fun t => (ha.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hAmono : StrictMono A :=
    strictMono_of_deriv_pos (fun t => by rw [(hAd t).deriv]; exact hapos t)
  have hwanti : Antitone w := antitone_of_deriv_nonpos (fun t => (hw t).differentiableAt)
    (fun t => by
      rw [(hw t).deriv]
      have h1 := hineq t
      have h2 : 0 ≤ c * a t * w t ^ 2 := mul_nonneg (mul_nonneg hc.le (hapos t).le) (sq_nonneg _)
      linarith)
  have hψd : ∀ t, w t ≠ 0 → HasDerivAt (fun t => (w t)⁻¹ - c * A t)
      (-w' t / w t ^ 2 - c * a t) t := fun t ht => ((hw t).inv ht).sub ((hAd t).const_mul c)
  have hψnn : ∀ t, w t ≠ 0 → 0 ≤ -w' t / w t ^ 2 - c * a t := fun t ht => by
    have hw2 : 0 < w t ^ 2 := by positivity
    have h1 := hineq t
    rw [sub_nonneg, le_div_iff₀ hw2]
    linarith
  intro t0
  by_contra hne
  rcases lt_or_gt_of_ne hne with hneg | hpos
  · have hlt : ∀ t, t0 ≤ t → w t < 0 := fun t ht => lt_of_le_of_lt (hwanti ht) hneg
    have hψ : MonotoneOn (fun t => (w t)⁻¹ - c * A t) (Set.Ici t0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Ici t0)
      · intro t ht
        exact (hψd t (hlt t ht).ne).continuousAt.continuousWithinAt
      · intro t ht
        rw [interior_Ici] at ht
        exact (hψd t (hlt t ht.le).ne).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Ici] at ht
        rw [(hψd t (hlt t ht.le).ne).deriv]
        exact hψnn t (hlt t ht.le).ne
    obtain ⟨t1, ht1⟩ := hsurj (A t0 - (w t0)⁻¹ / c + 1)
    have hinv0 : (w t0)⁻¹ < 0 := inv_lt_zero.mpr hneg
    have hA1 : A t0 < A t1 := by
      have : A t1 = A t0 - (w t0)⁻¹ / c + 1 := ht1
      have h3 : (w t0)⁻¹ / c < 0 := div_neg_of_neg_of_pos hinv0 hc
      linarith
    have h01 : t0 ≤ t1 := (hAmono.lt_iff_lt.mp hA1).le
    have hm := hψ (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr h01) h01
    simp only at hm
    have hinv1 : (w t1)⁻¹ < 0 := inv_lt_zero.mpr (hlt t1 h01)
    have e : c * A t1 = c * A t0 - (w t0)⁻¹ + c := by
      have : A t1 = A t0 - (w t0)⁻¹ / c + 1 := ht1
      rw [this]; field_simp
    linarith
  · have hgt : ∀ t, t ≤ t0 → 0 < w t := fun t ht => lt_of_lt_of_le hpos (hwanti ht)
    have hψ : MonotoneOn (fun t => (w t)⁻¹ - c * A t) (Set.Iic t0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Iic t0)
      · intro t ht
        exact (hψd t (hgt t ht).ne').continuousAt.continuousWithinAt
      · intro t ht
        rw [interior_Iic] at ht
        exact (hψd t (hgt t ht.le).ne').differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Iic] at ht
        rw [(hψd t (hgt t ht.le).ne').deriv]
        exact hψnn t (hgt t ht.le).ne'
    obtain ⟨t1, ht1⟩ := hsurj (A t0 - (w t0)⁻¹ / c - 1)
    have hinv0 : 0 < (w t0)⁻¹ := inv_pos.mpr hpos
    have hA1 : A t1 < A t0 := by
      have : A t1 = A t0 - (w t0)⁻¹ / c - 1 := ht1
      have h3 : 0 < (w t0)⁻¹ / c := div_pos hinv0 hc
      linarith
    have h10 : t1 ≤ t0 := (hAmono.lt_iff_lt.mp hA1).le
    have hm := hψ (Set.mem_Iic.mpr h10) (Set.mem_Iic.mpr le_rfl) h10
    simp only at hm
    have hinv1 : 0 < (w t1)⁻¹ := inv_pos.mpr (hgt t1 h10)
    have e : c * A t1 = c * A t0 - (w t0)⁻¹ - c := by
      have : A t1 = A t0 - (w t0)⁻¹ / c - 1 := ht1
      rw [this]; field_simp
    linarith

/-- **Flat-FRW rigidity under positive effective coupling** (ODE kernel; `β ≥ 0`).
`H = ȧ/a`, `N = ρ + p` of the classical part, `F = 1 - 2βH² - 2α(Ḣ + 2H²)`.
If `N ≥ 0` and `F > 0` at all times and the affine parameter `∫ a dt` of null geodesics is
onto `ℝ`, then `H ≡ 0`. -/
theorem feff_rigidity_kernel {α β : ℝ} (hβ : 0 ≤ β) {a H H1 H2 H3 : ℝ → ℝ}
    (ha : Continuous a) (hapos : ∀ t, 0 < a t)
    (hda : ∀ t, HasDerivAt a (H t * a t) t)
    (hH : ∀ t, HasDerivAt H (H1 t) t) (hH1 : ∀ t, HasDerivAt H1 (H2 t) t)
    (hH2 : ∀ t, HasDerivAt H2 (H3 t) t)
    (hN : ∀ t, 0 ≤ -2 * H1 t + 4 * β * H t ^ 2 * H1 t
      + α * (12 * H1 t ^ 2 + 6 * H t * H2 t + 2 * H3 t))
    (hF : ∀ t, 0 < 1 - 2 * β * H t ^ 2 - 2 * α * (H1 t + 2 * H t ^ 2))
    (hsurj : ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) : ∀ t, H t = 0 := by
  set f : ℝ → ℝ := fun t => 1 - 2 * α * (H1 t + 2 * H t ^ 2) with hf
  set fd : ℝ → ℝ := fun t => -2 * α * (H2 t + 4 * (H t * H1 t)) with hfd
  set W : ℝ → ℝ := fun t => fd t + 2 * H t * f t - 4 * β / 3 * H t ^ 3 with hW
  set N : ℝ → ℝ := fun t => -2 * H1 t + 4 * β * H t ^ 2 * H1 t
      + α * (12 * H1 t ^ 2 + 6 * H t * H2 t + 2 * H3 t) with hNdef
  have hμ : ∀ t, 0 ≤ 4 * β / 3 * H t ^ 2 := fun t => by positivity
  have hfpos : ∀ t, 0 < f t := fun t => by
    have h1 := hF t
    have h2 : 0 ≤ 2 * β * H t ^ 2 := by positivity
    simp only [hf]; linarith
  have hμf : ∀ t, 3 * (4 * β / 3 * H t ^ 2) < 2 * f t := fun t => by
    have h1 := hF t
    simp only [hf]; linarith
  have dfd : ∀ t, HasDerivAt f (fd t) t := fun t => by
    have := (((hH1 t).add (((hH t).pow 2).const_mul 2)).const_mul (2 * α)).const_sub 1
    refine this.congr_deriv ?_
    simp only [hfd]; ring
  have dfdd : ∀ t, HasDerivAt fd (-2 * α * (H3 t + 4 * H1 t ^ 2 + 4 * H t * H2 t)) t := fun t =>
    (((hH2 t).add (((hH t).mul (hH1 t)).const_mul 4)).const_mul (-2 * α)).congr_deriv (by ring)
  have dW : ∀ t, HasDerivAt W (-(N t) + 3 * H t * fd t) t := fun t =>
    (((dfdd t).add (((hH t).const_mul 2).mul (dfd t))).sub
      (((hH t).pow 3).const_mul (4 * β / 3))).congr_deriv (by simp only [hNdef, hf, hfd]; ring)
  set w : ℝ → ℝ := fun t => W t / (a t * f t) with hwdef
  have haf : ∀ t, a t * f t ≠ 0 := fun t => (mul_pos (hapos t) (hfpos t)).ne'
  have dw : ∀ t, HasDerivAt w
      (((-(N t) + 3 * H t * fd t) * (a t * f t) - W t * (H t * a t * f t + a t * fd t))
        / (a t * f t) ^ 2) t := fun t => (dW t).div ((hda t).mul (dfd t)) (haf t)
  have key : ∀ t, ((-(N t) + 3 * H t * fd t) * (a t * f t)
      - W t * (H t * a t * f t + a t * fd t)) / (a t * f t) ^ 2
      ≤ -(11 / 36) * a t * w t ^ 2 := fun t => by
    have hat := hapos t
    have hft := hfpos t
    have hNt : 0 ≤ N t := hN t
    have h1 := hμ t
    have h2 := hμf t
    have e : ((-(N t) + 3 * H t * fd t) * (a t * f t)
        - W t * (H t * a t * f t + a t * fd t)) / (a t * f t) ^ 2
        + 11 / 36 * a t * w t ^ 2
        = -(N t * f t + 25 / 36 * (fd t - (22 * f t + 7 * (4 * β / 3 * H t ^ 2)) * H t / 25) ^ 2
            + 3 / 25 * (f t + 4 * β / 3 * H t ^ 2) * (2 * f t - 3 * (4 * β / 3 * H t ^ 2))
              * H t ^ 2) / (a t * f t ^ 2) := by
      simp only [hwdef, hW]
      field_simp
      ring
    have hnum : 0 ≤ N t * f t
        + 25 / 36 * (fd t - (22 * f t + 7 * (4 * β / 3 * H t ^ 2)) * H t / 25) ^ 2
        + 3 / 25 * (f t + 4 * β / 3 * H t ^ 2) * (2 * f t - 3 * (4 * β / 3 * H t ^ 2))
          * H t ^ 2 := by
      have t1 : 0 ≤ N t * f t := mul_nonneg hNt hft.le
      have t2 : 0 ≤ 3 / 25 * (f t + 4 * β / 3 * H t ^ 2) * (2 * f t - 3 * (4 * β / 3 * H t ^ 2))
          * H t ^ 2 := by
        apply mul_nonneg _ (sq_nonneg _)
        apply mul_nonneg
        · apply mul_nonneg (by norm_num); linarith
        · linarith
      positivity
    have hden : 0 < a t * f t ^ 2 := by positivity
    have : ((-(N t) + 3 * H t * fd t) * (a t * f t)
        - W t * (H t * a t * f t + a t * fd t)) / (a t * f t) ^ 2
        + 11 / 36 * a t * w t ^ 2 ≤ 0 := by
      rw [e]
      exact div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hnum) hden.le
    linarith
  have hw0 := riccati_weight (c := 11 / 36) (by norm_num) dw ha hapos key hsurj
  have hW0 : ∀ t, W t = 0 := fun t => by
    have h := hw0 t
    simp only [hwdef] at h
    rcases div_eq_zero_iff.mp h with h | h
    · exact h
    · exact absurd h (haf t)
  intro t
  have hWd : -(N t) + 3 * H t * fd t = 0 := by
    have e : W = fun _ => 0 := funext hW0
    have h1 : HasDerivAt W 0 t := by rw [e]; exact hasDerivAt_const t 0
    exact (dW t).unique h1
  have hWt := hW0 t
  simp only [hW] at hWt
  have hNt : 0 ≤ N t := hN t
  have h2 := hμf t
  have hft := hfpos t
  have h1 := hμ t
  have hfd' : fd t = -(2 * H t * f t) + 4 * β / 3 * H t ^ 3 := by linarith
  have hsq : N t + 3 * H t ^ 2 * (2 * f t - 4 * β / 3 * H t ^ 2) = 0 := by
    rw [hfd'] at hWd
    linarith [hWd]
  have hpos2 : 0 < 2 * f t - 4 * β / 3 * H t ^ 2 := by linarith
  have hH2 : H t ^ 2 = 0 := by
    by_contra hne
    have hp : 0 < H t ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm hne)
    have := mul_pos (mul_pos (by norm_num : (0:ℝ) < 3) hp) hpos2
    linarith
  exact pow_eq_zero_iff (two_ne_zero) |>.mp hH2

/-- **No bounce for `β ≤ 0` under positive scalar coupling** (ODE kernel).
`f = 1 - 2α(Ḣ + 2H²)`. If `N ≥ 0`, `f > 0` at all times, `H ≥ 0` in the far future and `H ≤ 0` in
the far past, then `H ≡ 0`. The quantity `Y = (ḟ + 2Hf - (4β/3)H³)/a³` is non-increasing, and
`E = f a²` would become negative. -/
theorem no_bounce_kernel {α β : ℝ} (hβ : β ≤ 0) {a H H1 H2 H3 : ℝ → ℝ}
    (hapos : ∀ t, 0 < a t) (hda : ∀ t, HasDerivAt a (H t * a t) t)
    (hH : ∀ t, HasDerivAt H (H1 t) t) (hH1 : ∀ t, HasDerivAt H1 (H2 t) t)
    (hH2 : ∀ t, HasDerivAt H2 (H3 t) t)
    (hN : ∀ t, 0 ≤ -2 * H1 t + 4 * β * H t ^ 2 * H1 t
      + α * (12 * H1 t ^ 2 + 6 * H t * H2 t + 2 * H3 t))
    (hfp : ∀ t, 0 < 1 - 2 * α * (H1 t + 2 * H t ^ 2))
    (hfut : ∃ t₁ : ℝ, ∀ t, t₁ ≤ t → 0 ≤ H t) (hpast : ∃ t₂ : ℝ, ∀ t, t ≤ t₂ → H t ≤ 0) :
    ∀ t, H t = 0 := by
  set f : ℝ → ℝ := fun t => 1 - 2 * α * (H1 t + 2 * H t ^ 2) with hf
  set fd : ℝ → ℝ := fun t => -2 * α * (H2 t + 4 * (H t * H1 t)) with hfd
  set W : ℝ → ℝ := fun t => fd t + 2 * H t * f t - 4 * β / 3 * H t ^ 3 with hW
  set N : ℝ → ℝ := fun t => -2 * H1 t + 4 * β * H t ^ 2 * H1 t
      + α * (12 * H1 t ^ 2 + 6 * H t * H2 t + 2 * H3 t) with hNdef
  have dfd : ∀ t, HasDerivAt f (fd t) t := fun t => by
    have := (((hH1 t).add (((hH t).pow 2).const_mul 2)).const_mul (2 * α)).const_sub 1
    refine this.congr_deriv ?_
    simp only [hfd]; ring
  have dfdd : ∀ t, HasDerivAt fd (-2 * α * (H3 t + 4 * H1 t ^ 2 + 4 * H t * H2 t)) t := fun t =>
    (((hH2 t).add (((hH t).mul (hH1 t)).const_mul 4)).const_mul (-2 * α)).congr_deriv (by ring)
  have dW : ∀ t, HasDerivAt W (-(N t) + 3 * H t * fd t) t := fun t =>
    (((dfdd t).add (((hH t).const_mul 2).mul (dfd t))).sub
      (((hH t).pow 3).const_mul (4 * β / 3))).congr_deriv (by simp only [hNdef, hf, hfd]; ring)
  have ha3 : ∀ t, a t ^ 3 ≠ 0 := fun t => (pow_pos (hapos t) 3).ne'
  set Y : ℝ → ℝ := fun t => W t / a t ^ 3 with hY
  have dY : ∀ t, HasDerivAt Y
      (-(N t + 2 * H t ^ 2 * (3 * f t - 2 * β * H t ^ 2)) / a t ^ 3) t := fun t => by
    have h := (dW t).div ((hda t).pow 3) (ha3 t)
    refine h.congr_deriv ?_
    have hat := (hapos t).ne'
    simp only [hW, Pi.pow_apply]
    push_cast
    field_simp
    ring
  have hdiss : ∀ t, 0 ≤ N t + 2 * H t ^ 2 * (3 * f t - 2 * β * H t ^ 2) := fun t => by
    have h1 : 0 ≤ N t := hN t
    have h2 : 0 < f t := hfp t
    have h3 : 0 ≤ -(2 * β) * H t ^ 2 := mul_nonneg (by linarith) (sq_nonneg _)
    have h4 : 0 ≤ 2 * H t ^ 2 * (3 * f t - 2 * β * H t ^ 2) :=
      mul_nonneg (by positivity) (by linarith)
    linarith
  have hYanti : Antitone Y := antitone_of_deriv_nonpos (fun t => (dY t).differentiableAt)
    (fun t => by
      rw [(dY t).deriv]
      exact div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (hdiss t)) (pow_pos (hapos t) 3).le)
  set E : ℝ → ℝ := fun t => f t * a t ^ 2 with hE
  have dE : ∀ t, HasDerivAt E (a t ^ 5 * Y t + 4 * β / 3 * a t ^ 2 * H t ^ 3) t := fun t => by
    have h := (dfd t).mul ((hda t).pow 2)
    refine h.congr_deriv ?_
    have hat := (hapos t).ne'
    simp only [hY, hW, Pi.pow_apply]
    push_cast
    field_simp
    ring
  have hEpos : ∀ t, 0 < E t := fun t => mul_pos (hfp t) (pow_pos (hapos t) 2)
  have hEcont : Continuous E := continuous_iff_continuousAt.2 fun t => (dE t).continuousAt
  have hacont : Continuous a := continuous_iff_continuousAt.2 fun t => (hda t).continuousAt
  -- Y ≥ 0 everywhere
  have hYnn : ∀ t, 0 ≤ Y t := by
    intro t0
    by_contra hneg
    push_neg at hneg
    obtain ⟨t1, ht1⟩ := hfut
    set T := max t0 t1 with hT
    have haMono : MonotoneOn a (Set.Ici T) := by
      apply monotoneOn_of_deriv_nonneg (convex_Ici T) hacont.continuousOn
      · exact fun t _ => (hda t).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Ici] at ht
        rw [(hda t).deriv]
        exact mul_nonneg (ht1 t (le_trans (le_max_right _ _) ht.le)) (hapos t).le
    have hbound : ∀ t ∈ interior (Set.Ici T), deriv E t ≤ a T ^ 5 * Y t0 := by
      intro t ht
      rw [interior_Ici] at ht
      rw [(dE t).deriv]
      have hH0 : 0 ≤ H t := ht1 t (le_trans (le_max_right _ _) ht.le)
      have hY1 : Y t ≤ Y t0 := hYanti (le_trans (le_max_left _ _) ht.le)
      have ha5 : a T ^ 5 ≤ a t ^ 5 :=
        pow_le_pow_left₀ (hapos T).le (haMono (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr ht.le) ht.le) 5
      have k1 : a t ^ 5 * Y t ≤ a t ^ 5 * Y t0 :=
        mul_le_mul_of_nonneg_left hY1 (pow_pos (hapos t) 5).le
      have k2 : a t ^ 5 * Y t0 ≤ a T ^ 5 * Y t0 := mul_le_mul_of_nonpos_right ha5 hneg.le
      have k3 : 4 * β / 3 * a t ^ 2 * H t ^ 3 ≤ 0 := by
        have : 0 ≤ a t ^ 2 * H t ^ 3 := mul_nonneg (sq_nonneg _) (pow_nonneg hH0 3)
        have e : 4 * β / 3 * a t ^ 2 * H t ^ 3 = (4 * β / 3) * (a t ^ 2 * H t ^ 3) := by ring
        rw [e]
        exact mul_nonpos_of_nonpos_of_nonneg (by linarith) this
      linarith
    have hκ : a T ^ 5 * Y t0 < 0 := mul_neg_of_pos_of_neg (pow_pos (hapos T) 5) hneg
    have hmv := (convex_Ici T).image_sub_le_mul_sub_of_deriv_le hEcont.continuousOn
      (fun t _ => (dE t).differentiableAt.differentiableWithinAt) hbound
      T (Set.mem_Ici.mpr le_rfl) (T + E T / (-(a T ^ 5 * Y t0)) + 1)
      (Set.mem_Ici.mpr (by
        have : 0 ≤ E T / (-(a T ^ 5 * Y t0)) := div_nonneg (hEpos T).le (by linarith)
        linarith))
      (by
        have : 0 ≤ E T / (-(a T ^ 5 * Y t0)) := div_nonneg (hEpos T).le (by linarith)
        linarith)
    have hpos1 := hEpos (T + E T / (-(a T ^ 5 * Y t0)) + 1)
    have e : a T ^ 5 * Y t0 * (T + E T / (-(a T ^ 5 * Y t0)) + 1 - T)
        = -(E T) + a T ^ 5 * Y t0 := by
      have hne : -(a T ^ 5 * Y t0) ≠ 0 := neg_ne_zero.mpr hκ.ne
      linear_combination (-1 : ℝ) * (div_mul_cancel₀ (E T) hne)
    rw [e] at hmv
    linarith
  -- Y ≤ 0 everywhere
  have hYnp : ∀ t, Y t ≤ 0 := by
    intro t0
    by_contra hpos0
    push_neg at hpos0
    obtain ⟨t2, ht2⟩ := hpast
    set T := min t0 t2 with hT
    have haAnti : AntitoneOn a (Set.Iic T) := by
      apply antitoneOn_of_deriv_nonpos (convex_Iic T) hacont.continuousOn
      · exact fun t _ => (hda t).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Iic] at ht
        rw [(hda t).deriv]
        exact mul_nonpos_of_nonpos_of_nonneg (ht2 t (le_trans ht.le (min_le_right _ _)))
          (hapos t).le
    have hbound : ∀ t ∈ interior (Set.Iic T), a T ^ 5 * Y t0 ≤ deriv E t := by
      intro t ht
      rw [interior_Iic] at ht
      rw [(dE t).deriv]
      have hH0 : H t ≤ 0 := ht2 t (le_trans ht.le (min_le_right _ _))
      have hY1 : Y t0 ≤ Y t := hYanti (le_trans ht.le (min_le_left _ _))
      have ha5 : a T ^ 5 ≤ a t ^ 5 :=
        pow_le_pow_left₀ (hapos T).le (haAnti (Set.mem_Iic.mpr ht.le) (Set.mem_Iic.mpr le_rfl) ht.le) 5
      have k1 : a t ^ 5 * Y t0 ≤ a t ^ 5 * Y t :=
        mul_le_mul_of_nonneg_left hY1 (pow_pos (hapos t) 5).le
      have k2 : a T ^ 5 * Y t0 ≤ a t ^ 5 * Y t0 := mul_le_mul_of_nonneg_right ha5 hpos0.le
      have k3 : 0 ≤ 4 * β / 3 * a t ^ 2 * H t ^ 3 := by
        have h3 : H t ^ 3 ≤ 0 := by
          have : H t ^ 3 = H t * H t ^ 2 := by ring
          rw [this]
          exact mul_nonpos_of_nonpos_of_nonneg hH0 (sq_nonneg _)
        have : a t ^ 2 * H t ^ 3 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) h3
        have e : 4 * β / 3 * a t ^ 2 * H t ^ 3 = (4 * β / 3) * (a t ^ 2 * H t ^ 3) := by ring
        rw [e]
        exact mul_nonneg_of_nonpos_of_nonpos (by linarith) this
      linarith
    have hκ : 0 < a T ^ 5 * Y t0 := mul_pos (pow_pos (hapos T) 5) hpos0
    have hmv := (convex_Iic T).mul_sub_le_image_sub_of_le_deriv hEcont.continuousOn
      (fun t _ => (dE t).differentiableAt.differentiableWithinAt) hbound
      (T - E T / (a T ^ 5 * Y t0) - 1)
      (Set.mem_Iic.mpr (by
        have : 0 ≤ E T / (a T ^ 5 * Y t0) := div_nonneg (hEpos T).le hκ.le
        linarith))
      T (Set.mem_Iic.mpr le_rfl)
      (by
        have : 0 ≤ E T / (a T ^ 5 * Y t0) := div_nonneg (hEpos T).le hκ.le
        linarith)
    have hpos1 := hEpos (T - E T / (a T ^ 5 * Y t0) - 1)
    have e : a T ^ 5 * Y t0 * (T - (T - E T / (a T ^ 5 * Y t0) - 1))
        = E T + a T ^ 5 * Y t0 := by
      have hne : a T ^ 5 * Y t0 ≠ 0 := hκ.ne'
      linear_combination (1 : ℝ) * (div_mul_cancel₀ (E T) hne)
    rw [e] at hmv
    linarith
  intro t
  have hY0 : ∀ s, Y s = 0 := fun s => le_antisymm (hYnp s) (hYnn s)
  have hd0 : -(N t + 2 * H t ^ 2 * (3 * f t - 2 * β * H t ^ 2)) / a t ^ 3 = 0 := by
    have e : Y = fun _ => 0 := funext hY0
    have h1 : HasDerivAt Y 0 t := by rw [e]; exact hasDerivAt_const t 0
    exact (dY t).unique h1
  have hnum : N t + 2 * H t ^ 2 * (3 * f t - 2 * β * H t ^ 2) = 0 := by
    rcases div_eq_zero_iff.mp hd0 with h | h
    · linarith
    · exact absurd h (ha3 t)
  have h1 : 0 ≤ N t := hN t
  have h2 : 0 < f t := hfp t
  have h3 : 0 ≤ -(2 * β) * H t ^ 2 := mul_nonneg (by linarith) (sq_nonneg _)
  have hpos2 : 0 < 3 * f t - 2 * β * H t ^ 2 := by linarith
  have hH2 : H t ^ 2 = 0 := by
    by_contra hne
    have hp : 0 < H t ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm hne)
    have := mul_pos (mul_pos (by norm_num : (0:ℝ) < 2) hp) hpos2
    linarith
  exact pow_eq_zero_iff (two_ne_zero) |>.mp hH2

/-! ### Bridge 1: algebra of the null-null component of `Ein - TQ` -/

lemma spacetime_det {g : Metric} (hg : IsSpacetime g) (x : Pt) : IsUnit (g x).det := by
  obtain ⟨P, hP⟩ := hg.lorentz x
  have h := congrArg Matrix.det hP
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose, Matrix.det_diagonal] at h
  refine isUnit_iff_ne_zero.mpr fun h0 => ?_
  rw [h0] at h
  simp [Fin.prod_univ_four] at h

lemma spacetime_symm {g : Metric} (hg : IsSpacetime g) (x : Pt) (i j : Fin 4) :
    g x i j = g x j i := by
  obtain ⟨P, hP⟩ := hg.lorentz x
  have hdet := congrArg Matrix.det hP
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose, Matrix.det_diagonal] at hdet
  have hPu : IsUnit P.det := by
    refine isUnit_iff_ne_zero.mpr fun h0 => ?_
    rw [h0] at hdet
    simp [Fin.prod_univ_four] at hdet
  have hPtu : IsUnit P.transpose.det := by rw [Matrix.det_transpose]; exact hPu
  have hT : P.transpose * ((g x).transpose * P) = P.transpose * (g x * P) := by
    have h1 := congrArg Matrix.transpose hP
    rw [Matrix.transpose_mul, Matrix.transpose_mul, Matrix.transpose_transpose,
      Matrix.diagonal_transpose] at h1
    rw [h1, ← Matrix.mul_assoc, hP]
  have e1 : (g x).transpose * P = g x * P := by
    have h2 := congrArg (fun M => P.transpose⁻¹ * M) hT
    simpa only [Matrix.nonsing_inv_mul_cancel_left _ _ hPtu] using h2
  have e2 : (g x).transpose = g x := by
    have h3 := congrArg (fun M => M * P⁻¹) e1
    simpa only [Matrix.mul_nonsing_inv_cancel_right _ _ hPu] using h3
  have h4 := congrFun (congrFun e2 j) i
  simpa only [Matrix.transpose_apply] using h4

lemma sum2_lin4 (A B C D : Fin 4 → Fin 4 → ℝ) (a b c d : ℝ) :
    ∑ i, ∑ j, (a * A i j + b * B i j + c * C i j + d * D i j)
      = a * ∑ i, ∑ j, A i j + b * ∑ i, ∑ j, B i j + c * ∑ i, ∑ j, C i j
        + d * ∑ i, ∑ j, D i j := by
  simp only [Finset.sum_add_distrib, Finset.mul_sum]

lemma sum2_lin2 (A B : Fin 4 → Fin 4 → ℝ) (a b : ℝ) :
    ∑ i, ∑ j, (a * A i j + b * B i j) = a * ∑ i, ∑ j, A i j + b * ∑ i, ∑ j, B i j := by
  simp only [Finset.sum_add_distrib, Finset.mul_sum]

/-- Null-null component of `Ein - TQ` for an arbitrary metric: no derivative of the curvature
other than the Hessian of `R` survives on the null cone. -/
lemma nullnull_general (α β : ℝ) (g : Metric) (x : Pt) (v : Fin 4 → ℝ)
    (hnull : ∑ i, ∑ j, g x i j * v i * v j = 0) :
    ∑ i, ∑ j, (Ein g x i j - TQ α β g x i j) * v i * v j
      = (1 - α / 3 * scal g x - 2 / 3 * β * scal g x) * ∑ i, ∑ j, Ric g x i j * v i * v j
        + β * ∑ i, ∑ j, (∑ c, ∑ e, (g x)⁻¹ c e * Ric g x i c * Ric g x e j) * v i * v j
        + α / 3 * ∑ i, ∑ j, hess g (scal g) x i j * v i * v j := by
  have key : ∀ i j, (Ein g x i j - TQ α β g x i j) * v i * v j
      = (1 - α / 3 * scal g x - 2 / 3 * β * scal g x) * (Ric g x i j * v i * v j)
        + β * ((∑ c, ∑ e, (g x)⁻¹ c e * Ric g x i c * Ric g x e j) * v i * v j)
        + α / 3 * (hess g (scal g) x i j * v i * v j)
        + (-(scal g x) / 2 + α / 6 * (-2 * box g (scal g) x + scal g x ^ 2 / 2)
            + β * (-(1 / 2) * (∑ c, ∑ d, ∑ e, ∑ f,
                (g x)⁻¹ c e * (g x)⁻¹ d f * Ric g x c d * Ric g x e f) + 1 / 4 * scal g x ^ 2))
          * (g x i j * v i * v j) := by
    intro i j
    simp only [Ein, TQ, H1, H3]
    ring
  rw [Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => key i j))]
  rw [sum2_lin4, hnull]
  ring

/-- Where the Schouten tensor is `lam g + c w ⊗ w`, the quadratic Ricci term is proportional to
`R_kk` on the null cone. -/
lemma ricSq_deg {g : Metric} (hg : IsSpacetime g) {x : Pt} {lam c : ℝ} {w : Fin 4 → ℝ}
    (hdeg : SchDeg g x lam c w) (v : Fin 4 → ℝ)
    (hnull : ∑ i, ∑ j, g x i j * v i * v j = 0) :
    ∑ i, ∑ j, (∑ c', ∑ e, (g x)⁻¹ c' e * Ric g x i c' * Ric g x e j) * v i * v j
      = (2 / 3 * scal g x - 4 * lam) * ∑ i, ∑ j, Ric g x i j * v i * v j := by
  have hR : ∀ i j, Ric g x i j
      = (2 * lam + scal g x / 6) * g x i j + 2 * c * (w i * w j) := fun i j => by
    have h := hdeg i j
    simp only [Sch] at h
    linarith
  have hdet := spacetime_det hg x
  have e1 : g x * (g x)⁻¹ = 1 := Matrix.mul_nonsing_inv (g x) hdet
  have e2 : (g x)⁻¹ * g x = 1 := Matrix.nonsing_inv_mul (g x) hdet
  have HL : ∀ (T : Matrix (Fin 4) (Fin 4) ℝ) (i j : Fin 4),
      ∑ e, (∑ c', g x i c' * (g x)⁻¹ c' e) * T e j = T i j := fun T i j => by
    have h := congrFun (congrFun (show g x * (g x)⁻¹ * T = T by rw [e1, Matrix.one_mul]) i) j
    simpa only [Matrix.mul_apply] using h
  have HR : ∀ (T : Matrix (Fin 4) (Fin 4) ℝ) (i j : Fin 4),
      ∑ c', T i c' * (∑ e, (g x)⁻¹ c' e * g x e j) = T i j := fun T i j => by
    have h := congrFun (congrFun (show T * ((g x)⁻¹ * g x) = T by rw [e2, Matrix.mul_one]) i) j
    simpa only [Matrix.mul_apply] using h
  have hRR : ∀ i j, (∑ c', ∑ e, (g x)⁻¹ c' e * Ric g x i c' * Ric g x e j)
      = (2 * lam + scal g x / 6) ^ 2 * g x i j
        + (2 * (2 * lam + scal g x / 6) * (2 * c)
            + (2 * c) ^ 2 * ∑ c', ∑ e, (g x)⁻¹ c' e * w c' * w e) * (w i * w j) := fun i j => by
    have r : (∑ c', ∑ e, (g x)⁻¹ c' e * Ric g x i c' * Ric g x e j)
        = (2 * lam + scal g x / 6) ^ 2 * ∑ e, (∑ c', g x i c' * (g x)⁻¹ c' e) * g x e j
          + (2 * lam + scal g x / 6) * (2 * c) * ∑ e, (∑ c', g x i c' * (g x)⁻¹ c' e)
              * (Matrix.of (fun a b => w a * w b) : Matrix (Fin 4) (Fin 4) ℝ) e j
          + (2 * lam + scal g x / 6) * (2 * c)
              * ∑ c', (Matrix.of (fun a b => w a * w b) : Matrix (Fin 4) (Fin 4) ℝ) i c'
                * (∑ e, (g x)⁻¹ c' e * g x e j)
          + (2 * c) ^ 2 * (w i * w j) * ∑ c', ∑ e, (g x)⁻¹ c' e * w c' * w e := by
      simp only [hR, Fin.sum_univ_four, Matrix.of_apply]
      ring
    rw [r, HL (g x) i j, HL, HR]
    simp only [Matrix.of_apply]
    ring
  have htr : ∑ i, ∑ j, (g x)⁻¹ i j * g x i j = 4 := by
    have h := congrArg Matrix.trace e2
    rw [Matrix.trace_one] at h
    simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Fintype.card_fin] at h
    calc ∑ i, ∑ j, (g x)⁻¹ i j * g x i j = ∑ i, ∑ j, (g x)⁻¹ i j * g x j i :=
          Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => by
            rw [spacetime_symm hg x i j]))
      _ = 4 := by rw [h]; norm_num
  have hscal : scal g x = 4 * (2 * lam + scal g x / 6)
      + 2 * c * ∑ c', ∑ e, (g x)⁻¹ c' e * w c' * w e := by
    have h0 : scal g x = ∑ i, ∑ j, (g x)⁻¹ i j * Ric g x i j := rfl
    have h1 : ∀ i j, (g x)⁻¹ i j * Ric g x i j
        = (2 * lam + scal g x / 6) * ((g x)⁻¹ i j * g x i j)
          + 2 * c * ((g x)⁻¹ i j * w i * w j) := fun i j => by rw [hR i j]; ring
    have h2 : ∑ i, ∑ j, (g x)⁻¹ i j * Ric g x i j
        = (2 * lam + scal g x / 6) * 4 + 2 * c * ∑ c', ∑ e, (g x)⁻¹ c' e * w c' * w e := by
      rw [Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => h1 i j)),
        sum2_lin2, htr]
    linarith
  have hQ2 : ∑ i, ∑ j, Ric g x i j * v i * v j
      = 2 * c * ∑ i, ∑ j, w i * w j * (v i * v j) := by
    have h1 : ∀ i j, Ric g x i j * v i * v j
        = (2 * lam + scal g x / 6) * (g x i j * v i * v j)
          + 2 * c * (w i * w j * (v i * v j)) := fun i j => by rw [hR i j]; ring
    rw [Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => h1 i j)),
      sum2_lin2, hnull]
    ring
  have hQ1 : ∑ i, ∑ j, (∑ c', ∑ e, (g x)⁻¹ c' e * Ric g x i c' * Ric g x e j) * v i * v j
      = (2 * (2 * lam + scal g x / 6) * (2 * c)
            + (2 * c) ^ 2 * ∑ c', ∑ e, (g x)⁻¹ c' e * w c' * w e)
          * ∑ i, ∑ j, w i * w j * (v i * v j) := by
    have h1 : ∀ i j, (∑ c', ∑ e, (g x)⁻¹ c' e * Ric g x i c' * Ric g x e j) * v i * v j
        = (2 * lam + scal g x / 6) ^ 2 * (g x i j * v i * v j)
          + (2 * (2 * lam + scal g x / 6) * (2 * c)
            + (2 * c) ^ 2 * ∑ c', ∑ e, (g x)⁻¹ c' e * w c' * w e)
            * (w i * w j * (v i * v j)) := fun i j => by rw [hRR i j]; ring
    rw [Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => h1 i j)),
      sum2_lin2, hnull]
    ring
  rw [hQ1, hQ2]
  linear_combination (-(2 * c * ∑ i, ∑ j, w i * w j * (v i * v j))) * hscal

/-- Clause (1). -/
lemma nullnull_deg (α β : ℝ) {g : Metric} (hg : IsSpacetime g) {x : Pt} {lam c : ℝ}
    {w : Fin 4 → ℝ} (hdeg : SchDeg g x lam c w) (v : Fin 4 → ℝ)
    (hnull : ∑ i, ∑ j, g x i j * v i * v j = 0) :
    ∑ i, ∑ j, (Ein g x i j - TQ α β g x i j) * v i * v j =
      (1 - α / 3 * scal g x - 4 * β * lam) * ∑ i, ∑ j, Ric g x i j * v i * v j
        + α / 3 * ∑ i, ∑ j, hess g (scal g) x i j * v i * v j := by
  rw [nullnull_general α β g x v hnull, ricSq_deg hg hdeg v hnull]
  ring

/-! ### Bridge 2: flat FRW -/

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

/-- Schouten tensor of flat FRW: `P = (H²/2) g - Ḣ dt ⊗ dt`. -/
lemma sch_frw (y : Pt) : SchDeg (frw a) y (hub a (y 0) ^ 2 / 2) (-(deriv (hub a) (y 0)))
    ![1, 0, 0, 0] := by
  intro i j
  simp only [Sch, ric_frw ha hpos, scal_frw ha hpos, frw_apply, lift, scalF]
  fin_cases i <;> fin_cases j <;> simp [RicF, gF] <;> ring

lemma sch_frw_diag (y : Pt) (i j : Fin 4) :
    Sch (frw a) y i j = if i = j then
      (if i = 0 then -(deriv (hub a) (y 0)) - hub a (y 0) ^ 2 / 2
       else hub a (y 0) ^ 2 / 2 * a (y 0) ^ 2)
    else 0 := by
  simp only [Sch, ric_frw ha hpos, scal_frw ha hpos, frw_apply, lift, scalF]
  fin_cases i <;> fin_cases j <;> simp [RicF, gF] <;> ring

/-- Clause (2). -/
lemma A_F_frw_iff (α β : ℝ) (S : Stress) :
    A_F α β (frw a) S ↔ ∀ t, 0 < Feff α β a t := by
  constructor
  · intro h t
    obtain ⟨lam, c, w, hdeg, hF⟩ := h (fun _ => t)
    have hat : a t ≠ 0 := (hpos t).ne'
    have h11 : hub a t ^ 2 / 2 * a t ^ 2 = lam * a t ^ 2 + c * w 1 * w 1 := by
      have h := hdeg 1 1
      rw [sch_frw_diag ha hpos, frw_apply] at h
      simpa [gF] using h
    have h22 : hub a t ^ 2 / 2 * a t ^ 2 = lam * a t ^ 2 + c * w 2 * w 2 := by
      have h := hdeg 2 2
      rw [sch_frw_diag ha hpos, frw_apply] at h
      simpa [gF] using h
    have h12 : c * w 1 * w 2 = 0 := by
      have h := hdeg 1 2
      rw [sch_frw_diag ha hpos, frw_apply] at h
      have h' : (0 : ℝ) = lam * 0 + c * w 1 * w 2 := by simpa [gF] using h
      linarith
    have hlam : lam = hub a t ^ 2 / 2 := by
      have hp : (c * w 1 * w 1) * (c * w 2 * w 2) = 0 := by
        have e : (c * w 1 * w 1) * (c * w 2 * w 2) = (c * w 1 * w 2) ^ 2 := by ring
        rw [e, h12]; ring
      have ha2 : a t ^ 2 ≠ 0 := pow_ne_zero 2 hat
      rcases mul_eq_zero.mp hp with h | h
      · have h0 : (lam - hub a t ^ 2 / 2) * a t ^ 2 = 0 := by
          linear_combination (-1 : ℝ) * h11 - h
        have := (mul_eq_zero.mp h0).resolve_right ha2
        linarith
      · have h0 : (lam - hub a t ^ 2 / 2) * a t ^ 2 = 0 := by
          linear_combination (-1 : ℝ) * h22 - h
        have := (mul_eq_zero.mp h0).resolve_right ha2
        linarith
    have hs : scal (frw a) (fun _ => t) = 6 * (deriv (hub a) t + 2 * hub a t ^ 2) := by
      rw [scal_frw ha hpos]; rfl
    rw [hs, hlam] at hF
    simp only [Feff]
    linarith
  · intro h x
    refine ⟨hub a (x 0) ^ 2 / 2, -(deriv (hub a) (x 0)), ![1, 0, 0, 0], sch_frw ha hpos x, ?_⟩
    have h1 := h (x 0)
    have hs : scal (frw a) x = 6 * (deriv (hub a) (x 0) + 2 * hub a (x 0) ^ 2) := by
      rw [scal_frw ha hpos]; rfl
    rw [hs]
    simp only [Feff] at h1
    linarith

lemma frw_surj {Γ : ℝ → Pt} (hgeo : IsCompleteGeodesic (frw a) Γ) (hnull : IsNull (frw a) Γ) :
    ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M := by
  obtain ⟨⟨q0, c, hq0, hLτ⟩, -⟩ := frw_null_geodesic ha hpos hgeo hnull
  intro M
  refine ⟨Γ ((M - c) / q0) 0, ?_⟩
  rw [hLτ]
  field_simp
  ring

lemma frw_static_of_AF {α β : ℝ} (hβ : 0 ≤ β) {S : Stress} (hS : S ∈ T_anom α β (frw a))
    (hE : FieldEq (frw a) S) (hF : ∀ t, 0 < Feff α β a t)
    (hsurj : ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) : ∀ t, hub a t = 0 :=
  feff_rigidity_kernel hβ ha.continuous hpos (hasDerivAt_a ha hpos) (hasDerivAt_hub ha hpos)
    (hasDerivAt_hub1 ha hpos) (hasDerivAt_hub2 ha hpos)
    (fun t => Nfun_nonneg_of_mem ha hpos hS hE t) hF hsurj

lemma deriv_zero_of_hub_zero (h : ∀ t, hub a t = 0) : ∀ t, deriv a t = 0 := fun t => by
  rw [(hasDerivAt_a ha hpos t).deriv, h t, zero_mul]

end

/-- Clause (3). -/
lemma clause3 (α β : ℝ) (hβ : 0 ≤ β) :
    MC (T_anom α β) (fun g S => A_frw g S ∧ A_F α β g S) := by
  rintro g S Γ hg hS hE ⟨⟨a, ha, hpos, rfl⟩, hAF⟩ hgeo hnull hach hint
  have hF := (A_F_frw_iff ha hpos α β S).mp hAF
  obtain ⟨-, hal⟩ := frw_null_geodesic ha hpos hgeo hnull
  have hH := frw_static_of_AF ha hpos hβ hS hE hF (frw_surj ha hpos hgeo hnull)
  have hSE : S = Ein (frw a) := by
    funext x i j
    exact (hE x i j).symm
  have hd : ∀ t, deriv (hub a) t = 0 := fun t => by
    have e : hub a = fun _ => 0 := funext hH
    rw [e]; simp
  unfold anec
  refine integral_nonneg fun l => ?_
  rw [hSE, hal l, hd]
  simp

/-- Clause (4). -/
lemma clause4 (α β : ℝ) (a : ℝ → ℝ) (S : Stress) (Γ : ℝ → Pt) (hβ : 0 ≤ β)
    (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t) (hS : S ∈ T_anom α β (frw a))
    (hE : FieldEq (frw a) S) (hAF : A_F α β (frw a) S) (hgeo : IsCompleteGeodesic (frw a) Γ)
    (hnull : IsNull (frw a) Γ) : ∀ t, deriv a t = 0 :=
  deriv_zero_of_hub_zero ha hpos (frw_static_of_AF ha hpos hβ hS hE
    ((A_F_frw_iff ha hpos α β S).mp hAF) (frw_surj ha hpos hgeo hnull))

/-- Clause (5). -/
lemma clause5 (β : ℝ) : MC (T_anom 0 β) (A_F 0 β) := by
  rintro g S Γ hg hS hE hAF hgeo hnull hach hint
  obtain ⟨-, -, Scl, ⟨-, hnec⟩, hdec⟩ := hS
  unfold anec
  refine integral_nonneg fun l => ?_
  obtain ⟨lam, c, w, hdeg, hF⟩ := hAF (Γ l)
  have hn := (hnull l).2
  have h1 := nullnull_deg 0 β hg hdeg (vel Γ l) hn
  have h2 := hnec (Γ l) (vel Γ l) hn
  have hScl : ∀ i j, Scl (Γ l) i j * vel Γ l i * vel Γ l j
      = (Ein g (Γ l) i j - TQ 0 β g (Γ l) i j) * vel Γ l i * vel Γ l j := fun i j => by
    have e1 := hdec (Γ l) i j
    have e2 := hE (Γ l) i j
    have e3 : Scl (Γ l) i j = Ein g (Γ l) i j - TQ 0 β g (Γ l) i j := by linarith
    rw [e3]
  rw [Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => hScl i j)), h1] at h2
  have hF' : 0 < 1 - 4 * β * lam := by
    have e : (1 : ℝ) - 0 / 3 * scal g (Γ l) - 4 * β * lam = 1 - 4 * β * lam := by ring
    rw [e] at hF; exact hF
  have hRic : 0 ≤ ∑ i, ∑ j, Ric g (Γ l) i j * vel Γ l i * vel Γ l j := by
    by_contra hneg
    push_neg at hneg
    have := mul_neg_of_pos_of_neg hF' hneg
    have e : (1 - 0 / 3 * scal g (Γ l) - 4 * β * lam)
        * ∑ i, ∑ j, Ric g (Γ l) i j * vel Γ l i * vel Γ l j
        + 0 / 3 * ∑ i, ∑ j, hess g (scal g) (Γ l) i j * vel Γ l i * vel Γ l j
        = (1 - 4 * β * lam) * ∑ i, ∑ j, Ric g (Γ l) i j * vel Γ l i * vel Γ l j := by ring
    rw [e] at h2
    linarith
  have hS' : along S Γ l = ∑ i, ∑ j, Ric g (Γ l) i j * vel Γ l i * vel Γ l j := by
    unfold along
    have e : ∀ i j, S (Γ l) i j * vel Γ l i * vel Γ l j
        = 1 * (Ric g (Γ l) i j * vel Γ l i * vel Γ l j)
          + (-(scal g (Γ l)) / 2) * (g (Γ l) i j * vel Γ l i * vel Γ l j) := fun i j => by
      rw [← hE (Γ l) i j]
      simp only [Ein]
      ring
    rw [Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => e i j)), sum2_lin2, hn]
    ring
  rw [hS']
  exact hRic

/-- Clause (6). -/
lemma clause6 (α : ℝ) (S : Stress) (hα : 0 < α) : ¬ A_F α (2 * α) (frw (aC α)) S := by
  have ha : ContDiff ℝ ∞ (aC α) := contDiff_cosh_mul (hC α)
  have hpos : ∀ t, 0 < aC α t := fun t => Real.cosh_pos _
  rw [A_F_frw_iff ha hpos]
  intro h
  have h0 := h 0
  have e1 : hub (aC α) 0 = 0 := by
    have := congrFun (hub_cosh (hC α)) 0
    have e : hub (aC α) 0 = hub (fun t => Real.cosh (hC α * t)) 0 := rfl
    rw [e, this]; simp [Th]
  have e2 : deriv (hub (aC α)) 0 = hC α ^ 2 := by
    have := congrFun (deriv_hub_cosh (hC α)) 0
    have e : deriv (hub (aC α)) 0 = deriv (hub (fun t => Real.cosh (hC α * t))) 0 := rfl
    rw [e, this]; simp [Th]
  have hh : α * hC α ^ 2 = 1 / 2 := by
    unfold hC
    rw [div_pow, Real.sq_sqrt (by positivity)]
    field_simp
  simp only [Feff, e1, e2] at h0
  nlinarith

/-- Clause (7). -/
lemma clause7 (α β : ℝ) (S : Stress) :
    A_frw (frw (fun _ => 1)) S ∧ A_F α β (frw (fun _ => 1)) S := by
  have ha : ContDiff ℝ ∞ (fun _ : ℝ => (1 : ℝ)) := contDiff_const
  have hpos : ∀ t : ℝ, 0 < (fun _ : ℝ => (1 : ℝ)) t := fun _ => one_pos
  refine ⟨⟨fun _ => 1, ha, hpos, rfl⟩, (A_F_frw_iff ha hpos α β S).mpr fun t => ?_⟩
  have e1 : hub (fun _ : ℝ => (1 : ℝ)) = fun _ => 0 := by
    funext s; simp [hub]
  simp [Feff, e1]

/-- Clause (8). -/
lemma clause8 (α β : ℝ) (a : ℝ → ℝ) (S : Stress) (hβ : β ≤ 0) (ha : ContDiff ℝ ∞ a)
    (hpos : ∀ t, 0 < a t) (hS : S ∈ T_anom α β (frw a)) (hE : FieldEq (frw a) S)
    (hf : ∀ t, 0 < Feff α 0 a t) (hfut : ∃ t₁ : ℝ, ∀ t, t₁ ≤ t → 0 ≤ deriv a t)
    (hpast : ∃ t₂ : ℝ, ∀ t, t ≤ t₂ → deriv a t ≤ 0) : ∀ t, deriv a t = 0 := by
  apply deriv_zero_of_hub_zero ha hpos
  refine no_bounce_kernel hβ hpos (hasDerivAt_a ha hpos) (hasDerivAt_hub ha hpos)
    (hasDerivAt_hub1 ha hpos) (hasDerivAt_hub2 ha hpos)
    (fun t => Nfun_nonneg_of_mem ha hpos hS hE t) (fun t => ?_) ?_ ?_
  · have h := hf t
    simp only [Feff] at h
    linarith
  · obtain ⟨t₁, h⟩ := hfut
    exact ⟨t₁, fun t ht => div_nonneg (h t ht) (hpos t).le⟩
  · obtain ⟨t₂, h⟩ := hpast
    exact ⟨t₂, fun t ht => div_nonpos_of_nonpos_of_nonneg (h t ht) (hpos t).le⟩

/-- **Rung M4+ of the Master Conjecture: positive effective gravitational coupling.**
(1) Meaning of `F`: where the Schouten tensor is `lam g + c w ⊗ w`, the null-null component of
`G_ab - T^Q_ab[α, β]` is `F · R_kk + (α/3) k^a k^b ∇_a ∇_b R` with `F = 1 - (α/3)R - 4β lam`.
(2) On a flat FRW metric, `A_F[α, β]` holds iff `F_eff = 1 - 2βH² - 2α(Ḣ + 2H²) > 0` at all times.
(3) For every `α` and every `β ≥ 0`: `MC[T_anom α β, A_frw ∧ A_F[α, β]]` is true.
(4) Rigidity behind (3): for `β ≥ 0`, a flat FRW metric that carries a member of `T_anom α β`
solving the Einstein equation, satisfies `A_F[α, β]` and has a complete null geodesic is static
(`ȧ ≡ 0`: Minkowski space).
(5) For `α = 0` and every `β`: `MC[T_anom 0 β, A_F[0, β]]` is true (all metrics of the chart).
(6) `A_F[α, 2α]` rejects the cosh bounce of rung M2 for every `α > 0`.
(7) `A_frw` and `A_F[α, β]` admit Minkowski space.
(8) For `β ≤ 0`: a flat FRW metric carrying a member of `T_anom α β` that solves the Einstein
equation and has `f = 1 - (α/3)R > 0` at all times cannot contract in the far past and expand in
the far future unless it is static. -/
theorem effective_coupling_rung :
    -- (1) F is the coefficient of R_kk in the null-null field equation
    (∀ (α β : ℝ) (g : Metric) (x : Pt) (lam c : ℝ) (w v : Fin 4 → ℝ), IsSpacetime g →
      SchDeg g x lam c w → ∑ i, ∑ j, g x i j * v i * v j = 0 →
      ∑ i, ∑ j, (Ein g x i j - TQ α β g x i j) * v i * v j =
        (1 - α / 3 * scal g x - 4 * β * lam) * ∑ i, ∑ j, Ric g x i j * v i * v j
          + α / 3 * ∑ i, ∑ j, hess g (scal g) x i j * v i * v j) ∧
    -- (2) A_F on flat FRW
    (∀ (α β : ℝ) (a : ℝ → ℝ) (S : Stress), ContDiff ℝ ∞ a → (∀ t, 0 < a t) →
      (A_F α β (frw a) S ↔ ∀ t, 0 < Feff α β a t)) ∧
    -- (3) the rung on flat FRW charts, β ≥ 0
    (∀ α β : ℝ, 0 ≤ β → MC (T_anom α β) (fun g S => A_frw g S ∧ A_F α β g S)) ∧
    -- (4) rigidity
    (∀ (α β : ℝ) (a : ℝ → ℝ) (S : Stress) (Γ : ℝ → Pt), 0 ≤ β → ContDiff ℝ ∞ a →
      (∀ t, 0 < a t) → S ∈ T_anom α β (frw a) → FieldEq (frw a) S → A_F α β (frw a) S →
      IsCompleteGeodesic (frw a) Γ → IsNull (frw a) Γ → ∀ t, deriv a t = 0) ∧
    -- (5) α = 0, all metrics
    (∀ β : ℝ, MC (T_anom 0 β) (A_F 0 β)) ∧
    -- (6) the cosh bounce is rejected
    (∀ (α : ℝ) (S : Stress), 0 < α → ¬ A_F α (2 * α) (frw (aC α)) S) ∧
    -- (7) Minkowski space is admitted
    (∀ (α β : ℝ) (S : Stress),
      A_frw (frw (fun _ => 1)) S ∧ A_F α β (frw (fun _ => 1)) S) ∧
    -- (8) β ≤ 0: no bounce with positive scalar coupling
    (∀ (α β : ℝ) (a : ℝ → ℝ) (S : Stress), β ≤ 0 → ContDiff ℝ ∞ a → (∀ t, 0 < a t) →
      S ∈ T_anom α β (frw a) → FieldEq (frw a) S → (∀ t, 0 < Feff α 0 a t) →
      (∃ t₁ : ℝ, ∀ t, t₁ ≤ t → 0 ≤ deriv a t) → (∃ t₂ : ℝ, ∀ t, t ≤ t₂ → deriv a t ≤ 0) →
      ∀ t, deriv a t = 0) := by
  exact ⟨fun α β g x lam c w v hg hdeg hnull => nullnull_deg α β hg hdeg v hnull,
    fun α β a S ha hpos => A_F_frw_iff ha hpos α β S, clause3, clause4, clause5, clause6,
    clause7, clause8⟩

end MasterConjecture
