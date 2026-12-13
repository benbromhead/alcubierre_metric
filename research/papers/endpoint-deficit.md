# Euclidean endpoint selection and a strict two-screen deficit

**Abstract.** Let $T,\delta,R>0$. A relation of Euclidean triples admits a displacement of at least $T+\delta$ from the origin but at most $T+\delta/4$ from any start of norm at least $R$. Maximizing $L=\|y-rx\|$ on the compact truncation to starts of norm at most $R$, with $r=1+\delta/(2R)$, gives an interior pair supported against the **whole** relation, with projected displacement at least $T+\delta/2$. For feasible endpoint variations of unit speed at zero, the **scaled** difference satisfies $\|Y'(0)-rX'(0)\|\ge r-1$ even for identical velocities. Under the scalar flux and existence hypotheses below, every two screens there satisfy $L\int_a^b(k_U+k_W)\,dt\le-\delta^2/(2R^2)<0$. At the illustrative $\delta/R=1/2$, $r=5/4$, the sharp product bound is $-1/8$; there is no uniform negative bound without $L$. No smallness assumption, causal structure or energy condition enters this calculus lemma.

## 1. Statement

| Notation | Meaning |
|---|---|
| $V,S,p=(x,y),(u,v)$ | Euclidean triples, endpoint relation, selected and competing pairs |
| $T,\delta,R,K_R$ | Reference displacement, excess, start cutoff, truncation |
| $r,d_r,L_r,L,e$ | Scale, scaled displacement, its norm, selected norm, unit support direction |
| $U,W;s,X,Y;\xi,\eta;A,B$ | Screens; variation parameter and endpoint curves; velocities and accelerations at zero |
| $[a,b],t,F,k$ | Flux interval, parameter, scalar primitive and derivative |
| $n,h;m,d,P$ | Example axis and transverse unit vector; ball offset, radius and translation length |
| $q,C,\rho,z;c$ | Equality scale, size, start radius and remainder; scale coefficient |
| $g,\tau,\mathbf x,\lambda,K$ | External metric, time, spatial coordinate, affine parameter and tangent (§4 only) |

Write $V=\mathbb R^3$ with its Euclidean inner product. For $S\subset V\times V$, $p=(x,y)$ and $r\in\mathbb R$, put

$$
 K_R=\{(u,v)\in S:\|u\|\le R\},\qquad d_r(p)=y-rx,\qquad L_r(p)=\|d_r(p)\|.
$$

A unit vector $e$ **supports** $p$ if for every $(u,v)\in S$,

$$
 e\cdot u\le e\cdot x,\qquad e\cdot v\ge e\cdot y
 \quad\Longrightarrow\quad e\cdot u=e\cdot x,\qquad e\cdot v=e\cdot y.
 \tag{1}
$$

Thus simultaneous improvement, strict on at least one side, is excluded. Equality of projections is not equality of endpoints.

A **screen** at $(p,e,r)$ on $[a,b]$, $a<b$, consists of the following data:

* Differentiable $X,Y:\mathbb R\to V$ with $(X(0),Y(0))=p$ and $(X(s),Y(s))\in S$ for all $s$ in a neighborhood of zero. The velocities $X',Y'$ exist everywhere, have unit norm at zero, and are differentiable at zero with derivatives $A=X''(0)$ and $B=Y''(0)$.
* Functions $F,k:\mathbb R\to\mathbb R$ with $k$ continuous on $[a,b]$ and ordinary derivative $F'(t)=k(t)$ at every $t\in[a,b]$, including the endpoints, satisfying

  $$
  F(a)=r\,e\cdot A,\qquad F(b)=e\cdot B. \tag{2}
  $$

Here $s$ varies the endpoints; $t$ parametrizes the flux. For two screens $U,W$ on the same interval, **orthogonality** means $X'_U(0)\cdot X'_W(0)=Y'_U(0)\cdot Y'_W(0)=0$. No orthogonality to $e$ is stipulated.

