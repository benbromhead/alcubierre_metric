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

/-! ### Rung M3 at second order on general backgrounds (lane RO2) -/

/-- `|Ric v|² = g^{ce} (R_{ic} v^i) (R_{ej} v^j)`: the squared `g`-norm of the covector `Ric(v, ·)`
at `x`. -/
def ricSqV (g : Metric) (x : Pt) (v : Fin 4 → ℝ) : ℝ :=
  ∑ c, ∑ e, (g x)⁻¹ c e * (∑ i, Ric g x i c * v i) * (∑ j, Ric g x e j * v j)

open Filter
open scoped Topology

/-! ### Imported kernels (copied verbatim from the verified project `anec-reduced-order-general`,
`src/Main.lean`: round-1 Riccati kernel, on-shell `R_kk = S_kk`, smoothness of the curvature scalar,
chain rule along geodesics, bounded functions with integrable second derivative) -/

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

lemma frame_det {P g : Matrix (Fin 4) (Fin 4) ℝ}
    (hP : P.transpose * g * P = Matrix.diagonal ![-1, 1, 1, 1]) :
    IsUnit P.det ∧ IsUnit g.det := by
  have h := congrArg Matrix.det hP
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose, Matrix.det_diagonal] at h
  simp [Fin.prod_univ_four] at h
  constructor
  · rw [isUnit_iff_ne_zero]; intro h0; rw [h0] at h; simp at h
  · rw [isUnit_iff_ne_zero]; intro h0; rw [h0] at h; simp at h

/-! ### Smoothness of the curvature scalar and the chain rule along curves -/

lemma pd_eq_fderiv {f : Pt → ℝ} {x : Pt} (hf : DifferentiableAt ℝ f x) (μ : Fin 4) :
    pd μ f x = fderiv ℝ f x (Pi.single μ 1) := by
  unfold pd
  have h1 : HasDerivAt (Function.update x μ) (Pi.single μ (1 : ℝ)) (x μ) :=
    hasDerivAt_update x μ (x μ)
  have hx : Function.update x μ (x μ) = x := Function.update_eq_self μ x
  have h2 : HasFDerivAt f (fderiv ℝ f x) (Function.update x μ (x μ)) := by
    rw [hx]; exact hf.hasFDerivAt
  exact (h2.comp_hasDerivAt (x μ) h1).deriv

