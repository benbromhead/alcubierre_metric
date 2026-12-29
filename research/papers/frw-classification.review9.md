# R19 v5 · Independent physics review
<!-- review: physics ea87cbb8423f511c7ace5a01400b5aa4f08c4aa07c953941d793dd8b5f66e58b -->

**Agent verdict: minor revision; HOLD external submission.** The fixed-law conclusions I checked survive. The application is to an unreduced local equation and a specified split. It is not a counterexample for a controlled semiclassical state. My additional tests close one unknown in the signed tensor table and give an explicit positive transfer even for the cheapest rescaled flat profile. Neither result is a Lean receipt. This is a physics-role agent assessment, not peer review, clean replay or a human QFT-on-curved-spacetime assessment.

**Abstract.** For smooth whole-axis flat FRW with global residual NEC and one two-sided complete null geodesic, I find no obstruction to $2349/1183<c_{\rm flat}<2.48416$. At the improved witness $A=2.48415479613\ldots$, $\inf F=1-1.77436(40000/40001)<0$ and $D_2>1.15$. The old non-power profile tolerates no positive radiation transfer; the new rescaled one tolerates at least $C_r/h^2=9/1600000$. For the original and widened closed recipes and sign-reversed walls respectively I recover $A\in(1.8,2.1],(2,2.3]$, $\inf F\in[.0065,.04),[.01,.09)$ and $(D_1,D_2)>(.24,.15),(.30,.37)$ componentwise. None passes simultaneous $A\le9/11$, $D_j\le.1$. The separate signed round test passes with $A<1.3\cdot10^{-5}$, both active lengths giving ratios at most $.058,.00036$, but **only the changed residual** has NEC. Negative radiation is not supplied by trace matching.

## 1. Evidence lock and requests on these bytes

[Reviewed text](frw-classification.md), 101,763 bytes, 719 lines; SHA-256 recomputed as in the marker. All short hashes below are SHA-256 prefixes except explicitly named public revisions. I used prior reports as questions, not as verification.

