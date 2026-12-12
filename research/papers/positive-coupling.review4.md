# A03 · Physical-relevance review (agent, fourth report)

**HOLD — revise before submission.** I agree with the earlier sign corrections, not with unconditional publication. The two chart counterexamples survive my physical checks **as exact local laws**. None of the three rows, or its mirror, is weak on both coefficient and variation scales; the positive null multiplier can be below one percent. There is a constructive classical scalar interpretation, but no demonstrated controlled semiclassical counterexample. Human review by a QFT-on-curved-spacetime specialist is essential.

**Object:** [positive-coupling.md](positive-coupling.md), 29,623 bytes, SHA-256 `385fd92010ddd66d57bc4aa53cbb541a0b3c7613d9850e164928cf40cadb1d44`. Physical relevance only; no comparator rerun. Calculations and extensions below are independent analytical or rational checks, **not Lean certificates**.

## 1. Physical stress test (§§2–7; S03a–c)

Use the draft's signs, $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, stresses multiplied by $8\pi G_N$. Use one notation table in the paper; separate $G_N$ from $G_{ab}$, the anomaly coefficient $d$ from the rank-one weight in (2), and the normal coordinate from the Table 1 integers.

| Symbol here | Meaning |
|---|---|
| $c,x$ | Profile frequency (inverse length), $x=\tanh^2(c t)$ or $\tanh^2(c s)$ |
| $u,B$ | $\|\alpha\|c^2,\ \|\beta\|c^2$; report signs separately |
| $X,Y,W$ | §3 scalars of the common profile, $W=Y+2X$; use the **closed** signs for coefficient products below |
| $D,\rho,p,N$ | Residual $D=G-T^Q$; closed density, pressure and $N=\rho+p$ |
| $f,F$ | Scalar and rank-restricted null Ricci multipliers, not a measured Newton constant |

**S03a — bounded here; missing in draft.** On the compactified profiles I obtain

$$
0.00657\le\min F<0.040,\quad 1.06<\max 2|\beta|X\le1.19960,
\quad |\beta R(0)|>6.77.
$$

These hold for **every** interpolant, not just endpoint samples. Bound the two sides that need interior witnesses at $x=1/4$ and use affinity of (8) at fixed $x$ for the rest. Thus none passes $F\ge1/2$; the general strengthened conjecture is **open**. Dropping $H^{(1)}$ at fixed geometry gives $1-2|\beta|X(0)<0$, not an order-reduced solution. In the notation of [the synthesis, §4](frw-classification.md), $C\Xi(0)=12(B-2u)10^6/K^2>27/5$; that smallness hypothesis also fails.

For an explicit **joint** test require $\sup\max(2|\beta|X,|\beta R|)\le0.1$ and $V_j=|\alpha|^{j/2}\|\partial_n^j Y\|_\infty/\|Y\|_\infty\le0.1^j$, $j=1,2$, with $n=t$ or $s$ the proper coordinate along the comoving or warp normal. These are diagnostic choices, not universal EFT cutoffs. No division at local zeros. The attachment bounds $\|Y\|_\infty\le c^2/2$; testing the first derivative at $\tanh(c n)=1/2$ and the second at zero yields **$V_1>0.11$, $V_2>0.08$**. Both derivative tests fail separately. At fixed profile the characteristic length $1/c=\sqrt{|\alpha|/u}$ cannot become parametrically long relative to $\sqrt{|\alpha|}$ by replication of fields. No conclusion about all other profiles.

**S03b — stronger result available; add proof.** In the same normalization, on every row

$$
\rho/c^2\ge3(1-B)\ge1.9446,\qquad (1-x)/200\le N/c^2\le\rho/c^2.
$$

The first inequality is sharp in each tail. No absolute floor as $c\to0$ and none for $N$ even at fixed $c$. Hence $-\rho\le p\le0$. In the following table Y means everywhere, N means fails somewhere, not everywhere. These results apply on the natural extensions too.

