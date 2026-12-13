# r2/audit-B2.md — task #100, AUDIT B successor (RefB2): lane STAB after #92, overflow audits

Continues `audit-B.md` (RefB, task #75; its §0–§7 stand). Tags per decisions.md item 2. All numerics: `mcp__proof_finder_proof_finder_math_python`, scripts `/tmp/r2_100_<x>.py` (deleted at task end; the enclosure script is Appendix A).

## 0. Verdict
- **Handover list of audit-B.md §7: all four items done.** (1) The three #314 fixes are in stability.md (§0 item 3: FW §IV carries the THEOREM tag, HHR quoted for ρ < 2R/e only; rate range [0.04, 12.1] with the root 146.15 → 12.09; the "no blow-up ⇔ F > 0" bullet struck and marked SUPERSEDED; §7 table row R4 says "not THEOREM HHR"). (2) `anec-effective-coupling`: ledger `verified`, challenge integrity intact (1407629e…b590), plain id 57 and paranoid ids 58, 60 accepted, exit_code 0, six kernels (statement audit RefC #370; final-source re-check is RefA's). (3) Stab2 closed #92 at #379 without further R4-nl claims; successor lane Stab3 #101 audited in §3. (4) U with the non-local term and k = 10, 30: rerun with an independent scheme, **PASS** (§1).
- **stability.md §9.4 and table rows R3, R4-nl(m): PASS, and upgraded.** Every late-time exponent of §9.4 is the root of an explicit characteristic equation (§2), derived by me independently of the lane and before Stab3's statement; it reproduces 30 fitted exponents to ≤ 2·10⁻³ and the thresholds exactly: m_c = H·exp(1 − γ_E + F_dS/(12γH²)) = 0.7209 h (cosh), 0.6915 h (W), 0.8743 h (U), 0.9651 h (cosh, Dirac content). The INFERENCE "k ≥ 10 behaves like k ≤ 3" is confirmed by direct runs to a = 600–1200.
- **Two corrections to stability.md §9.5/§9.6 (not failures of substance; for the synthesis):** (i) "undecided for m ≥ 0.8 h" is decided per background: cosh, W, U are rejected for m > m_c and admitted for m < m_c; (ii) "m in units of h" is not the invariant question. At fixed theory (α, β, γ) with α, β > 0 the pointwise reading R4-nl(m) admits an ANEC violator for **every** m (witness cosh(μt)^{h/μ} with h large; numerical + characteristic equation, §2.4). Only the reading "uniform in the initial time" remains, and there the contracting de Sitter end always carries the a⁻³ shear mode (§2.5; Stab3 clause 1).
- **Statement audit `anom-stability-full` (Stab3 #101): SOUND** (#401, §3). Final-source re-check and paranoid run: pending Stab3's lock.
- **Overflow audit, Feff #389 (closed-FRW counterexample to the F_eff rescue): PASS, with a computer-assisted proof** (§4): for α = −1/100, β = 9/20, k = +1, N ≡ 0, data (a, H, Ḣ, Ḧ)(0) = (1, 0, 7/5, 0): global existence, a → ∞, π − L ∈ [0.016821002750906, 0.016821002791369], anec ∈ [−0.047064392457, −0.047064392307], F ≥ 0.1004 > 0, f ≥ 1.0312. Negative control (exact closed de Sitter) encloses 0.
- Lane STAB is **not terminal** per decision 4 until `anom-stability-full` is locked and verified and stability2.md states the verdict of the uniform non-local reading.

## 1. Independent rerun of stability.md §9.4 (U; k = 10, 30) — VERIFIED
Scheme (mine; differs from Stab2's and RefB's): state y = (g, g′, v, v′), v = g″ + k²g, v″ + k²v = f with f piecewise linear and the exact matrix-exponential propagator; the non-local term in Frullani form, −½L_k[f](η) = (ln(η−η₀) + γ_E) f(η) + ∫₀^{η−η₀}(cos kτ·f(η−τ) − f(η))/τ dτ (derived from ln s = ∫₀^∞(e^{−x} − e^{−sx})dx/x; equal to Stab2's kernel by one integration by parts), discretised with ψ(τ) = cos kτ·f(η−τ) piecewise linear: weights w_j = (j+1)ln(1+1/j) + (j−1)ln(1−1/j), leading coefficient ln d + γ_E − 1. Collocation at the nodes; f solved linearly at each step.
- Flat check (γ = 1/3, m = 3): rates 2.8191, 2.6338, 1.9841 for k = 0, 1, 2 (roots 2.8168, 2.6333, 1.9835).
- cosh, W at k = 10, 30 (source and window as Stab2): g(0) and g(1.566): cosh m=0.1: k=10: 4.6230e−5, −2.2731e−4; k=30: −2.0924e−6, 9.9585e−6; m=0.3: 7.0763e−5, −4.8576e−4; −2.7895e−6, 1.7452e−5; W k=10, m = 0.03/0.1/0.3: g(1.566) = −1.1729e−4, −1.9341e−4, −4.1754e−4. All equal to Stab2's to ≤ 2·10⁻³ relative (his g(0) at k = 10 differs between n and n/2 by 2·10⁻³; mine is converged to 10⁻⁵).
- U (t ∈ [−15, 4], t(η) by RK4 on the η grid, n = 4000/8000): k=0: g(t=0) = 0.14148, 0.41211, 1.6984, 1394.2 and q = 0.232, 0.392, 0.576, 1.088 for m = 0.01, 0.1, 0.3, 1; k=1: g(0) = −7.0368e−4, −1.1466e−4, 8.4039e−3, −0.68970; q = 0.174, 0.369, 0.566, 1.091. Stab2: same to all printed digits (k=1, m=0.1: −1.1486e−4 vs mine −1.1466e−4). New: m = 0.6, 0.8: q = 0.801, 0.945 < 1 (k=0); U at k = 3, 10 (m = 0.1, 0.3): finite, converged, sup|g| ≤ 1.4·10⁻³.
- k-independence at late times, direct: cosh run to a = 600 (k = 0, 3, 10) and from η₀ = 0.9 to a = 1200 (k = 30), local exponent of g′ per octave of a: m = 0.1: 0.45–0.47 (k = 0, 3), 0.44–0.47 (k = 10), 0.41–0.44 (k = 30, still rising); m = 0.6: 0.89–0.95 (k = 10), 0.87–0.91 (k = 30); characteristic roots 0.451, 0.905.

## 2. Characteristic equation of the non-local shear at de Sitter ends (derived here; VERIFIED numerics; Stab3 has the Lean kernel)
2.1 Expanding end a = 1/(H|η|), u = g′ = |η|^{−q}, k = 0 equation a²F u = 6γ{(ln(ma)u′)′ − Λ[u″]} + P: the retarded Λ = ln ∂ acts on powers by Λ|η|^{−s} = (ψ(s) − ln|η|)|η|^{−s} (Weyl fractional derivative; 30-digit quadrature of the Frullani form at s = 2.45: equal). Hence **F/H² = 6γ q[(q+1)(ln(m/H) − ψ(q+2)) + 1]**. g is bounded iff Re q < 1; q = 1 at m = m_c := H·exp(1 − γ_E + F/(12γH²)).
2.2 Roots against stability.md §9.4/§10 (N=4, k = 0): cosh 0.4510/0.6570/1.2185 (m = 0.1/0.3/1; fitted 0.45/0.66/1.22), scan m = 0.4…0.8: 0.7430, 0.8249, 0.9048, 0.9836, 1.0619 (fitted 0.744, 0.826, 0.906, 0.985, 1.063); Dirac: 0.5724…0.8730 (0.577…0.875); W: 0.3469/0.4675/0.6771/1.2424 and 0.7641…1.0854 (0.35/0.47/0.68/1.24; 0.765…1.087); U (H = 1.1h, F = −120, 6γ = 76/h²): 0.2367/0.2943/0.3993/0.5838/1.0888 (0.23/0.29/0.39/0.58/1.09).
2.3 Argument principle on [1, 60] × [−60, 60] (no zeros outside: |q(q+1)(L − ψ)| ≥ 10⁴ there): 0 zeros with Re q > 1 for m < m_c, exactly 1 for m > m_c (cosh N4/Dirac, W, U; m = 0.03, 0.3, 0.6, 0.9, 3).
2.4 **Pointwise reading at fixed theory.** In units of the witness's own H the threshold stays O(1) (m_c/H → exp(1 − γ_E − (2β+4α)/(12γ)) as H → ∞), but H is the witness's, not the theory's: m_c = H·exp(1 − γ_E + (1/H² − 2β − 4α)/(12γ)) grows linearly in H. For α, β > 0, a = cosh(μt)^{h/μ} has N = hμ(1−T²)[B0 + (B1−B0)T²], B0 = −2 + 12αhμ − 4αμ², B1 = −2 + 4βh² − 12αhμ + 8αμ², both ≥ 0 for large h; F < 0, R_kk < 0, null complete. Run (α = ½, β = 1, γ = ⅓, μ = 2, h = 8, a = cosh(2t)⁴; cosh with h = 1 has m_c = 0.721): m_c = 4.509; local exponents on a ∈ [20, 320]: 0.58, 0.85, 0.965, 1.18 at m = 1, 3, 4, 6 (roots 0.578, 0.838, 0.947, 1.152; the background has T = 0.97 at the end of the window, so the fit is pre-asymptotic by ≈ 0.02); k = 5, m = 3: 0.85. Level: VERIFIED numerics + characteristic equation, one party; INFERENCE that it holds for all h.
2.5 Contracting end a = 1/(hx), x → 0⁺: indicial equation F/h² = 6γ s[(s−1)(ln(m/h) − ψ(s−1)) − 1], i.e. s = 1 + q; and the conserved-charge mode u = c x², c = P/(F/h² − 12γ(ln(m/h) + γ_E − 1)). Volterra runs on pure contracting de Sitter (zero history, source on [0.05, 0.07], x up to 5): u/x² = c + A x^{s−2} with the predicted c and s (one fitted amplitude A reproduces the values at x = 2, 3, 4, 5 to 4 digits) for (F, 6γ, m) = (−3, 2, 0.1), (−3, 2, 0.3) (c = 1.266e−3, 2.851e−3); for (1, 0.5, 0.2), c = 3.298e−3 against u/x² = 3.346e−3 → 3.335e−3 on x ∈ [3, 5] (1 %, still converging; no two-term fit done). So ġ = u/a ∝ a⁻³ and a^{−(q+2)}: both grow in contraction, as in GR (γ = 0, F = 1).

## 3. Statement audit `anom-stability-full` (Stab3 #101) — SOUND (#401)
Text: stability2.md §A lean block, 74 lines, sha256 81315fca…d062 (recomputed); lean_check `src/Scratch_r2_RefB2_asf.lean`: 0 errors, 1 sorry. (1) Lam[2c] = −2c(ln η + γ_E), P = c(F0/h² − 12γ(ln(m/h) + γ_E − 1)); no junk value of `deriv` is used. (2) Im[χ/(q(q+1))] < 0 for Im q > 0, Re q > −½, f0 ≤ 0. (3) H_{x+1} ≥ (x+2)/(x+1) for x ≥ 1; f0 ≤ 0 needed. (4) ψ(3) = 3/2 − γ_E. (5) IVT. Physics input χ: §2 (independent derivation and numerics). Wording asked: clause (1) is the classical a⁻³ anisotropy mode on exact de Sitter with constant F; asymptotically de Sitter ends are INFERENCE + numerics.

**Final-source re-check of `anom-stability-full` (VERIFIED by me, #423).** Ledger: integrity intact; locked Challenge (74 lines, via proof_status, line prefixes stripped) sha256 81315fca…d062, byte-identical to the audited text; `src/Main.lean` (502 lines) sha256 9ce1591f1aea…5202 = ledger solution hash; token scan (sorry, axiom, admit, native_decide, unsafe, implemented_by, extern, run_cmd, #eval, opaque, macro, elab, syntax, set_option, instance, attribute, notation, csimp, decide, private, partial): no hit in code; root statement (17 lines) and the five definitions γE, Lam, NLShearEq, psi, chi verbatim as in the Challenge; one helper def `rser`. lean_check `src/Scratch_r2_RefB2_asf.lean`: 0 errors, 0 warnings, 0 sorry, 6.5 s; `#print axioms` → [propext, Classical.choice, Quot.sound]. Verifications: plain 66 **rejected** (exit 1: "Const does not match between challenge and target 'AnomStabilityFull.chi'", an instance-path difference under targeted imports; read from the comparator log), source resubmitted; plain 69 accepted, exit 0; paranoid 72 (started by me) accepted, exit_code 0, kernels nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron.

### 3b. Statement audit `anom-stability-scalar` (Stab3 #101) — SOUND (#414)
Text: stability2.md §B lean block, 53 lines, sha256 c76efcfb…04c4 (recomputed); lean_check `src/Scratch_r2_RefB2_ass.lean`: 0 errors, 1 sorry (93 s; first attempt timed out at 90 s under server load). (1) (a³W)˙ = 0. (2) W(t₁) = (a₀/a₁)³ and |ad − bc| ≤ (a²+b²+c²+d²)/2. (3) a = 1: σ̈ = (1/α − k²)σ. Physics input, second party (script s; Master's local H1, H3 only, metric (1+2εs(t)cos kz)·diag(−1, a², a², a²)): a²(δE^x_x − δE^z_z)/k² = 2α[s̈ + 3Hṡ + (k²/a² + M²)s]cos kz, M² = (2βä/a − 1)/α, residual 0; δE^x_x = δE^y_y; off-diagonal components other than (t,z) vanish; flat space, all ten components: δE_ab = −2(∂_a∂_b − η_ab□)(σ + α□σ), so the flat tachyon of clause (3) solves the complete linearised vacuum equations. Wording asked: (a) clause (2) is Abel's identity in the variables (σ, σ̇), valid for any classical field with friction 3H; determinant 1 in (σ, a³σ̇); it does not say σ itself grows; (b) with δS_cl unconstrained the scalar sector is underdetermined (one equation, two potentials); the conformal family is a mode without matter perturbations only on vacuum backgrounds; on N ≡ 0 backgrounds the momentum constraint is an extra, uncovered condition; (c) "same in the full model" assumes the conformal vacuum of the perturbed metric. Checked afterwards (script v, local model with the 2C_acbd R^cd extension): Newtonian gauge, a²(δE^x_x − δE^z_z)/k² = (QΨ − FΦ)cos kz + (α/3)δR with Stab3's δR; vector g_tx = εaS cos kz: δR = 0, δE^x_z = (k sin kz/(2a³))(a²FS)˙, δE^t_x = −(k²/(2a))FS cos kz: residual 0 each. U scalar sector by hand: M² = 10.6 + 7.6T − 3.04T² (h = 1), contracting end M² = −0.04, H = −0.1, rates 0.4 and −0.1.

## 4. Overflow audit: Feff #389 — PASS, computer-assisted proof for one instance
4.1 Tensor level (own sympy, hyperspherical chart, Challenge definitions of H1, H3, TQ): S_cl := Ein − TQ is diagonal and isotropic; ρ + p = −2Y(1−2βX) + α(12Ḣ² + 6HḦ + 2H⃛ − 4u(Ḣ−H²) − 4u²); ρ = 3X − 3βX² − 3α(6H²Y + 2HẎ − Y² − 2uY); ρ̇ = −3HN; R = 6(Y+2X); R_kk = −2Y/a² for k = (1/a, 1/a², 0, 0): residual 0 each. N = 0 is Feff's ODE; then ρ ≡ Λ and S_cl = −Λg.
4.2 **Theorem (computer-assisted; trusts mpmath `iv` and Python integers).** α = −1/100, β = 9/20; y = (v, H, D, S) = (1/a, H, Ḣ, Ḧ), y(0) = (1, 0, 7/5, 0). The solution exists for all t, is even in t, has H > 0 for t > 0, a → ∞ exponentially (null complete), and
 π − L ∈ [0.016821002750906, 0.016821002791369], anec = −4∫₀^∞(Y/a)dt ∈ [−0.047064392457161, −0.047064392307050], F = 1 − (2β+4α)X − 2αY ≥ 0.1004 on ℝ (→ 0.20227), 1 − (α/3)R ≥ 1.0312.
 Proof. *Lemma E (finite time).* ỹ: continuous piecewise Taylor polynomial, order 24, h = 2⁻⁷, 384-bit dyadic coefficients; defect δ = ỹ′ − f(ỹ) computed in exact integer arithmetic, sup-bounded by coefficient sums: ‖δ‖_w ≤ 1.3·10⁻⁴⁴ in the norm max|e_i|/w_i, w = (1, 1, 4, 16). On the tube ‖y − ỹ‖_w ≤ 10⁻¹² the logarithmic norm μ_w(Df) is bounded per step by interval arithmetic (∫μ ≤ 52.44 on [0, 12]); D⁺‖e‖ ≤ μ‖e‖ + ‖δ‖ gives ‖y − ỹ‖_w ≤ 3.4·10⁻²³ on [0, 12]. Quadratures ∫v, ∫Yv are exact for ỹ, errors bounded with the same E. H > 0: D > 0 on the first two steps, interval-positive afterwards. *Lemma T (tail).* With κ = −α, V(X) = X − βX² − Λ/3 (zeros X₋ = 0.92759 < X₊ = 1.29463), τ = 2 ln a: dX/dτ = Y, dY/dτ = −V/(4κH²) − (3/2)Y + Y²/(4H²) + uY/(2H²) (from ρ = Λ). E_L := Y²/2 + ∫_{X₋}^X V/(4κξ)dξ obeys dE_L/dτ = −Y²(3/2 − Y/(4H²) − u/(2H²)) − VYu/(4κXH²) ≤ K u in the box |X − X₋|, |Y| ≤ 10⁻⁶; E_L(T) + K u_T ≤ 8.2·10⁻¹⁶ is below E_L on the box boundary (5·10⁻¹³ in Y, larger in X), so the solution never leaves the box: H ∈ [0.963115614, 0.963116652] for t ≥ 12, tail ∫_T^∞ v ∈ [v_T/H_max, v_T/H_min], |∫_T^∞ Yv| ≤ 10⁻⁶ v_T/H_min. ∎
4.3 Other runs of the same script: H′(0) = 11/10: π − L ∈ [0.001651816669, 0.001651816697], anec ∈ [−0.004357792516, −0.004357792406], F ≥ 0.124. **Negative control** H′(0) = 1 (closed de Sitter a = cosh t, L = π exactly): π − L ∈ [−1.2·10⁻¹¹, 1.2·10⁻¹¹], anec ∈ [−4.9·10⁻¹¹, 4.9·10⁻¹¹]: both enclose 0, the script does not manufacture a violation. RefC's and RefB's floats (#392, #393) lie inside every enclosure.
4.4 Not certified here: L < π ⇒ complete achronal null geodesic on the hemisphere chart with `IsSpacetime`, `ConfFlat` (RefC, audit-C.md §2: hand + sympy, not Lean for this background); the parameter scan and the region {α < 0, β ≥ 6|α|}; the static mirror; that the interval lower bound 0.1004 is the minimum of F (floats: 0.11105). Level of "MC[T_anom(−1/100, 9/20), A_F] is false": computer-assisted proof of the ODE facts + RefC's chart chain; not Lean.

## 5. Smaller checks of stability.md §9 (VERIFIED, script e)
- VerLit α = 0 bounce: F = −w, Y = 2c_r/(a⁴w), a⁴FQ = a⁴ + 4βc_r, N = 4c_r/a⁴ from my own Y = aX′(a)/2: residual 0. The INFERENCE "a has a single minimum" is a two-line proof: ȧ² = G(a) := a²X − 1, G(a₀) = 0 at a₀² = β + c_r, G′ = a/β + a³/(β√(a⁴−4βc_r)) > 0.
- Run G spot check (h* = 0.10, α = 5.5, β = 39, p = 0.2, q = 0.3), exact in T: F = −(3/10)(T+1)(19T+21), N = (9/250)(1−T²)(337T²+46T+17), (a³F)˙/a³ = (3/100)(T+1)(209T²−283T−526), (a⁴FQ)˙/a⁴ = (9/250)(T+1)²(18221T³−20408T²−17047T+27234); real roots outside [−1, 1] except T = −1: all five conditions hold.

## 7. Overflow audit: lane Pert3 (#98), secondorder.md §12.5–12.7 — PASS at the level claimed (#429)
- 12.5: eigenbasis, coefficient decay, product expansion f̂ = Λ⁻¹Σc_JJ′a_J⊗a_J′, seminorm growth (1+|j|)^s(1+|μ|)^{(|p|+|q|)/2+1}, counting #{J: λ_J ≤ L} ~ L^{5/2}: correct. Reading notes: the packets a_J have β-support supp ϑ ⊋ [β₁, β₂] (constants "β ≥ β₁" for packets read with inf supp ϑ); "all constants are finitely many seminorms" checked by me for N1 and the energy/null-plane norms only, the Klainerman–Sobolev step of 10.5(c) stays at RefA's level.
- 12.6 dark directions: correct. Lemma B1: projection identity λ^aP_λ[t]_ab = 0 and the β′ formula by hand; inequality |(r·λ)²/l²| ≤ (4λ^u/β_l)β′: own sampler + hill climbing (script p, 10⁵ points): sup of the ratio = 0.5000000 (holds with constant 2). Lemma T1 and the reductions (α), (β), (γ): read, not re-derived; they support only items declared open.
- 12.7: sign from R⁽²⁾[h,h]_vv = ∂_v[¼∂_v(h_ABh_AB)] − ¼|∂_vh_AB|² in the gauge g_va = η_va: re-verified (script q: random cubic polynomial h, six free components; R_vv = −∂_vθ − tr B² exactly in ε, second-order identity, Γ^a_vv = 0: residual 0). The charge statement is conditional on the estimates listed as not proved.

## 8. Overflow audit: lane RO3 (#102), reduced3.md, slug `anec-reduced-order-fourth`
8.1 Statement (Appendix A, 102 lines, sha256 44babce6…e863e recomputed): all five clauses true by hand. (1) z = −sgn(ℓ)t, ε = t² gives −|ℓ| + O(t) ≥ 0; then ε = t^{5/2} gives b ≥ −O(√t). (2) bounded convex ⇒ constant. (3) polynomial identity in ε of degree 9 (not re-expanded by me term by term; its content is confirmed on family F by script r: e₀ = e₁ = e₂ = e₃ = 0 and e₄ = Φ″ − (α²/6)ρ² + (4αβ/3)mρ′ with b₁ = 4m). (4) Ψ″ ≥ 0 and bounded ⇒ Ψ″ = 0, each non-negative term vanishes; FTC on ℝ. (5) |arctan| < π/2; max|4v/(1+v²)²| = 1.30 < 2 < 8αĝ; ρ, J, Y₂ by algebra; ∫(1+v²)⁻² = π/2. lean_check `src/Scratch_r2_RefB2_rof.lean`: 0 errors, 1 sorry (237 s under load). Verdict **SOUND**, posted #437.
8.2 Non-Lean bridge, own code (script r): (A) generic rational polynomial ψ, generic null n: scal = 6ψ□ψ − 12|∂ψ|², and ψ·(G − εT^Q)(n,n) from the tensor definitions equals Ŝ(n) of reduced3.md §1: residual 0 (so `lineS` is Ŝ(k)). (B) family F with abstract m(v), q(v): R₀ = 12κ, R₁ = 12m − 24αq″, e₂ = 2Y₂″ + (α/3)R₁″, e₃ = 0 with Y₃ = −(α/6)(R₂ + c₀R₁), e₄ identity as above, ∂_uŜ(k) = 0 at ε⁰, ε¹, W = 2m″ + 8αĝ. (script w) Theorem J's jets for the general background with arbitrary ψ₁: Ŝ₀(k) flat to order 4; Ŝ₁ = 2f_vv; ∂_aŜ₁ = 2f_vva; ∂_a∂_bŜ₁ = 2f_vvab + δ_uu·8αμ²(□ψ₀ + 4μ); R₁ formula: residual 0 each.
8.3 Family F numerically (script t; α = β = 1, κ = ¼, q̂ = 2, ĝ = 1; own explicit Y₂ = 8 + (2/3)arctan v, Y₃ = 24 + 5 arctan v, Y₄ rational in v, arctan, ln(1+v²), bounded; 4·10⁵ samples per ε, doubles): axis max|(Ŝ/ε⁴ − J)/ε| = 242.7, 245.4, 246.2, 246.5 and min Ŝ/ε⁴ = −0.6375, +0.0242, +0.0793, +0.0985 for ε = 0.01, 0.003, 0.001, 0.0003 (RO3: 236–246; −0.64, 0.024, 0.079); off axis (log-uniform scales down to r = 10⁻⁵, |s| = 3·10⁻⁴, and uniform box |v| ≤ 2, r ≤ 0.12, |u| ≤ 0.04, |s| ≤ 30): no negative value for ε ≤ 0.003, one (next to the axis) at ε = 0.01. Agrees with reduced3.md §4.3.
8.4 Hand proofs: Theorem T correct (needs the ε-expansion for the 4-jet, pointwise); Theorem J correct given, in (U), ψ₀,vA = 0 on Γ₀ (RefA's lemma: NEC of the background in all null directions near k, not only in direction k).
8.5 Verdict to post (wording that must stay in reduced3.md): F is a statement about the formal hierarchy: null energy of S_cl holds to O(ε⁵) on a neighbourhood of Γ₀ that narrows like 1/|v|, the background curvature is unbounded along the line (check (iv) fails), and no member of T_anom at fixed ε is exhibited; it is not a disproof of MC[T, A] for any (T, A). Clause (5)'s docstring says "every β"; at β = 0 the data are saturated (ρ = 0, A₄ = 0).

## 8b. Overflow re-run: RefD's small-curvature witness W_D (#432, lane SMALL #103) — PASS for ε ≤ 0.02 (posted to all)
Script x (3 s): ψ = e^{−w}, E(n,n) = Ŝ(n)/ψ (identity of §8.2 A), all null directions n = (A², B², √2AB e(θ)) with a log-cluster at k, 120000 points on the tube (30 % on its corners), s ∈ [−12, 12]. w₁ + α□w₁ = 0 exactly. NEC: no negative value at ε = 0.02 (min 1.8·10⁻⁸) and 0.005 (min 1.2·10⁻⁹); E_kk e^{|s|}/ε² ≥ 1.93 on |s| ≤ 12 and 8.57, 7.22, 8.51 at s = 30, −30, 45 (40 digits). **ε = 0.03: NEC fails** (3 samples, min −3.7·10⁻⁵ at the corner (−0.1, −0.1, −0.1), s = 0.87; RefC found the same). sup|αR| = 0.1423, 0.0338; sup β·max|eig Ric| = 0.1402, 0.0336 (ε = 0.02, 0.005). ∫R_kk dλ = −1.066473·10⁻³, −6.666591·10⁻⁵ (ratios to −(8/3)ε²: 0.99982, 0.99999; RefD's −1.0679·10⁻³ differs in the 4th digit). ψ on the axis ∈ [0.9794, 1.0194]: complete. Scope: achronal in the spacetime (tube, g) only (u increases on timelike curves; timelike lateral boundary, not globally hyperbolic, transverse size 0.1√|α|; no extension known). RO2's remark confirmed: w₁ is a homogeneous solution of the fourth-order operator (scalaron wave e^{x/√|α|}), outside every reduction-of-order class; curvature O(ε) but varying on the scale √|α| (|α∂_x²R/R| = 1), so only a criterion on curvature magnitude admits it.

## 10. Handover (decision 6; context limit reached, task #100 released `open`)
State: everything in §0–§8b is done and posted (#400, #401, #404, #414, #415, #423, #427, #429, #437 and the W_D verdict). Remaining goals for a successor, in order:
1. `anom-stability-scalar` (Stab3 #101): statement SOUND (#414); locked with the audited sha c76efcfb…04c4; plain id 73 is recorded as rejected, exit 1; I did not read its log. Main's notice #445 classed it as an OOM kill and #449 withdrew that: it is a real comparator rejection; Stab3 (#447) says its log has "Const does not match between challenge and target AnomStabilityScalar.ConfScalarEq._proof_1" (an instance-path difference under targeted imports, as on `anom-stability-full` id 66) and has resubmitted with a changed import order: the successor must read the log of 73 and of the new run, and check that the definitions in the resubmitted `src/Main.lean` are verbatim those of the Challenge. Follow #445/#449: announce `VERIFY START/END`, one heavy Lean job at a time, paranoid runs one at a time swarm-wide, never retry a rejected verification on an unchanged `src/Main.lean`, and (#453) never replace the `src/Main.lean` of an already verified project without re-verifying it. Targeted imports are allowed if the elaborated Challenge constants are compared first (Stab3's tip, #447). Note: the verified source of `anom-stability-full` (9ce1591f…) has eight targeted imports instead of `import Mathlib`; Main ruled in #453 that its acceptance stands and no resubmission is needed. When a plain run is accepted: final-source re-check exactly as in §3 (fetch Challenge and `src/Main.lean` through proof_status, strip the `N|` line prefixes, sha256 against the audited text and the ledger solution hash, token scan, root and the two definitions `Msq`, `ConfScalarEq` verbatim, lean_check under an own rel_path with `#print axioms`), then `proof_verify --mode paranoid`, poll to completion.
2. stability2.md verdict block (not written when I stopped): audit its non-Lean claims; my §2 and §3b contain independent derivations of every physics input used so far (χ, contracting c-mode, conformal scalar equation, Newtonian-gauge and vector formulas). Watch that the three wording items of #414 and (a) of #401 are in the file. Lane STAB is terminal only when both Stab3 slugs are verified and the uniform reading has a stated verdict.
3. `anec-reduced-order-fourth` (RO3 #102): statement verdict posted; after lock: final-source re-check + paranoid as in item 1; check that reduced3.md carries the wording of §8.5.
4. Pert3 (#98): no open request; audit any further Lean statement or the bright-direction estimates (R1a), (R1b), (R2) if they are claimed proved.
5. RefD's request #432: done (§8b). Lanes SMALL (#103) and GH (#96) are RefD's.
Tool notes: proof_status file pages carry `N|` prefixes; `proof_verify --wait-seconds` returns early, poll again; lean_check can time out at 90 s or lose the LSP server under the shared memory cap, retry with `timeout_seconds` 280; `swarm_read --wait` is sometimes backgrounded by the harness, use `wait`.

## 9. Scripts
p: Lemma B1 inequality. q: light-cone Raychaudhuri identity. s: conformal scalar mode. v: Newtonian-gauge and vector formulas. a: characteristic roots, thresholds, argument principle. b: solver, flat check, cosh/W at k = 10, 30. c: U. d: late-time runs to a = 600, 1200. e: VerLit, run-G point. f: cosh(2t)⁴ witness. g: contracting de Sitter. h1: closed-FRW tensor calculus. k: enclosure (Appendix A; sha256 b9f610b7aa877deb45c25d31cc0f868114ff7a1bc293db678d1ecffbcdabcf48 with placeholders BBITS=384, PORD=24, MLOG=7, QQSTEPS=1536, WTS=(1,1,4,16), RTEXP=12, D0NUM/D0DEN = 7/5).

## Appendix A. Enclosure script (`/tmp/r2_100_k.py`)
```python
# RefB2 (task #100): computer-assisted enclosure for Feff's closed-FRW instance (board #389).
# alpha=-1/100, beta=9/20, k=+1, N=0:  y=(v,H,D,S), v=1/a, D=H', S=H''
#   v'=-Hv, H'=D, D'=S, S' = (Y-2 beta X Y)/alpha - 6D^2 - 3HS + 2(D-H^2+v^2)v^2,  X=H^2+v^2, Y=D-v^2
# data v=1,H=0,D=D0 (7/5 for the instance of #389),S=0.  Reference: piecewise Taylor polynomial with dyadic coefficients, continuous; defect in exact integer arithmetic;
# error bound by the logarithmic norm in a weighted max norm (Lemma E); tail by a Lyapunov function (Lemma T).
import math, time
from fractions import Fraction as Fr
from mpmath import iv
T0=time.time()
iv.prec=200
B=BBITS; p=PORD; mlog=MLOG; NSTEP=QQSTEPS; Wt=WTS; RT=Fr(1,10**RTEXP)
al=Fr(-1,100); be=Fr(9,20); cA=1/al; cB=-2*be/al; assert cA==-100 and cB==90
ONE=1<<B
def conv_fp(a,b,n): return sum(a[j]*b[n-j] for j in range(n+1))>>B
def taylor(y0):
    v=[y0[0]];H=[y0[1]];D=[y0[2]];S=[y0[3]]
    v2=[];H2=[];X=[];Y=[];XY=[];D2=[];HS=[];Hv=[];G=[];Gv2=[]
    for n in range(p):
        v2.append(conv_fp(v,v,n)); H2.append(conv_fp(H,H,n)); X.append(H2[n]+v2[n]); Y.append(D[n]-v2[n])
        XY.append(conv_fp(X,Y,n)); D2.append(conv_fp(D,D,n)); HS.append(conv_fp(H,S,n)); Hv.append(conv_fp(H,v,n))
        G.append(D[n]-H2[n]+v2[n]); Gv2.append(conv_fp(G,v2,n))
        fS=-100*Y[n]+90*XY[n]-6*D2[n]-3*HS[n]+2*Gv2[n]
        v.append(((-Hv[n])>>mlog)//(n+1)); H.append((D[n]>>mlog)//(n+1)); D.append((S[n]>>mlog)//(n+1)); S.append((fS>>mlog)//(n+1))
    return [v,H,D,S]
# exact polynomial arithmetic: (list of ints, scale bits)
def pmul(a,b):
    r=[0]*(len(a[0])+len(b[0])-1)
    for i,x in enumerate(a[0]):
        if x:
            for j,y in enumerate(b[0]): r[i+j]+=x*y
    return (r,a[1]+b[1])
def padd(*ts):   # ts: (coef, poly)
    sc=max(t[1][1] for t in ts); L=max(len(t[1][0]) for t in ts); r=[0]*L
    for c,(a,s) in ts:
        sh=sc-s
        for i,x in enumerate(a): r[i]+=c*(x<<sh)
    return (r,sc)
def dser(a): return ([(n+1)*a[0][n+1]<<mlog for n in range(len(a[0])-1)],a[1])   # d/dt = 2^mlog d/ds
def supb(a): return Fr(sum(abs(x) for x in a[0]),1<<a[1])                      # sup over s in [0,1]
def integ(a): return sum(Fr(x,n+1) for n,x in enumerate(a[0]))/(1<<a[1])        # int_0^1 ds
def fr2iv(q,up=None):
    n=(q.numerator<<170)//q.denominator
    return iv.mpf([n,n+1])/iv.mpf(2)**170
def box(c,w,r):  # enclosure of the polynomial over s in [0,1], inflated by r*w
    rad=sum(abs(x) for x in c[1:]); lo=((c[0]-rad)<<170)>>B; hi=-((-(c[0]+rad)<<170)>>B)
    return iv.mpf([lo,hi])/iv.mpf(2)**170+iv.mpf([-1,1])*r*w
h=Fr(1,1<<mlog); hi_=fr2iv(h); Wi=[fr2iv(Fr(x)) for x in Wt]; ri=fr2iv(RT)
D0=Fr(D0NUM,D0DEN); y=[ONE,0,(D0.numerator*ONE)//D0.denominator,0]
assert (7*ONE)%5!=0 or True
# initial datum D(0)=7/5 is not dyadic: e(0) = 7/5 - floor(7/5*2^B)/2^B  in the D component
E=(fr2iv(D0-Fr(y[2],ONE))/Wi[2]).b
maxE=E; I1=Fr(0); I2=Fr(0); eI1=iv.mpf(0); eI2=iv.mpf(0); maxdef=0.0; muint=iv.mpf(0)
Fmin=iv.mpf(10); Fmax=iv.mpf(-10); fmin=iv.mpf(10); Hpos_from=None; prof=[]
aiv=fr2iv(al); biv=fr2iv(be)
for k in range(NSTEP):
    c=taylor(y); P=[(ci,B) for ci in c]; v,H,D,S=P
    v2=pmul(v,v); H2=pmul(H,H); X=padd((1,H2),(1,v2)); Y=padd((1,D),(-1,v2)); XY=pmul(X,Y)
    D2=pmul(D,D); HS=pmul(H,S); Hv=pmul(H,v); G=padd((1,D),(-1,H2),(1,v2)); Gv2=pmul(G,v2)
    fS=padd((-100,Y),(90,XY),(-6,D2),(-3,HS),(2,Gv2))
    dv=padd((1,dser(v)),(1,Hv)); dH=padd((1,dser(H)),(-1,D)); dD=padd((1,dser(D)),(-1,S)); dS=padd((1,dser(S)),(-1,fS))
    dk=max((fr2iv(supb(d))/w).b for d,w in zip((dv,dH,dD,dS),Wi)); maxdef=max(maxdef,float(dk))
    # Jacobian log-norm on the tube
    bv,bH,bD,bS=[box(ci,w,ri) for ci,w in zip(c,Wi)]
    bX=bH*bH+bv*bv; bY=bD-bv*bv
    Jv=(-2*bv-4*biv*bv*(bY-bX))/aiv+4*bv**3+4*bv*(bD-bH*bH+bv*bv)
    JH=-4*biv*bH*bY/aiv-3*bS-4*bH*bv*bv
    JD=(1-2*biv*bX)/aiv-12*bD+2*bv*bv
    JS=-3*bH
    mag=lambda z: abs(z).b
    rows=[(-bH+mag(bv)*Wi[1]/Wi[0]).b, (Wi[2]/Wi[1]).b, (Wi[3]/Wi[2]).b, (JS+(mag(Jv)*Wi[0]+mag(JH)*Wi[1]+mag(JD)*Wi[2])/Wi[3]).b]
    mu=max(rows); mui=mu
    Eold=E
    if mu>=0: E=((E+hi_*dk)*iv.exp(mui*hi_)).b
    else: E=(E*iv.exp(mui*hi_)+hi_*dk).b
    Ein_step=max(Eold,E) if mu<0 else E
    maxE=max(maxE,Ein_step); muint+=mui*hi_
    # quadratures (exact for the reference) and their errors
    I1+=h*integ(v); Yv=pmul(Y,v); I2+=h*integ(Yv)
    eI1+=hi_*Wi[0]*Ein_step
    dY=Ein_step*(Wi[2]+(2*mag(bv)+Ein_step*Wi[0])*Wi[0]); eI2+=hi_*(dY*(mag(bv)+Ein_step*Wi[0])+mag(bY)*Ein_step*Wi[0])
    # F = 1-(2 beta+4 alpha)X-2 alpha Y, f = 1-2 alpha (Y+2X) on the tube
    Fb=1-(2*biv+4*aiv)*bX-2*aiv*bY; fb=1-2*aiv*(bY+2*bX)
    Fmin=min(Fmin,Fb.a); Fmax=max(Fmax,Fb.b); fmin=min(fmin,fb.a)
    if bH.a<=0:
        assert Hpos_from is None and bD.a>0, 'H sign control failed at step %d'%k    # H(0)=0, H'=D>0 on these steps => H>0 on (0,t]
    elif Hpos_from is None: Hpos_from=k
    y=[sum(ci) for ci in c]
    if (k+1)%(NSTEP//8)==0: prof.append('t=%.2f mu_int=%.2f E=%.2e'%((k+1)/2**mlog,float(muint.b),float(E)))
T=NSTEP/2**mlog
print('params: B=%d p=%d h=2^-%d steps=%d T=%g weights=%s r=%s | %.0fs'%(B,p,mlog,NSTEP,T,Wt,float(RT),time.time()-T0))
print('profile:',' ; '.join(prof))
print('max weighted defect = %.3e | int mu dt <= %.3f | max E = %.3e (tube r = %.1e) -> Lemma E applies: %s'%(maxdef,float(muint.b),float(maxE),float(RT),maxE<ri.a))
assert maxE<ri.a
yT=[fr2iv(Fr(x,ONE))+iv.mpf([-1,1])*E*w for x,w in zip(y,Wi)]
vT,HT,DT,ST=yT
print('H>0 on (0,T]: enclosure positive from step',Hpos_from,'and D>0 before | F on [0,T] in [%.6f, %.6f] | f=1-(alpha/3)R >= %.6f'%(float(Fmin),float(Fmax),float(fmin)))
print('state at T: v in [%.12e, %.12e], H in [%.12f, %.12f], D=%.3e+-%.1e, S=%.3e'%(float(vT.a),float(vT.b),float(HT.a),float(HT.b),float(DT.mid),float(DT.delta),float(ST.mid)))
I1i=fr2iv(I1)+iv.mpf([-1,1])*eI1.b; I2i=fr2iv(I2)+iv.mpf([-1,1])*eI2.b
print('int_0^T dt/a in [%.15f, %.15f] | int_0^T Y/a dt in [%.15f, %.15f]'%(float(I1i.a),float(I1i.b),float(I2i.a),float(I2i.b)))
# ---- Lemma T (tail). kappa=-alpha. First integral rho = 3X-3 beta X^2-3 alpha(6H^2Y+2HY'-Y^2-2uY) = Lambda (rho'=-3HN=0).
kap=-aiv; Y0=D0-1; Lam3=fr2iv(1-be-al*(-Y0**2-2*Y0))       # Lambda/3 from the data: X=1,Y=2/5,u=1,H=0
Xm=(1-iv.sqrt(1-4*biv*Lam3))/(2*biv); Xp=(1+iv.sqrt(1-4*biv*Lam3))/(2*biv)
V=lambda X: X-biv*X*X-Lam3
U=lambda X: ((X-Xm)-biv/2*(X*X-Xm*Xm)-Lam3*iv.log(X/Xm))/(4*kap)
uT=vT*vT; XT=HT*HT+uT; YT=DT-uT
# consistency: the constraint at T (Y' = S + 2 H u)
con=XT-biv*XT*XT+kap*(6*HT*HT*YT+2*HT*(ST+2*HT*uT)-YT*YT-2*uT*YT)-Lam3
print('Lambda/3 in [%.12f, %.12f], X- = %.12f, X+ = %.6f | constraint residual at T encloses 0: %s (width %.1e) | X(T)-X- = %.3e, Y(T) = %.3e, u(T) = %.3e'%(float(Lam3.a),float(Lam3.b),float(Xm.mid),float(Xp.mid),(con.a<=0<=con.b),float(con.delta),float((XT-Xm).mid),float(YT.mid),float(uT.b)))
ET=(YT*YT/2+U(XT)).b
ok=None
for rr in (Fr(1,5),Fr(1,10),Fr(1,20),Fr(1,50),Fr(1,100),Fr(1,200),Fr(1,500),Fr(1,1000),Fr(1,2000),Fr(1,5000),Fr(1,10**4),Fr(1,10**5),Fr(1,10**6)):
    rX=fr2iv(rr); rY=fr2iv(rr)
    XB=Xm+iv.mpf([-1,1])*rX; H2min=(Xm-rX-uT).a
    if H2min<=0 or (Xm+rX).b>=Xp.a: continue
    if not ((XT-Xm).b<rX.a and (XT-Xm).a>-rX.a and abs(YT).b<rY.a): continue          # start inside the box
    if not (rY/(4*H2min)+uT/(2*H2min)).b<=1.5: continue                               # damping term has the right sign in the box
    Vmax=max(abs(V(Xm-rX)).b,abs(V(Xm+rX)).b,abs(V(XB)).b)
    K=(Vmax*rY/(4*kap*(Xm-rX)*H2min)).b
    Es=(ET+K*uT).b
    if Es<(rY*rY/2).a and Es<U(Xm-rX).a and Es<U(Xm+rX).a: ok=(rr,H2min,Es,K)
assert ok is not None, 'Lemma T fails'
rr,H2min,Es,K=ok; rX=fr2iv(rr)
Hmin=iv.sqrt(H2min).a; Hmax=iv.sqrt(Xm+rX).b
print('Lemma T holds with r_X=r_Y=%s: E_L(T) <= %.3e, K u_T <= %.3e ; for all t>=T: |X-X-|<=r, |Y|<=r, H in [%.9f, %.9f] (so a -> infinity, null complete)'%(rr,float(ET),float((K*uT).b),float(Hmin),float(Hmax)))
tlo=(vT/Hmax).a; tail=tlo+((vT/Hmin).b-tlo)*iv.mpf([0,1])
Lh=I1i+tail; L=2*Lh; piL=iv.pi-L
print('tail int_T^inf dt/a in [%.3e, %.3e]'%(float(tail.a),float(tail.b)))
print('L = conformal height in [%.15f, %.15f] ; pi - L in [%.15f, %.15f] > 0: %s'%(float(L.a),float(L.b),float(piL.a),float(piL.b),piL.a>0))
rYi=fr2iv(rr); an=-4*(I2i+iv.mpf([-1,1])*(rYi*vT/Hmin).b)
print('anec = -4 int_0^inf Y/a dt in [%.15f, %.15f] < 0: %s'%(float(an.a),float(an.b),an.b<0))
FB=1-(2*biv+4*aiv)*(Xm+iv.mpf([-1,1])*rX)-2*aiv*iv.mpf([-1,1])*rYi
print('F on [T,inf) in [%.6f, %.6f] ; F overall >= %.6f'%(float(FB.a),float(FB.b),float(min(Fmin,FB.a))))
print('total %.0fs'%(time.time()-T0))
```
