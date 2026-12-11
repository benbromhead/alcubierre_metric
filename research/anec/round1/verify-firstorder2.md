# verify-firstorder2.md — Referee report on the revised firstorder.md (task #28)

## 0. Verdict (three lines required by the spec)
- **(a) Theorem 1′ (restated criterion): THEOREM.** Audited line by line (§1); every step holds under (F′a), (F′b), (J). Two small repairs to the surrounding text, neither affecting the theorem (§1.3).
- **(b) "FW's first-order mixed-state geodesic is chronal": INFERENCE.** The author's label is correct. (F′) is not proved for the Lorenz-gauge retarded solution, FW's stated state class gives no position-space decay, and (J) concerns an exact family FW do not construct (§3).
- **(c) "Unsmeared S2 holds at first order about Minkowski": THEOREM for the hypothesis class of Theorem 2, INFERENCE for FW's solutions, OPEN at second order.** Theorem 2's proof has one step that needs a better argument than the one written; I supply it (§2). Quantifiers are per family, as stated.

Referee2's fix list (verify-firstorder.md §6): item 1 done and audited; item 2 **not** done (the author says so); items 3 and 4 done. Tags: PROVED = checked by hand here; VERIFIED = `mcp__proof_finder_proof_finder_math_python` run by me (firstorder.md's block (c) extracted verbatim, and my variant; /tmp/ref28 deleted); SOURCE = gr-qc/9602052 re-fetched.

## 1. Theorem 1′, line by line (PROVED)
Setting: g_ε = η + εh + ε²j_ε, η = −2du dv + dx², curves parametrised by v, L = 8|b|²/(εΔ), ∫_{|v|≤L}λ = O(ln²(1/ε)).
1. *Geodesic equation.* x_A″ = −Γ^A_bc X′^bX′^c + x_A′Γ^v_bc X′^bX′^c with X′ = (u′,1,x′). Leading term −Γ^A_vv = ε(½∂_Ah_vv − ∂_vh_Av): correct. Everything else is bounded by Cλ(ε|x′| + ε|u′| + ε²): the O(ε²) part is h∂h ≤ C²λ² and ∂j ≤ Cλ; the non-affinity term is |x′|·ε‖∂h‖. Null condition: u′ = ½|x′|² + ½εh(X′,X′) + O(ε²), so |u′| ≤ |x′|² + Cελ. Correct.
2. *Bootstrap.* Along γ, ∫∂_vh_Av dv = [h_Av] − ∫(u′∂_u + x′·∂)h_Av; the bracket is ≤ 2C since λ ≤ 1, the rest is O(ε ln²). With ∫|∂_Ah_vv| ≤ M on the tube: |x′(v) − x′(0)| ≤ ε(M/2 + 2C) + o(ε), so |x′| < c₁ε with c₁ = c₀ + M/2 + 2C + 1 and the continuity argument closes. Drift ≤ c₁εL = 8c₁|b|²/Δ; u-drift ≤ 2c₁²ε²L + Cε ln² = o(1). The tube radius R > |b| + 8c₁|b|²/Δ is exactly what keeps γ and the rival inside. Correct.
3. *Rival.* η(ċ,ċ) = η(γ̇,γ̇) − 2w′ + 2x_γ′·bφ′/L + |b|²φ′²/L², and η(γ̇,γ̇) = −εh(γ̇,γ̇) − ε²j(γ̇,γ̇) on γ: the ODE for w is as written. The coefficient of w′ in g(ċ,ċ) is −2 + O(ε), so the ODE is solvable for w′ and raising w′ makes the curve timelike. Grönwall: ∫|x′·bφ′|/L ≤ 2c₁|b|ε, ∫½|b|²φ′²/L² = 2|b|²/L (φ′² = 4 on a set of length L), ½ε|h_vv(c) − h_vv(γ)| ≤ ½ε(|b|m + Cλ|w|); so |w| = O(ε) and ∫|e₁| = O(ε² ln²). Correct.
4. *Integration by parts.* Boundary terms vanish (φ(±1) = 0). The ∂_vh_Av piece becomes −ε∫h_Av b^Aφ′/L = O(ε ln L/L) plus O(ε² ln²). Correct.
5. *Limit.* |T_ε| ≤ ½|b|²m(v) because the segment from x_γ to x_γ + φb lies in the tube; for fixed v, γ_ε(v) → (u0,v,x0) and φ(v/L_ε) → 1; dominated convergence and Fubini (dominated by m) give ∫T_ε → −2∫₀¹(1−s)Φ_AB b^Ab^B ds = −Δ. Uses Φ_AB = −½∫∂_A∂_Bh_vv dv, whose boundary term ½[∂_Ah_vB + ∂_Bh_vA − ∂_vh_AB] vanishes by (F′b). Correct.
6. *Conclusion.* w(L_ε) = εΔ/4 − εΔ/2 + o(ε) = −εΔ/4 + o(ε) < 0. Intermediate-value step in τ and the "causal, not a null geodesic ⇒ timelike related" step (Hawking–Ellis 4.5.10; standard, not fetched) are fine.

