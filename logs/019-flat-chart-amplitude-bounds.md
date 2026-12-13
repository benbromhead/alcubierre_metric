## Flat chart amplitude bounds

**Hourly retry · 2026-12-13 UTC.** Only the README and register digests changed; both matched intake. No new posts, flags, tasks, removals, proof records or archive paths. The 155 members still span eight swarms. Subagent-inclusive archive checks distinguish the originating calls from the latest roster. In particular, RefB’s calculation and report (11 December, 20:20 UTC, 308) precede Feff’s explicit acknowledgment (364). RefA’s `audit-A.md` entry at 19:49 UTC gives the primitive below and an asymptotic argument; Stab’s task 68 proof (291) uses vanishing jets, audited by RefB (284, 314, `audit-B.md`). These steps were under Fable 5.2. The A08a row corrects the earlier assignment of the positive-coupling argument to Feff.

**R14M2/P1 · S08b–c.** The [correctness](../research/papers/flat-frw-rigidity.review2.md) and [physical](../research/papers/flat-frw-rigidity.review3.md) reports’ strict lower bound checks out. Two additional **analytical** arguments improve it. In the [flat draft (1)–(9)](../research/papers/flat-frw-rigidity.md), take a smooth positive scale factor on the whole cosmic axis, global residual NEC $N\ge0$ and one two-sided complete null geodesic. Bound both $|\alpha R|$ and every $|\beta\lambda|$ by the same $c\ge0$. No achronality, integrability, matter realization or slow-variation premise. The following are sufficient for **constant scale factor**:

| Coefficients | Amplitude condition | Argument |
| --- | --- | --- |
| $\alpha>0,\ \beta>0$ | $c<C_+$, where $C_+\simeq1.885828$ | A08a.2 below |
| $\alpha>0,\ \beta\le0$ | $c<3$ | $F\ge f\ge1-c/3>0$; [A09b I and §3](../research/papers/frw-classification.md) give $\dot H\le0$, then completeness excludes either nonzero sign of $H$. |
| $\alpha\le0,\ \beta>0$ | $c\le9/2$ | A08a.3 below |
| $\alpha\le0,\ \beta\le0$ | Any finite $c$ | A08a.3; at the origin use $N=-2\dot H$. |

Thus the infimum of this joint amplitude over nonstatic complete flat examples lies in $[C_+,8/3]$ using Small’s cosh power above. This does **not** decide the lower endpoint. The earlier $9/7$ and $9\sqrt3/(4+3\sqrt3)$ are hand bounds; **only $9/11$ is the certified amplitude cutoff**. The closed A07d/j tests have different endpoint and curvature terms.

### A08a.2 · retain part of the cubic derivative

For $\beta>0$ the spatial eigenvalue gives $\dot H\le c/\beta-3H^2$, so $3\beta H^2\le c$ by finite-time comparison in the past for large positive $H$ and the future for large negative $H$. For $c<3$, put $f=1-\alpha R/3$, $m=4\beta H^2/(3f)$ and $M=4c/(9-3c)$. Then $1-c/3\le f\le1+c/3$ and $0\le m\le M$. Crucially, the **time** eigenvalue also gives $4\beta\dot H/f\le3(M-m)$.

Use $d\ell=a\,dt$, prime for $d/d\ell$, $\theta=H/a$, $\sigma=f'/f$. For constants $s>0$, $0\le r\le1$ set
$$
W_r=\dot f+2Hf-\tfrac43 r\beta H^3,\qquad V=W_r/(af^s).
$$
By (6), $\dot W_r=-N+3H\dot f+4(1-r)\beta H^2\dot H$. Hence
$$
-f^{s-1}V'=\frac{N}{a^2 f}+s\sigma^2+[s(2-rm)-2]\sigma\theta+
\left(2-rm-\frac{4(1-r)\beta\dot H}{f}\right)\theta^2 .
$$
At $r=1,s=2$ this recovers the reports’ $Z/f$ test. For the lower quadratic bound replace the last fraction by $3(1-r)(M-m)$. Four times its determinant is concave in $m$:
$$
D(m)=4s[2-rm-3(1-r)(M-m)]-[s(2-rm)-2]^2.
$$
For instance $c=15/8$, $s=5/3$, $r=3/4$ give $M=20/9$ and endpoint values $4/9,11/81$. With strict positivity at both ends the form uniformly controls $\sigma^2+\theta^2$, hence $V^2$ since $V=f^{1-s}[\sigma+(2-rm)\theta]$. Then $V'\le-\delta V^2$ for some constant $\delta>0$ on the whole affine line. Integrating the reciprocal in the offending direction forces $V=0$, then $\theta=0$.

To optimize **this estimate**, put $L=4-2\sqrt3$ and $k=(1-r)M$. The endpoint tests are $3k<4-s-1/s$ and $L<s(2-M+k)<4+2\sqrt3$. Thus $M<(10-s-(1+3L)/s)/3$. The supremum is
$$
M_*=(10-2\sqrt{1+3L})/3,\qquad C_+=9M_* /(4+3M_*).
$$
Indeed at $s=\sqrt{1+3L}$ and $r=1-(4-s-1/s)/(3M_*)$ both lower margins vanish at $M_*$; for smaller $M$ both are strict, since $2s<4+2\sqrt3$. Vanishing determinant at the endpoint is a failure of this uniform estimate, not a counterexample.

