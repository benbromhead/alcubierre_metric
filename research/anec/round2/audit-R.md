# r2/audit-R.md

## R1 — adversarial referee of hadamard3.md (task #878, REF-M7; referee RefH)

Sources re-fetched this session (arXiv PDF → pdftotext, /tmp/refh): Fewster–Pfenning gr-qc/0303106, Sahlmann–Verch math-ph/0002021 and math-ph/0008029, Belokogne–Folacci 1512.06326, Hollands–Wald gr-qc/0404074. Hollands 0705.3340 was read from the copy hadamard3 left in /tmp/h3 (same arXiv PDF). Arithmetic was done in math_python (/tmp/refh/chk.py). Not fetched: HHR hep-th/0010232, DHP 0904.0612, Hack, Dappiaggi–Siemssen; the spec does not require them, and nothing below depends on them except where marked.

### R1.0 Verdict
| background | Dirac | Maxwell |
|---|---|---|
| cosh (k=0, δ=1/2; vacuum + thermal or classical radiation) | PASS | PASS with repairs (r1–r3, wording only) |
| K (k=−1, δ<−1, cone state) | PASS | PASS with repairs (r1–r3) |
| B (k=+1, δ=−1/5, ESU ground state) | PASS at the stated level: K = 0 is INF (two routes) | PASS with repairs (r1–r3); K = 0 is INF |
| K′ (k=−1, ℝ×H³ ground state) | PASS at the stated level: c is INF (KMS + Plancherel) | PASS with repairs (r1–r4); c is INF |

I found no failing step. Every load-bearing quote matches its source, and every hypothesis holds on cosh, B, K and K′ (R1.1). The repairs are about labelling and wording. None of them changes a conclusion.

### R1.1 Cited theorems: quote and hypotheses (item 1)
- **FP Remark (c), eq. (38)** (gr-qc/0303106, txt l.487–496). The quote is verbatim. FP define Hadamard with a Hadamard-form □-bisolution W (36). FP's R (34) puts the first covector in V̄⁺_x and uses signature (+,−,−,−). Remark (c) is purely microlocal (derivatives do not enlarge WF), so FP's standing assumption of compact Σ (l.299) plays no role in it. It is applied only to the Minkowski vacuum (W = η_abW₀) and to the ESU Fock vacuum (FP §IV, Σ = S³ compact, H₁ = 0: hypotheses hold). PASS.
- **S–V Thm 5.1** (math-ph/0002021 l.965ff.). Hypotheses (l.943–963): V is a vector bundle with conjugation Γ; (M,g) is globally hyperbolic and stationary; the flow lifts to T_t, which commutes with Γ and with a wave operator P (metric principal part, Γ-invariant); ω is a state on the Borchers algebra and lies in P (convex combinations of ground states or of KMS states with β > 0); ω₂^(P) and ω₂(P) are smooth; ω₂^(±) is smooth at causal separation. In Def. 4.2, Q is the set of pairs that are not causally related. Conclusion (5.1): R ⊂ N₋×N₊. Checks per use:
  - Dirac base states (Minkowski, ESU, ℝ×H³): the anticommutator vanishes on Q, and P = D̸². PASS.
  - Maxwell F-sector on ℝ×H³ (F4): V = Λ²T*M ⊗ ℂ, and P is the Hodge wave operator on two-forms (metric principal part by Weitzenböck, real). ω_F is an exact bisolution: F(Ph) = [A](δdδh) = 0 by M3. The commutator vanishes on Q. ω_F is the Fock vacuum of a one-particle Hamiltonian ν > 0 with no eigenvalue 0, so it is a ground state. The Killing flow ∂_t acts by push-forward, which commutes with P and with complex conjugation. Hypotheses hold. Thm 5.1 does **not** need the commutator to be the causal propagator of P, which is correct here, because E_F ≠ E_P. PASS.
  - Thermal (cosh): Minkowski KMS at β > 0 is in P. PASS.
