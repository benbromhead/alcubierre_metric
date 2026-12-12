# A03 · Correctness review 3 — positive coupling

**Agent verdict: REVISE / HOLD submission.** Both chart counterexamples survive. I disagree with unconditional publication clearance in report 2: the mathematical result is sound, but the stronger physical, provenance and replay requests remain open. No change of interval or quantifiers is warranted. Human review by a QFT-on-curved-spacetime specialist is required.

**Evidence order.** [Draft](positive-coupling.md) SHA-256 `385fd92010ddd66d57bc4aa53cbb541a0b3c7613d9850e164928cf40cadb1d44` (current bytes and `09bb91e`). [Report 1](positive-coupling.review.md) `f84e690d6f5d28ae5b117c6ffdbe6018ab0ab5eab7e1a052f2bef5c1ad90b166` records a prior draft `8d116a903f9ad8b7cf3bd6a9e30ac1364c007c1dc7a7cd40d4751f53ff4ec1f6` (not recovered here); [report 2](positive-coupling.review2.md) `dc0461a864eefc975ea0278814595c44f419e9d59e4072aac522afa759b63d1b` assesses the current draft. [Register](../../DISCOVERIES.md) snapshot `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a`, lines 42–89, 393–407; S03 is the register transcription, not a recovered external review. This is an independent correctness check, not a comparator run, external referee report or priority determination.

## Mathematical checks and dispositions

| Symbol in this review | Meaning |
|---|---|
| $e$, $n$ | Normal squared norm $-1,+1$ and proper normal coordinate $t,s$, respectively |
| $a_c$, $c$ | Common profile (6) and inverse length in that profile |
| $u,B$ | $\lvert\alpha\rvert c^2,\lvert\beta\rvert c^2$; closed pair in (5) is $(-u,B)$ |
| $\rho,p,N$ | Closed **residual** density, pressure and sum, not a realized fluid |
| $X,Y,W$, $x$ | §3 scalars and $\tanh^2(cn)$; primes below are normal derivatives unless specified |
| $C$, $\ell_P$ | $\lvert\beta\rvert$ (larger coefficient magnitude), $\sqrt G$ with light speed and $\hbar$ one |

1. **R12c resolved; S03d partial.** The actual restriction (2) is pointwise rank at most one after subtracting $\mu g$, including null and zero covectors. Squaring the mixed Ricci operator gives the null multiplier $2m+n_w w^2=R-2m$ where $m=2\mu+R/6$, $n_w=2d$. Hence (3), including the minus sign on the Hessian. Rank subadditivity proves uniqueness, not smoothness. The qualified quotient rule is correct. State this restriction in the abstract; “positive” does not mean close to Einstein gravity. **New A03-M1 (minor):** in the public definition map distinguish the formula from the gloss at Challenge 248–250: the corresponding mixed Ricci eigenvalue is $2\mu+R/6$, not generally $\mu$; algebraic multiplicity alone is not the rank condition. No edit to a frozen challenge.

