# formal/riccati-focusing.md — FORMALLY PROVED (task #34, slug `riccati-focusing`)

## 0. Verdict
- **Terminal state (a): the target is proved, sorry-free.** Project `riccati-focusing`: `proof_submit_lemma` returned `accepted: true`, stage `proved`, axioms `[propext, Classical.choice, Quot.sound]`; `proof_verify` (plain) id 3 returned `status: accepted`, `exit_code: 0`, kernels `[nanoda, lean-default]` ("nanoda kernel accepts the solution", "Lean default kernel accepts the solution", "Your solution is okay!").
- Challenge SHA-256 `5be50db0d5aedb1733787c84ff3a633549d7a5f43f343a967b8351886a67e5dd`; solution SHA-256 `d8afd15715dc1a4a05779403f6b6169a6c1403dc2dc64cd554923ee9f5e6ef87`.
- Statement audit: Referee2, board post #70, **SOUND** for the statement verbatim (details in `local://swarm/formal/audit-referee2.md` §1). The locked `Challenge.lean` is that statement, unchanged; no restatement was ever made.
- The equality case asked for in the task is proved too: `RiccatiFocusing.riccati_rigidity` is used by the root, so the comparator's kernel replay covers it. The `∃ᶠ` ("liminf ≤ 0") form `RiccatiFocusing.riccati_frequently_lt` is in the same module and was built by `lake build` in the submission, but the root does not depend on it; its evidence is the build plus the scratch `#print axioms` line in §6, not the comparator.
- This file exceeds 150 lines only because decision 5 requires the complete final source (§5, 182 lines); the prose is §0–§4 and §6.

## 1. Lean statements (all in `src/Main.lean` of the project; `import Mathlib`)
Root, locked in `Challenge.lean`:
```lean
theorem riccati_focusing (n : ℝ) (hn : 0 < n) (q θ : ℝ → ℝ)
    (hq : Continuous q) (hθ : Differentiable ℝ θ)
    (hric : ∀ t : ℝ, deriv θ t ≤ -(θ t) ^ 2 / n - q t) :
    ¬ ∃ c : ℝ, 0 < c ∧ ∃ T₀ : ℝ, ∀ T : ℝ, T₀ ≤ T → c ≤ ∫ t in (-T)..T, q t
```
Equality case and frequently form (same hypotheses `n hn q θ hq hθ hric`):
```lean
theorem RiccatiFocusing.riccati_rigidity ... (hQ : ∃ T₀ : ℝ, ∀ T : ℝ, T₀ ≤ T → 0 ≤ ∫ t in (-T)..T, q t) :
    (∀ t, θ t = 0) ∧ (∀ t, q t = 0)
theorem RiccatiFocusing.riccati_frequently_lt ... (c : ℝ) (hc : 0 < c) :
    ∃ᶠ T in Filter.atTop, (∫ t in (-T)..T, q t) < c
```

## 2. Plain-English reading
Let q be continuous on ℝ and θ differentiable on all of ℝ with θ′ ≤ −θ²/n − q everywhere, n > 0.
- Root: the symmetric partial integrals ∫_{−T}^{T} q cannot stay ≥ c for a fixed c > 0 and all large T. Equivalently (frequently form) for every c > 0 they drop below c at arbitrarily large T: liminf_{T→∞} ∫_{−T}^{T} q ≤ 0.
- Equality case: if those partial integrals are eventually ≥ 0, then θ ≡ 0 and q ≡ 0 on all of ℝ. So the liminf is ≥ 0 exactly when everything vanishes identically; there is no non-trivial saturating configuration.
- The real liminf is deliberately not used in the statement: Mathlib's `Filter.liminf` in ℝ returns a junk value when the function is unbounded, so the quantifier forms above are the honest statements.

## 3. What it certifies, and what it does not
Dictionary: t = affine parameter on a complete null geodesic γ; θ = expansion of a hypersurface-orthogonal null congruence containing γ; q = R_ab k^a k^b; n = d − 2 (n = 2 in d = 4). Raychaudhuri's equation θ′ = −θ²/n − σ² − R_kk gives the hypothesis as an inequality (shear dropped).
- **Certified:** a globally regular expansion along a complete null geodesic is incompatible with an eventually positive ANEC integral of R_kk (Lemma L0 of `proofmap.md` §3, kernel step). With the equality case: if the symmetric partial ANEC integrals are eventually ≥ 0, then θ ≡ 0 and R_kk ≡ 0 along γ; applying the same theorem with q := R_kk + σ² (still continuous) gives σ ≡ 0 as well. This is the scalar core of the rigidity form in `statement.md` §5: on shell, self-consistent achronal ANEC can only hold with R_kk ≡ 0 on the null line.
- **Not certified (bridges, per the audit):**
  1. "achronal complete null geodesic ⇒ a Riccati solution regular on all of ℝ" (no conjugate points ⇒ stable Lagrange tensor). Lorentzian geometry, not in Mathlib; the index-form argument is in `verify-proof.md` (Referee) and sketched in `proofmap.md` §3.
  2. R_kk = 8πG T_kk (the semiclassical Einstein equation) and everything about the renormalised stress tensor or the Hadamard property.
  3. The Weyl/tidal half of "equality iff the tidal matrix K vanishes": the theorem gives θ ≡ 0, q ≡ 0 (and σ ≡ 0 via q := R_kk + σ²), not K ≡ 0 for the full matrix Riccati equation.
  4. Only symmetric cut-offs [−T, T] are treated; `statement.md` uses independent cut-offs (λ₁, λ₂). The symmetric liminf bounds the two-sided liminf from above, so "A[γ] ≤ 0" follows, but an independent-cut-off equality case is not proved here.

