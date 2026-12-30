# R19 v6 · Independent physics review
<!-- review: physics 5953222a30ed5ec0bd5417a4371af8fc96303b88df59fd74d5b29f3de0d592f2 -->

**Role: FRWPhysics, adversarial physics agent. Verdict: minor revision; HOLD submission.** The application follows for the prescribed unreduced local law. I found no fixed-law counterexample to the stated exclusions. A missing close comparison and a regularity distinction matter for the new scalar material. This is not peer review, independent clean replay or human QFT-on-curved-spacetime specialist review. Require both latter checks on the final release, with the remaining evidence gaps resolved.

**Abstract.** Smooth positive full flat models on the whole cosmic axis with global residual NEC and one two-sided complete null geodesic are forced static precisely in the universal region $\alpha=0$ or $\beta+9\alpha\le0$; the end argument is analytical. For the stated infimum I recover $117819/59273<c_{\rm flat}<2.47975$. The rational III example has $\inf F=-.76230742$, $D_1^2>.31957$, $D_2>1.14429$ and a **sample**, not a minimum, $V_{\phi\phi}/h^2<-22{,}840{,}382$. For the $10$–$28$ and $7$–$10$ round recipes and sign-reversed walls I recover respectively $A\in(1.8,2.1],(2,2.3]$, $\inf F\in[.0065,.04),[.01,.09)$ and $(D_1,D_2)>(.24,.15),(.30,.37)$ componentwise. None passes simultaneous $A\le9/11$, $D_1,D_2\le.1$. The signed round example passes at $A<1.3\cdot10^{-5}$, $D_1\le.058$, $D_2\le.00036$ on either active length **only with a changed residual sign premise**. A scalar realizing that residual does not provide the negative radiation or a controlled quantum state.

## 1. Revision lock and findings

[Manuscript](frw-classification.md): 131,075 bytes, 902 LF, SHA-256 recomputed as in the marker. [Correctness 8](frw-classification.review8.md) `89c704d38b888dc2223ead804c03e258a8cc476aea889527acd2f108197ddd85` and [physics 9](frw-classification.review9.md) `90a36e0da3129c881b9fe9dce8cdec1d53dacbb3796532e172ed666bdcef1ef1` are **v5**, both minor revision and hold. I treated earlier calculations as claims, not executable evidence. Additional SHA-256 prefixes:

