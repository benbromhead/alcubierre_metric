# frw.md — task #4: anomaly-driven self-consistent FRW (k=0, k=+1; N free conformal fields, conformal vacuum)
## 0. Verdict
1. **S1 fails in this sector: explicit counterexamples.** (A) k=0, δ>0, vacuum: the Minkowski→de Sitter heteroclinic; (A′) k=0, δ>0, vacuum + thermal radiation: time-symmetric bounce dS→dS (the candidate of violations.md row 21, reproduced to 6 digits); (B) k=+1, −1/4<δ<0 (flat space stable, "Starobinsky sign"), vacuum: a second time-symmetric bounce dS→dS with conformal height L<π. Each is null-complete, achronal, has curvature bounded by ≈12 H_0², and ∫⟨T_kk⟩dλ<0 (§4). Minimally coupled free fields suffice, with no counterterm: Dirac fields give δ=6/11 (A), one Dirac field per Maxwell field gives δ=−12/73 in zeta/point-splitting (B).
2. **The sign is controlled by the renormalisation-ambiguous coefficient** δ := d/(2a_an) (d = coefficient of □R in the trace, shifted at will by a finite R² counterterm): counterexamples for δ>0 (A, A′) and for −1/4<δ<0 (B); none found for −1≤δ≤−1/4 (for δ<−1 the Referee's verify-frw.md reports an open-universe family K, k=−1, outside this file's k=0, +1 scope; its independent re-check is task #26); for δ=0 only Minkowski/dS exist (ANEC integral = 0). There is no scheme-independent verdict for S1.
3. **Mechanism is kinematic** (§2): in FRW "complete + achronal" already forces ∫R_kk dλ ≤ 0, so S1 in this sector is purely an existence question for the ODE; transverse smearing cannot help (homogeneity: A[γ] is the same on every null geodesic), so an S3 without a perturbative restriction fails too.
4. **S2 survives only through its perturbative clause.** All three solutions are sub-Planckian for N_eff ≫ 1.4·10⁴ and are admitted by the large-N argument of Hawking–Hertog–Reall; all three are non-perturbative in ħ (curvature ∝ 1/(ħGN)) and are removed by reduction of order (Simon; Parker–Simon; Flanagan–Wald), after which this sector contains only Minkowski/dS with T_kk ≡ 0.
Tags: THEOREM = statement in a source fetched this session; VERIFIED = math_python run this session (§7); INFERENCE; OPEN.
## 1. Stress tensor and ODE (all identities VERIFIED by the sympy script in §7)
- Conformally flat background, conformal vacuum: ⟨T_ab⟩ = −2a_an ⁽³⁾H_ab + (d/6)A_ab, ⁽³⁾H_ab = R_a^cR_cb − (2/3)RR_ab − ½R_cdR^cd g_ab + ¼R²g_ab, A_ab = 2RR_ab − ½R²g_ab − 2∇_a∇_bR + 2g_ab□R; trace = −a_an·Euler + d□R, ∇^aT_ab = 0. THEOREM: trace anomaly g^{ij}⟨T_ij⟩ = cF − aG + d∇²R with a = (N_S+11N_F+62N_V)/(360(4π)²), d = (N_S+6N_F−18N_V)/(180(4π)²) (zeta/point-splitting; +12N_V in dim. reg.), "d can be adjusted to any desired value" by a finite R² counterterm (HHR hep-th/0010232 eqs. (2.3)–(2.9)). The tensor equals eq. (6) of arXiv:2110.01104 (Anderson's form) with α_A = d, β_A = 2a_an.
- Units 16πG a_an = 1: Starobinsky rate H_0 = 1, i.e. G H_0² = 360π/N_eff, N_eff := N_S+11N_F+62N_V. δ = (N_S+6N_F−18N_V)/N_eff: scalars 1, Dirac 6/11, Maxwell −9/31 (zeta) or +6/31 (dim. reg.), N=4 SYM 0, three scalars per Maxwell field −3/13; HHR's α = δ/2. Scalaron mass M² = −H_0²/δ.
- 00 equation, X := H² + k/a²: **X − X² − δY = c_r/a⁴**, Y = (HṘ + XR − R²/12)/3 = 2ȧa⃛/a² − ä²/a² + 2ȧ²ä/a³ − 3ȧ⁴/a⁴ − 2kȧ²/a⁴ + k²/a⁴ (c_r ≥ 0 radiation; ρ = 6a_an X² + 3dY). k=0: H²(1−H²) − δ(2HḦ + 6H²Ḣ − Ḣ²) = c_r/a⁴. For k=1 this is HHR eq. (2.21) continued to Lorentzian time with δ = 2α. Trace equation (regular at H=0, used for evolution): δ(R̈ + 3HṘ) = R − 12ä(ȧ²+k)/a³; d(a⁴E₀₀)/dt = −(1/3)a³ȧ·(trace eq.), so the 00 equation is a propagated constraint.
- Null geodesic k^a = (1/a, ê/a²): affine dλ = a dt, R_kk = −2(Ḣ − k/a²)/a², ⟨T_kk⟩ = R_kk/8πG (Λ drops out), A[γ] = (1/8πG)∫R_kk dλ. The coordinator's sketch is confirmed. kk-equation: R_kk(1 − 2X − δR/3) = −(δ/3)d²R/dλ²; about de Sitter the first-order ANEC integral is a boundary term (= 0), violations are second order.
- Stability (homogeneous, conformally flat scalar mode only; "flat space stable" below always means this mode — the spin-2/non-local sector of the linearised equations is outside this ODE, see ProofMap's board post #24 quoting Flanagan–Wald §IV): δ>0 ⇔ Minkowski tachyonic (H ∝ e^{±t/√δ}), dS a sink; δ<0 ⇔ Minkowski stable, dS a saddle (rates [−3 ± √(9−4/δ)]/2). THEOREM (HHR §4.1, §8): "If α>0 then it describes a tachyon"; "In order for the de Sitter phase to be unstable, it is necessary for the coefficient d … to be negative". k=0 vacuum reduces to H = y²: ÿ + 3y²ẏ = y(1−y⁴)/(4δ), a damped particle with E = ẏ²/2 − (y²/2 − y⁶/6)/(4δ), Ė = −3y²ẏ²; H cannot change sign (H ~ ctⁿ at a zero forces n=2).
## 2. Kinematic lemma (VERIFIED identity + elementary inequality; found independently in violations.md §2 — agree)
- With b = 1/a and conformal time η: ∫R_kk dλ = 2[b b′] + 2∫(k b² − b′²)dη, b b′ = −H/a.
- k=0: every null geodesic is achronal (the chart is a slab of Minkowski); if it is complete and H/a→0 at both ends then ∫R_kk dλ = −2∫(H²/a)dt < 0 unless H ≡ 0.
- k=+1: γ is achronal ⇔ conformal height L := ∫dt/a ≤ π (rays refocus at the antipode of S³ after Δη = π; elementary, INFERENCE). THEOREM (Gao–Wald gr-qc/0007021 abstract): with NEC, the null generic condition, null completeness and a compact Cauchy surface "any observer at sufficiently late times cannot have a particle horizon" — in closed FRW that is L>π. If a→∞ at both ends and L ≤ π, Wirtinger's inequality ∫b′² ≥ (π/L)²∫b² gives ∫R_kk dλ ≤ 0, with equality only for exact de Sitter (L=π).
## 3. Classification (conformal vacuum unless stated; "complete" = ∫a dt = ∞ at both ends; F := ∫R_kk dλ in units H_0=1)
| sector | fixed points | complete solutions | achronal | F | status |
|---|---|---|---|---|---|
| k=0, δ>0 | Minkowski saddle, dS sink | only the heteroclinic Minkowski→dS (unstable manifold; Ė≤0 traps it in the dS well) and its time reverse; Ḣ>0 on average | yes | −0.8796302 (δ=1), −1.1161121 (δ=6/11) | **A: S1 counterexample** (VERIFIED + proof sketch) |
| k=0, δ>0, c_r>0 | — | bounces: at H=0 the constraint gives Ḣ² = c_r/(δa⁴); both ends → dS | yes | <0, e.g. −1.7939 (δ=1, Ḣ(0)=0.02) | **A′: S1 counterexample** (VERIFIED) |
| k=0, δ<0 | Minkowski stable, dS saddle | none: for H>0, E grows into the past, so the past is dS in the flat chart (a∼e^{t}, finite affine length) or a big bang; with c_r>0 no bounce (δḢ² = c_r/a⁴ impossible) | — | — | no candidate (INFERENCE, LaSalle argument) |
| k=+1, δ>0 | dS sink | open 2-parameter set of bounces (a(0), Ṙ(0)), all dS at both ends | **no**: L>π in every case (vacuum) | >0 (vacuum) | none found **in vacuum**: scan D of §7 gives min(L−π)>0, min F>0; near dS, F = c_even r_e² + c_odd r_o² + O(3) with c_even, c_odd > 0 for 10 values δ∈[0.02,20] (line E of §7) (VERIFIED, not proven). Correction from verify-frw.md §5 (Referee, not run here): with thermal radiation, closed bounces of large radius have L<π and F<0, e.g. δ=1, a(0)=10: L−π = −2.716, F = −0.2376 |
| k=+1, −1/4<δ<0 | dS saddle | exact dS (a(0)=1, L=π, F=0); critical bounce a(0)=a_c>1, dS at both ends; open family a(0)∈(1,a_c) ending in big rips a∼(t_s−t)^{−q}, q = 3\|δ\|+√(9δ²+3\|δ\|), null-complete iff q≥1 ⇔ δ≤−1/9 | **yes**: L<π | −0.5756598 at δ=−0.2; −0.907775 at δ=−12/73; <0 at δ=−0.24, −0.22, −0.15, −0.12, −0.1 | **B: S1 counterexample** (VERIFIED); B⁻ (rips, curvature unbounded) also violate |
| k=+1, δ<−1/4 | dS saddle | exact dS; critical bounce a_c<1; rip family a(0)∈(a_c,1) | no: L>π | >0 (δ=−0.26, −0.3, −0.5, −1, −3) | none found |
| δ=0 | — | X = X²: only Minkowski (k=0) and dS | yes | 0 | saturated, no violation (exact) |
| δ=−1/4 | degenerate: 1−2X−δR/3 = 0 on dS; a_c crosses 1 | — | — | — | not analysed |
Extendibility: a k=0 solution leaving flat-chart dS in the past (Starobinsky's solution, δ<0) has finite affine length to the past; its global versions are the k=+1 rows; extensions outside FRW symmetry were not analysed (OPEN).
## 4. The five checks of decisions.md §2
- **A (δ=1: N conformal scalars, point-splitting d, no counterterm; δ=6/11: N Dirac fields, either scheme).** (i) VERIFIED: 00-constraint residual ≤ 1.7e-11 along a trace-equation integration; existence: unstable manifold of the saddle y=0 plus Ė≤0 ⇒ y→1 (INFERENCE, standard ODE argument). (ii) conformal vacuum on a past-asymptotically-Minkowski flat FRW is Hadamard: THEOREM for the scalar, Pinamonti arXiv:1001.0864 Thm 3.1 at m=0 (the potential (14) vanishes identically); that its past-boundary hypothesis covers a→const, and the Dirac case, are INFERENCE. (iii) a→const as t→−∞, a∼e^{t} as t→+∞ ⇒ ∫a dt = ∞ both ways; achronal by §2. (iv) R ≤ 12H_0², G·R_max = 12·360π/N_eff ⇒ sub-Planckian for N_eff ≫ 1.4·10⁴; **spurious**: it is the nonlinear runaway of the flat-space tachyon. (v) F = −2∫(H²/a)dt = −0.8796302(1) for δ=1 (a(−∞)=1, k^t=1/a; stable to 7 digits under H_i=1e-3↔1e-4, tol 1e-9↔1e-11) and −1.1161121 for δ=6/11; A[γ] = F·H_0/(8πG) < 0; the sign is rigorous (integrand −2H²/a ≤ 0).
- **B (δ=−0.2, set by an R² counterterm; also run at δ=−12/73, one Dirac per Maxwell field in zeta/point-splitting, no counterterm: a_c = 1.13762885, L = π − 0.545639, F = −0.907775, line C of §7).** (i) VERIFIED: residual ≤ 6.7e-13; a_c = 1.0747366576 by 50 bisections between rip and no-rip; existence of the exact critical orbit is a shooting argument (INFERENCE); the neighbours B⁻ need no tuning. (ii) conformal vacuum = conformal image of the Einstein-static ground state: Hadamard (INFERENCE; not fetched). (iii) dS at both ends ⇒ complete; L = π − 0.3193371(1) < π ⇒ achronal. (iv) |R| ≤ 12.116 H_0² (maximum at the bounce): sub-Planckian for N_eff ≫ 1.4·10⁴; flat space is stable (δ<0), but the solution sits on the Starobinsky branch H_0² ∝ 1/ħ: **not perturbative in ħ**; also dynamically unstable (dS is a saddle). (v) F = −0.5756598(1), cross-checked by the lemma (4W − 4H/a agrees to 7 digits) and by cut-off/tolerance changes.
- **A′**: (i) residual ≤ 2.6e-11; (ii) conformal vacuum + thermal radiation of the same fields, a conformal KMS state: Hadamard for flat FRW with an initial exponential or power-law phase (THEOREM Dappiaggi–Hack–Pinamonti arXiv:1009.5179 abstract); applicability to a contracting-dS past is INFERENCE; (iii)–(v) as A, F<0.
## 5. Comparison with violations.md §3 (candidate row 21) — **agree**, with the sign caveat (a)
- Coefficients: their α ≡ d, β ≡ 2a_an (sympy: T − eq.(6) = 0), ρ_q = 3βH⁴ + α(18H²Ḣ + 6HḦ − 3Ḣ²) = 6a_an H⁴ + 3dY(k=0): identical; δ = α/β; their unit of time is √δ/H_0, so I_V = −√δ F/2. Their (β/α, h1) = (1, 0.02), (1, 0.5), (4, 0.1) give I_V = 0.896935, 1.207065, 0.779415 with my adaptive integrator (theirs: 0.896935, 1.207065, 0.779415 in the H² form; their Ḣ form carries the Riemann error they state). As h1→0 their bounce degenerates into two copies of A.
- (a) Sign: α_A>0 ⇔ d>0 ⇔ δ>0 ⇔ HHR's α>0, the flat-space-tachyon sign (HHR §4.1 quoted above; HHR therefore "always take α<0"). "Pure Maxwell suffices" holds only in dimensional regularisation (+12); with zeta/point-splitting (−18) Maxwell has δ<0 and no k=0 bounce. For the stable sign the counterexample is B (window −1/4<δ<0), not row 21.
- (b) Yes. The metric is a²(η)η_ab on the slab (η₋,η₊)×ℝ³ with both ends de Sitter, so the slab is finite, a→∞ at both ends, ∫a dt = ∞ both ways; a ≥ a_min>0 on t∈ℝ makes the chart the whole (geodesically complete) spacetime, and a slab is causally convex in Minkowski: complete and achronal for all affine time.
- (c) Hadamard: INFERENCE for A′ and B, THEOREM-backed for A (see §4 (ii)).
- (d) Sub-Planckian iff N_eff ≫ 12.1·360π ≈ 1.4·10⁴ (their 219/N_V for Maxwell agrees). Admitted by HHR: "one can neglect graviton loops, and look for a stationary point of the combined gravitational action and the effective action for the matter fields", "The Hubble parameter is R⁻¹, which is much smaller than the Planck mass because N is large" (hep-th/0010232 §1, §2.5). Excluded by reduction of order: Simon, PRD 45, 1953 abstract: the theory "constrained to only solutions perturbatively expandable in ħ" has "no de Sitter or de Sitter-like self-consistent solutions except in the presence of a cosmological constant"; Parker–Simon gr-qc/9211002: physically relevant solutions "satisfy a reduced equations which contain derivatives no higher than second order"; Flanagan–Wald gr-qc/9602052: "We 'reduce the order' … to eliminate spurious solutions". Reduced-order conformal-vacuum FRW: R_ab ∝ g_ab ⇒ A_ab = 0, ⁽³⁾H_ab ∝ g_ab ⇒ T_kk ≡ 0 (VERIFIED for dS); with radiation the reduced solutions are perturbed classical radiation FRW, which is singular (INFERENCE).
## 6. Gaps
- OPEN: analytic proof that L>π for all complete k=+1 solutions with δ>0 or δ<−1/4 (numerical only); interval-arithmetic proof of the critical orbit B; Hadamard citations for k=+1 and for the thermal state; δ=−1/4 and −1/9<δ<0 (B exists numerically at δ=−0.1; stiffer cases δ=−0.05, −0.02 give L<π but were not error-controlled).
- Not covered here: k=−1 (since scanned by the Referee, verify-frw.md §5: family K for δ<−1), radiation in k=+1 (same source), Λ≠0, non-conformal or massive fields, anisotropic/inhomogeneous perturbations (the state-dependent non-local part of ⟨T_ab⟩ then enters), Borde/Anderson/Starobinsky originals (pre-arXiv, not fetched).
- Scope of "counterexample": exact solutions of the stated fourth-order equations; nothing here is evidence against the perturbative (reduced-order) conjecture.
## 7. Scripts and outputs (math_python; both run this session exactly as printed, then deleted from /tmp)
Symbolic check (every printed residual is 0 or True; the constraint-propagation ratio prints −1/3):
```python
import sympy as sp
t,r,th,ph,k,A,D,dl,al,eta=sp.symbols('t r theta phi k a_an d delta alpha eta');a=sp.Function('a')(t);x=[t,r,th,ph];n=range(4);S=sp.simplify
g=sp.diag(-1,a**2/(1-k*r**2),a**2*r**2,a**2*r**2*sp.sin(th)**2);gi=g.inv()
Ga=[[[sum(gi[i,l]*(sp.diff(g[l,j],x[m])+sp.diff(g[l,m],x[j])-sp.diff(g[j,m],x[l])) for l in n)/2 for m in n] for j in n] for i in n]
Rm=lambda i,j,m,q: sp.diff(Ga[i][j][q],x[m])-sp.diff(Ga[i][j][m],x[q])+sum(Ga[i][m][l]*Ga[l][j][q]-Ga[i][q][l]*Ga[l][j][m] for l in n)
Ric=sp.Matrix(4,4,lambda j,q:S(sum(Rm(i,j,i,q) for i in n)));R=S((gi*Ric).trace());Ric2=S((gi*Ric*gi*Ric).trace())
Kr=S(sum(g[i,i]*gi[j,j]*gi[m,m]*gi[q,q]*Rm(i,j,m,q)**2 for i in n for j in n for m in n for q in n));Eul=S(Kr-4*Ric2+R**2)
ddR=sp.Matrix(4,4,lambda i,j:sp.diff(R,x[i],x[j])-sum(Ga[l][i][j]*sp.diff(R,x[l]) for l in n));box=S((gi*ddR).trace())
H3=Ric*gi*Ric-sp.Rational(2,3)*R*Ric-Ric2/2*g+R**2/4*g;A1=2*R*Ric-R**2/2*g-2*ddR+2*box*g   # ^(3)H_ab ; A_ab = variation of int sqrt(-g) R^2 (MTW signs)
T=S(-2*A*H3+D/6*A1);Tm=gi*T;div=lambda b:S(sum(sp.diff(Tm[i,b],x[i]) for i in n)+sum(Ga[i][i][l]*Tm[l,b]-Ga[l][i][b]*Tm[i,l] for i in n for l in n))
print('Weyl^2:',S(Kr-2*Ric2+R**2/3),'| trace-(-a_an*Euler+d*boxR):',S(Tm.trace()-(-A*Eul+D*box)),'| div T:',[div(b) for b in n])
Hu=D/3*(g*box-ddR+R*Ric-g*R**2/4)+2*A*(sp.Rational(2,3)*R*Ric-Ric*gi*Ric+g*Ric2/2-g*R**2/4);print('T - [2110.01104 eq.(6), alpha=d, beta=2a_an]:',S(T-Hu).is_zero_matrix)
a1,a2,a3=[sp.diff(a,t,i) for i in (1,2,3)];X=(a1**2+k)/a**2;Hb=a1/a;Y=2*a1*a3/a**2-a2**2/a**2+2*a1**2*a2/a**3-3*a1**4/a**4-2*k*a1**2/a**4+k**2/a**4
print('rho-(6a_an X^2+3dY):',S(T[0,0]-6*A*X**2-3*D*Y),'| Y-(H R\'+XR-R^2/12)/3:',S(Y-(Hb*sp.diff(R,t)+X*R-R**2/12)/3))
kv=[1/a,sp.sqrt(1-k*r**2)/a**2,0,0];kk=lambda M:S(sum(M[i,j]*kv[i]*kv[j] for i in n for j in n));Rkk=kk(Ric);Rll=sp.diff(sp.diff(R,t)/a,t)/a
print('k.k:',kk(g),'| k.grad k:',[S(sum(kv[b]*sp.diff(kv[i],x[b]) for b in n)+sum(Ga[i][b][c]*kv[b]*kv[c] for b in n for c in n)) for i in n])
print('R_kk+2(H\'-k/a^2)/a^2:',S(Rkk+2*(sp.diff(Hb,t)-k/a**2)/a**2),'| 8piG T_kk-[2X R_kk+(delta/3)(R R_kk-R_ll)]:',S((kk(T)/(2*A)).subs(D,2*A*dl)-2*X*Rkk-dl/3*(R*Rkk-Rll)))
E00=S((X-T[0,0]/(6*A)).subs(D,2*A*dl));tr=(-R-Tm.trace()/(2*A)).subs(D,2*A*dl)      # units 16 pi G a_an = 1, d = 2 a_an delta
print('E00-(X-X^2-delta Y):',S(E00-(X-X**2-dl*Y)),'| trace eq+(delta boxR-Euler/2+R):',S(tr+dl*box-Eul/2+R),'| d(a^4 E00)/dt/(a^3 a\' trace eq):',S(sp.diff(a**4*E00,t)/(a**3*a1)/tr))
print('Euler-24a\'\'(a\'^2+k)/a^3:',S(Eul-24*a2*(a1**2+k)/a**3),'| boxR+R\'\'+3HR\':',S(box+sp.diff(R,t,2)+3*Hb*sp.diff(R,t)))
f1,f2,f3=-sp.I*a1,-a2,sp.I*a3;HHR=(1-f1**2)/a**2-(1-f1**2)**2/a**4-2*al*(2*f1*f3/a**2-f2**2/a**2+2*f1**2*f2/a**3-3*f1**4/a**4+2*f1**2/a**4+1/a**4)   # HHR (2.21), sigma=it
print('E00(k=1,delta=2alpha)-HHR(2.21):',S(E00.subs({k:1,dl:2*al})-HHR))
h=sp.symbols('h',positive=True);print('dS: T_ab+6a_an h^4 g_ab:',S((T+6*A*h**4*g).subs(k,0).subs(a,sp.exp(h*t)).doit()).is_zero_matrix)
b=sp.Function('b')(eta);print('a=1/b(eta): R_kk dl/d eta-2b(b\'\'+kb):',S(-2*(-b*sp.diff(b,eta,2)-k*b**2)-2*b*(sp.diff(b,eta,2)+k*b)))
```
Numerics (units H_0=1; adaptive RK45 on the trace equation, the 00 constraint is monitored as "max res"; F = ∫R_kk dλ, L = conformal height, W = ∫(k/a²−H²)dt/a; lines A, A′, B, B⁻, C, D, E are cited above):
```python
import math
A=[[],[1/5],[3/40,9/40],[44/45,-56/15,32/9],[19372/6561,-25360/2187,64448/6561,-212/729],[9017/3168,-355/33,46732/5247,49/176,-5103/18656],[35/384,0,500/1113,125/192,-2187/6784,11/84]]
B4=[5179/57600,0,7571/16695,393/640,-92097/339200,187/2100,1/40]
def rk45(f,y,t1,tol,stop,h=1e-3):                    # Dormand-Prince 5(4), adaptive, pure python
    t=0.0;n=len(y)
    while t<t1:
        h=min(h,t1-t);k=[f(y)]
        for i in range(1,7):k.append(f([y[j]+h*sum(A[i][m]*k[m][j] for m in range(i)) for j in range(n)]))
        y5=[y[j]+h*sum(A[6][m]*k[m][j] for m in range(6)) for j in range(n)]
        e=max(abs(h*sum(((A[6]+[0])[m]-B4[m])*k[m][j] for m in range(7)))/(tol*(1+abs(y[j]))) for j in range(n))
        if e<=1:
            t+=h;y=y5
            if stop(y):break
        h*=min(4,max(.1,.9*(e+1e-99)**-.2))
    return y
def run(d,k,y0,cr=0.0,amax=1e8,tol=1e-11,T=400):     # units H_0=1; d=delta; cr=radiation constant
    def f(y):  # y=(a,a',R,R', eta=int dt/a, J=int R_kk dl, W=int (k/a^2-H^2)/a dt); evolution: trace eq. only
        a,v,R,S=y[:4];ad=a*R/6-(v*v+k)/a;H=v/a
        return [v,ad,S,-3*H*S+(R-12*ad*(v*v+k)/a**3)/d,1/a,-2*(ad/a-H*H-k/a**2)/a,(k/a**2-H*H)/a]
    M=[0.0,0.0]                                      # max relative |00-constraint residual|, max |R|
    def stop(y):
        a,v,R,S=y[:4];H=v/a;X=H*H+k/a**2;r=X-X*X-d*(H*S+X*R-R*R/12)/3-cr/a**4
        M[0]=max(M[0],abs(r)/max(X,X*X,abs(cr)/a**4));M[1]=max(M[1],abs(R));return a>amax or v<0 or R>1e6
    return rk45(f,y0+[0.0,0.0,0.0],T,tol,stop),M
for d,Hi,tol in ((1.0,1e-4,1e-11),(1.0,1e-3,1e-9),(6/11,1e-4,1e-11)):   # A: k=0, delta=1 (scalars), 6/11 (Dirac); start on the unstable manifold of Minkowski, a(-inf)=1
    mu=d**-.5;Hd=mu*Hi-1.5*Hi**2;Hdd=(Hi**2*(1-Hi**2)/d-6*Hi**2*Hd+Hd**2)/(2*Hi);ai=math.exp(Hi/mu+.75*Hi**2/mu**2);y,M=run(d,0,[ai,ai*Hi,6*(Hd+2*Hi**2),6*(Hdd+4*Hi*Hd)],amax=1e12,tol=tol)
    print('A  delta=%.4f Hi=%g: F=int R_kk dl=%.7f  -2int H^2/a=%.7f  H_end=%.6f  max res=%.1e  max R=%.4f'%(d,Hi,y[5]-2*(Hi-Hi**2/(2*mu)),2*(y[6]-Hi**2/(2*mu)),y[1]/y[0],M[0],M[1]))
for d,h1 in ((1.0,.02),(1.0,.5),(.25,.1)):           # A': violations.md sec.3 bounce: delta=alpha_A/beta_A, H'(0)=h1/delta, cr=delta H'(0)^2
    x1=h1/d;y,M=run(d,0,[1.0,0.0,6*x1,0.0],cr=d*x1*x1,amax=1e12);print("A' beta/alpha=%g h1=%g: I_V=-sqrt(delta)F/2=%.6f  H_end=%.6f  max res=%.1e  max R=%.3f"%(1/d,h1,-y[5]*d**.5,y[1]/y[0],M[0],M[1]))
def sym(d,a0,S0=0.0,**kw):                           # k=+1 bounce data: a'(0)=0, a''(0) from the 00 constraint, R'(0)=S0
    ad=math.sqrt((1+d-a0*a0)/(d*a0*a0));return run(d,1,[a0,0.0,6*(ad/a0+1/a0**2),S0],**kw)
def crit(d,lo,hi):                                   # bisect a(0): lo ends in a rip (R>1e3), hi does not
    for i in range(50):
        m=(lo+hi)/2;lo,hi=(m,hi) if sym(d,m,amax=1e12)[0][2]>1e3 else (lo,m)
    return lo
d=-0.2;ac=crit(d,1.03,1.10);print('B  delta=-0.2: a_c=%.10f'%ac)
for am,tol in ((1e3,1e-9),(1e5,1e-12)):
    y,M=sym(d,ac,amax=am,tol=tol);a,v=y[0],y[1];print('B  cut a=%g tol=%g: L-pi=%.7f  F=%.7f  4W-4H/a=%.7f  H=%.7f R=%.6f  max res=%.1e  max R=%.4f'%(am,tol,2*(y[4]+1/v)-math.pi,2*y[5],4*y[6]-4*v/a**2,v/a,y[2],M[0],M[1]))
y,M=sym(d,ac-2e-3);a,v,R=y[:3];H=v/a;q=H*H/(R/6-2*H*H-1/a**2);print('B- a0=a_c-0.002: rip q=%.4f (theory %.4f)  L-pi=%.5f  F=%.5f  max res=%.1e'%(q,3*abs(d)+math.sqrt(9*d*d+3*abs(d)),2*(y[4]+q/((q+1)*v))-math.pi,2*(y[5]-2*H/((q-1)*a)),M[0]))
for d,lo,hi in ((-12/73,1.05,1.3),(-0.1,1.2,1.4),(-0.24,1.005,1.03),(-0.3,0.99,0.90)):     # C: critical dS/dS bounces at other delta (-12/73: one Dirac per Maxwell field, zeta)
    ac=crit(d,lo,hi);y,M=sym(d,ac,amax=1e4);print('C  delta=%.4f: a_c=%.8f  L-pi=%+.6f  F=%+.6f  max res=%.1e'%(d,ac,2*(y[4]+1/y[1])-math.pi,2*y[5],M[0]))
for d in (0.25,1.0,4.0):                             # D: delta>0, k=+1: scan all bounces (a0,S0), both time directions
    n=0;mL=mF=9.0
    for i in range(1,14):
        for S0 in (0,.1,.3,1,3,10,30,100):
            h=[sym(d,math.sqrt(1+d)*i/14,s*S0,amax=1e5,tol=1e-9,T=150)[0] for s in (1,-1)]
            if all(y[0]>1e5 for y in h):n+=1;mL=min(mL,sum(y[4]+1/y[1] for y in h)-math.pi);mF=min(mF,sum(y[5] for y in h))
    print('D  delta=%.2f: %d of 104 bounces complete (dS/dS); min(L-pi)=%.2e  min F=%.2e'%(d,n,mL,mF))
def c2(d,par,T=40.0):                                # E: 2nd-order ANEC coefficient about closed dS; dR=r: r''+3tanh(t)r'+r/delta=0, r even (par=0) or odd (par=1)
    f=lambda y:[1.0,y[2],-3*math.tanh(y[0])*y[2]-y[1]/d,(8*d*math.tanh(y[0])**2*y[2]**2+2*math.tanh(y[0])*y[1]*y[2]+d*(1+4*d)*y[2]**2)/math.cosh(y[0])]
    return 2*d/(9*(1+4*d)**3)*rk45(f,[0.0,1.0-par,float(par),0.0],T,1e-12,lambda y:False)[3]
print('E  (c_even,c_odd):',' '.join('d=%g:(%.3e,%.3e)'%(d,c2(d,0),c2(d,1)) for d in (.02,.05,.1,.2,.25,.5,1,2,5,20)))
```
```
A  delta=1.0000 Hi=0.0001: F=int R_kk dl=-0.8796302  -2int H^2/a=-0.8796302  H_end=0.999988  max res=1.7e-11  max R=11.9997
A  delta=1.0000 Hi=0.001: F=int R_kk dl=-0.8796302  -2int H^2/a=-0.8796302  H_end=0.999988  max res=1.7e-09  max R=11.9997
A  delta=0.5455 Hi=0.0001: F=int R_kk dl=-1.1161121  -2int H^2/a=-1.1161121  H_end=1.000000  max res=1.7e-11  max R=12.0000
A' beta/alpha=1 h1=0.02: I_V=-sqrt(delta)F/2=0.896935  H_end=0.999988  max res=2.6e-11  max R=12.000
A' beta/alpha=1 h1=0.5: I_V=-sqrt(delta)F/2=1.207065  H_end=0.999991  max res=1.6e-11  max R=12.000
A' beta/alpha=4 h1=0.1: I_V=-sqrt(delta)F/2=0.779415  H_end=1.000000  max res=2.4e-11  max R=13.312
B  delta=-0.2: a_c=1.0747366576
B  cut a=1000 tol=1e-09: L-pi=-0.3193371  F=-0.5756598  4W-4H/a=-0.5756598  H=0.9999995 R=12.000000  max res=9.1e-11  max R=12.1158
B  cut a=100000 tol=1e-12: L-pi=-0.3193371  F=-0.5756598  4W-4H/a=-0.5756598  H=1.0000001 R=12.000004  max res=6.2e-14  max R=12.1158
B- a0=a_c-0.002: rip q=1.5798 (theory 1.5798)  L-pi=-0.32548  F=-0.61136  max res=1.9e-12
C  delta=-0.1644: a_c=1.13762885  L-pi=-0.545639  F=-0.907775  max res=5.5e-13
C  delta=-0.1000: a_c=1.28529532  L-pi=-0.970010  F=-1.365648  max res=4.5e-13
C  delta=-0.2400: a_c=1.01393483  L-pi=-0.064427  F=-0.126285  max res=3.7e-13
C  delta=-0.3000: a_c=0.93618034  L-pi=+0.329840  F=+0.727028  max res=6.2e-13
D  delta=0.25: 52 of 104 bounces complete (dS/dS); min(L-pi)=1.23e-02  min F=1.93e-02
D  delta=1.00: 86 of 104 bounces complete (dS/dS); min(L-pi)=9.66e-05  min F=1.34e-04
D  delta=4.00: 72 of 104 bounces complete (dS/dS); min(L-pi)=1.23e-04  min F=1.81e-04
E  (c_even,c_odd): d=0.02:(2.391e-03,4.930e-05) d=0.05:(4.453e-03,2.404e-04) d=0.1:(5.772e-03,6.743e-04) d=0.2:(5.649e-03,1.540e-03) d=0.25:(5.220e-03,1.912e-03) d=0.5:(3.232e-03,3.232e-03) d=1:(1.451e-03,4.504e-03) d=2:(5.115e-04,5.467e-03) d=5:(1.029e-04,6.217e-03) d=20:(7.264e-06,6.658e-03)
```
S1: counterexample found — (A) k=0, δ=1 vacuum heteroclinic Minkowski→dS, ∫R_kk dλ = −0.8796302(1) H_0 (−1.1161121 H_0 for Dirac fields, δ=6/11); (A′) k=0, δ>0 radiation bounce (violations.md row 21, reproduced); (B) k=+1, δ=−0.2 vacuum bounce dS→dS, L = π − 0.3193371(1), ∫R_kk dλ = −0.5756598(1) H_0 (δ=−12/73, one Dirac per Maxwell field: L = π − 0.545639, −0.907775 H_0). Each passes (i), (iii), (v); (ii) was INFERENCE here except for A with scalars and is now addressed in hadamard.md (task #24, under verification in #25); (iv): sub-Planckian for N_eff ≫ 1.4·10⁴ but non-perturbative in ħ. The outcome depends on the scheme-dependent δ = d/(2a_an): counterexamples for δ>0 and for −1/4<δ<0, none found for −1≤δ≤−1/4 (k=−1, δ<−1: family K of verify-frw.md, re-check in task #26), none exists at δ=0.
S2: none found; excluded because, and only because, S2 demands non-spurious (perturbatively reducible) solutions: after reduction of order (Simon 1992; Parker–Simon gr-qc/9211002; Flanagan–Wald gr-qc/9602052) the conformal-vacuum FRW sector contains only Minkowski/de Sitter, where T_ab ∝ g_ab and the ANEC integral is exactly 0 (saturated, not violated). If S2 required only sub-Planckian curvature under large-N control (Hawking–Hertog–Reall hep-th/0010232), then A, A′ and B would be counterexamples to S2 as well.