| Geometry and tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Closed $D$ | Y | Y | Y | N |
| Static $D$ | Y | N | N | Y |
| Either $G$ | N | N | N | N |
| Either $T^Q$ | N | N | N | N |

Closed SEC fails since $\rho+3p\to-6c^2(1-B)$. Static principal data are $(p;\rho,-p,-p)$: the NEC sums are $N,0,0$, the SEC sum is $\rho-p$, and $p$ is negative in the tails. The negative total integral forces local NEC failure, also for $T^Q$ by subtraction; the other three conditions imply NEC by continuity. Energy conditions of an additional state term or of any **unmatched** quantum theory are unknown.

**New A03-P1 — distinguish residual from an actual field.** Calling the residual ordinary matter by definition is unnecessary. The strict finite-point inequality lets one construct a canonical minimally coupled scalar in gravitational units: $\partial_n\varphi=\sqrt N$, $V(\varphi)=\rho-N/2$ for the closed solution and its **negative** for the mirror. Indeed $D_{ab}=\partial_a\varphi\partial_b\varphi-g_{ab}[(\nabla\varphi)^2/2+V]$ gives (4) and (15); the gradient never vanishes at a finite point, so conservation implies the Klein–Gordon equation. The potential is single-valued by monotonicity. At each end use $h=\mathrm{sech}(c n)$: $N/c^2=h^2$ times an analytic strictly positive function of $h^2$ by the attachment. Thus $d\varphi/dh$ is regular and nonzero there, and $V$ extends analytically past either limiting field value. This gives a background-dependent reconstructed potential, not one fixed theory for the whole interval or a stability proof. Include this argument or use “residual” throughout, including the abstract.

**S03c — scheme matters even for the same fields.** From [7, (3.1)–(3.9)] and [13, (2.3)–(2.11)], for real conformal scalars, Dirac fermions and vectors $(n_s,n_D,n_v)$,

$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+6n_D+\nu n_v,\ n_s+11n_D+62n_v)+(\Delta\alpha,0).
$$

Use half the Dirac weights for Majorana. Here $\nu=-18$ in [7] versus $+12$ in [4]; [13] explicitly compares both after (2.8). A finite matter-action addition $\lambda\int\sqrt{-g}R^2$ with $T=-2\delta S/(\sqrt{-g}\delta g^{ab})$ shifts $\alpha$ by $-12(8\pi G_N)\lambda$ using [4, (2.13a)]. It cannot reverse the Euler coefficient. For $(12,0,1)$ the pairs in common units are $(-6,74)$ versus $(24,74)$, latter outside Theorem 1 unless shifted by $-30$ in those units. Neither realizes Theorem 2. For $m$ copies in the first scheme, $r=37/3$, $u=2044287/98150000$ by (5), $c^2\ell_P^2=60\pi u/m\simeq3.926/m$, $R(0)\ell_P^2=6[2.64+(1000/680)^2]60\pi u/m\simeq113.13/m$. One copy is already trans-Planckian; even many copies leave the preceding dimensionless obstructions unchanged.

**New A03-P2 — address the full-tensor route, not just trace matching.** In [4, (4.1)–(4.3)] setting classical radiation to zero selects a conformal-vacuum **tensor** on closed RW. Their $H^{(3)}$ is opposite; after the specified finite shift this is a concrete candidate for (1), not evidence that a state is impossible. For homogeneous isotropic conserved tensors the ambiguity at fixed trace has density $C_{\rm rad}/a^4$ by conservation. Identify the state, subtraction prescription and radiation constant on the full sphere, check Hadamard/global and restriction hypotheses, and justify any truncation before making a physical claim. Alternatively explicitly decline that application. No corresponding state follows on the AdS sector. No disproof of [1, Condition 1] follows from §2.

## 2. Tensor and extension checks (§§3, 5–6; R4, R6)

