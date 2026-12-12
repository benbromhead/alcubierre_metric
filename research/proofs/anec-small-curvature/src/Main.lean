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


/-! ### Rung M4 (quantitative `A_eff`): small curvature in anomaly units -/

/-- Admissibility criterion "the metric is a spatially flat FRW metric of the chart". -/
def A_frw : Admissibility := fun g _ =>
  ∃ a : ℝ → ℝ, ContDiff ℝ ∞ a ∧ (∀ t, 0 < a t) ∧ g = frw a

/-- `lam` is a real eigenvalue of the Ricci tensor relative to the metric at `x`:
`R_ab v^b = lam g_ab v^b` for some non-zero vector `v`. -/
def IsRicEigen (g : Metric) (x : Pt) (lam : ℝ) : Prop :=
  ∃ v : Fin 4 → ℝ, v ≠ 0 ∧ ∀ i : Fin 4, ∑ j, Ric g x i j * v j = lam * ∑ j, g x i j * v j

/-- **Small curvature in anomaly units, `A_small[α, β; c]`**: at every point of the chart
`|α| |R| ≤ c`, and `|β| |lam| ≤ c` for every real eigenvalue `lam` of the Ricci tensor relative to
the metric. The predicate is covariant and does not depend on the stress tensor. On flat FRW it is
characterised by clause (1) of the theorem below. -/
def A_small (α β c : ℝ) : Admissibility := fun g _ =>
  ∀ x : Pt, |α| * |scal g x| ≤ c ∧ ∀ lam : ℝ, IsRicEigen g x lam → |β| * |lam| ≤ c

/-- Hubble rate `H = ȧ/a` of a scale factor `a(t)` (cosmic time). -/
def hub (a : ℝ → ℝ) (t : ℝ) : ℝ := deriv a t / a t

/-! FRW with spatial curvature `k` (`k = 0, 1, -1`: flat, closed, open), as functions of cosmic
time: `a` scale factor, `H = ȧ/a`, `H1, H2, H3` the first three derivatives of `H`;
`X = H² + k/a²`, `Y = Ḣ - k/a²`, `R = 6 (Y + 2X)`. -/

