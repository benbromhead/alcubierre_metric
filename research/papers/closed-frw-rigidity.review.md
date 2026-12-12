# Independent review: A07d — closed FRW rigidity

**Verdict: favorable for the stated scalar theorem and its conditional FRW reading.** I found no counterexample under the printed hypotheses. The shorter-interval qualification is essential and correct. The draft does not establish a new general de Sitter uniqueness theorem or a quantum ANEC theorem. I recommend making the classical overlap more explicit and distinguishing the external audit references from the reproducible comparator record.

## Revision and evidence

| Item | SHA-256 |
| --- | --- |
| Reviewed `closed-frw-rigidity.md` (8,555 bytes) | `4e1524e1be2763b73382406f0decedd0758e1c27c6bfd7ce13f094160efabeb7` |
| Frozen `Challenge.lean` | `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495` |
| Submitted `src/Main.lean` | `42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` |

I hashed the draft bytes, the 75-line challenge reconstructed without display numbers and with its final LF, and the submitted root code using `Bun.CryptoHasher`. In `anec-m2-gh-6`, challenge integrity is intact; both comparator records carry exactly the challenge and solution hashes above. The definitions and theorem signature agree between challenge and submission. The sole root, `ClosedRigid.closed_rigid`, is `verified`; attempt **184** is `proved` (zero errors, zero sorries), with reported root axioms `propext`, `Classical.choice`, `Quot.sound`.

| Comparator receipt | Mode | Status | Exit |
| --- | --- | --- | ---: |
| 146 | plain | accepted | 0 |
| 148 | paranoid | accepted | 0 |

This is a read-only inspection of recorded results, not a new checker run. The project description references AuditH **1111**; the inspected evidence does not independently authenticate the audit reports or substantiate **1180**. Do not treat those numbers as additional comparator receipts.

## Proof and boundary attacks

- **Quantifiers.** Challenge lines 49–72 require four real functions, only interior jet relations through differentiability of the third jet, a nonempty interval in the specified strip, the two signs, strict pointwise bound and two one-sided limits of $B$. They do not require $v>0$, endpoint values of any jets, or $v\to0$ in the main implication. The two interior-end implications each need their own additional limit. The cosine-jet identities and the automatic bound for $C\le0$ are separate universal conjuncts, not consequences conditional on existence of a physical solution.
- **Calibration.** Differentiating the cubic-in-$u$ part of $Q$ gives $-v(u^2+v^2)z$, exactly the $z$ term of $XY$. The remaining difference is $Q'-XY=-W^2\Xi/3$. Thus $B'-N=2W^2-2CW^2\Xi/3-4\alpha Y^2$ with the indicated signs. Interior differentiability suffices: monotonicity follows on every compact subinterval, without integrating a possibly discontinuous fourth derivative. The left limit bounds $B$ below, the right one above. Hence $B'=0$ and the strict coefficient gives $W=0$. Then $W'=z+v+TW$ gives $Y=0$ even at $\alpha=0$ or zeros of $v$. Division is by positive cosine, never by $v$.
- **Nonvacuity.** For $v=h\cos\eta$, $r$ vanishes identically, $N=B=0$ on the strip and $\Xi=6h^2$. For $\alpha\le0$, any positive $h$ works when $C\le0$; for $C>0$ take $0<h<1/\sqrt{2C}$. The algebraic identities still hold at the threshold, but that profile fails the strict hypothesis. Zero and negative amplitudes are allowed by the scalar theorem.
- **Short intervals.** On $(-\pi/4,\pi/4)$ the same positive profile has both $B$ limits zero and both $v$ limits $h/\sqrt2$. Even a zero $v$ limit at just the *pole* is insufficient: restrict to $(-\pi/2,0)$, where the other limit is $h$. These refute an unconditional reading of the challenge comment about length below $\pi$, not the formal proposition or draft. At an interior end, continuity of cosine and uniqueness of limits give $h\cos(\mathrm{end})=0$, hence $h=0$. Requiring divergence of $a$ at both ends excludes every shorter positive profile.
- **Removing hypotheses.** With $v=1$, $\alpha=\beta=0$ on $(0,\pi/4)$, $N=2$ and $B=2T$: one zero boundary limit is not enough. With $v=1$, $\alpha=0$, $\beta=3/8$ on $(-\pi/4,\pi/4)$, $N=1/2$ and $B=T(1-T^2)/2$ has both limits zero, yet $W=T$. Here $C\Xi\ge9/2$. This defeats dropping the bound altogether, not replacing $<$ by $\le$.

