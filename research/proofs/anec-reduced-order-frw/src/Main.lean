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

/-! ### Rung M3: reduced-order / perturbative admissibility in the flat FRW sector (lane RO) -/

/-- Energy density of classical barotropic matter in flat FRW at scale factor `s`: the component
with weight `w q` scales as `s^(-q)`, `q = 0, …, 6` (`q = 0` cosmological constant, `q = 3` dust,
`q = 4` radiation; pressure `(q/3 - 1) ρ`, so `ρ + p = (q/3) ρ ≥ 0` for `w q ≥ 0`). -/
def rhoCl (w : Fin 7 → ℝ) (s : ℝ) : ℝ := ∑ q : Fin 7, w q / s ^ (q : ℕ)

/-- `A_dom c`: `g` is a flat FRW metric with smooth positive scale factor `a`, and the total energy
density `S_00` is at least the fraction `c` of a classical profile `rhoCl w` with non-negative
weights, not all zero. -/
def A_dom (c : ℝ) : Admissibility := fun g S =>
  ∃ (a : ℝ → ℝ) (w : Fin 7 → ℝ), ContDiff ℝ ∞ a ∧ (∀ t, 0 < a t) ∧ g = frw a ∧
    (∀ q, 0 ≤ w q) ∧ (∃ q, 0 < w q) ∧
    ∀ x : Pt, c * rhoCl w (a (x 0)) ≤ S x 0 0

/-- `A_pert κ` (perturbative regime): `g` is a flat FRW metric with smooth positive scale factor
`a`, and the total energy density `S_00` deviates from a classical profile `rhoCl w` (non-negative
weights, not all zero) by at most the fraction `κ` of it, at every point. -/
def A_pert (κ : ℝ) : Admissibility := fun g S =>
  ∃ (a : ℝ → ℝ) (w : Fin 7 → ℝ), ContDiff ℝ ∞ a ∧ (∀ t, 0 < a t) ∧ g = frw a ∧
    (∀ q, 0 ≤ w q) ∧ (∃ q, 0 < w q) ∧
    ∀ x : Pt, |S x 0 0 - rhoCl w (a (x 0))| ≤ κ * rhoCl w (a (x 0))

/-- `A_nec κ` (corrections locally small, any metric): `S` differs from a classical stress tensor
`Scl` obeying the null energy condition by at most the fraction `κ` of `Scl_ab v^a v^b`, on every
null vector. -/
def A_nec (κ : ℝ) : Admissibility := fun g S =>
  ∃ Scl : Stress, NEC g Scl ∧ ∀ (x : Pt) (v : Fin 4 → ℝ), ∑ i, ∑ j, g x i j * v i * v j = 0 →
    |∑ i, ∑ j, (S x i j - Scl x i j) * v i * v j| ≤ κ * ∑ i, ∑ j, Scl x i j * v i * v j

/-- Reduced-order energy density at truncation order `n` for one classical fluid `ρ_cl = 3 m s^(-q)`:
`ρ = 3 Σ_{j ≤ n} c_j m^(j+1) s^(-q(j+1))`, i.e. the reduced Friedmann equation is
`H² = Σ_{j ≤ n} c_j (m a^(-q))^(j+1)` (`c_0 = 1`; `c_j` carries `ħ^j`). -/
def rhoRO (c : ℕ → ℝ) (n q : ℕ) (m s : ℝ) : ℝ :=
  3 * ∑ j ∈ Finset.range (n + 1), c j * m ^ (j + 1) / s ^ (q * (j + 1))

/-- The matching pressure, fixed by conservation `p = -ρ - s ρ'(s)/3`. -/
def pRO (c : ℕ → ℝ) (n q : ℕ) (m s : ℝ) : ℝ :=
  ∑ j ∈ Finset.range (n + 1), ((q : ℝ) * ((j : ℝ) + 1) - 3) * c j * m ^ (j + 1) / s ^ (q * (j + 1))

/-- The reduced-order matter law at truncation order `n` in the flat FRW sector, read as an exact
equation of motion (no bound on the size of the correction): `S` is conserved and is the comoving
perfect fluid with the reduced-order density and pressure of one classical fluid (`m ≥ 0`, exponent
`q`) on `frw a`. -/
def T_ro (c : ℕ → ℝ) (n q : ℕ) : MatterLaw := fun g =>
  {S | IsStressTensor g S ∧ ∃ (a : ℝ → ℝ) (m : ℝ), 0 ≤ m ∧ ContDiff ℝ ∞ a ∧
    (∀ t, 0 < a t) ∧ g = frw a ∧
    S = fluid (frw a) (fun x => rhoRO c n q m (a (x 0))) (fun x => pRO c n q m (a (x 0))) uCom}

/-- First-order reduced-order coefficient of the anomaly model `T^Q = -(α/6) ⁽¹⁾H - β ⁽³⁾H` for one
classical fluid `ρ_cl = 3 m a^(-q)`: the reduced Friedmann equation is
`H² = m a^(-q) + cq α β q · m² a^(-2q)`. -/
def cq (α β : ℝ) (q : ℕ) : ℝ := β + α * (3 * (q : ℝ) ^ 2 / 4 - 3 * q)

/-- The first-order reduced-order law of the anomaly model: coefficients `c_0 = 1`, `c_1 = cq`. -/
def T_ro1 (α β : ℝ) (q : ℕ) : MatterLaw :=
  T_ro (fun j => if j = 0 then 1 else cq α β q) 1 q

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


/-! ### Lane RO: identities valid on every metric -/

lemma nec_fluid_gen (g : Metric) (ρ p : Pt → ℝ) (u : Pt → Fin 4 → ℝ) (h : ∀ x, 0 ≤ ρ x + p x)
    (x : Pt) (v : Fin 4 → ℝ) (hv : ∑ i, ∑ j, g x i j * v i * v j = 0) :
    0 ≤ ∑ i, ∑ j, fluid g ρ p u x i j * v i * v j := by
  have e : (∑ i, ∑ j, fluid g ρ p u x i j * v i * v j)
      = (ρ x + p x) * (∑ i, (∑ c, g x i c * u x c) * v i) ^ 2
        + p x * ∑ i, ∑ j, g x i j * v i * v j := by
    simp only [fluid, Fin.sum_univ_four]
    ring
  rw [e, hv, mul_zero, add_zero]
  exact mul_nonneg (h x) (sq_nonneg _)

lemma TQ_null_eigen (α β : ℝ) (g : Metric) (x : Pt) (v : Fin 4 → ℝ) (μ : ℝ)
    (hdet : IsUnit (g x).det)
    (hnull : ∑ i, ∑ j, g x i j * v i * v j = 0)
    (h1 : ∀ i, ∑ j, Ric g x i j * v j = μ * ∑ j, g x i j * v j)
    (h2 : ∀ j, ∑ i, Ric g x i j * v i = μ * ∑ i, g x i j * v i) :
    ∑ i, ∑ j, TQ α β g x i j * v i * v j =
      -(α / 3) * ∑ i, ∑ j, hess g (scal g) x i j * v i * v j := by
  have hR : ∑ i, ∑ j, Ric g x i j * v i * v j = 0 := by
    have : ∀ i, ∑ j, Ric g x i j * v i * v j = v i * (μ * ∑ j, g x i j * v j) := by
      intro i
      rw [← h1 i, Finset.mul_sum]
      exact Finset.sum_congr rfl fun j _ => by ring
    simp_rw [this]
    have e : ∑ i, v i * (μ * ∑ j, g x i j * v j) = μ * ∑ i, ∑ j, g x i j * v i * v j := by
      simp only [Fin.sum_univ_four]; ring
    rw [e, hnull, mul_zero]
  have hG : ∀ c, ∑ e, (g x)⁻¹ c e * ∑ j, g x e j * v j = v c := by
    intro c
    have := congrFun (congrArg (fun M => Matrix.mulVec M v) (Matrix.nonsing_inv_mul (g x) hdet)) c
    simp only [Matrix.one_mulVec, ← Matrix.mulVec_mulVec] at this
    simpa [Matrix.mulVec, dotProduct] using this
  have hH1 : ∑ i, ∑ j, H1 g x i j * v i * v j
      = 2 * ∑ i, ∑ j, hess g (scal g) x i j * v i * v j := by
    have e : (∑ i, ∑ j, H1 g x i j * v i * v j)
        = 2 * (∑ i, ∑ j, hess g (scal g) x i j * v i * v j)
          + (-2 * box g (scal g) x + scal g x ^ 2 / 2) * (∑ i, ∑ j, g x i j * v i * v j)
          - 2 * scal g x * ∑ i, ∑ j, Ric g x i j * v i * v j := by
      simp only [H1, Fin.sum_univ_four]
      ring
    rw [e, hnull, hR]; ring
  have hH3 : ∑ i, ∑ j, H3 g x i j * v i * v j = 0 := by
    have e : (∑ i, ∑ j, H3 g x i j * v i * v j)
        = (∑ c, ∑ e, (g x)⁻¹ c e * (∑ i, Ric g x i c * v i) * (∑ j, Ric g x e j * v j))
          - 2 / 3 * scal g x * (∑ i, ∑ j, Ric g x i j * v i * v j)
          + (-(1 / 2) * (∑ c, ∑ d, ∑ e, ∑ f, (g x)⁻¹ c e * (g x)⁻¹ d f * Ric g x c d * Ric g x e f)
              + 1 / 4 * scal g x ^ 2) * (∑ i, ∑ j, g x i j * v i * v j) := by
      simp only [H3]
      simp only [Fin.sum_univ_four]
      ring
    have e2 : (∑ c, ∑ e, (g x)⁻¹ c e * (∑ i, Ric g x i c * v i) * (∑ j, Ric g x e j * v j))
        = μ ^ 2 * ∑ c, (∑ i, g x i c * v i) * ∑ e, (g x)⁻¹ c e * ∑ j, g x e j * v j := by
      simp only [h1, h2]
      simp only [Fin.sum_univ_four]
      ring
    have e3 : (∑ c, (∑ i, g x i c * v i) * v c) = ∑ i, ∑ j, g x i j * v i * v j := by
      simp only [Fin.sum_univ_four]; ring
    rw [e, e2, hR, hnull]
    simp_rw [hG]
    rw [e3, hnull]; ring
  have e : (∑ i, ∑ j, TQ α β g x i j * v i * v j)
      = -(α / 6) * (∑ i, ∑ j, H1 g x i j * v i * v j)
        - β * ∑ i, ∑ j, H3 g x i j * v i * v j := by
    simp only [TQ, Fin.sum_univ_four]
    ring
  rw [e, hH1, hH3]; ring

lemma MC_nec (κ : ℝ) (T : MatterLaw) (hκ : κ ≤ 1) : MC T (A_nec κ) := by
  intro g S Γ _ _ _ hA _ hnull _ _
  obtain ⟨Scl, hN, hb⟩ := hA
  refine integral_nonneg fun l => ?_
  have h1 := hN (Γ l) (vel Γ l) (hnull l).2
  have h2 := (abs_le.1 (hb (Γ l) (vel Γ l) (hnull l).2)).1
  have e : (∑ i, ∑ j, (S (Γ l) i j - Scl (Γ l) i j) * vel Γ l i * vel Γ l j)
      = along S Γ l - ∑ i, ∑ j, Scl (Γ l) i j * vel Γ l i * vel Γ l j := by
    simp only [along, Fin.sum_univ_four]
    ring
  rw [e] at h2
  show 0 ≤ along S Γ l
  nlinarith

