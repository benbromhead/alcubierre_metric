<!-- review: correctness 23c1720c3737dcb2b5ee5ddd85dfd0b16c1d06b8be2c74ad19d89a0cb6835c1c -->
# P07f · Correctness review 14 · revision 8

**Verdict: mathematics passes as an internal helper; correction required for [8] (R18v8E1). HOLD release, replay and matter claims.** The original report headers bind TimeTransfer 235 to post 1099 and JointEnergy 236 to post 1094, opposite the draft. See §6. Fresh agent review, not peer review. I found no mathematical error in the new §4.5 claims. In particular the $461/9$ test does not require control of an oblique expansion. The optional outer separation, onset obstruction and spatial-coefficient converse pass separately; none is a manuscript or receipt claim.

**Abstract.** I checked the Euclidean selection result (sharp example $\delta/R=1/2$) and independently reduced the all-space compact pulse ($T=\delta=1,R=6,r=13/12$ in cut units). The complete-line Ricci integral at final-unit frequency satisfies $-1/12<L_0\mathcal I<-1/18$. At $L_0=10^{16}\ell_P$ the joint Eulerian Planck bounds are $10^{-26},5\cdot10^{-39},2.5\cdot10^{-51}$, but no finite pointwise relative affine second-derivative bound works. For the stated expanded local ansatz, residual NEC requires a budget above $4.15\cdot10^{20}$; a further moment check below improves this to $4.21\cdot10^{20}$. A constant list fails at every budget under the separate launch assumptions. This is not a species estimate, source construction or self-consistent ANEC counterexample.

## 1. Evidence and key

