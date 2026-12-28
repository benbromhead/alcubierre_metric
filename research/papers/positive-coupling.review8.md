# A03 v5 · Physical-relevance review 8

<!-- review: physics 5cce6e00df28031c2001c3c90efd1d14dfdbfb7dee0ec16af803773256fb988c -->

**Independent agent verdict: revise and hold external submission.** Not peer review, a replay or priority clearance. I computed SHA-256 `5cce6e00df28031c2001c3c90efd1d14dfdbfb7dee0ec16af803773256fb988c` for the [reviewed manuscript](positive-coupling.md). I found no physical refutation of the closed and static chart counterexamples **for the specified exact law**. No release without independent clean comparison and human review by a specialist in quantum field theory on curved spacetime.

**Abstract.** A negative *total* achronal null integral coexists with a canonical residual scalar in this unreduced, rank-restricted model. On the closed $10\le r\le28$ recipes, $0.006575\le\inf F<0.040$, the joint amplitude exceeds 1.8 and the active second-derivative ratio exceeds 3.86. For one particular free-field trace match $R(0)\ell_P^2\simeq113.13$. Neither the $7$–$10$ bridge, the sign-reversed static witnesses nor the varying closed family supplies small amplitude and slow variation together. The two incomplete charts have complete natural extensions preserving the line, only one globally hyperbolic. There is no demonstration of a controlled semiclassical violation. The **external** saturation test matters: the best five-recipe radiation margin for residual NEC is a supremum, not a maximum, for an unforced canonical scalar. That is not an objection to the **unshifted** reconstruction in §6.2.

## 1. Findings that affect interpretation

* **R12-P8.1 · §§6.2, 6.4, Table 3.** Keep the scalar row explicitly tied to the original split. The table itself is correctly scoped. A sentence warning that the closed residual at the NEC ceiling need not admit the same kind of field would prevent a consequential misreading. The external calculation in §4 below establishes an actual obstruction at saturation, not just failure of the positive-square-root algorithm. Conversely it would be false to rule out all saturated examples. These observations are not chart-receipt conclusions.
* **R12-P8.2 · §§6.3–4, source comparison.** The recovered Simon comparisons are defensible as printed-equation comparisons. Add the caveat that [12], p. 13 **immediately after (3.5)**, explicitly puts a closed-universe order-$\hbar$ Casimir contribution in its radiation normalization. It is not enough to match notation and set that parameter to zero in [4]'s split. Absent a common reference state and renormalization, neither add that amount to (1) nor infer agreement of the two vacuum conventions. This is a missing comparison, not evidence that v5 has the wrong sign.
* **R12-P8.3 · minor, §5.** The short length $v/(2+2\sqrt{S_X})$ mixes a number and an inverse length unless a length unit has been fixed. Use $v/(2\sqrt{S_X})$: $0<S_X<\infty$, and $|dv/d\eta|\le\sqrt{S_X}$ gives exactly the needed factor $3/2$. In §3 reserve $v$ for reciprocal scale rather than also naming a test vector $v$. The substantive older notation complaints are addressed.
* **R12-P8.4 · cross-reference.** §1 now points to the right [synthesis v4](frw-anec-classification.md). Read “agree” as applying to its §4.3 **positive** $C_\star$ half-floor paragraph and §5.1's transfer discussion, not its unqualified Table 2 cell or shifted-cosine gloss. A03 supplies technical evidence, not a second classification. The [catalog](../../README.md#L122-L143) still describes an older synthesis and supersession; reconcile that distinction separately. Do not transfer a clearance to R23.

| Notation in this report | Meaning |
|---|---|
| $G_{\rm N},\ell_P$ | Newton constant, $\sqrt{G_{\rm N}}$ for $\hbar=c_{\rm light}=1$ |
| $G,T^Q,S_{\rm cl}$ | Einstein tensor (total), prescribed local model and residual $G-T^Q$, scaled by the Einstein-equation convention |
| $e,\xi,b_0$ | Normal sign, proper normal coordinate and warp: $(-1,t,a)$ or $(+1,s,b)$ |
| $H,U,X,Y,W$ | $\partial_\xi\log b_0,b_0^{-2},H^2+U,\partial_\xi H-U,Y+2X$ |
| $P,\mu,f,F$ | Schouten tensor, metric part in (2), $1-\alpha R/3$ and $f-4\beta\mu$ respectively |
| $\alpha_c,\beta_c,C,C_\star$ | Closed signed coefficients, $C=\beta_c$, $C_\star=2\beta_c+4\alpha_c$; actual pair $(\alpha,\beta)=-e(\alpha_c,\beta_c)$ |
| $c,u,B,r,K,q,x,z$ | Inverse length, $-\alpha_c c^2,\beta_c c^2,B/u$, profile constant, polynomial, $\tanh^2(c\xi),1-x$ |
| $\rho,p,N,\varphi,V$ | Closed residual density, pressure, sum (also mirror **data**), reconstructed scalar and potential |
| $\mathcal B,D_j$ | Joint curvature amplitude and proper normal variation ratios of §4.5 |
| $\eta,L,\ell,k,v,S_X$ | Conformal coordinate, total width, physical affine parameter, tangent, reciprocal scale, $\sup X$ |
| $C_r,C_*,C_Q,\delta_*$ | Transferred radiation constant, residual maximum, enlarged-model NEC onset, $C_*/\beta_c$ |
| $w,M,A,D,J$ | Reweighted right fraction, ppm numerator, $zq^8$, stationary polynomial, turn obstruction polynomial (§4) |
| $g_N,n$ | $a^4N$ and the changed closed null sum |

## 2. Reduction, energy and regime

I used $(-+++)$, the Riemann sign in (1), and one proper normal coordinate. The slice has intrinsic sectional curvature $-e$ before warping; $\Gamma^\xi_{ij}=-e H g_{ij}$ and $\Gamma^i_{\xi j}=H\delta^i_j$ give Ricci normal entry $-3(X+Y)$ and slice multiplier $-e(3X+Y)$. Thus $R=-6eW$, $\mu=-eX/2$. A normal scalar has Hessian entries $(\partial_\xi^2,eH\partial_\xi)$ acting on it. Insert these pairs in (1), using normal Ricci square $eR_{\xi\xi}^2$ and the squared slice multiplier. The normal entries of $G,H^{(1)},H^{(3)}$ are $3X,-6H\partial_\xi R-18eYW,3eX^2$. The residual normal entry and normal minus $e$ times slice multiplier are
$$
\rho=3X+\alpha_c(3YW-6H\partial_\xi W)-3\beta_c X^2,\qquad
N=-2Y+\alpha_c[4YW+2(\partial_\xi^2W-H\partial_\xi W)]+4\beta_c XY.
$$
Thus the slice multiplier is $-ep$; tangential null directions on the wall have zero residual contraction, not a defined quotient by zero. With $\partial_\xi X=2HY$, $\partial_\xi Y=\partial_\xi W-4HY$ and $\partial_\xi H=X+Y-H^2$, conservation gives $\partial_\xi\rho+3HN=0$, including the turn. Slice divergence vanishes by isotropy and dependence on $\xi$ only. The attachment checks both components independently of the rank argument.