/-! ### Lane RO: incompleteness under energy dominance -/

/-- A positive function with positive derivative, bounded below by `√M` while below its value at
`0`, reaches `0` in finite parameter: contradiction. -/
lemma no_pos_runaway {f d : ℝ → ℝ} {M : ℝ} (hf : ∀ l, HasDerivAt f (d l) l) (hd : ∀ l, 0 < d l)
    (hpos : ∀ l, 0 < f l) (hM : 0 < M) (hbd : ∀ l, f l ≤ f 0 → M ≤ d l ^ 2) : False := by
  set m := min 1 M with hmdef
  have hm : 0 < m := lt_min one_pos hM
  have hmono : StrictMono f := strictMono_of_hasDerivAt_pos hf hd
  have hlow : ∀ l, l ≤ 0 → m ≤ d l := by
    intro l hl
    have h1 : M ≤ d l ^ 2 := hbd l (hmono.monotone hl)
    by_cases h : 1 ≤ d l
    · exact le_trans (min_le_left _ _) h
    · push_neg at h
      have : d l ^ 2 ≤ d l := by nlinarith [hd l]
      exact le_trans (min_le_right _ _) (h1.trans this)
  have hf0 := hpos 0
  set L := -(f 0) / m - 1 with hLdef
  have hfm : 0 < f 0 / m := div_pos hf0 hm
  have hL : L < 0 := by
    have : -(f 0) / m = -(f 0 / m) := by ring
    rw [hLdef, this]; linarith
  obtain ⟨ξ, hξ, hslope⟩ := exists_hasDerivAt_eq_slope f d hL
    (fun x _ => (hf x).continuousAt.continuousWithinAt) (fun x _ => hf x)
  have h2 := hlow ξ hξ.2.le
  rw [hslope, le_div_iff₀ (by linarith)] at h2
  have e : m * (0 - L) = f 0 + m := by
    rw [hLdef]; field_simp; ring
  have := hpos L
  nlinarith

lemma rhoCl_ge (w : Fin 7 → ℝ) (hw : ∀ q, 0 ≤ w q) {s : ℝ} (hs : 0 < s) (q : Fin 7) :
    w q / s ^ (q : ℕ) ≤ rhoCl w s := by
  unfold rhoCl
  exact Finset.single_le_sum (f := fun q : Fin 7 => w q / s ^ (q : ℕ))
    (fun i _ => div_nonneg (hw i) (pow_pos hs _).le) (Finset.mem_univ q)

section ro
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

/-- Along a null geodesic of flat FRW, `a(t) · dt/dl` is constant and `dt/dl` never vanishes. -/
lemma geod_time {Γ : ℝ → Pt} (hgeo : IsCompleteGeodesic (frw a) Γ) (hnull : IsNull (frw a) Γ) :
    (∀ l, HasDerivAt (fun s => Γ s 0) (vel Γ l 0) l) ∧
    (∀ l, a (Γ l 0) * vel Γ l 0 = a (Γ 0 0) * vel Γ 0 0) ∧
    (∀ l, vel Γ l 0 ≠ 0) := by
  have hd : ∀ l, HasDerivAt (fun s => Γ s 0) (vel Γ l 0) l := fun l => (hgeo l 0).1.hasDerivAt
  have hn : ∀ l, a (Γ l 0) ^ 2 * (vel Γ l 1 ^ 2 + vel Γ l 2 ^ 2 + vel Γ l 3 ^ 2)
      = vel Γ l 0 ^ 2 := by
    intro l
    have h := (hnull l).2
    have e : (∑ i, ∑ j, frw a (Γ l) i j * vel Γ l i * vel Γ l j)
        = -(vel Γ l 0 ^ 2) + a (Γ l 0) ^ 2 *
          (vel Γ l 1 ^ 2 + vel Γ l 2 ^ 2 + vel Γ l 3 ^ 2) := by
      simp [frw_apply, gF, Fin.sum_univ_four]
      ring
    rw [e] at h
    linarith
  have hacc : ∀ l, HasDerivAt (fun s => vel Γ s 0) (-(hub a (Γ l 0) * vel Γ l 0 ^ 2)) l := by
    intro l
    have h := (hgeo l 0).2
    refine h.congr_deriv ?_
    simp only [gam_frw_apply ha hpos]
    rw [← hn l]
    simp [Fin.sum_univ_four, GamF]
    ring
  have hP : ∀ l, HasDerivAt (fun s => a (Γ s 0) * vel Γ s 0) 0 l := by
    intro l
    have h1 := (hasDerivAt_a ha hpos (Γ l 0)).comp l (hd l)
    refine (h1.mul (hacc l)).congr_deriv ?_
    simp only [Function.comp]
    ring
  refine ⟨hd, fun l => ?_, fun l h0 => ?_⟩
  · exact is_const_of_deriv_eq_zero (fun s => (hP s).differentiableAt) (fun s => (hP s).deriv) l 0
  · have ha2 : 0 < a (Γ l 0) ^ 2 := pow_pos (hpos _) 2
    have hs : vel Γ l 1 ^ 2 + vel Γ l 2 ^ 2 + vel Γ l 3 ^ 2 = 0 := by
      have := hn l
      rw [h0] at this
      have h' : a (Γ l 0) ^ 2 * (vel Γ l 1 ^ 2 + vel Γ l 2 ^ 2 + vel Γ l 3 ^ 2) = 0 := by
        rw [this]; ring
      rcases mul_eq_zero.1 h' with h'' | h''
      · exact absurd h'' ha2.ne'
      · exact h''
    have h1 : vel Γ l 1 = 0 := by
      nlinarith [sq_nonneg (vel Γ l 1), sq_nonneg (vel Γ l 2), sq_nonneg (vel Γ l 3)]
    have h2 : vel Γ l 2 = 0 := by
      nlinarith [sq_nonneg (vel Γ l 1), sq_nonneg (vel Γ l 2), sq_nonneg (vel Γ l 3)]
    have h3 : vel Γ l 3 = 0 := by
      nlinarith [sq_nonneg (vel Γ l 1), sq_nonneg (vel Γ l 2), sq_nonneg (vel Γ l 3)]
    apply (hnull l).1
    funext i
    fin_cases i
    · exact h0
    · exact h1
    · exact h2
    · exact h3

/-- **Incompleteness kernel.** If `3H² ≥ c ρ_cl(a)` with `c > 0` and a classical profile with
non-negative weights, not all zero, then flat FRW has no complete null geodesic. -/
lemma no_complete_of_dom {c : ℝ} {w : Fin 7 → ℝ} (hc : 0 < c) (hw : ∀ q, 0 ≤ w q)
    (hw1 : ∃ q, 0 < w q) (hH : ∀ t, c * rhoCl w (a t) ≤ 3 * hub a t ^ 2) {Γ : ℝ → Pt}
    (hgeo : IsCompleteGeodesic (frw a) Γ) (hnull : IsNull (frw a) Γ) : False := by
  obtain ⟨hd, hP, hv⟩ := geod_time ha hpos hgeo hnull
  obtain ⟨q, hq⟩ := hw1
  set C := a (Γ 0 0) * vel Γ 0 0 with hCdef
  have hC : C ≠ 0 := mul_ne_zero (hpos _).ne' (hv 0)
  set f : ℝ → ℝ := fun l => a (Γ l 0) with hfdef
  set d : ℝ → ℝ := fun l => C * hub a (Γ l 0) with hddef
  have hf : ∀ l, HasDerivAt f (d l) l := by
    intro l
    have h1 := (hasDerivAt_a ha hpos (Γ l 0)).comp l (hd l)
    refine h1.congr_deriv ?_
    simp only [hddef, ← hP l]
    ring
  have hfpos : ∀ l, 0 < f l := fun l => hpos _
  -- lower bound on `d²` while `f ≤ f 0`
  set M := C ^ 2 * (c * (w q / f 0 ^ (q : ℕ))) / 3 with hMdef
  have hM : 0 < M := by
    have : 0 < w q / f 0 ^ (q : ℕ) := div_pos hq (pow_pos (hfpos 0) _)
    have : 0 < C ^ 2 := by positivity
    positivity
  have hsq : ∀ l, f l ≤ f 0 → M ≤ d l ^ 2 := by
    intro l hl
    have h1 : w q / f 0 ^ (q : ℕ) ≤ w q / f l ^ (q : ℕ) :=
      div_le_div_of_nonneg_left (hw q) (pow_pos (hfpos l) _)
        (pow_le_pow_left₀ (hfpos l).le hl _)
    have h2 := rhoCl_ge w hw (hfpos l) q
    have h3 := hH (Γ l 0)
    have e : d l ^ 2 = C ^ 2 * hub a (Γ l 0) ^ 2 := by simp only [hddef]; ring
    rw [e, hMdef]
    have hC2 : 0 ≤ C ^ 2 := sq_nonneg C
    have h4 : c * (w q / f 0 ^ (q : ℕ)) ≤ 3 * hub a (Γ l 0) ^ 2 :=
      le_trans (mul_le_mul_of_nonneg_left (h1.trans h2) hc.le) h3
    nlinarith
  have hdne : ∀ l, d l ≠ 0 := by
    intro l h0
    have := hsq
    have hρ : 0 < rhoCl w (a (Γ l 0)) :=
      lt_of_lt_of_le (div_pos hq (pow_pos (hpos _) _)) (rhoCl_ge w hw (hpos _) q)
    have h3 := hH (Γ l 0)
    have hH0 : hub a (Γ l 0) = 0 := by
      rcases mul_eq_zero.1 h0 with h | h
      · exact absurd h hC
      · exact h
    rw [hH0] at h3
    nlinarith
  have hdc : Continuous d := by
    have hΓ : Continuous (fun s => Γ s 0) :=
      continuous_iff_continuousAt.2 fun l => (hd l).continuousAt
    exact continuous_const.mul ((hub_contDiff ha hpos).continuous.comp hΓ)
  -- the sign of `d` is constant
  have hsign : (∀ l, 0 < d l) ∨ (∀ l, d l < 0) := by
    rcases lt_or_gt_of_ne (hdne 0) with h0 | h0
    · right
      intro l
      rcases lt_or_gt_of_ne (hdne l) with hl | hl
      · exact hl
      · exfalso
        obtain ⟨y, hy⟩ := intermediate_value_univ 0 l hdc ⟨h0.le, hl.le⟩
        exact hdne y hy
    · left
      intro l
      rcases lt_or_gt_of_ne (hdne l) with hl | hl
      · exfalso
        obtain ⟨y, hy⟩ := intermediate_value_univ l 0 hdc ⟨hl.le, h0.le⟩
        exact hdne y hy
      · exact hl
  rcases hsign with hdp | hdn
  · exact no_pos_runaway hf hdp hfpos hM hsq
  · refine no_pos_runaway (f := fun l => f (-l)) (d := fun l => -d (-l)) (M := M)
      (fun l => ?_) (fun l => by linarith [hdn (-l)]) (fun l => hfpos _) hM (fun l hl => ?_)
    · have := (hf (-l)).comp l (hasDerivAt_neg l)
      refine this.congr_deriv ?_
      ring
    · have := hsq (-l) (by simpa using hl)
      simpa [neg_sq] using this