lemma pd_contDiff {f : Pt → ℝ} (hf : ContDiff ℝ ∞ f) (μ : Fin 4) : ContDiff ℝ ∞ (pd μ f) := by
  have hd : Differentiable ℝ f := hf.differentiable (by simp)
  have : pd μ f = fun x => fderiv ℝ f x (Pi.single μ 1) :=
    funext fun x => pd_eq_fderiv (hd x) μ
  rw [this]
  exact (hf.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const

lemma det_contDiff {M : Pt → Matrix (Fin 4) (Fin 4) ℝ}
    (h : ∀ i j, ContDiff ℝ ∞ (fun x => M x i j)) : ContDiff ℝ ∞ (fun x => (M x).det) := by
  simp only [Matrix.det_apply]
  refine ContDiff.sum fun σ _ => ?_
  have e : (fun x => Equiv.Perm.sign σ • ∏ i, M x (σ i) i)
      = fun x => ((Equiv.Perm.sign σ : ℤ) : ℝ) * ∏ i, M x (σ i) i := by
    funext x
    simp [Units.smul_def, zsmul_eq_mul]
  rw [e]
  exact contDiff_const.mul (contDiff_prod fun i _ => h _ _)

lemma inv_contDiff {g : Metric} (hs : ∀ i j, ContDiff ℝ ∞ (fun x => g x i j))
    (hdet : ∀ x, (g x).det ≠ 0) (i j : Fin 4) : ContDiff ℝ ∞ (fun x => (g x)⁻¹ i j) := by
  have e : (fun x => (g x)⁻¹ i j)
      = fun x => ((g x).det)⁻¹ * ((g x).updateRow j (Pi.single i 1)).det := by
    funext x
    rw [Matrix.inv_def, Matrix.smul_apply, Matrix.adjugate_apply, Ring.inverse_eq_inv',
      smul_eq_mul]
  rw [e]
  refine ((det_contDiff hs).inv hdet).mul (det_contDiff fun a b => ?_)
  simp only [Matrix.updateRow_apply]
  split_ifs
  · exact contDiff_const
  · exact hs a b

lemma scal_contDiff {g : Metric} (hsp : IsSpacetime g) : ContDiff ℝ ∞ (scal g) := by
  have hs := hsp.smooth
  have hdet : ∀ x, (g x).det ≠ 0 := fun x => by
    obtain ⟨P, hP⟩ := hsp.lorentz x
    exact (isUnit_iff_ne_zero.1 (frame_det hP).2)
  have hi := inv_contDiff hs hdet
  have hG : ∀ i j k, ContDiff ℝ ∞ (fun x => Gam g x i j k) := by
    intro i j k
    unfold Gam
    exact ContDiff.sum fun l _ => ((hi i l).mul
      (((pd_contDiff (hs l k) j).add (pd_contDiff (hs l j) k)).sub
        (pd_contDiff (hs j k) l))).div_const 2
  have hR : ∀ a b c d, ContDiff ℝ ∞ (fun x => Riem g x a b c d) := by
    intro a b c d
    unfold Riem
    exact ((pd_contDiff (hG a b d) c).sub (pd_contDiff (hG a b c) d)).add
      (ContDiff.sum fun e _ => ((hG a c e).mul (hG e b d)).sub ((hG a d e).mul (hG e b c)))
  have hRic : ∀ b d, ContDiff ℝ ∞ (fun x => Ric g x b d) := by
    intro b d
    unfold Ric
    exact ContDiff.sum fun c _ => hR c b c d
  unfold scal
  exact ContDiff.sum fun i _ => ContDiff.sum fun j _ => (hi i j).mul (hRic i j)

lemma fderiv_eq_sum_pd {f : Pt → ℝ} {x : Pt} (hf : DifferentiableAt ℝ f x) (v : Pt) :
    fderiv ℝ f x v = ∑ μ, pd μ f x * v μ := by
  have hv : v = ∑ μ, v μ • (Pi.single μ (1 : ℝ) : Pt) := by
    funext i
    simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [hv]
  rw [map_sum]
  refine Finset.sum_congr rfl fun μ _ => ?_
  rw [map_smul, smul_eq_mul, pd_eq_fderiv hf, mul_comm]

lemma hasDerivAt_comp_curve {f : Pt → ℝ} {Γ : ℝ → Pt} {l : ℝ}
    (hf : DifferentiableAt ℝ f (Γ l)) (hΓ : ∀ i, DifferentiableAt ℝ (fun s => Γ s i) l) :
    HasDerivAt (fun s => f (Γ s)) (∑ μ, pd μ f (Γ l) * vel Γ l μ) l := by
  have hΓ' : HasDerivAt Γ (vel Γ l) l := hasDerivAt_pi.2 fun i => (hΓ i).hasDerivAt
  have := hf.hasFDerivAt.comp_hasDerivAt l hΓ'
  rw [fderiv_eq_sum_pd hf] at this
  exact this

/-- Second derivative of a scalar along a geodesic: `d²f/dl² = ∇_a ∇_b f k^a k^b`. -/
lemma hasDerivAt_dd {g : Metric} {f : Pt → ℝ} (hf : ContDiff ℝ ∞ f) {Γ : ℝ → Pt}
    (hgeo : IsCompleteGeodesic g Γ) (l : ℝ) :
    HasDerivAt (fun s => ∑ μ, pd μ f (Γ s) * vel Γ s μ)
      (∑ i, ∑ j, hess g f (Γ l) i j * vel Γ l i * vel Γ l j) l := by
  have hpd : ∀ μ, ContDiff ℝ ∞ (pd μ f) := pd_contDiff hf
  have h1 : ∀ μ, HasDerivAt (fun s => pd μ f (Γ s)) (∑ ν, pd ν (pd μ f) (Γ l) * vel Γ l ν) l :=
    fun μ => hasDerivAt_comp_curve ((hpd μ).differentiable (by simp) _) (fun i => (hgeo l i).1)
  have h2 : ∀ μ, HasDerivAt (fun s => vel Γ s μ)
      (-(∑ b, ∑ c, Gam g (Γ l) μ b c * vel Γ l b * vel Γ l c)) l := fun μ => (hgeo l μ).2
  have key := HasDerivAt.sum (u := Finset.univ) fun μ _ => (h1 μ).mul (h2 μ)
  have e : (fun s => ∑ μ, pd μ f (Γ s) * vel Γ s μ)
      = ∑ i, (fun s => pd i f (Γ s)) * fun s => vel Γ s i := by
    funext s
    simp [Finset.sum_apply]
  rw [e]
  refine key.congr_deriv ?_
  simp only [hess, Fin.sum_univ_four]
  ring

/-! ### Real-analysis kernel: a bounded function with integrable second derivative -/

lemma no_pos_limit {f f1 : ℝ → ℝ} (h1 : ∀ l, HasDerivAt f (f1 l) l) {C : ℝ}
    (hb : ∀ l, |f l| ≤ C) {L : ℝ} (hL : Tendsto f1 atTop (𝓝 L)) (hpos : 0 < L) : False := by
  have hC : 0 ≤ C := le_trans (abs_nonneg _) (hb 0)
  obtain ⟨T0, hT0⟩ : ∃ T0, ∀ t ≥ T0, L / 2 < f1 t :=
    eventually_atTop.1 (hL.eventually (lt_mem_nhds (show L / 2 < L by linarith)))
  have hN : 0 < 4 * C / L + 1 := by positivity
  obtain ⟨ξ, hξ, hs⟩ := exists_hasDerivAt_eq_slope f f1
    (show T0 < T0 + (4 * C / L + 1) by linarith)
    (fun x _ => (h1 x).continuousAt.continuousWithinAt) (fun x _ => h1 x)
  have h3 := hT0 ξ hξ.1.le
  rw [hs] at h3
  have h4 : f (T0 + (4 * C / L + 1)) - f T0 ≤ 2 * C := by
    have := abs_le.1 (hb (T0 + (4 * C / L + 1)))
    have := abs_le.1 (hb T0)
    linarith
  have e : T0 + (4 * C / L + 1) - T0 = 4 * C / L + 1 := by ring
  rw [e, lt_div_iff₀ hN] at h3
  have e2 : L / 2 * (4 * C / L + 1) = 2 * C + L / 2 := by field_simp; ring
  linarith

lemma limit_zero_top {f f1 : ℝ → ℝ} (h1 : ∀ l, HasDerivAt f (f1 l) l) {C : ℝ}
    (hb : ∀ l, |f l| ≤ C) {L : ℝ} (hL : Tendsto f1 atTop (𝓝 L)) : L = 0 := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hneg | hpos
  · exact no_pos_limit (f := fun l => -f l) (f1 := fun l => -f1 l) (fun l => (h1 l).neg)
      (fun l => by simpa using hb l) hL.neg (by linarith)
  · exact no_pos_limit h1 hb hL hpos

lemma limit_zero_bot {f f1 : ℝ → ℝ} (h1 : ∀ l, HasDerivAt f (f1 l) l) {C : ℝ}
    (hb : ∀ l, |f l| ≤ C) {L : ℝ} (hL : Tendsto f1 atBot (𝓝 L)) : L = 0 := by
  have h := limit_zero_top (f := fun l => f (-l)) (f1 := fun l => -f1 (-l))
    (fun l => by
      have := (h1 (-l)).comp l (hasDerivAt_neg l)
      refine this.congr_deriv ?_
      ring)
    (fun l => hb (-l)) (hL.comp tendsto_neg_atTop_atBot).neg
  linarith

/-- If `f` is bounded, `f'' = f2` is integrable, then `∫ f2 = 0`. -/
lemma integral_dd_zero {f f1 f2 : ℝ → ℝ} (h1 : ∀ l, HasDerivAt f (f1 l) l)
    (h2 : ∀ l, HasDerivAt f1 (f2 l) l) (hint : Integrable f2) {C : ℝ} (hb : ∀ l, |f l| ≤ C) :
    ∫ l, f2 l = 0 := by
  have hT : Tendsto f1 atTop (𝓝 (f1 0 + ∫ x in Set.Ioi (0 : ℝ), f2 x)) := by
    have h := intervalIntegral_tendsto_integral_Ioi (0 : ℝ) hint.integrableOn tendsto_id
    have e : ∀ T : ℝ, ∫ x in (0 : ℝ)..T, f2 x = f1 T - f1 0 := fun T =>
      intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => h2 x) (hint.intervalIntegrable)
    simp only [e, id] at h
    have := h.const_add (f1 0)
    refine this.congr fun T => ?_
    ring
  have hB : Tendsto f1 atBot (𝓝 (f1 0 - ∫ x in Set.Iic (0 : ℝ), f2 x)) := by
    have h := intervalIntegral_tendsto_integral_Iic (0 : ℝ) hint.integrableOn tendsto_id
    have e : ∀ T : ℝ, ∫ x in T..(0 : ℝ), f2 x = f1 0 - f1 T := fun T =>
      intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => h2 x) (hint.intervalIntegrable)
    simp only [e, id] at h
    have := h.const_sub (f1 0)
    refine this.congr fun T => ?_
    ring
  have hp := limit_zero_top h1 hb hT
  have hm := limit_zero_bot h1 hb hB
  rw [hp] at hT
  rw [hm] at hB
  rw [integral_of_hasDerivAt_of_tendsto h2 hint hB hT]
  ring

