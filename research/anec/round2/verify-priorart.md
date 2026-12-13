# verify-priorart.md — task #79 (VerLit): independent check of priorart.md (δ=0 / Mamaev–Mostepanenko 1980; prior-art attributions)

## 0. Verdict: PASS, with one qualifier that changes how the δ=0 result enters the ladder, three minor corrections, and one new finding
1. **PASS (VERIFIED, own script, different chart and method).** Mamaev–Mostepanenko (MM), Sov. Phys. JETP 51 (1980) 9 (= ZhETF 78, 20), eqs. (12), (13), (15), (18) is the δ=0, k=−1 solution with the ℝ×H³ ground-state term. In units 8πGβ_A=1: X − X² = −C/a⁴, C = −γ_σ/(3α_σ) = 1+δ_ps (2 scalar, 17/11 Dirac); ȧ² = F(a) = 1 + a²/2 − ½√(a⁴+4C); bounce a₀² = δ_ps. All 16 components of G_ab = 8πG(T^Q+T^state) vanish identically on shell. The time-symmetric extension is smooth (F smooth for a>0, F(a₀)=0, F′(a₀)>0). ANEC = ∫R_kk dλ = **−7.011137138962** (scalar), **−14.90403865455** (Dirac), three independent quadratures agreeing to 13 digits. Lit's values −7.0111 / −14.904 are confirmed.
2. **QUALIFIER (the claim "δ=0 is not open" holds for the state-term model only, not for the Lean rung).** The non-anomaly part of MM's source is negative radiation, a²T^state_kk = −4C/a⁴ < 0. It violates NEC, so the MM pair is NOT a member of Master's `T_anom 0 β` (master.md:14,44,46: S_cl must be NEC). MM therefore decides δ=0 for matter laws that contain the ℝ×H³ ground-state term (round-1 S1 / rung M7 with the R² coefficient tuned to δ=0), at the same evidence level as K′ (state and Hadamard property at INFERENCE level). It does not decide MC[T_anom 0 β, A_true]. INFERENCE (my argument, §1.5): inside T_anom 0 β the FRW k=0 and k=−1 sectors on ℝ⁴ contain no null-complete non-static member at all, so no FRW counterexample exists there.
3. **Dirac mismatch resolved: both are errors in MM's printed constants, not conventions, and they do not touch the solution.** MM's own closed form (15) reproduces my quadrature of (13) to 30 digits and gives e_{1/2} = 0.18558, f_{1/2} = 0.26158. The printed e_{1/2} = 0.107 equals e/d = (b−4)/(2(b+4)) = 3/28: the coefficient of η² in ln ã (MM's working variable is C = (ln ã)˙), i.e. the factor d_{1/2} = √3 was dropped; invisible for the scalar because d₀ = 1. The printed f_{1/2} = 0.211 matches no consistent rescaling (f/d = 0.151; f·c_{1/2} = 0.2104 is the nearest simple slip); its origin is not identified. Every other printed Dirac constant checks (§1.4).
4. **Prior-art spot checks: 10 of 10 attributions confirmed against the fetched text** (§2). Three minor corrections: Witten's "highly nongeneric" sentence is in §8.6 ("Complete Achronal Null Geodesics"), not §8.3; Burwig–Easson 2510.13971's Theorem carries the hypothesis "bounded curvature invariants" and is a proof sketch (priorart §0.1 omits this; 2605.18965 Thm 1 removes it); MM print J_ik = a⁻²(…) in conformal-time covariant components, priorart quotes a⁻⁴ (correct for mixed components). None changes a conclusion.
5. **NEW (VERIFIED here, not yet independently verified): a second δ=0 solution with a NEC classical source.** δ=0, k=+1, conformal vacuum + classical radiation 0 < c_r < 1: X − X² = c_r/a⁴, + branch, bounce a₀² = 1+c_r, de Sitter at both ends, conformal height L < π (achronal by frw.md §2), F < 0 (e.g. c_r=0.1: L−π = −0.2197, F = −0.4101). It needs no negative-energy state, and no R² counterterm when δ_ps = 0. It lives on ℝ×S³, outside the single-chart formalism of the Master Conjecture.

Tags: THEOREM = text fetched this session (JETP scan read as page images at 220–600 dpi; arXiv PDFs via pdftotext; INSPIRE API); VERIFIED = math_python run of §3; INFERENCE = my argument.

## 1. Job 1: the δ=0 counterexample
**1.1 Source (THEOREM, MM read from https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf).** Eq. (4): ⟨T_ik⟩′ = (1/1440π²)(α_σ⁽³⁾H_ik + β_σ⁽¹⁾H_ik + δ_{κ,−1}γ_σJ_ik); eq. (5): α₀=1, β₀=−1/6, α_{1/2}=11/2, β_{1/2}=−1/2, γ₀=−6, γ_{1/2}=−51/2. "Therefore, we eliminate from (4) the term containing ⁽¹⁾H_ik by means of a finite renormalization of the constant in front of R² in the unrenormalized Lagrangian of the gravitational field." Eq. (12): C²−1 = α_σã⁻²[(C²−1)² + γ_σ/3α_σ], ã = a(180π/G)^{1/2}, C = (ln ã)˙. After (19): the models (15) "expand without limit as η varies from 0 to +∞, beginning at η=0 with a size of the order of the Planck length"; for η ≳ 3 "described by the Milne metric". Checks: 6|β_σ|/α_σ = 1, 6/11 = δ_ps; γ_σ/(3α_σ) = −2, −17/11 = −(1+δ_ps). MM's scalar is complex (α₀ = 2 real scalars). Misprint found: "b_σ = 4γ_σ/3α_σ" must be 4|γ_σ|/3α_σ (b>0; only then c₀ = 1/√2, c_{1/2} = √(11/17) as printed).
**1.2 Field equations (VERIFIED, lines A1, A2, A4).** Chart: conformal time, H³ as upper half-space (Lit used cosmic time and geodesic polar coordinates). ⁽³⁾H and T^state are conserved for arbitrary a(η); off-diagonal residuals vanish; E_00 = 3a²(X − X² + C/a⁴) identically; the four diagonal components vanish on ȧ² = F(a). On shell R_kk = −4C/(a⁴√(a⁴+4C)) < 0 everywhere and R = −3(√(a⁴+4C) − a²)²/(a²√(a⁴+4C)), largest at the bounce: R = −4 (scalar), −8.64 (Dirac) in units H₀² = 1/(8πGβ_A), so G|R| = 1440π/N_β (scalar content): Planckian unless N_β ≫ 4.5·10³ (same regime as K′; C-eff out). Line C: −γ_σ equals the thermal energy at T = 1/2π on ℝ×H³ with densities of states ω², ω²+¼ (6.0 and 25.5 exactly), an independent check of MM's Dirac coefficient.
**1.3 Complete, conformal to all of ℝ×H³, achronal (VERIFIED + INFERENCE).** F → 1 as a → ∞, so η = ∫da/(a√F) ~ ln a and λ = ∫a da/√F ~ a²/2 both diverge (line B: η grows by 6.9078 = ln 10³ per factor 10³ in a; λ(10⁶) = 5·10¹¹); η is finite at the bounce and MM's (15) has range [0, ∞); with time symmetry η covers ℝ. The chart is conformal to all of ℝ×H³, and H³ ≅ ℝ³, so the spacetime is ℝ⁴ (horospherical coordinates give a global chart). The curve η ↦ (η, 0, 0, e^η) with k = (1,0,0,x³)/a² is null and solves the affine geodesic equation (A2); by isotropy every null geodesic is of this form. Achronal: its projection is a minimising H³ geodesic (Cartan–Hadamard), so two of its points at conformal-time separation Δη are at spatial distance exactly Δη; agrees with verify-famKp.md (iii).
**1.4 MM's constants (VERIFIED, line B).** d₀=1 ✓, e₀=1/6 ✓, f₀=0.245 ✓ (0.244924), r₀=4 ✓, h₀=48 ✓, k₀=1.554 ✓, a₀=3.458 (mine 3.45886); d_{1/2}=√3 ✓, r_{1/2}=1.571 ✓, h_{1/2}=4769 ✓ (4768.5), k_{1/2}=1.498 ✓, a_{1/2}=7.798 (mine 7.79984, 2·10⁻⁴ off), c_σ ✓; e_{1/2} and f_{1/2} wrong as in §0.3. No convention can absorb them: d_{1/2} = √3 fixes the scale of ã, exp η fixes the scale of η, η = 0 is the bounce in (15), and e and f would need different factors (0.577 and 0.807). The Russian original was not available on jetp.ras.ru, so a translation misprint of f_{1/2} is not excluded.
**1.5 Scheme, field content, counterterm.** δ is the total coefficient of ⁽¹⁾H in the equation. MM reach δ=0 by a finite R² counterterm, Δ = −δ_ps (−1 scalar, −6/11 Dirac); for spins 0 and ½ all schemes give the same δ_ps. Without a counterterm δ=0 needs δ_ps = 0, i.e. N_S + 6N_F = 18N_V in zeta/point-splitting (N=4 content; impossible in dimensional regularisation, where vectors enter with +12). Then C = 1, a₀ = 0, F ~ a²/2: a ∝ e^{t/√2}, finite affine length and R → −∞, no bounce. Hence **the MM counterexample exists iff δ_ps > 0 and it always needs the R² counterterm** (consistent with verify-famKp.md §0.2(b)). Line D: K′ with time-symmetric data on the slow manifold converges to MM as δ → 0⁻ (F = −7.0051 at δ = −0.001, error ∝ δ), so "δ=0 endpoint of K′" is correct. Rigidity: at δ=0 the 00 equation is first order, so the homogeneous solution is unique up to time translation (no open set of data, unlike K′).
INFERENCE for §0.2 (classical part NEC, α_A=0, units β=1). Line A4: a²S_cl,kk = −2(1−2X)(Ḣ+1/a²) for k=−1 (k=0: −2Ḣ(1−2H²), master.md:44). k=−1: a critical point of a has X<0, so Ḣ ≤ −1/a² there: a strict maximum, after which X is non-decreasing, H² ≥ 1/a² − 1/a₀², and a reaches 0 in finite time. With H>0 throughout (H<0: time reversal): if X(t₁)<½ then X ≤ ½ on the whole past, and at each earlier time either X=½, so H ≥ 1/√2, or X<½ up to t₁, so Ḣ<0 and H > H(t₁); hence H ≥ min(H(t₁), 1/√2) > 0 and ∫₋∞ a dt < ∞; if X ≥ ½ always then H ≥ 1/√2, same conclusion. k=0: Ḣ ≤ 0 for |H|<1/√2 and Ḣ ≥ 0 outside; every non-static orbit has a exponentially small at one end. So T_anom 0 β has no null-complete non-static FRW member with k=0 or −1; MC[T_anom 0 β, A_true] is not refuted by any FRW metric on ℝ⁴ and stays undecided beyond FRW.

## 2. Job 2: spot checks (each quote or statement found verbatim in the fetched text)
| # | priorart.md claim | source location | result |
|---|---|---|---|
| 1 | flat cosh, ρ+p = −2h² sech², I_ANEC = −πh² | 2510.13971 §III A eq. (11); 2605.18965 §5.2 and Table 1 | ✓ (their a = h⁻¹cosh ht; round-1's a = cosh ht gives −πh, so the two values in priorart are the same statement) |
| 2 | Theorem (4)–(5): null-complete non-static k=0 / k=−1 ⇒ I_ANEC < 0 | 2510.13971 §II | ✓ but hypotheses are: a ∈ C², a>0, **bounded curvature invariants**, null geodesically complete; "Proof sketch" |
| 3 | 2605.18965 Thm 1 | §3, eqs. (3.3)–(3.5), App. C | ✓ see below |
| 4 | "The self-consistent achronal ANEC is free of violations in the realm of semiclassical gravity" | Kontou 2405.05963 §3.4 (also §7: "No counterexamples … have been found") | ✓ verbatim |
| 5 | "no violations of 'self-consistent achronal ANEC' are known" | Urban–Olum 1002.4689 §V | ✓ verbatim |
| 6 | "no generic spacetimes which satisfy their condition except trivially" | Wall 0910.5751 §1 | ✓ verbatim |
| 7 | GO Lemma 1; "higher-order terms … enter with large coefficients" | Graham–Olum 0705.3193 §I, §III | ✓ both verbatim |
| 8 | "the stable bounce due to the anomaly-induced semiclassical corrections is impossible"; k=+1 remark | Cesar e Silva–Shapiro 2012.10554 §5 (quote), p. 14 just before §5 (k=+1 remark) | ✓ verbatim (the statement is about the linear contracting regime σ ≈ −H₂t) |
| 9 | Anderson 1983/84 abstracts; FHH range | INSPIRE 195125, 201920; Hu 2110.01104 §2.3 | ✓ verbatim. Addition: the same paragraph of Hu says "Wald [112] investigated the case α = 0" (Ann. Phys. 110, 472 (1978); flat FRW with radiation): earlier δ=0 prior art for k=0, not fetched |
| 10 | Zhang–Zhou "If it holds for the total renormalized source, no non-static Bianchi I cosmology with sections ℝ³ is null complete"; Witten "complete achronal null geodesics are highly nongeneric" | 2608.29556 §IV D, Cor. 2; 1901.03928 **§8.6** (priorart cites §8.3) | ✓ verbatim; section number of the Witten quote corrected |

**Burwig–Easson 2605.18965 Theorem 1, exact statement.** "Let a four-dimensional FRW spacetime satisfying the Einstein equations have a ∈ C²(ℝ), a(t) > 0, and k = 0 or −1, with complete spatial slices as specified in Sec. 2. Assume null completeness in both time directions. Then I := lim_{L→∞} inf_{x,y≥L} J(−y, x) ≤ −2D. If the independent-endpoint ANEC integral exists, it equals I_ANEC = −2D ∈ [−∞, 0]. It is finite precisely when D < ∞ and b tends to zero at both ends." Here D = ∫(H²/a − k/a³)dt, b = H/a, J is the truncated affine integral of T_μν ℓ^μ ℓ^ν along a radial null geodesic with dλ = a dt, 8πG = 1. "The flat/open obstruction requires neither curvature bounds nor endpoint limits for H/a." The source is whatever the Einstein tensor is (no matter model).
**Does it imply round-1's FRW kinematic lemma (frw.md §2)?** For k=0 and k=−1: yes, and it is stronger. Its identity (2.6), I = −2[H/a] − 2∫H²/a dt + 2k∫dt/a³, is the round-1 identity; round-1 assumed H/a → 0, Thm 1 does not. Not contained in it: (i) achronality: B–E treat arbitrary radial null geodesics and mention achronality only as motivation (2605.18965 §5), so "every k=0 / k=−1 null geodesic is achronal" remains round-1's (elementary) addition; (ii) the k=+1 half (achronal ⇔ L ≤ π, then Wirtinger gives F ≤ 0 with equality only for de Sitter): B–E's Thm 3 gives I_ANEC = 2(C−P) with no sign statement and they present k=+1 as ANEC-compatible, noting only that such geodesics "need not be globally achronal"; (iii) the non-FRW conformally flat liminf lemma. So priorart §0.3 "For FRW it is Burwig–Easson's theorem" is right for k=0, −1 and should read "not for k=+1".

## 3. Script and output (math_python, 2.7 s, /tmp/r2_79.py, deleted afterwards)
```python
import sympy as sp, mpmath as mp, math
mp.mp.dps=30; S=sp.simplify; N=range(4)
# A. tensor level, conformal time, units 8piG*beta_A=1, alpha_A=0 (delta=0), MTW (-+++). k=-1: H^3 upper half space; k=+1: S^3 hyperspherical.
eta,x1,x2,x3=sp.symbols('eta x1 x2 x3',real=True); s,w,C,cr=sp.symbols('s w C c_r',positive=True); a=sp.Function('a')(eta); X=[eta,x1,x2,x3]; a1,a2=a.diff(eta),a.diff(eta,2)
def tens(k,c):
    h=[1/x3**2]*3 if k<0 else [1,sp.sin(x1)**2,sp.sin(x1)**2*sp.sin(x2)**2]
    g=sp.diag(-a**2,*[a**2*q for q in h]); gi=g.inv()
    G=[[[S(sum(gi[i,l]*(g[l,j].diff(X[m])+g[l,m].diff(X[j])-g[j,m].diff(X[l])) for l in N)/2) for m in N] for j in N] for i in N]
    Rm=lambda i,j,m,l:G[i][l][j].diff(X[m])-G[i][m][j].diff(X[l])+sum(G[i][m][p]*G[p][l][j]-G[i][l][p]*G[p][m][j] for p in N)
    Ric=sp.Matrix(4,4,lambda j,l:S(sum(Rm(i,j,i,l) for i in N))); R=S((gi*Ric).trace()); RU=gi*Ric; R2=S((RU*RU).trace())
    H3=sp.Matrix(4,4,lambda i,j:S(sum(Ric[i,p]*RU[p,j] for p in N)-sp.Rational(2,3)*R*Ric[i,j]-R2*g[i,j]/2+R**2*g[i,j]/4))
    u=sp.Matrix([-a,0,0,0]); Ts=(3*c/a**4)*(sp.Rational(4,3)*u*u.T+g/3)          # state/radiation: (8piG/3)rho=c/a^4, p=rho/3
    div=lambda T:[S(sum(gi[q,p]*(T[p,b].diff(X[q])-sum(G[d][q][p]*T[d,b]+G[d][q][b]*T[p,d] for d in N)) for p in N for q in N)) for b in N]
    return g,G,Ric,R,H3,Ts,(Ric-R*g/2)+H3-Ts,div                               # E := G_ab - 8piG(T^Q+T^s), 8piG T^Q = -(3)H
g,G,Ric,R,H3,Ts,E,div=tens(-1,-C); Xr=a1**2/a**4-1/a**2
print('A1 k=-1: div (3)H =',div(H3),' div T^s =',div(Ts),' offdiag E=0:',all(S(E[i,j])==0 for i in N for j in N if i!=j),' E_00/(3a^2)-(X-X^2+C/a^4) =',S(E[0,0]/(3*a**2)-(Xr-Xr**2+C/a**4)))
F=1+s**2/2-w/2                                                                # (a'/a)^2 = adot^2 = F(a), w=sqrt(a^4+4C), minus branch
on=lambda e,Fx,dw,cs:S(sp.together(sp.expand(e.subs(a2,s*Fx+s**2*(Fx.diff(s)+Fx.diff(w)*dw)/2).subs(a1,s*sp.sqrt(Fx)).subs(a,s).subs(cs))))
o=lambda e:on(e,F,2*s**3/w,{C:(w**2-s**4)/4}); k=sp.Matrix([1,0,0,x3])/a**2    # null geodesic x3=e^eta (vertical line of H^3), affine
print('A2 k=-1 on shell: diag E =',[o(E[i,i]) for i in N],' g(k,k)=',S((k.T*g*k)[0]),' geodesic eq:',[S(sum(k[b]*k[i].diff(X[b]) for b in N)+sum(G[i][b][d]*k[b]*k[d] for b in N for d in N)) for i in N],' R_kk =',o((k.T*Ric*k)[0]),' R =',o(R))
Hd=a2/a**3-2*a1**2/a**4                                                        # dH/dt in cosmic time, H=a'/a^2
print('A4 k=-1, any a: a^2 k^a k^b (Ein+(3)H)_ab + 2(1-2X)(Hdot+1/a^2) =',S(a**2*(k.T*(Ric+H3)*k)[0]+2*(1-2*Xr)*(Hd+1/a**2)),'  [classical part NEC <=> (1-2X)(Hdot+1/a^2) <= 0; MM: a^2 T^s_kk =',S(a**2*(k.T*Ts*k)[0]),']')
g,G,Ric,R,H3,Ts,E,div=tens(1,cr); Xr=a1**2/a**4+1/a**2; Fp=s**2*(1+w)/2-1       # k=+1, + branch, w=sqrt(1-4c_r/a^4)
print('A3 k=+1: offdiag E=0:',all(S(E[i,j])==0 for i in N for j in N if i!=j),' E_00/(3a^2)-(X-X^2-c_r/a^4) =',S(E[0,0]/(3*a**2)-(Xr-Xr**2-cr/a**4)),' diag E on shell:',[on(E[i,i],Fp,2*(1-w**2)/(s*w),{cr:(1-w**2)*s**4/4}) for i in N])
# B. the k=-1 solution: numbers in round-1 units and in MM's variables (atilde=sqrt(alpha)*a, b=4|gamma|/3alpha=4C, c_s=2/sqrt(b))
for nm,al,ga in (('scalar',mp.mpf(1),mp.mpf(-6)),('Dirac',mp.mpf(11)/2,mp.mpf(-51)/2)):
    Cn=-ga/(3*al); a0=mp.sqrt(Cn-1); W=lambda A:mp.sqrt(A**4+4*Cn); Fn=lambda A:1+A*A/2-W(A)/2; D=lambda A:1+A*A/2+W(A)/2; q=lambda u:mp.sqrt((2*a0+u*u)/D(a0+u*u))  # sqrt(F(a0+u^2))=u q(u)
    I1=2*mp.quad(lambda u:-4*Cn/((a0+u*u)**3*W(a0+u*u))*2/q(u),[0,.5,2,10,mp.inf])                    # int R_kk dlambda, dlambda=a dt=a da/sqrt(F)
    I2=-4*mp.quad(lambda u:(Fn(a0+u*u)+1)/(a0+u*u)**3*2/q(u),[0,.5,2,10,mp.inf])                       # -2 int (H^2+1/a^2) dt/a
    I3=-8*Cn*mp.quad(lambda t:(1-t*t)/(Cn-(1-t*t)**2)**2,[0,1])                                       # closed-form reduction, a^2=2 sqrt(C) sinh(th), y=sqrt(C)e^-th=1-t^2
    et=lambda A:mp.quad(lambda u:2/((a0+u*u)*q(u)),[0,.5,2,10,100,mp.sqrt(A-a0)]); lam=lambda A:mp.quad(lambda u:2*(a0+u*u)/q(u),[0,.5,2,10,mp.sqrt(A-a0)])
    b=4*Cn; cs=2/mp.sqrt(b); d=mp.sqrt(al)*a0
    def e15(At):                                                                                      # MM eq.(15) as printed (with b>0)
        xx=At**2/(al*mp.sqrt(b)); um=1/(mp.sqrt(xx*xx+1)+xx); return mp.sqrt(2)/b**.25*(mp.atanh(mp.sqrt((cs-um)/cs))/mp.sqrt(cs)-mp.atanh(mp.sqrt((cs-um)/(cs+1)))/mp.sqrt(cs+1)-mp.atan(mp.sqrt((1-cs)/(cs-um)))/mp.sqrt(1-cs)+mp.pi/(2*mp.sqrt(1-cs)))
    Gp=lambda A:(2+A*A/al+mp.sqrt(A**4/al**2+b))/2; kk=mp.sqrt(Gp(0)); As=mp.mpf(10)**-9; asg=As*mp.exp(kk*mp.quad(lambda A:1/(A*mp.sqrt(Gp(A))),[As,1e-6,1e-3,1,10,1000,mp.inf]))   # + branch (14),(16)
    Ab=mp.mpf(10)**9; n=lambda v,p=8:mp.nstr(v,p)
    print('B %s C=%s a0^2=delta_ps=%s | ANEC: %s  %s  %s | eta(a=1e3,1e6,1e9)=%s %s %s  lambda(1e3,1e6)=%s %s | R(bounce)=%s'%(nm,n(Cn),n(a0**2),n(I1,13),n(I2,13),n(I3,13),n(et(mp.mpf(1000)),6),n(et(mp.mpf(10)**6),6),n(et(Ab),6),n(lam(mp.mpf(1000)),6),n(lam(mp.mpf(10)**6),6),n(6-3*a0**2/W(a0)-3*W(a0)/a0**2)))
    print('  MM constants: d=%s e=%s e/d=%s [from (15): (at-d)/eta^2 at at=d(1+1e-8): %s] f: quadrature %s, (15) %s, f/d %s, f*c_s %s | eta15-quad at 1.5d: %s | r=%s h=%s k=%s a_sigma=%s c_s=%s'%(n(d),n(al**.5*a0**2*mp.diff(Fn,a0)/4),n(a0*mp.diff(Fn,a0)/4),n(d*1e-8/e15(d*(1+mp.mpf(10)**-8))**2),n(al**.5*Ab/mp.exp(et(Ab))),n(Ab/mp.exp(e15(Ab))),n(Ab/mp.exp(et(Ab))/a0),n(cs*Ab/mp.exp(e15(Ab))),n(e15(1.5*d)-et(1.5*a0),3),n(-(6-3*a0**2/W(a0)-3*W(a0)/a0**2)/al),n(12*Cn**2*al**3),n(kk),n(asg),n(cs)))
th=lambda dof,f:dof*mp.quad(f,[0,mp.inf])/(2*mp.pi**2)*1440*mp.pi**2
print('C thermal energy a^4 rho at T=1/2pi on R x H^3 in units 1/1440pi^2: complex scalar %s, Dirac %s  (MM -gamma_0=6, -gamma_1/2=51/2)'%(mp.nstr(th(2,lambda v:v**3/(mp.e**(2*mp.pi*v)-1)),10),mp.nstr(th(4,lambda v:v*(v*v+.25)/(mp.e**(2*mp.pi*v)+1)),10)))
# D. K' (delta<0, c=-(1+dps)) with time-symmetric data on the slow manifold, RK4 on the trace equation: F(delta) -> F(0)?
def run(dl,dps,h,amax=100.0):
    lo,hi=1e-6,3.0; gg=lambda z:z*z-dps+dl-dl*z**4/(2+z*z)**2
    for _ in range(200):
        m=(lo+hi)/2; lo,hi=(lo,m) if gg(lo)*gg(m)<=0 else (m,hi)
    a0=(lo+hi)/2; y=[a0,0.0,6*(1/(2+a0*a0)-1/a0**2),0.0,0.0]
    def f(y):
        A,v,Rr,P,_=y; ad=A*Rr/6-(v*v-1)/A; H=v/A; return [v,ad,P,-3*H*P+(Rr-12*ad*(v*v-1)/A**3)/dl,-2*(ad/A-H*H+1/A**2)/A]
    while y[0]<amax:
        k1=f(y);k2=f([y[i]+h/2*k1[i] for i in range(5)]);k3=f([y[i]+h/2*k2[i] for i in range(5)]);k4=f([y[i]+h*k3[i] for i in range(5)]);y=[y[i]+h/6*(k1[i]+2*k2[i]+2*k3[i]+k4[i]) for i in range(5)]
    return 2*y[4]
print('D K\' limit:',{nm:[(dl,round(run(dl,dps,0.02*math.sqrt(-dl)),5)) for dl in (-0.1,-0.01,-0.001)] for nm,dps in (('scalar',1.0),('Dirac',6/11))})
# E. side finding: delta=0, k=+1, conformal vacuum + classical radiation 0<c_r<1: bounce a0^2=1+c_r, de Sitter ends; L=int dt/a, F=2 int (1/a^3-H^2/a) dt
for cv in ('0.01','0.1','0.6'):
    cc=mp.mpf(cv); a0=mp.sqrt(1+cc); H2=lambda A:(1+mp.sqrt(1-4*cc/A**4))/2-1/A**2; hq=lambda u:mp.sqrt(H2(a0+u*u))/u if u>1e-9 else mp.sqrt(mp.diff(H2,a0))
    Q=lambda fn:mp.quad(lambda u:fn(a0+u*u)*2/((a0+u*u)**2*hq(u)),[0,.3,1,3,10,mp.inf])               # int fn(a) dt/a over half the bounce, dt=da/(aH)
    print('E c_r=%s: a0=%s L-pi=%s F=%s'%(cv,mp.nstr(a0,7),mp.nstr(2*Q(lambda A:1)-mp.pi,9),mp.nstr(4*Q(lambda A:1/A**2-H2(A)),9)))
```
```
A1 k=-1: div (3)H = [0, 0, 0, 0]  div T^s = [0, 0, 0, 0]  offdiag E=0: True  E_00/(3a^2)-(X-X^2+C/a^4) = 0
A2 k=-1 on shell: diag E = [0, 0, 0, 0]  g(k,k)= 0  geodesic eq: [0, 0, 0, 0]  R_kk = 1/w - w/s**4  R = -3*s**2/w + 6 - 3*w/s**2
A4 k=-1, any a: a^2 k^a k^b (Ein+(3)H)_ab + 2(1-2X)(Hdot+1/a^2) = 0   [classical part NEC <=> (1-2X)(Hdot+1/a^2) <= 0; MM: a^2 T^s_kk = -4*C/a(eta)**4 ]
A3 k=+1: offdiag E=0: True  E_00/(3a^2)-(X-X^2-c_r/a^4) = 0  diag E on shell: [0, 0, 0, 0]
B scalar C=2.0 a0^2=delta_ps=1.0 | ANEC: -7.011137138962  -7.011137138962  -7.011137138962 | eta(a=1e3,1e6,1e9)=8.31456 15.2223 22.1301  lambda(1e3,1e6)=500008.0 5.0e+11 | R(bounce)=-4.0
  MM constants: d=1.0 e=0.16666667 e/d=0.16666667 [from (15): (at-d)/eta^2 at at=d(1+1e-8): 0.16666667] f: quadrature 0.24492411, (15) 0.24492411, f/d 0.24492411, f*c_s 0.1731875 | eta15-quad at 1.5d: -5.92e-31 | r=4.0 h=48.0 k=1.553774 a_sigma=3.4588638 c_s=0.70710678
B Dirac C=1.5454545 a0^2=delta_ps=0.54545455 | ANEC: -14.90403865455  -14.90403865455  -14.90403865455 | eta(a=1e3,1e6,1e9)=9.10114 16.0089 22.9166  lambda(1e3,1e6)=500006.0 5.0e+11 | R(bounce)=-8.6428571
  MM constants: d=1.7320508 e=0.18557687 e/d=0.10714286 [from (15): (at-d)/eta^2 at at=d(1+1e-8): 0.18557687] f: quadrature 0.26158229, (15) 0.26158229, f/d 0.15102461, f*c_s 0.21041671 | eta15-quad at 1.5d: -9.86e-31 | r=1.5714286 h=4768.5 k=1.4977193 a_sigma=7.7998411 c_s=0.80439967
C thermal energy a^4 rho at T=1/2pi on R x H^3 in units 1/1440pi^2: complex scalar 6.0, Dirac 25.5  (MM -gamma_0=6, -gamma_1/2=51/2)
D K' limit: {'scalar': [(-0.1, -6.45554), (-0.01, -6.95124), (-0.001, -7.0051)], 'Dirac': [(-0.1, -12.49073), (-0.01, -14.62046), (-0.001, -14.87518)]}
E c_r=0.01: a0=1.004988 L-pi=-0.0233915442 F=-0.0464450732
E c_r=0.1: a0=1.048809 L-pi=-0.219743017 F=-0.410133574
E c_r=0.6: a0=1.264911 L-pi=-0.997145177 F=-1.42873581
```
Reading: A1/A2 field equations and geodesic; A4 the NEC identity of §1.5; A3/E the k=+1 solution of §0.5; B first three numbers are ∫R_kk dλ by direct quadrature in a, by −2∫(H²+1/a²)dt/a, and by the reduction −8C∫₀¹(1−s²)ds/(C−(1−s²)²)²; "eta15-quad" is MM's eq. (15) minus my quadrature.

δ=0 claim: CONFIRMED for the model with the ℝ×H³ ground-state term (MM 1980; ANEC = −7.01114 scalar, −14.90404 Dirac; needs δ_ps > 0 and a finite R² counterterm); NOT a member of Master's T_anom 0 β (state term violates NEC); Dirac e_{1/2}, f_{1/2} are errors in MM's printed constants; prior-art attributions 10/10 confirmed with three minor corrections; new k=+1, δ=0 radiation bounce found, awaiting independent verification.
