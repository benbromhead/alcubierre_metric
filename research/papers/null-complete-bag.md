# Negative achronal null average with a de Sitter cap and an exactly flat exterior

A07i.4 · R22 · Version 1

## Abstract

For every $\alpha<0$ and $r=\beta/|\alpha|\ge1$, we give a smooth conformally flat metric on one $\mathbb R^4$ chart for which **every nonzero null initial datum** has a two-sided complete affine geodesic. The residual $D=G-Q$ of the prescribed local curvature tensor $Q=-(\alpha/6)H^{(1)}-\beta H^{(3)}$ obeys the weak energy condition everywhere. Yet the total tensor $G$ has a strictly negative, absolutely convergent integral on a complete achronal null line. The throat radius is $3\sqrt{|\alpha|/8}/2$; there $|\alpha R|=803/75$, the normal Ricci amplitude is $801r/50$ in $\beta$ units, and the algebraic null coupling is negative. This is not a small-curvature or slowly varying example. The cap parameter has an existential upper threshold at most $1/50000$, not a fitted numerical value. The formal result tests null completeness, not joint global hyperbolicity. We give a separate Cauchy argument. No quantum state or matter realization is assumed.

## 1. Statement and distinction from the Cauchy example

Use $(-+++)$, $R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}+\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc}$, $R_{bd}=R^c{}_{bcd}$ and $8\pi G_{\rm N}=1$. Write

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_bR-2g_{ab}\Box R+\tfrac12g_{ab}R^2-2RR_{ab},\\
H^{(3)}_{ab}&=R_a{}^cR_{cb}-\tfrac23 RR_{ab}+(R^2/4-R_{cd}R^{cd}/2)g_{ab},\\
G&=D+Q,\qquad Q=-\alpha H^{(1)}/6-\beta H^{(3)}. \tag{1}
\end{aligned}
$$

| Symbol | Meaning |
|---|---|
| $g,\eta$ | physical metric and Minkowski metric |
| $G,R,\Box$ | Einstein tensor, scalar curvature, $\nabla^a\nabla_a$ |
| $A,r,L$ | $-\alpha>0$, $\beta/A$, length $\sqrt{A/8}$ |
| $t,X=(T,\mathbf x),\sigma$ | chart time, Minkowski position, $\eta(X,X)$ |
| $W,\zeta,x$ | log conformal factor apart from $L$, conformal radial coordinate, normal distance in units of $L$ |
| $Z,z,V$ | slice radius in units of $L$, its argument as an independent radius variable, $dZ/dx$ |
| $\epsilon,u_e,S$ | cap curvature in $L^{-2}$ units, radial potential with parameter $e$, flat-cut exponential |
| $E,p,N$ | residual density, normal pressure and $E+p$, all in $L^{-2}$ units |
| $s,\lambda,k$ | Minkowski line parameter, physical affine parameter, $dX/d\lambda$ |
| $f,F$ | scalar and algebraic null factors defined in §5 |

**Theorem.** For the coefficients in the abstract there exist a smooth time-oriented Lorentzian chart with one smooth conformal pullback, smooth symmetric conserved $G,D$ satisfying (1) and $D(v,v)\ge0$ for every causal vector, and a complete achronal null geodesic with $G(k,k)\in L^1(d\lambda)$ and $\int G(k,k)\,d\lambda<0$. The chart is null geodesically complete.

