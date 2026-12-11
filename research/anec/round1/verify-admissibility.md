# verify-admissibility.md — adversarial verification of admissibility.md (task #18, verifier Referee2)

## 0. Verdict
1. **Quotes and attributed positions: PASS.** Twelve of the file's sources fetched in full text (FW, GO, HHR, Hu–Verdaguer, Parker–Simon, Hu 2110.01104, Juárez-Aubry, Dvali, Anderson–Molina-París–Mottola, Simon 1990/1991/1992). 51 quoted fragments compared by normalised string search: 47 verbatim, 4 differ only by OCR or typesetting (§1). No misquote, no position attributed to the wrong author, no quote whose context reverses its meaning.
2. **Computations: PASS.** Re-derived from the stress tensor of 2110.01104 eq. (6) rather than from violations.md's Friedmann equation: energy density, conservation, trace, de Sitter value, reduction of order through third order (identical polynomial), singular reduced solutions, bounce condition, fixed-point modes, the N-scaling table. Every number in admissibility.md §4 and §6 is reproduced (§2).
3. **Final verdict lines (admissibility.md:100–102): stand, with three qualifications that must travel with them.**
   a. **α is not fixed by the field content.** THEOREM HHR eqs. (2.8)–(2.9): the ∇²R coefficient "can be adjusted to any desired value by adding the finite counter term" ∫R², and for vectors it is +12 in dimensional regularisation but −18 in zeta/point-splitting. The α and β/α columns of the table in §4.5 are the dimensional-regularisation values; with the point-splitting values four of the five rows have α < 0 (VERIFIED, §2 item 5), and there the k=0 bounce does not exist. "C-N: in" is therefore a statement about theories whose R² coefficient has the tachyonic sign; β, R·ℓ_P² and R·ℓ² are scheme independent and unaffected. Line 4's "the equations contain G and the field content only through ℓ² (and the ratio α/β)" should say that α/β is a free renormalised parameter.
   b. **"Sub-Planckian at large N" is not treated as sufficient by any of the cited large-N sources on its own.** HHR add a second step ("one can calculate linearized metric fluctuations about this stationary point metric and check they are small"); Hu–Verdaguer's criterion is stability under quantum metric perturbations; FW and Simon deny reliability at L ~ √N·L_p. For the bounce that second step has not been done by anyone here (the file's C-stab row is OPEN). Line 101 is correct only as "admissible at leading order in 1/N".
   c. **The bounce sits at the theory's own instability scale, not merely near it.** VERIFIED on the exact cosh solution (β = 2α, 8πG = 1): h² = 1/(2α), exactly half the squared flat-space runaway rate s² = 1/α; H_dS = 4.27 M_P/√N_V; a thermal radiation bath at the bounce has T = 3.18 M_P/(g_*N_α)^{1/4}. One-line consequences of the constraint 3H² = ρ_r + ρ_q: at the bounce ρ_quantum = −ρ_radiation, and at the de Sitter ends the quantum term is the whole source. This supports the file's §4.6 and its C-eff verdict.
4. **Radiation (question in the task spec).** Needed for the bounce: with Λ = 0, at H = 0 the equation forces `Ḣ² = r/(a⁴αε)`, so r > 0 ⇔ α > 0 (VERIFIED). With r > 0 it obeys NEC and every pointwise condition (ρ + p = 4r/a⁴ > 0). It need not be classical: per hadamard.md and verify-exact.md on this board it can be either classical T^cl or the thermal state of the conformal fields themselves (not re-checked here). For α < 0 a k=0 bounce would need r < 0, i.e. NEC-violating radiation: none exists in the admissible class. frw.md's vacuum heteroclinic F2 has r = 0 (not re-checked here).
5. Minor: §4.6 and the step "a null-complete non-flat solution must leave Rℓ² ≪ 1" are INFERENCE, tagged as such; "Dvali's bound puts the cutoff at M_P/√N" (line 63) reads a mass bound as a cutoff, which the paper's text supports ("number of species at the scale Λ", eq. (1.1)) but the abstract alone does not; C-N's "corrections O(1/N)" rests on FW's and Hu–Verdaguer's reports, Hartle–Horowitz 1981 being unfetched (the file says so).

