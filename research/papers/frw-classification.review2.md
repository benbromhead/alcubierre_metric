# A09b · second independent correctness review

**Agent verdict: REVISE / HOLD.** The two §2 statements and (7) survive. The abstract is false without an extra premise, and the weighted-splitting comparison needs more than the first report requested. This is an internal mathematical review, not peer review, replay or QFT approval. Require a human specialist in quantum field theory on curved spacetime before submission.

**Revision lock (SHA-256, UTF-8).** [Draft](frw-classification.md), 27,680 bytes: `0be3e7357931d4e70cc8dffb57c80a6fb8630049373962185ca4db05137d4efc` — unchanged since [R19](frw-classification.review.md) `4eb767a99628a8ae557332703aaea22663e0dfba2fbfa52f6f5fcc9c9ea6b374`. [Register](../../DISCOVERIES.md) snapshot `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a`, lines 42–89, 386–407. Imported [A08a](flat-frw-rigidity.md) `8ad66b1d39e2dabdf6b90a83b8cf7c2b434f8caa4fcba7aa1a874e7dbdb5a50d`, [A07d](closed-frw-rigidity.md) `4e1524e1be2763b73382406f0decedd0758e1c27c6bfd7ce13f094160efabeb7`, [A03](positive-coupling.md) `385fd92010ddd66d57bc4aa53cbb541a0b3c7613d9850e164928cf40cadb1d44`. The historical [09bb91e directory](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e/research/papers) predates A09b; the original external report was not available in these materials. Its register summary is not an independent check.

## 1. Requests against this digest

| ID | Disposition |
|---|---|
| R19a | **Required, open**, abstract line 3. Say “required at every time with $Y>0$, nowhere else required” for I; for II say “$N_0\ge0$ everywhere and $\beta+9\alpha\le0$ imply $\Omega$ nonincreasing.” For $a=e^{-t^4/4},x=1/a,k=0,\alpha=1,\beta=-9$, $Y=-3t^2$, $F=1+6t^2+14t^6$. Both implications in I hold, but $N_0(0)=-12,N_0(1)=246$; (5) gives opposite derivative signs $12,-252e^{3/4}$. Theorem II is not refuted. |
| R19b | **Required, open**, §5 line 208. Require smooth full flat spatial slices, $\beta=0$, global $f>0,N\ge0$, two-sided completeness of one nonzero null geodesic. All null rays then share the same two divergent affine tails up to scaling; straight lines in the conformal slab are achronal. See M1 below. |
| R19c | **Open**, add the distinctions in §4 below, including the transverse direction, genericity, open subset and bounded rescaling. |
| R19d | **Optional, verified analytically here**, not yet in draft. $C\Xi(0)>27/5$ for all rows; keep (7) for its wider explanation. |
| R19e | **Open** with R1; see §5. |
| R19f | **Open** with R8; no agent verdict suffices. |

