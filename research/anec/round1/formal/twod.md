# formal/twod.md — task #32: 2D chain, formal status (TwoD)

## 0. Verdict
1. **Target 1, `twod-anec-kernel`: FORMALLY PROVED.** `proof_create_project` created (Challenge sha256 392a6494…017b2d); `proof_submit_lemma` → `accepted: true`, stage `proved`, axioms `[propext, Classical.choice, Quot.sound]`; `proof_verify` (plain), verification id 1 → **status `accepted`, exit_code 0, kernels `[nanoda, lean-default]`**. Solution `…/proof-finder-workspaces/twod-anec-kernel/src/Main.lean`, sha256 d39c58c7…5b01d54.
2. **Target 2, `twod-qei-implies-anec`: FORMALLY PROVED.** Audit SOUND (Referee2, post #71) → `proof_create_project` created (Challenge sha256 0a7daa10…85401044) → `proof_submit_lemma` → `accepted: true`, stage `proved`, axioms `[propext, Classical.choice, Quot.sound]` → `proof_verify` (plain), verification id 2 → **status `accepted`, exit_code 0, kernels `[nanoda, lean-default]`**. Solution `…/proof-finder-workspaces/twod-qei-implies-anec/src/Main.lean`, sha256 c462e0e1…23c72cf1d.
3. Together: the two analytic steps of Theorem T of `twod.md` (kernel identity ⇒ line QEI for conformal vacua; line QEI ⇒ ANEC) are machine-checked. The physics input is NOT: see §3.

## 1. Statements (verbatim Challenge.lean theorem text; imports = the four Mathlib modules of §4, line 1–4)
```lean
theorem twod_kernel (r φ : ℝ → ℝ) (hr : ContDiff ℝ 2 r) (hpos : ∀ x, 0 < r x)
    (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    (∫ x, ((deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2) =
        ∫ x, (deriv φ x - deriv r x / r x * φ x) ^ 2) ∧
      0 ≤ ∫ x, ((deriv φ x) ^ 2 + (deriv (deriv r) x / r x) * (φ x) ^ 2) := by sorry

theorem twod_qei_implies_anec (T : ℝ → ℝ) (C : ℝ)
    (hQ : ∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
      -(C * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, T x * (φ x) ^ 2) :
    (Integrable T → 0 ≤ ∫ x, T x) ∧
      (∀ F : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) F → HasCompactSupport F → ∀ ε : ℝ, 0 < ε →
        ∀ᶠ L : ℝ in atTop, -ε ≤ ∫ x, T x * (F (x / L)) ^ 2) := by sorry
```
The kernel signature is the one audited SOUND in `audit-twod-kernel.md` (draft d-4faf061c), moved from `namespace TwoD` to top level; the Challenge header/docstring was re-typed. Target 2: draft d-18164bda; audited **SOUND** by Referee2 (board post #71; `formal/audit-referee2.md` §2) with the caveat of §3.

## 2. Plain-English reading
- `twod_kernel`: r ∈ C², r > 0, φ ∈ C¹ compactly supported ⇒ ∫(φ′² + (r″/r)φ²) = ∫(φ′ − (r′/r)φ)² ≥ 0.
- `twod_qei_implies_anec`: T : ℝ → ℝ, C ∈ ℝ, and for every smooth compactly supported φ, ∫Tφ² ≥ −C∫φ′². Then (1) T integrable ⇒ ∫T ≥ 0; (2) with no integrability assumption, for every smooth compactly supported F and ε > 0, ∫T(x)F(x/L)² dx ≥ −ε for all large L (i.e. liminf_{L→∞} ≥ 0). Quantitative form proved on the way (`TwoD.qei_window`): ∫T(x)F(x/L)²dx ≥ −(C/L)∫F′² for every L > 0.
- Differences from the task spec, all strengthenings: no sign condition on C; F(0) = 1 not needed in (2); test functions restricted to C^∞ in the hypothesis (weaker hypothesis than "all C¹").
- `twod_chain` (in the same module, not a locked target): r ∈ C², r > 0, r″/r integrable ⇒ ∫ r″/r ≥ 0.

## 3. What is certified, and what is not
- CERTIFIED: (K) the Jacobi/ground-state identity behind the conformal-vacuum null QEI; (Q) "a line quantum energy inequality on a complete affinely parametrised line implies ANEC on it", including the cut-off form that does not presuppose convergence of the ANEC integral.
- NOT CERTIFIED (bridges; hypotheses of the physical theorem, `twod.md` H1–H3): that ⟨T_λλ⟩ of a 2D CFT state along a null geodesic satisfies the line QEI with C = c/12π (H2; Flanagan gr-qc/9706006, gr-qc/0208066, Fewster–Hollands math-ph/0412028, as fetched in twod.md); the chart change to the affine parameter; completeness and achronality (they enter only through "x ranges over all of ℝ" and r > 0 globally); Cor (ii) of twod.md as worded with only the symmetric improper limit, and statement.md's sharp-cut-off liminf (target 2 certifies Cor (i) and the absolutely-integrable form of Cor (ii) only; Referee2, post #71); anything about 4D or self-consistent solutions.
- **Bochner caveat (required by the audit).** `∫` is Mathlib's Bochner integral (0 on non-integrable integrands). `twod_kernel`: all integrands are continuous with compact support, genuine. Target 2: the plain-English reading holds **only for locally integrable T** (e.g. continuous T). For other T, hQ is weaker than the physical QEI: T = −1/x², C = 4 satisfies hQ (Hardy's inequality when φ(0) = 0, junk value 0 otherwise) although its ANEC integral is −∞; the theorem remains true there but says nothing physical. Conclusion (1) is junk-free.
- Satisfiability (decision 5): two `example`s compiled in the module (§4): T = r″/r with C = 1 for any r ∈ C², r > 0; T = bump with C = 0, integrable and T(0) = 1. Auditor's non-vacuity instance: r = (1+x²)^(−1/2), T = C·r″/r is negative at 0, integrable, ∫T = Cπ/2.

## 4. Source of target 2 (`src/Main.lean` = lines 1–97 of the Lean block of `lean-twod.md` [imports … `null_qi_window`, inside `namespace TwoD`] followed by exactly the text below; sha256 of the whole file c462e0e1…23c72cf1d)
```lean
open Filter Topology in
/-- Window form of "line QEI ⇒ ANEC": if `∫ T φ² ≥ -C ∫ φ'²` for all smooth compactly supported `φ`,
then for every smooth compactly supported window `F` and every `L > 0`,
`∫ T(x) F(x/L)² dx ≥ -(C/L) ∫ F'²`. No integrability of `T` is assumed. -/
theorem qei_window (T : ℝ → ℝ) (C : ℝ)
    (hQ : ∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
      -(C * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, T x * (φ x) ^ 2)
    (F : ℝ → ℝ) (hF : ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) F) (hc : HasCompactSupport F) (L : ℝ) (hL : 0 < L) :
    -(C / L * ∫ x, (deriv F x) ^ 2) ≤ ∫ x, T x * (F (x / L)) ^ 2 := by
  have hφ : ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) fun x : ℝ => F (x / L) := hF.comp (contDiff_id.div_const L)
  have hcφ : HasCompactSupport fun x : ℝ => F (x / L) := by
    have := hc.comp_homeomorph (Homeomorph.mulRight₀ L⁻¹ (inv_ne_zero hL.ne'))
    simpa [Function.comp_def, div_eq_mul_inv] using this
  have hd : ∀ x, deriv (fun x : ℝ => F (x / L)) x = deriv F (x / L) * (1 / L) := fun x =>
    (((hF.differentiable (by simp)) (x / L)).hasDerivAt.comp x ((hasDerivAt_id x).div_const L)).deriv
  have hint : ∫ x, (deriv (fun x : ℝ => F (x / L)) x) ^ 2 = (1 / L) * ∫ x, (deriv F x) ^ 2 := by
    simp_rw [hd, mul_pow]
    rw [integral_mul_const, Measure.integral_comp_div (fun y => (deriv F y) ^ 2) L, abs_of_pos hL, smul_eq_mul]
    field_simp
  have key := hQ _ hφ hcφ
  rw [hint] at key
  have e : C / L * ∫ x, (deriv F x) ^ 2 = C * (1 / L * ∫ x, (deriv F x) ^ 2) := by ring
  rw [e]; exact key

open Filter Topology in
/-- **Line QEI ⇒ ANEC.** If `T` is integrable and `∫ T φ² ≥ -C ∫ φ'²` for all smooth compactly
supported `φ` (a quantum energy inequality on a complete line), then `∫ T ≥ 0`. -/
theorem qei_implies_anec (T : ℝ → ℝ) (hT : Integrable T) (C : ℝ)
    (hQ : ∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
      -(C * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, T x * (φ x) ^ 2) :
    0 ≤ ∫ x, T x := by
  let f : ContDiffBump (0 : ℝ) := ⟨1, 2, one_pos, one_lt_two⟩
  set K : ℝ := ∫ x, (deriv f x) ^ 2 with hK
  have hw : ∀ n : ℕ, -(C * K) * (1 / ((n : ℝ) + 1)) ≤ ∫ x, T x * (f (x / ((n : ℝ) + 1))) ^ 2 := fun n => by
    have h := qei_window T C hQ f f.contDiff f.hasCompactSupport ((n : ℝ) + 1) (by positivity)
    have e : -(C * K) * (1 / ((n : ℝ) + 1)) = -(C / ((n : ℝ) + 1) * K) := by ring
    rw [e]; exact h
  have hlo : Tendsto (fun n : ℕ => -(C * K) * (1 / ((n : ℝ) + 1))) atTop (𝓝 0) := by
    simpa using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul (-(C * K))
  have hhi : Tendsto (fun n : ℕ => ∫ x, T x * (f (x / ((n : ℝ) + 1))) ^ 2) atTop (𝓝 (∫ x, T x)) := by
    refine tendsto_integral_of_dominated_convergence (fun x => ‖T x‖) (fun n => ?_) hT.norm (fun n => ?_) ?_
    · exact hT.aestronglyMeasurable.mul ((f.continuous.comp (continuous_id.div_const _)).pow 2).aestronglyMeasurable
    · refine Eventually.of_forall fun x => ?_
      have h0 := f.nonneg (x := x / ((n : ℝ) + 1)); have h1 := f.le_one (x := x / ((n : ℝ) + 1))
      rw [norm_mul, Real.norm_eq_abs ((f (x / ((n : ℝ) + 1))) ^ 2), abs_of_nonneg (by positivity)]
      exact mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ h0 h1)
    · refine Eventually.of_forall fun x => ?_
      have hev : ∀ᶠ n : ℕ in atTop, T x * (f (x / ((n : ℝ) + 1))) ^ 2 = T x := by
        filter_upwards [eventually_ge_atTop ⌈|x|⌉₊] with n hn
        have hx : |x| ≤ (n : ℝ) + 1 := by
          have h1 := Nat.le_ceil |x|; have h2 : (⌈|x|⌉₊ : ℝ) ≤ n := by exact_mod_cast hn
          linarith
        have h1 : f (x / ((n : ℝ) + 1)) = 1 := by
          apply f.one_of_mem_closedBall
          rw [mem_closedBall_zero_iff, Real.norm_eq_abs, abs_div, abs_of_pos (by positivity : (0 : ℝ) < (n : ℝ) + 1)]
          exact (div_le_one (by positivity)).mpr hx
        rw [h1]; ring
      exact tendsto_const_nhds.congr' (hev.mono fun n h => h.symm)
  exact le_of_tendsto_of_tendsto' hlo hhi hw

open Filter in
/-- Smooth-cutoff form without integrability: the windowed averages are eventually `≥ -ε`
(i.e. their `liminf` is `≥ 0`). -/
theorem qei_eventually (T : ℝ → ℝ) (C : ℝ)
    (hQ : ∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
      -(C * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, T x * (φ x) ^ 2)
    (F : ℝ → ℝ) (hF : ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) F) (hc : HasCompactSupport F) (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ L : ℝ in atTop, -ε ≤ ∫ x, T x * (F (x / L)) ^ 2 := by
  filter_upwards [eventually_gt_atTop (0 : ℝ), eventually_ge_atTop (|C * ∫ x, (deriv F x) ^ 2| / ε)] with L hL hLe
  have h := qei_window T C hQ F hF hc L hL
  have hb : C / L * ∫ x, (deriv F x) ^ 2 ≤ ε := by
    have h1 : C / L * ∫ x, (deriv F x) ^ 2 = (C * ∫ x, (deriv F x) ^ 2) / L := by ring
    rw [h1, div_le_iff₀ hL]
    have h2 : |C * ∫ x, (deriv F x) ^ 2| ≤ L * ε := (div_le_iff₀ hε).mp hLe
    nlinarith [le_abs_self (C * ∫ x, (deriv F x) ^ 2)]
  linarith

/-- Satisfiability of the hypothesis with a `T` that is negative somewhere: `T = r''/r`, `C = 1` (kernel lemma). -/
example (r : ℝ → ℝ) (hr : ContDiff ℝ 2 r) (hpos : ∀ x, 0 < r x) :
    ∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
      -(1 * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, (deriv (deriv r) x / r x) * (φ x) ^ 2 := fun φ hφ hc => by
  simpa using null_qi r φ hr hpos (hφ.of_le (by simp)) hc
/-- Satisfiability with an integrable, non-zero `T`: a bump with `C = 0`. -/
example (f : ContDiffBump (0 : ℝ)) : Integrable f ∧ f 0 = 1 ∧ (∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ →
    HasCompactSupport φ → -(0 * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, f x * (φ x) ^ 2) :=
  ⟨f.continuous.integrable_of_hasCompactSupport f.hasCompactSupport, f.one_of_mem_closedBall (Metric.mem_closedBall_self f.rIn_pos.le),
    fun φ _ _ => by simpa using integral_nonneg fun x => mul_nonneg f.nonneg (sq_nonneg (φ x))⟩
end TwoD

open Filter in
/-- "A line quantum energy inequality implies ANEC" (analytic step of Theorem T, `local://swarm/twod.md`).
`T` is the null energy `⟨T_λλ⟩` along a complete null geodesic with affine parameter `x ∈ ℝ`; `hQ` is the
quantum energy inequality `∫ T φ² ≥ -C ∫ φ'²` for all smooth compactly supported `φ`. Then
(1) if `T` is integrable, `∫ T ≥ 0` (ANEC); (2) without integrability, for every smooth compactly
supported window `F` the cut-off averages `∫ T(x) F(x/L)² dx` are eventually `≥ -ε` as `L → ∞`. -/
theorem twod_qei_implies_anec (T : ℝ → ℝ) (C : ℝ)
    (hQ : ∀ φ : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
      -(C * ∫ x, (deriv φ x) ^ 2) ≤ ∫ x, T x * (φ x) ^ 2) :
    (Integrable T → 0 ≤ ∫ x, T x) ∧
      (∀ F : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) F → HasCompactSupport F → ∀ ε : ℝ, 0 < ε →
        ∀ᶠ L : ℝ in atTop, -ε ≤ ∫ x, T x * (F (x / L)) ^ 2) :=
  ⟨fun hT => TwoD.qei_implies_anec T hT C hQ, fun F hF hc ε hε => TwoD.qei_eventually T C hQ F hF hc ε hε⟩

/-- The 2D chain (kernel lemma + QEI ⇒ ANEC): for a conformal vacuum with `T_λλ ∝ r''/r`, `r > 0` of class C²,
if `r''/r` is integrable along the line then `∫ r''/r ≥ 0`. -/
theorem twod_chain (r : ℝ → ℝ) (hr : ContDiff ℝ 2 r) (hpos : ∀ x, 0 < r x)
    (hT : Integrable fun x => deriv (deriv r) x / r x) : 0 ≤ ∫ x, deriv (deriv r) x / r x :=
  (twod_qei_implies_anec (fun x => deriv (deriv r) x / r x) 1 fun φ hφ hc => by
    simpa using TwoD.null_qi r φ hr hpos (hφ.of_le (by simp)) hc).1 hT
```
lean_check `src/Scratch_twod_qei.lean` (this file + `#print axioms`): ok true, error_count 0, warning_count 0, sorry_count 0; `'twod_qei_implies_anec' depends on axioms: [propext, Classical.choice, Quot.sound]`, same line for `twod_chain`. Kernel module (`src/Scratch_twod.lean`, 65 lines = lines 1–55 of lean-twod.md's block + `end TwoD` + the root term `⟨TwoD.kernel_identity …, TwoD.kernel_nonneg …⟩`): ok true, 0/0/0, same axioms.