| Evidence | Revisions |
|---|---|
| [Six-draft review](../../logs/002-six-draft-review.md), [request register](../../logs/003-review-requests.md), [v3 closeout](../../logs/046-review-frw-classification.md), [index](../../DISCOVERIES.md) | `4003a69e8c58`, `f7b883ed0645`, `a99572717aa9`, `6386720ec6db` |
| [v4 correctness](frw-classification.review6.md), [v4 physics](frw-classification.review7.md), both minor revision / hold | `1e7a79ef07c0f7f0170e5ad4c8494875d895c7cb458a27ada8d764ff49335e6a`, `dcda51f021504d5e6b6c5f4e3bb53ec9d55c6c57c60742a9e7cfb0406d28dd3f` |
| 28 December [07:00](../../logs/20261228T070002Z.md), [13:00 closeout](../../logs/20261228T130002Z.md#frw-comparison-review), [15:00](../../logs/20261228T150002Z.md#how-much-negative-radiation-changes-the-result), [17:00](../../logs/20261228T170002Z.md#flat-amplitude-bounds), [21:00](../../logs/20261228T210002Z.md#L316) | `e658bee1f356`, `a8eb3c70f38d`, `38003954dc37`, `d8b415e2425b`, `c5e89428369b` |
| [Flat draft](flat-frw-rigidity.md), [multiplier and speed proposals](flat-frw-rigidity.review6.md#L27), [closed draft](closed-frw-rigidity.md), [synthesis](frw-anec-classification.md), [paired profiles](positive-coupling.md) | `3b5a04e28c5f`, `ae5d59354882`, `f9e16e1238c0`, `26bc6e2ce28d`, `5cce6e00df28` |

1. **R19v5P1 · §5.3 line 575, refine the energy table.** The original prescribed $T^Q$ on the signed family is not an unresolved case once the pair is specified: **0000 at every nonzero pair**, 1111 only at the origin. See §3 below. This changes no fixed-law theorem. Keep an actual unspecified quantum state separate and unknown.
2. **R19v5P2 · abstract and §3.3, minor, R19v4E1 partial.** The numerical bracket is current; the zero-versus-positive transfer distinction requested at [17:00 line 140](../../logs/20261228T170002Z.md#L140) is in §§3.2 and 5.3 but absent in the abstract and map. Add one sentence and a table cross-reference. Do not attribute the new bounds to the older synthesis or silently import the calculation below. The conservative v5 statement about the scaled row is true.
3. **R19v5P3 · §5.3 lines 488, 511, minor scheme ambiguity.** “Matching to $-18$” with “consistently fixed net gravitational couplings” can be read as turning one *net* coefficient into the other without changing the equation. Distinguish re-expressing an already chosen negative net coupling in the $+12$ subtraction with an offset, from adding the full term to a previously unshifted $+12$ law while holding the other terms fixed. The latter changes the net equation. Lines 474–480 have the right normalization. For [14] give pp. 9 and 12 for (2.13) and (3.2) as well as pp. 14–16 for §IV.
4. **R19v5P4 · §6, minor mapping.** Add the coordinate dictionaries in §5 below to connect the exported diagonal charts to the geometric discussion; in particular the wall chart's third coordinate is **not** $y$. No change to the frozen statement. The public v4 revision is now available (§7); this does not date v5 or authenticate pre-export history.

| Symbols in this review | Meaning |
|---|---|
| $G,T^Q,D$ | Einstein tensor, prescribed local term, residual $G-T^Q$ |
| $a,t,H,k,X,Y,U$ | Scale, cosmic time, logarithmic rate, reference sectional curvature, $H^2+k/a^2,\dot H-k/a^2,Y+2X$ |
| $\alpha,\beta,C,\chi$ | Cosmological coefficients, $2\beta+4\alpha$, $\beta/\lvert\alpha\rvert$ |
| $\rho,p,N,f,F$ | Residual density, pressure, sum, $1-2\alpha U$, $f-2\beta X$ |
| $R,\epsilon,n,\ell,\eta,L,v,T,W,r$ | Scalar curvature, normal sign and coordinate, affine time, conformal time and length, $1/a,\tan\eta,v'+vT,\dot U/a$ |
| $A,D_j,h$ | Joint curvature cost, relative normal variation on the $\sqrt{\lvert\alpha\rvert}$ scale, positive rate scale |
| $x,\Omega,Q,M_0,K_0,s_m,z_{\rm mult}$ | Flat inverse scale, quantities in (5), multiplier parameters of §3.2 |
| $y_b,g_b,P_{b,0},w_b,r_b,L_b,E_b,\lambda_b,J_r$ | Squared normalized rate, speed, its factor, reduced sum and density, reference products, common scaling and $a^4(1-y_b)$ |
| $K,q,\sigma,\xi,u_*,b_*$ | Paired row constant, polynomial, rate, $\tanh^2(\sigma t)$, $\lvert\alpha\rvert\sigma^2,\beta\sigma^2$ |
| $C_r,C_*,D_r,N_r,x_c,\delta_c,l_c,Z_c$ | Transferred constant, NEC ceiling, changed residual and sum, squared cosine, distortion, profile factor and derivative polynomial of the signed test |
| $G_N,\ell_P,\kappa,m_c$ | Newton constant, Planck length, full Lorentzian matter-action coefficient, copies of a field list |

## 2. Reduction, fixed sources and physical scales

**Equations (1), (2) and §4.2.** At signature $\epsilon=\mp1$ use $g=\epsilon\,dn^2+a^2\gamma_{-\epsilon k}$. The two cross-Christoffels $-\epsilon H g_{ij},H\delta^i_j$ give sectional entries $-\epsilon(\dot H+H^2)$ through the normal and $-\epsilon X$ tangentially. Hence the mixed Ricci entries are $-3\epsilon(X+Y),-\epsilon(3X+Y)$ with multiplicities 1,3. The scalar is $-6\epsilon U$, its mixed Hessian entries $-6\ddot U,-6H\dot U$. Schouten metric coefficient $-\epsilon X/2$ is unique by rank (difference of rank-one terms has rank at most two); a Ricci eigenvalue is twice this plus $R/6$. The pointwise decomposition is stronger than a loose statement of multiplicity. No witness differentiability. Substitution at actual couplings $(-\epsilon\alpha,-\epsilon\beta)$ gives mixed residual $\epsilon\rho,-\epsilon p$; the code checks both entries coefficient by coefficient. Thus $G_{ll}=-2Y(l^n)^2$, $D_{ll}=N(l^n)^2$ for tangent $l$, with a Hessian of **$f$**, not $F$. Differentiating $X$ gives $2HY$; the residual conservation remainder is $3\alpha U(\dot Y+4HY-\dot U)=0$, valid at a turn. Trace of the local term is $\alpha\Box R-\beta E_4/2$, $E_4=24X(X+Y)$.

**Full-action convention.** Compactly supported inverse variation of $\int\sqrt{-g}R^2$ gives $-H^{(1)}$ after removing the volume factor: $2RR_{ab}-g_{ab}R^2/2+2(g_{ab}\Box-\nabla_a\nabla_b)R$. The stress multiplier $-2\kappa$ and then $8\pi G_N$ imply $\Delta\alpha=-96\pi G_N\kappa$, $\Delta\beta=0$. Equivalently Weyl variation gives physical trace shift $-12\kappa\Box R$, e.g. $-2592\kappa$ at $t=1$ for flat $a=t^2$ ($R=36/t^2$). At $\beta=0$ the trace operator on a **fixed** source has squared mass $-1/\alpha$ for $\alpha\ne0$; the derivative of $R-\alpha R^2/6$ is $f$. This does not linearize the coupled scalar dynamics or prove stability. Deleting the first coefficient at fixed paired geometry makes $F(0)<0$; this is not lower-order substitution.

**Counts.** In $\hbar=c_{\rm light}=1$, $G_N=\ell_P^2$, absorbed density has inverse-square-length units, coefficients square-length units. In units $\ell_P^2/(360\pi)$ per real scalar, Majorana, vector respectively the pairs are $(1,1),(3,11/2),(\nu_v,62)$ with $\nu_v=-18,+12$ [12–14]. A Dirac counts twice. The full term converting $+12$ to $-18$ for one vector per copy has $\kappa=m_c/(1152\pi^2)$. The choice $+12$ gives no unshifted negative $\alpha$; $-18$ with $\alpha<0$ requires vectors and $\chi\ge31/9>17/6$. Thus the regular WEC exclusion does not eliminate any such unshifted list. Neither choice realizes negative $\beta$, nor zero $\beta$ with a nonempty list. The wall is mathematical, not the vacuum of the same list.

* $(12,0,1)$ gives $(-6,74)/(24,74)$ and $(8,0,1)$ gives $(-10,70)/(20,70)$. On the matched negative side intersecting the paired segments gives $u_*=2044287/98150000, .03282$. I obtain $m_c\ell_P^2(H_\infty^2,R(0))=(3.926022,113.131369),(3.711855,129.069015)$ rounded. At least 114 and 130 copies merely bring the respective central scalar below one. Not peak estimates. Increasing multiplicity does not suppress any of the dimensionless costs at fixed shape.
* For the $2/3$ power and first two speed rows, $\beta/\alpha=9/4$ fits $(28,0,1)$ at $+12$ or $(82,0,1)$ at $-18$: numerators $(40,90),(64,144)$. For the former, $m_c\ell_P^2(H_\infty^2,\sup R)=(2\pi,24\pi)$ for the power; the original speed has $297\pi\lambda_b/160$ and $9\pi\lambda_b(2.4929,2.493)$ respectively. For either modified speed use $m_c\ell_P^2 h^2=360\pi\lambda_b L_b/d_f$ with $d_f$ the first numerator, and $12\le\sup R/h^2<3E_bg_b(0)/L_b$. At the final ratio $23727/10316$, the $+12$ and $-18$ lists with 13411 vectors and 354868 or 1066678 scalars give $d_f=515800,825280$. Hence $m_c\ell_P^2h^2/\pi=(.000144,.00009)\lambda_b$ and the corresponding scalar **upper bounds** in these units are below $(.001734,.001084)\lambda_b$. These smaller Planck products use very many species. They do not make $A$ or either derivative test small.

**Vacuum and branch.** On the unit static cylinder $T^Q_{tt}=3(\alpha+\beta)$: 132 versus 222 per vector in the same absorbed units, not an available radiation subtraction of 90. Match the full tensor [14], not just its trace. On the cosine $H^{(1)}=0$ and $3h^2(1-\beta h^2)=\Lambda$. For example, take an unshifted $-18$ vector, $\beta h^2=9/20,11/20$: both give $\beta\Lambda=297/400$, with $F=193/310,167/310$ and $A=243/155,297/155$. Both pass the half-floor; only the first root has the finite fixed-source classical limit [14]. This directly tests why positive coupling is not a branch prescription. The reconstructed scalar profiles are not matterless vacuum solutions and $\sigma^2=u_*/\lvert\alpha\rvert$ diverges in a fixed-shape small-coefficient limit. No omitted-term bound, stress-fluctuation estimate, or state for the wall follows.

## 3. Transfer and the improved flat witness

**Equation (13).** Isotropy and fixed trace leave pressure change one third of density change; conservation gives $C_r/a^4$ without dividing by $H$. Its dimensions are length squared on the unit round model, inverse length squared at flat $a(0)=1$. Adding it to the model leaves total stress fixed and subtracts $4C_r/(3a^4)$ from $N$. Thus $C_*=3\inf a^4N/4$. New NEC implies original NEC for nonnegative transfer, not conversely. A positive transfer fails on a cosine or a zero-sum power immediately. The old non-power flow, even rescaled, has $2P_{b,0}(1)=4.486>4$ so $a^4N\to0$. This is a tail obstruction, not a rule about every profile or positive radiation in a different matter theory.

**Whole-axis flat construction.** In $y_b=(H/h)^2$, $g_b=(1-y_b)P_{b,0}$, I get $r_b'=-3w_b$ identically, using differentiation of the density independent of the null equation. The exact tests below imply $P_{b,0}>3/2$, $-3<g_b'<-1$, $r_b>3/2$, $r_b-g_bw_b>1$ at reference coefficients and the stated lower bounds on $w_b$. Scaling gives $w_b\mapsto\lambda_b(1+w_b)-1$ and interpolates the potential with $3y_b+g_b$ at zero scale. The simple rate zeros give infinite times and $a\ge1$; $\int\dot H\,dt=2h$ makes the negative total integral absolutely convergent. The time product decreases and the spatial one increases to its limit, whereas the scalar dominates in the old flow by the tangent-parabola bound at $.87$. The two modified rows have **strict scalar deficit** against the central product; the second attains $A=2.4842169\lambda_b$. No claim of optimality.

In the modified rows $P_{b,0}(1)=2$ removes the singularity of $(\log J_r)'=(2/P_{b,0}-1)/(1-y_b)$. The derivative bound $P_{b,0}'>-4.86$ gives $J_r>1/12$, so $Na^4/h^2=2P_{b,0}w_bJ_r$ supports the two reference allowances $3/400000,3/640000$ in units of $h^2$. The potential density loses only $C_r/(3a^4)$. The changed scalar uses $w_b-2C_r/(3h^2P_{b,0}J_r)$ and $r_b-C_r/(h^2a^4)$; both expressions have analytic limits in $y_b$.

**Additional result, not a v5 claim or receipt.** At $\lambda_b=40000/40001$ in the last row, the exact Bernstein tests below give $P_{b,0}'>-3$ and **scaled** $w_b>1/80000$. Thus the logarithmic derivative is $\ge-3/2$ wherever $P_{b,0}\ge2$ and nonnegative elsewhere. Since $\exp(3/2)\le126209/28160<5$ by a geometric bound from the sixth term, $J_r>1/5$. Therefore $Na^4/h^2>3/400000$, so **$0\le C_r/h^2\le9/1600000$ suffices** even for this scaled witness. The strict inequality holds on the compactified interval, so the changed scalar derivative stays positive there. DEC still holds since $3y_b+g_b>1$ and the loss from the potential is tiny compared with one. This improves the evidence, not the definition of $c_{\rm flat}$; an arbitrary changed split is not admissible in that infimum.

**Closed positive allowances.** With the substitution of §5.1, $\widehat N/(1-\xi)>0$ up to the endpoint, and the threshold quotient diverges at the ends. The code recovers the ten ppm floors $(4799,5092),(8527,7070),(8111,5996),(3653,3627),(5570,6018)$. A common $.4\%$ of $\beta$ works except at 616, where $.39\%$ fails throughout at the center. For absolute $\sigma^2 C_*$ the min and max times $10^9$ are in $(804467,804468)$ and $(2853624,2853625)$. For fractions interpolate **pointwise with beta weights**, not pair weights or minima. At $K=760$, weight $7381/10000$ gives $\chi=1400000/77857$ and passes 8875 ppm; the opposite-slope probes at zero and $2113/20000$ bound the two sides by 8876. The other rows stay below it. These are finite-family inequalities, not recovery of an optimizing search. The weaker $10^{-7}$ pass and $.005$ failure in $\sigma^2 C_r$ follow from (14) and the central ceiling. At equality in (13) a scalar with strictly monotone field is not automatic.

**Signed threshold, lines 547–575.** The full-strip $v=h\cos\eta\,l_c$ gives $W=-4h\delta_c\sin\eta\,x_c^2$; the cosine moments give $\mathcal I=-7\pi\delta_c^2h^2/8$. At zero coefficients the average threshold on $\lvert C_r\rvert h^2$ is $21\pi\delta_c^2/(32\int x_c^2 l_c^4 d\eta)\le7\delta_c^2/4$. The pointwise one is $6\delta_c/(1+\delta_c)^3$. Hence twice the squared distortion is enough for positive changed average, not NEC. For the general signed test I expanded $(v^2U')'$ and the three derivative tests independently. The norms in §9 give derivative numerator at least $6-.055-(308+14)10^{-6}>0$. Thus the sup is at $x_c=1$, not from an endpoint sample. I recover
$$
\lvert C_r\rvert h^2\ \ge\ \frac{6\delta_c}{(1+\delta_c)^3}
 [1-Ch^2(1+\delta_c)^2+4\alpha h^2(3-2\delta_c)(1+\delta_c)] .
$$
With $h^2\max(\lvert\alpha\rvert,\lvert\beta\rvert,\lvert C_r\rvert,\ell_P^2)\le10^{-6}$ and $\delta_c=\lvert C_r\rvert h^2/12$, the bracket differs from 1 by less than $.00002$. Strict finite-time changed NEC follows; old $N<0$ centrally. The coefficient norms give $\rho_r>2.99h^2$, $N_r<.1h^2$, $\inf F\ge.999993$. The denominator of the relative test is bounded **below** by the center; differentiating the cosine powers gives bounds 57 and 300 in the stated normalization. With $\partial_t=v\partial_\eta$ these yield $58hL_c,360(hL_c)^2$ on either active length $L_c$, as in the abstract.

**P1 proof.** Divide the original model's null sum $-2Y-N$ by $8\delta_c x_c^2 h^4>0$. The result is $\alpha T_a+\beta T_b$ in v5 notation. At $x_c=5/6$, $T_b=0$ and $T_a=-Z_c/4<0$ by the strictly positive polynomial in §9, excluding $\alpha>0$. At zero by continuity the pair is $(20,10)$, requiring $\beta\ge-2\alpha$. At one it is $((1+\delta_c)^2(8-12\delta_c),-2(1+\delta_c)^3)$, requiring $\beta\le(4-6\delta_c)\alpha/(1+\delta_c)$. These requirements exclude negative $\alpha$ and leave only the origin when $\alpha=0$. A strictly negative limiting quotient gives a negative contraction at finite time. This says nothing about a general nonlocal quantum tensor.

**Residual versus state.** In the strict signed test $N_r=h^2x_c^2$ times a positive analytic function on the closed interval by the uniform strict threshold. With field parameter $\sin\eta$, $d\phi/d(\sin\eta)=\sqrt{N_r/(h^2x_c^2)}/l_c$ is positive analytic through both ends. Thus $\rho_r-N_r/2$ admits a smooth potential in a neighborhood of the attained field range and smooth continuation, not a universal potential. This is another analytical observation. On a static cylinder a homogeneous negative integrated difference would be below the ground energy **if** the reference is the ground state and the same-subtraction difference measures that Hamiltonian. Conservation and trace do not prove either premise, or transport a negative-energy state to the evolving sphere. Neither sign of a formal transfer constructs such a state.

As a separate control on the [17:00 flat proposal](../../logs/20261228T170002Z.md#L84), take $a=\sqrt{\cosh(ht)}$, $y_t=\tanh^2(ht)$ and $d_t=-4C_r/(3h^2)-1+\alpha h^2$. Then $R=3h^2$, $Y=h^2(1-y_t)/2$, and $N_r/h^2=(1-y_t)(d_t+\beta h^2 y_t/2)$, so the exact changed NEC test is $d_t\ge\max(0,-\beta h^2/2)$. At $h^2\le\lvert C_r\rvert$ and $m_t=h^2\max(\lvert\alpha\rvert,\lvert\beta\rvert)\le.001$, $d_t>.33$; the changed density divided by $h^2$ is $3/4+3d_t(1-y_t)/4-3\beta h^2 y_t^2/16$. The changed triple is 0000/1110/0000; old $D$ fails centrally. Old model null sum divided by $h^4$ is $-(1-y_t)(\alpha+\beta y_t/2)$, density divided by $h^4$ is $-3\alpha(1-y_t)/4+3\beta y_t^2/16$. Thus original model NEC iff $\alpha\le0$ and $2\alpha+\beta\le0$. WEC and DEC each require this and $\beta\ge0$, sufficient since twice density minus null sum in these units is $-\alpha(1-y_t)/2+\beta y_t(4-y_t)/8$. SEC iff both coefficients are nonpositive by the center, the limiting end, and the SEC sum $-3\alpha(1-y_t)/2-3\beta y_t(4-3y_t)/8$. $A\le3m_t$, $\inf F\ge.9985$, larger active derivative ratios $4\sqrt{m_t}/(3\sqrt3),2m_t$ pass. This is not the tuned zero-floor profile in v5 and not a fixed-law exception.

## 4. Implication and endpoint attacks

**Parts I and II.** At $Y>0$, reflection lets $r\ge0$ initially. Equation (4) makes $r$ strictly increasing there, and the positive lower bound for $a^4Y$ forbids a finite right endpoint. Persistent $U<0$ would require $k<0$ and $a$ bounded away from zero, contradicting $\dot U=ar$. Once $U\ge0$, $\ddot a\ge a^4Y/(2a^3)$ eventually enforces expansion. The two barriers use factors 6 and $3/8$, giving $(\dot a)^3\ge\mathrm{const}\,a^4$ and finite-time contradiction. The highest derivative need not be continuous. At zero $\alpha$, use $N=-2YF$ with the **same** two conditional signs. With $Y\le0$ everywhere, $k<0$ forces a past expanding orientation with $a\to0$ and eventually $\dot a^2\ge-k/2$, impossible. For $k=0$ any nonzero nonincreasing $H$ loses one affine tail. The round argument uses a full-sphere shortcut and convexity of $v/\cos\eta$ in $T$; the endpoint sequences or nonzero slope contradict infinite cosmic time except for the full cosine.

Applying $\partial_t-3H$ to the brackets of $\Omega,Q$ gives both identities with the **negative** cube $(-Hx)^3$. At $H=-t^3,\alpha=1,\beta=-9$ condition (3) is vacuous, yet $(N_0,\dot\Omega/x^3)=(-12,12),(246,-252)$ at 0 and 1. At zero couplings $H=2+\sin t$ has negative $N_0(0)$ but decreasing $\Omega$, constant positive $H$ does not make $\Omega$ constant, and $H=-1$ increases $Q$. Thus the global signs suffice, are not necessary, and do not themselves imply constancy. At zero coefficients $a=\cosh t$ keeps both affine ends and integrability but loses global NEC.

**Two-ended argument.** The affine derivative of $Hx$ is $x^2\dot H-(Hx)^2$. Subtract a bounded primitive of the integrable forcing on each oriented tail. The decreasing difference cannot go to minus infinity because that would force finite affine blow-up by quadratic comparison. Its finite limit gives $Hx\in L^2(d\ell)$ with a limit, hence zero. Fixing a negative upper bound for $\Omega$ before translation controls the cubic error. The weighted convolution integrates to $(y+L_0)^{-3}/12$ before the factor 9. Squaring the shifted derivative of $x^{3/2}$ recovers the $4/3$ coefficient less the finite left boundary. The right integration-by-parts boundary vanishes from $x=O(1+t)$ and bounded $\dot x$, without an assumption on absolute integrability of $\ddot x$. The positive $L_0^{-3}$ term cannot be absorbed by order $L_0^{-4}$. This argument does not prove the unbounded nonintegrable negative corner. The separate [bounded-expansion alternative](frw-anec-classification.md#L372) retains global NEC and both ends.

**Splitting.** In §5.4 only, full smooth Euclidean slices, whole cosmic time, global $f>0,N\ge0$, $\beta=0$ and one two-sided complete geodesic give both common affine ends and achronal straight conformal lines. At synthetic five the weight $-\log f$ gives $D_{ll}/f$, not the same sign for nonzero $\beta$ because of $2\beta XR_{ll}/f$. Positivity alone supplies no estimate on both $\int f\,d\ell$ tails [1]. In the direct calculation with $\theta=2H/a$ and $v_f=\partial_\ell\log f$, $3(\theta^2/2+v_f^2)-(\theta+v_f)^2=(\theta-2v_f)^2/2$. Reciprocal comparison excludes negative sum to the future and positive to the past, then $H=0$. No global weighted premise was smuggled into I.

**Amplitude.** The spatial and scalar curvature products give whole-axis bounds $3\lvert\beta\rvert H^2,12\lvert\alpha\rvert H^2\le A$ when active, by Riccati escape forward or after reflection. Thus $F\ge1-A$ and the $9/11$ tests overlap. For $\alpha<0$ the monotone $\Psi$ has bounded translates against unit bumps after moving derivatives onto the bumps. The resulting $L^2$ bound for $\dot H$ makes the cluster-translate limits constant. Under $\beta H^2\le3/2$ a positive future limit of $\Psi$ then requires strictly negative future cluster values of $H$, contradicting affine length. Reflect for the other end. At zero use the finite polynomial zero set or $-2\dot H$ at the origin. For $\alpha>0,\beta\le0$, $A<3$ leaves $F\ge f>0$.

For both positive I get the multiplier numerator derivative $-N+3H\dot f+4(1-r_m)\beta H^2\dot H$ and determinant $2p_m-1-p_m^2/4-3s_m(M_0-z_{\rm mult})v_0$ in v5 variables. At $K_0=1$ use an **upper bound**, not equality for the coefficient of $v_0+2h_0$. On $K_0>2/3$, positive $v_0$, the upper polygon has join $(2K_0-1,2-2K_0)$. Concavity along both pieces and the positive Bernstein and left-vertex tests below suffice. At the remaining vertex or for nonpositive $v_0$, $11/20\le p_m\le9/2$ suffices. Uniform margins on the two compact branches persist under a small common increase, and the bounded positive $f$ factors in $f^{s_m-1}V_m$ give the reciprocal inequality on both affine tails. This is a **strict lower gap**. The earlier $513/200$ estimate has slack $606549/419430400$; at $189/95$ the two-jet identity ends in a concave quadratic of discriminant $20^2-4\cdot59\cdot7<0$, ruling out a method, not a spacetime. No sharpness result.

**Closed calibration.** The two derivatives in (6) are $W^2-Y$ and $W^2\Xi/3-XY$, giving precisely the signed remainder. The shifted completion uses $W'=TW-Y/v$ for $v>0$. A short cosine can satisfy the limits without exhausting cosmic time. With regular ends pass to the limit in the **two-point** arcsine bound: an attained global maximum of $X$ with $H=0$ saturates both distances and forces the full cosine. At a noncosine maximum $Y=0,H\dot U\le0$; for escaping penalized maximizers $H^2\to S_X=\sup X>0$, $Y\to0$ and $\limsup H\dot U\le0$ from $\ddot X=2\dot H Y+2H\dot Y$. Thus $\beta S_X\le1$ under WEC, or $3\beta S_X\le A$ by the spectral products. For $C\le0$ the first sign is automatic; for $2<\chi<41/16$, $12(1-2/\chi)<3$ and the capped estimate is stronger. Thereafter both $X,v^2\sec^2\eta\le S_X$ matter. The shifted bracket retains $\lvert\alpha\rvert v^2/2>0$ after the factor $4-17/(2\chi)$ reaches 1 or $11/3$ at $17/6$ or $51/2$. The former is **WEC**, the latter **NEC plus cap**, not unqualified rigidity.

The separate half-floor uses $C>0$, global unshifted NEC, the whole axis and a full round line. If $CX>1/2$, orient to $H\ge0$; $\dot H=Y+v^2>0$ sustains the excess and eventually quadratic runaway. Thus $CS_X\le1/2$, $Y\ge-1/(4\lvert\alpha\rvert)$. Finite strip and Lipschitz $v$ give zero limits and $vT$ bounded; $\Xi\le6S_X$ suffices even at equality. No assumed decay of $r$: $B=-2\lvert\alpha\rvert r+O(v)$, so $B<0$ anywhere forces a positive lower bound for $r$ near the left end. Integrating $(Y/v^4)'=r/v^6$ toward a fixed cutoff, on an initial length $v/(2\sqrt{S_X})$ the scale inverse is at most twice its initial value. Hence $Y\le O(v^4)-\mathrm{const}/v$, impossible. Reflection excludes $B>0$. No reliance on the later proposed automatic WEC end bootstrap or lower floors.

## 5. Domains, variation and matter

**Charts versus spacetimes.** The exported [hemisphere metric](../proofs/anec-effective-coupling-wide/src/Main.lean#L4475) has spatial diagonal prefix products of $1-\tanh^2 x_i$. Take successive latitudes with sine $\tanh x_i$, cosine $\operatorname{sech}x_i$; in pole-first order use the product of all cosines, then each sine times preceding cosines. The [line](../proofs/anec-effective-coupling-wide/src/Main.lean#L5647) then has coordinates $(\cos\eta,\sin\eta,0,0)$. The conformal pullback denominator $\cos\eta+\cos\zeta$ is positive on the hemisphere. On the full sphere any two designated events have spherical separation $\Delta\eta<\pi$; an absolutely continuous future-timelike-a.e. competitor would have strictly smaller spatial length. This also works on the open signed strip of length exactly $\pi$. Other rays in the hemisphere can reach the missing equator at a finite interior time and a diamond can accumulate there. Full sphere slices are Cauchy by the conformal speed bound. Constant spatial momentum norm and positive lower bound on $a$ bound both speeds over every finite affine interval for **all** causal types and spacelike geodesics. Compact spatial slices, or bounded displacement in the full Euclidean bounces, permit continuation in the tangent bundle. A short geodesic to a frontier point in a convex normal neighborhood excludes a proper smooth connected same-dimensional extension of those full models, not a low-regularity extension. The exponential patch instead has finite past affine length and extends to global de Sitter. Both ends of the $H=t$ cut have finite affine length; the formula extends, but $F$ loses its sign. The whole-time cubic control has finite affine tails and divergent scalar curvature there, not a small history.

On the [mirror](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L3066) put $y=\exp(x_2)$, $s=x_1$, $\tau=x_0$, $z_m=x_3$. The [designated line](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L3882) has $x_2=-\log\cos\eta$, so $d\ell=(b/y)^2d\tau=b\,ds$ with $b=a(s)$. It is straight in the sector. At $s=0$ a different null ray $\tau=y$ reaches $y=\infty$ at finite affine parameter. Escape toward $y=0$ spoils diamonds. On the universal AdS cover the chosen lift at $\zeta=0,T_g=\eta$ still minimizes spherical distance between each pair. Parallel fiber momentum of **signed** square $J_m$ gives $Z''=J_m Z$ by $Z\cdot Z=-1$, bounded normal speed and bounded $b^{-2}$ reparametrization rate. Fiber completeness continues the geodesic through any finite endpoint; the same smooth extension obstruction applies. At fixed $s$ a central time span greater than $\pi$ still permits diamonds escaping to $\zeta=\pi/2$. No global hyperbolicity, global single Minkowski chart, or transported vacuum follows.

**Scale tests.** On paired segments one must interpolate $(u_*,b_*)$ together. I reproduce the five exact lengths, $q$ minima and center bounds in §9. $C\Xi(0)>27/5$ on the first three, $>5$ on the other two; $123075/23716$ at 616 rules out transferring $27/5$. The vanishing $vu,v^2T,r,B$ terms yield $\int Y=\int W^2>0$ and $\int FY=-\int N/2<0$. Thus $Y$ changes sign, and Cauchy–Schwarz gives (7), not pointwise positivity. The finite rational tests give $\sup 2\beta X\in(1.06,1.20],(1.22,1.30]$, $\sup\lvert\alpha R\rvert\le.77,1.20$ respectively. The lower derivative probes at $4/25,0$ use a proved global denominator. They are not numerical maxima. Mirror absolute products coincide; the proper derivative there is spatial. The larger $\beta$ length multiplies $D_j$ by $\lvert\beta/\alpha\rvert^{j/2}$ when both active.

| Other models | $A$; $\inf F$ | Variation and joint test |
|---|---|---|
| Flat static | $0;1$ | Zero, passes, zero contraction |
| Cosine and exponential | $h^2\max(12\lvert\alpha\rvert,3\lvert\beta\rvert);1-Ch^2$ | Zero, passes for small rate; no negative contraction |
| Einstein static | $a^{-2}\max(6\lvert\alpha\rvert,2\lvert\beta\rvert);1-2(\alpha+\beta)/a^2$ | Zero; large radius passes, no full line |
| $H=t$ cut; $H=-t^3$ | $9/4;1/4$ and unbounded; $1$ | Constant $Y$ on cut; undefined relative norm for cubic. Fail |
| Zero-coefficient controls | $0;1$ | No active scale, not evidence of slowness |
| Flat zero-floor and $2/3$ powers | $3;0$ and $8/3;-8/9$ | $(4/(3\sqrt3),2)$ and $(4/(3\sqrt6),1)$; fail |
| Flat original, first and second modified speeds | $\lambda_b$ times $(2.4929,2.493),2.489523609375,2.4842169$; $1-\lambda_b(4L_b+2E_b)$, subtracted factors $1.753125,1.751371875,1.77436$ | $D_1^2>.32\lambda_b$, $D_2\ge\lambda_b$ times $1.2138885,1.2126746115,1.1600115048$; fail |

**Global NEC/WEC/DEC/SEC in that order**: 0 fails somewhere, 1 holds, ? undetermined or variable. Put $d_s=(\alpha+\beta)/a^2$ and $V_g(z_g)=(1,[z_g\ge0],[z_g\ge0],[z_g\le0])$. For shifted rows the last two columns mean changed residual and changed model.

| Geometry or split | $G$ | Residual | Model |
|---|---|---|---|
| Minkowski | 1111 | 1111 | 1111 |
| Cosine or exponential | 1110 | $V_g(1-\beta h^2)$ | $V_g(\beta)$ |
| Einstein static | 1111 | $([2d_s\le1],[2d_s\le1],[2d_s\le1],[d_s\le0])$ | all $[d_s\ge0]$ |
| Five closed recipes, both flat powers, all three speeds and rescalings | 0000 | 1110 | 0000 |
| Five mirrors | 0000 | 1001 | 0000 |
| Zero-coupling $\cosh t$ or $H=2+\sin t$ | 0000 | 0000 | 1111 |
| $H=t$ cut | 0000 | 1101 | 0000 |
| $H=-t^3$ | 1100 | 0000 | 0000 |
| Whole-axis smooth FRW under I alone | 11?? | ???? | ???? |
| Five closed rows with allowed nonnegative transfer; modified speeds at proved allowances | 0000 | 1110 | 0000 |
| Signed round test unshifted | 0000 | 0000 | 1111 at origin, otherwise 0000 (§3) |
| Signed strict changed test; zero-coupling average-only changed control | 0000 | 1110; 0000 | 0000 |

The radiation difference alone is 1111 for nonnegative coefficient, 0000 for negative. Above the NEC threshold the residual is 0000; no general model sign follows just from that failure. Unspecified quantum states are ????. Under I, $k<0$ is impossible and $3X\ge0$ proves total WEC. At the cubic control $3t^6,6t^2$ violate DEC near zero and SEC late; residual NEC fails at zero and model NEC at one. On the cut $N=1,\rho=3/4-3t^2/2$ gives DEC failure but SEC. The closed bounds $\widehat\rho\ge1.9$, $2\widehat\rho-\widehat N\ge3$, $\widehat N/(1-\xi)\ge10^{-6}$ are scale-normalized; the tail density is positive but $N\to0$, excluding SEC. The mirror density $p$ is negative near the ends and pressures $(\rho,-p,-p)$ give SEC sum $\rho-p$. Wherever $G_{ll}<0$ and $D_{ll}\ge0$, $T^Q_{ll}\le G_{ll}<0$ compares contractions, not tensor norms.

For the closed scalar the angular derivative is $\sqrt{\widehat N/(1-\xi)}\ge10^{-3}$. Extend this positive derivative and $V=\rho-N/2$ periodically in the angle; the primitive is invertible, **not periodic**. Scalar conservation gives the equation at every finite time. Wall potential $-V$ gives $D_{ss}=\rho,D_{ij}=-p g_{ij}$. The flat speed uses $H=h\sin z_b$ and derivative $\sqrt{2w_b/P_{b,0}}$ with the positive shifted replacements where applicable. Constant residual vacuum needs only a constant field. Physical variables are $\phi/\sqrt{8\pi G_N}$ and $V/(8\pi G_N)$. These are separate realizations of the residual, not one theory or a state of $T^Q$.

## 6. Primary texts opened

Numbers match v5. I inspected the equations, theorem statements and restrictions at the linked versions, including the scan of the lower erratum. Page numbers for arXiv are PDF pages. The following are comparisons, not additional assumptions proving the results.

1. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2), pp. 2, 4, 15–16, 20: (1.1), Thm 1.6(i) **and following paragraph**, (4.5), Lemma 4.2(2) at (4.7), proof before (5.4). The printed statement exempts finite synthetic dimension greater than spacetime dimension from weighted completeness, yet the proof invokes it and the following paragraph discusses its removal. At five see §4 above. No claim of a false theorem.
2. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1), p. 14 (25)–(26) and subsequent null equation: horizon entropy expansion, positive action derivative and matter NEC. The direct flat comparison keeps both negative squares and uses two ends, not a horizon theorem.
3. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2), pp. 4–5 (2.6), Thm 1 (3.4)–(3.5): positive $C^2$ flat/open model on complete spatial slices, both affine ends, total stress and boundary term; joint lower limit versus independent limits. Their pp. 8–9 (5.7)–(5.12) distinguish round saturation from a negative flat cosh contraction, not this residual comparison.
4. [Zhang–Zhou](https://arxiv.org/pdf/2608.29556v4), p. 11 §VI Thm 1(i),(ii): smooth Bianchi I, complete generator, convergence there **and** some transverse unit vector in the momentum kernel at each time. Flat isotropy supplies both after I.
5. [Leblond–Marolf–Myers](https://arxiv.org/pdf/hep-th/0202094v3), §5.2 p. 16 Fig. 6: spherical height, square de Sitter versus tall generic diagrams; not an anomaly-law implication.
6. [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021v2), p. 11 Cor. 1: global hyperbolicity, compact Cauchy surface, geometric NEC, null completeness and genericity. De Sitter fails genericity.
7. [Galloway–Solis](https://arxiv.org/pdf/gr-qc/0703131v1), p. 3 Thm 1.2: globally hyperbolic asymptotically de Sitter four-dimensional vacuum with positive cosmological constant and line between conformal infinities. An **open subset** containing a Cauchy surface, not unconditional global equality.
8. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1), p. 6 Thm 1: connected complete zero-null-curvature base, bounded logarithm of class $C^2$ and geometric convergence after rescaling. The candidate logarithm is $\log(\cos\eta/v)$ on the full strip only.
9. [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2), p. 2 (4) and next paragraph: normal signature reversal compensated by potential and curvature reversal; no quantum-state correspondence.
10. [Pujolàs](https://arxiv.org/pdf/0809.0005v2), pp. 10,15,17 (10), (21)–(22), (24)–(25), note 6: AdS slices, interval-dependent Casimir contribution, no finite curvature-square contribution in that calculation. These boundary data are not fixed here.
11. [Nakayama](https://arxiv.org/pdf/1211.4628v1), pp. 4–5, counterterm discussion and (16)–(18): spatial flow with derivative anomaly removed. No reliance on an error allegation about (15).
12. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3), pp. 9–11 (3.2), (3.4)–(3.9) and following paragraph: traceless state part, sign $-a_EE_4+d_E\Box R$ in conformal flatness, Majoranas, finite ambiguity. Their no-counterterm assumption is not compulsory here.
13. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4), pp. 7–8 (2.6)–(2.11), (2.13)–(2.16) and following text: Dirac counts, $-18$ zeta or point splitting versus $+12$ dimensional, Euclidean counterterm, vacuum constant $\alpha_{\rm HHR}/2$ in their convention, not a universal zero.
14. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1), pp. 9,12,14–16 (2.13a,b), (3.2a–d), (4.1)–(4.6b) and next paragraph: first tensor minus the variational derivative, opposite third tensor with compensating plus, $+12$ vector; closed conformal vacuum plus radiation. M1 substitutes classical derivatives. Their constant $H$ is $h$, and $8\pi G_N\beta_q=\beta$. They discard the divergent root, not a test on $F$.
15. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), pp. 7,11,13–16 (2.3)–(2.6), (2.10)–(2.13), (3.5)–(3.15). Radiation includes a closed vacuum offset after (3.5); (3.8) divides by nonzero speed. Expandable branches only. From (3.12)–(3.13) I get first-order forcing $-\widetilde\alpha_3/\widetilde a_0^6$, opposite (3.14). Do not infer [journal](https://doi.org/10.1103/PhysRevD.47.1339) wording. Printed (2.4) compared below.
16. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2), pp. 2–3 Condition 1 and qualification: self-consistent semiclassical solutions well below Planck curvature, not arbitrary conserved decompositions.
17. [Santos et al.](https://arxiv.org/pdf/0708.0411v2), pp. 2–3 (6)–(8), (15a): Jordan-frame Hessian with separate inequalities and opposite displayed flat scalar sign. Part I does not require the Hessian contribution separately nonnegative.
18. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI: perturbative constraints when corrections are intended to be small; vacuum reasoning explicitly qualified in the presence of matter.
19. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=6), pp. 3313–14 (18)–(24), (26)–(29), subsequent discussion: constrained linearized flat vacuum at first order; neither curved-background nor all-orders stability.
20. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954–55 (1)–(10), [pp. 1957–58](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=5) (30)–(38): the bracket in **(9)** is $2H\dot U-YU$, last square $X^2$, giving $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ there. Unreduced (10) has $h^2=1/\beta$ at zero cosmological constant. The perturbative matterless reduction gives $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ to first order. No such branch at zero source.
21. [Anderson I erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p. 2695 **lower** correction to (3.3) and second paragraph following it, PDF SHA-256 `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`. Integral begins with the universe. Only the time-symmetric bounce ACS has finite probability, existing for **his** $\beta/\alpha>3$. Not ANEC, no translation to $\chi$ without the main equations.

**S11b.2a–b.** For the printed [20] (3)–(5) the unit static cylinder has $R=6$, Ricci square 12 and no temporal curvature. The time components are $-18,-6,3$, hence the coefficient of $\beta_S$ after division by three is $-2$ via (6)–(7), $-6$ via (9). In both [20] (4) and [15] (2.4) the printed final contraction occurs once. Tracing leaves $R_{ab}R^{ab}-2\Box R$; for example on unit de Sitter this is 36, not zero. The actual conformally flat variation ratio is one third by Weyl square minus Euler, so this is not a complete variational dictionary. It is not a correction to (9)'s de Sitter comparison. Preserve the printed-equation qualification and seek an authoritative edition before using the second tensor.

**Unchecked / hold.** Publisher and Harvest full-text requests for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [Anderson II](https://doi.org/10.1103/PhysRevD.29.615) and journal [15] yielded 401/403, and [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) yielded HTML, not the primary equations. No inference from abstracts or metadata and no priority determination. S11a and journal S11b.1 remain open.

## 7. Static evidence, not replay

I compared the public [untruncated tree](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/224102343a2c39b59572ab8c65d300fd08bbb081?recursive=1) at `224102343a2c39b59572ab8c65d300fd08bbb081` with locally computed blob identifiers: **all 99 files** in the eight exports below, plus 27 for the three comparison roots. I independently retrieved the public [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean), [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) and [receipts](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/receipts.json) of A09b; exact local equality. I compared each exported SHA-256 map and SHA256SUMS with the inputs, each accepted exit-zero target/Main binding, and each root proposition with its text in Main. File hashes below are prefixes.

| Export | Challenge / Main | Plain / paranoid |
|---|---|---|
| [A09b](../proofs/anec-frw-rigidity-kernels/Challenge.lean) | `7073ea5729` / `163415add8` | 150 / 152 |
| [A08a amplitude](../proofs/anec-small-curvature/Challenge.lean#L291) | `3d5bbc73cf` / `f66adb5127` | 79 / 91 |
| [A08a coupling](../proofs/anec-effective-coupling/Challenge.lean#L270) | `1407629e27` / `c8a4109196` | 57 / 58,60 |
| [A07d](../proofs/anec-m2-gh-6/Challenge.lean#L49) | `33f2db47a6` / `42e3159dea` | 146 / 148 |
| [A07j](../proofs/anec-m2-gh-7/Challenge.lean#L62) | `2df5523797` / `d695ff7380` | 160 / 167 |
| [A03 closed](../proofs/anec-effective-coupling-wide/Challenge.lean#L274) | `27848f7b38` / `8afe4e9689` | 120 / 121 |
| [A03 wall](../proofs/anec-effective-coupling-static-wide/Challenge.lean#L273) | `94eebbe787` / `b9125fd73d` | 123 / 128 |
| [A03f](../proofs/anec-effective-coupling-wide2/Challenge.lean#L274) | `0af3d1e8e9` / `4f6b9ac3bd` | 155 / 161 |

* A09b exact UTF-8 fence through final LF `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`; [Main](../proofs/anec-frw-rigidity-kernels/src/Main.lean) `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6`. Definitions 10–29 match. Challenge 39–61 and Main 73,428,478,578: independent whole-real-axis point jets, two implications where $Y>0$, unconditional identities, then global signs for `Antitone` and equality to the **value at zero** implying staticity. No completeness, tensors, affine endpoints, state, or new multiplier. Target `sorry` is not the supplied proof.
* A08a clauses 2 and 4 respectively need the full smooth chart, split, component equation and complete nonzero geodesic; not achronality or integrability for staticity. Effective clause 5 is an ANEC implication, not all-metric rigidity. A07d and A07j use interior jets and two limits; A07j clause 5 has a strict product and **both** bounds, not the new inclusive or irregular-end estimates.
* A03 and A03f common definitions 22–64,103–134,158–237,246–262: smooth Lorentzian chart with timelike time gradient, all components, smooth conserved symmetric split, positive smooth conformal pullback, pointwise Schouten remainder, real affine parameter and nowhere-zero tangent, absolutely continuous a.e.-timelike competitors and **total** integrability. Three closed and two wall negations in the combined statement are not extension, DEC or scalar claims. Original closed Main 6520,7177,7821 and paired relations 8419,8485,8551; wall scale lines 6552,7209,7853 and relations 8422,8496,8570. A03f [Main](../proofs/anec-effective-coupling-wide2/src/Main.lean) has 603 lines, 27 reachable local Lemmas modules; [Pa](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2PaLayer.lean#L14) and [Pb](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2PbLayer.lean#L14) give the degree-seven profiles and Main 285,352,425,492 their two intervals and reversals. The split solution is bound by the records, not the failed monolith 177; successful submission chronology missing.
* All checked toolchains `leanprover/lean4:v4.35.0`, both implicit options false, [comparator](../proofs/anec-frw-rigidity-kernels/comparator.json) `Challenge` → `Main`, nanoda, only `Classical.choice`, `Quot.sound`, `propext`. A09b names `FRWRigid.frw_rigidity_kernels`; plain reports nanoda and lean-default, paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron. Same nine [resolved packages](../proofs/anec-frw-rigidity-kernels/lake-manifest.json), manifest `8c1a327b2c9e481ba0f12d6b11e79a7aa10194e6f454ffe7adfed56c6610aed3`: Mathlib `inputRev` tag `v4.35.0` versus [Lake](../proofs/anec-frw-rigidity-kernels/lakefile.toml) requested, resolved and export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. Preserve the manifest and documented warning; re-resolution is a different experiment.
* [Public history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/frw-classification.md&per_page=12) and retrieved content: Dec 12 UTC 07:22:02 `0be3e735` → 19:14:16 `6e2bf001` → Dec 13 03:30:07 `e26a754d` → [Dec 28 13:31:27](https://github.com/benbromhead/alcubierre_metric/blob/4264879b2963b6be59b4219a0f1e0fce52c299a5/research/papers/frw-classification.md) `02662d37bf56c275dea2919b79b188998324523cc78ac09c6d0b800471c0c4e6`. No public v5 established. [First](frw-classification.review.md), [second](frw-classification.review2.md), [third](frw-classification.review3.md) reports `4eb767a99628`, `02bd0be976a6`, `7dc3396bee79` address v1, [fourth](frw-classification.review4.md), [fifth](frw-classification.review5.md) `f98da9e080b1`, `2bd0dbcdf1b8` v3; §1 pair v4. None covers these v5 bytes.
* Both A09b public path histories begin at the [joint backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-frw-rigidity-kernels), Dec 12 09:11:40 UTC. Earlier creation 06:13:09 and submission 187 at 06:13:37 with audit are **reported internal-only, not publicly replayable**; comparator summaries give finishes at 06:14:28 and 06:16:59. No authenticated ordering or historical builds implied. [Replay notes](../proofs.md) `75d5b37ce8ae` are procedures, not evidence of clean replay. Missing ordered pre-export trail, historical import bytes, raw logs and checker builds remain a hold. No proof jobs run.

## 8. Request dispositions for this digest only

| Request | Decision and basis |
|---|---|
| R19a, a.1 | Addressed. Conditional I vs global II in abstract and §2; necessary/sufficient, no automatic constancy or monotonicity of $Q$, countercontrols in §4 here. |
| R19b, R19M1/P1 (A09b-M1) | Addressed. Both affine ends, full slices and global signs only in the direct special argument, no weighted import; §4 and [1–2]. |
| R19c; R19d | Addressed. Geometry, directions, genericity, open subset, wall and scope [3–11]; center bounds and integrated excess checked separately, §§4–5. |
| R19M2/P2; R19P3; R19M3/P4 | Addressed. Paired quantitative bounds, angular scalar continuation, separate extensions, domain cuts, energies and proper derivatives. R19v5P4 here suggests adding the coordinate map. |
| R19v3M1/P1; M2; M3/P2; M4/P3; P4 | Resolved on these bytes: full action and trace; global sign and two tails plus conditional signs also at zero and existential negative rows; total WEC; three projects, wall sign and widened regime, distinct symbols and numbered sources; tensor vacuum comparison, transfer and fixed-source qualifications. P3 here clarifies scheme language. |
| R19v4M1 | Addressed: [A02 §7.4](small-curvature.md#74-joint-amplitude-and-variation-test) `9ec42c65e46e` uses relative scalar-curvature gradient, wave and frame ratios tending to one along its tail, not FRW $Y$. Abstract retains global NEC, full round line, $C>0$, whole axis for the floor. |
| R19v4M2/P1; R19v4M3/P2 | Addressed: [21] read, not confused with main paper. [Five rays](../../logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md#L25), [two more](../../logs/010-hourly-reconciliation-2026-12-12-utc-posts-12401514.md#L40), [conservative floors](../../logs/012-hourly-reconciliation-2026-12-12-utc-through-post-1841.md#L16) `c0b8a1438a65`, `21703e082c57`, `ac0b5d6157f2` support the reported provenance and $.325,.385$, not a continuum or my interval replay. Internal audit labeled. Bounded logarithm of class $C^2$ fixed. |
| R19v4M4; R19v4P3 | Addressed: normal vs arcsine parameter, barrier vs wall, both inequalities at zero; field lists, flat Planck costs, restricted WEC conclusion, [14] through branch rejection. |
| R19v4P4; P4.1; R16v4E1 | Addressed. Positive implication only, negative threshold, averaged distinction, conservation, scale and conditional ground-energy obstruction rederived (§3). New classification P1 above. No actual negative state. |
| R19v4E1 | Substantive bracket and tails pass independently including A08a.11–12, .14–15; summary placement partial (P2). No import of A08a.13a as a fixed-law result. The older v4 lower bound was already strict. |
| R19e, R1; S12b | Partial. Exact input/receipt and proposition checks §7, tensor tests §§2,9. Historical evidence and independent clean replay still required. |
| R19f, R8; S12a,c | HOLD. This role supplies one independent calculation only. A separate matching correctness review, resolution of every hold and independent **human QFT-on-curved-spacetime specialist review** on final bytes are mandatory before submission. |
| R2; R3; R4; R5; R6 | Units/counts §2; simultaneous test §5 fails for fixed-law negatives here and passes only after changing the split in §3; actual cuts vs extensions §5; residual vs realized stress §§3,5, P1; full sphere §5. No upgrade of another chart by analogy. |
| R7; R9; S10a–e | Supporting scalar proof only; keep the six-condition flat-first synthesis in R23. Physical dictionary, open cells and sign distinctions matter. Not propulsion, pipeline reproducibility or a second full classification; keep P05 separate. Common key and numbered use sites, P2–3 above. S10.1–10 map respectively to R3, R7, R9, R1, S12, R2, R5, S10e, S11, S10c. |
| R12a–e, M1/M1.1, P1–2; S03a–e,e.1 | Trace and tensor signs, rank and true Ricci conversion, no differentiated witnesses, [9–14], interval Casimir, endpoint scalar vs state pass; R12e held. S03.1–4 floors, maxima bounds, DEC/density and schemes checked. .5–6 independent causal and SEC contrast warrants mirror here; Schouten restriction explicit. .7 exact $q$ minima and sufficient margins only. Search history and sharper cleared minima not recovered. [A03i](positive-coupling.md#L435) has $\inf F=u(9/5+57u/4)\to0$ and tail amplitude $\ge3B>3/2$ in that paper's notation; no replay of its full bivariate certificate here. |
| R14a,a.1,b,c,M1,M2,M2.1–3,P1–2; S08a–e | Complete flat chart, both affine ends and exponential exclusion, overlap, direct splitting; $9/11$ formal vs $9/7,144/73$ and later analytical tests, $189/95$ method only. Negative corner keeps its guards. A02 drops homogeneity, A03 flatness and smallness. Numbered references; S08.6 held at S11a. R14v3M1–2/P1–3 strictness, non-power, split and actual lists checked. R14v4M1–3 chronology, multiplier and witness checked; v4P1 weak-sign classification, P2 transported states, P3 other power matter not needed or adopted. |
| R16a–f,P1–3; A07d/A07j | Records not board audits; classical diagrams vs genericity, short strip vs completeness, open subset, bounded-log comparison, global arcsine inequality and both limits, source and floor checked. No disposition of other closed-paper claims. |
| R10a–d/S01a–d; R11a–c/S02a–d,d.1 | [A01](anomaly-classification.md) `c8a150b04427`, [root](../proofs/anec-m2-iff/Challenge.lean) 67/71 unrestricted NEC biconditional only. No imported maximum 18, static cover, or alleged published error; null comparison only. [A02 root](../proofs/anec-wgh-full/Challenge.lean) 139/140 amplitude and Cauchy chart, not derivatives; no inference of proper map, maximal extension, massive state, optimized pulse or new sign range. R10d/R11c replay remains open. |
| R13a–e/S04a–d; R15a–e/S05a–d,c.1–2; R17–18 | [Open bounce](open-vacuum-bounce.md) `271442bb4c89`, [root](../proofs/anec-m2gh-u3-all/Challenge.lean) 141/142 existential source; tuned $\Lambda=-3\beta/\alpha^2$, central scalar product 6 already fails the cap. No arbitrary-source, Taylor, stability, separate inextendibility, heading or published-citation clearance. No radial CAS, angular or trace obstruction, quadratic-sign, density, mode, axis or endpoint claim imported. Separate jet and screen papers are not premises. |
| S11a,a.1,b,b.1–3,b.2a–b | Primary equations and access limits §6. Accessible correction, closed branch, Jordan, perturbative order and printed-component comparison checked; main early sources, authoritative tensor resolution and journal sign held. |

## 9. Independent calculation and observed output

Executed in isolated Python eval with assertions enabled. Equivalent command: `python3 -` with this entire block on stdin (standard library only). I wrote the calculation from the definitions and numerical inputs; no repository or earlier report code was run. No symbolic or numerical output is a formal proof.

`A` stores exact polynomials in two indeterminates. For the mixed reduction, `b,t` are the normal and tangential sectional curvatures, `u1,u2` are $H\dot U,\ddot U$. Each identity is at most quadratic in each curvature and affine in each derivative jet, so the grid is unisolvent; the coefficient comparison covers both actual sign choices. For the signed test `x,d` denote $x_c,\delta_c$. The norm uses the full parameter rectangle. In the flat tests `x` is $y_b$, then the multiplier ratio for the join. In the closed tests it is $\xi$, with `X,Y,U` over $q^2$ and `rho,N` over $q^4$. `J` takes the time derivative of a numerator over $q^n$, with the signed hyperbolic tangent factored out and resulting denominator $q^{n+1}$. `gamma/den` is the pointwise threshold for $\sigma^2 C_r$, `fr/den` that for $10^6 C_r/\beta$. Bernstein subdivision is exact midpoint de Casteljau; early success implies success on all descendant cells. Flat output columns are endpoint factor, reference and scaled central **time** products (not the scalar maximum on the original), reference coupling infimum, and reference lower probes for $D_1^2$ and $D_2$ respectively. Floats are for display and Planck conversions only.

```python
from fractions import Fraction as F
from math import comb, factorial, pi
from itertools import product
class A(dict):
 def __init__(self,value):
  if not isinstance(value,dict):value={(0,0):value}
  super().__init__((ij,v) for ij,v in value.items() if v)
 def __neg__(self):return A({ij:-c for ij,c in self.items()})
 def __add__(self,b):
  d=dict(self)
  for k,v in A(b).items():d[k]=d.get(k,0)+v
  return A(d)
 __radd__=__add__
 def __sub__(self,b):return self+(-b)
 def __rsub__(self,b):return -self+b
 def __mul__(self,b):
  d={};b=A(b)
  for (i,j),c in self.items():
   for (k,l),e in b.items():
    t=i+k,j+l;d[t]=d.get(t,0)+c*e
  return A(d)
 __rmul__=__mul__
 def __pow__(self,n):return self*self**(n-1) if n else A(1)
 def dx(self):return A({(i-1,j):c*i for (i,j),c in self.items() if i})
 def at(self,u):return A({(0,j):sum(c*u**i for (i,k),c in self.items() if k==j) for j in {l for i,l in self}})
 def val(self,u):return self.at(u).get((0,0),0)
 def size(self):return sum(abs(c)*F(1,1000**j) for (i,j),c in self.items())
 def bern(self):
  n=max(i for i,j in self); assert all(j==0 for i,j in self)
  return [sum(v*F(comb(k,i),comb(n,i)) for (i,j),v in self.items() if i<=k) for k in range(n+1)]
def positive(p,levels,strict=True):
 def test(b,n):
  if min(b)>0 or (not strict and min(b)==0):return
  assert n>0
  left=[];right=[]
  while b:
   left.append(b[0]);right.append(b[-1]);b=[(a+c)*F(1,2) for a,c in zip(b,b[1:])]
  test(left,n-1);test(right[::-1],n-1)
 test(p.bern(),levels)
x=A({(1,0):1});d=A({(0,1):1});s=1-x
# Mixed-component reduction; independent normal and tangential sectional curvatures.
for eps,b,t,u1,u2 in product((-1,1),range(3),range(3),range(2),range(2)):
 X=-eps*t;Y=-eps*b-X;U=Y+2*X
 Rn=3*b;Rt=b+2*t;R=Rn+3*Rt;box=-6*(u2+3*u1)
 for i,(r,z) in enumerate(((Rn,-6*u2),(Rt,-6*u1))):
  h1=2*z-2*box+F(R*R,2)-2*R*r
  h3=r*r-F(2*R*r,3)-F(Rn**2+3*Rt**2,2)+F(R**2,4)
  assert eps*(r-F(R,2))==3*X+2*i*Y
  assert -h1/6==3*Y*U-6*u1-i*(4*Y*U+2*(u2-u1))
  assert -h3==-3*X**2-4*i*X*Y
print('mixed tensors pass')
# x = cos^2 eta, d = distortion; polynomial norms on the parameter box.
l=1+d*x**2;B=1+5*d*x**2
X=s*B**2+x*l**2;Y=x*l*(B-2*s*B.dx()-l);U=2*X+Y
assert Y==4*d*x**2*l*(6*x-5)
J=x*l**2*U.dx();R=4*x*s*J.dx()+(2-4*x)*J
Z=A({(i-2,j-1):c for (i,j),c in R.items()});assert min(i for i,j in Z)>=0 and min(j for i,j in Z)>=0
assert Z.at(1)==-48*(1+d)**2
T=l*(6*x-5);Ta=-2*U*T-Z*F(1,4);Tb=-2*X*T
assert Ta.at(1)==(1+d)*(-4*(1+d)**2+4*(3-2*d)*(1+d))
assert Tb.at(1)==-2*(1+d)**3
D=lambda p:l*p.dx()-4*l.dx()*p
for seq,lim in [([D(T)-6,D(Ta),D(Tb)],[F(55,1000),308,14]),([X,Y,U,Z,-2*x*s*l*B*U.dx()],[F(1019,1000),F(45,1000),F(2009,1000),728,F(97,1000)])]:
 print('norms',*[round(float(p.size()),8) for p in seq]); assert all(p.size()<m for p,m in zip(seq,lim))
assert (Z.at(F(5,6))-F(40,3)).size()<1
print('model at zero of Y',Z.at(F(5,6)))
print('integral prefactor',-32*(F(comb(8,4),4**4)-F(comb(10,5),4**5)))
# Flat flow; x=(H/h)^2. Recover null sum from density and also from independent jets.
poly=lambda c:sum(n*x**i for i,n in enumerate(c))
for i,(vals,t20,L,E,floor) in enumerate([
 ([1790,146,103,63,66,75],0,F(33,160),F(297,640),1000),
 ([1790,146,103,63,66,75],-243,F(999,1000)*F(33,160),F(999,1000)*F(297,640),20000),
 ([1745,134,93,92,-35,181],-210,F(20632,100000),F(47454,100000),40000)]):
 P=(poly(vals)+t20*x**20)*F(1,1000);g=s*P;j=g.dx();g0=g.val(0)
 rho=3*(x-E*x**2+L*(g**2-6*x*g-4*x*g*j));w=-rho.dx()*F(1,3)
 assert w==-1+2*E*x+L*(6*g+6*x*j+2*g*j+4*x*(g*j).dx())
 for p in (P-F(3,2),P.dx()+F(486,100),w-F(1,floor),rho-F(3,2),rho-g*w-1,-j-1,j+3):positive(p,6)
 peak=3*E*g0;scal=6*L*(g+2*x);lam=F(floor,floor+1) if i!=1 else 1
 if i:
  assert P.val(1)==2;positive(peak-scal,6)
 else:
  u=F(87,100);positive(-scal.dx().dx()-F(1,10),0)
  assert F(24929,10000)<scal.val(u) and scal.val(u)+5*scal.dx().val(u)**2<F(2493,1000)
 z=F(1,4);first=L*(g.val(z)*j.val(z)/g0)**2;second=-2*L*g0*j.val(0)
 print('flat',P.val(1),float(peak),float(peak*lam),float(1-4*L-2*E),round(float(first),7),float(second))
 if i==2:
  for ns,nu in [(354868,12),(1066678,-18)]:
   den=ns+nu*13411;assert E*den==L*(ns+62*13411)
   print('Planck / pi',360*L/den,'scalar upper / pi',float(360*peak/den))
expbound=sum(F(243,100)**k/factorial(k) for k in range(9))+F(243,100)**9/factorial(9)/(1-F(243,1000));assert expbound<12
for M,m,q,c in [(F(323,125),2,3-F(7,5)*x,125**2),(F(261,100),F(9,4),F(5,2)-F(3,4)*x,25600)]:
 p=m*(2-q*(2*x-1));dlt=2*p-1-F(1,4)*p**2-6*m*(M-q)*s
 a=sum(b*(F(2,3)+x*F(1,3))**i for (i,j),b in dlt.items());positive(a,4)
 print('threshold',9*M/(4+3*M),[c*dlt.get((i,0),0) for i in range(5)],[(4*m-1-m*m)*(1+3*M/4-3*M/(8*k))-3*m*(M-q.val(k)) for k in [F(2,3),F(1)]])
for K,ns,q1,u in [(680,12,-820,F(2044287,98150000)),(616,8,-1080,F(3282,100000))]:
 H2=360*pi*u/(18-ns);print(K,round(H2,6),round(H2*6*(1-q1/500+(1000/K)**2),6))
# Sharper scaled transfer test (last row, distinct from the draft).
positive(P.dx()+3,6);positive(lam*(1+w)-1-F(1,80000),9)
r=F(3,2);ex=sum(r**k/factorial(k) for k in range(6))+r**6/factorial(6)/(1-r/7)
print('scaled',ex,ex<5,F(3,4)*3/80000/5)
# Closed families. Curvatures use denominators q^2 and local stresses q^4.
rows=[(680,[-820,485,-446,289,-129],10,14,2631,1813,4799,5092),
 (760,[-558,223,-195,109,-57],14,20,2229,1517,8527,7070),
 (821,[-388,101,-88,38,-24],20,28,1759,1238,8111,5996),
 (616,[-1080,868,-980,1035,-1008,669,-235],7,F(17,2),3282,2609,3653,3627),
 (615,[-1069,817,-890,898,-850,550,-194],F(17,2),10,2674,2212,5570,6018)]
for K,co,a0,a1,u0,u1,t0,t1 in rows:
 q=poly([1000]+co);p=q-2*s*q.dx();qq=q**2;Q=qq**2
 lifetime=sum(F(c*comb(2*i,i),K*4**i) for i,c in enumerate([1000]+co));assert lifetime<1
 assert max(q.dx().bern())<0 and q.val(1)>=100
 J=lambda z,n:2*s*(q*z.dx()-n*z*q.dx())
 X=x*p**2+s*Q*F(1,K**2);Y=s*p*q+x*J(p,1)-s*Q*F(1,K**2);U=Y+2*X
 assert J(X,2)==2*p*Y
 m=Y.val(0)/qq.val(0);D=J(U,2);Z=J(Y,2)
 for pol in [m*qq-Y,m*qq+Y,U,X+Y,3*X+Y]:positive(pol,3,False)
 fl,fu,bl,bu,ru,al,au,first,second,center=((65,4,106,120,77,18,21,24,15,54) if len(co)==5 else (100,9,122,130,120,20,23,30,37,50))
 frac=[];cent=[];den=4*s*q**8
 for side,(chi,raw,ppm) in enumerate(((a0,u0,t0),(a1,u1,t1))):
  u=F(raw,100000);b=chi*u
  f=qq+2*u*U-2*b*X
  rho=3*X*qq-3*b*X**2-3*u*Y*U+6*u*x*p*D
  N=-2*Y*f-2*u*(s*D*q+x*J(D,3)-x*p*D)
  assert J(rho,4)+3*p*N==A(0)
  ne=poly([sum(N.get((i,0),0) for i in range(k+1)) for k in range(max(i for i,j in N))]);assert s*ne==N
  for pol in [10000*f-fl*qq,bu*qq-200*b*X,ru*qq-600*u*U,au*qq-30*b*(X+Y),au*qq-10*b*(3*X+Y),10**6*ne-Q,10*rho-19*Q,2*rho-N-3*Q,rho-N]:positive(pol,3,False)
  t=F(27,100);z=F(4,25)
  assert (100*f-fu*qq).val(t)<0 and (200*b*X-bl*qq).val(t)>0
  assert (30*b*(X+Y)-al*qq).val(0)>0 and (2*b*X-qq).val(0)>0
  assert 10000*u*z*Z.val(z)**2>(first*m*q.val(z)**3)**2 and 100*u*abs(Z.val(0))>second*m*q.val(0)**3
  cent.append(12*(b-2*u)*F(1000**2,K**2));assert min(cent)>F(center,10)
  gamma=3*K**4*ne;fr=10**6*gamma*(1/b);frac.append(fr)
  positive(fr-ppm*den,7);positive(10**9*gamma-804467*den,3)
  t=0 if side else F({760:117,821:83}.get(K,0),1024)
  assert (fr-(ppm+1)*den).val(t)<0 and (10**6*gamma-4358*den).val(0)<0
  if K==616:assert (fr-3900*den).val(0)<0
  if K==616 and side:assert (10**9*gamma-804468*den).val(0)<0
  if K==821 and not side:positive(10**9*gamma-2853624*den,12)
  t={760:F(2113,20000),821:F(203331,2500000)}.get(K,0)
  assert (10**9*gamma-2853625*den).val(t)<0
  if K!=760:assert (fr-8876*den).val(F(83,1024) if K==821 else 0)<0
 if K==760:
  z=F(7381,10000);t=F(2113,20000);mix=(1-z)*frac[0]+z*frac[1];positive(mix-8875*den,7)
  assert 1/((1-z)/a0+z/a1)==F(1400000,77857)
  assert (frac[0]-frac[1]).val(0)>0 and (frac[0]-frac[1]).val(t)<0
  assert all((mix-8876*den).val(c)<0 for c in [0,t])
 print(K,lifetime,q.val(1),min(cent),t0,t1)
```

Observed output:

```text
mixed tensors pass
norms 0.05406 307.81767195 13.0813032
norms 1.018049 0.044044 2.008054 727.89836976 0.09648528
model at zero of Y {(0, 0): Fraction(40, 3), (0, 1): Fraction(250, 9), (0, 2): Fraction(3125, 162), (0, 3): Fraction(78125, 17496)}
integral prefactor -7/8
flat 2243/1000 2.492015625 2.489526098901099 -0.753125 0.3410046 1.2138885
flat 2 2.489523609375 2.489523609375 -0.751371875 0.3406636 1.2126746115
flat 2 2.4842169 2.4841547961300967 -0.77436 0.3254979 1.1600115048
Planck / pi 9/62500 scalar upper / pi 0.0017338466149670415
Planck / pi 9/100000 scalar upper / pi 0.001083654134354401
threshold 2907/1469 [Fraction(-15750, 1), Fraction(353250, 1), Fraction(-855625, 1), Fraction(647500, 1), Fraction(-122500, 1)] [Fraction(2699, 2000), Fraction(3, 1000)]
threshold 2349/1183 [Fraction(-201316, 1), Fraction(793116, 1), Fraction(-1076625, 1), Fraction(558900, 1), Fraction(-72900, 1)] [Fraction(6593, 25600), Fraction(97, 12800)]
680 3.926022 113.131369
616 3.711855 129.069015
scaled 126209/28160 True 9/1600000
680 174023/174080 379 7893/1445 4799 5092
760 194423/194560 522 20061/3610 8527 7070
821 52535/52544 639 3799440/674041 8111 5996
616 1261335/1261568 269 123075/23716 3653 3627
615 628277/629760 262 139048/25215 5570 6018
```