**Theorem (`Arrival.advance`).** Let $T,\delta,R>0$. Assume:

1. $K_R$ is compact.
2. There is a $(0,y_0)\in S$ with $\|y_0\|\ge T+\delta$.
3. Every $(u,v)\in S$ with $\|u\|\ge R$ satisfies $\|v-u\|\le T+\delta/4$.
4. For **every** real $r>1$, every $p=(x,y)\in S$ with $\|x\|<R$ maximizing $L_r$ on $K_R$, and every unit $e$ with $d_r(p)=L_r(p)e$, there exist $a<b$ and two orthogonal screens at $(p,e,r)$ on $[a,b]$.

Set $r=1+\delta/(2R)$. There exist $p=(x,y)\in S$ and a unit $e$ such that $\|x\|<R$, $p$ maximizes $L_r$ on $K_R$, $d_r(p)=Le$ with $L=L_r(p)$, and

$$
 e\cdot(y-x)\ge T+\delta/2,\qquad e\text{ supports }p\text{ in }S.
$$

At this same $(p,e,r)$ an orthogonal pair exists on some interval. Moreover, **for every** $a<b$ and **every** two screens $U,W$ there on $[a,b]$,

$$
 \boxed{\displaystyle L\int_a^b (k_U(t)+k_W(t))\,dt
 \le -2(r-1)^2=-\frac{\delta^2}{2R^2}<0.} \tag{3}
$$

The pair in (3) need not be orthogonal or even distinct. Hypothesis 4 is stronger than existence at the selected scale alone; the proof calls it only at that scale. It ensures that the universal conclusion has an orthogonal instance.

## 2. Proof

**Selection.** The witness belongs to $K_R$, so continuity and compactness give a maximizer $p$ with $L\ge T+\delta>0$. Set $e=d_r(p)/L$. Since $(r-1)R=\delta/2$,

$$
 e\cdot(y-x)=L+(r-1)e\cdot x\ge L-(r-1)R\ge T+\delta/2. \tag{4}
$$

Any $(u,v)\in S$ attaining this lower bound on $e\cdot(v-u)$ must have $\|u\|<R$: otherwise Cauchy–Schwarz and hypothesis 3 bound that projection by $T+\delta/4$. This applies to $p$ and to every competitor satisfying the two inequalities in (1). For such a competitor, maximality now gives

$$
 0\le e\cdot(v-y)+r\,e\cdot(x-u)
 =e\cdot(v-ru)-L\le L_r(u,v)-L\le0.
$$

Both summands vanish because each is nonnegative and $r>0$. This proves global support without maximizing $L_r$ outside $K_R$. Hypothesis 4 supplies the asserted orthogonal pair.

**One screen.** By continuity of $X$ and strict interiority, feasible pairs stay in $K_R$ near zero. Thus $\Phi(s)=\|Y(s)-rX(s)\|^2$ has a local maximum there. We have $\Phi'(0)=0$ and $\Phi''(0)\le0$: a positive second derivative would give $\Phi'(s)>0$ for all sufficiently small positive $s$, contradicting maximality by the mean value theorem. No continuity of second derivatives is needed. Write $\xi=X'(0)$ and $\eta=Y'(0)$. The product rule gives, **before** using the unit speeds,

$$
 0\ge\tfrac12\Phi''(0)=\|\eta-r\xi\|^2+L\,e\cdot(B-rA).
$$

The quadratic term is just the block Hessian of half the squared distance on $(r\xi,\eta)$ [1]. By (2) and the fundamental theorem of calculus the projection is $F(b)-F(a)=\int_a^b k(t)\,dt$. For unit velocities, $\|\eta-r\xi\|^2=(r-1)^2+r\|\eta-\xi\|^2$, hence

$$
 L\int_a^b k(t)\,dt\le-\|\eta-r\xi\|^2\le-(r-1)^2. \tag{5}
$$

**Two screens.** Add (5) twice and use linearity of integration. The factor two counts estimates, not a tensor trace. The product is strictly negative even when $\xi=\eta$; the inequality against the negative bound is non-strict. ∎

