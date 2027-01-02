<!-- review: physics 19b095d4fe382ff254f36e9454cac3b1197b28de111d770cdec373ac8148b5ee -->
# Complete flat Friedmann charts v11 — independent physics review

**FlatPhysicsXI · GPT-6.3 Astra · agent assessment, not peer review. Verdict: retain the scoped mathematical results and conditional scalar comparison; hold submission.** No formal verification here. Require independent pinned replay and a human QFT-on-curved-spacetime specialist before submission.

**Abstract.** I reviewed [D](flat-frw-rigidity.md) at the marker digest: smooth positive scale on the whole cosmic axis, full Euclidean slices, a null geodesic affine-complete both ways **in that chart**, global residual NEC, unreduced local law (1), no added radiation. I support the recorded $9/11$ cutoff and the analytical $837/404<c_{\rm flat}<2.47975$. Strict III has $\inf F=-.76230742$ and shorter-length $D_2>1.14$. The equal-coefficient cubic under both $.1$ variation cuts costs at least $16546.70754$; smooth canonical fields cannot attain the minimum. At the strict example's cost $16552.5552$, I find **$-\alpha\mathcal V_{\phi\phi}>31256$** at a specified interior event, much larger than the magnitude at half fraction. Neither small Planck curvature by replication nor slow normalized rates establish a controlled branch. Only the static chart passes all original premises and both kinds of cuts.