- **S–V Thm 5.8(b), Remark (ii)** (math-ph/0008029 l.1749–1777). Verbatim, and stated for CAR. PASS for D2. It is not used for Maxwell, which is correct, since the F-algebra is not a CCR structure "induced by a wave operator" in their sense.
- **Hollands 0705.3340 Thm 4** (l.5049–5052), (300)–(301) (l.4962–4975), (119) (l.1946), (122) (l.1982), vector version (l.4067–4072). The quotes are verbatim. The hypotheses (open U ⊂ Σ, smooth boundary, compact closure, H¹(U) = 0) are met by a small geodesic ball through any point of every background, and the pair is used only locally (coincidence limits). Caveat: Hollands' proof is a sketch. The deformation step and the inheritance of (122) are dismissed with "We omit the standard details" (l.5141). This is a published theorem with a sketched proof. It is not a gap in hadamard3, but its tag should say so (r2).
- **BF (114a), (129), (130), §IV E** (1512.06326; non-layout txt l.2650–3115). The equations are found as quoted. Conventions: Hawking–Ellis (l.313), ξ = 1 (Feynman), and Ward identities (33): ∇^μG^A_μν′ + ∇_ν′G^Gh = 0 and G^Φ = G^Gh. These are local and m-independent, so they make sense at m = 0. T^clA (93a) is F^μρF^ν_ρ − ¼gF² plus terms that vanish at m = 0 and Φ = 0. So T^clA[W] = T^cl_F[dd′W], and L := (129) − (114a)/8π² is a combination of v₁ coefficients only: local and geometric. This is as F3 claims. Two soft points that hadamard3 did not mark. (a) (129) is the m → 0 limit of T^A in BF's split (125)–(126a), which BF themselves call "artificial" and ambiguous (l.~2965). Its separate conservation is asserted ("can be checked from relations obtained in Sec. III D"), not displayed. (b) Calling (129) Maxwell's tensor rests on Folacci 1991 (INF, already flagged). Neither point is load-bearing for F3. F3 needs only some conserved, local, Minkowski-normalised prescription whose trace has the scheme-free 62(Ric² − R²/3) part, and the rest of the trace is absorbed into α. The 62 is the universal a-anomaly. VERIFIED: (130) on C = 0 is 62 Ric² − (62/3)R² − 18□R in units of 1/2880π², and the BF/Christensen–Duff spin-1 values (−13 Riem², 88 Ric², −25 R²) reproduce it.
- **Hollands–Wald gr-qc/0404074 eq. (84)** (l.1292–1308). Verbatim: "I_ab and J_ab are the two independent conserved local curvature tensors of dimension (length)⁻⁴ … both … have trace proportional to ∇^a∇_aR." This is a geometric classification in a scalar-field paper. As a classification it is field-independent. Its use in F3 ("every other admissible prescription differs by β̄₁I + β̄₂J") would also need a Wald-type uniqueness argument for Maxwell, which HW do not give. **Not load-bearing**: the conclusion needs only the existence of one prescription with α free, and that comes from adding −(Δα/6)⁽¹⁾H. On C = 0, J = I/3 holds because the Bach tensor (the metric variation of ∫C² = ∫(E + 2Ric² − (2/3)R²)) vanishes. Checked.

### R1.2 F1–F4 (Maxwell), checked step by step
- **F1.** D = ω_F − dd′ω_v. WF(D) ⊂ R, and D is symmetric, so WF(D) ⊂ R ∩ R^flip = ∅ (first covector future in R and past in R^flip, in any single fixed Fourier convention). Correct. **An input hadamard3 did not check, now checked:** D is symmetric only if the antisymmetric part of dd′ω_v equals that of the *positive* ω_F. With the opposite sign, ω_F − dd′ω_v = 2ω_F + C^∞ would not be smooth. Hollands' explicit pair (312) is ω̂_v = −Σ_λ s(λ)Σ_k(2ν)⁻¹u_λk(x)ū_λk(y) with s(S) = 1 and s(L) = s(T) = −1. Under d_xd_y the S and L terms cancel: d(e^{−iνt}φdt) = −e^{−iνt}dt∧dφ, d(e^{−iνt}dφ/ν) = −ie^{−iνt}dt∧dφ, and the products are equal with opposite sign weights. So dd′ω̂_v is exactly the positive transverse Fock two-point function of F on D̂(U), and its commutator is the physical iE_F. The deformation preserves the commutator, so the sign matches. Co-closure of dd′ω_v uses the second identity of (301), d_yω_s = −δ_xω_v, and d_y² = 0. Correct.
  The Ward sign of Hollands (301) versus BF (33), flagged as "not re-derived", is forced. Both identities must hold for the geometric singular parts. In flat space H^A = ηH^s gives ∂^μ(η_μνf(σ)) + ∂_ν′f(σ) = 0, which fixes the relative sign given each paper's δ convention. No gap.