## 3. Checking the all-scale hypothesis

Everything from here on is outside the formal theorem. In the examples take $T=\delta=1$, $R=2$ in fixed length units, fix a unit $n$, and use the two members of an orthonormal basis of the indicated transverse plane for $h$. Smooth curves below are defined on $\mathbb R$ and need be feasible only near zero. For any such curves use

$$
 F(t)=(1-t)r\,e\cdot A+t\,e\cdot B,\qquad k=F',\qquad [a,b]=[0,1].
$$

**Translated balls.** For $m\ge0$, $d,P>0$, $m+d<2$, put

$$
 \mathcal B(m,d,P)=\{(x,x+Pn):\|x+mn\|\le d\}.
$$

For every $r>1$ its maximum is $P+(r-1)(m+d)$, uniquely at $x=-(m+d)n$, $e=n$, by the triangle inequality and its equality case. Take $h\perp n$ and

$$
 X(s)=-mn-dn\cos(s/d)+dh\sin(s/d),\qquad Y=X+Pn.
$$

Then $\xi=\eta=h$, $A=B=n/d$, $k=(1-r)/d$. Thus any finite union of these branches with other pairs starting at norm at least $2$ supplies screens at **every** qualifying interior maximum, including branch ties.

In particular, let $S=\mathcal B(0,1,2)\cup\{(x,x):\|x\|\ge2\}$. The truncation comprises compact images of a closed ball and a sphere; $(0,2n)$ witnesses the advance and the tail displacement vanishes. The maxima are $2+(r-1)$ and $2(r-1)$. The pair $(-n,n)$ qualifies for $1<r\le3$, including the tie at $3$; above $3$ hypothesis 4 holds vacuously. At $r=5/4$, $L=9/4$ and (3) has left side $-9/8$ versus $-1/8$. At $r=1$ the same curves give zero flux difference. For every $r>1$ the objective is unbounded on the full diagonal tail. Conversely, the singleton $\{(0,2n)\}$ satisfies 1–3 but admits no unit-speed variation.

**Sharpness with no vacuous scales.** Fix $q>1$, $C\ge2$, and set

$$
 S=\{(x,qx+z):\|x\|\le1,\ \|z\|=C-\|x\|^4\}
 \ \cup\ \{(x,x):\|x\|\ge3\}.
$$

The first branch is the whole truncation, a continuous image of the closed unit ball times the unit sphere. All maximizers are interior, the origin admits displacement $C$ and the tail has zero displacement. For $r\ne q$ the exact envelope at $\rho=\|x\|$ is $C-\rho^4+|q-r|\rho$; its derivative gives $\rho=\min\{1,(|q-r|/4)^{1/3}\}>0$ at the maximum. Equality requires $x=\sigma\rho e$, $z=De$ with $\sigma=\operatorname{sgn}(q-r)$ and $D=C-\rho^4>0$. For $h\perp e$ take

$$
 X(s)=\sigma\rho e\cos(s/\rho)+\rho h\sin(s/\rho),\qquad
 Y(s)=qX(s)+D\big(e\cos((1-q)s/D)+h\sin((1-q)s/D)\big).
$$

Both radii stay fixed, even at $\rho=1$, and $\xi=\eta=h$. At $r=q$ every maximizer has $x=0,z=Ce$. Instead take

$$
 X(s)=sh,\qquad Y(s)=qX(s)+(C-s^4)(e\cos(\omega s)+h\sin(\omega s)),
 \qquad \omega=(1-q)/C .
$$

These are feasible for $|s|\le1$, with $\xi=\eta=h$ and $e\cdot(B-qA)=-C\omega^2$. This proves hypothesis 4 for all directions and scales. At $q=5/4$ we attain (3):

$$
 L=C,\qquad \int_0^1(k_U+k_W)\,dt=-1/(8C),\qquad
 L\int_0^1(k_U+k_W)\,dt=-1/8.
