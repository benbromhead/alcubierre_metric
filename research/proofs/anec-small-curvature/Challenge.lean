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
  sorry

end MasterConjecture