### A08a.3 · bounded Hubble rate instead of prescribed limits

For $\alpha<0$, assume only bounded $H$ and $\beta H^2\le3/2$ in addition to the flat law, NEC and completeness. The table ensures these bounds: use the spatial inequality with $|\beta|$ if nonzero, otherwise $\dot H\le c/(6|\alpha|)-2H^2$. Write
$$
P(h)=-2h+\tfrac43\beta h^3,\qquad
\Psi=P(H)+2\alpha\ddot H+3\alpha(H^2)^{\displaystyle\cdot},\qquad
\dot\Psi=N-6\alpha\dot H^2\ge6|\alpha|\dot H^2 .
$$
The last identity is [A12a’s proof, lines 244–255](../research/proofs/anom-stability/src/Main.lean#L244). Unlike [clause 4](../research/proofs/anom-stability/Challenge.lean#L58), we do not prescribe either end. Average $\Psi$ against translates of a fixed smooth nonnegative unit-mass bump supported in $(0,1)$. Integration by parts puts both derivatives on the bump in the $\ddot H$ term and one in the last term. Bounded $H$ thus bounds every average. Monotonicity sandwiches each point between the preceding and following averages, so $\Psi$ has finite end limits and $\int_{\mathbb R}\dot H^2\,dt<\infty$.

Along any sequence escaping to one end with $H(t_j)\to h$, Cauchy–Schwarz gives uniform convergence $H(t_j+u)\to h$ for $0\le u\le1$. The same averaged formula gives $\Psi(\pm\infty)=P(h)$ since derivatives of the bump integrate to zero. Now $hP(h)\le0$. A positive future limit would force **all** future cluster values strictly negative, hence $H\le-\epsilon$ eventually, contradicting infinite future affine length. A negative past limit fails symmetrically. Monotonicity forces both limits zero and $\dot H=0$ everywhere; completeness excludes a nonzero constant. For $\alpha=0,\beta>0$, simply use $\Psi=P(H)$, $\dot\Psi=N$ and the same cluster argument; the zero set of $P$ is discrete. This does not remove integrability from A09b II in general.

### Evidence and decisions

The new partial-cubic multiplier and translated-average argument are recorded here at derivation, not inferred from a report byline. Independent expansion on integer jets $H,\dot H,\ddot H,\dddot H\in\{-2,-1,0,1,2\}$, $\alpha\in\{-3,-1,1,2\}$, $\beta=-3,\ldots,3$ checked both derivative identities (17,500 cases, $r=3/4,s=5/3$); the proof uses the algebra above, not sampled signs. Earlier R14 lower-bound attribution remains pending. **R14M2.1 / S08b:** independently attack both new arguments and the endpoint optimization before any revision; no agent verdict on the old digest covers them. <!-- retry -->

**Prior work.** [Jacobson–Kang–Myers §5 (24)–(27)](https://arxiv.org/pdf/gr-qc/9503020) use a horizon expansion with a log-density derivative; [Burwig–Easson (2.1)–(2.6), Theorem 1](https://arxiv.org/pdf/2605.18965v2) constrain the **total** affine integral. [Metric $f(R)$ bounce conditions §2.1 (10)–(12)](https://arxiv.org/html/1405.0139v2#S2.SS1) and [Cesar e Silva–Bertini–Shapiro §4.1 (31)–(35)](https://arxiv.org/pdf/2608.09720#page=9) test local bounce data, the latter with auxiliary fields. No equivalent mixed-coefficient bound located in this search. Neither extension has a formal root; retain in the flat-first synthesis queue, not a separate paper.

**R1 / S12b.** Checked intact locks and matching submitted and exported sources for [A08a amplitude](../research/proofs/anec-small-curvature/Challenge.lean#L291) ([Main](../research/proofs/anec-small-curvature/src/Main.lean#L1296), submission 122 → 79/91), [positive coupling](../research/proofs/anec-effective-coupling/Challenge.lean#L277) ([Main](../research/proofs/anec-effective-coupling/src/Main.lean), 70 → 57/58/60), A12a (55 → 33/36) and [A09b](../research/proofs/anec-frw-rigidity-kernels/Challenge.lean) ([Main](../research/proofs/anec-frw-rigidity-kernels/src/Main.lean), 187 → 150/152). All accepted, exit 0. All 1,153 proof and paper blobs matched the [public tree at ab4a6c8](https://github.com/benbromhead/alcubierre_metric/tree/ab4a6c83cb6998c84d9e56de86927ab9f126f63b/research/proofs); 114 hash maps, resolved pins and 211 accepted receipt bindings checked. Not independent replay or recovery of the [historical gaps](../research/proofs.md).

**Re-screen: hold all 13 drafts.** All 42 report digests retained, six on historical R10/R12/R20 bytes. Both current agent roles and calculations present per draft; no interrupted paper, missing role, revision or qualifying new certificate. Retain all adverse verdicts and individual R1–R22 and S01–05, S08, S10–12 dispositions, including minor items. The new evidence changes the R14/S08 comparison for the synthesis, not the manuscripts or their formal scope. S11a primary equations remain unchecked; S11b.1’s journal comparison, P06a reports, A03f submission trail, other pending credits and human QFT-on-curved-spacetime review remain open. No inference about warp metrics, P05 or formal resource bounds from 134. <!-- retry -->