$$

Taking $C\to\infty$ rules out any strictly negative uniform upper bound for the integral alone at these fixed $T,\delta,R$. A lower bound on $L$ cannot replace it in the denominator of a negative upper bound.

**Scale threshold versus half-margin.** Return to arbitrary positive $T,\delta,R$ and set $r=1+c\delta/R$. For $0<c<3/4$, (4) gives projection at least $T+(1-c)\delta>T+\delta/4$, hence interiority and support as before. At $c=3/4$ every boundary pair satisfies

$$
 L_r(u,v)\le\|v-u\|+(r-1)R\le T+\delta.
$$

If a boundary pair maximizes, the origin witness therefore **ties** it and is interior. Choose that witness, or any interior maximizer if none is on the boundary. Then $e\cdot(y-x)\ge L-(r-1)\|x\|>T+\delta/4$, so the support argument still applies. In all these cases (5) twice gives $-2c^2\delta^2/R^2$ as product bound. At the endpoint only **existence** of an interior maximizer is guaranteed: in the quartic example take $q=11/8$, $C=2$ and add the boundary pair $(-2n,-3n/4)$. Its value $5/4+2(r-1)$ ties $2$ at $r=q$; adding it introduces no new interior maxima.

Two failures distinguish the thresholds. Again $T=\delta=1$, $R=2$; include that same boundary pair as the entire tail. Truncations below are compact, the tail saturates the cap, and $\mathcal B(0,d,2)$ supplies the witness. The circle construction covers all scales.

* For any $1/2<c\le3/4$ choose $\max\{5/4,2-c\}<P<3/2$, $0<m<2$ with $cm/2>2-P$, and $0<d<2-m$. Include $\mathcal B(0,d,2)$ and $\mathcal B(m,d,P)$. At the chosen scale the second maximum $P+c(m+d)/2$ exceeds the first $2+cd/2$, itself above the boundary value $5/4+c$. The unique maximizer has projection $P<3/2$: **not** the half-margin.
* For any $c>3/4$ include only $\mathcal B(0,d,2)$ besides the tail, with $0<d<2-3/(2c)$. Then $2+cd/2<5/4+c$; **only the boundary** maximizes. Hypothesis 4 does not rescue the selection.

## 4. What the scalar deficit does and does not measure

**Freedom of the flux.** Each $k$ is negative somewhere in $(a,b)$ by continuity and (5), not necessarily everywhere or at any specified point. Adding a smooth function vanishing at both ends to $F$ and its derivative to $k$ preserves the integral. For instance, at any chosen $t_0$ one can vary the coefficient of $(t-a)(b-t)(t-t_0)$ for interior $t_0$, or of $(t-a)(b-t)$ at an endpoint. With $s,t$ lengths, $F,k$ have inverse-length and inverse-length-squared units. In the unit-ball example on $[0,\ell]$, $F=r+(1-r)t/\ell$ makes $|k|$ arbitrarily small with all its derivatives zero as $\ell$ grows; endpoint-zero oscillations can instead give arbitrarily large derivatives. Dimensional agreement is not a curvature law.

**Flat control: restricted versus full competition.** In ordinary inertial coordinates the displacement $2n$ in one time unit is spacelike. Instead on all of $\mathbb R^4$ use light speed one, signature $-+++$, and a smooth $H$ equal to zero for $\tau\le0$ and one for $\tau\ge1$. Set

$$
 g=-d\tau^2+\|d\mathbf x-H'(\tau)n\,d\tau\|^2,\qquad
 \mathbf z=\mathbf x-H(\tau)n .
$$

This is a global change to inertial coordinates $(\tau,\mathbf z)$. For a direct tensor check, the inertial connection vanishes, so multiply the second coordinate derivatives of $(\tau,\mathbf z)$ by the inverse Jacobian: only $\Gamma^i_{\tau\tau}=-H''n^i$ can be nonzero. Antisymmetrized derivatives vanish and all contracted connection products vanish. Thus curvature and every derivative vanish identically. The full cut relation is

