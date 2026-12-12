# A07d — independent physical-relevance review

**Agent verdict: hold for revision.** The scalar implication supports conditional closed-FRW rigidity, not the selection of a semiclassical state or of a vacuum solution. The two-end argument can operate at arbitrarily small curvature with zero curvature derivatives. But in one common unshifted conformal-field prescription, **every admitted positive cosine needs a nonzero residual**. The draft does not quantify that distinction. This is an agent report, not peer review, a replay or a priority determination. Independent human QFT-on-curved-spacetime review is required before submission.

## 1. Revision and scope

| Evidence inspected | SHA-256 |
|---|---|
| [Draft](closed-frw-rigidity.md), 8,555 bytes | `4e1524e1be2763b73382406f0decedd0758e1c27c6bfd7ce13f094160efabeb7` |
| [Original report](closed-frw-rigidity.review.md) | `ea1aff1f01c0790e439e6f6831b90be22cfaf52f9eefa7f037eb5a3ca9df0021` |
| [Register](../../DISCOVERIES.md), snapshot read, especially lines 40–89, 282–296, 399–401 | `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a` |
| [Synthesis](frw-classification.md), §§1, 4–5 | `0be3e7357931d4e70cc8dffb57c80a6fb8630049373962185ca4db05137d4efc` |
| [Synthesis report](frw-classification.review.md) | `4eb767a99628a8ae557332703aaea22663e0dfba2fbfa52f6f5fcc9c9ea6b374` |
| Internal `Challenge.lean` | `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495` |
| Internal `src/Main.lean` | `42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` |

`anec-m2-gh-6`, read-only `proof_status`: 2026-12-12 UTC project created 05:51:29, proved attempt 184 at 05:51:53 (zero errors/sorries), plain 146 finished 05:53:17, paranoid 148 at 05:57:32, both accepted, exit 0. Both receipt pairs match the hashes recomputed by removing display numbers and restoring final LF. Intact challenge; verified root with `propext`, `Classical.choice`, `Quot.sound`. The draft and original report enter together in `6d93a11`; later review tracking `950f903`, synthesis intake `993b318`, review policy `67c3da7`. Same draft digest as the first report; no intervening textual fix evidenced.

Definitions 12–32 and root 49–72 match Main 12–32 and 236–259. The two interior-end clauses require their respective extra limits, notwithstanding the shorthand in challenge comment 45. The sign and strict bound are pointwise throughout the strip, not merely where $Y>0$. The separate cosine identities and $C\le0$ bound do not assert positivity, geometry, matter or completeness. Keep the strict theorem; the first report's non-strict argument is analytical only.

## 2. Application test

Use the synthesis convention, **additional** to draft lines 83–95:

| Symbol | Meaning |
|---|---|
| $G,G_N,\ell_P$ | Einstein tensor, Newton constant, $\ell_P^2=G_N$ with $\hbar=c=1$; stresses absorb $8\pi G_N$ |
| $D,T^Q$ | residual $G-T^Q$, local model term, respectively; no separate bare cosmological term on the left |
| $X,Y,U$ | $H^2+a^{-2},\dot H-a^{-2},Y+2X$; signature $-+++$, $R=6U$, $\Box=\nabla^a\nabla_a$ |
| $f,F$ | $1-2\alpha U$, $f-2\beta X$; dimensionless factors, not stability tests |
| $h,C,\Xi$ | positive inverse de Sitter radius, $2\beta+4\alpha$, draft's coordinate-dependent quadratic; units $L^{-1},L^2,L^{-2}$ |

**New A07d-P1 — specify the model and state restriction.** Calling $N$ a classical source (line 91) imports more than the scalar theorem. Take

$$
T^Q_{ab}=-\frac\alpha6(2\nabla_a\nabla_bR-2g_{ab}\Box R+g_{ab}R^2/2-2RR_{ab})
-\beta(R_a{}^cR_{cb}-2RR_{ab}/3-g_{ab}R_{cd}R^{cd}/2+g_{ab}R^2/4).
$$

