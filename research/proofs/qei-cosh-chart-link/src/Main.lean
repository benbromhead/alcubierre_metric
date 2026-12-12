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

/-- A monotone function with `F T ≤ F (-T)` for all large `T` is constant. -/
theorem const_of_monotone_of_symm_le {F : ℝ → ℝ} (hF : Monotone F) {T₁ : ℝ}
    (h : ∀ T, T₁ ≤ T → F T ≤ F (-T)) : ∀ x, F x = F 0 := by
  have key : ∀ x T, T₁ ≤ T → |x| ≤ T → F x = F T := fun x T hT hx =>
    le_antisymm (hF (le_trans (le_abs_self x) hx))
      (le_trans (h T hT) (hF (by linarith [neg_abs_le x])))
  intro x
  rw [key x _ (le_max_left T₁ |x|) (le_max_right T₁ |x|), key 0 _ (le_max_left T₁ |x|) (by simp)]

/-- Equality case: if the symmetric partial integrals of `q` are eventually nonnegative, then
`θ ≡ 0` and `q ≡ 0`. -/
theorem riccati_rigidity (n : ℝ) (hn : 0 < n) (q θ : ℝ → ℝ)
    (hq : Continuous q) (hθ : Differentiable ℝ θ)
    (hric : ∀ t : ℝ, deriv θ t ≤ -(θ t) ^ 2 / n - q t)
    (hQ : ∃ T₀ : ℝ, ∀ T : ℝ, T₀ ≤ T → 0 ≤ ∫ t in (-T)..T, q t) :
    (∀ t, θ t = 0) ∧ (∀ t, q t = 0) := by
  obtain ⟨T₀, hT₀⟩ := hQ
  have hfc : Continuous (fun t => (θ t) ^ 2 / n) := (hθ.continuous.pow 2).div_const n
  have hf0 : ∀ t, 0 ≤ (θ t) ^ 2 / n := fun t => div_nonneg (sq_nonneg _) hn.le
  -- primitives `P = ∫₀ˣ θ²/n` and `Rq = ∫₀ˣ q`
  have hP : ∀ x, HasDerivAt (fun x => ∫ t in (0:ℝ)..x, (θ t) ^ 2 / n) ((θ x) ^ 2 / n) x :=
    fun x => (hfc.integral_hasStrictDerivAt 0 x).hasDerivAt
  have hR : ∀ x, HasDerivAt (fun x => ∫ t in (0:ℝ)..x, q t) (q x) x :=
    fun x => (hq.integral_hasStrictDerivAt 0 x).hasDerivAt
  have hPmono : Monotone (fun x => ∫ t in (0:ℝ)..x, (θ t) ^ 2 / n) :=
    monotone_of_deriv_nonneg (fun x => (hP x).differentiableAt)
      (fun x => by rw [(hP x).deriv]; exact hf0 x)
  -- `φ = θ + P + Rq` is antitone: this replaces integrating `θ'`
  have hφ : ∀ t, HasDerivAt
      (fun t => θ t + (∫ s in (0:ℝ)..t, (θ s) ^ 2 / n) + ∫ s in (0:ℝ)..t, q s)
      (deriv θ t + (θ t) ^ 2 / n + q t) t :=
    fun t => ((hθ t).hasDerivAt.add (hP t)).add (hR t)
  have hφanti : Antitone
      (fun t => θ t + (∫ s in (0:ℝ)..t, (θ s) ^ 2 / n) + ∫ s in (0:ℝ)..t, q s) :=
    antitone_of_deriv_nonpos (fun t => (hφ t).differentiableAt) (fun t => by
      rw [(hφ t).deriv]
      have h1 := hric t
      have h2 : -(θ t) ^ 2 / n = -((θ t) ^ 2 / n) := by ring
      linarith)
  have hQeq : ∀ T, ∫ t in (-T)..T, q t
      = (∫ t in (0:ℝ)..T, q t) - ∫ t in (0:ℝ)..(-T), q t := fun T => by
    rw [intervalIntegral.integral_interval_sub_left (hq.intervalIntegrable _ _)
      (hq.intervalIntegrable _ _)]
  -- `g T = P T - P (-T) = ∫_{-T}^{T} θ²/n`
  have hg : ∀ T, HasDerivAt
      (fun T => (∫ t in (0:ℝ)..T, (θ t) ^ 2 / n) - ∫ t in (0:ℝ)..(-T), (θ t) ^ 2 / n)
      ((θ T) ^ 2 / n + (θ (-T)) ^ 2 / n) T := fun T => by
    have h2 : HasDerivAt (fun T => ∫ t in (0:ℝ)..(-T), (θ t) ^ 2 / n)
        ((θ (-T)) ^ 2 / n * (-1)) T := HasDerivAt.comp T (hP (-T)) (hasDerivAt_neg T)
    convert (hP T).sub h2 using 1
    ring
  have hgmono : Monotone
      (fun T => (∫ t in (0:ℝ)..T, (θ t) ^ 2 / n) - ∫ t in (0:ℝ)..(-T), (θ t) ^ 2 / n) :=
    monotone_of_deriv_nonneg (fun T => (hg T).differentiableAt)
      (fun T => by rw [(hg T).deriv]; linarith [hf0 T, hf0 (-T)])
  set P : ℝ → ℝ := fun x => ∫ t in (0:ℝ)..x, (θ t) ^ 2 / n with hP_def
  set Rq : ℝ → ℝ := fun x => ∫ t in (0:ℝ)..x, q t with hR_def
  set g : ℝ → ℝ := fun T => P T - P (-T) with hg_def
  have hg0 : g 0 = 0 := by simp [hg_def]
  -- key inequality: for `T ≥ max T₀ 0`, `g T ≤ θ (-T) - θ T`
  have hD : ∀ T, T₀ ≤ T → 0 ≤ T → g T ≤ θ (-T) - θ T := by
    intro T hT hT0
    have h1 := hφanti (show -T ≤ T by linarith)
    have h2 := hT₀ T hT
    rw [hQeq] at h2
    simp only [hg_def] at *
    linarith
  -- differential inequality `g' ≥ g²/(2n)`
  have hg' : ∀ T, T₀ ≤ T → 0 ≤ T →
      (g T) ^ 2 / (2 * n) ≤ (θ T) ^ 2 / n + (θ (-T)) ^ 2 / n := by
    intro T hT hT0
    have hgT : 0 ≤ g T := by rw [← hg0]; exact hgmono hT0
    have hDT := hD T hT hT0
    have h3 : (g T) ^ 2 ≤ (θ (-T) - θ T) ^ 2 := by nlinarith
    have h4 : (θ (-T) - θ T) ^ 2 ≤ 2 * (θ T) ^ 2 + 2 * (θ (-T)) ^ 2 := by
      nlinarith [sq_nonneg (θ (-T) + θ T)]
    rw [← add_div, div_le_div_iff₀ (by positivity) hn]
    nlinarith
  -- hence `g` vanishes for large `T` (otherwise `1/g + T/(2n)` is antitone and `1/g` turns negative)
  have hgzero : ∀ T, max T₀ 0 ≤ T → g T ≤ 0 := by
    intro T₂ hT₂
    by_contra hpos
    have hpos := not_le.mp hpos
    have hgpos : ∀ T, T₂ ≤ T → 0 < g T := fun T hT => lt_of_lt_of_le hpos (hgmono hT)
    have hk : ∀ T, T₂ ≤ T → HasDerivAt (fun T => (g T)⁻¹ + T / (2 * n))
        (-((θ T) ^ 2 / n + (θ (-T)) ^ 2 / n) / (g T) ^ 2 + 1 / (2 * n)) T := fun T hT =>
      ((hg T).inv (hgpos T hT).ne').add ((hasDerivAt_id T).div_const (2 * n))
    have hkanti : AntitoneOn (fun T => (g T)⁻¹ + T / (2 * n)) (Set.Ici T₂) := by
      apply antitoneOn_of_deriv_nonpos (convex_Ici T₂)
      · exact fun T hT => (hk T hT).continuousAt.continuousWithinAt
      · intro T hT
        rw [interior_Ici] at hT
        exact (hk T hT.le).differentiableAt.differentiableWithinAt
      · intro T hT
        rw [interior_Ici] at hT
        rw [(hk T hT.le).deriv]
        have hT' : max T₀ 0 ≤ T := le_trans hT₂ hT.le
        have h5 := hg' T (le_trans (le_max_left _ _) hT') (le_trans (le_max_right _ _) hT')
        have hgp := hgpos T hT.le
        have h6 : (1:ℝ) / (2 * n) ≤ ((θ T) ^ 2 / n + (θ (-T)) ^ 2 / n) / (g T) ^ 2 := by
          rw [div_le_div_iff₀ (by positivity) (by positivity)]
          have := (div_le_iff₀ (by positivity : (0:ℝ) < 2 * n)).mp h5
          linarith
        have e : -((θ T) ^ 2 / n + (θ (-T)) ^ 2 / n) / (g T) ^ 2
            = -(((θ T) ^ 2 / n + (θ (-T)) ^ 2 / n) / (g T) ^ 2) := by ring
        rw [e]
        linarith
    have hinv : 0 < (g T₂)⁻¹ := inv_pos.mpr (hgpos T₂ le_rfl)
    have hT₃ : T₂ ≤ T₂ + 2 * n * (g T₂)⁻¹ + 2 * n := by nlinarith
    have h6 := hkanti (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hT₃) hT₃
    have h7 : 0 < (g (T₂ + 2 * n * (g T₂)⁻¹ + 2 * n))⁻¹ := inv_pos.mpr (hgpos _ hT₃)
    have e2 : (T₂ + 2 * n * (g T₂)⁻¹ + 2 * n) / (2 * n) = T₂ / (2 * n) + (g T₂)⁻¹ + 1 := by
      field_simp
    simp only [e2] at h6
    linarith
  -- `P` is constant, so `θ ≡ 0`
  have hPconst : ∀ x, P x = P 0 := const_of_monotone_of_symm_le hPmono (T₁ := max T₀ 0)
    (fun T hT => by have := hgzero T hT; simp only [hg_def] at this; linarith)
  have hθz : ∀ t, θ t = 0 := by
    intro t
    have h2 : HasDerivAt P 0 t := by
      rw [show P = fun _ => P 0 from funext hPconst]
      exact hasDerivAt_const t _
    rcases div_eq_zero_iff.mp ((hP t).unique h2) with h | h
    · exact pow_eq_zero_iff (two_ne_zero) |>.mp h
    · exact absurd h hn.ne'
  refine ⟨hθz, ?_⟩
  -- then `q ≤ 0`, `Rq` is antitone with `Rq T ≥ Rq (-T)`, hence constant, so `q ≡ 0`
  have hqle : ∀ t, q t ≤ 0 := by
    intro t
    have h1 := hric t
    rw [show θ = fun _ => 0 from funext hθz] at h1
    simp at h1
    exact h1
  have hRanti : Antitone Rq := antitone_of_deriv_nonpos (fun x => (hR x).differentiableAt)
    (fun x => by rw [(hR x).deriv]; exact hqle x)
  have hRconst : ∀ x, -Rq x = -Rq 0 :=
    const_of_monotone_of_symm_le (F := fun x => -Rq x) hRanti.neg (T₁ := T₀) (fun T hT => by
      have h2 := hT₀ T hT
      rw [hQeq] at h2
      simp only [hR_def] at *
      linarith)
  intro t
  have h2 : HasDerivAt Rq 0 t := by
    rw [show Rq = fun _ => Rq 0 from funext (fun x => by have := hRconst x; linarith)]
    exact hasDerivAt_const t _
  exact (hR t).unique h2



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

/-! ### Rung M1 -/

lemma along_continuous {g : Metric} {S : Stress} {Γ : ℝ → Pt} (hS : IsStressTensor g S)
    (hgeo : IsCompleteGeodesic g Γ) : Continuous (along S Γ) := by
  have hΓ : Continuous Γ :=
    continuous_pi fun i => continuous_iff_continuousAt.2 fun l => (hgeo l i).1.continuousAt
  have hv : ∀ i, Continuous (fun l => vel Γ l i) :=
    fun i => continuous_iff_continuousAt.2 fun l => (hgeo l i).2.continuousAt
  unfold along
  refine continuous_finset_sum _ fun i _ => continuous_finset_sum _ fun j _ => ?_
  exact (((hS.smooth i j).continuous.comp hΓ).mul (hv i)).mul (hv j)

lemma MC_clNEC : MC T_clNEC A_true := by
  intro g S Γ _ hS _ _ _ hnull _ _
  exact integral_nonneg fun l => hS.2 (Γ l) (vel Γ l) (hnull l).2

lemma clNEC_rigidity {g : Metric} {S : Stress} {Γ : ℝ → Pt} (hS : S ∈ T_clNEC g)
    (hgeo : IsCompleteGeodesic g Γ) (hnull : IsNull g Γ) (hint : Integrable (along S Γ))
    (h0 : anec S Γ = 0) : ∀ l : ℝ, along S Γ l = 0 := by
  have hnn : 0 ≤ along S Γ := fun l => hS.2 (Γ l) (vel Γ l) (hnull l).2
  have hae : along S Γ =ᵐ[volume] 0 := (integral_eq_zero_iff_of_nonneg hnn hint).1 h0
  have := (Continuous.ae_eq_iff_eq volume (along_continuous hS.1 hgeo) continuous_const).1 hae
  intro l
  exact congrFun this l

lemma along_ric_eq {g : Metric} {S : Stress} {Γ : ℝ → Pt} (hE : FieldEq g S)
    (hnull : IsNull g Γ) (l : ℝ) : along (Ric g) Γ l = along S Γ l := by
  have hS : S = Ein g := by
    funext x i j
    exact (hE x i j).symm
  have h0 := (hnull l).2
  have e : ∀ i j, (Ric g (Γ l) i j - scal g (Γ l) / 2 * g (Γ l) i j) * vel Γ l i * vel Γ l j =
      Ric g (Γ l) i j * vel Γ l i * vel Γ l j -
        scal g (Γ l) / 2 * (g (Γ l) i j * vel Γ l i * vel Γ l j) := fun i j => by ring
  rw [hS]
  simp only [along, Ein, e, Finset.sum_sub_distrib, ← Finset.mul_sum, h0]
  ring

lemma clNEC_focusing {g : Metric} {S : Stress} {Γ : ℝ → Pt} {θ : ℝ → ℝ} (hS : S ∈ T_clNEC g)
    (hE : FieldEq g S) (hgeo : IsCompleteGeodesic g Γ) (hnull : IsNull g Γ)
    (hθ : Differentiable ℝ θ)
    (hric : ∀ l : ℝ, deriv θ l ≤ -(θ l) ^ 2 / 2 - along (Ric g) Γ l) :
    (∀ l : ℝ, along S Γ l = 0) ∧ (∀ l : ℝ, θ l = 0) ∧ anec S Γ = 0 := by
  have hnn : ∀ l, 0 ≤ along S Γ l := fun l => hS.2 (Γ l) (vel Γ l) (hnull l).2
  have hcont := along_continuous hS.1 hgeo
  have hric' : ∀ t, deriv θ t ≤ -(θ t) ^ 2 / 2 - along S Γ t := fun t => by
    rw [← along_ric_eq hE hnull t]
    exact hric t
  obtain ⟨h1, h2⟩ := riccati_rigidity 2 two_pos (along S Γ) θ hcont hθ hric'
    ⟨0, fun T hT => intervalIntegral.integral_nonneg (by linarith) (fun u _ => hnn u)⟩
  refine ⟨h2, h1, ?_⟩
  unfold anec
  simp [h2]

/-- Minkowski space with a null line and `S = 0` satisfies every hypothesis of `MC[T_clNEC, A_true]`. -/
lemma minkowski_witness :
    ∃ (g : Metric) (S : Stress) (Γ : ℝ → Pt), IsSpacetime g ∧ S ∈ T_clNEC g ∧ FieldEq g S ∧
      IsCompleteGeodesic g Γ ∧ IsNull g Γ ∧ Achronal g Γ ∧ Integrable (along S Γ) ∧
      anec S Γ = 0 := by
  have ha : ContDiff ℝ ∞ (fun _ : ℝ => (1 : ℝ)) := contDiff_const
  have hpos : ∀ t : ℝ, 0 < (fun _ : ℝ => (1 : ℝ)) t := fun _ => one_pos
  have hub0 : hub (fun _ : ℝ => (1 : ℝ)) = fun _ => 0 := by
    funext t
    simp [hub]
  have hτ : ∀ l : ℝ, HasDerivAt (fun l : ℝ => l) (1 / (fun _ : ℝ => (1 : ℝ)) l) l := fun l => by
    simpa using hasDerivAt_id' l
  have hξ : ∀ l : ℝ, HasDerivAt (fun l : ℝ => l) (1 / (fun _ : ℝ => (1 : ℝ)) l ^ 2) l := fun l => by
    simpa using hasDerivAt_id' l
  have hal : along (fun _ _ _ => (0 : ℝ)) (fun l : ℝ => ![l, l, 0, 0]) = fun _ => 0 := by
    funext l
    simp [along]
  refine ⟨frw (fun _ => 1), fun _ _ _ => 0, fun l => ![l, l, 0, 0], isSpacetime_frw ha hpos,
    ⟨⟨fun i j => contDiff_const, fun x i j => rfl, fun x b => ?_⟩, fun x v _ => ?_⟩,
    fun x i j => ?_, geodesic_curve ha hpos hτ hξ, null_curve ha hpos hτ hξ,
    achronal_conf (η := fun t => t) (K := 1) hpos (fun t => by simpa using hasDerivAt_id' t)
      LipschitzWith.id (fun l => rfl), ?_, ?_⟩
  · simp [divS, pd]
  · simp
  · rw [ein_frw ha hpos]
    simp [hub0]
  · rw [hal]
    exact integrable_zero _ _ _
  · unfold anec
    rw [hal]
    simp

/-! ### The ladder -/


/-! ### Rung M6 (lane QEI): scale-restricted null quantum energy inequalities and the cosh tube -/

/-- Smooth, compactly supported real test function on the line. -/
def IsTest (φ : ℝ → ℝ) : Prop := ContDiff ℝ ∞ φ ∧ HasCompactSupport φ

/-- Quadratic form of the d = 4 double-smeared null-energy bound on a product window
`φ(u) ψ(v)` with boost parameter `a = e^{2η} > 0` (Fliss–Freivogel–Kontou, arXiv:2111.05772,
eq. (119), position space, up to the constant): `a³ ‖φ‖² ‖ψ''‖² + 6 a ‖φ'‖² ‖ψ'‖² + a⁻¹ ‖φ''‖² ‖ψ‖²`. -/
def dsQ (a : ℝ) (φ ψ : ℝ → ℝ) : ℝ :=
  a ^ 3 * ((∫ u, (φ u) ^ 2) * ∫ v, (deriv (deriv ψ) v) ^ 2)
    + 6 * a * ((∫ u, (deriv φ u) ^ 2) * ∫ v, (deriv ψ v) ^ 2)
    + a⁻¹ * ((∫ u, (deriv (deriv φ) u) ^ 2) * ∫ v, (ψ v) ^ 2)

/-- Global (all window sizes, all boosts) double-smeared null energy condition with constant `C`
for a null energy `T u v` (`u` affine along each geodesic, `v` labels the geodesics) on `|v| < r`. -/
def DSNEC (r : ℝ) (T : ℝ → ℝ → ℝ) (C : ℝ) : Prop :=
  ∀ φ ψ : ℝ → ℝ, IsTest φ → IsTest ψ → (∀ v, r ≤ |v| → ψ v = 0) → ∀ a : ℝ, 0 < a →
    -(C * dsQ a φ ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2

/-- Scale-restricted smeared null energy condition (SNEC form) along `Γ` with constant `C` and
scale bound `κ`: for every window `φ` supported in an affine interval `|l - u₀| < ρ` on which the
null curvature obeys `|R_ab k^a k^b| ≤ M` with `M ρ² ≤ κ` (window small compared with the local
curvature scale, a reparametrisation-invariant condition),
`∫ S_ab k^a k^b φ² dl ≥ -C ∫ φ'² dl`. -/
def SNECloc (C κ : ℝ) (g : Metric) (S : Stress) (Γ : ℝ → Pt) : Prop :=
  ∀ (M ρ u₀ : ℝ) (φ : ℝ → ℝ), 0 < ρ → (∀ l, |l - u₀| < ρ → |along (Ric g) Γ l| ≤ M) →
    M * ρ ^ 2 ≤ κ → IsTest φ → (∀ l, ρ ≤ |l - u₀| → φ l = 0) →
    -(C * ∫ l, (deriv φ l) ^ 2) ≤ ∫ l, along S Γ l * (φ l) ^ 2

/-- Matter law of rung M6, scale-restricted form: smooth symmetric conserved stress tensors that
obey `SNECloc C κ` along every affinely complete null geodesic. -/
def T_QEIloc (C κ : ℝ) : MatterLaw := fun g =>
  {S | IsStressTensor g S ∧ ∀ Γ : ℝ → Pt, IsCompleteGeodesic g Γ → IsNull g Γ → SNECloc C κ g S Γ}

/-- The null geodesic `gamC α` of the cosh bounce translated by `v` in the `x`-direction. -/
def gamV (α v : ℝ) : ℝ → Pt := fun l => gamC α l + ![0, v, 0, 0]

lemma IsTest.comp_div {F : ℝ → ℝ} (hF : IsTest F) {L : ℝ} (hL : 0 < L) :
    IsTest (fun x => F (x / L)) := by
  refine ⟨hF.1.comp (contDiff_id.div_const L), ?_⟩
  have := hF.2.comp_homeomorph (Homeomorph.mulRight₀ L⁻¹ (inv_ne_zero hL.ne'))
  simpa [Function.comp_def, div_eq_mul_inv] using this

lemma IsTest.deriv {F : ℝ → ℝ} (hF : IsTest F) : IsTest (deriv F) :=
  ⟨(contDiff_infty_iff_deriv.mp hF.1).2, hF.2.deriv⟩

lemma deriv_comp_div {F : ℝ → ℝ} (hF : IsTest F) (L : ℝ) (x : ℝ) :
    deriv (fun x : ℝ => F (x / L)) x = deriv F (x / L) * (1 / L) :=
  (((hF.1.differentiable (by simp)) (x / L)).hasDerivAt.comp x ((hasDerivAt_id x).div_const L)).deriv

lemma deriv2_comp_div {F : ℝ → ℝ} (hF : IsTest F) (L : ℝ) (x : ℝ) :
    deriv (deriv (fun x : ℝ => F (x / L))) x = deriv (deriv F) (x / L) * (1 / L) ^ 2 := by
  have h1 : deriv (fun x : ℝ => F (x / L)) = fun x => deriv F (x / L) * (1 / L) :=
    funext (deriv_comp_div hF L)
  rw [h1]
  have hd := hF.deriv
  have := ((((hd.1.differentiable (by simp)) (x / L)).hasDerivAt.comp x
    ((hasDerivAt_id x).div_const L)).mul_const (1 / L))
  simp only [Function.comp_def, id] at this
  rw [this.deriv]; ring

lemma int_sq_comp_div (f : ℝ → ℝ) {L : ℝ} (hL : 0 < L) :
    ∫ x, (f (x / L)) ^ 2 = L * ∫ x, (f x) ^ 2 := by
  rw [Measure.integral_comp_div (fun y => (f y) ^ 2) L, abs_of_pos hL, smul_eq_mul]


lemma dsQ_scale {F : ℝ → ℝ} (hF : IsTest F) (ψ : ℝ → ℝ) {L : ℝ} (hL : 0 < L) :
    dsQ (1 / L) (fun x => F (x / L)) ψ = 1 / L ^ 2 * dsQ 1 F ψ := by
  have e0 := int_sq_comp_div F hL
  have e1 : ∫ x, (deriv (fun x : ℝ => F (x / L)) x) ^ 2 = L * (1 / L) ^ 2 * ∫ x, (deriv F x) ^ 2 := by
    simp_rw [deriv_comp_div hF L, mul_pow]
    rw [integral_mul_const, int_sq_comp_div (deriv F) hL]; ring
  have e2 : ∫ x, (deriv (deriv (fun x : ℝ => F (x / L))) x) ^ 2
      = L * ((1 / L) ^ 2) ^ 2 * ∫ x, (deriv (deriv F) x) ^ 2 := by
    simp_rw [deriv2_comp_div hF L, mul_pow]
    rw [integral_mul_const, int_sq_comp_div (deriv (deriv F)) hL]; ring
  unfold dsQ
  rw [e0, e1, e2]
  field_simp

lemma window_bound {r : ℝ} {T : ℝ → ℝ → ℝ} {C : ℝ} (h : DSNEC r T C) {F ψ : ℝ → ℝ}
    (hF : IsTest F) (hψ : IsTest ψ) (hψr : ∀ v, r ≤ |v| → ψ v = 0) {L : ℝ} (hL : 0 < L) :
    -(C / L ^ 2 * dsQ 1 F ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (F (p.1 / L)) ^ 2 * (ψ p.2) ^ 2 := by
  have := h (fun x => F (x / L)) ψ (hF.comp_div hL) hψ hψr (1 / L) (by positivity)
  rw [dsQ_scale hF ψ hL] at this
  have e : C / L ^ 2 * dsQ 1 F ψ = C * (1 / L ^ 2 * dsQ 1 F ψ) := by ring
  rw [e]; exact this

/-- the fixed window -/
def bump0 : ContDiffBump (0 : ℝ) := ⟨1, 2, one_pos, one_lt_two⟩

lemma bump0_test : IsTest (bump0 : ℝ → ℝ) := ⟨bump0.contDiff, bump0.hasCompactSupport⟩

lemma window_tendsto {α : Type*} [MeasurableSpace α] (μ : Measure α) (f : α → ℝ) (hf : Integrable f μ)
    (g : α → ℝ) (hg : Measurable g) :
    Tendsto (fun n : ℕ => ∫ a, f a * (bump0 (g a / ((n : ℝ) + 1))) ^ 2 ∂μ) atTop (𝓝 (∫ a, f a ∂μ)) := by
  refine tendsto_integral_of_dominated_convergence (fun x => ‖f x‖) (fun n => ?_) hf.norm (fun n => ?_) ?_
  · exact hf.aestronglyMeasurable.mul
      (((bump0.continuous.measurable.comp (hg.div_const _)).pow_const 2).aestronglyMeasurable)
  · refine Eventually.of_forall fun x => ?_
    have h0 := bump0.nonneg (x := g x / ((n : ℝ) + 1)); have h1 := bump0.le_one (x := g x / ((n : ℝ) + 1))
    rw [norm_mul, Real.norm_eq_abs ((bump0 (g x / ((n : ℝ) + 1))) ^ 2), abs_of_nonneg (by positivity)]
    exact mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ h0 h1)
  · refine Eventually.of_forall fun x => ?_
    have hev : ∀ᶠ n : ℕ in atTop, f x * (bump0 (g x / ((n : ℝ) + 1))) ^ 2 = f x := by
      filter_upwards [eventually_ge_atTop ⌈|g x|⌉₊] with n hn
      have hx : |g x| ≤ (n : ℝ) + 1 := by
        have h1 := Nat.le_ceil |g x|; have h2 : (⌈|g x|⌉₊ : ℝ) ≤ n := by exact_mod_cast hn
        linarith
      have h1 : bump0 (g x / ((n : ℝ) + 1)) = 1 := by
        apply bump0.one_of_mem_closedBall
        rw [mem_closedBall_zero_iff, Real.norm_eq_abs, abs_div,
          abs_of_pos (by positivity : (0 : ℝ) < (n : ℝ) + 1)]
        exact (div_le_one (by positivity)).mpr hx
      rw [h1]; ring
    exact tendsto_const_nhds.congr' (hev.mono fun n h => h.symm)

lemma lower_tendsto (K : ℝ) : Tendsto (fun n : ℕ => -(K / ((n : ℝ) + 1) ^ 2)) atTop (𝓝 0) := by
  have h : Tendsto (fun n : ℕ => (1 / ((n : ℝ) + 1))) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have := (h.pow 2).const_mul K
  simp only [zero_pow two_ne_zero, mul_zero] at this
  simpa [div_eq_mul_inv, inv_pow] using this.neg

/-- (A2) transversally smeared ANEC -/
lemma smeared_anec {r : ℝ} {T : ℝ → ℝ → ℝ} {C : ℝ} (h : DSNEC r T C) {ψ : ℝ → ℝ}
    (hψ : IsTest ψ) (hψr : ∀ v, r ≤ |v| → ψ v = 0)
    (hi : Integrable (fun p : ℝ × ℝ => T p.1 p.2 * (ψ p.2) ^ 2)) :
    0 ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (ψ p.2) ^ 2 := by
  have hw : ∀ n : ℕ, -(C * dsQ 1 bump0 ψ / ((n : ℝ) + 1) ^ 2) ≤
      ∫ p : ℝ × ℝ, (T p.1 p.2 * (ψ p.2) ^ 2) * (bump0 (p.1 / ((n : ℝ) + 1))) ^ 2 := fun n => by
    have := window_bound h bump0_test hψ hψr (L := (n : ℝ) + 1) (by positivity)
    have e : C * dsQ 1 bump0 ψ / ((n : ℝ) + 1) ^ 2 = C / ((n : ℝ) + 1) ^ 2 * dsQ 1 bump0 ψ := by ring
    rw [e]; refine this.trans (le_of_eq (integral_congr_ae (Eventually.of_forall fun p => ?_)))
    simp only; ring
  exact le_of_tendsto_of_tendsto' (lower_tendsto _)
    (window_tendsto _ _ hi Prod.fst measurable_fst) hw


lemma cs_of_factor {φ f : ℝ → ℝ} (hφ : HasCompactSupport φ) (h : ∀ x, φ x = 0 → f x = 0) :
    HasCompactSupport f :=
  hφ.mono' fun x hx => subset_tsupport _ fun h0 => hx (h x h0)

lemma IsTest.sq_integrable {φ : ℝ → ℝ} (hφ : IsTest φ) : Integrable (fun x => (φ x) ^ 2) :=
  (hφ.1.continuous.pow 2).integrable_of_hasCompactSupport (cs_of_factor hφ.2 fun x h => by simp [h])

lemma IsTest.int_sq_nonneg {φ : ℝ → ℝ} : 0 ≤ ∫ x, (φ x) ^ 2 := integral_nonneg fun x => sq_nonneg _

/-- Poincaré inequality on an interval of half-width `ρ` -/
lemma poincare {φ : ℝ → ℝ} (hφ : IsTest φ) {ρ u₀ : ℝ} (hρ : 0 < ρ)
    (hs : ∀ u, ρ ≤ |u - u₀| → φ u = 0) :
    ∫ u, (φ u) ^ 2 ≤ 4 * ρ ^ 2 * ∫ u, (deriv φ u) ^ 2 := by
  set w : ℝ → ℝ := fun u => -(1 / (2 * ρ ^ 2)) * (u - u₀) with hw
  set F : ℝ → ℝ := fun u => w u * (φ u) ^ 2 with hF
  set F' : ℝ → ℝ := fun u => -(1 / (2 * ρ ^ 2)) * (φ u) ^ 2 + w u * (2 * φ u * deriv φ u) with hF'
  have hd1 : Differentiable ℝ φ := hφ.1.differentiable (by simp)
  have hderiv : ∀ u, HasDerivAt F (F' u) u := fun u => by
    have h1 : HasDerivAt w (-(1 / (2 * ρ ^ 2))) u := by
      have := ((hasDerivAt_id' u).sub_const u₀).const_mul (-(1 / (2 * ρ ^ 2)))
      convert this using 1; ring
    have h2 : HasDerivAt (fun x => (φ x) ^ 2) (2 * φ u * deriv φ u) u := by
      convert (hd1 u).hasDerivAt.pow 2 using 1; ring
    convert h1.mul h2 using 1
  have cφ := hφ.1.continuous
  have cφ1 := hφ.deriv.1.continuous
  have cw : Continuous w := by rw [hw]; fun_prop
  have iF : Integrable F := (cw.mul (cφ.pow 2)).integrable_of_hasCompactSupport
    (cs_of_factor hφ.2 fun x h => by simp [h])
  have iF' : Integrable F' := (((continuous_const.mul (cφ.pow 2))).add
    (cw.mul ((continuous_const.mul cφ).mul cφ1))).integrable_of_hasCompactSupport
    (cs_of_factor hφ.2 fun x h => by simp [h])
  have hzero : ∫ u, F' u = 0 := integral_eq_zero_of_hasDerivAt_of_integrable hderiv iF' iF
  have i2 := hφ.sq_integrable
  have i1 := hφ.deriv.sq_integrable
  have hpt : ∀ u, F' u + 1 / (4 * ρ ^ 2) * (φ u) ^ 2 ≤ (deriv φ u) ^ 2 := fun u => by
    by_cases h0 : φ u = 0
    · simp [hF', h0]; positivity
    · have hlt : |u - u₀| < ρ := lt_of_not_ge fun h => h0 (hs u h)
      have hsq : (u - u₀) ^ 2 ≤ ρ ^ 2 := by
        have := sq_abs (u - u₀); nlinarith [abs_nonneg (u - u₀)]
      simp only [hF', hw]
      have hρ2 : 0 < ρ ^ 2 := by positivity
      have key : 0 ≤ (deriv φ u - (-(1 / (2 * ρ ^ 2)) * (u - u₀)) * φ u) ^ 2
          + (φ u) ^ 2 * ((ρ ^ 2 - (u - u₀) ^ 2) / (4 * ρ ^ 4)) := by
        have : 0 ≤ (ρ ^ 2 - (u - u₀) ^ 2) / (4 * ρ ^ 4) := by
          apply div_nonneg <;> nlinarith
        positivity
      have expand : (deriv φ u) ^ 2 - ((-(1 / (2 * ρ ^ 2)) * (φ u) ^ 2
          + (-(1 / (2 * ρ ^ 2)) * (u - u₀)) * (2 * φ u * deriv φ u)) + 1 / (4 * ρ ^ 2) * (φ u) ^ 2)
          = (deriv φ u - (-(1 / (2 * ρ ^ 2)) * (u - u₀)) * φ u) ^ 2
          + (φ u) ^ 2 * ((ρ ^ 2 - (u - u₀) ^ 2) / (4 * ρ ^ 4)) := by
        field_simp; ring
      linarith
  have hmono := integral_mono (f := fun u => F' u + 1 / (4 * ρ ^ 2) * (φ u) ^ 2)
    (iF'.add (i2.const_mul (1 / (4 * ρ ^ 2)))) i1 hpt
  rw [integral_add iF' (i2.const_mul _), hzero, zero_add, integral_const_mul] at hmono
  have hρ2 : 0 < 4 * ρ ^ 2 := by positivity
  have := mul_le_mul_of_nonneg_left hmono hρ2.le
  rwa [← mul_assoc, mul_one_div_cancel hρ2.ne', one_mul] at this

/-- integration by parts: `∫ φ'² = -∫ φ φ''` -/
lemma ibp {φ : ℝ → ℝ} (hφ : IsTest φ) :
    ∫ u, (deriv φ u) ^ 2 = -∫ u, φ u * deriv (deriv φ) u := by
  have hd1 : Differentiable ℝ φ := hφ.1.differentiable (by simp)
  have hd2 : Differentiable ℝ (deriv φ) := hφ.deriv.1.differentiable (by simp)
  have cφ := hφ.1.continuous; have cφ1 := hφ.deriv.1.continuous
  have cφ2 := hφ.deriv.deriv.1.continuous
  have hderiv : ∀ u, HasDerivAt (fun u => φ u * deriv φ u)
      ((deriv φ u) ^ 2 + φ u * deriv (deriv φ) u) u := fun u => by
    convert (hd1 u).hasDerivAt.mul (hd2 u).hasDerivAt using 1; ring
  have i1 := hφ.deriv.sq_integrable
  have i3 : Integrable (fun u => φ u * deriv (deriv φ) u) :=
    (cφ.mul cφ2).integrable_of_hasCompactSupport (cs_of_factor hφ.2 fun x h => by simp [h])
  have iF : Integrable (fun u => φ u * deriv φ u) :=
    (cφ.mul cφ1).integrable_of_hasCompactSupport (cs_of_factor hφ.2 fun x h => by simp [h])
  have h0 := integral_eq_zero_of_hasDerivAt_of_integrable hderiv (i1.add i3) iF
  rw [integral_add i1 i3] at h0
  linarith

/-- second-order Poincaré: `∫ φ''² ≥ (1/(4ρ²)) ∫ φ'²` -/
lemma poincare2 {φ : ℝ → ℝ} (hφ : IsTest φ) {ρ u₀ : ℝ} (hρ : 0 < ρ)
    (hs : ∀ u, ρ ≤ |u - u₀| → φ u = 0) :
    1 / (4 * ρ ^ 2) * ∫ u, (deriv φ u) ^ 2 ≤ ∫ u, (deriv (deriv φ) u) ^ 2 := by
  set σ : ℝ := 1 / (4 * ρ ^ 2) with hσ
  have hσp : 0 < σ := by positivity
  have hP := poincare hφ hρ hs
  have hI := ibp hφ
  have cφ := hφ.1.continuous; have cφ2 := hφ.deriv.deriv.1.continuous
  have i2 := hφ.sq_integrable
  have i3 : Integrable (fun u => φ u * deriv (deriv φ) u) :=
    (cφ.mul cφ2).integrable_of_hasCompactSupport (cs_of_factor hφ.2 fun x h => by simp [h])
  have i4 := hφ.deriv.deriv.sq_integrable
  have hpt : ∀ u, -(2 * σ) * (φ u * deriv (deriv φ) u) - σ ^ 2 * (φ u) ^ 2 ≤ (deriv (deriv φ) u) ^ 2 :=
    fun u => by nlinarith [sq_nonneg (deriv (deriv φ) u + σ * φ u)]
  have hm := integral_mono (f := fun u => -(2 * σ) * (φ u * deriv (deriv φ) u) - σ ^ 2 * (φ u) ^ 2)
    ((i3.const_mul _).sub (i2.const_mul _)) i4 hpt
  rw [integral_sub (i3.const_mul _) (i2.const_mul _), integral_const_mul, integral_const_mul] at hm
  have hA : ∫ u, (φ u) ^ 2 ≤ (∫ u, (deriv φ u) ^ 2) / σ := by
    rw [hσ, div_div_eq_mul_div, div_one]; linarith
  have hA' : σ ^ 2 * ∫ u, (φ u) ^ 2 ≤ σ * ∫ u, (deriv φ u) ^ 2 := by
    have := mul_le_mul_of_nonneg_left hA (sq_nonneg σ)
    rwa [show σ ^ 2 * ((∫ u, (deriv φ u) ^ 2) / σ) = σ * ∫ u, (deriv φ u) ^ 2 by
      field_simp] at this
  nlinarith


/-- (C1) -/
lemma snec_local (τ : ℝ → ℝ) (m C ρ u₀ : ℝ) (hτ : Continuous τ) (hm : 0 ≤ m) (hlow : ∀ u, -m ≤ τ u)
    (hC : 4 * m * ρ ^ 2 ≤ C) (φ : ℝ → ℝ) (hφ : IsTest φ) (hs : ∀ u, ρ ≤ |u - u₀| → φ u = 0) :
    -(C * ∫ u, (deriv φ u) ^ 2) ≤ ∫ u, τ u * (φ u) ^ 2 := by
  rcases le_or_gt ρ 0 with hρ | hρ
  · have h0 : φ = 0 := funext fun u => hs u (hρ.trans (abs_nonneg _))
    subst h0; simp
  have i2 := hφ.sq_integrable
  have iτ : Integrable (fun u => τ u * (φ u) ^ 2) :=
    (hτ.mul (hφ.1.continuous.pow 2)).integrable_of_hasCompactSupport
      (cs_of_factor hφ.2 fun x h => by simp [h])
  have hmono := integral_mono (f := fun u => -m * (φ u) ^ 2) (i2.const_mul _) iτ
    (fun u => mul_le_mul_of_nonneg_right (hlow u) (sq_nonneg _))
  rw [integral_const_mul] at hmono
  have hP := poincare hφ hρ hs
  have hA' : 0 ≤ ∫ u, (deriv φ u) ^ 2 := integral_nonneg fun u => sq_nonneg _
  nlinarith

lemma dsQ_lower {φ ψ : ℝ → ℝ} (hφ : IsTest φ) (hψ : IsTest ψ) {ρu ρv u₀ v₀ a : ℝ}
    (hu : 0 < ρu) (hv : 0 < ρv) (ha : 0 < a)
    (hsφ : ∀ u, ρu ≤ |u - u₀| → φ u = 0) (hsψ : ∀ v, ρv ≤ |v - v₀| → ψ v = 0) :
    (∫ u, (φ u) ^ 2) * (∫ v, (ψ v) ^ 2) / (16 * ρu ^ 3 * ρv) ≤ dsQ a φ ψ := by
  set A := ∫ u, (φ u) ^ 2; set A1 := ∫ u, (deriv φ u) ^ 2; set A2 := ∫ u, (deriv (deriv φ) u) ^ 2
  set B := ∫ v, (ψ v) ^ 2; set B1 := ∫ v, (deriv ψ v) ^ 2; set B2 := ∫ v, (deriv (deriv ψ) v) ^ 2
  have hA : 0 ≤ A := integral_nonneg fun u => sq_nonneg _
  have hB : 0 ≤ B := integral_nonneg fun u => sq_nonneg _
  have hB2 : 0 ≤ B2 := integral_nonneg fun u => sq_nonneg _
  have pA : A ≤ 4 * ρu ^ 2 * A1 := poincare hφ hu hsφ
  have pB : B ≤ 4 * ρv ^ 2 * B1 := poincare hψ hv hsψ
  have pA2 : 1 / (4 * ρu ^ 2) * A1 ≤ A2 := poincare2 hφ hu hsφ
  have hdef : dsQ a φ ψ = a ^ 3 * (A * B2) + 6 * a * (A1 * B1) + a⁻¹ * (A2 * B) := rfl
  have t1 : 0 ≤ a ^ 3 * (A * B2) := by positivity
  have hA1 : A / (4 * ρu ^ 2) ≤ A1 := by rw [div_le_iff₀ (by positivity)]; linarith
  have hB1 : B / (4 * ρv ^ 2) ≤ B1 := by rw [div_le_iff₀ (by positivity)]; linarith
  have hA2 : A / (16 * ρu ^ 4) ≤ A2 := by
    have : A / (16 * ρu ^ 4) = 1 / (4 * ρu ^ 2) * (A / (4 * ρu ^ 2)) := by field_simp; ring
    rw [this]; exact (mul_le_mul_of_nonneg_left hA1 (by positivity)).trans pA2
  have t2 : 6 * a * ((A / (4 * ρu ^ 2)) * (B / (4 * ρv ^ 2))) ≤ 6 * a * (A1 * B1) :=
    mul_le_mul_of_nonneg_left (mul_le_mul hA1 hB1 (by positivity) ((div_nonneg hA (by positivity)).trans hA1))
      (by positivity)
  have t3 : a⁻¹ * ((A / (16 * ρu ^ 4)) * B) ≤ a⁻¹ * (A2 * B) :=
    mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hA2 hB) (by positivity)
  have key : A * B / (16 * ρu ^ 3 * ρv) ≤
      6 * a * ((A / (4 * ρu ^ 2)) * (B / (4 * ρv ^ 2))) + a⁻¹ * ((A / (16 * ρu ^ 4)) * B) := by
    have hX : 0 ≤ A * B := mul_nonneg hA hB
    have e : 6 * a * ((A / (4 * ρu ^ 2)) * (B / (4 * ρv ^ 2))) + a⁻¹ * ((A / (16 * ρu ^ 4)) * B)
        = A * B * ((6 * a ^ 2 * ρu ^ 2 + ρv ^ 2) / (16 * a * ρu ^ 4 * ρv ^ 2)) := by
      field_simp; ring
    have e2 : A * B / (16 * ρu ^ 3 * ρv) = A * B * (a * ρu * ρv / (16 * a * ρu ^ 4 * ρv ^ 2)) := by
      field_simp
    rw [e, e2]
    apply mul_le_mul_of_nonneg_left _ hX
    apply div_le_div_of_nonneg_right _ (by positivity)
    nlinarith [sq_nonneg (a * ρu - ρv), mul_pos ha hu, mul_pos (mul_pos ha hu) hv]
  rw [hdef]; linarith

/-- (C2) -/
lemma dsnec_local (T : ℝ → ℝ → ℝ) (m C ρu ρv u₀ v₀ : ℝ) (hT : Continuous (fun p : ℝ × ℝ => T p.1 p.2))
    (hm : 0 ≤ m) (hlow : ∀ u v, -m ≤ T u v) (hu : 0 < ρu) (hv : 0 < ρv) (hC : 16 * m * ρu ^ 3 * ρv ≤ C)
    (φ ψ : ℝ → ℝ) (hφ : IsTest φ) (hψ : IsTest ψ)
    (hsφ : ∀ u, ρu ≤ |u - u₀| → φ u = 0) (hsψ : ∀ v, ρv ≤ |v - v₀| → ψ v = 0) (a : ℝ) (ha : 0 < a) :
    -(C * dsQ a φ ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2 := by
  have hcs : HasCompactSupport (fun p : ℝ × ℝ => T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2) := by
    refine HasCompactSupport.intro ((isCompact_closedBall u₀ ρu).prod (isCompact_closedBall v₀ ρv))
      fun p hp => ?_
    rw [Set.mem_prod, not_and_or] at hp
    rcases hp with h | h
    · rw [Metric.mem_closedBall, Real.dist_eq, not_le] at h; simp [hsφ p.1 h.le]
    · rw [Metric.mem_closedBall, Real.dist_eq, not_le] at h; simp [hsψ p.2 h.le]
  have hcont : Continuous (fun p : ℝ × ℝ => T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2) :=
    (hT.mul ((hφ.1.continuous.comp continuous_fst).pow 2)).mul ((hψ.1.continuous.comp continuous_snd).pow 2)
  have iT : Integrable (fun p : ℝ × ℝ => T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2) (volume : Measure (ℝ × ℝ)) :=
    hcont.integrable_of_hasCompactSupport hcs
  have iP : Integrable (fun p : ℝ × ℝ => (-m * (φ p.1) ^ 2) * (ψ p.2) ^ 2) :=
    (hφ.sq_integrable.const_mul _).mul_prod hψ.sq_integrable
  have hmono := integral_mono iP iT fun p => by
    have := hlow p.1 p.2
    have h1 : 0 ≤ (φ p.1) ^ 2 * (ψ p.2) ^ 2 := by positivity
    nlinarith
  have hprod : ∫ p : ℝ × ℝ, (-m * (φ p.1) ^ 2) * (ψ p.2) ^ 2
      = -m * (∫ u, (φ u) ^ 2) * ∫ v, (ψ v) ^ 2 := by
    rw [Measure.volume_eq_prod, integral_prod_mul (fun u => -m * (φ u) ^ 2) (fun v => (ψ v) ^ 2),
      integral_const_mul]
  rw [hprod] at hmono
  have hd := dsQ_lower hφ hψ hu hv ha hsφ hsψ
  have hA : 0 ≤ ∫ u, (φ u) ^ 2 := integral_nonneg fun u => sq_nonneg _
  have hB : 0 ≤ ∫ v, (ψ v) ^ 2 := integral_nonneg fun u => sq_nonneg _
  have hpos : 0 < 16 * ρu ^ 3 * ρv := by positivity
  have h2 : m * ((∫ u, (φ u) ^ 2) * ∫ v, (ψ v) ^ 2) ≤ C * dsQ a φ ψ := by
    have h3 : (∫ u, (φ u) ^ 2) * (∫ v, (ψ v) ^ 2) ≤ 16 * ρu ^ 3 * ρv * dsQ a φ ψ := by
      rwa [div_le_iff₀ hpos, mul_comm (dsQ a φ ψ)] at hd
    have h4 : 0 ≤ dsQ a φ ψ := (div_nonneg (mul_nonneg hA hB) hpos.le).trans hd
    calc m * ((∫ u, (φ u) ^ 2) * ∫ v, (ψ v) ^ 2) ≤ m * (16 * ρu ^ 3 * ρv * dsQ a φ ψ) :=
          mul_le_mul_of_nonneg_left h3 hm
      _ = (16 * m * ρu ^ 3 * ρv) * dsQ a φ ψ := by ring
      _ ≤ C * dsQ a φ ψ := mul_le_mul_of_nonneg_right hC h4
  linarith


/-- a transverse bump of outer radius `r` -/
def bumpR {r : ℝ} (hr : 0 < r) : ContDiffBump (0 : ℝ) := ⟨r / 2, r, by positivity, by linarith⟩

lemma bumpR_test {r : ℝ} (hr : 0 < r) : IsTest (bumpR hr : ℝ → ℝ) :=
  ⟨(bumpR hr).contDiff, (bumpR hr).hasCompactSupport⟩

lemma bumpR_zero {r : ℝ} (hr : 0 < r) {s : ℝ} (hs : r ≤ s) : ∀ v, s ≤ |v| → (bumpR hr : ℝ → ℝ) v = 0 :=
  fun v hv => (bumpR hr).zero_of_le_dist (by rw [Real.dist_eq, sub_zero]; exact hs.trans hv)

lemma bumpR_int_pos {r : ℝ} (hr : 0 < r) : 0 < ∫ v, ((bumpR hr : ℝ → ℝ) v) ^ 2 := by
  have h1 : (bumpR hr : ℝ → ℝ) 0 = 1 := (bumpR hr).one_of_mem_closedBall (Metric.mem_closedBall_self (by
    show (0 : ℝ) ≤ r / 2; positivity))
  exact Continuous.integral_pos_of_hasCompactSupport_nonneg_nonzero (x := 0)
    ((bumpR hr).continuous.pow 2) (cs_of_factor (bumpR hr).hasCompactSupport fun x h => by simp [h])
    (fun x => sq_nonneg _) (by simp [h1])

/-- (B) -/
lemma not_dsnec_profile (r : ℝ) (τ : ℝ → ℝ) (C : ℝ) (hr : 0 < r) (hτ : Integrable τ)
    (hneg : (∫ u, τ u) < 0) : ¬ DSNEC r (fun u _ => τ u) C := by
  intro h
  set ψ : ℝ → ℝ := (bumpR hr : ℝ → ℝ)
  have hi : Integrable (fun p : ℝ × ℝ => τ p.1 * (ψ p.2) ^ 2) := by
    have := hτ.mul_prod (bumpR_test hr).sq_integrable
    rwa [← Measure.volume_eq_prod] at this
  have h0 := smeared_anec h (bumpR_test hr) (bumpR_zero hr le_rfl) hi
  have e : ∫ p : ℝ × ℝ, τ p.1 * (ψ p.2) ^ 2 = (∫ u, τ u) * ∫ v, (ψ v) ^ 2 := by
    rw [Measure.volume_eq_prod, integral_prod_mul τ (fun v => (ψ v) ^ 2)]
  rw [e] at h0
  linarith [mul_neg_of_neg_of_pos hneg (bumpR_int_pos hr)]

/-- (B') -/

lemma gamV_eq (α v : ℝ) : gamV α v = fun l =>
    ![Real.arsinh (hC α * l) / hC α, Real.arctan (hC α * l) / hC α + v, 0, 0] := by
  funext l i
  fin_cases i <;> simp [gamV, gamC]

lemma profile_le (h l : ℝ) : |-2 * h ^ 2 / (1 + (h * l) ^ 2) ^ 2| ≤ 2 * h ^ 2 := by
  have hq : 1 ≤ 1 + (h * l) ^ 2 := by nlinarith [sq_nonneg (h * l)]
  have hq2 : 1 ≤ (1 + (h * l) ^ 2) ^ 2 := one_le_pow₀ hq
  rw [abs_le]; constructor
  · rw [le_div_iff₀ (by positivity)]
    nlinarith [mul_nonneg (sub_nonneg.2 hq2) (sq_nonneg h)]
  · have : -2 * h ^ 2 / (1 + (h * l) ^ 2) ^ 2 ≤ 0 :=
      div_nonpos_of_nonpos_of_nonneg (by nlinarith [sq_nonneg h]) (by positivity)
    nlinarith [sq_nonneg h]

lemma gamV_facts {α : ℝ} (hα : 0 < α) (v : ℝ) :
    IsCompleteGeodesic (frw (aC α)) (gamV α v) ∧ IsNull (frw (aC α)) (gamV α v) ∧
      Achronal (frw (aC α)) (gamV α v) ∧
      (∀ l : ℝ, along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) l =
        -2 * hC α ^ 2 / (1 + (hC α * l) ^ 2) ^ 2) ∧
      Integrable (along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v)) ∧
      anec (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) = -π * hC α := by
  have hh := hC_pos hα
  have ha : ContDiff ℝ ∞ (aC α) := contDiff_cosh_mul _
  have hpos : ∀ t, 0 < aC α t := fun t => Real.cosh_pos _
  have hτ := hasDerivAt_tau (hC α) hh
  have hξ : ∀ l, HasDerivAt (fun l => Real.arctan (hC α * l) / hC α + v)
      (1 / (fun t => Real.cosh (hC α * t)) (Real.arsinh (hC α * l) / hC α) ^ 2) l :=
    fun l => (hasDerivAt_xi (hC α) hh l).add_const v
  have hE := semiclassical_cosh hα
  rw [gamV_eq]
  have hstress : ∀ l : ℝ, along (stress α (2 * α) (3 / (4 * α)) (aC α))
      (fun l => ![Real.arsinh (hC α * l) / hC α, Real.arctan (hC α * l) / hC α + v, 0, 0]) l =
        -2 * hC α ^ 2 / (1 + (hC α * l) ^ 2) ^ 2 := fun l =>
    (along_stress_curve ha hpos hτ hξ hE l).trans (rkk_cosh_curve (hC α) hh l)
  have hfun : along (stress α (2 * α) (3 / (4 * α)) (aC α))
      (fun l => ![Real.arsinh (hC α * l) / hC α, Real.arctan (hC α * l) / hC α + v, 0, 0]) =
        fun l : ℝ => -2 * hC α ^ 2 / (1 + (hC α * l) ^ 2) ^ 2 := funext hstress
  have hL : LipschitzWith 1 (fun t => Real.arctan (Real.sinh (hC α * t)) / hC α + v) := by
    have := (lipschitz_eta (hC α) hh).add (LipschitzWith.const (α := ℝ) v)
    simpa using this
  refine ⟨geodesic_curve ha hpos hτ hξ, null_curve ha hpos hτ hξ,
    achronal_conf (a := aC α) (η := fun t => Real.arctan (Real.sinh (hC α * t)) / hC α + v)
      hpos (fun t => (hasDerivAt_eta (hC α) hh t).add_const v) hL (fun l => ?_),
    hstress, ?_, ?_⟩
  · show Real.arctan (hC α * l) / hC α + v =
      Real.arctan (Real.sinh (hC α * (Real.arsinh (hC α * l) / hC α))) / hC α + v
    rw [h_mul_div _ _ hh, Real.sinh_arsinh]
  · rw [hfun]; exact integrable_kernel (hC α) hh
  · unfold anec; rw [hfun]; exact integral_kernel (hC α) hh

lemma snecloc_of_onshell {C κ : ℝ} (hCκ : 4 * κ ≤ C) {g : Metric} {S : Stress}
    (hS : IsStressTensor g S) (hE : FieldEq g S) : S ∈ T_QEIloc C κ g := by
  refine ⟨hS, fun Γ hgeo hnull M ρ u₀ φ hρ hM hMκ hφ hs => ?_⟩
  have hcont := along_continuous hS hgeo
  have hRS : ∀ l, along (Ric g) Γ l = along S Γ l := along_ric_eq hE hnull
  have hM0 : 0 ≤ M := (abs_nonneg _).trans (hM u₀ (by simpa using hρ))
  have i2 := hφ.sq_integrable
  have iτ : Integrable (fun l => along S Γ l * (φ l) ^ 2) :=
    (hcont.mul (hφ.1.continuous.pow 2)).integrable_of_hasCompactSupport
      (cs_of_factor hφ.2 fun x h => by simp [h])
  have hpt : ∀ l, -M * (φ l) ^ 2 ≤ along S Γ l * (φ l) ^ 2 := fun l => by
    by_cases hl : |l - u₀| < ρ
    · have h1 := hM l hl
      rw [hRS] at h1
      exact mul_le_mul_of_nonneg_right (by linarith [neg_abs_le (along S Γ l)]) (sq_nonneg _)
    · rw [hs l (not_lt.mp hl)]; simp
  have hmono := integral_mono (f := fun l => -M * (φ l) ^ 2) (i2.const_mul _) iτ hpt
  rw [integral_const_mul] at hmono
  have hP := poincare hφ hρ hs
  have hA' : 0 ≤ ∫ l, (deriv φ l) ^ 2 := integral_nonneg fun u => sq_nonneg _
  have h1 : M * ∫ l, (φ l) ^ 2 ≤ M * (4 * ρ ^ 2 * ∫ l, (deriv φ l) ^ 2) :=
    mul_le_mul_of_nonneg_left hP hM0
  have h2 : M * (4 * ρ ^ 2 * ∫ l, (deriv φ l) ^ 2) ≤ C * ∫ l, (deriv φ l) ^ 2 := by
    have h3 : 4 * (M * ρ ^ 2) ≤ C := by linarith
    have e : M * (4 * ρ ^ 2 * ∫ l, (deriv φ l) ^ 2) = 4 * (M * ρ ^ 2) * ∫ l, (deriv φ l) ^ 2 := by ring
    rw [e]; exact mul_le_mul_of_nonneg_right h3 hA'
  linarith

/-- **Rung M6 (scale-restricted null QEIs) is false; the chart link of the cosh tube.**
`S` below is the cosh bounce's stress tensor `T^rad + T^Q` (`α > 0`, `β = 2α`, `ρr = 3/(4α)`,
`a = cosh (h t)`, `h = 1/√(2α)`).
(1) For every `v`, the translate `gamV α v` of `gamC α` is an affinely parametrised complete null
geodesic, achronal, with `S_kk = -2h²/(1+h²l²)²` along it, integrable, and ANEC integral `-π h`.
(2) On the tube `{gamV α v}`, in the chart `(u, v) ↦ gamV α v u`: `|S_kk| ≤ 2h²`, with equality at
the bounce; `S_kk` is jointly continuous; the line inequality `∫ S_kk φ² ≥ -C ∫ φ'²` holds on every
window of half-width `ρ` with `8h²ρ² ≤ C`; the double-smeared inequality holds with constant `C` on
every box `ρu × ρv` with `32 h² ρu³ ρv ≤ C`, for every boost; and the global double-smeared null
energy condition fails on every tube `|v| < r`, for every constant.
(3) If `4κ ≤ C`, every smooth symmetric conserved stress tensor solving the Einstein equation lies in
`T_QEIloc C κ`; hence `MC[T_QEIloc C κ, A_true]` is false. -/
theorem qei_cosh_chart_link :
    -- (1) the translated geodesics
    (∀ α : ℝ, 0 < α → ∀ v : ℝ,
      IsCompleteGeodesic (frw (aC α)) (gamV α v) ∧ IsNull (frw (aC α)) (gamV α v) ∧
      Achronal (frw (aC α)) (gamV α v) ∧
      (∀ l : ℝ, along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) l =
        -2 * hC α ^ 2 / (1 + (hC α * l) ^ 2) ^ 2) ∧
      Integrable (along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v)) ∧
      anec (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) = -π * hC α) ∧
    -- (2) the tube
    (∀ α : ℝ, 0 < α →
      (∀ u v : ℝ, |along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) u| ≤ 2 * hC α ^ 2) ∧
      along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α 0) 0 = -(2 * hC α ^ 2) ∧
      Continuous (fun p : ℝ × ℝ => along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α p.2) p.1) ∧
      (∀ (v C ρ u₀ : ℝ) (φ : ℝ → ℝ), 8 * hC α ^ 2 * ρ ^ 2 ≤ C → IsTest φ →
        (∀ u, ρ ≤ |u - u₀| → φ u = 0) →
        -(C * ∫ u, (deriv φ u) ^ 2) ≤
          ∫ u, along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) u * (φ u) ^ 2) ∧
      (∀ (C ρu ρv u₀ v₀ : ℝ) (φ ψ : ℝ → ℝ), 0 < ρu → 0 < ρv → 32 * hC α ^ 2 * ρu ^ 3 * ρv ≤ C →
        IsTest φ → IsTest ψ → (∀ u, ρu ≤ |u - u₀| → φ u = 0) → (∀ v, ρv ≤ |v - v₀| → ψ v = 0) →
        ∀ a : ℝ, 0 < a →
          -(C * dsQ a φ ψ) ≤ ∫ p : ℝ × ℝ,
            along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α p.2) p.1 * (φ p.1) ^ 2 * (ψ p.2) ^ 2) ∧
      (∀ r C : ℝ, 0 < r →
        ¬ DSNEC r (fun u v => along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) u) C)) ∧
    -- (3) rung M6, scale-restricted form
    (∀ C κ : ℝ, 4 * κ ≤ C →
      (∀ (g : Metric) (S : Stress), IsStressTensor g S → FieldEq g S → S ∈ T_QEIloc C κ g) ∧
      ¬ MC (T_QEIloc C κ) A_true) := by
  refine ⟨fun α hα v => gamV_facts hα v, fun α hα => ?_, fun C κ hCκ => ⟨fun g S hS hE => snecloc_of_onshell hCκ hS hE, ?_⟩⟩
  · have hh := hC_pos hα
    have hprof : ∀ u v : ℝ, along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) u =
        -2 * hC α ^ 2 / (1 + (hC α * u) ^ 2) ^ 2 := fun u v => (gamV_facts hα v).2.2.2.1 u
    have hpc : Continuous (fun u : ℝ => -2 * hC α ^ 2 / (1 + (hC α * u) ^ 2) ^ 2) := by
      refine Continuous.div continuous_const (by fun_prop) fun u => by positivity
    have hlow : ∀ u v : ℝ, -(2 * hC α ^ 2) ≤ along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) u :=
      fun u v => by rw [hprof]; exact neg_le_of_abs_le (profile_le _ _)
    have hcont : Continuous (fun p : ℝ × ℝ =>
        along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α p.2) p.1) := by
      have e : (fun p : ℝ × ℝ => along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α p.2) p.1) =
          fun p : ℝ × ℝ => -2 * hC α ^ 2 / (1 + (hC α * p.1) ^ 2) ^ 2 := funext fun p => hprof p.1 p.2
      rw [e]; exact hpc.comp continuous_fst
    refine ⟨fun u v => by rw [hprof]; exact profile_le _ _, by rw [hprof]; norm_num, hcont,
      fun v C ρ u₀ φ hCb hφ hs => ?_, fun C ρu ρv u₀ v₀ φ ψ hu hv hCb hφ hψ hsφ hsψ a ha => ?_,
      fun r C hr => ?_⟩
    · have hτc : Continuous (fun u => along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) u) := by
        have e : (fun u => along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) u) =
            fun u : ℝ => -2 * hC α ^ 2 / (1 + (hC α * u) ^ 2) ^ 2 := funext fun u => hprof u v
        rw [e]; exact hpc
      exact snec_local _ (2 * hC α ^ 2) C ρ u₀ hτc (by positivity) (fun u => hlow u v)
        (by nlinarith) φ hφ hs
    · exact dsnec_local (fun u v => along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) u)
        (2 * hC α ^ 2) C ρu ρv u₀ v₀ hcont (by positivity) hlow hu hv (by nlinarith) φ ψ hφ hψ hsφ hsψ a ha
    · have e : (fun u v => along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) u) =
          fun u _ => -2 * hC α ^ 2 / (1 + (hC α * u) ^ 2) ^ 2 := funext fun u => funext fun v => hprof u v
      rw [e]
      refine not_dsnec_profile r _ C hr (integrable_kernel (hC α) hh) ?_
      rw [integral_kernel (hC α) hh]; nlinarith [Real.pi_pos]
  · intro hMC
    obtain ⟨-, ha, hpos, hE, -, -, -, hgeo, hnull, -, -, hach, -, -, hint, -, hneg⟩ :=
      frw_cosh_tensor_counterexample.1 1 one_pos
    have hS : stress 1 (2 * 1) (3 / (4 * 1)) (aC 1) = Ein (frw (aC 1)) := by
      funext x i j; exact (hE x i j).symm
    have hST : IsStressTensor (frw (aC 1)) (stress 1 (2 * 1) (3 / (4 * 1)) (aC 1)) := by
      rw [hS]; exact isStressTensor_ein ha hpos
    exact absurd (hMC _ _ _ (isSpacetime_frw ha hpos) (snecloc_of_onshell hCκ hST hE) hE trivial
      hgeo hnull hach hint) (not_le.mpr hneg)

end MasterConjecture
