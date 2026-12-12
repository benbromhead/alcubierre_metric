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

/-- **Null geodesic completeness of the chart** (`A_complete`): every null initial datum
`(p, v)` (`v ≠ 0`, `g_p(v, v) = 0`) is the initial datum of an affinely parametrised geodesic of `g`
defined for every real value of the affine parameter. -/
def A_complete : Admissibility := fun g _ =>
  ∀ (p : Pt) (v : Fin 4 → ℝ), v ≠ 0 → ∑ i, ∑ j, g p i j * v i * v j = 0 →
    ∃ Γ : ℝ → Pt, IsCompleteGeodesic g Γ ∧ Γ 0 = p ∧ vel Γ 0 = v


/-! ## N. Coordinate calculus: `pd` as a Fréchet derivative, chain rule, symmetry -/

open Filter Topology

lemma pd_eq_fderiv {F : Pt → ℝ} {x : Pt} (hF : DifferentiableAt ℝ F x) (μ : Fin 4) :
    pd μ F x = fderiv ℝ F x (Pi.single μ 1) := by
  unfold pd
  have h1 : HasDerivAt (fun s => Function.update x μ s) (Pi.single μ 1) (x μ) :=
    hasDerivAt_update x μ (x μ)
  have h2 : HasFDerivAt F (fderiv ℝ F x) (Function.update x μ (x μ)) := by
    simpa [Function.update_eq_self] using hF.hasFDerivAt
  exact (h2.comp_hasDerivAt (x μ) h1).deriv

lemma fderiv_apply_eq_sum {F : Pt → ℝ} {x : Pt} (hF : DifferentiableAt ℝ F x) (w : Pt) :
    fderiv ℝ F x w = ∑ a, w a * pd a F x := by
  have hw : w = ∑ a, w a • (Pi.single a (1 : ℝ) : Pt) := by
    funext i; simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [hw]
  simp [map_sum, map_smul, pd_eq_fderiv hF]

