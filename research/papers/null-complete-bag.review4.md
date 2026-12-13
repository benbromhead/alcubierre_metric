<!-- review: physics 92c06febe012f0f0b0d47de0494b1af9d32c9a033bfc421cc7941460ebaa72f7 -->
# R22 · Physical relevance review, cycle 2

**Independent agent · physical relevance · minor revision, hold submission.** [A07i.4 v2](null-complete-bag.md), SHA-256 `92c06febe012f0f0b0d47de0494b1af9d32c9a033bfc421cc7941460ebaa72f7` (recomputed). The geometric result survives this review. The negative average is the Einstein-side effective total; the shifted average is positive on crossings in the specified prescription. **The shifted tensor nevertheless violates WEC and DEC at the neck** (R22v2P1 below). Neither sign establishes a self-consistent matter model. This is not human review, independent Lean replay or clearance to submit.

## 1. Scope and dispositions on these bytes

I read the [v1 correctness](null-complete-bag.review.md) and [v1 physics](null-complete-bag.review2.md) reports (rehashed `3b28df6a82e77b3438f97e779c15b39f16b87b3591e409041c3dd07fe9addf4c`, `7cc2812d2f5dac3aa18b8c5b15d310224fc8a745ac675deb7f40d9002ffde00a`), not as v2 endorsements. [Public v1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/papers/null-complete-bag.md) rehashed `726fe599f13f7e589e7a2f16f1f331262d0459a50c2c5b15234b04187e10fa07`. [Register](../../DISCOVERIES.md) `6ca8f7c835ac592bfdf7321acd397bb37350c10968be34bbc9eac4c0f2a048af`: requests 113–169, 642–648, root 887/900, R22 957–980, availability 1042–1044, radiation caveat 1140, reconciliation 1566–1572, 1618–1632. Later export evidence changes access, not the physics or the reviewed version.

| Request | Physical disposition |
|---|---|
| R22M1 | Substantive corrections met, abstract and §§1–3: image, slice radius, units, separate log slope and margin, invariant derivatives. Minor notation below. |
| R22M2 | Met, §4: future orientation, zero lines and constant affine conversion checked. |
| R22M3 | Met by the limited route, §5.3: failure through 8, unknown here above 8. No adoption of the extra sufficiency calculation. |
| R22M4 | Partial, §6: public inputs now verified; original chronology, independent replay and human assessment open. |
| R22P1 | Met, abstract and §§4–5.1: both signs and the split are explicit. New pointwise result below. |
| R22P2 | Met, §§5.1–2: directions of the two counterterm changes and conditional scalar state checked. |
| R22P3 | Met, §5.4: joint test, Planck thresholds and divergent relative derivative checked. |
| R22P4 | Met for the residual, §5.3: zero exterior floor and finite canonical on-shell obstruction. Amend the new shifted row. |
| R22P5 | Met, §§1–4: not R20's extension; analytical extension arguments separated from the null root. |
| R22P6 | Literature and main notation met, §§1,3,6; minor key issue R22v2P2. |
| R22P7 | Partial: public checks and this role below; require separate same-digest mathematical calculation, original history, independent pinned clean replay and human QFT-on-curved-spacetime review. |

Notation follows v2, not the synthesis. Equation and reference numbers below are v2's; additional symbols are local to this report.

| Symbol | Meaning |
|---|---|
| $A,r,L$ | $-\alpha,\beta/A,\sqrt{A/8}$, respectively |
| $D,Q,Q_q,\mathcal S$ | Residual, prescribed total correction, field prescription, shifted tensor $D+Q_q$ in curvature units |
| $q$ | $a_q/A$ |
| $z,u,V$ | Dimensionless layer radius, potential, signed normal derivative of radius |
| $a,c,d$ | $zu',z^2u'',z^3u'''$, respectively, primes in $z$ |
| $\mathcal T,\mathcal J,\mathcal K$ | $z^2\mathcal R,z^3\mathcal R',z^4\mathcal R''$, with $\mathcal R=L^2R$ |
| $X_n,X_s,H_n,H_s$ | Normal and slice mixed Ricci entries times $L^2z^2$, then mixed scalar Hessian entries times $L^4z^4$ |
| $M,B$ | Per-branch positive measure mass and its $-AR/3$ moment in §5.1 |
| $f,F,f_g$ | Effective box factor, residual algebraic null factor, finite-action derivative after shifting, respectively |

