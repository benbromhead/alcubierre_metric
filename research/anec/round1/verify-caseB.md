# verify-caseB.md — adversarial verification of caseB.md (task #21, verifier Referee2)

## 0. Verdict
1. **Theorem B: PASS.** Scripts A and B rerun unchanged and reproduce every printed digit. The enclosure argument (Lemma E, Lemma W, tails) was audited line by line against the code and holds; script B is falsifiable (a shifted interval makes it fail, §2) and robust (higher order, wider tube, narrower interval all pass with the same enclosures). My own float64 integration, written independently, lands inside every enclosure: a₀* = 1.0747366576242, L = 2.8222555 (π − L = 0.3193371), F = −0.5756598, sup|R| = 12.115755.
2. **Achronality criterion: PASS**, including L = π. The proof uses only the conformal structure, so it holds for every closed FRW metric, de Sitter or not (§3).
3. **Stress tensor (check (i)): PASS, and now from a second source.** The local conformal-vacuum tensor of arXiv:2110.01104 eq. (6), evaluated covariantly on a general-k FRW metric, equals caseB.md's `a⁴ρ = 6a_an(ȧ²+k)² + 3d·a⁴Y` identically, integration constant zero (§1).
4. **Hadamard (check (ii)): the PASS mark is conditional, as caseB.md itself says.** None of the three sources cited in caseB.md §6 covers "closed FRW + the state used" for the fields that matter: Sahlmann–Verch covers the stationary Einstein-static ground state, Junker–Schrohe is Klein–Gordon only, Pinamonti is the conformally coupled scalar (outside S1's field class). The Dirac step to closed FRW is hadamard.md's transfer lemma, checked in verify-hadamard.md, with three inputs tagged INFERENCE there. Two further sources fetched here narrow the gap without closing it (§4).
5. **Other δ (my own initial conditions):** the same kind of orbit exists at δ = −0.10, −0.15, −0.24 with L < π and F < 0 (numerical, §2). Not covered by Theorem B, which is for δ = −1/5 only.
6. Marks (i)–(v) of decisions.md §2: (i) backed; (ii) backed conditionally; (iii) backed (proved); (iv) backed for the sub-Planckian half, "non-spurious" only under C-N as stated; (v) backed (proved). Table in §5.

Status **done**. No failing line found. Residual gaps are the ones caseB.md lists (uniqueness of a₀*, floating-point E-recursion with safety factors, inhomogeneous perturbations) plus the conditional status of (ii).

## 1. Reruns and the stress tensor
Commands: `mcp__proof_finder_proof_finder_math_python @/tmp/v21_A.py` and `@/tmp/v21_B.py --timeout-seconds 120`, the two halves of the code block in caseB.md §7, extracted mechanically. A: exit 0, 0.9 s, lines A1–A7 identical to caseB.md:124–130. B: exit 0, 0.7 s, lines BLOCK, TUBE, ENDPOINTS, RESULT, RESULT identical to caseB.md:131–135.
All ten HHR (hep-th/0010232) quotations in caseB.md §1 and §4 were found verbatim in the fetched text: the counter-term sentence at eqs. (2.8)–(2.9); "an arbitrary amount of radiation" and "Setting C = α/2 reproduces the energy-momentum tensor for the vacuum state"; "the expression multiplying α vanishes" after eq. (2.22); the flat-space tachyon sentences ("We regard this as undesirable … We shall therefore always take α < 0"); "a tachyon and a ghost" and the complex-conjugate-poles sentence; the causality-violation sentence; "This is good because we do not want the spherical solution to be stable". Section numbers were not re-checked. The three abstracts quoted in §6 (math-ph/0002021, math-ph/0109010, 0806.0803) match the arXiv abstract pages.
Independent tensor check (`@/tmp/v21_D.py`, sympy, covariant: Christoffels, Ricci, ∇∇R on ds² = −dt² + a²[dr²/(1−kr²) + r²dΩ²]; T_ab from 2110.01104 eq. (6) with α = d, β = 2a_an):
```
D1. T_00[eq.(6)] - (3 beta X^2 + 3 alpha Y) = 0   (beta=2 a_an, alpha=d: a^4 rho = 6 a_an (a'^2+k)^2 + 3 d a^4 Y, constant 0)
D2. isotropy: T_rr/g_rr - T_thth/g_thth = 0 ; off-diagonal zero: True
D3. conservation nabla^a T_a0 = 0
D4. Einstein static (k=1, a=a_0): rho*a^4 = 3*alpha + 3*beta  -> with beta=2a_an, alpha=d: 6 a_an + 3 d (the Casimir energy)
```
caseB.md fixes the integration constant by HHR's vacuum criterion and a Casimir cross-check; D1 shows the same constant follows from the closed-form tensor that 2110.01104 §2.3 states for "conformally-invariant fields in conformally-flat spacetimes in the conformal vacuum state". Two fetched sources, two derivations, one equation.

## 2. Is the enclosure really an enclosure?
Audit against the code (no discrepancy found):
- **Lemma E.** `e′ = [∫Df]e − d`, `D⁺‖e‖ ≤ μ‖e‖ + ‖d‖` in the weighted max norm, μ convex: correct. Inside a step the bound `max(E_k,E_{k+1}) + hD_k` covers both signs of μ. `lognorm` implements μ_{∞,w} of the exact Jacobian (rows re-derived by hand: −H + |u|w_H/w_u; −4H + 2|u|w_u/w_H + w_R/6w_H; w_S/w_R; −3H + |2ug|w_u/w_S + |−3S + 2Hg|w_H/w_S + |c(1−2X)|w_R/w_S, g = c(24X − 2R)) on `box(P, r)`, which is a valid range bound of the step polynomial on s ∈ [0,1] inflated by r·w. The assertion `Es <= r` keeps the true solution where μ_k is valid.
- **Defect.** Exact integer polynomial arithmetic; the denominators SC², 6SC², SC, SC⁴ and the factor 2⁵ for d/dt = 32 d/ds are right for all four components; sup over the step is bounded by the coefficient 1-norm. The reference is continuous (`y = [sum(q) ...]` is ỹ(1) exactly). No wrapping issue arises: the error is one scalar, amplified by e^{∫μ} = e^{3.0098} ≈ 20.
- **Lemma W.** ξ, ζ are the unstable and stable eigen-coordinates of the (ρ,S) block at de Sitter (σ_± roots of s² + 3s − 5; the script keeps the residual term (5 − 3s − s²)ρ for the rational approximations, so nothing is dropped). Faces are evaluated whole, with u ∈ [0, 0.38]. Exit only through ξ = ±0.01, transversally; the connectedness argument is standard and correct. Endpoint runs establish first exit through opposite faces because ξ stays above −0.01 (resp. below +0.01) on [T₁, t] and the other faces are entrance faces.
- **Tails.** `∫u dt = ∫du/H`, H = √(1+x−u²), |x| ≤ 0.006: arcsine bounds correct; `|4x − ρ/3| ≤ 0.024 + 0.03/(3·5.385)` correct; Lipschitz constants of g = (4X − R/3)u are the right partial derivatives. `R_kk dλ = (4X − R/3)u dt` re-derived by hand from R_kk = −2(Ḣ − 1/a²)/a².
- **Not rigorous, as caseB.md states:** the E-recursion and the final sums are IEEE doubles with 1 + 10⁻¹⁴ factors; mpmath `iv` is trusted. Actual margins: E(T₁) = 2.0·10⁻⁵ against r = 10⁻⁴; block margins at T₁ about a factor 2 (|ξ| ≤ 0.0054 of 0.01, |ζ| ≤ 0.0116 of 0.02, |x| ≤ 0.0029 of 0.006, u ≤ 0.37343 of 0.38). Rounding at 10⁻¹⁴ cannot bridge these.

Variants of script B (one replaced token each; `@/tmp/v21_B_<name>.py`; one summary line per run, numbers copied from its TUBE/ENDPOINTS/RESULT lines):
```
p24      (order 24):            exit 0; max defect=3.5e-36; all enclosures identical to the original
r2e-4    (tube radius 2e-4):    exit 0; int mu=3.0182, E(T1)=2.022e-05; L in [2.819549,2.824512]; F in [-0.594212,-0.553533]; N* in [13702.5, 13712.9]
shifted  (I=[1.0747376576,1.0747396576], does not contain a0*): exit 1, AssertionError: a_lo never reaches xi>eps (xi=-0.322871 at t=8.0)
narrow   (I=[1.0747365576,1.0747367576]): exit 0; endpoints leave at t=7.03125 on opposite sides; L in [2.819608,2.824452]; F in [-0.593773,-0.553972]
```
The negative control fails where it must, so the assertions are not vacuous; the narrow interval contains my bisected a₀*.

Independent numerics (`@/tmp/v21_C.py`; plain float64 RK4 with Simpson quadrature, h = 10⁻³, my own right-hand side, nothing shared with script B; constraint residual max|E₀₀| ≤ 4·10⁻¹⁴ along every orbit; output condensed, numbers unchanged):
```
C1. a0=1.0747356576: (u,H,R,S)(1.5)=(0.3734020, 0.9261571, 12.001775, -0.007033) xi(1.5)=+4.112e-04 | |xi| reaches 0.01 at t=5.085 with sign +1
    a0=1.0747376576: (u,H,R,S)(1.5)=(0.3734012, 0.9261557, 12.001726, -0.007096) xi(1.5)=+1.397e-04 | |xi| reaches 0.01 at t=5.085 with sign -1
    secant d xi(T1)/d a0 = -135.737 (script B: -135.737)
C2. my bisection: a0* in [1.0747366576242, 1.0747366576242] (sides +1/-1); orbit followed to t=19.44 (u=6.24e-09): L = 2.8222555, pi-L = 0.3193371 ; F = -0.5756598 ; sup|R| = 12.115755
    step check h=0.002: L=2.822255520 F=-0.575659753 ; h=0.0005: L=2.822255520 F=-0.575659753
C3. delta=-0.10: side pattern along a0 in [0.9487,1.6]: -----+++++++++++++++++++++++++++-----------------------------
       critical a0=1.0000000000: L=3.141593 F=-0.000000 sup|R|=12.0000        (exact de Sitter, a=cosh t)
       critical a0=1.2852953192: L=2.171583 pi-L=+0.970010 F=-1.365648 sup|R|=13.5918
    delta=-0.15: critical a0=1.1661120995: L=2.503706 pi-L=+0.637886 F=-1.025352 sup|R|=12.5469
    delta=-0.24: critical a0=1.0139348331: L=3.077166 pi-L=+0.064427 F=-0.126285 sup|R|=12.0042
```
- C1: the values at T₁ lie in script B's boxes (u ∈ [0.373382, 0.373422], H ∈ [0.926096, 0.926217], ξ ∈ [−0.00481, 0.00536]); the endpoints leave on opposite sides at the same time; the secant slope agrees to six digits.
- C2: all four numbers lie inside Theorem B's enclosures and equal Cosmo's to the digits he gives.
- C3: for each δ tried the time-symmetric family has exactly two side changes on the scanned range: de Sitter itself (a₀ = 1, L = π, F = 0, the saturating case) and one case-B orbit with L < π, F < 0. As δ → −1/4 the two merge (π − L and F → 0), consistent with frw.md's range −1/4 < δ < 0. These three are numerical observations, not theorems. (A first run of C2/C3 stopped the orbits at t = 1 through a badly placed stop test and gave wrong L, F; the output above is the corrected run.)

## 3. Achronality and completeness
caseB.md §3 is correct. Points checked: (a) the criterion needs only the conformal class of g = a²(−dη² + dΩ₃²) and causal convexity of the slab in ℝ × S³, so the shape of a(η) is irrelevant; (b) in ℝ × S³, I⁺ is {Δη > d_{S³}}, by the speed argument in both directions; (c) along a null geodesic d = Δη for Δη ≤ π and d < Δη for Δη > π; (d) boundary case: for L = π every pair of points on γ has Δη < π (the η-interval is open), hence d = Δη and no pair is timelike related, so γ is achronal; for L > π a pair with Δη > π exists and the timelike curve joining it stays in the slab. Global de Sitter (L = π, null lines exist) is the consistency check. Theorem B gives L ≤ 2.824512 < π rigorously, so the boundary case is not needed for B. Completeness: λ = ∫a dt with a ≥ a(T₁)e^{0.9217(t−T₁)} diverges at both ends.

## 4. Does the cited Hadamard literature cover closed FRW and this state?
Not directly. What each fetched source says:
- Sahlmann–Verch math-ph/0002021 (abstract): passive states "in a globally hyperbolic, stationary spacetime" satisfy the microlocal spectrum condition, fields "of bosonic or fermionic character". This is the Einstein static universe, not closed FRW; closed FRW is not stationary.
- Junker–Schrohe math-ph/0109010 (abstract): adiabatic vacua "of the Klein-Gordon field", explicit "if the manifold has a compact Cauchy surface". Scalar only.
- Pinamonti 0806.0803 (abstract): "massless conformally coupled Klein Gordon field". Scalar only, and that field is outside statement.md's S1 class.
- Fetched additionally by me. Sahlmann–Verch math-ph/0008029: "In a recent work [34] we have shown that each ground state or KMS-state … of any vector-valued quantum field obeying a hyperbolic linear wave-equation on a stationary, globally hyperbolic spacetime fulfills the microlocal spectrum condition"; Thm 5.8 treats "a state on the CAR-algebra … induced by a Dirac operator" and shows the wave-front condition is equivalent to Hadamard, Remark (ii) extending (b) to WF(ω₂) ⊂ R. Hollands gr-qc/9906076: Dirac fields on Robertson–Walker spacetimes with "the N-dimensional sphere S^N for κ = +1" among the spatial sections ("a closed, flat or hyperbolic universe"); abstract: "adiabatic states of infinite order are Hadamard". This is a theorem for Dirac fields on closed FRW, but for adiabatic states; the words "conformal" and "massless" do not occur in the paper, so the identification of the conformal vacuum with an infinite-order adiabatic state is INFERENCE.
So the chain for the Dirac-only realisation is: Einstein-static ground state exists and is unique (no zero modes; INFERENCE) → it satisfies μSC (S–V 0002021 as summarised in S–V 0008029; whether Thm 5.1's side conditions hold for Dirac is the INFERENCE flagged in verify-hadamard.md §1) → Hadamard (S–V 0008029 Thm 5.8, THEOREM) → pull-back to the slab by conformal covariance of the massless Dirac operator (hadamard.md Lemma C; verify-hadamard.md §2 "holds given two inputs"). caseB.md's own sentence, "No source fetched here states verbatim …", is accurate, and its mark "PASS … resting on inputs tagged INFERENCE there" is the right strength. It should not be quoted as THEOREM.

## 5. Checks (i)–(v): is each PASS backed?
| check | caseB.md | evidence found | my grade |
|---|---|---|---|
| (i) residual zero | PASS (exact) | A1–A7 rerun; D1–D4 (second source, same tensor); max\|E₀₀\| ≤ 3.6·10⁻¹⁵ on my orbits; trace equation + propagated constraint + isotropy | backed |
| (ii) Hadamard | PASS for Dirac + R² counterterm; INFERENCE with Maxwell | §4: a chain with three INFERENCE inputs, no single theorem | backed conditionally; label as caseB.md does |
| (iii) complete, achronal | PASS (proved) | §3; L < π rigorous | backed |
| (iv) sub-Planckian, non-spurious | N_eff > N* ∈ [13702.5, 13707.9]; non-spurious only under C-N | G H₀² = 360π/N_eff re-derived (16πG a_an = H₀⁻², a_an = N_eff/5760π²); 360π × [12.1157, 12.1205] = [13702.5, 13707.9]; my sup\|R\| = 12.115755 gives N* ≈ 13702.6; examples (1247 Dirac; 5×(28 D + 41 V) = 14250; 222 Maxwell) arithmetic correct; δ(28 D + 41 V) = −570/2850 = −1/5 | backed; consistent with verify-admissibility.md (C-N at leading order in 1/N only) |
| (v) ANEC integral < 0 with bound | F ∈ [−0.594208, −0.553537] | enclosure audited; my F = −0.5756598 | backed |

## 6. What remains open
1. Uniqueness of a₀* in I (not claimed).
2. Full rigour of the floating-point parts of script B (directed rounding instead of safety factors); a matter of form given the margins in §2.
3. Check (ii) at theorem level for Dirac fields on closed FRW: either show that the conformal vacuum is an infinite-order adiabatic state in Hollands' sense, or verify the hypotheses of Sahlmann–Verch Thm 5.1 for the Dirac ground state on ℝ × S³.
4. Other δ: Theorem B covers δ = −1/5 only; §2 C3 is numerical evidence for −0.24 ≤ δ ≤ −0.10.
5. Fine-tuning and stability (caseB.md §5) were not re-examined beyond C1 (opposite exits, secant slope).

## 7. Commands
`mcp__proof_finder_proof_finder_math_python @/tmp/v21_X.py --timeout-seconds 120` for X = A, B (caseB.md's code, unchanged), B_p24, B_r2e-4, B_shifted, B_narrow (one token changed each), C (my integrator, 32 s), D (my tensor check, 1 s). All deleted afterwards. Sources: `curl https://arxiv.org/pdf/<id>` + pdftotext for hep-th/0010232, math-ph/0008029, gr-qc/9906076; arXiv abstract pages for math-ph/0002021, math-ph/0109010, 0806.0803.
