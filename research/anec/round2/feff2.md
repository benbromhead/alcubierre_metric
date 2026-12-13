# feff2.md — task #105 (FEFF2): exact closed-form F > 0 violator; open cells of the effective-coupling table

**Verdict.** FORMAL (two kernel-verified projects; second one §5): for every α < 0 and 24|α| ≤ β ≤ (55/2)|α|, MC[T_anomW α β, A_F[α,β] ∧ f > 0] is FALSE, hence MC[T_anomW α β, A_F] and MC[T_anom α β, A_F] are FALSE. Positive effective gravitational coupling does not rescue achronal ANEC, now with an exact closed-form witness and a kernel-checked proof (not numerics). Project `anec-effective-coupling-counterexample`, root `MasterConjecture.effective_coupling_counterexample`, Challenge sha256 9cc196c7a8e19770a98ed2469f1d914951b67355b95e6227a024d8d762eedb49 (RefC statement audit SOUND, board #466). proof_submit_lemma: **accepted**, axioms [propext, Classical.choice, Quot.sound]. proof_verify plain id 96: **accepted, exit_code 0** (kernels nanoda, lean-default; solution sha256 061362fa…1b8b). Solution src/Main.lean 7177 lines, sha256 061362fa06616acc0383c119f8cd137d925d9927cd853ada451b0d5dabd51b8b, `import Mathlib` only.

## 1. The witness (VERIFIED exact by sympy, mpmath; now FORMAL)
Units 8πG = 1, T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H, closed FRW on Master2's hemisphere chart `hemi a` (anec-m2-iff). c² = 7/(11α + 20β), T = tanh(ct), x = T²:
**a(t) = (125/(3c)) · cosh(ct) / q(T), q(T) = 50 − 18T² + 4T⁴ − 3T⁶** (29 ≤ q ≤ 50, so a ≥ (5/(6c))cosh(ct)).
- Conformal time, closed form: η(t) = (6/5)[(133/160)·arctan(sinh ct) + tanh(ct)·sech(ct)·(27/160 − (3/400)T² + T⁴/100)], η′ = 1/a; conformal height L = 2η(∞) = (399/400)π < π.
- H = c·n₁(T)/q, Ḣ = c²n₂/q², Ḧ = c³n₃/q³, H⃛ = c⁴n₄/q⁴, n_{k+1} = (1 − T²)(n_k′q − k·n_k q′) (degrees 7, 14, 21, 28); 1/a² = (9c²/15625)(1 − T²)q².
- With A = αc², B = βc² (so 11A + 20B = 7, A ∈ [−1/67, −1/77] exactly when β/|α| ∈ [24, 27.5]): N = ρ_cl + p_cl = c²(1 − x)·p_N(x; A, B)/q⁴, F = 1 − (α/3)R − 2β(H² + 1/a²) = p_F(x; A, B)/q², ρ_cl = c²·p_ρ(x; A, B)/q⁴, polynomials of degree 25, 13, 26 in x, affine in (A, B).
- Positivity certificates (exact rational, in Lean): at the end points P₁ = (−1/67, 24/67), P₂ = (−1/77, 5/14): p_N = Σ d_k (x − lo)^k (hi − x)^{25−k}, d_k > 0, on [0,1/3], [1/3,2/3], [2/3,1]; p_F − ε = Σ d_k x^k (1 − x)^{13−k} with ε = 17277/2000 (P₁), 693/2000 (P₂); p_ρ single piece. Affinity gives the whole segment.
- Classical part S_cl = Ein − T^Q: WEC (ρ_cl ≥ 0, ρ_cl + p_cl ≥ 0), conserved; F > 0 and f = 1 − (α/3)R ≥ F > 0 everywhere; anec < 0 (numerically −0.0630c; Lean proves < 0 without its value).
- Lesson of the search (math_python): on-shell symmetric bounces are parametrised by H² = W(u), u = 1/a²; then N = (2/3)u dρ_cl/du. a² = A + B cosh 2ct and degree ≤ 2 corrections to cosh: no member (optimum = de Sitter); degree 3: feasible with margins ~1e−3. Y = Ḣ − 1/a² must change sign (N/a = −2YF/a + 2α d/dt[(Ẏ + 4HY)/a]), so the round-1 profile lemma `anec_neg_of_profile` (Y > 0) does not apply; see §2.

## 2. Lean proof architecture (new kernels; everything else reused from Master2's verified anec-m2-iff source, lines 242–6083 verbatim)
1. **Wirtinger kernel `anec_neg_of_height`** (new, general): any scale factor a ≥ m₀ > 0 with a → ∞ at both ends, H and Y = Ḣ − 1/a² bounded, and conformal time |η| ≤ θ₀ < π/2 has ∫R_kk dλ < 0 and R_kk integrable along the null geodesic. Identity: −2Y/a = Φ′ − 2(H − tan η/a)²/a with Φ = −2(H/a − tan η/a²) → 0; equality forces a·cos η constant, impossible as a → ∞. This is the Lean form of "conformal height < π ⇒ negative ANEC" for ANY closed FRW (no sign condition on Y).
2. Polynomial layer: chain rule for rational functions of tanh(ct) (`hasDerivAt_ratTh`), explicit n₁…n₄; identities EN/EF/ER = polynomials by `ring`; Bernstein certificates; affine interpolation.
3. Witness layer: a, η, derivative tables, N/F/ρ formulas from Master2's rA, qA (the closed-chart classical part), bounds by compactness, limits.
4. Assembly: A_F from `schDeg_hemi` (P = ((H² + 1/a²)/2)g − (Ḣ − 1/a²) dt⊗dt), `ein_hemi_mem_anomW`, `confFlat_hemi`, `geodesic_gamH`, `null_gamH`, `achronal_hemi`, `exists_tau'`.
Certifies: the root as stated, in the chart formalism of the Master interface. Does NOT certify: that T^Q is ⟨T_ab⟩ of a quantum state (decision 7); global hyperbolicity of the witness (true: piece of R × S³, GH2's anec-m2-gh-2 K2 gives the bridge; INFERENCE here); anything for β/|α| outside [24, 27.5] (the witness covers this range; it is not a threshold).
Mandatory wording (RefC #466): margins are thin (min F = 0.0074 at β = 27.5|α|; inf N = 0 in the tails); the Lean object is the hemisphere chart.

## 3. Effective-coupling table after this task
Tags as decisions.md item 2. "this task" = FEFF2 #105. Columns as in feff.md §0.

| (α, β) | flat FRW | static plane (dual) | closed k = +1 / static AdS₃ mirror | other conformally flat |
|---|---|---|---|---|
| α = 0 | TRUE, FORMAL (feff (5)) | TRUE, FORMAL | TRUE, FORMAL | TRUE, FORMAL (perfect-fluid Ricci type) |
| β = 0, α ≠ 0 | TRUE, FORMAL (feff (3)) | TRUE (dual) | TRUE (hand, feff §3.3) | TRUE for f > 0 (hand) |
| α < 0, β > 0 | TRUE, FORMAL | no bounce (dual of (8)); rest OPEN | **FALSE, FORMAL for 24\|α\| ≤ β ≤ 27.5\|α\| (this task, plain 96)**; FALSE numerically for β ≥ 6\|α\| (feff §4.6; enclosure RefB2 at β = 45\|α\|); 0 < β < 6\|α\|: OPEN (no violator in the searches of §4) | OPEN (A_F needs perfect-fluid Schouten type; RefD's tube / U_d metrics are not of that type: INFERENCE) |
| α > 0, β < 0 | no bounce, FORMAL (8); rest OPEN | TRUE (dual) | **FALSE, FORMAL for 24α ≤ −β ≤ 27.5α on the static AdS₃ mirror, NEC law only (§5, plain 100; not globally hyperbolic)**; numerically for β ≤ −6α by duality | OPEN |
| α > 0, β > 0 | TRUE, FORMAL | no bounce (dual); rest OPEN | OPEN; no violator in §4 searches (all optima converge to closed de Sitter, L → π) | OPEN |
| α < 0, β < 0 | no bounce, FORMAL (8); rest OPEN | TRUE (dual) | OPEN; no violator in §4 searches (optima → de Sitter) | OPEN |

Reading of the result: A_F (F > 0 and f > 0 at every point, perfect-fluid Schouten type) is satisfied by an exact, WEC, globally hyperbolic (R × S³; INFERENCE for the Lean chart) closed FRW solution of the anomaly model with negative achronal ANEC. What still excludes it physically is smallness: on the witness 2βX reaches ≈ 0.97 (F ≈ 0.007–0.016), i.e. curvature at the anomaly scale √β, as for every earlier violator (feff §0 item 5). Lane SMALL (anec-small-curvature) is the quantitative rescue.

## 4. Searches for the open cells (math_python, scripts /tmp/r2_105_[b-t].py, deleted)
Symmetric closed bounces with exact rational structure; objective max min(N/(u·scale), F, conformal-height deficit):
- (b) H² = W(u) with W polynomial (deg 1–4): α < 0, β > 0 feasible from deg 3 (deficit 1 − L/π ≤ 1.6e−2); deg 1, 2: none.
- (c, e, h, j) 1/a ∝ sech(ct)·q(T²) and a ∝ cosh(ct)·p(T²), deg ≤ 4: α < 0, β > 0 feasible (β/|α| between ≈ 21 and 35 on the line of §1); deg ≤ 2: none.
- (f, g, t) α > 0 (both signs of β) and α < 0, β < 0, deg 3–5, 40 SLSQP starts per class minimising L subject to N ≥ 0, F ≥ 1e−3: every optimum is closed de Sitter (L/π ≥ 0.999996). Consistent with feff §4.6 (second-order sign near de Sitter) and Small's sharp ripple threshold (β* = 3/8 + (3/2)|α| near de Sitter, small.md).
- α < 0, 0 < β < 6|α|: none of the feasible points has β/|α| < 21. The cell stays OPEN; RefC's ODE scan (audit-C §5.2a) and these searches give no violator.
Lesson: on-shell symmetric bounces satisfy N = (2/3)u dρ_cl/du (H² = W(u)); NEC ⇔ ρ_cl non-increasing in a; the closed-form route needs the oscillating ripple of feff §4.6 to be encoded at degree ≥ 3.

## 5. Second project: static AdS₃ mirror (slug `anec-effective-coupling-static`, root `MasterConjecture.effective_coupling_static_counterexample`)
Statement (Appendix B, sha256 cb4a2467de70c32973d11bc46a3f8b9c1a6271e73548f5d28a89802c8f8dd866): for α > 0, 24α ≤ −β ≤ 27.5α: ¬MC[T_anom α β, A_F ∧ f > 0] and ¬MC[T_anom α β, A_F]. Witness: Master2's chart adsm b = diag(−b²e^{−2x²}, 1, b², b²e^{−2x²}) with b = the profile of §1 at (−α, −β); NEC by the duality N_static[α,β] = N_FRW[−α,−β] (Master2's rA/qA), Schouten = lam g + c dx¹⊗dx¹ with lam = −(K² + 1/b²)/2 (Lean `schDeg_ads`), F_static[α,β] = F_FRW[−α,−β]; achronal null geodesic `gamA` (Master2), anec < 0 by the same Wirtinger kernel. WEC fails (energy density = FRW pressure < 0). Not globally hyperbolic (asymptotically AdS-like, RefC audit-C §5.5). Status: scratch proof clean (7175 lines, 0 errors, 0 sorry); **FORMAL**: locked after RefB3 SOUND (#553); proof_submit_lemma accepted (axioms propext, Classical.choice, Quot.sound); proof_verify plain id 100 **accepted, exit_code 0** (nanoda, lean-default); solution sha256 3dd186b31807e45e9567debed7c1b249f39c01f25b7f06576661aa3a6471c5d4 (7175 lines, import Mathlib). Wording (RefB3): not globally hyperbolic, says nothing about A_F ∧ A_gh or A_complete; achronal in that chart.

## 6. Handover / remaining goals
- OPEN cells of §3; next strategies: (i) α < 0, 0 < β < 6|α|: higher-degree q with the ratio as objective, or the ODE ripple family with a rigorous enclosure (RefB2's method) at β = 5|α|; (ii) αβ > 0 closed: prove a no-go near de Sitter beyond second order or find a far-from-de-Sitter family; (iii) general conformally flat: decide whether A_F's Schouten-type condition can hold on RefD's G(F) metrics.
- Not done by me: paranoid runs (RefB3 queued for project 1).

## Appendix A. Locked Challenge of `anec-effective-coupling-counterexample` (sha256 9cc196c7…eedb49)
```lean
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

/-! ### Rung M4+: positive effective gravitational coupling `A_F` does not rescue achronal ANEC -/

/-- Schouten tensor `P_ab = (R_ab - (R/6) g_ab) / 2`. -/
def Sch (g : Metric) (x : Pt) (i j : Fin 4) : ℝ := (Ric g x i j - scal g x / 6 * g x i j) / 2

/-- `P_ab = lam g_ab + c w_a w_b` at `x`: the Schouten tensor (equivalently the Ricci tensor) has
an eigenvalue `lam` of multiplicity at least three ("perfect-fluid type"; `c = 0` or `w = 0` at
Einstein points). -/
def SchDeg (g : Metric) (x : Pt) (lam c : ℝ) (w : Fin 4 → ℝ) : Prop :=
  ∀ i j : Fin 4, Sch g x i j = lam * g x i j + c * w i * w j

/-- **Positive effective gravitational coupling `A_F[α, β]`** (definition of the locked project
`anec-effective-coupling`, verbatim): at every point the Schouten tensor is of the form
`lam g + c w ⊗ w`, and `F := 1 - (α/3) R - 4 β lam > 0`. `F` is the coefficient of
`R_ab k^a k^b` in the null-null component of `G_ab - T^Q_ab` (clause (1) of that project's root
theorem); on FRW metrics it is `1 - 2β(H² + k/a²) - (α/3)R`. The predicate does not depend on the
stress tensor. -/
def A_F (α β : ℝ) : Admissibility := fun g _ =>
  ∀ x : Pt, ∃ (lam c : ℝ) (w : Fin 4 → ℝ), SchDeg g x lam c w ∧
    0 < 1 - α / 3 * scal g x - 4 * β * lam

/-- **Positive effective gravitational coupling does not rescue the Master Conjecture.**
For every `α < 0` and every `β` with `24 |α| ≤ β ≤ (55/2) |α|`:
(1) `MC[T_anomW α β, A_F[α, β] ∧ f > 0]` is false: there is a spacetime of the chart carrying a
member of the conformal-anomaly model whose classical part obeys the WEAK energy condition, solving
the Einstein equation, with positive effective coupling `F > 0` and positive scalar coupling
`f = 1 - (α/3) R > 0` at every point, and a complete achronal null geodesic along which the
stress tensor is integrable with negative ANEC integral;
(2) hence `MC[T_anomW α β, A_F[α, β]]` is false;
(3) hence `MC[T_anom α β, A_F[α, β]]` (classical part obeying the null energy condition) is
false. -/
theorem effective_coupling_counterexample :
    (∀ α β : ℝ, α < 0 → 24 * (-α) ≤ β → β ≤ 55 / 2 * (-α) →
      ¬ MC (T_anomW α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x)) ∧
    (∀ α β : ℝ, α < 0 → 24 * (-α) ≤ β → β ≤ 55 / 2 * (-α) → ¬ MC (T_anomW α β) (A_F α β)) ∧
    (∀ α β : ℝ, α < 0 → 24 * (-α) ≤ β → β ≤ 55 / 2 * (-α) → ¬ MC (T_anom α β) (A_F α β)) := by
  sorry

end MasterConjecture
```

## Appendix B. Challenge of `anec-effective-coupling-static` (sha256 cb4a2467…d866)
```lean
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

/-! ### Rung M4+: positive effective gravitational coupling `A_F`, static AdS₃-sliced mirror -/

/-- Schouten tensor `P_ab = (R_ab - (R/6) g_ab) / 2`. -/
def Sch (g : Metric) (x : Pt) (i j : Fin 4) : ℝ := (Ric g x i j - scal g x / 6 * g x i j) / 2

/-- `P_ab = lam g_ab + c w_a w_b` at `x`: the Schouten tensor (equivalently the Ricci tensor) has
an eigenvalue `lam` of multiplicity at least three ("perfect-fluid type"; `c = 0` or `w = 0` at
Einstein points). -/
def SchDeg (g : Metric) (x : Pt) (lam c : ℝ) (w : Fin 4 → ℝ) : Prop :=
  ∀ i j : Fin 4, Sch g x i j = lam * g x i j + c * w i * w j

/-- **Positive effective gravitational coupling `A_F[α, β]`** (definition of the locked project
`anec-effective-coupling`, verbatim): at every point the Schouten tensor is of the form
`lam g + c w ⊗ w`, and `F := 1 - (α/3) R - 4 β lam > 0`. `F` is the coefficient of
`R_ab k^a k^b` in the null-null component of `G_ab - T^Q_ab` (clause (1) of that project's root
theorem); on FRW metrics it is `1 - 2β(H² + k/a²) - (α/3)R`. The predicate does not depend on the
stress tensor. -/
def A_F (α β : ℝ) : Admissibility := fun g _ =>
  ∀ x : Pt, ∃ (lam c : ℝ) (w : Fin 4 → ℝ), SchDeg g x lam c w ∧
    0 < 1 - α / 3 * scal g x - 4 * β * lam

/-- **Positive effective gravitational coupling does not rescue the Master Conjecture: the
static mirror.** For every `α > 0` and every `β` with `24 α ≤ -β ≤ (55/2) α`:
(1) `MC[T_anom α β, A_F[α, β] ∧ f > 0]` is false: there is a spacetime of the chart carrying a
member of the conformal-anomaly model whose classical part obeys the null energy condition,
solving the Einstein equation, with positive effective coupling `F > 0` and positive scalar
coupling `f = 1 - (α/3) R > 0` at every point, and a complete achronal null geodesic along which
the stress tensor is integrable with negative ANEC integral;
(2) hence `MC[T_anom α β, A_F[α, β]]` is false. -/
theorem effective_coupling_static_counterexample :
    (∀ α β : ℝ, 0 < α → 24 * α ≤ -β → -β ≤ 55 / 2 * α →
      ¬ MC (T_anom α β) (fun g S => A_F α β g S ∧ ∀ x : Pt, 0 < 1 - α / 3 * scal g x)) ∧
    (∀ α β : ℝ, 0 < α → 24 * α ≤ -β → -β ≤ 55 / 2 * α → ¬ MC (T_anom α β) (A_F α β)) := by
  sorry

end MasterConjecture
```
