# Referee report: Negative achronal null averages with positive effective coupling

**Verdict: REVISE (minor).** I found no fatal flaw in either theorem or in the closed coefficient interval. The result worth publishing is the simultaneous construction: conserved classical WEC matter (NEC for the mirror), both positive coefficients, and a complete achronal ray with a strictly negative, absolutely convergent **total** null integral. The main revisions concern priority and how the two signs of the anomaly coefficient differ physically. No change to the quantified conclusions is needed.

Reviewed [manuscript](positive-coupling.md), SHA-256 `8d116a903f9ad8b7cf3bd6a9e30ac1364c007c1dc7a7cd40d4751f53ff4ec1f6`. Locations below refer to this version.

## Findings and requested changes

1. **Minor, physical scope — §1, §2 after (1), §7 first paragraph.** The disclaimer about states and semiclassical validity is correct, but the mirror is not just a different choice of the usual free-field content. In four conformally flat dimensions, tracing (1) gives
   $$
   {T^Q}^a{}_a=\alpha\Box R-\tfrac{\beta}{2}E_4,\qquad E_4=\tfrac23R^2-2R_{ab}R^{ab}.
   $$
   In [Grisa & Pujolàs, (3.2)–(3.9)](https://arxiv.org/pdf/0712.2786#page=9), this means $\alpha=d$, $\beta=2a$ up to a common positive gravitational normalization. Their nonempty free-field lists have $a>0$; a finite $R^2$ counterterm shifts $d$, not $a$. For example, in their displayed prescription 12 real scalars and one vector give $d\propto12-18$ and $2a\propto12+62$ with the same factor, hence $\beta/|\alpha|=37/3$ inside Theorem 1. This is a **trace** match only; it neither fixes the traceless state term nor validates a semiclassical solution. Theorem 2 instead requires $\beta<0$. Add this sign distinction, not a claim of a quantum realization. For comparison, [Gao, Anderson & Link, (2.13), (4.1)–(4.3)](https://arxiv.org/pdf/2308.11040#page=14) use the opposite definition of $H^{(3)}$ and a plus sign before it; a plus there does not realize the mirror. See also [Cesar e Silva & Shapiro, §2 after (14)](https://arxiv.org/pdf/2012.10554#page=6) on the finite $R^2$ freedom.

2. **Minor, priority — §1 contribution paragraph and §6 opening, (14)–(15).** Cite [Skenderis & Townsend, (2)–(4)](https://arxiv.org/pdf/hep-th/0602260#page=2): the closed FLRW/AdS-sliced domain-wall correspondence with slice-curvature and potential sign reversal is established in Einstein–scalar theory. [Grisa & Pujolàs, (2.2), §3.1 n. 6](https://arxiv.org/pdf/0712.2786#page=5) also write the three-slice ansatz but exclude the AdS₃ case from their horizon argument. [Nakayama, §3, (15)–(18)](https://arxiv.org/pdf/1211.4628#page=4) studies an anomaly-modified warp equation with classical NEC, **flat** slices and the $\Box R$ term removed. Distinguish the present simultaneous reversal of the two curvature coefficients, null-line calculation and interval certificate from these antecedents. I did not find the combined result in the primary sources examined; this is not an exhaustive priority guarantee.

3. **Low, exposition — §2 immediately after (3).** The pointwise witnesses in (2) are not assumed smooth. The value of $\mu$ is unique (two rank-one terms cannot differ by a nonzero multiple of a rank-four metric), but (2) does not supply a differentiable choice as input. Qualify the product rule with “where $F$ is differentiable, as in both examples” and write $f''/F=(f'/F)'+f'F'/F^2$. This avoids an unneeded regularity question. Neither proof differentiates a general existential witness. For the earlier single-coefficient integration-by-parts idea compare [Barceló & Visser, §2.3, (2.8)–(2.11)](https://arxiv.org/pdf/gr-qc/0003025#page=5), in a different scalar model.

## Independent checks

**§§3, 6.1, signs and conservation.** I used exact symbolic arithmetic in `math_python`, not just the null identity. With normal norm $e=-1,+1$ respectively, insert normal Ricci component $-3(X+Y)$ and tangential Ricci multiplier $-e(3X+Y)$ in (1). The scalar and Schouten coefficient are $-6eW$ and $-eX/2$. Use $\Box R=e(R''+3HR')$ and the tangential Hessian multiplier $eHR'$. With couplings $-e(\alpha_c,\beta_c)$ I get normal classical component $\rho_c$, tangential multiplier $-e p_c$, and the same $F$ and null coefficient $N_c$ in both cases. Substitution of $X'=2HY$, $H'=Y+X-H^2$ makes $\rho_c'+3HN_c$ identically zero, including at $H=0$. The endpoint range of $2B$ is $[12691/25000,1759/2500]$; convexity preserves it. Thus §7's non-small correction and §6.1's negative limiting tangential energy density $-3c^2(1-B)$ both check out. The static example fails WEC; this is not a no-go for other static sources.

**§4, Tables 1–2.** I recomputed all 876 comparisons over the rationals in `math_python` using an independent variable and basis conversion. To reproduce, put $z=1-x$, use primes for $d/dx$, and form

$$
\begin{aligned}
j&=q-2zq', & C&=q^4/K^2,\\
X_0&=xj^2+zC, & E&=q(j+2xj')-2xq'j-C,\\
W_0&=2X_0+zE, & U_1&=2(qW_0'-2q'W_0),\\
D_2&=q[(1-3x)U_1+2xzU_1']-6xzq'U_1.
\end{aligned}
$$

Substitute $Y_0=zE$, $hW_1=xzjU_1$, $W_2=zD_2$ in (8); cancel $z$ **before** evaluating $P_N$ at 1. For each Table 2 piece $[l,u]$, compute $a_j=[y^j]P(l+(u-l)y)$, then $b_k=\sum_{j\le k}a_j\binom{d-j}{k-j}$. Minima below are for the **unnormalized coefficients** (10), not function values.

| Tested polynomial | Degree used | Count | Exact least coefficient over all pieces |
|:--|--:|--:|--:|
| $P_N$ | 41 | 420 | $38241587882207445633900954882639/30091611558208895713280$ |
| $P_F-\epsilon$ | 21 | 198 | $1282357839932006303/77577846784000$ |
| $P_\rho$ | 42 | 258 | $456127914228267/10000$ |

All are strictly positive. In particular the vanishing of $N$ at infinity comes from the explicit $1-x$, not a missed sign. The interpolation check is $(1-\theta)u_0(r-r_0)=\theta u_1(r_1-r)$; the two scales at a shared ratio need not coincide. Affinity holds for the cleared numerators at fixed $x$, not at fixed cosmic time as $c$ varies. Every offset exceeds 2000 and $q\le1000$, giving (11). The sine moments independently give $L/\pi=174023/174080,194423/194560,52535/52544$ in order. All are below one. This establishes sufficiency, not sharpness.

**§§5, 6.2, global checks.** On the sphere the length comparison uses distances below the cut locus, including for competitors outside the hemisphere. On the static chart $y=\sec\eta$ and $d\tau=\sec^2\eta\,d\eta$ cancel the extra conformal factor. Both rays have $d\ell=a^2d\eta$ (or $b^2d\eta$), unbounded affine length at both ends and absolute integral bounded by $2L\sup|Y|$. Independently, $v$ has zero endpoint values and bounded derivative, so Dirichlet's inequality in (13) gives $\mathcal I\le2(1-\pi^2/L^2)\int v^2d\eta<0$. This is consistent with [Burwig & Easson, (2.6), Theorem 3(b)](https://arxiv.org/pdf/2605.18965v2#page=4); their identity does not certify the classical split. Neither the incomplete hemisphere chart nor the non-globally-hyperbolic sector invalidates the designated ray. [Urban & Olum, §§II–III](https://arxiv.org/pdf/0910.5925) study prescribed backgrounds; [Graham & Olum, Condition 1 and §§I, III](https://arxiv.org/pdf/0705.3193#page=2) require semiclassical self-consistency. The paper correctly avoids claiming a physical disproof.

## Formal evidence and limits

I inspected both frozen `Challenge.lean` files and the closing proof blocks via `proof_status`. Lines 48–64, 103–134, 158–191, 199–237 and 245–262 in each agree with §§1–2: componentwise Einstein equation, conserved symmetric smooth tensors, one chart-wide conformal pullback, causal WEC versus null NEC, unrestricted Schouten covector, nowhere-zero complete affine null curve, absolutely continuous timelike competitors and integrability of the **total** contraction. The integrability premise rules out relying on Lean's convention for a nonintegrable integral.

- **Theorem 1:** `anec-effective-coupling-wide`, `MasterConjecture.effective_coupling_wide`. Challenge 274–278; `src/Main.lean` 8612–8630. For $\alpha<0$, $10(-\alpha)\le\beta\le28(-\alpha)$ the negations are WEC/$\mathcal A_+$, WEC/$\mathcal A_F$, NEC/$\mathcal A_F$. **Plain 120; paranoid 121**, both accepted, exit 0.
  - Challenge SHA-256: `27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b`
  - Solution SHA-256: `8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b`
- **Theorem 2:** `anec-effective-coupling-static-wide`, `MasterConjecture.effective_coupling_static_wide`. Challenge 273–276; `src/Main.lean` 8636–8650. For $\alpha>0$, $10\alpha\le-\beta\le28\alpha$ the negations are NEC/$\mathcal A_+$ and NEC/$\mathcal A_F$ only. **Plain 123; paranoid 128**, both accepted, exit 0.
  - Challenge SHA-256: `94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71`
  - Solution SHA-256: `b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816`

The two roots split at 14 and 20 with inclusive inequalities. The conclusions are the chart negations; neither a full-extension theorem nor failure of the static WEC is a root conjunct. Both challenge-integrity checks were intact. Hashing the returned `.lemma.code` bytes without an extra newline (`jq -j '.lemma.code' | sha256sum`) reproduced both solution digests. Axioms and paranoid checker lists match §7. These are local receipt checks, not fresh comparator runs or public archival evidence. If the formal verification is advertised to readers, deposit the locked sources, solution files, version pins and receipts with the paper; the mathematical argument is independently checkable without them.
