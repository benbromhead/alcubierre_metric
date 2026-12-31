# Endpoint deficit v8 — independent physics review 15

<!-- review: physics 23c1720c3737dcb2b5ee5ddd85dfd0b16c1d06b8be2c74ad19d89a0cb6835c1c -->

**HOLD.** Agent review, not peer review. Retain the Euclidean helper and conditional geometric example. The stronger §4.5 obstruction survives my checks; it does not supply matter. Correct [8], retain the analytical boundary and require independent clean replay and human QFT-on-curved-spacetime specialist review before submission.

**Evidence.** I hashed the [draft](endpoint-deficit.md) (marker above) and original v7 `83f004d50b2b9bb3c2051a54f8664bb8a81b30179484fb194311917abcb9c110`. I used [30 December](../../logs/20261230T180002Z.md#L252-L261) requests, lines 1–19 and 141–193, and [31 December](../../logs/20261231T090003Z.md#L1-L45) lines 1–45 and 154–162 (LF-inclusive SHA-256 `ef0b85836d57d21a43d9a7daed95a0347d545681b515c36eeca237ee12418ff4`, `2e6e23904bebbc494d06bf6b45d9a76259b69fbba7c84773ff8645bccc1d6f94`). Numbering and symbols follow v8.

## Physical scope and domain

The abstract separates the two numerical regimes. Scalar flux can change locally at fixed endpoints and has no tensor energy conditions. The flat translated chart has zero curvature at every order and a complete achronal ray, but its unrestricted relation fails escape. In (6) the pulse peaks at two, so coordinate stationarity is not generally timelike. Full causal competition matters: an outer timelike bypass permits slowing on both flat legs, strictly improving both projections. On the selected axis equality of projected speeds forces aligned control and strict radial drop removes any offset. Flat transverse disks then satisfy [2, Condition 1](https://arxiv.org/pdf/gr-qc/9805003#page=4); path genericity need not produce shear when the screen tidal matrix is scalar.

The open slab is extendible; the full chart has infinite straight tails. Separately, (8) bounds log time-speed variation on each excursion above unit absolute speed by $10\int w=10$, including spacelike geodesics. Bounded velocity gives continuation, hence no smooth connected same-dimensional extension by convex-neighborhood uniqueness. No low-regularity claim. Final-unit affine normalization gives $d\lambda=L_0d\tau/\alpha$ and $\int\alpha\beta=1/12$; radii strictly between two and three give (13), not a directional average.

At $10^{16}\ell_P$ the rank-four then rank-five jet factors 4672 and 3520 fit the simultaneous Eulerian Planck caps $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$. Not boost uniform; Planck-size rescaling fails smallness. Zero initial data exclude finite pointwise relative second-derivative control. Narrowing the wall does not inherit these caps. The negative slice cost grows with dilation, not ADM mass.

With zero scalar, spinor and vector counts, state contribution and finite counterterms, $\mathcal Q=0$. Otherwise add $8\pi\ell_P^2$ times modeled stress and negate transferred left-side terms. $G-\mathcal Q$ is a residual, not a state. Normalized constant coupling has minimum one by stipulation; no universal variable minimum. Positive weighting preserves this line's pointwise sign, not an arbitrary average. Separate conservation requires the Eulerian row to vanish wherever a time-only coupling varies, impossible on active slices. I agree with the four-condition rows: zero saturates; $\Lambda g$ saturates NEC, WEC/DEC require nonpositive and SEC nonnegative $\Lambda$; a negative null witness defeats all four for the pulse, prescribed total and capped residual. Unspecified model, unrestricted residual and unsourced stress remain unknown. [4, Condition 1 and IV.1 Theorem 1](https://arxiv.org/html/0705.3193v2) require self-consistency for the conjecture and global genericity for the theorem; exterior flat rays defeat the latter.

## Dispositions on §4.5, lines 420–549

**R18v7C1/P1/E1 — accept with distinct domains.** In [7, (2.1),(2.3),(3.19)–(3.22),(4.1)](https://arxiv.org/html/2105.03079v2#S3.E19) flow is minus shift and $K_{ij}=\Theta_{ij}$. To reproduce the sphere calculation set $a=\mathbf a_{\rm s}$, $U=(an^T-na^T)/2$. The quadratic contribution is
$\operatorname{tr}(\Theta)\mathbf v^T\Theta\mathbf v+\mathbf v^T(U\Theta-\Theta U)\mathbf v-\operatorname{tr}(\Theta^2)$.
The commutator contributes $A_{\rm s}^2(\omega_r^2-\omega_n^2)/2$. Adding $\omega_n\operatorname{tr}\mathsf S+(\omega_n-1)\mathbf v^T\mathsf S n-n^T\mathsf S n$ recovers the displayed Gram identity. The two projection bounds cancel the direction-only remainder and leave at least $(A_{\rm s}^2-7h_{\rm s}/2)\omega_r^2$. This proves only the stated sphere minimum. The axial oblique gain $h_{\rm s}^2/A_{\rm s}^2=4/25$ needs another cap; equatorial gain $h_{\rm s}$ does not. Negative central derivative favors smaller radii.

**R18v7E2 — accept.** Affinity in squared latitude and concavity in pulse height reduce fixed $N_+$ to corners; the central equator already beats the axial ceiling. Integrating the mollifier derivative as stated gives $8M_2^\psi=1+5M_4^\psi$; strict negative covariance under the square-weighted measure gives $5M_4^\psi<3M_2^\psi$. Reflecting the differentiated cubic at argument $-1$ gives positive slope magnitude and negative cutoff second derivative. Inserting $7/3,55/4$ gives the strict $461/9$ bound, hence the new residual row including equality. Neither optimality nor species counting follows.

**Independent calculation.** Original isolated Python evaluation, standard library; replay with `python3 -I -` and this stdin. Midpoint integration of the four-box inclusion-exclusion spline, not the moment shortcut, at peak time in cut units. Columns: panels, second moment, central scaled density and forward magnitude, two negated cutoff derivatives at 2.4, forward magnitude there, analytical and sampled budget scales. Decimals are diagnostics, not certified extrema.

```python
from math import exp, comb, fsum
for N in (300,1200):
    def avg(f):
        return fsum(exp(-1/(1-x*x))*f(x) for i in range(N) for x in [(2*i+1)/N-1])
    Z=avg(lambda x:1)
    def jet(q,d):
        return avg(lambda x:fsum((-1)**k*comb(4,k)*max(q+4-2*k-x,0)**(3-d) for k in range(5)))/Z/(96,32)[d]
    m=jet(0,0)
    p,h=10*jet(-1,0),100*jet(-1,1)
    F=4*p*p+2*(h+p/2.4)
    D=749568*4672*3520
    print(N,*(f'{v:.8g}' for v in (avg(lambda x:x*x)/Z,-100*m*m,400*m*m+8*m,p,h,F,461*1e32/(9*D),F*1e32/D)))
```

Observed:

```text
300 0.15811364 -10.004586 42.548747 2.3464228 14.142685 52.263522 4.1552952e+20 4.2397684e+20
1200 0.15811364 -10.004586 42.548747 2.3464228 14.142685 52.263522 4.1552952e+20 4.2397684e+20
```

**R18v7P4/E3 — accept locally.** At $0<\chi<1/2$ the fixed-position curve is timelike with infinite proper tails; Eulerian differentiation adds $w^2\chi\chi''$, bounded after dividing by $wm_{\rm ax}$. The log derivative forces both regimes. The imaginary pair excludes one perfect fluid; conjugate orthogonality follows from self-adjointness, against [14, §4.1.2](https://arxiv.org/html/2512.18008v1), consistent with [13, (21)–(24)](https://arxiv.org/html/1802.00865v2) after reversing contravariant flux. At pure flux [10, Appendix E (58), proof](https://arxiv.org/html/2602.18023v6#Thmcorollary2) uses Euclidean null square two. Equal-cost null dust passes all four; isotropic addition passes NEC/WEC/SEC but gives $-a_{\rm ax}/2$ on the opposed pair at axial component one-half. The general corrected square in .21a.1 follows by block multiplication. No dynamics.

**R18v7P2 — accept conditionally.** Unit volume and geodesic normal give the negative spatial work term. DEC bounds it by an integrable multiple of slice energy; zero past forces zero. Compare [16, p.4 Theorem 1, (6)](https://arxiv.org/pdf/1406.5915#page=4): relatively compact flow region there, compact conserved tensor here. Neither follows from one contraction.

**R18v7P3 — hold outside v8.** The shallow integral gives $u\mu/9600$; deeper, $9/14$ divided by three less $1/12$ gives $11/84$. Full outer variational hypotheses and numerical excess unchecked. [9, (13),(15)–(16)](https://arxiv.org/html/gr-qc/0406083v2) matches instantaneous spatial jets after absorbing $8\pi$, not the line; [15, A.3 (28)–(29)](https://arxiv.org/html/2102.06824#A1.SS3) permits an infinite tail.

**31 December .19f–i — keep separate.** Constant coefficients preserve zero spatial mean at linear order; a nonzero quadratic Fourier symbol cannot be canceled identically by degree four. Backward interpolation gives squared error order $8/7$ even for canceled high derivatives. Only the specified launch guarantees every early slice. Spatial weights break that argument. Frozen tangential slots are essential; full uniform collar patching unchecked. Even a successful majorant repairs one direction only.

## Provenance hold

**R18v8E1 — correct [8].** The later mapping says JointEnergy **236/1094**, TimeTransfer **235/1099**, not vice versa. CheckRoutes 237 completion does not authenticate post 1127. Underlying private bodies unchecked.

All nine [public v7 archive](https://github.com/benbromhead/alcubierre_metric/tree/96f3658e37e1c76d792355f455d165795b8af754/research/proofs/achronal-endpoint-deficit) raw files matched local bytes. Challenge 7–46,51–65 and Main 7–46,106–120 match scalar definitions and quantifiers, not geometry. Lean 4.35.0, Mathlib `56a00585`, eight inherited revision pins, comparator targeting only `Arrival.advance` with choice, quotient soundness and propext, plain accepted receipt 149 agree. Public manuscript snapshots in §6 order match v1–v7 digest prefixes; v1 persists through the joint backfill. Independent timestamp authentication, historical imports, checker builds, remaining primary comparisons and replay unchecked. Original run internal-only, not independently replayable from this export. No priority or release approval.