/-! ### Lane RO2: proofs -/

/-- The anomaly tensor on a null vector, any metric. -/
lemma TQ_null (α β : ℝ) (g : Metric) (x : Pt) (v : Fin 4 → ℝ)
    (hnull : ∑ i, ∑ j, g x i j * v i * v j = 0) :
    ∑ i, ∑ j, TQ α β g x i j * v i * v j =
      -(α / 3) * ((∑ i, ∑ j, hess g (scal g) x i j * v i * v j)
          - scal g x * ∑ i, ∑ j, Ric g x i j * v i * v j)
      - β * (ricSqV g x v - 2 / 3 * scal g x * ∑ i, ∑ j, Ric g x i j * v i * v j) := by
  have hH1 : ∑ i, ∑ j, H1 g x i j * v i * v j
      = 2 * (∑ i, ∑ j, hess g (scal g) x i j * v i * v j)
          + (-2 * box g (scal g) x + scal g x ^ 2 / 2) * (∑ i, ∑ j, g x i j * v i * v j)
          - 2 * scal g x * ∑ i, ∑ j, Ric g x i j * v i * v j := by
    simp only [H1, Fin.sum_univ_four]
    ring
  have hH3 : ∑ i, ∑ j, H3 g x i j * v i * v j
      = ricSqV g x v - 2 / 3 * scal g x * (∑ i, ∑ j, Ric g x i j * v i * v j)
          + (-(1 / 2) * (∑ c, ∑ d, ∑ e, ∑ f, (g x)⁻¹ c e * (g x)⁻¹ d f * Ric g x c d * Ric g x e f)
              + 1 / 4 * scal g x ^ 2) * (∑ i, ∑ j, g x i j * v i * v j) := by
    simp only [H3, ricSqV]
    simp only [Fin.sum_univ_four]
    ring
  have e : (∑ i, ∑ j, TQ α β g x i j * v i * v j)
      = -(α / 6) * (∑ i, ∑ j, H1 g x i j * v i * v j)
        - β * ∑ i, ∑ j, H3 g x i j * v i * v j := by
    simp only [TQ, Fin.sum_univ_four]
    ring
  rw [e, hH1, hH3, hnull]; ring

