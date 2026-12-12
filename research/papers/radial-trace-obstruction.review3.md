# P05 — physical-relevance review (agent, independent of correctness review)

**Verdict: HOLD for revision and human QFT-on-curved-spacetime review.** I agree with the first report on the reduced implication, not that editorial changes alone suffice for a physics application. The stationary projection excludes a precise *exact trace equation*, even on smooth weak and slowly varying examples. It does not exclude general sources, show an EFT discrepancy above the truncation error, or construct a quantum stress tensor. No priority inference.

## Evidence and boundary

| Item | SHA-256 |
|---|---|
| `radial-trace-obstruction.md`, §§1–6 | `8156af88ce9a9f5b93d3adea8cd3639cef8414f34d375d12591050b3c8e31f70` |
| `radial-trace-obstruction.review.md`, first agent report | `34a5e61b386fcbe2eb9c4e36649cfbb6bdbb8d9efc0213832823fec25b7a3de0` |
| `DISCOVERIES.md` snapshot, especially lines 42–58, 66–76, 85, 170–172, 209, 405–407 | `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a` |
| `Challenge.lean` | `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd` |
| `src/Main.lean` | `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab` |

**R1 / S05a — open, internal-only, not publicly replayable on this evidence.** Read-only `proof_status`, `alcubierre-mode-trace`: project created 2026-12-11 23:38:52 UTC → partial 144–145, strategy refuted 146 → proved 147 at 23:42:16 (zero errors/sorries; `propext`, `Classical.choice`, `Quot.sound`) → plain 114 accepted, exit 0, `nanoda` and `lean-default`, finished 23:43:40. I reconstructed both complete files from numbered lines plus final LF; hashes above, challenge intact. Definitions match, as does the type at Challenge 75–88 / Main 260–273. Lines 15–29 use ordinary derivatives through zero, no decay of the fourth derivative; 33–73 assume block, density, invariant and wave formulas. The root includes mode neighborhoods and positive integral (not its exact value), plateau existence, interval slope consequences, scalar drop, then the coefficient-dependent existential sign. Neither metric nor matter is formalized. The `sorry` warning is for Challenge. No rerun.

Toolchain `leanprover/lean4:v4.35.0`; lakefile requests Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, **not** proof of resolution: receipt warns of stale manifest. Status denied `lake-manifest.json` and `comparator.json`. The [public recursive tree at 09bb91e](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/09bb91e?recursive=1) matches draft and first report by Git blob IDs `3b7ea04b…`, `51c5a587…`, but contains no Lean project. [Current README](https://github.com/benbromhead/alcubierre_metric) warns about replay; HEAD/main recursive queries returned 403. No revised P05 text evidenced; the original six-draft external report is unavailable here, so S items refer to the register, not an independently inspected external report. Publish challenge first, all sources, resolved lock, checker/config versions, receipts and clean replay instructions; preserve old warning and distinguish any new receipt. The attached independent calculation is not such a replay.

## Application and regime

**S05b — partial; R2 — open.** Keep the title's scope in the abstract: four-dimensional, stationary comoving, constant velocity, unit lapse, flat slices, one fixed shift axis, squared-radius wall with both endpoints. [1] permits motion beyond this subclass. For $z_*=\cos^2\theta=u/s$, the exact coefficient of $z_*^2$ is $2\delta_sD=s^2[(16/3)c(bq)^2-4h(b^2A')']$. Only its sign **somewhere** is forced. For a field application require a smooth spacetime, admissible renormalized state (e.g. Hadamard), and the stated trace identity; the pointwise wall jets alone do not justify QFT.

| Notation to keep distinct | Meaning |
|---|---|
| $\kappa=8\pi G_N$, $\ell_P^2=G_N\hbar$ | Light speed one; $\kappa\hbar=8\pi\ell_P^2$ |
| $N_s,N_D,N_v$ | Free massless real conformal scalars ($\xi=1/6$), four-component Dirac fields, Maxwell fields |
| $c,e,h$ | Net trace coefficients of $C^2,E_4,\Box R$, each length squared; $m,n$ have units length to powers $-2,-4$ |
| $\ell,\sigma=s/\ell^2$ | Profile length and dimensionless squared radius; distinguish phase from polar angle and mode amplitude from interval endpoints in §4 |