The [A07i chart](cauchy-chart-counterexamples.md#2-a-spacelike-normal-and-de-sitter-slices-a07i) already gives this coefficient range and residual WEC with Cauchy time. A fixed-normal null geodesic of its planar de Sitter slice has finite past affine length proportional to $\int_{-\infty}^0 e^\tau d\tau$. Restoring the full slices there changes the topology to $\mathbb R^2\times S^2$. Here we fill one side instead, retaining a single chart. The [A07i.1 scans](../../DISCOVERIES.md) at $r=1,27/8,10$ sampled a different interpolation; they do not prove any interval of signs. The point of this construction is to join an all-ratio sign proof to an all-data completeness proof, not to find another range of coefficients.

## 2. The cap, throat and flat side

In dimensionless Minkowski coordinates take

$$
\mathcal U=\{\sigma=|\mathbf x|^2-T^2>-1\},\qquad
T=\sqrt{1+|\mathbf x|^2}\tanh t,\qquad g=L^2\exp(2W(\sigma))\eta. \tag{2}
$$

This is a diffeomorphism from unrestricted $(t,\mathbf x)$ onto a proper open subset, not a proper map into all Minkowski space. For $\sigma>0$, set $\zeta=\log(\sigma)/2$ and $Z=\exp(W+\zeta)$. Then $g/L^2=dx^2+Z^2 g_{\mathrm{dS}_3}$ with $dx=Z\,d\zeta$ and unit de Sitter metric $-d\tau^2+\cosh^2\tau\,d\Omega_2^2$, by writing $X=\exp(\zeta)$ times a unit spacelike vector.

Let $J(q)=\exp(-1/q)$ for $q>0$ and zero otherwise, $\theta(q)=J(q)/(J(q)+J(1-q))$. Set $z_0=3/2$, $z_c=43/2$ and

$$
S(z)=\exp(1/20-2(z-z_0))J(z_c-z),\qquad
u_e(z)=S(z)+e z^2\theta(z-2). \tag{3}
$$

Take $\epsilon=\min(\epsilon_0,1/(8r))$ with $0<\epsilon_0\le1/50000$ supplied by §3. Start with the exact cap

$$
\exp W=\frac{2}{\sqrt\epsilon(1+\sigma)},\qquad Z=\epsilon^{-1/2}\operatorname{sech}\zeta\quad(\sigma>0).
$$

Keep it through some $\zeta_1>0$ with $Z(\zeta_1)>z_c$, possible since $\epsilon z_c^2<1$. Continue toward the throat with $e=\epsilon$, then outward with $e=0$, using

$$
Z_\zeta=ZV,\qquad V_\zeta=-Zu_e'(Z)/2,\qquad V^2+u_e(Z)=1. \tag{4}
$$

The last equality is preserved by the first two. On the descending cap $V=-\tanh\zeta$, and $u_\epsilon=\epsilon z^2$ near the join. On $z_0<z<z_c$ we have $u_e<1$: below 2 the step vanishes; above it $S\le\exp(-1)$ and $e z_c^2<1/100$. At $z_0$ both potentials equal one with slope $-801/400$. Thus $\int dz/(z\sqrt{1-u_e})$ to the throat is finite. The smooth system turns there with $V_\zeta>0$; switching potentials is smooth because they coincide below 2. Once the outgoing branch reaches $z_c$, $V=1$, so $W=\log Z-\zeta$ is constant. This is an **exactly flat** exterior. The cap formula itself covers $-1<\sigma\le0$; no center or light cone is excised.

## 3. Tensor reduction and uniform signs

Here is a reproducible reduction using only scalar differentiation. Work in $L$ units, so the coefficients are $(-8,8r)$. Write $u=u_e(z)$, primes for radius derivatives, and $Y=u-zu'/2$. The mixed Ricci entries normal and tangent to the slices, and the scalar curvature, in these units are

$$
m_x=\frac{3u'}{2z},\qquad m_s=\frac{2u}{z^2}+\frac{u'}{2z},\qquad
\mathcal R=L^2R=m_x+3m_s.
$$

Indeed, $Z_{xx}=-u'/2$ and the cross connections are $\Gamma^x_{ij}=-(V/Z)(g/L^2)_{ij}$, $\Gamma^i_{xj}=(V/Z)\delta^i_j$ with slice Ricci twice its unit metric. The two mixed Hessian entries of $\mathcal R$ are $h_x=(1-u)\mathcal R''-u'\mathcal R'/2$, $h_s=(1-u)\mathcal R'/z$. For $i=x,s$ evaluate

$$
\begin{aligned}
d_i={}&m_i-\mathcal R/2-\tfrac86[2h_i-2(h_x+3h_s)+\mathcal R^2/2-2\mathcal Rm_i]\\
&+8r[m_i^2-2\mathcal Rm_i/3+\mathcal R^2/4-(m_x^2+3m_s^2)/2],\\
\Phi_N={}&z^4(d_x-d_s),\qquad \Phi_E=-z^4d_s. \tag{5}
\end{aligned}
$$

Thus $p=d_x$, $E=-d_s$, $D=-E g/L^2+N\,dx^2$. Differentiating gives $dp/dx=-3VN/Z$, the conservation equation. On the cap $L^2\mathrm{Ric}=3\epsilon g$ and $D=-3\epsilon(1-8r\epsilon)g/L^2$ directly from (1), so there is no spacelike-normal assumption inside the cone. Conservation of $G$ follows from Bianchi.

**Sign lemma.** For some common $0<\epsilon_0\le1/50000$, whenever $0\le e\le\epsilon_0$, $r\ge1$, $er\le1/8$ and $z\ge z_0$, one has $\Phi_N,\Phi_E,Y\ge0$, with $Y>0$ for $z<z_c$. This gives WEC, including the null directions tangent to the slices.

**Proof.** For $z\ge z_c$ the three entries in order are $0,3ez^4(1-8er),0$. Else write $w=z-z_0$, $b=20-w$, $y=2w+w/(20b)$, so $S=\exp(-y)$. First omit the step and substitute $u=S+ez^2$ in (5). For either polynomial $\Phi$ subtract its pure quadratic-profile value $\Phi[ez^2]$ and divide by $S$. The result is $a+jS$, with $a$ affine in $e$ and $j$ independent of $e$. To compute these coefficients, replace $S,S',S'',S'''$ by

$$
q\,(1,\,l,\,l^2-2/b^3,\,l^3-6l/b^3-6/b^4),\qquad l=-2-b^{-2},
$$

and take the coefficients of $q,q^2$ in (5). Their slopes in $r$ for $\Phi_N$ are $16ez^2(2-zl),16(2-zl)$, and for $\Phi_E$ are $-16ez^2(1+zl),8(1-2zl)$, all nonnegative. It suffices to test $r=1$ after setting aside the nonnegative pure term.

For clarity the following finite rational certificate gives the details of that test. Write $T_i(y)=\sum_{k=0}^i y^k/k!$. Each row bounds $a+jS$ below by $m$: use the two indicated endpoints for $S$ by affinity, and both endpoints of the $e$ range in the last row. The exponential bounds follow from Taylor's formula, including $T_4(3)>16$.

| $w$ | $e$ in this calculation | $m$ | endpoints for $S$ | multipliers for the two tests |
|---|---|---|---|---|
| $[0,1/2]$ | $0$ | 0 | $T_3(-y),1/T_4(y)$ | $b^9,b^{10}T_4(y)$ |
| $[1/2,3/2]$ | $0$ | 1 | $0,1/T_2(y)$ | $b^6,b^8T_2(y)$ |
| $[3/2,20)$ | $0,1/50000$ | 0 | $0,1/16$ | $b^6,b^6$ |

For each endpoint $q$ expand the listed multiplier times $a-m+jq$ as a polynomial in $w$. Here are exact replication instructions for the coefficient comparisons, not a grid test. On each interval $[c,d]$ (close the last one **after** clearing denominators), expand the polynomial at $w=c+(d-c)v$ as $\sum_{i=0}^n p_i v^i$, using its actual degree. Accept the interval if

$$
\sum_{i=0}^k p_i\binom{k}{i}/\binom{n}{i}\ge0\quad(0\le k\le n);
$$

otherwise bisect and repeat on both halves. These are the coefficients in the nonnegative Bernstein basis $\binom nk v^k(1-v)^{n-k}$. In order $N$ then $E$, lower then upper endpoint within each, the degrees and accepted interval counts are:

| Row | Degrees | Counts |
|---|---|---|
| 1 | 15, 17, 15, 17 | 1, 1, 2, 2 |
| 2 | 9, 13, 9, 13 | 1, 1, 1, 1 |
| 3, $e=0$ | 9, 9, 9, 9 | 7, 7, 7, 9 |
| 3, $e=1/50000$ | 11, 11, 11, 11 | 7, 7, 7, 9 |

Outside $[2,3]$ these are precisely the required branches, and $Y=S(1-zl/2)>0$ before the cutoff. On $[2,3]$ row 2 gives both polynomials at least $S>0$ at $e=0,r=1$; also $Y,u-2zu'>0$. With the actual step restored these four strict inequalities persist at $r=1$ for all sufficiently small $e\ge0$ by compactness and continuity through the third jet. The slopes of (5) in $r$ are $32uY,8u(u-2zu')$, respectively. Thus the same choice works for every $r\ge1$. This proves the lemma without assigning the compactness threshold its upper bound. $\square$