## 2. Tensor check and new objections

The normal and slice sectional curvatures in $L$ units are $-Z_{xx}/Z$ and $(1-V^2)/Z^2$, respectively, since the fiber has unit positive curvature. Thus $X_n=3a/2$, $X_s=a/2+2u$. Differentiating the trace gives

$$
\mathcal T=6u+3a,\quad \mathcal J=3c+3a-12u,\quad \mathcal K=3d-18a+36u,
\qquad H_n=(1-u)\mathcal K-a\mathcal J/2,\quad H_s=(1-u)\mathcal J.
$$

Here the slice Hessian uses $V\mathcal R_x/Z$; there is no time-sign flip in a **mixed** entry. Contract (1) with these entries, subtract the slice from the normal, and negate the slice for the density. The independent pressure route gives $z^4p=-3uz^2+8(1-u)\mathcal J+24(r-1)u^2+6a^2$ and $3\Phi_N=4z^4p-z(z^4p)'$, hence conservation through the turn without division by $V$. Pure cap substitution gives $D=-3\epsilon(1-8r\epsilon)g/L^2$ directly, including inside the cone. Section 3's subtraction of the pure quadratic profile is essential; see §5 below. The step argument gives some common positive threshold, **not** admissibility at $1/50000$. My selected jets below test the reduction, not the exhaustive Bernstein counts or a numerical choice of threshold.

**R22v2P1 — revise §5.3, last row (analytical, not a root claim).** Write $\mathcal S=G-(1+q)AH^{(1)}/6$. At the turn $u=1$, $a=-2403/800$, $c=(9/4)[(801/400)^2-1/4000]$, $H_s=0$. For a unit timelike slice vector $e_t$,

$$
L^2z_0^4\mathcal S(e_t,e_t)=z_0^2(\mathcal T/2-X_s)
+\frac43(1+q)\left[-2H_n+\mathcal T^2/2-2\mathcal T X_s\right].
$$

Both terms are negative by rational substitution: $\mathcal T/2-X_s=1+a<0$, $H_n>9$, $-3.02<\mathcal T<-3$, $0<X_s<1/2$, so the bracket is below $-18+3.02^2/2+3.02<0$. Thus even at $q=0$ there is negative density; increasing $q$ only worsens it. Change WEC and DEC from “undetermined” to **no**. The neck null sum is instead positive; I leave global shifted NEC open. This distinction is useful precisely because (9) is positive.

| Global test | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ | no | no | no | no |
| $Q$ | no | no | no | no |
| $D$ | yes | yes | no through $r=8$; unknown here above | no |
| $Q_q$ under (7) | no | no | no | no |
| $\mathcal S$ under (7) | unknown here | no | no | no |

* On a crossing $Q_{kk}\le G_{kk}<0$ near the neck, not a norm comparison. For $Q_q$ the scaled normal null contraction there is $q\,(8/3)[\mathcal T(X_n-X_s)-H_n]-32rY$; its first coefficient is $15.9314\ldots<17$, $Y>5/2$, $0\le q\le r$. NEC fails and implies failure of the other three global tests. For $\mathcal S$ the cap gives positive cosmological density and negative trace-reversed timelike contraction, excluding SEC independently.
* For $D$, slice pressures are $-E$; with WEC the remaining DEC and SEC inequalities are $N\le2E$ and $N\ge2E$. The outgoing cutoff's common leading term $8z^3S/(z_c-z)^6$ in both polynomials gives $N/E\to1$, excluding SEC. Zero exterior excludes any positive density floor. At $z=9/4$ the three rational jet intervals of §5.3 bound $c_0$ above by $-54.449625$ and $c_1$ above by $224.0568$; even $-54+225(16/67)<0$. The slope $-16S^2(1+j_1)>0$ gives DEC failure throughout $[1,8]$, not merely the smaller neck exclusion. No sharp threshold follows.
* For finite positive canonical fields, vanishing slice-null sums of squares force every tangential derivative to vanish (the nulls span the Lorentzian fiber). The exterior also fixes the normal derivatives to zero, and the on-shell equations force critical data. The normal system is regular at the join, so unique constant continuation contradicts the nonzero layer. This excludes that smooth minimally coupled class, not arbitrary matter, states or noncanonical systems. $D$ remains a residual.

