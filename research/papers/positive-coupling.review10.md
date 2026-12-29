# A03 v6 · Physical-relevance review 10

<!-- review: physics 98cf6154de67b966e0fe285cef586981edb86e92a0b212f446fb4582ccc1f9cc -->

**Independent agent verdict: clarify the split, retain as a technical companion, hold submission.** I computed SHA-256 `98cf6154de67b966e0fe285cef586981edb86e92a0b212f446fb4582ccc1f9cc` on [these manuscript bytes](positive-coupling.md). The local-law result survives my tests. I did not consult another v6 review. This is neither human peer review nor a clean proof replay. Human review by a **quantum field theory on curved spacetime specialist** remains mandatory.

**Abstract.** The examples refute sufficiency of two positive curvature multipliers for an achronal **Einstein** average in a specified unreduced equation. For $10\le r\le28$ the three recipes have $.006575\le\inf F<.040$, joint amplitude $>1.8$ and variation ratios $>1.29,3.86$. One 12-scalar/one-vector trace match has $c\ell_P=1.9814$ and $R(0)\ell_P^2=113.13$ approximately. Neither the bridge down to 7, the varying family through arbitrarily large ratios, their static mirrors, nor a new external rate scan passes the simultaneous small-and-slow cuts. Both charts lose geodesics; the selected line survives both complete natural extensions. Only the full round extension is globally hyperbolic. Under a changed split the best additional radiation fraction on five rows is about 0.887534% of $\beta_c$: a smooth unforced canonical residual scalar approaches but cannot attain it. The threshold of 162248 scalars presupposes **one total unit** and a tuned subtraction. An assigned Maxwell contribution can reverse the sign of the residual-plus-field average without reversing either the total sign or pointwise NEC failure. This is not evidence of semiclassical control, stability, or preparation of a Maxwell state.

## 1. Findings on v6

- **R12v6P1 · §6.6, last paragraph — specify the coefficient, not its sign in isolation.** Put $\mathcal H=4WY+2(\ddot W-H\dot W)$. The box part of the residual null sum in (4) is $\alpha_c\mathcal H$; the model difference has null sum $-(\alpha_c-a_q)\mathcal H$. On the stated Maxwell example this is **$+59/31$ times the original residual box part**, not its negative. For 680, at $x=0,1/2$, the two pairs in $c^2$ units are $(-.123856,+.062486)$ and $(-.235726,+.118925)$; for 615, $(-.155255,+.071125)$ and $(-.295485,+.135368)$. If “negative of the residual box correction” means the opposite of the **change** in residual from $a_q$ to $\alpha_c$, it is correct; if it means the actual term of (4), it is wrong. Print the formula. Taking the coefficient of $A$ as directed still proves a sign change. **No change** to either average or the energy-condition conclusion.
- **R12v6P2 · §6.5 — primary source and physical status.** The paragraph states a correct conditional arithmetic test. Its only source link is a journal, and “one unit” alone doesn't identify a state or explain why the local law is the reference. Add the normalized lowest harmonic, the prescription and direct comparison [19, (59)–(63), (67), (69a), (79), (92)–(96), (119)–(121)] and [20, (6), (24), Theorem 3.1]. Keep it conditional. The primary source assumes closed slices, not this half-sphere as a self-contained field theory. No fundamental bound on a number of species follows. See §4 below.
- **R12v6P3 · Table 3 — incomplete range, not a counterexample to a displayed row.** The changed residual is classified on both sides of its ceiling; the enlarged term is only classified up to it. State what happens above it, or mark this range unclassified in the manuscript. In fact there are two different thresholds (§3). Also distinguish the separate signed curvature terms and the conditional tensor in §6.6 from an unknown state. The model can obey DEC only after the residual has lost even NEC on the finite rows.
- **R12v6P4 · scope of the comparison.** At fixed net coefficients, assigning a local curvature term to gravity rather than matter changes which tensor is tested. At fixed shape but different rates, even the reconstructed classical potentials need not agree. Avoid calling either comparison a change of state in one fixed matter theory. The new §6.6 largely does this; retain this qualification in any abstract or synthesis importing the external signs. The status of a compensated counterterm is distinct from a genuine action change and from adding radiation.

| Notation used below | Meaning |
|---|---|
| $G_{\rm N},\ell_P;G,T^Q,S_{\rm cl}$ | Newton constant, Planck length; Einstein total, specified model, residual $G-T^Q$, in gravitational units |
| $e,\xi,b_0;\alpha_c,\beta_c;\alpha,\beta$ | Normal sign, proper coordinate, warp $(-1,t,a)$ or $(+1,s,b)$; signed closed pair; actual pair $-e(\alpha_c,\beta_c)$ |
| $H,U,X,Y,W$ | $(\log b_0)_{,\xi},b_0^{-2},H^2+U,H_{,\xi}-U,Y+2X$ |
| $P,\mu,f,F; C_\star,S_X$ | Schouten tensor, metric weight, scalar and null multipliers; $2\beta_c+4\alpha_c,\sup X$ |
| $\eta,L,\ell,k,v$ | Conformal coordinate, width, physical affine parameter, null tangent, reciprocal scale |
| $c,u,B,r;K,q,x,z$ | Rate, $-\alpha_c c^2,\beta_c c^2,B/u$; profile constant, shape polynomial, $\tanh^2(c\xi),1-x$ |
| $\rho,p,N;\varphi,V$ | Closed residual density, pressure, sum (mirror data only); canonical field and potential |
| $\mathcal B,D_j$ | §4.5 amplitude and proper-normal global relative variation tests |
| $C_r,C_{r,\max},C_Q,\delta_*$ | Added radiation constant, residual ceiling, model NEC onset, ceiling divided by $\beta_c$ |
| $\theta,w,M_{\rm rad},P_{\rm den},D_{\rm rad},J_{\rm turn}$ | Pair weight, ppm weight, numerator and denominator of ppm ceiling, stationary numerator, turn test |
| $g_N,n_*,n_s,\alpha_{\rm KM},\lambda$ | $a^4N$, saturated null sum, scalar count, per-field unscaled coefficient of [19]'s $I$, full matter-action $R^2$ coefficient |
| $a_q,Q_q,\mathcal M,\mathcal H; a_1,b_1,d_1$ | Assigned box coefficient, field tensor, residual plus field, unit box response; normalized moments of $Y,XY,WY$ |

## 2. Tensor and domain audit

