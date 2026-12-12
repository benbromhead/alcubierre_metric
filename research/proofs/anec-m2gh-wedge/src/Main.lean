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

variable {τ ξ : ℝ → ℝ} (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l)
  (hξ : ∀ l, HasDerivAt ξ (1 / a (τ l) ^ 2) l)
include hτ hξ

end curve

/-! ### Capstone part 2: the cosh bounce -/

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

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

end

/-! ### E. Static metric: spacetime, conservation, null rays, achronality -/

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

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

/-- `x¹`-factor of the metric components. -/
def gB (b : ℝ → ℝ) (i j : Fin 4) : ℝ → ℝ :=
  fun s => if i = j then (if i = 0 then -(b s ^ 2) else if i = 1 then 1 else b s ^ 2) else 0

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

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

end

/-! ### Closed FRW: diagonal tensors, energy conditions, conservation -/

lemma contDiff_sep {f0 f1 f2 f3 : ℝ → ℝ} (h0 : ContDiff ℝ ∞ f0) (h1 : ContDiff ℝ ∞ f1)
    (h2 : ContDiff ℝ ∞ f2) (h3 : ContDiff ℝ ∞ f3) : ContDiff ℝ ∞ (sep f0 f1 f2 f3) :=
  (((h0.comp (contDiff_coord 0)).mul (h1.comp (contDiff_coord 1))).mul
    (h2.comp (contDiff_coord 2))).mul (h3.comp (contDiff_coord 3))

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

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

lemma deriv_one_fun : deriv (fun _ : ℝ => (1 : ℝ)) = fun _ => 0 := funext fun x => deriv_const x 1

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

/-- `−H1_00` on open FRW. -/
def h1O1 (a : ℝ → ℝ) (s : ℝ) : ℝ :=
  18 * ((1 / a s ^ 2) ^ 2 + 2 * (1 / a s ^ 2) * hub a s ^ 2 + 6 * hub a s ^ 2 * deriv (hub a) s
    + 2 * hub a s * deriv (deriv (hub a)) s - deriv (hub a) s ^ 2)

/-- `H1_ii / g_ii` on open FRW. -/
def h1O (a : ℝ → ℝ) (s : ℝ) : ℝ :=
  -6 * ((1 / a s ^ 2) ^ 2 - 2 * (1 / a s ^ 2) * hub a s ^ 2 - 4 * (1 / a s ^ 2) * deriv (hub a) s
    - 18 * hub a s ^ 2 * deriv (hub a) s - 12 * hub a s * deriv (deriv (hub a)) s
    - 9 * deriv (hub a) s ^ 2 - 2 * deriv (deriv (deriv (hub a))) s)

/-- `H3_ii / g_ii` on open FRW. -/
def h3O (a : ℝ → ℝ) (s : ℝ) : ℝ :=
  (hub a s ^ 2 - 1 / a s ^ 2) * (1 / a s ^ 2 + 3 * hub a s ^ 2 + 4 * deriv (hub a) s)

end

/-! ### Open FRW: diagonal tensors, energy conditions, conservation -/

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

end

/-- Energy density and pressure of the Einstein tensor and of the classical part on open FRW. -/
def rhoEO (a : ℝ → ℝ) (s : ℝ) : ℝ := 3 * (hub a s ^ 2 - 1 / a s ^ 2)

def pEO (a : ℝ → ℝ) (s : ℝ) : ℝ := -(3 * hub a s ^ 2 + 2 * deriv (hub a) s - 1 / a s ^ 2)

def rhoO (α β : ℝ) (a : ℝ → ℝ) (s : ℝ) : ℝ :=
  rhoEO a s - (α / 6 * h1O1 a s + β * (3 * (hub a s ^ 2 - 1 / a s ^ 2) ^ 2))

def pO (α β : ℝ) (a : ℝ → ℝ) (s : ℝ) : ℝ :=
  pEO a s - (-(α / 6) * h1O a s - β * h3O a s)

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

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

end

/-! ### Open FRW: conformal flatness, the null ray, achronality -/

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
  {τ ξ : ℝ → ℝ} (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l)
  (hξ : ∀ l, HasDerivAt ξ (1 / a (τ l) ^ 2) l)
include ha hpos hτ hξ

end

/-! ### The open bounce `a = a₀ cosh(c t)` -/

section
variable {b0 c : ℝ} (hb0 : 0 < b0) (hc : 0 < c)
include hb0 hc

end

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

/-! ### O. The asymptotically Milne open bounce `a = (3/2 + log cosh (μ t))/μ` -/

section
variable {T v : ℝ → ℝ} {μ t : ℝ} (hT : HasDerivAt T (μ * (1 - T t ^ 2)) t)
  (hv : HasDerivAt v (-(T t * v t ^ 2)) t)
include hT hv

lemma hdU0 : HasDerivAt (fun s => (1) * (T s ^ 1 * v s ^ 1))
    ((-1) * (T t ^ 2 * v t ^ 2) + (-μ) * (T t ^ 2 * v t ^ 1) + (μ) * (T t ^ 0 * v t ^ 1)) t := by
  have e : (fun s => (1) * (T s ^ 1 * v s ^ 1)) = (fun s => (1) * (T s * v s)) := funext fun s => by ring
  rw [e]
  exact (((hT.mul hv).const_mul (1))).congr_deriv (by (try simp only [Pi.mul_apply, Pi.pow_apply, Pi.add_apply]); ring)

lemma hdU1 : HasDerivAt (fun s => (-1) * (T s ^ 2 * v s ^ 2) + (-μ) * (T s ^ 2 * v s ^ 1) + (μ) * (T s ^ 0 * v s ^ 1))
    ((2) * (T t ^ 3 * v t ^ 3) + (3*μ) * (T t ^ 3 * v t ^ 2) + (2*μ^2) * (T t ^ 3 * v t ^ 1) + (-3*μ) * (T t ^ 1 * v t ^ 2) + (-2*μ^2) * (T t ^ 1 * v t ^ 1)) t := by
  have e : (fun s => (-1) * (T s ^ 2 * v s ^ 2) + (-μ) * (T s ^ 2 * v s ^ 1) + (μ) * (T s ^ 0 * v s ^ 1)) = (fun s => (-1) * (T s * T s * v s * v s) + (-μ) * (T s * T s * v s) + (μ) * (v s)) := funext fun s => by ring
  rw [e]
  exact (((((((hT.mul hT).mul hv).mul hv).const_mul (-1)).add (((hT.mul hT).mul hv).const_mul (-μ))).add (hv.const_mul (μ)))).congr_deriv (by (try simp only [Pi.mul_apply, Pi.pow_apply, Pi.add_apply]); ring)

lemma hdU2 : HasDerivAt (fun s => (2) * (T s ^ 3 * v s ^ 3) + (3*μ) * (T s ^ 3 * v s ^ 2) + (2*μ^2) * (T s ^ 3 * v s ^ 1) + (-3*μ) * (T s ^ 1 * v s ^ 2) + (-2*μ^2) * (T s ^ 1 * v s ^ 1))
    ((-6) * (T t ^ 4 * v t ^ 4) + (-12*μ) * (T t ^ 4 * v t ^ 3) + (-11*μ^2) * (T t ^ 4 * v t ^ 2) + (-6*μ^3) * (T t ^ 4 * v t ^ 1) + (12*μ) * (T t ^ 2 * v t ^ 3) + (14*μ^2) * (T t ^ 2 * v t ^ 2) + (8*μ^3) * (T t ^ 2 * v t ^ 1) + (-3*μ^2) * (T t ^ 0 * v t ^ 2) + (-2*μ^3) * (T t ^ 0 * v t ^ 1)) t := by
  have e : (fun s => (2) * (T s ^ 3 * v s ^ 3) + (3*μ) * (T s ^ 3 * v s ^ 2) + (2*μ^2) * (T s ^ 3 * v s ^ 1) + (-3*μ) * (T s ^ 1 * v s ^ 2) + (-2*μ^2) * (T s ^ 1 * v s ^ 1)) = (fun s => (2) * (T s * T s * T s * v s * v s * v s) + (3*μ) * (T s * T s * T s * v s * v s) + (2*μ^2) * (T s * T s * T s * v s) + (-3*μ) * (T s * v s * v s) + (-2*μ^2) * (T s * v s)) := funext fun s => by ring
  rw [e]
  exact (((((((((((hT.mul hT).mul hT).mul hv).mul hv).mul hv).const_mul (2)).add (((((hT.mul hT).mul hT).mul hv).mul hv).const_mul (3*μ))).add ((((hT.mul hT).mul hT).mul hv).const_mul (2*μ^2))).add (((hT.mul hv).mul hv).const_mul (-3*μ))).add ((hT.mul hv).const_mul (-2*μ^2)))).congr_deriv (by (try simp only [Pi.mul_apply, Pi.pow_apply, Pi.add_apply]); ring)

end
def PU0 (μ T v : ℝ) : ℝ := (1) * (T ^ 1 * v ^ 1)
def PU1 (μ T v : ℝ) : ℝ := (-1) * (T ^ 2 * v ^ 2) + (-μ) * (T ^ 2 * v ^ 1) + (μ) * (T ^ 0 * v ^ 1)
def PU2 (μ T v : ℝ) : ℝ := (2) * (T ^ 3 * v ^ 3) + (3*μ) * (T ^ 3 * v ^ 2) + (2*μ^2) * (T ^ 3 * v ^ 1) + (-3*μ) * (T ^ 1 * v ^ 2) + (-2*μ^2) * (T ^ 1 * v ^ 1)
def PU3 (μ T v : ℝ) : ℝ := (-6) * (T ^ 4 * v ^ 4) + (-12*μ) * (T ^ 4 * v ^ 3) + (-11*μ^2) * (T ^ 4 * v ^ 2) + (-6*μ^3) * (T ^ 4 * v ^ 1) + (12*μ) * (T ^ 2 * v ^ 3) + (14*μ^2) * (T ^ 2 * v ^ 2) + (8*μ^3) * (T ^ 2 * v ^ 1) + (-3*μ^2) * (T ^ 0 * v ^ 2) + (-2*μ^3) * (T ^ 0 * v ^ 1)

/-- The profile `a(t) = (3/2 + log cosh (μ t))/μ`. -/
def aU (μ : ℝ) : ℝ → ℝ := fun t => (3 / 2 + Real.log (Real.cosh (μ * t))) / μ

/-- The polynomial `(ρ + p) μ⁻² z⁴ / (2 S)` of the classical part, `z = μ a`. -/
def QU (α β μ T z : ℝ) : ℝ :=
  T ^ 2 * (6 * α * μ ^ 2 * z ^ 3 - α * μ ^ 2 * z ^ 2 - 9 * α * μ ^ 2 * z - 6 * α * μ ^ 2
      + 2 * β * μ ^ 2 * z + 2 * β * μ ^ 2)
    - 2 * α * μ ^ 2 * z ^ 3 + 3 * α * μ ^ 2 * z ^ 2 + 2 * α * μ ^ 2 * z - 2 * α * μ ^ 2
    - 2 * β * μ ^ 2 * z - 2 * β * μ ^ 2 - z ^ 3 - z ^ 2

/-- The polynomial `ρ μ⁻² z⁴ / (3 S)` of the classical part. -/
def RU (α β μ T z : ℝ) : ℝ :=
  T ^ 2 * (3 * α * μ ^ 2 * z ^ 2 - 2 * α * μ ^ 2 * z - 3 * α * μ ^ 2 + β * μ ^ 2)
    + α * μ ^ 2 * z ^ 2 - α * μ ^ 2 - β * μ ^ 2 - z ^ 2

lemma logcosh_nonneg (x : ℝ) : 0 ≤ Real.log (Real.cosh x) :=
  Real.log_nonneg (Real.one_le_cosh x)

section
variable {μ : ℝ} (hμ : 0 < μ)
include hμ

lemma aU_ge (t : ℝ) : 3 / (2 * μ) ≤ aU μ t := by
  rw [← div_div]
  exact div_le_div_of_nonneg_right (by linarith [logcosh_nonneg (μ * t)]) hμ.le

lemma aU_pos (t : ℝ) : 0 < aU μ t :=
  lt_of_lt_of_le (by positivity) (aU_ge hμ t)