For a rank-one Schouten remainder, the mixed Ricci scalar part is $2\mu+R/6$, not $\mu$. The null Ricci-square multiplier is $R-2(2\mu+R/6)$ by the trace, so $H^{(3)}_{kk}=-4\mu R_{kk}$; this includes a null or zero covector. A difference of two rank-one terms cannot equal a nonzero multiple of the metric. Uniqueness is not a smoothness assumption, and algebraic multiplicity alone is not the rank test. The product term in $f''/F=(f'/F)'+f'F'/F^2$ is **plus** where differentiable along the line; it has no general sign. The two examples reverse both couplings when reversing the normal, not just the scale-factor potential.

**Matter.** The residual equals a canonical stress on these backgrounds: $\partial_\xi\varphi=\sqrt N$, $V=-e(\rho-N/2)$ give normal entry $N/2-eV=\rho$ and slice multiplier $-eN/2-V=-ep$. Conservation implies its equation because the gradient never vanishes at a finite point. At an end, $h=\sqrt z$ gives $|d\varphi/dh|=\sqrt{P_N}/(q^2\sqrt{1-h^2})$ regular and nonzero. Thus inversion is analytic there. A further check: if $N/c^2=\kappa h^2+O(h^4)$, $\kappa>0$, conservation yields $\rho=\rho_\infty+3c^2\kappa h^2/2+O(h^4)$; hence $V_{,\varphi\varphi}\to-2ec^2$. The sign change is real; neither endpoint mass nor existence by reconstruction proves stability. This does not specify a common potential across the family, a quantum state, or initial data for a predictively selected branch.

**Global conditions.** Yes means everywhere, no means fails somewhere. These signs persist on the natural extensions. The last three model rows concern an altered split, and the last two of these use checks beyond Table 3.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Closed residual / reconstructed scalar | yes | yes | yes | no |
| Static residual / reconstructed scalar (finite rows) | yes | no | no | yes |
| Either total $G$ | no | no | no | no |
| Either prescribed $T^Q$ | no | no | no | no |
| Each nonzero signed curvature summand separately | no | no | no | no |
| Positive radiation alone | yes | yes | yes | yes |
| Closed changed residual, $0\le C_r\le C_*$ | yes | yes | yes | no |
| Same, $C_r>C_*$ | no | no | no | no |
| Enlarged closed model, $0\le C_r\le C_*$ | no | no | no | no |
| Finite recipes, enlarged model, $C_*<C_r<C_Q$ / $C_r\ge C_Q$ | no / yes | no / yes | no / yes | no / no |
| Varying family, enlarged model, any finite $C_r>C_*$ | no | no | no | no |
| Independent unspecified quantum state | unknown | unknown | unknown | unknown |

Closed SEC fails by $\rho+3p\to-6c^2(1-B)$. The static principal entries $(p;\rho,-p,-p)$ give NEC sums $(N,0,0)$ and SEC sum $\rho-p$ but negative energy in the tails. Negative total average forces a negative null contraction somewhere, and where the residual has NEC the model contraction is no larger; each other condition implies NEC. For the separate corrections, $Y$ has both signs by (13) and $\int N\,d\xi/b_0=-2\int FY\,d\xi/b_0>0$. Also $\partial_\xi^2W-H\partial_\xi W+2YW$ changes sign between $x=0,1/2$ (attachment), so neither signed summand escapes. The shifted residual has nonpositive pressure, so NEC suffices for DEC. It is not the original law.

**Additional check, not in the draft.** A large enough positive transfer can restore *model* NEC after ruining residual NEC. In end units $c=1$, let $d_Q=3X-\rho$, $n_Q=-2Y-N$. On all five finite recipes $d_Q>0$, $2d_Q-n_Q>0$. The least $C_r$ giving enlarged-model NEC is
$$ C_Q=\tfrac34\sup(-a^4 n_Q)=-\tfrac34 a(0)^4 n_Q(0),\qquad .472<C_Q/\beta_c<.642. $$
Indeed with $b_Q=q^4 n_Q/z$, the polynomial $[b_Q(x)q(0)^8-b_Q(0)zq(x)^8]/x$ is strictly positive, including the removable endpoint. All tests are affine before optimizing. Radiation increases both density and DEC difference; SEC still fails since $d_Q\to3B$ and the sum tends to zero. In contrast §6.1 has $(Y/z)(1)>0$, hence $n_Q$ is negative of order $z$ in the tails and no finite $O(z^2)$ addition suffices. These are algebraic split tests only. In particular **both parts cannot satisfy NEC together**; the total has not changed.

**Uniform scales, not samples.** Use global adapted-frame suprema $\mathcal B=\sup\max(|\alpha R|,\max_i|\beta\lambda_i|)$ for mixed Ricci eigenvalues and $D_j=C^{j/2}\|\partial_\xi^j Y\|_\infty/\|Y\|_\infty$ (zero for $Y\equiv0$; no pointwise division). Each finite interpolant, including its mirror, satisfies:

| Rows | $\inf F$ | $\sup 2CX$ | $\mathcal B$ | $D_1$ | $D_2$ | $C\lvert R(0)\rvert$ |
|---|---|---|---|---|---|---|
| 10–28 | $[.006575,.040)$ | $(1.069,1.20]$ | $(1.8,2.1]$ | $(1.29,1.40]$ | $(3.86,4.28]$ | $>6.77$ |
| 7–10 | $[.01,.09)$ | $(1.22,1.30]$ | $(2,2.3]$ | $(1.24,1.33]$ | $(3.76,4.15]$ | $>7.67$ |

I verified $\|Y\|_\infty=Y(0)$ on these rows; the strict derivative lower tests use $\tanh(c\xi)=13/50,0$. For Table 1, $.11<C|\partial_\xi^2 R(0)/R(0)|<.16$, and as a family $\inf F<.006577$, $\sup 2CX>1.1995$. $x=1/4$ defeats the half-floor and $1-2CX>0$ on every interpolant; deleting the first correction is **not** order reduction. §6.1 has $\mathcal B\ge3B>3/2$, $D_1>26\sqrt B/11$, $D_2>108B/11$ from the uniform $11u$ bound and the two numerator tests. The $|\alpha|$-only derivative ratios can vanish with $u$ yet the active-scale ratios do not. None passes either $(.1,.1,.01)$ or $(9/11,.1,.1)$ simultaneously. These are diagnostics, not universal validity criteria.

**A03i.5, now in §6.1.** In the [AFGap family](../anec/round2/afgap.md#L12-L27), checked against [K52](../anec/round2/audit-K.md#L499-L507), the height corrections are both negative and $r=B/u$ decreases to $16573167/592000<28$. Subtract the end value before dividing by $uz$. I recover the least Bernstein coefficient $4960602824518294153646926749/3276800000000000000000000000>3/2$ at $(9,16)$. Thus **exactly** $\inf F=u(9/5+57u/4)$, not attained at finite time, and $r\inf F\to9/10$. The fixed-shape obstruction is different: bounded $B$ along a subsequence forces the limiting $F=0$ throughout an open $Y>0$ interval, hence constant $X$, then $H=0$, impossible there. Unbounded $B$ along a subsequence defeats positivity directly. Neither argument classifies lower ratios. R23 Table 6's upper estimate is compatible but weaker; its samples do not prove these bounds.

## 3. What can be a quantum source?

**Scale restoration.** Here $T^Q=-\alpha H^{(1)}/6-\beta H^{(3)}$ already includes $8\pi G_{\rm N}$, so $[\alpha]=[\beta]=[C_r]={\rm length}^2$. In these conventions the traces of the two tensors are $-6\Box R,E_4/2$ respectively, $E_4$ the Euler density. Write the unscaled trace as $d_{\rm GP}\Box R-a_E E_4$. Then $(\alpha,\beta)=8\pi G_{\rm N}(d_{\rm GP},2a_E)$. In $\ell_P^2/(360\pi)$ units a real conformal scalar gives $(1,1)$, Dirac $(6,11)$, Majorana half Dirac; the vector gives $(-18,62)$ or $(12,62)$ depending on the subtraction. For $T_{ab}=-2\,\delta S/(\sqrt{-g}\,\delta g^{ab})$, adding $+\lambda\int\sqrt{-g}R^2$ to the matter action gives $\Delta\alpha=-96\pi G_{\rm N}\lambda$. Thus $\lambda=1/(1152\pi^2)$ takes $12$ to $-18$. A compensated gravitational shift does **not** change the effective equation. An uncompensated choice changes its physics; it cannot flip the Euler coefficient to give the static mirror.

Example: 12 real scalars, no fermion and one vector give $(-6,74)$, $r=37/3$, rather than $(24,74)$. On $K=680$ I find $u=2044287/98150000$, $c^2\ell_P^2=60\pi u\simeq3.926022$, $a(0)/\ell_P\simeq.343188$, $R(0)\ell_P^2\simeq113.131369$. Multiplying the whole content and subtraction by $m_{\rm copies}$ divides the two squared inverse scales by $m_{\rm copies}$ and multiplies the radius by $\sqrt{m_{\rm copies}}$. The active dimensionless curvature and variation tests are unchanged. This is not a proof against every possible large-species approximation, but it is no control argument either. On the static Einstein cylinder $T^Q_{tt}=3(\alpha+\beta)/a^4$: the corresponding numbers are $6,51/2,132$ for scalar, Majorana and the first vector prescription, $222$ for the second vector prescription. The change of $-90$ shifts the reference energy too; it is not a gas of negative radiation. Equal-local-trace conserved isotropic differences give $C_r/a^4$ by conservation; that determines neither the reference value nor which signs are accessible as state changes.

**New external state test, not v5 or its receipts.** There is a better conditional case for the full closed examples than merely fitting a trace. In [21], $I=-H^{(1)}$ and their third tensor equals $H^{(3)}$ here. With $n_s$ identical massless real conformal scalars, per-field subtraction $\alpha_{\rm KM}$ multiplying $I$ in the **unscaled stress**, their (79), (92) give
$$
\gamma=6\alpha_{\rm KM}+1/(2880\pi^2),\qquad
(\alpha_c,\beta_c)=8\pi G_{\rm N}n_s(\gamma,1/(2880\pi^2)).
$$
Taking $\alpha_{\rm KM}=-(1+1/r)/(17280\pi^2)$ matches the chosen ratio and $c^2=B/\beta_c$ fixes the geometry. This is tuning an independent local coefficient, not a prediction. With their (119) reference and $C_\omega=0$, (92) gives the **whole local tensor**; (121) passes the static check above. The positive-frequency state is well founded on the full sphere: the ultrastatic oscillator operator $-\Delta_{S^3}+1$ has frequency gap 1, and its ground state is stationary, a bisolution, with causal CCR commutator [22]. Restrict first to the causally convex time slab, then use positive smooth conformal rescaling [23]. No boundary prescription on a half-sphere or on AdS follows. Equations (92)–(119) in [21] use a specific reference identification; the trace integration alone doesn't prove that normalization. The comparison assumes this prescription with lower-order gravitational constants fixed.

Occupy only the spatially constant mode of **one** field above that reference, with mean $m\ge0$. For example replace $\chi_1$ by $\sqrt{1+m}\,\chi_1+\sqrt m\,\overline{\chi_1}$; this preserves (62) and changes the two-point function by a smooth finite-mode bisolution. On the unit cylinder $|Y_1|^2=1/(2\pi^2)$. For the homogeneous conformal mode the improved density is $(|\chi'_1|^2+|\chi_1|^2)|Y_1|^2/2$ (curvature improvement $G_{\eta\eta}/6=1/2$; spatial Laplacian zero). The interference terms cancel; subtracting the vacuum gives $m/(2\pi^2)$. Equivalently substitute $\phi_{\rm mode}=\chi_1Y_1/a$ in the sum of kinetic term and $(G_{tt}\phi_{\rm mode}^2+3H\partial_t\phi_{\rm mode}^2)/6$; all scale derivatives cancel. Thus
$$
\Delta\rho_{\rm phys}=\frac{m}{2\pi^2 a^4},\quad \Delta p_{\rm phys}=\frac{\Delta\rho_{\rm phys}}3,\qquad C_r/\beta_c=1440m/n_s.
$$
For $m=10^{-6}$ and $n_s=1$ this is 1440 ppm, strictly admissible on all five finite recipes. For a varying-family member choose $m$ below its own ceiling, not fixed independently of $u$. The shift itself passes all four conditions. The tuned vacuum and the excited expectation with this small shift fail all four as in §2. This supplies a **candidate full-sphere state plus separately reconstructed classical source** at the expectation-value level. It is not a solution of [21]'s quantum-only collapse data constraint (123). It supplies neither small stress fluctuations nor a state for the mirror, a stability analysis, control of omitted terms or a generic result about fields in [1]. No such construction should be attributed to A03.

## 4. Radiation envelope and the external scalar obstruction

**Reconstruction of the bounds.** At $c=1$ the changed residual has $\rho-C_r/a^4$ and $n=N-4C_r/(3a^4)$. Thus $C_*=3\min g_N/4$. On each finite row put $w=\theta B_R/B$, where $\theta$ is the actual right interpolation fraction. Then $1/r=(1-w)/r_L+w/r_R$, $M=750000K^4P_N/B$ is affine in $w$ and $M/A$ is the pointwise ceiling in ppm of $\beta_c$. The integer endpoint floors in the output are rounded **down** with interval width 1 ppm; the indicated rational tests give both sides. $K=616$ already fails at the center at $0.39\%$ throughout; all four others pass $0.4\%$. At $K=760$, $\theta=1/2$ gives $r=30773/1873$, 8769–8770 ppm, not a linear interpolation of endpoint minima. For $10^9 C_*c^2$ the overall minimum lies in $(804467,804468)$ and maximum in $(2853624,2853625)$ by common trial points and lower polynomial comparisons. For the varying family, $3P_N/(4u^2)\to j_0(x)$ uniformly, $j_0(1)=654003/10000$; uniform positivity near 1 keeps minimizers of the quotient away from the pole. Thus the limit of $C_*c^2/u^2$ is in $(.164904282,.164904283)$, that of $\delta_*/u^2$ twice as large. No fixed positive fraction works uniformly.

**A03h.4–5a, from the [outside log](../../logs/20261228T220002Z.md), not claims of v5.** With subscripts denoting $x$ derivatives, define
$$
D=zq M_x+(q-8zq_x)M,\quad (M/A)_x=D/(z^2q^9),\qquad
J=2xzqD_{xx}+[(3-4x)q-30xzq_x]D_x.
$$
I tested these independently by rational interval subdivision rather than trusting the optimizer. Rows other than 760 are excluded from the maximum by testing $x=0$ (821: $83/1024$) at both ends against 8875 ppm. On 760, $w=.7381$ clears 8875 everywhere, but $w\le.737$ fails at $2113/20000$ and $w\ge.739$ fails at zero, by the respective slope signs. On the remaining closed bracket, $D>0$ on $[0,.01]$, $M-8875A>0$ on $[.01,.10]\cup[.11,1]$; on $I=[.10,.11]$, $D$ crosses upward exactly once, $D_x,J,M_R-M_L>0$. These are affine endpoint checks. The center decreases with $w$ and the off-center minimum increases strictly. Comparing $M(x)A(0)-M(0)A(x)$ at $.10562681$ for $w=.738137691947$ and everywhere on $I$ for $w=.738137691948$ brackets the unique crossing. Its height exceeds 8875 by the feasible trial above; the excluded region cannot win there. I get
$$17.981945531<r_{\rm best}<17.981945532,\qquad
8875.34147136<10^6\max\delta_*<8875.34147138.$$
The max is over these recipes, **not** all solutions. The draft's coarser bound survives.

At a nondegenerate zero of $n=\dot\varphi^2$, dots now proper time, smooth minimally coupled homogeneous unforced Klein–Gordon with smooth single-valued potential gives $\dddot\varphi=-3H\ddot\varphi$, hence $\dddot n/\ddot n=-9H$. There is no division by the speed [19]. At saturation $n=a^{-4}(g_N-\min g_N)$, so $\dddot g_N/\ddot g_N=3H$ is necessary. At an interior stationary point $g_{N,xxx}/g_{N,xx}=D_{xx}/D_x+4/z-18q_x/q$. Since $\dot x=2\sqrt x z$ on the forward branch, transforming the ratio gives **$J=0$**, contradicted by strict positivity at the optimum's off-center zero. Every *strictly* smaller nonnegative transfer there admits the monotone reconstruction, with unchanged leading tail and a new potential. Consequently for that matter class the best fraction is a **supremum with no maximizer**, even though it is attained for residual NEC.

Controls: for the left endpoints of 760 and 821 and the 760 half mix, the three `off+` tests isolate global minima inside $(.11,.12),(.08,.09),(.10,.12)$ respectively. Each excludes the complement by comparing with a trial value, then checks $D_x>0$, opposite end signs and $J>0$. For the other eight endpoints the center comparison divided by $x$ is strictly positive. The saturated kinetic square is then $t^2$ times an even positive analytic factor near zero; take the **odd** velocity, not the cusp $|t|$. The field and potential along it are even, invertible as a construction of $V(\varphi)$ via $t^2$ at the turn, with the equation at the turn by continuity. This rebuts a blanket obstruction. It is not an exhaustive classification of the interior of the five segments.

**A03h.5b, later external addendum.** The necessary condition also survives adding finitely many minimally coupled smooth positive-target fields [20], even if only the stress is homogeneous. Averaging the three pressures gives $n=\|\dot\Phi\|^2+\|d_{S^3}\Phi\|^2/(3a^2)$. A zero on an entire slice forces constant map and zero velocity there. Then the spatial tension and its first time derivative vanish there; equivalently the spatial gradient is $O((t-t_0)^2)$. Taking the target covariant derivative of the wave-map equation gives $D_t^2\dot\Phi=-3H D_t\dot\Phi$ there. Metric compatibility yields $\ddot n=2\|D_t\dot\Phi\|^2$ and $\dddot n=-9H\ddot n$. This is an analytic check, not an appeal to sampled jets. It doesn't address nonminimal or derivative couplings, degenerate target metric, forcing or exchange. Neither the obstruction nor the state test is Lean-certified.

## 5. Geometry and the dangerous converse

* **Closed chart and extension.** Positive $q$ and the exact moment $K^{-1}\sum_j q_j\binom{2j}j/4^j$ give $L/\pi<1$ on the five rows; §6.1 uses the two signed corrections computed below. In the open hemisphere the centered great circle stays strictly inside for all conformal times. The usual flat conformal map has positive denominator $\cos\eta+Z_0$. Every finite subarc has round distance $\Delta\eta<\pi$ even in the *whole* sphere. Integrating the strict speed inequality excludes absolutely continuous timelike competitors. With $d\ell=b_0^2d\eta=b_0d\xi$ both ends have infinite affine length. A different equator-crossing geodesic exits the chart in finite length. An interior spatial point arbitrarily close to the missing equator allows a diamond visiting arbitrarily close boundary points and returning in the available time. Thus noncompact diamonds and incompleteness are real but not pathologies of the chosen line. Filling to $\mathbb R\times S^3$ removes both. Compact slices and bounded conformal speed continue causal curves at finite time endpoints; the slices are Cauchy. Conserved spatial momentum norm $a^2|dZ/d\ell|$ bounds all geodesic velocities since $a$ has a positive lower bound. Finite-affine escape is impossible by compact continuation, including spacelike geodesics. [14] now supplies continuous inextendibility, **not** on the chart.
* **Static patch and extension.** In Poincaré coordinates $y=\sec\eta,\tau=\tan\eta$ becomes straight null in $(\tau,y\cos\eta,y\sin\eta)$, so the chosen line is achronal there with the same physical affine test. The omitted $y=0$ spoils diamond compactness, while $y\to\infty$ at the central warp slice escapes in finite affine length $\propto\int_1^\infty y^{-2}dy$. Distinct cuts. Restore the **universal cover** of the entire AdS fiber. The central line $T_g=\eta,\chi=0$ stays achronal: the optical space embeds isometrically in the unit sphere as $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$. No path has optical length below the round distance, equal here to elapsed global time. The missing optical boundary $\chi=\pi/2$ still defeats global hyperbolicity. For an arbitrary geodesic reparametrize the fiber by $d\sigma=d\ell/b^2$. Its squared speed $j_{\rm fib}$ is constant; the unit quadric equation $d^2Z/d\sigma^2=j_{\rm fib}Z$ has all-real solutions and lifts. The normal speed squared is the constant total norm minus $j_{\rm fib}/b^2$. The positive lower bound on $b$ precludes finite escape, so spacetime geodesics of all signs extend. A proper $C^2$ extension would yield a finite first exit along a local normal-neighborhood geodesic, impossible. No $C^0$ conclusion from [14]. Neither chart cut excises a bad normal slice; no assertion about arbitrary extensions with shortcuts follows.
* **Average.** In both geometries $G_{kk}=-2Y/b_0^2$ at this normalization, $\int|G_{kk}|d\ell\le2L\|Y\|_\infty$. Both $H/b_0$ and $(\partial_\xi W)/b_0$ vanish at the ends. Integration by parts and Dirichlet's inequality give $2\int(v^2-v_\eta^2)d\eta\le2(1-\pi^2/L^2)\int v^2d\eta<0$. This is the total integral, not that of the canonical matter. The unweighted null multiplier is not allowed to replace the weighted one inside this proof.
* **Half-floor.** In the full closed, all-cosmic-time setting $\alpha_c<0$, $C_\star>0$, $N\ge0$, $F\ge1/2$, the line enforces $L\le\pi$. A positive excess $C_\star X-1/2$ persists on the expanding orientation since $2|\alpha_c|Y$ dominates it and $\partial_t X=2HY$. This first forces linear and then Riccati growth of $H$, so $S_X\le1/(2C_\star)$. The Lipschitz end limits of $v$ vanish by infinite cosmic time. Integrating the derivative bound for $\arcsin(v/\sqrt{S_X})$ from the nearer end (or regularizing $S_X$ upward) gives $v\sec\eta\le\sqrt{S_X}$. The slack in $\Xi\le 2X+4v^2\sec^2\eta$ is $(v_\eta+v\tan\eta)^2$, so $C_\star\Xi\le3$ **nonstrictly**. Differentiating the displayed $\mathscr L$ in §5, using $Y=-v(v_{\eta\eta}+v)$, leaves $N+2(3-C_\star\Xi)(v_\eta+v\tan\eta)^2/3+4|\alpha_c|Y^2$. If $\mathscr L$ is negative somewhere, it is negative back to the left end, forcing $r_{\rm cl}$ bounded positively away from zero. Integrating $(Y/v^4)_\eta=r_{\rm cl}/v^6$ over the short interval in P8.3 and then to a fixed point forces $Y\lesssim-1/v$, contradicting its lower bound. Reflection excludes positive $\mathscr L$. Thus $Y=0$ and the positive Dirichlet solution is a cosine of width $\pi$; the strict examples necessarily miss the floor. This does not cover arbitrary cuts, the static geometry, $C_\star\le0$, or a shifted derivative hypothesis.

## 6. Primary-source audit

Numbers 1–18 follow the manuscript; 19–23 are additions. I checked the passages themselves. Negative comparisons mean the displayed hypotheses or equations do not supply this result; they are **not** priority searches with a negative theorem as output.

- [1](https://arxiv.org/pdf/0705.3193v2) Graham–Olum, pp. 2–3, Condition 1 and scope: full self-consistent source and below-Planck regime. Logical negations for the stipulated component predicate are not that physical conclusion.
- [2](https://arxiv.org/pdf/0910.5925v2) Urban–Olum, p. 8, §III (37)–(42): prescribed localized conformal perturbation and quantum average, not simultaneous solution for the geometry.
- [3](https://arxiv.org/pdf/2012.10554v2) Cesar e Silva–Shapiro, p. 6 following (14): finite local-action freedom affects the derivative trace, not the Euler sign.
- [4](https://arxiv.org/pdf/2308.11040v1) Gao–Anderson–Link, p. 9 (2.13a,b), (2.14e), pp. 14–15 (4.1)–(4.5): same first tensor, third opposite here (positive density $3X^2$ before its positive prefactor); vacuum and separately conserved radiation. Not general boundary/state independence.
- [5](https://arxiv.org/pdf/2605.18965v2) Burwig–Easson, pp. 4, 6–7 (2.3)–(2.6), Theorem 3(b), (4.3): positive $C^2$ full closed scale, bounded scalar polynomial invariants and the finite bulk terms for convergence; total $2(C-P)$ in their notation. Not strict sign or achronality; A03 has explicit end control.
- [6](https://arxiv.org/pdf/hep-th/0602260v2) Skenderis–Townsend, p. 2 (2)–(4): known normal, slice-curvature and potential exchange. The two local coefficients are an additional operation.
- [7](https://arxiv.org/pdf/0712.2786v3) Grisa–Pujolàs, pp. 5, 8–11 (2.2), §3.1 n. 6 and (3.1)–(3.9): Majorana counts; trace and choice of state matter. Subcritical AdS slicing excluded from that horizon reasoning.
- [8](https://arxiv.org/pdf/gr-qc/0003025v2) Barceló–Visser, pp. 5–6 §2.3 (2.8)–(2.11): different nonminimal coefficient, end and potential pole terms. No license for dropping the product correction here.
- [9](https://arxiv.org/pdf/1211.4628v1) Nakayama, pp. 2, 4–5 (2), (13), (16)–(18): flat slices, derivative coefficient removed for that flow. Not this complete-line integral.
- [10](https://arxiv.org/pdf/0809.0005v2) Pujolàs, pp. 7, 13, 15, 17 (2), (16), (18), (23)–(27), n. 6: Karch–Randall versus reflecting widths $\Delta+\pi$ versus $2\Delta$, boundary-dependent Casimir piece and no finite curvature-squared correction in that calculation. Not the mirror source.
- [11](https://arxiv.org/pdf/hep-th/0010232v4) Hawking–Hertog–Reall, pp. 7–8, 11 (2.3)–(2.10), (2.15)–(2.16), (2.27)–(2.28): Dirac counting, zeta/point versus dimensional derivative term, Euclidean constant $C=\alpha_{\rm HHR}/2$ there, not an additional state debit here. Their closed de Sitter has $Y=0$.
- [12](https://arxiv.org/pdf/gr-qc/9211002v1) Parker–Simon **preprint**, pp. 7, 13–16 (2.3)–(2.4), (3.5)–(3.14). First-order radiation plus cosmological constant; (3.8) uses division by $\dot a$, not automatically justified at a turn. See P8.2. With the single printed Ricci–Riemann term the second tensor's trace retains $R_{ab}R^{ab}-2\Box R$ instead of $-2\Box R$. Substituting (3.13) in (3.12) appears to reverse a sign relative to (3.14); do not use that coefficient without the journal.
- [13](https://arxiv.org/pdf/0807.2443v2) Santos et al., pp. 2–3 (1)–(7): $R-\alpha R^2/6$ has the corresponding derivative factor with no third tensor. Their FRW scalar $-6H^2(1-q_{\rm dec})$ uses the opposite curvature sign, with additional focusing requirements.
- [14](https://arxiv.org/pdf/1704.00353) Galloway–Ling–Sbierski, p. 1 Theorem 1: time-oriented $C^2$ globally hyperbolic and timelike geodesically complete, not merely possessing one complete null geodesic.
- [15](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) Simon 1990, p. 3730 §§V–VI: distinguish quantum origin from a demand of small corrections. Not an endorsement of this branch. Visually checked scan SHA-256 `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`.
- [16](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7) Simon 1991, pp. 3314–15 (26)–(29), §V: linearized flat vacuum, first order, $\hbar G_{\rm lin}=O(\hbar^2)$ and a constrained transverse-traceless positivity conclusion. Not a nonlinear sourced cosmology or a stability test here. Visually checked scan SHA-256 `61b0ad05165a4677f1a3f4cc8beb25a92b00fd9759e0ec9676664778c4be92aa`.
- [17](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) Simon **1992**, pp. 1954–55 (3)–(10), 1957–58 (32)–(38). Direct check below. Visually checked scan SHA-256 `c57d14a515a038219b0a60611795dfa8e028d5ce5420760ef5034be2e453ea4e`.
- [18](http://jetpletters.ru/ps/1520/article_23236.pdf) Starobinskiĭ 1981, pp. 438–39 (1)–(4): signature $+---$, photon $62,-18$, nonlocal response for perturbations. Neither the missing 1980 paper nor a stability result for these profiles. Visually checked scan SHA-256 `6e45a56890857e1f31ae09c0db0da82dd266232f21ba68e14d8fd823ae2a1163`.
- [19](https://arxiv.org/pdf/astro-ph/0401031) Cárdenas–del Campo, p. 2 §II (1)–(7): scalar equation and conservation, then Einstein-scalar reconstruction. Use only the former logic; no use of the latter Einstein-only fit or the §IV (15) interaction.
- [20](https://arxiv.org/html/2509.17179v2#S2) Anguelova, §2 (1)–(5): the minimally coupled sigma-model action. (2) is flat and homogeneous; I varied its matter action on the sphere instead of importing (4) or using the speed denominator in (6).
- [21](https://arxiv.org/pdf/2612.37425v1) Kontou–Meda v1, pp. 13–16 (59)–(64), (67), (69a), (79), p. 19 Proposition 3.1 (92)–(95), pp. 22–23 (118)–(123). Homogeneous isotropic sufficiently regular massless conformal scalar on a $C^4$ closed slab. Their modes are normalized by $\chi\bar\chi'-\chi'\bar\chi=i$; $k=1$ has degeneracy 1. Not a matching result on a stellar exterior. PDF SHA-256 `9171a6f75159ffad363966d76dffb7d1c67135fc2ed3c9656264ae92d690a0aa`.
- [22](https://arxiv.org/pdf/math-ph/0002021) Sahlmann–Verch, (2.4), Theorem 5.1 (5.1) and closing scalar remark: strict passivity, smooth field-equation defects and commutator smooth at causal separation on a stationary globally hyperbolic spacetime. Used on the ultrastatic ground state, not the excitation or expanding slab.
- [23](https://arxiv.org/pdf/0806.0803v2) Pinamonti, §2.1 Lemmas 2.3–2.4 and (3): causal propagator and microlocal condition under time- and orientation-preserving conformal embedding with globally hyperbolic image. Not a homogeneous transformation rule for the renormalized stress.

**Independent Simon test.** I read the printed author scans, not just abstracts or the earlier reports. At unit closed curvature put $Z_a=\ddot a/a$. Then
$$2H\dot W-YW=2H\dddot a/a-Z_a^2+2H^2 Z_a-3H^4-2H^2U+U^2.$$
This is [17]'s first bracket in (9); the other is $X^2$. Thus matching that **one** equation with $\rho=\Lambda$ gives $\alpha_c=6(\alpha_{\rm S}+\beta_{\rm S})$, $\beta_c=-\gamma_{\rm S}$. The nonperturbative (10) with negative $\gamma_{\rm S}$ has $X=1/\beta_c$, $Y=0$ at zero $\Lambda$. Retaining instead the perturbatively expandable matterless solution gives (37) $\widetilde\Lambda=\Lambda(1-\gamma_{\rm S}\Lambda/3)$ and the closed cosh case (38). Neither is this reconstructed matter. On the unit static cylinder the printed (3)–(5) give $tt=(-18,-6,+3)$ since $R=6$, Ricci square 12 and $R_{tt}=0$. Consequently (6)–(7) give $-2\beta_{\rm S}$ after division by three versus $-6\beta_{\rm S}$ from (9). The same extra trace as in [12] appears in (4). I would **not** assert tensor equivalence, diagnose the origin of the discrepancy or silently repair the print.

**Unchecked primary gaps.** Direct article/PDF and alternative access attempts did not provide usable originals for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [Parker–Simon journal](https://doi.org/10.1103/PhysRevD.47.1339) or [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X). I also could not independently read the [Anderson erratum](https://doi.org/10.1103/PhysRevD.28.2695.2); a report of a lower-limit correction in his convention cannot resolve the main equations. Obtain authorized readable copies and compare units, branch, state, signs and global assumptions. No reliance on those texts for priority or on abstract snippets as evidence.

## 7. Statement and version audit

I compared all **54** files across the three projects from the [pinned public tree](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) to the original evidence checkout. Byte matches include exact challenges, Lean sources, `lakefile.toml`, `lean-toolchain`, manifests, comparator configurations, hashes and receipts. The 48 listed file hashes agree with the receipt maps. Read-only status for each named existing project returned intact challenge and accepted records (plain/paranoid, exit 0); I compared identifiers, timestamps, hashes and reported kernels, and the terminal Main lines. I launched **no** build or proof job.

| Project | Challenge.lean SHA-256 | Main.lean SHA-256 | IDs |
|---|---|---|---|
| `anec-effective-coupling-wide` | `27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b` | `8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b` | 120/121 |
| `anec-effective-coupling-static-wide` | `94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71` | `b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816` | 123/128 |
| `anec-effective-coupling-wide2` | `0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11` | `4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86` | 155/161 |

Toolchain `leanprover/lean4:v4.35.0`. Common resolved `rev` values: `mathlib@56a005855ea17e0b0958f73ec801ae140b0a1679`, `plausible@dfa4f38190d07c37e315953e08b90fe2d95b3c24`, `LeanSearchClient@d6b4c7be5be75ec4917c873ac50c756dc1436372`, `importGraph@a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93`, `proofwidgets@df72b022e558978a1c50264cfc4d7fec86fa8e04`, `aesop@4a174c490d8707121c4a9290800489f105d85e07`, `Qq@dce0ad79c486cb1fb504af04f953c3466b0c6db8`, `batteries@66e469188fe07963e5cf666c7d4433f45b8131c5`, `Cli@c24fe6078c630e89b489bffe59b3e20ac30d12c8`. Mathlib matches export HEAD; distinguish the input tag from that pin and the [historical manifest caveat](../proofs.md). `comparator.json` compares `Challenge` to `Main`, one `MasterConjecture` target per project, nanoda enabled, allowed `Classical.choice`, `Quot.sound`, `propext`; plain reports nanoda and lean-default, paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron. Matching export metadata is not authentication of the historical binary or package cache.

**What the statements say.** I compared Challenge lines 19–64, 103–134, 158–191, 199–237, 245–262 to the proof definitions (bridge base in `W2Base1`). These are global real-coordinate component predicates: smooth Lorentz metric with timelike time covector, one conformal pullback, symmetric smooth conserved source, causal/null tests, nowhere-zero all-real affine tangent and absolutely continuous timelike competitors, integrability of the **total** contraction. `SchDeg` is the pointwise metric-plus-outer-product condition, not just a repeated eigenvalue. None of this quantifies a QFT state. Roots by Challenge / Main:

* [Closed 274–278](../proofs/anec-effective-coupling-wide/Challenge.lean#L274-L278) / [8612–30](../proofs/anec-effective-coupling-wide/src/Main.lean#L8612-L8630): `effective_coupling_wide`, the three negations for residual WEC with $A_F$ plus $f>0$, residual WEC with $A_F$, and residual NEC with $A_F$ ($10\le r\le 28$).
* [Static 273–276](../proofs/anec-effective-coupling-static-wide/Challenge.lean#L273-L276) / [8636–50](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L8636-L8650): `effective_coupling_static_wide`, the two residual NEC negations for $A_F$ with and without $f>0$, **not** static WEC. Direct patch coordinates at Main 3066 and 3882.
* [Bridge 274–281](../proofs/anec-effective-coupling-wide2/Challenge.lean#L274-L281) / [573–601](../proofs/anec-effective-coupling-wide2/src/Main.lean#L573-L601): `effective_coupling_wide2`, both sets for $7\le r\le10$. Check polynomial arguments at closed Main 6167, 6850, 7507 and `W2PaDefs`/`W2PbDefs` line 15: squared hyperbolic tangent, not unsquared. Closed Main 4475, 5647 and bridge `W2Base3` 291, 1463 have nested hyperbolic coordinates. Successive circle pairs $(\tanh\xi_i,\operatorname{sech}\xi_i)$ give the prefix weights. Projecting gives $y_i=\sinh\xi_i\prod_{j>i}\cosh\xi_j$, inverse from the last variable; $(\operatorname{arsinh}(\tan\eta),0,0)$ selects the same line up to reflection. The extensions, quantitative margins, changing family, rigidity, state and scalar results above are not additional receipt targets.

**Order matters (UTC, December 2026).** On the 11th, closed lock 23:51:59, proved attempt 150 at 23:58:02, static lock 23:59:00. On the 12th: closed plain 120 at 00:02:25, bridge lock 00:06:20, closed paranoid 121 at 00:13:21, static failure 152 at 00:22:26 then proved 153 at 00:26:35 and 123/128 at 00:30:07/01:21:43. Failed bridge attempt 177 at 04:00:48, reported 8,122-line monolith `0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155`, is **not** the accepted 603-line Main plus 27 W2 files. The split chain fingerprint, SHA-256 of LF-joined lowercase source SHA-256 strings in import order then Main, no terminal LF, is `eec34cddbc6618900140e38fe7264b740e357d532b335c65fe9d2a44ec6284c2`. See [Feff4](../anec/round2/feff4.md#L60-L63) for the build then separate declaration-audit timeout at 300 seconds, [Audit G](../anec/round2/audit-G.md#L155-L156) for the scratch axiom check, [Audit I](../anec/round2/audit-I.md#L5) for the later comparison. Receipt 155 at 07:11:09, 161 at 09:29:39. No reason to invent an intervening successful submission. Historical scratch runs, original pre-export logs/environment and unpublished stages are **internal-only, not independently replayable here**. The pinned export is publicly available input, **not** a clean independent replay.

**Ordered paper evidence; no old votes transferred.** I used the [six-draft review](../../logs/002-six-draft-review.md) `4003a69e`, [request ledger](../../logs/003-review-requests.md) `f7b883ed`, [07 ledger](../../logs/20261228T070002Z.md#positive-coupling) `e658bee1`, and [22 ledger](../../logs/20261228T220002Z.md) first 119 lines `f85c68df`, including the later multi-field addendum at snapshot `1e41e169`. Short strings here are SHA-256 prefixes. Earlier manuscripts are identified by evidence revision, not by changing branch names:

1. Reported first draft `8d116a903f9ad8b7cf3bd6a9e30ac1364c007c1dc7a7cd40d4751f53ff4ec1f6`, [review 1](positive-coupling.review.md) `f84e690d`: original not recovered independently.
2. `385fd92010ddd66d57bc4aa53cbb541a0b3c7613d9850e164928cf40cadb1d44`, public [09bb91e](https://github.com/benbromhead/alcubierre_metric/blob/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/positive-coupling.md) and [8c403a4](https://github.com/benbromhead/alcubierre_metric/blob/8c403a4e258fbed3b7d139e198120925b7c16d23/research/papers/positive-coupling.md), [2](positive-coupling.review2.md) `dc0461a8`, [3](positive-coupling.review3.md) `26cae60d`, [4](positive-coupling.review4.md) `dc2acfd5`. Retain favorable and adverse assessments. The proof backfill already has both pairs on the first two but only 155 on the bridge; retrospective export is not the time of discovery.
3. `1a361122c5e2d158ec4536d9d21f392e9b4abd47515307d0234e7ac27c0c9d52` at [fdf8f32](https://github.com/benbromhead/alcubierre_metric/blob/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/positive-coupling.md) and the pinned release tree above; not the present digest.
4. Original-tree v4 `b53ff7464368e935250db397e913eb54bf5f095a2ed2fc856b640bc18b5f4478`, [5](positive-coupling.review5.md) `021cdc38de1c3aa3fd6489f7d9e1cf4f415a9c92c32b6ce22882d1399a3e74d3`, [6](positive-coupling.review6.md) `bfa33865fb5e5efdc41e373515380a6db048c33a71644cabec38a38d9891b4bc`: both holds.
5. Current v5 digest at head of this report, compared to R23 **v4** `26bc6e2ce28d5569354e2e187965275e271f26870146ac518a39fadf6cb9ca18`, [reviews 5](frw-anec-classification.review5.md) `593c9ad2` and [6](frw-anec-classification.review6.md) `39109e95`, not R23 v3 `3ad5d4b8`. Its A03 table snapshot is the older `b53ff746` evidence. R23 §4.3 (28)–(29), §5.1, §6.1, Tables 2, 5, 6 and appendix are comparisons, not an independent proof of this revision.


## 8. Request-by-request disposition

“Met” below concerns the paper-level objection on this digest and the stated law only. External gates remain independent.

| Requests, including older aliases | Disposition |
|---|---|
| R12a, R2, S03c/.4, S10.6 | Met for dictionary and scales, §§2–3 above. Trace content does not establish control. |
| R12b, S03d/.5 | Met: known duality separated from coefficient reversal in the mirror appendix. |
| R12c, R12M1 / R12-M1 / A03-M1, S03.6 | Met: rank and degeneracies now explicit, including abstract scope. R12M1.1 / R12-M1.1 met: corrected mixed eigenvalue, regularity and product sign. |
| R12d | Optional comparison met [10], not an AdS boundary-state prescription. |
| R12e; R12e.1 | Public binding met, independent replay open. Split history sufficiently distinguished from failed attempt and timeout; no public original audit trail for every edit. |
| R12P1 / R12-P1 / A03-P1, R5 | Met for unshifted scalar, signs and conservation. At the ceiling see P8.1. |
| R12P2 / R12-P2 / A03-P2 | Met as a conditional vacuum comparison and sensitivity test. No blanket QFT realization. External §3 strengthens the closed case only. |
| A03v5-C1, R12-P6.2, R7, S10a/.2 | Met locally: correct synthesis and scope. R23v3E2, E2a–d and E3 no longer justify stale margin or split objections here. Catalog and synthesis qualifications P8.4 remain separate. |
| A03v5-C2, R12-P6.1 | Met; [15]–[17] recovered, (9)-only caveat confirmed. Journal comparison and P8.2 still open. |
| A03v5-C3 | Met by the explicit chart inverse, §7 above. |
| A03v5-C4 (notation), R12-P6.3, S10e/.8 | Substantially met: template, notation key, numbered sources, cleared-polynomial symbols, integration constant, tangent and variation labels separated. Minor P8.3. |
| A03v5-C4 (search), R12-P6.4, S03e/.7 | Met as provenance with uncertainty. [Feff3 §2](../anec/round2/feff3.md#L21-L32) `565a8dbe` describes sampled $N$; the [recovery record](../../logs/20261228T070002Z.md#L98) describes sampled $N/z$. The variant, seed/grid, simultaneous endpoint SLSQP, continuation, rounding and rejection are heuristics, not a unique derivation. No independent restart history or optimality claim. |
| S03e.1 | Met: all 420 + 198 + 258 checks reproduced. Across Table 1 the raw minima of $P_F,P_N$ are respectively in $(4978.757,4978.758)$ and $(689885673,689885674)$, $P_\rho=456127914228267/10000$ at the compactified end. Not normalized physical minima. |
| S03a/.1; S03.2 | Met: margins and failure of half-floor on every finite recipe; genuine converse under §5 hypotheses only. |
| S03b/.3 | Met: $\rho/c^2\ge3(1-B)\ge1.9446$, $2\rho-N\ge3c^2$, $\rho\ge N\ge c^2z/200$ (bridge divisor 500). No strictly positive uniform null floor over all time. |
| A03h.1, .2, .2a, .3 | Split, two distinct radiation tests, midpoint and varying limit checked in §§2–4. A03h.4, .5, .5a and the later .5b are outside the digest, supported analytically as scoped above. |
| A03i.3–4, R3 analogue, S10b/.1 | Met as amplitude and derivative exclusions, not evidence for a slowly varying branch. A03i.5 met here; R23v4P3's stronger floor now supported, not silently added to R23. |
| R4, R6 analogues | Met: domain cuts, achronality, completeness, extensions, inextendibility and convergence separately evaluated. |
| R9, S10c/.3, S10.10 | Met as technical local-law cosmology, not warp physics or a paper about verification methods. |
| S10d/.7 | Met in substance: normal rates, source and null multiplier, two-sided line versus whole spacetime. |
| S11a, S11a.1, S10.9 | Partial: early originals and correction unavailable here; [18] no substitute. No priority clearance. |
| S11b, S11b.1 | [11] and [12] preprint compared. Printed inconsistency quarantined, journal unchecked. S11b.2 and .3 met on readable scans including 1992. |
| S12a, S10.5 | This is the physical-relevance role only. Require a separate correctness report on this digest. No role or sign-off inferred from historical reviews. |
| S12b, S10.4, R1 | Reproducible tensor-to-inequality check below; public files identified. Clean independent pinned Lean replay outstanding. No disposition of unrelated projects' CAS or manifest issues. |
| S12c, R8 | **Hold**: human QFT-on-curved-spacetime review required before release. Reopen changed claims and bindings on the new digest. |

## 9. Standalone verification attachment

Command: `python3 -` with the entire next block on standard input (assertions on). I ran this source in fresh Python 3.12.3 globals with standard-library imports only; no repository code, optimizer, network, proof jobs or files needed. SHA-256 of the code including final LF: `f6c6b23aa13d9a7c4dd9a4fdf6c630b6fc39df7b5970b3cece13e50af086d183`. This is an independent rational calculation, **not a Lean certificate**.

* The normal and slice entries are tensor coefficient pairs for the constant and two closed-coupling basis elements. For each sign the residual identities have separate degrees at most $(2,2,2,1,1)$ in $(H,X,Y,\partial_\xi W,\partial_\xi^2W)$. The grid therefore checks polynomial identities by interpolation, not a random sample. Integer `//` divisions there are exact since the scalar is a multiple of six. This starts from the warped-product Ricci and Hessian derived in §2, not a general component engine.
* End units $c=1$. `X,Y,W,F` are numerators over $q^2$, `rho` over $q^4$ and `N` means $P_N$, so the physical sum is $zP_N/q^4$. I computed $Y$ via $\partial_\xi X=2HY$, the sum via conservation and checked the Hessian version separately. Exact polynomial division extends through isolated zeros of the canceled factor. For input numerator $P$ over $q^2$, `jet` returns the two numerators with derivative prefactors $\sqrt{x}z/q^3$ (positive half) and $z/q^4$.
* `pos` uses exact Bernstein conversion and dyadic de Casteljau with a common positive rescaling; weak checks allow endpoint zeros. Finite-row tests extend by affine interpolation or by monotonicity in $B$ for fixed geometry. Absolute transfer bounds use common trial points within rows; relative ones use $w$. In §6.1 polynomial degrees in $u$ are at most 18 ($q$ degree 2, cleared $X,Y$ at most 8, their quadratic products times $B$ at most 18). The integer nodes are only interpolation devices, not physical inputs. The final positivity test works on every Bernstein coefficient in $u$ as a polynomial of $x$; positive means strictly so after the specified factors are removed. Printed Planck numbers and decimal displays of crossing bounds are rounded, not used for decisions.

```python
from fractions import Fraction as R
from math import comb, pi, sqrt, lcm
from itertools import zip_longest, product
class P(tuple):
    def __new__(cls,v):
        a=[R(v)] if isinstance(v,(int,R)) else list(map(R,v))
        while a and not a[-1]: a.pop()
        return tuple.__new__(cls,a)
    def __add__(s,t):return P(a+b for a,b in zip_longest(s,P(t),fillvalue=0))
    __radd__=__add__
    def __neg__(s):return P(-v for v in s)
    def __sub__(s,t):return s+(-t)
    def __rsub__(s,t):return -s+t
    def __mul__(s,t):
        t=P(t); a=[0]*(len(s)+len(t))
        for i,v in enumerate(s):
            for j,w in enumerate(t): a[i+j]+=v*w
        return P(a)
    __rmul__=__mul__
    def __pow__(s,n):return P(1) if n==0 else s*(s**(n-1))
    def __truediv__(s,t):
        t=P(t); a=list(s); out=[0]*(len(a)-len(t)+1)
        for i in reversed(range(len(out))):
            out[i]=a[i+len(t)-1]/t[-1]
            for j,w in enumerate(t): a[i+j]-=out[i]*w
        assert not any(a)
        return P(out)
    def d(s):return P(i*s[i] for i in range(1,len(s)))
    def __call__(s,h):
        y=R(0)
        for v in reversed(s): y=y*h+v
        return y
x=P([0,1]); z=1-x
# Scaled Bernstein coefficients after interval restriction.
def bern(p,l=0,h=1,d=None):
    if (l,h)!=(0,1):p=P(p(l+(h-l)*x))
    if d is None:d=len(p)-1
    assert d>=len(p)-1
    return [sum(p[j]*R(comb(i,j),comb(d,j)) for j in range(min(len(p),i+1))) for i in range(d+1)]
def pos(p,l=0,h=1,depth=18,weak=False):
    a=bern(p,l,h); m=lcm(*(r.denominator for r in a))
    def walk(b,k):
        if min(b)>0 or weak and min(b)>=0:return
        assert k>0 and min(b[0],b[-1])>=0,(l,h,k)
        L=[]; U=[]
        while b:
            L.append(b[0]<<(len(b)-1)); U.append(b[-1]<<(len(b)-1))
            b=[i+j for i,j in zip(b,b[1:])]
        walk(L,k-1); walk(U[::-1],k-1)
    walk([int(m*r) for r in a],depth)
# c=1; normal rate H=sqrt(x) j/q. Use conservation and exact division, not a fitted N.
def jet(q,Y):
    m=2*(q*Y.d()-2*q.d()*Y)
    return m,(1-3*x)*q*m+2*x*z*(q*m.d()-3*q.d()*m)
def build(K,q,u,B):
    j=q-2*z*q.d(); X=x*j**2+z*q**4/K**2
    Y=z*(q*X.d()-2*q.d()*X)/j; W=2*X+Y
    m,h=jet(q,W); F=q**2+2*u*W-2*B*X
    rho=3*X*q**2-3*B*X**2-3*u*(Y*W-2*x*z*j*m)
    N=-2*(q*rho.d()-4*q.d()*rho)/(3*j)
    assert z*N == -2*(Y*F+u*z*(h-x*j*m))
    return X,Y,W,F,rho,N,z*(h-x*j*m)+2*Y*W
# Both signs, independent jets, unit coupling basis; test normal and slice separately.
# V=W_dot, D=W_ddot here. S=R, L=R_dot, J=R_ddot; S is a multiple of 6.
count=0
for e,H,X,Y,V,D in product([-1,1],range(-1,2),range(1,4),range(-1,2),[0,1],[0,1]):
    W=2*X+Y; S=-6*e*W; L=-6*e*V; J=-6*e*D
    a=-3*(X+Y); b=-e*(3*X+Y); rr=a*a+3*b*b
    rho=(3*X,3*Y*W-6*H*V,-3*X*X); N=(-2*Y,4*Y*W+2*(D-H*V),4*X*Y)
    for i,(g,r,hess,sq) in enumerate([(e,a,J,e*a*a),(1,b,e*H*L,b*b)]):
        h1=2*hess-2*g*e*(J+3*H*L)+g*S*S//2-2*S*r
        h3=sq-2*S*r//3+g*R(S*S-2*rr,4)
        pair=(r-S*g//2,-e*R(h1,6),-e*h3)
        assert pair==(rho if not i else tuple(e*(v-w) for v,w in zip(rho,N)))
    assert (3*((V-4*H*Y)*W+Y*V)-6*((X+Y-H*H)*V+H*D)+3*H*N[1])==0
    count+=1
print('tensor pairs',count)

rows=[(680,[-820,485,-446,289,-129],10,14,2631,1813),
      (760,[-558,223,-195,109,-57],14,20,2229,1517),
      (821,[-388,101,-88,38,-24],20,28,1759,1238),
      (616,[-1080,868,-980,1035,-1008,669,-235],7,R(17,2),3282,2609),
      (615,[-1069,817,-890,898,-850,550,-194],R(17,2),10,2674,2212)]
ppms=[(4799,5092),(8527,7070),(8111,5996),(3653,3627),(5570,6018)]
extra=[(R(117,1024),R('.11'),R('.12')),(R(83,1024),R('.08'),R('.09')),(R('.1093'),R('.10'),R('.12'))]
def turn(q,M):
    D=z*q*M.d()+(q-8*z*q.d())*M
    J=2*x*z*q*D.d().d()+((3-4*x)*q-30*x*z*q.d())*D.d()
    return D,J
def off(q,M,t):
    point,lo,hi=extra[t]; D,J=turn(q,M); A=z*q**8
    assert M(point)*A(0)<M(0)*A(point)
    test=M*A(point)-A*M(point)
    pos(test,0,lo); pos(test,hi,1); pos(D.d(),lo,hi)
    assert D(lo)<0<D(hi)
    s=1 if J(point)>0 else -1; pos(s*J,lo,hi)
    return 'off'+('+' if s>0 else '-')
counts=[0,0,0]
for i,(K,d,r0,r1,s0,s1) in enumerate(rows):
    q=P([1000]+d); pos(-q.d()); A=z*q**8
    ht=sum(t*R(comb(2*n,n),4**n) for n,t in enumerate(q))/K
    assert ht<1 and q(1)>100
    bounds=(('1.8','2.1','.006575','.04','1.29','1.40','3.86','4.28','1.069','1.2','.005') if i<3 else
            ('2','2.3','.01','.09','1.24','1.33','3.76','4.15','1.22','1.30','.002'))
    a,b,f0,f1,g0,g1,h0,h1,cr0,cr1,n0=map(R,bounds)
    ms=[]; ns=[]; bs=[]; hits=[]
    for l,(s,r) in enumerate([(s0,r0),(s1,r1)]):
        u=R(s,10**5); B=r*u; bs.append(B)
        X,Y,W,F,rho,N,bracket=build(K,q,u,B)
        assert bracket(0)>0>bracket(R(1,2))
        y0=Y(0)/q(0)**2; assert y0>0 and 3*(1-B)>=R('1.9446')
        for p in [rho-3*(1-B)*q**4,2*rho-z*N-3*q**4,rho-z*N,N-n0*q**4,
                  F-f0*q**2,cr1*q**2-2*B*X,y0*q**2+Y,y0*q**2-Y]:pos(p,weak=True)
        v=R(1,4); assert F(v)<f1*q(v)**2 and 2*B*X(v)>cr0*q(v)**2
        assert 3*B*(X(0)+Y(0))>a*q(0)**2
        m,h=jet(q,Y); s1sq=B*x*z**2*m**2; s2=B*z*h
        for p in (6*u*W,3*B*(X+Y),B*(3*X+Y)):
            for sign in [-1,1]:pos(b*q**2+sign*p)
        pos((g1*y0)**2*q**6-s1sq);pos(h1*y0*q**4+s2);pos(h1*y0*q**4-s2)
        w=R(13,50)**2;assert s1sq(w)>(g0*y0)**2*q(w)**6 and abs(s2(0))>h0*y0*q(0)**4
        if i<3:
            pos(F-R('4978.757'));pos(N-689885673);pos(rho-R(456127914228267,10000),weak=True)
            if i==0 and not l:assert N(R('.804641'))<689885674 and rho(1)==R(456127914228267,10000)
            if i==0 and l:assert F(R('.264156'))<R('4978.758')
        if i<3:
            k=2*i+l; eps=R([12328076,2489533,10101781,2920759,9037860,2651573][k],1000)
            # First numerator offset 3082019/250, fifth 451893/50.
            cutsN=([R(1,2),R(3,4)] if k==0 else [R(1,2)] if k in (1,2) else [])
            for m0,(poly,deg,cuts) in enumerate([(N,41,cutsN),(F-eps,21,[R(1,2)] if l else []),(rho,42,[])]):
                for aa,bb in zip([0]+cuts,cuts+[1]):
                    vals=bern(poly,aa,bb,deg); assert min(vals)>0; counts[m0]+=len(vals)
            assert R('.11')<abs(B*jet(q,W)[1](0)/(q(0)**2*W(0)))<R('.16')
            if i==2 and l:
                t=R('.276');assert F(t)<R('.006577')*q(t)**2
            if not i and not l:
                t=R('.229');assert 2*B*X(t)>R('1.1995')*q(t)**2
        assert 6*B*W(0)>(R('6.77') if i<3 else R('7.67'))*q(0)**2
        M=750000*K**4*N/B; ms.append(M); ns.append(N)
        absM=1000*B*M;pos(absM-804467*A)
        if i==2 and not l:pos(absM-2853624*A)
        if i==3 and l:assert absM(0)<804468*A(0)
        t=[0,R(2113,20000),R(203331,2500000),0,0][i];assert absM(t)<2853625*A(t)
        f=ppms[i][l]; pos(M-f*A)
        if i in (1,2) and not l:
            pt=extra[i-1][0]; hits.append(off(q,M,i-1))
        else:
            pt=0; pos((M*A(0)-M(0)*A)/x); hits.append('center')
        assert M(pt)<(f+1)*A(pt)
        if i!=1:
            v=0 if i!=2 else R(83,1024); assert M(v)<8875*A(v)
        dQ=3*X*q**2-rho; nQ=-2*Y*q**2-z*N
        pos(dQ);pos(2*dQ-nQ); assert (nQ/z)(1)>0
        assert R('.472')< -3*K**4*nQ(0)/(4*B*q(0)**8)<R('.642')
        pos(((nQ/z)*q(0)**8-nQ(0)*A)/x)
    print(K,ht,ppms[i],*hits)
    if i==1:
        q760,qA,qB=q,ms[0],ms[1]; mid=750000*K**4*sum(ns)/sum(bs)
        print('mid',off(q,mid,2));pos(mid-8769*A);assert mid(R('.1093'))<8770*A(R('.1093'))
    if i==0:
        theta=R(s0*7,s0*7+s1*5); u0=((1-theta)*s0+theta*s1)/10**5
        cl2=60*pi*float(u0);print('one copy',u0,round(cl2,6),round(.68/sqrt(cl2),6),round(6*(2.64+(1/.68)**2)*cl2,6))
print('Table 2',*counts,'model-side ratio bounds .472 .642')

q=q760; A=z*q**8; delta=qB-qA
M=lambda w:qA+w*delta
v=R(2113,20000); lo=R('.10'); hi=R('.11')
assert delta(0)<0<delta(v); pos(delta,lo,hi)
assert M(R('.737'))(v)<8875*A(v) and M(R('.739'))(0)<8875*A(0)
pos(M(R('.7381'))-8875*A)
for w in (R('.737'),R('.739')):
    D,J=turn(q,M(w)); pos(D,0,R('.01'));pos(D.d(),lo,hi);pos(J,lo,hi)
    assert D(lo)<0<D(hi)
    g=M(w)-8875*A;pos(g,R('.01'),lo);pos(g,hi,1)
wL=R('.738137691947');wH=wL+R(1,10**12);pt=R('.10562681')
def comp(w):return M(w)*A(0)-M(w)(0)*A
assert comp(wL)(pt)<0;pos(comp(wH),lo,hi)
for w in (wL,wH):
    r=1/((1-w)/14+w/20); ceiling=M(w)(0)/A(0)
    assert R('17.981945531')<r<R('17.981945532')
    assert R('8875.34147136')<ceiling<R('8875.34147138')
    print('crossing bounds',w,format(float(r),'.12f'),format(float(ceiling),'.10f'))

# Exact interpolation in u (integers only as algebra points). Degree bound 18.
qa=P([-7400,16180,-2174,-1880,389])/2000; qb=P([-415,668,5020,-2246,-4027])/100
mean=lambda P0:sum(a*R(comb(2*j,j),4**j) for j,a in enumerate(P0))
assert mean(qa)==R(-77617,256000) and mean(qb)==R(-193,12800)
records=[]
for u in range(19):
    q=1+u*qa+u*u*qb; B=(1+R(11,5)*u-R(57,4)*u*u)/2
    X,Y,W,F,rho,N,br=build(1,q,u,B)
    m,h=jet(q,Y); g=(F-(1+4*u-2*B)*q**2)/z
    w=R(4,25); y1=R(2,5)*(1-w)*m(w); y2=h(0)
    records.append([q,g,F,rho,rho-z*N,N,11*u*q**2+Y,11*u*q**2-Y,
                    P(y1-26*u*q(w)**3),P(y2-108*u*q(0)**4),P(br(0)),P(-br(R(1,2))),P((Y/z)(1))])
def coeffs(v):
    out=[P(0) for _ in v]; base=P(1);v=list(v)
    for i in range(len(v)):
        for j,c in enumerate(base): out[j]+=c*v[0]
        base=base*(x-i)/(i+1);v=[w-y for y,w in zip(v,v[1:])]
    while not out[-1]:out.pop()
    return out
uMax=R(37,2000)
for k,(v,drop) in enumerate(zip(zip(*records),[0,1,1,0,0,2,1,1,1,1,1,1,1])):
    ucoeff=coeffs(v);assert not any(ucoeff[:drop]);ucoeff=ucoeff[drop:];d=len(ucoeff)-1
    converted=[sum(ucoeff[j]*R(comb(i,j),comb(d,j))*uMax**j for j in range(i+1)) for i in range(d+1)]
    for pp in converted:pos(pp,depth=4 if k==5 else 0)
    if k==1:
        b=min((a,i,j) for i,pp in enumerate(converted) for j,a in enumerate(bern(pp,d=16)))
        print('floor',d,max(map(len,ucoeff))-1,*b)
    if k==5:
        jr=3*ucoeff[0]/4;pos(10**9*jr-164904282*z);point=R(1618989,12500000)
        assert 10**9*jr(point)<164904283*z(point);print('radiation limit',jr(1),'164904282..164904283')
```

Observed output:

```text
tensor pairs 216
680 174023/174080 (4799, 5092) center center
one copy 2044287/98150000 3.926022 0.343188 113.131369
760 194423/194560 (8527, 7070) off+ center
mid off+
821 52535/52544 (8111, 5996) off+ center
616 1261335/1261568 (3653, 3627) center center
615 628277/629760 (5570, 6018) center center
Table 2 420 198 258 model-side ratio bounds .472 .642
crossing bounds 738137691947/1000000000000 17.981945531373 8875.3414713765
crossing bounds 184534422987/250000000000 17.981945531380 8875.3414713696
floor 9 16 4960602824518294153646926749/3276800000000000000000000000 9 16
radiation limit 654003/10000 164904282..164904283
```
