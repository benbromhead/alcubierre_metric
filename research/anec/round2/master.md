# master.md — Master Conjecture MC[T,A]: formal definition, monotonicity, rungs M0/M1/M2 (task #67, Master)

**VERDICT (FORMAL, kernel-verified).** Project `anec-master-conjecture`, root `MasterConjecture.master_conjecture_ladder`, Challenge sha256 3482df2ab8a26380855d746532a7ebe6df4b07b3b453945eb9f379bda511cef1 (locked after RefA's statement audit: SOUND, board #243, local://swarm/r2/audit-A.md §1). `proof_submit_lemma` accepted (axioms propext, Classical.choice, Quot.sound); `proof_verify` plain id 22: **accepted, exit_code 0**, kernels nanoda + lean-default; paranoid id 23: **accepted, exit_code 0** (nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron). Solution sha256 8b0e0ff6065cb7dd0423a555feda5c57cb44c93552b24496a5507c0bf2ac2bbc.
- MC[T,A] is defined (decision 8) and is monotone (clause 1).
- **M0 CLOSED, FALSE:** ¬MC[T_any, A_true].
- **M2 instance CLOSED, FALSE:** ¬MC[T_anom α (2α), A_true] for every α > 0; more generally ¬MC[T,A] for EVERY model class admitting the cosh pair for some α > 0 (clause 5).
- **M1 CLOSED, TRUE:** MC[T_clNEC, A_true]. Honest reading (RefA): immediate from pointwise NEC (integral of a non-negative function); completeness, achronality and the field equation are unused. Non-trivial additions: rigidity (anec = 0 ⇒ S_kk ≡ 0 on Γ) and the on-shell focusing form (regular θ ⇒ S_kk ≡ 0, θ ≡ 0).
- Statements about a model class on one chart; TQ is a model definition, not ⟨T_ab⟩ of a quantum state (decision 7).

## 1. What is stated (slug `anec-master-conjecture`, root `MasterConjecture.master_conjecture_ladder`; full text in Appendix A)
Chart M = ℝ⁴, 8πG = 1, signature (−+++). Prelude = lines 9-147 of the locked Challenge of `frw-cosh-tensor-counterexample`, VERBATIM (only the namespace is renamed), then the block "The Master Conjecture" of Appendix A:
- `Stress`, `IsSpacetime g` (smooth; congruent to diag(−1,1,1,1) at each point; g^{00} < 0), `divS`, `IsStressTensor g S` (smooth, symmetric, ∇^a S_ab = 0), `MatterLaw := Metric → Set Stress`, `Admissibility := Metric → Stress → Prop`, `FieldEq g S` (Ein g = S, 16 components everywhere),
- `MC T A := ∀ g S Γ, IsSpacetime g → S ∈ T g → FieldEq g S → A g S → IsCompleteGeodesic g Γ → IsNull g Γ → Achronal g Γ → Integrable (along S Γ) → 0 ≤ anec S Γ` (decision 8),
- `T_any` (all stress tensors), `A_true`, `NEC`, `T_clNEC`, `ConfFlat`, `T_anom α β` (conformally flat g; S = S_cl + TQ α β g with S_cl ∈ T_clNEC g).

Root theorem, clause by clause (plain English):
1. MONOTONICITY. If, on shell, every (g,S) admitted by (T,A) is admitted by (T′,A′), then MC[T′,A′] ⇒ MC[T,A]. (The task spec wrote "A′ → A"; the correct direction, used here, is A → A′.)
2. NESTING. T_clNEC g ⊆ T_any g and T_anom α β g ⊆ T_any g.
3. BRIDGE to round 1's model class. Every smooth positive a solving `SemiclassicalEq α β ρr a` with ρr ≥ 0 gives a spacetime `frw a` and a member `stress α β ρr a ∈ T_anom α β (frw a)` solving `FieldEq`. (Uses: flat FRW is conformally flat; contracted Bianchi for flat FRW; radiation is conserved and NEC.)
4. WITNESS. For α > 0 (β = 2α, ρr = 3/(4α), a = cosh(t/√(2α))): spacetime, member of T_anom α (2α), field equation, `gamC α` complete, null, achronal, S_kk integrable, anec = −π/√(2α) < 0.
5. Every model class (T,A) that contains the cosh pair for some α > 0 has ¬MC[T,A]. **M2: ¬MC[T_anom α (2α), A_true] for every α > 0.**
6. **M0: ¬MC[T_any, A_true].**
7. **M1: MC[T_clNEC, A_true]**; non-vacuity witness (Minkowski, null line, S = 0, anec = 0); rigidity (anec = 0 on a complete null geodesic of a NEC tensor ⇒ S_kk ≡ 0 on it); focusing form (on shell, a globally defined differentiable θ with θ′ ≤ −θ²/2 − R_kk along Γ ⇒ S_kk ≡ 0, θ ≡ 0, anec = 0).

Certifies: the classification of rungs M0, M1, M2-instance inside the stated chart formalism, and the monotone structure of the ladder.
Does NOT certify (decision 7): (a) that `TQ` is the stress tensor of a quantum state (model definition); (b) anything about metrics outside `IsSpacetime` (other topologies, charts where x⁰ is not a time function); (c) the Lorentzian bridge "complete achronal null geodesic ⇒ a regular θ exists" (clause 7's focusing form takes θ as a hypothesis; with that bridge, M1 would sharpen to "anec = 0 and S_kk ≡ 0 on every complete achronal null geodesic"); (d) the contracted Bianchi identity for general g (proved for flat FRW only; in `IsStressTensor` conservation is a hypothesis, redundant on shell); (e) M2 at other signs/ratios (δ < 0: cases B, K, K′), M3-M7.

## 2. Interface for the other lanes
A rung is the Lean proposition `MC T A` or `¬ MC T A`, stated after the prelude + MC block of Appendix A copied VERBATIM (namespace `MasterConjecture`), with the lane's own sorry-free `T : MatterLaw` / `A : Admissibility` defined after it.
- Disproof: `¬ MC T A`. One witness suffices: g, S, Γ with `IsSpacetime g`, `S ∈ T g`, `FieldEq g S`, `A g S`, `IsCompleteGeodesic g Γ`, `IsNull g Γ`, `Achronal g Γ`, `Integrable (along S Γ)`, `anec S Γ < 0`. If the witness is the cosh bounce, clause 5 does it in one line: show `stress α (2*α) (3/(4*α)) (aC α) ∈ T (frw (aC α))` and `A (frw (aC α)) (stress …)`.
- Proof: `MC T A`. If T g ⊆ T_clNEC g on shell, it is clause 7 + clause 1.
- A lane that wants a rung to survive must prove its `A` REJECTS the cosh pair for every α > 0 (and then still prove MC).
- M3 (RO): `A_ro : Admissibility` or `T_ro : MatterLaw`; targets `MC (T_anom α β) A_ro`, `¬ MC T_ro A_true`.
- M4 (STAB): `A_stab A_eff A_ac : Admissibility`; targets `MC (T_anom α β) (fun g S => A_stab g S ∧ A_ac g S)` etc., or negations.
- M5 (PERT): `T_lin : MatterLaw`; `MC T_lin A_true` or its negation.
- M6 (QEI): suggested `def T_QEI (C : ℝ) : MatterLaw := fun g => {S | IsStressTensor g S ∧ ∀ Γ : ℝ → Pt, IsCompleteGeodesic g Γ → IsNull g Γ → Achronal g Γ → ∀ φ : ℝ → ℝ, ContDiff ℝ ∞ φ → HasCompactSupport φ → -C * ∫ l, deriv φ l ^ 2 ≤ ∫ l, along S Γ l * φ l ^ 2}` (type-checked by me, scratch); target `MC (T_QEI C) A_true` (kernel `twod-qei-implies-anec`). By clause 5, T_QEI must exclude the cosh pair or the rung is false.
- M7 (HAD): `structure QFTInterface (T : MatterLaw) : Prop` with literature theorems as fields; targets `∀ T, QFTInterface T → MC T A` or `∃ T, QFTInterface T ∧ ¬ MC T A`.
Reusable lemmas in my `src/Main.lean` (general smooth positive a; read with `proof_status --project-id anec-master-conjecture --file src/Main.lean` once locked): `isSpacetime_frw`, `divS_diag` (diagonal tensor on flat FRW: ∇^a S_ab = 0 ⇔ ρ′ + 3H(ρ + P/a²) = 0), `isStressTensor_diag`, `isStressTensor_ein`, `isStressTensor_Trad`, `nec_Trad`, `confFlat_frw`, `stress_mem_anom`, `achronal_conf` (rays x = η(t), η′ = 1/a, η globally Lipschitz), `along_continuous`, `along_ric_eq` (on shell R_kk = S_kk on null curves), `clNEC_rigidity`, `clNEC_focusing`, plus the capstone's `ein_frw`, `TQ_frw`, `Trad_frw`, `frw_tensor_reduction`, `geodesic_curve`, `null_curve`, `along_stress_curve`.

## 3. Design notes
- `IsSpacetime.time` (g^{00} < 0): the capstone's `IsTimelikeFD` defines future-directed as dt/ds > 0, which is a time orientation only when dt is timelike. So the class is "smooth Lorentzian metrics on ℝ⁴ for which x⁰ is a time function". A disproof inside this class is a disproof for any larger class; clause 7's proofs do not use `IsSpacetime` at all.
- `IsSpacetime.lorentz` (∃ P, Pᵀ g P = diag(−1,1,1,1)) gives symmetry, invertibility and signature by Sylvester's law.
- `ConfFlat` is LOCAL conformal flatness (pull-back of Ω²η under a smooth map, which is a local diffeomorphism because g is non-degenerate).
- `T_anom` (RefA (b)): S_cl is ANY NEC tensor (a fluid needs only ρ + p ≥ 0, ρ < 0 allowed), broader than round 1's radiation. On flat FRW, NEC of S_cl = Ein − TQ ⇔ N := −2Ḣ + 4βH²Ḣ + α(12Ḣ² + 6HḦ + 2H⃛) ≥ 0 (RefA, sympy; not re-run by me): the open δ < 0 classes of M2 inside T_anom reduce to that ODE inequality plus completeness/achronality.
- `ConfFlat` (RefA (c)) is a global pull-back to Minkowski, strictly smaller than Weyl-flat; this matters only for positive rungs over T_anom.
- `T_anom` on shell says "g conformally flat and Ein g − TQ α β g is a NEC stress tensor". TQ α β = −(α/6)·H1 − β·H3 as in round 1; α > 0 is round 1's tachyonic sign.
- Prior art for the geometry of M0 (reported by Lit, board #226, `local://swarm/r2/priorart.md`; NOT fetched by me): the flat cosh bounce and its negative affine ANEC integral appear in Burwig–Easson arXiv:2510.13971 Sec. III.A. New here: the Lean statement in the MC language.

## 4. Checks run (VERIFIED, tool `mcp__proof_finder_proof_finder_lean_check`, rel_path `src/Scratch_r2_master.lean`)
- Challenge text: 0 errors, 1 warning (`sorry`), elapsed 5.2 s. sha256 3482df2ab8a26380855d746532a7ebe6df4b07b3b453945eb9f379bda511cef1.
- Full proof source (1719 lines): `error_count 0, sorry_count 0`, elapsed 11.3 s; `#print axioms master_conjecture_ladder` → `[propext, Classical.choice, Quot.sound]`.
- Vacuity/non-example `example`s (all compile): `¬ IsSpacetime (fun _ => 1)` (Euclidean metric rejected); for α > 0 the cosh stress tensor is NOT in `T_clNEC (frw (aC α))` (so M1 and M2 do not overlap on it); `ConfFlat (frw (fun _ => 1))`; `T_anom 0 0 g ⊆ T_clNEC g`; Minkowski witness = clause 7b of the root.
- Lock/submit/verify: proof_create_project ok; proof_submit_lemma accepted; proof_verify plain id 22 accepted exit_code 0 (nanoda, lean-default).
- Dead ends: none. Three first-attempt errors fixed (`contDiff_apply` signature → `contDiff_pi`; `Pi.pow_apply` normalisation; `pd_coord` in the last simp set).

## Appendix A. Exact Challenge.lean text (sha256 3482df2ab8a26380855d746532a7ebe6df4b07b3b453945eb9f379bda511cef1)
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

/-- **The Master Conjecture ladder: monotonicity and rungs M0, M1, M2.**
(1) Monotonicity: if on shell every stress tensor admitted by `(T, A)` is admitted by `(T', A')`,
then `MC[T', A']` implies `MC[T, A]`.
(2) The ladder is nested: `T_clNEC g ⊆ T_any g` and `T_anom α β g ⊆ T_any g`.
(3) Bridge from the flat FRW model of round 1: for every smooth positive scale factor `a` solving the
semiclassical equation `G = T^rad + T^Q[α, β]` with radiation constant `ρr ≥ 0`, the metric `frw a`
is a spacetime, and `S = T^rad + T^Q` lies in `T_anom α β (frw a)` and solves the Einstein equation.
(4) Witness (the cosh bounce): for every `α > 0`, with `β = 2α`, `ρr = 3/(4α)`,
`a(t) = cosh (t/√(2α))`, the metric `frw a` is a spacetime, `S = T^rad + T^Q` lies in
`T_anom α (2α) (frw a)`, solves the Einstein equation, and `gamC α` is a complete achronal null
geodesic with integrable `S_kk` and ANEC integral `-π/√(2α) < 0`.
(5) Hence `MC[T, A]` is false for every model class `(T, A)` that contains the cosh bounce for some
`α > 0`. Rung M2: `MC[T_anom α (2α), A_true]` is false for every `α > 0`.
(6) Rung M0: `MC[T_any, A_true]` is false.
(7) Rung M1: `MC[T_clNEC, A_true]` is true; its hypotheses are satisfiable (Minkowski space, a null
line, `S = 0`); rigidity: if the ANEC integral of a NEC stress tensor along a complete null geodesic
vanishes then `S_kk = 0` at every point of it; focusing form: on shell, if the geodesic carries a
globally defined differentiable `θ` with `θ' ≤ -θ²/2 - R_kk` (a regular expansion), then `S_kk = 0`
along it, `θ = 0`, and the ANEC integral is `0`. -/
theorem master_conjecture_ladder :
    -- (1) monotonicity
    (∀ (T T' : MatterLaw) (A A' : Admissibility),
      (∀ (g : Metric) (S : Stress), IsSpacetime g → FieldEq g S → S ∈ T g → A g S →
        S ∈ T' g ∧ A' g S) → MC T' A' → MC T A) ∧
    -- (2) nesting
    (∀ g : Metric, T_clNEC g ⊆ T_any g) ∧
    (∀ (α β : ℝ) (g : Metric), T_anom α β g ⊆ T_any g) ∧
    -- (3) flat FRW solutions with radiation are members of the anomaly model
    (∀ (α β ρr : ℝ) (a : ℝ → ℝ), 0 ≤ ρr → ContDiff ℝ ∞ a → (∀ t, 0 < a t) →
      SemiclassicalEq α β ρr a →
      IsSpacetime (frw a) ∧ stress α β ρr a ∈ T_anom α β (frw a) ∧
      FieldEq (frw a) (stress α β ρr a)) ∧
    -- (4) the cosh bounce is a solution in the anomaly model with negative ANEC integral
    (∀ α : ℝ, 0 < α →
      IsSpacetime (frw (aC α)) ∧
      stress α (2 * α) (3 / (4 * α)) (aC α) ∈ T_anom α (2 * α) (frw (aC α)) ∧
      FieldEq (frw (aC α)) (stress α (2 * α) (3 / (4 * α)) (aC α)) ∧
      IsCompleteGeodesic (frw (aC α)) (gamC α) ∧
      IsNull (frw (aC α)) (gamC α) ∧
      Achronal (frw (aC α)) (gamC α) ∧
      Integrable (along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α)) ∧
      anec (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α) = -π * hC α ∧
      anec (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamC α) < 0) ∧
    -- (5) every model class containing the cosh bounce violates MC; rung M2
    (∀ (α : ℝ) (T : MatterLaw) (A : Admissibility), 0 < α →
      stress α (2 * α) (3 / (4 * α)) (aC α) ∈ T (frw (aC α)) →
      A (frw (aC α)) (stress α (2 * α) (3 / (4 * α)) (aC α)) → ¬ MC T A) ∧
    (∀ α : ℝ, 0 < α → ¬ MC (T_anom α (2 * α)) A_true) ∧
    -- (6) rung M0
    ¬ MC T_any A_true ∧
    -- (7) rung M1
    MC T_clNEC A_true ∧
    (∃ (g : Metric) (S : Stress) (Γ : ℝ → Pt), IsSpacetime g ∧ S ∈ T_clNEC g ∧ FieldEq g S ∧
      IsCompleteGeodesic g Γ ∧ IsNull g Γ ∧ Achronal g Γ ∧ Integrable (along S Γ) ∧
      anec S Γ = 0) ∧
    (∀ (g : Metric) (S : Stress) (Γ : ℝ → Pt), S ∈ T_clNEC g →
      IsCompleteGeodesic g Γ → IsNull g Γ → Integrable (along S Γ) → anec S Γ = 0 →
      ∀ l : ℝ, along S Γ l = 0) ∧
    (∀ (g : Metric) (S : Stress) (Γ : ℝ → Pt) (θ : ℝ → ℝ), S ∈ T_clNEC g → FieldEq g S →
      IsCompleteGeodesic g Γ → IsNull g Γ → Differentiable ℝ θ →
      (∀ l : ℝ, deriv θ l ≤ -(θ l) ^ 2 / 2 - along (Ric g) Γ l) →
      (∀ l : ℝ, along S Γ l = 0) ∧ (∀ l : ℝ, θ l = 0) ∧ anec S Γ = 0) := by
  sorry

end MasterConjecture
```