/-- On shell along a complete null geodesic: `(1 - (α/3 + 2β/3) R) S_kk = S_cl,kk - (α/3) R'' -
β |Ric k|²`. -/
lemma onshell_along (α β : ℝ) {g : Metric} {S Scl : Stress} {Γ : ℝ → Pt} (hsp : IsSpacetime g)
    (hE : FieldEq g S) (hS : ∀ (x : Pt) (i j : Fin 4), S x i j = Scl x i j + TQ α β g x i j)
    (hgeo : IsCompleteGeodesic g Γ) (hnull : IsNull g Γ) :
    (∀ l, HasDerivAt (fun s => scal g (Γ s)) (∑ μ, pd μ (scal g) (Γ l) * vel Γ l μ) l) ∧
    (∀ l, HasDerivAt (fun s => ∑ μ, pd μ (scal g) (Γ s) * vel Γ s μ)
      (∑ i, ∑ j, hess g (scal g) (Γ l) i j * vel Γ l i * vel Γ l j) l) ∧
    (∀ l, (1 - (α / 3 + 2 * β / 3) * scal g (Γ l)) * along S Γ l =
        along Scl Γ l - α / 3 * (∑ i, ∑ j, hess g (scal g) (Γ l) i j * vel Γ l i * vel Γ l j)
          - β * ricSqV g (Γ l) (vel Γ l)) := by
  have hR := scal_contDiff hsp
  refine ⟨fun l => hasDerivAt_comp_curve (hR.differentiable (by simp) _) (fun i => (hgeo l i).1),
    fun l => hasDerivAt_dd hR hgeo l, fun l => ?_⟩
  have hT := TQ_null α β g (Γ l) (vel Γ l) (hnull l).2
  have hRic : ∑ i, ∑ j, Ric g (Γ l) i j * vel Γ l i * vel Γ l j = along S Γ l :=
    along_ric_eq hE hnull l
  have hsplit : along S Γ l
      = along Scl Γ l + ∑ i, ∑ j, TQ α β g (Γ l) i j * vel Γ l i * vel Γ l j := by
    simp only [along, hS, add_mul, Finset.sum_add_distrib]
  rw [hRic] at hT
  rw [hT] at hsplit
  linear_combination hsplit

