# stability.md — task #68 (STAB, rung M4): linear stability and fluctuations of the round-1 counterexample backgrounds

## 0. Verdict
**FINAL STATE (task #92, Stab2; details §9, final table §9.6).** MC[T_anom, A_stab] is **false under every tensor-sector reading of "linearly stable" in the local model, FORMAL**: bounded modes (W; closed bounces on {β > α, β + 5α > 0}; all wave numbers) and even "no tensor mode ever grows, uniformly in the initial time" (witness U: a = e^{ht/2}cosh(ht)^{3/5}, α = 6/h², β = 38/h²). Kernels `anom-stability-witness`, `anom-tensor-modes`, `anom-stability-uniform`: RefB SOUND, proof_verify plain and paranoid accepted, exit 0. With the full non-local response the criterion rejects Minkowski for every renormalisation scale (FORMAL) and admits cosh, W, U for small m at the numerical level; the uniform non-local reading and m ≥ 0.8 h stay OPEN (§9.5). The only rescuing reading found is F > 0 everywhere, and only on flat FRW with β ≥ 0 (lane Feff; on closed FRW Feff reports numerical violators with F > 0 throughout for α < 0, β ≥ 6|α|, board #389, not yet independently rerun). The text below this line is task #68/#88's, with RefB's three corrections (#314) applied.
Tags: THEOREM (source fetched this session) · VERIFIED (math_python, §5) · FORMAL (Lean, §4) · INFERENCE · OPEN. Units: 8πG = 1, T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H; δ = α/β; H_0² = 1/β; "local model" = T^Q continued off conformal flatness by Starobinsky's B-tensor ⁽³⁾H + 2C_acbd R^cd, non-local Weyl term dropped.
1. **Linearised equations.** Tensor modes on flat FRW: (a³ F ġ)˙/a³ + (k²/a²) Q g = [non-local Weyl term], F := 1 − 2βH² − (α/3)R, Q := F − 4βḢ. The left side is Starobinsky 1981 eq. (7) (THEOREM) and was re-derived from G_ab − T^Q_ab (VERIFIED [1]; RefB re-derived it independently, board #284). With ⁽³⁾H alone (no 2CR term) the equation is different (VERIFIED [1]). The same F governs the Bianchi-V shear on k = −1 with X = H² + k/a² (VERIFIED, run 2 of §5). The right side has coefficient ξ/(480π²a²), ξ = N_S + 6N_F + 12N_V, i.e. 6γ with γ/β = ξ/(N_S+11N_F+62N_V) ∈ [6/31, 1]: same order as the local terms on every background below, fourth order, logarithmically non-local (THEOREM Starobinsky eqs. (4), (6), (7)).
2. **Per background, local model.**

| background | homogeneous isotropic modes | tensor / shear, local model | verdict (local model) |
|---|---|---|---|
| **cosh**, k=0, δ=1/2 | linearised trace eq. x‴+7T x″+(8T²+6)x′+(10T−2T³)x=0 (T = tanh ht, units h=1); rates −1,−2,−4 at the expanding end, +1,+2,+4 at the contracting end (VERIFIED [7]); every solution is bounded on ℝ and → 0 at both ends (VERIFIED [5]); transfer matrix Φ(0,−t₀) ~ e^{4t₀} unbounded (VERIFIED [5]) | F = −3tanh²(ht) ≤ 0, double zero at the bounce; Q = −3 − sech² < 0. Every solution with non-zero shear has \|ġ\| = \|c\|/(3 cosh³ tanh²) → ∞ at the bounce (**FORMAL**, clauses 1–2′) | **unstable**: k=0 shear mode, finite-time blow-up ∝ 1/(3h²t²) at t=0. Homogeneous sector: bounded in the Anderson–Molina-París–Mottola sense, not uniformly in the initial time (this is Cesar e Silva–Shapiro 2012.10554 §5: "unstable if we define the initial conditions sufficiently far backward in the contraction regime") |
| **B**, k=+1, δ=−1/5 | de Sitter ends are saddles: (s+4)(δs²+3δs+1)=0 gives s = (−3+√29)/2 = +1.1926 H_0 (VERIFIED [7]); B is the tuned separatrix | F(0)=+0.076, F→−0.2 at the ends, sign change at t = ±0.367 (VERIFIED [6]); at a zero of F the shear c/(a³F) diverges (same argument as clause 2, not in Lean for B) | **unstable**: homogeneous scalar mode, rate 1.193 H_0; also shear blow-up at t = ±0.367/H_0 |
| **K**, k=−1, δ<−1 (cone state) | Milne ends, scalaron ripple (verify-famK.md) | F changes sign: δ=−2: t = 0.368, 2.378; δ=−30: t = 5.368; F→1 at the ends (VERIFIED [6]); round 1 found F<0 somewhere on all 103 complete runs | **unstable**: shear blow-up at the zeros of F (numerical background) |
| **K′**, k=−1, ℝ×H³ ground state | passes (verify-famKp.md:13) | F ≥ 0.82 > 0 on the runs tested (VERIFIED [6]): shear c/(a³F) bounded and decaying; k≠0 modes not derived for k=−1 | no instability found at this level; **but K′ ∉ T_anom** (its state term is negative radiation, not NEC; VerLit #278), so it does not enter MC[T_anom, ·] |

3. **With the non-local term (full linear response of the conformal fields).**
   - Flat space is tensor-unstable for every value of the renormalisation scale ρ: roots of HHR eq. (4.4) at real or complex k² (VERIFIED, §5 run 3, reproduced by RefB #314; THEOREM FW §IV "for all values of the free parameters"; **FORMAL** since #92: `anom-tensor-modes` clause 4, §9. HHR §4.1 themselves state tachyon + ghost only for ρ < 2R/e and choose ρ > 2R/e; the complex-pole growth for ρ > 2R/e is our computation); growth rates Im ω·R ∈ [0.04, 12.1] for ρ/R ∈ [0.1, 10³] (at ρ/R = 0.1 there is a second real root x = 146.15, rate 12.09, missed by the first root search; RefB #314). AMM gr-qc/0209075 §I, §III (THEOREM, quoted §2) therefore restrict their criterion to scales ≫ ℓ_Pl. INFERENCE: the flat ends of K and K′ inherit this instability (curvature → 0 there); not computed on the backgrounds.
   - de Sitter ends (cosh, B): zeros of HHR's tensor inverse propagator F(p,α_H,β_H), eq. (3.82), α_H = δ/2, β_H the Weyl² counterterm (THEOREM, for the N=4 content a=c). A zero with Re p > 0 grows like e^{pH_0t}. VERIFIED (run 3): cosh ends have a real tachyon for β_H < 0.193 (p = 0.47, 0.15 at β_H = −0.3, 0), none found for β_H ≥ 0.2; B ends for β_H = −0.3 (p = 0.18), none for β_H ≥ 0. HHR's own check values (p ≈ −1.48, −0.054 at α=β=0) are reproduced.
   - **The cosh bounce region with the non-local term: OPEN.** F has a double zero exactly where the dropped fourth-order term is the leading one (RefB #284). Clause 2 is a statement about the local truncation only. Dead end recorded: the frozen-coefficient dispersion relation 6γ s² ln(m/s) = F has a growing root for every F<0, but its rate is O(H_0), so the approximation is uncontrolled.
4. **Fluctuations at large N.** THEOREM (Hu–Verdaguer 0802.0658 §3.3): the stochastic two-point function of metric perturbations is 1/N times the noise kernel of one field propagated with the linear-response kernel; "a solution of semiclassical gravity is valid when it is stable with respect to quantum metric perturbations", equivalent to the large-N criterion. So fluctuations are O(1/√N) on a background exactly as long as the linearised dynamics is bounded; item 2–3 decide it. INFERENCE: on cosh in the local model the 1/N-suppressed shear fluctuation is amplified without bound at the bounce; nobody computed the noise kernel on these backgrounds.
5. **Positive sector theorems (new, FORMAL, flat FRW k=0 only).** With N := ρ_cl + p_cl of S_cl = Ein − T^Q (VERIFIED [2]) and G := 1 − 2βH² − 6αḢ:
   - α>0, β>0: N ≥ 0, G > 0 everywhere, null complete ⇒ Minkowski (clause 3). cosh has G = tanh² − 2 < 0 (clause 1).
   - α<0: N ≥ 0 and H, Ḣ, Ḧ → 0 at both ends ⇒ Minkowski (clause 4; Lyapunov function Ψ = −2H + (4β/3)H³ + 2αḦ + 6αHḢ, Ψ̇ = N − 6αḢ², VERIFIED [3]). False for α>0: RefB's a = (1+t²)^{3/4}, α=1 (N>0 re-checked, run 4; it has F(0) = −2, G(0) = −8).
6. **Every known k=0 member of T_anom that violates ANEC has F ≤ 0 somewhere**: cosh (FORMAL); A, A′ (F = −1−4δ at the de Sitter end); RefA's family a = cosh(mt)^{h/m}: F(0) = −B0/2 − 2αm(m−2h), F(∞) = −B1/2 − 2α(2h−m)(h+2m), so B0, B1 ≥ 0 force F ≤ 0 at t=0 or at the ends for either sign of α (VERIFIED, run 4); RefB's example. Whether "F > 0 everywhere ⇒ ANEC" holds on flat FRW is OPEN (clause 3 proves it with G in place of F).

**MC[T_anom, A_stab]:** depends on the reading; each reading stated precisely.
- A_stab := every homogeneous-isotropic linearised mode bounded (AMM wording, FRW sector): cosh is admitted (VERIFIED [5], not Lean), so **false** by Master clause 5.
- ~~A_stab := no finite-time blow-up of linearised perturbations in the local model (equivalently F > 0 on FRW): OPEN~~ SUPERSEDED (RefB #314): "no blow-up" is not equivalent to F > 0; see the final table in §9 (rows R2, R2′): **false** (FORMAL, witnesses W, U, closed bounce); the reading "F > 0 everywhere" is lane Feff's.
- A_stab := stable under the full non-local linear response at all scales: Minkowski itself fails (item 3), so the criterion admits no asymptotically flat solution; MC is then vacuous on that class. Restricted to scales ≫ √N·L_p (AMM) it becomes A_eff.
**MC[T_anom, A_eff]:** **true on the flat FRW sector for α>0, β>0 (FORMAL, clause 3: A_eff ⇒ 2βH² + 6αḢ < 1)**; true on flat FRW for α<0 under A_ac (FORMAL, clause 4); for α<0 without A_ac only a hand argument (Ψ monotone and bounded ⇒ Ḣ ∈ L², INFERENCE). Outside FRW (general conformally flat g): OPEN. Read by the letter with β only (sup|R|·β ≪ 1), K at |δ| ≫ 1 is admitted and MC is false at the numerical level (verify-famK.md:15); read with max(|α|, β) K is out.
What remains: (i) the full non-local tensor equation through the cosh bounce; (ii) "F > 0 ⇒ ANEC" on FRW and anything beyond FRW; (iii) Lean versions of the B/K sign changes (backgrounds are numerical); (iv) an independent verifier pass on §5.

## 1. Readings of "linearly stable" used above
S1 (AMM): no solution of the linearised equation with regular data at a finite time has an unbounded gauge-invariant quantity. S2 (uniform): sup over t₀ ≤ t of the transfer matrix is finite. cosh's homogeneous sector passes S1 and fails S2; its shear mode fails both in the local model (ġ is gauge invariant for k=0).

## 2. Sources fetched this session
- Starobinsky, JETP Lett. 34, 438 (1981), jetpletters.ru/ps/1520/article_23236.pdf (scanned; pages read as images): eq. (2) anomaly with k₁,k₂,k₃; eq. (6) 8πG⟨T⟩ = M⁻²A + H⁻²B + (Gξ/120πa⁴)C with B ∋ 2C_il^km R^l_m; eq. (7) tensor equation; "the nonsingular isotropic model … can exist only when M < 2H. Otherwise, it becomes strongly anisotropic before reaching the Friedmann stage at the moment when 1 − R/3M² + (R − 2R⁰₀)/3H² = 0" (= F = 0; M<2H ⇔ δ<−1/4 ⇔ F_dS > 0).
- HHR hep-th/0010232: eqs. (3.77), (3.82), (4.1)–(4.6), §4.3 ("there are generally two poles … a tachyon and a ghost"; complex pair for ρ > 2R/e), §5.2.
- Anderson–Molina-París–Mottola gr-qc/0209075 §III: "the linear response equations should have no solutions with finite non-singular initial data for which any linearized gauge invariant scalar quantity grows without bound"; §I: instabilities "which involve strictly Planck scale variations … preclude the validity of the semi-classical large N approximation at Planck time or distance scales".
- Hu–Verdaguer 0802.0658 §3.3 (quoted in item 4). Cesar e Silva–Shapiro 2012.10554 §5 (quoted in the table; "the stable bounce due to the anomaly-induced semiclassical corrections is impossible").
- Fetched, not used beyond the abstract: Fabris–Pelinson–Shapiro hep-th/0009197 (tensor equation (37) in the local auxiliary-field form), Campos–Verdaguer gr-qc/9307027, AMM gr-qc/0204083. Not found: "0904.2390" in the task spec is an unrelated hep-ph paper. Horowitz–Wald 1978/1980 not fetched (known through HHR, FW).

## 3. Lean kernel `anom-stability` (FORMAL)
Ledger: proof_create_project (challenge sha 5ca466ce…), proof_submit_lemma accepted (axioms propext, Classical.choice, Quot.sound), proof_verify plain id 33 **accepted, exit_code 0** (nanoda, lean-default); paranoid id 36 **accepted, exit_code 0** (nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron). Auditor RefB: SOUND (board #284), with reading notes (a) clause 2 is the local truncation, (b) clauses 3–4 are flat-FRW statements.
Certifies: (1) on cosh, ȧ = Ha, F = −3tanh², G = tanh²−2, N = 1/(α cosh⁴); (2) shear blow-up at the bounce; (2′) no regular shear through the bounce; (3), (4) the sector theorems of item 5. Does NOT certify: that `ShearEq` is the linearised field equation (sympy [1] + RefB), the non-local term, T^Q as a quantum stress tensor, anything outside flat FRW, backgrounds B, K, K′.

## 4. Lean source (`src/Main.lean`; the locked `Challenge.lean` is the same text up to `theorem anom_stability … := by sorry`)
```lean
import Mathlib

open Set Filter Topology MeasureTheory

namespace AnomStability

/-! Spatially flat FRW metric `g = diag(-1, a², a², a²)`, units `8πG = 1`, `H = ȧ/a` the Hubble
function, quantum stress tensor `T^Q = -(α/6)·⁽¹⁾H - β·⁽³⁾H` as in round 1. All objects below are
explicit functions of `H` (model definitions, not quantum field theory). -/

/-- Coefficient of `g̈` in the linearised tensor-mode equation of the local model (Starobinsky 1981,
eq. (7), left-hand side): `1 - 2βH² - (α/3)R`, `R = 6(Ḣ + 2H²)`. -/
noncomputable def Feff (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * H t ^ 2 - 2 * α * (deriv H t + 2 * H t ^ 2)

/-- `ρ + p` of the classical source `S_cl := Ein - T^Q` on flat FRW; `S_cl` obeys the null energy
condition iff `0 ≤ Ncl`. -/
noncomputable def Ncl (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * deriv H t * (1 - 2 * β * H t ^ 2)
    + α * (12 * deriv H t ^ 2 + 6 * H t * deriv (deriv H) t + 2 * deriv (deriv (deriv H)) t)

/-- Smallness functional: `0 < Geff` iff `2βH² + 6αḢ < 1`. -/
noncomputable def Geff (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * H t ^ 2 - 6 * α * deriv H t

/-- The round-1 cosh bounce: `a = cosh(ht)`, `H = h·tanh(ht)`, `h = 1/√(2α)`, `β = 2α`. -/
noncomputable def hC (α : ℝ) : ℝ := 1 / Real.sqrt (2 * α)
noncomputable def aC (α : ℝ) (t : ℝ) : ℝ := Real.cosh (hC α * t)
noncomputable def HC (α : ℝ) (t : ℝ) : ℝ := hC α * Real.tanh (hC α * t)

/-- Null completeness of flat FRW: the affine parameter `λ = ∫ a dt` diverges at both ends. -/
def NullComplete (a : ℝ → ℝ) : Prop := ¬ IntegrableOn a (Ioi 0) ∧ ¬ IntegrableOn a (Iio 0)

/-- Homogeneous shear (Bianchi-I, `k = 0` tensor) mode `g_ij = a² diag(e^{2g}, e^{-2g}, 1)` to
first order in `g`, local model: `d/dt (a³ · Feff · ġ) = 0` on the set `I`. -/
def ShearEq (α β : ℝ) (a H g : ℝ → ℝ) (I : Set ℝ) : Prop :=
  ∀ t ∈ I, HasDerivAt (fun s => a s ^ 3 * Feff α β H s * deriv g s) 0 t


theorem hasDerivAt_tanh_mul (h t : ℝ) :
    HasDerivAt (fun s => Real.tanh (h * s)) (h * (1 - Real.tanh (h * t) ^ 2)) t := by
  have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
  have h1 : HasDerivAt (fun s => h * s) h t := by simpa using (hasDerivAt_id t).const_mul h
  have hs : HasDerivAt (fun s => Real.sinh (h * s)) (Real.cosh (h * t) * h) t :=
    (Real.hasDerivAt_sinh _).comp t h1
  have hcs : HasDerivAt (fun s => Real.cosh (h * s)) (Real.sinh (h * t) * h) t :=
    (Real.hasDerivAt_cosh _).comp t h1
  have hq := hs.div hcs hc
  have e : (fun s => Real.tanh (h * s)) = fun s => Real.sinh (h * s) / Real.cosh (h * s) := by
    funext s; exact Real.tanh_eq_sinh_div_cosh _
  rw [e]
  convert hq using 1
  rw [Real.tanh_eq_sinh_div_cosh]
  field_simp
  try ring

theorem hC_sq {α : ℝ} (hα : 0 < α) : α * hC α ^ 2 = 1 / 2 := by
  unfold hC
  have h2 : (0 : ℝ) ≤ 2 * α := by positivity
  rw [div_pow, Real.sq_sqrt h2]
  field_simp

theorem deriv_HC (α : ℝ) :
    deriv (HC α) = fun t => hC α ^ 2 * (1 - Real.tanh (hC α * t) ^ 2) := by
  funext t
  have := (hasDerivAt_tanh_mul (hC α) t).const_mul (hC α)
  have h2 : HasDerivAt (HC α) (hC α ^ 2 * (1 - Real.tanh (hC α * t) ^ 2)) t := by
    have e : HC α = fun y => hC α * Real.tanh (hC α * y) := rfl
    rw [e]
    convert this using 1; ring
  exact h2.deriv

theorem deriv2_HC (α : ℝ) :
    deriv (deriv (HC α)) = fun t =>
      -2 * hC α ^ 3 * Real.tanh (hC α * t) * (1 - Real.tanh (hC α * t) ^ 2) := by
  rw [deriv_HC]
  funext t
  have hT := hasDerivAt_tanh_mul (hC α) t
  have := (((hT.pow 2).const_sub 1).const_mul (hC α ^ 2))
  have h2 : HasDerivAt (fun t => hC α ^ 2 * (1 - Real.tanh (hC α * t) ^ 2))
      (-2 * hC α ^ 3 * Real.tanh (hC α * t) * (1 - Real.tanh (hC α * t) ^ 2)) t := by
    convert this using 1; ring
  exact h2.deriv

theorem deriv3_HC (α : ℝ) :
    deriv (deriv (deriv (HC α))) = fun t =>
      -2 * hC α ^ 4 * (1 - Real.tanh (hC α * t) ^ 2) * (1 - 3 * Real.tanh (hC α * t) ^ 2) := by
  rw [deriv2_HC]
  funext t
  have hT := hasDerivAt_tanh_mul (hC α) t
  have := ((hT.mul ((hT.pow 2).const_sub 1)).const_mul (-2 * hC α ^ 3))
  have h2 : HasDerivAt (fun t => -2 * hC α ^ 3 * Real.tanh (hC α * t) * (1 - Real.tanh (hC α * t) ^ 2))
      (-2 * hC α ^ 4 * (1 - Real.tanh (hC α * t) ^ 2) * (1 - 3 * Real.tanh (hC α * t) ^ 2)) t := by
    convert this using 1
    · funext s; simp only [Pi.mul_apply, Pi.pow_apply]; ring
    · simp only [Pi.pow_apply]; ring
  exact h2.deriv

theorem one_sub_tanh_sq (x : ℝ) : 1 - Real.tanh x ^ 2 = 1 / Real.cosh x ^ 2 := by
  have hc : Real.cosh x ≠ 0 := (Real.cosh_pos _).ne'
  rw [Real.tanh_eq_sinh_div_cosh]
  field_simp
  have := Real.cosh_sq x
  linarith

theorem Feff_cosh {α : ℝ} (hα : 0 < α) (t : ℝ) :
    Feff α (2 * α) (HC α) t = -3 * Real.tanh (hC α * t) ^ 2 := by
  have hh := hC_sq hα
  unfold Feff
  rw [deriv_HC]
  simp only [HC]
  linear_combination (-2 - 6 * Real.tanh (hC α * t) ^ 2) * hh

theorem tanh_ne_zero {x : ℝ} (hx : x ≠ 0) : Real.tanh x ≠ 0 := by
  rw [Real.tanh_eq_sinh_div_cosh]
  exact div_ne_zero (fun h => hx (Real.sinh_eq_zero.1 h)) (Real.cosh_pos _).ne'

theorem hC_pos {α : ℝ} (hα : 0 < α) : 0 < hC α := by
  unfold hC; positivity

theorem clause1 (α : ℝ) (hα : 0 < α) (t : ℝ) :
    HasDerivAt (aC α) (HC α t * aC α t) t ∧ 0 < aC α t ∧
      Feff α (2 * α) (HC α) t = -3 * Real.tanh (hC α * t) ^ 2 ∧
      Geff α (2 * α) (HC α) t = Real.tanh (hC α * t) ^ 2 - 2 ∧
      Ncl α (2 * α) (HC α) t = 1 / (α * Real.cosh (hC α * t) ^ 4) := by
  have hh := hC_sq hα
  have hc : Real.cosh (hC α * t) ≠ 0 := (Real.cosh_pos _).ne'
  refine ⟨?_, Real.cosh_pos _, Feff_cosh hα t, ?_, ?_⟩
  · have h1 : HasDerivAt (fun s => hC α * s) (hC α) t := by
      simpa using (hasDerivAt_id t).const_mul (hC α)
    have hcs : HasDerivAt (fun s => Real.cosh (hC α * s)) (Real.sinh (hC α * t) * hC α) t :=
      (Real.hasDerivAt_cosh _).comp t h1
    have e : HC α t * aC α t = Real.sinh (hC α * t) * hC α := by
      simp only [HC, aC]
      rw [Real.tanh_eq_sinh_div_cosh]
      field_simp
    rw [e]
    exact hcs
  · unfold Geff
    rw [deriv_HC]
    simp only [HC]
    linear_combination (-6 + 2 * Real.tanh (hC α * t) ^ 2) * hh
  · unfold Ncl
    rw [deriv3_HC, deriv2_HC, deriv_HC]
    simp only [HC]
    have hT := one_sub_tanh_sq (hC α * t)
    have e1 : (1 : ℝ) / (α * Real.cosh (hC α * t) ^ 4)
        = 2 * hC α ^ 2 * (1 - Real.tanh (hC α * t) ^ 2) ^ 2 := by
      rw [hT]
      have h2 : hC α ^ 2 = 1 / (2 * α) := by
        field_simp; linarith
      rw [h2]
      field_simp
    rw [e1]
    linear_combination (hC α ^ 2 * (1 - Real.tanh (hC α * t) ^ 2) * (8 - 4 * Real.tanh (hC α * t) ^ 2)) * hh

theorem aF_ne {α : ℝ} (hα : 0 < α) {t : ℝ} (ht : t ≠ 0) :
    aC α t ^ 3 * Feff α (2 * α) (HC α) t ≠ 0 := by
  rw [Feff_cosh hα]
  have h1 : hC α * t ≠ 0 := mul_ne_zero (hC_pos hα).ne' ht
  have h2 := tanh_ne_zero h1
  have h3 : 0 < aC α t := Real.cosh_pos _
  have : aC α t ^ 3 * (-3 * Real.tanh (hC α * t) ^ 2) = -(3 * (aC α t ^ 3 * Real.tanh (hC α * t) ^ 2)) := by ring
  rw [this]
  exact neg_ne_zero.2 (by positivity)

theorem clause2 (α : ℝ) (hα : 0 < α) (g : ℝ → ℝ)
    (hS : ShearEq α (2 * α) (aC α) (HC α) g (Iio 0))
    (hne : ∃ t1 : ℝ, t1 < 0 ∧ deriv g t1 ≠ 0) :
    Tendsto (fun t => |deriv g t|) (𝓝[<] 0) atTop := by
  obtain ⟨t1, ht1, hg1⟩ := hne
  set φ : ℝ → ℝ := fun s => aC α s ^ 3 * Feff α (2 * α) (HC α) s * deriv g s with hφ
  have hconst : ∀ t, t < 0 → φ t = φ t1 := by
    intro t ht
    exact isOpen_Iio.is_const_of_deriv_eq_zero (convex_Iio (0:ℝ)).isPreconnected
      (fun x hx => (hS x hx).differentiableAt.differentiableWithinAt)
      (fun x hx => (hS x hx).deriv) ht ht1
  have hc : φ t1 ≠ 0 := mul_ne_zero (aF_ne hα ht1.ne) hg1
  set D : ℝ → ℝ := fun t => 3 * (Real.cosh (hC α * t) ^ 3 * Real.tanh (hC α * t) ^ 2) with hD
  have hDcont : Continuous D := by
    have e : D = fun t => 3 * (Real.cosh (hC α * t) ^ 3 * (Real.sinh (hC α * t) / Real.cosh (hC α * t)) ^ 2) := by
      funext t; simp only [hD, Real.tanh_eq_sinh_div_cosh]
    rw [e]
    have hcc : Continuous fun t : ℝ => Real.cosh (hC α * t) := Real.continuous_cosh.comp (continuous_const.mul continuous_id)
    have hsc : Continuous fun t : ℝ => Real.sinh (hC α * t) := Real.continuous_sinh.comp (continuous_const.mul continuous_id)
    exact continuous_const.mul ((hcc.pow 3).mul ((hsc.div hcc (fun t => (Real.cosh_pos _).ne')).pow 2))
  have hD0 : D 0 = 0 := by simp [hD]
  have hDpos : ∀ t, t ≠ 0 → 0 < D t := by
    intro t ht
    have h1 : hC α * t ≠ 0 := mul_ne_zero (hC_pos hα).ne' ht
    have h2 := tanh_ne_zero h1
    have h3 : 0 < Real.cosh (hC α * t) := Real.cosh_pos _
    simp only [hD]; positivity
  have hDt : Tendsto D (𝓝[<] 0) (𝓝[>] 0) := by
    rw [tendsto_nhdsWithin_iff]
    refine ⟨?_, ?_⟩
    · have := hDcont.tendsto 0
      rw [hD0] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with t ht
      exact hDpos t (ne_of_lt ht)
  have hinv : Tendsto (fun t => |φ t1| * (D t)⁻¹) (𝓝[<] 0) atTop :=
    (tendsto_inv_nhdsGT_zero.comp hDt).const_mul_atTop (abs_pos.2 hc)
  refine hinv.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with t ht
  have ht' : t < 0 := ht
  have h1 := hconst t ht'
  have hDt' := hDpos t ht'.ne
  have hF := Feff_cosh hα t
  have e : φ t = -(D t) * deriv g t := by
    simp only [hφ, hD, hF, aC]; ring
  have e2 : deriv g t = -(φ t1) / D t := by
    field_simp
    rw [← h1, e]; ring
  rw [e2, abs_div, abs_neg, abs_of_pos hDt', div_eq_mul_inv]

theorem clause2' (α : ℝ) (hα : 0 < α) (g : ℝ → ℝ)
    (hS : ShearEq α (2 * α) (aC α) (HC α) g univ) (t : ℝ) (ht : t ≠ 0) : deriv g t = 0 := by
  set φ : ℝ → ℝ := fun s => aC α s ^ 3 * Feff α (2 * α) (HC α) s * deriv g s with hφ
  have hconst : φ t = φ 0 :=
    is_const_of_deriv_eq_zero (fun x => (hS x (mem_univ x)).differentiableAt)
      (fun x => (hS x (mem_univ x)).deriv) t 0
  have h0 : φ 0 = 0 := by
    simp only [hφ, Feff_cosh hα]; simp
  rw [h0] at hconst
  rcases mul_eq_zero.1 hconst with h | h
  · exact absurd h (aF_ne hα ht)
  · exact h

theorem clause4 (α β : ℝ) (H : ℝ → ℝ) (hα : α < 0) (hH : ContDiff ℝ 3 H)
    (hN : ∀ t, 0 ≤ Ncl α β H t)
    (h0p : Tendsto H atTop (𝓝 0)) (h0m : Tendsto H atBot (𝓝 0))
    (h1p : Tendsto (deriv H) atTop (𝓝 0)) (h1m : Tendsto (deriv H) atBot (𝓝 0))
    (h2p : Tendsto (deriv (deriv H)) atTop (𝓝 0)) (h2m : Tendsto (deriv (deriv H)) atBot (𝓝 0)) :
    ∀ t, H t = 0 := by
  have hd1 : ContDiff ℝ 2 (deriv H) := hH.iterate_deriv' 2 1
  have hd2 : ContDiff ℝ 1 (deriv (deriv H)) := hd1.iterate_deriv' 1 1
  have dH : ∀ t, HasDerivAt H (deriv H t) t := fun t =>
    (hH.differentiable (by norm_num) t).hasDerivAt
  have dH1 : ∀ t, HasDerivAt (deriv H) (deriv (deriv H) t) t := fun t =>
    (hd1.differentiable (by norm_num) t).hasDerivAt
  have dH2 : ∀ t, HasDerivAt (deriv (deriv H)) (deriv (deriv (deriv H)) t) t := fun t =>
    (hd2.differentiable (by norm_num) t).hasDerivAt
  set Ψ : ℝ → ℝ := fun t => -2 * H t + 4 / 3 * β * H t ^ 3 + 2 * α * deriv (deriv H) t
    + 6 * α * (H t * deriv H t) with hΨ
  have dΨ : ∀ t, HasDerivAt Ψ (Ncl α β H t - 6 * α * deriv H t ^ 2) t := by
    intro t
    have := ((((dH t).const_mul (-2)).add (((dH t).pow 3).const_mul (4 / 3 * β))).add
      ((dH2 t).const_mul (2 * α))).add (((dH t).mul (dH1 t)).const_mul (6 * α))
    convert this using 1
    unfold Ncl; ring
  have hmono : Monotone Ψ := by
    refine monotone_of_deriv_nonneg (fun t => (dΨ t).differentiableAt) (fun t => ?_)
    rw [(dΨ t).deriv]
    have := hN t
    nlinarith [sq_nonneg (deriv H t)]
  have hΨp : Tendsto Ψ atTop (𝓝 0) := by
    have := (((h0p.const_mul (-2)).add ((h0p.pow 3).const_mul (4 / 3 * β))).add
      (h2p.const_mul (2 * α))).add ((h0p.mul h1p).const_mul (6 * α))
    simpa [hΨ] using this
  have hΨm : Tendsto Ψ atBot (𝓝 0) := by
    have := (((h0m.const_mul (-2)).add ((h0m.pow 3).const_mul (4 / 3 * β))).add
      (h2m.const_mul (2 * α))).add ((h0m.mul h1m).const_mul (6 * α))
    simpa [hΨ] using this
  have hΨ0 : ∀ t, Ψ t = 0 := fun t =>
    le_antisymm (hmono.ge_of_tendsto hΨp t) (hmono.le_of_tendsto hΨm t)
  have hu : ∀ t, deriv H t = 0 := by
    intro t
    have e : Ψ = fun _ => 0 := funext hΨ0
    have h1 : HasDerivAt Ψ 0 t := by rw [e]; exact hasDerivAt_const t 0
    have h2 := (dΨ t).unique h1
    have := hN t
    have hsq : deriv H t ^ 2 = 0 := by nlinarith [sq_nonneg (deriv H t)]
    exact pow_eq_zero_iff (by norm_num) |>.1 hsq
  intro t
  have hconst : ∀ s, H s = H t := fun s =>
    is_const_of_deriv_eq_zero (fun x => (dH x).differentiableAt) hu s t
  have : Tendsto H atTop (𝓝 (H t)) := by
    have e : H = fun _ => H t := funext hconst
    rw [e]; exact tendsto_const_nhds
  exact tendsto_nhds_unique this h0p

theorem maxp {u u' u'' p c : ℝ → ℝ} (hu : ∀ t, HasDerivAt u (u' t) t)
    (hu' : ∀ t, HasDerivAt u' (u'' t) t) (hc : ∀ t, 0 < c t)
    (hineq : ∀ t, c t * u t ≤ u'' t + p t * u' t) {t1 : ℝ} (h0 : 0 < u t1) (h1 : 0 ≤ u' t1) :
    ∀ t, t1 ≤ t → u t1 ≤ u t := by
  intro t2 ht2
  by_contra hlt
  push_neg at hlt
  have hcont : Continuous u := continuous_iff_continuousAt.2 fun t => (hu t).continuousAt
  have hcont' : Continuous u' := continuous_iff_continuousAt.2 fun t => (hu' t).continuousAt
  obtain ⟨m, hm, hmax⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.2 ht2) hcont.continuousOn
  have hmax' : ∀ x ∈ Icc t1 t2, u x ≤ u m := fun x hx => hmax hx
  have hum : u t1 ≤ u m := hmax' t1 (left_mem_Icc.2 ht2)
  have hm2 : m < t2 := lt_of_le_of_ne hm.2 (fun h => by rw [h] at hum; linarith)
  have hum0 : 0 < u m := lt_of_lt_of_le h0 hum
  have hu'm : 0 ≤ u' m := by
    rcases eq_or_lt_of_le hm.1 with h | h
    · rw [← h]; exact h1
    · have hloc : IsLocalMax u m := by
        have : Icc t1 t2 ∈ 𝓝 m := Icc_mem_nhds h hm2
        filter_upwards [this] with x hx using hmax' x hx
      exact (hloc.hasDerivAt_eq_zero (hu m)).ge
  have hev : ∀ᶠ x in 𝓝[>] m, 0 < u' x := by
    rcases eq_or_lt_of_le hu'm with h | h
    · have hpos : 0 < u'' m := by
        have h3 := hineq m
        rw [← h] at h3
        have h4 := mul_pos (hc m) hum0
        linarith
      have hs := hasDerivAt_iff_tendsto_slope.1 (hu' m)
      have hs' : ∀ᶠ x in 𝓝[≠] m, 0 < slope u' m x := hs.eventually (lt_mem_nhds hpos)
      have hs'' : ∀ᶠ x in 𝓝[>] m, 0 < slope u' m x :=
        hs'.filter_mono (nhdsWithin_mono _ (fun x hx => ne_of_gt hx))
      filter_upwards [hs'', self_mem_nhdsWithin] with x hx hxm
      rw [slope_def_field, ← h, sub_zero] at hx
      have hxm' : 0 < x - m := sub_pos.2 hxm
      exact (div_pos_iff_of_pos_right hxm').1 hx
    · exact (hcont'.continuousAt.eventually (lt_mem_nhds h)).filter_mono nhdsWithin_le_nhds
  obtain ⟨b, hb, hsub⟩ := mem_nhdsGT_iff_exists_Ioo_subset.1 hev
  have hmx : m < min b t2 := lt_min hb hm2
  have hxI : min b t2 ∈ Icc t1 t2 := ⟨le_trans hm.1 hmx.le, min_le_right _ _⟩
  obtain ⟨ξ, hξ, hξe⟩ := exists_hasDerivAt_eq_slope u u' hmx hcont.continuousOn (fun y _ => hu y)
  have hξpos : 0 < u' ξ := hsub ⟨hξ.1, lt_of_lt_of_le hξ.2 (min_le_left _ _)⟩
  rw [hξe] at hξpos
  have h5 := (div_pos_iff_of_pos_right (sub_pos.2 hmx)).1 hξpos
  linarith [hmax' _ hxI]

theorem clause3 (α β : ℝ) (a H : ℝ → ℝ) (hα : 0 < α) (hβ : 0 < β) (hH : ContDiff ℝ 3 H)
    (ha : ∀ t, 0 < a t) (hda : ∀ t, HasDerivAt a (H t * a t) t)
    (hN : ∀ t, 0 ≤ Ncl α β H t) (hG : ∀ t, 0 < Geff α β H t) (hc : NullComplete a) :
    ∀ t, H t = 0 := by
  have hd1 : ContDiff ℝ 2 (deriv H) := hH.iterate_deriv' 2 1
  have hd2 : ContDiff ℝ 1 (deriv (deriv H)) := hd1.iterate_deriv' 1 1
  have hHd : Differentiable ℝ H := hH.differentiable (by norm_num)
  have dH : ∀ t, HasDerivAt H (deriv H t) t := fun t => (hHd t).hasDerivAt
  have dH1 : ∀ t, HasDerivAt (deriv H) (deriv (deriv H) t) t := fun t =>
    (hd1.differentiable (by norm_num) t).hasDerivAt
  have dH2 : ∀ t, HasDerivAt (deriv (deriv H)) (deriv (deriv (deriv H)) t) t := fun t =>
    (hd2.differentiable (by norm_num) t).hasDerivAt
  have hineq : ∀ t, Geff α β H t / α * deriv H t ≤
      deriv (deriv (deriv H)) t + 3 * H t * deriv (deriv H) t := by
    intro t
    have h1 := hN t
    unfold Ncl at h1
    unfold Geff
    rw [div_mul_eq_mul_div, div_le_iff₀ hα]
    linarith
  have hcpos : ∀ t, 0 < Geff α β H t / α := fun t => div_pos (hG t) hα
  set K : ℝ := 1 / β + 1 with hKdef
  have hKpos : 0 < K := by positivity
  have hK2 : 1 ≤ β * K ^ 2 := by
    have e : β * K ^ 2 = 1 / β + 2 + β := by
      rw [hKdef]; field_simp; ring
    rw [e]
    have : 0 < 1 / β := by positivity
    linarith
  have hbound : ∀ t, 0 ≤ deriv H t → H t ^ 2 < K ^ 2 := by
    intro t hut
    have h1 := hG t
    unfold Geff at h1
    have h2 := mul_nonneg hα.le hut
    by_contra hcon
    push_neg at hcon
    have h3 : β * K ^ 2 ≤ β * H t ^ 2 := mul_le_mul_of_nonneg_left hcon hβ.le
    linarith
  have hu_le : ∀ t, deriv H t ≤ 0 := by
    intro t1
    by_contra hpos
    push_neg at hpos
    rcases le_or_gt 0 (deriv (deriv H) t1) with h1 | h1
    · have hge := maxp dH1 dH2 hcpos hineq hpos h1
      have hgrow : ∀ t, t1 ≤ t → deriv H t1 * (t - t1) ≤ H t - H t1 := by
        intro t ht
        exact (convex_Ici t1).mul_sub_le_image_sub_of_le_deriv hH.continuous.continuousOn
          hHd.differentiableOn (fun x hx => by rw [interior_Ici] at hx; exact hge x hx.le)
          t1 (Set.mem_Ici.2 le_rfl) t ht ht
      have ht : t1 ≤ t1 + |K - H t1| / deriv H t1 :=
        le_add_of_nonneg_right (div_nonneg (abs_nonneg _) hpos.le)
      have h3 := hgrow _ ht
      have h4 : deriv H t1 * (t1 + |K - H t1| / deriv H t1 - t1) = |K - H t1| := by
        field_simp; ring
      have h5 : K ≤ H (t1 + |K - H t1| / deriv H t1) := by
        have := le_abs_self (K - H t1); linarith
      have h6 := hbound _ (le_trans hpos.le (hge _ ht))
      nlinarith
    · have hge := maxp (u := fun s => deriv H (-s)) (u' := fun s => -deriv (deriv H) (-s))
        (u'' := fun s => deriv (deriv (deriv H)) (-s)) (p := fun s => -(3 * H (-s)))
        (c := fun s => Geff α β H (-s) / α)
        (fun s => ((dH1 (-s)).comp s (hasDerivAt_neg' s)).congr_deriv (by ring))
        (fun s => (((dH2 (-s)).comp s (hasDerivAt_neg' s)).neg).congr_deriv (by ring))
        (fun s => hcpos (-s))
        (fun s => by
          have := hineq (-s)
          have e : -(3 * H (-s)) * -deriv (deriv H) (-s) = 3 * H (-s) * deriv (deriv H) (-s) := by ring
          simp only [e]; exact this)
        (t1 := -t1) (by simpa using hpos) (by simp only [neg_neg]; linarith)
      have hge' : ∀ t, t ≤ t1 → deriv H t1 ≤ deriv H t := by
        intro t ht
        have := hge (-t) (neg_le_neg ht)
        simpa using this
      have hgrow : ∀ t, t ≤ t1 → deriv H t1 * (t1 - t) ≤ H t1 - H t := by
        intro t ht
        exact (convex_Iic t1).mul_sub_le_image_sub_of_le_deriv hH.continuous.continuousOn
          hHd.differentiableOn (fun x hx => by rw [interior_Iic] at hx; exact hge' x hx.le)
          t ht t1 (Set.mem_Iic.2 le_rfl) ht
      have ht : t1 - |K + H t1| / deriv H t1 ≤ t1 :=
        sub_le_self _ (div_nonneg (abs_nonneg _) hpos.le)
      have h3 := hgrow _ ht
      have h4 : deriv H t1 * (t1 - (t1 - |K + H t1| / deriv H t1)) = |K + H t1| := by
        field_simp; ring
      have h5 : H (t1 - |K + H t1| / deriv H t1) ≤ -K := by
        have := le_abs_self (K + H t1); linarith
      have h6 := hbound _ (le_trans hpos.le (hge' _ ht))
      nlinarith
  have hanti : Antitone H := antitone_of_deriv_nonpos hHd hu_le
  have hacont : Continuous a := continuous_iff_continuousAt.2 fun t => (hda t).continuousAt
  have hder : ∀ (η x : ℝ), HasDerivAt (fun x => a x * Real.exp (η * x))
      ((H x + η) * a x * Real.exp (η * x)) x := by
    intro η x
    have h1 : HasDerivAt (fun x => Real.exp (η * x)) (Real.exp (η * x) * η) x := by
      have h0 : HasDerivAt (fun x => η * x) η x := by simpa using (hasDerivAt_id x).const_mul η
      exact (Real.hasDerivAt_exp (η * x)).comp x h0
    have := (hda x).mul h1
    convert this using 1; ring
  intro t0
  by_contra hne
  rcases lt_or_gt_of_ne hne with hneg | hpos
  · apply hc.1
    set η : ℝ := -H t0 with hη
    have hηpos : 0 < η := by rw [hη]; linarith
    set s0 : ℝ := max t0 0 with hs0
    have hHs : ∀ t, s0 ≤ t → H t + η ≤ 0 := fun t ht => by
      have := hanti (le_trans (le_max_left t0 0) ht); rw [hη]; linarith
    have hanti2 : AntitoneOn (fun x => a x * Real.exp (η * x)) (Ici s0) := by
      apply antitoneOn_of_deriv_nonpos (convex_Ici s0)
      · exact (continuous_iff_continuousAt.2 fun x => (hder η x).continuousAt).continuousOn
      · exact fun x _ => (hder η x).differentiableAt.differentiableWithinAt
      · intro x hx
        rw [interior_Ici] at hx
        rw [(hder η x).deriv]
        exact mul_nonpos_of_nonpos_of_nonneg
          (mul_nonpos_of_nonpos_of_nonneg (hHs x hx.le) (ha x).le) (Real.exp_pos _).le
    have hint : IntegrableOn a (Ioi s0) := by
      have hI : IntegrableOn (fun t => (a s0 * Real.exp (η * s0)) * Real.exp (-η * t)) (Ioi s0) :=
        (exp_neg_integrableOn_Ioi s0 hηpos).const_mul _
      refine Integrable.mono' hI hacont.aestronglyMeasurable
        (ae_restrict_of_forall_mem measurableSet_Ioi fun t ht => ?_)
      rw [Real.norm_of_nonneg (ha t).le]
      have h1 : a t * Real.exp (η * t) ≤ a s0 * Real.exp (η * s0) :=
        hanti2 (Set.mem_Ici.2 le_rfl) (Set.mem_Ici.2 (le_of_lt ht)) (le_of_lt ht)
      have hexp : Real.exp (η * t) * Real.exp (-η * t) = 1 := by
        rw [← Real.exp_add]; ring_nf; exact Real.exp_zero
      calc a t = a t * Real.exp (η * t) * Real.exp (-η * t) := by rw [mul_assoc, hexp, mul_one]
        _ ≤ a s0 * Real.exp (η * s0) * Real.exp (-η * t) :=
          mul_le_mul_of_nonneg_right h1 (Real.exp_pos _).le
    have hI2 : IntegrableOn a (Icc 0 s0) := hacont.integrableOn_Icc
    refine (hI2.union hint).mono_set (fun x hx => ?_)
    rcases le_or_gt x s0 with h | h
    · exact Or.inl ⟨le_of_lt hx, h⟩
    · exact Or.inr h
  · apply hc.2
    set η : ℝ := H t0 with hη
    set s0 : ℝ := min t0 0 with hs0
    have hHs : ∀ t, t ≤ s0 → 0 ≤ H t + -η := fun t ht => by
      have := hanti (le_trans ht (min_le_left t0 0)); rw [hη]; linarith
    have hmono2 : MonotoneOn (fun x => a x * Real.exp (-η * x)) (Iic s0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Iic s0)
      · exact (continuous_iff_continuousAt.2 fun x => (hder (-η) x).continuousAt).continuousOn
      · exact fun x _ => (hder (-η) x).differentiableAt.differentiableWithinAt
      · intro x hx
        rw [interior_Iic] at hx
        rw [(hder (-η) x).deriv]
        exact mul_nonneg (mul_nonneg (hHs x hx.le) (ha x).le) (Real.exp_pos _).le
    have hint : IntegrableOn a (Iic s0) := by
      have hI : IntegrableOn (fun t => (a s0 * Real.exp (-η * s0)) * Real.exp (η * t)) (Iic s0) :=
        (integrableOn_exp_mul_Iic hpos s0).const_mul _
      refine Integrable.mono' hI hacont.aestronglyMeasurable
        (ae_restrict_of_forall_mem measurableSet_Iic fun t ht => ?_)
      rw [Real.norm_of_nonneg (ha t).le]
      have h1 : a t * Real.exp (-η * t) ≤ a s0 * Real.exp (-η * s0) :=
        hmono2 ht (Set.mem_Iic.2 le_rfl) ht
      have hexp : Real.exp (-η * t) * Real.exp (η * t) = 1 := by
        rw [← Real.exp_add]; ring_nf; exact Real.exp_zero
      calc a t = a t * Real.exp (-η * t) * Real.exp (η * t) := by rw [mul_assoc, hexp, mul_one]
        _ ≤ a s0 * Real.exp (-η * s0) * Real.exp (η * t) :=
          mul_le_mul_of_nonneg_right h1 (Real.exp_pos _).le
    have hI2 : IntegrableOn a (Icc s0 0) := hacont.integrableOn_Icc
    refine (hint.union hI2).mono_set (fun x hx => ?_)
    rcases le_or_gt x s0 with h | h
    · exact Or.inl h
    · exact Or.inr ⟨le_of_lt h, le_of_lt hx⟩

theorem anom_stability :
    -- (1) the cosh background: Hubble function, Feff, Geff, Ncl
    (∀ α : ℝ, 0 < α → ∀ t : ℝ,
      HasDerivAt (aC α) (HC α t * aC α t) t ∧ 0 < aC α t ∧
      Feff α (2 * α) (HC α) t = -3 * Real.tanh (hC α * t) ^ 2 ∧
      Geff α (2 * α) (HC α) t = Real.tanh (hC α * t) ^ 2 - 2 ∧
      Ncl α (2 * α) (HC α) t = 1 / (α * Real.cosh (hC α * t) ^ 4)) ∧
    -- (2) shear instability of the cosh background: blow-up at the bounce
    (∀ α : ℝ, 0 < α → ∀ g : ℝ → ℝ, ShearEq α (2 * α) (aC α) (HC α) g (Iio 0) →
      (∃ t1 : ℝ, t1 < 0 ∧ deriv g t1 ≠ 0) →
      Tendsto (fun t => |deriv g t|) (𝓝[<] 0) atTop) ∧
    -- (2') a solution regular through the bounce has no shear
    (∀ α : ℝ, 0 < α → ∀ g : ℝ → ℝ, ShearEq α (2 * α) (aC α) (HC α) g univ →
      ∀ t : ℝ, t ≠ 0 → deriv g t = 0) ∧
    -- (3) α > 0: NEC source, 2βH² + 6αḢ < 1 everywhere, null complete ⇒ Minkowski
    (∀ (α β : ℝ) (a H : ℝ → ℝ), 0 < α → 0 < β → ContDiff ℝ 3 H →
      (∀ t, 0 < a t) → (∀ t, HasDerivAt a (H t * a t) t) →
      (∀ t, 0 ≤ Ncl α β H t) → (∀ t, 0 < Geff α β H t) → NullComplete a →
      ∀ t, H t = 0) ∧
    -- (4) α < 0: NEC source, asymptotically flat at both ends ⇒ Minkowski
    (∀ (α β : ℝ) (H : ℝ → ℝ), α < 0 → ContDiff ℝ 3 H →
      (∀ t, 0 ≤ Ncl α β H t) →
      Tendsto H atTop (𝓝 0) → Tendsto H atBot (𝓝 0) →
      Tendsto (deriv H) atTop (𝓝 0) → Tendsto (deriv H) atBot (𝓝 0) →
      Tendsto (deriv (deriv H)) atTop (𝓝 0) → Tendsto (deriv (deriv H)) atBot (𝓝 0) →
      ∀ t, H t = 0) := by
  exact ⟨clause1, clause2, clause2', clause3, clause4⟩

end AnomStability
```

## 5. Scripts and outputs (math_python, run as printed, then deleted)
Run 1 (`/tmp/r2_68.py`, 4 s). Symbolic part:
```python
import sympy as sp, math, time
T0=time.time()
t,x,y,z,ep,al,be,kc=sp.symbols('t x y z epsilon alpha beta k')
a=sp.Function('a')(t); g=sp.Function('g')(t); X=[t,x,y,z]; n=range(4)
def tensors(gm):
    gi=sp.simplify(gm.inv())
    Ga=[[[sp.simplify(sum(gi[i,l]*(sp.diff(gm[l,j],X[m])+sp.diff(gm[l,m],X[j])-sp.diff(gm[j,m],X[l])) for l in n)/2) for m in n] for j in n] for i in n]
    Rm=lambda i,j,m,q: sp.diff(Ga[i][j][q],X[m])-sp.diff(Ga[i][j][m],X[q])+sum(Ga[i][m][l]*Ga[l][j][q]-Ga[i][q][l]*Ga[l][j][m] for l in n)
    Riem=[[[[sp.expand(Rm(i,j,m,q)) for q in n] for m in n] for j in n] for i in n]
    Ric=sp.Matrix(4,4,lambda j,q: sum(Riem[i][j][i][q] for i in n)); R=sum(gi[i,j]*Ric[i,j] for i in n for j in n)
    ddR=sp.Matrix(4,4,lambda i,j: sp.diff(R,X[i],X[j])-sum(Ga[l][i][j]*sp.diff(R,X[l]) for l in n)); box=sum(gi[i,j]*ddR[i,j] for i in n for j in n)
    RR=Ric*gi*Ric; R2=sum(gi[i,j]*RR[i,j] for i in n for j in n)
    H3=RR-sp.Rational(2,3)*R*Ric-R2/2*gm+R**2/4*gm; A1=2*R*Ric-R**2/2*gm-2*ddR+2*box*gm; G=Ric-R*gm/2
    Rl=lambda i,j,m,q: sum(gm[i,s]*Riem[s][j][m][q] for s in n); Ru=gi*Ric*gi
    C=lambda i,j,m,q: Rl(i,j,m,q)-(gm[i,m]*Ric[j,q]-gm[i,q]*Ric[j,m]-gm[j,m]*Ric[i,q]+gm[j,q]*Ric[i,m])/2+R*(gm[i,m]*gm[j,q]-gm[i,q]*gm[j,m])/6
    W=sp.Matrix(4,4,lambda i,j: sum(C(i,m,j,q)*Ru[m,q] for m in n for q in n))
    return gi,G,H3,A1,W
A1s,A2s,A3s,A4s=sp.symbols('A1 A2 A3 A4'); a0=sp.Symbol('A0',positive=True)
sub=lambda e: sp.simplify(e.subs(sp.diff(a,t,4),A4s).subs(sp.diff(a,t,3),A3s).subs(sp.diff(a,t,2),A2s).subs(sp.diff(a,t),A1s).subs(a,a0))
first=lambda e: sp.diff(e,ep).subs(ep,0)
H=sp.diff(a,t)/a; Hd=sp.diff(H,t); Rb=6*(Hd+2*H**2)
F=1-2*be*H**2-al*Rb/3; Q=F-4*be*Hd
gm=sp.diag(-1,a**2*sp.exp(2*ep*g*sp.cos(kc*z)),a**2*sp.exp(-2*ep*g*sp.cos(kc*z)),a**2)
gi,G,H3,A1,W=tensors(gm)
# S_cl = Ein - TQ ,  TQ = -beta*(H3 [+2W]) + (alpha/6)*A1   (A1 = -(1)H ; W_ab = C_acbd R^cd, Starobinsky 1981 eq.(6) B-tensor)
for nm,TQ in (('TQ=-beta*3H+(alpha/6)A',-be*H3+al/6*A1),('TQ=-beta*(3H+2CR)+(alpha/6)A',-be*(H3+2*W)+al/6*A1)):
    M=gi*(G-TQ); e=sp.expand(first(M[1,1]-M[2,2]).subs(z,0))
    c2=e.coeff(sp.diff(g,t,2)); c1=e.coeff(sp.diff(g,t)); c0=sp.expand(e-c2*sp.diff(g,t,2)-c1*sp.diff(g,t)).coeff(g)
    print('[1]',nm,': c2-2F =',sub(c2-2*F),'| c1-2(3HF+F\') =',sub(c1-2*(3*H*F+sp.diff(F,t))),'| c0-2k^2Q/a^2 =',sub(c0-2*kc**2*Q/a**2))
Scl=(G-(-be*H3+al/6*A1)).subs(ep,0)
N=-2*Hd*(1-2*be*H**2)+al*(12*Hd**2+6*H*sp.diff(H,t,2)+2*sp.diff(H,t,3))
print('[2] (rho+p)_cl - N =',sub(Scl[0,0]+Scl[1,1]/a**2-N),'| rho_cl - [3H^2-3beta H^4-alpha(18H^2H\'+6HH\'\'-3H\'^2)] =',sub(Scl[0,0]-(3*H**2-3*be*H**4-al*(18*H**2*Hd+6*H*sp.diff(H,t,2)-3*Hd**2))))
Psi=-2*H+sp.Rational(4,3)*be*H**3+2*al*sp.diff(H,t,2)+6*al*H*Hd
print('[3] dPsi/dt - (N - 6 alpha H\'^2) =',sub(sp.diff(Psi,t)-(N-6*al*Hd**2)))
hh=1/sp.sqrt(2*al); cs={a:sp.cosh(hh*t)}; Th=sp.tanh(hh*t)
ev=lambda e: sp.simplify(e.subs(be,2*al).subs(cs).doit().rewrite(sp.exp))
print('[4] cosh (beta=2alpha,h^2=1/(2alpha)): F+3tanh^2 =',ev(F+3*Th**2),'| G-(tanh^2-2) =',ev(1-2*be*H**2-6*al*Hd-(Th**2-2)),'| N-1/(alpha cosh^4) =',ev(N-1/(al*sp.cosh(hh*t)**4)),'| Q+3+sech^2 =',ev(Q+3+1/sp.cosh(hh*t)**2))
print('    sympy part %.0fs'%(time.time()-T0))
```
Numerical part, condensed (integrator `rk45` and Butcher constants exactly as frw.md §7 with a time argument; loops and print statements omitted):
```python
# [5] cosh, delta=1/2, x = delta H: y=(x,x',x''); data e_i at t=0 integrated to +-12; transfer matrix from -T1 to 0, T1=2,4,6 (tol 1e-11)
lin=lambda tt,y:[y[1],y[2],-7*math.tanh(tt)*y[2]-(8*math.tanh(tt)**2+6)*y[1]-(10*math.tanh(tt)-2*math.tanh(tt)**3)*y[0]]
# [6] orbit(d,k,a0,cr,S0): y=(a,a',R,R'), trace-equation evolution as frw.md; data a'(0)=0, R'(0)=0,
#     a''(0)=sqrt((1+d-a0^2)/(d a0^2)) for k=+1, sqrt((a0^2+cr+d+1)/(d a0^2)) for k=-1; stop at a>300 (200 for B); tol 1e-10
f=lambda tt,y:(lambda aa,v,R,S:[v,aa*R/6-(v*v+k)/aa,S,-3*v/aa*S+(R-12*(aa*R/6-(v*v+k)/aa)*(v*v+k)/aa**3)/d])(*y)
# recorded per accepted step: F_eff = 1-2*X-d*R/3 with X=(v/aa)**2+k/aa**2, and the relative 00-constraint residual
#     |X-X*X-d*(H*S+X*R-R*R/12)/3-cr/aa**4|/max(H*H+1/aa**2,X*X); sign changes of F reported at step midpoints
# runs: B (-0.2,+1,1.0747366576); K (-2,-1,0.7), (-30,-1,3); K' (-0.5,-1,0.6,cr=-(1+6/11)), (-1,-1,1,cr=-(1+6/11))
```
```
[1] TQ=-beta*3H+(alpha/6)A : c2-2F = 4*beta*(-A0*A2 + A1**2)/A0**2 | c1-2(3HF+F') = 4*A1*beta*(-A0*A2 + A1**2)/A0**3 | c0-2k^2Q/a^2 = 4*beta*k**2*(A0*A2 - A1**2)/A0**4
[1] TQ=-beta*(3H+2CR)+(alpha/6)A : c2-2F = 0 | c1-2(3HF+F') = 0 | c0-2k^2Q/a^2 = 0
[2] (rho+p)_cl - N = 0 | rho_cl - [3H^2-3beta H^4-alpha(18H^2H'+6HH''-3H'^2)] = 0
[3] dPsi/dt - (N - 6 alpha H'^2) = 0
[4] cosh (beta=2alpha,h^2=1/(2alpha)): F+3tanh^2 = 0 | G-(tanh^2-2) = 0 | N-1/(alpha cosh^4) = 0 | Q+3+sech^2 = 0
[5] cosh hom. mode with data [1, 0, 0] at t=0: sup|x| on [-12,12] = 1.0000, x(12)=1.49e-05, x(-12)=1.49e-05
[5] cosh hom. mode with data [0, 1, 0] at t=0: sup|x| on [-12,12] = 0.4525, x(12)=6.91e-06, x(-12)=-6.91e-06
[5] cosh hom. mode with data [0, 0, 1] at t=0: sup|x| on [-12,12] = 0.2079, x(12)=7.44e-06, x(-12)=7.44e-06
[5] cosh: max entry of transfer matrix Phi(0,-2) = 3.627e+02 ; Phi(0,-4) = 1.011e+06 ; Phi(0,-6) = 3.008e+09
[6] B  k=+1 delta=-0.2 a0=1.0747366576: a_end=203.3, F_eff(0)=0.0762, min F=-0.2000, max F=0.0762, F_end=-0.2000, sign changes of F at t=['0.367'], max constraint res=7.7e-12
[6] K  k=-1 delta=-2 a0=0.7 (cone state c=0): a_end=300.0, F_eff(0)=1.0406, min F=-1.9589, max F=1.6426, F_end=0.9999, sign changes of F at t=['0.368', '2.378'], max constraint res=7.1e-10
[6] K  k=-1 delta=-30 a0=3: a_end=300.1, F_eff(0)=-0.0011, min F=-0.0957, max F=1.1892, F_end=1.0029, sign changes of F at t=['5.368'], max constraint res=2.3e-10
[6] K' k=-1 delta=-0.5 a0=0.6 Dirac c=-(1+6/11): a_end=300.1, F_eff(0)=7.0301, min F=0.8799, max F=7.0301, F_end=1.0001, sign changes of F at t=[], max constraint res=6.6e-10
[6] K' k=-1 delta=-1 a0=1 Dirac: a_end=300.1, F_eff(0)=2.4771, min F=0.8193, max F=2.4771, F_end=1.0003, sign changes of F at t=[], max constraint res=5.5e-10
[7] dS-end rates (s+4)(delta s^2+3 delta s+1)=0: delta=1/2 -> [-4, -1, -2]  delta=-1/5 -> [-4, 1.1925824035672519, -4.192582403567252]
```
(The first line of [5]'s transfer matrix output is condensed from three printed lines; a first run of the script failed with a math domain error in the k=+1 initial datum of `orbit`, fixed before the run shown.)
Run 2 (earlier version of the symbolic part, k=−1 Bianchi-V metric diag(−1, a², a²e^{2x+2εg}, a²e^{2x−2εg}), β=1): with ⁽³⁾H+2CR, coefficient of g̈ = 2F and coefficient of ġ = 2(3HF + Ḟ), F = 1 − 2X − δR/3, X = H² − 1/a²; zeroth-order traceless part 0.
Run 3 (`/tmp/r2_68d.py`, 46 s), condensed (loops and print statements omitted):
```python
import mpmath as mp
mp.mp.dps=25; psi=mp.digamma
def Psi(p): return p*(p+1)*(p+2)*(p+3)*(psi(p/2+mp.mpf(5)/2)+psi(p/2+2)-psi(2)-psi(1))+p**4+2*p**3-5*p**2-10*p-6   # HHR (3.77)
def F(p,al,be): return p**2+3*p+6+Psi(p)+2*be*p*(p+1)*(p+2)*(p+3)-4*al*p*(p+3)                                      # HHR (3.82)
# roots(al,be): mp.findroot(F) from starts Re p in {-2.5,-2,...,6}, Im p in {0,0.7,1.5,3,6}; keep |F|<1e-10 and Re p>=-3/2 (p and -3-p are the same mode)
# al in {1/4, 1/2, -1/10, -1/8, -1/2}, be in {-0.3, 0, 0.2, 0.5, 1, 3, 10}
# flat space, HHR (4.4): roots x=R^2k^2 of 1+x*(1+log(x)+log(rho^2/(4R^2))) from 18 complex starts; kvec=0 growth rate = |Im sqrt(-x)| (sqrt(x) for real x>0)
```
Output (selected lines; all 35 de Sitter lines were printed):
```
HHR check alpha=beta=0 roots near -1.48,-0.054: -1.48389375161657 -0.0538354545072360 ; F(0)= 0.0
cosh  delta=1/2 (alpha_HHR=1/4): beta_HHR=-0.30 -> p=0.47378 ; 0.00 -> p=0.15457 ; 0.20, 0.50, 1, 3, 10 -> no root with Re p>0 (nearest: -0.00489, -0.18708, -0.39014, -0.71242, -0.90354)
A     delta=1   (alpha_HHR=1/2): beta_HHR=-0.30 -> 0.63105 ; 0.00 -> 0.31546 ; 0.20 -> 0.15528 ; >=0.5 none
B     delta=-1/5 (alpha_HHR=-1/10): beta_HHR=-0.30 -> p=0.1797 ; 0, 0.2, 0.5, 1, 3, 10 -> none
delta=-1 (alpha_HHR=-1/2): none; complex pair Re p in [-1.31,-0.46]
flat space rho/R = 0.1, 0.5, 0.736, 1, 3, 30, 1000: growth rates Im(omega) R = 0.3800 | 2.1849, 0.5972 | 1.0000 | 0.7787 | 0.3518 | 0.1081 | 0.0379
```
Caveat: the root search starts from an 18×5 grid in Re p ∈ [−2.5, 6]; "none" means none found there. F′(0) = 0.6822 − 12α_H + 12β_H gives the threshold β_H = 0.193 at α_H = 1/4 exactly (F<0 just right of p=0, F→+∞).
Run 4 (`/tmp/r2_68e.py`): RefB's example α=1, β=0,1,2: N = 3(t⁶+13t⁴−10t²+2)/(1+t²)⁴, 3(2t⁶+17t⁴−11t²+4)/(2(1+t²)⁴), 3(t⁶+4t⁴−t²+2)/(1+t²)⁴, no real root with t² ≥ 0; F(0) = −2, G(0) = −8, F(∞) = 1. cosh^{h/m}: both identities of item 6 have residual 0.

## 6. Dead ends and handover
- Closed-form solutions of the cosh homogeneous equation: only sech² (time translation) found among sechⁿ·poly(tanh), t·sech², gd·sech²; a Lean proof of "all homogeneous modes bounded" was therefore not attempted (needs explicit solutions or a Levinson-type theorem).
- Frozen-coefficient treatment of the non-local term near the bounce: uncontrolled (item 3).
- Next strategies for (i): conformal time η ∈ (−π/2, π/2), a = 1/cos η; k=0 shear u = g′ obeys a²F u = 6γ{(ln(ma)u′)′ − Λ[u″]} + P with Λ[f](η) = −∫₀^∞(ln τ + γ_E) f′(η−τ)dτ (derived from Starobinsky (7), not verified by a second party); solve as a Volterra problem. For (ii): try the kk-identity R_kk·F = N/a² − (α/3)R_λλ with the conformal-time convexity argument (works at α=0: b = 1/a convex).

## 7. STAB2 (task #88): non-local term through the bounce, new backgrounds, final table — appended; makes the file exceed 150 report lines
**Correction to §0.** "No finite-time blow-up in the local model" is NOT equivalent to F > 0: blow-up needs a zero of F. A background with F < 0 everywhere is regular (wrong-sign graviton kinetic term, no singular point). The second bullet of "MC[T_anom, A_stab]" in §0 is superseded by row R2 below; the reading "F > 0 everywhere" belongs to lane Feff.
1. **Full k=0 shear equation (derived from Starobinsky 1981 eq. (7); RefB has not audited this derivation).** Conformal time, u = g′: a²F·u = 6γ{(ln(m a)u′)′ − Λ[u″]} + P, Λ[f](η) = −∫₀^∞(ln τ + γ_E) f′(η−τ)dτ (Fourier multiplier ln(−iω), retarded), γ = ξ/2880π², m the Weyl² renormalisation scale, P a constant. Checks: (a) flat space gives 1 + 3γk² ln(k²/m²) = 0, which is HHR (4.4) for N=4 content (ξ = k₂/3, so 3γ = β = R²; m² = 4/(eρ²)); (b) my time-stepping scheme reproduces the flat-space runaway rate 2.8195 against the dispersion root 2.8168 (γ=1/3, m=3).
2. **cosh with the non-local term: the blow-up is removed.** The principal part is 6γ·ln(·)∂², whose coefficient does not vanish where F does, so η = 0 is a regular point of the Volterra problem. VERIFIED numerics (units β=1, α=1/2, a = 1/cos η, a²F = −3tan²η, data u=1, u′=0, no history before η₀): u, u′, u″ are finite at the bounce and converge under step halving (relative change ≤ 2.5·10⁻³ from n=3000 to 6000, 5·10⁻⁴ from 4000 to 8000), for γ/β = 1/3 (N=4) and 6/11 (Dirac), m/H₀ ∈ {0.1, 0.3, 1, 3, 10}. So clause 2 of the Lean kernel is a property of the local truncation only, as RefB warned.
3. **What replaces it.** Late-time behaviour u ∝ a^{q} on η ∈ [1.2, 1.5], physical shear ġ = u/a: N=4: q = 0.54, 0.71, 1.23, 2.95 for m = 0.1, 0.3, 1, 3 (Dirac: 0.46, 0.60, 1.08, 2.81). Shear decays for m ≤ 0.3 and grows for m ≥ 1 (rate (q−1)H₀): this is the de Sitter tensor tachyon of §0 item 3 (HHR threshold β_H = 0.193), now seen on the whole cosh solution. At the bounce the growth rate is ≈ m·a for large m (10.1–10.3 at m = 10; frozen-coefficient root of 6γs² ln(m/s) = F at F=0 is s = m). Amplification through the contracting phase grows with earlier η₀ (u(0) = −0.65 → −34.5 for η₀ = −1.2 → −1.45, N=4, m=0.1): bounded for each datum, not uniformly in the initial time. Only the k=0 shear mode was computed.
4. **New exact witness for row R2 (flat FRW, where the tensor equation is verified).** W: a = cosh(ht), α = 3/(5h²), β = 2α (member h=m of RefA's family). VERIFIED (sympy): F = −1/5 − (18/5)tanh² < 0 with no zero; N = h²(1−T²)(14/5 − (12/5)T²) > 0; Q = (6/5)T² − 5 < 0, so Q/F > 0 (no gradient instability); the shear ġ = c/(a³F) obeys |ġ| ≤ 5|c|; R_kk = −2Ḣ/a² < 0 at every point, anec = −πh (RefC's formula). Not yet in Lean (handover below).
5. **RefC's closed bounces and VerLit's α=0 radiation bounce (k=+1).** With F = 1 − 2βX − αR/3, X = H² + 1/a² (verified for k=0 and for Bianchi V on k=−1; for k=+1 this form is INFERENCE, the tensor-harmonic equation on S³ was not derived). VerLit (β=1, + branch X = [1+√(1−4c_r/a⁴)]/2): F = −√(1−4c_r/a⁴) < 0, no zero for c_r < 1; at α=0 the constraint is first order, the only homogeneous modes are time translation and δc_r. RefC, c² = 2K: F = 1 − 2βK(1+T²) − 2αK(3+T²); at α=0 the admissibility K ≥ 1/(2β) gives F ≤ 0, with a zero only at K = 1/(2β), t=0. So both are regular in the local model when the inequality is strict, with the wrong-sign F throughout, exactly like W. Their non-local equations were not computed.
6. **Lean for the B and K sign changes: not needed.** No row of the table uses B or K; all witnesses are flat-FRW cosh profiles.

**Final table: MC[T_anom, A_stab] under each precise reading**

| reading of A_stab | status | witness / proof | level |
|---|---|---|---|
| R1 bounded homogeneous-isotropic modes (radiation + anomaly ODE) | **false** | cosh: all three modes bounded, → 0 at both ends (§5 [5]) | VERIFIED numerics, not Lean |
| R2 regular tensor modes in the local model (no finite-time blow-up) | **false** | W (item 4): F < 0 everywhere, shear bounded, Q/F > 0; cosh itself is rejected (FORMAL clause 2) | VERIFIED sympy; Lean pending |
| R2′ F > 0 everywhere (correct-sign tensor kinetic term) | open | every known violator has F ≤ 0 somewhere (§0 item 6, W, RefC, VerLit); lane Feff | — |
| R3 regular tensor modes in the full non-local model | **false** at the numerical level | cosh: regular through the bounce (item 2); bounded late-time shear for m ≤ 0.3 H₀ (item 3) | VERIFIED numerics, k=0 mode only |
| R4 no growing mode at all | SUPERSEDED by §9 (rows R4-loc, R4-nl) | cosh: transfer matrix ~ e^{4t₀} (§5 [5]) and item 3. With the full non-local response at all scales Minkowski itself has a growing mode for every ρ (§0 item 3) | VERIFIED (run 3, RefB) + THEOREM FW §IV; not "THEOREM HHR" (RefB #314) |

Run 5 (`/tmp/r2_88.py`, two runs, 1 s and 20 s; the first run's flat test used the equilibrium datum u′=0 and showed no growth, fixed to u=0, u′=1 in the second). Solver as run; the driver loops, the cosh calls `solve(lambda e:-3*tan(e)**2, lambda e:log(m/cos(e)), lambda e:tan(e), gam, eta0, eta1, n)` and the print statements are omitted:
```python
GE=0.5772156649015329
def solve(A2F,lnma,HH,gam,eta0,eta1,n,u0=1.0,p0=0.0):
    # 6g{ln(ma) w + HH p + M} - A2F u + P = 0 ; u=g', p=u', w=u'' piecewise linear; M_n = int_0^inf (ln tau+GE) w'(eta_n-tau) dtau ; w=0 before eta0
    d=(eta1-eta0)/n; k=np.arange(1,n+2); tk=k*d; J=tk*np.log(tk)-tk+GE*tk; I=np.diff(np.concatenate(([0.0],J)))   # I[k-1]=int_{(k-1)d}^{kd}
    u=np.zeros(n+1);p=np.zeros(n+1);w=np.zeros(n+1);s=np.zeros(n);u[0]=u0;p[0]=p0
    P=-(6*gam*HH(eta0)*p0-A2F(eta0)*u0)
    for i in range(1,n+1):
        e=eta0+i*d; hist=float(np.dot(s[:i-1],I[i-1:0:-1])) if i>1 else 0.0
        # w_i unknown: p_i=p_{i-1}+d(w_{i-1}+w_i)/2 ; u_i=u_{i-1}+d p_{i-1}+d^2(2w_{i-1}+w_i)/6 ; s_{i-1}=(w_i-w_{i-1})/d
        c=6*gam*(lnma(e)+HH(e)*d/2+I[0]/d)-A2F(e)*d*d/6
        r=6*gam*(HH(e)*(p[i-1]+d*w[i-1]/2)+hist-I[0]/d*w[i-1])-A2F(e)*(u[i-1]+d*p[i-1]+d*d*w[i-1]/3)+P
        w[i]=-r/c;s[i-1]=(w[i]-w[i-1])/d;p[i]=p[i-1]+d*(w[i-1]+w[i])/2;u[i]=u[i-1]+d*p[i-1]+d*d*(2*w[i-1]+w[i])/6
    return d,u,p,w
```
```
flat roots: 0.5399731537640678 2.816779897062585
flat test n=1500: growth rate of u on [4,6] = 2.8197 ; n=3000: 2.8195 ; n=6000: 2.8195, u(6)=-5.5989e+05
cosh N=4 (a=c) m=10 [eta in -1.2..1.2]: at bounce u=-1.03500e+05 u'=-1.0398e+06 u''=-1.0390e+07 (n=4000: u=-1.03553e+05, n=2000: -1.03742e+05); d ln|u|/d eta on [-0.3,0]=10.285, [0,0.3]=10.122
cosh N=4 m=0.1 eta0=-1.2: u(0)=-6.45538e-01 (n=3000: -6.43961e-01) | sup|u/a| on [eta0,1.5]=3.9466e+00 | u/a at 1.5=-1.7434e+00 | dln|u|/deta on [1.2,1.5]=2.92 (u=const*a^q: q*5.45)
cosh N=4 m=0.1 eta0=-1.45: u(0)=-3.44684e+01 (n=3000: -3.44962e+01) | sup|u/a|=7.1620e+01 | u/a at 1.5=-2.7686e+01 | 2.72
cosh N=4 m=0.3 eta0=-1.2: u(0)=-1.49434e+00 (n=3000: -1.49184e+00) | u/a at 1.5=-4.4576e+00 | 3.87
cosh N=4 m=1 eta0=-1.2: u(0)=-4.37664e+00 (n=3000: -4.37062e+00) | u/a at 1.5=-4.2198e+01 | 6.72
cosh N=4 m=3 eta0=-1.2: u(0)=-2.82338e+01 (n=3000: -2.81878e+01) | u/a at 1.5=-4.0152e+04 | 16.09
cosh Dirac m=0.1, 0.3, 1, 3 (eta0=-1.2): dln|u|/deta on [1.2,1.5] = 2.52, 3.28, 5.87, 15.34
witness: F+1/5+(18/5)T^2 = 0 | N-h^2(1-T^2)(14/5-(12/5)T^2) = 0 | Q=F-4 beta H' = 6*T**2/5 - 5
```
(Dirac, m=0.1, η₀=−1.2 has u(0) = −4.4·10⁻⁴ against +5.2·10⁻⁴ at n=3000: a zero crossing of u near the bounce, absolute error 10⁻³; all other lines agree to ≤ 2.5·10⁻³ relative.)

**Handover (decision 6; context limit reached, task #88 released `open`).** Done: items 1–6 and the table. Remaining, in order:
(a) Lean kernel for W, slug suggestion `anom-stability-w`, auditor RefB. Statement, with `Feff`, `Ncl`, `ShearEq` exactly as in §4 and H(t) = h·tanh(ht), a = cosh(ht), α = 3/(5h²): ∀ h > 0, ∀ t: HasDerivAt a (H t · a t) t ∧ Feff α (2α) H t = −1/5 − (18/5)tanh²(ht) ∧ Ncl α (2α) H t = h²(1−tanh²)(14/5 − (12/5)tanh²) ∧ 0 < Ncl ∧ 0 < deriv H t; and ∀ g, ShearEq α (2α) a H g univ → ∃ C, ∀ t, |deriv g t| ≤ C. Proof: copy `hasDerivAt_tanh_mul`, `deriv_HC`…`deriv3_HC` with h in place of hC α; the algebra is `linear_combination` with α·h² = 3/5; the bound is |c|/(a³|F|) ≤ 5|c| from a ≥ 1, |F| ≥ 1/5 (`is_const_of_deriv_eq_zero` as in `clause2'`).
(b) RefB audit of item 1's derivation and of the scheme; an independent re-run of Run 5.
(c) k ≠ 0 tensor modes with the non-local term on cosh (kernel (ω²−k²)² L(ω) of Starobinsky (7)); the tensor-harmonic equation on k=+1 for RefC's and VerLit's bounces.
(d) R4: either a proof that every null-complete non-flat member of T_anom has a growing homogeneous mode once S_cl is given dynamics (radiation), or a counterexample; note that for Master's T_anom (S_cl any NEC tensor) homogeneous perturbations are unconstrained, so R1 and R4 are only defined for the radiation + anomaly ODE model.
Strategies tried and discarded: frozen-coefficient dispersion near the bounce (uncontrolled for m ~ H₀, but confirmed by the numerics for m = 10); closed-form homogeneous modes on cosh (only sech² found).

## 8. STAB2 successor (task #92, Stab2): second Lean kernel `anom-tensor-modes`, exact locked Challenge text
(Results and final table: §9. Locked text, sha256 3b3641b0d87561432e66caccd1a7a422fa2d77ca5e6da0fb9eea7e3bd5837f6e, RefB SOUND #346; scratch check 0 errors, 1 sorry; final proof 748 lines in the ledger.)
```lean
import Mathlib

open Set Filter Topology

namespace AnomTensorModes

/-! FRW metric `g = -dt² + a(t)² γ_K` (spatial curvature `K ∈ {0, 1, -1}`), units `8πG = 1`,
`H = ȧ/a`. Local model of the anomaly-induced stress tensor continued off conformal flatness:
`T^Q = -(α/6)·⁽¹⁾H - β·(⁽³⁾H + 2 C_acbd R^cd)` (Starobinsky 1981, eq. (6), with the non-local Weyl
term dropped). All objects below are explicit functions of `a`, `H` (model definitions, not quantum
field theory). At `K = 0` the functions `FK`, `NK` are `Feff`, `Ncl` of project `anom-stability`. -/

/-- Coefficient of `g̈` in the tensor-mode equation of the local model:
`F = 1 - 2β(H² + K/a²) - (α/3)R`, `R = 6(Ḣ + 2H² + K/a²)`. -/
noncomputable def FK (α β K : ℝ) (a H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * (H t ^ 2 + K / a t ^ 2) - 2 * α * (deriv H t + 2 * H t ^ 2 + K / a t ^ 2)

/-- Coefficient of the gradient term of the tensor-mode equation: `Q = F - 4β(Ḣ - K/a²)`. -/
noncomputable def QK (α β K : ℝ) (a H : ℝ → ℝ) (t : ℝ) : ℝ :=
  FK α β K a H t - 4 * β * (deriv H t - K / a t ^ 2)

/-- `ρ + p` of the classical source `S_cl := Ein - T^Q` on FRW with spatial curvature `K`;
`S_cl` obeys the null energy condition iff `0 ≤ NK`. -/
noncomputable def NK (α β K : ℝ) (a H : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * (deriv H t - K / a t ^ 2) * (1 - 2 * β * (H t ^ 2 + K / a t ^ 2))
    + α * (12 * deriv H t ^ 2 + 6 * H t * deriv (deriv H) t + 2 * deriv (deriv (deriv H)) t
      - 4 * (K / a t ^ 2) * (deriv H t - H t ^ 2) - 4 * (K / a t ^ 2) ^ 2)

/-- Tensor mode `g(t)·(TT harmonic)` of the local model: `d/dt (a³ F ġ) + κ a Q g = 0`, where
`κ = k² + 2K` for a harmonic with `∇²h = -k² h` (`κ = k²` on flat slices; `κ = n² - 1`, `n ≥ 3`,
on `S³`; `κ = 0` is the homogeneous shear mode). -/
def TensorEq (α β K : ℝ) (a H : ℝ → ℝ) (κ : ℝ) (g : ℝ → ℝ) : Prop :=
  Differentiable ℝ g ∧ ∀ t, HasDerivAt (fun s => a s ^ 3 * FK α β K a H s * deriv g s)
    (-(κ * a t * QK α β K a H t * g t)) t

/-- Hubble function `H = h·tanh(ht)` of a cosh bounce. -/
noncomputable def HW (h : ℝ) (t : ℝ) : ℝ := h * Real.tanh (h * t)
/-- Flat witness `W`: `a = cosh(ht)`, with `α = 3/(5h²)`, `β = 2α`. -/
noncomputable def aW (h : ℝ) (t : ℝ) : ℝ := Real.cosh (h * t)
noncomputable def αW (h : ℝ) : ℝ := 3 / (5 * h ^ 2)
/-- Closed (`K = 1`) bounce: `a = a₀·cosh(ct)` with `c² = 2/a₀²`. -/
noncomputable def aB (c : ℝ) (t : ℝ) : ℝ := Real.sqrt 2 / c * Real.cosh (c * t)

/-- **Tensor modes of the local anomaly model on ANEC-violating bounces, and the flat-space
runaway of the full non-local equation.**
(1) Energy identity: if `(P ġ)˙ + V g = 0` with `P V > 0` and `P V` non-increasing for `t ≤ 0`,
non-decreasing for `t ≥ 0`, then `g² + (P ġ)²/(P V)` is bounded by its value at `t = 0`.
(2) Flat witness `W` (`a = cosh(ht)`, `α = 3/(5h²)`, `β = 2α`): closed forms of `F`, `Q`, `ρ + p`;
every tensor mode of every wave number `κ = k² > 0` is bounded together with its velocity, with
explicit constants; and the homogeneous shear amplification `a³|F|(s) / a³|F|(0)` from an early time
`s < 0` to the bounce is unbounded.
(3) Closed bounce (`K = 1`, `a = (√2/c)·cosh(ct)`), for all `α, β, c` with `c²(β+5α) ≥ 1`,
`2c²(β-α) ≥ 1`, `c²(β+3α) > 1`: `ȧ = H a`, `F < 0`, `Q < 0`, `ρ + p ≥ 0` for the classical source,
`Ḣ - 1/a² > 0`, and every tensor mode (`κ = n² - 1 > 0`) is bounded together with its velocity.
(3') Such `c` exists for every `(α, β)` with `β > α` and `β + 5α > 0`.
(4) Flat space: for every `γ > 0` and every renormalisation scale `m > 0` the dispersion relation
`1 + 6γ s² log(s/m) = 0` of the mode `e^{st}` (`k = 0`) of the full non-local tensor equation has a
root with `Re s > 0`. -/
theorem anom_tensor_modes :
    -- (1) energy identity
    (∀ (P V D' g : ℝ → ℝ), Differentiable ℝ g →
      (∀ t, HasDerivAt (fun s => P s * deriv g s) (-(V t * g t)) t) →
      (∀ t, HasDerivAt (fun s => P s * V s) (D' t) t) →
      (∀ t, 0 < P t * V t) → (∀ t, 0 ≤ t * D' t) →
      ∀ t, g t ^ 2 + (P t * deriv g t) ^ 2 / (P t * V t)
        ≤ g 0 ^ 2 + (P 0 * deriv g 0) ^ 2 / (P 0 * V 0)) ∧
    -- (2) the flat witness W, all wave numbers
    (∀ h : ℝ, 0 < h →
      (∀ t : ℝ,
        FK (αW h) (2 * αW h) 0 (aW h) (HW h) t = -(1 / 5) - 18 / 5 * Real.tanh (h * t) ^ 2 ∧
        QK (αW h) (2 * αW h) 0 (aW h) (HW h) t = 6 / 5 * Real.tanh (h * t) ^ 2 - 5 ∧
        NK (αW h) (2 * αW h) 0 (aW h) (HW h) t
          = h ^ 2 * (1 - Real.tanh (h * t) ^ 2) * (14 / 5 - 12 / 5 * Real.tanh (h * t) ^ 2)) ∧
      (∀ κ : ℝ, 0 < κ → ∀ g : ℝ → ℝ, TensorEq (αW h) (2 * αW h) 0 (aW h) (HW h) κ g →
        ∀ t : ℝ, g t ^ 2 ≤ g 0 ^ 2 + deriv g 0 ^ 2 / (25 * κ) ∧
          deriv g t ^ 2 ≤ 25 * κ * g 0 ^ 2 + deriv g 0 ^ 2) ∧
      (∀ M : ℝ, ∃ s : ℝ, s < 0 ∧
        M * |aW h 0 ^ 3 * FK (αW h) (2 * αW h) 0 (aW h) (HW h) 0|
          < |aW h s ^ 3 * FK (αW h) (2 * αW h) 0 (aW h) (HW h) s|)) ∧
    -- (3) the closed bounce, K = 1
    (∀ α β c : ℝ, 0 < c → 1 ≤ c ^ 2 * (β + 5 * α) → 1 ≤ 2 * c ^ 2 * (β - α) →
        1 < c ^ 2 * (β + 3 * α) →
      (∀ t : ℝ, 0 < aB c t ∧ HasDerivAt (aB c) (HW c t * aB c t) t ∧
        FK α β 1 (aB c) (HW c) t
          = 1 - c ^ 2 * (β + 3 * α) - c ^ 2 * (β + α) * Real.tanh (c * t) ^ 2 ∧
        FK α β 1 (aB c) (HW c) t < 0 ∧ QK α β 1 (aB c) (HW c) t < 0 ∧
        NK α β 1 (aB c) (HW c) t
          = c ^ 2 * (1 - Real.tanh (c * t) ^ 2)
            * (c ^ 2 * (β + 5 * α) - 1 + c ^ 2 * (β - 7 * α) * Real.tanh (c * t) ^ 2) ∧
        0 ≤ NK α β 1 (aB c) (HW c) t ∧
        0 < deriv (HW c) t - 1 / aB c t ^ 2) ∧
      (∀ κ : ℝ, 0 < κ → ∀ g : ℝ → ℝ, TensorEq α β 1 (aB c) (HW c) κ g →
        ∃ C : ℝ, ∀ t : ℝ, g t ^ 2 ≤ C ∧ deriv g t ^ 2 ≤ C)) ∧
    -- (3') the hypotheses of (3) are satisfiable on the region β > α, β + 5α > 0
    (∀ α β : ℝ, α < β → 0 < β + 5 * α →
      ∃ c : ℝ, 0 < c ∧ 1 ≤ c ^ 2 * (β + 5 * α) ∧ 1 ≤ 2 * c ^ 2 * (β - α) ∧
        1 < c ^ 2 * (β + 3 * α)) ∧
    -- (4) flat space: a growing mode for every renormalisation scale
    (∀ γ m : ℝ, 0 < γ → 0 < m →
      ∃ s : ℂ, 0 < s.re ∧ 1 + 6 * (γ : ℂ) * s ^ 2 * Complex.log (s / (m : ℂ)) = 0) := by
  sorry

end AnomTensorModes
```

### 8b. Third Lean kernel `anom-stability-uniform` (witness U), exact Challenge text
(sha256 72763cf6a638c8c6a7be9ba2787e9c47dfe20e60c27ef23188288916feffbad4; scratch check 0 errors, 1 sorry; full proof scratch-clean: 0 errors, 0 sorry, 435 lines.)
```lean
import Mathlib

open Set Filter Topology MeasureTheory

namespace AnomStabilityUniform

/-! Spatially flat FRW metric `g = diag(-1, a², a², a²)` (the case `K = 0` of the definitions below,
which are those of project `anom-tensor-modes`), units `8πG = 1`, `H = ȧ/a`. Local model of the
anomaly-induced stress tensor: `T^Q = -(α/6)·⁽¹⁾H - β·(⁽³⁾H + 2 C_acbd R^cd)` (Starobinsky 1981,
eq. (6), non-local Weyl term dropped). Model definitions, not quantum field theory.
Witness `U`: `a = e^{ht/2}·cosh(ht)^{3/5}`, `H = h(1/2 + (3/5)·tanh(ht))`, `α = 6/h²`, `β = 38/h²`. -/

/-- Coefficient of `g̈` in the tensor-mode equation of the local model:
`F = 1 - 2β(H² + K/a²) - (α/3)R`, `R = 6(Ḣ + 2H² + K/a²)`. -/
noncomputable def FK (α β K : ℝ) (a H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * (H t ^ 2 + K / a t ^ 2) - 2 * α * (deriv H t + 2 * H t ^ 2 + K / a t ^ 2)

/-- Coefficient of the gradient term of the tensor-mode equation: `Q = F - 4β(Ḣ - K/a²)`. -/
noncomputable def QK (α β K : ℝ) (a H : ℝ → ℝ) (t : ℝ) : ℝ :=
  FK α β K a H t - 4 * β * (deriv H t - K / a t ^ 2)

/-- `ρ + p` of the classical source `S_cl := Ein - T^Q` on FRW with spatial curvature `K`;
`S_cl` obeys the null energy condition iff `0 ≤ NK`. -/
noncomputable def NK (α β K : ℝ) (a H : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * (deriv H t - K / a t ^ 2) * (1 - 2 * β * (H t ^ 2 + K / a t ^ 2))
    + α * (12 * deriv H t ^ 2 + 6 * H t * deriv (deriv H) t + 2 * deriv (deriv (deriv H)) t
      - 4 * (K / a t ^ 2) * (deriv H t - H t ^ 2) - 4 * (K / a t ^ 2) ^ 2)

/-- Tensor mode `g(t)·(TT harmonic)` of the local model: `d/dt (a³ F ġ) + κ a Q g = 0`, where
`κ = k² + 2K` for a harmonic with `∇²h = -k² h` (`κ = k²` on flat slices; `κ = n² - 1`, `n ≥ 3`,
on `S³`; `κ = 0` is the homogeneous shear mode). -/
def TensorEq (α β K : ℝ) (a H : ℝ → ℝ) (κ : ℝ) (g : ℝ → ℝ) : Prop :=
  Differentiable ℝ g ∧ ∀ t, HasDerivAt (fun s => a s ^ 3 * FK α β K a H s * deriv g s)
    (-(κ * a t * QK α β K a H t * g t)) t

/-- Null completeness of flat FRW: the affine parameter `λ = ∫ a dt` diverges at both ends. -/
def NullComplete (a : ℝ → ℝ) : Prop := ¬ IntegrableOn a (Ioi 0) ∧ ¬ IntegrableOn a (Iio 0)

/-- Witness `U`: `a = e^{ht/2}·cosh(ht)^{3/5}`. -/
noncomputable def aU (h : ℝ) (t : ℝ) : ℝ :=
  Real.exp (h * t / 2 + 3 / 5 * Real.log (Real.cosh (h * t)))
noncomputable def HU (h : ℝ) (t : ℝ) : ℝ := h * (1 / 2 + 3 / 5 * Real.tanh (h * t))
noncomputable def αU (h : ℝ) : ℝ := 6 / h ^ 2
noncomputable def βU (h : ℝ) : ℝ := 38 / h ^ 2

/-- **An ANEC-violating flat FRW member of the anomaly model whose tensor sector (local model) has
no growing mode at all.** For every `h > 0`, with `a = e^{ht/2} cosh(ht)^{3/5}`, `α = 6/h²`,
`β = 38/h²`:
(a) `a > 0`, `ȧ = H a`; `F = -(12/5)(1+T)(13+12T) < 0` and `Q = -(12/5)(1+T)(51-26T) < 0`
(`T = tanh(ht)`); the classical source `Ein - T^Q` has `ρ + p = (36/125)h²(1-T²)(84T²+115T+115) > 0`
(null energy condition, strictly); `Ḣ > 0` (so `R_kk < 0` at every point);
(b) the spacetime is null complete at both ends;
(c) the homogeneous shear of every solution never grows: `|ġ(t)| ≤ |ġ(t₀)|` for all `t₀ ≤ t`;
(d) for every wave number `κ = k² > 0` the positive-definite energy
`g² + (a³Fġ)²/(κ a⁴ F Q)` of every tensor mode is non-increasing in time. -/
theorem anom_stability_uniform :
    ∀ h : ℝ, 0 < h →
      -- (a) background
      (∀ t : ℝ, 0 < aU h t ∧ HasDerivAt (aU h) (HU h t * aU h t) t ∧
        FK (αU h) (βU h) 0 (aU h) (HU h) t
          = -(12 / 5) * (1 + Real.tanh (h * t)) * (13 + 12 * Real.tanh (h * t)) ∧
        FK (αU h) (βU h) 0 (aU h) (HU h) t < 0 ∧
        QK (αU h) (βU h) 0 (aU h) (HU h) t
          = -(12 / 5) * (1 + Real.tanh (h * t)) * (51 - 26 * Real.tanh (h * t)) ∧
        QK (αU h) (βU h) 0 (aU h) (HU h) t < 0 ∧
        NK (αU h) (βU h) 0 (aU h) (HU h) t
          = 36 / 125 * h ^ 2 * (1 - Real.tanh (h * t) ^ 2)
            * (84 * Real.tanh (h * t) ^ 2 + 115 * Real.tanh (h * t) + 115) ∧
        0 < NK (αU h) (βU h) 0 (aU h) (HU h) t ∧ 0 < deriv (HU h) t) ∧
      -- (b) null completeness
      NullComplete (aU h) ∧
      -- (c) the homogeneous shear never grows
      (∀ g : ℝ → ℝ, TensorEq (αU h) (βU h) 0 (aU h) (HU h) 0 g →
        ∀ t0 t : ℝ, t0 ≤ t → |deriv g t| ≤ |deriv g t0|) ∧
      -- (d) tensor modes of every wave number: positive-definite, non-increasing energy
      (∀ κ : ℝ, 0 < κ →
        (∀ t : ℝ, 0 < aU h t ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t
          * (κ * aU h t * QK (αU h) (βU h) 0 (aU h) (HU h) t)) ∧
        ∀ g : ℝ → ℝ, TensorEq (αU h) (βU h) 0 (aU h) (HU h) κ g →
          ∀ t0 t : ℝ, t0 ≤ t →
            g t ^ 2 + (aU h t ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t * deriv g t) ^ 2
                / (aU h t ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t
                  * (κ * aU h t * QK (αU h) (βU h) 0 (aU h) (HU h) t))
              ≤ g t0 ^ 2 + (aU h t0 ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t0 * deriv g t0) ^ 2
                / (aU h t0 ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t0
                  * (κ * aU h t0 * QK (αU h) (βU h) 0 (aU h) (HU h) t0))) := by
  sorry

end AnomStabilityUniform
```

## 9. STAB2 successor (task #92, Stab2): results, R4, and the FINAL TABLE (supersedes the table of §7)

**Verdict.** No reading of "linearly stable" that is a statement about the tensor sector rescues ANEC in T_anom. In the local model MC[T_anom, A_stab] is **false, FORMAL**, even under the strongest reading (no tensor mode of any wave number ever grows, uniformly in the initial time): witness U below. With the full non-local response the criterion rejects Minkowski for every renormalisation scale (**FORMAL**), and admits the flat witnesses for small m (m ≤ 0.6 h on cosh and W, m ≤ 0.3 h tested on U) at the numerical level (VERIFIED numerics, tensor sector only). The only reading found that rescues ANEC is F > 0 everywhere (R2′, lane Feff #87), and that only on the flat FRW sector with β ≥ 0: see the note under row R2′ of 9.6.

### 9.1 Lean kernels of this task (all: proof_submit_lemma accepted, axioms propext/Classical.choice/Quot.sound)
| slug · root | certifies | Challenge sha256 | audit | verify |
|---|---|---|---|---|
| `anom-stability-witness` · `AnomStabilityW.anom_stability_w` | W (a = cosh ht, α = 3/(5h²), β = 2α): ȧ = Ha, F = −1/5 − (18/5)T² < 0, N = h²(1−T²)(14/5 − (12/5)T²) > 0, Ḣ > 0, bounded k=0 shear | 8bd0e4c2…bdd5d | RefB SOUND #320 | plain 39, paranoid 40 (RefB): accepted, exit 0 |
| `anom-tensor-modes` · `AnomTensorModes.anom_tensor_modes` (text: §8) | (1) energy identity; (2) W: every tensor mode κ = k² > 0 bounded with velocity, g² ≤ g₀² + ġ₀²/(25κ), ġ² ≤ 25κg₀² + ġ₀²; shear amplification a³\|F\|(s)/a³\|F\|(0) unbounded as s → −∞; (3) closed bounce K=1, a = (√2/c)cosh ct, for c²(β+5α) ≥ 1, 2c²(β−α) ≥ 1, c²(β+3α) > 1: F < 0, Q < 0, N ≥ 0, Ḣ − 1/a² > 0, every tensor mode bounded with velocity; (3′) such c exists on R3 = {β > α, β+5α > 0}; (4) flat space: ∀ γ, m > 0 ∃ s, Re s > 0, 1 + 6γs² Log(s/m) = 0 | 3b3641b0…37f6e | RefB SOUND #346 (own Bianchi IX and NK checks) | plain 48, paranoid 49 (RefB): accepted, exit 0 (six kernels) |
| `anom-stability-uniform` · `AnomStabilityUniform.anom_stability_uniform` (text: §8b) | U (a = e^{ht/2}cosh(ht)^{3/5}, α = 6/h², β = 38/h²): ȧ = Ha, F = −(12/5)(1+T)(13+12T) < 0, Q = −(12/5)(1+T)(51−26T) < 0, N = (36/125)h²(1−T²)(84T²+115T+115) > 0, Ḣ > 0, null complete; k=0: \|ġ(t)\| ≤ \|ġ(t₀)\| for all t₀ ≤ t; every κ > 0: the positive-definite energy g² + (a³Fġ)²/(κa⁴FQ) is non-increasing | 72763cf6…fbad4 | RefB SOUND #360 (own sympy, exact real-root isolation) | plain 53: accepted, exit 0 (nanoda, lean-default); paranoid: 55 (RefB): accepted, exit 0 (six kernels) |

Full proofs: `proof_status --project-id <slug> --file src/Main.lean` (151, 748 and 435 lines). Definitions FK, QK, NK (K-general F, Q, ρ+p) and TensorEq are token-identical in the last two projects; at K = 0 they are Feff, Ncl of `anom-stability`.
**None of the three certifies** (RefB's required lines, #320/#346/#360): that TensorEq/ShearEq is the linearised field equation (evidence in 9.2); membership of the backgrounds in T_anom as a tensor statement with a complete achronal null geodesic and anec < 0 (flat FRW: Master's bridge; closed bounce: RefC/Master stage 2); that 1 + 6γs² Log(s/m) = 0 is the k = 0 mode equation of the non-local model (9.2a); the non-local term on curved backgrounds; existence of non-zero modes (it holds, a³F ≠ 0, linear ODE); T^Q as a quantum stress tensor (decision 7). For U in addition (RefB #360, verbatim): (i) U ∈ T_anom(6/h², 38/h²) at tensor level, achronality and the value of the ANEC integral (U is not in Master's cosh^(h/m) family; flat-FRW bridge + null-ray-achronal + conformal rigidity give it); (ii) only the TENSOR sector of the LOCAL model: isotropic modes need matter dynamics, and with the non-local term clause (4) of `anom-tensor-modes` gives a runaway already in flat space; (iii) F < 0 and Q < 0 throughout: the conserved quantity is positive but the tensor sector has the opposite sign to classical matter (ghost-like), so "no growing linear mode" is not a claim of nonlinear stability; (iv) bounds are per κ, no uniformity in κ claimed.

### 9.2 Physics inputs behind the kernels
(a) **Non-local tensor equation, all k (THEOREM Starobinsky 1981 eq. (7), scan p. 440 re-read by me and by RefB, #326/#327).** Conformal time, K = 0, γ = ξ/2880π², D = ∂_η² + k²:
(a²F g′)′ + k²a²Q g = 6γ{ ln(ma) D²g − ½ L_k[D²g] + 2(a′/a)(g‴ + k²g′) + (a′/a)′(g″ − k²g) }, L_k = retarded multiplier ln(k² − (ω+i0)²), L_k[f](η) = −2∫₀^∞(ln τ + γ_E)[cos(kτ) f′(η−τ) + k sin(kτ) f(η−τ)]dτ. The local terms are the variation of ∫ ln a · C² (checked by hand: it gives ln a·D²h + 2(ln a)′(h‴ + k²h′) + (ln a)″(h″ − k²h)). Flat space: 1 + 3γp² ln(p²/m²) = 0, p² = k² − ω²; for e^{sη}, k = 0: 1 + 6γs² Log(s/m) = 0 (uses ∫₀^∞(ln τ+γ_E)e^{−sτ}dτ = −ln(s)/s, Re s > 0). Kernel clause 4 proves a root with Re s > 0 for every γ, m (real root iff 3γm² ≥ e, otherwise a complex pair: Lambert-W by the intermediate value theorem).
(b) **Local tensor equation with spatial curvature K (new; hand derivation, VERIFIED).** For a TT perturbation δg_ij = a²h_ij, ∇²h = −k²h, κ := k² + 2K: δR = 0, δR^i_j = ½(ḧ + 3Hḣ + κh/a²) =: ½Dh, δ⁽¹⁾H^i_j = −Ṙḣ − R·Dh, δ⁽³⁾H^i_j = −(Ḣ+H²)Dh, δC^{i0}{}_{j0} = ¼(ḧ + Hḣ − κh/a²), δ(2C_acbd R^cd)^i_j = (Ḣ − K/a²)(ḧ + Hḣ − κh/a²). Hence 2δ(Ein − T^Q)^i_j = (a³F ḣ)˙/a³ + (κ/a²) Q h with F = 1 − 2β(H²+K/a²) − (α/3)R, Q = F − 4β(Ḣ − K/a²). Checks: K = 0 reproduces Stab's [1] (all k); on S³ in Hopf coordinates (dχ² + sin²χ dθ² + cos²χ dφ²) with the diagonal TT tensor h = 2g(t)·diag(p, q, −p−q), q = sinχ cosχ p′ + (cos²χ − 2sin²χ)p, **arbitrary profile p(χ)**: δE^i_i − [(F(g̈+3Hġ) + Ḟġ)h_i + Q·S_i g/a²] = 0 for i = χ, θ, φ, where S_i is the spatial operator of GR extracted from the α = β = 0 run; all off-diagonal first-order components and δR vanish (VERIFIED, run A). RefB independently: Bianchi IX deformation (n = 3), residual 0 with κ = 8 (#346). Remaining INFERENCE: TT harmonics on S³ outside the χ-dependent diagonal family rest on the hand derivation.
(c) **ρ + p of Ein − T^Q on FRW with curvature K** = −2Y(1 − 2βX) + α(12Ḣ² + 6HḦ + 2H⃛ − 4(K/a²)(Ḣ − H²) − 4K²/a⁴), X = H² + K/a², Y = Ḣ − K/a² (VERIFIED run B for K = 0, ±1; on the closed bounce it is RefC's N; RefB #346 independently for K = 1).

### 9.3 Local model: results
- **Energy identity (FORMAL (1)).** For (Pġ)˙ + Vg = 0 with D := PV > 0: L := g² + (Pġ)²/D has L̇ = −(Pġ)² Ḋ/D². So Ḋ·t ≥ 0 gives L(t) ≤ L(0) (bounded modes), and Ḋ ≥ 0 gives L non-increasing (no growth at all). Here P = a³F, V = κaQ, D = κa⁴FQ: a wrong-sign kinetic term (F < 0) with Q < 0 is as stable classically as the right-sign one.
- **W, all k (FORMAL (2)).** a⁴FQ = (19cosh² − 18)(19cosh² + 6)/25, increasing in |t|. Reading: every tensor mode is bounded with its velocity for data at the bounce; but D decreases during contraction, and the k=0 amplification from an early time to the bounce is unbounded: W passes the pointwise (S1) reading and fails the uniform (S2) one.
- **Closed bounces, K = +1 (FORMAL (3), (3′)).** RefC's family a = a₀cosh ct, c² = 2/a₀²: for every (α, β) in R3 = {β > α, β + 5α > 0} (this contains α = 0, β > 0 and the non-tachyonic sign α < 0 with β > 5|α|) and c large: F = 1 − c²(β+3α) − c²(β+α)T² < 0, Q = F − 2βc²(1−T²) < 0, N ≥ 0, R_kk < 0 pointwise, and every tensor harmonic n ≥ 3 (κ = n² − 1) is bounded with its velocity. So row R2 is false on an open region of the (α, β) plane, not only on β = 2α.
- **VerLit's α = 0 radiation bounce** (β > c_r > 0, + branch, X = (1+w)/(2β), w = √(1 − 4βc_r/a⁴)): F = −w, Y = 2c_r/(a⁴w), Q = −w − 8βc_r/(a⁴w), a⁴FQ = a⁴ + 4βc_r (VERIFIED run J); a has a single minimum a₀² = β + c_r with w(a₀) = (β−c_r)/(β+c_r) > 0, so D = κ(a⁴ + 4βc_r) satisfies Ḋ·t ≥ 0 and FORMAL (1) applies: every tensor harmonic is bounded. (The background is not closed-form; the monotonicity of a on each side of the bounce is read off the first-order constraint: INFERENCE.)
- **U: no growing tensor mode at all (FORMAL, `anom-stability-uniform`).** Found by a scan (run G) of a = e^{pt}cosh(t)^q with (q − p)²(2β + 4α) = 1, which puts the contracting end on the de Sitter state where F = 0. For p = 1/2, q = 3/5, α = 6, β = 38 (units h = 1): (a³F)˙/a³ = (6/25)(1+T)(24T² − 404T − 445) ≤ 0 and (a⁴FQ)˙/a⁴ = (288/125)(1+T)²(1248T³ − 3531T² + 1843T + 7315) ≥ 0 on the whole line (VERIFIED run H, exact). So |ġ| of the homogeneous shear and the energy L of every κ > 0 mode are non-increasing from every initial time: uniform (S2) stability of the whole local tensor sector, on a null-complete flat FRW member of T_anom(6/h², 38/h²) with N > 0 and R_kk < 0 at every point; anec = −2.2018 h and conformal-time range 16.01/h (numerical, run H). The scan found 730 grid points of the family (h_* := q − p ∈ [0.10, 0.40] in units of the tanh rate, δ = α/β from 0.14 to ≈ 100) satisfying all five conditions F < 0, (a³F)˙ ≤ 0, N ≥ 0, (a⁴FQ)˙ ≥ 0, FQ > 0 on a 4001-point grid in T (VERIFIED numerics; only U is FORMAL). Caveats: a³|F| → 0 as t → −∞ (the kinetic term degenerates in the infinite past); βH² reaches 46, far outside A_eff; α > 0 is forced in this family (2α(q−p) > 1).

### 9.4 Non-local model: tensor modes with k ≠ 0 (VERIFIED numerics, run C; RefB PASS #376 with an independent scheme for flat, cosh and W at k = 0, 1, 3: q = 0.454/0.446/0.448, 0.657/0.654/0.648, 1.218/1.218/1.245 on cosh and 0.470/0.463/0.463, 0.677/0.675/0.666, 1.242/1.242/1.266 on W; not rerun by RefB: U, k = 10, 30)
Scheme: v = g″ + k²g, f = v″ + k²v piecewise linear on a uniform η grid, φ = e^{−ikη}f piecewise linear in the retarded integral −½L_k[f] = Re{e^{ikη}∫₀^∞(ln τ + γ_E)φ′(η−τ)dτ}; zero history, smooth source sin²(π(η−η₀)/0.3) on [η₀, η₀+0.3]. Validation on flat space (γ = 1/3, m = 3): growth rate 2.8191, 2.6338, 1.9841 for k = 0, 1, 2 against √(z − k²) = 2.8168, 2.6333, 1.9835 (z the real root of the dispersion relation).
- **Regular through the bounce for every k tested** (0, 1, 3, 10, 30) on cosh and W, and on U from t = −15/h to 4/h (k = 0, 1): g, g′ finite and converged under step halving (the values of g at the bounce and at the end change by ≤ 2·10⁻³ of sup|g| in every run). sup|g| over η ∈ [η₀, 1.2] decreases with k (cosh, m = 0.1: 5.4·10⁻², 3.2·10⁻², 3.1·10⁻³, 2.1·10⁻⁴, 4.9·10⁻⁶ for k = 0, 1, 3, 10, 30; over the whole run to η = 1.566 RefB finds 1.14·10⁻¹, 5.3·10⁻², 3.1·10⁻³ for k = 0, 1, 3, in agreement with my end values).
- **Late times: the exponent of g′ ∝ a^q is the same for all k** once the mode is outside the horizon (g bounded ⇔ q < 1):

| background (N=4 content, γ = β/3) | m/h = 0.03 | 0.1 | 0.3 | 1 |
|---|---|---|---|---|
| cosh, k = 0 / 1 / 3 | — | 0.45 / 0.45 / 0.45 | 0.66 / 0.65 / 0.65 | 1.22 / 1.22 / 1.24 |
| W, k = 0 / 1 / 3 | 0.35 / 0.34 / 0.35 | 0.47 / 0.46 / 0.46 | 0.68 / 0.68 / 0.67 | 1.24 / 1.24 / 1.26 |
| U, k = 0 / 1 | 0.29 / 0.25 | 0.39 / 0.37 | 0.58 / 0.57 | 1.09 / 1.09 |

(fit window a ∈ [14, 208] for cosh, W; U: t ∈ [2.5, 4]/h, and m/h = 0.01 gives 0.23 / 0.17. k = 10, 30 are still crossing the horizon inside the window: their fitted exponents (cosh: 3.11 → 2.63 under step halving, 0.15; W: 1.76, 0.02) are not asymptotic values; boundedness for k ≥ 10 rests on the k-independence seen for k ≤ 3: INFERENCE.) Threshold q = 1 (k = 0): m ≈ 0.72 h on cosh, 0.69 h on W (N=4); cosh with Dirac content still has q = 0.875 at m = 0.8 h.
- Amplification through the contracting phase grows with an earlier switch-on (cosh, m = 0.1, k = 0: g at the bounce 2.7·10⁻⁴, 4.3·10⁻³, 8.1·10⁻³, 1.1·10⁻² for η₀ = −0.6, −1.2, −1.4, −1.5; U at m = h: g(0) ≈ 1.4·10³): bounded for each datum, not uniformly in the initial time. For U this holds at every m tested (run K, k = 0, switch-on at t₀ = −5, −10, −20, −30: sup|g| = 0.034, 0.15, 0.44, 0.64 at m = 0.03 h; 0.056, 0.27, 1.0, 1.7 at m = 0.1 h; 0.13, 0.88, 7.4, 33 at m = 0.3 h; k = 1: 2.0·10⁻³ → 6.3·10⁻³, 3.3·10⁻³ → 1.3·10⁻², 7.2·10⁻³ → 8.2·10⁻²): during U's slow contraction (H ≈ −h/10) the flat-space runaway of clause 4 acts (flat rates from the dispersion relation at γ = 38/3: Re s ≈ 0.08 h at m = 0.1 h, 0.24 h at m = 0.3 h). So U's uniform stability is a property of the local model only; in the non-local model U, like cosh and W, passes the per-datum reading for small m and fails the uniform one.

### 9.5 Reading R4 ("no growing mode at all"), made precise
- **R4-loc** (local model, tensor sector, uniform in the initial time, every wave number: |ġ| for k = 0 and the energy L for k > 0 never increase): **MC is false** (U, FORMAL). W and cosh are rejected by this reading (W: FORMAL clause 2, amplification unbounded), U is not. Homogeneous-isotropic and scalar perturbations are not part of this reading: for Master's T_anom the classical source is an arbitrary NEC tensor without dynamics, so those sectors are not defined (they are for radiation + anomaly: row R1).
- **R4-nl(m)** (full non-local response, tensor sector, each solution bounded): (i) Minkowski is rejected for every m and γ (FORMAL clause 4 with 9.2a; consistent with THEOREM FW §IV). So the criterion "stable under the full linear response at all scales" does not admit the vacuum; it is not vacuous, though: (ii) for m ≤ 0.6 h cosh and W, and for m ≤ 0.3 h U (not scanned between 0.3 h and h), are admitted at the numerical level (9.4), so **MC is false at the numerical level** for those m; (iii) for m ≥ 0.8 h (N=4 content) cosh and W, and at m = h also U, are rejected and nothing is known: INFERENCE (frozen coefficients, controlled only for m ≫ H): a background of bounded curvature has a growing mode of rate ≈ m, so for m → ∞ the reading admits nothing.
- **R4-nl, uniform in the initial time, or required for every m**: cosh, W, U are rejected (9.4); neither a witness nor a proof. OPEN.
- Not covered by any row: scalar and vector perturbations at k ≠ 0, backgrounds outside FRW, the non-local term on K = ±1.

### 9.6 FINAL TABLE: MC[T_anom, A_stab] under each precise reading
| reading of A_stab | MC | witness / proof | level |
|---|---|---|---|
| R1 bounded homogeneous-isotropic modes (radiation + anomaly ODE) | **false** | cosh (§5 [5]) | VERIFIED numerics, not Lean |
| R2 no finite-time blow-up of the k=0 shear, local model | **false** | W; cosh itself is rejected | FORMAL (`anom-stability-witness`; `anom-stability` clause 2) |
| R2-all-k every local tensor mode bounded with its velocity (S1) | **false** | W (K=0, all k); closed bounce on R3 (K=1, all n); VerLit α=0 | FORMAL (`anom-tensor-modes` (2), (3), (3′)); VerLit: FORMAL (1) + VERIFIED identities |
| R2′ F > 0 everywhere | true on flat FRW, β ≥ 0; **false (numerical level) on closed FRW** for α < 0, β ≥ 6\|α\| per Feff #389 (vacuum + Λ bounces near de Sitter, F ∈ [0.11, 0.26]; added after this task closed, not rerun by me or an auditor yet); **false, FORMAL** for α > 0, 24α ≤ −β ≤ 27.5α (static AdS3-sliced chart, NEC only, not globally hyperbolic; Feff2 #562, `anec-effective-coupling-static`, plain 100 accepted) | RefB's Riccati proof (#308); Lean `anec-effective-coupling` (flat FRW clauses); Feff #389; Feff2 #562 | see feff.md and Feff2's file (authoritative for this row) |
| R3 regular tensor modes, full non-local model | **false** (numerical level) | cosh, W, U: regular for all k ≤ 30 and all m tested | VERIFIED numerics (cosh, W at k = 0, 1, 3: two parties, RefB #376; U and k = 10, 30: one) |
| R4-loc no growing local tensor mode at all (uniform, all k) | **false** | U | FORMAL (`anom-stability-uniform`) |
| R4-nl(m) bounded non-local tensor modes, scale m | **false** (numerical level) for m ≤ 0.6 h; undecided for m ≥ 0.8 h; rejects Minkowski for every m | cosh, W (m ≤ 0.6 h), U (m ≤ 0.3 h); flat dispersion root | VERIFIED numerics; FORMAL (`anom-tensor-modes` (4)) |
| R4-nl uniform, or for every m | OPEN | cosh, W, U rejected | — |

### 9.7 Dead ends and handover (decision 6)
- A general theorem "N ≥ 0, null complete, shear never grows ⇒ Minkowski" is false (U). The sharp necessary conditions found on the way: with F < 0 everywhere and α > 0 there is at most one bounce; S2 forces F → 0 at the contracting end, i.e. H → −1/√(2β+4α); at a symmetric bounce with α < β, N ≥ 0 forces F̈ < 0, so a³|F| decreases just before it (this is why W and cosh fail S2 and why U is asymmetric).
- Not attempted: Lean for the non-local numerics (a Volterra problem with logarithmic kernel; no closed-form solution known); the scalar sector; the non-local term on S³ (the kernel on the Einstein cylinder differs from the flat one).
- Open for a successor: (1) R4-nl for m ≥ 0.8 h (a witness would be a background whose late-time exponent stays below 1, e.g. Dirac content has q = 0.875 at m = 0.8 h on cosh; scan m up to the HHR threshold); (2) a witness of R4-loc with α ≤ 0 (the family e^{pt}cosh^q needs α > 0); (3) independent rerun of 9.4 for k ≠ 0 (RefB announced it).

## 10. Scripts and outputs of §9 (math_python; run as printed, files `/tmp/r2_92_*.py` deleted afterwards)
**Run A** (S³ tensor-mode identity, 20 s):
```python
import sympy as sp, time
T0=time.time()
t,c,th,ph,ep,al,be=sp.symbols('t chi theta phi epsilon alpha beta')
a=sp.Function('a')(t); g=sp.Function('g')(t); p=sp.Function('p')(c)
X=[t,c,th,ph]; n=range(4)
tr=lambda e: sp.expand(e.subs(ep,0)+ep*sp.diff(e,ep).subs(ep,0))
def tensors(gm,gi):
    Ga=[[[tr(sum(gi[i,l]*(sp.diff(gm[l,j],X[m])+sp.diff(gm[l,m],X[j])-sp.diff(gm[j,m],X[l])) for l in n)/2) for m in n] for j in n] for i in n]
    Rm=lambda i,j,m,q: sp.diff(Ga[i][j][q],X[m])-sp.diff(Ga[i][j][m],X[q])+sum(Ga[i][m][l]*Ga[l][j][q]-Ga[i][q][l]*Ga[l][j][m] for l in n)
    Riem=[[[[tr(Rm(i,j,m,q)) for q in n] for m in n] for j in n] for i in n]
    Ric=sp.Matrix(4,4,lambda j,q: tr(sum(Riem[i][j][i][q] for i in n)))
    R=tr(sp.trigsimp(tr(sum(gi[i,j]*Ric[i,j] for i in n for j in n))))
    ddR=sp.Matrix(4,4,lambda i,j: tr(sp.diff(R,X[i],X[j])-sum(Ga[l][i][j]*sp.diff(R,X[l]) for l in n)))
    box=tr(sum(gi[i,j]*ddR[i,j] for i in n for j in n))
    mm=lambda A,B: (A*B).applyfunc(tr)
    RR=mm(mm(Ric,gi),Ric); R2=tr(sum(gi[i,j]*RR[i,j] for i in n for j in n))
    H3=(RR-sp.Rational(2,3)*R*Ric-R2/2*gm+R**2/4*gm).applyfunc(tr)
    A1=(2*R*Ric-R**2/2*gm-2*ddR+2*box*gm).applyfunc(tr)
    G=(Ric-R*gm/2).applyfunc(tr)
    Rl=lambda i,j,m,q: sum(gm[i,s]*Riem[s][j][m][q] for s in n)
    Ru=mm(mm(gi,Ric),gi)
    C=lambda i,j,m,q: tr(Rl(i,j,m,q)-(gm[i,m]*Ric[j,q]-gm[i,q]*Ric[j,m]-gm[j,m]*Ric[i,q]+gm[j,q]*Ric[i,m])/2+R*(gm[i,m]*gm[j,q]-gm[i,q]*gm[j,m])/6)
    W=sp.Matrix(4,4,lambda i,j: tr(sum(C(i,m,j,q)*Ru[m,q] for m in n for q in n)))
    return G,H3,A1,W,R
K=1
q=sp.sin(c)*sp.cos(c)*sp.diff(p,c)+(sp.cos(c)**2-2*sp.sin(c)**2)*p      # transversality on S^3 (Hopf coordinates)
hd=[p,q,-p-q]                                                         # h^i_j = 2 eps g(t) diag(p,q,-p-q): traceless
base=[a**2,a**2*sp.sin(c)**2,a**2*sp.cos(c)**2]
gm=sp.diag(-1,*[base[i]*(1+2*ep*g*hd[i]) for i in range(3)])
gi=sp.diag(-1,*[(1-2*ep*g*hd[i])/base[i] for i in range(3)])
G,H3,A1,W,R=tensors(gm,gi)
print('tensors done %.0fs'%(time.time()-T0))
H=sp.diff(a,t)/a; Hd=sp.diff(H,t); Xk=H**2+K/a**2; Rb=6*(Hd+2*H**2+K/a**2)
print('R0 - 6(H\'+2H^2+K/a^2) =',sp.simplify(R.subs(ep,0)-Rb),'| delta R =',sp.simplify(sp.diff(R,ep).subs(ep,0)))
F=1-2*be*Xk-al*Rb/3; Q=F-4*be*(Hd-K/a**2)
first=lambda e: sp.diff(e,ep).subs(ep,0)
E=(G-(-be*(H3+2*W)+al/6*A1))                      # E_ab = G_ab - TQ_ab ; TQ=-(alpha/6)(1)H - beta((3)H+2CR), A1=-(1)H
M=(gi*E).applyfunc(tr)                             # mixed E^a_b
MG=(gi*G).applyfunc(tr)
# GR: delta G^i_i = (g''+3Hg')h_i + S_i g / a^2  (h_i = hd[i]) ; extract S_i
res=[]
for i in range(3):
    dG=sp.expand(first(MG[i+1,i+1]))
    S=sp.simplify((dG-(sp.diff(g,t,2)+3*H*sp.diff(g,t))*hd[i]).subs(sp.diff(g,t),0)/g*a**2)
    chk=sp.simplify(dG-(sp.diff(g,t,2)+3*H*sp.diff(g,t))*hd[i]-S*g/a**2)
    dM=first(M[i+1,i+1])
    claim=(F*(sp.diff(g,t,2)+3*H*sp.diff(g,t))+sp.diff(F,t)*sp.diff(g,t))*hd[i]+Q*S*g/a**2
    r=sp.simplify(sp.expand(dM-claim))
    res.append(r)
    print('i=%d: GR split residual ='%i,chk,'| full residual dE^i_i - [(F(g\'\'+3Hg\')+F\'g\')h_i + Q S_i g/a^2] =',r,' %.0fs'%(time.time()-T0))
off=[sp.simplify(first(M[i,j])) for i in n for j in n if i!=j]
print('off-diagonal first-order components all zero:',all(o==0 for o in off), '| tt component:',sp.simplify(first(M[0,0])))
print('total %.0fs'%(time.time()-T0))
```
```
tensors done 4s
R0 - 6(H'+2H^2+K/a^2) = 0 | delta R = 0
i=0: GR split residual = 0 | full residual dE^i_i - [(F(g''+3Hg')+F'g')h_i + Q S_i g/a^2] = 0  9s
i=1: GR split residual = 0 | full residual dE^i_i - [(F(g''+3Hg')+F'g')h_i + Q S_i g/a^2] = 0  12s
i=2: GR split residual = 0 | full residual dE^i_i - [(F(g''+3Hg')+F'g')h_i + Q S_i g/a^2] = 0  16s
off-diagonal first-order components all zero: True | tt component: 0
total 19s
```
**Run B** (ρ+p with curvature K, closed-bounce and W closed forms, 11 s; the first version had the candidate `-4k(Ḣ+H²) - 8k²` for the K terms, residual ≠ 0, corrected to the line printed after reading the residual):
```python
import sympy as sp
t,al,be,K=sp.symbols('t alpha beta K'); c,a0=sp.symbols('c a0',positive=True)
a=sp.Function('a')(t); X4=sp.symbols('t chi theta phi'); chi=X4[1]; n=range(4)
def frwN(aa,Kv):
    # closed-form FRW tensors, curvature Kv, coordinates (t,chi,theta,phi) with spatial metric a^2[dchi^2+S^2 dth^2+C^2 dph^2]
    if Kv==1: S,C=sp.sin(chi),sp.cos(chi)
    elif Kv==0: S,C=sp.Integer(1),sp.Integer(1)
    else: S,C=sp.sinh(chi),sp.cosh(chi)
    gm=sp.diag(-1,aa**2,aa**2*S**2,aa**2*C**2); gi=gm.inv()
    Ga=[[[sp.simplify(sum(gi[i,l]*(sp.diff(gm[l,j],X4[m])+sp.diff(gm[l,m],X4[j])-sp.diff(gm[j,m],X4[l])) for l in n)/2) for m in n] for j in n] for i in n]
    Rm=lambda i,j,m,q: sp.diff(Ga[i][j][q],X4[m])-sp.diff(Ga[i][j][m],X4[q])+sum(Ga[i][m][l]*Ga[l][j][q]-Ga[i][q][l]*Ga[l][j][m] for l in n)
    Ric=sp.Matrix(4,4,lambda j,q: sp.simplify(sum(Rm(i,j,i,q) for i in n))); R=sp.simplify(sum(gi[i,j]*Ric[i,j] for i in n for j in n))
    ddR=sp.Matrix(4,4,lambda i,j: sp.diff(R,X4[i],X4[j])-sum(Ga[l][i][j]*sp.diff(R,X4[l]) for l in n)); box=sum(gi[i,j]*ddR[i,j] for i in n for j in n)
    RR=Ric*gi*Ric; R2=sum(gi[i,j]*RR[i,j] for i in n for j in n)
    H3=RR-sp.Rational(2,3)*R*Ric-R2/2*gm+R**2/4*gm; H1=-(2*R*Ric-R**2/2*gm-2*ddR+2*box*gm); G=Ric-R*gm/2
    M=gi*(G-(-al/6*H1-be*H3))
    return sp.simplify(-M[0,0]+M[1,1]), sp.simplify(-M[0,0]), sp.simplify(M[1,1]-M[2,2]), sp.simplify(M[1,1]-M[3,3])
H=sp.diff(a,t)/a; Hd=sp.diff(H,t); Hdd=sp.diff(H,t,2); Hddd=sp.diff(H,t,3)
def Nform(Kv,aa=a):
    Hh=sp.diff(aa,t)/aa; h1=sp.diff(Hh,t); h2=sp.diff(Hh,t,2); h3=sp.diff(Hh,t,3); k=Kv/aa**2
    Y=h1-k; Xk=Hh**2+k
    return -2*Y*(1-2*be*Xk)+al*(12*h1**2+6*Hh*h2+2*h3 -4*k*(h1-Hh**2) -4*k**2)
N1,rho1,i1,i2=frwN(a,1)
N0,rho0,_,_=frwN(a,0)
print('K=0: N - Ncl(K=0 formula) =',sp.simplify(N0-Nform(0)))
d=sp.simplify(N1-(-2*(Hd-1/a**2)*(1-2*be*(H**2+1/a**2))+al*(12*Hd**2+6*H*Hdd+2*Hddd)))
A1,A2,A3,A0=sp.symbols('A1 A2 A3 A0')
print('K=1: N - [-2Y(1-2 beta X) + alpha(12H\'^2+6HH\'\'+2H\'\'\')] =',sp.factor(sp.simplify(d.subs(sp.diff(a,t,3),A3).subs(sp.diff(a,t,2),A2).subs(sp.diff(a,t),A1).subs(a,A0))))
print('K=1: N - candidate =',sp.simplify(N1-Nform(1)),'| isotropy residuals:',i1,i2)
Nm,_,j1,j2=frwN(a,-1)
print('K=-1: N - candidate =',sp.simplify(Nm-Nform(-1)),'| isotropy residuals:',j1,j2)
# closed bounce: a = a0 cosh(c t), c^2 = 2/a0^2 (K0 = 1/a0^2 = c^2/2)
ac=sp.sqrt(2)/c*sp.cosh(c*t); T=sp.tanh(c*t); K0=c**2/2
Nc=sp.simplify(Nform(1,ac).rewrite(sp.exp))
print('closed bounce: N - (1-T^2)K0[-2+4 beta K0(1+T^2)+4 alpha K0(5-7T^2)] =',sp.simplify((Nc-(1-T**2)*K0*(-2+4*be*K0*(1+T**2)+4*al*K0*(5-7*T**2))).rewrite(sp.exp)))
Hc=sp.diff(ac,t)/ac; Hcd=sp.diff(Hc,t); kc=1/ac**2
FK=1-2*be*(Hc**2+kc)-2*al*(Hcd+2*Hc**2+kc); QK=FK-4*be*(Hcd-kc)
print('closed bounce: F - [1-c^2(beta+3alpha)-c^2(beta+alpha)T^2] =',sp.simplify((FK-(1-c**2*(be+3*al)-c**2*(be+al)*T**2)).rewrite(sp.exp)),'| Q - [F-2 beta c^2(1-T^2)] =',sp.simplify((QK-(FK-2*be*c**2*(1-T**2))).rewrite(sp.exp)))
Cc=sp.cosh(c*t)
A=c**2*(be+3*al)-1; B=c**2*(be+al)
Dc=ac**4*FK*QK
Dform=4/c**4*((A+B)*Cc**2-B)*((A+B-2*be*c**2)*Cc**2-B+2*be*c**2)*1   # a^4 F Q in cosh^2
print('closed bounce: a^4 F Q - (4/c^4)((A+B)C^2-B)((A+B)C^2-B+2 beta c^2(1-... ) form residual =',sp.simplify((Dc-4/c**4*((A+B)*Cc**2-B)*((A+B)*Cc**2-B+2*be*c**2)).rewrite(sp.exp)))
# witness W (K=0): a=cosh(ht), alpha=3/(5h^2), beta=2 alpha
h=sp.symbols('h',positive=True); aw=sp.cosh(h*t); Tw=sp.tanh(h*t); sub={al:sp.Rational(3,5)/h**2,be:sp.Rational(6,5)/h**2}
Hw=sp.diff(aw,t)/aw; Hwd=sp.diff(Hw,t)
Fw=(1-2*be*Hw**2-2*al*(Hwd+2*Hw**2)).subs(sub); Qw=(Fw-4*be*Hwd).subs(sub)
print('W: F+1/5+(18/5)T^2 =',sp.simplify((Fw+sp.Rational(1,5)+sp.Rational(18,5)*Tw**2).rewrite(sp.exp)),'| Q-(6T^2/5-5) =',sp.simplify((Qw-(sp.Rational(6,5)*Tw**2-5)).rewrite(sp.exp)),
      '| a^4FQ-(19C^2-18)(19C^2+6)/25 =',sp.simplify((aw**4*Fw*Qw-(19*aw**2-18)*(19*aw**2+6)/25).rewrite(sp.exp)))
print('W: N(K=0 formula) - h^2(1-T^2)(14/5-12T^2/5) =',sp.simplify((Nform(0,aw).subs(sub)-h**2*(1-Tw**2)*(sp.Rational(14,5)-sp.Rational(12,5)*Tw**2)).rewrite(sp.exp)))
anti=-h*(Tw/aw+sp.atan(sp.sinh(h*t)))
print('W: d/dt[-h(T/cosh+atan sinh)] - (-2H\'/a) =',sp.simplify((sp.diff(anti,t)-(-2*Hwd/aw)).rewrite(sp.exp)),'| integral =',sp.limit(anti,t,sp.oo)-sp.limit(anti,t,-sp.oo))
```
```
K=0: N - Ncl(K=0 formula) = 0
K=1: N - [-2Y(1-2 beta X) + alpha(12H'^2+6HH''+2H''')] = -4*alpha*(A0*A2 - 2*A1**2 + 1)/A0**4
K=1: N - candidate = 0 | isotropy residuals: 0 0
K=-1: N - candidate = 0 | isotropy residuals: 0 0
closed bounce: N - (1-T^2)K0[-2+4 beta K0(1+T^2)+4 alpha K0(5-7T^2)] = 0
closed bounce: F - [1-c^2(beta+3alpha)-c^2(beta+alpha)T^2] = 0 | Q - [F-2 beta c^2(1-T^2)] = 0
closed bounce: a^4 F Q - (4/c^4)((A+B)C^2-B)((A+B)C^2-B+2 beta c^2(1-... ) form residual = 0
W: F+1/5+(18/5)T^2 = 0 | Q-(6T^2/5-5) = 0 | a^4FQ-(19C^2-18)(19C^2+6)/25 = 0
W: N(K=0 formula) - h^2(1-T^2)(14/5-12T^2/5) = 0
W: d/dt[-h(T/cosh+atan sinh)] - (-2H'/a) = 0 | integral = -pi*h
```
**Run C** (non-local solver, all k; flat validation):
```python
import numpy as np, math, time
T0=time.time(); GE=0.5772156649015329
def solve(bg,gam,m,k,eta0,eta1,n,delta=0.3,data=None):
    # (a^2 F g')' + k^2 a^2 Q g = 6 gam { ln(m a) f - (1/2) L_k[f] + 2 Hc v' + Hc' (v - 2 k^2 g) } + J
    # v = g''+k^2 g, f = v''+k^2 v, w = v''.  -(1/2)L_k[f](eta) = Re{ e^{ik eta} int_0^inf (ln tau+GE) phi'(eta-tau) dtau }, phi = e^{-ik eta} f
    # f = 0 before eta0; source J = sin^2(pi (eta-eta0)/delta) on [eta0, eta0+delta]; phi piecewise linear, w piecewise linear
    d=(eta1-eta0)/n; nn=np.arange(0,n+2); tk=nn*d; Jc=np.where(tk>0,tk*np.log(np.maximum(tk,1e-300))-tk+GE*tk,0.0); I=np.diff(Jc)   # I[n-1]=int_{(n-1)d}^{nd}
    g=np.zeros(n+1);gp=np.zeros(n+1);gpp=np.zeros(n+1);v=np.zeros(n+1);vp=np.zeros(n+1);w=np.zeros(n+1);phi=np.zeros(n+1,complex);sphi=np.zeros(n+1,complex)
    den=1+k*k*d*d/6
    for i in range(1,n+1):
        e=eta0+i*d; A2F,dA2F,A2QF,lna,Hc,dHc=bg(e)
        ph=np.exp(1j*k*e)
        hist=(ph*(-phi[i-1]*I[0]/d+(np.dot(sphi[1:i],I[i-1:0:-1]) if i>1 else 0.0))).real
        Js=math.sin(math.pi*(e-eta0)/delta)**2 if e-eta0<delta else 0.0
        def res(wi):
            vpi=vp[i-1]+d*(w[i-1]+wi)/2; vi=v[i-1]+d*vp[i-1]+d*d*(2*w[i-1]+wi)/6
            gi=(g[i-1]+d*gp[i-1]+d*d*(2*gpp[i-1]+vi)/6)/den; gppi=vi-k*k*gi; gpi=gp[i-1]+d*(gpp[i-1]+gppi)/2
            fi=wi+k*k*vi
            R=A2F*vi+dA2F*gpi+k*k*A2QF*gi-6*gam*((math.log(m)+lna+I[0]/d)*fi+hist+2*Hc*vpi+dHc*(vi-2*k*k*gi))-Js
            return R,(gi,gpi,gppi,vi,vpi,fi)
        R0,_=res(0.0); R1,_=res(1.0); wi=-R0/(R1-R0); _,(g[i],gp[i],gpp[i],v[i],vp[i],fi)=res(wi); w[i]=wi
        phi[i]=np.exp(-1j*k*e)*fi; sphi[i]=(phi[i]-phi[i-1])/d
    return d,g,gp
flat=lambda e:(1.0,0.0,0.0,0.0,0.0,0.0)
def cosh_bg(e):   # a=1/cos eta, beta=1, alpha=1/2: a^2F=-3tan^2, a^2(Q-F)=-4
    c=math.cos(e); t=math.tan(e); return (-3*t*t,-6*t/(c*c),-4.0,-math.log(c),t,1/(c*c))
def W_bg(e):      # a=1/cos eta, alpha=3/5, beta=6/5: a^2F=-(1/5)/cos^2-(18/5)tan^2, a^2(Q-F)=-24/5
    c=math.cos(e); t=math.tan(e); return (-0.2/(c*c)-3.6*t*t,-7.6*t/(c*c),-4.8,-math.log(c),t,1/(c*c))
# flat validation: growth rate sqrt(z-k^2), z = real root of 1+3 gam z ln(z/m^2)=0 (gam=1/3,m=3: z=2.816780^2)
for k in (0.0,1.0,2.0):
    out=[]
    for n in (1500,3000):
        d,g,gp=solve(flat,1/3,3.0,k,0.0,6.0,n); i1=int(4.0/d); i2=n
        out.append(math.log(abs(g[i2]/g[i1]))/(6.0-4.0))
    print('flat k=%g: growth rate of g on [4,6] = %.4f (n=1500), %.4f (n=3000) ; dispersion sqrt(z-k^2) = %.4f'%(k,out[0],out[1],math.sqrt(2.816779897062585**2-k*k)))
print('  %.0fs'%(time.time()-T0))
```
Drivers (condensed; loops and print statements omitted): cosh/W late-time runs `solve(bg, γ, m, k, -1.2, 1.566, n)` with n = 10000, 20000 (cosh) and 6000, 12000 (W), q := ln|g′(1.566)/g′(1.5)| / ln(a(1.566)/a(1.5)); threshold scan n = 8000; switch-on scan step 2.5·10⁻⁴; U: t(η) tabulated by the trapezoid rule on 200001 points of t ∈ [−15, 4] and interpolated to the uniform η grid, coefficients a²F, a³(2HF + Ḟ), −91.2a²(1−T²), ln a, aH, a²(H² + Ḣ), γ = 38/3, n = 6000, 12000, q on t ∈ [2.5, 4]. The cosh run hit the 120 s cap before the last line (m = 1, k = 30), which is therefore missing.
```
flat k=0: growth rate of g on [4,6] = 2.8193 (n=1500), 2.8191 (n=3000) ; dispersion sqrt(z-k^2) = 2.8168
flat k=1: growth rate of g on [4,6] = 2.6339 (n=1500), 2.6338 (n=3000) ; dispersion sqrt(z-k^2) = 2.6333
flat k=2: growth rate of g on [4,6] = 1.9841 (n=1500), 1.9841 (n=3000) ; dispersion sqrt(z-k^2) = 1.9835
  0s
cosh N=4 gam=0.333 m=0.1 k=0: g(0)=4.3467e-03 (n/2 4.3448e-03) sup|g| on [eta0,1.2]=5.438e-02 | g(1.4,1.5,1.55,1.566)=7.6449e-02 9.3159e-02 1.0647e-01 1.1419e-01 (n/2 1.1419e-01) | q=0.45 (n/2 0.45)
cosh N=4 gam=0.333 m=0.1 k=1: g(0)=3.8996e-03 (n/2 3.8981e-03) sup|g| on [eta0,1.2]=3.234e-02 | g(1.4,1.5,1.55,1.566)=4.0694e-02 4.6375e-02 5.0732e-02 5.3239e-02 (n/2 5.3240e-02) | q=0.45 (n/2 0.45)
cosh N=4 gam=0.333 m=0.1 k=3: g(0)=1.3926e-03 (n/2 1.3925e-03) sup|g| on [eta0,1.2]=3.122e-03 | g(1.4,1.5,1.55,1.566)=-2.0535e-03 -9.6594e-04 -7.6030e-05 4.3648e-04 (n/2 4.3656e-04) | q=0.45 (n/2 0.45)
cosh N=4 gam=0.333 m=0.1 k=10: g(0)=4.6132e-05 (n/2 4.6230e-05) sup|g| on [eta0,1.2]=2.135e-04 | g(1.4,1.5,1.55,1.566)=-1.8506e-04 -2.9988e-04 -2.6326e-04 -2.2732e-04 (n/2 -2.2731e-04) | q=3.11 (n/2 2.63)
cosh N=4 gam=0.333 m=0.1 k=30: g(0)=-2.0919e-06 (n/2 -2.0925e-06) sup|g| on [eta0,1.2]=4.869e-06 | g(1.4,1.5,1.55,1.566)=2.5635e-06 -3.9223e-06 6.6299e-06 9.9584e-06 (n/2 9.9584e-06) | q=0.15 (n/2 0.15)
  9s
cosh N=4 gam=0.333 m=0.3 k=0: g(0)=6.3734e-03 (n/2 6.3706e-03) sup|g| on [eta0,1.2]=9.008e-02 | g(1.4,1.5,1.55,1.566)=1.3311e-01 1.7086e-01 2.0763e-01 2.3558e-01 (n/2 2.3559e-01) | q=0.66 (n/2 0.66)
cosh N=4 gam=0.333 m=0.3 k=1: g(0)=5.7302e-03 (n/2 5.7279e-03) sup|g| on [eta0,1.2]=5.446e-02 | g(1.4,1.5,1.55,1.566)=7.2370e-02 8.6969e-02 1.0091e-01 1.1148e-01 (n/2 1.1149e-01) | q=0.65 (n/2 0.66)
cosh N=4 gam=0.333 m=0.3 k=3: g(0)=2.1056e-03 (n/2 2.1054e-03) sup|g| on [eta0,1.2]=5.074e-03 | g(1.4,1.5,1.55,1.566)=-4.0026e-03 -2.4774e-03 -9.5391e-04 1.9090e-04 (n/2 1.9128e-04) | q=0.65 (n/2 0.65)
cosh N=4 gam=0.333 m=0.3 k=10: g(0)=7.0635e-05 (n/2 7.0763e-05) sup|g| on [eta0,1.2]=3.120e-04 | g(1.4,1.5,1.55,1.566)=-2.5107e-04 -4.9008e-04 -5.0248e-04 -4.8577e-04 (n/2 -4.8576e-04) | q=0.22 (n/2 0.22)
cosh N=4 gam=0.333 m=0.3 k=30: g(0)=-2.7893e-06 (n/2 -2.7895e-06) sup|g| on [eta0,1.2]=6.688e-06 | g(1.4,1.5,1.55,1.566)=4.1987e-06 -6.5611e-06 9.7608e-06 1.7452e-05 (n/2 1.7453e-05) | q=0.45 (n/2 0.46)
  65s
cosh N=4 gam=0.333 m=1 k=0: g(0)=1.2544e-02 (n/2 1.2538e-02) sup|g| on [eta0,1.2]=2.587e-01 | g(1.4,1.5,1.55,1.566)=4.5907e-01 7.3013e-01 1.2016e+00 1.9620e+00 (n/2 1.9630e+00) | q=1.22 (n/2 1.22)
cosh N=4 gam=0.333 m=1 k=1: g(0)=1.1337e-02 (n/2 1.1332e-02) sup|g| on [eta0,1.2]=1.646e-01 | g(1.4,1.5,1.55,1.566)=2.6819e-01 4.0526e-01 6.4326e-01 1.0273e+00 (n/2 1.0278e+00) | q=1.22 (n/2 1.22)
cosh N=4 gam=0.333 m=1 k=3: g(0)=4.4565e-03 (n/2 4.4558e-03) sup|g| on [eta0,1.2]=1.312e-02 | g(1.4,1.5,1.55,1.566)=-1.6217e-02 -1.8533e-02 -2.2597e-02 -2.9335e-02 (n/2 -2.9343e-02) | q=1.24 (n/2 1.24)
cosh N=4 gam=0.333 m=1 k=10: g(0)=1.4516e-04 (n/2 1.4534e-04) sup|g| on [eta0,1.2]=5.995e-04 | g(1.4,1.5,1.55,1.566)=-3.1661e-04 -1.1832e-03 -2.0237e-03 -3.2919e-03 (n/2 -3.2935e-03) | q=1.12 (n/2 1.13)
W N=4 gam=0.400 m=0.03 k=0: g(0)=2.6801e-03 (n/2 2.6801e-03) sup|g| on [eta0,1.2]=3.151e-02 | g(1.4,1.5,1.55,1.566)=4.3301e-02 5.1616e-02 5.7627e-02 6.0647e-02 (n/2 6.0648e-02) | q=0.35 (n/2 0.35)
W N=4 gam=0.400 m=0.03 k=1: g(0)=2.4014e-03 (n/2 2.4014e-03) sup|g| on [eta0,1.2]=1.858e-02 | g(1.4,1.5,1.55,1.566)=2.2835e-02 2.5471e-02 2.7284e-02 2.8183e-02 (n/2 2.8184e-02) | q=0.34 (n/2 0.34)
W N=4 gam=0.400 m=0.03 k=3: g(0)=8.4301e-04 (n/2 8.4301e-04) sup|g| on [eta0,1.2]=1.828e-03 | g(1.4,1.5,1.55,1.566)=-1.0865e-03 -4.3826e-04 4.2066e-05 2.8153e-04 (n/2 2.8159e-04) | q=0.35 (n/2 0.35)
W N=4 gam=0.400 m=0.03 k=10: g(0)=2.7461e-05 (n/2 2.7461e-05) sup|g| on [eta0,1.2]=1.315e-04 | g(1.4,1.5,1.55,1.566)=-1.1732e-04 -1.7297e-04 -1.4112e-04 -1.1730e-04 (n/2 -1.1729e-04) | q=0.90 (n/2 0.90)
  4s
W N=4 gam=0.400 m=0.1 k=0: g(0)=3.6276e-03 (n/2 3.6276e-03) sup|g| on [eta0,1.2]=4.566e-02 | g(1.4,1.5,1.55,1.566)=6.4405e-02 7.8767e-02 9.0418e-02 9.7258e-02 (n/2 9.7261e-02) | q=0.47 (n/2 0.47)
W N=4 gam=0.400 m=0.1 k=1: g(0)=3.2547e-03 (n/2 3.2547e-03) sup|g| on [eta0,1.2]=2.718e-02 | g(1.4,1.5,1.55,1.566)=3.4345e-02 3.9298e-02 4.3179e-02 4.5443e-02 (n/2 4.5444e-02) | q=0.46 (n/2 0.46)
W N=4 gam=0.400 m=0.1 k=3: g(0)=1.1632e-03 (n/2 1.1632e-03) sup|g| on [eta0,1.2]=2.612e-03 | g(1.4,1.5,1.55,1.566)=-1.7412e-03 -8.4177e-04 -9.5328e-05 3.3890e-04 (n/2 3.3910e-04) | q=0.46 (n/2 0.46)
W N=4 gam=0.400 m=0.1 k=10: g(0)=3.8529e-05 (n/2 3.8529e-05) sup|g| on [eta0,1.2]=1.779e-04 | g(1.4,1.5,1.55,1.566)=-1.5383e-04 -2.5089e-04 -2.2212e-04 -1.9342e-04 (n/2 -1.9341e-04) | q=1.76 (n/2 1.76)
  15s
W N=4 gam=0.400 m=0.3 k=0: g(0)=5.3219e-03 (n/2 5.3219e-03) sup|g| on [eta0,1.2]=7.586e-02 | g(1.4,1.5,1.55,1.566)=1.1268e-01 1.4549e-01 1.7821e-01 2.0350e-01 (n/2 2.0352e-01) | q=0.68 (n/2 0.68)
W N=4 gam=0.400 m=0.3 k=1: g(0)=4.7852e-03 (n/2 4.7852e-03) sup|g| on [eta0,1.2]=4.594e-02 | g(1.4,1.5,1.55,1.566)=6.1424e-02 7.4304e-02 8.6930e-02 9.6673e-02 (n/2 9.6681e-02) | q=0.68 (n/2 0.68)
W N=4 gam=0.400 m=0.3 k=3: g(0)=1.7600e-03 (n/2 1.7600e-03) sup|g| on [eta0,1.2]=4.255e-03 | g(1.4,1.5,1.55,1.566)=-3.4080e-03 -2.1701e-03 -9.1207e-04 4.7440e-05 (n/2 4.8314e-05) | q=0.67 (n/2 0.67)
W N=4 gam=0.400 m=0.3 k=10: g(0)=5.9002e-05 (n/2 5.9002e-05) sup|g| on [eta0,1.2]=2.601e-04 | g(1.4,1.5,1.55,1.566)=-2.0821e-04 -4.1028e-04 -4.2612e-04 -4.1754e-04 (n/2 -4.1754e-04) | q=0.02 (n/2 0.02)
  31s
W N=4 gam=0.400 m=1 k=0: g(0)=1.0486e-02 (n/2 1.0486e-02) sup|g| on [eta0,1.2]=2.195e-01 | g(1.4,1.5,1.55,1.566)=3.9354e-01 6.3389e-01 1.0651e+00 1.7773e+00 (n/2 1.7798e+00) | q=1.24 (n/2 1.25)
W N=4 gam=0.400 m=1 k=1: g(0)=9.4787e-03 (n/2 9.4787e-03) sup|g| on [eta0,1.2]=1.400e-01 | g(1.4,1.5,1.55,1.566)=2.3084e-01 3.5380e-01 5.7414e-01 9.3828e-01 (n/2 9.3956e-01) | q=1.24 (n/2 1.25)
W N=4 gam=0.400 m=1 k=3: g(0)=3.7308e-03 (n/2 3.7308e-03) sup|g| on [eta0,1.2]=1.099e-02 | g(1.4,1.5,1.55,1.566)=-1.3843e-02 -1.6239e-02 -2.0614e-02 -2.8012e-02 (n/2 -2.8038e-02) | q=1.26 (n/2 1.27)
W N=4 gam=0.400 m=1 k=10: g(0)=1.2126e-04 (n/2 1.2125e-04) sup|g| on [eta0,1.2]=4.995e-04 | g(1.4,1.5,1.55,1.566)=-2.5887e-04 -9.8817e-04 -1.7292e-03 -2.8835e-03 (n/2 -2.8875e-03) | q=1.16 (n/2 1.16)
  34s
cosh N=4 k=0 | m=0.4: q=0.744 ; m=0.5: q=0.826 ; m=0.6: q=0.906 ; m=0.7: q=0.985 ; m=0.8: q=1.063
cosh Dirac k=0 | m=0.4: q=0.577 ; m=0.5: q=0.651 ; m=0.6: q=0.725 ; m=0.7: q=0.800 ; m=0.8: q=0.875
W N=4 k=0 | m=0.4: q=0.765 ; m=0.5: q=0.848 ; m=0.6: q=0.928 ; m=0.7: q=1.008 ; m=0.8: q=1.087
  1s
cosh N=4 m=0.1 k=0 | eta0=-0.6: g(0)=2.736e-04 sup|g|_{<=0}=2.736e-04 g(1.566)=4.978e-02 ; eta0=-1.2: g(0)=4.346e-03 sup|g|_{<=0}=4.346e-03 g(1.566)=1.142e-01 ; eta0=-1.4: g(0)=8.070e-03 sup|g|_{<=0}=8.070e-03 g(1.566)=1.479e-01 ; eta0=-1.5: g(0)=1.083e-02 sup|g|_{<=0}=1.083e-02 g(1.566)=1.693e-01
cosh N=4 m=0.1 k=3 | eta0=-0.6: g(0)=2.244e-04 sup|g|_{<=0}=2.244e-04 g(1.566)=-4.051e-03 ; eta0=-1.2: g(0)=1.393e-03 sup|g|_{<=0}=1.393e-03 g(1.566)=4.365e-04 ; eta0=-1.4: g(0)=1.339e-03 sup|g|_{<=0}=1.500e-03 g(1.566)=3.931e-03 ; eta0=-1.5: g(0)=1.082e-03 sup|g|_{<=0}=1.578e-03 g(1.566)=5.640e-03
W N=4 m=0.1 k=0 | eta0=-0.6: g(0)=2.280e-04 sup|g|_{<=0}=2.280e-04 g(1.566)=4.225e-02 ; eta0=-1.2: g(0)=3.628e-03 sup|g|_{<=0}=3.628e-03 g(1.566)=9.726e-02 ; eta0=-1.4: g(0)=6.746e-03 sup|g|_{<=0}=6.746e-03 g(1.566)=1.262e-01 ; eta0=-1.5: g(0)=9.066e-03 sup|g|_{<=0}=9.066e-03 g(1.566)=1.448e-01
W N=4 m=0.1 k=3 | eta0=-0.6: g(0)=1.871e-04 sup|g|_{<=0}=1.871e-04 g(1.566)=-3.429e-03 ; eta0=-1.2: g(0)=1.163e-03 sup|g|_{<=0}=1.163e-03 g(1.566)=3.389e-04 ; eta0=-1.4: g(0)=1.122e-03 sup|g|_{<=0}=1.255e-03 g(1.566)=3.303e-03 ; eta0=-1.5: g(0)=9.111e-04 sup|g|_{<=0}=1.322e-03 g(1.566)=4.764e-03
  64s
U N=4 (gam=38/3) k=0 m=0.01: eta range 12.614 | g(t=0)=1.4148e-01 (n/2 1.4144e-01) sup|g|_{t<=0}=1.415e-01 | g(t=2.5)=1.9325e-01 g(t=4)=1.9898e-01 (n/2 1.9898e-01) | q=0.23 (n/2 0.23)
U N=4 (gam=38/3) k=0 m=0.03: eta range 12.614 | g(t=0)=2.0774e-01 (n/2 2.0768e-01) sup|g|_{t<=0}=2.077e-01 | g(t=2.5)=2.8747e-01 g(t=4)=2.9730e-01 (n/2 2.9730e-01) | q=0.29 (n/2 0.29)
U N=4 (gam=38/3) k=0 m=0.1: eta range 12.614 | g(t=0)=4.1211e-01 (n/2 4.1198e-01) sup|g|_{t<=0}=4.121e-01 | g(t=2.5)=5.8889e-01 g(t=4)=6.1566e-01 (n/2 6.1567e-01) | q=0.39 (n/2 0.39)
U N=4 (gam=38/3) k=0 m=0.3: eta range 12.614 | g(t=0)=1.6984e+00 (n/2 1.6977e+00) sup|g|_{t<=0}=1.698e+00 | g(t=2.5)=2.7103e+00 g(t=4)=2.9365e+00 (n/2 2.9367e+00) | q=0.58 (n/2 0.58)
U N=4 (gam=38/3) k=0 m=1: eta range 12.614 | g(t=0)=1.3942e+03 (n/2 1.3930e+03) sup|g|_{t<=0}=1.394e+03 | g(t=2.5)=5.1429e+03 g(t=4)=7.8288e+03 (n/2 7.8398e+03) | q=1.09 (n/2 1.09)
  30s
U N=4 (gam=38/3) k=1 m=0.01: eta range 12.614 | g(t=0)=-7.0376e-04 (n/2 -7.0064e-04) sup|g|_{t<=0}=2.509e-03 | g(t=2.5)=-3.3918e-03 g(t=4)=-3.5406e-03 (n/2 -3.5406e-03) | q=0.17 (n/2 0.17)
U N=4 (gam=38/3) k=1 m=0.03: eta range 12.614 | g(t=0)=-7.2451e-04 (n/2 -7.2011e-04) sup|g|_{t<=0}=3.525e-03 | g(t=2.5)=-4.7590e-03 g(t=4)=-5.0409e-03 (n/2 -5.0410e-03) | q=0.25 (n/2 0.25)
U N=4 (gam=38/3) k=1 m=0.1: eta range 12.614 | g(t=0)=-1.1486e-04 (n/2 -1.0728e-04) sup|g|_{t<=0}=6.181e-03 | g(t=2.5)=-8.0989e-03 g(t=4)=-8.9223e-03 (n/2 -8.9227e-03) | q=0.37 (n/2 0.37)
U N=4 (gam=38/3) k=1 m=0.3: eta range 12.614 | g(t=0)=8.4035e-03 (n/2 8.4186e-03) sup|g|_{t<=0}=1.596e-02 | g(t=2.5)=-1.4460e-02 g(t=4)=-1.8824e-02 (n/2 -1.8828e-02) | q=0.57 (n/2 0.57)
U N=4 (gam=38/3) k=1 m=1: eta range 12.614 | g(t=0)=-6.8972e-01 (n/2 -6.8741e-01) sup|g|_{t<=0}=2.964e+00 | g(t=2.5)=-4.4569e+00 g(t=4)=-6.6413e+00 (n/2 -6.6501e+00) | q=1.09 (n/2 1.10)
  56s
```
**Run G** (scan for a background whose shear never grows):
```python
import numpy as np, itertools
T=np.linspace(-1,1,4001); Ti=T[1:-1]
best=None; feas=[]
for hs in (0.1,0.15,0.2,0.25,0.3,0.35,0.4,0.45,0.5):
    c1=1/hs**2
    for al in np.linspace(1/(2*hs),c1/4,41)[1:-1]:
        be=(c1-4*al)/2
        for p in (0.0,0.02,0.05,0.1,0.2,0.3,0.5,0.8,1.2,2.0,3.0):
            q=p+hs; H=p+q*T
            F=1-c1*H**2-2*al*q*(1-T**2)
            dF=-2*c1*q*H+4*al*q*T
            Sig=3*H*F+(1-T**2)*dF                    # (a^3 F)'/a^3
            n=-2+4*be*H**2+al*(12*q-4-12*p*T+(12-24*q)*T**2)     # N = q (1-T^2) n
            Q=F-4*be*q*(1-T**2)
            dFQ=dF*Q+F*(dF+8*be*q*T)                 # d(FQ)/dT
            D=4*H*F*Q+(1-T**2)*dFQ                   # (a^4 F Q)'/a^4
            m1=F[1:].max(); m2=Sig.max(); m3=n.min(); m4=D.min(); m5=(F*Q)[1:].min()
            score=min(-m1*0,-m2,m3)
            ok=(F[1:-1].max()<0) and (m2<=1e-12) and (m3>=-1e-12)
            if ok: feas.append((hs,al,be,p,q,F[1:].max(),m2,m3,m4,m5))
            if best is None or score>best[0]: best=(score,hs,al,be,p,q,m1,m2,m3,m4)
print('feasible count',len(feas))
for f in feas[:40]: print('h*=%.2f alpha=%.4f beta=%.4f p=%.2f q=%.2f | max F on (-1,1]=%.3e max Sigma=%.3e min n=%.3e | min (a^4FQ)\'/a^4=%.3e min FQ=%.3e'%f)
print('best',best)
import collections
by=collections.defaultdict(list)
for f in feas:
    if f[8]>=-1e-9 and f[9]>0: by[f[0]].append(f[1]/f[2])
print('SUMMARY (all of: F<0, Sigma<=0, n>=0, (a^4FQ)\'>=0, FQ>0): h* -> count, range of delta=alpha/beta')
for hs in sorted(by): print('  h*=%.2f: %d, delta in [%.3f, %.3f]'%(hs,len(by[hs]),min(by[hs]),max(by[hs])))
print('  total with all five:',sum(len(v) for v in by.values()),'of',len(feas))
```
```
feasible count 730
h*=0.10 alpha=5.5000 beta=39.0000 p=0.20 q=0.30 | max F on (-1,1]=-3.014e-04 max Sigma=1.998e-16 min n=1.852e+00 | min (a^4FQ)'/a^4=-1.775e-31 min FQ=1.419e-05
... (40 lines of this form printed) ...
SUMMARY (all of: F<0, Sigma<=0, n>=0, (a^4FQ)'>=0, FQ>0): h* -> count, range of delta=alpha/beta
  h*=0.10: 162, delta in [0.141, 2.278]
  h*=0.15: 156, delta in [0.233, 2.097]
  h*=0.20: 153, delta in [0.355, 3.204]
  h*=0.25: 124, delta in [0.526, 3.944]
  h*=0.30: 67, delta in [0.782, 2.278]
  h*=0.35: 56, delta in [1.209, 66.167]
  h*=0.40: 12, delta in [2.064, 99.500]
  total with all five: 730 of 730
```
**Run H** (U, exact):
```python
import sympy as sp
t=sp.symbols('t',real=True); h=sp.symbols('h',positive=True); T=sp.symbols('T',real=True)
al=6/h**2; be=38/h**2
Th=sp.tanh(h*t)
H=h*(sp.Rational(1,2)+sp.Rational(3,5)*Th); a=sp.exp(h*t/2+sp.Rational(3,5)*sp.log(sp.cosh(h*t)))
toT=lambda e: sp.factor(sp.simplify(sp.expand(e.rewrite(sp.tanh)).subs(Th,T)))
print('a\'/a - H =',sp.simplify(sp.diff(a,t)/a-H))
Hd=sp.diff(H,t); Hdd=sp.diff(H,t,2); Hddd=sp.diff(H,t,3)
F=1-2*be*H**2-2*al*(Hd+2*H**2); Q=F-4*be*Hd
N=-2*Hd*(1-2*be*H**2)+al*(12*Hd**2+6*H*Hdd+2*Hddd)
sub=lambda e: sp.factor(sp.simplify(e.subs(Th,T)))
Fp=sub(F); Qp=sub(Q); Np=sub(N); Hdp=sub(Hd)
print('F =',Fp,'| Q =',Qp); print('N =',Np,'| H\' =',Hdp)
# time derivatives of functions of T: d/dt = h (1-T^2) d/dT
dt=lambda e: h*(1-T**2)*sp.diff(e,T)
Hp=h*(sp.Rational(1,2)+sp.Rational(3,5)*T)
Sig=sp.factor(3*Hp*Fp+dt(Fp)); print('(a^3F)\'/a^3 =',Sig)
D=sp.factor(4*Hp*Fp*Qp+dt(Fp*Qp)); print('(a^4FQ)\'/a^4 =',D)
FQ=sp.expand(Fp*Qp); print('FQ expanded =',FQ)
cub=sp.Poly(sp.cancel(D/(h*(T+1)**2)),T); print('cubic factor of D/(h (1+T)^2):',cub.all_coeffs(), '| values at -1,1:',cub.eval(-1),cub.eval(1),'| real roots:',[sp.N(r,6) for r in sp.Poly(cub,T).real_roots()])
quad=sp.Poly(sp.cancel(Sig/(h*(T+1))),T); print('quadratic factor of Sigma/(h(1+T)):',quad.all_coeffs(),'| roots:',[sp.N(r,6) for r in quad.real_roots()])
nq=sp.Poly(sp.cancel(Np/(h**2*(1-T**2))),T); print('N/(h^2(1-T^2)) =',nq.all_coeffs(),'| discriminant:',sp.discriminant(nq.as_expr(),T))
# ANEC integral  int -2 H'/a dt  (numerical, h=1)
import mpmath as mp
f=lambda x: -2*0.6*(1-mp.tanh(x)**2)/mp.exp(x/2+0.6*mp.log(mp.cosh(x)))
print('ANEC integral (h=1) =',mp.quad(f,[-mp.inf,-20,0,20,mp.inf]),'| conformal-time range int dt/a =',mp.quad(lambda x:1/mp.exp(x/2+0.6*mp.log(mp.cosh(x))),[-mp.inf,-50,0,20,mp.inf]))
```
```
a'/a - H = 0
F = -12*(T + 1)*(12*T + 13)/5 | Q = 12*(T + 1)*(26*T - 51)/5
N = -36*h**2*(T - 1)*(T + 1)*(84*T**2 + 115*T + 115)/125 | H' = -3*h**2*(T - 1)*(T + 1)/5
(a^3F)'/a^3 = 6*h*(T + 1)*(24*T**2 - 404*T - 445)/25
(a^4FQ)'/a^4 = 288*h*(T + 1)**2*(1248*T**3 - 3531*T**2 + 1843*T + 7315)/125
FQ expanded = -44928*T**4/25 - 2016*T**3 + 129456*T**2/25 + 9216*T + 95472/25
cubic factor of D/(h (1+T)^2): [359424/125, -1016928/125, 530784/125, 421344/25] | values at -1,1: 199584/125 15840 | real roots: [-1.05315]
quadratic factor of Sigma/(h(1+T)): [144/25, -2424/25, -534/5] | roots: [-1.03754, 17.8709]
N/(h^2(1-T^2)) = [3024/125, 828/25, 828/25] | discriminant: -6587568/3125
ANEC integral (h=1) = -2.20182368563854 | conformal-time range int dt/a = 16.0132631682803
```
**Run J** (VerLit's α = 0 bounce):
```python
import sympy as sp
a,be,cr,H=sp.symbols('a beta c_r H',positive=True)
# alpha=0, K=+1, radiation: constraint 3X-3 beta X^2 = 3 c_r/a^4 (X=H^2+1/a^2), + branch
w=sp.sqrt(1-4*be*cr/a**4); X=(1+w)/(2*be)
print('constraint X - beta X^2 - c_r/a^4 =',sp.simplify(X-be*X**2-cr/a**4))
# Y = H' - 1/a^2 from d/dt of the constraint: X' = 2 H Y, (c_r/a^4)' = -4 H c_r/a^4
Y=sp.symbols('Y'); Ysol=sp.solve(sp.Eq(2*H*Y*(1-2*be*X),-4*H*cr/a**4),Y)[0]
print('Y - 2 c_r/(a^4 w) =',sp.simplify(Ysol-2*cr/(a**4*w)))
F=1-2*be*X; Q=F-4*be*Ysol
print('F + w =',sp.simplify(F+w),'| a^4 F Q - (a^4 + 4 beta c_r) =',sp.simplify(a**4*F*Q-(a**4+4*be*cr)))
print('bounce a0^2 = beta + c_r: a0^2 X(a0) - 1 =',sp.simplify((a**2*X-1).subs(a,sp.sqrt(be+cr)).subs({be:sp.Rational(3,2),cr:sp.Rational(1,2)})),'(beta=3/2,c_r=1/2);  w(a0) =',sp.simplify(w.subs(a,sp.sqrt(be+cr)).subs({be:sp.Rational(3,2),cr:sp.Rational(1,2)})),'= (beta-c_r)/(beta+c_r)')
```
```
constraint X - beta X^2 - c_r/a^4 = 0
Y - 2 c_r/(a^4 w) = 0
F + w = 0 | a^4 F Q - (a^4 + 4 beta c_r) = 0
bounce a0^2 = beta + c_r: a0^2 X(a0) - 1 = 0 (beta=3/2,c_r=1/2);  w(a0) = 1/2 = (beta-c_r)/(beta+c_r)
```
**Run K** (U, non-local, dependence on the switch-on time t₀; driver: `table(t0, 4.0, n)`, n = η-range/1.2·10⁻³, `solve(bg, 38/3, m, k, 0, eta1, n)`, printed: g and ġ = g′/a at the end of the source and at t = −20, −10, −5, 0, 2, 4 (those later than the source), sup|g|, sup|ġ|; 5 s):
```
U m=0.03 k=0 t0=-5 (eta range 6.80, n=5669): source ends t=-4.68 g=2.420e-07 gdot=3.879e-06 | g at later t: 1.661e-02 3.028e-02 3.370e-02 | gdot: 9.98e-03 3.36e-03 | sup|g|=3.370e-02 sup|gdot| after source=9.986e-03
U m=0.03 k=0 t0=-10 (eta range 10.42, n=8684): source ends t=-9.48 g=2.617e-07 gdot=2.604e-06 | g at later t: 4.165e-03 9.449e-02 1.373e-01 1.473e-01 | gdot: 3.57e-03 3.40e-02 9.86e-03 | sup|g|=1.473e-01 sup|gdot| after source=3.521e-02
U m=0.03 k=0 t0=-20 (eta range 13.95, n=11621): source ends t=-18.64 g=3.111e-07 gdot=1.245e-06 | g at later t: 4.743e-03 4.892e-02 3.198e-01 4.179e-01 4.400e-01 | gdot: 2.52e-03 2.05e-02 8.12e-02 2.19e-02 | sup|g|=4.400e-01 sup|gdot| after source=8.699e-02
U m=0.03 k=0 t0=-30 (eta range 15.24, n=12701): source ends t=-26.65 g=3.756e-07 gdot=6.772e-07 | g at later t: 1.804e-04 1.587e-02 9.591e-02 4.825e-01 6.125e-01 6.416e-01 | gdot: 1.03e-04 5.98e-03 3.32e-02 1.09e-01 2.88e-02 | sup|g|=6.416e-01 sup|gdot| after source=1.182e-01
U m=0.03 k=1 t0=-5 (eta range 6.80, n=5669): source ends t=-4.68 g=2.410e-07 gdot=3.857e-06 | g at later t: -1.140e-03 -1.988e-03 -2.001e-03 | gdot: -1.32e-03 -3.03e-05 | sup|g|=2.001e-03 sup|gdot| after source=1.664e-03
U m=0.03 k=1 t0=-10 (eta range 10.42, n=8684): source ends t=-9.48 g=2.607e-07 gdot=2.589e-06 | g at later t: 1.006e-03 2.771e-03 2.881e-03 2.583e-03 | gdot: -1.35e-04 1.55e-03 -2.73e-04 | sup|g|=3.230e-03 sup|gdot| after source=3.323e-03
U m=0.03 k=1 t0=-20 (eta range 13.95, n=11621): source ends t=-18.64 g=3.099e-07 gdot=1.238e-06 | g at later t: 1.278e-03 -2.259e-03 -5.165e-03 -3.297e-03 -2.442e-03 | gdot: -2.92e-05 1.20e-03 -8.66e-04 8.28e-04 | sup|g|=5.240e-03 sup|gdot| after source=5.818e-03
U m=0.03 k=1 t0=-30 (eta range 15.24, n=12701): source ends t=-26.65 g=3.741e-07 gdot=6.733e-07 | g at later t: 1.586e-04 1.570e-06 1.416e-03 -2.166e-03 5.044e-03 6.338e-03 | gdot: 8.37e-05 -1.18e-03 3.50e-03 6.16e-03 1.34e-03 | sup|g|=6.338e-03 sup|gdot| after source=6.494e-03
  1s
U m=0.1 k=0 t0=-5 (eta range 6.80, n=5669): source ends t=-4.68 g=2.978e-07 gdot=4.814e-06 | g at later t: 2.574e-02 4.902e-02 5.599e-02 | gdot: 1.62e-02 6.29e-03 | sup|g|=5.599e-02 sup|gdot| after source=1.616e-02
U m=0.1 k=0 t0=-10 (eta range 10.42, n=8684): source ends t=-9.48 g=3.282e-07 gdot=3.298e-06 | g at later t: 6.452e-03 1.675e-01 2.513e-01 2.746e-01 | gdot: 5.73e-03 6.37e-02 2.12e-02 | sup|g|=2.746e-01 sup|gdot| after source=6.526e-02
U m=0.1 k=0 t0=-20 (eta range 13.95, n=11621): source ends t=-18.64 g=4.093e-07 gdot=1.661e-06 | g at later t: 8.346e-03 9.677e-02 6.996e-01 9.366e-01 1.000e+00 | gdot: 4.65e-03 4.27e-02 1.88e-01 5.81e-02 | sup|g|=1.000e+00 sup|gdot| after source=1.994e-01
U m=0.1 k=0 t0=-30 (eta range 15.24, n=12701): source ends t=-26.65 g=5.278e-07 gdot=9.699e-07 | g at later t: 3.093e-04 3.409e-02 2.263e-01 1.234e+00 1.599e+00 1.696e+00 | gdot: 1.85e-04 1.35e-02 8.23e-02 2.94e-01 8.86e-02 | sup|g|=1.696e+00 sup|gdot| after source=3.152e-01
U m=0.1 k=1 t0=-5 (eta range 6.80, n=5669): source ends t=-4.68 g=2.966e-07 gdot=4.786e-06 | g at later t: -1.571e-03 -3.160e-03 -3.299e-03 | gdot: -2.12e-03 -1.51e-04 | sup|g|=3.299e-03 sup|gdot| after source=2.499e-03
U m=0.1 k=1 t0=-10 (eta range 10.42, n=8684): source ends t=-9.48 g=3.269e-07 gdot=3.279e-06 | g at later t: 1.644e-03 4.205e-03 5.168e-03 4.835e-03 | gdot: -6.37e-05 3.05e-03 -2.69e-04 | sup|g|=5.389e-03 sup|gdot| after source=5.375e-03
U m=0.1 k=1 t0=-20 (eta range 13.95, n=11621): source ends t=-18.64 g=4.077e-07 gdot=1.652e-06 | g at later t: 2.410e-03 -4.607e-03 -9.316e-03 -7.785e-03 -6.375e-03 | gdot: 1.19e-04 1.49e-03 -3.36e-03 1.25e-03 | sup|g|=9.953e-03 sup|gdot| after source=1.091e-02
U m=0.1 k=1 t0=-30 (eta range 15.24, n=12701): source ends t=-26.65 g=5.257e-07 gdot=9.644e-07 | g at later t: 2.732e-04 8.104e-04 1.431e-03 -7.457e-03 8.444e-03 1.220e-02 | gdot: 1.52e-04 -2.35e-03 7.70e-03 1.18e-02 3.53e-03 | sup|g|=1.340e-02 sup|gdot| after source=1.441e-02
  3s
U m=0.3 k=0 t0=-5 (eta range 6.80, n=5669): source ends t=-4.68 g=3.768e-07 gdot=6.164e-06 | g at later t: 4.955e-02 1.044e-01 1.274e-01 | gdot: 3.42e-02 1.77e-02 | sup|g|=1.274e-01 sup|gdot| after source=3.443e-02
U m=0.3 k=0 t0=-10 (eta range 10.42, n=8684): source ends t=-9.48 g=4.266e-07 gdot=4.349e-06 | g at later t: 1.242e-02 4.638e-01 7.627e-01 8.801e-01 | gdot: 1.19e-02 2.05e-01 9.10e-02 | sup|g|=8.801e-01 sup|gdot| after source=2.058e-01
U m=0.3 k=0 t0=-20 (eta range 13.95, n=11621): source ends t=-18.64 g=5.733e-07 gdot=2.379e-06 | g at later t: 2.261e-02 3.952e-01 4.463e+00 6.606e+00 7.424e+00 | gdot: 1.43e-02 2.09e-01 1.53e+00 6.36e-01 | sup|g|=7.424e+00 sup|gdot| after source=1.558e+00
U m=0.3 k=0 t0=-30 (eta range 15.24, n=12701): source ends t=-26.65 g=8.306e-07 gdot=1.580e-06 | g at later t: 7.772e-04 1.998e-01 2.192e+00 2.033e+01 2.945e+01 3.291e+01 | gdot: 5.24e-04 9.83e-02 1.03e+00 6.56e+00 2.69e+00 | sup|g|=3.291e+01 sup|gdot| after source=6.712e+00
U m=0.3 k=1 t0=-5 (eta range 6.80, n=5669): source ends t=-4.68 g=3.754e-07 gdot=6.129e-06 | g at later t: -2.144e-03 -6.186e-03 -7.155e-03 | gdot: -4.12e-03 -7.85e-04 | sup|g|=7.155e-03 sup|gdot| after source=4.419e-03
U m=0.3 k=1 t0=-10 (eta range 10.42, n=8684): source ends t=-9.48 g=4.249e-07 gdot=4.324e-06 | g at later t: 3.516e-03 6.519e-03 1.286e-02 1.376e-02 | gdot: 5.54e-04 8.64e-03 7.62e-04 | sup|g|=1.376e-02 sup|gdot| after source=1.105e-02
U m=0.3 k=1 t0=-20 (eta range 13.95, n=11621): source ends t=-18.64 g=5.710e-07 gdot=2.365e-06 | g at later t: 7.686e-03 -1.570e-02 -1.676e-02 -3.525e-02 -3.793e-02 | gdot: 1.80e-03 -3.81e-03 -2.52e-02 -2.26e-03 | sup|g|=3.793e-02 sup|gdot| after source=3.257e-02
U m=0.3 k=1 t0=-30 (eta range 15.24, n=12701): source ends t=-26.65 g=8.274e-07 gdot=1.571e-06 | g at later t: 6.937e-04 2.414e-02 -3.607e-02 -8.084e-02 -5.301e-02 -3.503e-02 | gdot: 4.41e-04 -4.99e-03 2.45e-02 -1.36e-02 1.41e-02 | sup|g|=8.209e-02 sup|gdot| after source=9.058e-02
  5s
```
**Run L** (flat-space roots for U's γ):
```python
import mpmath as mp
g=mp.mpf(38)/3
for m in (0.03,0.1,0.3,1.0):
    f=lambda s: 1+6*g*s**2*mp.log(s/m)
    roots=set()
    for re in (0.01,0.05,0.1,0.2,0.3,0.5,1.0):
        for im in (0.0,0.05,0.1,0.2,0.5):
            try:
                r=mp.findroot(f,mp.mpc(re,im))
                if abs(f(r))<1e-12 and r.real>1e-6: roots.add((round(float(r.real),4),round(abs(float(r.imag)),4)))
            except Exception: pass
    print('gamma=38/3 m=%g: roots (Re s, |Im s|) with Re s>0 of 1+6 gamma s^2 log(s/m)=0:'%m,sorted(roots))
```
```
gamma=38/3 m=0.03: roots (Re s, |Im s|) with Re s>0 of 1+6 gamma s^2 log(s/m)=0: [(0.0358, 0.0832)]
gamma=38/3 m=0.1: roots (Re s, |Im s|) with Re s>0 of 1+6 gamma s^2 log(s/m)=0: [(0.0759, 0.0934)]
gamma=38/3 m=0.3: roots (Re s, |Im s|) with Re s>0 of 1+6 gamma s^2 log(s/m)=0: [(0.1196, 0.0), (0.2377, 0.0)]
gamma=38/3 m=1: roots (Re s, |Im s|) with Re s>0 of 1+6 gamma s^2 log(s/m)=0: [(0.0704, 0.0), (0.9866, 0.0)]
```