Status **done**: no wrong claim found; the three qualifications in item 3 are omissions in the verdict lines, not errors.

## 1. Quote comparison
Method: `curl https://arxiv.org/pdf/<id>` (Simon: `http://www.isr.umd.edu/Labs/CSSL/simonlab/pubs/SimonPhysRevD{1990,1991,1992}.pdf`), pdftotext, Unicode NFKC + whitespace and hyphenation normalisation, exact substring search of each quoted fragment; contexts read for every fragment.

| source | fragments | result |
|---|---|---|
| GO 0705.3193 §I, §III | 4 | all verbatim. Context of §III confirmed: the sentence follows GO's dismissal of the anomalous-scaling violation via a change of μ |
| FW gr-qc/9602052 §II B, §IV, note [28] | 13 | 12 verbatim; "…effective Planck length in the rescaled theory, L ∼ L_p,eff = √N L_p" differs only by the position of the √ glyph in the PDF text layer. Note [28] reads "the fluctuations in the stress tensor will however be suppressed relative to its expected value by a factor of √N", as the file reports |
| HHR hep-th/0010232 abstract, §1, §2.5 | 4 | all verbatim |
| Hu–Verdaguer 0802.0658 §3.3, §3.3.1, §6.5 | 5 | all verbatim, including "O(κ̄²/N²)" for the one-graviton-loop diagram |
| Anderson–Molina-París–Mottola gr-qc/0209075 abstract | 1 | verbatim (arXiv abstract page and PDF) |
| Parker–Simon gr-qc/9211002 §1, §3 | 3 + eqs. | verbatim; eq. (3.12) is `ȧ² = 1/(4ã²) − ħα̃₃/ã⁶ + O(ħ²)` in rescaled variables, eq. (3.11) has an α₁ term ∝ Λκρ₀a₀⁴/a⁴ and an α₃ term ∝ (Λ + κρ)², the structure the file claims. Their α₃ is a free parameter of either sign ("For positive (negative) α̃₃ … larger (smaller)"); the file's β > 0 corresponds to α₃ < 0 |
| Hu 2110.01104 §2.3, eqs. (6), (7) | 3 + eqs. | verbatim; author is Bei-Lok Hu, as the file says; eq. (7) is introduced with "Dimensional regularization gives" |
| Juárez-Aubry 1903.03924 §5 | 1 | verbatim; the paper contains no regime restriction (no occurrence of "Planck", "regime", "validity"), so "the S1 position" is a fair label |
| Dvali 0706.2050 abstract | 1 | verbatim on the arXiv abstract page ("puts a lower bound on the Planck mass, which in large N limit is given by NΛ²"); the PDF abstract is worded differently ("must have a value of the Planck mass …") |
| Simon PRD 41, 3720 (1990) abstract | 3 | verbatim |
| Simon PRD 43, 3308 (1991) abstract, §I | 7 | 6 verbatim, 1 OCR ("Oat space" for "flat space"). The next sentence, not quoted by the file, completes the position: "By additionally requiring that all solutions be perturbatively expandable in ħ (as well as 1/N), we change the predictions of the model" |
| Simon PRD 45, 1953 (1992) abstract, §I | 6 | 5 verbatim, 1 OCR ("clasical") |

Positions checked against context: FW's adopted view is "We will appeal to the 1/N limit to give a mathematically clean justification for ignoring graviton contributions … we will not view Eq. (2.6) (or any other known equation) as adequate for describing phenomena where wavelengths comparable to L_p occur" (§II B), and in the 1/N scheme the excluded solutions are those "on scales L ∼ L_p,eff"; the file's C-eff is a faithful rendering. HHR accept the Starobinsky de Sitter solution at H ~ M_P/√N as physical (§1, §2.5). Simon and Parker–Simon reject every solution not perturbatively expandable in ħ. GO's regime clause and §III sentence are as quoted; GO §I also excludes configurations reached "by increasing the fields to Planck scale values".