/-- One-dimensional kernel: with a positive coupling `f`, `f κ = ν + f''`, `ν ≥ 0`, a regular
expansion forces everything to vanish (`z = f'/f + θ` obeys `z' ≤ -z²/3`). -/
lemma coupling_riccati {f f1 f2 θ κ ν : ℝ → ℝ} (hf : ∀ l, HasDerivAt f (f1 l) l)
    (hf1 : ∀ l, HasDerivAt f1 (f2 l) l) (hpos : ∀ l, 0 < f l) (hθ : Differentiable ℝ θ)
    (hric : ∀ l, deriv θ l ≤ -(θ l) ^ 2 / 2 - κ l) (hid : ∀ l, f l * κ l = ν l + f2 l)
    (hν : ∀ l, 0 ≤ ν l) :
    (∀ l, θ l = 0) ∧ (∀ l, f1 l = 0) ∧ (∀ l, ν l = 0) ∧ (∀ l, κ l = 0) := by
  have hz : ∀ l, HasDerivAt (fun s => f1 s / f s + θ s)
      ((f2 l * f l - f1 l * f1 l) / f l ^ 2 + deriv θ l) l := fun l =>
    ((hf1 l).div (hf l) (hpos l).ne').add (hθ l).hasDerivAt
  have hzd : Differentiable ℝ (fun s => f1 s / f s + θ s) := fun l => (hz l).differentiableAt
  have hbound : ∀ l, (f2 l * f l - f1 l * f1 l) / f l ^ 2 + deriv θ l
      ≤ -((f1 l / f l) ^ 2 + (θ l) ^ 2 / 2 + ν l / f l) := by
    intro l
    have hp := hpos l
    have hκ : κ l = (ν l + f2 l) / f l := by
      rw [eq_div_iff hp.ne', mul_comm]; exact hid l
    have e : (f2 l * f l - f1 l * f1 l) / f l ^ 2 - (θ l) ^ 2 / 2 - κ l
        = -((f1 l / f l) ^ 2 + (θ l) ^ 2 / 2 + ν l / f l) := by
      rw [hκ]; field_simp; ring
    linarith [hric l]
  have hric' : ∀ l, deriv (fun s => f1 s / f s + θ s) l
      ≤ -(f1 l / f l + θ l) ^ 2 / 3 - 0 := by
    intro l
    rw [(hz l).deriv]
    have h1 := hbound l
    have h2 : 0 ≤ ν l / f l := div_nonneg (hν l) (hpos l).le
    nlinarith [sq_nonneg (f1 l / f l - θ l / 2)]
  obtain ⟨hz0, -⟩ := riccati_rigidity 3 (by norm_num) (fun _ => 0) (fun s => f1 s / f s + θ s)
    continuous_const hzd hric' ⟨0, fun T _ => by simp⟩
  have hall : ∀ l, f1 l / f l = 0 ∧ θ l = 0 ∧ ν l / f l = 0 := by
    intro l
    have hd : deriv (fun s => f1 s / f s + θ s) l = 0 := by
      have : (fun s => f1 s / f s + θ s) = fun _ => (0 : ℝ) := funext hz0
      rw [this]; simp
    have h1 := hbound l
    rw [← (hz l).deriv, hd] at h1
    have h2 : 0 ≤ ν l / f l := div_nonneg (hν l) (hpos l).le
    have ha := sq_nonneg (f1 l / f l)
    have hb := sq_nonneg (θ l)
    refine ⟨?_, ?_, ?_⟩
    · have : (f1 l / f l) ^ 2 = 0 := by linarith
      exact pow_eq_zero_iff two_ne_zero |>.1 this
    · have : (θ l) ^ 2 = 0 := by linarith
      exact pow_eq_zero_iff two_ne_zero |>.1 this
    · linarith
  have hf10 : ∀ l, f1 l = 0 := fun l =>
    (div_eq_zero_iff.1 (hall l).1).resolve_right (hpos l).ne'
  have hν0 : ∀ l, ν l = 0 := fun l =>
    (div_eq_zero_iff.1 (hall l).2.2).resolve_right (hpos l).ne'
  have hf20 : ∀ l, f2 l = 0 := fun l => by
    have h := hf1 l
    rw [show f1 = fun _ => (0 : ℝ) from funext hf10] at h
    exact h.unique (hasDerivAt_const l 0)
  refine ⟨fun l => (hall l).2.1, hf10, hν0, fun l => ?_⟩
  have h := hid l
  rw [hν0 l, hf20 l, add_zero] at h
  exact (mul_eq_zero.1 h).resolve_left (hpos l).ne'

/-- `β = 0`: positive effective coupling and a regular expansion force saturation, on any metric. -/
lemma r2_rigidity (α : ℝ) {g : Metric} {S Scl : Stress} {Γ : ℝ → Pt} {θ : ℝ → ℝ}
    (hsp : IsSpacetime g) (hE : FieldEq g S)
    (hS : ∀ (x : Pt) (i j : Fin 4), S x i j = Scl x i j + TQ α 0 g x i j)
    (hgeo : IsCompleteGeodesic g Γ) (hnull : IsNull g Γ) (hν : ∀ l, 0 ≤ along Scl Γ l)
    (hf : ∀ l, 0 < 1 - α / 3 * scal g (Γ l))
    (hθ : Differentiable ℝ θ) (hric : ∀ l, deriv θ l ≤ -(θ l) ^ 2 / 2 - along (Ric g) Γ l) :
    (∀ l, θ l = 0) ∧ (∀ l, along S Γ l = 0) ∧ (∀ l, along Scl Γ l = 0) ∧
      (∀ l, α * deriv (fun s => scal g (Γ s)) l = 0) ∧ anec S Γ = 0 := by
  obtain ⟨h1, h2, h3⟩ := onshell_along α 0 hsp hE hS hgeo hnull
  have hfd : ∀ l, HasDerivAt (fun s => 1 - α / 3 * scal g (Γ s))
      (-(α / 3 * ∑ μ, pd μ (scal g) (Γ l) * vel Γ l μ)) l := fun l =>
    ((h1 l).const_mul (α / 3)).const_sub 1
  have hfd1 : ∀ l, HasDerivAt (fun s => -(α / 3 * ∑ μ, pd μ (scal g) (Γ s) * vel Γ s μ))
      (-(α / 3 * ∑ i, ∑ j, hess g (scal g) (Γ l) i j * vel Γ l i * vel Γ l j)) l := fun l =>
    ((h2 l).const_mul (α / 3)).neg
  have hric' : ∀ l, deriv θ l ≤ -(θ l) ^ 2 / 2 - along S Γ l := fun l => by
    rw [← along_ric_eq hE hnull l]; exact hric l
  obtain ⟨hθ0, hf10, hν0, hκ0⟩ := coupling_riccati hfd hfd1 hf hθ hric'
    (fun l => by linear_combination h3 l) hν
  refine ⟨hθ0, hκ0, hν0, fun l => ?_, ?_⟩
  · rw [(h1 l).deriv]
    have := hf10 l
    linarith
  · have : along S Γ = fun _ => (0 : ℝ) := funext hκ0
    rw [anec, this]; simp

/-- Second-order kernel: leading Taylor coefficients of the classical term `ν ≥ -C ε³`. -/
lemma second_order_kernel (α β ε₀ : ℝ) (κ ν r2 p c : ℝ → ℝ → ℝ) (κ1 κ2 d0 d1 p1 c0 : ℝ → ℝ)
    (hε : 0 < ε₀)
    (hid : ∀ ε l, 0 < ε → ε < ε₀ →
      (1 - ε * c ε l) * κ ε l = ν ε l - ε * (α / 3) * r2 ε l - ε * β * p ε l)
    (hν : ∀ l, ∃ C : ℝ, ∀ ε, 0 < ε → ε < ε₀ → -(C * ε ^ 3) ≤ ν ε l)
    (hκ : ∀ l, Tendsto (fun ε => (κ ε l - ε * κ1 l - ε ^ 2 * κ2 l) / ε ^ 2) (𝓝[>] 0) (𝓝 0))
    (hr : ∀ l, Tendsto (fun ε => (r2 ε l - d0 l - ε * d1 l) / ε) (𝓝[>] 0) (𝓝 0))
    (hp : ∀ l, Tendsto (fun ε => p ε l / ε) (𝓝[>] 0) (𝓝 (p1 l)))
    (hc : ∀ l, Tendsto (fun ε => c ε l) (𝓝[>] 0) (𝓝 (c0 l))) :
    (∀ l, 0 ≤ κ1 l + α / 3 * d0 l) ∧
    (∀ l, κ1 l + α / 3 * d0 l = 0 → 0 ≤ κ2 l + α / 3 * d1 l - c0 l * κ1 l + β * p1 l) := by
  have hi : Tendsto (fun ε : ℝ => ε) (𝓝[>] 0) (𝓝 0) :=
    tendsto_nhdsWithin_of_tendsto_nhds tendsto_id
  have hev : ∀ᶠ ε in 𝓝[>] (0 : ℝ), 0 < ε ∧ ε < ε₀ := by
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (eventually_lt_nhds hε)] with ε h1 h2
    exact ⟨h1, h2⟩
  have halg : ∀ ε l, 0 < ε →
      ((κ ε l - ε * κ1 l - ε ^ 2 * κ2 l) / ε ^ 2) * ε ^ 2 = κ ε l - ε * κ1 l - ε ^ 2 * κ2 l ∧
      ((r2 ε l - d0 l - ε * d1 l) / ε) * ε = r2 ε l - d0 l - ε * d1 l ∧
      (p ε l / ε) * ε = p ε l := fun ε l h1 =>
    ⟨div_mul_cancel₀ _ (pow_ne_zero 2 h1.ne'), div_mul_cancel₀ _ h1.ne', div_mul_cancel₀ _ h1.ne'⟩
  refine ⟨fun l => ?_, fun l h0 => ?_⟩
  · obtain ⟨C, hC⟩ := hν l
    have hlow : Tendsto (fun ε : ℝ => -(C * ε ^ 2)) (𝓝[>] 0) (𝓝 (-(C * 0 ^ 2))) :=
      ((tendsto_const_nhds (x := C)).mul (hi.pow 2)).neg
    have hlim := (((tendsto_const_nhds (x := (1 : ℝ))).sub (hi.mul (hc l))).mul
        (((tendsto_const_nhds (x := κ1 l)).add (hi.mul (tendsto_const_nhds (x := κ2 l)))).add
          (hi.mul (hκ l)))).add
      (((tendsto_const_nhds (x := α / 3)).mul
        (((tendsto_const_nhds (x := d0 l)).add (hi.mul (tendsto_const_nhds (x := d1 l)))).add
          (hi.mul (hr l)))).add
        (((tendsto_const_nhds (x := β)).mul hi).mul (hp l)))
    have h : -(C * 0 ^ 2) ≤ (1 - 0 * c0 l) * (κ1 l + 0 * κ2 l + 0 * 0)
        + (α / 3 * (d0 l + 0 * d1 l + 0 * 0) + β * 0 * p1 l) := by
      refine le_of_tendsto_of_tendsto hlow hlim (hev.mono fun ε hε => ?_)
      obtain ⟨h1, h2⟩ := hε
      obtain ⟨hE, hR, hP⟩ := halg ε l h1
      have key := hid ε l h1 h2
      have hCε := hC ε h1 h2
      show -(C * ε ^ 2) ≤ _
      refine le_of_mul_le_mul_right ?_ h1
      refine le_trans (b := ν ε l) ?_ (le_of_eq ?_)
      · linarith [show -(C * ε ^ 2) * ε = -(C * ε ^ 3) by ring]
      · linear_combination -((1 - ε * c ε l) * hE + α / 3 * ε * hR + β * ε * hP + key)
    norm_num at h
    linarith
  · obtain ⟨C, hC⟩ := hν l
    have hlow : Tendsto (fun ε : ℝ => -(C * ε)) (𝓝[>] 0) (𝓝 (-(C * 0))) :=
      ((tendsto_const_nhds (x := C)).mul hi).neg
    have hlim := ((((tendsto_const_nhds (x := κ2 l)).add (hκ l)).sub
        ((hc l).mul (tendsto_const_nhds (x := κ1 l)))).sub
        ((hi.mul (hc l)).mul ((tendsto_const_nhds (x := κ2 l)).add (hκ l)))).add
      (((tendsto_const_nhds (x := α / 3)).mul ((tendsto_const_nhds (x := d1 l)).add (hr l))).add
        ((tendsto_const_nhds (x := β)).mul (hp l)))
    have h : -(C * 0) ≤ (κ2 l + 0 - c0 l * κ1 l - 0 * c0 l * (κ2 l + 0))
        + (α / 3 * (d1 l + 0) + β * p1 l) := by
      refine le_of_tendsto_of_tendsto hlow hlim (hev.mono fun ε hε => ?_)
      obtain ⟨h1, h2⟩ := hε
      obtain ⟨hE, hR, hP⟩ := halg ε l h1
      have key := hid ε l h1 h2
      have hCε := hC ε h1 h2
      show -(C * ε) ≤ _
      refine le_of_mul_le_mul_right ?_ (pow_pos h1 2)
      refine le_trans (b := ν ε l) ?_ (le_of_eq ?_)
      · linarith [show -(C * ε) * ε ^ 2 = -(C * ε ^ 3) by ring]
      · linear_combination
          -((1 - ε * c ε l) * hE + α / 3 * ε * hR + β * ε * hP + key - ε * h0)
    norm_num at h
    linarith

/-- **Rung M3 at second order, general backgrounds.**
(1) On any metric and any null vector `v`:
`T^Q_ab v^a v^b = -(α/3) (v^a v^b ∇_a ∇_b R - R R_vv) - β (|Ric v|² - (2/3) R R_vv)`.
(2) Hence on shell (`G = S`, `S = S_cl + T^Q[α, β; g]`), along a complete null geodesic `Γ`: the
curvature scalar is twice differentiable along `Γ` and
`(1 - (α/3 + 2β/3) R) S_kk = S_cl,kk - (α/3) d²R/dl² - β |Ric k|²` at every point of `Γ`.
(3) `β = 0`, any metric, exact (no expansion): if `S_cl,kk ≥ 0` along `Γ`, the effective coupling
`1 - (α/3) R` is positive along `Γ`, and `Γ` carries a globally defined differentiable `θ` with
`θ' ≤ -θ²/2 - R_kk` (a regular expansion), then `θ = 0`, `S_kk = 0`, `S_cl,kk = 0`, `α dR/dl = 0`
along `Γ` and the ANEC integral is `0`.
(3') In particular for the ladder's law `T_anom α 0`: the ANEC integral is `0`.
(4) Second-order kernel for a one-parameter family (`ε` = expansion parameter, `l` = affine
parameter; `κ = S_kk`, `ν = S_cl,kk`, `r2 = d²R/dl²`, `p = |Ric k|²`, `c` the coefficient of `S_kk`,
related for `0 < ε < ε₀` by the identity (2) with `α, β` replaced by `ε α, ε β`; `ν ≥ -C ε³`, where
`C = 0` for exact solutions of `G = S_cl + ε T^Q[g]` and `C > 0` allows the equation truncated at
second order). If `κ = ε κ1 + ε² κ2 + o(ε²)`, `r2 = d0 + ε d1 + o(ε)`, `p = ε p1 + o(ε)`, `c → c0`
pointwise as `ε → 0+`, then `κ1 + (α/3) d0 ≥ 0`; where this vanishes,
`κ2 + (α/3) d1 - c0 κ1 + β p1 ≥ 0`; and if `κ1 = 0`, `d0 = 0`, `p1 = 0` on the whole line and `d1` is
the second derivative of a bounded function (the first-order curvature scalar along the line), then
the second-order ANEC coefficient `∫ κ2` is `≥ 0`. -/
theorem ro_second_order_rung :
    -- (1) the anomaly tensor on a null vector, any metric
    (∀ (α β : ℝ) (g : Metric) (x : Pt) (v : Fin 4 → ℝ),
      ∑ i, ∑ j, g x i j * v i * v j = 0 →
      ∑ i, ∑ j, TQ α β g x i j * v i * v j =
        -(α / 3) * ((∑ i, ∑ j, hess g (scal g) x i j * v i * v j)
            - scal g x * ∑ i, ∑ j, Ric g x i j * v i * v j)
        - β * (ricSqV g x v - 2 / 3 * scal g x * ∑ i, ∑ j, Ric g x i j * v i * v j)) ∧
    -- (2) on shell along a complete null geodesic
    (∀ (α β : ℝ) (g : Metric) (S Scl : Stress) (Γ : ℝ → Pt), IsSpacetime g → FieldEq g S →
      (∀ (x : Pt) (i j : Fin 4), S x i j = Scl x i j + TQ α β g x i j) →
      IsCompleteGeodesic g Γ → IsNull g Γ →
      (∀ l, DifferentiableAt ℝ (fun s => scal g (Γ s)) l) ∧
      (∀ l, DifferentiableAt ℝ (deriv (fun s => scal g (Γ s))) l) ∧
      (∀ l, (1 - (α / 3 + 2 * β / 3) * scal g (Γ l)) * along S Γ l =
        along Scl Γ l - α / 3 * deriv (deriv (fun s => scal g (Γ s))) l
          - β * ricSqV g (Γ l) (vel Γ l))) ∧
    -- (3) β = 0: positive effective coupling, exact rigidity
    (∀ (α : ℝ) (g : Metric) (S Scl : Stress) (Γ : ℝ → Pt) (θ : ℝ → ℝ), IsSpacetime g →
      FieldEq g S → (∀ (x : Pt) (i j : Fin 4), S x i j = Scl x i j + TQ α 0 g x i j) →
      IsCompleteGeodesic g Γ → IsNull g Γ → (∀ l, 0 ≤ along Scl Γ l) →
      (∀ l, 0 < 1 - α / 3 * scal g (Γ l)) →
      Differentiable ℝ θ → (∀ l, deriv θ l ≤ -(θ l) ^ 2 / 2 - along (Ric g) Γ l) →
      (∀ l, θ l = 0) ∧ (∀ l, along S Γ l = 0) ∧ (∀ l, along Scl Γ l = 0) ∧
      (∀ l, α * deriv (fun s => scal g (Γ s)) l = 0) ∧ anec S Γ = 0) ∧
    -- (3') the ladder's law `T_anom α 0`
    (∀ (α : ℝ) (g : Metric) (S : Stress) (Γ : ℝ → Pt) (θ : ℝ → ℝ), IsSpacetime g →
      S ∈ T_anom α 0 g → FieldEq g S → IsCompleteGeodesic g Γ → IsNull g Γ →
      (∀ l, 0 < 1 - α / 3 * scal g (Γ l)) →
      Differentiable ℝ θ → (∀ l, deriv θ l ≤ -(θ l) ^ 2 / 2 - along (Ric g) Γ l) →
      anec S Γ = 0) ∧
    -- (4) second-order kernel
    (∀ (α β ε₀ : ℝ) (κ ν r2 p c : ℝ → ℝ → ℝ) (κ1 κ2 d0 d1 p1 c0 : ℝ → ℝ), 0 < ε₀ →
      (∀ ε l, 0 < ε → ε < ε₀ →
        (1 - ε * c ε l) * κ ε l = ν ε l - ε * (α / 3) * r2 ε l - ε * β * p ε l) →
      (∀ l, ∃ C : ℝ, ∀ ε, 0 < ε → ε < ε₀ → -(C * ε ^ 3) ≤ ν ε l) →
      (∀ l, Filter.Tendsto (fun ε => (κ ε l - ε * κ1 l - ε ^ 2 * κ2 l) / ε ^ 2)
        (nhdsWithin 0 (Set.Ioi 0)) (nhds 0)) →
      (∀ l, Filter.Tendsto (fun ε => (r2 ε l - d0 l - ε * d1 l) / ε)
        (nhdsWithin 0 (Set.Ioi 0)) (nhds 0)) →
      (∀ l, Filter.Tendsto (fun ε => p ε l / ε) (nhdsWithin 0 (Set.Ioi 0)) (nhds (p1 l))) →
      (∀ l, Filter.Tendsto (fun ε => c ε l) (nhdsWithin 0 (Set.Ioi 0)) (nhds (c0 l))) →
      (∀ l, 0 ≤ κ1 l + α / 3 * d0 l) ∧
      (∀ l, κ1 l + α / 3 * d0 l = 0 → 0 ≤ κ2 l + α / 3 * d1 l - c0 l * κ1 l + β * p1 l) ∧
      (∀ (R1 dR1 : ℝ → ℝ) (C : ℝ), (∀ l, κ1 l = 0) → (∀ l, d0 l = 0) → (∀ l, p1 l = 0) →
        (∀ l, HasDerivAt R1 (dR1 l) l) → (∀ l, HasDerivAt dR1 (d1 l) l) →
        (∀ l, |R1 l| ≤ C) → Integrable d1 → Integrable κ2 → 0 ≤ ∫ l, κ2 l)) := by
  refine ⟨TQ_null, ?_, ?_, ?_, ?_⟩
  · intro α β g S Scl Γ hsp hE hS hgeo hnull
    obtain ⟨h1, h2, h3⟩ := onshell_along α β hsp hE hS hgeo hnull
    have hd : deriv (fun s => scal g (Γ s)) = fun s => ∑ μ, pd μ (scal g) (Γ s) * vel Γ s μ :=
      funext fun l => (h1 l).deriv
    refine ⟨fun l => (h1 l).differentiableAt, fun l => ?_, fun l => ?_⟩
    · rw [hd]; exact (h2 l).differentiableAt
    · rw [hd, (h2 l).deriv]; exact h3 l
  · intro α g S Scl Γ θ hsp hE hS hgeo hnull hν hf hθ hric
    exact r2_rigidity α hsp hE hS hgeo hnull hν hf hθ hric
  · intro α g S Γ θ hsp hS hE hgeo hnull hf hθ hric
    obtain ⟨-, -, Scl, hScl, hdec⟩ := hS
    exact (r2_rigidity α hsp hE hdec hgeo hnull
      (fun l => hScl.2 (Γ l) (vel Γ l) (hnull l).2) hf hθ hric).2.2.2.2
  · intro α β ε₀ κ ν r2 p c κ1 κ2 d0 d1 p1 c0 hε hid hν hκ hr hp hc
    obtain ⟨ha, hb⟩ :=
      second_order_kernel α β ε₀ κ ν r2 p c κ1 κ2 d0 d1 p1 c0 hε hid hν hκ hr hp hc
    refine ⟨ha, hb, ?_⟩
    intro R1 dR1 C hκ1 hd0 hp1 hR1 hdR1 hC hint hκ2
    have h0 : ∫ l, d1 l = 0 := integral_dd_zero hR1 hdR1 hint hC
    have hpt : ∀ l, 0 ≤ κ2 l + α / 3 * d1 l := fun l => by
      have := hb l (by rw [hκ1 l, hd0 l]; ring)
      rw [hκ1 l, hp1 l] at this; linarith
    have h1 : 0 ≤ ∫ l, (κ2 l + α / 3 * d1 l) := integral_nonneg hpt
    rw [integral_add hκ2 (hint.const_mul _), integral_const_mul, h0] at h1
    linarith

end MasterConjecture
