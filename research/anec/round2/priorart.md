# priorart.md — task #73 (Lit): novelty and prior-art audit of the round-1 results

## 0. Verdict
1. **The geometry of the capstone is prior art; its status as a semiclassical solution is not.** The flat cosh scale factor with its exact affine ANEC value is Sec. III A of Burwig–Easson arXiv:2510.13971 (a(t)=h⁻¹cosh ht, k=0, "I_ANEC = −πh²", supported by phantom matter, no field equation). Their Theorem (eq. (4)–(5)) and arXiv:2605.18965 Thm 1 prove that every null-complete non-static k=0 FRW and every null-complete k=−1 FRW has affine ANEC < 0 (= −2∫H²/a dt for k=0, liminf with independent endpoints). No fetched source shows that a=cosh(t/√(16πGα)) with radiation solves the anomaly-driven semiclassical equation with β=2α. Round-1 items new: that identity, the reading of anomaly-driven solutions as counterexamples to self-consistent achronal ANEC, and the Lean kernels.
2. **δ=0 is not open at the model level. The δ=0 open-universe solution was published in 1980.** Mamaev–Mostepanenko, Sov. Phys. JETP 51 (1980) 9, eqs. (12), (13), (15), (18), remove ⁽¹⁾H by a finite R² counterterm (that is, δ=0) and solve k=−1 with the conformal vacuum. In their solution the scale factor reaches a minimum ã ≈ d+eη² at η=0 and tends to Milne as η→∞. Its time-symmetric extension is the δ=0 endpoint of round-1 family K′, and its state coefficient γ_σ/(3α_σ) equals round-1's c = −(1+δ_ps) for scalar and Dirac fields. I re-derived it here: all 16 field equations hold, the solution is complete and achronal (as K′), and ANEC = −7.0111 (scalar), −14.904 (Dirac) (§2). This puts round-1's "δ=0: OPEN" (verdict §0.3) at the same level as K′: it now has an existence proof by quadrature, with the same Hadamard caveat. At δ=0 the 00 equation is first order, so there is no runaway mode.
3. **Rigidity is a rediscovery.** Several published results already contain "on shell, achronal ANEC on a null line ⇔ the line is non-generic (tidally flat)" and "liminf∫R_kk ≤ 0 on every null line". These are GO 0705.3193 Lemma 1, Wall 0910.5751 (§1: "no generic spacetimes which satisfy their condition except trivially"), Witten 1901.03928 §8.3, and the Tipler/Borde/Chicone–Ehrlich focusing theorems as reported in Kontou–Sanders 2003.01815 eqs. (111)–(112). The conformally flat lemma is the averaged (liminf) analogue of Folkestad–Hernández-Cuenca 2106.09037 Lemma 1 and Theorems 1–3, which use the pointwise NCC. For FRW it is Burwig–Easson's theorem. The general conformally flat liminf form, and the round-1 statement that the lemma applies to semiclassical solutions, were not found in any fetched source.
4. **No fetched source claims that an anomaly-driven or R² bounce violates (self-consistent) achronal ANEC.** Kontou 2405.05963 §3.4 (2024): "The self-consistent achronal ANEC is free of violations in the realm of semiclassical gravity". Urban–Olum 1002.4689 §V: "no violations of 'self-consistent achronal ANEC' are known". Zhang–Zhou 2608.29556 §IV D treats Graham–Olum as an input ("If it holds for the total renormalized source, no non-static Bianchi I cosmology with sections R³ is null complete") and does not mention the anomaly bounces. Round 1 therefore contradicts a "no known violations" sentence. It contradicts no theorem.
5. **Stability (f): no prior result decides C-stab for any round-1 background.** Cesar e Silva–Shapiro 2012.10554 §3, §5 is homogeneous only: anomaly bounces (dS-contraction → dS-expansion) are stable for data set at the bounce and unstable forward from the far past; "the stable bounce due to the anomaly-induced semiclassical corrections is impossible". Fabris et al. 1112.5202 §4–6: tensor-mode stability is fixed by the sign of the classical Weyl² coefficient, not by the anomaly terms. Azuma–Wada (PTP 75 (1986) 845), abstract only: Minkowski at Λ=0 is unstable "irrespectively of the sign of a parameter". No inhomogeneous or 1/N analysis of cosh, B, K, K′ or the δ=0 solution exists in any fetched source.