**R22v2P2 — minor, §§1,5.4.** Keep the key, but use a different Bernstein coordinate from §5.1's $v$ and a different dummy null vector from the fixed Minkowski tangent $n$ when projecting the curved-space equation. Distinguish the finite-action derivative explicitly: after the split it is $f_g=1+(A+a_q)R/3$, not $F$ and, for $a_q\ne0$, not $f$. Its minimum is $1-(803/225)(1+q)$ for $q\ge0$, by the same scalar minimum. Thus the shift does not restore a positive gravitational divisor. This is algebra, not a ghost or stability determination.

## 3. Physical regime and sign audit

For $\hbar=c_{\rm light}=1$, $\ell_P^2=G_{\rm N}$, divide curvature-unit stress by $8\pi G_{\rm N}$. The traces are $-6\Box R$ and $E_4/2$ in conformal flatness. The scalar/Dirac/vector weights of (7) are $(1,6,12)$ and $(1,11,62)$ in units $\ell_P^2/(360\pi)$. Variation of $\alpha_0R^2/2$ adds $+8\pi\ell_P^2\alpha_0H^{(1)}$ on the right, hence $\alpha=a_q-48\pi\ell_P^2\alpha_0$. A vector weight change $12\to-18$ lowers $a_q$ by $n_1\ell_P^2/(12\pi)$: emulate with **increased** $\alpha_0$ by $n_1/(576\pi^2)$, retune at fixed $\alpha$ with **decreased** $\alpha_0$ by that amount. Continuous geometric parameters are not all integer field spectra. Unshifted scalars alone have $\alpha=\beta>0$, outside this wedge. With v2's scalar tuning, $L^2/\ell_P^2=n_0/(2880\pi r)$; the two strict neck Planck tests require respectively $n_0>19272\pi r/5$ and $n_0>28836\pi r/5$. Even the latter is local and not a demonstration of curvatures **well** below Planck, small fluctuations or validity of a truncation.

The abstract's $3L/2$ is a slice curvature radius, not the varying sphere radius $3L\cosh\tau/2$ or the cap radius $L/\sqrt\epsilon$. The trace and mixed normal amplitudes $803/75,801r/50$ both exceed $9/11$; the normal relative Hessian at scale $\max(A,\beta)$ is $344870283r/32120000$, far above $0.1$, with variation length about $0.3052\sqrt A$. Near the outgoing join $S'/S\sim-(z_c-z)^{-2}$, $V\to1$, so the relative gradient and second derivative diverge as $(z_c-z)^{-2}$ and $(z_c-z)^{-4}$ in $L$ units before the zero. Smooth absolute decay does not help. Increasing species does not fix these simultaneous violations. For the isotropic-plus-rank-one Schouten form the algebraic factor is $F=f-16ru/z^2$; the pure-layer derivative test in §5.4 is positive (for $b\ge1$, $4z^2-3z-4>0$; for $b<1$, use the displayed square and $z>20$). The step only increases $f$, and $Y\ge0$ bounds $u/z^2$ from above by its neck value. This verifies $f_{\min}=-578/225$, $F_{\min}=-578/225-64r/9$, failing even a zero floor. No small-and-slow witness, positive-coupling example, order-reduced solution or warp application follows.

For (8), the integrated affine second derivative vanishes because the ends have constant $R$. The remaining weight is $f_g$. For each branch $v=\sqrt{1-u}$, $d\mu=d(v/z^2)+(1/v+v)dz/z^3$; keep the upper boundary term. The first quarter has $v^2\ge3w/2$, then $v>3/5$. This gives $M<0.7586$. In the positive part of $B$ retain the first quarter, bound $S^2(z_0/z)^3\ge1-(2\cdot2.1+2)w$ and integrate against $dw/\sqrt w$ to get $29/60$; the negative portion of this linear minorant is harmless. The step error is at most $8(4U_M+2)/50000$ since $z\,d\mu/dz<2$ on its transition. I obtain $B>0.8478$, hence $B/M>1.117$ with these bounds alone. Thus $(1+q)B-M>0$ per crossing branch, even at zero box coefficient. This does not sign the field-only average; for $q=-1$ the shift vanishes. No quadrature, assumed numerical step threshold or pointwise shifted NEC is needed.