**Evidence.** SHA-256 checked: [v10](https://github.com/benbromhead/alcubierre_metric/blob/94c55fc2cbf28efdc62e7321406ec9a2420258dc/research/papers/flat-frw-rigidity.md) a401752f5d10dfa0b28bfa941556a519bd8c61428ca7c030a6cca7db41b91095 (also original tree); [18](flat-frw-rigidity.review18.md) 81cc966ec34e378ea620c1db873dcad7cb2817322943968c62f4ec3a3292e412, [19](flat-frw-rigidity.review19.md) 0065eda4decb8a61df447917d4c8f943b6118490ed752b4fc14d51a5f022d4fe. I used [S](../../logs/002-six-draft-review.md) 4003a69e8c58, [R](../../logs/003-review-requests.md) f7b883ed0645, [closeout](../../logs/20270101T170003Z.md#flat-review) d5fc92bbbf6a and [.18y](../../logs/20270102T070003Z.md#L67-L88) 01a2eadcbc71. Numbered literature citations use [D's edition list](flat-frw-rigidity.md#6-comparison-and-primary-sources).

**Separately assessed, not D.** [J1, .18z/.1, R14v11E1](../../logs/20270102T080003Z.md#L1-L33) through last LF, 47f457b31a4b7cf4765fafa3948cec4836c2f35aa8bbf3d219a8aa7cf8ee22fc: **support $c_{\rm flat}>56/27$** analytically. [J2, .42z–aa, R14v11E2](../../logs/20270102T080003Z.md#L35-L50) through final period without LF, 915004e27eb483ddb3afe3586e3059586e67a809306c971212799abc10a80fad: **support the one-field asymptotic**. My multi-field results below are separate analytical candidates for independent checking, not journal claims, receipts or priority claims.

| Symbol | Meaning in this report |
|---|---|
| $a,t,H,R,A,B$ | scale, cosmic time, rate, scalar and mixed time and spatial Ricci eigenvalues |
| $G,S_{\rm cl},T^Q$ | Einstein total, residual, assigned model in that order; transfers reassign the last two |
| $\rho,N,f,F$ | residual density, density plus pressure, $1-\alpha R/3$, $f-2\beta H^2$ |
| $\ell,q_f,c_*,D_j^{(\gamma)},D_j$ | unit-momentum affine parameter, future conserved momentum, (4) supremum, normalized variation on length $\sqrt{\lvert\gamma\rvert}$, largest-length variation |
| $T,b,k,K,q,y,\xi,\zeta,n,t_m$ | budget variable, $1/(1+T)$, $\beta/(4\alpha)$, capped ratio, $2K-1$, $b/f$, normalized height and speed, $\xi/y$, clipped contact coordinate of (14a) |
| $P_m,B_m,S_m,g_m,D_m$ | nonlinear numerator polynomial, derivative factor, logarithmic slope, weight and cleared test in D §4.2 and J1 |
| $\tau,h,A_N,L_N,u,P,N_0$ | $t/\sqrt\alpha,\sqrt\alpha H$, cubic height, width, squared tanh, D's $P_N$, $\alpha N$; stars indicate contact |
| $z,\phi,V,m,\Delta,C$ | cubic angle, field, $\alpha\mathcal V$, supremum of negative one-field curvature, cost excess, J2 constant |
| $X,W,Y,J,\mathsf M,M$ | vector velocity, scaled gradient, drag-free velocity, squared norm of $Y$, prescribed Hessian, norm ceiling |
| $h_b,L,E,x,g,w$ | bounce inverse time, reference hatted pair, squared normalized rate, speed, reference residual sum divided by twice rate derivative |
| $\chi,K_A,\ell_P,n_s,n_M,n_v,\kappa$ | positive $\beta/\alpha$, its square root, Planck length, real scalar, Majorana and vector counts, full source-action coefficient |

## 1. Reduction, domains and force of the result

The cosmic orthonormal frame has $[e_0,e_i]=-He_i$ and only $\nabla_i e_j=H\delta_{ij}e_0,\nabla_i e_0=He_i$ nonzero. Including the bracket in curvature gives $A=3(\dot H+H^2),B=\dot H+3H^2,R=A+3B$. Hessian slots are $\ddot R,-H\dot R$; the third tensor's null sum is $(B-A)(A+B-2R/3)=4H^2\dot H$. The Schouten metric coefficient is $H^2/2$ by rank, not $B$. I recover
$$
 \rho/3=H^2-\beta H^4+\alpha(\dot H^2-6H^2\dot H-2H\ddot H),\qquad N=-2F\dot H-\ddot f+H\dot f.
$$
The attachment checks every slot, each conserved piece separately, including at zero rate. Differentiating $F$ instead of $f$ would test another law.

Nullity gives $a\,dt/ds_{\rm aff}=q_f$ and $d\ell=a\,dt$. One complete generator supplies two infinite common ends. Full Euclidean slices give achronality by integrating the strict timelike conformal-speed deficit, and Cauchy time by finite propagation on each compact time interval. A scale floor separately bounds **all** geodesic velocities by the spatial momenta and norm, hence continuation on finite parameter intervals. A short geodesic from inside to a boundary point in a convex normal neighborhood would contradict this in a proper smooth connected extension. These arguments cover the displayed complete witnesses, not arbitrary cuts. Exponential expansion loses the past length $1/h_b$ from zero at unit momentum. The full de Sitter hyperboloid preserves the tensors, gives linear ambient geodesic equations and finite chords shorter than the spherical cut $\pi$, but loses global flat slicing. Long chords on a compact quotient need not minimize: A has infinite past conformal duration. In [21] quarter-period duration instead suffices. A future observer fixing unit frequency at $t_0$ takes $q_f=a(t_0)$, multiplying the absorbed integral by $q_f$, not its square; divide by $8\pi G_N$ for physical inverse length cubed.

The whole-axis scalar and spatial inequalities give $12|\alpha|H^2,3|\beta|H^2\le c_*$ by reciprocal escape in one orientation. Thus $F\ge1-c_*$; at $9/11$ the overlap is between **tests**, before staticity. D (9) yields the reciprocal constants $1/20,11/36$. With nonnegative second coefficient weak $F\ge0$ propagates a zero of nonnegative $f$ by twice integrating the short-interval inequality; otherwise the form remains definite through equality. The half power at $(1,0)$ has $f=F=0$ everywhere. With positive first coefficient the rise proof only needs the signs on rises, but monotonicity of (13) needs global NEC. At zero first coefficient a nonincreasing clip around zero excludes either nonzero sign by the affine tails.

In §4.1, translated bump means bound the monotone primitive for bounded rate, and vanishing unit oscillation confines each end cluster set to a finite cubic level. Under nonnegative density with negative first and positive second coefficient, growth beyond $\beta H^2=1$ forces the outward quadratic speed barrier and a pole. For the unrestricted wedge, the positive-first argument needs only the density **limsup** on an eventually contracting tail; it does not assume density monotonicity across turns. With negative first coefficient a finite primitive gives the scale floor by integration by parts with square-integrable speed. In the divergent case the inner positive-component logarithms cancel at unit ratio, the positive energy loss controls fourth powers, and vanishing local cost contradicts the nonzero distributional acceleration. The two exponential affine bounds apply pointwise even if the alternatives switch. I see no hidden total-integral or bounded-rate premise. Together with the strict powers and A this supports exactly $\alpha=0$ or $\beta+9\alpha\le0$ for universal staticity under NEC, replacing equality on $\alpha$ by $\le0$ under WEC or DEC, **allowing zero residual**.

## 2. D §4.2 and J1

**R14v10E10; separately R14v11E1.** In both tests $n=\beta H^2/(Tb)$, so the numerator derivative adds $\beta H^2\dot H(1+3P_m+2nP_{m,n})$, no $\dot f$ or division at a stop. From $|\xi+\zeta|\le y$, $\xi\le Ky$ and $2\xi+\zeta=2k[(1+T)y-1]/T$ I get $0\le t_m\le\min(n,q)$ on the upper bands. Replacing $k$ by $K$ is a lower estimate only for nonnegative bracket; otherwise $y<b$. Thus $y\le(1+q)/(1+q+T(q-t_m))$. Clip the **product** $yt_m$ off the feasible set. Integrating the continuous slope gives the required positive $C^1$ weight; uncapped ratios do not enter the uniform bounds on it or its inverse.

The Schur complement decreases with $\zeta$ when $B_m>0$; the resulting lower estimate is concave in $y$ because the loss contains $y^2/(1-Tyt_m(1-P_m(q))/2)$. Its value at zero is two. I recomputed the other endpoint by Newton differences in three coordinates (attachment). All 24 minima, six minimizing indices and four low-branch endpoints agree. In particular **without** the J1 slope correction, the enlarged test at $q=t_m=n=.7,T=56/25$ is negative, not just a negative control. It is a failed test on relaxed data, not a geometric counterexample. The common strict margins persist slightly upward separately in each calculation. Bounded coefficients of the corrected expansion then turn coercivity into reciprocal blowup on either affine end unless the expansion vanishes, forcing $H=0$. No matching of slopes across constant coefficient ratios is needed. Nonpositive signs are covered by the primitive, clip or positive $F$ argument. Neither lower bound proves sharpness.

**Earlier limits.** Retain $9/7$ as intermediate, the two-jet obstruction and R14v10E1 as local constant-parameter limitations only; M2–3 and P2 show why these are not dynamical ceilings. For [E3](../../logs/20270101T170003Z.md#L78-L102) I obtain low phase $\ge.66453$, upper-band left $>.05158$ and junction endpoints $.18686375,.359375$. On the middle three closed intervals the contact gains are respectively $3-4q,(c/3)q(5-6q),4q-3$, each at least $.1$. The loss bounds there follow by $|\xi-q|\le2Y+d$, $|\zeta-1+q|\le7Y+2d$ and $|\beta H^2-cq/3|\le3Y+d$ in that note's notation. The extra mixed square costs at most $11T^2(2\epsilon d+\epsilon^2)/4$, below the stated allowance. The resulting uniform constant is $1/30000$ with coefficients $>1.1329,.5248$; both adjacent choices work at shared endpoints. I support that weaker increment. E4–9 are superseded, not needed as independent certificates. [FRW v11 lines 390–459](https://github.com/benbromhead/alcubierre_metric/blob/94c55fc2cbf28efdc62e7321406ec9a2420258dc/research/papers/frw-classification.md#L390-L459) 007069c10aa8 uses the corrected product clipping and $261/127$.

## 3. Prescribed sum and the slow cubic

**D 860–972.** The undivided third-order equation is regular. Two rate zeros alone even at zero load leave $\ddot H$ free. Three zeros select equilibrium for zero input, not NEC. Taking support before restricting to a half-axis would activate the wrong side of a one-sided smooth pulse. The local displacement kernel has positive velocity just above the diagonal. Hence after finite onset the outward rate and $-\rho/3$ start positive and cannot return to zero rate since there $-\rho/3=-\alpha\dot H^2$. Differentiating the half-primitive gives $N/2-3\alpha\dot H^2$; its lower cubic and upper integral bounds control the rate, speed and acceleration. The cluster set is connected on a finite quartic level, hence a point. The limiting outward rate $h_N$ has $\beta h_N^4-h_N^2>0$, so $c_*>3$, $\inf F<-1-4\alpha/\beta$, **not** necessarily at a tail. Late disjoint height-$j$, width-$j^{-4}$ bumps distinguish finite drive mass from finite second ratio. For nonzero input the residual integral is positive, the total $-2\int H^2dt/a<0$ at unit momentum and the model still more negative. Static or outward exponential ends suffice for absolute convergence.

For fixed compact shape the retarded linear response kernel is $(\cosh(t/\sqrt\alpha)-1)/2$; the growing coefficient per strength is the Laplace moment divided by four. The quadratic remainder costs order strength squared times $e^{2t/\sqrt\alpha}$ while the scaled strength is small. Taking the shifted compact limit first gives zero density and A's translated unstable arm; the late tail is bounded by twice the rate ceiling divided by the scale there. At $\chi=9/4$ this gives $-6/(5\sqrt\beta)$ at unit past frequency, since $a^{-1}=(1-\sqrt\beta H)^{2/3}$. The half-height event is shifted by $-\sqrt\alpha\log(\sqrt\beta C_N)$ with $C_N$ the growing coefficient per strength; unit frequency there adds the factor $2^{2/3}$. Neither arbitrary shape changes nor fixed-law instability follows. A smooth autonomous canonical field at rest throughout a static interval cannot launch the pulse.

**R14v10M1, P1, E2.** The [corrected source](https://github.com/benbromhead/alcubierre_metric/blob/8d01b5e1e2809037f814f32c28c4a936a0f4581f/research/papers/frw-classification.review20.md#L62-L74) cf12b561ea4d now includes line 62. Independently substituting $h=A_N\tanh^3(\tau/L_N)$ gives $N_0=6A_N(1-u)P/L_N^3$, nonzero at rest. The extrema of $\sqrt u(1-u)|1-2u|$ occur at the two interior quadratic roots or zeros, smaller root winning, and $(1-u)(1-9u+10u^2)$ has absolute maximum one at zero. Thus $D_1=L_*/(10L_N),D_2=8/L_N^2$. Neither controls $|\dddot H|/|\dot H|$ at zero. The rational width enclosure, opposite signs and slope bounds, and strict tangent margin in the attachment agree. $P_{uu}>32000$ on the indicated box by square completion. At its interior contact $P/L_N^2$ increases strictly with height and decreases strictly with width, so even arbitrarily large widths cannot rescue a smaller height. With $A_N L_N\ge3$ the end values $12A_N^2,1-6A_N^2$ give the cost and coupling infimum. The minimum is in $(16546.70754520,16546.70754523)$.

At strict positivity $d\phi/dz=\sqrt{6A_N P/L_N}$ has a positive floor and $V=\alpha\rho-N_0/2$ extends smoothly by inversion, strictly negative. At contact every canonical velocity vanishes, requiring $N_0'''+9h N_0''=0$ by the field equations (primes in $\tau$ hereafter). Instead $P_{uuu}>0$ and $1-5u_*>0$ make the displayed defect strictly positive. This rules out attainment by **any finite smooth homogeneous autonomous canonical collection**, not other residuals.

**R14v11P1 · strengthen the physical warning (not an error in the half-fraction sample).** At $(37.14,18.571)$ take $u=.0110229198958334$ rather than $.5$. My exact substitution gives
$$
 31256.95943\le -V_{\phi\phi}<31256.95944,
$$
versus $8.86662$ approximately at $.5$. These are probes, not extrema. Thus with equal unshifted scalar coefficients, even $n_s=20{,}000{,}000$ gives $\ell_P^2\sup R<1$ but $-\ell_P^2\mathcal V_{\phi\phi}>1.76$ there; the residual field is not counted. Include this near-contact scale before any physical application. A large negative curvature at a point is **not** a coupled instability calculation.

## 4. J2 only and a separate test with multiple fields

**R14v11E2.** Testing $P/L_N^2$ at $u_*$ first at any larger fixed width, then by its nonzero partial derivatives, forces $0\le L_N-L_*=O(A_N-A_*)$. At the unique nearby minimum $u_c$ write $\epsilon^2=P(u_c)>0$. Then $\epsilon^2\le(P_{A_N}^*+o(1))(A_N-A_*)$, asymptotic equality for fixed $L_*$. There $N_0'/N_0$ stays bounded and $N_0''/N_0=(u')^2P_{uu}/\epsilon^2+O(1)$. Since $\Delta\sim24A_*(A_N-A_*)$, the lower constraint is J2's $C$. Conversely along fixed width the mixed log-derivative terms in $-V_{\phi\phi}$ are bounded above by $9h^2/4$ by completing the square. Away from contact all terms stay bounded, even at one since $u',u''=O(1-u)$. Along every sequence tending to contact, $P\ge\epsilon^2$ and the numerator of the singular term tends to $(u'_*)^2P_{uu}^*/2$. This proves the upper limit for the supremum, not just a lower probe. Thus $\liminf\Delta m=C$ and the least excess in the infimum sense with $m\le M$ is asymptotic to $C/M$: take $(1+\delta)C/M$ on the fixed-width path, then send $\delta$ down to zero. My independent bisection gives $C\simeq34114.35398$ and reproduces the three approach values, numerical only.

**R14v11P2 · do not generalize that penalty to a Hessian lower bound for several fields.** I get the following stronger distinction outside D and J2. On every sufficiently near-minimal strict profile one can realize the same residual by **three** smooth autonomous canonical fields with **positive definite potential Hessian along the entire trajectory**. No uniform upper bound on it is implied.

Write $z=\arcsin(\tanh(\tau/L_N))$, $z'=\cos z/L_N$. Let $b_\phi(z)=\sqrt{6A_N P(\sin^2 z)/L_N}$ and prescribe $\phi_z=b_\phi e$ for a smooth unit vector $e(z)$ with last component positive and bounded away from zero. Use $X=\phi'$, $W=-X'-3hX$, $V_0=\alpha\rho-N_0/2$. Then $|X|^2=N_0$, $V_{0,z}=W\cdot\phi_z$ by conservation. These are smooth angular expressions through the endpoints and extend to the real axis by trigonometric substitution; the last identity continues by continuity and the same polynomial conservation identity. For $w_\phi=W_z/b_\phi$,
$$
 e\cdot w_\phi=V_{\phi\phi}^{\rm single}+|e'|^2,
$$
by differentiating $W$ and using $e\cdot e''=-|e'|^2$. Choose $e=(\cos(\omega z),\sin(\omega z),1)/\sqrt2$. The added term is $\omega^2\cos^2 z/(2L_N^2)$. The single-field value tends to $3A_N/L_N-1/L_N^2>0$ at both ends; elsewhere on the remaining compact interval a sufficiently large finite $\omega$ makes the sum positive. Then $\mathsf M=w_\phi w_\phi^T/(e\cdot w_\phi)+I-ee^T$ is positive definite and $\mathsf M e=w_\phi$.

For clarity, any smooth symmetric completion with that last identity is realizable. The last field coordinate increases onto the real line because its angular derivative has a positive floor. For arbitrary field value $p$ solve $p_{\rm last}=\phi_{\rm last}(z)$, put $d=p-\phi(z)$, and use
$$V(p)=V_0(z)+W(z)\cdot d+\tfrac12 d^T\mathsf M(z)d.$$
On the graph the gradient is $W$ by the first compatibility identity. The Hessian agrees on last-coordinate-zero vectors by construction, and on the tangent by differentiation of the gradient. These span, proving equality. Only the Hessian **on** the orbit is claimed positive, not global convexity, stability or a fixed potential common to the profiles.

**R14v11P3 · different price for an absolute Hessian cap.** For arbitrary finite canonical collections, if $\|\nabla^2 V\|_{\rm op}\le M$ on the orbit, the infimal excess is of order $M^{-2}$ as $M\to\infty$, up to positive constant factors. Here is my argument, independent of any assumed bound on third potential derivatives.

* Lower: let $Y=a^{3/2}X$ and $J=|Y|^2=a^3N_0$. The differentiated equations give $Y''=[(9h^2/4-3h'/2)I-\nabla^2 V]Y$. At the limiting positive-time contact $J'''=a^3(N_0'''+9hN_0'')>0$. On a fixed small neighborhood it stays uniformly positive for nearby profiles. On the subinterval of radius $\epsilon$ about the time of $u_c$, $J=O(\epsilon^2)$ by Taylor bounds on $P$. Thus $|Y''|=O((1+M)\epsilon)$. If $(1+M)\epsilon\ge1$ the needed bound already holds. Otherwise $|Y'|=O(1)$ from $J''=2|Y'|^2+2Y\cdot Y''$. The variation between endpoints of $|Y'|^2$ is $O((1+M)\epsilon^2)$ by integration, as is the endpoint difference of $Y\cdot Y''$ directly. But $J''$ increases by at least a constant times $\epsilon$. Thus $(1+M)\epsilon$ is bounded below, uniformly in the number of fields. Use $\epsilon^2=O(\Delta)$.
* Upper: at fixed $L_*$ factor $P=\epsilon^2+(u-u_c)^2Q_c(u)$. The Taylor remainder polynomial $Q_c$ has a uniform positive floor by strict convexity and bounded derivatives. Take **two** components $\phi_z=\sqrt{6A_N/L_N}\,((u-u_c)\sqrt{Q_c},\epsilon)$. Their angular derivatives through third order are uniformly bounded, so $W_z$ is bounded, $|w_\phi|=O(1/\epsilon)$. Use the same graph with $e=\phi_z/b_\phi$ and $\mathsf M=w_\phi e^T+e w_\phi^T-(e\cdot w_\phi)ee^T$. Its norm is at most $3|w_\phi|$. Since $\epsilon^2$ is comparable to $\Delta$ at fixed width this gives the matching order. Neither construction passes through $\epsilon=0$.

## 5. Sign and joint-regime audit

Global NEC/WEC/DEC/SEC bits: 0 means failure somewhere, ? not entailed. Test each isotropic tensor's own sum, density, twice density minus sum, and three sums minus twice density with the appropriate NEC prerequisite. A single rise defeats both total and model NEC when the residual satisfies NEC.

| Case | $G$ | $S_{\rm cl}$ | $T^Q$ |
|---|---|---|---|
| Constant, zero input |1111|1111|1111|
| Positive example exponential and its continuation |1110|1110|1110|
| Zero-pair exponential |1110|1110|1111|
| Half exception, minimizing or DEC powers, same-rate pair, positive vacuum residual, polynomial flows including allowed transfers |0000|1110|0000|
| Positive-first strict converse powers, $\beta h_\infty^2\le1$ / above |0000|1110 / 1000|0000|
| Negative-first strict powers; nonzero prescribed input including all cubic cases |0000|1001|0000|
| Expanding A; unit radiation power through complete transfer |0000|1111|0000|
| Zero-pair unit power |0000|0000|1111|
| Small half power after sufficient negative transfer |0000|1110|0000|
| Compact [21], either assignment |0000|0000|0000|
| Round examples and nonhomogeneous cuts / their natural pulse continuations |0000|1110 / 0000|0000|
| Residual NEC alone |????|1???|????|

Unspecified state's codes are ????; radiation alone is 1111 for nonnegative coefficient, 0000 otherwise. Before transfer on the small half power the residual is 0000. Its model requires $\alpha\le0,2\alpha+\beta\le0$ for NEC; given this WEC and DEC each require and suffice with $\beta\ge0$, SEC with $\beta\le0$. A positive transfer breaks NEC at any original zero and cannot undo rigidity. The negative half-power repair needs both endpoints of the affine sign test; at maximum hatted magnitude $.001$ it achieves $c_*\le.003,\inf F\ge.9985,D_1\le4\sqrt{.001}/(3\sqrt3),D_2\le.002$ **under a changed law**. The unit zero-pair power cannot be repaired by finite negative radiation because $a^4\dot H$ diverges. In [21] the direct term is positive, the vector enthalpy negative; $1-\vartheta^3\le6e^{-z}$ gives the $45/128$ comparison, so the model still fails at squared fraction one half and the residual at the waist.

* Powers: endpoint pairs $(\dot H,H^2)/h_b^2=(\nu,0),(0,\nu^2)$ determine all products and $\inf F$; the largest-length ratios are $4\sqrt{d_b}/(3\sqrt3),2d_b$ for $d_b=h_b^2\max(|\alpha|,|\beta|)$. Minimum cost $8/3$ only within powers, $\inf F=-8(1+\delta_b)/9$ through $\delta_b=5/24$. Smooth scalar velocity reverses. The half exception costs $3,\inf F=0$ and the unit radiation example $6,-3$. The same limiting rate and vacuum component at $(.4,.9)$ in end units leave a $.9/a^4$ density difference, not the same matter. The exponential at $(.05,.05)$ passes $(.6,.7,0,0)$ but loses an affine end.
* Polynomial flows: $w=-(\rho/h_b^2)_x/3$ at reference scale. Original, I, II have reference $(c_*,\inf F)$ in $((2.4929,2.493),-.753125)$, $(2.489523609375,-.751371875)$, $(2.4842169,-.77436)$. Rescale cost and $1-\inf F$ together. Their shorter-length $D_2$ tests exceed 1.15 throughout the stated scales. The $6.17$ recipe has $(5.3946,1-4L-2E)$ and larger-length $D_2>4.6$, not an existence threshold. For [III data](https://github.com/benbromhead/alcubierre_metric/blob/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md#L392-L400) e5e22e0da114 the attachment proves strict residual and amplitude slack and that the scalar probe at $.8775$ beats the temporal maximum, **not** that the probe maximizes it. The scalar dominates original and strict III, time dominates I and II. Strict III has $D_2^{(\alpha)}=1.14429136389127987284$, $D_2>2.6466$, and $\inf F=-.76230742$. Its scale is not a common rescaling of the older pair.
* At fixed speed I–III allow up to $\min(3P_b w_\lambda J_r/2)$ in D's symbols. The sufficient ceilings vary with scale; $.075$ ppm for strict III is below saturation. [Lines 821–841](https://github.com/benbromhead/alcubierre_metric/blob/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md#L821-L841) reach the evaluated turn test, with positive defects on cells 3429329 and 3429325 respectively. The common-velocity-zero identity above applies to both; I did not independently re-isolate all roots. The original has no positive allowance; no smooth endpoint assertion for the $1.9$ speed at positive transfer. A reconstructed canonical field is not a barotrope with causal pressure slope.
* A: negative oscillator energy traps the orbit after every finite visit away from zero, and only the positive unit sink is invariant at zero dissipation. Its zero density then implies zero sum since the rate stays positive. First visits bound return speeds. For $K_A\le1.5$ comparison with $y_A(1-y_A)$ gives limiting $12/\chi,-1-4/\chi$; above that the focus crosses both limiting products and the unique minimum of $F$ precedes the first peak. The friction-retaining probe and speed-maximum argument give $D_1^{(\alpha)}>.154,D_2^{(\alpha)}\ge1/8$ ($>.33728,>.16448$ at unity), $D_j^{(\beta)}=K_A^j D_j^{(\alpha)}$. A short second ruler alone can pass, never both. At $9/4$ the costs are $16/3,-25/9$ and the two pairs $(2/(3\sqrt3),1/2),(1/\sqrt3,9/8)$. No extrapolation of large-ratio corrections to a finite optimum or arbitrary loads. Residual-input examples fail amplitude even if both rates pass.
* [Closed v8](https://github.com/benbromhead/alcubierre_metric/blob/cfa9410dc331dbd644a5ddff22689f9afc6d7258/research/papers/closed-frw-rigidity.md#L262-L304) 2a686e0c53ab uses a whole-axis strip, duration at most $\pi$, negative first coefficient and global signs; through $17/6$ with WEC or $51/2$ at $9/11$ with NEC the conclusion is cosine, not flat staticity. The five round examples lose flatness and exceed both cuts ($c_*>1.8$, first and second tests above $.24,.15$); the full sphere removes equatorial escape, not the energy failures. [A02](https://github.com/benbromhead/alcubierre_metric/blob/d7af7017230b3853bf8b12c3f1529dedd15433d2/research/papers/small-curvature.md#L522-L597) 9cdd61fdbdec and [mirror](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L389-L450) 5d399b55bdae lose homogeneity: proper open images, not proper maps; complete sheets, not all rays. Straight chords stay achronal, a conformal floor ensures ambient null completeness, but the transverse cubic decreases from $-1$ through argument two and the mirror excess is negative at first cosine zero. Their order-one wave ratios are not flat comoving $D_j$. No exclusion of other extensions.

## 6. Primary evidence and physical identification

These are comparisons to opened equations, not priority clearance. PDF pages unless journal pagination given.

* [1] pp. 9–11 (3.2),(3.4),(3.6–9); [2] pp. 7–9,11 (2.6–11),(2.16–19),(2.27–28); [12] p. 9 (2.13a,b), pp. 14–16 (4.1–6b) and following rejection of the divergent root. With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, absorb $8\pi G_N$. The Weyl-flat trace $\alpha\Box R-\beta E_4/2$ gives length squares
$$
 (\alpha,\beta)=\frac{G_N}{360\pi}(n_s+3n_M+\chi_{\rm vec}n_v,n_s+11n_M/2+62n_v)+(-96\pi G_N\kappa,0).
$$
  Majorana is half Dirac, vector $-18$ point/zeta or $+12$ dimensional. Inverse variation of the full Lorentzian source $+\kappa R^2$ gives $-\kappa H^{(1)}$ before stress factor $-2$. Compensate [12]'s opposite third tensor. Neither closed pole regularity nor a trace fixes flat radiation. An uncompensated finite shift changes the law.
* Nonempty counts force $\beta>0$. For scalars only $h_b^2G_N=360\pi E/n_s$ at reference, $h_b^2\Delta\alpha=L-E$. Vacuum two-thirds and unit radiation powers require shifts $-5/8,-1/2$ and scalar curvature peaks $(2160,4320)\pi/n_s$; exponential $216\pi/n_s$. III needs $170.113734\pi/n_s$ and $-.26823037$; without a shift, $26{,}823{,}037$ vectors with $2{,}117{,}276{,}906$ or $699{,}662{,}456$ scalars match by cross multiplication. The logistic ratio needs one vector plus 82 or 28 scalars in these examples. For unshifted scalar A, $\sup RG_N=4320\pi/n_s$, below one at 13572, and 4071505 suffices by the upper bounds for both **Planck** variation cuts. This leaves the growing mode on $\sqrt\alpha$, $c_*=12$, $\inf F=-5$ and coefficient-scale failures untouched. The canonical field and potential in physical units divide by $\sqrt{8\pi G_N}$ and $8\pi G_N$ respectively. Replication controls neither stress fluctuations nor higher-order error. [11] pp. 2–3 Condition 1 and before Lemma 1 concern **self-consistent total** stress well below Planck curvature, not any prescribed split.
* [23] pp. 3–7 (1–15),8–10 (18–23), Theorem 1(i–iii) and proof: at zero mass and conformal coupling, zero rescaled moments, $k_2=0,k_1=12(3c_3+c_4)+1/(480\pi^2)$, $k_3=1/(240\pi^2)$, $k_4=6/(8\pi G_N)$. Multiply (21) by $-2/(k_4a^2)$: $\alpha=k_1/k_4,\beta=k_3/(2k_4)$, $\kappa=-(3c_3+c_4)/6$. Impose the constraint initially; trace only preserves a radiation constant. Require $k_1\ne0$. Use two finite earlier switch times and vacuum **before** the switch, not the future endpoint printed on p. 10. This is direct prior interval existence and a state, not a global A theorem or a drive realization. [22] pp. 3–4 (2–9): (7) matches $\alpha=-6K_1,\beta=K_3$ and the $9/4$ geometry is prior. The doubled contraction in (4), powers in (6), and omitted additive factor on differentiating (8) for general shift prevent importing the whole prescription. [25] [v1 pp. 7–8 (15–18), Fig. 1](https://arxiv.org/pdf/2502.02281v1#page=7) uses a trace proportional to $e^{-4\sigma}$, not the cubic residual sum.
* [15] pp. 3,6,8,12 Definitions 1.1–2, Lemmas 2.1,2.3–4 and Propositions 3.1–2 support conformal transport on the causally convex slab (field/test weights one/three), not a stress prescription. [16] pp. 5–6,8–9,24–25 (6–7), Theorem 2.1 (18–23),(55),(57),(59),(62): for full squared spacelike separation the printed real pole is $-1/(2\pi^2s_g)$, not the flat mode value $1/(4\pi^2s_g)$. [19] p. 7 Definition 2 (5) and [17] pp. 14–15 (64–65),(69a),18–19 (88–89),(92–95),22 (118–119) use half separation squared; [17] uses $I=-H^{(1)}$ and selects closed reference modes. No identification of all finite terms. [14] accepted pp. 3–5,7–8 (1–2),(5–11),(21–23) removes total derivatives and gives twice the third tensor inside the four-dimensional bracket.
* [20] pp. 3–4 (3),(6–9),8–9 (60–64),(68),(70–71),11–12 (101),(107a),(109–111),17–18 (136a,b),(144): use $-iG^F$, the **plus** $2g v_1$ before trace elimination and $1/(8\pi^2)$ normalization. The expanded kinetic and $H^{(1)}$ terms require care with inverse variation signs. Trace $(\Box R-E_4/2)/(2880\pi^2)$ at the indicated finite choice. Only given the same subtraction, matching germs of the **state and metric**, conservation, trace and a vanishing flat vacuum does the auxiliary flat past force the radiation difference to vanish. Smooth nonnegative compact occupations away from zero add nonnegative radiation. No negative state or vector prescription follows. This agrees with [coefficient v9, 918–958](https://github.com/benbromhead/alcubierre_metric/blob/a5a6d5281c7703f93fdb845a95d96fad194870ba/research/papers/anomaly-classification.md#L918-L958) dcdfcf3be5ab.
* [3] pp. 14–15 (25–27) is a horizon expansion. For $\beta=0$, weight $-\log f$ cancels gradient squares at synthetic five. [4] pp. 2–4 (1.1), Definition 1.3, Theorem 1.6(i) and next paragraph, p. 16 (4.7), p. 20 before (5.4): the conformal proof invokes divergence of both $\int f\,d\ell$ ends despite the printed statement. [24] pp. 7,9–12 (2.8), Theorem 3.1(i), Lemma 3.4, (3.4),(3.8–11) uses ordinary null completeness, finite excess one and a line; take the ordinary weighted expansion as instructed, reversing the reciprocal sign on the reversed clock. The whole flat chart supplies these premises; a nonzero Euler term leaves uncontrolled sign. [5] p. 5 Theorem 1 (3.4–5) compares a joint liminf and existing **total** integral. [6] p. 11 §VI Theorem 1 requires convergence along the generator and in a transverse momentum-kernel direction at each time, not residual NEC.
* [7] pp. 2–3 (6–8),(15a) has opposite flat scalar sign and separate Hessian and matter conditions. [8] 1990 p. 3730 §§V–VI qualifies perturbative corrections with matter. 1992 pp. 1954,1957–58 (3–9),(30–39): use homogeneous (9) alone, $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. Static cylinder slots $-18,-6,3$ give middle $-2$ after dividing by three, not $-6$. One contraction leaves extra Ricci square in trace. The mixed lapse denominator in (39) is cubed; difference proportional to $(n_{\rm lap}-1)\dot n_{\rm lap}$ vanishes at unit first variation. Use cosh (38) not cosine (31). [9] v1 pp. 7,14–16 (2.3–6),(3.8),(3.12–14): reduction divides by speed and substitution would keep the minus. [10] scan pp. 438–441 (1–2), scales and (7) with following zero: opposite signature and $R-2A=6H^2$ give local $F$ with $\alpha=-1/M_S^2,\beta=1/H_S^2$; nonlocal response remains.
* [18] pp. 10–12 Case B (11–12),(18–24) already has the compact half power at exponent four and radius $2/h_b$. [21] 6101c055a3b7 pp. 2–3,5–6 (5),(8–11),(A1),(A3), supplement 37ad1888b6c7 pp. 2–4 (S1),(S5–6),(S9–14): antiperiodic compact fields with positive direct term, not Euclidean negative radiation. No entropy or composite-operator audit.
* **R14v10P3, S11a remain open in part.** I inspected the rendered lower [13] p. 2695 scan 2d27ae1a6216: the glyph is **$>$** in $(\beta/\alpha)>3$ (page scaled to height 4400, crop starting at 462,2770). The lower endpoint in (3.3) and symmetric exception are in Anderson's conventions. Fischetti–Hartle–Hu, Anderson I/II and [9] journal APS PDFs returned 401; Starobinsky 1980 DOI yielded no PDF. Originals unchecked; no priority or journal-version inference from notices or abstracts.

## 7. Static exports and request dispositions

**R1, S12b, S10.4, R14v6P5: static match only.** I retrieved [all five projects](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) anonymously. All 40 public texts matched local exports: Challenge.lean, src/Main.lean, src/Statements.lean, comparator.json, lakefile.toml, lake-manifest.json, lean-toolchain and receipts.json each. All 35 mapped hashes agree. Root statements up to proof delimiters agree ignoring whitespace and line comments. Challenge holes are specifications. Comparator Challenge/Main, Nanoda enabled, allowed Classical.choice, Quot.sound, propext, Lean v4.35.0. Records: accepted, exit 0, run-file config, matching sidecar flag and matching statement/solution hashes. P denotes paranoid.

| anec- project, Main line | Challenge / Main / receipt file SHA-256 prefixes | IDs |
|---|---|---|
| effective-coupling 1538 |1407629e2791 / c8a4109196d2 / 9d1376f55344|57,58P,60P|
| small-curvature 1422 |3d5bbc73cff9 / f66adb512774 / f1e06cf6d01d|79,91P|
| frw-rigidity-kernels 578 |7073ea57295c / 163415add80a / 142dff53681d|150,152P|
| wgh-mirror 4435 |080fc447c952 / b0a682bc5780 / c021c805e6ab|374,376P|
| small-u-line 10 |465d6d68836d / 01d7a81261c9 / fdc6c35963b3|345,346P|

All five resolved package lists agree: Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679 (input tag v4.35.0 versus commit request; retain warning), plausible dfa4f38190, LeanSearchClient d6b4c7be5b, importGraph a41f0e9a4d, proofwidgets df72b022e5, aesop 4a174c490d, Qq dce0ad79c4, batteries 66e469188f, Cli c24fe6078c. Shared Challenge 19–64,103–134,158–221 matches sign, smooth pullback, all 16 equations, existential conserved NEC residual and nowhere-zero complete tangent. MC additionally uses achronality and integrability. Effective 230–246,277–296: Schouten rank-one coefficient, nonnegative beta in clauses 3–4, only MC in 5, positive scalar and eventual signs in 8. Small 230–241,291–305 uses real eigenpairs, unrestricted equivalence then $9/11$. The scalar pair gives rise-only I and globally signed monotonicity in II, not end proofs. Mirror negates MC in the strict wedge, not a DEC or maximality claim. The line result needs comparison, coercivity and divergent weights.

**Order.** Finish epochs Dec 11 2026 21:20–28 then 22:34–57 UTC, scalar Dec 12 06:14/16. The [07:22 text](https://github.com/benbromhead/alcubierre_metric/blob/993b318494bd0dfc29cdbd22353eda5d8ad858e5/research/papers/frw-classification.md#L243) contains the scalar Challenge; all three pairs match the [09:11 backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs). I checked public revision texts in D §7 order: 8ad66b1d (1 then 2–3) → d1d02bde (no matching pair established) → 6115e189 (4–5) → 3b5a04e2 (6–7) → 4b1eb3f2 (8–9) → c80606bb (10–11, v6.1 not interrupted dde03a6e) → a16904c0 (12–13 at 979b7097) → 33e7cb84 (14–15) → ee15213f (16–17) → a401752f (18–19) → local D. No proof of public pre-proof freezing, independent execution, or release of D/J1/J2. Pre-backfill ordering, failed attempts, original checker builds and raw runs remain **internal-only, not publicly replayable as historical executions**.

| Inherited requests (R14 suffixes grouped) | Disposition within this remit |
|---|---|
| a,a.1,b,c,M1,P2,v3M2; S08a,.1,.4,.7; R19a,a.1,b | Addressed §§1,6. Keep full line and global signs. |
| M2,.1–3,P1,v3M1,v4M2,v5M1,P3; S08b–c,.2,.5 | Addressed §§1–2; no sharp or formal upgrade. |
| v3P1–3,v4P1–3,P5,M3,v5E2,E5–7,v8M2,v9P1 | Addressed §§1,5–6. Keep branch, peak, turn and assignment qualifications. |
| v4P4,a–c,M1,E1,v5E3; R19v4E1,R23v3E13–14; S08e,.8,S10d–e,.7–8 | Retain template, edition order and numbered primary locations. |
| v5M2,a–b,P2,v7E1–2,v8E2–6; R4,R6,S08d,.3 | Addressed §§1,5,7. [Track A v8](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md#L422-L431) dc0da7d800c5 lines 123–133,158,422–431,629,635–639,1231 separates MC and rigidity; shorter historical turn link not used alone. |
| v5P1,E1,E4,v6M1–3,P1–4,P2a,E1–7,v7M1,P1–4,E3–4,v8M1,P1–2,E1,v9M1,P2; R19v10M1–3,P1,P3 | Addressed §§1–6, including onset, earlier state theorem, zero data, normalization and A-only estimates. No uniform load extrapolation. |
| v10M1–3,P1–3,E1–10 | §§2–3,6. M1 locator repaired, P1 and E2 incorporated, E10 independently supported; earlier optional bounds superseded, not blanket approvals. P3 remains partial. |
| R2,R3,R5,S10b,.1,.6; R7,R9,S10a,.2,c,.3,.10 | Retain flat support in one classification, no separate workflow or propulsion claim. Numerical abstract and sign ledger adequate subject to P1. |
| S08.6,S10.9,S11a,.1,b,.1,.2,.2a–f,.3–4; R10v8P2,R19v7E2 | §6: source-specific comparison supported; missing editions open. |
| R19c–f, v5E5,v6E4–5,v7E1,v8M1,P1–2,E1–5; R23v4E7,v5E10,v6E1,E8–9,v7E9–13,v8E4–5,E7 | Flat interfaces only. Separate sibling requests, later editions and approvals not closed. |
| R8,S12a,c,S10.5 | Physics role only. Require distinct same-digest correctness assessment, clean replay and human specialist review of normalization, state, finite terms, branch choice, fluctuations and regime. **Hold.** |

## 8. Independent runnable calculation

Command: **node -** with the complete JavaScript block on stdin (Node v24.20.0, isolated via eval; no imports, repository code, network, proof jobs or external data). Observed output below. First block uses $T$ in 125ths, Newton differences and degree $(8,6,6)$ Bernstein conversion; rows are minimum index, cleared determinant, denominator, derivative factor and $1-p_m$. Second block uses decimal integers on a $10^{-30}$ grid; width signs, tangent and slope tests and mass truncations are integer arithmetic. Contact bisection, counts, $C$ and moving probes are numerical, not extremum certificates. Last block checks $G,H^{(1)}/6,H^{(3)}$ against density and sum slots on a unisolvent $(4,2,1,1)$ degree grid in rate and three successive derivatives. III uses the fixed ascending coefficients, common denominator, and dyadic Bernstein subdivision with binary reserve: floors for $P_b,-1-g_x,3+g_x,\rho/h_b^2-gw,w,2P_bw,2.47975-6L(g+2x)$; last two gaps check $\pm Lg_{\tau_b\tau_b}$ against its central magnitude with $\tau_b=h_b t$. No search for a speed or assertion about stability.

```js
{
const range=n=>Array.from({length:n},(_,i)=>i), F=n=>n?BigInt(n)*F(n-1):1n;
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
function frac(a,b){let g=gcd(a,b);return String(a/g)+'/'+String(b/g)}
// Convert samples at i/d to Bernstein ordinates times d!^2 by Newton differences.
function axis(a){
 const d=a.length-1, D=F(d), u=a.map(()=>0n);let b=[1n];
 for(let j=0;j<=d;++j){
  b.forEach((x,k)=>u[k]+=x*a[0]*(D/F(j)));
  a=a.slice(1).map((x,i)=>x-a[i]);
  b=[...b,0n].map((x,k)=>BigInt(d)*(b[k-1]??0n)-BigInt(j)*x);
 }
 return u.map((_,j)=>range(j+1).reduce((s,k)=>s+u[k]*F(j)/F(j-k)*F(d-k),0n))
}
const S=1440000n,G=300n*S*S,W0=125n*S*S*G;
function values(T,q,t,n,tilt){
 const r=q-5n*S/6n;
 const c=80n*S*S+60n*S*r-75n*r*r;
 const l=-60n*(S-r)+25n*q+(tilt?12n*(11n*S/20n-(q<4n*S/5n?q:4n*S/5n)):0n);
 const P=x=>c+x*(l-25n*x), b=G+3n*P(n)+2n*n*(l-50n*n);
 const p=G-P(q), A=n*(G-P(n)),C=t*p,Z=S+t-2n*n;
 const L=(125n*(S+q)+T*(q-t))*G*S,W=T*(S+q);
 return [2n*(2n*L-W*(A+Z*b))*(2n*L-W*C)-W*W*(A-C)**2n,
         2n*W0-T*q*p*S,b,p]
}
const scales=[4n*W0**2n,2n*W0,G,G];
for(const [T,cut,top,bot] of [[279n,75,12500n,3367n],[280n,80,3750n,1007n]]){
 const w=top*(375n*50n*2n-4n*T*31n),d=bot*375n*50n;
 const det=(x,y)=>frac(8n*x*y-4n*y*y-x*x,4n*y*y);
 console.log('low',det(2n*top,bot),det(w,d));
 const edges=[24,50,cut,100];
 for(let e=0;e<3;e++){
  const vals=range(441).map(i=>{
   const q=S*BigInt(8*edges[e]+Math.floor(i/49)*(edges[e+1]-edges[e]))/800n;
   const t=q*BigInt(Math.floor(i/7)%7)/6n,n=t+((S+q)/2n-t)*BigInt(i%7)/6n;
   return values(T,q,t,n,T===280n)
  });
  let index;
  const result=scales.map((s,j)=>{
   const a=vals.map(x=>x[j]);
   for(const [d,stride] of [[6,1],[6,7],[8,49]]){
    for(let i=0;i<a.length;i++)if(Math.floor(i/stride)%(d+1)===0){
     const line=range(d+1).map(k=>i+k*stride);axis(line.map(l=>a[l])).forEach((x,k)=>a[line[k]]=x)
    }
    s*=F(d)**2n;
   }
   const m=a.reduce((x,y)=>x<y?x:y),i=a.indexOf(m);
   if(!j)index=[Math.floor(i/49),Math.floor(i/7)%7,i%7].join(',');return frac(m,s)
  });console.log(index,...result)
 }
}
const q=7n*S/10n;console.log('old',frac(values(280n,q,q,q,false)[0],scales[0]));
}
{
const S=10n**30n, dec=x=>BigInt((x+'0'.repeat(32)).replace('.','').slice(0,30+x.indexOf('.')));
const f=(x,y)=>Number(x)/Number(y), sq=x=>x*x;
function last(a,b,test){while(b-a>1n){const x=(a+b)/2n;if(test(x))a=x;else b=x}return a}
const r=last(6n*S,7n*S,x=>sq(x)<41n*S*S),v=(9n*S-r)/20n;
const ls=x=>6400n*x*sq(S-x)*sq(S-2n*x);
const l=last(18n*S,19n*S,x=>sq(x)*S**3n<ls(v));
const L=dec('18.57003995666650'),a=dec('37.13343904669'),b=dec('37.13343904670'),z=dec('0.0110229198958334');
// v-1 to v+1 encloses the radical. Bound each factor separately.
console.log('width',sq(L)*S**3n<6400n*(v-1n)*sq(S-v-1n)*sq(S-2n*v-2n),
 sq(L+10n**16n)*S**3n>6400n*(v+1n)*sq(S-v+1n)*sq(S-2n*v+2n));
function data(A,B,u){
 const s=S*S,a=A*B,c=-(18n*s+B*B),d=20n*s+24n*a;
 const P=2n*S**8n+c*u*S**5n+d*u*u*S**4n-30n*a*u**3n*S**3n+2n*sq(a)*u**4n;
 const j=c*S**5n+2n*d*u*S**4n-90n*a*u*u*S**3n+8n*sq(a)*u**3n;
 const k=2n*d*S**4n-180n*a*u*S**3n+24n*sq(a*u);
 return [P,j,k] // units S^8,S^7,S^6
}
for(const [A,B] of [[a,L],[b,L+10n**16n],[dec('37.14'),dec('18.571')]]){
 const [p,j]=data(A,B,z);console.log('P,tangent (1e-16)',String(p*10n**16n/S**8n),
 String((64000n*p*S**6n-j*j)*10n**16n/(64000n*S**14n)))
}
const where=(A,B)=>last(dec('0.01102'),dec('0.01103'),x=>data(A,B,x)[1]<0n);
const ht=last(a,b,A=>data(A,l,where(A,l))[0]<0n),u=where(ht,l);
const dA=6n*l*u*u*(4n*S-5n*u)*S**3n+4n*ht*l*l*u**4n;
const C=f(48n*ht*u*sq(S-u)*data(ht,l,u)[2],l*l*dA*S);
console.log('contact',f(ht,S),f(l,S),f(u,S),f(12n*ht*ht,S*S),C.toFixed(5));
function mass(A,B,x){
 const [p,j,k]=data(A,B,x),t=S-x;
 const R=f((t*j-p)*S,t*p),U=f((t*k-2n*j)*S*S,t*p);
 const u=f(x,S),w=1-u,L=f(B,S);
 return 3*f(A,B)*u*w*(3+u*R)+w*(2*u*w*U+(1-3*u)*R-u*w*R*R)/(L*L)
}
for(const d of [3n,5n,8n]){const A=ht+S/10n**d; console.log('probe',(f(12n*(A-ht)*(A+ht),S*S)*mass(A,l,u)).toFixed(4))}
const A=dec('37.14'),B=dec('18.571'),x=where(A,B);
console.log('strict',f(x,S),mass(A,B,S/2n).toFixed(5),mass(A,B,z).toFixed(5),mass(A,B,x).toFixed(5));
console.log('counts',Math.ceil(360*Math.PI*12*37.14**2),Math.ceil(360*Math.PI*mass(A,B,z)));
for(const j of [20n,100n])console.log('old width',-mass(j**3n*S,j*S,S/2n));
// Exact mass, scaled by 10^5 then truncated toward zero. X=(1-u)P in grid units.
function exact(A,B,x){
 const [p,j,k]=data(A,B,x),t=S-x,X=t*p,Y=t*j-p,Z=t*k-2n*j;
 const w=3n*A*B*x*t*(3n*X+x*Y)*X+t*S*S*S*(2n*x*t*Z*X+(S-3n*x)*Y*X-x*t*Y*Y);
 return String(w*100000n/(S*S*B*B*X*X))
}
console.log('truncated',exact(A,B,z),exact(A,B,x),exact(A,B,S/2n));
console.log('cost',String(12n*a*a*10n**8n/(S*S)),String(12n*b*b*10n**8n/(S*S)));
for(const w of [dec('0.01102'),dec('0.01103')]){
 const J=(aa,bb,cc,dd)=>data(aa,bb,w)[1]+(bb*bb-dd*dd)*S**5n+90n*(aa*bb-cc*dd)*w*w*S**3n;
 console.log('slope e-5',String(J(a,L,b,L+10n**16n)*100000n/S**7n),String(J(b,L+10n**16n,a,L)*100000n/S**7n))
}
}
{
// Tensor and conservation in the cosmic tetrad. C is connection/H.
const r=[0,1,2,3],e=[-1,1,1,1],sum=f=>r.reduce((s,i)=>s+f(i),0);
const C=(k,i,j)=>+(i>0&&((j===0&&k===i)||(i===j&&k===0)));
const ok=b=>{if(!b)throw Error('disagreement')};
for(const H of [-2,-1,0,1,2])for(const v of [-1,0,1])for(const w of [0,1])for(const j of [0,1]){
 const M=(i,t)=>sum(k=>v*((k===0)*C(k,t,i)-(t===0)*C(k,k,i))+
 H*H*sum(l=>C(l,t,i)*C(k,k,l)-C(l,k,i)*C(k,t,l)-(C(l,k,t)-C(l,t,k))*C(k,l,i)));
 const trace=f=>sum(i=>e[i]*f(i,i)),R=trace(M),R1=6*(w+4*H*v),R2=6*(j+4*v*v+4*H*w);
 const Q=(i,t)=>sum(l=>e[l]*M(i,l)*M(l,t));
 const U=(i,t)=>(i===0&&t===0?R2:0)-H*C(0,i,t)*R1;
 const rho=[3*H*H,3*v*v-18*H*H*v-6*H*w,-3*H**4],N=[-2*v,12*v*v+6*H*w+2*j,4*H*H*v];
 const dr=[6*H*v,-36*H*v*v-18*H*H*w-6*H*j,-12*H**3*v];
 ok(dr.every((d,k)=>d+3*H*N[k]===0));
 for(const i of r)for(const t of r){const g=i===t?e[i]:0,b=M(i,t);
  const pieces=[b-g*R/2,(2*U(i,t)-2*g*trace(U)+g*R*R/2-2*R*b)/6,
    Q(i,t)-2*R*b/3-g*trace(Q)/2+g*R*R/4];
  ok(pieces.every((z,k)=>z===(i!==t?0:i?N[k]-rho[k]:rho[k])))
 }
}
console.log('component checks',60*16*3);
// Fixed rational speed III. All polynomials in ascending powers with common denominator S.
const S=10n**36n,L=[20430778n*10n**28n],E=[47253815n*10n**28n],x=[0n,S];
const p=[1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102].map(n=>BigInt(n)*10n**30n);
const plus=(...a)=>a.reduce((b,c)=>Array.from({length:Math.max(b.length,c.length)},(_,i)=>(b[i]??0n)+(c[i]??0n)));
const mul=(...a)=>a.map(x=>Array.isArray(x)?x:[BigInt(x)*S]).reduce((b,c)=>{
 const v=Array(b.length+c.length-1).fill(0n);b.forEach((t,i)=>c.forEach((u,j)=>v[i+j]+=t*u));
 return v.map(t=>{ok(t%S===0n);return t/S})
});
const der=a=>a.slice(1).map((z,i)=>z*BigInt(i+1));
const g=mul([S,-S],p),j=der(g),r3=plus(x,mul(-1,E,x,x),mul(L,g,plus(g,mul(-6,x),mul(-4,x,j))));
const n=mul(-1,der(r3)),s=mul(6,L,plus(g,mul(2,x))),M=mul(3,E,[g[0]])[0];
const lo=(a,b)=>a<b?a:b,fac=n=>n?BigInt(n)*fac(n-1):1n;
function floor(a,d){
 const m=a.length-1,R=1n<<BigInt(m*d),den=R*fac(m)*S;
 function split(v,h){if(!h)return v.reduce(lo);let A=[],B=[];
  while(v.length){A.push(v[0]);B.unshift(v.at(-1));v=v.slice(1).map((x,i)=>(x+v[i])>>1n)}
  return lo(split(A,h-1),split(B,h-1))}
 const v=a.map((_,i)=>R*a.slice(0,i+1).reduce((z,b,k)=>z+b*fac(m-k)*fac(i)/fac(i-k),0n));
 const f=split(v,d)*10n**10n;return String(f/den-(f%den<0n?1n:0n))
}
const ev=(a,b,c)=>a.reduce((z,t,k)=>z+t*b**BigInt(k)*c**BigInt(a.length-1-k),0n);
const pr=ev(s,351n,400n),d=400n**BigInt(s.length-1);
ok(pr>M*d&&pr*10n**8n>247974946n*S*d);
console.log('III floors e-10',...[p,plus([-S],mul(-1,j)),plus([3n*S],j),plus(mul(3,r3),mul(-1,g,n))].map(a=>floor(a,6)),
 floor(n,10),floor(mul(2,p,n),10),floor(plus([247975n*S/100000n],mul(-1,s)),10));
const d2=mul(2,L,g,plus(mul(g,j),mul(2,x,plus(mul(j,j),mul(g,der(j))))));
console.log('III D2 center and gap',Number(-d2[0])/Number(g[0]),floor(plus([-d2[0]],d2),6),floor(plus([-d2[0]],mul(-1,d2)),6));
}
```

```text
low 763311/11336689 763311/11336689
5,6,6 9721379690571/1600000000000000 4637/10000 56/1875 173/180
6,6,0 2526223/25600000000 75131/320000 331/960 2633/2880
0,6,0 489628727/409600000000 501/20000 479/768 629/720
low 28451/1014049 28451/1014049
8,6,6 4764174263/1440000000000 52013/112500 5123/75000 8641/9000
5,6,0 39739973207/65625000000000 5102/28125 1691/4800 3289/3600
8,6,0 54289/63281250 233/22500 379/600 3181/3600
old -4988140289/988769531250
width true true
P,tangent (1e-16) -1360 -1360
P,tangent (1e-16) 4025 4025
P,tangent (1e-16) 663097681978 662733500639
contact 37.13343904669251 18.5700399566665 0.011022919895833422 16546.70754521314 34114.35398
probe 34115.5630
probe 34114.3661
probe 34114.3540
strict 0.011021464230590366 8.86662 31256.95943 31283.39724
counts 18720499 35350789
old width -1799.8713219831668
old width -44999.99485009101
truncated 3125695943 3128339724 886662
cost 1654670754521 1654670754521
slope e-5 -9681 -9681
slope e-5 23476 23476
component checks 2880
III floors e-10 17492410000 6009290000 6793666194 15823855500 386 1767 5102
III D2 center and gap 1.14429136389128 0 13355973806
```