I hashed the [reviewed text](endpoint-deficit.md), compared it with the original [v7](https://github.com/benbromhead/alcubierre_metric/blob/96f3658e37e1c76d792355f455d165795b8af754/research/papers/endpoint-deficit.md) 83f004d50b2b9bb3c2051a54f8664bb8a81b30179484fb194311917abcb9c110, and checked the inherited [correctness 12](endpoint-deficit.review12.md) 29eb259c81d3238b1216f5165847cb8760c56d8fda75bd1b8d5de76b3e8b999e and [physics 13](endpoint-deficit.review13.md) 110963c2fcc579ebd68de4c5c1e34415f5898a1229dbcef97dd779f917d140b0. Reports 1–13 agree between working and original trees and with the public revisions below. The changes concern the abstract, notation, §4.5, energy row, comparisons, chronology and sources; no change to the root. Request records [002](../../logs/002-six-draft-review.md) 4003a69e8c58, [003](../../logs/003-review-requests.md) f7b883ed0645, [049](../../logs/049-review-endpoint-deficit.md) b1d276cde115, [17] including its R18 closeout, not an aggregate prior approval. SHA-256; line cuts include final LF:

* [17] lines 1–19 78fc2056ee737e59fd936ebbfd0ddc6cf3d104bbbc6f5a1761ce07c9a5c5c8d2; 141–193 30119fbc839f093bc625f67f8d56c8c904d9f3f6e3341e56db4c3348b58abead; [recheck](../../logs/20261230T190002Z.md#endpoint-recheck) 59–71 b22f714fd881cc160a9231b502bb9a47d9b3e490e68b2bdee8e02291ac54770d.
* [18] 1–46 643f77000624b8972f6270a6fa7a7aaf1567cd86f7b8fbf1a38fdf4503c9b075; 47–63 84df6ae4a9a68bc63432bacf61132e539b680e62473d3d2a9076f50ac4c6d670.
* [19] 1–26 c183a98097df4b6e2a12cc2dc29dc62aa36d230daa9d7d2254721f2d37e9bdfa; additional 28–45 614b2984096911ea011b9006781da0e4bfd506269929b3142fda9499dd786907. I bound both separately, not an evolving file to an earlier digest.

Notation follows [the draft key](endpoint-deficit.md#1-statement) except for these local names. All geometric component calculations below are in cut units unless units are displayed.

| Symbol | Meaning |
|---|---|
| $b,n,D_0,N_+$ | scalar flow speed, axis 1, Eulerian normal, $D_0+D_1$ |
| $a,S_b,Y$ | spatial gradient and Hessian of $b$, and $D_0a$ on components |
| $y,R_y,v;c,t,d$ | spatial radius, radial unit, null spatial direction; $n\cdot R_y,n\cdot v,R_y\cdot v$ |
| $m,A,h,M_j$ | unit kernel height, $20m,8m$, mollifier moments |
| $j,p,a_f,b_p$ | cut-unit axial covariant flux and transverse pressure, $\lvert j\rvert,\lvert p\rvert$ |
| $u,s,H$ | tilt excess, launch depth, drift gain |
| $x,C,P,W,J$ | reciprocal radius, cutoff there, accumulated affine speed loss, pulse ceiling, wall cost |
| $\theta,k_0,\mu,E$ | outer dual variable, slope factor, minimum relaxed slope, excess over relaxation |
| $Z,U_Z,V_Z$ | frozen unit tangent, averaged spatial and time second curvature derivatives in [19] |

## 2. Scalar theorem and analytical bridge

**R18a,c; §§1–3 pass.** The aligned maximum is positive by the witness. Subtracting $(r-1)R$ still beats the escape cap, so the selected pair and every putative dominator lie strictly inside. The weighted sum of the two projection improvements is at most zero there. This proves support, not uniqueness. Removing escape permits adding $(-3n,3n)$ to the ball example without changing its truncation; replacing the closed ball by its interior at the chosen tilt loses attainment. The singleton has no arms. For a feasible arm the first derivative vanishes and a positive second derivative would make the first derivative positive just to the right, contradicting the mean value theorem. Half the second derivative gives the projected acceleration term times $L$ plus $(r-1)^2+r\|\eta-\xi\|^2$. FTC and addition need no orthogonality, nor even distinct arms. The product is strictly negative, not strictly below its sharp upper bound. The revised heading accurately permits vacuity above the ball/diagonal tie at $r=3$; at the tie the ball still needs screens.

**R18b,b.1 pass.** The quartic envelope has maximizer radius $\min(1,(|q-r|/4)^{1/3})$; away from $q$ the angular velocities sum to $q+(1-q)=1$ even at radius one. At $q=r=5/4$ the zero-radius arm gives $-(1-q)^2/C$ per arm, hence $-1/8$ after multiplying the sum by $C$, versus $-9/8$ in the ball. The integral alone approaches zero. For tilt coefficient $3/4$ a boundary winner ties the interior witness; the added boundary pair in §3 realizes this. At $5/8$ the translated parameters $(15/8,1/16,23/16)$ give $523/256>517/256$ but projection $23/16<3/2$. Taking the offset near two and the small radius below the remaining room approaches the stated infimum; above $3/4$ the single small ball with radius below $2-3/(2\text{ tilt coefficient})$ loses to the boundary.

**R18d,d.1 pass.** Endpoint-zero changes to the primitive change a specified value of the integrand while retaining a negative integral. On a long interval constant flux density and all derivatives can be simultaneously small, but these are not curvature bounds. The translation control has only the spatial time-time Christoffel $-H''_{\rm translation}n$ and curvature identically zero. Full competition gives $5/2>9/4$ yet respects support by projection; it violates escape, and the actual endpoint frequencies $1,1$ cannot supply the tilted boundary term. Flat geometry passes absolute and zero-compatible relative differential inequalities without a geometric deficit.

**R18P1/P07f-P1 and P1.1–3 pass for (6), not for arbitrary relations.** The full cone is (7); a subarc travels at most duration plus pulse mass, at most two. The tail stays outside the wall. Bounded, equi-Lipschitz graphs on the compact start set have uniform subsequential limits; the integrated drift-subtracted Lipschitz inequality is closed, hence gives admissible controls a.e. Both launch signs yield initial adjoint $re$ from terminal $e$; pointwise maximization aligns the control since the adjoint never vanishes. Spatial momentum is the adjoint, and differentiating the time momentum cancels the explicit time derivative of the flow, leaving (8). Both flat tails have infinite affine length. A timelike bypass persists after introducing small strict slack on the two outer flat legs; the crossings then contradict full support. For between-cut bypasses at general interior maxima the added lengths can be arbitrarily short, keeping starts interior.

For (9) the representative modulo the affine tangent preserves the Gram matrix. Differentiating adjoint orthogonality gives a transverse control variation, so normalizing realizes the two-sided families with one fixed time map. The second derivative of their zero action gives terminal minus initial acceleration pairing plus the squared covariant derivative minus tidal curvature. Parallel transport removes cross terms with the tangent. Taking two **transverse** arms now gives the Ricci trace. The pre-unit Hessian yields the squared column mismatch; general weights need not give screens. At weight one $L\le5/2$ (upper, not lower) yields $-1/180$ in (10).

**R18v5C1,E1,P1; R18v6M1 pass.** A fixed opposite projection has nonpositive drift: depth two can give at most $1+2u$. Only joint optimization permits switching to $n$. A bounded divided difference times the scalar trajectory difference preserves any positive-measure loss to the end by an integrating factor. The envelope has $H(2)=1,H'(2)=0,H=0$ from four. Comparison with depth six forces $2<s<4$ and $H>0$ at an interior optimum, even at a tie. Thus $(1/4,1/2)$ contains the transition by differentiating $H/(6-s)$ at two and using strict depth below four at its maximum. Equality requires axial control and positive drift aligned with $n$. Differentiating the launch flow gives $\int\beta=\log r$; some strict drop excludes a constant nonzero transverse offset. This also isolates the causal pair and curve between entire planes; the flat collars give spacelike geodesic disks. A nonzero tidal trace implies path genericity via the complementary-null contraction in [3], not global genericity. Rotational symmetry makes the transverse operator scalar. Its initially parallel Jacobi scale stays at least one by convexity up to a hypothetical first zero, so shear vanishes. Do not infer shear from genericity alone [2].

**R4,R6,S10d/S10.7 pass in scope.** An open cut slab extends and truncates the affine line. On all of $\mathbb R^4$ bounded causal travel gives continuation at finite time endpoints and Cauchy slices. On each excursion $|\alpha|>1$, normalized geodesic momentum gives $|P_{\rm spatial}|^2/\alpha^2\le2$, hence log variation bounded by $10\int w$. Restart at each unit crossing: even spacelike velocities stay bounded on finite affine intervals. Smooth continuation gives full completeness, as does the global inertial transform for the control. A short geodesic to a boundary point of a proper connected same-dimensional smooth extension would contradict complete continuation and uniqueness. Not a claim about rough extensions, a spherical cover or an arbitrary chart.

## 3. Independent reduction and §4.5 attacks

**R18v4C2, v6P1 / .20; (11)–(13) pass.** I used $-+++$, $\mathcal R(X_1,X_2)=[\nabla_{X_1},\nabla_{X_2}]-\nabla_{[X_1,X_2]}$, flow $bn$ (negative plus-sign ADM shift). Here is a reduction independent of the sphere identity. In the orthonormal frame the brackets are $[D_0,D_i]=-a_iD_1$. Koszul gives
$$
 \Theta=(na^T+an^T)/2,\quad \Omega=(an^T-na^T)/2,\qquad
 \nabla_i D_j=\Theta_{ij}D_0,\quad\nabla_iD_0=\Theta_{ij}D_j,\quad
 \nabla_0D_i=\Omega_{ji}D_j,\quad\nabla_0D_0=0.
$$
Consequently both null accelerations have time entry $a_1$ and spatial entries $\pm a$; at transverse $i$, $\nabla_iN_\pm=\pm a_i N_\pm/2$. The longitudinal error in v6 drops out when paired with $D_i$, leaving $\pm b_{ii},-a_i^2/2,-a_i^2/2$ from the two derivatives and the bracket. Tracing the spatial Gauss pairs and mixed differences gives
$$
 G_{00}=((\operatorname{tr}\Theta)^2-\operatorname{tr}\Theta^2)/2,
 \qquad 2G_{0i}=(n\operatorname{tr}S_b-S_b n)_i.
$$
For the spatial Ricci part, $\mathcal R(D_i,D_0)D_0$ has spatial columns $-D_0\Theta-\Omega\Theta+\Theta\Omega-\Theta^2$ (the bracket contributes $-\Theta(\Theta-\Omega)$). Adding the spatial contraction $\operatorname{tr}(\Theta)\Theta-\Theta^2$ with the negative timelike trace gives $\mathrm{Ric}_{ij}=(D_0\Theta+\Omega\Theta-\Theta\Omega+\operatorname{tr}(\Theta)\Theta)_{ij}$. The time Ricci component is $-n\cdot Y-\operatorname{tr}\Theta^2$. Thus for any unit $v$, with $Y=\partial_\tau a+b S_b n$,
$$
 G(D_0+v,D_0+v)=t\,v\cdot Y-n\cdot Y+t\operatorname{tr}S_b-v^TS_b n
 + (n\cdot a)t(v\cdot a)+\tfrac12\big[(v\cdot a)^2-(1+t^2)|a|^2-(n\cdot a)^2\big].
$$
At $v=\pm n$ the material derivative cancels, giving $-|a_\perp|^2\pm\Delta_\perp b$. The attached calculation instead starts in coordinates with $g_{00}=b^2-1,g_{01}=-b$, differentiates the inverse and Christoffels and transforms the result. The sign of $\Omega$ matters for oblique tests.

On the incoming maximizing axis $K=\alpha N_+$ and $\dot\alpha=-\alpha\beta$. Thus $I_{\rm line}:=L_0\mathcal I=-2\int\alpha\beta/y\,d\tau$ with positive mass $\int\alpha\beta=u$ supported at strict drops $2<y<3$. This proves both strict endpoints; the core witness gives zero and cannot substitute. Dividing $K$ by $r$ divides the integral by $r$ because the affine measure also changes.

**R18v4C1,P1,P2; R3,S10.1; v5E1 pass.** Four independent box differentiations cost the four inverse half-widths, with Cartesian radial chain-rule costs through four covered by $32^j$ at derivative order $j$. Rescaled jet products cost $2^j$ at output order. Thus the bracket and connection bounds $64,96$ give $2(1600)(96)+48(96)^2=749568$. Each slot of the next derivatives costs $4\cdot2^j\cdot96$. Rank/order $(4,1),(5,0)$ gives $4672,3520$; $(5,1)$ would give $5440$, not below $5000$. Length dilation multiplies each by $L_0^{-2-j}$ after restoring units for the relevant tensor. At the mean-value witness the $1,2$ sectional and density entries both equal $-1$ before dilation, so $L_0=\ell_P$ is at least Planckian. At the large scale the joint bounds in the abstract hold; the two global ratios to the curvature maximum after Planck normalization are at most $5\cdot10^{-7},2.5\cdot10^{-19}$. Along the line $1\le\alpha\le r$ gives cut length $\ell\le L_0$; flat joins bound the integrated magnitude by the suprema times $\ell,\ell^2/4,\ell^3/24$. Thus the three affine lower bounds in corresponding cut units are strictly above $1/18,2/9,4/3$ respectively. From zero Cauchy data a finite pointwise $|\mathcal P''|\le C_*|\mathcal P|$ implies zero successively on intervals with $C_*\Delta^2/2<1$, even if originally imposed only off the zeros. Absolute smallness survives jointly, this relative test does not. No statement uniform in boosts, compressed walls or every model-coefficient scale.

### Which contraction? Lines 469–527

**R18v5E4, S01d pass conditionally.** For $\mathcal D=G-\mathcal Q$, NEC needs $\mathcal Q_{++}\le G_{++}$. After all expansion, the larger component bound on quadratic or second-derivative terms is $D_{\rm loc}=749568\cdot4672\cdot3520=12326975569920$ times $\ell_P^2/L_0^4$, per absolute coefficient. Along the selected ray $-L_0^2G_{++}=2\beta/y$; support length at most $26/32$ and $\int\beta=\log r$ force the $5.32\cdot10^{17}$ floor. Do not insert an extra factor $\alpha^2$ or infer a tensor-norm inequality from NEC. The old central axial magnitude $16m$ still works.

**R18v7C1 / .19b, P1 / .19c, E1 / .19d pass.** At $y=5/2$ and peak time, symmetry gives $b=1,a=-AR_y,S_b=-h(I-R_yR_y^T),Y=S_b n$. On the incoming axis $j=-h,p=-A^2$; minimize $-2ht-A^2(1-t^2)$ at $t=h/A^2\in(0,1)$ to get $-A^2-4/25$. The corresponding stronger-than-axis floor ($>2.92\cdot10^{20}$) needs a **different expansion cap**. At the equator the original direction gives $-A^2-h$, already a floor above $3.10\cdot10^{20}$. At the same radius and time, adding $A^2+h$ to the general reduction gives
$$
 A^2\{d^2+(1+2ctd-c^2-t^2-d^2)/2\}+h\{(1-t)(2+t-cd)-c^2\}.
$$
The determinant is nonnegative, including collinear cases. Projection perpendicular to $v$ gives $|c|\le |d|+\sqrt{1-t^2}$, hence $c^2\le3d^2+3(1-t^2)/2$. Use $2(1-t)cd\le(1-t)^2+d^2$; the remaining $t$-only terms cancel exactly. The bound $(A^2-7h/2)d^2$ has strictly positive coefficient. Equality requires $d=0$ and then equality in the second inequality forces $t=1,c=0$. This is **not** a global statement over directions and time.

**R18v7E2 / .19e–e.1 pass; lines 479–515 and 544.** For the fixed $N_+$, the contraction is affine in $c^2$ and concave in $w$, including when $\chi''$ changes sign. All corner values are attainable. Differencing the four-uniform cumulative distribution by inclusion-exclusion gives the central density $(32-12z^2+3|z|^3)/96$. Successive symmetric box averages preserve even decrease by the two edge values. On $[0,1]$ the decreasing density and strictly decreasing mollifier give an average strictly above the uniform $115/384$. Consequently the most negative **density** is $-100m^2$ at the central equator, while the peak axial forward magnitude is at most $20m<A^2+h$. Thus the global forward minimum is $-\max F_{\rm eq}$, with negative derivative of $F_{\rm eq}$ at the center since $\chi'''\ge0$ there and $\chi'<0$.

The derivative of $z(1-z^2)^2\psi_1$ integrates to $1-8M_2+5M_4=0$. Comparing the mean of $z^2$ under $z^2dz$ on $[0,1]$ before and after reweighting gives $M_4/M_2<3/5$, thus $M_2<1/5$. Reflection at $y=12/5$ puts the whole averaging interval inside the central polynomial. The derivative needs the **negative** reflected derivative, so $-\chi'=10(23-3M_2)/96>7/3$ and $-\chi''=100(15-9M_2)/96>55/4$. Then $4(7/3)^2+2(55/4)+5(7/3)/6=461/9$. The strict lower test multiplied by $(L_0/\ell_P)^2/D_{\rm loc}$ exceeds $4.15\cdot10^{20}$ at the stated scale, excluding even equality at the budget ceiling in the table. Neither uniqueness nor an optimal budget follows.

**Additional check, not v8.** Integrate the derivative with $z^3$ replacing $z$ to get $3M_2-12M_4+7M_6=0$. Reweighting under $z^4dz$ gives $M_6/M_4<5/7$, so $3M_2>7M_4$ and $M_2<7/41$. Substituting this rational ceiling into the same two expressions gives $F_{\rm eq}(12/5)>51.94$ and a floor above $4.21\cdot10^{20}$. This reinforces, not supersedes, the v8 claim; the observed value near $52.26$ is a quadrature sample, not an enclosure.

### Pressure, corrections and sources

**R18v5P2,E3 / .18–a and R18v6E1 / .18b–c pass.** The active axial block has zero covariant diagonals, $j=w\chi'/y<0$ and repeated transverse pressure $p=-D_0 b_1-b_1^2$. The mixed block has eigenvalues $\pm i j$ and no timelike eigenvector, also after constant metric translation and positive rescaling. The boost energy is $(j\sinh(2\vartheta)/L_0^2-\Lambda)/\kappa$. The nonreal pair persists under sufficiently small symmetric changes; the conjugate orthogonality follows by self-adjointness, not a tuning or dynamical stability criterion. For a Euclidean-unit timelike candidate the axial weight $z_*>1/2$; optimizing the directional squared cost over the real eigenvalue leaves $j^2z_*+p^2z_*(1-z_*)$. A scaled symmetric Householder reflection realizes the directional correction; compare the endpoints by concavity. The null endpoint alone minimizes for $p^2<2j^2$, whereas $z_*=1$ attains for $p^2\ge2j^2$. This tests a rest frame, not a perfect fluid. At peak central incoming radius $|p/j|=50m>\sqrt2$, but that fixed position is not strictly timelike at peak ($b=1$).

**R18v7P4 / .18d pass, lines 460–465.** Choose a strictly falling point between levels strictly inside $(0,1/2)$, by the mean value theorem. Then the fixed spatial tangent $D_0-bD_1$ is timelike with infinite proper time on both tails. On the incoming side $b_1=w m_{\rm ax}$ and $D_0 b_1=m_{\rm ax}\dot w+w^2\chi\chi''$; the positive sign of the second term follows from two longitudinal derivatives. Division gives $p/j=y[\dot w/w+w(m_{\rm ax}+\chi\chi''/m_{\rm ax})]$. The second term is bounded. A one-sided upper bound on the logarithmic derivative near the left finite zero, or lower bound near the right, would bound the logarithm below by integration. Thus every real ratio occurs by continuity. The components remain Eulerian and this is not a claim about geodesic observers.

**R18v7E3 / .21–c pass, only the pure-flux slice of the argument is used at line 467.** For $j<0$, time-one null rays of axial component $X\in[0,1]$ give $-2a_f X+p(1-X^2)$. Any correction of Euclidean operator norm $d_*$ contributes at most $2d_*$. Maximizing $a_f X-p(1-X^2)/2$ gives $d_N=a_f$ for $p\ge-a_f$, else $(b_p^2+a_f^2)/(2b_p)$. The factor two and NEC margin overlap [10]. Adding $d_N I$ gives WEC by $1+v_*^2\ge2v_*\ge2v_*^2$ at speed $0\le v_*\le1$ (drop positive pressure); its trace reversal tests $2d_N-2a_f X+p(1-X^2)$ at axial speed $X$, giving SEC too. Paired null rays with equal axial and aligned or opposite transverse entries replace $p$ by $-b_p$ in the lower test. Thus the DEC cost $d_D$ is the same formula with this replacement. Add axial diagonals $d_D$ and transverse change $-\operatorname{sgn}(p)\min(b_p,d_D)$. The remaining transverse magnitude is $\sqrt{d_D^2-a_f^2}$; the corrected tensor $T'$ obeys $T'\mathsf gT'=(d_D^2-a_f^2)\mathsf g$. A boost with $\tanh(2\vartheta)=-j/d_D$ gives equal positive axial density and pressure of that magnitude when $d_D>a_f$; at equality use positive null dust. All four conditions hold, not just the squared-null test.

The isotropic correction coincides for $p\le-a_f$; otherwise the opposing transverse pair gives $a_f(1-X)^2-(p+a_f)(1-X^2)<0$ just below one. This includes $p=0$ where the two costs agree but the minimizers are not interchangeable; the rest-frame infimum there is only $a_f/\sqrt2$. The ratio $d_D/d_N$ diverges for $p/a_f\to+\infty$, not for the other sign, along the sweep. No divergent absolute stress or conserved repair follows.

**R18v7P2 / .21d pass, lines 529–534.** For a symmetric separately conserved spacetime-compact residual, $J_{\rm en}=-\mathcal D^\sharp(D_0)$ has $J_{\rm en}^\tau=\mathcal D_{00}$; determinant $-1$ and $\nabla_0D_0=0$ leave $-\Theta_{ij}\mathcal D_{ij}$ in its divergence. Compact support removes spatial flux at infinity. DEC applied to paired null vectors, summing simultaneous sign reversals, bounds $|\mathcal D_{ij}|$ by the nonnegative density. Hence the energy satisfies $|\dot E_{\rm en}|\le\sup\sum|\Theta_{ij}|E_{\rm en}$ from zero; continuity forces zero density and DEC kills the mixed components as well. This is vacuum conservation, cf. [16]. Noncompact spatial slices do not themselves meet that theorem's region assumption. No extension to NEC alone, or from a single contraction to a conserved tensor.

**R18P1.4,M4.1,v3P1,v4P3; R2,R5,S10b/S10.6.** With $c_{\rm light}=\hbar=1$, $G_N=\ell_P^2$, $G+\Lambda g=\kappa\mathcal T$, the constant benchmark fixes $\kappa/(8\pi\ell_P^2)=1$ including its minimum. At $\Lambda=0$ count zero real scalars, Weyl or Dirac spinors and vectors, zero finite counterterms and no independent state. Model stress enters on the right times $8\pi\ell_P^2$; moved left-side counterterms reverse sign in $\mathcal Q$. The residual is $G-\mathcal Q$, **not** realized matter. The mean-value density is $-10^{-32}\ell_P^{-4}/(8\pi)$ and the attained minimum $-100m^2$ times $10^{-32}\ell_P^{-4}/(8\pi)$. The stress line integral has dimension length$^{-3}$. A weighted mean with weights $3,1$ on masses $-1,2$ reverses the sign; only pointwise nonpositivity here brackets the unweighted integral between $\mathcal I/\kappa_{\min}$ and $\mathcal I/\kappa_{\max}$ for continuous positive coupling, with no universal floor. For full separate conservation, Bianchi forces the whole Eulerian row zero on a slice with nonzero time derivative of the coupling; the flat exterior then forces $\Lambda=0$ and the active wall contradicts (11). Thus coupling is constant on connected active intervals, globally if $\Lambda\ne0$.

| Global object unless marked pointwise | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar flux data | undefined | undefined | undefined | undefined |
| Flat $G$, zero stress, flat zero-model residual, either zero model | saturated | saturated | saturated | saturated |
| Left $\Lambda g$ | saturated | $\Lambda\le0$ | $\Lambda\le0$ | $\Lambda\ge0$ |
| Pulse $G$, $G+\Lambda g$, stipulated positive-law total and zero-model residual | fails | fails | fails | fails |
| Residual under the v8 small cap or the separate constant-list launch hypotheses | fails | fails | fails | fails |
| General model, unconstrained residual, unsourced physical stress or residual with only .19i | unknown | unknown | unknown | unknown |
| Pointwise joint repair | holds | holds | holds | holds |
| Pointwise isotropic repair | holds | holds | iff $p\le-a_f$ | holds |

A violated null test rules out WEC and SEC by continuity and DEC via WEC. At the off-center event, **if** residual NEC holds, the model itself necessarily fails all four global conditions. Neither arbitrary modeled terms nor an independent quantum state are fixed by a budget.

## 4. Wall costs and the optional sharper test

**R18v5C2,P3,E2 / .14a–c, v4E1; §4.6 pass.** Integrating (11) with angular factor $8\pi/3$ gives signed peak $-L_0 w_{\max}^2J/(12G_N)$, not ADM mass or apparatus cost. Reciprocal width $1/6$ and smooth joins force $J=\int C'^2>6$. The monotone quantity $\alpha(1+WC)$ has derivative $\alpha(W-w)C'/(1+wC)$, including the extension with zero pulse on unvisited wall. Its endpoint comparison bounds $C$ below by $P/(W\alpha)$ and $1-C$ below by $(1+W)(u-P)/(W\alpha)$. Since $I_{\rm line}=-2\int x\,dP$, outer and inner gaps are $2\int(u-P)dx$ and $2\int Pdx$. Weighted Cauchy–Schwarz is strict at the flat endpoint with positive weight. Integrating the decreasing square root against $dC$ and the increasing one against $-d(1-C)$, respectively, gives the two lower integrals with measures $r\,dP/(W\alpha^2)$ and $(1+W)dP/(W\alpha^2)$. Square-root substitutions give (15)'s arctangent and inverse hyperbolic tangent, each controlling only its own edge. Divide gaps by $L_0$ for physical units. Concentrated smooth drops can approach either edge separately at fixed $u=1/12$ by the reciprocal-radius squeeze, not with a common budget or fixed upper jets. Do not transfer a narrow-wall sample to (6).

**R18v6M2, R18v7P3 / .14d–i: separate pass [17,18].** Fix $u=1/12,W=2,6<J_0<\infty,J\le J_0$ and an interior optimum. From the same monotone quantity use $h_o(z)=[(u-2z)/(1+2z)]_+$ and $h_i(z)=[r-3/(1+2z)]_+$ below $u-P$ and $P$. Charging the zero-weight portion of length $m_{\rm zero}$ in profile values costs at least $6m_{\rm zero}^2$ of $J$; this recovers the elementary passive-cost improvement. Let $A_0=\int_0^1\sqrt{h_o+\theta}\,dz$, $B_0=\int_0^1 dz/\sqrt{h_o+\theta}$. Their product decreases strictly from infinity to one by Cauchy–Schwarz (positive passive length and nonconstant weight). At $A_0B_0=J_0/6$, inversion of $C'=k_0\sqrt{h_o(C)+\theta}$ with $k_0=J_0/A_0$ uses the whole length and budget. Set $\mu=k_0\sqrt\theta$, $V_o=2(A_0^2/J_0-\theta/6)$, $E=2\int(u-P)dx-V_o$. Completing the square, using $\int C'\sqrt{h_o(C)+\theta}=A_0$, gives
$$
 2\int (u-P-h_o(C))dx\le E,\qquad
 \int(C'-k_0\sqrt{h_o(C)+\theta})^2dx\le k_0^2E/2.
$$
If $E\ge\theta/240$ stop. Otherwise $C(1/3+v_0)\ge\mu v_0-k_0\sqrt{v_0 E/2}\ge\mu v_0/2$ for $v_0\ge1/120$.

* **Shallow, $s\le20/7$ including equality.** Up to $x=7/20=1/3+1/60$ no loss has accumulated. Since $u-h_o(C)\ge uC$, integrating over $v_0\in[1/120,1/60]$ gives $E\ge u\mu[(1/60)^2-(1/120)^2]/2=u\mu/9600$.
* **Deeper, $20/7<s<4$.** Competition with depth two gives $H\ge1-u(s-2)$. If the core is reached its remaining time is $3-s+H_{\rm wall}$; otherwise its gain is zero. Thus $3H_{\rm wall}\ge H-2(3-s)_+$. The lower estimate increases from $9/14$ to $11/12$ up to depth three, then decreases toward $5/6$. Subtracting at most $1/12$ of gain at low cutoff, the wall above $C=1/12$ supplies **more than** $11/84$. The rise from $1/24$ to $1/12$ costs width $\ge1/(576J_0)$ and has $h_o=0$. Monotonicity bounds remaining loss **at the upper crossing**, not throughout that rise, by $288J_0E$. Where $C'\ge\mu/2$, $w\,d\tau=dP/(\alpha C' x^2)$ limits high-wall gain to $5184J_0E/\mu$. The complementary set has width at most $2E/\theta$ by the square bound, thus gain at most $36E/\theta$.

Therefore the stronger minimum $\min\{\theta/240,u\mu/9600,11/[84(5184J_0/\mu+36/\theta)]\}$ is valid. This implies .14f and .14h without a limiting sequence. The attached inverse-weight quadrature gives about $9.82\cdot10^{-8}$ at illustrative $J_0=14.226877$, neither a certified numerical budget for (6) nor optimality.

For contrast, .14g uses the **inner** relaxation with an ideal first-half height-two rectangle. Convexity of the relaxed $C$ gives $\chi(y)\le6/y-2$, so the $23/26$ crossing lies by $52/25$ and reaches the core in time. From three the travel time is at least $(4\log2-1)/3>1/2$. For entrants the objective derivative $r-3/(1+2\chi(s))$ changes sign once; nonentrants up to three gain at most $1/2$, those up to $7/2$ gain at most $\min(s-5/2,7-2s)\le2/3$ for $s\ge3$, and later starts gain zero. Even with tilt these lose to depth two; shallower ones lose by the mass cap. Thus $\alpha(1+2C)=3$ on the visited rise and $P=h_i(C)$ including the unvisited portion. Approximating from smaller budgets permits slight compression, constant extension and positive smoothing; translate and smooth the pulse inside the cuts. The limiting Lipschitz profile and pulse $L^1$ convergence give uniform objective convergence, whence convergence to the unique optimal depth. At strict intermediate radii the remaining wall crossing eventually lies on the plateau, so dominated convergence gives the inner infimum. Smooth flat endpoint slopes exclude attainment. No upper derivative bound is retained in this limiting argument.

## 5. Separate launch evidence, not manuscript claims

**P07f.19f [19] passes.** Fix the cut scale and a finite constant expanded list only for $\mathcal Q_{++}$. For a nonzero compact smooth spatial profile, each connection is a constant combination of $w\partial_i\chi$. In the linearization, one derivative builds curvature and two more build its second covariant derivative; differentiating frame coefficients or replacing a time direction by its advection term inserts another flow factor. Thus no $w^{(4)}$ appears, even before integration. Products and connection terms are uniformly $O(M^2)$ for $M=\max_{0\le i\le3}|w^{(i)}|$ small, on common compact spatial support. The linear coefficient of $w$ is $\Delta_\perp\chi+P_4(\partial)\chi$; those of $w^{(i)}$, $1\le i\le3$, have homogeneous spatial order $4-i$. Every coefficient has zero integral. The multiplier for the first has nonzero quadratic part regardless of its quartic part; a continuous Fourier transform supported on that polynomial zero set vanishes. Hence the first profile cannot vanish. For nonnegative $\chi$ pairing with $x_2^2$ also gives $2\int\chi$. This needs no spherical symmetry, sign of $w$, field law or conservation.

**.19g passes.** For the highest surviving index $k_*$ take $a_T=\max_{[0,T]}|w^{(k_*)}|>0$ and an attaining time. Lower orders are bounded by $a_T T^{k_*-i}/(k_*-i)!$ using flat past. For higher orders let $g_*=w^{(k_*)}$; at any time in the strip use seven equally spaced backward nodes of step $a_T^{1/7}$. They can cross zero since the extension is smooth and zero in the past. Degree-six Taylor interpolation has fixed invertible scaled matrix; the remainder uses a bounded seventh derivative on a fixed neighborhood. Thus $|g_*^{(j)}|=O(a_T^{1-j/7})$ through order three and $\sup M^2=O(a_T^{8/7})=o(a_T)$ even when higher linear terms cancel. Uniform convergence after division by the signed record derivative gives opposite signs on fixed balls, potentially swapped. Common compact support and equal positive/negative masses yield negative-part integral $a_T\|f_{k_*}\|_1/2+o(a_T)$. No every-time assertion for arbitrary launches, no uniform time interval in the list, no inference that the events touch the selected ray.

**.19h passes.** At the early edge, before a box face truncates the simplex, the four-uniform cumulative volume is the fourth power of remaining distance divided by $24(2/32)^4$. Convolution with the positive mollifier and multiplication by two gives the stated formula. Differentiating through order four gives strictly positive derivatives on the indicated open interval; each active derivative through three sets a record. At switch-off reflect time (odd derivatives flip sign, absolute records persist). This excludes global residual NEC at **any** fixed constant list and finite scale, not only budgets below v8's ceiling. It does not apply to lower-order cancellation, a state or nonlocal response. The directional and weak-field precedents [9] and broader but structured-law records [20] preclude inferring priority.

**.19i, additional evidence [19] lines 28–45: passes for one component only.** For a unit tangent $Z$ at a spatial point, keep its frame components fixed in differentiation. Directly taking the temporal part of $\nabla_Z(\Theta_{nZ}D_0)-\nabla_n(\Theta_{ZZ}D_0)$ and pairing with $D_0$ gives
$$
 g(\mathcal R(Z,n)Z,D_0)=-\tfrac w2(\chi_{ZZ}-(n\cdot Z)\chi_{nZ}).
$$
The tangent circle average is $-w\chi' A_Z/(2y)$ with $A_Z=(1+c^2)/2\ge1/2$. Positive inside the active wall since the kernel is positive there. Second and fourth moments are half the projected identity and the three projector pairings divided by eight, so the expansion coefficients are smooth in space with no choice of continuous tangent basis.

* At either spatial edge with inward distance $d_0$, $-\chi'$ is proportional to a positive convolution with $(d_0-v_0)^3$; $|\chi'/\chi''|\le d_0/3$ and the sign of $\chi''$ is fixed separately on each collar. For frozen $Z$, expansion of $\chi(\sqrt{y^2+s_0^2})$ gives $\chi_{ZZZZ}=3(\chi''/y^2-\chi'/y^3)$; radial and three tangential slots vanish by reflection, so $\chi_{nZZZ}=(n\cdot Z)\chi_{ZZZZ}$. This gives the claimed $-3w A_Z/2$ times the parenthesis for the leading spatial average $U_Z$. Differentiating a moving tangent plane instead would not. All connections, including the derivative-slot term multiplying $\nabla_0\mathcal R$, cost $O(w|\chi'|)$ against bounded first derivatives. Spatial derivatives of a connection cost $O(w(|\chi''|+|\chi'|))$ times curvature vanishing uniformly there. Double products are smaller. Thus the error is $o(w|\chi''|)$ uniformly even at simultaneous temporal approach (at $w=0$ use exact vanishing). Fixed positive multiples of $-\operatorname{sgn}(\chi'')U_Z$ dominate $|G_{++}|$ on the respective collars.
* Away from both collars on a closed interior annulus, the coefficient of $w''$ in the time average $V_Z$ is $-\chi'A_Z/(2y)$, uniformly positive. Two bare time derivatives act on the **exact** displayed mixed component, not a generic component with $w'$ dependence. Expanding $D_0^2-\partial_\tau^2$ and differentiating connection factors leaves at most $O(w|w''|+(w')^2+w|w'|+w^2)$; $\nabla_0D_0=0$. Near each time edge at distance $s_0$, the simplex formula gives $w''>0$, $|w'|/w''\le s_0/3$, $w/|w'|\le s_0/4$. The remainder is $o(w'')$, as is $|G_{++}|$, so the same interior choice works at both time ends.
* The intervening closed space-time set is compact inside the active region; the positive mixed average forces a strictly positive minimum of the ordinary sum of squared curvature entries there. Adding a large fixed multiple of that sum to $V_Z$ preserves both temporal estimates. Choose overlapping collars and subannulus, then a smooth radial partition subordinate to them, extending the edge coefficients through the flat joins and cutting off before the origin. No derivative hits a partition coefficient in this algebraic ansatz. Negate the majorant and multiply cut-unit coefficients by $(L_0/\ell_P)^2$: the expanded absolute sum is finite at each fixed scale and $\mathcal D_{++}\ge0$. There is no contradiction with .19f, whose constant spatial coefficients gave zero means, or with v8, which sets a **lower** budget test. This gives neither a generally covariant subtraction nor the other null directions, conservation, full residual NEC, or a uniform budget under dilation.

## 6. Formal boundary, ordered history and dispositions

**R18v8E1 — correction required before reuse, reference [8].** The v8 pairings **235/1094 and 236/1099 are reversed**. I isolated the CheckRoutes lookup of 2026-12-12 05:52:43 UTC in read-only local history for the original project and matched the complete result by call ID, not its abbreviated preview. Its report headers bind **TimeTransfer task 235 → post 1099** and **JointEnergy task 236 → post 1094**. SHA-256 of that lookup result: 2b2d309cdba1f5b9bdade3eccd7d9277b4bbb87fbb77af3cb684fc8e8afd5627. The two *separate note reads* in the same batch hash to 48ee7fa4b56cc7c618079f1ff68853870698fa45f6e3d65d3e0f210350c9f5ea and e737f68ccbff4dbbe91fc54c8529f123b8c98991d545e5e972e4e0eec908c971 (revised, not 7e2458dc…). They establish note bytes, not post-header ownership or signed attachment bindings. The inherited [041 record](../../logs/041-hourly-findings-posts-38453871.md#L45-L51) and [17] carry the transposition. Correct both references by a dated erratum, do not rewrite the received evidence. This changes credit, not the proof. **R18v5E5 remains partial:** internal-only records, not authenticated public attachments; standalone 237/1127 audit unchecked. Do not claim priority or lift a broader theorem from these notes.

**R1,S10.4,S12b partial.** I inspected only existing read-only proof status for achronal-endpoint-deficit, including the verified root and frozen statement, and compared public bytes. [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/96f3658e37e1c76d792355f455d165795b8af754/research/proofs/achronal-endpoint-deficit/Challenge.lean) 7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617 and [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/96f3658e37e1c76d792355f455d165795b8af754/research/proofs/achronal-endpoint-deficit/src/Main.lean) 6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61 match the intact lock and submitted code. Lines 1–46 identical: real Euclidean triples and scaled difference/start truncation 7–12, full competitor projections 16–18, Screen 22–43 (local feasibility but derivatives at every parameter, unit speeds and accelerations at zero, ordinary derivatives on the closed interval, continuity and exact boundary values), TwoScreens 45–46 (two endpoint orthogonalities). Challenge 51–65 and Main 106–120 identical: all scales and all aligned interior maxima in the premise, existence at the selected pair plus the inequality for **every** common-interval pair. Main 48–101 uses one-sided slopes at a two-sided maximum, reverse triangle and FTC; 121–174 selects via compactness, excludes exterior competitors and adds the bounds. The statement placeholder is Challenge 66. Only the weak product comparison is the root; the strict sign is arithmetic. No receipt for realizations, alternative tilts, curvature, sharpness, journals or this calculation.

On 12 December 2026 UTC, status gives creation 05:56:51 → attempted submission 186 proved 06:00:47, zero errors/sorries → [receipt 149](../proofs/achronal-endpoint-deficit/receipts.json) 06:00:52–06:01:52, plain accepted exit 0, reported nanoda and lean-default. Receipt 2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e reports run-file configuration and matching sidecar. The earlier post time 06:01:38 reported in [17] is not completion evidence. I matched all seven hashes in receipt and checksum file, including the Mathlib-only Statements root. [Comparator](../proofs/achronal-endpoint-deficit/comparator.json) ce3552647dda targets only Arrival.advance in Challenge/Main, permits Classical.choice, Quot.sound and propext, enables nanoda. Toolchain leanprover/lean4:v4.35.0. [Manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) 51a793214f20 resolves Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679, equal to Lake request and export HEAD despite inputRev v4.35.0 and the historical revision warning. Resolved package configuration files were publicly accessible at that pin and plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607. Access does not establish which dependency trees or checker binaries actually ran.

I matched anonymous public revision metadata and manuscript bytes at the [§6 revision links](endpoint-deficit.md#6-formal-scope-and-provenance); December UTC, public revision → manuscript SHA prefixes:

| Day, time | Revision → manuscript | Evidence at that point |
|---|---|---|
|12 06:17:31|6d93a11 → a7f5001c|v1, first report|
|12 08:25:07|73387c7 → a7f5001c|reports 2–3|
|12 09:11:40|8c403a4 → a7f5001c|joint [proof backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit)|
|12 11:11:33|2241023 → a7f5001c|same archive|
|12 19:14:16|fdf8f32 → 8dc0118a|v2 [missing both roles](../../logs/029-draft-and-request-reconciliation.md#L13), HOLD-EXCLUDE|
|13 06:19:18|eb79c1f → cdbfa91a|v3 reports 4–5, application open|
|28 16:28:42|6fc3975 → 4727c47b|v4 reports 6–7, rank/order objection|
|29 07:23:17|78c05c7 → 8e0acb88|v5 reports 8–9, projection and source objections|
|30 03:22:54|63f9dcb → 68517157|v6 reports 10–11, reverse acceleration error|
|30 18:21:54|96f3658 → 83f004d5|v7 reports 12–13, later analytical checks separate|

All nine export files match between the local extract, public backfill, 2241023 and v3–7. V8 is the supplied **local** revision. The shared public backfill postdates v1; it cannot authenticate a challenge-first sequence. Historical imports, full original logs, pre-backfill records and checker builds are internal-only or missing, not independently replayable from the extract. Obtain those records and resolve the warning; require a clean pinned independent replay recording kernels, axioms, tool versions and exits. I ran no proof job.

**Remaining requests.** R18P2/P07f-P2, v6M3,P2 and S10e/S10.8 pass for regimes, key, separate boost, summed index, flux time and loss variable, numbered references **except the binding defect [8]**. R7/S10a/S10.2: exclude from FRW synthesis; R9/S10c/S10.3,S10.10: neither P05 stationary trace nor propulsion, sourcing or pipeline reproducibility. R10–17, R19 onward and S01a–c, S02a–d/d.1, S03a–e/e.1, S04a–d, S05a–d/c.1–2, S08a–e and their numbered siblings belong to other reductions. No imported anomaly, metric-gravity, order-reduction or closed-slice laws: S11a,a.1,b,b.1,b.2 including b.2a–f,b.3,b.4/S10.9 unchecked here and not waived. **S12a** correctness half only; require fresh physical relevance on the identical digest with its own calculation and recheck after changes. **S12c,R8,S10.5 HOLD:** human QFT-on-curved-spacetime specialist review of the final hypotheses, state and subtraction limits is still required before submission; agent reviews and replay cannot provide it.

## 7. Primary passages and overlaps

Numbering [1]–[17] follows v8. I opened the source texts at the cited arguments, not just abstracts. Records [8,11,12,17–20] are internal leads or analytical inputs, not independent certificates.

1. [Crandall–Ishii–Lions](https://arxiv.org/pdf/math/9207212), §3 p.17 before (3.9): Hessian blocks $I,-I;-I,I$ up to the penalty factor. Only this algebra, not a viscosity theorem.
2. [Olum](https://arxiv.org/pdf/gr-qc/9805003), pp.4–6 Condition 1(i–ii), (3)–(4), terminal argument (7)–(8): geodesically generated surfaces, isolated causal pair and path genericity; negative Ricci term in expansion. Shear issue above does not refute the WEC obstruction.
3. [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021), (2),(9), §2 Theorem 1 p.6 and §3 (16)–(17), Theorem 2 pp.12–13: both assume null convergence and global null genericity. First uses null completeness and **both** endpoints exterior to a larger compact set, second a timelike conformal boundary, strong causality and compact diamonds in the completion. Neither applies here.
4. [Graham–Olum](https://arxiv.org/html/0705.3193v2), §I Condition 1, §IV.1 Theorem 1, proof and wormhole example, §IV.4 final paragraphs: conjectural self-consistent achronal ANEC, simply connected asymptotically flat globally hyperbolic case with genericity, order at null infinity. Homotopy selection may miss a bypass; partial averages are distinct.
5. [Fewster–Kontou](https://arxiv.org/html/1907.13604v1#S2.SS2), conventions end §1 and §2.2 (18)–(22): $+---$, $G=-8\pi T$, affine normal geodesic with fixed final point and weight from one to zero. No two moving-cut construction imported.
6. [Piccione–Tausk](https://arxiv.org/pdf/math/9905136), §2 pp.3,9–10 (1),(11), Theorem 2.7: same curvature commutator, initial minus/final plus shape terms; normal incidence at both ends and Jacobi coverage and inclusion for index splitting, not assumptions of (9).
7. [Santiago–Schuster–Visser](https://arxiv.org/html/2105.03079v2#S3.E19), (2.1) and following sign convention, (2.3),(3.2),(3.19)–(3.22),(4.1): smooth bounded flow, flat slices, unit lapse, $G=8\pi T$. Their mixed divergence gives $2G_{01}=\Delta_\perp b$, spatial derivative is material in (3.22); consistent with §3 here, not itself a line-selection theorem.
8. [009:49–53](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L49-L53) and [041:45–51](../../logs/041-hourly-findings-posts-38453871.md#L45-L51): broader control and screen route; see R18v8E1. No automatic transfer of stability, distinct-line or proof claims.
9. [Lobo–Visser](https://arxiv.org/html/gr-qc/0406083v2#S2.E15), §II (1)–(2),(4)–(5),(10)–(13),(15)–(16), weak field (50)–(51). Moving center and axis $z$; matched spatial jets recover both contractions after $8\pi$ conversion. Signed slice cost and directional mean, not affine averaging. R18v4P4a passes.
10. [Le v6](https://arxiv.org/html/2602.18023v6), (8), §2.3 (22), Theorem 1(i–iv), §3.5 (35), Table 8(a,b), Appendix E Corollary 2 (58) and proof: tetrad null normalization and multiplier margin already encode the NEC factor; DEC uses WEC also for the negative square. Initial Eulerian unit frequency, finite windows with unbounded-by-the-study tails versus projected coordinate-path diagnostics. Neither is the final-unit complete line; R18v4P4b passes.
11. [28 Dec record](../../logs/20261228T160002Z.md), .7–13, .11a, .15 and attribution: pulse, joint comparison and benchmark, with surrogate distinguished from exact profile.
12. [29 Dec record](../../logs/20261229T070002Z.md), .14a–c, .9b, .10c, .17–19a and [follow-up](../../logs/20261229T080002Z.md#incoming-endpoint-evidence): independent derivations above; no transfer of earlier sign or projection errors.
13. [Martín–Moruno–Visser](https://arxiv.org/html/1802.00865v2), §2 (21)–(24), §5 stability conclusion: opposite flux sign for both raised indices; (23) is the stripped Type IV core, not the generic nonzero transverse-pressure event.
14. [Rodal](https://arxiv.org/html/2512.18008v1), §3 (8),(11)–(12), §4.1.2 Structural stability, §4.2.1 axial-cut discussion and Fig.6(a,c) caption: minus-flow metric, numerical Type IV comparison. Do not import all-radii wording into a compact smooth wall or treat conjugate orthogonality as unstable tuning.
15. [Bobrick–Martire](https://arxiv.org/html/2102.06824#A1.SS3), (3), Appendix A.3 (27)–(29) and following solution: same radial slope cost; inverse-radius decay to infinity instead of two finite smooth joins.
16. [Minguzzi](https://arxiv.org/pdf/1406.5915#page=4), §3 Theorem 1 and (6), p.4: DEC and conservation, relatively compact timelike flow region between locally achronal surfaces. Whole-slice calculation given separately above.
17. [30 Dec 18:00](../../logs/20261230T180002Z.md), .21–b, .19b–e.1, .14i, .18d, .21a.1,c,d and [19:00](../../logs/20261230T190002Z.md#endpoint-recheck), lines identified in §1.
18. [30 Dec 03:00](../../logs/20261230T030002Z.md), .14d–h, .17b, .18b–c, especially lines 9–31, 37–45 and 49–63.
19. [31 Dec 09:00](../../logs/20261231T090003Z.md), .19f–h and separately .19i; not covered by [17].
20. [008:41–42](../../logs/008-hourly-reconciliation-2026-12-12-utc-posts-9231021.md#L41-L42), [009:71](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L71), [28 Dec 05:00:94–95](../../logs/20261228T050002Z.md#L94-L95): structured linearizations for more general shifts versus reflected/trace record tests; not the arbitrary constant expanded forward list. Underlying unpublished arguments unchecked, not used in the proof.

## 8. Attached independent calculation

Executed in isolated JS scope (Bun 1.5.0 eval), no external modules or data. Exact evaluation command with **whole** the fenced JS block including final LF (SHA-256 0bf67c63d2b95f12e491dfa50419216e4b9eb0dd2b076865eb1b8190ac351711):

    const outputLines=[]; Function('console',whole)({log:(...a)=>outputLines.push(a.join(' '))});const observed=outputLines.join('\n');print(observed)

The code block is also standalone JavaScript. The measured run was in-process, not a shell replay. Coordinates are $(\tau,x_1,x_2,x_3)$ in cut units. The arbitrary jets are symmetric on second derivatives. The radial test omits $b_{00}$ (set to zero; pure temporal acceleration cancels); the independent spatially homogeneous test retains it. The fixed-time tangent average tests the undifferentiated Codazzi component, not numerical differentiation of the tangent plane. Onset samples use zero model only. The outer integral uses the substitution $\sqrt{h_o+\theta}$ on the active part, not a fit to the earlier numerical results. All residuals, samples and bisections below are floating-point diagnostics, **not** a symbolic certificate, rigorous extrema, proof of an optimizer or Lean replay.

~~~js
const {sqrt,exp,log,abs,max,min,cos,sin,PI}=Math;
const vec=(n,f)=>Array.from({length:n},(_,i)=>f(i)), V=f=>vec(4,f),
 M=f=>V(i=>V(j=>f(i,j))), T=f=>V(i=>M((j,k)=>f(i,j,k))),
 U=f=>V(i=>T((j,k,l)=>f(i,j,k,l))),sum=a=>a.reduce((s,x)=>s+x,0),
 S=f=>sum(V(f)),dot=(a,b)=>sum(a.map((x,i)=>x*b[i])),D=(i,j)=>+(i===j),
 out=(name,...a)=>console.log(name,...a.map(x=>+x.toPrecision(10)));
// Coordinate metric jets for b along axis one. Output Einstein in orthonormal frame.
function geo(b,d,H){
 const g=M((i,j)=>!i&&!j?b*b-1:i+j===1?-b:D(i,j)),
  m=M((i,j)=>!i&&!j?-1:i+j===1?-b:i===1&&j===1?1-b*b:D(i,j)),
  db=(i,j)=>!i&&!j?2*b:i+j===1?-1:0,
  dg=(a,i,j)=>d[a]*db(i,j),dd=(a,c,i,j)=>H[a][c]*db(i,j)+(!i&&!j?2*d[a]*d[c]:0),
  dm=T((a,i,j)=>-S(l=>S(k=>m[i][l]*dg(a,l,k)*m[k][j]))),
  L=T((l,i,j)=>(dg(i,l,j)+dg(j,l,i)-dg(l,i,j))/2),
  B=T((k,i,j)=>S(l=>m[k][l]*L[l][i][j])),
  P=U((a,k,i,j)=>S(l=>dm[a][k][l]*L[l][i][j]+m[k][l]*(dd(a,i,l,j)+dd(a,j,l,i)-dd(a,l,i,j))/2)),
  R=U((k,i,j,l)=>P[i][k][j][l]-P[j][k][i][l]+S(q=>B[k][i][q]*B[q][j][l]-B[k][j][q]*B[q][i][l])),
  C=M((j,l)=>S(i=>R[i][i][j][l])),sc=S(i=>S(j=>m[i][j]*C[i][j])),
  F=M((a,i)=>D(a,i)+(!a&&i===1?b:0)),
  G=M((a,c)=>S(i=>S(j=>F[a][i]*F[c][j]*(C[i][j]-sc*g[i][j]/2)))),
  acc=s=>{const v=[1,b+s,0,0],a=V(k=>D(k,1)*dot(d,v)+S(i=>S(j=>v[i]*v[j]*B[k][i][j])));a[1]-=b*a[0];return a};
 return {G,R,acc};
}
let err=0,check=(a,b)=>{err=max(err,abs(a-b))};
const form=(G,v)=>dot(v,G.map(row=>dot(row,v)));
for(let z=0;z<31;z++){
 const b=z/8-1,d=V(i=>(3*i+7*z)%13-6),H=M((i,j)=>(i+j+i*j+z)%11-5),{G,acc}=geo(b,d,H);
 check(G[0][0],-(d[2]**2+d[3]**2)/4);
 for(const s of [-1,1]){
  check(form(G,[1,s,0,0]),s*(H[2][2]+H[3][3])-d[2]**2-d[3]**2);
  acc(s).forEach((a,i)=>check(a,i===0?d[1]:s*d[i]));
 }
}
const flat=geo(3,[-5,0,0,0],M((i,j)=>!i&&!j?9:0));
out('flat max, jet error',max(...flat.R.flat(3).map(abs)),err);
const mid=(n,f)=>sum(vec(n,i=>f((i+.5)/n)))/n;
function avg(f){const wt=x=>exp(-1/(1-x*x));return mid(2048,x=>wt(x)*(f(x)+f(-x))/2)/mid(2048,wt)}
// Inclusion-exclusion for four uniforms (differentiate cumulative j times).
const ker=(x,j)=>avg(t=>sum([1,-4,6,-4,1].map((a,i)=>a*max(0,x-t+4-2*i)**(4-j)))/[384,96,32][j]);
const m=ker(0,1),A=20*m,h=8*m,Dloc=749568*4672*3520;
out('moment and kernel',avg(x=>x*x),m,1-8*avg(x=>x*x)+5*avg(x=>x**4));
const rad=(y,c,w,wp,chi,cp,cpp)=>{
 const e=[0,c,sqrt(1-c*c),0];
 return geo(w*chi,V(i=>!i?wp*chi:w*cp*e[i]),M((i,j)=>i&&j?w*((cpp-cp/y)*e[i]*e[j]+cp/y*D(i,j)):wp*cp*e[i+j]));
};
const axis=rad(2.5,-1,2,0,.5,-A/2,0).G;
out('axial f,p,oblique',axis[0][1],axis[2][2],form(axis,[1,h/A**2,sqrt(1-(h/A**2)**2),0]));
let low=Infinity;err=0;
for(let i=-10;i<=10;i++){
 const c=i/10,{G,R}=rad(2.5,c,2,0,.5,-A/2,0);
 for(let j=-10;j<=10;j++)for(let q=0;q<=16;q++){
  const t=j/10,v=[1,t,sqrt(1-t*t)*cos(q*PI/16),sqrt(1-t*t)*sin(q*PI/16)],l=c*t+sqrt(1-c*c)*v[2];
  const a=form(G,v);low=min(low,a);
  check(a+A*A+h,A*A*(l*l+(1-c*c)*v[3]**2/2)+h*((1-t)*(2+t-c*l)-c*c));
 }
 // g(R(Z,n)Z,D0) = -R^0(Z,n)Z. Two orthogonal tangents average the quadratic.
 const Z=[0,-sqrt(1-c*c),c,0];check(-(S(k=>S(l=>Z[k]*Z[l]*R[0][k][1][l]))+R[0][3][1][3])/2,h*(1+c*c)/4);
}
out('sphere sample, sphere/C errors',low,err);
for(const y of [2.4,2.5,2.6]){
 const x=10*(2.5-y),chi=ker(x,0),cp=-10*ker(x,1),cpp=100*ker(x,2),
 G=rad(y,0,2,0,chi,cp,cpp).G,L=rad(y,-1,1,3,chi,cp,cpp).G;
 out('y,chi,G00,-G++,ratio error',y,chi,G[0][0],-form(G,[1,1,0,0]),L[2][2]/L[0][1]-y*(3-cp-chi*cpp/cp));
}
out('line,central,off-centre floors',2*32*log(13/12)*1e32/(26*3*Dloc),(400*(115/384)**2+8*115/384)*1e32/Dloc,461e32/(9*Dloc));
// Relaxation with y=sqrt(h_o+t); integrate using dz/dy in absolute value.
function gap(N){
 const J=14.226877,u=1/12,r=1+u;
 function pair(t){const a=sqrt(t),b=sqrt(u+t),I=f=>(b-a)*mid(N,x=>{const y=a+(b-a)*x;return f(y)*r/(1+y*y-t)**2});
 return [I(y=>y*y)+23*a/24,I(y=>1)+23/(24*a)]}
 let lo=0,hi=1;
 for(let n=0;n<66;n++){let t=(lo+hi)/2,[a,b]=pair(t);if(a*b>J/6)lo=t;else hi=t}
 const t=hi,a=pair(t)[0],mu=J*sqrt(t)/a;
 out('outer V,t,mu,3 alternatives',2*(a*a/J-t/6),t,mu,t/240,u*mu/9600,11/(84*(5184*J/mu+36/t)));
}
gap(384);gap(3072);
// Unit-time derivatives near turn-on, evaluate forward G with chi at y=2.4 and 2.6.
for(const s of [1/64,1/128,1/256]){
 const w=2*ker(-5+32*s,0),wp=64*ker(-5+32*s,1),wpp=2048*ker(-5+32*s,2);
 out('s, w, 4w/(sw1), 3w1/(sw2), G++/w',s,w,4*w/(s*wp),3*wp/(s*wpp),...[1,-1].map(x=>form(rad(2.5-x/10,0,w,wp,ker(x,0),-10*ker(x,1),100*ker(x,2)).G,[1,1,0,0])/w));
}
// General-direction reduction, including off-plateau jets; DEC square and witness moments.
err=0;
for(let z=0;z<39;z++){
 const b=sin(z),d=V(i=>cos(2*z+i)),H=M((i,j)=>sin(i*j+i+j+5*z)),G=geo(b,d,H).G,
  a=[0,...d.slice(1)],Y=V(i=>i?H[0][i]+b*H[1][i]:0),Q=V(i=>i?H[1][i]:0);
 for(let j=0;j<27;j++){
  const t=cos(j),v=[0,t,sin(j)*cos(z),sin(j)*sin(z)],l=dot(v,a);
  check(form(G,[1,...v.slice(1)]),t*dot(v,Y)-Y[1]+t*(H[1][1]+H[2][2]+H[3][3])-dot(v,Q)+a[1]*t*l+(l*l-(1+t*t)*dot(a,a)-a[1]**2)/2);
 }
}
for(let j=-20;j<=20;j++){
 const p=j/4,b=abs(p),d=b<=1?1:(b*b+1)/(2*b),q=Math.sign(p)*max(0,b-d),
  C=M((i,k)=>i===k?(i<2?d:q):i+k===1?-1:0);
 for(let i=0;i<4;i++)for(let k=0;k<4;k++)check(S(l=>C[i][l]*(l?1:-1)*C[l][k]),D(i,k)*(i?1:-1)*(d*d-1));
}
out('general contraction/DEC errors, second recurrence',err,avg(x=>3*x*x-12*x**4+7*x**6));
const m2=7/41,xx=10*(23-3*m2)/96,yy=100*(15-9*m2)/96;
out('additional F and budget tests',4*xx*xx+2*yy+5*xx/6,(4*xx*xx+2*yy+5*xx/6)*1e32/Dloc);
~~~

Observed output:

~~~text
flat max, jet error 0 0
moment and kernel 0.1581136363 0.3163002718 -1.609823386e-15
axial f,p,oblique -2.530402175 -40.01834478 -40.17834478
sphere sample, sphere/C errors -42.54874696 4.263256415e-14
y,chi,G00,-G++,ratio error 2.4 0.7875404593 -5.50570006 52.26352191 -1.110223025e-15
y,chi,G00,-G++,ratio error 2.5 0.5 -10.0045862 42.54874696 1.776356839e-14
y,chi,G00,-G++,ratio error 2.6 0.2124595407 -5.50570006 -4.457628449 3.552713679e-15
line,central,off-centre floors 532783304900000000 310464976800000000000 415529518400000000000
outer V,t,mu,3 alternatives 0.00001429699012 0.0000272557305 5.75911435 1.135655438e-7 0.00004999231206 9.819248833e-8
outer V,t,mu,3 alternatives 0.00001429702576 0.00002725579862 5.75911436 1.135658276e-7 0.00004999231215 9.819273136e-8
s, w, 4w/(sw1), 3w1/(sw2), G++/w 0.015625 0.000001044098708 0.5289423062 0.4735897728 -15.12036658 13.2402086
s, w, 4w/(sw1), 3w1/(sw2), G++/w 0.0078125 3.386825264e-9 0.4395058823 0.3850974459 -15.12036085 13.24021433
s, w, 4w/(sw1), 3w1/(sw2), G++/w 0.00390625 2.718442168e-12 0.341853337 0.2917408876 -15.12036084 13.24021434
general contraction/DEC errors, second recurrence 1.776356839e-15 6.750691284e-17
additional F and budget tests 51.94969099 421430956000000000000
~~~