## 4. Domain and applications

The proper open Minkowski image is not a proper embedding into all Minkowski space. The spatial coefficient in $dT$ has norm below one, fixing orientation and making $dt$ timelike. Integrating the strict timelike speed inequality for absolutely continuous segments excludes shortcuts even in ambient Minkowski space. For $a_*\ne0$ the invariant changes linearly in $s$; the only finite coordinate end costs $\int d\sigma/(1+\sigma)^2=\infty$. The flat end costs infinite affine time; constant-invariant lines are complete with zero contraction. Cutting at the cone instead would lose a regular finite-affine continuation with cap WEC. With $d\lambda=L e^{2W}ds$, the two positive radial Jacobians give $|a_*|$ times (6) and the same factor in (9); $W_{\rm Lean}=W+\log L$ gives $d\ell=L\,d\lambda$ and integral divided by $L$. No negative sign for all lines.

Both boundary functions increase, giving causal convexity, compact ambient diamonds and, by the speed bound and the finite-$T$ endpoint argument, Cauchy time. The all-geodesic first integral in §4 bounds radial speed by $O(1+\sigma)$ at the pole and $O(1+\sqrt\sigma)$ at infinity. On the remaining compact invariant range, bounded coefficients of the linear position/momentum system preclude boost escape in finite affine time. Thus this whole spacetime is complete; the convex-normal-neighborhood exit argument excludes proper connected same-dimensional $C^2$ extensions. The stronger $C^0$ result uses timelike completeness **and** global hyperbolicity [8], not the root alone. The cone is filled, not an extra end or a second asymptotic universe. This construction supplies no time advance through a Minkowski timelike shortcut.

## 5. Comparisons and primary texts

[Track B](non-frw-anec-counterexamples.md) `56685ec5b12553cfda0c8cc5163fcf27d6ff67e08c8e3b30dc0ba8fd89e957e4` §§3–6, 7.2, Appendix A summarizes v1. Its §5.1 unsubtracted $r$-slope assertion fails: at $u=ez^2$, $\partial_r\Phi_E=-24e^2z^4$, also negative just inside the cutoff by continuity for $e>0$. V2 separates the pure term and uses slopes of the remainder. Track B (24) needs the witness normalization or $|a_*|$ on general crossings; v2 (9) includes it. Its weaker moment estimate is enough for sign; its $r\ge9$ DEC addition requires separate checks and potentially a smaller existential threshold. Neither that addition nor §6's restricted one-dimensional rigidity is a conclusion of this chart receipt.

[A02](small-curvature.md) `26d03a1e…` §§7–8 already gives analytical WEC/DEC on a lens by a diagonal block plus positive null dust, formal NEC only. [R20](cauchy-chart-counterexamples.md) `94d748eb…` §2 has a certified WEC throat with Cauchy time: its fixed-normal planar slice null costs only $\int_{-\infty}^0e^\tau d\tau$ to the past. Full slices keep local signs but give $\mathbb R^2\times S^2$; the new neck has a different curvature ($803/75\ne32/3$). Neither that extension, R20's alternative stress polynomials, nor the earlier A07i.1 scans at three ratios prove R22. The distinct contribution is the all-data single-chart cell, not a new wedge or FRW classification.

Primary locations opened and compared (v2 numbering):

