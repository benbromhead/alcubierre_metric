# verify-famKp.md — task #30: independent re-check of family K′ (k=−1, ℝ×H³ ground state, −1 ≤ δ < 0)
## 0. Verdict
1. **K′ is confirmed as a family of exact numerical solutions with F = ∫R_kk dλ < 0.** Independent code (cosmic time, trace equation, adaptive RK45, 00 constraint only monitored; Violations used conformal time and fixed-step RK4) reproduces all three quoted cases to every digit: (δ, δ_ps, a0) = (−0.5, 6/11, 0.6): F = −20.246262; (−1, 6/11, 1): −6.659406; (−0.5, −9/31, 0.4): −82.496712. Own cases: scalar content (−0.25, 1, 0.8): −10.219983; Dirac, not time-symmetric (−0.1, 6/11, 0.5, Ṙ(0)=3): −35.457893; Dirac+Maxwell (−0.6, −12/73, 0.5): −40.526016. Constraint residual ≤ 1.2e-10; F stable to 1e-6 under cut 400→2000 and tol 1e-11→1e-9.
2. **Two statements in the claim need correcting.** (a) "F_eff ≥ 0.82 throughout" holds for the quoted runs, not for the family: in my scan (Dirac content, 4 radii × 5 values of Ṙ(0)) F_eff > 0 throughout in 6 of 18 complete runs at δ=−1, 15 of 20 at δ=−0.5, 20 of 20 at δ=−0.25 and −0.1; the smallest bounces at δ ≤ −0.5 reach F_eff < 0. An open sub-family with F_eff > 0 exists at every δ tested, which is all the argument needs. (b) "reachable without a large counterterm": a bounce needs δ < δ_ps strictly (none at δ = δ_ps, VERIFIED), so an R² shift Δ = δ − δ_ps < 0 is always required; it is O(1) in units of the anomaly coefficient, and the bounce radius obeys a0 < √|Δ|/H_0. For Dirac-only content (δ_ps = 6/11) any δ < 0 works.
3. **Mechanism: the state.** The ground state of ℝ×H³ carries negative radiation, (8πG/3)ρ_state = c/a⁴ with c = −(1+δ_ps) < 0, p = ρ/3, so it violates NEC pointwise by itself (ρ + p = 4ρ/3 < 0). With frw.md's kk-equation, R_kk·F_eff = −(δ/3)d²R/dλ² + 4c/a⁶: where F_eff > 0 the negative null curvature is sourced by the state's negative null energy, not by a sign change of the effective Newton constant.
4. **Regime.** Curvature max R = 3–46 H_0² in the six listed runs (larger for smaller bounces): sub-Planckian only at large N; the bounce radius ∝ ħ^{1/2}, so the solutions are not perturbative in ħ (item v).
Tags: VERIFIED = math_python this session (§2, §3); SOURCE = fetched this session; INFERENCE; OPEN. Units as frw.md: 8πGβ_A = 1 (H_0 = 1), δ = α_A/β_A, X = H² + k/a², F_eff = 1 − 2X − δR/3.
## 1. Items
- **(i) Stress tensor, equation, reproduction: PASS** (coefficient c is SOURCE-backed for scalars, INFERENCE for Dirac and Maxwell). SOURCE Emelyanov arXiv:1406.3360 eq. (8), conformally coupled massless scalar on open FRW in the conformal KMS state of parameter β: ⟨T^μ_ν⟩ = [(2π/β)⁴ − 1]/(480π²a⁴)·(δ^μ_ν − (4/3)δ^μ_iδ^i_ν), "The renormalized vacuum expectation value of the energy-momentum tensor vanishes in the Minkowski vacuum" (β = 2π), and "the Wick square in the conformal Milne vacuum is negative"; so the conformal (β→∞) vacuum has ρ = −1/(480π²a⁴), p = ρ/3. SOURCE Petrosyan et al. arXiv:2202.10093 abstract: "the Minkowski vacuum state is interpreted as a thermal one with respect to the conformal vacuum"; eq. (43): the difference is ∝ t^{−D−1} diag(1, −1/D, …). VERIFIED: the anomaly tensor on static ℝ×H³ gives (8πG/3)ρa⁴ = 1+δ (same as k=+1: it is ∝ k²), and the thermal energy at T = 1/2π with densities of states ω², ω²+¼, ω²+1 equals 3(α_ps+β_A) for scalar, Dirac, Maxwell (ratios 1.0; the densities are INFERENCE, not fetched). Hence ground state = cone state − thermal part, c = −(1+δ_ps), with δ_ps the zeta/point-splitting value whatever R² counterterm is added. Equation: X − X² − δY = c/a⁴ with k=−1; bounce ä(0)² = (a0² + 1 + δ + c)/(δa0²), i.e. a0² < δ_ps − δ for δ<0 (VERIFIED; agrees with verify-famK.md). Sign: negative energy, NEC-violating by itself.
- **(ii) Hadamard and the chart boundary: PASS** (Hadamard at INFERENCE level; boundary question settled). ȧ → 1 at both ends, so η = ∫dt/a diverges logarithmically (VERIFIED: η-span grows by 3.218 = 2 ln 5 from cut 400 to 2000): the chart is conformal to *all* of ℝ×H³, an ultrastatic globally hyperbolic spacetime. Its ground state satisfies the microlocal spectrum condition (Sahlmann–Verch math-ph/0002021 Thm 5.1) and hadamard.md Lemma C transports it (scalar and Dirac entries as verified in verify-hadamard.md; Maxwell only at field-strength level). INFERENCE, not fetched: existence of the ground state (−Δ−1 on H³ has spectrum [0,∞) with no zero mode). Would-be Milne horizon: in exact Milne this state is singular on the cone (ρ ∝ −1/a⁴, a→0). In K′ there is no horizon: a ≥ min a > 0 for all t∈ℝ (VERIFIED: min a = a0 in the six runs, ≥ 0.16 in the scan), so |ρ_state| ≤ 3|c|/(8πG·min a⁴) is bounded and the stress tensor is smooth. The spacetime is geodesically complete (timelike: dτ ≥ dt/√(1+P²/min a²); null: dλ = a dt; spacelike geodesics are confined to a ≤ const), hence inextendible. Both ends are far-inside-the-cone Milne regions (|R_end| ≤ 8e-4, decreasing with the cut), not horizons.
- **(iii) Complete and achronal: PASS.** Affine length ∫a dt ≥ min a·|t| → ∞ at both ends (in fact ∼ t²/2). Achronal (INFERENCE, elementary): a null geodesic of ℝ×H³ projects to a unit-speed geodesic of H³, which is globally minimising (Cartan–Hadamard), so two of its points at conformal-time separation Δη are at spatial distance exactly Δη and no timelike curve joins them; causal structure is conformally invariant.
- **(iv) F < 0, error, openness: PASS.** Identity (frw.md §2 with k=−1): F = −2∫(1/a² + H²)dt/a − 2[H/a]; printed "lemma" agrees with the direct integral to all 6 decimals; the boundary term −2ΣH/a is 2.5e-5 at cut 400 and 1e-6 at cut 2000, and F changes by ≤ 1e-6 between the two cuts. Sign is rigorous once H/a → 0. Open: 78 of 80 scan runs are Milne-like at both ends (18, 20, 20, 20), including non-symmetric data Ṙ(0) = ±1, ±10.
- **(v) Field content, size, admissibility: PASS as a solution; corrections (a), (b) of §0.** δ_ps = (N_S+6N_F−18N_V)/N_β ∈ [−9/31, 1], N_β = N_S+11N_F+62N_V (HHR (2.6),(2.8)); bounces need δ < min(0, δ_ps). G·sup|R| = 360π·(max R/H_0²)/N_β: 3.5·10³/N_β for (δ=−1, a0=1), 1.5·10⁴/N_β for (−0.5, 0.6); Dirac-only: N_F ≳ 320 resp. 1330. ħ→0: a0 < √((δ_ps−δ)·8πGβ_A) ∝ ħ^{1/2}, the bounce does not survive; the classical limit is two Milne wedges meeting at a horizon on which the state is singular. VERIFIED aside: the first-order reduced equation X = c/a⁴ has the exact bounce a² = t² + |c| with R ≡ 0 and F = −16/(3|c|), but its turning point sits where the O(ħ) term equals the classical one, outside the reduced equation's validity. Criteria of admissibility.md: **C-ro out**; **C-N in** (N-independent in units of ℓ = H_0⁻¹, R·ℓ_P² → 0); **C-eff out** (sup|R|ℓ² ≥ 3 for −1 ≤ δ < 0, since a0 < √(δ_ps−δ) ℓ); **C-stab**: untuned and Milne-ended, the homogeneous scalar mode is oscillatory for δ<0, so it passes at the FRW level; inhomogeneous stability OPEN; **C-ac in** (both ends approach flat Milne); **GO-§III out** (sub-Planckian curvature needs β_A ≳ 0.1–0.5, a large coefficient).
## 2. Script (math_python, run exactly as printed, 27 s; deleted from /tmp afterwards)
```python
import sympy as sp, mpmath as mp, math
t,k,dl,c=sp.symbols('t k delta c');a=sp.Function('a')(t);a1,a2,a3=[sp.diff(a,t,i) for i in (1,2,3)];S=sp.simplify
# FRW identities in cosmic time (derived in frw.md sec.1 for general k, units 8 pi G beta_A = 1): X=H^2+k/a^2, R=6(a''/a+X), Y=(H R'+X R-R^2/12)/3; 00 eq: X-X^2-delta*Y=c/a^4
H=a1/a;X=H**2+k/a**2;R=6*(a2/a+X);Y=(H*sp.diff(R,t)+X*R-R**2/12)/3;E=X-X**2-dl*Y-c/a**4
s0,s1,s2,s3=sp.symbols('A s1 q s3');Es=(E*a**4).subs(a3,s3).subs(a2,s2).subs(a1,s1).subs(a,s0);print('static (a=const): (8piG/3) rho_q a^4 =',S(Es.subs({s1:0,s2:0,s3:0})+s0**2*k+c),'-> (1+delta)k^2 | bounce a\'\'(0)^2 at k=-1:',S(sp.solve(sp.expand(Es.subs({s1:0,k:-1})),s2)[0]**2))
cc=sp.Symbol('C',positive=True);ar=sp.sqrt(t**2+cc);Xr=(sp.diff(ar,t)**2-1)/ar**2;Rr=S(6*(sp.diff(ar,t,2)/ar+Xr));Rkk=S(-2*(sp.diff(sp.diff(ar,t)/ar,t)+1/ar**2)/ar**2)
print('reduced order, a=sqrt(t^2+|c|): X+|c|/a^4 =',S(Xr+cc/ar**4),'| R =',Rr,'| R_kk =',sp.factor(Rkk),'| F =',sp.integrate(S(Rkk*ar),(t,-sp.oo,sp.oo)))
I=lambda f:mp.quad(f,[0,1,5,40]);pi=mp.pi          # thermal energy a^4 rho on R x H^3 at T=1/2pi (densities of states w^2, w^2+1/4, w^2+1) over 3(alpha_ps+beta_A)
print('thermal(T=1/2pi)/[3(alpha_ps+beta)]: scalar %s Dirac %s Maxwell %s'%(mp.nstr(I(lambda w:w**3/(mp.e**(2*pi*w)-1))/(2*pi**2)*2880*pi**2/6,10),mp.nstr(I(lambda w:w*(w*w+0.25)/(mp.e**(2*pi*w)+1))*2/pi**2*2880*pi**2/51,10),mp.nstr(I(lambda w:w*(w*w+1)/(mp.e**(2*pi*w)-1))/pi**2*2880*pi**2/132,10)))
A=[[],[1/5],[3/40,9/40],[44/45,-56/15,32/9],[19372/6561,-25360/2187,64448/6561,-212/729],[9017/3168,-355/33,46732/5247,49/176,-5103/18656],[35/384,0,500/1113,125/192,-2187/6784,11/84]]
B4=[5179/57600,0,7571/16695,393/640,-92097/339200,187/2100,1/40]
def rk45(f,y,t1,tol,stop,h=1e-3):                    # Dormand-Prince 5(4), adaptive (same integrator as frw.md, cosmic time)
    tt=0.0;n=len(y)
    while tt<t1:
        h=min(h,t1-tt);K=[f(y)]
        for i in range(1,7):K.append(f([y[j]+h*sum(A[i][m]*K[m][j] for m in range(i)) for j in range(n)]))
        y5=[y[j]+h*sum(A[6][m]*K[m][j] for m in range(6)) for j in range(n)]
        e=max(abs(h*sum(((A[6]+[0])[m]-B4[m])*K[m][j] for m in range(7)))/(tol*(1+abs(y[j]))) for j in range(n))
        if e<=1:
            tt+=h;y=y5
            if stop(y):break
        h*=min(4,max(.1,.9*(e+1e-99)**-.2))
    return y
def half(d,cr,a0,S0=0.0,amax=400.0,tol=1e-11,kk=-1):  # y=(a,a',R,R',F=int R_kk dl,W=int (k/a^2-H^2)/a dt); evolution by the trace equation only
    q=(a0*a0+1+d+cr)/(d*a0*a0)
    if q<0:return None
    def f(y):
        a,v,R,P=y[:4];ad=a*R/6-(v*v+kk)/a;Hh=v/a
        return [v,ad,P,-3*Hh*P+(R-12*ad*(v*v+kk)/a**3)/d,-2*(ad/a-Hh*Hh-kk/a**2)/a,(kk/a**2-Hh*Hh)/a,1/a]
    M=[0.0,0.0,9.0,9.0]                              # max relative 00-constraint residual, max|R|, min F_eff, min a
    def stop(y):
        a,v,R,P=y[:4];Hh=v/a;Xv=Hh*Hh+kk/a**2;r=Xv-Xv*Xv-d*(Hh*P+Xv*R-R*R/12)/3-cr/a**4
        M[0]=max(M[0],abs(r)/max(Hh*Hh+1/a**2,Xv*Xv));M[1]=max(M[1],abs(R));M[2]=min(M[2],1-2*Xv-d*R/3);M[3]=min(M[3],a);return a>amax or a<0.02 or abs(R)>1e6
    y=rk45(f,[a0,0.0,6*(math.sqrt(q)/a0-1/a0**2),S0,0.0,0.0,0.0],1e5,tol,stop);return y,M
def full(d,dps,a0,S0=0.0,**kw):                      # ground state of R x H^3: cr=-(1+delta_ps); both time directions
    hs=[half(d,-(1+dps),a0,s*S0,**kw) for s in (1,-1)]
    if hs[0] is None:return None
    ok=all(y[0]>kw.get('amax',400.0) and 0.5<y[1]<1.5 for y,M in hs)   # Milne-like end: a past the cut with adot ~ 1
    return ok,sum(y[4] for y,M in hs),2*sum(y[5] for y,M in hs)-2*sum(y[1]/y[0]**2 for y,M in hs),max(M[0] for y,M in hs),max(M[1] for y,M in hs),min(M[2] for y,M in hs),min(M[3] for y,M in hs),sum(y[6] for y,M in hs),max(abs(y[2]) for y,M in hs),[y[1] for y,M in hs]
for lab,d,dps,a0,S0 in (('V1 Dirac',-0.5,6/11,0.6,0),('V2 Dirac',-1.0,6/11,1.0,0),('V3 Maxwell',-0.5,-9/31,0.4,0),('own scalar',-0.25,1.0,0.8,0),('own Dirac asym',-0.1,6/11,0.5,3.0),('own Dirac+Maxwell',-0.6,-12/73,0.5,0)):
    for am,tol in ((400.0,1e-11),(2000.0,1e-9)):
        r=full(d,dps,a0,S0,amax=am,tol=tol);print('%s d=%g dps=%.4f a0=%g S0=%g cut=%g: Milne|Milne=%s F=%.6f lemma=%.6f res=%.1e maxR=%.3f minFeff=%.3f min_a=%.3f eta_span=%.3f |R_end|=%.1e adot_end=(%.3f,%.3f)'%((lab,d,dps,a0,S0,am)+r[:9]+tuple(r[9])))
for d in (-1.0,-0.5,-0.25,-0.1):                     # openness: Dirac content, 4 radii x 5 values of R'(0)
    rs=[full(d,6/11,fr*math.sqrt(6/11-d),S0,amax=200.0,tol=1e-9) for fr in (0.2,0.5,0.8,0.95) for S0 in (0,1.0,-1.0,10.0,-10.0)];ok=[r for r in rs if r[0]]
    print('scan Dirac d=%g: %d of 20 Milne|Milne; F in [%.2f,%.2f]; F_eff>0 throughout in %d; min F_eff: all %.3f, |S0|<=1 %.3f; min a %.3f'%(d,len(ok),min(r[1] for r in ok),max(r[1] for r in ok),sum(r[5]>0 for r in ok),min(r[5] for r in ok),min(r[5] for r,S0 in zip(rs,[0,1,-1,10,-10]*4) if r[0] and abs(S0)<=1),min(r[6] for r in ok)))
print('no counterterm (d=dps): Maxwell',full(-9/31,-9/31,0.3),' Dirac+Maxwell',full(-12/73,-12/73,0.3))
```
## 3. Output
```
static (a=const): (8piG/3) rho_q a^4 = k*(2*A**2 - delta*k - k) -> (1+delta)k^2 | bounce a''(0)^2 at k=-1: (A**2 + c + delta + 1)/(A**2*delta)
reduced order, a=sqrt(t^2+|c|): X+|c|/a^4 = 0 | R = 0 | R_kk = -4*C/(C + t**2)**3 | F = -16/(3*C)
thermal(T=1/2pi)/[3(alpha_ps+beta)]: scalar 1.0 Dirac 1.0 Maxwell 1.0
V1 Dirac d=-0.5 dps=0.5455 a0=0.6 S0=0 cut=400: Milne|Milne=True F=-20.246262 lemma=-20.246262 res=8.3e-11 maxR=12.930 minFeff=0.880 min_a=0.600 eta_span=16.430 |R_end|=1.3e-04 adot_end=(1.032,1.032)
V1 Dirac d=-0.5 dps=0.5455 a0=0.6 S0=0 cut=2000: Milne|Milne=True F=-20.246261 lemma=-20.246261 res=1.5e-08 maxR=12.929 minFeff=0.880 min_a=0.600 eta_span=19.648 |R_end|=3.2e-05 adot_end=(1.013,1.013)
V2 Dirac d=-1 dps=0.5455 a0=1 S0=0 cut=400: Milne|Milne=True F=-6.659406 lemma=-6.659406 res=6.9e-11 maxR=3.073 minFeff=0.819 min_a=1.000 eta_span=14.884 |R_end|=2.3e-04 adot_end=(0.967,0.967)
V2 Dirac d=-1 dps=0.5455 a0=1 S0=0 cut=2000: Milne|Milne=True F=-6.659407 lemma=-6.659407 res=1.2e-08 maxR=3.073 minFeff=0.819 min_a=1.000 eta_span=18.102 |R_end|=4.2e-05 adot_end=(1.009,1.009)
V3 Maxwell d=-0.5 dps=-0.2903 a0=0.4 S0=0 cut=400: Milne|Milne=True F=-82.496712 lemma=-82.496712 res=1.0e-11 maxR=35.282 minFeff=0.989 min_a=0.400 eta_span=22.600 |R_end|=8.8e-05 adot_end=(0.999,0.999)
V3 Maxwell d=-0.5 dps=-0.2903 a0=0.4 S0=0 cut=2000: Milne|Milne=True F=-82.496712 lemma=-82.496712 res=1.7e-09 maxR=35.282 minFeff=0.989 min_a=0.400 eta_span=25.819 |R_end|=3.3e-06 adot_end=(0.998,0.998)
own scalar d=-0.25 dps=1.0000 a0=0.8 S0=0 cut=400: Milne|Milne=True F=-10.219983 lemma=-10.219983 res=7.8e-11 maxR=10.070 minFeff=0.869 min_a=0.800 eta_span=15.144 |R_end|=3.1e-04 adot_end=(0.980,0.980)
own scalar d=-0.25 dps=1.0000 a0=0.8 S0=0 cut=2000: Milne|Milne=True F=-10.219983 lemma=-10.219983 res=1.4e-08 maxR=10.070 minFeff=0.869 min_a=0.800 eta_span=18.362 |R_end|=5.4e-05 adot_end=(1.005,1.005)
own Dirac asym d=-0.1 dps=0.5455 a0=0.5 S0=3 cut=400: Milne|Milne=True F=-35.457893 lemma=-35.457893 res=1.2e-10 maxR=45.831 minFeff=0.835 min_a=0.500 eta_span=18.137 |R_end|=8.1e-04 adot_end=(1.017,1.020)
own Dirac asym d=-0.1 dps=0.5455 a0=0.5 S0=3 cut=2000: Milne|Milne=True F=-35.457892 lemma=-35.457892 res=2.4e-08 maxR=45.831 minFeff=0.835 min_a=0.500 eta_span=21.356 |R_end|=5.7e-05 adot_end=(1.009,1.009)
own Dirac+Maxwell d=-0.6 dps=-0.1644 a0=0.5 S0=0 cut=400: Milne|Milne=True F=-40.526016 lemma=-40.526016 res=5.0e-11 maxR=20.636 minFeff=0.947 min_a=0.500 eta_span=19.734 |R_end|=3.3e-04 adot_end=(1.014,1.014)
own Dirac+Maxwell d=-0.6 dps=-0.1644 a0=0.5 S0=0 cut=2000: Milne|Milne=True F=-40.526016 lemma=-40.526016 res=8.8e-09 maxR=20.636 minFeff=0.947 min_a=0.500 eta_span=22.953 |R_end|=2.7e-05 adot_end=(1.007,1.007)
scan Dirac d=-1: 18 of 20 Milne|Milne; F in [-152.55,-5.22]; F_eff>0 throughout in 6; min F_eff: all -7.412, |S0|<=1 -7.131; min a 0.249
scan Dirac d=-0.5: 20 of 20 Milne|Milne; F in [-298.51,-7.85]; F_eff>0 throughout in 15; min F_eff: all -1.938, |S0|<=1 -1.914; min a 0.204
scan Dirac d=-0.25: 20 of 20 Milne|Milne; F in [-505.37,-10.55]; F_eff>0 throughout in 20; min F_eff: all 0.415, |S0|<=1 0.425; min a 0.178
scan Dirac d=-0.1: 20 of 20 Milne|Milne; F in [-794.56,-13.40]; F_eff>0 throughout in 20; min F_eff: all 0.168, |S0|<=1 0.170; min a 0.161
no counterterm (d=dps): Maxwell None  Dirac+Maxwell None
```
Family K-prime: counterexample to S1 confirmed — exact numerical solutions (three quoted cases reproduced to all digits, three own cases), null-complete, inextendible with no horizon, achronal, F < 0, open in the data; it needs δ < min(0, δ_ps), i.e. an R² shift below the point-splitting value (Dirac-only content: any δ < 0), and "F_eff > 0 throughout" holds on an open sub-family, not on all of it; check (ii) is at INFERENCE level (ground state of ℝ×H³, coefficient c for Dirac); admissible under: C-N, C-ac, and C-stab at the homogeneous level; not admissible under C-ro, C-eff, GO-§III.
