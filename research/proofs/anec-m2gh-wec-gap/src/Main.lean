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

section
variable {b f s : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
  (hf : ∀ t, HasDerivAt f (1 / b t) t) (hcos : ∀ t, 0 < Real.cos (f t))
  (hs : ∀ l, HasDerivAt s (1 / b (s l)) l)
include hpos hf hcos hs

include hb in
include hb in
end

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


/-- `horo_counter` with an arbitrary admissibility criterion satisfied by the witness. -/
lemma horo_counter_A {a η Hf : ℝ → ℝ} {m0 C : ℝ} {K : NNReal} (ha : ContDiff ℝ ∞ a) (hm : 0 < m0)
    (h1 : ∀ t, m0 ≤ a t) (hη : ∀ t, HasDerivAt η (1 / a t) t) (hL : LipschitzWith K η)
    (hq0 : ∀ t, 0 < deriv (hub a) t + 1 / a t ^ 2)
    (hH : ∀ t, HasDerivAt Hf (deriv (hub a) t + 1 / a t ^ 2) t) (hB : ∀ t, |Hf t| ≤ C)
    (T : MatterLaw) (A : Admissibility) (hmem : Ein (horo a) ∈ T (horo a))
    (hA : A (horo a) (Ein (horo a))) : ¬ MC T A := by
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
  have := hMC (horo a) (Ein (horo a)) _ (isSpacetime_horo ha hpos) hmem (fun x i j => rfl) hA
    (geodesic_curveO ha hpos hτ hξ) (null_curveO hpos hτ hξ)
    (achronal_horo hpos hη hL (τ := τ) (ξ := fun l => η (τ l)) (fun l => rfl))
    (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

/-! ### O. The asymptotically Milne open bounce `a = (3/2 + log cosh (μ t))/μ` -/

section
variable {T v : ℝ → ℝ} {μ t : ℝ} (hT : HasDerivAt T (μ * (1 - T t ^ 2)) t)
  (hv : HasDerivAt v (-(T t * v t ^ 2)) t)
include hT hv

end
section
variable {μ : ℝ} (hμ : 0 < μ)
include hμ

end

/-! ### P. The sign of the classical part (scalar inequalities) -/

/-! ### Q. Bounds along the profile and the witness -/

section
variable {μ : ℝ} (hμ : 0 < μ)
include hμ

end

/-! ### G3. The open cosh bounce under `A_gh` -/

section
variable {b0 c : ℝ} (hb0 : 0 < b0) (hc : 0 < c)
include hb0 hc

lemma horo_family_A (T : MatterLaw) (A : Admissibility)
    (hmem : Ein (horo (bA b0 c)) ∈ T (horo (bA b0 c)))
    (hA : A (horo (bA b0 c)) (Ein (horo (bA b0 c)))) : ¬ MC T A := by
  have hk : 0 < c ^ 2 + 1 / b0 ^ 2 := by positivity
  refine horo_counter_A (Hf := fun t => (c + 1 / (b0 ^ 2 * c)) * Th c t)
    (C := |c + 1 / (b0 ^ 2 * c)|) (bA_contDiff b0 c) hb0 (bA_ge hb0 c)
    (hasDerivAt_fA hb0 hc) (lipschitz_fA hb0 hc) (fun t => ?_)
    (fun t => ?_) (fun t => ?_) T A hmem hA
  · rw [YO_bA hb0 hc]
    exact mul_pos hk (by linarith [Th_sq_lt c t])
  · rw [YO_bA hb0 hc]
    refine ((hasDerivAt_Th c t).const_mul (c + 1 / (b0 ^ 2 * c))).congr_deriv ?_
    field_simp
  · rw [abs_mul]
    have := Th_abs c t
    exact mul_le_of_le_one_right (abs_nonneg _) this

lemma horo_family_wec_gh {α β : ℝ}
    (n0 : 0 ≤ 2 * (1 / b0 ^ 2 + c ^ 2) * (-2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 - 1))
    (n1 : 0 ≤ -2 * (1 / b0 ^ 2 + c ^ 2) * (2 * c ^ 2 * (α - β) + 1))
    (p0 : 0 ≤ 3 * (-(1 / b0 ^ 2) ^ 2 * (α + β) - 1 / b0 ^ 2 + α * (c ^ 2) ^ 2))
    (p1 : 0 ≤ -3 * (2 * (1 / b0 ^ 2) * c ^ 2 * (α - β) + 1 / b0 ^ 2 + 2 * α * (c ^ 2) ^ 2
      - c ^ 2))
    (p2 : 0 ≤ 3 * c ^ 2 * (1 - β * c ^ 2)) :
    ¬ MC (T_anomW α β) A_gh := by
  have hpos : ∀ t, 0 < bA b0 c t := fun t => lt_of_lt_of_le hb0 (bA_ge hb0 c t)
  refine horo_family_A hb0 hc _ _ (ein_horo_mem_anomW (bA_contDiff b0 c) hpos
    (confFlat_horo (bA_contDiff b0 c) hpos (hasDerivAt_fA hb0 hc)) (fun t => ?_) (fun t => ?_))
    (cauchyTime_horo hb0 (bA_ge hb0 c))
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

/-- **Gap G3: the weak-energy law on `α < 0`, `0 ≤ β < |α|` under chart global hyperbolicity.**
For every `α < 0` and `0 ≤ β < -α` the Master Conjecture fails for the conformal-anomaly model whose
classical part obeys the weak energy condition (`T_anomW α β`), restricted to spacetimes whose chart
time `x 0` is a Cauchy time function (`A_gh`). (Witness: the open FRW bounce `a = a₀ cosh (c t)` in the
horospheric chart, `c² = 1/(β - α)`, `1/a₀² = 5/(2(-α - β))`.) -/
theorem m2gh_wec_gap (α β : ℝ) (hα : α < 0) (h0 : 0 ≤ β) (h1 : β < -α) :
    ¬ MC (T_anomW α β) A_gh := by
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
  refine horo_family_wec_gh hb0 hc ?_ ?_ ?_ ?_ ?_
  all_goals simp only [e1, e2, e3]
  · rw [N0]; positivity
  · rw [N1]; positivity
  · rw [P0]; positivity
  · rw [P1]; positivity
  · rw [P2]
    have : 0 < -α := by linarith
    positivity

end MasterConjecture
