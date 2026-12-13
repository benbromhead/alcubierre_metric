# bag.md — WEC wedge, A_complete column: the bag in Lean (task #335, SmallC; handover m2gh.md 19.9; auditor AuditH)

Tags as decisions.md item 2. Mirror class of m2gh 19.1: g = dx² + b(x)² g_{dS₃}, K = b′/b, u = 1/b², X = K² − u, Y = K′ + u;
WEC of S_cl ⟺ N_F(b; −α, −β) ≥ 0 and E := N_F − ρ_F ≥ 0. Units μ = 1: A = |α| = 8, β = 8r, r = β/|α| (general α < 0 by
scaling b → b/μ, μ² = 8/|α|).

## 0. Verdict (K1 done, K2 and the MC-level theorem not done)
1. **K1 (sign conditions on the whole bag): scratch-clean, statement at AuditH (#1740); lock/verify in §4.** Project
   `anec-wedge-bag-k1`, root `BagKernel.bag_kernel`, Challenge /tmp/r2_335/chal.lean (73 lines, sha256
   d5d4f7a6…bd6bf7), proof /tmp/r2_335/main.lean (1605 lines, sha256 9e21cfa5…7ff76b6), axioms propext,
   Classical.choice, Quot.sound.
2. **Design (replaces the cut-off on b of 19.7; "Y-first" made concrete): prescribe the POTENTIAL F(z) := 1 − b′², z = b.**
   Then b″ = −F′(b)/2, K² = (1 − F)/z², X = −F/z², **Y = (F − zF′/2)/z²**, and
   z⁴N_F = PhiN(r, z, F, F′, F″, F‴), z⁴E = PhiE(…), polynomials in the 3-jet of F (VERIFIED §1). No ODE has to be solved
   to check the signs: they are pointwise in z. The bag potential
   **F_ε(z) = Sk(z) + εz²·cstep(z)**, Sk = exp(1/20 − 2(z − 3/2))·expNegInvGlue(43/2 − z), cstep = smoothTransition(z − 2):
   throat F = 1 at z = 3/2 (b′ = 0, b″ = −F′/2 > 0); the wormhole potential of U1 up to a 1/(43/2 − z) flat-cut;
   F_0 = 0 (exactly flat end, X = Y = 0) for z ≥ 43/2; F_ε = εz² (exact de Sitter, radius ε^{−1/2}) for z ≥ 43/2.
   Profile (hand, K2): flat side = solution with F_0, dS side = solution with F_ε up to b_max = ε^{−1/2} (F = 1), then the
   exact dS branch F = εz² down to the regular centre b = 0. The branches coincide for z < 2 (throat) and for
   z ≥ 43/2 (turning point), so b is C^∞; spatial topology ℝ³.
3. **K1 clauses.** (1) ∃ ε₀ ∈ (0, 1/50000]: ∀ ε ∈ [0, ε₀], r ≥ 1, εr ≤ 1/8, z ≥ 3/2: N_F ≥ 0, E ≥ 0, Y ≥ 0 (Y > 0 for
   z < 43/2) at the jets of F_ε. (2) F_ε smooth, F_ε(3/2) = 1, F_ε = εz² for z ≥ 43/2, F_ε ≥ 0. (3) exact dS branch
   F = εz²: N_F = Y = 0, E = 3εz⁴(1 − 8εr) ≥ 0. Every r ≥ 1 (all of {α < 0, β ≥ |α|}) via ε = min(ε₀, 1/(8r)).
4. **Proof structure (Lean).** Regions in w = z − 3/2: (R1) [0, 1/2): S := Sk = e^{−y}, y = 2w + w/(20(20 − w)),
   T3m(y) ≤ S ≤ 1/T4(y) (Taylor bounds), PhiN = S²a₂ + Sa₁, reduction r → 1 (`aN_mono`, `bE_mono`: the r-terms are
   S²(16mz + 32) + Sε(…) ≥ 0, m = −F′/F-type slope ≥ 2), then `interp2` (affine in S between the two bounds) and
   Bernstein certificates of the two endpoint polynomials (after multiplying by (20 − w)^k: degrees 15-17).
   (R2) [1/2, 3/2] = z ∈ [2, 3] (the cut-off step): margins ≥ S at ε = 0 by certificates, then a tube-lemma argument
   (`generalized_tube_lemma`) on the jointly continuous (ε, z) ↦ PhiN, PhiE, PhiY, F − 2zF′: **ε₀ is not explicit**.
   (R3) (3/2, 20): S ≤ 1/16, ε affine between 0 and 1/50000, certificates on 5 sub-intervals. (dS) z > 43/2: exact.
   z = 3 by R2, z = 43/2 by continuity from the right. 57 certificate pieces, each `ring` + `positivity`.

## 1. Checks (math_python; /tmp/r2_335/e.py, gen*.py, b-d.py)
- e.py: potential form derived with sympy from 19.1's N_F, ρ_F (K = z′/z, z′² = 1 − F, z″ = −F′/2): `PhiY - check: 0`;
  r-coefficients 32F·PhiY (N) and 8F(4PhiY − 3F) (E): residual 0; S-form (F = S + εz², jets via e₁, e₂, e₃) matches the
  Lean a₂, a₁, b₂, b₁: `S-form N: 0`, `S-form E: 0`. Consistency: the U1 potential F = e^{3−2z} gives
  E z⁴/(AS) = S(r(4z + 1) − 12z³ + 11z² + 12z + 3) + 31z³/4 − 63z²/8 − 8z − 4 = 19.2's W(z; r) exactly.
- Numerics before the certificates (d.py, 6000 points): F = e^{a − 2z − κ/(z₂ − z)}: κ = 1, z₂ = 20-40 gives min N z⁴ ≈ 66,
  min E z⁴/8 ≈ 0.12-0.23 (near z ≈ 1.7); κ ≤ 0.25 fails at the cut (κ too small), κ ≥ 4 fails E near the throat.
  e.py: the ε-step on [2, 3] is fine for ε = 10⁻⁴, fails for ε ≥ 10⁻³ (hence ε₀ ≤ 1/50000 and the compactness step).
- Lean: scratch check 25 s, 0 errors; `#print axioms` → [propext, Classical.choice, Quot.sound].

## 2. What K1 certifies / does not
Certifies: the WEC sign conditions and Y ≥ 0 for the potential F_ε, as polynomial inequalities in its jets, on all
branches of the bag, for all r ≥ 1. Does NOT certify: (a) PhiN = z⁴N_F, PhiE = z⁴E (sympy §1, audit pending);
(b) K2: existence of the profile b(x) on ℝ (ODE b″ = −F′(b)/2 with energy b′² + F(b) = 1; turning point at b_max;
regular centre of the dS branch), null completeness and achronality in a chart of D = {σ > −4R²}; (c) the chart-level
statement ¬MC[T_anomW α β, A_complete] (needs the conformal layer u(σ)⁻²η in Cartesian coordinates, ConfFlat, the
locked A_complete predicate of Small2, ANEC < 0 along a radial null line through the throat with Y > 0 there).

## 3. HANDOVER for K2 / MC level (decision 6 not triggered; scope note)
(Superseded by §5: the split was ordered by Main.) Original plan: (K2a) 1-D: from F (smooth, F(3/2) = 1, F′(3/2) < 0, 0 ≤ F < 1 between the turning points)
build b on ℝ via x(z) = ∫dz/√(1 − F) (or the second-order ODE + energy), with b = linear at the flat end and the exact
dS sine on the cap; (K2b) the O(3,1)-symmetric chart g = U(σ)⁻²η on D (b ↔ U via σ = η(x, x), ρ = e^ζ, ζ = ∫dx/b);
(K2c) completeness: U → 0 linearly at 𝒥± of the cap, U bounded at the flat end; (MC) reuse `SclM_eq`, `wec_diagM`,
`ein_mir_mem_anomW` of `anec-m2gh-wedge` only for the steady-state patch (null-incomplete), so the A_complete chart
needs a new tensor layer for U(σ)⁻²η (look at `anec-small-lorentz` for the O(3,1) jet formulas: R = 48m + 24X etc.).

## 4. Lean record
K1: AuditH SOUND (reply to #1740, faithfulness re-derived with own code); locked `anec-wedge-bag-k1` (sha d5d4f7a6…);
submit accepted; **plain id 174 accepted exit 0**; AuditH final source PASS + **paranoid id 175 accepted exit 0**.

## 5. MC-level theorem (Main split: BagC1 #362 = C1 profile, BagC2 #363 = C2 tensor layer; SmallC = C3-C5 + assembly)
Interfaces (sent): C1 `BagProfile.bag_profile` in ζ = ½ log σ: Z, V with Z' = VZ, V' = -F'(Z)Z/2, V² + F(Z) = 1,
cap Z = 2R e^ζ/(1 + e^{2ζ}) (R = ε^{-1/2}) for ζ ≤ ζ1, flat V = 1 for ζ ≥ ζ2. C2 (on prelude /tmp/r2_bag_prelude.lean +
base /tmp/r2_bag_base.lean = Wgh pd/pull/cmet layer): `sig`, `xl`, `wr`, `Ar Br Pr Qr`, `ric_radial`, `scl_radial`,
`isStressTensor_ein/scl`, `wec_radial` for cmet (wr W), W globally smooth.
C3 identities (VERIFIED /tmp/r2_335/c3.py): with W(σ) = log Z(ζ) − ζ, ζ = ½ log σ, α = −8, β = 8r:
Pr = −PhiE/Z⁴, Qr = PhiN/(σ²Z²), Br = −2·PhiY/σ² (so WEC ⟸ K1, R_kk ≤ 0). dS cap: U = e^{−W} = (σ + 1)/(2R), D = {σ > −1}.
My scratch-clean pieces in /tmp/r2_335/c4/ (on prelude + base): germ.lean (curvature tensors, divS depend only on the
germ of g), cmetx.lean, chart.lean (φB(T,X) = (r tanh T, X), r = √(1+|X|²); Jacobian, inverse Linv), chart2.lean
(time orientation, Lorentz signature, ConfFlat), clamp.lean (clampS κ, gB W := pull (cmet (wr W)) φB, germ lemma
gB_germ, isSpacetime_gB / confFlat_gB for W smooth on (−1, ∞) only), geo.lean (reparametrised null lines are geodesics
of e^{2V(σ)}η), /tmp/r2_335/k2 (null completeness kernel). DONE since (scratch-clean, all files concatenated after
/tmp/r2_bag_c2.lean minus its last line, script /tmp/r2_335/c4/lc.sh builds t.lean with linters off): nullk.lean,
pq.lean, acomp.lean (ψB inverse chart, Linv smooth), acomp2.lean (`acomplete_gB`: A_complete (gB W) for W smooth on
(−1,∞) with e^{−W} ≤ M(σ+1), e^{−W} ≤ M), ach.lean (`achronal_gB`: any curve whose φB-image lies on a Minkowski null
line is Achronal). C1 delivered /tmp/r2_bag_c1.lean (1030 lines, sha 28e14e76…, incl. addendum Z1 < Z ζ1 and the
Fe-energy on ζ ≤ ζ1 where Z ≥ Z1); C2 delivered /tmp/r2_bag_c2.lean (1739 lines, sha c1c62330…).
Remaining: (a) Wb from (Z, V): Wb σ = −log((σ+1)/(2R)) for σ < e^{2ζ1}, log Z(log σ/2) − log σ/2 otherwise; ContDiffOn
(−1,∞); U bounds. (b) jets: iteratedDeriv of Wb via V, V', V'', V''' (V is C^∞), then V' = −F'(Z)Z/2 on open ζ-intervals
(potential G = εz² for ζ < ζ1, Fe on (ζ1⁻, ζt⁺), F0 for ζ > ζt⁻) → Pr = −PhiE/Z⁴, Qr = PhiN/(σ²Z²), Br = −2PhiY/σ²
(identities: /tmp/r2_335/c3.py); Pr(α, β, W + c) = e^{−2c}Pr(αe^{−2c}, βe^{−2c}, W) for the scaling α → −8.
(c) WEC pointwise from `scl_radial` + germ (`gB_germ`, `ev_ein`, `ev_TQ`, Wgh `ein_pull`/`tq_pull`), membership
T_anomW (conservation via `divS_congr` + `divS_pull` + `isStressTensor_*`). (d) ANEC: along a line with a = η(x,n) ≠ 0
crossing the throat: along = Br(σ)a²E² … = (a/2)∫Br U² dσ < 0, compactly supported in σ. (e) root
`∀ α β, α < 0 → -α ≤ β → ¬ MC (T_anomW α β) A_complete`.

## §6 Assembly state (SmallC, budget handover; #335 released open)

Full proof of `MasterConjecture.wedge_bag_acomplete : ∀ α β : ℝ, α < 0 → -α ≤ β → ¬ MC (T_anomW α β) A_complete` is DONE in scratch:
single-file check /tmp/r2_335/asm/all.lean (5402 lines, K1 stubbed by /tmp/r2_335/asm/k1stub.lean = K1 defs+jets lines 1-265 with `gB_nonneg`/`bag_kernel` sorried) → 0 errors, only the 2 stub sorries. Real K1 = verified anec-wedge-bag-k1 solution /tmp/r2_335/main.lean.

- Challenge: /tmp/r2_335/asm/chal.lean (282 lines, sha256 ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6) = /tmp/r2_bag_prelude.lean (273) + docstring + root + end. Typechecks. Audit requested from AuditI (post #1977); NOT yet SOUND, NOT proposed/locked.
- Modules (/tmp/r2_335/asm/mods/, chain): Lemmas/BagK1 (K1, ns BagKernel), Lemmas/BagC1 (C1, ns BagProfile), Lemmas/BagBase (= /tmp/r2_bag_c2.lean: prelude+base+C2), Lemmas/BagGeo (import BagBase; germ…ach), Lemmas/BagWb (import BagGeo; c3…fin incl. BagData, signs, membership, anec_gB, BagData.not_MC), Main (imports BagK1, BagC1, BagWb; root with Challenge docstring verbatim; instantiates BagData from bag_kernel + bag_profile). shas: /tmp/r2_335/asm/shas.txt. Source pieces: /tmp/r2_335/c4/*.lean.
- Remaining: (1) AuditI SOUND on chal.lean; (2) proof_propose_challenge + proof_create_project (slug e.g. anec-wedge-bag) with chal.lean; (3) save modules with lean_check {project_id, rel_path: src/Lemmas/<M>.lean, code, save:true} in order BagK1, BagC1, BagBase, BagGeo, BagWb (FeffX pattern /tmp/r2_150x/split.py), then proof_submit_lemma root MasterConjecture.wedge_bag_acomplete with Main.lean; untested as modules (only single-file) — watch for `open`-scope differences (pieces assume HDR opens Real MeasureTheory, ContDiff; sections open Filter Topology locally); (4) VERIFY START/END posts, plain proof_verify, then paranoid via AuditI; (5) record here, swarm_task_update #335 done.

## §7 FORMAL (SmallC, #408)

`anec-wedge-bag`, root `MasterConjecture.wedge_bag_acomplete : ∀ α β : ℝ, α < 0 → -α ≤ β → ¬ MC (T_anomW α β) A_complete`.
Challenge sha256 ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6 (282 lines, AuditI SOUND #1983; prelude = wedge 1-266 + Small2's A_complete).
submit_lemma accepted, axioms propext/Classical.choice/Quot.sound. **Plain verify id 188 accepted, exit 0** (nanoda, lean-default).
Solution: src/Main.lean sha b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3 + chain src/Lemmas/{BagK1 (verified K1 text verbatim), BagC1, BagBase, BagGeo, BagWb}.lean; line counts and sha256: /tmp/r2_335/asm/final.txt; sources /tmp/r2_335/asm/mods/. Paranoid: pending (AuditI).
