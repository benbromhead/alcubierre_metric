# verify-famK.md — independent re-check of Referee's family K (k=−1, δ<−1 bounces; task #26)
## 0. Verdict
1. **K is confirmed as a family of exact numerical solutions.** My own derivation (conformal time, own constraint and trace equation, fixed-step RK4 in a regularised time; none of the Referee's or Cosmo's code or variables) reproduces both quoted cases to every digit: δ=−2, a0=0.7: F = −18.376778 at cut a=400 (Referee −18.376778), converged value **−18.376777 ± 3·10⁻⁶**; δ=−30, a0=3: F = **−0.642190**, max|R| = 0.1223 H_0². Own cases: δ=−5, a0=1.2: F = −4.51724; same with a‴(0)=0.3 (not time-symmetric): F = −4.84987. Scan counts agree with verify-frw.md §4: 25, 25, 21, 19, 13 complete of 25 for δ = −1.2, −1.5, −2, −3, −6.
2. **The state must be relabelled.** Eq. (6) evaluated on k=−1 is the stress tensor of the *Minkowski vacuum pulled back from the light-cone interior*; in the static hyperbolic frame ℝ×H³ that is a thermal state at T = 1/2π, with ρ = 3(α+β)/a⁴. It is not the FRW "conformal vacuum" (ground state of ℝ×H³), which has an extra radiation term c = −(1+δ_ps) < 0. K as quoted (c=0) is a solution for the cone state; that state is Hadamard by hadamard.md Lemma C (U = I⁺(0) is open and causally convex), conditional on task #25.
3. Null geodesics are complete at both ends, the spacetime is inextendible, every null geodesic is achronal, and F < 0 follows from an identity plus H/a → 0. K is open in the initial data.
4. **Every complete K solution enters F_eff = 1 − 2X − δR/3 < 0** (103 complete scan runs: largest min F_eff = −0.28). δ<−1 cannot be reached by any field content; it needs an R² counterterm with scalaron mass M² = H_0²/|δ|, and for |δ| ≫ 1 K is a vacuum solution of classical R + R²/6M² gravity that passes through f′(R) < 0. It is the higher-derivative analogue of the Barceló–Visser "effective Newton constant changes sign" violation (violations.md row 17).
5. **New (needs its own re-check): family K′.** With the ℝ×H³ ground state instead, bounces exist for a0² < δ_ps − δ, including −1 ≤ δ < 0, are Milne-like at both ends, untuned, and have **F_eff ≥ 0.81 > 0 throughout** (§2). This would close the gap "none found for −1 ≤ δ ≤ −1/4" with the stable sign and no sign change of F_eff.
Tags: VERIFIED = math_python run this session (script §3, output §4) · SOURCE = fetched this session · INFERENCE · OPEN. Units and symbols as frw.md: 8πGβ_A = 1 (H_0 = 1), δ = α_A/β_A, X = H² + k/a², F = ∫R_kk dλ, b = 1/a, ′ = d/dη, j = a‴(0) = Ḧ(0)a0⁴.
## 1. Items
- **(i) Equation and reproduction: PASS.** SOURCE eq. (6) of arXiv:2110.01104 (fetched in task #2). VERIFIED on g = a(η)²[−dη² + dχ² + sinh²χ dΩ²]: ∇^aT_ab = 0; R = 6(a″−a)/a³; a⁴·(00 constraint) is conserved by the trace equation (printed 0); constraint and bounce condition a″(0)² = a0²(a0² + c + δ + 1)/δ (equals the Referee's Ḣ(0)² formula; vacuum bounce ⇔ δ<−1, a0² < |δ|−1); T_kk = R_kk(2X + δR/3) − (δ/3)d²R/dλ² (the kk-equation the Referee had not re-derived). Constraint drift ≤ 3.2e-12 (5.1e-11 at doubled step); halving the step changes F by < 1e-6.
- **(ii) State: PASS for the cone state, label corrected.** VERIFIED: the map (T, r) = e^η(cosh χ, sinh χ) pulls Minkowski back to e^{2η}ĝ, so (M,g) is conformal to I⁺(0) with factor a e^{−η}; static limit ρ_q a⁴ = 3δ + 3, i.e. the k²/a⁴ term is 3(α_A+β_A)/a⁴ for both signs of k. VERIFIED: thermal energy at T = 1/2π on H³ equals 3(α_ps+β_A) for scalar, Dirac, Maxwell (ratios 1.0; densities of states ω², ω²+¼, ω²+1 are INFERENCE from memory). So eq. (6) with point-splitting α is the cone state and the ℝ×H³ ground state has ⟨T⟩ = eq. (6) − 3(α_ps+β_A)/a⁴ radiation. SOURCE Petrosyan et al. 2202.10093 abstract (scalar, Milne): "the Minkowski vacuum state is interpreted as a thermal one with respect to the conformal vacuum". Hadamard: cone state by hadamard.md Lemma C applied to the Minkowski vacuum (Maxwell, Dirac inside S1's field class); ground state by Sahlmann–Verch Thm 5.1 (as quoted in hadamard.md §3) + Lemma C with U = ℝ×H³, its existence (no normalisable zero modes on H³) is INFERENCE.
- **(ii), update after verify-hadamard.md (task #25, done):** the transfer lemma stands for massless Dirac fields (on the INFERENCE inputs listed there) but is downgraded to INFERENCE for Maxwell fields (field-strength level only). δ<−1 is set by the R² counterterm, not by the field content, so K can be realised with Dirac fields alone; item (ii) is PASS for a Dirac-only realisation, and "Maxwell, Dirac" above should be read as "Dirac". The same applies to K′ with Dirac content (δ_ps = 6/11); the K′ run with Maxwell content (δ_ps = −9/31) has check (ii) at INFERENCE level only.
- **(iii) Completeness, extendibility, achronality: PASS.** VERIFIED: a reaches 6400 with ȧ → 1, (ȧ−1)√a bounded (1.24, −0.20, −0.84, −0.43 at a = 100…6400), R a^{3/2} bounded, H/a ∝ a⁻²: a scalaron ripple on a Milne background. Affine length 2.6e6 at a=1600, growing like t². The 7 δ=−6 runs labelled "fast" are not yet Milne-like at the cut; in an earlier listing at cut a=1600 they have ȧ between 1.0 and 20 (scalaron-dominated, ȧ decreasing towards 1), so a grows at least linearly there as well. INFERENCE (elementary): t ∈ ℝ, a ≥ min a > 0 and H³ complete give completeness of all geodesics, hence no extension: the chart is the whole spacetime and nothing leaves it (unlike exact Milne, whose a → 0 boundary is replaced here by the bounce). Achronal: timelike curves of (M,g) are timelike curves of Minkowski inside the convex cone I⁺(0).
- **(iv) Sign, error, openness: PASS.** VERIFIED identity R_kk a² = 2(bb′)′ − 2(b² + b′²), so F = −2∫(b² + b′²)dη − 2[H/a]; direct integral and identity agree to the boundary term (2.5e-5 at a=400, 1.5e-6 at a=1600); remaining tail < 2e-6 at a=1600. Open: all 6 neighbours of (δ=−2, a0=0.7) with a0 ± 0.05, j = ±0.05 are Milne|Milne with F ∈ [−21.84, −15.92]; scans above. Crunching runs: 4, 6, 12 of 25 at δ = −2, −3, −6; in an earlier listing (cut a=1600) all 12 at δ=−6 have |Ḧ(0)| ≥ 0.3, none is time-symmetric.
- **(v) What δ<−1 needs: PASS as a solution; admissibility mixed.** Field content gives δ_ps = (N_S + 6N_F − 18N_V)/(N_S + 11N_F + 62N_V) ∈ [−9/31, 1] (frw.md §1, HHR), so δ<−1 needs a finite R² counterterm, α_A = δβ_A, M² = 1/(8πG|α_A|). Curvature: G·sup|R| = 360π(max R/H_0²)/N_β = 138/N_β at (δ=−30, a0=3), 8411/N_β at (δ=−2, a0=0.7), N_β = N_S + 11N_F + 62N_V; equivalently sup|R| = 3.7, 6.9, 14.9 M² at δ = −30, −5, −2, sub-Planckian iff |α_A| > 0.15, 0.27, 0.59. No minimum N: large |δ| does it (INFERENCE: sup|R| ∝ 1/|δ| at fixed a0/√(|δ|−1)). C-ro: out (a0 ≤ √(|δ|−1)/H_0 ∝ ħ^{1/2}; that the reduced k=−1 vacuum equation has only Milne is INFERENCE). C-N: in. C-eff: in by the letter for |δ| ≫ 1 (sup|R|ℓ² = 0.12 at δ=−30) but the R² term is never small (sup|R| ≥ 3.7 M²), so out in FW's sense of locally small corrections. C-ac: in (flat at both ends). C-stab: OPEN, with a red flag: F_eff < 0 on part of every solution; SOURCE Sotiriou–Faraoni 0805.1726: "positivity of G_eff (equivalent to the requirement that the graviton is not a ghost) imposes that f′(R) > 0". INFERENCE: in the R² limit f′ ≤ 0 is forced, since otherwise the Einstein frame f′g is a null-complete k=−1 FRW obeying NEC, contradicting the lemma. GO-§III: out (|α_A| ≥ 0.15 against 3.5e-5).
## 2. Family K′ (ℝ×H³ ground state; new, VERIFIED numerics only)
- Constraint with c = −(1+δ_ps): bounce ⇔ a0² < δ_ps − δ. Without a counterterm (δ = δ_ps < 0) there is none; with Dirac content (δ_ps = 6/11) any δ < 0 works; with Maxwell content (δ_ps = −9/31) δ < −9/31.
- Runs (§4 E): δ = −0.5, −0.3, −1 (Dirac) and δ = −0.5 (Maxwell): Milne|Milne, drift ≤ 3.6e-11, F = −20.246, −15.076, −6.659, −82.497, max R = 3.1–35 H_0², min F_eff = 0.88, 0.97, 0.82, 0.99. Open: 4 of 4 neighbours of (δ=−0.5, a0=0.6).
- Reading: the violation is driven by the state's negative energy 3c/a⁴ (the Milne-vacuum analogue of Casimir energy), not by a sign change of F_eff. Same admissibility as frw.md's B (C-ro out, C-N in, C-eff out since sup|R|ℓ² ≥ 3), but untuned, bounded curvature, flat at both ends. Not checked: Hadamard/existence of the ground state beyond the INFERENCE in (ii); non-symmetric data beyond j = ±0.03.
## 3. Script (`mcp__proof_finder_proof_finder_math_python --timeout-seconds 120 --code @/tmp/task26.py`; ran once as printed, 47.7 s, then deleted)
```python
import sympy as sp, math, mpmath as mp
S = sp.simplify; e, ch, th, ph, dl, c, rc = sp.symbols('eta chi theta phi delta c r'); x = [e, ch, th, ph]; n = range(4); a = sp.Function('a')(e)
g = a**2*sp.diag(-1, 1, sp.sinh(ch)**2, sp.sinh(ch)**2*sp.sin(th)**2); gi = g.inv()      # k=-1 FRW in conformal time
Ga = [[[sum(gi[i, l]*(sp.diff(g[l, j], x[m]) + sp.diff(g[l, m], x[j]) - sp.diff(g[j, m], x[l])) for l in n)/2 for m in n] for j in n] for i in n]
Ric = sp.Matrix(4, 4, lambda j, q: S(sum(sp.diff(Ga[i][j][q], x[i]) - sp.diff(Ga[i][j][i], x[q]) + sum(Ga[i][i][l]*Ga[l][j][q] - Ga[i][q][l]*Ga[l][j][i] for l in n) for i in n)))
R = S((gi*Ric).trace()); ddR = sp.Matrix(4, 4, lambda i, j: sp.diff(R, x[i], x[j]) - sum(Ga[l][i][j]*sp.diff(R, x[l]) for l in n)); box = S((gi*ddR).trace()); RR = Ric*gi*Ric; R2 = S((gi*RR).trace())
T = S(dl/3*(g*box - ddR + R*Ric - g*R**2/4) + (sp.Rational(2, 3)*R*Ric - RR + g*R2/2 - g*R**2/4))   # eq.(6) of 2110.01104, alpha_A=delta, beta_A=1 (8 pi G beta_A = 1)
Tm = gi*T; div = [S(sum(sp.diff(Tm[i, b], x[i]) for i in n) + sum(Ga[i][i][l]*Tm[l, b] - Ga[l][i][b]*Tm[i, l] for i in n for l in n)) for b in n]
A0, A1, A2, A3, A4 = sp.symbols('a0 a1 a2 a3 a4'); sub = {sp.diff(a, e, 4): A4, sp.diff(a, e, 3): A3, sp.diff(a, e, 2): A2, sp.diff(a, e): A1, a: A0}
C = S((((Ric - R*g/2)[0, 0] - T[0, 0])/a**2 - 3*c/a**4)/3); tr = S(-R - Tm.trace()); a4sol = sp.solve(tr.subs(sub), A4)[0]   # 00 constraint with radiation rho=3c/a^4; trace equation
kv = [1/a**2, 1/a**2, 0, 0]; kk = lambda M: S(sum(M[i, j]*kv[i]*kv[j] for i in n for j in n)); Rkk = kk(Ric); b = 1/a; X = sp.diff(a, e)**2/a**4 - 1/a**2; Rll = sp.diff(sp.diff(R, e)/a**2, e)/a**2
print('div T:', div, '| k.k:', kk(g), '| k.grad k:', [S(sum(kv[m]*sp.diff(kv[i], x[m]) for m in n) + sum(Ga[i][m][q]*kv[m]*kv[q] for m in n for q in n)) for i in n])
print('R-6(a\'\'-a)/a^3:', S(R - 6*(sp.diff(a, e, 2) - a)/a**3), '| d(a^4 C)/d eta on trace eq:', S(sp.diff(a**4*C, e).subs(sub).subs(A4, a4sol)), '| R_kk a^2-[2(bb\')\'-2(b^2+b\'^2)]:', S(Rkk*a**2 - (2*sp.diff(b*sp.diff(b, e), e) - 2*(b**2 + sp.diff(b, e)**2))), '| T_kk-[R_kk(2X+delta R/3)-(delta/3)R_ll]:', S(kk(T) - (Rkk*(2*X + dl*R/3) - dl/3*Rll)))
Cs = sp.expand(C.subs(sub)); J = sp.Matrix([sp.exp(e)*sp.cosh(ch), sp.exp(e)*sp.sinh(ch), th, ph]).jacobian(x); mk = sp.diag(-1, 1, rc**2, rc**2*sp.sin(th)**2)
print('static: rho_q a^4 =', S((T[0, 0]*a**2).subs(sub).subs({A1: 0, A2: 0, A3: 0})), '| bounce a\'\'(0)^2 =', [S(r**2) for r in sp.solve(Cs.subs({A1: 0, A3: 0}), A2)][0], '| Milne map (T,r)=e^eta(cosh chi,sinh chi): pull-back of Minkowski = e^{2 eta} g/a^2:', S(J.T*mk.subs(rc, sp.exp(e)*sp.sinh(ch))*J - sp.exp(2*e)*g/a**2).is_zero_matrix)
f4 = sp.lambdify((A0, A1, A2, A3, dl), a4sol, 'math', cse=True); fC = sp.lambdify((A0, A1, A2, A3, dl, c), Cs, 'math', cse=True)
def half(d, a0, j, cc=0.0, cut=400.0, h=4e-3, sgn=1):      # data a'(0)=0, a'''(0)=j, a''(0)>0 from the constraint; RK4 in s, d eta = ds/(1+a)
    q = a0*a0*(1 + (a0*a0 + 1 + cc)/d)
    if q <= 0: return None
    y = [a0, 0.0, math.sqrt(q), sgn*j, 0.0, 0.0, 0.0, 0.0]   # a, a', a'', a''', F=int R_kk dl, W=int (b^2+b'^2) d eta, t, affine
    def f(y):
        A, B, Cc, D = y[:4]; w = 1.0/(1.0 + A)
        return [B*w, Cc*w, D*w, f4(A, B, Cc, D, d)*w, -2*(Cc/A - 2*B*B/(A*A) + 1.0)/(A*A)*w, (1.0/(A*A) + B*B/A**4)*w, A*w, A*A*w]
    res = Rmax = 0.0; Fmin = 9.0; ns = 0
    while 0.02 < y[0] < cut and ns < 4000000:
        k1 = f(y); k2 = f([y[i] + h/2*k1[i] for i in range(8)]); k3 = f([y[i] + h/2*k2[i] for i in range(8)]); k4 = f([y[i] + h*k3[i] for i in range(8)])
        y = [y[i] + h/6*(k1[i] + 2*k2[i] + 2*k3[i] + k4[i]) for i in range(8)]; ns += 1
        if ns % 50 == 0:
            A, B, Cc = y[:3]; Xv = B*B/A**4 - 1/(A*A); Rv = 6*(Cc - A)/A**3
            res = max(res, abs(fC(A, B, Cc, y[3], d, cc))/max(B*B/A**4 + 1/(A*A), Xv*Xv)); Rmax = max(Rmax, abs(Rv)); Fmin = min(Fmin, 1 - 2*Xv - d*Rv/3)
    A, B, Cc = y[:3]; return dict(F=y[4], W=y[5], t=y[6], lam=y[7], a=A, v=B/A, Hb=B/A**3, R=6*(Cc - A)/A**3, res=res, Rmax=Rmax, Fmin=Fmin)
def both(d, a0, j=0.0, cc=0.0, **kw):
    try: p = half(d, a0, j, cc, sgn=1, **kw); return None if p is None else (p, p if j == 0 else half(d, a0, j, cc, sgn=-1, **kw))
    except (OverflowError, ZeroDivisionError): return None
def full(d, a0, j=0.0, cc=0.0, **kw):
    p, m = both(d, a0, j, cc, **kw); tail = sum((1 + r['v']**2)/(0.8*r['v']*r['a']**2) for r in (m, p))   # bound on the lemma tail if adot stays > 0.8 adot_cut
    return 'd=%g a0=%g j=%g c=%.4f cut=%g h=%g: F_direct=%.6f lemma(-2W)=%.6f boundary=%.1e |tail|<%.1e res=%.1e maxR=%.4f minFeff=%.3f adot_end=(%.3f,%.3f) affine=%.3g' % (d, a0, j, cc, kw.get('cut', 400.0), kw.get('h', 4e-3), p['F'] + m['F'], -2*(p['W'] + m['W']), -2*(p['Hb'] + m['Hb']), tail, max(p['res'], m['res']), max(p['Rmax'], m['Rmax']), min(p['Fmin'], m['Fmin']), m['v'], p['v'], p['lam'] + m['lam'])
def cls(d, a0, j, cc=0.0, cut=200.0):
    r = both(d, a0, j, cc, cut=cut, h=6e-3)
    if r is None: return 'none', 0.0, 9.0
    kind = 'crunch' if any(q['a'] < 1 for q in r) else ('MM' if all(0.5 < q['v'] < 1.5 for q in r) else 'fast')   # 'fast': a reached the cut with adot > 1.5
    return kind, -2*(r[0]['W'] + r[1]['W']), min(q['Fmin'] for q in r)
print('(A)'); [print(full(*p, cut=ct, h=h)) for p, ct, h in (((-2.0, 0.7), 100.0, 4e-3), ((-2.0, 0.7), 400.0, 4e-3), ((-2.0, 0.7), 400.0, 8e-3), ((-2.0, 0.7), 1600.0, 4e-3), ((-30.0, 3.0), 400.0, 4e-3), ((-5.0, 1.2), 400.0, 4e-3), ((-5.0, 1.2, 0.3), 400.0, 4e-3), ((-5.0, 1.2, 0.3), 400.0, 8e-3))]
print('(B)')
for d in (-1.2, -1.5, -2.0, -3.0, -6.0):
    rs = [cls(d, fr*math.sqrt(-d - 1), hdd*(fr*math.sqrt(-d - 1))**4) for fr in (0.15, 0.4, 0.7, 0.9, 0.99) for hdd in (0, 0.3, -0.3, 2, -2)]; ok = [r for r in rs if r[0] != 'crunch']
    print('scan d=%g: MM %d, fast %d, crunch %d of 25; F in [%.3f, %.3f]; max over complete runs of min F_eff = %.3f' % (d, sum(r[0] == 'MM' for r in rs), sum(r[0] == 'fast' for r in rs), sum(r[0] == 'crunch' for r in rs), min(r[1] for r in ok), max(r[1] for r in ok), max(r[2] for r in ok)))
print('neighbourhood d=-2:', [(a0, j) + cls(-2.0, a0, j)[:1] + (round(cls(-2.0, a0, j)[1], 4),) for a0 in (0.65, 0.7, 0.75) for j in (-0.05, 0.05)])
print('(C) ripple, d=-2 a0=0.7:', ['cut %g: adot=%.4f (adot-1)sqrt(a)=%.3f R a^1.5=%.3f H/a=%.1e' % (ct, r['v'], (r['v'] - 1)*math.sqrt(r['a']), r['R']*r['a']**1.5, r['Hb']) for ct in (100.0, 400.0, 1600.0, 6400.0) for r in [half(-2.0, 0.7, 0.0, cut=ct, h=5e-3)]])
I = lambda f: mp.quad(f, [0, 1, 5, 40]); pi = mp.pi
print('(D) thermal energy on H^3 at T=1/2pi over 3(alpha_ps+beta): scalar %s, Dirac %s, Maxwell %s' % (mp.nstr(I(lambda w: w**3/(mp.e**(2*pi*w) - 1))/(2*pi**2)/(6/(2880*pi**2)), 12), mp.nstr(I(lambda w: w*(w*w + mp.mpf(1)/4)/(mp.e**(2*pi*w) + 1))*2/pi**2/(51/(2880*pi**2)), 12), mp.nstr(I(lambda w: w*(w*w + 1)/(mp.e**(2*pi*w) - 1))/pi**2/(132/(2880*pi**2)), 12)))
print("(E) K': static-hyperbolic ground state, c=-(1+delta_ps)"); [print(full(d, a0, 0.0, -(1 + dps))) for d, dps, a0 in ((-0.5, 6/11, 0.6), (-0.3, 6/11, 0.7), (-1.0, 6/11, 1.0), (-0.5, -9/31, 0.4))]
print("K' neighbourhood d=-0.5, Dirac:", [(a0, j) + cls(-0.5, a0, j, -17/11)[:1] + (round(cls(-0.5, a0, j, -17/11)[1], 4), round(cls(-0.5, a0, j, -17/11)[2], 3)) for a0 in (0.55, 0.65) for j in (-0.03, 0.03)], '| no counterterm (d=d_ps=-9/31, a0=0.3):', both(-9/31, 0.3, 0.0, -22/31))
```
## 4. Output (verbatim lines; omitted: cut=100 run F_direct=−18.376827, the two h=0.008 repeats (identical to 6 decimals, res 5.1e-11 and 1.6e-11), K′ run δ=−0.3)
```
div T: [0, 0, 0, 0] | k.k: 0 | k.grad k: [0, 0, 0, 0]
R-6(a''-a)/a^3: 0 | d(a^4 C)/d eta on trace eq: 0 | R_kk a^2-[2(bb')'-2(b^2+b'^2)]: 0 | T_kk-[R_kk(2X+delta R/3)-(delta/3)R_ll]: 0
static: rho_q a^4 = 3*delta + 3 | bounce a''(0)^2 = a0**2*(a0**2 + c + delta + 1)/delta | Milne map (T,r)=e^eta(cosh chi,sinh chi): pull-back of Minkowski = e^{2 eta} g/a^2: True
d=-2 a0=0.7 j=0 c=0.0000 cut=400 h=0.004: F_direct=-18.376778 lemma(-2W)=-18.376754 boundary=-2.5e-05 |tail|<3.1e-05 res=3.2e-12 maxR=7.4372 minFeff=-1.954 adot_end=(0.990,0.990) affine=1.59e+05
d=-2 a0=0.7 j=0 c=0.0000 cut=1600 h=0.004: F_direct=-18.376779 lemma(-2W)=-18.376777 boundary=-1.5e-06 |tail|<2.0e-06 res=3.2e-12 maxR=7.4372 minFeff=-1.954 adot_end=(0.979,0.979) affine=2.56e+06
d=-30 a0=3 j=0 c=0.0000 cut=400 h=0.004: F_direct=-0.642190 lemma(-2W)=-0.642167 boundary=-2.3e-05 |tail|<3.1e-05 res=1.9e-14 maxR=0.1223 minFeff=-0.096 adot_end=(0.933,0.933) affine=1.59e+05
d=-5 a0=1.2 j=0 c=0.0000 cut=400 h=0.004: F_direct=-4.517239 lemma(-2W)=-4.517211 boundary=-2.8e-05 |tail|<3.1e-05 res=3.4e-13 maxR=1.3804 minFeff=-0.864 adot_end=(1.100,1.100) affine=1.59e+05
d=-5 a0=1.2 j=0.3 c=0.0000 cut=400 h=0.004: F_direct=-4.849869 lemma(-2W)=-4.849842 boundary=-2.7e-05 |tail|<3.1e-05 res=9.9e-13 maxR=2.2482 minFeff=-2.188 adot_end=(1.183,0.968) affine=1.58e+05
scan d=-1.2: MM 25, fast 0, crunch 0 of 25; F in [-15551.782, -81.058]; max over complete runs of min F_eff = -0.507
scan d=-1.5: MM 25, fast 0, crunch 0 of 25; F in [-3420.188, -23.869]; max over complete runs of min F_eff = -0.535
scan d=-2: MM 21, fast 0, crunch 4 of 25; F in [-1059.655, -10.161]; max over complete runs of min F_eff = -0.550
scan d=-3: MM 19, fast 0, crunch 6 of 25; F in [-330.246, -4.596]; max over complete runs of min F_eff = -0.280
scan d=-6: MM 6, fast 7, crunch 12 of 25; F in [-84.012, -1.718]; max over complete runs of min F_eff = -0.289
neighbourhood d=-2: [(0.65, -0.05, 'MM', -21.8442), (0.65, 0.05, 'MM', -21.8442), (0.7, -0.05, 'MM', -18.4874), (0.7, 0.05, 'MM', -18.4874), (0.75, -0.05, 'MM', -15.922), (0.75, 0.05, 'MM', -15.922)]
(C) ripple, d=-2 a0=0.7: ['cut 100: adot=1.1240 (adot-1)sqrt(a)=1.240 R a^1.5=-2.168 H/a=1.1e-04', 'cut 400: adot=0.9899 (adot-1)sqrt(a)=-0.201 R a^1.5=5.315 H/a=6.2e-06', 'cut 1600: adot=0.9791 (adot-1)sqrt(a)=-0.836 R a^1.5=4.015 H/a=3.8e-07', 'cut 6400: adot=0.9946 (adot-1)sqrt(a)=-0.428 R a^1.5=5.088 H/a=2.4e-08']
(D) thermal energy on H^3 at T=1/2pi over 3(alpha_ps+beta): scalar 1.0, Dirac 1.0, Maxwell 1.0
(E) K': static-hyperbolic ground state, c=-(1+delta_ps)
d=-0.5 a0=0.6 j=0 c=-1.5455 cut=400 h=0.004: F_direct=-20.246262 lemma(-2W)=-20.246236 boundary=-2.6e-05 |tail|<3.1e-05 res=3.6e-11 maxR=12.9302 minFeff=0.880 adot_end=(1.033,1.033) affine=1.6e+05
d=-1 a0=1 j=0 c=-1.5455 cut=400 h=0.004: F_direct=-6.659406 lemma(-2W)=-6.659382 boundary=-2.4e-05 |tail|<3.1e-05 res=1.2e-12 maxR=3.0710 minFeff=0.819 adot_end=(0.967,0.967) affine=1.6e+05
d=-0.5 a0=0.4 j=0 c=-0.7097 cut=400 h=0.004: F_direct=-82.496712 lemma(-2W)=-82.496687 boundary=-2.5e-05 |tail|<3.1e-05 res=4.3e-12 maxR=35.2822 minFeff=0.989 adot_end=(0.999,0.999) affine=1.6e+05
K' neighbourhood d=-0.5, Dirac: [(0.55, -0.03, 'MM', -24.6594, 0.872), (0.55, 0.03, 'MM', -24.6594, 0.872), (0.65, -0.03, 'MM', -16.9685, 0.884), (0.65, 0.03, 'MM', -16.9685, 0.884)] | no counterterm (d=d_ps=-9/31, a0=0.3): None
```
Family K: counterexample to S1[δ<−1] confirmed — exact numerical solutions, null-complete, inextendible, achronal, F < 0 (items i, iii, iv independently reproduced); the state is the Minkowski vacuum on the cone (Hadamard via hadamard.md Lemma C, conditional on #25), not the FRW "conformal vacuum"; δ<−1 requires an R² counterterm and every member crosses F_eff = 0.
