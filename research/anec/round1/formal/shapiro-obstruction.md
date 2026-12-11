# formal/shapiro-obstruction.md — task #35: logarithmic-obstruction kernel of the first-order lane

## 0. Status
**Formally proved.** Project `shapiro-obstruction`; `proof_submit_lemma` → `accepted: true`, stage `proved`, axioms `[propext, Classical.choice, Quot.sound]`; `proof_verify` (plain, verification id 4) → `status: accepted`, `exit_code: 0`, kernels `nanoda` and `lean-default` ("Your solution is okay!"). Statement audited by Referee before locking: **SOUND** (board post #68), locked verbatim.
- Challenge.lean sha256 `d5e7ce584f176619175898f4f835ece8a72f70ad6d7047d8441aa009e8938f38`; src/Main.lean sha256 `a89674f959a8c64b5f99eae3bccb1aa8059723d6d226d8392ad7026023b6664f` (171 lines; too long to reproduce here under the 150-line rule; read it with `proof_status(project_id="shapiro-obstruction", file="src/Main.lean")`; §4 gives every declaration's statement and the proof route).
- This is terminal state (a) of decision 6 for the target as stated. It is the compact-support form; the log-moment form of Theorem 2 is not formalised (§6).

## 1. Lean statement (Challenge.lean, verbatim)
```lean
import Mathlib

open MeasureTheory InnerProductSpace
open scoped Laplacian

/-- Logarithmic (two-dimensional Newtonian) potential of a profile `E`, with the sign of the
first-order Shapiro delay: `D = -(E ∗ log|·|)`. -/
noncomputable def Shapiro.delay (E : EuclideanSpace ℝ (Fin 2) → ℝ)
    (y : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  -∫ x, E x * Real.log ‖y - x‖

theorem shapiro_obstruction :
    (∀ (D : EuclideanSpace ℝ (Fin 2) → ℝ) (x0 : EuclideanSpace ℝ (Fin 2)),
        ContDiff ℝ 2 D →
        (∀ x, D x0 + fderiv ℝ D x0 (x - x0) ≤ D x) →
        (∀ w, 0 ≤ iteratedFDeriv ℝ 2 D x0 ![w, w]) ∧ 0 ≤ Δ D x0) ∧
    (∀ (E : EuclideanSpace ℝ (Fin 2) → ℝ) (R0 : ℝ),
        Integrable E → (∀ x, R0 < ‖x‖ → E x = 0) → 0 < ∫ x, E x →
        ∀ (x0 : EuclideanSpace ℝ (Fin 2)) (ℓ : EuclideanSpace ℝ (Fin 2) →L[ℝ] ℝ),
          ∃ b, Shapiro.delay E (x0 + b) < Shapiro.delay E x0 + ℓ b) := by
  sorry
```

## 2. Plain-English reading
1. **Tangent-plane support forces the sign.** If a C² function D on the plane lies on or above its tangent plane at x0, then its Hessian at x0 is positive semidefinite and its Laplacian there is ≥ 0. (`Δ` is Mathlib's Laplacian; Referee checked it equals Σᵢ ∂ᵢ∂ᵢD via `laplacian_eq_iteratedFDeriv_orthonormalBasis`.)
2. **Positive total charge forbids support points.** Let E be an integrable profile on the plane, of either sign, vanishing outside a disc, with total Q = ∫E > 0, and D = −(E ∗ log|·|). Then for every base point x0 and every linear functional ℓ (in particular ℓ = ∇D(x0)) there is a displacement b with D(x0+b) < D(x0) + ℓ(b). No affine function touches D from below anywhere.

## 3. What it certifies, and what it does not
- **Certifies (firstorder.md Corollary 1):** on a null line the delay potential must satisfy the tangent-plane condition, so Hess_⊥D ≥ 0 and the first-order ANEC integral `∫R⁽¹⁾_vv dv = −½∇²_⊥D` is ≤ 0. Part 1 is exactly the step "support point ⇒ sign".
- **Certifies (kernel of firstorder.md Theorem 2):** with D = −8G(E∗ln) + affine and Q > 0, the quantity `Δ(x0,b) = D(x0) + ∇D(x0)·b − D(x0+b)` is positive for some b at every x0. The quantifier over all ℓ absorbs the affine ambiguity; the factor 8G > 0 is immaterial. That is the step "positive total null momentum ⇒ the hypothesis Δ > 0 of Theorem 1′ holds at every line", i.e. no achronal null line at first order once Theorem 1′ is granted. E may be negative somewhere, so a node with negative column energy at x0 (the Flanagan–Wald situation locally) is covered.
- **Does NOT certify:** (i) Theorem 1′ itself, the geodesic perturbation argument that Δ > 0 makes the family chronal (proved by hand in firstorder.md, audited in verify-firstorder2.md, not formalised); (ii) that the delay potential of an actual first-order metric equals −8G(E∗ln) + affine (linearised Einstein equation plus the harmonic-polynomial argument of verify-firstorder2.md §2); (iii) that Flanagan–Wald's solutions satisfy the hypotheses (F′), (J) (still INFERENCE); (iv) profiles without compact support: FW's Ī has a −|x_T|⁻⁴ tail and is **outside** this theorem; (v) anything at second order.
- Physics enters only as the definition `Shapiro.delay` and the hypotheses; no `axiom` is used.

## 4. Structure of the proof (src/Main.lean)
```lean
theorem Shapiro.second_deriv_nonneg_of_nonneg {ψ ψ' : ℝ → ℝ} {a : ℝ}
    (hψ : ∀ t, HasDerivAt ψ (ψ' t) t) (h0 : ψ 0 = 0) (h0' : ψ' 0 = 0)
    (hpos : ∀ t, 0 ≤ ψ t) (ha : HasDerivAt ψ' a 0) : 0 ≤ a
theorem Shapiro.hessian_nonneg {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (D : F → ℝ) (x0 : F) (hD : ContDiff ℝ 2 D)
    (hsupp : ∀ x, D x0 + fderiv ℝ D x0 (x - x0) ≤ D x) (w : F) :
    0 ≤ iteratedFDeriv ℝ 2 D x0 ![w, w]
theorem Shapiro.delay_le {E : EuclideanSpace ℝ (Fin 2) → ℝ} {R : ℝ} (hR : 0 ≤ R) (hE : Integrable E)
    (hsupp : ∀ x, R < ‖x‖ → E x = 0) (y : EuclideanSpace ℝ (Fin 2)) (hy : 2 * R + 1 ≤ ‖y‖) :
    delay E y ≤ -(∫ x, E x) * Real.log ‖y‖ + (∫ x, |E x|) * Real.log 2
```
- `second_deriv_nonneg_of_nonneg`: if a < 0 the slope of ψ′ at 0 is eventually negative, so ψ′ < 0 on (0, δ), ψ is strictly decreasing on [0, δ/2] (`strictAntiOn_of_deriv_neg`) and ψ(δ/2) < 0.
- `hessian_nonneg` (any real normed space): apply the previous lemma to ψ(t) = D(x0 + t w) − D(x0) − t·D′(x0)w, whose second derivative at 0 is `iteratedFDeriv ℝ 2 D x0 ![w, w]` (`iteratedFDeriv_two_apply`). The Laplacian bound sums this over `EuclideanSpace.basisFun`.
- `delay_le`: for ‖x‖ ≤ R and ‖y‖ ≥ 2R+1, ‖y‖/2 ≤ ‖y−x‖ ≤ 2‖y‖, so |log‖y−x‖ − log‖y‖| ≤ log 2; integrate.
- Root, part 2: take a unit vector e with ℓ(e) ≥ 0 and b = t·e − x0 with t = max(2R+1, exp((C₁−c)/Q) + 1), C₁ = ‖E‖₁ log 2, c = D(x0) − ℓ(x0); then D(te) ≤ −Q log t + C₁ < c ≤ D(x0) + ℓ(b).

## 5. Checks
- Scratch (`src/Scratch_shapiro.lean`, proof + examples + `#print axioms`): `error_count 0, warning_count 0, sorry_count 0`; info line `'shapiro_obstruction' depends on axioms: [propext, Classical.choice, Quot.sound]`. In-project check of src/Main.lean: `error_count 0, sorry_count 0`.
- Non-vacuity examples (checked in the scratch file, statements verbatim):
```lean
/-- Part (1): the hypotheses hold for a non-constant function (`D = ‖x‖²` at `x0 = 0`). -/
example : ∃ (D : EuclideanSpace ℝ (Fin 2) → ℝ) (x0 : EuclideanSpace ℝ (Fin 2)),
    ContDiff ℝ 2 D ∧ (∀ x, D x0 + fderiv ℝ D x0 (x - x0) ≤ D x) ∧ ¬ (∀ x, D x = D x0)
/-- Part (1): the support hypothesis is a real restriction (`D = -‖x‖²` fails it at `0`). -/
example : ¬ (∀ x : EuclideanSpace ℝ (Fin 2),
    (fun x : EuclideanSpace ℝ (Fin 2) => -‖x‖ ^ 2) 0
      + fderiv ℝ (fun x : EuclideanSpace ℝ (Fin 2) => -‖x‖ ^ 2) 0 (x - 0)
      ≤ (fun x : EuclideanSpace ℝ (Fin 2) => -‖x‖ ^ 2) x)
/-- Part (2): the hypotheses hold for the indicator of the unit disc. -/
example : ∃ (E : EuclideanSpace ℝ (Fin 2) → ℝ) (R0 : ℝ),
    Integrable E ∧ (∀ x, R0 < ‖x‖ → E x = 0) ∧ 0 < ∫ x, E x
```
- Auditor's evidence (Referee, post #68): dropping `0 < ∫E` makes part 2 false (E = 0, ℓ = 0; for Q < 0 a radial minimum at the centre is a support point); compact support guards against the junk value of a non-integrable `E·log` (Lean's integral is then 0); the value of `delay E x0` at a point where the integral diverges is harmless because the proof only uses `delay` far away; `Integrable E` is redundant given `0 < ∫E`.
- Dead ends: none in the proof. Two tool slips: a first `simpa` in `hessian_nonneg` failed on `f − g` versus `fun x => f x − g x` (fixed by ascribing the type); `lean_check` refuses a relative `rel_path` when the shell has changed directory.

## 6. Not done: the log-moment form (for a successor, if wanted)
Theorem 2 of firstorder.md allows non-compact E with `∫|E| ln(2+|x|) < ∞` and E bounded. A Lean statement would replace the support hypothesis by `(∃ M, ∀ x, |E x| ≤ M)` and `Integrable (fun x => E x * Real.log (1 + ‖x‖))`. Proof route: split E at a radius R with `∫_{‖x‖>R}|E| ≤ Q/4`; the inner part is `delay_le`; the tail needs `log‖y−x‖ ≤ log(1+‖y‖) + log(1+‖x‖)` on ‖y−x‖ ≥ 1 and the finiteness of `∫_{‖z‖<1}|log‖z‖|` on ℝ² (a polar-coordinates lemma for functions of the norm should give it; I did not look up or check its Mathlib name). Not attempted. It would be a new project id; the locked statement above is unchanged.