## 2. Independent computation
Command: `mcp__proof_finder_proof_finder_math_python @/tmp/v18_a.py --timeout-seconds 120` (sympy + mpmath, 2.3 s, deleted afterwards). Differences from the author's script: the stress tensor is built covariantly from eq. (6) on ds² = −dt² + a²dx² (Christoffels, Ricci, ∇∇R); reduction of order is done in the variable y(N) = H², N = ln a, by direct iteration in ε, not with the ansatz H² = F(a) in a. Output:
```
1. rho_q = T_00 from eq.(6): 3*H**4*beta + alpha*( 18*H**2*Hd + 6*H*Hdd - 3*Hd**2 )
   matches 3*beta*H^4 + alpha*(18 H^2 Hd + 6 H Hdd - 3 Hd^2): True
   conservation nabla^a Tq_a0 == 0: True
   trace Tq - [alpha*box R + beta*(R_ab R^ab - R^2/3)] == 0: True
   de Sitter a=e^{Ht}: Tq + 3 beta H^4 g == 0: True  (rho=+3 beta H^4, so H0^2=1/beta at 8piG=1)
2. chain rule on a=t^p: Hd - y'/2 = 0 ; H*Hdd - y y''/2 = 0
   first order: y1 - [beta*h^2 + 4*alpha*Lam*r e^{-4N}/3] = 0
   Lam=0, x=r/a^4: orders 0..3 of H^2: [x, beta*x**2, 2*beta*x**3*(14*alpha + beta), beta*x**4*(2464*alpha**2 + 256*alpha*beta + 5*beta**2)]
   agree with admissibility.md line 46: [True, True, True]
3. eps*beta=0.01: t(a:0->1)=0.95124922 (closed form (sqrt(4+c)-sqrt(c))/2 = 0.95124922), affine length=0.65534627
3. eps*beta=1.0: t(a:0->1)=0.61803399 (closed form (sqrt(4+c)-sqrt(c))/2 = 0.61803399), affine length=0.4712267
4. H=0: [(A**4*Lambda/3 + r)/(A**4*alpha*epsilon)]  -> Hd^2 = (Lam/3 + r/a^4)/(eps*alpha): needs r/alpha>0 when Lam=0
   de Sitter modes s: [(-3*H0*alpha - sqrt(alpha*(9*H0**2*alpha - 4)))/(2*alpha), (-3*H0*alpha + sqrt(alpha*(9*H0**2*alpha - 4)))/(2*alpha)]  ; Minkowski O(delta^2): [-sqrt(1/alpha), sqrt(1/alpha)]
5. 1 Maxwell              beta=0.002181 alpha(dimreg)=0.0004222 alpha(zeta/point-split, HHR eq.2.8)=-0.0006333  R*lP^2=218.9  H^-1/(sqrt(N) lP)=0.2341  beta/alpha=5.167
5. N_V=219                beta=0.4777 alpha(dimreg)=0.09246 alpha(zeta/point-split, HHR eq.2.8)=-0.1387  R*lP^2=0.9995  H^-1/(sqrt(N) lP)=0.2341  beta/alpha=5.167
5. N_V=1e4                beta=21.81 alpha(dimreg)=4.222 alpha(zeta/point-split, HHR eq.2.8)=-6.333  R*lP^2=0.02189  H^-1/(sqrt(N) lP)=0.2341  beta/alpha=5.167
5. N_S=1e4                beta=0.3518 alpha(dimreg)=0.3518 alpha(zeta/point-split, HHR eq.2.8)=+0.3518  R*lP^2=1.357  H^-1/(sqrt(N) lP)=0.02974  beta/alpha=1
5. SM-like 4S+22.5D+12V   beta=0.03502 alpha(dimreg)=0.009956 alpha(zeta/point-split, HHR eq.2.8)=-0.002709  R*lP^2=13.63  H^-1/(sqrt(N) lP)=0.1512  beta/alpha=3.518
   R*lP^2*N_V = 218.8981 ; beta for R*lP^2<1: 0.4775 ; GO a=1/(2880 pi^2)= 3.518e-5 ; ratio 1.357e+4
6. cosh ansatz, beta=2alpha>0: [{h: sqrt(2)/(2*sqrt(alpha_p)), r: 1/(4*alpha_p)}]  ; residual for all t: [0]  => h^2 = 1/(2 alpha) = (runaway rate)^2/2, r = 1/(4 alpha) > 0
   radiation: rho+p = 4 rho/3 = 4 r/a^4 = 1/alpha_p /a^4 > 0 (NEC holds); at the bounce rho_q = -rho_r exactly (G_00=0): quantum/classical source ratio = -1; at the de Sitter ends rho_r/rho_q -> 0
   thermal T^4 at the bounce = rho/(pi^2 g*/30) = 2025/(2*pi**2*G**2*N_alpha*g_star)  -> T*sqrt(G) = 3.1825 /(g* N_alpha)^(1/4) ; H_dS*sqrt(G) for N_V Maxwell = 4.2710 /sqrt(N_V)
```
Line by line against admissibility.md: item 1 confirms the equation of §4 (line 43) and that the sign conventions are consistent (the tensor is conserved, so the relative sign of the □R and R² pieces is the right one for (−+++) with R_ab = +3H²g_ab in de Sitter); item 2 = §4.1 (line 46, all three orders; the Catalan remark for α = 0 follows: 1, 1, 2, 5); item 3 = §4.2 (line 48) and (E); item 4 = §4.3–4.4 (lines 49–50) and (C), (D); item 5 = the table of §4.5 and (F), all five rows, plus one column the file does not have; item 6 is new.
All coefficients of the reduced series are positive for α, β > 0, so the reduced equation has no bounce through third order, as claimed. For α < −β/14 the second-order coefficient is negative, but only where εβx ~ 1, outside the perturbative domain; the claim is not weakened.

