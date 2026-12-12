# Independent review — P07f: Scaled endpoint selection and a strict two-screen deficit

**Verdict: accept as a verified Euclidean endpoint lemma.** I found no counterexample to the stated theorem or mismatch with the formal target. I would reject a claim of a new second-variation principle, a priority claim for the quantitative estimate, or a formal result about achronality or negative energy. The manuscript makes none of those claims. The distinctive step is using the same scale for global competitor exclusion and a strictly positive speed mismatch.

## Revision and evidence

I computed SHA-256 with `Bun.CryptoHasher` on the draft bytes, the frozen file from `proof_status` (removing display line numbers and restoring the final newline), and the submitted root code returned by `proof_status` for `achronal-endpoint-deficit`.

| Object | SHA-256 |
| --- | --- |
| `endpoint-deficit.md` | `a7f5001ccbe00516e3f89fee7c4e4e02e3c484f2048ca153ce0bc436e22ea3b4` |
| `Challenge.lean` | `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617` |
| Submitted `src/Main.lean` | `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61` |

Challenge integrity is intact. Both formal hashes match comparator **149**, mode `plain`, status `accepted`, exit `0`, kernels `nanoda` and `lean-default`. Attempt **186** is `proved`, zero errors and zero sorries; the verified root lists `propext`, `Classical.choice`, `Quot.sound`. The `sorry` warning names the frozen challenge, not the submitted proof. The Mathlib manifest revision warning limits reproducibility claims. This is a receipt audit, not a fresh replay or a paranoid check. Task numbers are not verification evidence.

`Arrival.advance` at `Challenge.lean:51–65` matches `src/Main.lean:106–120` and §1. In particular the existence premise ranges over **all** scales above one and all qualifying maximizers and directions, whereas the conclusion selects one scale. Orthogonality belongs to the existence clause, not to the universal bound. The root ends with a weak inequality; strict negativity follows arithmetically. Neither the example nor the comparisons are certified by that receipt.

## Proof and attempted failures

* A maximizer on the truncation need not maximize globally. But a dominating competitor has projected displacement at least $L-(r-1)R\ge T+\delta/2$, strictly above the tail cap even at $\|u\|=R$. This puts both the selected pair and every such competitor inside the truncation. There the positive weights $1,r$ force both projected gains to vanish. No uniqueness follows.
* Interiority and local feasibility suffice for the scalar maximum. A positive second derivative at zero would force positive first derivative just to the right, contradicting the mean value theorem. No neighborhood of continuous second derivatives is needed. `second_nonpos` and `screen_bound` (`src/Main.lean:48–101`) implement that argument and the FTC with the correct sign $F(b)-F(a)=e\cdot(B-rA)$.
* For unit velocities $v,w$, $\|w-rv\|^2=(r-1)^2+r\|w-v\|^2$. Thus even identical velocities cost $(r-1)^2$; summing twice contributes no independent trace argument. At $r=1$ the draft's identical velocities and zero flux difference defeat strictness. Without hypothesis 4 the singleton relation $\{(0,2n)\}$ with the draft's parameters meets 1–3 but has no unit-speed screen.

## Nonvacuity and a sharpness test

In §3 the competing maxima are $r+1$ and $2(r-1)$. At equality $r=3$ the interior pair still needs screens and gets them: $A=B=n$, $F(0)=r$, $F(1)=1$. Above three the implication is vacuous, not false. At $5/4$ the product is indeed $-9/8$ versus $-1/8$. The heading “screens at every scale” could more precisely say “checking the all-scale hypothesis.”

Here is an independent stronger test, **not part of the formal record**. Keep $T=\delta=1,R=2$, set $q=5/4$, and fix any $C\ge2$. Take

$$
S=\{(x,qx+z):\|x\|\le1,\ \|z\|=C-\|x\|^4\}\ \cup\ \{(x,x):\|x\|\ge3\}.
$$

The first set is the compact truncation, the origin has a witness, and the nonempty tail has zero displacement. Every scale has only interior maximizers. For $r\ne q$, maximizing at fixed $\rho=\|x\|$ gives $C-\rho^4+|q-r|\rho$. Its maximum has $\rho>0$ (the right derivative at zero is positive), and equality forces $x,z$ collinear with $e$. For either orthonormal direction $h$ in $e^\perp$, move $x,z$ on their respective fixed-radius circles with initial velocities $h,(1-q)h$. Then $X'=Y'=h$ at zero. Linear interpolation of the required flux endpoints on $[0,1]$ completes both screens.

At $r=q$ all maximizers have $x=0,z=Ce$. Put $X(s)=sh$, $Y=qX+Z$ with

$$
Z(s)=(C-s^4)(e\cos(\omega s)+h\sin(\omega s)),\qquad \omega=(1-q)/C.
$$

These smooth variations are feasible near zero, again with equal unit velocities. Now $e\cdot Z''(0)=-(q-1)^2/C$, so the orthogonal pair attains **equality** in (3). This rules out a stronger coefficient even with active screen requirements at every scale. Letting $C$ grow also rules out a uniform strictly negative bound on the unmultiplied integral from $T,\delta,R$ alone.

## Priority and causal scope

The quadratic form is the familiar squared-distance Hessian evaluated on $(rv,w)$; compare [Crandall–Ishii–Lions, §3, display preceding (3.9)](https://arxiv.org/pdf/math/9207212). No viscosity machinery is needed. Even the scale is not canonical: $r=1+c\delta/R$ for $0<c<3/4$ retains projection $T+(1-c)\delta$ or better and gives numerator $2c^2\delta^2/R^2$. The paper chooses $c=1/2$ for its stated margin. Sharpness at that fixed scale is not evidence of historical priority.

[Fewster–Kontou, §2.2, (19)–(22)](https://arxiv.org/html/1907.13604v1#S2.SS2) already use a derivative-square term, endpoint terms and a transverse sum, but for an actual null geodesic with parallel fields and curvature. [Olum, Condition 1 and (3)–(8)](https://arxiv.org/pdf/gr-qc/9805003) requires causal isolation on surfaces and uses genericity. [Graham–Olum, §§IV.1 and IV.4](https://arxiv.org/html/0705.3193v2#S4.SS1) discuss both the competitor-class obstruction and segment energy integrals. None of these comparisons establishes priority for the exact endpoint formulation.

Here even the draft's selected endpoints, if placed one time unit apart in standard Minkowski coordinates, are spatially two units apart and not causally joined. No hypothesis enforces a causal interpretation of $S$. Adding $M t(1-t)$ to a flux on $[0,1]$ changes its derivative by $M(1-2t)$ without changing the integral. Negativity somewhere follows, not negativity everywhere or at a prescribed point. Neither the identifier `tidal` nor the comment “integrated trace” supplies a common tensor, parallel frame, affine normalization or curvature law. The manuscript correctly keeps these distinctions explicit.