2. **S12b reduction.** The two normal–slice Christoffels are $-eHg_{ij},H\delta^i_j$; intrinsic sectional curvature $-e$ before warping gives sectional curvatures $-e(X+Y),-eX$ for normal and tangential planes. Thus normal Ricci component $-3(X+Y)$, slice multiplier $-e(3X+Y)$, $R=-6eW$. For any normal scalar $h$ the Hessian pair is $(h'',eHh')$. Substitute in (1) with couplings $-e(\alpha_c,\beta_c)$: the normal residual is $\rho$, slice multiplier $-ep$, and normal minus $e$ times slice is $N$ in (4). The first calculation below checks each coefficient separately, as polynomial identities of degree at most two in each independent jet variable by three-point interpolation. Conservation follows on substituting $H'=X+Y-H^2$, $X'=2HY$ and $Y'=W'-4HY$ in $\rho'+3HN$; no bounce division.

3. **S03a,b,e — stronger review results, not Lean conclusions or changes to the draft.** I independently obtain all three heights and all 876 strictly positive comparisons. At fixed $x$ interpolation is affine in $(-u,B)$, since $(1-\theta)u_0(r-r_0)=\theta u_1(r_1-r)$; do not interpolate at fixed $t$. Over all three rows including both choices at seams, exact enclosures are

   $$
   .006575\le\min F<.006577,\qquad 1.1995<\max 2CX\le1.2.
   $$

   **Every** profile has $\min F<.04$ (test $x=.267,.278,.283$ respectively) and $2CX>1.069$ at $x=.25$. Thus none meets $F\ge1/2$; this is not a no-go outside this family. Also $\rho/c^2\ge3(1-B)\ge1.9446$ with equality in the first bound in the limit, and $2\rho-N\ge0$. Together with $N\ge0$ this proves closed residual DEC. There is no dimensionful floor uniform under arbitrary rescaling. The *raw* family minima satisfy $689000000\le\min P_N<690000000$, $4978\le\min P_F<4979$, $\min P_\rho=456127914228267/10000$ (tail value). These are distinct from minima of transformed coefficients. S03e remains open for the actual search procedure: (10) checks a supplied tuple but does not describe how $K,q_j,s_i$ were chosen. Publish search ranges, objective and selection rules or identify the tuples as supplied witnesses without claiming optimization.

4. **R5 open in text.** Replace “classical source” by residual $G-T^Q$ absent dynamics. Here “no” means fails somewhere, not everywhere. Standard four-dimensional conditions:

   | Geometry and tensor | NEC | WEC | DEC | SEC |
   |---|---|---|---|---|
   | Closed residual | yes | yes | yes | no |
   | Static residual | yes | no | no | yes |
   | Either total $G$ | no | no | no | no |
   | Either $T^Q$ | no | no | no | no |

   In the tails $p\to-3c^2(1-B)$, so $\rho+3p<0$. Static orthonormal entries are $(p,\rho,-p,-p)$; SEC reduces to $N\ge0$ and $\rho-p\ge0$. Negative total integral forces a point of negative total null contraction and hence negative model contraction by residual NEC. No unknown entry for these tensors; a separately realized matter state is unknown.

5. **R2, S03c; R3 analogue — open in draft.** In the adapted normal frame use amplitude $C\|R\|_\infty$ and relative variation $C\|R''\|_\infty/\|R\|_\infty$ (zero for identically zero curvature), requiring each $\le0.1$ as an explicit test, not a universal threshold. The calculation gives $0\le W\le W(0)$ and $C|R(0)|>6.7$; $.11<C|R''(0)|/|R(0)|<.16$. Thus even the variation test alone fails, with central length $\sqrt{|R(0)/R''(0)|}<3.02\sqrt C$. Neither example survives both tests. A stronger norm including these components also fails. Dropping $\alpha$ gives $F=1-2CX<0$ at $x=.25$ in the closed model; this is not order reduction.

   For 12 real conformal scalars, no fermions, one vector, the numerators of $(\alpha,\beta)$ in $\ell_P^2/(360\pi)$ units are $(-6,74)$ [7] or $(24,74)$ [4]. Only the first enters Theorem 1. At $37/3$, $u=2044287/98150000$ so $c^2\ell_P^2=60\pi u\simeq3.926$, $R(0)\ell_P^2\simeq113.13$. Replicating the list $m$ times divides those two numbers by $m$, not the coefficient-scaled tests. A trace match alone gives no state. Neither prescription supplies the mirror Euler sign. Include the regime, domain and absence of order reduction in the abstract.

6. **R4, R6 analogues — analytical, not certified extensions.** The hemisphere is extendible and incomplete; full-sphere residual signs persist by homogeneity. Every great-circle segment has length $\Delta\eta<L<\pi$, the spherical distance. Integrating the strict speed inequality excludes even absolutely continuous timelike competitors. $d\ell=a_c^2d\eta$ and bounded $Y$ give absolute convergence. With $v=1/a_c$, $v'_{\eta}=-H$, the zero endpoint values and bounded $\tan\eta$ make the §5 square strict. Static $y=\sec\eta$ cancels the $d\tau/d\eta$ factor, giving the same integral. But at fixed $s,z$, $\tau=y\to\infty$ reaches the Poincaré horizon in finite affine length $\propto\int dy/y^2$.

   Extend instead to the universal AdS fiber. In global coordinates its metric is $\sec^2\chi(-dT_g^2+d\chi^2+\sin^2\chi\,d\varphi^2)$, $0\le\chi<\pi/2$. The specified fiber ray projects to $\chi=0,T_g=\eta$ (embedding coordinates $(1/y,\tau/y)=(\cos\eta,\sin\eta)$ in the two timelike embedding coordinates on the central circle, remaining coordinates zero). The optical spatial metric $d\chi^2+\sin^2\chi\,d\varphi^2+\cos^2\chi\,d\eta^2$ maps to the unit sphere by $(\sin\chi\,e^{i\varphi},\cos\chi\,e^{i\eta})$. Same distance argument excludes shortcuts. Global hyperbolicity still fails: at $\eta=0$, radial light reaches arbitrarily close to $\chi=\pi/2$ within time $\pi/2$ from the center, yielding a noncompact diamond.

   Both full warped products are geodesically complete: the fiber path in parameter $d\sigma=d\ell/a_c^2$ is an affine fiber geodesic of fixed squared speed $J$; $e(n_{,\ell})^2+J/a_c^2$ is constant. The positive floor bounds both parameter rates, so the normal ODE and complete fiber path extend through every finite endpoint. AdS fiber completeness follows directly on its unit quadric from $Z''=JZ$ in ambient signature $(2,2)$, then lifting. This also excludes proper connected smooth isometric extensions: a convex normal neighborhood of a boundary point would give a finite geodesic segment exiting the image. No claim about low-regularity extensions. Neither larger spacetime is thereby certified as a single chart satisfying §2.

## Sources and remaining requests

Numbers [1]–[9] follow the manuscript. I used the primary passages below, not abstract summaries.

- **R12a resolved at its original scope.** [7, (3.1)–(3.9) and following paragraph](https://arxiv.org/pdf/0712.2786v3) splits off traceless state stress and gives $-aE_4+d\Box R$ for zero Weyl. In (1) the traces are $-6\Box R,E_4/2$, hence $(\alpha,\beta)=8\pi G(d,2a)$. [4, (2.13a,b), §IV (4.1)–(4.3)](https://arxiv.org/pdf/2308.11040v1) keeps $H^{(1)}$ but reverses $H^{(3)}$ and its multiplier. [3, after (14), discussion of bounce initial data](https://arxiv.org/pdf/2012.10554v2) ties scheme changes to the finite local $R^2$ term. [12, (2.6)–(2.11)](https://arxiv.org/pdf/hep-th/0010232v4) explicitly contrasts vector $-18$ vs $+12$ and uses Dirac rather than [7]'s Majorana count.
- **R12b resolved; R12d optional, recommend adding.** [6, (2)–(4) and ensuing paragraph](https://arxiv.org/pdf/hep-th/0602260v2) flips scalar potential and slice curvature, not these two coefficients. [7, (2.2), §3.1 n.6](https://arxiv.org/pdf/0712.2786v3) excludes AdS slices from the horizon argument. [9, (2), passage before (13), (15)–(18)](https://arxiv.org/pdf/1211.4628v1) uses flat slices and cancels the box term; no use here of its numerical normalization. [10, Pujolàs (2), (24)–(30), n.6](https://arxiv.org/pdf/0809.0005v2) instead includes an AdS-sliced wall with boundary-dependent Casimir term and omits finite $R^2$. That distinction motivates retaining §6 as a separate sign-transfer test, preferably an appendix (S03d).
- **R12c comparison; R9 satisfied.** [8, §2.3 (2.8)–(2.11)](https://arxiv.org/pdf/gr-qc/0003025v2) handles scalar boundary and pole terms, not this law. [1, Condition 1, pp. 2–3](https://arxiv.org/pdf/0705.3193v2) requires semiclassical control and total stress; [2, (2), (15), (27), §III](https://arxiv.org/pdf/0910.5925v2) uses prescribed conformal backgrounds. [5, (2.3)–(2.6), Theorem 3(b)](https://arxiv.org/pdf/2605.18965v2) matches the affine normalization; bounded curvature and finite $\int dt/a_c$ suffice here. It does not check the split. Title and abstract are not warp-metric claims.
- **S11a open:** primary equations inaccessible for [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271) (APS 401) and [Starobinsky](https://www.sciencedirect.com/science/article/pii/037026938090670X) (403). **S11b partial:** [Simon, pp. 3720–21, OCR only](https://studyres.com/doc/22110246/higher-derivative-lagrangians--nonlocality--problems--and...) describes perturbative constraints; original typeset equations unchecked. [11, Parker–Simon (3.5)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002v1) substitutes leading radiation/Λ dynamics through first order, dividing by $\dot a$ at (3.8); A03 supplies no such expansion. [13, Capozziello et al. (19)–(22), (38)–(41)](https://arxiv.org/pdf/1803.08815v1) separates matter from effective stress; contracting the metric equation at null vectors gives (3)'s single-coefficient structure for Lagrangian $R-\alpha R^2/6$ up to matter normalization, not the independent Euler correction. [12, (2.12)–(2.22), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4) uses Euclidean regularity and continues the sphere to closed de Sitter, $L=\pi$, not these shorter profiles.
- **R7 / S10a–c partial.** Put the table, reduction and closed witnesses beside flat rigidity and the all-curvature classification, with one notation table and coefficient/hypothesis map. The distinct proof here is the uniform polynomial interval plus its static transfer; keep P05 separate. This is a local-model mathematical theorem, not a demonstrated quantum realization or public formal-replay method. **R8 / S12a,c open:** this supplies only the correctness half. Require independent physical review on precisely this digest, documented resolutions and human specialist review before submission.

## R1 / R12e / S12b — internal-only, not publicly replayable

Read-only status checks: both locked statements and both submitted roots rehashed; the numbered current Main lines match the submissions (reconstruct with terminal LF). In order of statement creation and receipt completion, UTC: closed locked Dec 11 23:51:59, static 23:59:00; Dec 12 2026 closed plain 120 00:02:25, paranoid 121 00:13:21; static plain 123 00:30:07, paranoid 128 01:21:43. All accepted, exit 0, checker and axiom lists as §7. In order `Challenge.lean`, `src/Main.lean`:

- `anec-effective-coupling-wide`, Challenge 274–278, Main 8612–8630: `27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b`, `8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b`.
- `anec-effective-coupling-static-wide`, Challenge 273–276, Main 8636–8650: `94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71`, `b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816`.

Both Challenges 19–64 match (1); 103–134 and 187–191 require all-real affine null curves, nonzero tangent, absolutely continuous timelike competitors and integrability of **total** contraction; 158–182, 199–237 and 245–262 match smoothness, conservation, all components, one conformal map, pointwise NEC/WEC and (2). Both roots split inclusively at 14 and 20 and weaken premises exactly as §2. They assert chart negations, not the added bounds, static WEC failure, extensions, states or a wider interval. No replay was run.

Both local toolchains are `leanprover/lean4:v4.35.0`; lakefile pins Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Status denies `lake-manifest.json` and `comparator.json`; resolved graph and comparison configuration unchecked. Neither [09bb91e papers](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e/research/papers) nor the [public index](https://github.com/benbromhead/alcubierre_metric) establishes an accessible package. Link exact challenges first, then all sources, locks, comparator configuration and versions, receipts/logs, revision chronology and replay commands. Do not equate hashes with public access.

## Attached independent calculation

Run each block as `python3 -` on standard input, assertions enabled (standard library; I ran the blocks in isolated Python eval). No imports from the project and no Lean certification. First block: `V,Z` are $W',W''$; tuples give the coefficients of $1,\alpha_c,\beta_c$. The slice entry uses one unit spacelike slice direction, sufficient by slice isotropy.

```python
from itertools import product
from fractions import Fraction as R
for e,H,X,Y,V,Z in product((-1,1),*([range(3)]*5)):
    W=Y+2*X; s=-6*e*W; r=-3*(X+Y); t=-e*(3*X+Y)
    assert s==e*r+3*t
    box=-6*(Z+3*H*V)
    def stress(g,u,h):
        G=u-g*R(s,2)
        A=2*h-2*g*box+g*R(s*s,2)-2*s*u
        B=g*u*u-R(2,3)*s*u+g*(R(s*s,4)-R(r*r+3*t*t,2))
        return G,-e*A/6,-e*B
    rho=stress(e,r,-6*e*Z); m=stress(1,t,-6*H*V)
    N=tuple(a-e*b for a,b in zip(rho,m))
    assert rho==(3*X,3*Y*W-6*H*V,-3*X*X)
    assert N==(-2*Y,4*Y*W+2*(Z-H*V),4*X*Y)
print('486 normal/slice checks')
```

Observed: `486 normal/slice checks`.

Second block: ascending coefficients in $x$, `j` gives $H/c=\tanh(cn)j/q$, `E` gives $Y/c^2=(1-x)E/q^2$, `W` is the cleared numerator, `U,D` give $W'/c^3=\tanh(cn)(1-x)U/q^3$ and $W''/c^4=(1-x)D/q^4$. Code `F,H,N` are $P_F,P_\rho,P_N$; `a,b` are $u,B$. `positive` requires a finite nonnegative coefficient certificate on each leaf, never infers positivity from samples. Table offsets use thousandths.

```python
from fractions import Fraction as R
from math import comb
from itertools import zip_longest
class P(tuple):
    def __add__(p,q):return P(a+b for a,b in zip_longest(p,q,fillvalue=0))
    def __rmul__(p,a):return P(a*b for b in p)
    def __mul__(p,q):
        c=[0]*(len(p)+len(q)-1)
        for i,a in enumerate(p):
            for j,b in enumerate(q):c[i+j]+=a*b
        return P(c)
    def d(p):return P(i*a for i,a in enumerate(p) if i)
def coeff(p,l,u):
    # Horner for numerator at x=(l+u*t)/(1+t)
    h=P([p[-1]])
    for i,a in enumerate(p[-2::-1],1):
        h=h*P([l,u])+a*P(comb(i,j) for j in range(i+1))
    return h
half=R(1,2);x=P([0,1]);z=P([1,-1]);tests=[[],[],[]]
for K,v,pairs in [
 (680,[-820,485,-446,289,-129],[(10,2631,12328076,2),(14,1813,2489533,1)]),
 (760,[-558,223,-195,109,-57],[(14,2229,10101781,1),(20,1517,2920759,0)]),
 (821,[-388,101,-88,38,-24],[(20,1759,9037860,0),(28,1238,2651573,0)])]:
    q=P([1000]+v);q2=q*q;q4=q2*q2;j=q+(-2)*z*q.d();g=R(1,K*K)*q4
    X=x*j*j+z*g; E=q*(j+2*x*j.d())+(-2)*x*q.d()*j+(-1)*g
    W=2*X+z*E; U=2*q*W.d()+(-4)*q.d()*W
    D=q*(P([1,-3])*U+2*x*z*U.d())+(-6)*x*z*q.d()*U
    print(K,sum(R(a*comb(2*i,i),4**i*K) for i,a in enumerate(q)))
    for i,(r,s,e,m) in enumerate(pairs):
        a=R(s,100000);b=r*a; F=q2+2*a*W+(-2*b)*X
        H=3*X*q2+(-3*b)*X*X+(-3*a)*z*E*W+6*a*x*z*j*U
        N=(-2)*E*F+(-2*a)*(D+(-1)*x*j*U)
        for seq,p,c in zip(tests,[N,F+P([-R(e,1000)]),H],[m,i,0]):
            cuts=[0]+[half,R(3,4)][:c]+[1]
            for l,u in zip(cuts,cuts[1:]):seq.extend(coeff(p,l,u))
        def positive(p,l=0,u=1,n=10):
            if min(coeff(p,l,u))>=0:return True
            h=(l+u)*half
            return n>0 and positive(p,l,h,n-1) and positive(p,h,u,n-1)
        def at(p,t):
            t=R(t,1000);return sum(v*t**i for i,v in enumerate(p))
        t=[267,278,283][(680,760,821).index(K)]
        assert 25*at(F,t)<at(q2,t)
        assert 1000*2*b*at(X,250)>1069*at(q2,250)
        assert 6*b*W[0]>R(67,10)*q2[0]
        assert R(11,100)<b*abs(D[0])/(W[0]*q2[0])<R(16,100)
        for p in [F+(-R(6575,10**6))*q2,R(6,5)*q2+(-2*b)*X,
                  H+(-3*(1-b))*q4,2*H+(-1)*z*N,W,W[0]*q2+(-q2[0])*W]:
            assert positive(p),(r,p[0],sum(p))
        if K==821 and i==1:assert 10**6*at(F,276)<6577*at(q2,276)
        if K==680 and i==0:assert 10000*2*b*at(X,229)>11995*at(q2,229)
        assert positive(N+P([-689000000])) and positive(F+P([-4978]))
        assert positive(H+P([-sum(H)]))
        if K==680:
            if i==0:assert at(N,805)<690000000
            else:assert at(F,264)<4979
for seq in tests:print(len(seq),min(seq))
```

Observed (heights divided by $\pi$, then counts and minimum transformed coefficients):

```text
680 174023/174080
760 194423/194560
821 52535/52544
420 38241587882207445633900954882639/30091611558208895713280
198 1282357839932006303/77577846784000
258 456127914228267/10000
```