- **F2.** Polarised Maxwell conservation identity plus Synge's rule. Correct.
- **F3.** The definition T^cl_F[ω_F − dd′H] + L does not involve the pair. The pair enters only the proofs of smoothness, conservation and the trace. The trace equals BF (130), since T^cl_F is traceless for any bilinear argument (F·G − ¼·4F·G = 0). The tensor vanishes in Minkowski, where V = v₁ = 0 and the vacuum equals dd′H. It is locally covariant. Correct, with the soft point (a) of R1.1.
- **F4, cosh and K.** The two-form pairing ∫F_abh^ab dvol is conformally invariant in 4D (Ω⁻⁴·Ω⁴), so no weights enter. WF ⊂ R̂ = R (kernel clause 2). Correct.
- **F4, B.** FP §IV (Σ = S³) gives FP-Hadamard, which with Remark (c) gives the μSC for F. Correct.
- **F4, K′.** I re-derived the one-particle bounds. E = δβ with β compactly supported because H²_c(H³) = 0. ‖ν^{−1/2}E‖ = ‖|curl|^{1/2}P_coex(*β)‖ < ∞. The same bound holds for B = curl A. There are no L² harmonic 1-forms on H³, so ν > 0 is injective, and its spectrum reaches 0 without a gap, which is harmless. The Fock vacuum is therefore a ground state, and S–V applies (R1.1). Correct.

### R1.3 Hand steps (Sym), (Loc) (item 2)
- **(Sym).** The base states are invariant under G (E(3), SO(4), SO(3,1)). For the cone, the Lorentz group preserves I⁺(0) and the Milne time τ = √(t² − x²), hence η and the conformal factor. The prescriptions are locally covariant, so ι*⟨T⟩ = ⟨T⟩. The stabiliser SO(3) has no invariant vector in ℝ³, so the only invariant symmetric tensors are ρuu + p(g + uu). Correct for Dirac (the spin lift sign drops out of a bilinear) and for Maxwell.
- **(Loc).** If a = b on a cosmic-time window, the metrics agree on N, and the two conformal times differ by a constant there. The weights Ω^{−3/2} (Dirac), or none (Maxwell F), agree as functions on N. Invariance under the base-state flow then follows: time translation for Minkowski, thermal, ESU and ℝ×H³; for the cone, dilation x → e^c x, under which dd′(ηW₀) is invariant because two-forms carry λ² each and the kernel scales as λ⁻⁴. So the two restricted states coincide on the causally convex N, and locality gives ⟨T⟩_a = ⟨T⟩_b on N. This is exactly the germ-locality hypothesis of kernel clause (4). Clause (4) needs F[a] for every smooth positive a on all of ℝ. Every conformal-time interval fits into the base: ℝ for Minkowski, ESU and ℝ×H³, and the full cone for K. Correct.
- **3.3 (B, K = 0 via de Sitter).** On dS, ⁽¹⁾H = 0 and ⁽³⁾H = R²g/48. VERIFIED by hand: ⁽³⁾H_ab = R²g(1/16 − 1/6 − 1/8 + 1/4) = R²g/48. Equal traces then give ⟨T⟩ = T^Q. The argument is complete except for dS invariance of the transported ESU state (Lüscher–Mack; INF, flagged). Sign check of β: in −+++, ρ_dS = βR²/48 = 3βH⁴, which is H⁴/960π² for a conformal scalar and matches the known positive Bunch–Davies value, so β > 0 is correctly oriented. F is invariant under the counterterm, so K = 0 does not depend on the prescription.

