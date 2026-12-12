# P05 — second correctness review | signed radial trace obstruction

**Agent verdict: accept the reduced theorem and the hand reduction; hold submission.** The draft has not changed since the first report. The sign sentence in §1 needs a quantifier. I find no counterexample to (1); I do find one to extending its **sign** to arbitrary additional $R^2$ coefficients. The trace-law exclusion is narrower than a source theorem. No priority assessment or human sign-off.

## Evidence and boundary (R1, S05a, S12b)

| Evidence inspected | SHA-256 |
|---|---|
| `radial-trace-obstruction.md`, §§1–6 | `8156af88ce9a9f5b93d3adea8cd3639cef8414f34d375d12591050b3c8e31f70` |
| `radial-trace-obstruction.review.md` | `34a5e61b386fcbe2eb9c4e36649cfbb6bdbb8d9efc0213832823fec25b7a3de0` |
| `DISCOVERIES.md`, snapshot (especially lines 40–76, 85, 170–172, 209) | `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a` |
| `Challenge.lean`, 91 lines | `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd` |
| `src/Main.lean`, 280 lines | `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab` |

**Internal-only, not publicly replayable on the evidence inspected.** Read-only `proof_status`, `alcubierre-mode-trace`: removed numeric line prefixes, restored LF, recomputed both hashes; intact challenge, identical pre-theorem definitions and identical theorem type `WarpSource.subvacuum_and_source_obstruction` (Challenge 75–88, Main 260–273). Ledger order, UTC 2026-12-11: project 23:38:52 → partial attempts 144/145 → counterexample search 146 (`strategy_refuted`, not a disproof) → proved 147 at 23:42:16 (errors/sorries 0/0; `propext`, `Classical.choice`, `Quot.sound`) → plain 114 finished 23:43:40, accepted/0, nanoda and lean-default, hashes above. `sorry` warning at Challenge 75, not Main. No new proof run. The subsequent draft and first report concern the same bytes as this review, not successive fixes.

`leanprover/lean4:v4.35.0`; `lakefile.toml` 9–12 **requests** Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Receipt warns the manifest revision changed; `lake-manifest.json` and `comparator.json` inaccessible via status. Resolved pins, comparator build/config and historical environment unchecked. [Reviewed public tree](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e) and [current papers](https://github.com/benbromhead/alcubierre_metric/tree/main/research/papers) / [wall materials](https://github.com/benbromhead/alcubierre_metric/tree/main/research/alcubierre) do not establish a release of the exact project; recursive tree and path history API returned 403. **R1 open:** publish challenge first, solution and all build inputs including `Statements`, reconciled lock, comparator version/config, commands and dated receipts against immutable revisions; distinguish a new replay from 114.

Challenge 10, 15–34, 38–73 match the mode, two-sided jet conditions at every $s\ge0$, two real block equations and scalar inputs, including all factors in (2)–(4). Main 76–122, 132–162, 165–190, 192–210, 214–257 prove the flux/scalar lemmas, plateau existence, phase signs and positive integral, interval witness, then signed difference. The theorem type does not assert a particular smooth formula, exact integral value, metric interpretation, state, tensor classification or physical trace law.

## Correctness and dispositions

1. **R15a open (§1).** Write “for each coefficient choice, at its witness $\operatorname{sgn}(\delta_sD)=\operatorname{sgn}c$.” For $b=s/(1+s)$ at 1 the difference is $(2c-27h)/48$; changing $c=1$ to $-1$ at $h=1$ leaves both negative. A scalar drop need not witness (1). With $c=e=h=0$ affine cancellation works; a free quadratic term defeats even $c\ne0$. Flat plateaus defeat a strict every-sphere reading.
2. **S05a partial (§2).** Independent exact coordinate calculation attached, not a Lean certificate. It differentiates in all three directions before taking a meridian; time-index signs, the transverse Hessian at $z=0$, and the spatial divergence for $\det g=-1$ matter. No defect in (2)–(4), the density or block. Public replay remains open under R1.
3. **S05b open (§§1,3,5).** Put $v_2=\cos^2\theta$, $F_0=b^2 A'$, $T=bq$. Then $[v_2^2]D=s^2[16cT^2/3-4hF_0']=2\delta_sD$. This projects out Euler and arbitrary affine terms, not a positivity claim for the full Lorentzian Weyl square. If $A\ge0$, $(bp)'=A/8+p^2/4$ and both endpoint values of $bp$ force $p=0$ by monotonicity, contradicting the tail. Thus $T<0$ somewhere. Failure of (1) forces $(chF_0)'\ge4c^2T^2/3$, impossible by the same endpoint argument. Neither continuity of $k$ nor integration of it is used. The radius may depend on $h/c$, not on $m,n,e$. Limit the corollary below to constant-speed stationary unit-lapse radial shifts along one axis, with this wall regularity and endpoints.
4. **S05c open in draft; independent analysis below.** Distinguish signed inequality from mere noncancellation, and a literal extra scalar term from varying a gravitational action.
5. **S05d substantially met (§4); minor separation remains.** The changing interval gives one squared radius $r$ with nonzero MVT slope, equatorial $-rp^2<-ap^2$, but the eigenvector contradiction $2p(t^2+\ell^2)=0$ is axial. Neither is the angular witness. The two phase signs hold near the same phase, with the second mode shifted by $\pi$; integration gives the stated positive mean times $2\pi$. Put the mode in its own appendix or subheading and keep the frozen conjunction unchanged.