**New A09b-M1 (required).** [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2#page=4) (1.1), Thm 1.6(i) prints no extra weighted completeness for $N_{\rm syn}=5>4$, as R19 notes. But the paragraph immediately following explicitly discusses removing it in this range; the [proof, p. 20 before (5.4)](https://arxiv.org/pdf/1707.09058v2#page=20) uses it for conformal null completeness. With $\psi=-\log f$, (4.5),(4.7) require divergence of $\int f\,d\ell$ at both ends for that step; positivity alone is no such estimate. Do not rely on the disputed scope. Either compare under this extra assumption (e.g. $\inf f>0$) or prove the flat case directly: for $\theta=2H/a$, $Z=\theta+\partial_\ell\log f$, (1) gives $\partial_\ell Z=-N/(a^2 f)-\theta^2/2-(\partial_\ell\log f)^2\le-Z^2/3$. A nonzero value contradicts two-sided existence by integrating $1/Z$ toward the sign-preserving end. This also avoids any circular appeal to staticity to establish weighted completeness.

**New A09b-M2 (quantitative revision).** Replace the two §5 question marks for these explicit profiles after checking §3 below: closed residual DEC and mirror residual SEC both hold. Add the uniform floors, derivative obstructions and amplitude exclusion; these are not new Lean claims. **New A09b-M3 (scope).** Distinguish the static patch horizon from its missing timelike boundary and discuss the smooth extension below rather than leaving the mirror's domain status implicit.

## 2. Derivations and attempted counterexamples

* **(1)–(2).** For normal sign $e=-1,+1$ (FRW, mirror), mixed Ricci eigenvalues are $-3e(X+Y),-e(3X+Y)$ and $R=-6eU$. The tangential Hessian multiplier of $R$ is $eH\dot R$; mixed normal entry $e\ddot R$. Thus the Ricci-square term after subtracting $2R/3$ contributes $2eX R_{ll}$, and the derivative term differentiates $f$, not $F$. Schouten's metric coefficient $-eX/2$ is unique by rank; no regularity of a general pointwise rank-one witness follows. Reversing both coefficients for the mirror gives the same normal component $\rho$ and null coefficient $N$. In $\dot\rho+3HN$ the $\beta$ terms cancel via $\dot X=2HY$ and the $\alpha$ remainder is $3\alpha U(\dot Y+4HY-\dot U)=0$; slice isotropy kills tangential divergence. No division at a bounce.
* **I.** Time reflection flips $r$ but preserves $N$. On a positive component $\dot r>0$ even if $r(t_0)=0$; continuity of $a^4Y$ excludes a finite right endpoint. Persistent $E<0$ forces $k<0$, $a^2>p_*/(-2k)$, contradicting $\dot E\ge ca/2$. Persistent $w\le0$ thereafter bounds $a$ above and forces uniformly positive $\dot w$. The barriers require exactly $6b\le c,4d\le3b/2$; then $\partial_t a^{-1/3}\le-d^{1/3}/3$. Compact-interval MVT suffices for the jets. On $|t|<1/2$, $H=t,a=e^{t^2/2},\alpha=1/4,k=\beta=0$ instead give $Y=N=1,F=1/2-t^2$; the time domain matters. The flat strictness example really has $F=N=0$, $D=-3h^2g$, $|\alpha R|=3$ and a complete line with negative finite average; it fails both the amplitude test and a small second-derivative test (ratio 2 at zero).
* **II.** Applying $\partial_t-3H$ to each bracket cancels $\alpha H^2H_1$ in the first and leaves $-81\alpha H^3/2$ in the second; this uses **negative** $Hx$ cubed. Under both signs $\dot\Omega\le-6x^3H^2$; equality everywhere implies staticity. Constant $H>0$, $\alpha=\beta=0$ already precludes inferring constancy of $\Omega$. The two jet systems are independent.
* **Geometry.** For $k<0$ choose the expanding orientation; $\dot H<0$ implies past exponential decay, past $X\ge X(t_0)$ then forces $\dot a^2\ge-k/2$. For $k=0$ nonzero monotone $H$ cuts off an affine end; the flat exponential patch extends to de Sitter. At the flat amplitude cutoff $\dot H\le c/|\beta|-3H^2$ excludes $3|\beta|H^2>c$ by finite-time comparison in one orientation, hence $F\ge1-c$; the $\beta=0$ limit follows directly. On the full sphere a shortcut exists if $L>\pi$; for $L\le\pi$ convexity of $v/\cos\eta$ in $\tan\eta$ plus divergent cosmic tails suffices even with only endpoint subsequences. At a pole a nonzero outward slope would bound $v$ away from zero. A shortened cosine has $B=0$ but need not be complete.
* **(6)–(7).** The cubic bracket derivative is $W^2\Xi/3-XY$. The $vW$ derivative gives $W^2-Y$, leaving $-4\alpha Y^2$ in (6). For A03 bounded $T$ and decaying $v$ remove $vu,v^2T,r,B$ at the ends. Hence $\int Y=\int W^2>0$ (a nonzero cosine cannot vanish at interior ends) while $\int FY\le0$. Integrating (6) and using $L\int Y^2\ge(\int W^2)^2$ gives exactly the excess $3|\alpha||\mathcal I|/L$ in (7), not a sharp ratio threshold.
* **Extensions.** On the sphere every designated segment has distance $\Delta\eta<L<\pi$, excluding even absolutely continuous timelike shortcuts. Equator cuts lose other geodesics. The full sphere inherits signs; compact slices and conformal speed give Cauchy slices, and bounded speeds from conserved $J$ and $\inf a>0$ give all-geodesic completeness, hence smooth inextendibility by the convex-neighborhood argument. For the mirror $s=0$ is totally geodesic; $\tau=y,z=0$ reaches infinity in finite affine length $\propto\int_1^\infty y^{-2}dy$. Separately diamonds can approach $y=0$. Extend the fiber to universal-cover AdS$_3$: in unit quadric coordinates $( (1+y^2+z^2-\tau^2)/(2y),\tau/y,z/y,(1-y^2-z^2+\tau^2)/(2y))$ with first two signs negative, the line $y=\sec\eta,\tau=\tan\eta,z=0$ is $(\cos\eta,\sin\eta,0,0)$. Writing global radius as $\tan\chi$, unwrapped time $T_g$, the extended metric is conformal to $-dT_g^2+d\chi^2+\sin^2\chi\,d\phi^2+\cos^2\chi\,d\eta^2$. The line at $\chi=0,T_g=\eta$ again minimizes on the round spatial sector for every segment. For affine parameter $s_a$ the fiber is an AdS geodesic in parameter $d\lambda=ds_a/b^2$; its constant squared speed $j$ gives $(ds/ds_a)^2=\mathrm{const}-j/b^2$. The lower bound on $b$ and completeness of the quadric cover (ambient geodesic equation $Z''=-jZ$) exclude finite ends and hence proper smooth connected extensions. These are analytic checks, not chart certificates.

## 3. Attached independent calculation

Command: `python3 -` with the following on stdin, ordinary assertions enabled. Executed in isolated Python eval, standard library only; not Lean. The first check uses the mixed entries in §2; after clearing constants the degree in each of $X,Y$ is at most two and each of $H,\dot U,\ddot U$ at most one, so the grid suffices by polynomial interpolation. The triple coefficients are for $1,\alpha,\beta$ on the closed side.

```python
from itertools import product
from fractions import Fraction as R
for e,X,Y,H,U1,U2 in product((-1,1),range(3),range(3),range(2),range(2),range(2)):
 U=Y+2*X; S=-6*e*U; A=-3*e*(X+Y); B=-e*(3*X+Y)
 L=-6*U2; J=-6*H*U1
 def components(t,z):
  h1=2*z-2*(L+3*J)+R(S*S,2)-2*S*t
  h3=t*t-R(2,3)*S*t-R(A*A+3*B*B,2)+R(S*S,4)
  return (t-R(S,2),-e*h1/6,-e*h3)
 n=components(A,L); m=components(B,J)
 assert tuple(e*w for w in n)==(3*X,3*Y*U-6*H*U1,-3*X*X)
 assert tuple(e*(y-z) for y,z in zip(n,m))==(-2*Y,4*Y*U+2*(U2-H*U1),4*X*Y)
print('both normals pass')
```

Second check, same command. Here $x=\tanh^2(\sigma t)$, $H/\sigma=\tanh(\sigma t)h/q$. Code `X,Y,U,F` are numerators over $q^2$, `rho,N` over $q^4$, curvatures and stresses scaled by $\sigma^2$. `jet(p,n)` differentiates $p/q^n$ in $\sigma t$ after stripping $\tanh(\sigma t)/q^{n+1}$. `ok` tests the exact Bernstein coefficients on the unit interval, bisecting up to depth three. This is an independent certificate, not a count of A03's original comparisons. $q\ge180$ by pairing terms as in A03 §4.1.

```python
from math import comb
from fractions import Fraction as R
from itertools import zip_longest
class P1(tuple):
 def __add__(a,b): return P1(map(sum,zip_longest(a,b,fillvalue=0)))
 def __sub__(a,b): return a+(-1)*b
 def __mul__(a,b):
  if not isinstance(b,P1): return P1(v*b for v in a)
  z=[0]*(len(a)+len(b)-1)
  for i,u in enumerate(a):
   for j,v in enumerate(b): z[i+j]+=u*v
  return P1(z)
 __rmul__=__mul__
 def d(a): return P1(i*a[i] for i in range(1,len(a)))
 def val(a,t): return sum(v*t**j for j,v in enumerate(a))
def ok(p,n=3):
 d=len(p)-1
 if all(sum(p[j]*R(comb(i,j),comb(d,j)) for j in range(i+1))>=0 for i in range(d+1)): return True
 l=P1(t*R(1,2**j) for j,t in enumerate(p))
 r=P1(sum(l[k]*comb(k,j) for k in range(j,d+1)) for j in range(d+1))
 return n>0 and ok(l,n-1) and ok(r,n-1)
for K,c,pairs in [(680,[-820,485,-446,289,-129],[(10,2631),(14,1813)]),
 (760,[-558,223,-195,109,-57],[(14,2229),(20,1517)]),
 (821,[-388,101,-88,38,-24],[(20,1759),(28,1238)])]:
 q=P1([1000]+c); x=P1([0,1]); e=P1([1,-1]); q2=q*q; q4=q2*q2
 h=q-2*e*q.d(); j=e*q4*R(1,K*K)
 X=x*h*h+j; Y=e*(h*q+2*x*(q*h.d()-q.d()*h))-j
 def jet(p,n): return 2*e*(q*p.d()-n*p*q.d())
 U=Y+2*X; u=jet(U,2); v=e*q*u+x*jet(u,3)
 M=Y[0]/10**6; g=jet(Y,2); t=R(1,9); z=R(11,40)
 assert M>0 and ok(M*q2-Y) and ok(M*q2+Y)
 for r,s in pairs:
  A=R(-s,100000); B=-r*A
  F=q2-2*A*U-2*B*X
  rho=3*X*q2-3*B*X*X+A*(3*Y*U-6*x*h*u)
  N=-2*Y*F+2*A*(v-x*h*u)
  assert all(ok(p) for p in [N,2*rho-N,rho-R(3,2)*q4,F-R(3,500)*q2,6*q2-10*B*X])
  assert F.val(z)*25<q2.val(z) and 2*B*X[0]>q2[0]
  assert 3*B*h[0]>1840 and 12*(B+2*A)*X[0]>R(27,5)*q2[0]
  assert -A*(g.val(t)/(3*q.val(t)**3*M))**2>R(1,16)
  assert A*g[0]/(10**9*M)>R(3,20)
 print(K,'pass')
```

Observed outputs, in order:

```text
both normals pass
680 pass
760 pass
821 pass
```

By A03 (5), $(A,B)=(\alpha,\beta)\sigma^2$ interpolates the **paired** endpoints affinely; every tested inequality, including the squared first-derivative test, is affine in them. Thus throughout all three rows:

* $\rho\ge3\sigma^2/2$, $0\le N\le2\rho$. In **NEC/WEC/DEC/SEC** order closed $D$ is **Y/Y/Y/N**, mirror $D$ **Y/N/N/Y**: the last test is $p+\rho-2p=2\rho-N$ and $p\to-3\sigma^2(1-B)<0$. Both $G,T^Q$ fail all four somewhere in each family by the negative integral and residual NEC. The other §5 entries agree: all zero in static flat space; de Sitter multiples $-d g$ give Y/$(d\ge0)$/$(d\ge0)$/$(d\le0)$; the strictness example has residual Y/Y/Y/N and both others N/N/N/N.
* $3/500\le\inf F<1/25$ (upper witness $x=11/40$), $1<\sup 2\beta X\le6/5$, $C\Xi(0)>27/5$, $|\beta\lambda_{\rm normal}(0)|>1.84$. Not optimal extrema. No profile satisfies a half-unit coupling floor or the $9/11$ amplitude bound, even before derivative restrictions; absolute eigenvalue products are unchanged in the mirror.
* $\|Y\|_\infty=\sigma^2M=Y(0)$; the §5 normalized first and second derivative ratios exceed $1/4$ and $3/20$ respectively by testing $x=1/9$ and $0$. This excludes e.g. simultaneous cutoffs $9/11,1/10,1/10$, not every possible slow-variation definition. The mirror uses proper normal distance, not cosmic time. Constant-curvature examples have zero variation (ratios for identically zero $Y$ undefined) and no negative witness.

## 4. Primary-text comparisons and outstanding series requests

1. **R19c / R14a–c / R16a–d.** Two-sidedness, flat overlap, separation of audit claims from receipts and short-strip caveats are present; M1 and classical context remain. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2#page=4) (2.6), Thm 1, (3.4)–(3.5) keep the total affine boundary term, with complete slices and both tails, not a residual inequality. [Zhang–Zhou v4](https://arxiv.org/pdf/2608.29556v4#page=11) §VI Thm 1 requires geometric convergence along the complete Bianchi I generator **and** some direction in $\ker p$ at every time; isotropy supplies the second only after I. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1#page=14) (24)–(27) use a horizon entropy expansion, not a full-axis FRW premise.
2. [Leblond–Marolf–Myers v3](https://arxiv.org/pdf/hep-th/0202094v3#page=16) §5.2 compare spherical conformal heights. [Gao–Wald v2](https://arxiv.org/pdf/gr-qc/0007021v2#page=11) Cor. 1 requires null completeness, convergence, genericity and compact Cauchy surface; de Sitter fails genericity. [Galloway–Solis v1](https://arxiv.org/pdf/gr-qc/0703131v1#page=3) Thm 1.2 assumes 4D globally hyperbolic asymptotically de Sitter vacuum with positive cosmological constant and line endpoints on both infinities; conclusion **open subset** containing a Cauchy surface. [Folkestad–Hernández-Cuenca v1](https://arxiv.org/pdf/2106.09037v1#page=6) Thm 1 applies to the complete de Sitter base with bounded $C^2$ log rescaling $\log(\cos\eta/v)$ and geometric convergence, not A07d's residual signs.
3. **R2 / S10b / R12a–e.** [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=9) (3.2)–(3.9) separate a traceless part and count Majoranas. The trace map $8\pi G_N(d,2a_E)$ agrees. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7) (2.7)–(2.11) count Dirac fermions, discuss vector $-18$ versus $+12$ and a finite $R^2$ shift; (2.12)–(2.16) are Euclidean closed slices with radiation constant, not this fixed state-free law. In units $\hbar=c=1$, $n$ copies of $(12,0,1)$ give $n\ell_P^2(-6,74)/(360\pi)$ or $(24,74)$ with the alternative weight before shifts. Only the former realizes row 1 at trace level; $H_\infty^2\ell_P^2=60\pi |A|/n\in(3.4,5.0)/n$. Neither gives the mirror Euler sign. [Nakayama v1](https://arxiv.org/pdf/1211.4628v1#page=5) (16)–(18) use a spatial warp without the derivative sector. Retain the linked A03 correspondence attribution and witness caveat; optional Pujolàs comparison unchecked here, archive open.
4. **S11a open.** No readable primary equations from [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson](https://doi.org/10.1103/PhysRevD.28.271) or [erratum](https://doi.org/10.1103/PhysRevD.28.2695.2) via APS/harvest, or [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) via publisher/alternate record. Unchecked, no inference from abstracts. **S11b partial:** [Simon](https://doi.org/10.1103/PhysRevD.41.3720) university copy/APS unchecked. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=7) (2.3)–(2.6) have matching first but opposite third tensor, moved to the gravitational side; (3.6)–(3.11) reduce perturbatively with radiation and $\Lambda$, dividing by $\dot a$ at (3.8). [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2#page=2) (3),(6)–(8),(15a) use opposite scalar sign for flat FRW and separate matter and derivative tests. In this draft's conventions the $\beta=0$ action function is $R-\alpha R^2/6$, derivative $f$; I does not assume a separate derivative sign. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1#page=12) (3.2a–d), M1–M3 treat reduction and iteration; coefficient deletion is neither. [Graham–Olum v2](https://arxiv.org/pdf/0705.3193v2#page=2) Condition 1 requires semiclassical self-consistency, not a residual tensor split.
5. **R3, R4, R6** A02 pulse and A01 family not imported; §§2–3 address the actual cuts and scales, not those sibling requests. **R5** terminology and three-tensor scope pass, update per M2. **R7 / S10a** shared reduction and comparison work; five-model integration, common template, numbered bibliography, notation table and explicit open coefficient cells incomplete (separate $p$ pressure/endpoint, $q$ endpoint/polynomial, $w$ covector/speed). **S10b** add the witness bounds; **S10c** P05 separate, label as conditional mathematics of an unreduced law, not demonstrated quantum physics or a publicly reproducible method. **R9** title and quantitative abstract stay cosmological; fix R19a.

## 5. Formal scope and provenance — R1 / S12

Read-only `proof_status` records, no proof jobs. Rehashed line-number-stripped targets with terminal LF and submitted root strings for all six; all twelve hashes match the [first report's exact evidence table](frw-classification.review.md#exact-evidence-and-scope) and each corresponding receipt. A09b fenced and frozen target `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`; submitted and current Main `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6`. Definitions 1–29 and type 39–61 agree, Main 73/428/478/578. Project creation → proved attempt 187 → plain 150 → paranoid 152 recorded 2026-12-12 UTC 06:13:09 → 06:13:37 → 06:14:28 → 06:16:59 (receipt finish times). No tensor, endpoint, geodesic or implicit positivity premise in this root.

Prior attempts → plain / paranoid, ordered by project creation: effective coupling 70 → 57 / 58,60; small curvature 122 → 79 / 91; wide 150 → 120 / 121; static wide 153 → 123 / 128; m2-gh-6 184 → 146 / 148. All listed receipts accepted exit 0; proved attempts zero errors/sorries, roots only `propext`, `Classical.choice`, `Quot.sound`. Submitted types contain the frozen propositions. A08a staticity clauses require law and field equation as well as completeness, not achronality or integrability. A07d 49–72 has strict calibration and two boundary limits, not completeness. A03 48–64,103–134,158–221,223–250 specify the signs, nonzero all-real affine generator, absolutely continuous timelike competitors, integrable total stress, conserved split and chart-wide pullback; 274–278 and static 273–276 negate chart implications, not assertions about the extensions or the stronger inequalities above.

**Internal-only, not publicly replayable.** All declare Lean 4.35.0, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, both implicit options off. Both A09b logs warn of a changed Mathlib revision; `lake-manifest.json` and `comparator.json` refused by status. No public immutable challenge-first solution/import bundle, actual dependency graph, comparator/checker versions, configuration, raw receipts and ordered revision/replay package established. Do not update the manifest and call it the same run. **S12a** this digest and calculation cover correctness only; require a separate matched physical report. **S12b** tensor checks and internal chronology above, public chain missing. **S12c / R8** dispositions scoped to this draft, no sibling closure, human specialist still required.