end ro

/-- Energy dominance from the perturbative bound. -/
lemma pert_dom {κ : ℝ} {g : Metric} {S : Stress} (h : A_pert κ g S) : A_dom (1 - κ) g S := by
  obtain ⟨a, w, ha, hpos, hg, hw, hw1, hb⟩ := h
  refine ⟨a, w, ha, hpos, hg, hw, hw1, fun x => ?_⟩
  have := (abs_le.1 (hb x)).1
  linarith

lemma dom_incomplete (c : ℝ) (g : Metric) (S : Stress) (Γ : ℝ → Pt) (hc : 0 < c)
    (hE : FieldEq g S) (hA : A_dom c g S) (hgeo : IsCompleteGeodesic g Γ) (hnull : IsNull g Γ) :
    False := by
  obtain ⟨a, w, ha, hpos, rfl, hw, hw1, hb⟩ := hA
  refine no_complete_of_dom ha hpos hc hw hw1 (fun t => ?_) hgeo hnull
  have h1 := hb (fun _ => t)
  have h2 := hE (fun _ => t) 0 0
  rw [ein_frw ha hpos] at h2
  simp only [ite_true] at h2
  rw [h2]
  exact h1

/-! ### Lane RO: the first-order reduced-order bounce -/

/-- Scale factor of the witness, `a = 1 + t²/D`. -/
def aW (D : ℝ) (t : ℝ) : ℝ := 1 + t ^ 2 / D

/-- Affine parameter `λ(t) = ∫₀ᵗ a = t + t³/(3D)`. -/
def lamW (D : ℝ) (t : ℝ) : ℝ := t + t ^ 3 / (3 * D)

/-- Conformal time `η(t) = √D arctan (t/√D)`. -/
def etaW (D : ℝ) (t : ℝ) : ℝ := Real.sqrt D * Real.arctan (t / Real.sqrt D)

/-- The ANEC integrand in cosmic time, `a R_kk = -2 Ḣ / a`. -/
def kernW (D : ℝ) (t : ℝ) : ℝ := -4 * D * (D - t ^ 2) / (D + t ^ 2) ^ 3

/-- `Pa u = u/(2(1+u²)²) + Gd u / 4`, with `Pa' = (1-u²)/(1+u²)³`. -/
def Pa (u : ℝ) : ℝ := u / (1 + u ^ 2) * (1 + u ^ 2)⁻¹ / 2 + Gd u / 4

section witness
variable {D : ℝ} (hD : 0 < D)
include hD

lemma aW_pos (t : ℝ) : 0 < aW D t := by unfold aW; positivity

lemma aW_ge_one (t : ℝ) : 1 ≤ aW D t := by
  unfold aW; have : 0 ≤ t ^ 2 / D := by positivity
  linarith

lemma aW_smooth : ContDiff ℝ ∞ (aW D) :=
  contDiff_const.add ((contDiff_id.pow 2).div_const D)

lemma hasDerivAt_aW (t : ℝ) : HasDerivAt (aW D) (2 * t / D) t := by
  have := ((hasDerivAt_id t).pow 2).div_const D |>.const_add 1
  refine this.congr_deriv ?_
  simp

lemma hub_aW : hub (aW D) = fun t => 2 * t / (D + t ^ 2) := by
  funext t
  have hp : D + t ^ 2 ≠ 0 := by positivity
  simp only [hub, (hasDerivAt_aW hD t).deriv, aW]
  field_simp

lemma hasDerivAt_hub_aW (t : ℝ) :
    HasDerivAt (hub (aW D)) (2 * (D - t ^ 2) / (D + t ^ 2) ^ 2) t := by
  have hp : D + t ^ 2 ≠ 0 := by positivity
  rw [hub_aW hD]
  have h1 : HasDerivAt (fun t : ℝ => D + t ^ 2) (2 * t) t := by
    simpa using ((hasDerivAt_id t).pow 2).const_add D
  have h2 : HasDerivAt (fun t : ℝ => 2 * t) 2 t := by simpa using (hasDerivAt_id t).const_mul 2
  refine (h2.div h1 hp).congr_deriv ?_
  field_simp
  ring

lemma deriv_hub_aW (t : ℝ) : deriv (hub (aW D)) t = 2 * (D - t ^ 2) / (D + t ^ 2) ^ 2 :=
  (hasDerivAt_hub_aW hD t).deriv

lemma hasDerivAt_lamW (t : ℝ) : HasDerivAt (lamW D) (aW D t) t := by
  have := (hasDerivAt_id t).add (((hasDerivAt_id t).pow 3).div_const (3 * D))
  refine this.congr_deriv ?_
  simp [aW]; field_simp

lemma lamW_strictMono : StrictMono (lamW D) :=
  strictMono_of_hasDerivAt_pos (hasDerivAt_lamW hD) (aW_pos hD)

lemma lamW_surj : Function.Surjective (lamW D) := by
  have hc : Continuous (lamW D) :=
    continuous_iff_continuousAt.2 fun t => (hasDerivAt_lamW hD t).continuousAt
  refine hc.surjective ?_ ?_
  · refine Filter.tendsto_atTop_mono' _ ?_ Filter.tendsto_id
    filter_upwards [Filter.eventually_ge_atTop (0 : ℝ)] with t ht
    have : 0 ≤ t ^ 3 / (3 * D) := by positivity
    simp only [id, lamW]; linarith
  · refine Filter.tendsto_atBot_mono' _ ?_ Filter.tendsto_id
    filter_upwards [Filter.eventually_le_atBot (0 : ℝ)] with t ht
    have : t ^ 3 / (3 * D) ≤ 0 := by
      apply div_nonpos_of_nonpos_of_nonneg _ (by positivity)
      have : t ^ 3 = t * t ^ 2 := by ring
      rw [this]; exact mul_nonpos_of_nonpos_of_nonneg ht (sq_nonneg t)
    simp only [id, lamW]; linarith

/-- The inverse `τ` of the affine parameter, with `τ' = 1/a(τ)`. -/
lemma exists_tau : ∃ τ : ℝ → ℝ, (∀ t, τ (lamW D t) = t) ∧
    ∀ l, HasDerivAt τ (1 / aW D (τ l)) l := by
  let e := (lamW_strictMono hD).orderIsoOfSurjective _ (lamW_surj hD)
  refine ⟨e.symm, fun t => e.symm_apply_apply t, fun l => ?_⟩
  have hc : ContinuousAt e.symm l := e.symm.continuous.continuousAt
  have := HasDerivAt.of_local_left_inverse hc (hasDerivAt_lamW hD (e.symm l)) (aW_pos hD _).ne'
    (Filter.Eventually.of_forall fun y => e.apply_symm_apply y)
  simpa [one_div] using this

lemma rkk_aW (t : ℝ) : aW D t * Rkk (aW D) t = kernW D t := by
  have hp : D + t ^ 2 ≠ 0 := by positivity
  simp only [Rkk, deriv_hub_aW hD, kernW, aW]
  field_simp
  ring

end witness

lemma fluid_frw (a : ℝ → ℝ) (ρ p : Pt → ℝ) (y : Pt) (i j : Fin 4) :
    fluid (frw a) ρ p uCom y i j = if i = j then
      (if i = 0 then ρ y else p y * a (y 0) ^ 2) else 0 := by
  simp only [fluid, frw_apply, uCom]
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, gF] <;> ring


/-- First-order coefficients `c_0 = 1`, `c_1 = cq`. -/
def c1 (α β : ℝ) (q : ℕ) : ℕ → ℝ := fun j => if j = 0 then 1 else cq α β q

lemma rhoRO_one (α β : ℝ) (q : ℕ) (m s : ℝ) :
    rhoRO (c1 α β q) 1 q m s = 3 * (m / s ^ q + cq α β q * m ^ 2 / (s ^ q) ^ 2) := by
  simp [rhoRO, c1, Finset.sum_range_succ, pow_mul]

lemma pRO_one (α β : ℝ) (q : ℕ) (m s : ℝ) :
    pRO (c1 α β q) 1 q m s =
      ((q : ℝ) - 3) * m / s ^ q + (2 * (q : ℝ) - 3) * cq α β q * m ^ 2 / (s ^ q) ^ 2 := by
  simp [pRO, c1, Finset.sum_range_succ, pow_mul]
  ring

lemma rho_add_p (c : ℕ → ℝ) (n q : ℕ) (m s : ℝ) :
    rhoRO c n q m s + pRO c n q m s =
      ∑ j ∈ Finset.range (n + 1), (q : ℝ) * ((j : ℝ) + 1) * (c j * m ^ (j + 1) / s ^ (q * (j + 1))) := by
  unfold rhoRO pRO
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  ring

/-- A comoving perfect fluid with `ρ + p ≥ 0` on flat FRW obeys the null energy condition. -/
lemma nec_fluid (a : ℝ → ℝ) (ρ p : Pt → ℝ) (h : ∀ x, 0 ≤ ρ x + p x) :
    NEC (frw a) (fluid (frw a) ρ p uCom) := by
  intro x v hv
  have e1 : (∑ i, ∑ j, frw a x i j * v i * v j)
      = -(v 0 ^ 2) + a (x 0) ^ 2 * (v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2) := by
    simp [frw_apply, gF, Fin.sum_univ_four]
    ring
  have e2 : (∑ i, ∑ j, fluid (frw a) ρ p uCom x i j * v i * v j)
      = ρ x * v 0 ^ 2 + p x * (a (x 0) ^ 2 * (v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2)) := by
    simp only [fluid_frw]
    simp [Fin.sum_univ_four]
    ring
  rw [e1] at hv
  have e3 : a (x 0) ^ 2 * (v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2) = v 0 ^ 2 := by linarith
  rw [e2, e3]
  nlinarith [h x, sq_nonneg (v 0), mul_nonneg (h x) (sq_nonneg (v 0))]

lemma MC_fluid_nec {T : MatterLaw}
    (hT : ∀ g S, S ∈ T g → ∃ (a : ℝ → ℝ) (ρ p : Pt → ℝ), (∀ x, 0 ≤ ρ x + p x) ∧ g = frw a ∧
      S = fluid (frw a) ρ p uCom) : MC T A_true := by
  intro g S Γ _ hS _ _ _ hnull _ _
  obtain ⟨a, ρ, p, h, rfl, rfl⟩ := hT g S hS
  exact integral_nonneg fun l => nec_fluid a ρ p h (Γ l) (vel Γ l) (hnull l).2