### S05c — additional calculations, not in 114

Use $\gamma$ for the requested $g$ to avoid the metric. For $D_\gamma=D+\gamma R^2$ the new coefficient in $u$ of degree two is
$$K=16cT^2/3+\gamma A^2-4hF_0'.$$
For $c\gamma\ge0$ the added contribution to $c\delta_sD$ is nonnegative at the original witness. For $h=0$ **any** $\gamma$ works: $|b|^{3/4}|p|$ has a positive interior maximum (both limits zero and $bp$ not identically zero), where differentiation gives $A=0$ and $T=-3p^2/4\ne0$.

**Opposite sign, $h\ne0$: signed extension false in general.** Take $c=1,h=-1$, $b_0=s/(1+s)$, $t=3/8$. Perturb to $b=b_0-(s-t)^4\chi((s-t)/\epsilon)$, where $\chi$ is smooth, supported in $(-1,1)$ and one near zero. Extend smoothly through zero as in §3. Originally $A=(6-16s)/(1+s)^4$ has one simple positive zero $t$. For small $\epsilon$, it still has exactly that zero (unchanged jets through order three at $t$, perturbation $O(\epsilon)$ in $C^3$, strictly decreasing $A$ on a fixed neighborhood). Only $k(t)$ drops by 24, shifting $F_0'(t)$ by $-192b(t)^3$. Then $K_0:=16T^2/3+4F_0'$ at $t$ is $-2735573760/214358881$. Outside the bump $F_0'=(-192s^3+344s^2-80s)/(1+s)^8$ and $T=-2s/(1+s)^4$, so $K_0<0$ eventually. On the remaining compact set outside a neighborhood where $K_0<0$, $A^2$ is bounded away from zero. A sufficiently negative constant $\gamma$ therefore gives $K<0$ everywhere. This defeats the **sign**, not the exclusion.

