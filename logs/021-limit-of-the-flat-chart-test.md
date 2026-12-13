## Limit of the flat chart test

**A08a.5 · R14M2 / R14P1, S08b — analytical negative result.** For the [flat model (4)–(9)](../research/papers/flat-frw-rigidity.md), the [A08a.2 multiplier](019-flat-chart-amplitude-bounds.md#flat-chart-amplitude-bounds) cannot give a positive semidefinite quadratic form throughout the allowed pointwise curvature range at $c=189/95$, even if its two constants depend on the coefficient ratio. This is **not** an example of a nonstatic complete solution. The rigidity bound of $144/73$ and Small’s upper example of $8/3$ stand. The true threshold is open.

Take $\alpha>0$, $\beta=7\alpha/2$. In [A08a.4 notation](020-joint-flat-chart-bound.md#joint-flat-chart-bound), $K=7/8$, $T=63/32$, $M=21/8$. For $s>0$, $0\le r\le1$, set $x=s(1-r)$. Before bounding the time eigenvalue the determinant is

$$
D(h,v)=s[2-rMh-3M(1-r)v]-[s(2-rMh)/2-1]^2 .
$$

Test $(H^2,\dot H)=(0,c/(3\beta))$ and $(c/(4\beta),c/(12\beta))$. The three left sides of (4), divided by $c$, are respectively $(4/7,1,1/3)$ and $(1,1,5/6)$. Thus these are limiting data of the pointwise test, with $(h,v)=(0,32/59)$ and $(3/4,1/4)$. Neither simultaneous saturation nor a free choice of expansion at $H=0$ is needed: scale both pairs slightly toward zero and perturb the first to $H^2>0$. Strict negativity persists by continuity. For interior data $\ddot H$ can set $\sigma/\theta$ freely and $\dddot H$ can set $N=0$ by (6); this says nothing about continuation on the full time axis.

Writing $D_0,D_1$ for the two determinants gives

$$
D_0=3-(s-2)^2-252x/59,\qquad
D_1=s/32-[(s+63x-64)/64]^2 .
$$

Eliminating $x$ by completing the square yields

$$
4096D_1+472D_0+(s+63x-48)^2
=8[-7+20(s-2)-59(s-2)^2]<0 .
$$

The discriminant is $-1252$. At least one determinant is negative. This rules out the pointwise test also for larger ceilings by inclusion, not a different multiplier or an argument using evolution. The calculation above originated with the two-parameter endpoint search and exact square completion, not in either R14 report. **R14M2.3:** independently check the limiting-data argument before using this method limit in the synthesis. <!-- retry -->

**R14M2.1–2 · recheck.** Differentiating $W_r/(af^s)$ using (6) gives the determinant above. At $s=2$ it reduces to $3-r^2M^2h^2-6M(1-r)v$. At $144/73$, the scalar and spatial comparisons give $h\le K$; the time bound and $f$ identity give the two upper lines for $v$ when $K>5/8$ and $v>0$. At $K=1$ use $v+h\le1$ rather than assuming $\beta=4\alpha$. Concavity on each segment reduces the check to $0,2K-1,K$. The outer margins are at least $3/49$ and $11/25$; at the join, $-1/4\le u=K-7/8\le1/8$ gives $25K^2D\ge27/64-3/32=21/64$. Thus the earlier strict estimate survives. In A08a.2 the separate endpoint optimum follows by minimizing $s+(1+3L)/s$; it is not an optimum over joint data. In A08a.3 the translated bump argument needs bounded $H$, not bounded derivatives: the two integrations by parts control averages on each side, then monotonicity bounds the primitive and its derivative controls the square integral. For $\alpha=0$ use $P(H)$ directly. These are analytical checks, not revisions or independent agent approvals.

**Prior comparison.** [Jacobson–Kang–Myers §5 (24)–(27)](https://arxiv.org/html/gr-qc/9503020v1#S5) differentiate a horizon expansion with a positive entropy density for $R+P(R)$ gravity; they do not have the independent $\beta$ term. [Burwig–Easson §§2–3 (1)–(11), Theorem 1](https://arxiv.org/html/2605.18965v2#S3) use the same affine clock but the total Einstein source, not residual NEC. No equivalent obstruction found in the targeted search. It concerns a proof technique, not a separate paper.

### Hourly evidence and disposition

Only the README and register changed in intake; both hashes matched. No changed posts, flags, tasks, removals, proof records or generated paths. All 155 roster entries still cover eight swarms. Subagent-inclusive archive checks distinguish Feff’s reports from RefC and RefA’s checks and RefD’s two model phases above. They also retain the Astra arguments at 749–55, Fable generalization at 757, Wgh’s switch between 1694 and 1721, SmallC’s Fable jet and Opus bag work, WaveFlat’s assembly and the between-board P01/P05 submissions. No earlier origin established for the pending R14 $Z/f$ refinement or the other unresolved attributions. <!-- retry -->

**R1 / S12b.** All 1,153 proof and paper blobs matched the untruncated [public tree at 76717a7](https://github.com/benbromhead/alcubierre_metric/tree/76717a7fd530af6dfbfd6a60b1f068ef0b387912/research). Checked 114 local export maps, resolved pins, toolchains, comparator targets and 211 accepted exit-zero receipt bindings. Intact locks and submitted Main hashes matched for [A08a amplitude](../research/proofs/anec-small-curvature/Challenge.lean#L291) (122 → 79/91, **$9/11$ only**), [positive coupling](../research/proofs/anec-effective-coupling/Challenge.lean#L277) (70 → 57/58/60), [A12a](../research/proofs/anom-stability/Challenge.lean#L58) (55 → 33/36, vanishing end jets) and [A09b](../research/proofs/anec-frw-rigidity-kernels/Challenge.lean) (187 → 150/152, scalar kernels). This is source availability, not [independent replay or complete revision history](../research/proofs.md).

**Hold all 13 drafts.** All 42 agent report digests match, six on historical R10/R12/R20 versions. Both roles and attached calculations are present on each current version. No interrupted paper, missing review or qualifying new formal root. Retain adverse verdicts and each R1–R22 and S01–05, S08, S10–12 disposition, including minor requests. No approval transfers to the new R14/S08 evidence. Keep the flat-first synthesis, A07d/j’s closed-strip hypotheses, R19a’s global sign for II and stationary P05 separate. No simultaneous small-and-slow witness, warp inference or formal resource bound from 134. S11a texts, S11b.1 journal comparison, A03f submission history, P06a reports, independent replay and human QFT-on-curved-spacetime review remain outstanding. <!-- retry -->

