<!-- review: physics a401752f5d10dfa0b28bfa941556a519bd8c61428ca7c030a6cca7db41b91095 -->
# Flat Friedmann rigidity v10 — independent physical-relevance report

**FlatPhysicsX · GPT-6.3 Astra · agent assessment, not peer review. Verdict: retain the restricted theorem and conditional scalar application; hold submission.**

**Abstract.** [D](flat-frw-rigidity.md), SHA-256 `a401752f5d10dfa0b28bfa941556a519bd8c61428ca7c030a6cca7db41b91095`: whole smooth positive flat chart, Euclidean slices, one two-ended affine null geodesic **there**, global residual NEC, unreduced (1), no added radiation. At $c_*\le9/11$ the coupling is at least $2/11$; even without the two $.1$ variation cuts only Minkowski survives. D's analytical nonstatic infimum lies strictly between $2356461/1185487$ and $2.47975$. Strict III has $\inf F=-.76230742$ and shorter-length $D_2>1.14$; the unshifted scalar orbit has $c_*=12,\inf F=-5$, both ratios above $.1$. Nonzero prescribed input from rest forces $c_*>3$ and negative residual density on activation. The new slow scalar passes the two variation tests, but at $L_N=100$ costs $1.2\times10^{13}$, reaches $\inf F=1-6\times10^{12}$ and has an interior potential-curvature probe below $-44999/\alpha$. This is **not** a controlled perturbative violation, or an instability at fixed matter law.