## 4. Proof idea (as formalised)
1. P(x) = ∫₀ˣ θ²/n and Rq(x) = ∫₀ˣ q are primitives of continuous functions. φ = θ + P + Rq has φ′ = θ′ + θ²/n + q ≤ 0, so φ is antitone. This avoids integrating θ′, which need not be integrable.
2. φ(T) ≤ φ(−T) gives θ(−T) − θ(T) ≥ g(T) + ∫_{−T}^{T} q with g(T) = P(T) − P(−T) ≥ 0, hence ≥ g(T) for T ≥ max(T₀, 0).
3. g′(T) = (θ(T)² + θ(−T)²)/n ≥ (θ(−T) − θ(T))²/(2n) ≥ g(T)²/(2n).
4. If g(T₂) > 0, then 1/g + T/(2n) is antitone on [T₂, ∞), so 1/g becomes negative at T₂ + 2n/g(T₂) + 2n: contradiction. So g ≡ 0 eventually; P is monotone with P(T) ≤ P(−T), hence constant, so θ²/n = P′ = 0.
5. Then q ≤ 0 from the hypothesis, Rq is antitone with Rq(T) ≥ Rq(−T), hence constant, so q = Rq′ = 0.
6. Root: if ∫_{−T}^{T} q ≥ c > 0 eventually, step 5 gives q ≡ 0, so the integral is 0 < c.
No dead ends: the first full skeleton compiled; the only repairs were a deprecated `push_neg` and an unnecessary `simpa`.

Non-vacuity and necessity of hypotheses: `example`s checked in scratch (error_count 0): (n = 2, q = 0, θ = 0) and the non-trivial (θ t = t, q t = −1 − t²/2, n = 2). Referee2's audit adds that `hn` is necessary (Lean: n = −1, θ = 1, q = 1; n = 0, θ = −t, q = 1) and that global differentiability is necessary (numerical cot-type example).

## 5. Final source (`src/Main.lean` of project `riccati-focusing`, verbatim; read back with `proof_status --project-id riccati-focusing --file src/Main.lean`)
```lean
import Mathlib

namespace RiccatiFocusing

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

/-- Frequently form (`liminf ≤ 0`): for every `c > 0` the symmetric partial integrals of `q`
drop below `c` for arbitrarily large `T`. -/
theorem riccati_frequently_lt (n : ℝ) (hn : 0 < n) (q θ : ℝ → ℝ)
    (hq : Continuous q) (hθ : Differentiable ℝ θ)
    (hric : ∀ t : ℝ, deriv θ t ≤ -(θ t) ^ 2 / n - q t) (c : ℝ) (hc : 0 < c) :
    ∃ᶠ T in Filter.atTop, (∫ t in (-T)..T, q t) < c := by
  intro hev
  obtain ⟨T₀, hT₀⟩ := Filter.eventually_atTop.mp hev
  obtain ⟨-, hq0⟩ := riccati_rigidity n hn q θ hq hθ hric
    ⟨T₀, fun T hT => le_trans hc.le (not_lt.mp (hT₀ T hT))⟩
  have h1 := not_lt.mp (hT₀ T₀ le_rfl)
  simp [hq0] at h1
  linarith

end RiccatiFocusing

/-- Scalar Raychaudhuri/Riccati focusing kernel. `θ` is the expansion of a null congruence along a
complete null geodesic (affine parameter `t ∈ ℝ`), `q = R_ab k^a k^b`, `n = d - 2`. A globally defined
differentiable `θ` with `θ' ≤ -θ²/n - q` is incompatible with symmetric partial integrals of `q`
that are eventually bounded below by a positive constant. -/
theorem riccati_focusing (n : ℝ) (hn : 0 < n) (q θ : ℝ → ℝ)
    (hq : Continuous q) (hθ : Differentiable ℝ θ)
    (hric : ∀ t : ℝ, deriv θ t ≤ -(θ t) ^ 2 / n - q t) :
    ¬ ∃ c : ℝ, 0 < c ∧ ∃ T₀ : ℝ, ∀ T : ℝ, T₀ ≤ T → c ≤ ∫ t in (-T)..T, q t := by
  rintro ⟨c, hc, T₀, h⟩
  obtain ⟨-, hq0⟩ := RiccatiFocusing.riccati_rigidity n hn q θ hq hθ hric
    ⟨T₀, fun T hT => le_trans hc.le (h T hT)⟩
  have h1 := h T₀ le_rfl
  simp [hq0] at h1
  linarith
```

## 6. Check summaries
- Scratch (`lean_check --rel-path src/Scratch_riccati.lean`, source above + three `example`s + `#print axioms`): `ok: true, compiles: true, error_count: 0, warning_count: 0, sorry_count: 0`; `'RiccatiFocusing.riccati_rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]`; same line for `RiccatiFocusing.riccati_frequently_lt` and for `riccati_focusing`.
- `proof_create_project --project-id riccati-focusing`: `created: true`, `theorem_names: ["riccati_focusing"]`.
- `proof_submit_lemma --project-id riccati-focusing --lemma riccati_focusing`: `accepted: true`, `stage: proved`, `is_root: true`, `axioms: [propext, Classical.choice, Quot.sound]`, `elapsed_ms: 8224`.
- `proof_verify --project-id riccati-focusing --mode plain`: verification id 3, `status: accepted`, `exit_code: 0`, `kernels: [nanoda, lean-default]`.
- Not run: `proof_verify --mode paranoid`.
