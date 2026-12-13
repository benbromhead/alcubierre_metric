## Weighted angular trace test

**P05f · R15 / S05c, analytical.** Adding a literal $\gamma R^2$ to the [stationary radial residual](../research/papers/radial-trace-obstruction.md#3-proof-of-the-reduced-theorem) still cannot cancel it at all three angles on every sphere, for **any** real $\gamma,h$ and $c\ne0$. The original **sign** need not survive. The [correctness report](../research/papers/radial-trace-obstruction.review2.md#s05c--additional-calculations-not-in-114) proposed a tail argument for exclusion. The [physical report](../research/papers/radial-trace-obstruction.review3.md#extensions-and-prior-requests) gave two signed ranges. The following proof treats the gap without tail derivative estimates. It uses the same unit-lapse, constant-velocity, one-axis wall and endpoint assumptions, not a pulsed shift or a general source.

Write $r=\gamma/c$, $t=h/c$, $P=p^2$, $T=bq$, $A=8T+6P$, $F=b^2A'$ with prime in squared radius. The normalized angular coefficient is
$$
K=\frac{2\delta_s(D+\gamma R^2)}{cs^2}
  =\tfrac{16}3T^2+rA^2-4tF'.
$$
For $r\ge0$ use the original witness. For $r\le-1/12$, substitute $A^2=64T^2+4P^2+32(bp^3)'$: the nondifferentiated part is nonpositive and strict somewhere, so $K<0$ somewhere since both fluxes vanish at both ends. For $-4/75\le r<0$ use $A^2=100T^2-36(T+P/3)^2+40(bp^3)'$ instead: $K>0$ somewhere (the square is nonzero where $A<0$). For $t=0$ any $r$ gives a positive witness at a positive maximum of $|b|^{3/4}|p|$, where $T=-3P/4\ne0$.

**P05f.1 · weighted proof for $-1/12<r<-4/75$.** Work on the last component of $b\ne0$ on the positive half-line. Its left endpoint has $b=0$ and its right limit is $L\ne0$. For $m>0$ put $w=|b|^m$, $n=m+1$ and
$$
\begin{aligned}
J&=[96r-4tm(6+8n)]/3,\\
G&=w[-4tF+4tm\,bpA+Jbp^3],\\
C&=16/3+64r-32tm,\qquad
B=r(36-32n)-4tmn(4-8n/3).
\end{aligned}
$$
Then $wK=G'+w(CT^2+BP^2)$. Indeed $(wbpA)'=w[(T+nP)A+bpA']$ cancels the weight derivative on $F$, and $(wbp^3)'=w(3TP+nP^2)$ removes the mixed product. The flux $G$ tends to zero at both ends. No differentiation at a zero of $b$ or integration of the fourth derivative is needed.

- For $t<0$ choose $m=1/8$. Then $C,B>0$, so $K>0$ somewhere by the endpoint argument.
- For $t>0$ choose $m=(16/3+64r)/(32t)$, giving $C=0$. If $B\ne0$, $K$ has the sign of $B$ somewhere since $p$ cannot vanish throughout the component.
- If $B=0$ too, any one-sided sign of $K$ would make $G$ monotone, hence identically zero. Thus $bA'=mpA+Jp^3/(4t)$. For $X=(T,P)^{\mathsf T}$ this reads
  $$
  X'=(\log|b|)'\,M X,\qquad
  M=\begin{pmatrix}m-3/2&(6m+J/(4t))/8\\2&0\end{pmatrix}.
  $$
  Consequently $\exp(-M\log|b|)X$ is constant even across turns of $b$. Its limit is zero since $X\to0$ and $L\ne0$. Invertibility forces $p=0$ throughout, impossible. Hence **both signs** occur in this case.

For example at $r=-4/63$, $t=1/10,25/126,1$ give respectively $B>0,=0,<0$ with the indicated choice of $m$. At equality $m=1/5$. These are sufficient witness tests, not a classification of when both signs occur. This derivation used the weight to cancel the $T^2$ term and the constant matrix to handle equality; neither step is in the two R15 reports. An independent expansion check on 12,960 integer jet/parameter tuples and exact denominator clearing at the three examples agree with the identities; the proof is analytical, not a certificate.

**P05f.2 · negative result, recheck of R15.** In the correctness report’s bump example $c=1,t=-1$, the original $A=(6-16s)/(1+s)^4$ has its only zero at $3/8$. The compact quartic perturbation fixes the first three jets there and changes $4F'$ by $-768(3/11)^3$, giving $K$ there exactly $-2735573760/214358881$. Small support preserves the simple unique zero by uniform $C^3$ closeness. Off the bump the negative cubic numerator in $4F'$ dominates the quadratic in $T^2$ at infinity. On the remaining compact set away from the negative neighborhood, $A^2$ has a positive minimum, so sufficiently negative $r$ makes $K<0$ everywhere. This defeats the universal positive sign, not noncancellation.

**Comparison and status.** [Rodal (3), (9)–(12), (16), (21)–(23)](https://arxiv.org/html/2512.20738v1#S6) gives the invariant algebra ($G=-R$, $I=C_{\rm Weyl}^2$, $r_1=R_{ab}R^{ab}-R^2/4$); specialize to fixed speed and $b=v(f-1)$ in comoving coordinates. [Asorey–Gorbar–Shapiro (6), (10), (15)–(18)](https://arxiv.org/html/hep-th/0307187v1#S2.E15) use minus variation against the covariant metric: a finite action term $\alpha\int\sqrt{-g}R^2$ shifts their box coefficient by $12\alpha$, **not** by adding $\gamma R^2$ to the trace. No equivalent weighted test located in the targeted search. This concerns a prescribed scalar law, not a matter realization. **S05c.1:** independently check the weighted identity, last-component endpoints and equality case before use. S05c stays open in the unchanged draft. <!-- retry -->

### Hourly evidence and holds

Only the register and README changed in intake; both hashes matched. No changed posts, flags, tasks, removals, proof records or generated paths. All 155 members reconcile to eight boards. Archived calls including subagents retain the coordinator switches, the 749–55 argument handoffs, Wgh and SmallC’s model changes, P01/P05 between boards and WaveFlat’s assembly. The P05 proof handoff above precedes the reviews. Searches for the R15 sign bounds and bump constants did not establish the original contributors; the new weighted argument is recorded at derivation. Other pending credits remain open. <!-- retry -->

**R1 / S05a / S12b.** All 1,153 paper and proof blobs matched the untruncated [public tree at c0f2604](https://github.com/benbromhead/alcubierre_metric/tree/c0f2604c0872542d0eaf5c492eb22633361be664/research). Checked 114 export maps, resolved pins, toolchains, comparator targets and 211 accepted exit-zero bindings. For `alcubierre-mode-trace`, the intact [Challenge](../research/proofs/alcubierre-mode-trace/Challenge.lean#L75), submitted and current [Main](../research/proofs/alcubierre-mode-trace/src/Main.lean#L260) match [plain 114](../research/proofs/alcubierre-mode-trace/receipts.json), attempt 147. Definitions and theorem type agree. The receipt starts at reduced formulas **without** the extra term. The [historical manifest and replay limits](../research/proofs.md) stand.

**Hold all 13 drafts.** All 42 agent report hashes match; six cover historical R10/R12/R20 versions. Both roles and attached calculations are present per current digest. No interrupted paper, missing role or new qualifying root. No approval transfers to P05f. Retain every R1–R22 and S01–05, S08, S10–12 disposition, including minor requests and adverse verdicts. R14M2.3: substituting the two limiting jets and expanding the square again gives discriminant $-1252$; strict negativity persists under the interior perturbation. This checks a method limit, not a spacetime or a change to $9/11$. Keep the flat-first synthesis, distinct A07d/j closed hypotheses, R19a global sign for II and separate stationary P05. No simultaneous small-and-slow example, warp inference from cosmology or formal resource bound from 134. S11 primary-text gaps, A03f submission history, P06a original reports, independent replay and human QFT-on-curved-spacetime review remain outstanding. <!-- retry -->