### R1.4 Normalisations: does ⟨T⟩ give exactly T^Q[α, β]? (item 3)
Yes, on the four FRW backgrounds, up to the stated state constant: 0 on cosh (vacuum), K and B; C/a⁴ > 0 on cosh (thermal; the solution needs 8πGρ_r = 3/(4α) > 0, verify-exact.md, so a temperature exists); c/a⁴ on K′. The pieces:
- β_V = 62/(2880π²) per Maxwell field with 8πG = ħ = 1 (a-anomaly, scheme-free, VERIFIED from BF (130)).
- Factor 2: BF use G⁽¹⁾_reg = W/4π², and ⟨T⟩ = T[W]/8π² is the symmetric part of the Wightman function. Consistent.
- α is reached by one counterterm −(Δα/6)⁽¹⁾H. For cosh, Maxwell needs α = 31 against α_ps = −18 (in 1/2880π² units); Dirac is handled the same way.
- Project sign convention, checked. The values used across r2 (ESU zeta 1/240, 17/480, 11/120 and H³ thermal 6, 51, 132) all fit ρ_Q(static, k = ±1) = 3(α + β) with α_ps = (+1, +6, −18). VERIFIED: the ESU Maxwell sum ζ(−3) − ζ(−1) = 11/120 gives density 132 = 3·44 units. BF's −18 □R therefore agrees in sign with the model's α, and DHP's −6 for Dirac is a different prescription or convention. It is harmless because F and c do not depend on α.
- Not shown, and not claimed by hadamard3: ⟨T⟩ = T^Q on non-FRW metrics. The rigorous route covers FRW only.

### R1.5 Global existence and topology (item 4)
- cosh, K and K′ are ℝ⁴. B is I×S³ ≃ ℝ×S³, with H¹ = H² = 0 and H³_c ≅ H₁(S³) = 0 by Poincaré duality. So every compactly supported co-closed f equals δh with h compactly supported, the A- and F-algebras coincide, and there are no flux sectors.
- Each state is the pull-back of a global state on a globally hyperbolic base along a causally convex embedding, followed by conformal transport. Positivity survives pull-back, and no injectivity is needed. These are global states on the whole solution spacetime. Correct.
- The state term keeps ANEC negative on K′. c_V = −22/31 gives ρ + p = 4ρ/3 < 0. VERIFIED that the listed runs satisfy the bounce and violation conditions: Maxwell (δ, a₀) = (−0.5, 0.4) gives c = −0.7097 < −(1 + δ) − a₀² = −0.66 and a₀² = 0.16 < δ_ps − δ = 0.2097. Dirac (−0.5, 0.6) and (−1, 1) also pass. The F values themselves (−82.497 and so on) come from verify-famKp.md and were not rerun here.

### R1.6 INF items (item 5)
- **B: K = 0.** Two independent routes, both INF: zeta = Hadamard on ESU, and Lüscher–Mack dS invariance. They are mutually consistent, and K is prescription-independent. Agreed as INF.
- **K′: c.** Inputs: KMS of the cone state at β = 2π with respect to η (Hislop 1988 / Bisognano–Wichmann type; INF), and the spin-1 Plancherel density (λ² + 1)/π² on H³ (Camporesi–Higuchi 1994; INF). Independent consistency check (heuristic, not a proof): coexact 1-forms on S³ have eigenvalue (n + 1)² and multiplicity 2n(n + 2) = 2(m² − 1) with m = n + 1. Continuing m → iλ gives the density 2(λ² + 1), which matches, and its zeta sum gives the round-1 ESU value 11/120. VERIFIED (mpmath): the thermal energies at T = 1/2π are 6, 51, 132 (units 1/2880π²) for scalar, Dirac, Maxwell, so c = −2, −17/11, −22/31. The mixed-content formula c = −(2N_S + 17N_F + 44N_V)/(N_S + 11N_F + 62N_V) is consistent. Agreed as INF.