The mixed Ricci eigenvalues are $3(X+Y),3X+Y$ (spatial triple); the spatial orthonormal Hessian is $-H\dot R$. Hence

$$
D_{tt}=3X-3\beta X^2+\alpha(3YU-H\dot R),\qquad
D_{kk}/(k^t)^2=-2FY+2\alpha(\ddot U-H\dot U)=N.
$$

Indeed $\dot X=2HY$, $r=v\dot U$, so $r'=\ddot U-H\dot U$; $\dot D_{tt}+3HN=0$ without dividing by $H$. The trace $\alpha\Box R-\beta E_4/2$ of $T^Q$ does not fix a conserved traceless isotropic term: density $K/a^4$, pressure $K/(3a^4)$. Adding it to $T^Q$ changes the actual residual null projection to $N-4K/(3a^4)$. Even arbitrarily small $K>0$ breaks residual NEC on the cosine. Conversely actual residual NEC with $K\ge0$ implies $N\ge0$, so the other hypotheses exclude $K>0$ altogether. No state realizing either sign was proved.

**New A07d-P2 — quantify the source and scheme.** On either the full or cut positive cosine, $X=h^2$, $Y=0$, $\Xi=6h^2$, $Ch^2<1/2$. Thus $\min f=1-4\alpha h^2\ge1$ and $\min F=1-Ch^2>1/2$ exactly. For $K=0$ each tensor is $-d g$:

| Tensor | $d$ | NEC | WEC | DEC | SEC |
|---|---:|---|---|---|---|
| $G$ | $3h^2$ | yes | yes | yes | no |
| $T^Q$ | $3\beta h^4$ | yes | $\beta\ge0$ | $\beta\ge0$ | $\beta\le0$ |
| $D$ | $3h^2(1-\beta h^2)$ | yes | $\beta h^2\le1$ | $\beta h^2\le1$ | $\beta h^2\ge1$ |

These tests include zero density. A cosmological constant of the indicated sign on the source side realizes this **particular** residual; no general matter model follows. For the $K>0$ test, $G$ is unchanged, $D$ fails all four by NEC failure, and $T^Q$ has NEC, WEC/DEC iff $3\beta h^4+K/a^4\ge0$ and $3\beta h^4+K/(3a^4)\ge0$ respectively, SEC iff $K/a^4\ge3\beta h^4$ (pointwise). Other states are unknown without data. The zero/negative scalar amplitudes are not $a>0$ examples.

By [1–2], for real conformal scalars, Majorana fermions and vectors,
$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+3n_M-18n_v,\ n_s+11n_M/2+62n_v)+(\Delta\alpha,0).
$$
Here $\Delta\alpha$ shifts the $\Box R$ coefficient by a finite $R^2$ term. At zero shift one scalar fails $\alpha\le0$. Any nonempty list has $\alpha/\beta\ge-9/31$, so $C\ge26\beta/31$ and **$\beta h^2<31/52$**. The residual fraction exceeds $21/52$. A pure anomaly solution requires $\beta h^2=1$, hence $\alpha/\beta<-3/8$, possible only outside this unshifted list. For [2]'s large-rank convention, $\beta=N_{\rm rank}^2G_N/(4\pi)$ and $\alpha/\beta=2\alpha_{\rm HHR}$, so their vacuum radius passes the strict test only for $\alpha_{\rm HHR}<-3/16$. Many species lower the Planck curvature of that branch, not its unit $\beta h^2$.