$$
 S_{\rm full}=\{(x,y):\|y-x-n\|\le1\}.
$$

Both displacements $2n,0$ of the **restricted** unit-ball example are null. The selected pair $(-n,n)$ lies on $\mathbf z=(\tau-1)n$, an achronal straight null line complete for affine parameter $\lambda=\tau$. Its affine time speeds are $1,1$, not $5/4,1$. The genuine boundary difference $n\cdot(B-A)=0$ contrasts with $n\cdot(B-rA)=-1/4$ per screen.

In $S_{\rm full}$, displacement $2n$ is available at every radius, violating the cap $5/4$. At $r=5/4$, the triangle bound $L_r\le2+2(r-1)=5/2$ on the truncation is attained at $(-2n,0)$, beating $9/4$. This improves the start projection but worsens the end projection. In fact $(-n,n)$ still has support because no displacement projects above $2$. Support does not imply maximization. This control tests restricted competition, not a claim requiring full competition **and** escape.

The cuts are not spacetime boundaries. The full control is geodesically complete by straight lines and admits no proper connected smooth isometric extension of the same dimension: a short geodesic in a convex normal neighborhood from an interior image point to a boundary point would, by completeness and uniqueness, remain in the image. This says nothing about completeness or inextendibility for an arbitrary realization.

