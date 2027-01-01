<!-- review: physics 6c8dd7b9c99dcff1e4e072232cef0345f22c7a9a63a68ae80968ffeb63bb0bb0 -->
# P07f · Physical-relevance review 19 · revision 10

**Agent verdict: retain the analytical example with the internal Euclidean helper; HOLD submission.**

**Abstract.** I find the full-relation application valid for the prescribed smooth metric, not a consequence of a freely assigned scalar flux. The illustrative $\delta/R=1/2$ gives a sharp product $-1/8$. The application uses the full chart, $T=\delta=1$, $R=6$, maximum travel 2 and $r=13/12$; with terminal Eulerian frequency one, $-1/12<L_0\mathcal I<-1/18$. At $L_0=10^{16}\ell_P$ absolute Eulerian curvature jets can be small together, yet a pointwise relative test fails. I confirm the **necessary**, fixed-direction $>4.46448\times10^{20}$ expanded-coefficient sum at radius $73L_0/30$, and the two signs on **every sufficiently early active slice** for each fixed finite constant list at each finite dilation. These are different tests. Neither infers a number of fields, produces conserved residual matter, or refutes self-consistent achronal ANEC. Separate estimates below substantially improve the numerical necessity but are not v10 claims. No independent proof replay or human approval.

## 1. Review boundary and notation

I computed SHA-256 on the [reviewed manuscript](endpoint-deficit.md): **6c8dd7b9c99dcff1e4e072232cef0345f22c7a9a63a68ae80968ffeb63bb0bb0**. The read-only predecessor v9 is **72fc34e6dbdf549cdc2945d0ecaee3d99ce2a9e093bc98d4feaa06b74767dd66**. I checked the new abstract, key, §4.5 witness and launch argument, condition table, §6 and sources in the context of the whole argument. Equations and [1]–[20] below refer to v10. I used the following evidence revisions (SHA-256; previous reports are objections, not approvals):