**Sharpness caution (informal).** The draft correctly says equality defeats the direct inference from $B'=0$, not that strictness is optimal. In fact the weak bound also appears sufficient by an extra argument. If $W\ne0$ on an open interval, monotonicity still forces $B=0$ and $C\Xi=3$ there. Also $\alpha r=0$: either $\alpha=0$ or $Y$ vanishes throughout that interval. Shrink to where $vT\ne0$ (otherwise $W$ could not stay nonzero). Factoring $B$ now gives $C(u^2-uvT+v^2T^2+3v^2)=3$. Subtraction yields $u/v=2T+3/T$, hence $v=K\sin^3\eta/\cos^2\eta$ with $K\ne0$. But then $\Xi=3K^2T^4(T^2+3)$ is not constant there. This observation is outside the verified statement.

## Physical scope

The change of variables gives $H=-u$, $\dot H=-vz$ and $r=v(\dot Y+4HY)$. If $a\to\infty$ and $H,Y,\dot Y$ stay bounded, extending $v$ to zero at that end gives $|v|\le d\sup|H|$ by the mean value theorem. Thus $vT=O(1)$ even at a pole, $r=O(v)$, and $Q=-v[u^3/3+v^2u+(vT)^3/3+v^2(vT)]$ tends to zero. No smooth extension of the jets or evaluation of tangent at a pole is needed.

The stipulated classical residual is not geometric null convergence in disguise. For example, locally take $\alpha=-1$, $\beta=2$ and $v=1-\eta^2+\eta^4$. At zero, $C=0$, $Y=1$, $r'=-16$ and $N=26>0$, whereas $R_{kk}=-2(k^t)^2<0$. This tests the local premise only, not both boundary limits. The model identification of $N$ is an input, not a derivation of any renormalized tensor or state.

For positive $v$ the time transformation and Ricci contraction in the draft are correct. A restriction of the cosine solution need not be complete: null affine length is proportional to $\int a^2\,d\eta$, finite at an interior cut. Pointwise zero Ricci contraction gives a zero integral on its domain; ANEC saturation along a complete null geodesic should not be inferred from an incomplete segment. Neither the endpoint criterion nor these geometric steps are part of the Lean conclusion.

## Priority and nearest comparisons

1. [Gao and Wald, Corollary 1](https://arxiv.org/html/gr-qc/0007021v2#S2) use null completeness, geometric null convergence and null genericity in globally hyperbolic spacetimes with compact Cauchy surface. [Leblond, Marolf and Myers, §5.2](https://arxiv.org/html/hep-th/0202094v3#S5.SS2) explicitly discuss the spherical conformal-height threshold. De Sitter fails genericity. The classical height comparison is not new.
2. [Galloway, Theorems 1.1 and 2.1](https://arxiv.org/html/gr-qc/0208092v1) distinguishes asymptotically simple vacuum uniqueness from [null splitting](https://arxiv.org/abs/math/9909158). [Galloway and Solis, Theorems 1.2 and 4.1](https://arxiv.org/html/gr-qc/0703131v1) obtain an open subset containing a Cauchy surface under their vacuum or restricted matter hypotheses; global identification needs more. The draft has no explicit null-line hypothesis, but for the round sphere a conformal strip of length at most $\pi$ already makes the inextendible great-circle null paths achronal: every interior segment has length below the cut distance $\pi$. The distinction is not an absence of causal restrictions.
3. [Folkestad and Hernández-Cuenca, Theorems 1–2](https://arxiv.org/html/2106.09037v1#S2) give a close classical comparison: on the full strip the metric is a Weyl rescaling of unit de Sitter by $\Omega=\cos\eta/v$. For bounded $\log\Omega$ and geometric null convergence their Theorem 1 already forces constant $\Omega$. A07d instead controls a specified derivative-dependent residual and does not require such a two-sided bound on the ratio.
4. [Burwig and Easson](https://arxiv.org/abs/2605.18965) allow complete closed examples under affine ANEC, not uniqueness under this calibration. [Carlson et al.](https://arxiv.org/abs/1607.01699) study particular semiclassical backreaction equations; [Urban and Olum](https://arxiv.org/abs/0910.5925) exhibit state-dependent violations distinct from anomaly terms. None licenses applying the scalar result to arbitrary quantum sources.

The defensible contribution is the explicit quartic correction and signed two-end identity for this residual, with its formal scalar proof. I did not identify that exact identity in the sources above; this is not a priority certificate.