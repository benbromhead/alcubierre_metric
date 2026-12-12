# Second referee report: Achronal null energy in a local conformal-anomaly model

**Verdict: PUBLISH.** The [first report](anomaly-classification.review.md) recommended minor revision. The requested attribution and scheme clarification are now present and correct. Both optional mathematical improvements work. The certificate remains local, now expressly described as provenance rather than public access. I find no remaining condition for acceptance of this mathematical result.

Reviewed: [anomaly-classification.md](anomaly-classification.md), v2, lines 1–554, SHA-256 `a0352f9f732453f27e300d1ab804a61826624831644edc5443c1288211faff1a` (not the first report's `52415e1b2aded46346daefc804057b06c6f411ff9751f939bf32ac58a56b050a`).

## Static comparison: three different normalizations

I checked [Nakayama, arXiv:1211.4628v1, PDF pp. 2–5](https://arxiv.org/pdf/1211.4628#page=3), particularly the fractions in (12). For a diagonal tensor, contraction with $\partial_r+e^{-f}\partial_t$ gives $D(S)=S^r{}_r-S^t{}_t$. Equation (7) prints **minus** this difference for $I$, namely $12P_f$. The residual adds $\alpha I/6$, hence contributes $-2\alpha P_f$, not its negative. Equation (16) explicitly uses non-anomalous matter and rearranges to $D(T)=-(2+4a f'^2)f''$. Thus $\beta=a$ reproduces that *equation* at $\alpha=0$.

An independent check of the apparent discrepancy in (15): put $x=f'^2$, $y=f''$. The radial and time Ricci eigenvalues are $u=-3(x+y)$ and $v=-3x-y$, with $R=u+3v$. Equation (12) gives

$$
D(\bar H)=(u-v)\left[-(u+v)+\tfrac23 R\right]=(-2y)(-2x)=4xy.
$$

The initial AdS tensor is isotropic and cannot change the difference. Thus (11) and the first equality of (15) give $2aD(\bar H)=8axy$, not the printed $4axy$. Reversing the Riemann convention changes neither quadratic product. In the manuscript's notation the transformed local $2a\bar H$ term corresponds to $\beta=2a$, while matching the **trace** $+aE_4$ in (10) would require $\beta=-2a$. Neither is the reduced-equation identification above. Section 1.2 correctly confines the comparison to what the displayed formulas support. No correction to the source paper is needed as a premise here. Also, the profiles cross $f'=0$, outside the positive-slope flow used for (17)–(18).

## Trace and scheme

The algebraic $R^2$ terms cancel in the trace of $H^{(1)}$, leaving $(2-8)\Box R$. Tracing $H^{(3)}$ gives $-R_{ab}R^{ab}+R^2/3=E_4/2$ for zero Weyl curvature. Thus (1) gives exactly $\alpha\Box R-\beta E_4/2$. [Urban–Olum (28)–(32)](https://arxiv.org/pdf/0910.5925#page=7) use $-2\beta_{\rm UO}\bar H-\gamma_{\rm UO}\bar I/6$, giving the stated $\beta=-2\beta_{\rm UO}$ and $\alpha=\gamma_{\rm UO}$.

For the finite counterterm the volume variation $4\sigma R^2$ cancels the algebraic scalar variation. Compact support permits two integrations by parts; the **action variation** has coefficient $-12\Box R$. The positive $12\Box R$ in [Asorey–Gorbar–Shapiro (12)–(15)](https://arxiv.org/pdf/hep-th/0307187#page=5) uses the negative Weyl derivative in their (13), not a contrary variation. There is no Euler shift. Fixing $G$ but changing the split changes the residual subjected to the NEC; §1.1 does not claim that a scheme change preserves this test.

## Attempts to break the revised argument

- **Dividing rays (§5).** For $|\beta|\le6|\alpha|$ off the origin, $A>0$ and the worst case is $B=-6A$. At $p=8/3$ the actual endpoints satisfy $L_0=26/3$, $L_1\ge2/3$. In the other branch $B>0$, $|A|<B/6$, so $M_0= -2+16(1+5A/B)>2/3$ and $M_1=-2+32(1-A/B)>74/3$. The equality rays are assigned to the first branch. The vanishing-$\alpha$ axis and $\beta=-9\alpha\ne0$ use the second. Each denominator is bounded away from zero locally on the branch in use near any nonzero pair, even if the geometry switches. This proves bounded choices there, not continuity across the switch or control at the origin.
- **Flat-only rigidity (§6).** The possible loophole is a solution resting at $H=\pm b$, where the NEC does not directly bound $H'$. A passage from below $b$ to $b$ would have to cross two strictly interior levels upwards, impossible by the mean value theorem on the intervening segment. The same argument excludes leaving $-b$ upwards. Thus reaching either threshold gives the stated one-sided exponential bound, even with plateaus. For any nontrivial affine null geodesic, $d(\int_0^t w)/d\lambda=w\dot t$ is constant and nonzero. Its primitive must be onto $\mathbb R$, excluding either finite tail. Once $H'\le0$, any nonzero value furnishes the same contradiction in the appropriate direction. This proves $H\equiv0$ without assuming achronality, a lower bound on $w$, or integrability. It does not exclude other geometries.
- **Underlying witnesses (§§2–5).** The mixed Ricci eigenvalue difference gives the all-null coefficient $-2Y$; the quadratic term adds $4\varepsilon XY$ before multiplication by $\beta$. The divergence condition $p'+3HN=0$ cancels using $X'=2HY$ and $F'=4HY+Y'$, including at $H=0$. Fibre-null directions saturate rather than violate the NEC. In the flat test the endpoint loss from $d$ is $A(3-p)(2p+3)$, strictly positive when the centre passes; (17) keeps the loss below $d/2$. The curved choice has $C=2K>K$, so the angular range stays inside both charts. In all cases $d\lambda=w\,dr$ gives completeness independently of the finite conformal interval. The four conformal images in §3 are null-separated, while an absolutely continuous future-timelike competitor would integrate to strict timelike separation. Finally $-2Y/w^2<0$ and the substitutions in (14), (18) give finite absolute integrals. None of this requires a globally hyperbolic extension or a QFT state.

## Receipt reconciliation (§7)

I used existing `proof_status` records only for `anec-m2-iff`, root `MasterConjecture.m2_iff`. I reconstructed the numbered source responses, filling a truncated interval (Main 4197–4200) from a shorter request, removing line labels and restoring the final newline. Both digests match **both** receipts:

- `Challenge.lean` (260 lines, integrity intact): `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`.
- `src/Main.lean` (6,129 lines): `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`.
- **#67** plain: accepted, exit 0, `nanoda`, `lean-default`. **#71** paranoid: accepted, exit 0, both plus `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. Recorded root axioms: `propext`, `Classical.choice`, `Quot.sound`. No new kernel run.

The first 242 lines coincide. Challenge 43–64, 103–134 and 154–221 match the tensor signs, full affine line, absolutely continuous competitors, integrability premise, field equation, domain conformal factor, two conserved stresses and all-null residual NEC. Challenge 253–254 and Main 6094–6095 agree on the first conjunct; Main 6099–6114 handles the exceptional cases separately. The other conjuncts concern a different WEC law. Negating the universal NEC-law assertion gives an integrable negative average, not by itself strict negativity at every point, the closed-form averages, the alternative cover, rigidity or any literature comparison. The manuscript supplies those arguments separately. An archived source package would still help outside readers replay the result; its absence is not a gap in this proof.