**Further hand argument for exclusion only.** If $h\ne0$ and $K\equiv0$, then on a far tail $|b|$ is bounded above and away from zero and $|F_0'|\le C(q^2+p^4)$. On $[S,\infty)$ write $M=\sup|q|$, $d=\sup|b-L|$. If $M>0$, the forward Taylor bound $|p|\le 2d/r+Mr/2$ with $r=2\sqrt{d/M}$ yields $\sup|p|\le 2\sqrt{dM}$. Hence $|A|=O(M)$ and $|F_0'|=O(M^2)$ uniformly for large $S$. On each forward interval of length $M^{-1/2}$ the MVT gives a point with $|A'|=O(M^{3/2})$; transport $F_0$ back with its derivative bound. Thus $|A'|$, then $|j|$, are $O(M^{3/2})$ throughout the tail. Starting where $|q|=M$ (attained by decay), $q$ retains its sign and at least half its magnitude for length $\delta/\sqrt M$ with fixed small $\delta>0$. This changes $p$ by at least $\delta\sqrt M/2$, contradicting $d\to0$. Thus $q=0$ on a tail and $b=L$ there. Since the $k$ coefficient of $K$ is $-32hb^3$, the equation is a smooth first-order system in $(b,p,q,j)$ near $(L,0,0,0)$; uniqueness continues the constant solution back to zero, impossible. This is not a classification of nonconformal matter. Independently recheck before inclusion.

### Scope, scales and other requests

