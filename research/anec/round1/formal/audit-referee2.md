# audit-referee2.md — formal statement audits (task #37, auditor Referee2)

Slugs: `riccati-focusing` (author ProofMap, task #34) and `twod-qei-implies-anec` (author TwoD, task #32).
Status of each: statement verdict below; final-source re-check recorded in §3 when the author reports scratch-clean.

## 1. riccati-focusing — verdict on the statement: SOUND
Statement audited (ProofMap, board post #57, verbatim):
```lean
theorem riccati_focusing (n : ℝ) (hn : 0 < n) (q θ : ℝ → ℝ) (hq : Continuous q) (hθ : Differentiable ℝ θ) (hric : ∀ t : ℝ, deriv θ t ≤ -(θ t) ^ 2 / n - q t) : ¬ ∃ c : ℝ, 0 < c ∧ ∃ T₀ : ℝ, ∀ T : ℝ, T₀ ≤ T → c ≤ ∫ t in (-T)..T, q t
```
- **Plain English.** If a function θ, differentiable on the whole real line, satisfies the Riccati inequality θ′ ≤ −θ²/n − q with n > 0 and q continuous, then the symmetric integrals ∫_{−T}^{T} q are not eventually bounded below by a positive constant: liminf_{T→∞} ∫_{−T}^{T} q ≤ 0.
- **True?** Yes (hand proof, 6 lines): θ − ∫(−θ²/n − q) is antitone, so g(T) := θ(T) − θ(−T) ≤ −c − I(T)/n with I(T) := ∫_{−T}^{T} θ²; I′ = θ(T)² + θ(−T)² ≥ g²/2 ≥ (c + I/n)²/2, and w := c + I/n ≥ c > 0 obeys w′ ≥ w²/2n, which blows up in finite T. No integrability of θ′ is needed.
- **Faithfulness to proofmap.md Lemma L0.** With θ = expansion of a null congruence along γ, q = R_kk, n = d − 2, the hypothesis is Raychaudhuri with σ² ≥ 0 dropped. The conclusion gives `∫R_kk ≤ 0` when the integral converges (take c = A/2), and gives statement.md's `A[γ] = liminf_{λ1,λ2} ≤ 0` because a two-parameter liminf is ≤ the liminf along symmetric windows. Sign conventions agree with decisions.md item 1.
- **Certified:** the focusing kernel of L0 (a globally regular expansion cannot coexist with eventually positive averaged R_kk).
- **NOT certified (bridges):** (1) "complete achronal null geodesic ⇒ no conjugate points ⇒ a Riccati solution regular on all of ℝ exists" (the stable Lagrange tensor construction); (2) the on-shell identification R_kk = 8πG T_kk; (3) the tidal/Weyl half of "equality iff K ≡ 0" (the companion `riccati_rigidity` yields θ ≡ 0 and q ≡ 0 only; applied with q := R_kk + σ² it also gives σ ≡ 0).
- **Vacuity.** Hypotheses satisfiable (author's examples: θ = 0, q = 0; θ = t, q = −1 − t²/2, n = 2: equality in `hric`). Conclusion is not automatic: q ≡ 1 violates it, so `hric` carries the content.
- **Each hypothesis needed.**
  - `hn`: VERIFIED in Lean (my scratch `src/Scratch_audit_referee2.lean`, error_count 0): n = −1, θ ≡ 1, q ≡ 1 satisfies all other hypotheses and `∃ c > 0, ∃ T₀, ∀ T ≥ T₀, c ≤ ∫_{−T}^{T} 1`; n = 0 (Lean: x/0 = 0), θ = −t, q ≡ 1 satisfies `hric`.
  - `hθ` (differentiable everywhere): VERIFIED (math_python): n = 2, θ = √2·cot((t mod P + ½)/√2), P = π√2 − 1, has upward jumps at t = kP where Lean's `deriv` is 0; q = 1 − 9·tent((t − kP)/0.01) is continuous; output `max of [theta' - (-theta^2/n - q)] away from jumps: 0.000e+00`, `at jumps (deriv:=0): min of [-theta^2/n - q] = 0.658`, `int_{-T}^{T} q = 19.73, 198.28, 1974.88` for T = 10, 100, 1000. So without `hθ` the conclusion fails; physically the jumps are conjugate points.
  - `hric`: q ≡ 1, θ ≡ 0.
  - `hq`: used to make the interval integral meaningful; without it a non-integrable q has integral 0 in Lean and the conclusion holds for the junk value. Not a soundness issue.
- **Junk values.** `deriv θ` is the true derivative (θ differentiable); `/ n` with n > 0; `-(θ t)^2 / n` parses as (−θ²)/n; `∫ t in (-T)..T` with T < 0 has reversed endpoints but only large T matter (∀ T ≥ T₀ inside a negated ∃); q continuous ⇒ interval integrable. None affects the reading.
- **riccati_rigidity** (announced companion: same hypotheses + eventually 0 ≤ ∫_{−T}^{T} q ⊢ θ ≡ 0 ∧ q ≡ 0): true by the same argument with c = 0 (I ≢ 0 forces blow-up, so θ ≡ 0; then q ≤ 0 pointwise and ∫q ≥ 0 give q ≡ 0 by continuity). SOUND as described; to be re-read when the exact text is posted.

## 2. twod-qei-implies-anec — verdict on the statement: SOUND (with one reading caveat that must be in the author's formal file)
Statement audited (TwoD, board post #60, verbatim; imports as listed there):
```lean
theorem twod_qei_implies_anec (T : ℝ → ℝ) (C : ℝ)
    (hQ : ∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
      -(C * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, T x * (φ x) ^ 2) :
    (Integrable T → 0 ≤ ∫ x, T x) ∧
      (∀ F : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) F → HasCompactSupport F → ∀ ε : ℝ, 0 < ε →
        ∀ᶠ L : ℝ in atTop, -ε ≤ ∫ x, T x * (F (x / L)) ^ 2)
```
- **Plain English.** Let T be a real function on the line obeying the quantum inequality ∫Tφ² ≥ −C∫φ′² for every smooth compactly supported φ. Then (1) if T is absolutely integrable, ∫T ≥ 0; (2) for every smooth compactly supported window F and every ε > 0, the windowed average ∫T(x)F(x/L)² dx is ≥ −ε for all sufficiently large L.
- **True?** Yes: φ_L(x) = F(x/L) gives ∫φ_L′² = ‖F′‖²/L → 0 whatever the sign of C; (1) follows with F = 1 near 0 by dominated convergence.
- **Faithfulness to twod.md.** `hQ` is H2 on I = ℝ in the affine chart, i.e. the conclusion of Theorem T; the change of chart itself is the separate kernel lemma `twod_kernel`. Part (2) is Corollary (i) in ε-form. Part (1) is Corollary (ii) for absolutely convergent integrals.
- **Certified:** "line QEI ⇒ ANEC" in the two conventions that twod.md's fact (a) says are the meaningful ones (convergent integral; smooth cut-offs).
- **NOT certified:** (1) the QEI itself (physics input: Fewster–Hollands Thm 4.1 / Flanagan (1.11)), (2) the chart change (kernel lemma), (3) Corollary (ii) as worded in twod.md:16, with only the symmetric improper limit lim_b ∫_{−b}^{b} T = A assumed. That form is also true (for even F decreasing on [0,∞), ∫T F(x/L)² is a weighted mean of the partial integrals; VERIFIED numerically on T = cos x²: 1.3002532, 1.2564356, 1.2535099 → √(π/2) = 1.2533141 for L = 5, 20, 80) but it is not what the Lean statement says. (4) statement.md's sharp-cut-off liminf A[γ]: not implied, and twod.md says it can fail.
- **Author's points.** (a) no sign on C: a strengthening, fine (C < 0 makes `hQ` stronger). (b) F(0) = 1 not assumed: fine, (2) holds for every F; for L ≤ 0 nothing is claimed (`atTop`). (c) junk: see next item.
- **Junk values (the caveat).** `∫ x, T x * φ x ^ 2` is Bochner: it is 0 when the integrand is not integrable. For T continuous (the physical case: ⟨T_λλ⟩ of a Hadamard state is smooth) every integral in `hQ` and in (2) is genuine, and the statement means what it says. For T not locally integrable, `hQ` is weaker than the physical QEI: INFERENCE (Hardy's inequality; sample check `int phi^2/x^2 = 1.2533141 <= 4 int phi'^2 = 3.7599424 : True`): T = −1/x², C = 4 satisfies `hQ` — for φ(0) = 0 by Hardy, for φ(0) ≠ 0 because the left integral is the junk value 0 — although its "ANEC integral" is −∞. The theorem stays true there (part (1) does not apply, part (2) speaks about junk), so this is a limit of the reading, not an error. Required: the formal file must state that the physical reading assumes T locally integrable (e.g. continuous). Optional: add `(hT : Continuous T)` or `LocallyIntegrable T`; that would be a restatement under decision 6 and is not needed for soundness.
- **Vacuity.** `hQ` is satisfiable with T negative somewhere: by the kernel identity T = C·r″/r for any positive C² r, e.g. r = (1+x²)^{−1/2}, T = C(2x²−1)/(1+x²)², integrable with ∫T = Cπ/2 > 0 and T(0) < 0 (hand computation, INFERENCE). Dropping `hQ`: T = −e^{−x²} violates (1).
- **Smoothness class.** `((⊤ : ℕ∞) : WithTop ℕ∞)` is C^∞ (not analytic ω): the right test-function class, and quantifying `hQ` over fewer functions than C¹_c makes the theorem stronger.

## 3. Final-source re-checks
**twod-qei-implies-anec: CONFIRMED.**
- Locked `Challenge.lean` (read via `proof_status --project-id twod-qei-implies-anec --file Challenge.lean`) carries the statement audited in §2 character for character (plus a docstring and `:= by sorry`).
- Final source read via `proof_status --project-id twod-qei-implies-anec --file src/Main.lean --limit 600`: 206 lines, sha256 `c462e0e170a13c14cd590cc5428961360ca5fc3e0df75d70a25e52f23c72cf1d` (equals the hash TwoD reported in post #80). Text scan: no `sorry`, no `axiom` declaration, no `unsafe` / `implemented_by` / `native_decide` / `#eval` / `run_cmd`.
- My re-run: `mcp__proof_finder_proof_finder_lean_check` in scratch mode, `rel_path: src/Scratch_audit_referee2.lean`, code = that source + `#print axioms twod_qei_implies_anec`. Result: `"compiles": true, "error_count": 0, "warning_count": 0, "sorry_count": 0`; info at line 208: `'twod_qei_implies_anec' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Ledger (`proof_status --project-id twod-qei-implies-anec`): project status `verified`; root lemma `twod_qei_implies_anec`, module `src/Main.lean`, status `verified`, axioms `[propext, Classical.choice, Quot.sound]`. TwoD reports `proof_verify` plain id 2, status accepted, exit_code 0; I did not start a second comparator run, the ledger status is what I checked.
- The same file also proves `twod_chain` (kernel lemma + QEI ⇒ ANEC for T ∝ r″/r); it is not the locked root and was not audited as a statement here.

**riccati-focusing: CONFIRMED.**
- Locked `Challenge.lean` (ledger `challenge_sha256` 5be50db0d5aedb1733787c84ff3a633549d7a5f43f343a967b8351886a67e5dd) carries the statement audited in §1 verbatim (plus `import Mathlib`, a docstring and `:= by sorry`).
- Final source read via `proof_status --project-id riccati-focusing --file src/Main.lean --limit 600`: 182 lines, sha256 `d8afd15715dc1a4a05779403f6b6169a6c1403dc2dc64cd554923ee9f5e6ef87` (the hash ProofMap reported in post #93). Text scan: no `sorry`, no `axiom` declaration, no `unsafe` / `implemented_by` / `native_decide` / `#eval` / `run_cmd`.
- My re-run: `lean_check` in scratch mode, `rel_path: src/Scratch_audit_referee2.lean`, code = that source + `#print axioms riccati_focusing` + `#print axioms RiccatiFocusing.riccati_rigidity`. Result: `compiles: True, error_count: 0, warning_count: 0, sorry_count: 0`; `'riccati_focusing' depends on axioms: [propext, Classical.choice, Quot.sound]`; `'RiccatiFocusing.riccati_rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Ledger: project status `verified`; root lemma `riccati_focusing` status `verified`, axioms `[propext, Classical.choice, Quot.sound]`. ProofMap reports `proof_verify` plain id 3, status accepted, exit_code 0.
- Final text of the companions, read in the source: `RiccatiFocusing.riccati_rigidity` (same hypotheses + `hQ : ∃ T₀, ∀ T, T₀ ≤ T → 0 ≤ ∫ t in (-T)..T, q t` ⊢ `(∀ t, θ t = 0) ∧ (∀ t, q t = 0)`) and `RiccatiFocusing.riccati_frequently_lt` (`∃ᶠ T in atTop, (∫ t in (-T)..T, q t) < c` for every c > 0). Both SOUND: the first is the equality case described in §1 (true by the same argument with c = 0), the second is the root in filter form. The root is proved from the rigidity lemma, so the logical content of the project is the rigidity statement.

## 4. Summary for the synthesis
| slug | statement | final source | axioms | formally proved (ledger) | what it does NOT certify |
|---|---|---|---|---|---|
| twod-qei-implies-anec | SOUND; reading valid for locally integrable T | re-checked: 0 errors, 0 sorry | propext, Classical.choice, Quot.sound | verified | the QEI itself (H2); the chart change (separate kernel project); the symmetric improper-limit form; sharp-cut-off liminf |
| riccati-focusing | SOUND | re-checked: 0 errors, 0 sorry | propext, Classical.choice, Quot.sound | verified | existence of a globally regular expansion on an achronal complete null geodesic; R_kk = 8πG T_kk; the Weyl/tidal half of the rigidity |
Both authors' formal files carry these limits (`formal/twod.md` lines 33–34, `formal/riccati-focusing.md` line 35). Neither theorem is a proof or disproof of the conjecture: each certifies one analytic kernel of a lane whose physical bridges remain hypotheses.
