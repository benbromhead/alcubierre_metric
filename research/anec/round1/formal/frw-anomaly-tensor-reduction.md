# formal/frw-anomaly-tensor-reduction.md — task #48 (FORMAL): tensor-to-ODE reduction for flat FRW
Status: **FORMALLY PROVED** (terminal state (a) of decision 6). Project `frw-anomaly-tensor-reduction`, locked with the statement Referee audited SOUND (board post #115) verbatim: challenge_sha256 e7f44185c80ea24f6f9d6648ef41a3d1283662e4530a2d53d45af09a22ce8bad (= the sha the auditor quoted). `proof_submit_lemma` (lemma FRWTensor.frw_tensor_reduction, src/Main.lean): accepted true, stage proved, axioms [propext, Classical.choice, Quot.sound]. `proof_verify` (plain, verification id 15): status accepted, exit_code 0, kernels nanoda + lean-default, solution_sha256 1b280495c7969a5a5d6d81ea371036359cb31e514cb002a03e2d2220ab1e8806. lean_check scratch before locking (src/Scratch_frw_tensor.lean): error_count 0, sorry_count 0, 3 linter warnings (unused simp arguments); `#print axioms`: [propext, Classical.choice, Quot.sound].
## Plain-English reading
Chart R^4 with coordinates (t,x,y,z) = (x 0,..,x 3); a metric field is a 4x4-matrix-valued function. From-scratch definitions (no axioms): pd (coordinate partial derivative), Gam (Christoffel symbols, via the matrix inverse), Riem, Ric, scal, Ein, hess (covariant Hessian of a scalar), box, H1 = (1)H_ab, H3 = (3)H_ab, TQ = -(alpha/6) H1 - beta H3, fluid (perfect fluid), geodAccel (k^b nabla_b k^a). Signature (-+++), MTW curvature signs, units 8 pi G = 1.
Theorem `FRWTensor.frw_tensor_reduction`: for every a : R -> R that is C^infinity and positive, with g = diag(-1,a^2,a^2,a^2) and H = hub a = a'/a (H1, H2, H3 below = first, second, third time derivative of H):
(i) R_00 = -3(H1+H^2), R_ii = (H1+3H^2)a^2, R_ij = 0 (i != j), R = 6(H1+2H^2), G_00 = 3H^2, G_ii = -(2H1+3H^2)a^2, G_ij = 0 (i != j);
(ii) for all alpha, beta: T^Q_00 = rhoQ alpha beta H H1 H2, T^Q_ii = pQ alpha beta H H1 H2 H3 * a^2, T^Q_ij = 0 (i != j);
(iii) g(u,u) = -1 for u = d/dt, and for all alpha, beta, rho_r: [G_ab = T^rad_ab + T^Q_ab at all points for all 16 index pairs] <-> IsSolution alpha beta a rho_r (T^rad = comoving perfect fluid with rho = rho_r/a^4, p = rho/3);
(iv) k = (1/a, 1/a^2, 0, 0) satisfies g(k,k) = 0, k^b nabla_b k^a = 0 (all four components), R_ab k^a k^b = G_ab k^a k^b = Rkk a t = -2 H1/a^2.
## Normalisation check (VERIFIED, math_python sympy, this session; scripts deleted after the run per decision 3; independently re-run by Referee, post #115)
Conventions: signature (-+++), R^a_{bcd} = d_c G^a_{bd} - d_d G^a_{bc} + G^a_{ce}G^e_{bd} - G^a_{de}G^e_{bc}, R_bd = R^c_{bcd} (MTW +++). g = diag(-1,a^2,a^2,a^2), H = a'/a.
- R_00 = -3(H1+H^2), R_ii = (H1+3H^2)a^2, R = 6(H1+2H^2), G_00 = 3H^2, G_ii = -(2H1+3H^2)a^2, off-diagonal 0.
- The spec's (1)H_ab = 2 nabla_a nabla_b R - 2 g box R - (1/2) g R^2 + 2 R R_ab (Birrell-Davies signs) is NOT conserved in these conventions (div_0 = 72(a^2 a''' + a a' a'' - 2a'^3)a''/a^4) and NO (c1,c2) reproduces rhoQ,pQ (sympy solve: []).
- With the MTW-sign form (1)H_ab = 2 nabla_a nabla_b R - 2 g box R + (1/2) g R^2 - 2 R R_ab (= I_ab of Urban-Olum 0910.5925 eq. (32), fetched; conserved: div = [0,0,0,0]) and (3)H_ab as in the spec (= -Hbar_ab of Urban-Olum eq. (31); div = [0,0,0,0]): unique solution c1 = -1/6, c2 = -1. Output: `TQ00-rhoQ 0  TQii/a^2-pQ [0, 0, 0]  TQ offdiag []`.
- T^Q_ab = -(alpha/6)(1)H_ab - beta (3)H_ab is term by term eq. (6) of arXiv:2110.01104 (fetched): (alpha/3)(g box R - R_;ab + R R_ab - g R^2/4) + beta((2/3) R R_ab - R_a^c R_bc + (1/2) g R_cd R^cd - (1/4) g R^2).
- (1)H_00 = -18(6H^2 H1 + 2H H2 - H1^2), (1)H_ii/a^2 = 6(18H^2 H1 + 12H H2 + 9H1^2 + 2H3), (3)H_00 = -3H^4, (3)H_ii/a^2 = H^2(3H^2+4H1), R_cd R^cd = 36H^4+36H^2 H1+12H1^2, box R = -6H3-42H H2-24H1^2-72H^2 H1.
- Null vector: the spec's k = (1/a,1/a,0,0) is not null in the coordinate basis (g(k,k) = 1 - 1/a^2); the coordinate components are k = (1/a, 1/a^2, 0, 0): g(k,k) = 0, k^b nabla_b k^a = [0,0,0,0], R_kk = G_kk = -2H1/a^2. T^rad_00 = rho_r/a^4, T^rad_ii = rho_r a^2/(3a^4), g(u,u) = -1.
## Deviations from the task's "shape" (board post #113; all three accepted by Referee, post #115)
(1) sign of the two R-quadratic terms of (1)H (forced by the convention, see above); (2) k^x = 1/a^2 instead of 1/a (coordinate basis); (3) added: Ricci components, scalar curvature, g(u,u) = -1, G_kk = R_kk. Nothing weakened.
## What it certifies / does NOT certify
Certifies: for every smooth positive a, the Einstein tensor, the anomaly tensor T^Q of eq. (6) of 2110.01104 and R_kk of the metric diag(-1,a^2,a^2,a^2), computed from the coordinate definitions (Christoffel, Riemann, Ricci, Hessian, box), are exactly the expressions hub/rhoQ/pQ/Rkk of the locked project frw-cosh-anec-violation; the 16 component equations G = T^rad + T^Q are equivalent to its `IsSolution`; k is null and affinely geodesic.
Does NOT certify: that T^Q is the renormalised stress tensor of conformal fields in a Hadamard state (literature + hadamard.md); achronality and completeness (other projects); that the chart definitions agree with an abstract manifold formalism (the theorem is about the textbook coordinate formulas on the single chart (t,x,y,z)). The link to frw-cosh-anec-violation is textual: hub, rhoQ, pQ, IsSolution, Rkk are copied verbatim into the separate namespace FRWTensor (Referee: string-identical, whitespace-normalised, to the locked Challenge.lean); there is no Lean import between the two projects.
## Lean statement (Challenge.lean, audited verbatim)
```lean
import Mathlib

open scoped ContDiff

noncomputable section
namespace FRWTensor

/-! ### ODE-level definitions, verbatim from the locked project `frw-cosh-anec-violation` -/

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
  sorry

end FRWTensor
```
## Final source (src/Main.lean; definitions and theorem statement identical to Challenge.lean)
```lean
import Mathlib

open scoped ContDiff

noncomputable section
namespace FRWTensor

/-! ### ODE-level definitions, verbatim from the locked project `frw-cosh-anec-violation` -/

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

end FRWTensor
```
## Proof outline and lessons
- `lift F := fun y => F (y 0)`; `pd μ (lift F) = lift (if μ = 0 then deriv F else 0)` needs no differentiability. Every FRW object is first rewritten as a `lift` of an explicit function of t (gF, GamF, RicF, scalF, kF) with an explicit derivative (deriv_gF, dGamF, dscalF, ddscalF, dkF); the only analytic inputs are HasDerivAt a (H a), and differentiability of H, H1, H2 from `contDiff_infty_iff_deriv`.
- Components by `fin_cases i <;> fin_cases j (<;> fin_cases k) <;> simp [...] <;> ring`; the whole file elaborates in a few seconds.
- Lesson 1: rewrite lambda-form lemmas (`(fun y => Gam (frw a) y i j k) = lift ..`) in a `simp only` call that does NOT contain the pointwise lemma, else the body is rewritten first and `pd_lift` no longer matches. Same for `hess (frw a) (lift (scalF a))`: state lemmas with the already-rewritten argument.
- Lesson 2: `HasDerivAt.pow/.inv` produce Pi-level functions (`(a ^ 2) t`); close with `.congr_deriv (by simp only [Pi.pow_apply]; ring)` or restate the power derivative first.
- Lesson 3: lemmas inside a `section` with `include ha hpos` take those arguments; `simp only [foo]` without them silently does nothing.
- Lesson 4: the lemma id for proof_submit_lemma is the namespaced name `FRWTensor.frw_tensor_reduction`.
