<!-- review: physics 26bc6e2ce28d5569354e2e187965275e271f26870146ac518a39fadf6cb9ca18 -->
# R23 v4 — independent physical-relevance review

**Agent verdict: revise and hold. Not peer review.** The strongest physical result I can defend is a distinction within a specified, unreduced local equation: a complete achronal generator can have negative **Einstein** average even with a positive null coefficient and a classically realizable residual. This does not identify a renormalized quantum state, a controlled expansion, or a negative matter average. On the bag comparison the very sources cited by v4 establish *pointwise NEC* for one proposed matter-side split that v4 leaves undecided. The chart unions and the main FRW examples do not depend on that error.

**Evidence lock.** I reviewed `frw-anec-classification.md` in the isolated editor, SHA-256 `26bc6e2ce28d5569354e2e187965275e271f26870146ac518a39fadf6cb9ca18` (line numbers below). The original evidence tree's manuscript is v3 `3ad5d4b8f3b61a3d6eaa4cb1f9dfa67cb3376c0692f1735962013ca7f92faece`, not v4. History: v1 `81a63e38` → v2 `57a6261f` (reports `7864bc22`, `b183f4e8`; [052](../../logs/052-review-frw-anec-classification.md) `df211b66`) → v3 ([review3](frw-anec-classification.review3.md) `5fade4cb`, [review4](frw-anec-classification.review4.md) `fc2dd645`; [054](../../logs/054-review-frw-anec-classification.md) `3aed42c1`) → this digest. I used the actual objections, not the earlier closure votes. Also checked [002](../../logs/002-six-draft-review.md) `4003a69e`, [003](../../logs/003-review-requests.md) `f7b883ed` and the 28 December `T…0002Z` records cited below. No changes to those records. No proof jobs. The optional `T210002Z` file was absent, so no A01p/p.1 or A15.10b conclusion.

## Findings requiring a response

