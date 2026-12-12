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



/-! ## J. Jets of a conformal factor depending on `(x 0 + x 1, x 2)` only -/

lemma hasDerivAt_upd (p : Pt) (μ i : Fin 4) :
    HasDerivAt (fun s => Function.update p μ s i) (if i = μ then 1 else 0) (p μ) := by
  by_cases h : i = μ
  · subst h; simp only [Function.update_self, if_true]; exact hasDerivAt_id _
  · simp only [Function.update_of_ne h, if_neg h]; exact hasDerivAt_const _ _

lemma pd_fs {A : ℝ → ℝ} {A' : ℝ} {p : Pt} (hA : HasDerivAt A A' (p 0 + p 1)) (μ : Fin 4) :
    pd μ (fun q => A (q 0 + q 1)) p = if μ.val ≤ 1 then A' else 0 := by
  unfold pd
  have hl := (hasDerivAt_upd p μ 0).add (hasDerivAt_upd p μ 1)
  have hA' : HasDerivAt A A' (Function.update p μ (p μ) 0 + Function.update p μ (p μ) 1) := by
    simpa using hA
  rw [show (fun s => (fun q => A (q 0 + q 1)) (Function.update p μ s))
      = A ∘ ((fun s => Function.update p μ s 0) + fun s => Function.update p μ s 1) from rfl,
    (hA'.comp (p μ) hl).deriv]
  fin_cases μ <;> simp

lemma pd_fx {B : ℝ → ℝ} {B' : ℝ} {p : Pt} (hB : HasDerivAt B B' (p 2)) (μ : Fin 4) :
    pd μ (fun q => B (q 2)) p = if μ.val = 2 then B' else 0 := by
  unfold pd
  have hl := hasDerivAt_upd p μ 2
  have hB' : HasDerivAt B B' (Function.update p μ (p μ) 2) := by simpa using hB
  rw [show (fun s => (fun q => B (q 2)) (Function.update p μ s))
      = B ∘ (fun s => Function.update p μ s 2) from rfl, (hB'.comp (p μ) hl).deriv]
  fin_cases μ <;> simp

/-- `w` depends on the coordinates only through `(x 0 + x 1, x 2)` (infinitesimal form). -/
structure PlaneW (w : Pt → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ w
  d1 : pd 1 w = pd 0 w
  d3 : pd 3 w = fun _ => 0

/-- `∂_s^m ∂_x^n w`, as iterated coordinate derivatives. -/
def Jg (w : Pt → ℝ) (m n : ℕ) : Pt → ℝ := (pd 0)^[m] ((pd 2)^[n] w)

lemma contDiff_iter_pd {F : Pt → ℝ} (hF : ContDiff ℝ ∞ F) (μ : Fin 4) :
    ∀ n : ℕ, ContDiff ℝ ∞ ((pd μ)^[n] F)
  | 0 => hF
  | n + 1 => by
      rw [Function.iterate_succ_apply']; exact contDiff_pd (contDiff_iter_pd hF μ n) μ

lemma contDiff_Jg {w : Pt → ℝ} (hw : ContDiff ℝ ∞ w) (m n : ℕ) : ContDiff ℝ ∞ (Jg w m n) :=
  contDiff_iter_pd (contDiff_iter_pd hw 2 n) 0 m

lemma pd_comm_fun {F : Pt → ℝ} (hF : ContDiff ℝ ∞ F) (i j : Fin 4) :
    pd i (pd j F) = pd j (pd i F) := funext fun x => pd_comm hF i j x

lemma pd_iter_comm (i j : Fin 4) : ∀ (m : ℕ) {F : Pt → ℝ}, ContDiff ℝ ∞ F →
    pd i ((pd j)^[m] F) = (pd j)^[m] (pd i F)
  | 0, _, _ => rfl
  | m + 1, F, hF => by
      rw [Function.iterate_succ_apply, pd_iter_comm i j m (contDiff_pd hF j), pd_comm_fun hF i j,
        ← Function.iterate_succ_apply]

lemma iter_pd_zero (μ : Fin 4) : ∀ n : ℕ, (pd μ)^[n] (fun _ : Pt => (0 : ℝ)) = fun _ => 0
  | 0 => rfl
  | n + 1 => by
      rw [Function.iterate_succ_apply,
        show pd μ (fun _ : Pt => (0 : ℝ)) = fun _ => 0 from funext fun x => pd_const_fun μ 0 x]
      exact iter_pd_zero μ n

lemma pd_Jg {w : Pt → ℝ} (hw : PlaneW w) (m n : ℕ) (μ : Fin 4) (p : Pt) :
    pd μ (Jg w m n) p = if μ.val ≤ 1 then Jg w (m + 1) n p
      else if μ.val = 2 then Jg w m (n + 1) p else 0 := by
  have hF := contDiff_iter_pd hw.smooth 2 n
  have h0 : pd 0 (Jg w m n) = Jg w (m + 1) n := by
    unfold Jg; rw [Function.iterate_succ_apply']
  have h1 : pd 1 (Jg w m n) = Jg w (m + 1) n := by
    unfold Jg
    rw [pd_iter_comm 1 0 m hF, pd_iter_comm 1 2 n hw.smooth, hw.d1,
      ← pd_iter_comm 0 2 n hw.smooth, ← Function.iterate_succ_apply]
  have h2 : pd 2 (Jg w m n) = Jg w m (n + 1) := by
    unfold Jg
    rw [pd_iter_comm 2 0 m hF, Function.iterate_succ_apply' (pd 2) n w]
  have h3 : pd 3 (Jg w m n) = fun _ => 0 := by
    unfold Jg
    rw [pd_iter_comm 3 0 m hF, pd_iter_comm 3 2 n hw.smooth, hw.d3, iter_pd_zero, iter_pd_zero]
  fin_cases μ
  · show pd 0 (Jg w m n) p = _
    rw [h0]; simp
  · show pd 1 (Jg w m n) p = _
    rw [h1]; simp
  · show pd 2 (Jg w m n) p = _
    rw [h2]; simp
  · show pd 3 (Jg w m n) p = _
    rw [h3]; simp


/-! ### Jet expressions and their coordinate derivatives -/

/-- Polynomial expressions in the jets `∂_s^m ∂_x^n w` and `e^{-2w}`. -/
inductive JE : Type
  | c (r : ℝ)
  | j (m n : ℕ)
  | e
  | add (a b : JE)
  | mul (a b : JE)

namespace JE

/-- Evaluation at a point. -/
def ev (w : Pt → ℝ) : JE → Pt → ℝ
  | c r => fun _ => r
  | j m n => Jg w m n
  | e => fun p => Real.exp (-(2 * w p))
  | add a b => fun p => ev w a p + ev w b p
  | mul a b => fun p => ev w a p * ev w b p

/-- `∂_μ w`. -/
def dW (μ : Fin 4) : JE := if μ.val ≤ 1 then j 1 0 else if μ.val = 2 then j 0 1 else c 0

/-- Formal coordinate derivative. -/
def d (μ : Fin 4) : JE → JE
  | c _ => c 0
  | j m n => if μ.val ≤ 1 then j (m + 1) n else if μ.val = 2 then j m (n + 1) else c 0
  | e => mul (mul (c (-2)) (dW μ)) e
  | add a b => add (d μ a) (d μ b)
  | mul a b => add (mul (d μ a) b) (mul a (d μ b))

end JE

section JetE
variable {w : Pt → ℝ}
open JE

lemma pd_wW (hw : PlaneW w) (μ : Fin 4) (p : Pt) :
    pd μ w p = ev w (dW μ) p := by
  have := pd_Jg hw 0 0 μ p
  rw [show Jg w 0 0 = w from rfl] at this
  rw [this]
  unfold dW; split_ifs <;> simp [ev]

lemma contDiff_ev (hw : PlaneW w) : ∀ a : JE, ContDiff ℝ ∞ (ev w a)
  | c r => contDiff_const
  | j m n => contDiff_Jg hw.smooth m n
  | e => Real.contDiff_exp.comp ((hw.smooth).const_smul (2 : ℝ)).neg
  | add a b => (contDiff_ev hw a).add (contDiff_ev hw b)
  | mul a b => (contDiff_ev hw a).mul (contDiff_ev hw b)

lemma pd_ev (hw : PlaneW w) (μ : Fin 4) (p : Pt) :
    ∀ a : JE, pd μ (ev w a) p = ev w (d μ a) p
  | c r => by simp [ev, d]
  | j m n => by
      rw [show ev w (j m n) = Jg w m n from rfl, pd_Jg hw]
      unfold d; split_ifs <;> simp [ev]
  | e => by
      have hd : DifferentiableAt ℝ (fun p => -(2 * w p)) p :=
        ((cd_diff (hw.smooth) p).const_mul 2).neg
      show pd μ (fun p => Real.exp (-(2 * w p))) p = _
      rw [pd_exp hd]
      have : pd μ (fun p => -(2 * w p)) p = -2 * pd μ (w) p := by
        rw [show (fun p => -(2 * w p)) = fun p => (-2) * w p by funext q; ring,
          pd_const_mul _ (cd_diff (hw.smooth) p)]
      rw [this, pd_wW hw]
      simp only [d, ev]; ring
  | add a b => by
      show pd μ (fun p => ev w a p + ev w b p) p = _
      rw [pd_add (cd_diff (contDiff_ev hw a) p) (cd_diff (contDiff_ev hw b) p),
        pd_ev hw μ p a, pd_ev hw μ p b]; rfl
  | mul a b => by
      show pd μ (fun p => ev w a p * ev w b p) p = _
      rw [pd_mul (cd_diff (contDiff_ev hw a) p) (cd_diff (contDiff_ev hw b) p),
        pd_ev hw μ p a, pd_ev hw μ p b]; rfl

lemma pd_ev_fun (hw : PlaneW w) (μ : Fin 4) (a : JE) :
    pd μ (ev w a) = ev w (d μ a) := funext fun p => pd_ev hw μ p a

lemma pd_wW_fun (hw : PlaneW w) (μ : Fin 4) :
    pd μ (w) = ev w (dW μ) := funext fun p => pd_wW hw μ p

end JetE


namespace JE
def sum4 (F : Fin 4 → JE) : JE := add (add (add (F 0) (F 1)) (F 2)) (F 3)
def sm (r : ℝ) (a : JE) : JE := mul (c r) a
/-- `□_η w`. -/
def boxW : JE := sum4 fun a => sm (ηd a) (d a (dW a))
/-- `η(∂w, ∂w)`. -/
def gradW : JE := sum4 fun a => sm (ηd a) (mul (dW a) (dW a))
def δη (b d : Fin 4) : ℝ := if b = d then ηd b else 0
def ricE (b k : Fin 4) : JE :=
  add (sm (-2) (add (d b (dW k)) (sm (-1) (mul (dW b) (dW k))))) (sm (-(δη b k)) (add boxW (sm 2 gradW)))
def scalE : JE := sm (-6) (mul e (add boxW gradW))
def einE (b k : Fin 4) : JE := add (ricE b k) (sm (3 * δη b k) (add boxW gradW))
end JE

section JetE
variable {w : Pt → ℝ}
open JE

lemma ev_sum4 (F : Fin 4 → JE) (p : Pt) :
    ev w (sum4 F) p = ∑ a, ev w (F a) p := by
  simp [sum4, ev, Fin.sum_univ_four]

lemma boxη_wW (hw : PlaneW w) (p : Pt) : boxη (w) p = ev w boxW p := by
  simp only [boxη, boxW, ev_sum4, pd_wW_fun hw, pd_ev hw]; simp [sm, ev]

lemma gradη_wW (hw : PlaneW w) (p : Pt) : gradη (w) p = ev w gradW p := by
  simp only [gradη, gradW, ev_sum4, pd_wW hw]; simp [sm, ev, sq]

lemma ric_wW (hw : PlaneW w) (p : Pt) (b k : Fin 4) :
    Ric (cmet (w)) p b k = ev w (ricE b k) p := by
  rw [ric_cmet (hw.smooth), boxη_wW hw, gradη_wW hw]
  simp only [pd_wW_fun hw, pd_ev hw, pd_wW hw]
  simp only [ricE, sm, ev, δη]; ring

lemma scal_wW (hw : PlaneW w) (p : Pt) :
    scal (cmet (w)) p = ev w scalE p := by
  rw [scal_cmet (hw.smooth), boxη_wW hw, gradη_wW hw]
  simp only [scalE, sm, ev]; ring

lemma scal_wW_fun (hw : PlaneW w) : scal (cmet (w)) = ev w scalE :=
  funext fun p => scal_wW hw p

lemma ein_wW (hw : PlaneW w) (p : Pt) (b k : Fin 4) :
    Ein (cmet (w)) p b k = ev w (einE b k) p := by
  rw [Ein, ric_wW hw, scal_wW hw, cmet_apply]
  have hE : Real.exp (-(2 * w p)) * Real.exp (2 * w p) = 1 := by
    rw [← Real.exp_add]; simp
  simp only [einE, scalE, sm, ev, δη]
  split_ifs <;> first
    | ring1
    | linear_combination (3 * ηd b * (ev w boxW p + ev w gradW p)) * hE

lemma gam_wW (hw : PlaneW w) (p : Pt) (i j k : Fin 4) :
    Gam (cmet (w)) p i j k = ∑ m, cG i j k m * ev w (dW m) p := by
  rw [gam_cmet (hw.smooth)]; simp only [pd_wW hw]

lemma divS_ein_wW (hw : PlaneW w) (p : Pt) (b : Fin 4) :
    divS (cmet (w)) (Ein (cmet (w))) p b = 0 := by
  have e1 : Ein (cmet (w)) = fun y i j => ev w (einE i j) y :=
    funext fun y => funext fun i => funext fun j => ein_wW hw y i j
  rw [e1]
  simp only [divS, cmet_inv_apply, gam_wW hw, pd_ev hw]
  fin_cases b <;>
    simp [Fin.sum_univ_four, einE, ricE, boxW, gradW, sum4, sm, δη, JE.d, dW, ev, cG, ηd] <;> ring

end JetE

namespace JE
def wR (k : Fin 4) : JE := sm (ηd k) (mul (dW k) (d k scalE))
def hessRE (i j : Fin 4) : JE :=
  add (d i (d j scalE)) (add (sm (-1) (mul (dW i) (d j scalE)))
    (add (sm (-1) (mul (dW j) (d i scalE))) (sm (δη i j) (sum4 wR))))
def boxRin : JE := add (sum4 fun a => sm (ηd a) (d a (d a scalE))) (sm 2 (sum4 wR))
def bg2 : JE := mul (add boxW gradW) (add boxW gradW)
def h1E (i j : Fin 4) : JE :=
  add (sm 2 (hessRE i j)) (add (sm (-2 * δη i j) boxRin)
    (add (sm (18 * δη i j) (mul e bg2)) (sm (-2) (mul scalE (ricE i j)))))
def ricSqE : JE := sum4 fun c => sum4 fun k => sm (ηd c * ηd k) (mul (ricE c k) (ricE c k))
def h3E (i j : Fin 4) : JE :=
  add (mul e (sum4 fun c => sm (ηd c) (mul (ricE i c) (ricE c j))))
    (add (sm (-(2 / 3)) (mul scalE (ricE i j)))
      (add (sm (-(1 / 2) * δη i j) (mul e ricSqE)) (sm (9 * δη i j) (mul e bg2))))
end JE

section JetE
variable {w : Pt → ℝ}
open JE

lemma expE (p : Pt) : Real.exp (-(2 * w p)) * Real.exp (2 * w p) = 1 := by
  rw [← Real.exp_add]; simp

lemma hessR_wW (hw : PlaneW w) (p : Pt) (i j : Fin 4) :
    hess (cmet (w)) (scal (cmet (w))) p i j = ev w (hessRE i j) p := by
  rw [hess_cmet (hw.smooth), scal_wW_fun hw]
  simp only [pd_ev_fun hw, pd_ev hw, pd_wW hw]
  simp [hessRE, wR, sm, ev, δη, Fin.sum_univ_four, sum4]; ring

lemma boxR_wW (hw : PlaneW w) (p : Pt) :
    box (cmet (w)) (scal (cmet (w))) p
      = Real.exp (-(2 * w p)) * ev w boxRin p := by
  rw [box_cmet (hw.smooth), scal_wW_fun hw]
  simp only [pd_ev_fun hw, pd_ev hw, pd_wW hw]
  simp [boxRin, wR, sm, ev, Fin.sum_univ_four, sum4]; ring

lemma h1_wW (hw : PlaneW w) (p : Pt) (i j : Fin 4) :
    H1 (cmet (w)) p i j = ev w (h1E i j) p := by
  rw [H1, hessR_wW hw, boxR_wW hw, ric_wW hw, cmet_apply]
  have hE := expE (w := w) p
  simp only [scal_wW hw, h1E, scalE, bg2, sm, ev, δη]
  split_ifs <;> first
    | ring1
    | linear_combination (-2 * ηd i * ev w boxRin p
        + 18 * ηd i * Real.exp (-(2 * w p))
          * (ev w boxW p + ev w gradW p) ^ 2) * hE

lemma ricsq_wW (hw : PlaneW w) (p : Pt) :
    (∑ c, ∑ d, ∑ e, ∑ k, (cmet (w) p)⁻¹ c e * (cmet (w) p)⁻¹ d k
        * Ric (cmet (w)) p c d * Ric (cmet (w)) p e k)
      = Real.exp (-(2 * w p)) ^ 2 * ev w ricSqE p := by
  simp only [cmet_inv_apply, ric_wW hw]
  simp [ricSqE, sum4, sm, ev, Fin.sum_univ_four]; ring

lemma h3_wW (hw : PlaneW w) (p : Pt) (i j : Fin 4) :
    H3 (cmet (w)) p i j = ev w (h3E i j) p := by
  rw [H3, ricsq_wW hw, cmet_apply]
  have hE := expE (w := w) p
  simp only [cmet_inv_apply, ric_wW hw, scal_wW hw]
  simp [h3E, scalE, bg2, sm, ev, δη, sum4, Fin.sum_univ_four]
  split_ifs <;> first
    | ring1
    | linear_combination (-(1 / 2) * ηd i * Real.exp (-(2 * w p)) * ev w ricSqE p
        + 9 * ηd i * Real.exp (-(2 * w p))
          * (ev w boxW p + ev w gradW p) ^ 2) * hE

end JetE


section JetE
variable {w : Pt → ℝ}
open JE

lemma divS_h3_wW (hw : PlaneW w) (p : Pt) (b : Fin 4) :
    divS (cmet (w)) (H3 (cmet (w))) p b = 0 := by
  have e1 : H3 (cmet (w)) = fun y i j => ev w (h3E i j) y :=
    funext fun y => funext fun i => funext fun j => h3_wW hw y i j
  rw [e1]
  simp only [divS, cmet_inv_apply, gam_wW hw, pd_ev hw]
  fin_cases b <;>
    simp [Fin.sum_univ_four, h3E, ricSqE, scalE, bg2, ricE, boxW, gradW, sum4, sm, δη, JE.d, dW,
      ev, cG, ηd] <;> ring


lemma divS_h1_wW_aux (hw : PlaneW w) (p : Pt) (b : Fin 4) :
    divS (cmet (w)) (H1 (cmet (w))) p b
      = ∑ a, ∑ q, (cmet (w) p)⁻¹ a q * (ev w (JE.d q (h1E a b)) p
        - (∑ k, (∑ m, cG k q a m * ev w (dW m) p) * ev w (h1E k b) p)
        - ∑ k, (∑ m, cG k q b m * ev w (dW m) p) * ev w (h1E a k) p) := by
  have e1 : H1 (cmet (w)) = fun y i j => ev w (h1E i j) y :=
    funext fun y => funext fun i => funext fun j => h1_wW hw y i j
  rw [e1]
  simp only [divS, gam_wW hw, pd_ev hw]

lemma divS_h1_wW0 (hw : PlaneW w) (p : Pt) :
    divS (cmet (w)) (H1 (cmet (w))) p 0 = 0 := by
  rw [divS_h1_wW_aux hw]
  simp only [cmet_inv_apply]
  simp [Fin.sum_univ_four, h1E, hessRE, boxRin, wR, scalE, bg2, ricE, boxW, gradW, sum4, sm, δη,
    JE.d, dW, ev, cG, ηd] <;> ring

lemma divS_h1_wW1 (hw : PlaneW w) (p : Pt) :
    divS (cmet (w)) (H1 (cmet (w))) p 1 = 0 := by
  rw [divS_h1_wW_aux hw]
  simp only [cmet_inv_apply]
  simp [Fin.sum_univ_four, h1E, hessRE, boxRin, wR, scalE, bg2, ricE, boxW, gradW, sum4, sm, δη,
    JE.d, dW, ev, cG, ηd] <;> ring

lemma divS_h1_wW2 (hw : PlaneW w) (p : Pt) :
    divS (cmet (w)) (H1 (cmet (w))) p 2 = 0 := by
  rw [divS_h1_wW_aux hw]
  simp only [cmet_inv_apply]
  simp [Fin.sum_univ_four, h1E, hessRE, boxRin, wR, scalE, bg2, ricE, boxW, gradW, sum4, sm, δη,
    JE.d, dW, ev, cG, ηd] <;> ring

lemma divS_h1_wW3 (hw : PlaneW w) (p : Pt) :
    divS (cmet (w)) (H1 (cmet (w))) p 3 = 0 := by
  rw [divS_h1_wW_aux hw]
  simp only [cmet_inv_apply]
  simp [Fin.sum_univ_four, h1E, hessRE, boxRin, wR, scalE, bg2, ricE, boxW, gradW, sum4, sm, δη,
    JE.d, dW, ev, cG, ηd] <;> ring

lemma divS_h1_wW (hw : PlaneW w) (p : Pt) (b : Fin 4) :
    divS (cmet (w)) (H1 (cmet (w))) p b = 0 := by
  fin_cases b
  · exact divS_h1_wW0 hw p
  · exact divS_h1_wW1 hw p
  · exact divS_h1_wW2 hw p
  · exact divS_h1_wW3 hw p

end JetE

/-! ## F. The compactly supported log-concave profile `f(s) = exp(-1/(1-s²))` on `|s| < 1` -/

/-- The bump `fb(s) = exp(-1/(1-s²))` for `|s| < 1`, `0` otherwise. -/
def fb (s : ℝ) : ℝ := expNegInvGlue (1 - s ^ 2)

lemma fb_contDiff : ContDiff ℝ ∞ fb :=
  expNegInvGlue.contDiff.comp (contDiff_const.sub (contDiff_id.pow 2))

lemma fb_nonneg (s : ℝ) : 0 ≤ fb s := expNegInvGlue.nonneg _

lemma fb_le_one (s : ℝ) : fb s ≤ 1 := by
  unfold fb expNegInvGlue
  split_ifs with h
  · norm_num
  · have : 0 < 1 - s ^ 2 := lt_of_not_ge h
    rw [Real.exp_le_one_iff]
    have : 0 < (1 - s ^ 2)⁻¹ := inv_pos.mpr this
    linarith

lemma fb_pos {s : ℝ} (hs : s ^ 2 < 1) : 0 < fb s := expNegInvGlue.pos_of_pos (by linarith)

lemma fb_eq_zero {s : ℝ} (hs : 1 ≤ s ^ 2) : fb s = 0 :=
  expNegInvGlue.zero_of_nonpos (by linarith)

lemma iter_fb_zero_open (m : ℕ) {s : ℝ} (hs : 1 < s ^ 2) : iteratedDeriv m fb s = 0 := by
  have hev : fb =ᶠ[𝓝 s] fun _ => 0 := by
    have hc : Continuous fun t : ℝ => t ^ 2 := continuous_pow 2
    have : ∀ᶠ t in 𝓝 s, 1 < t ^ 2 := hc.continuousAt.eventually (lt_mem_nhds hs)
    filter_upwards [this] with t ht
    exact fb_eq_zero ht.le
  rw [hev.iteratedDeriv_eq]
  simp [iteratedDeriv_const]

lemma iter_fb_zero (m : ℕ) {s : ℝ} (hs : 1 ≤ s ^ 2) : iteratedDeriv m fb s = 0 := by
  rcases hs.lt_or_eq with h | h
  · exact iter_fb_zero_open m h
  · -- `s = ±1`: limit of zeros from outside
    have hcont : Continuous (iteratedDeriv m fb) := by
      rw [iteratedDeriv_eq_iterate]; exact (fb_contDiff.iterate_deriv m).continuous
    have hs' : s = 1 ∨ s = -1 := by
      have : (s - 1) * (s + 1) = 0 := by nlinarith
      rcases mul_eq_zero.1 this with h1 | h1
      · left; linarith
      · right; linarith
    have key : ∀ t : ℝ, |t| > 1 → iteratedDeriv m fb t = 0 := fun t ht =>
      iter_fb_zero_open m (by nlinarith [abs_mul_abs_self t, sq_abs t])
    rcases hs' with rfl | rfl
    · have : Tendsto (fun n : ℕ => (1 : ℝ) + 1 / (n + 1)) atTop (𝓝 1) := by
        simpa using tendsto_one_div_add_atTop_nhds_zero_nat.const_add (1 : ℝ)
      have hl := (hcont.tendsto 1).comp this
      have hz : ∀ n : ℕ, iteratedDeriv m fb ((1 : ℝ) + 1 / (n + 1)) = 0 := by
        intro n
        have hp : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        exact key _ (by rw [abs_of_pos (by linarith)]; linarith)
      exact tendsto_nhds_unique hl (by simp only [Function.comp_def, hz]; exact tendsto_const_nhds)
    · have : Tendsto (fun n : ℕ => (-1 : ℝ) - 1 / (n + 1)) atTop (𝓝 (-1)) := by
        simpa using tendsto_one_div_add_atTop_nhds_zero_nat.const_sub (-1 : ℝ)
      have hl := (hcont.tendsto (-1)).comp this
      have hz : ∀ n : ℕ, iteratedDeriv m fb ((-1 : ℝ) - 1 / (n + 1)) = 0 := by
        intro n
        have hp : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        exact key _ (by rw [abs_of_neg (by linarith)]; linarith)
      exact tendsto_nhds_unique hl (by simp only [Function.comp_def, hz]; exact tendsto_const_nhds)

/-- `g(s) = -1/(1-s²)`, `g' = -2s/(1-s²)²`, `g'' = -(2 + 6 s²)/(1-s²)³`. -/
lemma fb_logconcave {s : ℝ} (hs : s ^ 2 < 1) :
    iteratedDeriv 2 fb s * fb s - deriv fb s ^ 2 ≤ 0 := by
  have hinv : ∀ t : ℝ, 1 - t ^ 2 ≠ 0 →
      HasDerivAt (fun u : ℝ => -(1 - u ^ 2)⁻¹) (-(2 * t) / (1 - t ^ 2) ^ 2) t := by
    intro t h1t
    have h1 : HasDerivAt (fun u : ℝ => 1 - u ^ 2) (-(2 * t)) t := by
      simpa using (hasDerivAt_pow 2 t).const_sub 1
    have h2 := (h1.inv h1t).neg
    convert h2 using 1; ring
  -- local formulas on the open set `t² < 1`
  have hloc : ∀ t : ℝ, t ^ 2 < 1 → fb t = Real.exp (-(1 - t ^ 2)⁻¹) := fun t ht => by
    unfold fb expNegInvGlue; rw [if_neg (by linarith)]
  have hd1 : ∀ t : ℝ, t ^ 2 < 1 →
      HasDerivAt fb (Real.exp (-(1 - t ^ 2)⁻¹) * (-(2 * t) / (1 - t ^ 2) ^ 2)) t := by
    intro t ht
    have h1t : (1 - t ^ 2) ≠ 0 := by linarith
    have hin := hinv t h1t
    have hev : (fun u => Real.exp (-(1 - u ^ 2)⁻¹)) =ᶠ[𝓝 t] fb := by
      have : ∀ᶠ u in 𝓝 t, u ^ 2 < 1 :=
        (continuous_pow 2).continuousAt.eventually (gt_mem_nhds ht)
      filter_upwards [this] with u hu; exact (hloc u hu).symm
    exact (hin.exp).congr_of_eventuallyEq hev.symm
  have hderiv : deriv fb =ᶠ[𝓝 s] fun t => Real.exp (-(1 - t ^ 2)⁻¹) * (-(2 * t) / (1 - t ^ 2) ^ 2) := by
    have : ∀ᶠ u in 𝓝 s, u ^ 2 < 1 := (continuous_pow 2).continuousAt.eventually (gt_mem_nhds hs)
    filter_upwards [this] with u hu; exact (hd1 u hu).deriv
  have h1s : (1 - s ^ 2) ≠ 0 := by linarith
  have hd2 : HasDerivAt (fun t => Real.exp (-(1 - t ^ 2)⁻¹) * (-(2 * t) / (1 - t ^ 2) ^ 2))
      (Real.exp (-(1 - s ^ 2)⁻¹) * (-(2 * s) / (1 - s ^ 2) ^ 2) * (-(2 * s) / (1 - s ^ 2) ^ 2)
        + Real.exp (-(1 - s ^ 2)⁻¹) * (-(2 + 6 * s ^ 2) / (1 - s ^ 2) ^ 3)) s := by
    have hin := hinv s h1s
    have hr : HasDerivAt (fun u : ℝ => -(2 * u) / (1 - u ^ 2) ^ 2) (-(2 + 6 * s ^ 2) / (1 - s ^ 2) ^ 3) s := by
      have hn : HasDerivAt (fun u : ℝ => -(2 * u)) (-2) s := by
        convert (hasDerivAt_id s).const_mul (-2) using 1
        · funext u; simp
        · simp
      have h1 : HasDerivAt (fun u : ℝ => 1 - u ^ 2) (-(2 * s)) s := by
        simpa using (hasDerivAt_pow 2 s).const_sub 1
      have hdn := h1.pow 2
      have := hn.div hdn (pow_ne_zero 2 h1s)
      convert this using 1
      norm_num
      field_simp
      ring
    convert (hin.exp).mul hr using 1
  have h2 : iteratedDeriv 2 fb s = Real.exp (-(1 - s ^ 2)⁻¹) * (-(2 * s) / (1 - s ^ 2) ^ 2)
      * (-(2 * s) / (1 - s ^ 2) ^ 2) + Real.exp (-(1 - s ^ 2)⁻¹) * (-(2 + 6 * s ^ 2) / (1 - s ^ 2) ^ 3) := by
    rw [iteratedDeriv_succ, iteratedDeriv_one, hderiv.deriv_eq, hd2.deriv]
  rw [h2, (hd1 s hs).deriv, hloc s hs]
  have hpos : 0 < (1 - s ^ 2) ^ 3 := pow_pos (by linarith) 3
  have : Real.exp (-(1 - s ^ 2)⁻¹) * (-(2 + 6 * s ^ 2) / (1 - s ^ 2) ^ 3) * Real.exp (-(1 - s ^ 2)⁻¹) ≤ 0 := by
    have : -(2 + 6 * s ^ 2) / (1 - s ^ 2) ^ 3 ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by nlinarith) hpos.le
    have := mul_nonpos_of_nonneg_of_nonpos (Real.exp_pos (-(1 - s ^ 2)⁻¹)).le this
    nlinarith [Real.exp_pos (-(1 - s ^ 2)⁻¹)]
  nlinarith [this]

section JetE
variable {w : Pt → ℝ}
open JE

lemma null_of_cmet (p : Pt) (v : Fin 4 → ℝ) (w : Pt → ℝ)
    (hv : ∑ i, ∑ j, cmet w p i j * v i * v j = 0) :
    -v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2 = 0 := by
  simp only [cmet_apply, Fin.sum_univ_four] at hv
  simp [ηd] at hv
  have hpos := Real.exp_pos (2 * w p)
  have : Real.exp (2 * w p) * (-v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2) = 0 := by
    linear_combination hv
  rcases mul_eq_zero.1 this with h | h
  · exact absurd h hpos.ne'
  · exact h

lemma rvv_wW (hw : PlaneW w) (p : Pt) (v : Fin 4 → ℝ)
    (hN : -v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2 = 0) :
    ∑ i, ∑ j, Ric (cmet (w)) p i j * v i * v j
      = -2 * ((Jg w 2 0 p * (v 0 + v 1) ^ 2 + 2 * Jg w 1 1 p * (v 0 + v 1) * v 2
          + Jg w 0 2 p * v 2 ^ 2) - (Jg w 1 0 p * (v 0 + v 1) + Jg w 0 1 p * v 2) ^ 2) := by
  simp only [ric_wW hw]
  simp [Fin.sum_univ_four, ricE, boxW, gradW, sum4, sm, δη, JE.d, dW, ev, ηd]
  linear_combination (-(Jg w 0 2 p + 2 * Jg w 0 1 p ^ 2)) * hN

end JetE

/-! ### R1: region functions (algebraic cores) -/

/-- `e^{-1/v} ≤ 24 v⁴` for `v > 0`. -/
lemma exp_neg_inv_le (v : ℝ) (hv : 0 < v) : Real.exp (-v⁻¹) ≤ 24 * v ^ 4 := by
  have hy : 0 < v⁻¹ := inv_pos.mpr hv
  have h4 : v⁻¹ ^ 4 / 24 ≤ Real.exp v⁻¹ := by
    simpa [Nat.factorial] using Real.pow_div_factorial_le_exp v⁻¹ hy.le 4
  rw [Real.exp_neg]
  have hpos : 0 < v⁻¹ ^ 4 / 24 := by positivity
  calc (Real.exp v⁻¹)⁻¹ ≤ (v⁻¹ ^ 4 / 24)⁻¹ := inv_anti₀ hpos h4
    _ = 24 * v ^ 4 := by field_simp

/-- Derivative bound for `ρ = E(v)/6`, `v = 1 - w`, `0 ≤ w`: `(E(v) (1-v)/v² /6)² ≤ 4 E(v)/6`. -/
lemma rho_x_sq_le (v : ℝ) (hv : 0 < v) (hv1 : v ≤ 1) :
    (Real.exp (-v⁻¹) * v⁻¹ ^ 2 * (1 - v) / 6) ^ 2 ≤ 4 * (Real.exp (-v⁻¹) / 6) := by
  have hE := exp_neg_inv_le v hv
  have hE0 : 0 < Real.exp (-v⁻¹) := Real.exp_pos _
  have h1v : 0 ≤ 1 - v := by linarith
  have h1v' : (1 - v) ^ 2 ≤ 1 := by nlinarith
  have hvv : v⁻¹ ^ 4 * v ^ 4 = 1 := by
    rw [← mul_pow, inv_mul_cancel₀ hv.ne']; simp
  have key : Real.exp (-v⁻¹) * v⁻¹ ^ 4 ≤ 24 := by
    have := mul_le_mul_of_nonneg_left hE (le_of_lt (pow_pos (inv_pos.mpr hv) 4))
    nlinarith [this, hvv]
  have hv4 : 0 ≤ v⁻¹ ^ 4 := by positivity
  calc (Real.exp (-v⁻¹) * v⁻¹ ^ 2 * (1 - v) / 6) ^ 2
      = Real.exp (-v⁻¹) * (Real.exp (-v⁻¹) * v⁻¹ ^ 4) * (1 - v) ^ 2 / 36 := by ring
    _ ≤ Real.exp (-v⁻¹) * 24 * 1 / 36 := by gcongr
    _ ≤ 4 * (Real.exp (-v⁻¹) / 6) := by nlinarith

/-- The capped null-cone profile `H(σ, ρ) = 2ρ / (2ρ + 2(σ+2) + √(4(σ+2)² + ρ²))`. -/
def Hcap (σ ρ : ℝ) : ℝ :=
  2 * ρ / (2 * ρ + 2 * (σ + 2) + Real.sqrt (4 * (σ + 2) ^ 2 + ρ ^ 2))

/-- `S = √(4(σ+2)² + ρ²)` and the denominator `D` of `Hcap`. -/
def Sq (σ ρ : ℝ) : ℝ := Real.sqrt (4 * (σ + 2) ^ 2 + ρ ^ 2)
def Dn (σ ρ : ℝ) : ℝ := 2 * ρ + 2 * (σ + 2) + Sq σ ρ

/-- Partial derivatives of `Hcap`. -/
def HcapS (σ ρ : ℝ) : ℝ := -(2 * ρ * (2 + 4 * (σ + 2) / Sq σ ρ)) / Dn σ ρ ^ 2
def HcapR (σ ρ : ℝ) : ℝ := 4 * (σ + 2) * (Sq σ ρ + 2 * (σ + 2)) / Sq σ ρ / Dn σ ρ ^ 2

lemma sqrt_ge_two_abs (m ρ : ℝ) : 2 * |m| ≤ Real.sqrt (4 * m ^ 2 + ρ ^ 2) := by
  rw [show 2 * |m| = Real.sqrt ((2 * |m|) ^ 2) by rw [Real.sqrt_sq (by positivity)]]
  exact Real.sqrt_le_sqrt (by rw [mul_pow, sq_abs]; nlinarith)

lemma Hcap_den_pos {σ ρ : ℝ} (hρ : 0 ≤ ρ) (hne : 0 < ρ ∨ -2 < σ) :
    0 < 2 * ρ + 2 * (σ + 2) + Real.sqrt (4 * (σ + 2) ^ 2 + ρ ^ 2) := by
  have hS := sqrt_ge_two_abs (σ + 2) ρ
  rcases hne with h | h
  · nlinarith [neg_abs_le (σ + 2)]
  · nlinarith [le_abs_self (σ + 2)]

lemma Hcap_S_pos {σ ρ : ℝ} (hne : 0 < ρ ∨ -2 < σ) :
    0 < Real.sqrt (4 * (σ + 2) ^ 2 + ρ ^ 2) := by
  apply Real.sqrt_pos.mpr
  rcases hne with h | h <;> nlinarith

lemma hasDerivAt_Hcap_σ {σ ρ : ℝ} (hρ : 0 ≤ ρ) (hne : 0 < ρ ∨ -2 < σ) :
    HasDerivAt (fun s => Hcap s ρ) (HcapS σ ρ) σ := by
  have hS := Hcap_S_pos hne
  have hD := Hcap_den_pos hρ hne
  have hin : HasDerivAt (fun s : ℝ => 4 * (s + 2) ^ 2 + ρ ^ 2) (8 * (σ + 2)) σ := by
    have := (((hasDerivAt_id σ).add_const 2).pow 2).const_mul 4 |>.add_const (ρ ^ 2)
    convert this using 1 <;> simp [id] ; ring
  have hsq := hin.sqrt (by
    intro h0; rw [h0, Real.sqrt_zero] at hS; exact lt_irrefl _ hS)
  have hden : HasDerivAt (fun s : ℝ => 2 * ρ + 2 * (s + 2) + Real.sqrt (4 * (s + 2) ^ 2 + ρ ^ 2))
      (2 + 8 * (σ + 2) / (2 * Real.sqrt (4 * (σ + 2) ^ 2 + ρ ^ 2))) σ := by
    have := ((((hasDerivAt_id σ).add_const 2).const_mul 2).const_add (2 * ρ)).add hsq
    convert this using 1
    · funext r; simp [id]
    · simp
  have := (hasDerivAt_const σ (2 * ρ)).div hden hD.ne'
  unfold Hcap HcapS Dn Sq
  convert this using 1
  ring

lemma numR (m ρ S : ℝ) (hS : 0 < S) (h : S ^ 2 = 4 * m ^ 2 + ρ ^ 2) :
    2 * (2 * ρ + 2 * m + S) - 2 * ρ * (2 + 2 * ρ / (2 * S)) = 4 * m * (S + 2 * m) / S := by
  field_simp
  linear_combination 2 * h

lemma hasDerivAt_Hcap_ρ {σ ρ : ℝ} (hρ : 0 ≤ ρ) (hne : 0 < ρ ∨ -2 < σ) :
    HasDerivAt (fun r => Hcap σ r) (HcapR σ ρ) ρ := by
  have hS := Hcap_S_pos hne
  have hD := Hcap_den_pos hρ hne
  have hin : HasDerivAt (fun r : ℝ => 4 * (σ + 2) ^ 2 + r ^ 2) (2 * ρ) ρ := by
    simpa using (hasDerivAt_pow 2 ρ).const_add (4 * (σ + 2) ^ 2)
  have hsq := hin.sqrt (by
    intro h0; rw [h0, Real.sqrt_zero] at hS; exact lt_irrefl _ hS)
  have hden : HasDerivAt (fun r : ℝ => 2 * r + 2 * (σ + 2) + Real.sqrt (4 * (σ + 2) ^ 2 + r ^ 2))
      (2 + 2 * ρ / (2 * Real.sqrt (4 * (σ + 2) ^ 2 + ρ ^ 2))) ρ := by
    have := (((hasDerivAt_id ρ).const_mul 2).add_const (2 * (σ + 2))).add hsq
    convert this using 1
    · funext r; simp [id]
    · simp
  have := ((hasDerivAt_id ρ).const_mul 2).div hden hD.ne'
  unfold Hcap HcapR Dn Sq
  convert this using 1
  · funext r; simp
  · simp only [id, mul_one]
    rw [← numR (σ + 2) ρ _ hS (Real.sq_sqrt (by positivity))]

lemma HcapR_nonneg {σ ρ : ℝ} (hσ : -2 ≤ σ) (hne : 0 < ρ ∨ -2 < σ) : 0 ≤ HcapR σ ρ := by
  have hS := Hcap_S_pos hne
  unfold HcapR Dn Sq
  have : 0 ≤ σ + 2 := by linarith
  positivity

/-- **Achronality core**: `H_σ + 2ρ H_ρ² ≤ 0`. -/
lemma Hcap_ach {σ ρ : ℝ} (hρ : 0 ≤ ρ) (hne : 0 < ρ ∨ -2 < σ) :
    HcapS σ ρ + 2 * ρ * HcapR σ ρ ^ 2 ≤ 0 := by
  have hS := Hcap_S_pos hne
  have hD := Hcap_den_pos hρ hne
  unfold HcapS HcapR
  unfold Dn at hD ⊢
  unfold Sq at hS ⊢
  set m := σ + 2 with hm
  set S := Real.sqrt (4 * m ^ 2 + ρ ^ 2) with hSdef
  set D := 2 * ρ + 2 * m + S with hDdef
  have hS2 : S ^ 2 = 4 * m ^ 2 + ρ ^ 2 := Real.sq_sqrt (by positivity)
  have hSa := sqrt_ge_two_abs m ρ
  have hSm : 0 ≤ S + 2 * m := by nlinarith [neg_abs_le m]
  have hSm' : 0 ≤ S - 2 * m := by nlinarith [le_abs_self m]
  -- reduce to `8 m² (S + 2m) ≤ S D²`
  have key : 8 * m ^ 2 * (S + 2 * m) ≤ S * D ^ 2 := by
    rcases le_total 0 m with h0 | h0
    · have hDS : S + 2 * m ≤ D := by rw [hDdef]; linarith
      have : (S + 2 * m) ^ 2 ≤ D ^ 2 := by gcongr
      have h8 : 8 * m ^ 2 ≤ S * (S + 2 * m) := by nlinarith
      nlinarith [mul_le_mul_of_nonneg_left this hS.le]
    · -- m ≤ 0: (S + 2m)(S - 2m) = ρ², S ≥ -2m, D ≥ 2ρ
      have hprod : (S + 2 * m) * (S - 2 * m) = ρ ^ 2 := by nlinarith
      have hD2 : 4 * ρ ^ 2 ≤ D ^ 2 := by
        have : 2 * ρ ≤ D := by rw [hDdef]; linarith
        nlinarith
      have hSn : -2 * m ≤ S := by nlinarith [neg_abs_le m, abs_of_nonpos h0]
      -- 8 m² (S+2m) (S-2m) = 8 m² ρ² ≤ 4 S ρ² (S - 2m)
      have h1 : 8 * m ^ 2 ≤ 4 * S * (S - 2 * m) := by nlinarith
      have h2 : 8 * m ^ 2 * (S + 2 * m) * (S - 2 * m) ≤ S * D ^ 2 * (S - 2 * m) := by
        rw [mul_assoc (8 * m ^ 2), hprod]
        nlinarith [mul_le_mul_of_nonneg_left hD2 hS.le, mul_le_mul_of_nonneg_left h1 (sq_nonneg ρ),
          mul_nonneg hS.le hSm']
      rcases eq_or_lt_of_le hSm' with h3 | h3
      · -- S = 2m with m ≤ 0 forces S = 0
        nlinarith
      · exact le_of_mul_le_mul_right h2 h3
  have hD2 : 0 < D ^ 2 := by positivity
  have e : -(2 * ρ * (2 + 4 * m / S)) / D ^ 2 + 2 * ρ * (4 * m * (S + 2 * m) / S / D ^ 2) ^ 2
      = 4 * ρ * (S + 2 * m) / (S ^ 2 * (D ^ 2) ^ 2) * (8 * m ^ 2 * (S + 2 * m) - S * D ^ 2) := by
    field_simp; ring
  rw [e]
  apply mul_nonpos_of_nonneg_of_nonpos
  · positivity
  · linarith



/-! ### R2: the lens functions `q±, ρ±, h±` and their achronality -/

lemma E_mono : Monotone expNegInvGlue := by
  intro x y hxy
  rcases le_or_gt y 0 with hy | hy
  · rw [expNegInvGlue.zero_of_nonpos hy, expNegInvGlue.zero_of_nonpos (hxy.trans hy)]
  rcases le_or_gt x 0 with hx | hx
  · rw [expNegInvGlue.zero_of_nonpos hx]; exact expNegInvGlue.nonneg _
  unfold expNegInvGlue
  rw [if_neg (not_le.mpr hx), if_neg (not_le.mpr hy)]
  exact Real.exp_le_exp.mpr (neg_le_neg (inv_anti₀ hx hxy))

lemma E_diff : Differentiable ℝ expNegInvGlue :=
  (expNegInvGlue.contDiff : ContDiff ℝ ∞ expNegInvGlue).differentiable (by simp)

lemma dE_nonneg (v : ℝ) : 0 ≤ deriv expNegInvGlue v := E_mono.deriv_nonneg

lemma dE_nonpos_arg {v : ℝ} (hv : v ≤ 0) : deriv expNegInvGlue v = 0 := by
  apply IsLocalMin.deriv_eq_zero
  filter_upwards with y
  rw [expNegInvGlue.zero_of_nonpos hv]; exact expNegInvGlue.nonneg _

lemma dE_pos_arg {v : ℝ} (hv : 0 < v) :
    deriv expNegInvGlue v = Real.exp (-v⁻¹) * v⁻¹ ^ 2 := by
  have hev : (fun y => Real.exp (-y⁻¹)) =ᶠ[nhds v] expNegInvGlue := by
    filter_upwards [lt_mem_nhds hv] with y hy
    unfold expNegInvGlue; rw [if_neg (not_le.mpr hy)]
  have hd : HasDerivAt (fun y => Real.exp (-y⁻¹)) (Real.exp (-v⁻¹) * v⁻¹ ^ 2) v := by
    have := ((hasDerivAt_inv hv.ne').neg).exp
    convert this using 1 <;> simp [inv_pow]
  exact (hd.congr_of_eventuallyEq hev.symm).deriv

lemma E_eq_pos {v : ℝ} (hv : 0 < v) : expNegInvGlue v = Real.exp (-v⁻¹) := by
  unfold expNegInvGlue; rw [if_neg (not_le.mpr hv)]

/-- Key derivative bound `(E'(v) (1 - v) / 6)² ≤ 4 E(v) / 6` for `v ≤ 1`. -/
lemma dE_sq_le (v : ℝ) (hv1 : v ≤ 1) :
    (deriv expNegInvGlue v * (1 - v) / 6) ^ 2 ≤ 4 * (expNegInvGlue v / 6) := by
  rcases le_or_gt v 0 with hv | hv
  · rw [dE_nonpos_arg hv]; simp; exact div_nonneg (expNegInvGlue.nonneg _) (by norm_num)
  · rw [dE_pos_arg hv, E_eq_pos hv]; exact rho_x_sq_le v hv hv1

/-- `q₊(s) = ½ ψ(2s + 3)`: `0` for `s ≤ -3/2`, `½` for `s ≥ -1`, non-decreasing. -/
def qp (s : ℝ) : ℝ := Real.smoothTransition (2 * s + 3) / 2

/-- `q₋(s) = q₊(-s)`. -/
def qm (s : ℝ) : ℝ := qp (-s)

lemma qp_contDiff : ContDiff ℝ ∞ qp := by
  unfold qp
  exact (Real.smoothTransition.contDiff.comp (by fun_prop)).div_const _

lemma qp_nonneg (s : ℝ) : 0 ≤ qp s := by
  unfold qp; have := Real.smoothTransition.nonneg (2 * s + 3); linarith

lemma qp_le_half (s : ℝ) : qp s ≤ 1 / 2 := by
  unfold qp; have := Real.smoothTransition.le_one (2 * s + 3); linarith

lemma qp_mono : Monotone qp := by
  intro a b h; unfold qp
  have := Real.smoothTransition.monotone (show 2 * a + 3 ≤ 2 * b + 3 by linarith)
  linarith

lemma qp_zero {s : ℝ} (hs : s ≤ -3 / 2) : qp s = 0 := by
  unfold qp; rw [Real.smoothTransition.zero_of_nonpos (by linarith)]; simp

lemma qp_half {s : ℝ} (hs : -1 ≤ s) : qp s = 1 / 2 := by
  unfold qp; rw [Real.smoothTransition.one_of_one_le (by linarith)]

lemma dqp_nonneg (s : ℝ) : 0 ≤ deriv qp s := qp_mono.deriv_nonneg

lemma dqp_zero {s : ℝ} (hs : s < -3 / 2) : deriv qp s = 0 := by
  have hev : (fun _ => (0 : ℝ)) =ᶠ[nhds s] qp := by
    filter_upwards [gt_mem_nhds hs] with y hy; exact (qp_zero hy.le).symm
  exact ((hasDerivAt_const s (0 : ℝ)).congr_of_eventuallyEq hev.symm).deriv

/-- `ρ[k](x) = E(1 - k e^x) / 6`. -/
def rhoF (k x : ℝ) : ℝ := expNegInvGlue (1 - k * Real.exp x) / 6

lemma rhoF_nonneg (k x : ℝ) : 0 ≤ rhoF k x := by
  unfold rhoF; have := expNegInvGlue.nonneg (1 - k * Real.exp x); linarith

lemma rhoF_pos_iff (k x : ℝ) : 0 < rhoF k x ↔ k * Real.exp x < 1 := by
  unfold rhoF
  constructor
  · intro h
    by_contra hc
    rw [expNegInvGlue.zero_of_nonpos (by linarith)] at h; simp at h
  · intro h; have := expNegInvGlue.pos_of_pos (show 0 < 1 - k * Real.exp x by linarith)
    linarith

/-- `ρ₊(s,x) = ρ[q₊ s](x)`, `ρ₋(s,x) = ρ[q₋ s](x)`. -/
def rp (s x : ℝ) : ℝ := rhoF (qp s) x
def rm (s x : ℝ) : ℝ := rhoF (qm s) x

lemma hasDerivAt_rp_x (s x : ℝ) :
    HasDerivAt (fun x' => rp s x')
      (deriv expNegInvGlue (1 - qp s * Real.exp x) * (-(qp s * Real.exp x)) / 6) x := by
  unfold rp rhoF
  have hin : HasDerivAt (fun x' => 1 - qp s * Real.exp x') (-(qp s * Real.exp x)) x := by
    simpa using ((Real.hasDerivAt_exp x).const_mul (qp s)).const_sub 1
  exact ((E_diff _).hasDerivAt.comp x hin).div_const 6

lemma hasDerivAt_rp_s (s x : ℝ) :
    HasDerivAt (fun s' => rp s' x)
      (deriv expNegInvGlue (1 - qp s * Real.exp x) * (-(deriv qp s * Real.exp x)) / 6) s := by
  unfold rp rhoF
  have hq : HasDerivAt qp (deriv qp s) s :=
    (qp_contDiff.differentiable (by simp) s).hasDerivAt
  have hin : HasDerivAt (fun s' => 1 - qp s' * Real.exp x) (-(deriv qp s * Real.exp x)) s := by
    simpa using (hq.mul_const (Real.exp x)).const_sub 1
  exact ((E_diff _).hasDerivAt.comp s hin).div_const 6

lemma hasDerivAt_rm_x (s x : ℝ) :
    HasDerivAt (fun x' => rm s x')
      (deriv expNegInvGlue (1 - qm s * Real.exp x) * (-(qm s * Real.exp x)) / 6) x := by
  unfold rm rhoF
  have hin : HasDerivAt (fun x' => 1 - qm s * Real.exp x') (-(qm s * Real.exp x)) x := by
    simpa using ((Real.hasDerivAt_exp x).const_mul (qm s)).const_sub 1
  exact ((E_diff _).hasDerivAt.comp x hin).div_const 6

lemma hasDerivAt_qm (s : ℝ) : HasDerivAt qm (-deriv qp (-s)) s := by
  have hq : HasDerivAt qp (deriv qp (-s)) (-s) :=
    (qp_contDiff.differentiable (by simp) _).hasDerivAt
  have := hq.comp s (hasDerivAt_neg s)
  unfold qm; convert this using 1 <;> first | rfl | ring

lemma hasDerivAt_rm_s (s x : ℝ) :
    HasDerivAt (fun s' => rm s' x)
      (deriv expNegInvGlue (1 - qm s * Real.exp x) * (deriv qp (-s) * Real.exp x) / 6) s := by
  unfold rm rhoF
  have hin : HasDerivAt (fun s' => 1 - qm s' * Real.exp x) (deriv qp (-s) * Real.exp x) s := by
    have := ((hasDerivAt_qm s).mul_const (Real.exp x)).const_sub 1
    convert this using 1; ring
  exact ((E_diff _).hasDerivAt.comp s hin).div_const 6

/-- `(∂ₓρ)² ≤ 4ρ` for `0 ≤ k`. -/
lemma rho_x_bound {k x : ℝ} (hk : 0 ≤ k) :
    (deriv expNegInvGlue (1 - k * Real.exp x) * (-(k * Real.exp x)) / 6) ^ 2 ≤ 4 * rhoF k x := by
  have h := dE_sq_le (1 - k * Real.exp x) (by have := Real.exp_pos x; nlinarith)
  unfold rhoF
  calc _ = (deriv expNegInvGlue (1 - k * Real.exp x) * (1 - (1 - k * Real.exp x)) / 6) ^ 2 := by ring
    _ ≤ _ := h

/-! The lens boundaries `h₊(s,x) = H(s, ρ₊)`, `h₋(s,x) = -H(-s, ρ₋)`. -/
def hp (s x : ℝ) : ℝ := Hcap s (rp s x)
def hm (s x : ℝ) : ℝ := -Hcap (-s) (rm s x)

/-- Where `H` is evaluated along `h₊`: `ρ₊ > 0` or `s > -2`. -/
lemma hp_ne (s x : ℝ) : 0 < rp s x ∨ -2 < s := by
  rcases lt_or_ge (-2) s with h | h
  · exact Or.inr h
  · left; unfold rp; rw [rhoF_pos_iff, qp_zero (by linarith)]; simp

lemma hm_ne (s x : ℝ) : 0 < rm s x ∨ -2 < -s := by
  rcases lt_or_ge (-2) (-s) with h | h
  · exact Or.inr h
  · left; unfold rm qm; rw [rhoF_pos_iff, qp_zero (by linarith)]; simp

lemma HcapR_alt {σ ρ : ℝ} (hne : 0 < ρ ∨ -2 < σ) :
    HcapR σ ρ = (2 * Dn σ ρ - 2 * ρ * (2 + 2 * ρ / (2 * Sq σ ρ))) / Dn σ ρ ^ 2 := by
  unfold HcapR
  rw [← numR (σ + 2) ρ (Sq σ ρ) (Hcap_S_pos hne) (Real.sq_sqrt (by positivity))]
  rfl

/-- Chain rule for `Hcap` along a curve `(σ(t), ρ(t))`. -/
lemma Hcap_comp {σ ρ : ℝ → ℝ} {t σ' ρ' : ℝ} (hσ : HasDerivAt σ σ' t) (hρ : HasDerivAt ρ ρ' t)
    (h0 : 0 ≤ ρ t) (hne : 0 < ρ t ∨ -2 < σ t) :
    HasDerivAt (fun t' => Hcap (σ t') (ρ t')) (HcapS (σ t) (ρ t) * σ' + HcapR (σ t) (ρ t) * ρ') t := by
  -- `Hcap` is differentiable as a function of two variables near `(σ t, ρ t)`
  have hS := Hcap_S_pos hne
  have hD := Hcap_den_pos h0 hne
  have hsq : HasDerivAt (fun t' => 4 * (σ t' + 2) ^ 2 + ρ t' ^ 2)
      (4 * (2 * (σ t + 2) * σ') + 2 * ρ t * ρ') t := by
    have := (((hσ.add_const 2).pow 2).const_mul 4).add (hρ.pow 2)
    convert this using 1; simp
  have hs := hsq.sqrt (by intro h; rw [h, Real.sqrt_zero] at hS; exact lt_irrefl _ hS)
  have hden := (((hρ.const_mul 2).add ((hσ.add_const 2).const_mul 2))).add hs
  have := (hρ.const_mul 2).div hden (by simpa using hD.ne')
  refine HasDerivAt.congr_deriv this ?_
  rw [HcapR_alt hne]
  unfold HcapS Dn Sq
  simp only [Pi.add_apply]
  ring


/-! ### R3. Derivatives along curves and geometry of the lens. -/

def rsP (s x : ℝ) := deriv expNegInvGlue (1 - qp s * exp x) * (-(deriv qp s * exp x)) / 6
def rxP (s x : ℝ) := deriv expNegInvGlue (1 - qp s * exp x) * (-(qp s * exp x)) / 6
def hsP (s x : ℝ) := HcapS s (rp s x) + HcapR s (rp s x) * rsP s x
def hxP (s x : ℝ) := HcapR s (rp s x) * rxP s x

theorem deriv_hp {s x : ℝ → ℝ} {a b t : ℝ} (h : HasDerivAt s a t) (k : HasDerivAt x b t) :
    HasDerivAt (fun r => hp (s r) (x r)) (hsP (s t) (x t) * a + hxP (s t) (x t) * b) t := by
  have hq := (qp_contDiff.differentiable (by simp) (s t)).hasDerivAt.comp t h
  have hr : HasDerivAt (fun r => rp (s r) (x r)) (rsP (s t) (x t) * a + rxP (s t) (x t) * b) t := by
    have d := ((hq.mul k.exp).const_sub 1)
    refine HasDerivAt.congr_deriv (((E_diff _).hasDerivAt.comp t d).div_const 6) ?_
    simp only [rsP, rxP, Function.comp_apply, Pi.mul_apply]; ring
  refine (Hcap_comp h hr (rhoF_nonneg _ _) (hp_ne _ _)).congr_deriv ?_
  unfold hsP hxP; ring

theorem deriv_hm {s x : ℝ → ℝ} {a b t : ℝ} (h : HasDerivAt s a t) (k : HasDerivAt x b t) :
    HasDerivAt (fun r => hm (s r) (x r)) (hsP (-s t) (x t) * a - hxP (-s t) (x t) * b) t := by
  refine (deriv_hp h.neg k).neg.congr_deriv ?_
  simp only [Pi.neg_apply]; ring

lemma hp_ach (s x : ℝ) : 2 * hsP s x + hxP s x ^ 2 ≤ 0 := by
  have hr : HcapR s (rp s x) * rsP s x ≤ 0 := by
    rcases le_or_gt (-2) s with h|h
    · apply mul_nonpos_of_nonneg_of_nonpos (HcapR_nonneg h (hp_ne _ _))
      unfold rsP
      exact div_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos (dE_nonneg _)
        (neg_nonpos.mpr (mul_nonneg (dqp_nonneg _) (exp_pos _).le))) (by norm_num)
    · simp [rsP, dqp_zero (show s < -3 / 2 by linarith)]
  have ht : rxP s x ^ 2 ≤ 4 * rp s x := rho_x_bound (qp_nonneg _)
  unfold hsP hxP
  rw [mul_pow]
  linarith only [hr, Hcap_ach (show 0 ≤ rp s x from rhoF_nonneg _ _) (hp_ne s x),
    mul_le_mul_of_nonneg_left ht (sq_nonneg (HcapR s (rp s x)))]

lemma smooth_hp {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {s x : E → ℝ}
    (h : ContDiff ℝ ∞ s) (k : ContDiff ℝ ∞ x) : ContDiff ℝ ∞ (fun r => hp (s r) (x r)) := by
  have hr : ContDiff ℝ ∞ (fun r => rp (s r) (x r)) := by
    have hv : ContDiff ℝ ∞ (fun r => 1 - qp (s r) * exp (x r)) :=
      contDiff_const.sub ((qp_contDiff.comp h).mul k.exp)
    exact (expNegInvGlue.contDiff.comp hv).div_const _
  have hq : ContDiff ℝ ∞ (fun r => 4 * (s r + 2) ^ 2 + rp (s r) (x r) ^ 2) :=
    (contDiff_const.mul ((h.add contDiff_const).pow 2)).add (hr.pow 2)
  have hz := hq.sqrt (fun r => (Real.sqrt_pos.mp (Hcap_S_pos (hp_ne (s r) (x r)))).ne')
  exact (contDiff_const.mul hr).div (((contDiff_const.mul hr).add
    (contDiff_const.mul (h.add contDiff_const))).add hz)
    (fun r => (Hcap_den_pos (rhoF_nonneg _ _) (hp_ne _ _)).ne')

lemma smooth_hm {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {s x : E → ℝ}
    (h : ContDiff ℝ ∞ s) (k : ContDiff ℝ ∞ x) : ContDiff ℝ ∞ (fun r => hm (s r) (x r)) :=
  (smooth_hp h.neg k).neg

lemma hp_nonneg (s x : ℝ) : 0 ≤ hp s x :=
  div_nonneg (mul_nonneg (by norm_num) (rhoF_nonneg _ _)) (Hcap_den_pos (rhoF_nonneg _ _) (hp_ne _ _)).le

lemma hp_le (s x : ℝ) : hp s x ≤ 1 := by
  apply (div_le_iff₀ (Hcap_den_pos (show 0 ≤ rp s x from rhoF_nonneg _ _) (hp_ne s x))).mpr
  linarith only [sqrt_ge_two_abs (s + 2) (rp s x), neg_abs_le (s + 2)]

lemma hp_pos_iff (s x : ℝ) : 0 < hp s x ↔ qp s * exp x < 1 := by
  unfold hp Hcap
  rw [lt_div_iff₀ (Hcap_den_pos (show 0 ≤ rp s x from rhoF_nonneg _ _) (hp_ne s x)), zero_mul, ← rhoF_pos_iff]
  unfold rp; constructor <;> intro h <;> linarith

def cutQ (s : ℝ) := 2 * qp s * qp (-s)
lemma cutQ_nonneg (s : ℝ) : 0 ≤ cutQ s :=
  mul_nonneg (mul_nonneg (by norm_num) (qp_nonneg _)) (qp_nonneg _)

theorem gap_pos (s x : ℝ) : hm s x < hp s x ↔ cutQ s * exp x < 1 := by
  change -hp (-s) x < hp s x ↔ _
  have h₁ := hp_nonneg s x
  have h₂ := hp_nonneg (-s) x
  have e : -hp (-s) x < hp s x ↔ 0 < hp s x ∨ 0 < hp (-s) x := by constructor <;> grind
  rw [e, hp_pos_iff, hp_pos_iff, cutQ]
  rcases le_total 0 s with hs|hs
  · rw [qp_half (show -1 ≤ s by linarith), show 2 * (1 / 2 : ℝ) = 1 by norm_num, one_mul]
    exact or_iff_right_of_imp (fun h => (mul_le_mul_of_nonneg_right (qp_le_half _) (exp_pos x).le).trans_lt h)
  · rw [qp_half (show -1 ≤ -s by linarith), show 2 * qp s * (1 / 2) = qp s by ring]
    exact or_iff_left_of_imp (fun h => (mul_le_mul_of_nonneg_right (qp_le_half _) (exp_pos x).le).trans_lt h)

lemma hp_axis (s : ℝ) : 0 < hp s 0 := by
  rw [hp_pos_iff, exp_zero, mul_one]; linarith [qp_le_half s]

lemma cutQ_half {s : ℝ} (h : s ^ 2 < 1) : cutQ s = 1 / 2 := by
  rw [cutQ, qp_half (show -1 ≤ s by nlinarith), qp_half (show -1 ≤ -s by nlinarith)]; norm_num


/-! ## G1. Absolutely continuous curves: monotonicity, clocks, composition with smooth maps -/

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


/-- Componentwise absolute continuity gives absolute continuity of the curve in `ℝ⁴`. -/
lemma ac_pi {c : ℝ → Pt} {a b : ℝ}
    (h : ∀ i : Fin 4, AbsolutelyContinuousOnInterval (fun s => c s i) a b) :
    AbsolutelyContinuousOnInterval c a b := by
  rw [absolutelyContinuousOnInterval_iff]
  intro ε hε
  have h' := fun i => (absolutelyContinuousOnInterval_iff _ a b).1 (h i) (ε / 4) (by positivity)
  choose δ hδ hδ' using h'
  refine ⟨min (min (δ 0) (δ 1)) (min (δ 2) (δ 3)), by simp [hδ], fun E hE hs => ?_⟩
  have key : ∀ x y : Pt, dist x y ≤ ∑ i, dist (x i) (y i) := by
    intro x y
    rw [dist_pi_le_iff (Finset.sum_nonneg fun i _ => dist_nonneg)]
    intro i; exact Finset.single_le_sum (fun j _ => dist_nonneg) (Finset.mem_univ i)
  have hi : ∀ i : Fin 4, ∑ k ∈ Finset.range E.1, dist (c (E.2 k).1 i) (c (E.2 k).2 i) < ε / 4 := by
    intro i
    refine hδ' i E hE (lt_of_lt_of_le hs ?_)
    fin_cases i <;> simp
  calc ∑ k ∈ Finset.range E.1, dist (c (E.2 k).1) (c (E.2 k).2)
      ≤ ∑ k ∈ Finset.range E.1, ∑ i, dist (c (E.2 k).1 i) (c (E.2 k).2 i) :=
        Finset.sum_le_sum fun k _ => key _ _
    _ = ∑ i, ∑ k ∈ Finset.range E.1, dist (c (E.2 k).1 i) (c (E.2 k).2 i) := Finset.sum_comm
    _ < ε := by
      simp only [Fin.sum_univ_four]; linarith [hi 0, hi 1, hi 2, hi 3]

/-- A smooth function of a componentwise absolutely continuous curve is absolutely continuous. -/
lemma ac_comp {F : Pt → ℝ} (hF : ContDiff ℝ ∞ F) {c : ℝ → Pt} {a b : ℝ}
    (h : ∀ i : Fin 4, AbsolutelyContinuousOnInterval (fun s => c s i) a b) :
    AbsolutelyContinuousOnInterval (fun s => F (c s)) a b := by
  have hc := ac_pi h
  obtain ⟨R, hR⟩ :=
    (isCompact_uIcc.image_of_continuousOn hc.continuousOn).isBounded.subset_closedBall (0 : Pt)
  obtain ⟨K, hK⟩ := (hF.contDiffOn (s := Metric.closedBall (0 : Pt) R)).exists_lipschitzOnWith
    (by simp) (convex_closedBall 0 R) (isCompact_closedBall 0 R)
  exact hK.comp_absolutelyContinuousOnInterval (fun s hs => hR (Set.mem_image_of_mem _ hs)) hc

/-- Directional derivative `v^i ∂_i F`. -/
def dd (F : Pt → ℝ) (y v : Pt) : ℝ := ∑ i, pd i F y * v i

/-- Chain rule along a curve with differentiable components. -/
lemma hasDerivAt_comp_curve {F : Pt → ℝ} (hF : ContDiff ℝ ∞ F) {c : ℝ → Pt} {t : ℝ}
    (hd : ∀ i : Fin 4, DifferentiableAt ℝ (fun s => c s i) t) :
    HasDerivAt (fun s => F (c s)) (dd F (c t) (vel c t)) t := by
  have hc : HasDerivAt c (vel c t) t := hasDerivAt_pi.2 fun i => (hd i).hasDerivAt
  have := (cd_diff hF (c t)).hasFDerivAt.comp_hasDerivAt t hc
  rw [fderiv_apply_eq_sum (cd_diff hF (c t))] at this
  unfold dd
  refine HasDerivAt.congr_deriv this ?_
  exact Finset.sum_congr rfl fun i _ => mul_comm (vel c t i) (pd i F (c t))

/-- The straight line through `y` with velocity `v`. -/
def lineC (y v : Pt) (τ : ℝ) : Pt := fun i => y i + τ * v i

@[simp] lemma lineC_zero (y v : Pt) : lineC y v 0 = y := by funext i; simp [lineC]

lemma line_has (y v : Pt) (i : Fin 4) (t : ℝ) : HasDerivAt (fun τ => lineC y v τ i) (v i) t := by
  simpa [lineC] using ((hasDerivAt_id t).mul_const (v i)).const_add (y i)

lemma vel_line (y v : Pt) (t : ℝ) : vel (lineC y v) t = v :=
  funext fun i => (line_has y v i t).deriv

/-- Directional derivatives are computed along straight lines. -/
lemma dd_eq_of_line {F : Pt → ℝ} (hF : ContDiff ℝ ∞ F) (y v : Pt) {d : ℝ}
    (h : HasDerivAt (fun τ => F (lineC y v τ)) d 0) : dd F y v = d := by
  have h1 := hasDerivAt_comp_curve hF (c := lineC y v) (t := 0)
    (fun i => (line_has y v i 0).differentiableAt)
  rw [lineC_zero, vel_line] at h1
  exact h1.unique h

lemma line_dd {F : Pt → ℝ} (hF : ContDiff ℝ ∞ F) (y v : Pt) :
    HasDerivAt (fun τ => F (lineC y v τ)) (dd F y v) 0 := by
  have h1 := hasDerivAt_comp_curve hF (c := lineC y v) (t := 0)
    (fun i => (line_has y v i 0).differentiableAt)
  rwa [lineC_zero, vel_line] at h1

lemma jac_mulVec (φ : Pt → Pt) (y v : Pt) (a : Fin 4) :
    (jac φ y).mulVec v a = dd (fun z => φ z a) y v := by
  simp [Matrix.mulVec, dotProduct, jac, dd]


/-! ### R4. The chart `φW : ℝ⁴ → lens region` and its inverse -/

/-- Logistic function. -/
def sgm (t : ℝ) : ℝ := 1 / (1 + exp (-t))

lemma sgm_pos (t : ℝ) : 0 < sgm t := by unfold sgm; positivity

lemma sgm_lt_one (t : ℝ) : sgm t < 1 := by
  unfold sgm; rw [div_lt_one (by positivity)]; linarith [exp_pos (-t)]

lemma sgm_contDiff : ContDiff ℝ ∞ sgm := by
  unfold sgm
  exact contDiff_const.div (contDiff_const.add (contDiff_exp.comp contDiff_neg))
    (fun t => by positivity)

lemma sgm_logit (t : ℝ) : log (sgm t) - log (1 - sgm t) = t := by
  have h1 : 1 - sgm t = exp (-t) * sgm t := by
    unfold sgm; field_simp; ring
  rw [h1, log_mul (exp_pos _).ne' (sgm_pos t).ne', log_exp]; ring

lemma cutQ_contDiff : ContDiff ℝ ∞ cutQ := by
  unfold cutQ; exact (contDiff_const.mul qp_contDiff).mul (qp_contDiff.comp contDiff_neg)

lemma cutQ_le (s : ℝ) : cutQ s ≤ 1 / 2 := by
  unfold cutQ; nlinarith [qp_nonneg s, qp_le_half s, qp_nonneg (-s), qp_le_half (-s)]

lemma cd_coord (i : Fin 4) : ContDiff ℝ ∞ (fun z : Pt => z i) := by fun_prop

/-- Transverse coordinate `x = ξ - ln(1 + q̂(a) e^ξ)`. -/
def Xc (z : Pt) : ℝ := z 2 - log (1 + cutQ (z 1) * exp (z 2))
/-- Width of the lens. -/
def Gapc (z : Pt) : ℝ := hp (z 1) (Xc z) - hm (z 1) (Xc z)
/-- Null coordinate `u = h₋ + gap · logistic(y⁰ - a)`. -/
def Uc (z : Pt) : ℝ := hm (z 1) (Xc z) + Gapc z * sgm (z 0 - z 1)
/-- The chart map (values in Minkowski Cartesian coordinates `(t, z, x, y)`). -/
def φW (z : Pt) : Pt := ![z 1 / 2 + Uc z, z 1 / 2 - Uc z, Xc z, z 3]

lemma Xc_den_pos (z : Pt) : 0 < 1 + cutQ (z 1) * exp (z 2) :=
  add_pos_of_pos_of_nonneg one_pos (mul_nonneg (cutQ_nonneg _) (exp_pos _).le)

lemma Xc_contDiff : ContDiff ℝ ∞ Xc :=
  (cd_coord 2).sub (ContDiff.log (contDiff_const.add
    ((cutQ_contDiff.comp (cd_coord 1)).mul (contDiff_exp.comp (cd_coord 2))))
    (fun z => (Xc_den_pos z).ne'))

lemma Gapc_contDiff : ContDiff ℝ ∞ Gapc :=
  (smooth_hp (cd_coord 1) Xc_contDiff).sub (smooth_hm (cd_coord 1) Xc_contDiff)

lemma Uc_contDiff : ContDiff ℝ ∞ Uc :=
  (smooth_hm (cd_coord 1) Xc_contDiff).add
    (Gapc_contDiff.mul (sgm_contDiff.comp ((cd_coord 0).sub (cd_coord 1))))

lemma φW_comp (a : Fin 4) : ContDiff ℝ ∞ (fun z => φW z a) := by
  fin_cases a
  · exact ((cd_coord 1).div_const 2).add Uc_contDiff
  · exact ((cd_coord 1).div_const 2).sub Uc_contDiff
  · exact Xc_contDiff
  · exact cd_coord 3

lemma φW_contDiff : ContDiff ℝ ∞ φW := contDiff_pi.2 φW_comp

lemma φW_s (z : Pt) : φW z 0 + φW z 1 = z 1 := by
  show (z 1 / 2 + Uc z) + (z 1 / 2 - Uc z) = z 1; ring

lemma φW_u (z : Pt) : (φW z 0 - φW z 1) / 2 = Uc z := by
  show ((z 1 / 2 + Uc z) - (z 1 / 2 - Uc z)) / 2 = Uc z; ring

lemma φW_x (z : Pt) : φW z 2 = Xc z := rfl
lemma φW_y (z : Pt) : φW z 3 = z 3 := rfl

lemma exp_Xc (z : Pt) : exp (Xc z) = exp (z 2) / (1 + cutQ (z 1) * exp (z 2)) := by
  unfold Xc; rw [exp_sub, exp_log (Xc_den_pos z)]

lemma one_sub_Xc (z : Pt) :
    1 - cutQ (z 1) * exp (Xc z) = (1 + cutQ (z 1) * exp (z 2))⁻¹ := by
  rw [exp_Xc]; have := Xc_den_pos z; field_simp; ring

lemma Xc_inv (z : Pt) : Xc z - log (1 - cutQ (z 1) * exp (Xc z)) = z 2 := by
  rw [one_sub_Xc, log_inv]; unfold Xc; ring

lemma Gapc_pos (z : Pt) : 0 < Gapc z := by
  refine sub_pos.2 ((gap_pos _ _).2 ?_)
  have := one_sub_Xc z
  have h2 : 0 < (1 + cutQ (z 1) * exp (z 2))⁻¹ := inv_pos.2 (Xc_den_pos z)
  linarith

lemma Uc_sub (z : Pt) : Uc z - hm (z 1) (Xc z) = Gapc z * sgm (z 0 - z 1) := by
  unfold Uc; ring

lemma sub_Uc (z : Pt) : hp (z 1) (Xc z) - Uc z = Gapc z * (1 - sgm (z 0 - z 1)) := by
  unfold Uc Gapc; ring

lemma Uc_gt (z : Pt) : hm (z 1) (Xc z) < Uc z := by
  have := mul_pos (Gapc_pos z) (sgm_pos (z 0 - z 1)); linarith [Uc_sub z]

lemma Uc_lt (z : Pt) : Uc z < hp (z 1) (Xc z) := by
  have := mul_pos (Gapc_pos z) (sub_pos.2 (sgm_lt_one (z 0 - z 1))); linarith [sub_Uc z]

lemma Uc_logit (z : Pt) :
    log (Uc z - hm (z 1) (Xc z)) - log (hp (z 1) (Xc z) - Uc z) = z 0 - z 1 := by
  rw [Uc_sub, sub_Uc, log_mul (Gapc_pos z).ne' (sgm_pos _).ne',
    log_mul (Gapc_pos z).ne' (sub_pos.2 (sgm_lt_one _)).ne']
  linarith [sgm_logit (z 0 - z 1)]

/-- Components of the inverse chart on the Minkowski side. -/
def Ψ0 (p : Pt) : ℝ :=
  (p 0 + p 1) + log ((p 0 - p 1) / 2 - hm (p 0 + p 1) (p 2))
    - log (hp (p 0 + p 1) (p 2) - (p 0 - p 1) / 2)
def Ψ2 (p : Pt) : ℝ := p 2 - log (1 - cutQ (p 0 + p 1) * exp (p 2))
def ΨW (p : Pt) : Pt := ![Ψ0 p, p 0 + p 1, Ψ2 p, p 3]

lemma Ψ0_φW (z : Pt) : Ψ0 (φW z) = z 0 := by
  unfold Ψ0; rw [φW_s, φW_u, φW_x]; linarith [Uc_logit z]

lemma Ψ2_φW (z : Pt) : Ψ2 (φW z) = z 2 := by
  unfold Ψ2; rw [φW_s, φW_x]; exact Xc_inv z

lemma ΨW_φW (z : Pt) : ΨW (φW z) = z := by
  funext i
  fin_cases i
  · exact Ψ0_φW z
  · exact φW_s z
  · exact Ψ2_φW z
  · rfl

/-- Derivative of `Ψ0` along a curve in the lens region. -/
lemma Ψ0_deriv {m : ℝ → Pt} {t : ℝ} {V : Pt} {s u x : ℝ}
    (hV : ∀ i, HasDerivAt (fun r => m r i) (V i) t)
    (hs : m t 0 + m t 1 = s) (hu : (m t 0 - m t 1) / 2 = u) (hx : m t 2 = x)
    (h1 : hm s x < u) (h2 : u < hp s x) :
    HasDerivAt (fun r => Ψ0 (m r))
      ((V 0 + V 1) + ((V 0 - V 1) / 2 - (hsP (-s) x * (V 0 + V 1) - hxP (-s) x * V 2)) * (u - hm s x)⁻¹
        - ((hsP s x * (V 0 + V 1) + hxP s x * V 2) - (V 0 - V 1) / 2) * (hp s x - u)⁻¹) t := by
  subst hs hu hx
  have ds : HasDerivAt (fun r => m r 0 + m r 1) (V 0 + V 1) t := (hV 0).add (hV 1)
  have du : HasDerivAt (fun r => (m r 0 - m r 1) / 2) ((V 0 - V 1) / 2) t :=
    ((hV 0).sub (hV 1)).div_const 2
  have dm := deriv_hm ds (hV 2)
  have dp := deriv_hp ds (hV 2)
  have e1 := (du.sub dm).log (sub_pos.2 h1).ne'
  have e2 := (dp.sub du).log (sub_pos.2 h2).ne'
  have := (ds.add e1).sub e2
  unfold Ψ0
  refine this.congr_deriv ?_
  simp only [Pi.sub_apply, Pi.add_apply]
  ring

lemma pd_coord' (j a : Fin 4) (y : Pt) : pd j (fun z : Pt => z a) y = if a = j then 1 else 0 :=
  (hasDerivAt_upd y j a).deriv

lemma Ψ_diff (z : Pt) (a : Fin 4) : DifferentiableAt ℝ (fun p => ΨW p a) (φW z) := by
  have hsP' : ContDiff ℝ ∞ (fun p : Pt => p 0 + p 1) := (cd_coord 0).add (cd_coord 1)
  have huP : ContDiff ℝ ∞ (fun p : Pt => (p 0 - p 1) / 2) := ((cd_coord 0).sub (cd_coord 1)).div_const 2
  fin_cases a
  · show DifferentiableAt ℝ Ψ0 (φW z)
    unfold Ψ0
    refine ((cd_diff hsP' _).add (DifferentiableAt.log ((cd_diff huP _).sub
      (cd_diff (smooth_hm hsP' (cd_coord 2)) _)) ?_)).sub (DifferentiableAt.log
      ((cd_diff (smooth_hp hsP' (cd_coord 2)) _).sub (cd_diff huP _)) ?_)
    · change (φW z 0 - φW z 1) / 2 - hm (φW z 0 + φW z 1) (φW z 2) ≠ 0
      rw [φW_s, φW_u, φW_x]; exact (sub_pos.2 (Uc_gt z)).ne'
    · change hp (φW z 0 + φW z 1) (φW z 2) - (φW z 0 - φW z 1) / 2 ≠ 0
      rw [φW_s, φW_u, φW_x]; exact (sub_pos.2 (Uc_lt z)).ne'
  · exact cd_diff hsP' _
  · show DifferentiableAt ℝ Ψ2 (φW z)
    unfold Ψ2
    refine (cd_diff (cd_coord 2) _).sub (DifferentiableAt.log ((differentiableAt_const _).sub
      ((cd_diff (cutQ_contDiff.comp hsP') _).mul (cd_diff (contDiff_exp.comp (cd_coord 2)) _))) ?_)
    change 1 - cutQ (φW z 0 + φW z 1) * exp (φW z 2) ≠ 0
    rw [φW_s, φW_x, one_sub_Xc]; exact (inv_pos.2 (Xc_den_pos z)).ne'
  · exact cd_diff (cd_coord 3) _

/-- The Jacobian of the inverse chart, as a matrix field along the chart. -/
def Lmat (z : Pt) : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun a' a => pd a (fun p => ΨW p a') (φW z)

lemma Lmat_mul_jac (z : Pt) : Lmat z * jac φW z = 1 := by
  ext a' j
  simp only [Matrix.mul_apply, Lmat, jac, Matrix.of_apply]
  rw [← pd_comp (F := fun p => ΨW p a') (Ψ_diff z a') (φW_contDiff.differentiable (by simp) z) j]
  simp only [ΨW_φW]
  rw [pd_coord', Matrix.one_apply]

lemma jdet_φW (z : Pt) : IsUnit (jac φW z).det := Matrix.isUnit_det_of_left_inverse (Lmat_mul_jac z)

lemma jac_inv_φW (z : Pt) : (jac φW z)⁻¹ = Lmat z := Matrix.inv_eq_left_inv (Lmat_mul_jac z)

/-- `η⁻¹(dΨ0, dΨ0) < 0`: the level sets of the chart time are spacelike. -/
lemma time_alg (A B a b c d : ℝ) (hA : 0 < A) (hB : 0 < B) (ha : 2 * a + b ^ 2 ≤ 0)
    (hc : 2 * c + d ^ 2 ≤ 0) :
    -(1 + (1 / 2 - (a - 0)) * A - ((c + 0) - 1 / 2) * B) ^ 2
      + (1 + (-1 / 2 - (a - 0)) * A - ((c + 0) - -1 / 2) * B) ^ 2
      + ((0 - (0 - b)) * A - ((0 + d) - 0) * B) ^ 2 < 0 := by
  have h1 : 0 ≤ (A + B) * A * (-(2 * a + b ^ 2)) := mul_nonneg (by positivity) (by linarith)
  have h2 : 0 ≤ (A + B) * B * (-(2 * c + d ^ 2)) := mul_nonneg (by positivity) (by linarith)
  have h3 : 0 ≤ A * B * (b + d) ^ 2 := by positivity
  nlinarith

lemma pd_Ψ0 (p : Pt) (h1 : hm (p 0 + p 1) (p 2) < (p 0 - p 1) / 2)
    (h2 : (p 0 - p 1) / 2 < hp (p 0 + p 1) (p 2)) (a : Fin 4) :
    pd a Ψ0 p = (((if (0 : Fin 4) = a then (1 : ℝ) else 0) + (if (1 : Fin 4) = a then 1 else 0))
      + (((if (0 : Fin 4) = a then (1 : ℝ) else 0) - (if (1 : Fin 4) = a then 1 else 0)) / 2
        - (hsP (-(p 0 + p 1)) (p 2) * ((if (0 : Fin 4) = a then (1 : ℝ) else 0)
          + (if (1 : Fin 4) = a then 1 else 0))
          - hxP (-(p 0 + p 1)) (p 2) * (if (2 : Fin 4) = a then 1 else 0)))
        * ((p 0 - p 1) / 2 - hm (p 0 + p 1) (p 2))⁻¹
      - ((hsP (p 0 + p 1) (p 2) * ((if (0 : Fin 4) = a then (1 : ℝ) else 0)
          + (if (1 : Fin 4) = a then 1 else 0))
          + hxP (p 0 + p 1) (p 2) * (if (2 : Fin 4) = a then 1 else 0))
        - ((if (0 : Fin 4) = a then (1 : ℝ) else 0) - (if (1 : Fin 4) = a then 1 else 0)) / 2)
        * (hp (p 0 + p 1) (p 2) - (p 0 - p 1) / 2)⁻¹) := by
  have := Ψ0_deriv (m := fun r => Function.update p a r) (t := p a)
    (V := fun i => if i = a then 1 else 0) (s := p 0 + p 1) (u := (p 0 - p 1) / 2) (x := p 2)
    (fun i => hasDerivAt_upd p a i) (by simp) (by simp) (by simp) h1 h2
  exact this.deriv

lemma time_Ψ0 (p : Pt) (h1 : hm (p 0 + p 1) (p 2) < (p 0 - p 1) / 2)
    (h2 : (p 0 - p 1) / 2 < hp (p 0 + p 1) (p 2)) :
    ∑ a, ηd a * pd a Ψ0 p ^ 2 < 0 := by
  have := time_alg ((p 0 - p 1) / 2 - hm (p 0 + p 1) (p 2))⁻¹
    (hp (p 0 + p 1) (p 2) - (p 0 - p 1) / 2)⁻¹ (hsP (-(p 0 + p 1)) (p 2)) (hxP (-(p 0 + p 1)) (p 2))
    (hsP (p 0 + p 1) (p 2)) (hxP (p 0 + p 1) (p 2)) (inv_pos.2 (sub_pos.2 h1))
    (inv_pos.2 (sub_pos.2 h2)) (hp_ach _ _) (hp_ach _ _)
  refine lt_of_eq_of_lt ?_ this
  simp only [Fin.sum_univ_four, pd_Ψ0 p h1 h2, ηd]
  norm_num

/-! ### R5. The causal cone in chart coordinates -/

lemma cone_key (S U X hs hx : ℝ) (hS : 0 ≤ S) (hU : 0 ≤ U) (hX : X ^ 2 ≤ 2 * S * U)
    (hh : 2 * hs + hx ^ 2 ≤ 0) : 0 ≤ U - hs * S - hx * X := by
  rcases hS.eq_or_lt with h | h
  · subst h
    have : X = 0 := by nlinarith
    subst this; linarith
  · by_contra hneg
    push_neg at hneg
    nlinarith [sq_nonneg (X - hx * S), mul_nonneg (sq_nonneg S) (neg_nonneg.2 hh),
      mul_pos h (neg_pos.2 hneg)]

lemma cone_alg (V0 V1 V2 V3 A B a b c d : ℝ) (hN : -V0 ^ 2 + V1 ^ 2 + V2 ^ 2 + V3 ^ 2 ≤ 0)
    (hA : 0 < A) (hB : 0 < B) (ha : 2 * a + b ^ 2 ≤ 0) (hc : 2 * c + d ^ 2 ≤ 0)
    (hpos : 0 < (V0 + V1) + ((V0 - V1) / 2 - (a * (V0 + V1) - b * V2)) * A
      - ((c * (V0 + V1) + d * V2) - (V0 - V1) / 2) * B) :
    0 ≤ V0 + V1 ∧ 0 ≤ V0 - V1 ∧ 0 ≤ (V0 - V1) / 2 - (a * (V0 + V1) - b * V2) ∧
      0 ≤ (V0 - V1) / 2 - (c * (V0 + V1) + d * V2) ∧ |V2| ≤ V0 ∧ |V3| ≤ V0 ∧
      (-V0 ^ 2 + V1 ^ 2 + V2 ^ 2 + V3 ^ 2 < 0 → 0 < V0 - V1) := by
  have hX : V2 ^ 2 ≤ 2 * (V0 + V1) * ((V0 - V1) / 2) := by nlinarith [sq_nonneg V3]
  have hb' : 2 * a + (-b) ^ 2 ≤ 0 := by simpa using ha
  have hSU : 0 ≤ V0 + V1 ∧ 0 ≤ (V0 - V1) / 2 := by
    by_contra hcon
    have hS : V0 + V1 ≤ 0 := by
      by_contra h; push_neg at h
      have : 0 ≤ (V0 - V1) / 2 := by
        by_contra h'; push_neg at h'
        nlinarith [sq_nonneg V2, mul_pos h (neg_pos.2 h')]
      exact hcon ⟨h.le, this⟩
    have hU : (V0 - V1) / 2 ≤ 0 := by
      by_contra h; push_neg at h
      rcases hS.eq_or_lt with h0 | h0
      · exact hcon ⟨h0.ge, h.le⟩
      · nlinarith [sq_nonneg V2, mul_pos (neg_pos.2 h0) h]
    have k1 := cone_key (-(V0 + V1)) (-((V0 - V1) / 2)) (-V2) a (-b) (by linarith) (by linarith)
      (by nlinarith) hb'
    have k2 := cone_key (-(V0 + V1)) (-((V0 - V1) / 2)) (-V2) c d (by linarith) (by linarith)
      (by nlinarith) hc
    have m1 : ((V0 - V1) / 2 - (a * (V0 + V1) - b * V2)) * A ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (by linarith) hA.le
    have m2 : 0 ≤ ((c * (V0 + V1) + d * V2) - (V0 - V1) / 2) * B :=
      mul_nonneg (by linarith) hB.le
    linarith
  obtain ⟨hS, hU⟩ := hSU
  have k1 := cone_key (V0 + V1) ((V0 - V1) / 2) V2 a (-b) hS hU hX hb'
  have k2 := cone_key (V0 + V1) ((V0 - V1) / 2) V2 c d hS hU hX hc
  have hV0 : 0 ≤ V0 := by linarith
  refine ⟨hS, by linarith, by linarith, by linarith, abs_le.2 ⟨by nlinarith, by nlinarith⟩,
    abs_le.2 ⟨by nlinarith, by nlinarith⟩, fun hlt => ?_⟩
  by_contra h
  have : V0 - V1 = 0 := by linarith
  nlinarith [sq_nonneg V2, sq_nonneg V3]

lemma pull_cmet_quad (w : Pt → ℝ) (φ : Pt → Pt) (y v : Pt) :
    ∑ i, ∑ j, pull (cmet w) φ y i j * v i * v j = exp (2 * w (φ y)) *
      (-(dd (fun z => φ z 0) y v) ^ 2 + dd (fun z => φ z 1) y v ^ 2 + dd (fun z => φ z 2) y v ^ 2
        + dd (fun z => φ z 3) y v ^ 2) := by
  simp only [dd, pull, jac, Matrix.of_apply, cmet_apply, Fin.sum_univ_four, ηd]
  simp
  ring

/-- The causal cone of the pulled-back metric in terms of the Minkowski image `V = J v`. -/
lemma chart_cone {w : Pt → ℝ} (y v : Pt) (h0 : 0 < v 0)
    (hc : ∑ i, ∑ j, pull (cmet w) φW y i j * v i * v j ≤ 0) :
    dd (fun z => φW z 0) y v + dd (fun z => φW z 1) y v = v 1 ∧ 0 ≤ v 1 ∧ v 1 ≤ v 0 ∧
    0 ≤ dd (fun z => φW z 0) y v - dd (fun z => φW z 1) y v ∧
    0 ≤ (dd (fun z => φW z 0) y v - dd (fun z => φW z 1) y v) / 2
      - (hsP (-(y 1)) (Xc y) * v 1 - hxP (-(y 1)) (Xc y) * dd (fun z => φW z 2) y v) ∧
    0 ≤ (dd (fun z => φW z 0) y v - dd (fun z => φW z 1) y v) / 2
      - (hsP (y 1) (Xc y) * v 1 + hxP (y 1) (Xc y) * dd (fun z => φW z 2) y v) ∧
    |dd (fun z => φW z 2) y v| ≤ dd (fun z => φW z 0) y v ∧
    |v 3| ≤ dd (fun z => φW z 0) y v ∧
    (∑ i, ∑ j, pull (cmet w) φW y i j * v i * v j < 0 →
      0 < dd (fun z => φW z 0) y v - dd (fun z => φW z 1) y v) := by
  set V : Pt := fun a => dd (fun z => φW z a) y v with hVdef
  have hV : ∀ a, HasDerivAt (fun τ => φW (lineC y v τ) a) (V a) 0 := fun a => line_dd (φW_comp a) y v
  have hs : V 0 + V 1 = v 1 := by
    refine ((hV 0).add (hV 1)).unique ?_
    have := line_has y v 1 0
    refine this.congr_of_eventuallyEq (Filter.Eventually.of_forall fun τ => ?_)
    exact φW_s _
  have hy3 : V 3 = v 3 := (hV 3).unique (line_has y v 3 0)
  have e1 := pull_cmet_quad w φW y v
  have hE := exp_pos (2 * w (φW y))
  have hN : -(V 0) ^ 2 + V 1 ^ 2 + V 2 ^ 2 + V 3 ^ 2 ≤ 0 := by
    by_contra h; push_neg at h
    have := mul_pos hE h
    rw [e1] at hc; exact absurd hc (not_le.2 this)
  have hΨ := Ψ0_deriv (m := fun τ => φW (lineC y v τ)) (t := 0) (V := V) (s := y 1) (u := Uc y)
    (x := Xc y) hV (by simp [φW_s]) (by simp [φW_u]) (by simp [φW_x]) (Uc_gt y) (Uc_lt y)
  have hv0 := hΨ.unique (by
    have := line_has y v 0 0
    refine this.congr_of_eventuallyEq (Filter.Eventually.of_forall fun τ => ?_)
    exact Ψ0_φW _)
  have hpos := h0
  rw [← hv0] at hpos
  obtain ⟨c1, c2, c3, c4, c5, c6, c7⟩ := cone_alg (V 0) (V 1) (V 2) (V 3) (Uc y - hm (y 1) (Xc y))⁻¹
    (hp (y 1) (Xc y) - Uc y)⁻¹ (hsP (-(y 1)) (Xc y)) (hxP (-(y 1)) (Xc y)) (hsP (y 1) (Xc y))
    (hxP (y 1) (Xc y)) hN (inv_pos.2 (sub_pos.2 (Uc_gt y))) (inv_pos.2 (sub_pos.2 (Uc_lt y)))
    (hp_ach _ _) (hp_ach _ _) hpos
  rw [hs] at c1 c3 c4
  refine ⟨hs, c1, ?_, c2, c3, c4, c5, by rw [← hy3]; exact c6, fun hlt => c7 ?_⟩
  · have m1 := mul_nonneg c3 (inv_pos.2 (sub_pos.2 (Uc_gt y))).le
    have m2 := mul_nonneg c4 (inv_pos.2 (sub_pos.2 (Uc_lt y))).le
    rw [hs] at hv0
    linarith
  · rw [e1] at hlt
    by_contra h; push_neg at h
    have := mul_nonneg hE.le h
    linarith


/-! ### R6. The pulled-back conformal metric: spacetime, conformal flatness, Cauchy time -/

section Chart
variable {w : Pt → ℝ}

lemma cmet_det_unit (p : Pt) : IsUnit (cmet w p).det := by
  have h : cmet w p * (Matrix.diagonal fun i => exp (-(2 * w p)) * ηd i) = 1 := by
    unfold cmet
    rw [Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
    congr 1; funext i
    rw [show exp (2 * w p) * ηd i * (exp (-(2 * w p)) * ηd i)
      = (exp (2 * w p) * exp (-(2 * w p))) * (ηd i * ηd i) by ring, ηd_sq, ← exp_add]
    simp
  exact Matrix.isUnit_det_of_right_inverse h

lemma cmet_smooth (hw : ContDiff ℝ ∞ w) (a b : Fin 4) : ContDiff ℝ ∞ (fun p => cmet w p a b) := by
  simp only [cmet_apply]
  split_ifs
  · exact ((contDiff_const.mul hw).exp).mul contDiff_const
  · exact contDiff_const

lemma cmet_symm (p : Pt) (a b : Fin 4) : cmet w p a b = cmet w p b a := by
  simp only [cmet_apply]
  by_cases h : a = b
  · subst h; rfl
  · simp [h, Ne.symm h]

lemma pullOK_W (hw : ContDiff ℝ ∞ w) : PullOK (cmet w) φW where
  smooth := φW_contDiff
  hsmooth := cmet_smooth hw
  hsym := cmet_symm
  jdet := jdet_φW
  hdet := cmet_det_unit

lemma Lmat_zero (x : Pt) (a : Fin 4) : Lmat x 0 a = pd a Ψ0 (φW x) := rfl

lemma time_W (x : Pt) : (pull (cmet w) φW x)⁻¹ 0 0 < 0 := by
  have h1 : hm (φW x 0 + φW x 1) (φW x 2) < (φW x 0 - φW x 1) / 2 := by
    rw [φW_s, φW_u, φW_x]; exact Uc_gt x
  have h2 : (φW x 0 - φW x 1) / 2 < hp (φW x 0 + φW x 1) (φW x 2) := by
    rw [φW_s, φW_u, φW_x]; exact Uc_lt x
  have key : (pull (cmet w) φW x)⁻¹ 0 0
      = exp (-(2 * w (φW x))) * ∑ a, ηd a * pd a Ψ0 (φW x) ^ 2 := by
    rw [inv_pull jdet_φW, ← Matrix.transpose_nonsing_inv, jac_inv_φW, cmet_inv]
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.diagonal_apply, Lmat_zero,
      Fin.sum_univ_four]
    simp
    ring
  rw [key]
  exact mul_neg_of_pos_of_neg (exp_pos _) (time_Ψ0 _ h1 h2)

lemma lorentz_W (x : Pt) : ∃ P : Matrix (Fin 4) (Fin 4) ℝ,
    P.transpose * pull (cmet w) φW x * P = Matrix.diagonal ![-1, 1, 1, 1] := by
  have hJL : jac φW x * Lmat x = 1 := mul_eq_one_comm.1 (Lmat_mul_jac x)
  refine ⟨Lmat x * Matrix.diagonal (fun _ => exp (-(w (φW x)))), ?_⟩
  have e : (Lmat x * Matrix.diagonal (fun _ => exp (-(w (φW x))))).transpose
        * pull (cmet w) φW x * (Lmat x * Matrix.diagonal (fun _ => exp (-(w (φW x)))))
      = Matrix.diagonal (fun _ => exp (-(w (φW x)))) * ((jac φW x * Lmat x).transpose
        * cmet w (φW x) * (jac φW x * Lmat x)) * Matrix.diagonal (fun _ => exp (-(w (φW x)))) := by
    rw [pull_eq_mul]
    simp only [Matrix.transpose_mul, Matrix.diagonal_transpose, Matrix.mul_assoc]
  rw [e, hJL, Matrix.transpose_one, Matrix.one_mul, Matrix.mul_one]
  unfold cmet
  rw [Matrix.diagonal_mul_diagonal, Matrix.diagonal_mul_diagonal]
  congr 1; funext i
  have : exp (-(w (φW x))) * (exp (2 * w (φW x)) * ηd i) * exp (-(w (φW x))) = ηd i := by
    rw [show exp (-(w (φW x))) * (exp (2 * w (φW x)) * ηd i) * exp (-(w (φW x)))
      = (exp (-(w (φW x))) * exp (2 * w (φW x)) * exp (-(w (φW x)))) * ηd i by ring,
      ← exp_add, ← exp_add, show -(w (φW x)) + 2 * w (φW x) + -(w (φW x)) = 0 by ring,
      exp_zero, one_mul]
  rw [this]
  fin_cases i <;> simp [ηd]

lemma isSpacetime_W (hw : ContDiff ℝ ∞ w) : IsSpacetime (pull (cmet w) φW) where
  smooth := contDiff_pull φW_contDiff (cmet_smooth hw)
  lorentz := lorentz_W
  time := time_W

lemma confFlat_W (hw : ContDiff ℝ ∞ w) : ConfFlat (pull (cmet w) φW) := by
  refine ⟨fun x => exp (w (φW x)), φW, fun x => exp_pos _, (hw.comp φW_contDiff).exp, φW_comp,
    fun x i j => ?_⟩
  have h2 : exp (2 * w (φW x)) = exp (w (φW x)) ^ 2 := by rw [two_mul, exp_add, sq]
  simp only [pull, jac, Matrix.of_apply, cmet_apply, Fin.sum_univ_four, Matrix.diagonal_apply, ηd,
    h2]
  simp
  ring

end Chart

/-- Monotonicity along causal curves from a pointwise inequality on the causal cone. -/
lemma causal_mono {g : Metric} {c : ℝ → Pt} (hc : ∀ s₁ s₂ : ℝ, s₁ < s₂ → IsCausalFD g c s₁ s₂)
    {G : Pt → ℝ} (hG : ContDiff ℝ ∞ G)
    (hd : ∀ y v : Pt, 0 < v 0 → ∑ i, ∑ j, g y i j * v i * v j ≤ 0 → dd G y v ≤ 0)
    {r₁ r₂ : ℝ} (h : r₁ ≤ r₂) : G (c r₂) ≤ G (c r₁) := by
  rcases h.eq_or_lt with h | h
  · rw [h]
  have H := hc r₁ r₂ h
  refine ac_le h.le (ac_comp hG H.1) ?_
  have hdiff : ∀ i : Fin 4, ∀ᵐ s : ℝ, s ∈ Set.Icc r₁ r₂ → DifferentiableAt ℝ (fun s => c s i) s := by
    intro i
    have := (H.1 i).ae_differentiableAt
    rwa [Set.uIcc_of_le h.le] at this
  filter_upwards [H.2, hdiff 0, hdiff 1, hdiff 2, hdiff 3] with s hs d0 d1 d2 d3 hmem
  have hd' : ∀ i : Fin 4, DifferentiableAt ℝ (fun s => c s i) s := by
    intro i; fin_cases i
    · exact d0 hmem
    · exact d1 hmem
    · exact d2 hmem
    · exact d3 hmem
  rw [(hasDerivAt_comp_curve hG hd').deriv]
  exact hd _ _ (hs hmem).1 (hs hmem).2

lemma causal_mono' {g : Metric} {c : ℝ → Pt} (hc : ∀ s₁ s₂ : ℝ, s₁ < s₂ → IsCausalFD g c s₁ s₂)
    {G : Pt → ℝ} (hG : ContDiff ℝ ∞ G) {d : Pt → Pt → ℝ}
    (hd : ∀ y v : Pt, HasDerivAt (fun τ => G (lineC y v τ)) (d y v) 0)
    (hpos : ∀ y v : Pt, 0 < v 0 → ∑ i, ∑ j, g y i j * v i * v j ≤ 0 → 0 ≤ d y v) :
    Monotone (fun r => G (c r)) := by
  intro r₁ r₂ h
  have := causal_mono hc (G := fun z => -G z) hG.neg (fun y v h0 hq => by
    rw [dd_eq_of_line hG.neg y v (hd y v).neg]; linarith [hpos y v h0 hq]) h
  show G (c r₁) ≤ G (c r₂)
  linarith

/-- Strict monotonicity along timelike curves. -/
lemma timelike_lt {g : Metric} {c : ℝ → Pt} {s₁ s₂ : ℝ} (h : s₁ < s₂) (H : IsTimelikeFD g c s₁ s₂)
    {G : Pt → ℝ} (hG : ContDiff ℝ ∞ G) {d : Pt → Pt → ℝ}
    (hd : ∀ y v : Pt, HasDerivAt (fun τ => G (lineC y v τ)) (d y v) 0)
    (hpos : ∀ y v : Pt, 0 < v 0 → ∑ i, ∑ j, g y i j * v i * v j < 0 → 0 < d y v) :
    G (c s₁) < G (c s₂) := by
  have key : -G (c s₂) < -G (c s₁) := by
    refine ac_lt (F := fun s => -G (c s)) h (ac_comp hG.neg H.1) ?_
    have hdiff : ∀ i : Fin 4, ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ → DifferentiableAt ℝ (fun s => c s i) s := by
      intro i
      have := (H.1 i).ae_differentiableAt
      rwa [Set.uIcc_of_le h.le] at this
    filter_upwards [H.2, hdiff 0, hdiff 1, hdiff 2, hdiff 3] with s hs d0 d1 d2 d3 hmem
    have hd' : ∀ i : Fin 4, DifferentiableAt ℝ (fun s => c s i) s := by
      intro i; fin_cases i
      · exact d0 hmem
      · exact d1 hmem
      · exact d2 hmem
      · exact d3 hmem
    have e : deriv (fun s => -G (c s)) s = dd (fun z => -G z) (c s) (vel c s) :=
      (hasDerivAt_comp_curve hG.neg hd').deriv
    rw [e, dd_eq_of_line hG.neg _ _ (hd _ _).neg]
    linarith [hpos _ _ (hs hmem).1 (hs hmem).2]
  linarith

lemma hm_eq (s x : ℝ) : hm s x = -hp (-s) x := rfl

lemma Uc_le_one (z : Pt) : Uc z ≤ 1 := (Uc_lt z).le.trans (hp_le _ _)

lemma neg_one_le_Uc (z : Pt) : -1 ≤ Uc z := by
  have := Uc_gt z
  rw [hm_eq] at this
  linarith [hp_le (-(z 1)) (Xc z)]

/-- Convergence in the chart from convergence of `y⁰, a, x, y³` and a lower bound on the gap. -/
lemma chart_limit {c : ℝ → Pt} {l : Filter ℝ} [l.NeBot] {L0 L1 Lx L3 δ : ℝ}
    (h0 : Filter.Tendsto (fun r => c r 0) l (nhds L0))
    (h1 : Filter.Tendsto (fun r => c r 1) l (nhds L1))
    (hx : Filter.Tendsto (fun r => Xc (c r)) l (nhds Lx))
    (h3 : Filter.Tendsto (fun r => c r 3) l (nhds L3)) (hδ : 0 < δ)
    (hgap : ∀ᶠ r in l, δ ≤ Gapc (c r)) : ∃ p : Pt, Filter.Tendsto c l (nhds p) := by
  have hcont : Continuous (fun q : ℝ × ℝ => hp q.1 q.2 - hm q.1 q.2) :=
    ((smooth_hp contDiff_fst contDiff_snd).sub (smooth_hm contDiff_fst contDiff_snd)).continuous
  have hG : Filter.Tendsto ((fun q : ℝ × ℝ => hp q.1 q.2 - hm q.1 q.2) ∘ fun r => (c r 1, Xc (c r))) l
      (nhds ((fun q : ℝ × ℝ => hp q.1 q.2 - hm q.1 q.2) (L1, Lx))) :=
    (hcont.tendsto (L1, Lx)).comp (h1.prodMk_nhds hx)
  have hge : δ ≤ hp L1 Lx - hm L1 Lx := ge_of_tendsto hG (hgap.mono fun r hr => by
    unfold Gapc at hr; exact hr)
  have hq : cutQ L1 * exp Lx < 1 := (gap_pos _ _).1 (by linarith)
  have h2 : Filter.Tendsto (fun r => c r 2) l (nhds (Lx - log (1 - cutQ L1 * exp Lx))) := by
    have hE : Filter.Tendsto (fun r => exp (Xc (c r))) l (nhds (exp Lx)) :=
      (Real.continuous_exp.tendsto _).comp hx
    have hQ : Filter.Tendsto (fun r => cutQ (c r 1)) l (nhds (cutQ L1)) :=
      (cutQ_contDiff.continuous.tendsto _).comp h1
    have := hx.sub (Filter.Tendsto.log (tendsto_const_nhds.sub (hQ.mul hE)) (sub_pos.2 hq).ne')
    refine this.congr fun r => ?_
    exact Xc_inv (c r)
  refine ⟨![L0, L1, Lx - log (1 - cutQ L1 * exp Lx), L3], tendsto_pi_nhds.2 fun i => ?_⟩
  fin_cases i
  · exact h0
  · exact h1
  · exact h2
  · exact h3

theorem cauchyTime_W (w : Pt → ℝ) : CauchyTime (pull (cmet w) φW) := by
  intro c hc
  have hV : ∀ (a : Fin 4) (y v : Pt), HasDerivAt (fun τ => φW (lineC y v τ) a)
      (dd (fun z => φW z a) y v) 0 := fun a y v => line_dd (φW_comp a) y v
  have M0 : Monotone (fun r => c r 0) :=
    causal_mono' hc (cd_coord 0) (fun y v => line_has y v 0 0) (fun y v h0 _ => h0.le)
  have M1 : Monotone (fun r => c r 1) :=
    causal_mono' hc (cd_coord 1) (fun y v => line_has y v 1 0)
      (fun y v h0 hq => (chart_cone y v h0 hq).2.1)
  have MΛ : Monotone (fun r => c r 0 - c r 1) :=
    causal_mono' hc ((cd_coord 0).sub (cd_coord 1))
      (fun y v => (line_has y v 0 0).sub (line_has y v 1 0))
      (fun y v h0 hq => by linarith [(chart_cone y v h0 hq).2.2.1])
  have Mt : Monotone (fun r => φW (c r) 0) :=
    causal_mono' hc (φW_comp 0) (hV 0)
      (fun y v h0 hq => (abs_nonneg _).trans (chart_cone y v h0 hq).2.2.2.2.2.2.1)
  have hUd : ∀ y v : Pt, HasDerivAt (fun τ => Uc (lineC y v τ))
      ((dd (fun z => φW z 0) y v - dd (fun z => φW z 1) y v) / 2) 0 := fun y v =>
    (((hV 0 y v).sub (hV 1 y v)).div_const 2).congr_of_eventuallyEq
      (Filter.Eventually.of_forall fun τ => (φW_u _).symm)
  have Mm : Monotone (fun r => Uc (c r) - hm (c r 1) (Xc (c r))) :=
    causal_mono' hc (Uc_contDiff.sub (smooth_hm (cd_coord 1) Xc_contDiff))
      (d := fun y v => (dd (fun z => φW z 0) y v - dd (fun z => φW z 1) y v) / 2
        - (hsP (-(y 1)) (Xc y) * v 1 - hxP (-(y 1)) (Xc y) * dd (fun z => φW z 2) y v))
      (fun y v => by
        have := (hUd y v).sub (deriv_hm (line_has y v 1 0) (hV 2 y v))
        refine this.congr_deriv ?_
        simp [φW_x])
      (fun y v h0 hq => (chart_cone y v h0 hq).2.2.2.2.1)
  have Mp : Monotone (fun r => Uc (c r) - hp (c r 1) (Xc (c r))) :=
    causal_mono' hc (Uc_contDiff.sub (smooth_hp (cd_coord 1) Xc_contDiff))
      (d := fun y v => (dd (fun z => φW z 0) y v - dd (fun z => φW z 1) y v) / 2
        - (hsP (y 1) (Xc y) * v 1 + hxP (y 1) (Xc y) * dd (fun z => φW z 2) y v))
      (fun y v => by
        have := (hUd y v).sub (deriv_hp (line_has y v 1 0) (hV 2 y v))
        refine this.congr_deriv ?_
        simp [φW_x])
      (fun y v h0 hq => (chart_cone y v h0 hq).2.2.2.2.2.1)
  have Lx1 : Monotone (fun r => φW (c r) 0 - φW (c r) 2) :=
    causal_mono' hc ((φW_comp 0).sub (φW_comp 2)) (fun y v => (hV 0 y v).sub (hV 2 y v))
      (fun y v h0 hq => by linarith [(abs_le.1 (chart_cone y v h0 hq).2.2.2.2.2.2.1).2])
  have Lx2 : Monotone (fun r => φW (c r) 0 + φW (c r) 2) :=
    causal_mono' hc ((φW_comp 0).add (φW_comp 2)) (fun y v => (hV 0 y v).add (hV 2 y v))
      (fun y v h0 hq => by linarith [(abs_le.1 (chart_cone y v h0 hq).2.2.2.2.2.2.1).1])
  have Ly1 : Monotone (fun r => φW (c r) 0 - c r 3) :=
    causal_mono' hc ((φW_comp 0).sub (cd_coord 3)) (fun y v => (hV 0 y v).sub (line_has y v 3 0))
      (fun y v h0 hq => by linarith [(abs_le.1 (chart_cone y v h0 hq).2.2.2.2.2.2.2.1).2])
  have Ly2 : Monotone (fun r => φW (c r) 0 + c r 3) :=
    causal_mono' hc ((φW_comp 0).add (cd_coord 3)) (fun y v => (hV 0 y v).add (line_has y v 3 0))
      (fun y v h0 hq => by linarith [(abs_le.1 (chart_cone y v h0 hq).2.2.2.2.2.2.2.1).1])
  have ht : ∀ r, φW (c r) 0 = c r 1 / 2 + Uc (c r) := fun r => rfl
  have lipx : ∀ s₁ s₂ : ℝ, s₁ ≤ s₂ →
      |φW (c s₂) 2 - φW (c s₁) 2| ≤ 1 * (φW (c s₂) 0 - φW (c s₁) 0) := fun s₁ s₂ h => by
    have a1 := Lx1 h; have a2 := Lx2 h
    simp only at a1 a2
    rw [abs_le]; constructor <;> linarith
  have lipy : ∀ s₁ s₂ : ℝ, s₁ ≤ s₂ →
      |c s₂ 3 - c s₁ 3| ≤ 1 * (φW (c s₂) 0 - φW (c s₁) 0) := fun s₁ s₂ h => by
    have a1 := Ly1 h; have a2 := Ly2 h
    simp only at a1 a2
    rw [abs_le]; constructor <;> linarith
  constructor
  · rintro ⟨B, hB⟩
    have hB' : ∀ r, c r 0 ≤ B := fun r => hB ⟨r, rfl⟩
    have hA : ∀ r, c r 1 ≤ B - c 0 0 + c 0 1 := fun r => by
      have a1 := M1 (le_max_left r 0)
      have a2 := MΛ (le_max_right r 0)
      have a3 := hB' (max r 0)
      simp only at a1 a2
      linarith
    have b1 : BddAbove (Set.range fun r => c r 1) := ⟨_, by rintro _ ⟨r, rfl⟩; exact hA r⟩
    have bt : BddAbove (Set.range fun r => φW (c r) 0) :=
      ⟨(B - c 0 0 + c 0 1) / 2 + 1, by
        rintro _ ⟨r, rfl⟩
        show φW (c r) 0 ≤ _
        rw [ht]; linarith [hA r, Uc_le_one (c r)]⟩
    obtain ⟨Lx, hLx⟩ := tendsto_of_clock (x := fun r => φW (c r) 2) (τ := fun r => φW (c r) 0)
      (C := 1) (s₀ := 0) zero_le_one (fun s₁ s₂ _ h => Mt h) bt (fun s₁ s₂ _ h => lipx s₁ s₂ h)
    obtain ⟨L3, hL3⟩ := tendsto_of_clock (x := fun r => c r 3) (τ := fun r => φW (c r) 0)
      (C := 1) (s₀ := 0) zero_le_one (fun s₁ s₂ _ h => Mt h) bt (fun s₁ s₂ _ h => lipy s₁ s₂ h)
    refine chart_limit (tendsto_atTop_ciSup M0 ⟨B, hB⟩) (tendsto_atTop_ciSup M1 b1) hLx hL3
      (sub_pos.2 (Uc_gt (c 0))) ?_
    filter_upwards [Filter.eventually_ge_atTop (0 : ℝ)] with r hr
    have := Mm hr
    simp only at this
    have h2 := Uc_lt (c r)
    show _ ≤ hp (c r 1) (Xc (c r)) - hm (c r 1) (Xc (c r))
    linarith
  · rintro ⟨B, hB⟩
    have hB' : ∀ r, B ≤ c r 0 := fun r => hB ⟨r, rfl⟩
    have hA : ∀ r, B - c 0 0 + c 0 1 ≤ c r 1 := fun r => by
      have a1 := M1 (min_le_left r 0)
      have a2 := MΛ (min_le_right r 0)
      have a3 := hB' (min r 0)
      simp only at a1 a2
      linarith
    have b1 : BddBelow (Set.range fun r => c r 1) := ⟨_, by rintro _ ⟨r, rfl⟩; exact hA r⟩
    have bt : BddBelow (Set.range fun r => φW (c r) 0) :=
      ⟨(B - c 0 0 + c 0 1) / 2 - 1, by
        rintro _ ⟨r, rfl⟩
        show _ ≤ φW (c r) 0
        rw [ht]; linarith [hA r, neg_one_le_Uc (c r)]⟩
    obtain ⟨Lx, hLx⟩ := tendsto_of_clock_bot (x := fun r => φW (c r) 2) (τ := fun r => φW (c r) 0)
      (C := 1) (s₀ := 0) zero_le_one (fun s₁ s₂ h _ => Mt h) bt (fun s₁ s₂ h _ => lipx s₁ s₂ h)
    obtain ⟨L3, hL3⟩ := tendsto_of_clock_bot (x := fun r => c r 3) (τ := fun r => φW (c r) 0)
      (C := 1) (s₀ := 0) zero_le_one (fun s₁ s₂ h _ => Mt h) bt (fun s₁ s₂ h _ => lipy s₁ s₂ h)
    refine chart_limit (tendsto_atBot_ciInf M0 ⟨B, hB⟩) (tendsto_atBot_ciInf M1 b1) hLx hL3
      (sub_pos.2 (Uc_lt (c 0))) ?_
    filter_upwards [Filter.eventually_le_atBot (0 : ℝ)] with r hr
    have := Mp hr
    simp only at this
    have h2 := Uc_gt (c r)
    show _ ≤ hp (c r 1) (Xc (c r)) - hm (c r 1) (Xc (c r))
    linarith


/-! ### R7. Geodesics and `along` under a chart map -/

section Pull
variable {φ : Pt → Pt} {h : Metric}

lemma vel_pull (hφ : ContDiff ℝ ∞ φ) {Γ : ℝ → Pt} {l : ℝ}
    (hΓ : ∀ i, DifferentiableAt ℝ (fun s => Γ s i) l) (a : Fin 4) :
    HasDerivAt (fun s => φ (Γ s) a) (∑ i, jac φ (Γ l) a i * vel Γ l i) l :=
  hasDerivAt_comp_curve (F := fun z => φ z a) (contDiff_pi.1 hφ a) hΓ

lemma along_pull (hφ : ContDiff ℝ ∞ φ) (T : Stress) {Γ : ℝ → Pt} {l : ℝ}
    (hΓ : ∀ i, DifferentiableAt ℝ (fun s => Γ s i) l) :
    along (pullS T φ) Γ l = along T (fun s => φ (Γ s)) l := by
  have hv : ∀ a, vel (fun s => φ (Γ s)) l a = ∑ i, jac φ (Γ l) a i * vel Γ l i :=
    fun a => (vel_pull hφ hΓ a).deriv
  simp only [along, pullS, hv, Fin.sum_univ_four]
  ring

lemma geod_pull (H : PullOK h φ) {Γ : ℝ → Pt}
    (hΓ : ∀ l i, DifferentiableAt ℝ (fun s => Γ s i) l)
    (hΓ2 : ∀ l i, DifferentiableAt ℝ (fun s => vel Γ s i) l)
    (hgeo : IsCompleteGeodesic h (fun l => φ (Γ l))) : IsCompleteGeodesic (pull h φ) Γ := by
  intro l i
  refine ⟨hΓ l i, ?_⟩
  have hvel : ∀ a, (fun s => vel (fun l => φ (Γ l)) s a)
      = fun s => ∑ i, jac φ (Γ s) a i * vel Γ s i :=
    fun a => funext fun s => (vel_pull H.smooth (hΓ s) a).deriv
  have hv : ∀ a, vel (fun l => φ (Γ l)) l a = ∑ i, jac φ (Γ l) a i * vel Γ l i :=
    fun a => congrFun (hvel a) l
  have hjd : ∀ a i, HasDerivAt (fun s => jac φ (Γ s) a i)
      (∑ j, jac2 φ (Γ l) a j i * vel Γ l j) l := fun a i =>
    hasDerivAt_comp_curve (contDiff_jac H.smooth a i) (hΓ l)
  have hacc : ∀ a, HasDerivAt (fun s => ∑ i, jac φ (Γ s) a i * vel Γ s i)
      (∑ i, ((∑ j, jac2 φ (Γ l) a j i * vel Γ l j) * vel Γ l i
        + jac φ (Γ l) a i * deriv (fun s => vel Γ s i) l)) l := fun a =>
    HasDerivAt.fun_sum fun i _ => (hjd a i).mul (hΓ2 l i).hasDerivAt
  set u : Fin 4 → ℝ := fun i => deriv (fun s => vel Γ s i) l
    + ∑ j, ∑ k, Gam (pull h φ) (Γ l) i j k * vel Γ l j * vel Γ l k with hu
  have hmv : (jac φ (Γ l)).mulVec u = 0 := by
    funext a
    have g := (hgeo l a).2
    rw [hvel a] at g
    simp only [hv] at g
    have e := (hacc a).unique g
    have s := Finset.sum_congr rfl (fun j (_ : j ∈ Finset.univ) => Finset.sum_congr rfl
      (fun k (_ : k ∈ Finset.univ) => congrArg (· * (vel Γ l j * vel Γ l k))
        (jgam_pull H.smooth H.hsmooth H.hsym H.jdet H.hdet (Γ l) a j k)))
    simp only [Matrix.mulVec, dotProduct, hu, Pi.zero_apply]
    simp only [Fin.sum_univ_four] at s e ⊢
    linear_combination e + s
  have hu0 : u = 0 := by
    have := congrArg (fun t => ((jac φ (Γ l))⁻¹).mulVec t) hmv
    simp only [Matrix.mulVec_mulVec, Matrix.mulVec_zero] at this
    rwa [Matrix.nonsing_inv_mul _ (H.jdet _), Matrix.one_mulVec] at this
  have h1 := (hΓ2 l i).hasDerivAt
  have h2 := congrFun hu0 i
  simp only [hu, Pi.zero_apply] at h2
  refine h1.congr_deriv ?_
  linarith

end Pull


/-! ### R8. The null axis `Γ₀`: affine parameter, geodesic, achronality, ANEC integral -/

/-- The axis `t = z = s/2`, `x = y = 0` in Minkowski coordinates. -/
def Pax (s : ℝ) : Pt := ![s / 2, s / 2, 0, 0]

lemma Pax_s (s : ℝ) : Pax s 0 + Pax s 1 = s := by
  show s / 2 + s / 2 = s; ring

lemma Pax_x (s : ℝ) : Pax s 2 = 0 := rfl

/-- Jets of the witness profile along the axis. -/
def jA (w : Pt → ℝ) (m : ℕ) (s : ℝ) : ℝ := Jg w m 0 (Pax s)

lemma hasDerivAt_Pax (s : ℝ) (i : Fin 4) :
    HasDerivAt (fun s => Pax s i) ((![1 / 2, 1 / 2, 0, 0] : Fin 4 → ℝ) i) s := by
  fin_cases i
  · exact (hasDerivAt_id s).div_const 2
  · exact (hasDerivAt_id s).div_const 2
  · exact hasDerivAt_const s 0
  · exact hasDerivAt_const s 0

lemma hasDerivAt_jA {w : Pt → ℝ} (hw : PlaneW w) (m : ℕ) (s : ℝ) : HasDerivAt (jA w m) (jA w (m + 1) s) s := by
  have hv : vel Pax s = ![1 / 2, 1 / 2, 0, 0] := funext fun i => (hasDerivAt_Pax s i).deriv
  have := hasDerivAt_comp_curve (contDiff_Jg hw.smooth m 0) (c := Pax) (t := s)
    (fun i => (hasDerivAt_Pax s i).differentiableAt)
  refine this.congr_deriv ?_
  simp only [dd, hv, Fin.sum_univ_four, pd_Jg hw, jA]
  simp
  ring

lemma jA_cont {w : Pt → ℝ} (hw : PlaneW w) (m : ℕ) : Continuous (jA w m) :=
  continuous_iff_continuousAt.2 fun s => (hasDerivAt_jA hw m s).continuousAt

/-- Hypotheses on the conformal factor along the axis. -/
structure AxisOK (w : Pt → ℝ) : Prop where
  plane : PlaneW w
  lower : ∃ m : ℝ, 0 < m ∧ ∀ s : ℝ, m ≤ exp (2 * jA w 0 s)
  out : ∀ s : ℝ, 1 ≤ s ^ 2 → jA w 1 s = 0 ∧ jA w 2 s = 0
  nz : ∃ s₀ : ℝ, jA w 1 s₀ ≠ 0

/-- Affine parameter along the axis. -/
def lamA (w : Pt → ℝ) (s : ℝ) : ℝ := ∫ r in (0 : ℝ)..s, exp (2 * jA w 0 r)

section Axis
variable {w : Pt → ℝ}

lemma lamA_cont_integrand (hw : PlaneW w) : Continuous (fun r => exp (2 * jA w 0 r)) :=
  Real.continuous_exp.comp (continuous_const.mul (jA_cont hw 0))

lemma hasDerivAt_lamA (hw : PlaneW w) (s : ℝ) : HasDerivAt (lamA w) (exp (2 * jA w 0 s)) s :=
  intervalIntegral.integral_hasDerivAt_right ((lamA_cont_integrand hw).intervalIntegrable _ _)
    ((lamA_cont_integrand hw).stronglyMeasurableAtFilter _ _)
    (lamA_cont_integrand hw).continuousAt

lemma lamA_bij (H : AxisOK w) :
    StrictMono (lamA w) ∧ Function.Surjective (lamA w) := by
  have hEc := lamA_cont_integrand H.plane
  obtain ⟨m, hm0, hE1⟩ := H.lower
  have hII : ∀ a c : ℝ, IntervalIntegrable (fun σ => exp (2 * jA w 0 σ)) volume a c :=
    fun a c => hEc.intervalIntegrable a c
  have hmono : StrictMono (lamA w) := by
    intro a c hac
    have hadd := intervalIntegral.integral_add_adjacent_intervals (hII 0 a) (hII a c)
    have hp := intervalIntegral.intervalIntegral_pos_of_pos_on (hII a c)
      (fun x _ => Real.exp_pos _) hac
    unfold lamA; linarith
  have hcont : Continuous (lamA w) := intervalIntegral.continuous_primitive hII 0
  have hge : ∀ s, 0 ≤ s → m * s ≤ lamA w s := by
    intro s hs
    have := intervalIntegral.integral_mono_on hs intervalIntegrable_const (hII 0 s)
      (fun x _ => hE1 x)
    simp only [intervalIntegral.integral_const, sub_zero, smul_eq_mul] at this
    unfold lamA; linarith
  have hle : ∀ s, s ≤ 0 → lamA w s ≤ m * s := by
    intro s hs
    have := intervalIntegral.integral_mono_on hs intervalIntegrable_const (hII s 0)
      (fun x _ => hE1 x)
    simp only [intervalIntegral.integral_const, zero_sub, smul_eq_mul] at this
    unfold lamA
    rw [intervalIntegral.integral_symm]
    linarith
  refine ⟨hmono, fun y => ?_⟩
  have ha := hle (-(|y| / m)) (by have := div_nonneg (abs_nonneg y) hm0.le; linarith)
  have hc := hge (|y| / m) (div_nonneg (abs_nonneg y) hm0.le)
  have e1 : m * (|y| / m) = |y| := by field_simp
  have hy : y ∈ Set.Icc (lamA w (-(|y| / m))) (lamA w (|y| / m)) :=
    ⟨by nlinarith [neg_abs_le y], by nlinarith [le_abs_self y]⟩
  obtain ⟨c, -, hc⟩ := intermediate_value_Icc
    (by have := div_nonneg (abs_nonneg y) hm0.le; linarith) hcont.continuousOn hy
  exact ⟨c, hc⟩

/-- The inverse of the affine parameter: `s = S(λ)`. -/
def Sax (w : Pt → ℝ) : ℝ → ℝ := Function.invFun (lamA w)

/-- `dS/dλ = e^{-2w}`. -/
def Sd (w : Pt → ℝ) (l : ℝ) : ℝ := exp (-(2 * jA w 0 (Sax w l)))

lemma lamA_Sax (H : AxisOK w) (l : ℝ) : lamA w (Sax w l) = l :=
  Function.rightInverse_invFun (lamA_bij H).2 l

lemma Sax_lamA (H : AxisOK w) (s : ℝ) : Sax w (lamA w s) = s :=
  Function.leftInverse_invFun (lamA_bij H).1.injective s

lemma Sax_mono (H : AxisOK w) : Monotone (Sax w) := by
  intro a b hab
  by_contra h; push_neg at h
  have := (lamA_bij H).1 h
  rw [lamA_Sax H, lamA_Sax H] at this
  linarith

lemma Sax_cont (H : AxisOK w) : Continuous (Sax w) :=
  (Sax_mono H).continuous_of_surjective fun s => ⟨_, Sax_lamA H s⟩

lemma Sd_pos (w : Pt → ℝ) (l : ℝ) : 0 < Sd w l := exp_pos _

lemma hasDerivAt_Sax (H : AxisOK w) (l : ℝ) : HasDerivAt (Sax w) (Sd w l) l := by
  have := HasDerivAt.of_local_left_inverse (Sax_cont H).continuousAt
    (hasDerivAt_lamA H.plane (Sax w l)) (exp_pos _).ne'
    (Filter.Eventually.of_forall fun y => lamA_Sax H y)
  refine this.congr_deriv ?_
  unfold Sd; rw [exp_neg]

lemma hasDerivAt_jS (H : AxisOK w) (m : ℕ) (l : ℝ) :
    HasDerivAt (fun l => jA w m (Sax w l)) (jA w (m + 1) (Sax w l) * Sd w l) l :=
  (hasDerivAt_jA H.plane m (Sax w l)).comp l (hasDerivAt_Sax H l)

lemma hasDerivAt_Sd (H : AxisOK w) (l : ℝ) :
    HasDerivAt (Sd w) (-(2 * jA w 1 (Sax w l)) * Sd w l ^ 2) l := by
  have := (((hasDerivAt_jS H 0 l).const_mul 2).neg).exp
  refine this.congr_deriv ?_
  unfold Sd; simp only [Pi.neg_apply, zero_add]; ring

lemma Sd_cont (H : AxisOK w) : Continuous (Sd w) :=
  continuous_iff_continuousAt.2 fun l => (hasDerivAt_Sd H l).continuousAt

/-- Smooth functions of `S(λ)` are twice differentiable. -/
lemma comp_S_diff (H : AxisOK w) {G : ℝ → ℝ} (hG : ContDiff ℝ ∞ G) (l : ℝ) :
    DifferentiableAt ℝ (fun l => G (Sax w l)) l ∧
      DifferentiableAt ℝ (deriv (fun l => G (Sax w l))) l := by
  have hd : ∀ l, HasDerivAt (fun l => G (Sax w l)) (deriv G (Sax w l) * Sd w l) l := fun l =>
    (hG.differentiable (by simp) _).hasDerivAt.comp l (hasDerivAt_Sax H l)
  have hG' : ContDiff ℝ ∞ (deriv G) := (contDiff_infty_iff_deriv.1 hG).2
  refine ⟨(hd l).differentiableAt, ?_⟩
  rw [show deriv (fun l => G (Sax w l)) = fun l => deriv G (Sax w l) * Sd w l from
    funext fun l => (hd l).deriv]
  exact (((hG'.differentiable (by simp) _).hasDerivAt.comp l (hasDerivAt_Sax H l)).mul
    (hasDerivAt_Sd H l)).differentiableAt

/-! The axis as a geodesic of the conformal metric. -/

lemma hasDerivAt_PS (H : AxisOK w) (l : ℝ) (i : Fin 4) :
    HasDerivAt (fun l => Pax (Sax w l) i)
      ((![Sd w l / 2, Sd w l / 2, 0, 0] : Fin 4 → ℝ) i) l := by
  have hS := hasDerivAt_Sax H l
  fin_cases i
  · exact hS.div_const 2
  · exact hS.div_const 2
  · exact hasDerivAt_const l 0
  · exact hasDerivAt_const l 0

lemma vel_PS (H : AxisOK w) (l : ℝ) :
    vel (fun l => Pax (Sax w l)) l = ![Sd w l / 2, Sd w l / 2, 0, 0] :=
  funext fun i => (hasDerivAt_PS H l i).deriv

lemma gam_ax_sum (hw : PlaneW w) (p : Pt) (κ : ℝ) (i : Fin 4) :
    ∑ b, ∑ c, Gam (cmet (w)) p i b c * (![κ, κ, 0, 0] : Fin 4 → ℝ) b
        * (![κ, κ, 0, 0] : Fin 4 → ℝ) c
      = (![4 * Jg w 1 0 p * κ ^ 2, 4 * Jg w 1 0 p * κ ^ 2, 0, 0] : Fin 4 → ℝ) i := by
  simp only [gam_wW hw, Fin.sum_univ_four]
  fin_cases i <;> simp [cG, JE.dW, JE.ev, ηd] <;> ring

lemma geod_ax (H : AxisOK w) :
    IsCompleteGeodesic (cmet (w)) (fun l => Pax (Sax w l)) := by
  intro l i
  refine ⟨(hasDerivAt_PS H l i).differentiableAt, ?_⟩
  rw [show (fun s => vel (fun l => Pax (Sax w l)) s i)
    = fun s => (![Sd w s / 2, Sd w s / 2, 0, 0] : Fin 4 → ℝ) i from
    funext fun s => congrFun (vel_PS H s) i, vel_PS H l, gam_ax_sum H.plane]
  have hd := (hasDerivAt_Sd H l).div_const 2
  have e : Jg w 1 0 (Pax (Sax w l)) = jA w 1 (Sax w l) := rfl
  fin_cases i
  · refine hd.congr_deriv ?_
    simp [e]; ring
  · refine hd.congr_deriv ?_
    simp [e]; ring
  · simpa using hasDerivAt_const l (0 : ℝ)
  · simpa using hasDerivAt_const l (0 : ℝ)

/-! The axis in chart coordinates. -/

def Γc0 (s : ℝ) : ℝ := s + log (hp (-s) 0) - log (hp s 0)
def Γc2 (s : ℝ) : ℝ := -log (1 - cutQ s)

/-- The null geodesic `Γ₀` in chart coordinates, affinely parametrised. -/
def ΓW (w : Pt → ℝ) (l : ℝ) : Pt := ![Γc0 (Sax w l), Sax w l, Γc2 (Sax w l), 0]

lemma Γc0_contDiff : ContDiff ℝ ∞ Γc0 :=
  (contDiff_id.add (ContDiff.log (smooth_hp contDiff_neg contDiff_const)
    (fun s => (hp_axis (-s)).ne'))).sub (ContDiff.log (smooth_hp contDiff_id contDiff_const)
    (fun s => (hp_axis s).ne'))

lemma Γc2_contDiff : ContDiff ℝ ∞ Γc2 :=
  (ContDiff.log (contDiff_const.sub cutQ_contDiff)
    (fun s => by linarith [cutQ_le s])).neg

lemma sgm_log {A B : ℝ} (hA : 0 < A) (hB : 0 < B) : sgm (log A - log B) = A / (A + B) := by
  unfold sgm
  rw [neg_sub, exp_sub, exp_log hB, exp_log hA]
  field_simp

lemma φW_ax (s : ℝ) : φW ![Γc0 s, s, Γc2 s, 0] = Pax s := by
  have hc : 0 < 1 - cutQ s := by linarith [cutQ_le s]
  have hX : Xc ![Γc0 s, s, Γc2 s, 0] = 0 := by
    unfold Xc
    show Γc2 s - log (1 + cutQ s * exp (Γc2 s)) = 0
    unfold Γc2
    rw [exp_neg, exp_log hc]
    have : 1 + cutQ s * (1 - cutQ s)⁻¹ = (1 - cutQ s)⁻¹ := by field_simp; ring
    rw [this, log_inv]; ring
  have hU : Uc ![Γc0 s, s, Γc2 s, 0] = 0 := by
    unfold Uc Gapc
    rw [hX]
    show hm s 0 + (hp s 0 - hm s 0) * sgm (Γc0 s - s) = 0
    have hA := hp_axis (-s)
    have hB := hp_axis s
    rw [show Γc0 s - s = log (hp (-s) 0) - log (hp s 0) by unfold Γc0; ring, sgm_log hA hB, hm_eq]
    field_simp
    ring
  funext a
  fin_cases a
  · show s / 2 + Uc ![Γc0 s, s, Γc2 s, 0] = s / 2
    rw [hU]; ring
  · show s / 2 - Uc ![Γc0 s, s, Γc2 s, 0] = s / 2
    rw [hU]; ring
  · exact hX
  · rfl

lemma φW_ΓW (w : Pt → ℝ) (l : ℝ) : φW (ΓW w l) = Pax (Sax w l) := φW_ax _

lemma Uc_ΓW (w : Pt → ℝ) (l : ℝ) : Uc (ΓW w l) = 0 := by
  rw [← φW_u, φW_ΓW]
  show (Sax w l / 2 - Sax w l / 2) / 2 = 0
  ring

lemma ΓW_diff (H : AxisOK w) (l : ℝ) (i : Fin 4) :
    DifferentiableAt ℝ (fun s => ΓW w s i) l ∧ DifferentiableAt ℝ (fun s => vel (ΓW w) s i) l := by
  fin_cases i
  · exact comp_S_diff H Γc0_contDiff l
  · exact comp_S_diff H contDiff_id l
  · exact comp_S_diff H Γc2_contDiff l
  · exact comp_S_diff H (contDiff_const (c := (0 : ℝ))) l

lemma ΓW_geod (H : AxisOK w) :
    IsCompleteGeodesic (pull (cmet (w)) φW) (ΓW w) := by
  refine geod_pull (pullOK_W (H.plane.smooth)) (fun l i => (ΓW_diff H l i).1)
    (fun l i => (ΓW_diff H l i).2) ?_
  rw [show (fun l => φW (ΓW w l)) = fun l => Pax (Sax w l) from funext fun l => φW_ΓW w l]
  exact geod_ax H

lemma V_ax (H : AxisOK w) (l : ℝ) (a : Fin 4) :
    dd (fun z => φW z a) (ΓW w l) (vel (ΓW w) l)
      = (![Sd w l / 2, Sd w l / 2, 0, 0] : Fin 4 → ℝ) a := by
  have h1 := hasDerivAt_comp_curve (φW_comp a) (c := ΓW w) (t := l)
    (fun i => (ΓW_diff H l i).1)
  have h2 : HasDerivAt (fun s => φW (ΓW w s) a)
      ((![Sd w l / 2, Sd w l / 2, 0, 0] : Fin 4 → ℝ) a) l := by
    simp only [φW_ΓW]; exact hasDerivAt_PS H l a
  exact h1.unique h2

lemma ΓW_null (H : AxisOK w) (w' : Pt → ℝ) : IsNull (pull (cmet w') φW) (ΓW w) := by
  intro l
  constructor
  · intro h0
    have := V_ax H l 0
    rw [h0] at this
    simp [dd] at this
    linarith [Sd_pos w l]
  · rw [pull_cmet_quad, V_ax H, V_ax H, V_ax H, V_ax H]
    simp

lemma Uc_line (y v : Pt) : HasDerivAt (fun τ => Uc (lineC y v τ))
    ((dd (fun z => φW z 0) y v - dd (fun z => φW z 1) y v) / 2) 0 :=
  (((line_dd (φW_comp 0) y v).sub (line_dd (φW_comp 1) y v)).div_const 2).congr_of_eventuallyEq
    (Filter.Eventually.of_forall fun τ => (φW_u _).symm)

lemma ΓW_achronal (w w' : Pt → ℝ) : Achronal (pull (cmet w') φW) (ΓW w) := by
  rintro c s₁ s₂ h H ⟨⟨l₁, e₁⟩, ⟨l₂, e₂⟩⟩
  have := timelike_lt h H Uc_contDiff Uc_line (fun y v h0 hq =>
    by linarith [(chart_cone y v h0 hq.le).2.2.2.2.2.2.2.2 hq])
  rw [← e₁, ← e₂, Uc_ΓW, Uc_ΓW] at this
  exact lt_irrefl _ this

/-! The ANEC integral. -/

lemma along_ax (H : AxisOK w) (l : ℝ) :
    along (Ein (cmet (w))) (fun l => Pax (Sax w l)) l
      = -2 * Sd w l ^ 2 * (jA w 2 (Sax w l) - jA w 1 (Sax w l) ^ 2) := by
  unfold along
  rw [vel_PS H l]
  set v : Fin 4 → ℝ := ![Sd w l / 2, Sd w l / 2, 0, 0] with hv
  set p : Pt := Pax (Sax w l) with hp'
  have hN : -v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2 = 0 := by simp [hv]
  have hg : ∑ i, ∑ j, cmet (w) p i j * v i * v j = 0 := by
    simp [cmet_apply, Fin.sum_univ_four, ηd, hv]
  have hsplit : ∑ i, ∑ j, Ein (cmet (w)) p i j * v i * v j
      = (∑ i, ∑ j, Ric (cmet (w)) p i j * v i * v j)
        - scal (cmet (w)) p / 2 * ∑ i, ∑ j, cmet (w) p i j * v i * v j := by
    simp only [Ein, Fin.sum_univ_four]; ring
  rw [hsplit, hg, rvv_wW H.plane p v hN]
  have e1 : Jg w 1 0 p = jA w 1 (Sax w l) := rfl
  have e2 : Jg w 2 0 p = jA w 2 (Sax w l) := rfl
  rw [e1, e2]
  simp [hv]
  ring

lemma out_Icc (H : AxisOK w) {l : ℝ}
    (hl : l ∉ Set.Icc (lamA w (-1)) (lamA w 1)) : 1 ≤ Sax w l ^ 2 := by
  by_contra h; push_neg at h
  have h1 : -1 < Sax w l := by nlinarith
  have h2 : Sax w l < 1 := by nlinarith
  have a1 := (lamA_bij H).1 h1
  have a2 := (lamA_bij H).1 h2
  rw [lamA_Sax H] at a1 a2
  exact hl ⟨a1.le, a2.le⟩

theorem ΓW_anec (H : AxisOK w) :
    Integrable (along (Ein (pull (cmet (w)) φW)) (ΓW w)) ∧
      anec (Ein (pull (cmet (w)) φW)) (ΓW w) < 0 := by
  have HP := pullOK_W H.plane.smooth
  have hEin : Ein (pull (cmet (w)) φW) = pullS (Ein (cmet (w))) φW := by
    funext y i j; exact ein_pull HP y i j
  have hal : along (Ein (pull (cmet (w)) φW)) (ΓW w)
      = fun l => (-(2 * jA w 2 (Sax w l)) + 4 * jA w 1 (Sax w l) ^ 2) * Sd w l ^ 2
        - 2 * jA w 1 (Sax w l) ^ 2 * Sd w l ^ 2 := by
    funext l
    rw [hEin, along_pull φW_contDiff _ (fun i => (ΓW_diff H l i).1),
      show (fun s => φW (ΓW w s)) = fun l => Pax (Sax w l) from funext fun l => φW_ΓW w l,
      along_ax H]
    ring
  have hSc := Sax_cont H
  have hSd := Sd_cont H
  have j1c : Continuous (fun l => jA w 1 (Sax w l)) := (jA_cont H.plane 1).comp hSc
  have j2c : Continuous (fun l => jA w 2 (Sax w l)) := (jA_cont H.plane 2).comp hSc
  -- the three pieces
  have hD : ∀ l, HasDerivAt (fun l => -(2 * jA w 1 (Sax w l)) * Sd w l)
      ((-(2 * jA w 2 (Sax w l)) + 4 * jA w 1 (Sax w l) ^ 2) * Sd w l ^ 2) l := fun l => by
    have := (((hasDerivAt_jS H 1 l).const_mul 2).neg).mul (hasDerivAt_Sd H l)
    refine this.congr_deriv ?_
    simp only [Pi.neg_apply]
    ring
  have cD : Continuous (fun l => -(2 * jA w 1 (Sax w l)) * Sd w l) :=
    ((continuous_const.mul j1c).neg).mul hSd
  have cD' : Continuous (fun l => (-(2 * jA w 2 (Sax w l)) + 4 * jA w 1 (Sax w l) ^ 2)
      * Sd w l ^ 2) :=
    (((continuous_const.mul j2c).neg).add (continuous_const.mul (j1c.pow 2))).mul (hSd.pow 2)
  have cN : Continuous (fun l => 2 * jA w 1 (Sax w l) ^ 2 * Sd w l ^ 2) :=
    (continuous_const.mul (j1c.pow 2)).mul (hSd.pow 2)
  have sD : HasCompactSupport (fun l => -(2 * jA w 1 (Sax w l)) * Sd w l) :=
    HasCompactSupport.intro (K := Set.Icc (lamA w (-1)) (lamA w 1)) isCompact_Icc fun l hl => by
      simp [(H.out _ (out_Icc H hl)).1]
  have sD' : HasCompactSupport (fun l => (-(2 * jA w 2 (Sax w l))
      + 4 * jA w 1 (Sax w l) ^ 2) * Sd w l ^ 2) :=
    HasCompactSupport.intro (K := Set.Icc (lamA w (-1)) (lamA w 1)) isCompact_Icc fun l hl => by
      simp [(H.out _ (out_Icc H hl)).1, (H.out _ (out_Icc H hl)).2]
  have sN : HasCompactSupport (fun l => 2 * jA w 1 (Sax w l) ^ 2 * Sd w l ^ 2) :=
    HasCompactSupport.intro (K := Set.Icc (lamA w (-1)) (lamA w 1)) isCompact_Icc fun l hl => by
      simp [(H.out _ (out_Icc H hl)).1]
  have iD := cD.integrable_of_hasCompactSupport (μ := volume) sD
  have iD' := cD'.integrable_of_hasCompactSupport (μ := volume) sD'
  have iN := cN.integrable_of_hasCompactSupport (μ := volume) sN
  have zD : ∫ l, (-(2 * jA w 2 (Sax w l)) + 4 * jA w 1 (Sax w l) ^ 2) * Sd w l ^ 2 = 0 :=
    integral_eq_zero_of_hasDerivAt_of_integrable hD iD' iD
  -- positivity of the negative part
  obtain ⟨s0, hs0⟩ := H.nz
  have pN : 0 < ∫ l, 2 * jA w 1 (Sax w l) ^ 2 * Sd w l ^ 2 := by
    refine cN.integral_pos_of_hasCompactSupport_nonneg_nonzero sN (fun l => by positivity)
      (x := lamA w s0) ?_
    rw [Sax_lamA H]
    have h2 := Sd_pos w (lamA w s0)
    positivity
  refine ⟨by rw [hal]; exact iD'.sub iN, ?_⟩
  unfold anec
  rw [hal, integral_sub iD' iN, zD]
  linarith
end Axis


/-! ### R9. Stress tensors under a chart map; symmetry; the classical part of the witness -/

section Pull
variable {φ : Pt → Pt} {h : Metric}

lemma stress_pull (H : PullOK h φ) {X : Stress} (hX : ∀ a b, ContDiff ℝ ∞ (fun p => X p a b))
    (hsym : ∀ p a b, X p a b = X p b a) (hcons : ∀ p b, divS h X p b = 0) :
    IsStressTensor (pull h φ) (pullS X φ) where
  smooth := contDiff_pullS H.smooth hX
  symm := fun x i j => by
    simp only [pullS, Fin.sum_univ_four]
    rw [hsym _ 1 0, hsym _ 2 0, hsym _ 3 0, hsym _ 2 1, hsym _ 3 1, hsym _ 3 2]
    ring
  conserved := fun x b => by
    rw [divS_pull H hX]
    simp [hcons]

end Pull

lemma divS_lin {g : Metric} {S1 S2 S3 : Stress} (c1 c2 c3 : ℝ)
    (h1 : ∀ a b, ContDiff ℝ ∞ (fun p => S1 p a b)) (h2 : ∀ a b, ContDiff ℝ ∞ (fun p => S2 p a b))
    (h3 : ∀ a b, ContDiff ℝ ∞ (fun p => S3 p a b)) (x : Pt) (b : Fin 4) :
    divS g (fun p i j => c1 * S1 p i j + c2 * S2 p i j + c3 * S3 p i j) x b
      = c1 * divS g S1 x b + c2 * divS g S2 x b + c3 * divS g S3 x b := by
  have hpd : ∀ c a b, pd c (fun y => c1 * S1 y a b + c2 * S2 y a b + c3 * S3 y a b) x
      = c1 * pd c (fun y => S1 y a b) x + c2 * pd c (fun y => S2 y a b) x
        + c3 * pd c (fun y => S3 y a b) x := by
    intro c a b
    have d1 := cd_diff (h1 a b) x
    have d2 := cd_diff (h2 a b) x
    have d3 := cd_diff (h3 a b) x
    rw [pd_add (F := fun y => c1 * S1 y a b + c2 * S2 y a b) (G := fun y => c3 * S3 y a b)
      ((d1.const_mul c1).add (d2.const_mul c2)) (d3.const_mul c3),
      pd_add (F := fun y => c1 * S1 y a b) (G := fun y => c2 * S2 y a b)
      (d1.const_mul c1) (d2.const_mul c2), pd_const_mul _ d1, pd_const_mul _ d2,
      pd_const_mul _ d3]
  simp only [divS, hpd, Fin.sum_univ_four]
  ring

section Conf
variable {w : Pt → ℝ}

lemma ric_cmet_symm (hw : ContDiff ℝ ∞ w) (p : Pt) (b d : Fin 4) :
    Ric (cmet w) p b d = Ric (cmet w) p d b := by
  rw [ric_cmet hw, ric_cmet hw, pd_comm hw b d]
  by_cases h : b = d
  · subst h; ring
  · simp [h, Ne.symm h]; ring

lemma cmet_det_ne (p : Pt) : (cmet w p).det ≠ 0 := (cmet_det_unit p).ne_zero

lemma hess_cmet_symm (hw : ContDiff ℝ ∞ w) {f : Pt → ℝ} (hf : ContDiff ℝ ∞ f) (p : Pt)
    (i j : Fin 4) : hess (cmet w) f p i j = hess (cmet w) f p j i := by
  rw [hess_cmet hw, hess_cmet hw, pd_comm hf i j]
  by_cases h : i = j
  · subst h; ring
  · simp [h, Ne.symm h]; ring

lemma ein_cmet_symm (hw : ContDiff ℝ ∞ w) (p : Pt) (i j : Fin 4) :
    Ein (cmet w) p i j = Ein (cmet w) p j i := by
  simp only [Ein, ric_cmet_symm hw p i j, cmet_symm p i j]

lemma h1_cmet_symm (hw : ContDiff ℝ ∞ w) (p : Pt) (i j : Fin 4) :
    H1 (cmet w) p i j = H1 (cmet w) p j i := by
  have hs : ContDiff ℝ ∞ (scal (cmet w)) := contDiff_scal (cmet_smooth hw) cmet_det_ne
  simp only [H1, ric_cmet_symm hw p i j, cmet_symm p i j, hess_cmet_symm hw hs p i j]

lemma h3_cmet_symm (hw : ContDiff ℝ ∞ w) (p : Pt) (i j : Fin 4) :
    H3 (cmet w) p i j = H3 (cmet w) p j i := by
  have e : (∑ c, ∑ e, (cmet w p)⁻¹ c e * Ric (cmet w) p i c * Ric (cmet w) p e j)
      = ∑ c, ∑ e, (cmet w p)⁻¹ c e * Ric (cmet w) p j c * Ric (cmet w) p e i := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun e _ => ?_
    rw [ric_cmet_symm hw p i e, ric_cmet_symm hw p c j, cmet_inv_apply, cmet_inv_apply]
    by_cases h : e = c
    · subst h; ring
    · simp [h, Ne.symm h]
  simp only [H3, e, ric_cmet_symm hw p i j, cmet_symm p i j]

end Conf

/-- The chart only sees the region where either `f` vanishes or `e^x < 2`. -/
lemma region_W (y : Pt) : 1 ≤ (φW y 0 + φW y 1) ^ 2 ∨
    ((φW y 0 + φW y 1) ^ 2 < 1 ∧ exp (φW y 2) < 2) := by
  rw [φW_s, φW_x]
  rcases le_or_gt 1 ((y 1) ^ 2) with h | h
  · exact Or.inl h
  · refine Or.inr ⟨h, ?_⟩
    have h1 := one_sub_Xc y
    have h2 : 0 < (1 + cutQ (y 1) * exp (y 2))⁻¹ := inv_pos.2 (Xc_den_pos y)
    rw [cutQ_half h] at h1 h2
    linarith


/-! ## D1. The de Sitter wave `U = κ cosh (x + φ(t + z))`, `w = -ln U`: jets -/

lemma tanh_hasDerivAt (X : ℝ) : HasDerivAt Real.tanh (1 - Real.tanh X ^ 2) X := by
  have hc := (Real.cosh_pos X).ne'
  have h := (Real.hasDerivAt_sinh X).div (Real.hasDerivAt_cosh X) hc
  have e : Real.tanh = fun y => Real.sinh y / Real.cosh y := funext Real.tanh_eq_sinh_div_cosh
  rw [e]
  refine h.congr_deriv ?_
  simp only
  have := Real.cosh_sq X
  field_simp

lemma tanh_contDiff : ContDiff ℝ ∞ Real.tanh := by
  have e : Real.tanh = fun y => Real.sinh y / Real.cosh y := funext Real.tanh_eq_sinh_div_cosh
  rw [e]
  exact Real.contDiff_sinh.div Real.contDiff_cosh (fun x => (Real.cosh_pos x).ne')

/-- `W(X) = -ln (κ cosh X)`. -/
def Wc (κ : ℝ) (X : ℝ) : ℝ := -Real.log (κ * Real.cosh X)

lemma Wc_contDiff {κ : ℝ} (hκ : 0 < κ) : ContDiff ℝ ∞ (Wc κ) :=
  ((contDiff_const.mul Real.contDiff_cosh).log
    (fun X => (mul_pos hκ (Real.cosh_pos X)).ne')).neg

lemma Wc_hasDerivAt {κ : ℝ} (hκ : 0 < κ) (X : ℝ) : HasDerivAt (Wc κ) (-Real.tanh X) X := by
  have h := (((Real.hasDerivAt_cosh X).const_mul κ).log
    (mul_pos hκ (Real.cosh_pos X)).ne').neg
  refine h.congr_deriv ?_
  rw [Real.tanh_eq_sinh_div_cosh]
  have := (Real.cosh_pos X).ne'
  field_simp

lemma iterW1 {κ : ℝ} (hκ : 0 < κ) : iteratedDeriv 1 (Wc κ) = fun X => -Real.tanh X := by
  rw [iteratedDeriv_one]; exact funext fun X => (Wc_hasDerivAt hκ X).deriv

lemma iterW2 {κ : ℝ} (hκ : 0 < κ) :
    iteratedDeriv 2 (Wc κ) = fun X => Real.tanh X ^ 2 - 1 := by
  rw [iteratedDeriv_succ, iterW1 hκ]
  funext X
  refine ((tanh_hasDerivAt X).neg).deriv.trans ?_
  ring

lemma iterW3 {κ : ℝ} (hκ : 0 < κ) :
    iteratedDeriv 3 (Wc κ) = fun X => 2 * Real.tanh X - 2 * Real.tanh X ^ 3 := by
  rw [iteratedDeriv_succ, iterW2 hκ]
  funext X
  refine (((tanh_hasDerivAt X).pow 2).sub_const 1).deriv.trans ?_
  simp; ring

lemma iterW4 {κ : ℝ} (hκ : 0 < κ) :
    iteratedDeriv 4 (Wc κ) = fun X => 2 - 8 * Real.tanh X ^ 2 + 6 * Real.tanh X ^ 4 := by
  rw [iteratedDeriv_succ, iterW3 hκ]
  funext X
  refine (((tanh_hasDerivAt X).const_mul 2).sub (((tanh_hasDerivAt X).pow 3).const_mul 2)).deriv.trans ?_
  simp; ring

/-- `X(p) = x + φ(t + z)`. -/
def Xf (φ : ℝ → ℝ) (p : Pt) : ℝ := p 2 + φ (p 0 + p 1)

/-- The conformal factor `w = W ∘ X`. -/
def wD (κ : ℝ) (φ : ℝ → ℝ) (p : Pt) : ℝ := Wc κ (Xf φ p)

def Wn (κ : ℝ) (φ : ℝ → ℝ) (k : ℕ) (p : Pt) : ℝ := iteratedDeriv k (Wc κ) (Xf φ p)
def Fn (φ : ℝ → ℝ) (i : ℕ) (p : Pt) : ℝ := iteratedDeriv i φ (p 0 + p 1)

lemma hasDerivAt_iter' {f : ℝ → ℝ} (hf : ContDiff ℝ ∞ f) (m : ℕ) (s : ℝ) :
    HasDerivAt (iteratedDeriv m f) (iteratedDeriv (m + 1) f s) s := by
  rw [iteratedDeriv_succ]
  have := ((hf.iterate_deriv m).differentiable (by simp)) s
  rw [← iteratedDeriv_eq_iterate] at this
  exact this.hasDerivAt

section DS
variable {κ : ℝ} {φ : ℝ → ℝ}

lemma Xf_contDiff (hφ : ContDiff ℝ ∞ φ) : ContDiff ℝ ∞ (Xf φ) :=
  (cd_coord 2).add (hφ.comp ((cd_coord 0).add (cd_coord 1)))

lemma iter_contDiff {G : ℝ → ℝ} (hG : ContDiff ℝ ∞ G) (k : ℕ) :
    ContDiff ℝ ∞ (iteratedDeriv k G) := by
  rw [iteratedDeriv_eq_iterate]; exact hG.iterate_deriv k

lemma pd_Xf (hφ : ContDiff ℝ ∞ φ) (μ : Fin 4) (p : Pt) :
    pd μ (Xf φ) p = (if μ.val ≤ 1 then Fn φ 1 p else if μ.val = 2 then 1 else 0) := by
  have dA : DifferentiableAt ℝ (fun q : Pt => q 2) p := cd_diff (cd_coord 2) p
  have dB : DifferentiableAt ℝ (fun q : Pt => φ (q 0 + q 1)) p :=
    cd_diff (hφ.comp ((cd_coord 0).add (cd_coord 1))) p
  show pd μ (fun q => q 2 + φ (q 0 + q 1)) p = _
  rw [pd_add (F := fun q : Pt => q 2) (G := fun q : Pt => φ (q 0 + q 1)) dA dB μ,
    pd_fs (A := φ) ((hφ.differentiable (by simp)) (p 0 + p 1)).hasDerivAt, pd_coord']
  unfold Fn
  fin_cases μ <;> simp [iteratedDeriv_one]

lemma pd_comp_real {G : ℝ → ℝ} (hG : ContDiff ℝ ∞ G) {F : Pt → ℝ} (hF : ContDiff ℝ ∞ F)
    (μ : Fin 4) (p : Pt) : pd μ (fun q => G (F q)) p = deriv G (F p) * pd μ F p := by
  have h := hasDerivAt_line (cd_diff hF p) μ
  have h2 := ((hG.differentiable (by simp)) (F p)).hasDerivAt
  have h2' : HasDerivAt G (deriv G (F p)) (F (Function.update p μ (p μ))) := by
    rw [Function.update_eq_self]; exact h2
  show deriv (fun s => G (F (Function.update p μ s))) (p μ) = _
  exact (h2'.comp (p μ) h).deriv

lemma pd_Wn (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (k : ℕ) (μ : Fin 4) (p : Pt) :
    pd μ (Wn κ φ k) p
      = Wn κ φ (k + 1) p * (if μ.val ≤ 1 then Fn φ 1 p else if μ.val = 2 then 1 else 0) := by
  show pd μ (fun q => iteratedDeriv k (Wc κ) (Xf φ q)) p = _
  rw [pd_comp_real (iter_contDiff (Wc_contDiff hκ) k) (Xf_contDiff hφ), pd_Xf hφ,
    ← iteratedDeriv_succ]
  rfl

lemma pd_Fn (hφ : ContDiff ℝ ∞ φ) (i : ℕ) (μ : Fin 4) (p : Pt) :
    pd μ (Fn φ i) p = if μ.val ≤ 1 then Fn φ (i + 1) p else 0 := by
  show pd μ (fun q => iteratedDeriv i φ (q 0 + q 1)) p = _
  rw [pd_fs (hasDerivAt_iter' hφ i (p 0 + p 1))]
  rfl

lemma Wn_contDiff (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (k : ℕ) : ContDiff ℝ ∞ (Wn κ φ k) :=
  (iter_contDiff (Wc_contDiff hκ) k).comp (Xf_contDiff hφ)

lemma Fn_contDiff (hφ : ContDiff ℝ ∞ φ) (i : ℕ) : ContDiff ℝ ∞ (Fn φ i) :=
  (iter_contDiff hφ i).comp ((cd_coord 0).add (cd_coord 1))

end DS

/-- Polynomial expressions in `W^{(k)}(X)` and `φ^{(i)}(t + z)`. -/
inductive PE : Type
  | c (r : ℝ)
  | W (k : ℕ)
  | F (i : ℕ)
  | add (a b : PE)
  | mul (a b : PE)

namespace PE

def ev (κ : ℝ) (φ : ℝ → ℝ) : PE → Pt → ℝ
  | c r => fun _ => r
  | W k => Wn κ φ k
  | F i => Fn φ i
  | add a b => fun p => ev κ φ a p + ev κ φ b p
  | mul a b => fun p => ev κ φ a p * ev κ φ b p

def dX (μ : Fin 4) : PE := if μ.val ≤ 1 then F 1 else if μ.val = 2 then c 1 else c 0

def d (μ : Fin 4) : PE → PE
  | c _ => c 0
  | W k => mul (W (k + 1)) (dX μ)
  | F i => if μ.val ≤ 1 then F (i + 1) else c 0
  | add a b => add (d μ a) (d μ b)
  | mul a b => add (mul (d μ a) b) (mul a (d μ b))

end PE

section DS2
variable {κ : ℝ} {φ : ℝ → ℝ}
open PE

lemma PE_contDiff (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) : ∀ a : PE, ContDiff ℝ ∞ (PE.ev κ φ a)
  | c r => contDiff_const
  | W k => Wn_contDiff hκ hφ k
  | F i => Fn_contDiff hφ i
  | add a b => (PE_contDiff hκ hφ a).add (PE_contDiff hκ hφ b)
  | mul a b => (PE_contDiff hκ hφ a).mul (PE_contDiff hκ hφ b)

lemma pd_PE (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (μ : Fin 4) (p : Pt) :
    ∀ a : PE, pd μ (PE.ev κ φ a) p = PE.ev κ φ (PE.d μ a) p
  | c r => by simp [PE.ev, PE.d]
  | W k => by
      rw [show PE.ev κ φ (W k) = Wn κ φ k from rfl, pd_Wn hκ hφ]
      simp only [PE.d, PE.ev, dX]; split_ifs <;> simp [PE.ev]
  | F i => by
      rw [show PE.ev κ φ (F i) = Fn φ i from rfl, pd_Fn hφ]
      unfold PE.d; split_ifs <;> simp [PE.ev]
  | add a b => by
      show pd μ (fun p => PE.ev κ φ a p + PE.ev κ φ b p) p = _
      rw [pd_add (cd_diff (PE_contDiff hκ hφ a) p) (cd_diff (PE_contDiff hκ hφ b) p),
        pd_PE hκ hφ μ p a, pd_PE hκ hφ μ p b]; rfl
  | mul a b => by
      show pd μ (fun p => PE.ev κ φ a p * PE.ev κ φ b p) p = _
      rw [pd_mul (cd_diff (PE_contDiff hκ hφ a) p) (cd_diff (PE_contDiff hκ hφ b) p),
        pd_PE hκ hφ μ p a, pd_PE hκ hφ μ p b]; rfl

lemma pd_PE_fun (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (μ : Fin 4) (a : PE) :
    pd μ (PE.ev κ φ a) = PE.ev κ φ (PE.d μ a) := funext fun p => pd_PE hκ hφ μ p a

lemma iter_pd_PE (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (μ : Fin 4) :
    ∀ (n : ℕ) (a : PE), (pd μ)^[n] (PE.ev κ φ a) = PE.ev κ φ ((PE.d μ)^[n] a)
  | 0, a => rfl
  | n + 1, a => by
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', iter_pd_PE hκ hφ μ n a,
        pd_PE_fun hκ hφ]

lemma wD_eq : wD κ φ = PE.ev κ φ (W 0) := by
  funext p; simp [wD, PE.ev, Wn]

/-- The jets of `w` as polynomial expressions. -/
def jetP (m n : ℕ) : PE := (PE.d 0)^[m] ((PE.d 2)^[n] (W 0))

lemma Jg_wD (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (m n : ℕ) :
    Jg (wD κ φ) m n = PE.ev κ φ (jetP m n) := by
  unfold Jg jetP
  rw [wD_eq, iter_pd_PE hκ hφ 2, iter_pd_PE hκ hφ 0]

lemma wD_contDiff (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) : ContDiff ℝ ∞ (wD κ φ) := by
  rw [wD_eq]; exact PE_contDiff hκ hφ _

lemma planeW_D (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) : PlaneW (wD κ φ) where
  smooth := wD_contDiff hκ hφ
  d1 := by rw [wD_eq, pd_PE_fun hκ hφ, pd_PE_fun hκ hφ]; rfl
  d3 := by
    rw [wD_eq, pd_PE_fun hκ hφ]
    funext p; simp [PE.d, PE.ev, dX]

/-- Values of `W^{(k)}` in terms of `T = tanh X`. -/
lemma Wn_vals (hκ : 0 < κ) (p : Pt) :
    Wn κ φ 1 p = -Real.tanh (Xf φ p) ∧ Wn κ φ 2 p = Real.tanh (Xf φ p) ^ 2 - 1 ∧
    Wn κ φ 3 p = 2 * Real.tanh (Xf φ p) - 2 * Real.tanh (Xf φ p) ^ 3 ∧
    Wn κ φ 4 p = 2 - 8 * Real.tanh (Xf φ p) ^ 2 + 6 * Real.tanh (Xf φ p) ^ 4 := by
  unfold Wn
  rw [iterW1 hκ, iterW2 hκ, iterW3 hκ, iterW4 hκ]
  exact ⟨rfl, rfl, rfl, rfl⟩

lemma exp_wD (hκ : 0 < κ) (p : Pt) :
    Real.exp (-(2 * wD κ φ p)) * (1 - Real.tanh (Xf φ p) ^ 2) = κ ^ 2 := by
  have hc := Real.cosh_pos (Xf φ p)
  have hpos : 0 < κ * Real.cosh (Xf φ p) := mul_pos hκ hc
  have e : Real.exp (-(2 * wD κ φ p)) = (κ * Real.cosh (Xf φ p)) ^ 2 := by
    rw [show -(2 * wD κ φ p) = Real.log (κ * Real.cosh (Xf φ p)) * 2 by unfold wD Wc; ring,
      Real.exp_mul, Real.exp_log hpos]
    norm_cast
  rw [e, Real.tanh_eq_sinh_div_cosh]
  have := Real.cosh_sq (Xf φ p)
  field_simp
  linarith

end DS2


/-! ## D2. Jet table, components of the classical part, WEC -/

section DS3
variable {κ : ℝ} {φ : ℝ → ℝ}
open JE

lemma jets_D (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    Jg (wD κ φ) 0 1 p = (-Real.tanh (Xf φ p)) ∧
    Jg (wD κ φ) 0 2 p = (Real.tanh (Xf φ p)^2 - 1) ∧
    Jg (wD κ φ) 0 3 p = (2*Real.tanh (Xf φ p) - 2*Real.tanh (Xf φ p)^3) ∧
    Jg (wD κ φ) 0 4 p = (2 - 8*Real.tanh (Xf φ p)^2 + 6*Real.tanh (Xf φ p)^4) ∧
    Jg (wD κ φ) 1 0 p = (-Real.tanh (Xf φ p))*Fn φ 1 p ∧
    Jg (wD κ φ) 1 1 p = (Real.tanh (Xf φ p)^2 - 1)*Fn φ 1 p ∧
    Jg (wD κ φ) 1 2 p = (2*Real.tanh (Xf φ p) - 2*Real.tanh (Xf φ p)^3)*Fn φ 1 p ∧
    Jg (wD κ φ) 1 3 p = (2 - 8*Real.tanh (Xf φ p)^2 + 6*Real.tanh (Xf φ p)^4)*Fn φ 1 p ∧
    Jg (wD κ φ) 2 0 p = (Real.tanh (Xf φ p)^2 - 1)*Fn φ 1 p^2 + (-Real.tanh (Xf φ p))*Fn φ 2 p ∧
    Jg (wD κ φ) 2 1 p = (2*Real.tanh (Xf φ p) - 2*Real.tanh (Xf φ p)^3)*Fn φ 1 p^2 + (Real.tanh (Xf φ p)^2 - 1)*Fn φ 2 p ∧
    Jg (wD κ φ) 2 2 p = (2 - 8*Real.tanh (Xf φ p)^2 + 6*Real.tanh (Xf φ p)^4)*Fn φ 1 p^2 + (2*Real.tanh (Xf φ p) - 2*Real.tanh (Xf φ p)^3)*Fn φ 2 p ∧
    Jg (wD κ φ) 3 0 p = (2*Real.tanh (Xf φ p) - 2*Real.tanh (Xf φ p)^3)*Fn φ 1 p^3 + 3*(Real.tanh (Xf φ p)^2 - 1)*Fn φ 1 p*Fn φ 2 p + (-Real.tanh (Xf φ p))*Fn φ 3 p ∧
    Jg (wD κ φ) 3 1 p = (2 - 8*Real.tanh (Xf φ p)^2 + 6*Real.tanh (Xf φ p)^4)*Fn φ 1 p^3 + 3*(2*Real.tanh (Xf φ p) - 2*Real.tanh (Xf φ p)^3)*Fn φ 1 p*Fn φ 2 p + (Real.tanh (Xf φ p)^2 - 1)*Fn φ 3 p ∧
    Jg (wD κ φ) 4 0 p = (2 - 8*Real.tanh (Xf φ p)^2 + 6*Real.tanh (Xf φ p)^4)*Fn φ 1 p^4 + 6*(2*Real.tanh (Xf φ p) - 2*Real.tanh (Xf φ p)^3)*Fn φ 1 p^2*Fn φ 2 p + (Real.tanh (Xf φ p)^2 - 1)*(3*Fn φ 2 p^2 + 4*Fn φ 1 p*Fn φ 3 p) + (-Real.tanh (Xf φ p))*Fn φ 4 p := by
  obtain ⟨w1, w2, w3, w4⟩ := Wn_vals (φ := φ) hκ p
  simp only [Jg_wD hκ hφ, jetP, Function.iterate_succ, Function.iterate_zero, Function.comp_apply,
    id, PE.d, PE.dX, PE.ev, Fin.isValue, Fin.val_zero, Fin.val_two, zero_le, le_refl,
    Nat.reduceLeDiff, ↓reduceIte, w1, w2, w3, w4]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> first | trivial | ring

end DS3


section DS4
variable {κ : ℝ} {φ : ℝ → ℝ}
open JE
lemma fv0 : ((0 : Fin 4).val ≤ 1) = True := by decide
lemma fv1 : ((1 : Fin 4).val ≤ 1) = True := by decide
lemma fv2 : ((2 : Fin 4).val ≤ 1) = False := by decide
lemma fv3 : ((3 : Fin 4).val ≤ 1) = False := by decide
lemma fw2 : ((2 : Fin 4).val = 2) = True := by decide
lemma fw3 : ((3 : Fin 4).val = 2) = False := by decide
lemma ηd0 : ηd 0 = -1 := rfl
lemma ηd1 : ηd 1 = 1 := rfl
lemma ηd2 : ηd 2 = 1 := rfl
lemma ηd3 : ηd 3 = 1 := rfl
lemma fe01 : ((0 : Fin 4) = 1) = False := by decide
lemma fe02 : ((0 : Fin 4) = 2) = False := by decide
lemma fe03 : ((0 : Fin 4) = 3) = False := by decide
lemma fe10 : ((1 : Fin 4) = 0) = False := by decide
lemma fe12 : ((1 : Fin 4) = 2) = False := by decide
lemma fe13 : ((1 : Fin 4) = 3) = False := by decide
lemma fe20 : ((2 : Fin 4) = 0) = False := by decide
lemma fe21 : ((2 : Fin 4) = 1) = False := by decide
lemma fe23 : ((2 : Fin 4) = 3) = False := by decide
lemma fe30 : ((3 : Fin 4) = 0) = False := by decide
lemma fe31 : ((3 : Fin 4) = 1) = False := by decide
lemma fe32 : ((3 : Fin 4) = 2) = False := by decide

/-- `ℓ = φ' ds + dx`. -/
def ellD (φ : ℝ → ℝ) (p : Pt) : Fin 4 → ℝ := ![Fn φ 1 p, Fn φ 1 p, 1, 0]

/-- Coefficient of `ℓ ⊗ ℓ`. -/
def ND (κ : ℝ) (φ : ℝ → ℝ) (α β : ℝ) (p : Pt) : ℝ :=
  -2 * ((6 * α - 2 * β) * Real.exp (-(2 * wD κ φ p)) - 6 * α * κ ^ 2)

/-- Coefficient of `η`. -/
def LD (κ : ℝ) (φ : ℝ → ℝ) (α β : ℝ) (p : Pt) : ℝ :=
  (3 * α - β) * Real.exp (-(2 * wD κ φ p)) + (2 * α - 2 * β) * κ ^ 2 + 1
    + 3 * (β * κ ^ 2 - 1) * (1 - Real.tanh (Xf φ p) ^ 2)

lemma ellD0 (p : Pt) : ellD φ p 0 = Fn φ 1 p := rfl
lemma ellD1 (p : Pt) : ellD φ p 1 = Fn φ 1 p := rfl
lemma ellD2 (p : Pt) : ellD φ p 2 = 1 := rfl
lemma ellD3 (p : Pt) : ellD φ p 3 = 0 := rfl

lemma v_einE_00 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (einE 0 0) p = 2*Fn φ 1 p^2 + 2*Fn φ 2 p*Real.tanh (Xf φ p) - 3*Real.tanh (Xf φ p)^2 + 2 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h1E_00 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h1E 0 0) p = -24*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p^2*Real.tanh (Xf φ p)^2 - 48*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p^2 + 48*Real.exp (-(2 * wD κ φ p))*Fn φ 2 p*Real.tanh (Xf φ p)^3 - 48*Real.exp (-(2 * wD κ φ p))*Fn φ 2 p*Real.tanh (Xf φ p) + 12*Real.exp (-(2 * wD κ φ p))*Real.tanh (Xf φ p)^2 - 30*Real.exp (-(2 * wD κ φ p)) := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h3E_00 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h3E 0 0) p = 4*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p^2*Real.tanh (Xf φ p)^2 + 4*Real.exp (-(2 * wD κ φ p))*Fn φ 2 p*Real.tanh (Xf φ p)^3 - 4*Real.exp (-(2 * wD κ φ p))*Fn φ 2 p*Real.tanh (Xf φ p) - 3*Real.exp (-(2 * wD κ φ p))*Real.tanh (Xf φ p)^4 + 4*Real.exp (-(2 * wD κ φ p))*Real.tanh (Xf φ p)^2 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma sD_00 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) {α β : ℝ} (hr : (4 * α + 2 * β) * κ ^ 2 = 1)
    (p : Pt) :
    ev (wD κ φ) (einE 0 0) p + α / 6 * ev (wD κ φ) (h1E 0 0) p + β * ev (wD κ φ) (h3E 0 0) p
      = ND κ φ α β p * ellD φ p 0 * ellD φ p 0 + LD κ φ α β p * δη 0 0 := by
  have r1 := exp_wD (φ := φ) hκ p
  rw [v_einE_00 hκ hφ, v_h1E_00 hκ hφ, v_h3E_00 hκ hφ]
  simp only [ND, LD, ellD0, ellD1, ellD2, ellD3, δη, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12, fe13, fe20, fe21,
    fe23, fe30, fe31, fe32, if_true, if_false, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons]
  linear_combination (4*Fn φ 1 p^2*α - 4*Fn φ 1 p^2*β - 8*Fn φ 2 p*Real.tanh (Xf φ p)*α - 4*Fn φ 2 p*Real.tanh (Xf φ p)*β + 3*Real.tanh (Xf φ p)^2*β - 2*α - β) * r1 + (-2*Fn φ 1 p^2 - 2*Fn φ 2 p*Real.tanh (Xf φ p)) * hr

lemma v_einE_01 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (einE 0 1) p = 2*Fn φ 1 p^2 + 2*Fn φ 2 p*Real.tanh (Xf φ p) := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h1E_01 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h1E 0 1) p = -24*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p^2*Real.tanh (Xf φ p)^2 - 48*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p^2 + 48*Real.exp (-(2 * wD κ φ p))*Fn φ 2 p*Real.tanh (Xf φ p)^3 - 48*Real.exp (-(2 * wD κ φ p))*Fn φ 2 p*Real.tanh (Xf φ p) := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h3E_01 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h3E 0 1) p = 4*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p^2*Real.tanh (Xf φ p)^2 + 4*Real.exp (-(2 * wD κ φ p))*Fn φ 2 p*Real.tanh (Xf φ p)^3 - 4*Real.exp (-(2 * wD κ φ p))*Fn φ 2 p*Real.tanh (Xf φ p) := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma sD_01 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) {α β : ℝ} (hr : (4 * α + 2 * β) * κ ^ 2 = 1)
    (p : Pt) :
    ev (wD κ φ) (einE 0 1) p + α / 6 * ev (wD κ φ) (h1E 0 1) p + β * ev (wD κ φ) (h3E 0 1) p
      = ND κ φ α β p * ellD φ p 0 * ellD φ p 1 + LD κ φ α β p * δη 0 1 := by
  have r1 := exp_wD (φ := φ) hκ p
  rw [v_einE_01 hκ hφ, v_h1E_01 hκ hφ, v_h3E_01 hκ hφ]
  simp only [ND, LD, ellD0, ellD1, ellD2, ellD3, δη, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12, fe13, fe20, fe21,
    fe23, fe30, fe31, fe32, if_true, if_false, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons]
  linear_combination (4*Fn φ 1 p^2*α - 4*Fn φ 1 p^2*β - 8*Fn φ 2 p*Real.tanh (Xf φ p)*α - 4*Fn φ 2 p*Real.tanh (Xf φ p)*β) * r1 + (-2*Fn φ 1 p^2 - 2*Fn φ 2 p*Real.tanh (Xf φ p)) * hr

lemma v_einE_02 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (einE 0 2) p = 2*Fn φ 1 p := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h1E_02 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h1E 0 2) p = -24*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p*Real.tanh (Xf φ p)^2 - 48*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h3E_02 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h3E 0 2) p = 4*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p*Real.tanh (Xf φ p)^2 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma sD_02 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) {α β : ℝ} (hr : (4 * α + 2 * β) * κ ^ 2 = 1)
    (p : Pt) :
    ev (wD κ φ) (einE 0 2) p + α / 6 * ev (wD κ φ) (h1E 0 2) p + β * ev (wD κ φ) (h3E 0 2) p
      = ND κ φ α β p * ellD φ p 0 * ellD φ p 2 + LD κ φ α β p * δη 0 2 := by
  have r1 := exp_wD (φ := φ) hκ p
  rw [v_einE_02 hκ hφ, v_h1E_02 hκ hφ, v_h3E_02 hκ hφ]
  simp only [ND, LD, ellD0, ellD1, ellD2, ellD3, δη, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12, fe13, fe20, fe21,
    fe23, fe30, fe31, fe32, if_true, if_false, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons]
  linear_combination (4*Fn φ 1 p*α - 4*Fn φ 1 p*β) * r1 + (-2*Fn φ 1 p) * hr

lemma v_einE_03 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (einE 0 3) p = 0 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h1E_03 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h1E 0 3) p = 0 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h3E_03 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h3E 0 3) p = 0 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma sD_03 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) {α β : ℝ} (hr : (4 * α + 2 * β) * κ ^ 2 = 1)
    (p : Pt) :
    ev (wD κ φ) (einE 0 3) p + α / 6 * ev (wD κ φ) (h1E 0 3) p + β * ev (wD κ φ) (h3E 0 3) p
      = ND κ φ α β p * ellD φ p 0 * ellD φ p 3 + LD κ φ α β p * δη 0 3 := by
  have r1 := exp_wD (φ := φ) hκ p
  rw [v_einE_03 hκ hφ, v_h1E_03 hκ hφ, v_h3E_03 hκ hφ]
  simp only [ND, LD, ellD0, ellD1, ellD2, ellD3, δη, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12, fe13, fe20, fe21,
    fe23, fe30, fe31, fe32, if_true, if_false, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons]
  linear_combination (0) * r1 + (0) * hr

lemma v_einE_11 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (einE 1 1) p = 2*Fn φ 1 p^2 + 2*Fn φ 2 p*Real.tanh (Xf φ p) + 3*Real.tanh (Xf φ p)^2 - 2 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h1E_11 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h1E 1 1) p = -24*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p^2*Real.tanh (Xf φ p)^2 - 48*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p^2 + 48*Real.exp (-(2 * wD κ φ p))*Fn φ 2 p*Real.tanh (Xf φ p)^3 - 48*Real.exp (-(2 * wD κ φ p))*Fn φ 2 p*Real.tanh (Xf φ p) - 12*Real.exp (-(2 * wD κ φ p))*Real.tanh (Xf φ p)^2 + 30*Real.exp (-(2 * wD κ φ p)) := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h3E_11 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h3E 1 1) p = 4*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p^2*Real.tanh (Xf φ p)^2 + 4*Real.exp (-(2 * wD κ φ p))*Fn φ 2 p*Real.tanh (Xf φ p)^3 - 4*Real.exp (-(2 * wD κ φ p))*Fn φ 2 p*Real.tanh (Xf φ p) + 3*Real.exp (-(2 * wD κ φ p))*Real.tanh (Xf φ p)^4 - 4*Real.exp (-(2 * wD κ φ p))*Real.tanh (Xf φ p)^2 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma sD_11 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) {α β : ℝ} (hr : (4 * α + 2 * β) * κ ^ 2 = 1)
    (p : Pt) :
    ev (wD κ φ) (einE 1 1) p + α / 6 * ev (wD κ φ) (h1E 1 1) p + β * ev (wD κ φ) (h3E 1 1) p
      = ND κ φ α β p * ellD φ p 1 * ellD φ p 1 + LD κ φ α β p * δη 1 1 := by
  have r1 := exp_wD (φ := φ) hκ p
  rw [v_einE_11 hκ hφ, v_h1E_11 hκ hφ, v_h3E_11 hκ hφ]
  simp only [ND, LD, ellD0, ellD1, ellD2, ellD3, δη, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12, fe13, fe20, fe21,
    fe23, fe30, fe31, fe32, if_true, if_false, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons]
  linear_combination (4*Fn φ 1 p^2*α - 4*Fn φ 1 p^2*β - 8*Fn φ 2 p*Real.tanh (Xf φ p)*α - 4*Fn φ 2 p*Real.tanh (Xf φ p)*β - 3*Real.tanh (Xf φ p)^2*β + 2*α + β) * r1 + (-2*Fn φ 1 p^2 - 2*Fn φ 2 p*Real.tanh (Xf φ p)) * hr

lemma v_einE_12 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (einE 1 2) p = 2*Fn φ 1 p := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h1E_12 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h1E 1 2) p = -24*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p*Real.tanh (Xf φ p)^2 - 48*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h3E_12 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h3E 1 2) p = 4*Real.exp (-(2 * wD κ φ p))*Fn φ 1 p*Real.tanh (Xf φ p)^2 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma sD_12 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) {α β : ℝ} (hr : (4 * α + 2 * β) * κ ^ 2 = 1)
    (p : Pt) :
    ev (wD κ φ) (einE 1 2) p + α / 6 * ev (wD κ φ) (h1E 1 2) p + β * ev (wD κ φ) (h3E 1 2) p
      = ND κ φ α β p * ellD φ p 1 * ellD φ p 2 + LD κ φ α β p * δη 1 2 := by
  have r1 := exp_wD (φ := φ) hκ p
  rw [v_einE_12 hκ hφ, v_h1E_12 hκ hφ, v_h3E_12 hκ hφ]
  simp only [ND, LD, ellD0, ellD1, ellD2, ellD3, δη, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12, fe13, fe20, fe21,
    fe23, fe30, fe31, fe32, if_true, if_false, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons]
  linear_combination (4*Fn φ 1 p*α - 4*Fn φ 1 p*β) * r1 + (-2*Fn φ 1 p) * hr

lemma v_einE_13 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (einE 1 3) p = 0 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h1E_13 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h1E 1 3) p = 0 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h3E_13 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h3E 1 3) p = 0 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma sD_13 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) {α β : ℝ} (hr : (4 * α + 2 * β) * κ ^ 2 = 1)
    (p : Pt) :
    ev (wD κ φ) (einE 1 3) p + α / 6 * ev (wD κ φ) (h1E 1 3) p + β * ev (wD κ φ) (h3E 1 3) p
      = ND κ φ α β p * ellD φ p 1 * ellD φ p 3 + LD κ φ α β p * δη 1 3 := by
  have r1 := exp_wD (φ := φ) hκ p
  rw [v_einE_13 hκ hφ, v_h1E_13 hκ hφ, v_h3E_13 hκ hφ]
  simp only [ND, LD, ellD0, ellD1, ellD2, ellD3, δη, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12, fe13, fe20, fe21,
    fe23, fe30, fe31, fe32, if_true, if_false, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons]
  linear_combination (0) * r1 + (0) * hr

lemma v_einE_22 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (einE 2 2) p = 3*Real.tanh (Xf φ p)^2 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h1E_22 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h1E 2 2) p = -36*Real.exp (-(2 * wD κ φ p))*Real.tanh (Xf φ p)^2 - 18*Real.exp (-(2 * wD κ φ p)) := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h3E_22 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h3E 2 2) p = 3*Real.exp (-(2 * wD κ φ p))*Real.tanh (Xf φ p)^4 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma sD_22 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) {α β : ℝ} (hr : (4 * α + 2 * β) * κ ^ 2 = 1)
    (p : Pt) :
    ev (wD κ φ) (einE 2 2) p + α / 6 * ev (wD κ φ) (h1E 2 2) p + β * ev (wD κ φ) (h3E 2 2) p
      = ND κ φ α β p * ellD φ p 2 * ellD φ p 2 + LD κ φ α β p * δη 2 2 := by
  have r1 := exp_wD (φ := φ) hκ p
  rw [v_einE_22 hκ hφ, v_h1E_22 hκ hφ, v_h3E_22 hκ hφ]
  simp only [ND, LD, ellD0, ellD1, ellD2, ellD3, δη, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12, fe13, fe20, fe21,
    fe23, fe30, fe31, fe32, if_true, if_false, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons]
  linear_combination (-3*Real.tanh (Xf φ p)^2*β + 6*α - 3*β) * r1 + (-2) * hr

lemma v_einE_23 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (einE 2 3) p = 0 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h1E_23 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h1E 2 3) p = 0 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h3E_23 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h3E 2 3) p = 0 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma sD_23 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) {α β : ℝ} (hr : (4 * α + 2 * β) * κ ^ 2 = 1)
    (p : Pt) :
    ev (wD κ φ) (einE 2 3) p + α / 6 * ev (wD κ φ) (h1E 2 3) p + β * ev (wD κ φ) (h3E 2 3) p
      = ND κ φ α β p * ellD φ p 2 * ellD φ p 3 + LD κ φ α β p * δη 2 3 := by
  have r1 := exp_wD (φ := φ) hκ p
  rw [v_einE_23 hκ hφ, v_h1E_23 hκ hφ, v_h3E_23 hκ hφ]
  simp only [ND, LD, ellD0, ellD1, ellD2, ellD3, δη, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12, fe13, fe20, fe21,
    fe23, fe30, fe31, fe32, if_true, if_false, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons]
  linear_combination (0) * r1 + (0) * hr

lemma v_einE_33 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (einE 3 3) p = 3*Real.tanh (Xf φ p)^2 - 2 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h1E_33 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h1E 3 3) p = -12*Real.exp (-(2 * wD κ φ p))*Real.tanh (Xf φ p)^2 + 30*Real.exp (-(2 * wD κ φ p)) := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma v_h3E_33 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (p : Pt) :
    ev (wD κ φ) (h3E 3 3) p = 3*Real.exp (-(2 * wD κ φ p))*Real.tanh (Xf φ p)^4 - 4*Real.exp (-(2 * wD κ φ p))*Real.tanh (Xf φ p)^2 := by
  obtain ⟨j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40⟩ := jets_D hκ hφ p
  simp only [einE, h1E, h3E, hessRE, boxRin, wR, scalE, bg2, ricSqE, ricE, boxW, gradW, sum4, sm,
    JE.d, dW, ev, δη, fv0, fv1, fv2, fv3, fw2, fw3, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12,
    fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false, eq_self_iff_true, j01, j02, j03, j04, j10, j11, j12, j13, j20, j21, j22, j30, j31, j40]
  ring

lemma sD_33 (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) {α β : ℝ} (hr : (4 * α + 2 * β) * κ ^ 2 = 1)
    (p : Pt) :
    ev (wD κ φ) (einE 3 3) p + α / 6 * ev (wD κ φ) (h1E 3 3) p + β * ev (wD κ φ) (h3E 3 3) p
      = ND κ φ α β p * ellD φ p 3 * ellD φ p 3 + LD κ φ α β p * δη 3 3 := by
  have r1 := exp_wD (φ := φ) hκ p
  rw [v_einE_33 hκ hφ, v_h1E_33 hκ hφ, v_h3E_33 hκ hφ]
  simp only [ND, LD, ellD0, ellD1, ellD2, ellD3, δη, ηd0, ηd1, ηd2, ηd3, fe01, fe02, fe03, fe10, fe12, fe13, fe20, fe21,
    fe23, fe30, fe31, fe32, if_true, if_false, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons]
  linear_combination (-3*Real.tanh (Xf φ p)^2*β + 2*α + β) * r1 + (0) * hr

end DS4


/-! ## D3. The classical part: components, weak energy condition, conservation -/

section DS5
variable {κ : ℝ} {φ : ℝ → ℝ}
open JE

/-- Classical part `Ein - T^Q[α, β]` of the de Sitter wave on the Minkowski side. -/
def SclD (κ : ℝ) (φ : ℝ → ℝ) (α β : ℝ) : Stress := fun p i j =>
  Ein (cmet (wD κ φ)) p i j - TQ α β (cmet (wD κ φ)) p i j

lemma SclD_ev (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (α β : ℝ) (p : Pt) (i j : Fin 4) :
    SclD κ φ α β p i j
      = ev (wD κ φ) (einE i j) p + α / 6 * ev (wD κ φ) (h1E i j) p
        + β * ev (wD κ φ) (h3E i j) p := by
  have hw := planeW_D hκ hφ
  simp only [SclD, TQ, ein_wW hw, h1_wW hw, h3_wW hw]
  ring

lemma SclD_symm (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (α β : ℝ) (p : Pt) (i j : Fin 4) :
    SclD κ φ α β p i j = SclD κ φ α β p j i := by
  have hw := (planeW_D hκ hφ).smooth
  simp only [SclD, TQ, ein_cmet_symm hw p i j, h1_cmet_symm hw p i j, h3_cmet_symm hw p i j]

lemma δη_symm (i j : Fin 4) : δη i j = δη j i := by
  unfold δη; by_cases h : i = j
  · subst h; rfl
  · simp [h, Ne.symm h]

lemma SclD_comp (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) {α β : ℝ} (hr : (4 * α + 2 * β) * κ ^ 2 = 1)
    (p : Pt) (i j : Fin 4) :
    SclD κ φ α β p i j = ND κ φ α β p * ellD φ p i * ellD φ p j + LD κ φ α β p * δη i j := by
  have up : ∀ a b : Fin 4, a.val ≤ b.val →
      SclD κ φ α β p a b = ND κ φ α β p * ellD φ p a * ellD φ p b + LD κ φ α β p * δη a b := by
    intro a b hab
    rw [SclD_ev hκ hφ]
    fin_cases a <;> fin_cases b <;> simp at hab
    · exact sD_00 hκ hφ hr p
    · exact sD_01 hκ hφ hr p
    · exact sD_02 hκ hφ hr p
    · exact sD_03 hκ hφ hr p
    · exact sD_11 hκ hφ hr p
    · exact sD_12 hκ hφ hr p
    · exact sD_13 hκ hφ hr p
    · exact sD_22 hκ hφ hr p
    · exact sD_23 hκ hφ hr p
    · exact sD_33 hκ hφ hr p
  rcases le_total i.val j.val with h | h
  · exact up i j h
  · rw [SclD_symm hκ hφ, up j i h, δη_symm]; ring

lemma ηquad (v : Fin 4 → ℝ) :
    ∑ i, ∑ j, δη i j * v i * v j = -v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2 := by
  simp [Fin.sum_univ_four, δη, ηd]; ring

lemma SclD_quad (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) {α β : ℝ} (hr : (4 * α + 2 * β) * κ ^ 2 = 1)
    (p : Pt) (v : Fin 4 → ℝ) :
    ∑ i, ∑ j, SclD κ φ α β p i j * v i * v j
      = ND κ φ α β p * (Fn φ 1 p * (v 0 + v 1) + v 2) ^ 2
        + LD κ φ α β p * (-v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2) := by
  simp only [SclD_comp hκ hφ hr, Fin.sum_univ_four, ellD0, ellD1, ellD2, ellD3, δη, ηd0, ηd1, ηd2,
    ηd3, fe01, fe02, fe03, fe10, fe12, fe13, fe20, fe21, fe23, fe30, fe31, fe32, if_true, if_false]
  ring

/-- Signs of the two coefficients. -/
lemma ND_LD_sign (hκ : 0 < κ) {α β : ℝ} (hα : 0 ≤ α) (hβ : 0 < β)
    (hq : 15 * α ^ 2 ≤ β ^ 2 + α * β) (hr : (4 * α + 2 * β) * κ ^ 2 = 1) (p : Pt) :
    0 ≤ ND κ φ α β p ∧ LD κ φ α β p ≤ 0 := by
  have r1 := exp_wD (φ := φ) hκ p
  have hb : 0 < β - 3 * α := by
    by_contra h; push_neg at h
    have h1 : β ^ 2 + α * β ≤ 12 * α ^ 2 := by nlinarith
    have : α = 0 := by nlinarith
    subst this; linarith
  set E := Real.exp (-(2 * wD κ φ p)) with hE
  have hE0 : 0 < E := Real.exp_pos _
  constructor
  · unfold ND; rw [← hE]; nlinarith [sq_nonneg κ]
  · unfold LD; rw [← hE]
    set T := Real.tanh (Xf φ p)
    have hk : 0 < κ ^ 2 := by positivity
    have hEL : E * ((3 * α - β) * E + (2 * α - 2 * β) * κ ^ 2 + 1 + 3 * (β * κ ^ 2 - 1) * (1 - T ^ 2))
        = (3 * α - β) * E ^ 2 + 6 * α * κ ^ 2 * E - 3 * (4 * α + β) * κ ^ 4 := by
      linear_combination (3 * (β * κ ^ 2 - 1)) * r1 + (3 * κ ^ 2 - E) * hr
    have hsq : 0 ≤ (β - 3 * α) * ((β - 3 * α) * E ^ 2 - 6 * α * κ ^ 2 * E + 3 * (4 * α + β) * κ ^ 4) := by
      have : (β - 3 * α) * ((β - 3 * α) * E ^ 2 - 6 * α * κ ^ 2 * E + 3 * (4 * α + β) * κ ^ 4)
          = ((β - 3 * α) * E - 3 * α * κ ^ 2) ^ 2 + 3 * κ ^ 4 * (β ^ 2 + α * β - 15 * α ^ 2) := by ring
      rw [this]; have := sq_nonneg κ; positivity
    have hq2 : 0 ≤ (β - 3 * α) * E ^ 2 - 6 * α * κ ^ 2 * E + 3 * (4 * α + β) * κ ^ 4 := by
      by_contra hc; push_neg at hc
      have := mul_neg_of_pos_of_neg hb hc
      linarith
    have : E * ((3 * α - β) * E + (2 * α - 2 * β) * κ ^ 2 + 1 + 3 * (β * κ ^ 2 - 1) * (1 - T ^ 2)) ≤ 0 := by
      rw [hEL]; linarith
    by_contra hc; push_neg at hc
    nlinarith

lemma wec_D (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) {α β : ℝ} (hα : 0 ≤ α) (hβ : 0 < β)
    (hq : 15 * α ^ 2 ≤ β ^ 2 + α * β) (hr : (4 * α + 2 * β) * κ ^ 2 = 1) :
    WEC (cmet (wD κ φ)) (SclD κ φ α β) := by
  intro p v hv
  rw [SclD_quad hκ hφ hr]
  have hη : -v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2 ≤ 0 := by
    simp only [cmet_apply, Fin.sum_univ_four] at hv
    simp [ηd] at hv
    have hpos := Real.exp_pos (2 * wD κ φ p)
    by_contra h; push_neg at h
    nlinarith
  obtain ⟨h1, h2⟩ := ND_LD_sign (φ := φ) hκ hα hβ hq hr p
  have := mul_nonneg h1 (sq_nonneg (Fn φ 1 p * (v 0 + v 1) + v 2))
  have := mul_nonneg_of_nonpos_of_nonpos h2 hη
  linarith

lemma SclD_eq (κ : ℝ) (φ : ℝ → ℝ) (α β : ℝ) : SclD κ φ α β = fun p i j =>
    1 * Ein (cmet (wD κ φ)) p i j + (α / 6) * H1 (cmet (wD κ φ)) p i j
      + β * H3 (cmet (wD κ φ)) p i j := by
  funext p i j; simp only [SclD, TQ]; ring

lemma ein_smooth_D (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (i j : Fin 4) :
    ContDiff ℝ ∞ (fun p => Ein (cmet (wD κ φ)) p i j) := by
  simp only [ein_wW (planeW_D hκ hφ)]; exact contDiff_ev (planeW_D hκ hφ) _

lemma h1_smooth_D (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (i j : Fin 4) :
    ContDiff ℝ ∞ (fun p => H1 (cmet (wD κ φ)) p i j) := by
  simp only [h1_wW (planeW_D hκ hφ)]; exact contDiff_ev (planeW_D hκ hφ) _

lemma h3_smooth_D (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (i j : Fin 4) :
    ContDiff ℝ ∞ (fun p => H3 (cmet (wD κ φ)) p i j) := by
  simp only [h3_wW (planeW_D hκ hφ)]; exact contDiff_ev (planeW_D hκ hφ) _

lemma SclD_smooth (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (α β : ℝ) (i j : Fin 4) :
    ContDiff ℝ ∞ (fun p => SclD κ φ α β p i j) := by
  rw [SclD_eq]
  exact ((contDiff_const.mul (ein_smooth_D hκ hφ i j)).add
    (contDiff_const.mul (h1_smooth_D hκ hφ i j))).add (contDiff_const.mul (h3_smooth_D hκ hφ i j))

lemma SclD_cons (hκ : 0 < κ) (hφ : ContDiff ℝ ∞ φ) (α β : ℝ) (p : Pt) (k : Fin 4) :
    divS (cmet (wD κ φ)) (SclD κ φ α β) p k = 0 := by
  rw [SclD_eq, divS_lin _ _ _ (ein_smooth_D hκ hφ) (h1_smooth_D hκ hφ) (h3_smooth_D hκ hφ),
    divS_ein_wW (planeW_D hκ hφ), divS_h1_wW (planeW_D hκ hφ), divS_h3_wW (planeW_D hκ hφ)]
  ring

end DS5

section Pull
variable {φ : Pt → Pt} {h : Metric}

lemma wec_pull {S : Stress} (hW : WEC h S) : WEC (pull h φ) (pullS S φ) := by
  intro y v hv
  set w : Fin 4 → ℝ := fun a => ∑ i, jac φ y a i * v i
  have e1 : ∑ i, ∑ j, pull h φ y i j * v i * v j = ∑ a, ∑ b, h (φ y) a b * w a * w b := by
    simp only [w, pull, Matrix.of_apply, Fin.sum_univ_four]; ring
  have e2 : ∑ i, ∑ j, pullS S φ y i j * v i * v j = ∑ a, ∑ b, S (φ y) a b * w a * w b := by
    simp only [w, pullS, Fin.sum_univ_four]; ring
  rw [e2]; rw [e1] at hv
  exact hW (φ y) w hv

end Pull


/-! ## D4. The axis of the de Sitter wave with `φ = fb`, and the root -/

section DS6
variable {κ : ℝ}

lemma Xf_ax (s : ℝ) : Xf fb (Pax s) = fb s := by
  unfold Xf; rw [Pax_x, Pax_s]; ring

lemma Fn_ax (i : ℕ) (s : ℝ) : Fn fb i (Pax s) = iteratedDeriv i fb s := by
  unfold Fn; rw [Pax_s]

lemma jA_D (hκ : 0 < κ) (s : ℝ) :
    jA (wD κ fb) 1 s = -Real.tanh (fb s) * iteratedDeriv 1 fb s ∧
    jA (wD κ fb) 2 s = (Real.tanh (fb s) ^ 2 - 1) * iteratedDeriv 1 fb s ^ 2
      + (-Real.tanh (fb s)) * iteratedDeriv 2 fb s := by
  obtain ⟨-, -, -, -, j10, -, -, -, j20, -⟩ := jets_D hκ fb_contDiff (Pax s)
  unfold jA
  rw [j10, j20, Xf_ax, Fn_ax, Fn_ax]
  exact ⟨rfl, rfl⟩

lemma tanh_pos' {x : ℝ} (hx : 0 < x) : 0 < Real.tanh x := by
  rw [Real.tanh_eq_sinh_div_cosh]
  exact div_pos (Real.sinh_pos_iff.2 hx) (Real.cosh_pos x)

lemma axisOK_D (hκ : 0 < κ) : AxisOK (wD κ fb) where
  plane := planeW_D hκ fb_contDiff
  lower := by
    refine ⟨((κ * Real.cosh 1) ^ 2)⁻¹, by positivity, fun s => ?_⟩
    have hc := Real.cosh_pos (fb s)
    have hpos : 0 < κ * Real.cosh (fb s) := mul_pos hκ hc
    have e : Real.exp (2 * jA (wD κ fb) 0 s) = ((κ * Real.cosh (fb s)) ^ 2)⁻¹ := by
      show Real.exp (2 * Wc κ (Xf fb (Pax s))) = _
      rw [Xf_ax, Wc, show 2 * -Real.log (κ * Real.cosh (fb s))
        = -(Real.log (κ * Real.cosh (fb s)) * 2) by ring, Real.exp_neg, Real.exp_mul,
        Real.exp_log hpos]
      norm_cast
    rw [e]
    have hle : Real.cosh (fb s) ≤ Real.cosh 1 := by
      rw [Real.cosh_le_cosh, abs_of_nonneg (fb_nonneg s), abs_one]; exact fb_le_one s
    exact inv_anti₀ (by positivity)
      (pow_le_pow_left₀ hpos.le (mul_le_mul_of_nonneg_left hle hκ.le) 2)
  out := fun s hs => by
    rw [(jA_D hκ s).1, (jA_D hκ s).2, iter_fb_zero 1 hs, iter_fb_zero 2 hs]
    simp
  nz := by
    obtain ⟨s0, hs0⟩ : ∃ s0, iteratedDeriv 1 fb s0 ≠ 0 := by
      by_contra hcon; push_neg at hcon
      have h' : ∀ x, deriv fb x = 0 := fun x => by rw [← iteratedDeriv_one]; exact hcon x
      have := is_const_of_deriv_eq_zero (fb_contDiff.differentiable (by simp)) h' 0 1
      have h0 : 0 < fb 0 := fb_pos (by norm_num)
      have h1 : fb 1 = 0 := fb_eq_zero (by norm_num)
      linarith
    have hs1 : s0 ^ 2 < 1 := by
      by_contra h; push_neg at h; exact hs0 (iter_fb_zero 1 h)
    refine ⟨s0, ?_⟩
    rw [(jA_D hκ s0).1]
    exact mul_ne_zero (neg_ne_zero.2 (tanh_pos' (fb_pos hs1)).ne') hs0

end DS6

/-- **Gaps G1, G2: the de Sitter wave under chart global hyperbolicity.**
For every `α ≥ 0` and `β > 0` with `15 α² ≤ β² + α β` (this contains the half-line `α = 0, β > 0`
and the sector `α > 0, β > (9/2) α`), the Master Conjecture fails, under chart global hyperbolicity
(`A_gh`: the chart time `x 0` is a Cauchy time function), both for the conformal-anomaly model whose
classical part obeys the weak energy condition (`T_anomW α β`) and for the one whose classical part
obeys the null energy condition (`T_anom α β`). -/
theorem m2gh_ds_wave (α β : ℝ) (hα : 0 ≤ α) (hβ : 0 < β) (hq : 15 * α ^ 2 ≤ β ^ 2 + α * β) :
    ¬ MC (T_anomW α β) A_gh ∧ ¬ MC (T_anom α β) A_gh := by
  have hd : 0 < 4 * α + 2 * β := by linarith
  obtain ⟨κ, hκdef⟩ : ∃ κ : ℝ, κ = Real.sqrt (1 / (4 * α + 2 * β)) := ⟨_, rfl⟩
  have hκ : 0 < κ := by rw [hκdef]; exact Real.sqrt_pos.2 (by positivity)
  have hr : (4 * α + 2 * β) * κ ^ 2 = 1 := by
    rw [hκdef, Real.sq_sqrt (by positivity)]; field_simp
  have H := axisOK_D hκ
  have hw := (planeW_D hκ fb_contDiff).smooth
  have HP := pullOK_W hw
  have hEin : Ein (pull (cmet (wD κ fb)) φW) = pullS (Ein (cmet (wD κ fb))) φW := by
    funext y i j; exact ein_pull HP y i j
  have han := ΓW_anec H
  have hstE : IsStressTensor (pull (cmet (wD κ fb)) φW) (Ein (pull (cmet (wD κ fb)) φW)) := by
    rw [hEin]
    exact stress_pull HP (ein_smooth_D hκ fb_contDiff) (ein_cmet_symm hw)
      (divS_ein_wW (planeW_D hκ fb_contDiff))
  have hstS : IsStressTensor (pull (cmet (wD κ fb)) φW) (pullS (SclD κ fb α β) φW) :=
    stress_pull HP (SclD_smooth hκ fb_contDiff α β) (SclD_symm hκ fb_contDiff α β)
      (SclD_cons hκ fb_contDiff α β)
  have hW : WEC (pull (cmet (wD κ fb)) φW) (pullS (SclD κ fb α β) φW) :=
    wec_pull (wec_D hκ fb_contDiff hα hβ hq hr)
  have hsum : ∀ (x : Pt) (i j : Fin 4), Ein (pull (cmet (wD κ fb)) φW) x i j
      = pullS (SclD κ fb α β) φW x i j + TQ α β (pull (cmet (wD κ fb)) φW) x i j := by
    intro x i j
    rw [hEin, tq_pull HP]
    simp only [pullS, SclD, Fin.sum_univ_four]
    ring
  constructor
  · intro hMC
    have key := hMC (pull (cmet (wD κ fb)) φW) (Ein (pull (cmet (wD κ fb)) φW)) (ΓW (wD κ fb))
      (isSpacetime_W hw) ⟨confFlat_W hw, hstE, pullS (SclD κ fb α β) φW, ⟨hstS, hW⟩, hsum⟩
      (fun x i j => rfl) (cauchyTime_W _) (ΓW_geod H) (ΓW_null H _) (ΓW_achronal _ _) han.1
    linarith [han.2]
  · intro hMC
    have key := hMC (pull (cmet (wD κ fb)) φW) (Ein (pull (cmet (wD κ fb)) φW)) (ΓW (wD κ fb))
      (isSpacetime_W hw)
      ⟨confFlat_W hw, hstE, pullS (SclD κ fb α β) φW,
        ⟨hstS, fun x v hv => hW x v hv.le⟩, hsum⟩
      (fun x i j => rfl) (cauchyTime_W _) (ΓW_geod H) (ΓW_null H _) (ΓW_achronal _ _) han.1
    linarith [han.2]

end MasterConjecture
