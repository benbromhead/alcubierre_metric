## Joint flat chart bound

**A08a.4 · R14M2.1 / S08b, analytical.** In the [flat draft (1)–(9)](../research/papers/flat-frw-rigidity.md), a smooth positive scale factor on the full cosmic axis, global residual NEC and one two-sided complete null geodesic force staticity for **all coefficient signs** if the joint amplitude is at most $144/73$. This settles the previously undecided $C_+$ endpoint in A08a.2, not the sharp cutoff. Every nonstatic example must exceed $144/73$, but the infimum could equal it. Small’s $8/3$ upper example stands. No derivative bound, coupling floor, averaged sign or matter realization is assumed.

The new step is for $\alpha,\beta>0$. A08a.2 bounded the time eigenvalue and the scalar separately. At fixed $\beta/\alpha$ their worst values cannot be chosen independently. Use the ceiling $c=144/73$ even if the actual amplitude is smaller. Set
$$
 b=1-c/3=25/73,\quad T=(1-b)/b=48/25,\quad M=4T/3=64/25,
 \qquad K=\min(1,\beta/(4\alpha)).
$$
Then $b\le f=1-2\alpha(\dot H+2H^2)\le 1+c/3$. Both $3\beta H^2\le c$ and $12\alpha H^2\le c$: the spatial and scalar bounds give respectively $\dot H\le c/\beta-3H^2$ and $\dot H\le c/(6\alpha)-2H^2$. Exceeding either equilibrium magnitude forces finite-time blowup forward for negative $H$, backward for positive $H$.

In A08a.2 take $s=2$ and the **constant** $r=\min(1,5/(8K))$. Write
$$
 h=\frac{4\beta H^2}{3Mf},\qquad v=\frac{4\beta\dot H}{3Mf},\qquad y=b/f .
$$
Thus $0\le h\le K$ and the time eigenvalue gives $v+h\le y\le1$. The quadratic in $(\sigma,\theta)$ for $-fV'$ has leading coefficient 2 and determinant
$$
 \Delta=3-r^2M^2h^2-6M(1-r)v .
$$
Indeed $\dot W_r=-N+3H\dot f+4(1-r)\beta H^2\dot H$, so the mixed coefficient is $2-2rMh$ and the last diagonal entry is $2-rMh-3M(1-r)v$. For $v\le0$ or $K\le5/8$, $\Delta\ge3-(8/5)^2=11/25$.

Otherwise the definition of $f$ gives
$$
 (1+T)y=1+\frac{2\alpha T}{\beta}(v+2h)
 \le1+\frac{T}{2K}(v+2h).
$$
For $K<1$ the last inequality is equality, so $y\le1$ gives $v+2h\le2K$. For $K=1$ use $v+h\le1$ and $h\le1$ instead. Combining this bound with the one from $v+h\le y$ gives
$$
 v\le\min\left(2K-2h,\ \frac{1+(T/K-1-T)h}{1+T-T/(2K)}\right).
$$
The denominator is positive. The lines meet at $(2K-1,2-2K)$. On each segment the determinant at the upper boundary is concave in $h$, so only three points matter:

- At $h=0$ the subtracted term is $6M(K-5/8)/((1+T)K-T/2)$, increasing to $144/49<3$.
- At $h=K$ the boundary has $v=0$.
- At the intersection, with $u=K-7/8\ge-1/4$,
  $$
  25K^2\Delta=768K^3-1429K^2+736K-64
   =27/64-3u/4+(587+768u)u^2
   \ge27/64-3u/4+395u^2>0 .
  $$

The coefficients are bounded by the amplitude bounds, so the form uniformly controls $\sigma^2+\theta^2$ and hence $V^2=f^{-2}[\sigma+(2-rMh)\theta]^2$. Since $N\ge0$, the reciprocal argument on the entire affine line forces $V=0$ and then $H=0$. For $\alpha>0,\beta\le0$, $F\ge b>0$ and [A09b I](../research/papers/frw-classification.md#2-the-two-scalar-statements-and-their-proof) applies. For $\alpha\le0$ use A08a.3: the bound gives bounded $H$ and $\beta H^2\le3/2$ except that at the origin one uses $N=-2\dot H$ directly. The translated averages need no derivative limits: their bounds follow from the bounded primitives $H,H^2$ after integration by parts. For $\alpha=0$ the monotone polynomial in $H$ needs no averaging.

**Scope and precedent.** [Burwig–Easson, §II (3)–(6)](https://arxiv.org/html/2510.13971v2#S2) and [their later §§2–3 (1)–(11), Theorem 1](https://arxiv.org/html/2605.18965v2#S3) use the same affine clock but the **total** Einstein source. The latter distinguishes the joint lower limit from an existing integral; it does not require bounded curvature. Neither supplies this residual-NEC criterion. No equivalent located in the targeted flat-bounce and anomaly-rigidity search. This is a refinement for the existing synthesis, not a separate paper or a result about general conformal charts. **R14M2.2:** recheck the ratio truncation, determinant and three endpoint bounds independently before use. R14M2.1 remains open for independent review; the earlier optimization concerns that estimate alone. <!-- retry -->

### Evidence and manuscript decisions

Only the register and README changed in intake; both incoming hashes matched. No changed posts, flags, tasks, removals, proof records or generated archive paths. All 155 roster entries reconcile to eight boards. Subagent-inclusive archive checks retained the coordinator switches and report-time credits, notably GH8-2 and Feff4-2 (749–55), Wgh (1694 → 1721), SmallC’s two phases, the between-board P01 and P05 work and WaveFlat’s assembly. TimeTransfer’s earlier wall sampling (318, 1512, 1531; CheckRoutes 319) is not enough to attribute the distinct R21 ceilings. A08a.4 records the ratio calculation at derivation, not by assignment of the R14 reports. Other pending credits above remain unresolved. <!-- retry -->

**R1 / S12b.** All 1,153 local proof and paper blobs matched the [public tree at 996c637](https://github.com/benbromhead/alcubierre_metric/tree/996c6379c435aab76d51a3ed8786ef6e05a62239/research). Checked 114 export hash maps, dependency pins, toolchains, comparator targets and 211 accepted exit-zero receipt bindings. The [A08a statement (1)–(3)](../research/proofs/anec-small-curvature/Challenge.lean#L291) and [Main](../research/proofs/anec-small-curvature/src/Main.lean#L1296) match submission 122 and receipts 79/91 at **$9/11$ only**. A12a (55 → 33/36) and A09b (187 → 150/152) also have intact locks and matching root sources, not certificates for the extensions. A03f’s exported split Main matches 155/161, not the stored root code for failed attempt 177. The [history and replay limits](../research/proofs.md) stand. <!-- retry -->

**Hold all 13 drafts.** All 42 agent report hashes match; six concern earlier versions of R10, R12 and R20. Both roles and attached calculations are present per current digest. No interrupted draft, missing review or new qualifying root. A08a.4 changes the evidence for R14, R19 and S08/S10; no old verdict covers it. Retain all adverse verdicts and individual R1–R22 and S01–05, S08, S10–12 dispositions, including minor requests. Keep the flat-first synthesis, A07d/j’s distinct closed hypotheses, R19a’s global residual sign and the separate stationary P05 note. No simultaneous small-and-slow counterexample, warp inference or formal resource bound from 134. S11a texts, S11b.1 journal comparison, P06a original reports, independent replay and human QFT-on-curved-spacetime review remain outstanding. <!-- retry -->