**Conditional connection to a causal argument.** The following identifies extra inputs, not a realization of [the register's P07f.1](../../DISCOVERIES.md). Suppose $S$ is the **full** causal relation between time cuts $0,T$ with matched Minkowski ends, time increasing on future causal curves, and assume compactness, witness, escape and a uniform displacement bound $M$. Use the selection part of §2, which needs no screens. Suppose the selected pair has a smooth affine null connector matching straight infinite tails in direction $e$. With causal push-up (a causal chain containing a timelike leg admits a timelike connection), any timelike bypass between line points would extend to a timelike connection between points strictly before and after the cuts. Its flat legs travel strictly less than the elapsed times, so its cut crossings have $e\cdot u<e\cdot x$, $e\cdot v>e\cdot y$, contradicting (1). Infinite flat tails at constant nonzero affine speeds give completeness of **that line**. Neither conclusion follows from an arbitrary relation.

Normalize $K=d\gamma/d\lambda$ by $K^\tau_{\rm out}=1$. Suppose there is a smooth two-sided family of null curves between the fixed cuts on a common parameter interval with $e\cdot\xi\ne0$. Stationarity of $\Phi$ gives $e\cdot\eta=r\,e\cdot\xi$. First variation of the zero action $\frac12\int g(\dot\gamma,\dot\gamma)\,d\lambda$ about the affine connector leaves just the terminal minus initial pairing with $K$, hence $e\cdot\eta=K^\tau_{\rm in}e\cdot\xi$. Thus $K^\tau_{\rm in}=r$. **Transverse variations alone cannot determine this ratio.**

For a second, independent input, suppose smooth null variations realize two fields $J_i$ orthogonal to $K$, with classes $fE_i$ in $K^\perp/\langle K\rangle$, where $E_i$ are parallel orthonormal classes and $f$ is a common smooth real weight. Use $\mathcal R(X_1,X_2)=[\nabla_{X_1},\nabla_{X_2}]-\nabla_{[X_1,X_2]}$ and $\mathrm{Ric}(K,K)=\mathrm{tr}(Z\mapsto\mathcal R(Z,K)K)$. For either variation, differentiating the zero action twice, commuting variation and parameter derivatives, and integrating the acceleration derivative against parallel $K$ gives

$$
 0=e\cdot(B-rA)+\int_{\rm in}^{\rm out}
 \big[g(\nabla_K J_i,\nabla_K J_i)-g(\mathcal R(J_i,K)K,J_i)\big]\,d\lambda .
$$

Here the fixed-time endpoint accelerations are spatial in the matched flat coordinates. Components along $K$ drop out of both terms. The transverse sum of the curvature terms is $f^2\mathrm{Ric}(K,K)$ (the other two contractions in a null frame vanish by antisymmetry). Identifying both cut planes with $e^\perp$, let $O$ be the orthogonal transport matrix from initial to final screen. The endpoint velocities are the columns of $f_{\rm in}I$ and $f_{\rm out}O$ in the initial basis. Summing the **pre-unit** second derivative inequalities in §2 gives

$$
 L\int_{\rm in}^{\rm out}(2(f')^2-f^2\mathrm{Ric}(K,K))\,d\lambda
 \ge\|f_{\rm out}O-rf_{\rm in}I\|_{\rm HS}^2
 \ge2\big(|f_{\rm out}|-r|f_{\rm in}|\big)^2,
$$

by the reverse triangle inequality on each column. General weights do **not** have unit endpoint speeds. Only with these additional geometric inputs, $f=1$, zero curvature on the tails and $L\le M+\delta/2$ would one obtain $\int_{\mathbb R}\mathrm{Ric}(K,K)\,d\lambda\le-\delta^2/[2R^2(M+\delta/2)]$. No matching, longitudinal family or transported variations have been constructed here for an escaping spacetime. This calculation uses only the selected scale; invoking the formal root would separately require hypothesis 4 at every qualifying maximum. Scales below one are outside that root.

**Physical limits.** There is no field equation, state, field count, counterterm prescription, effective coupling or Planck scale in §§1–3. Neither NEC, WEC, DEC nor SEC is defined for the scalar data. In the external flat vacuum control the Einstein tensor and zero stress tensor satisfy all four with equality; absolute curvature and derivative bounds hold simultaneously, while ratios dividing by zero curvature are undefined. No quantum model tensor is specified; subtracting one from the Einstein tensor in matched units would define a residual, not realize matter. Even a Ricci integral would require a signed field equation with positive coupling to infer a total stress integral. There is no conclusion about semiclassical achronal ANEC, cosmology or a travel geometry.

## 5. Comparisons

The Hessian [1] is elementary; the point here is using one scale for both competitor exclusion and velocity mismatch. Olum [2] requires geodesically generated spacelike surfaces isolating one causal pair, and uses genericity and the negative Ricci term in the expansion equation. Projection ties in (1) need not isolate a pair.

Gao and Wald [3] assume null convergence and null genericity in both theorems. Their Theorem 1 adds null geodesic completeness: given a compact region, there is a larger compact set such that if **both** events lie outside it and the second is causally but not chronologically to the future of the first, every connecting causal curve avoids the original region. Theorem 2 instead assumes a smooth conformal completion with timelike boundary, strong causality and compact causal diamonds in the completion. For a boundary point and a point on the relative boundary of its interior-reachable set, connecting causal curves stay on the conformal boundary. This is not a second general null-completeness hypothesis or a comparison of two finite cuts.

Graham and Olum [4] order arrivals and departures at null infinity in a simply connected, asymptotically flat, globally hyperbolic setting with genericity and conjectural self-consistent achronal ANEC. Their wormhole example shows why a homotopy restriction can hide a timelike bypass; they distinguish segment from complete-line integrals. Fewster and Kontou [5] use signature $+---$, Einstein equation $G=-8\pi T_{\rm stress}$, an affine normal geodesic, a fixed final point and parallel transverse directions with weight going from one to zero. Piccione and Tausk [6] use the curvature convention of §4 and initial minus, final plus shape terms at two normal incidences; their index decomposition assumes terminal tangent coverage by initial-submanifold Jacobi fields. Neither supplies the moving-cut families assumed above. These comparisons imply no priority claim.

## 6. Formal scope and provenance

In the [project archive](../proofs/achronal-endpoint-deficit/), [Challenge](../proofs/achronal-endpoint-deficit/Challenge.lean) and [Main](../proofs/achronal-endpoint-deficit/src/Main.lean) agree on lines 1–46: triples, pairs, `displacement` and `starts` (7–12), global `supported` (16–18), `Screen` including local feasibility, global endpoint derivatives and two-sided flux derivatives (22–43), and `TwoScreens` (45–46). `Arrival.advance` at Challenge 51–65 matches Main 106–120. Main 48–101 proves `second_nonpos` and `screen_bound`; 121–174 selects, invokes existence and sums. The root stops at the weak product bound in (3); strict negativity is arithmetic. `tidal` and “integrated trace” mean scalar functions and addition only. No example, other scale, spacetime calculation or comparison is certified.

* Challenge SHA-256: `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617`
* Main SHA-256: `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61`

**Order and access.** On 12 December 2026 UTC, [agent report 2](endpoint-deficit.review2.md) records project creation 05:56:51 → submission **186** 06:00:47 (zero errors/sorries; `propext`, `Classical.choice`, `Quot.sound`) → [receipt **149**](../proofs/achronal-endpoint-deficit/receipts.json) 06:00:52–06:01:52, `plain`, `accepted`, exit 0, reported `nanoda` and `lean-default`. The `sorry` belongs to the frozen statement at line 66. Public order: [v1 `a7f5001c` and first report](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338) → [reports 2–3 on v1](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) → [joint statement/proof backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit) → [v2 `8dc0118a`](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) → this revision. The [first report](endpoint-deficit.review.md) supplied the equality family, report 2 the tie argument and [report 3](endpoint-deficit.review3.md) the translated flat control. None reviewed these revised bytes.

All nine project files matched the local archive at both the public backfill and [revision `2241023`](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/achronal-endpoint-deficit). `SHA256SUMS` and the receipt map cover seven inputs including the Mathlib-only `src/Statements.lean`. `comparator.json` targets only `Arrival.advance` in Challenge/Main with those three permitted axioms and nanoda enabled. The receipt reports a run-file config and matched build sidecar. Lean is `leanprover/lean4:v4.35.0`; the [manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) pins Mathlib and eight inherited packages. Its Mathlib `inputRev` tag `v4.35.0` differs from the Lake request (historical warning), but resolved `rev`, Lake pin and export-time HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`.

Public inputs are not an authenticated challenge-first history. The original run, exact historical imports, checker builds and pre-backfill revisions are not independently reproducible from this extract. See the [replay guide and limits](../proofs.md). No independent clean replay, paranoid run or human review is claimed. Keep this as an internal Euclidean helper; separate correctness and physical-relevance reviews of the same revision and human QFT-on-curved-spacetime specialist review are outstanding before submission.

## References

[1] M. G. Crandall, H. Ishii and P.-L. Lions, [*User’s guide to viscosity solutions of second order partial differential equations*](https://arxiv.org/pdf/math/9207212), §3, p. 17, block matrix before (3.9).

[2] K. D. Olum, [*Superluminal travel requires negative energies*](https://arxiv.org/pdf/gr-qc/9805003), pp. 4–6, Condition 1(i–ii), (3)–(8).

[3] S. Gao and R. M. Wald, [*Theorems on gravitational time delay and related issues*](https://arxiv.org/pdf/gr-qc/0007021), (2), (9), §2 Theorem 1 (p. 6), §3 (16)–(17) and Theorem 2 (pp. 12–13).

[4] N. Graham and K. D. Olum, [*Achronal averaged null energy condition*](https://arxiv.org/html/0705.3193v2), §I Condition 1, §IV.1 Theorem 1, proof and following example; §IV.4, last two paragraphs.

[5] C. J. Fewster and E.-A. Kontou, [*A new derivation of singularity theorems with weakened energy hypotheses*](https://arxiv.org/html/1907.13604v1#S2.SS2), end of §1 (conventions), §2.2 (18)–(22).

[6] P. Piccione and D. V. Tausk, [*A note on the Morse index theorem for geodesics between submanifolds in semi-Riemannian geometry*](https://arxiv.org/pdf/math/9905136), §2, pp. 3, 9–10, (1), (11), Theorem 2.7.