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

/-! ### Lane RO, general metrics and formal power series (follow-up) -/

/-- Coefficientwise extension of an additive map `D : R → R` to formal power series in `ε`
(for `R` a ring of functions of time and `D = d/dt`: the time derivative of a formal family). -/
def psD {R : Type} [CommRing R] (D : R →+ R) (F : PowerSeries R) : PowerSeries R :=
  PowerSeries.mk fun n => D (PowerSeries.coeff n F)

/-- **Rung M3 beyond flat FRW: first order on classical null lines; all orders; formal series.**
(1) On a spacetime solving `G = S` with `S` symmetric and obeying the null energy condition, a null
vector `v ≠ 0` with `S_ab v^a v^b = 0` is an eigenvector of the Ricci tensor (in both index slots).
(2) Hence along a complete null geodesic `Γ` with `S_kk = 0` on it (in particular a complete achronal
null geodesic of a classical solution, by rigidity): the curvature scalar is twice differentiable
along `Γ`, `T^Q_kk = -(α/3) d²R/dl²` at every point, the first-order reduced ANEC integral
`∫ T^Q_kk dl` equals the boundary term `-(α/3) [dR/dl]` whenever the two limits exist, and it equals
`0` whenever `R` is bounded along `Γ`.
(3) Order `n` on flat FRW: if the reduced Friedmann polynomial `Σ c_j y^j` is bounded below by a
positive constant on `y ≥ 0`, then `MC[T_ro c n q, A_true]`.
(4) A flat FRW solution of the classical Friedmann equation with barotropic NEC matter that is
defined (smooth, positive) for all cosmic time has only the `q = 0` component and constant Hubble
rate: Minkowski or flat-chart de Sitter.
(5) Formal de Sitter rigidity: a formal power series `H = Σ εʲ hⱼ` solving the anomaly-corrected
Friedmann equation `3H² = Λ + ε(3βH⁴ + α(18H²Ḣ + 6HḦ - 3Ḣ²))` whose leading coefficient is constant
and regular has all coefficients constant.
(6) Formal Minkowski rigidity: with `Λ = 0`, in a ring where `3x² = 0` forces `x = 0`, `H = 0`. -/
theorem ro_general_rung :
    -- (1) Ricci eigenvector
    (∀ (g : Metric) (S : Stress) (x : Pt) (v : Fin 4 → ℝ), IsSpacetime g →
      (∀ (y : Pt) (i j : Fin 4), S y i j = S y j i) → NEC g S → FieldEq g S → v ≠ 0 →
      ∑ i, ∑ j, g x i j * v i * v j = 0 → ∑ i, ∑ j, S x i j * v i * v j = 0 →
      ∃ μ : ℝ, (∀ i, ∑ j, Ric g x i j * v j = μ * ∑ j, g x i j * v j) ∧
        (∀ j, ∑ i, Ric g x i j * v i = μ * ∑ i, g x i j * v i)) ∧
    -- (2) total derivative, boundary term, vanishing
    (∀ (α β : ℝ) (g : Metric) (S : Stress) (Γ : ℝ → Pt), IsSpacetime g →
      (∀ (y : Pt) (i j : Fin 4), S y i j = S y j i) → NEC g S → FieldEq g S →
      IsCompleteGeodesic g Γ → IsNull g Γ → (∀ l, along S Γ l = 0) →
      (∀ l, DifferentiableAt ℝ (fun s => scal g (Γ s)) l) ∧
      (∀ l, DifferentiableAt ℝ (deriv (fun s => scal g (Γ s))) l) ∧
      (∀ l, along (TQ α β g) Γ l = -(α / 3) * deriv (deriv (fun s => scal g (Γ s))) l) ∧
      (∀ Lp Lm : ℝ, Integrable (along (TQ α β g) Γ) →
        Filter.Tendsto (deriv (fun s => scal g (Γ s))) Filter.atTop (nhds Lp) →
        Filter.Tendsto (deriv (fun s => scal g (Γ s))) Filter.atBot (nhds Lm) →
        anec (TQ α β g) Γ = -(α / 3) * (Lp - Lm)) ∧
      (Integrable (along (TQ α β g) Γ) → (∃ C : ℝ, ∀ l, |scal g (Γ l)| ≤ C) →
        anec (TQ α β g) Γ = 0)) ∧
    -- (3) order n, flat FRW
    (∀ (c : ℕ → ℝ) (n q : ℕ),
      (∃ κ : ℝ, 0 < κ ∧ ∀ y : ℝ, 0 ≤ y → κ ≤ ∑ j ∈ Finset.range (n + 1), c j * y ^ j) →
      MC (T_ro c n q) A_true) ∧
    -- (4) classical solutions on all of cosmic time
    (∀ (a : ℝ → ℝ) (w : Fin 7 → ℝ), ContDiff ℝ ∞ a → (∀ t, 0 < a t) → (∀ q, 0 ≤ w q) →
      (∀ t, 3 * (deriv a t / a t) ^ 2 = rhoCl w (a t)) →
      (∀ q : Fin 7, q ≠ 0 → w q = 0) ∧ ∀ t, deriv a t / a t = deriv a 0 / a 0) ∧
    -- (5) formal de Sitter rigidity
    (∀ (R : Type) [CommRing R] (D : R →+ R) (α β Λ : R) (H : PowerSeries R),
      (∀ x y, D (x * y) = D x * y + x * D y) → D α = 0 → D β = 0 → D Λ = 0 →
      3 * H ^ 2 = PowerSeries.C Λ + PowerSeries.X * (3 * PowerSeries.C β * H ^ 4 +
        PowerSeries.C α * (18 * H ^ 2 * psD D H + 6 * H * psD D (psD D H) - 3 * psD D H ^ 2)) →
      D (PowerSeries.coeff 0 H) = 0 → (∀ x : R, 6 * PowerSeries.coeff 0 H * x = 0 → x = 0) →
      psD D H = 0) ∧
    -- (6) formal Minkowski rigidity
    (∀ (R : Type) [CommRing R] (D : R →+ R) (α β : R) (H : PowerSeries R),
      3 * H ^ 2 = PowerSeries.X * (3 * PowerSeries.C β * H ^ 4 +
        PowerSeries.C α * (18 * H ^ 2 * psD D H + 6 * H * psD D (psD D H) - 3 * psD D H ^ 2)) →
      (∀ x : R, 3 * x ^ 2 = 0 → x = 0) → H = 0) := by
  sorry

end MasterConjecture
