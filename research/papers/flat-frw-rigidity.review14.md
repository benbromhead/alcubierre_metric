<!-- review: correctness 33e7cb84a8ed024eb01e8bd263947e36eefc9d8ba6c9fd17434026e10b3ff485 -->
# Flat Friedmann charts v8 — independent correctness review

**Verdict: retain the flat theorems and the analytical bracket; clarify the zero-data comparison; hold submission.** FlatMathVIII, GPT-6.3 Astra, independent correctness agent, **not** human peer review. I found no counterexample to the stated rigidity partition. The separate large-ratio integral passes my analytical check, not a formal verification. Independent pinned replay and a **human specialist in QFT on curved spacetime** remain required before submission.

**Abstract.** I checked smooth positive scale on the entire cosmic axis, full Euclidean sections, one null geodesic affinely complete both ways in that chart, global NEC on the residual of the fixed unreduced tensor and no extra radiation. The recorded $9/11$ cut implies $F\ge2/11$; the exponential shows why a Cauchy chart alone does not suffice. Without either metric test, universal staticity holds exactly for $\alpha=0$ or $\beta+9\alpha\le0$; under residual WEC or DEC replace $\alpha=0$ by $\alpha\le0$. I get $117819/59273<c_{\rm flat}<2.47975$ for variable coefficients, not an optimum. Strict III has $\inf F=-.76230742$, $D_2^{(\alpha)}=1.14429136\ldots$; the unshifted scalar expanding solution has $c_*=12,\inf F=-5$ and both rates exceed $.1$. **Outside the paper**, on that expanding family as $\beta/\alpha\to\infty$, the past-normalized magnitude $-\sqrt\beta\,\mathcal I(G)$ tends to a number strictly between $2$ and $\sqrt5$; my quadrature gives about $2.01627734$, not an enclosure.