**1.3 Repairs to the text around the theorem.**
- Corollary 1 says "b → 0". The tube needed for small b does not shrink: R must exceed 8c₁|b|²/Δ → 8c₁/Φ(b̂,b̂). The corollary is true when (F′), (J) hold on a tube of that fixed radius; the phrase "for every admissible b" covers it, but "b → 0" suggests a local hypothesis suffices. It does not.
- §3 calls the incoming-radiation statement "PROVED up to the interchange of integrals". That is INFERENCE plus one VERIFIED instance. The algebra is right: on shell k_v = k_T²/(2k_u), R̃_vAvB = ½[k_Ak_Ba_vv + k_v²a_AB − k_v(k_Aa_vB + k_Ba_vA)] = O(k_T²), and ∫d²k_T δ(k_T²/2k_u) f = 2πk_u f(0) is finite, so the contribution is f(0) = 0.

## 2. Theorem 2 (PROVED, with one step replaced)
- Φ_AB = ∂_AG_B with G_B := −½∫∂_Bh_vv dv (convergent by (F′a)); Φ symmetric ⇒ G = ∇ψ₀ on ℝ², so Δ(x0,b) = 2[ψ₀(x0+b) − ψ₀(x0) − b·∇ψ₀(x0)] and −Δ has Hessian −2Φ, Laplacian −16πGE (Φ_AA = ∫R⁽¹⁾_vv dv = 8πGE). Note ψ₀ exists although D = ∫h_vv dv itself diverges logarithmically when Q ≠ 0; the revision is right not to use D.
- The written step "adding 8G(E∗ln) gives a harmonic function whose Hessian is bounded and tends to 0, hence vanishes" is not justified as stated: for E merely bounded and integrable, Hess(E∗ln) is a singular integral and need not be bounded. Replacement (PROVED): H := −Δ(x0,·−x0) + 8G(E∗ln) is harmonic; |Δ| ≤ sup|Φ|·|b|² and E∗ln = O(ln|y|), so H = O(|y|²) and is a harmonic polynomial of degree ≤ 2; its constant, trace-free Hessian equals Hess(8G E∗ln) − 2Φ, whose average over unit discs centred at y tends to 0 as |y| → ∞ (Φ → 0; the disc average of Hess(E∗ln) is a boundary integral of ∇(E∗ln), which is O(|Q|/|y|) plus C‖E‖_∞^{2/3}(∫_{B₁(y)}|E|)^{1/3} → 0). Hence the quadratic part vanishes and Δ = 8G(E∗ln)(x0+b) + affine(b), as claimed.
- (E∗ln)(y) = Q ln|y| + o(1) under ∫|E| ln(2+|x|) < ∞; choosing b along a direction in which the affine part does not decrease gives Δ → +∞ when Q > 0; Theorem 1′ applies on the corresponding tube because C, M are assumed bounded in R. Correct.
- Q = 0 with E = K∗I_F, I_F ≥ 0, K̃(0) = 1 ⇒ ∫I_F = 0 ⇒ I_F ≡ 0 ⇒ E ≡ 0. Correct.
- Quantifiers: for each x0 and each differentiable family γ_ε through ℓ(u0,x0) with slope O(ε) there is ε₀(family, x0). No uniformity in x0, and "no null line parallel to k in g_ε" is not claimed. Confirmed.
- The class is not empty: the two-lump and three-lump sources of §4 satisfy every hypothesis.