Tags (decisions.md item 2): THEOREM = stated in a source fetched this session (arXiv PDF via pdftotext, INSPIRE abstract via API, or JETP scan read as images), with location; VERIFIED = math_python run in §2; INFERENCE = my argument; NOT FETCHED = paywalled or blocked, so no claim is made about its content.

## 1. Findings by question
**(a) The k=0 cosh bounce with radiation.**
- THEOREM, 2510.13971 §III A eq. (11) and 2605.18965 §5.2: a=h⁻¹cosh(ht), k=0, ρ+p = −2h² sech²(ht), I_ANEC = −πh² (their a(t)-normalisation). The same a(t) for k=+1 is global de Sitter (I_ANEC=0). There is no semiclassical source. Status: rediscovery of the geometry and ANEC value. The field-equation identity (verify-exact.md) is new as far as fetched sources go.
- THEOREM, Anderson PRD 28 (1983) 271 and PRD 29 (1984) 615, abstracts (INSPIRE 195125, 201920): the paper considers "only solutions which at late times approach ... general relativity"; "for β>3α>0 there is always one solution which undergoes a 'time-symmetric bounce' and which contains no singularities or particle horizons". cosh has β=2α<3α and de Sitter ends, so it is outside that class. INFERENCE: Anderson's bounce has no particle horizons, so its conformal time spans ℝ and it is conformal to all of Minkowski. Round-1's lemma then gives ANEC<0. This makes it a C-ac counterexample at 0<δ<1/3 (tachyonic sign), asserted to exist in 1983 and not re-derived here. Forwarded to Master (#247).
- THEOREM, Hu 2110.01104 §2.3: FHH 1979 covers α>0, β<3α (cosh's range). NOT FETCHED: the FHH full text (PRD 20, 1757, paywalled), so whether cosh appears there is OPEN. Also not fetched: Starobinsky PLB 91 (1980) 99, Vilenkin PRD 32 (1985) 2511 (abstract only: de Sitter / Starobinsky inflation, no bounce mentioned), Wada PRD 31 (1985) 2470 and Azuma–Wada PTP 75 (1986) 845 (abstracts only; "contraction followed by expansion" occurs in their k=0 Λ-classification, with no closed form stated in the abstract).
- THEOREM, Mamaev–Mostepanenko 1980 (above), eq. (11) and following: k=0 gives only Minkowski and de Sitter (ã=α^{1/2}/η). This agrees with round-1's frw.md δ=0, k=0 row. Their k=+1 solution ã=α^{1/2}/cos η is global de Sitter (the closed cosh).
- THEOREM, Pelinson–Shapiro–Takakura hep-ph/0208184 eqs. (18)–(20): the de Sitter-type solutions are exp, sinh (k=−1), cosh (k=+1), all de Sitter. Netto–Pelinson–Shapiro–Starobinsky 1509.08882 (abstract) concerns stable/unstable anomaly-induced inflation, with no bounce. Cesar e Silva–Shapiro 2402.18785 §3 eqs. (6)–(13): a different bounce, driven by the anomaly in the radiation sector (β F² ln a term), with H² = M/a⁴ ln(a/a0) + … (eq. (8)). It is not the cosh solution.

**(b) Closed and open anomaly-driven bounces (B, K, K′).**
- THEOREM, Anderson 1984 abstract: with nonzero spatial curvature, the β>3α>0 time-symmetric bounce persists (asymptotically classical). B (k=+1, δ=−1/5) has α_A<0 and de Sitter ends, so it is outside that class. No fetched source gives B. Status: new as far as fetched sources go.
- THEOREM, Cesar e Silva–Shapiro 2012.10554 §4 (numerical, k=0, with a remark that "qualitatively the same situation with bounce holds for the k=+1 space geometry"): dS→dS bounces at c>0 in their notation. These are de Sitter-type, k=0, not achronality-checked.
- THEOREM, Gao–Anderson–Link 2308.11040 §IV: closed FRW + Λ + conformal fields (+radiation); bounces survive four order-reduction methods ("we have not found any new qualitative behaviors when order reduction methods are used"). These are k=+1 de Sitter-like bounces and nobody checked them for null lines.
- **K′ at δ=0: rediscovery (1980).** THEOREM, Mamaev–Mostepanenko eqs. (4), (5), (12), (15), (18), (19). The state term is δ_{κ,−1}γ_σJ_ik with J = a⁻⁴diag(1, −⅓γ_αβ), coefficients α₀=1, γ₀=−6, α_{1/2}=11/2, γ_{1/2}=−51/2 (units 1/1440π²). The solution (15) "expand[s] without limit as η varies from 0 to +∞, beginning at η=0 with a size of the order of the Planck length". It approaches Milne. VERIFIED (§2): this is the δ=0 member of K′ with c = γ/(3α) = −2 (scalar), −17/11 (Dirac) = −(1+δ_ps). It also SOURCE-backs the Dirac coefficient c that verify-famKp.md (i) had at INFERENCE level. Maxwell is still not covered. K′ for δ<0 and K: no fetched source found them, so they are new as far as fetched sources go.

**(c) Rigidity / no null lines.** THEOREM sources: Galloway math/9909158 §4 (null lines are free of conjugate points; Thm 4.1 null splitting under NEC + null completeness); GO 0705.3193 Lemma 1 (generic + Condition 1 ⇒ no complete achronal null geodesics); Wall 0910.5751 §1 (quoted in §0.3); Witten 1901.03928 §8.2 eq. (8.13) (strict ANEC ⇒ a long enough segment is not achronal) and §8.3 ("complete achronal null geodesics are highly nongeneric"); Kontou–Sanders 2003.01815 eq. (112) (Tipler: liminf∫R_kk ≥ 0 ⇒ conjugate points, Borde, Chicone–Ehrlich); Folkestad–Hernández-Cuenca 2106.09037 Lemma 1, Thms 1–3, eq. (3.7) (pointwise-NCC conformal rigidity; it uses the averaged null curvature as a bound); Zhang–Zhou 2608.29556 Cor. 2 (Bianchi I: achronal ANEC on three directions ⇒ Minkowski) and its statement that integral focusing is "classical [40–45]". Status: round-1's L0 and the rigidity reading are rediscoveries. The Lean kernels riccati-focusing and conformal-rigidity formalise known mathematics. The general conformally flat liminf lemma is a modest extension (averaged rather than pointwise; general Ω rather than FRW).

**(d) Explicit claims of ANEC violation by anomaly or R² bounces.** None found (§0.4). Related but distinct: GO 0705.3193 §III discusses the anomalous rescaling violation (Visser) and rules it out because "higher-order terms ... enter with large coefficients". This is the clause round 1 calls GO-§III. Zhang 2610.24905 §II B eqs. (4)–(7) proves that with b=0 (no □R term) and 0<a≤2c, conformal matter plus other matter of non-negative trace cannot turn an anisotropic flat universe around, because Ḣ ≤ −5S/54 at H=0. The isotropic case is degenerate there ("the anomaly terms of Eq. (6) vanish at the turn"), so this does not contradict round-1's k=0 δ=0 "only Minkowski/de Sitter".

**(e) Citations of GO 0705.3193 (INSPIRE, 135 records, all titles scanned; abstracts fetched for the 2019–2026 candidates).** None proves or refutes self-consistent achronal ANEC beyond round-1's proofmap.md. New since round 1:
- Burwig–Easson 2510.13971 (PRD 113, 083530) and 2605.18965 impose ANEC on FRW geometry. This is kinematic: an Einstein-frame effective source, not a theorem about quantum fields.
- Zhang–Zhou 2608.29556 extends this to Bianchi I, conditional on GO.
- Easson 2604.27103 and Easson–Lesnefsky 2404.03016 are classical complete cosmologies.
- Zhang 2610.24905 is a Casimir three-torus turning point. Its light rays are not achronal, so in the author's words it "violates the averaged condition without contradicting the achronal one".
- Others (wormholes 2607.28738, 2606.12528, 2511.21017; QEI/SNEC 2412.10618, 2503.19955, 2512.04934; holography 2301.12170, 2509.01286) are test-field or different settings.

**(f) Stability.** See §0.5. Further THEOREM-level inputs:
- HHR hep-th/0010232 §4: the flat-space tachyon for α>0 is avoided by choosing the R² counterterm.
- Anderson–Molina-París–Mottola gr-qc/0209075: linear-response criterion; flat space is stable on scales ≫ ℓ_P.
- Hu–Roura–Verdaguer gr-qc/0402029: the stochastic-gravity criterion; flat space is stable.
- Fröb–Papadopoulos–Roura–Verdaguer 1301.5261: de Sitter is stable against all metric perturbations under order reduction.
- Matsui–Watamura 1910.02186: a homogeneous flat universe in semiclassical gravity "is unstable".
- Silva–Shapiro 2608.09720 §1: perturbations of their bounce are "a necessary element", not done.

Forwarded to Stab (#225, #240, #248).

## 2. VERIFIED: the δ=0 open-universe solution (Mamaev–Mostepanenko 1980) in round-1 units
Units: 8πG=1, β_A=1, α_A=0. The state is radiation with (8πG/3)ρ = c/a⁴, c = −C, C = 1+δ_ps. With X = H² − 1/a², the 00 equation is X − X² = c/a⁴. On the classical branch this gives ȧ² = F(a) := (a²−δ_ps)/(1 + a²/2 + ½√(a⁴+4C)), bounce a₀² = δ_ps (requires δ_ps > 0: scalars and Dirac; δ_ps = (N_S+6N_F−18N_V)/N_β per verify-famKp.md (v)). INFERENCE: F'(a₀)>0 gives a regular, time-symmetric turning point. As a→∞, F→1 (Milne), so ∫a dt and ∫dt/a diverge: the solution is complete, conformal to all of ℝ×H³, and achronal by verify-famKp.md (iii). The ANEC integral is −2∫(H²+1/a²)dt/a − 2[H/a], with H/a→0 at the ends. Script /tmp/r2_73.py (math_python, 1.7 s, deleted afterwards):
```python
import sympy as sp, mpmath as mp
t,r,th,ph=sp.symbols('t r theta phi');C,s=sp.symbols('C s',positive=True);a=sp.Function('a')(t);X=[t,r,th,ph];n=range(4);S=sp.simplify
g=sp.diag(-1,a**2,a**2*sp.sinh(r)**2,a**2*sp.sinh(r)**2*sp.sin(th)**2);gi=g.inv()   # k=-1 FRW, 8piG=1, beta_A=1, alpha_A=0 (delta=0)
Gam=[[[S(sum(gi[i,l]*(sp.diff(g[l,j],X[m])+sp.diff(g[l,m],X[j])-sp.diff(g[j,m],X[l])) for l in n)/2) for m in n] for j in n] for i in n]
Rie=lambda i,j,m,q:sp.diff(Gam[i][j][q],X[m])-sp.diff(Gam[i][j][m],X[q])+sum(Gam[i][m][l]*Gam[l][j][q]-Gam[i][q][l]*Gam[l][j][m] for l in n)
Ric=sp.Matrix(4,4,lambda j,q:S(sum(Rie(i,j,i,q) for i in n)));R=S((gi*Ric).trace());R2=S((gi*Ric*gi*Ric).trace())
Tq=sp.Rational(2,3)*R*Ric-Ric*gi*Ric+g*R2/2-g*R**2/4                       # beta-part of arXiv:2110.01104 eq.(6)
ul=sp.Matrix([-1,0,0,0]);Ts=(-3*C/a**4)*(sp.Rational(4,3)*ul*ul.T+g/3)     # state: (8piG/3)rho = c/a^4, c=-C, p=rho/3
E=Ric-R*g/2-Tq-Ts;a0s=C-1                                                  # C = 1+delta_ps, bounce a0^2 = delta_ps
F=(s**2-a0s)/(1+s**2/2+sp.sqrt(s**4+4*C)/2)                                 # adot^2 = F(a), classical branch of X-X^2=-C/a^4
sub=lambda e:S(e.subs(sp.diff(a,t,2),sp.diff(F,s)/2).subs(sp.diff(a,t),sp.sqrt(F)).subs(a,s))
print('residual G-Tq-Ts on adot^2=F(a): diag',[sub(E[i,i]) for i in n],'offdiag all 0:',all(S(E[i,j])==0 for i in n for j in n if i!=j))
print('F - [1+a^2(1-sqrt(1+4C/a^4))/2] =',S(F-(1+s**2*(1-sp.sqrt(1+4*C/s**4))/2)))
for name,dps,Gs in (('scalar',mp.mpf(1),1),('Dirac',mp.mpf(6)/11,mp.mpf(2)/11)):   # Gs = G/(180pi) in these units
    Cv=1+dps;a0=mp.sqrt(dps);D=lambda x:1+x**2/2+mp.sqrt(x**4+4*Cv)/2;Fn=lambda x:(x**2-a0**2)/D(x);q=lambda u:mp.sqrt((2*a0+u**2)/D(a0+u**2))
    I=mp.quad(lambda u:2*(Fn(a0+u**2)+1)/((a0+u**2)**3*q(u)),[0,1,10,mp.inf])   # int_{a0}^inf (H^2+1/a^2)/(a^2 H) da, a=a0+u^2
    eta=lambda A:mp.quad(lambda u:2/((a0+u**2)*q(u)),[0,1,mp.sqrt(A-a0)]);A=mp.mpf(10)**6
    Rb=6*(mp.diff(Fn,a0)/2/a0-1/a0**2)
    print(name,'a0=%s e/d=%s f/d=%s GR/180pi at bounce=%s ANEC=-4I=%s'%(mp.nstr(a0,8),mp.nstr(mp.diff(lambda x:x**2*Fn(x),a0)/4/a0,6),mp.nstr(A/mp.exp(eta(A))/a0,6),mp.nstr(Gs*Rb,6),mp.nstr(-4*I,12)))
```
```
residual G-Tq-Ts on adot^2=F(a): diag [0, 0, 0, 0] offdiag all 0: True
F - [1+a^2(1-sqrt(1+4C/a^4))/2] = 0
scalar a0=1.0 e/d=0.166667 f/d=0.244924 GR/180pi at bounce=-4.0 ANEC=-4I=-7.01113713896
Dirac a0=0.73854895 e/d=0.107143 f/d=0.151025 GR/180pi at bounce=-1.57143 ANEC=-4I=-14.9040386546
```
Comparison with MM:
- **Matching values.** Scalar d₀=1, e₀=1/6, f₀=0.245 and r₀=4 (their GR/180π=−r at η≈0) all match. Dirac d_{1/2}=√3 matches (√(α_{1/2})·a₀ = √(11/2)·0.738549 = 1.7321), and so does r_{1/2}=1.571. This confirms the identification c = γ/(3α).
- **Unresolved values.** MM's e_{1/2}=0.107 equals my e/d, not e. Their f_{1/2}=0.211 matches neither my f/d=0.151 nor f=0.262 (MM units). The convention or a typo is unresolved. The bounce radius, the curvature and the equation are unaffected.
- **Caveats** (INFERENCE):
  - MM give only η≥0; the η<0 half follows from time symmetry of ȧ²=F(a).
  - The solution needs the finite R² shift Δ = −δ_ps (MM: "we eliminate ... ⁽¹⁾H ... by means of a finite renormalization").
  - Its curvature is Planckian unless N_β is large. MM: "sizes of the order of the Planck length".
  - The Hadamard status of the state is that of K′ (verify-famKp.md (ii)).

## 3. Not fetched, and what each would decide
- **FHH 1979** (PRD 20, 1757): would show whether cosh is a 1979 closed form.
- **Azuma–Wada 1986** (PTP 75, 845; Cloudflare-blocked) and **Wada 1985** (PRD 31, 2470): same question for k=0 with radiation, plus the Minkowski-instability argument.
- **Starobinsky 1980**, **Vilenkin 1985**, and **Anderson 1983/84** full texts: the existence proof of the C-ac bounce.

Recommendation: a session with APS/OUP access should read FHH §IV and Azuma–Wada §3 before any "new" claim about cosh is published.

New relative to the literature: the exact cosh solution of the anomaly-driven semiclassical equation (β=2α, k=0 with radiation) and its reading as an S1 counterexample; Theorem B (k=+1, δ=−1/5); families K and K′ for δ<0; the use of these solutions against self-consistent achronal ANEC, which nobody in the fetched literature has done (§0.4); the Lean kernels and the general conformally flat liminf lemma (modest). Rediscoveries: the flat cosh geometry with I_ANEC=−πh and the flat/open FRW ANEC obstruction (Burwig–Easson 2510.13971, 2605.18965); the δ=0 endpoint of K′, including the Dirac state coefficient (Mamaev–Mostepanenko, Sov. Phys. JETP 51 (1980) 9); "on-shell achronal ANEC = no generic null lines / rigidity" and L0 (GO Lemma 1, Wall 0910.5751, Witten 1901.03928 §8.3, Tipler/Borde/Chicone–Ehrlich via Kontou–Sanders eq. (112), Folkestad–Hernández-Cuenca 2106.09037); and an asymptotically classical k=0 bounce at β>3α>0 (Anderson 1983, existence asserted). Contradicted: round-1 verdict §0.3 "δ=0: OPEN" (a δ=0 k=−1 solution exists, Mamaev–Mostepanenko 1980, re-verified in §2); round-1 verdict §0.10 "C-ac only via K, K′" (Anderson's 1983 bounce is an earlier k=0 C-ac candidate, INFERENCE); and the literature statement "no violations of self-consistent achronal ANEC are known" (Kontou 2405.05963 §3.4; Urban–Olum 1002.4689), which is contradicted conditionally on round-1 check (ii). No round-1 theorem was contradicted by any source.