| Record | SHA-256 |
|---|---|
| [Six-draft requests](../../logs/002-six-draft-review.md) | 4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b |
| [Review requests](../../logs/003-review-requests.md) | f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc |
| [First report](endpoint-deficit.review.md), v1 | b548110d11d39880bd79282dc0669f941f78ebd8f2982a621a57cde8f4f33140 |
| [v3 objections](../../logs/049-review-endpoint-deficit.md) | b1d276cde115ff9f73b5032329bc8c202a786f498f798d70a0a1a2b3b1c8f5f7 |
| [v8 correctness 14](endpoint-deficit.review14.md) | 82ddcbb2bd3347eb856a6b07f96968f0709ad951813e0eabfa857635ca4f0511 |
| [v8 physics 15](endpoint-deficit.review15.md) | 86df3938dd7657f5072dff34762308614a5478f0ec55920abdef9d48db219360 |
| [v9 correctness 16](endpoint-deficit.review16.md), particularly §§2,4–6 | fd2beafb994fff1bfea54e076d4e12349a302d997ead0617bf8ae9e39aad74db |
| [v9 physics 17](endpoint-deficit.review17.md), particularly §§4–8 | 2fa3620629467e53582c15e7934f742d260f1ecd1d9ade8648e8e5199ed46376 |
| [30 Dec, .14d–h](../../logs/20261230T030002Z.md#L7-L53) | fbb124a052cfa849434a66223187d56952c1928c36e27af1d7c98ac4d194f9d5 |
| [30 Dec, .14i, .19 and handoff](../../logs/20261230T180002Z.md) | 6559ec37ae6ad3cf1b2c83b6e4605ab9165c681b74d0d5306370a0884bef41d1 |
| [31 Dec, .19f–k and corrected bindings](../../logs/20261231T090003Z.md) | 493ade8dbc783b49edc622df455380c123aaaa201bc5da098361629673322f36 |
| [1 Jan 01:00, .19l,m,o and closeout](../../logs/20270101T010003Z.md#endpoint-review) | 2c16994128d871a2e9ab51a2422d1cb63ecbb39d7b4a1096cf95039d12eaf4d1 |
| [1 Jan 02:00, later assessment](../../logs/20270101T020003Z.md#endpoint-and-radiation-checks) | 59613fc365017f28558172632fdba016c7ffc04cf77a098ea9b434d8319a9742 |

Use the manuscript key; the following are my working symbols. Coordinates in cut units unless explicitly restored. A subscript $++$ means two copies of $N_+$, never a mean over directions.

| Symbol | Meaning |
|---|---|
| $L,L_0,\ell_P,\ell$ | Selected norm, scale unit, Planck length, affine cut length |
| $n,D_0,D_i,N_\pm,K,\alpha$ | Axis 1, Eulerian normal, spatial frame, $D_0\pm D_1$, affine tangent, time speed |
| $y,\widehat x,b,w,\chi$ | Radius, radial unit vector, axial flow component, pulse, radial cutoff |
| $\Theta,\Omega,\mathcal R,\mathcal P,\mathcal I$ | Symmetric and antisymmetric parts of $(\partial_i b^j)$, curvature, affine Ricci contraction, complete integral |
| $G,\mathcal Q,\mathcal D,\mathcal T$ | Einstein tensor, geometric model, residual, required physical total |
| $B_{\rm loc},D_{\rm loc},F_{\rm eq}$ | Expanded coefficient cap, v10 component factor, scaled peak equatorial forward deficit |
| $u,m,V_\psi,z,\varphi$ | Inward argument $10(5/2-y)$, unit kernel, mollifier variate, its second moment, $F_{\rm eq}/200$ as a function of $u$ |
| $s,k,a,M$ | Time since onset, highest surviving linear time order, corresponding pulse derivative, maximum pulse jet through order three |
| $\Delta,W,J,x,C,P$ | Tilt excess, pulse cap, wall cost, reciprocal radius, cutoff there, speed loss $r-\alpha$ |
| $J_0,h_o,h_i,t_d,A_d,B_d,k_d,\mu_d,E_d$ | Cost cap, relaxation weights, dual parameter, dual integrals, slope multiplier, slope floor, outer excess |
| $Z,\gamma,\zeta,H_c,S_c$ | Frozen spatial tangent, radial-axis and tangent-axis cosines (unit tangent), collar control $\lvert \chi'\rvert +\lvert \chi''\rvert$, smooth dust majorant |
| $d_b,g_b,R_b,U_b,V_b$ | Spatial component bounds for frame differentiation coefficients, brackets/connections, curvature, first and second covariant derivatives |
| $\mathsf P,Y_*,A_*,J_*,\theta,\varepsilon_*$ | Optional finite-mode linear matrix, output, amplitude and jet past suprema, convergence power, interpolation loss |

## 2. What the application actually proves

**R18a,b,b.1,c,d,d.1.** The interior ball still requires screens at $r=3$ because $1+r=2(r-1)$, not above it. The revised heading is accurate. At $r=q=5/4$ each quartic arm contributes $-1/(16C_{\rm size})$ at size $C_{\rm size}$, giving product $-1/8$, against the ball's $-9/8$. Away from equality the maximizer of the tilted quartic is at positive radius (possibly the cap); rotating both vectors keeps the two end speeds one. The integral alone can approach zero. At tilt coefficient $3/4$ a boundary win implies an interior witness tie, not interiority of every winner. Above it a sufficiently small ball loses; a shifted ball can already lose the half-margin for coefficients above $1/2$.

The positive origin gain minus $(r-1)R$ still beats the tail cap at the chosen scale, for the winner and every projected dominator. Both improvements are nonnegative but their $r,1$ weighted sum cannot be positive. The local maximum of the squared norm gives the mismatch $\|\eta-r\xi\|^2=(r-1)^2+r\|\eta-\xi\|^2$ at unit speed. Repeating an arm is legal for the scalar bound, not for a Ricci trace. A primitive perturbation vanishing at the two ends changes the density at any prescribed point; continuity still forces negativity somewhere. Stretching the scalar interval can make both density and derivatives small. There is no physical energy law in that observation.

**R18P1 / P07f-P1, .1–.3.** In the homogeneous control the time-dependent translation leaves only $\Gamma^i_{\tau\tau}=-H''n^i$ in coordinates; all curvature and jets vanish. The restricted pair has actual frequencies $1,1$; in the full relation a boundary value $5/2$ beats $9/4$ although support survives. The missing ingredient is escape. In contrast (6) has a full control ball from the cone, flat collars, peak 2 and mass 1. Subarc travel $\le2$ keeps every start at six beyond the wall. Uniform limits preserve the integrated drift-subtracted bound, hence admissibility, so truncation is compact. The origin gain is real but the path stays in the flat core; it does not witness the curvature cost.

For **each** interior maximizing arc, both signs of launch variation at fixed control force initial adjoint $re$ given final $e$, including a longitudinal terminal projection $r$ for unit longitudinal input. Maximization against the normalized nonvanishing adjoint forces the same control almost everywhere; the coupled equations are smooth. The time momentum derivative cancels the explicit flow time derivative, giving (8). Projecting the parallel vectors modulo $K$ leaves their Gram matrix intact. Adjoint orthogonality differentiates to tangency of the control variations. The normalized controls integrate to actual null variations of both signs with one common time map. Commuting the action derivatives gives minus the tidal term and **final minus initial** acceleration, with weights $1,r$. The pre-unit Hessian gives (9); one common constant weight and two transverse representatives give the trace. The **upper** bound $L\le5/2$ gives $-2(1/12)^2/(5/2)=-1/180$.

**R18v5C1,E1,P1; R18v6M1.** A fixed projection $-n$ cannot realize the positive drift envelope. Changing to $n$ in the joint optimization is essential. The bounded divided-difference integrating factor preserves strict loss. Positive gain follows by comparison with six. The optimum lies deeper than two (unit gain and zero gain derivative at two), shallower than four (no gain from four), with boundary transition strictly between $1/4$ and $1/2$ in tilt excess. Equality requires $e=\nu=n$ and a constant transverse offset. Stationarity makes $\int\beta\,d\tau=\log r>0$; strict loss on an open drop excludes a nonzero offset. This isolates the whole-plane pair, hence the flat-collar disks, without supposing a unique optimizer depth. Exterior dominators cannot attain the necessary displacement even at an interior/boundary tie. On the selected axis $\dot\alpha=-\alpha\beta$, $1\le\alpha\le r$, and $\alpha\beta\,d\tau$ has mass $\Delta=1/12$ on $2<y<3$ up to zero mass. Thus $L_0\mathcal I=-2\int\alpha\beta\,d\tau/y$ implies (13), with exactly flat tails. Switching to initial-unit frequency divides the answer by $r$, not $r^2$.

**R4, R6, S10d/.7.** A timelike bypass anywhere can be bracketed by points beyond both cuts. Slightly slowing short flat pieces at each outer end and continuing the controls forward/backward keeps the middle endpoints timelike related by openness; both cut projections strictly improve. This disproves a bypass in the full spacetime, not merely inside a tube. The nonzero transverse trace supplies path genericity by testing [3] (9) with a complementary null vector in both outer slots. Axial rotations make the screen tidal matrix scalar; the normal Jacobi scale starts at one with zero slope and is convex up to any first zero. Hence it stays positive, with zero shear. Exterior lines disprove all-line genericity.

The open slab is extendible, with incomplete line at either cut; deleting a violating wall or launch interval changes the problem. In the full chart bounded spatial travel at finite time gives Cauchy levels. Infinite affine tails prove completeness of the selected line. For **all** normalized geodesics, including spacelike ones, on each $|\alpha|>1$ excursion the ratio $\|\boldsymbol P\|^2/\alpha^2\le2$ bounds the log-speed change by $10\int w$ from initial data or a unit crossing. Thus velocity cannot blow up on a finite affine interval. The translated flat control is globally inertial after undoing the translation. In both full geometries a convex-neighborhood geodesic from the open image to a boundary point in a proposed connected smooth same-dimensional extension contradicts geodesic completeness and uniqueness. This does not settle less regular extensions. No spherical antipodal argument applies.

## 3. Tensor, joint regime and §4.5 attacks

**R18v4C2,P4a–b; v6P1.** In signature $-+++$ the shift in the plus-sign ADM convention is minus the flow. The frame commutator has $[D_0,D_i]=-\partial_i b^jD_j$. The attachment derives the connection by Koszul and the Einstein tensor including the bracket term, comparing arbitrary first spatial gradients and material/spatial derivatives of them with [7]. With $\Omega_{ij}=(\partial_i b^j-\partial_j b^i)/2$, the spatial expression is
$$
 G_{ij}=D_0\Theta_{ij}+(\operatorname{tr}\Theta)\Theta_{ij}+[\Omega,\Theta]_{ij}
 -\delta_{ij}\left(D_0\operatorname{tr}\Theta+[(\operatorname{tr}\Theta)^2+\operatorname{tr}(\Theta^2)]/2\right).
$$
For $\boldsymbol b=bn$, $4G_{00}=-|\nabla_\perp b|^2$, $2G_{01}=\Delta_\perp b$, $G_{11}=3G_{00}$. Both accelerations have time component $\partial_1 b$ and spatial components $\pm\nabla b$. This confirms the v6 reverse-sign repair and (12), including cancellation of the material derivative. Matching instantaneous spatial jets does **not** match all stress entries.

**R2, R3, S10.1; R18v4C1,P1,P2,E1.** With one derivative per box the scaled one-dimensional costs through order four are $2\cdot32^j$ and $10^j$; on $y\ge2$ the radial chain rule fits inside the Cartesian caps. At output jet orders 1 and 0 the ranks are respectively 4 and 5, not simultaneously 5 and 1. I get $2(1600)96+48(96)^2=749568$, factors 4672 and 3520 and $D_{\rm loc}=12326975569920>749568^2$. The fixed Eulerian frame, one profile, and one dilation give **simultaneously** $\ell_P^{2+j}\|\nabla^j\mathcal R\|_\infty\le10^{-26},5\times10^{-39},2.5\times10^{-51}$ for orders 0–2. Smoothing lengths are $3.125\times10^{14},10^{15}$ Planck lengths. The transverse mean-value sectional witness has size $L_0^{-2}$: Planckian at $L_0=\ell_P$. Ratios to the global curvature sup with the corresponding Planck factors are at most $5\times10^{-7},2.5\times10^{-19}$ at the large scale. These are not all-boost bounds and do not survive arbitrary wall narrowing. On the line, integrating the nearest-end envelopes with $\ell\le L_0$ gives strict lower bounds $1/18,2/9,4/3$ on the suprema of $\mathcal P,\mathcal P',\mathcal P''$ in absolute value after multiplying by $L_0^{2,3,4}$ respectively. Any pointwise finite $|\mathcal P''|\le C_*|\mathcal P|$ propagates the zero collar by intervals of length with $C_*\,\mathrm{length}^2/2<1$. Continuity fills omitted zeros. Planck-small absolute jets do not imply that relative condition, or slow variation on a specified nonzero model's coupling lengths.

**R18v5E4, v7C1,P1,E1,E2, v8C1,C2,E4, v9E1; S01d.** Residual NEC in the named direction means $\mathcal Q_{++}\le G_{++}$; it is not an ordering of tensor norms. On the selected ray $\int\beta=\log(13/12)$ over at most $26/32$ cut units gives the separate necessary $>5.32\times10^{17}$ test on $N_+$, **not** $K$. For $N_+$ everywhere, the dependence on squared latitude is affine, on height concave. The center equator beats the pole bound $20m(0)$ since $m(0)>115/384$ by positive covariance of two strictly decreasing functions on $[0,1]$. The attained scaled density minimum is $-100m(0)^2$, by even decrease preserved through box averaging. The forward deficit instead improves just inward ($\chi'''\ge0,\ \chi'<0$ at the center).

The axial oblique gain $h_{\rm s}^2/A_{\rm s}^2=4/25$ would require a separate contraction budget. Substituting the peak central sphere Hessian and $D_0\nabla b=\mathsf S n$ into the displayed tensor gives the manuscript's Gram remainder. Bounding $\gamma^2\le3\omega_r^2+3(1-\omega_n^2)/2$ and $2(1-\omega_n)\gamma\omega_r\le(1-\omega_n)^2+\omega_r^2$ leaves $(A_{\rm s}^2-7h_{\rm s}/2)\omega_r^2$ with strictly positive coefficient. Equality forces $\omega_r=0$ and saturation of the second bound, hence $\omega_n=1$ and $\gamma=0$. This locates all minimizing directions and positions **on that sphere at that time** only.

**Off-knot witness [18,19].** The normalized even moments obey the displayed recursion by integrating a derivative with vanishing boundary values; the ratio map has positive derivative and denominator at least $2j+3$. The depth-eight upper endpoint is strict because the true tail is below one. At $u=2/3$, $u-V_\psi\in[-1/3,5/3]$, so no outer cubic enters. On the negative portion replacing the absolute cube by the signed cube **reduces** the density; replacing the signed square by the ordinary square **increases** the derivative. The reflected radial chain rule gives $\chi'=-10m$ and $\chi''=100m'$, not $-100m'$. Thus
$$
 z<5914609/37366817,\qquad m>(248-54z)/864,\qquad -m'>(108-81z)/864.
$$
Both lower functions remain positive and decrease. I get
$$
 F_{\rm eq}(73/30)=400m^2-200m'+600m/73>
 \frac{65429057588674113076525}{1188892483511476961808}>55.03362.
$$
The implied witness has $L_0^2G_{00}=-100m^2$ there; its forward physical total is below $-55.03362/(8\pi\ell_P^2 L_0^2)$ under the specified law. The attachment's direct quadrature gives **approximately** 55.05337 for the deficit, neither the proof nor a global maximum. The earlier inward knot bound from $z<7/41$ and $F_{\rm eq}(12/5)>6287575/121032$ is superseded. The triangle estimate on **expanded** finished components gives the claimed strict coefficient floor, excluding equality in the rounded cap even for varying coefficients. It does not cover derivatives applied to weights, or extra algebraic, state or nonlocal terms.

**Constant-list launch [20], R18v8E2.** Every linear connection carries one spatial derivative. First-order frame differentiation uses ordinary derivatives. Two further derivatives on curvature leave order $4-j$ in space with $0\le j\le3$ time derivatives. In particular there is no pure fourth time derivative. Material advection, extra connections and curvature products contribute at least two pulse jet factors with bounded spatial coefficients at fixed list and dilation. All linear spatial profiles have zero integral. Testing the zeroth against $x_2^2$ annihilates every degree-four operator but gives $2\int\chi>0$ from the transverse Laplacian. This prevents cancellation even if all higher time orders are tuned away.

For $0<s<1/16$ the simplex has no upper-face corrections and the rectangle's second edge is absent. Its volume is $(s-v)^4/24$ at translated mollifier argument $v$, giving exactly the factor $2/[24(2\epsilon)^4]$. Differentiating through order four gives positive integrals. Thus $a=w^{(k)}$ is a positive past maximum for **each** possible last surviving order $k$, with lower derivatives bounded by repeated integration from zero. The seven backward samples at spacing $a^{1/7}$ bound the Taylor polynomial coefficients after scaling: the determinant on nodes $0,-1,\ldots,-6$ is nonzero, and the seventh remainder is $O(a)$ by bounded derivatives through $k+7$. The flat past is part of the domain. Consequently $M^2/a=O(a^{1/7})$ even for $k=0$. The normalized residual converges uniformly in space to a nonzero, continuous zero-mean profile, giving opposite signs on two fixed balls on every sufficiently early active slice. By compact support the negative part divided by $a$ integrates to half the limiting profile's $L^1$ norm in cut units. Reflection also gives two signs near shutoff (odd time orders reverse). A general smooth pulse need only give record times. No time window uniform over lists or bound on this ray follows. The test is decisive **within** the stipulated constant class, even if the coefficients are huge. Its infinitesimal onset limit is not a justification for dropping an unknown state contribution.

## 4. Separate local improvements, not in v10 or receipt 149

**Independent peak estimate.** The common all-time monomial bound is very loose at the witness. On an open time interval around the peak $w=2$, so **all frame arrays** used here are time independent in coordinates; $D_0$ on components is $b\partial_1$, not zero. For the four-box density the suprema of the first four entries (orders 0–3) are at most $1/3,1/6,1/4,3/16$. Differentiate the central polynomial in §4.5 and the outer $(4-|u|)^3/96$ on $2\le|u|\le4$; the first derivative peaks in magnitude at $4/3$, and the second is continuous so no atom occurs at order three. Smoothing preserves these bounds. Scaling the radial derivatives of $2\chi$ gives caps $20/3,100/3,500,3750$. Using radius derivative caps $1,1/2,3/4,15/8$ in the wall gives Cartesian caps $7,40,600,6000$: at order four, for instance, $3750+6(500)/2+(3/4+4\cdot3/4)(100/3)+(15/8)(20/3)<6000$.

Let sequences bound absolute component derivatives of each spatial order, $*$ denote the binomial Leibniz convolution and a superscript $+$ discard order zero. Each bracket and connection component is zero, a signed spatial derivative of $b$, or half such a derivative (symmetric and antisymmetric parts of the single-column gradient). Thus $g_b=(7,40,600,6000)$ works for both, and $d_b=(2,7,40)$ bounds the frame differentiation coefficients. Truncate outputs to orders 2, 1, 0. Counting the three contracted products and then all slots gives valid component caps
$$
 R_b=2d_b*g_b^++12g_b*g_b=(748,9680,183200),\quad
 U_b=d_b*R_b^++16g_b*R_b=(103136,1997040),\quad
 V_b=d_b*U_b^++20g_b*U_b=18433120.
$$
Thus at this event $18433120>748^2$ replaces $D_{\rm loc}$ in the same triangle argument, giving a **necessary** $B_{\rm loc}>2.98558\times10^{26}$ at the abstract scale. This does not change the hypothesis or imply sufficiency.

**Lead's additional .19u, checked separately.** Fix the event $\mathbf x=(73/30)e_2$ in the given basis; do not rotate an assigned list. Evenness and $m\le1/3$ give $b\le1+4/9$. Here $m''=-1/4+(3/16)\mathbb E|2/3-V_\psi|$ lies in $[-1/8,0]$ by Jensen below and the second moment above. Pure radial derivatives through four have caps $7,34,250,3750$. With $X$ either transverse Cartesian index to the radial axis 2, the mixed third derivative is $b''/y-b'/y^2$, the $XX22$ derivative is $b'''/y-2b''/y^2+2b'/y^3$, and $XXXX$ gives $3(b''/y^2-b'/y^3)$ (one third of this for two different pairs). These fit the same caps. For **one fixed differentiation multi-index**, parity in $x_1,x_3$ allows at most one nonzero component of the differentiated gradient. Thus for fixed input slots the output 1-norm of a differentiated bracket or connection is bounded by that same order cap: a symmetric or antisymmetric half-sum costs at most one. This works within each Leibniz term, not after taking separate suprema over derivative indices. The three contracted products now cost 3 instead of 12, and the slot counts 4 and 5 instead of 16 and 20. With $d_b=(3/2,7,34)$, $g_b=(7,34,250,3750)$ I get $(249,2654,37998)$, $(10953,183751)$, $658981.5>249^2$. Hence **$B_{\rm loc}>8.35131\times10^{27}$** at this one event under the same assumptions. Both estimates deserve independent recheck before transfer. Neither makes an expanded coefficient sum a physical length or field count.

## 5. Matter, conservation and wall cost

**R18P1.4,M4.1,v3P1,v4P3; R2,R5,S10b/.6.** Set $c_{\rm light}=\hbar=1$, $G_N=\ell_P^2$, $G+\Lambda g=\kappa\mathcal T$. The constant normalized coupling has minimum exactly one by stipulation, $\kappa=8\pi\ell_P^2$. With $\Lambda=0$ the zero model uses zero real scalars, zero spinors under either Weyl or Dirac counting, zero vectors in either convention, zero finite curvature coefficients and no independent state term. A modeled stress enters $\mathcal Q$ with **plus** $8\pi\ell_P^2$; moving a term from the left reverses its sign. Both $\mathcal Q$ and the **residual** $G-\mathcal Q$ have dimension length$^{-2}$. The transverse mean-value witness gives $-10^{-32}\ell_P^{-4}/(8\pi)$; the attained peak magnitude is $100m(0)^2$ times its magnitude. The total stress integral is between $-1/(12\kappa L_0)$ and $-1/(18\kappa L_0)$, dimension length$^{-3}$. The pulse is not a vacuum solution.

For signed masses $-1,2$ and weights $3,1$ the unweighted integral is positive and weighted negative. Here pointwise sign permits the stronger variable-factor sandwich $\mathcal I/\kappa_{\min}\le\int\mathcal T_{KK}\le\mathcal I/\kappa_{\max}<0$ for the positive continuous law on this line, without a universal coupling floor. For the separately conserved full tensor and time-only varying coupling, Bianchi requires a zero Eulerian row wherever the coupling changes. Exterior flatness then forces $\Lambda=0$ and an active wall contradicts (11).

**Field interpretation.** Compare additional source [21], [Décanini–Folacci, opening conventions and §IV.A, D=4, (136a)–(142)](https://arxiv.org/pdf/gr-qc/0512118v2). In their scalar Hadamard discussion ($\hbar=c=1$, Hawking–Ellis geometry; they discard ambiguities diverging in the massless limit), the **ambiguity** (139) has constant coefficients of mass-four metric, mass-squared Einstein and three curvature-squared variations related by (142). The variations are written with differentiation with respect to the inverse metric; I use only their derivative order and tensor content, not an action-sign identification. A right-side stress coefficient on such a variation takes a factor $+8\pi$ before the dimensionless component expansion here. A pure metric term vanishes on null vectors. An unabsorbed Einstein term does not fit v10; e.g. assigning $\mathcal Q=G$ trivially zeroes the residual but cancels the leading equation. The curvature-squared variations alone fit the constant list after expansion. This is not a formula for the **full** expectation value, and the absence of a field/state dictionary beyond the zero model matters. Independent state terms, finite scheme choices, nonlocal response and dynamics require their own inputs. No reduction of order or validity of a derivative expansion at the launch joins has been proved.

**R18v5P2,E3; v6E1; v7P2,P4,E3.** The mixed axial block with off-diagonals $-f_{\rm ax},f_{\rm ax}$ and zero diagonals has nonreal pair $\pm i f_{\rm ax}$ on active drops. Neither adding a metric term nor positive rescaling removes it. Boosted density is unbounded below. A real symmetric perturbation small in this frame preserves the isolated pair, and conjugate orthogonality is forced by Lorentz self-adjointness. No single perfect fluid, no conclusion of dynamical stability. At fixed timelike candidate the squared directional correction minimized over real eigenvalues is $f_{\rm ax}^2 z_*+p_\perp^2 z_*(1-z_*)$. A scaled Householder reflection realizes it. Concavity on $(1/2,1]$ gives (14) with the lower endpoint only a null limit; equality of the endpoint costs admits $z_*=1$. On the incoming fixed-position curve choose $0<\chi<1/2$ with strict slope, not $\chi=1/2$ where peak coordinate time is null. The curve has infinite proper tails. The convective term in $D_0\partial_1b$ is $+w^2\chi\chi''$. Its bounded contribution to $p_\perp/f_{\rm ax}$ cannot prevent the log derivative taking arbitrarily large opposite signs at the two ends. These are Eulerian entries. At pure flux the forward null vector has Euclidean square two: both repairs cost $|f_{\rm ax}|$, but the isotropic one gives $-|f_{\rm ax}|/2$ on opposed transverse tests at axial cosine $1/2$. Equal costs are not interchangeable.

The normal current of any separately conserved smooth symmetric spacetime-compact residual integrates to the slice density, with derivative $-\int\Theta_{ij}\mathcal D_{ij}$ because the normal is geodesic and the volume determinant is unity in magnitude. Paired future-null tests give $|\mathcal D_{ij}|\le\mathcal D_{00}$ under DEC; zero initial energy and Grönwall then give zero density everywhere and causal flux forces the remaining row to vanish. Not a vacuum theorem from NEC alone.

| Object, global unless specified | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar data | undefined | undefined | undefined | undefined |
| Flat $G$, flat vacuum stress and zero-model residual, either stipulated zero model | saturated | saturated | saturated | saturated |
| Isolated left $\Lambda g$ (or its positive rescaling) | saturated | iff $\Lambda\le0$ | iff $\Lambda\le0$ | iff $\Lambda\ge0$ |
| Pulse $G$, $G+\Lambda g$, specified positive-law total, zero-model residual | fails | fails | fails | fails |
| Residual at or below v10 exclusion, or constant list near launch at any fixed finite scale | fails | fails | fails | fails |
| Model if residual passes NEC at the witness; also the outside-class assignment $\mathcal Q=G$ on the pulse | fails | fails | fails | fails |
| Residual in that outside-class assignment | saturated | saturated | saturated | saturated |
| General model, unconstrained residual, residual with just one repaired direction, physical stress without a law | unknown | unknown | unknown | unknown |
| Pure-flux event, axial diagonal correction **result** | holds | holds | holds | holds |
| Pure-flux event, isotropic correction **result** | holds | holds | fails | holds |
| Separate artificial .19n/o residual / negative-dust model | holds / fails | holds / fails | holds / fails | holds / fails |

A single strict negative null value contradicts WEC and SEC by a limit, and DEC implies WEC. No row turns a pointwise adjustment into a realized field.

**R18v5C2,P3,E2; §4.6.** Angular weight $8\pi/3$ gives signed peak slice energy $-L_0 W^2 J/(12G_N)$ at actual peak $W$, not ADM mass. In reciprocal radius the width $1/6$ and flat joins force $J>6$, so at peak two the magnitude exceeds $2L_0/\ell_P^2$ even as curvature falls. On the visited wall $P'=\alpha w C'/(1+wC)$; extending the pulse by zero on the unvisited parts gives $[\alpha(1+WC)]'\ge0$. Its endpoint values yield the two profile bounds in §4.6. The respective gaps are $2\int(\Delta-P)dx$ and $2\int Pdx$. Equality in weighted Cauchy would require a nonzero slope at the positive-weight edge. Integrating by parts against $C$ for the decreasing weight and $-(1-C)$ for the increasing one gives measures $r\,dP/(W\alpha^2)$ and $(1+W)dP/(W\alpha^2)$; substituting the two square roots gives (15) including the arctangent versus artanh. Each excludes only its own edge. Without a common budget one may squeeze the drop toward either edge separately, not keep the same derivative estimates.

## 6. Supplemental leads — dispositions outside v10

**R18v6M2, v7P3, v8P1 (.14d–i).** For the [relaxation](../../logs/20261230T030002Z.md#L7-L53) and [improvement](../../logs/20261230T180002Z.md#L176-L180), $\Delta=1/12,W=2,6<J_0<\infty,J\le J_0$ and an interior winner, take $h_o(z_c)=[(\Delta-2z_c)/(1+2z_c)]_+$ and $h_i(z_c)=[r-3/(1+2z_c)]_+$ at profile value $z_c=C$. The passive portion costs at least six times its rise squared. For either weight $A_d=\int_0^1\sqrt{h+t_d}$, $B_d=\int_0^1(h+t_d)^{-1/2}$ have product strictly decreasing from infinity to one by strict Cauchy. At $A_d B_d=J_0/6$, $k_d=J_0/A_d$, the relaxed slope $k_d\sqrt{h+t_d}$ attains the correct width and cost, not smooth flat joins. For outer excess $E_d$ above $2(A_d^2/J_0-t_d/6)$ the slope square integrates to at most $k_d^2E_d/2$; the unused loss integrates to at most $E_d/2$. With $\mu_d=k_d\sqrt{t_d}$, below $t_d/240$ this forces $C(1/3+v)\ge\mu_d v/2$ for $v\ge1/120$. Launch depth at most $20/7$ leaves the interval through $v=1/60$ unvisited, yielding $\Delta\mu_d/9600$. Deeper, competition with two less twice the positive part of three minus depth leaves more than $9/14$; the high wall must supply more than $11/84$. The $1/24$ rise preceding $C=1/12$ costs width $\ge1/(576J_0)$, bounding loss remaining at the **upper crossing**, not the whole rise, by $288J_0E_d$. On subsequent slopes $\ge\mu_d/2$ use $w\,d\tau=dP/(\alpha x^2C')$; smaller slopes occupy width at most $2E_d/t_d$. This yields the third alternative $11/[84(5184J_0/\mu_d+36/t_d)]$. The attachment independently evaluates the minimum of the three at illustrative $J_0=14.226877$; **not** a proved budget for (6) or an optimal excess. For the inner ideal half-rectangle, convexity gives $\chi(y)\le6/y-2$, so the $23/26$ crossing occurs by $52/25$ and enters the core, unlike launch at three (travel time $\ge(4\log2-1)/3$). The entering derivative $r-3/(1+2\chi)$ changes sign there, nonentrants through three gain at most $1/2$ and those through $7/2$ at most $2/3$. Smoothing with budget slack gives the limiting crossing via uniform profile and integrated pulse convergence, not smooth attainment or a common higher-jet bound. Decline to replace (15) by this more specialized problem.

**R18v9E2 (.19m).** The [later sign audit](../../logs/20270101T020003Z.md#the-maximum-for-one-direction) concerns one radius for one direction. With $q_m=1/(25-u)$, $\varphi=2m^2-m'+q_m m$, reflection favors positive $u$. On $[0,1]$ use $96m''=-24+18\mathbb E|u-V_\psi|$, $m'''=3\Pr(|V_\psi|<u)/16$. In $\varphi''$ the positive terms are at most $4(m')^2+2/(3\cdot24^3)$. Up to $1/2$ use $|m'|\le1/8$, $-m''>11.4/96$ and $m>7/30$; thereafter use $|m'|<15/96$, $-m''\ge1/16$, $m'''\ge3/32$. Both give strict concavity. On $[1,3/2]$ the truncated next cubic gives increasing $m''\ge-1/16$; convex $m'$ is below $-.13$ at both ends and $m>1/8$, giving $\varphi'<0$. At $3/2$ the positive-part correction to $96m''$ costs at most $24/16$ by central concentration; through two $m''$ increases. From two to $7/3$ use $96m''\ge18-6u$, then all arguments lie in the convex part of the extended density. Thus $-m'\ge m/(5-u)>q_m m$ on the last interval of convexity, forcing negative derivative. With $\varphi'(0)>0$ this supports one maximum in $(0,1)$; no sampled radius or sky extremum is certified.

**R18v8E3,P1; v9P1,E3 (.19i,n,o).** I checked the [single-component patch](../../logs/20261231T090003Z.md#what-a-variable-coefficient-can-hide), [time-slot proposal](endpoint-deficit.review17.md#6-separate-switch-on-and-spatial-patching-evidence) and [spatial alternative](../../logs/20270101T010003Z.md#spatial-weights-and-all-four-residual-conditions). Freeze the tangent slots before differentiation. The attachment's mixed components give $g(\mathcal R(Z,n)Z,D_0)=-w(\chi_{ZZ}-\zeta\chi_{nZ})/2$. The unit tangent mean has factor $(1+\gamma^2)/2$. A further tangent pair on the ordinary Hessian gives $3(1-\zeta^2)(\chi''/y^2-\chi'/y^3)$. On both spatial collars $|\chi'|\le d_c|\chi''|/3$ for distance $d_c$ to the join, by the cubic edge integral. Connections times bounded first derivatives cost $O(w|\chi'|)$ and their spatial derivatives times curvature cost $O(wH_c)o(1)$ uniformly even as the pulse switches. The signed spatial expression thus controls $wH_c$ there. On a closed overlapping subannulus the time-edge term $-w''\chi'(1+\gamma^2)/(4y)$ dominates since $|w'|/w''\le s/3$ near launch (reflect at shutoff). On the remaining compact interior the square sum has positive minimum by the mixed mean. A spatial partition on finished entries suffices for the forward component.

Controlling the whole matrix additionally costs $|w'||\chi'|$. In .19n the coordinate-time derivative slots remove double advection but require the acceleration subtraction: $-w'\chi n+O(w|\chi'|)$ multiplies a projected derivative whose tangent slot kills the third radial derivative. In .19o two Eulerian derivatives leave $\chi'''/y$ with coefficient $\gamma^2(|Z|^2-3\zeta^2)$ in the twice axis-differentiated Hessian difference. This follows by counting the one tangent pair in $nnZZ$ and three mixed pairs in $nnnZ$; a fourth radial derivative vanishes. The circle mean alone can change sign. Adding the unnormalized $\widehat x\times n$ evaluation gives $\gamma^2(1+\gamma^2)/2$, and $\chi'''<0$ on both collars makes the contribution with factor $-w^3\chi^2/2$ favorable. Differentiated connection errors times curvature are $O(wH_c)$ by $(w')^2\le2\|w''\|_\infty w$. Thus the proposed smooth majorant can dominate the full matrix at fixed scale. For $S_c\ge20\max|G_{ab}|$, subtracting model $-S_c D_0^\flat\otimes D_0^\flat$ covers paired future tests by $(1+\sqrt3)^2<20$ and trace-reversed tests by $(1+\sqrt3)^2+2<10$. This **additional assignment** can pass all four residual inequalities mathematically; it is nonzero, compact and cannot be separately conserved. It does not follow merely from the one-component cap. Keep these arguments separate, not natural counterterms, not field realizations.

**Optional lead .19p–r, supplied separately during review, not a v10 claim.** For a finite sum of smooth flat-past amplitudes times linearly independent smooth compact spatial vector profiles, assume activity arbitrarily soon, fixed finite derivative order at least three in the past jet bound $J_*$, and convergence of each finished-entry coefficient to a spacetime constant at rate $O(J_*^\theta)$, $\theta>0$, **uniform on the common spatial support**. At linear order $h_{0i}=-b_i$ is the only metric perturbation up to symmetry. The attachment checks the linear Ricci symbol on $D_0+D_i$; its Einstein part is
$$
 \Delta_{\rm sp} b_i-\partial_i\operatorname{div}\boldsymbol b+\partial_\tau(\partial_i b_i-\operatorname{div}\boldsymbol b)
$$
(no sum on the displayed $i$). The remaining linear symbol is degree four with a spatial factor. At time variable $\epsilon$ and spatial derivative variables $\epsilon^2(1,1,1)$ the leading matrix is $\epsilon^3(I-\mathbf1\mathbf1^T)$, eigenvalues $\epsilon^3(1,1,-2)$; corrections start at order four. Thus for each sufficiently small positive time symbol the spatial determinant is not identically zero. It need not be nonzero at **every** frequency: polynomial nonvanishing on a dense set of imaginary spatial arguments and continuity of the Fourier transform imply injectivity. A linear relation among the columns of the finite spatial-span matrix $\mathsf P$ there contradicts profile independence. This suffices for a polynomial minor not identically zero, even when there are more than three profiles. For collinear shifts use the **aligned** forward test at time symbol zero: the transverse Laplacian cannot cancel identically against degree four.

On shrinking past intervals let $Y_*$ be the max of the absolute linear output coordinates and $A_*$ the amplitude sup. A nonzero minor and its adjugate give scalar constant-coefficient ODEs for each amplitude with finitely many output derivatives on the right. Zero past permits a bounded short-time inverse by the first-order system integral (degree-zero determinant: direct division). Thus $Y_*>0$. Backward Taylor sampling as in §3, with degree plus one larger than both required derivative orders divided by $\varepsilon_*$, gives $J_*=O(A_*^{1-\varepsilon_*})$ and $A_*=O(Y_*^{1-\varepsilon_*})$. Choose $(1-\varepsilon_*)^2(1+\min(1,\theta))>1$; then the remainder is $o(Y_*)$. At an output maximum some axis profile has both signs of order $Y_*$ by compactness of the unit sphere in the finite-dimensional zero-mean output space (the maximum over axes of the smaller of the two sign magnitudes is continuous and strictly positive there). This supports arbitrarily early violations; it need not be one axis for every time or every early slice. Pointwise nonuniform coefficient convergence is not the hypothesis used here. The [P10](../../logs/008-hourly-reconciliation-2026-12-12-utc-posts-9231021.md#L41), [P10b](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L71) and [P18b–c](../../logs/20261228T050002Z.md#L94-L95) inventories already discuss other onset tests with structured linearizations or trace/reflection and record hypotheses. I did not authenticate or verify those underlying notes. No priority or general-shift theorem inferred.

## 7. Primary texts and remaining overlap

I opened these primary passages in the specified versions, not abstracts. Unexamined editions and numerical implementations remain unchecked. Additional source [21] is identified in §5; [22] below is the recurrence comparison.

- [1] [Crandall–Ishii–Lions, §3 p.17 immediately before (3.9)](https://arxiv.org/pdf/math/9207212#page=17): the two positive identity blocks and opposite off-diagonals act on $(r\xi,\eta)$ at unit penalty. This provides no admissible variations.
- [2] [Olum pp.4–6, Condition 1(i–ii), (3)–(8)](https://arxiv.org/pdf/gr-qc/9805003#page=4): spacelike-geodesically generated surfaces, isolated causal pair, genericity on the path; minus Ricci in expansion, terminal nonnegativity from the endpoint map. The shear inference between (3) and (4) is not needed. No new qualitative WEC obstruction here.
- [3] [Gao–Wald (2), (9), Theorem 1 p.6](https://arxiv.org/pdf/gr-qc/0007021#page=6), [§3 (16)–(17), Theorem 2 pp.12–13](https://arxiv.org/pdf/gr-qc/0007021#page=12): null convergence and all-line genericity in both. The former theorem adds completeness and puts **both** endpoints outside a larger compact set with causal but not chronological relation; every connection avoids the original compact. The latter assumes smooth conformal completion with timelike boundary, strong causality and compact diamonds there, and uses the relative boundary of the interior-reachable set. Not the two material cuts.
- [4] [Graham–Olum, I Condition 1, IV.1 Theorem 1, proof and wormhole, IV.4 last two paragraphs](https://arxiv.org/html/0705.3193v2): conjectural self-consistency, simple connectedness, asymptotic flatness, global hyperbolicity and genericity for their theorem. Arrival/departure ordering at null infinity, homotopy bypass and partial integrals differ from the actual full-line comparison.
- [5] [Fewster–Kontou end §1 and §2.2 (18)–(22)](https://arxiv.org/html/1907.13604v1#S2.SS2): $+---$, $G=-8\pi T$; affine normal and fixed final point, terminal minus initial acceleration in (19), negative initial shape in (20), negative kinetic term on parallel transverse fields and weight $1\to0$. Do not import a focal criterion with reversed signs.
- [6] [Piccione–Tausk, §2 (1), (11), Theorem 2.7, pp.3,9–10](https://arxiv.org/pdf/math/9905136#page=3): same commutator, initial minus and final plus shape terms, both incidences normal. Their index decomposition requires terminal tangent coverage by initial-submanifold Jacobi fields and a space containing the corresponding Jacobi subspace. Not the controlled moving families.
- [7] [Santiago–Schuster–Visser (2.1) and following, (2.3), (3.2), (3.19)–(3.22), (4.1)](https://arxiv.org/html/2105.03079v2#S3.E19): smooth bounded flow and derivatives, minus ADM shift, unit lapse and flat slices, $G=8\pi T$. Their symmetric gradient, mixed divergence and material derivative agree with §3. Density alone neither selects a line nor gives its normalization.
- [9] [Lobo–Visser II (1)–(2), (4)–(5), (10)–(13), (15)–(16); weak-field (50)–(51)](https://arxiv.org/html/gr-qc/0406083v2#S2.E15): moving center and axis $z$; matching spatial jets and absorbing $8\pi$ reproduces the density, slice and directional tests. Opposite-direction averaging removes the Laplacian. Their weak-field sign already anticipates the linear Einstein test, not a fixed-direction, constant-list onset argument with canceled higher orders.
- [10] [Le v6 (8), §2.3 (22), Theorem 1, §3.5 (35) and Table 8(a,b)](https://arxiv.org/html/2602.18023v6#S3.T8), [Appendix E Corollary 2 (58) and proof](https://arxiv.org/html/2602.18023v6#Thmcorollary2): symmetric tetrad test, DEC also needs WEC, multiplier margin half the time-one minimum by Euclidean square two. Initial-unit finite windows, not a bound on both omitted tails; coordinate-path projected null vectors need not be tangents.
- [13] [Martín–Moruno–Visser §2 (21)–(24), §5 concluding stability comparison](https://arxiv.org/html/1802.00865v2): contravariant flux $-f_{\rm ax}$; stripped (23) only at zero transverse pressure. [14] [Rodal v1 §3 (8), (11)–(12), §§4.1.2, 4.2.1 and Fig.6(a,c) captions](https://arxiv.org/html/2512.18008v1): minus-flow metric, numerical Type IV axial cut. No transfer of all-radii coverage into flat collars. Reject the orthogonality-based instability inference for real symmetric perturbations, not the plotted example.
- [15] [Bobrick–Martire (3), Appendix A.3 (27)–(29) and solution](https://arxiv.org/html/2102.06824#A1.SS3): same signed $-v_s^2/12$ times the radial cost, but inverse-radius tail to infinity, not smooth finite matching and line constraints. [16] [Minguzzi §3 Theorem 1 and (6), p.4](https://arxiv.org/pdf/1406.5915#page=4): conservation and DEC in a relatively compact timelike-flow region between locally achronal surfaces. Here whole noncompact slices work because the tensor has compact support.
- [22] [DLMF 13.4.4](https://dlmf.nist.gov/13.4#E4), [13.3.7](https://dlmf.nist.gov/13.3#E7): substitution $v^2/(1-v^2)$ gives the raw even integral $e^{-1}\Gamma(j+1/2)U(j+1/2,0,1)$, positive first argument and phase zero. Applying the contiguous relation at $(j+3/2,0,1)$ reproduces the recurrence after gamma factors. The witness application, not a new special-function recurrence.
- Internal [8] is treated below. [11] [pulse and projection](../../logs/20261228T160002Z.md#L27-L57), [12] [two penalties](../../logs/20261229T070002Z.md#L7-L23) and [local test](../../logs/20261229T070002Z.md#L213-L215), [17] [direction and radius tests](../../logs/20261230T180002Z.md#L149-L171), [18–20] [moments](../../logs/20261231T090003Z.md#L179-L201), [launch](../../logs/20261231T090003Z.md#L5-L26) and [off-knot event](../../logs/20270101T010003Z.md#L7-L29) are analytical records, not public authentication of the original work or additions to the receipt.

## 8. Provenance and gates

**R18v8E1, v5E5 — revised attribution supported internally; authentication held.** The [early inventory](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L49-L53) alone cannot bind the reports. The [later construction](../../logs/041-hourly-findings-posts-38453871.md#L45-L51) and [handoff record](../../logs/20261230T180002Z.md#L245-L248) reversed them. V10 [8] agrees with the [corrected header/body evidence](../../logs/20261231T090003Z.md#corrected-report-bindings) and [1 January recheck](../../logs/20270101T010003Z.md#the-corrected-internal-record): JointEnergy 236/1094 05:49:43, note e737f68c…, then TimeTransfer 235/1099 05:50:03, note 48ee7fa4…. The reported 05:52:43 lookup digest starts 2b2d309c; CheckRoutes 237 completion at 05:53:28 is body 45c47aef…, not authentication of 1127 or the older digest. Underlying private originals not independently authenticated here. No priority or blind audit inferred.

**R1, S10.4, S12b — partial.** I inspected read-only status of the existing project achronal-endpoint-deficit, not a new verification. Intact frozen [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/e262a11d3c8870fc236d818aee5ec51428f147e3/research/proofs/achronal-endpoint-deficit/Challenge.lean) 7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617 and submitted [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/e262a11d3c8870fc236d818aee5ec51428f147e3/research/proofs/achronal-endpoint-deficit/src/Main.lean) 6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61 matched the public bytes (strip status line prefixes, restore final LF on Challenge). Definitions 1–46 and Challenge 51–65 versus Main 106–120 match literally. Real Euclidean triples, scaled displacement, inclusive starts and full projected support; screen feasibility local, first derivatives global, unit speeds and accelerations at zero, continuous tidal function and ordinary two-sided primitive derivatives through both ends. Orthogonality is between arms at both ends. Positive parameters; compact truncation, existential origin witness, inclusive tail, all aligned interior maxima at **every** tilt above one for existence. Selection yields one orthogonal pair; the bound quantifies over every common-interval pair. Main 48–101 uses local maximality, derivative sign and FTC, 121–174 selects, excludes exterior domination, invokes existence and adds. Only the weak product bound is in the root; strict negativity is arithmetic. Challenge 66 is the placeholder. No geometry or applications certified.

12 December UTC: creation 05:56:51 → proved attempt 186 06:00:47 (zero errors/sorries) → [receipt 149](../proofs/achronal-endpoint-deficit/receipts.json) 2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e, 06:00:52–06:01:52, plain accepted exit 0, reported nanoda and lean-default. Run-file config and matched sidecar as exported. Interacting 247/1209 at 06:01:38 **before** acceptance; FreshVerify 248/1222 at 06:02:30 **after**, per handoff. Neither dates the control construction.

I obtained all nine public files at [joint backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit), [v8](https://github.com/benbromhead/alcubierre_metric/tree/9ae7cdae7fb7471a3133e78ca2d929cd4016fc45/research/proofs/achronal-endpoint-deficit) and [v9](https://github.com/benbromhead/alcubierre_metric/tree/e262a11d3c8870fc236d818aee5ec51428f147e3/research/proofs/achronal-endpoint-deficit); identical, seven inputs matching both lists, including Mathlib-only Statements. [Comparator](../proofs/achronal-endpoint-deficit/comparator.json) ce3552647dda… targets Arrival.advance only, permitted propext, Classical.choice and Quot.sound as in the ledger, nanoda enabled. Lean v4.35.0. [Manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) 51a793214f20…: historical revision warning present; Mathlib input tag differs from Lake's SHA request but [tag](https://api.github.com/repos/leanprover-community/mathlib4/commits/v4.35.0), resolved rev, Lake request and export HEAD agree at 56a005855ea17e0b0958f73ec801ae140b0a1679. I fetched package configurations there and at the eight resolved inherited revisions: plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607. Current configuration access is not historical import authentication.

I checked [public manuscript revisions](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/endpoint-deficit.md&per_page=15), raw hashes and the §6 intermediate snapshots. UTC committer order: Dec 12 06:17:31 v1 a7f5001c → 08:25:07 reports 2–3 still v1 → 09:11:40 first public Challenge and Main together → 11:11:33 revision 2241023 still v1 → 19:14:16 v2 8dc0118a **no matching reports**, HOLD-EXCLUDE → Dec 13 06:19:18 v3 cdbfa91a → Dec 28 16:28:42 v4 4727c47b → Dec 29 07:23:17 v5 8e0acb88 → Dec 30 03:22:54 v6 68517157 → 18:21:54 v7 83f004d5 → Dec 31 09:46:33 v8 23c1720c → [Jan 1 01:17:29 v9](https://github.com/benbromhead/alcubierre_metric/commit/e262a11d3c8870fc236d818aee5ec51428f147e3) 72fc34e6 and reports 16/17 matching §1 → reviewed local v10. The first public draft precedes the public proof pair. Recover original ordered inputs, complete logs, historical dependency trees and checker builds; missing material is internal-only or unavailable, historical execution **not independently replayable from this extract**. Obtain independent clean pinned replay with observed warnings, axioms and exit statuses. No paranoid run claimed.

**Other dispositions.** R18P2 / P07f-P2, v6M3,P2, S10e/.8: abstract regimes and boundary pass; flux time, boost, loss, dummy index and coefficient index are distinct. Keep numbered comparisons. The different snapshot's step-count issue in [report 6](endpoint-deficit.review6.md#L110) is not evidence for (6); do not transfer its scans or infer optimizer uniqueness from them. R7,S10a/.2; R9,S10c/.3/.10: separate from FRW, stationary P05, propulsion and verified-pipeline claims. R10–17,19 and S01a–c, S02a–d/d.1, S03a–e/e.1, S04a–d, S05a–d/c.1–2, S08a–e concern other reductions; no sibling issue closed. S11a/a.1, b/b.1/b.2 including a–f, b.3–4, S10.9: no cosmology, order-reduction or weighted-gravity law is a premise; those source gaps remain unchecked here. S12a–c: this is the independent **physics** role only. Require separate correctness on these bytes; recheck affected sections on any revision. **R8/S10.5 HOLD** for human QFT-on-curved-spacetime review of the prescription, fields, state, renormalization, conservation and scales. Two agent reports are not peer review.

## 9. Attached independent calculation

I ran the following original JavaScript in isolated eval (Bun 1.5.0), no imported project or evidence code. Reproduce by feeding the block to **bun -** on standard input. The frame calculation uses arbitrary spatial gradient entries, symmetric spatial Hessians and independent material derivatives. Polarizing the quadratic gradient terms (basis and pair sums), plus a linear derivative basis, suffices because the curvature polynomial contains just those orders. The flat control has zero such inputs identically. The separate linear-symbol test uses selected covectors only. Small dyadic tensor arithmetic and integer rational comparisons are exact here; normalized midpoint convolution and transformed two-node Gaussian panels for the illustrative .14i bisection are floating diagnostics, not enclosures. The latter uses $h_o=\tan^2\phi$, $|dz_c|=r\sin(2\phi)d\phi/2$ and integrates the passive part exactly. No numerical result proves a uniform launch statement.

~~~js
const D=[0,1,2,3], S=[1,2,3], sign=[-1,1,1,1], sum=f=>D.reduce((u,i)=>u+f(i),0);
const square=f=>D.map(i=>D.map(j=>f(i,j))), zero=()=>square(()=>0);
let tests=0;
function eq(x,y){if(x!==y)throw Error(x+' != '+y);tests++}
function tensor(g,h){
  // g[i][j] = partial_i b^j, h[l][i][j] = D_l g[i][j]; row/column 0 padded.
  const C=(x,a,b,c)=>(a?0:-x[b][c])+(b?0:x[a][c]);
  const F=(x,a,b,c)=>(C(x,a,b,c)-sign[c]*sign[a]*C(x,b,c,a)+sign[c]*sign[b]*C(x,c,a,b))/2;
  const H=(a,b,d,c)=>F(h[a],b,d,c)+sum(l=>F(g,b,d,l)*F(g,a,l,c));
  const R=(a,b,d,c)=>H(a,b,d,c)-H(b,a,d,c)-sum(l=>C(g,a,b,l)*F(g,l,d,c));
  const ric=square((b,d)=>sum(a=>R(a,b,d,a))), tr=sum(i=>sign[i]*ric[i][i]);
  const G=square((a,b)=>ric[a][b]-(a===b?sign[a]*tr/2:0));
  const E=(x,i,j)=>(x[i][j]+x[j][i])/2, A=(i,j)=>(g[i][j]-g[j][i])/2;
  const k=sum(i=>g[i][i]), k2=sum(i=>sum(j=>E(g,i,j)**2)), dk=sum(i=>h[0][i][i]);
  eq(G[0][0],(k*k-k2)/2);
  for(const i of S){
    eq(G[i][0],G[0][i]);eq(G[0][i],sum(j=>E(h[j],i,j)-h[i][j][j]));
    for(const j of S){
      eq(G[i][j],E(h[0],i,j)+k*E(g,i,j)+sum(l=>A(i,l)*E(g,l,j)+A(j,l)*E(g,l,i))
           -(i===j?dk+(k*k+k2)/2:0));
      for(const s of S)eq(-R(i,j,s,0),E(h[j],i,s)-E(h[i],j,s));
    }
  }
  if(S.every(i=>S.every(j=>j===1||(!g[i][j]&&D.every(l=>!h[l][i][j]))))){
    for(const p of [1,-1]){
      eq(G[0][0]+2*p*G[0][1]+G[1][1],p*(h[2][2][1]+h[3][3][1])-g[2][1]**2-g[3][1]**2);
      for(const c of D)eq(F(g,0,0,c)+F(g,1,1,c)+p*(F(g,0,1,c)+F(g,1,0,c)),c?p*g[c][1]:g[1][1]);
    }
  }
}
const slots=S.flatMap(i=>S.map(j=>[i,j]));
for(let p=0;p<slots.length;p++)for(let q=p;q<slots.length;q++){
  const g=zero(); for(const k of new Set([p,q])){const [i,j]=slots[k];g[i][j]=1}
  tensor(g,D.map(zero));
}
for(const [i,j] of slots)for(const l of D)if(l<=i){
  const h=D.map(zero); h[l][i][j]=1;if(l)h[i][l][j]=1;tensor(zero(),h);
}
console.log('frame equalities',tests);
// Coordinate first variation, wave covector q; perturbation has h_0j=h_j0=-b_j.
const waves=[[1,1,1,1],[2,3,5,7],...D.map(i=>D.map(j=>+(i===j)))];
for(const q of waves)for(const j of S){
  const H=square((a,b)=>-Number((!a&&b===j)||(!b&&a===j)));
  const d=sum(l=>sign[l]*q[l]**2);
  const ric=(a,b)=>sum(l=>sign[l]*(q[a]*q[l]*H[l][b]+q[b]*q[l]*H[l][a]-q[a]*q[b]*H[l][l]))/2-d*H[a][b]/2;
  for(const i of S)eq(ric(0,0)+2*ric(0,i)+ric(i,i),(i===j?d+q[0]**2+q[0]*q[i]:0)-(q[i]+q[0])*q[j]);
}
console.log('including linear symbol',tests);
const gcd=(x,y)=>y?gcd(y,x%y):x;
let n=1n,d=1n;
for(let j=7n;j>=0n;j--)[n,d]=[(2n*j+1n)*d,(4n*j+8n)*d-(2n*j+5n)*n];
let t=gcd(n,d);n/=t;d/=t;
const M=248n*d-54n*n, P=108n*d-81n*n, Q=864n*d;
const a=400n*73n*M*M+(200n*73n*P+600n*M)*Q, b=73n*Q*Q;
const factor=gcd(a,b), loose=749568n*4672n*3520n;
console.log('moment cap',String(n),String(d),'F floor',String(a/factor),String(b/factor));
console.log('floor 1e12 F_lower',String(10n**12n*a/b),'D',String(loose));
const mul=(x,y,k)=>x[0]*y[k]+(k?x[k]*y[0]:0)+(k===2?2*x[1]*y[1]:0);
const c=[7,40,600,6000], v=[2,7,40];
function step(x,m,u){return x.slice(1).map((_,k)=>u*mul(v,x.slice(1),k)+m*mul(c,x,k))}
const r=step(c,12,2), g=step(r,16,1), z=step(g,20,1);
console.log('plateau',r.join(),g.join(),z.join());
for(const cap of [loose,BigInt(Math.max(z[0],r[0]**2))])
  console.log('integer floor using 55.03362',String(5503362n*10n**27n/cap));
for(const N of [3072,12288]){
  let norm=0,X=0,Y=0;
  for(let j=0;j<N;j++){
    const v=(2*j+1)/N-1,s=2/3-v,h=Math.exp(-1/(1-v*v));norm+=h;
    X+=h*(32-12*s*s+3*Math.abs(s)**3);Y+=h*(-24*s+9*s*Math.abs(s));
  }
  const m=X/(96*norm), p=Y/(96*norm);
  console.log('sample',N,[m,p,400*m*m-200*p+600*m/73].map(x=>x.toFixed(10)).join());
}
const mul19=(x,y,k)=>x[0]*y[k]+(k?x[k]*y[0]:0)+(k===2?2*x[1]*y[1]:0);
const b19=[1.5,7,34], c19=[7,34,250,3750];
function rec19(x,n,s){return x.slice(1).map((_,j)=>s*mul19(b19,x.slice(1),j)+n*mul19(c19,x,j))}
const r19=rec19(c19,3,2), g19=rec19(r19,4,1), h19=rec19(g19,5,1);
console.log('axial parity',r19.join(),g19.join(),h19.join(),String(2n*5503362n*10n**27n/BigInt(2*h19[0])));
// Independent illustration of .14i only. Use h_o=tan^2(phi); integrate by Gaussian two-point panels.
for(const N of [256,1024]){
  const u=1/12, J=14.226877, p=Math.atan(Math.sqrt(u)), m=1-u/2;
  let lo=0, hi=1, t, mu;
  for(let s=0;s<66;s++){
    t=(lo+hi)/2;
    let A=m*Math.sqrt(t),B=m/Math.sqrt(t);
    for(let i=0;i<N;i++)for(const k of [-1,1]){
      const a=p*(i+0.5+k/Math.sqrt(12))/N, f=Math.sqrt(Math.tan(a)**2+t);
      const dz=(1+u)*Math.sin(2*a)*p/(4*N);
      A+=f*dz; B+=dz/f;
    }
    mu=J*Math.sqrt(t)/A;
    if(A*B>J/6)lo=t;else hi=t;
  }
  console.log('illustrative outer',N,Math.min(t/240,u*mu/9600,11/(84*(5184*J/mu+36/t))).toPrecision(9));
}
~~~

Observed output:

~~~text
frame equalities 3246
including linear symbol 3300
moment cap 5914609 37366817 F floor 65429057588674113076525 1188892483511476961808
floor 1e12 F_lower 55033620361889 D 12326975569920
plateau 748,9680,183200 103136,1997040 18433120
integer floor using 55.03362 446448682305266862355
integer floor using 55.03362 298558355829072886196151275
sample 3072 0.2771580707,-0.1102435944,55.0533688694
sample 12288 0.2771580707,-0.1102435944,55.0533688694
axial parity 249,2654,37998 10953,183751 658981.5 8351314869992556695445926782
illustrative outer 256 9.81927352e-8
illustrative outer 1024 9.81927352e-8
~~~