## 4. Complete null data and a negative line

Every Minkowski null line $X=X_0+sn$ through $X_0\in\mathcal U$ has $\sigma=\sigma_0+2s\eta(X_0,n)$. Its intersection with (2) is either the whole line at constant $\sigma$ or a half-line. Null conformal rescaling gives $d\lambda=L\exp(2W)ds$; rescale $n$ to match any prescribed nonzero initial velocity. At a finite endpoint the affine cost diverges as $\int(1+\sigma)^{-2}d\sigma$. At an infinite endpoint the conformal factor is eventually constant. This proves completeness for **both** time orientations. A future timelike absolutely continuous curve has $dT>|d\mathbf x|$ almost everywhere, since $dt$ is timelike and agrees in orientation with $dT$. Integration forbids joining two points on the line, even allowing curves in all of Minkowski space.

Take $X_0=(1/2,1/2,0,0)$ and $n=(-1,1,0,0)$, so $\sigma=2s$ and $s>-1/2$. On this line $G(n,n)=-8(W''-W'^2)$ with derivatives now in $\sigma$, by conformal Ricci transformation. It vanishes in the cap and flat regions; in between (4) gives $-2Y/\sigma^2$. Consequently

$$
\int G(k,k)\,d\lambda=-\frac2L\int_{\zeta_1}^{\zeta_2}\frac{Y}{Z^2}\,d\zeta<0, \tag{6}
$$

where $\zeta_2$ begins the flat exterior. The integrand has compact affine support and is strictly negative near the throat. This proves the theorem. The line runs toward decreasing $T$; reversing it leaves (6) unchanged.

**Domain checks beyond the root.** Cutting at $\sigma=0$ would lose the line's continuation at finite affine cost. The cap crosses that cone smoothly with unchanged WEC. At $\sigma=-1$ the conformal chart ends, not at a finite-affine null cut. The chart time is analytically Cauchy: on a future causal curve $|d\mathbf x|\le dT$, while each of $T\pm\sqrt{1+|\mathbf x|^2}$ is increasing. If $T\to+\infty$, then $|\mathbf x|\le T+O(1)$ forces $\tanh t\to1$. Otherwise the coordinates converge, and bounded $t$ above keeps the limit off the upper boundary; monotonicity keeps it off the lower one. Reverse time for the past. Thus the same spacetime has Cauchy time, but `A_gh` is **not** a conjunct of the formal conclusion.

In fact all geodesics of (2) are complete by a separate argument. With dots denoting any affine derivative set $P=\exp(2W)\dot X$, $h=\exp(2W)\eta(\dot X,\dot X)$ constant. The geodesic equation gives $\dot P=2hW'X$, so $\eta(P,X)^2-h\sigma\exp(2W)$ is constant and $\dot\sigma=2\exp(-2W)\eta(P,X)$. Hence $|\dot\sigma|=O(1+\sigma)$ near $-1$ and $O(1+\sqrt\sigma)$ at positive infinity. Neither end is attainable in finite parameter. On the remaining compact $\sigma$ range the linear system for $(X,P)$ has bounded coefficients, excluding finite escape. Smooth ODE continuation applies. No proper open isometric extension to a connected same-dimensional $C^2$ Lorentzian manifold is possible: a convex normal neighborhood of a boundary point would give a geodesic from inside with a finite first exit. No lower-regularity extension claim is needed.

## 5. Energy conditions and scales (analytical)

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ | no | no | no | no |
| $Q$ | no | no | no | no |
| $D$ | yes | yes | no for $1\le r<5388439747/4103680000$; otherwise undetermined here | no |

A negative total null contraction and residual NEC imply a negative $Q$ contraction. All four conditions imply NEC by continuity. The residual principal pressures are $(p,-E,-E)$, so given WEC the dominant and strong tests require $N\le2E$ and $N\ge2E$, respectively. At the throat (5) gives $z_0^4(N-2E)=1284759747/128000000-(8015/250)(r-1)$. Near the outgoing cutoff both polynomials have the same leading term $8z^3 S/(z_c-z)^6$, hence $N/E\to1$ and SEC fails. A single smooth minimally coupled canonical scalar with smooth potential cannot realize the full residual: zero contraction on all slice-null directions forces its gradient to be normal. On the flat side it is constant at a critical point of the potential. Uniqueness for the regular normal scalar equation with that value and zero derivative precludes the neighboring nonconstant stress. More general matter is not excluded.

For null $n$, (1) gives $D(n,n)=F\operatorname{Ric}(n,n)-\nabla^2 f(n,n)$, where $f=1-\alpha R/3$ and $F=f-4\beta\nu$ when the Schouten tensor $(\mathrm{Ric}-Rg/6)/2$ is $\nu g$ plus a rank-one term. Here $\nu=u/(2L^2z^2)$ on the layers, $\epsilon/(2L^2)$ on the cap. Thus

$$
f=1+16u/z^2+8u'/z,\qquad f_{\min}=-578/225,\qquad F_{\min}=-578/225-64r/9.
$$

Both minima occur at the throat. The step adds a nonnegative amount to $f$. For $u=S$ its derivative has the sign of $z^2(m^2-2/b^3)-zm-4$ with $m=2+b^{-2}$. For $b\ge1$ use $m\le3$, $m^2-2/b^3\ge4$; for $b<1$ use $m^2-2/b^3>m$ and $z>20$. Also $(u/z^2)'=-2Y/z^3\le0$. On the cap $f=1+32\epsilon$ and $F=f-16r\epsilon$. Both factors return to one in the flat region. They are algebraic diagnostics, not a stability test.

At the throat $\mathcal R=-803/600$, $m_x=-801/400$, $\mathcal R_x=0$ and $\mathcal R_{xx}=114956761/64000000$ by (5)'s inputs. In a slice-adapted orthonormal frame with unit normal $e_x=L^{-1}\partial_x$,

$$
A\,|\nabla^2R(e_x,e_x)/R|=344870283/32120000>10.7.
$$

The corresponding local variation length is below $0.31\sqrt A$. Thus a joint test requiring $|\alpha R|,|\beta\lambda_{\rm Ric}|\le9/11$ for every real mixed Ricci eigenvalue and $\max(A,\beta)|\nabla^2R(e_i,e_j)|\le0.1|R|$ in this frame (zero numerator at zeros) fails **both** parts already here. The cap radius is $L/\sqrt\epsilon\ge\sqrt{50000}L$; increasing it does not soften the throat.

**Physical dictionary.** With $\hbar$ and light speed one, $\ell_P^2=G_{\rm N}$, divide curvature-normalized stress by $8\pi G_{\rm N}$. In conformal flatness $\operatorname{tr}Q=\alpha\Box R-\beta E_4/2$ with $E_4=\mathrm{Riem}^2-4\mathrm{Ric}^2+R^2$. Using real conformal scalar, Dirac and vector counts $(n_0,n_D,n_1)$, Carlson et al. [1, pp. 12–13, (2.5), (2.7)–(2.15)] give the prescription

$$
\frac{\alpha}{\ell_P^2}=\frac{n_0+6n_D+12n_1}{360\pi}-48\pi\alpha_0,\qquad
\frac{\beta}{\ell_P^2}=\frac{n_0+11n_D+62n_1}{360\pi}.
$$

Their flat Robertson–Walker conformal-vacuum density uses $+3H^4=-H^{(3)}_{tt}$ in our convention, and $+\alpha_0 H^{(1)}$ on the stress side from a finite gravitational $R^2$ term. Grisa–Pujolàs [2, (3.4)–(3.9)] count $2n_D$ Majorana fields and use $-18$ instead of $+12$ for vectors in the box coefficient (3.8), equivalent to increasing $\alpha_0$ by $n_1/(576\pi^2)$ in the displayed dictionary. Their (3.10) specializes to zero box coefficient, unlike this example.

With scalars alone choose $\alpha_0=n_0(1+1/r)/(17280\pi^2)$, giving $L^2/\ell_P^2=n_0/(2880\pi r)$. Even $|R|\ell_P^2<1$ at the throat needs $n_0>19272\pi r/5$; larger counts do not change the coefficient-scale tests. Matching local coefficients is not constructing a state, controlling fluctuations or reducing order. At fixed $r$ the curvature diverges as $A\to0$. This is not a disproof of Graham–Olum's semiclassical Condition 1 [3, pp. 2–3].

## 6. Comparisons and formal record

Bachelot [4, §I p. 2; §VII, (VII.2)–(VII.7)] already gives the Lorentzian Hawking wormhole with de Sitter throat, conformal flatness, crossing light rays and a negative null contraction. Reversing the line-element sign and using unit throat radius gives $Z=\sqrt{1+x^2}$, hence $u=z^{-2}$, $\mathcal R=0$. With our Ricci convention (rather than importing his $\bar R\bar g/2-\overline{\mathrm{Ric}}$), $m_x-m_s=-4/z^4$; the residual null factor $1-16r/z^4$ is positive far out. Residual NEC therefore fails there. His two asymptotically flat ends do not supply the filled chart. Mehdizadeh, Ziaie and Lobo [5, pp. 3–4, (1)–(10)] use a static Morris–Thorne ansatz and set the classical term to zero after (8). Their trace $\tilde\lambda C^2-\tilde\alpha E_4$ has Euler coefficient $8\pi G_{\rm N}\tilde\alpha=\beta/2$ in our units, not our $\alpha$; it does not prescribe our box term or full residual test. No equivalent result was identified in these comparisons; this is not a priority claim.

**Specification.** [Challenge](../proofs/anec-wedge-bag/Challenge.lean#L278) lines 278–280 state `MasterConjecture.wedge_bag_acomplete`: for all real $\alpha<0$, $-\alpha\le\beta$, `¬ MC (T_anomW α β) A_complete`. The specification's placeholder is not the proof. Lines 19–64 define (1); 103–134 require an all-real affine line, nonzero null tangent and exclusion of absolutely continuous future timelike curves, timelike almost everywhere. Lines 158–191 impose smooth Lorentz signature, timelike time differential, conservation, all components of the field equation and integrability of the **total** contraction. Lines 209–214 and 225–237 use one conformal pullback and causal-vector WEC for the residual. Lines 270–272 demand a global affine solution with each specified nonzero null initial velocity, not an extra `IsNull` clause for each solution; nullness propagates by metric compatibility. Lines 243–265 define the unused Cauchy test.

**Proof map.** [Main](../proofs/anec-wedge-bag/src/Main.lean#L64) lines 64–130 choose the cap parameter and assemble [BagK1](../proofs/anec-wedge-bag/src/Lemmas/BagK1.lean#L1545) (`R1_ok`–`R3_ok`, `reg2`, `bag_kernel`) and [BagC1](../proofs/anec-wedge-bag/src/Lemmas/BagC1.lean#L645) (`bag_profile`). [BagBase](../proofs/anec-wedge-bag/src/Lemmas/BagBase.lean#L1353) reproduces the first 272 specification lines, proves pullback identities and reduces radial curvature, conservation and WEC through line 1736. [BagGeo](../proofs/anec-wedge-bag/src/Lemmas/BagGeo.lean#L139) supplies (2), `null_complete` (842), `acomplete_gB` (1081) and `achronal_gB` (1182). [BagWb](../proofs/anec-wedge-bag/src/Lemmas/BagWb.lean#L41) links the jets (41, 218, 374), signs (449), stress (704), line (759) and scaling (961). The Bernstein replication, extension checks, §5 and literature comparisons are analytical, not further root clauses.

**Evidence order.** The earlier [174/175 kernel](https://github.com/benbromhead/alcubierre_metric/blob/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag-k1/receipts.json) matches `BagK1` by solution digest. The project description records independent statement audit AuditI 1983 (internal report, not a receipt). Recorded UTC on 12 December 2026: creation 09:45:45 → submission 216 at 09:49:19 → [plain 188 and paranoid 190](../proofs/anec-wedge-bag/receipts.json) finished 09:51:34 and 09:58:09, both accepted, exit 0. Both bind these SHA-256 values:

| File | SHA-256 |
|---|---|
| `Challenge.lean` | `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6` |
| `src/Main.lean` | `b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3` |

The intact challenge and reconstructed sources, including all five proof modules and `Statements`, matched the [export hashes](../proofs/anec-wedge-bag/SHA256SUMS). [Comparator](../proofs/anec-wedge-bag/comparator.json): `Challenge` versus `Main`, only this target, nanoda enabled, permitted axioms `propext`, `Classical.choice`, `Quot.sound`. Lean `v4.35.0`; [manifest](../proofs/anec-wedge-bag/lake-manifest.json) has eight transitive revisions and Mathlib `inputRev` `v4.35.0`, resolved to `56a005855ea17e0b0958f73ec801ae140b0a1679` matching the Lake pin and recorded export HEAD. The build sidecar matched. Receipts are local records, not historical hashes of imports or caches. The [public proof snapshot checked](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) contained the kernel but not this root bundle. The linked full export was internal-only at inspection, not publicly replayable there; no ordered public history of original proof revisions was established. See [replay limitations](../proofs.md). No independent comparator rerun or human specialist sign-off.

## References

1. E. D. Carlson et al., [Future singularities if the universe underwent Starobinsky inflation in the past](https://arxiv.org/pdf/1607.01699v5#page=12).
2. L. Grisa and O. Pujolàs, [Dressed Domain Walls and Holography](https://arxiv.org/pdf/0712.2786v3#page=10).
3. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/pdf/0705.3193v2#page=2).
4. A. Bachelot, [Waves in the Witten Bubble of Nothing and the Hawking Wormhole](https://arxiv.org/pdf/1601.03682v3#page=30).
5. M. R. Mehdizadeh, A. H. Ziaie and F. S. N. Lobo, [Trace anomaly contributions to semi-classical wormhole geometries](https://arxiv.org/pdf/2509.04049v2#page=3).