**Evidence.** I hashed the complete [draft D](flat-frw-rigidity.md) as in the marker. The original tree held [v7](https://github.com/benbromhead/alcubierre_metric/tree/979b70976319c055552c98a42d8d966e92d48b0c/research/papers) `a16904c0e7394bc586535147a11c545895bda8b1d0515f5e4a49453465a5dba8` and the prior [correctness](flat-frw-rigidity.review12.md) / [physics](flat-frw-rigidity.review13.md) reports `eaf0539bf72f/f6a5d4a2fd32` (SHA-256 prefixes). They are not v8 assessments. I hashed [J, lines 1–79 including LF](../../logs/20261231T100002Z.md#L1-L79) here as `d27b818bffd6e11c9454e049098dde38beea30576ce52cd2649c8813c66912ed` (no matching original-tree path). J is **not part of D**. I used [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [v7 closeout](../../logs/20261230T190002Z.md#L198-L255) `b69a85403894`, [mirror](../../logs/20261230T210003Z.md#L192) `40d9e800e1a1`, [rates](../../logs/20261231T060002Z.md#L7-L44) `ac85a7ff8c5d`, [scalar and moments](../../logs/20261231T070003Z.md#L7-L43) `7cda394fda16`. Prior prose and calculations were leads, not executable inputs.

| Notation | Meaning here |
|---|---|
| $a,t,H,h,\ell$ | scale factor, cosmic time, $\dot a/a$, positive rate unit, affine time $d\ell=a\,dt$ |
| $G,T^Q,S_{\rm cl}$ | Einstein total, prescribed local tensor, residual $G-T^Q$; transfer changes the last two |
| $\rho,p,N$ | residual density, pressure, sum |
| $A,B,R,U,f,F$ | temporal and spatial mixed Ricci eigenvalues, scalar curvature, $R/6$, $1-\alpha R/3$, $f-2\beta H^2$ |
| $c_*,D_j^{(\gamma)},D_j$ | joint supremum (4); $\lvert\gamma\rvert^{j/2}\Vert \partial_t^j\dot H\Vert _\infty/\Vert \dot H\Vert _\infty$ for $j=1,2$; larger-length value |
| $b_9,\Psi,J_H,\Omega$ | $\beta+9\alpha$, (12), numerator in (13), $J_H/a^3$ |
| $L,E,x,P,g,w,r$ | actual $\alpha h^2,\beta h^2$; for polynomial bounces $(H/h)^2$, speed factor, $(1-x)P$, $N/(2h^2g)$, $\rho/h^2$ |
| $C_r,J_r$ | absorbed radiation constant; $a^4(1-x)$ on polynomial flows |
| $k,K,s,\tau,y,b,p_A$ | positive $\beta/\alpha$, $\sqrt k$, $t/\sqrt\alpha$, $t/\sqrt\beta$, $\sqrt\beta H$, $dy/ds$, $dy/d\tau=Kb$ |
| $u,v,m,d$ | on expanding A: $y/K,b/y,\Vert du/ds\Vert _\infty,\max(3/2,K)$ |
| $z,\mathscr E,e,P_e,T,I,\mu_e$ | on A in J: $\log a$, $y(v^2-1+y^2/3)$, limiting energy, speed square at energy $e$, normalizer, action, height law |
| $q,c,\ell_P,\kappa$ | half-gap and midpoint of the two nonnegative roots in J; Planck length; full source-action coefficient |

Other indexed quantities are D's local symbols at the cited equations. In particular D §4.2’s capped ratio is written $K_c$ below, and a prime in the orbit discussion means $d/ds$.

## 1. Reduction and rigidity attacks on D

**Metric to signs.** In the orthonormal frame $e_0=\partial_t, e_i=a^{-1}\partial_i$, $[e_0,e_i]=-He_i$. The Koszul formula gives only $\nabla_i e_j=H\delta_{ij}e_0$ and $\nabla_i e_0=He_i$ for spatial indices. Including the bracket term in curvature gives $A=3(\dot H+H^2), B=\dot H+3H^2$, $R=A+3B$. Schouten is $H^2g_{ab}/2-\dot H(dt)_a(dt)_b$; two different metric coefficients would express rank four as a difference of ranks at most one. This also works at an Einstein point. The Schouten coefficient is not $B$. I get time components $-6H\dot R+3R\dot H,-3H^4$ for the first and third tensors, spatial Hessian $-H\dot R$ times the spatial metric and $H^{(3)}_{ll}=-2H^2R_{ll}$ on a null vector $l$. Thus
$$
 \rho/3=H^2-\beta H^4+\alpha(\dot H^2-6H^2\dot H-2H\ddot H),\qquad N=-2F\dot H-\ddot f+H\dot f.
$$
The attachment checks all components of (6) and $\dot\rho=-3HN$ including at $H=0$. The Hessian acts on $f$, not $F$. No radiation or prescribed fluid follows from conservation.

**Focusing.** Nullity and the time equation conserve nonzero $a\,dt/d\ell$ before normalization. Both infinite ends make the new affine clock invertible onto the line. The second affine derivative of $f$ is $(\ddot f-H\dot f)/a^2$. The cubic in (8) cancels $4\beta H^2\dot H$ and gives the negative cross coefficient of (9). At $9/11$ the floor $8/11$ for $f$ and absolute cubic weight at most one give the stated $1/20$ Riccati constant; $\beta\ge0,F>0$ instead gives $11/36$ by (10). Reciprocal escape in the direction retaining strict sign excludes every nonzero value. The spatial and scalar inequalities forbid $3|\beta|H^2$ or $12|\alpha|H^2$ above $c_*$ by integration of the reciprocal quadratic to infinity, hence $F\ge1-c_*$. The $(L,E)=(.1,.05)$ exponential separates the two metric tests before completeness, not the rigid solution sets.

With $\beta\ge0,F\ge0$, an interior zero of nonnegative $f$ has zero derivative; the twice-integrated inequality in §3 contracts the local supremum on either side. Otherwise the last completed-square coefficient is at least $11/9$ even at $F=0$. Identical vanishing forces $\beta=0$ and the scalar Riccati equation; poles and lost ends leave exactly the positive-$\alpha$ half power. For positive $\alpha$ a positive-$\dot H$ interval with the strict signs propagates after orienting toward increasing $\dot U/a$. Then $a^4\dot H$ increases, forcing expansion, $\dot a\ddot a\gtrsim a^3$ and $\dot a^3\gtrsim a^4$, impossible globally. At negative $\beta$ the equality escape with constant $U$ and $F=0$ on a rise is impossible. The other negative signs are covered by the wedge, not a sign reversal in (10).

**Ends, including equality in the wedge.**

* At $\alpha=0$ the clipped rate is locally absolutely continuous and nonincreasing, even through the clipping levels. A nonzero sign loses an end. For bounded $H$ and negative $\alpha$, adjacent translated bump means bound monotone $\Psi$, giving $\dot H\in L^2$. Vanishing unit oscillation then puts each connected end cluster set in a finite level set of $P_H$, also when $\beta=0$. Completeness and $\beta H^2\le3/2$ order the two primitive limits opposite to monotonicity.
* With $b_9\le0$, orient a nonzero (13) toward $J_H\le-\epsilon a^3$. For $\alpha>0$, $\dot B>0$ where $H\ge0$ excludes nonnegative local maxima. Eventual nonnegativity gives $(a^3)^{(3)}\gtrsim(a^3)^2$ with summable doubling times. Thus eventually $-H>0$ with liminf zero. Either local minima approach zero or after a low record the function cannot rise again; in the latter case first upward hits of negative derivative levels tending to zero suffice. These give a **limsup** bound on density. Monotonicity makes $\rho\le0$, and the increasing primitive $\dot z_a-3z_a^2/2$ for $z_a=-H$ must stay negative by pole comparison. Its bounded increase implies integrable contraction, bounded $z_a,\dot z_a$ and hence $H\to0$ with $a$ bounded below. Bump means of $J_H$ cannot stay negative by a fixed amount.
* For $\alpha<0$ and finite future $\Psi$, unit oscillations vanish and the transferred derivative means are $o(1+|H|)$, too small even against linear growth at zero $\beta$. Thus $H$ is bounded and converges. Bounded $J_H$ **means** and comparable unit scales give an upper bound on $a$, so the rate limit is zero and $\Psi\uparrow0$. The bounded derivative and bounded unit means of $\dot H+3H^2/2$ control $\dot H$. Integration by parts on $\ddot H/(2-4\beta H^2/3)$ costs bounded endpoints and $O(\int\dot H^2)$, yielding the lower scale bound and the same contradiction.
* In the divergent case the rescaling gives $J_H+\Psi=6A_-HU$ and $(\mathcal E_e)_{s_e}=\delta_e u_e n_e-4p_e\mathcal E_e/3$. Positivity of $R_e$ caps **positive** $u_e$; dissipation caps energy, and $(u_e^2)_{s_e}\le1/(4A_-)$ bounds growth. On the positive set with $12A_-u_e^3>1$, at $v_e=1/(6A_-u_e)-2u_e^2$ twice the energy is at least $(u_e^2+1/(6A_-u_e))^2\ge v_e^2/4$; more negative speeds only help. For smaller $u_e$ the quartic bound suffices. The positive-part integral therefore controls $\int_+v_e^4$ by $O(1+I_e)$. In summing log derivatives over possibly infinitely many components, internal endpoint values of $\log R_e$ vanish; on every compact interval its derivative is absolutely integrable. Only an upper bound on the final boundary value is needed.
* Vanishing unit costs would force uniformly small $u_e$ on the last halves by the one-sided square bound. There $R_e,v_e$ stay bounded, $\int n_e\to0$, and $v_e$ has bounded total variation. Integration by parts in $\int v_e(u_e)_{s_e}$ gives $\int v_e^2\to0$, then $\int p_e\to0$. The distributional second equation would say $0=-\delta_e$. This does not require strict quartic dissipation at $b_9=0$. Where $I_e\ge\epsilon_e s_e$ the affine density decays exponentially times a polynomial; on the complement the positive-part gain is $O(\epsilon_e+\sqrt{\epsilon_e})s_e+o(s_e)$ against a fixed linear loss. Choose the cutoff small once; these estimates work even if the cases alternate.

Outside the wedge with nonzero $\alpha$, the two endpoint brackets of (15) have the needed signs near reciprocal power three on the indicated side, then choose the limiting rate large. For $\alpha<0,\beta>0$ density alone prevents $\beta H^2>1$: orient toward growth of $|H|$, weaken either drag sign to plus, and the barrier $\partial_t|H|=k_a|H|^2$ is crossed and cannot be crossed back for $k_a(3+2k_a)<d_a$. The bounded test now applies with NEC. At positive $\alpha$ use the strict DEC powers for ratios in $(-9,0)$, half power at zero and zero-residual A for *every* positive ratio. Nonzero matter is not required.

**Joint amplitude.** I get the plus $4(1-r_m)\beta H^2\dot H$ correction for cubic fraction $r_m$ and (14)'s determinant $2v_m-1-v_m^2/4-3s_m(M-z_m)\zeta$. The capped ratio $K_c=1$ gives an inequality rather than coefficient equality; $\zeta+\xi\le1$ and $\xi\le1$ suffice. Concavity on each upper segment reduces the check to the two ends and join. The left gap times $D_K$ is $3s_m10^{-6}$ and $67/125>4-2\sqrt3$ handles the right. My least join controls start at $.0047285063,.0000304597,.0022570240$ (floored). Each exponent is constant along a profile. Bounded trace and positive determinant give uniform coercivity and reciprocal escape. Continuity on finitely many closed branches gives one common improvement, hence **strict** lower endpoint. The negative weighted sum after adding the square at $189/95$ survives inward perturbation. Varying $\ddot H$ controls the direction and (6) solves for $\dddot H$ locally, not globally. This obstructs only that pointwise multiplier method.

## 2. Expanding and bouncing examples

**Family A.** In the [early calculation](../anec/round1/frw.md#L21-L22) and [audit](../anec/round1/verify-frw.md#L48), zero denotes spatial curvature and their coefficient ratio is $1/k$. Do not import early uniqueness or confuse A with thermal A′. With $y=u_A^2$ I get $\partial_\tau^2u_A+3u_A^2\partial_\tau u_A=ku_A(1-u_A^4)/4$. After departure a negative energy sublevel is compact on the positive arm and excludes zero. The invariant zero-loss limit is $(1,0)$. Since $H>0$, conservation forces zero pressure too. Squaring the saddle mode gives $H\sim\mathrm{const}\,e^{t/\sqrt\alpha}$, consistent with the linear trace. Both zero limits of $H/a$ and exponential estimates give absolute convergence and $\mathcal I(G)=-2\int H^2dt/a<0$. Normalizing $a(-\infty)=1$ does not choose a finite observer: for unit energy at a finite slice multiply by its scale; divide further by $8\pi G_N$ for physical stress.

**First visits and rates.** Strict loss on every nontrivial interval makes later absolute speeds smaller at fixed height. At zero speed below one acceleration is positive; above one the potential excludes a return to a first maximum. The integrated first-rise constraint is
$$
 b^2=y^2-y^4/3-(6y/K)\int_0^y b(\xi)\,d\xi .
$$
For comparison speed $V$ the defect drives $(b^2-V^2)/y$ with damping $6y/[K(b+V)]$, finite at zero. For $V=y(1-dy/K)$ the defect divided by $y^2$ is $(1-d^2/K^2)y^2+(6-4d)V/K$, nonpositive. Using slope parameter $K$ instead when $K\le3/2$ gives $b\le y(1-y)$; no finite arrival at one. Thus $p_A+j y^2\le Ky+(j-K)y^2$ for $j=1,2,3$ with increasing right sides. This proves the unattained $c_*=12/k,\inf F=-1-4/k$ there. At $K=3/2$ I get $-6/(5\sqrt\beta)$ for the integral, $16/3,-25/9$ for cost and multiplier, $(2/(3\sqrt3),1/2)$ on $\sqrt\alpha$, $(1/\sqrt3,9/8)$ on $\sqrt\beta$.

Above that seam the focus has nonzero limiting angular speed in rotation coordinates. Each signed product has nonzero differential there, so crosses its limit. On the first rise $-KF'/(2y)=b^2/(2y^2)+(2K+1/K)b+(1-y^2)/2$ is positive through one and negative at the first peak. At a zero $b'=-(2K+4/K)yb<0$; the right side increases in speed and decreases in height. This gives a unique minimum before the turn, strictly better than any return.

* At $k=1$ the cubic upper barrier has positive defect $y^4(1-y)(7-5y)/4$ and maximum $1/(3\sqrt3)$. At $1/6$ its primitive gives $b^2>493/31104$, $b'>673/10368$. A forward lower parabola with curvature $-\|b''\|_\infty$ must stay below $\|b\|_\infty$. Hence $D_1>.33728,D_2>.16448$.
* At the first-rise speed maximum $6m=v^2+1-K^2u^2\le2$; energy also gives $Km\le\sqrt3/2$. At $u=1/(4d)$, $v\ge3/4$ and $u''/u$ increases in $v$ on that range. Retaining drag gives $D_1^{(\alpha)}\ge(3/4-9/(16d))/(4dm)$. The lower expressions meet at $d=3\sqrt3/2$, yielding $\sqrt3/8-1/16>.154$. At $K\ge3/2$, $u=1/(2K)$ gives $Km\ge1/4$, so at the maximum $-u'''/m=v^2+K^2u^2\ge1/2$. Otherwise $u=1/3$ gives $m\ge1/6$ and $-3u'''=5v^2/2-2v+1/2+(2v-1/2)K^2/9\ge1/8$. Since $3m\le1$, both cuts fail independently on $\sqrt\alpha$. In the monotone regime $(\partial_s+3u)(1/u)=3-u'/u^2>1$ above one controls $|u''|$ there; below one both terms are bounded by one. Thus $|u'''|\le4$, and $6K,24K^2$ on $\sqrt\beta$ allow both short tests alone through $1/60$.
* The $3y^3/K$ loss bound through $1/\sqrt2$ gives the stronger $>.2845$ first test at $K\ge10$. On fixed interior heights first speeds tend to $y\sqrt{1-y^2/3}$. Hence first peak tends to $\sqrt3$, $\min F\to-5$, $\|b\|_\infty\to\sqrt3/2$. On **all** visits $b'+3yb/K$ lies between $y(1-y^2)/2$ and $y(1-2y^2/3)$, and $b''=(1-2y^2)b+O(1/K)$ uniformly. First turn and first visit at $y^2=(5+\sqrt{19})/4$ saturate the limiting envelopes at different events. This gives $2,3.04885\ldots$ on $\sqrt\alpha$, **not** on the longer length where the factors are $K,K^2$.

**Fixed ratio.** Failure of $M_+^2+9M_+\ge3k/4$ would give $0<M_+<k/12$. On small rises under that contrary bound $\partial_\tau(a^3\partial_\tau p_A)>0$. Take the last small level before its first doubling; follow a rise back to zero speed or to an infinite past with finite integrated speed. Earlier smaller speeds give positive starts with nondecreasing speed by the mean value theorem. At a transverse zero orient to nonnegative acceleration and start strictly after the crossing. Each rise reaches $1/2$; monotone density bounds the singular term in the integrated constraint, cancelling the initial square divided by the starting height. On $[1/2,\sqrt{3/2}]$ the lower bound stays positive for sufficiently small starts. Passing starts to zero at fixed ratio gives the contradiction. For near-optimal costs the [R19 refinement](frw-classification.md#L412-L445) bounds squared speed backwards by $k(y^2-y^4/3)+O(Ky)+p_A(s_A)^2+ks_A^2$. The envelope is at least $y/\sqrt2$ there before multiplying by $K$, so the first error costs bounded speed; absorb the linear initial-speed loss in its square. Evaluating $\int_0^{\sqrt{3/2}} y\sqrt{1-y^2/3}\,dy=1-2^{-3/2}$ gives correction $9(1-\sqrt2)$ to $3\sqrt3K/2$. Return visits on A cannot enlarge this upper estimate. This is not finite-ratio optimality.

**R14v8M1 (minor, §5.2 after the fixed-ratio display).** Scope “zero speed and acceleration at a zero rate give the static solution” explicitly to the **regular $N=0$ equation with zero load**. A strictly positive constant load is incompatible with those data, since at $y=0$ one has $k\beta\rho/3=p_A^2$. In the [separate loaded comparison](../../logs/20261230T150002Z.md#L17-L36) $p_A(0)>0$; setting it to zero gives the static solution, not A. For general residual NEC the three zeros do not imply local uniqueness: $H=t^3$ at positive $\alpha$ gives $N(0)=12\alpha>0$ by (6). This is a local check, not a global counterexample. The small-load squared-speed difference has derivative minus the load parameter squared divided by height at any zero, with logarithmic gain from integrating the reciprocal sum of speeds. No new verification here of the external optimization prefactor or its onset; D expressly does not use it.

**Bounces, scales and matter.** Take the endpoint pairs $(\dot H,H^2)/h^2=(\nu,0),(0,\nu^2)$ in each power's four affine expressions before absolute values. The central sign costs $12\nu^2/(6\nu-2)\ge8/3$ via the scalar end above $1/3$; at $1/3$ it fails, below it the time product exceeds $9/2$. Equality requires $\nu=2/3,L=1/2$, but the tail and center allow $E=9/8+\delta_b$ through $\delta_b=5/24$. The signed sech field reverses velocity and satisfies its equation even at the turn. The constant-field case does not determine a mass. Each active length gives $(4\sqrt{|\gamma|h^2}/(3\sqrt3),2|\gamma|h^2)$, not A01i's pointwise ratio. At the same limiting rate with $(\alpha,\beta)h_\infty^2=(.4,.9)$, reciprocal powers $.5,1$ share constant density $.3h_\infty^2$ but the latter adds $.9h_\infty^2/a^4$; both have $(4.8,-2.4)$ for cost and infimum. This is not uniqueness at fixed source.

From (6), $r/3=x-Ex^2+Lg(g-6x-4xg_x)$ and $w=-r_x/3$. Use reference products below, then multiply cost, $1-\inf F$ and both derivative entries by any listed common scaling. The derivative entries are lower probes unless explicitly bounded as norms.

| Flow | Cost; active product | $\inf F$ | $(D_1^{(\alpha)})^2,D_2^{(\alpha)}$ |
|---|---|---|---|
| Original | $(2.4929,2.493)$ scalar | $-.753125$ | $>.341,\ \ge1.2138885$ |
| I (.12, including $.999$) | $2.489523609375$ time | $-.751371875$ | $>.3406,\ \ge1.2126746115$ |
| II (.15) | $2.4842169$ time | $-.77436$ | $>.3254,\ \ge1.1600115048$ |
| Strict III | $(2.47974946,2.47974949)$ scalar | $-.76230742$ | $(.3195775,.352722),\ =1.14429136389127987284$ |
| .30 at $4.5\le k\le6.17$ | $5.3946$ time | $1-4L-1.998$ | $>.2277,\ >.746$ |

I get the original peak bracket from the quadratic upper tangent at $.87$. The II time margin exceeds $1.566\cdot10^{-8}$. The [III list](frw-classification.md#L392-L400) with the distinct strict pair beats the time peak $2.47974931813245$ at $.8775$. The signed second derivative's smallest control equals its center value and outweighs the positive controls. The longer-length **squared** first and unsquared second ratios multiply by $E/L$, giving $D_1>.8597,D_2>2.6466$ on III. The [.30 comparison](frw-classification.md#L406-L410) interpolates in $L$, not $k$. Every nonstatic complete flat witness with residual NEC under the fixed law fails the joint test already by amplitude. Zero profile gets zero ratios; zero coefficient supplies no length. Do not divide by an unbounded norm.

**Changing the split.** Subtract $4C_r/(3a^4)$ from $N$. A zero, or the original speed's faster tail $2P(1)>4$, excludes positive transfer. For I–III, $P(1)=2$ makes $(\log J_r)_x=(2-P)/g$ regular. The lower factors $.8,.8,.6$ and controls of $2Pw$ suffice through $.00015$ for I, $.00008,.00003,.000002,.0000002$ in decreasing II scales and $7.5\cdot10^{-8}$ for III; do not exchange these. The normalized margin, not the null sum, stays positive at the ends. The density gap loses only $C_r/(3a^4)$. The pressure slope probes exclude a causal single differentiable barotrope, not a scalar. On the signed angular line the scalar derivative squared is $2w/P$ (use changed $w$ after transfer); positive periodic derivative gives smooth invertibility. Endpoint curvature $h^2P(1)(3-P(1))$ is no interior bound; the attached negative floors are **point values**, not minima. At saturation all field velocities vanish and differentiating the equations gives $\partial_{ht}^3 n_r=-9(H/h)\partial_{ht}^2 n_r$; no transfer of the strict construction to contact or singular $P(1)=1.9$ endpoints.

At $C_r<0$ on the half power, $h^2\le|C_r|$, $\max(|L|,|E|)\le.001$, I get $c_*\le.003$, $\inf F\ge.9985$, longest ratios $<.025,\le.002$ if active. The central shifted parameter exceeds $.33$ and the DEC gap is positive. This **does** allow simultaneous smallness but changes the law. $C_r=-3h^2/4$ at zero coefficients gives vacuum residual; no fixed amount repairs the unit power there since $a^4\dot H$ is unbounded.

**Global signs.** Bits are NEC/WEC/DEC/SEC: 1 holds, 0 fails somewhere, ? unknown. In addition to NEC test $\rho,2\rho-N,3N-2\rho$ respectively. A nonstatic complete chart must have a rise, so $G$ and, given residual NEC, $T^Q$ each fail all four. For strict negative-$\alpha$ powers the maximum density is negative. For positive $\alpha$ with $5/2<d_b<3$ the gap decreases or is concave with positive center; the tail decides DEC just as WEC. Central SEC has sign of $\alpha h_\infty^2d_b(5-2d_b)-1<0$.

| Example or stated split | $G$ | residual | model |
|---|---|---|---|
| Static |1111|1111|1111|
| Both positive-pair exponentials and full extensions |1110|1110|1110|
| Zero-coefficient exponential / unit power |1110 / 0000|1110 / 0000|1111|
| Half exception $(3,0)$ in cost and infimum; minimizing powers $(8/3,-8(1+\delta_b)/9)$; WEC powers, same-rate pair |0000|1110|0000|
| Strict powers negative $\alpha$ |0000|1001|0000|
| Strict powers positive $\alpha$, $\beta h_\infty^2\le1$ / above |0000|1110 / 1000|0000|
| Polynomial rows and stated positive transfers; changed small half power; positive constant loads |0000|1110|0000|
| Small half power before negative transfer |0000|0000|parameter test below|
| A; unit radiation power $(6,-3)$ through complete transfer |0000|1111|0000|
| Compact [21], both assignments |0000|0000|0000|
| Five round witnesses; pulse lenses / ambient continuations |0000|1110 / 0000|0000|
| Residual NEC only |????|1???|????|

Original half-power model NEC iff $L\le0,2L+E\le0$ by factoring the sum; then WEC and DEC iff $E\ge0$, SEC iff $E\le0$ by endpoint and gap tests. Radiation alone is 1111 at nonnegative coefficient, 0000 otherwise. Unspecified quantum state ????. On [21], $\alpha=0$, $\beta=2\alpha_W/M_W^2>0$, cost $6\beta h_\infty^2$, infimum $1-2\beta h_\infty^2$ and rates $8h_\infty\sqrt\beta/(3\sqrt3),8\beta h_\infty^2$. Even at small scales the residual fails at the waist. Positive direct radiation worsens this; the alternating bound $1-\vartheta^3\le6e^{-z_W}$ and $L_Wh_\infty>8$ give $d_W/(12\alpha_W h_\infty^4)<45/128$, too little to restore model NEC at squared tangent $1/2$.

**Domains.** On the conformal slab, straight null projections saturate distance; absolutely continuous timelike competitors have strictly smaller displacement. Finite conformal travel also gives Cauchy slices, not affine completeness. A positive scale floor bounds geodesic velocities by spatial momenta and norm, then positions on finite intervals, giving smooth continuation of all causal types for static, powers, polynomial flows and A. A short geodesic to a boundary point in a convex normal neighborhood excludes proper connected same-dimensional smooth extensions. The equal $.05$ exponential passes numerically $(.6,.7,0,0)$ but $\ell>-1/h$. Its hyperboloid extension preserves tensors and tests, is complete by the linear ambient geodesic equation and smoothly inextendible; finite spherical arcs are shorter than $\pi$. This does not repair the flat chart. In [21] the period is four times conformal duration, so translated lifts cannot shorten a null segment.

The [round comparison](frw-classification.md#L599-L606) drops flatness. The hemisphere loses paths at the equator; full spheres have unchanged signs, a scale floor, conserved spatial momentum norm and duration below the cut. They are complete, smoothly inextendible and achronal on null lines. I checked the quoted enclosures against R19, not a new search: ratios 7–10 and 10–28 have $\inf F$ in $[.01,.09)$ and $[.0065,.04)$, costs above $2$ and $1.8$, $\alpha$-length tests on $Y_c$ above $(.30,.37)$ and $(.24,.15)$ respectively. Neither passes. [Closed v8](closed-frw-rigidity.md#L257-L283) `2a686e0c53ab` needs whole-axis, full sphere, duration at most $\pi$, negative $\alpha$, positive ratio for the quoted shifted bounds: $17/6$ WEC, $51/2$ under $9/11$, all ratios at $3/4$, and floor formulas meeting at $5/14$ for $2\chi_c-4=9/8$. Not a flat result or general positive-sign theorem.

The [pulse](small-curvature.md#L583-L596) `852acfa7821e` and [mirror](non-frw-anec-counterexamples.md#L382-L443) `4269cb3878d7` lose homogeneity. Proper open images, not proper maps, retain a sheet of complete lines while other directions escape. Ambient null lengths diverge by the conformal floor and straight lines stay achronal. For timelike continuation the exponential pulse's conserved null momentum makes transverse position concave in bounded pulse time and bounded above, controlling the force; for the periodic mirror the transverse force is bounded directly. Timelike completeness excludes a smooth extension by connectivity via short timelike segments of either orientation. The first transverse cubic starts at $-1$ and decreases through argument two; small tilt keeps the sign. On the mirror the excess coefficient is $-12$ at the first cosine zero. Relative second tests tend to order one, not FRW norms. This failure does not rule out other completions.

## 3. Independent check of A08a.39–.39c — outside D

**Pass analytically on A only.** A stationary point of $y$ is not a stopped expansion. Since $H>0$, $z$ maps onto $(0,\infty)$ even through every oscillation. I get
$$
 y_z=Kv,\qquad 2y v_z=K(1-y^2-v^2)-6yv,\qquad \mathscr E_z=-6yv^2,
 \qquad -\sqrt\beta\,\mathcal I(G)=2\int_0^\infty e^{-z}y\,dz .
$$
There is no extra $K$ or second power of height in the last integral. Energy starts at zero, remains in $[-2/3,0]$ and gives $0<y\le\sqrt3, |v|\le1$. Uniform Lipschitz control of energy survives both the thin initial layer and the accumulation of turns. Extract a locally uniform energy limit and weak limits of the joint occupation measures with time marginal $dz$, by compactness on finite intervals and a diagonal choice. Disintegrate over $z$; continuity including at zero gives energy support $\mathscr E=e(z)$.

**.39, no missing mass.** Test $K^{-1}\partial_z(2yv\phi(y))$ against smooth compactly supported time functions. The differentiated test and drag are $O(K^{-1})$. Thus the conditional expectation obeys
$$
 \langle(1-y^2+v^2)\phi+2yv^2\phi'\rangle=0.
$$
Use a countable dense subset of $C^1$ first to avoid test-dependent exceptional times. For $y>0$ put $P_e=1-y^2/3+e/y$. The integrand becomes $2\sqrt{P_e}(y\sqrt{P_e}\phi)'$ on the interior of the allowed interval. Division on compact interior supports shows that $\sqrt{P_e}$ times the height measure is constant Lebesgue measure. This density contributes no endpoint distributions since $y\sqrt{P_e}$ vanishes at the boundaries. Simple positive roots cannot carry atoms: $v=0,1-y^2\ne0$. At $e=0,y=0$ the coefficient $1+v^2$ is strictly positive, so arbitrary velocities there cannot hide an atom. At the double root support itself forces $(1,0)$. This identifies the normalized height law $\mu_e=dy/(T\sqrt{P_e})$ away from the double root and a point mass there. No assertion about the sign of velocity conditional on height is needed.

**.39a, uniqueness of the clock.** Write the nonnegative roots as $c\pm q$, $c=\sqrt{1-q^2/3}$, so that $e=-2c(c^2-q^2)/3$. The third root is $-2c$. In $y=c+q\cos\theta$, the positive measure becomes $\sqrt{3y/(y+2c)}\,d\theta$, $0<\theta<\pi$. This proves continuity and positive finiteness of $T$ up to both ends by domination. Define $I(e)=\int y\sqrt{(P_e)_+}\,dy$ on $[0,\sqrt3]$. Integrating first in energy on this fixed rectangle gives
$$
 I(e)=\tfrac12\int_{-2/3}^e T(\xi)\,d\xi,\qquad I(0)=1.
$$
Thus the one-sided derivatives are legitimate. Passing the energy equation uses the continuous observable $yv^2$, giving $e'=-6I/T$ also at the double root by continuity. Hence $I(e(z))=e^{-3z}$. There is neither waiting at zero energy nor a finite-time double root. Strict increase gives subsequence independence. The tail in the normalized integral above is bounded by $2\sqrt3 e^{-z}$ after cutting at $z$; this proves full convergence, not exchange of an unbounded number of cycles by fiat.

**.39b, both strict inequalities.** With $\phi=1/(1+y)$ the stationarity identity reads
$$
 T(\langle y\rangle-1)=\int (1-y)\sqrt{P_e}\,(1+y)^{-2}dy.
$$
Pair the two branches of $y-y^3/3$: after division by the signed derivative the remaining common square root multiplies $1/(\sqrt y(1+y)^3)$, strictly decreasing. This proves strict positivity for every nondegenerate orbit, including the integrable endpoint at zero energy. At the double root equality holds only in the infinite-time limit. As an independent upper check put $M_j=\int e^{-z}\langle y^j\rangle dz$ and $B_v=\int e^{-z}\langle yv^2\rangle dz$. Taking $\phi=y$ gives $M_3=M_1+3B_v$; integrating the energy derivative by parts gives $7B_v=M_1-M_3/3$. Therefore $M_3=5M_1/4$ and strict Jensen for this non-point probability gives $2<2M_1<\sqrt5$. No prior finite-ratio moment formula is needed.

For comparison, before taking limits I get the [07:00 identity](../../logs/20261231T070003Z.md#L7-L43) by using $\phi=y$, retaining the integrated derivative and drag, and integrating $y^2v=(y^3)_z/(3K)$. The weighted cubic-to-first ratio for $u$ with weight $e^{-\lambda z}$, $\lambda>0$, is $3(2\lambda+3)/[(\lambda+3)(3K^2+\lambda(\lambda+6))]$. Integrating the Euler null sum $-4\beta H^2\dot H$ yields share $5K^2/(6K^2+14)$ at $\lambda=1$, the rest assigned to the box term. This is allocation-dependent. Neither calculation covers a loaded, stopped, thermal or spatially curved solution. It establishes no new rigidity cell.

**.39c, numerical attack only.** My product quadrature below uses $q=\sqrt3\,t_q^3/2$, $de/dq=2q(1-4q^2/9)/c$ and $d(I^{1/3})=I^{-2/3}T\,de/6$, not numerical evolution at large finite ratio. I get mass tending to one and cubic-to-first ratio tending to $1.25$ on the tested orders. The digits for $2M_1$ are observations without a validated truncation or rounding error. Keep separate from .34k's grid offset.

## 4. Primary text and physical interfaces

Numbers refer throughout to [D §6](flat-frw-rigidity.md#6-comparison-and-primary-sources), same editions, not to the reports' bibliographies. I opened the equations/theorems below (including scans/rendered equations), not merely abstracts. Pages are PDF locations except printed journal pagination where indicated.

* **[1] pp. 9–11 (3.2),(3.4),(3.6–9); [2] pp. 7–9,11 (2.6–11),(2.16–19),(2.27–28).** Compare traces after Weyl flatness, not the name of a coefficient. With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, in D's absorbed units I get
$$
 (\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+3n_M+\chi n_v,\ n_s+11n_M/2+62n_v)+(-96\pi G_N\kappa,0).
$$
Here real conformal scalars, Majorana fields (Dirac counts twice), vectors, $\chi=-18$ in the indicated zeta choice or $+12$ in the dimensional choice. For **full** Lorentzian $+\kappa\int\sqrt{-g}R^2$ on the source side, inverse variation gives $-H^{(1)}$ times volume, hence $+2\kappa H^{(1)}$ before absorption, not twice that. Moving it to gravity or using a half coefficient changes the bookkeeping. A nonempty free list gives positive $\beta$; unshifted negative $\alpha$ requires $\beta/|\alpha|\ge31/9$. This is not an independent state prescription.
* Write $n_E=n_s+11n_M/2+62n_v$. Then $h^2\ell_P^2=360\pi E/n_E$. For scalar exponential, minimizing power at zero increment, unit radiation power, the required shifts in $L$ are $0,-5/8,-1/2$, with scalar curvature peaks $216,2160,4320$ times $\pi/n_s$. Equal-coefficient A gives $\sup |R|\ell_P^2=4320\pi/n_s$ (below one from 13572); 4071505 suffices for the stated Planck rate tests, not a minimal count. Multiplicity does not improve D's coefficient-length tests. III needs shift $-.26823037$ in $L$ for scalars at $h^2\ell_P^2=170.113734\pi/n_s$. Alternatively $n_v=26823037$ and $n_s=2117276906$ or $699662456$ respectively give $(4.5,7.2)\cdot10^{-8}\pi$ for the two choices and $\sup|R|\ell_P^2<2.75\cdot10^{-6}$, yet the field probe is below $-3.228,-5.166$ respectively in Planck units. Divide the absorbed scalar and potential by $\sqrt{8\pi G_N}$ and $8\pi G_N$ respectively. These are conditional counts, not proof of a many-field solution. **Minor precision:** §5.4 “strictly below ... on the modified flows” should mean I and II only; III, like the original, is scalar-dominated.
* **[3] pp. 14–15 (25–27); [4] pp. 2–4,16,20 Def. 1.3, Thm 1.6(i), paragraph at (4.7) before §5.4; [24] v1 pp. 2,7,9–12 (1.1),(2.8), Thm 3.1(i), Lemma 3.4(i),(3.4),(3.8–11).** Horizon focusing is not this global theorem. For zero $\beta$, positive $f$, weight $-\log f$ gives dimension five, extra dimension one. Do not infer completeness of the $f\,d\ell$ clock from ordinary completeness or overlook [4]'s proof-level issue. [24]'s finite positive extra dimension uses ordinary time; carry the stated $\theta_f$ substitution through residual printed $x_f$ notation, with reversed derivative sign on the earlier clock. Directly $Z'_{\ell}\le-Z^2/3$ here. The mixed term has no sign generally.
* **[5] pp. 4–5 (2.4–6), Thm 1 (3.4–5); [6] p. 11 §VI Thm 1; [7] pp. 2–3 (6–8),(15a).** Joint lower limit for total, directional convergence with transverse conclusion in anisotropy, and Jordan-frame sign/Hessian are different premises. Neither residual NEC nor ordinary matter positivity justifies discarding the Hessian. The flat total identity and zero-box sign argument do not warrant a general priority claim.
* **[8] 1990 p. 3730 §§V–VI; 1992 pp. 1954,1957–58 (3–9),(30–39).** Perturbative reduction versus exact homogeneous equations. The latter comparison gives $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ in the homogeneous reduction only. On the unit cylinder the two time components and Einstein density are $-18,-6,3$, not the same as the separate $-6\beta_S$ contribution. Distinguish cosh (38) from cosine (31). The mixed lapse denominators give difference $-2a\dot a\ddot a\dot n(n-1)/n^4$ and Euler variation $2\partial_t(a\dot a\ddot a)(n-1)/n^4$, zero **after** unit lapse. A flat constraint match need not persist under curvature or radiation.
* **[9] v1 p. 7 (2.3–6), pp. 13–16 (3.6,8,12–14).** Single rather than doubled Ricci product leaves an extra Ricci square in the trace and a gradient of $R^2/12$ in divergence; not a conserved substitution. Keep the sign and domain when dividing the reduced equations. **[10] scan pp. 438–441 (1–2,6–7)** opposite curvature sign, $\alpha=-1/M^2,\beta=1/H_s^2$. A local multiplier does not test nonlocal stability. **[11] pp. 2–3 Condition 1; [12] pp. 9,14–16 (2.13),(4.1–6)** response and inverse variation, rejection of extra divergent roots. A growing higher-order mode is not a perturbatively selected solution.
* **[13] lower notice, printed p. 2695**, rendered digest prefix `2d27ae1a6216`: strict $\beta/\alpha>3$ and start of (3.3), symmetric finite construction, not proof of the complete-line average. **[14] pp. 3–8 (1–2),(5–11),(21–23)** no box, different premise. **Hold:** I checked Parker–Simon [9] v1, not the journal text starting on p. 1339. HTTP 401 was a publisher access failure, not a page number. The full original probability integral, Fischetti–Hartle–Hu, Anderson I/II originals and Starobinsky 1980 original beyond available HTML remain unchecked where not accessible; no priority clearance by inference from references.
* **[15] pp. 3,6–8,12 Defs. 1.1–2, Lemmas 2.1–4, Props. 3.1–2.** Field weight one, test weight three, causally convex flat slab; not a stress normalization. **[16] pp. 5–6,8–9,24–25 (6–7),(18–23),(55),(57),(59),(62); [19] p. 7 Def. 2 (5):** full signed squared separation, so the printed $-1/(2\pi^2 s)$ and $+1/(4\pi^2 s)$ cannot both be used literally. **[17] pp. 14–15 (65),(69a),18–19 Prop. 3.1 (88–95),22 (118–9); [18] pp. 10–12 Case B (11–12),(18–24)** closed/compact comparisons, not a negative homogeneous increment on this noncompact chart.
* **[20] pp. 3–4 (3),(6–9),8–9 (60–64),(68),(70–71),11–12 (101),(107a),(109–111),17–18 (136a,b),(144).** Read upper indices against the expansion (opposite argument convention); use $-iG^{\rm F}$ and $+2g_{ab}v_1$ before eliminating coefficients. The conformal trace is $(\Box R-\mathrm{Euler}/2)/(2880\pi^2)$ before absorption. The missing constant in trace plus conservation is fixed for this vacuum by cutting off $\log a$ to a flat past while keeping the exact germ and conformal kernel near each observation. Local equality of the subtraction and flat normalization then apply. Nonnegative occupations give nonnegative radiation. Neither the germ test nor a change in $R^2$ guarantees general state realizability.
* **[21] pp. 2–3 (5),(8–11), Appendix A pp. 5–6 (A1),(A3), supplement pp. 2–4 S1,S5–6,S9–14**: duration, lattice size, direct topological term and separate residual tested in §2. **[22] v1 pp. 3–4 (2–9)**: equation (7) yields $\beta=K_3,\alpha=-6K_1$, $K_1=-2K_3/27$. Rendered (6) shows $2\dot a/(2a^2)$ and $-3\dot a^2/a^2$ instead of $2\dot a/a^2,-3\dot a^4/a^4$; (9) needs the additive scale constant retained in derivative numerators. Do not infer the stress dictionary from (4)–(6).
* **[23] v2** `e0620ece5640`, **pp. 3–7 (1–15),8–10 (18–23), Thm 1(i)–(iii) and proof, p. 18**. Unit field normalization p. 4. For massless conformal data, after the box convention change, $k_2=0$, $k_1=12(3c_3+c_4)+1/(480\pi^2)$, $k_3=1/(240\pi^2)$, $k_4=6/(8\pi G_N)$. Their curvature bracket gives $J_{00}/a^2=6(2H\dot U-U\dot H)$; multiply (21) by $-2/(a^2k_4)$ for D's density divided by three. Thus $\alpha=k_1/k_4,\beta=k_3/(2k_4)$ and $\kappa=-(3c_3+c_4)/6$. Trace (19) preserves $a^4\rho$, which must vanish initially. The nondegenerate theorem needs positive scale, initial jets through order three, $k_1\ne0$, and zero moments for the special Hadamard solution on its interval. Use finite earlier slices for switching (p. 10's endpoint notation is suspect), not fractions of infinity. Constraint propagation is not the converse obtained by division at a bounce. Oscillations do not establish uniqueness among all states or global stability. The [R10 scalar check](anomaly-classification.md#L918-L958) `dcdfcf3be5ab` is now the relevant locator, not the Maxwell discussion.

## 5. Proof scope and chronology

**Static access check, not a replay.** At the [public proof tree](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) I obtained the anonymous copies of `Challenge.lean`, `src/Main.lean`, `src/Statements.lean`, `comparator.json`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `receipts.json` for all five projects (40/40 matched original-tree exports). The chart source directories contain those two Lean files. Seven-file digests match receipt bindings; accepted entries say exit zero, including paranoid (P). Comparing root statements through the proof delimiter modulo comments and whitespace found no substitution. These observations do **not** independently check elaboration, the kernel, comparator implementation or order of historical jobs.

| Project under `anec-`; Challenge / Main line | SHA-256 prefixes Challenge → Main → receipts | Accepted; scope |
|---|---|---|
| effective-coupling 277 / 1538 | `1407629e2791` → `c8a4109196d2` → `9d1376f55344` | 57,58P,60P; 2 equivalence unrestricted; 3–4 `MC` and staticity with nonnegative Euler coefficient |
| small-curvature 291 / 1422 | `3d5bbc73cff9` → `f66adb512774` → `f1e06cf6d01d` | 79,91P; 1 equivalence unrestricted, 2–3 rigidity and `MC` at $9/11$ |
| frw-rigidity-kernels 38 / 578 | `7073ea57295c` → `163415add80a` → `142dff53681d` | 150,152P; conditional scalar I, monotone II under global signs, constant case, not the unbounded ends |
| wgh-mirror / 4435 | `080fc447c952` → `b0a682bc5780` → `c021c805e6ab` | 374,376P; negation with `A_small` and `A_gh` in strict wedge, no DEC or every-ray completeness |
| small-u-line 10 / 10 | `465d6d68836d` → `01d7a81261c9` → `fdc6c35963b3` | 345,346P; scalar positive coercivity and divergent inverse-square weights only |

Lean `v4.35.0`, Mathlib resolved `56a005855ea17e0b0958f73ec801ae140b0a1679` (distinguish tag input from requested commit and resolution); manifest prefixes plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`. Nanoda enabled; permitted `Classical.choice`, `Quot.sound`, `propext`. Recheck these against a fresh build and both comparator modes, retaining full dependency and comparator provenance. No proof job run here.

In the two chart Challenges 19–64,103–134,158–221,230ff I checked the sign declarations, locally absolutely continuous chronological competitors, complete nonzero affine tangent on the line, smooth Lorentz metric with inverse and negative time component, conformal pullback without requiring onto, conserved NEC witness and all-component `FieldEq`. Not a mandatory radiation solution. `MC` requires extra achronality/integrability and concludes nonnegativity, not staticity. The numerical and coupling predicates respectively test all real eigenpairs and rank-one Schouten data. Read the latter's coefficient by the definition, not as the repeated Ricci eigenvalue. The Main scalar arguments at 871 and 894 use cosmic weights $11a/36,a/20$; changing clocks is essential. Effective clause 5 at zero box is an all-metric `MC` result, not general rigidity (exponential at zero coefficients). Clause 8 has nonpositive Euler coefficient, positive $f$ and **both** eventual signs. Do not transfer the end removal, $9/7$, quotient bound $c<9\sqrt3/(4+3\sqrt3)$, joint determinant, exact regions, witnesses, quantum interpretation or J into these records.

**Ordering (UTC, 2026).** Reported Dec 11 chart acceptance order 21:20–21:28 effective then 22:34–22:57 small. Prior failures 67–69 → 70 and 101,104,109,112,116,119 → 122 are historical reports; raw attempts, original builds and job ordering internal-only, not replayable from these exports. The public order I checked is different from run order:

* Dec 12 05:42 `09bb91e` v1 `8ad66b1d` → 08:25 `73387c7` reports 2–3 → 09:11 `8c403a4` both chart pairs together → 19:14 `fdf8f32` v2 `d1d02bde` (no matched pair identified).
* Dec 13 07:27 `e867c76` v3 `6115e189` with 4–5 → 19:54 `ac59461` export snapshot → Dec 28 17:31 `d7aaa10` v4 `3b5a04e2` with 6–7 → Dec 29 08:38 `a081c48` v5 `4b1eb3f2` with 8–9.
* Interrupted v6 `dde03a6e99ac` historical only; Dec 30 04:43 `f7a2b1b` v6.1 `c80606bb` with 10–11 → 19:29 `979b709` v7 and 12–13. D v8 is the assigned digest, not a public review claim. Track A `ac59461` line 733 versus `5969197` line 785 and current line 1063: use corrected clause scope. The v4 heading at 389 is not the tighter derivation at 405–422. The old closed lower bound $4617/2339$, subsequent strict threshold and $2349/1183$ are not today's bracket.

## 6. Request dispositions and release conditions

“Addressed” means I find the relevant D statement supported at the tier specified above, not a sign-off on other papers. Within a group short suffixes inherit its revision.

| Requests | Disposition |
|---|---|
| R14v7P1, P2, P3, P4 | Addressed: [23] equation, interval theorem, moment restriction and switching; unshifted scalar lower tests; superscripted large-ratio rates and longer-length conversion; [22] (6) warning and restriction to (7). |
| R14v7M1 | Retain as a numerical qualification outside D. $.498$ grid observation is not the separately reported event-localized $.497409$ or a certified asymptotic offset. I did not reproduce that trajectory. |
| R14v7E1, E2, E3, E4 | Addressed: separated math adjacency (source check, no renderer guarantee); mirror lines 382–425 versus 426–443; §2 uniform bounds including small $K$; R10 918–958 and .38 only on A. |
| R14a, a.1, b, c, M1, P2, v3M2; S08a, .1, .4, .7 | Addressed: whole geodesic, domain cut, containment before imposing all hypotheses, [4] qualification and [24] direct route. |
| R14M2, M2.1–3, P1, v3M1, v4M2; S08b, .2 | Addressed: recorded and analytical ceilings, bounded argument, separate and joint multiplier methods, local obstruction only. |
| R14v3P1–3; v4M3, P5; v5E2, E5 | Addressed: scalar and time peaks, counterterm, scaling and transfer ceilings. I includes $1/12500$; III allowance is sufficient, not sharp. |
| R14v4M1, E1, P4c; v5E3; R19v4E1, R23v3E13–14 | Addressed as chronology, not replacement of old proofs by later bounds. |
| R14v4P1–3; v5E6 | Addressed with literal pole/sign reservation: weak signs, scalar splice, signed field reversal. |
| R14v4P4, P4a–b; S08e, .8; S10d, .7, S10e, .8 | Addressed locally: abstract, scope, varied coefficients, notation and numbered sources. Keep one synthesis template. |
| R14v5M1, P3; S08c, .5 | End argument including equality passes analytically; retain closed-strip guards. |
| R14v5M2, M2a–b, P2 | Corrected clause 5, mirror locator and zero-box scope addressed. |
| R14v5P1, E1, E4, E7 | Field probes, .29–30 not ceilings, compact topology and same-rate split addressed. |
| R14v6M1–3, P2, P2a, P4, E1; R19v5E5, R19v6E4, R23v4E7, R23v5E10 | Addressed here: A is zero residual, WEC/DEC region, strict signs, compact changed model and half-power parameter tests. |
| R14v6P1, P3, E2–7 | Logistic priority, saddle rate, leading and two-term bounds, III and .30 pointers and operator comparison pass. Keep E5 external; no independent clearance here of the full exponential-gain asymptotic. |
| R2, R3, R5; S10b, .6, .1 | Units, signs, scheme dependence, Planck versus both active lengths addressed; not validity of order reduction or a bound on fluctuations. |
| R4, R6; S08d, .3 | Natural extensions and cuts addressed, not all possible extensions. |
| R7, R9; S10a, .2, S10c, .3, .10 | Keep one flat-led synthesis and one reduction, not duplicate classifications. Keep stationary P05 and propulsion claims out. |
| S08.6, S10.9, S11a, .1 | Partial: scans checked to limits in §4; retain missing-original and probability-integral holds. |
| S11b, .1, .2, .2a–f, .3, .4 | Equation-level Jordan sign, perturbative versus exact, static, trace, divergence, curvature, lapse and source comparisons in §4. No general action or tensor equivalence inferred. |
| R1, R14v6P5, S12b, S10.4 | Partial: inputs, chronology and independent tensor reduction, not clean pinned replay. |
| S12a, S10.5; R8, S12c | This is the correctness role only. Require an independent physical-relevance review of these exact bytes, resolve disputes and replay/access holds, **human QFT-on-curved-spacetime specialist before submission**. Rebind and recheck changed evidence. |

**Cross-paper actions.** [R19 v8](frw-classification.md) `e5e22e0da114`: R19a, a.1, b agree at abstract, line 171, 950–963 with global NEC and wedge for II, conditional rise signs I, positive scalar factor at zero Euler coefficient and the whole flat chart for splitting. Preserve R19c–f directional/ordinary comparisons, numerical scope, provenance and specialist review. R19v8P1–2 and E1–3: normalization, conditional replication, two lengths and A-only moments above. Do not import .39 to the stopped branch or infer R19v8E4's lift from this argument. [R23 v7](frw-anec-classification.md) `e394562d5e7a`: lines 499ff and 596–612 agree on the end argument, WEC and cost when using squared speed coordinate, actual pair and the correct length. The .30 polynomial is not the power ceiling. R23v7E10–12 **still active downstream**: line 1053 binds old companion hashes; rebind flat, general and closed copies, correct old version labels, and map rigidity / counterexample / open separately under unrestricted, globally hyperbolic, WEC, positive-with-floor, small and simultaneous small/slow tests. On the full flat domain GH is automatic. Unrestricted and WEC cells follow §1, $\beta\ge0$ positive floor and $9/11$ cells are rigid, and joint smallness adds no flat escape. Do not extrapolate to other signs or general charts without their own tests. A slow-only failure is not a joint counterexample. J is separate even after the check here.

## 7. Runnable independent calculation

Command actually run in isolated Python 3.12.3 eval: `exec(calc,{})`, where `calc` is the entire block below. Standalone equivalent: `python3 -I -` with the block on standard input, assertions enabled, standard library only. No project program or proof tool. Input data are polynomial coefficients and parameters, not archived verifier code.

The frame test uses exact interpolation, **not random jets**. In weights $(1,2,3,4)$ for $(H,\dot H,\ddot H,\dddot H)$ the weight-four monomials $H^4,H^2\dot H,\dot H^2,H\ddot H,\dddot H$ map to distinct powers $0,1,2,3,5$ of the integer variable. Weight five adds $\dot H\ddot H$ at power four; no fourth derivative occurs in differentiated density. Lower weights are separated first by the zero and two coefficient-basis tests. Six nodes therefore suffice. In the polynomial part, dividing homogeneous coefficients by binomials gives Bernstein controls, and the two integer substitutions subdivide exactly. Each control interval encloses the polynomial, not conversely. These checks are not a Lean certificate.

After the frame line the four floating rows are order, mass, $2M_1,M_3/M_1$ for **J only**. Join rows floor the minima of $Z_K,MK-Z_K,s_m(2-Z_K)-67/125,J_K$ times $10^{10}$ on 16 cells. III rows floor min and max controls times $10^{12}$ for $w,2Pw,6L(g+2x)$ (1024 cells), squared first and signed second ratios (64). Probe rows give flow I/II, scaling, field-curvature floor and lower control of $2Pw$ times $10^{10}$ floored. These are pointwise field probes, not extremizers.

```python
from fractions import Fraction as F
from math import sqrt, sin, cos, pi, fsum
I=range(4); sign=(-1,1,1,1)
# Connection <nabla_{e_i} e_j,e^k> divided by H, frame structure from torsion freedom
def C(k,i,j): return int(i>0 and ((k==0 and i==j) or (k==i and j==0)))
def ric(i,j,H,J):
 return sum(J*((a==0)*C(a,j,i)-(j==0)*C(a,a,i))+H*H*sum(
  C(a,a,b)*C(b,j,i)-C(a,j,b)*C(b,a,i)-(C(b,a,j)-C(b,j,a))*C(a,b,i)
  for b in I) for a in I)
tr=lambda r:sum(sign[i]*r[i][i] for i in I)
mat=lambda fun:[[fun(i,j) for j in I] for i in I]
coeff=[tr(mat(lambda i,j:ric(i,j,h,j1))) for h,j1 in [(1,0),(0,1)]]
assert coeff==[12,6]
for q in range(-2,4):
 H,J,K,T=1,q,q**3,q**5
 r=mat(lambda i,j:ric(i,j,H,J)); R=tr(r)
 R1=2*coeff[0]*H*J+coeff[1]*K; R2=2*coeff[0]*(J*J+H*K)+coeff[1]*T
 hess=mat(lambda i,j:(i==j==0)*R2-H*C(0,i,j)*R1)
 sq=mat(lambda i,j:sum(sign[b]*r[i][b]*r[b][j] for b in I))
 for al,be in [(0,0),(1,0),(0,1)]:
  rho=3*(H*H-be*H**4+al*(J*J-6*H*H*J-2*H*K))
  N=-2*J+4*be*H*H*J+al*(12*J*J+6*H*K+2*T)
  for i in I:
   for j in I:
    g=sign[i]*(i==j)
    first=2*hess[i][j]-2*g*tr(hess)+F(g*R*R,2)-2*R*r[i][j]
    third=sq[i][j]-F(2*R*r[i][j],3)-F(g*tr(sq),2)+F(g*R*R,4)
    residual=r[i][j]-F(R*g,2)+F(al,6)*first+be*third
    assert residual==(i==j)*(rho if i==0 else N-rho)
  assert 2*H*J-4*be*H**3*J+al*(2*J*K-12*H*J*J-6*H*H*K-2*J*K-2*H*T)+H*N==0
print('frame trace',coeff,'; 288 components, 18 continuity checks')
# Gauss-Legendre on (0,1), even order

def nodes(n):
 for i in range(n//2):
  x=cos(pi*(i+.75)/(n+.5))
  for _ in range(8):
   a,b=1,x
   for j in range(2,n+1): a,b=b,((2*j-1)*x*b-(j-1)*a)/j
   d=n*(a-x*b)/(1-x*x)
   if abs(b/d)<2e-16: break
   x-=b/d
  for s in (-1,1): yield (1+s*x)/2,1/((1-x*x)*d*d)
for n in [32,64,128,256]:
 ns=list(nodes(n)); vals=[]
 for t,wt in ns:
  q=sqrt(3)*t**3/2; c=sqrt(1-q*q/3)
  A=B=Y=Y3=0.
  for r,w in ns:
   y=c+q*cos(pi*r); f=pi*w*sqrt(3*y/(y+2*c))
   A+=f*(q*sin(pi*r))**2*(y+2*c)/3
   B+=f; Y+=f*y; Y3+=f*y**3
  d=wt*q*q*(1-4*q*q/9)/(c*t*A**(2/3))
  vals.append((B*d,Y*d,Y3*d))
 mass,y1,y3=map(fsum,zip(*vals))
 print(n,'%.10f %.10f %.10f'%(mass,2*y1,y3/y1))
from math import comb,lcm
class P(tuple):
 def __new__(cls,*v):
  while len(v)>1 and v[-1]==0:v=v[:-1]
  return tuple.__new__(cls,v)
 def __call__(p,r):
  s=0
  for a in reversed(p):s=s*r+a
  return s
 def __add__(p,q):
  if not isinstance(q,P):q=P(q)
  return P(*(sum(b) for b in zip_longest(p,q,fillvalue=0)))
 __radd__=__add__
 def __mul__(p,q):
  if not isinstance(q,P):return P(*(a*q for a in p))
  v=[0]*(len(p)+len(q)-1)
  for i,a in enumerate(p):
   for j,b in enumerate(q): v[i+j]+=a*b
  return P(*v)
 __rmul__=__mul__
 def __sub__(p,q):return p+q*(-1)
 def __rsub__(p,q):return p*(-1)+q
 def D(p):return P(*(i*p[i] for i in range(1,len(p))))
from itertools import zip_longest
# Homogenize in adjacent endpoints: (1+z)^n p((l+r*z)/(1+z)).
# Split integer homogeneous coefficients at z=1 using z=w/(2+w), 1+2w.
def controls(p,depth):
 n=len(p)-1; den=lcm(*(a.denominator for a in p))
 v=[int(a*den) for a in p]; C=[comb(n,j) for j in range(n+1)]
 base=[sum(v[k]*comb(n-k,j-k) for k in range(j+1)) for j in range(n+1)]
 def walk(b,d):
  if not d:
   for j,a in enumerate(b): yield F(a,(den*C[j])<<(n*depth))
   return
  def sub(b):
   row=[b[0]]
   for i in range(1,n+1):
    row=[row[0]]+[row[j]+row[j-1] for j in range(1,i)]+[row[-1]+b[i]]
   return [v<<(n-i) for i,v in enumerate(row)]
  yield from walk(sub(b),d-1);yield from walk(sub(b[::-1])[::-1],d-1)
 return walk(base,depth)
x=P(0,1); M=F('2.6182')
for l,r,s in [(F(2,3),F('.867'),F('2.5')),(F('.867'),F('.877'),F('2.31')),(F('.877'),1,F('2.25'))]:
 k=l+x*(r-l); z=k*(M+F('.000001'))-(k+(k-F(1,2))*3*M*F(1,4))*((4*s-1-s*s)/(3*s))
 p=(2*k-z*(2*k-1))*s
 j=2*p*k-k*k-F(1,4)*p*p-3*s*k*(M*k-z)*(2-2*k)
 print('join',*(int(min(controls(v,4))*10**10) for v in [z,M*k-z,s*(2-z)-F(67,125),j]))
a=[1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102]
P3=P(*a)*F(1,10**6); L=F('.20430778'); E=F('.47253815'); g=(1-x)*P3; dg=g.D()
r=3*(x-E*x*x+L*g*(g-6*x-4*x*dg)); w=r.D()*F(-1,3); V=r-g*w
assert P3(1)==2 and min(controls(P3,6))>F('1.749') and min(controls(V,6))>F('1.582')
assert min(controls(dg,6))>F('-2.321') and max(controls(dg,6))<F('-1.600')
A=6*L*(g+2*x); B=4*L*x*g*g*dg*dg*(1/g[0]**2); C=2*L*g*(dg*g+2*x*(dg*g).D())*(1/g[0])
assert A(F('.8775'))>F('2.47974946')>3*E*g[0]
assert B(F(1,4))>F('.3195775') and min(controls(C,6))==C[0]
for v,d in [(w,10),(2*w*P3,10),(A,10),(B,6),(C,6)]:
 b=list(controls(v,d));print('III',min(b)*10**12//1,max(b)*10**12//1)
z=F(877907208,2**30)
print('field floor',2*z*g(z)/w(z)*(V.D().D()(z)+V.D()(z)*(1/z+dg(z)/g(z)-w.D()(z)/w(z))/2)//1)
for row,(a,L,E,ls,nz) in enumerate([
 ([1790,146,103,63,66,75],F(33,160),F(297,640),[1,F(1000,1001)],0),
 ([1790,146,103,63,66,75]+[0]*14+[-243],F(33,160)*F('.999'),F(297,640)*F('.999'),[1],585512114),
 ([1745,134,93,92,-35,181]+[0]*14+[-210],F('.20632'),F('.47454'),[1,F(40000,40001),F(80000,80003),F(10000000,10000383)],678486463),
 *[([1800,520,200,35,300,0,-955],F('.999')/k,F('.999'),[1],0) for k in [F('4.5'),F('6.17')]]]):
 p=P(*a)*F(1,1000); g=(1-x)*p; dg=g.D(); z=F(nz,2**30)
 assert min(controls(p,6))>0 and -3<min(controls(dg,6))<=max(controls(dg,6))<-1
 if row: assert min(controls(3*E*g[0]-6*L*(g+2*x),6))>0
 for l in ls:
  r=3*(x+l*(L*g*(g-6*x-4*x*dg)-E*x*x)); w=r.D()*F(-1,3); V=r-g*w
  assert min(controls(V,6))>0 and min(controls(w,8))>0
  if nz:
   scale=2*z*g(z)/w(z)*(V.D().D()(z)+V.D()(z)*(1/z+dg(z)/g(z)-w.D()(z)/w(z))/2)
   print('probe',row,l,scale//1,min(controls(2*p*w,8))*10**10//1)
print('all scaled signs passed')
```

Observed stdout:

```text
frame trace [12, 6] ; 288 components, 18 continuity checks
32 1.0000002253 2.0162773360 1.2500000005
64 1.0000000145 2.0162773384 1.2500000000
128 1.0000000009 2.0162773384 1.2500000000
256 1.0000000001 2.0162773384 1.2500000000
join 13810220555 3644446111 2444039200 47285063
join 16046982226 6652811773 3453538066 304597
join 15923389959 7038224040 135847291 22570240
III 38650 1583973312638
III 176770 6914839462536
III 2144301272369 2479749489754
III 0 352721328018
III -1144291363892 380761706916
field floor -22840383
probe 1 1 -9168 2566192
probe 2 1 -17566 1460757
probe 2 40000/40001 -50307 509428
probe 2 80000/80003 -739301 33781
probe 2 10000000/10000383 -5987302 3340
all scaled signs passed
```