Use the curvature convention in (1), with the slice curvature $-e$. In an orthonormal adapted frame the normal-plane sectional curvature is $-e b_0''/b_0=-e(X+Y)$ and the tangential one is $(-e-e b_0'^2)/b_0^2=-eX$. These follow from $\Gamma^\xi_{ij}=-eH g_{ij}$ and $\Gamma^i_{\xi j}=H\delta^i_j$ plus the intrinsic slice curvature. Thus Ricci has normal entry $-3(X+Y)$ and slice multiplier $-e(3X+Y)$; $R=-6eW$. For any normal scalar the Hessian entries are its second derivative and slice multiplier $eH$ times the first derivative. Direct contraction gives
$$H^{(1)}_{\xi\xi}=-6HR'-18eYW,\qquad H^{(3)}_{\xi\xi}=3eX^2,\qquad S_{{\rm cl},\xi\xi}=\rho,\qquad S_{{\rm cl},ij}=-e p\,g_{ij}.$$
Here primes are in $\xi$. The null contraction is $N(k^\xi)^2$ on either sign. The code below builds the sectional contractions with both signatures, including the slice pressure, on 144 exact jets. This samples the algebra; the derivation and $X'=2HY$, $W'=Y'+4HY$ give the identities, including $\rho'+3HN=0$ without dividing by $H$. I also checked the cleared conservation polynomial at every finite endpoint.

The rank-one condition in (2) is pointwise and permits null or zero covectors. A difference of two such terms cannot have rank four, so $\mu$ is unique but its differentiability is not a hypothesis. The mixed Ricci base eigenvalue is $2\mu+R/6$, not $\mu$; squaring gives null factor $R-2(2\mu+R/6)$ and subtracting $2R/3$ gives $-4\mu$. Thus (3), including the **minus** Hessian, follows. $f'F'/F^2$ need not be a square and a boundary condition would still be needed. These are not criteria for graviton stability, a generic Lorentzian eigenvalue test, or a measured Newton constant.

**Closed.** The hemisphere conformal denominator is positive since $|\eta|<L/2<\pi/2$ and $Z_0>0$. The diagonal proof coordinates map to the chart through $y_i=\sinh\xi_i\prod_{j>i}\cosh\xi_j$, invertible starting with $i=3$; $\xi_1=\operatorname{arsinh}(\tan\eta)$ produces the same great circle. $d\ell=a^2d\eta=a\,dt$ covers both ends. Every segment has length $|\Delta\eta|<\pi$, exactly the **full** round distance. Even an absolutely continuous timelike competitor would need a smaller spatial length. $\int |G_{kk}|d\ell\le2\|Y\|_\infty L$ and the zero-end square in (13) give a strictly negative, not just finite, average. Other rays hit the omitted equator at finite affine distance, and diamonds can approach it. Completeness and Cauchy time belong to the full sphere: conserved spatial momentum and the warp floor bound every affine velocity; finite-time phase data stay in a compact set. The speed bound and compact slices give Cauchy slices. [14, Theorem 1] then gives $C^0$ inextendibility. Spatial homogeneity transports the signs; there is no failing NEC artificially cut off here.

**Mirror.** With the two coefficients reversed, $R$ and $\mu$ reverse and $f,F$ stay fixed. On the sector the image line is straight and null with $d\ell=b\,ds$. The diamond reaching $y=0$ differs from the incomplete null ray reaching $y=\infty$ in finite $\int dy/y^2$. Neither defect destroys the chosen line. On the universal cover, not periodic AdS, the optical map $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$ gives the same round-distance lower bound for every competitor, including ones leaving the patch. Fixed-$\eta$ diamonds still reach arbitrarily close to $\chi=\pi/2$. In fiber parameter $d\sigma=d\ell/b^2$ the ambient quadric equation is linear with constant signed squared speed $J_{\rm fib}$; its solutions lift globally. The normal energy equation bounds $ds/d\ell$ even for negative $J_{\rm fib}$, and the smooth normal equation continues. Thus all geodesics extend, excluding a proper connected same-dimensional $C^2$ extension by a short exiting normal-neighborhood segment. [14] does **not** give a $C^0$ conclusion here. No boundary state is fixed by this continuation.

**Half-floor.** For all cosmic time, a full round line forces $L\le\pi$. With $\alpha_c<0,C_\star>0$, $F\ge1/2$ excludes $C_\star X>1/2$ by orienting $H\ge0$ and propagating the strict excess to Riccati blow-up. The endpoint limits of $v$ are zero by bounded $v'$ and infinite time. The angle bound in (28)–(29) of the synthesis gives $C_\star\Xi\le6C_\star S_X\le3$. Global $N\ge0$ makes the primitive nondecreasing with derivative at least $4|\alpha_c|Y^2$. A negative value forces $v\dot W$ bounded below positively near the left end; integrating $(Y/v^4)'=(v\dot W)/v^6$ in conformal time over the initial length $v/(2\sqrt{S_X})$ forces $Y\to-\infty$ against the floor. Reflection excludes a positive value. Thus only the cosine remains. No endpoint smoothness assumption or extension to arbitrary chart or wall follows. As a simpler strict-smallness check on these hypotheses, $2\beta_c X=\beta_c[3(3X+Y)-3(X+Y)]/3\le4\mathcal B/3$; hence $F\ge1-5\mathcal B/3$. The .1 amplitude test alone would force the half-floor here, **not** the weaker $9/11$ test by this estimate.

## 3. Physical scales, reconstruction and energy tests

In $\hbar=c_{\rm light}=1$ units $\ell_P^2=G_{\rm N}$; physical stress is multiplied by $8\pi G_{\rm N}$. $\alpha,\beta,C_r$ are lengths squared. The trace is $\alpha\Box R-\beta E_4/2$; the real scalar, Dirac, Majorana, Maxwell pairs in $\ell_P^2/(360\pi)$ are $(1,1),(6,11),(3,11/2),(-18,62)$ or $(12,62)$ for Maxwell in the other scheme. With stress defined by $-2\delta/\delta g^{ab}$ divided by $\sqrt{-g}$, adding $+\lambda\int\sqrt{-g}R^2$ changes $\alpha$ by $-96\pi G_{\rm N}\lambda$. Thus $(12,0,1)$ in scalar/Dirac/vector counts gives $(-6,74)$ or $(24,74)$; $\lambda=1/(1152\pi^2)$ converts the latter. Neither realizes the mirror Euler sign. At $r=37/3$, $u=2044287/98150000$, $c^2\ell_P^2\simeq3.92602$, $a(0)/\ell_P\simeq.34319$. Copying the entire list and subtraction divides curvature in Planck units by the number of copies but does not reduce the active dimensionless corrections. No controlled large-species approximation is shown.

My exact checks use $x$ fixed when interpolating. $\mathcal B$ is the supremum of $\max(|\alpha R|,\max_i|\beta\lambda_i|)$ for mixed Ricci eigenvalues; $D_j=|\beta|^{j/2}\|\partial_\xi^jY\|_\infty/\|Y\|_\infty$, zero only for identically zero $Y$. They are global, not local ratios at zeros.

| Both signs | $\inf F$ | $\sup 2\beta_c X$ | $\mathcal B$ | $D_1$ | $D_2$ |
|---|---|---|---|---|---|
| 10–28 | $[.006575,.040)$ | $(1.069,1.20]$ | $(1.8,2.1]$ | $(1.29,1.40]$ | $(3.86,4.28]$ |
| 7–10 | $[.01,.09)$ | $(1.22,1.30]$ | $(2,2.3]$ | $(1.24,1.33]$ | $(3.76,4.15]$ |
| Varying | $u(9/5+57u/4)$ | at least $2B$ | at least $3B$ | $>26\sqrt B/11$ | $>108B/11$ |

The lower derivative witnesses are at $\tanh(c\xi)=13/50,0$ on the finite rows; $\|Y\|_\infty=Y(0)$ there. On the varying family divide by $u$ before bounding $Y$, use $2/5,0$, and note $B>1/2$. The sharper varying floor uses exact division by $u(1-x)$ after subtraction; I get the printed minimum of the 170 controls, strictly above $3/2$. Both ends approach the infimum, never reach it; $r\inf F\to.9$. Solving the positive quadratic root for $1/500$ gives $r_*\simeq455.016266$ for this family only. Together with the finite profiles this supplies the floor through that ratio on both signs, not a no-go above it. **Every** family fails each component of $(.1,.1,.01)$ and $(9/11,.1,.1)$, unchanged by radiation transfer or by reassigning a field. No conclusion about arbitrary small-and-slow systems.

Finite-row $\rho/c^2\ge3(1-B)\ge1.9446$, $N/c^2\ge z/200$ (bridge $z/500$), $N\le\rho$, $2\rho-N\ge3c^2$; there is no absolute scale-independent density floor. The varying checks give $0<N<\rho$ inside. With $\partial_\xi\varphi=\sqrt N$, $V=-e(\rho-N/2)$ realizes (4) or (15) without an exchange term. The derivative in $\sqrt z$ has a nonzero finite limit since $N/(c^2z)$ has a strictly positive analytic endpoint value. Conservation gives $V_{,\varphi\varphi}\to-2ec^2$. This is an individual reconstructed potential; the static negative curvature of the potential is not itself a stability analysis.

Global bits below are **NEC/WEC/DEC/SEC** in order. A zero means a failure somewhere, not everywhere.

| Tensor | Closed | Mirror |
|---|---|---|
| $G$, original $T^Q$, either nonzero signed curvature piece separately | 0000 | 0000 |
| Original residual or its scalar | 1110 | 1001 |
| Positive radiation alone | 1111 | not transferred |
| Changed residual at or below ceiling / above ceiling | 1110 / 0000 | not transferred |
| Enlarged finite-row model below $C_Q$ / at or above it | 0000 / 1110 | not transferred |
| Enlarged varying model for any finite positive transfer | 0000 | not transferred |
| $Q_q,\mathcal M,T^Q-Q_q$ in the two §6.6 Maxwell controls | 0000 each | not assigned |
| Unspecified independent state | ???? | ???? |

A negative total contraction and original residual NEC imply $T^Q_{kk}\le G_{kk}<0$ there, **not** a tensor norm bound. Both separate signed pieces change sign between 0 and $1/2$; for varying shapes test the fixed-shape response before substituting the family and dividing by $u$. The static slice observer sees $p$ and pressures $(\rho,-p,-p)$, hence WEC fails in the tails and SEC follows from $N\ge0,\rho-p\ge0$. Closed SEC fails at the positive-density, vanishing-null-sum tails.

For R12v6P3 let $d_Q=3X-\rho$, $n_Q=-2Y-N$. On finite rows $d_Q,2d_Q-n_Q>0$ and $a^4 n_Q$ is minimized at zero: the attachment checks the center comparison after removal of $x$, at both ends of each row. Consequently $C_Q=-3a(0)^4n_Q(0)/4$, $.472<C_Q/\beta_c<.642$ by affinity, far above the residual ceiling. Radiation has positive density, null sum and density-minus-pressure. It repairs model DEC at onset, but cannot cure the SEC tail. In the varying family $Y/(u c^2 z)$ has strictly positive limit (the cleared numerator after division has controls $>1.51$); $n_Q$ is negative of order at least $z$, dominating any finite $O(z^2)$ addition. This corroborates [A03h.8 and A03j](../../logs/20261228T220002Z.md#additional-findings-from-the-pair), not extra formal clauses.

## 4. Saturation and the one-unit test

**Budget and equality.** Both conservation and tracelessness give an isotropic difference $C_r/a^4$ at fixed trace; they do not fix the integration constant. NEC of the new residual is exactly $C_r\le3\min g_N/4$, since $n=N-4C_r/(3a^4)$. The old nonpositive pressure becomes more negative, so this also suffices for DEC. The tail pole in $g_N$ is uniform within each finite recipe. At fixed $x$, the ppm ceiling is affine in $w=\theta B_1/B$, not generally $\theta$. Its minimum is concave. I recover the ten endpoint brackets in Table 4, and the scaled absolute bounds $(804467,804468)$ and $(2853624,2853625)$ in billionths. The varying $J_{\rm rad}(1)=654003/10000$ keeps the limiting minimizers off the pole; the leading absolute coefficient is between .164904282 and .164904283 and the fractional coefficient twice that, **not** a uniform finite-$u$ estimate.

For 760 the center decreases with $w$ while the test at .10565 increases. The .7381 trial clears 8875 ppm; outside $(.737,.739)$ a test fails and the other recipes cannot win. Throughout that window the two excluded intervals clear **8876**, while the two competing test values cap the lower envelope below it. Positivity of $D_{\rm rad}$ near zero, and of $D_{\rm rad}'$, $\partial_wM_{\rm rad}$ on $[.10,.11]$ with opposite endpoint signs of $D_{\rm rad}$, leaves one increasing nondegenerate interior minimum versus the center. The exact cross-comparisons at .738137691947 and .738137691948 give $17.981945531<r<17.981945532$ and $8875.34147136<10^6\max\delta_*<8875.34147138$. These are enclosures, not quadrature or optimizer outputs.

At saturation $n_*=a^{-4}(g_N-\min g_N)$. At a nondegenerate zero smooth source-free Klein–Gordon gives $\dddot\varphi=-3H\ddot\varphi$, so $\dddot n_*/\ddot n_*=-9H=\dddot g_N/\ddot g_N-12H$. In $x$ the stationary ratio acquires $4/z-18q'/q$ from the derivative denominator. The chain rule adds $3\ddot x/\dot x$ as well as multiplying by $\dot x$; this yields exactly the printed $J_{\rm turn}=0$. I find strict positivity instead throughout the critical interval. The same obstruction holds at 760 and 821 left and the 760 half-**pair** weight by the independent exterior/interior comparisons below. On the other eight endpoints the comparison divided by $x$ is positive: the odd signed velocity is smooth, $\varphi$ and $V$ are even and locally invertible as a construction in $t^2$, and reflection plus monotonicity on the positive half gives a single potential. The field equation holds at the turn by continuity. Strictly below a ceiling the positive velocity works with unchanged leading tails. This proves **nonattainment at the optimum**, not a general no-scalar theorem at equality.

The [external multi-field observation](../../logs/20261228T220002Z.md#more-than-one-scalar) is consistent: averaging spatial pressures for the minimal positive-target action [25, (1)] gives $n=\|\dot\Phi\|^2+\|d_{S^3}\Phi\|^2/(3a^2)$. If zero on an entire slice both vanish there. The spatial tension and its time derivative vanish there too, since the map is constant and velocity identically zero on the slice. Spatial-gradient energy starts at fourth order. Target metric compatibility and the differentiated wave-map equation then give the same third-derivative condition. No extension to forcing, singular kinetic metrics or nonminimal couplings.

**Reference and increment.** [19] is a particularly close primary comparison. In Proposition 3.1 the hypotheses are $C^4$ scale factor, full closed FLRW interval and sufficiently regular homogeneous isotropic state, $m=0,\xi_{\rm conf}=1/6$. Its $I=-H^{(1)}$ and its third tensor is ours. Before gravitational rescaling one copy has $\gamma=6\alpha_{\rm KM}+1/(2880\pi^2)$, third coefficient $-1/(2880\pi^2)$. Set $\alpha_{\rm KM}=-(1+1/r)/(17280\pi^2)$ per field (not $\lambda$), with fixed lower-order couplings. This gives $\beta_c=n_sG_{\rm N}/(360\pi)$ and $\alpha_c=-\beta_c/r$. At $C_\omega=0$ the static density is $(1/(480\pi^2)+18\alpha_{\rm KM})/a^4$ as in (120)–(121). This is more than a trace fit **conditional on** the reference identification (119); the trace alone cannot prove it. The conformal cylinder ground state restricted to a causally convex time strip and multiplied by $1/(aa')$ in its two-point function is the natural candidate [20, (24), (48), (80); 22, Lemmas 2.1–2.4]. Here $a'$ in that product means the scale at the second point. Microlocal transport is not a theorem fixing finite stress subtractions. A state restricted to observables of the chart in an ambient theory need not define a stand-alone quantum dynamics with unspecified timelike boundary data.

The unit harmonic has frequency 1 and squared spatial normalization $1/(2\pi^2)$. With one number excitation in **one** copy the cylinder two-point difference is $\cos(\eta-\eta')/(2\pi^2)$: both ladder contributions have weight $1/2$. For $\chi=a\phi$ the smooth difference of improved densities from [20, (6)] is $a^{-4}\Delta\langle(\chi'^2+\chi^2)/2\rangle$ on this constant harmonic. The $H$ terms cancel by completing $(\dot\phi+H\phi)^2$; both terms give the same diagonal increment. Hence $\Delta\rho_{\rm phys}=1/(2\pi^2a^4)$ and $C_r/\beta_c=1440/n_s$. This matches the [one-unit journal](../../logs/20261228T230002Z.md#one-quantum-mixture-interval). A mixed occupation of mean $m_{\rm occ}$ multiplies it by $m_{\rm occ}$, with no positive lower gap. Number states need not be pure quasifree states; the smooth difference calculation uses the two-point function, not Wick factorization. It doesn't solve a matterless collapse initial-value problem, apply to the vector list or address fluctuations.

For 162247 the requirement is 8875.356709 ppm, above the optimum. For 162248 it is 8875.302007 ppm. Affine point tests and exact strict subdivisions of depths 17 and 8 give
$$[.738036404,.738143418]\subseteq[w_-,w_+]\subset(.738036403,.738143419).$$
At $.7381$ I get $B=15779834/51631991$, $c\ell_P\simeq.04616$, $a(0)/\ell_P\simeq16.47$, $R(0)\ell_P^2\simeq.04918$. Despite the lower Planck curvature, these are the same large dimensionless correction and variation tests. Changing $w$ here changes the net ratio and tuning.

**A03h.6b, outside v6.** I independently obtain **$(w_-,w_+]$** for the smooth scalar. On the left bracket the center surplus is still over .737 ppm. On the right bracket it changes sign while the entire off-center interval clears the requirement. The enclosing 8876 test and strict opposite slopes exclude any third or degenerate active minimum. Thus only the incompatible off-center turn occurs at $w_-$ and the regular center turn at $w_+$. The endpoints themselves are not the rounded decimals. This conclusion is additional to the *closed* energy interval; it is not a claim about fixed-potential solutions.

## 5. Split dependence and external rate tests

For §6.6 the affine integral of the Hessian term is a difference of $\dot W/a$ at the ends, hence zero. Normalize all integrals here by $\pi c^2$ for $k^t=1/a$, and let $(a_1,b_1,d_1)$ be the $d\eta/\pi$ means of $(Y/c^2,XY/c^4,WY/c^4)$. Then
$$I_G=-2a_1,\quad I_{Q_q}=4B(9d_1/31-b_1),\quad I_{\mathcal M}=-2a_1+4(9B/31-u)d_1$$
for the $-18$ Maxwell assignment. With the same dimensional $\beta_c$ and $\alpha_c/\beta_c=-1/10$, set $B=.2631$ on 680 but $.2212$ on 615. I find $(I_{\mathcal M},I_{Q_q})=(+.001305669,-.015877196)$ and $(-.007931216,-.029526489)$ rounded; central matter null sums in $c^2$ units are $-.719015,-.692657$. All match §6.6. The paper’s independent geometric-series mean error bound is tight numerically but sufficient: $400(451/551)^{128}\simeq2.94614\cdot10^{-9}$. This tests a **different sum**, not a different Einstein sign. The coefficient of $\beta_c$ in the integrated primitive gives $\int XY\,d\eta=\int\Xi(v'+v\tan\eta)^2d\eta/3\ge0$ since all endpoint terms vanish on these short profiles. Thus $d_1>0$ by the $Y^2$ term. For $a_q\ge\alpha_c$ this forces $I_{\mathcal M}\le I_G<0$, and also $I_{Q_q}<0$ by residual NEC. No assumption about the sign of the unintegrated Hessian is legitimate.

**External only.** The following independently tests [the 13:00 journal](../../logs/20261229T130002Z.md#a-sign-change-without-changing-shape) (lines 5–71; initial prefix `9a8ec6c1`, expanded through line 71 `aa663a60`). None is in the v6 roots. A03l.2–5 are not the two particular manuscript integrals alone.

| ID | Test and disposition |
|---|---|
| A03l.2 | **Uphold.** The attachment obtains all five moment triples and ten endpoint signs with a separate exact expansion. $I_{\mathcal M}$ is negative on 616 and 615, positive on 680, 760 and 821, by fixed-shape affinity. $I_{Q_q}$ is negative on all. The center is negative even for all ten positive or negative matter-integral choices and hence throughout each row. For an unshifted nonempty free list the positive Euler weights give $-a_q/\beta_c\le9/31$; this bounds the matter average from above by the Maxwell value. No positive bridge average in this class, not a constraint on arbitrary finite field-side shifts. |
| A03l.3 | **Uphold.** Interpolate $K,q,u$ from 615 right to 680 left, not $\theta$, with $B=10u$. The height difference from $K$ is affine and negative. The five exact inequalities on the parameter square pass at maximum depths 2,2,0,0,0. With each control's actual degree I get **18** rather than 17 leaves for the second; degree elevation to the uniform 57 recovers 17, not a failed sign. The center matter sum stays below $-c^2/2$. Continuity gives at least one zero, not uniqueness. **Additional check:** over this whole path unsplit controls give $\|Y\|_\infty=Y(0)$, $D_1>1.2$, $D_2>3.7$ and $F(1/4)<.10$. In `smooth` use $\sqrt B>.47$ and signed negative first and second normal derivatives at $\tanh(c\xi)=.26,0$. Together with $\mathcal B>1.5$, no intermediate shape rescues either joint test. |
| A03l.4 | **Uphold.** At shape weight $4/5$, $K=667$, $L/\pi=682529/683008$. I get $a_1=.0250935454738724$, $d_1=.2588817037845901$ rounded. The unique zero of the affine normalized expression is $31a_1/(118d_1)\in(.02546480504277,.02546480504279)$. At $.02540,.02553$ the values round to $-.000127720459,+.000128488918$. Multiplication by the positive dimensional normalization preserves this zero, not affinity. |
| A03l.5 | **Uphold.** Both ends certify $F>.02,N/c^2>.004z,\rho>N$; central matter $-.738118,-.736861$, amplitude lower witnesses $2.0875752,2.09825964$. Minimum-rate derivative witnesses $1.3100587,4.0052942$ exceed the proposed cuts (do not round down before comparison). For $G,S_{\rm cl},T^Q,Q_q,\mathcal M$ the global bits are 0000/1110/0000/0000/0000. Width, warp floor and full-sphere argument in §2 apply to both paths. |
| A03l.6 | **Uphold.** For the varying family I independently bounded the Maxwell matter and field moments divided by $u$. After replacing $q^{-3}$ by the binomial terms through power 7 of $1-q$, the integrated parameter control maxima are $-.04179212158,-.06955179430$ rounded. The two numerator bounds are below 10 in absolute value; $\lvert1-q\rvert<.07$. The first omitted coefficient is 45 and subsequent ratios are at most $.07\cdot11/9$, so the mean error is below $2.84\,10^{-7}$. The signs survive for every $u>0$ in the range; the zero endpoint is only a polynomial limit. |
| A03l.6a | **Uphold.** At each ratio in $[16573167/592000,28]$ the 821 row and varying family give opposite conditional **matter** signs for this assignment. Both variable-family averages can only decrease on changing to any of the stated unshifted lists at the same Euler coefficient, by $d_1>0$. No assertion that 821 stays positive for all lists, that changing species preserves a given dimensional coupling automatically, or that the residual potentials coincide. |

For the interpolation path the negative waist sum and strictly positive residual also imply $Q_q$ fails NEC. Thus the same five bits as in A03l.5 hold on the path; for the variable family they follow from the two negative integrals and original signs. The added results do not extend the public chart theorems.

## 6. Primary-text checks and prior art

Numbers 1–18 match [the manuscript's list](positive-coupling.md#references); 19–25 are additional. I opened the text at the indicated locations, using the printed image for [17]'s tensor and (9) and [18]'s first two pages. Comparisons are of the identified versions; abstracts and search snippets are not evidence.

1. [Graham–Olum, pp. 2–3, Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2): self-consistency with the **full** stress, complete achronal null geodesic and domain well below Planck curvature. This is not an assertion about every unreduced local law or just $Q_q$.
2. [Urban–Olum, §III, (33), (37)–(42)](https://arxiv.org/pdf/0910.5925v2#page=8): prescribed localized conformal deformation, expansion dropping cubic terms, negative coefficient in their notation; no determination of this residual by backreaction.
3. [Cesar e Silva–Shapiro, p. 6 after (14)](https://arxiv.org/pdf/2012.10554v2#page=6): regularization dependence of the local $R^2$ term equivalent to modifying finite action coefficient; not freedom to reverse the Euler weight.
4. [Gao–Anderson–Link, pp. 9, 14–15, (2.13a,b), (4.1)–(4.3)](https://arxiv.org/pdf/2308.11040v1#page=9): same first tensor, negative third tensor, plus coefficient there; homogeneous isotropic closed conformal-vacuum term plus radiation. The vector box weight is $+12$. This tensor comparison is stronger than a trace match, not a state existence theorem for arbitrary assignments.
5. [Burwig–Easson, (2.6), Theorem 3(b), (4.2)–(4.3)](https://arxiv.org/pdf/2605.18965v2#page=6): full closed Einstein FRW, positive $C^2$ scale on the real axis and bounded polynomial invariants; finite curvature and expansion integrals give twice their difference. The positive curvature contribution does not fix its sign or achronality.
6. [Skenderis–Townsend, p. 2 (2)–(4) and following paragraph](https://arxiv.org/pdf/hep-th/0602260v2#page=2): normal sign, curvature and potential reverse in the reduced action. Reversing **both** curvature-stress coefficients is an additional check here.
7. [Grisa–Pujolàs, (2.2), (3.1)–(3.9), §3.1 n. 6, pp. 5, 8–11](https://arxiv.org/pdf/0712.2786v3#page=9): state-dependent traceless part, trace $-aE_4+cC^2+d\Box R$, Majorana counts, $-18$ vector; the horizon step excludes the AdS-sliced case.
8. [Barceló–Visser, §2.3 (2.8)–(2.11), pp. 5–6](https://arxiv.org/pdf/gr-qc/0003025v2#page=5): nonminimal classical scalar, integration by parts and possible boundary terms at coupling zeros; not a proof that two distinct positive multipliers control (3).
9. [Nakayama, (2), (13) and text following, (16)–(18)](https://arxiv.org/pdf/1211.4628v1#page=4): flat slices and box subtraction, not the nonzero-box AdS wall. No allegation of a published error is needed.
10. [Pujolàs, (2), (16), (18), (23)–(26), n. 6, pp. 7, 13, 15–17](https://arxiv.org/pdf/0809.0005v2#page=13): reflecting versus KR boundary conditions alter the width argument of the Casimir term; no finite $R^2$ contribution in (25). No basis for assigning that term to this mirror without boundary choices.
11. [Hawking–Hertog–Reall, pp. 7–8, 11 (2.3)–(2.9), (2.15)–(2.16), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): Dirac counts; point-splitting/zeta versus dimensional vector weights; Euclidean vacuum integration constant half their counterterm parameter. Closed de Sitter continuation has $L=\pi$, not a negative line. On the static cylinder (1) gives $3(\alpha_c+\beta_c)/a^4$: vacuum entries $6,51/2,132$ or $222$ in the above units for scalar, Majorana and vector. A simultaneous change of reference and subtraction creates no extra $-90$ radiation.
12. [Parker–Simon v1, p. 7 (2.3)–(2.5), pp. 13–16 (3.5)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002v1#page=13): closed Casimir already in reference $\rho_0$ just after (3.5); division by nonzero $\dot a$ stated after (3.8). Substitution into (3.12) gives the negative first-order correction, not the plus printed in (3.14). Not a premise; no journal erratum claim.
13. [Santos–Rebouças–Alcaniz, (1)–(7), pp. 2–3](https://arxiv.org/pdf/0807.2443v2#page=2): Jordan equation form gives $f$ for $R-\alpha R^2/6$ in **this** convention; the sign of their flat scalar and focusing inequalities differ.
14. [Galloway–Ling–Sbierski, p. 1 Theorem 1](https://arxiv.org/pdf/1704.00353#page=1): smooth time-oriented, timelike geodesically complete **and globally hyperbolic**. Applies to full round, not either chart or lifted static example.
15. [Simon 1990, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11): quantum origin alone does not mandate perturbative constraints; requiring genuinely small corrections matters.
16. [Simon 1991, pp. 3314–15 (26)–(29), §V](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7): constrained flat vacuum perturbations, nonnegative quadratic energy, explicit cosmological-constant caveat. Not a stability theorem for these profiles.
17. [Simon 1992, pp. 1954–55 (3)–(10), pp. 1957–58 (32)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2): no particles, no nonlocal polarization in that comparison. Expanding (9) gives $2H\dot W-YW,X^2$; $\alpha_c=6(\alpha_{\rm S}+\beta_{\rm S})$, $\beta_c=-\gamma_{\rm S}$ **at this equation only**. The cylinder gives $(-18,-6,+3)$ for (3)–(5), hence $-2\beta_{\rm S}$ versus $-6\beta_{\rm S}$ after division in (7) versus (9). The single Ricci–Riemann contraction printed in (4) and [12] (2.4) leaves a Ricci-square trace term. The unit cylinder at $\Lambda=3$ satisfies the differentiated leading constraint but not the spatial equation. No inference of equivalence to (38) at a static point or assertion about the authors' calculations.
18. [Starobinskiĭ 1981, printed pp. 438–39 (1)–(4)](http://jetpletters.ru/ps/1520/article_23236.pdf): $+---$, photon $k_2=62,k_3=-18$, nonlocal perturbative contribution. Not the missing 1980 paper or stability evidence for (6).
19. [Kontou–Meda v1, pp. 13–16, 19–22](https://arxiv.org/pdf/2612.37425v1#page=19): (59)–(63), (67), (69a), (79), Prop. 3.1 (92)–(96), (118)–(121), signs and hypotheses in §4 above. The full closed reference comparison is not a matched stellar exterior.
20. [Sanders v2, (6), (24), Theorem 3.1 (32)–(33), (48), (63), (79)–(80)](https://arxiv.org/pdf/2007.14311v2#page=6): static symmetric two-point functions with positive $m^2+\xi_{\rm conf}R=1$ in unit radius here. Not a characterization of arbitrary nonstationary states on FRW.
21. [Cárdenas–del Campo, §II (1)–(7)](https://arxiv.org/pdf/astro-ph/0401031#page=2): multiplying the source-free scalar equation by velocity gives conservation, not its converse at zero speed. Their scalar-only Einstein source is not the residual after a transfer.
22. [Pinamonti v2, pp. 6–8, Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803v2#page=6): conformal field equation, propagators and microlocal transport on the conformal image; not a universal stress normalization.
23. [van Holten, (9)–(10), §8 (113)–(114)](https://arxiv.org/pdf/1301.1174#page=18): flat scalar-only cosmology, exceptional zero expansion and repeated field values at a turn. The Hubble-as-field description becomes branched. This is prior art for the danger of inversion, not the $J_{\rm turn}$ test for a radiation-subtracted residual.
24. [Easson, Geodesically Complete Curvature-Bounce Inflation, (2)–(4), pp. 2–3](https://arxiv.org/pdf/2604.27103#page=2): closed positive-curvature bounce with canonical scalar as the Einstein source, hence $Y=-\dot\varphi^2/2\le0$ there. Curvature bounces and scalar reconstruction by themselves are not distinctive evidence for the A03 sign.
25. [Anguelova, §2 (1), p. 2](https://arxiv.org/pdf/2509.17179v2#page=2): minimal target-space action only; the slice argument above does not assume a flat homogeneous reduction or divide by the speed.

**Unchecked primary texts (S11a/a.1).** Direct APS PDF requests for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615) and [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339) returned HTTP 401; [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) returned metadata, not equations. Related literature is not a substitute. No exhaustive novelty judgment or published-error allegation.

## 7. Evidence and replay limits

**Revision order.** The original evidence tree supplied v5 `5cce6e00df28031c2001c3c90efd1d14dfdbfb7dee0ec16af803773256fb988c`, not the v6 file reviewed here. Local [correctness 7](positive-coupling.review7.md) `75aadba55640823f099f2f1183f34a2dec0309d346f150fa9dd15d02ac58d85d` and [physics 8](positive-coupling.review8.md) `49d1f61e72e6e3682e041f02abdc0cf1e87d663c885b81f3464df2e3297936d7` concern v5. I matched [the synthesis](frw-anec-classification.md) `eef5da26470dff11a2ff7c7c174384e8dbd83c6467d71a647f16b99a24680a37` to the original, including §§4.3, 5.1 and App. A; [its report 7](frw-anec-classification.review7.md) `86cf7b3f11de` and [8](frw-anec-classification.review8.md) `6964ccc67c9f` are not approvals of this companion.

The reported first `8d116a90` is internal-only, not a public pin I could verify. I downloaded the paper at [09bb91e](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) and [8c403a4](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23): both `385fd92010dd`; [fdf8f32](https://github.com/benbromhead/alcubierre_metric/tree/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) and [ac59461](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs): both `1a361122c5e2`. Reports 5–6 concern intervening `b53ff7464368`, then 7–8 v5, then these v6 bytes. This is a sequence of available snapshots and report bindings, **not** a complete edit history or public pin for every draft.

**Public inputs.** I retrieved 54 raw files at `ac594619384a5e967345031d24b2ecf6b5ba4809` over public HTTPS without executing them. In each project the per-file SHA-256 set I computed matched **both** `SHA256SUMS` and the receipt map (7, 7, 34 inputs). Receipt challenge and solution digests match the frozen statements and Main files. In order:

- **closed, 10–28** · [`anec-effective-coupling-wide`](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/Challenge.lean) · [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/src/Main.lean) · [plain/paranoid 120/121](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide/receipts.json). SHA-256, statement / Main / receipt file:
  ```text
  27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b
  8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b
  0d4e740ee2e9a89547647a5407318d85dd2b21c2335d0b932059b3b54b4660ab
  ```
- **static, 10–28** · [`anec-effective-coupling-static-wide`](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/Challenge.lean) · [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/src/Main.lean) · [plain/paranoid 123/128](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-static-wide/receipts.json). SHA-256, statement / Main / receipt file:
  ```text
  94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71
  b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816
  5a658f44cf10c199efa8730380a3830780f986e51f60facee5693b9ad3b593e0
  ```
- **both, 7–10** · [`anec-effective-coupling-wide2`](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/Challenge.lean) · [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/src/Main.lean) · [plain/paranoid 155/161](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-effective-coupling-wide2/receipts.json). SHA-256, statement / Main / receipt file:
  ```text
  0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11
  4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86
  f30924c65517d99ba4c7b3c56c87f0756a620ec6947518f84027b235cc0b38c5
  ```

Through statement line 262 the only difference is a section heading. Lines 19–64 define coordinate curvature and (1), 103–134 the all-real affine geodesic, nonvanishing tangent, absolutely continuous future timelike competitors and contraction, 158–191 smooth chart, orientation, conservation, all-component equality and integrable **total** ANEC. Lines 199–237 use one smooth global conformal pullback, conserved residual and null or all-causal inequalities. Lines 245–262 impose the actual rank formula, not the imprecise multiplicity comment. Unused flat-FRW and radiation definitions do not enter `MC`. Targets 274–278 / 273–276 / 274–281 give respectively W with both multipliers, W with $F$, N with $F$; static N with both and with $F$; then the five corresponding bridge negations. The frozen `sorry` is a specification, not evidence. I checked the closed Main 4475–77, 5647–48 and bridge `W2Base3` 291–93, 1463–64 against §2 above, static Main 3066–67 and 3882–83 against (14), and the five closed/bridge $q(T^2)$ definitions. The witness constructions are stronger than the roots. No numerical floors, changed splits, DEC, extensions, state, wall WEC failure or ratios beyond 28 follow just from those quantified targets.

All projects have `leanprover/lean4:v4.35.0`; [Lake](../proofs/anec-effective-coupling-wide/lakefile.toml), [manifest](../proofs/anec-effective-coupling-wide/lake-manifest.json) resolution and export HEAD agree on Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` despite tag `inputRev=v4.35.0` versus requested commit. All nine package records agree across manifests; the eight resolved transitive commits (prefixes) are plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`. The [closed](../proofs/anec-effective-coupling-wide/comparator.json), [static](../proofs/anec-effective-coupling-static-wide/comparator.json) and [bridge](../proofs/anec-effective-coupling-wide2/comparator.json) configs compare Challenge to Main on their respective single `MasterConjecture.effective_coupling_{wide,static_wide,wide2}` targets, nanoda enabled, permitting only `Classical.choice`, `Quot.sound`, `propext`. All six exported records say accepted, exit 0, nanoda and lean-default, paranoid adding leanchecker-paranoid, lean4lean, con-leche and con-ron. The manifest warning is not resolved by matching export hashes.

**R12e.1–2.** The [older history](positive-coupling.review5.md#6-formal-and-revision-audit) reports UTC 11 Dec 2026 closed lock 23:51 → submission 150 23:58 → static lock 23:59; 12 Dec closed plain finish 00:02 → bridge lock 00:06 → closed paranoid 00:13 → failed static 152 at 00:22 → 153 at 00:26 → static finishes 00:30/01:21 → failed monolith 177 (`0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155`) 04:00 → split audit timeout → 155/161 finishes 07:11/09:29. Finish times match downloaded records; lock, submission and failed-attempt history are reported, not independently authenticated here. The [contemporaneous split note](../anec/round2/feff4.md#L60-L63) distinguishes the successful build from the 300-second **declaration audit timeout**; no accepted submit or axiom list from that step. The 8,122-line monolith is not the 603-line Main whose import chain I followed through all 27 split modules. The [backfill](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-effective-coupling-wide2/receipts.json) `44f37203e5936cd50d78b0aa6d80fd6951d57c23349912c04d2849cbba7d66ec` has 155 alone; [later](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/proofs/anec-effective-coupling-wide2/receipts.json) and pinned `f30924c6` have 155 and 161 for the same 34 inputs. Retrospective exports, not two different targets or evidence of contemporaneous public challenge-first publication. Missing original histories, actual historical binaries/caches and audit logs remain internal-only or not replayable. I used public text and exported records, no proof jobs or independent kernel replay. I did not inspect a live project ledger. Require clean replay including the imports and resolution warning.

## 8. Request-by-request disposition on the header digest

I used the [six-draft](../../logs/002-six-draft-review.md) `4003a69e8c58`, [request](../../logs/003-review-requests.md) `f7b883ed0645`, [numbered minor](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L67-L73), [R12](../../logs/20261228T220002Z.md#r12-disposition) `072d1eef3c70`, [interval](../../logs/20261228T230002Z.md#one-quantum-mixture-interval) `c0e7ce1bbae4` and [synthesis intake](../../logs/20261229T120003Z.md#new-physical-findings-on-v5) `4914ca75e9b1` records. “Met” is a rechecked change on v6, not a submission recommendation; sibling-specific requests are not closed here.

| Request | Disposition and evidence |
|---|---|
| R12a; S03c/.4; R2; S10.6 | Met for trace, signs, scheme and one-copy scales, abstract, §§2, 6.3. Neither field list establishes a controlled example. |
| R12b; S03d/.5 | Met. App. A isolates the sign-reversal test and limits physical interpretation. |
| R12c; R12M1/M1.1; S03.6 | Met. §2 rank restriction, unique metric coefficient versus smoothness, Ricci eigenvalue, differentiated product and endpoint caveat. |
| R12d | Met. App. A distinguishes [10]'s boundary and finite-term assumptions. |
| R12e; R1; S10.4 | Public evidence and target map checked in §7 here. **Open** clean independent replay, manifest provenance and missing history. |
| R12e.1 | Met as a disclosure: §7 distinguishes the failed monolith and split submission timeout from accepted comparisons. No invented successful audit. |
| R12e.2 | Met: §7 distinguishes retrospective bridge publication, confirmed on actual receipt files. |
| S03a/.1 | Met. §4.4 two-sided bounds, common opposite test at $x=1/4$; not sampled extrema. |
| S03.2; R23v3E5 | Met only for the full-round, $C_\star>0$ hypothesis in §5. All examples fail the half-floor. |
| S03b/.3; R5; R12P1 | Met for original signs, normalized density floor, DEC and scalar; see P3 for extra changed-split range. A03k endpoint second derivative checks, not stability. |
| S03e/.7; R12-P6.4; A03v5-C4 search | **Partial.** §4.1 gives a checkable recipe, not historical reproduction. [Feff3](../anec/round2/feff3.md#L32) says sampled $N$; [recovery](../../logs/20261228T070002Z.md#L98) and v6 use $N/(1-T^2)$ as a variant. Original continuation order and actual restart records unavailable. |
| S03e.1 | Met. Table 2 comparisons and §4.4 raw minima distinct. I get 420+198+258 strict checks; raw minima in $[4978.757,4978.758)$, $[689885673,689885674)$ and exactly $456127914228267/10000$. The three $q$ minima are 379, 522, 639 by negative derivative controls. |
| R3 analogue; S10.1/b; R23v4P3 | Met. §§4.5, 6.1 and App. A; varying sharp floor not recovery of the discovery algorithm. |
| R4, R6 analogues; A03v5-C3 | Met. §§5, 7, A.2–3: coordinates, omitted domains, extension and limits distinguished. |
| R12P2; R23v3E2/E2a–d/E3 | Met for vacuum normalization and finite, absolute, interpolated and limiting budgets, §§6.4–5. 760 interior beats all endpoints. State claim stays conditional; P2 here. |
| R7; S10a/.2; A03v5-C1; R12-P6.2 | Met as technical companion; §1 limits dependence on synthesis v5. Catalog/synthesis revisions separate. |
| R9; S10c/.3/.10 | Met. No warp inference, method claim limited by replay status. |
| S10d/.7; S10e/.8; A03v5-C4 notation; R12-P6.3 | Met in substance: two-sided line, residual, tests and named multipliers, one notation key and numbered references. Use the explicit P1 formula to avoid ambiguity about the correction. |
| S11a/a.1; S10.9 | Open for original equations identified in §6 here; no priority clearance. |
| S11b/.1 | HHR and preprint checked, closed Casimir explicit; journal still unchecked. |
| S11b.2/.2a/.2b; A03v5-C2; R12-P6.1 | Met as printed-equation comparisons only, §§6.3–4 and [15]–[17]. |
| S11b.3 | Met: §2 compares [13]'s equation, not signed curvature or stronger focusing premises. |
| S11b.4 | Conditional scalar normalization supported; add direct sources per P2. No automatic vector, stellar, chart or wall identification. |
| C7.1 | Met. §6.5 uses **8876** off the contenders, not the inadequate 8875. |
| C7.2 | Met. Table 3 and §6.5 explicitly distinguish energy at equality from scalar realization. |
| C7.3 | Met. §5 uses the dimensionless short length with $0<S_X<\infty$. |
| C7.4 | Met. One-copy rate in abstract; §6.3 tests the static degeneracy and retains [17]'s shifted constant only on its perturbative branch. |
| P8.1 | Met. Nondegenerate off-center obstruction, center controls and subcritical scalar treated separately. |
| P8.2 | Met. §6.4 now compares [12] after (3.5) to [4] without a second Casimir increment. |
| P8.3 | Met. Endpoint length corrected and §3 test vector renamed. |
| P8.4 | Met locally. §1 restricts agreement to positive $C_\star$ and pertinent recipes; no imported phase-map or shifted-cosine claim. |
| R23v5M3; R23v5P4 | Met here. §6.1 and App. A transfer [AFGap](../anec/round2/afgap.md#L32) to the static **N**, not W, sector and quantify the floor. Not a bridge receipt extension. |
| R23v5P2 / A03l, .1 | §6.6 signs and hypothesis $a_q\ge\alpha_c$ supported, with P1 clarification. External .2–.6a and A03h.6b in §§4–5 here remain separate. |
| S12a; S10.5 | This independent physics role and attached run on v6 supplied. Pair matching is for the editor; not inferred from a previous pair. |
| S12b | Reproducible component contraction and order of evidence supplied; historical gaps and independent replay remain open. |
| S12c; R8 | Individual findings retained. **Open: human QFT-on-curved-spacetime review mandatory before submission.** |

## 9. Self-contained independent calculation

**Command:** with the Python block alone on standard input, `python3 -I -` (Python 3.11+, standard library, assertions enabled). I executed the entire block in an isolated eval namespace; stdout follows. No repository program, proof job, source-provided command or downloaded code was run. The numerical inputs are the manuscript's rational profiles and the external trial shapes, not fitted data. This is an independent consistency calculation, not a formal proof or historical search replay.

`blocks` constructs $X,Y,W$ in rate units with denominator $(Kq)^2$, the last two derivatives of a cleared block with denominators $K^2q^3,K^2q^4$ and the odd factor $\sqrt{x}$ outside the first, $F$ with denominator $(Kq)^2$, stresses with denominator $(Kq)^4$. `box` includes the algebraic $4WY$ term. `pos` uses normalized polynomial controls and exact integer midpoint triangles; `bary` interpolates powers by Newton differences. For the shape interpolation, the bounds in the mixing parameter are at most nine: $X,Y,W$ numerators have degree at most four and each derivative adds at most one factor of $q$; the stresses cost at most eight plus one coupling. For the varying profile, $q$ is quadratic in the parameter, so the curvature numerators cost eight, stress at most 18, and canceling $u$ then multiplying by the seventh-order expansion gives degree at most 31. Evaluating the removable limit at zero uses the linear variation of $Y$; no division by zero.

For the finite-shape means I bound $250\le q\le1000$ and form the degree-117 Taylor approximation in $1-q/625$ to $625^3/q^3$ backwards over integers. The omitted series starts at power 118, with successive ratio at most $(3/5)(121/119)$. The maximum absolute normalized numerator control times its geometric tail gives **less than $10^{-18}$ absolute error per moment**. The arcsine moments are exact dyadic rationals. Rounded displays, including Planck conversions and square roots, are not global extrema. The first five output groups give $K,a_1,b_1,d_1$, then left/right $I_{\mathcal M},I_{Q_q}$ and central matter sum in rate units. The next groups identify the path controls, 667 checks, scalar crossings and interval endpoints. Varying controls 9–13 respectively report numerator bounds, integrated bounds, and the fractional shape perturbation. The final 0–4 are fixed-shape response controls and the tail sign. The component jets do not substitute for the general derivation in §2.

```python
from fractions import Fraction as R
from math import comb as C, lcm, pi, sqrt
from itertools import zip_longest
class P(tuple):
    def __new__(cls,*a):
        a=list(a) or [0]
        while len(a)>1 and not a[-1]: a.pop()
        return tuple.__new__(cls,a)
    def __neg__(p): return P(*(-a for a in p))
    def __add__(p,q):
        return P(*(a+b for a,b in zip_longest(p,q if isinstance(q,P) else [q],fillvalue=0)))
    __radd__=__add__
    def __sub__(p,q):return p+(-q)
    def __rsub__(p,q):return -p+q
    def __mul__(p,q):
        if not isinstance(q,P): return P(*(a*q for a in p))
        out=[0]*(len(p)+len(q)-1)
        for i,a in enumerate(p):
            for j,b in enumerate(q): out[i+j]+=a*b
        return P(*out)
    __rmul__=__mul__
    def __pow__(p,n):return p**(n-1)*p if n else P(1)
    def __call__(p,v):
        h=0
        for a in p[::-1]:h=h*v+a
        return h
    def d(p):return P(*(i*a for i,a in enumerate(p) if i))
    def stripz(p):
        assert p(1)==0
        return P(*(sum(p[:i]) for i in range(1,len(p))))
x=P(0,1); z=1-x
rows=[(616,P(1000,-1080,868,-980,1035,-1008,669,-235),3282,2609,7,R(17,2)),(615,P(1000,-1069,817,-890,898,-850,550,-194),2674,2212,R(17,2),10),(680,P(1000,-820,485,-446,289,-129),2631,1813,10,14),(760,P(1000,-558,223,-195,109,-57),2229,1517,14,20),(821,P(1000,-388,101,-88,38,-24),1759,1238,20,28)]
def blocks(k,q,u,b):
    j=q-2*z*q.d(); l=k*q
    X=k*k*x*j*j+z*q**4
    Y=z*(k*k*(q*j+2*x*(q*j.d()-j*q.d()))-q**4)
    W=2*X+Y
    def jets(U):
        V=2*z*(q*U.d()-2*U*q.d())
        return V,z*(q*(V+2*x*V.d())-6*x*q.d()*V)
    V,E=jets(W); box=4*W*Y+2*k*k*(E-x*j*V)
    F=l*l+2*(u*W-b*X)
    N=-2*Y*l*l-u*box+4*b*X*Y
    D=3*X*(l*l-b*X)-u*(3*Y*W-6*k*k*x*j*V)
    M=-2*Y*l*l+(9*b*R(1,31)-u)*box
    return X,Y,W,F,N,D,M,box,*jets(Y)
def controls(p,n=None):
    n=len(p)-1 if n is None else n
    return [sum(a*R(C(i,j),C(n,j)) for j,a in enumerate(p[:i+1])) for i in range(n+1)]
def pos(p,left=0,right=1,depth=20,strict=True):
    p=p(P(left,right-left)) if left or right!=1 else p
    co=controls(p); den=lcm(*(a.denominator for a in co))
    def sub(h,d):
        if min(h)>0 or (not strict and min(h)==0):return d,1
        assert d<depth and h[0]>=0 and h[-1]>=0
        a=[];b=[]
        while h:
            a.append(h[0]<<(len(h)-1)); b.append(h[-1]<<(len(h)-1))
            h=[i+j for i,j in zip(h,h[1:])]
        i,j=sub(a,d+1);m,n=sub(b[::-1],d+1)
        return max(i,m),j+n
    return sub([int(a*den) for a in co],0)
def bary(fun,n):
    # Newton forward differences on 0,1/n,...,1 in the extra parameter
    a=[fun(R(i,n)) for i in range(n+1)]
    out=[P(0) for i in a]; basis=P(1)
    for i in range(n+1):
        for j,s in enumerate(basis):out[j]+=s*a[0]
        a=[v-u for u,v in zip(a,a[1:])];basis=basis*(n*x-i)*R(1,i+1)
    return out
def surface(fun,n):
    polys=bary(fun,n)
    return [sum((p*R(C(i,j),C(n,j)) for j,p in enumerate(polys[:i+1])),P(0)) for i in range(n+1)]
def mean(p):
    return sum(a*R(C(2*i,i),4**i) for i,a in enumerate(p))

from itertools import product
count=0
for e,h,u0,j1,j2,j3 in product((-1,1),(-1,0,1),(1,2),(-2,0,3),(-1,1),(-2,3)):
    g=[e,-e,1,1]; ell2=R(1,6); ac=R(-1,14); bc=R(3,4)
    X=h*h+u0;Y=j1-u0;W=Y+2*X
    wd=j2+4*h*j1-2*h*u0
    wdd=j3+4*j1*j1+4*h*j2-2*j1*u0+4*h*h*u0
    # warped sectional curvature blocks: normal -e*a''/a, tangent -e*X
    ric=[g[i]*sum(-e*(X if i and j else X+Y) for j in range(4) if j!=i) for i in range(4)]
    sc=sum(a*b for a,b in zip(g,ric));rr=sum(a*a for a in ric)
    hh=[-6*e*wdd]+[-6*h*wd*a for a in g[1:]];tr=sum(a*b for a,b in zip(g,hh))
    residual=[]
    for a,v,m in zip(g,ric,hh):
        h1=2*m-2*a*tr+a*sc**2*R(1,2)-2*sc*v
        h3=a*v*v-2*sc*v*R(1,3)+a*(sc**2-2*rr)*R(1,4)
        residual.append(v-a*sc*R(1,2)-e*(ac*h1*ell2+bc*h3))
    rho=3*X-3*bc*X*X+ac*(3*Y*W-6*h*wd)
    n=-2*Y*(1-2*ac*W-2*bc*X)+2*ac*(wdd-h*wd)
    assert residual==[rho]+[-e*a*(n-rho) for a in g[1:]]
    count+=1
print('signed warped tensor jets',count)

def moments(k,q):
    X,Y,W=blocks(k,q,0,0)[:3]
    assert min(controls(q))>=250 and max(controls(q))<=1000
    # Integer numerator of the inverse cube polynomial, accumulated backwards
    m=118; den=lcm(*(a.denominator for a in q)); base=625*den
    h=P(*(int(a*den) for a in 625-q)); g=P(0)
    for j in range(m-1,-1,-1):g=g*h+C(j+2,2)*base**(m-1-j)
    out=[]
    for p in (k*k*q*q*Y,X*Y,W*Y):
        mag=max(map(abs,controls(p)))/k**5/625**3
        err=mag*C(m+2,2)*R(3,5)**m/(1-R(3*(m+3),5*(m+1)))
        assert err<R(1,10**18)
        t=lcm(*(a.denominator for a in p)); v=g*P(*(int(a*t) for a in p))
        # common dyadic denominator for the moments
        d=len(v)-1; numer=0; coef=1
        for i,a in enumerate(v):
            numer+=(a*coef)<<(2*(d-i));coef=coef*(4*i+2)//(i+1)
        out.append(R(numer,4**d*t*k**5*625**3*base**(m-1)))
    return out
for k,q,sl,sr,rl,rr in rows:
    a,h,d=moments(k,q); print(k,' '.join('%.9f'%s for s in (a,h,d)))
    for s,r in [(sl,rl),(sr,rr)]:
        u=R(s,100000); b=r*u; l=k*q
        X,Y,W,F,N,D,M,box,V,E=blocks(k,q,u,b)
        Mavg=-2*a+4*(R(9,31)*b-u)*d; Qavg=4*b*(R(9,31)*d-h)
        print('  %.9f %.9f %.6f'%(Mavg,Qavg,M(0)/l(0)**4))
        assert Qavg<0 and box(0)*box(R(1,2))<0
        low,high,amp,d1,d2,ns=(R('.01'),R('1.30'),2,R('1.24'),R('3.76'),500) if k<650 else (R('.006575'),R('1.20'),R('1.8'),R('1.29'),R('3.86'),200)
        for p in [F-low*l*l,high*l*l-2*b*X,N.stripz()-l**4*R(1,ns),D-N,D-3*(1-b)*l**4,2*D-N-3*l**4,Y(0)*q*q-Y*q(0)**2,Y(0)*q*q+Y*q(0)**2]:pos(p,depth=7,strict=False)
        t=R(1,4);assert F(t)/l(t)**2 < (R('.09') if k<650 else R('.040')) and 2*b*X(t)/l(t)**2 > (R('1.22') if k<650 else R('1.069'))
        t=R(13,50)**2;y=R(Y(0),q(0)**2)
        assert 3*b*(X(0)+Y(0))>amp*l(0)**2 and b*t*V(t)**2>d1**2*y**2*q(t)**6 and b*abs(E(0))>d2*y*q(0)**4
print('ten endpoint checks passed')

tests=[([2,3],[],R(3082019,250)),([2],[2],R(2489533,1000)),([2],[],R(10101781,1000)),([],[2],R(2920759,1000)),([],[],R(451893,50)),([],[2],R(2651573,1000))]
totals=[0,0,0]
for ir,(k,q,sl,sr,rl,rr) in enumerate(rows[2:]):
    for i,(s,r) in enumerate([(sl,rl),(sr,rr)]):
        u=R(s,100000);X,Y,W,F,N,D,*_=blocks(k,q,u,u*r)
        nc,fc,eps=tests[2*ir+i]
        for j,(p,n,cuts) in enumerate([(N.stripz(),41,nc),(F-eps*k*k,21,fc),(D,42,[])]):
            ends=[0]+[R(a,4) for a in cuts]+[1]
            for lo,hi in zip(ends,ends[1:]):
                assert min(controls(p(P(lo,hi-lo)),n))>0
                totals[j]+=n+1
print('Table 2',totals)

from functools import lru_cache
@lru_cache(None)
def blend(v):
    return 615+65*v,(1-v)*rows[1][1]+v*rows[2][1],(2212+419*v)*R(1,100000)
def guards(k,q,u,f,n):
    b=10*u; X,Y,W,F,N,D,M,*_=blocks(k,q,u,b); l=k*q
    return F-f*l*l,N.stripz()-n*l**4,D-N,P(-M(0)-l(0)**4/2),P(3*b*(X(0)+Y(0))-R(3,2)*l(0)**2)
@lru_cache(None)
def mixed(v):return guards(*blend(v),R('.015'),R('.005'))
for j in range(5):
    res=[pos(p) for p in surface(lambda v:mixed(v)[j],9)]
    print(j,max(i for i,n in res),sum(n for i,n in res))
k,q,_=blend(R(4,5)); a,h,d=moments(k,q);print(k,5*q,mean(q)/k)
print('%.16f %.16f %.16f %.16f'%(a,h,d,31*a/(118*d)))
for u in (R('.02540'),R('.02553')):
    b=10*u; l=k*q; X,Y,W,F,N,D,M,box,V,E=blocks(k,q,u,b)
    print([pos(p)[0] for p in guards(k,q,u,R('.02'),R('.004'))])
    pos(P(*(Y(0)*q*q-Y*q(0)**2)[1:]),depth=0);pos(Y(0)*q*q+Y*q(0)**2,depth=0)
    t=R(13,50)**2; y=Y(0)/q(0)**2
    print('%.12f %.9f %.9f %.9f %.9f'%(-2*a+4*(R(9,31)*b-u)*d,M(0)/l(0)**4,3*b*(X(0)+Y(0))/l(0)**2,sqrt(b*t)*abs(V(t))/y/q(t)**3,b*abs(E(0))/y/q(0)**4))

@lru_cache(None)
def smooth(v):
    k,q,u=blend(v);b=10*u;l=k*q
    X,Y,W,F,N,D,M,box,V,E=blocks(k,q,u,b)
    t=R(13,50)**2; y0=Y(0)
    a=y0*q*q-Y*q(0)**2
    # choose lower rational sqrt(b) = .47; negative first and second Y derivatives
    return P(*a[1:]), y0*q*q+Y*q(0)**2, P(-R('.47')*R('.26')*V(t)*q(0)**2-R('1.2')*y0*q(t)**3),P(-b*E(0)-R('3.7')*y0*q(0)**2),P(R('.10')*l(R(1,4))**2-F(R(1,4)))
for j in range(5):
    print('shape',j,max(pos(p)[0] for p in surface(lambda t:smooth(t)[j],9)))

def ceiling(row):
    k,q,sl,sr,rl,rr=row; endpoints=[]
    for s,r in [(sl,rl),(sr,rr)]:
        u=R(s,100000);b=r*u
        endpoints.append(blocks(k,q,u,b)[4].stripz()*(750000/b))
    return *endpoints,z*q**8
def station(m,q):
    a=z*q*m.d()+(q-8*z*q.d())*m
    j=2*x*z*q*a.d().d()+((3-4*x)*q-30*x*z*q.d())*a.d()
    return a,j
for row in rows:
    k,q=row[:2]; ml,mr,den=ceiling(row)
    for j,m in enumerate([ml,mr]):
        if k!=760:
            t=R(83,1024) if k==821 else 0
            assert m(t)<8875*den(t)
        if j==0 and k in (760,821):continue
        test=m*den(0)-den*m(0);assert test(0)==0
        pos(P(*test[1:]),depth=3)
for row,t in [(rows[3],R(117,1024)),(rows[4],R(83,1024)),(rows[3],R('.1093'))]:
    k,q,sl,sr,rl,rr=row;ml,mr,den=ceiling(row)
    m=ml if t!=R('.1093') else ml*(sl*rl)+mr*(sr*rr)
    a,j=station(m,q);test=m*den(t)-den*m(t);l=t-R('.002');h=t+R('.002')
    pos(test,0,l,8);pos(test,h,1,8);pos(a.d(),l,h,0);pos(j,l,h,0)
k,q=rows[3][:2];ml,mr,den=ceiling(rows[3]); mix=lambda w:ml+(mr-ml)*R(w)
t=R('.10565'); L=R('.10'); U=R('.11');s=R('.01')
assert (mr-ml)(t)>0>(mr-ml)(0)
for w,y in [('.737',t),('.739',0)]:
    m=mix(w);assert m(y)<8875*den(y)
    a,j=station(m,q);pos(a,0,s,0)
    for l,h in [(s,L),(U,1)]:pos(m-8876*den,l,h,0)
    for v in [a.d(),j,mr-ml]:pos(v,L,U,0)
    assert a(L)<0<a(U)
m=mix('.7381');pos(m-8875*den,depth=7)
assert max(m(t)/den(t),m(0)/den(0))<8876
for w in ('.738137691947','.738137691948'):
    m=mix(w);p=m*den(0)-den*m(0)
    if w.endswith('7'):assert p(R('.10562681'))<0
    else:pos(p,L,U,14)
    print('cross %.12f %.10f'%(1/((1-R(w))/14+R(w)/20),m(0)/den(0)))
for n in [162247,162248]:print(n,'%.9f'%(1440*10**6/n))
def quant(w):return mix(w)*162248-1440*10**6*den
for w in ('.738036404','.738143418'):print(w,pos(quant(w)))
for w,t in [(0,R(13845,131072)),('.738036403',R(13845,131072)),('.738143419',0),(1,0)]:assert quant(w)(t)<0
# Endpoint of the one-unit interval: determine the type of equality.
for w in ('.738036403','.738036404','.738143418','.738143419'):
    p=quant(w);print('edge',w,'center surplus %.10f'%(p(0)/den(0)/162248))
    if w.startswith('.73814'):pos(p,L,U)

brackets=[(3653,3627),(5570,6018),(4799,5092),(8527,7070),(8111,5996)]
for ir,row in enumerate(rows):
    k,q,sl,sr,rl,rr=row;ml,mr,den=ceiling(row)
    for j,(m,s,r) in enumerate([(ml,sl,rl),(mr,sr,rr)]):
        ppm=brackets[ir][j];t=R(117,1024) if k==760 and j==0 else R(83,1024) if k==821 and j==0 else 0
        pos(m-ppm*den);assert m(t)<(ppm+1)*den(t)
        b=r*R(s,100000);absnum=1000*b*m
        pos(absnum-804467*den)
        if k==616 and j==1: assert absnum(0)<804468*den(0)
        if k==821 and j==0:pos(absnum-2853624*den)
        t=R(2113,20000) if k==760 else R(203331,2500000) if k==821 else 0
        assert absnum(t)<2853625*den(t)
print('endpoint ppm and scaled absolute bounds passed')

U=R(37,2000)
qa=P(-7400,16180,-2174,-1880,389)*R(1,2000);qb=P(-415,668,5020,-2246,-4027)*R(1,100)
@lru_cache(None)
def tail(t):
    u=t*U; q=1+u*qa+u*u*qb; b=(1+R(11,5)*u-R(57,4)*u*u)/2
    X,Y,W,F,N,D,M,box,V,E=blocks(1,q,u,b)
    if not u:
        # limit of Y/u from linear coefficient of Y numerator
        j=qa-2*z*qa.d(); y=z*(j+2*x*(j.d()-qa.d())-3*qa)
    else:y=Y*(1/u)
    G=(F-(1+4*u-2*b)*q*q).stripz()
    m=y*(-2*q*q+4*(R(9,31)*b-u)*W); f=4*b*y*(R(9,31)*W-X)
    h=sum(C(i+2,2)*(1-q)**i for i in range(8))
    return q,F,N.stripz(),D-N,G,11*q*q+y,11*q*q-y,V(R(4,25))*R(2,5)-26*u*q(R(4,25))**3,E(0)-108*u*q(0)**4,m,f,P(mean(m*h)),P(mean(f*h)),qa*U+t*U*U*qb
for j,n,e in [(0,2,0),(1,10,1),(2,18,2),(3,18,0),(4,10,1),(5,7,0),(6,7,0),(7,10,1),(8,12,1)]:
    p=bary(lambda v:P(tail(v)[j]) if j in (7,8) else tail(v)[j],n)
    assert all(a==P(0) for a in p[:e]);p=p[e:];n-=e
    co=[sum((a*(R(C(i,h),C(n,h))/U**e) for h,a in enumerate(p[:i+1])),P(0)) for i in range(n+1)]
    print(j,max(pos(v,depth=4)[0] for v in co))
    if j==4: print('floor',min(min(controls(v,16)) for v in co))
for j in range(9,14):
    b=[a for p in surface(lambda t:tail(t)[j],31) for a in controls(p,[34,34,0,0,4][j-9])]
    print(j,'%.11f %.11f'%(min(b),max(b)))
print('error',float(450*R('.07')**8/(1-R('.07')*R(11,9))))
print('cutoff',2+0.499*(1.8+sqrt(1.8**2+4*14.25*.002))/.004)

for row in rows:
    k,q,sl,sr,rl,rr=row
    print(k,'L/pi',mean(q)/k,'q min',q(1),'q derivative max control',max(controls(q.d())))
    for s,r in ((sl,rl),(sr,rr)):
        u=R(s,100000);b=r*u;l=k*q;X,Y,W,F,N,D,M,box,V,E=blocks(k,q,u,b)
        if k>=680:
            pos(F-R('4978.757')*k**2,depth=11);pos(N.stripz()-689885673*k**4,depth=16);pos(D-R(456127914228267,10000)*k**4,depth=0,strict=False)
            if k==680:
                if r==14:print('PF test',float(F(R('.264156'))/k**2))
                else:print('PN test',float(N.stripz()(R('.804641'))/k**4),'Prho',D(1)/k**4)
        a,d1,d2=(R('2.1'),R('1.4'),R('4.28')) if k>=680 else (R('2.3'),R('1.33'),R('4.15'))
        y=R(Y(0),q(0)**2)
        for sig in [-1,1]:
            for p in [a*l*l+sig*6*u*W,a*l*l+sig*3*b*(X+Y),a*l*l+sig*b*(3*X+Y),d1**2*y*y*q**6-b*x*V*V,d2*y*q**4+sig*b*E]:pos(p,depth=3)
        # Model after transfer
        dq=3*X*l*l-D;nq=(-2*Y*l*l-N).stripz();comp=nq*q(0)**8-nq(0)*z*q**8
        for p in [dq,2*dq-z*nq,P(*comp[1:])]:pos(p,depth=0)
        assert R('.472')< -3*nq(0)/(4*b*q(0)**8)<R('.642')
        assert X(0)*Y(0)*X(R(1,2))*Y(R(1,2))<0
        # residual conservation as an identity, no division by H
        assert 2*z*(D.d()*q-4*D*q.d())+3*(q-2*z*q.d())*N==P(0)
print('regime, conservation, model onset passed')
for k,q,sl,sr,rl,rr in rows[2:4]:
    w=R('.7381')
    if k==680:w=(R(1,rl)-R(3,37))/(R(1,rl)-R(1,rr))
    b=1/((1-w)*100000/(sl*rl)+w*100000/(sr*rr));u=b*((1-w)/rl+w/rr);c2=360*pi*b/(74 if k==680 else 162248)
    print(k,'u B',u,b,'c ell, c2 ell2, waist, R ell2',sqrt(c2),c2,k/1000/sqrt(c2),6*(1-2*q.d()(0)/1000+1e6/k**2)*c2)

def shell(co,u,b):
    X,Y,W,F,N,D,M,box,V,E=blocks(1,co,u,b)
    return [P(p(t)) for p in (-box.stripz(),(4*X*Y).stripz()) for t in (0,R(1,2))]+[P(Y.stripz()(1))]
@lru_cache(None)
def separate(t):
    u=t*U;return shell(1+u*qa+u*u*qb,u,0)
for j in range(5):
    p=bary(lambda t:separate(t)[j],16);assert p[0]==P(0)
    v=controls(P(*(a[0]/U for a in p[1:])),15)
    print(j,'%.6f %.6f'%(min(v),max(v)))
pn=bary(lambda t:tail(t)[2],18)[2]*(R(3,4)/U**2)
pos(10**9*pn-164904282*z,depth=18);assert (10**9*pn-164904283*z)(R(1618989,12500000))<0
print('tail J(1)',pn(1))
```

**Observed output**

```text
signed warped tensor jets 144
616 0.028535971 0.123646221 0.331246622
  -0.012183110 -0.025251042 -0.828894
  -0.006333722 -0.024374499 -0.800174
615 0.032990315 0.133449867 0.344716764
  -0.011863656 -0.030339402 -0.712674
  -0.007931216 -0.029526489 -0.692657
680 0.022907909 0.083387905 0.235259858
  0.001305669 -0.015877196 -0.719015
  0.006468029 -0.015317180 -0.693190
760 0.014268455 0.042197977 0.126542846
  0.006038678 -0.006815056 -0.632859
  0.008370005 -0.006625931 -0.623653
821 0.007629970 0.020390585 0.064883433
  0.006682466 -0.002186027 -0.512484
  0.007645838 -0.002153964 -0.509308
ten endpoint checks passed
Table 2 [420, 198, 258]
0 2 14
1 2 18
2 0 10
3 0 10
4 0 10
667 (Fraction(5000, 1), Fraction(-4349, 1), Fraction(2757, 1), Fraction(-2674, 1), Fraction(2054, 1), Fraction(-1366, 1), Fraction(550, 1), Fraction(-194, 1)) 682529/683008
0.0250935454738724 0.0931257948474123 0.2588817037845901 0.0254648050427800
[0, 0, 0, 0, 0]
-0.000127720459 -0.738117940 2.087575200 1.310058705 4.005294200
[0, 1, 0, 0, 0]
0.000128488918 -0.736861042 2.098259640 1.313406939 4.025793737
shape 0 0
shape 1 0
shape 2 0
shape 3 0
shape 4 0
cross 17.981945531373 8875.3414713765
cross 17.981945531380 8875.3414713696
162247 8875.356709215
162248 8875.302006804
.738036404 (17, 18)
.738143418 (8, 9)
edge .738036403 center surplus 0.7374924193
edge .738036404 center surplus 0.7374855279
edge .738143418 center surplus 0.0000037566
edge .738143419 center surplus -0.0000031349
endpoint ppm and scaled absolute bounds passed
0 0
1 0
2 4
3 0
4 0
floor 4960602824518294153646926749/3276800000000000000000000000
5 0
6 0
7 0
8 0
9 -7.34034347729 9.22657686051
10 -5.17591202265 7.36387096774
11 -0.25428956653 -0.04179212158
12 -0.25428956653 -0.06955179430
13 -0.06987033750 0.04731375000
error 2.8368704799513973e-07
cutoff 455.01626583589973
616 L/pi 1261335/1261568 q min 269 q derivative max control -1603/3
615 L/pi 628277/629760 q min 262 q derivative max control -558
680 L/pi 174023/174080 q min 379 q derivative max control -945/2
PN test 689885673.9311501 Prho 456127914228267/10000
PF test 4978.7573030028525
760 L/pi 194423/194560 q min 522 q derivative max control -407
821 L/pi 52535/52544 q min 639 q derivative max control -661/2
regime, conservation, model onset passed
680 u B 2044287/98150000 25212873/98150000 c ell, c2 ell2, waist, R ell2 1.9814190905630626 3.926021612447754 0.34318837606776237 113.13136935390278
760 u B 87755038267/5163199100000 15779834/51631991 c ell, c2 ell2, waist, R ell2 0.04615601328100342 0.002130377561996164 16.465893520157984 0.049177234351163175
0 -86.380334 -76.256000
1 92.836250 123.472724
2 -35.120000 -26.863457
3 43.479750 47.882917
4 1.515640 10.381000
tail J(1) 654003/10000
```