## 3. Attack on the verdict lines
- **Line 100 (C-ro: inadmissible).** Holds. Ḣ at the bounce ∝ ε^{−1/2} is exact (item 4); Simon 1992's abstract says in so many words that with the constraint "Starobinsky inflation is no longer a solution". Scope the file states and should keep: k=0, orders 1–3, Λ > 0 with r > 0 only as INFERENCE.
- **Line 101 (C-N: admissible, hence a counterexample under C-N).** Holds as a conditional, and the condition "Referee confirming the solution" is now met elsewhere on the board (verify-proof.md, verify-exact.md). Qualifications 3a–3c of §0 apply. In particular the positive answer to "is sub-Planckian at large N enough?" exists in the cited literature only in HHR, and HHR's own procedure continues: "Finally, one can calculate linearized metric fluctuations about this stationary point metric and check they are small." Hu–Verdaguer: "a solution of semiclassical gravity is valid when it is stable with respect to quantum metric perturbations", stated to be "equivalent to the validity criteria that one might advocate within the large N expansion". So the large-N literature itself does not stop at C-N; the honest label is **C-N at leading order: in; C-N plus the fluctuation/stability check its own proponents require: OPEN.**
- **Line 102 (GO as worded).** Holds. GO's two sentences are as quoted, and the numbers are right (β ≥ 0.4775 needed; 1.357·10⁴ times a = 3.518·10⁻⁵). INFERENCE flagged by the file and worth repeating: GO never discuss large N; identifying "higher-order terms … enter with large coefficients" with β ~ N is the file's extraction, not GO's statement. A second GO sentence points the same way and could be added: in §III GO call a configuration in which T_ab "is infinitesimal compared to G_ab" irrelevant, i.e. they think of the quantum term as a correction, whereas on the bounce it equals the classical source in magnitude at t = 0 and is the entire source at the ends (item 6).
- **N-scaling.** R·ℓ_P²·N_V = 218.8981 and H⁻¹ = 0.2341·√N_V·ℓ_P confirmed; "R·ℓ² = 12 for every N" is immediate from H² = 1/(8πGβ). The exact cosh solution on the board has sup R = 12h² = 12/(8πGβ) as well (β = 2α), so the file's scaling statement covers it.
- **Not attackable here:** whether 1/N corrections are uniformly small on the bounce (the file's own OPEN in §4.7); C-stab for the bounce.

## 4. Edits admissibility.md needs (none changes a number)
1. Line 4 and the table of §4.5: state that α (hence β/α and the sign that permits the bounce) is a renormalisation parameter; cite HHR eqs. (2.8)–(2.9); mark the α column "dimensional regularisation".
2. Line 101: append "at leading order in 1/N; the fluctuation/stability check required by HHR §1 and Hu–Verdaguer §3.3 is open".
3. Line 63: attribute the cutoff reading to Dvali's text (eq. (1.1)), not the abstract, or tag it INFERENCE.
