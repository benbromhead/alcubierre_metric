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

/-! ### Y. The open bounce `a = σ cosh (k t) / √G(1 − tanh² (k t))`, `k = h/σ` -/

/-- `G(1 − T²)` for the coefficient list `gv` of `G(v)`. -/
def GV (gv : List ℝ) (T : ℝ) : ℝ := pl gv (1 - T ^ 2)

/-- The scale factor of the open bounce. -/
def aV (σ h : ℝ) (gv : List ℝ) : ℝ → ℝ :=
  fun t => σ * Real.cosh (h / σ * t) / Real.sqrt (GV gv (Th (h / σ) t))

lemma hasDerivAt_GV (gv : List ℝ) (k t : ℝ) :
    HasDerivAt (fun t => GV gv (Th k t))
      (dpl gv (1 - Th k t ^ 2) * (-2 * Th k t) * (k * (1 - Th k t ^ 2))) t := by
  have h1 : HasDerivAt (fun T : ℝ => GV gv T) (dpl gv (1 - Th k t ^ 2) * (-2 * Th k t))
      (Th k t) := by
    have := (hasDerivAt_pl gv (1 - Th k t ^ 2)).comp (Th k t)
      ((hasDerivAt_pow 2 (Th k t)).const_sub 1)
    refine this.congr_deriv ?_
    simp <;> ring
  exact h1.comp t (hasDerivAt_Th k t)

section
variable {gv : List ℝ} (hgv : NonnegL gv) (hg0 : 0 < pl gv 0)
include hgv hg0

lemma GV_pos (k t : ℝ) : 0 < GV gv (Th k t) :=
  lt_of_lt_of_le hg0 (pl_mono hgv le_rfl (by nlinarith [Th_sq_lt k t]))

omit hg0 in
lemma GV_le (k t : ℝ) : GV gv (Th k t) ≤ pl gv 1 :=
  pl_mono hgv (by nlinarith [Th_sq_lt k t]) (by nlinarith [sq_nonneg (Th k t)])

lemma hasDerivAt_ratGV (p : List ℝ) (n m : ℕ) (k t : ℝ) :
    HasDerivAt (fun t => k ^ n * (pl p (Th k t) / GV gv (Th k t) ^ (m + 1)))
      (k ^ (n + 1) * ((dpl p (Th k t) * GV gv (Th k t) - ((m : ℝ) + 1) * pl p (Th k t)
        * (dpl gv (1 - Th k t ^ 2) * (-2 * Th k t))) * (1 - Th k t ^ 2)
        / GV gv (Th k t) ^ (m + 2))) t := by
  have hG := GV_pos hgv hg0 k t
  have hP := (hasDerivAt_pl p (Th k t)).comp t (hasDerivAt_Th k t)
  have hGm := (hasDerivAt_GV gv k t).pow (m + 1)
  have key := (hP.div hGm (pow_ne_zero _ hG.ne')).const_mul (k ^ n)
  refine key.congr_deriv ?_
  simp only [Function.comp_apply, Pi.div_apply, Pi.pow_apply, Nat.add_sub_cancel, Nat.cast_add,
    Nat.cast_one]
  field_simp
  ring

lemma deriv_ratGV (p p' : List ℝ) (n m : ℕ) (k : ℝ)
    (hp' : ∀ T, pl p' T = (dpl p T * GV gv T - ((m : ℝ) + 1) * pl p T
      * (dpl gv (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2)) :
    deriv (fun t => k ^ n * (pl p (Th k t) / GV gv (Th k t) ^ (m + 1))) =
      fun t => k ^ (n + 1) * (pl p' (Th k t) / GV gv (Th k t) ^ (m + 1 + 1)) := by
  funext t
  rw [(hasDerivAt_ratGV hgv hg0 p n m k t).deriv, hp']

variable {σ h : ℝ} (hσ : 0 < σ) (hh : 0 < h)
include hσ hh

lemma aV_pos (t : ℝ) : 0 < aV σ h gv t := by
  have := GV_pos hgv hg0 (h / σ) t
  have := Real.cosh_pos (h / σ * t)
  unfold aV
  positivity

lemma u_aV (t : ℝ) :
    1 / aV σ h gv t ^ 2 = (1 - Th (h / σ) t ^ 2) * GV gv (Th (h / σ) t) / σ ^ 2 := by
  have hG := GV_pos hgv hg0 (h / σ) t
  have hc := (Real.cosh_pos (h / σ * t)).ne'
  rw [one_sub_Th_sq]
  unfold aV
  rw [div_pow, mul_pow, Real.sq_sqrt hG.le]
  field_simp

lemma hasDerivAt_aV (t : ℝ) :
    HasDerivAt (aV σ h gv) (aV σ h gv t * (h / σ * (Th (h / σ) t * (GV gv (Th (h / σ) t)
      + (1 - Th (h / σ) t ^ 2) * dpl gv (1 - Th (h / σ) t ^ 2)) / GV gv (Th (h / σ) t)))) t := by
  have hG := GV_pos hgv hg0 (h / σ) t
  have hs := Real.sqrt_pos.mpr hG
  have hc := (Real.cosh_pos (h / σ * t)).ne'
  have key := ((hasDerivAt_cosh_mul (h / σ) t).const_mul σ).div
    ((hasDerivAt_GV gv (h / σ) t).sqrt hG.ne') hs.ne'
  refine key.congr_deriv ?_
  have hs' : Real.sinh (h / σ * t) = Th (h / σ) t * Real.cosh (h / σ * t) := by
    unfold Th; field_simp
  rw [hs']
  unfold aV
  have hq2 := Real.sq_sqrt hG.le
  generalize Th (h / σ) t = T at *
  generalize √(GV gv T) = q at *
  rw [← hq2]
  field_simp
  ring

lemma hub_aV (p0 : List ℝ)
    (hp0 : ∀ T, pl p0 T = T * (GV gv T + (1 - T ^ 2) * dpl gv (1 - T ^ 2))) :
    hub (aV σ h gv) = fun t => (h / σ) ^ 1 * (pl p0 (Th (h / σ) t) / GV gv (Th (h / σ) t) ^ (0 + 1)) := by
  funext t
  have ha := (aV_pos hgv hg0 hσ hh t).ne'
  simp only [hub, (hasDerivAt_aV hgv hg0 hσ hh t).deriv, hp0, zero_add, pow_one]
  field_simp

end
def gvW1 : List ℝ := [(227/200 : ℝ), (212 : ℝ), (8181 : ℝ)]

def p0W1 : List ℝ := [(0 : ℝ), (4993627/200 : ℝ), (0 : ℝ), (-49510 : ℝ), (0 : ℝ), (24543 : ℝ)]

def p1W1 : List ℝ := [(8383435835529/40000 : ℝ), (0 : ℝ), (-41701795917929/40000 : ℝ), (0 : ℝ), (51770777032/25 : ℝ), (0 : ℝ), (-102657890761/50 : ℝ), (0 : ℝ), (1016072019 : ℝ), (0 : ℝ), (-200786283 : ℝ)]

def p2W1 : List ℝ := [(0 : ℝ), (-14431274720285930883/4000000 : ℝ), (0 : ℝ), (99455621290529367283/4000000 : ℝ), (0 : ℝ), (-1469772620908893899/20000 : ℝ), (0 : ℝ), (2415142178713163917/20000 : ℝ), (0 : ℝ), (-11914657858827077/100 : ℝ), (0 : ℝ), (7058900518214841/100 : ℝ), (0 : ℝ), (-23252256289098 : ℝ), (0 : ℝ), (3285265162446 : ℝ)]

def p3W1 : List ℝ := [(-24227613644833468486514241/800000000 : ℝ), (0 : ℝ), (71487503350940272073630841/200000000 : ℝ), (0 : ℝ), (-1480452910569352756357006323/800000000 : ℝ), (0 : ℝ), (5570268404875082819414323/1000000 : ℝ), (0 : ℝ), (-21682004689809314660899753/2000000 : ℝ), (0 : ℝ), (17870817184070866794683/1250 : ℝ), (0 : ℝ), (-64826882841777680278023/5000 : ℝ), (0 : ℝ), (199917897691509849663/25 : ℝ), (0 : ℝ), (-160706128997073810447/50 : ℝ), (0 : ℝ), (760906834804442952 : ℝ), (0 : ℝ), (-80630262881912178 : ℝ)]

def NPW1 (w r : ℝ) : ℝ := 497555434533329317598926927126843759203*r/42320000000000 + w^13*(-5329860339546342108001440000*r/529 - 5329860339546342108001440000/529) + w^12*(70116882904739649110580000000*r/529 + 70116882904739649110580000000/529) + w^11*(-425732542178455091155709900592*r/529 - 425730681124910787515462288208/529) + w^10*(1579685591795688062039442215628*r/529 + 1579665969211152599051579909172/529) + w^9*(-39964301851715992121630092598854323*r/5290000 - 7992672856572324885511560978022479/1058000) + w^8*(18198906778849449327612749918684559*r/1322500 + 18198237119502771210780142278882453/1322500) + w^7*(-88398702364663746580337204912030727961*r/4761000000 - 17678825669120004258056702907792646253/952200000) + w^6*(4472741998331993068758226391539085711*r/238050000 + 89448791714114815979449981684963238653/4761000000) + w^5*(-754360529110879548796077283326131535681*r/52900000000 - 3394338186393659525031186017968495007911/238050000000) + w^4*(424092919984311606155539622720894756013*r/52900000000 + 20354437152920814133496939175412465021/2539200000) + w^3*(-68664710365227461730167605536274808445783*r/21160000000000 - 68656888785929568674042279658211744140427/21160000000000) + w^2*(4737536627482287691142212501250485704219*r/5290000000000 + 3789549371423043077275445587976713462899/4232000000000) + w*(-1278407620414827927226143336993781633078329*r/8464000000000000 - 1278232658402608794456383006105435653334613/8464000000000000) + 49748382639231828357418023560693084443971/4232000000000000

def RPW1 (w r : ℝ) : ℝ := 7463016752727410786003682061674483363*r/846400000000 + w^14*(3997395254659756581001080000*r/529 + 3997395254659756581001080000/529) + w^13*(-56585057433214493413936080000*r/529 - 56585057433214493413936080000/529) + w^12*(371887417759935612132263852766*r/529 + 371885324074698270536985288834/529) + w^11*(-1504067299092776479130734837698*r/529 - 1504043544830181893497011557502/529) + w^10*(167284177306756135788568548443932107*r/21160000 + 33455851832700652878757030826713671/4232000) + w^9*(-8457044014095645880099061282606589*r/529000 - 42283301798619399291890451036555087/2645000) + w^8*(76957921095704482130924687307568465469*r/3174000000 + 669157415243791393191809566854148979/27600000) + w^7*(-8892742198569115901233264251327932299*r/317400000 - 88920302257792364794196495048192471299/3174000000) + w^6*(31469661527804299069808702415268624586123*r/1269600000000 + 31466619841230049091942514413602631145973/1269600000000) + w^5*(-353537496838687405544373570466290489597*r/21160000000 - 10604944167478104715425422675656135778719/634800000000) + w^4*(357452794338846703860033760352844327989883*r/42320000000000 + 357408820037975179709139125577936190006783/42320000000000) + w^3*(-13142143644733789608839884963711347600801*r/4232000000000 - 131404260879991570462216552778980985620623/42320000000000) + w^2*(26574989810839762522939083540579001129493787*r/33856000000000000 + 26571447617170370200519299846466424302861839/33856000000000000) + w*(-10334109427846600960157736408932158729209*r/84640000000000 - 1033276824549027878853328437786619685654313/8464000000000000) + 298485106572454710612040528238825265907413/33856000000000000

def hW1 : ℝ := 69/200

lemma plE_p0W1 (T : ℝ) : pl p0W1 T = 24543*T^5 - 49510*T^3 + 4993627*T/200 := by
  simp only [pl, p0W1]
  ring

lemma plE_p1W1 (T : ℝ) : pl p1W1 T = -200786283*T^10 + 1016072019*T^8 - 102657890761*T^6/50 + 51770777032*T^4/25 - 41701795917929*T^2/40000 + 8383435835529/40000 := by
  simp only [pl, p1W1]
  ring

lemma plE_p2W1 (T : ℝ) : pl p2W1 T = 3285265162446*T^15 - 23252256289098*T^13 + 7058900518214841*T^11/100 - 11914657858827077*T^9/100 + 2415142178713163917*T^7/20000 - 1469772620908893899*T^5/20000 + 99455621290529367283*T^3/4000000 - 14431274720285930883*T/4000000 := by
  simp only [pl, p2W1]
  ring

lemma plE_p3W1 (T : ℝ) : pl p3W1 T = -80630262881912178*T^20 + 760906834804442952*T^18 - 160706128997073810447*T^16/50 + 199917897691509849663*T^14/25 - 64826882841777680278023*T^12/5000 + 17870817184070866794683*T^10/1250 - 21682004689809314660899753*T^8/2000000 + 5570268404875082819414323*T^6/1000000 - 1480452910569352756357006323*T^4/800000000 + 71487503350940272073630841*T^2/200000000 - 24227613644833468486514241/800000000 := by
  simp only [pl, p3W1]
  ring

lemma GVE_W1 (T : ℝ) : GV gvW1 T = 8181*T^4 - 16574*T^2 + 1678827/200 := by
  simp only [GV, pl, gvW1]
  ring

lemma NPW1_c0 (w r : ℝ) :
    NPW1 w r * ((1/2) ^ 13 * (1)) =
      (99503926092564760117310716273377460364271/4232000000000000 * (2 - r) + 149259469545897691877203408986061836284571/4232000000000000 * (r - 1)) * (w - 0) ^ 0 * (1/2 - w) ^ 13 +
      (52351277559918616088352618062328213050583/338560000000000 * (2 - r) + 3926444517154415328705907587182216567306421/16928000000000000 * (r - 1)) * (w - 0) ^ 1 * (1/2 - w) ^ 12 +
      (993140033559979715824980368635032777871431/2116000000000000 * (2 - r) + 119179876829276074618864130325127964765403/169280000000000 * (r - 1)) * (w - 0) ^ 2 * (1/2 - w) ^ 11 +
      (3684359635081291108704275932873735195966763/4232000000000000 * (2 - r) + 11053364294440390340121796705296536203034719/8464000000000000 * (r - 1)) * (w - 0) ^ 3 * (1/2 - w) ^ 10 +
      (2795770357695005565042651355518832205327323/2539200000000000 * (2 - r) + 1048440243009356503013491738610076058142029/634800000000000 * (r - 1)) * (w - 0) ^ 4 * (1/2 - w) ^ 9 +
      (76373299458578407602647628622350536366864681/76176000000000000 * (2 - r) + 229125315660771013297662590276441343596843767/152352000000000000 * (r - 1)) * (w - 0) ^ 5 * (1/2 - w) ^ 8 +
      (143094228865546575431065451320235942937651/211600000000000 * (2 - r) + 19318130851821351522455910510391662081116551/19044000000000000 * (r - 1)) * (w - 0) ^ 6 * (1/2 - w) ^ 7 +
      (2171629287997939880808311320538007814245551/6348000000000000 * (2 - r) + 3909002181993840790666828590644827137812333/7617600000000000 * (r - 1)) * (w - 0) ^ 7 * (1/2 - w) ^ 6 +
      (4943544679507295107932854363936359143482249/38088000000000000 * (2 - r) + 7415414795752510829532321581352909400634171/38088000000000000 * (r - 1)) * (w - 0) ^ 8 * (1/2 - w) ^ 5 +
      (185243446571957342921282541686640942383431/5078400000000000 * (2 - r) + 1667203295084417231756149713039397745893247/30470400000000000 * (r - 1)) * (w - 0) ^ 9 * (1/2 - w) ^ 4 +
      (15618078910862285509257207560162499387723/2116000000000000 * (2 - r) + 421688214461731396291731602893975839540359/38088000000000000 * (r - 1)) * (w - 0) ^ 10 * (1/2 - w) ^ 3 +
      (7756976955139287835149865945551551738471/7617600000000000 * (2 - r) + 116353675640987929892456828578470189413447/76176000000000000 * (r - 1)) * (w - 0) ^ 11 * (1/2 - w) ^ 2 +
      (1089987658998197831193209845855479447241/12696000000000000 * (2 - r) + 490485337653730495055588402267400698639/3808800000000000 * (r - 1)) * (w - 0) ^ 12 * (1/2 - w) ^ 1 +
      (84827666687097431991742935913264726013/25392000000000000 * (2 - r) + 763425803933352161241070198765765004017/152352000000000000 * (r - 1)) * (w - 0) ^ 13 * (1/2 - w) ^ 0 := by
  simp only [NPW1]
  ring

lemma NPW1_p0 {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1/2) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    0 ≤ NPW1 w r := by
  have hp : (0 : ℝ) < (1/2) ^ 13 * (1) := by norm_num
  have hx : 0 ≤ w - 0 := by linarith
  have hy : 0 ≤ 1/2 - w := by linarith
  have hu : 0 ≤ 2 - r := by linarith
  have hv : 0 ≤ r - 1 := by linarith
  have hR : 0 ≤ NPW1 w r * ((1/2) ^ 13 * (1)) := by
    rw [NPW1_c0 w r]
    generalize w - 0 = x at *
    generalize 1/2 - w = y at *
    generalize 2 - r = u at *
    generalize r - 1 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW1_c1 (w r : ℝ) :
    NPW1 w r * ((1/4) ^ 13 * (1)) =
      (84827666687097431991742935913264726013/25392000000000000 * (2 - r) + 763425803933352161241070198765765004017/152352000000000000 * (r - 1)) * (w - 1/2) ^ 0 * (3/4 - w) ^ 13 +
      (45132147312016167411662192356254616801/2031360000000000 * (2 - r) + 10154192847251514486178201661168807211103/304704000000000000 * (r - 1)) * (w - 1/2) ^ 1 * (3/4 - w) ^ 12 +
      (324679707043895915443374309126054215063/4761000000000000 * (2 - r) + 15583344855454291024024409356362601401667/152352000000000000 * (r - 1)) * (w - 1/2) ^ 2 * (3/4 - w) ^ 11 +
      (6496105350720395534526104383660332382303/50784000000000000 * (2 - r) + 2338321697789866143179879115989259044827/12188160000000000 * (r - 1)) * (w - 1/2) ^ 3 * (3/4 - w) ^ 10 +
      (830771602673079981219449519854950932923/5078400000000000 * (2 - r) + 7475735410826174879674908667378121436923/30470400000000000 * (r - 1)) * (w - 1/2) ^ 4 * (3/4 - w) ^ 9 +
      (45897016335430710456087780783441583191787/304704000000000000 * (2 - r) + 68830812840712287917307897286403647220953/304704000000000000 * (r - 1)) * (w - 1/2) ^ 5 * (3/4 - w) ^ 8 +
      (347816258905514905408418114439343835873/3385600000000000 * (2 - r) + 93884579987202156946124730234545777292337/609408000000000000 * (r - 1)) * (w - 1/2) ^ 6 * (3/4 - w) ^ 7 +
      (3558269819186462343953852157613061764147/67712000000000000 * (2 - r) + 96040055916029998502130822728251769650807/1218816000000000000 * (r - 1)) * (w - 1/2) ^ 7 * (3/4 - w) ^ 6 +
      (24570902492062248734834821561320333980909/1218816000000000000 * (2 - r) + 14736238414698494012954183841317952105947/487526400000000000 * (r - 1)) * (w - 1/2) ^ 8 * (3/4 - w) ^ 5 +
      (310315639985873422903121958006207891907/54169600000000000 * (2 - r) + 930462283931711211662699886666365952149/108339200000000000 * (r - 1)) * (w - 1/2) ^ 9 * (3/4 - w) ^ 4 +
      (39679850050628389159231208083734766259/33856000000000000 * (2 - r) + 7435316464198026992596327412093630377/4232000000000000 * (r - 1)) * (w - 1/2) ^ 10 * (3/4 - w) ^ 3 +
      (4427956523554655082900919597363146339/27084800000000000 * (2 - r) + 66369950441964092716014545315341347261/270848000000000000 * (r - 1)) * (w - 1/2) ^ 11 * (3/4 - w) ^ 2 +
      (1887230471584278980934073755711694827/135424000000000000 * (2 - r) + 5656735810744316420804778825072369513/270848000000000000 * (r - 1)) * (w - 1/2) ^ 12 * (3/4 - w) ^ 1 +
      (148491685624721962469146693942774311/270848000000000000 * (2 - r) + 89004030644105223378123242455796421/108339200000000000 * (r - 1)) * (w - 1/2) ^ 13 * (3/4 - w) ^ 0 := by
  simp only [NPW1]
  ring

lemma NPW1_p1 {w r : ℝ} (h0 : 1/2 ≤ w) (h1 : w ≤ 3/4) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    0 ≤ NPW1 w r := by
  have hp : (0 : ℝ) < (1/4) ^ 13 * (1) := by norm_num
  have hx : 0 ≤ w - 1/2 := by linarith
  have hy : 0 ≤ 3/4 - w := by linarith
  have hu : 0 ≤ 2 - r := by linarith
  have hv : 0 ≤ r - 1 := by linarith
  have hR : 0 ≤ NPW1 w r * ((1/4) ^ 13 * (1)) := by
    rw [NPW1_c1 w r]
    generalize w - 1/2 = x at *
    generalize 3/4 - w = y at *
    generalize 2 - r = u at *
    generalize r - 1 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW1_c2 (w r : ℝ) :
    NPW1 w r * ((1/8) ^ 13 * (1)) =
      (148491685624721962469146693942774311/270848000000000000 * (2 - r) + 89004030644105223378123242455796421/108339200000000000 * (r - 1)) * (w - 3/4) ^ 0 * (7/8 - w) ^ 13 +
      (80668591847823942977142942093792339/21667840000000000 * (2 - r) + 6042314354111885717124474628735563069/1083392000000000000 * (r - 1)) * (w - 3/4) ^ 1 * (7/8 - w) ^ 12 +
      (1580016823754160231887108088777125271/135424000000000000 * (2 - r) + 147886992465416942153506235333271591/8464000000000000 * (r - 1)) * (w - 3/4) ^ 2 * (7/8 - w) ^ 11 +
      (1512807766249644653766404728142810527/67712000000000000 * (2 - r) + 9058731359808589432368201818554316521/270848000000000000 * (r - 1)) * (w - 3/4) ^ 3 * (7/8 - w) ^ 10 +
      (12639694990863453956350641872310961223/433356800000000000 * (2 - r) + 1644642942638587722422902284164007383/37683200000000000 * (r - 1)) * (w - 3/4) ^ 4 * (7/8 - w) ^ 9 +
      (1069139440093698507352753177238507394343/39002112000000000000 * (2 - r) + 127919898153954482309586261867280804781/3120168960000000000 * (r - 1)) * (w - 3/4) ^ 5 * (7/8 - w) ^ 8 +
      (6201861264942846766017271896749430589/325017600000000000 * (2 - r) + 1112416541361984640659480109299318902903/39002112000000000000 * (r - 1)) * (w - 3/4) ^ 6 * (7/8 - w) ^ 7 +
      (21582712554018493980681937589246325727/2166784000000000000 * (2 - r) + 36269397967278188852560382190115057741/2437632000000000000 * (r - 1)) * (w - 3/4) ^ 7 * (7/8 - w) ^ 6 +
      (2433198881088656870480608811873971630979/624033792000000000000 * (2 - r) + 7263937371983311490421401928547513622941/1248067584000000000000 * (r - 1)) * (w - 3/4) ^ 8 * (7/8 - w) ^ 5 +
      (31353105170149295547789792927461449267/27734835200000000000 * (2 - r) + 841711007247296330426730948499297787189/499227033600000000000 * (r - 1)) * (w - 3/4) ^ 9 * (7/8 - w) ^ 4 +
      (6134900176023196775876898383571976781/26001408000000000000 * (2 - r) + 10969948686811414145997349849113025807/31201689600000000000 * (r - 1)) * (w - 3/4) ^ 10 * (7/8 - w) ^ 3 +
      (4189944264370390363272834791229239801/124806758400000000000 * (2 - r) + 62371773914565206130593152531980247733/1248067584000000000000 * (r - 1)) * (w - 3/4) ^ 11 * (7/8 - w) ^ 2 +
      (303556501656723136956955990567824193/104005632000000000000 * (2 - r) + 2708259783878746069015071980169333473/624033792000000000000 * (r - 1)) * (w - 3/4) ^ 12 * (7/8 - w) ^ 1 +
      (6089202952803160437542521036692331/52002816000000000000 * (2 - r) + 13565135275252154489810849306411453/78004224000000000000 * (r - 1)) * (w - 3/4) ^ 13 * (7/8 - w) ^ 0 := by
  simp only [NPW1]
  ring

lemma NPW1_p2 {w r : ℝ} (h0 : 3/4 ≤ w) (h1 : w ≤ 7/8) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    0 ≤ NPW1 w r := by
  have hp : (0 : ℝ) < (1/8) ^ 13 * (1) := by norm_num
  have hx : 0 ≤ w - 3/4 := by linarith
  have hy : 0 ≤ 7/8 - w := by linarith
  have hu : 0 ≤ 2 - r := by linarith
  have hv : 0 ≤ r - 1 := by linarith
  have hR : 0 ≤ NPW1 w r * ((1/8) ^ 13 * (1)) := by
    rw [NPW1_c2 w r]
    generalize w - 3/4 = x at *
    generalize 7/8 - w = y at *
    generalize 2 - r = u at *
    generalize r - 1 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW1_c3 (w r : ℝ) :
    NPW1 w r * ((1/16) ^ 13 * (1)) =
      (6089202952803160437542521036692331/52002816000000000000 * (2 - r) + 13565135275252154489810849306411453/78004224000000000000 * (r - 1)) * (w - 7/8) ^ 0 * (15/16 - w) ^ 13 +
      (1371210629295387017370885202353421/1664090112000000000 * (2 - r) + 1524062421999926131805913003431039863/1248067584000000000000 * (r - 1)) * (w - 7/8) ^ 1 * (15/16 - w) ^ 12 +
      (290302723409285989544342487243146507/108527616000000000000 * (2 - r) + 19740668886927688391063429369401677773/4992270336000000000000 * (r - 1)) * (w - 7/8) ^ 2 * (15/16 - w) ^ 11 +
      (8825909970182828662940399435809953451/1664090112000000000000 * (2 - r) + 78057561988199098004884580655406818041/9984540672000000000000 * (r - 1)) * (w - 7/8) ^ 3 * (15/16 - w) ^ 10 +
      (3179970800084509334735972410293768601/443757363200000000000 * (2 - r) + 16819032050757921764231066601941062087/1597526507520000000000 * (r - 1)) * (w - 7/8) ^ 4 * (15/16 - w) ^ 9 +
      (278249464150972356431114570806900831841/39938162688000000000000 * (2 - r) + 814542297795544884933398293400017904659/79876325376000000000000 * (r - 1)) * (w - 7/8) ^ 5 * (15/16 - w) ^ 8 +
      (1668847500703349362232526938024644103/332818022400000000000 * (2 - r) + 145940461679585806971551763101583010871/19969081344000000000000 * (r - 1)) * (w - 7/8) ^ 6 * (15/16 - w) ^ 7 +
      (9002399639825361594076000478032824211/3328180224000000000000 * (2 - r) + 156700612617146342055429380471099956103/39938162688000000000000 * (r - 1)) * (w - 7/8) ^ 7 * (15/16 - w) ^ 6 +
      (174706289717594402707541033162705898787/159752650752000000000000 * (2 - r) + 504122996830090891324801843863419203109/319505301504000000000000 * (r - 1)) * (w - 7/8) ^ 8 * (15/16 - w) ^ 5 +
      (6971390610241240916569671489231121303/21300353433600000000000 * (2 - r) + 799823961522437347256195540826432281/1704028274688000000000 * (r - 1)) * (w - 7/8) ^ 9 * (15/16 - w) ^ 4 +
      (5003712323381625914834603284660280567/71001178112000000000000 * (2 - r) + 14255723574749097659315936180752499563/142002356224000000000000 * (r - 1)) * (w - 7/8) ^ 10 * (15/16 - w) ^ 3 +
      (293629407284050304377017094886184471/28400471244800000000000 * (2 - r) + 4151601954205793938568660826485049471/284004712448000000000000 * (r - 1)) * (w - 7/8) ^ 11 * (15/16 - w) ^ 2 +
      (526113148343918868544182010466292477/568009424896000000000000 * (2 - r) + 1475406702734504574442582944976085271/1136018849792000000000000 * (r - 1)) * (w - 7/8) ^ 12 * (15/16 - w) ^ 1 +
      (43476035669391505555606150800982161/1136018849792000000000000 * (2 - r) + 120801824881325295522215669449927587/2272037699584000000000000 * (r - 1)) * (w - 7/8) ^ 13 * (15/16 - w) ^ 0 := by
  simp only [NPW1]
  ring

lemma NPW1_p3 {w r : ℝ} (h0 : 7/8 ≤ w) (h1 : w ≤ 15/16) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    0 ≤ NPW1 w r := by
  have hp : (0 : ℝ) < (1/16) ^ 13 * (1) := by norm_num
  have hx : 0 ≤ w - 7/8 := by linarith
  have hy : 0 ≤ 15/16 - w := by linarith
  have hu : 0 ≤ 2 - r := by linarith
  have hv : 0 ≤ r - 1 := by linarith
  have hR : 0 ≤ NPW1 w r * ((1/16) ^ 13 * (1)) := by
    rw [NPW1_c3 w r]
    generalize w - 7/8 = x at *
    generalize 15/16 - w = y at *
    generalize 2 - r = u at *
    generalize r - 1 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW1_c4 (w r : ℝ) :
    NPW1 w r * ((1/32) ^ 13 * (1)) =
      (43476035669391505555606150800982161/1136018849792000000000000 * (2 - r) + 120801824881325295522215669449927587/2272037699584000000000000 * (r - 1)) * (w - 15/16) ^ 0 * (31/32 - w) ^ 13 +
      (25733563776737239183211034412228773/90881507983360000000000 * (2 - r) + 1760457764902677376481245218595005351/4544075399168000000000000 * (r - 1)) * (w - 15/16) ^ 1 * (31/32 - w) ^ 12 +
      (2192603325256345269967548452081898759/2272037699584000000000000 * (2 - r) + 1178641410345237960527871452745142233/908815079833600000000000 * (r - 1)) * (w - 15/16) ^ 2 * (31/32 - w) ^ 11 +
      (9115473823652988605105690373213898607/4544075399168000000000000 * (2 - r) + 23989933799673267408916170080382296101/9088150798336000000000000 * (r - 1)) * (w - 15/16) ^ 3 * (31/32 - w) ^ 10 +
      (30946951008560793425655592500702930413/10905780958003200000000000 * (2 - r) + 79460658592800237435846002258901402727/21811561916006400000000000 * (r - 1)) * (w - 15/16) ^ 4 * (31/32 - w) ^ 9 +
      (943890019584728245837079690318961030911/327173428740096000000000000 * (2 - r) + 2354515894202663511461004758631654289117/654346857480192000000000000 * (r - 1)) * (w - 15/16) ^ 5 * (31/32 - w) ^ 8 +
      (1028579113040405926179210201075717389/474164389478400000000000 * (2 - r) + 855730640161708184779203724614781221559/327173428740096000000000000 * (r - 1)) * (w - 15/16) ^ 6 * (31/32 - w) ^ 7 +
      (133246772142288961231741896617613109399/109057809580032000000000000 * (2 - r) + 185307201883407268410191057978910483131/130869371496038400000000000 * (r - 1)) * (w - 15/16) ^ 7 * (31/32 - w) ^ 6 +
      (1349890378776688382932118510163342712079/2617387429920768000000000000 * (2 - r) + 129890194785282896613852839196837245099/227598906949632000000000000 * (r - 1)) * (w - 15/16) ^ 8 * (31/32 - w) ^ 5 +
      (56273728796603228554808645980620996701/348984990656102400000000000 * (2 - r) + 354051284262305751374509282328793262997/2093909943936614400000000000 * (r - 1)) * (w - 15/16) ^ 9 * (31/32 - w) ^ 4 +
      (63392105804639177773984201794301874221/1744924953280512000000000000 * (2 - r) + 374763520135424622310058635020172356701/10469549719683072000000000000 * (r - 1)) * (w - 15/16) ^ 10 * (31/32 - w) ^ 3 +
      (11708305913244168060840724631149496339/2093909943936614400000000000 * (2 - r) + 107415396020353701121681307708557182293/20939099439366144000000000000 * (r - 1)) * (w - 15/16) ^ 11 * (31/32 - w) ^ 2 +
      (2455437395310781751001081133289639917/4653133208748032000000000000 * (2 - r) + 7481401370104651438077792329360765747/16751279551492915200000000000 * (r - 1)) * (w - 15/16) ^ 12 * (31/32 - w) ^ 1 +
      (644892808415022109988927415731073443/27918799252488192000000000000 * (2 - r) + 2995836605934704087033543966309200507/167512795514929152000000000000 * (r - 1)) * (w - 15/16) ^ 13 * (31/32 - w) ^ 0 := by
  simp only [NPW1]
  ring

lemma NPW1_p4 {w r : ℝ} (h0 : 15/16 ≤ w) (h1 : w ≤ 31/32) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    0 ≤ NPW1 w r := by
  have hp : (0 : ℝ) < (1/32) ^ 13 * (1) := by norm_num
  have hx : 0 ≤ w - 15/16 := by linarith
  have hy : 0 ≤ 31/32 - w := by linarith
  have hu : 0 ≤ 2 - r := by linarith
  have hv : 0 ≤ r - 1 := by linarith
  have hR : 0 ≤ NPW1 w r * ((1/32) ^ 13 * (1)) := by
    rw [NPW1_c4 w r]
    generalize w - 15/16 = x at *
    generalize 31/32 - w = y at *
    generalize 2 - r = u at *
    generalize r - 1 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW1_c5 (w r : ℝ) :
    NPW1 w r * ((1/64) ^ 13 * (1)) =
      (644892808415022109988927415731073443/27918799252488192000000000000 * (2 - r) + 2995836605934704087033543966309200507/167512795514929152000000000000 * (r - 1)) * (w - 31/32) ^ 0 * (63/64 - w) ^ 13 +
      (138909268750948957114155765516986997/744501313399685120000000000 * (2 - r) + 42023613930406945013530291392451162303/335025591029858304000000000000 * (r - 1)) * (w - 31/32) ^ 1 * (63/64 - w) ^ 12 +
      (117676529445208355710804774201966929151/167512795514929152000000000000 * (2 - r) + 134547986145658680181496543723820272669/335025591029858304000000000000 * (r - 1)) * (w - 31/32) ^ 2 * (63/64 - w) ^ 11 +
      (61010716441063612525469325704670144047/37225065669984256000000000000 * (2 - r) + 105577435981273855705386714617303619601/134010236411943321600000000000 * (r - 1)) * (w - 31/32) ^ 3 * (63/64 - w) ^ 10 +
      (237136955078541209750251414878761551373/89340157607962214400000000000 * (2 - r) + 582243393014677924343482149455006738933/536040945647773286400000000000 * (r - 1)) * (w - 31/32) ^ 4 * (63/64 - w) ^ 9 +
      (8474390198883016882047662081797799003231/2680204728238866432000000000000 * (2 - r) + 6221750965631863254352951093888990680733/5360409456477732864000000000000 * (r - 1)) * (w - 31/32) ^ 5 * (63/64 - w) ^ 8 +
      (255174037588739802092055021866085557947/89340157607962214400000000000 * (2 - r) + 2766857508101378144238522607498491252223/2680204728238866432000000000000 * (r - 1)) * (w - 31/32) ^ 6 * (63/64 - w) ^ 7 +
      (1770394589777631142925635310307049504679/893401576079622144000000000000 * (2 - r) + 4190080965099543938567503050214700738623/5360409456477732864000000000000 * (r - 1)) * (w - 31/32) ^ 7 * (63/64 - w) ^ 6 +
      (22604009056778319949816283756021426129759/21441637825910931456000000000000 * (2 - r) + 167381363529856663132818931173131842529/343066205214574903296000000000 * (r - 1)) * (w - 31/32) ^ 8 * (63/64 - w) ^ 5 +
      (1210323972441652595017175675986059172621/2858885043454790860800000000000 * (2 - r) + 1352774229951407735960160432243136806887/5717770086909581721600000000000 * (r - 1)) * (w - 31/32) ^ 9 * (63/64 - w) ^ 4 +
      (591918015602922612625200160415066611247/4764808405757984768000000000000 * (2 - r) + 796830697609963164531427516267690602541/9529616811515969536000000000000 * (r - 1)) * (w - 31/32) ^ 10 * (63/64 - w) ^ 3 +
      (47862761928469193208570180323669392731/1905923362303193907200000000000 * (2 - r) + 381246779591273228713108053594375314229/19059233623031939072000000000000 * (r - 1)) * (w - 31/32) ^ 11 * (63/64 - w) ^ 2 +
      (119001737396545170824989174407019394157/38118467246063878144000000000000 * (2 - r) + 219460681847367345759986202524886276423/76236934492127756288000000000000 * (r - 1)) * (w - 31/32) ^ 12 * (63/64 - w) ^ 1 +
      (13694719569800823059118535061513036001/76236934492127756288000000000000 * (2 - r) + 5723997986988415133183387126892319623/30494773796851102515200000000000 * (r - 1)) * (w - 31/32) ^ 13 * (63/64 - w) ^ 0 := by
  simp only [NPW1]
  ring

lemma NPW1_p5 {w r : ℝ} (h0 : 31/32 ≤ w) (h1 : w ≤ 63/64) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    0 ≤ NPW1 w r := by
  have hp : (0 : ℝ) < (1/64) ^ 13 * (1) := by norm_num
  have hx : 0 ≤ w - 31/32 := by linarith
  have hy : 0 ≤ 63/64 - w := by linarith
  have hu : 0 ≤ 2 - r := by linarith
  have hv : 0 ≤ r - 1 := by linarith
  have hR : 0 ≤ NPW1 w r * ((1/64) ^ 13 * (1)) := by
    rw [NPW1_c5 w r]
    generalize w - 31/32 = x at *
    generalize 63/64 - w = y at *
    generalize 2 - r = u at *
    generalize r - 1 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW1_c6 (w r : ℝ) :
    NPW1 w r * ((1/64) ^ 13 * (1)) =
      (13694719569800823059118535061513036001/76236934492127756288000000000000 * (2 - r) + 5723997986988415133183387126892319623/30494773796851102515200000000000 * (r - 1)) * (w - 63/64) ^ 0 * (1 - w) ^ 13 +
      (230584441448693472435749146065039351/148900262679937024000000000000 * (2 - r) + 149022643854374646383724571018666503/74450131339968512000000000000 * (r - 1)) * (w - 63/64) ^ 1 * (1 - w) ^ 12 +
      (464042566291461253113583770119054709/74450131339968512000000000000 * (2 - r) + 5645696749056565785123479005908124443/595601050719748096000000000000 * (r - 1)) * (w - 63/64) ^ 2 * (1 - w) ^ 11 +
      (14027627902033217592864749170209791/930626641749606400000000000 * (2 - r) + 966171631357956099450539787801559619/37225065669984256000000000000 * (r - 1)) * (w - 63/64) ^ 3 * (1 - w) ^ 10 +
      (268846018367209163305522568276140057/11167519700995276800000000000 * (2 - r) + 1024449179271654988313861047494755543/22335039401990553600000000000 * (r - 1)) * (w - 63/64) ^ 4 * (1 - w) ^ 9 +
      (69744372270407808447351075026511737/2617387429920768000000000000 * (2 - r) + 58103679458784779005645902349795247/1046954971968307200000000000 * (r - 1)) * (w - 63/64) ^ 5 * (1 - w) ^ 8 +
      (3442202579491335059479494341969429/163586714370048000000000000 * (2 - r) + 15563854769214007799615783579010683/327173428740096000000000000 * (r - 1)) * (w - 63/64) ^ 6 * (1 - w) ^ 7 +
      (61986757013118401073116243474251/5112084824064000000000000 * (2 - r) + 294177609088943658078402687827/9984540672000000000000 * (r - 1)) * (w - 63/64) ^ 7 * (1 - w) ^ 6 +
      (334950717884591498504074657867/63901060300800000000000 * (2 - r) + 1065428098430263877733606349313/79876325376000000000000 * (r - 1)) * (w - 63/64) ^ 8 * (1 - w) ^ 5 +
      (3539192325406427089519663211/1996908134400000000000 * (2 - r) + 8879319345322343876033943187/1996908134400000000000 * (r - 1)) * (w - 63/64) ^ 9 * (1 - w) ^ 4 +
      (304859162371148055069628369/624033792000000000000 * (2 - r) + 273480034513381029847134181/249613516800000000000 * (r - 1)) * (w - 63/64) ^ 10 * (1 - w) ^ 3 +
      (2096377585760213267674069/19501056000000000000 * (2 - r) + 960592657201447331304931/4875264000000000000 * (r - 1)) * (w - 63/64) ^ 11 * (1 - w) ^ 2 +
      (39748231266687428096639/2437632000000000000 * (2 - r) + 116862655863234027366287/4875264000000000000 * (r - 1)) * (w - 63/64) ^ 12 * (1 - w) ^ 1 +
      (4589306686079999/3808800000000 * (2 - r) + 113635822854026855239/76176000000000000 * (r - 1)) * (w - 63/64) ^ 13 * (1 - w) ^ 0 := by
  simp only [NPW1]
  ring

lemma NPW1_p6 {w r : ℝ} (h0 : 63/64 ≤ w) (h1 : w ≤ 1) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    0 ≤ NPW1 w r := by
  have hp : (0 : ℝ) < (1/64) ^ 13 * (1) := by norm_num
  have hx : 0 ≤ w - 63/64 := by linarith
  have hy : 0 ≤ 1 - w := by linarith
  have hu : 0 ≤ 2 - r := by linarith
  have hv : 0 ≤ r - 1 := by linarith
  have hR : 0 ≤ NPW1 w r * ((1/64) ^ 13 * (1)) := by
    rw [NPW1_c6 w r]
    generalize w - 63/64 = x at *
    generalize 1 - w = y at *
    generalize 2 - r = u at *
    generalize r - 1 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW1_nonneg {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    0 ≤ NPW1 w r := by
  rcases le_total w (1/2) with hw0 | hw0
  · exact NPW1_p0 h0 hw0 hr1 hr2
  rcases le_total w (3/4) with hw1 | hw1
  · exact NPW1_p1 hw0 hw1 hr1 hr2
  rcases le_total w (7/8) with hw2 | hw2
  · exact NPW1_p2 hw1 hw2 hr1 hr2
  rcases le_total w (15/16) with hw3 | hw3
  · exact NPW1_p3 hw2 hw3 hr1 hr2
  rcases le_total w (31/32) with hw4 | hw4
  · exact NPW1_p4 hw3 hw4 hr1 hr2
  rcases le_total w (63/64) with hw5 | hw5
  · exact NPW1_p5 hw4 hw5 hr1 hr2
  exact NPW1_p6 hw5 h1 hr1 hr2

lemma RPW1_c0 (w r : ℝ) :
    RPW1 w r * ((1/2) ^ 14 * (1)) =
      (597005776681551142052187810705804600427413/33856000000000000 * (2 - r) + 895526446790647573492335093172783934947413/33856000000000000 * (r - 1)) * (w - 0) ^ 0 * (1/2 - w) ^ 14 +
      (1056176334718585009748106298130398322208339/8464000000000000 * (2 - r) + 1584293208708092471780734966318218056567889/8464000000000000 * (r - 1)) * (w - 0) ^ 1 * (1/2 - w) ^ 13 +
      (27760506168695599522034065150627700948055903/67712000000000000 * (2 - r) + 83282788018337412625580366006920430007111993/135424000000000000 * (r - 1)) * (w - 0) ^ 2 * (1/2 - w) ^ 12 +
      (14031776779663371571365024371192678776024341/16928000000000000 * (2 - r) + 42095796192416367168460337239049814929348643/33856000000000000 * (r - 1)) * (w - 0) ^ 3 * (1/2 - w) ^ 11 +
      (19504205382154521239479318518364551632511703/16928000000000000 * (2 - r) + 117025867548831453107562752063253698472238483/67712000000000000 * (r - 1)) * (w - 0) ^ 4 * (1/2 - w) ^ 10 +
      (59150709405324819603723686253725494003733249/50784000000000000 * (2 - r) + 177451803329643470314065401714718527083509853/101568000000000000 * (r - 1)) * (w - 0) ^ 5 * (1/2 - w) ^ 9 +
      (59795413803604543834982538974454065481181389/67712000000000000 * (2 - r) + 538152874523559651343731075613659571414998829/406272000000000000 * (r - 1)) * (w - 0) ^ 6 * (1/2 - w) ^ 8 +
      (12952882353824121183801014541832277297576011/25392000000000000 * (2 - r) + 38857798126004550312439425099042965524390561/50784000000000000 * (r - 1)) * (w - 0) ^ 7 * (1/2 - w) ^ 7 +
      (7638109510807795190591912932145352779748229/33856000000000000 * (2 - r) + 747180273623906077226218328503641949780243/2208000000000000 * (r - 1)) * (w - 0) ^ 8 * (1/2 - w) ^ 6 +
      (321717418782107204193432579637455650317939/4232000000000000 * (2 - r) + 5790622587886652527866395864487121220410807/50784000000000000 * (r - 1)) * (w - 0) ^ 9 * (1/2 - w) ^ 5 +
      (3902590295536867133641159917679253076901243/203136000000000000 * (2 - r) + 11706975066812202292493490620614485420570181/406272000000000000 * (r - 1)) * (w - 0) ^ 10 * (1/2 - w) ^ 4 +
      (59772758198055840036058725726347474048713/16928000000000000 * (2 - r) + 537907340076789497251982098942578368401733/101568000000000000 * (r - 1)) * (w - 0) ^ 11 * (1/2 - w) ^ 3 +
      (1888185486034833522385238977267602834523/4232000000000000 * (2 - r) + 135934226945483769233598745033074462500117/203136000000000000 * (r - 1)) * (w - 0) ^ 12 * (1/2 - w) ^ 2 +
      (1761857913238330437594011203734340350233/50784000000000000 * (2 - r) + 5284848785628371753725408640035372325849/101568000000000000 * (r - 1)) * (w - 0) ^ 13 * (1/2 - w) ^ 1 +
      (254424014776271813393519440916534215361/203136000000000000 * (2 - r) + 763145295439861657965438825290528533283/406272000000000000 * (r - 1)) * (w - 0) ^ 14 * (1/2 - w) ^ 0 := by
  simp only [RPW1]
  ring

lemma RPW1_p0 {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1/2) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    0 ≤ RPW1 w r := by
  have hp : (0 : ℝ) < (1/2) ^ 14 * (1) := by norm_num
  have hx : 0 ≤ w - 0 := by linarith
  have hy : 0 ≤ 1/2 - w := by linarith
  have hu : 0 ≤ 2 - r := by linarith
  have hv : 0 ≤ r - 1 := by linarith
  have hR : 0 ≤ RPW1 w r * ((1/2) ^ 14 * (1)) := by
    rw [RPW1_c0 w r]
    generalize w - 0 = x at *
    generalize 1/2 - w = y at *
    generalize 2 - r = u at *
    generalize r - 1 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW1_c1 (w r : ℝ) :
    RPW1 w r * ((1/4) ^ 14 * (1)) =
      (254424014776271813393519440916534215361/203136000000000000 * (2 - r) + 763145295439861657965438825290528533283/406272000000000000 * (r - 1)) * (w - 1/2) ^ 0 * (3/4 - w) ^ 14 +
      (363837696765009441215177170355707564423/40627200000000000 * (2 - r) + 47446553330263924433246939574176996063/3532800000000000 * (r - 1)) * (w - 1/2) ^ 1 * (3/4 - w) ^ 13 +
      (1610422464417271731941209682461957586761/54169600000000000 * (2 - r) + 72448040298188242759728140133573710926567/1625088000000000000 * (r - 1)) * (w - 1/2) ^ 2 * (3/4 - w) ^ 12 +
      (32126828886552656092615185300754744331/529000000000000 * (2 - r) + 36996444163270735729320820043379595065353/406272000000000000 * (r - 1)) * (w - 1/2) ^ 3 * (3/4 - w) ^ 11 +
      (4331389764082378358843280904792989831547/50784000000000000 * (2 - r) + 103905274622622858146560747431920730996929/812544000000000000 * (r - 1)) * (w - 1/2) ^ 4 * (3/4 - w) ^ 10 +
      (11796914958805261120241736842467170432363/135424000000000000 * (2 - r) + 106111661266547534815524599928171809769487/812544000000000000 * (r - 1)) * (w - 1/2) ^ 5 * (3/4 - w) ^ 9 +
      (3614503377284933169719510982701191714411/54169600000000000 * (2 - r) + 65015890886807383783543993947498385152409/650035200000000000 * (r - 1)) * (w - 1/2) ^ 6 * (3/4 - w) ^ 8 +
      (253125997804526578175264837438499203263/6500352000000000 * (2 - r) + 47421502230082367230707954717788084910637/812544000000000000 * (r - 1)) * (w - 1/2) ^ 7 * (3/4 - w) ^ 7 +
      (18849245915502752545366834417546380008521/1083392000000000000 * (2 - r) + 169474707512216574443765524385765432753701/6500352000000000000 * (r - 1)) * (w - 1/2) ^ 8 * (3/4 - w) ^ 6 +
      (19249055240931899102700845086713226752191/3250176000000000000 * (2 - r) + 57679561097944747529283121027078204686469/6500352000000000000 * (r - 1)) * (w - 1/2) ^ 9 * (3/4 - w) ^ 5 +
      (6552215042357667459318542201186602169823/4333568000000000000 * (2 - r) + 19629752714054243305547099219322384071649/8667136000000000000 * (r - 1)) * (w - 1/2) ^ 10 * (3/4 - w) ^ 4 +
      (60824634080501585198435621008182397953/216678400000000000 * (2 - r) + 182184395711918961376425739344627308043/433356800000000000 * (r - 1)) * (w - 1/2) ^ 11 * (3/4 - w) ^ 3 +
      (15526986226840822505671085525207097507/433356800000000000 * (2 - r) + 232479251238443808314005593040585289277/4333568000000000000 * (r - 1)) * (w - 1/2) ^ 12 * (3/4 - w) ^ 2 +
      (381104997807261903377272021215701901/135424000000000000 * (2 - r) + 285231145590554028288741075213470943/67712000000000000 * (r - 1)) * (w - 1/2) ^ 13 * (3/4 - w) ^ 1 +
      (444703049234487774091125269333789319/4333568000000000000 * (2 - r) + 1330935857818064524918539558136624041/8667136000000000000 * (r - 1)) * (w - 1/2) ^ 14 * (3/4 - w) ^ 0 := by
  simp only [RPW1]
  ring

lemma RPW1_p1 {w r : ℝ} (h0 : 1/2 ≤ w) (h1 : w ≤ 3/4) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    0 ≤ RPW1 w r := by
  have hp : (0 : ℝ) < (1/4) ^ 14 * (1) := by norm_num
  have hx : 0 ≤ w - 1/2 := by linarith
  have hy : 0 ≤ 3/4 - w := by linarith
  have hu : 0 ≤ 2 - r := by linarith
  have hv : 0 ≤ r - 1 := by linarith
  have hR : 0 ≤ RPW1 w r * ((1/4) ^ 14 * (1)) := by
    rw [RPW1_c1 w r]
    generalize w - 1/2 = x at *
    generalize 3/4 - w = y at *
    generalize 2 - r = u at *
    generalize r - 1 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW1_c2 (w r : ℝ) :
    RPW1 w r * ((1/8) ^ 14 * (1)) =
      (444703049234487774091125269333789319/4333568000000000000 * (2 - r) + 1330935857818064524918539558136624041/8667136000000000000 * (r - 1)) * (w - 3/4) ^ 0 * (7/8 - w) ^ 14 +
      (3241084069008052801877278316558345283/4333568000000000000 * (2 - r) + 9694859696383897212809901907206964509/8667136000000000000 * (r - 1)) * (w - 3/4) ^ 1 * (7/8 - w) ^ 13 +
      (43862622327990856622506968359248454883/17334272000000000000 * (2 - r) + 131121091241836753318899636729418720677/34668544000000000000 * (r - 1)) * (w - 3/4) ^ 2 * (7/8 - w) ^ 12 +
      (5706914287089963886669338479183158329/1083392000000000000 * (2 - r) + 34095372961293147254136039688418167989/4333568000000000000 * (r - 1)) * (w - 3/4) ^ 3 * (7/8 - w) ^ 11 +
      (261326646738482375491191393942273970779/34668544000000000000 * (2 - r) + 779992151586206197010281549580601348189/69337088000000000000 * (r - 1)) * (w - 3/4) ^ 4 * (7/8 - w) ^ 10 +
      (815764525385000492827085826068569872967/104005632000000000000 * (2 - r) + 2432579136485065914621627760308576842753/208011264000000000000 * (r - 1)) * (w - 3/4) ^ 5 * (7/8 - w) ^ 9 +
      (36899840244488154437324707482892573609/6029312000000000000 * (2 - r) + 7584403493338906864791134172145990894343/832045056000000000000 * (r - 1)) * (w - 3/4) ^ 6 * (7/8 - w) ^ 8 +
      (756690587523985691324582581587588249947/208011264000000000000 * (2 - r) + 2251431834534383585959314118381731530663/416022528000000000000 * (r - 1)) * (w - 3/4) ^ 7 * (7/8 - w) ^ 7 +
      (1836247002946838277671726766719605862187/1109393408000000000000 * (2 - r) + 16369266130667369702577330131553162752983/6656360448000000000000 * (r - 1)) * (w - 3/4) ^ 8 * (7/8 - w) ^ 6 +
      (636454226027634324641439843902854694331/1109393408000000000000 * (2 - r) + 5665552216950159721513010369801106774623/6656360448000000000000 * (r - 1)) * (w - 3/4) ^ 9 * (7/8 - w) ^ 5 +
      (1985023153874779747258429652186770691533/13312720896000000000000 * (2 - r) + 5880763530751269146821143597106852137907/26625441792000000000000 * (r - 1)) * (w - 3/4) ^ 10 * (7/8 - w) ^ 4 +
      (31262048000093750777046154200395808933/1109393408000000000000 * (2 - r) + 277367293584892166456683888686105464057/6656360448000000000000 * (r - 1)) * (w - 3/4) ^ 11 * (7/8 - w) ^ 3 +
      (8122150997215868495838515965171053469/2218786816000000000000 * (2 - r) + 35963183846718214925675563344640097899/6656360448000000000000 * (r - 1)) * (w - 3/4) ^ 12 * (7/8 - w) ^ 2 +
      (973755809978994204077357341260162473/3328180224000000000000 * (2 - r) + 179280325441508849458212233677624319/416022528000000000000 * (r - 1)) * (w - 3/4) ^ 13 * (7/8 - w) ^ 1 +
      (72255463860784696115266221669696343/6656360448000000000000 * (2 - r) + 1659182441667590335468822547749961/104005632000000000000 * (r - 1)) * (w - 3/4) ^ 14 * (7/8 - w) ^ 0 := by
  simp only [RPW1]
  ring

lemma RPW1_p2 {w r : ℝ} (h0 : 3/4 ≤ w) (h1 : w ≤ 7/8) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    0 ≤ RPW1 w r := by
  have hp : (0 : ℝ) < (1/8) ^ 14 * (1) := by norm_num
  have hx : 0 ≤ w - 3/4 := by linarith
  have hy : 0 ≤ 7/8 - w := by linarith
  have hu : 0 ≤ 2 - r := by linarith
  have hv : 0 ≤ r - 1 := by linarith
  have hR : 0 ≤ RPW1 w r * ((1/8) ^ 14 * (1)) := by
    rw [RPW1_c2 w r]
    generalize w - 3/4 = x at *
    generalize 7/8 - w = y at *
    generalize 2 - r = u at *
    generalize r - 1 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW1_c3 (w r : ℝ) :
    RPW1 w r * ((1/16) ^ 14 * (1)) =
      (72255463860784696115266221669696343/6656360448000000000000 * (2 - r) + 1659182441667590335468822547749961/104005632000000000000 * (r - 1)) * (w - 7/8) ^ 0 * (15/16 - w) ^ 14 +
      (54360893109748441434323331380346073/665636044800000000000 * (2 - r) + 99462324758646326900549954344369129/832045056000000000000 * (r - 1)) * (w - 7/8) ^ 1 * (15/16 - w) ^ 13 +
      (253024157175624122929490360823393081/887514726400000000000 * (2 - r) + 11059967633665107887684932192664478619/26625441792000000000000 * (r - 1)) * (w - 7/8) ^ 2 * (15/16 - w) ^ 12 +
      (5432260218672570630751586412767744661/8875147264000000000000 * (2 - r) + 47243191887317154040202215008205178611/53250883584000000000000 * (r - 1)) * (w - 7/8) ^ 3 * (15/16 - w) ^ 11 +
      (192319371876404674619010970257064825123/213003534336000000000000 * (2 - r) + 554246439080348714377643070547778533351/426007068672000000000000 * (r - 1)) * (w - 7/8) ^ 4 * (15/16 - w) ^ 10 +
      (68735427991677355031394840198776122229/71001178112000000000000 * (2 - r) + 590346195687062808717565085492927688617/426007068672000000000000 * (r - 1)) * (w - 7/8) ^ 5 * (15/16 - w) ^ 9 +
      (8839102511209744672506427792667135271/11360188497920000000000 * (2 - r) + 1883901903716768648819389269537740411599/1704028274688000000000000 * (r - 1)) * (w - 7/8) ^ 6 * (15/16 - w) ^ 8 +
      (10144015455650848216048278903617441891/21300353433600000000000 * (2 - r) + 71475653769929784605364538912822172627/106501767168000000000000 * (r - 1)) * (w - 7/8) ^ 7 * (15/16 - w) ^ 7 +
      (63356483450359631294782806949020097259/284004712448000000000000 * (2 - r) + 1061652082410260912173487456873904748703/3408056549376000000000000 * (r - 1)) * (w - 7/8) ^ 8 * (15/16 - w) ^ 6 +
      (135629735502274252732092858556819129243/1704028274688000000000000 * (2 - r) + 374987653493818153323663870434100905351/3408056549376000000000000 * (r - 1)) * (w - 7/8) ^ 9 * (15/16 - w) ^ 5 +
      (48382891840770052298328973460841088309/2272037699584000000000000 * (2 - r) + 132296094785612553122736037066429476659/4544075399168000000000000 * (r - 1)) * (w - 7/8) ^ 10 * (15/16 - w) ^ 4 +
      (1882820051235186040443317923833815727/454407539916800000000000 * (2 - r) + 25432113987419878862910331190996571027/4544075399168000000000000 * (r - 1)) * (w - 7/8) ^ 11 * (15/16 - w) ^ 3 +
      (2015258645778591396669087820427323173/3635260319334400000000000 * (2 - r) + 26865696614597719459492104908522250633/36352603193344000000000000 * (r - 1)) * (w - 7/8) ^ 12 * (15/16 - w) ^ 2 +
      (829940726244847529416030743475609173/18176301596672000000000000 * (2 - r) + 2181630465652038370060288659771829131/36352603193344000000000000 * (r - 1)) * (w - 7/8) ^ 13 * (15/16 - w) ^ 1 +
      (127033160086934431598802859582437459/72705206386688000000000000 * (2 - r) + 328881849696420178474333540806090993/145410412773376000000000000 * (r - 1)) * (w - 7/8) ^ 14 * (15/16 - w) ^ 0 := by
  simp only [RPW1]
  ring

lemma RPW1_p3 {w r : ℝ} (h0 : 7/8 ≤ w) (h1 : w ≤ 15/16) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    0 ≤ RPW1 w r := by
  have hp : (0 : ℝ) < (1/16) ^ 14 * (1) := by norm_num
  have hx : 0 ≤ w - 7/8 := by linarith
  have hy : 0 ≤ 15/16 - w := by linarith
  have hu : 0 ≤ 2 - r := by linarith
  have hv : 0 ≤ r - 1 := by linarith
  have hR : 0 ≤ RPW1 w r * ((1/16) ^ 14 * (1)) := by
    rw [RPW1_c3 w r]
    generalize w - 7/8 = x at *
    generalize 15/16 - w = y at *
    generalize 2 - r = u at *
    generalize r - 1 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW1_c4 (w r : ℝ) :
    RPW1 w r * ((1/16) ^ 14 * (1)) =
      (127033160086934431598802859582437459/72705206386688000000000000 * (2 - r) + 328881849696420178474333540806090993/145410412773376000000000000 * (r - 1)) * (w - 15/16) ^ 0 * (1 - w) ^ 14 +
      (741142429546168647194865920018163/227203769958400000000000 * (2 - r) + 6027124111145143963002306293540391/1817630159667200000000000 * (r - 1)) * (w - 15/16) ^ 1 * (1 - w) ^ 13 +
      (7231489304744311752462499221573267/2272037699584000000000000 * (2 - r) + 7155283001895807908895196780897359/3635260319334400000000000 * (r - 1)) * (w - 15/16) ^ 2 * (1 - w) ^ 12 +
      (3554337432460188042794456846909991/1136018849792000000000000 * (2 - r) + 4818009159009662189539008411562563/2272037699584000000000000 * (r - 1)) * (w - 15/16) ^ 3 * (1 - w) ^ 11 +
      (14823351702915804359061593230813271/4544075399168000000000000 * (2 - r) + 33255881350571582219186648889190969/9088150798336000000000000 * (r - 1)) * (w - 15/16) ^ 4 * (1 - w) ^ 10 +
      (1085895129756094002857332719961247/426007068672000000000000 * (2 - r) + 3081170519397010730393217284315629/852014137344000000000000 * (r - 1)) * (w - 15/16) ^ 5 * (1 - w) ^ 9 +
      (9394101115811943809981973896363/7100117811200000000000 * (2 - r) + 17671118399988608559319253095457/8520141373440000000000 * (r - 1)) * (w - 15/16) ^ 6 * (1 - w) ^ 8 +
      (6125316491757153644817524335081/13312720896000000000000 * (2 - r) + 1997406298355645171290251613787/2662544179200000000000 * (r - 1)) * (w - 15/16) ^ 7 * (1 - w) ^ 7 +
      (92931026162656466687955271931/832045056000000000000 * (2 - r) + 2415209044158602764746074109899/13312720896000000000000 * (r - 1)) * (w - 15/16) ^ 8 * (1 - w) ^ 6 +
      (2724735749688437294551866599/138674176000000000000 * (2 - r) + 6343934704259470499864044687/208011264000000000000 * (r - 1)) * (w - 15/16) ^ 9 * (1 - w) ^ 5 +
      (264077294060397977878077331/104005632000000000000 * (2 - r) + 756779909137820893072943747/208011264000000000000 * (r - 1)) * (w - 15/16) ^ 10 * (1 - w) ^ 4 +
      (607748222720415180455891/2600140800000000000 * (2 - r) + 793125817874698246894931/2600140800000000000 * (r - 1)) * (w - 15/16) ^ 11 * (1 - w) ^ 3 +
      (60485968538684284308389/4333568000000000000 * (2 - r) + 759457247395191835313/45219840000000000 * (r - 1)) * (w - 15/16) ^ 12 * (1 - w) ^ 2 +
      (22909061916468986977/50784000000000000 * (2 - r) + 417619382503653998503/812544000000000000 * (r - 1)) * (w - 15/16) ^ 13 * (1 - w) ^ 1 +
      (356553303003003/64000000000000 * (2 - r) + 197239032543003/32000000000000 * (r - 1)) * (w - 15/16) ^ 14 * (1 - w) ^ 0 := by
  simp only [RPW1]
  ring

lemma RPW1_p4 {w r : ℝ} (h0 : 15/16 ≤ w) (h1 : w ≤ 1) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    0 ≤ RPW1 w r := by
  have hp : (0 : ℝ) < (1/16) ^ 14 * (1) := by norm_num
  have hx : 0 ≤ w - 15/16 := by linarith
  have hy : 0 ≤ 1 - w := by linarith
  have hu : 0 ≤ 2 - r := by linarith
  have hv : 0 ≤ r - 1 := by linarith
  have hR : 0 ≤ RPW1 w r * ((1/16) ^ 14 * (1)) := by
    rw [RPW1_c4 w r]
    generalize w - 15/16 = x at *
    generalize 1 - w = y at *
    generalize 2 - r = u at *
    generalize r - 1 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW1_nonneg {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    0 ≤ RPW1 w r := by
  rcases le_total w (1/2) with hw0 | hw0
  · exact RPW1_p0 h0 hw0 hr1 hr2
  rcases le_total w (3/4) with hw1 | hw1
  · exact RPW1_p1 hw0 hw1 hr1 hr2
  rcases le_total w (7/8) with hw2 | hw2
  · exact RPW1_p2 hw1 hw2 hr1 hr2
  rcases le_total w (15/16) with hw3 | hw3
  · exact RPW1_p3 hw2 hw3 hr1 hr2
  exact RPW1_p4 hw3 h1 hr1 hr2


lemma gvW1_nonneg : NonnegL gvW1 := by
  intro c hc
  simp only [gvW1, List.mem_cons, List.not_mem_nil, or_false] at hc
  rcases hc with rfl | rfl | rfl | rfl <;> norm_num

lemma gvW1_pos : 0 < pl gvW1 0 := by
  simp only [pl, gvW1]
  norm_num

lemma p0W1_eq : ∀ T, pl p0W1 T = T * (GV gvW1 T + (1 - T ^ 2) * dpl gvW1 (1 - T ^ 2)) := by
  intro T
  simp only [pl, dpl, GV, p0W1, gvW1]
  ring

lemma p1W1_eq : ∀ T, pl p1W1 T = (dpl p0W1 T * GV gvW1 T - (((0 : ℕ) : ℝ) + 1) * pl p0W1 T
    * (dpl gvW1 (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2) := by
  intro T
  simp only [pl, dpl, GV, p0W1, p1W1, gvW1]
  push_cast
  ring

lemma p2W1_eq : ∀ T, pl p2W1 T = (dpl p1W1 T * GV gvW1 T - (((0 + 1 : ℕ) : ℝ) + 1) * pl p1W1 T
    * (dpl gvW1 (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2) := by
  intro T
  simp only [pl, dpl, GV, p1W1, p2W1, gvW1]
  push_cast
  ring

lemma p3W1_eq : ∀ T, pl p3W1 T = (dpl p2W1 T * GV gvW1 T - (((0 + 1 + 1 : ℕ) : ℝ) + 1) * pl p2W1 T
    * (dpl gvW1 (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2) := by
  intro T
  simp only [pl, dpl, GV, p2W1, p3W1, gvW1]
  push_cast
  ring

lemma derivsW1 {σ : ℝ} (hσ : 0 < σ) :
    hub (aV σ hW1 gvW1) = (fun t => (hW1 / σ) ^ 1 * (pl p0W1 (Th (hW1 / σ) t)
      / GV gvW1 (Th (hW1 / σ) t) ^ (0 + 1))) ∧
    deriv (hub (aV σ hW1 gvW1)) = (fun t => (hW1 / σ) ^ (1 + 1) * (pl p1W1 (Th (hW1 / σ) t)
      / GV gvW1 (Th (hW1 / σ) t) ^ (0 + 1 + 1))) ∧
    deriv (deriv (hub (aV σ hW1 gvW1))) = (fun t => (hW1 / σ) ^ (1 + 1 + 1) *
      (pl p2W1 (Th (hW1 / σ) t) / GV gvW1 (Th (hW1 / σ) t) ^ (0 + 1 + 1 + 1))) ∧
    deriv (deriv (deriv (hub (aV σ hW1 gvW1)))) = (fun t => (hW1 / σ) ^ (1 + 1 + 1 + 1) *
      (pl p3W1 (Th (hW1 / σ) t) / GV gvW1 (Th (hW1 / σ) t) ^ (0 + 1 + 1 + 1 + 1))) := by
  have hh : 0 < hW1 := by norm_num [hW1]
  have e0 := hub_aV gvW1_nonneg gvW1_pos hσ hh p0W1 p0W1_eq
  have e1 := deriv_ratGV gvW1_nonneg gvW1_pos p0W1 p1W1 1 0 (hW1 / σ) p1W1_eq
  have e2 := deriv_ratGV gvW1_nonneg gvW1_pos p1W1 p2W1 (1 + 1) (0 + 1) (hW1 / σ) p2W1_eq
  have e3 := deriv_ratGV gvW1_nonneg gvW1_pos p2W1 p3W1 (1 + 1 + 1) (0 + 1 + 1) (hW1 / σ)
    p3W1_eq
  refine ⟨e0, ?_, ?_, ?_⟩
  · rw [e0, e1]
  · rw [e0, e1, e2]
  · rw [e0, e1, e2, e3]

lemma NW1_eq {σ : ℝ} (hσ : 0 < σ) (r t : ℝ) :
    rhoO (-σ ^ 2) (r * -σ ^ 2) (aV σ hW1 gvW1) t + pO (-σ ^ 2) (r * -σ ^ 2) (aV σ hW1 gvW1) t
      = (hW1 / σ) ^ 2 * ((1 - Th (hW1 / σ) t ^ 2) * NPW1 (Th (hW1 / σ) t ^ 2) r
        / GV gvW1 (Th (hW1 / σ) t) ^ 4) := by
  have hh : 0 < hW1 := by norm_num [hW1]
  obtain ⟨e0, e1, e2, e3⟩ := derivsW1 hσ
  have hG := GV_pos gvW1_nonneg gvW1_pos (hW1 / σ) t
  simp only [rhoO, pO, rhoEO, pEO, h1O1, h1O, h3O]
  rw [e3, e2, e1, e0, u_aV gvW1_nonneg gvW1_pos hσ hh t]
  clear e0 e1 e2 e3
  beta_reduce
  simp only [Nat.reduceAdd, zero_add, pow_one]
  generalize Th (hW1 / σ) t = T at *
  simp only [plE_p0W1, plE_p1W1, plE_p2W1, plE_p3W1] at *
  generalize hGT : GV gvW1 T = G at *
  have hσ' := hσ.ne'
  have hG' := hG.ne'
  simp only [hW1, NPW1]
  field_simp
  subst hGT
  rw [GVE_W1]
  ring

lemma RW1_eq {σ : ℝ} (hσ : 0 < σ) (r t : ℝ) :
    rhoO (-σ ^ 2) (r * -σ ^ 2) (aV σ hW1 gvW1) t
      = (hW1 / σ) ^ 2 * (RPW1 (Th (hW1 / σ) t ^ 2) r / GV gvW1 (Th (hW1 / σ) t) ^ 4) := by
  have hh : 0 < hW1 := by norm_num [hW1]
  obtain ⟨e0, e1, e2, e3⟩ := derivsW1 hσ
  have hG := GV_pos gvW1_nonneg gvW1_pos (hW1 / σ) t
  simp only [rhoO, rhoEO, h1O1]
  rw [e2, e1, e0, u_aV gvW1_nonneg gvW1_pos hσ hh t]
  clear e0 e1 e2 e3
  beta_reduce
  simp only [Nat.reduceAdd, zero_add, pow_one]
  generalize Th (hW1 / σ) t = T at *
  simp only [plE_p0W1, plE_p1W1, plE_p2W1] at *
  generalize hGT : GV gvW1 T = G at *
  have hσ' := hσ.ne'
  have hG' := hG.ne'
  simp only [hW1, RPW1]
  field_simp
  subst hGT
  rw [GVE_W1]
  ring
def gvW2 : List ℝ := [(447/500 : ℝ), (6329/100 : ℝ), (32097/50 : ℝ), (22171/2 : ℝ)]

def p0W2 : List ℝ := [(0 : ℝ), (23197647/500 : ℝ), (0 : ℝ), (-6850211/50 : ℝ), (0 : ℝ), (6747591/50 : ℝ), (0 : ℝ), (-44342 : ℝ)]

def p1W2 : List ℝ := [(34192241388591/62500 : ℝ), (0 : ℝ), (-947033791262079/250000 : ℝ), (0 : ℝ), (561011472413629/50000 : ℝ), (0 : ℝ), (-460822493280853/25000 : ℝ), (0 : ℝ), (22680105740279/1250 : ℝ), (0 : ℝ), (-6689825303288/625 : ℝ), (0 : ℝ), (350491871983/100 : ℝ), (0 : ℝ), (-491553241 : ℝ)]

def p2W2 : List ℝ := [(0 : ℝ), (-212706260160970399317/15625000 : ℝ), (0 : ℝ), (8269075211329027615463/62500000 : ℝ), (0 : ℝ), (-7244604882755290079227/12500000 : ℝ), (0 : ℝ), (2354417673101512379721/1562500 : ℝ), (0 : ℝ), (-1609220712333014596673/625000 : ℝ), (0 : ℝ), (1888154393760330779999/625000 : ℝ), (0 : ℝ), (-2464790027460125623/1000 : ℝ), (0 : ℝ), (21571462445441819386/15625 : ℝ), (0 : ℝ), (-127001427627107001/250 : ℝ), (0 : ℝ), (2771888879681881/25 : ℝ), (0 : ℝ), (-10898226906211 : ℝ)]

def p3W2 : List ℝ := [(-313519030283042802984490101/1953125000 : ℝ), (0 : ℝ), (9708858841081708745143666323/3906250000 : ℝ), (0 : ℝ), (-552635722843087894082018057693/31250000000 : ℝ), (0 : ℝ), (119921681181779661394537575441/1562500000 : ℝ), (0 : ℝ), (-1420322700092855661819443317649/6250000000 : ℝ), (0 : ℝ), (4746918830694190357764180216/9765625 : ℝ), (0 : ℝ), (-484479182248890841249818426951/625000000 : ℝ), (0 : ℝ), (29277383686500158134836472159/31250000 : ℝ), (0 : ℝ), (-53927910521270483797846731379/62500000 : ℝ), (0 : ℝ), (37681406694639682528511843/62500 : ℝ), (0 : ℝ), (-1967216239251624470050558433/6250000 : ℝ), (0 : ℝ), (7443786177245246933532989/62500 : ℝ), (0 : ℝ), (-38611059847198799067709/1250 : ℝ), (0 : ℝ), (122911096702853967302/25 : ℝ), (0 : ℝ), (-724873766212812243/2 : ℝ)]

def NPW2 (w r : ℝ) : ℝ := 2051106250468871815901972142028475906755967*r/74172393798828125 + w^19*(-46395058476273978355615828515625*r/2430481 - 46395058476273978355615828515625/2430481) + w^18*(897626003072980421285104886828125*r/2430481 + 897626003072980421285104886828125/2430481) + w^17*(-8227636024453191882718042515084375*r/2430481 - 8227636024453191882718042515084375/2430481) + w^16*(94981081915064445692093279811000905*r/4860962 + 94980951712769200366889508847617595/4860962) + w^15*(-38705160175411632848900655895661359531*r/486096200 - 38704958343412066289263573517397678969/486096200) + w^14*(2957803850748524409296973533187888226749*r/12152405000 + 2957767273455226524041660764661751133551/12152405000) + w^13*(-8791498472045383275366114583449986731904231*r/15190506250000 - 2197823197596165656993305440110470017207391/3797626562500) + w^12*(41602787488474314236633103240357490961291397*r/37976265625000 + 208005906620689668496380264562584822236987203/189881328125000) + w^11*(-636143761441363811727980266033989446673374383*r/379762656250000 - 63610683762615950937678684093893417984978944969/37976265625000000) + w^10*(1981774661720450374568366186438020068577930675039*r/949406640625000000 + 1981613179458705370675193825651548836823694930929/949406640625000000) + w^9*(-50520788629312162812503510569696523454661800430457*r/23735166015625000000 - 20206123911121703368227886378147915498454630426547/9494066406250000000) + w^8*(8431261257786357799424035867337231060059387549477*r/4747033203125000000 + 42150480569079356898455653598817241842495928352387/23735166015625000000) + w^7*(-143334371678565153210909466096971139706417734196283*r/118675830078125000000 - 114648035921822203120353421094552312566837938563823/94940664062500000000) + w^6*(78737233776251377104048034656657304758884292090121*r/118675830078125000000 + 6297707761804921446985819642110931603938540494633/9494066406250000000) + w^5*(-344305626098583629714073463436492979104695244948007*r/1186758300781250000000 - 1376901857211834473561558696159897192753626536706709/4747033203125000000000) + w^4*(46847751288487924926970131447990249628228396274521*r/474703320312500000000 + 234177596396300365257924689193362709722124236484001/2373516601562500000000) + w^3*(-597680722988849167977988623397474783149940924845873*r/23735166015625000000000 - 597510638572201904186833742090048127988840577011087/23735166015625000000000) + w^2*(215330748767450958656744307719548442159842726547479*r/47470332031250000000000 + 215265945533689516861438932393268562985867436250007/47470332031250000000000) + w*(-30533131599487129513321705299945779982030369307759*r/59337915039062500000000 - 30523737449963430762560524379199848629208821109063/59337915039062500000000) + 205048695146064164241592257401837894920046252569/7417239379882812500000

def RPW2 (w r : ℝ) : ℝ := 492201632313643761433620460266110751792*r/23735166015625 + w^20*(139185175428821935066847485546875*r/9721924 + 139185175428821935066847485546875/9721924) + w^19*(-1416031592323881599461081073015625*r/4860962 - 1416031592323881599461081073015625/4860962) + w^18*(6843946520644629228002360551434375*r/2430481 + 6843946520644629228002360551434375/2430481) + w^17*(-41788647384247276145658936048819243*r/2430481 - 41788569262870128950536673470789257/2430481) + w^16*(72304995784975259987906208905243903697*r/972192400 + 72304486409655012553802387905598366553/972192400) + w^15*(-5888166612318444694049409855297095060403*r/24304810000 - 5888069262786747195031603763253991986297/24304810000) + w^14*(1170826857786280766680728088127230390706571*r/1898813281250 + 9366325293158378280026074779333543466025067/15190506250000) + w^13*(-953730966775273707325568982730311667473232131*r/759525312500000 - 476841473872788811762701398028760532297258313/379762656250000) + w^12*(78913804156802895206469024584236147200175157307*r/37976265625000000 + 315631677495885282206414202376640929886537210433/151905062500000000) + w^11*(-1339570881222046596064756701094776915379033384581*r/474703320312500000 - 5357732113250237020511374065981253117739608534317/1898813281250000000) + w^10*(300201070815565887332552572580931143819475707328363*r/94940664062500000000 + 15008038204840915384123785962046009324652775467341/4747033203125000000) + w^9*(-69509291185904714054677850659472474237261199032853*r/23735166015625000000 - 277990692470273337369084454868163122261635019124471/94940664062500000000) + w^8*(1062371280210996889726119454427934604073511980428107*r/474703320312500000000 + 424863677050841570832388023847751036384401729813347/189881328125000000000) + w^7*(-666228847102250876147975993069857282276773235152051*r/474703320312500000000 - 1332151987796785768669736895871908162260365431773757/949406640625000000000) + w^6*(3395091393699403067176975923224145635991572691224631*r/4747033203125000000000 + 6788459332873746505269055959027352686126981792112467/9494066406250000000000) + w^5*(-1384287314831854120965693522112024871501926866936207*r/4747033203125000000000 - 2767827995984854240817540898545033788434396806551209/9494066406250000000000) + w^4*(2205042129114714764204525451771093433458610955593149*r/23735166015625000000000 + 17635511993031819967847689707458303827235247402401457/189881328125000000000000) + w^3*(-528997292439471444192496425610486118171323180054299*r/23735166015625000000000 - 66107373809768370658216491196097213944540060962003/2966895751953125000000) + w^2*(3596180361671621649683192526630217128694276317561123*r/949406640625000000000000 + 3595356303817831116513771736551396782808808749616371/949406640625000000000000) + w*(-241284696322843899261526945206216855001189299*r/593379150390625000 - 6031080102355168470491018606767608516802592862177/14834478759765625000000) + 1230399705984931700369536160677802648790255487677/59337915039062500000000

def hW2 : ℝ := 1559/2500

lemma plE_p0W2 (T : ℝ) : pl p0W2 T = -44342*T^7 + 6747591*T^5/50 - 6850211*T^3/50 + 23197647*T/500 := by
  simp only [pl, p0W2]
  ring

lemma plE_p1W2 (T : ℝ) : pl p1W2 T = -491553241*T^14 + 350491871983*T^12/100 - 6689825303288*T^10/625 + 22680105740279*T^8/1250 - 460822493280853*T^6/25000 + 561011472413629*T^4/50000 - 947033791262079*T^2/250000 + 34192241388591/62500 := by
  simp only [pl, p1W2]
  ring

lemma plE_p2W2 (T : ℝ) : pl p2W2 T = -10898226906211*T^21 + 2771888879681881*T^19/25 - 127001427627107001*T^17/250 + 21571462445441819386*T^15/15625 - 2464790027460125623*T^13/1000 + 1888154393760330779999*T^11/625000 - 1609220712333014596673*T^9/625000 + 2354417673101512379721*T^7/1562500 - 7244604882755290079227*T^5/12500000 + 8269075211329027615463*T^3/62500000 - 212706260160970399317*T/15625000 := by
  simp only [pl, p2W2]
  ring

lemma plE_p3W2 (T : ℝ) : pl p3W2 T = -724873766212812243*T^28/2 + 122911096702853967302*T^26/25 - 38611059847198799067709*T^24/1250 + 7443786177245246933532989*T^22/62500 - 1967216239251624470050558433*T^20/6250000 + 37681406694639682528511843*T^18/62500 - 53927910521270483797846731379*T^16/62500000 + 29277383686500158134836472159*T^14/31250000 - 484479182248890841249818426951*T^12/625000000 + 4746918830694190357764180216*T^10/9765625 - 1420322700092855661819443317649*T^8/6250000000 + 119921681181779661394537575441*T^6/1562500000 - 552635722843087894082018057693*T^4/31250000000 + 9708858841081708745143666323*T^2/3906250000 - 313519030283042802984490101/1953125000 := by
  simp only [pl, p3W2]
  ring

lemma GVE_W2 (T : ℝ) : GV gvW2 T = -22171*T^6/2 + 847461*T^4/25 - 3460367*T^2/100 + 1473953/125 := by
  simp only [GV, pl, gvW2]
  ring

lemma NPW2_c0 (w r : ℝ) :
    NPW2 w r * ((1/2) ^ 19 * (3/2)) =
      (615269945239838527421986685807533076271239652569/7417239379882812500000 * (7/2 - r) + 922935882810169299807282507111804462284634702569/7417239379882812500000 * (r - 2)) * (w - 0) ^ 0 * (1/2 - w) ^ 19 +
      (19090412540794644509416003501279729318637458931279/23735166015625000000000 * (7/2 - r) + 286365620652246166164454778465956955936427671789513/237351660156250000000000 * (r - 2)) * (w - 0) ^ 1 * (1/2 - w) ^ 18 +
      (3507705683305515529441715681127948372521841361815433/949406640625000000000000 * (7/2 - r) + 10523443830223155380918329161888330619326585789691163/1898813281250000000000000 * (r - 2)) * (w - 0) ^ 2 * (1/2 - w) ^ 17 +
      (2536618322942172658843255705249533236860209736339731/237351660156250000000000 * (7/2 - r) + 608805211570688627132294710282817398088075457454917/37976265625000000000000 * (r - 2)) * (w - 0) ^ 3 * (1/2 - w) ^ 16 +
      (20720395410365016379608626419851373542222276066767899/949406640625000000000000 * (7/2 - r) + 62162574827619346446923984135136917977148107139976557/1898813281250000000000000 * (r - 2)) * (w - 0) ^ 4 * (1/2 - w) ^ 15 +
      (126958120244268485480789234937983911748033805407334639/3797626562500000000000000 * (7/2 - r) + 190440016387159850715889495788789760560926537350081719/3797626562500000000000000 * (r - 2)) * (w - 0) ^ 5 * (1/2 - w) ^ 14 +
      (3781955094932211283573820549229989160388856322037211/94940664062500000000000 * (7/2 - r) + 14182401602483679752509161399552882465835716345570629/237351660156250000000000 * (r - 2)) * (w - 0) ^ 6 * (1/2 - w) ^ 13 +
      (286977770498789601196105439464240329780768107195557527/7595253125000000000000000 * (7/2 - r) + 430463255627793914735333606309281261149807386463112401/7595253125000000000000000 * (r - 2)) * (w - 0) ^ 7 * (1/2 - w) ^ 12 +
      (109941890915794232898371698180296097459836316901667383/3797626562500000000000000 * (7/2 - r) + 65963551331187807279507830559860044473622298330586641/1519050625000000000000000 * (r - 2)) * (w - 0) ^ 8 * (1/2 - w) ^ 11 +
      (274589368334575870701098588016495249299771019154934297/15190506250000000000000000 * (7/2 - r) + 51483252282026567094953983742378250451272331026912451/1898813281250000000000000 * (r - 2)) * (w - 0) ^ 9 * (1/2 - w) ^ 10 +
      (140297616702249849444639559966559802834814851774000301/15190506250000000000000000 * (7/2 - r) + 420864360908991367905944194038870836074315649592370007/30381012500000000000000000 * (r - 2)) * (w - 0) ^ 10 * (1/2 - w) ^ 9 +
      (23462941334935996937640576681322414747804641157158511/6076202500000000000000000 * (7/2 - r) + 43988784215958010875192823203066132733180476578273633/7595253125000000000000000 * (r - 2)) * (w - 0) ^ 11 * (1/2 - w) ^ 8 +
      (9992608013956342309632805770668557946813804793928537/7595253125000000000000000 * (7/2 - r) + 29973935483664437728774938406452276808584158123350067/15190506250000000000000000 * (r - 2)) * (w - 0) ^ 12 * (1/2 - w) ^ 7 +
      (5500421683121961530621322502233765514336066408193837/15190506250000000000000000 * (7/2 - r) + 6599391658294996234742629596171155388744653921321911/12152405000000000000000000 * (r - 2)) * (w - 0) ^ 13 * (1/2 - w) ^ 6 +
      (2410104916944380358834097972752519668236562494165509/30381012500000000000000000 * (7/2 - r) + 7228767130914785710933628172939831516842581133172267/60762025000000000000000000 * (r - 2)) * (w - 0) ^ 14 * (1/2 - w) ^ 5 +
      (821457734096420479928851035818374787425477588516603/60762025000000000000000000 * (7/2 - r) + 2463717881130759685973672182314621654023011581356141/121524050000000000000000000 * (r - 2)) * (w - 0) ^ 15 * (1/2 - w) ^ 4 +
      (10500718265172272786564417356378781323162318075681/6076202500000000000000000 * (7/2 - r) + 157459579161373543283559915988610157908120422033993/60762025000000000000000000 * (r - 2)) * (w - 0) ^ 16 * (1/2 - w) ^ 3 +
      (4738139092990607511190546611631951266304305319771/30381012500000000000000000 * (7/2 - r) + 7104422845428800354950192920743058053256819013513/30381012500000000000000000 * (r - 2)) * (w - 0) ^ 17 * (1/2 - w) ^ 2 +
      (538510119058869306264599692518496543497140717731/60762025000000000000000000 * (7/2 - r) + 322955059856872412698205879281386070425055507321/24304810000000000000000000 * (r - 2)) * (w - 0) ^ 18 * (1/2 - w) ^ 1 +
      (28994816612823084841715065619865051836365789357/121524050000000000000000000 * (7/2 - r) + 86936443320453149889878742630905297490462939011/243048100000000000000000000 * (r - 2)) * (w - 0) ^ 19 * (1/2 - w) ^ 0 := by
  simp only [NPW2]
  ring

lemma NPW2_p0 {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1/2) (hr1 : 2 ≤ r) (hr2 : r ≤ 7/2) :
    0 ≤ NPW2 w r := by
  have hp : (0 : ℝ) < (1/2) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 0 := by linarith
  have hy : 0 ≤ 1/2 - w := by linarith
  have hu : 0 ≤ 7/2 - r := by linarith
  have hv : 0 ≤ r - 2 := by linarith
  have hR : 0 ≤ NPW2 w r * ((1/2) ^ 19 * (3/2)) := by
    rw [NPW2_c0 w r]
    generalize w - 0 = x at *
    generalize 1/2 - w = y at *
    generalize 7/2 - r = u at *
    generalize r - 2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW2_c1 (w r : ℝ) :
    NPW2 w r * ((1/4) ^ 19 * (3/2)) =
      (28994816612823084841715065619865051836365789357/121524050000000000000000000 * (7/2 - r) + 86936443320453149889878742630905297490462939011/243048100000000000000000000 * (r - 2)) * (w - 1/2) ^ 0 * (3/4 - w) ^ 19 +
      (575684308813177223448559355295314867678568557887/243048100000000000000000000 * (7/2 - r) + 1725826670697105416741029537147741252705832450417/486096200000000000000000000 * (r - 2)) * (w - 1/2) ^ 1 * (3/4 - w) ^ 18 +
      (5416486280739272539584905643502493143692973584559/486096200000000000000000000 * (7/2 - r) + 16234836710896697663093753462959239234347041292693/972192400000000000000000000 * (r - 2)) * (w - 1/2) ^ 2 * (3/4 - w) ^ 17 +
      (32100528819802775812666870261932302266544534035681/972192400000000000000000000 * (7/2 - r) + 19238639330667801880008326691283232517253601382391/388876960000000000000000000 * (r - 2)) * (w - 1/2) ^ 3 * (3/4 - w) ^ 16 +
      (13434169119494077286695191067847342612105784724577/194438480000000000000000000 * (7/2 - r) + 201232138583335649167090386442820995022613509839859/1944384800000000000000000000 * (r - 2)) * (w - 1/2) ^ 4 * (3/4 - w) ^ 15 +
      (210915221503056254952313146798269999534384257895091/1944384800000000000000000000 * (7/2 - r) + 631668484179729035834662575257062774340766591355173/3888769600000000000000000000 * (r - 2)) * (w - 1/2) ^ 5 * (3/4 - w) ^ 14 +
      (515291607872687066838723191436825490252717171872641/3888769600000000000000000000 * (7/2 - r) + 1542685236731763305658930670154023692820694052341401/7777539200000000000000000000 * (r - 2)) * (w - 1/2) ^ 6 * (3/4 - w) ^ 13 +
      (1002361473724627437013556372324797858313755015512127/7777539200000000000000000000 * (7/2 - r) + 2999628485293233455696589321288889263179857804353719/15555078400000000000000000000 * (r - 2)) * (w - 1/2) ^ 7 * (3/4 - w) ^ 12 +
      (49231628178045799688757219061410065857260151970789/486096200000000000000000000 * (7/2 - r) + 471226321036048168615286124987107099779999385780393/3111015680000000000000000000 * (r - 2)) * (w - 1/2) ^ 8 * (3/4 - w) ^ 11 +
      (100911405029244823229323281796884696843070605949687/1555507840000000000000000000 * (7/2 - r) + 3016745460435890205509040641762613801624356472941867/31110156800000000000000000000 * (r - 2)) * (w - 1/2) ^ 9 * (3/4 - w) ^ 10 +
      (1058054653168602222370543681461179358759766320044611/31110156800000000000000000000 * (7/2 - r) + 3161095239360629613787670233094593979774719901888213/62220313600000000000000000000 * (r - 2)) * (w - 1/2) ^ 10 * (3/4 - w) ^ 9 +
      (907950502173015443767005875783807641659260164472921/62220313600000000000000000000 * (7/2 - r) + 2710739491234268630724514228761015005735128934792701/124440627200000000000000000000 * (r - 2)) * (w - 1/2) ^ 11 * (3/4 - w) ^ 8 +
      (1270093943248849521906760564107854608573831849053879/248881254400000000000000000000 * (7/2 - r) + 3788955664494963061291304023239337996589137266723693/497762508800000000000000000000 * (r - 2)) * (w - 1/2) ^ 12 * (3/4 - w) ^ 7 +
      (717712142905651236759690767657482009706411308884481/497762508800000000000000000000 * (7/2 - r) + 427839279352208086465516328578414430523005914410103/199105003520000000000000000000 * (r - 2)) * (w - 1/2) ^ 13 * (3/4 - w) ^ 6 +
      (64577627989044372270643273356744241641772995410103/199105003520000000000000000000 * (7/2 - r) + 961444522378969418450340565558662692313172978540503/1991050035200000000000000000000 * (r - 2)) * (w - 1/2) ^ 14 * (3/4 - w) ^ 5 +
      (113011362891195202394903218942480185819688301005133/1991050035200000000000000000000 * (7/2 - r) + 336137797590710444201126532956274858806164094585329/3982100070400000000000000000000 * (r - 2)) * (w - 1/2) ^ 15 * (3/4 - w) ^ 4 +
      (59345778414874988820774541754770197603244837253211/7964200140800000000000000000000 * (7/2 - r) + 176301293146280272017532708589494398529135127396361/15928400281600000000000000000000 * (r - 2)) * (w - 1/2) ^ 16 * (3/4 - w) ^ 3 +
      (11001704315874084314123131320391929556978122732097/15928400281600000000000000000000 * (7/2 - r) + 32639171482737137566973484574064449417998084845939/31856800563200000000000000000000 * (r - 2)) * (w - 1/2) ^ 17 * (3/4 - w) ^ 2 +
      (1284425518816875680760121728435737242647278682013/31856800563200000000000000000000 * (7/2 - r) + 760974449261293119541042992761480186091383686027/12742720225280000000000000000000 * (r - 2)) * (w - 1/2) ^ 18 * (3/4 - w) ^ 1 +
      (2841802937467956834720248854387466212484525467/2548544045056000000000000000000 * (7/2 - r) + 210111951513251582186935891094749873388088860009/127427202252800000000000000000000 * (r - 2)) * (w - 1/2) ^ 19 * (3/4 - w) ^ 0 := by
  simp only [NPW2]
  ring

lemma NPW2_p1 {w r : ℝ} (h0 : 1/2 ≤ w) (h1 : w ≤ 3/4) (hr1 : 2 ≤ r) (hr2 : r ≤ 7/2) :
    0 ≤ NPW2 w r := by
  have hp : (0 : ℝ) < (1/4) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 1/2 := by linarith
  have hy : 0 ≤ 3/4 - w := by linarith
  have hu : 0 ≤ 7/2 - r := by linarith
  have hv : 0 ≤ r - 2 := by linarith
  have hR : 0 ≤ NPW2 w r * ((1/4) ^ 19 * (3/2)) := by
    rw [NPW2_c1 w r]
    generalize w - 1/2 = x at *
    generalize 3/4 - w = y at *
    generalize 7/2 - r = u at *
    generalize r - 2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW2_c2 (w r : ℝ) :
    NPW2 w r * ((1/8) ^ 19 * (3/2)) =
      (2841802937467956834720248854387466212484525467/2548544045056000000000000000000 * (7/2 - r) + 210111951513251582186935891094749873388088860009/127427202252800000000000000000000 * (r - 2)) * (w - 3/4) ^ 0 * (7/8 - w) ^ 19 +
      (1480718148258087127956111160630664867495891426449/127427202252800000000000000000000 * (7/2 - r) + 4366636743642408989244915864785940922207228160243/254854404505600000000000000000000 * (r - 2)) * (w - 3/4) ^ 1 * (7/8 - w) ^ 18 +
      (14627229250353402950260953283065858547348510613809/254854404505600000000000000000000 * (7/2 - r) + 42992776708744450701425058599878552326913904483027/509708809011200000000000000000000 * (r - 2)) * (w - 3/4) ^ 2 * (7/8 - w) ^ 17 +
      (91025830621991531371193984643253645477788843886323/509708809011200000000000000000000 * (7/2 - r) + 53304291684265755239794178555910253602548755444869/203883523604480000000000000000000 * (r - 2)) * (w - 3/4) ^ 3 * (7/8 - w) ^ 16 +
      (100007511617800993607021827093988718177250279248403/254854404505600000000000000000000 * (7/2 - r) + 291528430564612231851180472547116861726289484940553/509708809011200000000000000000000 * (r - 2)) * (w - 3/4) ^ 4 * (7/8 - w) ^ 15 +
      (65949327761417303683990954501724784942043684378077/101941761802240000000000000000000 * (7/2 - r) + 956365177832856773789038982406944584414726741957731/1019417618022400000000000000000000 * (r - 2)) * (w - 3/4) ^ 5 * (7/8 - w) ^ 14 +
      (845878986323285609959553233018774214405422364501381/1019417618022400000000000000000000 * (7/2 - r) + 2439070896407408708064253041883639266171746728476127/2038835236044800000000000000000000 * (r - 2)) * (w - 3/4) ^ 6 * (7/8 - w) ^ 13 +
      (1727413396556099590038277920700412857670878192469631/2038835236044800000000000000000000 * (7/2 - r) + 4947906297616018183200954878683148330912673861429933/4077670472089600000000000000000000 * (r - 2)) * (w - 3/4) ^ 7 * (7/8 - w) ^ 12 +
      (5699288727564253252750780515569464882110230889543469/8155340944179200000000000000000000 * (7/2 - r) + 3240214339972245050419136367670941688222511016325819/3262136377671680000000000000000000 * (r - 2)) * (w - 3/4) ^ 8 * (7/8 - w) ^ 11 +
      (7661351837997089988917711752805803826642336449999871/16310681888358400000000000000000000 * (7/2 - r) + 21590435386899616521579760025775083699986506682017181/32621363776716800000000000000000000 * (r - 2)) * (w - 3/4) ^ 9 * (7/8 - w) ^ 10 +
      (1685293966694623191881600895117602771092893302729371/6524272755343360000000000000000000 * (7/2 - r) + 23513001316832153751509329335519068171515277754602869/65242727553433600000000000000000000 * (r - 2)) * (w - 3/4) ^ 10 * (7/8 - w) ^ 9 +
      (7582629382528889850461306171886413190221226938718229/65242727553433600000000000000000000 * (7/2 - r) + 20921457375122174264130272902809454891331732019132383/130485455106867200000000000000000000 * (r - 2)) * (w - 3/4) ^ 11 * (7/8 - w) ^ 8 +
      (2779653187425795970661302395616441951028056236269447/65242727553433600000000000000000000 * (7/2 - r) + 7571740060865236432026646734074171463502374137540101/130485455106867200000000000000000000 * (r - 2)) * (w - 3/4) ^ 12 * (7/8 - w) ^ 7 +
      (1645868664878679366761592281075682259466666802193069/130485455106867200000000000000000000 * (7/2 - r) + 883680864905059454184131805413439914463825666920491/52194182042746880000000000000000000 * (r - 2)) * (w - 3/4) ^ 13 * (7/8 - w) ^ 6 +
      (775575587536479301573881023768089039024085609849481/260970910213734400000000000000000000 * (7/2 - r) + 2047804854398986357661867698313901378947456124547851/521941820427468800000000000000000000 * (r - 2)) * (w - 3/4) ^ 14 * (7/8 - w) ^ 5 +
      (56846261018224858013188435613918581564706202484783/104388364085493760000000000000000000 * (7/2 - r) + 736449471705611362864350863370139834836829028693713/1043883640854937600000000000000000000 * (r - 2)) * (w - 3/4) ^ 15 * (7/8 - w) ^ 4 +
      (312480338675020574148167840202482462761698743157787/4175534563419750400000000000000000000 * (7/2 - r) + 792468864669174165626161534811596829590183446999569/8351069126839500800000000000000000000 * (r - 2)) * (w - 3/4) ^ 16 * (7/8 - w) ^ 3 +
      (60625977154659289435345000520437616714964760659577/8351069126839500800000000000000000000 * (7/2 - r) + 150052617258332656891613565800549614519299585492971/16702138253679001600000000000000000000 * (r - 2)) * (w - 3/4) ^ 17 * (7/8 - w) ^ 2 +
      (7406934632974386606051182759027527973238014896009/16702138253679001600000000000000000000 * (7/2 - r) + 3566617273478265165721391415470949201887696278303/6680855301471600640000000000000000000 * (r - 2)) * (w - 3/4) ^ 18 * (7/8 - w) ^ 1 +
      (428773011143362325540861916297114546566078062651/33404276507358003200000000000000000000 * (7/2 - r) + 1000518842536409050893218995790042666643634901681/66808553014716006400000000000000000000 * (r - 2)) * (w - 3/4) ^ 19 * (7/8 - w) ^ 0 := by
  simp only [NPW2]
  ring

lemma NPW2_p2 {w r : ℝ} (h0 : 3/4 ≤ w) (h1 : w ≤ 7/8) (hr1 : 2 ≤ r) (hr2 : r ≤ 7/2) :
    0 ≤ NPW2 w r := by
  have hp : (0 : ℝ) < (1/8) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 3/4 := by linarith
  have hy : 0 ≤ 7/8 - w := by linarith
  have hu : 0 ≤ 7/2 - r := by linarith
  have hv : 0 ≤ r - 2 := by linarith
  have hR : 0 ≤ NPW2 w r * ((1/8) ^ 19 * (3/2)) := by
    rw [NPW2_c2 w r]
    generalize w - 3/4 = x at *
    generalize 7/8 - w = y at *
    generalize 7/2 - r = u at *
    generalize r - 2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW2_c3 (w r : ℝ) :
    NPW2 w r * ((1/16) ^ 19 * (3/2)) =
      (428773011143362325540861916297114546566078062651/33404276507358003200000000000000000000 * (7/2 - r) + 1000518842536409050893218995790042666643634901681/66808553014716006400000000000000000000 * (r - 2)) * (w - 7/8) ^ 0 * (15/16 - w) ^ 19 +
      (9626192369222879343726763710880473207790419779089/66808553014716006400000000000000000000 * (7/2 - r) + 21363401289792664243699568605322939979810226612787/133617106029432012800000000000000000000 * (r - 2)) * (w - 7/8) ^ 1 * (15/16 - w) ^ 18 +
      (4097465296281520931809550131521469316613902891569/5344684241177280512000000000000000000 * (7/2 - r) + 214035640018600967401566933368761553022396465375323/267234212058864025600000000000000000000 * (r - 2)) * (w - 7/8) ^ 2 * (15/16 - w) ^ 17 +
      (687146941482658261685650382269009951270028558820739/267234212058864025600000000000000000000 * (7/2 - r) + 53409504993233093896624157625570500104779601800689/21378736964709122048000000000000000000 * (r - 2)) * (w - 7/8) ^ 3 * (15/16 - w) ^ 16 +
      (814957360744506508810124501487788451405212867936531/133617106029432012800000000000000000000 * (7/2 - r) + 1451028071905598608676737608306446710572294979648057/267234212058864025600000000000000000000 * (r - 2)) * (w - 7/8) ^ 4 * (15/16 - w) ^ 15 +
      (2907804666108823106473169375317038791092233391382889/267234212058864025600000000000000000000 * (7/2 - r) + 4660286840598880615429609434005864425761788137726779/534468424117728051200000000000000000000 * (r - 2)) * (w - 7/8) ^ 5 * (15/16 - w) ^ 14 +
      (8101722994446100391884178462291978031737494233006181/534468424117728051200000000000000000000 * (7/2 - r) + 11444922826922340410855389586552837819864726871876143/1068936848235456102400000000000000000000 * (r - 2)) * (w - 7/8) ^ 6 * (15/16 - w) ^ 13 +
      (3612484401141194241547889252728206032048585396410747/213787369647091220480000000000000000000 * (7/2 - r) + 21955709895949565881921844989904821296477252385681717/2137873696470912204800000000000000000000 * (r - 2)) * (w - 7/8) ^ 7 * (15/16 - w) ^ 12 +
      (65497748601397474854859203295125816750394262703083557/4275747392941824409600000000000000000000 * (7/2 - r) + 13349674901743062242282918948632005373250526535863523/1710298957176729763840000000000000000000 * (r - 2)) * (w - 7/8) ^ 8 * (15/16 - w) ^ 11 +
      (97580975129667116875908987569516205992547918049479407/8551494785883648819200000000000000000000 * (7/2 - r) + 81353051465991974594486934200474790485235330338563789/17102989571767297638400000000000000000000 * (r - 2)) * (w - 7/8) ^ 9 * (15/16 - w) ^ 10 +
      (120133556734857035985399066047928084552583944074951231/17102989571767297638400000000000000000000 * (7/2 - r) + 80729510776128969143854372391544180831656002306757821/34205979143534595276800000000000000000000 * (r - 2)) * (w - 7/8) ^ 10 * (15/16 - w) ^ 9 +
      (122369297956675381975412898111465456303083006361417589/34205979143534595276800000000000000000000 * (7/2 - r) + 67037808566089997025809730263191560803693738836426847/68411958287069190553600000000000000000000 * (r - 2)) * (w - 7/8) ^ 11 * (15/16 - w) ^ 8 +
      (10279563356852400395464118527388850473593911218101323/6841195828706919055360000000000000000000 * (7/2 - r) + 24396938977731812219311330335505615785601543394414949/68411958287069190553600000000000000000000 * (r - 2)) * (w - 7/8) ^ 12 * (15/16 - w) ^ 7 +
      (35308347360460462356199374000034089480473798710369397/68411958287069190553600000000000000000000 * (7/2 - r) + 3275622443198490679694454280134489158876321855621651/27364783314827676221440000000000000000000 * (r - 2)) * (w - 7/8) ^ 13 * (15/16 - w) ^ 6 +
      (19541713269812704966878032327499563163692737009275417/136823916574138381107200000000000000000000 * (7/2 - r) + 10224158769953222555914434573608208172391496749171019/273647833148276762214400000000000000000000 * (r - 2)) * (w - 7/8) ^ 14 * (15/16 - w) ^ 5 +
      (8508476632724652102477287351624233722442452372620227/273647833148276762214400000000000000000000 * (7/2 - r) + 5583445706278289442675993827340732093541069744159817/547295666296553524428800000000000000000000 * (r - 2)) * (w - 7/8) ^ 15 * (15/16 - w) ^ 4 +
      (11227692581029774940482005082854406997343916641278547/2189182665186214097715200000000000000000000 * (7/2 - r) + 9683225153554875773174070067788300474246807515446521/4378365330372428195430400000000000000000000 * (r - 2)) * (w - 7/8) ^ 16 * (15/16 - w) ^ 3 +
      (527508202950278619333239766810433207049365808867717/875673066074485639086080000000000000000000 * (7/2 - r) + 3002240782164920063837175680067370140563606024741579/8756730660744856390860800000000000000000000 * (r - 2)) * (w - 7/8) ^ 17 * (15/16 - w) ^ 2 +
      (392944455838815891124683999123722299364496806264257/8756730660744856390860800000000000000000000 * (7/2 - r) + 116178255099145634598086504830247164396068883400359/3502692264297942556344320000000000000000000 * (r - 2)) * (w - 7/8) ^ 18 * (15/16 - w) ^ 1 +
      (27891770579633871433520311784843654339068643795947/17513461321489712781721600000000000000000000 * (7/2 - r) + 52337235960709815670829221692982385936475643108289/35026922642979425563443200000000000000000000 * (r - 2)) * (w - 7/8) ^ 19 * (15/16 - w) ^ 0 := by
  simp only [NPW2]
  ring

lemma NPW2_p3 {w r : ℝ} (h0 : 7/8 ≤ w) (h1 : w ≤ 15/16) (hr1 : 2 ≤ r) (hr2 : r ≤ 7/2) :
    0 ≤ NPW2 w r := by
  have hp : (0 : ℝ) < (1/16) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 7/8 := by linarith
  have hy : 0 ≤ 15/16 - w := by linarith
  have hu : 0 ≤ 7/2 - r := by linarith
  have hv : 0 ≤ r - 2 := by linarith
  have hR : 0 ≤ NPW2 w r * ((1/16) ^ 19 * (3/2)) := by
    rw [NPW2_c3 w r]
    generalize w - 7/8 = x at *
    generalize 15/16 - w = y at *
    generalize 7/2 - r = u at *
    generalize r - 2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW2_c4 (w r : ℝ) :
    NPW2 w r * ((1/16) ^ 19 * (3/2)) =
      (27891770579633871433520311784843654339068643795947/17513461321489712781721600000000000000000000 * (7/2 - r) + 52337235960709815670829221692982385936475643108289/35026922642979425563443200000000000000000000 * (r - 2)) * (w - 15/16) ^ 0 * (1 - w) ^ 19 +
      (8562449073389229132012620299269195817362964116171/547295666296553524428800000000000000000000 * (7/2 - r) + 25844762984859895297207668000964344425793300128481/1094591332593107048857600000000000000000000 * (r - 2)) * (w - 15/16) ^ 1 * (1 - w) ^ 18 +
      (652409333535349749128633134830917067708251212283/8551494785883648819200000000000000000000 * (7/2 - r) + 2921611665084358261174193661806861992294416973099/17102989571767297638400000000000000000000 * (r - 2)) * (w - 15/16) ^ 2 * (1 - w) ^ 17 +
      (404006732867420140506176054387816291907563743999/1710298957176729763840000000000000000000 * (7/2 - r) + 12473768118477211834200219213741574706198036233663/17102989571767297638400000000000000000000 * (r - 2)) * (w - 15/16) ^ 3 * (1 - w) ^ 16 +
      (1098105552341384819106825595737522778587036526423/2137873696470912204800000000000000000000 * (7/2 - r) + 1780770516352082211607761831446780100267315042427/855149478588364881920000000000000000000 * (r - 2)) * (w - 15/16) ^ 4 * (1 - w) ^ 15 +
      (7049539563120259761670793395562920802000586053/8351069126839500800000000000000000000 * (7/2 - r) + 71668967844399326095147882086857605072300028401/16702138253679001600000000000000000000 * (r - 2)) * (w - 15/16) ^ 5 * (1 - w) ^ 14 +
      (4712273376121555995168256261468477300926706419/4175534563419750400000000000000000000 * (7/2 - r) + 224070287098997066681494971242666398613783318091/33404276507358003200000000000000000000 * (r - 2)) * (w - 15/16) ^ 6 * (1 - w) ^ 13 +
      (342553207743939637987394336631788539482701703/260970910213734400000000000000000000 * (7/2 - r) + 17171175662185208402682507814968747422065561401/2087767281709875200000000000000000000 * (r - 2)) * (w - 15/16) ^ 7 * (1 - w) ^ 12 +
      (71339815014150830904460311482689015873430997/52194182042746880000000000000000000 * (7/2 - r) + 2108404483673147310584231115923055136015493979/260970910213734400000000000000000000 * (r - 2)) * (w - 15/16) ^ 8 * (1 - w) ^ 11 +
      (5068882270138809850502514484491387226438803/4077670472089600000000000000000000 * (7/2 - r) + 41943846731004526976527112825758789815133701/6524272755343360000000000000000000 * (r - 2)) * (w - 15/16) ^ 9 * (1 - w) ^ 10 +
      (1916336795074523462331241074946609677944613/2038835236044800000000000000000000 * (7/2 - r) + 4235019005838287284920882200243371725154959/1019417618022400000000000000000000 * (r - 2)) * (w - 15/16) ^ 10 * (1 - w) ^ 9 +
      (72106109999422868160265358690360768360363/127427202252800000000000000000000 * (7/2 - r) + 69112874550698756598073723358641410637631/31856800563200000000000000000000 * (r - 2)) * (w - 15/16) ^ 11 * (1 - w) ^ 8 +
      (4187358413153329430146455850273293821607/15928400281600000000000000000000 * (7/2 - r) + 14424762037194981863035557856139301821913/15928400281600000000000000000000 * (r - 2)) * (w - 15/16) ^ 12 * (1 - w) ^ 7 +
      (3654381749015902225702522259906613137/39821000704000000000000000000 * (7/2 - r) + 295869083352768797561953883633985766661/995525017600000000000000000000 * (r - 2)) * (w - 15/16) ^ 13 * (1 - w) ^ 6 +
      (2904576576765901767349939848735821051/124440627200000000000000000000 * (7/2 - r) + 1865494771658177135784240942433035541/24888125440000000000000000000 * (r - 2)) * (w - 15/16) ^ 14 * (1 - w) ^ 5 +
      (32250391051977282960826851414926919/7777539200000000000000000000 * (7/2 - r) + 27398752883507301569107900732151961/1944384800000000000000000000 * (r - 2)) * (w - 15/16) ^ 15 * (1 - w) ^ 4 +
      (238392506471500287151470047237049/486096200000000000000000000 * (7/2 - r) + 1847233355488737057143670328750449/972192400000000000000000000 * (r - 2)) * (w - 15/16) ^ 16 * (1 - w) ^ 3 +
      (2461957469397817236381392532171/60762025000000000000000000 * (7/2 - r) + 21559406049746981049133792135773/121524050000000000000000000 * (r - 2)) * (w - 15/16) ^ 17 * (1 - w) ^ 2 +
      (1373851913314605185432360763/379762656250000000000000 * (7/2 - r) + 2752285341718123297457648013/237351660156250000000000 * (r - 2)) * (w - 15/16) ^ 18 * (1 - w) ^ 1 +
      (74547486507416636393937729/237351660156250000000000 * (7/2 - r) + 49387372162429011877062729/94940664062500000000000 * (r - 2)) * (w - 15/16) ^ 19 * (1 - w) ^ 0 := by
  simp only [NPW2]
  ring

lemma NPW2_p4 {w r : ℝ} (h0 : 15/16 ≤ w) (h1 : w ≤ 1) (hr1 : 2 ≤ r) (hr2 : r ≤ 7/2) :
    0 ≤ NPW2 w r := by
  have hp : (0 : ℝ) < (1/16) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 15/16 := by linarith
  have hy : 0 ≤ 1 - w := by linarith
  have hu : 0 ≤ 7/2 - r := by linarith
  have hv : 0 ≤ r - 2 := by linarith
  have hR : 0 ≤ NPW2 w r * ((1/16) ^ 19 * (3/2)) := by
    rw [NPW2_c4 w r]
    generalize w - 15/16 = x at *
    generalize 1 - w = y at *
    generalize 7/2 - r = u at *
    generalize r - 2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW2_nonneg {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1) (hr1 : 2 ≤ r) (hr2 : r ≤ 7/2) :
    0 ≤ NPW2 w r := by
  rcases le_total w (1/2) with hw0 | hw0
  · exact NPW2_p0 h0 hw0 hr1 hr2
  rcases le_total w (3/4) with hw1 | hw1
  · exact NPW2_p1 hw0 hw1 hr1 hr2
  rcases le_total w (7/8) with hw2 | hw2
  · exact NPW2_p2 hw1 hw2 hr1 hr2
  rcases le_total w (15/16) with hw3 | hw3
  · exact NPW2_p3 hw2 hw3 hr1 hr2
  exact NPW2_p4 hw3 h1 hr1 hr2

lemma RPW2_c0 (w r : ℝ) :
    RPW2 w r * ((1/2) ^ 20 * (3/2)) =
      (3691407867553150507537638462008356407750255487677/59337915039062500000000 * (7/2 - r) + 5537163988729314612913715188006271726970255487677/59337915039062500000000 * (r - 2)) * (w - 0) ^ 0 * (1/2 - w) ^ 20 +
      (18818763757034141641809018753005112810640497064593/29668957519531250000000 * (7/2 - r) + 28228148856689136473262525567751133940295898352093/29668957519531250000000 * (r - 2)) * (w - 0) ^ 1 * (1/2 - w) ^ 19 +
      (11667430814821796717102006699098651477431943515676473/3797626562500000000000000 * (7/2 - r) + 7000372594475208440139452429748660110432037569287263/1519050625000000000000000 * (r - 2)) * (w - 0) ^ 2 * (1/2 - w) ^ 18 +
      (3569670006236511260885192469033450194595508695718641/379762656250000000000000 * (7/2 - r) + 53543538913537414438900471444580887980875875510507761/3797626562500000000000000 * (r - 2)) * (w - 0) ^ 3 * (1/2 - w) ^ 17 +
      (309477494830535334469444382466066410806113236140992873/15190506250000000000000000 * (7/2 - r) + 464193832085418834777392915390590644694299995651722767/15190506250000000000000000 * (r - 2)) * (w - 0) ^ 4 * (1/2 - w) ^ 16 +
      (252552159641306091420982869947003810879379410535909291/7595253125000000000000000 * (7/2 - r) + 7576011746461647202135766003325196769322534605531091/151905062500000000000000 * (r - 2)) * (w - 0) ^ 5 * (1/2 - w) ^ 15 +
      (644128481210867447930685727628004964553980924894872153/15190506250000000000000000 * (7/2 - r) + 120761653024188203976825495653893298761129645496243301/1898813281250000000000000 * (r - 2)) * (w - 0) ^ 6 * (1/2 - w) ^ 14 +
      (657207780749682483661440940149563894227868424306483171/15190506250000000000000000 * (7/2 - r) + 98567477557773145865764459483173040123232608928368953/1519050625000000000000000 * (r - 2)) * (w - 0) ^ 7 * (1/2 - w) ^ 13 +
      (43590757486081789133981081476205161869457740126521163/1215240500000000000000000 * (7/2 - r) + 102147312826531394611869966952369855748085419850855549/1898813281250000000000000 * (r - 2)) * (w - 0) ^ 8 * (1/2 - w) ^ 12 +
      (741428125503454483186927157753335313107177255439830653/30381012500000000000000000 * (7/2 - r) + 1111885223529583686479618501248945512046318739601074307/30381012500000000000000000 * (r - 2)) * (w - 0) ^ 9 * (1/2 - w) ^ 11 +
      (104050581258566991460323168700183454502632873172081627/7595253125000000000000000 * (7/2 - r) + 2496492769223726380923975216460883230861484784819659529/121524050000000000000000000 * (r - 2)) * (w - 0) ^ 10 * (1/2 - w) ^ 10 +
      (386216435734623211563248215859220125511860143480097457/60762025000000000000000000 * (7/2 - r) + 36194925716284733736918142725092271539274536472075867/3797626562500000000000000 * (r - 2)) * (w - 0) ^ 11 * (1/2 - w) ^ 9 +
      (591406939966449218490702527739706600352304031950326781/243048100000000000000000000 * (7/2 - r) + 177345539295438601164961364226598743970931709519771669/48609620000000000000000000 * (r - 2)) * (w - 0) ^ 12 * (1/2 - w) ^ 8 +
      (4644641648962450470698944967592704235979388569335237/6076202500000000000000000 * (7/2 - r) + 139267080720695269722524614754527981560821881510259091/121524050000000000000000000 * (r - 2)) * (w - 0) ^ 13 * (1/2 - w) ^ 7 +
      (5928097876965061921637859737022442858328543288462193/30381012500000000000000000 * (7/2 - r) + 35546686203750700606391814969012932393075702813014923/121524050000000000000000000 * (r - 2)) * (w - 0) ^ 14 * (1/2 - w) ^ 6 +
      (968571555679815191250721695925987922774055321740241/24304810000000000000000000 * (7/2 - r) + 14518029439404313116863948218932707669819535157590159/243048100000000000000000000 * (r - 2)) * (w - 0) ^ 15 * (1/2 - w) ^ 5 +
      (1545576594841149131944581376050660995737782208743111/243048100000000000000000000 * (7/2 - r) + 4632793897412219069964899644679620533015228011679507/486096200000000000000000000 * (r - 2)) * (w - 0) ^ 16 * (1/2 - w) ^ 4 +
      (23214644642942638667054454905221496160335524177149/30381012500000000000000000 * (7/2 - r) + 27830104564316493599333127185958847425599632213857/24304810000000000000000000 * (r - 2)) * (w - 0) ^ 17 * (1/2 - w) ^ 3 +
      (1580854864636923821149326777338975321527716996837/24304810000000000000000000 * (7/2 - r) + 23685829734956769182493911402573455377804659740239/243048100000000000000000000 * (r - 2)) * (w - 0) ^ 18 * (1/2 - w) ^ 2 +
      (849962124134857914549170038376066171421883377663/243048100000000000000000000 * (7/2 - r) + 2546554326829779983357442926661800864145518482449/486096200000000000000000000 * (r - 2)) * (w - 0) ^ 19 * (1/2 - w) ^ 1 +
      (86836006586373131487087436064731511170856613789/972192400000000000000000000 * (7/2 - r) + 260119257058652565478995627911822143578870710547/1944384800000000000000000000 * (r - 2)) * (w - 0) ^ 20 * (1/2 - w) ^ 0 := by
  simp only [RPW2]
  ring

lemma RPW2_p0 {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1/2) (hr1 : 2 ≤ r) (hr2 : r ≤ 7/2) :
    0 ≤ RPW2 w r := by
  have hp : (0 : ℝ) < (1/2) ^ 20 * (3/2) := by norm_num
  have hx : 0 ≤ w - 0 := by linarith
  have hy : 0 ≤ 1/2 - w := by linarith
  have hu : 0 ≤ 7/2 - r := by linarith
  have hv : 0 ≤ r - 2 := by linarith
  have hR : 0 ≤ RPW2 w r * ((1/2) ^ 20 * (3/2)) := by
    rw [RPW2_c0 w r]
    generalize w - 0 = x at *
    generalize 1/2 - w = y at *
    generalize 7/2 - r = u at *
    generalize r - 2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW2_c1 (w r : ℝ) :
    RPW2 w r * ((1/4) ^ 20 * (3/2)) =
      (86836006586373131487087436064731511170856613789/972192400000000000000000000 * (7/2 - r) + 260119257058652565478995627911822143578870710547/1944384800000000000000000000 * (r - 2)) * (w - 1/2) ^ 0 * (3/4 - w) ^ 20 +
      (113144493665184764439285375648726624035241457293/121524050000000000000000000 * (7/2 - r) + 338808632262502124706872873003882822384385543939/243048100000000000000000000 * (r - 2)) * (w - 1/2) ^ 1 * (3/4 - w) ^ 19 +
      (8966200772713701585840909007253404939542039672753/1944384800000000000000000000 * (7/2 - r) + 5367618093276020422353682767091291151712797895891/777753920000000000000000000 * (r - 2)) * (w - 1/2) ^ 2 * (3/4 - w) ^ 18 +
      (14027915699496335193082975989308922491873054878893/972192400000000000000000000 * (7/2 - r) + 41969047082150648348223290203858048605183890419413/1944384800000000000000000000 * (r - 2)) * (w - 1/2) ^ 3 * (3/4 - w) ^ 17 +
      (99522531222405481020131997000680777766818024576613/3111015680000000000000000000 * (7/2 - r) + 1487947752514122950014689705599826179763660088018959/31110156800000000000000000000 * (r - 2)) * (w - 1/2) ^ 4 * (3/4 - w) ^ 16 +
      (207725817650191027967991452793154526598854100702387/3888769600000000000000000000 * (7/2 - r) + 620742038396886578962673812250134829335401084915753/7777539200000000000000000000 * (r - 2)) * (w - 1/2) ^ 5 * (3/4 - w) ^ 15 +
      (271052201040984817124119204426923228827315775310623/3888769600000000000000000000 * (7/2 - r) + 3161685172776421792203844144357726249684335073329/30381012500000000000000000 * (r - 2)) * (w - 1/2) ^ 6 * (3/4 - w) ^ 14 +
      (1132067495836206278580988760625015991888190591487267/15555078400000000000000000000 * (7/2 - r) + 27021517324590491877435396602686096655152556255223/248881254400000000000000000 * (r - 2)) * (w - 1/2) ^ 7 * (3/4 - w) ^ 13 +
      (7685028839420173034280835426849335639587728093678827/124440627200000000000000000000 * (7/2 - r) + 22908020887886375816632114392438926299598115783143427/248881254400000000000000000000 * (r - 2)) * (w - 1/2) ^ 8 * (3/4 - w) ^ 12 +
      (535189942863364867421465022602676789658590036652407/12444062720000000000000000000 * (7/2 - r) + 7968258267100977637212884802023955302474801302612353/124440627200000000000000000000 * (r - 2)) * (w - 1/2) ^ 9 * (3/4 - w) ^ 11 +
      (1230188422303849942018948809770614085235636533919051/49776250880000000000000000000 * (7/2 - r) + 18294261776643826184605745263690761229043126332150779/497762508800000000000000000000 * (r - 2)) * (w - 1/2) ^ 10 * (3/4 - w) ^ 10 +
      (2921734408746794437299594663183329862196227998043177/248881254400000000000000000000 * (7/2 - r) + 8678439791343899821340748213589722686503340858944581/497762508800000000000000000000 * (r - 2)) * (w - 1/2) ^ 11 * (3/4 - w) ^ 9 +
      (9161319898853898923668043631756269969863614122690511/1991050035200000000000000000000 * (7/2 - r) + 5434401999773556806411923759308102614733034345513023/796420014080000000000000000000 * (r - 2)) * (w - 1/2) ^ 12 * (3/4 - w) ^ 8 +
      (1473359240354963047548705334683586256868411892188561/995525017600000000000000000000 * (7/2 - r) + 4362800265565637013786698605413332990714661460174971/1991050035200000000000000000000 * (r - 2)) * (w - 1/2) ^ 13 * (3/4 - w) ^ 7 +
      (77020136101062703121436434749315923799347926282703/199105003520000000000000000000 * (7/2 - r) + 1138279485205800502421158487715604257547508160396543/1991050035200000000000000000000 * (r - 2)) * (w - 1/2) ^ 14 * (3/4 - w) ^ 6 +
      (322140646020219074285086380102148489266296168265897/3982100070400000000000000000000 * (7/2 - r) + 190058658929376369965064218966801356755948148714077/1592840028160000000000000000000 * (r - 2)) * (w - 1/2) ^ 15 * (3/4 - w) ^ 5 +
      (842202673936025105953371616293365401274774503256589/63713601126400000000000000000000 * (7/2 - r) + 2479021054705442577064370909595460073835045995599527/127427202252800000000000000000000 * (r - 2)) * (w - 1/2) ^ 16 * (3/4 - w) ^ 4 +
      (25906760645460950879187969979836772089011867279631/15928400281600000000000000000000 * (7/2 - r) + 15214800335096712814280802827134294100018412324081/6371360112640000000000000000000 * (r - 2)) * (w - 1/2) ^ 17 * (3/4 - w) ^ 3 +
      (18064937219259090427777770801973412757453209860881/127427202252800000000000000000000 * (7/2 - r) + 52907979402059753498815481198323101329809222209651/254854404505600000000000000000000 * (r - 2)) * (w - 1/2) ^ 18 * (3/4 - w) ^ 2 +
      (49728106857810458613911333664398818409917281411/6371360112640000000000000000000 * (7/2 - r) + 726129303311250827902991509557842092096003690797/63713601126400000000000000000000 * (r - 2)) * (w - 1/2) ^ 19 * (3/4 - w) ^ 1 +
      (208085204011155625533575947951275390010683064041/1019417618022400000000000000000000 * (7/2 - r) + 605800772848806783157637622062882000327807758011/2038835236044800000000000000000000 * (r - 2)) * (w - 1/2) ^ 20 * (3/4 - w) ^ 0 := by
  simp only [RPW2]
  ring

lemma RPW2_p1 {w r : ℝ} (h0 : 1/2 ≤ w) (h1 : w ≤ 3/4) (hr1 : 2 ≤ r) (hr2 : r ≤ 7/2) :
    0 ≤ RPW2 w r := by
  have hp : (0 : ℝ) < (1/4) ^ 20 * (3/2) := by norm_num
  have hx : 0 ≤ w - 1/2 := by linarith
  have hy : 0 ≤ 3/4 - w := by linarith
  have hu : 0 ≤ 7/2 - r := by linarith
  have hv : 0 ≤ r - 2 := by linarith
  have hR : 0 ≤ RPW2 w r * ((1/4) ^ 20 * (3/2)) := by
    rw [RPW2_c1 w r]
    generalize w - 1/2 = x at *
    generalize 3/4 - w = y at *
    generalize 7/2 - r = u at *
    generalize r - 2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW2_c2 (w r : ℝ) :
    RPW2 w r * ((1/8) ^ 20 * (3/2)) =
      (208085204011155625533575947951275390010683064041/1019417618022400000000000000000000 * (7/2 - r) + 605800772848806783157637622062882000327807758011/2038835236044800000000000000000000 * (r - 2)) * (w - 3/4) ^ 0 * (7/8 - w) ^ 20 +
      (45286151434196641537887434907727124550542188167/20388352360448000000000000000000 * (7/2 - r) + 3277977166242095124140632254480493268149086843789/1019417618022400000000000000000000 * (r - 2)) * (w - 3/4) ^ 1 * (7/8 - w) ^ 19 +
      (23412431034958730262882837196575497539724055964419/2038835236044800000000000000000000 * (7/2 - r) + 13472330754821611709502766988060905521591431186229/815534094417920000000000000000000 * (r - 2)) * (w - 3/4) ^ 2 * (7/8 - w) ^ 18 +
      (76458436051637258341476946040413089198455122635387/2038835236044800000000000000000000 * (7/2 - r) + 218410713318164355985997779345876570254406269517809/4077670472089600000000000000000000 * (r - 2)) * (w - 3/4) ^ 3 * (7/8 - w) ^ 17 +
      (1415088776364763045986592268917401921322198777466301/16310681888358400000000000000000000 * (7/2 - r) + 4009509999216777529586730219912367360637328260431671/32621363776716800000000000000000000 * (r - 2)) * (w - 3/4) ^ 4 * (7/8 - w) ^ 16 +
      (308149866174402776719138650548450153836504104276627/2038835236044800000000000000000000 * (7/2 - r) + 173018856209941182159641404102926384667210783902789/815534094417920000000000000000000 * (r - 2)) * (w - 3/4) ^ 5 * (7/8 - w) ^ 15 +
      (335539218784208663403675503857578215576616553044237/1631068188835840000000000000000000 * (7/2 - r) + 4661219370008643271744831985261796748418519773968387/16310681888358400000000000000000000 * (r - 2)) * (w - 3/4) ^ 6 * (7/8 - w) ^ 14 +
      (1826962960346854572817984883207052255434205366207843/8155340944179200000000000000000000 * (7/2 - r) + 200681335574023436960421803246458864411705173281457/652427275534336000000000000000000 * (r - 2)) * (w - 3/4) ^ 7 * (7/8 - w) ^ 13 +
      (25866418284991787490385581578936606522707850625500289/130485455106867200000000000000000000 * (7/2 - r) + 70111040681062460646295662202061828468212971721933443/260970910213734400000000000000000000 * (r - 2)) * (w - 3/4) ^ 8 * (7/8 - w) ^ 12 +
      (9391772943673835534544003612083031971987897769744057/65242727553433600000000000000000000 * (7/2 - r) + 25089414078178967984429421471584572045305131762944107/130485455106867200000000000000000000 * (r - 2)) * (w - 3/4) ^ 9 * (7/8 - w) ^ 11 +
      (22511650998519210360432947673346900722648614415071337/260970910213734400000000000000000000 * (7/2 - r) + 59178845270545372108160957402632457206954643422718139/521941820427468800000000000000000000 * (r - 2)) * (w - 3/4) ^ 10 * (7/8 - w) ^ 10 +
      (2230518396577035928487981134960636098799438811192433/52194182042746880000000000000000000 * (7/2 - r) + 28803648377866562731442186441992369587740966409286239/521941820427468800000000000000000000 * (r - 2)) * (w - 3/4) ^ 11 * (7/8 - w) ^ 9 +
      (36484459507981150722889122089079066999659661891812073/2087767281709875200000000000000000000 * (7/2 - r) + 18484456783339077053246746587872300078769521558089407/835106912683950080000000000000000000 * (r - 2)) * (w - 3/4) ^ 12 * (7/8 - w) ^ 8 +
      (3062517908991870205493170874368492604658053566371471/521941820427468800000000000000000000 * (7/2 - r) + 7596966396120396300989901318999111483004828386249357/1043883640854937600000000000000000000 * (r - 2)) * (w - 3/4) ^ 13 * (7/8 - w) ^ 7 +
      (3345022462128100425208045661157547200892419568012689/2087767281709875200000000000000000000 * (7/2 - r) + 8113219803094584784078378157014994732722714694515059/4175534563419750400000000000000000000 * (r - 2)) * (w - 3/4) ^ 14 * (7/8 - w) ^ 6 +
      (146322102416255531093359216433006881268786624466699/417553456341975040000000000000000000 * (7/2 - r) + 1732752206119907402956738501319163299089279873916421/4175534563419750400000000000000000000 * (r - 2)) * (w - 3/4) ^ 15 * (7/8 - w) ^ 5 +
      (801323170378975168843341035200969343023854039571089/13361710602943201280000000000000000000 * (7/2 - r) + 9257145005248278301850430865870888883864706445032063/133617106029432012800000000000000000000 * (r - 2)) * (w - 3/4) ^ 16 * (7/8 - w) ^ 4 +
      (258644055875519185534167698747022339771964304183511/33404276507358003200000000000000000000 * (7/2 - r) + 116542511057644725434978180415697992247423579315713/13361710602943201280000000000000000000 * (r - 2)) * (w - 3/4) ^ 17 * (7/8 - w) ^ 3 +
      (94840204937443001479690340248244298881766981694947/133617106029432012800000000000000000000 * (7/2 - r) + 208416326512041858012636319406377372016746900356009/267234212058864025600000000000000000000 * (r - 2)) * (w - 3/4) ^ 18 * (7/8 - w) ^ 2 +
      (5506812928131976341299327635558715918824859343027/133617106029432012800000000000000000000 * (7/2 - r) + 11819469496145442644994309275492303586258742787097/267234212058864025600000000000000000000 * (r - 2)) * (w - 3/4) ^ 19 * (7/8 - w) ^ 1 +
      (1219194722856816912648567403556480411519649674673/1068936848235456102400000000000000000000 * (7/2 - r) + 2562443355667264375219934918474281275765456965907/2137873696470912204800000000000000000000 * (r - 2)) * (w - 3/4) ^ 20 * (7/8 - w) ^ 0 := by
  simp only [RPW2]
  ring

lemma RPW2_p2 {w r : ℝ} (h0 : 3/4 ≤ w) (h1 : w ≤ 7/8) (hr1 : 2 ≤ r) (hr2 : r ≤ 7/2) :
    0 ≤ RPW2 w r := by
  have hp : (0 : ℝ) < (1/8) ^ 20 * (3/2) := by norm_num
  have hx : 0 ≤ w - 3/4 := by linarith
  have hy : 0 ≤ 7/8 - w := by linarith
  have hu : 0 ≤ 7/2 - r := by linarith
  have hv : 0 ≤ r - 2 := by linarith
  have hR : 0 ≤ RPW2 w r * ((1/8) ^ 20 * (3/2)) := by
    rw [RPW2_c2 w r]
    generalize w - 3/4 = x at *
    generalize 7/8 - w = y at *
    generalize 7/2 - r = u at *
    generalize r - 2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW2_c3 (w r : ℝ) :
    RPW2 w r * ((1/8) ^ 20 * (3/2)) =
      (1219194722856816912648567403556480411519649674673/1068936848235456102400000000000000000000 * (7/2 - r) + 2562443355667264375219934918474281275765456965907/2137873696470912204800000000000000000000 * (r - 2)) * (w - 7/8) ^ 0 * (1 - w) ^ 20 +
      (294580343076054110971754691111843069386694515169/66808553014716006400000000000000000000 * (7/2 - r) + 496373641095439615552682658439551396284271021219/133617106029432012800000000000000000000 * (r - 2)) * (w - 7/8) ^ 1 * (1 - w) ^ 19 +
      (685943525305423443325094450624381377338401247/65242727553433600000000000000000000 * (7/2 - r) + 5290243060361627243645281626419056516861496499/521941820427468800000000000000000000 * (r - 2)) * (w - 7/8) ^ 2 * (1 - w) ^ 18 +
      (904092331365866907127559775291056659984675869/41755345634197504000000000000000000 * (7/2 - r) + 68795495139148424452829319840394914266075791107/2087767281709875200000000000000000000 * (r - 2)) * (w - 7/8) ^ 3 * (1 - w) ^ 17 +
      (39285719044801931010327062119496263967840191383/1043883640854937600000000000000000000 * (7/2 - r) + 33942029631376286772516222139910742531227948937/417553456341975040000000000000000000 * (r - 2)) * (w - 7/8) ^ 4 * (1 - w) ^ 16 +
      (6643922093909072127211059487814743127168595759/130485455106867200000000000000000000 * (7/2 - r) + 7161167921029360311719017288690369420099537803/52194182042746880000000000000000000 * (r - 2)) * (w - 7/8) ^ 5 * (1 - w) ^ 15 +
      (432522118160032300202145669070707860651927781/8155340944179200000000000000000000 * (7/2 - r) + 5406949654825963126830445243527506105605654497/32621363776716800000000000000000000 * (r - 2)) * (w - 7/8) ^ 6 * (1 - w) ^ 14 +
      (89673753730879694471313293318824717658772573/2038835236044800000000000000000000 * (7/2 - r) + 1230706236645635030309835523845517858451423703/8155340944179200000000000000000000 * (r - 2)) * (w - 7/8) ^ 7 * (1 - w) ^ 13 +
      (24747233031732770685815229195161736428795541/815534094417920000000000000000000 * (7/2 - r) + 438946984668164638190124369588181555021860543/4077670472089600000000000000000000 * (r - 2)) * (w - 7/8) ^ 8 * (1 - w) ^ 12 +
      (4560152773063466363057739266391912148091439/254854404505600000000000000000000 * (7/2 - r) + 3143726404707702680356304563400278989867441/50970880901120000000000000000000 * (r - 2)) * (w - 7/8) ^ 9 * (1 - w) ^ 11 +
      (286095108147770037727895959215605517658563/31856800563200000000000000000000 * (7/2 - r) + 3659268016335882021504427262654674114346733/127427202252800000000000000000000 * (r - 2)) * (w - 7/8) ^ 10 * (1 - w) ^ 10 +
      (29778003879573981441824509978148104343109/7964200140800000000000000000000 * (7/2 - r) + 43285308483560921544520307179184677283031/3982100070400000000000000000000 * (r - 2)) * (w - 7/8) ^ 11 * (1 - w) ^ 9 +
      (2496266328655882852855485663634239463767/1991050035200000000000000000000 * (7/2 - r) + 6608925711718053157016666700061626580473/1991050035200000000000000000000 * (r - 2)) * (w - 7/8) ^ 12 * (1 - w) ^ 8 +
      (16441706412101194098039207017300962833/49776250880000000000000000000 * (7/2 - r) + 100381320508805094551903159767892640321/124440627200000000000000000000 * (r - 2)) * (w - 7/8) ^ 13 * (1 - w) ^ 7 +
      (4172317636109933896364773193921288529/62220313600000000000000000000 * (7/2 - r) + 476684054932279837372649599427241411/3111015680000000000000000000 * (r - 2)) * (w - 7/8) ^ 14 * (1 - w) ^ 6 +
      (16085790077701452120029611387797129/1555507840000000000000000000 * (7/2 - r) + 86579447239028148928411078636205463/3888769600000000000000000000 * (r - 2)) * (w - 7/8) ^ 15 * (1 - w) ^ 5 +
      (4674246122537042862796499115303021/3888769600000000000000000000 * (7/2 - r) + 9394318471723480671464428214981193/3888769600000000000000000000 * (r - 2)) * (w - 7/8) ^ 16 * (1 - w) ^ 4 +
      (12742936240122851088179275295391/121524050000000000000000000 * (7/2 - r) + 11581477605979871301151036811307/60762025000000000000000000 * (r - 2)) * (w - 7/8) ^ 17 * (1 - w) ^ 3 +
      (81095764692092924813555398959/12152405000000000000000000 * (7/2 - r) + 1283739342775793543221641667503/121524050000000000000000000 * (r - 2)) * (w - 7/8) ^ 18 * (1 - w) ^ 2 +
      (940350367934834770906266087/3797626562500000000000000 * (7/2 - r) + 528911569735043700494555217/1519050625000000000000000 * (r - 2)) * (w - 7/8) ^ 19 * (1 - w) ^ 1 +
      (665385011763307083/195312500000000000 * (7/2 - r) + 3534842806315024581/781250000000000000 * (r - 2)) * (w - 7/8) ^ 20 * (1 - w) ^ 0 := by
  simp only [RPW2]
  ring

lemma RPW2_p3 {w r : ℝ} (h0 : 7/8 ≤ w) (h1 : w ≤ 1) (hr1 : 2 ≤ r) (hr2 : r ≤ 7/2) :
    0 ≤ RPW2 w r := by
  have hp : (0 : ℝ) < (1/8) ^ 20 * (3/2) := by norm_num
  have hx : 0 ≤ w - 7/8 := by linarith
  have hy : 0 ≤ 1 - w := by linarith
  have hu : 0 ≤ 7/2 - r := by linarith
  have hv : 0 ≤ r - 2 := by linarith
  have hR : 0 ≤ RPW2 w r * ((1/8) ^ 20 * (3/2)) := by
    rw [RPW2_c3 w r]
    generalize w - 7/8 = x at *
    generalize 1 - w = y at *
    generalize 7/2 - r = u at *
    generalize r - 2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW2_nonneg {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1) (hr1 : 2 ≤ r) (hr2 : r ≤ 7/2) :
    0 ≤ RPW2 w r := by
  rcases le_total w (1/2) with hw0 | hw0
  · exact RPW2_p0 h0 hw0 hr1 hr2
  rcases le_total w (3/4) with hw1 | hw1
  · exact RPW2_p1 hw0 hw1 hr1 hr2
  rcases le_total w (7/8) with hw2 | hw2
  · exact RPW2_p2 hw1 hw2 hr1 hr2
  exact RPW2_p3 hw2 h1 hr1 hr2


lemma gvW2_nonneg : NonnegL gvW2 := by
  intro c hc
  simp only [gvW2, List.mem_cons, List.not_mem_nil, or_false] at hc
  rcases hc with rfl | rfl | rfl | rfl <;> norm_num

lemma gvW2_pos : 0 < pl gvW2 0 := by
  simp only [pl, gvW2]
  norm_num

lemma p0W2_eq : ∀ T, pl p0W2 T = T * (GV gvW2 T + (1 - T ^ 2) * dpl gvW2 (1 - T ^ 2)) := by
  intro T
  simp only [pl, dpl, GV, p0W2, gvW2]
  ring

lemma p1W2_eq : ∀ T, pl p1W2 T = (dpl p0W2 T * GV gvW2 T - (((0 : ℕ) : ℝ) + 1) * pl p0W2 T
    * (dpl gvW2 (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2) := by
  intro T
  simp only [pl, dpl, GV, p0W2, p1W2, gvW2]
  push_cast
  ring

lemma p2W2_eq : ∀ T, pl p2W2 T = (dpl p1W2 T * GV gvW2 T - (((0 + 1 : ℕ) : ℝ) + 1) * pl p1W2 T
    * (dpl gvW2 (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2) := by
  intro T
  simp only [pl, dpl, GV, p1W2, p2W2, gvW2]
  push_cast
  ring

lemma p3W2_eq : ∀ T, pl p3W2 T = (dpl p2W2 T * GV gvW2 T - (((0 + 1 + 1 : ℕ) : ℝ) + 1) * pl p2W2 T
    * (dpl gvW2 (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2) := by
  intro T
  simp only [pl, dpl, GV, p2W2, p3W2, gvW2]
  push_cast
  ring

lemma derivsW2 {σ : ℝ} (hσ : 0 < σ) :
    hub (aV σ hW2 gvW2) = (fun t => (hW2 / σ) ^ 1 * (pl p0W2 (Th (hW2 / σ) t)
      / GV gvW2 (Th (hW2 / σ) t) ^ (0 + 1))) ∧
    deriv (hub (aV σ hW2 gvW2)) = (fun t => (hW2 / σ) ^ (1 + 1) * (pl p1W2 (Th (hW2 / σ) t)
      / GV gvW2 (Th (hW2 / σ) t) ^ (0 + 1 + 1))) ∧
    deriv (deriv (hub (aV σ hW2 gvW2))) = (fun t => (hW2 / σ) ^ (1 + 1 + 1) *
      (pl p2W2 (Th (hW2 / σ) t) / GV gvW2 (Th (hW2 / σ) t) ^ (0 + 1 + 1 + 1))) ∧
    deriv (deriv (deriv (hub (aV σ hW2 gvW2)))) = (fun t => (hW2 / σ) ^ (1 + 1 + 1 + 1) *
      (pl p3W2 (Th (hW2 / σ) t) / GV gvW2 (Th (hW2 / σ) t) ^ (0 + 1 + 1 + 1 + 1))) := by
  have hh : 0 < hW2 := by norm_num [hW2]
  have e0 := hub_aV gvW2_nonneg gvW2_pos hσ hh p0W2 p0W2_eq
  have e1 := deriv_ratGV gvW2_nonneg gvW2_pos p0W2 p1W2 1 0 (hW2 / σ) p1W2_eq
  have e2 := deriv_ratGV gvW2_nonneg gvW2_pos p1W2 p2W2 (1 + 1) (0 + 1) (hW2 / σ) p2W2_eq
  have e3 := deriv_ratGV gvW2_nonneg gvW2_pos p2W2 p3W2 (1 + 1 + 1) (0 + 1 + 1) (hW2 / σ)
    p3W2_eq
  refine ⟨e0, ?_, ?_, ?_⟩
  · rw [e0, e1]
  · rw [e0, e1, e2]
  · rw [e0, e1, e2, e3]

lemma NW2_eq {σ : ℝ} (hσ : 0 < σ) (r t : ℝ) :
    rhoO (-σ ^ 2) (r * -σ ^ 2) (aV σ hW2 gvW2) t + pO (-σ ^ 2) (r * -σ ^ 2) (aV σ hW2 gvW2) t
      = (hW2 / σ) ^ 2 * ((1 - Th (hW2 / σ) t ^ 2) * NPW2 (Th (hW2 / σ) t ^ 2) r
        / GV gvW2 (Th (hW2 / σ) t) ^ 4) := by
  have hh : 0 < hW2 := by norm_num [hW2]
  obtain ⟨e0, e1, e2, e3⟩ := derivsW2 hσ
  have hG := GV_pos gvW2_nonneg gvW2_pos (hW2 / σ) t
  simp only [rhoO, pO, rhoEO, pEO, h1O1, h1O, h3O]
  rw [e3, e2, e1, e0, u_aV gvW2_nonneg gvW2_pos hσ hh t]
  clear e0 e1 e2 e3
  beta_reduce
  simp only [Nat.reduceAdd, zero_add, pow_one]
  generalize Th (hW2 / σ) t = T at *
  simp only [plE_p0W2, plE_p1W2, plE_p2W2, plE_p3W2] at *
  generalize hGT : GV gvW2 T = G at *
  have hσ' := hσ.ne'
  have hG' := hG.ne'
  simp only [hW2, NPW2]
  field_simp
  subst hGT
  rw [GVE_W2]
  ring

lemma RW2_eq {σ : ℝ} (hσ : 0 < σ) (r t : ℝ) :
    rhoO (-σ ^ 2) (r * -σ ^ 2) (aV σ hW2 gvW2) t
      = (hW2 / σ) ^ 2 * (RPW2 (Th (hW2 / σ) t ^ 2) r / GV gvW2 (Th (hW2 / σ) t) ^ 4) := by
  have hh : 0 < hW2 := by norm_num [hW2]
  obtain ⟨e0, e1, e2, e3⟩ := derivsW2 hσ
  have hG := GV_pos gvW2_nonneg gvW2_pos (hW2 / σ) t
  simp only [rhoO, rhoEO, h1O1]
  rw [e2, e1, e0, u_aV gvW2_nonneg gvW2_pos hσ hh t]
  clear e0 e1 e2 e3
  beta_reduce
  simp only [Nat.reduceAdd, zero_add, pow_one]
  generalize Th (hW2 / σ) t = T at *
  simp only [plE_p0W2, plE_p1W2, plE_p2W2] at *
  generalize hGT : GV gvW2 T = G at *
  have hσ' := hσ.ne'
  have hG' := hG.ne'
  simp only [hW2, RPW2]
  field_simp
  subst hGT
  rw [GVE_W2]
  ring
def gvW3 : List ℝ := [(6939/1000 : ℝ), (2541/10 : ℝ), (7522/5 : ℝ), (53764 : ℝ)]

def p0W3 : List ℝ := [(0 : ℝ), (220084339/1000 : ℝ), (0 : ℝ), (-3273513/5 : ℝ), (0 : ℝ), (3248406/5 : ℝ), (0 : ℝ), (-215056 : ℝ)]

def p1W3 : List ℝ := [(12221159877355821/1000000 : ℝ), (0 : ℝ), (-85071007751168921/1000000 : ℝ), (0 : ℝ), (2534797173140483/10000 : ℝ), (0 : ℝ), (-524002273760429/1250 : ℝ), (0 : ℝ), (103920502797147/250 : ℝ), (0 : ℝ), (-6180290734472/25 : ℝ), (0 : ℝ), (408319192712/5 : ℝ), (0 : ℝ), (-11562270784 : ℝ)]

def p2W3 : List ℝ := [(0 : ℝ), (-701841852582462999219519/500000000 : ℝ), (0 : ℝ), (6895920352413137445386419/500000000 : ℝ), (0 : ℝ), (-305380919551050385390441/5000000 : ℝ), (0 : ℝ), (200640307974069358069063/1250000 : ℝ), (0 : ℝ), (-34649466918488287052367/125000 : ℝ), (0 : ℝ), (1026999974043864734237/3125 : ℝ), (0 : ℝ), (-169286262400752975304/625 : ℝ), (0 : ℝ), (3830299269209791512/25 : ℝ), (0 : ℝ), (-284581015493931712/5 : ℝ), (0 : ℝ), (62685221048121088/5 : ℝ), (0 : ℝ), (-1243267852861952 : ℝ)]

def p3W3 : List ℝ := [(-38972884340624871584917327919841/500000000000 : ℝ), (0 : ℝ), (152573767669391656087545037080291/125000000000 : ℝ), (0 : ℝ), (-4389034709658683386994756714743923/500000000000 : ℝ), (0 : ℝ), (96217041155043054693729411002479/2500000000 : ℝ), (0 : ℝ), (-143842166551984726558586597925703/1250000000 : ℝ), (0 : ℝ), (1941117583922556357932417174247/7812500 : ℝ), (0 : ℝ), (-624778197421740774146199715449/1562500 : ℝ), (0 : ℝ), (1523754026906213789993582871/3125 : ℝ), (0 : ℝ), (-14157206404936678850484343539/31250 : ℝ), (0 : ℝ), (997853873520346862036950392/3125 : ℝ), (0 : ℝ), (-105095437131949231047698736/625 : ℝ), (0 : ℝ), (8022719728627279228682016/125 : ℝ), (0 : ℝ), (-419782039585134027238912/25 : ℝ), (0 : ℝ), (13480832897724728700928/5 : ℝ), (0 : ℝ), (-200529158523809961984 : ℝ)]

def NPW3 (w r : ℝ) : ℝ := 3665282011951445173184538903937823106992622107763*r/58140500000000000000 + w^19*(-6037949038906126280770192384000000*r/116281 - 6037949038906126280770192384000000/116281) + w^18*(115734738740272538354437688934400000*r/116281 + 115734738740272538354437688934400000/116281) + w^17*(-1050978144123704402799637916774400000*r/116281 - 1050978144123704402799637916774400000/116281) + w^16*(6010021496712017178952263190058987520*r/116281 + 6010013139015391117876211655336980480/116281) + w^15*(-1002635287512931368604484884370811904*r/4805 - 121318228886084235337470947970343279616/581405) + w^14*(5387106945814577728508462939912011264*r/8525 + 1836980489482366867269072823792852030976/2907025) + w^13*(-2704739689171003564709489044163001124761664*r/1816890625 - 2704675791498096644001897528141844746282816/1816890625) + w^12*(5072219762281967068159778045222813763684672*r/1816890625 + 25360112068995142571734123934712770292060736/9084453125) + w^11*(-7683964777218161529594794923673530462055696*r/1816890625 - 192087908030727378824267730098279987948787344/45422265625) + w^10*(38251529315538761490039520255429777052635436*r/7326171875 + 1185700508104377080116544132201725488797969836/227111328125) + w^9*(-5989828848079102563072627988840824366712908532*r/1135556640625 - 544470852989923464325483611094578092507152104/103232421875) + w^8*(49518460060932300998259896536889666968379646873*r/11355566406250 + 49511642620749788569554627759895664023407880507/11355566406250) + w^7*(-53378661814131550234628774166519387842999197437*r/18168906250000 - 1334241866433887065432311556590750348530296368889/454222656250000) + w^6*(3631391235948201864628576897207672753582750253899*r/2271113281250000 + 3630668090072514821099031271591849355146372101109/2271113281250000) + w^5*(-2860506193825103001191848898172353730950106940261*r/4129296875000000 - 31458382934503109660829307162611833943727123571143/45422265625000000) + w^4*(53022731894151796101189709471613652211244754737027*r/227111328125000000 + 106018517999001654067449100521350832871736146659853/454222656250000000) + w^3*(-1072353654689833063473277806333840480527478325646103*r/18168906250000000000 - 1072059626250561264108851609535858151300165690583587/18168906250000000000) + w^2*(95696079148809312016264992628636568861378352677527*r/9084453125000000000 + 191337387064541740471071193038424425456591185006493/18168906250000000000) + w*(-782222206337228866974691076866096060987379762687739*r/660687500000000000000 - 8601972102850829640816978799469274985590715618478913/7267562500000000000000) + 458034440279063021132230895509479026567302863896367/7267562500000000000000

def RPW3 (w r : ℝ) : ℝ := 87955088570942963526482056039935016932587542083*r/1860496000000000000 + w^20*(4528461779179594710577644288000000*r/116281 + 4528461779179594710577644288000000/116281) + w^19*(-91329515834383998476405910988800000*r/116281 - 91329515834383998476405910988800000/116281) + w^18*(875034662147982705865556704281600000*r/116281 + 875034662147982705865556704281600000/116281) + w^17*(-5295751611108532050056037425437492224*r/116281 - 5295741581872580776764775583771083776/116281) + w^16*(113526881377020949605497402955547893504*r/581405 + 10320552027522476992823587201146875136/52855) + w^15*(-166609439687657230715076883594929481344*r/264275 - 5374408313719727178266251099622741376/8525) + w^14*(2889665777311292965465453715476910944198992*r/1816890625 + 2889575733134459926774373139538489449434448/1816890625) + w^13*(-29163845426951103650136717535243169556372768*r/9084453125 - 29162368893133676527463937105011723387710368/9084453125) + w^12*(239181332492703285994298630075001344928077172*r/45422265625 + 239163447852854632574960854500172101044369892/45422265625) + w^11*(-1609744973564681595704098918954191295123118652*r/227111328125 - 64383177630653753981955305728518240465609312/9084453125) + w^10*(17878564159404282535526821284971258316694404873*r/2271113281250 + 3575235118848591789556487030785053270599136717/454222656250) + w^9*(-164128665340402067397586552709679204209362909113*r/22711132812500 - 14918319231035780785232649645591781736416401633/2064648437500) + w^8*(9945840350742882859222168590130378794431331218373*r/1816890625000000 + 320770582430264924476447420723325408760510823023/58609375000000) + w^7*(-30911838290529682378409123691123351034728797391639*r/9084453125000000 - 30904924753358860266223115906961457118294202732027/9084453125000000) + w^6*(312285607744692214991783461736781288182138668688703*r/181689062500000000 + 312209223215113723281999376602517124957383074735363/181689062500000000) + w^5*(-2524230086358882402811311865241593551750960760097559*r/3633781250000000000 - 2523584452896894289768300331075992390283148770182563/3633781250000000000) + w^4*(15942451746533956831169029924562914704606464883811671*r/72675625000000000000 + 1448946534598610788693746820175055547905200085421521/6606875000000000000) + w^3*(-7582296085697715729720676676865754113655625479969041*r/145351250000000000000 - 7580527279805189830446386364256406602311030318446037/145351250000000000000) + w^2*(255470994408569631473832812736794391038123227381534587*r/29070250000000000000000 + 255422255280902116684751635713505169765832267480637539/29070250000000000000000) + w*(-108741846061463673355427826849471621102893817738189*r/116281000000000000000 - 1235553456286174409581946136581257821206843096475891/1321375000000000000000) + 1374273485683949523797129176091309321680716987921063/29070250000000000000000

def hW3 : ℝ := 341/250

lemma plE_p0W3 (T : ℝ) : pl p0W3 T = -215056*T^7 + 3248406*T^5/5 - 3273513*T^3/5 + 220084339*T/1000 := by
  simp only [pl, p0W3]
  ring

lemma plE_p1W3 (T : ℝ) : pl p1W3 T = -11562270784*T^14 + 408319192712*T^12/5 - 6180290734472*T^10/25 + 103920502797147*T^8/250 - 524002273760429*T^6/1250 + 2534797173140483*T^4/10000 - 85071007751168921*T^2/1000000 + 12221159877355821/1000000 := by
  simp only [pl, p1W3]
  ring

lemma plE_p2W3 (T : ℝ) : pl p2W3 T = -1243267852861952*T^21 + 62685221048121088*T^19/5 - 284581015493931712*T^17/5 + 3830299269209791512*T^15/25 - 169286262400752975304*T^13/625 + 1026999974043864734237*T^11/3125 - 34649466918488287052367*T^9/125000 + 200640307974069358069063*T^7/1250000 - 305380919551050385390441*T^5/5000000 + 6895920352413137445386419*T^3/500000000 - 701841852582462999219519*T/500000000 := by
  simp only [pl, p2W3]
  ring

lemma plE_p3W3 (T : ℝ) : pl p3W3 T = -200529158523809961984*T^28 + 13480832897724728700928*T^26/5 - 419782039585134027238912*T^24/25 + 8022719728627279228682016*T^22/125 - 105095437131949231047698736*T^20/625 + 997853873520346862036950392*T^18/3125 - 14157206404936678850484343539*T^16/31250 + 1523754026906213789993582871*T^14/3125 - 624778197421740774146199715449*T^12/1562500 + 1941117583922556357932417174247*T^10/7812500 - 143842166551984726558586597925703*T^8/1250000000 + 96217041155043054693729411002479*T^6/2500000000 - 4389034709658683386994756714743923*T^4/500000000000 + 152573767669391656087545037080291*T^2/125000000000 - 38972884340624871584917327919841/500000000000 := by
  simp only [pl, p3W3]
  ring

lemma GVE_W3 (T : ℝ) : GV gvW3 T = -53764*T^6 + 813982*T^4/5 - 1645549*T^2/10 + 55529439/1000 := by
  simp only [GV, pl, gvW3]
  ring

lemma NPW3_c0 (w r : ℝ) :
    NPW3 w r * ((1/2) ^ 19 * (3/2)) =
      (4123190641015640568800933331964553271753150072085359/14535125000000000000000 * (5 - r) + 1374417848874358127186283855235309234218845840624121/3633781250000000000000 * (r - 7/2)) * (w - 0) ^ 0 * (1/2 - w) ^ 19 +
      (79246190264926059575750296097025077659410029775329913/29070250000000000000000 * (5 - r) + 26415781531526400170866292485389471730367840660564319/7267562500000000000000 * (r - 7/2)) * (w - 0) ^ 1 * (1/2 - w) ^ 18 +
      (45098025247975345958444573348765792740537384100302307/3633781250000000000000 * (5 - r) + 546649914125946407460255900813698838412787843522203/33034375000000000000 * (r - 7/2)) * (w - 0) ^ 2 * (1/2 - w) ^ 17 +
      (206869660389255192068362136718751040970337311129614661/5814050000000000000000 * (5 - r) + 344786500641020059172070398164420749136792286895539811/7267562500000000000000 * (r - 7/2)) * (w - 0) ^ 3 * (1/2 - w) ^ 16 +
      (261693666675239349281473728389591597096534205797492113/3633781250000000000000 * (5 - r) + 3965085123863877205116126339863874114647233117481503/41292968750000000000 * (r - 7/2)) * (w - 0) ^ 4 * (1/2 - w) ^ 15 +
      (794630756328022987200583527303060944073882418014638041/7267562500000000000000 * (5 - r) + 264877673074170121568466467122398900786163453852052809/1816890625000000000000 * (r - 7/2)) * (w - 0) ^ 5 * (1/2 - w) ^ 14 +
      (234621215289011719906159540604173730631922477089334669/1816890625000000000000 * (5 - r) + 156413643758184213126940423300317085663183181318946059/908445312500000000000 * (r - 7/2)) * (w - 0) ^ 6 * (1/2 - w) ^ 13 +
      (882310770363551357637765707735094302483902811233257457/7267562500000000000000 * (5 - r) + 58820078073529728233661515748388215645277155820094897/363378125000000000000 * (r - 7/2)) * (w - 0) ^ 7 * (1/2 - w) ^ 12 +
      (134015601370035673525933815706888387547394171973606649/1453512500000000000000 * (5 - r) + 223354772954763577109022859650461678004430645113161737/1816890625000000000000 * (r - 7/2)) * (w - 0) ^ 8 * (1/2 - w) ^ 11 +
      (829432796502607389058679893248980241817919284214053111/14535125000000000000000 * (5 - r) + 276468731227110400308779983246998188756660040773747797/3633781250000000000000 * (r - 7/2)) * (w - 0) ^ 9 * (1/2 - w) ^ 10 +
      (26254250409207366025339463053009486710544996936957857/908445312500000000000 * (5 - r) + 8751013656858644754498902972277747750473902221076203/227111328125000000000 * (r - 7/2)) * (w - 0) ^ 10 * (1/2 - w) ^ 9 +
      (15826228851490590584093108796120344476278819894849877/1321375000000000000000 * (5 - r) + 58025869184088475773842556671175928063135894560551681/3633781250000000000000 * (r - 7/2)) * (w - 0) ^ 11 * (1/2 - w) ^ 8 +
      (14698783722551353663788402475862200438129696385060161/3633781250000000000000 * (5 - r) + 12247980123769779471567657436486698174783096011767/2271113281250000000 * (r - 7/2)) * (w - 0) ^ 12 * (1/2 - w) ^ 7 +
      (1604057504813935902824298272998183736219651719103121/1453512500000000000000 * (5 - r) + 2673148958140708013591385339452163400334845690296897/1816890625000000000000 * (r - 7/2)) * (w - 0) ^ 13 * (1/2 - w) ^ 6 +
      (14046758924350025699073509511100710273139890483817/58609375000000000000 * (5 - r) + 26387424417565618981345141273489885412504371894183/82585937500000000000 * (r - 7/2)) * (w - 0) ^ 14 * (1/2 - w) ^ 5 +
      (294253389951737581091142646551137962707698208326557/7267562500000000000000 * (5 - r) + 98068682762784676052217197985572338982456484544813/1816890625000000000000 * (r - 7/2)) * (w - 0) ^ 15 * (1/2 - w) ^ 4 +
      (74575481599557158698283217261387335144460949063439/14535125000000000000000 * (5 - r) + 24853647750930802193208780119285495372705872059917/3633781250000000000000 * (r - 7/2)) * (w - 0) ^ 16 * (1/2 - w) ^ 3 +
      (13343262944945183526743120071584324308297166563041/29070250000000000000000 * (5 - r) + 889343168733615579151259592918301868346508988099/1453512500000000000000 * (r - 7/2)) * (w - 0) ^ 17 * (1/2 - w) ^ 2 +
      (606205566209038087871049861648068140498160163/23443750000000000000 * (5 - r) + 62623899563902991216583978499163520507598319019/1816890625000000000000 * (r - 7/2)) * (w - 0) ^ 18 * (1/2 - w) ^ 1 +
      (20061704341771178016432955176090092857676128289/29070250000000000000000 * (5 - r) + 6685058552664694236997477506710515810834150163/7267562500000000000000 * (r - 7/2)) * (w - 0) ^ 19 * (1/2 - w) ^ 0 := by
  simp only [NPW3]
  ring

lemma NPW3_p0 {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1/2) (hr1 : 7/2 ≤ r) (hr2 : r ≤ 5) :
    0 ≤ NPW3 w r := by
  have hp : (0 : ℝ) < (1/2) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 0 := by linarith
  have hy : 0 ≤ 1/2 - w := by linarith
  have hu : 0 ≤ 5 - r := by linarith
  have hv : 0 ≤ r - 7/2 := by linarith
  have hR : 0 ≤ NPW3 w r * ((1/2) ^ 19 * (3/2)) := by
    rw [NPW3_c0 w r]
    generalize w - 0 = x at *
    generalize 1/2 - w = y at *
    generalize 5 - r = u at *
    generalize r - 7/2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW3_c1 (w r : ℝ) :
    NPW3 w r * ((1/4) ^ 19 * (3/2)) =
      (20061704341771178016432955176090092857676128289/29070250000000000000000 * (5 - r) + 6685058552664694236997477506710515810834150163/7267562500000000000000 * (r - 7/2)) * (w - 1/2) ^ 0 * (3/4 - w) ^ 19 +
      (35620204125613628906961510599411890788165519123/5285500000000000000000 * (5 - r) + 26110547849255121328504060777169063837430656643/2907025000000000000000 * (r - 7/2)) * (w - 1/2) ^ 1 * (3/4 - w) ^ 18 +
      (906675303393459032546984837908083632125980871333/29070250000000000000000 * (5 - r) + 18879041412749940995519945181244886640079142707/454222656250000000000 * (r - 7/2)) * (w - 1/2) ^ 2 * (3/4 - w) ^ 17 +
      (66081054675753183228774617603836188536923830919/726756250000000000000 * (5 - r) + 110061885009360749980845099847977185717974646927/908445312500000000000 * (r - 7/2)) * (w - 1/2) ^ 3 * (3/4 - w) ^ 16 +
      (340123188038070402114148780178232839601812060827/1816890625000000000000 * (5 - r) + 3624995225532871500275225009176650130414877207687/14535125000000000000000 * (r - 7/2)) * (w - 1/2) ^ 4 * (3/4 - w) ^ 15 +
      (2101709215638769767744809146402282675203015747343/7267562500000000000000 * (5 - r) + 508991473286555288990849813863250879599798741033/1321375000000000000000 * (r - 7/2)) * (w - 1/2) ^ 5 * (3/4 - w) ^ 14 +
      (40421659624578913409258411367943402404191897956923/116281000000000000000000 * (5 - r) + 2691477833921594036893705379254662922864679847159/5814050000000000000000 * (r - 7/2)) * (w - 1/2) ^ 6 * (3/4 - w) ^ 13 +
      (77377941250946233838490774706788980224455370683457/232562000000000000000000 * (5 - r) + 25754623291489427901427430450089498810682808922453/58140500000000000000000 * (r - 7/2)) * (w - 1/2) ^ 7 * (3/4 - w) ^ 12 +
      (47874265488957284244764562781434071393307430627/186049600000000000000 * (5 - r) + 622264813317867659840558210656228032745219031917/1816890625000000000000 * (r - 7/2)) * (w - 1/2) ^ 8 * (3/4 - w) ^ 11 +
      (9431367103799215777166148618603612947385530620527/58140500000000000000000 * (5 - r) + 3137218751690622228721703600467176567323906599821/14535125000000000000000 * (r - 7/2)) * (w - 1/2) ^ 9 * (3/4 - w) ^ 10 +
      (19465602369519038404536823105130105093352382654891/232562000000000000000000 * (5 - r) + 3236274020103271433679918522304908011326806563621/29070250000000000000000 * (r - 7/2)) * (w - 1/2) ^ 10 * (3/4 - w) ^ 9 +
      (8220602166717598380827129619471439634413036329581/232562000000000000000000 * (5 - r) + 13661445096253358543364574784617200147986636083/290702500000000000000 * (r - 7/2)) * (w - 1/2) ^ 11 * (3/4 - w) ^ 8 +
      (5659428334546338517514295488139583339321332261469/465124000000000000000000 * (5 - r) + 1880127762073282533051895028846352251562325002961/116281000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 12 * (3/4 - w) ^ 7 +
      (629582679086003947879066628846156186401661748733/186049600000000000000000 * (5 - r) + 1045209536769927969069098100185361002471068304441/232562000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 13 * (3/4 - w) ^ 6 +
      (87125956482858050137313073956404929392107634449/116281000000000000000000 * (5 - r) + 5256574843078105105103452149100867839096146359/5285500000000000000000 * (r - 7/2)) * (w - 1/2) ^ 14 * (3/4 - w) ^ 5 +
      (30016785771997768554442912582876925604613304977/232562000000000000000000 * (5 - r) + 4976896244072122823830317932635471325589241547/29070250000000000000000 * (r - 7/2)) * (w - 1/2) ^ 15 * (3/4 - w) ^ 4 +
      (15515947861096309564773070096463925243658370463/930248000000000000000000 * (5 - r) + 1028265677284800007512537859821135130581120921/46512400000000000000000 * (r - 7/2)) * (w - 1/2) ^ 16 * (3/4 - w) ^ 3 +
      (1415665126724975065092843487448484003595402391/930248000000000000000000 * (5 - r) + 468698311882871529862628932701927177011412719/232562000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 17 * (3/4 - w) ^ 2 +
      (2957877131698422580966250476374222722879829/33827200000000000000000 * (5 - r) + 53811040169855018444612177472233945237139129/465124000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 18 * (3/4 - w) ^ 1 +
      (8857021721960695133295343938006795936512961/3720992000000000000000000 * (5 - r) + 2926633143375040897783745583544598981529483/930248000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 19 * (3/4 - w) ^ 0 := by
  simp only [NPW3]
  ring

lemma NPW3_p1 {w r : ℝ} (h0 : 1/2 ≤ w) (h1 : w ≤ 3/4) (hr1 : 7/2 ≤ r) (hr2 : r ≤ 5) :
    0 ≤ NPW3 w r := by
  have hp : (0 : ℝ) < (1/4) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 1/2 := by linarith
  have hy : 0 ≤ 3/4 - w := by linarith
  have hu : 0 ≤ 5 - r := by linarith
  have hv : 0 ≤ r - 7/2 := by linarith
  have hR : 0 ≤ NPW3 w r * ((1/4) ^ 19 * (3/2)) := by
    rw [NPW3_c1 w r]
    generalize w - 1/2 = x at *
    generalize 3/4 - w = y at *
    generalize 5 - r = u at *
    generalize r - 7/2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW3_c2 (w r : ℝ) :
    NPW3 w r * ((1/8) ^ 19 * (3/2)) =
      (8857021721960695133295343938006795936512961/3720992000000000000000000 * (5 - r) + 2926633143375040897783745583544598981529483/930248000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 0 * (7/8 - w) ^ 19 +
      (179483753664933138691547052065222868864457587/7441984000000000000000000 * (5 - r) + 59196008832667294284449143317574251472902273/1860496000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 1 * (7/8 - w) ^ 18 +
      (1723826774708779939573380440723511986768872283/14883968000000000000000000 * (5 - r) + 567289316841332069121585016881580455008499281/3720992000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 2 * (7/8 - w) ^ 17 +
      (417140183232290938131836593892132880448380237/1190717440000000000000000 * (5 - r) + 3423040380750266153979744018515499469380478719/7441984000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 3 * (7/8 - w) ^ 16 +
      (11135942248270421743691126062785054046158965677/14883968000000000000000000 * (5 - r) + 728846285620087035958386160774618531231405103/744198400000000000000000 * (r - 7/2)) * (w - 3/4) ^ 4 * (7/8 - w) ^ 15 +
      (35676613971815731452766467253514660345427343999/29767936000000000000000000 * (5 - r) + 11634074465268669059073832389120188996137128277/7441984000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 5 * (7/8 - w) ^ 14 +
      (22222335302241411535134632970185394916170744917/14883968000000000000000000 * (5 - r) + 14433849243862318774801548088019913229318777891/7441984000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 6 * (7/8 - w) ^ 13 +
      (8010071213035454990183516629311215340450737731/5412352000000000000000000 * (5 - r) + 14238981436089151465865117385450288612086569321/7441984000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 7 * (7/8 - w) ^ 12 +
      (112815356998738349723358544101705919961298667103/95257395200000000000000000 * (5 - r) + 181296085351503640542551783785978858235822428177/119071744000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 8 * (7/8 - w) ^ 11 +
      (735120148822586319550680708660796464333788208529/952573952000000000000000000 * (5 - r) + 9389263097673683952192354798014880160350130987/9525739520000000000000000 * (r - 7/2)) * (w - 3/4) ^ 9 * (7/8 - w) ^ 10 +
      (783174999982501158712085832881431886254193337651/1905147904000000000000000000 * (5 - r) + 248173184736866240498014531478804957587480407693/476286976000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 10 * (7/8 - w) ^ 9 +
      (681962429483171073894145507848063385408591365497/3810295808000000000000000000 * (5 - r) + 214176134879016058226054763654404692014356880143/952573952000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 11 * (7/8 - w) ^ 8 +
      (241639372537644971889286593689099424970409208529/3810295808000000000000000000 * (5 - r) + 75096166397547691325723897162480245158404234743/952573952000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 12 * (7/8 - w) ^ 7 +
      (27624268082294529499229455888910021152359572991/1524118323200000000000000000 * (5 - r) + 3854363226528221282948257598752280883948586827/173195264000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 13 * (7/8 - w) ^ 6 +
      (31372381947989978166199605736197320638861168717/7620591616000000000000000000 * (5 - r) + 949082298871493123532475455199752648880072501/190514790400000000000000000 * (r - 7/2)) * (w - 3/4) ^ 14 * (7/8 - w) ^ 5 +
      (2766797929410790652960328932067633855042414869/3810295808000000000000000000 * (5 - r) + 3290878307017839764067095662870592994612711713/3810295808000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 15 * (7/8 - w) ^ 4 +
      (23387471143875975193123696447481158079093863121/243858931712000000000000000000 * (5 - r) + 6813821942591804118943581197562641057642644619/60964732928000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 16 * (7/8 - w) ^ 3 +
      (4354076740865013628091167607549104923811877059/487717863424000000000000000000 * (5 - r) + 1238153223419572313528556604098726274477882273/121929465856000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 17 * (7/8 - w) ^ 2 +
      (101932490678831618701804878681901522624856859/195087145369600000000000000000 * (5 - r) + 140812042999839279276318523877623785516288237/243858931712000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 18 * (7/8 - w) ^ 1 +
      (28227201259822244127320554709085930409570529/1950871453696000000000000000000 * (5 - r) + 1507151784449862056159989604220613269457423/97543572684800000000000000000 * (r - 7/2)) * (w - 3/4) ^ 19 * (7/8 - w) ^ 0 := by
  simp only [NPW3]
  ring

lemma NPW3_p2 {w r : ℝ} (h0 : 3/4 ≤ w) (h1 : w ≤ 7/8) (hr1 : 7/2 ≤ r) (hr2 : r ≤ 5) :
    0 ≤ NPW3 w r := by
  have hp : (0 : ℝ) < (1/8) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 3/4 := by linarith
  have hy : 0 ≤ 7/8 - w := by linarith
  have hu : 0 ≤ 5 - r := by linarith
  have hv : 0 ≤ r - 7/2 := by linarith
  have hR : 0 ≤ NPW3 w r * ((1/8) ^ 19 * (3/2)) := by
    rw [NPW3_c2 w r]
    generalize w - 3/4 = x at *
    generalize 7/8 - w = y at *
    generalize 5 - r = u at *
    generalize r - 7/2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW3_c3 (w r : ℝ) :
    NPW3 w r * ((1/16) ^ 19 * (3/2)) =
      (28227201259822244127320554709085930409570529/1950871453696000000000000000000 * (5 - r) + 1507151784449862056159989604220613269457423/97543572684800000000000000000 * (r - 7/2)) * (w - 7/8) ^ 0 * (15/16 - w) ^ 19 +
      (589625565021551728239222831598882807096951563/3901742907392000000000000000000 * (5 - r) + 147914172568532127452959989447627210762789081/975435726848000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 1 * (15/16 - w) ^ 18 +
      (5814424735757414125336369639252844378153848507/7803485814784000000000000000000 * (5 - r) + 1342445231037335614422945842089155370627269481/1950871453696000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 2 * (15/16 - w) ^ 17 +
      (7205951179734592432968622752839874117237363373/3121394325913600000000000000000 * (5 - r) + 7434376298109648757864722972782651064561811787/3901742907392000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 3 * (15/16 - w) ^ 16 +
      (39426049063406827036486696748880110337821220793/7803485814784000000000000000000 * (5 - r) + 57598852590998371176023230207779731732462347/16122904576000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 4 * (15/16 - w) ^ 15 +
      (130090268246019898231346921447939267258991886211/15606971629568000000000000000000 * (5 - r) + 740841051149503664608269824977334544849149321/156069716295680000000000000000 * (r - 7/2)) * (w - 7/8) ^ 5 * (15/16 - w) ^ 14 +
      (337799812032809170912052437292759835101759341407/31213943259136000000000000000000 * (5 - r) + 35349350580758556885502078310870295871936896789/7803485814784000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 6 * (15/16 - w) ^ 13 +
      (712659912241734375587100152058300536385389657053/62427886518272000000000000000000 * (5 - r) + 4353216267619571708363373663673850982154013789/1418815602688000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 7 * (15/16 - w) ^ 12 +
      (500894698507337759191182285672538273456967878291/49942309214617600000000000000000 * (5 - r) + 89980037501752691205102789463288016804028503861/62427886518272000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 8 * (15/16 - w) ^ 11 +
      (3731421471311342147581029244221648060439102155861/499423092146176000000000000000000 * (5 - r) + 66828628101326042754857575055256894342173284359/124855773036544000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 9 * (15/16 - w) ^ 10 +
      (432487017434515181357191195850499537223266072599/90804198572032000000000000000000 * (5 - r) + 17644073333997122387727855047054405371541913587/49942309214617600000000000000000 * (r - 7/2)) * (w - 7/8) ^ 10 * (15/16 - w) ^ 9 +
      (5184046100049817706250119489371392827424951297703/1997692368584704000000000000000000 * (5 - r) + 201575567592811683222135979224689413387648490701/499423092146176000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 11 * (15/16 - w) ^ 8 +
      (2387117855964996528406039513141764468056648035141/1997692368584704000000000000000000 * (5 - r) + 179987950508507141553065017561179685603433362423/499423092146176000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 12 * (15/16 - w) ^ 7 +
      (364519012195286499318008353708841791716158363323/799076947433881600000000000000000 * (5 - r) + 222952700791904230245988531118108051474478953261/998846184292352000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 13 * (15/16 - w) ^ 6 +
      (1124695982495606265963905751376795739617580610331/7990769474338816000000000000000000 * (5 - r) + 196131190052876238617933005850237359969914435049/1997692368584704000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 14 * (15/16 - w) ^ 5 +
      (543180265423203847938443769584822925165677541553/15981538948677632000000000000000000 * (5 - r) + 24786796707315720157796641848155866716058666463/799076947433881600000000000000000 * (r - 7/2)) * (w - 7/8) ^ 15 * (15/16 - w) ^ 4 +
      (71509222741839134558333184792519539210997976539/11622937417220096000000000000000000 * (5 - r) + 221954614637422623912002598908443192836247735203/31963077897355264000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 16 * (15/16 - w) ^ 3 +
      (200014175204776036622696080142734937433034498211/255704623178842112000000000000000000 * (5 - r) + 67266453959092292795044468032267452665680896993/63926155794710528000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 17 * (15/16 - w) ^ 2 +
      (1271051583620108757940733471584784325674836443/20456369854307368960000000000000000 * (5 - r) + 12434911208598105152337354297086562666413657121/127852311589421056000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 18 * (15/16 - w) ^ 1 +
      (2369831613769042838392263132120838440300724761/1022818492715368448000000000000000000 * (5 - r) + 1062630382339986855352840309389162004573004979/255704623178842112000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 19 * (15/16 - w) ^ 0 := by
  simp only [NPW3]
  ring

lemma NPW3_p3 {w r : ℝ} (h0 : 7/8 ≤ w) (h1 : w ≤ 15/16) (hr1 : 7/2 ≤ r) (hr2 : r ≤ 5) :
    0 ≤ NPW3 w r := by
  have hp : (0 : ℝ) < (1/16) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 7/8 := by linarith
  have hy : 0 ≤ 15/16 - w := by linarith
  have hu : 0 ≤ 5 - r := by linarith
  have hv : 0 ≤ r - 7/2 := by linarith
  have hR : 0 ≤ NPW3 w r * ((1/16) ^ 19 * (3/2)) := by
    rw [NPW3_c3 w r]
    generalize w - 7/8 = x at *
    generalize 15/16 - w = y at *
    generalize 5 - r = u at *
    generalize r - 7/2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW3_c4 (w r : ℝ) :
    NPW3 w r * ((1/16) ^ 19 * (3/2)) =
      (2369831613769042838392263132120838440300724761/1022818492715368448000000000000000000 * (5 - r) + 1062630382339986855352840309389162004573004979/255704623178842112000000000000000000 * (r - 7/2)) * (w - 15/16) ^ 0 * (1 - w) ^ 19 +
      (1656313883888636872616832840084540277980357423/63926155794710528000000000000000000 * (5 - r) + 193876651396541127484165289532687885511835937/3196307789735526400000000000000000 * (r - 7/2)) * (w - 15/16) ^ 1 * (1 - w) ^ 18 +
      (1040067766569794403576344172570167630336938531/7990769474338816000000000000000000 * (5 - r) + 785870237014504759947118237195500857881841257/1997692368584704000000000000000000 * (r - 7/2)) * (w - 15/16) ^ 2 * (1 - w) ^ 17 +
      (1507314209882770428842680497564731499555050831/3995384737169408000000000000000000 * (5 - r) + 1522579007471360254157512811998668654696243713/998846184292352000000000000000000 * (r - 7/2)) * (w - 15/16) ^ 3 * (1 - w) ^ 16 +
      (140752237803937718097657918870543253933449339/199769236858470400000000000000000 * (5 - r) + 1008869595591241995785419368533696959456791327/249711546073088000000000000000000 * (r - 7/2)) * (w - 15/16) ^ 4 * (1 - w) ^ 15 +
      (118956927335793911108042439770573113704294669/124855773036544000000000000000000 * (5 - r) + 248386621931330906045741767448395614063808731/31213943259136000000000000000000 * (r - 7/2)) * (w - 15/16) ^ 5 * (1 - w) ^ 14 +
      (74467706600265037366618467704994292527691121/62427886518272000000000000000000 * (5 - r) + 38501382525395129253003017940534444976771117/3121394325913600000000000000000 * (r - 7/2)) * (w - 15/16) ^ 6 * (1 - w) ^ 13 +
      (874600877778496715815183762506235981913847/487717863424000000000000000000 * (5 - r) + 7624996132094702397382994462748999445346481/487717863424000000000000000000 * (r - 7/2)) * (w - 15/16) ^ 7 * (1 - w) ^ 12 +
      (2749993572213736076633070522809554651740693/975435726848000000000000000000 * (5 - r) + 4028873935971632304891652857185406611186019/243858931712000000000000000000 * (r - 7/2)) * (w - 15/16) ^ 8 * (1 - w) ^ 11 +
      (16116312657181072533276221021863105051239/4433798758400000000000000000 * (5 - r) + 444651426641329833295711235979753800228223/30482366464000000000000000000 * (r - 7/2)) * (w - 15/16) ^ 9 * (1 - w) ^ 10 +
      (53886798378704042320536096605801764181967/15241183232000000000000000000 * (5 - r) + 81220258330120617737169922127420715308031/7620591616000000000000000000 * (r - 7/2)) * (w - 15/16) ^ 10 * (1 - w) ^ 9 +
      (19583182365888958156908640635312978464233/7620591616000000000000000000 * (5 - r) + 60484047060103031870193453227076121619/9525739520000000000000000 * (r - 7/2)) * (w - 15/16) ^ 11 * (1 - w) ^ 8 +
      (485261601826425097687015770058856998599/346390528000000000000000000 * (5 - r) + 2891648304775842609406891492800321357753/952573952000000000000000000 * (r - 7/2)) * (w - 15/16) ^ 12 * (1 - w) ^ 7 +
      (8530647212664042732256180119251540973/14883968000000000000000000 * (5 - r) + 68216732120547781132139189145457048599/59535872000000000000000000 * (r - 7/2)) * (w - 15/16) ^ 13 * (1 - w) ^ 6 +
      (189294857784683123624524030515591501/1082470400000000000000000 * (5 - r) + 453843534033271664161059474907211151/1353088000000000000000000 * (r - 7/2)) * (w - 15/16) ^ 14 * (1 - w) ^ 5 +
      (146061144970263643547888877816565479/3720992000000000000000000 * (5 - r) + 277297307626702699442631840478737579/3720992000000000000000000 * (r - 7/2)) * (w - 15/16) ^ 15 * (1 - w) ^ 4 +
      (2153133684351145597971950967627117/338272000000000000000000 * (5 - r) + 2274397216991226315530419542516351/186049600000000000000000 * (r - 7/2)) * (w - 15/16) ^ 16 * (1 - w) ^ 3 +
      (171383485008761455367280218847777/232562000000000000000000 * (5 - r) + 166068783844671331933381035112293/116281000000000000000000 * (r - 7/2)) * (w - 15/16) ^ 17 * (1 - w) ^ 2 +
      (1296935142954898408321383743859/21142000000000000000000 * (5 - r) + 6545766093480295382927510377047/58140500000000000000000 * (r - 7/2)) * (w - 15/16) ^ 18 * (1 - w) ^ 1 +
      (4756888673145155772084682323/1453512500000000000000 * (5 - r) + 9167485336516075939823274021/1816890625000000000000 * (r - 7/2)) * (w - 15/16) ^ 19 * (1 - w) ^ 0 := by
  simp only [NPW3]
  ring

lemma NPW3_p4 {w r : ℝ} (h0 : 15/16 ≤ w) (h1 : w ≤ 1) (hr1 : 7/2 ≤ r) (hr2 : r ≤ 5) :
    0 ≤ NPW3 w r := by
  have hp : (0 : ℝ) < (1/16) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 15/16 := by linarith
  have hy : 0 ≤ 1 - w := by linarith
  have hu : 0 ≤ 5 - r := by linarith
  have hv : 0 ≤ r - 7/2 := by linarith
  have hR : 0 ≤ NPW3 w r * ((1/16) ^ 19 * (3/2)) := by
    rw [NPW3_c4 w r]
    generalize w - 15/16 = x at *
    generalize 1 - w = y at *
    generalize 5 - r = u at *
    generalize r - 7/2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW3_nonneg {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1) (hr1 : 7/2 ≤ r) (hr2 : r ≤ 5) :
    0 ≤ NPW3 w r := by
  rcases le_total w (1/2) with hw0 | hw0
  · exact NPW3_p0 h0 hw0 hr1 hr2
  rcases le_total w (3/4) with hw1 | hw1
  · exact NPW3_p1 hw0 hw1 hr1 hr2
  rcases le_total w (7/8) with hw2 | hw2
  · exact NPW3_p2 hw1 hw2 hr1 hr2
  rcases le_total w (15/16) with hw3 | hw3
  · exact NPW3_p3 hw2 hw3 hr1 hr2
  exact NPW3_p4 hw3 h1 hr1 hr2

lemma RPW3_c0 (w r : ℝ) :
    RPW3 w r * ((1/2) ^ 20 * (3/2)) =
      (12368634783814785683303233231550511120363196391170251/58140500000000000000000 * (5 - r) + 374807490013130388604706354736874205433596305143429/1321375000000000000000 * (r - 7/2)) * (w - 0) ^ 0 * (1/2 - w) ^ 20 +
      (125041404334219162469262501132934881875681289180020043/58140500000000000000000 * (5 - r) + 41680276899107328316763498400455525584099232057752917/14535125000000000000000 * (r - 7/2)) * (w - 0) ^ 1 * (1/2 - w) ^ 19 +
      (480425153024642176407965158141846729574855169404829939/46512400000000000000000 * (5 - r) + 800699041484262040365638602533090149444900727584310489/58140500000000000000000 * (r - 7/2)) * (w - 0) ^ 2 * (1/2 - w) ^ 18 +
      (3643602552928936243355153023525883983802997545684896779/116281000000000000000000 * (5 - r) + 1214508330685618013187422102928197238252035574547215057/29070250000000000000000 * (r - 7/2)) * (w - 0) ^ 3 * (1/2 - w) ^ 17 +
      (1423725856684200729761019557886651496423237124187756849/21142000000000000000000 * (5 - r) + 5220155966822513727027482641591696512633437607514673493/58140500000000000000000 * (r - 7/2)) * (w - 0) ^ 4 * (1/2 - w) ^ 16 +
      (25345023165306638602907375811715825838541749689194933/232562000000000000000 * (5 - r) + 1055992649365188698201557894459563322511980262622132093/7267562500000000000000 * (r - 7/2)) * (w - 0) ^ 5 * (1/2 - w) ^ 15 +
      (8012171469942662406568753879851420537180333451154875509/58140500000000000000000 * (5 - r) + 2670551092174872418856745495300295697272163626601481231/14535125000000000000000 * (r - 7/2)) * (w - 0) ^ 6 * (1/2 - w) ^ 14 +
      (405304039941397327919625551945552224214934585786208443/2907025000000000000000 * (5 - r) + 337724528394473246785004761549195631242171901007411771/1816890625000000000000 * (r - 7/2)) * (w - 0) ^ 7 * (1/2 - w) ^ 13 +
      (6664190830347442090915661328270313851442705799898743811/58140500000000000000000 * (5 - r) + 2221152958290368820080694381483155077908059321931236253/14535125000000000000000 * (r - 7/2)) * (w - 0) ^ 8 * (1/2 - w) ^ 12 +
      (35124566717736697616856520311227047681956926418910131/454222656250000000000 * (5 - r) + 374610178728972176463033751220062783303399491250521699/3633781250000000000000 * (r - 7/2)) * (w - 0) ^ 9 * (1/2 - w) ^ 11 +
      (5005289959495962384243269937400994969372047312017464973/116281000000000000000000 * (5 - r) + 1668143669181638545473440428183959432444079838107668723/29070250000000000000000 * (r - 7/2)) * (w - 0) ^ 10 * (1/2 - w) ^ 10 +
      (1151442207713980608776175680348131102250064617067248139/58140500000000000000000 * (5 - r) + 383733544770581696362819919781347862628518379704271461/14535125000000000000000 * (r - 7/2)) * (w - 0) ^ 11 * (1/2 - w) ^ 9 +
      (174842920056447603542429131336526890257019893085015317/23256200000000000000000 * (5 - r) + 291331002878544393414846895226115085176909565369874751/29070250000000000000000 * (r - 7/2)) * (w - 0) ^ 12 * (1/2 - w) ^ 8 +
      (68082810480153779259467334812958973018600400538025383/29070250000000000000000 * (5 - r) + 2062490103910293371102391592478352726502232095595289/660687500000000000000 * (r - 7/2)) * (w - 0) ^ 13 * (1/2 - w) ^ 7 +
      (34468104176528608789225504094505315459484395320139813/58140500000000000000000 * (5 - r) + 11485240718395897661667524259705555301486630321939191/14535125000000000000000 * (r - 7/2)) * (w - 0) ^ 14 * (1/2 - w) ^ 6 +
      (218149116550712792186864283306779226557825436628761/1816890625000000000000 * (5 - r) + 581485286991438233997972745841847909122058429455979/3633781250000000000000 * (r - 7/2)) * (w - 0) ^ 15 * (1/2 - w) ^ 5 +
      (276162425029024828786734675577593097815950439117387/14535125000000000000000 * (5 - r) + 184017517866395700670311659539188475886847029458761/7267562500000000000000 * (r - 7/2)) * (w - 0) ^ 16 * (1/2 - w) ^ 4 +
      (5265149910247947500438620321033942369611909166893/2325620000000000000000 * (5 - r) + 43851162205958027533405937930806455489305650674111/14535125000000000000000 * (r - 7/2)) * (w - 0) ^ 17 * (1/2 - w) ^ 3 +
      (44444440636447249541683122521126021068852844269503/232562000000000000000000 * (5 - r) + 14805047110606316641906763118407712213455413082409/58140500000000000000000 * (r - 7/2)) * (w - 0) ^ 18 * (1/2 - w) ^ 2 +
      (1184850318549493794175196012078480209504309353447/116281000000000000000000 * (5 - r) + 394651520906032903117372959013310899055998544349/29070250000000000000000 * (r - 7/2)) * (w - 0) ^ 19 * (1/2 - w) ^ 1 +
      (60021056052231904944554337834908052455756119083/232562000000000000000000 * (5 - r) + 19989758278117306204836359498436264156700813461/58140500000000000000000 * (r - 7/2)) * (w - 0) ^ 20 * (1/2 - w) ^ 0 := by
  simp only [RPW3]
  ring

lemma RPW3_p0 {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1/2) (hr1 : 7/2 ≤ r) (hr2 : r ≤ 5) :
    0 ≤ RPW3 w r := by
  have hp : (0 : ℝ) < (1/2) ^ 20 * (3/2) := by norm_num
  have hx : 0 ≤ w - 0 := by linarith
  have hy : 0 ≤ 1/2 - w := by linarith
  have hu : 0 ≤ 5 - r := by linarith
  have hv : 0 ≤ r - 7/2 := by linarith
  have hR : 0 ≤ RPW3 w r * ((1/2) ^ 20 * (3/2)) := by
    rw [RPW3_c0 w r]
    generalize w - 0 = x at *
    generalize 1/2 - w = y at *
    generalize 5 - r = u at *
    generalize r - 7/2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW3_c1 (w r : ℝ) :
    RPW3 w r * ((1/4) ^ 20 * (3/2)) =
      (60021056052231904944554337834908052455756119083/232562000000000000000000 * (5 - r) + 19989758278117306204836359498436264156700813461/58140500000000000000000 * (r - 7/2)) * (w - 1/2) ^ 0 * (3/4 - w) ^ 20 +
      (615781363017463354161434122968761364168374219043/232562000000000000000000 * (5 - r) + 205041227437486283027717825939777025645025859481/58140500000000000000000 * (r - 7/2)) * (w - 1/2) ^ 1 * (3/4 - w) ^ 19 +
      (480300406844860578435947793674881875388181664339/37209920000000000000000 * (5 - r) + 3997260382899159296796420533216281429029970044933/232562000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 2 * (3/4 - w) ^ 18 +
      (2311363379241026904036118044322458452836619666523/58140500000000000000000 * (5 - r) + 24615273600590397718930634189687901018257222577/465124000000000000000 * (r - 7/2)) * (w - 1/2) ^ 3 * (3/4 - w) ^ 17 +
      (40351823573133161150346433395106211915194469861217/465124000000000000000000 * (5 - r) + 6712383046705909343165150156857761761049888732813/58140500000000000000000 * (r - 7/2)) * (w - 1/2) ^ 4 * (3/4 - w) ^ 16 +
      (132642182227668881762921575818969145379873375489277/930248000000000000000000 * (5 - r) + 44112356720879293034725724679464169091161110540937/232562000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 5 * (3/4 - w) ^ 15 +
      (21295253709379093655584563987737323143761584768017/116281000000000000000000 * (5 - r) + 14158005862568050395031965998280853480117485554073/58140500000000000000000 * (r - 7/2)) * (w - 1/2) ^ 6 * (3/4 - w) ^ 14 +
      (8754399625103654968808013104834570700445877733669/46512400000000000000000 * (5 - r) + 1817939840072357812254808394011772271129966528447/7267562500000000000000 * (r - 7/2)) * (w - 1/2) ^ 7 * (3/4 - w) ^ 13 +
      (584945253588709899953212166734563669844618600860921/3720992000000000000000000 * (5 - r) + 38848366639478683813149948158442001604490782649981/186049600000000000000000 * (r - 7/2)) * (w - 1/2) ^ 8 * (3/4 - w) ^ 12 +
      (9112299530346534039639176286303547863907740118137/84568000000000000000000 * (5 - r) + 16631846324219028843582999545537240429947683528393/116281000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 9 * (3/4 - w) ^ 11 +
      (56690504208642171189109506140605793595964126643559/930248000000000000000000 * (5 - r) + 9399770264541840974599100677247852399852895792921/116281000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 10 * (3/4 - w) ^ 10 +
      (6625425051991315871801645858644591612567258068189/232562000000000000000000 * (5 - r) + 17562630278209491352204013829531882103032002332749/465124000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 11 * (3/4 - w) ^ 9 +
      (8177658868590977715208161299583625211438642785893/744198400000000000000000 * (5 - r) + 1230550765237936925451755294188555688421543286851/84568000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 12 * (3/4 - w) ^ 8 +
      (12941547791061332248999819149098699287258754173551/3720992000000000000000000 * (5 - r) + 77817836097418808770222486236718660575853704567/16913600000000000000000 * (r - 7/2)) * (w - 1/2) ^ 13 * (3/4 - w) ^ 7 +
      (13313188097044316015760774342812187769014452687517/14883968000000000000000000 * (5 - r) + 4397960949856530617451869844810347855750254138431/3720992000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 14 * (3/4 - w) ^ 6 +
      (136959414850343663910247510252526859347753861517/744198400000000000000000 * (5 - r) + 225939539029199417654373106072065549123950616621/930248000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 15 * (3/4 - w) ^ 5 +
      (220152967468001817551899017733648058776958697711/7441984000000000000000000 * (5 - r) + 72536922311237533196987842311918889888891062177/1860496000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 16 * (3/4 - w) ^ 4 +
      (10657860840133032906579354607876878155074049751/2976793600000000000000000 * (5 - r) + 17531442939331946194145265167023475846146773633/3720992000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 17 * (3/4 - w) ^ 3 +
      (1142047920652601555455265641157572866997010727/3720992000000000000000000 * (5 - r) + 75018625993184665526492979843092534615510181/186049600000000000000000 * (r - 7/2)) * (w - 1/2) ^ 18 * (3/4 - w) ^ 2 +
      (123656494968264093229944085730628016790938737/7441984000000000000000000 * (5 - r) + 40539474312789520171890026534563389146767131/1860496000000000000000000 * (r - 7/2)) * (w - 1/2) ^ 19 * (3/4 - w) ^ 1 +
      (2312443897878461391968246949042948204559449/5412352000000000000000000 * (5 - r) + 66580264998446705692301541956456023655013/119071744000000000000000 * (r - 7/2)) * (w - 1/2) ^ 20 * (3/4 - w) ^ 0 := by
  simp only [RPW3]
  ring

lemma RPW3_p1 {w r : ℝ} (h0 : 1/2 ≤ w) (h1 : w ≤ 3/4) (hr1 : 7/2 ≤ r) (hr2 : r ≤ 5) :
    0 ≤ RPW3 w r := by
  have hp : (0 : ℝ) < (1/4) ^ 20 * (3/2) := by norm_num
  have hx : 0 ≤ w - 1/2 := by linarith
  have hy : 0 ≤ 3/4 - w := by linarith
  have hu : 0 ≤ 5 - r := by linarith
  have hv : 0 ≤ r - 7/2 := by linarith
  have hR : 0 ≤ RPW3 w r * ((1/4) ^ 20 * (3/2)) := by
    rw [RPW3_c1 w r]
    generalize w - 1/2 = x at *
    generalize 3/4 - w = y at *
    generalize 5 - r = u at *
    generalize r - 7/2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW3_c2 (w r : ℝ) :
    RPW3 w r * ((1/8) ^ 20 * (3/2)) =
      (2312443897878461391968246949042948204559449/5412352000000000000000000 * (5 - r) + 66580264998446705692301541956456023655013/119071744000000000000000 * (r - 7/2)) * (w - 3/4) ^ 0 * (7/8 - w) ^ 20 +
      (134240253213417943214872575130830420170431611/29767936000000000000000000 * (5 - r) + 43759048246508532829285338099228266059615113/7441984000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 1 * (7/8 - w) ^ 19 +
      (21529898976028228629409889107410583772189373/952573952000000000000000 * (5 - r) + 873510718120367692733520440439486187287015747/29767936000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 2 * (7/8 - w) ^ 18 +
      (2128792220975564251706243143379665897102299099/29767936000000000000000000 * (5 - r) + 687515898480568630793049264874121874505155501/7441984000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 3 * (7/8 - w) ^ 17 +
      (4922062849062298928232630359477600671912914669/30728192000000000000000000 * (5 - r) + 9799047775147088647675003857010616635657545309/47628697600000000000000000 * (r - 7/2)) * (w - 3/4) ^ 4 * (7/8 - w) ^ 16 +
      (200900503662287198603971801922942851425625959/744198400000000000000000 * (5 - r) + 5126602519865803338271969979894963149390625823/14883968000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 5 * (7/8 - w) ^ 15 +
      (338311183184750583671628288371198432287921004151/952573952000000000000000000 * (5 - r) + 107092190883249441720465209351860438278605722293/238143488000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 6 * (7/8 - w) ^ 14 +
      (71151520467749883751932360208145203944385829001/190514790400000000000000000 * (5 - r) + 111633507204315564744992754199244661905400829683/238143488000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 7 * (7/8 - w) ^ 13 +
      (2429473920126264456091640933892382393452488413017/7620591616000000000000000000 * (5 - r) + 754763994294901780133938071285919606033272440403/1905147904000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 8 * (7/8 - w) ^ 12 +
      (850053346830551289842798408073192523918378338813/3810295808000000000000000000 * (5 - r) + 4747254421044005508276833040742009101331398177/17319526400000000000000000 * (r - 7/2)) * (w - 3/4) ^ 9 * (7/8 - w) ^ 11 +
      (490345956570942187138739825410858319359720036569/3810295808000000000000000000 * (5 - r) + 148684863160524412102099970304713115458674801671/952573952000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 10 * (7/8 - w) ^ 10 +
      (934395566564537301868994682383883778300792139211/15241183232000000000000000000 * (5 - r) + 279251592946717047674374177351630990949705141433/3810295808000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 11 * (7/8 - w) ^ 9 +
      (587308802188740398421716181605762480809143912681/24385893171200000000000000000 * (5 - r) + 863502793830313695432375744597042732519000455439/30482366464000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 12 * (7/8 - w) ^ 8 +
      (168039553666527377875816106205038857851287451/21649408000000000000000000 * (5 - r) + 34168805784753335783995615669437766098477080451/3810295808000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 13 * (7/8 - w) ^ 7 +
      (495793137591793868775802592590192266146262187137/243858931712000000000000000000 * (5 - r) + 28086151322548539718140518744017827783085811079/12192946585600000000000000000 * (r - 7/2)) * (w - 3/4) ^ 14 * (7/8 - w) ^ 6 +
      (9453537002457376933257479450824516385890377993/22168993792000000000000000000 * (5 - r) + 2622315621450315735736597667213132729424795999/5542248448000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 15 * (7/8 - w) ^ 5 +
      (273101700460572331666412535022200026609859069387/3901742907392000000000000000000 * (5 - r) + 74127530241530683705969353205322771362604111481/975435726848000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 16 * (7/8 - w) ^ 4 +
      (3384296677526456182286063678284424955684343023/390174290739200000000000000000 * (5 - r) + 4494330030327237368296022847677239126182130713/487717863424000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 17 * (7/8 - w) ^ 3 +
      (5964286736236177488760506485607696643109666271/7803485814784000000000000000000 * (5 - r) + 141101636577855529223084228714872508720312319/177351950336000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 18 * (7/8 - w) ^ 2 +
      (166837165641760193992330679718024191653569999/3901742907392000000000000000000 * (5 - r) + 341379275225468871723181509648452617563753/7803485814784000000000000000 * (r - 7/2)) * (w - 3/4) ^ 19 * (7/8 - w) ^ 1 +
      (6492693092525923394464196234146789168987593/5675262410752000000000000000000 * (5 - r) + 18050974138515467730112698049145934279668193/15606971629568000000000000000000 * (r - 7/2)) * (w - 3/4) ^ 20 * (7/8 - w) ^ 0 := by
  simp only [RPW3]
  ring

lemma RPW3_p2 {w r : ℝ} (h0 : 3/4 ≤ w) (h1 : w ≤ 7/8) (hr1 : 7/2 ≤ r) (hr2 : r ≤ 5) :
    0 ≤ RPW3 w r := by
  have hp : (0 : ℝ) < (1/8) ^ 20 * (3/2) := by norm_num
  have hx : 0 ≤ w - 3/4 := by linarith
  have hy : 0 ≤ 7/8 - w := by linarith
  have hu : 0 ≤ 5 - r := by linarith
  have hv : 0 ≤ r - 7/2 := by linarith
  have hR : 0 ≤ RPW3 w r * ((1/8) ^ 20 * (3/2)) := by
    rw [RPW3_c2 w r]
    generalize w - 3/4 = x at *
    generalize 7/8 - w = y at *
    generalize 5 - r = u at *
    generalize r - 7/2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW3_c3 (w r : ℝ) :
    RPW3 w r * ((1/8) ^ 20 * (3/2)) =
      (6492693092525923394464196234146789168987593/5675262410752000000000000000000 * (5 - r) + 18050974138515467730112698049145934279668193/15606971629568000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 0 * (1 - w) ^ 20 +
      (23423788805405398710869433442025020987177617/7803485814784000000000000000000 * (5 - r) + 89273670658365831268511142429391218316413/35470390067200000000000000000 * (r - 7/2)) * (w - 7/8) ^ 1 * (1 - w) ^ 19 +
      (8690803643999086569807486465156594878797629/975435726848000000000000000000 * (5 - r) + 2982178859178246805551061109020185704532543/243858931712000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 2 * (1 - w) ^ 18 +
      (53379434080099983682402709533055508820445721/1950871453696000000000000000000 * (5 - r) + 25295604468574061705425201630381105983783123/487717863424000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 3 * (1 - w) ^ 17 +
      (11391347611425844395826125191483326298619/203004313600000000000000000 * (5 - r) + 30412226992089619843613154073210075126556709/243858931712000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 4 * (1 - w) ^ 16 +
      (3699009260749161157697853015097578371892753/48771786342400000000000000000 * (5 - r) + 11748099266868962384555059992259113890051859/60964732928000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 5 * (1 - w) ^ 15 +
      (17976016993071954465230372169328156196288613/243858931712000000000000000000 * (5 - r) + 2603616924607113084277619678507790906396651/12192946585600000000000000000 * (r - 7/2)) * (w - 7/8) ^ 6 * (1 - w) ^ 14 +
      (438836873416450969669972159186137268576719/7620591616000000000000000000 * (5 - r) + 174982204715423667842154481696370282705829/952573952000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 7 * (1 - w) ^ 13 +
      (616945102822720450898282713000238497033641/15241183232000000000000000000 * (5 - r) + 494872105867385126533978458891540687061293/3810295808000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 8 * (1 - w) ^ 12 +
      (10183674498740993243090158098818854215363/381029580800000000000000000 * (5 - r) + 74157246330385230967019215032781145628387/952573952000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 9 * (1 - w) ^ 11 +
      (30066171673640571383740445295832471183689/1905147904000000000000000000 * (5 - r) + 18925431631434130597855359909773531515143/476286976000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 10 * (1 - w) ^ 10 +
      (337521768727764719155174711702311137769/43298816000000000000000000 * (5 - r) + 40647423801307533242049417098493570339/2381434880000000000000000 * (r - 7/2)) * (w - 7/8) ^ 11 * (1 - w) ^ 9 +
      (267968336833092144303716450236158563343/86597632000000000000000000 * (5 - r) + 1444792873741762545710550542945382034581/238143488000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 12 * (1 - w) ^ 8 +
      (115270350951077619997079181092304584187/119071744000000000000000000 * (5 - r) + 52212722794970789820706430212761926571/29767936000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 13 * (1 - w) ^ 7 +
      (561922336665518759757110056313154573/2381434880000000000000000 * (5 - r) + 6037212986235223258888461461234111613/14883968000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 14 * (1 - w) ^ 6 +
      (1321646290374958296558624601747614963/29767936000000000000000000 * (5 - r) + 548772850235676294882926622134780679/7441984000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 15 * (1 - w) ^ 5 +
      (95138679103371499962368750766006339/14883968000000000000000000 * (5 - r) + 699308920287960259850015460877197/67654400000000000000000 * (r - 7/2)) * (w - 7/8) ^ 16 * (1 - w) ^ 4 +
      (7535262825729132507127017772731/10912000000000000000000 * (5 - r) + 1006918675455782389284110144488527/930248000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 17 * (1 - w) ^ 3 +
      (18233513119204665166561980574017/338272000000000000000000 * (5 - r) + 2414367417113949274054734682611/30008000000000000000000 * (r - 7/2)) * (w - 7/8) ^ 18 * (1 - w) ^ 2 +
      (60818017871293082223733181961/23256200000000000000000 * (5 - r) + 107303110862621811680777920263/29070250000000000000000 * (r - 7/2)) * (w - 7/8) ^ 19 * (1 - w) ^ 1 +
      (6530690975240772690741/125000000000000000 * (5 - r) + 895695923799752225463/12500000000000000 * (r - 7/2)) * (w - 7/8) ^ 20 * (1 - w) ^ 0 := by
  simp only [RPW3]
  ring

lemma RPW3_p3 {w r : ℝ} (h0 : 7/8 ≤ w) (h1 : w ≤ 1) (hr1 : 7/2 ≤ r) (hr2 : r ≤ 5) :
    0 ≤ RPW3 w r := by
  have hp : (0 : ℝ) < (1/8) ^ 20 * (3/2) := by norm_num
  have hx : 0 ≤ w - 7/8 := by linarith
  have hy : 0 ≤ 1 - w := by linarith
  have hu : 0 ≤ 5 - r := by linarith
  have hv : 0 ≤ r - 7/2 := by linarith
  have hR : 0 ≤ RPW3 w r * ((1/8) ^ 20 * (3/2)) := by
    rw [RPW3_c3 w r]
    generalize w - 7/8 = x at *
    generalize 1 - w = y at *
    generalize 5 - r = u at *
    generalize r - 7/2 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW3_nonneg {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1) (hr1 : 7/2 ≤ r) (hr2 : r ≤ 5) :
    0 ≤ RPW3 w r := by
  rcases le_total w (1/2) with hw0 | hw0
  · exact RPW3_p0 h0 hw0 hr1 hr2
  rcases le_total w (3/4) with hw1 | hw1
  · exact RPW3_p1 hw0 hw1 hr1 hr2
  rcases le_total w (7/8) with hw2 | hw2
  · exact RPW3_p2 hw1 hw2 hr1 hr2
  exact RPW3_p3 hw2 h1 hr1 hr2


lemma gvW3_nonneg : NonnegL gvW3 := by
  intro c hc
  simp only [gvW3, List.mem_cons, List.not_mem_nil, or_false] at hc
  rcases hc with rfl | rfl | rfl | rfl <;> norm_num

lemma gvW3_pos : 0 < pl gvW3 0 := by
  simp only [pl, gvW3]
  norm_num

lemma p0W3_eq : ∀ T, pl p0W3 T = T * (GV gvW3 T + (1 - T ^ 2) * dpl gvW3 (1 - T ^ 2)) := by
  intro T
  simp only [pl, dpl, GV, p0W3, gvW3]
  ring

lemma p1W3_eq : ∀ T, pl p1W3 T = (dpl p0W3 T * GV gvW3 T - (((0 : ℕ) : ℝ) + 1) * pl p0W3 T
    * (dpl gvW3 (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2) := by
  intro T
  simp only [pl, dpl, GV, p0W3, p1W3, gvW3]
  push_cast
  ring

lemma p2W3_eq : ∀ T, pl p2W3 T = (dpl p1W3 T * GV gvW3 T - (((0 + 1 : ℕ) : ℝ) + 1) * pl p1W3 T
    * (dpl gvW3 (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2) := by
  intro T
  simp only [pl, dpl, GV, p1W3, p2W3, gvW3]
  push_cast
  ring

lemma p3W3_eq : ∀ T, pl p3W3 T = (dpl p2W3 T * GV gvW3 T - (((0 + 1 + 1 : ℕ) : ℝ) + 1) * pl p2W3 T
    * (dpl gvW3 (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2) := by
  intro T
  simp only [pl, dpl, GV, p2W3, p3W3, gvW3]
  push_cast
  ring

lemma derivsW3 {σ : ℝ} (hσ : 0 < σ) :
    hub (aV σ hW3 gvW3) = (fun t => (hW3 / σ) ^ 1 * (pl p0W3 (Th (hW3 / σ) t)
      / GV gvW3 (Th (hW3 / σ) t) ^ (0 + 1))) ∧
    deriv (hub (aV σ hW3 gvW3)) = (fun t => (hW3 / σ) ^ (1 + 1) * (pl p1W3 (Th (hW3 / σ) t)
      / GV gvW3 (Th (hW3 / σ) t) ^ (0 + 1 + 1))) ∧
    deriv (deriv (hub (aV σ hW3 gvW3))) = (fun t => (hW3 / σ) ^ (1 + 1 + 1) *
      (pl p2W3 (Th (hW3 / σ) t) / GV gvW3 (Th (hW3 / σ) t) ^ (0 + 1 + 1 + 1))) ∧
    deriv (deriv (deriv (hub (aV σ hW3 gvW3)))) = (fun t => (hW3 / σ) ^ (1 + 1 + 1 + 1) *
      (pl p3W3 (Th (hW3 / σ) t) / GV gvW3 (Th (hW3 / σ) t) ^ (0 + 1 + 1 + 1 + 1))) := by
  have hh : 0 < hW3 := by norm_num [hW3]
  have e0 := hub_aV gvW3_nonneg gvW3_pos hσ hh p0W3 p0W3_eq
  have e1 := deriv_ratGV gvW3_nonneg gvW3_pos p0W3 p1W3 1 0 (hW3 / σ) p1W3_eq
  have e2 := deriv_ratGV gvW3_nonneg gvW3_pos p1W3 p2W3 (1 + 1) (0 + 1) (hW3 / σ) p2W3_eq
  have e3 := deriv_ratGV gvW3_nonneg gvW3_pos p2W3 p3W3 (1 + 1 + 1) (0 + 1 + 1) (hW3 / σ)
    p3W3_eq
  refine ⟨e0, ?_, ?_, ?_⟩
  · rw [e0, e1]
  · rw [e0, e1, e2]
  · rw [e0, e1, e2, e3]

lemma NW3_eq {σ : ℝ} (hσ : 0 < σ) (r t : ℝ) :
    rhoO (-σ ^ 2) (r * -σ ^ 2) (aV σ hW3 gvW3) t + pO (-σ ^ 2) (r * -σ ^ 2) (aV σ hW3 gvW3) t
      = (hW3 / σ) ^ 2 * ((1 - Th (hW3 / σ) t ^ 2) * NPW3 (Th (hW3 / σ) t ^ 2) r
        / GV gvW3 (Th (hW3 / σ) t) ^ 4) := by
  have hh : 0 < hW3 := by norm_num [hW3]
  obtain ⟨e0, e1, e2, e3⟩ := derivsW3 hσ
  have hG := GV_pos gvW3_nonneg gvW3_pos (hW3 / σ) t
  simp only [rhoO, pO, rhoEO, pEO, h1O1, h1O, h3O]
  rw [e3, e2, e1, e0, u_aV gvW3_nonneg gvW3_pos hσ hh t]
  clear e0 e1 e2 e3
  beta_reduce
  simp only [Nat.reduceAdd, zero_add, pow_one]
  generalize Th (hW3 / σ) t = T at *
  simp only [plE_p0W3, plE_p1W3, plE_p2W3, plE_p3W3] at *
  generalize hGT : GV gvW3 T = G at *
  have hσ' := hσ.ne'
  have hG' := hG.ne'
  simp only [hW3, NPW3]
  field_simp
  subst hGT
  rw [GVE_W3]
  ring

lemma RW3_eq {σ : ℝ} (hσ : 0 < σ) (r t : ℝ) :
    rhoO (-σ ^ 2) (r * -σ ^ 2) (aV σ hW3 gvW3) t
      = (hW3 / σ) ^ 2 * (RPW3 (Th (hW3 / σ) t ^ 2) r / GV gvW3 (Th (hW3 / σ) t) ^ 4) := by
  have hh : 0 < hW3 := by norm_num [hW3]
  obtain ⟨e0, e1, e2, e3⟩ := derivsW3 hσ
  have hG := GV_pos gvW3_nonneg gvW3_pos (hW3 / σ) t
  simp only [rhoO, rhoEO, h1O1]
  rw [e2, e1, e0, u_aV gvW3_nonneg gvW3_pos hσ hh t]
  clear e0 e1 e2 e3
  beta_reduce
  simp only [Nat.reduceAdd, zero_add, pow_one]
  generalize Th (hW3 / σ) t = T at *
  simp only [plE_p0W3, plE_p1W3, plE_p2W3] at *
  generalize hGT : GV gvW3 T = G at *
  have hσ' := hσ.ne'
  have hG' := hG.ne'
  simp only [hW3, RPW3]
  field_simp
  subst hGT
  rw [GVE_W3]
  ring
def gvW4 : List ℝ := [(2401/250 : ℝ), (33451/50 : ℝ), (23408/5 : ℝ), (2322369 : ℝ)]

def p0W4 : List ℝ := [(0 : ℝ), (2326217111/250 : ℝ), (0 : ℝ), (-697446391/25 : ℝ), (0 : ℝ), (139412364/5 : ℝ), (0 : ℝ), (-9289476 : ℝ)]

def p1W4 : List ℝ := [(676850443830443983/31250 : ℝ), (0 : ℝ), (-9472113326592818991/62500 : ℝ), (0 : ℝ), (227220664202620909/500 : ℝ), (0 : ℝ), (-946231830307662567/1250 : ℝ), (0 : ℝ), (189132983055114833/250 : ℝ), (0 : ℝ), (-2268162977564589/5 : ℝ), (0 : ℝ), (755564946224508/5 : ℝ), (0 : ℝ), (-21573591088644 : ℝ)]

def p2W4 : List ℝ := [(0 : ℝ), (-394824486556846267335454993/3906250 : ℝ), (0 : ℝ), (7886630482466485763864729131/7812500 : ℝ), (0 : ℝ), (-7089908783246699198453417299/1562500 : ℝ), (0 : ℝ), (1888689306829569702654219017/156250 : ℝ), (0 : ℝ), (-330209494463006749175528527/15625 : ℝ), (0 : ℝ), (79182108476083442272547902/3125 : ℝ), (0 : ℝ), (-13186601337640969178198034/625 : ℝ), (0 : ℝ), (1505942211423950248433646/125 : ℝ), (0 : ℝ), (-112869132299651399939946/25 : ℝ), (0 : ℝ), (5013213884015525636112/5 : ℝ), (0 : ℝ), (-100203678325886155272 : ℝ)]

def p3W4 : List ℝ := [(-114880561963645774219006899817851929/488281250 : ℝ), (0 : ℝ), (1835278478029772463344981916140803081/488281250 : ℝ), (0 : ℝ), (-53618696014648015101548097600985739693/1953125000 : ℝ), (0 : ℝ), (5951913911664636431296273055174611574/48828125 : ℝ), (0 : ℝ), (-5756700902857798132285053600308826761/15625000 : ℝ), (0 : ℝ), (3137691201980492378874920649398763967/3906250 : ℝ), (0 : ℝ), (-2038090729457352454966915799809121263/1562500 : ℝ), (0 : ℝ), (250676135440360651039482317120718353/156250 : ℝ), (0 : ℝ), (-23485745888816428236158770150061521/15625 : ℝ), (0 : ℝ), (3338073171405262781567240736554724/3125 : ℝ), (0 : ℝ), (-354446833692496745807524666283031/625 : ℝ), (0 : ℝ), (27277216898978434563220045716702/125 : ℝ), (0 : ℝ), (-1438736622136652503304236392138/25 : ℝ), (0 : ℝ), (46570130058429009024047157312/5 : ℝ), (0 : ℝ), (-698129748690029713598638104 : ℝ)]

def NPW4 (w r : ℝ) : ℝ := 485450715710800597758143549951606068267938953335715333118*r/333747833251953125 + w^19*(-15688714296933854439482448484322020928100000000*r/10936249 - 15688714296933854439482448484322020928100000000/10936249) + w^18*(298275330336039943097856180418610355560940000000*r/10936249 + 298275330336039943097856180418610355560940000000/10936249) + w^17*(-2686213874898535398591680128991291233495248000000*r/10936249 - 2686213874898535398591680128991291233495248000000/10936249) + w^16*(15231875209866841854787584344336907945360857872080*r/10936249 + 15231875091659486492308275548922923170870177327920/10936249) + w^15*(-304840646443959470166456975598925872094646425112384*r/54681245 - 304840637437771500901374878223712192783871010887616/54681245) + w^14*(4575705202392503906962639490406213157965712262238876*r/273406225 + 4575704881567729463581407073889377113859001764961124/273406225) + w^13*(-166937213788401075765928253456960146844376576943060793434*r/4271972265625 - 667748766516216886340415825832468572085677121684588826659/17087889062500) + w^12*(310242439109268306324567914383095819986387123108085935074*r/4271972265625 + 6204847422133801906352561446408119589170601380955680668021/85439445312500) + w^11*(-11642322825977429240773818659253884218854750354775666471611*r/106799306640625 - 186277103792208986862832733230849595070576300119810752579353/1708788906250000) + w^10*(142397189446455358717540046224395362722704014045625857225563*r/1067993066406250 + 284794246984851004582414761668030975456821740374392795785257/2135986132812500) + w^9*(-285001711398514302469010929228271717312536211144003585192703*r/2135986132812500 - 11400061424887202766006898606943141177695950397077950385905439/85439445312500000) + w^8*(2916942174363713892982087355232990698467155386955195126241113*r/26699826660156250 + 2916939880813950309514539334668236495029347669532434235983597/26699826660156250) + w^7*(-19460838301330290674443918658592789674415403371451114818679893*r/266998266601562500 - 311373112018862510047124674657270721422894401988845012625136089/4271972265625000000) + w^6*(419474615225280569658845432999241625904662966620791146207101101*r/10679930664062500000 + 419474133314270273629819264637077602432685981312953706953777973/10679930664062500000) + w^5*(-1799131246960627942959597913113693437636252982820607770419289179*r/106799306640625000000 - 3598257722747044365524792994886982281487681130321877060940547183/213598613281250000000) + w^4*(6001779464118159175684496020223187652828058624213991209115292089*r/1067993066406250000000 + 6001770538155133947108023206914884321166700428122583877752028911/1067993066406250000000) + w^3*(-3754075425942801139159914449518552925808033869039815212000245661*r/2669982666015625000000 - 1877034670458582869243142579931000012333064340965155241042040927/1334991333007812500000) + w^2*(13260282490127182604955767137436870739812597382127094660876653269*r/53399653320312500000000 + 13260259763917269662210778511617205331187212814480454465155205329/53399653320312500000000) + w*(-3686398197056602875348615129553636192623197879619966020637926543*r/133499133300781250000000 - 3686391740821861547667018355742344869312608731842344730700175451/133499133300781250000000) + 48544988206340904135231410345000011579574988825986619971159531/33374783325195312500000

def RPW4 (w r : ℝ) : ℝ := 116508084246067353159324676742448991862114355693106368*r/106799306640625 + w^20*(11766535722700390829611836363241515696075000000*r/10936249 + 11766535722700390829611836363241515696075000000/10936249) + w^19*(-235473033474730348153003971677199282366780000000*r/10936249 - 235473033474730348153003971677199282366780000000/10936249) + w^18*(2238366903925931506267152232057426191792141000000*r/10936249 + 2238366903925931506267152232057426191792141000000/10936249) + w^17*(-13438566840170687896592292833964295958402482526496*r/10936249 - 13438566698321861461617122279467514229013665873504/10936249) + w^16*(285750018954514226530218359074721946805729601357904*r/54681245 + 285750007574841210522768790142446940609740670142096/54681245) + w^15*(-4574931402286923679410059529719466262342903262134944*r/273406225 - 4574930974225782333653689139455025195760992643265056/273406225) + w^14*(178824461093264673236736320741134977249957130611890774052*r/4271972265625 + 715297719089344185935846520145115343018243509055432904977/17087889062500) + w^13*(-1789423783401587452778693777526195052705208605881369848262*r/21359861328125 - 3578846544895144054243309299519878779972935626448466074609/42719722656250) + w^12*(2909757766492635069987177058060284844218399803094398064126*r/21359861328125 + 116390261389492399976976476661834955518774609917489925897507/854394453125000) + w^11*(-194115330354921990444521777232281706061738723281354236648469*r/1067993066406250 - 310584346980024857743807596773106933040551318231555623375637/1708788906250000) + w^10*(1068367783649190805497134770157812736242319601553613669265507*r/5339965332031250 + 34187742978895733986535870861476828647452110639804298847546129/170878890625000000) + w^9*(-9719196531763665240624400027041752572764781036025765894827053*r/53399653320312500 - 155506996647530527452875065213926959431148181392861522582474217/854394453125000000) + w^8*(14589079880062053097747273963609791868834462656754289561880009*r/106799306640625000 + 2334250128977920983337891821249070419098938953074424085677168753/17087889062500000000) + w^7*(-11230390250281662973419300592786506411200247687396065770159509*r/133499133300781250 - 1796860093964679652547895430159595552476181421292106104796480193/21359861328125000000) + w^6*(4495408493286735650973554825513143218050686315806097614836169711*r/106799306640625000000 + 8990804005075375550982199836513784514892566438696566816708505289/213598613281250000000) + w^5*(-1124676243833337364118218377137971305279191412036495008799512157*r/66749566650390625000 - 7197916929610725750223967493960085537161304735201224702989396427/427197226562500000000) + w^4*(28137785515997534290507738066177767990290267531573603489321091261*r/5339965332031250000000 + 225101934981177711131273821476162827181263983853076157636641273909/42719722656250000000000) + w^3*(-33128167258554956521298392186112855610028976969477812092291812163*r/26699826660156250000000 - 6625623668577399451785073896392749517661536037293287663375347327/5339965332031250000000) + w^2*(221022563589423687293762392136120392073637679586019148273242315123*r/1067993066406250000000000 + 221022279865471930907210632812917938332262914868699884970922955111/1067993066406250000000000) + w*(-14552162205534713451879632781651917170972991698892176008099*r/667495666503906250 - 363803711439808388415843032589158038942898324626011935807771187/16687391662597656250000) + 291270085484379870510964519631278466653327330996657522938557133/266998266601562500000000

def hW4 : ℝ := 3307/5000

lemma plE_p0W4 (T : ℝ) : pl p0W4 T = -9289476*T^7 + 139412364*T^5/5 - 697446391*T^3/25 + 2326217111*T/250 := by
  simp only [pl, p0W4]
  ring

lemma plE_p1W4 (T : ℝ) : pl p1W4 T = -21573591088644*T^14 + 755564946224508*T^12/5 - 2268162977564589*T^10/5 + 189132983055114833*T^8/250 - 946231830307662567*T^6/1250 + 227220664202620909*T^4/500 - 9472113326592818991*T^2/62500 + 676850443830443983/31250 := by
  simp only [pl, p1W4]
  ring

lemma plE_p2W4 (T : ℝ) : pl p2W4 T = -100203678325886155272*T^21 + 5013213884015525636112*T^19/5 - 112869132299651399939946*T^17/25 + 1505942211423950248433646*T^15/125 - 13186601337640969178198034*T^13/625 + 79182108476083442272547902*T^11/3125 - 330209494463006749175528527*T^9/15625 + 1888689306829569702654219017*T^7/156250 - 7089908783246699198453417299*T^5/1562500 + 7886630482466485763864729131*T^3/7812500 - 394824486556846267335454993*T/3906250 := by
  simp only [pl, p2W4]
  ring

lemma plE_p3W4 (T : ℝ) : pl p3W4 T = -698129748690029713598638104*T^28 + 46570130058429009024047157312*T^26/5 - 1438736622136652503304236392138*T^24/25 + 27277216898978434563220045716702*T^22/125 - 354446833692496745807524666283031*T^20/625 + 3338073171405262781567240736554724*T^18/3125 - 23485745888816428236158770150061521*T^16/15625 + 250676135440360651039482317120718353*T^14/156250 - 2038090729457352454966915799809121263*T^12/1562500 + 3137691201980492378874920649398763967*T^10/3906250 - 5756700902857798132285053600308826761*T^8/15625000 + 5951913911664636431296273055174611574*T^6/48828125 - 53618696014648015101548097600985739693*T^4/1953125000 + 1835278478029772463344981916140803081*T^2/488281250 - 114880561963645774219006899817851929/488281250 := by
  simp only [pl, p3W4]
  ring

lemma GVE_W4 (T : ℝ) : GV gvW4 T = -2322369*T^6 + 34858943*T^4/5 - 348856961*T^2/50 + 290966153/125 := by
  simp only [GV, pl, gvW4]
  ring

lemma NPW4_c0 (w r : ℝ) :
    NPW4 w r * ((1/2) ^ 19 * (3/2)) =
      (291270346061741203014303185320803045713544465493844286530159531/33374783325195312500000 * (13/2 - r) + 364087953418361292678024717813543955953735308494201586497859531/33374783325195312500000 * (r - 5)) * (w - 0) ^ 0 * (1/2 - w) ^ 19 +
      (11077354937639893466881995082625768558015080312561078359347220273/133499133300781250000000 * (13/2 - r) + 55386777795802272499253480819635402367208743883493034565655901463/533996533203125000000000 * (r - 5)) * (w - 0) ^ 1 * (1/2 - w) ^ 18 +
      (7982322768861254195433766656333684027218144969041179734013182481/21359861328125000000000 * (13/2 - r) + 997790398584657198822180756311892567881041301434022023703184713847/2135986132812500000000000 * (r - 5)) * (w - 0) ^ 2 * (1/2 - w) ^ 17 +
      (282945119252937278502089994201103329231309201446724292923282180999/266998266601562500000000 * (13/2 - r) + 2829451323146738222851750587436789973430964876188131901015417249489/2135986132812500000000000 * (r - 5)) * (w - 0) ^ 3 * (1/2 - w) ^ 16 +
      (1132744507643208784407707020112330939041093668100545641959178145519/533996533203125000000000 * (13/2 - r) + 2265489097370428132050168101383174515201760271635179401613827608827/854394453125000000000000 * (r - 5)) * (w - 0) ^ 4 * (1/2 - w) ^ 15 +
      (13604654405515473042109509919780263541800408858484448335609162257819/4271972265625000000000000 * (13/2 - r) + 17005818383821345512072497670748421617166586975812387766697267421499/4271972265625000000000000 * (r - 5)) * (w - 0) ^ 5 * (1/2 - w) ^ 14 +
      (7942974235102561621807180240476537744031213672257052790761841452159/2135986132812500000000000 * (13/2 - r) + 9928717826400764844061598536893412378982982390855294252991330725121/2135986132812500000000000 * (r - 5)) * (w - 0) ^ 6 * (1/2 - w) ^ 13 +
      (5905706408025983207800213370627158255856480462099512176987445428261/1708788906250000000000000 * (13/2 - r) + 36910664268816513282262862179050026468732355799573394892812942650779/8543944531250000000000000 * (r - 5)) * (w - 0) ^ 7 * (1/2 - w) ^ 12 +
      (5541547767201806793914295473376669864058763268381824135511288489831/2135986132812500000000000 * (13/2 - r) + 13853868698278472953483798556177882084783809147533989493234522096339/4271972265625000000000000 * (r - 5)) * (w - 0) ^ 8 * (1/2 - w) ^ 11 +
      (27116508069665765163440564416184651534034719235364814787427389581809/17087889062500000000000000 * (13/2 - r) + 54233011263501698533938443125720877712088476413130586131727105093/27340622500000000000000 * (r - 5)) * (w - 0) ^ 9 * (1/2 - w) ^ 10 +
      (6785328124933397839978410131589823062181417641670805573731402398843/8543944531250000000000000 * (13/2 - r) + 8481659003403793889702681759930945847316880354676017837088080307813/8543944531250000000000000 * (r - 5)) * (w - 0) ^ 10 * (1/2 - w) ^ 9 +
      (11113537813977216110969752876855236010040034004665884390466032949549/34175778125000000000000000 * (13/2 - r) + 13891919615442859714052458400631272924691805235546617345567246855101/34175778125000000000000000 * (r - 5)) * (w - 0) ^ 11 * (1/2 - w) ^ 8 +
      (370797941482383976769137561582588847031101633061362700937626652089/3417577812500000000000000 * (13/2 - r) + 2317486541308394235658192685963693072428875596759275239548012488413/17087889062500000000000000 * (r - 5)) * (w - 0) ^ 12 * (1/2 - w) ^ 7 +
      (999246946332053234629463676937627342140913560785594846005096654851/34175778125000000000000000 * (13/2 - r) + 1249058268458704680959195820273224604133163743124488819200138399327/34175778125000000000000000 * (r - 5)) * (w - 0) ^ 13 * (1/2 - w) ^ 6 +
      (26791157397954683275655275044145793792818100027600920774556540511/4271972265625000000000000 * (13/2 - r) + 13395573074933535696635759267296541546441618223999426460122816663/1708788906250000000000000 * (r - 5)) * (w - 0) ^ 14 * (1/2 - w) ^ 5 +
      (35756106515640597662301533946536249299080905877286568540580796939/34175778125000000000000000 * (13/2 - r) + 44695109855002569222652075383192568729649086491093877062845328379/34175778125000000000000000 * (r - 5)) * (w - 0) ^ 15 * (1/2 - w) ^ 4 +
      (2236942651178149345492798266289119163746932656301167275217359009/17087889062500000000000000 * (13/2 - r) + 2796176533672465438074187597404975662168883650888564586871361211/17087889062500000000000000 * (r - 5)) * (w - 0) ^ 16 * (1/2 - w) ^ 3 +
      (79028983296870281093938194669099159777320662132726788168206679/6835155625000000000000000 * (13/2 - r) + 493930766308099559464171309489153000010336986307745456717213387/34175778125000000000000000 * (r - 5)) * (w - 0) ^ 17 * (1/2 - w) ^ 2 +
      (686701096460816492418988378861190721509134000982811254928861/1067993066406250000000000 * (13/2 - r) + 429187792139828226249507208995899875422307778161605497736501/533996533203125000000000 * (r - 5)) * (w - 0) ^ 18 * (1/2 - w) ^ 1 +
      (144714673778956990012798121189873510451313207157617098578109/8543944531250000000000000 * (13/2 - r) + 18089314643318321141249682830936317078061796601964076175221/854394453125000000000000 * (r - 5)) * (w - 0) ^ 19 * (1/2 - w) ^ 0 := by
  simp only [NPW4]
  ring

lemma NPW4_p0 {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1/2) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ NPW4 w r := by
  have hp : (0 : ℝ) < (1/2) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 0 := by linarith
  have hy : 0 ≤ 1/2 - w := by linarith
  have hu : 0 ≤ 13/2 - r := by linarith
  have hv : 0 ≤ r - 5 := by linarith
  have hR : 0 ≤ NPW4 w r * ((1/2) ^ 19 * (3/2)) := by
    rw [NPW4_c0 w r]
    generalize w - 0 = x at *
    generalize 1/2 - w = y at *
    generalize 13/2 - r = u at *
    generalize r - 5 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW4_c1 (w r : ℝ) :
    NPW4 w r * ((1/4) ^ 19 * (3/2)) =
      (144714673778956990012798121189873510451313207157617098578109/8543944531250000000000000 * (13/2 - r) + 18089314643318321141249682830936317078061796601964076175221/854394453125000000000000 * (r - 5)) * (w - 1/2) ^ 0 * (3/4 - w) ^ 19 +
      (110205105348560659655103435077330572946071232004867383180853/683515562500000000000000 * (13/2 - r) + 1721952336227095715260101934849651363869149806266917728045977/8543944531250000000000000 * (r - 5)) * (w - 1/2) ^ 1 * (3/4 - w) ^ 18 +
      (99388953583319737088464288718219562457103860227626951170800591/136703112500000000000000000 * (13/2 - r) + 124235966115529059001204870271762709876325503798145385886470691/136703112500000000000000000 * (r - 5)) * (w - 1/2) ^ 2 * (3/4 - w) ^ 17 +
      (564388364211611984837688160665182078895252667395345895668917091/273406225000000000000000000 * (13/2 - r) + 705483829194854174348408350977662003505510505979364813205081107/273406225000000000000000000 * (r - 5)) * (w - 1/2) ^ 3 * (3/4 - w) ^ 16 +
      (2262396431978577064521976684587251564332090281264266718929066707/546812450000000000000000000 * (13/2 - r) + 2827987378685110473898024731565244217013265823905946859413446803/546812450000000000000000000 * (r - 5)) * (w - 1/2) ^ 4 * (3/4 - w) ^ 15 +
      (6802037881247368038843825681024313017721312545264949650998023551/1093624900000000000000000000 * (13/2 - r) + 340100678863983203342886174660644129315148881972504055112901187/43744996000000000000000000 * (r - 5)) * (w - 1/2) ^ 5 * (3/4 - w) ^ 14 +
      (1590681955659991626761540216473460624659530747093571983978785661/218724980000000000000000000 * (13/2 - r) + 9941718686376293540466404462934464428560610277851643382498653883/1093624900000000000000000000 * (r - 5)) * (w - 1/2) ^ 6 * (3/4 - w) ^ 13 +
      (14804189930707102234180936254968367654062736598135257048547625883/2187249800000000000000000000 * (13/2 - r) + 18505139006171636492090740595883997665390502815008162827590928263/2187249800000000000000000000 * (r - 5)) * (w - 1/2) ^ 7 * (3/4 - w) ^ 12 +
      (22257703370816028241630967418993314050055138443962669063338411163/4374499600000000000000000000 * (13/2 - r) + 27821951058850627373626879812149376725637253016001764544439433571/4374499600000000000000000000 * (r - 5)) * (w - 1/2) ^ 8 * (3/4 - w) ^ 11 +
      (27268009915117193618625229845334967228200815173279854388161155471/8748999200000000000000000000 * (13/2 - r) + 34084751612869022687357487406310857784836164640441291265891017449/8748999200000000000000000000 * (r - 5)) * (w - 1/2) ^ 9 * (3/4 - w) ^ 10 +
      (54666948896848494302626529034964659691717119135831280132934920247/34995996800000000000000000000 * (13/2 - r) + 13666613179861245561159160024818881985367915034365897979656410919/6999199360000000000000000000 * (r - 5)) * (w - 1/2) ^ 10 * (3/4 - w) ^ 9 +
      (8967358507561179018649086601256698174502175882869943584626786263/13998398720000000000000000000 * (13/2 - r) + 56045391180644976239752468026444781836171475638029850581808147147/69991993600000000000000000000 * (r - 5)) * (w - 1/2) ^ 11 * (3/4 - w) ^ 8 +
      (29965507303068481354554377678475139591912309924421694531430819347/139983987200000000000000000000 * (13/2 - r) + 37456414849943131961679807828005801527545278807838056486102459787/139983987200000000000000000000 * (r - 5)) * (w - 1/2) ^ 12 * (3/4 - w) ^ 7 +
      (16176075016030904737169687043524320529394333352115904356567666687/279967974400000000000000000000 * (13/2 - r) + 20219798741687488356385765500526305011406577127567235468555949259/279967974400000000000000000000 * (r - 5)) * (w - 1/2) ^ 13 * (3/4 - w) ^ 6 +
      (868803726390348182040466102827816857414773966843693951457808423/69991993600000000000000000000 * (13/2 - r) + 2171972603701279543674112507378657206915014597672606836921161039/139983987200000000000000000000 * (r - 5)) * (w - 1/2) ^ 14 * (3/4 - w) ^ 5 +
      (580716497057475942861132190266957538986130873312317111001616757/279967974400000000000000000000 * (13/2 - r) + 145176295727244512941097986442468923892638194603068072443049823/55993594880000000000000000000 * (r - 5)) * (w - 1/2) ^ 15 * (3/4 - w) ^ 4 +
      (7278239820821193703245638908268499946265076900756786253170423/27996797440000000000000000000 * (13/2 - r) + 181951928199637387835233006527085900927778431257630225183928377/559935948800000000000000000000 * (r - 5)) * (w - 1/2) ^ 16 * (3/4 - w) ^ 3 +
      (6439309542651109522236196270259347151609702483375485143831663/279967974400000000000000000000 * (13/2 - r) + 251529106174103524215161545423085020328492930877320572200729/8748999200000000000000000000 * (r - 5)) * (w - 1/2) ^ 17 * (3/4 - w) ^ 2 +
      (358720169595695016907913802186015414200983129062132272487189/279967974400000000000000000000 * (13/2 - r) + 1793548746072697678274479518571186896279545173504493588129007/1119871897600000000000000000000 * (r - 5)) * (w - 1/2) ^ 18 * (3/4 - w) ^ 1 +
      (18932569686096289949522559432720283279291947953122042935833/559935948800000000000000000000 * (13/2 - r) + 94659732219740871647309843839393769265777024137354548186643/2239743795200000000000000000000 * (r - 5)) * (w - 1/2) ^ 19 * (3/4 - w) ^ 0 := by
  simp only [NPW4]
  ring

lemma NPW4_p1 {w r : ℝ} (h0 : 1/2 ≤ w) (h1 : w ≤ 3/4) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ NPW4 w r := by
  have hp : (0 : ℝ) < (1/4) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 1/2 := by linarith
  have hy : 0 ≤ 3/4 - w := by linarith
  have hu : 0 ≤ 13/2 - r := by linarith
  have hv : 0 ≤ r - 5 := by linarith
  have hR : 0 ≤ NPW4 w r * ((1/4) ^ 19 * (3/2)) := by
    rw [NPW4_c1 w r]
    generalize w - 1/2 = x at *
    generalize 3/4 - w = y at *
    generalize 13/2 - r = u at *
    generalize r - 5 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW4_c2 (w r : ℝ) :
    NPW4 w r * ((1/8) ^ 19 * (3/2)) =
      (18932569686096289949522559432720283279291947953122042935833/559935948800000000000000000000 * (13/2 - r) + 94659732219740871647309843839393769265777024137354548186643/2239743795200000000000000000000 * (r - 5)) * (w - 3/4) ^ 0 * (7/8 - w) ^ 19 +
      (361716132916098493306958283293025318517674775203691902368103/1119871897600000000000000000000 * (13/2 - r) + 1808507244379834327347702061703071055590200028820222070380637/4479487590400000000000000000000 * (r - 5)) * (w - 3/4) ^ 1 * (7/8 - w) ^ 18 +
      (3274065515869347450732920871385545536343534927895508937293901/2239743795200000000000000000000 * (13/2 - r) + 3273902898180070882129483458289718261186830342699481724939489/1791795036160000000000000000000 * (r - 5)) * (w - 3/4) ^ 2 * (7/8 - w) ^ 17 +
      (18662250564782454588143352619057731265495812149583490507901439/4479487590400000000000000000000 * (13/2 - r) + 93305624791417079752867961160464894644346855178008192416859847/17917950361600000000000000000000 * (r - 5)) * (w - 3/4) ^ 3 * (7/8 - w) ^ 16 +
      (7510082183986362340265038792558300257960181377789470814642771/895897518080000000000000000000 * (13/2 - r) + 93869200402827837092726329917336853331942695061534025310524393/8958975180800000000000000000000 * (r - 5)) * (w - 3/4) ^ 4 * (7/8 - w) ^ 15 +
      (113351681897747276262603465203937202302644781006733340906353179/8958975180800000000000000000000 * (13/2 - r) + 283354524632887084504493415749842156008879195775827028554697527/17917950361600000000000000000000 * (r - 5)) * (w - 3/4) ^ 5 * (7/8 - w) ^ 14 +
      (133087633584867237134943310125864852054329907612575995315835227/8958975180800000000000000000000 * (13/2 - r) + 665369204767754936746251858732614781868471192971688496794732573/35835900723200000000000000000000 * (r - 5)) * (w - 3/4) ^ 6 * (7/8 - w) ^ 13 +
      (248780548080735847178533851933335205709395263256294280826739039/17917950361600000000000000000000 * (13/2 - r) + 248750053315082633045690409594848303948382332103623067936496407/14334360289280000000000000000000 * (r - 5)) * (w - 3/4) ^ 7 * (7/8 - w) ^ 12 +
      (375673903504886937220506504216588335203999905821466061724979831/35835900723200000000000000000000 * (13/2 - r) + 3756197494076218578975532375449479993153504226288033330005136561/286687205785600000000000000000000 * (r - 5)) * (w - 3/4) ^ 8 * (7/8 - w) ^ 11 +
      (4623106789945543490704020784423775888240748034142009252958829/716718014464000000000000000000 * (13/2 - r) + 4622327294776329568852155075297501671327972473300095699905557871/573374411571200000000000000000000 * (r - 5)) * (w - 3/4) ^ 9 * (7/8 - w) ^ 10 +
      (931119443671479404566892542827882878481490284669908505642147093/286687205785600000000000000000000 * (13/2 - r) + 4654683756024920269434983016350809057579332098002880387197957683/1146748823142400000000000000000000 * (r - 5)) * (w - 3/4) ^ 10 * (7/8 - w) ^ 9 +
      (767299248444800491651134589024963154509960267734435886192916223/573374411571200000000000000000000 * (13/2 - r) + 3835624508336865102937425393350207410364350534819115264708316537/2293497646284800000000000000000000 * (r - 5)) * (w - 3/4) ^ 11 * (7/8 - w) ^ 8 +
      (515288461313033382008741934816312702995882066869660511680598181/1146748823142400000000000000000000 * (13/2 - r) + 257576744248582594012212796606738326652266493000745805701898621/458699529256960000000000000000000 * (r - 5)) * (w - 3/4) ^ 12 * (7/8 - w) ^ 7 +
      (279542972776882385273705857659584706319451525128432798841134689/2293497646284800000000000000000000 * (13/2 - r) + 698647319410328439701237898102730312841874809744068275600756831/4586995292569600000000000000000000 * (r - 5)) * (w - 3/4) ^ 13 * (7/8 - w) ^ 6 +
      (12072049394472979345856748492600052029850566025019750590622889/458699529256960000000000000000000 * (13/2 - r) + 301697512112070995482477178569849729734923831806179202922799201/9173990585139200000000000000000000 * (r - 5)) * (w - 3/4) ^ 14 * (7/8 - w) ^ 5 +
      (20277005062788805152293265950214373145308639427471038861372901/4586995292569600000000000000000000 * (13/2 - r) + 101345348765125766186666562264429112108862217478324667959649111/18347981170278400000000000000000000 * (r - 5)) * (w - 3/4) ^ 15 * (7/8 - w) ^ 4 +
      (20438158745029843693614410759521848423880029549989701667739459/36695962340556800000000000000000000 * (13/2 - r) + 102145421950092395709853568799275057144527484904499685559644451/146783849362227200000000000000000000 * (r - 5)) * (w - 3/4) ^ 16 * (7/8 - w) ^ 3 +
      (3635925381204122226677512658155552247451080155447018362428433/73391924681113600000000000000000000 * (13/2 - r) + 3634100251678995348315126233065835088431009895478640667595593/58713539744890880000000000000000000 * (r - 5)) * (w - 3/4) ^ 17 * (7/8 - w) ^ 2 +
      (407319458478273697529423829929658544124343942247604860301097/146783849362227200000000000000000000 * (13/2 - r) + 2035445277094862805626431808243395475067968515826805877472061/587135397448908800000000000000000000 * (r - 5)) * (w - 3/4) ^ 18 * (7/8 - w) ^ 1 +
      (4323495270010947349484160695698813159285356868330920406743/58713539744890880000000000000000000 * (13/2 - r) + 108018699252951264531010083784554268881606797372161358946591/1174270794897817600000000000000000000 * (r - 5)) * (w - 3/4) ^ 19 * (7/8 - w) ^ 0 := by
  simp only [NPW4]
  ring

lemma NPW4_p2 {w r : ℝ} (h0 : 3/4 ≤ w) (h1 : w ≤ 7/8) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ NPW4 w r := by
  have hp : (0 : ℝ) < (1/8) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 3/4 := by linarith
  have hy : 0 ≤ 7/8 - w := by linarith
  have hu : 0 ≤ 13/2 - r := by linarith
  have hv : 0 ≤ r - 5 := by linarith
  have hR : 0 ≤ NPW4 w r * ((1/8) ^ 19 * (3/2)) := by
    rw [NPW4_c2 w r]
    generalize w - 3/4 = x at *
    generalize 7/8 - w = y at *
    generalize 13/2 - r = u at *
    generalize r - 5 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW4_c3 (w r : ℝ) :
    NPW4 w r * ((1/16) ^ 19 * (3/2)) =
      (4323495270010947349484160695698813159285356868330920406743/58713539744890880000000000000000000 * (13/2 - r) + 108018699252951264531010083784554268881606797372161358946591/1174270794897817600000000000000000000 * (r - 5)) * (w - 7/8) ^ 0 * (15/16 - w) ^ 19 +
      (417557234996572599544138138414844662147638822979102595319561/587135397448908800000000000000000000 * (13/2 - r) + 417235060645699293402942231846560475223130083711917141002313/469708317959127040000000000000000000 * (r - 5)) * (w - 7/8) ^ 1 * (15/16 - w) ^ 18 +
      (3822496111897169427812893553621453485075995960853181067082641/1174270794897817600000000000000000000 * (13/2 - r) + 19094693257626720071872408315459010270072459356034110003732821/4697083179591270400000000000000000000 * (r - 5)) * (w - 7/8) ^ 2 * (15/16 - w) ^ 17 +
      (22043752902718499220034549969118484002450857092079700332349067/2348541589795635200000000000000000000 * (13/2 - r) + 110095816547547856832223829485933531455703561213050244031953591/9394166359182540800000000000000000000 * (r - 5)) * (w - 7/8) ^ 3 * (15/16 - w) ^ 16 +
      (22444454718384673887162849590130680734546512700188655238752427/1174270794897817600000000000000000000 * (13/2 - r) + 112073126496476937522972604420006505964632237745985115440304663/4697083179591270400000000000000000000 * (r - 5)) * (w - 7/8) ^ 4 * (15/16 - w) ^ 15 +
      (2743570947121659047975385733447608271953190911558864466439337/93941663591825408000000000000000000 * (13/2 - r) + 342406395854156755691894905052225919713160081892022639979517989/9394166359182540800000000000000000000 * (r - 5)) * (w - 7/8) ^ 5 * (15/16 - w) ^ 14 +
      (163098554897212830569588556710454516840614227767291541163410509/4697083179591270400000000000000000000 * (13/2 - r) + 32559188509584857232556971452896895458952127349040054460616041/751533308734603264000000000000000000 * (r - 5)) * (w - 7/8) ^ 6 * (15/16 - w) ^ 13 +
      (308810341528967251021211407982428454619559467499209286983352719/9394166359182540800000000000000000000 * (13/2 - r) + 1540692706575581811818756466490304792669165948581189811528874699/37576665436730163200000000000000000000 * (r - 5)) * (w - 7/8) ^ 7 * (15/16 - w) ^ 12 +
      (944878563195668059385191997223530367764062293687069233712181101/37576665436730163200000000000000000000 * (13/2 - r) + 4712398841309880765638234864442753093739069044051371646780734913/150306661746920652800000000000000000000 * (r - 5)) * (w - 7/8) ^ 8 * (15/16 - w) ^ 11 +
      (1178262090186855089375944744935528532069665637304438957198442039/75153330873460326400000000000000000000 * (13/2 - r) + 5873932933594383643601927098476012592771604563847322778346534931/300613323493841305600000000000000000000 * (r - 5)) * (w - 7/8) ^ 9 * (15/16 - w) ^ 10 +
      (240505980560162218587926430962551640405585239043673459700992907/30061332349384130560000000000000000000 * (13/2 - r) + 5992127537236591235106144119987755271500462972229047042662172691/601226646987682611200000000000000000000 * (r - 5)) * (w - 7/8) ^ 10 * (15/16 - w) ^ 9 +
      (1004436316498340702154701539427941651204045026369399700265233581/300613323493841305600000000000000000000 * (13/2 - r) + 1000484499638502511785432009309573957120347342462614269768893997/240490658795073044480000000000000000000 * (r - 5)) * (w - 7/8) ^ 11 * (15/16 - w) ^ 8 +
      (341888154844278227989520164369895812173130732292623398781253103/300613323493841305600000000000000000000 * (13/2 - r) + 1701715500753032720553531377591095438747279462142383715086183083/1202453293975365222400000000000000000000 * (r - 5)) * (w - 7/8) ^ 12 * (15/16 - w) ^ 7 +
      (188022713785688312073460918558133240010083592608066918850561901/601226646987682611200000000000000000000 * (13/2 - r) + 935249425527663050308175738884325995075556336712702448710173953/2404906587950730444800000000000000000000 * (r - 5)) * (w - 7/8) ^ 13 * (15/16 - w) ^ 6 +
      (82314282466885009864932613997186301453343249223402004795732129/1202453293975365222400000000000000000000 * (13/2 - r) + 409140715377707724865589569522693361327838984705980649119678181/4809813175901460889600000000000000000000 * (r - 5)) * (w - 7/8) ^ 14 * (15/16 - w) ^ 5 +
      (5606296194025759383080329056610302251425706617749193681793103/480981317590146088960000000000000000000 * (13/2 - r) + 139215161573458907010259135842525318884032060343394073971130167/9619626351802921779200000000000000000000 * (r - 5)) * (w - 7/8) ^ 15 * (15/16 - w) ^ 4 +
      (28639658509700536257448917206400028266634743312102161765276043/19239252703605843558400000000000000000000 * (13/2 - r) + 28421042161851832226128876727109762711721731150088011910473387/15391402162884674846720000000000000000000 * (r - 5)) * (w - 7/8) ^ 16 * (15/16 - w) ^ 3 +
      (5163804748024621478622886486025114230558812261023170348421073/38478505407211687116800000000000000000000 * (13/2 - r) + 25595754139588767067201836513319934949704286432126554905129173/153914021628846748467200000000000000000000 * (r - 5)) * (w - 7/8) ^ 17 * (15/16 - w) ^ 2 +
      (586194682427803632315095305593393187477951234664046313791561/76957010814423374233600000000000000000000 * (13/2 - r) + 2902319708632799623493103317754981263579519407723519287592173/307828043257693496934400000000000000000000 * (r - 5)) * (w - 7/8) ^ 18 * (15/16 - w) ^ 1 +
      (31518372942216754076231848006680145158945949120329016750259/153914021628846748467200000000000000000000 * (13/2 - r) + 155853347471263875923737799924870743952264201359155203006591/615656086515386993868800000000000000000000 * (r - 5)) * (w - 7/8) ^ 19 * (15/16 - w) ^ 0 := by
  simp only [NPW4]
  ring

lemma NPW4_p3 {w r : ℝ} (h0 : 7/8 ≤ w) (h1 : w ≤ 15/16) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ NPW4 w r := by
  have hp : (0 : ℝ) < (1/16) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 7/8 := by linarith
  have hy : 0 ≤ 15/16 - w := by linarith
  have hu : 0 ≤ 13/2 - r := by linarith
  have hv : 0 ≤ r - 5 := by linarith
  have hR : 0 ≤ NPW4 w r * ((1/16) ^ 19 * (3/2)) := by
    rw [NPW4_c3 w r]
    generalize w - 7/8 = x at *
    generalize 15/16 - w = y at *
    generalize 13/2 - r = u at *
    generalize r - 5 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW4_c4 (w r : ℝ) :
    NPW4 w r * ((1/32) ^ 19 * (3/2)) =
      (31518372942216754076231848006680145158945949120329016750259/153914021628846748467200000000000000000000 * (13/2 - r) + 155853347471263875923737799924870743952264201359155203006591/615656086515386993868800000000000000000000 * (r - 5)) * (w - 15/16) ^ 0 * (31/32 - w) ^ 19 +
      (624157892850747717715024725193981899104016630530661327181641/307828043257693496934400000000000000000000 * (13/2 - r) + 3079001388596441680666847960207669878120020662024807996191341/1231312173030773987737600000000000000000000 * (r - 5)) * (w - 15/16) ^ 1 * (31/32 - w) ^ 18 +
      (1170593849593455629556413404458947214846866279312407256568861/123131217303077398773760000000000000000000 * (13/2 - r) + 28790789784287813978184661820117838274763655586105993987705557/2462624346061547975475200000000000000000000 * (r - 5)) * (w - 15/16) ^ 2 * (31/32 - w) ^ 17 +
      (34533936400464225080158873292490876380144921322293974010757771/1231312173030773987737600000000000000000000 * (13/2 - r) + 169294810317981815356765101970051095395897037439302182460011703/4925248692123095950950400000000000000000000 * (r - 5)) * (w - 15/16) ^ 3 * (31/32 - w) ^ 16 +
      (35918442409911956872014963388659844844505178396858474527584139/615656086515386993868800000000000000000000 * (13/2 - r) + 35072978743244727771112653337125120286681542274281385411581579/492524869212309595095040000000000000000000 * (r - 5)) * (w - 15/16) ^ 4 * (31/32 - w) ^ 15 +
      (111905223808458638232368115061806172036388299627249378217943201/1231312173030773987737600000000000000000000 * (13/2 - r) + 543683111839157040225572749014400827201782314678221160203944229/4925248692123095950950400000000000000000000 * (r - 5)) * (w - 15/16) ^ 5 * (31/32 - w) ^ 14 +
      (270628715731606488597524089604254659403704326339021808214934989/2462624346061547975475200000000000000000000 * (13/2 - r) + 1307071940845320483000549898252518807372382046027117789826663169/9850497384246191901900800000000000000000000 * (r - 5)) * (w - 15/16) ^ 6 * (31/32 - w) ^ 13 +
      (103922541285999605556788950536039941272009736857869063887134467/985049738424619190190080000000000000000000 * (13/2 - r) + 2491655285972689619707052605957918002173398342957445437196744523/19700994768492383803801600000000000000000000 * (r - 5)) * (w - 15/16) ^ 7 * (31/32 - w) ^ 12 +
      (1606714434401059936458917244082099862479487975228961005235299373/19700994768492383803801600000000000000000000 * (13/2 - r) + 7637330057104412658300883894216128122149811080352036792605895649/78803979073969535215206400000000000000000000 * (r - 5)) * (w - 15/16) ^ 8 * (31/32 - w) ^ 11 +
      (2016757433360809948680509968863618499695574589066042833878204983/39401989536984767607603200000000000000000000 * (13/2 - r) + 1896740974488438196052791298432057061417969377873664588612504631/31521591629587814086082560000000000000000000 * (r - 5)) * (w - 15/16) ^ 9 * (31/32 - w) ^ 10 +
      (2062466610317502501733837719465447789809689745477195177724180279/78803979073969535215206400000000000000000000 * (13/2 - r) + 9570018642931895001500070485575691938604764854853206959020731411/315215916295878140860825600000000000000000000 * (r - 5)) * (w - 15/16) ^ 10 * (31/32 - w) ^ 9 +
      (1717431954741190560697780965708285663378305072982126845944164141/157607958147939070430412800000000000000000000 * (13/2 - r) + 7837090881312198710549340702208451745493261855244207409469760481/630431832591756281721651200000000000000000000 * (r - 5)) * (w - 15/16) ^ 11 * (31/32 - w) ^ 8 +
      (23180661139997999181020575879746616397618559234393059725153383/6304318325917562817216512000000000000000000 * (13/2 - r) + 2589333650166125205716682458917838216622028841103157147005962571/630431832591756281721651200000000000000000000 * (r - 5)) * (w - 15/16) ^ 12 * (31/32 - w) ^ 7 +
      (314040951457383482233665825066283498350166353012939921657225933/315215916295878140860825600000000000000000000 * (13/2 - r) + 1365953398280559388894127379519892542126217584369651257486271489/1260863665183512563443302400000000000000000000 * (r - 5)) * (w - 15/16) ^ 13 * (31/32 - w) ^ 6 +
      (134618422526092870593867890892187922060642507442117125060999073/630431832591756281721651200000000000000000000 * (13/2 - r) + 113120740893366935165875083775195834316739219494551109030388129/504345466073405025377320960000000000000000000 * (r - 5)) * (w - 15/16) ^ 14 * (31/32 - w) ^ 5 +
      (44608623840592418651545807888164274877854755382083456119855243/1260863665183512563443302400000000000000000000 * (13/2 - r) + 179159956646866164701583977219710660373686612893962883875039927/5043454660734050253773209600000000000000000000 * (r - 5)) * (w - 15/16) ^ 15 * (31/32 - w) ^ 4 +
      (44100632278479895936561054667150831742758024569100125978959243/10086909321468100507546419200000000000000000000 * (13/2 - r) + 166924770365926455609265865363116610708084090677689930959216823/40347637285872402030185676800000000000000000000 * (r - 5)) * (w - 15/16) ^ 16 * (31/32 - w) ^ 3 +
      (1532496343298976102197196186290173612319051263774617356645661/4034763728587240203018567680000000000000000000 * (13/2 - r) + 26813527452001585651988743489513249357298173754313431436557781/80695274571744804060371353600000000000000000000 * (r - 5)) * (w - 15/16) ^ 17 * (31/32 - w) ^ 2 +
      (837212493418039436258022308351925511306734803847144368499273/40347637285872402030185676800000000000000000000 * (13/2 - r) + 2639828568699737284198944138695503122478994873148136445423469/161390549143489608120742707200000000000000000000 * (r - 5)) * (w - 15/16) ^ 18 * (31/32 - w) ^ 1 +
      (43484140637720601873558645229353680240550039658976569925043/80695274571744804060371353600000000000000000000 * (13/2 - r) + 23908258515122063752978379239058876321058227339179762148787/64556219657395843248297082880000000000000000000 * (r - 5)) * (w - 15/16) ^ 19 * (31/32 - w) ^ 0 := by
  simp only [NPW4]
  ring

lemma NPW4_p4 {w r : ℝ} (h0 : 15/16 ≤ w) (h1 : w ≤ 31/32) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ NPW4 w r := by
  have hp : (0 : ℝ) < (1/32) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 15/16 := by linarith
  have hy : 0 ≤ 31/32 - w := by linarith
  have hu : 0 ≤ 13/2 - r := by linarith
  have hv : 0 ≤ r - 5 := by linarith
  have hR : 0 ≤ NPW4 w r * ((1/32) ^ 19 * (3/2)) := by
    rw [NPW4_c4 w r]
    generalize w - 15/16 = x at *
    generalize 31/32 - w = y at *
    generalize 13/2 - r = u at *
    generalize r - 5 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW4_c5 (w r : ℝ) :
    NPW4 w r * ((1/128) ^ 19 * (3/2)) =
      (43484140637720601873558645229353680240550039658976569925043/80695274571744804060371353600000000000000000000 * (13/2 - r) + 23908258515122063752978379239058876321058227339179762148787/64556219657395843248297082880000000000000000000 * (r - 5)) * (w - 31/32) ^ 0 * (125/128 - w) ^ 19 +
      (2456568373747378305472026680084748600238784159908485405880539/322781098286979216241485414400000000000000000000 * (13/2 - r) + 6076765657283505714266841861161960007544668239814114129826887/1291124393147916864965941657600000000000000000000 * (r - 5)) * (w - 31/32) ^ 1 * (125/128 - w) ^ 18 +
      (13169275855397599305392623315588772647904036025026239446520581/258224878629583372993188331520000000000000000000 * (13/2 - r) + 143123993202787744172057885227745916745593227225556581500328829/5164497572591667459863766630400000000000000000000 * (r - 5)) * (w - 31/32) ^ 2 * (125/128 - w) ^ 17 +
      (1114779685476326420803665323869322844640425256126931111617344681/5164497572591667459863766630400000000000000000000 * (13/2 - r) + 2065951683420937113077654129164004980793284503752546884625499981/20657990290366669839455066521600000000000000000000 * (r - 5)) * (w - 31/32) ^ 3 * (125/128 - w) ^ 16 +
      (3347320162374817346442116137478568247667906411489132571651685883/5164497572591667459863766630400000000000000000000 * (13/2 - r) + 5090527697024414762346036601566261280775028193437442613021117927/20657990290366669839455066521600000000000000000000 * (r - 5)) * (w - 31/32) ^ 4 * (125/128 - w) ^ 15 +
      (30371504593854280060668733521546979874715396258147495077907485139/20657990290366669839455066521600000000000000000000 * (13/2 - r) + 7223140316062589258676650112220105420922741575605930494607708627/16526392232293335871564053217280000000000000000000 * (r - 5)) * (w - 31/32) ^ 5 * (125/128 - w) ^ 14 +
      (216425802305571886359381838059069212610924913597889574746616325317/82631961161466679357820266086400000000000000000000 * (13/2 - r) + 189645349125746902168459951086665357153431124755489166512340060121/330527844645866717431281064345600000000000000000000 * (r - 5)) * (w - 31/32) ^ 6 * (125/128 - w) ^ 13 +
      (248539089078294004264954357381196185220262603940590281724802334881/66105568929173343486256212869120000000000000000000 * (13/2 - r) + 751082098121710410535028511088804558129313357694179919739416014777/1322111378583466869725124257382400000000000000000000 * (r - 5)) * (w - 31/32) ^ 7 * (125/128 - w) ^ 12 +
      (11697854499313966920796195419530452196968510716876152455040345427021/2644222757166933739450248514764800000000000000000000 * (13/2 - r) + 4652064644257518303222453507671855294729500996015057909301938697601/10576891028667734957800994059059200000000000000000000 * (r - 5)) * (w - 31/32) ^ 8 * (125/128 - w) ^ 11 +
      (45620069422334000056515905464391581485518856446245122870793303663557/10576891028667734957800994059059200000000000000000000 * (13/2 - r) + 12694559743660008845428926535086810847301729791488423617646014829273/42307564114670939831203976236236800000000000000000000 * (r - 5)) * (w - 31/32) ^ 9 * (125/128 - w) ^ 10 +
      (148208840915575333468505759830874218106792262346227749720483813151567/42307564114670939831203976236236800000000000000000000 * (13/2 - r) + 7757487316007126016219108370501243926602892933555599987912054731599/33846051291736751864963180988989440000000000000000000 * (r - 5)) * (w - 31/32) ^ 10 * (125/128 - w) ^ 9 +
      (401213021389253022312621306174756005660395242318681982338849290286111/169230256458683759324815904944947200000000000000000000 * (13/2 - r) + 141763539757515529638387573579329330524215960344110705268005641684123/676921025834735037299263619779788800000000000000000000 * (r - 5)) * (w - 31/32) ^ 11 * (125/128 - w) ^ 8 +
      (90060140387782460759347138281355773252560017462107308221791997276371/67692102583473503729926361977978880000000000000000000 * (13/2 - r) + 246337676263484075467913461569585477722158120610655611079840159014043/1353842051669470074598527239559577600000000000000000000 * (r - 5)) * (w - 31/32) ^ 12 * (125/128 - w) ^ 7 +
      (829419285925039332712325519106069964469310804695677277715061842941687/1353842051669470074598527239559577600000000000000000000 * (13/2 - r) + 686015341354340005877452903978771824249955994774442857089335561335507/5415368206677880298394108958238310400000000000000000000 * (r - 5)) * (w - 31/32) ^ 13 * (125/128 - w) ^ 6 +
      (1232459008146324172520805332500113366795892457765160467684546416454169/5415368206677880298394108958238310400000000000000000000 * (13/2 - r) + 1444481985729533049353732197353647818157914420993790897625916679389821/21661472826711521193576435832953241600000000000000000000 * (r - 5)) * (w - 31/32) ^ 14 * (125/128 - w) ^ 5 +
      (1439905518923413786788010401241124704368172915186686555868804039720473/21661472826711521193576435832953241600000000000000000000 * (13/2 - r) + 448995903560349369694004756724379121160619667942087321826891554283033/17329178261369216954861148666362593280000000000000000000 * (r - 5)) * (w - 31/32) ^ 15 * (125/128 - w) ^ 4 +
      (5088149717529989581654172573860081220012282813900359999389715130640971/346583565227384339097222973327251865600000000000000000000 * (13/2 - r) + 10012989494619727356923788493929348383315038502215703937528966412139383/1386334260909537356388891893309007462400000000000000000000 * (r - 5)) * (w - 31/32) ^ 16 * (125/128 - w) ^ 3 +
      (638185249667307918035205341104026757643887672630225807583901550789911/277266852181907471277778378661801492480000000000000000000 * (13/2 - r) + 7601442181354537374795131016483989440497140069961632714774621376323391/5545337043638149425555567573236029849600000000000000000000 * (r - 5)) * (w - 31/32) ^ 17 * (125/128 - w) ^ 2 +
      (1264351729671353265436466449604415672190345978834217515189761836504529/5545337043638149425555567573236029849600000000000000000000 * (13/2 - r) + 3528337283476938856909639250265296497213603111342888780267307683392789/22181348174552597702222270292944119398400000000000000000000 * (r - 5)) * (w - 31/32) ^ 18 * (125/128 - w) ^ 1 +
      (237697021787363764546615764075785218733508871565303701147341057419553/22181348174552597702222270292944119398400000000000000000000 * (13/2 - r) + 757342806495411377502205580623248391510265403867927394903045776444837/88725392698210390808889081171776477593600000000000000000000 * (r - 5)) * (w - 31/32) ^ 19 * (125/128 - w) ^ 0 := by
  simp only [NPW4]
  ring

lemma NPW4_p5 {w r : ℝ} (h0 : 31/32 ≤ w) (h1 : w ≤ 125/128) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ NPW4 w r := by
  have hp : (0 : ℝ) < (1/128) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 31/32 := by linarith
  have hy : 0 ≤ 125/128 - w := by linarith
  have hu : 0 ≤ 13/2 - r := by linarith
  have hv : 0 ≤ r - 5 := by linarith
  have hR : 0 ≤ NPW4 w r * ((1/128) ^ 19 * (3/2)) := by
    rw [NPW4_c5 w r]
    generalize w - 31/32 = x at *
    generalize 125/128 - w = y at *
    generalize 13/2 - r = u at *
    generalize r - 5 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW4_c6 (w r : ℝ) :
    NPW4 w r * ((1/128) ^ 19 * (3/2)) =
      (237697021787363764546615764075785218733508871565303701147341057419553/22181348174552597702222270292944119398400000000000000000000 * (13/2 - r) + 757342806495411377502205580623248391510265403867927394903045776444837/88725392698210390808889081171776477593600000000000000000000 * (r - 5)) * (w - 125/128) ^ 0 * (63/64 - w) ^ 19 +
      (1987539954617204995512766618231087811555976602072335291419956417962449/11090674087276298851111135146472059699200000000000000000000 * (13/2 - r) + 293313550258357538348905101252445057770713458032193717704930175426653/1774507853964207816177781623435529551872000000000000000000 * (r - 5)) * (w - 125/128) ^ 1 * (63/64 - w) ^ 18 +
      (7893233450816644542462610293280843357455315252239618501041925720378739/5545337043638149425555567573236029849600000000000000000000 * (13/2 - r) + 32891246430963696203310665342960758810554232332918119297896236675220287/22181348174552597702222270292944119398400000000000000000000 * (r - 5)) * (w - 125/128) ^ 2 * (63/64 - w) ^ 17 +
      (3942914395833232820169675438994625820269554641316524269423033778520591/554533704363814942555556757323602984960000000000000000000 * (13/2 - r) + 90988123125261057215966198212223458113369841016763072003697728549729143/11090674087276298851111135146472059699200000000000000000000 * (r - 5)) * (w - 125/128) ^ 3 * (63/64 - w) ^ 16 +
      (8656575521627693787206639957907874126450271169147554284833690337855001/346583565227384339097222973327251865600000000000000000000 * (13/2 - r) + 43603712956676328306601360489720465844676497799369532266562728884952701/1386334260909537356388891893309007462400000000000000000000 * (r - 5)) * (w - 125/128) ^ 4 * (63/64 - w) ^ 15 +
      (11339648881282324450371825958689436904244094626986045369325969604955673/173291782613692169548611486663625932800000000000000000000 * (13/2 - r) + 61674360103869458579629700385886856137665115790289881682204444919793277/693167130454768678194445946654503731200000000000000000000 * (r - 5)) * (w - 125/128) ^ 5 * (63/64 - w) ^ 14 +
      (11475346719971368764268252383189041294461623168315950852100143080674039/86645891306846084774305743331812966400000000000000000000 * (13/2 - r) + 13377226767931056509931905837396023317572296648838592031313147912098551/69316713045476867819444594665450373120000000000000000000 * (r - 5)) * (w - 125/128) ^ 6 * (63/64 - w) ^ 13 +
      (9173183625073566367305535933612611019883192028785498853515659306892319/43322945653423042387152871665906483200000000000000000000 * (13/2 - r) + 57016014593222088963545669351685223645948085269240601064727917322120347/173291782613692169548611486663625932800000000000000000000 * (r - 5)) * (w - 125/128) ^ 7 * (63/64 - w) ^ 12 +
      (2350056008003366042057629190377755760283400461691356595220659314893011/8664589130684608477430574333181296640000000000000000000 * (13/2 - r) + 77653004592953843506722408240936018179444081415019521540557587694826651/173291782613692169548611486663625932800000000000000000000 * (r - 5)) * (w - 125/128) ^ 8 * (63/64 - w) ^ 11 +
      (6080705200485365502423184092060379263858475833365490537875475189094223/21661472826711521193576435832953241600000000000000000000 * (13/2 - r) + 42672640619542009540016801526398927263053426919985386650946481155585163/86645891306846084774305743331812966400000000000000000000 * (r - 5)) * (w - 125/128) ^ 9 * (63/64 - w) ^ 10 +
      (2552419088774931068826566245111775180100563957093399611156643230277573/10830736413355760596788217916476620800000000000000000000 * (13/2 - r) + 19023761064155193476042656129898691515615883656929326625007642715512537/43322945653423042387152871665906483200000000000000000000 * (r - 5)) * (w - 125/128) ^ 10 * (63/64 - w) ^ 9 +
      (868881154050154295476261430022603487761073255211979648656229222587469/5415368206677880298394108958238310400000000000000000000 * (13/2 - r) + 1377456144591674803381030688673710956942817304759238689784515186580557/4332294565342304238715287166590648320000000000000000000 * (r - 5)) * (w - 125/128) ^ 11 * (63/64 - w) ^ 8 +
      (119423486809186300261979238547184550056010764610326049159013213797157/1353842051669470074598527239559577600000000000000000000 * (13/2 - r) + 1009228463071681722822956219662638359953844413383575074733489701251001/5415368206677880298394108958238310400000000000000000000 * (r - 5)) * (w - 125/128) ^ 12 * (63/64 - w) ^ 7 +
      (1050963996187064296351360638693467508530610907123852070947547435917/27076841033389401491970544791191552000000000000000000 * (13/2 - r) + 237544352766597701416649186471235181996500249281872301555574832810969/2707684103338940149197054479119155200000000000000000000 * (r - 5)) * (w - 125/128) ^ 13 * (63/64 - w) ^ 6 +
      (4558470203591273189525171894344248065076054712096580282176138931667/338460512917367518649631809889894400000000000000000000 * (13/2 - r) + 44285518108499722762650774437965179399635609611649768978786292966687/1353842051669470074598527239559577600000000000000000000 * (r - 5)) * (w - 125/128) ^ 14 * (63/64 - w) ^ 5 +
      (609427968556194762837464105296094896277163302541101376135865808379/169230256458683759324815904944947200000000000000000000 * (13/2 - r) + 6395449720570609911454457411854484597809911357976319218112779603431/676921025834735037299263619779788800000000000000000000 * (r - 5)) * (w - 125/128) ^ 15 * (63/64 - w) ^ 4 +
      (242165842924014465860907738814812738124840272479874310991700645033/338460512917367518649631809889894400000000000000000000 * (13/2 - r) + 552340142702769717459600738815332853717399335445811920070638523561/270768410333894014919705447911915520000000000000000000 * (r - 5)) * (w - 125/128) ^ 16 * (63/64 - w) ^ 3 +
      (16827489987297525669416509573103084019983308897388375418820291353/169230256458683759324815904944947200000000000000000000 * (13/2 - r) + 209926447289129352392838595244129158567225464266817275823461734269/676921025834735037299263619779788800000000000000000000 * (r - 5)) * (w - 125/128) ^ 17 * (63/64 - w) ^ 2 +
      (145975163915968647534537647292635791143767924191778152881162079/16923025645868375932481590494494720000000000000000000 * (13/2 - r) + 10029894742707431062052155475806763526442390875853076638758451271/338460512917367518649631809889894400000000000000000000 * (r - 5)) * (w - 125/128) ^ 18 * (63/64 - w) ^ 1 +
      (14879617820912783190245096337716471547534385645963333909388723/42307564114670939831203976236236800000000000000000000 * (13/2 - r) + 226784490092265519749179779929120326049826573550414905674454143/169230256458683759324815904944947200000000000000000000 * (r - 5)) * (w - 125/128) ^ 19 * (63/64 - w) ^ 0 := by
  simp only [NPW4]
  ring

lemma NPW4_p6 {w r : ℝ} (h0 : 125/128 ≤ w) (h1 : w ≤ 63/64) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ NPW4 w r := by
  have hp : (0 : ℝ) < (1/128) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 125/128 := by linarith
  have hy : 0 ≤ 63/64 - w := by linarith
  have hu : 0 ≤ 13/2 - r := by linarith
  have hv : 0 ≤ r - 5 := by linarith
  have hR : 0 ≤ NPW4 w r * ((1/128) ^ 19 * (3/2)) := by
    rw [NPW4_c6 w r]
    generalize w - 125/128 = x at *
    generalize 63/64 - w = y at *
    generalize 13/2 - r = u at *
    generalize r - 5 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW4_c7 (w r : ℝ) :
    NPW4 w r * ((1/64) ^ 19 * (3/2)) =
      (14879617820912783190245096337716471547534385645963333909388723/42307564114670939831203976236236800000000000000000000 * (13/2 - r) + 226784490092265519749179779929120326049826573550414905674454143/169230256458683759324815904944947200000000000000000000 * (r - 5)) * (w - 63/64) ^ 0 * (1 - w) ^ 19 +
      (57745310650481154380508913470048790278623223076669564662767/20657990290366669839455066521600000000000000000000 * (13/2 - r) + 282892694585127301137801951186825689296652716457087205535687/16526392232293335871564053217280000000000000000000 * (r - 5)) * (w - 63/64) ^ 1 * (1 - w) ^ 18 +
      (15328493963416218988210354874856939590888128649699464231239/2065799029036666983945506652160000000000000000000 * (13/2 - r) + 4231802108135915511721162319697292463383655679892499307492747/41315980580733339678910133043200000000000000000000 * (r - 5)) * (w - 63/64) ^ 2 * (1 - w) ^ 17 +
      (8928952491954089673614602274266661609144741268278743062453/1291124393147916864965941657600000000000000000000 * (13/2 - r) + 4073831287082434417037179899510774711422266121120612318952159/10328995145183334919727533260800000000000000000000 * (r - 5)) * (w - 63/64) ^ 3 * (1 - w) ^ 16 +
      (22655634934360627293808990700495009960551149123806194143/630431832591756281721651200000000000000000000 * (13/2 - r) + 45739773652369295022127736807925857560245784829578229002419/40347637285872402030185676800000000000000000000 * (r - 5)) * (w - 63/64) ^ 4 * (1 - w) ^ 15 +
      (406692230087866106224302070392114155858589848999937663537/1260863665183512563443302400000000000000000000 * (13/2 - r) + 26531834445672469555496103449949820710890386219154747316549/10086909321468100507546419200000000000000000000 * (r - 5)) * (w - 63/64) ^ 5 * (1 - w) ^ 14 +
      (1653472951071912523963802255425118368645327463055512043419/1260863665183512563443302400000000000000000000 * (13/2 - r) + 1276429403235112583900871407377064405658088594329083499739/252172733036702512688660480000000000000000000 * (r - 5)) * (w - 63/64) ^ 6 * (1 - w) ^ 13 +
      (1262749313074924827595511568058285395090892680574207949/394019895369847676076032000000000000000000 * (13/2 - r) + 79221715990937960249592034875484719018268567367970040049/9850497384246191901900800000000000000000000 * (r - 5)) * (w - 63/64) ^ 7 * (1 - w) ^ 12 +
      (6604479689867904078252035883651614056874316712551142329/1231312173030773987737600000000000000000000 * (13/2 - r) + 12810672659736133853576023220015112560905350972734738529/1231312173030773987737600000000000000000000 * (r - 5)) * (w - 63/64) ^ 8 * (1 - w) ^ 11 +
      (125892282764586464085707607525711506335534793052456673/19239252703605843558400000000000000000000 * (13/2 - r) + 208408653970658582497666924096159137202998499120395901/19239252703605843558400000000000000000000 * (r - 5)) * (w - 63/64) ^ 9 * (1 - w) ^ 10 +
      (3614497981365713552678691139526411521868678076941341/601226646987682611200000000000000000000 * (13/2 - r) + 5417584852159709732727709371018660648307051849443169/601226646987682611200000000000000000000 * (r - 5)) * (w - 63/64) ^ 10 * (1 - w) ^ 9 +
      (39749646993578356492008862407348482562338472055983/9394166359182540800000000000000000000 * (13/2 - r) + 11194009832268254565919795783003329497517762477759/1878833271836508160000000000000000000 * (r - 5)) * (w - 63/64) ^ 11 * (1 - w) ^ 8 +
      (134934561379595857038537863166800749402017588189/58713539744890880000000000000000000 * (13/2 - r) + 914532415083199752375091721753604299277392594217/293567698724454400000000000000000000 * (r - 5)) * (w - 63/64) ^ 12 * (1 - w) ^ 7 +
      (4419813303637750184610029709297142006650619029/4586995292569600000000000000000000 * (13/2 - r) + 91705598834230499001715149418604393549083071/71671801446400000000000000000000 * (r - 5)) * (w - 63/64) ^ 13 * (1 - w) ^ 6 +
      (44466715554373404107562817975072726196280831/143343602892800000000000000000000 * (13/2 - r) + 14658061742259229458954929712486562266837603/35835900723200000000000000000000 * (r - 5)) * (w - 63/64) ^ 14 * (1 - w) ^ 5 +
      (170055181946204760202233102087380688085957/2239743795200000000000000000000 * (13/2 - r) + 450132148235022507145537159160435812110611/4479487590400000000000000000000 * (r - 5)) * (w - 63/64) ^ 15 * (1 - w) ^ 4 +
      (243656081894857283166314990760392611663/17497998400000000000000000000 * (13/2 - r) + 26079046574319970396004979058531494617/1399839872000000000000000000 * (r - 5)) * (w - 63/64) ^ 16 * (1 - w) ^ 3 +
      (204528260415352391106125602533119463/109362490000000000000000000 * (13/2 - r) + 5526322935838196907681163357743965703/2187249800000000000000000000 * (r - 5)) * (w - 63/64) ^ 17 * (1 - w) ^ 2 +
      (1483735105842128810385810044200209/8543944531250000000000000 * (13/2 - r) + 995581154608552477841641376734557/4271972265625000000000000 * (r - 5)) * (w - 63/64) ^ 18 * (1 - w) ^ 1 +
      (594688161840937694851632471909/66749566650390625000000 * (13/2 - r) + 6145075733579297659796010315999/533996533203125000000000 * (r - 5)) * (w - 63/64) ^ 19 * (1 - w) ^ 0 := by
  simp only [NPW4]
  ring

lemma NPW4_p7 {w r : ℝ} (h0 : 63/64 ≤ w) (h1 : w ≤ 1) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ NPW4 w r := by
  have hp : (0 : ℝ) < (1/64) ^ 19 * (3/2) := by norm_num
  have hx : 0 ≤ w - 63/64 := by linarith
  have hy : 0 ≤ 1 - w := by linarith
  have hu : 0 ≤ 13/2 - r := by linarith
  have hv : 0 ≤ r - 5 := by linarith
  have hR : 0 ≤ NPW4 w r * ((1/64) ^ 19 * (3/2)) := by
    rw [NPW4_c7 w r]
    generalize w - 63/64 = x at *
    generalize 1 - w = y at *
    generalize 13/2 - r = u at *
    generalize r - 5 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma NPW4_nonneg {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ NPW4 w r := by
  rcases le_total w (1/2) with hw0 | hw0
  · exact NPW4_p0 h0 hw0 hr1 hr2
  rcases le_total w (3/4) with hw1 | hw1
  · exact NPW4_p1 hw0 hw1 hr1 hr2
  rcases le_total w (7/8) with hw2 | hw2
  · exact NPW4_p2 hw1 hw2 hr1 hr2
  rcases le_total w (15/16) with hw3 | hw3
  · exact NPW4_p3 hw2 hw3 hr1 hr2
  rcases le_total w (31/32) with hw4 | hw4
  · exact NPW4_p4 hw3 hw4 hr1 hr2
  rcases le_total w (125/128) with hw5 | hw5
  · exact NPW4_p5 hw4 hw5 hr1 hr2
  rcases le_total w (63/64) with hw6 | hw6
  · exact NPW4_p6 hw5 hw6 hr1 hr2
  exact NPW4_p7 hw6 h1 hr1 hr2

lemma RPW4_c0 (w r : ℝ) :
    RPW4 w r * ((1/2) ^ 20 * (3/2)) =
      (1747621138560221785002522978911890864929756777160487122938557133/266998266601562500000000 * (13/2 - r) + 2184526454482974359349990516696074584412685611009636002938557133/266998266601562500000000 * (r - 5)) * (w - 0) ^ 0 * (1/2 - w) ^ 20 +
      (4372457718537813785211020633968158954019739311827367741052493291/66749566650390625000000 * (13/2 - r) + 5465572132736473148057385864265183763611409103656198940445068291/66749566650390625000000 * (r - 5)) * (w - 0) ^ 1 * (1/2 - w) ^ 19 +
      (665137711165748851892476914253326478700996856706496972861876344131/2135986132812500000000000 * (13/2 - r) + 3325688469952070387860952443776194413495634089508937622789974721893/8543944531250000000000000 * (r - 5)) * (w - 0) ^ 2 * (1/2 - w) ^ 18 +
      (998502701228583590979357905518637625998393031881338402945406992233/1067993066406250000000000 * (13/2 - r) + 4992513228200239380005069746170032851114910510221313756142756912363/4271972265625000000000000 * (r - 5)) * (w - 0) ^ 3 * (1/2 - w) ^ 17 +
      (33976499004435786819787488101757926383898250378092562484109079717741/17087889062500000000000000 * (13/2 - r) + 8494123957333752432659501516588330082974772864038082698477256073287/3417577812500000000000000 * (r - 5)) * (w - 0) ^ 4 * (1/2 - w) ^ 16 +
      (27203396634995385394107279898402646394643625968409623970444683332909/8543944531250000000000000 * (13/2 - r) + 34004241022549100334751987338579602972683591688415453737493679188333/8543944531250000000000000 * (r - 5)) * (w - 0) ^ 5 * (1/2 - w) ^ 15 +
      (17016166614448857769644257276291389240740163866345779316232460120907/4271972265625000000000000 * (13/2 - r) + 42540408134747874668597704323396238166190986747310753127683152396679/8543944531250000000000000 * (r - 5)) * (w - 0) ^ 6 * (1/2 - w) ^ 14 +
      (17030381155985692258975614596269844048170750956157261781605620650001/4271972265625000000000000 * (13/2 - r) + 665249086748306039178942131773038204871638731395898211983529839421/133499133300781250000000 * (r - 5)) * (w - 0) ^ 7 * (1/2 - w) ^ 13 +
      (221581971181250556265369913369928231728602914560648668148537440113921/68351556250000000000000000 * (13/2 - r) + 276977367550947487292158814091505782598386010884417373960593942534729/68351556250000000000000000 * (r - 5)) * (w - 0) ^ 8 * (1/2 - w) ^ 12 +
      (73923740246129742183525780455952748645241343178580691954746866478541/34175778125000000000000000 * (13/2 - r) + 18480926847486206316754373994497311602638069188503988878593682121089/6835155625000000000000000 * (r - 5)) * (w - 0) ^ 9 * (1/2 - w) ^ 11 +
      (81386326955082907400825955248072616522097368680003692397863142906613/68351556250000000000000000 * (13/2 - r) + 101732852046255302235100524290957750121185375254354001149730260131309/68351556250000000000000000 * (r - 5)) * (w - 0) ^ 10 * (1/2 - w) ^ 10 +
      (18513037055383815711977399472918574733483853474851541154928003730411/34175778125000000000000000 * (13/2 - r) + 23141280424382304905481779392307363994436133080427678496737833752831/34175778125000000000000000 * (r - 5)) * (w - 0) ^ 11 * (1/2 - w) ^ 9 +
      (6948513470412617647495647674435117469139672530476860126331604389103/34175778125000000000000000 * (13/2 - r) + 8685634574490621935989634045632494629103677096064693295695743880711/34175778125000000000000000 * (r - 5)) * (w - 0) ^ 12 * (1/2 - w) ^ 8 +
      (534977583855625020413983717923696346521757631129817877901769402357/8543944531250000000000000 * (13/2 - r) + 1306096301813286979086118828753757248967888988648791772310107279/16687391662597656250000 * (r - 5)) * (w - 0) ^ 13 * (1/2 - w) ^ 7 +
      (1070919143674413911834194816767549307244986572604072776715932508647/68351556250000000000000000 * (13/2 - r) + 267729464531320175358336285798034887140436021062250355268168442387/13670311250000000000000000 * (r - 5)) * (w - 0) ^ 14 * (1/2 - w) ^ 6 +
      (107189402725065963134829242357716558871187493559156067526185682551/34175778125000000000000000 * (13/2 - r) + 133986563284423900312022217916887145232798922277337193138678181659/34175778125000000000000000 * (r - 5)) * (w - 0) ^ 15 * (1/2 - w) ^ 5 +
      (4190936894071287171452699027170818815430190770103589242897127193/8543944531250000000000000 * (13/2 - r) + 5238662397909753006357426410550824619430354118723611446037201683/8543944531250000000000000 * (r - 5)) * (w - 0) ^ 16 * (1/2 - w) ^ 4 +
      (1974037908937043863937749624614749385387581130015877903862578941/34175778125000000000000000 * (13/2 - r) + 2467542601396080111701995317972557046576543479092391862646397757/34175778125000000000000000 * (r - 5)) * (w - 0) ^ 17 * (1/2 - w) ^ 3 +
      (82328767258729147003961779776991189925396161968917064039926493/17087889062500000000000000 * (13/2 - r) + 102910728045438002746138299288719412326764074352343744884238997/17087889062500000000000000 * (r - 5)) * (w - 0) ^ 18 * (1/2 - w) ^ 2 +
      (2168599954595880456006371804382910452565634821186613346659613/8543944531250000000000000 * (13/2 - r) + 271074293789587994397776166137090410251967627248797142749577/854394453125000000000000 * (r - 5)) * (w - 0) ^ 19 * (1/2 - w) ^ 1 +
      (434135128645704104558225800831871637169304492757877485783213/68351556250000000000000000 * (13/2 - r) + 4341338438339903429274294884546794610521853600295014203851/546812450000000000000000 * (r - 5)) * (w - 0) ^ 20 * (1/2 - w) ^ 0 := by
  simp only [RPW4]
  ring

lemma RPW4_p0 {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1/2) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ RPW4 w r := by
  have hp : (0 : ℝ) < (1/2) ^ 20 * (3/2) := by norm_num
  have hx : 0 ≤ w - 0 := by linarith
  have hy : 0 ≤ 1/2 - w := by linarith
  have hu : 0 ≤ 13/2 - r := by linarith
  have hv : 0 ≤ r - 5 := by linarith
  have hR : 0 ≤ RPW4 w r * ((1/2) ^ 20 * (3/2)) := by
    rw [RPW4_c0 w r]
    generalize w - 0 = x at *
    generalize 1/2 - w = y at *
    generalize 13/2 - r = u at *
    generalize r - 5 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW4_c1 (w r : ℝ) :
    RPW4 w r * ((1/4) ^ 20 * (3/2)) =
      (434135128645704104558225800831871637169304492757877485783213/68351556250000000000000000 * (13/2 - r) + 4341338438339903429274294884546794610521853600295014203851/546812450000000000000000 * (r - 5)) * (w - 1/2) ^ 0 * (3/4 - w) ^ 20 +
      (2174827020493800656360643403712253652408297748994935593428969/34175778125000000000000000 * (13/2 - r) + 543704739219111808386755917156686337937824591115441755445817/6835155625000000000000000 * (r - 5)) * (w - 1/2) ^ 1 * (3/4 - w) ^ 19 +
      (41402279861674559435753847865929046445582926015271535386108337/136703112500000000000000000 * (13/2 - r) + 51752611848192557269037205570811363278565062108959647336018059/136703112500000000000000000 * (r - 5)) * (w - 1/2) ^ 2 * (3/4 - w) ^ 18 +
      (49781452874170018893198567664321375319350509389221551323310549/54681245000000000000000000 * (13/2 - r) + 311132322580576471820265001956749961594265281092314051845815049/273406225000000000000000000 * (r - 5)) * (w - 1/2) ^ 3 * (3/4 - w) ^ 17 +
      (2119994166699149297187893781232762608100382070726666480058475439/1093624900000000000000000000 * (13/2 - r) + 2649974471079041151358046557642440392454701599224002893967005521/1093624900000000000000000000 * (r - 5)) * (w - 1/2) ^ 4 * (3/4 - w) ^ 16 +
      (3398982200447707227203466712429612981637496447555606741451789929/1093624900000000000000000000 * (13/2 - r) + 4248692420053279206201236518719354367751388849915218775116403237/1093624900000000000000000000 * (r - 5)) * (w - 1/2) ^ 5 * (3/4 - w) ^ 15 +
      (17030569591228619318568315300325285788962547527996303092808339481/4374499600000000000000000000 * (13/2 - r) + 4257599937927710099835037369731971270602940254227204601220729349/874899920000000000000000000 * (r - 5)) * (w - 1/2) ^ 6 * (3/4 - w) ^ 14 +
      (4266732891447371712417531157550496525037564798734176693937666573/1093624900000000000000000000 * (13/2 - r) + 5333352771594094780623973857729429736033037003003963004942137871/1093624900000000000000000000 * (r - 5)) * (w - 1/2) ^ 7 * (3/4 - w) ^ 13 +
      (11117599510427932182710773973693083574287127410437453043883561211/3499599680000000000000000000 * (13/2 - r) + 69484020541571274159022179467330736738390531446113632545530069203/17497998400000000000000000000 * (r - 5)) * (w - 1/2) ^ 8 * (3/4 - w) ^ 12 +
      (4642564010840020976254692089587538817575973106822660219012967829/2187249800000000000000000000 * (13/2 - r) + 5803109118716950267505949475470112420478018708643757354906288911/2187249800000000000000000000 * (r - 5)) * (w - 1/2) ^ 9 * (3/4 - w) ^ 11 +
      (10236571750427592288054817790265972153121941277380100296993159057/8748999200000000000000000000 * (13/2 - r) + 6397733730232265835949843291421567615932121921894353117811540499/4374499600000000000000000000 * (r - 5)) * (w - 1/2) ^ 10 * (3/4 - w) ^ 10 +
      (37308824666146190515631574471859328599921558678212540203486441481/69991993600000000000000000000 * (13/2 - r) + 1865399316657775073920317325507168088306420763609210565324077669/2799679744000000000000000000 * (r - 5)) * (w - 1/2) ^ 11 * (3/4 - w) ^ 9 +
      (56092947004528595518085466756145449836261970691404359645401975473/279967974400000000000000000000 * (13/2 - r) + 70114360680088544594938951648798051566808656933016554147955486581/279967974400000000000000000000 * (r - 5)) * (w - 1/2) ^ 12 * (3/4 - w) ^ 8 +
      (3459998833219646835335502612925467358922355275441496940140792249/55993594880000000000000000000 * (13/2 - r) + 21624345173816944039376319788434061754840622021885152905593330593/279967974400000000000000000000 * (r - 5)) * (w - 1/2) ^ 13 * (3/4 - w) ^ 7 +
      (17341336526776967877693710333192945043236531150664779180966722413/1119871897600000000000000000000 * (13/2 - r) + 21675926479406001214831752889736947773303760919200764208055169477/1119871897600000000000000000000 * (r - 5)) * (w - 1/2) ^ 14 * (3/4 - w) ^ 6 +
      (1738339665085205160442557989910413898861638418156565892303909061/559935948800000000000000000000 * (13/2 - r) + 2172839413325726969716151642228854664096727932505966378136926837/559935948800000000000000000000 * (r - 5)) * (w - 1/2) ^ 15 * (3/4 - w) ^ 5 +
      (544567988685180248348873965578987495666117571039730260593020877/1119871897600000000000000000000 * (13/2 - r) + 272271858448087460666277271209718796819699060023797094951701639/447948759040000000000000000000 * (r - 5)) * (w - 1/2) ^ 16 * (3/4 - w) ^ 4 +
      (16056686052421025289460921348326057751326681671046830171003211/279967974400000000000000000000 * (13/2 - r) + 10034922062489902368116420761192313947992193813876876091021031/139983987200000000000000000000 * (r - 5)) * (w - 1/2) ^ 17 * (3/4 - w) ^ 3 +
      (268288814094852670576562561158569976464217507289510250803049/55993594880000000000000000000 * (13/2 - r) + 26827352189889392894471458441243518543175295709151312803094461/4479487590400000000000000000000 * (r - 5)) * (w - 1/2) ^ 18 * (3/4 - w) ^ 2 +
      (283133938328261118647260937410448906860901923381550978722251/1119871897600000000000000000000 * (13/2 - r) + 1415578910125632940479788895632138632052255111276764875750321/4479487590400000000000000000000 * (r - 5)) * (w - 1/2) ^ 19 * (3/4 - w) ^ 1 +
      (11354809381161408592326744285536444653687446604331980261053/1791795036160000000000000000000 * (13/2 - r) + 283849820344905391559985649214846153697643313586140711861901/35835900723200000000000000000000 * (r - 5)) * (w - 1/2) ^ 20 * (3/4 - w) ^ 0 := by
  simp only [RPW4]
  ring

lemma RPW4_p1 {w r : ℝ} (h0 : 1/2 ≤ w) (h1 : w ≤ 3/4) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ RPW4 w r := by
  have hp : (0 : ℝ) < (1/4) ^ 20 * (3/2) := by norm_num
  have hx : 0 ≤ w - 1/2 := by linarith
  have hy : 0 ≤ 3/4 - w := by linarith
  have hu : 0 ≤ 13/2 - r := by linarith
  have hv : 0 ≤ r - 5 := by linarith
  have hR : 0 ≤ RPW4 w r * ((1/4) ^ 20 * (3/2)) := by
    rw [RPW4_c1 w r]
    generalize w - 1/2 = x at *
    generalize 3/4 - w = y at *
    generalize 13/2 - r = u at *
    generalize r - 5 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW4_c2 (w r : ℝ) :
    RPW4 w r * ((1/8) ^ 20 * (3/2)) =
      (11354809381161408592326744285536444653687446604331980261053/1791795036160000000000000000000 * (13/2 - r) + 283849820344905391559985649214846153697643313586140711861901/35835900723200000000000000000000 * (r - 5)) * (w - 3/4) ^ 0 * (7/8 - w) ^ 20 +
      (285342826930583407129983946594335535304754648561796562134473/4479487590400000000000000000000 * (13/2 - r) + 1426589484922314992440206946958415041360139481238580926427873/17917950361600000000000000000000 * (r - 5)) * (w - 3/4) ^ 1 * (7/8 - w) ^ 19 +
      (5450377293209700326746342983771548247365596285686412531572267/17917950361600000000000000000000 * (13/2 - r) + 27249013645807370932281695639539927476272050581653168183230011/71671801446400000000000000000000 * (r - 5)) * (w - 3/4) ^ 2 * (7/8 - w) ^ 18 +
      (16440378791311038523190082352555659884864750310226528403485749/17917950361600000000000000000000 * (13/2 - r) + 82191506696049478300765932890510353237955598035692203126695961/71671801446400000000000000000000 * (r - 5)) * (w - 3/4) ^ 3 * (7/8 - w) ^ 17 +
      (56209760679869778710214824110012607745566205785497523971476393/28668720578560000000000000000000 * (13/2 - r) + 1405032492121303077248611522120407657015326289579131303252684121/573374411571200000000000000000000 * (r - 5)) * (w - 3/4) ^ 4 * (7/8 - w) ^ 16 +
      (7066407535785546849453156041729425201539447677662625378225427/2239743795200000000000000000000 * (13/2 - r) + 282605919709616933166380128095737584904871818917356082645750113/71671801446400000000000000000000 * (r - 5)) * (w - 3/4) ^ 5 * (7/8 - w) ^ 15 +
      (71077213940951965075814220306568377382076589356861466167833191/17917950361600000000000000000000 * (13/2 - r) + 1421245932302982830616803353762574867662341531710921579805310749/286687205785600000000000000000000 * (r - 5)) * (w - 3/4) ^ 6 * (7/8 - w) ^ 14 +
      (286006341655773115403341941154642717626895747378196946443812119/71671801446400000000000000000000 * (13/2 - r) + 1429680214736665546543925190541729355150391066569102836115249937/286687205785600000000000000000000 * (r - 5)) * (w - 3/4) ^ 7 * (7/8 - w) ^ 13 +
      (3740731615367515317168449265919031095008873913824968184876954093/1146748823142400000000000000000000 * (13/2 - r) + 18698301434651089732724078681658859426505730149993447412771197157/4586995292569600000000000000000000 * (r - 5)) * (w - 3/4) ^ 8 * (7/8 - w) ^ 12 +
      (50186129868545384690986614532921286289652331287476218188432113/22934976462848000000000000000000 * (13/2 - r) + 6271182938628352218001940225199543502412981477262357505157513967/2293497646284800000000000000000000 * (r - 5)) * (w - 3/4) ^ 9 * (7/8 - w) ^ 11 +
      (2777693037927656532244965287293000970406902707926636568052892999/2293497646284800000000000000000000 * (13/2 - r) + 13883141573975085683374246243931146841519083929169876762160000121/9173990585139200000000000000000000 * (r - 5)) * (w - 3/4) ^ 10 * (7/8 - w) ^ 10 +
      (1270712604620764019198606120523301953565344570906340321777989243/2293497646284800000000000000000000 * (13/2 - r) + 6350764221835453187646621434402186226878730148174509504897877383/9173990585139200000000000000000000 * (r - 5)) * (w - 3/4) ^ 11 * (7/8 - w) ^ 9 +
      (3837078476071724655475406971242332150438166940405636119622400829/18347981170278400000000000000000000 * (13/2 - r) + 19175720039574428995435841936909828871684338706546616210960345077/73391924681113600000000000000000000 * (r - 5)) * (w - 3/4) ^ 12 * (7/8 - w) ^ 8 +
      (148560748746048348940469390826131144511792627817665414630742131/2293497646284800000000000000000000 * (13/2 - r) + 1484753666549627204123134148409620817967109171170673227006170333/18347981170278400000000000000000000 * (r - 5)) * (w - 3/4) ^ 13 * (7/8 - w) ^ 7 +
      (29912571251550120042097972501400032266512300518174536617134449/1834798117027840000000000000000000 * (13/2 - r) + 1494652291431903216728094160206232513998376436035992862222554549/73391924681113600000000000000000000 * (r - 5)) * (w - 3/4) ^ 14 * (7/8 - w) ^ 6 +
      (60234392919066247561687308587759439116335258285371159138125787/18347981170278400000000000000000000 * (13/2 - r) + 300949475329449557977610316768374923283808065810806414159477917/73391924681113600000000000000000000 * (r - 5)) * (w - 3/4) ^ 15 * (7/8 - w) ^ 5 +
      (303259627269429617296041686693485267539576060286609620089551701/587135397448908800000000000000000000 * (13/2 - r) + 1515034658378605803344527612245357641134256140623555012396599721/2348541589795635200000000000000000000 * (r - 5)) * (w - 3/4) ^ 16 * (7/8 - w) ^ 4 +
      (17964000528702685306225498812135445571645206083475633303544493/293567698724454400000000000000000000 * (13/2 - r) + 89735851920805387160786451825920231963376585609310978515885129/1174270794897817600000000000000000000 * (r - 5)) * (w - 3/4) ^ 17 * (7/8 - w) ^ 3 +
      (6030516691675921206124486173607045968970878185921861269445679/1174270794897817600000000000000000000 * (13/2 - r) + 30120917518444070127367994209855891113560086543246101077453451/4697083179591270400000000000000000000 * (r - 5)) * (w - 3/4) ^ 18 * (7/8 - w) ^ 2 +
      (63934742404017997932002046631494596371353807191000208851433/234854158979563520000000000000000000 * (13/2 - r) + 1596492384857381252108101138756566234187863982117998157676577/4697083179591270400000000000000000000 * (r - 5)) * (w - 3/4) ^ 19 * (7/8 - w) ^ 1 +
      (64398253539529939201075836581067341253649948605245515039833/9394166359182540800000000000000000000 * (13/2 - r) + 321569983504124309687768258961975351539291837243844083707581/37576665436730163200000000000000000000 * (r - 5)) * (w - 3/4) ^ 20 * (7/8 - w) ^ 0 := by
  simp only [RPW4]
  ring

lemma RPW4_p2 {w r : ℝ} (h0 : 3/4 ≤ w) (h1 : w ≤ 7/8) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ RPW4 w r := by
  have hp : (0 : ℝ) < (1/8) ^ 20 * (3/2) := by norm_num
  have hx : 0 ≤ w - 3/4 := by linarith
  have hy : 0 ≤ 7/8 - w := by linarith
  have hu : 0 ≤ 13/2 - r := by linarith
  have hv : 0 ≤ r - 5 := by linarith
  have hR : 0 ≤ RPW4 w r * ((1/8) ^ 20 * (3/2)) := by
    rw [RPW4_c2 w r]
    generalize w - 3/4 = x at *
    generalize 7/8 - w = y at *
    generalize 13/2 - r = u at *
    generalize r - 5 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW4_c3 (w r : ℝ) :
    RPW4 w r * ((1/16) ^ 20 * (3/2)) =
      (64398253539529939201075836581067341253649948605245515039833/9394166359182540800000000000000000000 * (13/2 - r) + 321569983504124309687768258961975351539291837243844083707581/37576665436730163200000000000000000000 * (r - 5)) * (w - 7/8) ^ 0 * (15/16 - w) ^ 20 +
      (65325275810553821739223416480212831018242231433736127416633/939416635918254080000000000000000000 * (13/2 - r) + 1630564982847102141100321606916497804713649594421664940260561/18788332718365081600000000000000000000 * (r - 5)) * (w - 7/8) ^ 1 * (15/16 - w) ^ 19 +
      (6296967202421265198935451811336920784410878603432122346206311/18788332718365081600000000000000000000 * (13/2 - r) + 31425742222319639811866778615415388625501879093567515929536003/75153330873460326400000000000000000000 * (r - 5)) * (w - 7/8) ^ 2 * (15/16 - w) ^ 18 +
      (19172673860223901790407581085088752867394457259626974679738453/18788332718365081600000000000000000000 * (13/2 - r) + 19129947819746709105618641535352769164416402485654596607844693/15030666174692065280000000000000000000 * (r - 5)) * (w - 7/8) ^ 3 * (15/16 - w) ^ 17 +
      (330863038637951257611417460411183245630902511328781696867413029/150306661746920652800000000000000000000 * (13/2 - r) + 1649961638569916654376990273824477955276126049915317765931634361/601226646987682611200000000000000000000 * (r - 5)) * (w - 7/8) ^ 4 * (15/16 - w) ^ 16 +
      (13436743492617176454792662893405664406790990895889970699649421/3757666543673016320000000000000000000 * (13/2 - r) + 334879988302626094558613470380133680554387288167729466893184709/75153330873460326400000000000000000000 * (r - 5)) * (w - 7/8) ^ 5 * (15/16 - w) ^ 15 +
      (68218276198193246832022497183354437337684546771396726827357697/15030666174692065280000000000000000000 * (13/2 - r) + 1699291822143889757620898589434116632519975855139704582638931033/300613323493841305600000000000000000000 * (r - 5)) * (w - 7/8) ^ 6 * (15/16 - w) ^ 14 +
      (346369424196548971718094604183668575449019188209355464002876517/75153330873460326400000000000000000000 * (13/2 - r) + 1724560793372125330336174005686405060592486427089691775901196281/300613323493841305600000000000000000000 * (r - 5)) * (w - 7/8) ^ 7 * (15/16 - w) ^ 13 +
      (4572612369024483481192689176870610144889441715622135733104359841/1202453293975365222400000000000000000000 * (13/2 - r) + 4550317873440258228787016249791464453551543069134117849313088417/961962635180292177920000000000000000000 * (r - 5)) * (w - 7/8) ^ 8 * (15/16 - w) ^ 12 +
      (1547809092948936106110150266573201207347038440256616068707365803/601226646987682611200000000000000000000 * (13/2 - r) + 7695494304314063384555302018430582149812038515382679177765487767/2404906587950730444800000000000000000000 * (r - 5)) * (w - 7/8) ^ 9 * (15/16 - w) ^ 11 +
      (3457695740676707156428024996729302420211928762675446422270322437/2404906587950730444800000000000000000000 * (13/2 - r) + 687064490587802861141811170557384016081960580935376682819268481/384785054072116871168000000000000000000 * (r - 5)) * (w - 7/8) ^ 10 * (15/16 - w) ^ 10 +
      (63829662502854740699877172581986119254664739735283363288957699/96196263518029217792000000000000000000 * (13/2 - r) + 7919557216039575797231790294982482002206473743579023870906396791/9619626351802921779200000000000000000000 * (r - 5)) * (w - 7/8) ^ 11 * (15/16 - w) ^ 9 +
      (4859740903953750297850565217879483525308731333250758867086179937/19239252703605843558400000000000000000000 * (13/2 - r) + 24093001098552767478840072834364747562118709329565689613221335781/76957010814423374233600000000000000000000 * (r - 5)) * (w - 7/8) ^ 12 * (15/16 - w) ^ 8 +
      (379410069511756388515655004796135041696169617940475763890954949/4809813175901460889600000000000000000000 * (13/2 - r) + 375753811547384342210908073569748804332936637051988682422356037/3847850540721168711680000000000000000000 * (r - 5)) * (w - 7/8) ^ 13 * (15/16 - w) ^ 7 +
      (384978664226046501300560804974745446785862802935714575244677381/19239252703605843558400000000000000000000 * (13/2 - r) + 1903839774626338866148584242548774817020517914794632050964848089/76957010814423374233600000000000000000000 * (r - 5)) * (w - 7/8) ^ 14 * (15/16 - w) ^ 6 +
      (78102016776132683738048291892182044445946492419845627654128993/19239252703605843558400000000000000000000 * (13/2 - r) + 385675719100390176826854202397076592978434349186207529804461029/76957010814423374233600000000000000000000 * (r - 5)) * (w - 7/8) ^ 15 * (15/16 - w) ^ 5 +
      (79196316203444829598168937974943018534181467234283968457200097/123131217303077398773760000000000000000000 * (13/2 - r) + 1952237916322028580500709699384082533275600513491373583844893177/2462624346061547975475200000000000000000000 * (r - 5)) * (w - 7/8) ^ 16 * (15/16 - w) ^ 4 +
      (23609988492627454556859500126829007952461531744306247938977909/307828043257693496934400000000000000000000 * (13/2 - r) + 116192059466025179397303332878012627143807967120770019671804297/1231312173030773987737600000000000000000000 * (r - 5)) * (w - 7/8) ^ 17 * (15/16 - w) ^ 3 +
      (7973550435592036348391872782621721608128252220659839921379943/1231312173030773987737600000000000000000000 * (13/2 - r) + 7832562788040607694549116807574668598889075989151982390141287/985049738424619190190080000000000000000000 * (r - 5)) * (w - 7/8) ^ 18 * (15/16 - w) ^ 2 +
      (424975960245490695463083578107347377427102248844632082049533/1231312173030773987737600000000000000000000 * (13/2 - r) + 2082760852713427697855037695304291149239846909328438396696817/4925248692123095950950400000000000000000000 * (r - 5)) * (w - 7/8) ^ 19 * (15/16 - w) ^ 1 +
      (86026507278667275172438067963192889452594618864106176746521/9850497384246191901900800000000000000000000 * (13/2 - r) + 420594972676412132844597335197074680570720402447528742698109/39401989536984767607603200000000000000000000 * (r - 5)) * (w - 7/8) ^ 20 * (15/16 - w) ^ 0 := by
  simp only [RPW4]
  ring

lemma RPW4_p3 {w r : ℝ} (h0 : 7/8 ≤ w) (h1 : w ≤ 15/16) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ RPW4 w r := by
  have hp : (0 : ℝ) < (1/16) ^ 20 * (3/2) := by norm_num
  have hx : 0 ≤ w - 7/8 := by linarith
  have hy : 0 ≤ 15/16 - w := by linarith
  have hu : 0 ≤ 13/2 - r := by linarith
  have hv : 0 ≤ r - 5 := by linarith
  have hR : 0 ≤ RPW4 w r * ((1/16) ^ 20 * (3/2)) := by
    rw [RPW4_c3 w r]
    generalize w - 7/8 = x at *
    generalize 15/16 - w = y at *
    generalize 13/2 - r = u at *
    generalize r - 5 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW4_c4 (w r : ℝ) :
    RPW4 w r * ((1/32) ^ 20 * (3/2)) =
      (86026507278667275172438067963192889452594618864106176746521/9850497384246191901900800000000000000000000 * (13/2 - r) + 420594972676412132844597335197074680570720402447528742698109/39401989536984767607603200000000000000000000 * (r - 5)) * (w - 15/16) ^ 0 * (31/32 - w) ^ 20 +
      (440445688689027736660403863233198586934714785272328487098749/4925248692123095950950400000000000000000000 * (13/2 - r) + 2143402884719326596958884637347537910081112218056054347078001/19700994768492383803801600000000000000000000 * (r - 5)) * (w - 15/16) ^ 1 * (31/32 - w) ^ 19 +
      (8552346529656787100418983430541604861102095274874026096501703/19700994768492383803801600000000000000000000 * (13/2 - r) + 41390482980483012362164463215613841839062368548792768362834659/78803979073969535215206400000000000000000000 * (r - 5)) * (w - 15/16) ^ 2 * (31/32 - w) ^ 18 +
      (26161506976644610987985939070867926675253856092332209513227093/19700994768492383803801600000000000000000000 * (13/2 - r) + 125787839906787628119466881261101535881082007096710623331006633/78803979073969535215206400000000000000000000 * (r - 5)) * (w - 15/16) ^ 3 * (31/32 - w) ^ 17 +
      (452339940543847226785893754006383755679410142770992646078491173/157607958147939070430412800000000000000000000 * (13/2 - r) + 86325620541572997188994445115523111064190487427897701281782689/25217273303670251268866048000000000000000000 * (r - 5)) * (w - 15/16) ^ 4 * (31/32 - w) ^ 16 +
      (91758422489685773260354661273936280430701432462028108100895393/19700994768492383803801600000000000000000000 * (13/2 - r) + 433797058640201387372219362939913585260460315026120783439981349/78803979073969535215206400000000000000000000 * (r - 5)) * (w - 15/16) ^ 5 * (31/32 - w) ^ 15 +
      (463977926980591416685547186485516984504505516623806016331196837/78803979073969535215206400000000000000000000 * (13/2 - r) + 2169939853858531468262011255356198241173026699258147327982759993/315215916295878140860825600000000000000000000 * (r - 5)) * (w - 15/16) ^ 6 * (31/32 - w) ^ 14 +
      (467831746693414585146163129166298718206800381774794250102843301/78803979073969535215206400000000000000000000 * (13/2 - r) + 2160336455924522289323805787881128377778332169490585612182125113/315215916295878140860825600000000000000000000 * (r - 5)) * (w - 15/16) ^ 7 * (31/32 - w) ^ 13 +
      (6114874365692590487015372674132390878394205627056501902516028641/1260863665183512563443302400000000000000000000 * (13/2 - r) + 27820106845537503228301380190198735745221776609770763792218644581/5043454660734050253773209600000000000000000000 * (r - 5)) * (w - 15/16) ^ 8 * (31/32 - w) ^ 12 +
      (2044257577907254641354849817755600731171623492536857223665431371/630431832591756281721651200000000000000000000 * (13/2 - r) + 1828254904085801382211550013296276195641691550628018930023545163/504345466073405025377320960000000000000000000 * (r - 5)) * (w - 15/16) ^ 9 * (31/32 - w) ^ 11 +
      (4502342561072910810903248492961893315525274652332967905929252901/2521727330367025126886604800000000000000000000 * (13/2 - r) + 19738737084252770656955284541561250492846201251462021617668278457/10086909321468100507546419200000000000000000000 * (r - 5)) * (w - 15/16) ^ 10 * (31/32 - w) ^ 10 +
      (2047389431123267803212655212760098150626226705963045228104651979/2521727330367025126886604800000000000000000000 * (13/2 - r) + 8779178516784353987490164112238090395488360002677430621129574391/10086909321468100507546419200000000000000000000 * (r - 5)) * (w - 15/16) ^ 11 * (31/32 - w) ^ 9 +
      (6151299184386269371178227937944300846650154347643457304139505121/20173818642936201015092838400000000000000000000 * (13/2 - r) + 25751585380051621340490694081040207904861678040894543455675442533/80695274571744804060371353600000000000000000000 * (r - 5)) * (w - 15/16) ^ 12 * (31/32 - w) ^ 8 +
      (475573909144956154594239428994989170670072654410109086613633829/5043454660734050253773209600000000000000000000 * (13/2 - r) + 1942792310698629280211877163225244269144338607256953545630963129/20173818642936201015092838400000000000000000000 * (r - 5)) * (w - 15/16) ^ 13 * (31/32 - w) ^ 7 +
      (481327536639529623152340599607605902306122983383412093133718437/20173818642936201015092838400000000000000000000 * (13/2 - r) + 384504925797762753967921653946765623752782710451342253031175077/16139054914348960812074270720000000000000000000 * (r - 5)) * (w - 15/16) ^ 14 * (31/32 - w) ^ 6 +
      (98537556470301346965145607256605791448658438008995169066559777/20173818642936201015092838400000000000000000000 * (13/2 - r) + 387057578743918131530467734000838719833037021044876220765219237/80695274571744804060371353600000000000000000000 * (r - 5)) * (w - 15/16) ^ 15 * (31/32 - w) ^ 5 +
      (512637821433566826555155718341688867222895981644128279033159973/645562196573958432482970828800000000000000000000 * (13/2 - r) + 2001890494144226588714435571745552714961182381915906972013854137/2582248786295833729931883315200000000000000000000 * (r - 5)) * (w - 15/16) ^ 16 * (31/32 - w) ^ 4 +
      (32063019289375687384920047418219209916397989961840130133756117/322781098286979216241485414400000000000000000000 * (13/2 - r) + 126491498742262171943352491610090834218478159576865016961656361/1291124393147916864965941657600000000000000000000 * (r - 5)) * (w - 15/16) ^ 17 * (31/32 - w) ^ 3 +
      (11666893709660777955513640011930548283342708593698158452613063/1291124393147916864965941657600000000000000000000 * (13/2 - r) + 47411109843899328025975297384779491560787437304075566607382243/5164497572591667459863766630400000000000000000000 * (r - 5)) * (w - 15/16) ^ 18 * (31/32 - w) ^ 2 +
      (690284544470510279100325334216997056758346284930734004629501/1291124393147916864965941657600000000000000000000 * (13/2 - r) + 589037952293451651869057096183738091764058505244702631708669/1032899514518333491972753326080000000000000000000 * (r - 5)) * (w - 15/16) ^ 19 * (31/32 - w) ^ 1 +
      (159932640966333434336660393383181192700705440176314022390041/10328995145183334919727533260800000000000000000000 * (13/2 - r) + 29081909243509066296874042467905564575977242155773672871173/1652639223229333587156405321728000000000000000000 * (r - 5)) * (w - 15/16) ^ 20 * (31/32 - w) ^ 0 := by
  simp only [RPW4]
  ring

lemma RPW4_p4 {w r : ℝ} (h0 : 15/16 ≤ w) (h1 : w ≤ 31/32) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ RPW4 w r := by
  have hp : (0 : ℝ) < (1/32) ^ 20 * (3/2) := by norm_num
  have hx : 0 ≤ w - 15/16 := by linarith
  have hy : 0 ≤ 31/32 - w := by linarith
  have hu : 0 ≤ 13/2 - r := by linarith
  have hv : 0 ≤ r - 5 := by linarith
  have hR : 0 ≤ RPW4 w r * ((1/32) ^ 20 * (3/2)) := by
    rw [RPW4_c4 w r]
    generalize w - 15/16 = x at *
    generalize 31/32 - w = y at *
    generalize 13/2 - r = u at *
    generalize r - 5 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW4_c5 (w r : ℝ) :
    RPW4 w r * ((1/32) ^ 20 * (3/2)) =
      (159932640966333434336660393383181192700705440176314022390041/10328995145183334919727533260800000000000000000000 * (13/2 - r) + 29081909243509066296874042467905564575977242155773672871173/1652639223229333587156405321728000000000000000000 * (r - 5)) * (w - 31/32) ^ 0 * (1 - w) ^ 20 +
      (854520784071538223304504942960225833946725905865907088443/10086909321468100507546419200000000000000000000 * (13/2 - r) + 1078201396830273480881202855577351739338848036325306172427/8069527457174480406037135360000000000000000000 * (r - 5)) * (w - 31/32) ^ 1 * (1 - w) ^ 19 +
      (983877986848536893256272942323239739207135286062653755853/2017381864293620101509283840000000000000000000 * (13/2 - r) + 35651823136543333015080468524570078074705245527691716029461/40347637285872402030185676800000000000000000000 * (r - 5)) * (w - 31/32) ^ 2 * (1 - w) ^ 18 +
      (234946127206584606687154615359310472514757377215467543593/157607958147939070430412800000000000000000000 * (13/2 - r) + 7401648441274834585173672264952478465188680733362796095663/2521727330367025126886604800000000000000000000 * (r - 5)) * (w - 31/32) ^ 3 * (1 - w) ^ 17 +
      (106978517236681294923397709348306533829904246420431700021/39401989536984767607603200000000000000000000 * (13/2 - r) + 931331395052240875332581291877300816858701795163471953553/157607958147939070430412800000000000000000000 * (r - 5)) * (w - 31/32) ^ 4 * (1 - w) ^ 16 +
      (8517213665050950821344288888951568091819204436997655687/2462624346061547975475200000000000000000000 * (13/2 - r) + 10307843068846855097282471068344393255489709264540758987/1231312173030773987737600000000000000000000 * (r - 5)) * (w - 31/32) ^ 5 * (1 - w) ^ 15 +
      (18212272239200266663758977293755618544338866182156486833/4925248692123095950950400000000000000000000 * (13/2 - r) + 9242199681546254257126290053464838799031247403717441909/985049738424619190190080000000000000000000 * (r - 5)) * (w - 31/32) ^ 6 * (1 - w) ^ 14 +
      (29654436526745778807451108647995012364928281700954797/7695701081442337423360000000000000000000 * (13/2 - r) + 174155633358759466287263742642623969642706927308337249/19239252703605843558400000000000000000000 * (r - 5)) * (w - 31/32) ^ 7 * (1 - w) ^ 13 +
      (37270203620766809403508334680687483472198950330898061/9619626351802921779200000000000000000000 * (13/2 - r) + 74590629710681023178314525417870912892263430583755421/9619626351802921779200000000000000000000 * (r - 5)) * (w - 31/32) ^ 8 * (1 - w) ^ 12 +
      (2035957213754162604118279380226489499178879191252253/601226646987682611200000000000000000000 * (13/2 - r) + 3485541711508351548108020257626681284745366625482921/601226646987682611200000000000000000000 * (r - 5)) * (w - 31/32) ^ 9 * (1 - w) ^ 11 +
      (181160698806195826649053474838972939776776096330069/75153330873460326400000000000000000000 * (13/2 - r) + 276114181380801259167653365605042987201724206660309/75153330873460326400000000000000000000 * (r - 5)) * (w - 31/32) ^ 10 * (1 - w) ^ 10 +
      (3223726585668902524364221670293988605595446504359/2348541589795635200000000000000000000 * (13/2 - r) + 36350627498047595172537415399077764329196197467/18788332718365081600000000000000000 * (r - 5)) * (w - 31/32) ^ 11 * (1 - w) ^ 9 +
      (36680378688829344240902973650869120823134104789/58713539744890880000000000000000000 * (13/2 - r) + 245819217448196021108551947117110047294566473529/293567698724454400000000000000000000 * (r - 5)) * (w - 31/32) ^ 12 * (1 - w) ^ 8 +
      (521815159537017428242810257415710249505623879/2293497646284800000000000000000000 * (13/2 - r) + 678128926779991999550637746489696863400295159/2293497646284800000000000000000000 * (r - 5)) * (w - 31/32) ^ 13 * (1 - w) ^ 7 +
      (9497619574352258973172441580745624396773187/143343602892800000000000000000000 * (13/2 - r) + 189509700139132335522510786647962390928451/2239743795200000000000000000000 * (r - 5)) * (w - 31/32) ^ 14 * (1 - w) ^ 6 +
      (137855991964997442339575976613612528521531/8958975180800000000000000000000 * (13/2 - r) + 174452740112152786623721357332814415655183/8958975180800000000000000000000 * (r - 5)) * (w - 31/32) ^ 15 * (1 - w) ^ 5 +
      (3169497301358034297528850950464897189769/1119871897600000000000000000000 * (13/2 - r) + 797840722331190784235960828859028383993/223974379520000000000000000000 * (r - 5)) * (w - 31/32) ^ 16 * (1 - w) ^ 4 +
      (704591200461672781576054129355625237/1749799840000000000000000000 * (13/2 - r) + 2203151886046218417075771528777115197/4374499600000000000000000000 * (r - 5)) * (w - 31/32) ^ 17 * (1 - w) ^ 3 +
      (11427156737143329998508698556471501/273406225000000000000000000 * (13/2 - r) + 113087784477902780707770235453020873/2187249800000000000000000000 * (r - 5)) * (w - 31/32) ^ 18 * (1 - w) ^ 2 +
      (23520789419888627462281931672679/8543944531250000000000000 * (13/2 - r) + 114676882056786760621992992522367/34175778125000000000000000 * (r - 5)) * (w - 31/32) ^ 19 * (1 - w) ^ 1 +
      (1588824769670620099947/19531250000000000 * (13/2 - r) + 19159240130086016299311/195312500000000000 * (r - 5)) * (w - 31/32) ^ 20 * (1 - w) ^ 0 := by
  simp only [RPW4]
  ring

lemma RPW4_p5 {w r : ℝ} (h0 : 31/32 ≤ w) (h1 : w ≤ 1) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ RPW4 w r := by
  have hp : (0 : ℝ) < (1/32) ^ 20 * (3/2) := by norm_num
  have hx : 0 ≤ w - 31/32 := by linarith
  have hy : 0 ≤ 1 - w := by linarith
  have hu : 0 ≤ 13/2 - r := by linarith
  have hv : 0 ≤ r - 5 := by linarith
  have hR : 0 ≤ RPW4 w r * ((1/32) ^ 20 * (3/2)) := by
    rw [RPW4_c5 w r]
    generalize w - 31/32 = x at *
    generalize 1 - w = y at *
    generalize 13/2 - r = u at *
    generalize r - 5 = v at *
    positivity
  exact nonneg_of_mul_nonneg_left hR hp

lemma RPW4_nonneg {w r : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1) (hr1 : 5 ≤ r) (hr2 : r ≤ 13/2) :
    0 ≤ RPW4 w r := by
  rcases le_total w (1/2) with hw0 | hw0
  · exact RPW4_p0 h0 hw0 hr1 hr2
  rcases le_total w (3/4) with hw1 | hw1
  · exact RPW4_p1 hw0 hw1 hr1 hr2
  rcases le_total w (7/8) with hw2 | hw2
  · exact RPW4_p2 hw1 hw2 hr1 hr2
  rcases le_total w (15/16) with hw3 | hw3
  · exact RPW4_p3 hw2 hw3 hr1 hr2
  rcases le_total w (31/32) with hw4 | hw4
  · exact RPW4_p4 hw3 hw4 hr1 hr2
  exact RPW4_p5 hw4 h1 hr1 hr2


lemma gvW4_nonneg : NonnegL gvW4 := by
  intro c hc
  simp only [gvW4, List.mem_cons, List.not_mem_nil, or_false] at hc
  rcases hc with rfl | rfl | rfl | rfl <;> norm_num

lemma gvW4_pos : 0 < pl gvW4 0 := by
  simp only [pl, gvW4]
  norm_num

lemma p0W4_eq : ∀ T, pl p0W4 T = T * (GV gvW4 T + (1 - T ^ 2) * dpl gvW4 (1 - T ^ 2)) := by
  intro T
  simp only [pl, dpl, GV, p0W4, gvW4]
  ring

lemma p1W4_eq : ∀ T, pl p1W4 T = (dpl p0W4 T * GV gvW4 T - (((0 : ℕ) : ℝ) + 1) * pl p0W4 T
    * (dpl gvW4 (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2) := by
  intro T
  simp only [pl, dpl, GV, p0W4, p1W4, gvW4]
  push_cast
  ring

lemma p2W4_eq : ∀ T, pl p2W4 T = (dpl p1W4 T * GV gvW4 T - (((0 + 1 : ℕ) : ℝ) + 1) * pl p1W4 T
    * (dpl gvW4 (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2) := by
  intro T
  simp only [pl, dpl, GV, p1W4, p2W4, gvW4]
  push_cast
  ring

lemma p3W4_eq : ∀ T, pl p3W4 T = (dpl p2W4 T * GV gvW4 T - (((0 + 1 + 1 : ℕ) : ℝ) + 1) * pl p2W4 T
    * (dpl gvW4 (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2) := by
  intro T
  simp only [pl, dpl, GV, p2W4, p3W4, gvW4]
  push_cast
  ring

lemma derivsW4 {σ : ℝ} (hσ : 0 < σ) :
    hub (aV σ hW4 gvW4) = (fun t => (hW4 / σ) ^ 1 * (pl p0W4 (Th (hW4 / σ) t)
      / GV gvW4 (Th (hW4 / σ) t) ^ (0 + 1))) ∧
    deriv (hub (aV σ hW4 gvW4)) = (fun t => (hW4 / σ) ^ (1 + 1) * (pl p1W4 (Th (hW4 / σ) t)
      / GV gvW4 (Th (hW4 / σ) t) ^ (0 + 1 + 1))) ∧
    deriv (deriv (hub (aV σ hW4 gvW4))) = (fun t => (hW4 / σ) ^ (1 + 1 + 1) *
      (pl p2W4 (Th (hW4 / σ) t) / GV gvW4 (Th (hW4 / σ) t) ^ (0 + 1 + 1 + 1))) ∧
    deriv (deriv (deriv (hub (aV σ hW4 gvW4)))) = (fun t => (hW4 / σ) ^ (1 + 1 + 1 + 1) *
      (pl p3W4 (Th (hW4 / σ) t) / GV gvW4 (Th (hW4 / σ) t) ^ (0 + 1 + 1 + 1 + 1))) := by
  have hh : 0 < hW4 := by norm_num [hW4]
  have e0 := hub_aV gvW4_nonneg gvW4_pos hσ hh p0W4 p0W4_eq
  have e1 := deriv_ratGV gvW4_nonneg gvW4_pos p0W4 p1W4 1 0 (hW4 / σ) p1W4_eq
  have e2 := deriv_ratGV gvW4_nonneg gvW4_pos p1W4 p2W4 (1 + 1) (0 + 1) (hW4 / σ) p2W4_eq
  have e3 := deriv_ratGV gvW4_nonneg gvW4_pos p2W4 p3W4 (1 + 1 + 1) (0 + 1 + 1) (hW4 / σ)
    p3W4_eq
  refine ⟨e0, ?_, ?_, ?_⟩
  · rw [e0, e1]
  · rw [e0, e1, e2]
  · rw [e0, e1, e2, e3]

lemma NW4_eq {σ : ℝ} (hσ : 0 < σ) (r t : ℝ) :
    rhoO (-σ ^ 2) (r * -σ ^ 2) (aV σ hW4 gvW4) t + pO (-σ ^ 2) (r * -σ ^ 2) (aV σ hW4 gvW4) t
      = (hW4 / σ) ^ 2 * ((1 - Th (hW4 / σ) t ^ 2) * NPW4 (Th (hW4 / σ) t ^ 2) r
        / GV gvW4 (Th (hW4 / σ) t) ^ 4) := by
  have hh : 0 < hW4 := by norm_num [hW4]
  obtain ⟨e0, e1, e2, e3⟩ := derivsW4 hσ
  have hG := GV_pos gvW4_nonneg gvW4_pos (hW4 / σ) t
  simp only [rhoO, pO, rhoEO, pEO, h1O1, h1O, h3O]
  rw [e3, e2, e1, e0, u_aV gvW4_nonneg gvW4_pos hσ hh t]
  clear e0 e1 e2 e3
  beta_reduce
  simp only [Nat.reduceAdd, zero_add, pow_one]
  generalize Th (hW4 / σ) t = T at *
  simp only [plE_p0W4, plE_p1W4, plE_p2W4, plE_p3W4] at *
  generalize hGT : GV gvW4 T = G at *
  have hσ' := hσ.ne'
  have hG' := hG.ne'
  simp only [hW4, NPW4]
  field_simp
  subst hGT
  rw [GVE_W4]
  ring

lemma RW4_eq {σ : ℝ} (hσ : 0 < σ) (r t : ℝ) :
    rhoO (-σ ^ 2) (r * -σ ^ 2) (aV σ hW4 gvW4) t
      = (hW4 / σ) ^ 2 * (RPW4 (Th (hW4 / σ) t ^ 2) r / GV gvW4 (Th (hW4 / σ) t) ^ 4) := by
  have hh : 0 < hW4 := by norm_num [hW4]
  obtain ⟨e0, e1, e2, e3⟩ := derivsW4 hσ
  have hG := GV_pos gvW4_nonneg gvW4_pos (hW4 / σ) t
  simp only [rhoO, rhoEO, h1O1]
  rw [e2, e1, e0, u_aV gvW4_nonneg gvW4_pos hσ hh t]
  clear e0 e1 e2 e3
  beta_reduce
  simp only [Nat.reduceAdd, zero_add, pow_one]
  generalize Th (hW4 / σ) t = T at *
  simp only [plE_p0W4, plE_p1W4, plE_p2W4] at *
  generalize hGT : GV gvW4 T = G at *
  have hσ' := hσ.ne'
  have hG' := hG.ne'
  simp only [hW4, RPW4]
  field_simp
  subst hGT
  rw [GVE_W4]
  ring

/-! ### Z. The open-bounce witness: assembly -/

lemma contDiff_pl (l : List ℝ) : ContDiff ℝ ∞ (pl l) := by
  induction l with
  | nil => exact (contDiff_const : ContDiff ℝ ∞ (fun _ : ℝ => (0 : ℝ)))
  | cons c cs ih =>
    change ContDiff ℝ ∞ (fun x => c + x * pl cs x)
    exact contDiff_const.add (contDiff_id.mul ih)

lemma dpl_abs_le (l : List ℝ) {x : ℝ} (hx : |x| ≤ 1) : |dpl l x| ≤ dpl (l.map abs) 1 := by
  induction l with
  | nil => simp [dpl]
  | cons c cs ih =>
    simp only [dpl, List.map_cons, one_mul]
    have h1 := pl_abs_le cs hx
    calc |pl cs x + x * dpl cs x| ≤ |pl cs x| + |x| * |dpl cs x| := by
          rw [← abs_mul]; exact abs_add_le _ _
      _ ≤ pl (cs.map abs) 1 + 1 * dpl (cs.map abs) 1 := by
          gcongr
      _ = pl (cs.map abs) 1 + dpl (cs.map abs) 1 := by ring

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

theorem bounce_counter {gv p0 p1 : List ℝ} (hgv : NonnegL gv) (hg0 : 0 < pl gv 0)
    {σ h α β : ℝ} (hσ : 0 < σ) (hh : 0 < h)
    (hp0 : ∀ T, pl p0 T = T * (GV gv T + (1 - T ^ 2) * dpl gv (1 - T ^ 2)))
    (hp1 : ∀ T, pl p1 T = (dpl p0 T * GV gv T - (((0 : ℕ) : ℝ) + 1) * pl p0 T
      * (dpl gv (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2))
    (hN : ∀ t, 0 ≤ rhoO α β (aV σ h gv) t + pO α β (aV σ h gv) t)
    (hR : ∀ t, 0 ≤ rhoO α β (aV σ h gv) t) :
    ¬ MC (T_anomW α β) A_gh := by
  set k := h / σ with hkdef
  have hk : 0 < k := div_pos hh hσ
  set a := aV σ h gv with hadef
  have hpos : ∀ t, 0 < a t := aV_pos hgv hg0 hσ hh
  have hGpos : ∀ t, 0 < GV gv (Th k t) := GV_pos hgv hg0 k
  have hGle : ∀ t, GV gv (Th k t) ≤ pl gv 1 := GV_le hgv k
  have hGge : ∀ t, pl gv 0 ≤ GV gv (Th k t) := fun t =>
    pl_mono hgv le_rfl (by nlinarith [Th_sq_lt k t])
  set Gs := pl gv 1 with hGsdef
  have hGs : 0 < Gs := lt_of_lt_of_le (hGpos 0) (hGle 0)
  have ha : ContDiff ℝ ∞ a := by
    have hG : ContDiff ℝ ∞ (fun t => GV gv (Th k t)) :=
      (contDiff_pl gv).comp (contDiff_const.sub ((contDiff_Th k).pow 2))
    exact (contDiff_const.mul (contDiff_cosh_mul k)).div (hG.sqrt fun t => (hGpos t).ne')
      (fun t => (Real.sqrt_pos.mpr (hGpos t)).ne')
  set m0 := σ / Real.sqrt Gs with hm0def
  have hsGs : 0 < Real.sqrt Gs := Real.sqrt_pos.mpr hGs
  have hm0 : 0 < m0 := div_pos hσ hsGs
  have hlow : ∀ t, σ * Real.cosh (k * t) / Real.sqrt Gs ≤ a t := fun t => by
    have hs1 : Real.sqrt (GV gv (Th k t)) ≤ Real.sqrt Gs := Real.sqrt_le_sqrt (hGle t)
    have hs0 : 0 < Real.sqrt (GV gv (Th k t)) := Real.sqrt_pos.mpr (hGpos t)
    have hc := Real.cosh_pos (k * t)
    simp only [hadef, aV]
    exact div_le_div_of_nonneg_left (by positivity) hs0 hs1
  have h1 : ∀ t, m0 ≤ a t := fun t => by
    refine le_trans ?_ (hlow t)
    have := Real.one_le_cosh (k * t)
    rw [hm0def]
    gcongr
    nlinarith
  -- Hubble rate and its derivative
  have e0 := hub_aV hgv hg0 hσ hh p0 hp0
  have e1 := deriv_ratGV hgv hg0 p0 p1 1 0 k hp1
  set H : ℝ → ℝ := fun t => k ^ 1 * (pl p0 (Th k t) / GV gv (Th k t) ^ (0 + 1)) with hHdef
  set H1 : ℝ → ℝ := fun t => k ^ (1 + 1) * (pl p1 (Th k t) / GV gv (Th k t) ^ (0 + 1 + 1))
    with hH1def
  have hda : ∀ t, HasDerivAt a (H t * a t) t := fun t => by
    refine (hasDerivAt_aV hgv hg0 hσ hh t).congr_deriv ?_
    have hG := (hGpos t).ne'
    simp only [hHdef, hp0, pow_one, zero_add, hkdef, hadef]
    field_simp
    try ring
  have hH : ∀ t, HasDerivAt H (H1 t) t := fun t => by
    refine (hasDerivAt_ratGV hgv hg0 p0 1 0 k t).congr_deriv ?_
    simp only [hH1def, hp1]
  have hH1c : Continuous H1 := by
    have hT := contDiff_Th k
    have hP := ((contDiff_pl p1).comp hT).continuous
    have hG : Continuous (fun t => GV gv (Th k t)) :=
      ((contDiff_pl gv).comp (contDiff_const.sub (hT.pow 2))).continuous
    exact continuous_const.mul (hP.div (hG.pow _) (fun t => pow_ne_zero _ (hGpos t).ne'))
  set CP := pl (p0.map abs) 1 with hCP
  have hHb : ∀ t, |H t| ≤ k * CP / pl gv 0 := fun t => by
    have hT := Th_abs k t
    have hb := pl_abs_le p0 hT
    have hG := hGpos t
    have hg := hGge t
    simp only [hHdef, pow_one, zero_add, abs_mul, abs_div, abs_of_pos hk, abs_of_pos hG]
    rw [mul_div_assoc]
    apply mul_le_mul_of_nonneg_left _ hk.le
    rw [div_le_div_iff₀ hG hg0]
    have := abs_nonneg (pl p0 (Th k t))
    nlinarith [mul_le_mul hb hg hg0.le (le_trans (abs_nonneg _) hb)]
  have hatop : Filter.Tendsto a Filter.atTop Filter.atTop := by
    refine Filter.tendsto_atTop_mono (fun t => le_trans ?_ (hlow t)) (f := fun t =>
      σ / Real.sqrt Gs / 2 * Real.exp (k * t)) ?_
    · have := (cosh_ge_exp_half (k * t)).1
      have hc : 0 < σ / Real.sqrt Gs := by positivity
      calc σ / Real.sqrt Gs / 2 * Real.exp (k * t) = σ / Real.sqrt Gs * (Real.exp (k * t) / 2) := by
            ring
        _ ≤ σ / Real.sqrt Gs * Real.cosh (k * t) := mul_le_mul_of_nonneg_left this hc.le
        _ = σ * Real.cosh (k * t) / Real.sqrt Gs := by ring
    · exact (Real.tendsto_exp_atTop.comp (Filter.tendsto_id.const_mul_atTop hk)).const_mul_atTop
        (by positivity)
  have habot : Filter.Tendsto a Filter.atBot Filter.atTop := by
    refine Filter.tendsto_atTop_mono (fun t => le_trans ?_ (hlow t)) (f := fun t =>
      σ / Real.sqrt Gs / 2 * Real.exp (-(k * t))) ?_
    · have := (cosh_ge_exp_half (k * t)).2
      have hc : 0 < σ / Real.sqrt Gs := by positivity
      calc σ / Real.sqrt Gs / 2 * Real.exp (-(k * t))
            = σ / Real.sqrt Gs * (Real.exp (-(k * t)) / 2) := by ring
        _ ≤ σ / Real.sqrt Gs * Real.cosh (k * t) := mul_le_mul_of_nonneg_left this hc.le
        _ = σ * Real.cosh (k * t) / Real.sqrt Gs := by ring
    · have h2 : Filter.Tendsto (fun t => -(k * t)) Filter.atBot Filter.atTop :=
        Filter.tendsto_neg_atBot_atTop.comp (Filter.tendsto_id.const_mul_atBot hk)
      exact (Real.tendsto_exp_atTop.comp h2).const_mul_atTop (by positivity)
  -- the majorant of `Ḣ + 1/a²`
  set CB := dpl (p0.map abs) 1 * Gs + CP * (dpl gv 1 * 2) with hCB
  set CY := k ^ 2 * CB / pl gv 0 ^ 2 + Gs / σ ^ 2 with hCY
  set M := 2 * CY / (k * m0) with hM
  have hCB0 : 0 ≤ CB := by
    have := dpl_nonneg hgv zero_le_one
    have : 0 ≤ CP := le_trans (abs_nonneg _) (pl_abs_le p0 (by norm_num : |(0:ℝ)| ≤ 1))
    have : 0 ≤ dpl (p0.map abs) 1 := le_trans (abs_nonneg _) (dpl_abs_le p0 (by norm_num : |(0:ℝ)| ≤ 1))
    positivity
  have hCY0 : 0 ≤ CY := by positivity
  have hM0 : 0 ≤ M := by positivity
  have hY : ∀ t, |H1 t + 1 / a t ^ 2| ≤ (1 - Th k t ^ 2) * CY := fun t => by
    have hT := Th_abs k t
    have hT2 := Th_sq_lt k t
    have hG := hGpos t
    have hg := hGge t
    have hGl := hGle t
    have hu := u_aV hgv hg0 hσ hh t
    have hv0 : 0 ≤ 1 - Th k t ^ 2 := by linarith
    have hv1 : 1 - Th k t ^ 2 ≤ 1 := by nlinarith [sq_nonneg (Th k t)]
    set T := Th k t with hTdef
    set G := GV gv T with hGdef
    have hB : |dpl p0 T * G - (((0 : ℕ) : ℝ) + 1) * pl p0 T * (dpl gv (1 - T ^ 2) * (-2 * T))|
        ≤ CB := by
      have b1 := dpl_abs_le p0 hT
      have b2 := pl_abs_le p0 hT
      have b3 : dpl gv (1 - T ^ 2) ≤ dpl gv 1 := dpl_mono hgv hv0 hv1
      have b4 : 0 ≤ dpl gv (1 - T ^ 2) := dpl_nonneg hgv hv0
      push_cast
      calc |dpl p0 T * G - (0 + 1) * pl p0 T * (dpl gv (1 - T ^ 2) * (-2 * T))|
          ≤ |dpl p0 T| * G + |pl p0 T| * (dpl gv (1 - T ^ 2) * (2 * |T|)) := by
            have e : |dpl p0 T * G - (0 + 1) * pl p0 T * (dpl gv (1 - T ^ 2) * (-2 * T))|
                = |dpl p0 T * G + pl p0 T * (dpl gv (1 - T ^ 2) * (2 * T))| := by ring_nf
            rw [e]
            refine (abs_add_le _ _).trans ?_
            rw [abs_mul, abs_mul, abs_mul, abs_mul, abs_of_pos hG, abs_of_nonneg b4]
            norm_num
        _ ≤ dpl (p0.map abs) 1 * Gs + CP * (dpl gv 1 * 2) := by
            have hTa := abs_nonneg T
            have : |pl p0 T| * (dpl gv (1 - T ^ 2) * (2 * |T|)) ≤ CP * (dpl gv 1 * 2) := by
              have h5 : dpl gv (1 - T ^ 2) * (2 * |T|) ≤ dpl gv 1 * 2 := by nlinarith
              exact mul_le_mul b2 h5 (by positivity) (le_trans (abs_nonneg _) b2)
            have : |dpl p0 T| * G ≤ dpl (p0.map abs) 1 * Gs :=
              mul_le_mul b1 hGl hG.le (le_trans (abs_nonneg _) b1)
            linarith
    have eH1 : H1 t = k ^ 2 * ((dpl p0 T * G - (((0 : ℕ) : ℝ) + 1) * pl p0 T
        * (dpl gv (1 - T ^ 2) * (-2 * T))) * (1 - T ^ 2)) / G ^ 2 := by
      simp only [hH1def]
      rw [hp1 T]
      try simp only [← hGdef]
      ring
    rw [eH1, hu]
    set B := dpl p0 T * G - (((0 : ℕ) : ℝ) + 1) * pl p0 T * (dpl gv (1 - T ^ 2) * (-2 * T))
    have e : k ^ 2 * (B * (1 - T ^ 2)) / G ^ 2 + (1 - T ^ 2) * G / σ ^ 2
        = (1 - T ^ 2) * (k ^ 2 * B / G ^ 2 + G / σ ^ 2) := by ring
    rw [e, abs_mul, abs_of_nonneg hv0]
    apply mul_le_mul_of_nonneg_left _ hv0
    refine (abs_add_le _ _).trans ?_
    rw [abs_of_pos (by positivity : 0 < G / σ ^ 2), abs_div, abs_mul, abs_of_pos (by positivity :
      (0:ℝ) < k ^ 2), abs_of_pos (by positivity : (0:ℝ) < G ^ 2)]
    have i1 : k ^ 2 * |B| / G ^ 2 ≤ k ^ 2 * CB / pl gv 0 ^ 2 := by
      apply div_le_div₀ (by positivity) (mul_le_mul_of_nonneg_left hB (by positivity))
        (by positivity) (pow_le_pow_left₀ hg0.le hg 2)
    have i2 : G / σ ^ 2 ≤ Gs / σ ^ 2 := div_le_div_of_nonneg_right hGl (by positivity)
    linarith
  set Q : ℝ → ℝ := fun t => M * Th k t with hQdef
  set q : ℝ → ℝ := fun t => M * (k * (1 - Th k t ^ 2)) with hqdef
  have hQ : ∀ t, HasDerivAt Q (q t) t := fun t => (hasDerivAt_Th k t).const_mul M
  have hQb : ∀ t, |Q t| ≤ M := fun t => by
    simp only [hQdef, abs_mul, abs_of_nonneg hM0]
    have := Th_abs k t
    nlinarith
  have hdom : ∀ t, 2 * |H1 t + 1 / a t ^ 2| ≤ q t * a t := fun t => by
    have hv0 : 0 ≤ 1 - Th k t ^ 2 := by linarith [Th_sq_lt k t]
    have h2 := hY t
    have h3 := h1 t
    have e : q t * a t = 2 * CY * (1 - Th k t ^ 2) * (a t / m0) := by
      simp only [hqdef, hM]
      field_simp
    rw [e]
    have h4 : 1 ≤ a t / m0 := by rw [le_div_iff₀ hm0]; linarith
    nlinarith [mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) hCY0) hv0]
  -- the null ray, conformal time, achronality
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
  have hmem := ein_horo_mem_anomW ha hpos hconf hN hR
  have hd1 : deriv (hub a) = H1 := by rw [e0, e1]
  have hal : along (Ein (horo a)) (fun l => ![τ l, ∫ s in (0:ℝ)..(τ l), 1 / a s, 0, 0])
      = fun l => -2 * (H1 (τ l) + 1 / a (τ l) ^ 2) / a (τ l) ^ 2 := by
    funext l
    rw [along_ein_curveO ha hpos hτ hξ l, hd1]
  obtain ⟨hint, hneg⟩ := anec_neg_bounce hm0 h1 hda hH hH1c hHb hatop habot hQ hQb hdom hτ htop hbot
  intro hMC
  have := hMC (horo a) (Ein (horo a)) _ (isSpacetime_horo ha hpos) hmem (fun x i j => rfl)
    (cauchyTime_horo hm0 h1) (geodesic_curveO ha hpos hτ hξ) (null_curveO hpos hτ hξ)
    (achronal_horo hpos hη hLip (τ := τ) (ξ := fun l => ∫ s in (0:ℝ)..(τ l), 1 / a s)
      (fun l => rfl))
    (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

lemma window_W1 {σ r : ℝ} (hσ : 0 < σ) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) :
    ¬ MC (T_anomW (-σ ^ 2) (r * -σ ^ 2)) A_gh := by
  have hh : 0 < hW1 := by norm_num [hW1]
  refine bounce_counter gvW1_nonneg gvW1_pos hσ hh p0W1_eq p1W1_eq (fun t => ?_) (fun t => ?_)
  · rw [NW1_eq hσ r t]
    have hT := Th_sq_lt (hW1 / σ) t
    have hG := GV_pos gvW1_nonneg gvW1_pos (hW1 / σ) t
    have hP := NPW1_nonneg (sq_nonneg (Th (hW1 / σ) t)) hT.le hr1 hr2
    have hv : 0 ≤ 1 - Th (hW1 / σ) t ^ 2 := by linarith
    positivity
  · rw [RW1_eq hσ r t]
    have hT := Th_sq_lt (hW1 / σ) t
    have hG := GV_pos gvW1_nonneg gvW1_pos (hW1 / σ) t
    have hP := RPW1_nonneg (sq_nonneg (Th (hW1 / σ) t)) hT.le hr1 hr2
    positivity

lemma window_W2 {σ r : ℝ} (hσ : 0 < σ) (hr1 : 2 ≤ r) (hr2 : r ≤ 7 / 2) :
    ¬ MC (T_anomW (-σ ^ 2) (r * -σ ^ 2)) A_gh := by
  have hh : 0 < hW2 := by norm_num [hW2]
  refine bounce_counter gvW2_nonneg gvW2_pos hσ hh p0W2_eq p1W2_eq (fun t => ?_) (fun t => ?_)
  · rw [NW2_eq hσ r t]
    have hT := Th_sq_lt (hW2 / σ) t
    have hG := GV_pos gvW2_nonneg gvW2_pos (hW2 / σ) t
    have hP := NPW2_nonneg (sq_nonneg (Th (hW2 / σ) t)) hT.le hr1 hr2
    have hv : 0 ≤ 1 - Th (hW2 / σ) t ^ 2 := by linarith
    positivity
  · rw [RW2_eq hσ r t]
    have hT := Th_sq_lt (hW2 / σ) t
    have hG := GV_pos gvW2_nonneg gvW2_pos (hW2 / σ) t
    have hP := RPW2_nonneg (sq_nonneg (Th (hW2 / σ) t)) hT.le hr1 hr2
    positivity

lemma window_W3 {σ r : ℝ} (hσ : 0 < σ) (hr1 : 7 / 2 ≤ r) (hr2 : r ≤ 5) :
    ¬ MC (T_anomW (-σ ^ 2) (r * -σ ^ 2)) A_gh := by
  have hh : 0 < hW3 := by norm_num [hW3]
  refine bounce_counter gvW3_nonneg gvW3_pos hσ hh p0W3_eq p1W3_eq (fun t => ?_) (fun t => ?_)
  · rw [NW3_eq hσ r t]
    have hT := Th_sq_lt (hW3 / σ) t
    have hG := GV_pos gvW3_nonneg gvW3_pos (hW3 / σ) t
    have hP := NPW3_nonneg (sq_nonneg (Th (hW3 / σ) t)) hT.le hr1 hr2
    have hv : 0 ≤ 1 - Th (hW3 / σ) t ^ 2 := by linarith
    positivity
  · rw [RW3_eq hσ r t]
    have hT := Th_sq_lt (hW3 / σ) t
    have hG := GV_pos gvW3_nonneg gvW3_pos (hW3 / σ) t
    have hP := RPW3_nonneg (sq_nonneg (Th (hW3 / σ) t)) hT.le hr1 hr2
    positivity

lemma window_W4 {σ r : ℝ} (hσ : 0 < σ) (hr1 : 5 ≤ r) (hr2 : r ≤ 13 / 2) :
    ¬ MC (T_anomW (-σ ^ 2) (r * -σ ^ 2)) A_gh := by
  have hh : 0 < hW4 := by norm_num [hW4]
  refine bounce_counter gvW4_nonneg gvW4_pos hσ hh p0W4_eq p1W4_eq (fun t => ?_) (fun t => ?_)
  · rw [NW4_eq hσ r t]
    have hT := Th_sq_lt (hW4 / σ) t
    have hG := GV_pos gvW4_nonneg gvW4_pos (hW4 / σ) t
    have hP := NPW4_nonneg (sq_nonneg (Th (hW4 / σ) t)) hT.le hr1 hr2
    have hv : 0 ≤ 1 - Th (hW4 / σ) t ^ 2 := by linarith
    positivity
  · rw [RW4_eq hσ r t]
    have hT := Th_sq_lt (hW4 / σ) t
    have hG := GV_pos gvW4_nonneg gvW4_pos (hW4 / σ) t
    have hP := RPW4_nonneg (sq_nonneg (Th (hW4 / σ) t)) hT.le hr1 hr2
    positivity

/-- **Rung M2 under global hyperbolicity: open-universe witnesses for `α < 0`, `(13/2)α ≤ β ≤ α`.**
For every `α < 0` and every `β` with `(13/2) α ≤ β ≤ α` (that is, `−(13/2)|α| ≤ β ≤ −|α|`, the part
`|β| ≤ (13/2)|α|` of the set `U3 = {α < 0, β ≤ −|α|}`), both the weak-energy law `T_anomW α β` and
the null-energy law `T_anom α β` violate the Master Conjecture on globally hyperbolic charts
(`x 0` a Cauchy time function): `MC[T_anomW α β, A_gh]` and `MC[T_anom α β, A_gh]` are false. -/
theorem m2gh_open_neg :
    (∀ α β : ℝ, α < 0 → 13 / 2 * α ≤ β → β ≤ α → ¬ MC (T_anomW α β) A_gh) ∧
    (∀ α β : ℝ, α < 0 → 13 / 2 * α ≤ β → β ≤ α → ¬ MC (T_anom α β) A_gh) := by
  have key : ∀ α β : ℝ, α < 0 → 13 / 2 * α ≤ β → β ≤ α → ¬ MC (T_anomW α β) A_gh := by
    intro α β hα h1 h2
    have hσ : 0 < Real.sqrt (-α) := Real.sqrt_pos.mpr (by linarith)
    have hsq : Real.sqrt (-α) ^ 2 = -α := Real.sq_sqrt (by linarith)
    have hr1 : 1 ≤ β / α := by rw [le_div_iff_of_neg hα]; linarith
    have hr2 : β / α ≤ 13 / 2 := by rw [div_le_iff_of_neg hα]; linarith
    have hαe : α = -Real.sqrt (-α) ^ 2 := by rw [hsq]; ring
    have hβe : β = β / α * -Real.sqrt (-α) ^ 2 := by
      rw [hsq]
      have : α ≠ 0 := hα.ne
      field_simp
    generalize Real.sqrt (-α) = σ at hσ hαe hβe
    generalize β / α = r at hr1 hr2 hβe
    rw [hβe, hαe]
    rcases le_total r 2 with ha | ha
    · exact window_W1 hσ hr1 ha
    rcases le_total r (7 / 2) with hb | hb
    · exact window_W2 hσ ha hb
    rcases le_total r 5 with hc | hc
    · exact window_W3 hσ hb hc
    · exact window_W4 hσ hc hr2
  exact ⟨key, fun α β hα h1 h2 => not_MC_anom_of_anomW (key α β hα h1 h2)⟩

end MasterConjecture