omit hμ in
lemma aU_contDiff : ContDiff ℝ ∞ (aU μ) :=
  (contDiff_const.add ((Real.contDiff_cosh.comp (contDiff_const.mul contDiff_id)).log
    fun t => (Real.cosh_pos _).ne')).div_const μ

lemma hasDerivAt_aU (t : ℝ) : HasDerivAt (aU μ) (Th μ t) t := by
  have h2 := (((hasDerivAt_cosh_mul μ t).log (Real.cosh_pos _).ne').const_add (3 / 2)).div_const μ
  refine h2.congr_deriv ?_
  have hc : Real.cosh (μ * t) ≠ 0 := (Real.cosh_pos _).ne'
  unfold Th
  field_simp

lemma hasDerivAt_vU (t : ℝ) :
    HasDerivAt (fun s => 1 / aU μ s) (-(Th μ t * (1 / aU μ t) ^ 2)) t := by
  have ha := aU_pos hμ t
  refine ((hasDerivAt_const t (1:ℝ)).div (hasDerivAt_aU hμ t) ha.ne').congr_deriv ?_
  field_simp
  ring

lemma hub_aU : hub (aU μ) = fun s => PU0 μ (Th μ s) (1 / aU μ s) := by
  funext s
  simp only [hub, PU0, (hasDerivAt_aU hμ s).deriv]
  ring

lemma dU1 : deriv (fun s => PU0 μ (Th μ s) (1 / aU μ s)) =
    fun t => PU1 μ (Th μ t) (1 / aU μ t) :=
  funext fun t => (hdU0 (hasDerivAt_Th μ t) (hasDerivAt_vU hμ t)).deriv

lemma dU2 : deriv (fun s => PU1 μ (Th μ s) (1 / aU μ s)) =
    fun t => PU2 μ (Th μ t) (1 / aU μ t) :=
  funext fun t => (hdU1 (hasDerivAt_Th μ t) (hasDerivAt_vU hμ t)).deriv

lemma dU3 : deriv (fun s => PU2 μ (Th μ s) (1 / aU μ s)) =
    fun t => PU3 μ (Th μ t) (1 / aU μ t) :=
  funext fun t => (hdU2 (hasDerivAt_Th μ t) (hasDerivAt_vU hμ t)).deriv

lemma NU_eq (α β t : ℝ) : rhoO α β (aU μ) t + pO α β (aU μ) t =
    2 * μ ^ 2 * (1 - Th μ t ^ 2) * QU α β μ (Th μ t) (μ * aU μ t) / (μ * aU μ t) ^ 4 := by
  have ha := (aU_pos hμ t).ne'
  have hm := hμ.ne'
  simp only [rhoO, pO, rhoEO, pEO, h1O1, h1O, h3O, hub_aU hμ]
  simp only [dU1 hμ]
  simp only [dU2 hμ]
  simp only [dU3 hμ]
  simp only [PU0, PU1, PU2, PU3, QU]
  field_simp
  ring

lemma RU_eq (α β t : ℝ) : rhoO α β (aU μ) t =
    3 * μ ^ 2 * (1 - Th μ t ^ 2) * RU α β μ (Th μ t) (μ * aU μ t) / (μ * aU μ t) ^ 4 := by
  have ha := (aU_pos hμ t).ne'
  have hm := hμ.ne'
  simp only [rhoO, rhoEO, h1O1, hub_aU hμ]
  simp only [dU1 hμ]
  simp only [dU2 hμ]
  simp only [PU0, PU1, PU2, RU]
  field_simp
  ring

lemma YU_eq (t : ℝ) : deriv (hub (aU μ)) t + 1 / aU μ t ^ 2 =
    (1 - Th μ t ^ 2) * (1 / aU μ t) * (μ + 1 / aU μ t) := by
  rw [hub_aU hμ, dU1 hμ]
  simp only [PU1]
  ring

end

/-! ### P. The sign of the classical part (scalar inequalities) -/

lemma QU_nonneg {α β μ T S E w : ℝ} (hα : α * μ ^ 2 = 8) (hβ : β ≤ 0) (hw : 0 ≤ w)
    (hT : T ^ 2 = 1 - S) (hSE : S * E ^ 2 = 1) (hE1 : 1 + w + w ^ 2 / 2 ≤ E)
    (hE2 : E * (1 - w) ≤ 1) : 0 ≤ QU α β μ T (3 / 2 + w) := by
  have hE : 0 < E := by nlinarith [sq_nonneg w]
  have hS : 0 ≤ S := by
    by_contra h
    have h := not_le.mp h
    nlinarith [mul_neg_of_neg_of_pos h (pow_pos hE 2)]
  have hβμ : 0 ≤ -β * μ ^ 2 := mul_nonneg (by linarith) (sq_nonneg μ)
  have key : 0 ≤ (31 * w ^ 3 + 309 / 2 * w ^ 2 + 793 / 4 * w - 77 / 8)
      - S * (48 * w ^ 3 + 208 * w ^ 2 + 228 * w - 12) := by
    rcases le_or_gt 0 (48 * w ^ 3 + 208 * w ^ 2 + 228 * w - 12) with hB | hB
    · set q := 1 + w + w ^ 2 / 2 with hq
      have hq0 : 0 < q := by positivity
      have hq2 : q ^ 2 ≤ E ^ 2 := pow_le_pow_left₀ hq0.le hE1 2
      have hSq : S * q ^ 2 ≤ 1 := by nlinarith [mul_le_mul_of_nonneg_left hq2 hS]
      have F1 : 0 ≤ (31 * w ^ 3 + 309 / 2 * w ^ 2 + 793 / 4 * w - 77 / 8) * q ^ 2
          - (48 * w ^ 3 + 208 * w ^ 2 + 228 * w - 12) := by
        rw [hq]
        nlinarith [sq_nonneg (w - 98 / 1295), pow_nonneg hw 3, pow_nonneg hw 4, pow_nonneg hw 5,
          pow_nonneg hw 6, pow_nonneg hw 7]
      have h3 : 0 ≤ q ^ 2 * ((31 * w ^ 3 + 309 / 2 * w ^ 2 + 793 / 4 * w - 77 / 8)
          - S * (48 * w ^ 3 + 208 * w ^ 2 + 228 * w - 12)) := by
        nlinarith [mul_le_mul_of_nonneg_right hSq hB]
      exact (mul_nonneg_iff_of_pos_left (by positivity)).1 h3
    · have hw1 : w < 1 / 19 := by nlinarith [pow_nonneg hw 3, sq_nonneg w]
      have h1w : 0 ≤ 1 - w := by linarith
      have hE3 : 0 ≤ E * (1 - w) := mul_nonneg hE.le h1w
      have hL : (1 - w) ^ 2 ≤ S := by
        have h4 : (E * (1 - w)) ^ 2 ≤ 1 := by nlinarith
        have h5 : E ^ 2 * (1 - w) ^ 2 ≤ E ^ 2 * S := by nlinarith
        exact le_of_mul_le_mul_left h5 (by positivity)
      have hc : 0 ≤ 171 - 112 * w - 48 * w ^ 2 := by nlinarith
      have F2 : 0 ≤ (31 * w ^ 3 + 309 / 2 * w ^ 2 + 793 / 4 * w - 77 / 8)
          - (1 - w) ^ 2 * (48 * w ^ 3 + 208 * w ^ 2 + 228 * w - 12) := by
        nlinarith [sq_nonneg (w - 215 / 3316), mul_nonneg (pow_nonneg hw 3) hc]
      nlinarith [mul_le_mul_of_nonneg_right hL (by linarith : (0:ℝ) ≤ -(48 * w ^ 3 + 208 * w ^ 2 + 228 * w - 12))]
  have e : QU α β μ T (3 / 2 + w) = ((31 * w ^ 3 + 309 / 2 * w ^ 2 + 793 / 4 * w - 77 / 8)
      - S * (48 * w ^ 3 + 208 * w ^ 2 + 228 * w - 12)) + (-β * μ ^ 2) * (2 * (3 / 2 + w + 1) * S) := by
    unfold QU
    rw [hT]
    linear_combination ((1 - S) * (6 * (3 / 2 + w) ^ 3 - (3 / 2 + w) ^ 2 - 9 * (3 / 2 + w) - 6)
      - 2 * (3 / 2 + w) ^ 3 + 3 * (3 / 2 + w) ^ 2 + 2 * (3 / 2 + w) - 2) * hα
  rw [e]
  exact add_nonneg key (mul_nonneg hβμ (by positivity))

/-! ### Q. Bounds along the profile and the witness -/

section
variable {μ : ℝ} (hμ : 0 < μ)
include hμ

omit hμ in
lemma logcosh_ge (x : ℝ) : |x| - 7 / 10 ≤ Real.log (Real.cosh x) := by
  have h1 : Real.exp |x| / 2 ≤ Real.cosh x := by
    rw [← Real.cosh_abs, Real.cosh_eq]
    linarith [Real.exp_pos (-|x|)]
  have h2 := Real.log_le_log (by positivity) h1
  rw [Real.log_div (Real.exp_pos _).ne' two_ne_zero, Real.log_exp] at h2
  linarith [Real.log_two_lt_d9]

lemma vU_sq_le (s : ℝ) : 1 / aU μ s ^ 2 ≤ (μ ^ 2 / (16 / 25)) / (1 + (μ * s) ^ 2) := by
  have hz : |μ * s| + 4 / 5 ≤ 3 / 2 + Real.log (Real.cosh (μ * s)) := by
    linarith [logcosh_ge (μ * s)]
  have ha : aU μ s = (3 / 2 + Real.log (Real.cosh (μ * s))) / μ := rfl
  have hz0 : 0 < 3 / 2 + Real.log (Real.cosh (μ * s)) := by
    have := abs_nonneg (μ * s)
    linarith
  have hsq : 16 / 25 * (1 + (μ * s) ^ 2) ≤ (3 / 2 + Real.log (Real.cosh (μ * s))) ^ 2 := by
    have h1 : (|μ * s| + 4 / 5) ^ 2 ≤ (3 / 2 + Real.log (Real.cosh (μ * s))) ^ 2 :=
      pow_le_pow_left₀ (by positivity) hz 2
    have h2 : (μ * s) ^ 2 = |μ * s| ^ 2 := (sq_abs _).symm
    nlinarith [abs_nonneg (μ * s)]
  rw [ha, div_pow, one_div_div, div_div, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [sq_nonneg μ]

lemma vU_le (s : ℝ) : 1 / aU μ s ≤ 2 * μ / 3 := by
  have h := aU_ge hμ s
  rw [div_le_iff₀ (aU_pos hμ s)]
  have : 3 / (2 * μ) * (2 * μ / 3) = 1 := by field_simp
  nlinarith

lemma vU_cont : Continuous (fun s => 1 / aU μ s ^ 2) :=
  continuous_const.div ((aU_contDiff).continuous.pow 2)
    (fun s => pow_ne_zero 2 (aU_pos hμ s).ne')

/-- `∫₀ᵗ a⁻²` is bounded. -/
lemma GU_bound (t : ℝ) :
    |∫ s in (0:ℝ)..t, 1 / aU μ s ^ 2| ≤ (μ / (16 / 25)) * (π / 2) := by
  set G : ℝ → ℝ := fun t => ∫ s in (0:ℝ)..t, 1 / aU μ s ^ 2 with hG
  set Φ : ℝ → ℝ := fun t => (μ / (16 / 25)) * Real.arctan (μ * t) with hΦ
  have hGd : ∀ t, HasDerivAt G (1 / aU μ t ^ 2) t :=
    fun t => ((vU_cont hμ).integral_hasStrictDerivAt 0 t).hasDerivAt
  have hΦd : ∀ t, HasDerivAt Φ ((μ ^ 2 / (16 / 25)) / (1 + (μ * t) ^ 2)) t := fun t => by
    have h := ((Real.hasDerivAt_arctan (μ * t)).comp t ((hasDerivAt_id t).const_mul μ)).const_mul
      (μ / (16 / 25))
    refine h.congr_deriv ?_
    field_simp
  have hmono : Monotone G := monotone_of_deriv_nonneg (fun t => (hGd t).differentiableAt)
    (fun t => by rw [(hGd t).deriv]; positivity)
  have hanti : Antitone (fun t => G t - Φ t) :=
    antitone_of_deriv_nonpos (fun t => ((hGd t).sub (hΦd t)).differentiableAt)
      (fun t => by
        rw [show (fun t => G t - Φ t) = G - Φ from rfl, ((hGd t).sub (hΦd t)).deriv]
        linarith [vU_sq_le hμ t])
  have hG0 : G 0 = 0 := by simp [hG]
  have hΦ0 : Φ 0 = 0 := by simp [hΦ]
  have hc : 0 ≤ μ / (16 / 25) := by positivity
  have hat := Real.arctan_lt_pi_div_two (μ * t)
  have hab := Real.neg_pi_div_two_lt_arctan (μ * t)
  have u1 := mul_le_mul_of_nonneg_left hat.le hc
  have u2 := mul_le_mul_of_nonneg_left hab.le hc
  show |G t| ≤ _
  rw [abs_le]
  rcases le_total 0 t with ht | ht
  · have a1 := hmono ht
    have a2 := hanti ht
    simp only [hG0, hΦ0] at a1 a2
    constructor
    · nlinarith [Real.pi_pos]
    · show G t ≤ _
      have : Φ t ≤ μ / (16 / 25) * (π / 2) := u1
      linarith
  · have a1 := hmono ht
    have a2 := hanti ht
    simp only [hG0, hΦ0] at a1 a2
    constructor
    · have : -(μ / (16 / 25) * (π / 2)) ≤ Φ t := by
        have e : μ / (16 / 25) * -(π / 2) = -(μ / (16 / 25) * (π / 2)) := by ring
        rw [← e]; exact u2
      linarith
    · nlinarith [Real.pi_pos]

end


/-! ## Stage 2e. The dS₃-sliced warped chart
`g = diag(-b(x¹)², 1, b(x¹)² e^{2x⁰}, b(x¹)² e^{2x⁰})` (mirror of open FRW) -/

/-- `g = dx¹² + b(x¹)² (−dx⁰² + e^{2x⁰}(dx²² + dx³²))`: warped product over de Sitter 3-space
(steady-state patch). -/
def mir (b : ℝ → ℝ) : Metric :=
  fun x => Matrix.diagonal ![-(b (x 1) ^ 2), 1, b (x 1) ^ 2 * Ep (x 0), b (x 1) ^ 2 * Ep (x 0)]

/-- `x⁰`-factor of the metric components. -/
def gT (i j : Fin 4) : ℝ → ℝ := fun t => if i = j ∧ (i = 2 ∨ i = 3) then Ep t else 1

lemma mir_eq (b : ℝ → ℝ) (i j : Fin 4) :
    (fun y => mir b y i j) = sep (gT i j) (gB b i j) (fun _ => 1) (fun _ => 1) := by
  funext y
  fin_cases i <;> fin_cases j <;> simp [mir, sep, gT, gB, Matrix.diagonal_apply] <;> ring

lemma mir_apply (b : ℝ → ℝ) (y : Pt) (i j : Fin 4) :
    mir b y i j = gT i j (y 0) * gB b i j (y 1) * 1 * 1 := congrFun (mir_eq b i j) y

lemma mir_inv (b : ℝ → ℝ) (hpos : ∀ t, 0 < b t) (x : Pt) :
    (mir b x)⁻¹ = Matrix.diagonal ![-(b (x 1) ^ 2)⁻¹, 1, (b (x 1) ^ 2 * Ep (x 0))⁻¹,
      (b (x 1) ^ 2 * Ep (x 0))⁻¹] := by
  have h : b (x 1) ≠ 0 := (hpos _).ne'
  have he : Ep (x 0) ≠ 0 := (Ep_pos _).ne'
  apply Matrix.inv_eq_right_inv
  rw [mir, Matrix.diagonal_mul_diagonal]
  rw [← Matrix.diagonal_one]
  congr 1
  funext i
  fin_cases i <;> simp [h, he] <;> field_simp

lemma deriv_gT (i j : Fin 4) :
    deriv (gT i j) = fun t => if i = j ∧ (i = 2 ∨ i = 3) then 2 * Ep t else 0 := by
  funext t; unfold gT; split_ifs
  · exact (hasDerivAt_Ep t).deriv
  · exact deriv_const t 1

lemma contDiff_gT (i j : Fin 4) : ContDiff ℝ ∞ (gT i j) := by
  unfold gT
  split_ifs
  · exact contDiff_Ep
  · exact contDiff_const

/-- `x¹`-factor of the Christoffel symbols. -/
def GM (b : ℝ → ℝ) (i j k : Fin 4) : ℝ → ℝ := fun s =>
  if i = 0 then
    (if (j = 0 ∧ k = 1) ∨ (j = 1 ∧ k = 0) then hub b s
     else if j = k ∧ (j = 2 ∨ j = 3) then 1 else 0)
  else if i = 1 then
    (if j = k then (if j = 0 then b s ^ 2 * hub b s else if j = 1 then 0
      else -(b s ^ 2 * hub b s)) else 0)
  else if i = 2 then
    (if (j = 0 ∧ k = 2) ∨ (j = 2 ∧ k = 0) then 1
     else if (j = 1 ∧ k = 2) ∨ (j = 2 ∧ k = 1) then hub b s else 0)
  else
    (if (j = 0 ∧ k = 3) ∨ (j = 3 ∧ k = 0) then 1
     else if (j = 1 ∧ k = 3) ∨ (j = 3 ∧ k = 1) then hub b s else 0)

/-- `x⁰`-factor of the Christoffel symbols. -/
def GT (i j k : Fin 4) : ℝ → ℝ := fun t =>
  if (i = 0 ∨ i = 1) ∧ j = k ∧ (j = 2 ∨ j = 3) then Ep t else 1

lemma deriv_GT (i j k : Fin 4) :
    deriv (GT i j k) = fun t =>
      if (i = 0 ∨ i = 1) ∧ j = k ∧ (j = 2 ∨ j = 3) then 2 * Ep t else 0 := by
  funext t; unfold GT; split_ifs
  · exact (hasDerivAt_Ep t).deriv
  · exact deriv_const t 1

/-- Derivative of the `x¹`-factor of the Christoffel symbols. -/
def dGM (b : ℝ → ℝ) (i j k : Fin 4) : ℝ → ℝ := fun s =>
  if i = 0 then
    (if (j = 0 ∧ k = 1) ∨ (j = 1 ∧ k = 0) then deriv (hub b) s else 0)
  else if i = 1 then
    (if j = k then (if j = 0 then b s ^ 2 * (2 * hub b s ^ 2 + deriv (hub b) s) else if j = 1 then 0
      else -(b s ^ 2 * (2 * hub b s ^ 2 + deriv (hub b) s))) else 0)
  else if i = 2 then
    (if (j = 0 ∧ k = 2) ∨ (j = 2 ∧ k = 0) then 0
     else if (j = 1 ∧ k = 2) ∨ (j = 2 ∧ k = 1) then deriv (hub b) s else 0)
  else
    (if (j = 0 ∧ k = 3) ∨ (j = 3 ∧ k = 0) then 0
     else if (j = 1 ∧ k = 3) ∨ (j = 3 ∧ k = 1) then deriv (hub b) s else 0)

/-- Ricci tensor of the dS₃-sliced metric as a function of `(x¹, x⁰)`. -/
def RicM (b : ℝ → ℝ) (s t : ℝ) (i j : Fin 4) : ℝ :=
  if i = j then
    (if i = 0 then 3 * hub b s ^ 2 * b s ^ 2 + b s ^ 2 * deriv (hub b) s - 2
     else if i = 1 then -3 * (hub b s ^ 2 + deriv (hub b) s)
     else -(3 * hub b s ^ 2 * b s ^ 2 + b s ^ 2 * deriv (hub b) s - 2) * Ep t)
  else 0

/-- Scalar curvature `R = −6(K' + 2K² − 1/b²)`, `K = b'/b`. -/
def scalM (b : ℝ → ℝ) (s : ℝ) : ℝ := -6 * (deriv (hub b) s + 2 * hub b s ^ 2 - 1 / b s ^ 2)

def dscalM (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  -6 * (deriv (deriv (hub b)) s + 4 * hub b s * deriv (hub b) s + 2 * hub b s / b s ^ 2)

def ddscalM (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  -6 * (deriv (deriv (deriv (hub b))) s + 4 * deriv (hub b) s ^ 2
    + 4 * hub b s * deriv (deriv (hub b)) s + 2 * deriv (hub b) s / b s ^ 2
    - 4 * hub b s ^ 2 / b s ^ 2)

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma deriv_GM (i j k : Fin 4) : deriv (GM b i j k) = dGM b i j k := by
  funext t
  have h1 : HasDerivAt (fun s => b s ^ 2 * hub b s)
      (b t ^ 2 * (2 * hub b t ^ 2 + deriv (hub b) t)) t :=
    (((hasDerivAt_a hb hpos t).pow 2).mul (hasDerivAt_hub hb hpos t)).congr_deriv
      (by simp only [Pi.pow_apply]; ring)
  have h1n : HasDerivAt (fun s => -(b s ^ 2 * hub b s))
      (-(b t ^ 2 * (2 * hub b t ^ 2 + deriv (hub b) t))) t := h1.neg
  have h2 : deriv (fun s => hub b s) t = deriv (hub b) t := rfl
  have h3 : ∀ c : ℝ, deriv (fun _ : ℝ => c) t = 0 := fun c => deriv_const t c
  unfold GM dGM
  split_ifs <;> first | exact h1.deriv | exact h1n.deriv | exact h2 | exact h3 _

lemma gam_mir (i j k : Fin 4) :
    (fun y => Gam (mir b) y i j k) = sep (GT i j k) (GM b i j k) (fun _ => 1) (fun _ => 1) := by
  funext y
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ep (y 0) ≠ 0 := (Ep_pos _).ne'
  simp only [Gam, mir_eq, pd_sep, mir_inv b hpos, sep, deriv_gT, deriv_gB hb hpos, deriv_one_fun]
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, gT, gB, GM, GT] <;>
    (try field_simp) <;> (try ring)

lemma gam_mir_apply (y : Pt) (i j k : Fin 4) :
    Gam (mir b) y i j k = GT i j k (y 0) * GM b i j k (y 1) * 1 * 1 :=
  congrFun (gam_mir hb hpos i j k) y

lemma ric_mir (y : Pt) (i j : Fin 4) : Ric (mir b) y i j = RicM b (y 1) (y 0) i j := by
  simp only [Ric, Riem, gam_mir hb hpos, pd_sep, deriv_GM hb hpos, deriv_GT, deriv_one_fun]
  simp only [gam_mir_apply hb hpos, sep]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, GM, dGM, GT, RicM] <;> (try ring)

lemma scal_mir : scal (mir b) = lift1 (scalM b) := by
  funext y
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ep (y 0) ≠ 0 := (Ep_pos _).ne'
  simp [scal, ric_mir hb hpos, mir_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, RicM,
    lift1, scalM]
  field_simp
  ring

/-- The Einstein tensor is `σ_E g + (π_E − σ_E) dx¹ ⊗ dx¹`. -/
lemma ein_mir (y : Pt) (i j : Fin 4) :
    Ein (mir b) y i j = if i = j then
      (if i = 1 then 3 * (hub b (y 1) ^ 2 - 1 / b (y 1) ^ 2)
       else (3 * hub b (y 1) ^ 2 + 2 * deriv (hub b) (y 1) - 1 / b (y 1) ^ 2)
         * (gT i i (y 0) * gB b i i (y 1)))
    else 0 := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp only [Ein, ric_mir hb hpos, scal_mir hb hpos, mir_apply, lift1, scalM]
  fin_cases i <;> fin_cases j <;> simp [RicM, gT, gB] <;> field_simp <;> ring

lemma deriv_scalM : deriv (scalM b) = dscalM b := by
  funext t
  have h : HasDerivAt (fun t => -6 * (deriv (hub b) t + 2 * hub b t ^ 2 - 1 / b t ^ 2))
      (dscalM b t) t :=
    ((((hasDerivAt_hub1 hb hpos t).add (((hasDerivAt_hub hb hpos t).pow 2).const_mul 2)).sub
      (hasDerivAt_u hb hpos t)).const_mul (-6)).congr_deriv (by simp only [dscalM]; ring)
  exact h.deriv

lemma deriv_dscalM : deriv (dscalM b) = ddscalM b := by
  funext t
  have hne : b t ≠ 0 := (hpos t).ne'
  have hKu : HasDerivAt (fun t => hub b t * (1 / b t ^ 2))
      (deriv (hub b) t * (1 / b t ^ 2) + hub b t * (-2 * hub b t / b t ^ 2)) t :=
    (hasDerivAt_hub hb hpos t).mul (hasDerivAt_u hb hpos t)
  have h : HasDerivAt (fun t => -6 * (deriv (deriv (hub b)) t + 4 * hub b t * deriv (hub b) t
        + 2 * (hub b t * (1 / b t ^ 2)))) (ddscalM b t) t :=
    ((((hasDerivAt_hub2 hb hpos t).add ((((hasDerivAt_hub hb hpos t).const_mul 4).mul
      (hasDerivAt_hub1 hb hpos t)))).add (hKu.const_mul 2)).const_mul (-6)).congr_deriv (by
        simp only [ddscalM]; ring)
  have hf : dscalM b = fun t => -6 * (deriv (deriv (hub b)) t + 4 * hub b t * deriv (hub b) t
        + 2 * (hub b t * (1 / b t ^ 2))) := by
    funext s
    simp only [dscalM]
    ring
  rw [hf]
  exact h.deriv

lemma hess_scalM (y : Pt) (i j : Fin 4) :
    hess (mir b) (lift1 (scalM b)) y i j =
      (if i = 1 ∧ j = 1 then ddscalM b (y 1) else 0)
        - GT 1 i j (y 0) * GM b 1 i j (y 1) * dscalM b (y 1) := by
  simp only [hess, pd_lift1, gam_mir_apply hb hpos, deriv_scalM hb hpos]
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, lift1, deriv_dscalM hb hpos]

lemma box_scalM (y : Pt) :
    box (mir b) (lift1 (scalM b)) y = ddscalM b (y 1) + 3 * hub b (y 1) * dscalM b (y 1) := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ep (y 0) ≠ 0 := (Ep_pos _).ne'
  simp [box, hess_scalM hb hpos, mir_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, GM, GT]
  field_simp
  ring

lemma H1_mir (y : Pt) (i j : Fin 4) :
    H1 (mir b) y i j = if i = j then
      (if i = 1 then h1O1 b (y 1) else h1O b (y 1) * (gT i i (y 0) * gB b i i (y 1)))
    else 0 := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp only [H1, scal_mir hb hpos, hess_scalM hb hpos, box_scalM hb hpos, ric_mir hb hpos,
    mir_apply, lift1]
  fin_cases i <;> fin_cases j <;>
    simp [GM, GT, gT, gB, RicM, scalM, dscalM, ddscalM, h1O, h1O1] <;> field_simp <;> ring

lemma ricSq_mir (y : Pt) :
    (∑ c, ∑ d, ∑ e, ∑ f, (mir b y)⁻¹ c e * (mir b y)⁻¹ d f * Ric (mir b) y c d
        * Ric (mir b) y e f)
      = 12 * ((1 / b (y 1) ^ 2) ^ 2 - 3 * (1 / b (y 1) ^ 2) * hub b (y 1) ^ 2
        - (1 / b (y 1) ^ 2) * deriv (hub b) (y 1) + 3 * hub b (y 1) ^ 4
        + 3 * hub b (y 1) ^ 2 * deriv (hub b) (y 1) + deriv (hub b) (y 1) ^ 2) := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ep (y 0) ≠ 0 := (Ep_pos _).ne'
  simp [ric_mir hb hpos, mir_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, RicM]
  field_simp
  ring

lemma H3_mir (y : Pt) (i j : Fin 4) :
    H3 (mir b) y i j = if i = j then
      (if i = 1 then 3 * (hub b (y 1) ^ 2 - 1 / b (y 1) ^ 2) ^ 2
       else h3O b (y 1) * (gT i i (y 0) * gB b i i (y 1)))
    else 0 := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ep (y 0) ≠ 0 := (Ep_pos _).ne'
  simp only [H3, ricSq_mir hb hpos]
  simp only [ric_mir hb hpos, scal_mir hb hpos, mir_apply, mir_inv b hpos, lift1]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, gT, gB, RicM, scalM, h3O] <;>
    (try field_simp) <;> (try ring)

end

/-! ### dS₃-sliced chart: classical part, conservation, energy conditions -/

/-- Tensor `σ g + (π − σ) dx¹ ⊗ dx¹` on the dS₃-sliced chart (`σ, π` functions of `x¹`). -/
def diagM (σ pr : ℝ → ℝ) (b : ℝ → ℝ) : Stress :=
  fun y i j => if i = j then
    (if i = 1 then pr (y 1) else σ (y 1) * (gT i i (y 0) * gB b i i (y 1))) else 0

lemma diagM_eq (σ pr b : ℝ → ℝ) (i j : Fin 4) :
    (fun y => diagM σ pr b y i j) =
      sep (gT i j) (fun s => if i = j then (if i = 1 then pr s else σ s * gB b i i s) else 0)
        (fun _ => 1) (fun _ => 1) := by
  funext y
  fin_cases i <;> fin_cases j <;> simp [diagM, sep, gT, gB] <;> ring

/-- `Σ g_ij v^i v^j` for the dS₃-sliced chart. -/
lemma mir_quad (b : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    (∑ i, ∑ j, mir b x i j * v i * v j) = -(b (x 1) ^ 2 * v 0 ^ 2) + v 1 ^ 2
      + b (x 1) ^ 2 * Ep (x 0) * v 2 ^ 2 + b (x 1) ^ 2 * Ep (x 0) * v 3 ^ 2 := by
  simp [mir, Fin.sum_univ_four, Matrix.diagonal_apply] <;> ring

lemma diagM_quad (σ pr b : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    (∑ i, ∑ j, diagM σ pr b x i j * v i * v j) =
      σ (x 1) * (-(b (x 1) ^ 2 * v 0 ^ 2) + v 1 ^ 2
        + b (x 1) ^ 2 * Ep (x 0) * v 2 ^ 2 + b (x 1) ^ 2 * Ep (x 0) * v 3 ^ 2)
      + (pr (x 1) - σ (x 1)) * v 1 ^ 2 := by
  simp [diagM, gT, gB, Fin.sum_univ_four] <;> ring

/-- Weak energy condition for `σ g + (π − σ) dx¹ ⊗ dx¹`: `σ ≤ 0` (energy density `−σ ≥ 0`) and
`π − σ ≥ 0`. -/
lemma wec_diagM {b σ pr : ℝ → ℝ} (h0 : ∀ t, σ t ≤ 0) (h1 : ∀ t, 0 ≤ pr t - σ t) :
    WEC (mir b) (diagM σ pr b) := by
  intro x v hv
  rw [mir_quad] at hv
  rw [diagM_quad]
  exact add_nonneg (mul_nonneg_of_nonpos_of_nonpos (h0 _) hv) (mul_nonneg (h1 _) (sq_nonneg _))

/-- The classical part of the on-shell stress tensor on the dS₃-sliced chart. -/
def SclM (α β : ℝ) (b : ℝ → ℝ) : Stress :=
  fun x i j => Ein (mir b) x i j - TQ α β (mir b) x i j

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma isSpacetime_mir : IsSpacetime (mir b) where
  smooth := fun i j => by
    rw [mir_eq]
    exact contDiff_sep (contDiff_gT i j) (contDiff_gB hb hpos i j) contDiff_const contDiff_const
  lorentz := fun x => ⟨Matrix.diagonal ![(b (x 1))⁻¹, 1, (b (x 1) * Real.exp (x 0))⁻¹,
      (b (x 1) * Real.exp (x 0))⁻¹], by
    have h : b (x 1) ≠ 0 := (hpos _).ne'
    have he : Real.exp (x 0) ≠ 0 := (Real.exp_pos _).ne'
    rw [Matrix.diagonal_transpose, mir, Matrix.diagonal_mul_diagonal,
      Matrix.diagonal_mul_diagonal]
    congr 1
    funext i
    fin_cases i <;> simp [Ep_eq] <;> field_simp⟩
  time := fun x => by
    rw [mir_inv b hpos]
    have := hpos (x 1)
    simp <;> positivity

lemma divS_diagM {σ pr σ' : ℝ → ℝ} (hσ : ∀ t, HasDerivAt σ (σ' t) t) (x : Pt) (c : Fin 4) :
    divS (mir b) (diagM σ pr b) x c =
      if c = 1 then deriv pr (x 1) + 3 * hub b (x 1) * (pr (x 1) - σ (x 1)) else 0 := by
  have h : b (x 1) ≠ 0 := (hpos _).ne'
  have he : Ep (x 0) ≠ 0 := (Ep_pos _).ne'
  simp only [divS, diagM_eq, pd_sep, deriv_diagA_factor hb hpos hσ, deriv_gT, deriv_one_fun,
    gam_mir_apply hb hpos, mir_inv b hpos, sep]
  fin_cases c <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, GM, GT, gT, gB, diagM] <;>
    (try field_simp) <;> (try first | ring1 | simp)

lemma isStressTensor_diagM {σ pr σ' : ℝ → ℝ} (hσ : ∀ t, HasDerivAt σ (σ' t) t)
    (hs : ContDiff ℝ ∞ σ) (hp : ContDiff ℝ ∞ pr)
    (hc : ∀ t, deriv pr t + 3 * hub b t * (pr t - σ t) = 0) :
    IsStressTensor (mir b) (diagM σ pr b) where
  smooth := fun i j => by
    rw [diagM_eq]
    refine contDiff_sep (contDiff_gT i j) ?_ contDiff_const contDiff_const
    by_cases hij : i = j
    · by_cases hi1 : i = 1
      · simp only [hij.symm, hi1, ite_true]
        exact hp
      · simp only [hij.symm, hi1, ite_true, ite_false]
        exact hs.mul (contDiff_gB hb hpos i i)
    · simp only [hij, ite_false]; exact contDiff_const
  symm := fun x i j => by
    unfold diagM
    by_cases hij : i = j
    · subst hij; rfl
    · simp [hij, Ne.symm hij]
  conserved := fun x c => by
    rw [divS_diagM hb hpos hσ, hc]
    simp

lemma ein_mir_eq_diag : Ein (mir b) = diagM (fun s => -pEO b s) (rhoEO b) b := by
  funext y i j
  rw [ein_mir hb hpos]
  simp only [diagM, pEO, rhoEO]
  split_ifs <;> ring

/-- Mirror identity: the classical part on the dS₃-sliced chart at `(α, β)` is built from the
open-FRW expressions at `(−α, −β)`: `π = ρ_open`, `σ = −p_open`. -/
lemma SclM_eq (α β : ℝ) :
    SclM α β b = diagM (fun s => -pO (-α) (-β) b s) (rhoO (-α) (-β) b) b := by
  funext y i j
  simp only [SclM, ein_mir hb hpos, TQ, H1_mir hb hpos, H3_mir hb hpos, diagM, rhoO, pO,
    rhoEO, pEO]
  split_ifs <;> ring

/-- Contracted Bianchi identity in scalar form (open-FRW expressions, any profile). -/
lemma cons_rhoEO (t : ℝ) : deriv (rhoEO b) t + 3 * hub b t * (rhoEO b t + pEO b t) = 0 := by
  have hne : b t ≠ 0 := (hpos t).ne'
  have hd : HasDerivAt (fun t => 3 * (hub b t ^ 2 - 1 / b t ^ 2))
      (3 * (2 * hub b t * deriv (hub b) t - -2 * hub b t / b t ^ 2)) t :=
    ((((hasDerivAt_hub hb hpos t).pow 2).sub (hasDerivAt_u hb hpos t)).const_mul 3).congr_deriv
      (by ring)
  have hf : rhoEO b = fun t => 3 * (hub b t ^ 2 - 1 / b t ^ 2) := rfl
  rw [hf, hd.deriv]
  simp only [pEO]
  field_simp
  ring

/-- Conservation of the classical part in scalar form (open-FRW expressions, any profile). -/
lemma cons_rhoO (α β : ℝ) (t : ℝ) :
    deriv (rhoO α β b) t + 3 * hub b t * (rhoO α β b t + pO α β b t) = 0 := by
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
  have esum : HasDerivAt (fun t => (hub b t ^ 2 - 1 / b t ^ 2) ^ 2)
      (2 * (hub b t ^ 2 - 1 / b t ^ 2) * (2 * hub b t * deriv (hub b) t
        - -2 * hub b t / b t ^ 2)) t :=
    ((eK2.sub hu).pow 2).congr_deriv (by simp only [Pi.sub_apply]; ring)
  have hd : HasDerivAt (fun t => 3 * hub b t ^ 2 - 3 * (1 / b t ^ 2)
      - 3 * α * ((1 / b t ^ 2) ^ 2 + 2 * (1 / b t ^ 2 * hub b t ^ 2)
        + 6 * (hub b t ^ 2 * deriv (hub b) t) + 2 * (hub b t * deriv (deriv (hub b)) t)
        - deriv (hub b) t ^ 2)
      - 3 * β * (hub b t ^ 2 - 1 / b t ^ 2) ^ 2)
      (3 * (2 * hub b t * deriv (hub b) t) - 3 * (-2 * hub b t / b t ^ 2)
      - 3 * α * (2 * (1 / b t ^ 2) * (-2 * hub b t / b t ^ 2)
        + 2 * (-2 * hub b t / b t ^ 2 * hub b t ^ 2
          + 1 / b t ^ 2 * (2 * hub b t * deriv (hub b) t))
        + 6 * (2 * hub b t * deriv (hub b) t * deriv (hub b) t
          + hub b t ^ 2 * deriv (deriv (hub b)) t)
        + 2 * (deriv (hub b) t * deriv (deriv (hub b)) t
          + hub b t * deriv (deriv (deriv (hub b))) t)
        - 2 * deriv (hub b) t * deriv (deriv (hub b)) t)
      - 3 * β * (2 * (hub b t ^ 2 - 1 / b t ^ 2) * (2 * hub b t * deriv (hub b) t
        - -2 * hub b t / b t ^ 2))) t :=
    (((eK2.const_mul 3).sub (hu.const_mul 3)).sub
      (((((eu2.add (euK.const_mul 2)).add (eKK1.const_mul 6)).add (eKK2.const_mul 2)).sub
        eK1sq).const_mul (3 * α))).sub (esum.const_mul (3 * β))
  have hf : rhoO α β b = fun t => 3 * hub b t ^ 2 - 3 * (1 / b t ^ 2)
      - 3 * α * ((1 / b t ^ 2) ^ 2 + 2 * (1 / b t ^ 2 * hub b t ^ 2)
        + 6 * (hub b t ^ 2 * deriv (hub b) t) + 2 * (hub b t * deriv (deriv (hub b)) t)
        - deriv (hub b) t ^ 2)
      - 3 * β * (hub b t ^ 2 - 1 / b t ^ 2) ^ 2 := by
    funext s
    simp only [rhoO, rhoEO, h1O1]
    ring
  rw [hf, hd.deriv]
  simp only [pO, pEO, h1O, h3O]
  field_simp
  ring


lemma isStressTensor_ein_mir : IsStressTensor (mir b) (Ein (mir b)) := by
  rw [ein_mir_eq_diag hb hpos]
  have hs : ContDiff ℝ ∞ (fun s => -pEO b s) := (contDiff_pEO hb hpos).neg
  refine isStressTensor_diagM hb hpos
    (fun t => ((contDiff_infty_iff_deriv.1 hs).1 t).hasDerivAt) hs (contDiff_rhoEO hb hpos) ?_
  intro t
  show deriv (rhoEO b) t + 3 * hub b t * (rhoEO b t - -pEO b t) = 0
  linear_combination cons_rhoEO hb hpos t

lemma isStressTensor_SclM (α β : ℝ) : IsStressTensor (mir b) (SclM α β b) := by
  rw [SclM_eq hb hpos]
  have hs : ContDiff ℝ ∞ (fun s => -pO (-α) (-β) b s) := (contDiff_pO hb hpos (-α) (-β)).neg
  refine isStressTensor_diagM hb hpos
    (fun t => ((contDiff_infty_iff_deriv.1 hs).1 t).hasDerivAt) hs
    (contDiff_rhoO hb hpos (-α) (-β)) ?_
  intro t
  show deriv (rhoO (-α) (-β) b) t
    + 3 * hub b t * (rhoO (-α) (-β) b t - -pO (-α) (-β) b t) = 0
  linear_combination cons_rhoO hb hpos (-α) (-β) t

/-- Membership in the weak-energy anomaly law: `ρ_open + p_open ≥ 0` and `p_open ≥ 0` at
`(−α, −β)` (no sign condition on `ρ_open`). -/
lemma ein_mir_mem_anomW {α β : ℝ} (hconf : ConfFlat (mir b))
    (hN : ∀ t, 0 ≤ rhoO (-α) (-β) b t + pO (-α) (-β) b t)
    (hE : ∀ t, 0 ≤ pO (-α) (-β) b t) :
    Ein (mir b) ∈ T_anomW α β (mir b) := by
  refine ⟨hconf, isStressTensor_ein_mir hb hpos, SclM α β b,
    ⟨isStressTensor_SclM hb hpos α β, ?_⟩, fun x i j => by simp [SclM]⟩
  rw [SclM_eq hb hpos]
  refine wec_diagM (fun t => ?_) (fun t => ?_)
  · have := hE t
    show -pO (-α) (-β) b t ≤ 0
    linarith
  · have := hN t
    show 0 ≤ rhoO (-α) (-β) b t - -pO (-α) (-β) b t
    linarith

end

/-! ### dS₃-sliced chart: conformal flatness, the null ray, achronality -/

/-- The dS₃-sliced chart is conformally flat: `T = e^{−x⁰} cosh ζ`, `X = e^{−x⁰} sinh ζ`
(`ζ' = 1/b`; Milne coordinates of the `(x⁰, x¹)` plane), `Ω = b e^{x⁰}`. -/
lemma confFlat_mir {b ζ : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
    (hζ : ∀ t, HasDerivAt ζ (1 / b t) t) : ConfFlat (mir b) := by
  have hζs : ContDiff ℝ ∞ ζ := by
    refine contDiff_infty_iff_deriv.2 ⟨fun t => (hζ t).differentiableAt, ?_⟩
    rw [show deriv ζ = fun t => 1 / b t from funext fun t => (hζ t).deriv]
    exact contDiff_const.div hb (fun t => (hpos t).ne')
  have hshd : ∀ t, HasDerivAt (fun s => Real.sinh (ζ s)) (Real.cosh (ζ t) * (1 / b t)) t :=
    fun t => (Real.hasDerivAt_sinh (ζ t)).comp t (hζ t)
  have hchd : ∀ t, HasDerivAt (fun s => Real.cosh (ζ s)) (Real.sinh (ζ t) * (1 / b t)) t :=
    fun t => (Real.hasDerivAt_cosh (ζ t)).comp t (hζ t)
  have hem : ∀ w : ℝ, HasDerivAt (fun w : ℝ => (Real.exp w)⁻¹) (-(Real.exp w)⁻¹) w := fun w => by
    have := (Real.hasDerivAt_exp w).inv (Real.exp_pos w).ne'
    refine this.congr_deriv ?_
    have he : Real.exp w ≠ 0 := (Real.exp_pos w).ne'
    field_simp
  have hems : ContDiff ℝ ∞ (fun w : ℝ => (Real.exp w)⁻¹) :=
    Real.contDiff_exp.inv (fun w => (Real.exp_pos w).ne')
  refine ⟨sep Real.exp b (fun _ => 1) (fun _ => 1),
    fun x => ![sep (fun w => (Real.exp w)⁻¹) (fun s => Real.cosh (ζ s)) (fun _ => 1) (fun _ => 1) x,
      sep (fun w => (Real.exp w)⁻¹) (fun s => Real.sinh (ζ s)) (fun _ => 1) (fun _ => 1) x,
      x 2, x 3],
    fun x => by
      have := hpos (x 1)
      have := Real.exp_pos (x 0)
      simp only [sep]
      positivity,
    contDiff_sep Real.contDiff_exp hb contDiff_const contDiff_const, ?_, ?_⟩
  · intro c
    fin_cases c
    · exact contDiff_sep hems (Real.contDiff_cosh.comp hζs) contDiff_const contDiff_const
    · exact contDiff_sep hems (Real.contDiff_sinh.comp hζs) contDiff_const contDiff_const
    · exact contDiff_coord 2
    · exact contDiff_coord 3
  · intro x i j
    have hne : b (x 1) ≠ 0 := (hpos _).ne'
    have hW : Real.exp (x 0) ≠ 0 := (Real.exp_pos _).ne'
    have hcs := Real.cosh_sq (ζ (x 1))
    have pc : ∀ μ : Fin 4, pd μ (sep (fun w => (Real.exp w)⁻¹) (fun s => Real.cosh (ζ s))
        (fun _ => 1) (fun _ => 1)) x =
        (if μ = 0 then -Real.cosh (ζ (x 1))
          else if μ = 1 then Real.sinh (ζ (x 1)) * (1 / b (x 1)) else 0) * (Real.exp (x 0))⁻¹ :=
      fun μ => by
        rw [pd_sep]
        fin_cases μ <;> simp [sep, (hchd (x 1)).deriv, (hem (x 0)).deriv] <;> ring
    have ps : ∀ μ : Fin 4, pd μ (sep (fun w => (Real.exp w)⁻¹) (fun s => Real.sinh (ζ s))
        (fun _ => 1) (fun _ => 1)) x =
        (if μ = 0 then -Real.sinh (ζ (x 1))
          else if μ = 1 then Real.cosh (ζ (x 1)) * (1 / b (x 1)) else 0) * (Real.exp (x 0))⁻¹ :=
      fun μ => by
        rw [pd_sep]
        fin_cases μ <;> simp [sep, (hshd (x 1)).deriv, (hem (x 0)).deriv] <;> ring
    rw [eta_sum (fun A => pd i (fun y : Pt => (![sep (fun w => (Real.exp w)⁻¹)
        (fun s => Real.cosh (ζ s)) (fun _ => 1) (fun _ => 1) y,
      sep (fun w => (Real.exp w)⁻¹) (fun s => Real.sinh (ζ s)) (fun _ => 1) (fun _ => 1) y,
      y 2, y 3] : Fin 4 → ℝ) A) x)
      (fun B => pd j (fun y : Pt => (![sep (fun w => (Real.exp w)⁻¹)
        (fun s => Real.cosh (ζ s)) (fun _ => 1) (fun _ => 1) y,
      sep (fun w => (Real.exp w)⁻¹) (fun s => Real.sinh (ζ s)) (fun _ => 1) (fun _ => 1) y,
      y 2, y 3] : Fin 4 → ℝ) B) x)]
    show _ = (sep Real.exp b (fun _ => 1) (fun _ => 1) x) ^ 2 *
      (-(pd i (sep (fun w => (Real.exp w)⁻¹) (fun s => Real.cosh (ζ s)) (fun _ => 1)
          (fun _ => 1)) x * pd j (sep (fun w => (Real.exp w)⁻¹) (fun s => Real.cosh (ζ s))
          (fun _ => 1) (fun _ => 1)) x)
        + pd i (sep (fun w => (Real.exp w)⁻¹) (fun s => Real.sinh (ζ s)) (fun _ => 1)
          (fun _ => 1)) x * pd j (sep (fun w => (Real.exp w)⁻¹) (fun s => Real.sinh (ζ s))
          (fun _ => 1) (fun _ => 1)) x
        + pd i (fun y : Pt => y 2) x * pd j (fun y : Pt => y 2) x
        + pd i (fun y : Pt => y 3) x * pd j (fun y : Pt => y 3) x)
    rw [ps, ps, pc, pc]
    simp only [pd_coord, sep, mul_one]
    clear ps pc hshd hchd hem hems hζs hζ
    fin_cases i <;> fin_cases j <;> simp [mir, Ep_eq] <;> (try field_simp) <;>
      (try first
        | ring1
        | (right; ring1)
        | linear_combination (1 : ℝ) * hcs
        | linear_combination (-1 : ℝ) * hcs
        | linear_combination (b (x 1) ^ 2) * hcs
        | linear_combination (-(b (x 1) ^ 2)) * hcs)

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
  {τ ξ : ℝ → ℝ} (hτ : ∀ l, HasDerivAt τ (1 / b (τ l)) l)
  (hξ : ∀ l, HasDerivAt ξ (1 / b (τ l) ^ 2) l)
include hb hpos hτ hξ

lemma geodesic_curveM : IsCompleteGeodesic (mir b) (fun l => ![ξ l, τ l, 0, 0]) := by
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
    simp only [gam_mir_apply hb hpos]
    fin_cases i <;> simp [Fin.sum_univ_four, kFS, GM, GT, dkFS] <;> (try field_simp) <;>
      (try ring)

omit hb in
lemma null_curveM : IsNull (mir b) (fun l => ![ξ l, τ l, 0, 0]) := by
  intro l
  have hal : b (τ l) ≠ 0 := (hpos _).ne'
  rw [vel_curveS hτ hξ]
  refine ⟨fun h0 => ?_, ?_⟩
  · have := congrFun h0 1
    simp [kFS, hal] at this
  · rw [mir_quad]
    simp [kFS] <;> (try field_simp) <;> (try ring)

lemma along_ein_curveM (l : ℝ) :
    along (Ein (mir b)) (fun l => ![ξ l, τ l, 0, 0]) l
      = -2 * (deriv (hub b) (τ l) + 1 / b (τ l) ^ 2) / b (τ l) ^ 2 := by
  have hal : b (τ l) ≠ 0 := (hpos _).ne'
  rw [ein_mir_eq_diag hb hpos]
  unfold along
  rw [vel_curveS hτ hξ, diagM_quad]
  simp [kFS, rhoEO, pEO] <;> (try field_simp) <;> (try ring)

end

/-- Achronality of the rays `x⁰ = ζ(x¹)` of the dS₃-sliced chart (`ζ' = 1/b`, `ζ` Lipschitz). -/
lemma achronal_mir {b ζ : ℝ → ℝ} {K : NNReal} (hpos : ∀ t, 0 < b t)
    (hζ : ∀ t, HasDerivAt ζ (1 / b t) t) (hL : LipschitzWith K ζ)
    {τ ξ : ℝ → ℝ} (hξ : ∀ l, ξ l = ζ (τ l)) :
    Achronal (mir b) (fun l => ![ξ l, τ l, 0, 0]) := by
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
    have hE := Ep_pos (c s 0)
    rw [mir_quad] at hm
    have hv0' : 0 < deriv (fun s => c s 0) s := hv0
    have hm' : -(b (c s 1) ^ 2 * deriv (fun s => c s 0) s ^ 2) + deriv (fun s => c s 1) s ^ 2
        + b (c s 1) ^ 2 * Ep (c s 0) * vel c s 2 ^ 2
        + b (c s 1) ^ 2 * Ep (c s 0) * vel c s 3 ^ 2 < 0 := hm
    have p2 : 0 ≤ b (c s 1) ^ 2 * Ep (c s 0) * vel c s 2 ^ 2 := by positivity
    have p3 : 0 ≤ b (c s 1) ^ 2 * Ep (c s 0) * vel c s 3 ^ 2 := by positivity
    have key : deriv (fun s => c s 1) s < b (c s 1) * deriv (fun s => c s 0) s := by
      by_contra hge
      have hge := not_lt.mp hge
      have h2 : (b (c s 1) * deriv (fun s => c s 0) s) ^ 2 ≤ deriv (fun s => c s 1) s ^ 2 :=
        pow_le_pow_left₀ (mul_nonneg hC.le hv0'.le) hge 2
      rw [mul_pow] at h2
      linarith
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

/-! ### dS₃-sliced charts with `b > 0` of at most linear growth are globally hyperbolic -/

lemma abs_le_of_sq_le {w u : ℝ} (hu : 0 ≤ u) (h : w ^ 2 ≤ u ^ 2) : |w| ≤ u := by
  by_contra hlt
  have hlt : u < |w| := not_le.mp hlt
  have := pow_lt_pow_left₀ hlt hu (by norm_num : (2:ℕ) ≠ 0)
  rw [sq_abs] at this
  linarith

lemma one_le_sqrt_one_add_sq (x : ℝ) : (1:ℝ) ≤ Real.sqrt (1 + x ^ 2) := by
  have h : Real.sqrt 1 ≤ Real.sqrt (1 + x ^ 2) := Real.sqrt_le_sqrt (by nlinarith [sq_nonneg x])
  rwa [Real.sqrt_one] at h

lemma arsinh_lip : LipschitzWith 1 Real.arsinh := by
  refine lipschitzWith_of_nnnorm_deriv_le Real.differentiable_arsinh (fun x => ?_)
  rw [(Real.hasDerivAt_arsinh x).deriv]
  have h1 := one_le_sqrt_one_add_sq x
  have h2 : ‖(Real.sqrt (1 + x ^ 2))⁻¹‖ ≤ 1 := by
    rw [Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact inv_le_one_of_one_le₀ h1
  exact_mod_cast h2

/-- The chart time `x⁰` of the dS₃-sliced chart is a Cauchy time function when `0 < b ≤ c₀ + |x¹|`
(`arsinh x¹` and `x², x³` are Lipschitz in `x⁰` along causal curves, on bounded time ranges). -/
lemma cauchyTime_mir {b : ℝ → ℝ} {c0 : ℝ} (hpos : ∀ t, 0 < b t) (hc0 : 0 ≤ c0)
    (hlin : ∀ x, b x ≤ c0 + |x|) : CauchyTime (mir b) := by
  intro γ hcaus
  have hmono : StrictMono (fun s => γ s 0) := causal_time_mono hcaus
  have hb : ∀ s, 0 < vel γ s 0 → (∑ i, ∑ j, mir b (γ s) i j * vel γ s i * vel γ s j ≤ 0) →
      vel γ s 1 ^ 2 ≤ (b (γ s 1) * vel γ s 0) ^ 2 ∧
      ∀ i : Fin 4, i ≠ 0 → i ≠ 1 → Real.exp (γ s 0) ^ 2 * vel γ s i ^ 2 ≤ vel γ s 0 ^ 2 := by
    intro s hv0 hm
    rw [mir_quad, Ep_eq] at hm
    have hB := hpos (γ s 1)
    have hE := Real.exp_pos (γ s 0)
    have p2 : 0 ≤ b (γ s 1) ^ 2 * Real.exp (γ s 0) ^ 2 * vel γ s 2 ^ 2 := by positivity
    have p3 : 0 ≤ b (γ s 1) ^ 2 * Real.exp (γ s 0) ^ 2 * vel γ s 3 ^ 2 := by positivity
    have p1 : 0 ≤ vel γ s 1 ^ 2 := sq_nonneg _
    have hb2 : 0 < b (γ s 1) ^ 2 := by positivity
    refine ⟨by rw [mul_pow]; linarith, fun i hi0 hi1 => ?_⟩
    fin_cases i
    · exact absurd rfl hi0
    · exact absurd rfl hi1
    · show Real.exp (γ s 0) ^ 2 * vel γ s 2 ^ 2 ≤ vel γ s 0 ^ 2
      have h5 : b (γ s 1) ^ 2 * (Real.exp (γ s 0) ^ 2 * vel γ s 2 ^ 2)
          ≤ b (γ s 1) ^ 2 * vel γ s 0 ^ 2 := by linarith
      exact le_of_mul_le_mul_left h5 hb2
    · show Real.exp (γ s 0) ^ 2 * vel γ s 3 ^ 2 ≤ vel γ s 0 ^ 2
      have h5 : b (γ s 1) ^ 2 * (Real.exp (γ s 0) ^ 2 * vel γ s 3 ^ 2)
          ≤ b (γ s 1) ^ 2 * vel γ s 0 ^ 2 := by linarith
      exact le_of_mul_le_mul_left h5 hb2
  have hAr : ∀ s₁ s₂, s₁ ≤ s₂ →
      |Real.arsinh (γ s₂ 1) - Real.arsinh (γ s₁ 1)| ≤ (c0 + 1) * (γ s₂ 0 - γ s₁ 0) := by
    intro s₁ s₂ h12
    rcases eq_or_lt_of_le h12 with rfl | hlt
    · simp
    obtain ⟨hac, hae⟩ := hcaus s₁ s₂ hlt
    have hA : AbsolutelyContinuousOnInterval (fun s => Real.arsinh (γ s 1)) s₁ s₂ :=
      arsinh_lip.comp_absolutelyContinuousOnInterval (hac 1)
    have hC0 : AbsolutelyContinuousOnInterval (fun s => (c0 + 1) * γ s 0) s₁ s₂ :=
      (hac 0).const_mul (c0 + 1)
    have hup : AbsolutelyContinuousOnInterval
        (fun s => Real.arsinh (γ s 1) - (c0 + 1) * γ s 0) s₁ s₂ := hA.sub hC0
    have hdn : AbsolutelyContinuousOnInterval
        (fun s => -Real.arsinh (γ s 1) - (c0 + 1) * γ s 0) s₁ s₂ := hA.neg.sub hC0
    have key : ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ →
        deriv (fun s => Real.arsinh (γ s 1) - (c0 + 1) * γ s 0) s ≤ 0 ∧
        deriv (fun s => -Real.arsinh (γ s 1) - (c0 + 1) * γ s 0) s ≤ 0 := by
      filter_upwards [hae, (hac 0).ae_differentiableAt, (hac 1).ae_differentiableAt]
        with s hs d0 d1 hsI
      have hsU : s ∈ Set.uIcc s₁ s₂ := by rw [Set.uIcc_of_le h12]; exact hsI
      obtain ⟨hv0, hm⟩ := hs hsI
      have D0 := (d0 hsU).hasDerivAt
      have D1 := (d1 hsU).hasDerivAt
      have D2 := (Real.hasDerivAt_arsinh (γ s 1)).comp s D1
      have h1 : HasDerivAt (fun s => Real.arsinh (γ s 1) - (c0 + 1) * γ s 0)
          ((Real.sqrt (1 + γ s 1 ^ 2))⁻¹ * deriv (fun s => γ s 1) s
            - (c0 + 1) * deriv (fun s => γ s 0) s) s := D2.sub (D0.const_mul (c0 + 1))
      have h2 : HasDerivAt (fun s => -Real.arsinh (γ s 1) - (c0 + 1) * γ s 0)
          (-((Real.sqrt (1 + γ s 1 ^ 2))⁻¹ * deriv (fun s => γ s 1) s)
            - (c0 + 1) * deriv (fun s => γ s 0) s) s := D2.neg.sub (D0.const_mul (c0 + 1))
      rw [h1.deriv, h2.deriv]
      have hr1 := one_le_sqrt_one_add_sq (γ s 1)
      have hr0 : 0 < Real.sqrt (1 + γ s 1 ^ 2) := by linarith
      have hrx : |γ s 1| ≤ Real.sqrt (1 + γ s 1 ^ 2) := Real.abs_le_sqrt (by linarith)
      have hv0' : 0 < deriv (fun s => γ s 0) s := hv0
      have hbr : b (γ s 1) ≤ (c0 + 1) * Real.sqrt (1 + γ s 1 ^ 2) := by
        nlinarith [hlin (γ s 1)]
      have hv1 : |deriv (fun s => γ s 1) s| ≤ b (γ s 1) * deriv (fun s => γ s 0) s :=
        abs_le_of_sq_le (mul_nonneg (hpos _).le hv0'.le) (hb s hv0 hm).1
      have hv1' : |deriv (fun s => γ s 1) s|
          ≤ (c0 + 1) * Real.sqrt (1 + γ s 1 ^ 2) * deriv (fun s => γ s 0) s :=
        le_trans hv1 (mul_le_mul_of_nonneg_right hbr hv0'.le)
      have hq : |(Real.sqrt (1 + γ s 1 ^ 2))⁻¹ * deriv (fun s => γ s 1) s|
          ≤ (c0 + 1) * deriv (fun s => γ s 0) s := by
        rw [abs_mul, abs_of_pos (inv_pos.mpr hr0)]
        calc (Real.sqrt (1 + γ s 1 ^ 2))⁻¹ * |deriv (fun s => γ s 1) s|
            ≤ (Real.sqrt (1 + γ s 1 ^ 2))⁻¹
              * ((c0 + 1) * Real.sqrt (1 + γ s 1 ^ 2) * deriv (fun s => γ s 0) s) :=
              mul_le_mul_of_nonneg_left hv1' (inv_pos.mpr hr0).le
          _ = (c0 + 1) * deriv (fun s => γ s 0) s := by
              field_simp
      have hq' := abs_le.mp hq
      constructor <;> linarith [hq'.1, hq'.2]
    have e1 := ac_le h12 hup (key.mono fun s hs hsI => (hs hsI).1)
    have e2 := ac_le h12 hdn (key.mono fun s hs hsI => (hs hsI).2)
    rw [abs_le]
    constructor <;> linarith
  have hsq : ∀ s₁ s₂ (B1 : ℝ), s₁ ≤ s₂ → (∀ s ∈ Set.Icc s₁ s₂, b (γ s 1) ≤ B1) →
      |γ s₂ 1 - γ s₁ 1| ≤ B1 * (γ s₂ 0 - γ s₁ 0) := by
    intro s₁ s₂ B1 h12 hbd
    rcases eq_or_lt_of_le h12 with rfl | hlt
    · simp
    obtain ⟨hac, hae⟩ := hcaus s₁ s₂ hlt
    refine causal_lip h12 (hac 0) (hac 1) ?_
    filter_upwards [hae] with s hs hsI
    obtain ⟨hv0, hm⟩ := hs hsI
    have h1 : |vel γ s 1| ≤ b (γ s 1) * vel γ s 0 :=
      abs_le_of_sq_le (mul_nonneg (hpos _).le hv0.le) (hb s hv0 hm).1
    exact h1.trans (mul_le_mul_of_nonneg_right (hbd s hsI) hv0.le)
  have hyz : ∀ (m : ℝ) (i : Fin 4), i ≠ 0 → i ≠ 1 → ∀ s₁ s₂, s₁ ≤ s₂ →
      (∀ s ∈ Set.Icc s₁ s₂, m ≤ γ s 0) →
      |γ s₂ i - γ s₁ i| ≤ 1 / Real.exp m * (γ s₂ 0 - γ s₁ 0) := by
    intro m i hi0 hi1 s₁ s₂ h12 hm0
    rcases eq_or_lt_of_le h12 with rfl | hlt
    · simp
    obtain ⟨hac, hae⟩ := hcaus s₁ s₂ hlt
    refine causal_lip h12 (hac 0) (hac i) ?_
    filter_upwards [hae] with s hs hsI
    obtain ⟨hv0, hm⟩ := hs hsI
    refine abs_le_of_sq_bound (Real.exp_pos m) hv0.le (le_trans ?_ ((hb s hv0 hm).2 i hi0 hi1))
    exact mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ (Real.exp_pos m).le (Real.exp_le_exp.mpr (hm0 s hsI)) 2) (sq_nonneg _)
  have hsinh : ∀ (M y : ℝ), |Real.arsinh y| ≤ M → |y| ≤ Real.sinh M := by
    intro M y h3
    calc |y| = |Real.sinh (Real.arsinh y)| := by rw [Real.sinh_arsinh]
      _ = Real.sinh |Real.arsinh y| := Real.abs_sinh _
      _ ≤ Real.sinh M := Real.sinh_le_sinh.mpr h3
  constructor
  · rintro ⟨B, hB⟩
    have hB' : ∀ s, γ s 0 ≤ B := fun s => hB ⟨s, rfl⟩
    have hM0 : 0 ≤ |Real.arsinh (γ 0 1)| + (c0 + 1) * (B - γ 0 0) :=
      add_nonneg (abs_nonneg _) (mul_nonneg (by linarith) (by linarith [hB' 0]))
    have hS0 := Real.sinh_nonneg_iff.mpr hM0
    have hx : ∀ s, 0 ≤ s →
        |γ s 1| ≤ Real.sinh (|Real.arsinh (γ 0 1)| + (c0 + 1) * (B - γ 0 0)) := by
      intro s hs
      refine hsinh _ _ ?_
      have h := hAr 0 s hs
      have h2 : (c0 + 1) * (γ s 0 - γ 0 0) ≤ (c0 + 1) * (B - γ 0 0) :=
        mul_le_mul_of_nonneg_left (by linarith [hB' s]) (by linarith)
      have h4 := abs_sub_abs_le_abs_sub (Real.arsinh (γ s 1)) (Real.arsinh (γ 0 1))
      linarith
    have hbb : ∀ s, 0 ≤ s →
        b (γ s 1) ≤ c0 + Real.sinh (|Real.arsinh (γ 0 1)| + (c0 + 1) * (B - γ 0 0)) :=
      fun s hs => (hlin _).trans (by linarith [hx s hs])
    refine endpoint_top hmono.monotone ⟨B, hB⟩
      (C := fun i => if i = 1 then
          c0 + Real.sinh (|Real.arsinh (γ 0 1)| + (c0 + 1) * (B - γ 0 0))
        else 1 / Real.exp (γ 0 0))
      (fun i => by
        split_ifs
        · linarith
        · positivity) 0 ?_
    intro i hi s₁ s₂ h1 h12
    by_cases hi1 : i = 1
    · subst hi1
      simpa using hsq s₁ s₂ _ h12 (fun s hs => hbb s (h1.trans hs.1))
    · simp only [if_neg hi1]
      exact hyz (γ 0 0) i hi hi1 s₁ s₂ h12 (fun s hs => hmono.monotone (h1.trans hs.1))
  · rintro ⟨B, hB⟩
    have hB' : ∀ s, B ≤ γ s 0 := fun s => hB ⟨s, rfl⟩
    have hM0 : 0 ≤ |Real.arsinh (γ 0 1)| + (c0 + 1) * (γ 0 0 - B) :=
      add_nonneg (abs_nonneg _) (mul_nonneg (by linarith) (by linarith [hB' 0]))
    have hS0 := Real.sinh_nonneg_iff.mpr hM0
    have hx : ∀ s, s ≤ 0 →
        |γ s 1| ≤ Real.sinh (|Real.arsinh (γ 0 1)| + (c0 + 1) * (γ 0 0 - B)) := by
      intro s hs
      refine hsinh _ _ ?_
      have h := hAr s 0 hs
      have h2 : (c0 + 1) * (γ 0 0 - γ s 0) ≤ (c0 + 1) * (γ 0 0 - B) :=
        mul_le_mul_of_nonneg_left (by linarith [hB' s]) (by linarith)
      have h4 := abs_sub_abs_le_abs_sub (Real.arsinh (γ s 1)) (Real.arsinh (γ 0 1))
      rw [abs_sub_comm (Real.arsinh (γ s 1)) (Real.arsinh (γ 0 1))] at h4
      linarith
    have hbb : ∀ s, s ≤ 0 →
        b (γ s 1) ≤ c0 + Real.sinh (|Real.arsinh (γ 0 1)| + (c0 + 1) * (γ 0 0 - B)) :=
      fun s hs => (hlin _).trans (by linarith [hx s hs])
    refine endpoint_bot hmono.monotone ⟨B, hB⟩
      (C := fun i => if i = 1 then
          c0 + Real.sinh (|Real.arsinh (γ 0 1)| + (c0 + 1) * (γ 0 0 - B))
        else 1 / Real.exp B)
      (fun i => by
        split_ifs
        · linarith
        · positivity) 0 ?_
    intro i hi s₁ s₂ h12 h2
    by_cases hi1 : i = 1
    · subst hi1
      simpa using hsq s₁ s₂ _ h12 (fun s hs => hbb s (hs.2.trans h2))
    · simp only [if_neg hi1]
      exact hyz B i hi hi1 s₁ s₂ h12 (fun s _ => hB' s)

/-- A dS₃-sliced chart with `b ≥ m₀ > 0`, `K' + 1/b² > 0` with bounded primitive and globally
Lipschitz `ζ = ∫ dx/b`, whose Einstein tensor is admitted by `T` and admissible for `A`,
refutes `MC[T, A]`. -/
lemma mir_counter_A {b ζ Hf : ℝ → ℝ} {m0 C : ℝ} {K : NNReal} (hb : ContDiff ℝ ∞ b) (hm : 0 < m0)
    (h1 : ∀ t, m0 ≤ b t) (hζ : ∀ t, HasDerivAt ζ (1 / b t) t) (hL : LipschitzWith K ζ)
    (hq0 : ∀ t, 0 < deriv (hub b) t + 1 / b t ^ 2)
    (hH : ∀ t, HasDerivAt Hf (deriv (hub b) t + 1 / b t ^ 2) t) (hB : ∀ t, |Hf t| ≤ C)
    (T : MatterLaw) (A : Admissibility) (hmem : Ein (mir b) ∈ T (mir b))
    (hA : A (mir b) (Ein (mir b))) : ¬ MC T A := by
  have hpos : ∀ t, 0 < b t := fun t => lt_of_lt_of_le hm (h1 t)
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau' hb.continuous hm h1
  have hξ : ∀ l, HasDerivAt (fun l => ζ (τ l)) (1 / b (τ l) ^ 2) l :=
    fun l => ((hζ (τ l)).comp l (hτ l)).congr_deriv (by
      have := (hpos (τ l)).ne'
      field_simp)
  have hqc : Continuous (fun t => deriv (hub b) t + 1 / b t ^ 2) :=
    ((contDiff_infty_iff_deriv.1 (hub_contDiff hb hpos)).2).continuous.add
      (continuous_const.div (hb.continuous.pow 2) (fun t => pow_ne_zero 2 (hpos t).ne'))
  have hal : along (Ein (mir b)) (fun l => ![ζ (τ l), τ l, 0, 0])
      = fun l => -2 * (deriv (hub b) (τ l) + 1 / b (τ l) ^ 2) / b (τ l) ^ 2 :=
    funext fun l => along_ein_curveM hb hpos hτ hξ l
  obtain ⟨hint, hneg⟩ := anec_neg_of_profile' hb.continuous hm h1 hqc hq0 hH hB hτ htop hbot
  intro hMC
  have := hMC (mir b) (Ein (mir b)) _ (isSpacetime_mir hb hpos) hmem (fun x i j => rfl) hA
    (geodesic_curveM hb hpos hτ hξ) (null_curveM hpos hτ hξ)
    (achronal_mir hpos hζ hL (τ := τ) (ξ := fun l => ζ (τ l)) (fun l => rfl))
    (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

/-! ### The wormhole profile `b = (3/2 + log cosh (μ x))/μ`: the energy density -/

/-- Sign of the energy density `p_open(−α, −β) ∝ 2 QU − 3 RU` of static-in-slice observers:
with `z = 3/2 + w`, `S = e^{−2w}`, it equals `8 (P₁ + S B₁) + (−β μ² − 8) S (4z + 1)`,
`P₁ = (31/4)w³ + 27w² + (331/16)w − 121/16`, `B₁ = −12w³ − 43w² − 32w + 49/4`. -/
lemma EU_nonneg {α β μ T S E w : ℝ} (hα : α * μ ^ 2 = 8) (hβ : β * μ ^ 2 ≤ -8) (hw : 0 ≤ w)
    (hT : T ^ 2 = 1 - S) (hSE : S * E ^ 2 = 1) (hE1 : 1 + w + w ^ 2 / 2 ≤ E)
    (hE2 : E * (1 - w) ≤ 1) :
    0 ≤ 2 * QU α β μ T (3 / 2 + w) - 3 * RU α β μ T (3 / 2 + w) := by
  have hE : 0 < E := by nlinarith [sq_nonneg w]
  have hS : 0 ≤ S := by
    by_contra h
    have h := not_le.mp h
    nlinarith [mul_neg_of_neg_of_pos h (pow_pos hE 2)]
  have key : 0 ≤ (31 / 4 * w ^ 3 + 27 * w ^ 2 + 331 / 16 * w - 121 / 16)
      + S * (-12 * w ^ 3 - 43 * w ^ 2 - 32 * w + 49 / 4) := by
    rcases le_or_gt 0 (-12 * w ^ 3 - 43 * w ^ 2 - 32 * w + 49 / 4) with hB | hB
    · have hw1 : w ≤ 7 / 25 := by
        by_contra h
        have h := (not_le.mp h).le
        nlinarith [pow_nonneg hw 3, mul_nonneg (sub_nonneg.2 h) hw]
      have hk : 0 ≤ 7 / 25 - w := by linarith
      have h1w : 0 ≤ 1 - w := by linarith
      have hE3 : 0 ≤ E * (1 - w) := mul_nonneg hE.le h1w
      have hL : (1 - w) ^ 2 ≤ S := by
        have h4 : (E * (1 - w)) ^ 2 ≤ 1 := by nlinarith
        have h5 : E ^ 2 * (1 - w) ^ 2 ≤ E ^ 2 * S := by nlinarith
        exact le_of_mul_le_mul_left h5 (by positivity)
      have FA : 0 ≤ (31 / 4 * w ^ 3 + 27 * w ^ 2 + 331 / 16 * w - 121 / 16)
          + (1 - w) ^ 2 * (-12 * w ^ 3 - 43 * w ^ 2 - 32 * w + 49 / 4) := by
        nlinarith [mul_nonneg (pow_nonneg hw 3) hk, mul_nonneg (pow_nonneg hw 4) hk,
          mul_nonneg hw (sq_nonneg (w - 71 / 300)), sq_nonneg (w - 71 / 300)]
      nlinarith [mul_le_mul_of_nonneg_right hL hB]
    · have hw2 : 27 / 100 ≤ w := by
        by_contra h
        have h := (not_le.mp h).le
        nlinarith [mul_nonneg hw (sub_nonneg.2 h), mul_nonneg (sq_nonneg w) (sub_nonneg.2 h)]
      set q := 1 + w + w ^ 2 / 2 with hq
      have hq0 : 0 < q := by positivity
      have hq2 : q ^ 2 ≤ E ^ 2 := pow_le_pow_left₀ hq0.le hE1 2
      have hSq : S * q ^ 2 ≤ 1 := by nlinarith [mul_le_mul_of_nonneg_left hq2 hS]
      have FB : 0 ≤ (31 / 4 * w ^ 3 + 27 * w ^ 2 + 331 / 16 * w - 121 / 16) * q ^ 2
          + (-12 * w ^ 3 - 43 * w ^ 2 - 32 * w + 49 / 4) := by
        obtain ⟨s, hs, rfl⟩ : ∃ s : ℝ, 0 ≤ s ∧ w = 27 / 100 + s := ⟨w - 27 / 100, by linarith, by ring⟩
        have e : (31 / 4 * (27 / 100 + s) ^ 3 + 27 * (27 / 100 + s) ^ 2 + 331 / 16 * (27 / 100 + s)
            - 121 / 16) * (1 + (27 / 100 + s) + (27 / 100 + s) ^ 2 / 2) ^ 2
            + (-12 * (27 / 100 + s) ^ 3 - 43 * (27 / 100 + s) ^ 2 - 32 * (27 / 100 + s) + 49 / 4)
            = (775729087186593/1600000000000000) + (91539802238013/16000000000000) * s
              + (20344671931457/160000000000) * s ^ 2 + (70318200097/320000000) * s ^ 3
              + (543502111/3200000) * s ^ 4 + (11860479/160000) * s ^ 5 + (29059/1600) * s ^ 6
              + (31/16) * s ^ 7 := by ring
        rw [hq, e]
        positivity
      have h3 : 0 ≤ q ^ 2 * ((31 / 4 * w ^ 3 + 27 * w ^ 2 + 331 / 16 * w - 121 / 16)
          + S * (-12 * w ^ 3 - 43 * w ^ 2 - 32 * w + 49 / 4)) := by
        nlinarith [mul_le_mul_of_nonneg_right hSq
          (by linarith : (0:ℝ) ≤ -(-12 * w ^ 3 - 43 * w ^ 2 - 32 * w + 49 / 4))]
      exact (mul_nonneg_iff_of_pos_left (by positivity)).1 h3
  have e : 2 * QU α β μ T (3 / 2 + w) - 3 * RU α β μ T (3 / 2 + w)
      = 8 * ((31 / 4 * w ^ 3 + 27 * w ^ 2 + 331 / 16 * w - 121 / 16)
          + S * (-12 * w ^ 3 - 43 * w ^ 2 - 32 * w + 49 / 4))
        + (-(β * μ ^ 2) - 8) * (S * (4 * (3 / 2 + w) + 1)) := by
    unfold QU RU
    rw [hT]
    linear_combination (2 * ((1 - S) * (6 * (3 / 2 + w) ^ 3 - (3 / 2 + w) ^ 2 - 9 * (3 / 2 + w) - 6)
      - 2 * (3 / 2 + w) ^ 3 + 3 * (3 / 2 + w) ^ 2 + 2 * (3 / 2 + w) - 2)
      - 3 * ((1 - S) * (3 * (3 / 2 + w) ^ 2 - 2 * (3 / 2 + w) - 3) + (3 / 2 + w) ^ 2 - 1)) * hα
  rw [e]
  exact add_nonneg (mul_nonneg (by norm_num) key)
    (mul_nonneg (by linarith) (mul_nonneg hS (by linarith)))

lemma logcosh_le (x : ℝ) : Real.log (Real.cosh x) ≤ |x| := by
  have h1 : Real.cosh x ≤ Real.exp |x| := by
    rw [← Real.cosh_abs, Real.cosh_eq]
    have : Real.exp (-|x|) ≤ Real.exp |x| := Real.exp_le_exp.mpr (by linarith [abs_nonneg x])
    linarith
  have h2 := Real.log_le_log (Real.cosh_pos x) h1
  rwa [Real.log_exp] at h2

section
variable {μ : ℝ} (hμ : 0 < μ)
include hμ

lemma aU_le (x : ℝ) : aU μ x ≤ 3 / (2 * μ) + |x| := by
  have h := logcosh_le (μ * x)
  rw [abs_mul, abs_of_pos hμ] at h
  have e : 3 / (2 * μ) + |x| = (3 / 2 + μ * |x|) / μ := by field_simp
  rw [e]
  exact div_le_div_of_nonneg_right (by linarith) hμ.le

/-- The witness: the dS₃-sliced wormhole with `b = (3/2 + log cosh (μ x))/μ`, `−α μ² = 8`,
`β ≥ −α`. -/
lemma clause_wedge (α β : ℝ) (hα : -α * μ ^ 2 = 8) (hβ : -α ≤ β) :
    ¬ MC (T_anomW α β) A_gh := by
  have ha := aU_contDiff (μ := μ)
  have hpos := aU_pos hμ
  have hm0 : 0 < 3 / (2 * μ) := by positivity
  have hβ' : -β ≤ 0 := by
    have h8 : 0 < -α * μ ^ 2 := by rw [hα]; norm_num
    have hμ2 : 0 < μ ^ 2 := by positivity
    have hα0 : 0 < -α := by
      by_contra h
      have h := not_lt.mp h
      nlinarith [mul_nonneg_of_nonpos_of_nonpos h (neg_nonpos.mpr hμ2.le)]
    linarith
  have hβμ : -β * μ ^ 2 ≤ -8 := by
    have hμ2 : 0 ≤ μ ^ 2 := by positivity
    nlinarith [mul_nonneg (sub_nonneg.2 hβ) hμ2]
  set η : ℝ → ℝ := fun t => ∫ s in (0:ℝ)..t, 1 / aU μ s with hηdef
  have hηc : Continuous (fun s => 1 / aU μ s) :=
    continuous_const.div ha.continuous (fun s => (hpos s).ne')
  have hη : ∀ t, HasDerivAt η (1 / aU μ t) t :=
    fun t => (hηc.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hL : LipschitzWith ⟨2 * μ / 3, by positivity⟩ η := by
    refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hη t).differentiableAt) (fun t => ?_)
    rw [(hη t).deriv]
    have h3 : ‖1 / aU μ t‖ ≤ 2 * μ / 3 := by
      rw [Real.norm_eq_abs, abs_of_pos (by have := hpos t; positivity)]
      exact vU_le hμ t
    exact_mod_cast h3
  have hS : ∀ t, 0 < 1 - Th μ t ^ 2 := fun t => by
    rw [one_sub_Th_sq]; have := Real.cosh_pos (μ * t); positivity
  have hY : ∀ t, 0 < deriv (hub (aU μ)) t + 1 / aU μ t ^ 2 := fun t => by
    rw [YU_eq hμ]; have := hpos t; have := hS t; positivity
  set Hf : ℝ → ℝ := fun t => PU0 μ (Th μ t) (1 / aU μ t) + ∫ s in (0:ℝ)..t, 1 / aU μ s ^ 2
    with hHf
  have hH : ∀ t, HasDerivAt Hf (deriv (hub (aU μ)) t + 1 / aU μ t ^ 2) t := fun t => by
    have h1 := hdU0 (hasDerivAt_Th μ t) (hasDerivAt_vU hμ t)
    have h2 := ((vU_cont hμ).integral_hasStrictDerivAt 0 t).hasDerivAt
    rw [hub_aU hμ, dU1 hμ]
    exact h1.add h2
  have hB : ∀ t, |Hf t| ≤ 2 * μ / 3 + (μ / (16 / 25)) * (π / 2) := fun t => by
    have h1 : |PU0 μ (Th μ t) (1 / aU μ t)| ≤ 2 * μ / 3 := by
      simp only [PU0, pow_one, one_mul, abs_mul]
      have := Th_abs μ t
      have hv : |1 / aU μ t| ≤ 2 * μ / 3 := by
        rw [abs_of_pos (by have := hpos t; positivity)]; exact vU_le hμ t
      calc |Th μ t| * |1 / aU μ t| ≤ 1 * (2 * μ / 3) :=
            mul_le_mul this hv (abs_nonneg _) zero_le_one
        _ = 2 * μ / 3 := one_mul _
    exact (abs_add_le _ _).trans (add_le_add h1 (GU_bound hμ t))
  have hcert : ∀ t, 0 ≤ QU (-α) (-β) μ (Th μ t) (μ * aU μ t)
      ∧ 0 ≤ 2 * QU (-α) (-β) μ (Th μ t) (μ * aU μ t) - 3 * RU (-α) (-β) μ (Th μ t) (μ * aU μ t) :=
    fun t => by
      have hw := logcosh_nonneg (μ * t)
      have hE := Real.cosh_pos (μ * t)
      have hz : μ * aU μ t = 3 / 2 + Real.log (Real.cosh (μ * t)) := by
        simp only [aU]; field_simp
      have hexp : Real.exp (Real.log (Real.cosh (μ * t))) = Real.cosh (μ * t) := Real.exp_log hE
      have hE1 : 1 + Real.log (Real.cosh (μ * t)) + Real.log (Real.cosh (μ * t)) ^ 2 / 2
          ≤ Real.cosh (μ * t) := by
        have := Real.quadratic_le_exp_of_nonneg hw
        rwa [hexp] at this
      have hE2 : Real.cosh (μ * t) * (1 - Real.log (Real.cosh (μ * t))) ≤ 1 := by
        have h1 := Real.add_one_le_exp (-Real.log (Real.cosh (μ * t)))
        rw [Real.exp_neg, hexp] at h1
        have h2 : Real.cosh (μ * t) * (Real.cosh (μ * t))⁻¹ = 1 := mul_inv_cancel₀ hE.ne'
        nlinarith
      have hSE : (1 / Real.cosh (μ * t) ^ 2) * Real.cosh (μ * t) ^ 2 = 1 := by field_simp
      have hT2 : Th μ t ^ 2 = 1 - 1 / Real.cosh (μ * t) ^ 2 := by rw [← one_sub_Th_sq]; ring
      rw [hz]
      exact ⟨QU_nonneg (α := -α) (β := -β) (μ := μ) hα hβ' hw hT2 hSE hE1 hE2,
        EU_nonneg (α := -α) (β := -β) (μ := μ) hα hβμ hw hT2 hSE hE1 hE2⟩
  have hN : ∀ t, 0 ≤ rhoO (-α) (-β) (aU μ) t + pO (-α) (-β) (aU μ) t := fun t => by
    rw [NU_eq hμ]
    have := (hcert t).1
    have := hS t
    have := hpos t
    positivity
  have hEn : ∀ t, 0 ≤ pO (-α) (-β) (aU μ) t := fun t => by
    have e : pO (-α) (-β) (aU μ) t = (rhoO (-α) (-β) (aU μ) t + pO (-α) (-β) (aU μ) t)
        - rhoO (-α) (-β) (aU μ) t := by ring
    have e2 : 2 * μ ^ 2 * (1 - Th μ t ^ 2) * QU (-α) (-β) μ (Th μ t) (μ * aU μ t)
          / (μ * aU μ t) ^ 4
        - 3 * μ ^ 2 * (1 - Th μ t ^ 2) * RU (-α) (-β) μ (Th μ t) (μ * aU μ t) / (μ * aU μ t) ^ 4
        = μ ^ 2 * (1 - Th μ t ^ 2) * (2 * QU (-α) (-β) μ (Th μ t) (μ * aU μ t)
          - 3 * RU (-α) (-β) μ (Th μ t) (μ * aU μ t)) / (μ * aU μ t) ^ 4 := by ring
    rw [e, NU_eq hμ, RU_eq hμ, e2]
    have := (hcert t).2
    have := hS t
    have := hpos t
    positivity
  exact mir_counter_A ha hm0 (aU_ge hμ) hη hL hY hH hB _ _
    (ein_mir_mem_anomW ha hpos (confFlat_mir ha hpos hη) hN hEn)
    (cauchyTime_mir hpos hm0.le (aU_le hμ))

end

/-- **Rung M2, weak-energy law, on the wedge `β ≥ |α|`, `α < 0`, under global hyperbolicity.**
For every `α < 0` and `β ≥ -α` the weak-energy law `T_anomW α β` violates the Master Conjecture on
globally hyperbolic charts (`x 0` a Cauchy time function): `MC[T_anomW α β, A_gh]` is false. -/
theorem m2gh_wedge :
    ∀ α β : ℝ, α < 0 → -α ≤ β → ¬ MC (T_anomW α β) A_gh := by
  intro α β hα hβ
  have hα' : 0 < -α := by linarith
  have h8 : 0 < 8 / -α := by positivity
  have hμ : 0 < Real.sqrt (8 / -α) := Real.sqrt_pos.mpr h8
  refine clause_wedge hμ α β ?_ hβ
  rw [Real.sq_sqrt h8.le, mul_comm]
  exact div_mul_cancel₀ 8 hα'.ne'

end MasterConjecture
