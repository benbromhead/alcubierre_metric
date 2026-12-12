# A09b · Independent physical-relevance review

**Agent verdict: revise; hold submission.** The conditional curvature theorem survives this review. The abstract's flat monotonicity claim does not. The application is to a specified unreduced local law. None of the negative-average examples here passes even the amplitude part of the joint smallness test below. Conversely the closed residual is stronger than §5 establishes: the exact checks below give DEC and a constructive classical scalar realization. This is not a state construction, a Lean certificate, peer review or a priority assessment. Independent human review in quantum field theory on curved spacetime is required before submission.

**Revision lock.** [Draft](frw-classification.md), 27,680 bytes, SHA-256 `0be3e7357931d4e70cc8dffb57c80a6fb8630049373962185ca4db05137d4efc`; [original report](frw-classification.review.md) `4eb767a99628a8ae557332703aaea22663e0dfba2fbfa52f6f5fcc9c9ea6b374`; [register](../../DISCOVERIES.md) `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a` (lines 40–89, 386–407). Supporting revisions: [A03](positive-coupling.md) `385fd92010ddd66d57bc4aa53cbb541a0b3c7613d9850e164928cf40cadb1d44`, [A07d](closed-frw-rigidity.md) `4e1524e1be2763b73382406f0decedd0758e1c27c6bfd7ce13f094160efabeb7`, [A08a](flat-frw-rigidity.md) `8ad66b1d39e2dabdf6b90a83b8cf7c2b434f8caa4fcba7aa1a874e7dbdb5a50d`. The [older six-paper tree](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers) predates A09b. The original six-draft external review was not supplied there; S dispositions below concern the register, not an inferred external verdict.

## 1. What should change

| Request | Disposition on this digest |
|---|---|
| R19a | **Required; open.** In line 3 replace “hold only where” by “are required only at times with $Y>0$.” In II add **global** residual NEC. At $k=0,\alpha=1,\beta=-9,H=-t^3,a=e^{-t^4/4}$, I applies vacuously but (5) gives $\dot\Omega(0)=12$, $\dot\Omega(1)=-252e^{3/4}$. No monotonicity either way. Conversely $H=t,\alpha=1/4,k=\beta=0$ on $\|t\|<1/2$ gives $Y=N=1,F=1/2-t^2$: the entire axis in I matters. |
| R19b | **Required; open.** For the comparison on line 208 specify smooth full $\mathbb R^3$ slices, $\beta=0$, **global** $f>0,N\ge0$, and a two-sided complete null geodesic. All null geodesics use the same affine primitive up to scaling, and straight lines in the conformal slab are achronal. See [1–2] and P1 below. |
| R19c | **Open.** Add the directional, height, genericity, bounded-rescaling and open-subset qualifications [3–7]. Those start with geometric hypotheses, not (3). |
| R19d | **Optional; verified independently, not adopted.** $C\Xi(0)=12(b-2u)(1000/K)^2>27/5$ by the six endpoint checks below. Keep (7); it explains the crossing beyond these profiles, not a sharp coupling threshold. |
| R19e / R1 | **Open.** Internal matches only; see §5. |
| R19f / R8 | **Open.** Human specialist review outstanding. |

**New A09b requests** (P labels local to this report):

1. **P1 — qualify the weighted citation.** In [1] Thm 1.6(i) as printed exempts finite synthetic dimension $5>4$ from weighted completeness. But the paragraph immediately following still discusses removing that assumption, and the §5 proof invokes it for the conformal metric via (4.5), (4.7). Do not silently infer $\int f\,d\ell=\infty$ at both ends merely from $f>0$ and affine completeness. Give the direct argument below or add that extra hypothesis for the proof comparison. This is a textual discrepancy in the version checked, not an allegation that the theorem is false.
2. **P2 — report the joint test, not just scale invariance.** Add the uniform bounds in §2, name both norms in the abstract, and distinguish the two vector prescriptions, the measured curvature scale and the free finite term. Do not imply a half-unit coupling floor, perturbative control, or a result for all witnesses.
3. **P3 — revisit both question marks in §5.** Check the attached rational argument and the scalar reconstruction before adopting them. Keep them separate from the chart certificates and from any claim about the quantum source.
4. **P4 — describe the mirror's natural extension.** The missing vertex and Poincaré horizon are distinct. State the scope of the extension argument in §3; do not infer completeness from the chosen ray.

