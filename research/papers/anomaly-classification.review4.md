# A01 · Independent physical-relevance review (agent)

**Verdict: REVISE / HOLD external submission.** I agree with the restricted mathematical reading of Theorem 1, not the second report’s publication recommendation under the current checklist. No disproof of self-consistent semiclassical achronal ANEC follows. In fact **every strict witness in the displayed cover has a negative null-Ricci coefficient somewhere**. This concerns the witnesses, not the existence of better ones. Human review by a QFT-on-curved-spacetime specialist remains necessary.

**Evidence, in order.** [Draft](anomaly-classification.md) v2, 554 lines, 32,146 bytes, actual SHA-256 `a0352f9f732453f27e300d1ab804a61826624831644edc5443c1288211faff1a`. The [first report](anomaly-classification.review.md) (report hash `5f7a3484d6e54b309f5204e2743111620351eef5a839e43192d562e5138e43e1`) identifies v1 as `52415e1b2aded46346daefc804057b06c6f411ff9751f939bf32ac58a56b050a` (not independently recovered); the [second](anomaly-classification.review2.md) (`06a539b9078462c1e77b2be6eddb185ddf43a805f2f36d1bb4e2587c04ea8fd6`) identifies this v2. [Ledger](../../DISCOVERIES.md) snapshot `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a`, especially lines 46–80, 99–115, 399–409. Results below are independent analysis, not changes to those artifacts or to the formal statement.

## 1. Regime and failure of the stronger application

Use draft equations (1)–(20), except for the following notation to avoid collisions:

| Symbol | Meaning |
|---|---|
| $P,N$ | Residual $rr$ component (10), null coefficient (7) |
| $p,\nu$ | Flat rate ratio $\mu/h$; inverse variation length $\mu$ flat, $c$ curved |
| $D$ | $\max(\|\alpha\|,\|\beta\|)$, dimension length squared |
| $f_R,J$ | $1-\alpha R/3=1-2AF$; $f_R-2BX$, respectively (not the draft’s $F=2X+Y$) |
| $\kappa,\ell_P$ | $8\pi G_N$, $\sqrt{G_N}$ with $\hbar=c_{\rm light}=1$ |

**R2/S01a.** Before setting $\kappa=1$, (1) is in Einstein units, i.e. physical stresses multiplied by $\kappa$. In [5]’s conformal-vacuum prescription, with counts of real conformal scalars, massless spinors in the 11-weight convention and vectors, respectively,

$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(N_0+6N_{1/2}+12N_1,\ N_0+11N_{1/2}+62N_1).
$$

For example [3] gives the same positive equal pair for one scalar, not a negative Euler-slot coefficient. This is a prescription, not universal field content for the plane. With $T_{ab}=-2\delta W/(\sqrt{-g}\,\delta g^{ab})$, adding $s\int\sqrt{-g}R^2$ to $W$ shifts $\alpha$ by $-12\kappa s$ and leaves $\beta$ fixed. Specify the side of the equation and any compensating gravitational coupling. A negative $\beta$ mirror is not obtained with these field counts. Conformal-vacuum formulas do not establish boundary conditions or a state on an arbitrary static domain.

For either causal type $|R|=6F$; $R_{abcd}R^{abcd}=12[(X+Y)^2+X^2]$ by the two sectional curvatures in §2. The distinguished base has unit absolute norm, and $Y$ is fixed by the Ricci eigenvalue splitting. Hence $|Y''(0)|/Y(0)=2\nu^2$ measures variation along a unit base geodesic, even if $R$ is constant. The following are **analytic suprema**, not grid maxima:

| Recipe | $\sup \|R\|$ | $\nu^2$ | $\inf J$ (minimum of centre and limiting end) |
|---|---:|---:|---|
| Flat, including (17) | $6h^2\max(p,2)$ | $p^2h^2$ | $\min(1-2Aph^2,1-(4A+2B)h^2)$ |
| Curved $C=2K$, including (20) | $24K$ | $2K$ | $\min(1-(6A+2B)K,1-(8A+4B)K)$ |