**R23v4P1 — substantive evidence regression, §6.3(5), line 749.** The first three integral signs are consistent; the proposed $D+Q_q$ is **`1000`**, not `?000`, for the actual R22 bag and $0\le a_q\le\beta$. The inference is **not** from a positive integral. Read [R22 §5.3, (11)–(13), lines 286–380](null-complete-bag.md#53-pointwise-conditions-and-the-residual) `6b1f88e0` and [R24 §5 item 5 and Table 2, lines 640–656, 810](non-frw-anec-counterexamples.md) `cbe9a2a2` — both are the revisions v4 names at line 818. Put $A_b=|\alpha|$, $q_b=a_q/A_b$. At fixed geometry,
$$D+Q_q=(1+q_b)(G-A_bH^{(1)}/6)-q_bG.$$
The first parenthesis has nonnegative null projection even on the switch, and $G_{kk}\le0$ on the bag. In $L^2=A_b/8$ units the scaled difference of its normal and slice mixed entries is $z^4[m-(8/3)(d-\mathcal Rm)]$, where $m$ and $d$ are the corresponding Ricci and scalar-Hessian differences. My independent check below gets all eight polynomial tests, including the $4z^5 S$ baseline through the switch. With the companion's step derivative bounds $(4,32,850)$, the loss is at most $3301z^5/20000<4z^5/22$ and $S>1/22$. Cap and flat side give zero. Conversely the neck density numerator is $-(2395148947+1818068947 q_b)/128000000$ and the positive cap cosmological term fails SEC. Thus not WEC, DEC or SEC. For $D$ itself give `1100` at least through $1\le\varrho\le8$, `11?0` above 8 in those sources, rather than hiding the interval behind “near 1”: at $z=9/4$, the companion's outgoing $\Delta_D/S<-54+225(16/67)<0$ at 8 and its slope is positive. Preserve `0000` for $G,T^Q,Q_q$ in the quoted range. Label the shift **analytical**, not the chart root or a proof of a state. At $a_q=\alpha<0$ the shifted sum is $G$ instead.

**R23v4P2 — incomplete physical map and witness ledger (R23a,c; R2–5; S10a,b,d).** Table 2 gives six columns but changes the requested axes. In particular *small plus slow* has no coefficient-wise column or equivalent keyed list; W is folded into some C's, and “positive / floor” sometimes means pointwise, sometimes $1/500$, sometimes $1/2$. Preserve the useful flat/full-FRW distinctions and add a compact keyed comparison. For the specified joint tests every proven small R survives by restriction; the two $0^+$ C's do **not** carry over, so mark the general cases not disposed of by an R as open here. Keep the two different derivative tests and frames explicit. A lens cut is not an inextendible witness. In [R24 §3 and Table 2](non-frw-anec-counterexamples.md) extension to the ambient metric loses residual NEC, not just a proof of it; link the cut/sign tests, and do not infer a universal extension obstruction.

Table 6 omits the conditional vacuum union, HW3, the other round families of §3.2 and the displaced/prescribed data of §5.2; widths alone are not the defined derivative ratios. Give $G,D,T^Q$ bits and scale ranges or explicit unknowns, also for chart-only comparisons via the appropriate companion rows. Several entries can be supplied without optimization:

* For U1 let $z_U=w+3/2$. Then $U=\mu_U^2(z_U-1)e^{-2w}/z_U^2$, $X=-\mu_U^2 e^{-2w}/z_U^2$. Both $U$ and $|X|$ decrease outwards, and $|3X+Y|\le3(X+Y)$. Thus $A_{\rm amp}=\max(32/3,16|\beta|/\alpha)$ and the displayed $F(0)$ is the minimum. $Y$ peaks at zero with $\partial_w\log Y=-44/15$ there, so $D_2\ge352D_{\max}/(15\alpha)$. Moreover $N/Y\to62$ while $\rho/Y\to0$ by (8)–(9), so DEC fails. For G3 $F$ is affine with positive limiting value and negative center; $D_2=2/(1+\varrho)$. For HW3 already $\beta X\to1,Y\to0$ implies $A_{\rm amp}\ge3$.
* For prescribed open vacuum the turn constraint itself excludes the amplitude test. With $y=p_s/U_s$ at $h_s=0$, $m=\max(3|y|,|y-2|)$, the amplitude there is $U_s T$, $T=\max(6|1-y|,r_{\rm op}m)$. Since $U_s(1+r_{\rm op}-y^2)>1$, $|y|\ge1$ gives $U_sT>3$; otherwise $(1+r_{\rm op}-y^2)/T\le(1+y)/6+1/m\le11/12$ (split at $1/2$). Thus $U_s T>12/11$. This independently checks the **lower test** in [20:00 lines 58–68](../../logs/20261228T200002Z.md), not its sharp global continuation proposal. $F<0$ at any turn; $f$ need not be negative. The exponential-end orbits here with $\Lambda>0$ have `0000 / 1110 / 0000` in the order above. No jump from local turn optimization to a global minimum.
* For the §3.2 vacuum union use `0000 / 1110 / 0000` too. In particular for $n_v$ identical Maxwell vectors at $+12$ and zero shift, $C_0\ell_P^2=18\pi/(5n_v)$, $\sup R\ell_P^2=216\pi/(5n_v)$, $A_{\rm amp}=93/50$, $D_2=31/25$, $\inf F=-18/25$; 136 copies get the scalar below one, **not** a joint pass. Specify that “requiring a counterterm shift for the bounces” (709) concerns the *listed* flat examples only: the §3.2 $b_{\rm list}=1$ scalar bounce needs none.

**R23v4P3 — scope and replication (minor to moderate).** The abstract has genuine numbers and the correct no-state caveat. Name the all-coefficient, all-profile infimum there and the hemisphere versus full-sphere distinction; give an actual size/variation example (e.g. finite rows $A_{\rm amp}>3/2$, sampled $D_2\simeq3.76$–$4.28$) so a positive $F$ is not mistaken for a perturbative regime. The headline of the paragraph at 389 still advertises the earlier bracket, though (24) supersedes it. At 553, 604, 629–630, 822 give a stable path to the two A03i checks and their revision and state how positivity was reproduced; the prose and Table 5 do not identify a two-party certificate. The $F/A$ test plus compactness is sound for each fixed parameter, but supply a quantitative bound on $\inf F$ versus $A$ or label the lower value unknown beyond positivity. $F_\infty$ is an **upper** bound on the infimum. The sampled active-scale numbers are not the uniform lower tests in [07:00 line 64](../../logs/20261228T070002Z.md). Do not upgrade them by implication. S03e's search history is not recovered by testing the final polynomials.

**R23v4P4 — minor notation/source hygiene.** Table 1 is useful but not one-to-one: $\phi$ is the chart map and canonical field, $P$ Schouten and (22)'s polynomial, $S$ total and the scalar bound at 508, $K$ the multiplier parameter and Table 5 scale, $x$ both bounce variables, $L_0$ the endpoint coefficient and Hardy weight. Reserve separate symbols, including the normalized Hubble rate versus its square and the field argument versus $V$ evaluated along the profile. At (13) the strict recipe adds a number to inverse length-squared terms to specify a rate; say explicitly it uses numerical values in a fixed length unit before restoring dimensions. The displayed tables have consistent separator counts and references run 1–48, but [7] is not actually cited in the body (intervals beginning with 7 are not citations). Cite the applicable geometric comparison or remove and renumber. Fix the stray backtick before V–VI at 132. Cite [21, (2.10)] for the half-action coefficient; [25, (2.13a)] supports the variation, not by itself that action normalization.

## Request dispositions on these bytes

* **R23v2M1–6, M7–8; R23b/b.1,d; R10, R14, R16, R19.** The unrestricted W ranges, zero-$\alpha$ implication, corrected null image $\phi_0+\phi_1=1$, $\cos^3\eta$ chain rule, pointwise versus analytical floor, lens predicates, strict bracket, central versus sampled ratios and A03i `1110` are correctly distinguished; notation/coverage still P2–4. Theorem 2b needs global NEC, Theorem 3 only signs on $Y>0$; a negative $N_0$ with $H=-t^3$ attacks monotonicity, not completeness. Flat overlap is strict only as a predicate. Shifted limits and the separate clause-5 bounds survive. The signed reduction (4)–(9) gives $H^{(3)}_{rr}=-3\varepsilon X^2$, $H^{(1)}_{rr}=18\varepsilon(YU-2HU')$, $\Pi'=-3HN$ without division; static tangential density is cosmological pressure. Keep the mirror apart, not a static W solution. These are analytical checks, not a replay of all tensor identities.
* **R23v2P1–4, P5a–e; R23v3P1–2; E1, E2/E2a–d; S01, S03, S08.** [05:00 line 170](../../logs/20261228T050002Z.md), [06:00 lines 98–134](../../logs/20261228T060002Z.md), [07:00 lines 7–64](../../logs/20261228T070002Z.md). The large power is $\nu=5$ not $1/5$; $D_2\simeq0.077$ does not alone pass both derivative cuts. At 100 I obtain $D_2=1/299$, $D_1\simeq0.0315$, $c_*\simeq200.67$. Global factors $128/3$ times the scale ratio and 16, not doubled pointwise tails; curved amplitudes $9/2,24$ and the separate $[2.4,3.2]$ cover are fixed. The overlap $[3,4]$ is residual W+DEC, not positive coupling. In the closed cover $5N/Y=2+4\xi+z_c(44-60\xi)$ and both density and DEC triples stay positive. The ten endpoint ppm floors and 8875 interior pass check out below; 8876 fails at both opposing constraints at the given weight. The 616 row fails 3900 ppm at both centers; all other rows survive 4000 by affinity. Indeed $p<0$ on the unshifted five rows (additional exact check below), so positive transfer retaining NEC also retains DEC there. This is not a state theorem. The removable-factor limit gives $B_0(1)=1046404800/16000000>0$ and about $0.1649042822$ at the trial minimum, not exact 0.165. Species framing, both vector conventions, general amplitude symbol, undefined unbounded-$Y$ ratios and scalar anti-friction are corrected. Conservation with $\dot\phi=\sqrt N>0$ supplies the scalar equation; the endpoint mass $P(1)(3-P(1))h^2$ stays positive under the rescaling, but this realizes only $D$.
* **E3, E4, E15; R13/S04.** [06:00 lines 98–105](../../logs/20261228T060002Z.md), [20:00 line 134](../../logs/20261228T200002Z.md). Corrected historical/current split, chart negations versus (analytical) integration by parts, two finite grids, and $L^2$ tail argument. The sign at the turn follows by completing a square; $L'_{\rm ode}=2h_s(q'_s-\mathcal F_{\rm ode})$ even through zero. The displaced simple minimum, not the quartic datum, has the one-bounce neighborhood; no inhomogeneous stability. RK4 results below agree. No comparison between global $D_2$ and the central ratio follows from the denominator alone. Arbitrary $\Lambda$ is not a receipt. Physical gap: P2.
* **E5, E12/12.1, E13–14.** [13:00 line 193](../../logs/20261228T130002Z.md), [15:00 line 293](../../logs/20261228T150002Z.md), [17:00 lines 141,232,246](../../logs/20261228T170002Z.md). Full round, whole axis, $C_\star>0$, negative $\alpha$, global NEC and half floor give $C_\star\sup X\le1/2$ by the blow-up test; the end contradiction uses $r_{\rm cl}/v^6$, not assumed regularity. No transfer to general charts. In the regular comparison the positive $b_a v^2/2$ remainder handles equality at $17/6,51/2$ and excludes **noncosines**, not parameters. The new bracket, $1000/1001$ rescaling and $2P(1)=4.486>4$ zero-transfer tail are distinguished; there is no universal zero margin. General clause 5 is not metric rigidity. See P3 for presentation.
* **E6, E6a, E7–11.** [14:00 lines 51–57,185–192](../../logs/20261228T140002Z.md). Correct timelike $\varrho>9$ flat regime versus static below, curved seam, W2/W3 split, G3 including zero not 1, U4 static N, A07i W from 1, round N above 3 and W above 4, U1 through and below the seam, A07h.1 N not W and A07l independent W. No use of $\neg MCinf$ to infer $\neg MC$. In the conditional $+12$ union $b_{\rm list}=3\kappa_{\rm f}(2-\kappa_{\rm f})$ kills both flat endpoints, and $K_0/C_0=(b_{\rm list}-3)/(b_{\rm list}+1)$ kills both round ones with line 304's $C_0$. The seam is flat. $\beta h^2=3(2-\kappa_{\rm f})/[2(3-\kappa_{\rm f})]$ and $\beta C_0=b_{\rm list}/[2(b_{\rm list}-1)]$ give the stated upper-root boundary. Not a common fixed $\Lambda$ or EFT continuation.
* **R4, R6, R7, R9; S02 comparison, S10.** $L<\pi$ means each interior great-circle arc has elapsed conformal time equal to the full spherical distance. A positive minimum scale and conserved spatial momentum give finite-interval continuation on complete slices. This preserves the tested line and local signs on the full sphere, not GH or off-axis completeness on the cut. The flat exponential has a finite past affine end. Static Poincaré horizon loss differs from the missing timelike boundary; the global AdS fiber extension still admits escaping diamonds, not [48]'s hypothesis. R20 and R22 are not an extension pair. Single synthesis and no propulsion claim appropriate; P1–4 remain. Other tracks' independent optimization and matter questions, R15/R17/R18 and S05 are not closed by this review.

## Sources and formal boundary

**S11a,b / R2, R10, R12–14, R16, R19.** These are primary passages I opened, numbered as in v4; no reliance on abstracts.

* [1, Condition 1 and qualification on the next page](https://arxiv.org/pdf/0705.3193) tests the self-consistent **full** source well below Planck curvature. [6, (2.4)–(2.5), (3.5), (A.2)–(A.3)](https://arxiv.org/pdf/2605.18965v2) uses $d\lambda=a\,dt$ at unit normalization and independent endpoint limits including infinity; v4 adds achronality and absolute integrability. [29, §III following (32)](https://arxiv.org/pdf/0910.5925) drops an integrated scalar Hessian in a transformed-state calculation, not in pointwise residual NEC.
* [9, (1)–(2)](https://arxiv.org/pdf/1301.5002) removes type D; [10, (1.1) and scope at end of introduction](https://arxiv.org/pdf/1603.03771) gives the collider inequality in its unitary parity-preserving unique-stress setting. Keep positivity conditional on the stated bounds, not a theorem about arbitrary nonconformal matter. [11, (3.6)–(3.9)](https://arxiv.org/pdf/0712.2786v3) Majorana and [12, (2.6)–(2.11), (2.15)–(2.16) and following paragraph](https://arxiv.org/pdf/hep-th/0010232v4) Dirac weights agree after doubling. The latter's Euclidean vacuum constant is $\alpha_{\rm HHR}/2$, not universally zero. Including $8\pi G_N$ gives the $\ell_P^2/(360\pi)$ unit in (42); the Lorentzian inverse-metric variation gives $\Delta\alpha=-96\pi G_N\kappa$ or half with [21, (2.10)](https://arxiv.org/pdf/1607.01699)'s coefficient. The 132→222 ESU change shifts both sides of a consistent subtraction by 90. A fixed old reference's −90 is not an excitation. I recover $(12,0,1)\to(-6,74)$ vs $(24,74)$, $R(0)\ell_P^2\simeq113.13/n$; reducing this by copying the list does not shrink the dimensionless test.
* [25, (2.13a,b), (3.1a,b), (4.1)–(4.3b), (4.6a,b) and following paragraph](https://arxiv.org/pdf/2308.11040v1) uses the same first tensor and opposite third, matching the source with the sign change, and separates radiation from the closed conformal vacuum. Its divergent plus branch is discarded at fixed classical scale. A trace match is weaker; v4's conditional vacuum calculation is not an independently established Maxwell state. [30, (6)–(9), (15a)](https://arxiv.org/pdf/0708.0411) assumes $f'>0$, separate derivative signs and opposite flat scalar sign. [47, (16)](https://arxiv.org/pdf/1211.4628) gives $2A''=T^t{}_t-T^r{}_r-4aA''A'^2$; the $\alpha=0$ reduced comparison is appropriate, no alleged correction to (15).
* Author scans [26, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) and [27, pp. 1954, 1957–58 (3)–(9), (30)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2): quantum origin alone does not impose a small perturbation. Restrict the quoted dictionary strictly to (9), as v4 largely does. On the unit static cylinder the time entries in (3)–(5) are $-18,-6,3$, so (6)–(7) divided by three give $-2\beta_S$ versus (9)'s $-6\beta_S$. Do not infer action parameters. The cosh in (38) with (37) is the expandable branch, not an exact arbitrary-residual result. [28, preprint (2.3)–(2.6), (3.8), (3.12)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002) divides by $\dot a$ in (3.8); expanding (3.12) leaves a minus sign, not (3.14)'s plus. Keep that and the trace of the printed second tensor (extra Ricci square) out of the derivation pending edition checks. No claim about the journal text.
* [40, Def. 1.3, Thm 1.6(i), next paragraph, (4.7), §5 proof before (5.4)](https://arxiv.org/pdf/1707.09058) supports the warning about the proof's weighted null completeness: at dimension four and weight $-\log f$ this costs $\int f\,d\ell$ on both ends of every generator. V4 uses its own Riccati argument. [41, Cor. 1](https://arxiv.org/pdf/gr-qc/0007021) needs null genericity and compact Cauchy slices; [43, Thms 1.2 and 4.1](https://arxiv.org/pdf/gr-qc/0703131) needs asymptotically de Sitter ends, GH, a line reaching the conformal boundaries, vacuum or conditions A–D, and gives an open subset. [44, Thms 1–2](https://arxiv.org/pdf/2106.09037) starts with zero null curvature, not a residual sign. [48, Thm 1](https://arxiv.org/pdf/1704.00353) needs time-oriented smooth GH and timelike completeness, met on the full FRW examples, not inferred from one line.
* **Unchecked:** [8,13,14,17,18] full equations (metadata only or publisher denial); [19] image not recovered; [28] journal; historical comparisons not individually listed above, including optional [46]. No priority, novelty or edition conclusion. Keep S11a and the unresolved S11b edition issues open.

**R1/S12b.** I compared the static public [later export](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) to the original evidence tree for all 21 Table B.1 projects. Challenge, Main, SHA256SUMS, receipts, comparator, toolchain, lakefile and manifest matched, including segmented comparison below the raw reader limit, as did 53 additional checksum-listed source files. Local checksum entries and Table B.1 digest pairs match. One resolved nine-package list, Lean `v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` versus `inputRev=v4.35.0`, Challenge/Main targets with named selectors, nanoda on, only `propext`, `Classical.choice`, `Quot.sound`; 43 listed accepted mode records, exit 0. [First export](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) yielded 19 receipt sets, not mirror/bag, and plain only 155,164,166,176 as described. The six newer companion prefixes plus R20/R22/R24 at 818 match disk. This orders exported records, not private proof edits.

I compared the root statements and sampled supporting definitions: `anec-m2gh-open/Challenge.lean` 50–64,108–126,182–191,209–237,245–265 (component law, AC competitors, integrability, one pullback, conserved residual and bounded-time endpoints), `m2-iff` 253–258 and Main 2636,2660,2673, `small-curvature` 291–305, `effective-coupling` 270–297, `m2-globally-hyperbolic` 296ff, `wide2` 274ff, `m2gh-u3-all` 269–282 and `wedge-bag` 278ff. These are not a common locked synthesis; separate negations alone do not identify a shared profile. No kernel replay, independent verification of every imported proof or reconstruction of all polynomial searches. Private intermediates and pre-backfill history remain internal-only, not publicly replayable. **S12a** supplies only this role; obtain the other independent role on the same digest and new checks after revision. **R8/S12c: independent human QFT-on-curved-spacetime specialist required before submission.**

## Independent runnable calculation

Command for **each** block: `python3 -` with the code on stdin (Python 3.10+, standard library, assertions on). I ran my own isolated Python calculations, no repository code. These are diagnostic cross-checks, not certificates.

### Shifted NEC, independent of the printed pressure polynomial

Assume the R22 profile and the analytic Taylor/exponential bounds in §§3, 5.3. Use $u=S+ez^2$ only on the constant-step pieces and for the switch baseline, not as the actual switch. The Hessian difference follows from $Z_x^2=1-u$, $Z_{xx}=-u'/2$. After clearing the indicated denominators the rational products have degree at most 17 (at most $b^{-6}$ before substituting the Taylor bounds); interpolate by forward differences on the polynomial only. Test the Bernstein coefficients recursively, then compare the propagated error from the supplied derivative bounds separately.

```python
from fractions import Fraction as Q
from math import comb, factorial

def null(z,u,v,w,k):
    # u and its first three ordinary radius derivatives; L^2=|alpha|/8
    m=v/z-2*u/z**2
    R=6*u/z**2+3*v/z
    R1=3*w/z+3*v/z**2-12*u/z**3
    R2=3*k/z-18*v/z**3+36*u/z**4
    d=(1-u)*(R2-R1/z)-v*R1/2
    return z**4*(m-Q(8,3)*(d-R*m))

def poly(W,row,ep,e):
    t=Q(W); z=t+Q(3,2); b=20-t; y=2*t+t/(20*b); l=-2-b**-2
    def value(a):
        return null(z,a+e*z*z,a*l+2*e*z,a*(l*l-2/b**3)+2*e,a*(l**3-6*l/b**3-6/b**4))
    assert value(0)==0
    plus,minus=value(1),value(-1)
    T=lambda x,n:sum(x**i/factorial(i) for i in range(n+1))
    q,scale=[[(T(-y,3),b**9),(1/T(y,4),b**10*T(y,4))],
             [(0,b**6),(1/T(y,2),b**8*T(y,2))],
             [(0,b**6),(Q(1,16),b**6)]][row][ep]
    return scale*((plus-minus+q*(plus+minus))/2-(4*z**5 if row==1 else 0))

def check(row,ep,e,left,right):
    # interpolate in W. After clearing, degree <=17 by denominator counting.
    d=[poly(i,row,ep,e) for i in range(19)]
    g=[]
    while d:
        g.append(d[0]);d=[b-a for a,b in zip(d,d[1:])]
    while g[-1]==0:g.pop()
    n=len(g)-1
    def certify(a,b,depth):
        p=[g[-1]]
        for j in reversed(range(n)):
            p=[g[j]]+p
            for i in range(1,len(p)):p[i]*=Q(b-a,j+1)
            for i in range(len(p)-1):p[i]+=p[i+1]*(a-j)/(b-a)
        if all(sum(p[i]*Q(comb(k,i),comb(n,i)) for i in range(k+1))>0 for k in range(n+1)):return 1
        assert depth<6
        c=(a+b)/2
        return certify(a,c,depth+1)+certify(c,b,depth+1)
    return n,certify(Q(left),Q(right),0)
for row,e,a,b in [(0,0,0,.5),(1,0,.5,1.5),(2,0,1.5,20),(2,Q(1,50000),1.5,20)]:
    print(row,e,[check(row,ep,e,a,b) for ep in (0,1)])
loss=(Q(700,8)+180*Q(5,4)+16*Q(81,4)+8*952)/50000
print('step',loss,loss<Q(4,22))
```
Observed:
```text
0 0 [(15, 2), (17, 2)]
1 0 [(11, 1), (15, 1)]
2 0 [(9, 7), (9, 7)]
2 1/50000 [(11, 7), (11, 7)]
step 3301/20000 True
```

### Table 5, one-dimensional rational check

Rate one; `den` is $K^2q^2$, `X,Y,U` are numerators with that denominator, `u,b` encode $10^5|\alpha|,2\cdot10^5\beta$. `N,rho` scale the physical quantities by $10^5$ and $2\cdot10^5$ times `den` squared respectively. The booleans check a lower ppm test, next-integer failure at the stated point, negative pressure, density floor and DEC margin. Interior booleans: positivity test and strict negativity at zero and $2113/20000$ respectively. This does not optimize over other profiles.

```python
from math import sqrt,pi,comb
rows=[(680,[-820,485,-446,289,-129],10,14,2631,1813),
 (760,[-558,223,-195,109,-57],14,20,2229,1517),
 (821,[-388,101,-88,38,-24],20,28,1759,1238),
 (616,[-1080,868,-980,1035,-1008,669,-235],7,8.5,3282,2609),
 (615,[-1069,817,-890,898,-850,550,-194],8.5,10,2674,2212)]
from fractions import Fraction as F
from math import lcm
def add(*P):return [sum(a[i] for a in P if i<len(a)) for i in range(max(map(len,P)))]
def mul(a,*P):
    for b in P:
        if type(b) is int: a=[b*x for x in a]; continue
        out=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):out[i+j]+=x*y
        a=out
    return a
def dx(a):return [i*a[i] for i in range(1,len(a))]
def bounds(A,depth):
    n=len(A)-1; den=lcm(*(comb(n,i) for i in range(n+1)))
    B=[sum(A[i]*comb(k,i)*(den//comb(n,i)) for i in range(k+1)) for k in range(n+1)]
    def test(p,d):
        if min(p)>0: return True
        if d==0:return False
        l=[];r=[]
        for j in range(n+1):
            l.append(p[0]<<(n-j));r.append(p[-1]<<(n-j))
            p=[a+b for a,b in zip(p,p[1:])]
        return test(l,d-1) and test(r[::-1],d-1)
    return test(B,depth)
x=[0,1]; z=[1,-1]
for row,(K,c,L,R,l,r) in enumerate(rows):
 PN=[]
 q=[1000]+c; h=add(q,mul(z,dx(q),-2)); den=mul(q,q,K*K)
 X=add(mul(x,h,h,K*K),mul(z,q,q,q,q))
 Y=mul(z,add(mul(h,q,K*K),mul(x,dx(h),q,2*K*K),mul(x,h,dx(q),-2*K*K),mul(q,q,q,q,-1)))
 U=add(Y,mul(X,2))
 for ep,(u,b) in enumerate([(l,int(L*l*2)),(r,int(R*r*2))]):
    low,M,t=(650,120000,77000) if K>620 else (1000,130000,120000)
    FF=add(mul(den,100000-low),mul(U,2*u),mul(X,-b))
    B=mul(z,add(mul(dx(U),q),mul(U,dx(q),-2)),2)
    J=add(mul(z,add(mul(B,q),mul(x,dx(B),q,2),mul(x,B,dx(q),-6))),mul(x,h,B,-1))
    ft=add(FF,mul(den,low)); N=add(mul(Y,ft,-2),mul(J,-2*u*K*K))
    rho=add(mul(X,den,600000),mul(X,X,-3*b),mul(Y,U,-6*u),mul(x,h,B,12*u*K*K))
    def remz(p):
        g=[]; s=0
        for v in p:s+=v;g.append(s)
        assert s==0
        while g[-1]==0:g.pop()
        return g
    n=remz(N); rad=mul(z,q,q,q,q,q,q,q,q)
    j=[(4799,5092),(8527,7070),(8111,5996),(3653,3627),(5570,6018)][row][ep]
    def at(P,x):
        s=0
        for a in reversed(P):s=a+x*s
        return s
    def thresh(j):return add(mul(n,1500000),mul(rad,-j*b))
    xu=F([0,117,83,0,0][row],1024) if not ep else F(0)
    PN.append((b,thresh(8875),thresh(8876)))
    print(K,u,j,bounds(thresh(j),7),at(thresh(j+1),xu)<0,bounds(add(rho,mul(N,-2)),0),bounds(add(rho,mul(den,den,-380000)),3),bounds(add(rho,mul(N,-1),mul(den,den,-300000)),3))
 if K==760:
    for j in (1,2):
        P=add(mul(PN[0][j],2619*PN[1][0]),mul(PN[1][j],7381*PN[0][0]))
        print('interior',j,bounds(P,7),P[0]<0,at(P,F(2113,20000))<0)
```
Observed:
```text
680 2631 4799 True True True True True
680 1813 5092 True True True True True
760 2229 8527 True True True True True
760 1517 7070 True True True True True
interior 1 True False False
interior 2 False True True
821 1759 8111 True True True True True
821 1238 5996 True True True True True
616 3282 3653 True True True True True
616 2609 3627 True True True True True
615 2674 5570 True True True True True
615 2212 6018 True True True True True
```

### Open vacuum sample

Equation (40), tuned even datum, double-precision RK4. Columns: ratio, steps per time unit, max absolute E, active derivative pair, min F, min f and its time, maximum constraint drift. Grid values only, no validated error or tail enclosure.

```python
from math import exp
def run(r,end,n):
    def rhs(v):
        a,h,p,q=v
        u=exp(-2*a)
        return h,p,q,-(1+2*r*(h*h-u))*(p+u)-3*h*q-6*p*p-2*p*u+2*u*h*h+2*u*u
    def step(x,y,c):return tuple(a+c*b/n for a,b in zip(x,y))
    v=(0,0,0,0);mf=(10,0);mF=10; Y=Y1=Y2=drift=0
    for j in range(n*end+1):
        a,h,p,q=v;u=exp(-2*a);D=h*h-u;E=p+u
        f=1+2*(2*D+E);mf=min(mf,(f,j/n));mF=min(mF,f+2*r*D)
        k1=rhs(v); Y=max(Y,abs(E));Y1=max(Y1,abs(q-2*h*u));Y2=max(Y2,abs(k1[3]+(4*h*h-2*p)*u))
        drift=max(drift,abs(D+r*D**2-E*(2*D+E)+2*h*(q-2*h*u+4*h*E)-r))
        k2=rhs(step(v,k1,.5));k3=rhs(step(v,k2,.5));k4=rhs(step(v,k3,1))
        v=step(v,[a+2*b+2*c+d for a,b,c,d in zip(k1,k2,k3,k4)],1/6)
    m=max(1,r)
    print(r,n,'%.5f %.5f %.5f %.4f %.4f %.5f %.1e'%(Y,m**.5*Y1/Y,m*Y2/Y,mF,*mf,drift))
for r,end in [(1,10),(100,2)]:
    for n in (2000,4000):run(r,end,n)
```
Observed:
```text
1 2000 1.73653 1.13235 3.48669 -3.0000 -1.0000 0.00000 6.0e-14
1 4000 1.73653 1.13235 3.48669 -3.0000 -1.0000 0.00000 1.7e-14
100 2000 16.15865 215.72521 44322.98711 -201.0000 -15.1903 0.44850 1.2e-07
100 4000 16.15865 215.72847 44322.98711 -201.0000 -15.1903 0.44850 7.3e-09
```