### R1.7 Repairs (none changes a conclusion)
- **r1.** F1: add the commutator-sign check of R1.2 (dd′ω̂_v equals the positive transverse Fock function, because the S and L terms cancel), and state the single WF convention. FP (34) and Hollands (122) put the first covector in V̄⁺, S–V (5.1) puts it in N₋, and these differ by Fourier convention. As written, F1 mixes the three.
- **r2.** Tag Hol4 as "THEOREM, proof sketched (deformation and WF inheritance omitted, l.5141)". Tag BF (129) conservation as "asserted, not displayed (T^A 'separately conserved … can be checked')", and note that (129) is BF's self-described ambiguous split taken to m → 0.
- **r3.** Weaken F3's "every other admissible prescription differs by β̄₁I + β̄₂J (Amb)" to "the R² counterterm gives an admissible prescription for every α". HW (84) is a geometric classification from a scalar paper, and Maxwell uniqueness is not shown. It is not needed.
- **r4.** K′/Maxwell: the state is F-Hadamard (μSC for the field-strength two-point function). FP potential-level Hadamardness is not shown. Wherever the final statement says "Hadamard state ω of … Maxwell fields", K′ should read "state satisfying the μSC for F (Hadamard at field-strength level)". Using H³_c = 0, the A- and F-algebras coincide, but FP's definition still asks for a global □-bisolution W, which nobody has constructed.

## R2: adversarial check of hadamard4.md (closing B: K = 0 and K′: c) and of hadamard3.md's Repairs section (task #881, REF-M7b; referee RefH)

Sources re-fetched by me (arXiv PDF → pdftotext, /tmp/refh): BGL funct-an/9302008, DGG 0911.5085, CH95 gr-qc/9505009. Code is my own, /tmp/refh/chk2.py, run in math_python (exit 0). I did not use hadamard4-chk.py.