Indeed $F=h^2[p+(2-p)\xi]$ or $K(3+\xi)$, affine like $J$. For $\inf f_R$ omit the explicit $B$ terms **at fixed geometry**. On (20) with $\alpha=0$, $K=3/(4|\beta|)$: $|\beta R|=\frac92(3+\xi)$, **$27/2$ at the centre, approaching 18 but never reaching it**. Here $f_R=1$, $\inf J=-2$, $|\beta|\nu^2=3/2$. The §5 alternative instead gives $\sup|\beta R|=96$, $|\beta|\nu^2=8$. Its flat branch gives $\sup|\alpha R|=48$, $|\alpha|\nu^2=64/3$, $\inf f_R=-15$; for $\alpha=\beta>0$, $\inf J=-17$. For $n$ scalars the latter curvature and rate in Planck units are $48(360\pi)/n$ and $(64/3)(360\pi)/n$ respectively; the former tuned $\alpha=0$ curvature is $18(360\pi)/n$. Large multiplicity can lower Planck ratios without making the retained correction perturbative. Equation (17)’s sum of 1 and inverse coefficients requires dimensionless numerical inputs in a fixed length unit; the homogeneous alternative avoids that convention.

Test **both** $D\sup|R|\ll1$ and $2D\nu^2\ll1$. No listed branch survives. In (15) for $A>0$, $Dp(3-p)h^2\ge1/2$ gives $Dh^2\ge2/9$; for $A<0$, $p>3$ and $B+Ap(2p-3)\le D$ give $Dh^2\ge1/2$. Both flat recipes have $p>2$. In (19), $C(B-A)\ge1/2$ gives $DC\ge1/4$ even before setting $C=2K$, and $\sup|R|=12C$. These are sufficient diagnostics of failure of this specified smallness test, not a universal validity cutoff or exclusion of other solutions.

**New A01-P1 (open): quantify the coupling obstruction in §6.** Along (12), (7) gives $N/w^2=J R_{kk}-d^2 f_R/d\lambda^2$. The endpoint derivative $-2AF'/w$ vanishes at both ends; all terms are integrable by the profiles. As $R_{kk}=-2Y/w^2<0$ and the recipes have $N>0$, integration forces $J<0$ somewhere. This is not a stability theorem or an identification with a measured Newton constant. It rules out simply importing these examples into a positive-$J$ subclass. The rates also diverge on scaling the homogeneous pair to zero: no perturbative Einstein branch has been shown. [1]’s physical conclusion does not follow in reverse.

## 2. Residual versus matter (R5)

Call $G-T^Q$ the **residual**, not assumed classical matter. $G$ and $T^Q$ each fail NEC, WEC, DEC and SEC at every point of all four witnesses: their null coefficients are $-2Y$ and $-2Y-N$, and a base-crossing null direction always exists. Static tangential saturation does not save NEC. At the stated Minkowski zero-source control all three tensors satisfy all four conditions.

For the residual, NEC holds everywhere. The exact remaining tests (expressions must be nonnegative everywhere) follow from the orthonormal density and principal pressures; DEC includes WEC, SEC includes NEC.

| Geometry | Density; pressures | WEC | DEC additional | SEC additional |
|---|---|---|---|---|
| Flat or round cosmology | $P$; three $N-P$ | $P$ | $2P-N$ | $3N-2P$ |
| Plane or AdS static | $N-P$; $P,P-N,P-N$ | $N-P$ | $N-2P$ | $2P-N$ |

This decides any parameter choice without sampling. Write $z=1-\xi$, $N=n_1z+n_2z^2$ from (15)/(19). Equation (9) gives $P=P_\infty+3b(n_1z+n_2z^2/2)/(2\nu)$ with $b=h$ or $c$, $P_\infty=3b^2(1-Bb^2)$. Check each quadratic at both endpoints and any interior minimum (a negative limit fails at finite radius). Thus the stronger conditions are parameter-dependent, not certified blanket claims. The four instances below give global **NEC/WEC/DEC/SEC**, with 0 meaning violated somewhere, not everywhere.

| Parameters in signed variables | Cosmology | Static mirror |
|---|---|---|
| §5 flat $A=B=3,h=1,p=8/3$ | 1000 | 1000 |
| (20) curved $A=0,B=3/4,K=1$ | 1001 | 1100 |