For P1 put $\psi=-\log f$. At $\beta=0$, $\mathrm{Ric}^5_\psi(l,l)=D_{ll}/f$; at nonzero $\beta$ add $2\beta X R_{ll}/f$, not sign-definite. In the full flat case write $\theta=2H/a$, $v_f=d\log f/d\ell$, $Z=\theta+v_f$. Direct differentiation gives $Z'=-N/(a^2f)-\theta^2/2-v_f^2\le-Z^2/3$ (prime here affine). Any negative value forces blow-up to the future by differentiating $1/Z$, any positive one to the past. Thus $Z=0$, then $\theta=v_f=0$. No weighted completeness or uniform floor is needed for this argument. This is the corrected expansion of [2], not the unconditional jet identity (5) and not a derivation of I.

## 2. How small, and what matter?

Use $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, with $8\pi G_N$ absorbed in stresses. For the [A03 Table 1 and (5)](positive-coupling.md#41-parameters-and-lifetime) profiles set $u=|\alpha|\sigma^2$, $b=\beta\sigma^2$ on the closed side, $x=\tanh^2(\sigma t)$. The mirror uses the same dimensionless numbers with both couplings reversed. For the joint diagnostic use

$$A=\sup\max(|\alpha R|,\max_i|\beta\lambda_i|),\qquad D_j=|\alpha|^{j/2}\|\partial_t^jY\|_\infty/\|Y\|_\infty\quad(j=1,2).$$

Here $\lambda_i$ are mixed Ricci eigenvalues, $t$ is comoving proper time (proper normal distance for the wall), and identically zero profiles have zero variation by convention. No division by a pointwise zero. Test $A\le9/11$, $D_1,D_2\le0.1$ as an **illustration**, not an EFT validity criterion. Additional curvature or $\sqrt{|\beta|}$ derivative tests cannot rescue failures. Applying the same norm outside flat FRW does not extend the flat theorem.

- **All three closed rows and their mirrors:** the exact calculation in §6 gives $|\alpha R|\le0.77$ but $1.8<A\le2.1$, $D_1>0.24$, $D_2>0.15$, $0.0065\le\inf F<0.04$ and $1.06<\sup 2|\beta| X\le1.20$ ($X$ formed from the closed profile). Thus no simultaneous smallness, no $F\ge1/2$. These are enclosures, not sampled extrema or optimal constants. Multiplicity at fixed profile does not change any of them.
- **Flat $F=0$ witness:** $|\alpha R|=3$, $D_1=4/(3\sqrt3)$, $D_2=2$ by differentiating $\operatorname{sech}^2(2ht)$. **Constant flat:** all zero, $F=1$. **Closed cosine / flat exponential:** $A=h^2\max(12|\alpha|,3|\beta|)$, $D_j=0$, $F=1-(4\alpha+2\beta)h^2$; small $h$ works but gives no negative integral. The exponential patch is past null incomplete, extendible to de Sitter. Restricting a cosine at an interior strip endpoint loses affine completeness.

Tracing §1 gives $-6\Box R,E_4/2$ respectively for the two curvature tensors. [8–10] give $(\alpha,\beta)=8\pi G_N(d,2a_E)$ up to the finite $R^2$ shift in $\alpha$, hence the draft's $\ell_P^2/(360\pi)$ times $(n_s+3n_M-18n_v,n_s+11n_M/2+62n_v)$ for real scalars, Majorana fermions and vectors. One scalar has equal positive entries. No nonempty such list flips the Euler sign for the wall. For $n$ copies of $(12,0,1)$ the numerators per copy are $(-6,74)$ versus **$(24,74)$** with vector weight $+12$; going from the latter to the former requires $\Delta\alpha=-n\ell_P^2/(12\pi)$. At $37/3$ the interpolation gives $u=2044287/98150000$, $b\simeq0.25688$, $H_\infty^2\ell_P^2=60\pi u/n\simeq3.926/n$, but **$R(0)\ell_P^2=360\pi u[2.64+(1000/680)^2]/n\simeq113.13/n$**. Checking the asymptotic Hubble scale alone badly understates the central scalar. A trace match does not fix the independent radiation term. [10] provides a closer *candidate* conformal-vacuum tensor comparison after scheme matching, not a derivation of a state here. A finite shift must be accounted for consistently in the gravitational couplings. No argument here controls fluctuations, higher orders, stability or reduction of order.

**Energy conditions** (global NEC/WEC/DEC/SEC, 1 holds, 0 fails somewhere). Let $V(c)=(1,[c\ge0],[c\ge0],[c\le0])$ for a tensor proportional to $-cg$ with positive factor. Last two residual entries below use §6, not the receipts.

| Example | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Constant flat | 1111 | 1111 | 1111 |
| Cosine / exponential | 1110 | $V(1-\beta h^2)$ | $V(\beta)$ |
| Flat $F=0$ | 0000 | 1110 | 0000 |
| A03 closed | 0000 | **1110** | 0000 |
| A03 mirror | 0000 | **1001** | 0000 |

Indeed $\rho/\sigma^2\ge1.9$, $(\rho-p)/\sigma^2=(2\rho-N)/\sigma^2\ge3$, and $N/\sigma^2\ge10^{-6}(1-x)>0$ at finite times. At the ends $N\to0$ so $\rho+3p<0$ eventually. The mirror has density $p$ and pressures $(\rho,-p,-p)$: WEC fails there but the SEC sum is $\rho-p$. For every negative integral $G$ violates NEC somewhere, hence so does $T^Q=G-D$ since $D$ satisfies NEC. This rules out each of their stronger conditions globally.

**Constructive residual check.** In the absorbed units take a canonical minimally coupled scalar with $T_{ab}=\partial_a\phi\partial_b\phi-g_{ab}[(\partial\phi)^2/2+V]$. On the closed solution set $\dot\phi=\sqrt N$ and $V(\phi(t))=\rho-N/2$. This is single valued and smooth since $N>0$ at finite time; $\dot\rho+3HN=0$ gives the scalar equation after division by $\dot\phi$. Even the finite field endpoints are harmless: for $z=\arcsin(\tanh\sigma t)$, $d\phi/dz=\sqrt{N/[\sigma^2(1-x)]}$ is positive analytic in $x=\sin^2 z$ through both ends by §6. Extend this expression and $V(z)$ periodically in $z$ and integrate the positive derivative to obtain a global invertible field coordinate. For the mirror take the same normal derivative and **negative** potential, giving $T_{ss}=\rho$, $T_{ij}=-p g_{ij}$ and the spacelike scalar equation. This reverse-engineers a potential for each profile, not a common prescribed matter theory. Constant cosmological stresses in the simpler examples need only a constant potential. Retain “residual” in the general theorem; this does not realize $T^Q$ or settle [11].

## 3. Domains and reduction

- On the full round sphere, $\Delta\eta<L<\pi$ equals the distance on each designated segment. A timelike competitor would have strictly smaller spatial length. The same proof works for absolutely continuous competitors. A different ray can hit the omitted equator in finite affine time. In the full product, isotropy transfers the signs; compact slices and the conformal speed bound give Cauchy slices. Conserved $a^2|\dot p|$ and $\inf a>0$ bound both velocities for *all* affine types. A finite affine end stays in a compact part of the tangent bundle and continues. Full geodesic completeness precludes a proper connected same-dimensional smooth extension by the convex-normal-neighborhood boundary argument, not by global hyperbolicity alone. The flat $F=0$ full spatial model similarly has bounded speeds and bounded position on finite intervals; its conformal straight lines remain achronal.
- For the mirror $s=0$ is totally geodesic. There $\tau=y,z=0$ reaches $y=\infty$ at finite affine length $\propto\int^\infty dy/y^2$; a diamond approaching $y=0$ witnesses a different defect. Replace the Poincaré fiber by universal-cover $\mathrm{AdS}_3$. In the conformal cylinder the patch component is $|T|+d(p,q)<\pi$ for an equatorial $q$ (the embedding half-space $\cos T+\cos d(p,q)>0$). The time-oriented projection of a timelike competitor is timelike, so the unit spatial speed bound from both endpoints keeps it in that component. Thus it cannot shorten the designated sector line. Signs extend by fiber symmetry. Separately $b^2\dot p$ is parallel in the fiber, with constant signed square $J$; $\dot s^2=g(\dot\Gamma,\dot\Gamma)-J/b^2$. Since $\inf b>0$, both $\dot s$ and the fiber reparametrization rate $b^{-2}$ are bounded. The fiber is geodesically complete (the unit AdS quadric geodesics solve a constant-coefficient linear ambient equation and lift to the cover), so finite endpoints continue. This gives smooth inextendibility as above, **not** global hyperbolicity: a fixed-$s$ AdS diamond approaches conformal infinity. These are analytic extension arguments only.

**Reproducible tensor reduction.** For $g=\epsilon dr^2+a^2\gamma_{-\epsilon k}$ take $\epsilon=-1$ for FRW, $+1$ for its wall, always computing $X,Y$ with $k$ as in §1. Use coefficients $(-\epsilon\alpha,-\epsilon\beta)$. The mixed connection is $\Gamma^r_{ij}=-\epsilon H g_{ij},\ \Gamma^i_{rj}=H\delta^i_j$. With slice Ricci $-2\epsilon k\gamma$, the mixed normal and tangential Ricci eigenvalues are $-3\epsilon(X+Y),-\epsilon(3X+Y)$, scalar $-6\epsilon U$; the mixed Hessian eigenvalues of $R$ are $-6U'',\epsilon HR'$. Tracing includes triple tangential multiplicity. The second check below substitutes these into the original tensors, recovering $D^r{}_r=\epsilon\rho$, $D^i{}_j=-\epsilon p\delta^i_j$. The rank-one Schouten test has $\mu=-\epsilon X/2$; uniqueness by rank is not a license to differentiate arbitrary pointwise witnesses. Conservation follows from $X'=2HY$, $U'=Y'+4HY$ and slice isotropy. No division by $H$ is involved.

## 4. Primary-text comparisons

Numbered locations checked in the linked texts, not their abstracts:

1. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), (1.1), Thm 1.6(i) **and next paragraph**, (4.5), (4.7), Lemma 5.2 and proof of Thm 1.6. See P1; their potential is $\psi$, not the draft's $f$.
2. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020), (24)–(27) and text after (26): entropy expansion $\theta+\partial_\ell\log f$ with positive curvature derivative and matter NEC; a horizon argument, not I. [Santos et al.](https://arxiv.org/pdf/0708.0411), (6)–(9), (15a): metric Jordan-frame Hessian term, positive derivative and separate sufficient inequalities; their displayed flat $R$ has opposite sign. In the draft's conventions the $\beta=0$ action density is $R-\alpha R^2/6$; do not transplant the sign without translation.
3. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2), (2.5)–(2.6), Thm 1 (3.4)–(3.5): complete flat/open FRW, total affine integral with independent limits, not residual NEC or just a symmetric principal value. [Zhang–Zhou v4](https://arxiv.org/pdf/2608.29556v4), §VI Thm 1 and Cor. 3: complete Bianchi I direction **and** transverse nonnegative null curvature; both geometric signs follow in the isotropic case after I.
4. [Leblond–Marolf–Myers](https://arxiv.org/pdf/hep-th/0202094) §5.2, Fig. 6: square versus tall spherical diagrams. [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021), Cor. 1: compact Cauchy surface, global hyperbolicity, null completeness, convergence and null genericity. De Sitter fails genericity.
5. [Galloway–Solis](https://arxiv.org/pdf/gr-qc/0703131), Thm 1.2: vacuum, positive cosmological constant, four-dimensional globally hyperbolic asymptotically de Sitter space, line joining conformal infinities; **open subset** containing a Cauchy surface, not automatically the whole spacetime.
6. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037), Thm 1: complete zero-null-curvature base and bounded $C^2$ log rescaling, here $\log(\cos\eta/v)$ on the full de Sitter strip. Not the two-ended residual calibration.
7. [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260), (2)–(4) and following paragraph: Einstein–scalar curvature/potential reversal. [Pujolàs](https://arxiv.org/pdf/0809.0005), (2), (10), (24)–(25): AdS interval and boundary-dependent $p(\Delta\eta)$ term. [Nakayama](https://arxiv.org/pdf/1211.4628), discussion before (15), (16)–(18): spatial warp with derivative anomaly removed, not the retained $\alpha$ sector.
8. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786), (3.2)–(3.9) and following counterterm discussion: state separation and Majorana dictionary, not a state-selection rule for FRW.
9. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232), (2.6)–(2.9), (2.14)–(2.22): Dirac counts, vector $-18$ versus $+12$, finite shift, radiation integration constant and Euclidean closed solution; their dimensionless counterterm parameter is not this $\alpha$.
10. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040), (2.13a,b), §III, (4.1)–(4.3): same $H^{(1)}$, opposite $H^{(3)}$ hence their plus sign preserves positive $\beta$; conformal vacuum plus radiation in closed RW, unlike generic massive nonlocal stress. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002), §3.1 (3.6)–(3.11): radiation and $\Lambda$, substitution to first order in $\hbar$, with nonzero-speed qualification at (3.8). Deleting $\alpha$ on unchanged metrics is not order reduction.
11. [Graham–Olum](https://arxiv.org/pdf/0705.3193), Condition 1 and following two paragraphs: self-consistency on complete achronal geodesics with well-sub-Planckian curvature, not a general conserved-tensor test.

**Unchecked, S11 hold:** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson](https://doi.org/10.1103/PhysRevD.28.271), [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X), [Simon 1992](https://doi.org/10.1103/PhysRevD.45.1953). Publisher requests returned 401/403, archive alternatives failed or timed out, and the author PDF redirected unsuccessfully. The [separate JETP scan](http://jetpletters.ru/ps/1520/article_23236.pdf) yielded no readable equations. No inference about those equations from later citations.

## 5. Evidence and remaining register items

I inspected existing status records only. [Frozen block](frw-classification.md#frozen-statement) and retrieved `Challenge.lean` hash to `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`; submitted `src/Main.lean` hashes to `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6`. Definitions through line 29 and root type match: I has two implications on $Y>0$, II independently quantifies $x$ and its jets and requires global $N_0\ge0$ for monotonicity. No state, tensor reduction, completeness or integral in this root. Internal chronology (UTC, 2026-12-12) creation 06:13:09 → proved 187 at 06:13:37 → plain 150 at 06:14:28 → paranoid 152 at 06:16:59. Both accepted, exit 0; `nanoda`, `lean-default`, plus paranoid `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. Only `propext`, `Classical.choice`, `Quot.sound` listed.

I also matched the five linked challenges and submitted root hashes to the original report's evidence table and records: A08a 70 → 57/58,60 and 122 → 79/91; A03 150 → 120/121 and 153 → 123/128; A07d 184 → 146/148, all accepted exit 0. A08a's staticity clauses require neither achronality nor integrability; A07d needs strict calibration and both limits; A03 negatives are chart implications, not DEC or extensions. In particular A03 Challenge 48–64, 103–134, 158–237, 246–262 impose the tensor signs, nonzero real-line geodesic, absolutely continuous competitors, integrable **total** contraction, one conformal pullback and pointwise Schouten decomposition. Declared Lean 4.35.0, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Both A09b logs warn of a changed Mathlib revision; status refused manifest and comparator JSON. No immutable public challenge-first proof/import package, resolved tree, checker versions, comparator config, raw receipts, ordered public revision history or executable replay established. Do not update away the warning and call it the same run. **Internal only; not replayable from this draft.**

| IDs | Further disposition |
|---|---|
| R2, R3, R4 | R2 partial: numerical abstract and units present, add P2. R3 and R4 specifically concern A02, not imported; joint and domain tests here do not close A02. |
| R5, R6 | R5 terminology/table appropriate; P3 goes beyond the draft. R6 full-sphere analogue passes for A03, not an A01 disposition. |
| R7, R9 | R7 partial: shared reduction and comparison worthwhile, not all cosmology cases. R9 satisfied: no propulsion framing. |
| S10a | Partial. One results table, but no unified five-model map. Add a notation table; avoid $q$ for both endpoint and polynomial, $u$ for slope versus scaled coupling and $w$ for covector versus speed. Number references consistently. Distinguish A01 unrestricted examples, A02 non-FRW cut and A04 vacuum ODE from A08a/A07d/A03; mark untested cells, especially nonpositive $\alpha$ with negative $\beta$ outside stated tests. |
| S10b, S10c | b partial, P2–P3. c P05 correctly separate; frame as a conditional mathematical result about an unreduced law, not a verified semiclassical prediction or public replay method. |
| S11a, S11b | a unchecked; b partial per [2], [9–10] and unavailable Simon. |
| S12a, S12b, S12c | a this is only the physical report; require independently matched correctness report. b calculations below and internal chronology, public record open. c individual dispositions above; R8 mandatory. |

## 6. Independent runnable checks

Executed as two isolated Python calculations (standard library, assertions enabled); equivalent command for each block: `python3 -` with the block on stdin. No draft code executed. These checks are not Lean proofs.

**A. Exact enclosures.** In this block `Q=q²`, `V=q⁴`, `h` gives $H/\sigma=\sqrt{x}\,h/q$ on the positive half; `X,Y,U` are dimensionless numerators over `Q`. `jet` returns first and second dimensionless time derivative numerators over $q^3,q^4$, with the first still multiplied by $\tanh(\sigma t)$. `F` is over `Q`, `rho,N` over `V` after scaling by $\sigma^2$. Prefix sums divide `N` by $1-x$ exactly. The power-to-Bernstein formula followed by midpoint subdivision proves nonnegativity on **all** of $[0,1]$ by convex hull; depth exhaustion fails, never accepts. $q\ge180$ by pairing its second/third and fourth/fifth powers. The two signs around `y` prove $\|Y\|_\infty=Y(0)$ in profile units. Evaluate at $x=.27$ for coupling/curvature and at $.16,0$ for derivative lower bounds. All required tests are affine in paired $(u,b)$, including the squared first derivative comparison. Hence A03 (5) extends them through every row, not by independent parameter boxes.

```python
from fractions import Fraction as R
from math import comb
from itertools import accumulate,zip_longest
class P(list):
 def __add__(a,b):
  if not isinstance(b,P): b=P([b])
  return P(i+j for i,j in zip_longest(a,b,fillvalue=0))
 __radd__=__add__
 def __sub__(a,b): return a+(-1)*b
 def __rsub__(a,b): return (-1)*a+b
 def __mul__(a,b):
  if not isinstance(b,P): return P(i*b for i in a)
  out=P([0]*(len(a)+len(b)-1))
  for i,v in enumerate(a):
   for j,w in enumerate(b): out[i+j]+=v*w
  return out
 __rmul__=__mul__
 def d(a): return P(i*a[i] for i in range(1,len(a)))
 def at(a,t): return sum(v*t**i for i,v in enumerate(a))
def positive(p):
 n=len(p)-1
 b=[sum(R(p[i]*comb(k,i),comb(n,i)) for i in range(k+1)) for k in range(n+1)]
 def split(v,d):
  if min(v)>=0: return
  assert d and v[0]>=0 and v[-1]>=0
  l=[];r=[]
  while v:
   l.append(v[0]); r.append(v[-1]); v=[(i+j)/2 for i,j in zip(v,v[1:])]
  split(l,d-1);split(r[::-1],d-1)
 split(b,12)
rows=[(680,[-820,485,-446,289,-129],(10,2631),(14,1813)),
 (760,[-558,223,-195,109,-57],(14,2229),(20,1517)),
 (821,[-388,101,-88,38,-24],(20,1759),(28,1238))]
x=P([0,1]);e=1-x;t=R(27,100);z=R(4,25)
for K,cs,*ends in rows:
 q=P([1000]+cs);h=q-2*e*q.d();Q=q*q;V=Q*Q
 J=R(1,K*K)*e*V;X=x*h*h+J;Y=e*((h+2*x*h.d())*q-2*x*h*q.d())-J;U=Y+2*X
 def jet(g):
  j=2*e*(q*g.d()-2*q.d()*g)
  return j,e*((j+2*x*j.d())*q-6*x*j*q.d())
 L,M=jet(U);m,n=jet(Y);y=Y[0]/Q[0];positive(y*Q-Y);positive(y*Q+Y)
 for ratio,s in ends:
  u=R(s,100000);b=ratio*u;F=Q+2*u*U-2*b*X
  rho=3*X*Q-3*b*X*X-u*(3*Y*U-6*x*h*L);N=-2*Y*F-2*u*(M-x*h*L)
  assert sum(N)==0
  for p in [P(accumulate(N))-R(1,1000000)*V,rho-R(19,10)*V,2*rho-N-3*V,
            F-R(65,10000)*Q,R(6,5)*Q-2*b*X,Q*R(77,100)-6*u*U,U,
            X+Y,21*Q-30*b*(X+Y),3*X+Y,21*Q-10*b*(3*X+Y)]: positive(p)
  assert F.at(t)*25<Q.at(t) and 100*b*X.at(t)>53*Q.at(t)
  assert 3*b*(X[0]+Y[0])>R(9,5)*Q[0] and 12*(b-2*u)*X[0]>R(27,5)*Q[0]
  assert u*z*m.at(z)**2>(R(24,100)*y*q.at(z)**3)**2
  assert u*abs(n[0])>R(15,100)*y*V[0]
  print(K,ratio,'OK')
```

Observed:

```text
680 10 OK
680 14 OK
760 14 OK
760 20 OK
821 20 OK
821 28 OK
```

**B. Tensor substitution.** With connection and mixed eigenvalues from §3, `d,j` are $U',U''$. The difference being tested has individual degrees at most two in $X,Y$, one in $H,d,j$, and is affine in $(\alpha,\beta)$; this exact interpolation grid therefore suffices. It checks contractions, not the input connection independently.

```python
from itertools import product
from fractions import Fraction as R
for e,X,Y,H,d,j,(a,b) in product((-1,1),range(3),range(3),range(2),range(2),range(2),[(0,0),(1,0),(0,1)]):
 U=Y+2*X;r=-6*e*U;h=-6*e*d
 l=(-3*e*(X+Y),-e*(3*X+Y));m=(-6*j,e*H*h)
 I=l[0]**2+3*l[1]**2;B=m[0]+3*m[1]
 rho=3*X-3*b*X**2+a*(3*Y*U-6*H*d)
 N=-2*Y*(1-2*a*U-2*b*X)+2*a*(j-H*d)
 for L,M,E in zip(l,m,(e*rho,-e*(N-rho))):
  p=2*M-2*B+R(r*r,2)-2*r*L
  q=L*L-R(2*r*L,3)-R(I,2)+R(r*r,4)
  assert L-R(r,2)-e*(R(a*p,6)+b*q)==E
print('both signatures OK')
```

Observed: `both signatures OK`.