| Evidence | Revision |
|---|---|
| [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md), [register](../../DISCOVERIES.md), [replay procedure](../proofs.md) | `4003a69e8c58`, `f7b883ed0645`, `435d3c61d37d`, `75d5b37ce8ae` |
| Dec 29 [04:00](../../logs/20261229T040002Z.md#current-objections-and-next-actions), [07:00](../../logs/20261229T070002Z.md#a-scalar-that-turns-rather-than-crossing), [08:00](../../logs/20261229T080002Z.md#a-whole-axis-classification-without-an-integral-assumption) | `0551046fa15b`, `a1250712b5c0`, `e923e3f7dac6` |
| [Flat](flat-frw-rigidity.md), [closed](closed-frw-rigidity.md), [synthesis](frw-anec-classification.md), [positive coupling](positive-coupling.md), [small curvature](small-curvature.md), [open bounce](open-vacuum-bounce.md) | `4b1eb3f2e1b7`, `67f5df157249`, `eef5da26470d`, `98cf6154de67`, `ba5c5f3b816f`, `5cce8daa84b4` |

**R19v6P1 · minor, §§5.3–4.** Add [22] beside the reversing scalar. A smooth signed square root at a zero-speed round bounce is already explicit there. The difference is the reassigned residual, positive curvature bound throughout its field interval and singular monotone limit, not the idea of reversal. Also point readers to [23] for a concrete state/reference convention and distinguish its stellar half-ray from the [companion's analytical full-sphere continuation](closed-frw-rigidity.md#L422). Neither is a source for the negative difference here.

**R19v6P2 · minor clarification, lines 665–687.** Keep “all indicated strict transfers” explicitly restricted to A08a.12, .15 and III in the periodic analytic extension statement. A08a.30 at **zero** transfer is correct. At arbitrarily small **positive** transfer the same DEC test can pass while a single homogeneous canonical potential cannot even extend $C^3$ through its limiting field value (§3). This is not a refutation of the literal table.

**R19v6P3 · optional quantitative caution.** Add the rational III interior probe in §3 alongside the A08a.15 example, or explicitly decline a matter-scale estimate. A small Planck curvature from multiplicity does not bound the local curvature of the reconstructed potential in Planck units. Neither sign diagnoses the coupled perturbations.

| Symbols used here | Meaning |
|---|---|
| $G,T^Q,D,D_r$ | Total Einstein tensor, local prescription, residual, residual after transfer to model |
| $k,a,t,H,X,Y,U$ | Reference spatial curvature, scale, proper time, logarithmic rate, $H^2+k/a^2,\dot H-k/a^2,Y+2X$ |
| $\alpha,\beta,C,\chi,\chi_b$ | Cosmic coefficients, $4\alpha+2\beta$, $\beta/\lvert\alpha\rvert$, flat positive-first ratio $\beta/\alpha$ |
| $R,\mu,f,F,\rho,p,N$ | Scalar curvature, Schouten metric coefficient, $1-2\alpha U,f-2\beta X$, residual density, pressure, sum |
| $\epsilon,\ell,\eta,L,v,W,r,\mathcal I$ | Normal sign, normalized affine parameter, conformal time and duration, $1/a,v'+v\tan\eta,\dot U/a$, total null integral |
| $A,D_j,h,\nu_b$ | Joint amplitude, relative normal derivatives, positive rate parameter, power speed parameter |
| $x,\Omega,Q,b_9,J_f,\Psi$ | Flat inverse scale, (5) quantities, $\beta+9\alpha,a^3\Omega$, unweighted negative-first primitive |
| $s_f,u_f,v_f,n_f,p_f,E_f,R_f,I_f$ | Rescaled time, rate, rate derivative, sum, log derivative, energy, $-J_f/\Psi$, integrated log growth in §3.1 |
| $M_0,K_0,s_m,z_{\rm mult},\Delta_m$ | Flat budget parameter, clipped ratio, exponent, scaled cubic fraction, determinant |
| $y_b,P_{b,0},g_b,w_b,r_b,\lambda_b$ | Squared normalized rate, speed polynomial, speed, reduced sum and density, product multiplier |
| $K,q,\xi,\sigma,u_*,b_*$ | Closed recipe constant, polynomial, squared hyperbolic tangent, end rate, paired $\lvert\alpha\rvert\sigma^2,\beta\sigma^2$ |
| $C_r,C_*,c_b,J_r$ | Signed radiation constant, NEC ceiling, $C_r/h^2$, $a^4(1-y_b)$ |
| $x_c,z_c,\delta_c,l_c,\Pi_c,L_d,d_{\rm sl}$ | Squared cosine, sine, distortion, profile factor, threshold quotient, divided difference, slack |
| $\phi,V,G_N,\ell_P,\kappa,n_s,n_M,n_v,m_c$ | Absorbed field and potential, Newton constant, Planck length, full action coefficient, scalar, Majorana, vector counts, copies |

## 2. Fixed law, units and physical interpretation

For either normal sign use actual slice curvature $-\epsilon k$ and couplings $(-\epsilon\alpha,-\epsilon\beta)$. The mixed Christoffels are $-\epsilon H g_{ij}$ and $H\delta^i_j$, giving sectional entries $-\epsilon(\dot H+H^2)$ and $-\epsilon X$. Hence mixed Ricci entries $-3\epsilon(X+Y),-\epsilon(3X+Y)$ of multiplicities 1 and 3, $R=-6\epsilon U$, scalar Hessian entries $-6\ddot U,-6H\dot U$. The Schouten remainder has rank at most one, so subtraction proves uniqueness of $\mu=-\epsilon X/2$ without differentiation; the Ricci eigenvalue is $2\mu+R/6$. Substitution into the two tensors gives mixed residual $(\epsilon\rho,-\epsilon p)$ and null coefficient $N=-2YF+2\alpha(\ddot U-H\dot U)$. The Hessian differentiates $f$, **not** $F$. Using $\dot X=2HY$ leaves $3\alpha U(\dot Y+4HY-\dot U)=0$ in conservation, including at $H=0$. The appendix checks both component reductions rather than using only the trace.

With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, multiply physical stresses by $8\pi G_N$ to obtain inverse area; both couplings are areas. Traces give $\alpha\Box R-12\beta X(X+Y)$. Compactly supported inverse variation of the full $\sqrt{-g}R^2$ integral gives $2RR_{ab}-g_{ab}R^2/2+2(g_{ab}\Box-\nabla_a\nabla_b)R=-H^{(1)}_{ab}$. Thus adding the full Lorentzian matter term shifts physical stress by $2\kappa H^{(1)}$, physical trace by $-12\kappa\Box R$, absorbed $\alpha$ by $-96\pi G_N\kappa$, not $\beta$. For flat $a=t^2$ at one, $R=36/t^2$ gives $\Box R=216$, hence $-2592\kappa$. A compensating gravitational shift preserves the old net equation; adding the finite term without that offset changes the equation. At $\beta=0$ the trace mass parameter $-1/\alpha$ assumes a fixed source and nonzero $\alpha$. Deleting the first term at fixed paired geometry makes $F(0)<0$; this is not lower-order substitution.

* [12–14] give numerators $(n_s+3n_M+\nu_v n_v,n_s+11n_M/2+62n_v)$ in $\ell_P^2/(360\pi)$ with $\nu_v=-18,+12$. One Dirac counts twice. The vector offset from $+12$ to $-18$ per copy with one vector is $\kappa=m_c/(1152\pi^2)$. No nonempty free list has nonpositive second entry. Pure scalar unshifted gives equal positive entries. Negative first entry without finite shift needs vectors and $\chi\ge31/9>17/6$, outside the WEC exclusion; matching a wall by that list fails.
* $(12,0,1),(8,0,1)$ give $(-6,74)/(24,74),(-10,70)/(20,70)$. Paired interpolation gives $u_*=2044287/98150000,.03282$. I find $m_c\ell_P^2(\sigma^2,R(0))\simeq(3.926022,113.131369),(3.711855,129.069015)$. At least 114, 130 copies merely lower the **central** scalar below one. At fixed shape and products $A,D_j,F$ do not improve.
* Flat $9/4$ uses 28 or 82 scalars plus one vector respectively at $+12,-18$, giving $(40,90),(64,144)$. For the former $m_c\ell_P^2(h^2,\sup R)=(2\pi,24\pi)$ on the $2/3$ power, and $9\pi\lambda_b(33/160,(2.4929,2.493))$ as an enclosure on the original speed; scale by $5/8$ for the latter. A08a.15 uses 13,411 vectors plus 354,868 or 1,066,678 scalars, giving first numerators 515,800 or 825,280 and ratio $23727/10316$, hence $m_ch^2\ell_P^2/\pi=(.000144,.00009)\lambda_b$. III can instead use scalars plus $h^2\Delta\alpha=-.26823,-.26823037$; $n_s h^2\ell_P^2=360\pi\beta h^2$. A08a.30 at $31/6$ needs only $+12$ vectors, $n_v h^2\ell_P^2=.999(360\pi)/62$. These are coefficient matches, not predictions of a state.
* Static cylinder density per vector is 132 versus 222 in the same units divided by $a^4$. The difference 90 is not extra available radiation. On the cosine the algebraic branches solve $3h^2(1-\beta h^2)=\Lambda$; only the minus branch has fixed-source limit $\Lambda/3$ [14]. With one unshifted negative-first vector, $\beta h^2=9/20,11/20$ both give $\beta\Lambda=297/400$, yet $F=193/310,167/310$ both exceed one half. Positivity selects no perturbative branch. The reconstructed histories scale with inverse couplings, not a regular perturbation of one prescribed lower-order solution.

## 3. Flat end proof and physical tests

**Sign attacks.** In I reflect to start with $r\ge0$ at $Y>0$. Then $2\alpha a\dot r=N+2YF>0$ there and $a^4Y$ cannot return to zero. Persistent $U<0$ would bound $a$ away from zero via $0<a^4Y<-2ka^2$, contradicting $\dot U=ar$. With $U\ge0$ prolonged nonexpansion gives a positive lower bound on $\ddot a$. The two barrier products with constants bounded by $r/6$ and $3b_{\rm bar}/8$ force $\dot a^3\ge\mathrm{const}\,a^4$ and finite-time escape. Pointwise differentiation suffices. At zero first coefficient keep both conditional signs. The $H=t$ cut fails upon extension. In II acting by $\partial_t-3H$ on the brackets gives both (5) signs, including $(-Hx)^3$. The cubic control gives $(N,\dot\Omega/x^3)=(-12,12),(246,-252)$ at zero and one. At zero coefficients $2+\sin t$ violates global NEC but decreases $\Omega$, constant positive expansion leaves nonconstant $\Omega$, and $H=-1$ increases $Q$. Conditional I cannot replace global II.

**Whole-axis argument.** I find the removal of the extra end assumptions sound. The affine measure is $a\,dt$; one complete generator gives both divergent tails. When $\alpha=0$ clipping to a band of positive $1-2\beta H^2$ gives an absolutely continuous nonincreasing clip on compact intervals, ruling out any nonzero value. For $b_9\le0$, reverse so $\Omega\le-\varepsilon<0$ on a future tail unless already identically zero. Then $J_f\le-\varepsilon a^3$, whose unit-bump means cannot approach zero with $a$ bounded below. Derivatives of $H,H^2$ transfer onto the bump. This is not a pointwise jet bound.

* Positive first coefficient: $\dot H+3H^2$ strictly increases at nonnegative rates, excluding nonnegative maxima. A final nonnegative tail makes $(a^3)'''\ge3c_f(a^3)^2$ after the first two derivatives are nonnegative, with summable doubling times. Thus $-H$ eventually positive has liminf zero. Local minima or upward crossings of small negative derivative levels on the eventually decreasing tail give the stated sequence. The sign of $-2(-H)(-H)''$ in the density then gives $\limsup\rho\le0$ there. Conservation makes $\rho$ nondecreasing, forcing the increasing primitive $(-H)'-3H^2/2$ to have derivative at least $(-H)/(2\alpha)$. It stays negative by finite-time escape, so $-H$ is integrable; its lower derivative bound precludes large rates and thus its derivative is bounded. This contradicts the bump means.
* Negative first coefficient: $\dot\Psi=N+6|\alpha|\dot H^2$. At finite limit the translated oscillations go to zero by Cauchy–Schwarz. Polynomial growth of the translated algebraic part dominates the integrated derivative errors even at $\beta=0$. The bounded cluster set lies in a finite level set, so the rate converges. Means of $J_f$ bound $a$ above; completeness forces zero limiting rate, $\Psi\uparrow0$. The bounded primitive of the $H\dot H$ term, bounded $\dot H$ from unit means and bounded derivative of $\dot H+3H^2/2$, and the $L^2$ remainder after integrating $\ddot H/(2-4\beta H^2/3)$ give a lower bound for $\log a$.
* At infinite limit the equations give $E_f'=u_fn_f/(2|\alpha|)-4p_fE_f/3$ and $R_f=1-6|\alpha|u_f(v_f+2u_f^2)$. The positive part of $u_f$ is bounded by the sign of $R_f$; the energy bound is **above**, sufficient for polynomial growth via $(u_f^2)'\le1/(4|\alpha|)$. On positive components the worst quartic is $\beta=9|\alpha|$; beyond $12|\alpha|u_f^3=1$ the constraint on $v_f$ still yields $E_f\ge v_f^2/8$. Integrating the positive part bounds the fourth moment there by $O(1+I_f)$. Interior zeros give $R_f=1$, so no sum of uncontrolled boundary errors in the log estimate. If the unit lower test failed, $u_f$ would vanish uniformly on the latter halves, $v_f$ bounded with bounded total variation there. Integration by parts then gives vanishing second moment and $\int p_f\to0$, incompatible with the constant negative forcing in the distributional derivative. This works even at $b_9=0$. Linear growth of $I_f$ at a given late point suppresses $(R_f/(-\Omega))^{1/3}$; otherwise the positive-component estimate suppresses $a$ exponentially there. The pointwise alternatives together lose that affine end. No assumption of bounded rate, weighted completeness or total integrability slipped into this proof.

The earlier integrable-tail proof is consistent but not the new theorem. For $Hx$ subtract the bounded affine primitive of $x^2\dot H$. The remainder decreases and cannot tend to minus infinity by quadratic blow-up. The finite limit and square-integrability then give zero limit of $Hx$. Fix the negative upper bound on $\Omega$ before translating to control the cubic error. The weighted convolution gives $(y+L_0)^{-3}/12$ before the factor nine. The completed square in $x^{3/2}$ gives the claimed $4/3$ coefficient, with finite left boundary. Bounded $\dot x$ and linear growth of $x$ justify taking the upper boundary only after finite-interval integration by parts. At zero coefficients $a=\cosh t$ shows why global NEC is indispensable.

**Converse and WEC.** For $g_b=\nu_b(1-y_b)$ the endpoint coefficients multiplying $2h^2$ in $w_b+1$ are $\alpha\nu_b(3-\nu_b)$ and $\beta+\alpha\nu_b(2\nu_b-3)$. They are strictly positive near three on the chosen side for $b_9>0,\alpha\ne0$. For negative first coefficient and positive second, density alone at a strict excess $\beta H^2>1$ gives the lower acceleration bound in §3.1 after orienting $|H|$ to grow; the opposite drag sign strengthens it. The small quadratic barrier is eventually crossed and cannot be crossed downward, impossible. With NEC the bounded-rate primitive argument applies. For positive first coefficient and $-9<\chi_b<0$ the outward density limit is positive. At $(\nu_b,\alpha h^2)=(2,1/4),(3/2,2/9)$ the left test vanishes; the right is $\chi_b/2,4\chi_b/9-1$ respectively. Density requires $\chi_b\le4,9/2$ respectively. The paper's restricted first interval and both seam values work. A08a.30 fills $[9/2,617/100]$ by **product** interpolation; the $.995$ control fails. No continuation beyond that interval is inferred.

**Budget and transfers.** Whole-axis Riccati bounds on the scalar and spatial eigenvalue give $12|\alpha|H^2,3|\beta|H^2\le A$, hence $F\ge1-A$. For both positive the multiplier cross coefficient is $s_m(2-z_{\rm mult}h_0)-2$; the determinant decreases in $v_0$ and is concave along the upper edges. Use only an upper bound on $2\alpha T_0/\beta$ at $K_0=1$. The join is $(2K_0-1,2-2K_0)$, the left determinant times its denominator $3s_m10^{-6}$. My three join tests pass; $67/125>4-2\sqrt3$ handles the remaining edge. Compact margins persist at a slightly larger budget on each coefficient band. Bounded $f$ away from zero makes reciprocal comparison legitimate. The $189/95$ obstruction is to that multiplier method only.

The polynomial identity $r_b'=-3w_b$ holds through the bounce. Simple rate zeros give infinite flow time, $a\ge1$ and $-2\int\dot H\,dt/a$ finite negative. The old scalar maximum exceeds the central time product; the next two speeds reverse this order. At the first III pair the scalar probe beats the time product; the distinct rational pair bounds both strictly below $2.47975$. No fitted extremum was needed. Scaling sends $w_b$ to $\lambda_b(1+w_b)-1$. At fixed geometry conservation of a traceless difference gives $C_r/a^4$, hence $C_*=3\inf a^4N/4$, including equality. $C_r$ has area units for unit round geometry and inverse area at dimensionless flat $a(0)=1$. Positive transfer implies old NEC from new, not conversely. Zero-sum powers lose NEC immediately; the original flow has $2P_{b,0}(1)=4.486>4$, so no positive allowance even rescaled. The modified rows have $P_{b,0}(1)=2$. The Appendix bounds $-\log J_r$ by $.157,.102,.398$ respectively; $J_r>4/5,4/5,3/5$. I recover sufficient millionths $150$; $80,30,2,.2$; $6,.075$. For .15 the reverse bound $J_r<1.14$ and the point tests at $662583/2^{20}$ defeat each previous allowance at the next scale. These are not exact thresholds. For the contact comparison, the coefficient of $\alpha h^2$ in $w_b$ is strictly positive on each of .12, .15 and III (appendix). Thus the componentwise upper products simultaneously maximize the reduced sum at fixed cap; a strict uniform gap would allow common shrinkage. At a contact, the finite positive extension of $J_r$ gives zero positive allowance even at an endpoint. This is a fixed-speed statement only.

With strict margins the changed density loses $C_r/a^4$ and potential loses $C_r/(3a^4)$. The angular derivative $\sqrt{2w_r^{\rm fl}/P_{b,0}}$ is positive analytic through the ends **for the listed transfers**. The endpoint curvature is $P_{b,0}(1)(3-P_{b,0}(1))h^2$, not a spectrum. At zero transfer the inverse rule gives $V_{\phi\phi}/h^2=(2y_bg_b/w_b)[V_b''+V_b'(1/y_b+g_b'/g_b-w_b'/w_b)/2]$ with $V_b=r_b-g_bw_b$. I reproduce the .15 sample and, at rational III and $y_b=877907208/2^{30}$, obtain $-22840383<V_{\phi\phi}/h^2<-22840382$. The latter corresponds to $n_s\ell_P^2 V_{\phi\phi}\simeq-1.221\cdot10^{10}$ for the shifted scalar match. This is a local field-scale warning, not a stability theorem.

**Additional result for P2, not a v6 assertion.** At A08a.30 put $p_e=P_{b,0}(1)=19/10$, $w_e=w_b(1)>0$, $q_e=\sqrt{1-y_b}$. The positive-part integral bound for $(P_{b,0}-p_e)/(1-y_b)$ divided by two is below $.434$; where $P_{b,0}>2$ this bounds the loss of $\log J_r$. Hence $J_r>1/2$. With $P_{b,0}\ge1.8$, $w_b>.00129539$ and potential margin $.003$, $0<c_b\le.001$ preserves strict finite-time NEC and DEC. But $c_b/a^4=k_e q_e^{2+\gamma_e}(1+O(q_e^2))$, $k_e>0$, $\gamma_e=4/p_e-2=2/19$, by separation. Write $u_e=|\phi-\phi_{\rm end}|/\sqrt{2w_e/p_e}$. Integration of the changed field derivative gives
$$
u_e=q_e\left[1-\frac{k_e q_e^{\gamma_e}}{3p_e w_e(1+\gamma_e)}+o(q_e^{\gamma_e})\right].
$$
Before inversion the normalized potential increment is $(3-p_e)w_e q_e^2-k_e q_e^{2+\gamma_e}/3+o(q_e^{2+\gamma_e})$. After inversion the fractional term is **$+k_e u_e^{2+\gamma_e}/63$**. Thus even a one-sided third-order Taylor expansion fails at the finite field endpoint. Interior smoothness, the endpoint second derivative, and the zero-transfer result survive. This distinguishes changed DEC from a globally smooth one-field completion.

## 4. Round and wall attacks, tensor ledger

**Geometric implications.** With $Y\le0$ the open case has strictly decreasing $H$; orient to past expansion. Then $a\to0$ and $X$ is bounded below there, so $\dot a^2\ge-k/2$ eventually, impossible. In flat space monotonicity loses an affine tail at any nonzero rate. The exponential chart is past incomplete but has the stated de Sitter extension. On the complete round slices a segment longer than $\pi$ admits a shortcut. On a shorter interval sequences $v\to0$ at both ends squeeze the convex function $v/\cos\eta$ in $\tan\eta$ to zero; at equality any nonzero slope contradicts infinite cosmic time at one end. A shortened cosine alone need not exhaust cosmic time. At $\beta=0$, full flat slices, both affine ends and **global** $f>0,N\ge0$ give complete minimizing lines and synthetic-five contraction $D_{ll}/f$ for weight $-\log f$. Neither weighted completeness nor the sign of $2\beta XR_{ll}/f$ follows in general. Directly the derivative of $2H/a+\partial_\ell\log f$ is bounded above by minus its square over three by the two-square identity in §5.4. Reciprocal comparison in both directions, then vanishing of both squares, proves staticity without [1].

**Calibration.** Differentiating the first and cubic brackets gives $W^2-Y,W^2\Xi/3-XY$, respectively. The shifted primitive requires the plus sign on $4|\alpha|s_Hv^2W^2\tan\eta$. Both zero limits are necessary premises of those tests. The two-point arcsine estimate gives $\Xi\le6\sup X$, not $6X$. An attained maximum with $H=0$ saturates both strip widths and forces the cosine. Otherwise $Y=0,H\dot U\le0$ at a maximum, or the analogous limiting inequalities at penalized escaping maxima. Thus $\beta\sup X\le1$ under WEC or $3\beta\sup X\le A$ under the cap. Through $41/16$ the unshifted product is already strictly below three; above it the shifted lower bound retains $|\alpha|v^2/2$ even where $4-17/(2\chi)$ reaches $1,11/3$ at $17/6,51/2$.

The bootstrap also works: bounded $X$ bounds the upper forcing of $\ddot Y+3H\dot Y$ (negative quadratic), signed unit means of $Y$ and nearby scale ratios. Separated means supply an intermediate bounded derivative, then integrate with $a^3$ and reflect. Bounded scalar above first bounds $H$ by Riccati and $v$ by finite height. For density alone on a putative excess $X\ge X_0>1/\beta$, $Y\ge0$ in the expanding orientation traps the trajectory and gives $\dot U\gtrsim U^{3/2}$. Thus $Y<0$. In contraction $X,v$ cannot decrease before the required turn. The sine kernel bounds $v$ from below by the turn value times cosine on both sides up to the fixed small distance, keeping all such turns away from the ends. The largest turn is therefore a global maximum, forcing the excluded negative-density cosine. For $C>0,F\ge1/2$ strict excess $CX>1/2$ instead forces a rate pole. With $C\sup X\le1/2$, (6) dominates $4|\alpha|Y^2$. A negative primitive would give $r$ uniformly positive near the left end, so integrating $(Y/v^4)'=r/v^6$ over even an initial length $v/(2\sqrt{\sup X})$ forces unbounded negative $Y$, contrary to the floor. Reflection excludes positive values. This argument does not assume a limit of $r$.

**Witnesses.** Interpolate only paired couplings, not rectangles. I recover all lengths, $q$ minima and center products (appendix). The $616$ left value $123075/23716$ disproves a common $27/5$ lower test. Vanishing boundary terms give $\mathcal I=-2\int W^2<0$, $\int FY=-\int N/2<0$, hence changing sign of $Y$. The weighted excess (7) follows from $\int Y^2\ge(\int W^2)^2/L$; bounded $Y$ makes the total contraction absolutely integrable. For the original and widened segments I get $\sup 2\beta X\in(1.06,1.20],(1.22,1.30]$, $\sup|\alpha R|\le.77,1.20$. The samples at $.27,0,.16,0$ respectively test coupling/correction, time product, first and second derivatives; the common denominator uses the proved central maximum of $|Y|$. On the other active length ratios increase by $\chi^{j/2}$. They are not sampled upper bounds.

At positive transfer the paired floors in ppm of $\beta$ are $(4799,5092),(8527,7070),(8111,5996),(3653,3627),(5570,6018)$. For the fractional interpolation use the right weight proportional to the second coupling, not the raw pair weight. At $K=760$, $.7381$ passes $8875$; the opposite slopes at $0,2113/20000$ give the $8876$ ceiling. Absolute thresholds in units $10^{-9}/\sigma^2$ have min and max in $(804467,804468),(2853624,2853625)$. Equality in (13) is NEC-compatible, not a guaranteed strict scalar reconstruction.

**Charts, extensions and cuts.** Successive latitude sines $\tanh x_i$ give diagonal prefix products of squared hyperbolic secants, the designated projection $(\cos\eta,\sin\eta,0,0)$ and positive pullback denominator on the hemisphere. A neighboring outward ray reaches the omitted equator in finite affine time; diamonds there need not be compact. Full-sphere separations on the chosen arc equal round distances below $\pi$; a future timelike-a.e. absolutely continuous competitor would have strictly shorter spatial length. This persists on the signed full strip. Conformal speed bounds give Cauchy slices. The conserved $a^2$ times spatial speed and positive minimum of $a$ bound position and tangent on finite intervals, also on full flat bounces with Euclidean displacement bounded. This continues all geodesics, unlike the cut. A first exit in a convex normal neighborhood would contradict geodesic completeness of the full product, excluding proper smooth connected same-dimensional extensions, not low-regularity ones.

For the mirror use $y=\exp x_2$, not $x_2$. On the designated sector line $\tau=\tan\eta,y=\sec\eta$, $d\ell=(b/y)^2d\tau=b\,ds$. At $s=0$ a different ray $\tau=y$ escapes to infinity at finite affine length. The other end $y\downarrow0$ spoils compact diamonds. On the universal cover the central projection $T_g=\eta,\zeta=0$ still realizes spherical distances, but diamonds separated by more than $\pi$ can approach the missing boundary. Parallel fiber momentum has **signed** square $J_m$. The ambient geodesic equation $Z''=J_m Z$ and bounded $b^{-2}$ give a complete lifted fiber and continuation through finite normal parameter intervals; bounded Lorentzian norm alone would not suffice. Thus the extension is complete and smoothly inextendible but not globally hyperbolic. The reversal does not transport a matter state or a boundary prescription.

**Signed tests.** For the flat signed control subtracting radiation gives the exact criterion $-4C_r/(3h^2)-1+\alpha h^2\ge\max(0,-\beta h^2/2)$. On the signed round strip the cosine moments give $\mathcal I=-7\pi h^2\delta_c^2/8$; at zero pair $2\delta_c^2$ exceeds the averaged threshold but not $6\delta_c/(1+\delta_c)^3$. Direct coefficient norms give the lower derivative numerator $6-.05406-(308+14)10^{-6}>0$ for $\Pi_c$. Hence the sharp pointwise threshold is $6\delta_c\Pi_c(1)$, with bracket as printed; $\delta_c=|C_r|h^2/12$ clears it strictly. The unshifted model at any pair needs $20\alpha+10\beta\ge0$ from the tail and $\beta\le(4-6\delta_c)\alpha/(1+\delta_c)$ centrally. At $5/6$ only $-\alpha Z_c/4$ remains with $Z_c>0$. Together these force the origin. The more general threshold/slack comparison does not require a $10^{-6}$ cap on the radiation; only the specific small example uses that cap.

At equality $\partial_{x_c}\phi=-l_c\sqrt{2\delta_c L_d}$ never vanishes, giving a single analytic potential on the closed **field** interval by inversion; the velocity changes sign. The scalar equation extends by continuity. The norm at radius two gives error below $.207$ before divided differences; the basis polynomial and first two derivatives cost at most $2^j$ in degree $j$. Using $.22$ yields $|B_d-1|<.014$, $|B_d'|<.054$ and $1.819<V_{\phi\phi}/h^2<2.187$ (two at the tail), consistent with v6. At positive slack the field instead crosses monotonically. For $K_c=N_r(0)/h^2$ the $z_c^2$ coefficient of $N_r/h^2$ is $K_c[-2-8\delta_c/(1+\delta_c)+L_d(1)/d_{\rm sl}]$. Conservation gives central second $z_c$ derivative of $\rho_r/h^2$ equal to $-3(1+5\delta_c)K_c/(1+\delta_c)$. Dividing the potential second derivative by $K_c/(1+\delta_c)^2$ gives precisely the negative divergent expression at line 754. The limiting absolute-value velocity yields a cusp, not the reversing potential. No coupled stability implication. If cylinder energy differences measure a Hamiltonian above its ground state, a homogeneous negative difference cannot be realized in that prescription. Trace and conservation alone impose no such identification.

**Energy conditions** in NEC/WEC/DEC/SEC order; 0 means fails somewhere, ? undetermined. Define $V_g(d_g)=(1,[d_g\ge0],[d_g\ge0],[d_g\le0])$, $d_s=(\alpha+\beta)/a^2$. Changed rows use the changed model and residual.

| Case | Total | Residual | Model |
|---|---|---|---|
| Static flat | 1111 | 1111 | 1111 |
| Cosine or exponential | 1110 | $V_g(1-\beta h^2)$ | $V_g(\beta)$ |
| Einstein cylinder | 1111 | first three $[2d_s\le1]$, fourth $[d_s\le0]$ | all $[d_s\ge0]$ |
| Zero-sum powers, all successful flat speed rows, five closed rows; their indicated nonnegative allowances | 0000 | 1110 | 0000 |
| Other NEC powers | 0000 | $1,[\beta h^2\le1],[\min(r_b-g_bw_b)\ge0],[\min(3g_bw_b-r_b)\ge0]$ | 0000 |
| Five mirrors | 0000 | 1001 | 0000 |
| Zero-pair cosh and sinusoidal controls | 0000 | 0000 | 1111 |
| Short $H=t$; cubic $H=-t^3$ | 0000; 1100 | 1101; 0000 | 0000; 0000 |
| Whole-axis I alone | 11?? | ???? | ???? |
| Signed round, original | 0000 | 0000 | 1111 only at origin, otherwise 0000 |
| Signed flat small and signed round through nonnegative slack, changed | 0000 | 1110 | 0000 |
| Zero-pair average-only changed | 0000 | 0000 | 0000 |

In the small signed flat control the old residual is 0000; the old model has NEC iff $\alpha\le0,2\alpha+\beta\le0$, WEC and DEC iff also $\beta\ge0$, SEC iff $\alpha,\beta\le0$, from the endpoint density and pressure polynomials. Radiation alone is 1111 for nonnegative coefficient, otherwise 0000. Above threshold the residual is 0000; no general model conclusion follows. Unknown states are ????. The negative total null sum forces model failure where residual NEC holds. Closed $\widehat\rho\ge1.9$, $2\widehat\rho-\widehat N\ge3$, $p\le0$ imply DEC, positive tail density excludes SEC. Mirror density $p$ becomes negative, pressures $(\rho,-p,-p)$ give SEC sum $\rho-p$. For the canonical realization extend the positive angular derivative, not the primitive, periodically; $\sqrt{\widehat N/(1-\xi)}\ge.001$. Use potential $-V$ in the wall, $\Phi=\phi/\sqrt{8\pi G_N}$ and physical potential $V/(8\pi G_N)$ in cosmology. No common preassigned potential is implied.

**Remaining joint tests.** Zero $Y$ is assigned zero variation; a vanishing coefficient gives no active length. Static flat has $A=0,F=1$. De Sitter has $A=h^2\max(12|\alpha|,3|\beta|)$ and $F=1-Ch^2$; the cylinder has $A=a^{-2}\max(6|\alpha|,2|\beta|)$ and $F=1-2d_s$. These can pass with small products but give no negative line. The short cut has $9/4,1/4$ and zero variation but finite ends; cubic has unbounded amplitude and undefined ratios, $\inf F=1$. The zero-pair controls have no active scale. General powers have the extrema at the two endpoints of their affine products and variation $4\nu_b h\sqrt{|\alpha|}/(3\sqrt3),2\nu_b^2h^2|\alpha|$. The zero-sum examples give $(A,\inf F,D_2)=(3,0,2),(8/3,-8/9,1)$. Large strict powers fail at sufficiently large rate; the additional fixed WEC powers fail amplitude. All non-power fixed-law bounces tested fail both cuts. In speed order original, .12 and .15, $A$ is $\lambda_b$ times a value in $(2.4929,2.493)$, $2.489523609375$, $2.4842169$ respectively; $\inf F=1-\lambda_b(4L_b+2E_b)$, with factors $1.753125,1.751371875,1.77436$. The first three have $D_1^2>.32\lambda_b$ and $D_2>1.16\lambda_b$. For III $D_1^2>.31957$, $D_2>1.14429$ in both cases, with first-pair $\inf F=-.76232$. A08a.30 costs $5.3946$, $-1.886\le\inf F<-1.645$, $D_1^2>.227$, $D_2>.746$. These are ratios of global suprema, not pointwise quotients at zeros; first- and second-order ratios on the other scale multiply by $|\beta/\alpha|^{j/2}$ when both are active. The signed flat small case instead has $A\le.003,\inf F\ge.9985$ and larger-length diagnostics at most $4\sqrt{.001}/(3\sqrt3),.002$. The signed round bounds follow from the center lower denominator and conformal derivative bounds 57,300. Both exceptions require a changed split.

## 5. Primary-text ledger

I inspected the equations and hypotheses in the linked texts, not just abstracts. Numbers 1–21 match v6; 22–25 are comparisons for this report. Pages are PDF numbers for preprints and printed pages for journal scans.

1. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2) — pp. 2, 4, 15–16, 20 (1.1), Thm 1.6(i) and next paragraph, (4.5), Lemma 4.2(2) (4.7), proof before (5.4). The printed finite synthetic dimension above spacetime dimension lacks the weighted-completeness premise used by the conformal argument; the next paragraph itself discusses removal. At five it costs both $\int f\,d\ell$ tails. Do not borrow this step.
2. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1) — pp. 14–15 (25)–(26) and next contraction. Horizon entropy expansion, positive action derivative and matter NEC, not a two-ended flat chart theorem.
3. [Burwig–Easson](https://arxiv.org/pdf/2605.18965v2) — pp. 4–5 (2.6), Thm 1 (3.4)–(3.5). Positive $C^2$ flat/open FRW, complete slices, two affine tails, **total** integral, retaining the $H/a$ boundary term. Joint lower limit differs from assuming existence of independent-endpoint limits.
4. [Zhang–Zhou](https://arxiv.org/pdf/2608.29556v4) — p. 11 §VI Thm 1(i)–(ii). Smooth Bianchi I, complete generator, convergence along it and at least one transverse direction in the momentum kernel at every time. Isotropy after I supplies both.
5. [Leblond–Marolf–Myers](https://arxiv.org/pdf/hep-th/0202094v3) — p. 16 §5.2 Fig. 6. Square versus tall spherical diagrams, not residual focusing.
6. [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021v2) — p. 11 Cor. 1. Global hyperbolicity, compact Cauchy surface, null completeness, geometric convergence and genericity. The cosine fails genericity.
7. [Galloway–Solis](https://arxiv.org/pdf/gr-qc/0703131v1) — p. 3 Thm 1.2. Globally hyperbolic asymptotically de Sitter four-dimensional vacuum with positive cosmological constant and line joining conformal infinities; **open subset** containing a Cauchy surface.
8. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1) — p. 6 Thm 1. Connected geodesically complete zero-null-curvature base and bounded logarithm of class $C^2$; the geometric sign after rescaling is not automatic here. Full strip only for the proposed de Sitter comparison.
9. [Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2) — p. 2 (4) and next paragraph. Sign reversal of slice curvature and potential, not a proof for local quantum coefficients.
10. [Pujolàs](https://arxiv.org/pdf/0809.0005v2) — pp. 10, 15, 17 (10), (21)–(22), (24)–(25), note 6. AdS slices, interval-dependent Casimir term, no curvature-square counterterm there. Boundary data are not fixed in v6.
11. [Nakayama](https://arxiv.org/pdf/1211.4628v1) — pp. 4–5, counterterm paragraph and (16)–(18). Spatial flow after removing the derivative anomaly. No allegation about (15).
12. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3) — pp. 9–11 (3.2), (3.4)–(3.9), following paragraph. Traceless state contribution, negative Euler sign, Majorana fields and finite freedom in the wave term.
13. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4) — pp. 7–8 (2.6)–(2.11), (2.13)–(2.16) and following text. Dirac counts, $-18$ point splitting/zeta versus $+12$ dimensional, Euclidean finite term. The vacuum value of their integration constant is their counterterm parameter divided by two, not a universal zero.
14. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1) — p. 9 (2.13a,b), p. 12 (3.2a–d), pp. 14–16 (4.1)–(4.6b) and next paragraph. Same first, opposite third with compensating plus, $+12$, specified closed conformal vacuum plus separate radiation. $\beta=8\pi G_N\beta_q$; their constant expansion parameter is our $h$. Divergent root discarded. M1 substitutes classical derivatives.
15. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1) — pp. 7, 11, 13–16 (2.3)–(2.6), (2.10)–(2.13), (3.5)–(3.15). Expandable branches, radiation including closed vacuum offset; (3.8) divides by nonzero speed. (3.12)–(3.13) give a negative forcing sign versus the positive one printed in (3.14). No inference about journal wording.
16. [Graham–Olum](https://arxiv.org/pdf/0705.3193v2) — pp. 2–3 Condition 1 and scale qualification. Self-consistent semiclassical geometry well below Planck curvature, not just a conserved split.
17. [Santos et al.](https://arxiv.org/pdf/0708.0411v2) — pp. 2–3 (6)–(8), (15a). Jordan-frame Hessian and separate inequalities, opposite displayed flat scalar sign. I does not assume the separate sign.
18. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) — p. 3730 §§V–VI. Perturbative constraints for small corrections; vacuum reasoning explicitly qualified for matter.
19. [Simon 1991](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) — pp. 3313–14 (18)–(24), (26)–(29) and following discussion. Linearized flat vacuum at first order, cosmological constant caveat; not general curved-background stability.
20. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) — pp. 1954–55 (1)–(10), 1957–58 (30)–(39). In (9) the bracket is $2H\dot U-YU$, the final square $X^2$. Thus only there identify $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. Unreduced (10) has $h^2=1/\beta$ at zero source, while perturbative matterless (32)–(38) has $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ at first order. The cosine in (31) is not the hyperbolic cosine of (38).
21. [Anderson I erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) — p. 2695 lower notice (3.3), second paragraph following it, publisher image SHA-256 `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`. Start at the beginning of the universe. Only the time-symmetric bounce ACS has finite probability, with **his** $\beta/\alpha>3$. Not ANEC; main conventions unchecked.
22. [Easson v2](https://arxiv.org/pdf/2604.27103v2) — §II (2)–(4), Appendix B.4 PDF pp. 13–14 (B20)–(B30). The closed quadratic toy chooses $\dot\phi=H$ at (B25), reversing through zero. Differentiating (B30) gives $-3/a_b^2$ at the bounce, unlike §5.3. This is ordinary Einstein scalar matter, not a residual or a construction of the transferred source.
23. [Kontou–Meda v1](https://arxiv.org/pdf/2612.37425v1) — pp. 15–16 (69a),(79), p. 19 Prop. 3.1 (90)–(96), pp. 21–22 (111)–(119). On auxiliary closed $C^4$ FLRW for a sufficiently regular homogeneous isotropic massless conformal scalar state, $I=-H^{(1)}$, same third, $\alpha=8\pi G_N\gamma$, $\beta=G_N/(360\pi)$, $C_r=8\pi G_N C_\omega$. Zero $\gamma$ is tuned. The modes (119) set the reference. Prop. 3.5 pp. 27–28 (139)–(150) has $\beta X=1$, $F=-1$. Prop. 5.1 and Thm 5.2 pp. 37–40 (186)–(210) use the upper branch; the stellar result requires $0<960\pi^2 C_\omega<1$, $L_+\le\chi_0$, starting on the initial slice with conformal momentum one. A future half-line is not a two-sided state theorem.
24. [Barvinsky–Deffayet–Kamenshchik](https://arxiv.org/pdf/0801.2063) — p. 5 (3.1)–(3.4). Their $B/2=\beta$ gives the same quadratic after subtracting $B/2$ from their radiation constant. The displayed solution takes the lower branch, unlike [23]. No state identification.
25. [Starobinsky 1981](http://jetpletters.ru/ps/1520/article_23236.pdf) — English pp. 438–441 (1)–(2), scales on 439, (6)–(7) and zero on 441. Opposite signature, photon $k_2=62,k_3=-18$. With $H_S^{-2}=G_N k_2/(360\pi)$ and $-M_S^{-2}=G_N k_3/(360\pi)$ and reversing scalar and mixed Ricci signs, our flat $R-2R^0{}_0=6H^2$ gives $F$ in the local second-time-derivative factor. The perturbation equation also has nonlocal pieces. This is not the missing 1980 text.

**S11b.2a–e.** On a unit cylinder the literal [20] (3)–(5) give $tt$ entries $-18,-6,3$, hence a coefficient $-2$ for $\beta_S$ after dividing (6)–(7) by three versus $-6$ in (9). Both [20] (4) and [15] (2.4) print one final contraction, leaving $R_{ab}R^{ab}-2\Box R$ in the trace. The true variation ratio follows from Weyl square minus Euler. In conformal flatness subtracting a third of the first tensor from the printed second leaves $R^{cd}R_{cadb}=-H^{(3)}_{ab}+g_{ab}R^2/12$ by commuting derivatives of the Schouten tensor. Its mixed time divergence is $(R^2/12)^{\displaystyle\cdot}$, e.g. 72 at $H=t=1,k=0$. Independently, varying the cylinder action density $36n$ with respect to $g^{tt}=-1/n^2$ gives $+18$ at unit lapse, not the expanded first tensor's $-18$. I read $n^3$ under the mixed lapse term in (39); squaring the proper acceleration requires $n^4$. Their difference in that bracket is $-2a\dot a\ddot a\dot n(n-1)/n^4$. On pulling back by $t\mapsto t+s_g f_g(t)$ with compactly supported $f_g$, the integral begins at $s_g^2\int(a\dot a\ddot a)^{\displaystyle\cdot}(f_g')^2dt$, strictly positive for $a=\cosh t$ and nonzero test. These are scan checks ([15] `ccde53248f8e`, [20] `c57d14a515a0`), not corrections to authoritative editions or claims about implementations. Keep the restricted (9) comparison.

**Unchecked and held.** Publisher and Harvest requests did not yield the equations for [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [Anderson II](https://doi.org/10.1103/PhysRevD.29.615) or [journal Parker–Simon](https://doi.org/10.1103/PhysRevD.47.1339) (401/403). [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) yielded HTML rather than the equations. No priority conclusion, inferred journal correction or release approval.

## 6. Public evidence and replay boundary

I compared the [recursive public tree](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/224102343a2c39b59572ab8c65d300fd08bbb081?recursive=1) at `224102343a2c39b59572ab8c65d300fd08bbb081` (untruncated) with Git blob IDs calculated from the exported bytes. All 99 files of the eight principal projects and 27 of the three comparison projects matched. I also fetched the public pinned [target](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean), [solution](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) and [records](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/receipts.json) directly. I checked each `SHA256SUMS`, receipt digest map and listed target/solution binding, exit zero and accepted status. These are static input and record comparisons only. SHA-256 prefixes:

| Export | Challenge / Main | Plain / paranoid |
|---|---|---|
| A09b · [target](../proofs/anec-frw-rigidity-kernels/Challenge.lean) [solution](../proofs/anec-frw-rigidity-kernels/src/Main.lean) [records](../proofs/anec-frw-rigidity-kernels/receipts.json) | `7073ea57295c` / `163415add80a` | 150 / 152 |
| A08a amplitude · [target](../proofs/anec-small-curvature/Challenge.lean) [solution](../proofs/anec-small-curvature/src/Main.lean) [records](../proofs/anec-small-curvature/receipts.json) | `3d5bbc73cff9` / `f66adb512774` | 79 / 91 |
| A08a coupling · [target](../proofs/anec-effective-coupling/Challenge.lean) [solution](../proofs/anec-effective-coupling/src/Main.lean) [records](../proofs/anec-effective-coupling/receipts.json) | `1407629e2791` / `c8a4109196d2` | 57 / 58, 60 |
| A07d · [target](../proofs/anec-m2-gh-6/Challenge.lean) [solution](../proofs/anec-m2-gh-6/src/Main.lean) [records](../proofs/anec-m2-gh-6/receipts.json) | `33f2db47a6c6` / `42e3159deaa4` | 146 / 148 |
| A07j · [target](../proofs/anec-m2-gh-7/Challenge.lean) [solution](../proofs/anec-m2-gh-7/src/Main.lean) [records](../proofs/anec-m2-gh-7/receipts.json) | `2df5523797ad` / `d695ff73807c` | 160 / 167 |
| A03 closed · [target](../proofs/anec-effective-coupling-wide/Challenge.lean) [solution](../proofs/anec-effective-coupling-wide/src/Main.lean) [records](../proofs/anec-effective-coupling-wide/receipts.json) | `27848f7b387b` / `8afe4e9689c0` | 120 / 121 |
| A03 wall · [target](../proofs/anec-effective-coupling-static-wide/Challenge.lean) [solution](../proofs/anec-effective-coupling-static-wide/src/Main.lean) [records](../proofs/anec-effective-coupling-static-wide/receipts.json) | `94eebbe78717` / `b9125fd73d71` | 123 / 128 |
| A03f · [target](../proofs/anec-effective-coupling-wide2/Challenge.lean) [solution](../proofs/anec-effective-coupling-wide2/src/Main.lean) [records](../proofs/anec-effective-coupling-wide2/receipts.json) | `0af3d1e8e98b` / `4f6b9ac3bd18` | 155 / 161 |
| A01 · [target](../proofs/anec-m2-iff/Challenge.lean) [solution](../proofs/anec-m2-iff/src/Main.lean) [records](../proofs/anec-m2-iff/receipts.json) | `1f907fa76d7d` / `1300d3f3b9ee` | 67 / 71 |
| A02 · [target](../proofs/anec-wgh-full/Challenge.lean) [solution](../proofs/anec-wgh-full/src/Main.lean) [records](../proofs/anec-wgh-full/receipts.json) | `7076a5525346` / `af321310a20b` | 139 / 140 |
| A04 · [target](../proofs/anec-m2gh-u3-all/Challenge.lean) [solution](../proofs/anec-m2gh-u3-all/src/Main.lean) [records](../proofs/anec-m2gh-u3-all/receipts.json) | `3d671fc39b2e` / `ce1d5144b7db` | 141 / 142 |

* The manuscript's entire Lean fence including terminal LF hashes to `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`. Main `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6` has identical definitions and theorem type (target 10–29 and 38–61; solution 73, 428, 478, 578). The target hole is not a proof. I uses whole-real pointwise derivative chains with both signs conditional on $Y>0$; II independently quantifies $x>0$ and the flat jets, unconditional derivative identities, then global signs for `Antitone` and equality to the value at zero implying zero rate. No geometric reduction, endpoint theorem, state, calibration, extension or optimization in that conjunction.
* A08a target lines 291–305 versus 270–285: clauses 2 and 4 include a smooth positive chart, split, component equation and complete **nonzero** null generator, not the additional achronality and integrability of `MC`. Effective clause 5 is not unrestricted metric staticity. A07d 49–72 and A07j 62–95 give interior jets and both limits, not spacetime end control or inclusive thresholds. The shifted sufficient product is strict with both bounds.
* A03 target lines 48–64, 103–134, 158–237, 246–262 and roots: smooth Lorentzian chart on four real coordinates, timelike time gradient, smooth symmetric conserved split, all component equations, a single smooth positive conformal pullback and pointwise Schouten remainder. All-real affine domain, nowhere-zero tangent, absolutely continuous timelike-a.e. competitors and **total** integrability. The closed roots negate WEC with both positivity tests, WEC with $F>0$, NEC with $F>0$; wall roots negate NEC with both or just $F>0$. No DEC, full extension or scalar claim. Compare `hemi`/`gamH` 4475/5647, `adsm`/`gamA` 3066/3882, and even powers at 6167/6850/7507. A03f uses `W2PaDefs` and `W2PbDefs` line 15, 603-line Main, witnesses at 285/352/425/492 and 27 reachable imported local Lemmas modules. Internal read-only status shows failed attempt 177 but accepted 155/161 bound to this split Main; no successful split submission trail in that record.
* A01 first conjunct is the unrestricted chart NEC biconditional. A02 has Cauchy chart time and arbitrary positive amplitude cap for negative first coefficient and $\beta>3|\alpha|/4$, no derivative test. A04 in the doubly negative quadrant has three negations, including a nonnegative cosmological residual, not an arbitrary prescribed source.

[Toolchain](../proofs/anec-frw-rigidity-kernels/lean-toolchain) Lean `v4.35.0`, both implicit options false; [comparator](../proofs/anec-frw-rigidity-kernels/comparator.json) Challenge versus Main, named root `FRWRigid.frw_rigidity_kernels`, nanoda enabled and only `Classical.choice`, `Quot.sound`, `propext`. Plain reports nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. The [manifest](../proofs/anec-frw-rigidity-kernels/lake-manifest.json) bytes vary by package but all eleven resolved package lists agree. Mathlib `inputRev` is `v4.35.0`; [Lake](../proofs/anec-frw-rigidity-kernels/lakefile.toml) requests the resolved hash, also the export HEAD. The read-only A09b status tails retain the stale-manifest warning in both modes. Preserve it, do not silently re-resolve. Pins:

- mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`
- plausible `dfa4f38190d07c37e315953e08b90fe2d95b3c24`
- LeanSearchClient `d6b4c7be5be75ec4917c873ac50c756dc1436372`
- importGraph `a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93`
- proofwidgets `df72b022e558978a1c50264cfc4d7fec86fa8e04`
- aesop `4a174c490d8707121c4a9290800489f105d85e07`
- Qq `dce0ad79c486cb1fb504af04f953c3466b0c6db8`
- batteries `66e469188fe07963e5cf666c7d4433f45b8131c5`
- Cli `c24fe6078c630e89b489bffe59b3e20ac30d12c8`

**Order.** Internal read-only status for A09b reports the intact target, Dec 12 UTC creation 06:13:09, proved attempt 187 and the three-axiom audit at 06:13:37, finishes 150 at 06:14:28 and 152 at 06:16:59 (seconds truncated). These events are internal-only, not publicly replayable. [Target](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/Challenge.lean&per_page=12) and [solution](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/src/Main.lean&per_page=12) histories first show **joint** backfill at `8c403a4e258fbed3b7d139e198120925b7c16d23`, 09:11:40 UTC, after v1. The public record does not authenticate pre-proof freezing. [Paper path](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/frw-classification.md&per_page=12) and raw revisions checked in time order:

- [v1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/993b318494bd0dfc29cdbd22353eda5d8ad858e5/research/papers/frw-classification.md), 2026-12-12T07:22:02Z, `0be3e7357931d4e70cc8dffb57c80a6fb8630049373962185ca4db05137d4efc`
- [v2](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/frw-classification.md), 2026-12-12T19:14:16Z, `6e2bf00142abcdfe8bdb9d10dffb82f6674022f233f89b5da7017025d37d0f9d`
- [v3](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/cdb6fd77ed6a23814e88e94fb07870c5cbb66b49/research/papers/frw-classification.md), 2026-12-13T03:30:07Z, `e26a754dad898ee5a457a6cc0f75635c835955a495e1e7c36ce13d6f07e42f5c`
- [v4](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/4264879b2963b6be59b4219a0f1e0fce52c299a5/research/papers/frw-classification.md), 2026-12-28T13:31:27Z, `02662d37bf56c275dea2919b79b188998324523cc78ac09c6d0b800471c0c4e6`
- [v5](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/87e3f27df4623c8336a51146d569c2cf841acd93/research/papers/frw-classification.md), 2026-12-29T04:34:05Z, `ea87cbb8423f511c7ace5a01400b5aa4f08c4aa07c953941d793dd8b5f66e58b`

Reports 1–3 address v1, 4–5 v3, 6–7 v4 and 8–9 v5. No public v6 established. Historical compiler/dependency and checker bytes, full raw logs, complete ordered pre-export history and clean independent replay remain missing. I ran no proof job. The calculations below confer no Lean credit.

## 7. Request dispositions for this digest only

| ID | Disposition |
|---|---|
| R19v5M1 | Addressed: abstract and §3.3 identify intervening brackets, transfer contrast and endpoint masses. Not trace masses. |
| R19v5M2 | Addressed: [synthesis 463](frw-anec-classification.md#L463) and [482–487](frw-anec-classification.md#L482-L487) now locate lower proof, scaling and (24); [14] pages split correctly; public v4 link matches. |
| R19v5M3 | Addressed: original signed-model three-point proof rederived §4. |
| R19v5M4 | Addressed: $150$ and $30$ ppm for .12 and scaled .15; sufficient, not optima. |
| R19v5P1 | Addressed: 0000 off the origin and 1111 at the origin, not a state sign. |
| R19v5P2 | Addressed: abstract distinguishes zero and positive allowances; map points to §5.3. |
| R19v5P3 | Addressed: explicit compensation versus a real net-law change, full-action normalization and [14] page precision. |
| R19v5P4 | Addressed: both coordinate maps and public v4 plus v5, §6. |
| R19v5E1 | Pass: signed old law independent of the smallness restriction. |
| R19v5E2 | Pass: scaled and shifted sums, previous allowances fail in succession, analytic continuation only for specified transfers. See new P2. |
| R19v5E3 | Pass: band inequalities and strict rational III rechecked; method failure is not a no-go for other multipliers. |
| R19v5E4 | Pass: equality reversal, divided-difference majorants, field interval and nonuniform strict-slack limit. Add precedent P1. |
| R19v5E5 | Pass: whole-axis finite and divergent primitives, positive-first contraction, zero clip, converse, WEC seam and limits map. This supersedes the older request to leave the unbounded nonintegrable flat corner open. |
| R19a,a.1; R19b, M1/P1; R19c; R19d | Conditional vs global signs §3; two ordinary affine tails and direct splitting §4; geometric scope [1–11]; center distinction in abstract and §4 all addressed. |
| R19M2/P2; P3; M3/P4 | Paired regimes, scalar continuation, cuts and actual natural extensions §4. No chart-to-spacetime inference without proof. |
| R19v3M1/P1, M2, M3/P2, M4/P3, P4 | Full action, global and conditional premises, total WEC, three projects and two ranges, tensor match and fixed-source branch comparison addressed. |
| R19v4M1, M2/P1, M3/P2, M4 | Half-floor guards and A02 other diagnostic explicit; lower erratum checked; isolated reported rays and floors not a continuum or replay; normal versus auxiliary variables and both signs at zero distinct. |
| R19v4P3, P4, P4.1, E1 | Actual lists and Planck costs §2, signed and averaged tests §4, strict intervening and current comparisons §3. R16v4E1 addressed only in the shared signed application. |
| R1, R19e, S12b | Partial: static evidence §6 and runnable tensor reduction below. Missing history and independent replay held. |
| R8, R19f, S12a,c | HOLD. One physics agent only. Require a distinct correctness calculation on the identical digest, disposition of all holds, independent clean replay and independent human QFT-on-curved-spacetime review before submission. |
| R2; R3; R4; R5; R6 | Units/counts §2; joint test §4; actual domain cuts and extensions §4; residual versus field and tensor table §§3–4; full sphere §4. These decisions do not approve sibling papers. |
| R7, R9, S10a–e | Supporting scalar comparison only. Keep R23 as broader synthesis, P05 separate; not propulsion, a new QFT theorem or verified pipeline reproducibility. Map, units, open cases, signs, common key and numbered use sites checked. S10.1–10 correspond to R3, R7, R9, R1, S12, R2, S10d, S10e, S11, S10c. |
| R12a–e, M1/M1.1, P1–2; S03a–e,e.1 | Trace, rank, no differentiated witness, actual Ricci conversion, wall prior art and interval Casimir [9–14], scalar versus state; e replay held. S03.1–4 bounds/DEC/scheme checked. .5–6 mirror justified by SEC and boundary changes. .7 exact $q$ minima and sufficient inequalities, not recovery of search or optimality. A03i has limiting floor $u(9/5+57u/4)\to0$ and tail amplitude above $3/2$ in its notation; no replay of the whole separate continuation. |
| R14a,a.1,b,c; M1,M2,M2.1–3,P1–2; S08a–e | Full flat geodesic vs exponential, overlap, splitting; $9/11$ formal vs $9/7,144/73$ and later analytical bounds; translated means, clipped endpoint, method-only obstruction. R14v3M1–2/P1–3 and v4M1–3/E1/P4a–c/P5: chronology, strictness, optimization scope, shifted sign and masses checked. v4P1–3 weak signs, state transport and separate power optimization not imported. S08.6 historical hold. |
| R16a–f,P1–3 | Records not board audits; height, genericity, open subset and bounded log; global arcsine limit, both primitive ends, branch and radiation restrictions. No separate sibling approval. |
| R10a–d/S01a–d; R11a–c/S02a–d,d.1 | Only unrestricted chart biconditional, contraction and amplitude-only comparison used. No Nakayama error, curved maximum, alternate static cover, proper-map, pulse optimum, massive state or extra sign range imported. A02 §7.4 explicitly uses relative scalar-curvature ratios tending to one, not FRW $Y$. Replay held. |
| R13a–e,b.1/S04a–d; R15a–e/S05a–d,c.1–2; R17–18 | Isotropic open example has tuned $\Lambda=-3\beta/\alpha^2$, central scalar product six, outside free positive-second sign. No prescribed-source, series, stability, inextendibility or citation clearance transferred. No radial CAS, angular obstruction, density, axis, mode, plane-jet or endpoint-screen argument used; those requests stay with their papers. |
| S11a,a.1,b,b.1–4 | Primary comparisons §5; erratum checked, early originals and journal comparison held, restricted order and literal formula discrepancies separated from authorial intent. No half-ray imported as a complete-line state. |

## 8. Independent standalone calculation

I ran this block with assertions enabled in isolated Python eval. Equivalent command: `python3 -` with the block on stdin; standard library only. No evidence code or files are needed. The inputs are the polynomial data and thresholds of v6. The mixed tensor grid interpolates independent curvature variables through degree two and the Hessian jets through degree one, with both normal signs and formal coupling variables. The rescaled energy test uses $t$ locally for $\Psi^{-2/3}$, not cosmic time. Dyadic midpoint subdivision stops early only when every parent control passes; further children are convex combinations. The logarithm bound uses every cell. In the closed loop $X,Y,U$ are numerators over $q^2$, $N,\rho$ over $q^4$; `J` differentiates a numerator over $q^m$ with hyperbolic tangent removed and denominator raised one power. Signed coefficient norms weight distortion powers by $.001^j$; center samples supplement, not replace, the general calculation above.

The flat output columns are $P_{b,0}(1)$, multiplier, central temporal product, coupling infimum, **probes** for $D_1^2,D_2$, and normalized endpoint potential curvature. Closed output: $K,L/\pi,q(1)$, minimum center product. `probe` gives truncated normalized potential curvature and rounded scalar-count-weighted Planck value; `reduced sum` prints the **reduced null sum** $w_b$ at the III probe, not $\rho$. Rational comparisons are exact; decimals and Planck values in the output are display diagnostics only.

```python
from fractions import Fraction as Q
from math import comb,lcm,pi
from itertools import product
# Sparse polynomials in x, d. Rational coefficients throughout.
class P(dict):
 def __init__(self,p=0):
  if not isinstance(p,dict):p={(0,0):p}
  super().__init__((k,Q(v)) for k,v in p.items() if v)
 def __add__(a,b):
  c=dict(a)
  for k,v in P(b).items():c[k]=c.get(k,0)+v
  return P(c)
 __radd__=__add__
 def __neg__(a):return a*(-1)
 def __sub__(a,b):return a+(-b)
 def __rsub__(a,b):return -a+b
 def __mul__(a,b):
  c={}
  for (i,j),u in a.items():
   for (k,m),v in P(b).items():c[i+k,j+m]=c.get((i+k,j+m),0)+u*v
  return P(c)
 __rmul__=__mul__
 def __pow__(a,n):return P(1) if not n else a*a**(n-1)
 def __truediv__(a,b):return a*Q(1,b)
 def D(a):return P({(i-1,j):i*v for (i,j),v in a.items() if i})
 def val(a,s):return sum((v*s**i*d**j for (i,j),v in a.items()),P())
 def __call__(a,s):
  assert all(j==0 for i,j in a)
  return sum(v*s**i for (i,j),v in a.items())
 def norm(a,R=1):return sum(abs(v)*R**i*Q(1,1000)**j for (i,j),v in a.items())
x=P({(1,0):1});d=P({(0,1):1});e=1-x

def poly(a):return P({(i,0):b for i,b in enumerate(a)})
def divE(p):
 assert p(1)==0
 return poly([sum(v for (j,_),v in p.items() if j<=i) for i in range(max(j for j,_ in p))])
def controls(p):
 n=max(i for i,j in p);assert all(j==0 for i,j in p)
 return [sum((v*Q(comb(k,i),comb(n,i)) for (i,_),v in p.items() if i<=k),Q()) for k in range(n+1)]
# Midpoint subdivision, integer numerators with one shared denominator per depth.
def half(a):
 l=[];r=[]
 while a:
  l.append(a[0]*2**(len(a)-1));r.append(a[-1]*2**(len(a)-1));a=[u+v for u,v in zip(a,a[1:])]
 return l,r[::-1]
def positive(p,depth=6,strict=True):
 b=controls(p);den=lcm(*(v.denominator for v in b))
 def rec(a,k):
  if min(a)>=int(strict):return
  assert k,(min(a),depth)
  for child in half(a):rec(child,k-1)
 rec([int(v*den) for v in b],depth)
def logcap(p):
 a=[controls(p)]
 for i in range(6):
  a=[child for b in a for child in half(b)]
 return sum(max(0,max(b)) for b in a)/(64*2**(6*(len(a[0])-1)))
# Two independent sectional curvatures and two scalar Hessian entries.
for s,X,Y,HDU,DDU in product([-1,1],range(3),range(3),range(2),range(2)):
 U=Y+2*X;R=-6*s*U;B=-3*s*(X+Y);T=-s*(3*X+Y)
 rho=3*X-3*d*X**2+x*(3*Y*U-6*HDU)
 N=-2*Y*(1-2*x*U-2*d*X)+2*x*(DDU-HDU)
 for L,m,res in [(B,-6*DDU,s*rho),(T,-6*HDU,s*(rho-N))]:
  h1=2*m+12*(DDU+3*HDU)+Q(R*R,2)-2*R*L
  h3=L*L-Q(2*R*L,3)-Q(B*B+3*T*T,2)+Q(R*R,4)
  assert L-Q(R,2)-s*(x*h1/6+d*h3)==res
print('mixed tensor OK')
# Independent rescaled energy derivative, clearing the factor 2a_H.
for A,b,n,t in product((1,2),(-1,0,1,9),range(2),range(2)):
 p=n+6*A*d*d;du=d-p*x/3;dv=-3*x*d+2*b*x**3/(3*A)-x*t/A-Q(1,2*A)-2*p*d/3
 E=A*d*d-b*x**4/3+x*x*t+x
 assert E.D()*du+2*A*d*dv-2*p*x*x*t/3==x*n-4*p*E/3
M=Q(13091,5000);T=3*M/4
for lo,hi,s,j in [('2/3','.867','5/2','.004728'),('.867','.877','2.31','.00003045'),('.877','1','2.25','.002257')]:
 k=Q(lo)+(Q(hi)-Q(lo))*x;s=Q(s);Z=k*(M+Q('1e-6'))-(4*s-1-s*s)*((1+T)*k-T/2)/(3*s)
 p=s*(2*k-Z*(2*k-1));J=2*k*p-k*k-p*p/4-6*s*k*(M*k-Z)*(1-k)
 for u in (Z,M*k-Z,s*(2-Z)-Q('.536'),J-Q(j)):positive(u,4)
print('band joins OK',9*M/(4+3*M))
tests=iter([('.000256',8,150),('.000146',8,80),('.00005094',8,30),('.000003378',8,2),('.00000033406',8,'.2'),('.00001461',6,6),('.000000176',10,'.075')])
upper=iter(['39','2.61','.322'])
def flow(p,a,b):
 g=e*p;t=g.D();r=3*(x-b*x*x+a*(g*g-6*x*g-4*x*g*t))
 w=2*b*x-1+a*(6*g+6*x*t+2*g*t+4*x*(t*t+g*t.D()))
 assert not r.D()+3*w
 return g,t,w,r-g*w
P0=poly([1790,146,103,63,66,75])/1000
P1=P0-Q('.243')*x**20
P2=poly([1745,134,93,92,-35,181])/1000-Q('.210')*x**20
P3=poly([1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102])/10**6
P4=poly([1800,520,200,35,300,0,-955])/1000
for p,l in zip([P1,P2,P3],['.157','.102','.398']):
 j=logcap(divE(p-2))/2;print('negative log bound',round(float(j),7));assert j<Q(l)
assert logcap(divE(2-P2))/Q('1.745')<Q('.121')
positive(P2-Q('1.745'),6,False)
for p,a,b,scales in [(P0,Q(33,160),Q(297,640),['1','1000/1001']),(P1,Q(33,160)*Q('.999'),Q(297,640)*Q('.999'),['1']),(P2,Q('.20632'),Q('.47454'),['1','40000/40001','80000/80003','10000000/10000383']),(P3,Q('.20431'),Q('.47254'),['1']),(P3,Q('.20430778'),Q('.47253815'),['1']),(P4,Q('.999')/Q('4.5'),Q('.999'),['1']),(P4,Q('.999')/Q('6.17'),Q('.999'),['1'])]:
 for scale in map(Q,scales):
  A=a*scale;B=b*scale;g,t,w,V=flow(p,A,B);C=3*B*g(0);S=6*A*(g+2*x)
  for q in [p-Q('1.5'),-1-t,3+t,w,V]:positive(q,10)
  if p==P0:
   z=Q('.87');positive(-S.D().D()-scale/10)
   assert Q('2.4929')<S(z)/scale and (S(z)+5*S.D()(z)**2/scale)/scale<Q('2.493')
  if p==P1 or p==P2:positive(C-S);positive(V-1)
  if p==P2 and scale==1:positive(w-Q('.00003837487'),8)
  if p==P3:
   positive(V-Q('1.58'));positive(p-Q('1.749'));positive(-t-Q('1.600'));positive(t+Q('2.321'))
   if A==Q('.20431'):
    positive(Q('2.4798')-S);positive(w-Q('.00000243'));assert S(Q('.878'))>Q('2.47977595')>C
   else:
    positive(Q('2.47974949')-S,10);positive(w-Q('3.86e-8'),10);assert C<Q('2.47975')
  if p==P4:
   for h in (p-Q('1.8'),-t-Q('1.28'),V-Q('.003')):positive(h,6,False)
   positive(t+Q('2.34'));positive(C-S-Q('2.63'));positive(w-Q('.01980720' if A>Q('.2') else '.00129539'))
  if p(1)==2:
   margin,D,allow=next(tests);positive(2*p*w-Q(margin),D)
   assert Q(3,4)*Q(margin)*(Q(3,5) if p==P3 else Q(4,5))>Q(allow)/10**6
  if p==P2 and scale!=1:
   z=Q(662583,2**20);assert 3*p(z)*w(z)/2<Q(next(upper))/10**6
   if scale==Q(10**7,10000383):
    z=Q(678486463,2**30);v=2*z*g(z)/w(z)*(V.D().D()(z)+V.D()(z)*(1/z+t(z)/g(z)-w.D()(z)/w(z))/2)
    assert -5987302<v<-5987301
  z=Q(1,4);print(p(1),scale,*(round(float(v),9) for v in (C,1-4*A-2*B,A*(g(z)*t(z)/g(0))**2,-2*A*g(0)*t(0),p(1)*(3-p(1)))))
assert flow(P4,Q('.995')*8/49,Q('.995'))[2](Q('.446'))<Q('-.000911')
l=1+d*x*x
X=(1-x)*(1+5*d*x*x)**2+x*l*l;Y=4*d*x*x*l*(6*x-5);U=Y+2*X
J=x*l*l*U.D();num=4*x*(1-x)*J.D()+(2-4*x)*J
Z=P({(i-2,j-1):v for (i,j),v in num.items()});assert all(min(k)>=0 for k in Z)
D=l*l*(1+5*d*x*e);assert Z==24*x*((14-16*x)*D+4*x*e*D.D())
T=l*(6*x-5);Ta=-2*U*T-Z/4;Tb=-2*X*T
assert Ta.val(0)==P(20) and Tb.val(0)==P(10)
assert Ta.val(1)==(8-12*d)*(1+d)**2 and Tb.val(1)==-2*(1+d)**3
assert Z.val(Q(5,6))==Q(40,3)*(1+Q(25,36)*d)**3
D4=lambda p:l*p.D()-4*l.D()*p
HDU=-2*x*e*l*(1+5*d*x*x)*U.D()
print('norm',*(round(float(z.norm()),7) for z in (D4(T)-6,D4(Ta),D4(Tb),X,Y,U,Z,HDU)))
print('norm2',*(round(float(z.norm(2)),7) for z in (X,U,Z)))
m=Q('1e-6');a=Q('.996');Perr=17*((1+2*m*(X.norm(2)+U.norm(2)))/a**3-1)+m*Z.norm(2)/(4*a**4)
b=Q('.22')/Q('5.78');c=b+b*b
B0=Q('.004')+b/4;B1=Q('.004')*(1+Q('.002'))+b+c/4;t=Q('.006')+b/2
print('convexity',*(round(float(z),7) for z in (Perr,B0,B1,t,2*((1-t)*(1-B0)-B1),2*Q('1.001')**2*((1+t)*(1+B0)+B1))))
# Alternative curvature test using conservation at z=0 (x=1-z^2).
# r_z = -3 z (1+5 d x^2) N/(x l); V=r-N/2 in h=1 units.
for L in [Q('5.78'),Q('6.22')]:
 for u in [Q('.1'),Q('.001'),Q('.00001')]:
  D=Q('.001');m=1+D;K=8*D*m**4*u;K2=K*(-2-8*D/m+L/u)
  assert (-3*(1+5*D)*K/m-K2)/(K/m**2)==-m*m*(1+4*D/m+L/u)
rows=[(680,[-820,485,-446,289,-129],[(2631,10,4799),(1813,14,5092)]),
 (760,[-558,223,-195,109,-57],[(2229,14,8527),(1517,20,7070)]),
 (821,[-388,101,-88,38,-24],[(1759,20,8111),(1238,28,5996)]),
 (616,[-1080,868,-980,1035,-1008,669,-235],[(3282,7,3653),(2609,Q('8.5'),3627)]),
 (615,[-1069,817,-890,898,-850,550,-194],[(2674,Q('8.5'),5570),(2212,10,6018)])]
for i,(K,coeff,pairs) in enumerate(rows):
 q=poly([1000]+coeff);h=q-2*e*q.D();s=q*q
 assert max(controls(q.D()))<0 and q(1)>=100
 length=sum(v*Q(comb(2*j,j),4**j*K) for (j,_),v in q.items());assert length<1
 X=x*h*h+e*s*s/K**2;Y=e*(h*q+2*x*(h.D()*q-h*q.D()))-e*s*s/K**2;U=2*X+Y
 J=lambda p,m:2*e*(q*p.D()-m*q.D()*p)
 m=Y(0)/s(0);jy=J(Y,2);du=J(U,2);ddu=e*du*q+x*J(du,3);Ht=x*h*du
 n=3*(X+Y);t=3*X+Y
 lo,up,Xc,Rc,Ac,dl,d1,d2=map(Q,('.0065','.04','1.20','.77','2.1','1.8','.24','.15') if i<3 else ('.01','.09','1.3','1.20','2.3','2','.30','.37'))
 Fp=[];Gs=[];Qp=e*q**8
 for unit,ratio,floor in pairs:
  a=Q(unit,10**5);b=a*ratio;F=s+2*a*U-2*b*X
  rho=3*X*s-3*b*X*X-a*(3*Y*U-6*Ht);N=-2*Y*F-2*a*(ddu-Ht);P0c=divE(N)
  for p in (m*s-Y,m*s+Y,F-lo*s,Xc*s-2*b*X,U,Rc*s-6*a*U,n,t,Ac*s-b*n,Ac*s-b*t,P0c-s*s/10**6,rho-Q('1.9')*s*s,2*rho-N-3*s*s,rho-N):positive(p,3,False)
  z=Q('.27');assert F(z)<up*s(z) and 2*b*X(z)>(Q('1.06') if i<3 else Q('1.22'))*s(z)
  z=Q('.16');assert b*n(0)>dl*s(0) and a*z*jy(z)**2>(d1*m*q(z)**3)**2 and a*abs(jy(0))>d2*m*q(0)**3
  G=3*K**4*P0c/4;Gs.append(G);Fp.append(G/b);positive(10**6*G/b-floor*Qp,7)
  z={8527:Q(117,1024),8111:Q(83,1024)}.get(floor,0)
  assert 10**6*G(z)<(floor+1)*b*Qp(z) and G(0)<Q('.004358')*Qp(0)
  positive(10**9*G-804467*Qp,3)
  z=[0,Q(2113,20000),Q(203331,2500000),0,0][i];assert 10**9*G(z)<2853625*Qp(z)
  if i!=1:
   z=Q(83,1024) if i==2 else 0;assert 10**6*G(z)<8876*b*Qp(z)
 if i==1:
  z=Q(2113,20000);k=Q('.7381');f0,f1=Fp;f=(1-k)*f0+k*f1
  positive(10**6*f-8875*Qp,7)
  assert f0(0)>f1(0) and f0(z)<f1(z) and all(10**6*f(w)<8876*Qp(w) for w in (0,z))
 if i==2:positive(10**9*Gs[0]-2853624*Qp,12)
 if i==3:assert 10**9*Gs[1](0)<804468*Qp(0)
 print(K,length,q(1),min(120*u*(r-2)/K**2 for u,r,_ in [(Q(v),w,j) for v,w,j in pairs]))
for K,q1,u,g in [(680,-820,Q(2044287,98150000),6),(616,-1080,Q('.03282'),10)]:
 H2=360*pi*u/g;print('Planck',round(H2,6),round(6*H2*(1-2*q1/1000+(1000/K)**2),6))
# Further point tests; the units of the last column are n_s times Planck units.
for p,A,B,j in [(P2,Q('.20632')*10**7/10000383,Q('.47454')*10**7/10000383,678486463),(P3,Q('.20430778'),Q('.47253815'),877907208)]:
 g,t,w,V=flow(p,A,B);z=Q(j,2**30)
 v=2*z*g(z)/w(z)*(V.D().D()(z)+V.D()(z)*(1/z+t(z)/g(z)-w.D()(z)/w(z))/2)
 print('probe',int(v),round(360*pi*B*float(v)))
 if p==P3:
  print(float(6*A*(g(Q('.878'))+2*Q('.878'))));print('reduced sum',float(w(z)))
# Further sufficient transfer on A08a.30.
for A in (Q('.999')/Q('4.5'),Q('.999')/Q('6.17')):
 g,t,w,V=flow(P4,A,Q('.999'));print('endpoint',w(1))
ratio=Q('1.9');ex=4/ratio-2;print('power correction',ex,(2*(3-ratio)/(ratio*(1+ex))-1)/3)
p=P4;U4=divE(p-p(1));m4=logcap(U4)/2;print('A08a.30',m4<Q(1,2),round(float(m4),7))
print('III exact interval',-22840383<v<-22840382)
for p in (P1,P2,P3):positive(flow(p,1,0)[2]+1,6)
# Extra tests for the new probes, field matching, and the two WEC seams.
assert -22840383<v<-22840382
assert m4<Q(1,2) and Q(3,4)*Q('1.8')*Q('.00129539')>Q('.001')
for m0,b0 in [(2,Q('0.25')),(Q('1.5'),Q(2,9))]:
 for c0 in ([0,Q(9,4)] if m0==2 else [Q(9,4),Q(9,2)]):
  u=flow(P(m0),b0,c0*b0)[2]
  assert u(0)==0 and u(1)>=0 and c0*b0<=1
for ns,nv,vv,expected in [(28,1,12,(40,90)),(82,1,-18,(64,144)),(354868,13411,12,(515800,1186350)),(1066678,13411,-18,(825280,1898160))]:
 pair=(ns+vv*nv,ns+62*nv)
 assert pair==expected
 print('match',pair,Q(pair[1],pair[0]))
```

Observed output:

```text
mixed tensor OK
band joins OK 117819/59273
negative log bound 0.1567101
negative log bound 0.1018377
negative log bound 0.3974138
2243/1000 1 2.492015625 -0.753125 0.341004643 1.2138885 1.697951
2243/1000 1000/1001 2.489526099 -0.751373626 0.340663979 1.212675824 1.697951
2 1 2.489523609 -0.751371875 0.340663639 1.212674611 2.0
2 1 2.4842169 -0.77436 0.325497893 1.160011505 2.0
2 40000/40001 2.484154796 -0.774315642 0.325489756 1.159982505 2.0
2 80000/80003 2.484123745 -0.774293464 0.325485687 1.159968006 2.0
2 10000000/10000383 2.484121758 -0.774292045 0.325485427 1.159967078 2.0
2 1 2.479759026 -0.76232 0.319581057 1.144303798 2.0
2 1 2.479749318 -0.76230742 0.319577585 1.144291364 2.0
19/10 1 5.3946 -1.886 0.312259884 1.022976 2.09
19/10 1 5.3946 -1.645649919 0.227742217 0.746092707 2.09
norm 0.05406 307.8176719 13.0813032 1.018049 0.044044 2.008054 727.8983698 0.0964853
norm2 1.105168 2.065248 2277.1272346
convexity 0.2063305 0.0135156 0.051948 0.0250311 1.8196871 2.1860316
680 174023/174080 379 7893/1445
760 194423/194560 522 20061/3610
821 52535/52544 639 3799440/674041
616 1261335/1261568 269 123075/23716
615 628277/629760 262 139048/25215
Planck 3.926022 113.131369
Planck 3.711855 129.069015
probe -5987301 -3213214534
probe -22840382 -12206541210
2.479749009126711
reduced sum 4.875841567829646e-08
endpoint 20911/12500
endpoint 459731/308500
power correction 2/19 1/63
A08a.30 True 0.4339999
III exact interval True
match (40, 90) 9/4
match (64, 144) 9/4
match (515800, 1186350) 23727/10316
match (825280, 1898160) 23727/10316
```