1. [Carlson et al., pp. 11–13, (2.1), (2.5), (2.7)–(2.15)](https://arxiv.org/pdf/1607.01699v5#page=11): MTW, flat Robertson–Walker conformal-vacuum density. Their first tensor has the same $tt$ entry, their $+3H^4$ is minus ours for the third. Their action and stress-side sign give §3 above, not an arbitrary-wall state theorem.
2. [Grisa–Pujolàs, pp. 5–7, (2.2)–(2.4), (2.11)–(2.12); pp. 9–11, (3.2)–(3.10)](https://arxiv.org/pdf/0712.2786v3#page=5): symmetric slicing, normal pressure conservation, traceless $p_0/(LZ)^4$ freedom removed by horizon regularity. Two Majoranas per Dirac, vector $-18$ in (3.8), then zero box for their chosen theory, not (1).
3. [Graham–Olum, pp. 2–3, Condition 1 and following scope](https://arxiv.org/pdf/0705.3193v2#page=2): full self-consistent stress and semiclassical regime well below Planck. The residual and tunable local law do not establish that premise. No disproof.
4. [Bachelot, §I p. 2, §VII pp. 30–31, (VII.2)–(VII.7)](https://arxiv.org/pdf/1601.03682v3#page=30): opposite signature and Einstein expression; after conversion $u=z^{-2}$, $\mathcal R=0$, mixed difference $-4/z^4$. Multiplying by $1-16r/z^4$ still violates residual NEC far out. Two ends, not this cap.
5. [Mehdizadeh–Ziaie–Lobo, pp. 3–4, (1)–(10)](https://arxiv.org/pdf/2509.04049v2#page=3): static radial geometry, classical stress set to zero after (8); Euler coefficient $8\pi G_{\rm N}\tilde\alpha=\beta/2$. Trace data alone do not specify this local tensor or residual.
6. [Pinamonti, pp. 6–8, Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803v2#page=6): wave, propagator and microlocal transport with weights one and three. Restrict first to the causally convex globally hyperbolic image, then use the orientation-preserving conformal identity. Compact tests transform smoothly despite the missing pole. The positive scalar two-point candidate acquires inverse factors at both points.
7. [Urban–Olum, p. 4 (5)–(7), pp. 7–8 (28)–(35)](https://arxiv.org/pdf/0910.5925v2#page=7): (34)–(35) fix compatible Ricci signs, (28)–(32) give $\bar H=-H^{(3)},\bar I=H^{(1)}$, $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$, hence $a_q=\beta$ for these real scalars with zero initial Minkowski stress. Use only the local law; their bounded compact deformation is not this cap. Neither the finite action nor $D$ follows from transport.
8. [Galloway–Ling–Sbierski, p. 1, Theorem 1](https://arxiv.org/pdf/1704.00353#page=1): smooth time-oriented, timelike geodesically complete and globally hyperbolic; all checked analytically above.
9. [Parker–Simon, pp. 9–11 after (2.9), (2.10)–(2.13)](https://arxiv.org/pdf/gr-qc/9211002v1#page=9): perturbative expandability, not merely formal reduction to second order. Neck curvature scales as $A^{-1}$ at fixed ratio. No use of their later disputed radiation correction.
10. [Lobo–Oliveira, pp. 2–4, (1)–(2), (19)–(20)](https://arxiv.org/pdf/0909.5539#page=2): minimally coupled metric-action matter equation and static effective null projection. The derivative divisor is not the extra rank-one anomaly factor; no global positive divisor here.
11. [Hawking–Hertog–Reall, pp. 7–8 (2.3)–(2.11), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232#page=7): Dirac counts, both vector schemes and finite shift; spherical instanton to closed de Sitter, not a spatial cap construction. No priority claim follows from this comparison set.

## 6. Independent runnable calculation

Executed as two isolated `functions.eval` calls with `language="js"` and each block as `code` (or concatenate as `check.cjs` and run `node check.cjs`). No imports or manuscript code. Floating displays of the analytical tests, not a Lean certificate. First block: shifted density, null sum and normal pressure, each intercept and slope in $q$ in $L^2z_0^4$ units; signed neck amplitudes, relative Hessian and $F$ at $r=1$; moment bounds; then outgoing rational jets, coefficients and upper bound at $r=8$.

```js
{
// z^4 times mixed entries in L units, q=a_q/A. T=z^2 Rcal, J=z^3 Rcal'.
const z=1.5, t=-801/400, a=z*t, c=z*z*(t*t-1/4000);
const T=6+3*a, J=3*c+3*a-12, H=-a*J/2;
const X=3*a/2, P=2+a/2;
function field(m,h,q){
  const term=(2*h-2*H+T*T/2-2*T*m)*(-8/6);
  return [z*z*(m-T/2)+(1+q)*term,term];
}
const [px,dpx]=field(X,H,0),[ps,dps]=field(P,0,0);
const top=(4/43**2)+(5/6+1/4)/z**3+(8/3)/(2*1.75**2);
const low=8*(4/9)*(5/2)*(29/60)/(z**3*1.5)-8*(4*top+2)/50000;
const out=(...args)=>console.log(args.map(x=>x.toFixed(9)).join(' '));
out(-ps,-dps,px-ps,dpx-dps,px,dpx);
out(8*T/z**2,8*X/z**2,8*Math.abs(H/T)/z**2,1+8*T/(3*z*z)-16/z**2);
out(top,low,low/top);
const Z=9/4,b=43/2-Z,l=-2-1/b**2, j=Z*l,k=Z**2*(l*l-2/b**3),m=Z**3*(l**3-6*l/b**3-6/b**4);
const C=4*Z*Z+64+(Z*Z+8)*j-40*k-8*m,D=-176-152*j+40*k+8*m+4*j*k;
out(j,k,m,C,D,C+D*16/67);
}
```

Observed:

```text
-18.712101148 -14.203663648 4.672983227 15.931420727 23.385084375 30.135084375
-10.706666667 -16.020000000 10.736932846 -9.680000000
0.758525136 0.847845664 1.117755529
-4.506071850 20.303264126 -91.475672876 -54.935745570 223.296235480 -1.611271426
```

Second block: sectional contractions versus differentiated pressure at $r=8$, outgoing $z=1.5,2.25,5$ and a separate pure-cap jet $z=25$, $e=0.01/625$. The latter is a tensor identity check, not selection of an admissible step. Columns $z^4p,\Phi_N,\Phi_E,2\Phi_E-\Phi_N$.

```js
{
// u, zu', z^2u'', z^3u''' at radius z; L units. Compare pressure and null projections.
function compare(z,u,a,c,d,r){
  const normal=a/2,slice=u, x=3*normal,y=normal+2*slice;
  const t=x+3*y, j=3*c+3*a-12*u, k=3*d-18*a+36*u;
  const h=(1-u)*k-a*j/2,s=(1-u)*j;
  const entry=(m,w)=>z*z*(m-t/2)-4/3*(2*w-2*(h+3*s)+t*t/2-2*t*m)
    +8*r*(m*m-2*t*m/3+t*t/4-(x*x+3*y*y)/2);
  const p=entry(x,h), n=p-entry(y,s);
  const press=-3*u*z*z+8*(1-u)*j+24*(r-1)*u*u+6*a*a;
  const dp=-3*z*z*(a+2*u)+8*((1-u)*(3*d+9*c-9*a)-a*j)
    +48*(r-1)*u*a+12*a*(a+c);
  if(Math.max(Math.abs(press-p),Math.abs(4*press-dp-3*n))>1e-8)throw Error('mismatch');
  console.log([p,n,n-p,n-2*p].map(v=>v.toFixed(7)).join(' '));
}
for (const z of [1.5,2.25,5]){
  const b=21.5-z,l=-2-b**-2,u=Math.exp(.05-2*(z-1.5)-1/b);
  compare(z,u,z*l*u,z*z*(l*l-2/b**3)*u,z**3*(l**3-6*l/b**3-6/b**4)*u,8);
}
compare(25,.01,.02,.02,0,8);
}
```

Observed:

```text
215.3850844 645.1529832 429.7678989 214.3828145
60.0023346 118.8447384 58.8424038 -1.1599309
1.8008609 7.0796235 5.2787627 3.4779018
-18.7308000 0.0000000 18.7308000 37.4616000
```

## 7. Formal scope, access and remaining holds

[Challenge](../proofs/anec-wedge-bag/Challenge.lean#L278) 19–64 matches (1), 103–134 the all-real affine witness, nonzero null tangent and exclusion of absolutely continuous future timelike shortcuts, 158–191 Lorentz congruence, inverse time sign, smooth conserved symmetric tensors, all component equations and integrable **total** contraction. Lines 209–214 and 225–237 require a positive conformal pullback, not a bijection, and causal-vector WEC for the residual, not a source equation. Lines 243–265 define unused `A_gh`; 270–280 require all nonzero null initial data with global solutions, not a separate `IsNull` predicate on each (metric compatibility and uniqueness suffice). The placeholder is not the proof. [Main](../proofs/anec-wedge-bag/src/Main.lean#L64) 64–130 chooses the minimum cap and assembles the negation for every $\alpha<0,\beta\ge-\alpha$.

I matched the first 272 specification lines to `BagBase`; [BagK1](../proofs/anec-wedge-bag/src/Lemmas/BagK1.lean#L11) 11–46 and 1545 give $Y$ despite the comment and the existential threshold. [BagC1](../proofs/anec-wedge-bag/src/Lemmas/BagC1.lean#L645) 645–667 gives the two potentials and flat branch. [BagGeo](../proofs/anec-wedge-bag/src/Lemmas/BagGeo.lean#L995) 139–141, 842, 995–1003, 1081, 1182 and [BagWb](../proofs/anec-wedge-bag/src/Lemmas/BagWb.lean#L41) 41–49, 449, 704, 759–770, 961–976 match chart, parameter, all-data assertion, achronality, radial signs, residual, crossing and scaling. Neither shifted contraction nor stronger extension or physical claims are root clauses.

* [Older kernel](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag-k1/receipts.json) 174/175 accepted, exit 0, solution `9e21cfa5…` equals `BagK1`; [older listing](https://api.github.com/repos/benbromhead/alcubierre_metric/contents/research/proofs?ref=8c403a4e258fbed3b7d139e198120925b7c16d23) showed kernel, not full bundle. The old internal-only assessment is time-specific.
* At [immutable export](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag) I compared object IDs against local bytes for all 14 files including the five [long modules](https://api.github.com/repos/benbromhead/alcubierre_metric/contents/research/proofs/anec-wedge-bag/src/Lemmas?ref=7fb3248f41302c46b0f9eca8e2d8ab02288767e6); all matched. The twelve input hashes matched [SHA256SUMS](../proofs/anec-wedge-bag/SHA256SUMS) `3ce2939639b6aa2760db0d18ac914b34763f1a29b0cef83e99e5deba416b0f02` and receipt map. Direct public bytes rehashed: [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/Challenge.lean) `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6`, [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/src/Main.lean) `b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3`, [receipts](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/receipts.json) `6455f352eff6a5ef419c6f63998f71a240423f22c4d9fd5484d0ea20e29007bf`.
* Reported 2026-12-12 UTC creation 09:45:45 → submission 216 at 09:49:19 (internal chronology, not independently authenticated) → receipt finishes 188 plain 09:51:34 and 190 paranoid 09:58:09, both accepted exit 0 with matching pair → [path export](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-wedge-bag) 10:22:01. The reported earlier stub 335 → 408, `BagC1` `6dca2c13…` → `28e14e76…`, audit 1983 and exact original development order are not reconstructed by the export. Audit is not a receipt.
* [Comparator](../proofs/anec-wedge-bag/comparator.json): `Challenge` vs `Main`, only `MasterConjecture.wedge_bag_acomplete`, nanoda enabled, `Classical.choice`, `Quot.sound`, `propext`. Both report nanoda and Lean default; 190 also reports leanchecker-paranoid, lean4lean, con-leche and con-ron. Lean `v4.35.0`; [manifest](../proofs/anec-wedge-bag/lake-manifest.json) `8861e9d593aa1d50da49f44d338afbf3ac03d0f45376d03a5c9fa8ed959f5cec` resolves eight transitives; Mathlib `inputRev` tag `v4.35.0`, resolved `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake and recorded export HEAD. Sidecar match reported, not an attestation of package bytes at build time. [Replay notes](../proofs.md) `75d5b37ce8ae017bdc341d4c5e8752beaecf1e82f9f700b032d427611f9038eb` lines 38–55: preserve the warning. Original cache/import state, full logs and checker builds are not independently replayable from these inputs alone.

**Crosswalk and verdict.** R2–4/S10b,d: regime, derivative and domain checks above only for R22. R5/S01d/S03a–d: retain residual terminology, scheme and coupling limits; revise shifted conditions under R22v2P1. R6 is the sibling spherical cut, not a condition here. R7/R9/S10a,c: a distinct non-FRW completeness result suitable for the shared hypothesis map, no separate classification, pipeline or propulsion claim. S08e/S10e: numbered references and common structure; address R22v2P2. S11a historical originals and separate Simon comparison remain unchecked here; S11b supported only at [9]–[11] above, not S11b.1's later radiation sign. Other S01–05, S08 and R10–21 dispositions do not transfer. S12a: this physical role only. R1/S12b partial, reduction supplied here but history and independent clean replay with exact checker versions outstanding. **R8/S12c: hold for independent human QFT-on-curved-spacetime specialist review as well as replay.**
