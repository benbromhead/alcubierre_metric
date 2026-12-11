# verify-exact.md — task #23: independent re-check of Referee's exact cosh bounce (S1 counterexample)
## Verdict
**All five items PASS; the claim is correct exactly as stated.** For β_A = 2α_A > 0, spatially flat FRW with a(t) = cosh(ht), h := 1/√(16πGα_A), plus radiation 8πGρ_r = 3/(4·8πGα_A a⁴), solves G_ab = 8πG(⟨T_ab⟩_anomaly + T_ab^rad) with all 16 components identically zero; every null geodesic is complete and achronal; ∫R_kk dλ = −πh = −π/√(16πGα_A) < 0.
Qualifications that the claim does not hide but a reader must carry: (1) α_A > 0 is the sign in which flat space has a growing mode (item v); (2) the solution is non-perturbative in ħ (h² ∝ 1/(ħGN)) and sub-Planckian only for N_eff > 1.36·10⁴ (item v); (3) the Hadamard property of the thermal conformal state was not part of this check (INFERENCE in frw.md §4).
Method: my own sympy/mpmath script (below; Cartesian chart, generic tensor routines; not Referee's, not the frw.md script). Tags: THEOREM = fetched source; VERIFIED = this script.
## Items
- **(i) PASS — field equations.** Stress tensor taken from the fetched source arXiv:2110.01104 eq. (6) (Anderson's α, β), and cross-checked against the independent transcription in Urban–Olum arXiv:0910.5925 eqs. (28)–(32): identical with β_A = −2β_UO, α_A = γ_UO (one conformal scalar: both 1/2880π²). Map to frw.md: α_A = d, β_A = 2a_an, δ = α_A/β_A = 1/2, c_r = 1/2. VERIFIED: residual G_ab − 8πG(T^q_ab + T^rad_ab) = 0 for all 16 components; ∇^aT^q_ab = 0 and ∇^aT^rad_ab = 0 for arbitrary a(t); trace T^q = α□R + β(R_abR^ab − R²/3). Moreover the ansatz a = cosh(ht) with free (h, β, ρ₀) has the unique solution β = 2α, h = 1/√(16πGα), ρ₀ = 3/(256π²G²α): the stated parameter relations are forced, not chosen.
- **(ii) PASS — radiation and field content.** VERIFIED: 8πGρ_r a⁴ = 3/(32πGα_A) > 0 for α_A > 0; p = ρ/3, traceless, separately conserved, ρ + p = 4ρ/3 > 0 (NEC and all pointwise conditions hold for the classical part). THEOREM (2110.01104 eq. (7); HHR hep-th/0010232 eqs. (2.6),(2.8)): β_A/α_A = (N_S+11N_F+62N_V)/(N_S+6N_F+cN_V), c = +12 in dimensional regularisation, −18 in zeta/point-splitting. VERIFIED: β_A = 2α_A ⇔ N_S + N_F = 38N_V (dim. reg.) or 98N_V (zeta); e.g. one Maxwell field with 38 (resp. 98) Dirac fields, all minimally coupled. Pure scalars give β/α = 1 and pure Dirac 11/6, so no single species does it. For any other content the ratio is reachable with the finite R² counterterm, which shifts α_A freely (HHR: "d can be adjusted to any desired value"). Caveat: the integers assume HHR's Dirac counting for N_F; a two-component convention changes the integers, not the conclusion.
- **(iii) PASS — complete and achronal.** VERIFIED: affine parameter λ = sinh(ht)/h maps t∈ℝ onto ℝ; conformal time η = (2/h)·arctan tanh(ht/2) ∈ (−π/2h, +π/2h), and a = 1/cos(hη), so g = sec²(hη)(−dη² + dx²) on the slab |η| < π/(2h) of Minkowski (total span π√(16πGα_A)). Achronality (INFERENCE, standard): a timelike curve in the slab is a timelike curve of Minkowski, where two points of a null straight line are never timelike related. Since a ≥ 1 for all t∈ℝ, the chart is the whole geodesically complete spacetime; nothing lies beyond the slab.
- **(iv) PASS — ANEC integral.** VERIFIED: k^a = (1/a, 1/a², 0, 0) is null and affinely geodesic; R_kk = −2h²/cosh⁴(ht); with dλ = a dt the antiderivative is F(t) = −h[tanh(ht)/cosh(ht) + arctan sinh(ht)], so ∫R_kk dλ = F(∞) − F(−∞) = −πh. Quadrature (mpmath) for two (G, α_A) pairs agrees to 15 digits, also in the form −2∫(H²/a)dt of the kinematic lemma. Consistent with Referee's −√2π/(2√α) at 8πG = 1 and with frw.md family A′ at δ = 1/2 (F = −πH_0, I_V = π/(2√2) = 1.110721).
- **(v) PASS — size and sign.** VERIFIED: R = 6h²(1 + tanh²ht) ∈ [6h², 12h²), Kretschmann = 12h⁴(1 + tanh⁴ht) < 24h⁴. With β_A = N_eff/2880π², N_eff := N_S+11N_F+62N_V: sup G·R = 12Gh² = 4320π/N_eff ≈ 13572/N_eff. Hence G·R < 1 everywhere iff N_eff > 13572 (at the bounce alone: N_eff > 6786); G·R ≤ 10⁻² needs N_eff ≥ 1.36·10⁶; the smallest (1 Maxwell + 38 Dirac) block has N_eff = 480, so 29 copies. Sign: the vacuum 00 equation linearised about flat space with H = εe^{st} gives s² = 1/(8πGα_A), a real growing mode iff α_A > 0; THEOREM (HHR §4.1, their d ≡ α_A): "If α>0 then it describes a tachyon". Confirmed: this is the flat-space-unstable sign.
## Script and output (math_python, run exactly as printed; deleted from /tmp afterwards)
```python
import sympy as sp, mpmath as mp
t,x,y,z,eps,s=sp.symbols('t x y z epsilon s');al,be,G,h,r0=sp.symbols('alpha beta G h rho0',positive=True);a=sp.Function('a')(t)
X=[t,x,y,z];n=range(4);g=sp.diag(-1,a**2,a**2,a**2);gi=g.inv();S=sp.simplify   # Cartesian flat FRW, signature -+++, MTW curvature signs
Gam=[[[sum(gi[i,l]*(sp.diff(g[l,j],X[m])+sp.diff(g[l,m],X[j])-sp.diff(g[j,m],X[l])) for l in n)/2 for m in n] for j in n] for i in n]
Rie=lambda i,j,m,q:sp.diff(Gam[i][j][q],X[m])-sp.diff(Gam[i][j][m],X[q])+sum(Gam[i][m][l]*Gam[l][j][q]-Gam[i][q][l]*Gam[l][j][m] for l in n)
Ric=sp.Matrix(4,4,lambda j,q:S(sum(Rie(i,j,i,q) for i in n)));R=S((gi*Ric).trace());R2=S((gi*Ric*gi*Ric).trace());Ein=Ric-R*g/2
DD=sp.Matrix(4,4,lambda i,j:sp.diff(R,X[i],X[j])-sum(Gam[l][i][j]*sp.diff(R,X[l]) for l in n));box=S((gi*DD).trace())
Tq=al/3*(g*box-DD+R*Ric-g*R**2/4)+be*(sp.Rational(2,3)*R*Ric-Ric*gi*Ric+g*R2/2-g*R**2/4)       # arXiv:2110.01104 eq.(6) (Anderson's alpha, beta)
Hb=-Ric*gi*Ric+sp.Rational(2,3)*R*Ric+(R2/2-R**2/4)*g;Ib=2*DD-2*R*Ric+(R**2/2-2*box)*g           # Urban-Olum 0910.5925 eqs.(31),(32)
print('(i) Hu eq.(6) == -2*beta_UO*Hbar-(gamma/6)*Ibar with beta_A=-2beta_UO, alpha_A=gamma:',S(Tq-(be*Hb-al/6*Ib)).is_zero_matrix)
print('(i) trace Tq-[alpha boxR+beta(Ric^2-R^2/3)]:',S((gi*Tq).trace()-al*box-be*(R2-R**2/3)))
ul=sp.Matrix([-1,0,0,0]);Tr=r0/a**4*(sp.Rational(4,3)*ul*ul.T+g/3)                                # radiation, rho=rho0/a^4, p=rho/3
div=lambda T:[S(sum(sp.diff((gi*T)[i,b],X[i]) for i in n)+sum(Gam[i][i][l]*(gi*T)[l,b]-Gam[l][i][b]*(gi*T)[i,l] for i in n for l in n)) for b in n]
print('(i) div Tq, div Trad (any a(t)):',div(Tq),div(Tr),'| trace Trad:',S((gi*Tr).trace()))
sol={be:2*al,r0:3/(4*(8*sp.pi*G)**2*al)};asol=sp.cosh(t/sp.sqrt(16*sp.pi*G*al))
Res=(Ein-8*sp.pi*G*(Tq+Tr)).subs(sol).subs(a,asol).doit()
print('(i) SEE residual G_ab-8piG(Tq+Trad)_ab, all 16 components:',[S(e.rewrite(sp.exp)) for e in Res])
E00=sp.cancel(S(((Ein-8*sp.pi*G*(Tq+Tr))[0,0]).subs(a,sp.cosh(h*t)).doit().rewrite(sp.exp)).subs(sp.exp(h*t),sp.Symbol('w'))*sp.Symbol('w')**4*(sp.Symbol('w')**2+1)**4)  # generic ansatz
print('(i) ansatz a=cosh(ht), free (h,beta,rho0): solutions',sp.solve(sp.Poly(sp.numer(sp.together(E00)),sp.Symbol('w')).coeffs(),[h,be,r0],dict=True))
print('(ii) 8piG rho_r a^4 =',S(8*sp.pi*G*r0.subs(sol)),'>0; rho+p=4rho/3>0; beta=2alpha <=> N_S+N_F =',[sp.solve(sp.Eq(sp.Symbol('m')+11*sp.Symbol('f')+62,2*(sp.Symbol('m')+6*sp.Symbol('f')+c)),sp.Symbol('m'))[0]+sp.Symbol('f') for c in (12,-18)],'N_V (dim.reg., zeta)')
A=sp.cosh(h*t);lam=sp.sinh(h*t)/h;eta=2*sp.atan(sp.tanh(h*t/2))/h
print('(iii) d lam/dt-a:',S(sp.diff(lam,t)-A),'lam(+-oo):',sp.limit(lam,t,sp.oo),sp.limit(lam,t,-sp.oo),'| d eta/dt-1/a:',S((sp.diff(eta,t)-1/A).rewrite(sp.exp)),'eta(+-oo):',sp.limit(eta,t,sp.oo),sp.limit(eta,t,-sp.oo),'| cos(2atan u)-(1-u^2)/(1+u^2):',S(sp.expand_trig(sp.cos(2*sp.atan(s)))-(1-s**2)/(1+s**2)),'=> a-1/cos(h eta):',S((A-(1+sp.tanh(h*t/2)**2)/(1-sp.tanh(h*t/2)**2)).rewrite(sp.exp)))
k=[1/a,1/a**2,0,0];print('(iv) k.k:',S(sum(g[i,i]*k[i]**2 for i in n)),'k.grad k:',[S(sum(k[b]*sp.diff(k[i],X[b]) for b in n)+sum(Gam[i][b][c]*k[b]*k[c] for b in n for c in n)) for i in n])
Rkk=S(sum(Ric[i,j]*k[i]*k[j] for i in n for j in n).subs(a,A).doit());F=-h*(sp.tanh(h*t)/sp.cosh(h*t)+sp.atan(sp.sinh(h*t)))
print('(iv) R_kk:',S(Rkk.rewrite(sp.exp)-(-2*h**2/sp.cosh(h*t)**4).rewrite(sp.exp)),'(residual vs -2h^2/cosh^4) | dF/dt-R_kk*a:',S((sp.diff(F,t)-Rkk*A).rewrite(sp.exp)),'| F(oo)-F(-oo) =',sp.limit(F,t,sp.oo)-sp.limit(F,t,-sp.oo))
for Gv,av in ((1,1/(16*mp.pi)),(0.37,2.9)):
    hv=1/mp.sqrt(16*mp.pi*Gv*av);q1=mp.quad(lambda u:-2*hv**2/mp.cosh(hv*u)**3,[-mp.inf,0,mp.inf]);q2=mp.quad(lambda u:-2*(hv*mp.tanh(hv*u))**2/mp.cosh(hv*u),[-mp.inf,0,mp.inf])
    print('(iv) quadrature G=%s alpha=%s: int R_kk dl=%s  -2int H^2/a dt=%s  -pi/sqrt(16piG alpha)=%s'%(Gv,mp.nstr(av,6),mp.nstr(q1,15),mp.nstr(q2,15),mp.nstr(-mp.pi*hv,15)))
Rs=S(R.subs(a,A).doit());Kr=S(sum(g[i,i]*gi[j,j]*gi[m,m]*gi[q,q]*Rie(i,j,m,q)**2 for i in n for j in n for m in n for q in n).subs(a,A).doit())
print('(v) R-6h^2(1+tanh^2):',S((Rs-6*h**2*(1+sp.tanh(h*t)**2)).rewrite(sp.exp)),'| Kretschmann-12h^4(1+tanh^4):',S((Kr-12*h**4*(1+sp.tanh(h*t)**4)).rewrite(sp.exp)),'| sup G*R = 12 G h^2 =',S(12*G/(16*sp.pi*G*al)).subs(al,sp.Symbol('N_eff')/(2*2880*sp.pi**2)),'= %.1f/N_eff'%(4320*mp.pi))
Hs=eps*sp.exp(s*t);vac=(Ein-8*sp.pi*G*Tq)[0,0].subs(a,sp.exp(Hs/s)).doit()      # a=exp(int H dt), H=eps e^{st}
lin=sp.factor(sp.limit(S(vac/Hs**2),eps,0));print('(v) vacuum 00 eq./H^2 at O(eps^0) for H=eps e^{st}:',lin,'=> s =',sp.solve(lin,s))
```
```
(i) Hu eq.(6) == -2*beta_UO*Hbar-(gamma/6)*Ibar with beta_A=-2beta_UO, alpha_A=gamma: True
(i) trace Tq-[alpha boxR+beta(Ric^2-R^2/3)]: 0
(i) div Tq, div Trad (any a(t)): [0, 0, 0, 0] [0, 0, 0, 0] | trace Trad: 0
(i) SEE residual G_ab-8piG(Tq+Trad)_ab, all 16 components: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
(i) ansatz a=cosh(ht), free (h,beta,rho0): solutions [{beta: 2*alpha, h: 1/(4*sqrt(pi)*sqrt(G)*sqrt(alpha)), rho0: 3/(256*pi**2*G**2*alpha)}]
(ii) 8piG rho_r a^4 = 3/(32*pi*G*alpha) >0; rho+p=4rho/3>0; beta=2alpha <=> N_S+N_F = [38, 98] N_V (dim.reg., zeta)
(iii) d lam/dt-a: 0 lam(+-oo): oo -oo | d eta/dt-1/a: 0 eta(+-oo): pi/(2*h) -pi/(2*h) | cos(2atan u)-(1-u^2)/(1+u^2): 0 => a-1/cos(h eta): 0
(iv) k.k: 0 k.grad k: [0, 0, 0, 0]
(iv) R_kk: 0 (residual vs -2h^2/cosh^4) | dF/dt-R_kk*a: 0 | F(oo)-F(-oo) = -pi*h
(iv) quadrature G=1 alpha=0.0198944: int R_kk dl=-3.14159265358979  -2int H^2/a dt=-3.14159265358979  -pi/sqrt(16piG alpha)=-3.14159265358979
(iv) quadrature G=0.37 alpha=2.9: int R_kk dl=-0.427774688812893  -2int H^2/a dt=-0.427774688812893  -pi/sqrt(16piG alpha)=-0.427774688812893
(v) R-6h^2(1+tanh^2): 0 | Kretschmann-12h^4(1+tanh^4): 0 | sup G*R = 12 G h^2 = 4320*pi/N_eff = 13571.7/N_eff
(v) vacuum 00 eq./H^2 at O(eps^0) for H=eps e^{st}: -3*(8*pi*G*alpha*s**2 - 1) => s = [-sqrt(2)/(4*sqrt(pi)*sqrt(G)*sqrt(alpha)), sqrt(2)/(4*sqrt(pi)*sqrt(G)*sqrt(alpha))]
```