/-- `f = 1 - (α/3) R = 1 - 2α (Ḣ + 2H² + k/a²)` on FRW with spatial curvature `k`. -/
def fK (α k : ℝ) (a H H1 : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * α * (H1 t + 2 * H t ^ 2 + k / a t ^ 2)

/-- `N = ρ + p` of the classical part `G - T^Q[α, β]` on FRW with spatial curvature `k`:
`N = -2 Y F + 2α (Ÿ + 3HẎ + 4Y(Ḣ - H²))`, `F = f - 2βX`, `Ẏ = Ḧ + 2kH/a²`,
`Ÿ = H⃛ + 2k(Ḣ - 2H²)/a²`. For `k = 0` it is
`-2Ḣ + 4βH²Ḣ + α(12Ḣ² + 6HḦ + 2H⃛)`. -/
def NK (α β k : ℝ) (a H H1 H2 H3 : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * (H1 t - k / a t ^ 2) * (fK α k a H H1 t - 2 * β * (H t ^ 2 + k / a t ^ 2))
    + 2 * α * (H3 t + 2 * k * (H1 t - 2 * H t ^ 2) / a t ^ 2
      + 3 * H t * (H2 t + 2 * k * H t / a t ^ 2)
      + 4 * (H1 t - k / a t ^ 2) * (H1 t - H t ^ 2))

/-- With `n = ν/a`, where `ν = ω'(η)/ω(η)` for a positive solution `ω` of `ω'' = -kω` in conformal
time `η` (so `u = aω` is the conformal factor to a flat metric along a null geodesic and
`θ = H/a + ν/a²` its logarithmic affine derivative):
`A = 2X - (8/3) aHθ + a²θ² = H²/3 + 2k/a² - (2/3)Hn + n²`. -/
def AK (k : ℝ) (a H ν : ℝ → ℝ) (t : ℝ) : ℝ :=
  H t ^ 2 / 3 + 2 * k / a t ^ 2 - 2 / 3 * H t * (ν t / a t) + (ν t / a t) ^ 2

/-- `B = X - aHθ + a²θ²/3 = H²/3 + k/a² - (1/3)Hn + n²/3`, `n = ν/a`. -/
def BK (k : ℝ) (a H ν : ℝ → ℝ) (t : ℝ) : ℝ :=
  H t ^ 2 / 3 + k / a t ^ 2 - 1 / 3 * H t * (ν t / a t) + (ν t / a t) ^ 2 / 3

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

/-! ### Small-curvature kernel: a Lyapunov function valid for every spatial curvature -/

/-- **Abstract kernel.** Along a null geodesic (cosmic-time parametrisation, weight `a`, so that
`a⁻¹ d/dt` is the affine derivative): `θ' = -θ² - κ/2` (conformal Raychaudhuri equation,
`κ = R_kk`), `f'' = (f - 2βX) κ - T` (null-null field equation, `T = S_cl,kk ≥ 0`), `X' = -pκ`,
`p' = X - sκ/2`, `s' = 2p`. If `f > 0`, `4β(2X - (8/3)pθ + sθ²) ≤ f`,
`|4β(X - pθ + sθ²/3)| ≤ f` and the affine parameter is onto `ℝ`, then
`θ ≡ 0`, `f' ≡ 0`, `T ≡ 0`, `κ ≡ 0`. -/
theorem small_kernel {β : ℝ} {a θ f f1 X p s κ T : ℝ → ℝ}
    (ha : Continuous a) (hapos : ∀ t, 0 < a t)
    (hθ : ∀ t, HasDerivAt θ (a t * (-(θ t) ^ 2 - κ t / 2)) t)
    (hf : ∀ t, HasDerivAt f (a t * f1 t) t)
    (hf1 : ∀ t, HasDerivAt f1 (a t * ((f t - 2 * β * X t) * κ t - T t)) t)
    (hX : ∀ t, HasDerivAt X (a t * (-(p t) * κ t)) t)
    (hp : ∀ t, HasDerivAt p (a t * (X t - s t * κ t / 2)) t)
    (hs : ∀ t, HasDerivAt s (a t * (2 * p t)) t)
    (hT : ∀ t, 0 ≤ T t) (hfpos : ∀ t, 0 < f t)
    (hA : ∀ t, 4 * β * (2 * X t - 8 / 3 * p t * θ t + s t * θ t ^ 2) ≤ f t)
    (hB : ∀ t, |4 * β * (X t - p t * θ t + s t / 3 * θ t ^ 2)| ≤ f t)
    (hsurj : ∀ M : ℝ, ∃ t, (∫ u in (0:ℝ)..t, a u) = M) :
    ∀ t, θ t = 0 ∧ f1 t = 0 ∧ T t = 0 ∧ κ t = 0 := by
  set B : ℝ → ℝ := fun t => X t - p t * θ t + s t / 3 * θ t ^ 2 with hBdef
  set W : ℝ → ℝ := fun t => f1 t + 2 * θ t * f t - 4 * β * (θ t * B t) with hWdef
  set Z : ℝ → ℝ := fun t => W t / f t with hZdef
  set E : ℝ → ℝ := fun t => -(T t / f t) - (f1 t / f t) ^ 2 - 2 * θ t ^ 2
      + 4 * β * (2 * X t - 8 / 3 * p t * θ t + s t * θ t ^ 2) / f t * θ t ^ 2
      + 4 * β * B t / f t * (f1 t / f t) * θ t with hEdef
  have dB : ∀ t, HasDerivAt B (a t * (-(p t) * κ t / 2 - X t * θ t + 5 / 3 * p t * θ t ^ 2
      + s t * κ t * θ t / 6 - 2 / 3 * s t * θ t ^ 3)) t := fun t => by
    have h1 := ((hX t).sub ((hp t).mul (hθ t))).add (((hs t).div_const 3).mul ((hθ t).pow 2))
    refine h1.congr_deriv ?_
    simp only [Pi.pow_apply]
    ring
  have dW : ∀ t, HasDerivAt W (a t * (-(T t) - 2 * θ t ^ 2 * f t + 2 * θ t * f1 t
      + 4 * β * θ t ^ 2 * (2 * X t - 8 / 3 * p t * θ t + s t * θ t ^ 2))) t := fun t => by
    have h1 := ((hf1 t).add (((hθ t).const_mul 2).mul (hf t))).sub
      (((hθ t).mul (dB t)).const_mul (4 * β))
    refine h1.congr_deriv ?_
    simp only [hBdef]
    ring
  have dZ : ∀ t, HasDerivAt Z (a t * E t) t := fun t => by
    have hft : f t ≠ 0 := (hfpos t).ne'
    have h1 := (dW t).div (hf t) hft
    refine h1.congr_deriv ?_
    simp only [hEdef, hWdef, hBdef]
    field_simp
    ring
  -- the two inequalities for `E`
  have hE : ∀ t, E t ≤ -(T t / f t) - ((f1 t / f t) ^ 2 + θ t ^ 2) / 2 ∧
      E t ≤ -(1 / 20) * Z t ^ 2 := fun t => by
    have hft := hfpos t
    have hTf : 0 ≤ T t / f t := div_nonneg (hT t) hft.le
    obtain ⟨σ, hσ⟩ : ∃ σ : ℝ, σ = f1 t / f t := ⟨_, rfl⟩
    obtain ⟨e, he⟩ : ∃ e : ℝ, e = 4 * β * B t / f t := ⟨_, rfl⟩
    obtain ⟨eA, heA⟩ : ∃ eA : ℝ,
      eA = 4 * β * (2 * X t - 8 / 3 * p t * θ t + s t * θ t ^ 2) / f t := ⟨_, rfl⟩
    have heA1 : eA ≤ 1 := by rw [heA, div_le_one hft]; exact hA t
    have he1 : |e| ≤ 1 := by
      rw [he, abs_div, abs_of_pos hft, div_le_one hft]; exact hB t
    obtain ⟨hel, heu⟩ := abs_le.mp he1
    have eE : E t = -(T t / f t) - σ ^ 2 - 2 * θ t ^ 2 + eA * θ t ^ 2 + e * σ * θ t := by
      simp only [hEdef, hσ, he, heA]
    have eZ : Z t = σ + (2 - e) * θ t := by
      simp only [hZdef, hWdef, hσ, he]
      field_simp
      ring
    have h1 : e * σ * θ t ≤ (σ ^ 2 + θ t ^ 2) / 2 := by
      nlinarith [mul_nonneg (sub_nonneg.mpr heu) (sq_nonneg (σ + θ t)),
        mul_nonneg (by linarith : (0:ℝ) ≤ 1 + e) (sq_nonneg (σ - θ t))]
    have h9 : (2 - e) ^ 2 ≤ 9 := by nlinarith
    have h2 : (σ + (2 - e) * θ t) ^ 2 ≤ 10 * (σ ^ 2 + θ t ^ 2) := by
      nlinarith [sq_nonneg (3 * σ - (2 - e) / 3 * θ t),
        mul_nonneg (sub_nonneg.mpr h9) (sq_nonneg (θ t))]
    have h3 : eA * θ t ^ 2 ≤ θ t ^ 2 := by nlinarith [sq_nonneg (θ t)]
    rw [eE, eZ, ← hσ]
    constructor
    · linarith
    · linarith
  -- Riccati rigidity
  have hZ0 : ∀ t, Z t = 0 := by
    refine riccati_weight (c := 1 / 20) (by norm_num) dZ ha hapos (fun t => ?_) hsurj
    have h := (hE t).2
    have hat := hapos t
    calc a t * E t ≤ a t * (-(1 / 20) * Z t ^ 2) := mul_le_mul_of_nonneg_left h hat.le
      _ = -(1 / 20) * a t * Z t ^ 2 := by ring
  have hE0 : ∀ t, E t = 0 := fun t => by
    have h0 : HasDerivAt Z 0 t := by
      have e : Z = fun _ => (0:ℝ) := funext hZ0
      rw [e]; exact hasDerivAt_const t 0
    have h1 := (dZ t).unique h0
    exact (mul_eq_zero.mp h1).resolve_left (hapos t).ne'
  have hθ0 : ∀ t, θ t = 0 := fun t => by
    have h := (hE t).1
    rw [hE0 t] at h
    have hTf : 0 ≤ T t / f t := div_nonneg (hT t) (hfpos t).le
    nlinarith [sq_nonneg (θ t), sq_nonneg (f1 t / f t)]
  intro t
  have h := (hE t).1
  rw [hE0 t] at h
  have hft := hfpos t
  have hTf : 0 ≤ T t / f t := div_nonneg (hT t) hft.le
  have hσ0 : f1 t / f t = 0 := by nlinarith [sq_nonneg (θ t), sq_nonneg (f1 t / f t)]
  have hT0 : T t / f t = 0 := by nlinarith [sq_nonneg (θ t), sq_nonneg (f1 t / f t)]
  refine ⟨hθ0 t, ?_, ?_, ?_⟩
  · rcases div_eq_zero_iff.mp hσ0 with h' | h'
    · exact h'
    · exact absurd h' hft.ne'
  · rcases div_eq_zero_iff.mp hT0 with h' | h'
    · exact h'
    · exact absurd h' hft.ne'
  · have h0 : HasDerivAt θ 0 t := by
      have e : θ = fun _ => (0:ℝ) := funext hθ0
      rw [e]; exact hasDerivAt_const t 0
    have h1 := (hθ t).unique h0
    have h2 := (mul_eq_zero.mp h1).resolve_left (hapos t).ne'
    rw [hθ0 t] at h2
    linarith

/-- **FRW kernel for every spatial curvature `k`** (clause (5)). -/
theorem frwK_kernel (α β k : ℝ) (a H H1 H2 H3 ν : ℝ → ℝ)
    (ha : Continuous a) (hapos : ∀ t, 0 < a t)
    (hda : ∀ t, HasDerivAt a (H t * a t) t)
    (hH : ∀ t, HasDerivAt H (H1 t) t) (hH1 : ∀ t, HasDerivAt H1 (H2 t) t)
    (hH2 : ∀ t, HasDerivAt H2 (H3 t) t)
    (hν : ∀ t, HasDerivAt ν (-(k + ν t ^ 2) / a t) t)
    (hN : ∀ t, 0 ≤ NK α β k a H H1 H2 H3 t)
    (hf : ∀ t, 0 < fK α k a H H1 t)
    (hA : ∀ t, 4 * β * AK k a H ν t ≤ fK α k a H H1 t)
    (hB : ∀ t, |4 * β * BK k a H ν t| ≤ fK α k a H H1 t)
    (hsurj : ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) :
    ∀ t, H t = -(ν t) / a t ∧ H1 t = k / a t ^ 2 ∧ NK α β k a H H1 H2 H3 t = 0 := by
  have hne : ∀ t, a t ≠ 0 := fun t => (hapos t).ne'
  have hne2 : ∀ t, a t ^ 2 ≠ 0 := fun t => pow_ne_zero 2 (hne t)
  set θ : ℝ → ℝ := fun t => H t / a t + ν t / a t ^ 2 with hθdef
  set f1 : ℝ → ℝ := fun t =>
    -2 * α * (H2 t + 4 * (H t * H1 t) - 2 * k * (H t / a t ^ 2)) / a t with hf1def
  set X : ℝ → ℝ := fun t => H t ^ 2 + k / a t ^ 2 with hXdef
  set p : ℝ → ℝ := fun t => a t * H t with hpdef
  set s : ℝ → ℝ := fun t => a t ^ 2 with hsdef
  set κ : ℝ → ℝ := fun t => -2 * (H1 t - k / a t ^ 2) / a t ^ 2 with hκdef
  set T : ℝ → ℝ := fun t => NK α β k a H H1 H2 H3 t / a t ^ 2 with hTdef
  have dk : ∀ t, HasDerivAt (fun t => k / a t ^ 2) (-(2 * k * H t) / a t ^ 2) t := fun t => by
    have h1 := (hasDerivAt_const t k).div ((hda t).pow 2) (hne2 t)
    refine h1.congr_deriv ?_
    have := hne t
    simp only [Pi.pow_apply]
    field_simp
    ring
  have dθ : ∀ t, HasDerivAt θ (a t * (-(θ t) ^ 2 - κ t / 2)) t := fun t => by
    have h1 := ((hH t).div (hda t) (hne t)).add ((hν t).div ((hda t).pow 2) (hne2 t))
    refine h1.congr_deriv ?_
    have := hne t
    simp only [hθdef, hκdef, Pi.pow_apply]
    field_simp
    ring
  have df : ∀ t, HasDerivAt (fK α k a H H1) (a t * f1 t) t := fun t => by
    have h1 := ((((hH1 t).add (((hH t).pow 2).const_mul 2)).add (dk t)).const_mul
      (2 * α)).const_sub 1
    refine h1.congr_deriv ?_
    have := hne t
    simp only [hf1def, Pi.pow_apply]
    field_simp
    ring
  have dHa2 : ∀ t, HasDerivAt (fun t => H t / a t ^ 2)
      ((H1 t - 2 * H t ^ 2) / a t ^ 2) t := fun t => by
    have h1 := (hH t).div ((hda t).pow 2) (hne2 t)
    refine h1.congr_deriv ?_
    have := hne t
    simp only [Pi.pow_apply]
    field_simp
    ring
  have df1 : ∀ t, HasDerivAt f1
      (a t * ((fK α k a H H1 t - 2 * β * X t) * κ t - T t)) t := fun t => by
    have h1 := ((((hH2 t).add (((hH t).mul (hH1 t)).const_mul 4)).sub
      ((dHa2 t).const_mul (2 * k))).const_mul (-2 * α)).div (hda t) (hne t)
    refine h1.congr_deriv ?_
    have := hne t
    simp only [hXdef, hκdef, hTdef, NK, fK, Pi.pow_apply, Pi.add_apply, Pi.sub_apply, Pi.mul_apply]
    field_simp
    ring
  have dX : ∀ t, HasDerivAt X (a t * (-(p t) * κ t)) t := fun t => by
    have h1 := ((hH t).pow 2).add (dk t)
    refine h1.congr_deriv ?_
    have := hne t
    simp only [hpdef, hκdef, Pi.pow_apply]
    field_simp
    ring
  have dp : ∀ t, HasDerivAt p (a t * (X t - s t * κ t / 2)) t := fun t => by
    have h1 := (hda t).mul (hH t)
    refine h1.congr_deriv ?_
    have := hne t
    simp only [hXdef, hsdef, hκdef]
    field_simp
    ring
  have ds : ∀ t, HasDerivAt s (a t * (2 * p t)) t := fun t => by
    have h1 := (hda t).pow 2
    refine h1.congr_deriv ?_
    simp only [hpdef]
    ring
  have hT : ∀ t, 0 ≤ T t := fun t => div_nonneg (hN t) (sq_nonneg _)
  have eA : ∀ t, 2 * X t - 8 / 3 * p t * θ t + s t * θ t ^ 2 = AK k a H ν t := fun t => by
    have := hne t
    simp only [hXdef, hpdef, hsdef, hθdef, AK]
    field_simp
    ring
  have eB : ∀ t, X t - p t * θ t + s t / 3 * θ t ^ 2 = BK k a H ν t := fun t => by
    have := hne t
    simp only [hXdef, hpdef, hsdef, hθdef, BK]
    field_simp
    ring
  have main := small_kernel (β := β) ha hapos dθ df df1 dX dp ds hT hf
    (fun t => by rw [eA t]; exact hA t) (fun t => by rw [eB t]; exact hB t) hsurj
  intro t
  obtain ⟨h1, -, h3, h4⟩ := main t
  have hat := hne t
  refine ⟨?_, ?_, ?_⟩
  · have e : H t / a t + ν t / a t ^ 2 = 0 := h1
    field_simp at e
    field_simp
    linarith
  · have e : -2 * (H1 t - k / a t ^ 2) / a t ^ 2 = 0 := h4
    rcases div_eq_zero_iff.mp e with h' | h'
    · linarith
    · exact absurd h' (hne2 t)
  · have e : NK α β k a H H1 H2 H3 t / a t ^ 2 = 0 := h3
    rcases div_eq_zero_iff.mp e with h' | h'
    · exact h'
    · exact absurd h' (hne2 t)

/-- Clause (6): open FRW. -/
theorem open_kernel (α β : ℝ) (a H H1 H2 H3 : ℝ → ℝ)
    (ha : Continuous a) (hapos : ∀ t, 0 < a t)
    (hda : ∀ t, HasDerivAt a (H t * a t) t)
    (hH : ∀ t, HasDerivAt H (H1 t) t) (hH1 : ∀ t, HasDerivAt H1 (H2 t) t)
    (hH2 : ∀ t, HasDerivAt H2 (H3 t) t)
    (hN : ∀ t, 0 ≤ NK α β (-1) a H H1 H2 H3 t)
    (hf : ∀ t, 0 < fK α (-1) a H H1 t)
    (hA : ∀ t, 4 * β * AK (-1) a H (fun _ => 1) t ≤ fK α (-1) a H H1 t)
    (hB : ∀ t, |4 * β * BK (-1) a H (fun _ => 1) t| ≤ fK α (-1) a H H1 t) :
    ¬ ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M := by
  intro hsurj
  have hν : ∀ t, HasDerivAt (fun _ : ℝ => (1:ℝ)) (-(-1 + (1:ℝ) ^ 2) / a t) t := fun t => by
    have h := hasDerivAt_const t (1:ℝ)
    have e : -(-1 + (1:ℝ) ^ 2) / a t = 0 := by norm_num
    rw [e]; exact h
  have main := frwK_kernel α β (-1) a H H1 H2 H3 (fun _ => 1) ha hapos hda hH hH1 hH2 hν hN hf
    hA hB hsurj
  -- `ȧ = -1`, so `a(t) = a(0) - t` vanishes at `t = a(0)`
  have hd : ∀ t, HasDerivAt (fun t => a t + t) 0 t := fun t => by
    have h1 := (hda t).add (hasDerivAt_id t)
    refine h1.congr_deriv ?_
    have e := (main t).1
    have := (hapos t).ne'
    rw [e]
    field_simp
    ring
  have hconst : ∀ t, a t + t = a 0 + 0 := fun t =>
    is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  have h := hconst (a 0)
  have := hapos (a 0)
  have := hapos 0
  linarith

/-- Clause (7): closed FRW with a bounded `ν`. -/
theorem closed_kernel (α β C : ℝ) (a H H1 H2 H3 ν : ℝ → ℝ)
    (ha : Continuous a) (hapos : ∀ t, 0 < a t)
    (hda : ∀ t, HasDerivAt a (H t * a t) t)
    (hH : ∀ t, HasDerivAt H (H1 t) t) (hH1 : ∀ t, HasDerivAt H1 (H2 t) t)
    (hH2 : ∀ t, HasDerivAt H2 (H3 t) t)
    (hν : ∀ t, HasDerivAt ν (-(1 + ν t ^ 2) / a t) t) (hνb : ∀ t, |ν t| ≤ C)
    (hN : ∀ t, 0 ≤ NK α β 1 a H H1 H2 H3 t)
    (hf : ∀ t, 0 < fK α 1 a H H1 t)
    (hA : ∀ t, 4 * β * AK 1 a H ν t ≤ fK α 1 a H H1 t)
    (hB : ∀ t, |4 * β * BK 1 a H ν t| ≤ fK α 1 a H H1 t) :
    ¬ ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M := by
  intro hsurj
  have main := frwK_kernel α β 1 a H H1 H2 H3 ν ha hapos hda hH hH1 hH2 hν hN hf hA hB hsurj
  have hC : 0 ≤ C := le_trans (abs_nonneg _) (hνb 0)
  have hda' : ∀ t, HasDerivAt a (-(ν t)) t := fun t => by
    refine (hda t).congr_deriv ?_
    have e := (main t).1
    have := (hapos t).ne'
    rw [e]
    field_simp
  -- first integral `a² / (1 + ν²)`
  have hpos1 : ∀ t, 0 < 1 + ν t ^ 2 := fun t => by positivity
  have hd : ∀ t, HasDerivAt (fun t => a t ^ 2 / (1 + ν t ^ 2)) 0 t := fun t => by
    have h1 := ((hda' t).pow 2).div (((hν t).pow 2).const_add 1) (hpos1 t).ne'
    refine h1.congr_deriv ?_
    have := (hapos t).ne'
    have := (hpos1 t).ne'
    simp only [Pi.pow_apply]
    field_simp
    ring
  have hconst : ∀ t, a t ^ 2 / (1 + ν t ^ 2) = a 0 ^ 2 / (1 + ν 0 ^ 2) := fun t =>
    is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  -- `a` is bounded
  set K : ℝ := a 0 ^ 2 / (1 + ν 0 ^ 2) * (1 + C ^ 2) + 1 with hK
  have hK0 : 0 ≤ a 0 ^ 2 / (1 + ν 0 ^ 2) := div_nonneg (sq_nonneg _) (hpos1 0).le
  have hKpos : 0 < K := by
    have : 0 ≤ a 0 ^ 2 / (1 + ν 0 ^ 2) * (1 + C ^ 2) := mul_nonneg hK0 (by positivity)
    linarith
  have habd : ∀ t, a t ≤ K := fun t => by
    have h1 : a t ^ 2 = a 0 ^ 2 / (1 + ν 0 ^ 2) * (1 + ν t ^ 2) := by
      rw [← hconst t]; field_simp [(hpos1 t).ne']
    have h2 : ν t ^ 2 ≤ C ^ 2 := by
      have := hνb t
      nlinarith [abs_nonneg (ν t), sq_abs (ν t)]
    have h3 : a t ^ 2 ≤ a 0 ^ 2 / (1 + ν 0 ^ 2) * (1 + C ^ 2) := by
      rw [h1]; exact mul_le_mul_of_nonneg_left (by linarith) hK0
    nlinarith [sq_nonneg (a t - 1)]
  -- `ν + t / K` is antitone
  have hd2 : ∀ t, HasDerivAt (fun t => ν t + t / K) (-(1 + ν t ^ 2) / a t + 1 / K) t :=
    fun t => (hν t).add ((hasDerivAt_id t).div_const K)
  have hanti : Antitone (fun t => ν t + t / K) := by
    apply antitone_of_deriv_nonpos
    · intro t; exact (hd2 t).differentiableAt
    · intro t
      rw [(hd2 t).deriv]
      have hat := hapos t
      have h1 : 1 / K ≤ 1 / a t := one_div_le_one_div_of_le hat (habd t)
      have h2 : 1 / a t ≤ (1 + ν t ^ 2) / a t :=
        div_le_div_of_nonneg_right (by nlinarith [sq_nonneg (ν t)]) hat.le
      have e : -(1 + ν t ^ 2) / a t = -((1 + ν t ^ 2) / a t) := by ring
      rw [e]
      linarith
  have h : ν (K * (2 * C + 1)) + K * (2 * C + 1) / K ≤ ν 0 + 0 / K :=
    hanti (show (0:ℝ) ≤ K * (2 * C + 1) by positivity)
  have e : K * (2 * C + 1) / K = 2 * C + 1 := by field_simp
  rw [e, zero_div] at h
  have h1 := abs_le.mp (hνb 0)
  have h2 := abs_le.mp (hνb (K * (2 * C + 1)))
  linarith

/-! ### Flat FRW bridge -/

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

/-- Clause (1). -/
lemma A_small_frw_iff (α β c : ℝ) (S : Stress) :
    A_small α β c (frw a) S ↔ ∀ t,
      |α| * |6 * (deriv (hub a) t + 2 * hub a t ^ 2)| ≤ c ∧
      |β| * |3 * (deriv (hub a) t + hub a t ^ 2)| ≤ c ∧
      |β| * |deriv (hub a) t + 3 * hub a t ^ 2| ≤ c := by
  have hs : ∀ x : Pt, scal (frw a) x = 6 * (deriv (hub a) (x 0) + 2 * hub a (x 0) ^ 2) :=
    fun x => by rw [scal_frw ha hpos]; rfl
  constructor
  · intro h t
    obtain ⟨h1, h2⟩ := h (fun _ => t)
    rw [hs] at h1
    refine ⟨h1, h2 _ ⟨![1, 0, 0, 0], ?_, ?_⟩, h2 _ ⟨![0, 1, 0, 0], ?_, ?_⟩⟩
    · intro h0
      have := congrFun h0 0
      simp at this
    · intro i
      simp only [ric_frw ha hpos, frw_apply]
      fin_cases i <;> simp [Fin.sum_univ_four, RicF, gF] <;> ring
    · intro h0
      have := congrFun h0 1
      simp at this
    · intro i
      simp only [ric_frw ha hpos, frw_apply]
      fin_cases i <;> simp [Fin.sum_univ_four, RicF, gF] <;> ring
  · intro h x
    obtain ⟨h1, h2, h3⟩ := h (x 0)
    refine ⟨by rw [hs]; exact h1, ?_⟩
    rintro lam ⟨v, hv, hev⟩
    have hat : a (x 0) ≠ 0 := (hpos _).ne'
    have hat2 : a (x 0) ^ 2 ≠ 0 := pow_ne_zero 2 hat
    have e0 : -3 * (deriv (hub a) (x 0) + hub a (x 0) ^ 2) * v 0 = lam * (-(v 0)) := by
      have := hev 0
      simp only [ric_frw ha hpos, frw_apply] at this
      simpa [Fin.sum_univ_four, RicF, gF] using this
    have ei : ∀ i : Fin 4, i ≠ 0 → (deriv (hub a) (x 0) + 3 * hub a (x 0) ^ 2) * a (x 0) ^ 2 * v i
        = lam * (a (x 0) ^ 2 * v i) := fun i hi => by
      have := hev i
      simp only [ric_frw ha hpos, frw_apply] at this
      fin_cases i
      · exact absurd rfl hi
      · simpa [Fin.sum_univ_four, RicF, gF] using this
      · simpa [Fin.sum_univ_four, RicF, gF] using this
      · simpa [Fin.sum_univ_four, RicF, gF] using this
    by_cases hv0 : v 0 = 0
    · obtain ⟨i, hi⟩ : ∃ i, v i ≠ 0 := by
        by_contra hcon
        push_neg at hcon
        exact hv (funext hcon)
      have hi0 : i ≠ 0 := fun h => hi (h ▸ hv0)
      have hne : a (x 0) ^ 2 * v i ≠ 0 := mul_ne_zero hat2 hi
      have hl : lam = deriv (hub a) (x 0) + 3 * hub a (x 0) ^ 2 := by
        apply mul_right_cancel₀ hne
        have := ei i hi0
        linarith
      rw [hl]; exact h3
    · have hl : lam = 3 * (deriv (hub a) (x 0) + hub a (x 0) ^ 2) := by
        apply mul_right_cancel₀ hv0
        linarith
      rw [hl]; exact h2

lemma frw_surj {Γ : ℝ → Pt} (hgeo : IsCompleteGeodesic (frw a) Γ) (hnull : IsNull (frw a) Γ) :
    ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M := by
  obtain ⟨⟨q0, c, hq0, hLτ⟩, -⟩ := frw_null_geodesic ha hpos hgeo hnull
  intro M
  refine ⟨Γ ((M - c) / q0) 0, ?_⟩
  rw [hLτ]
  field_simp
  ring

/-- Flat FRW rigidity from the kernel (`k = 0`, `ν = 0`). -/
lemma frw_static_of_small {α β c : ℝ} (hc : c ≤ 9 / 11) {S : Stress}
    (hS : S ∈ T_anom α β (frw a)) (hE : FieldEq (frw a) S)
    (hsm : A_small α β c (frw a) S)
    (hsurj : ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) : ∀ t, hub a t = 0 := by
  have hb := (A_small_frw_iff ha hpos α β c S).mp hsm
  -- bounds in linear form
  have hbd : ∀ t, 8 / 11 ≤ 1 - 2 * α * (deriv (hub a) t + 2 * hub a t ^ 2) ∧
      |4 * β * (hub a t ^ 2 / 3)| ≤ 8 / 11 := fun t => by
    obtain ⟨h1, h2, h3⟩ := hb t
    rw [← abs_mul] at h1 h2 h3
    obtain ⟨h1l, h1u⟩ := abs_le.mp h1
    obtain ⟨h2l, h2u⟩ := abs_le.mp h2
    obtain ⟨h3l, h3u⟩ := abs_le.mp h3
    refine ⟨by nlinarith, ?_⟩
    rw [abs_le]
    constructor <;> nlinarith
  have hν : ∀ t, HasDerivAt (fun _ : ℝ => (0:ℝ)) (-(0 + (0:ℝ) ^ 2) / a t) t := fun t => by
    have h := hasDerivAt_const t (0:ℝ)
    have e : -(0 + (0:ℝ) ^ 2) / a t = 0 := by norm_num
    rw [e]; exact h
  have eN : ∀ t, NK α β 0 a (hub a) (deriv (hub a)) (deriv (deriv (hub a)))
      (deriv (deriv (deriv (hub a)))) t = Nfun α β a t := fun t => by
    simp only [NK, fK, Nfun]
    ring
  have ef : ∀ t, fK α 0 a (hub a) (deriv (hub a)) t
      = 1 - 2 * α * (deriv (hub a) t + 2 * hub a t ^ 2) := fun t => by
    simp only [fK]
    ring
  have eA : ∀ t, AK 0 a (hub a) (fun _ => 0) t = hub a t ^ 2 / 3 := fun t => by
    simp only [AK]
    ring
  have eB : ∀ t, BK 0 a (hub a) (fun _ => 0) t = hub a t ^ 2 / 3 := fun t => by
    simp only [BK]
    ring
  have main := frwK_kernel α β 0 a (hub a) (deriv (hub a)) (deriv (deriv (hub a)))
    (deriv (deriv (deriv (hub a)))) (fun _ => 0) ha.continuous hpos (hasDerivAt_a ha hpos)
    (hasDerivAt_hub ha hpos) (hasDerivAt_hub1 ha hpos) (hasDerivAt_hub2 ha hpos) hν
    (fun t => by rw [eN t]; exact Nfun_nonneg_of_mem ha hpos hS hE t)
    (fun t => by rw [ef t]; linarith [(hbd t).1])
    (fun t => by
      rw [ef t, eA t]
      have h1 := (hbd t).1
      have h2 := (abs_le.mp (hbd t).2).2
      linarith)
    (fun t => by
      rw [ef t, eB t]
      exact le_trans (hbd t).2 (hbd t).1)
    hsurj
  intro t
  have h := (main t).1
  simpa using h

lemma deriv_zero_of_hub_zero (h : ∀ t, hub a t = 0) : ∀ t, deriv a t = 0 := fun t => by
  rw [(hasDerivAt_a ha hpos t).deriv, h t, zero_mul]

end

/-- Clause (3). -/
lemma clause3 (α β c : ℝ) (hc : c ≤ 9 / 11) :
    MC (T_anom α β) (fun g S => A_frw g S ∧ A_small α β c g S) := by
  rintro g S Γ hg hS hE ⟨⟨a, ha, hpos, rfl⟩, hsm⟩ hgeo hnull hach hint
  obtain ⟨-, hal⟩ := frw_null_geodesic ha hpos hgeo hnull
  have hH := frw_static_of_small ha hpos hc hS hE hsm (frw_surj ha hpos hgeo hnull)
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

/-- Clause (4a). -/
lemma clause4a (α β c : ℝ) (S : Stress) (hc : 0 ≤ c) :
    A_frw (frw (fun _ => 1)) S ∧ A_small α β c (frw (fun _ => 1)) S := by
  have ha : ContDiff ℝ ∞ (fun _ : ℝ => (1 : ℝ)) := contDiff_const
  have hpos : ∀ t : ℝ, 0 < (fun _ : ℝ => (1 : ℝ)) t := fun _ => one_pos
  refine ⟨⟨fun _ => 1, ha, hpos, rfl⟩, (A_small_frw_iff ha hpos α β c S).mpr fun t => ?_⟩
  have e1 : hub (fun _ : ℝ => (1 : ℝ)) = fun _ => 0 := by
    funext s; simp [hub]
  simp [e1, hc]

/-- Clause (4b). -/
lemma clause4b (α c : ℝ) (S : Stress) (hα : 0 < α) (hc : c < 3) :
    ¬ A_small α (2 * α) c (frw (aC α)) S := by
  have ha : ContDiff ℝ ∞ (aC α) := contDiff_cosh_mul (hC α)
  have hpos : ∀ t, 0 < aC α t := fun t => Real.cosh_pos _
  rw [A_small_frw_iff ha hpos]
  intro h
  obtain ⟨-, h0, -⟩ := h 0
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
  rw [e1, e2, abs_of_pos (by linarith : (0:ℝ) < 2 * α),
    abs_of_nonneg (by positivity : (0:ℝ) ≤ 3 * (hC α ^ 2 + 0 ^ 2))] at h0
  nlinarith

/-- **Rung M4 of the Master Conjecture, quantitative form: small curvature in anomaly units.**
(1) On a flat FRW metric, `A_small[α, β; c]` holds iff at all times `|α| |R| ≤ c`,
`|β| |3(Ḣ + H²)| ≤ c` and `|β| |Ḣ + 3H²| ≤ c` (`R = 6(Ḣ + 2H²)`; the two Ricci eigenvalues).
(2) Rigidity, every `α` and `β`, `c ≤ 9/11`: a flat FRW metric that carries a member of
`T_anom α β` solving the Einstein equation, satisfies `A_small[α, β; c]` and has a complete null
geodesic is static (`ȧ ≡ 0`: Minkowski space).
(3) Hence `MC[T_anom α β, A_frw ∧ A_small[α, β; c]]` is true for every `α`, `β` and `c ≤ 9/11`.
(4) `A_frw ∧ A_small[α, β; c]` admits Minkowski space for every `c ≥ 0`; `A_small[α, 2α; c]`
rejects the cosh bounce of rung M2 for every `α > 0` and `c < 3`.
(5) Kernel for every spatial curvature `k` (ODE level, cosmic time). Let `a > 0`, `H = ȧ/a` with
derivatives `H1, H2, H3`, and let `ν` solve `ν̇ = -(k + ν²)/a` on the whole line. If `N ≥ 0`
(null energy condition for the classical part), `f > 0`, `4βA ≤ f`, `|4βB| ≤ f` at all times, and
`∫ a dt` (the affine parameter of null geodesics) is onto `ℝ`, then at all times `H = -ν/a`,
`Ḣ = k/a²` (i.e. `R_kk = 0`) and `N = 0`.
(6) Open FRW (`k = -1`, `ν ≡ 1`): the hypotheses of (5) are never satisfied.
(7) Closed FRW (`k = 1`): the hypotheses of (5) are never satisfied with a bounded `ν`
(bounded `ν` exists iff the conformal height `∫ dt/a` is `< π`). -/
theorem small_curvature_rung :
    -- (1) A_small on flat FRW
    (∀ (α β c : ℝ) (a : ℝ → ℝ) (S : Stress), ContDiff ℝ ∞ a → (∀ t, 0 < a t) →
      (A_small α β c (frw a) S ↔ ∀ t,
        |α| * |6 * (deriv (hub a) t + 2 * hub a t ^ 2)| ≤ c ∧
        |β| * |3 * (deriv (hub a) t + hub a t ^ 2)| ≤ c ∧
        |β| * |deriv (hub a) t + 3 * hub a t ^ 2| ≤ c)) ∧
    -- (2) rigidity on flat FRW, all signs
    (∀ (α β c : ℝ) (a : ℝ → ℝ) (S : Stress) (Γ : ℝ → Pt), c ≤ 9 / 11 → ContDiff ℝ ∞ a →
      (∀ t, 0 < a t) → S ∈ T_anom α β (frw a) → FieldEq (frw a) S →
      A_small α β c (frw a) S → IsCompleteGeodesic (frw a) Γ → IsNull (frw a) Γ →
      ∀ t, deriv a t = 0) ∧
    -- (3) the rung on flat FRW charts
    (∀ α β c : ℝ, c ≤ 9 / 11 →
      MC (T_anom α β) (fun g S => A_frw g S ∧ A_small α β c g S)) ∧
    -- (4) Minkowski space is admitted; the cosh bounce is rejected
    (∀ (α β c : ℝ) (S : Stress), 0 ≤ c →
      A_frw (frw (fun _ => 1)) S ∧ A_small α β c (frw (fun _ => 1)) S) ∧
    (∀ (α c : ℝ) (S : Stress), 0 < α → c < 3 → ¬ A_small α (2 * α) c (frw (aC α)) S) ∧
    -- (5) kernel for every spatial curvature
    (∀ (α β k : ℝ) (a H H1 H2 H3 ν : ℝ → ℝ), Continuous a → (∀ t, 0 < a t) →
      (∀ t, HasDerivAt a (H t * a t) t) → (∀ t, HasDerivAt H (H1 t) t) →
      (∀ t, HasDerivAt H1 (H2 t) t) → (∀ t, HasDerivAt H2 (H3 t) t) →
      (∀ t, HasDerivAt ν (-(k + ν t ^ 2) / a t) t) →
      (∀ t, 0 ≤ NK α β k a H H1 H2 H3 t) → (∀ t, 0 < fK α k a H H1 t) →
      (∀ t, 4 * β * AK k a H ν t ≤ fK α k a H H1 t) →
      (∀ t, |4 * β * BK k a H ν t| ≤ fK α k a H H1 t) →
      (∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) →
      ∀ t, H t = -(ν t) / a t ∧ H1 t = k / a t ^ 2 ∧ NK α β k a H H1 H2 H3 t = 0) ∧
    -- (6) open FRW
    (∀ (α β : ℝ) (a H H1 H2 H3 : ℝ → ℝ), Continuous a → (∀ t, 0 < a t) →
      (∀ t, HasDerivAt a (H t * a t) t) → (∀ t, HasDerivAt H (H1 t) t) →
      (∀ t, HasDerivAt H1 (H2 t) t) → (∀ t, HasDerivAt H2 (H3 t) t) →
      (∀ t, 0 ≤ NK α β (-1) a H H1 H2 H3 t) → (∀ t, 0 < fK α (-1) a H H1 t) →
      (∀ t, 4 * β * AK (-1) a H (fun _ => 1) t ≤ fK α (-1) a H H1 t) →
      (∀ t, |4 * β * BK (-1) a H (fun _ => 1) t| ≤ fK α (-1) a H H1 t) →
      ¬ ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) ∧
    -- (7) closed FRW below conformal height π
    (∀ (α β C : ℝ) (a H H1 H2 H3 ν : ℝ → ℝ), Continuous a → (∀ t, 0 < a t) →
      (∀ t, HasDerivAt a (H t * a t) t) → (∀ t, HasDerivAt H (H1 t) t) →
      (∀ t, HasDerivAt H1 (H2 t) t) → (∀ t, HasDerivAt H2 (H3 t) t) →
      (∀ t, HasDerivAt ν (-(1 + ν t ^ 2) / a t) t) → (∀ t, |ν t| ≤ C) →
      (∀ t, 0 ≤ NK α β 1 a H H1 H2 H3 t) → (∀ t, 0 < fK α 1 a H H1 t) →
      (∀ t, 4 * β * AK 1 a H ν t ≤ fK α 1 a H H1 t) →
      (∀ t, |4 * β * BK 1 a H ν t| ≤ fK α 1 a H H1 t) →
      ¬ ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) := by
  refine ⟨fun α β c a S ha hpos => A_small_frw_iff ha hpos α β c S,
    fun α β c a S Γ hc ha hpos hS hE hsm hgeo hnull =>
      deriv_zero_of_hub_zero ha hpos
        (frw_static_of_small ha hpos hc hS hE hsm (frw_surj ha hpos hgeo hnull)),
    clause3, clause4a, clause4b, frwK_kernel, open_kernel, closed_kernel⟩

end MasterConjecture