**Separate verdict.** [J, A08a.18e–g](../../logs/20270101T170003Z.md#L1-L55), only lines 1–55 through the last LF, SHA-256 `68df8934f8077362b6650711ff732357d6d0f538d1b7fc03a64fd3316290b2b2`: I support the sharp supremum $c_0\simeq1.98775906$ for **uniform local algebraic** positivity. I find a dynamical exclusion of the troublesome join that gives **$c_{\rm flat}>47133/23711\simeq1.98781156$** by the same form on a smaller jet set (§4). This is my analytical candidate for independent checking, not a claim of D or J, a formal result, or a determination of the physical optimum.

**Bindings.** I hashed D and J above. The original evidence has [v9](https://github.com/benbromhead/alcubierre_metric/blob/d0459c5da6a5ce618d99aa06524edab1b7606063/research/papers/flat-frw-rigidity.md) `ee15213f6569ebd22bd94722ece6c334e167de8147f81ce643208656ec7ede18`, [16](flat-frw-rigidity.review16.md) `e401c75c0259214fff59ccb87a48795840fb68c1bc5b9da28eddb73fab38c95c` and [17](flat-frw-rigidity.review17.md) `273ec37e9d6af13636278751fa127d6bd1f7dac0c93be9cd627817c58a6fd4c2`. I used the [six-draft questions](../../logs/002-six-draft-review.md) `4003a69e8c58`, [requests](../../logs/003-review-requests.md) `f7b883ed0645`, [v9 closeout](../../logs/20270101T020003Z.md) `59613fc36501` and [later comparison](../../logs/20270101T130003Z.md#frw-comparison-review) `22c44cff4b48` as issues to test. [FRW v10](https://github.com/benbromhead/alcubierre_metric/blob/8d01b5e1e2809037f814f32c28c4a936a0f4581f/research/papers/frw-classification.md) `cd46a5b3f3bac74bd42a29d4cf904eaa3c3749c0b1a60c25df002d3e795587ad`, its [19](https://github.com/benbromhead/alcubierre_metric/blob/8d01b5e1e2809037f814f32c28c4a936a0f4581f/research/papers/frw-classification.review19.md#L53-L66) `1ee3629e7887` and [20](https://github.com/benbromhead/alcubierre_metric/blob/8d01b5e1e2809037f814f32c28c4a936a0f4581f/research/papers/frw-classification.review20.md#L62-L74) `cf12b561ea4d` matched original bytes. FRW's own bracket uses the **older** $2356389/1185463$. References [1]–[24] use [D's numbered editions](flat-frw-rigidity.md#6-comparison-and-primary-sources); [25] is linked below.

| Symbol | Meaning here |
|---|---|
| $a,t,H,U,A,B,R$ | Dimensionless scale, cosmic time, rate, $\dot H+2H^2$, time and spatial mixed Ricci eigenvalues, trace |
| $G,T^Q,S_{\rm cl}$ | Absorbed Einstein total, assigned model, residual $G-T^Q$; a transfer changes the latter two |
| $\rho,p,N,f,F$ | Residual density, pressure, sum, $1-2\alpha U$, $f-2\beta H^2$ |
| $q,\ell,\mathcal I$ | Future conserved momentum magnitude, unit-momentum affine clock, corresponding total integral |
| $c_*,D_j^{(\gamma)},D_j$ | D (4) supremum; $\lvert\gamma\rvert^{j/2}\lVert\partial_t^j\dot H\rVert_\infty/\lVert\dot H\rVert_\infty$; largest active length ratio |
| $p_N,d_N,E_N,M_N,h_N,H_+$ | Outward rate derivative, $-\rho/3$, half-primitive, full drive mass, active limiting rate, cubic upper barrier |
| $x_N,h_0,y_N,u_N,L_N,P_N,n_0$ | $t/\sqrt\alpha,\sqrt\alpha H$, slow clock, squared fraction, width, reduced drive polynomial and $\alpha N$ |
| $K_A,y_A,b_\circ$ | On expanding A: $\sqrt{\beta/\alpha},\sqrt\beta H,dy_A/dx_N$ |
| $h,L,E,x,P_b,g_b,w_b,r_b,J_r,c_r$ | Bounce rate unit, reference $\alpha h^2,\beta h^2$, $(H/h)^2$, speed factor, $(1-x)P_b$, reference $N/(2\dot H),\rho/h^2$, $a^4(1-x)$, transfer in units $h^2$ |
| $M,K,s,r,\xi,\zeta,y,\Delta$ | D §4.2 budget parameter, capped coefficient ratio, exponent, cubic fraction, normalized height and speed, $(1-c/3)/f$, determinant |
| $Q,l,D_K,L_c,J_c$ | J's $q=2K-1$, $sM(1-r)$, left denominator, equality value of $l$, equality-curve join determinant |
| $\ell_P,\kappa,n_s,n_M,n_v$ | Planck length, full Lorentzian source-action coefficient, real scalar, Majorana and vector counts |

## 1. What follows without assigning a state

In the cosmic orthonormal frame, $[e_0,e_i]=-He_i$ for spatial $i$. The only nonzero connection classes are $\nabla_i e_j=H\delta_{ij}e_0$, $\nabla_i e_0=He_i$. Including the commutator in curvature gives $A=3(\dot H+H^2), B=\dot H+3H^2$, $R=A+3B=6U$. The scalar Hessian diagonal is $(\ddot R,-H\dot R,-H\dot R,-H\dot R)$. In density and unit-null slots D (1) then gives
$$
 H^{(1)}:(-6H\dot R+3R\dot H,2\ddot R-2H\dot R+4R\dot H),\quad H^{(3)}:(-3H^4,4H^2\dot H).
$$
Subtracting the **negative** multiples from $(3H^2,-2\dot H)$ gives
$$
 \rho/3=H^2-\beta H^4+\alpha(\dot H^2-6H^2\dot H-2H\ddot H),\qquad
 N=-2F\dot H-\ddot f+H\dot f .
$$
Thus $\dot\rho=-3HN$ identically, even at a turn. The metric coefficient in the rank-one Schouten decomposition is uniquely $H^2/2$ by rank, not the triple Ricci eigenvalue. Differentiate $f$, not $F$. Section 7 checks every tensor component independently.

**End tests.** Spatial translations and nullity give $a\,dt/ds_{\rm aff}=q$, $d\ell=a\,dt$. One complete generator gives two divergent common affine tails; full Euclidean slices give Cauchy time by bounded conformal speed on compact intervals, and achronality by strict timelike speed deficit on each chord. These are different facts. A scale floor bounds geodesic coordinate velocities by conserved momenta and norm; positions then cannot escape at finite parameter. All-geodesic completeness excludes a proper connected smooth extension via a short geodesic across a boundary in a normal neighborhood. This applies to the floor-bounded witnesses, not every possible chart cut. The exponential loses a past length $1/h$ from zero at unit momentum despite Cauchy slices; its full hyperboloid continuation preserves the tensors and tests but not a global flat slicing. Ambient geodesic acceleration is proportional to position with constant coefficient; finite arcs on the closed conformal strip are shorter than $\pi$.

The scalar and spatial upper inequalities separately give whole-axis Riccati barriers $12|\alpha|H^2,3|\beta|H^2\le c_*$: exceed a positive barrier backwards or a negative one forwards and the reciprocal rate reaches zero in finite time. Hence $F\ge1-c_*$, explaining overlap before imposing NEC and completeness. In D (9) I obtain reciprocal constants $1/20,11/36$ on the respective tests. For $\beta\ge0,F\ge0$, a zero of nonnegative $f$ propagates by integrating $(\dot f/a)^{\displaystyle\cdot}\le2|\dot H|f/a$ twice locally. Otherwise $m\le2/3$ in D (10); the original quadratic remains coercive even at equality (not necessarily with the same reciprocal constant). The exceptional complete nonconstant orbit has $f\equiv0,\beta=0,\alpha>0$. At positive $\alpha$ one can instead orient a rise to $\dot U/a\ge0$ and propagate $a^4\dot H>0$; negative $\beta$ prevents constant $U$ with $F=0$ throughout the rise.

I find no need for a bounded-rate or integrable-total premise in D §4.1. For zero $\alpha$ clip around zero; a nonzero sign loses one end. Monotonicity (13) needs **global** NEC and $\beta+9\alpha\le0$, not just signs on rises. With positive $\alpha$ persistent nonnegative rate gives summable doublings; in contraction a nonpositive density limsup suffices by monotonicity. With negative $\alpha$ finite primitive gives vanishing unit oscillation and a connected cluster set on a finite polynomial level. In the divergent alternative internal positive-component endpoint log terms vanish; small local cost would give zero square-mean velocity but nonzero distributional acceleration. The two terminal exponential estimates apply even under switching. On the WEC extension negative $\alpha$, positive $\beta$ disallow $\beta H^2>1$ by the quadratic growth barrier. Conversely near reciprocal exponent three choose $\alpha(3-d_b)>0$ before increasing the limiting rate. With A and the powers this supports **universal** staticity exactly for $\alpha=0$ or $\beta+9\alpha\le0$ under NEC, $\alpha\le0$ or the same wedge under WEC or DEC, allowing zero residual. Not a classification of every source or solution.

## 2. Prescribed input, weak pulses and the slow scalar

**R14v9M1 (J.1), R14v9P2, R19v10M1/P1: addressed here.** D 772–833 restricts to each half-axis *before* taking onset. For example $e^{t-1/t^2}$ on $t<0$, zero otherwise, touches zero in whole-line support but leaves the future static. Past reflection takes $-H(-t),N(-t)$. The regular equation is
$$
 \ddot p_N+3H\dot p_N=(1/\alpha-2\beta H^2/\alpha-6p_N)p_N+N/(2\alpha).
$$
The zero triple and $a(0)=1$ determine a unique local evolution for a **smooth prescribed sum**, not for NEC alone. At finite onset freeze coefficients on the solution: the displacement kernel with unit initial velocity is positive just above the diagonal, so $p_N$ initially positive follows even with accumulating support. This makes $H>0$ and $d_N'=HN$ positive in integrated effect. Subsequent zero rate would require $d_N=-\alpha p_N^2\le0$. No later monotonicity of $H$ is needed. Zero input stays Minkowski with three zero integrals, all codes 1111. At $N=0$ the density is conserved but two zero jets alone leave $\ddot H$ free; A approaches the triple only in the infinite past.

**.42m.** Eliminating $\ddot H$ from $E_N=\alpha(\ddot H+3Hp_N)-H+2\beta H^3/3$ gives
$$
 2HE_N=\alpha p_N^2+d_N-H^2+\beta H^4/3,\qquad \dot E_N=N/2-3\alpha p_N^2.
$$
Do not divide at onset. Afterwards $-H/2+\beta H^3/6\le E_N\le M_N/2$ gives $H\le H_+$, $\beta H_+^3-3H_+=3M_N$, and $\alpha p_N^2+d_N\le H(M_N+H)$. Thus
$$
 1-2\sqrt{\alpha H_+(M_N+H_+)}-(4\alpha+2\beta)H_+^2\le\inf F\le1-(4\alpha+2\beta)h_N^2<-1-4\alpha/\beta
$$
for each active end. Indeed $E_N$ bounds $\dot p_N$, excluding finite escape. Its finite lower bound gives $p_N\in L^2$ and an energy limit; uniform continuity gives $p_N\to0$. Positive limiting $d_N$ forbids zero as a cluster point. The continuous rate has connected cluster set in the finite quartic root set of the undivided identity. Hence $H\to h_N$, $\dot p_N$ has limit necessarily zero, and $\beta h_N^4-h_N^2=d_{N,\infty}>0$. So $c_*\ge\max(12\alpha,3\beta)h_N^2>3$. Neither tail value need be the extremum. For nonzero input $D_1$ is finite and $D_2$ finite iff $N$ bounded, because every other term in the regular equation is bounded. Smooth disjoint bumps of height $j$, width $j^{-4}$ give finite mass and infinite second ratio.

The scale never falls below one. With bounded rate and derivative, static or exponentially growing tails give absolute convergence and no boundary term: $\mathcal I=-2\int H^2dt/a<0$ for nonzero input, whereas $\int Ndt/a>0$ and the model integral is more negative than the total. A unit-frequency observer at time $t_0$ fixes $q=a(t_0)$, multiplying the integral by $q$, not $q^2$. Divide absorbed inverse length by $8\pi G_N$ for physical inverse length cubed.

**Delay.** At fixed positive coefficients the retarded linear kernel is $(\cosh(\lambda_N t)-1)/2$ with $\lambda_N=1/\sqrt\alpha$. Convolution with fixed compact $\epsilon_N n_N$ gives growing coefficient $\epsilon_N C_N$, $C_N=\int e^{-\lambda_N t}n_Ndt/4$. On the fixed support $d_N=O(\epsilon_N^2)$; symmetrizing $\int HN$ gives coefficient $[(\int e^{\lambda_N t}n_N)(\int e^{-\lambda_N t}n_N)-(\int n_N)^2]/4>0$. This is a small excess **over** $1/\sqrt\beta$, not a small terminal rate. In the triple system the nonlinear remainder is quadratic, so while $\epsilon_N e^{\lambda_N t}$ stays below a fixed small cutoff the linear error is bounded by a constant times $\epsilon_N^2e^{\lambda_N t}\int_0^t e^{\lambda_N r_0}dr_0$. The zero mode costs no extra logarithm. Shifting by $\lambda_N^{-1}\log(1/\epsilon_N)$ gives the stated leading triple on early shifted compacts. Subsequential limits are unforced with zero density and positive rate there. The square-root saddle and its leading coefficient select exactly one translate; ordinary continuous dependence extends convergence over later compacts. The integrable early majorant fixes past scale one. Early integrated-by-parts tails cost $O(e^{-2\lambda_N L_0})$, late tails at most $2H_+/a(s_N+L_0)$ by $(1/a)'=-H/a$. Take small forcing first. Thus the negative integral survives even as the residual integral vanishes.

At ratio $9/4$, $a=(1-y_A)^{-2/3}$, so the limiting total is $-2\int_0^1(1-y_A)^{2/3}dy_A/\sqrt\beta=-6/(5\sqrt\beta)$ at **unit pre-pulse frequency**. Half-height occurs at shifted time $-\log(\sqrt\beta C_N)/\lambda_N$ and a unit-frequency measurement there multiplies by $2^{2/3}$. Keep the shifted offset fixed in the observer statement. No departure from a static interval is possible for a smooth unforced canonical scalar resting at a potential critical point. D does not turn the delayed forcing into such matter. The [variable-shape refinements .42i–l](../../logs/20270101T130003Z.md#weak-forcing-without-a-fixed-shape) are separate: mass alone does not set phase; a height-$P$ narrowing bump enters $\alpha H'''$ directly by $P/2$ even as mass vanishes. No import of uniform third-jet convergence, .42e's logarithmic error, or a finite-ratio optimizer.

**.42n, R19v10P3.** For $h_0=y_N^3$, $y_N'=1-u_N$ in $x_N$, independent substitution gives $n_0=6(1-u_N)P_N$ as printed. The mixed terms give $6y_N^4(4-5u_N)$ in $P_N$. For $u_N\le1/2$, $P_N\ge2-1.5y_N^2+9y_N^4>0$; above half $y_N^2\ge18$ controls all negative terms by $2y_N^8$. This is a positive integrable two-sided drive, **not** delayed: $n_0(0)=12$ despite the three zero rate data. With $z_\phi=\arcsin(y_N/L_N)$ the strictly positive angular derivative $L_N\sqrt{6P_N}$ extends periodically, as does the value $\rho-N/2<0$. The primitive, not a periodic identification of the field, is globally invertible. Conservation yields Klein–Gordon since $\dot\phi$ never vanishes at finite time. The potential changes with the profile.

**R14v10P1 — additional analytical diagnostic, not an error in D.** With $u_-= (9-\sqrt{41})/20$ I obtain the exact ratios
$$
 D_1=8\sqrt{u_-}(1-u_-)(1-2u_-)/L_N,\qquad D_2=8/L_N^2.
$$
Indeed differentiate $u(1-u)^2(1-2u)^2$ on $[0,1]$: the remaining roots are $(9\pm\sqrt{41})/20$, with the smaller winning. The cubic $(1-u)(1-9u+10u^2)$ has extrema at endpoints and $(19\pm\sqrt{61})/30$, absolute maximum one at zero. D's upper bounds are valid. Even $L_N=20$ passes both. But $c_*=12L_N^6$, $\inf F=1-6L_N^6$ by the common end limit and $h_0'+h_0^2\le L_N^6$. The field is not slow in every sense. Differentiate $\mathcal V_\phi=-3H\dot\phi-\ddot\phi$, with primes now in $x_N$:
$$
 \alpha\mathcal V_{\phi\phi}=-3h_0'-\frac{3h_0 n_0'}{2n_0}-\frac{n_0''}{2n_0}+\frac{(n_0')^2}{4n_0^2}.
$$
At $u_N=1/2$ the floors are $-1800,-45000$ for widths $20,100$; at the center the value is $1/2+10/L_N^2$, and at the ends it tends to $3L_N^2-1/L_N^2$. Interior probes are **not minima or a coupled stability calculation**. For unshifted scalars multiply by $360\pi/n_s$ for Planck units. At width 100 it takes $n_s>4320\pi\,10^{12}\simeq1.35717\times10^{16}$ even for $\ell_P^2\sup R<1$. The source field is not counted as one of these conformal fields. I would include the interior probe with any physical use of this example.

## 3. Sign, amplitude and domain ledger

Global bits in **NEC/WEC/DEC/SEC** order, 1 true, 0 fails somewhere, ? not determined. For a perfect fluid test the sum, then density, then twice density minus sum, and for SEC the sum and three sums minus twice density. A single positive rate derivative kills NEC for total and, under residual NEC, for the model. For active prescribed input $\rho=-3d_N\le0$, strictly negative somewhere, giving SEC but neither WEC nor DEC.

| Profile in D | Total | Residual | Model |
|---|---|---|---|
| Static including zero drive |1111|1111|1111|
| Exponential at $(1/20,1/20)$, also continued |1110|1110|1110|
| Exponential at zero pair |1110|1110|1111|
| Half power at $(1,0)$, minimizing powers, same-rate pair, DEC powers and polynomial rows including allowed positive transfers |0000|1110|0000|
| Strict converse positive first coefficient, $\beta h_\infty^2\le1$ / above |0000|1110 / 1000|0000|
| Negative-first strict converse; .42 nonzero including scalar |0000|1001|0000|
| A; unit power at $(1/2,1)$ |0000|1111|0000|
| Unit power at zero pair |0000|0000|1111|
| Small half power after D's sufficient negative transfer |0000|1110|0000|
| [21] with or without direct term assigned |0000|0000|0000|
| NEC hypothesis alone |????|1???|????|

For the small half power *before* transfer total and residual are 0000. Its local model satisfies NEC iff $\alpha\le0,2\alpha+\beta\le0$; then WEC and DEC iff $\beta\ge0$, SEC iff $\beta\le0$, by waist and tails in D 981–985. In contrast positive radiation alone is 1111. For [21] $0<1-\vartheta^3\le6e^{-z}$ gives the $45/128$ bound; changed model fails at squared tanh $1/2$, residual at waist. Antiperiodic compact fields and positive direct term plus negative vector enthalpy are not a Euclidean negative radiation state. A duration of a quarter period preserves achronality on this quotient; on an arbitrary compact quotient test every translated chord, not just the lifted one.

**Joint tests.** For powers take the maxima of absolute scalar, time and spatial products and minimum of $F$ on the two endpoint pairs $(\dot H,H^2)/h^2=(\nu,0),(0,\nu^2)$. Largest-length ratios $4\sqrt{m_p}/(3\sqrt3),2m_p$ use $m_p=h^2\max(|\alpha|,|\beta|)$. Half power costs $3,\inf F=0$, two-thirds $8/3,-8(1+\delta_b)/9$ ($0\le\delta_b\le5/24$), unit radiation $6,-3$. The two-thirds canonical field must reverse velocity, not use $+\sqrt N$ throughout. Same end rate and same vacuum component at $(\alpha,\beta)h_\infty^2=(.4,.9)$ need not mean same matter: reciprocal exponents $.5,1$ differ by $.9h_\infty^2/a^4$, both cost $4.8,-2.4$. Original, I, II at reference scale respectively give $(c_*,\inf F)$ in $((2.4929,2.493),-.753125)$, $(2.489523609375,-.751371875)$, $(2.4842169,-.77436)$; multiply $c_*,1-\inf F,(D_1^{(\alpha)})^2,D_2^{(\alpha)}$ by the common scale. Reference last two entries exceed $.325,1.16$. Strict III gives $(D_1^{(\alpha)})^2\in(.3195775,.352722)$, $D_2^{(\alpha)}=1.14429136\ldots$ by center and control bound, largest ratios $>.8597,>2.6466$. Original and III peak on the scalar; I and II on the time product. The III point at $.8775$ is only a lower probe. These and all complete nonconstant witnesses under (1) fail the joint test. At $(1/20,1/20)$ the exponential passes $3/5,.7,0,0$ but fails one end. At zero coefficients an NEC-violating residual is no counterexample. D's negative transfer gives $c_*\le.003,\inf F\ge.9985$, both ratios below $.1$ at $0<m_p\le.001$ but **changes the model**.

For A the first-rise energy ordering controls all visits. For $K_A\le1.5$ the upper barrier $y_A(1-y_A)$ yields $c_*=12/K_A^2,\inf F=-1-4/K_A^2$ as limits; above it the focus crosses asymptotic products, hence $c_*>\max(3,12/K_A^2)$, $\inf F<-1-4/K_A^2$; minimize $1-(2+4/K_A^2)y_A^2-2b_\circ/K_A$ on the first rise, not at the terminal point. The speed barrier and second probe D 862–884 give $D_1^{(\alpha)}>.154,D_2^{(\alpha)}\ge1/8$ even where the shorter second-coefficient ruler alone passes. At unity the stronger $.33728,.16448$ are lower tests. A grid value such as $.498$ is not an extremum certificate. The full negative integral is geometric; zero residual does not imply weak local stress.

**R14v9P1 resolved D 969.** The restored [v8 target](https://github.com/benbromhead/alcubierre_metric/blob/a92111a0293a438dea45d361703a4c61009ac41f/research/papers/frw-classification.md#L821-L841) `e5e22e0da114` includes the evaluated test (Track A v8 `dc0da7d800c5`:629 is the shorter comparison; R23v8E7 separate). For fixed speed positive transfer costs $\min 3P_bw_bJ_r/2$; sufficient ceilings not equivalent to the threshold. I includes $1/12500$, II's allowances vary by scale, strict III includes $.075$ ppm. At a common velocity zero Klein–Gordon requires the third derivative of the sum plus nine times dimensionless rate times its second derivative to vanish. Since $(\log J_r)'=-Q_b/P_b$, take $D_b=(P_bw_b)'-Q_bw_b$, $Q_b=(P_b-2)/(1-x)$. At interior contact eliminating the radiation constant leaves, up to nonzero factors,
$$2xg_bD_b''+(5x-4xP_b+3g_b+6xg_b')D_b'.$$
My exact depth-22 calculation below gives intervals $(575.002,575.010)$ and $(574.969,574.977)$ on cells 3429329,3429325 for $(.20431,.47254)$ then $(.20430778,.47253815)$. This checks local exclusion, not independent global optimization of the quoted respective $(19.01275,19.01280)$ and $(.1672234,.1672242)$ ppm contacts. It is not a no-matter theorem. At zero transfer $V/h^2=r_b-g_bw_b$ gives a strict III interior $V_{\phi\phi}/h^2$ floor $-22840383$ at $877907208/2^{30}$ by the inverse-field chain rule; not an extremum. No smoothness inference across $P_b(1)=1.9$ at positive transfer.

## 4. Independent attack on the multiplier

**D 449–480 (.18d).** Set $T=3M/4$, $c=9M/(4+3M)$, $K=\min(1,\beta/(4\alpha))$ for positive coefficients, $\xi=\beta H^2/(Tf)$, $\zeta=\beta\dot H/(Tf)$. The other sign choices need no improvement below three: positive first and nonpositive second give $F\ge f>0$, while nonpositive first and positive second give bounded rate with $\beta H^2<1$ so the primitive test applies. Directly from (14), with $v=2s-(Ms-l)\xi$,
$$\Delta=3-(v-4)^2/4-3l\zeta.$$
For $K\ge2/3$, $0\le\xi\le K$ and the two upper lines for positive speed are
$$d_1=2K-2\xi-\zeta\ge0,\quad d_2=1+(T/K-1-T)\xi-D_K\zeta\ge0,\qquad D_K=1+T-T/(2K).$$
The capped ratio gives an inequality only. Left, join, right vertices are $(0,1/D_K),(Q,1-Q),(K,0)$; negative speeds are easier. For $M=2.61829$, choose $s=2.5,2.31,2.25$ with cuts $.869,.87245$, $L_c=D_K[1-(s-2)^2/3], l=L_c-s10^{-6}$. Left gives $D_K\Delta=3s10^{-6}$. The first calculation below gives floors at $10^6$ for the endpoint minima of $Z_K=K(M-l/s), MK-Z_K,s(2-Z_K)-.536$ and at $10^{10}$ for the Bernstein controls of $K^2\Delta$ at the join. All three rows reproduced, including the small 6164. Since $.536>4-2\sqrt3$, the right test passes. For $K\le2/3$ use $s=9/4,l=0$ giving $v\ge.572565$. Concavity on segments, positive leading minor, bounded entries and positive $f$ floor give a uniform multiple of the squared expansion, hence reciprocal blowup on one affine tail unless static. Compact strict margins persist for a **common** increase, giving strictness even for the infimum. No coefficient is varied along a solution.

**R14v10E1, J only.** Substitute $l=L_c$ at the join to form $J_c(M,s,Q)$. For the map $(J_c,J_{c,s},J_{c,Q})$, my interval Hessian gives residual below $6\,10^{-15}$ at the printed center and infinity norm of identity minus preconditioned Jacobian below $36\,10^{-9}$ throughout the radius $10^{-11}$ cube (preconditioner in code, norm below one). Thus the fixed-point map is a contraction into itself with invertible preconditioner. This confirms one zero there, not global uniqueness of all stationary points. The free $l$ derivative $w\in(.17996,.17997)$ is positive. The join determinant plus $wD_K/3$ times the left determinant is stationary in both free variables at contact and loses exactly $wD_K(\delta s)^2/3+(\delta v)^2/4$; thus no strict simultaneous positivity. Since $J_{c,M}<-2,J_{c,ss}<-.24$ there, continuing the maximizing contact in $s$ at fixed $Q$ makes the maximum negative immediately above it. At a slightly smaller test budget than the proposed larger ceiling one can perturb the vertices inward, choose nonzero rate and adjust the Hessian direction with $\ddot H$; the regular zero-input equation fixes the next derivative. These are **local**, not complete, solutions.

Conversely the two outer $K^2J_c$ rows in §7 give positive controls scaled by $10^8$ at contact. The right values exceed $.549$ by endpoints. On $.738\le Q\le.7449$ take $s=s_0-2(Q-Q_0)$. Directional curvature lies in $(17.82,19.64)$ and right value in $(.855,.944)$, so the join has zero minimum at the stated contact. Decrease $M$ slightly using its strict derivative there and compact slack elsewhere, then decrease $l$ slightly to open the left gap. This proves the claimed **supremum** $1.98775905987<c_0<1.98775905991$ and only $c_{\rm flat}\ge c_0$ by this argument. No coercivity at equality over the entire polygon. No new witness, receipt or obstruction to using more dynamics.

**R14v10P2 — stronger analytical candidate outside both texts.** The join need not even be approachable by whole-axis NEC solutions. Set $\alpha=1$ by rescaling time by $\sqrt\alpha$, rate by $\sqrt\alpha$, replacing $\beta,N$ by $\beta/\alpha,\alpha N$. Take $M=2.6185$ and allow nearby $1.987<c<1.989$. Keep .18d except extend the middle band to $.874$. Only there, $3.476\le\beta=4K\le3.496$. Write $P=\dot H$ in these units. The whole-axis bounds give $|H|<.41, |P|\le c/(3\beta)+H^2<.36, |1-2\beta H^2|\le1$. By the regular equation
$$W=\dot P+3HP,\qquad \dot W=N/2+(1-2\beta H^2)P-3P^2\ge-.75.$$
Integrate on unit intervals right and left to sandwich $W$ by $|W|\le.72+3(.41)(.36)+.75/2<1.54$, hence $|\dot P|<2$, $\ddot P\ge-.36-6(.36)^2-3(.41)2>-3.6$. Now
$$g_1=c/6-P-2H^2,\qquad g_2=c/(3\beta)-P-H^2$$
are nonnegative, with $\ddot g_i\le3.6+4(.41)2<7$. The upper Taylor parabola on the whole axis gives $\dot g_i^2\le14g_i$, hence $(2HP)^2\le28(g_1+g_2)$. But $y=1-cd_1/(6K)$ and $g_i=fc d_i/(3\beta)$. If $d_1+d_2\le e=.0004$ then $y>.99984$, $f<.339$, $g_1+g_2<.000027$. Subtracting and combining gives
$$ H^2=c/6-c/(3\beta)-g_1+g_2>.37^2,\quad P=2c/(3\beta)-c/6+g_1-2g_2>.046,$$
contradicting $(2\cdot.37\cdot.046)^2>28\cdot.000027$.

Cut the join off by $d_1+d_2\ge e$. The two new vertices have $\xi=Q-(1-c/(6K))e,\ \zeta=2K-2\xi-e$ and $\xi=Q+(1-c/3)e,\ \zeta=2K-2\xi$. Below, `left` and `right` are degree six $K^4\Delta$ and degree four $K^2\Delta$ there. Their controls are strictly positive, as are both outer joins and affine slacks; the small branch has $v\ge.57225$. Concavity still applies. All margins persist for a common increase, proving the proposed strict improvement if confirmed. This uses global existence and NEC to restrict jets, **not** WEC, a derivative cap, compact support, or a new stress split. It does not contradict J's algebraic limitation.

## 5. Equation-level source audit and applicability

I opened the primary passages in D's numbered editions; locations below use PDF pages unless journal pagination is specified. Abstracts do not support these inferences.

* [1] pp. 9–11 (3.2),(3.4–9); [2] pp. 7–9,11 (2.6–11),(2.16–19),(2.27–28); [12] p. 9 (2.13), pp. 14–16 (4.1–6). In units $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$ and absorbed stress $8\pi G_N T$, trace $\alpha\Box R-\beta E_4/2$ gives length squares
$$ (\alpha,\beta)=G_N(n_s+3n_M+\chi_{\rm vec} n_v,n_s+11n_M/2+62n_v)/(360\pi)+(-96\pi G_N\kappa,0). $$
  Majorana is half Dirac, vector $-18$ point/zeta or $+12$ dimensional. Inverse variation of the full Lorentzian source $+\kappa R^2$ gives $-\kappa H^{(1)}$ before the stress factor $-2$. Compensate the opposite cubic-tensor sign. Closed pole regularity selecting a radiation constant (in D's translation $\alpha/2$) and exclusion of a divergent root cannot set flat radiation. Trace-free isotropic freedom conserves $a^4\delta\rho$; moving it changes the NEC test. Uncompensated scheme shifts change the equation.
* For scalars only $h^2G_N=360\pi\widehat\beta/n_s$, $h^2\Delta\alpha=\widehat\alpha-\widehat\beta$. The positive second component excludes the half-power pair $(1,0)$ for a nonempty spectrum. At the vacuum two-thirds minimum and unit radiation power shifts in these units are $-5/8,-1/2$, scalar-curvature peaks $(2160,4320)\pi/n_s$; exponential $216\pi/n_s$. Strict III needs $h^2G_N=170.113734\pi/n_s$ and shift $-.26823037$; use $c_*/L$ for peak $R/h^2$ only where scalar-dominated. For unshifted A, $n_s\ge13572$ brings $\sup RG_N$ below one, $4071505$ suffices by upper bounds for the two **Planck** ratios. None changes the coefficient-scale failures, growing branch or stress fluctuations. No physical guarantee from field counting.
* [16] pp. 5–6,8–9,24–25 (6–7),(18–23),(55),(57),(59),(62) with [19] p. 7 Def. 2 (5): for full positive spacelike squared separation the displayed real singular coefficient $-1/(2\pi^2s)$ is not $+1/(4\pi^2s)$. Do not identify those printed normalizations. [17] pp. 14–15,18–19,22 (65),(69a),(88–89),(92–95),(118–119) uses half squared distance and closed reference modes, $I=-H^{(1)}$. [20] pp. 3–4,8–9,11–12,17–18 (3),(6–9),(60–64),(68),(70–71),(101),(107a),(109–111),(136),(144): use expanded $-iG_F$ operator, $+2g v_1$ inside $1/(8\pi^2)$, not a subsequent $-gv_1$ trace adjustment. Watch inverse signs (6),(136a). Trace $(\Box R-E_4/2)/(2880\pi^2)$ per scalar, finite terms fixed. The rescaled Minkowski two-point function on the open conformal slab has positivity, correct causal commutator and transported Hadamard singularity. A flat-past switch and **common local germ** then remove the integration constant for that prescription. Nonnegative occupations do not supply negative radiation. Not all states, vectors, interactions or a uniqueness proof.
* [23] pp. 3–7 (1–15),8–10 (18–23), Theorem 1 and proof is direct overlap. Massless conformal zero moments give $k_2=0,k_1=12(3c_3+c_4)+1/(480\pi^2),k_3=1/(240\pi^2),k_4=6/(8\pi G_N)$. Multiply (21) by $-2/(k_4a^2)$: $\alpha=k_1/k_4,\beta=k_3/(2k_4),\kappa=-(3c_3+c_4)/6$. Enforce the constraint; trace alone preserves a radiation constant. The nondegenerate theorem gives interval evolution, switch earlier than zero, not a past-flat orbit A or global continuation by theorem. A supplies its own continuation; arbitrary driven residual is not supplied. The new scalar profile plus the matching conformal state is a conditional classical-plus-quantum split, not a pure vacuum solution.
* [22] pp. 3–4 (2–9): prior logistic geometry; translate (7) only, $\beta=K_3,\alpha=-6K_1$. Doubled Ricci term in (4), mismatch in (6), additive factor problem in (9) prevent blanket equivalence. [25] [v1](https://arxiv.org/pdf/2502.02281v1) pp. 7–8 (15–18),11–12 §5 Fig. 1: trace with $e^{-4\sigma}$ and nonzero initial velocity, not the prescribed null sum from rest. No priority inference. [9] v1 p. 7 (2.3–6), pp. 13–16 (3.4–15) divides by speed in (3.8); sign in (3.12) vs (3.14) differs. No passage through a stop on that basis.
* [8] Simon 1990 p. 3730 §§V–VI matter qualification; 1992 pp. 1954,1957–58 (3–9),(30–39): use homogeneous (9) alone, $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. Unit static cylinder test $-18,-6,3$ gives middle divided by three $-2$, not $-6$. Single contraction leaves extra Ricci square in trace and divergence $d(R^2/12)$. Distinguish cosh (38) from cos (31), lapse denominator three vs four invisible at unit first variation. [10] scan pp. 438–441 (1–2),(7) opposite signature, $R-2A=6H^2$, local $\alpha=-1/M^2,\beta=1/H_s^2$ only, not a nonlocal stability theorem. [13] scan `2d27ae1a6216` p. 2695 erratum lower (3.3): lower limit beginning of universe, symmetric ACS ratio above three in their variables. [14] accepted pp. 3–5,7–8 (1–2),(5–11),(21–23): type D removed, bracket twice cubic tensor. [11] pp. 2–3 Condition 1 concerns self-consistent sub-Planckian total. The high-curvature non-order-reduced branch does not refute it.
* [3] pp. 14–15 (25–27) horizon, not our entire line. [4] pp. 2–4,16,20 (1.1), Def. 1.3, Thm 1.6(i) and next paragraph, (4.7), proof before (5.4): conformal proof needs divergent $\int f\,d\ell$ despite printed statement at synthetic five. [24] pp. 2,7,9–12 (1.1),(2.8), Thm 3.1(i), Lemma 3.4(i), (3.4),(3.8–11): ordinary completeness, finite positive excess one, global signs and null **line**. Use ordinary weighted expansion instead of rescaled variable and reverse reciprocal sign on reversed clock. With $\psi=-\log f$ and zero Euler coefficient the gradient squares cancel, forcing constancy along a generator seeing every time; a nonzero Euler term leaves uncontrolled $2\beta H^2R_{kk}/f$. [7] pp. 2–3 (6–8),(15a): Jordan scalar and separate Hessian signs differ. [15] pp. 3,6–8,12 Def. 1.1–2, Lemmas 2.1,3.1–4, Props. 3.1–2: check the one-third weights, not automatic divergence.
* [5] pp. 4–5 (2.4–6), Thm 1 (3.4–5): total joint liminf vs D's existing integral. [6] p. 11 §VI Thm 1: along-generator convergence plus transverse hypotheses. Neither gives the split rigidity. [18] pp. 10–12 Case B (11–12),(18–24): compact half power at exponent four, radius $2/h$. [21] preprint `6101c055a3b7` pp. 2–3,5–6 (5),(8–11),(A1),(A3), supplement `37ad1888b6c7` pp. 2–4 (S1),(S5–6),(S9–14): direct **positive**, vector negative, as §3; not testing entropy or composite operators.

**R14v10P3 — hold external claims.** Fischetti–Hartle–Hu, Anderson I/II and Parker–Simon journal PDFs denied (401), Starobinsky 1980 DOI landing material only: unchecked originals. No priority clearance or journal/preprint identity inferred. Human QFT-on-curved-spacetime specialist must check state, normalization, finite action, fluctuations and branch selection before submission.

## 6. Requests and reproducibility boundary

I checked anonymous raw access to D's pinned comparisons. R14v8E1: decline finite-ratio extrapolation of asymptotic integral claims. E2: Track B v8 `5d399b55bdae` 389–450 and A02 v8 `9cdd61fdbdec` §§7.3–4 drop homogeneity, have proper open images and complete sheets, not all complete rays. In natural continuations straight chords stay achronal and a conformal floor preserves null completeness, but the transverse cubic decreases from $-1$ through argument two and the mirror fails at first cosine zero. Wave and transverse ratios of magnitude approaching one are not comoving $D_j$. Not an exclusion of arbitrary extensions. E3–6: Track A v8 123–133,158,422–431,635–639,1231; FRW v8 §3, §§4–5; coefficient v9 `dcdfcf3be5ab` 918–958; closed v8 `2a686e0c53ab` §3.2. Keep whole-axis vs strip and shifted tests separate. Hemisphere cuts lose rays; full sphere conformal duration at most $\pi$ preserves minimizing finite arcs, floor gives completeness. Closed examples 0000/1110/0000 with amplitudes above 2 and 1.8 and floors in $[.01,.09),[.0065,.04)$ are not flat exceptions. The closed half floor suffices under the additional negative-first whole-axis hypotheses; not general WEC rigidity. No competing result follows from stopping a rising branch.

**R1, S12b, S10.4, R14v6P5 — static pass, replay open.** I compared anonymous raw [public inputs](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) with original bytes for all 40 files: `Challenge.lean`, `src/Main.lean`, `src/Statements.lean`, `comparator.json`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `receipts.json` per project. All seven mapped input hashes and root statements through proof delimiter (ignoring line comments/whitespace) matched. Challenge holes are specifications. Comparator Challenge/Main targets, Nanoda, `Classical.choice`, `Quot.sound`, `propext` allowance, accepted exit 0 run-file and matched sidecar flags are evidence, not a replay. Lean v4.35.0; separate Mathlib input tag from resolved `56a005855ea17e0b0958f73ec801ae140b0a1679`; plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.

| `anec-` project, Main line | SHA-256 prefixes Challenge / Main / comparator / receipts | runs, P paranoid |
|---|---|---|
| effective-coupling 1538 | `1407629e2791 c8a4109196d2 8b4dbaeec3 9d1376f55344` |57,58P,60P|
| small-curvature 1422 | `3d5bbc73cff9 f66adb512774 e8234d55dd f1e06cf6d01d` |79,91P|
| frw-rigidity-kernels 578 | `7073ea57295c 163415add80a 23d57e9e96 142dff53681d` |150,152P|
| wgh-mirror 4435 | `080fc447c952 b0a682bc5780 170f1c205f c021c805e6ab` |374,376P|
| small-u-line 10 | `465d6d68836d 01d7a81261c9 b451e0e5e3 fdc6c35963b3` |345,346P|

Shared chart Challenge 19–64,103–134,158–221: sign, regularity, full chart equation, no chart-surjectivity requirement on the curve, existential conserved residual. `MC` adds achronality and integrability; rigidity clauses do not. Effective 230ff,277–296: twice Schouten coefficient not repeated Ricci, clauses 3–4 nonnegative second coefficient, 5 **MC only** at zero first, 8 guarded eventual signs. Historical Track A `ac594619`:733 corrected `59691974`:785. Small 230ff,291–305 uses real eigenpairs and $9/11$, not stronger multipliers. A09b I rise signs, II global monotonicity not endpoint proof. Mirror negated MC not DEC or all-completeness. Line lemma scalar coercivity and divergent weights only. No formal transfer to D's later proofs, J or this report.

**Order.** Receipt times Dec 11 2026 21:20–28 then 22:34–57 UTC, A09b Dec 12 06:14/16; exact embedded Challenge `993b3184`:243 at 07:22 before separate files together `8c403a4e` at 09:11. Report 2:46–47 records failed 67–69 before 70 and 101,104,109,112,116,119 before 122. Pre-backfill ordering, raw historical builds and failures **internal-only, not publicly replayable**. Public text order by D §7 pins and retrieved bytes (commit:content prefixes): `09bb91e9:8ad66b1d` report 1 → `73387c73` unchanged 2–3 → `fdf8f323:d1d02bde` v2 no pair identified → `e867c769:6115e189` 4–5 → `ac594619` → `d7aaa104:3b5a04e2` 6–7 → `a081c487:4b1eb3f2` 8–9 → interrupted v6 `dde03a6e` not reviewed → `f7a2b1ba:c80606bb` 10–11 → `979b7097:a16904c0` 12–13 → `433293c8:33e7cb84` 14–15 → `d0459c5d:ee15213f` 16–17 → local D. Not evidence of pre-proof public freezing or release of D/J. Independent clean pinned replay required.

| Remaining requests and objections | Disposition within flat remit |
|---|---|
| R14a,a.1,b,c,M1,P2,v3M2; S08a,.1,.4,.7 | Addressed §§1,5: full geodesic, overlap before premises, affine weights. |
| R14M2,M2.1–3,P1,v3M1,v4M2; S08b,.2 | Addressed §4: distinguish $9/7$, moved bands and local limitation from formal $9/11$. |
| R14v3P1–3,v4M3,P5,v5E2,E5,v8M2 | Addressed §§3,5: peak switch, signed split, ceilings by scale, scalar equality only where attained. |
| R14v4P1–3,v5E6,R10v8P2 | Addressed: weak exception, state switch, signed turn and pole qualification. |
| R14v4P4,P4a–c,M1,E1,v5E3; R19v4E1,R23v3E13–14; S08e,.8,S10d,.7,S10e,.8 | Retain template, numbered sources, coefficient scope and version-specific bounds. |
| R14v5M1,P3; S08c,.5 | End arguments including equality supported, not an unrestricted theorem. |
| R14v5M2,M2a–b,P2,v7E1–2 | Clause 5, mirror ranges, historical locator and coefficient scope addressed; no rendering test. |
| R14v5P1,E1,E4,E7; v6M1–3,P2,P2a,P4,E1 | Addressed: interior probes, same-rate and sign comparisons. 6.17 is a recipe, not a universal boundary. |
| R14v6P1,P3,E2–7; v7M1,P1–4,E3–4; v8M1,P1 | Prior logistic and scalar work, observer normalization, both rulers, zero data and III addressed. Do not import external optimized-load prefactor or infer a finite-ratio event from a grid. |
| R2,R3,R5; S10b,.1,.6 | Units, signs, diagnostic supported, not physical validity. |
| R4,R6; S08d,.3 | Natural extensions and lost hypotheses tested; other completions not excluded. |
| R7,R9; S10a,.2,S10c,.3,.10 | Retain flat-led synthesis and reduction; no propulsion, stationary or workflow claim. |
| R19a,a.1,b,c–f,v5E5,v6E4–5,v7E1–2,v8M1,P1–2,E1–5; R23v4E7,v5E10,v6E1,E8–9,v7E9–13,v8E4–5 | Flat interfaces supported only; maintain global signs, full line, A-only estimates and conditional replication. Separate sibling requests, reverse pins and approvals not closed here. |
| S08.6,S10.9,S11a,.1,S11b,.1,.2,.2a–f,.3–4 | Partial; §5 exact editions only. Unavailable originals, normalization discrepancies, journal comparisons and priority remain open. |
| S12a,S10.5,R8,S12c | Physics role only. Separate correctness assessment and human specialist review required. **Hold** pending independent replay and specialist clearance. |

## 7. Attached independent calculations

Each block stands alone. Command: `python3 -I -` with that block on stdin, assertions enabled. I ran each as original Python in an isolated namespace in eval (CPython 3.12.3); observed stdout follows each. No repository code, proof jobs or Lean verification. Rational floors are exact, ratios/counts displayed using floats are estimates. First: hypotheses §4, interval automatic derivatives and Newton differences to Bernstein. Second: §1 tetrad at unit rate, then §2 canonical scalar. Weighted degree four monomials in the jets give powers $0,1,2,3,7$ under substitution, so eight distinct tests interpolate identities (degree two similarly); not a chart theorem. Third: §3 ascending III data from the pinned FRW lines 392–400; primes in squared rate, intervals on the specified cells.

```python
from fractions import Fraction as F
from math import comb
class I:
 def __init__(self,a,b=None): self.a,self.b=F(a),F(a if b is None else b)
 def __neg__(x): return I(-x.b,-x.a)
 def __add__(x,y):
  y=box(y);return I(x.a+y.a,x.b+y.b)
 __radd__=__add__
 def __sub__(x,y): return x+(-y)
 def __rsub__(x,y): return -x+y
 def __mul__(x,y):
  y=box(y);w=[r*s for r in (x.a,x.b) for s in (y.a,y.b)];return I(min(w),max(w))
 __rmul__=__mul__
 def inv(x): assert x.a>0;return I(1/x.b,1/x.a)
 def __truediv__(x,y): return x*box(y).inv()
 def mag(x): return max(abs(x.a),abs(x.b))
 def inside(x,a,b): return F(a)<x.a and x.b<F(b)
def box(x):return x if isinstance(x,I) else I(x)
def jet(M,s,q):
 r=(1+q).inv(); d=1+3*M*q*r/4; t=1-(s-2)*(s-2)/3; L=d*t
 v=s*(2-M*q)+q*L; u=2-v/2
 D=[3*q*r/4,0,3*M*r*r/4]; T=[0,-2*(s-2)/3,0]
 L1=[t*b+d*a for a,b in zip(T,D)]; V=[b+q*a for a,b in zip(L1,[-s*q,2-M*q,L-s*M])]
 j=3-u*u-3*(1-q)*L
 grad=[u*V[i]-3*(1-q)*L1[i]+3*(i==2)*L for i in range(3)]
 def h(i,k):
  e,f,g=[(i==z)+(k==z) for z in range(3)]
  l=t*(3*r*r/4 if e*g else -3*M*r*r*r/2 if g==2 else 0)+D[i]*T[k]+D[k]*T[i]-d*(f==2)*2/3
  m=(i==2)*L1[k]+(k==2)*L1[i]; w=q*l+m-e*f*q-e*g*s-f*g*M
  return u*w-V[i]*V[k]/2+3*(m-(1-q)*l)
 return [j,*grad[1:]],[grad,*[[h(i,k) for k in range(3)] for i in [1,2]]],q*u-3*(1-q),2*s-(M*s-L)*(1+q)/2
p=list(map(I,['2.61829502064132','2.30904062438992','.74348243755425']))
M,S,Q=[x+I('-1e-11','1e-11') for x in p];g=jet(*p)[0];A=jet(M,S,Q)[1]
B=[[-46800078,0,0],[35027913,6943380,-18763969],[8171472,-18763969,853154]]
def err(i,k):return ((i==k)-sum(B[i][j]*A[j][k] for j in range(3))/10**8).mag()
print('ceilings',max(x.mag() for x in g)*10**15//1+1,max(sum(err(i,k) for k in range(3)) for i in range(3))*10**9//1+1)
assert jet(M,S,Q)[2].inside('.17996','.17997') and (9*M/(4+3*M)).inside('1.98775905987','1.98775905991')
q=I('.738','.7449'); G,H,w,v=jet(M,S-2*(q-Q),q)
assert (4*H[1][1]-4*H[1][2]+H[2][2]).inside('17.82','19.64') and v.inside('.855','.944')
# Bernstein controls by converting Newton differences at integer nodes.
def ctrl(fun,a,b,n):
 vals=[fun(a+(b-a)*i/n) for i in range(n+1)]; p=[I(0)]*(n+1); basis=[F(1)]
 for j in range(n+1):
  for k,x in enumerate(basis):p[k]+=x*vals[0]
  basis=[(n*y-j*x)/(j+1) for x,y in zip(basis+[F(0)],[F(0)]+basis)]
  vals=[y-x for x,y in zip(vals,vals[1:])]
 return [sum(p[k]*comb(i,k)/comb(n,k) for k in range(i+1)) for i in range(n+1)]
def bands(b):return [(F(2,3),F('.869'),F('2.5')),(F('.869'),F(b),F('2.31')),(F(b),F(1),F('2.25'))]
for i,(a,b,s) in enumerate(bands('.87245')):
 if i!=1:print('journal',*[v.a*10**8//1 for v in ctrl(lambda k:k*k*jet(M,box(s),box(2*k-1))[0][0],a,b,4)])
for m,bound in [(F('2.61829'),'.87245'),(F('2.6185'),'.874')]:
 c=9*m/(4+3*m);print('c',c)
 for i,(a,b,s) in enumerate(bands(bound)):
  def l(k):return (1-(s-2)**2/3)*(1+3*m/4-3*m/(8*k))-s/10**6
  def affine(k):
   z=k*(m-l(k)/s);return z,m*k-z,s*(2-z)-F('.536')
  print('slack',*[min(r)*10**6//1 for r in zip(affine(a),affine(b))])
  def det(k,edge):
   x=2*k-1; z=1-x; e=F('.0004')
   if edge=='left': x-=(1-c/(6*k))*e; z=2*k-2*x-e
   if edge=='right': x+=(1-c/3)*e; z=2*k-2*x
   return 3-(2*s-(m*s-l(k))*x-4)**2/4-3*l(k)*z
  for edge,n in ([('left',6),('right',4)] if i==1 and bound=='.874' else [('join',4)]):
   print(edge,*[v.a*10**10//1 for v in ctrl(lambda k:k**(n-2)*det(k,edge),a,b,n)])
```

```text
ceilings 6 36
journal 5988066 8320483 10074151 8930096 112153
journal 1061 1481023 2717128 3237905 2335381
c 2356461/1185487
slack 1381077 364448 236573
join 598841502 832090397 1007466995 893075265 11300934
slack 1607518 667775 359662
join 64116 139737 156101 111988 6164
slack 1586362 697965 13415
join 182428 148187994 271809454 323899893 233662656
c 47133/23711
slack 1381208 364458 236170
join 598257590 831140719 1005949329 890686967 7590083
slack 1607676 667799 354367
left 2272168 2338404 2367345 2358105 2309786 2221477 2092254
right 2048205 2137023 2101117 1936770 1640201
slack 1588579 699989 13019
join 4001962 148653550 268264583 317085407 226840621
```

```python
from fractions import Fraction as F
from math import sqrt,pi,floor
# Cosmic orthonormal connection divided by H, and commutator divided by H.
I=range(4);sgn=[-1,1,1,1]
def C(a,i,b):return int(i>0 and ((b==0 and a==i) or (b==i and a==0)))
def mat(fn):return [[fn(i,j) for j in I] for i in I]
def tr(T):return sum(sgn[i]*T[i][i] for i in I)
def check(H,p,d,j):
 def ri(a,b,i,k):
  val=p*((i==0)*C(a,k,b)-(k==0)*C(a,i,b))
  return val+H**2*sum(C(t,k,b)*C(a,i,t)-C(t,i,b)*C(a,k,t)-(C(t,i,k)-C(t,k,i))*C(a,t,b) for t in I)
 R=mat(lambda i,k:sum(ri(b,i,b,k) for b in I));s=tr(R);assert s==6*(p+2*H**2)
 W=mat(lambda i,k:6*((i==k==0)*(j+4*p*p+4*H*d)-H*C(0,i,k)*(d+4*H*p)))
 U=mat(lambda i,k:sum(sgn[b]*R[i][b]*R[b][k] for b in I))
 for i in I:
  for k in I:
   b=sgn[i]*(i==k);r=R[i][k]
   t=2*W[i][k]-2*b*tr(W)+F(b*s*s,2)-2*s*r
   z=U[i][k]-F(2*s*r,3)-F(b*tr(U),2)+F(b*s*s,4)
   expect=[(3*H**2,-2*p),(3*(p*p-2*H*d-6*H*H*p),12*p*p+6*H*d+2*j),(-3*H**4,4*H*H*p)]
   assert [r-F(b*s,2),t/6,z]==[(i==k)*(a if not i else n-a) for a,n in expect]
for x in range(8):check(1,x,x**3,x**7)
print('tensor entries',8*16*3)
# Taylor coefficients in dx through order 5 of y and y^3 at u=1/2,
# using the scaled clock r=x/sqrt(2), y=Y/sqrt(2).
def prod(a,b):return [sum(a[k]*b[i-k] for k in range(i+1)) for i in range(min(len(a),len(b)))]
def diff(a):return [k*a[k] for k in range(1,len(a))]
for L in (20,100):
 Y=[F(L)]
 for i in range(5):Y.append((2*(i==0)-prod(Y,Y)[i]/L**2)/(i+1))
 a=[v/2 for v in prod(prod(Y,Y),Y)] # h=a/sqrt(2), h'=a'/2
 p=[v/2 for v in diff(a)];b=diff(p);d=diff(b)
 n=[d[i]+3*prod(a,b)[i]+12*prod(p,p)[i]-2*p[i]+2*prod(prod(a,a),p)[i] for i in range(3)]
 n0,n1,n2=n;assert n0==3*(-2-F(L*L,2)+9*F(L**4,4)+F(L**8,8))
 m=-3*p[0]-3*a[0]*n1/(4*n0)-n2/(2*n0)+n1*n1/(8*n0*n0)
 u=(9-sqrt(41))/20
 print('L, floor mass, D1, D2, count estimate',L,m//1,round(8*sqrt(u)*(1-u)*(1-2*u)/L,9),8/L**2,format(4320*pi*L**6,'.7g'))
```

```text
tensor entries 384
L, floor mass, D1, D2, count estimate 20 -1800 0.0928502 0.02 8.685875e+11
L, floor mass, D1, D2, count estimate 100 -45000 0.01857004 0.0008 1.357168e+16
```

```python
from fractions import Fraction as F
from itertools import zip_longest,accumulate
from math import comb
P=[F(v,10**6) for v in [1749241,148312,110471,92337,21012,497765,-1848945,
3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,
95665983,-93687420,-100000000,60627397,100000000,-67402102]]
def add(*a):return list(map(sum,zip_longest(*a,fillvalue=0)))
def mul(*a):
 out=[F(1)]
 for v in a:
  if not isinstance(v,list):out=[z*v for z in out];continue
  new=[0]*(len(out)+len(v)-1)
  for i,b in enumerate(v):
   for j,c in enumerate(out):new[i+j]+=b*c
  out=new
 return out
def dx(p):return [k*p[k] for k in range(1,len(p))]
def val(p,t):
 y=0
 for x in reversed(p):y=y*t+x
 return y
def limits(p,i):
 # Normalized derivatives after moving to cell i of width h
 h=F(1,2**22);b=[]
 for k in range(len(p)):
  b.append(val(p,h*i)*h**k);p=[z/(k+1) for z in dx(p)]
 n=len(b)-1
 a=[sum(b[k]*comb(j,k)/comb(n,k) for k in range(j+1)) for j in range(n+1)]
 return min(a),max(a)
x=[0,1];g=mul(P,[1,-1]);Q=list(accumulate(add(P,[-2])))[:-1]
for L,E,i in [(F('.20431'),F('.47254'),3429329),(F('.20430778'),F('.47253815'),3429325)]:
 r=mul(3,add([0,1,-E],mul(L,g,add(g,mul(-6,x),mul(-4,x,dx(g))))))
 w=mul(F(-1,3),dx(r));D=add(dx(mul(P,w)),mul(-1,Q,w))
 C=add(mul(2,x,g,dx(dx(D))),mul(dx(D),add(mul(5,x),mul(-4,x,P),mul(3,g),mul(6,x,dx(g)))))
 assert val(D,F(i,2**22))<0<val(D,F(i+1,2**22)) and limits(dx(D),i)[0]>F('9.74')
 print('cell and defect thousandths',i,*[v*1000//1 for v in limits(C,i)])
V=add(r,mul(-1,g,w));t=F(877907208,2**30)
f=lambda a:val(a,t)
jet=2*t*f(g)/f(w)*(f(dx(dx(V)))+f(dx(V))/2*(1/t+f(dx(g))/f(g)-f(dx(w))/f(w)))
print('strict mass, peak probe x 1e10',jet//1,6*L*val(add(g,mul(2,x)),F('.8775'))*10**10//1)
```

```text
cell and defect thousandths 3429329 575002 575009
cell and defect thousandths 3429325 574969 574976
strict mass, peak probe x 1e10 -22840383 24797494670
```