With $G_{ab}+\Lambda g_{ab}=\kappa(T^Q_{ab}+T^X_{ab})$, tracing and multiplying by $-1$ gives $D=0$ if $\kappa\operatorname{tr}T^X-4\Lambda=m+nu$ and $\kappa\operatorname{tr}T^Q=cC^2+eE_4+h\Box R$. In [2]'s gravitational sector,

$$
(c,e)=\frac{\kappa\hbar}{(4\pi)^2}\left(\frac{N_s+6N_D+12N_v}{120},-\frac{N_s+11N_D+62N_v}{360}\right),\qquad h=\kappa(b''_{\rm MV}-2b'_{\rm MV}/3).
$$

Here the MV coefficients include $\hbar$. With $T_{ab}=-2\delta S/(\sqrt{-g}\,\delta g^{ab})$, adding $+\gamma\int\sqrt{-g}R^2$ on the **matter** side shifts $h$ by $-12\kappa\gamma$ (Weyl variation $-12R\Box\delta\omega$); [3] uses a minus variation against the **covariant** metric, hence its $+12\alpha$ is not a sign to transplant. This ambiguity is not a free $R^2$ trace term. No extra gauge backgrounds, masses or unrestricted angular traces are covered. One scalar gives the minimum nonempty ordinary-field $c=\ell_P^2/(240\pi)$, not a minimum speed or required large coupling; arbitrarily small nonzero net $c$ works mathematically. No effective Newton denominator is specified. An exact solution of this trace model is impossible; a reduced-order or approximate equation needs a separate error comparison.

**R3 (analogue) / new P05-P1 — quantify joint control, not only the sign.** For the §3 rational wall $b=\sigma/(1+\sigma)$ at $\sigma=1$, $h=0$, $\delta_sD=c/(24\ell^4)$. For one scalar and $\ell=10^6\ell_P$ this is $5.53\times10^{-29}\ell_P^{-2}$, not an extremum. At least one sample has $|D|\ge|\delta_sD|/4$. This scale, not a comparison with $R$ alone, matters for omitted angular terms.

A conservative global test: $K_i=\sup\max|\nabla^i\mathrm{Riem}|$ over components in §2's frame, $i=0,1,2$, normalized by $K_0$ rather than a pointwise value at zeros. In length-one coordinates, spatial shift derivatives of orders 1–4 are bounded by $2,10,72,696$ by differentiating $(1+|X|^2)^{-1}$ and using $|X_i|\le\sqrt{1+|X|^2}$. Each curvature entry is bounded by one Hessian plus four gradient products in magnitude (expand §2; factors of $b$ count as at most one); its first two ordinary spatial derivatives are bounded by $232,2648$ including derivatives of $b$. Frame connections are bounded by 2, their spatial derivatives by 10. Thus

$$
1\le\ell^2K_0\le26,\quad \ell^3K_1\le232+32(26)=1064,\quad
\ell^4K_2\le2(232)+2648+16(10\cdot26+2\cdot232)+40(1064)=57256.
$$

The lower bound uses $R_{0313}$ at the center. For $d=\max(\ell_P,\sqrt{|c|},\sqrt{|e|},\sqrt{|h|})=\ell_P$ above, $d^2K_0,dK_1/K_0,d^2K_2/K_0$ are at most $2.6\times10^{-11},0.001064,5.7256\times10^{-8}$. The smooth compact transition of §1 likewise has finite nonzero $K_0$ and finite $K_1,K_2$ at unit scale; dilation gives the same powers of $\ell^{-1}$, hence simultaneous smallness for fixed coefficients. This rescales the plateau endpoints, not the literal frozen witness. Neither test controls pointwise relative derivatives near zeros, all boosts, higher EFT orders or every allowed tail. For instance $1-\sin s/s$ smoothly filled at zero gives $R(s,s)=8\sin s+o(1)$, not curvature decay.

**R5 — partial.** $D$ is a scalar residual. In geometrized units $G-\kappa T^Q$ is a residual tensor, not realized matter; a cosmological term must be allocated explicitly. No state, conserved additional source or full $T^Q$ follows from a trace.

| Tensor on either nontrivial wall | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Geometric total $G/\kappa$ | fails | fails | fails | fails |
| Quantum tensor specified only by trace | unknown | unknown | unknown | unknown |
| Residual tensor without realization | unknown | unknown | unknown | unknown |

On the axis $G(e_0\pm e_1,e_0\pm e_1)=\pm4p$; the negative choice violates NEC somewhere, hence also the others by null limits. Equatorial density is a separate check. Neither the mode scalar nor $D$ has tensor energy conditions.

**R4/R6 (domain analogues) — not the FRW cuts.** On full $\mathbb R^4$, bounded shift gives $|d\mathbf x/dt|\le1+\sup|b|$ and temporal $t$, so finite-time causal endpoints continue and slices are Cauchy. A cut to a flat plateau evades the wall argument but extends to the displayed wall. Global hyperbolicity is not affine completeness:

- For the scaled $-2$ compact example, at $x=\ell\sqrt{3/2},y=z=0$, $b=-1$, $p=-4/\ell^2$. The null Killing orbit $K=\partial_t=e_0+e_1$ there satisfies $\nabla_K K=b_x K$ by the Killing identity. Affine parameter is proportional up to translation to $\exp(b_xt)$, finite at future infinity. No timelike return to that plane: there $dx/dt<b+1\le0$ at every transverse position. The orbit is achronal but incomplete; $\mathrm{Ric}(K,K)=4p\ne0$ diverges **after affine rescaling** at the finite end, excluding a regular $C^2$ continuation of that geodesic, not proving global inextendibility.
- For the rational wall, conserved $E=(1-b^2)\dot t+b\dot x$ and norm $\epsilon$ give $\dot x^2=E^2+(1-b^2)(\epsilon-|\dot{\mathbf x}_\perp|^2)$. Since $(1-b^2)^{-1}\le1+\sigma$, spatial speed grows at most linearly in radius and $\dot t$ stays bounded on finite affine intervals. Smooth ODE continuation gives all-geodesic completeness on this full chart, hence no proper connected smooth isometric extension (a short normal-neighborhood geodesic would exit). No general null-line or ANEC claim. These are analytical checks outside Lean.

## Extensions and prior requests

**S05c — open in manuscript.** Adding $g_R R^2$ adds $cg_R s^2 A^2/2$ to (5); $cg_R\ge0$ preserves the proof. For $r_g=g_R/c<0$ the original positivity argument alone fails. More precisely $4\delta_sD/(2cs^2)$ for the augmented law equals $(16/3)T^2+r_gA^2-4(h/c)(b^2A')'$ with $T=bq$. Since $(bp^3)'=p^4+3Tp^2$,

$$A^2=64T^2+4p^4+32(bp^3)'=100T^2-36(T+p^2/3)^2+40(bp^3)'.$$

Absorb the extra derivative into the vanishing endpoint flux. The second form gives strict positive sign somewhere for $-4/75\le r_g<0$ (at $A<0$ the square is nonzero); the first gives strict **negative** somewhere for $r_g\le-1/12$ (some $p\ne0$). Neither bound settles the intermediate gap by this method, nor asserts a global sign. For $h=0$ even that gap has a positive witness: maximize $|b|^{3/4}|p|$ between zero endpoints; at a positive maximum $A=0$, $T\ne0$. These are hand extensions, not a classification of nonconformal traces. The ledger's evolving parity lead is not a consequence of stationary (4).

**S05d — partial.** §4 already separates conjuncts; move mode, density and block to ancillary results with the frozen root unchanged. Preserve the distinct points and no state-to-wall inference.

1. **R15a open.** §1 sign reversal is at a witness for those coefficients only. At unit scale, $s=1$ in the rational wall gives $(b^2A')'=9/32$, $\delta_1D=(2c-27h)/48$; $h=1,c=\pm1$ gives two negative signs.
2. **R15b open.** Cite [4]'s published date and distinguish HTML from PDF numbering. At constant speed $f_{ti}=-vf_{Xi}$, $vf_i=b_i$, so $v(vff_{Xi}+f_{ti})=bb_{xi}$. Rodal's $G,r_1,I$ are $-R,J-R^2/4,C^2$. His chosen shape does not limit that differentiation algebra. The $h=0$ projection is close to immediate; the derivative flux with arbitrary $h$ is the meaningful comparison. [5] plots invariants; [6] varies a Weyl action to obtain a Bach equation, not this trace. Retain [7]–[8] for density and axial precedent.
3. **R15c open.** [9]'s on-axis type-I computation starts from the circular block (3.40). For cylindrical radius $\rho$, Killing one-forms $K^\flat=(b^2-1)dt-b\,dx$, $Z^\flat=\rho^2d\phi$ give $K^\flat\wedge Z^\flat\wedge dK^\flat=2\rho^3(1+b^2)p\,dt\wedge d\phi\wedge d\rho\wedge dx$. Nonzero arbitrarily near the transition axis violates [10]'s neighborhood condition even at subluminal amplitude.
4. **R15d open.** Extend [11] through (24), not just (22): stationary, asymptotically empty, two dimensions, freely falling divergence at a superluminal horizon. [12] instead treats a dynamical reduced-dimensional white horizon. Neither is this four-dimensional projection.
5. **R15e open / new P05-P2.** Cite [13] for interference, not unexamined absolute normalization. Set $\epsilon=a/\sqrt2$, twice the travelling phase equal to the mode phase up to origin. With $\mathcal K_{00}=\omega/(2V)$ the **intermediate** bilinear expression in (2.16) gives $2\mathcal K_{00}M$, while its displayed final line as rendered gives $\mathcal K_{00}M$. State the normalization independently or compare signs only; the flat minimal stress is not the curved conformal source.

**R7/R9, S10a–c:** separate P05 framing appropriate; do not merge with FRW or advertise a replayable method. Adopt shared notation, numbered references and quantitative abstract; S10b physical dictionary missing. **S11a–b:** cosmological comparisons not invoked by this stationary projection; unchecked here, not closed for the series. **S12a–c / R8:** this is the physics report only. Require a separate same-digest correctness report with independently run calculation, keep the revision chain, settle open requests, and obtain human specialist review before submission. No automated sign-off.

## Primary texts checked

1. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013), (8), laboratory shift; constant speed for the coordinate change here.
2. [Mottola–Vaulin](https://arxiv.org/pdf/gr-qc/0604051), (3.4)–(3.6b), including possible extra gauge terms.
3. [Asorey–Gorbar–Shapiro](https://arxiv.org/pdf/hep-th/0307187), (1)–(3), (6), (9)–(15), ordinary fields and finite subtraction.
4. [Rodal, GRG 55, 134 (2023)](https://link.springer.com/article/10.1007/s10714-023-03182-9), publication metadata; [v1 HTML §6 (19)–(23)](https://arxiv.org/html/2512.20738v1#S6), [PDF (9)–(12), Appendix A (A1)–(A5)](https://arxiv.org/pdf/2512.20738v1).
5. [Mattingly et al.](https://arxiv.org/pdf/2010.13693), §4, (15), constant-speed example.
6. [Varieschi–Burstein](https://arxiv.org/pdf/1208.3706), (3)–(9), different field equation.
7. [Lobo–Visser](https://arxiv.org/pdf/gr-qc/0406083), (11)–(12), (A11)–(A14), travel axis $z$; $vf'/r_{\rm phys}=2p$.
8. [Rodal](https://arxiv.org/pdf/2512.18008v1), §4.2, Fig. 6 and “Axis of motion cut”, example not a plateau theorem.
9. [Martín-Moruno–Visser](https://arxiv.org/pdf/2102.13551), §3.5, (3.40)–(3.41), (3.51)–(3.53).
10. [Babichev–Mazza](https://arxiv.org/html/2505.08880v3#S2.E1), (1a)–(1b).
11. [Hiscock](https://arxiv.org/pdf/gr-qc/9707024), (17)–(24).
12. [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141), §IV B, (83) and following discussion.
13. [Kuo–Ford](https://arxiv.org/pdf/gr-qc/9304008), (2.11)–(2.16); [HTML (16)–(18)](https://arxiv.org/html/gr-qc/9304008).

## Attached calculation — independent exact projection, not a Lean certificate

Observed in isolated Python; run `python3 -` with this block as stdin, assertions enabled, standard library only. Stationary unit-lapse metric, arbitrary radial jet through order four; monomials are sorted strings. `H` is twice the coordinate connection, `R`, `Ric`, `F`, `B` are four times curvature, Ricci, scalar and wave scalar; quadratic contractions carry factor 16. Transform all slots before projecting at $z=0$, $y^2=s-u$. This checks the metric-to-obstruction terms, not every unprojected coefficient or a state.

```python
from itertools import product
class P(dict):
    def __add__(a,b):
        t=P(a)
        for m,c in b.items():
            t[m]=t.get(m,0)+c
            if not t[m]: del t[m]
        return t
    def __mul__(a,b):
        t=P()
        for m,c in a.items():
            for n,d in b.items():
                t=t+P({''.join(sorted(m+n)):c*d})
        return t
    def __rmul__(a,n): return P({m:c*n for m,c in a.items() if c*n})
    def __sub__(a,b): return a+(-1)*b
    def __pow__(a,n): return a*(a**(n-1)) if n else one
Z=P();one,x,y,z,b,p,q,j,k=[P({m:1}) for m in ('','x','y','z','b','p','q','j','k')]
N=range(4)
def S(v): return sum(v,Z)
def d(i,f):
    if not i:return Z
    X=' xyz'[i]
    def diff(m,c,l,r):return P({''.join(sorted(m.replace(l,'',1)+r)):c*m.count(l)})
    return S(diff(m,c,X,'') if l==X else diff(m,2*c,l,X+r)
             for m,c in f.items() for l,r in zip(X+'bpqj','?pqjk') if l in m)
g=[[b**2-one,(-1)*b,Z,Z],[(-1)*b,one,Z,Z],[Z,Z,one,Z],[Z,Z,Z,one]]
iv=[[(-1)*one,(-1)*b,Z,Z],[(-1)*b,one-b**2,Z,Z],g[2],g[3]]
H={(a,i,l):S(iv[a][m]*(d(i,g[l][m])+d(l,g[i][m])-d(m,g[i][l])) for m in N) for a,i,l in product(N,repeat=3)}
all4=list(product(N,repeat=4))
R={(a,i,l,h):2*(d(l,H[a,h,i])-d(h,H[a,l,i]))+S(H[a,l,m]*H[m,h,i]-H[a,h,m]*H[m,l,i] for m in N) for a,i,l,h in all4}
R={(a,i,l,h):S(g[a][m]*R[m,i,l,h] for m in N) for a,i,l,h in all4}
for i in N:
    R={t:v+b*R[t[:i]+(1,)+t[i+1:]] if t[i]==0 else v for t,v in R.items()}
sig=[-1,1,1,1]
Ric={(a,l):S(sig[i]*R[i,a,i,l] for i in N) for a,l in product(N,repeat=2)}
I=S((sig[a]*sig[i]*sig[l]*sig[h])*R[a,i,l,h]**2 for a,i,l,h in all4)
J=S((sig[a]*sig[l])*v**2 for (a,l),v in Ric.items())
F=S(sig[a]*Ric[a,a] for a in N)
B=S(d(a,iv[a][i]*d(i,F)) for a,i in product(N,repeat=2))
u=x**2;w=y**2+z**2;s=u+w;T=b*q;A=8*T+6*p**2
assert F==4*(4*b*p+2*s*p**2+u*A)
assert 2*Ric[0,0]+F==(-8)*w*p**2
assert Ric[0,1]==8*(p+q*w)
assert I-4*J+F**2==16*(16*p**2+32*p*q*w)
def proj(f):
    t=P()
    for m,c in f.items():
        if 'z' in m: continue
        assert m.count('x')%2==m.count('y')%2==0
        a=m.count('x')//2;h=m.count('y')//2
        assert a+h<=2
        if a+h==2:t=t+P({m.replace('x','').replace('y',''):c*(-1)**h})
    return t
assert proj(3*I-6*J+F**2)==256*T**2
assert proj(B)==(-16)*(2*b*p*(8*b*j+20*p*q)+b**2*(8*b*k+28*p*j+20*q**2))
print('4R, G00, G01, E4, [u^2]C^2, [u^2]Box R: OK')
```

Observed output: `4R, G00, G01, E4, [u^2]C^2, [u^2]Box R: OK`.