- **R2 open; S05b proposed dictionary.** With $c_{\rm light}=1$, $\kappa=8\pi G_N$, $\ell_P^2=\hbar G_N$, trace $G_{ab}+\Lambda g_{ab}=\kappa(T^Q_{ab}+T^{\rm add}_{ab})$ to get $R-4\Lambda+\kappa\operatorname{tr}(T^Q+T^{\rm add})=0$. In the convention $\operatorname{tr}T^Q=\hbar(w C^2-a_E E_4+d_B\Box R)/(4\pi)^2$, $(c,e,h)=\ell_P^2(w,-a_E,d_B)/(2\pi)$, $120w=N_s+6N_D+12N_v$, $360a_E=N_s+11N_D+62N_v$ for ordinary free conformal real scalars, Dirac fields and vectors [1,2]. Take $d_B$ arbitrary including finite scheme shift ($+12\alpha$ in [2]'s trace convention, same overall normalization). Absorb $-4\Lambda$ and affine extra trace into $m+nu$. This is conditional on that trace prescription holding pointwise, not its derivation on rough walls. No threshold beyond net $c\ne0$ (one scalar: $c/\ell_P^2=1/(240\pi)$); no effective kinetic coupling function is specified. Add this regime and exact rather than perturbative scope to the abstract.
- **R3–4, R6 not the FRW questions here.** For either smooth example scaled by $s\mapsto s/W^2$, orthonormal curvature and its first two covariant derivatives have finite sup component norms scaling as $W^{-2-i}$, $i=0,1,2$ (compact transition or bounded rational jets with spatial falloff). Thus simultaneous absolute smallness and derivative-to-global-amplitude smallness on any fixed coefficient scale do not remove the obstruction. No pointwise relative bound at zeros: even the compact profile's nonzero curvature cannot satisfy a bounded logarithmic variation rate into a flat plateau. At $s=3W^2/2$ the $-2$ transition has $b=-1,p=-4/W^2,q=0$, yielding axial $R=208/W^2$ and equatorial $G_{00}=-24/W^2$; **values, not extrema**. The wall conditions alone do not imply curvature decay: $1-\sin(s)/s$ gives axial $R=8\sin s+o(1)$.
- On the natural full $\mathbb R^4$ chart, bounded shift and $|d\mathbf x/dt-b\hat x|\le1$ give Cauchy slices, not completeness. For the $-2$ transition, at $x=\sqrt{3/2}W,y=z=0$ the null orbit $K_t=\partial_t$ has $\nabla_{K_t}K_t=b_x K_t$, $b_x<0$, hence finite future affine length $\propto\int^\infty e^{b_x t}dt$. It is achronal: timelike crossings of this entire fixed-$x$ plane require $dx/dt<0$ since $b\le-1$ there. $R_{K_tK_t}=4p\ne0$ blows up after affine rescaling, excluding a regular $C^2$ geodesic continuation there, not proving spacetime inextendibility. For the rational profile $|b|<1$, conserved $E=-g(\partial_t,\dot x)$ obeys $E^2=\dot x_{\rm axial}^2+(1-b^2)(|\dot x_\perp|^2-g(\dot x,\dot x))$; $(1-b^2)^{-1}=O(1+s)$ gives at most linear spatial speed growth, then bounded $\dot t$ on finite affine intervals and geodesic continuation. No completeness premise in (1); cutting to a plateau removes the wall hypotheses.
- **R5 partial.** For either wall (indeed every wall) $G(e_0\pm e_1,e_0\pm e_1)=\pm4p$ at a changing axial point. Thus total $G/\kappa$ fails NEC, WEC, DEC and SEC globally (null limit for SEC); flat interiors saturate the non-strict inequalities. All four for $T^Q$ and the residual tensor $G-\kappa T^Q$ are undetermined by the scalar prescription. $D$ and the mode function are not tensors. Do not infer realized matter.
- **R7, S10a–b, S11a–b:** FRW synthesis and cosmology literature not applicable; no reliance on those comparisons. **R9, S10c:** distinct title and separate wall theorem appropriate, not yet a reproducible formal method. **S12a–c, R8:** this is the correctness calculation only; require an independent physics calculation on these same bytes, dated rechecks of changes, and human QFT-on-curved-spacetime specialist review before submission.

## Primary comparisons and minor requests (all R15b–e still open in draft)

[1] [Duff (21)–(25), (30)–(31) and following text](https://arxiv.org/pdf/hep-th/9308075): $F=C^2,G=E_4$, no external gauge invariant here; Dirac rather than Weyl counts. [2] [Asorey–Gorbar–Shapiro PDF (6)–(15)](https://arxiv.org/pdf/hep-th/0307187): their $a,c$ multiply Weyl, Euler respectively; finite action $R^2$ changes the derivative term, **not** the literal $\gamma R^2$ in S05c.

[3] **R15b.** [Alcubierre (6)–(8)](https://arxiv.org/pdf/gr-qc/0009013) gives the stated comoving shift at constant velocity. Cite [Rodal, GRG 55, 134 (2023)](https://link.springer.com/article/10.1007/s10714-023-03182-9); equation check on [v1 (3), (9)–(12), (16), (21)–(23)](https://arxiv.org/html/2512.20738v1#S6), not assumed identical journal numbering. $f_{ti}=-v f_{Xi}$ yields $v(vf f_{Xi}+f_{ti})=bb_{xi}$; $G,r_1,I$ correspond to $-R,J-R^2/4,C^2$. The $h=0$ projection follows readily; the arbitrary-$h$ flux argument is the distinction. [Varieschi–Burstein (3)–(9)](https://arxiv.org/pdf/1208.3706) vary the Weyl action to a Bach tensor, not this trace equation.

[4] **R15c.** [Lobo–Visser (11)–(12), (A11)–(A14)](https://arxiv.org/pdf/gr-qc/0406083) reproduce the equatorial density and axial $2p$ after axis relabeling and restoring $8\pi G_N$. Retain [Rodal §4.2, Fig. 6a,c and axial-cut discussion](https://arxiv.org/pdf/2512.18008v1) as an example, not a theorem at $p=0$. [Martín-Moruno–Visser §3.5 (3.40)–(3.44), (3.50)–(3.53)](https://arxiv.org/pdf/2102.13551) start with circular blocks. For Killing duals $K=(b^2-1)dt-b\,dx$, $Z=\varrho^2d\phi$, $K\wedge Z\wedge dK=2\varrho^3(1+b^2)p\,dt\wedge d\phi\wedge d\varrho\wedge dx$, nonzero arbitrarily near the changing axis. The assumed block form would give zero there.

[5] **R15d.** [Hiscock (17)–(24)](https://arxiv.org/pdf/gr-qc/9707024): stationary asymptotically empty 2D state, regular-frame horizon test in (23)–(24), not just (21)–(22). [Finazzi–Liberati–Barceló §IV B (82)–(83)](https://arxiv.org/pdf/0904.0141): dynamical 1+1 white-horizon growing term, not a four-dimensional local angular constraint.

[6] **R15e / new P05-M1 (normalization).** [Kuo–Ford PDF (2.12)–(2.16)](https://arxiv.org/pdf/gr-qc/9304008), [HTML (14)–(18)](https://arxiv.org/html/gr-qc/9304008v1#S2.E18): real $\epsilon=a/\sqrt2$, $2\theta_{KF}=\theta-\varphi$ by phase choice. Substitution into the intermediate bilinear line gives $2\mathcal K_{00}\epsilon(2\epsilon-\sqrt2\cos 2\theta_{KF})/(1+\epsilon^2)$, with $2\mathcal K_{00}=\omega/V$. The displayed last line in that version instead has $\mathcal K_{00}$, half that normalization. Cite the phase dependence, derive the prefactor independently if using the Lean comment's units, and check the version before any stronger claim. No issue with the frozen scalar definition.

**New P05-M2 (editorial).** Adopt a single notation table and numbered bibliography: reserve $s,u$ for squared lengths, $v_2$ for the angular fraction, $a,d$ for interval endpoints, a different amplitude and phase variable for the mode, and distinct names for §2's $M$ and §4's mode. Distinguish $G_{ab}$ from $G_N$ and $\gamma$ from the metric.

## Attached exact calculation

Executed in isolated Python 3.12.3, standard library only. Reproduce by feeding the block to `python3 -` with assertions enabled. Independent starting data: §1 stationary metric and inverse, $-+++$, radial chain rule on commuting formal jets. `H` is the lowered Christoffel symbol; transform each curvature slot to the orthonormal frame before contractions. `top` takes the quartic spatial part at $z=0$, replacing $y^2=s-u$ and retaining $u^2$. The final two probes use the unperturbed jet at 1 and the modified jet at $3/8$. Exact polynomial checks, not a Lean certificate, a proof of the endpoint argument or numerical extremization.

```python
from itertools import product
from fractions import Fraction as Q
class Poly(dict):
    def __add__(self,v):
        r=self.copy()
        for m,a in poly(v).items(): r[m]=r.get(m,0)+a
        return Poly((m,a) for m,a in r.items() if a)
    __radd__=__add__
    def __mul__(self,v):
        r=Poly()
        for m,a in self.items():
            for n,d in poly(v).items():
                t=''.join(sorted(m+n)); r[t]=r.get(t,0)+a*d
        return r+0
    __rmul__=__mul__
    def __neg__(self): return self*(-1)
    def __sub__(self,v): return self+(-v)
    def __rsub__(self,v): return (-self)+v
    def __pow__(self,n): return self*self**(n-1) if n else poly(1)
def poly(v): return v if isinstance(v,Poly) else Poly({'':v}) if v else Poly()
x,y,z,b,p,q,j,k=[Poly({v:1}) for v in 'xyzbpqjk']
N=range(4); pairs=list(product(N,repeat=2)); quad=list(product(N,repeat=4))
def D(i,f):
    r=Poly()
    if not i: return r
    for m,a in poly(f).items():
        for h,v in enumerate(m):
            assert v!='k'
            d=int('txyz'[i]==v) if v in 'xyz' else 2*[0,x,y,z][i]*[p,q,j,k]['bpqj'.index(v)]
            r+=Poly({m[:h]+m[h+1:]:a})*d
    return r
g=[[b*b-1,-b,0,0],[-b,1,0,0],[0,0,1,0],[0,0,0,1]]
inv=[[-1,-b,0,0],[-b,1-b*b,0,0],g[2],g[3]]
H={(a,i,l):Q(1,2)*(D(i,g[a][l])+D(l,g[a][i])-D(a,g[i][l])) for a,i,l in product(N,repeat=3)}
Riem={}
for a,d,i,l in quad:
    Riem[a,d,i,l]=D(i,H[a,l,d])-D(l,H[a,i,d])+sum(inv[m][n]*(H[m,a,l]*H[n,i,d]-H[m,a,i]*H[n,l,d]) for m,n in pairs if inv[m][n])
for h in N:
    for t in quad:
        if t[h]==0: Riem[t]+=b*Riem[t[:h]+(1,)+t[h+1:]]
e=[-1,1,1,1]
Ric={(i,l):sum(e[a]*Riem[a,i,a,l] for a in N) for i,l in pairs}
R=sum(e[i]*Ric[i,i] for i in N)
I=sum(e[a]*e[d]*e[i]*e[l]*Riem[a,d,i,l]**2 for a,d,i,l in quad)
J=sum(e[i]*e[l]*Ric[i,l]**2 for i,l in pairs)
B=sum(D(i,inv[i][l]*D(l,R)) for i,l in pairs)
u=x*x; w=y*y+z*z; s=u+w; P=p*p; T=b*q; F=b*p+2*(T+P)*u
A=8*T+6*P; Ap=8*b*j+20*p*q; App=8*b*k+28*p*j+20*q*q
Up=6*P+4*T+4*s*p*q; Upp=20*p*q+4*b*j+4*s*(q*q+p*j); V=Up+A+u*Ap
M=4*u*w*((T+2*P)**2-q*q)
assert R==4*F+2*P*w
assert I==4*((-2*F+P*w)**2+10*P*P*w*w+2*(M-(p+2*q*w)**2-P))
assert J==4*(F+P*w)**2+4*(F-P*w)**2+4*P*P*w*w+2*(M-4*(p+q*w)**2)
assert B==4*s*(Upp+u*App)+6*(Up+u*Ap)+8*u*Ap+2*A-8*b*p*u*V-b*b*(2*V+4*u*(Upp+2*Ap+u*App))
assert Ric[0,0]+Q(1,2)*R==-P*w and Ric[1,1]-Q(1,2)*R==-3*P*w
assert Ric[0,1]==2*(p+q*w)
assert all('y' in m or 'z' in m for i in (0,1) for l in (2,3) for m in Ric[i,l])
def top(f):
    r=Poly()
    for m,a in f.items():
        if 'z' in m: continue
        i,l=m.count('x'),m.count('y'); assert i%2==l%2==0 and i+l<=4
        if i+l==4: r+=Poly({m[:-4]:a*(-1)**(l//2)})
    return r
assert top(I-2*J+Q(1,3)*R**2)==Q(16,3)*T*T and not top(I-4*J+R**2)
assert top(B)==-4*(2*b*p*Ap+b*b*App)
print('R I J B terms:',*(len(f) for f in (R,I,J,B)), 'all identities OK')

from fractions import Fraction as Q
for t in [Q(1),Q(3,8)]:
    b=t/(1+t); p=(1+t)**-2; q=-2*(1+t)**-3; j=6*(1+t)**-4
    k=-24*(1+t)**-5-(24 if t==Q(3,8) else 0)
    A=8*b*q+6*p*p; Fp=2*b*p*(8*b*j+20*p*q)+b*b*(8*b*k+28*p*j+20*q*q)
    def d(c,h): return t*t/2*(Q(16,3)*c*(b*q)**2-4*h*Fp)
    if t==1: print(A,Fp,d(1,1),d(-1,1))
    else: print(A,Fp,2*d(1,-1)/(t*t))
```

Observed output:

```text
R I J B terms: 5 25 23 40 all identities OK
-5/8 9/32 -25/48 -29/48
0 -63316032/19487171 -2735573760/214358881
```