lemma MC_ro_nonneg (c : ℕ → ℝ) (n q : ℕ) (hc : ∀ j, j ≤ n → 0 ≤ c j) : MC (T_ro c n q) A_true := by
  refine MC_fluid_nec fun g S hS => ?_
  obtain ⟨-, a, m, hm, -, hpos, hg, hS⟩ := hS
  refine ⟨a, _, _, fun x => ?_, hg, hS⟩
  rw [rho_add_p]
  refine Finset.sum_nonneg fun j hj => ?_
  have hj' : j ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
  exact mul_nonneg (by positivity)
    (div_nonneg (mul_nonneg (hc j hj') (pow_nonneg hm _)) (pow_pos (hpos _) _).le)

lemma MC_ro_zero (c : ℕ → ℝ) (n : ℕ) : MC (T_ro c n 0) A_true := by
  refine MC_fluid_nec fun g S hS => ?_
  obtain ⟨-, a, m, hm, -, hpos, hg, hS⟩ := hS
  refine ⟨a, _, _, fun x => ?_, hg, hS⟩
  rw [rho_add_p]
  simp

/-! ### Lane RO: kinematics of flat FRW null geodesics -/

section kin
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

lemma hasDerivAt_G (t : ℝ) :
    HasDerivAt (fun t => -2 * hub a t / a t) (a t * Rkk a t + 2 * hub a t ^ 2 / a t) t := by
  have hne : a t ≠ 0 := (hpos t).ne'
  have := ((hasDerivAt_hub ha hpos t).const_mul (-2)).div (hasDerivAt_a ha hpos t) hne
  refine this.congr_deriv ?_
  simp only [Rkk]
  field_simp
  ring

lemma continuous_kern : Continuous (fun t => a t * Rkk a t) := by
  have hH1 : Continuous (deriv (hub a)) :=
    (contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2.continuous
  unfold Rkk
  exact ha.continuous.mul ((continuous_const.mul hH1).div (ha.continuous.pow 2)
    (fun t => pow_ne_zero 2 (hpos t).ne'))

lemma continuous_P : Continuous (fun t => hub a t ^ 2 / a t) :=
  ((hub_contDiff ha hpos).continuous.pow 2).div ha.continuous (fun t => (hpos t).ne')

lemma integral_kern_eq (hk : Integrable (fun t => a t * Rkk a t))
    (hP : Integrable (fun t => hub a t ^ 2 / a t))
    (hT : Tendsto (fun t => hub a t / a t) atTop (𝓝 0))
    (hB : Tendsto (fun t => hub a t / a t) atBot (𝓝 0)) :
    (∫ t, a t * Rkk a t) = -2 * ∫ t, hub a t ^ 2 / a t := by
  have hP' : Integrable (fun t => 2 * hub a t ^ 2 / a t) := by
    convert hP.const_mul 2 using 1
    funext t; ring
  have hT' : Tendsto (fun t => -2 * hub a t / a t) atTop (𝓝 0) := by
    have := hT.const_mul (-2)
    rw [mul_zero] at this
    convert this using 1
    funext t; ring
  have hB' : Tendsto (fun t => -2 * hub a t / a t) atBot (𝓝 0) := by
    have := hB.const_mul (-2)
    rw [mul_zero] at this
    convert this using 1
    funext t; ring
  have h := integral_of_hasDerivAt_of_tendsto (hasDerivAt_G ha hpos) (hk.add hP') hB' hT'
  rw [integral_add hk hP'] at h
  have e : (∫ t, 2 * hub a t ^ 2 / a t) = 2 * ∫ t, hub a t ^ 2 / a t := by
    rw [← integral_const_mul]
    congr 1
    funext t; ring
  rw [e] at h
  linarith

end kin

lemma tau_hasDerivAt {a lam τ : ℝ → ℝ} (hpos : ∀ t, 0 < a t)
    (hlam : ∀ t, HasDerivAt lam (a t) t) (hsurj : Function.Surjective lam)
    (hinv : ∀ t, τ (lam t) = t) (l : ℝ) : HasDerivAt τ (1 / a (τ l)) l := by
  have hmono : StrictMono lam := strictMono_of_hasDerivAt_pos hlam hpos
  let e := hmono.orderIsoOfSurjective _ hsurj
  have hτ : τ = e.symm := by
    funext y
    obtain ⟨t, rfl⟩ := hsurj y
    rw [hinv]
    exact (e.symm_apply_apply t).symm
  have hc : ContinuousAt τ l := by
    rw [hτ]; exact e.symm.continuous.continuousAt
  have hr : ∀ y, lam (τ y) = y := by
    intro y; rw [hτ]; exact e.apply_symm_apply y
  have := HasDerivAt.of_local_left_inverse hc (hlam (τ l)) (hpos _).ne'
    (Filter.Eventually.of_forall hr)
  simpa [one_div] using this

section cov
variable {a lam τ : ℝ → ℝ} (hpos : ∀ t, 0 < a t)
  (hlam : ∀ t, HasDerivAt lam (a t) t) (hsurj : Function.Surjective lam)
  (hinv : ∀ t, τ (lam t) = t)
include hpos hlam hsurj hinv

lemma cov_integrable (f : ℝ → ℝ) :
    Integrable (fun l => f (τ l)) ↔ Integrable (fun t => a t * f t) := by
  have himg : lam '' Set.univ = Set.univ := Set.image_univ_of_surjective hsurj
  have hder : ∀ x ∈ (Set.univ : Set ℝ), HasDerivWithinAt lam (a x) Set.univ x :=
    fun x _ => (hlam x).hasDerivWithinAt
  have hinj : Set.InjOn lam Set.univ := (strictMono_of_hasDerivAt_pos hlam hpos).injective.injOn
  have hcomp : (fun x => |a x| • f (τ (lam x))) = fun t => a t * f t := by
    funext x
    rw [hinv x, abs_of_pos (hpos x), smul_eq_mul]
  rw [← integrableOn_univ, ← himg,
    integrableOn_image_iff_integrableOn_abs_deriv_smul MeasurableSet.univ hder hinj, hcomp,
    integrableOn_univ]

lemma cov_integral (f : ℝ → ℝ) : (∫ l, f (τ l)) = ∫ t, a t * f t := by
  have himg : lam '' Set.univ = Set.univ := Set.image_univ_of_surjective hsurj
  have hder : ∀ x ∈ (Set.univ : Set ℝ), HasDerivWithinAt lam (a x) Set.univ x :=
    fun x _ => (hlam x).hasDerivWithinAt
  have hinj : Set.InjOn lam Set.univ := (strictMono_of_hasDerivAt_pos hlam hpos).injective.injOn
  have hcomp : (fun x => |a x| • f (τ (lam x))) = fun t => a t * f t := by
    funext x
    rw [hinv x, abs_of_pos (hpos x), smul_eq_mul]
  rw [← setIntegral_univ, ← himg,
    integral_image_eq_integral_abs_deriv_smul MeasurableSet.univ hder hinj, hcomp,
    setIntegral_univ]

end cov

/-- **Kinematic identity** for flat FRW solutions. -/
lemma frw_kinematic {a lam τ ξ : ℝ → ℝ} {S : Stress} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
    (hE : FieldEq (frw a) S) (hlam : ∀ t, HasDerivAt lam (a t) t)
    (hsurj : Function.Surjective lam) (hinv : ∀ t, τ (lam t) = t)
    (hξ : ∀ l, HasDerivAt ξ (1 / a (τ l) ^ 2) l) :
    IsCompleteGeodesic (frw a) (fun l => ![τ l, ξ l, 0, 0]) ∧
    IsNull (frw a) (fun l => ![τ l, ξ l, 0, 0]) ∧
    along S (fun l => ![τ l, ξ l, 0, 0]) = (fun l => Rkk a (τ l)) ∧
    (Integrable (along S (fun l => ![τ l, ξ l, 0, 0])) →
      Integrable (fun t => (deriv a t / a t) ^ 2 / a t) →
      Tendsto (fun t => deriv a t / a t ^ 2) atTop (𝓝 0) →
      Tendsto (fun t => deriv a t / a t ^ 2) atBot (𝓝 0) →
      anec S (fun l => ![τ l, ξ l, 0, 0]) = -2 * ∫ t, (deriv a t / a t) ^ 2 / a t) := by
  have hτ := tau_hasDerivAt hpos hlam hsurj hinv
  have hSE : S = Ein (frw a) := by
    funext x i j
    exact (hE x i j).symm
  have halong : along S (fun l => ![τ l, ξ l, 0, 0]) = fun l => Rkk a (τ l) := by
    funext l
    rw [hSE, along_curve hτ hξ]
    exact ((frw_tensor_reduction a ha hpos).2.2.2.2 _).2.2.2
  refine ⟨geodesic_curve ha hpos hτ hξ, null_curve ha hpos hτ hξ, halong, fun hI hP hT hB => ?_⟩
  have hk : Integrable (fun t => a t * Rkk a t) := by
    rw [halong] at hI
    exact (cov_integrable hpos hlam hsurj hinv (Rkk a)).1 hI
  have e : (fun t => deriv a t / a t ^ 2) = fun t => hub a t / a t := by
    funext t
    have : a t ≠ 0 := (hpos t).ne'
    simp only [hub]
    field_simp
  rw [e] at hT hB
  unfold anec
  rw [halong, cov_integral hpos hlam hsurj hinv (Rkk a)]
  exact integral_kern_eq ha hpos hk hP hT hB

/-- Affine parameter and conformal time for a scale factor bounded below by `1`. -/
lemma exists_lam_eta {a : ℝ → ℝ} (hc : Continuous a) (h1 : ∀ t, 1 ≤ a t) :
    ∃ lam η : ℝ → ℝ, (∀ t, HasDerivAt lam (a t) t) ∧ Function.Surjective lam ∧
      (∀ t, HasDerivAt η (1 / a t) t) ∧ LipschitzWith 1 η := by
  have hpos : ∀ t, 0 < a t := fun t => lt_of_lt_of_le one_pos (h1 t)
  have hc' : Continuous (fun s => 1 / a s) := continuous_const.div hc (fun t => (hpos t).ne')
  have hlam : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, a s) (a t) t :=
    fun t => (hc.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hη : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, 1 / a s) (1 / a t) t :=
    fun t => (hc'.integral_hasStrictDerivAt 0 t).hasDerivAt
  refine ⟨fun t => ∫ s in (0:ℝ)..t, a s, fun t => ∫ s in (0:ℝ)..t, 1 / a s, hlam, ?_, hη, ?_⟩
  · have hmon : Monotone (fun t => (∫ s in (0:ℝ)..t, a s) - t) :=
      monotone_of_hasDerivAt_nonneg (f' := fun t => a t - 1)
        (fun t => (hlam t).sub (hasDerivAt_id t)) (fun t => by simpa using h1 t)
    have h0 : (∫ s in (0:ℝ)..(0:ℝ), a s) - 0 = 0 := by simp
    have hcont : Continuous (fun t => ∫ s in (0:ℝ)..t, a s) :=
      continuous_iff_continuousAt.2 fun t => (hlam t).continuousAt
    refine hcont.surjective ?_ ?_
    · refine Filter.tendsto_atTop_mono' _ ?_ Filter.tendsto_id
      filter_upwards [Filter.eventually_ge_atTop (0 : ℝ)] with t ht
      have := hmon ht
      simp only [h0] at this
      simp only [id]; linarith
    · refine Filter.tendsto_atBot_mono' _ ?_ Filter.tendsto_id
      filter_upwards [Filter.eventually_le_atBot (0 : ℝ)] with t ht
      have := hmon ht
      simp only [h0] at this
      simp only [id]; linarith
  · refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hη t).differentiableAt) (fun t => ?_)
    rw [(hη t).deriv, ← NNReal.coe_le_coe, coe_nnnorm, Real.norm_eq_abs,
      abs_of_pos (by have := hpos t; positivity)]
    rw [NNReal.coe_one, div_le_one (hpos t)]
    exact h1 t

/-! ### Lane RO: the bounce for general `q ≥ 1` -/

/-- Scale factor of the general bounce, `a = (1 + E t²)^(1/q)`. -/
def aG (q : ℕ) (E : ℝ) (t : ℝ) : ℝ := Real.exp (Real.log (1 + E * t ^ 2) / q)

lemma aG_pos (q : ℕ) (E t : ℝ) : 0 < aG q E t := Real.exp_pos _

lemma q_ge_one {q : ℕ} (hq : 1 ≤ q) : (1 : ℝ) ≤ (q : ℝ) := by exact_mod_cast hq

lemma hasDerivAt_B (E t : ℝ) : HasDerivAt (fun t : ℝ => 1 + E * t ^ 2) (2 * E * t) t := by
  have := (((hasDerivAt_id t).pow 2).const_mul E).const_add 1
  refine this.congr_deriv ?_
  simp; ring

section genq
variable {q : ℕ} (hq : 1 ≤ q) {E : ℝ} (hE : 0 < E)
include hE

lemma one_le_B (t : ℝ) : 1 ≤ 1 + E * t ^ 2 := by
  have := mul_nonneg hE.le (sq_nonneg t)
  linarith

lemma B_pos (t : ℝ) : 0 < 1 + E * t ^ 2 := lt_of_lt_of_le one_pos (one_le_B hE t)

lemma aG_ge_one (t : ℝ) : 1 ≤ aG q E t := by
  unfold aG
  apply Real.one_le_exp
  exact div_nonneg (Real.log_nonneg (one_le_B hE t)) (Nat.cast_nonneg q)

lemma aG_smooth : ContDiff ℝ ∞ (aG q E) := by
  have hB : ContDiff ℝ ∞ (fun t : ℝ => 1 + E * t ^ 2) :=
    contDiff_const.add (contDiff_const.mul (contDiff_id.pow 2))
  exact Real.contDiff_exp.comp ((hB.log (fun t => (B_pos hE t).ne')).div_const _)

lemma hasDerivAt_aG (t : ℝ) :
    HasDerivAt (aG q E) (aG q E t * (2 * E * t / (1 + E * t ^ 2) / q)) t := by
  have hB := hasDerivAt_B E t
  exact ((hB.log (B_pos hE t).ne').div_const (q : ℝ)).exp

include hq

lemma aG_pow (t : ℝ) : aG q E t ^ q = 1 + E * t ^ 2 := by
  have hq0 : (q : ℝ) ≠ 0 := by have := q_ge_one hq; positivity
  unfold aG
  rw [← Real.exp_nat_mul, mul_div_cancel₀ _ hq0]
  exact Real.exp_log (B_pos hE t)

lemma hub_aG : hub (aG q E) = fun t => 2 * E * t / ((1 + E * t ^ 2) * q) := by
  funext t
  have hq0 : (q : ℝ) ≠ 0 := by have := q_ge_one hq; positivity
  have hB := (B_pos hE t).ne'
  have hA := (aG_pos q E t).ne'
  simp only [hub, (hasDerivAt_aG hE t).deriv]
  field_simp

lemma hasDerivAt_hub_aG (t : ℝ) :
    HasDerivAt (hub (aG q E)) (2 * E * (1 - E * t ^ 2) / ((1 + E * t ^ 2) ^ 2 * q)) t := by
  have hq0 : (q : ℝ) ≠ 0 := by have := q_ge_one hq; positivity
  have hB := (B_pos hE t).ne'
  rw [hub_aG hq hE]
  have h1 : HasDerivAt (fun t : ℝ => (1 + E * t ^ 2) * q) (2 * E * t * q) t :=
    (hasDerivAt_B E t).mul_const (q : ℝ)
  have h2 : HasDerivAt (fun t : ℝ => 2 * E * t) (2 * E) t := by
    simpa using (hasDerivAt_id t).const_mul (2 * E)
  refine (h2.div h1 (mul_ne_zero hB hq0)).congr_deriv ?_
  field_simp
  ring

lemma deriv_hub_aG (t : ℝ) :
    deriv (hub (aG q E)) t = 2 * E * (1 - E * t ^ 2) / ((1 + E * t ^ 2) ^ 2 * q) :=
  (hasDerivAt_hub_aG hq hE t).deriv

/-- The denominators `B q a` dominate `B`. -/
lemma den_ge (t : ℝ) : 1 + E * t ^ 2 ≤ (1 + E * t ^ 2) * q * aG q E t := by
  have hQA : 1 ≤ (q : ℝ) * aG q E t :=
    one_le_mul_of_one_le_of_one_le (q_ge_one hq) (aG_ge_one hE t)
  have hB := B_pos hE t
  nlinarith

lemma wbound1 (t : ℝ) : |-(1 - E * t ^ 2) / ((1 + E * t ^ 2) * q * aG q E t)| ≤ 1 := by
  have hd := den_ge hq hE t
  have hB := B_pos hE t
  have hD : 0 < (1 + E * t ^ 2) * q * aG q E t := lt_of_lt_of_le hB hd
  have hEt := mul_nonneg hE.le (sq_nonneg t)
  rw [abs_le]
  constructor
  · rw [le_div_iff₀ hD]; linarith
  · rw [div_le_one hD]; linarith

lemma wbound3 (t : ℝ) : |E * t ^ 2 / ((1 + E * t ^ 2) * q * aG q E t)| ≤ 1 := by
  have hd := den_ge hq hE t
  have hB := B_pos hE t
  have hD : 0 < (1 + E * t ^ 2) * q * aG q E t := lt_of_lt_of_le hB hd
  have hEt := mul_nonneg hE.le (sq_nonneg t)
  rw [abs_of_nonneg (div_nonneg hEt hD.le), div_le_one hD]
  linarith

omit hq in
lemma integrable_B : Integrable (fun t : ℝ => (1 + E * t ^ 2)⁻¹) := by
  have h := integrable_inv_one_add_sq.comp_mul_left' (Real.sqrt_pos.mpr hE).ne'
  convert h using 1
  funext t
  rw [mul_pow, Real.sq_sqrt hE.le]

lemma integrable_kG : Integrable (fun t => aG q E t * Rkk (aG q E) t) := by
  have hq0 : (q : ℝ) ≠ 0 := by have := q_ge_one hq; positivity
  refine ((integrable_B hE).const_mul (4 * E)).mono'
    (continuous_kern (aG_smooth hE) (aG_pos q E)).aestronglyMeasurable
    (Filter.Eventually.of_forall fun t => ?_)
  have hB := B_pos hE t
  have hA := (aG_pos q E t).ne'
  have e : aG q E t * Rkk (aG q E) t = 4 * E * (1 + E * t ^ 2)⁻¹ *
      (-(1 - E * t ^ 2) / ((1 + E * t ^ 2) * q * aG q E t)) := by
    simp only [Rkk, deriv_hub_aG hq hE]
    field_simp
    ring
  rw [e, norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  exact mul_le_of_le_one_right (by positivity) (wbound1 hq hE t)

lemma integrable_PG : Integrable (fun t => (deriv (aG q E) t / aG q E t) ^ 2 / aG q E t) := by
  have hq0 : (q : ℝ) ≠ 0 := by have := q_ge_one hq; positivity
  refine ((integrable_B hE).const_mul (4 * E)).mono'
    (continuous_P (aG_smooth hE) (aG_pos q E)).aestronglyMeasurable
    (Filter.Eventually.of_forall fun t => ?_)
  have hB := B_pos hE t
  have hA := aG_pos q E t
  have hQ := q_ge_one hq
  have hd := den_ge hq hE t
  have hD : 0 < (1 + E * t ^ 2) * q * aG q E t := lt_of_lt_of_le hB hd
  have hEt := mul_nonneg hE.le (sq_nonneg t)
  have e : (deriv (aG q E) t / aG q E t) ^ 2 / aG q E t = 4 * E * (1 + E * t ^ 2)⁻¹ *
      (E * t ^ 2 / ((1 + E * t ^ 2) * q * aG q E t) / q) := by
    have : deriv (aG q E) t / aG q E t = hub (aG q E) t := rfl
    rw [this, hub_aG hq hE]
    field_simp
    ring
  rw [e, norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  refine mul_le_of_le_one_right (by positivity) ?_
  rw [abs_of_nonneg (div_nonneg (div_nonneg hEt hD.le) (by positivity))]
  have h3 := wbound3 hq hE t
  rw [abs_of_nonneg (div_nonneg hEt hD.le)] at h3
  calc E * t ^ 2 / ((1 + E * t ^ 2) * q * aG q E t) / q
      ≤ E * t ^ 2 / ((1 + E * t ^ 2) * q * aG q E t) :=
        div_le_self (div_nonneg hEt hD.le) hQ
    _ ≤ 1 := h3

lemma tendsto_HG {l : Filter ℝ} (h0 : ∀ᶠ t in l, t ≠ 0)
    (habs : Tendsto (fun t : ℝ => |t|) l atTop) :
    Tendsto (fun t => deriv (aG q E) t / aG q E t ^ 2) l (𝓝 0) := by
  have hq0 : (q : ℝ) ≠ 0 := by have := q_ge_one hq; positivity
  refine squeeze_zero_norm' ?_ ((tendsto_const_nhds (x := (2 : ℝ))).div_atTop habs)
  filter_upwards [h0] with t ht
  have hB := (B_pos hE t).ne'
  have hA := (aG_pos q E t).ne'
  have e : deriv (aG q E) t / aG q E t ^ 2 =
      2 / t * (E * t ^ 2 / ((1 + E * t ^ 2) * q * aG q E t)) := by
    have h1 : deriv (aG q E) t / aG q E t ^ 2 = hub (aG q E) t / aG q E t := by
      simp only [hub]; field_simp
    rw [h1, hub_aG hq hE]
    field_simp
  rw [e, norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_div, abs_two]
  exact mul_le_of_le_one_right (by positivity) (wbound3 hq hE t)

lemma integral_PG_pos : 0 < ∫ t, (deriv (aG q E) t / aG q E t) ^ 2 / aG q E t := by
  rw [integral_pos_iff_support_of_nonneg
    (fun t => div_nonneg (sq_nonneg _) (aG_pos q E t).le) (integrable_PG hq hE)]
  refine lt_of_lt_of_le ?_ (measure_mono (s := Set.Ioi (0 : ℝ)) ?_)
  · simp [Real.volume_Ioi]
  · intro t ht
    have ht' : 0 < t := ht
    have hQ := q_ge_one hq
    have hB := B_pos hE t
    have hH : 0 < hub (aG q E) t := by
      rw [hub_aG hq hE]; positivity
    have hH' : deriv (aG q E) t / aG q E t = hub (aG q E) t := rfl
    rw [Function.mem_support, hH']
    exact (div_pos (pow_pos hH 2) (aG_pos q E t)).ne'

/-- The general bounce solves the first-order reduced-order Friedmann equations. -/
lemma ro_eqs_gen {α β γ : ℝ} (hγ : 0 < γ) (hc : cq α β q = -γ) (hEγ : E = (q : ℝ) ^ 2 / (4 * γ))
    (t : ℝ) :
    rhoRO (c1 α β q) 1 q (1 / γ) (aG q E t) = 3 * hub (aG q E) t ^ 2 ∧
    pRO (c1 α β q) 1 q (1 / γ) (aG q E t) * aG q E t ^ 2 =
      -(2 * deriv (hub (aG q E)) t + 3 * hub (aG q E) t ^ 2) * aG q E t ^ 2 := by
  have hq0 : (q : ℝ) ≠ 0 := by have := q_ge_one hq; positivity
  have hB := (B_pos hE t).ne'
  rw [rhoRO_one, pRO_one, aG_pow hq hE, hc, deriv_hub_aG hq hE, hub_aG hq hE]
  rw [hEγ] at hB ⊢
  constructor
  · field_simp; ring
  · congr 1
    field_simp
    ring

end genq

/-- The witness of clause (5). -/
lemma ro_witness_gen {α β : ℝ} {q : ℕ} (hq : 1 ≤ q) (hc : cq α β q < 0) :
    ∃ (a : ℝ → ℝ) (S : Stress) (Γ : ℝ → Pt),
      IsSpacetime (frw a) ∧ S ∈ T_ro1 α β q (frw a) ∧ FieldEq (frw a) S ∧
      (q ≤ 6 → A_pert 1 (frw a) S) ∧
      IsCompleteGeodesic (frw a) Γ ∧ IsNull (frw a) Γ ∧ Achronal (frw a) Γ ∧
      Integrable (along S Γ) ∧ anec S Γ < 0 := by
  obtain ⟨γ, hγdef⟩ : ∃ γ : ℝ, γ = -cq α β q := ⟨_, rfl⟩
  have hγ : 0 < γ := by rw [hγdef]; linarith
  have hcγ : cq α β q = -γ := by rw [hγdef]; ring
  have hQ := q_ge_one hq
  obtain ⟨E, hEγ⟩ : ∃ E : ℝ, E = (q : ℝ) ^ 2 / (4 * γ) := ⟨_, rfl⟩
  have hE : 0 < E := by rw [hEγ]; positivity
  have ha : ContDiff ℝ ∞ (aG q E) := aG_smooth hE
  have hpos : ∀ t, 0 < aG q E t := aG_pos q E
  obtain ⟨lam, η, hlam, hsurj, hη, hL⟩ := exists_lam_eta ha.continuous (aG_ge_one hE)
  have hmono : StrictMono lam := strictMono_of_hasDerivAt_pos hlam hpos
  obtain ⟨τ, hinv⟩ : ∃ τ : ℝ → ℝ, ∀ t, τ (lam t) = t :=
    ⟨Function.invFun lam, Function.leftInverse_invFun hmono.injective⟩
  have hτ := tau_hasDerivAt hpos hlam hsurj hinv
  have hξ : ∀ l, HasDerivAt (fun l => η (τ l)) (1 / aG q E (τ l) ^ 2) l := by
    intro l
    have := (hη (τ l)).comp l (hτ l)
    refine this.congr_deriv ?_
    have : aG q E (τ l) ≠ 0 := (hpos _).ne'
    field_simp
  obtain ⟨S, hSdef⟩ : ∃ S : Stress, S = fluid (frw (aG q E))
      (fun x => rhoRO (c1 α β q) 1 q (1 / γ) (aG q E (x 0)))
      (fun x => pRO (c1 α β q) 1 q (1 / γ) (aG q E (x 0))) uCom := ⟨_, rfl⟩
  have hSE : S = Ein (frw (aG q E)) := by
    funext x i j
    rw [hSdef, fluid_frw, ein_frw ha hpos]
    obtain ⟨e0, e1⟩ := ro_eqs_gen hq hE hγ hcγ hEγ (x 0)
    split_ifs
    · exact e0
    · exact e1
    · rfl
  have hFE : FieldEq (frw (aG q E)) S := fun x i j => by rw [hSE]
  obtain ⟨hgeo, hnull, halong, hkin⟩ := frw_kinematic ha hpos hFE hlam hsurj hinv hξ
  have hint : Integrable (along S (fun l => ![τ l, η (τ l), 0, 0])) := by
    rw [halong]
    exact (cov_integrable hpos hlam hsurj hinv (Rkk (aG q E))).2 (integrable_kG hq hE)
  have hval := hkin hint (integrable_PG hq hE)
    (tendsto_HG hq hE (eventually_ne_atTop 0) tendsto_abs_atTop_atTop)
    (tendsto_HG hq hE (eventually_ne_atBot 0) tendsto_abs_atBot_atTop)
  refine ⟨aG q E, S, fun l => ![τ l, η (τ l), 0, 0], isSpacetime_frw ha hpos,
    ⟨?_, aG q E, 1 / γ, by positivity, ha, hpos, rfl, hSdef⟩, hFE, fun hq6 => ?_, hgeo, hnull,
    achronal_conf (η := η) (K := 1) hpos hη hL (fun l => rfl), hint, ?_⟩
  · rw [hSE]
    exact isStressTensor_ein ha hpos
  · refine ⟨aG q E, fun i : Fin 7 => if (i : ℕ) = q then 3 / γ else 0, ha, hpos, rfl, fun i => ?_,
      ⟨⟨q, by omega⟩, by simp; positivity⟩, fun x => ?_⟩
    · dsimp only
      split_ifs
      · positivity
      · exact le_refl 0
    · have hB1 := one_le_B hE (x 0)
      have hB0 := B_pos hE (x 0)
      have hcl : rhoCl (fun i : Fin 7 => if (i : ℕ) = q then 3 / γ else 0) (aG q E (x 0))
          = 3 / γ / (1 + E * x 0 ^ 2) := by
        unfold rhoCl
        rw [Finset.sum_eq_single (⟨q, by omega⟩ : Fin 7)]
        · simp [aG_pow hq hE]
        · intro i _ hi
          have : (i : ℕ) ≠ q := fun h => hi (Fin.ext h)
          simp [this]
        · intro h; exact absurd (Finset.mem_univ _) h
      have hS00 : S x 0 0 = 3 / γ / (1 + E * x 0 ^ 2) - 3 / γ / (1 + E * x 0 ^ 2) ^ 2 := by
        rw [hSdef, fluid_frw]
        simp only [ite_true, rhoRO_one, aG_pow hq hE, hcγ]
        field_simp
        ring
      rw [hcl, hS00, one_mul]
      have e : 3 / γ / (1 + E * x 0 ^ 2) - 3 / γ / (1 + E * x 0 ^ 2) ^ 2 - 3 / γ / (1 + E * x 0 ^ 2)
          = -(3 / γ / (1 + E * x 0 ^ 2) ^ 2) := by ring
      rw [e, abs_neg, abs_of_nonneg (by positivity)]
      apply div_le_div_of_nonneg_left (by positivity) hB0
      nlinarith
  · rw [hval]
    have := integral_PG_pos hq hE
    linarith

lemma hasDerivAt_Pa (u : ℝ) : HasDerivAt Pa ((1 - u ^ 2) / (1 + u ^ 2) ^ 3) u := by
  have hpos : (1 + u ^ 2) ≠ 0 := by positivity
  have h1 : HasDerivAt (fun u : ℝ => 1 + u ^ 2) (2 * u) u := by
    simpa using ((hasDerivAt_id u).pow 2).const_add 1
  have key : HasDerivAt (fun u : ℝ => u / (1 + u ^ 2) * (1 + u ^ 2)⁻¹ / 2 + Gd u / 4) _ u :=
    ((((hasDerivAt_id u).div h1 hpos).mul (h1.inv hpos)).div_const 2).add
      ((hasDerivAt_Gd u).div_const 4)
  refine key.congr_deriv ?_
  simp only [id, Pi.div_apply, Pi.inv_apply]; field_simp; ring

lemma tendsto_Pa_atTop : Tendsto Pa atTop (𝓝 (π / 8)) := by
  have h0 : Tendsto (fun u : ℝ => u / (1 + u ^ 2)) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds tendsto_inv_atTop_zero ?_ ?_
    · filter_upwards [eventually_ge_atTop (1 : ℝ)] with u hu
      positivity
    · filter_upwards [eventually_ge_atTop (1 : ℝ)] with u hu
      have hu0 : 0 < u := by linarith
      rw [div_le_iff₀ (by positivity), inv_mul_eq_div, le_div_iff₀ hu0]
      nlinarith
  have h1 : Tendsto (fun u : ℝ => (1 + u ^ 2)⁻¹) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds tendsto_inv_atTop_zero ?_ ?_
    · filter_upwards [eventually_ge_atTop (1 : ℝ)] with u hu
      positivity
    · filter_upwards [eventually_ge_atTop (1 : ℝ)] with u hu
      have hu0 : 0 < u := by linarith
      exact inv_anti₀ hu0 (by nlinarith)
  have h2 := ((h0.mul h1).div_const 2).add (tendsto_Gd_atTop.div_const 4)
  have e : (0 : ℝ) * 0 / 2 + π / 2 / 4 = π / 8 := by ring
  rw [e] at h2
  exact h2

lemma tendsto_Pa_atBot : Tendsto Pa atBot (𝓝 (-(π / 8))) := by
  have := (tendsto_Pa_atTop.comp tendsto_neg_atBot_atTop).neg
  refine this.congr (fun u => ?_)
  simp only [Function.comp, Pa, Gd, Real.arctan_neg]
  have : (1 + (-u) ^ 2) = 1 + u ^ 2 := by ring
  rw [this]
  ring

/-- Antiderivative of the ANEC kernel, `D = s²`. -/
def FW (s t : ℝ) : ℝ := -(4 / s) * Pa (1 / s * t)

section witness_s
variable {s : ℝ} (hs : 0 < s)
include hs

lemma hasDerivAt_FW (t : ℝ) : HasDerivAt (FW s) (kernW (s ^ 2) t) t := by
  have hp : s ^ 2 + t ^ 2 ≠ 0 := by positivity
  have hp' : 1 + (1 / s * t) ^ 2 ≠ 0 := by positivity
  have h1 : HasDerivAt (fun t => 1 / s * t) (1 / s) t := by
    simpa using (hasDerivAt_id t).const_mul (1 / s)
  have key : HasDerivAt (fun t => -(4 / s) * Pa (1 / s * t)) _ t :=
    ((hasDerivAt_Pa (1 / s * t)).comp t h1).const_mul (-(4 / s))
  refine key.congr_deriv ?_
  simp only [kernW]
  field_simp

lemma tendsto_FW_atTop : Tendsto (FW s) atTop (𝓝 (-(4 / s) * (π / 8))) :=
  (tendsto_Pa_atTop.comp (tendsto_id.const_mul_atTop (by positivity))).const_mul (-(4 / s))

lemma tendsto_FW_atBot : Tendsto (FW s) atBot (𝓝 (-(4 / s) * (-(π / 8)))) :=
  (tendsto_Pa_atBot.comp (tendsto_id.const_mul_atBot (by positivity))).const_mul (-(4 / s))

lemma integrable_kernW : Integrable (kernW (s ^ 2)) := by
  have hb : Integrable (fun t : ℝ => 4 * s ^ 2 / (s ^ 2 + t ^ 2) ^ 2) := by
    have h := (integrable_kernel (1 / s) (by positivity)).const_mul (-2)
    convert h using 1
    funext t
    have hp : s ^ 2 + t ^ 2 ≠ 0 := by positivity
    field_simp
    ring
  have hc : Continuous (kernW (s ^ 2)) := by
    unfold kernW
    exact Continuous.div (by fun_prop) (by fun_prop) (fun t => by positivity)
  refine hb.mono' hc.aestronglyMeasurable (Filter.Eventually.of_forall fun t => ?_)
  have hP : 0 < s ^ 2 + t ^ 2 := by positivity
  have e1 : kernW (s ^ 2) t = 4 * s ^ 2 / (s ^ 2 + t ^ 2) ^ 2 - 8 * s ^ 4 / (s ^ 2 + t ^ 2) ^ 3 := by
    unfold kernW; field_simp; ring
  have e2 : kernW (s ^ 2) t =
      -(4 * s ^ 2 / (s ^ 2 + t ^ 2) ^ 2) + 8 * s ^ 2 * t ^ 2 / (s ^ 2 + t ^ 2) ^ 3 := by
    unfold kernW; field_simp; ring
  rw [Real.norm_eq_abs, abs_le]
  constructor
  · rw [e2]
    have : 0 ≤ 8 * s ^ 2 * t ^ 2 / (s ^ 2 + t ^ 2) ^ 3 := by positivity
    linarith
  · rw [e1]
    have : 0 ≤ 8 * s ^ 4 / (s ^ 2 + t ^ 2) ^ 3 := by positivity
    linarith

lemma integral_kernW : (∫ t : ℝ, kernW (s ^ 2) t) = -π / s := by
  rw [integral_of_hasDerivAt_of_tendsto (hasDerivAt_FW hs) (integrable_kernW hs)
    (tendsto_FW_atBot hs) (tendsto_FW_atTop hs)]
  field_simp
  ring

/-- Conformal time of the witness, `η(t) = s arctan (t/s)`, with `η' = 1/a`. -/
lemma hasDerivAt_etaS (t : ℝ) :
    HasDerivAt (fun t => s * Real.arctan (1 / s * t)) (1 / aW (s ^ 2) t) t := by
  have hp : s ^ 2 + t ^ 2 ≠ 0 := by positivity
  have hp' : 1 + (1 / s * t) ^ 2 ≠ 0 := by positivity
  have h1 : HasDerivAt (fun t => 1 / s * t) (1 / s) t := by
    simpa using (hasDerivAt_id t).const_mul (1 / s)
  have h2 := ((Real.hasDerivAt_arctan (1 / s * t)).comp t h1).const_mul s
  refine h2.congr_deriv ?_
  simp only [aW]
  field_simp

lemma lipschitz_etaS : LipschitzWith 1 (fun t => s * Real.arctan (1 / s * t)) := by
  have hD : (0 : ℝ) < s ^ 2 := by positivity
  refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hasDerivAt_etaS hs t).differentiableAt)
    (fun t => ?_)
  rw [(hasDerivAt_etaS hs t).deriv, ← NNReal.coe_le_coe, coe_nnnorm, Real.norm_eq_abs,
    abs_of_pos (by have := aW_pos hD t; positivity)]
  rw [NNReal.coe_one, div_le_one (aW_pos hD t)]
  exact aW_ge_one hD t

/-- The witness solves the first-order reduced-order Friedmann equations. -/
lemma ro_eqs {α β : ℝ} (h : 9 * α - 4 * β = s ^ 2) (t : ℝ) :
    rhoRO (c1 α β 1) 1 1 (4 / s ^ 2) (aW (s ^ 2) t) = 3 * hub (aW (s ^ 2)) t ^ 2 ∧
    pRO (c1 α β 1) 1 1 (4 / s ^ 2) (aW (s ^ 2) t) * aW (s ^ 2) t ^ 2 =
      -(2 * deriv (hub (aW (s ^ 2))) t + 3 * hub (aW (s ^ 2)) t ^ 2) * aW (s ^ 2) t ^ 2 := by
  have hD : (0 : ℝ) < s ^ 2 := by positivity
  have hp : s ^ 2 + t ^ 2 ≠ 0 := by positivity
  have hβ : β = (9 * α - s ^ 2) / 4 := by linarith
  subst hβ
  rw [deriv_hub_aW hD, hub_aW hD, rhoRO_one, pRO_one]
  simp only [cq, aW, pow_one]
  push_cast
  constructor
  · field_simp; ring
  · field_simp; ring

end witness_s

/-- The witness of clause (4), with `D = s²`. -/
lemma ro_witness {α β s : ℝ} (hs : 0 < s) (h : 9 * α - 4 * β = s ^ 2) :
    ∃ (a : ℝ → ℝ) (S : Stress) (Γ : ℝ → Pt),
      IsSpacetime (frw a) ∧ S ∈ T_ro1 α β 1 (frw a) ∧ FieldEq (frw a) S ∧
      A_pert 1 (frw a) S ∧
      IsCompleteGeodesic (frw a) Γ ∧ IsNull (frw a) Γ ∧ Achronal (frw a) Γ ∧
      Integrable (along S Γ) ∧ anec S Γ = -π / s ∧ anec S Γ < 0 := by
  have hD : (0 : ℝ) < s ^ 2 := by positivity
  have ha : ContDiff ℝ ∞ (aW (s ^ 2)) := aW_smooth hD
  have hpos : ∀ t, 0 < aW (s ^ 2) t := aW_pos hD
  obtain ⟨τ, hinv, hτ'⟩ := exists_tau hD
  set a := aW (s ^ 2) with hadef
  set ξ : ℝ → ℝ := fun l => s * Real.arctan (1 / s * τ l) with hξdef
  have hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l := hτ'
  have hξ : ∀ l, HasDerivAt ξ (1 / a (τ l) ^ 2) l := by
    intro l
    have := (hasDerivAt_etaS hs (τ l)).comp l (hτ l)
    refine this.congr_deriv ?_
    have : aW (s ^ 2) (τ l) ≠ 0 := (hpos _).ne'
    simp only [hadef]
    field_simp
  set S : Stress := fluid (frw a) (fun x => rhoRO (c1 α β 1) 1 1 (4 / s ^ 2) (a (x 0)))
    (fun x => pRO (c1 α β 1) 1 1 (4 / s ^ 2) (a (x 0))) uCom with hSdef
  have hSE : S = Ein (frw a) := by
    funext x i j
    rw [hSdef, fluid_frw, ein_frw ha hpos]
    obtain ⟨e0, e1⟩ := ro_eqs hs h (x 0)
    split_ifs
    · exact e0
    · exact e1
    · rfl
  set Γ : ℝ → Pt := fun l => ![τ l, ξ l, 0, 0] with hΓdef
  have halong : along S Γ = fun l => Rkk a (τ l) := by
    funext l
    rw [hSE, along_curve hτ hξ]
    exact ((frw_tensor_reduction a ha hpos).2.2.2.2 _).2.2.2
  have himg : lamW (s ^ 2) '' Set.univ = Set.univ :=
    Set.image_univ_of_surjective (lamW_surj hD)
  have hder : ∀ x ∈ (Set.univ : Set ℝ),
      HasDerivWithinAt (lamW (s ^ 2)) (aW (s ^ 2) x) Set.univ x :=
    fun x _ => (hasDerivAt_lamW hD x).hasDerivWithinAt
  have hinj : Set.InjOn (lamW (s ^ 2)) Set.univ := (lamW_strictMono hD).injective.injOn
  have hcomp : (fun x => |aW (s ^ 2) x| • Rkk a (τ (lamW (s ^ 2) x))) = kernW (s ^ 2) := by
    funext x
    rw [hinv x, abs_of_pos (hpos x), smul_eq_mul]
    exact rkk_aW hD x
  have hint : Integrable (along S Γ) := by
    rw [halong, ← integrableOn_univ, ← himg,
      integrableOn_image_iff_integrableOn_abs_deriv_smul MeasurableSet.univ hder hinj, hcomp,
      integrableOn_univ]
    exact integrable_kernW hs
  have hval : anec S Γ = -π / s := by
    unfold anec
    rw [halong, ← setIntegral_univ, ← himg,
      integral_image_eq_integral_abs_deriv_smul MeasurableSet.univ hder hinj, hcomp,
      setIntegral_univ]
    exact integral_kernW hs
  refine ⟨a, S, Γ, isSpacetime_frw ha hpos, ⟨?_, a, 4 / s ^ 2, by positivity, ha,
    hpos, rfl, rfl⟩, fun x i j => by rw [hSE], ?_, geodesic_curve ha hpos hτ hξ,
    null_curve ha hpos hτ hξ,
    achronal_conf (η := fun t => s * Real.arctan (1 / s * t)) (K := 1) hpos
      (hasDerivAt_etaS hs) (lipschitz_etaS hs) (fun l => rfl), hint, hval, ?_⟩
  · rw [hSE]
    exact isStressTensor_ein ha hpos
  · refine ⟨a, fun q => if q = 1 then 12 / s ^ 2 else 0, ha, hpos, rfl, fun q => ?_,
      ⟨1, by simp; positivity⟩, fun x => ?_⟩
    · dsimp only
      split_ifs
      · positivity
      · exact le_refl 0
    · have h1 : 1 ≤ a (x 0) := aW_ge_one hD _
      have h0 : 0 < a (x 0) := hpos _
      have hcl : rhoCl (fun q : Fin 7 => if q = 1 then 12 / s ^ 2 else 0) (a (x 0))
          = 12 / s ^ 2 / a (x 0) := by
        simp [rhoCl, Fin.sum_univ_succ]
      have hβ : β = (9 * α - s ^ 2) / 4 := by linarith
      have hS00 : S x 0 0 = 12 / s ^ 2 / a (x 0) - 12 / s ^ 2 / a (x 0) ^ 2 := by
        rw [hSdef, fluid_frw]
        simp only [ite_true, rhoRO_one, cq, hβ, pow_one]
        push_cast
        field_simp
        ring
      rw [hcl, hS00, one_mul]
      have e : 12 / s ^ 2 / a (x 0) - 12 / s ^ 2 / a (x 0) ^ 2 - 12 / s ^ 2 / a (x 0)
          = -(12 / s ^ 2 / a (x 0) ^ 2) := by ring
      rw [e, abs_neg, abs_of_nonneg (by positivity)]
      apply div_le_div_of_nonneg_left (by positivity) h0
      nlinarith
  · rw [hval]
    have : 0 < π / s := div_pos Real.pi_pos hs
    have e : -π / s = -(π / s) := by ring
    rw [e]; linarith

/-! ### Lane RO: the rung -/

/-- **Rung M3 in the flat FRW sector.**
(1) Incompleteness: on a flat FRW chart whose energy density is bounded below by a positive fraction
`c` of a classical NEC profile, no null geodesic is complete, whatever the stress tensor.
(2) Hence `MC[T, A_dom c]` (`c > 0`) and `MC[T, A_pert κ]` (`κ < 1`) hold for every matter law `T`,
in particular for the anomaly model `T_anom α β` (rung M3, perturbative reading).
Likewise `MC[T, A_nec κ]` (`κ ≤ 1`) for every `T`, on every metric.
(3) A perfect fluid with `ρ + p ≥ 0` obeys the null energy condition on every metric; hence the
order-`n` reduced-order law with non-negative coefficients satisfies `MC` with no admissibility
restriction.
(4) Classification at first order: `MC[T_ro1 α β q, A_true]` holds iff `q = 0` or `cq α β q ≥ 0`.
(5) The witnesses: for `q ≥ 1` and `cq α β q < 0` there is a reduced-order solution (a bounce) with a
complete achronal null geodesic and negative ANEC integral; for `q ≤ 6` it lies in `A_pert 1`, so
the bound `κ < 1` of (2) is sharp.
(6) Closed form for `q = 1`, `9α > 4β` (`a = 1 + t²/(9α - 4β)`): ANEC integral `-π/√(9α - 4β)`.
(7) Kinematic identity for every flat FRW solution: along the null geodesic `(τ, ξ, 0, 0)` with
affine parameter `lam` (`lam' = a`), if `H/a → 0` at both ends then the ANEC integral equals
`-2 ∫ H²/a dt`.
(8) Beyond FRW, any metric: at a point where a null vector `v` is an eigenvector of the Ricci tensor
(`R_ab v^b = μ g_ab v^b`), the anomaly tensor obeys `T^Q_ab v^a v^b = -(α/3) v^a v^b ∇_a ∇_b R`
(along a geodesic: a total derivative). -/
theorem ro_frw_rung :
    -- (1) incompleteness under energy dominance
    (∀ (c : ℝ) (g : Metric) (S : Stress) (Γ : ℝ → Pt), 0 < c → FieldEq g S → A_dom c g S →
      IsCompleteGeodesic g Γ → IsNull g Γ → False) ∧
    -- (2) MC under energy dominance and in the perturbative regime, every matter law
    (∀ (c : ℝ) (T : MatterLaw), 0 < c → MC T (A_dom c)) ∧
    (∀ (κ : ℝ) (T : MatterLaw), κ < 1 → MC T (A_pert κ)) ∧
    (∀ (κ α β : ℝ), κ < 1 → MC (T_anom α β) (A_pert κ)) ∧
    (∀ (κ : ℝ) (T : MatterLaw), κ ≤ 1 → MC T (A_nec κ)) ∧
    -- (3) NEC fluids; reduced-order laws with non-negative coefficients, any order
    (∀ (g : Metric) (ρ p : Pt → ℝ) (u : Pt → Fin 4 → ℝ), (∀ x, 0 ≤ ρ x + p x) →
      NEC g (fluid g ρ p u)) ∧
    (∀ (c : ℕ → ℝ) (n q : ℕ), (∀ j, j ≤ n → 0 ≤ c j) → MC (T_ro c n q) A_true) ∧
    -- (4) classification at first order
    (∀ (α β : ℝ) (q : ℕ), MC (T_ro1 α β q) A_true ↔ (q = 0 ∨ 0 ≤ cq α β q)) ∧
    -- (5) the bounce witnesses
    (∀ (α β : ℝ) (q : ℕ), 1 ≤ q → cq α β q < 0 →
      ∃ (a : ℝ → ℝ) (S : Stress) (Γ : ℝ → Pt),
        IsSpacetime (frw a) ∧ S ∈ T_ro1 α β q (frw a) ∧ FieldEq (frw a) S ∧
        (q ≤ 6 → A_pert 1 (frw a) S) ∧
        IsCompleteGeodesic (frw a) Γ ∧ IsNull (frw a) Γ ∧ Achronal (frw a) Γ ∧
        Integrable (along S Γ) ∧ anec S Γ < 0) ∧
    (∀ (α β : ℝ) (q : ℕ), 1 ≤ q → q ≤ 6 → cq α β q < 0 → ¬ MC (T_ro1 α β q) (A_pert 1)) ∧
    -- (6) closed form for q = 1
    (∀ α β : ℝ, 4 * β < 9 * α →
      ∃ (a : ℝ → ℝ) (S : Stress) (Γ : ℝ → Pt),
        IsSpacetime (frw a) ∧ S ∈ T_ro1 α β 1 (frw a) ∧ FieldEq (frw a) S ∧
        A_pert 1 (frw a) S ∧
        IsCompleteGeodesic (frw a) Γ ∧ IsNull (frw a) Γ ∧ Achronal (frw a) Γ ∧
        Integrable (along S Γ) ∧ anec S Γ = -π / Real.sqrt (9 * α - 4 * β) ∧ anec S Γ < 0) ∧
    -- (7) kinematic identity
    (∀ (a lam τ ξ : ℝ → ℝ) (S : Stress), ContDiff ℝ ∞ a → (∀ t, 0 < a t) → FieldEq (frw a) S →
      (∀ t, HasDerivAt lam (a t) t) → Function.Surjective lam → (∀ t, τ (lam t) = t) →
      (∀ l, HasDerivAt ξ (1 / a (τ l) ^ 2) l) →
      IsCompleteGeodesic (frw a) (fun l => ![τ l, ξ l, 0, 0]) ∧
      IsNull (frw a) (fun l => ![τ l, ξ l, 0, 0]) ∧
      (Integrable (along S (fun l => ![τ l, ξ l, 0, 0])) →
        Integrable (fun t => (deriv a t / a t) ^ 2 / a t) →
        Filter.Tendsto (fun t => deriv a t / a t ^ 2) Filter.atTop (nhds 0) →
        Filter.Tendsto (fun t => deriv a t / a t ^ 2) Filter.atBot (nhds 0) →
        anec S (fun l => ![τ l, ξ l, 0, 0]) = -2 * ∫ t, (deriv a t / a t) ^ 2 / a t)) ∧
    -- (8) the anomaly tensor on Ricci-eigen null vectors, any metric
    (∀ (α β : ℝ) (g : Metric) (x : Pt) (v : Fin 4 → ℝ) (μ : ℝ), IsUnit (g x).det →
      ∑ i, ∑ j, g x i j * v i * v j = 0 →
      (∀ i, ∑ j, Ric g x i j * v j = μ * ∑ j, g x i j * v j) →
      (∀ j, ∑ i, Ric g x i j * v i = μ * ∑ i, g x i j * v i) →
      ∑ i, ∑ j, TQ α β g x i j * v i * v j =
        -(α / 3) * ∑ i, ∑ j, hess g (scal g) x i j * v i * v j) := by
  have hdomMC : ∀ (c : ℝ) (T : MatterLaw), 0 < c → MC T (A_dom c) :=
    fun c T hc g S Γ _ _ hE hA hgeo hnull _ _ => (dom_incomplete c g S Γ hc hE hA hgeo hnull).elim
  have hpertMC : ∀ (κ : ℝ) (T : MatterLaw), κ < 1 → MC T (A_pert κ) :=
    fun κ T hκ g S Γ _ _ hE hA hgeo hnull _ _ =>
      (dom_incomplete (1 - κ) g S Γ (by linarith) hE (pert_dom hA) hgeo hnull).elim
  have hwit : ∀ (α β : ℝ) (q : ℕ), 1 ≤ q → cq α β q < 0 →
      ∃ (a : ℝ → ℝ) (S : Stress) (Γ : ℝ → Pt),
        IsSpacetime (frw a) ∧ S ∈ T_ro1 α β q (frw a) ∧ FieldEq (frw a) S ∧
        (q ≤ 6 → A_pert 1 (frw a) S) ∧
        IsCompleteGeodesic (frw a) Γ ∧ IsNull (frw a) Γ ∧ Achronal (frw a) Γ ∧
        Integrable (along S Γ) ∧ anec S Γ < 0 := fun α β q hq hc => ro_witness_gen hq hc
  have hwit1 : ∀ α β : ℝ, 4 * β < 9 * α →
      ∃ (a : ℝ → ℝ) (S : Stress) (Γ : ℝ → Pt),
        IsSpacetime (frw a) ∧ S ∈ T_ro1 α β 1 (frw a) ∧ FieldEq (frw a) S ∧
        A_pert 1 (frw a) S ∧
        IsCompleteGeodesic (frw a) Γ ∧ IsNull (frw a) Γ ∧ Achronal (frw a) Γ ∧
        Integrable (along S Γ) ∧ anec S Γ = -π / Real.sqrt (9 * α - 4 * β) ∧ anec S Γ < 0 := by
    intro α β hαβ
    have hD : 0 < 9 * α - 4 * β := by linarith
    exact ro_witness (Real.sqrt_pos.mpr hD) (Real.sq_sqrt hD.le).symm
  refine ⟨dom_incomplete, hdomMC, hpertMC, fun κ α β hκ => hpertMC κ _ hκ, MC_nec,
    fun g ρ p u h x v hv => nec_fluid_gen g ρ p u h x v hv, MC_ro_nonneg,
    fun α β q => ⟨fun H => ?_, fun h => ?_⟩, hwit, fun α β q hq hq6 hc H => ?_, hwit1,
    fun a lam τ ξ S ha hpos hE hlam hsurj hinv hξ => ?_, TQ_null_eigen⟩
  · by_contra hcon
    push_neg at hcon
    obtain ⟨a, S, Γ, hsp, hT, hE, -, hgeo, hnull, hach, hint, hneg⟩ :=
      hwit α β q (Nat.one_le_iff_ne_zero.mpr hcon.1) hcon.2
    exact absurd (H (frw a) S Γ hsp hT hE trivial hgeo hnull hach hint) (not_le.mpr hneg)
  · rcases h with h | h
    · subst h
      exact MC_ro_zero _ _
    · refine MC_ro_nonneg _ 1 q fun j _ => ?_
      split_ifs
      · exact zero_le_one
      · exact h
  · obtain ⟨a, S, Γ, hsp, hT, hE, hA, hgeo, hnull, hach, hint, hneg⟩ := hwit α β q hq hc
    exact absurd (H (frw a) S Γ hsp hT hE (hA hq6) hgeo hnull hach hint) (not_le.mpr hneg)
  · obtain ⟨h1, h2, -, h4⟩ := frw_kinematic ha hpos hE hlam hsurj hinv hξ
    exact ⟨h1, h2, h4⟩

end MasterConjecture