**Joint scale test.** One vector, zero shift, $h\ell_P=10^{-3}$ gives $R\ell_P^2=1.2\times10^{-5}$, $2\beta X\simeq1.0964\times10^{-7}$ and the factors below. In the comoving orthonormal frame set $m=\max(\ell_P^2,|\alpha|,|\beta|)$, $A=\max_{Z=X,Y}\|Z\|_\infty$. Test $mA$ and $m^{j/2}\|\partial_t^j Z\|_\infty/A$, $j=1,2$ (common denominator avoids $0/0$). Values are exactly $10^{-6},0,0$ on both examples; in fact $\nabla\mathrm{Riem}=0$. Thus smallness and slow variation coexist with saturation, not violation. The anomaly-only branch fails this amplitude test. No sample extrema, fluctuation bound or effective-theory error estimate is involved.

**New A07d-P3 — separate a useful regular-end corollary from the certificate.** On a positive full-sphere strip of height $\le\pi$, assume both null affine tails infinite and $M=\sup X<\infty$. Bounded $|v'|$ gives endpoint limits; either positive limit would make $\int d\eta/v^2$ finite there. Thus both vanish. For $b>\sqrt M$, $|(\arcsin(v/b))'|\le1$ since $v'^2+v^2\le M$. Integrate from the nearer end, whose distance is at most $\pi/2-|\eta|$, then let $b\downarrow\sqrt M$. So $v\le\sqrt M\cos\eta$, $|v\tan\eta|,|u|\le\sqrt{M-v^2}$ and **$\Xi\le6M$**. Cosine attains this bound. With bounded $Y,\dot Y$ the draft's $B$ argument applies. Hence $CM<1/2$ suffices (in particular $\beta M<1/4$ if $\alpha\le0$), with global residual NEC in the stated local model. This uses additional end data, not a pointwise replacement of $\Xi$ by $6X$ or an optimal rigidity threshold.

**Domain.** On the full unit sphere all interior great-circle segments have duration $<\pi$, equal to spherical distance; a timelike competitor has speed $<1$ and cannot connect them. Height $>\pi$ permits a shortcut. This implicit causal restriction does not supply completeness. Normalize $a\,dt/d\lambda=1$; then $\lambda=h^{-2}\tan\eta+\mathrm{const}$. The $(-\pi/4,\pi/4)$ example has affine span $2/h^2$, no sign failure, and extends through both cuts to the full cosine; a single pole supplies only one infinite tail. On the full strip $t\in\mathbb R$, $a\ge1/h$. Every affinely parametrized geodesic has constant $J=a^2|dx/d\lambda|_{S^3}$ and $(dt/d\lambda)^2=J^2/a^2-g(\gamma',\gamma')$ (here derivatives along the geodesic). Bounded velocities and compact spatial slices allow continuation at any finite affine end. This excludes a proper connected smooth isometric extension: a convex normal neighborhood across its boundary would give a geodesic exiting at finite parameter. No claim about rougher extensions. Only the full example supplies a two-sided complete achronal line with zero geometric integral; none of these geometric steps is Lean-certified.

## 3. Primary checks and dispositions

1. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786), (3.2), (3.4)–(3.9): separate state term and trace $-a_{\rm E}E_4+d\Box R$ on conformally flat backgrounds. The dictionary uses $8\pi G_N(d,2a_{\rm E})$, not their domain-wall state assumptions.
2. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232), (2.3)–(2.11), (2.16)–(2.19), (2.22), (2.27)–(2.28): Dirac counts, vector weight $-18$ versus $+12$, finite shift, radiation integration constant fixed to $\alpha_{\rm HHR}/2$ for the regular vacuum, Euclidean sphere continued to closed cosh. This is a specific earlier vacuum construction, not the whole amplitude family.
3. [Carlson et al.](https://arxiv.org/pdf/1607.01699), (2.1), (2.5)–(2.9), (2.13)–(2.15): **flat**, vector $+12$, their third tensor has $tt=+3H^4$, opposite ours. In their $G_N=1$ normalization our pair is $8\pi(-6\alpha_{\rm C},6\beta_{\rm C})$ using their effective (2.15). [Urban–Olum](https://arxiv.org/pdf/0910.5925), (27)–(33), (41)–(42): excited-state versus purely geometric violation from Minkowski; their scalar $\gamma=-2\beta_{\rm UO}>0$ gives equal positive coefficients here. Dropping an integrated Hessian boundary term is not a pointwise operation.
4. [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021), Corollary 1, and [Leblond–Marolf–Myers](https://arxiv.org/pdf/hep-th/0202094), §5.2, Fig. 6: compact Cauchy slices, global hyperbolicity, null completeness, geometric convergence **and genericity** yield the tall comparison; de Sitter is square and fails null genericity. Residual NEC does not supply geometric convergence algebraically.
5. [Galloway](https://arxiv.org/pdf/math/9909158), Thm 4.1, gives a totally geodesic null hypersurface under null completeness, geometric convergence and a null line. [Galloway–Solis](https://arxiv.org/pdf/gr-qc/0703131), Thms 1.2, 4.1, give an **open subset containing a Cauchy surface** for globally hyperbolic asymptotically de Sitter geometry with a line joining infinities, positive $\Lambda$ and vacuum or conditions A–D (DEC, trace near infinity, null saturation implies zero tensor, falloff (4.2)). Thm 3.7 adds maximal vacuum development for global identification. Nonzero vacuum energy left in the matter tensor fails C.
6. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037), Thms 1–2: full unit de Sitter is connected, complete and has zero null curvature. Bounded $C^2$ $\log(\cos\eta/v)$ in fixed units plus rescaled geometric convergence already gives rigidity by Thm 1; Thm 2 also allows just a lower bound with null completeness of both. Neither test is the printed residual inequality.
7. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2), (2.3)–(2.6), §5.1 (5.7)–(5.8): total affine integral with independent endpoint limits and the **same** closed cosh saturation. No residual calibration there is needed for that example.
8. [Simon, 1990 transcription](https://studyres.com/doc/22110246/higher-derivative-lagrangians--nonlocality--problems--and...), §§IV–V, pp. 3725, 3730, distinguishes perturbatively expandable solutions from an unrestricted higher-derivative law. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002), (3.1)–(3.11), explicitly reduce radiation plus $\Lambda$ through first order and discuss closed Casimir radiation after (3.5). A07d retains the higher derivatives exactly. [Santos et al.](https://arxiv.org/pdf/0708.0411), (6)–(8), (15a): Jordan-frame null equation with positive derivative and opposite scalar-curvature convention. In **our** convention at $\beta=0$ the Lagrangian $R-\alpha R^2/6$ gives $D_{kk}=fR_{kk}-\nabla^2 f(k,k)$; their split sign requirements do not follow from $D_{kk}\ge0$.

| Request | Disposition on this digest |
|---|---|
| R16a | Partial/open. Formal record lists audits separately but should label 1111/1180 as board posts, not checker evidence. Project description mentions 1111; register locates 1180; neither independently authenticated here. |
| R16b / c / d | All open: add [4] height/genericity; [5] open-subset qualification and the cut-versus-line test above; [6] bounded rescaling comparison. Short-interval qualification already correct. |
| R1 | **Internal only, not publicly replayable.** [Public papers](https://github.com/benbromhead/alcubierre_metric/tree/main/research/papers), [round-one notes](https://github.com/benbromhead/alcubierre_metric/tree/main/research/anec/round1/formal) and [releases](https://github.com/benbromhead/alcubierre_metric/releases) did not establish a package. Lean 4.35.0, both implicit options false, declared Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; **both** receipt tails warn the manifest's Mathlib revision is stale. Status denies manifest and comparator config. Publish immutable challenge-first links, proof/imports, actual resolved pins, toolchain, comparator/config/checker versions, raw logs and ordered replay instructions; a fresh resolution is a different run. |
| R2 / R5 | Open. Abstract needs $\alpha\le0$, $C\Xi<3$, two ends, residual scope and a numerical regime, e.g. P2. Use “residual tensor,” not presumed classical matter; supply state, scheme and sign table. |
| R3 / R4 / R6 | Original A02/A01 tasks not adjudicated. Applicable variation, time cuts, sphere, completeness and extension tested above; no assertion about other charts. |
| R7 / R9 | Support one synthesis and this separate scalar record, not parallel physics claims. Cosmology framing passes; no Alcubierre inference. |
| R8 | Open, human specialist required. |
| S10a/b/c | Use the synthesis's common notation, reduction and coefficient/hypothesis table; include end restrictions and P1–P3, mark unknowns. Keep P05 separate. Conditional mathematics, not a replayable method until R1. |
| S11a | **Unchecked** full equations: [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615) (APS 401), Starobinsky [1980](https://doi.org/10.1016/0370-2693%2880%2990670-X) (403), [1981](http://jetpletters.ru/ps/1520/article_23236.pdf) (scan not extracted). No inference from abstracts. |
| S11b | Partial: [2], [8] above. Simon [1991](https://doi.org/10.1103/PhysRevD.43.3308) scan unreadable, [1992](https://doi.org/10.1103/PhysRevD.45.1953) unavailable; not treated as checked. |
| S12a/b/c | This independent physical calculation and revision chain supplied; require separate correctness calculation on the same digest, archive and recheck each revised item, retain R8. No sibling request closed. |

## 4. Attached independent calculation

Command: `python3 -` with the block on stdin (executed here in isolated Python eval; standard library only, assertions enabled). Unit spatial curvature, arbitrary conformal jets $v,u,z,j,w=v^{(4)}$ with the first four as in the draft, no state radiation. The two Ricci eigenvalues and scalar Hessian are the geometric inputs. Integer divisions are exact: $R$ and its derivatives are multiples of six, $A^2+3L^2$ is even since $A+3L=R$. Each difference has degree at most four per jet and is affine in the coefficients, so five distinct values per variable and three coefficient pairs suffice by polynomial interpolation. This checks the tensor-to-scalar reduction, not a metric derivation by Lean, state existence or comparator replay.

```python
from itertools import product
from math import pi
n=0
for v,u,z,j,w in product(range(1,6),repeat=5):
    H=-u; X=u*u+v*v; Y=-v*(z+v)
    Y1=-u*(z+v)-v*(j+u)
    Y2=-z*(z+v)-2*u*(j+u)-v*(w+z)
    rp=v*v*Y2-2*v*u*Y1-4*(u*u+v*z)*Y
    # Independent Ricci endomorphism and scalar: R = 6(2u^2+v^2-vz)
    A=3*(u*u-v*z); L=3*u*u+2*v*v-v*z
    R=A+3*L; R1=6*(3*u*z+2*v*u-v*j)
    R2=6*(3*z*z+2*u*j+2*u*u+2*v*z-v*w)
    dt=v*R1; dtt=v*u*R1+v*v*R2
    box=-dtt-3*H*dt
    def D(e,g,b):
        ric=g*e
        t1=2*b-2*g*box+g*R*R//2-2*R*ric
        t3=g*(e*e-2*R*e//3-(A*A+3*L*L)//2+R*R//4)
        return ric-g*R//2+al*t1//6+be*t3
    for al,be in [(0,0),(1,0),(0,1)]:
        rho=D(A,-1,dtt); pressure=D(L,1,-H*dt)
        F=1-(2*be+4*al)*X-2*al*Y
        assert rho+pressure == -2*F*Y+2*al*rp
        assert rho == 3*X-3*be*X**2+al*(3*Y*(Y+2*X)-H*dt)
        n+=1
print(n, 'tensor comparisons')
b=1e-6/(360*pi)
print('alpha*h^2 beta*h^2 C*Xi f F:', *(f'{q:.10g}' for q in (-18*b,62*b,312*b,1+72*b,1-52*b)))
```

Observed output (second line rounded):

```text
9375 tensor comparisons
alpha*h^2 beta*h^2 C*Xi f F: -1.591549431e-08 5.482003595e-08 2.75868568e-07 1.000000064 0.999999954
```