### R2.0 Verdict
| item | verdict |
|---|---|
| (1) B: K = 0 via BGL plus "ESU ground state = Ω" | **CLOSED with repairs** (q1, q2). The residual hand item (the free Maxwell F-net and the Dirac even subnet satisfy BGL's axioms) is **true and standard**, not a gap. I now support it independently by an explicit two-point check (R2.1c). It is not quoted from a fetched source. |
| (2a) K′: KMS at 2π of the cone state | **CLOSED**. I computed the strip analyticity, periodicity, kernel symmetry and decay independently for a Maxwell component. |
| (2b) KMS + commutator ⇒ Gibbs | **CLOSED with repair** (q3: state the exclusion of zero-frequency terms explicitly). Exact check for the scalar at general Δη, residual 1e-22. |
| (2c) Plancherel densities | **CLOSED**. DGG (5.13) and CH95 (3.69) are confirmed at source. Both densities are independently fixed by Seeley–DeWitt on H³. |
| (2d) thermal energies and c | **CLOSED**. Exact (Bernoulli) values 6, 51, 132, giving c = −2, −17/11, −22/31. |
| hadamard3 Repairs (r1–r4, K49(a)–(c)) | **CLOSED**. They implement R1.7 faithfully; one remark below. |

### R2.1 (1) B, K = 0
- **(a) BGL statement at source** (txt l.~525–560, 612–640). Axioms: a causal, additive net of von Neumann algebras on Minkowski double cones; a local action of the conformal group C by covariant automorphisms; a local unitary representation U with a U-invariant Ω that is cyclic for ∪A(O) (1.6); positive energy. Conclusions (verbatim):
  - "since C̃ is simply connected, U extends to a global unitary representations of C̃ on H";
  - "if H is positive, K is the sum of positive operators, and therefore is positive too";
  - Prop. 1.10: the net extends uniquely to a globally C̃-covariant net on M̃;
  - Cor. 2.2: "U … is the unique representation of the conformal group which implements a covariant action … and preserves the vacuum vector";
  - Thm 2.3(ii): Δ_O^{it} = U(Λ^O_t).
  Ω is invariant under the local U on a neighbourhood of e, and C̃ is connected, so the extended U leaves Ω invariant. This is as hadamard4 §1.1 says. PASS.
- **(b) "ESU ground state = Ω".** The argument is correct. K ≥ 0 and KΩ = 0, and the ESU one-particle Hamiltonian has a gap (lowest frequencies 1, 3/2 and 2 for the scalar, Dirac and coexact one-forms on unit S³). For a free field whose one-particle Hamiltonian is injective, the ground state is unique, so the K-ground state Ω is the ESU Fock vacuum. One link is used implicitly and should be written out (**q1**): BGL's extended net Ã on M̃, with K as the ESU time generator, must be identified with the free ESU field net. That holds because the free-field algebra of a Minkowski diamond is, after conformal transport, the ESU field algebra of the same diamond, and ESU time translates of diamonds cover ℝ×S³. I checked the base case explicitly for the scalar: the ESU mode sum (1/4π² sin r) Σ_m e^{−imt} sin mr equals 1/(8π²(cos t − cos r)), residual 6e-17. That is the conformal image of the Minkowski vacuum.
- **(c) Residual hand item (BGL's axioms for free Maxwell and Dirac).** True and standard: the massless helicity representations extend to positive-energy unitary representations of SU(2,2)~. I support it independently at the two-point level, which is all a quasifree state needs (VERIFIED, chk2.py §1):
  - the scalar W₀ with weight 1 is invariant under a special conformal transformation b = (0.03, −0.02, 0.05, 0.01): relative error 1.6e-14 over 20 random pairs;
  - the **Maxwell F two-point function with weight 0** is invariant under the same transformation: relative error 8.4e-10, limited by the finite-difference Jacobians;
  - **Dirac**: γ·x S(Ix, Iy) γ·y /(x⁴y⁴) = −S(x, y) under inversion I, relative error 1e-13. The sign cancels in a special conformal transformation, which is I∘T∘I.
  So each Minkowski vacuum is locally conformally invariant. The induced Bogoliubov maps preserve the one-particle structure and are unitarily implemented with the vacuum fixed. These are exactly BGL's hypotheses. For the Dirac field, BGL's cyclicity of Ω holds on the even subspace, which U preserves, so apply BGL there; the needed bilinears ψ(f)ψ*(g) are even.
- **(d) Direct dS invariance for the scalar, bypassing BGL.** With the dS embedding Z = (cos r − sin η sin η′)/(cos η cos η′), sympy gives cos η cos η′ · 1/(8π²(cos Δη − cos r)) − 1/(8π²(1 − Z)) = 0 identically. The transported ESU state on global dS is the manifestly invariant 1/(8π²(1 − Z)). This is an independent confirmation of the §3.3 input for spin 0.
- **(e) Small source issue (q2).** BGL print Λ^{V₊}_t = D(e^t) (l.408). That is inconsistent with their own wedge normalisation cosh 2πt and their coherence rule. The correct form is D(e^{±2πt}). hadamard4 §2.1 already notes that the 2π follows from coherence. Since the KMS property is proved directly (R2.2), this is not load-bearing, but the quote should carry "(sic; 2π by coherence)".

### R2.2 (2) K′: the constant c
- **(a) KMS at 2π: my own computation (chk2.py §2).** Setup:
  - Milne coordinates: x = e^η(cosh χ, sinh χ n(θ, φ)).
  - Maxwell kernel ⟨F_ab F_cd′⟩ = η_bd M_ac − η_ad M_bc − η_bc M_ad + η_ac M_bd, with M_ac = (2η_ac/s² − 8z_az_c/s³)/4π².
  - Pulled back with complex Jacobians to the (ηχ, χθ) component at complex Δη.
  Results:
  - periodicity: |G(Δη) − G(Δη − 2πi)| = 0 and 2.5e-14;
  - dilation invariance (shift η and η′ by 5): 2e-12;
  - kernel symmetry G_ABCD(x, x′) = G_CDAB(x′, x): 2e-16. So W(x′, x) is the same function with boundary value from the other side, R(Δη + i0).
  - Strip scan, 1640 points of −6.2 ≤ Im Δη ≤ −0.08: G is finite, max 7.4.
  - Decay: |G| = 1.3e-12 at Re Δη = 12.
  The analytic reason: s = 2e^{η+η′}(cosh r − cosh Δη) has no zero in the open strip for r > 0, the Jacobians are entire, and the kernel is rational in e^η. So W(x, x′)(Δη − 2πi + i0) = W(x′, x)(Δη), which is 2π-KMS for the η-flow, with analyticity in the lower strip (positive temperature). Confirmed.
- **(b) KMS + commutator ⇒ Gibbs.** Both states are quasifree on the same F-algebra with the same commutator E. Fourier transforming in Δη, KMS gives Ŵ(−ω) = e^{−2πω}Ŵ(ω)^t, and the commutator gives Ŵ(ω) − Ŵ(−ω)^t = Ê(ω). So Ŵ = Ê/(1 − e^{−2πω}) for ω ≠ 0. Terms supported at ω = 0 (δ, δ′, …) are not fixed by this. **Repair q3:** exclude them explicitly. Such terms would add a Δη-independent or polynomially growing part to W, but the cone kernel decays like e^{−|Δη|}, as computed in (a). The ground state contributes no atom either: H³ has no L² harmonic one-forms, and the spectrum is purely continuous. For Maxwell at the F level the λ → 0 end is integrable: F carries ω², which cancels the 1/(2πω) from n(ω). Independent exact check for the scalar at general Δη (chk2.py §2b): ground state r/(4π² sinh r (r² − Δη²)) plus the thermal integral equals the cone kernel 1/(8π²(cosh r − cosh Δη)), with |diff| = 3e-23, 7e-24 and 4e-22 at (Δη, r) = (0.3, 1), (−0.8, 2), (0, 0.5). Step confirmed.
- **(c) Densities at source.**
  - DGG (5.13), l.2274: dμ^(s)(λ) = (2 − δ_s0)(λ² + s²)/(2π²(2s+1)) dλ, with eigenvalue −(λ² + s + 1) of ∇² (5.12). For s = 1 the traced density is (λ² + 1)/π², and δd = −∇² + Ric = λ² + 2 − 2 = λ². Matches.
  - CH95 (3.69), l.1401: μ(λ) = 2^{N−4}π|Γ(N/2 + iλ)/(Γ(N/2)Γ(1/2 + iλ))|², with explicit odd-N form ∏(λ² + j²). For N = 3, μ = 2(λ² + 1/4), with heat-kernel prefactor 2^{N−3}Γ(N/2)/π^{N/2+1} = 1/(2π²) from (4.25)–(4.26). CH95's spinor-dimension bookkeeping for odd N is awkward to read off (g(½) = 2^{N/2}). I therefore fixed both densities **independently** by Seeley–DeWitt on H³ (R = −6), fitting A(λ² + B) to the coincidence heat kernel to O(t):
    - coexact 1-forms: tr K₁ − K₀ = (4πt)^{−3/2}(2 + 4t), using a₁ = R/2 − tr Ric = 3 for Δ₁ and e^{−t} for exact forms; this gives A = 1/π², B = 1;
    - two-spinors (D̸² = ∇*∇ + R/4): 2(4πt)^{−3/2}(1 + t/2); this gives A = 1/π², B = 1/4.
  - So the 4-component Dirac field (four thermal degrees of freedom) has 2(λ² + 1/4)/π², and Maxwell (two) has (λ² + 1)/π², as used. Confirmed.
- **(d) Thermal energies, exact.** I used ∫₀^∞ λ^{2k−1}/(e^{2πλ} ∓ 1) dλ = (1 or 1 − 2^{1−2k})|B_{2k}|/(4k). Exact results in units 1/2880π² at T = 1/2π: S = 6, F = 51, V = 132. So c = −E/(3β) = −2, −17/11, −22/31, which agrees with hadamard4 §2.4 and my R1 quadrature.

### R2.3 hadamard3 Repairs section
- r1: the convention statement is correct, since flipping every covector maps FP/Hollands' R onto S–V's R, and the commutator-sign text matches R1.2.
- r2 and r3: faithful.
- K49(c): moving BF's Feynman-propagator subtraction to the Wightman Hollands pair is a legitimate hand step. The symmetric parts G⁽¹⁾ share the Hadamard singular part, and T needs only the symmetric part.
- r4: correctly scoped.
- **Remark (not a defect):** after R2, hadamard3 §0.5 and the §4 table can drop "INF" for K (B) and c (K′). They should be replaced by "THEOREM (BGL) + PROVED-HERE + standard hand item (R2.1c)" and "PROVED-HERE + THEOREM (DGG, CH95)" respectively.
