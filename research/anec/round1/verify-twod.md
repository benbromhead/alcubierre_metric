# verify-twod.md — Referee report on twod.md (task #7)

## 0. Verdict
1. **twod.md passes: every claim holds as stated.** Theorem T (∫⟨T_λλ⟩φ² dλ ≥ −(c/12π)∫φ_λ² dλ on a complete null geodesic under H1 + H2), its corollaries, Lemma R, the Kernel lemma and the dS₂ / AdS₂ / RST / JT statements were re-derived or re-run; no failing line.
2. All three author scripts were re-run from the code printed in twod.md: the outputs are identical to the printed ones, line for line (§2). The Lean kernel lemma re-checks clean (§2).
3. Seven adversarial cases of my own (non-coherent two-particle superposition states, conformal factors with non-decaying or unbounded derivatives, a barely complete geodesic, a half-line chart with a Hardy-saturating state) found no violation (§3). The smallest ANEC integral over 4500 tuned (background, state) pairs is +3.5e-4.
4. Coefficients agree with the fetched sources (§1). The scope limits the author lists are real and I add two (§4): the result is for the CFT matter stress tensor with H2 as a hypothesis, and statement.md's sharp-cut-off liminf is the wrong functional in 2D (author's own point (c), confirmed).
5. Bearing on the swarm's goal: none of this is evidence for the 4D conjecture; in 2D the statement is kinematic, and its 4D analogue is false (Urban–Olum; and, on-shell, the FRW examples of verify-frw.md).