Reproducible normal-sign reduction: write $g=e\,dn^2+b^2\gamma$, $e=-1,+1$, slice curvature $-e$, $H=b'/b$. The mixed symbols are $-eHg_{ij},H\delta^i_j$. Then $R_{nn}=-3(X+Y)$, $R_{ij}=-e(3X+Y)g_{ij}$, $R=-6eW$, $R_{ab}R^{ab}=9(X+Y)^2+3(3X+Y)^2$. For a normal scalar $Z$, $\nabla_i\nabla_jZ=eHZ'g_{ij}$, $\Box Z=e(Z''+3HZ')$. Inserting in (1) gives $H^{(1)}_{nn}=-6HR'-18eYW$, $H^{(3)}_{nn}=3eX^2$. With couplings $-e(\alpha_c,\beta_c)$, $D_{nn}=\rho$ and $D_{ij}=-epg_{ij}$ by (3), $R_{kk}=-2Y(k^n)^2$. Substitution of $X'=2HY$ and $W'=Y'+4HY$ gives $\rho'+3HN=0$ without division by $H$. This reproduces both reductions; include the signs alongside the runnable polynomial check.

* **Closed.** The hemisphere loses other rays at its equator. In $\mathbb R\times S^3$ every designated segment has length $\Delta\eta<\pi$, the round distance, excluding even external timelike shortcuts. The signs are homogeneous. The full product has Cauchy slices as in §5. For **any** geodesic $a^4|p'|^2=E^2$, $t'^2=E^2/a^2-g(k,k)$; bounded velocities and compact slices exclude finite-parameter escape, also for spacelike curves.
* **Static.** At fixed $s,z$ take $y=\tau>0$; the null fiber curve has finite future affine length proportional to $\int_1^\infty dy/y^2$. Replace the fiber by universal AdS$_3$, not periodic AdS. In global coordinates the conformal metric is $-dT^2+d\chi^2+\sin^2\chi\,d\psi^2+\cos^2\chi\,d\eta^2$, $0\le\chi<\pi/2$. The designated line is $\chi=0,T=\eta$ (Poincaré coordinates $y=\sec T,\tau=\tan T,z=0$). The spatial metric embeds in the unit sphere via $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$; distance below $\pi$ again excludes shortcuts. This tests the extension directly. It remains non-globally-hyperbolic: at fixed $\eta$ a diamond between center times $\pm2$ reaches arbitrarily close to $\chi=\pi/2$. The same local signs persist. Along every geodesic, $b^4\widehat\gamma(y',y')=J$ is constant for fiber path $y$, $s'^2=g(k,k)-J/b^2$, and the fiber is geodesic in parameter $\int b^{-2}d\ell$. The universal fiber is complete (on the unit hyperboloid the ambient equation is $Z''=\langle Z',Z'\rangle Z$ with constant coefficient; lift its solutions). The lower bound on $b$ bounds both rates; $s''=J b'/b^3$ extends at finite parameters. No boundary condition for quantum fields is supplied by this construction.
* Both enlarged metrics are thus geodesically complete and **$C^2$-inextendible** as connected same-dimensional spacetimes: in a proper extension join an interior point near a boundary point to it in a convex normal neighborhood; first exit gives a finite incomplete geodesic. No claim about $C^0$ extensions. The chart negations, not these extensions, are the formal conclusions.

## 3. Numbered dispositions and primary-text comparisons

Numbers [1]–[9] follow the draft. “Closed” refers to this text only. The later synthesis does not close requests on A03.

* **R12a closed as originally framed**, §§2,7: $\mathrm{tr}\,H^{(3)}=E_4/2$, so $(\alpha,\beta)=8\pi G_N(d,2a_{\rm E})$ before shifts. [7 v3, (3.1)–(3.9)](https://arxiv.org/pdf/0712.2786v3) separates the state contribution; [4 v1, (2.13), (4.1)–(4.3), §III](https://arxiv.org/pdf/2308.11040v1) uses the opposite $H^{(3)}$, plus sign and higher-derivative closed RW backreaction; [3 v2, after (14), Fig. 4](https://arxiv.org/pdf/2012.10554v2) addresses the finite ambiguity and numerical bounces, not the simultaneous inequalities. S03c remains broader.
* **R12b closed**, §§1,6: [6 v2, (2)–(4) and following paragraph](https://arxiv.org/pdf/hep-th/0602260v2) reverses curvature and scalar potential, not two anomaly coefficients. [7, (2.2), §3.1 n. 6] excludes the AdS fiber from its horizon argument. [9 v1, (2), before (13), (15)–(18)](https://arxiv.org/pdf/1211.4628v1) uses flat slices and removes the derivative anomaly; its flow inequality is not this ANEC claim. **R12c closed**, §2 after (3): rank gives uniqueness, not differentiability; the qualified product rule has the correct plus sign. [8 v2, (2.8)–(2.11)](https://arxiv.org/pdf/gr-qc/0003025v2) retains boundary/pole terms in a different scalar theory.
* **R12d open, recommend adding even in an appendix:** [10, Pujolàs v2, (2), (16), (18), (25)–(30), n. 6](https://arxiv.org/pdf/0809.0005v2) treats AdS-sliced walls, with boundary-dependent Casimir energy determined self-consistently from conformal width and no finite $R^2$ term. A03 instead prescribes a smooth profile with both coefficients reversed, without such a state or boundary prescription. **R12e open** with R1.
* **R1 open** (below). **R2 open**: include scheme, frequency, central amplitude, minimum multiplier and failure of scale separation in abstract and body. **R3, R4, R6** originally concern siblings; their A03 analogues are answered above, not yet incorporated. No cut needed to protect the residual signs. **R5 open**: add the table and resolve A03-P1. **R7 / S10a–c partial**: prefer [the shared FRW synthesis](frw-classification.md) §§3–5 for the common reduction, hypotheses, curvature branches and open cells. Keep A03’s explicit rational counterexample interval and ray construction there or as a technical companion, mirror as appendix unless independently motivated. Keep P05 separate. This is a model theorem, not a replayable method or semiclassical prediction. **R8 open**: human specialist required. **R9 passes thematic separation**, but the abstract omits the chart cuts, Schouten restriction and numerical severity.
* **S03a,b,c** results in §1 above, still open for revision. **S03d partial**: (2) already states the pointwise rank-at-most-one remainder with unconstrained covector, not a generic gravity coupling. Surface this in the abstract and motivate or move §6. **S03e partial**: §4.3 verifies chosen numbers, not how profiles, rounding, cuts and endpoint scales were found. Publish that search and its acceptance/rejection criterion; the attached independent enclosures are not a search or a proof of optimality.
* **S11a unchecked.** Primary full texts unavailable here: [Fischetti–Hartle–Hu I](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271) (APS and harvest 401), [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) (publisher 403), [1981](http://jetpletters.ru/ps/1520/article_23236.pdf) (scan without extracted equations). No abstract or secondary citation substituted; no priority conclusion.
* **S11b partial.** [Simon 1991](https://doi.org/10.1103/PhysRevD.43.3308) and [1992](https://doi.org/10.1103/PhysRevD.45.1953) likewise unchecked (401). [11, Parker–Simon v1, (3.4)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002v1) substitute leading radiation-plus-$\Lambda$ dynamics through first order in $\hbar$; A03 neither imposes that source nor performs that expansion. [12, Santos–Rebouças–Alcaniz v2, (1)–(6)](https://arxiv.org/pdf/0807.2443v2) gives the metric Jordan-frame equation: for Lagrangian $R-\alpha R^2/6$, null projection gives (3) at $\beta=0$, not the mixed coefficient or A03’s residual conditions alone. [13, Hawking–Hertog–Reall v4, (2.3)–(2.11), (2.14)–(2.16), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4) gives both vector prescriptions, a radiation integration constant and a closed de Sitter continuation; that solution has $Y=0$, not the A03 profile.
* **Application check:** [1 v2, Condition 1 and next two paragraphs](https://arxiv.org/pdf/0705.3193v2) requires the total source and applicable semiclassical gravity; [2 v2, §III (37)–(42)](https://arxiv.org/pdf/0910.5925v2) prescribes a localized conformal perturbation, not the same backreaction. [5 v2, (2.6), Theorem 3(b)](https://arxiv.org/pdf/2605.18965v2) gives the finite-interval identity and finite-bulk case. Here $H$ bounded and $a\gtrsim\cosh(ct)$ make both bulk integrals finite and $H/a\to0$; $L<\pi$ then gives strict negativity by (13), not by convergence alone.
* **S12a partial**: this is the physical report with an independent calculation; require a separate correctness report on the identical digest. **S12b partial**: both tensor reductions above, chronology below; public artifacts still missing. **S12c open** pending individual revisions and R8.

## 4. Evidence revisions and limits

[Published tree 09bb91e](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers) lists the paper and reports, not a linked replay package. [First report](positive-coupling.review.md) SHA-256 `f84e690d6f5d28ae5b117c6ffdbe6018ab0ab5eab7e1a052f2bef5c1ad90b166` records v1 `8d116a903f9ad8b7cf3bd6a9e30ac1364c007c1dc7a7cd40d4751f53ff4ec1f6` (historical, not independently recovered), then revision to the digest at top, then [second report](positive-coupling.review2.md) `dc0461a864eefc975ea0278814595c44f419e9d59e4072aac522afa759b63d1b`. [Register](../../DISCOVERIES.md) snapshot `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a`, lines 42–89, 393–407; synthesis `0be3e7357931d4e70cc8dffb57c80a6fb8630049373962185ca4db05137d4efc`. The register summary is not the underlying external report. No extrapolation to $[7,28]$.

Read-only local `proof_status`: both challenges created 11 Dec 2026 UTC (closed 23:51, static 23:59), then accepted plain/paranoid 12 Dec UTC (closed 00:02/00:13, static 00:30/01:21), exit 0. Rehashed returned numbered challenges after removing line labels and restoring final newline, and submitted root code verbatim. SHA-256, challenge then `src/Main.lean`:

| Project / receipt pair | Digests |
|---|---|
| `anec-effective-coupling-wide` 120/121 | `27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b` / `8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b` |
| `anec-effective-coupling-static-wide` 123/128 | `94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71` / `b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816` |

Challenge lines 22–64, 103–134, 158–191, 199–237, 245–262 match the curvature sign, complete nonzero null tangent, AC timelike competitors, integrable **total** contraction, conserved smooth split, one chart-wide conformal representation and pointwise Schouten test. Closed 274–278 versus static 273–276 match the three versus two negations; closing proofs split at 14 and 20. Axioms and checker lists match §7. Local toolchain `leanprover/lean4:v4.35.0`, Mathlib requested `56a005855ea17e0b0958f73ec801ae140b0a1679`; `proof_status` denied both `lake-manifest.json` and `comparator.json`. **Internal-only, not publicly replayable on this evidence.** Link exact challenges first, then sources, resolved pins, checker versions/config, full receipts, replay instructions and ordered statement/proof/revision history.

## 5. Independent runnable calculation

Python 3 standard library, command `python3 -` with block on stdin, assertions enabled. Run in isolated eval. With $z=1-x$, code `g` is $q^2$, `X,Y,W` are corresponding numerators in units $c^2$ over `g`; `dx(p,k)` differentiates $p/q^k$ with denominator raised by one. `A` represents $(\ddot W-H\dot W)/c^4$ after removing $z/q^4$. `F,rho,N` are cleared numerators (the last **before** removing $z$). `pos` converts to Bernstein coefficients and bisects by de Casteljau; a negative endpoint or unresolved piece fails. Affinity extends polynomial inequalities to every interpolant, not endpoint extrema locations. Derivative checks use monotonicity in $u$ for each fixed profile. Not a repeat of the earlier 876 comparisons.

```python
from fractions import Fraction as R
from itertools import zip_longest, accumulate
from math import comb
class P(list):
 def __add__(a,b): return P(i+j for i,j in zip_longest(a,b,fillvalue=0))
 def __rmul__(a,s): return P(s*i for i in a)
 def __mul__(a,b):
  c=P([0]*(len(a)+len(b)-1))
  for i,v in enumerate(a):
   for j,w in enumerate(b): c[i+j]+=v*w
  return c
 def d(a): return P(i*v for i,v in enumerate(a) if i)
 def at(a,t): return sum(v*t**i for i,v in enumerate(a))
def check(b,depth=18):
 if min(b)>=0: return
 assert depth and min(b[0],b[-1])>=0
 l=[];r=[]
 while b:
  l.append(b[0]); r.append(b[-1]); b=[(v+w)/2 for v,w in zip(b,b[1:])]
 check(l,depth-1); check(r[::-1],depth-1)
def pos(p):
 n=len(p)-1
 check([sum(R(w*comb(k,j),comb(n,j)) for j,w in enumerate(p[:k+1])) for k in range(n+1)])
x=P([0,1]); z=P([1,-1]); t=R(1,4)
for K,cs,ends in [
 (680,[-820,485,-446,289,-129],[(10,2631,267,229),(14,1813,255,229)]),
 (760,[-558,223,-195,109,-57],[(14,2229,278,246),(20,1517,268,246)]),
 (821,[-388,101,-88,38,-24],[(20,1759,283,259),(28,1238,276,259)])]:
 q=P([1000]+cs); g=q*q; j=q+(-2)*z*q.d(); U=R(1,K*K)*z*g*g
 X=x*j*j+U; Y=z*(q*j+2*x*(q*j.d()+(-1)*j*q.d()))+(-1)*U; W=Y+2*X
 def dx(p,k): return q*p.d()+(-k)*q.d()*p
 m=dx(W,2); A=2*(P([1,-3])*q*m+2*x*z*dx(m,3)+(-1)*x*j*m)
 for r,s,i,h in ends:
  u=R(s,100000); B=r*u; F=g+2*u*W+(-2)*B*X
  rho=3*X*g+(-3)*B*X*X+(-3)*u*Y*W+12*u*x*z*j*m
  N=(-2)*Y*F+(-2)*u*z*A
  assert sum(N)==0
  PN=P(list(accumulate(N))[:-1])
  for p in [200*PN+(-1)*g*g,rho+(-3)*(1-B)*g*g,rho+(-1)*N,
            g+2*Y,g+(-2)*Y,W,5*g+(-1)*W,F+P([R(-4978757,1000)]),PN+P([-689885673]),rho+P([R(-456127914228267,10000)])]: pos(p)
  v=R(i,1000); w=R(h,1000)
  lo=int(100000*F.at(v)/g.at(v)); hi=int(200000*B*X.at(w)/g.at(w))+1
  pos(100000*F+(-lo)*g); pos(hi*g+(-200000)*B*X)
  assert 25*F.at(t)<g.at(t) and 200*B*X.at(t)>106*g.at(t) and 2*B*X[0]>g[0]
  assert 600*B*W[0]>677*g[0] and 60*(B-2*u)*10**6>27*K*K
  D=dx(Y,2)
  assert 9*u*D.at(t)**2*10000>4*121*g.at(t)**3 and 4*u*abs(D[0])*100>8*q[0]**3
  if K==680 and r==14: assert F.at(R(264156,1000000))<R(4978758,1000)
  if K==680 and r==10:
   assert PN.at(R(804641,1000000))<689885674 and rho.at(1)==R(456127914228267,10000)
  print(K,r,lo,hi)
```

Observed output (`K r lo hi`):

```text
680 10 3925 119960
680 14 753 115728
760 14 2781 113351
760 20 787 110205
821 20 2265 108561
821 28 657 106969
```

At each endpoint $10^5\min F\in[\mathrm{lo},\mathrm{lo}+1)$ and $10^5\max(2|\beta| X)\in[\mathrm{hi}-1,\mathrm{hi}]$. Across all rows the actual **polynomial** minima satisfy $4978.757\le\min P_F<4978.758$, $689885673\le\min P_N<689885674$, $\min P_\rho=456127914228267/10000$. These are not minima of transformed coefficients or normalized fluid variables. The upper witnesses are rational evaluations, not floating-point extremizers.