**New A01-P2 (open): distinguish no prescribed matter from no possible realization.** For these strict recipes a canonical scalar can actually be reconstructed in Einstein units. Set $\psi'=\sqrt N$, $V(\psi(r))=\varepsilon(P-N/2)$. Then $d\psi\otimes d\psi-g[(\nabla\psi)^2/2+V]$ has exactly the two required blocks, and $P'+3HN=0$ implies $\Box\psi=V_{,\psi}$ since $\psi'\ne0$. The potential is smooth on the open field range by inversion; near either end $\psi$ differs from its limit by an analytic function of $e^{-\nu|r|}$ with nonzero linear term (strict limiting bracket), so $V$ extends locally there. This solution-dependent potential need not be positive, universal, or stable. A particular microscopic model and a compatible global quantum state remain unestablished. Do not infer a fixed radiation or vacuum realization.

## 3. Cuts, extensions and causality (R6/S01b)

* **Flat cosmology and full round extension.** The hemisphere is a genuine cut: from near its equator a null ray can exit in finite conformal and affine time; diamonds can accumulate there. On $\mathbb R\times S^3$ the total conformal duration is $\pi/(cw_0)<\pi$. Every segment of the selected great circle has spherical distance exactly $\Delta\theta$; an absolutely continuous timelike shortcut would have spatial length strictly smaller. The same argument uses Euclidean distance for flat slices. The tensors and all tests in §2 extend unchanged by homogeneity. Complete spatial slices and finite conformal speed force every inextendible causal curve through each cosmic time slice (a finite time endpoint would have a spatial limit). For any geodesic, $w^2$ times its spatial velocity is parallel along the projection, of constant norm $L$; $\dot t^2=L^2/w^2-g(\dot\Gamma,\dot\Gamma)$. Both speeds stay bounded since $w\ge w_*>0$; over finite affine intervals the base and spatial position stay in compact sets, so the geodesic ODE continues, including for spacelike tangents. Both full cosmologies are globally hyperbolic, geodesically complete and $C^0$-inextendible by [11]. The sphere is **not** the certified single chart; this does not give a globally hyperbolic classification for the plane.
* **New A01-P3 (open): distinguish the two static cases.** Both charts fail global hyperbolicity by §6’s finite-distance face test. The flat slab is already geodesically complete: with fibre parameter $ds/d\lambda=w^{-2}$ the fibre is a complete geodesic, of constant signed squared speed $L_s$, and $\dot r^2=g(\dot\Gamma,\dot\Gamma)-L_s/w^2$ stays bounded. The same proof works after extending the Poincaré fibre to universal-cover AdS$_3$ (its unit quadric geodesics satisfy $q''=L_s q$ and lift for all parameters). The original patch is incomplete: at $r=0$, $H=0$, a fibre null line $t=e^y$, constant $z$, reaches $e^y=\infty$ with finite $\int^\infty d(e^y)/(e^y)^2$. The extended tensors still obey the same tests by slice symmetry.
* In global AdS coordinates centre the fibre timelike geodesic of (12) by an isometry, so $\rho=0,\tau=\theta$. After conformal rescaling the optical spatial metric is $d\rho^2+\sin^2\rho\,d\varphi^2+\cos^2\rho\,d\theta^2$, $0\le\rho<\pi/2$. It maps isometrically locally into the unit sphere by $(\sin\rho\,e^{i\varphi},\cos\rho\,e^{i\theta})$. Thus every competing spatial path has length at least $|\Delta\theta|<\pi$ between the ray endpoints, excluding a timelike shortcut in the extension. Noncompact diamonds persist at a finite optical face. Geodesic completeness rules out smooth proper extensions of the two complete static models (a convex normal neighbourhood across a boundary would give an escaping finite geodesic); **continuous** inextendibility is unchecked, as [11] needs global hyperbolicity. None of these extension arguments is a Lean receipt.

## 4. Primary comparisons and request dispositions

Numbers [1]–[10] follow v2; links point to texts checked, not claims of priority.