## 3. Application to Flanagan–Wald: labels confirmed
- SOURCE FW Sec. VI A: states are restricted to two-point data in "the class of smooth functions on Σ × Σ all of whose derivatives are L¹ on Σ × Σ"; App. C repeats it ("all of their spatial derivatives are L¹"). SOURCE FW Sec. VI B: "we shall not need to solve (4.20) for the metric perturbation h_ab; it will be sufficient to work directly with the linearized Einstein tensor." SOURCE FW after (4.20): the reduced-order equation "simply has the form of the classical linearized Einstein equation with a given source". SOURCE FW Sec. V C: in their gauge "h⁽¹⁾_ab λ^aλ^b = 0 throughout M". All four quotes in firstorder.md §3 match.
- Consequence: FW supply no position-space decay of h⁽¹⁾, so neither (F′a) nor (F′b) can be cited; L¹ data do not give pointwise decay of the source; the non-local vacuum-polarisation term was not examined; "Lemma P" is named but neither proved nor fetched. (F′) for FW's retarded solution is therefore **unproved**: INFERENCE for the Schwartz-data example (6.46)–(6.50), OPEN for the class as stated. I agree with both labels.
- (J): FW give a formal expansion, not an exact family g_ε with a second-order remainder controlled out to |v| ~ 1/ε. An assumption, correctly labelled.
- Gauge: in FW's gauge (F′a) is trivial and Φ ≠ 0 then forces (F′b) to fail; the theorem must be used in a chart Cartesian at both ends. Correct.
- So "chronal" for FW's candidate rests on two unproved hypotheses and remains INFERENCE. Nothing I ran points the other way.

## 4. Numerics
- Block (c) of firstorder.md, extracted and run unchanged: output identical to the printed one. Lumps: v·‖h‖ = 2.273, v²|∇_⊥h_vv| = 1.492, `Delta[h_vv] = +10.17763 ; Delta[curvature] = +10.17763`, Φ_AB(x0) = (3.8178, 0.1179, 3.3974) = −Hess D/2. Wave: v·‖∂h‖ = 1.2102 at v = −1e4 (so (F) fails, (F′b) holds), v²|∇_⊥h_vv| = 1.026e-4, Δ = 0.00000.
- My adversarial source (same code, sources and line changed): an ultra-relativistic lump nearly collinear with k (m = 0.6, a = 0.8, β = (0.05, 0, 0.97)), a negative-mass lump (m = −0.9, a = 0.5, β = (0.1, −0.2, −0.6)) and a transverse mover (m = 0.5, a = 0.3, β = (0, 0.6, 0)); line ℓ(u0 = −0.4, x0 = (0.15, 0.1)), y = (2.5, −1.5); Q_i = (0.0535, −1.3256, 0.4419), Q_tot = −0.83019.

| | v = −1e4 | −1e2 | +1e2 | +1e4 |
|---|---|---|---|---|
| v·‖h‖ | 464.9 | 595.3 | 372.6 | 462.7 |
| v·‖∂h‖ | 2.789 | 418.1 | 185.2 | 2.766 |
| v²\|∇_⊥h_vv\| | 2.438 | 2.506 | 2.412 | 2.437 |
| v²\|Hess_⊥h_vv\| | 2.5e-3 | 0.546 | 0.139 | 2.4e-3 |

  (F′a) and (F′b) hold (large constants from the boost). `Delta[h_vv] = +5.70903 ; Delta[curvature] = +5.70903`; closed form D(x0) + ∇D(x0)·b − D(y) with D = −4ΣQ_i ln(|x − x_ci|² + a_i²): `+5.70903`. Φ_AB(x0) = (−9.2135, −1.8015, −19.8902) is negative definite, so this line is locally fastest and has first-order ∫R_vv dv = Φ_AA = −29.10 < 0, yet Δ > 0 for the far rival: the tangent-plane criterion, not the local one, decides, also when Q_tot < 0. Adding Referee2's vacuum packet changes nothing: v·‖∂h‖ = 3.674 at v = −1e4, Δ = +5.70903 in both forms.
- Not re-run: exact-geodesic ε-scaling (Referee2 did 18 runs for the old statement; the new proof uses a subset of that error budget).

## 5. What remains open, exactly
1. Lemma P: a weighted pointwise decay estimate for Lorenz-gauge retarded potentials of FW's reduced-order source, including the non-local kernel term, for a state class with pointwise (not L¹) decay.
2. An exact family, or a controlled second-order remainder over |v| ≲ 1/ε, to discharge (J).
3. Second order (pure first-order states): untouched; baseline ~1/ε², no error budget.