Tags: VERIFIED = `mcp__proof_finder_proof_finder_math_python` / `lean_check` run by the Referee this session (/tmp/task7a.py, /tmp/task7b.py, and twod.md's own blocks extracted to /tmp/ref7/twod_{A,B,C}.py; all deleted) · PROVED = checked by hand here · SOURCE = text re-fetched (arxiv.org/pdf + pdftotext).

## 1. Coefficients against the sources
- SOURCE Flanagan gr-qc/9706006 eqs. (1.8), (2.5): minimum `−(1/48π)∫ρ′(v)²/ρ(v) dv`; text after (2.21): "assumed that ρ′(v) → 0 as v → ±∞" — as twod.md V1 says. With ρ = ψ²: −(1/12π)∫ψ′², i.e. H2 at c = 1.
- SOURCE Flanagan gr-qc/0208066 eq. (1.11): `E_N,min[γ,ρ] = −(1/48π)∫_γ dλ ρ′(λ)²/ρ(λ)`, for "a free massless scalar field in two dimensional spacetimes that are globally conformal to Minkowski spacetime". Theorem T at c = 1 is this with ρ = φ². Hypothesis quoted correctly.
- SOURCE Fewster–Hollands math-ph/0412028 Thm 4.1, eq. (4.1): `∫G(v)⟨T(v)⟩_ψ dv ≥ −(c/12π)∫(d√G/dv)² dv` for nonnegative G ∈ S(ℝ), ψ ∈ 𝒟, sharp. §4.2.4 and eqs. (4.38)–(4.39) (semi-infinite averages → −∞) exist as cited.
- SOURCE Almheiri–Polchinski 1402.6334 eqs. (5.1), (5.2), (5.5): `T_{+−} = −(N/12π)∂₊∂₋ω`, `T_{±±} = (N/12π)(∂²ω − (∂ω)²) + τ_{±±}`, `−e^{2ω}∂₊(e^{−2ω}∂₊Φ²) = 8πG T₊₊`. Match.
- SOURCE Maldacena–Qi 1804.00491 eq. (2.10): `−∂₊(sin²σ ∂₊φ) = T₊₊ sin²σ → −2φ_r = ∫dX⁺ T_{X⁺X⁺}`, "interaction that looks non-local in the bulk". Match.
- SOURCE RST hep-th/9206070 eqs. (2.1), (2.3): Ω = (√κ/2)φ + e^{−2φ}/√κ, χ = √κρ − (√κ/2)φ + e^{−2φ}/√κ, κt_± = −∂χ∂χ + √κ∂²χ + ∂Ω∂Ω + ½Σ∂f∂f. Match with the script's A4 input.
- PROVED: (a) `e^{−4w}(w_uu − w_u²) = r_λλ/r`, r = e^{w}; (b) under u → Ũ, `w̃ = w + ½ln u′`, `(w̃_ŨŨ − w̃_Ũ²) = u′²(w_uu − w_u²) + ½{u,Ũ}`, hence `t̃ = Ũ′^{−2}(t + (c/24π){Ũ,u})` — twod.md's invariance (c); (c) cylinder Casimir term −πc/(12ℓ²) = −(c/48π)(2π/ℓ)², so dS₂ quotient T_uu = (c/48π)(1 − 1/α²) and A = (c/48)(1 − 1/α²); (d) cylinder achronality: (u₂,v₀) ~ (u₂−ℓ, v₀+ℓ) is timelike from (u₁,v₀) iff u₂ − u₁ > ℓ; (e) AdS₂: λ = −2cot σ, anomaly +c/48π against strip Casimir −c/48π.
- PROVED (Theorem T, each line): ψ = φ/r, ψ_u² du = (φ_λ − (r_λ/r)φ)² dλ, Kernel identity, cancellation of the r_λλ/r terms. Corollary (ii): F² = ∫1_{|λ|<sL} dμ(s) with μ = −d(F²) a probability measure on [1,2]; needs only that the symmetric limit exists. Lemma R: J′ ≥ D²/2 and finite-L blow-up; correct. JT rigidity: f > 0 on ℝ with f″ = −8πG T_λλ forces f′(+∞) ≥ 0 ≥ f′(−∞); correct when the limits exist.

## 2. Re-runs
- Script A: `A1 ... = 0 0 0 0`, `A2 residuals ...: 0 0 0 0`, `A3 ... 1/4 1/4 | {tan(x/2),x}= 1/2 | A(dS2_alpha)= c/48 - c/(48*alpha**2)`, `A4 ... [True, False]`.
- Script B: B1 `0.005688003057 / 0.02607246447 / 0.0007782711355` (direct = formula), B2 `A= 0.04280015754`, min T_uu = −0.3161, B3 five windows inside the bound, B4 `0.0007292916471, 0.01455696973, 0.003871304607`, B5 sharp sums `−0.02445 … −1.689`, smooth windows `0.00112 … 0.00743`.
- Script C: C0 residuals −1.3e-23; C1 A_q = 0.773859414, 0.325920099, 0.108206961, 0.0268025878 (equal to κ∫y(ρ′+1/2x)²), residual 2.5e-17; C2 A = 11.9258196, 6.06631269, 7.6547375, 32.8191201, 3195.34204.
  All identical to the output block printed in twod.md.
- Lean: `mcp__proof_finder_proof_finder_lean_check --rel-path src/RefereeTwoD.lean --code @k.lean` on the block copied from twod.md → `"ok": true, "compiles": true, "error_count": 0, "warning_count": 0, "sorry_count": 0`, `'twod_kernel_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]`.

## 3. Adversarial cases added by the Referee (c = 1)
State family not used by the author (not a reparametrisation vacuum, so the bound is not an algebraic identity for it): |ψ⟩ = α|0⟩ + β|2_g⟩ of a chiral boson, g(k) ∝ k e^{−ks}; by hand ⟨:T_uu:⟩ = 4|β|²|h|² − 2√2 Re(ᾱβh²), h(u) = ¾ s^{3/2}(s + i(u−u₀))^{−5/2}. Checks: `int t du for pure |2_g>, s=1.3: 2.3076923075` (expected 3/s = 2.3076923077); `int h^2 du: 3.1e-13`; negative densities present (`min t = −0.2527` at total energy +0.2620).
- N1, H2 itself: 4000 random (θ, phase, s, Gaussian window): `min ratio ∫ψ²t / ((1/12π)∫ψ′²) = −0.5041` (bound −1).
- N2, Theorem T on tuned backgrounds w = −a e^{−((u−u₁)/σ)²}, a ∈ [−1.5, 3] (weight e^{−2w} up to e⁶ on the negative-energy region): 3000 random cases, `min A = +0.000351` (its integrand has negative part −0.000800).
- N3, directed attack (bump centred on the packet, θ ∈ {0.02…0.4}, a ∈ {0.5…4}, σ ∈ {0.1…1.6}, 12 phases; 1500 cases): `min A = +0.005365`.
- N4, non-decaying / unbounded w_u, complete: w = 2 ln cosh u: `A_direct = 0.0282942121052 = (1/12π)∫e^{−2w}w_u²`; w = u²/2: `0.0235078993145` = √π/(24π); e^{2w} = cosh u (T_λλ < 0 for all |λ| > √2): `0.0104166666667` = (1/12π)(π/8).
- N5, barely complete, e^{2w} = (1+u²)^{−1/2} (λ = asinh u grows only logarithmically): w_λ → ∓½, `A_L = 0.0265, 0.0928, 0.2255, 0.4907` for L = 5, 10, 20, 40, slope 2/(48π): A = +∞, the sign Lemma R allows.
- N6, oscillating non-decaying w = 3cos λ: windows L = 0.2, 1, 5, 25 give `−0.02627, 0.02389, 1.0565, 5.2893` against bounds `−0.1175, −0.0235, −0.0047, −0.00094`.
- N7, chart ending at finite u with the geodesic still complete: I = (0,∞), e^{2w} = 1/u + 1 (λ = ln u + u), state t = −1/(48πu²) (vacuum of ln u; saturates Hardy's inequality, so it sits exactly on the boundary of H2): `A_direct = 0.00331572798108` = (1/12π)/8. Hardy ratio on a near-extremiser: −0.9948 for this state, −1.4922 for t = −1.5/(48πu²), which therefore is not a state. (My first run of N7 returned a complex number: numerical differentiation stepped across u = 0. The value above uses analytic derivatives.)

## 4. Scope and caveats
- Theorem T bounds the CFT matter stress tensor. H2 is a theorem for the free scalar on spacetimes globally conformal to Minkowski (Flanagan) and for states in Fewster–Hollands' domain 𝒟; for other states it is a hypothesis, as twod.md's gap (i) says. Matter coupled to the dilaton (spherically reduced models) is not a CFT and is not covered.
- "Achronal ⇒ H1" is tagged INFERENCE in twod.md; I checked the cylinder case (§1 (d)) and the simply connected case is the standard global double-null chart. Not a gap in the cases computed.
- RST: positivity on rays crossing the thunderpop is observed, not proved (state not Hadamard there), and with RST's boundary no null geodesic is complete; twod.md says both. Its "+" reading of the garbled sign in RST (1.8) is confirmed by A4 (`[True, False]`).
- Definition of the ANEC functional: B5 (re-run) gives sharp partial integrals → −∞ for a finite-energy state in flat 2D space. statement.md §3 uses a sharp-cut-off liminf; it should use convergent integrals or smooth cut-offs. The rigidity proof in verify-proof.md §3 is unaffected: with V = F(λ/L)E_i the same index-form argument gives limsup ∫F(λ/L)²R_kk ≤ 0 and K ≡ 0 if the limit is ≥ 0.
- Not checked: Wald–Yurtsever 1991 (not on arXiv); Fewster–Roman, Verch, Kontou–Olum abstracts as cited in twod.md §5 (the last was read in full for task #9).
