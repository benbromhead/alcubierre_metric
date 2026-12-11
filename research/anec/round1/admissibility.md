# admissibility.md — is the anomaly-driven FRW bounce inside the regime of Graham–Olum's conjecture? (task #14)

## 0. Verdict
1. **The whole question reduces to one choice of scale.** For k=0, Λ=0, radiation + trace anomaly, the equations contain G and the field content only through ℓ² := 8πGβ ∝ G·N (and the ratio α/β). VERIFIED: the de Sitter end has H⁻¹ = 0.234·√N_V·ℓ_P for any number N_V of Maxwell fields, i.e. R·ℓ_P² = 218.9/N_V but **R·ℓ² = 12 for every N**. The bounce is sub-Planckian with respect to ℓ_P for N_V ≳ 219 and sits exactly at the effective Planck scale L_p,eff = √N·L_p of Flanagan–Wald (FW) for every N.
2. **C-ro (perturbatively expandable / reduction of order): inadmissible.** VERIFIED: a bounce forces Ḣ² = (Λ/3 + r/a⁴)/(εα) at H = 0, which diverges like ħ⁻¹ and is not analytic in ħ; the reduced-order equation is H² = F(a) with F > 0 through third order for α, β > 0, so it has no bounce, and its radiation solutions are singular and null-incomplete. Simon 1992 already states that Starobinsky de Sitter, the bounce's asymptotic state, is not a solution of the constrained theory.
3. **C-N (N → ∞, GN fixed): admissible.** The solution is N-independent in units of ℓ, its curvature in true Planck units is 219/N_V → 0, graviton loops are O(1/N) (Hu–Verdaguer) and stress fluctuations O(1/√N) (FW). But C-N alone also admits the flat-space runaways, which is why Simon and FW refuse to use it alone; VERIFIED: the bounce needs α > 0, the sign for which Minkowski has the growing mode e^{t/√α}.
4. **Third criteria the sources support.** C-eff (FW §II B: domain of validity L ≫ L_p,eff): inadmissible for every N. C-stab (Hu–Verdaguer, Anderson–Molina-París–Mottola: stable against metric perturbations): undecided for the bounce itself, failed by flat space in the same theory. C-ac (Anderson's "asymptotically classical"): the de Sitter-ended bounce fails it; Anderson's own radiation-ended time-symmetric bounce passes it but still reaches curvature ~ ℓ⁻².
5. **Graham–Olum (GO) as worded: it depends on which Planck scale their regime clause means.** Read literally ("curvature well below the Planck scale", ℓ_P) the large-N bounce is inside. Read the way GO themselves apply the clause in §III (a theory in which "higher-order terms in the renormalized Lagrangian now enter with large coefficients" is "far from the domain of validity"), it is outside: VERIFIED, sub-Planckian curvature needs β ≥ 0.48, which is 1.4·10⁴ times GO's single-scalar a = 3.5·10⁻⁵. GO cite FW as the study of self-consistent systems, and FW's regime is C-eff.

Tags: THEOREM/QUOTE = in the cited source, fetched this session · VERIFIED = math_python run this session (§6) · INFERENCE · OPEN.

## 1. Sources fetched this session
Full text (arxiv.org/pdf, pdftotext): FW gr-qc/9602052 (§II B, §IV A–D) · Parker–Simon gr-qc/9211002 (§1, §3) · HHR hep-th/0010232 (§1, §2) · Hu–Verdaguer review 0802.0658 (§3.3, §3.3.1, §6.5) · GO 0705.3193 (§I–III) · Juárez-Aubry 1903.03924 (§1, §5) · Hu 2110.01104 (§2.3; this is the paper violations.md calls "Anderson 2110.01104": its author is B. L. Hu, and it reports Anderson 1983–84).
Full text from the author's site (cansl.isr.umd.edu/simonlab/pubs, OCR; ħ restored in quotes): Simon PRD 41, 3720 (1990) · PRD 43, 3308 (1991) · PRD 45, 1953 (1992).
Abstract only: Anderson–Molina-París–Mottola gr-qc/0209075 · Hu–Roura–Verdaguer gr-qc/0402029 · Dvali 0706.2050.
Not fetched: Hartle–Horowitz PRD 24, 257 (1981) (known only as FW ref. [58] and through Simon 1991 and Hu–Verdaguer); Anderson 1983/84; Starobinsky 1980; Horowitz 1980; Tomboulis 1977.
Local inputs: violations.md §3 (candidate V), frw.md (preliminary items 2–3), statement.md §4, proofmap.md G2.

## 2. Positions (QUOTE unless tagged)
- **Simon 1990, abstract.** "A natural method of removing all the problems of higher derivatives is reviewed. This method of 'perturbative constraints' is required for at least one class of higher-derivative theories — those which are associated with nonlocality."
- **Simon 1991, abstract and §I.** "most of the new 'solutions' allowed by the semiclassical corrections do not fall within the perturbative framework ... excluding these nonperturbative 'pseudosolutions' is the only self-consistent approach." On large N: "The case of 1/N expansion is perhaps more subtle, since the higher derivatives occur to first order in ħ but lowest order in 1/N. Requiring that solutions be perturbatively expandable in 1/N, but making no restrictions based on analyticity in ħ, does not modify the original predictions of the model. There may be nothing inconsistent in this, but the prediction of instability of flat space still remains."
- **Simon 1992, abstract and §I.** "The same theory of semiclassical gravity that predicts Starobinsky inflation ... also predicts flat space to be unstable ... The modified semiclassical theory, constrained to only solutions perturbatively expandable in ħ, has the same dynamical degrees of freedom as the classical gravitational field ... There are no de Sitter or de Sitter-like self-consistent solutions except in the presence of a cosmological constant". On many fields: "This approach can be made more rigorous by considering models with large numbers of conformally coupled matter fields, making the semiclassical breakdown less extreme. Nevertheless, there is nothing in that approach which addresses the issue of the semiclassical field equations being higher-order equations than the classical field equations."
- **Parker–Simon, §1 and §3.** "The non-perturbatively expandable solutions are spurious artifacts arising from the higher derivatives appearing in the perturbative correction". Reduced k=0 radiation equation (3.12): `ȧ² = 1/(4a²) − ħα̃₃/a⁶ + O(ħ²)`; "At very early times ... when the classical curvature is near or above the Planck scale, we expect that the semiclassical approximation will break down"; where two equally valid reduced solutions differ, "the predictions of either are not meaningful".
- **FW §II B (large N).** "one might expect that if N is sufficiently large, Eq. (2.6) would be a good approximation up to the curvature scale corresponding to the effective Planck length in the rescaled theory, L ∼ L_p,eff = √N L_p ... However ... we do not believe that there are solid grounds for believing that 'graviton effects' can be neglected for any finite value of N when L ∼ L_p,eff ... pathological solutions of the linearized version of Eq. (2.6) exist on scales L ∼ L_p,eff, and we will not regard these solutions as being physical."
- **FW §IV.** Opening: new pathological solutions that "grow exponentially in time on a timescale of order the Planck time" exist "for all values of the free parameters ξ, β and λ"; if one takes N → ∞ literally "one should take all of its solutions seriously and conclude that flat spacetime is unstable in semiclassical gravity. However ... we do not adopt this view". §IV B: non-perturbative-in-ħ solutions *are* meaningful when "the deviations from classical behavior are locally small, but ... long term cumulative effects result in very large global deviations" (black-hole evaporation), "provided only that R ≫ L_p everywhere" (R = curvature radius). §IV C: with oscillatory extra modes "perturbatively expandable solutions will exist only in very exceptional cases". §IV D: "it is not obvious if and/or how the reduction of order procedure could be applied to the full, nonlinear semiclassical Einstein equation".
- **HHR, abstract and §1–2.** "The universe can be nucleated semi-classically by a cosmological instanton that is much larger than the Planck scale provided there are sufficiently many matter fields." "the large N approximation should hold in cosmology, even at the beginning of the universe ... one can neglect graviton loops". "The Hubble parameter is R⁻¹, which is much smaller than the Planck mass because N is large." HHR therefore treat the Starobinsky de Sitter solution as physical: position C-N.
- **Hu–Verdaguer §3.3, §3.3.1.** "when N → ∞ there are no graviton propagators and gravity is classical yet the matter fields are quantized, this is semiclassical gravity"; a one-graviton-loop diagram "is of O(κ̄²/N²). Therefore graviton loop contributes to higher order in the 1/N expansion than matter loops." Validity criterion: "a solution of semiclassical gravity is valid when it is stable with respect to quantum metric perturbations." §6.5: runaways "grow exponentially in time scales comparable to the Planck time"; order reduction "is too drastic, at least in the case of Minkowski spacetime". Anderson–Molina-París–Mottola abstract: solutions "should be stable to linearized perturbations, in the sense that no gauge invariant perturbation should become unbounded in time".
- **GO §I.** "Condition 1 should be expected to hold only in cases where the curvature is well below the Planck scale, where a semiclassical analysis of a quantum field on a classical curved space background is applicable." "Self-consistent systems were studied extensively by Flanagan and Wald [7]." **GO §III** (dismissing the rescaling violation): "the result of such a drastic change in scale is a theory vastly different from general relativity, since higher-order terms in the renormalized Lagrangian now enter with large coefficients. Such a situation is also far from the domain of validity of the semiclassical approximation."
- **Juárez-Aubry §5.** "when taking the semi-classical Einstein field equations coupled to quantum matter seriously, the value of the cosmological constant will be determined by the field equations". Exact, non-perturbative solutions are accepted with no regime restriction (the S1 position).
- **Hu 2110.01104 §2.3 (reporting Anderson).** Eq. (6) is the stress tensor used in violations.md; eq. (7): α = (N_S + 6N_ν + 12N_V)/2880π², β = (N_S + 11N_ν + 62N_V)/2880π². Anderson "considered only solutions which at late times approach the appropriate solution to the field equations of general relativity, the so-called asymptotically classical solutions ... For β > 3α > 0, there is always one solution which undergoes a 'time-symmetric bounce' and which contains no singularities or particle horizons."
- **Dvali, abstract.** N species of mass Λ imply "a lower bound on the Planck mass, which in large N limit is given by NΛ²" — the same scale M_P/√N as FW's L_p,eff, from black-hole arguments.

## 3. Admissibility criteria
Notation: ε is a bookkeeping parameter multiplying the O(ħ) terms of the SEE; ℓ² := 8πGβ.
- **C-ro.** D is admissible iff it belongs to a one-parameter family D(ε) of exact solutions, analytic in ε at ε = 0, with D(0) a classical solution (Simon 1991; FW §IV C); operationally, iff it solves the reduced-order equation to the order retained (Parker–Simon; FW §IV D). FW's caveat: the analytic class may be empty in general, and reduction of order is defined only for local equations; for conformal fields in FRW the equation is local, so the criterion is well defined here.
- **C-N.** A family D_N with N identical fields, G·N fixed, solving the SEE for each N, with sup|R|·ℓ_P² → 0 as N → ∞; corrections are then O(1/N) (Hartle–Horowitz as reported by FW §II B; Hu–Verdaguer §3.3.1).
- **C-eff (FW §II B, §IV).** C-N plus: every length scale of D satisfies L ≫ L_p,eff = √N·L_p, i.e. sup|R|·ℓ² ≪ 1. Non-perturbative solutions are allowed only if the corrections are locally small and act cumulatively (FW §IV B).
- **C-stab (Hu–Verdaguer §3.3; Anderson–Molina-París–Mottola).** D is stable under linearised (quantum) metric perturbations.
- **C-ac (Anderson, via Hu §2.3).** D approaches a classical GR solution at late times.
- **GO-§III test** (extracted from GO's own use of their regime clause): the higher-order terms of the renormalised action must not enter with large coefficients.

## 4. Calculations (all VERIFIED by the script in §6 unless tagged)
Equation (violations.md §3, 8πG = 1, radiation density 3r/a⁴): `3H² = Λ + 3r/a⁴ + ε[3βH⁴ + α(18H²Ḣ + 6HḦ − 3Ḣ²)]`.
1. **Reduction of order.** On a monotonic branch write H² = F(a); then Ḣ = aF′/2, HḦ = F·a(aF′)′/2 (checked on a = t^{1/2}: residuals 0, 0). With h := Λ/3 + r/a⁴, iterating F = h + εQ[F] gives
   `F = h + ε[βh² + 4αΛr/(3a⁴)] + O(ε²)`, which reproduces the structure of Parker–Simon eq. (3.11) (their α₁ term ∝ Λρ/a⁴, α₃ term ∝ h²). For Λ = 0, x := r/a⁴:
   `F = x + εβx² + 2ε²βx³(14α + β) + ε³βx⁴(2464α² + 256αβ + 5β²) + O(ε⁴)`.
   Every coefficient is positive for α, β > 0, so H never vanishes: **the reduced equation has no bounce at orders 1–3.** (For α = 0 the coefficients 1, 1, 2, 5 are the Catalan numbers of the algebraic root H² = [1 − √(1 − 4εβx)]/(2εβ), which ends at 4εβx = 1.) INFERENCE: the growth 14, 2464 of the α-coefficients suggests the series is only asymptotic, in line with FW §IV C.
2. **Reduced solutions are singular.** For Λ = 0, r = 1/4, first order: cosmic time from a = 0 to a = 1 is 0.95125 (εβ = 0.01) and 0.61803 (εβ = 1); affine length ∫a dt is 0.65535 and 0.47123. Both finite, so null geodesics are past-incomplete. INFERENCE: with Λ > 0 and r > 0 the reduced F is still positive for |εαΛ| ≪ 1 and the solution starts at a = 0; with r = 0 it is exact de Sitter (R_kk = 0, saturates). So **no null-complete non-flat k=0 solution survives reduction of order.**
3. **A bounce is non-analytic in ħ.** Setting H = 0 in the full equation: `Ḣ² = (Λa⁴/3 + r)/(a⁴αε)`. A bounce exists only for α > 0 (violations.md) and has Ḣ ∝ ε^{−1/2}; no family analytic at ε = 0 contains it.
4. **Fixed points of the full equation (r = Λ = 0).** de Sitter H₀² = 1/β: perturbations e^{st} with `s = [−3H₀ ± √(9H₀² − 4/α)]/2`: stable for α > 0, one growing mode for α < 0. Minkowski, H = δe^{st} at O(δ²): `s = ±1/√α`: a runaway for α > 0, oscillation at frequency |α|^{−1/2} for α < 0. In physical units both rates are (8πG|α|)^{−1/2} ∝ (G·N)^{−1/2}. This confirms frw.md line 6: the sign that allows the k=0 bounce is the tachyonic one.
5. **N-scaling (ℓ_P² = G).** de Sitter: H² = 1/(8πGβ), R = 12/(8πGβ).

| content | β | α | R·ℓ_P² | H⁻¹/(√N ℓ_P) | β/α |
|---|---|---|---|---|---|
| 1 Maxwell | 0.002181 | 0.0004222 | 218.9 | 0.2341 | 5.167 |
| N_V = 219 | 0.4777 | 0.09246 | 0.9995 | 0.2341 | 5.167 |
| N_V = 10⁴ | 21.81 | 4.222 | 0.02189 | 0.2341 | 5.167 |
| N_S = 10⁴ | 0.3518 | 0.3518 | 1.357 | 0.02974 | 1.0 |
| Standard-Model-like (4 S, 22.5 Dirac, 12 V) | 0.03502 | 0.009956 | 13.63 | 0.1512 | 3.518 |

   R·ℓ_P²·N_V = 218.898 (violations.md's "219/N" confirmed). β needed for R·ℓ_P² < 1, 0.1, 0.01: 0.4775, 4.775, 47.75. violations.md reports max|R| along the bounce between 1 and 1.7 times the de Sitter value, so the same scaling holds for the bounce.
6. **Scaling argument (INFERENCE).** With k = 0, Λ = 0 the equation is invariant under a → λa, r → λ⁴r, and t → t/ℓ removes G and N. Hence every solution has an N-independent profile in units of ℓ; any solution that departs at O(1) from the classical singular one does so at |R| ~ ℓ⁻². By items 1–2 a null-complete non-flat solution must leave the regime R·ℓ² ≪ 1. So for this system "sub-Planckian" can only mean ℓ_P ≪ ℓ, never R·ℓ² ≪ 1.
7. **Graviton loops and fluctuations at large N (from the sources, not computed).** Formally O(1/N) relative to matter loops at fixed GN (Hu–Verdaguer §3.3.1, HHR §1), and stress-tensor fluctuations are suppressed by √N (FW note [28]). FW §II B deny that this is reliable at L ~ L_p,eff "for any finite value of N", their evidence being the flat-space instability at that same scale (item 4 shows it for this model). Dvali's bound puts the cutoff of an N-species theory at M_P/√N, the scale of the bounce. OPEN: no fetched source computes 1/N corrections on the bounce background.

## 5. Application to the candidates
V = violations.md row 21 (k=0, α > 0, contracting de Sitter → bounce → expanding de Sitter). F2, F3 = frw.md items 2 (k=0, δ > 0, Minkowski → de Sitter heteroclinic) and 3 (k=+1, δ ∈ (−1/4, 0), tuned bounce between de Sitter ends); frw.md is marked preliminary.

| criterion | V | F2 | F3 | basis |
|---|---|---|---|---|
| C-ro | out | out | out | §4.1–4.3; Simon 1992 (no Starobinsky de Sitter) |
| C-N | **in** for N_V ≳ 219 (R·ℓ_P² < 1), R·ℓ_P² → 0 | in | in | §4.5, §4.7 |
| C-eff | out for every N (R·ℓ² = 12 at the ends) | out | out | §4.5–4.6; FW §II B |
| C-stab | OPEN for V; its ends are stable (§4.4), but flat space of the same theory is not | out (it is the flat-space runaway) | out (INFERENCE: its de Sitter ends are unstable for α < 0, §4.4, so the solution is tuned) | Hu–Verdaguer §3.3 |
| C-ac | out (de Sitter ends) | out | out | Hu §2.3 |
| GO-§III test | out (β ≥ 0.48 needed, vs a = 3.5·10⁻⁵) | out | out | §4.5 |

Anderson's own bounce (β > 3α > 0, radiation at both ends; not isolated numerically by anyone in this swarm) would pass C-ac and C-N; by §4.3 and §4.6 it fails C-ro and C-eff. INFERENCE: by violations.md's lemma it is also an ANEC violator if null-complete, so C-ac does not protect the conjecture.

What this means for the conjecture:
- With S2-full := S1 ∩ C-ro: V is not a counterexample; in the k=0 FRW sector with α, β > 0 the conjecture holds vacuously through third order (no null-complete non-flat reduced solutions).
- With S2-full := S1 ∩ C-N: V is a counterexample, conditional on the Referee confirming V itself (existence, completeness, Hadamard state; violations.md §3 lists what is unchecked). This is proofmap.md gap G2 made concrete: at fixed GN the quantum term is O(1) in the SEE and no ANEC theorem applies.
- With S2-full := S1 ∩ C-eff: V is not a counterexample, and §4.6 shows no solution of this system can be.

## 6. Script and output
`mcp__proof_finder_proof_finder_math_python --timeout-seconds 120 --code @/tmp/task14.py` (sympy + mpmath; deleted afterwards). Three runs: the first two failed only in the Minkowski line of part (D) (first `solve` for s² returned [], then the unexpanded cubic term raised NotImplementedError); the third, with the O(δ²) part extracted, returned `ok: true`. Output of the final run:
```
(A) ansatz identities on a=t^(1/2): 0 0
(B) F1 = 4*Lambda*alpha*r/(3*a**4) + beta*h^2   [alpha-part printed; h = Lam/3 + r/a^4]
    Lam=0, x=r/a^4:  F = x + eps*(beta*x**2) + eps^2*(2*beta*x**3*(14*alpha + beta)) + eps^3*(beta*x**4*(2464*alpha**2 + 256*alpha*beta + 5*beta**2))
(C) full eq at H=0  ->  Hd^2 = (Lambda*a**4/3 + r)/(a**4*alpha*epsilon)
(D) de Sitter H0^2=1/beta, x ~ e^{st}: s = [(-3*H0*alpha - sqrt(alpha*(9*H0**2*alpha - 4)))/(2*alpha), (-3*H0*alpha + sqrt(alpha*(9*H0**2*alpha - 4)))/(2*alpha)]
    Minkowski, H = delta e^{st}, O(delta^2) part of the equation: s = [-sqrt(1/alpha), sqrt(1/alpha)]
(E) beta=0.01: t(a:0->1) = 0.95124922, affine length = 0.65534627 (finite => past-incomplete)
(E) beta=1: t(a:0->1) = 0.61803399, affine length = 0.4712267 (finite => past-incomplete)
(F) R_dS*lP^2 * N_V = 218.898 ; beta needed for R*lP^2 < 1, 0.1, 0.01: ['0.4775', '4.775', '47.75'] ; Graham-Olum scalar a = 1/(2880 pi^2) = 3.518e-5
```
(The five (F) content rows are the table in §4.5.) Not done: no independent re-integration of V; no perturbation analysis of V beyond the homogeneous fixed-point modes; reduction carried to third order only.

## 7. Final lines
Under C-ro: the bounce is inadmissible (Ḣ at the bounce ∝ ħ^{−1/2}; the reduced equation H² = F(a) has F > 0 and only singular, null-incomplete non-flat solutions; its de Sitter ends are Simon's pseudosolutions), so it is not a counterexample.
Under C-N: the bounce is admissible (N-independent in units of √(GN), curvature 219/N_V in Planck units, formal corrections O(1/N)), so it is a counterexample to the conjecture read with C-N, conditional on the Referee confirming the solution itself; C-N equally admits the flat-space runaway that the same sign of α produces.
GO as worded: depends on which Planck scale the clause "curvature well below the Planck scale, where a semiclassical analysis ... is applicable" refers to, because the bounce lies below ℓ_P for N_V ≳ 219 but exactly at L_p,eff = √N·L_p for every N. On the literal ℓ_P reading it is a counterexample. On GO's own §III usage (large-coefficient higher-order terms are outside the domain of validity; β ≥ 0.48 is needed here) and on the regime of FW, whom GO cite for self-consistent systems, it is not a counterexample.