* **R10a closed as attribution and scheme; S01c open separately.** [Nakayama 1211.4628v1](https://arxiv.org/pdf/1211.4628v1), PDF (2), (6)–(7), (10)–(12), (15)–(18), [HTML (22)–(24), (27)–(28)](https://arxiv.org/html/1211.4628v1): the radial contraction reverses the printed $I$ difference; matching only (16) puts $a$ in the $\beta$ slot, not the trace identification. With $x=f'^2,y=f''$ the mixed Ricci eigenvalues $u=-3(x+y),v=-3x-y$ give $(u-v)[-(u+v)+2(u+3v)/3]=4xy$ for $\bar H^r{}_r-\bar H^t{}_t$. The factor $2a$ then gives $8axy$ versus the displayed $4axy$. Keep this a convention check, omit the published-error implication absent human adjudication. The positive-slope flow is not these throats. [10, §2 (12)–(15)](https://arxiv.org/pdf/hep-th/0307187v1) uses a **negative** Weyl derivative in (13), accounting for its $+12$ vs the action variation $-12$.
* **R10b,c closed** (§6, §5). Once $H'\le0$, any nonzero $H$ bounds one affine tail by an exponential. For $\beta>0$ an upward crossing of two interior levels between the thresholds is impossible, even with a threshold plateau. The alternative cover has $L_0=26/3,L_1\ge2/3$ and $M_0>2/3,M_1>74/3$; no seam pole required. **R10d open**, see R1.
* [1, Condition 1 and PDF p. 3](https://arxiv.org/pdf/0705.3193v2) explicitly restricts semiclassical validity. [2, §I.C (1.9)–(1.12), pp. 5–7](https://arxiv.org/pdf/gr-qc/9602052v2) studies reduced perturbations about flat space with long scales and transverse smearing, unlike (3). [3, §III (28)–(32), (37)–(42), §V](https://arxiv.org/html/0910.5925v2) has $\bar I=H^{(1)},\bar H=-H^{(3)}$, $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$; prescribed geometry, not a residual test. [5, (2.13), (3.1)–(3.2), (4.1)–(4.6), (4.11)](https://arxiv.org/pdf/2308.11040v1) flips $H^{(3)}$, has a conformal vacuum plus possible radiation, and rejects the divergent de Sitter branch; massive-field nonlocal terms are not (1).
* [6, preprint (2)–(5)](https://arxiv.org/pdf/2510.13971v2) assumes bounded curvature; [7, (2.6), Theorem 1 (3.4)–(3.5)](https://arxiv.org/pdf/2605.18965v2) uses complete flat/open slices, two-sided null completeness and an endpoint-sensitive alternative to assuming convergence. Our flat cosmologies meet these hypotheses; the total sign is not the residual classification. [8, (2)–(6)](https://arxiv.org/pdf/hep-th/0602260v2) reverses potential and slice curvature, not two anomaly coefficients. [11, Galloway–Ling–Sbierski, Theorem 1](https://arxiv.org/pdf/1704.00353v4) applies only as specified above.
* **S11a open.** Primary equations **unchecked**: [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757) and [4, Anderson](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271) returned 401 (ADS copies 403); [Starobinsky](https://www.sciencedirect.com/science/article/pii/037026938090670X) PDF 403. In particular do not count §1.2’s detailed [4] matching assumptions as verified. No abstract substituted.
* **S11b partial.** [12, Simon dissertation, ch. 3 (3-1)–(3-2), (3-14)–(3-16)](http://cansl.isr.umd.edu/simonlab/pubs/SimonUCSBPhDThesis1990.pdf) discusses division by the perturbation parameter and exclusion of nonperturbative solutions; standalone [1990](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.41.3720) and [1991](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.43.3308) papers inaccessible (401). [13, Parker–Simon (3.1)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002v1) reduces radiation plus $\Lambda$ to first order in $\hbar$; their (3.4) has opposite $H^{(3)}_{tt}$ and (3.8) assumes nonzero speed in the derivation. [14, Santos et al. (6)–(14)](https://arxiv.org/pdf/0708.0411v2) separates matter and focusing with positive action derivative; in draft conventions $\beta=0$ gives metric action density $R-\alpha R^2/6$, whose derivative need not be positive here. [15, Hawking–Hertog–Reall (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4) continues a sphere to a closed cosh solution with $cw_0=1$, precisely $Y=0$, not (18)’s strict case.
* **R2, R5, R6, S01a,b open in v2** despite the independent calculations above. Add the numerical regime, complete-ray-only and domain qualifications to the abstract. **R3, R4** are A02-specific; analogous variation and extension tests here do not dispose of A02. **R7/S10a–c:** retain the distinct unrestricted chart theorem, cross-reference one shared FRW reduction and hypothesis map instead of duplicating a cosmology synthesis. A01 is an exact model theorem, not a physical or replay-method claim; the dictionary, open cells and common notation are outstanding. Keep P05 separate. **R9 satisfied here**: no engineering or Alcubierre application in title or abstract. **New A01-P4 (minor, open):** use the common template and notation table; separate (9)’s $p$ from (17)’s rate ratio and the series’ null coefficient from (5)’s $F$. Retain numbered references with versions.

## 5. Formal boundary and reproducible check

**R1/R10d open, internal-only, not publicly replayable from v2.** Existing `proof_status` for `anec-m2-iff` only. Reconstructed numbered files with final LF: `Challenge.lean` (260 lines) `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`; `src/Main.lean` (6,129 lines) `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`. Project created 2026-12-11 21:48 UTC; same hashes on #67 plain (21:57) and #71 paranoid (22:05), accepted exit 0. Recorded `nanoda`, `lean-default`, plus `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron` on #71; root axioms `propext`, `Classical.choice`, `Quot.sound`. Internal toolchain `leanprover/lean4:v4.35.0`, lakefile requests Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; status denies manifest and comparator config, so resolved graph and config unchecked. No public exact challenge-first archive, full sources, pins, receipts, revision chain or replay procedure established by the cited materials.

First 242 lines agree. Challenge 19–64, 103–134, 154–221 match curvature, coordinate affine completeness, absolutely continuous timelike competitors, all components, $L^1$, one domain conformal factor and residual NEC. Challenge 253–254 = Main 6094–6095, first conjunct only; 6099–6114 splits the signs. The other WEC clauses are not an iff. No assertion about matter, extensions, strict pointwise signs or scales follows from this conjunct alone.

**S12a–c/R8.** This is only the physical report. Require a separate same-digest correctness report with its own calculation, ordered revision archive and request-by-request recheck. The shared reduction check below starts from (8)’s Ricci eigenvalues and the scalar Hessian, not a coordinate derivation of (8). Preserve a reproducible connection-to-tensor reduction for release. No human sign-off or new proof run.

**Independent calculation.** Python 3 standard library; run `python3 -` with the block on stdin. Executed in isolated Python. $x=\xi$, $u,v$ are mixed Hessian eigenvalues of $R$; $a,b$ are mixed Ricci eigenvalues. For these two recipes all tested entries are at most quadratic ($|BR|$ affine); interpolation and a vertex test are exact under that algebraic bound, not a finite-grid proof of the tensor identities. The endpoint $x=1$ is a limit. Not a Lean certificate.

```python
from fractions import Fraction as Q
for j in (0,1):
    h2,p,A,B = (2,1,0,Q(3,4)) if j else (1,Q(8,3),3,3)
    for e in (1,-1):
        rows=[]
        for x in (0,Q(1,2),1,Q(1,3)):
            X=h2*x+j*(1-x); Y=(h2*p-j)*(1-x)
            a,b=3*e*(X+Y),e*(3*X+Y)
            R=a+3*b; d=2*h2-h2*p-j
            u=-12*d*h2*p*p*(1-x)*(1-3*x); v=-12*d*h2*p*x*(1-x)
            def residual(z,t):
                I=2*t-2*(u+3*v)+R*R*Q(1,2)-2*R*z
                J=z*z-2*R*z*Q(1,3)-(a*a+3*b*b)*Q(1,2)+R*R*Q(1,4)
                return z-R*Q(1,2)+e*(A*I*Q(1,6)+B*J)
            P=-e*residual(a,u); N=P+e*residual(b,v)
            assert N==Y*((1+3*x) if j else (Q(26,3)+76*x))
            rho=P if e==1 else N-P
            rows.append((abs(B*R),1-A*e*R*Q(1,3)-2*B*X,N,rho,2*rho-N,3*N-2*P if e==1 else 2*P-N))
        def low(y):
            c,m,z,t=y; a=2*(z+c-2*m); b=z-c-a
            assert a/9+b/3+c==t
            return min(c,z,c-b*b/(4*a)) if a>0 and -2*a<b<0 else min(c,z)
        cols=list(zip(*rows))
        print(j,e,max(cols[0]),low(cols[1]),*[int(low(y)>=0) for y in cols[2:]])
```

Observed output: slice, sign, $\sup|\beta R|$, $\inf J$, four residual tests in table order (NEC holds in all rows; $2\rho-N\ge0$ then implies WEC).

```text
0 1 48 -17 1 0 0 0
0 -1 48 -17 1 0 0 0
1 1 18 -2 1 0 0 1
1 -1 18 -2 1 1 0 0
```