lemma pd_comp {F : Pt → ℝ} {φ : Pt → Pt} {y : Pt} (hF : DifferentiableAt ℝ F (φ y))
    (hφ : DifferentiableAt ℝ φ y) (j : Fin 4) :
    pd j (fun z => F (φ z)) y = ∑ a, pd a F (φ y) * pd j (fun z => φ z a) y := by
  have hc : DifferentiableAt ℝ (fun z => F (φ z)) y := hF.comp y hφ
  rw [pd_eq_fderiv hc]
  have : fderiv ℝ (fun z => F (φ z)) y = (fderiv ℝ F (φ y)).comp (fderiv ℝ φ y) :=
    fderiv_comp y hF hφ
  rw [this, ContinuousLinearMap.comp_apply, fderiv_apply_eq_sum hF]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [mul_comm]
  congr 1
  have hcomp : DifferentiableAt ℝ (fun z => φ z a) y := (differentiableAt_pi.1 hφ) a
  rw [pd_eq_fderiv hcomp]
  have h3 := (hasFDerivAt_pi'.1 hφ.hasFDerivAt) a
  rw [h3.fderiv]
  rfl

lemma pd_add {F G : Pt → ℝ} {x : Pt} (hF : DifferentiableAt ℝ F x) (hG : DifferentiableAt ℝ G x)
    (μ : Fin 4) : pd μ (fun z => F z + G z) x = pd μ F x + pd μ G x := by
  rw [pd_eq_fderiv (F := fun z => F z + G z) (hF.add hG), pd_eq_fderiv hF, pd_eq_fderiv hG,
    fderiv_fun_add hF hG]; rfl

lemma pd_sub {F G : Pt → ℝ} {x : Pt} (hF : DifferentiableAt ℝ F x) (hG : DifferentiableAt ℝ G x)
    (μ : Fin 4) : pd μ (fun z => F z - G z) x = pd μ F x - pd μ G x := by
  rw [pd_eq_fderiv (F := fun z => F z - G z) (hF.sub hG), pd_eq_fderiv hF, pd_eq_fderiv hG,
    fderiv_fun_sub hF hG]; rfl

lemma pd_mul {F G : Pt → ℝ} {x : Pt} (hF : DifferentiableAt ℝ F x) (hG : DifferentiableAt ℝ G x)
    (μ : Fin 4) : pd μ (fun z => F z * G z) x = pd μ F x * G x + F x * pd μ G x := by
  rw [pd_eq_fderiv (F := fun z => F z * G z) (hF.mul hG), pd_eq_fderiv hF, pd_eq_fderiv hG,
    fderiv_fun_mul hF hG]
  simp; ring

lemma pd_sum {ι : Type*} (s : Finset ι) {F : ι → Pt → ℝ} {x : Pt}
    (hF : ∀ i ∈ s, DifferentiableAt ℝ (F i) x) (μ : Fin 4) :
    pd μ (fun z => ∑ i ∈ s, F i z) x = ∑ i ∈ s, pd μ (F i) x := by
  have hd : DifferentiableAt ℝ (fun z => ∑ i ∈ s, F i z) x :=
    DifferentiableAt.fun_sum hF
  rw [pd_eq_fderiv hd, fderiv_fun_sum hF]
  simp only [ContinuousLinearMap.coe_sum', Finset.sum_apply]
  exact Finset.sum_congr rfl fun i hi => (pd_eq_fderiv (hF i hi) μ).symm

lemma pd_const_mul (c : ℝ) {F : Pt → ℝ} {x : Pt} (hF : DifferentiableAt ℝ F x) (μ : Fin 4) :
    pd μ (fun z => c * F z) x = c * pd μ F x := by
  rw [pd_mul (differentiableAt_const c) hF]
  have : pd μ (fun _ : Pt => c) x = 0 := by simp [pd]
  rw [this]; ring

lemma pd_fun_eq (μ : Fin 4) {F : Pt → ℝ} (hF : Differentiable ℝ F) :
    pd μ F = fun z => fderiv ℝ F z (Pi.single μ 1) := by
  funext z; exact pd_eq_fderiv (hF z) μ

lemma contDiff_pd {F : Pt → ℝ} (hF : ContDiff ℝ ∞ F) (μ : Fin 4) : ContDiff ℝ ∞ (pd μ F) := by
  rw [pd_fun_eq μ (hF.differentiable (by simp))]
  exact (hF.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const

lemma pd_comm {F : Pt → ℝ} (hF : ContDiff ℝ ∞ F) (i j : Fin 4) (x : Pt) :
    pd i (pd j F) x = pd j (pd i F) x := by
  have hd : Differentiable ℝ F := hF.differentiable (by simp)
  have hdd : Differentiable ℝ (fderiv ℝ F) :=
    (hF.fderiv_right (m := 1) (by simp)).differentiable (by simp)
  have key : ∀ a b : Fin 4, pd a (pd b F) x = fderiv ℝ (fderiv ℝ F) x (Pi.single a 1) (Pi.single b 1) := by
    intro a b
    rw [pd_fun_eq b hd]
    have hb : DifferentiableAt ℝ (fun z => fderiv ℝ F z (Pi.single b 1)) x :=
      (hdd x).clm_apply (differentiableAt_const _)
    rw [pd_eq_fderiv hb, fderiv_clm_apply (hdd x) (differentiableAt_const _)]
    simp
  rw [key, key]
  exact (hF.contDiffAt.isSymmSndFDerivAt (by simp)) _ _


lemma cd_diff {F : Pt → ℝ} (hF : ContDiff ℝ ∞ F) (x : Pt) : DifferentiableAt ℝ F x :=
  (hF.differentiable (by simp)) x

/-! ### Pull-back of a metric by a chart map -/

/-- Jacobian matrix `J a j = ∂_j φ^a`. -/
def jac (φ : Pt → Pt) (y : Pt) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.of fun a j => pd j (fun z => φ z a) y

/-- Pull-back `(φ^* h)_lk = J^a_l h_ab J^b_k`. -/
def pull (h : Metric) (φ : Pt → Pt) : Metric :=
  fun y => Matrix.of fun l k => ∑ a, ∑ b, jac φ y a l * h (φ y) a b * jac φ y b k

/-- Second derivatives of the chart map, `K a j l = ∂_j ∂_l φ^a`. -/
def jac2 (φ : Pt → Pt) (y : Pt) (a j l : Fin 4) : ℝ := pd j (fun z => jac φ z a l) y

section Pull
variable {φ : Pt → Pt} {h : Metric}

lemma pull_eq_mul (y : Pt) : pull h φ y = (jac φ y).transpose * h (φ y) * jac φ y := by
  ext l k
  simp only [pull, Matrix.of_apply, Matrix.mul_apply, Matrix.transpose_apply, Finset.sum_mul]
  rw [Finset.sum_comm]

lemma contDiff_jac (hφ : ContDiff ℝ ∞ φ) (a l : Fin 4) : ContDiff ℝ ∞ (fun z => jac φ z a l) := by
  simp only [jac, Matrix.of_apply]
  exact contDiff_pd (contDiff_pi.1 hφ a) l

lemma contDiff_hcomp (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (a b : Fin 4) : ContDiff ℝ ∞ (fun z => h (φ z) a b) :=
  (hh a b).comp hφ

lemma jac2_symm (hφ : ContDiff ℝ ∞ φ) (y : Pt) (a j l : Fin 4) :
    jac2 φ y a j l = jac2 φ y a l j := by
  simp only [jac2, jac, Matrix.of_apply]
  exact pd_comm (contDiff_pi.1 hφ a) j l y

lemma contDiff_pull (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (l k : Fin 4) : ContDiff ℝ ∞ (fun y => pull h φ y l k) := by
  simp only [pull, Matrix.of_apply]
  refine ContDiff.sum fun a _ => ContDiff.sum fun b _ => ?_
  exact ((contDiff_jac hφ a l).mul (contDiff_hcomp hφ hh a b)).mul (contDiff_jac hφ b k)

lemma pd_pull (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (y : Pt) (j l k : Fin 4) :
    pd j (fun z => pull h φ z l k) y = ∑ a, ∑ b,
      (jac2 φ y a j l * h (φ y) a b * jac φ y b k
        + jac φ y a l * (∑ c, pd c (fun p => h p a b) (φ y) * jac φ y c j) * jac φ y b k
        + jac φ y a l * h (φ y) a b * jac2 φ y b j k) := by
  have dJ := fun a l => cd_diff (contDiff_jac hφ a l) y
  have dH := fun a b => cd_diff (contDiff_hcomp hφ hh a b) y
  simp only [pull, Matrix.of_apply]
  rw [pd_sum Finset.univ (F := fun a z => ∑ b, jac φ z a l * h (φ z) a b * jac φ z b k)
    (fun a _ => DifferentiableAt.fun_sum fun b _ => ((dJ a l).mul (dH a b)).mul (dJ b k))]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [pd_sum Finset.univ (F := fun b z => jac φ z a l * h (φ z) a b * jac φ z b k)
    (fun b _ => ((dJ a l).mul (dH a b)).mul (dJ b k))]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [pd_mul (F := fun z => jac φ z a l * h (φ z) a b) (G := fun z => jac φ z b k)
      ((dJ a l).mul (dH a b)) (dJ b k),
    pd_mul (F := fun z => jac φ z a l) (G := fun z => h (φ z) a b) (dJ a l) (dH a b),
    pd_comp (F := fun p => h p a b) (cd_diff (hh a b) (φ y)) (hφ.differentiable (by simp) y)]
  simp only [jac2, jac, Matrix.of_apply]
  ring

end Pull


/-- Lowered Christoffel symbols `Γ_{ljk} = ½ (∂_j g_lk + ∂_k g_lj - ∂_l g_jk)`. -/
def Glow (g : Metric) (x : Pt) (l j k : Fin 4) : ℝ :=
  (pd j (fun y => g y l k) x + pd k (fun y => g y l j) x - pd l (fun y => g y j k) x) / 2

lemma gam_eq_glow (g : Metric) (x : Pt) (i j k : Fin 4) :
    Gam g x i j k = ∑ l, (g x)⁻¹ i l * Glow g x l j k := by
  simp only [Gam, Glow, mul_div_assoc]

section Pull
variable {φ : Pt → Pt} {h : Metric}

lemma glow_pull (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (hsym : ∀ p a b, h p a b = h p b a) (y : Pt) (l j k : Fin 4) :
    Glow (pull h φ) y l j k = ∑ m, jac φ y m l *
      ((∑ a, ∑ b, Glow h (φ y) m a b * jac φ y a j * jac φ y b k)
        + ∑ n, h (φ y) m n * jac2 φ y n j k) := by
  have hf : ∀ a b, (fun p => h p a b) = (fun p => h p b a) := fun a b => funext fun p => hsym p a b
  have hK : ∀ a, jac2 φ y a k j = jac2 φ y a j k := fun a => jac2_symm hφ y a k j
  have hK2 : ∀ a, jac2 φ y a l j = jac2 φ y a j l := fun a => jac2_symm hφ y a l j
  have hK3 : ∀ a, jac2 φ y a l k = jac2 φ y a k l := fun a => jac2_symm hφ y a l k
  simp only [Glow]
  rw [pd_pull hφ hh, pd_pull hφ hh, pd_pull hφ hh]
  simp only [Fin.sum_univ_four, hK, hK2, hK3, hf 1 0, hf 2 0, hf 3 0, hf 2 1, hf 3 1, hf 3 2,
    hsym (φ y) 1 0, hsym (φ y) 2 0, hsym (φ y) 3 0, hsym (φ y) 2 1, hsym (φ y) 3 1, hsym (φ y) 3 2]
  ring

end Pull


section Pull
variable {φ : Pt → Pt} {h : Metric}

lemma sum_inv_mul_one {M : Matrix (Fin 4) (Fin 4) ℝ} (v : Fin 4 → ℝ) (p : Fin 4)
    (hM : M = 1) : ∑ n, M p n * v n = v p := by
  subst hM; simp [Matrix.one_apply]

lemma jgam_pull (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (hsym : ∀ p a b, h p a b = h p b a) (hJ : ∀ y, IsUnit (jac φ y).det)
    (hH : ∀ p, IsUnit (h p).det) (y : Pt) (p j k : Fin 4) :
    ∑ i, jac φ y p i * Gam (pull h φ) y i j k
      = (∑ a, ∑ b, Gam h (φ y) p a b * jac φ y a j * jac φ y b k) + jac2 φ y p j k := by
  set J := jac φ y with hJdef
  set H := h (φ y) with hHdef
  have hinv : (pull h φ y)⁻¹ = J⁻¹ * (H⁻¹ * (J.transpose)⁻¹) := by
    rw [pull_eq_mul, Matrix.mul_inv_rev, Matrix.mul_inv_rev]
  have hJinv : J * J⁻¹ = 1 := Matrix.mul_nonsing_inv _ (hJ y)
  have hT : (J.transpose)⁻¹ * J.transpose = 1 :=
    Matrix.nonsing_inv_mul _ (by rw [Matrix.det_transpose]; exact hJ y)
  have hHH : H⁻¹ * H = 1 := Matrix.nonsing_inv_mul _ (hH _)
  have hA : J * (pull h φ y)⁻¹ = H⁻¹ * (J.transpose)⁻¹ := by
    rw [hinv, ← Matrix.mul_assoc, hJinv, Matrix.one_mul]
  have hAJ : H⁻¹ * (J.transpose)⁻¹ * J.transpose = H⁻¹ := by
    rw [Matrix.mul_assoc, hT, Matrix.mul_one]
  have e1 : ∑ i, J p i * Gam (pull h φ) y i j k
      = ∑ l, (J * (pull h φ y)⁻¹) p l * Glow (pull h φ) y l j k := by
    simp only [gam_eq_glow, Matrix.mul_apply, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun i _ => by ring
  rw [e1, hA]
  simp only [glow_pull hφ hh hsym]
  set X : Fin 4 → ℝ := fun m => (∑ a, ∑ b, Glow h (φ y) m a b * J a j * J b k)
      + ∑ n, H m n * jac2 φ y n j k with hX
  have e2 : ∑ l, (H⁻¹ * (J.transpose)⁻¹) p l * ∑ m, J m l * X m
      = ∑ m, (H⁻¹ * (J.transpose)⁻¹ * J.transpose) p m * X m := by
    simp only [Matrix.mul_apply (M := H⁻¹ * (J.transpose)⁻¹) (N := J.transpose),
      Matrix.transpose_apply, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun m _ => Finset.sum_congr rfl fun l _ => by ring
  rw [e2, hAJ]
  simp only [hX, mul_add, Finset.sum_add_distrib]
  congr 1
  · simp only [gam_eq_glow, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun m _ => by ring
  · have e3 : ∑ m, H⁻¹ p m * ∑ n, H m n * jac2 φ y n j k
        = ∑ n, (H⁻¹ * H) p n * jac2 φ y n j k := by
      simp only [Matrix.mul_apply, Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun n _ => Finset.sum_congr rfl fun m _ => by ring
    rw [e3]
    exact sum_inv_mul_one (fun n => jac2 φ y n j k) p hHH

end Pull


/-! ### Smoothness of determinants, inverses, Christoffel symbols -/

lemma contDiff_det {M : Pt → Matrix (Fin 4) (Fin 4) ℝ}
    (hM : ∀ i j, ContDiff ℝ ∞ (fun z => M z i j)) : ContDiff ℝ ∞ (fun z => (M z).det) := by
  simp only [Matrix.det_apply]
  refine ContDiff.sum fun σ _ => ?_
  simp only [Units.smul_def, zsmul_eq_mul]
  exact contDiff_const.mul (contDiff_prod fun i _ => hM (σ i) i)

lemma contDiff_inv {M : Pt → Matrix (Fin 4) (Fin 4) ℝ}
    (hM : ∀ i j, ContDiff ℝ ∞ (fun z => M z i j)) (hdet : ∀ z, (M z).det ≠ 0) (i j : Fin 4) :
    ContDiff ℝ ∞ (fun z => (M z)⁻¹ i j) := by
  have e : (fun z => (M z)⁻¹ i j) = fun z => ((M z).det)⁻¹ * (M z).adjugate i j := by
    funext z
    rw [Matrix.inv_def, Ring.inverse_eq_inv']
    simp [Matrix.smul_apply]
  rw [e]
  refine ((contDiff_det hM).inv hdet).mul ?_
  simp only [Matrix.adjugate_apply]
  refine contDiff_det fun r c => ?_
  simp only [Matrix.updateRow_apply]
  split_ifs
  · exact contDiff_const
  · exact hM r c

lemma contDiff_gam {g : Metric} (hg : ∀ a b, ContDiff ℝ ∞ (fun p => g p a b))
    (hdet : ∀ z, (g z).det ≠ 0) (i j k : Fin 4) : ContDiff ℝ ∞ (fun z => Gam g z i j k) := by
  simp only [Gam]
  refine ContDiff.sum fun l _ => ?_
  refine ((contDiff_inv hg hdet i l).mul ?_).div_const 2
  exact ((contDiff_pd (hg l k) j).add (contDiff_pd (hg l j) k)).sub (contDiff_pd (hg j k) l)

lemma gam_symm {g : Metric} (hsym : ∀ p a b, g p a b = g p b a) (x : Pt) (i j k : Fin 4) :
    Gam g x i j k = Gam g x i k j := by
  have hf : ∀ a b, (fun y => g y a b) = (fun y => g y b a) := fun a b => funext fun y => hsym y a b
  simp only [Gam]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [hf j k]; ring


/-- `Γ̃^p_bd = Γ_h^p_qr J^q_b J^r_d + ∂_b ∂_d φ^p` (equals `J^p_a Γ_g^a_bd`). -/
def Gtil (h : Metric) (φ : Pt → Pt) (z : Pt) (p b d : Fin 4) : ℝ :=
  (∑ a, ∑ e, Gam h (φ z) p a e * jac φ z a b * jac φ z e d) + jac2 φ z p b d

/-- Third derivatives of the chart map. -/
def jac3 (φ : Pt → Pt) (y : Pt) (p c b d : Fin 4) : ℝ := pd c (fun z => jac2 φ z p b d) y

section Pull
variable {φ : Pt → Pt} {h : Metric}

lemma contDiff_jac2 (hφ : ContDiff ℝ ∞ φ) (a j l : Fin 4) :
    ContDiff ℝ ∞ (fun z => jac2 φ z a j l) := by
  simp only [jac2]; exact contDiff_pd (contDiff_jac hφ a l) j

lemma jac3_symm (hφ : ContDiff ℝ ∞ φ) (y : Pt) (p c b d : Fin 4) :
    jac3 φ y p c b d = jac3 φ y p d b c := by
  have hp := contDiff_pi.1 hφ p
  have h1 : ∀ u v : Fin 4, (fun z => jac2 φ z p u v) = pd u (pd v (fun z => φ z p)) := by
    intro u v; funext z; simp [jac2, jac]
  simp only [jac3, h1]
  have e1 : pd b (pd c (fun z => φ z p)) = pd c (pd b (fun z => φ z p)) :=
    funext fun z => pd_comm hp b c z
  have e2 : pd d (pd b (fun z => φ z p)) = pd b (pd d (fun z => φ z p)) :=
    funext fun z => pd_comm hp d b z
  rw [e1, pd_comm (contDiff_pd hp b) d c y, ← e2]

lemma pd_gtil (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (hdet : ∀ z, (h z).det ≠ 0) (y : Pt) (c p b d : Fin 4) :
    pd c (fun z => Gtil h φ z p b d) y =
      (∑ a, ∑ e, ((∑ m, pd m (fun x => Gam h x p a e) (φ y) * jac φ y m c)
          * jac φ y a b * jac φ y e d
        + Gam h (φ y) p a e * jac2 φ y a c b * jac φ y e d
        + Gam h (φ y) p a e * jac φ y a b * jac2 φ y e c d)) + jac3 φ y p c b d := by
  have dJ := fun a l => cd_diff (contDiff_jac hφ a l) y
  have dG := fun a e => cd_diff ((contDiff_gam hh hdet p a e).comp hφ) y
  have dK := fun a l => cd_diff (contDiff_jac2 hφ p a l) y
  simp only [Gtil]
  rw [pd_add (F := fun z => ∑ a, ∑ e, Gam h (φ z) p a e * jac φ z a b * jac φ z e d)
    (G := fun z => jac2 φ z p b d)
    (DifferentiableAt.fun_sum fun a _ => DifferentiableAt.fun_sum fun e _ =>
      ((dG a e).mul (dJ a b)).mul (dJ e d)) (dK b d)]
  congr 1
  rw [pd_sum Finset.univ (F := fun a z => ∑ e, Gam h (φ z) p a e * jac φ z a b * jac φ z e d)
    (fun a _ => DifferentiableAt.fun_sum fun e _ => ((dG a e).mul (dJ a b)).mul (dJ e d))]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [pd_sum Finset.univ (F := fun e z => Gam h (φ z) p a e * jac φ z a b * jac φ z e d)
    (fun e _ => ((dG a e).mul (dJ a b)).mul (dJ e d))]
  refine Finset.sum_congr rfl fun e _ => ?_
  rw [pd_mul (F := fun z => Gam h (φ z) p a e * jac φ z a b) (G := fun z => jac φ z e d)
      ((dG a e).mul (dJ a b)) (dJ e d),
    pd_mul (F := fun z => Gam h (φ z) p a e) (G := fun z => jac φ z a b) (dG a e) (dJ a b),
    pd_comp (F := fun x => Gam h x p a e) (cd_diff (contDiff_gam hh hdet p a e) (φ y))
      (hφ.differentiable (by simp) y)]
  simp only [jac2, jac, Matrix.of_apply]
  ring

lemma jpdgam_pull (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (hsym : ∀ p a b, h p a b = h p b a) (hJ : ∀ y, IsUnit (jac φ y).det)
    (hH : ∀ p, IsUnit (h p).det) (y : Pt) (c p b d : Fin 4) :
    ∑ a, (jac2 φ y p c a * Gam (pull h φ) y a b d
        + jac φ y p a * pd c (fun z => Gam (pull h φ) z a b d) y)
      = pd c (fun z => Gtil h φ z p b d) y := by
  have hdetg : ∀ z, (pull h φ z).det ≠ 0 := by
    intro z; rw [pull_eq_mul, Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose]
    exact mul_ne_zero (mul_ne_zero (hJ z).ne_zero (hH _).ne_zero) (hJ z).ne_zero
  have hgs : ∀ a b, ContDiff ℝ ∞ (fun z => pull h φ z a b) := contDiff_pull hφ hh
  have efun : (fun z => ∑ a, jac φ z p a * Gam (pull h φ) z a b d)
      = fun z => Gtil h φ z p b d := by
    funext z; rw [jgam_pull hφ hh hsym hJ hH]; rfl
  rw [← efun]
  have dJ := fun a l => cd_diff (contDiff_jac hφ a l) y
  have dG := fun a => cd_diff (contDiff_gam hgs hdetg a b d) y
  rw [pd_sum Finset.univ (F := fun a z => jac φ z p a * Gam (pull h φ) z a b d)
    (fun a _ => (dJ p a).mul (dG a))]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [pd_mul (F := fun z => jac φ z p a) (G := fun z => Gam (pull h φ) z a b d) (dJ p a) (dG a)]
  rfl

end Pull


section Pull
variable {φ : Pt → Pt} {h : Metric}

lemma riem_pull (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (hsym : ∀ p a b, h p a b = h p b a) (hJ : ∀ y, IsUnit (jac φ y).det)
    (hH : ∀ p, IsUnit (h p).det) (y : Pt) (p b c d : Fin 4) :
    ∑ a, jac φ y p a * Riem (pull h φ) y a b c d
      = ∑ q, ∑ r, ∑ s, Riem h (φ y) p q r s * jac φ y q b * jac φ y r c * jac φ y s d := by
  have hdet : ∀ z, (h z).det ≠ 0 := fun z => (hH z).ne_zero
  have E1c := jpdgam_pull hφ hh hsym hJ hH y c p b d
  have E1d := jpdgam_pull hφ hh hsym hJ hH y d p b c
  rw [pd_gtil hφ hh hdet] at E1c E1d
  have E3 := fun r u v => jgam_pull hφ hh hsym hJ hH y r u v
  have hG : ∀ (x : Pt) (i u v : Fin 4), Gam h x i u v = Gam h x i v u := gam_symm hsym
  have hGf : ∀ i u v : Fin 4, (fun x => Gam h x i u v) = (fun x => Gam h x i v u) :=
    fun i u v => funext fun x => hG x i u v
  have hK := jac2_symm hφ y
  have hL : jac3 φ y p d b c = jac3 φ y p c b d := (jac3_symm hφ y p c b d).symm
  have E3pc := fun e => E3 p c e
  have E3pd := fun e => E3 p d e
  have E3bd := fun r => E3 r b d
  have E3bc := fun r => E3 r b c
  simp only [Riem, Finset.mul_sum, mul_add, mul_sub]
  have hKcb : ∀ a, jac2 φ y a c b = jac2 φ y a b c := fun a => hK a c b
  have hKdb : ∀ a, jac2 φ y a d b = jac2 φ y a b d := fun a => hK a d b
  have hKdc : ∀ a, jac2 φ y a d c = jac2 φ y a c d := fun a => hK a d c
  simp only [Fin.sum_univ_four, hKcb, hKdb, hKdc, hL, hG (φ y) _ 1 0, hG (φ y) _ 2 0,
    hG (φ y) _ 3 0, hG (φ y) _ 2 1, hG (φ y) _ 3 1, hG (φ y) _ 3 2, hGf _ 1 0, hGf _ 2 0,
    hGf _ 3 0, hGf _ 2 1, hGf _ 3 1, hGf _ 3 2] at E1c E1d E3pc E3pd E3bd E3bc ⊢
  linear_combination E1c - E1d
    + Gam (pull h φ) y 0 b d * E3pc 0 + Gam (pull h φ) y 1 b d * E3pc 1
    + Gam (pull h φ) y 2 b d * E3pc 2 + Gam (pull h φ) y 3 b d * E3pc 3
    - Gam (pull h φ) y 0 b c * E3pd 0 - Gam (pull h φ) y 1 b c * E3pd 1
    - Gam (pull h φ) y 2 b c * E3pd 2 - Gam (pull h φ) y 3 b c * E3pd 3
    + (Gam h (φ y) p 0 0 * jac φ y 0 c + Gam h (φ y) p 0 1 * jac φ y 1 c
        + Gam h (φ y) p 0 2 * jac φ y 2 c + Gam h (φ y) p 0 3 * jac φ y 3 c) * E3bd 0
    + (Gam h (φ y) p 0 1 * jac φ y 0 c + Gam h (φ y) p 1 1 * jac φ y 1 c
        + Gam h (φ y) p 1 2 * jac φ y 2 c + Gam h (φ y) p 1 3 * jac φ y 3 c) * E3bd 1
    + (Gam h (φ y) p 0 2 * jac φ y 0 c + Gam h (φ y) p 1 2 * jac φ y 1 c
        + Gam h (φ y) p 2 2 * jac φ y 2 c + Gam h (φ y) p 2 3 * jac φ y 3 c) * E3bd 2
    + (Gam h (φ y) p 0 3 * jac φ y 0 c + Gam h (φ y) p 1 3 * jac φ y 1 c
        + Gam h (φ y) p 2 3 * jac φ y 2 c + Gam h (φ y) p 3 3 * jac φ y 3 c) * E3bd 3
    - (Gam h (φ y) p 0 0 * jac φ y 0 d + Gam h (φ y) p 0 1 * jac φ y 1 d
        + Gam h (φ y) p 0 2 * jac φ y 2 d + Gam h (φ y) p 0 3 * jac φ y 3 d) * E3bc 0
    - (Gam h (φ y) p 0 1 * jac φ y 0 d + Gam h (φ y) p 1 1 * jac φ y 1 d
        + Gam h (φ y) p 1 2 * jac φ y 2 d + Gam h (φ y) p 1 3 * jac φ y 3 d) * E3bc 1
    - (Gam h (φ y) p 0 2 * jac φ y 0 d + Gam h (φ y) p 1 2 * jac φ y 1 d
        + Gam h (φ y) p 2 2 * jac φ y 2 d + Gam h (φ y) p 2 3 * jac φ y 3 d) * E3bc 2
    - (Gam h (φ y) p 0 3 * jac φ y 0 d + Gam h (φ y) p 1 3 * jac φ y 1 d
        + Gam h (φ y) p 2 3 * jac φ y 2 d + Gam h (φ y) p 3 3 * jac φ y 3 d) * E3bc 3

end Pull


section Pull
variable {φ : Pt → Pt} {h : Metric}

lemma ric_pull (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (hsym : ∀ p a b, h p a b = h p b a) (hJ : ∀ y, IsUnit (jac φ y).det)
    (hH : ∀ p, IsUnit (h p).det) (y : Pt) (b d : Fin 4) :
    Ric (pull h φ) y b d = ∑ q, ∑ s, Ric h (φ y) q s * jac φ y q b * jac φ y s d := by
  set J := jac φ y with hJdef
  have hJJ : J⁻¹ * J = 1 := Matrix.nonsing_inv_mul _ (hJ y)
  have hJJ' : J * J⁻¹ = 1 := Matrix.mul_nonsing_inv _ (hJ y)
  let N : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun p r =>
    ∑ q, ∑ s, Riem h (φ y) p q r s * J q b * J s d
  have step1 : ∀ c, Riem (pull h φ) y c b c d
      = ∑ p, J⁻¹ c p * ∑ a, J p a * Riem (pull h φ) y a b c d := by
    intro c
    have e : ∑ p, J⁻¹ c p * ∑ a, J p a * Riem (pull h φ) y a b c d
        = ∑ a, (J⁻¹ * J) c a * Riem (pull h φ) y a b c d := by
      simp only [Matrix.mul_apply, Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun p _ => by ring
    rw [e, hJJ]; simp [Matrix.one_apply]
  have step2 : ∀ p c, ∑ a, J p a * Riem (pull h φ) y a b c d = (N * J) p c := by
    intro p c
    rw [riem_pull hφ hh hsym hJ hH y p b c d]
    simp only [N, Matrix.mul_apply, Matrix.of_apply, Fin.sum_univ_four]
    ring
  have e1 : Ric (pull h φ) y b d = Matrix.trace (J⁻¹ * (N * J)) := by
    simp only [Ric, Matrix.trace, Matrix.diag, Matrix.mul_apply (M := J⁻¹)]
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [step1 c]
    exact Finset.sum_congr rfl fun p _ => by rw [step2 p c]
  rw [e1, Matrix.trace_mul_comm, Matrix.mul_assoc, hJJ', Matrix.mul_one]
  simp only [N, Matrix.trace, Matrix.diag, Matrix.of_apply, Ric, Fin.sum_univ_four]
  ring

end Pull


lemma contDiff_riem {g : Metric} (hg : ∀ a b, ContDiff ℝ ∞ (fun p => g p a b))
    (hdet : ∀ z, (g z).det ≠ 0) (a b c d : Fin 4) : ContDiff ℝ ∞ (fun z => Riem g z a b c d) := by
  simp only [Riem]
  refine ((contDiff_pd (contDiff_gam hg hdet a b d) c).sub
    (contDiff_pd (contDiff_gam hg hdet a b c) d)).add (ContDiff.sum fun e _ => ?_)
  exact ((contDiff_gam hg hdet a c e).mul (contDiff_gam hg hdet e b d)).sub
    ((contDiff_gam hg hdet a d e).mul (contDiff_gam hg hdet e b c))

lemma contDiff_ric {g : Metric} (hg : ∀ a b, ContDiff ℝ ∞ (fun p => g p a b))
    (hdet : ∀ z, (g z).det ≠ 0) (b d : Fin 4) : ContDiff ℝ ∞ (fun z => Ric g z b d) := by
  simp only [Ric]; exact ContDiff.sum fun c _ => contDiff_riem hg hdet c b c d

lemma contDiff_scal {g : Metric} (hg : ∀ a b, ContDiff ℝ ∞ (fun p => g p a b))
    (hdet : ∀ z, (g z).det ≠ 0) : ContDiff ℝ ∞ (scal g) := by
  have : scal g = fun z => ∑ i, ∑ j, (g z)⁻¹ i j * Ric g z i j := rfl
  rw [this]
  exact ContDiff.sum fun i _ => ContDiff.sum fun j _ =>
    (contDiff_inv hg hdet i j).mul (contDiff_ric hg hdet i j)

lemma sum_sum_mul_eq_trace (A B : Matrix (Fin 4) (Fin 4) ℝ) :
    ∑ i, ∑ j, A i j * B i j = Matrix.trace (A * B.transpose) := by
  simp [Matrix.trace, Matrix.mul_apply]

section Pull
variable {φ : Pt → Pt} {h : Metric}

lemma ricM_pull (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (hsym : ∀ p a b, h p a b = h p b a) (hJ : ∀ y, IsUnit (jac φ y).det)
    (hH : ∀ p, IsUnit (h p).det) (y : Pt) :
    (Matrix.of fun b d => Ric (pull h φ) y b d)
      = (jac φ y).transpose * Matrix.of (fun q s => Ric h (φ y) q s) * jac φ y := by
  ext b d
  rw [Matrix.of_apply, ric_pull hφ hh hsym hJ hH]
  simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply, Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun s _ => by ring

lemma inv_pull (hJ : ∀ y, IsUnit (jac φ y).det) (y : Pt) :
    (pull h φ y)⁻¹ = (jac φ y)⁻¹ * ((h (φ y))⁻¹ * ((jac φ y).transpose)⁻¹) := by
  rw [pull_eq_mul, Matrix.mul_inv_rev, Matrix.mul_inv_rev]

lemma scal_pull (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (hsym : ∀ p a b, h p a b = h p b a) (hJ : ∀ y, IsUnit (jac φ y).det)
    (hH : ∀ p, IsUnit (h p).det) (y : Pt) : scal (pull h φ) y = scal h (φ y) := by
  set J := jac φ y
  have hJJ' : J * J⁻¹ = 1 := Matrix.mul_nonsing_inv _ (hJ y)
  have hT : (J.transpose)⁻¹ * J.transpose = 1 :=
    Matrix.nonsing_inv_mul _ (by rw [Matrix.det_transpose]; exact hJ y)
  have e1 : scal (pull h φ) y = Matrix.trace ((pull h φ y)⁻¹ *
      (Matrix.of fun b d => Ric (pull h φ) y b d).transpose) := by
    rw [← sum_sum_mul_eq_trace]; rfl
  have e2 : scal h (φ y) = Matrix.trace ((h (φ y))⁻¹ *
      (Matrix.of fun b d => Ric h (φ y) b d).transpose) := by
    rw [← sum_sum_mul_eq_trace]; rfl
  rw [e1, e2, ricM_pull hφ hh hsym hJ hH, inv_pull hJ]
  simp only [Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.mul_assoc]
  rw [← Matrix.mul_assoc ((J.transpose)⁻¹) J.transpose, hT, Matrix.one_mul,
    Matrix.trace_mul_comm, Matrix.mul_assoc, Matrix.mul_assoc, hJJ', Matrix.mul_one]

end Pull


section Pull
variable {φ : Pt → Pt} {h : Metric}

lemma pd_comp_fun {f : Pt → ℝ} (hf : ContDiff ℝ ∞ f) (hφ : ContDiff ℝ ∞ φ) (j : Fin 4) :
    pd j (fun z => f (φ z)) = fun z => ∑ a, pd a f (φ z) * jac φ z a j := by
  funext z
  rw [pd_comp (cd_diff hf (φ z)) (hφ.differentiable (by simp) z)]
  rfl

lemma hess_pull (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (hsym : ∀ p a b, h p a b = h p b a) (hJ : ∀ y, IsUnit (jac φ y).det)
    (hH : ∀ p, IsUnit (h p).det) {f : Pt → ℝ} (hf : ContDiff ℝ ∞ f) (y : Pt) (i j : Fin 4) :
    hess (pull h φ) (fun z => f (φ z)) y i j
      = ∑ a, ∑ b, hess h f (φ y) a b * jac φ y a i * jac φ y b j := by
  have dJ := fun a l => cd_diff (contDiff_jac hφ a l) y
  have dF := fun a => cd_diff ((contDiff_pd hf a).comp hφ) y
  have e1 : pd i (pd j (fun z => f (φ z))) y
      = ∑ a, ((∑ b, pd b (pd a f) (φ y) * jac φ y b i) * jac φ y a j
          + pd a f (φ y) * jac2 φ y a i j) := by
    rw [pd_comp_fun hf hφ j]
    rw [pd_sum Finset.univ (F := fun a z => pd a f (φ z) * jac φ z a j)
      (fun a _ => (dF a).mul (dJ a j))]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [pd_mul (F := fun z => pd a f (φ z)) (G := fun z => jac φ z a j) (dF a) (dJ a j),
      pd_comp (F := pd a f) (cd_diff (contDiff_pd hf a) (φ y)) (hφ.differentiable (by simp) y)]
    rfl
  have e2 : ∀ k, pd k (fun z => f (φ z)) y = ∑ a, pd a f (φ y) * jac φ y a k := by
    intro k; rw [pd_comp_fun hf hφ k]
  have E3 := fun a => jgam_pull hφ hh hsym hJ hH y a i j
  have hc : ∀ a b, pd a (pd b f) (φ y) = pd b (pd a f) (φ y) := fun a b => pd_comm hf a b (φ y)
  have hG : ∀ (x : Pt) (k u v : Fin 4), Gam h x k u v = Gam h x k v u := gam_symm hsym
  simp only [hess, e1, e2]
  simp only [Fin.sum_univ_four, hc 1 0, hc 2 0, hc 3 0, hc 2 1, hc 3 1, hc 3 2,
    hG (φ y) _ 1 0, hG (φ y) _ 2 0, hG (φ y) _ 3 0, hG (φ y) _ 2 1, hG (φ y) _ 3 1,
    hG (φ y) _ 3 2] at E3 ⊢
  linear_combination -(pd 0 f (φ y) * E3 0) - pd 1 f (φ y) * E3 1 - pd 2 f (φ y) * E3 2
    - pd 3 f (φ y) * E3 3

lemma box_pull (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (hsym : ∀ p a b, h p a b = h p b a) (hJ : ∀ y, IsUnit (jac φ y).det)
    (hH : ∀ p, IsUnit (h p).det) {f : Pt → ℝ} (hf : ContDiff ℝ ∞ f) (y : Pt) :
    box (pull h φ) (fun z => f (φ z)) y = box h f (φ y) := by
  set J := jac φ y
  have hJJ' : J * J⁻¹ = 1 := Matrix.mul_nonsing_inv _ (hJ y)
  have hT : (J.transpose)⁻¹ * J.transpose = 1 :=
    Matrix.nonsing_inv_mul _ (by rw [Matrix.det_transpose]; exact hJ y)
  have hM : (Matrix.of fun i j => hess (pull h φ) (fun z => f (φ z)) y i j)
      = J.transpose * Matrix.of (fun a b => hess h f (φ y) a b) * J := by
    ext i j
    rw [Matrix.of_apply, hess_pull hφ hh hsym hJ hH hf]
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply, Finset.sum_mul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun s _ => by ring
  have e1 : box (pull h φ) (fun z => f (φ z)) y = Matrix.trace ((pull h φ y)⁻¹ *
      (Matrix.of fun i j => hess (pull h φ) (fun z => f (φ z)) y i j).transpose) := by
    rw [← sum_sum_mul_eq_trace]; rfl
  have e2 : box h f (φ y) = Matrix.trace ((h (φ y))⁻¹ *
      (Matrix.of fun a b => hess h f (φ y) a b).transpose) := by
    rw [← sum_sum_mul_eq_trace]; rfl
  rw [e1, e2, hM, inv_pull hJ]
  simp only [Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.mul_assoc]
  rw [← Matrix.mul_assoc ((J.transpose)⁻¹) J.transpose, hT, Matrix.one_mul,
    Matrix.trace_mul_comm, Matrix.mul_assoc, Matrix.mul_assoc, hJJ', Matrix.mul_one]

end Pull


lemma contr_eq_trace (A R : Matrix (Fin 4) (Fin 4) ℝ) :
    (∑ c, ∑ d, ∑ e, ∑ f, A c e * A d f * R c d * R e f)
      = Matrix.trace (A * R * A.transpose * R.transpose) := by
  simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_four]
  ring

section Pull
variable {φ : Pt → Pt} {h : Metric}

lemma t1_pull (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (hsym : ∀ p a b, h p a b = h p b a) (hJ : ∀ y, IsUnit (jac φ y).det)
    (hH : ∀ p, IsUnit (h p).det) (y : Pt) (i j : Fin 4) :
    (∑ c, ∑ e, (pull h φ y)⁻¹ c e * Ric (pull h φ) y i c * Ric (pull h φ) y e j)
      = ∑ a, ∑ b, (∑ c, ∑ e, (h (φ y))⁻¹ c e * Ric h (φ y) a c * Ric h (φ y) e b)
          * jac φ y a i * jac φ y b j := by
  set J := jac φ y
  set R := Matrix.of fun q s => Ric h (φ y) q s
  have hJJ' : J * J⁻¹ = 1 := Matrix.mul_nonsing_inv _ (hJ y)
  have hT : (J.transpose)⁻¹ * J.transpose = 1 :=
    Matrix.nonsing_inv_mul _ (by rw [Matrix.det_transpose]; exact hJ y)
  have hM := ricM_pull hφ hh hsym hJ hH y
  have key : (Matrix.of fun b d => Ric (pull h φ) y b d) * (pull h φ y)⁻¹
      * (Matrix.of fun b d => Ric (pull h φ) y b d)
      = J.transpose * (R * (h (φ y))⁻¹ * R) * J := by
    rw [hM, inv_pull hJ]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc J (J⁻¹), hJJ', Matrix.one_mul,
      ← Matrix.mul_assoc ((J.transpose)⁻¹) J.transpose, hT, Matrix.one_mul]
  have l1 := congrFun (congrFun key i) j
  simp only [Matrix.mul_apply, Matrix.of_apply, Matrix.transpose_apply] at l1
  rw [show (∑ c, ∑ e, (pull h φ y)⁻¹ c e * Ric (pull h φ) y i c * Ric (pull h φ) y e j)
      = ∑ e, (∑ c, Ric (pull h φ) y i c * (pull h φ y)⁻¹ c e) * Ric (pull h φ) y e j by
    simp only [Finset.sum_mul]; rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun e _ => Finset.sum_congr rfl fun c _ => by ring]
  rw [l1]
  simp only [R, Matrix.of_apply, Fin.sum_univ_four]
  ring

lemma t2_pull (hφ : ContDiff ℝ ∞ φ) (hh : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b))
    (hsym : ∀ p a b, h p a b = h p b a) (hJ : ∀ y, IsUnit (jac φ y).det)
    (hH : ∀ p, IsUnit (h p).det) (y : Pt) :
    (∑ c, ∑ d, ∑ e, ∑ f, (pull h φ y)⁻¹ c e * (pull h φ y)⁻¹ d f
        * Ric (pull h φ) y c d * Ric (pull h φ) y e f)
      = ∑ c, ∑ d, ∑ e, ∑ f, (h (φ y))⁻¹ c e * (h (φ y))⁻¹ d f
        * Ric h (φ y) c d * Ric h (φ y) e f := by
  have hJy : IsUnit (jac φ y).det := hJ y
  have hJTy : IsUnit (jac φ y).transpose.det := by rw [Matrix.det_transpose]; exact hJ y
  have c1 := fun B : Matrix (Fin 4) (Fin 4) ℝ => Matrix.mul_nonsing_inv_cancel_left (jac φ y) B hJy
  have c2 := fun B : Matrix (Fin 4) (Fin 4) ℝ =>
    Matrix.nonsing_inv_mul_cancel_left (jac φ y).transpose B hJTy
  have e1 := contr_eq_trace ((pull h φ y)⁻¹) (Matrix.of fun b d => Ric (pull h φ) y b d)
  have e2 := contr_eq_trace ((h (φ y))⁻¹) (Matrix.of fun b d => Ric h (φ y) b d)
  simp only [Matrix.of_apply] at e1 e2
  rw [e1, e2, ricM_pull hφ hh hsym hJ hH, inv_pull hJ]
  simp only [Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.transpose_nonsing_inv,
    Matrix.mul_assoc, c1, c2]
  rw [Matrix.trace_mul_comm]
  simp only [Matrix.mul_assoc, Matrix.mul_nonsing_inv (jac φ y) hJy, Matrix.mul_one]

end Pull


section Pull
variable {φ : Pt → Pt} {h : Metric}

/-- Hypotheses on a chart map and a metric for the naturality lemmas. -/
structure PullOK (h : Metric) (φ : Pt → Pt) : Prop where
  smooth : ContDiff ℝ ∞ φ
  hsmooth : ∀ a b, ContDiff ℝ ∞ (fun p => h p a b)
  hsym : ∀ p a b, h p a b = h p b a
  jdet : ∀ y, IsUnit (jac φ y).det
  hdet : ∀ p, IsUnit (h p).det

lemma scal_pull_fun (H : PullOK h φ) : scal (pull h φ) = fun z => scal h (φ z) :=
  funext fun z => scal_pull H.smooth H.hsmooth H.hsym H.jdet H.hdet z

/-- `(J^T X J)_ij` written as a double sum. -/
def tr2 (φ : Pt → Pt) (y : Pt) (X : Fin 4 → Fin 4 → ℝ) (i j : Fin 4) : ℝ :=
  ∑ a, ∑ b, X a b * jac φ y a i * jac φ y b j

lemma tr2_lin (y : Pt) (X Y : Fin 4 → Fin 4 → ℝ) (c d : ℝ) (i j : Fin 4) :
    tr2 φ y (fun a b => c * X a b + d * Y a b) i j = c * tr2 φ y X i j + d * tr2 φ y Y i j := by
  simp only [tr2, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring

lemma pull_eq_tr2 (y : Pt) (i j : Fin 4) : pull h φ y i j = tr2 φ y (h (φ y)) i j := by
  simp only [pull, tr2, Matrix.of_apply]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring

lemma ein_pull (H : PullOK h φ) (y : Pt) (i j : Fin 4) :
    Ein (pull h φ) y i j = ∑ a, ∑ b, Ein h (φ y) a b * jac φ y a i * jac φ y b j := by
  have e := tr2_lin (φ := φ) y (fun a b => Ric h (φ y) a b) (h (φ y)) 1 (-(scal h (φ y) / 2)) i j
  simp only [one_mul] at e
  change _ = tr2 φ y (fun a b => Ein h (φ y) a b) i j
  simp only [Ein, scal_pull H.smooth H.hsmooth H.hsym H.jdet H.hdet, pull_eq_tr2]
  rw [show (fun a b => Ric h (φ y) a b - scal h (φ y) / 2 * h (φ y) a b)
      = fun a b => Ric h (φ y) a b + -(scal h (φ y) / 2) * h (φ y) a b by
    funext a b; ring, e, ric_pull H.smooth H.hsmooth H.hsym H.jdet H.hdet]
  simp only [tr2]; ring

lemma h1_pull (H : PullOK h φ) (y : Pt) (i j : Fin 4) :
    H1 (pull h φ) y i j = ∑ a, ∑ b, H1 h (φ y) a b * jac φ y a i * jac φ y b j := by
  have hs := contDiff_scal H.hsmooth (fun z => (H.hdet z).ne_zero)
  change _ = tr2 φ y (fun a b => H1 h (φ y) a b) i j
  set R := scal h (φ y)
  set B := box h (scal h) (φ y)
  have e : (fun a b => H1 h (φ y) a b) = fun a b =>
      2 * (1 * hess h (scal h) (φ y) a b + (-B) * h (φ y) a b)
        + 1 * ((R ^ 2 / 2) * h (φ y) a b + (-2 * R) * Ric h (φ y) a b) := by
    funext a b; simp only [H1, B, R]; ring
  rw [e, tr2_lin y (fun a b => 1 * hess h (scal h) (φ y) a b + (-B) * h (φ y) a b)
      (fun a b => (R ^ 2 / 2) * h (φ y) a b + (-2 * R) * Ric h (φ y) a b) 2 1 i j,
    tr2_lin y (fun a b => hess h (scal h) (φ y) a b) (h (φ y)) 1 (-B) i j,
    tr2_lin y (h (φ y)) (fun a b => Ric h (φ y) a b) (R ^ 2 / 2) (-2 * R) i j]
  simp only [H1, scal_pull_fun H, hess_pull H.smooth H.hsmooth H.hsym H.jdet H.hdet hs,
    box_pull H.smooth H.hsmooth H.hsym H.jdet H.hdet hs,
    ric_pull H.smooth H.hsmooth H.hsym H.jdet H.hdet, pull_eq_tr2]
  simp only [tr2, B, R]; ring

lemma h3_pull (H : PullOK h φ) (y : Pt) (i j : Fin 4) :
    H3 (pull h φ) y i j = ∑ a, ∑ b, H3 h (φ y) a b * jac φ y a i * jac φ y b j := by
  have e1 := t1_pull H.smooth H.hsmooth H.hsym H.jdet H.hdet y i j
  have e2 := t2_pull H.smooth H.hsmooth H.hsym H.jdet H.hdet y
  change _ = tr2 φ y (fun a b => H3 h (φ y) a b) i j
  set R := scal h (φ y)
  set C := ∑ c, ∑ d, ∑ e, ∑ f, (h (φ y))⁻¹ c e * (h (φ y))⁻¹ d f * Ric h (φ y) c d * Ric h (φ y) e f
  have e : (fun a b => H3 h (φ y) a b) = fun a b =>
      1 * (1 * (∑ c, ∑ e, (h (φ y))⁻¹ c e * Ric h (φ y) a c * Ric h (φ y) e b)
          + (-(2 / 3) * R) * Ric h (φ y) a b) + (-(1 / 2) * C + 1 / 4 * R ^ 2) * h (φ y) a b := by
    funext a b; simp only [H3, C, R]; ring
  rw [e, tr2_lin y (fun a b => 1 * (∑ c, ∑ e, (h (φ y))⁻¹ c e * Ric h (φ y) a c * Ric h (φ y) e b)
          + (-(2 / 3) * R) * Ric h (φ y) a b) (h (φ y)) 1 (-(1 / 2) * C + 1 / 4 * R ^ 2) i j,
    tr2_lin y (fun a b => ∑ c, ∑ e, (h (φ y))⁻¹ c e * Ric h (φ y) a c * Ric h (φ y) e b)
      (fun a b => Ric h (φ y) a b) 1 (-(2 / 3) * R) i j]
  simp only [H3]
  rw [e1, e2]
  simp only [scal_pull H.smooth H.hsmooth H.hsym H.jdet H.hdet,
    ric_pull H.smooth H.hsmooth H.hsym H.jdet H.hdet, pull_eq_tr2]
  simp only [tr2, C, R]; ring

lemma tq_pull (H : PullOK h φ) (α β : ℝ) (y : Pt) (i j : Fin 4) :
    TQ α β (pull h φ) y i j = ∑ a, ∑ b, TQ α β h (φ y) a b * jac φ y a i * jac φ y b j := by
  simp only [TQ, h1_pull H, h3_pull H, ← Finset.sum_sub_distrib, Finset.mul_sum]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring

end Pull


/-- Pull-back of a covariant 2-tensor field. -/
def pullS (S : Stress) (φ : Pt → Pt) : Stress :=
  fun y i j => ∑ a, ∑ b, S (φ y) a b * jac φ y a i * jac φ y b j

/-- Covariant derivative `∇_k S_mn` (Minkowski-chart side of the divergence). -/
def covS (g : Metric) (S : Stress) (x : Pt) (m n k : Fin 4) : ℝ :=
  pd k (fun y => S y m n) x - (∑ d, Gam g x d k m * S x d n) - ∑ d, Gam g x d k n * S x m d

section Pull
variable {φ : Pt → Pt} {h : Metric}

lemma contDiff_pullS (hφ : ContDiff ℝ ∞ φ) {S : Stress} (hS : ∀ a b, ContDiff ℝ ∞ (fun p => S p a b))
    (i j : Fin 4) : ContDiff ℝ ∞ (fun y => pullS S φ y i j) := by
  simp only [pullS]
  exact ContDiff.sum fun a _ => ContDiff.sum fun b _ =>
    (((hS a b).comp hφ).mul (contDiff_jac hφ a i)).mul (contDiff_jac hφ b j)

lemma pd_pullS (hφ : ContDiff ℝ ∞ φ) {S : Stress} (hS : ∀ a b, ContDiff ℝ ∞ (fun p => S p a b))
    (y : Pt) (c i j : Fin 4) :
    pd c (fun z => pullS S φ z i j) y = ∑ m, ∑ n,
      ((∑ k, pd k (fun p => S p m n) (φ y) * jac φ y k c) * jac φ y m i * jac φ y n j
        + S (φ y) m n * jac2 φ y m c i * jac φ y n j
        + S (φ y) m n * jac φ y m i * jac2 φ y n c j) := by
  have dJ := fun a l => cd_diff (contDiff_jac hφ a l) y
  have dS := fun a b => cd_diff ((hS a b).comp hφ) y
  simp only [pullS]
  rw [pd_sum Finset.univ (F := fun m z => ∑ n, S (φ z) m n * jac φ z m i * jac φ z n j)
    (fun m _ => DifferentiableAt.fun_sum fun n _ => ((dS m n).mul (dJ m i)).mul (dJ n j))]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [pd_sum Finset.univ (F := fun n z => S (φ z) m n * jac φ z m i * jac φ z n j)
    (fun n _ => ((dS m n).mul (dJ m i)).mul (dJ n j))]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [pd_mul (F := fun z => S (φ z) m n * jac φ z m i) (G := fun z => jac φ z n j)
      ((dS m n).mul (dJ m i)) (dJ n j),
    pd_mul (F := fun z => S (φ z) m n) (G := fun z => jac φ z m i) (dS m n) (dJ m i),
    pd_comp (F := fun p => S p m n) (cd_diff (hS m n) (φ y)) (hφ.differentiable (by simp) y)]
  simp only [jac2, jac, Matrix.of_apply]
  ring

lemma covS_pull (H : PullOK h φ) {S : Stress} (hS : ∀ a b, ContDiff ℝ ∞ (fun p => S p a b))
    (y : Pt) (i j c : Fin 4) :
    covS (pull h φ) (pullS S φ) y i j c
      = ∑ m, ∑ n, ∑ k, covS h S (φ y) m n k * jac φ y m i * jac φ y n j * jac φ y k c := by
  have E3 := fun r u v => jgam_pull H.smooth H.hsmooth H.hsym H.jdet H.hdet y r u v
  have hG : ∀ (x : Pt) (k u v : Fin 4), Gam h x k u v = Gam h x k v u := gam_symm H.hsym
  simp only [covS]
  rw [pd_pullS H.smooth hS]
  simp only [pullS]
  simp only [Fin.sum_univ_four, hG (φ y) _ 1 0, hG (φ y) _ 2 0, hG (φ y) _ 3 0, hG (φ y) _ 2 1,
    hG (φ y) _ 3 1, hG (φ y) _ 3 2] at E3 ⊢
  linear_combination
    -((S (φ y) 0 0 * jac φ y 0 j + S (φ y) 0 1 * jac φ y 1 j + S (φ y) 0 2 * jac φ y 2 j
        + S (φ y) 0 3 * jac φ y 3 j) * E3 0 c i)
    - (S (φ y) 1 0 * jac φ y 0 j + S (φ y) 1 1 * jac φ y 1 j + S (φ y) 1 2 * jac φ y 2 j
        + S (φ y) 1 3 * jac φ y 3 j) * E3 1 c i
    - (S (φ y) 2 0 * jac φ y 0 j + S (φ y) 2 1 * jac φ y 1 j + S (φ y) 2 2 * jac φ y 2 j
        + S (φ y) 2 3 * jac φ y 3 j) * E3 2 c i
    - (S (φ y) 3 0 * jac φ y 0 j + S (φ y) 3 1 * jac φ y 1 j + S (φ y) 3 2 * jac φ y 2 j
        + S (φ y) 3 3 * jac φ y 3 j) * E3 3 c i
    - (S (φ y) 0 0 * jac φ y 0 i + S (φ y) 1 0 * jac φ y 1 i + S (φ y) 2 0 * jac φ y 2 i
        + S (φ y) 3 0 * jac φ y 3 i) * E3 0 c j
    - (S (φ y) 0 1 * jac φ y 0 i + S (φ y) 1 1 * jac φ y 1 i + S (φ y) 2 1 * jac φ y 2 i
        + S (φ y) 3 1 * jac φ y 3 i) * E3 1 c j
    - (S (φ y) 0 2 * jac φ y 0 i + S (φ y) 1 2 * jac φ y 1 i + S (φ y) 2 2 * jac φ y 2 i
        + S (φ y) 3 2 * jac φ y 3 i) * E3 2 c j
    - (S (φ y) 0 3 * jac φ y 0 i + S (φ y) 1 3 * jac φ y 1 i + S (φ y) 2 3 * jac φ y 2 i
        + S (φ y) 3 3 * jac φ y 3 i) * E3 3 c j

end Pull


section Pull
variable {φ : Pt → Pt} {h : Metric}

lemma divS_eq_covS (g : Metric) (S : Stress) (x : Pt) (b : Fin 4) :
    divS g S x b = ∑ a, ∑ c, (g x)⁻¹ a c * covS g S x a b c := rfl

lemma contract_reorder (G : Matrix (Fin 4) (Fin 4) ℝ) (J : Matrix (Fin 4) (Fin 4) ℝ)
    (X : Fin 4 → Fin 4 → Fin 4 → ℝ) (b : Fin 4) :
    ∑ a, ∑ c, G a c * (∑ m, ∑ n, ∑ k, X m n k * J m a * J n b * J k c)
      = ∑ n, J n b * ∑ m, ∑ k, (J * G * J.transpose) m k * X m n k := by
  simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_four]
  ring

lemma divS_pull (H : PullOK h φ) {S : Stress} (hS : ∀ a b, ContDiff ℝ ∞ (fun p => S p a b))
    (y : Pt) (b : Fin 4) :
    divS (pull h φ) (pullS S φ) y b = ∑ n, jac φ y n b * divS h S (φ y) n := by
  have hJy := H.jdet y
  have hM : jac φ y * (pull h φ y)⁻¹ * (jac φ y).transpose = (h (φ y))⁻¹ := by
    rw [inv_pull H.jdet, ← Matrix.mul_assoc, Matrix.mul_nonsing_inv _ hJy, Matrix.one_mul,
      Matrix.mul_assoc, Matrix.nonsing_inv_mul _ (by rw [Matrix.det_transpose]; exact hJy),
      Matrix.mul_one]
  rw [divS_eq_covS]
  simp only [covS_pull H hS]
  rw [contract_reorder, hM]
  rfl

lemma nec_pull {S : Stress} (hN : NEC h S) : NEC (pull h φ) (pullS S φ) := by
  intro y v hv
  set w : Fin 4 → ℝ := fun a => ∑ i, jac φ y a i * v i
  have e1 : ∑ i, ∑ j, pull h φ y i j * v i * v j = ∑ a, ∑ b, h (φ y) a b * w a * w b := by
    simp only [w, pull, Matrix.of_apply, Fin.sum_univ_four]; ring
  have e2 : ∑ i, ∑ j, pullS S φ y i j * v i * v j = ∑ a, ∑ b, S (φ y) a b * w a * w b := by
    simp only [w, pullS, Fin.sum_univ_four]; ring
  rw [e2]; rw [e1] at hv
  exact hN (φ y) w hv

end Pull


/-! ## C. Conformally flat metrics `e^{2w} η` in Cartesian coordinates -/

/-- Diagonal of `η = diag(-1, 1, 1, 1)`. -/
def ηd (i : Fin 4) : ℝ := if i = 0 then -1 else 1

lemma ηd_sq (i : Fin 4) : ηd i * ηd i = 1 := by unfold ηd; split_ifs <;> norm_num

/-- `e^{2w} η`. -/
def cmet (w : Pt → ℝ) : Metric := fun p => Matrix.diagonal fun i => Real.exp (2 * w p) * ηd i

/-- Coefficients of the conformal Christoffel symbols:
`Γ^i_jk = δ^i_j ∂_k w + δ^i_k ∂_j w - η_jk η^ii ∂_i w = Σ_m cG i j k m ∂_m w`. -/
def cG (i j k m : Fin 4) : ℝ :=
  (if i = j ∧ m = k then 1 else 0) + (if i = k ∧ m = j then 1 else 0)
    - (if j = k ∧ m = i then ηd j * ηd i else 0)

section Conf
variable {w : Pt → ℝ}

lemma cmet_apply (p : Pt) (i j : Fin 4) :
    cmet w p i j = if i = j then Real.exp (2 * w p) * ηd i else 0 := by
  simp [cmet, Matrix.diagonal_apply]

lemma cmet_inv (p : Pt) : (cmet w p)⁻¹ = Matrix.diagonal fun i => Real.exp (-(2 * w p)) * ηd i := by
  apply Matrix.inv_eq_left_inv
  rw [cmet, Matrix.diagonal_mul_diagonal]
  rw [show (fun i => Real.exp (-(2 * w p)) * ηd i * (Real.exp (2 * w p) * ηd i)) = fun _ => 1 by
    funext i
    rw [show Real.exp (-(2 * w p)) * ηd i * (Real.exp (2 * w p) * ηd i)
      = (Real.exp (-(2 * w p)) * Real.exp (2 * w p)) * (ηd i * ηd i) by ring, ← Real.exp_add,
      ηd_sq]; simp]
  rfl

lemma cmet_inv_apply (p : Pt) (i j : Fin 4) :
    (cmet w p)⁻¹ i j = if i = j then Real.exp (-(2 * w p)) * ηd i else 0 := by
  rw [cmet_inv]; simp [Matrix.diagonal_apply]

lemma hasDerivAt_line {F : Pt → ℝ} {x : Pt} (hF : DifferentiableAt ℝ F x) (μ : Fin 4) :
    HasDerivAt (fun s => F (Function.update x μ s)) (pd μ F x) (x μ) := by
  have h1 : HasDerivAt (fun s => Function.update x μ s) (Pi.single μ 1) (x μ) :=
    hasDerivAt_update x μ (x μ)
  have h2 : HasFDerivAt F (fderiv ℝ F x) (Function.update x μ (x μ)) := by
    simpa [Function.update_eq_self] using hF.hasFDerivAt
  rw [pd_eq_fderiv hF]
  exact h2.comp_hasDerivAt (x μ) h1

lemma pd_exp {F : Pt → ℝ} {x : Pt} (hF : DifferentiableAt ℝ F x) (μ : Fin 4) :
    pd μ (fun y => Real.exp (F y)) x = Real.exp (F x) * pd μ F x := by
  have := (hasDerivAt_line hF μ).exp
  simp only [Function.update_eq_self] at this
  exact this.deriv

lemma pd_cmet (hw : ContDiff ℝ ∞ w) (p : Pt) (c l k : Fin 4) :
    pd c (fun y => cmet w y l k) p
      = if l = k then 2 * pd c w p * Real.exp (2 * w p) * ηd l else 0 := by
  simp only [cmet_apply]
  split_ifs
  · have hd : DifferentiableAt ℝ (fun y => Real.exp (2 * w y)) p :=
      ((cd_diff hw p).const_mul 2).exp
    rw [show (fun y => Real.exp (2 * w y) * ηd l) = fun y => ηd l * Real.exp (2 * w y) by
      funext y; ring, pd_const_mul _ hd, pd_exp ((cd_diff hw p).const_mul 2),
      pd_const_mul _ (cd_diff hw p)]
    ring
  · simp [pd]

lemma gam_cmet (hw : ContDiff ℝ ∞ w) (p : Pt) (i j k : Fin 4) :
    Gam (cmet w) p i j k = ∑ m, cG i j k m * pd m w p := by
  simp only [Gam, cmet_inv_apply, pd_cmet hw]
  have hE : Real.exp (-(2 * w p)) * Real.exp (2 * w p) = 1 := by rw [← Real.exp_add]; simp
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [Fin.sum_univ_four, cG, ηd, Real.exp_neg] <;> field_simp <;> ring



lemma pd_gam_cmet (hw : ContDiff ℝ ∞ w) (p : Pt) (c i j k : Fin 4) :
    pd c (fun y => Gam (cmet w) y i j k) p = ∑ m, cG i j k m * pd c (pd m w) p := by
  have e : (fun y => Gam (cmet w) y i j k) = fun y => ∑ m, cG i j k m * pd m w y :=
    funext fun y => gam_cmet hw y i j k
  rw [e, pd_sum Finset.univ (F := fun m y => cG i j k m * pd m w y)
    (fun m _ => (cd_diff (contDiff_pd hw m) p).const_mul _)]
  exact Finset.sum_congr rfl fun m _ => pd_const_mul _ (cd_diff (contDiff_pd hw m) p) c

@[simp] lemma pd_const_fun (μ : Fin 4) (c : ℝ) (x : Pt) : pd μ (fun _ => c) x = 0 := by
  simp [pd]

/-- `□_η w`. -/
def boxη (w : Pt → ℝ) (p : Pt) : ℝ := ∑ a, ηd a * pd a (pd a w) p
/-- `η(∂w, ∂w)`. -/
def gradη (w : Pt → ℝ) (p : Pt) : ℝ := ∑ a, ηd a * pd a w p ^ 2

lemma ric_cmet (hw : ContDiff ℝ ∞ w) (p : Pt) (b d : Fin 4) :
    Ric (cmet w) p b d = -2 * (pd b (pd d w) p - pd b w p * pd d w p)
      - (if b = d then ηd b else 0) * (boxη w p + 2 * gradη w p) := by
  have hc : ∀ a e, pd a (pd e w) p = pd e (pd a w) p := fun a e => pd_comm hw a e p
  simp only [Ric, Riem]
  simp only [pd_gam_cmet hw]
  simp only [gam_cmet hw, boxη, gradη]
  fin_cases b <;> fin_cases d <;>
    simp [Fin.sum_univ_four, cG, ηd, hc 1 0, hc 2 0, hc 3 0, hc 2 1, hc 3 1, hc 3 2] <;> ring

lemma scal_cmet (hw : ContDiff ℝ ∞ w) (p : Pt) :
    scal (cmet w) p = -6 * Real.exp (-(2 * w p)) * (boxη w p + gradη w p) := by
  simp only [scal, cmet_inv_apply, ric_cmet hw, boxη, gradη]
  simp [Fin.sum_univ_four, ηd]
  ring

lemma hess_cmet (hw : ContDiff ℝ ∞ w) {f : Pt → ℝ} (p : Pt) (i j : Fin 4) :
    hess (cmet w) f p i j = pd i (pd j f) p - pd i w p * pd j f p - pd j w p * pd i f p
      + (if i = j then ηd i else 0) * ∑ k, ηd k * pd k w p * pd k f p := by
  simp only [hess, gam_cmet hw]
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, cG, ηd] <;> ring

lemma box_cmet (hw : ContDiff ℝ ∞ w) {f : Pt → ℝ} (p : Pt) :
    box (cmet w) f p = Real.exp (-(2 * w p)) *
      ((∑ a, ηd a * pd a (pd a f) p) + 2 * ∑ k, ηd k * pd k w p * pd k f p) := by
  simp only [box, cmet_inv_apply, hess_cmet hw]
  simp [Fin.sum_univ_four, ηd]
  ring

end Conf

/-! ## R. Radial conformal factors `w = W(σ)`, `σ = η(x, x)` (BAG-C2: tensor layer of `cmet (wr W)`) -/

/-- `σ = η(x, x) = -t² + x² + y² + z²`. -/
def sig (p : Pt) : ℝ := -(p 0) ^ 2 + (p 1) ^ 2 + (p 2) ^ 2 + (p 3) ^ 2

/-- The `η`-lowered position `x_i = η_ij x^j`. -/
def xl (p : Pt) (i : Fin 4) : ℝ := ηd i * p i

/-- The radial conformal exponent `w(p) = W(σ(p))`, so `cmet (wr W) = e^{2W(σ)} η`. -/
def wr (W : ℝ → ℝ) : Pt → ℝ := fun p => W (sig p)

/-- `η`-coefficient of the Ricci tensor of `cmet (wr W)` (jets `Wk = iteratedDeriv k W s`). -/
def Ar (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  -(12 * iteratedDeriv 1 W s + 4 * s * iteratedDeriv 2 W s + 8 * s * iteratedDeriv 1 W s ^ 2)

/-- `xl ⊗ xl`-coefficient of the Ricci tensor of `cmet (wr W)`. -/
def Br (W : ℝ → ℝ) (s : ℝ) : ℝ := -8 * (iteratedDeriv 2 W s - iteratedDeriv 1 W s ^ 2)

section Radial
variable {W : ℝ → ℝ}

lemma rad_hasDerivAt_iter (hW : ContDiff ℝ ∞ W) (k : ℕ) (s : ℝ) :
    HasDerivAt (iteratedDeriv k W) (iteratedDeriv (k + 1) W s) s := by
  rw [iteratedDeriv_succ]
  have := ((hW.iterate_deriv k).differentiable (by simp)) s
  rw [← iteratedDeriv_eq_iterate] at this
  exact this.hasDerivAt

lemma rad_hasDerivAt_W (hW : ContDiff ℝ ∞ W) (s : ℝ) : HasDerivAt W (iteratedDeriv 1 W s) s := by
  have := rad_hasDerivAt_iter hW 0 s
  rwa [iteratedDeriv_zero] at this

lemma rad_contDiff_iter (hW : ContDiff ℝ ∞ W) (k : ℕ) : ContDiff ℝ ∞ (iteratedDeriv k W) := by
  rw [iteratedDeriv_eq_iterate]; exact hW.iterate_deriv k

lemma contDiff_sig : ContDiff ℝ ∞ sig := by
  unfold sig; fun_prop

lemma contDiff_xl (i : Fin 4) : ContDiff ℝ ∞ (fun p => xl p i) := by
  unfold xl; fun_prop

lemma contDiff_wr (hW : ContDiff ℝ ∞ W) : ContDiff ℝ ∞ (wr W) := hW.comp contDiff_sig

lemma sig_update (p : Pt) (μ : Fin 4) (s : ℝ) :
    sig (Function.update p μ s) = sig p + ηd μ * (s ^ 2 - p μ ^ 2) := by
  fin_cases μ <;> simp [sig, ηd, Function.update_apply] <;> ring

lemma sum_xl_sq (p : Pt) : ∑ c, ηd c * xl p c ^ 2 = sig p := by
  simp [Fin.sum_univ_four, xl, sig, ηd] <;> ring

lemma hasDerivAt_sig_line (p : Pt) (μ : Fin 4) :
    HasDerivAt (fun s => sig (Function.update p μ s)) (2 * xl p μ) (p μ) := by
  have h := (((hasDerivAt_pow 2 (p μ)).sub_const (p μ ^ 2)).const_mul (ηd μ)).const_add (sig p)
  rw [show (fun s => sig (Function.update p μ s)) = fun s => sig p + ηd μ * (s ^ 2 - p μ ^ 2) from
    funext fun s => sig_update p μ s]
  convert h using 1; simp [xl]; ring

lemma hasDerivAt_xl_line (p : Pt) (μ j : Fin 4) :
    HasDerivAt (fun s => xl (Function.update p μ s) j) (if μ = j then ηd μ else 0) (p μ) := by
  by_cases h : j = μ
  · subst h
    simp only [xl, Function.update_self, if_true]
    simpa using (hasDerivAt_id (p j)).const_mul (ηd j)
  · simp only [xl, Function.update_of_ne h, if_neg (Ne.symm h)]
    exact hasDerivAt_const _ _

lemma pd_rad {F : ℝ → ℝ} {F' : ℝ} {p : Pt} (hF : HasDerivAt F F' (sig p)) (μ : Fin 4) :
    pd μ (fun q => F (sig q)) p = 2 * F' * xl p μ := by
  unfold pd
  have hF' : HasDerivAt F F' (sig (Function.update p μ (p μ))) := by simpa using hF
  have h := hF'.comp (p μ) (hasDerivAt_sig_line p μ)
  calc _ = F' * (2 * xl p μ) := h.deriv
    _ = _ := by ring

lemma pd_radx {F : ℝ → ℝ} {F' : ℝ} {p : Pt} (hF : HasDerivAt F F' (sig p)) (μ j : Fin 4) :
    pd μ (fun q => F (sig q) * xl q j) p
      = 2 * F' * xl p μ * xl p j + F (sig p) * (if μ = j then ηd μ else 0) := by
  unfold pd
  have hF' : HasDerivAt F F' (sig (Function.update p μ (p μ))) := by simpa using hF
  have h := (hF'.comp (p μ) (hasDerivAt_sig_line p μ)).mul (hasDerivAt_xl_line p μ j)
  calc _ = _ := h.deriv
    _ = _ := by simp only [Function.comp, Function.update_eq_self]; ring

lemma pd_rad_fun {F F1 : ℝ → ℝ} (hF : ∀ s, HasDerivAt F (F1 s) s) (μ : Fin 4) :
    pd μ (fun q => F (sig q)) = fun q => 2 * F1 (sig q) * xl q μ :=
  funext fun q => pd_rad (hF (sig q)) μ

lemma pd_pd_rad {F F1 F2 : ℝ → ℝ} (hF : ∀ s, HasDerivAt F (F1 s) s)
    (hF1 : ∀ s, HasDerivAt F1 (F2 s) s) (p : Pt) (i j : Fin 4) :
    pd i (pd j (fun q => F (sig q))) p
      = 4 * F2 (sig p) * xl p i * xl p j + 2 * F1 (sig p) * (if i = j then ηd i else 0) := by
  rw [pd_rad_fun hF j]
  have h := pd_radx (F := fun s => 2 * F1 s) (F' := 2 * F2 (sig p)) (p := p)
    ((hF1 (sig p)).const_mul 2) i j
  simp only [mul_assoc] at h ⊢
  rw [h]; ring

lemma pd_wr (hW : ContDiff ℝ ∞ W) (μ : Fin 4) :
    pd μ (wr W) = fun q => 2 * iteratedDeriv 1 W (sig q) * xl q μ :=
  pd_rad_fun (rad_hasDerivAt_W hW) μ

lemma pd_pd_wr (hW : ContDiff ℝ ∞ W) (p : Pt) (i j : Fin 4) :
    pd i (pd j (wr W)) p = 4 * iteratedDeriv 2 W (sig p) * xl p i * xl p j
      + 2 * iteratedDeriv 1 W (sig p) * (if i = j then ηd i else 0) :=
  pd_pd_rad (rad_hasDerivAt_W hW) (rad_hasDerivAt_iter hW 1) p i j

lemma cmet_wr (p : Pt) (i j : Fin 4) :
    cmet (wr W) p i j = Real.exp (2 * W (sig p)) * (if i = j then ηd i else 0) := by
  rw [cmet_apply]; split_ifs <;> simp [wr]

theorem ric_radial (hW : ContDiff ℝ ∞ W) (p : Pt) (i j : Fin 4) :
    Ric (cmet (wr W)) p i j
      = Ar W (sig p) * (if i = j then ηd i else 0) + Br W (sig p) * xl p i * xl p j := by
  rw [ric_cmet (contDiff_wr hW)]
  simp only [boxη, gradη, pd_pd_wr hW]
  simp only [pd_wr hW]
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, xl, sig, ηd, Ar, Br] <;> ring

/-- Jet `radR2` of the scalar curvature (`scal = e^(-2W) radR0`, `(e^(-2W) Rk)' = e^(-2W) R(k+1)`). -/
def radR2 (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  -96 * iteratedDeriv 3 W s - 96 * (iteratedDeriv 1 W s)^3 - 96 * s * (iteratedDeriv 1 W s)^4 - 24 * s * iteratedDeriv 4 W s + 288 * iteratedDeriv 1 W s * iteratedDeriv 2 W s + 48 * s * iteratedDeriv 1 W s * iteratedDeriv 3 W s + 144 * s * iteratedDeriv 2 W s * (iteratedDeriv 1 W s)^2

/-- `e^{2W} · scal` of `cmet (wr W)` at `σ = s`. -/
def radR0 (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  -48 * iteratedDeriv 1 W s - 24 * s * iteratedDeriv 2 W s - 24 * s * (iteratedDeriv 1 W s)^2

/-- `d/ds` of `radR0`. -/
def raddR0 (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  -72 * iteratedDeriv 2 W s - 24 * (iteratedDeriv 1 W s)^2 - 24 * s * iteratedDeriv 3 W s - 48 * s * iteratedDeriv 1 W s * iteratedDeriv 2 W s

lemma hasDerivAt_radR0 (hW : ContDiff ℝ ∞ W) (s : ℝ) : HasDerivAt (radR0 W) (raddR0 W s) s := by
  have h1 : HasDerivAt (iteratedDeriv 1 W) (iteratedDeriv 2 W s) s := rad_hasDerivAt_iter hW 1 s
  have h2 : HasDerivAt (iteratedDeriv 2 W) (iteratedDeriv 3 W s) s := rad_hasDerivAt_iter hW 2 s
  have h := (((h1.const_mul (-48 : ℝ)).add (((hasDerivAt_id' s).mul h2).const_mul (-24 : ℝ))).add ((((hasDerivAt_id' s).mul h1).mul h1).const_mul (-24 : ℝ)))
  unfold radR0 raddR0
  convert h using 1 <;> first | (funext x; simp only [Pi.add_apply, Pi.mul_apply]; ring) | (simp only [Pi.add_apply, Pi.mul_apply]; ring) | (funext x; ring) | ring

/-- Jet `radR1` of the scalar curvature. -/
def radR1 (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  -72 * iteratedDeriv 2 W s + 72 * (iteratedDeriv 1 W s)^2 - 24 * s * iteratedDeriv 3 W s + 48 * s * (iteratedDeriv 1 W s)^3

/-- `d/ds` of `radR1`. -/
def raddR1 (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  -96 * iteratedDeriv 3 W s + 48 * (iteratedDeriv 1 W s)^3 - 24 * s * iteratedDeriv 4 W s + 144 * iteratedDeriv 1 W s * iteratedDeriv 2 W s + 144 * s * iteratedDeriv 2 W s * (iteratedDeriv 1 W s)^2

lemma hasDerivAt_radR1 (hW : ContDiff ℝ ∞ W) (s : ℝ) : HasDerivAt (radR1 W) (raddR1 W s) s := by
  have h1 : HasDerivAt (iteratedDeriv 1 W) (iteratedDeriv 2 W s) s := rad_hasDerivAt_iter hW 1 s
  have h2 : HasDerivAt (iteratedDeriv 2 W) (iteratedDeriv 3 W s) s := rad_hasDerivAt_iter hW 2 s
  have h3 : HasDerivAt (iteratedDeriv 3 W) (iteratedDeriv 4 W s) s := rad_hasDerivAt_iter hW 3 s
  have h := ((((h2.const_mul (-72 : ℝ)).add ((h1.mul h1).const_mul (72 : ℝ))).add (((hasDerivAt_id' s).mul h3).const_mul (-24 : ℝ))).add (((((hasDerivAt_id' s).mul h1).mul h1).mul h1).const_mul (48 : ℝ)))
  unfold radR1 raddR1
  convert h using 1 <;> first | (funext x; simp only [Pi.add_apply, Pi.mul_apply]; ring) | (simp only [Pi.add_apply, Pi.mul_apply]; ring) | (funext x; ring) | ring

/-- `η`-coefficient of the Einstein tensor. -/
def radEA (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  12 * iteratedDeriv 1 W s + 4 * s * (iteratedDeriv 1 W s)^2 + 8 * s * iteratedDeriv 2 W s

/-- `d/ds` of `radEA`. -/
def raddEA (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  4 * (iteratedDeriv 1 W s)^2 + 20 * iteratedDeriv 2 W s + 8 * s * iteratedDeriv 3 W s + 8 * s * iteratedDeriv 1 W s * iteratedDeriv 2 W s

lemma hasDerivAt_radEA (hW : ContDiff ℝ ∞ W) (s : ℝ) : HasDerivAt (radEA W) (raddEA W s) s := by
  have h1 : HasDerivAt (iteratedDeriv 1 W) (iteratedDeriv 2 W s) s := rad_hasDerivAt_iter hW 1 s
  have h2 : HasDerivAt (iteratedDeriv 2 W) (iteratedDeriv 3 W s) s := rad_hasDerivAt_iter hW 2 s
  have h := (((h1.const_mul (12 : ℝ)).add ((((hasDerivAt_id' s).mul h1).mul h1).const_mul (4 : ℝ))).add (((hasDerivAt_id' s).mul h2).const_mul (8 : ℝ)))
  unfold radEA raddEA
  convert h using 1 <;> first | (funext x; simp only [Pi.add_apply, Pi.mul_apply]; ring) | (simp only [Pi.add_apply, Pi.mul_apply]; ring) | (funext x; ring) | ring

/-- `xl ⊗ xl`-coefficient of the Einstein tensor. -/
def radEB (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  -8 * iteratedDeriv 2 W s + 8 * (iteratedDeriv 1 W s)^2

/-- `d/ds` of `radEB`. -/
def raddEB (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  -8 * iteratedDeriv 3 W s + 16 * iteratedDeriv 1 W s * iteratedDeriv 2 W s

lemma hasDerivAt_radEB (hW : ContDiff ℝ ∞ W) (s : ℝ) : HasDerivAt (radEB W) (raddEB W s) s := by
  have h1 : HasDerivAt (iteratedDeriv 1 W) (iteratedDeriv 2 W s) s := rad_hasDerivAt_iter hW 1 s
  have h2 : HasDerivAt (iteratedDeriv 2 W) (iteratedDeriv 3 W s) s := rad_hasDerivAt_iter hW 2 s
  have h := ((h2.const_mul (-8 : ℝ)).add ((h1.mul h1).const_mul (8 : ℝ)))
  unfold radEB raddEB
  convert h using 1 <;> first | (funext x; simp only [Pi.add_apply, Pi.mul_apply]; ring) | (simp only [Pi.add_apply, Pi.mul_apply]; ring) | (funext x; ring) | ring

/-- `e^{2W} ×` `η`-coefficient of `⁽¹⁾H`. -/
def radh1a (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  -864 * (iteratedDeriv 1 W s)^2 + 864 * iteratedDeriv 2 W s - 576 * s * (iteratedDeriv 1 W s)^3 + 96 * s^2 * (iteratedDeriv 2 W s)^2 + 192 * iteratedDeriv 4 W s * s^2 + 288 * s^2 * (iteratedDeriv 1 W s)^4 + 1056 * s * iteratedDeriv 3 W s - 1536 * s * iteratedDeriv 1 W s * iteratedDeriv 2 W s - 1152 * iteratedDeriv 2 W s * s^2 * (iteratedDeriv 1 W s)^2 - 192 * iteratedDeriv 1 W s * iteratedDeriv 3 W s * s^2

/-- `d/ds` of `radh1a`. -/
def raddh1a (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  -576 * (iteratedDeriv 1 W s)^3 + 1920 * iteratedDeriv 3 W s - 3264 * iteratedDeriv 1 W s * iteratedDeriv 2 W s - 1344 * s * (iteratedDeriv 2 W s)^2 + 192 * iteratedDeriv 5 W s * s^2 + 576 * s * (iteratedDeriv 1 W s)^4 + 1440 * s * iteratedDeriv 4 W s - 4032 * s * iteratedDeriv 2 W s * (iteratedDeriv 1 W s)^2 - 2304 * iteratedDeriv 1 W s * s^2 * (iteratedDeriv 2 W s)^2 - 1920 * s * iteratedDeriv 1 W s * iteratedDeriv 3 W s - 1152 * iteratedDeriv 3 W s * s^2 * (iteratedDeriv 1 W s)^2 - 192 * iteratedDeriv 1 W s * iteratedDeriv 4 W s * s^2 + 1152 * iteratedDeriv 2 W s * s^2 * (iteratedDeriv 1 W s)^3

lemma hasDerivAt_radh1a (hW : ContDiff ℝ ∞ W) (s : ℝ) : HasDerivAt (radh1a W) (raddh1a W s) s := by
  have h1 : HasDerivAt (iteratedDeriv 1 W) (iteratedDeriv 2 W s) s := rad_hasDerivAt_iter hW 1 s
  have h2 : HasDerivAt (iteratedDeriv 2 W) (iteratedDeriv 3 W s) s := rad_hasDerivAt_iter hW 2 s
  have h3 : HasDerivAt (iteratedDeriv 3 W) (iteratedDeriv 4 W s) s := rad_hasDerivAt_iter hW 3 s
  have h4 : HasDerivAt (iteratedDeriv 4 W) (iteratedDeriv 5 W s) s := rad_hasDerivAt_iter hW 4 s
  have h := (((((((((((h1.mul h1).const_mul (-864 : ℝ)).add (h2.const_mul (864 : ℝ))).add (((((hasDerivAt_id' s).mul h1).mul h1).mul h1).const_mul (-576 : ℝ))).add (((((hasDerivAt_id' s).mul (hasDerivAt_id' s)).mul h2).mul h2).const_mul (96 : ℝ))).add (((h4.mul (hasDerivAt_id' s)).mul (hasDerivAt_id' s)).const_mul (192 : ℝ))).add (((((((hasDerivAt_id' s).mul (hasDerivAt_id' s)).mul h1).mul h1).mul h1).mul h1).const_mul (288 : ℝ))).add (((hasDerivAt_id' s).mul h3).const_mul (1056 : ℝ))).add ((((hasDerivAt_id' s).mul h1).mul h2).const_mul (-1536 : ℝ))).add (((((h2.mul (hasDerivAt_id' s)).mul (hasDerivAt_id' s)).mul h1).mul h1).const_mul (-1152 : ℝ))).add ((((h1.mul h3).mul (hasDerivAt_id' s)).mul (hasDerivAt_id' s)).const_mul (-192 : ℝ)))
  unfold radh1a raddh1a
  convert h using 1 <;> first | (funext x; simp only [Pi.add_apply, Pi.mul_apply]; ring) | (simp only [Pi.add_apply, Pi.mul_apply]; ring) | (funext x; ring) | ring

/-- `e^{2W} ×` `xl ⊗ xl`-coefficient of `⁽¹⁾H`. -/
def radh1b (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  -1152 * (iteratedDeriv 1 W s)^3 - 768 * iteratedDeriv 3 W s - 1152 * s * (iteratedDeriv 1 W s)^4 - 384 * s * (iteratedDeriv 2 W s)^2 - 192 * s * iteratedDeriv 4 W s + 2688 * iteratedDeriv 1 W s * iteratedDeriv 2 W s + 768 * s * iteratedDeriv 1 W s * iteratedDeriv 3 W s + 1152 * s * iteratedDeriv 2 W s * (iteratedDeriv 1 W s)^2

/-- `d/ds` of `radh1b`. -/
def raddh1b (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  -1152 * (iteratedDeriv 1 W s)^4 - 960 * iteratedDeriv 4 W s + 2304 * (iteratedDeriv 2 W s)^2 - 2304 * iteratedDeriv 2 W s * (iteratedDeriv 1 W s)^2 - 192 * s * iteratedDeriv 5 W s + 3456 * iteratedDeriv 1 W s * iteratedDeriv 3 W s - 4608 * s * iteratedDeriv 2 W s * (iteratedDeriv 1 W s)^3 + 768 * s * iteratedDeriv 1 W s * iteratedDeriv 4 W s + 1152 * s * iteratedDeriv 3 W s * (iteratedDeriv 1 W s)^2 + 2304 * s * iteratedDeriv 1 W s * (iteratedDeriv 2 W s)^2

lemma hasDerivAt_radh1b (hW : ContDiff ℝ ∞ W) (s : ℝ) : HasDerivAt (radh1b W) (raddh1b W s) s := by
  have h1 : HasDerivAt (iteratedDeriv 1 W) (iteratedDeriv 2 W s) s := rad_hasDerivAt_iter hW 1 s
  have h2 : HasDerivAt (iteratedDeriv 2 W) (iteratedDeriv 3 W s) s := rad_hasDerivAt_iter hW 2 s
  have h3 : HasDerivAt (iteratedDeriv 3 W) (iteratedDeriv 4 W s) s := rad_hasDerivAt_iter hW 3 s
  have h4 : HasDerivAt (iteratedDeriv 4 W) (iteratedDeriv 5 W s) s := rad_hasDerivAt_iter hW 4 s
  have h := ((((((((((h1.mul h1).mul h1).const_mul (-1152 : ℝ)).add (h3.const_mul (-768 : ℝ))).add ((((((hasDerivAt_id' s).mul h1).mul h1).mul h1).mul h1).const_mul (-1152 : ℝ))).add ((((hasDerivAt_id' s).mul h2).mul h2).const_mul (-384 : ℝ))).add (((hasDerivAt_id' s).mul h4).const_mul (-192 : ℝ))).add ((h1.mul h2).const_mul (2688 : ℝ))).add ((((hasDerivAt_id' s).mul h1).mul h3).const_mul (768 : ℝ))).add (((((hasDerivAt_id' s).mul h2).mul h1).mul h1).const_mul (1152 : ℝ)))
  unfold radh1b raddh1b
  convert h using 1 <;> first | (funext x; simp only [Pi.add_apply, Pi.mul_apply]; ring) | (simp only [Pi.add_apply, Pi.mul_apply]; ring) | (funext x; ring) | ring

/-- `e^{2W} ×` `η`-coefficient of `⁽³⁾H`. -/
def radh3a (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  48 * (iteratedDeriv 1 W s)^2 - 16 * s^2 * (iteratedDeriv 1 W s)^4 + 32 * s * (iteratedDeriv 1 W s)^3 + 64 * s * iteratedDeriv 1 W s * iteratedDeriv 2 W s + 64 * iteratedDeriv 2 W s * s^2 * (iteratedDeriv 1 W s)^2

/-- `d/ds` of `radh3a`. -/
def raddh3a (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  32 * (iteratedDeriv 1 W s)^3 - 32 * s * (iteratedDeriv 1 W s)^4 + 64 * s * (iteratedDeriv 2 W s)^2 + 160 * iteratedDeriv 1 W s * iteratedDeriv 2 W s - 64 * iteratedDeriv 2 W s * s^2 * (iteratedDeriv 1 W s)^3 + 64 * s * iteratedDeriv 1 W s * iteratedDeriv 3 W s + 64 * iteratedDeriv 3 W s * s^2 * (iteratedDeriv 1 W s)^2 + 128 * iteratedDeriv 1 W s * s^2 * (iteratedDeriv 2 W s)^2 + 224 * s * iteratedDeriv 2 W s * (iteratedDeriv 1 W s)^2

lemma hasDerivAt_radh3a (hW : ContDiff ℝ ∞ W) (s : ℝ) : HasDerivAt (radh3a W) (raddh3a W s) s := by
  have h1 : HasDerivAt (iteratedDeriv 1 W) (iteratedDeriv 2 W s) s := rad_hasDerivAt_iter hW 1 s
  have h2 : HasDerivAt (iteratedDeriv 2 W) (iteratedDeriv 3 W s) s := rad_hasDerivAt_iter hW 2 s
  have h := ((((((h1.mul h1).const_mul (48 : ℝ)).add (((((((hasDerivAt_id' s).mul (hasDerivAt_id' s)).mul h1).mul h1).mul h1).mul h1).const_mul (-16 : ℝ))).add (((((hasDerivAt_id' s).mul h1).mul h1).mul h1).const_mul (32 : ℝ))).add ((((hasDerivAt_id' s).mul h1).mul h2).const_mul (64 : ℝ))).add (((((h2.mul (hasDerivAt_id' s)).mul (hasDerivAt_id' s)).mul h1).mul h1).const_mul (64 : ℝ)))
  unfold radh3a raddh3a
  convert h using 1 <;> first | (funext x; simp only [Pi.add_apply, Pi.mul_apply]; ring) | (simp only [Pi.add_apply, Pi.mul_apply]; ring) | (funext x; ring) | ring

/-- `e^{2W} ×` `xl ⊗ xl`-coefficient of `⁽³⁾H`. -/
def radh3b (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  64 * (iteratedDeriv 1 W s)^3 - 64 * iteratedDeriv 1 W s * iteratedDeriv 2 W s + 64 * s * (iteratedDeriv 1 W s)^4 - 64 * s * iteratedDeriv 2 W s * (iteratedDeriv 1 W s)^2

/-- `d/ds` of `radh3b`. -/
def raddh3b (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  -64 * (iteratedDeriv 2 W s)^2 + 64 * (iteratedDeriv 1 W s)^4 - 64 * iteratedDeriv 1 W s * iteratedDeriv 3 W s + 128 * iteratedDeriv 2 W s * (iteratedDeriv 1 W s)^2 - 128 * s * iteratedDeriv 1 W s * (iteratedDeriv 2 W s)^2 - 64 * s * iteratedDeriv 3 W s * (iteratedDeriv 1 W s)^2 + 256 * s * iteratedDeriv 2 W s * (iteratedDeriv 1 W s)^3

lemma hasDerivAt_radh3b (hW : ContDiff ℝ ∞ W) (s : ℝ) : HasDerivAt (radh3b W) (raddh3b W s) s := by
  have h1 : HasDerivAt (iteratedDeriv 1 W) (iteratedDeriv 2 W s) s := rad_hasDerivAt_iter hW 1 s
  have h2 : HasDerivAt (iteratedDeriv 2 W) (iteratedDeriv 3 W s) s := rad_hasDerivAt_iter hW 2 s
  have h := ((((((h1.mul h1).mul h1).const_mul (64 : ℝ)).add ((h1.mul h2).const_mul (-64 : ℝ))).add ((((((hasDerivAt_id' s).mul h1).mul h1).mul h1).mul h1).const_mul (64 : ℝ))).add (((((hasDerivAt_id' s).mul h2).mul h1).mul h1).const_mul (-64 : ℝ)))
  unfold radh3b raddh3b
  convert h using 1 <;> first | (funext x; simp only [Pi.add_apply, Pi.mul_apply]; ring) | (simp only [Pi.add_apply, Pi.mul_apply]; ring) | (funext x; ring) | ring


lemma hasDerivAt_eP (hW : ContDiff ℝ ∞ W) {P : ℝ → ℝ} {P1 s : ℝ} (hP : HasDerivAt P P1 s) :
    HasDerivAt (fun s => Real.exp (-(2 * W s)) * P s)
      (Real.exp (-(2 * W s)) * (P1 - 2 * iteratedDeriv 1 W s * P s)) s := by
  have hE : HasDerivAt (fun s => Real.exp (-(2 * W s)))
      (Real.exp (-(2 * W s)) * (-(2 * iteratedDeriv 1 W s))) s :=
    (((rad_hasDerivAt_W hW s).const_mul 2).neg).exp
  exact (hE.mul hP).congr_deriv (by ring)

/-- The scalar curvature profile `scal = e^{-2W} R0`. -/
def radF (W : ℝ → ℝ) (s : ℝ) : ℝ := Real.exp (-(2 * W s)) * radR0 W s
/-- `d/ds radF`. -/
def radF1 (W : ℝ → ℝ) (s : ℝ) : ℝ := Real.exp (-(2 * W s)) * radR1 W s
/-- `d²/ds² radF`. -/
def radF2 (W : ℝ → ℝ) (s : ℝ) : ℝ := Real.exp (-(2 * W s)) * radR2 W s

lemma hasDerivAt_radF (hW : ContDiff ℝ ∞ W) (s : ℝ) : HasDerivAt (radF W) (radF1 W s) s :=
  (hasDerivAt_eP hW (hasDerivAt_radR0 hW s)).congr_deriv (by unfold radF1 raddR0 radR0 radR1; ring)

lemma hasDerivAt_radF1 (hW : ContDiff ℝ ∞ W) (s : ℝ) : HasDerivAt (radF1 W) (radF2 W s) s :=
  (hasDerivAt_eP hW (hasDerivAt_radR1 hW s)).congr_deriv (by unfold radF2 raddR1 radR1 radR2; ring)

theorem scal_radial (hW : ContDiff ℝ ∞ W) (p : Pt) : scal (cmet (wr W)) p = radF W (sig p) := by
  rw [scal_cmet (contDiff_wr hW)]
  simp only [boxη, gradη, pd_pd_wr hW]
  simp only [pd_wr hW]
  simp [Fin.sum_univ_four, xl, sig, ηd, radF, radR0, wr] <;> ring

lemma scal_wr_fun (hW : ContDiff ℝ ∞ W) : scal (cmet (wr W)) = fun q => radF W (sig q) :=
  funext fun q => scal_radial hW q

lemma hess_rad (hW : ContDiff ℝ ∞ W) {F F1 F2 : ℝ → ℝ} (hF : ∀ s, HasDerivAt F (F1 s) s)
    (hF1 : ∀ s, HasDerivAt F1 (F2 s) s) (p : Pt) (i j : Fin 4) :
    hess (cmet (wr W)) (fun q => F (sig q)) p i j
      = (2 * F1 (sig p) + 4 * iteratedDeriv 1 W (sig p) * F1 (sig p) * sig p)
          * (if i = j then ηd i else 0)
        + (4 * F2 (sig p) - 8 * iteratedDeriv 1 W (sig p) * F1 (sig p)) * xl p i * xl p j := by
  rw [hess_cmet (contDiff_wr hW), pd_pd_rad hF hF1]
  simp only [pd_rad_fun hF, pd_wr hW]
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, xl, sig, ηd] <;> ring

lemma box_rad (hW : ContDiff ℝ ∞ W) {F F1 F2 : ℝ → ℝ} (hF : ∀ s, HasDerivAt F (F1 s) s)
    (hF1 : ∀ s, HasDerivAt F1 (F2 s) s) (p : Pt) :
    box (cmet (wr W)) (fun q => F (sig q)) p = Real.exp (-(2 * W (sig p)))
      * (4 * F2 (sig p) * sig p + 8 * F1 (sig p)
          + 8 * iteratedDeriv 1 W (sig p) * F1 (sig p) * sig p) := by
  rw [box_cmet (contDiff_wr hW)]
  simp only [pd_pd_rad hF hF1]
  simp only [pd_rad_fun hF, pd_wr hW]
  simp [Fin.sum_univ_four, xl, sig, ηd, wr] <;> ring

/-- `η`-coefficient of `⁽¹⁾H` of `cmet (wr W)`. -/
def H1A (W : ℝ → ℝ) (s : ℝ) : ℝ := Real.exp (-(2 * W s)) * radh1a W s
/-- `xl ⊗ xl`-coefficient of `⁽¹⁾H`. -/
def H1B (W : ℝ → ℝ) (s : ℝ) : ℝ := Real.exp (-(2 * W s)) * radh1b W s
/-- `η`-coefficient of `⁽³⁾H`. -/
def H3A (W : ℝ → ℝ) (s : ℝ) : ℝ := Real.exp (-(2 * W s)) * radh3a W s
/-- `xl ⊗ xl`-coefficient of `⁽³⁾H`. -/
def H3B (W : ℝ → ℝ) (s : ℝ) : ℝ := Real.exp (-(2 * W s)) * radh3b W s

lemma exp_two_W (W : ℝ → ℝ) (s : ℝ) : Real.exp (2 * W s) = (Real.exp (-(2 * W s)))⁻¹ := by
  rw [Real.exp_neg, inv_inv]

theorem ein_radial (hW : ContDiff ℝ ∞ W) (p : Pt) (i j : Fin 4) :
    Ein (cmet (wr W)) p i j
      = radEA W (sig p) * (if i = j then ηd i else 0) + radEB W (sig p) * xl p i * xl p j := by
  unfold Ein
  rw [ric_radial hW, scal_radial hW, cmet_wr, exp_two_W]
  have he : Real.exp (-(2 * W (sig p))) ≠ 0 := (Real.exp_pos _).ne'
  unfold radF radEA radEB radR0 Ar Br
  field_simp
  ring

theorem h1_radial (hW : ContDiff ℝ ∞ W) (p : Pt) (i j : Fin 4) :
    H1 (cmet (wr W)) p i j
      = H1A W (sig p) * (if i = j then ηd i else 0) + H1B W (sig p) * xl p i * xl p j := by
  unfold H1
  rw [scal_wr_fun hW, hess_rad hW (hasDerivAt_radF hW) (hasDerivAt_radF1 hW),
    box_rad hW (hasDerivAt_radF hW) (hasDerivAt_radF1 hW), ric_radial hW, cmet_wr, exp_two_W]
  have he : Real.exp (-(2 * W (sig p))) ≠ 0 := (Real.exp_pos _).ne'
  unfold radF radF1 radF2 H1A H1B radh1a radh1b radR0 radR1 radR2 Ar Br
  field_simp
  ring

lemma contr1 (e A B : ℝ) (x : Fin 4 → ℝ) (i j : Fin 4) :
    ∑ c, ∑ k, (if c = k then e * ηd c else 0) * (A * (if i = c then ηd i else 0) + B * x i * x c)
        * (A * (if k = j then ηd k else 0) + B * x k * x j)
      = e * (A ^ 2 * (if i = j then ηd i else 0)
          + (2 * A * B + B ^ 2 * ∑ c, ηd c * x c ^ 2) * x i * x j) := by
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, ηd] <;> ring

lemma contr2 (e A B : ℝ) (x : Fin 4 → ℝ) :
    ∑ c, ∑ d, ∑ k, ∑ f, (if c = k then e * ηd c else 0) * (if d = f then e * ηd d else 0)
        * (A * (if c = d then ηd c else 0) + B * x c * x d)
        * (A * (if k = f then ηd k else 0) + B * x k * x f)
      = e ^ 2 * (4 * A ^ 2 + 2 * A * B * ∑ c, ηd c * x c ^ 2
          + B ^ 2 * (∑ c, ηd c * x c ^ 2) ^ 2) := by
  simp [Fin.sum_univ_four, ηd] <;> ring

theorem h3_radial (hW : ContDiff ℝ ∞ W) (p : Pt) (i j : Fin 4) :
    H3 (cmet (wr W)) p i j
      = H3A W (sig p) * (if i = j then ηd i else 0) + H3B W (sig p) * xl p i * xl p j := by
  unfold H3
  simp only [cmet_inv_apply]
  simp only [ric_radial hW]
  rw [contr1, contr2, sum_xl_sq, scal_radial hW, cmet_wr]
  simp only [wr]
  rw [exp_two_W]
  have he : Real.exp (-(2 * W (sig p))) ≠ 0 := (Real.exp_pos _).ne'
  unfold radF H3A H3B radh3a radh3b radR0 Ar Br
  field_simp
  ring


/-- `S_cl = Ein - T^Q = Pr g + Qr xl ⊗ xl`: the `g`-coefficient. -/
def Pr (α β : ℝ) (W : ℝ → ℝ) (s : ℝ) : ℝ :=
  Real.exp (-(2 * W s)) * (radEA W s + α / 6 * H1A W s + β * H3A W s)

/-- `S_cl = Ein - T^Q = Pr g + Qr xl ⊗ xl`: the `xl ⊗ xl`-coefficient. -/
def Qr (α β : ℝ) (W : ℝ → ℝ) (s : ℝ) : ℝ := radEB W s + α / 6 * H1B W s + β * H3B W s

lemma scl_eta (hW : ContDiff ℝ ∞ W) (α β : ℝ) (p : Pt) (i j : Fin 4) :
    Ein (cmet (wr W)) p i j - TQ α β (cmet (wr W)) p i j
      = (radEA W (sig p) + α / 6 * H1A W (sig p) + β * H3A W (sig p)) * (if i = j then ηd i else 0)
        + Qr α β W (sig p) * xl p i * xl p j := by
  unfold TQ Qr
  rw [ein_radial hW, h1_radial hW, h3_radial hW]
  ring

theorem scl_radial (hW : ContDiff ℝ ∞ W) (α β : ℝ) (p : Pt) (i j : Fin 4) :
    Ein (cmet (wr W)) p i j - TQ α β (cmet (wr W)) p i j
      = Pr α β W (sig p) * cmet (wr W) p i j + Qr α β W (sig p) * xl p i * xl p j := by
  rw [scl_eta hW, cmet_wr]
  unfold Pr
  rw [show Real.exp (-(2 * W (sig p))) * (radEA W (sig p) + α / 6 * H1A W (sig p)
        + β * H3A W (sig p)) * (Real.exp (2 * W (sig p)) * (if i = j then ηd i else 0))
      = (Real.exp (-(2 * W (sig p))) * Real.exp (2 * W (sig p))) * (radEA W (sig p)
        + α / 6 * H1A W (sig p) + β * H3A W (sig p)) * (if i = j then ηd i else 0) by ring,
    ← Real.exp_add]
  simp

lemma pd_rad_tensor {A B : ℝ → ℝ} {A' B' : ℝ} {p : Pt} (hA : HasDerivAt A A' (sig p))
    (hB : HasDerivAt B B' (sig p)) (c a b : Fin 4) (δ : ℝ) :
    pd c (fun q => A (sig q) * δ + B (sig q) * xl q a * xl q b) p
      = 2 * A' * xl p c * δ + 2 * B' * xl p c * xl p a * xl p b
        + B (sig p) * ((if c = a then ηd c else 0) * xl p b + xl p a * (if c = b then ηd c else 0)) := by
  unfold pd
  have hA' : HasDerivAt A A' (sig (Function.update p c (p c))) := by simpa using hA
  have hB' : HasDerivAt B B' (sig (Function.update p c (p c))) := by simpa using hB
  have h := ((hA'.comp (p c) (hasDerivAt_sig_line p c)).mul_const δ).add
    (((hB'.comp (p c) (hasDerivAt_sig_line p c)).mul (hasDerivAt_xl_line p c a)).mul
      (hasDerivAt_xl_line p c b))
  refine h.deriv.trans ?_
  simp only [Pi.mul_apply, Function.comp_apply, Function.update_eq_self]
  ring

/-- Covariant divergence of a radial symmetric tensor `A(σ) η + B(σ) xl ⊗ xl` for `cmet (wr W)`. -/
lemma divS_rad (hW : ContDiff ℝ ∞ W) {S : Stress} {A A1 B B1 : ℝ → ℝ}
    (hA : ∀ s, HasDerivAt A (A1 s) s) (hB : ∀ s, HasDerivAt B (B1 s) s)
    (hS : ∀ q i j, S q i j = A (sig q) * (if i = j then ηd i else 0) + B (sig q) * xl q i * xl q j)
    (p : Pt) (b : Fin 4) :
    divS (cmet (wr W)) S p b = xl p b * Real.exp (-(2 * W (sig p)))
      * (2 * A1 (sig p) + 2 * sig p * B1 (sig p) + 5 * B (sig p)
        - 4 * iteratedDeriv 1 W (sig p) * A (sig p)
        + 2 * sig p * iteratedDeriv 1 W (sig p) * B (sig p)) := by
  have hpd : ∀ c a b', pd c (fun y => S y a b') p
      = 2 * A1 (sig p) * xl p c * (if a = b' then ηd a else 0)
        + 2 * B1 (sig p) * xl p c * xl p a * xl p b'
        + B (sig p) * ((if c = a then ηd c else 0) * xl p b' + xl p a * (if c = b' then ηd c else 0)) := by
    intro c a b'
    rw [show (fun y => S y a b') = fun q => A (sig q) * (if a = b' then ηd a else 0)
        + B (sig q) * xl q a * xl q b' from funext fun y => hS y a b']
    exact pd_rad_tensor (hA _) (hB _) c a b' _
  simp only [divS, cmet_inv_apply, gam_cmet (contDiff_wr hW), hpd]
  simp only [hS, pd_wr hW]
  fin_cases b <;> simp [Fin.sum_univ_four, cG, ηd, xl, sig, wr] <;> ring

lemma contDiff_radT {A B : ℝ → ℝ} (hA : ContDiff ℝ ∞ A) (hB : ContDiff ℝ ∞ B) (δ : ℝ) (i j : Fin 4) :
    ContDiff ℝ ∞ (fun x => A (sig x) * δ + B (sig x) * xl x i * xl x j) :=
  ((hA.comp contDiff_sig).mul contDiff_const).add
    (((hB.comp contDiff_sig).mul (contDiff_xl i)).mul (contDiff_xl j))

lemma radT_symm (A B : ℝ) (x : Fin 4 → ℝ) (i j : Fin 4) :
    A * (if i = j then ηd i else 0) + B * x i * x j = A * (if j = i then ηd j else 0) + B * x j * x i := by
  by_cases h : i = j
  · subst h; rfl
  · rw [if_neg h, if_neg (Ne.symm h)]; ring

theorem isStressTensor_ein (hW : ContDiff ℝ ∞ W) :
    IsStressTensor (cmet (wr W)) (Ein (cmet (wr W))) where
  smooth i j := by
    have h1 := rad_contDiff_iter hW 1
    have h2 := rad_contDiff_iter hW 2
    rw [show (fun x => Ein (cmet (wr W)) x i j) = fun x => radEA W (sig x) * (if i = j then ηd i else 0)
        + radEB W (sig x) * xl x i * xl x j from funext fun x => ein_radial hW x i j]
    exact contDiff_radT (by unfold radEA; fun_prop) (by unfold radEB; fun_prop) _ i j
  symm x i j := by rw [ein_radial hW, ein_radial hW, radT_symm]
  conserved x b := by
    rw [divS_rad hW (hasDerivAt_radEA hW) (hasDerivAt_radEB hW) (ein_radial hW)]
    unfold raddEA radEA raddEB radEB; ring

theorem isStressTensor_scl (hW : ContDiff ℝ ∞ W) (α β : ℝ) :
    IsStressTensor (cmet (wr W))
      (fun p i j => Ein (cmet (wr W)) p i j - TQ α β (cmet (wr W)) p i j) where
  smooth i j := by
    have h1 := rad_contDiff_iter hW 1
    have h2 := rad_contDiff_iter hW 2
    have h3 := rad_contDiff_iter hW 3
    have h4 := rad_contDiff_iter hW 4
    rw [show (fun x => Ein (cmet (wr W)) x i j - TQ α β (cmet (wr W)) x i j)
        = fun x => (fun s => radEA W s + α / 6 * H1A W s + β * H3A W s) (sig x)
            * (if i = j then ηd i else 0) + Qr α β W (sig x) * xl x i * xl x j
        from funext fun x => scl_eta hW α β x i j]
    have hA : ContDiff ℝ ∞ (fun s => radEA W s + α / 6 * H1A W s + β * H3A W s) := by
      unfold radEA H1A H3A radh1a radh3a; fun_prop
    have hB : ContDiff ℝ ∞ (Qr α β W) := by
      unfold Qr radEB H1B H3B radh1b radh3b; fun_prop
    exact contDiff_radT hA hB _ i j
  symm x i j := by simp only [scl_eta hW]; rw [radT_symm]
  conserved x b := by
    have hA : ∀ s, HasDerivAt (fun s => radEA W s + α / 6 * H1A W s + β * H3A W s)
        (raddEA W s + α / 6 * (Real.exp (-(2 * W s)) * (raddh1a W s - 2 * iteratedDeriv 1 W s * radh1a W s))
          + β * (Real.exp (-(2 * W s)) * (raddh3a W s - 2 * iteratedDeriv 1 W s * radh3a W s))) s :=
      fun s => ((hasDerivAt_radEA hW s).add ((hasDerivAt_eP hW (hasDerivAt_radh1a hW s)).const_mul
        (α / 6))).add ((hasDerivAt_eP hW (hasDerivAt_radh3a hW s)).const_mul β)
    have hB : ∀ s, HasDerivAt (Qr α β W)
        (raddEB W s + α / 6 * (Real.exp (-(2 * W s)) * (raddh1b W s - 2 * iteratedDeriv 1 W s * radh1b W s))
          + β * (Real.exp (-(2 * W s)) * (raddh3b W s - 2 * iteratedDeriv 1 W s * radh3b W s))) s :=
      fun s => ((hasDerivAt_radEB hW s).add ((hasDerivAt_eP hW (hasDerivAt_radh1b hW s)).const_mul
        (α / 6))).add ((hasDerivAt_eP hW (hasDerivAt_radh3b hW s)).const_mul β)
    rw [divS_rad hW hA hB (scl_eta hW α β)]
    unfold Qr H1A H1B H3A H3B raddEA radEA raddEB radEB raddh1a radh1a raddh1b radh1b raddh3a radh3a
      raddh3b radh3b
    ring

theorem wec_radial (hW : ContDiff ℝ ∞ W) (α β : ℝ)
    (h : ∀ p, Pr α β W (sig p) ≤ 0 ∧ 0 ≤ Qr α β W (sig p)) :
    WEC (cmet (wr W)) (fun p i j => Ein (cmet (wr W)) p i j - TQ α β (cmet (wr W)) p i j) := by
  intro x v hv
  simp only [scl_radial hW]
  have e : ∑ i, ∑ j, (Pr α β W (sig x) * cmet (wr W) x i j + Qr α β W (sig x) * xl x i * xl x j)
        * v i * v j
      = Pr α β W (sig x) * (∑ i, ∑ j, cmet (wr W) x i j * v i * v j)
        + Qr α β W (sig x) * (∑ i, xl x i * v i) ^ 2 := by
    simp only [Fin.sum_univ_four]; ring
  rw [e]
  exact add_nonneg (mul_nonneg_of_nonpos_of_nonpos (h x).1 hv) (mul_nonneg (h x).2 (sq_nonneg _))

end Radial
end MasterConjecture
