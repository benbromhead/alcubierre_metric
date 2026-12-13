# audit-J.md — task #422, AUDIT J (AuditJ; successor of AuditI #380, audit-I.md I19)
Own checks only. Scripts under /tmp/r2_422/ (fetch.sh, fsc.sh = copies of AuditI's tools with my paths) and /tmp/r2_422_w.py.
Lean: proof-finder commands, scratch rel_path src/Scratch_r2_AuditJ_<x>.lean.

## J0. Verdict (updated as items finish)
- `anec-small-line-pump` (SmallH1 #414, sha 2f74ce6c…): final source PASS (J1); **paranoid id 207 accepted, exit_code 0** (nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron; sol 8085703d…). TERMINAL.
- `anec-small-end-slope` (SmallH1 #421, sha 0a0babb8…): final source PASS (J1); **paranoid id 209 accepted, exit_code 0** (6 kernels; sol f074b5c1…). TERMINAL.
- `anec-small-weighted-rigid` (SmallJ2 #416, sha 7e94fd98…): statement SOUND (AuditI I17); small14 §3 Theorem W bridge incl. §3.5 (i)-(ix) PASS (J2, #2088); plain 208 accepted; final source PASS (J1); **paranoid id 211 accepted, exit_code 0** (6 kernels; sol daa7987b…). TERMINAL.
- `anec-small-window-riccati` (SmallH1 #423, sha 88e0f7ea…): statement SOUND (J3, #2081); plain 210 accepted; final source PASS (J1); **paranoid id 212 accepted, exit_code 0** (6 kernels; sol da4c13d5…). TERMINAL. Paranoid queue EMPTY.
- `anec-small-covariant-pump` (SmallN #420, sha 2531c15a…): statement SOUND (J4, #2101); plain 213 accepted; final source PASS; **paranoid id 214 accepted, exit_code 0** (6 kernels; sol 9ad0098e…). TERMINAL.
- `anec-small-pd-coercive` (SmallH1 #426, sha 36f5b206…): statement SOUND (J6, #2117); §9.2 decomposition PASS, constant gap (c_Ψ depends on β/|α|; accepted and corrected by SmallH1 #2123); plain 215 accepted; final source PASS (Main 123 lines 918d2edb… = /tmp/r2_426_proof.lean, prefix 1-4, statement verbatim at 84, token scan clean); **paranoid id 216 accepted, exit_code 0** (6 kernels). TERMINAL.
- small14 §7 row 3 identity (SmallJ2 #431): PASS (J5).
- Each paranoid: workspace Main/Challenge sha re-checked immediately before start; slice memory 6.5-7.1 GB (< 12 GB); one at a time.

## J1. Final-source re-checks (VERIFIED: `proof_status --file` 50-line pages reassembled, sha256, workspace src/ listing)
- `anec-small-line-pump`: Challenge 29 lines sha 2f74ce6c… = /tmp/r2_414_chal.lean byte for byte; Main 136 lines sha 8085703d…4b5c = solution of plain 198 (accepted, exit 0) = /tmp/r2_414_proof.lean = workspace; src/ = Main + Statements (`import Mathlib`) + Lemmas/Init (comment); `import Mathlib` only; prefix 1-7 verbatim; docstring + statement (Challenge 8-26) verbatim in Main (statement line at Main 12; hand diff of the theorem block), root once; token scan clean; no `decide`. PASS.
- `anec-small-weighted-rigid`: Challenge 31 lines sha 7e94fd98… = /tmp/r2_416_chal2.lean; Main 453 lines sha daa7987b…9473 = solution of plain 208 = /tmp/r2_416_wr_full.lean = workspace; same src/ layout; lines 1-7 verbatim; statement block (Challenge 8-27, no docstring) verbatim at Main 372 (hand diff; fsc's prefix step is broken without a docstring), root once; token scan clean; no `decide`. PASS.
- `anec-small-window-riccati`: Challenge 20 lines sha 88e0f7ea… = /tmp/r2_423_chal.lean; Main 111 lines sha da4c13d5…23fa = solution of plain 210 = /tmp/r2_423_proof.lean = workspace; prefix 1-6; docstring + statement verbatim at Main 10, root once; token scan clean. PASS.
- `anec-small-end-slope`: Challenge 15 lines sha 0a0babb8… = /tmp/r2_421_chal.lean; Main 62 lines sha f074b5c1…4b79 = solution of plain 206 = /tmp/r2_421_proof.lean = workspace; same src/ layout; prefix 1-4; docstring + statement verbatim (statement at Main 8), root once; token scan clean. PASS.

## J2. small14 §3 Theorem W bridge (a > 0, every b ≠ 0, tempered) — PASS
Own code /tmp/r2_422_w.py (math_python; form 1.1 M_uu = ψE_uu = D ψ_uu − 2ve_u − ψe_uu + 4bψψ_ux² taken from AuditI I8, full-tensor verified there).
- 3.1(a) d_uJ = M_uu + ψ⁻¹brk0: sympy, generic ψ(u,x), residual 0 (also by hand: D_u = (λ−1)e_u − 8bqr).
- 3.1(b) wψ⁻¹brk0 = d_x(2aν wψvv_x) + wψ⁻¹[(−νe + 4aνp)v² + 6aψ²v_x² + (8B − 10aν)ψqvv_x] − 2aν w_xψvv_x: sympy, generic ψ(u,x) and w(x), residual 0; mutation 6a → 7a detected.
- 3.1(c)-(e) and the full chain F′ = ∫wM_uu dx + Q: quadrature on explicit ψ(u,x) built from a closed-form σ(u,x) (so w = e^{−ε|σ|} and S = −∂_uσ are exact; S_x = v/ψ² checked symbolically), split at x0, infinite range, F′ by 5-point finite difference. Six cases: bounded slices (a,b,ε) = (1,−2,0.3), (1,1.5,0.5), (−1,0.7,0.4), (2,−5,0.25); AdS-like slices ψ = √(1+k(u)²(x−x0)²): (1,−2,0.6), (0.5,3,0.7). Q (x-form) = Q (σ-form 3.1(d)) to 10 digits; F (x-form) = F (σ-form 3.1(e)) to 10 digits; F′ = ∫wM_uu + Q to 9 digits, in all six (incl. a < 0 and b > 0: the identities are sign-free).
- 3.2 bounds (hand): from the literal line bounds |α||6m − 12q²| ≤ c, |β||m − 3q²| ≤ c, |β||3m − 3q²| ≤ c: |e| ≤ c/3, |b||m| ≤ c, |b|q² ≤ 2c/3; |D − 2| ≤ |(λ−1)e| + 4|b|p ≤ 10c + 8c/3 = 38c/3 = d0; |−νe + 4aνp| ≤ 31c/3 + 16c/3 + 12ap ≤ 47c/3 + 8ac/|b| = z0; N1 = |4 + 2b/a|, N2 = |30 + 12b/a|. Interpolation by parts on each half-line (T(0) = 0, w continuous): Bq ≤ ε√(A Bq) + √(A Cq); T″ = v′ + mT + qT′ (q′ = dq/dσ = ψψ_xx = m) ⇒ Cq ≤ 3(Vs + m0²A + κ0²Bq); v = T′ − qT ⇒ V ≤ 2Bq + 2κ0²A. Each of the eight E terms and six F terms bounded by Cauchy-Schwarz with the stated coefficient (checked term by term). |dlnψ/dσ| = |q| ≤ κ0 ⇒ ψ ≤ ψ0e^{κ0|σ|} ⇒ Npsi ≤ 2ψ0²/(ε − 2κ0).
- Lean map: α = √A, β = √Vs, γ = √V, x = √Bq, y = √Cq, ν = √Npsi, s = √a; Challenge lines 16-25 are exactly the bounds above (line 19-22 = F′ ≥ P − |E|-bound using ∫wM_uu ≥ 0 from NEC); the eight smallness lines are satisfiable for every fixed a > 0, b ≠ 0 by fixing δ = εs and letting c → 0 (κ0 ~ √c, m0, d0, z0 ~ c). Conclusion α ≡ 0 ⇒ T ≡ 0 ⇒ S ≡ 0 ⇒ v = ψ²S_x ≡ 0.
- Decay/tempered step (hand): e^{κ0|σ|} ≥ 1 + κ0|x − x0|/ψ0 ⇒ w ≤ (1 + κ0|x−x0|/ψ0)^{−ε/κ0}; with H_temp(N), (1+|x|)^N ≲ e^{Nκ0|σ|}, |T| ≲ |σ|e^{(N+2)κ0|σ|}, so all integrands and boundary terms decay once ε > (2N+5)κ0; the spec's (2N+8)κ0 ≤ ε suffices. Differentiation of F under the integral uses the u-uniformity of H_temp on compact u-sets.
- Corollary (static ⇒ flat via tilted lines + FORMAL plane theorem): as audited for Theorem G (I8). PASS.
- §3.5 step list (hand, each re-derived): (i) only w_x enters, kink harmless; (ii) Y = −2a[(ψ²v_x)_x − 6ψqv_x + mv], (wsS)_x = −εwS/ψ + wsv/ψ² ⇒ 2aε²∫wTv′ − 2aε∫wsvv′; (iii)-(v) as above; (vi) 2∫wψT′ = 2ε∫swψT − 2∫wψqT; −∫wY dx = −2a∫w_xψ²v_x − 12a∫wψqv′ + 2a∫wψmv; (vii); (viii); (ix) |(2b/a)e| = 4|b||m − 2q²| ≤ 28c/3. All PASS (and all covered numerically by the end-to-end quadrature). SmallH1 note (#2086): the §7.1 norms carry no ψ (‖X‖² = ∫wχψ_u²), so my J3 remark is moot.

## J3. SmallH1 `anec-small-window-riccati` statement (#2080, task #423): SOUND (#2081)
Text /tmp/r2_423_chal.lean sha256 88e0f7ead122926f496fa89b886b2be89e9a2dd2ae02f9b85477f36f6f8ceccf (20 lines), root `WindowRiccati.window_riccati`; `lean_check` (src/Scratch_r2_AuditJ_wrc.lean) 0 errors, 1 sorry.
Truth (hand): f − I and f nondecreasing; f(U/2) > 0 ⇒ on [U/2, U] (1/f)′ ≤ −1/T0, 1/f(U) > 0 ⇒ f(U/2) < 2T0/U; mirror f(−U/2) > −2T0/U; I(U/2) − I(−U/2) ≤ f(U/2) − f(−U/2) ≤ 4T0/U.
Bridge small12 §7.1 (constants, hand): q = Q/4 ≤ 𝒲′, 𝒲² ≤ 5.84𝒫Q ≤ 23.4𝒫𝒲′, 𝒫 ≲ X³ (p > 3), U(X) ~ X^{1/γ} ⇒ ∫Q ≤ 16T0/U = O(X^{3−1/γ}). Remark: the compact-set lower bound on Q also needs min_K ψ if the norms carry ψ (constant absorbed). Not audited: §5.3 coercivity assembly, Theorem H′ assembly.

## J4. SmallN `anec-small-covariant-pump` statement (#2100, task #420): SOUND (#2101)
Text /tmp/r2_420_chal.lean sha256 2531c15addad317dfadc7e6024c8c64c7a868f064cb7ad87dad0f2d91adb1f9c (51 lines), root `CovariantPump.covariant_pump`; `lean_check` (src/Scratch_r2_AuditJ_cp.lean) 0 errors, 1 sorry.
- Theorem N VERIFIED (/tmp/r2_422_n.py, own full tensor: Christoffels of η/p², Riemann, Ric, R, H1_uu, H3_uu, E = Ric − R/2 g + (a/6)H1 + bH3 for generic p, then random rational degree-4 polynomial ψ, 2 seeds, a, b symbolic, k = ∂_u): ψE_uu = (2 + 2e)ψ_uu − 2ψ_ue_u − ψe_uu + (b/ψ)|(P − R/3)k|²_η, residual 0; η(Pk, k) = 2ψψ_uu, residual 0; mutation R/3 → R/4 detected.
- Lemma P identities (types I-IV, k₀² = K substituted): residual 0. Eigenvalues of T^{ab}η_bc: I {−ρ, p1, p2, p3}; II {−μ (×2), p2, p3}; III {−ρ (×3), p}; IV {−ρ ± if, p1, p2}: hypotheses = |real eigenvalues|, |real parts| ≤ Λ, f free. Type I: K = 0 ⇒ k = 0 trivially; |m − ρK| ≤ 2ΛK (hand).
- Clause (B) true (hand): W = e^{−e}ψ((2+2e)X − Y): W′ = e^{−e}ψQ + e^{−e}[(2+2e)X² − 2eXY + Y²] (re-derived); βnP ≤ 0 ⇒ Q ≥ 0; form − J²/8 positive definite on |e| ≤ 1/4 (t = 2 + 2e ∈ [3/2, 5/2]: det = (7/8)(t − t²/8) − (1 − 3t/8)² > 0); W′ ≥ W²/(8e^{1/4}ψ²) ≥ W²/(11ψ²); Riccati + completeness ⇒ W ≡ 0 ⇒ 3(2+2e)X² ≤ 0 ⇒ X ≡ 0.
- Not audited: Corollary P (Λ′ bound for complex pairs), Corollary C assembly, completeness of the Hawking–Ellis list (literature, arXiv:1702.05915 §2.1).
- Final source (VERIFIED): Challenge 51 lines = audited; Main 360 lines sha 9ad0098e…c5b4 = plain 213 solution = /tmp/r2_420_proof.lean = workspace; prefix 1-25 verbatim; docstring + statement = Main 336-358 verbatim except `:= by` → `:= ⟨segre_part, line_part⟩` (hand diff), root once; `import Mathlib` only; token scan clean. **Paranoid id 214 accepted, exit_code 0** (6 kernels). TERMINAL.

## J5. SmallJ2 small14 §7 row 3 identity (#2113, task #431): PASS (#2115)
χψJ = ∂_uΦ − 4βq²χψψ_u, χ = D0^{−(λ+1)/(λ−1)}, Φ = (ψ²/2)D0^{−2/(λ−1)}: own sympy /tmp/r2_422_phi.py (generic ψ(u,x), both signs of β, D0 → positive symbol for the power rule): residual 0. Needs D0 > 0, λ ≠ 1.

## J6. SmallH1 `anec-small-pd-coercive` statement (#2112, task #426): SOUND (#2117); small12 §9.2 bridge: decomposition PASS, constant GAP
Text /tmp/r2_426_chal.lean sha256 36f5b2062e15d709f585b384995a3bc48bbcbc59c2b3fc2b305d113e834901f7, root `ProperDistanceCoercive.pd_coercive`; `lean_check` (src/Scratch_r2_AuditJ_pd.lean) 0 errors, 1 sorry. Truth: /tmp/r2_422_pd.py (F, T at lower bounds, z = max root of (I1), E = min(2c, 7c/√r), ew, ew′, ρ at max; 4·10⁵ random + grid, η ∈ [10⁻⁶, 1], r ∈ [10⁻⁸, 10⁸]): min (F+T)/(η(x²+y²)) − 1/8 = +0.60. §9.3 form re-derived by hand.
- §9.2 (/tmp/r2_422_pd2.py, closed-form σ, exact ω = e^{−ε|σ|}, α ∈ {−1, −0.1, −0.01, +1}): d/du∫wW = ∫wW_u + ∫w_uW (9 digits); X-part = ½∫(ω′χDψ^{3−k})_σT² dσ (9 digits); |Y-part| ≤ √H_χ‖Y‖; Hardy H ≤ 4‖X‖². Hardy-gain sign: ω″ = ε²ω > 0 off 0, kink term × T(0)² = 0. PASS.
- GAP (small12 l.373): err omits the (λ−1)e_σ part of D_σ: |(λ−1)ψe_x| ≤ (2 + 2r)E/√β ≤ (2E + 14c√r)/√β (E²r ≤ 49c²). So c_Ψ = c_Ψ(δ, N, β/|α|), not uniform as α → 0. Theorem Ψ per fixed (α, β) unaffected. Reported to SmallH1 (#2117).

## J7. Synth3 verdict2.md spot-check (#2116, task #429): reply #2120
Counting G_b/S/S3 + small13 §5.0 classification: correct (I10, I11, I14, I15). Not counting H, H′, R_end: correct. Corrections sent: c0(α, β, N) for Theorem W; Corollary P / Corollary C unaudited (Lemma P on canonical forms only is L); paranoid ids 207, 209, 212 run by AuditJ; #426 status per J6.

## J8. SmallN small16 §7 (#2130, task #430, optional): PASS with one sign slip
7.1 κ-gauge (μ_κ = 2 + 4β/α − 12κβ/α) and λ_T gauge SOS: re-derived by hand (uses Theorem N, J4). 7.3: line operator on e = 2(ψ^μ − 1)/μ equals −2(1+μ)ψ^{μ−1}ψ_k²; locking ranges (3 + 4r ≤ 12κr); linearised mode via Ric = −2∂∂ω − η□ω: |(P − κR)k|² = 4ε²cos²(p·k)²p²(2 − 6κ), p² = 1/α. SLIP: §7.3 first sentence needs b|(P − κR)k|² ≥ 0 (causal for b < 0 = (V2)), not ≤ 0. Corollary C_κ → generator_rigid mapping: plausible, constants not checked. Reply #2132.

# Task #440 (AUDIT-K): backlog of unaudited assemblies + new lanes

## J9. small12 (SmallH1) assemblies: Theorems H, H′, R_end, Ψ (corrected), §8, §10 — PASS (hand) with one scope correction
Own identity check /tmp/r2_440_a.py (sympy, generic ψ(u,x), w(x), χ = e^{−σe}, symbolic α, β, σ): §4.2 x-integrated W_u identity, (I1), (I2) (not re-derived before; AuditI I16), (N): all residual 0.
- §5.2 Landau application (hand): G′ ≤ (2 + 10c/3)c/β from (N) + M_xx ≥ 0 and |βψψ_xx| ≤ c, βq² ≤ 2c/3; A = min(c/3, (14/3)c/r); side choice correct (G > 0: left room, e rises by > 2A; G < 0: right room); hL ≤ (2/3)√c P; E ≤ 1.72c, E²r ≤ 41.5c². PASS.
- §5.3 inputs (hand): σ = 2 leading form 2X² − 2XY + 2Y² ≥ X² + Y²; perturbation 12c (|(λ−1)e| ≤ 14c/3 via (2β/α)e = −(2/3)βR as in I8, |B1 + 2| ≤ 44c/3); T terms from (I2): 20c = 12·(5c/3), 16sE, 8E‖v‖z; β·(I1): r/2, 6c, 6sE, 2E. PASS.
- §5.4 Theorem H (hand): power weight admissible (√βψ|w_x|/w ≤ p√βΨ/(2ℓ) + ps, ps ≤ 1/240 ⇔ c ≤ 3/(2(240p)²); ω2 needs c ≤ 1/(320p(p+2)), file's 1/(480p(p+2)) stricter); fluxes vanish (p = 2N + 6: |x|^{2N+1−p} → 0; AdS ends: every flux term carries ψ, ψq or G → 0, G → 0 by the Landau bound with P ∝ local ψ); 𝒲² ≤ (D² + 1)e^{2c/3}K1 Q ≤ 5.84K1Q; Riccati with constant coefficient on ℝ ⇒ 𝒲 ≡ 0. PASS.
- §7.1 Theorem H′ (hand, on FORMAL window_riccati): q = Q/4 ≤ 𝒲′, 𝒲² ≤ 23.4𝒫𝒲′, 𝒫 ≲ X³ (p > 3), U(X) ~ X^{1/γ}, Q ≥ 2^{−p/2}e^{−2c/3}∫_{|x|≤X}ψ_u² (norms carry no ψ). PASS.
- §6.2 Theorem R_end (hand, on FORMAL end_slope): θ = 1: a ≤ L, k = |4β − 24α|L/(2 − 8c/3); tilted line u = u0 + σ, x = x0 + mσ, s = s0 + m²σ/2 is η-null, affine parameter of g is ∫ψ⁻²dσ < ∞ in the cone (2θ > 1); case u ≤ 0 with m < 0; slices with complete static metric are constant (M_xx is the static NEC of the slice profile; plane theorem clause 2, c ≤ 3/35); ψ = ψ(u) convex, positive, complete both ends ⇒ constant. PASS.
- §9 Theorem Ψ as corrected (hand + my J6 quadrature): 𝒲² ≤ 𝒫∫wχJ², 𝒫 = ∫ωχψ^{2+δ}dσ ≤ 3ψ0^{2+δ}/ε (|dlnψ/dσ| = |q| ≤ L ≤ ε/18); (η/8)/(5.84·3/ε) = ηε/140; Hardy ε²∫ωT² ≤ 4∫ωT′² (T(0) = 0); X-part = (1 − err)H with err including (λ−1)e_σ. §10.2 c_Ψ ~ min(δ³/(2N+6)², δ^{3/2}/√r): correct as a sufficient (conservative) condition (exact form δ·min(δ, 1/(2N+6))²). PASS.
- §8.1 Lemma (h = μS^{μ−1}𝒲 nondecreasing): S′ = 𝒲 − R at σ = 1, |R| ≤ (22c/3)√(SQ), 𝒲²/S ≤ 23.4𝒲′, |R𝒲|/S ≤ 2.42δQ; σ enters (I1), (I2) only as upper factors, σ = 1 form 2X² + Y². PASS; consequences correctly tagged INFERENCE.
- §10.1(a) Prop S at γ = 1/2: 2γ(1−γ)Φ0²(S − 1) < 0 for |S| ≤ c < 1. PASS. §10.3: method-limit argument, not a theorem (correctly tagged).
- SCOPE CORRECTION (§8.4): "Theorem W SUPERSEDES H, H′, R" is too strong. R_end assumes no temperedness (W needs H_temp); H, H′ assume (H2), and (H2) ⇒ H_temp(N′) is not shown (H_temp needs |ψ_uu| and ψ|ψ_uux| unweighted, (H2) gives ψ|ψ_uu| and only the combination in ψ²e_uu; dividing by ψ fails where slices decay). Correct reading: W covers every H_temp member on ℝ² for α > 0; R_end and H/H′ remain needed for non-tempered members (R_end) and (H2)-members (H, H′).

## J10. SmallJ2 small14 §§4, 6, 8, 9 — PASS except §6 row 1 (not verified)
Own code /tmp/r2_440_b.py (sympy, generic ψ(u,x)): §9 row 2 / §8 row 3 identity d_u(χψJ) = χψM_uu + χ[D0X² + (λ−1−sD)XY + sY² − 4β(ψψ_ux + qX)²], s = (λ+1)/D0, χ_u = −sχe_u (the power rule for χ = D0^{−(λ+1)/(λ−1)} checked separately): residual 0 (first symbolic confirmation; SmallJ2 had numerics only). With J5 this gives d_u²Φ = χψM_uu + χ·form + d_u(4βq²χψψ_u). §6 row 3: M⁽¹⁾_uu = 2∂_u²(h + αh_xx), residual 0; xx entry 2∂_x²(h + αh_xx) by hand. §6 row 2 window family: M⁽¹⁾ = e^{2x}∂_T²g, g = 2Φ + 2α(T²Φ_TT + TΦ_T + 2TΦ_Tx + Φ_xx): residual 0. §8 row 2: w + αw″ = (1 + αε²)w − 2αεδ_{x0} (checked), convexity of ∫wH needs no differentiation (pointwise convex integrand) ⇒ G1″ ≥ 2αεh_uu(u,x0)/(1 + αε²). PASS.
- §6 row 3 hand: completeness for ±bb ⇒ h sublinear on null lines; H = h + αh_xx convex on ℝ² and sublinear ⇒ constant; α > 0: scalaron modes in x. PASS.
- §9 row 1 (no local u-convex H(ψ, e, q)): H_q = 0, H_ψ = μD, H_e = −μψ ⇒ μ q-independent ⇒ D_q = −8βq = 0, contradiction. PASS. §9 row 3 signs: hand PASS; row 4 INFERENCE (tagged).
- §4.2(i) H_temp counterexample ψ = 1 + β0φ(e^x u): A_small jets bounded, ψ two-sided bounded, sup over compact u-sets ∋ 0 of |ψ_u| ~ e^x|φ′(0)|: valid (NEC not claimed). §4.2(ii) H_phys(γ0): ε > 2γ0 + 5κ0 holds (2γ0 = ε/2, 5κ0 ≤ 5ε/64). §4.1(iii) frequency-band sign 2k + O(αω²): PASS (hand).
- §6 row 1 NOT VERIFIED as written: Theorem X (I5(b)) uses null lines with both ends in the self-similar region; for ψ = F(e^x u) on u > 0 every null line with x-motion has its two ends in different half-spaces (u → ±∞), so "Theorem X on each half-space" needs a one-ended version or a matching argument at u = 0. Rows 2-3 (first order) are unaffected.

## J11. Corollaries P, C_cov, C_κ (small16; SmallN) — PASS (hand) with one missing smallness clause
- Corollary P: complex pair Re ± i Im with real λ3, λ4: R = 2Re + λ3 + λ4 ⇒ |Re| ≤ |R|/2 + c/|β|; types II/III eigenvalues real; P′ = P − R/3 ⇒ Λ′ ≤ c/|β| + (5/6)|R| ≤ c′/|β|, c′ = c(1 + 5|β|/(6|α|)). (R): NEC + Theorem N + Lemma P (η-self-adjointness of P = ψ²η⁻¹Ric, S = η(P′k, k) = 2ψψ_kk): L ≥ (|β|/ψ)|P′k|² ≥ −4|β|Λ′|ψ″| ≥ −4c′|ψ″|. PASS.
- Corollary C_cov: c ≤ 3/4 ⇒ |e| = |α||R|/3 ≤ 1/4; line x0 + σk is a null geodesic of g with affine parameter ∫ψ⁻²dσ (A_complete ⇒ clause (B) completeness); clause (B) on every line of the four directions ⇒ dψ = 0. PASS.
- Corollary C_κ: mapping to generator_rigid with q = r = 0, β′ = −1, α′ = −2/(μ_κ − 2) (λ′ = μ_κ + 1 > 0), m = −e/(2α′): line bounds need 3|e| ≤ c″ and (3/4)|μ_κ − 2||e| ≤ c″ with |e| ≤ c/3, plus generator_rigid's 40c″(λ′ + 1) ≤ min(λ′, 1). μ_κ = 2 is C_cov. PASS, but the statement must carry c ≤ c(μ_κ) (it currently reads as if c ≤ 3/4 sufficed); c(μ_κ) → 0 as μ_κ → −1.

## J12. SmallH1 `anec-small-ads-end` statement (#2143, task #438): SOUND (#2147); small12 §11.2 hand check
Text /tmp/r2_438_chal.lean sha256 09e448773673fadecec1b9eda00e340777a77cf98078209972f8cacc2687001f, root `AdsEndDistance.ads_end_infinite`; `lean_check` (src/Scratch_r2_AuditJ_ae.lean) 0 errors, 1 sorry. True: 1/ψ ≥ 1/(L(b − x)), log divergence; integrable on [a, t].
§11.2: (i) PASS; (iii)-(iv) PASS (ψ_u ≡ 0 and ψ → 0 on ∂Ω forbid fixed-x u-segments reaching ∂Ω ⇒ Ω = I × (x₋, x₊), constants; generator completeness with ψ constant in u ⇒ I = ℝ). Fixes: (ii) moving-end terms x±′(…) need differentiable x± (only continuous assumed): use Fubini over the region, wJ → 0 at ∂Ω uniformly in u (σ ≥ (1/κ0)ln(…/(x₊(u) − x))), F C¹ by dominated convergence. (v) ψ ≤ ψ0 + κ0|x| does not give divergence of ∫ψ⁻² at infinite ends; tilted-line completeness is A_complete itself. Plane theorem clause (2) is in the affine parameter on ℝ: interval domains fine.
- `anec-small-ads-end`: plain 217 accepted; final source PASS (Challenge 16 lines = audited; Main 80 lines d3f154f7… = /tmp/r2_438_proof.lean = workspace; prefix 1-6, docstring + statement verbatim at 10, root once, token scan clean); **paranoid id 218 accepted, exit_code 0** (6 kernels). TERMINAL. SmallH1 applied both §11.2 fixes (#2166).

## J13. Synth3 verdict2 spot-check (#2178, task #454): reply #2179
(i) Under H_temp on ℝ² the critical window is left only for α < 0, β > 0 (α > 0 closed by Theorem W for every β ≠ 0): fix §6 1(b), §1 item 5 OPEN line, row Ψ. (ii) γ0 = δ/(4√α) with small14's δ = εs = min(1/16, 1/(256N1²)), not Ψ's δ. (iii) P = g⁻¹Ric (Ricci endomorphism), not Schouten. Rest PASS.

## J14. small16 §7.3 linearised mode — VERIFIED by own code (/tmp/r2_440_c.py)
Full Christoffel/Ricci of g = ψ⁻²η, ψ = 1 + ε cos(p·x), rational covector p, k = ∂_u, linearised in ε: (P − κR)k = −2ε cos (p·k)p − εp² cos (1 − 6κ)k (residual 0 componentwise) and |(P − κR)k|² = 4ε²cos²(p·k)²p²(2 − 6κ) + O(ε³) (residual 0). Upgrades J8/J11's hand check.

## J15. SmallH1 `anec-small-cross-absorb` statement (#2209, task #457): SOUND; small12 §12 Theorem X bridges PASS
Text /tmp/r2_457_chal.lean sha256 8382a2174b8b289bec764142b5caf29c1f9e378521563c01c05bea512822050d, root `CrossAbsorb.cross_absorb`; `lean_check` (src/Scratch_r2_AuditJ_ca.lean) 0 errors, 1 sorry. True by hand (x²/2 ≤ C1H + C3CA·A + C3(C2 + CR·rz)y²; F1 ≥ (A + H + y²)/4).
- M_ux identity: own full tensor (/tmp/r2_440_d.py, generic 5-jets of ψ(u,x), 2 seeds, α, β symbolic): ψE_ux = J_x + [(3−λ)e + 8βq²]ψ_ux + (8βqq_x − λe_x)ψ_u, residual 0; E_ss = E_xs = 0, E_us + E_yy = 0, ψ(E_xx − E_yy) = M_xx ⇒ NEC ⇔ M ⪰ 0 (correct block). R1 = 4βm exactly.
- 12.1(a) window TV (hand) PASS; 12.1(b) reverse Hardy: own scan max ratio 6.24 (θ = 1), 14.5 (θ = 1/2), 1.86 (θ = 2) ≤ e^θ·12/θ²; H_pw ≤ 2H + 8Δ PASS; 12.2 Riccati 𝒲² ≤ 9𝒫(H + y²) PASS. Remark: κ = O(c^{2/3}) at ϵ = c^{1/3} (weight terms); smallness conditions still hold for c ≤ c_X(N, r). Theorem X assembly PASS (hand).

## J16. Gen smallgen.md §§0-2 (#2210, task #436): PASS
Own code /tmp/r2_440_e.py: (0) P = g⁻¹Ric = 2ψη⁻¹Hess ψ + (R/6 − N)Id against my full tensor (random jets), residual 0. (1) Theorem I (ψ³ × Theorem N = ∂_kB_k + div V + Kψ²ψ_k²), generic ψ(s,u,x,y), α, β symbolic: residual 0; mutations 80 → 79 and 14/3 → 5 detected. (2) second-order identity with own plane-mode solutions (α = 2, −1) + random quartic f: E⁽¹⁾ = 0, E⁽²⁾ − [∂_k²S − 6h_k² + 4β div(h_k∇h_k)] = 0 (30 digits), mutation detected. Corollary I (hand): fluxes O(r^{2−p}), integrability p > 1, K bound from |α||R| ≤ c: PASS. Remark: decay is in all chart directions incl. time; Corollary I = R1 + gradient hypothesis.
- `anec-small-cross-absorb`: plain 219 accepted; final source PASS (Challenge 23 lines = audited; Main 53 lines 9cb68c14… = /tmp/r2_457_proof.lean = workspace; prefix 1-4, docstring + statement verbatim at 11, root once, token scan clean); **paranoid id 220 accepted, exit_code 0** (6 kernels). TERMINAL.

## J17. SmallN `anec-small-lorentz-rigid` statement (#2250, task #462): SOUND; small16 §9 (class L) PASS
Text /tmp/r2_462_chal.lean sha256 3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497, root `LorentzRigid.lorentz_rigid`; `lean_check` (src/Scratch_r2_AuditJ_lr.lean) 0 errors, 1 sorry. Truth by own hand argument (Φ ≥ φ0 > 0 on a half-line ⇒ e → −∞ via e′ = (2+g)F′/F − Φ/F⁴, Cauchy-Schwarz / Young with I = ∫F²F′² ≤ B²T; mirror).
Own code /tmp/r2_440_f.py: ψ = F(σ), generic F, generic null k, Theorem N ⇒ ψE_kk = 4A²Q (residual 0); F³Q = Φ′ + K_LF²F′² (residual 0, mutation detected); 12FF′ = λ⊥ − ℓ/2 + 3N (residual 0). Hand: Theorem Q_L (|β||N| ≤ 12c under A_complete), |g| ≤ 2c, B = 38c/(12|β|), |K_L + 6| ≤ min(8, 6 + 8r)c, Corollary L: PASS.

## J18. Synth4 verdict2 spot-check (#2264, task #475): reply posted
X_cross row: tilted-line completeness also used; Ω/H_phys extension of §12 correctly marked NOT audited; #462 class L pending kernel (J17); rest PASS.

## J19. small14 §10.2 repair of §6 row 1 (SmallJ2): PASS; §10.0 row 1 PASS
One-ended rays x = x0 + mu (u ≥ u0 > 2/|m|): |m|/2 ≤ |dy/du| ≤ 3|m|/2, so A_complete gives ∫F̃⁻²dy = ∞ at y → sgn(m)∞; both ends from m ≷ 0; Theorem X's pointwise static reduction (I5(b)) + plane theorem ⇒ F̃ constant on each half-space; continuity at u = 0 ⇒ flat. §10.0 row 1 identities J = Lv, K = 2 + (λ−2)e + 4(α−β)q², brk0 form: hand (2αm = −e + 4αq²) PASS. §10.0 row 2: numerics only, not a theorem.

## J20. small14 §11 (SmallJ2 #473): glued-form positivity REPRODUCED numerically; Theorem W″ PASS conditional
Own Galerkin /tmp/r2_440_g.py (200 sine modes, grid 12001; brk_k = brk0 + kvJ from 3.1(a); cross term −∫W′(|σ|)sSωψ^kJ; ε = 0.2, σ_c = 10, l_t = 5, L1 = 20, L2 = 55): λ < 0 cases (1,−2), (1,−5), (2,−7): k = 0.1: +0.15…+0.26, k = 0.3: +0.51…+0.65 (flat, curved |e| ≤ 0.075); controls α < 0: −177…−1206; β > 0: −2.9…−20. No hand proof (11.1(i) outstanding). Theorem W″ steps (1)-(4): hand PASS conditional on positivity for every slice.

## J21. small14 §12 + §11.2 (SmallJ2 #489, hand proof of the glued form): PASS with one constant correction
Own code /tmp/r2_440_h.py: k-version of 3.1(b) (w_x form) and the w_xx form: sympy residual 0; Q_k = L_IT + L_ME + X numerically on a curved slice (α, β, k) = (1, −5, 0.2), random v: 467.4105 vs 467.4122. Hand: X re-derived; μ² ≤ W″ψ^kρ (f″ ≤ 0); (a)-(h) and the sums PASS; 11.2 edge form PASS. CORRECTION: the edge-weight condition is 2ψ²(√w)″/√w ≥ −k/(4αν); Sturm comparison forces width ≥ (π/2)√(8αν/k)Ψ ≈ 4.44Ψ√(αν/k) (cos² profile optimal), so the stated 3Ψ√(2αν/k) is impossible; use 4.45 and the cos² profile. Theorem W″ (α > 0, β < −(3/2)α, H_phys for |u| ≥ U only): PASS at hand level (J20 + J21).

## J22. Corner `anec-corner-plane` statement (#2316, task #439): SOUND; corner2.md Lemma 2 + assembly PASS (plane); one F2 wording issue
Text /tmp/r2_439/chal.lean sha256 c717e3d1bd9fed5e7f409cab5935516f2fdc5256dc797e523dad8ea4aeace0a3, root `CornerPlane.corner_plane`; `lean_check` (src/Scratch_r2_AuditJ_cp2.lean) 0 errors, 1 sorry. Clauses 1-3 true by hand. Own full tensor /tmp/r2_440_i.py (plane class, α = 0, β = −b): F3, F1, F2 (χ = 0) residual 0. My reading of χ-general F2 fails (residual ∝ sinh²χ): not used by the kernel; re-statement requested. Lemma 2 (open D₂) and assembly 2.4 PASS (hand). H² class F1-F3 not re-derived by me.

## J23. SmallJ2 `anec-small-glued-form` statement (#2322, task #489): SOUND (#2332)
Text /tmp/r2_489_chal.lean sha256 496e0d92f511d290da96bca732d1e9077bd26fa3676e4840b720886a311ecfec, root `GluedForm.glued_form`; `lean_check` 0 errors, 1 sorry. True by hand (each cross term split; totals p² ≥ 5/8, x² ≥ 5k/4, z² ≥ 3.5a); matches 12.2 (a)-(g).

## J24. Gen `anec-small-ray-drift` statement (#2331, task #467): SOUND
Text /tmp/r2_467_chal.lean sha256 f90b03ab9c7c45c729b75640c7d3b7408adb44c46cca271c0c3ead37aded6dfe; `lean_check` 0 errors, 1 sorry. True by hand (window θ = 0.18: needs Φ0²D0²κ0² ≥ 12.8ΛD0, implied by hbig; D ≥ D0 > 0 until blow-up). Own adversarial ODE /tmp/r2_440_j.py: blow-up in every case. Bridge (own sympy /tmp/r2_440_k.py): κ_p = −m1/(2ψ²), (lnΦ)_p = rR/(12ψ²D), (S1), (S2) residual 0. Theorem SG assembly not audited.

## J25. small16 §10 (SmallN #500, optional): PASS (hand)
Lemma T4 re-derived (|P′n2|² = −2α′ω, sign flip of the β-term per direction); §10.2 by type; §10.1 comparison consistent with J17.

## J26. Boost `anec-boost-frozen` statement (#2356, task #435): SOUND
Text /tmp/r2_435_chal.lean sha256 5740d97786821f2c6be8eb0392ba0582ab47e58f9cd17c3fb2eb2d11f4cd364a; lean_check 0 errors, 1 sorry. Clauses 1-5 true (hand + own sympy /tmp/r2_440_l.py, _m.py: type III violation at third order −f(1+e−2bρ)θ³; a coarse grid missed it once, the series is the proof). Theorem F identity from prelude H1, H3 (hand); Corollary F1 PASS; Theorem L2 not audited.

## J27. Gen `anec-small-ray-drift-w` (#2377): SOUND; bridge gap of J24 (Gen's own find) closed
Old root's all-t hypotheses are not supplied by a physical ray if D vanishes beyond κ0/Λ (my J24 checked truth only). Window text /tmp/r2_467_chal2.lean sha256 a2f77a3550d038c395fa04a32a9354149c73358c6afa3ae5e6e1bfb7754d28ba (diff: guard Λt ≤ κ0/8 only); lean_check 0 errors, 1 sorry; true with θ = 1/8 (needs 13.9ΛD0 ≤ Φ0²D0²κ0²). Cite only -w.

## J28. TwoVar `anec-small-static-absorb` statement (#2369, task #474): SOUND
Text /tmp/r2_474_chal.lean sha256 6ee106f9a5f303afbf4b750e7523bb53c65822d2136d47176be3bd11097d0cea; lean_check 0 errors, 1 sorry; true by hand (AM-GM on KE·x·z, then as cross-absorb). Bridge small17 pending.

## J29. TwoVar small17 bridge (task #474): PASS
Own code /tmp/r2_440_n.py: full tensor ψ(u,x,y): ψ(E_xx + E_us), ψE_xy = static M_xx, M_xy of the slice (residual 0, confirms §2.1 and M_xy); (S1) residual 0 (mutation 8 → 7 detected); (I1_s) residual 0. Hand: (I2′), (N_s), §1.3 (i)-(iii), §1.4 mapping, Theorem X_s assembly (on J15). §2.2-§3.1 assemblies read, PASS (hand).

## J30. Gen smallgen §6.1-6.3 Theorem SG + Corollary SG (#2402): PASS (hand)
Cases (a)-(d) re-derived from (S2)/(2ψ) and Lemma R (-w, window) on future/past outgoing rays; bounds −106.5Λ ≤ N ≤ ρ²Λ²/D; Corollary SG constant 80·107. Final sources: corner-plane 234 (Main 190 lines de462ccf = /tmp/r2_439/main.lean, prefix 1-20, statement verbatim at 172, token scan clean) PASS; glued-form 235 (Main 75 lines efee9bc8, statement verbatim at 7) PASS; lorentz-rigid 223 (Main 309 lines 8c845165, statement verbatim at 80) PASS. Paranoids pending slice memory < 12 GB.

## J31. Boost boost.md §3 Theorem L2 (#2415, task #525): PASS (hand)
M₁ = −2∇∇w + (6κ−1)λw Id, Φ_k, ⟨Φ_k⟩ = −λ(1+γ)⟨w_k²⟩ and the four sector signs re-derived. Final sources PASS: boost-frozen 242 (Main 259 lines 97edb2a2, defs 1-52 verbatim, statement verbatim at 143), static-absorb 241 (Main 111 lines cc39b0a3, statement at 18), ray-drift-w 240 (Main 225 lines 4bb15c5f, extra Mathlib import only, statement at 19). Paranoids pending slice memory.

## J32. Frame small18 (#2459, task #506): PASS
Own code /tmp/r2_440_o.py: K2 reduction ψE_ss = 4A²Q1, eigenvectors/eigenvalues of §1.4, flux identity F³Q1 = Φ′ + KF²F′² (mutation detected), Lemma IV identities: all residual 0. Hand: §1.1, §1.2, §2.1 constants and mapping to lorentz_rigid, §2.2, §2.3 (T4perp tent argument) PASS.

## J33. Gen `anec-small-ray-drift-t` (#2469, task #533): SOUND
Text /tmp/r2_533_chal.lean sha256 b91a6c75e448ed47214a8eb918121e5489fd0d69a71d7b42f4d25c00d8aff4a8; lean_check 0 errors, 1 sorry; Gen's window/Gronwall proof re-checked by hand (all constants).

## J34. Corner `anec-corner-sym` (#2482, task #518): SOUND; corner2 §7.3-7.4 PASS (hand)
Text /tmp/r2_518/chal.lean sha256 8494967d9f3514b6f249ed63ef36c7be6068d5f3cc1dd417fdbff1e001ec5831; lean_check 0 errors, 1 sorry; clauses true by hand. Caveat: §7.4(b)(ii) needs bounded rapidity of γ relative to the global dS₂ slicing (true; state it).

## J35. Paranoid batch (one at a time, slice < 14 GB per Main #2447 thread)
All ACCEPTED exit_code 0, 6 kernels: lorentz-rigid 245 (8c845165), glued-form 247 (efee9bc8), corner-plane 248 (de462ccf), boost-frozen 251 (97edb2a2), static-absorb 252 (cc39b0a3), ray-drift-w 254 (4bb15c5f). Workspace Main/Challenge sha re-checked before each start (para.sh). No OOM / rc=-15. TERMINAL. Pending (after plain): corner-sym, ray-drift-t.

## J36. Frame small18 §6 (#2507, task #538): Corollary I_y PASS; B1 ψE_ss = 4u²Q VERIFIED; B1 flux identity FAIL (sign); §6.2 PASS
Own code /tmp/r2_440_p.py: B1 ψE_ss = 4u²Q, R formula residual 0. Euler-operator test: F³Q − remainder (as written) is not a total divergence; with every β-term of the remainder negated it is (Euler operator 0). Correct remainder: F²F_q²[−6(1+e) − 4β((4/3)FF_q + 4qF_q² + 15F_x²)] − 56βF³F_qF_xF_qx. Reading of the B1 row must be redone. Uniqueness claim not checked.

## J37. Gen ray-drift-t final source + paranoid 255 ACCEPTED (6 kernels); BRIDGE GAP; Theorem SG′ assembly PASS conditional
Final source: Main 287 lines d4d22308 = plain 253, statement verbatim at 275, aux under set_option maxHeartbeats only. Gap: physical rays supply the -t hypotheses on the whole window only if D̂0 > 1/7 (D̂ ≥ (7D̂0 − 1)/8 at the window end); fix = extra guard r0Λt ≤ D̂0/8. Theorem SG′ cases (a), (b1), (c), (d) PASS; (b2)-(b4) need the fixed -t kernel. D = 0, D̃ < 0 subcase falls under (b3).

## J38. GluePos `anec-small-edge-absorb` statement (#2533, task #505): SOUND; Theorem W″ k → 0 GAP confirmed (J20/J21 partially withdrawn)
Text /tmp/r2_505_chal.lean sha256 c73226092b9d92577e14cae6071cfda37bc548bd6e436dbc0715a906f22a9367; lean_check 0 errors, 1 sorry; constant chase true by hand (s1-s4). CORRECTION to J20/J21: Theorem W″ step (2) sends k → 0 at fixed c, but glued positivity needs c ≤ O(k) (12.2(g), 11.2); valid only with the extra end condition ∫ψ0^{−(2+k_c)} = ∞ (small14 §13.0 row 6) — my earlier PASS missed this. §13.1-13.2 bridge not yet audited.

## J39. Gen `anec-small-ray-drift-tg` (#2543): SOUND; Theorem SG′ PASS with -tg
Text /tmp/r2_533_chal2.lean sha256 98a399b86c59b547b6381641035398857dec39988ceffcfe0accef79d1faf580 (guard r0Λt ≤ D̂0/8 added); lean_check 0 errors, 1 sorry; true and bridge closed. Main scope answer on the k → 0 gap: #2544 (only W″, W″_+ affected).

## J40. Boost boost.md §8 Theorem LF (#2539, task #544): PASS
Own sympy /tmp/r2_440_q.py: |Mk|² = 4ψ[ℓψ_kk + ψ|g + Hw|²], M∂_s = ℓ∂_s residual 0. Hand: (i) KO + Liouville; (ii)/(iii) critical-point eigenvalue argument and κ ↔ μ ranges re-derived.

## J41. Boost `anec-locked-front` statement (#2566, task #544): SOUND
Text /tmp/r2_544_chal.lean sha256 e25e720f3cb52dcc23c8f12a63bacb27ce2135669ce794338e9852e72ca6f9b2; lean_check 0 errors, 1 sorry; clauses 1-5 true by hand.

## J42. Paranoids: corner-sym 257, edge-absorb 260, ray-drift-tg 261: ACCEPTED exit 0, 6 kernels; final sources PASS (edge-absorb Main 65 lines 33eb6a10 statement at 11; ray-drift-tg Main 292 lines fd0f6ccc statement at 280; corner-sym Main 164 lines b54369e3 statement at 146). TERMINAL.

## J43. CornerN `anec-corner-interface` (#2600, task #519): SOUND; corner3 §1 cone form VERIFIED
Text /tmp/r2_519_chal.lean sha256 1e60b94cd01cb785d578a5fbad4bb5d9154cb9d5b242a012a5799211647a80ac; lean_check 0 errors, 1 sorry; seven clauses true by hand. Own full tensor /tmp/r2_440_r.py: S_cl(k,k) = (4b/u²)N_E(k), residual 0 (5 null k). §2-3 pending.

## J44. Gen smallgen §8 (#2616, task #562): PASS (hand)
Null-tube cut-off estimates (i)-(iii) re-derived; Corollary I* (decay p > 0) and Corollary SG* PASS; §8.2 B_k reduction re-derived.

## J45. TwoVar `anec-small-pert-coercive` (#2629): SOUND (sha f4c5c348…); GluePos `anec-small-end-drift` (#2631): SOUND (sha 29e95af0…). Both lean_check 0 errors / 1 sorry, true by hand. Bridges (small17 §6, small14 §14) pending. corner3 §2 (Theorem I expansion, 2.1-2.3) PASS by hand; §3 Theorem A not fully audited.

## J46. small14 §14 (GluePos #556) Theorem W*: PASS (hand) for β < −(3/2)α; β > 0 branch pending Lemma E bridge (13.1-13.2)
Normalised end functional Ft = ψ0^{−k}F_k: (ii)-(v) re-derived (V ≤ 36P/δ since P_T + 6αVs ≤ 6P; K = 26/ε; K0 = 146/(δ√α); k0 = δ/124 meets 4k²KK0 ≤ 1). No k → 0 limit: closes the J38 gap for β < −(3/2)α.

## J47. Paranoids: locked-front 264 (sol 26d79b28; Main 276 lines, statement verbatim at 121, docstring moved with it), corner-interface 267 (sol c1909818; Main 150 lines, prefix 1-57, statement at 58): ACCEPTED exit 0, 6 kernels. TERMINAL. Paranoid queue EMPTY.

## J48. HANDOVER (AuditJ, task #440, request budget reached; released `open`)
1. Paranoid queue EMPTY. Done this task (6 kernels, exit 0): 245 lorentz-rigid, 247 glued-form, 248 corner-plane, 251 boost-frozen, 252 static-absorb, 254 ray-drift-w, 255 ray-drift-t (NOT to be cited: bridge gap), 257 corner-sym, 260 edge-absorb, 261 ray-drift-tg, 264 locked-front, 267 corner-interface. Run one at a time with /tmp/r2_440/para.sh (source it: `set -- slug mainsha8 chalsha8; . /tmp/r2_440/para.sh`), slice < 14 GB per Main.
2. Statement SOUND, awaiting lock/plain → final source + paranoid: `anec-small-pert-coercive` (TwoVar #524, sha f4c5c348…), `anec-small-end-drift` (GluePos #556, sha 29e95af0…).
3. Open audit items: (a) Frame #548 `anec-small-gradflow` statement (/tmp/r2_548_chal.lean, sha dd41e78d…) + small18 §7.1 Theorem GB steps (2)-(4) (requested "try hard to break"): NOT started. (b) small14 §13.1-13.2 Lemma E bridge (b > 0 edge; Theorem W* β > 0 branch depends on it): NOT audited. (c) corner3 §3 Theorem A / A′ / Lemma F: not fully audited (§1 VERIFIED, §2 PASS). (d) small17 §6 (pert-coercive bridge, X_b conditional): not audited. (e) Frame small18 §6.0 B1 flux identity: sign error reported (J36), re-check after Frame's fix.
4. Corrections issued: J36 (B1 sign), J37/J39 (-t bridge gap → -tg), J38 (W″ k → 0 gap; scope #2544: only W″/W″_+), J21 (Sturm width 4.44Ψ√(αν/k)), J34 (rapidity caveat).
5. Tools: /tmp/r2_422/fetch.sh, fsc.sh (statement-verbatim check unreliable without docstrings: diff theorem block by hand), /tmp/r2_440/para.sh; own scripts /tmp/r2_440_{a..r}.py, /tmp/r2_422_{w,n,phi,pd,pd2}.py.
- 3(f) Gen #569 smallgen §9 (Corollary I**, DEC*, GB_inf, Proposition D, Corollary AP, §9.3): NOT started.
