# Negative achronal null averages with positive effective coupling in a conformal-anomaly model

Version 12 · Track A · R12

## Abstract

A positive coefficient of null Ricci curvature does not suffice for the achronal averaged null energy condition (ANEC) in the four-dimensional, unreduced local law $G=S_{\rm cl}-(\alpha/6)H^{(1)}-\beta H^{(3)}$. For $\alpha<0$ and $10\le r=\beta/|\alpha|\le28$ we give three closed Friedmann–Robertson–Walker (FRW) profiles with a strictly negative, absolutely convergent **total** integral on a complete achronal null geodesic. The chart is an incomplete open hemisphere; the line remains achronal on the geodesically complete, globally hyperbolic full sphere. The conserved residual $S_{\rm cl}$ obeys dominant energy and admits a reconstructed canonical scalar. Positivity refers to the restricted Schouten form $P=\mu g+d\,w\otimes w$ and the coefficients $f=1-\alpha R/3>F=f-4\beta\mu>0$, not to a measured Newton constant.

On these three profiles $0.006575\le\inf F<0.040$, $1.069<\sup 2\beta(H^2+a^{-2})\le1.20$, the joint curvature amplitude exceeds $1.8$, and $\beta\|\ddot Y\|_\infty/\|Y\|_\infty>3.86$ for $Y=\dot H-a^{-2}$. Twelve real conformal scalars and one Maxwell vector in the $-18$ prescription give a trace match at $r=37/3$ with inverse time scale $c\ell_P\simeq1.9814$ and $R(0)\ell_P^2\simeq113$. Two further profiles cover $[7,10]$. A varying-profile, computer-assisted construction covers $r\ge28$ with $r\inf F\to9/10$ but normalized first and second rates on the $\sqrt\beta$ scale above $2.135$ and $5.869$ respectively. In contrast, $F\ge1/2$ and global residual null energy force de Sitter for all-time full round models with a null line, $\alpha<0$ and $\beta>2|\alpha|$.

On the five finite interpolated families the largest additional radiation fraction compatible with residual dominant energy is about $0.887534\%$ of $\beta$. A smooth unforced homogeneous canonical scalar can approach but not attain it **allowing the potential to vary**. The enlarged model term first obeys null energy at a much larger fraction, between $47.2\%$ and $64.2\%$. Separately, with no added radiation and a fixed Maxwell assignment, changing the rate on one shape at $r=10$ reverses the **residual-plus-field** average, not the Einstein average. This keeps the effective coefficients fixed, not necessarily the reconstructed potential; it is not a state change in one matter theory.

On the explicit rate segment the gravity-only multiplier exceeds $.515$. The unweighted matter sign changes while the inverse and inverse-square weighted integrals stay negative. With the entire Euler term assigned to the field, some finite nonnegative radiation transfer gives field dominant energy exactly for constant field box coefficient $a_q\le\beta$ on the five-shape convex hull (including the extra shape 667) and $a_q\ge\beta$ on the varying family. No matched transfer gives both field and residual null energy: on the hull the field needs more than $.10546759\beta$ and its load must exceed the residual's separately feasible load by more than $.02446278/c^2$.

Near each strict unloaded solution on the five recipes and the interiors of the two 667 segments, small constrained homogeneous perturbations at fixed reconstructed potential preserve the short-strip violation. Field null and dominant energy still have the same onset, possibly infinite: a nonzero oscillatory tail obstructs every finite repair except at $a_q/\beta=2|\alpha|c^2/(1-2\beta c^2)$. The varying family instead has a growing linearized direction at its expanding end. For conformal scalars we give a smooth number-state two-point increment conditional on the reference and subtraction on a full-sphere conformal strip. We establish no autonomous hemisphere quantization, vector or mirror state, or controlled semiclassical violation.

Reversing both signs gives static anti-de Sitter slices for $-\beta/\alpha\ge7$, $\alpha>0$, with residual null but not weak energy and the opposite Euler sign to ordinary free fields. On both branches the examples retain $F\ge1/500$ through a ratio between $455.016$ and $455.017$. The incomplete Poincaré chart extends to a complete, non-globally-hyperbolic spacetime. The recorded Lean conclusions concern chart negations on $[7,28]$ with pointwise positivity and residual weak energy (null for the mirror), not the varying family, quantitative bounds, rigidity comparison, scalar reconstruction or extensions.

## 1. The question

A positive coefficient in front of the null Ricci tensor might seem to prevent ordinary matter from supporting a negative null average. There is a reason to expect this in a theory with only an $R^2$ correction. On an affine null geodesic one then has $S_{\rm cl}(k,k)=f R_{kk}-d^2 f/d\ell^2$. Dividing by positive $f$ and integrating produces a nonnegative square, apart from an endpoint term. The second curvature tensor in the conformal-anomaly model changes the coefficient of $R_{kk}$ **without** changing the differentiated scalar. We show by construction that this difference matters even when neither coefficient passes through zero.

Graham and Olum [1, Condition 1 and following discussion] ask about the **full** source in a self-consistent solution within the domain of semiclassical gravity. Urban and Olum [2, §III, (37)–(42)] prescribe a localized conformal perturbation rather than solve this backreaction problem. Our question is intermediate: impose a particular local stress law exactly and require energy inequalities on the remainder. Even a nonsingular bounce does not settle the question. Spatial curvature contributes positively to the FRW integral [5, (2.6), Theorem 3(b)], and a complete great-circle geodesic need not be achronal. Here one strict inequality, conformal lifetime $L<\pi$, controls both the sign and the cut locus.

This is a technical companion to the [FRW synthesis, v8](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md) (SHA-256 `dc0da7d800c5387e2a4bcbc645ca560edd12b947db093a6e75e4d6fb396ea96a`), not a second classification. Its Appendix B and reverse citations refer to [our v8](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/positive-coupling.md), not this revision. Its $U,D$ correspond to our $W,S_{\rm cl}$. We use its §4.3 full-round half-floor comparison **only for $C_\star>0$** and compare its §5.1 finite recipes, varying floor (38), §6.1 field assignment and Appendix A mirror. Its wider phase map is not a premise.

The [synthesis v9, §6.1](https://github.com/benbromhead/alcubierre_metric/blob/195652f24136149165b9e400955b2a03a3108381/research/papers/frw-anec-classification.md#L1036-L1047) (SHA-256 `68c3dd8a117480827c1e2430670a3feacbfbb1691529266425d2a681e07d03cd`) also cites our v8. It gives two unloaded field tests on a convex hull of shapes; §6.6 below quantifies the separation of radiation transfers there. Here we give the rational certificates, distinguish the residual ceiling from the field threshold and test scalar realizability at contact. Sections 6.6–6.7 separate the assigned matter average from the Einstein average, including a rate test at fixed shape. Appendix A reverses **both** curvature coefficients in a test of the cosmology/domain-wall correspondence [6]. Appendix B isolates a general line comparison outside the FRW hypotheses.

The [synthesis v10, §6.1](https://github.com/benbromhead/alcubierre_metric/blob/70530f5f034e10a4570a34b3ba37b8c0a50705e2/research/papers/frw-anec-classification.md#L1080-L1097) (SHA-256 `a7f81d166be31ac018728535757980ee09623545ade3f9910b605ed7576ce682`) gives the $.01,.40$ transfer test, still with a reverse pin to our v8. Its $\sigma_0,b_*,C_Q,C_D$ there are our $c,B,C_{r,Q},C_{r,D}$, **not** our model onset $C_Q$. We sharpen the necessary tests and give separate sufficiency and perturbation arguments.

## 2. Model and statements

| Notation | Meaning |
|:--|:--|
| $G_{\rm N},\ell_P;\ G=S,T^Q,S_{\rm cl}$ | Newton constant, Planck length; total, specified local and residual tensors, in gravitational units |
| $\alpha,\beta;\ d_{\rm GP},a_{\rm E}$ | Coefficients of dimension length squared; nongravitational trace coefficients of [7] |
| $P,\mu,d,w;\ f,F$ | Schouten tensor, metric coefficient, rank-one weight and covector; scalar and null-Ricci multipliers |
| $t,a;\ s,b;\ \eta,L,\ell,k$ | Closed proper time and scale; static proper distance and warp; conformal coordinate, its width, affine parameter and tangent |
| $H,U,X,Y,W$ | Logarithmic rate, reciprocal scale squared, and curvature combinations in §3 ($W$ is the synthesis's $U$) |
| $\rho,p,N$ | Closed residual density, pressure and sum, also used as profile data for the mirror |
| $c,r,u,A,B$ | Inverse length, $\lvert\beta/\alpha\rvert$, $\lvert\alpha\rvert c^2$, $-u$, $\lvert\beta\rvert c^2$; $A,B$ always use closed signs |
| $K,q,s_i;\ T,x,Q,\mathscr D$ | Profile data and integer endpoint scales; hyperbolic tangent, its square, $q(T^2)$, dimensionless normal derivative |
| $C,\mathcal B,D_j$ | Active coefficient magnitude, joint scalar/spectral amplitude and global variation ratios (§4.5) |
| $\Gamma,k_{\rm prod},\mathcal I;\ v$ | Null line, tangent before conformal rescaling, total affine integral; reciprocal scale |
| $C_\star,\Xi,\mathscr L$ | Signed coefficient combination, angular bound expression and monotone quantity in §5 |
| $\varphi,V;\ n_s,n_D,n_v,\nu,\lambda$ | Reconstructed scalar and potential; scalar, Dirac and vector counts, vector trace weight and full action counterterm coefficient |
| $C_r,C_{r,\max},C_Q,\delta_*,w_{\rm mix}$ | Extra radiation constant, residual-NEC ceiling, model-NEC onset, ceiling divided by $\beta$ and fractional mixing weight (closed branch) |
| $d_Q,n_Q;\ \alpha_{\rm KM},C_\omega;\ w_-,w_+$ | Model density and null sum; per-scalar finite coefficient and reference-relative radiation in [19]; one-unit weight endpoints |
| $\mathsf z,M_{\rm rad},P_{\rm den},D_{\rm rad},J_{\rm turn}$ | $1-x$, numerator and denominator of the pointwise ceiling in ppm, stationary and scalar-turn polynomials (§6.5) |
| $g_N,n_*,u_*,r_*$ | $a^4N$, saturated residual null sum, profile parameter and ratio at the $1/500$ cutoff |
| $a_q,Q_q,\mathcal M,\mathcal H$ | Assigned box coefficient, field tensor at fixed Euler coefficient, its sum with the residual, and residual null response per unit box coefficient |
| $f_g,g_{\rm gap},E_{\rm list}$ | Gravity-only multiplier, allowance below the Maxwell ratio on 680, Euler count in scalar units |
| $u_{\rm lo},u_{\rm hi}$ | Weak rate-parameter endpoints at fixed ratio ten on 667 (§6.7), distinct from the zero-locus endpoints |
| $p_q,p_m,p_f;\ m_Y,m_{XY},m_{WY}$ | Negative field box/Euler ratio, matter and field sign thresholds; dimensionless moments (§6.6) |
| $\Delta,\Delta_*,u_-,u_+;\ A_N,B_N$ | Scaled box difference, its crossing value, crossing-segment ends; intercept and slope there (§6.7) |
| $\mathcal K,\chi_b,v_f,\omega_b,L_b$ | Null tidal matrix, cutoff, affine $f'/F$, slope weight and accumulated ramp weight (§2) |
| $\lambda_g,\ I_{\rm KM},\ I_{\mathsf T}$ | Full gravitational action coefficient, [19]'s first curvature tensor, normalized integral of tensor $\mathsf T$ (§6.6) |
| $s_R,n_R,b_R;\ \sigma_H,n_\varphi$ | Scaled tangential and normal Ricci entries and local amplitude; exponent in $ct$ and squared scalar velocity |
| $h_Q,W_{\max},\Delta_f,\Delta_{1/2}$ | Dimensionless box response, supremum of $\bar W$, shifts at field-average zero and gravity half-floor |
| $\omega_g,\tau_g,\psi_g;\ g_{667}$ | Positive integral weight, its negative logarithmic slope, screen factor; allowed ratio loss on 667 |
| $\mathbf c,\mathbf h,\mathbf y,\mathbf j,\mathbf r;\ n_M$ | Cleared probe columns for unity, box response, Einstein deficit, Euler response and radiation profile; Majorana count |
| $\delta_r,J_a,d_a,n_a,d_{\Box},j_Q$ | $C_r/\beta$, $(ca)^{-4}$, unloaded field density and null sum in units $Bc^2$, box density and Euler null responses (§6.6) |
| $\delta_N,\delta_D,y_e$ | Field NEC and DEC thresholds in fractions of $\beta$; tail coefficient of $\bar Y$ |
| $C_{r,Q},C_{r,D};\ \ell_Q,\ell_D$ | Trial field addition and residual subtraction constants; their products with $c^2$ |
| $D^{\rm pr}_0,D^{\rm pr}_1;\ \Phi,\Phi_0$ | Cleared field pressure-margin intercept and slope; local NEC load objective and scalar optimum on the hull |
| $s_e,t_e,A_s,D_s,U_2$ | Outward rate time from entry, $e^{-s_e}$, slow and fast scalar amplitudes, leading scaled spatial curvature on a nonoscillatory end |
| $\mathcal J_a,\mathcal G_a;\ \pi_\varphi,g_H$ | Cleared scalar-assignment deficit and its divided polynomial; scalar velocity and dimensionless metric-mode coefficient |
| $\xi_i,x_{10};\ \xi_A,\zeta_A;\ \xi_b,\zeta_b,X_b,Y_b$ | Nested hemisphere coordinates, stationary probe at ten; Cartesian wall-sector pair; null pair and transverse pair of Appendix B |
| $\kappa_b,B_b,P_b,A_b,\psi_b,\gamma_b;\ k_b,m_b$ | Appendix B curvature coefficient, prescribed line multiplier, axial conformal factor, transverse amplitude and shape, power exponent; positive frequency and Gaussian width ratio |
| $\mathcal Y,\mathcal V,\mathcal Z;\ P_d,M_d,B_d,C_d,G_d$ | Scaled variation polynomials; first-rate factors, squared-rate numerator and denominator, parameter derivative test (§6.1) |
| $\mathbf t,\mathbf X,\mathbf W;\ U_f,V_f,U_n,V_n$ | Cleared hull multiplier columns and the two pairs bounding $B$ (§6.6) |
| $d_{b,0},d_{b,1},d_{b,3};\ s_b,H_b,p_b,N_b$ | Appendix B constant tensor coefficients; frozen proper distance, rate, normal pressure and transverse null sum |

Use signature $(-+++)$, units $8\pi G_{\rm N}=1$, and the convention

$$
R^a{}_{bcd}=\partial_c\Gamma^a_{bd}-\partial_d\Gamma^a_{bc}
 +\Gamma^a_{ce}\Gamma^e_{bd}-\Gamma^a_{de}\Gamma^e_{bc},
\qquad R_{bd}=R^c{}_{bcd}.
$$

Write $G_{ab}=R_{ab}-Rg_{ab}/2$, $\Box=\nabla^a\nabla_a$, and set

$$
\begin{aligned}
H^{(1)}_{ab}&=2\nabla_a\nabla_b R-2g_{ab}\Box R
                 +\tfrac12 g_{ab}R^2-2R R_{ab},\\
H^{(3)}_{ab}&=R_a{}^c R_{cb}-\tfrac23 R R_{ab}
             -\tfrac12 g_{ab}R_{cd}R^{cd}+\tfrac14 g_{ab}R^2,\\
T^Q_{ab}&=-\tfrac\alpha6 H^{(1)}_{ab}-\beta H^{(3)}_{ab},
\qquad G_{ab}=S_{ab}=S_{{\rm cl},ab}+T^Q_{ab}.
\end{aligned}
\tag{1}
$$

Here $\alpha,\beta$ are real parameters. Both the total tensor $S=G$ and the **residual tensor** $S_{\rm cl}=G-T^Q$ (called the classical part in the formal statements) must be smooth, symmetric and covariantly conserved. The weak energy condition (WEC) on $S_{\rm cl}$ means nonnegativity on all causal vectors, including null vectors; the null energy condition (NEC) requires this only on null vectors. Denote the laws with these requirements by $\mathcal T_W$ and $\mathcal T_N$, respectively. Both require conformal flatness in the chart sense below.

The chart is $\mathbb R^4$ with a smooth Lorentzian metric, $g^{00}<0$, and the time orientation of increasing $x^0$. We require a smooth map $\phi:\mathbb R^4\to\mathbb R^4$ and smooth positive $\Omega$ with $g=\Omega^2\phi^*g_{\rm Mink}$. In particular, it is not enough just to exhibit a local vanishing Weyl tensor.

The trace fixes the sign convention for comparing (1) with anomaly coefficients. In four dimensions $\operatorname{tr}H^{(1)}=-6\Box R$ and $\operatorname{tr}H^{(3)}=R^2/3-R_{ab}R^{ab}$. Since the Weyl tensor vanishes, the Euler density and trace satisfy

$$
\begin{aligned}
E_4&=R_{abcd}R^{abcd}-4R_{ab}R^{ab}+R^2
=\tfrac23 R^2-2R_{ab}R^{ab},\\
\operatorname{tr}T^Q&=\alpha\Box R-\tfrac{\beta}{2}E_4.
\end{aligned}
$$

Thus in the notation of Grisa and Pujolàs [7, Eqs. (3.1)–(3.9)], with their $\Box R$ and Euler coefficients denoted here by $d_{\rm GP}$ and $a_{\rm E}$ to distinguish them from the rank-one weight $d$ in (2), the trace match is $(\alpha,\beta)=8\pi G_{\rm N}(d_{\rm GP},2a_{\rm E})$ before setting $8\pi G_{\rm N}=1$. A finite $R^2$ counterterm shifts the coefficient of $\Box R$, not that of $E_4$ [7, after Eq. (3.9); 3, after Eq. (14)]. Gao, Anderson and Link [4, Eqs. (2.13) and (4.1)–(4.3)] use the same $H^{(1)}$ but the negative of our $H^{(3)}$. Their $+\beta_q H^{(3)}_{\rm theirs}$ is therefore $-\beta_q H^{(3)}$ in (1), not a negative $\beta$.

Define the Schouten tensor $P$ and the admissibility test $\mathcal A_F$ by

$$
P_{ab}=\tfrac12(R_{ab}-Rg_{ab}/6),\qquad f=1-\tfrac\alpha3 R,
$$

$$
\mathcal A_F:\quad
\text{at every point there exist }\mu,d\in\mathbb R,\ w\text{ a covector, such that }
\quad P=\mu g+d\,w\otimes w,\qquad F=f-4\beta\mu>0.
\tag{2}
$$

There is no causal-type restriction on $w$; null and zero covectors are allowed. This is a rank restriction, not a test on generic metrics. Write $\mathcal A_+=\mathcal A_F\wedge(\forall x,\ f(x)>0)$. To see what positivity means, write $R_{ab}=m g_{ab}+n w_a w_b$ with $m=2\mu+R/6$, $n=2d$. The corresponding mixed Ricci eigenvalue is **$m$, not $\mu$**. Algebraic multiplicity alone would not impose (2) on a Lorentzian operator. Since $n w^2=R-4m$, contraction of $R_a{}^c R_{cb}$ against a null vector twice gives $(R-2m)R_{kk}$. Thus $H^{(3)}_{kk}=-4\mu R_{kk}$ and along an affinely parametrized null geodesic

$$
S_{\rm cl}(k,k)=F R_{kk}-\frac{d^2 f}{d\ell^2}.
\tag{3}
$$

The scalar $\mu$ in (2) is unique: the difference of two rank-at-most-one tensors cannot be a nonzero multiple of a rank-four metric. No regularity of the witnesses is assumed. Nevertheless **$\mu$ is locally $C^{1,1}$ along a smooth curve**. In a smooth frame write $\mathbf P$ for the mixed matrix. At any three parameter values the remainders $\mathbf P_i-\mu_i\,1$ have a common nonzero kernel vector in four dimensions. Testing on a Euclidean unit vector in it gives
$$
\left|\sum_i c_i\mu_i\right|\le\left\|\sum_i c_i\mathbf P_i\right\|
$$
for any at most three terms. Two points give continuity. On a compact parameter interval take $C_P=\sup\|\mathbf P''\|$. The centered second difference has modulus at most $C_Ph^2$ for step $h$, so $\mu+C_P\ell^2/2$ is convex and $\mu-C_P\ell^2/2$ concave by midpoint comparison. Thus the one-sided derivatives agree and the derivative is $C_P$-Lipschitz in the interior. This differentiates neither $d$ nor $w$. Along the geodesic, affine derivatives therefore satisfy

$$
\frac{f''}{F}=\left(\frac{f'}{F}\right)'+\frac{f'F'}{F^2}.
$$

For $F=f>0$ the product becomes $(f'/f)^2$; for distinct coefficients it has no fixed sign from positivity alone. Compare the integration by parts for a nonminimally coupled classical scalar in Barceló and Visser [8, §2.3, (2.8)–(2.11)].

In **our** convention, inserting the Lagrangian $R-\alpha R^2/6$ in the form of the Jordan-frame metric equation [13, (1)–(2)] gives derivative $f$ and reproduces (3) at $\beta=0$. This compares equations, not signed curvature conventions or action normalizations: for flat FRW their (7) prints $-6H^2(1-q_{\rm dec})$, whereas we have $+6H^2(1-q_{\rm dec})$ with deceleration $q_{\rm dec}=-a\ddot a/\dot a^2$ where defined. The additional focusing inequalities in [13, (3)–(6)] are not our residual energy hypotheses. At $\beta\ne0$ the extra coefficient is independent of the Hessian. An endpoint condition on $f'/F$ would still be needed to discard its boundary term.

Let $\mathsf M(\mathcal T,\mathcal A)$ assert that for every chart metric as above, every $S\in\mathcal T(g)$ satisfying $G=S$ and $\mathcal A$, and every affinely parametrized null geodesic $\Gamma:\mathbb R\to\mathbb R^4$ with nonzero tangent $k$, achronality and $S(k,k)\in L^1(d\ell)$ imply

$$
\mathcal I=\int_{\mathbb R}S(k,k)\,d\ell\ \geq\ 0.
$$

Achronality excludes any absolutely continuous curve on a nondegenerate compact interval joining points of the image that is future directed and timelike almost everywhere. We call a two-sided complete achronal affine null geodesic with nowhere-zero tangent a **null line**. Its completeness does not imply completeness of all geodesics in the chart.

**A sufficient derivative test on one line (analytical).** Suppose (3), $F>0$ and $S_{\rm cl}(k,k)\ge0$ hold along a null line, with the regularity just established. If a measurable $0\le\omega_b\le1$ satisfies
$$
 f'F'\ge\omega_b(f')^2\quad\text{a.e.},\qquad
 \int_{-\infty}^0\omega_b\,d\ell=\int_0^\infty\omega_b\,d\ell=\infty ,
$$
then the full null tidal matrix $\mathcal K$, $S_{\rm cl}(k,k)$ and $f'$ vanish along the line. For $\beta=0$, take $\omega_b=1$ without a rank condition; for $\alpha=0$ the slope test is automatic. This is not a hypersurface splitting claim. It uses neither Ricci integrability nor a boundary limit for $f'/F$.

Here are the details of the [line argument](../../logs/20261230T080002Z.md#a-derivative-condition-on-a-single-line). In a parallel orthonormal screen $E_i$ define $\mathcal K_{ij}=R_{abcd}E_i^a k^b E_j^c k^d$, of trace $R_{kk}$. Achronality gives nonnegative index
$$
 \mathfrak i(V_{\rm scr})=\int (|V_{\rm scr}'|^2-\mathcal K(V_{\rm scr},V_{\rm scr}))\,d\ell
$$
for compactly supported screen fields. Indeed if a smooth test has negative integral on a containing segment, choose first variation $V_{\rm scr}$ and second covariant variation a parallel complementary null vector ($k\cdot n_{\rm aux}=-1$) times the primitive from the left endpoint of the mean-subtracted integrand. Both vanish at the endpoints; realize them by exponentiating the linear plus half-quadratic displacement. The first variation of squared speed vanishes. By commuting covariant derivatives its quadratic coefficient is the index integrand plus the derivative of the pairing of $k$ with the second field, hence the strictly negative mean. This gives a timelike shortcut. Compact Lipschitz tests follow by approximation.

With $v_f=f'/F$, integration by parts against a compact cutoff gives
$$
0\le\sum_{i=1}^2 \mathfrak i(\chi_b E_i)+\int\chi_b^2 S_{\rm cl}(k,k)/F\,d\ell
\le\int(2(\chi_b')^2+2\chi_b\chi_b'v_f-\omega_b\chi_b^2v_f^2)\,d\ell.
$$
Take a unit plateau on $[-L_b,L_b]$ and ramps of slope $\pm\omega_b/L_b$ until the accumulated weight on each side is $L_b$, then zero. On $\omega_b=0$ the derivative vanishes; elsewhere completing the **whole** square leaves at most $(2+1/\omega_b)(\chi_b')^2$. The total cost is at most $6/L_b$. Sending $L_b\to\infty$ forces the residual contraction to vanish and each nonnegative index to tend to zero. Polarize against any fixed compact screen field: Cauchy–Schwarz for the index sends the pairing to zero, while on the plateau it equals $-\int\mathcal K(E_i,V_{\rm scr})\,d\ell$. Thus $\mathcal K=0$ pointwise, so (3) gives $f''=0$. A nonzero constant $f'$ would force $F'$ in its direction with magnitude at least $\omega_b|f'|$, contradicting $F>0$ at one end. Section 4.5 tests the missing slope hypothesis directly.

**Allowing the residual to offset the slopes.** In fact replace the two sign hypotheses by
$$
 F S_{\rm cl}(k,k)+f'F'\ge\omega_b(f')^2
$$
with the same tails and $F>0$. For $R_{kk}=v_f'+(F S_{\rm cl}(k,k)+f'F')/F^2$ the same estimate now bounds the sum of indices alone by $6/L_b$. Polarization still kills $\mathcal K$, so $v_f'\le-\omega_b v_f^2$. A negative value persists to the right, where $(1/v_f)'\ge\omega_b$ contradicts negativity; reflect the affine orientation for a positive value. Thus $f'=0$ and (3) gives zero residual contraction. This argument needs only the elementary regularity above.

Compare Fewster–Kontou [21, (22)–(25)]: their initial submanifold contributes a shape term absent at fixed endpoints, and their screen kinetic term has the opposite sign. For $\beta=0$, weight $-\log f$ and dimension excess one, the weighted null Ricci contraction is $S_{\rm cl}(k,k)/f$. With **global** weighted null energy, ordinary null completeness and a line, Ling–Ohanyan–Woolgar [22, Theorem 3.1(i)] obtain a totally geodesic null hypersurface. Compare Woolgar–Wylie [23, Theorem 1.6(i), following paragraph and proof p. 20]: the printed finite positive excess clause omits the weighted completeness used in passing to the conformal metric in the proof. We use neither splitting result on an incomplete chart.

**Theorem 1 (closed FRW).** For every $\alpha<0$ and $10(-\alpha)\leq\beta\leq28(-\alpha)$,

$$
\neg\mathsf M(\mathcal T_W,\mathcal A_+),\qquad
\neg\mathsf M(\mathcal T_W,\mathcal A_F),\qquad
\neg\mathsf M(\mathcal T_N,\mathcal A_F).
$$

A single witness suffices at each pair. It is the open-hemisphere chart of a closed FRW universe. The same line is achronal in the entire round-slice universe. The quantitative and global refinements below are separate from the three formal negations.

**Theorem 2 (static mirror).** For every $\alpha>0$ and $10\alpha\leq-\beta\leq28\alpha$,

$$
\neg\mathsf M(\mathcal T_N,\mathcal A_+),\qquad
\neg\mathsf M(\mathcal T_N,\mathcal A_F).
$$

Here the slices normal to a distinguished spatial direction are Poincaré patches of three-dimensional anti-de Sitter space. The residual fails WEC. See Appendix A for the construction and the extension test.

## 3. Reduction to three scalar inequalities

On $g=-dt^2+a(t)^2\gamma$, where $\gamma$ is the unit round metric on $S^3$, put

$$
H=\dot a/a,\quad U=a^{-2},\quad X=H^2+U,\quad Y=\dot H-U,
\quad W=Y+2X.
$$

The mixed time-space Christoffel symbols are $\Gamma^t_{ij}=H g_{ij}$ and $\Gamma^i_{tj}=H\delta^i_j$; the purely spatial symbols are those of $\gamma$. Using $\operatorname{Ric}(\gamma)=2\gamma$ gives

$$
R_{tt}=-3(X+Y),\quad R_{ij}=(3X+Y)g_{ij},\quad R=6W,
\qquad P=\tfrac X2 g-Y\,dt\otimes dt.
$$

Therefore $G_{tt}=3X$, $G_{ij}=-(3X+2Y)g_{ij}$, $f=1-2\alpha W$ and $F=f-2\beta X$. Take $S=G$, $S_{\rm cl}=G-T^Q$. These tensors are spatially isotropic; write $S_{\rm cl}=\rho\,dt^2+p\,a^2\gamma$ and $N=\rho+p$. For a null vector $k$, $R_{kk}=-2Y(k^t)^2$ and $\nabla^2R(k,k)=(\ddot R-H\dot R)(k^t)^2$. The latter follows from $\nabla_i\nabla_j R=-H\dot R g_{ij}$. The time components of the curvature stresses are

$$
H^{(1)}_{tt}=-6H\dot R+18YW,\qquad H^{(3)}_{tt}=-3X^2.
$$

Indeed the algebraic part of the first is $-R^2/2+6R(X+Y)$; for the second substitute $R_{cd}R^{cd}=9(X+Y)^2+3(3X+Y)^2$ into (1). Together with (3) this yields

$$
\begin{aligned}
F&=1-2\alpha W-2\beta X,\\
\rho&=3X-3\beta X^2+\alpha(3YW-6H\dot W),\\
N&=-2YF+2\alpha(\ddot W-H\dot W).
\end{aligned}
\tag{4}
$$

The conservation law $\dot\rho+3HN=0$ follows without dividing by $H$: use $\dot X=2HY$ and $\dot W=\dot Y+4HY$. The terms independent of $\alpha$ cancel, and the coefficient of $\alpha$ reduces to $3W(\dot Y+4HY-\dot W)$. Spatial divergence vanishes by spatial isotropy ($S_{{\rm cl},ti}=0$, $\partial_i p=0$, and vanishing comoving acceleration). The total tensor is conserved by the contracted Bianchi identity. Thus the reconstruction solves all components of (1) and both conservation laws, including at a turning point.

The residual WEC is equivalent to $\rho\geq0$ and $N\geq0$: for $V_{\rm test}=(V_{\rm test}^t,\mathbf V_{\rm test})$ causal the contraction is $\rho((V_{\rm test}^t)^2-a^2|\mathbf V_{\rm test}|_\gamma^2)+N a^2|\mathbf V_{\rm test}|_\gamma^2$. Since $\beta>0$ and $X>0$, the remaining test $F>0$ also gives $f>0$. These are the three inequalities to be certified.

## 4. Three scale factors and an exact sign certificate

### 4.1. Parameters and lifetime

Write $r=\beta/|\alpha|$. Select any row containing $r$ in Table 1. The polynomial is $q(x)=1000+\sum_{j=1}^5 q_j x^j$. The tuples $(K,q_1,\dots,q_5,s_0,s_1)$ in Table 1 and the subdivision cuts in Table 2 are supplied rational witnesses certified by the finite check below, not claimed optimal profiles. The integers $s_0,s_1$ specify two endpoints, not the values of a single scale used over the whole row.

**Table 1.** Rational data for the closed model.

| $[r_0,r_1]$ | $K$ | $(q_1,q_2,q_3,q_4,q_5)$ | $(s_0,s_1)$ | $L/\pi$ |
|:--|--:|:--|:--|:--|
| $[10,14]$ | 680 | $(-820,485,-446,289,-129)$ | $(2631,1813)$ | $174023/174080$ |
| $[14,20]$ | 760 | $(-558,223,-195,109,-57)$ | $(2229,1517)$ | $194423/194560$ |
| $[20,28]$ | 821 | $(-388,101,-88,38,-24)$ | $(1759,1238)$ | $52535/52544$ |

**Finding versus checking a profile.** The [original search note, §2](../anec/round2/feff3.md#L32) abbreviates the sampled null objective as $N$. The [seed and grid](../../logs/20261228T070002Z.md#L98) and [internally recovered continuation](../../logs/20261230T090002Z.md#search-provenance) (Feff3, task 115, 11 December 2026, 23:35:41 UTC) specify the following degree-five search in $x$ by sequential least-squares programming (SLSQP).

Set $c=q(0)=1$, with the five free coefficients initially $(-.36,.08,-.06,0,0)$, $K=5/6$, $(u_0,u_1)=(1/67,1/77)$ and margin zero. Maximize a common lower bound for $N/(1-T^2+10^{-300}),F,\rho,10(1-L/\pi)$ at both ends, imposing $u_i\ge10^{-4}$ and sampled $q\ge.05$. Use 300 equispaced $T$ from 0 to .98 plus 40 values $1-10^{z_g}$ with $z_g$ equispaced from $-2$ to $-6$; iteration cap 600, tolerance $10^{-12}$. Solve $[20,28]$, then $[14,20]$, then $[10,14]$, carrying the **entire unrounded fitted vector**, including the margin, into each next solve. Rounding $q,K$ to thousandths before multiplying both by 1000 and $u_i$ to $10^{-5}$ recovers all 24 Table 1 integers from the recorded fits. This is internal provenance, not a public restart history, optimizer replay or optimality result. The same task's internal `math_python` preflight (11 December 2026, 23:26:20 UTC, exit 0) reported SciPy 1.18.1. The later fits used the same named runner, not an authenticated lock of the solve-time environment. Sampling cannot certify the tails. Accept a rational candidate only after the height, denominator and full-interval tests below; bisect an inconclusive piece in (10) and reject if a finite certificate is not obtained. Neither rejection nor a failed search proves impossibility.

Let $u_i=s_i/10^5$, $(A_i,B_i)=(-u_i,r_i u_i)$ for $i=0,1$. Choose

$$
\theta=\frac{u_0(r-r_0)}{u_0(r-r_0)+u_1(r_1-r)},\qquad
c^2=\frac{(1-\theta)u_0+\theta u_1}{|\alpha|},\qquad c>0.
$$

The denominator in $\theta$ is strictly positive even at the endpoints. By cross multiplication,

$$
(A,B):=(\alpha c^2,\beta c^2)=(1-\theta)(A_0,B_0)+\theta(A_1,B_1).
\tag{5}
$$

Use $T=\tanh(ct)$, $x=T^2$, and take

$$
a(t)=\frac Kc\,\frac{\cosh(ct)}{q(x)}.
\tag{6}
$$

Throughout $0\leq x\leq1$ one has $180\leq q(x)\leq1000$. For the lower bound group $q_2 x^2+q_3 x^3$ and $q_4 x^4+q_5 x^5$, both nonnegative; for the upper bound group $q_1 x+q_2 x^2$ and $q_3 x^3+q_4 x^4$, both nonpositive. In particular $a$ is smooth, $a\geq K\cosh(ct)/(1000c)$, and $a\to\infty$ at both ends. The origin is a strict minimum.

Define $\eta(t)=\int_0^t a(v)^{-1}dv$. On substituting $T=\sin z$, the total conformal lifetime is

$$
L=\int_{\mathbb R}\frac{dt}{a(t)}
 =\frac1K\int_{-\pi/2}^{\pi/2} q(\sin^2 z)\,dz
 =\frac\pi K\sum_{j=0}^5 q_j\frac{\binom{2j}{j}}{4^j},\qquad q_0=1000.
\tag{7}
$$

The last equality follows by integration by parts for the even powers of sine. It gives the last column of Table 1, in particular $L<\pi$ in each case. Evenness of $a$ gives $|\eta|<L/2$.

### 4.2. Polynomial reduction

The sign tests can be reproduced with univariate polynomial arithmetic over $\mathbb Q$. In this subsection $Q=q(T^2)$, a prime means $d/dT$, and $\mathscr D=(1-T^2)d/dT=c^{-1}d/dt$. Define

$$
\begin{aligned}
h&=TQ-(1-T^2)Q',& h_2&=(1-T^2)(Qh'-Q'h),\\
J&=(1-T^2)Q^4/K^2,& X_0&=h^2+J,\\
Y_0&=h_2-J,& W_0&=Y_0+2X_0,\\
W_1&=(1-T^2)(QW_0'-2Q'W_0),&
W_2&=(1-T^2)(QW_1'-3Q'W_1).
\end{aligned}
$$

For example $H/c=h/Q$ by logarithmic differentiation of (6), $\dot H/c^2=h_2/Q^2$, and $U/c^2=J/Q^2$. Hence $X/c^2=X_0/Q^2$, $Y/c^2=Y_0/Q^2$ and $\mathscr D^j(W/c^2)=W_j/Q^{2+j}$ for $0\leq j\leq2$. Clearing denominators in (4) gives

$$
\begin{aligned}
P_F&=Q^2-2A W_0-2B X_0,\\
P_\rho&=3X_0 Q^2-3B X_0^2+A(3Y_0W_0-6hW_1),\\
P_N&=\frac{-2Y_0P_F+2A(W_2-hW_1)}{1-T^2}.
\end{aligned}
\tag{8}
$$

The division is exact because $Y_0,W_1,W_2$ are divisible by $1-T^2$. All three expressions are even in $T$; below they denote polynomials in $x=T^2$. Their degrees are at most $21,42,41$ respectively: $\deg_T h\leq11$, $\deg_T X_0,\deg_T Y_0,\deg_T W_0\leq42$, and the two differentiations increase the bound by at most $11$ each. In particular

$$
F=P_F/Q^2,\qquad \rho=c^2P_\rho/Q^4,\qquad N=c^2(1-x)P_N/Q^4.
\tag{9}
$$

The explicit factor in $N$ is important: the residual null sum tends to zero in both tails. There is no uniform strictly positive lower bound on $N$.

### 4.3. Finite rational inequalities

For $p_{\rm test}(x)=\sum_{i=0}^{d_{\rm test}}p_i x^i$ on $[x_L,x_R]$, let $b_j$ be the coefficient of $z_b^j$ in

$$
(1+z_b)^{d_{\rm test}}p_{\rm test}\left(\frac{x_L+x_R z_b}{1+z_b}\right)
=\sum_{i=0}^{d_{\rm test}}p_i(x_L+x_R z_b)^i(1+z_b)^{d_{\rm test}-i}.
\tag{10}
$$

Nonnegative coefficients imply $p_{\rm test}\geq0$ on $[x_L,x_R]$: substitute $z_b=(x-x_L)/(x_R-x)$ and use continuity at $x_R$. Equivalently the certificate is the identity $(x_R-x_L)^{d_{\rm test}}p_{\rm test}(x)=\sum_j b_j(x-x_L)^j(x_R-x)^{d_{\rm test}-j}$.

Table 2 gives the rational inequalities for (8). For each row all coefficients in (10) are nonnegative for $P_N$, $P_F-\epsilon$ and $P_\rho$ on the indicated pieces. Each list is a list of interior subdivision points of $[0,1]$; a dash means no subdivision. The value $r_i$ is paired with the indicated endpoint of its own row in Table 1.

**Table 2.** Coefficient certificates. The offset is subtracted from the numerator $P_F$, not from $F$.

| Interval | $i$ | $P_N$ cuts | $P_F-\epsilon$ cuts | $\epsilon$ | $P_\rho$ cuts |
|:--|--:|:--|:--|--:|:--|
| $[10,14]$ | 0 | $1/2,3/4$ | — | $3082019/250$ | — |
| $[10,14]$ | 1 | $1/2$ | $1/2$ | $2489533/1000$ | — |
| $[14,20]$ | 0 | $1/2$ | — | $10101781/1000$ | — |
| $[14,20]$ | 1 | — | $1/2$ | $2920759/1000$ | — |
| $[20,28]$ | 0 | — | — | $451893/50$ | — |
| $[20,28]$ | 1 | — | $1/2$ | $2651573/1000$ | — |

For completeness, the following bounded pseudocode spells out the arithmetic of the table. All divisions of numbers are rational, all powers with exponent zero equal one, and missing coefficients are zero. `coeff` denotes ordinary monomial coefficient extraction. No root isolation, approximate comparison or limit in the number of subdivisions is needed.

```text
for each of the 3 rows of Table 1:
    Q = sum(q[j] * T^(2*j) for j = 0,...,5)
    form h, h2, J, X0, Y0, W0, W1, W2 as in Section 4.2
    for i = 0,1:
        A = -s[i]/100000; B = -r[i]*A
        form PF, Prho, PN by (8), using exact polynomial division
        take epsilon and cuts from Table 2 for this row and i
        for (poly,deg,cuts) in [(PN,41,Ncuts),(PF-epsilon,21,Fcuts),(Prho,42,[])]:
            p[n] = coeff(poly,T,2*n) for n = 0,...,deg
            for consecutive xL,xR in [0] + cuts + [1]:
                for j = 0,...,deg:
                    coeffSum = 0
                    for n = 0,...,deg:
                        for m = max(0,j-deg+n),...,min(n,j):
                            coeffSum += p[n]*binom(n,m)*xL^(n-m)*xR^m*binom(deg-n,j-m)
                    assert coeffSum >= 0
```

The innermost sum expands the right side of (10). For example at the right end of the first unsplit $P_F-\epsilon$ test the leading coefficient is $379^2(1-4A_0-2B_0)-3082019/250$, since $Q(1)=379$, $h(1)=Q(1)$ and $Y_0(1)=0$. In all there are $10\cdot42+9\cdot22+6\cdot43=876$ coefficient comparisons. This compressed certificate specifies every summand of each comparison.

All expressions in (8) are affine in $(A,B)$ at fixed $x$. Thus (5) extends $P_N,P_\rho\geq0$ and $P_F\geq2000$ from the endpoints to every ratio in the row. From (9) and $Q\leq1000$ we obtain, everywhere,

$$
\rho\geq0,\qquad N\geq0,\qquad f>F\geq\frac1{500}.
\tag{11}
$$

### 4.4. Sharper bounds and the separate low-ratio bridge

The next two rows use (5)–(9) with $q$ of degree seven, **not** the 876 comparisons. The degree bounds in (8) become $29,58,57$. The same moment formula through $j=7$ gives the heights. At a shared endpoint either row is allowed; they are different geometries.

| $[r_0,r_1]$ | $K$ | $(q_1,\ldots,q_7)$ | $(s_0,s_1)$ | $L/\pi$ |
|:--|--:|:--|:--|:--|
| $[7,17/2]$ | 616 | $(-1080,868,-980,1035,-1008,669,-235)$ | $(3282,2609)$ | $1261335/1261568$ |
| $[17/2,10]$ | 615 | $(-1069,817,-890,898,-850,550,-194)$ | $(2674,2212)$ | $628277/629760$ |

The internal Feff3 search record (task 115, Claude Opus 5.5, 12 December 2026, 00:00:41 UTC) reports a separate degree-seven whole-vector continuation $[10,14]\to[8.5,10.5]\to[8.5,10]\to[7,8.5]$. The last two fitted margins were approximately $.01531849,.00601803$. Rounding the normalized shape coefficients and $K$ after scaling by $1000$, and the negated signed box endpoints after scaling by $10^5$, gives the 20 integers above in order 615 then 616. These are search data, not certified margins or a publicly replayable optimizer history.

The [recovered bridge seed](../../logs/20270101T070003Z.md#recovering-the-low-ratio-search) used $q(0)=1$, remaining coefficients $(-.36,.08,-.06,0,0,0,0)$, $K=5/6$, signed endpoints $-1/67,-1/77$ and zero margin. The first two fits were waypoints, not certified alternatives. In what follows **finite rows** or **five recipes** mean only the three Table 1 interpolations and these two bridge interpolations. The **six fixed shapes** add §6.7's 667. Its pair $(K,q)$ is four parts 680 to one part 615, hence belongs to their shape hull, but its coefficient segments are neither row interpolations nor included in the five-recipe optimization.

Here and below **rational checks** mean finite polynomial calculations outside the formal conclusions. Here is a common reproducible test for the supplementary bounds. For each paired endpoint separately, clear positive denominators and expand in $x$ after removing any indicated factors. For a polynomial $\sum a_jx^j$ of degree $m_0$, use normalized coefficients on $[0,1]$:

```text
b[i] = sum(a[j] * binom(i,j)/binom(m0,j) for j = 0,...,i)
check(b, depth):
    if all entries >= 0: return pass
    if depth == 0: return fail
    left = []; right = []
    while b is nonempty:
        append first(b) to left; prepend last(b) to right
        b = [(b[i]+b[i+1])/2 for i = 0,...,len(b)-2]
    return check(left,depth-1) and check(right,depth-1)
```

This is (10) divided by $\binom{m_0}{i}$; adjacent averages restrict to the two half intervals. For strict tests use `> 0` throughout the acceptance line. All decimal cutoffs here are exact rationals. Affinity applies at fixed **$x$**, not at fixed $t$ as $c$ changes.

* For all ten endpoints apply `check` with depth 3 to $q-100,1001-q$, $P_\rho-3(1-B)q^4$, $P_\rho-(1-x)P_N$, $2P_\rho-(1-x)P_N-3q^4$, and $P_N-\lambda_N q^4$, where $\lambda_N=1/200$ for Table 1 and $1/500$ for the two new rows. These pass. Hence
  $$
  \rho/c^2\ge3(1-B)\ge1.9446,\qquad
  \lambda_N(1-x)\le N/c^2\le \rho/c^2,\qquad
  2\rho-N\ge3c^2.
  $$
  The first bound is sharp in each tail, and scaling $c\to0$ precludes an absolute density floor. In particular $-\rho\le p\le0$: residual dominant energy (DEC) holds. Strong energy (SEC) fails since $\rho+3p\to-6c^2(1-B)$.
* For Table 1 only, subtract respectively $4978.757$, $689885673$, $456127914228267/10000$ from $P_F,P_N,P_\rho$ and use depths $11,16,0$. These give lower bounds on the **raw polynomial minima**, not on normalized variables or transformed coefficients. At $K=680$, evaluating $P_F$ on the right at $x=.264156$ gives $<4978.758$, and $P_N$ on the left at $x=.804641$ gives $<689885674$. The left $P_\rho(1)$ attains its stated bound.
* On all five rows test $P_F-F_{\rm lo}q^2$ and $M_{\rm hi}q^2-2BX_0$ to depth 7, with $(F_{\rm lo},M_{\rm hi})=(.006575,1.20)$ for Table 1, $(.01,1.30)$ otherwise. For the opposite inequalities evaluate at the **common** $x=1/4$ on both ends of each row. The results, per interpolant, are
  $$
  \begin{array}{c|cc}
   &\inf F&\sup 2|\beta|X\\\hline
   \text{Table 1}&[.006575,.040)&(1.069,1.20]\\
   \text{degree seven}&[.01,.09)&(1.22,1.30].
  \end{array}
  $$
  Over Table 1 as a whole $\inf F<.006577$ ($K=821,r=28,x=.276$) and $\sup 2\beta X>1.1995$ ($K=680,r=10,x=.229$). These are rational witnesses, not fitted extremizers. No row passes $F\ge1/2$; §5 explains why this failure is necessary in the full round class at these ratios. Omitting $H^{(1)}$ at this fixed geometry makes $1-2\beta X$ negative somewhere; it is not order reduction.

### 4.5. A simultaneous amplitude and variation test

Use the adapted orthonormal frame and proper normal derivative $\partial_\perp=\partial_t$ (or $\partial_s$ in the mirror). Let $C=\max(|\alpha|,|\beta|)=|\beta|$. For mixed Ricci eigenvalues $\lambda_i$ define
$$
\mathcal B=\sup\max\{|\alpha R|,\max_i|\beta\lambda_i|\},\qquad
D_j=C^{j/2}\frac{\|\partial_\perp^jY\|_\infty}{\|Y\|_\infty},\quad j=1,2.
$$
The suprema run over the whole proper normal axis. Use zero for identically zero $Y$, not division at isolated zeros. For example require $\mathcal B\le.1$ and $D_j\le.1^j$ together. The synthesis (§1.2) uses the weaker joint test $\mathcal B\le9/11$, $D_1,D_2\le.1$. These are explicit diagnostics, not universal validity cutoffs. All five rows, including their sign-reversed mirrors, fail **each** bound in both tests:

| Profiles | $\mathcal B$ | $D_1$ | $D_2$ | $C\lvert R(0)\rvert$ |
|:--|:--|:--|:--|:--|
| Table 1 | $(1.8,2.1]$ | $(1.29,1.40]$ | $(3.86,4.28]$ | $>6.77$ |
| Degree seven | $(2,2.3]$ | $(1.24,1.33]$ | $(3.76,4.15]$ | $>7.67$ |

To reproduce, set $\bar X=X_0/q^2$, $\bar Y=Y_0/q^2$, $\bar W=W_0/q^2$. Direct endpoint tests give $\bar Y(0)>0$; (10) without splitting gives $|\bar Y|\le\bar Y(0)$ and $0\le\bar W\le\bar W(0)$. For the amplitude bound compare $6u\bar W$, $3B|\bar X+\bar Y|$, $B|3\bar X+\bar Y|$ with the upper endpoint (both signs after clearing; alternatively $|\bar Y|\le\bar Y(0)$ bounds the negative side since $\bar X>0$). Use $3B(\bar X+\bar Y)$ and $6B\bar W$ at zero for the lower tests. For derivatives form $Y_1,Y_2$ by the $W_1,W_2$ recursion with $Y_0$ in place of $W_0$. For the upper limits $d_1,d_2$ in the table, test
$$
d_1^2\bar Y(0)^2 q^6-BY_1^2,\qquad
d_2\bar Y(0)q^4\pm B Y_2
$$
to depth 3. The strict lower tests reverse the corresponding comparisons with lower limits at $T=13/50$ for $D_1$ and $T=0$ for $D_2$ (take absolute value for the latter). These squared or signed tests are affine in $B$. Even using $|\alpha|$ instead of $C$ divides $D_j$ only by $r^{j/2}$, still too large. For Table 1, $.11<C|\partial_\perp^2R(0)/R(0)|<.16$ by substituting $B|W_2(0)|/[q(0)^2W_0(0)]$. Thus the central curvature length is below $3.02\sqrt C$. The use of global norms matters: a small scalar at a point would not imply slow variation.

The lower amplitude witnesses use the **normal** eigenvalue. At $K=615$ right and $821$ left the tangential products are only about $1.864$ and $1.669$, respectively. A separate test concerns derivative alignment. At $x=3/10$ differentiate $f=1+2u\bar W$, $F=f-2B\bar X$ by the quotient rule. At all ten ends $f_x<-.017$ and $F_x>.015$ by rational substitution. Both bounds interpolate at fixed $x$. At $r=10$ the pairs are approximately $(-.06233,.04189)$ for 680 and $(-.05262,.05255)$ for 615. Since $dx/d\ell\ne0$ there, $f'F'<0$ on open portions of the lines, excluding even the nonuniform test of §2. The same holds under the static reversal.

**Interval and compensated tests.** In fact the two finite-row bounds hold on $[.30,.31]$: test $-q^4(f_x+.017)$ and $q^4(F_x-.015)$ by unsplit §4.4 controls at the ten ends. On §6.1's varying family the signs reverse. Write $\mathscr P(b)=qb_x-2q_xb$. On $[.30,.40]$,
$$
55<q^3 f_x/u^2=2\mathscr P(W_0)/u<70,\qquad
-8.01<q^3 F_x/u=2[u\mathscr P(W_0)-B\mathscr P(X_0)]/u<-2.51 .
$$
Cancel the exact factors, use §6.1 parameter degrees 9 and 11 respectively and unsplit interval controls in $x$. Even the relaxed test of §2 fails: at $.30$ its left side divided by $c^2\mathsf z(k^t)^2$ is
$$
 F P_N/q^4+4x\mathsf z f_x F_x .
$$
Its quadratic controls in the affine coefficient interpolation are below $-.00012$ on all five rows (middle control twice the midpoint value minus the endpoint mean). On §6.1 add $120u^3$, multiply by $q^6/u^3$ after cancellation and all degree-25 parameter controls are negative. These tests transfer to the mirror with $k^s$ in place of $k^t$.

**Local half-floor at a turn.** On the closed branch put $s_R=\beta(3X+Y)$, $n_R=3\beta(X+Y)$ and let $b_R$ be the pointwise maximum in $\mathcal B$. If $\ddot a\ge0$, $s_R>n_R/3\ge0$. Thus
$$
1-F=(1-1/r)s_R-(1+1/r)n_R/3
$$
is nonpositive for $r\le1$, and otherwise at most $(1-1/r)\min(1,r/3)b_R$ since $3s_R+n_R=\beta R$. The sharp local threshold guaranteeing $F\ge1/2$ for $r>1$ is $\max(3,r)/[2(r-1)]$. At a nondegenerate minimum it is only an infimum for equality: set $n_R=\epsilon>0$, $s_R=r/[2(r-1)]+(r+1)\epsilon/[3(r-1)]$, $H=0$, $\dot H=n_R/(3\beta)$ and $a^{-2}=(s_R-n_R/3)/(2\beta)$. At $\epsilon=0$, $\beta\rho/3=s_R/2-(1-1/r)s_R^2/4=3s_R/8>0$ by (4). Nearby choose $H'''$ for $N=\rho$ (coefficient $2\alpha$ in $N$, absent in $\rho$) and integrate a cubic $H$ locally. All four residual inequalities are strict near the turn; increasing $s_R$ slightly breaks the floor. This local test imposes neither a line nor global residual signs.

The limiting zero-acceleration jet is **not** a minimizing scale factor. At an actual smooth degenerate minimum $H=\dot H=\ddot H=0$ and $H'''\ge0$ by the fourth-derivative test, including flatter minima. Thus $Y=-X$, $W=X$, $\ddot W=H'''$. Equation (4) gives
$$
 \rho=3X(1+F)/2,\qquad 3N-2\rho=3X(F-1)+6\alpha H'''<0
$$
since $F=1-2(\alpha+\beta)X<1$ for $\alpha<0$, $r>1$. Residual SEC fails there even without a floor. In contrast, imposing $N=\rho$ at $F=1/2$ with the same vanishing lower derivatives requires $2\alpha H'''=5X/4$, a quartic **maximum** of $a$.

## 5. The null line and its average

Represent the open hemisphere by $Z=(Z_0,\mathbf Z)=(1,\mathbf y)/\sqrt{1+|\mathbf y|^2}$ for $\mathbf y\in\mathbb R^3$. The round metric is $dZ\cdot dZ$ there. With $D_0=\cos\eta+Z_0>0$, set

$$
\phi=\frac{(\sin\eta,\mathbf Z)}{D_0},\qquad \Omega=aD_0.
$$

Differentiating and using $Z\cdot dZ=0$ gives $\phi^*g_{\rm Mink}=D_0^{-2}(-d\eta^2+dZ\cdot dZ)$. This proves the required chart conformal representation. The metric in $(t,\mathbf y)$ is smooth and Lorentzian, with $g^{00}=-1$.

Take the great circle $Z(\eta)=(\cos\eta,\sin\eta,0,0)$, or $\mathbf y=(\tan\eta,0,0)$. It stays in the chart because $L<\pi$. It has unit round speed, so $(\eta,Z(\eta))$ is an affine null geodesic of the product $-d\eta^2+\gamma$. For the conformally related metric the affine parameter is

$$
\ell(t)=\int_0^t a(v)\,dv,\qquad d\ell=a^2 d\eta.
\tag{12}
$$

Indeed for a null tangent $k_{\rm prod}$ affine before rescaling, its acceleration after rescaling is $2k_{\rm prod}(\log a)k_{\rm prod}$, canceled by taking $k=a^{-2}k_{\rm prod}$. The positive lower bound on $a$ makes (12) a diffeomorphism of $\mathbb R$ onto $\mathbb R$; $k^t=1/a$ never vanishes.

Two points of this curve at conformal times $\eta_1<\eta_2$ have round distance exactly $\eta_2-\eta_1<\pi$. A future-directed absolutely continuous timelike curve between them would have spatial speed strictly smaller than its conformal-time derivative almost everywhere. Its spatial length would therefore be strictly smaller than this distance. This proves achronality, even allowing a competing curve to leave the hemisphere in the full universe.

By (1) the integrand is $G_{kk}=-2Y/a^2$. The functions $H$ and $Y$ are bounded by their rational expressions on $-1\leq T\leq1$ and the lower bound on $Q$. Hence $\int |G_{kk}|\,d\ell\leq2\|Y\|_\infty L$. Put $v(\eta)=1/a(t(\eta))$. It vanishes at both endpoints and $dv/d\eta=-H$. Integrating $\dot H/a=(H/a)^{\displaystyle\cdot}+H^2/a$ with $H/a\to0$ gives the closed FRW identity

$$
\mathcal I=-2\int_{\mathbb R}\frac{Y}{a}\,dt
=2\int_{-L/2}^{L/2}\left(v^2-\left(\frac{dv}{d\eta}\right)^2\right)d\eta.
\tag{13}
$$

Strict negativity follows directly by expanding a square. With $v'=dv/d\eta$ one has

$$
(v'+v\tan\eta)^2=(v')^2-v^2+(v^2\tan\eta)'.
$$

Since $L<\pi$, $\tan\eta$ is bounded on the closed interval and the boundary term vanishes. Equality would force $v=v_0\cos\eta$, impossible because $v$ is positive inside and vanishes at endpoints where $\cos\eta>0$. Thus $\mathcal I<0$. This proves the first assertion of Theorem 1; dropping the test on $f$ and weakening WEC to NEC gives the other two. In [5, Theorem 3(b)] the full round geometry has bounded scalar polynomial curvature invariants by the bounded curvature blocks, and both $\int H^2dt/a$ and $\int dt/a^3$ are finite by the scale floor and finite $L$. That convergence criterion alone does not supply the strict sign.

The mechanism is visible in (4). Since $\dot W/a$ vanishes at the ends, integration gives $\int N\,dt/a=-2\int YF\,dt/a\geq0$. In contrast (13) says $\int Y\,dt/a>0$. In particular $Y$ must change sign: a pointwise argument based on $Y$ having one sign could not produce these examples.

**Chart versus extension.** Other null geodesics starting near the omitted equator reach it in finite affine time. A fixed spatial point at round distance $h_{\rm cut}$ from the equator at conformal times $\pm2h_{\rm cut}$ (choose $2h_{\rm cut}<L/2$) bounds a diamond containing a sequence at time zero tending to the missing equator along the normal arc. Thus the chart is neither complete nor globally hyperbolic. No cut is needed for the tensor signs: by homogeneity they hold on the entire $\mathbb R\times S^3$. There every conformal-time slice is Cauchy, since a causal curve ending at an interior time has a spatial limit by the speed bound and can be extended. Along **any** affine geodesic, $E=a^2|dZ/d\ell|_\gamma$ is constant and $(dt/d\ell)^2=E^2/a^2-g(k,k)$. The floor on $a$ bounds both velocities, even for spacelike geodesics. At a finite endpoint the phase point stays in a compact set, so the smooth geodesic equation continues it. The full smooth time-oriented spacetime is therefore also $C^0$-inextendible by [14, Theorem 1] (global hyperbolicity **and** timelike completeness). This is not a statement about the hemisphere or about a single global conformal chart.

**Why the half-floor matters (analytical).** The [synthesis, v8 §4.3, (28)–(29) and half-floor argument](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md#L707-L761) gives a stronger comparison than the five failed tests. Let $a>0$ be smooth on all cosmic time with full unit round slices, $\alpha<0$, $C_\star=2\beta+4\alpha>0$, $N\ge0$ and $F\ge1/2$ everywhere. A null line requires $L\le\pi$: its spatial projection traverses the conformal strip, and an arc longer than $\pi$ admits a timelike shortcut. Under these assumptions **only closed de Sitter is possible**, without imposing regularity at conformal infinity.

Indeed $2|\alpha|Y\ge C_\star X-1/2$. If strict excess $C_\star X>1/2$ occurs, orient time so $H\ge0$ there. The inequalities $\dot H=Y+v^2>0$, $\dot X=2HY\ge0$ preserve the excess, forcing at least linear growth of $H$, then $\dot H\ge C_\star H^2/(4|\alpha|)$, impossible on a half-line. Thus $S_X=\sup X\le1/(2C_\star)$. Center conformal time on the strip, let $v=1/a$, $v'=dv/d\eta=-H$ and $T_\eta=\tan\eta$. Bounded $v'$ gives endpoint limits of $v$, both zero since $\int d\eta/v$ diverges at either end. For $m_X>\sqrt{S_X}$, $\arcsin(v/m_X)$ is 1-Lipschitz by $(v')^2+v^2=X$. Measuring from the nearer end and taking $m_X\downarrow\sqrt{S_X}$ yields $v^2\sec^2\eta\le S_X$. Hence
$$
\Xi=(v'-vT_\eta)^2+2v^2T_\eta^2+6v^2
\le2X+4v^2\sec^2\eta\le6S_X.
$$
Set $r_{\rm cl}=v^2Y'-4vv'Y=v\dot W$ and
$$
\mathscr L=2\alpha r_{\rm cl}+2v(v'+vT_\eta)
-2C_\star\left[v(v')^3/3+v^3v'+(T_\eta^3/3+T_\eta)v^4\right].
$$
Differentiate using $Y=-v(v''+v)$, $r_{\rm cl}'=\ddot W-H\dot W$ and (4):
$$
\mathscr L'=N+\tfrac23(3-C_\star\Xi)(v'+vT_\eta)^2+4|\alpha|Y^2\ge4|\alpha|Y^2.
$$
This uses the **nonstrict** bound $C_\star\Xi\le3$. Since $v',vT_\eta$ are bounded, $\mathscr L=2\alpha r_{\rm cl}+O(v)$. If $\mathscr L<0$ anywhere, monotonicity gives $r_{\rm cl}\ge c_0>0$ near the left end. Integrate $(Y/v^4)'=r_{\rm cl}/v^6$ from $\eta$ there to a fixed nearby interior point. Take the first conformal length $v(\eta)/(2\sqrt{S_X})$: $0<S_X<\infty$, the length tends to zero so the segment fits, and $|v'|\le\sqrt{S_X}$ gives $v\le3v(\eta)/2$ throughout it. Thus $Y(\eta)\le O(v^4)-c_1/v$ for some $c_1>0$, contradicting $Y\ge-1/(4|\alpha|)$. Time reflection reverses $\mathscr L$ and excludes positive values too. Thus $Y=0$, and the two zero ends force $L=\pi$, $v=v_0\cos\eta$ and $\mathcal I=0$. This argument does not establish a general half-floor theorem on arbitrary charts, static walls, or at $C_\star\le0$.

## 6. How far the construction goes

### 6.1. Beyond the finite table (computer-assisted, not a Lean root)

Together §§4–5 give $7\le r\le28$, with $F\ge1/500$ and in fact the stronger bounds in §4.4. A fixed dimensionless shape cannot suffice for $r\to\infty$. Otherwise either $B$ has a bounded subsequence, giving in the limit $A=0$, $F\ge0$, $-2YF\ge0$, or along a subsequence $B\to\infty$, giving $F/B\to-2\bar X<0$. In the first case (13) forces a nonempty open set $Y>0$ where $1-2B\bar X=0$. Constancy of $X$ there in end units forces $H=0$ by $\dot X=2HY$, contradicting $Y=-a^{-2}$. This also rules out a finite list of fixed shapes.

For contrast the [large-ratio family, §1](../anec/round2/afgap.md) varies the shape. In (5)–(9) replace the interpolation by
$$
0<u\le37/2000,\quad A=-u,\quad B=(1+11u/5-57u^2/4)/2,\quad
c^2=u/|\alpha|,\quad K=1,\quad q=1+u\,q_a+u^2q_b.
$$
Ascending coefficients of $2000q_a$ and $100q_b$ are $(-7400,16180,-2174,-1880,389)$ and $(-415,668,5020,-2246,-4027)$. Their unscaled means in (7) are $-77617/256000,-193/12800$, so $L<\pi$. The strictly decreasing $B/u$ covers $[16573167/592000,\infty)$, overlapping Table 1.

For a reproducible bivariate check, remove the exact factors first. For each polynomial $p_{\rm test}$ below of $u$-degree $d_u$, form for every $0\le i\le d_u$
$$
\sum_{j=0}^i \frac{\binom{i}{j}}{\binom{d_u}{j}}
 (37/2000)^j [u^j]p_{\rm test}(u,x).
$$
Apply §4.4's strict test in $x$ to these polynomials. The following depths suffice (degrees are in $u,x$):

| $p_{\rm test}$ | degrees | depth |
|:--|:--|--:|
| $q$ | $2,4$ | 0 |
| $P_F/u$ | $9,17$ | 0 |
| $P_\rho,\ P_\rho-(1-x)P_N$ | $18,34$ | 0 |
| $P_N/u^2$ | $16,33$ | 4 |
| $11q^2\pm Y_0/u$ | $7,17$ | 0 |

Thus $f>F>0$ and $0<N<\rho$ at finite time, with the same line proof and residual DEC. More precisely, on the closed branch
$$
 \frac{46280499}{32000000}\le 3(1-B)<\rho(t)/c^2\le\rho(0)/c^2<3/2,\qquad \rho+3p<0 .
$$
Indeed $q-2(1-x)q_x>0$ by unsplit controls, so conservation gives strict decrease outwards to the vacuum value, minimized at $u=37/2000$. The central value decreases from the excluded $u=0$ limit: check $4q_uP_\rho-q\partial_uP_\rho>0$ at $x=0$. Check $2P_\rho-3(1-x)P_N>0$ for the pressure sign. Both tests use unsplit controls at actual degrees. These are bounds on the residual in rate units, not a density floor independent of rescaling.

**Sharp coupling floor for each member.** At $x=1$, $\bar X=1$, $\bar Y=0$, so $F_\infty=1+4u-2B=u(9/5+57u/4)$. To locate the infimum, not just prove positivity, form
$$
G_*=\frac{P_F-F_\infty q^2}{u(1-x)}.
$$
The numerator vanishes identically at $u=0$ (then $\bar X=1$) and at $x=1$. After exact division the bidegree is $(9,16)$. Apply the displayed $u$ transform with degree 9, then §4.4's normalized transform with degree 16 in $x$, **without splitting**. The minimum of the $10\cdot17$ coefficients is at indices $(9,16)$:
$$
\frac{4960602824518294153646926749}{3276800000000000000000000000}>\frac32.
$$
An alternative reproduction uses $j_q=q-2(1-x)dq/dx$, $X_0=xj_q^2+(1-x)q^4$ and $Y_0=(1-x)[qj_q+2x(q\,dj_q/dx-j_q\,dq/dx)-q^4]$. Interpolate $[(4u-2B)(X_0-q^2)+2uY_0]/[u(1-x)]$ at $u=1,\ldots,10$ and $x=0,-1,\ldots,-16$ before transforming; those nodes are for polynomial arithmetic only. Thus $F-F_\infty=u(1-x)G_*/q^2>0$ at finite time. The exact infimum $F_\infty$ is approached in both tails but never attained. Since $r=B/u$, $r\inf F\to9/10$; there is no common floor as $r\to\infty$.

**Global rates on the varying family.** The [varying-profile calculation](../../logs/20270102T120003Z.md#global-rates-on-the-varying-round-family) gives
$$
 3/2<3B\le\mathcal B<1.601,\qquad
 2.1354745<D_1<2.1558493,\qquad
 5.8698401<D_2<13546/2195 .
$$
The amplitude lower bound uses the ends. For the upper test compare both signs of $3B(X_0+Y_0),B(3X_0+Y_0),6uW_0$ with $1.601q^2$ at depth 4. Neither joint test survives. Using only $|\alpha|$ instead would multiply the rates by $r^{-j/2}$, sending both to zero. Coverage of $r\ge7$ is sufficient, not a threshold below seven.

Here is a rational reproduction of the extrema. Put $\mathsf z=1-x$, $L_n b=q b_x-n q_x b$, and
$$
 \mathcal Y=Y_0/u,\quad \mathcal V=L_2\mathcal Y,\quad
 \mathcal Z=2\mathsf z[(1-3x)q\mathcal V+2x\mathsf z L_3\mathcal V].
$$
Then $(\bar Y,\mathscr D\bar Y,\mathscr D^2\bar Y)/u=(\mathcal Y/q^2,2T\mathsf z\mathcal V/q^3,\mathcal Z/q^4)$. Evaluate the scaled polynomials at zero deformation only by continuity. Write $[b]_0=b(u,0)$. All following positivity checks use the two transforms above, unsplit at actual separate degrees after affine restriction. Check
$$
 -[\mathcal Y]_0q^2\pm\mathcal Y[q]_0^2,\qquad
 [\mathcal Z]_0q^4\pm\mathcal Z[q]_0^4
$$
strictly after dividing the vanishing choices by $x$. Thus both absolute even maxima are uniquely central. In $D_2=B[\mathcal Z]_0/(-[\mathcal Y]_0[q]_0^2)$ the denominator is positive and the derivative numerator is strictly negative by the same test. Substitution gives the excluded upper limit and the attained minimum $5.8698401483\ldots$.

For $D_1^2$ maximize $B_d/C_d$ in $x$, where
$$
 P_d=B[q]_0^4,\quad M_d=[\mathcal Y]_0^2,\quad
 B_d=4x\mathsf z^2\mathcal V^2P_d,\qquad C_d=q^6M_d .
$$
Check $\mathcal Z>0$ on $[0,.13]$, $\mathcal Z<0$ on $[.16,.4]$, and $-\mathcal Z_x,\mathcal V>0$ on $[.13,.16]$. Also $4C_d-B_d>0$ on $[.4,1]$ with the reverse sign at $.14$. Thus the signed first derivative on the future half rises from zero to a unique peak and then decreases up to $.4$; even its absolute value there and beyond cannot compete. At that peak the parameter derivative of the squared rate has the sign of
$$
 G_d=((\partial_uP_d)M_d-P_d\partial_uM_d)\mathcal V q
       +2P_dM_d(q\partial_u\mathcal V-3\mathcal V q_u).
$$
On $[.13,.16]$ check $(G_d)_x\mathcal Z_u-(G_d)_u\mathcal Z_x>0$ (bidegree $44,49$). Dividing by $-\mathcal Z_x$ shows $G_d$ strictly increases along the peak. In the boxes below check $\mathcal Z$ positive on the left $x$ face and negative on the right, and $d_{\rm lo}^2C_d<B_d<(d_{\rm lo}+10^{-7})^2C_d$ throughout.

| $u$ | endpoints of $10^{11}x$ | $d_{\rm lo}$ |
|:--|:--|:--|
| $0$ | $13462752395,13462752396$ | $2.1358119$ |
| $[.0019178826,.0019178827]$ | $13657569871,13657569885$ | $2.1354745$ |
| $.0185$ | $15136032627,15136032628$ | $2.1558492$ |

At the lower and upper $u$ faces of the middle box narrow the scaled $x$ intervals to unit width starting at $13657569874,13657569884$ respectively. The same $\mathcal Z$ signs hold; $G_d$ is strictly negative on the first interval and positive on the second. Thus the minimum is interior and unique in $u$; the largest deformation gives the maximum. These are global norms on the specified profiles, not pointwise ratios at zeros or estimates for perturbations.

**Where the floor is lost.** Let $u_*>0$ solve $9u_*/5+57u_*^2/4=1/500$. The floor increases strictly in $u$, while $(B/u)'=-1/(2u^2)-57/8<0$. Thus on this family, including its sign reversal in Appendix A, $F\ge1/500$ holds exactly up to and including
$$
r_*=2+\frac{499}{1000u_*},\qquad 455.016<r_*<455.017.
$$
Indeed $1+4u_*-2B=1/500$; substitution of $499/[1000(r-2)]$ into the floor polynomial gives values above and below $1/500$ at the two displayed rational endpoints. Together with the five finite rows this supplies the floor throughout $[7,r_*]$ for either sign choice. Its loss beyond $r_*$ is not a nonexistence theorem.

### 6.2. Residual matter and energy conditions

There is more than a formal subtraction for these backgrounds. In gravitational units reconstruct a minimally coupled canonical scalar separately for each profile:
$$
\partial_\perp\varphi=\sqrt N,\qquad
V(\varphi)=\rho-N/2\quad\text{(closed)},\qquad
V(\varphi)=-(\rho-N/2)\quad\text{(mirror)}.
$$
The stress $\nabla_a\varphi\nabla_b\varphi-g_{ab}[(\nabla\varphi)^2/2+V]$ then equals the residual in (4) or (15). Strict $N>0$ at finite points makes $\varphi$ monotone, so $V$ is single-valued; divergence gives $(\Box\varphi-V_{,\varphi})\nabla_b\varphi=0$, hence the scalar equation. At either end put $h_{\rm end}=\sqrt{1-x}$. Then $N/c^2=h_{\rm end}^2 P_N/q^4$ with the quotient analytic in $h_{\rm end}^2$ and strictly positive at zero. Since $|\partial_\perp h_{\rm end}|=c h_{\rm end}\sqrt{1-h_{\rm end}^2}$, $d\varphi/dh_{\rm end}$ is regular and nonzero there. The field has finite limits, and the potential extends analytically past each. This is reconstruction, not a single preassigned potential for all ratios or a stability theorem.

For example, writing $\kappa_{\rm end}=P_N(1)/q(1)^4>0$, conservation gives $\rho=\rho_\infty+3c^2\kappa_{\rm end}h_{\rm end}^2/2+O(h_{\rm end}^4)$, while $(\varphi-\varphi_\infty)^2=\kappa_{\rm end}h_{\rm end}^2+O(h_{\rm end}^4)$. Thus $V_{,\varphi\varphi}$ tends to $2c^2$ in the closed model and $-2c^2$ in the mirror.

**A limiting homogeneous mode.** Take one strict, unloaded closed reconstruction and fix one smooth extension of its potential. The expanding end is a boundary equilibrium $H=c$, $U=\dot\varphi=V_{,\varphi}=0$, $V=3c^2(1-B)$, not a further finite-radius solution. Since $\dot U=-2HU$, first take the invariant linear subspace $\delta U=0$. The scalar modes have exponents $-1,-2$ in $ct$, and their stress has zero first variation. For $\delta H/c\propto e^{\sigma_H ct}$,
$$
 \delta(\bar X,\bar Y,\bar W)=(2,\sigma_H,4+\sigma_H)\delta H/c,\qquad
 \frac{\delta\rho}{6c\,\delta H}=1-2B+u(\sigma_H^2+3\sigma_H)
$$
by (4). Conservation gives $\delta N=-\sigma_H\delta\rho/3$, so setting this density variation to zero also solves the pressure equation. There is no growing root in this sector on the five rows or §6.7's stated weak segments ($2B<1$). On §6.1, $(1-2B)/u=-11/5+57u/4<0$: the positive root is about $.54606$ at $37/2000$ and tends to $.60950$ as $u\downarrow0$.

The quadratic has precedents. In the flat, radiation-free constant-rate equation [3, pp. 8–9, (27), (31)–(32)] put $M_P^2=1/G_{\rm N}$, $\beta=-16\pi G_{\rm N} b_{\rm CS}$ and $\alpha=8\pi G_{\rm N} c_{\rm CS}$; no small-$\Lambda$ approximation is needed. In Koksma–Prokopec [27, pp. 3, 6, 13–14, (2)–(3), (24)–(26), (54)–(57)] put $\beta=-16\pi G_{\rm N} b'$, $\alpha=8\pi G_{\rm N}(b''-2b'/3)$. At their constant rate $c$ the radicand in (56b,c) divided by $c^2$ is $9/4-g_H$, $g_H=(1-2B)/u$. Their extra root (56a) is barotropic, not our constrained scalar. The trace mass squared $-1/\alpha$ instead compares **zero Euler coefficient and fixed trace source**. The auxiliary-field bounce conditions and numerical evolutions in [28, pp. 9–12, (31)–(37), §4.2.1] use different data, including an even auxiliary branch in (36); they are not this initial-value problem.

**Constrained homogeneous evolution (analytical).** Use only the unreduced isotropic closed system. In $(H,\dot H,\ddot H,U,\varphi,\pi_\varphi)$ evolve $\dot U=-2HU$, $\dot\varphi=\pi_\varphi$, $\dot\pi_\varphi=-3H\pi_\varphi-V_{,\varphi}$ and solve $N=\pi_\varphi^2$ for $H'''$ by (4), coefficient $2\alpha\ne0$ even at the waist. The derivative of $\rho-\pi_\varphi^2/2-V$ is $-3H(N-\pi_\varphi^2)$, so the zero constraint propagates. On each tail it solves for $\ddot H$ (coefficient $-6\alpha H$); its derivative recovers the null equation. The resulting five-variable flow is smooth across $U=0$. Linearizing the constraint at the outward equilibrium, write $h_c=\delta H/c$, $w_c=\delta U/c^2$ with primes in $ct$ (reflect time and velocities at the past end). Substitution gives
$$
 w_c'=-2w_c,\qquad h_c''+3h_c'+g_H h_c=(1-g_H/2)w_c .
$$
Thus $h_c+w_c/2$ satisfies the homogeneous quadratic; curvature adds a $-2$ mode, not a free integration constant in the density.

* On the five rows and strict interiors of the two 667 segments, all five outward eigenvalues have negative real part. Each end attracts a neighborhood: if the linear propagator is bounded by $M_c e^{-b_c t}$ for $t\ge0$, $b_c>0$, bound the smooth remainder by $\epsilon$ times displacement on a small ball. Variation of constants and Grönwall give decay at rate $b_c-M_c\epsilon>0$ until first exit, precluding exit for sufficiently small data. Choose both entry times far out, then use finite-time continuous dependence through the middle in the **undivided** system. A relatively open set of constrained data about the given solution reaches both neighborhoods. Positive $U$ persists. Keep outward expansion above $c/2$ there: the remaining conformal width costs at most $2\sqrt{U_{\rm entry}}/c$ per end. Hence $L<\pi$ persists, as do $f,F,V>0$ by compact and end margins. The scalar obeys DEC, the scale has a positive floor and the curvature is bounded. Recenter conformal time on the strip, not necessarily at the minimum; §5 gives the same line, strict total sign and complete full sphere. The strict amplitude and derivative failures persist on shrinking the neighborhood: central probes vary continuously and the tail $Y$ is uniformly small. This does not place two chosen rates in one fixed theory.
* On §6.1 the expanding **orbit**, not just the equilibrium, has a growing constrained linear solution. In $ct$ the reduced variational matrix differs from its limit by $O(e^{-ct})$ by the analytic endpoint expansions. Factor out the exponential of the positive root. The shifted constant propagator is bounded forward, with a simple zero mode and exponentially decaying complement. Start on its unit zero eigenvector sufficiently late: the propagator bound times the tail integral of the matrix error can be made arbitrarily small. The integral equation then bounds the rescaled solution by twice the propagator bound and its zero-mode projection stays within $1/2$ of the initial vector; the stable convolution tends to zero. The mode has nonzero metric component and continues to any finite earlier slice by the undivided variation. This proves neither boundedness at past infinity nor nonlinear blowup.

Neither assertion treats weak scalar contacts, spatial perturbations, state response or reduction of order. The attracting case preserves the geometry and scalar inequalities, **not** the exact profiles' field-transfer criterion; see §6.6. In particular the following table concerns the profiles, not their perturbations.

**Table 3.** Global pointwise conditions on the five finite rows and §6.1 family, including their natural extensions. “No” means fails somewhere. Transfers are finite, nonnegative and closed only; equality does not imply scalar realizability (§§6.5, 6.7). The closed residual and assignment tests include §6.7's two weak 667 segments. Assign the entire Euler term to the field with **any constant** $a_q$; §6.6 defines the inclusive thresholds $\delta_N,\delta_D$ for $\delta_r=C_r/\beta$. A reconstructed scalar has the signs of the residual it realizes.

| Geometry and tensor | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|
| Closed residual or its reconstructed scalar | yes | yes | yes | no |
| Static residual or its reconstructed scalar | yes | no | no | yes |
| Either total $G=S$ | no | no | no | no |
| Either specified $T^Q$ | no | no | no | no |
| Either nonzero signed term in $T^Q$ separately, either geometry | no | no | no | no |
| Positive radiation alone (§6.4) | yes | yes | yes | yes |
| Closed residual after transfer, $0\le C_r\le C_{r,\max}$ | yes | yes | yes | no |
| Closed residual after transfer, $C_r>C_{r,\max}$ | no | no | no | no |
| Enlarged model, finite rows, $0\le C_r<C_Q$ | no | no | no | no |
| Enlarged model, finite rows, $C_r\ge C_Q$ | yes | yes | yes | no |
| Enlarged model, §6.1, any finite $C_r\ge0$ | no | no | no | no |
| Enlarged model, 667, below / from $\beta\delta_N$ at $a_q=\alpha$ | no / yes | no / yes | no / yes | no / no |
| Closed $Q_q,\mathcal M$ and nonzero $T^Q-Q_q$ separately, no transfer | no | no | no | no |
| Matched sum $\mathcal M$ at any load | no | no | no | no |
| $Q_q+T_{\rm rad}$, $\delta_r<\delta_N$ (includes the whole residual budget) | no | no | no | no |
| $Q_q+T_{\rm rad}$, $\delta_N\le\delta_r<\delta_D$ (if nonempty) | yes | yes | no | no |
| $Q_q+T_{\rm rad}$, $\delta_D\le\delta_r$ | yes | yes | yes | no |
| Zero tensor, including vanishing compensation | yes | yes | yes | yes |
| Independent unspecified quantum state or boundary stress | unknown | unknown | unknown | unknown |

The total has a negative null contraction somewhere by (13), and there $T^Q_{kk}\le G_{kk}<0$. Each of the other three conditions implies NEC by continuity. Closed residual SEC fails by the negative tail limit of $\rho+3p$; the mirror signs follow from (15). For every fixed $a_q$ and finite transfer the field tends to a vacuum of density $3Bc^2>0$, excluding SEC. The transferred field includes both §6.5 assignments at feasible one-unit weights; for $a_q=\alpha$ the enlarged-model rows give the separate above-ceiling result. The comparison cosine of §5 is not a short-strip example: $G,T^Q$ have positive vacuum densities $3X,3\beta X^2$ and pass NEC, WEC and DEC but fail SEC. For the residual vacuum $3X(1-\beta X)$ the same holds if positive; zero passes all four and a negative vacuum passes only NEC and SEC.

To check the separate pieces, extract the coefficients of $u,B$ in $P_N$ in (8) **at fixed shape** ($A=-u$). They are the residual responses; the model terms have the opposite signs. On the five finite rows their signs at $x=0,1/2$ are respectively $(-,+)$ and $(+,-)$ by substitution. On §6.1's family substitute the shape **after** extraction and divide each coefficient by the shape parameter $u$ (an exact factor). The degree-15 controls of §6.1 at the same points lie respectively in $(-87,-76),(92,124)$ and $(-36,-26),(43,48)$. Thus neither signed piece passes NEC, even if multiplied by a negative constant. Appendix A preserves the two normal null coefficients individually. Zero tensors satisfy all four nonstrict tests.

### 6.3. Free fields, finite subtraction and scales

Take $\hbar=c_{\rm light}=1$, $\ell_P^2=G_{\rm N}$, and multiply physical stresses by $8\pi G_{\rm N}$. For real conformal scalars, Dirac fermions and Maxwell vectors in numbers $n_s,n_D,n_v$, [7, (3.4)–(3.9)], [4, (2.13), (4.1)–(4.3)] and [11, (2.3)–(2.9)] give
$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}
(n_s+6n_D+\nu n_v,\ n_s+11n_D+62n_v)+(\Delta\alpha,0).
$$
A Majorana fermion counts as half a Dirac field. The vector coefficient is $-18$ in [7], $+12$ in [4]; [11, after (2.8)] contrasts point splitting or zeta regularization with dimensional regularization. For an addition $\lambda\int\sqrt{-g}R^2$ to the matter effective action and $T_{ab}=-2(\delta S_{\rm matter}/\delta g^{ab})/\sqrt{-g}$, (1) and [4, (2.13a)] give $\Delta T_{ab}=2\lambda H^{(1)}_{ab}$ before gravitational rescaling, hence $\Delta\alpha=-12(8\pi G_{\rm N})\lambda$. Changing this subtraction cannot reverse $\beta$.

Equivalently the same **full** action coefficient on the gravitational side contributes $-16\pi G_{\rm N}\lambda H^{(1)}$ on the left, by inverse-metric variation. Moving it to the right gives the same net shift. With field coefficient $a_q$ and gravitational coefficient $\lambda_g$ the effective box entry is $\alpha=a_q-96\pi G_{\rm N}\lambda_g$. Count a term once, not on both sides. This fixes the sign for a compensated change of assignment below.

For $(12,0,1)$ without a further shift the pairs in the displayed units are $(-6,74)$ and $(24,74)$. The first gives $r=37/3$; the second is outside Theorem 1 unless shifted, for example by $-30$ units ($\lambda=1/(1152\pi^2)$). For $m_{\rm copies}$ copies in the first prescription, $u=2044287/98150000$ by (5), so
$$
 c^2\ell_P^2=60\pi u/m_{\rm copies}\simeq3.926/m_{\rm copies},\qquad
 R(0)\ell_P^2=6[2.64+(1000/680)^2]c^2\ell_P^2\simeq113.13/m_{\rm copies}.
$$
One copy gives $a(0)\simeq0.3432\ell_P$ and trans-Planckian scalar curvature on this measure. Replication lowers the curvature in Planck units, not any of the dimensionless obstructions above. Neither prescription with nonnegative multiplicities gives the mirror's $\beta<0$. In [18, pp. 438–439, (1)–(4)] the photon weights are $k_2=62,k_3=-18$ with signature $(+---)$; that perturbation calculation includes nonlocal vacuum polarization, not a stability result for (6). A change of prescription compensated by the opposite renormalized gravitational shift keeps the effective pair fixed. An uncompensated action change instead changes (1).

**Perturbative selection versus the exact law.** Simon [15, p. 3730, §§V–VI] distinguishes quantum origin from the separate requirement of genuinely small corrections. In [16, pp. 3314–15, (26)–(29), §V] the first-order constraint (28) about **flat space with vacuum matter** removes the extra terms in the linearized action, leaving nonnegative quadratic energy. The text after (29) distinguishes nonzero cosmological constant. Neither that argument nor the first-order radiation-plus-$\Lambda$ substitutions of Parker and Simon [12, (3.5)–(3.11), dividing by $\dot a$ at (3.8)] are imposed in (4), which retains all derivatives even at a turn.

The closer comparison is Simon's particle-free, homogeneous, isotropic calculation [17, pp. 1954–55, (6)–(10); pp. 1957–58, (32)–(38)]. With his coefficients subscripted by S, the two brackets in his (9) are $2H\dot W-YW$ and $X^2$ for unit closed curvature. Comparing **only that Friedmann equation** with $\rho/3=\Lambda/3$ in (4) gives $\alpha=6(\alpha_{\rm S}+\beta_{\rm S})$, $\beta=-\gamma_{\rm S}$. At $\Lambda=0$ his unreduced (10) has $X=1/\beta$, $Y=0$. His perturbatively expandable matterless branch instead uses $\widetilde\Lambda=\Lambda(1-\gamma_{\rm S}\Lambda/3)$ to first order and the closed cosh in (38). Neither branch is our reconstructed residual. There is no control here of omitted corrections or semiclassical applicability [1].

The leading constraint and its derivatives alone do not select this cosh branch. In unit-radius units, $a\equiv1$, spatial curvature $+1$, $\Lambda=3$ satisfy [17, (32)] and its differentiated versions (33)–(34), yet $2H\dot W-YW=1$, not zero. The static metric fails the leading spatial equation ($G_{ij}+\Lambda g_{ij}=2g_{ij}$). This checks the limitation of differentiating a constraint at zero expansion, not a new vacuum solution. Similarly, in the flat radiation illustration [12, v1 (3.12)–(3.14)], substitution of (3.13) leaves a **minus** before $\tilde\alpha_3/\tilde a_0^6$ in the first-order equation, versus the displayed plus. We use neither sign as a premise; the journal printing is unchecked.

The Friedmann comparison is **not** a tensor or action dictionary. On the off-shell unit static cylinder, $R=6$, $R_{ab}R^{ab}=12$, $R_{tt}=0$ and curvature derivatives vanish. The three printed tensors [17, (3)–(5)] then have time components $-18,-6,+3$. Thus (6)–(7) divided by three give $1-\Lambda/3-6\alpha_{\rm S}-2\beta_{\rm S}+\gamma_{\rm S}$ on the left, whereas (9) gives $-6\beta_{\rm S}$ in place of $-2\beta_{\rm S}$. Separately, tracing the second tensor as printed in [17, (4)] and [12, v1 (2.4)] with a single $-R^{cd}R_{cadb}$ yields $R_{ab}R^{ab}-2\Box R$, not the $-2\Box R$ required by the one-third relation stated after [12, (2.4)]. These are checks of displayed expressions, not a proposed correction or inference about which normalization was used in a calculation. We do not rely on either second tensor.

### 6.4. Vacuum normalization is not an extra radiation budget

A trace match leaves a traceless state term [7, (3.2)]. In the homogeneous isotropic conserved class the difference at fixed trace has pressure one third its density, hence density $C_r/a^4$ by conservation. There is a specific **tensor** comparison: [4, (4.1)–(4.3)] writes closed Robertson–Walker stress as conformal vacuum plus radiation. With their signs converted and zero *extra* radiation, the vacuum formula is (1) in their prescription; a finite shift must transform the whole tensor.

On the Einstein static universe $Y=-X=-a^{-2}$ and (4) gives $T^Q_{tt}=3(\alpha+\beta)/a^4$. In units $\ell_P^2/(360\pi a^4)$ the scalar and Majorana entries are $6,51/2$; the vector gives $132$ versus $222$. The difference $90$ is precisely the local shift; comparing to a fixed $132$ in the second prescription would create a spurious $-90$ radiation offset. A consistent counterterm changes both sides of a vacuum comparison. Neither a separately added Casimir energy nor a universal choice of integration constant follows from the trace. In [11, (2.15)–(2.16) and following text] the vacuum constant equals half **their** dimensionless counterterm parameter; this is not an extra $C_r$. Their (2.27)–(2.28) give closed de Sitter, with $Y=0$, $L=\pi$. We do not establish a globally Hadamard realization with these subtractions on the sphere, its restriction to the chart or boundary data on the static sector.

In particular, Parker and Simon [12, v1 p. 13, immediately after (3.5)] include a nonlocal order-$\hbar$ Casimir contribution in their reference radiation density $\rho_0$ for closed curvature. Their $\rho_0$ cannot simply be identified with the extra radiation in [4, (4.1)]. Without matching both state and subtraction, neither set it to zero by that identification nor add a second vacuum contribution to (1).

For a **changed split** at fixed closed metric move positive radiation from the residual to the model. This is not a term in (1). The new residual has density $\rho-C_r/a^4$ and null sum $N-4C_r/(3a^4)$. The transferred radiation by itself satisfies all four conditions. The old $\rho\ge N$ ensures residual WEC and DEC as long as NEC survives; SEC still fails in the tails. The exact NEC limit is
$$
C_{r,\max}=\tfrac34\inf a^4N,\qquad
\delta_*=\frac{C_{r,\max}}{\beta}
=\inf_{0\le x<1}\frac{3K^4 P_N}{4B(1-x)q^8}.
$$
For the five rows and each fixed member of §6.1 the quotient diverges at the tails and is positive at finite times, so there is positive tolerance. The variable family has $\delta_*=O(u^2)$ already by evaluating at zero, so no fixed positive fraction works throughout it. On either weak segment of §6.7 the same argument works in its strict interior, but **both endpoints have $C_{r,\max}=0$**: $N=0$ at a finite time. This includes the waist contact admitting a scalar without radiation.

**Table 4.** Endpoint tolerances, not extrema over interpolants. Each entry $j$ brackets $10^6\delta_*$ strictly between $j$ and $j+1$. The last columns give rational upper-test locations and sufficient depths for the lower test, in left/right order.

| Recipe | Left $j$ | Right $j$ | $x$ | Depth |
|:--|--:|--:|:--|:--|
| $10$–$14$ | 4799 | 5092 | $0,0$ | 2, 1 |
| $14$–$20$ | 8527 | 7070 | $117/1024,0$ | 7, 0 |
| $20$–$28$ | 8111 | 5996 | $83/1024,0$ | 6, 0 |
| $7$–$17/2$ | 3653 | 3627 | $0,0$ | 3, 1 |
| $17/2$–$10$ | 5570 | 6018 | $0,0$ | 2, 0 |

Apply the strict §4.4 check to $3\cdot10^6 K^4 P_N-4jB(1-x)q^8$; at $j+1$ it is negative at the displayed $x$. Thus at the **ten endpoints** $.00080<C_{r,\max}c^2<.002854$ and $.36\%<\delta_*<.853\%$. At fixed fraction this polynomial is affine in $(A,B)$. Consequently **0.4% preserves NEC on every interpolant of four recipes**, whereas **0.39% breaks it throughout the $K=616$ recipe** (both ends fail at $x=0$). In particular the two choices at $17/2$ differ. Do not interpolate the critical fractions themselves: for $K=760$, $\theta=1/2$, $r=30773/1873$, the same test passes at $j=8769$ with depth 6 and fails at $8770$ at $x=1093/10000$. This interior tolerance exceeds **all ten** endpoint values.

**Over all five interpolations (computer-assisted).** At fixed $x$ the pointwise ceiling in parts per million is the affine combination of the endpoint ceilings with right weight $w_{\rm mix}=\theta B_1/B$, not $\theta$. Taking the infimum over $x$ gives a concave function of this weight, not necessarily maximized at an endpoint. The maxima and minima exist: the pole at $1$ is uniform on each compact row by §4.4, so one can minimize over a common compact subinterval.

* The **maximum** of $10^6\delta_*$ lies strictly between $8875$ and $8876$. For the lower bound take $K=760$, $w_{\rm mix}=7381/10000$, i.e. $r=1400000/77857$. Divide the two endpoint test polynomials for $j=8875$ by their respective $B_i$, mix with this weight and use depth 7. For the upper bound the pointwise ceiling at $x=2113/20000$ increases with $w_{\rm mix}$, while that at $x=0$ decreases. Both are below $8876$ at the stated weight by substitution, so the first bounds the left part of the interval and the second the right. For the other rows test both endpoints at $x=0$ except $K=821$, where $83/1024$ works.
* In the **absolute dimensionless** normalization, $10^9 C_{r,\max}c^2$ has minimum in $(804467,804468)$ and maximum in $(2853624,2853625)$. Replace $10^6$ by $10^9$ and $B$ by 1 in the test (not in $P_N$), and use the original $\theta$. The lower check at $804467$ takes depth 3 for all endpoints; $804468$ fails at the right center of $K=616$. The left end of $K=821$ passes $2853624$ at depth 12. For the global upper check use $2853625$ and $x=0,2113/20000,203331/2500000,0,0$ respectively on both ends in Table 4 order.

These enclosures are for the five recipes only. They test NEC; the additional sign $p-C_r/(3a^4)\le0$ gives DEC up to the same threshold. Above it the residual fails all four conditions. These are algebraic margins, not energies inferred for any state.

**The model's threshold is different.** Before transfer its density and null sum are $d_Q=3X-\rho$, $n_Q=-2Y-N$. After transfer they increase by $C_r/a^4$ and $4C_r/(3a^4)$ respectively. On the finite rows $d_Q>0$, $2d_Q-n_Q>0$ and $a^4n_Q$ is minimized only at the center. For reproduction let
$$
 P_d=3X_0 q^2-P_\rho,\qquad
 P_n=-2q^2 Y_0/\mathsf z-P_N,\qquad \mathsf z=1-x.
$$
Then $d_Q/c^2=P_d/q^4$, $n_Q/c^2=\mathsf z P_n/q^4$. At the ten ends use the unsplit strict controls of §4.4 for
$$
 P_d,\qquad 2P_d-\mathsf z P_n,\qquad
 \frac{P_n(x)q(0)^8-P_n(0)\mathsf z q(x)^8}{x}.
$$
Both divisions are exact. All three tests interpolate by affinity. Thus on each finite row the enlarged model first satisfies NEC at
$$
 C_Q=-\tfrac34 a(0)^4 n_Q(0),\qquad
 .472<\frac{C_Q}{\beta}=-\frac{3K^4P_n(0)}{4Bq(0)^8}<.642.
$$
For the last inequalities clear $B>0$ before interpolating. From onset inclusive the positive density and density-minus-pressure give WEC and DEC, since radiation improves both. SEC still fails: $d_Q\to3Bc^2>0$ and the enlarged null sum tends to zero. This onset is far above $C_{r,\max}$, and at no transfer do both sides obey NEC.

On §6.1's varying family the end value of $Y_0/(u\mathsf z)$ has controls above $1.51$ by the same parameter transform (degree 7). For each fixed $u>0$ the negative term $-2Y$ in $n_Q$ is therefore bounded above by a strictly negative multiple of $\mathsf z$ near the ends, and $N\ge0$. No finite $O(\mathsf z^2)$ radiation addition repairs the model's NEC.

**Changing shape (§6.1).** Let $J_{\rm rad}(x)=\tfrac34[u^2]P_N(u,x)$. Then $3P_N/(4u^2q^8)$ converges uniformly to $J_{\rm rad}$, with $J_{\rm rad}(1)=654003/10000>0$. After division by $1-x$ the minimizers stay away from $1$ by comparison with the bounded center value. Therefore
$$
.164904282<\lim_{u\downarrow0}\frac{C_{r,\max}c^2}{u^2}
=\min_{0\le x<1}\frac{J_{\rm rad}(x)}{1-x}<.164904283 .
$$
Use §4.4 at depth 18 on $10^9J_{\rm rad}-164904282(1-x)$ and test the next integer at $1618989/12500000$. The limit of $\delta_*/u^2$ is **twice** this value because $B\to1/2$. The asymptote is not a finite-$u$ bound.

### 6.5. Saturating an energy inequality versus realizing a scalar

Repeated field values at a turn already occur in van Holten [24, §8, (113)–(116)], where the Hubble function branches and a signed square-root coordinate separates the branches. Here we test a prescribed null sum after subtracting radiation, not the novelty of scalar inversion.

At every strictly subcritical transfer the new null sum is positive and its leading tail is unchanged: $a^{-4}=O((1-x)^2)$ for fixed profile. Section 6.2 therefore reconstructs a scalar with a new potential. At equality let $g_N=a^4N$, $n_*=a^{-4}(g_N-\min g_N)$. A homogeneous, minimally coupled canonical scalar with a smooth single-valued potential and no exchange must satisfy
$$
n_*=\dot\varphi^2,\qquad \ddot\varphi+3H\dot\varphi+V_{,\varphi}=0.
$$
At a nondegenerate minimum in time, $\dot\varphi=0$, $\ddot\varphi\ne0$ and differentiation gives $\dddot\varphi=-3H\ddot\varphi$. Thus
$$
-9H=\frac{\dddot n_*}{\ddot n_*}
=\frac{\dddot g_N}{\ddot g_N}-12H .
$$
Conservation multiplied out at a turn does **not** by itself imply this condition. We use it only as a necessary test; existence requires a single-valued potential on both branches. The same obstruction holds for any finite collection of homogeneous canonical fields with a smooth joint potential and no external forcing. At a zero of the sum of squared speeds every velocity vanishes, so every differentiated potential force vanishes there. The second and third derivatives of that sum are then $2\sum_i\ddot\varphi_i^2$ and $-18H\sum_i\ddot\varphi_i^2$. This uses a nondegenerate time zero; the existence constructions below use just one field.

Here is a rational test, including the [corrected exclusion and turn calculation](../../logs/20261228T220002Z.md#which-radiation-transfer-is-optimal) and [independent interval controls](positive-coupling.review7.md#4-radiation-manuscript-results-versus-external-leads). Put $\mathsf z=1-x$, $P_{\rm den}=\mathsf z q^8$, $M_{\rm rad}=750000K^4P_N/B$ and $T_{\rm ppm}=M_{\rm rad}/P_{\rm den}=750000g_N/\beta$. Subscripts $x$ denote differentiation. Define
$$
\begin{aligned}
D_{\rm rad}&=\mathsf z q M_{{\rm rad},x}+(q-8\mathsf z q_x)M_{\rm rad},&
T_{{\rm ppm},x}&=D_{\rm rad}/(\mathsf z^2 q^9),\\
J_{\rm turn}&=2x\mathsf z q D_{{\rm rad},xx}
 +[(3-4x)q-30x\mathsf z q_x]D_{{\rm rad},x}.
\end{aligned}
$$
At a nondegenerate stationary point in $0<x<1$, $g_{N,xxx}/g_{N,xx}=D_{{\rm rad},xx}/D_{{\rm rad},x}+4/\mathsf z-18q_x/q$. Using $\dot x=2c\sqrt x\,\mathsf z$ on the future half and $H=c\sqrt x(1-2\mathsf z q_x/q)$, the necessary condition $\dddot g_N/\ddot g_N=3H$ becomes $J_{\rm turn}=0$.

* **Off-center controls.** Take respectively $K=760$ left, $821$ left and $760$ at $\theta=1/2$. For $x_0=117/1024,83/1024,1093/10000$ respectively, restrict to $[x_0-.002,x_0+.002]$. On its two exterior intervals in $[0,1]$ the polynomial $M_{\rm rad}(x)P_{\rm den}(x_0)-M_{\rm rad}(x_0)P_{\rm den}(x)$ is strictly positive by §4.4 with depth 8. On the indicated interval $D_{{\rm rad},x},J_{\rm turn}>0$ without splitting. Thus a global minimum lies strictly inside, is nondegenerate and obstructs the scalar even though DEC holds.
* **Center controls.** At the other eight endpoints use the same comparison with $x_0=0$, divide exactly by $x$, and test strictly on $[0,1]$ to depth 3. The center alone minimizes and $n_*=t^2$ times a positive even analytic function near zero. Choose the odd signed square root as velocity. The field and potential along the trajectory are even, analytic in $t^2$ and the field has nonzero derivative in $t^2$ there. Invert locally in $t^2$, then use monotonicity on $t>0$ and reflection. The scalar equation extends through zero by continuity and the tails work as before. Thus equality is not universally obstructed.

**Which case controls the optimum?** For $K=760$, $1/r=(1-w_{\rm mix})/14+w_{\rm mix}/20$. At weights $.737,.739$ the respective point tests at $2113/20000,0$ are below 8875. Their slopes and §6.4 confine every maximizer to this weight window. Set $I_x=[.10,.11]$. At both window ends the following strict tests pass after affine restriction to each indicated interval, with no subdivision:

1. $D_{\rm rad}>0$ on $[0,.01]$; $M_{\rm rad}-8876P_{\rm den}>0$ on $[.01,.10]$ and $[.11,1]$. The stronger **8876**, not 8875, excludes a third controlling minimum.
2. On $I_x$, $D_{{\rm rad},x},J_{\rm turn},\partial_{w_{\rm mix}}M_{\rm rad}>0$ and $D_{\rm rad}(.10)<0<D_{\rm rad}(.11)$.

These inequalities persist by affinity. Only the decreasing center value and the strictly increasing minimum on $I_x$ can control the optimum (the positive weight slope is uniform there). Both are continuous. To bracket their crossing use the center comparison polynomial above **without** dividing by $x$: at weight $.738137691947$ it is negative at $.10562681$; at $.738137691948$ it is positive throughout $I_x$ by depth 14. This proves uniqueness within the five recipes. Substituting the weight bounds into the center value and ratio gives
$$
17.981945531<r<17.981945532,\qquad
8875.34147136<10^6\max\delta_*<8875.34147138 .
$$
The simultaneous off-center minimum violates the scalar condition. For one field or any finite canonical collection as above the best fraction is therefore the **same supremum but not a maximum**, allowing the potential to vary. This test does not cover external exchange, noncanonical kinetic terms or spatially varying fields.

**One unit above a specified scalar reference (conditional).** This is a separate comparison for $n_s$ identical real massless conformal scalars, not the vector list. Kontou and Meda [19, (59)–(63), (67), (69a), (79), Prop. 3.1 (92)–(96)] assume a closed four-dimensional FLRW interval, $C^4$ scale and a sufficiently regular homogeneous isotropic state at zero mass and $\xi_{\rm conf}=1/6$. Their first tensor $I_{\rm KM}=-H^{(1)}$ and their third tensor is ours. Before gravitational rescaling, one copy gives
$$
 -\frac{H^{(3)}}{2880\pi^2}+
 \frac{6\alpha_{\rm KM}+1/(2880\pi^2)}{6}\,I_{\rm KM}
 +\text{radiation of density } C_\omega/a^4 .
$$
Use their $C_\omega=0$ reference [19, (119)–(121)]: the unit Einstein cylinder ground state restricted to the conformal time strip with **full round slices**, temporal modes $e^{-ik_{\rm mode}\eta}/\sqrt{2k_{\rm mode}}$, $k_{\rm mode}=1,2,\ldots$, and the conformal factor $1/a$ at each field insertion. The static density per copy is already $(1/(480\pi^2)+18\alpha_{\rm KM})/a^4$. Sanders [20, (24), Theorem 3.1 (32)–(33)] treats symmetric two-point functions on the *static* cylinder, requiring $m^2+\xi_{\rm conf} R>0$ (here 1 at unit radius). Restricting observables of the ambient field to the hemisphere does not specify autonomous boundary dynamics there.

The pure quasifree representation [19, (60)–(63)] describes the reference; we do **not** apply that pure quasifree ansatz to a number excitation. Conformal transport on the image [25, Lemmas 2.1–2.4] preserves the microlocal condition, not a choice of finite stress subtraction. The excitation below adds a smooth bisolution, with an additional factor $1/[a(\eta)a(\eta')]$ on the physical strip, so only its two-point difference enters the point-split stress.

Fix the lower-order couplings. To match (1) set
$$
 \beta=\frac{n_sG_{\rm N}}{360\pi},\qquad
 \alpha_{\rm KM}=-\frac{1+1/r}{17280\pi^2}\quad\text{per copy}.
$$
This is a stress coefficient of $I_{\rm KM}$, not the full-action $\lambda$. It gives $\alpha=-\beta/r$; alternatively leave $\alpha_{\rm KM}=0$ and put $\lambda_g=n_s(1+1/r)/(34560\pi^2)$ on gravity, **not both**. Only the first choice assigns the entire net curvature term to the field.

Excite the normalized constant harmonic $1/\sqrt{2\pi^2}$ of frequency 1 by one number quantum in **one** copy. The two ladder contributions of weight $1/2$ give the smooth cylinder two-point increment $\cos(\eta-\eta')/(2\pi^2)$. For $\chi_{\rm cyl}=a\phi_{\rm field}$, the improved density [20, (6)] on this mode combines the time terms into $(\dot\phi_{\rm field}+H\phi_{\rm field})^2/2$ and adds $\phi_{\rm field}^2/(2a^2)$. Thus the physical difference is $a^{-4}$ times the difference of $\langle((\partial_\eta\chi_{\rm cyl})^2+\chi_{\rm cyl}^2)/2\rangle$. Both diagonal expectations increase by $1/(2\pi^2)$. Hence $C_r=4G_{\rm N}/\pi$ and $C_r/\beta=1440/n_s$. This two-point calculation requires no factorization of higher moments. A convex mixture scales the increment continuously; it is **not** a least positive expectation.

The optimum places the first admissible integer for this prescribed unit on the five rows at $162248$ (required ppm about $8875.357$ at $162247$, $8875.302$ at $162248$). At this count the feasible weights in row 760 form a closed interval by affinity:
$$
[.738036404,.738143418]\subseteq [w_-,w_+]\subset(.738036403,.738143419).
$$
Test $n_s M_{\rm rad}-1440\cdot10^6P_{\rm den}$ at the two inner weights using strict depths 17 and 8. At the left outer weight and zero weight it is negative at $13845/131072$; at the right outer weight and unit weight it is negative at zero. The true endpoints straddle the unique crossing above. Thus only the off-center minimum binds at $w_-$ and only the center binds at $w_+$. At the latter $D_{\rm rad}(0)>0$ gives the simple zero in $x$ needed for the odd velocity construction. The [scalar-compatible interval](../../logs/20261229T130002Z.md#a-scalar-at-the-integer-threshold) is precisely **$(w_-,w_+]$**, not the closed energy interval. Strict interior slack follows by concavity and the strict inner trials.

Here $1/B=(1-w_{\rm mix})/.31206+w_{\rm mix}/.30340$ and $c^2\ell_P^2=360\pi B/162248$, giving $.04615598<c\ell_P<.04615606$ and $.0491771<R(0)\ell_P^2<.0491774$ by $R(0)/c^2=6[2.116+(1000/760)^2]$. The dimensionless costs of §4.5 persist. The calculation is conditional on the stated reference and subtraction. Changing weight changes $r$ and the tuning; it gives neither a general species bound nor a controlled state-plus-gravity solution.

**The potential need not have a regular limit.** For a strict closed reconstruction put $n_\varphi=\dot\varphi^2>0$. Differentiate the scalar equation and divide by $\dot\varphi$:
$$
 V_{,\varphi\varphi}=-\frac{\ddot n_\varphi}{2n_\varphi}
 +\frac{\dot n_\varphi^2}{4n_\varphi^2}-3\dot H-\frac{3H\dot n_\varphi}{2n_\varphi}.
$$
Increase the transfer on a fixed profile to one of the quadratic time zeros tested above, or approach either weak endpoint on either affine rate segment of §6.7 from its interior, with a finite nonzero limiting $c$. Evaluate at the **fixed limiting $x$**. The cleared null test is affine with nonzero slope there, and the zero is simple in $x$ at the waist or double in the interior. Thus $n_\varphi$ vanishes linearly in parameter distance, $\dot n_\varphi=O(n_\varphi)$ and $\ddot n_\varphi$ tends to a strictly positive value. Hence $V_{,\varphi\varphi}\to-\infty$, even when a separate smooth odd-velocity solution exists at equality. This is not the mass at time infinity.

No fixed $C^2$ potential on a neighborhood of a common compact field range can supply such a sequence. Conversely, for **finitely many** strict profiles translate the completed field intervals apart, multiply their smooth extensions by cutoffs equal to one near each interval with disjoint supports, and sum. This gives a common smooth potential chosen *after* selecting the profiles, not a preassigned theory or a state change.

### 6.6. Separating a field contribution at fixed coefficients

Start with the **unloaded baseline** $C_r=0$; only the transfer tests below change it. At each fixed closed geometry and net pair assign $Q_q=T^Q[a_q,\beta]$ to the field, with the full $\beta>0$ and constant $a_q$. This leaves $T^Q-Q_q$ as a local curvature term. The residual plus field is $\mathcal M=S_{\rm cl}+Q_q$, generally not $G$. For an isotropic tensor write its null coefficient as its contraction divided by $(k^t)^2$. Define
$$
 \mathcal H=4WY+2(\ddot W-H\dot W),\qquad
 N=-2Y+4\beta XY+\alpha\mathcal H .
$$
The **original** residual box part is $\alpha\mathcal H$. The null coefficients of $T^Q-Q_q$ and $\mathcal M$ are respectively
$$
 -(\alpha-a_q)\mathcal H,\qquad -2Y+(\alpha-a_q)\mathcal H.
$$
The first is the negative of the **change** in residual from $G-Q_q$ to $G-T^Q$, not the negative of the original box part. In particular at $\alpha=-\beta/10$, $a_q=-9\beta/31$ it equals **$(59/31)\alpha\mathcal H$**. For $K=680$, at $x=0,1/2$ respectively, the original/difference pairs divided by $c^2$ are approximately $(-.123856,-.235726),(+.062486,+.118925)$; for 615 they are $(-.155255,-.295485),(+.071125,+.135368)$. Section 6.2 proves the sign changes.

**Two average thresholds.** Write $I_{\mathsf T}=(\pi c^2)^{-1}\int\mathsf T(k,k)\,d\ell$ with the affine normalization (12). Set $p_q=-a_q/\beta$, $\Delta=Bp_q-u$, and let $m_Y,m_{XY},m_{WY}$ be integrals of $\bar Y,\bar X\bar Y,\bar W\bar Y$ in $d\eta/\pi$. Since $\dot W/a$ vanishes at both ends, the integrated Hessian term vanishes. Hence
$$
 I_G=-2m_Y,\qquad I_{Q_q}=4B(p_qm_{WY}-m_{XY}),\qquad
 I_{\mathcal M}=-2m_Y+4\Delta m_{WY}.
$$
Equation (13) gives $m_Y>0$. The coefficient of $\beta$ in §5's $\mathscr L'$ identity integrates to zero on these profiles (the primitive vanishes at both short ends), so $\int XY\,d\eta=\int\Xi(v'+vT_\eta)^2d\eta/3\ge0$. Also $m_{WY}-2m_{XY}$ is the strictly positive integral of $\bar Y^2$. Put
$$
 p_m=\frac1r+\frac{m_Y}{2B m_{WY}},\qquad
 p_f=\frac{m_{XY}}{m_{WY}}.
$$
On the five recipes, §6.1 and the two weak 667 segments, $1/r<p_m<p_f<1/2$: $p_f-p_m=I_{S_{\rm cl}}/(4Bm_{WY})>0$ since $N\ge0$ and is positive on an open interval even at contact. Both unloaded averages increase in $p_q$, vanishing at $p_m$ for matter and $p_f$ for the field. In particular $a_q\ge\alpha$ gives $I_{\mathcal M}\le I_G<0$ and $I_{Q_q}<0$. Positive matter and negative field averages can coexist, not the reverse. A positive average alone gives no pointwise energy test.

**Finite rows.** At a fixed positive Euler total, $p_q$ for an unshifted nonempty list in §6.3 is an Euler-weighted mean of individual ratios. The maximum $9/31$ is the $-18$ Maxwell assignment when admissible, not a bound for arbitrary finite field-side subtractions. Here are [the five comparisons](../../logs/20261229T130002Z.md#a-sign-change-without-changing-shape) at that assignment, in Table 4 order. Each displayed value has error below $10^{-8}$; the entries are at the two **coefficient endpoints**, not fitted extrema over geometries.

| $K$ | $I_{\mathcal M}$ left, right | $I_{Q_q}$ left, right |
|:--|:--|:--|
| 680 | $.001305669,\ .006468029$ | $-.015877196,\ -.015317180$ |
| 760 | $.006038678,\ .008370005$ | $-.006815056,\ -.006625931$ |
| 821 | $.006682466,\ .007645838$ | $-.002186027,\ -.002153964$ |
| 616 | $-.012183110,\ -.006333722$ | $-.025251042,\ -.024374499$ |
| 615 | $-.011863656,\ -.007931216$ | $-.030339402,\ -.029526489$ |

The normalized signs extend by affinity in $(u,B)$ along each row. At the waist the matter null coefficient divided by $c^2$ lies between $-.84$ and $-.50$ at all ten ends by (8) and the displayed null formula, hence throughout by the same affinity. Subtracting $N>0$ makes the field coefficient still smaller. These pointwise failures extend to the other unshifted lists since $\mathcal H(0)>0$ on these rows. The difference tensor fails NEC whenever nonzero by the separate box test. This proves Table 3's assigned signs without claiming a Maxwell state.

**No constant split repairs NEC.** Put $h_Q=\mathcal H/c^4$; by (8), $q^4h_Q=4W_0Y_0+2(W_2-hW_1)$. In units $c^2(k^t)^2$ the matter **deficit** (negative contraction) is $2\bar Y-\Delta h_Q$. On all six fixed shapes, including 667, $h_Q$ has signs $+,-$ at $x=0,.30$ respectively; direct rational substitution gives $2\bar Y-h_Q/8>.026$ at both. Use the first point for $\Delta\le1/8$, the second otherwise. On §6.1 use $0,.60$ and split at $-1/4$: after cancellation the degree-15 parameter controls of $+h_Qq^4/u,-h_Qq^4/u$ respectively exceed $76,31$ and those of $(2\bar Y+h_Q/4)q^4/u$ exceed $1.50,1.84$. These contradictions require no floor.

Wherever $\mathcal M$ fails NEC so does $Q_q$ if the residual obeys NEC. A **matched transfer** replaces $(S_{\rm cl},Q_q)$ by $(S_{\rm cl}-T_{\rm rad},Q_q+T_{\rm rad})$, where $T_{\rm rad}$ has density $C_r/a^4$ and pressure one third as large. The sum, its integral and the compensation are unchanged. The field inference survives through $C_{r,\max}$ inclusive, not by this argument beyond it. Independent additional radiation or a change of Euler allocation is a different problem.

**Field thresholds after transfer.** Set $\delta_r=C_r/\beta$, $J_a=(ca)^{-4}=\mathsf z^2q^4/K^4$, $j_Q=4\bar X\bar Y$, $d_{\Box}=(3YW-6H\dot W)/c^4$. By (4) the unloaded field density and null sum in units $Bc^2$ are
$$
 d_a=3\bar X^2+p_q d_{\Box},\qquad n_a=p_q h_Q-j_Q .
$$
Radiation adds $\delta_r J_a,4\delta_r J_a/3$ respectively. Thus, with suprema over $0\le x<1$,
$$
 \delta_N=\max\{0,\tfrac34\sup(-n_a/J_a)\},\qquad
 \delta_D=\max\{\delta_N,\tfrac32\sup((n_a-2d_a)/J_a)\}.
$$
The first tests NEC, the second also tests density minus pressure. NEC suffices for WEC on the exact shapes below: $H/c=T(q-2\mathsf z q_x)/q>0$ on the expanding half, so by conservation the loaded density decreases weakly to 3; use evenness on the other half. The vacuum limit excludes SEC. Finite onset is inclusive even if a supremum is only approached at infinity.

**Strict separation and its hypothesis.** On the five recipes, both weak segments of 667 and each §6.1 profile,
$$
 0\le\delta_*<\delta_N\le\delta_D\le+\infty .
$$
Indeed choose a finite probe where the **sum** deficit $2\bar Y-\Delta h_Q$ is positive, as above. At this same point the field's required fraction minus the residual's allowed fraction is
$$
 \frac{3}{4J_a}\left(-n_a-\frac{N}{Bc^2}\right)
 =\frac{3(2\bar Y-\Delta h_Q)}{4B J_a}>0 .
$$
Taking a supremum on the field side and an infimum on the residual side can only widen the gap. This also covers zero residual budgets. A negative **total** average alone is not the probe argument for an arbitrary split.

Initial residual NEC alone is insufficient. On closed de Sitter $a=c^{-1}\cosh(ct)$, $X=c^2$, $Y=h_Q=j_Q=N=0$, $L=\pi$. Take $0<B<1$, so the residual density is $3X(1-B)>0$ (even $F>0$ holds for $\alpha<0$, $B<1/2$). Both field and residual are positive vacua at zero load; $\delta_N=\delta_D=\delta_*=0$. Every positive matched transfer breaks residual NEC. There is no strict deficit of the sum, and the Einstein integral is zero. This uses the geometry of [11, (2.27)–(2.28)], not their particular vacuum normalization.

To decide finiteness, put $y_e=1+4q_x(1)/q(1)-q(1)^2/K^2$. Differentiation gives $\bar Y=y_e\mathsf z+O(\mathsf z^2)$; $\dot X=2HY$ gives $\bar X=1-y_e\mathsf z+O(\mathsf z^2)$ and likewise $\bar W=2-y_e\mathsf z+O(\mathsf z^2)$. Since $\mathscr D\mathsf z=-2T\mathsf z$, $h_Q=-4y_e\mathsf z+O(\mathsf z^2)$. Hence
$$
 n_a=-4(1+p_q)y_e\mathsf z+O(\mathsf z^2),\qquad d_a\to3.
$$
A negative linear term cannot be repaired at order $\mathsf z^2$. Otherwise the NEC objective is bounded above, including at cancellation, and the pressure objective always tends to $-\infty$. Both thresholds are therefore finite exactly as follows:

* On all six fixed shapes and the five-pair hull below, $y_e<0$, requiring $a_q\le\beta$. In order 680, 760, 821, 616, 615, 667 the minima of the degree-matched controls of $q-2\mathsf z q_x$ are $379,522,639,269,262,1778/5$. At one, $q+4q_x<0$ by substitution. These two signs persist under mixing.
* On §6.1, $y_e>0$ by §6.4's end test, requiring $a_q\ge\beta$. Unsplit $(2,4)$ controls of $q-2\mathsf z q_x$ exceed $.6262$. Among nonempty unshifted lists only pure scalars pass this existence test here, whereas all pass on the fixed shapes, by the Euler-weighted means in §6.3's dictionary.

**The varying family can separate field NEC and DEC.** On §6.1 at $u=37/2000$, $p_q=-1000$, $\delta_r=6000$, the cleared $q^4(n_a+4\delta_rJ_a/3)/\mathsf z$ passes strictly in four leaves, but $2d_a-n_a+2\delta_r J_a/3$ at $173/200$ lies in $(-6.734,-6.733)$. This gives the middle field row of Table 3, not a physical state. The five-pair hull behaves differently, as proved below.

**All-scalar assignment on §6.1 (computer-assisted).** For $p_q=-1$ define $\mathcal J_a=q^4(j_Q+h_Q)$ using (8), $\mathcal G_a=\mathcal J_a/(u\mathsf z^2)$, and subscript $e$ for evaluation at $x=1$. The division is exact by the tail cancellation and the $u=0$ cosine. The NEC cost at each point is $3u\mathcal G_a/(4q^8)$. Here is a certificate for the supremum, the pressure margin and monotonicity. Use §6.1's transform without splitting, at the indicated degrees, **after** division and differentiation. Each last entry bounds the least control below as a fraction of the positive constant term.

| Polynomial | Degrees in $u,x$ | Lower bound |
|:--|:--|--:|
| $\mathcal G_{a,e}$ | $15,0$ | $1$ |
| $(\mathcal G_{a,e}q^8-\mathcal G_a q_e^8)/\mathsf z$ | $23,31$ | $1$ |
| $q^4(2d_a-n_a)$ | $16,34$ | $.8379$ |
| $q_e\partial_u(B\mathcal G_{a,e})-8B\mathcal G_{a,e}\partial_u q_e$ | $18,0$ | $.8839$ |

Thus only the end gives the supremum, the unloaded pressure margin is positive and
$$
 \delta_D=\delta_N=\frac{3u\mathcal G_{a,e}}{4q_e^8},\qquad
 \frac{B\delta_N}{u}\ \text{increases strictly from }189.834\ \text{to a value in }(439.26748,439.26749).
$$
Indeed $\mathcal G_{a,e}(0)=63278/125$ and the last row tests the derivative after clearing $q_e^9$. This is an order-$u$ cost in $c^2 C_r$, versus order $u^2$ available from the residual (§6.4). At $37/2000$ the required transfer is about **15.69 times** $\beta$, not percent. The net assignment $a_q=\alpha$ never reaches field NEC here.

**Scope of the probe bounds (computer-assisted).** The waist test does not extend to the convex hull of the five original $(K,q)$ pairs: three parts 821 to one part 616 with $\Delta=-7$ pass both old probes. For common nonnegative weights summing to one, $q/K$ is an average reweighted by $K$, so $q>0$, $L<\pi$ and §5's complete full sphere and negative total integral persist. This does **not** interpolate residual signs or $F$. At $x_1=.01,x_2=.40$ form the two entries of each column
$$
 \mathbf c_i=K^4q(x_i)^4,\qquad
 (\mathbf h_i,\mathbf y_i,\mathbf j_i)=\mathbf c_i(h_Q,2\bar Y,4\bar X\bar Y)(x_i).
$$
Write $[\cdot,\cdot]$ for the determinant in the displayed column order. Expand (8) with the weighted $K,q$ before setting the sum of weights to one. All 495 degree-eight coefficients of $\mathbf h_1,-\mathbf h_2$ are positive. For each of the 4845 degree-sixteen monomials, the coefficients of
$$
 [\mathbf h,\mathbf c],\qquad [\mathbf h,\mathbf y]-.04828[\mathbf h,\mathbf c],\qquad [\mathbf h,\mathbf j]-.203[\mathbf h,\mathbf c]
$$
are positive ([expansion and coefficient ratios](../../logs/20261231T140003Z.md#independent-synthesis-checks)). Weight the two probes by $-h_Q(x_2),h_Q(x_1)$ and normalize. This cancels the box response: the mean matter deficit is $[\mathbf h,\mathbf y]/[\mathbf h,\mathbf c]$, the mean unloaded field deficit $B[\mathbf h,\mathbf j]/[\mathbf h,\mathbf c]$. Thus at least one deficit exceeds $.04828$ for matter and one exceeds $.203B$ for the field, possibly at different points, without assuming residual NEC. Both tensors and the nonzero difference fail all four conditions. The [separate hull optimization](../../logs/20261231T010002Z.md#optimizing-contact) concerns residual NEC **alone**: its reported 821 contact near $r=55.33536$, $B=.34005052$ gives $F(1/4)\simeq-.01131$ by (4). It is not an upper optimum or a witness for the positive-coupling problem here.

**Two trial loads on the five-pair hull.** At fixed geometry, rate and $B>0$, add radiation with constant $C_{r,Q}\ge0$ to the field and subtract radiation with constant $C_{r,D}\ge0$ from the residual in separate tests. Write $\ell_Q=c^2 C_{r,Q}$, $\ell_D=c^2 C_{r,D}$. Only $C_{r,Q}=C_{r,D}=C_r$ is a matched transfer. Put $\mathbf r_i=\mathbf c_i J_a(x_i)=(1-x_i)^2q(x_i)^8$. The two deficits in $c^2$ units are
$$
 a_q c^2 h_Q+B j_Q-\tfrac43\ell_Q J_a,\qquad
 2\bar Y-\alpha c^2 h_Q-Bj_Q+\tfrac43\ell_D J_a .
$$
Cancel the constant box terms separately by the positive weighting above. Field NEC requires the first inequality; adding residual NEC at its own trial load requires the second. Unloaded residual NEC alone gives the third:
$$
 \frac{\ell_Q}B\ge\frac{3[\mathbf h,\mathbf j]}{4[\mathbf h,\mathbf r]},\qquad
 \ell_Q-\ell_D\ge\frac{3[\mathbf h,\mathbf y]}{4[\mathbf h,\mathbf r]},\qquad
 B\ge\frac{[\mathbf h,\mathbf y]}{[\mathbf h,\mathbf j]} .
$$
A [waist case split](../../logs/20270101T220003Z.md#using-the-waist-without-assuming-its-sign) improves the $.01$ tests. At $x_1=0$ ten of the 495 coefficients of $\mathbf h_1$ are nonpositive. If the **evaluated** $\mathbf h_1>0$, use the table below. Expand (8) with weights in order $680,760,821,616,615$ and convolve before subtracting in each determinant. All 495 coefficients of $-\mathbf h_2$ and all 4845 coefficients of each determinant are positive. For each ratio take the least corresponding coefficient ratio, rounded down at twelve places; the evaluated ratio is a weighted mean of these ratios. The first two columns of bounds use denominators $[\mathbf h,\mathbf c]$, with numerators $[\mathbf h,\mathbf y]$ and $[\mathbf h,\mathbf j]$.

| $x_2$ | Sum deficit | Field deficit divided by $B$ | Field fraction | Absolute gap | Unloaded $B$ |
|:--|--:|--:|--:|--:|--:|
| $.37$ | $.063671752738$ | $.261628163759$ | $.103691245583$ | $.024462787713$ | $.201373166330$ |
| $.38$ | $.064222716214$ | $.266501683507$ | $.105467598722$ | $.024408178310$ | $.201332749549$ |
| $.39$ | $.064240595218$ | $.269109642351$ | $.105269039339$ | $.024205362873$ | $.201237200890$ |
| $.40$ | $.063676868888$ | $.269215558739$ | $.104337247857$ | $.023837228038$ | $.201090243574$ |

If $\mathbf h(0)\le0$, cancel between $.01$ and zero, using zero alone at equality. At both points the degree-eight coefficient ratios for $\mathbf y/\mathbf c,\mathbf j/\mathbf c,3\mathbf j/(4\mathbf r),3\mathbf y/(4\mathbf r)$ exceed $.54,1.63,.55,.103$ respectively. For the unloaded test let $s_x$ be the ratio of the pure 615 coefficients of $\mathbf c(x)$ and $\mathbf c(0)$. All coefficients of $\mathbf y(x)-.205\mathbf j(x)+.05s_x\mathbf h(0)$ are positive at both probes. Thus $\mathbf y-.205\mathbf j>0$ there on this branch, forcing $B>.205$ by cancellation.

Consequently the unloaded sum and field have deficits above $.06424$ and $.26921B$ respectively, possibly at different events. Under the respective NEC hypotheses $C_{r,Q}/\beta>.10546759$, $c^2(C_{r,Q}-C_{r,D})>.02446278$ and $B>.20137316$. These are necessary bounds, not optimal loads. The gap excludes a common load on the hull, **including 667**, without assuming unloaded residual NEC. For an untested mixture all four residual signs remain unknown absent further tests; at a successful matched field load all four fail. No interpolation of the changing shape in §6.1 is involved.

**Cost of retaining positive coupling on this hull.** Here vary $A<0,B>0$ independently of the recipe rates, with no load. The [split-simplex test](../../logs/20270101T230003Z.md#a-tighter-bracket-on-the-five-shapes) brackets the infimum of $B$ under residual NEC and $F>0$ between $.20457386584$ and $.204573870$. The same bracket holds if we also require residual DEC and smooth canonical reconstruction. It does not prove the infima equal or attained.

Indeed only $\mathbf h(0)>0$ remains. Set $\mathbf t=K^2q^2$, $(\mathbf X,\mathbf W)=\mathbf t(\bar X,\bar W)$; use subscripts $0,f,n$ for evaluation at $0,.229194,.340012$. All 70 coefficients of $\mathbf W_f$ and all 495 of $-\mathbf h_n$ are positive. Eliminate $A$ between the waist NEC bound $A\mathbf h_0\ge\mathbf y_0-B\mathbf j_0$ and respectively $F_f\ge0$ and residual NEC at $n$. This gives $U_i\le BV_i$ with
$$
 (U_f,V_f)=2\mathbf W_f(\mathbf y_0,\mathbf j_0)-\mathbf h_0(\mathbf t_f,2\mathbf X_f),\qquad
 (U_n,V_n)=\mathbf h_0(\mathbf y_n,\mathbf j_n)-\mathbf h_n(\mathbf y_0,\mathbf j_0).
$$
Split the last two weights into two cones. Substitute $(556472v_m,443528v_m+w_m)$ in the first pair only, $(556472v_m+w_m,443528v_m)$ in the second only, with $v_m,w_m\ge0$. These cover the simplex by comparing the last two weights in the ratio $556472:443528$. Expand by the binomial theorem. All $1820,4845$ denominator coefficients respectively are positive; the least coefficient ratios floored in units $10^{-15}$ are $204573866726668,204573865849895$. This proves the lower bound with just one multiplier probe.

For the upper trial use only 616 and 615 in those proportions, $A=-.0121187395,\ B=.204573870$. In §4.4's strict test $q,q-2\mathsf z q_x,P_\rho-\mathsf z P_N,q^2\pm Y_0$ pass unsplit; $P_N$ and $P_F-10^{-10}q^2$ pass in $10,11$ leaves at depths $9,10$. Thus the upper bound also follows for the stricter class by §6.2; the strict controls permit a small decrease in $B$. Here $L/\pi=157401811579/157582456832$, so §5 applies. The floor is small: $F(.229194)<10^{-8}$. At zero $3B(\bar X+\bar Y)>1.93$, $2B\bar X>1.0798$; using $\|\bar Y\|_\infty<1$ and §4.5's derivative numerators at $x=.1,0$ gives $D_1>.5946,D_2>1.8396$. The residual passes NEC/WEC/DEC, not SEC by its vacuum limit. The total, model, unloaded field, sum and nonzero compensation fail all four by the line and hull tests; each separate curvature term changes null sign at $0,1/2$ by substitution. This is neither a new finite recipe nor a small-and-slow solution.

**Why field NEC buys DEC on this hull (computer-assisted).** This needs a mixed-coefficient calculation, not just six shapes. Use the same cleared columns as functions of $x$, without probe subscripts. Set
$$
 D^{\rm pr}_0+p_q D^{\rm pr}_1=\mathbf c(2d_a-n_a),\qquad
 D^{\rm pr}_0=6\mathbf c\bar X^2+\mathbf j,\quad D^{\rm pr}_1=2\mathbf c d_{\Box}-\mathbf h .
$$
The loaded pressure margin adds $2\delta_r\mathbf r/3$. For each of the 495 monomials in the weights, §4.4 at degree 58 in $x$ gives strictly positive unsplit controls of $3D^{\rm pr}_0-2D^{\rm pr}_1$ and nonnegative controls of $D^{\rm pr}_1$. This covers $p_q\ge-2/3$. For $-1\le p_q\le-2/3$, substitute the NEC lower bound for $\delta_r$ from $x_b=19/20$. It suffices to test
$$
 2(D^{\rm pr}_0+p_q D^{\rm pr}_1)(x)\mathbf r(x_b)
 +\mathbf r(x)(\mathbf j-p_q\mathbf h)(x_b)>0 .
$$
Convolve weight powers **before** testing. At $-2/3$ all 4845 degree-58 lists pass strictly unsplit; at $-1$ the numbers passing with one, two or three leaves by midpoint bisection are $4638,198,9$. Interpolate in $p_q$. Below $-1$ no finite load works by the tail. Hence $\delta_D=\delta_N$; for any finite load the field passes NEC/WEC/DEC but not SEC from finite onset inclusive and fails all four below it.

**Size of the field requirement.** For perspective, minimize $\delta_N$ over this hull and nonempty unshifted field lists of §6.3, with one vector prescription per list. There is no residual or coupling constraint, no fixed Euler count and no restriction on separate gravitational compensation. These are fractions of $\beta$, **not percentages**:

| List class | Minimum | Unique shape and ratio $p_q$ | Controlling point |
|:--|:--|:--|:--|
| $-18$ | $8481195135888357/24800000000000000$ | 615, $9/31$ | waist |
| $+12$ | $156869317169759487/242187500000000000$ | 821, $-6/31$ | waist |
| scalars alone | $8538734011822152152/22692580995753387$ | 821, $-1$ | end limit |

Here is a [rational certificate](positive-coupling.review17.md#4-transfers-contacts-and-the-667-distinction). For a proposed minimum $d_{\min}$ form $3(\mathbf j-p_q\mathbf h)-4d_{\min}\mathbf r$. At the two vector ratios and $x=0$ all 495 coefficients in the weights are positive except the winning pure power, zero. For $-18$ all are positive at $p_q=-1$ with the same proposed minimum. For $+12$ use the waist down to $-1/3$ (all positive there), then $.05$ from $-1/3$ to $-1$ (all positive at both ends). Affinity covers the Euler-weighted means; only pure vectors reach the respective vector ratios. For the scalar row divide by $\mathsf z^2$ before evaluating at one; again only the winning coefficient vanishes. For attainment negate the test polynomial at the winning shape and divide by $x\mathsf z$ for vectors or $\mathsf z^3$ for scalars. At actual degree all remaining controls are strictly positive without subdivision. Thus the scalar load works globally although no finite point maximizes its objective.

The scalar minimum is sensitive to the assignment. Put $p_q=-1+\epsilon_q$, $\epsilon_q\downarrow0$, $\Phi=3(\mathbf j-p_q\mathbf h)/(4\mathbf r)$ and denote the scalar minimum by $\Phi_0$. On 821 Taylor division at $\mathsf z=0$ gives
$$
 \Phi=\Phi_0-a_z\mathsf z-b_z\epsilon_q/\mathsf z+O(\mathsf z^2+\epsilon_q),\quad
 a_z=\frac{8680032973014105681380}{1611173250698490477},\qquad
 b_z=\frac{645193037388352}{35512646315733}.
$$
The strict scalar gap away from this end and a trial at $\mathsf z=\sqrt{\epsilon_q}$ force the maximum into the tail. Multiplying the derivative by $\mathsf z^2$ gives $-a_z\mathsf z^2+b_z\epsilon_q+O(\mathsf z^3+\epsilon_q\mathsf z^2)$, strictly decreasing there by analyticity after pole removal. Thus $\mathsf z=\sqrt{b_z\epsilon_q/a_z}+O(\epsilon_q)$ and the hull minimum is $\Phi_0-2\sqrt{a_z b_z\epsilon_q}+O(\epsilon_q)$. Indeed test every shape at this same 821 maximizer, taking its value for $d_{\min}$ and dividing by $\mathsf z^2$. Since $\epsilon_q/\mathsf z\to0$, the 494 strict coefficient gaps persist and the pure 821 coefficient stays zero. This is a one-sided limit, not a continuous change of occupation in a fixed list.

On the disjoint varying family use $0,.60$ instead, dividing $\mathbf h,\mathbf y,\mathbf j$ by $u$ before taking brackets, leaving $\mathbf c$ unchanged. The ratios with numerators $[\mathbf h,\mathbf y],[\mathbf h,\mathbf j]$ now bound deficits in units $u,uB$ respectively. They are also the minima over the free box split of the maximum deficit at these two points, since equalizing the opposite-slope deficits attains their weighted mean **for each tensor separately**. For reproduction in $2000u/37$, the denominator has degree 23 and is positive by unsplit controls. For the two degree-26 numerators subtract respectively $2.1433460348,4.2870891628$ times that denominator and apply §4.4 at degree 30, depth 14 (15 leaves each). Evaluation at $.058652982448,.056394980405$ respectively bounds the infima above by the same decimals plus $10^{-10}$ ([independent contact brackets](../../logs/20261231T010002Z.md#optimizing-contact)). These are scaled two-probe bounds, not whole-profile optima or a uniform unscaled loss as $u\to0$.

**What persists under constrained perturbations?** Fix one strict unloaded background on a finite row or in the interior of either 667 segment, and the same potential extension and coefficients as in §6.2. Test radiation algebraically **after** solving that system, not as a new dynamical source. Use the threshold formulas with suprema over all proper times, without assuming reflection. The opposite signs of $h_Q$ and the strict two-probe sum deficit at the split $\Delta=1/8$ persist at the same two finite times by continuity. Thus no constant split permits a matched repair there either. This does not preserve the field threshold itself.

At either end let $s_e$ increase outwards in rate units from a late entry, $t_e=e^{-s_e}$, $\bar H=d\log a/ds_e$, $\bar U=U/c^2$, $\bar N=N/c^2=(d\varphi/ds_e)^2$. The remaining barred curvatures are unchanged by reflection. Here $g_H=(1-2B)/u>3$ by the endpoint bounds ($2B+3u<1$). The metric pair has exponents $-3/2\pm i\sqrt{g_H-9/4}$. Underdamped attraction itself is familiar [27, (54)–(57); 30, §IV (19)–(21), flat barotropic case]. The issue is whether its oscillation survives the field assignment.

The following coordinates are local to **one end**. Diagonalize the five-variable linearization over $\mathbb C$, pairing conjugate coordinates. Use pure scalar eigenvectors with field and outward velocity entries $(1,-1),(1,-2)$; the other three have zero scalar entries. The repeated $-2$ is semisimple by §6.2. The only possible quadratic resonance is slow scalar squared into a $-2$ mode. The curvature equation contains $\bar U$ as a factor. Moreover the pure slow square is absent in **both** scalar projections: the slow eigenvector has zero linear metric part in the damping term, and $V_{,\varphi\varphi\varphi}=0$ by the odd field displacement and even potential in $h_{\rm end}$. Thus there is no resonant forcing.

Set every free resonant change to zero. Remove a nonresonant monomial of coefficient $a_{\rm mon}$ in component $k$ by adding that monomial times $-a_{\rm mon}/(\sum\lambda_i-\lambda_k)$ to the coordinate, where the sum counts its input exponents. Do this at degrees two then three; cubic sums have real part at most $-3$. In the resulting variables $y'=L_e y+R_e(y)$ with $R_e=O(|y|^4)$, primes in $s_e$. Fix $3/4<b_e<1$. Since the linear flow decays at rate one, choose a small ball where $\|DR_e\|$ times the linear propagator prefactor is less than $1-b_e$. On a smaller closed entry ball §6.2's estimate for the trajectory and its variation then gives uniform bounds $|y|\le C_e|y(0)|e^{-b_e s_e}$, $\|\partial_{y(0)}y\|\le C_e e^{-b_e s_e}$. Consequently
$$
 y_\infty=y(0)+\int_0^\infty e^{-L_e s_e}R_e(y(s_e))\,ds_e
$$
is $C^1$ with derivative identity at zero: the inverse linear flow costs at most $O(e^{2s_e})$ against $O(e^{-4b_e s_e})$ even after differentiation. These are independent local coordinates by the inverse function theorem. Integrating the tail componentwise gives $y=e^{L_e s_e}y_\infty+O(t_e^{4b_e})$, hence $y=O(t_e)$ and, by reinsertion, remainder $O(t_e^4)$. These bounds are uniform on the entry ball and persist under the time derivatives used below by the smooth equation. Undo the polynomial changes by their smooth local inverses. Positive curvature at entry is open; finite-time flow transports this description through the constrained middle. Take a common neighborhood reaching both entry balls, **not** independently prescribed data at two ends.

The exact backgrounds have zero conjugate amplitude ($\bar H-1,\bar U=O(t_e^2)$) and nonzero slow scalar amplitude at both ends. The latter stays nonzero nearby. Vanishing of the former costs two real conditions at one end. With nonzero amplitude, $\bar Y=\bar H'-\bar U$ has a nonzero sinusoid of order $t_e^{3/2}$ since differentiation multiplies the metric amplitude by its nonzero exponent. From (4)
$$
 u h_Q=(-2+4B\bar X)\bar Y-\bar N,\qquad
 n_a=-(2g_H p_q+4)\bar Y+o(t_e^{3/2}).
$$
Neither $\bar N=O(t_e^2)$ nor $J_a=\bar U^2=O(t_e^4)$ controls negative lobes at this order. **Every finite transfer fails field NEC** if even one end oscillates, except at $p_q=-2/g_H$. At that ratio exactly
$$
 n_a=\frac{2[\bar N-2(\bar X-1)\bar Y]}{1-2B}.
$$
The positive leading scalar square of order $t_e^2$ dominates the product $O(t_e^3)$ at both ends. Also $2d_a-n_a\to6$. Thus some finite load gives field DEC: the remaining interval is compact with $J_a>0$. This exceptional repair holds throughout a sufficiently small constrained neighborhood, unlike the exact shapes' general scalar repair.

On a nonoscillatory end write $\varphi-\varphi_e=A_s t_e+D_s t_e^2+O(t_e^3)$, $A_s\ne0$. Only a pure slow square could alter the coefficient at order two on inversion. By the two scalar projections and the zero-shear convention above, neither inverse scalar component contains it. Thus $A_s,D_s$ are precisely the two independent scalar entries of $y_\infty$ there. A different resonant shear would shift the second by a multiple of the first squared; the sign test uses the **physical** coefficients. Also $\bar U=U_2 t_e^2(1+O(t_e^2))$, $U_2>0$ by integrating $\bar U'=-2\bar H\bar U$. Write $Y_{e,j}=[t_e^j]\bar Y$. For $j=2,3$, $\bar X'=2\bar H\bar Y$ gives $[t_e^j]\bar W=(1-4/j)Y_{e,j}$ and $[t_e^j]h_Q=[8+2j(j+1)(1-4/j)]Y_{e,j}$. Thus (4) gives
$$
 Y_{e,2}=-\frac{A_s^2}{2u(g_H-2)},\qquad Y_{e,3}=-\frac{2A_sD_s}{ug_H},\qquad
 n_a=-4(1+p_q)Y_{e,2}t_e^2+\frac{8A_sD_s}{ug_H}t_e^3+O(t_e^4).
$$
A finite field DEC load exists on this tail exactly for $p_q>-1$, or $p_q=-1$ with $A_sD_s\ge0$: at double cancellation radiation controls the quartic remainder. Exact profiles have $D_s=0$ by odd inversion. Either sign occurs arbitrarily close at one end. For a global load both ends must pass their respective tests; the compact middle then costs only a finite amount.

In particular for fixed $A_sD_s<0$ put $b_s=-8A_sD_s/(ug_H)$ and $q_s=-4Y_{e,2}$. As $p_q=-1+\epsilon_q$ approaches $-1$ from above, the one-end NEC and DEC costs in units of $\beta$ are both
$$
 \frac{3b_s^2}{16 q_s U_2^2\epsilon_q}+O(1).
$$
Indeed $-n_a/J_a=(b_s/t_e-q_s\epsilon_q/t_e^2)/U_2^2+O(1)$ uniformly by affinity. The quadratic in $1/t_e$ peaks at $t_e=2q_s\epsilon_q/b_s$; the pressure test costs only a bounded amount. This is not a two-end estimate.

**Equality of perturbed field onsets.** In a sufficiently small neighborhood of each strict background specified above, uniform in the constant split, $\delta_D=\delta_N$ **including simultaneous infinity**. The point is to control the pressure margin $2d_a-n_a+2\delta_rJ_a/3$ at every NEC-feasible finite load, not to preserve feasibility. Use the [strict fixed-shape tests](../../logs/20270101T230003Z.md#two-tests-on-the-incoming-coupling-paper) and shrink the entry neighborhoods about the background data so both slow amplitudes are bounded away from zero. The unloaded pressure margin tends uniformly to 6 at both ends for bounded $p_q$, by the uniform expansions.

* For $-1\le p_q\le-2/3$ take the fixed future time $t_b$ where the **background** has $x=.95$. Substitute the lower bound $\delta_r\ge-3n_a(t_b)/(4J_a(t_b))$ using the **perturbed** solution. The denominator stays positive and the bound stays bounded, so the substituted margin still tends uniformly to 6. On the background it is strictly positive by the cleared pressure test above: in shape order $680,760,821,616,615,667$ the endpoint $-1$ requires $1,1,1,2,3,1$ leaves respectively, $-2/3$ only one each. Compact continuity on the remaining time interval and affinity in the split preserve positivity.
* For $p_q\ge-2/3$ the unloaded anchor at $-2/3$ stays strictly positive by the same compact and tail argument. If neither end oscillates, the slope $2d_{\Box}-h_Q$ stays positive too. On the background the controls of $D^{\rm pr}_1$ at degree 42 or 58 for each individual shape are positive except the last, zero, so the slope is strictly positive on every compact time interval. On the perturbed ends $[t_e^2]d_{\Box}=-6Y_{e,2}$ and $[t_e^2]h_Q=-4Y_{e,2}$ give slope $-8Y_{e,2}t_e^2+O(t_e^3)$ with uniformly positive leading coefficient. Choose the tail cutoff first, then shrink the data neighborhood on the compact middle. This covers an unbounded range of splits without a compactness assumption on that range.
* If either end oscillates, only the fixed value $p_q=-2/g_H>-2/3$ can pass. At that value the unloaded margin itself is strictly positive on the background and persists by compact continuity and the uniform vacuum limit, regardless of slope. Below $-1$ no finite repair exists in either case.

Thus at finite load the field fails all four tests below onset and passes NEC/WEC/DEC but not SEC from onset inclusive. The unloaded scalar residual passes NEC/WEC/DEC but not SEC; the total and model fail all four by the line and residual NEC. The sum, unloaded field and nonzero compensation fail all four by the persistent probes; a matched residual at successful field load does too. This proof does not treat perturbations of weak scalar contacts. On §6.1 the two thresholds can differ even on an exact profile.

The exception is not restricted to arbitrary real assignments. On 667 at ten, $18.84<g_H<19.80$ by §6.7. Thus $+12$ lists miss it ($-p_q\ge6/31$). In $-18$ units set $A_{\rm list}=n_s+3n_M-18n_v$ counting Diracs as two Majoranas. Equality requires $A_{\rm list}>0$, $u=A_{\rm list}/(2E_{\rm list}+20A_{\rm list})$. With $E_{\rm list}\le89$ a vector is necessary by the ratios and only one fits. Any Majorana then gives $A_{\rm list}\le6$; without one, at most 26 scalars give ratio at most $8/88$. Thus the least Euler weight is 89 (27 scalars and one vector, $u=9/358$). Counting a Dirac as one species, five species with a vector give at most six box units, below $.1E_{\rm list}$; five Diracs and one vector achieve the exception at $u=2/79$. Both rates are strict interior points. The respective compensations $\alpha-a_q$ are $-17.9,-23.7$ in §6.3 units. Neither is an uncompensated list or a state construction.

**Return to the unloaded exact profiles.** The remaining moment and floor comparisons use $C_r=0$.

**Which multiplier?** The gravity side of this particular assignment has
$$
 f_g=1-(\alpha-a_q)R/3=1-2\Delta\bar W,\qquad
 \mathcal M_{kk}=f_g G_{kk}-f_g'' .
$$
At $p_q=9/31$, $f_g>.424$ on the five rows, $>.4$ on §6.1 and $>.515$ on the explicit $r=10$ segment of §6.7. For each stated floor $d_g$ test $W_0>0$ and $(1-d_g)q^2-2\Delta W_0>0$ at paired ends by §4.4 to depth 2, or by the §6.1 transform (parameter degrees 8 and 10 on the varying family). Lower $p_q$ only helps. The exponential tails give $f_g'/f_g\to0$ with integrable square, so
$$
 \int\mathcal M_{kk}/f_g\,d\ell=\int G_{kk}\,d\ell-\int(f_g'/f_g)^2\,d\ell<0 .
$$
This **weighted** diagnostic is not ordinary ANEC. A gravity-only half-floor on the explicit segment is compatible with a positive **unweighted** matter integral, not with matter NEC. It implies neither the net half-floor on $F$ nor a measured Newton constant.

**Which affine weight?** For smooth $f_g$ bounded above and away from zero with these exponential ends, require $\omega_g$ smooth and positive on a neighborhood of the **closure** of the range of $f_g$. Thus the weight and its first derivative are bounded there, including at unattained limits. Set $\tau_g=-d\log\omega_g/d\log f_g$ and $\psi_g=\sqrt{f_g\omega_g}$. Then
$$
\begin{aligned}
 \int\omega_g\mathcal M_{kk}\,d\ell
 &=-2\int_{-L/2}^{L/2}
 [\partial_\eta(v\psi_g)+v\psi_g\tan\eta]^2\,d\eta\\
 &\quad+\int\frac{\omega_g}{f_g}
 \left[\frac{(1-\tau_g)^2}{2}-\tau_g\right](f_g')^2\,d\ell .
\end{aligned}
$$
Indeed $Y=-v(v_{,\eta\eta}+v)$; integrate $-2Y\psi_g^2$ by parts and use (13)'s square for $v\psi_g$. The extra term is $2\int(\psi_g')^2d\ell$ by (12); integrating the affine Hessian once gives the $-\tau_g$ term. Here primes are affine, $v\psi_g$ vanishes at both ends and $f_g'\to0$. Since $L<\pi$, the square cannot vanish identically. Thus the integral is **strictly negative** for $2-\sqrt3\le\tau_g\le2+\sqrt3$ everywhere, including inverse powers one and two but not giving a sign at power zero.

Smoothness only on attained values would not suffice. On §6.1 take $0<\Delta<1/4$. The divided $\bar W<2$ test below gives $f_g>f_\infty=1-4\Delta$, and $f_g-f_\infty\sim2\Delta y_e\mathsf z$. The dimensionless null coefficient of $\mathcal M$ is $-2\bar Y+\Delta h_Q\sim-(2+4\Delta)y_e\mathsf z$. By (12) the remaining measure is proportional to $d\eta$, of order $\mathsf z^{-1/2}|d\mathsf z|$. For the pole $(f_g-f_\infty)^{-s_g}$ the integral therefore diverges to $-\infty$ for $s_g\ge3/2$, logarithmically at equality; it converges absolutely below that exponent. This is not a bounded-slope counterexample.

The second integral alone bounds the left side above even on a general four-dimensional null line with this null law, the same range and weight hypotheses, $R_{kk},f_g''\in L^1$, $f_g'\in L^2$ and $f_g'\to0$. Apply §2's two screen indices to $\psi_g$ times a unit plateau on $[-a_b,a_b]$ with linear ramps of length $a_b$; the cutoff derivative costs $2/a_b$ in squared norm and the cross term tends to zero by Cauchy–Schwarz. This gives $\int\psi_g^2 R_{kk}\le2\int(\psi_g')^2$, not strict negativity in general. The [width-$\pi$ comparison](../../logs/20261231T000002Z.md#how-the-affine-weight-matters) takes $v=\cos\eta/\psi_g$ with a multiplier prescribed independently, constant near the ends; it kills the square but need not give the prescribed curvature law. Appendix B treats curvature-generated multipliers **without** the FRW or residual hypotheses.

For example, the formal change $\tilde g=f_g g$, $d\tilde\ell=f_g\,d\ell$, $\tilde k=k/f_g$ preserves completeness under these bounds. **If** the covariant tensor transforms as $\widetilde{\mathcal M}=f_g^{-1}\mathcal M$ (metric variation holding the rescaling field fixed), its transformed affine integral uses power **two**, not one. This is not a transformation law established here for a renormalized quantum stress.

**Moment certificate.** With $T=\sin z$, $d\eta=q\,dz/K$, use (7)'s normalized monomial moments. The three integrands have numerators $Y_0q^2,X_0Y_0,W_0Y_0$ over $Kq^3$. For the five rows and §6.7's extra shape (with $q(0)=1000$), unsplit controls give $250\le q\le1000$. Replace $q^{-3}$ by
$$
 625^{-3}\sum_{j=0}^{127}\binom{j+2}{2}(1-q/625)^j .
$$
The sum of absolute monomial coefficients of each numerator divided by $K\,625^3$ is below $510000000$ by expansion. The first omitted term and the decreasing successive ratio bound give absolute moment error at most
$$
 510000000\binom{130}{2}(3/5)^{128}/[1-(3/5)(131/129)]<4.4\cdot10^{-16}.
$$
Use unrounded moment sums and widen by this error before comparing.

**Gravity half-floor versus the two zeros.** At fixed shape let $W_{\max}=\sup\bar W$, $\Delta_*=m_Y/(2m_{WY})$, $\Delta_f=Bp_f-u$ and $\Delta_{1/2}=1/(4W_{\max})$. Since $\bar W>0$, the gravity half-floor is exactly $\Delta\le\Delta_{1/2}$. Positive matter requires $\Delta>\Delta_*$, positive field $\Delta>\Delta_f$. For the six fixed shapes $W_{\max}=\bar W(0)$ by unsplit controls of $W_0$ and $[W_{\max}q^2-W_0]/x$. The moment test gives the following [thresholds](../../logs/20261231T010002Z.md#floors-and-lists) within $10^{-6}$; the minimum field zero uses affinity over the paired ends, on 667 only the explicit segment $.02540\le u\le.02553$ at ten.

| $K$ | $\Delta_*$ | $\Delta_{1/2}$ | $\min\Delta_f$ |
|:--|--:|--:|--:|
| 680 | .04868640 | .05205481 | .06694585 |
| 760 | .05637796 | .06498060 | .08177199 |
| 821 | .05879752 | .07669678 | .09296839 |
| 616 | .04307360 | .04313802 | .05293629 |
| 615 | .04785134 | .04323817 | .06125056 |
| 667 | .04846527 | .05012680 | .06596973 |

The field average is therefore negative under this floor; with free constant shifts positive matter is possible even on 616 but not on 615. For one $p_q$ throughout 760 and 821 intersect $(u+\Delta_*)/B<p_q\le(u+\Delta_{1/2})/B$ at the four ends. The interval is approximately $(.25209242,.25697202]$. In the $-18$ prescription two vectors and one Majorana give $p_q=66/259$, the least Euler weight $259/2$ for this test: enumerate $124n_v+11n_M+2n_s\le259$ with nonnegative integer vector, Majorana (a Dirac counts twice) and scalar counts; only $(2,1,0)$ passes. The gravitational compensation varies with the net ratio. This is not one fixed action or a state construction.

**Physical rates and a substitution.** For the same dimensional $\beta$, net ratio ten and Maxwell assignment, use $B=.2631$ on 680 and $.2212$ on 615. For one vector $\beta=62\ell_P^2/(360\pi)$, so $c\ell_P$ is respectively about $2.190740,2.008736$; the two radii are not equal. The net change from the assigned box entry is $+59/5$ units of $\ell_P^2/(360\pi)$, i.e. $\lambda_g=-59/(172800\pi^2)$ in §6.3. For $n_v$ identical vectors scale this coefficient by $n_v$ and divide the rates by $\sqrt{n_v}$.

At **each** fixed $n_v\ge1$, replace one vector by 62 real conformal scalars. The Euler weight stays $62n_v$; the field box entry increases by 80 units. Increase $\lambda_g$ by $80/(34560\pi^2)$ to keep the net law, geometry and residual unchanged. Then $p_q=9/31-40/(31n_v)$. On 680 the new $I_{\mathcal M}$ equals its all-vector value minus $(I_{\mathcal M}-I_G)400/(59n_v)$ with the all-vector value on the right. The moment test gives $(-3.63,-3.62)\cdot10^{-6}$ at 244 and $(1.71,1.72)\cdot10^{-6}$ at 245. Thus this strictly increasing sequence crosses between those integers; 615 stays negative. This [field substitution](frw-anec-classification.review10.md#3-a-quantitative-allocation-test) changes content and compensation, not an occupation number. Across counts even the dimensional $\beta$ changes.

**Overlapping varying family.** For §6.1 and $p_q=9/31$, both normalized averages are negative. To check uniformly divide by $u>0$ and use the two numerators
$$
 P_m^{\rm int}=Y_0[-2q^2+4\Delta W_0],\qquad
 P_f^{\rm int}=4B Y_0[9W_0/31-X_0]
$$
over $u q^3$. Each numerator vanishes at $u=0$. Replace $q^{-3}$ by $\sum_{j=0}^7\binom{j+2}{2}(1-q)^j$ and integrate monomials by (7). Use §6.1 controls in $2000u/37$ of degree 31 (numerator degree at most 18, minus one after division, plus at most 14 from the series). Unsplit controls, also using degrees $4,34,34$ in $x$ for $q,P_m^{\rm int}/u,P_f^{\rm int}/u$, give $|1-q|<.07$ and both divided numerators of modulus below 10. The two integrated control maxima are below $-.0417921,-.0695517$, respectively; the tail error is below $10\cdot45(.07)^8/(1-.07\cdot11/9)<2.84\cdot10^{-7}$. Thus every unshifted list at matched Euler coefficient gives both negative signs here. In particular the Maxwell matter sign is opposite to 821 throughout $[16573167/592000,28]$. Neither this overlap nor the seam at ten is a discontinuity of a single family.

Even arbitrary box shifts on §6.1 give **both averages negative** under the gravity half-floor. Indeed $W_{\max}=2$: unsplit controls of $W_0$ and $(2q^2-W_0)/(\mathsf z u)$ exceed $1.33,1.50$ at bidegrees $(8,17),(7,16)$. Repeat the preceding inverse-cube test for $Y_0(W_0/2-2q^2)/u$ (degrees $(29,34)$ after elevation before multiplying by the series, modulus below 10). Integrated degree-29 controls after multiplication lie between $-.304$ and $-.07769$, with the same tail bound. Thus $m_{WY}/2-2m_Y<0$, i.e.
$$
 \Delta_{1/2}=1/8<\Delta_*<\Delta_f<B/2-u<1/4.
$$
Mere positivity differs: any $\Delta_f<\Delta<1/4$ gives both averages positive with $\inf f_g=1-4\Delta>0$, not necessarily from an unshifted list.

**Other mixtures on 680 at ten.** The 245 threshold concerns one *all-scalar* replacement. The moment bounds above give $.00527356511<g_{\rm gap}=9/31-p_m<.00527356512$. With the common $-18$ vector prescription, at fixed Euler count $E_{\rm list}=62n$ the replacement of $j\ge1$ vectors requires an even number of Majoranas, equivalent to $n_D$ Dirac fields, and $n_s=62j-11n_D\ge0$. The loss in $p_q$ is $(80j-5n_D)/(62n)$; add $(80j-5n_D)/(34560\pi^2)$ to $\lambda_g$. Minimizing at $n_D=\lfloor62j/11\rfloor$ increases the numerator by at least 50 per further replacement. The cheapest is five Dirac plus seven scalars, cost 55. Thus a mixed list retains positive matter integral iff $n\ge169$ in the sense of existence, since $168<55/(62g_{\rm gap})<169$.

Without divisibility by 62, each scalar costs $40/31$ and each Majorana $285/62$ before division by $E_{\rm list}$. Up to 249 even one Majorana or two scalars exceed the allowance. With one scalar, $E_{\rm list}=62n_v+1>40/(31g_{\rm gap})\in(244,245)$ is necessary and sufficient. The first such weight is **249**, four vectors plus one scalar. Different totals compare different dimensional $\beta$ and $c\ell_P=\sqrt{360\pi B/E_{\rm list}}$. These [integer comparisons](../../logs/20261230T230002Z.md#L31) assume no independent field shift; the $+12$ prescription alone cannot reach $p_m$.

### 6.7. Opposite signs by changing only the rate

For a sharper [fixed-shape comparison](../../logs/20261230T080002Z.md#a-sharp-ratio-interval-on-one-shape), keep $p_q=9/31$, $C_r=0$ and take
$$
 K=667,\qquad 5q=(5000,-4349,2757,-2674,2054,-1366,550,-194)
$$
in ascending powers of $x$. Equation (7) gives $L/\pi=682529/683008$. The scale floor, both exponential ends and §5's line and extension proofs apply. Here $m_Y\simeq.02509354547387236$, $m_{WY}\simeq.25888170378459013$; the moment certificate gives
$$
 .04846527411367<\Delta_*=\frac{m_Y}{2m_{WY}}<.04846527411369 .
$$
At fixed $\alpha<0,\beta>0$ vary $u=|\alpha|c^2$, $B=ru$. The normalized matter integral is affine in $u$, and vanishes exactly at $\Delta=\Delta_*$. At $r=10$, $u=.02540,.02553$ give respectively about $-.00012772046,+.00012848892$, with unique zero $31m_Y/(118m_{WY})\in(.02546480504277,.02546480504279)$. The dimensional integral has the same zero, not the same affine dependence. Across this interval $F>.02$, $N/c^2>.004\mathsf z$, $\rho>N$ by the strict endpoint tests on $P_F-.02q^2,P_N-.004q^4,P_\rho-\mathsf z P_N$ at depths $0,1,0$. The potential can change with the radius.

**Exact range on this shape (computer-assisted).** The ratios admitting *both strict signs* at two rates with residual NEC form an open interval. Requiring also residual DEC and $F\ge1/500$ gives the **same** interval. Its endpoints are near $9.8132393,10.3484830$. This is not a restriction on other shapes or assignments.

Indeed opposite signs require $r>31/9$, and at the intervening zero
$$
 B=\tfrac{31}{9}(u+\Delta_*),\qquad r=\tfrac{31}{9}(1+\Delta_*/u).
$$
At fixed $r$ all residual null tests are affine in $u$, so the zero must pass them. **Along the zero locus** form $A_N+uB_N=P_N$ from (8) with the displayed $B$; $B_N$ is independent of $\Delta_*$. With derivatives now in $x$, put
$$
 u_-=-A_N(0)/B_N(0),\qquad
 u_+=-A_N(x_*)/B_N(x_*),\qquad
 (A_N B_N'-A_N'B_N)(x_*)=0,\quad 3/4<x_*<1 .
$$
The exact open ratio interval is the image of $u_-<u<u_+$ under the decreasing map above. Here are reproducible rational controls. In all tests use both decimal bounds for $\Delta_*$; the polynomials are affine in it, clearing the fixed positive $B_N(0)$ where needed.

1. $A_N(0)<0<B_N(0)$, $.02417946279038<u_-<.02417946279042$. After removal of $x$, $A_N+u_-B_N$ has 57 positive degree-56 controls. Thus the waist imposes the lower bound, with slack elsewhere.
2. At $u=.026211543$ the strict degree-57 test passes on $[0,1]$ (11 leaves, depth 10). At $.026211544$ it fails by negative evaluation at $.8056$, but the first three quarters have positive controls on the separate quarter intervals. By affinity there is no earlier upper obstruction there.
3. $B_N$ has one control sign change from positive to negative and $B_N(3/4)<0$, hence is negative throughout the last quarter. There $A_N B_N'-A_N'B_N$ has actual degree 99 with 23 negative then 77 positive controls (at **elevated** degree 113: 26 then 88), with opposite evaluations $-,+$ at $.80559761,.80559763$. Descartes' rule applied to (10) gives just one root, the minimum of $-A_N/B_N$ there. Thus $.026211543<u_+<.026211544$ and the exact weak NEC segment on the zero locus is $[u_-,u_+]$.
4. Equality cannot give two admissible signs: at the active $x$ the original fixed-$r$ affine test has nonzero intercept $-2q^2Y_0/\mathsf z$, since $Y_0/\mathsf z$ is positive at zero and has strictly negative controls on $[3/4,7/8]$. Hence the test changes sign across contact. Conversely, at every interior crossing the cleared null test is strictly positive on the compact interval. On $u\in[.024,.027]$ along the zero locus the corner tests for $P_F-q^2/500$ and $P_\rho-\mathsf z P_N$ pass strictly at depth 1, so the additional floor and DEC hold with slack. All strict tests persist on both sides for small rate changes at fixed $r$. This proves sufficiency and excludes both endpoints.

**Regime and tensors.** At the same corners $F(1/4)<.044$, $3B(\bar X+\bar Y)(0)>2.05$ and the central matter null coefficient divided by $c^2$ is below $-.7374$. Use §4.5's center-norm check (divide the vanishing difference by $x$) and its derivative witnesses with $B\ge.2496$ to obtain $D_1>1.29$, $D_2>3.93$; for the explicit $r=10$ interval use $B\ge.254$ to get $D_1>1.31$, $D_2>4.005$. The former strict bounds persist for sufficiently close rates around interior crossings. Thus neither joint test is rescued. On those nearby choices, and on the explicit $r=10$ interval, the total, model, assigned field, matter and nonzero difference each fail all four pointwise tests; the residual obeys NEC, WEC and DEC but not SEC. Use the negative total integral, negative central matter sum, positive residual null sum and the opposite signs of the box response at $0,1/2$ as in §6.2. These rate comparisons are not among the five rows optimized in §§6.4–6.5.

The waist bound $-.7374$ is for the zero-locus corners, **not** all explicit rates: the two explicit waist values are about $-.738118,-.736861$, with $f_g(0)$ about $.517804,.515336$. The sign reversal concerns $I_{\mathcal M}$ alone, not §6.6's weighted integral.

**Scalar at weak contact, no radiation.** On the zero locus the original residual admits a smooth homogeneous unforced canonical scalar precisely on $[u_-,u_+)$. The lower contact has a simple zero in $x$ at the center, so §6.5's odd velocity works; strict points use §6.2. At the upper contact write $M=P_N$. At a double interior zero of $M$, substituting $N/c^2=\mathsf z M/q^4$ into $\dddot N+9H\ddot N=0$ gives the necessary condition
$$
 2x\mathsf z q M'''+[3(1-2x)q-42x\mathsf z q_x]M''=0
$$
with $x$ derivatives (the chain rule contributes $3\ddot x/\dot x$, the prefactor $3\dot x[-1/\mathsf z-4q_x/q]$ to $\dddot N/\ddot N$). On $[.80559761,.80559763]$ all controls of $M''$ and the left side are positive at both enclosing rates and both moment bounds, hence throughout by affinity. The contact is nondegenerate and impossible for this scalar. The open two-sign result uses only strict points.

**Fix ten instead of imposing the matter zero.** Keep the Maxwell assignment initially. Put $B=10u$ on 667 and write $A_{10},B_{10}$ for the intercept and slope of $P_N$ on this ray. The [weak admissible rates](../../logs/20261230T090002Z.md#a03l13--rate-interval) are exactly
$$
 u_{\rm lo}=-A_{10}(0)/B_{10}(0)=608435491691322500/24210138101454250911,\qquad
 u_{\rm lo}\le u\le u_{\rm hi}=-A_{10}(x_{10})/B_{10}(x_{10}),
 \quad .80180<x_{10}<.80181 .
$$
Here $x_{10}$ is the unique stationary point of $-A_{10}/B_{10}$ on the last quarter. For replication:

* $A_{10}(0)<0<B_{10}(0)$ and all 57 controls after division of the lower-contact polynomial by $x$ are positive. At $.025742$ the first three quarters pass strictly. On the last quarter all 58 controls of $B_{10}$ are negative; the stationary numerator as in step 3 now has degree **98**, 21 negative then 78 positive controls and signs $-,+$ at the bracket ends. At $.02574166506898$ strict bisection gives 20 leaves; at $.02574166506899$ evaluation at $.8018077$ is negative. These enclose $u_{\rm hi}$; affinity proves the segment and the contacts exclude its exterior.
* At $.025,.026$ both $P_F-q^2/500$ and $P_\rho-\mathsf z P_N$ pass unsplit. On the upper contact bracket at both enclosing rates the same $M''$ and scalar compatibility tests give 56 and 64 positive controls respectively. Thus DEC and the floor retain both endpoints, the scalar only the lower one, **opposite** to §6.5's one-unit interval. The central normal product exceeds $2.065$ and using $B\ge.25$ in the derivative tests gives $D_1>1.29,D_2>3.94$.

**Net coupling at ten.** Here $\inf F=1+2u\min_x[(W_0-10X_0)/q^2]$ decreases strictly, since the quotient is negative at $1/4$. The maximum and minimum over the weak segment thus occur at $u_{\rm lo},u_{\rm hi}$ respectively:
$$
 .04617307994<\inf F|_{u_{\rm lo}}<.04617307995,\qquad
 .02301265602<\inf F|_{u_{\rm hi}}<.02301265603 .
$$
For each lower bound $b$ apply the degree-29 strict test to $(1-b)q^2+2u(W_0-10X_0)$ at the exact lower contact or the upper enclosure $.02574166506899$ respectively (17 leaves each). For the upper bounds evaluate at $.26215253$, using $.02574166506898$ for the second rate. In particular **not even the infimum** is universally below $.045$. At $x=1/4$ the out-of-segment trial $.025$ gives about $.051264$, the lower contact $.046276$, and the explicit segment's left endpoint $.02540$ gives $.036084$, an upper probe for that strict subinterval by monotonicity. The $.044$ comparison above used the matter-zero locus, not this ray.

The singular limit of §6.5 can be seen at the lower contact. Since $\dot x(0)=0$, $\ddot x(0)=2c^2$, writing $M=A_{10}+uB_{10}$ gives
$$
 \lim_{u\downarrow u_{\rm lo}}(u-u_{\rm lo})\,V_{,\varphi\varphi}(\varphi(0))/c^2
 =-M_x(0,u_{\rm lo})/B_{10}(0)\simeq-.015326 ,
$$
where the Hessian is evaluated at the waist field value. The gravity-only floor on this **whole** weak interval is also distinct from that on the explicit segment. At Maxwell, $\min f_g=1-2(59u/31)\bar W(0)$, with $\bar W(0)=5547044761/1112222500$. At $u_{\rm hi}$ this is between $.51131$ and $.51132$. Lower $p_q$ helps, so the half-floor survives throughout for unshifted lists, but $.515$ does not.

Now allow the assignment to vary between lists, still holding it fixed within each rate comparison. By §6.6 the two strict matter signs occur iff
$$
 .1+\Delta_*/(10u_{\rm hi})<p_q<.1+\Delta_*/(10u_{\rm lo}),
$$
approximately $(.288276,.292847)$. Equality only gives zero at a contact. Since $m_{XY}/m_{WY}>.35972$ by the same moments, every unshifted list has negative field integral. With one vector replaced by 62 scalars, $(10p_q-1)u_{\rm hi}-\Delta_*$ lies in $(-2.97,-2.95)10^{-7}$ at 630 initial vectors and $(5.39,5.40)10^{-7}$ at 631. Thus **631** is first for both signs with this replacement and rate freedom; the upper inequality follows from $p_q\le9/31$. Near the upper contact at 631, $c\ell_P\simeq.0863$, $R(0)\ell_P^2\simeq.223$ by §6.3.

For general mixtures in the $-18$ prescription the loss from $9/31$ must be strictly below $g_{667}=9/31-.1-\Delta_* /(10u_{\rm hi})\in(.00204698159,.00204698160)$. At fixed $62n$ use §6.6's minimum cost 55: $433.36<55/(62g_{667})<433.38$, so **434** initial vectors suffice and are necessary for a nontrivial mixture. Without divisibility by 62, up to weight 683 only one scalar and no Majorana can fit the allowance. Then $62n_v+1>40/(31g_{667})\in(630,631)$ first holds at **683**, eleven vectors and one scalar. Both strict signs occur at interior rates; no scalar realization at $u_{\rm hi}$ is required. These are not universal species bounds.

On both weak segments the residual obeys DEC but fails SEC in the tails; $G,T^Q$ fail NEC by the negative total integral and residual NEC. The individual Euler response changes sign with $Y$ by §5; the box response, assigned field, matter and nonzero compensation fail NEC by §6.6's two probes. Thus all four tests fail for each of these nonresidual tensors, including at contact.

## 7. Formal statements, provenance and limits

The [public source snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) contains the following projects. Links give the frozen statement, proof and exported local receipts; numbers are plain / paranoid, accepted with recorded exit 0. Declaration names below are in `MasterConjecture`. Each pair of SHA-256 values is for `Challenge.lean` then `src/Main.lean`. The `sorry` in each frozen statement marks a specification; it is not proof evidence.

* [Closed statement](../proofs/anec-effective-coupling-wide/Challenge.lean#L274-L278) · [Main 8612–8630](../proofs/anec-effective-coupling-wide/src/Main.lean#L8612-L8630) · [120 / 121](../proofs/anec-effective-coupling-wide/receipts.json): `effective_coupling_wide`, Theorem 1.
  ```text
  27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b
  8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b
  ```
* [Static statement](../proofs/anec-effective-coupling-static-wide/Challenge.lean#L273-L276) · [Main 8636–8650](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L8636-L8650) · [123 / 128](../proofs/anec-effective-coupling-static-wide/receipts.json): `effective_coupling_static_wide`, Theorem 2.
  ```text
  94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71
  b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816
  ```
* [Bridge statement](../proofs/anec-effective-coupling-wide2/Challenge.lean#L274-L281) · [Main 573–601](../proofs/anec-effective-coupling-wide2/src/Main.lean#L573-L601) · [155 / 161](../proofs/anec-effective-coupling-wide2/receipts.json): `effective_coupling_wide2`, clauses 1–3 and 4–5 respectively give the same closed and static negations on $[7,10]$ with the corresponding signs.
  ```text
  0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11
  4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86
  ```

The common definitions at lines 19–64 implement (1); 103–134 and 187–191 require an all-real affine geodesic, nowhere-zero null velocity, absolutely continuous timelike competition and integrability of the **total** contraction. Lines 158–182 and 199–237 impose the smooth chart with $g^{00}<0$, all components of the equation, one smooth conformal representation, conservation and the stated causal/null inequalities. Lines 245–262 use the formula (2), not an eigenvalue-multiplicity gloss. `A_F` is pointwise; the stronger conjunct adds pointwise $f>0$. Neither flat FRW nor a prescribed radiation split is assumed. The negations do not quantify an FRW classification or assert a numerical floor, DEC, static WEC failure, extensions, reconstructed fields, state, stability or the infinite interval of §6.1.

**Coordinate dictionary (analytical).** The closed [metric](../proofs/anec-effective-coupling-wide/src/Main.lean#L4475-L4477) and [bridge metric](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2Base3.lean#L291-L293) are diagonal, not the metric of §5 in the same variables. In their spatial coordinates $\xi_i$ put $\sigma_i=\operatorname{sech}\xi_i$, $\tau_i=\tanh\xi_i$. Then
$$
Z=(\sigma_1\sigma_2\sigma_3,\tau_1,\sigma_1\tau_2,\sigma_1\sigma_2\tau_3),
\qquad dZ\cdot dZ=\sum_{i=1}^3\left(\prod_{j\le i}\sigma_j^2\right)d\xi_i^2 .
$$
The diagonal weights follow by differentiating each nested unit circle, using $\sigma_i^2+\tau_i^2=1$. The map $y_i=Z_i/Z_0=\sinh\xi_i\prod_{j>i}\cosh\xi_j$ is globally invertible, successively from $i=3$ down to 1. Thus [`gamH`](../proofs/anec-effective-coupling-wide/src/Main.lean#L5647-L5648) and its [bridge version](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2Base3.lean#L1463-L1464) with $\xi_1=\operatorname{arsinh}(\tan\eta)$, $\xi_2=\xi_3=0$ give exactly §5's line. Reflecting $Z_1$ gives the sign used in the synthesis's Table 4. The [static metric](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L3066-L3067) and [`gamA`](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L3882-L3883) use Appendix A's coordinates directly. The `qP` polynomials at closed Main 6167, 6850, 7507 and [W2PaDefs](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2PaDefs.lean#L15-L16), [W2PbDefs](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2PbDefs.lean#L15-L16) are $q(T^2)$, not $q(T)$.

**Evidence order.** In the [recorded chronology](positive-coupling.review5.md#6-formal-and-revision-audit), UTC, 11 December 2026: closed lock 23:51, submission 150 at 23:58, static lock 23:59. On 12 December: closed plain finish 00:02, bridge lock 00:06, closed paranoid 00:13, static failed attempt 152 at 00:22, submission 153 at 00:26, static finishes 00:30 and 01:21, bridge failed attempt 177 at 04:00, bridge finishes 07:11 and 09:29. Submissions 150 and 153 reportedly match their Main files. The [bridge history](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md) differs: attempt 177 is an 8,122-line monolith with digest `0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155`. Comparator receipts 155 and 161 instead bind the **603-line split Main**, importing a chain of 27 `W2` modules. The [contemporaneous account](../anec/round2/feff4.md#L60-L63) reports that the split build passed but the separate submission-stage declaration audit timed out at 300 seconds. There was **no accepted submission record or axiom list from that step**. The historical audit is not publicly replayable; the comparator acceptances are separate evidence.

At the pinned snapshot the public files (9, 9 and 36) include 48 inputs matching the respective `SHA256SUMS` and receipt maps, including the split modules. The projects use `leanprover/lean4:v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` ([Lake pin](../proofs/anec-effective-coupling-wide/lakefile.toml), [resolved revision](../proofs/anec-effective-coupling-wide/lake-manifest.json) and export HEAD), and the same eight resolved transitive revisions. The Mathlib `inputRev` tag `v4.35.0` differs from the requested commit and historical runs reportedly emitted a manifest warning. Each `comparator.json` ([closed](../proofs/anec-effective-coupling-wide/comparator.json), [static](../proofs/anec-effective-coupling-static-wide/comparator.json), [bridge](../proofs/anec-effective-coupling-wide2/comparator.json)) compares `Challenge` with `Main` for its one listed target, enables nanoda and permits `propext`, `Classical.choice`, `Quot.sound`. Plain records report nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. See [replay instructions and limitations](../proofs.md). These are public replay inputs and exported local records, not attestations of every historical import, cache or checker binary. No clean independent replay is claimed.

The [first report](positive-coupling.review.md) identifies `8d116a903f9ad8b7cf3bd6a9e30ac1364c007c1dc7a7cd40d4751f53ff4ec1f6`, matched internally to the archived write payload, not a first public pin. [Reports 2](positive-coupling.review2.md), [3](positive-coupling.review3.md) and [4](positive-coupling.review4.md) concern `385fd920`. That digest occurs at the [original tree](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) and [proof backfill](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23). The [next revision](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) and the proof snapshot above contain `1a361122`.

The [backfilled bridge record](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-effective-coupling-wide2/receipts.json) contains only 155 (receipt-file SHA-256 prefix `44f37203`). The [later record](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/proofs/anec-effective-coupling-wide2/receipts.json) and pinned snapshot contain 155 and 161 (`f30924c6`), with the same 34 inputs. This is retrospective publication, not a second target, contemporaneous public challenge-first evidence or a complete edit history.

[Correctness 5](positive-coupling.review5.md) and [physics 6](positive-coupling.review6.md) address v4 `b53ff7464368e935250db397e913eb54bf5f095a2ed2fc856b640bc18b5f4478`; [correctness 7](positive-coupling.review7.md) and [physics 8](positive-coupling.review8.md) address v5 `5cce6e00df28031c2001c3c90efd1d14dfdbfb7dee0ec16af803773256fb988c`. The [correctness calculation](positive-coupling.review9.md#9-standalone-independent-calculation) and [physics calculation](positive-coupling.review10.md#9-self-contained-independent-calculation) accompany reports 9–10 on v6 `98cf6154de67b966e0fe285cef586981edb86e92a0b212f446fb4582ccc1f9cc`. Their signed jet checks supplement the metric and component derivations in §3 and Appendix A, not a formal replay or review of this revision. At the public proof pin the receipt-file SHA-256 prefixes in the order above are `0d4e740ee2e9`, `5a658f44cf10`, `f30924c65517`; all 48 input hashes agree with the checksum and receipt maps. No exported receipt verifies the line test, contact analysis or assigned-field calculations. Missing ordered historical artifacts remain internal evidence only. Independent clean replay and **human specialist review in quantum field theory on curved spacetime** remain outstanding.

The original equations in [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615), [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) and the [Parker–Simon journal version](https://doi.org/10.1103/PhysRevD.47.1339) remain unchecked. Anderson's erratum [26, p. 2695, lower item] gives the beginning of the universe as the lower limit in (3.3) and withdraws two finiteness claims about asymptotically classical solutions. Without the original conventions we infer no ratio threshold here. Neither [18] nor [12] substitutes for the earlier original or journal edition. No exhaustive priority claim is made.

[Correctness 11](positive-coupling.review11.md) and [physics 12](positive-coupling.review12.md) concern v7 `61da4ee8d9611324b05f3a174760c7e82422fb6c3720721880d5cd6d9e6859f7`, not this revision. Their calculations inform §§2, 4.5 and 6; the supplemental inequalities and assignments are analytical or rational checks, not new formal declarations. The technical certificates remain supporting evidence despite classification supersession. Public optimizer inputs, an authenticated solve-time dependency lock and restart record, an ordered release record, declaration-by-declaration split audit, independent clean replay and human specialist assessment remain outstanding. The historical search and submission reconstruction is internal-only, not publicly replayable.

[Correctness 13](positive-coupling.review13.md#8-standalone-independent-calculation) and [physics 14](positive-coupling.review14.md#7-self-contained-independent-calculation) concern v8 `be56af70e3856b158054116a3579d439e9fe5b2e0f1d7e493212eb14eed4db5a`. The [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/positive-coupling.md) gives the subsequent manuscript snapshots after `1a361122` in order: v4–v8 at `1e9312c8`, `adfb82e9`, `eab1c140`, `47f542b5`, `9865df7e`. Their existence does not restore the development history. The new [contact, mode and weight arguments](../../logs/20261231T000002Z.md#contact-and-assignment-findings) and [assignment comparisons](../../logs/20261231T010002Z.md#rechecking-the-incoming-coupling-evidence) are analytical, including computer-assisted bounds; earlier reviews do not cover this revision.

[Correctness 15](positive-coupling.review15.md) and [physics 16](positive-coupling.review16.md) concern [v9](https://github.com/benbromhead/alcubierre_metric/blob/44bd26099894b88a2b0318a426ccbf10363cf4ce/research/papers/positive-coupling.md) `8434816b555f46919ac970d08affb7be584c73cbbfadc0950b8c9b1f542e477a`. See the [contact correction and weight comparisons](../../logs/20261231T150003Z.md#current-objections-and-rechecks), [constrained analysis](../../logs/20261231T160003Z.md#L133-L145) and [hull transfer gap](../../logs/20270101T060003Z.md#L69-L94).

[Correctness 17](positive-coupling.review17.md) and [physics 18](positive-coupling.review18.md) apply to [v10](https://github.com/benbromhead/alcubierre_metric/blob/782528a42855c2e7e72e91f0e4a707d64f8c51e2/research/papers/positive-coupling.md) `171bab2beec67e8cee81f162ae972f486b553e09facddf90727e769f9f8b0cd5`, not v11. Their independent calculations concern the exact law. The [de Sitter countertest and mixed-shape comparisons](../../logs/20270101T070003Z.md#current-objections-and-actions), [end-mode analysis](../../logs/20270101T080003Z.md#field-repair-on-a-perturbed-end) and [one-end cost](../../logs/20270101T090003Z.md#L142) delimit §6.6. These arguments are analytical or rational checks, not additions to the receipts. The submission hold and missing evidence above remain.

[Correctness 19](positive-coupling.review19.md) and [physics 20](positive-coupling.review20.md) address [v11](https://github.com/benbromhead/alcubierre_metric/blob/f6debd56fc4667d680a0d9dd74a1f84bb477129e/research/papers/positive-coupling.md) `6d34ca2d004e17da8046ac525f2f5a278c5bce00cfd27b4453665b6443e2d5e4`. The scalar-coordinate convention, perturbed pressure proof, transverse sign argument and additional polynomial bounds here are outside the recorded formal results. Those reports are not reviews of v12.

## Appendix A. The static mirror

Skenderis and Townsend [6, (2)–(4)] reverse normal signature, slice curvature and scalar potential. Grisa and Pujolàs [7, (2.2), §3.1 n. 6] include anti-de Sitter slices but exclude them from their horizon argument. Pujolàs [10, (2), (16), (18), (23)–(27), n. 6] uses a Casimir function with argument $\Delta\eta+\pi$ for Karch–Randall and $2\Delta\eta$ for the stated reflecting conditions, an exterior equation without the finite $R^2$ term and a separate thin-wall junction. Nakayama [9, (2), (13), (16)–(18)] uses flat slices and removes the $\Box R$ term. Here we keep that term, reverse **both** curvature coefficients and prescribe no boundary state. This is a sign-transfer test of the local law.

Take $\alpha>0$, $\beta<0$, $r=-\beta/\alpha\ge7$. Use (6) for the **opposite** pair $(-\alpha,-\beta)$, writing the profile as $b(s)$, and put

$$
g_s=ds^2+b(s)^2\widehat\gamma,\qquad
\widehat\gamma=d\omega^2+e^{-2\omega}(-d\tau^2+dz^2).
\tag{14}
$$

All four coordinates are real, ordered $(\tau,s,\omega,z)$, with $g_s^{00}=-e^{2\omega}/b^2$. The substitution $y=e^\omega$ gives $\widehat\gamma=y^{-2}(-d\tau^2+dy^2+dz^2)$ of sectional curvature $-1$. In this section $H,U,X,Y,W$ are formed from $b$ using $s$ in place of $t$. A subscript $c$ refers to the closed solution with coefficients $(-\alpha,-\beta)$ and the same profile. Use Table 1 for Theorem 2, §4.4 for the bridge and §6.1 for the [proposed varying mirror](../anec/round2/afgap.md#L32). The last transfer is analytical on computer-assisted profile inequalities, not part of the chart receipts.

### A.1. Curvature and residual stress

Now $\Gamma^s_{ij}=-H g_{s,ij}$ for slice indices, while $\Gamma^i_{sj}=H\delta^i_j$. With $\operatorname{Ric}(\widehat\gamma)=-2\widehat\gamma$ this gives

$$
R_{ss}=-3(X+Y),\qquad R_{ij}=-(3X+Y)g_{s,ij},\qquad
R_s=-6W,\qquad P_s=-\tfrac X2 g_s-Y\,ds\otimes ds.
$$

Here $R_s$ denotes scalar curvature. Both $R$ and the Schouten coefficient $\mu$ therefore change sign. Simultaneously reversing the couplings gives $f_s=f_c$ and $F_s=F_c$. Thus (11) applies on the finite rows; on the varying family $f_s>F_s>0$ with exactly the infimum and $1/500$ cutoff of §6.1. Both mixed Ricci eigenvalues reverse sign and the proper normal profiles coincide, so $\mathcal B,D_1,D_2$ are unchanged: neither joint cut is passed.

The static Einstein tensor has $G_{ss}=3X$. The $ss$ component of $H^{(1)}$ is $-6H\,dR_s/ds+R_s^2/2-2R_s R_{ss}$, the negative of the closed $tt$ component. The same reversal holds for $H^{(3)}_{ss}=3X^2$: the inverse metric in the normal direction changes sign, $R_{ss}$ stays fixed, and the squared Ricci norm is unchanged. Thus $S_{{\rm cl},ss}=\rho_c$. For a null vector $k$, $R_{kk}=-2Y(k^s)^2$ and

$$
\nabla^2 f_s(k,k)=(f_s''-H f_s')(k^s)^2,
$$

where the derivatives are in $s$. Indeed the slice Hessian is $H f_s' g_{s,ij}$ and the slice part of the null norm is $-(k^s)^2$. By (3), $S_{\rm cl}(k,k)=N_c(k^s)^2$. Slice isotropy then fixes the entire tensor:

$$
S_{\rm cl}=\rho_c\,ds^2-p_c\,b^2\widehat\gamma.
\tag{15}
$$

Its normal divergence is $\rho_c'+3H(\rho_c+p_c)=0$, and its tangential divergence vanishes by slice isotropy. This proves conservation and residual NEC. A unit timelike vector tangent to the slice measures energy density $p_c$, not $\rho_c$, while the principal pressures are $(\rho_c,-p_c,-p_c)$. Equation (4) gives $p_c\to-3c^2(1-B)<0$ in both tails: WEC and DEC fail. SEC reduces to $N_c\ge0$ and $\rho_c-p_c\ge0$, both true by §4.4 or §6.1. On the varying branch $N_c<\rho_c$ even gives $p_c<0$ everywhere. All these profiles have $b$ bounded below by a positive constant times $\cosh(cs)$ and $L<\pi$ by the polynomial bounds and (7); these are precisely the scale and width hypotheses used below.

For a direct component check of both reductions let $e=-1,+1$ be the normal sign and use slice curvature $-e$. With derivatives in proper normal coordinate, substitute the following into (1):
$$
\begin{aligned}
R_{\perp\perp}&=-3(X+Y),&R_{ij}/g_{ij}&=-e(3X+Y),& R&=-6eW,\\
R_{ab}R^{ab}&=9(X+Y)^2+3(3X+Y)^2,&
(\nabla^2R)_{ij}/g_{ij}&=eHR',&\Box R&=e(R''+3HR').
\end{aligned}
$$
The ratios denote slice multipliers, not division by off-diagonal entries. The normal Hessian is $R''$; the Ricci-square tensor has normal entry $eR_{\perp\perp}^2$ and slice multiplier $(3X+Y)^2$. Thus $H^{(1)}_{\perp\perp}=-6HR'-18eYW$, $H^{(3)}_{\perp\perp}=3eX^2$. Using $-e$ times the closed couplings gives residual normal entry $\rho_c$ and slice multiplier $-e p_c$, including the pressure sign in (15).

### A.2. The null line in the static chart

Let $\eta(s)=\int_0^s dv/b(v)$. With $y=e^\omega$ and $(\xi_A,\zeta_A)=(y\cos\eta,y\sin\eta)$, direct differentiation gives

$$
g_s=\frac{b^2}{y^2}(-d\tau^2+d\xi_A^2+d\zeta_A^2+dz^2).
$$

This is a smooth conformal representation on the whole chart, mapping to the open spatial sector $|\eta|<L/2$. Take

$$
\tau=\tan\eta(s),\qquad \omega=-\log\cos\eta(s),\qquad z=0.
$$

Its image is the straight Minkowski null segment $\xi_A=1$, $\zeta_A=\tau$, $z=0$. Any future-directed timelike competitor would map to a Minkowski timelike curve between null-separated points, impossible by integrating the strict spatial speed bound. The affine parameter after conformal rescaling satisfies

$$
d\ell=(b/y)^2 d\tau=b^2 d\eta=b\,ds.
$$

It ranges over $\mathbb R$ and $k^s=1/b$. Thus $G_{kk}=-2Y/b^2$, giving exactly the absolutely convergent negative integral (13) with $b,s$ in place of $a,t$. This proves Theorem 2.

The sector is not globally hyperbolic. For instance, in the flat coordinates the causal diamond between $(\tau,\xi_A,\zeta_A,z)=(-2,1,0,0)$ and $(2,1,0,0)$ contains $(0,1/n,0,0)$ for every positive integer $n$, with no convergent subsequence in the sector. No boundary condition at an anti-de Sitter boundary is part of the matter law.

The chart is also incomplete: at $s=0,z=0$ the null fiber geodesic $\tau=y$ reaches the Poincaré horizon $y=\infty$ in affine length proportional to $\int_1^\infty dy/y^2$. This is distinct from the missing $y=0$ boundary in the diamond example.

### A.3. The global fiber

Replace the fiber by the universal cover of $\mathrm{AdS}_3$, not the periodic quadric. Its metric is $\sec^2\chi(-dT_g^2+d\chi^2+\sin^2\chi\,d\psi^2)$, $0\le\chi<\pi/2$. The line has $\chi=0,T_g=\eta$: on the central timelike circle the two timelike embedding coordinates are $(1/y,\tau/y)=(\cos\eta,\sin\eta)$ and the spatial ones vanish. The full optical metric is
$$
-dT_g^2+d\chi^2+\sin^2\chi\,d\psi^2+\cos^2\chi\,d\eta^2.
$$
The spatial part maps isometrically into the unit sphere via $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$. Every designated segment realizes round distance $|\Delta\eta|<\pi$, so the strict speed comparison of §5 still excludes shortcuts. Homogeneity of the fiber preserves all local signs. Global hyperbolicity still fails: a diamond at fixed $\eta=0$ between center times $-2,2$ reaches arbitrarily close to $\chi=\pi/2$.

For an arbitrary affine geodesic the fiber path in parameter $d\sigma=d\ell/b^2$ is a fiber geodesic of constant signed squared speed $J_{\rm fib}$. It is complete: on the ambient unit quadric its position obeys $Z_{\rm fib}''=J_{\rm fib}Z_{\rm fib}$ in $\sigma$, whose global solutions lift to the cover. Meanwhile $(ds/d\ell)^2=g(k,k)-J_{\rm fib}/b^2$ and $d^2s/d\ell^2=J_{\rm fib}b'/b^3$. The positive floor bounds both parameter rates and the normal equation continues through finite affine endpoints. This proves completeness of all geodesics and excludes a proper connected same-dimensional $C^2$ isometric extension: a convex normal neighborhood of a boundary point would give a finite geodesic segment exiting the image. Without global hyperbolicity [14] does not give $C^0$-inextendibility here. Neither full extension is asserted by a chart receipt.

## Appendix B. Sharpness on unrestricted lines, not on the closed profiles

For the general line estimate of §6.6 take a fixed $\kappa_b=(\alpha-a_q)/3\ne0$, $f_g=1-\kappa_b R$, and a smooth positive weight on $(0,\infty)$. The slope interval there is necessary as well as sufficient for **universal nonpositivity** under the stated line bounds, with no Schouten restriction or residual sign. The following [external comparison](../../logs/20261231T150003Z.md#sharp-weights-when-the-multiplier-is-curvature) is analytical.

In coordinates $(\xi_b,\zeta_b,X_b,Y_b)$ on all of Minkowski space take $g=\Omega^2(-2d\xi_b\,d\zeta_b+dX_b^2+dY_b^2)$. Choose $B_b(\xi_b)>0$ constant off a compact interval, with values entirely in an interval where the bracket in §6.6 is positive, and nonconstant inside. Put
$$
 P_b=\sqrt{B_b\omega_g(B_b)},\quad A_b=(B_b-1)P_b^2/(6\kappa_b),\qquad
 \Omega=P_b(1+A_b\psi_b(X_b)).
$$
Require $\psi_b(0)=\psi_b'(0)=0$, $\psi_b''(0)=1$ (transverse derivatives only here). Since $R=-6\Omega^{-3}\Omega_{,X_bX_b}$, the multiplier is $1+(B_b-1)\psi_b''/(1+A_b\psi_b)^3$, equal to $B_b$ on the axis. To keep both floors globally take the double primitive from zero of
$$
 \psi_b''(X_b)=\frac{e^{-k_b^2 X_b^2}-m_b^{-1}e^{-k_b^2 X_b^2/m_b^2}}{1-m_b^{-1}} .
$$
Take $k_b>0$, $m_b>1$. The **unweighted** wider exponential dominates the narrower, and both are at most one. Thus $-1/(m_b-1)\le\psi_b''\le1$; the weighted wide term itself is only $1/m_b$ at zero. Scaling gives zero half-line integral of $\psi_b''$. For $X_b\ge0$ the primitive is $-\int_0^\infty\min(X_b,v_b)\psi_b''(v_b)\,dv_b$, so by evenness
$$
 \|\psi_b\|_\infty\le\frac{1+m_b}{2k_b^2(1-1/m_b)} .
$$
First choose $m_b$ so $(\sup B_b-1)/(m_b-1)<1$. At denominator one the multiplier is bounded below by the minimum of $1,\inf B_b,1-(\sup B_b-1)/(m_b-1)$, strictly positive. Now choose $k_b$ large: $A_b\psi_b$ is uniformly small, preserving positive floors for both $\Omega$ and $f_g$. The metric has Minkowski cones, hence global hyperbolicity and achronality of the axis $\zeta_b=X_b=Y_b=0$. Every geodesic continues: its covariant momentum has affine derivative equal to its constant signed squared speed times $\partial_i\log\Omega$, bounded in these coordinates. The bounded inverse metric then bounds velocities on finite intervals. Thus this smooth time-oriented spacetime is $C^0$-inextendible by [14, Theorem 1].

On the axis $d\ell=P_b^2d\xi_b$. Direct conformal contraction gives $R_{kk}=-2P_b''/P_b$ with **affine** primes (the original null contraction gains $P_b^{-4}$; compare [29, (3.1)]). Consequently $\int P_b^2R_{kk}=2\int(P_b')^2$ in affine measure. This attains the upper estimate, giving a positive weighted integral whenever the bracket is positive on the excursion. All line derivatives vanish outside the compact transition. At either endpoint power the same construction gives equality. This is an assigned sum, not a state; compare [2, (2)–(3), (37)–(42)] for the additional anomalous term and a localized perturbative transverse profile.

For this general excursion $P_b$ varies since $1-\tau_g\ne0$. Thus $\int G_{kk}\,d\ell=-2\int(P_b'/P_b)^2d\ell<0$, and the inverse-weight identity of §6.6 gives $\int\mathcal M_{kk}/B_b\,d\ell<0$.

**Transverse signs for the Gaussian.** In fact every nontrivial constant combination $\mathsf T_b=d_{b,0}G+d_{b,1}H^{(1)}+d_{b,3}H^{(3)}$ has both null signs somewhere. Thus the total, residual, model, field, assigned sum, compensation and individual signed pieces each fail global NEC/WEC/DEC/SEC whenever their coefficient triple is nonzero. The zero tensor passes all four. This is not a sign test restricted to the axis.

To see this, [freeze](../../logs/20270101T230003Z.md#the-gaussian-sign-and-an-end-restriction) $\xi_b$ at a value with $A_b\ne0$. Write $\eta_b$ for the flat metric and $w_b=\log\Omega$. The Ricci tensor and scalar Hessian are
$$
 R_{ij}=-2w_{b,ij}+2w_{b,i}w_{b,j}
 -(\eta_b)_{ij}(w_{b,X_bX_b}+2w_{b,X_b}^2),\quad
 \nabla_i\nabla_jR=R_{,ij}-w_{b,i}R_{,j}-w_{b,j}R_{,i}
 +(\eta_b)_{ij}w_{b,X_b}R_{,X_b}.
$$
Both have zero $\zeta_b\zeta_b,X_b\zeta_b,Y_b\zeta_b$ entries. Their $X_bX_b,\xi_b\zeta_b,Y_bY_b$ entries and traces equal those obtained by treating $\Omega$ as a function of $X_b$ alone. The pattern survives the Ricci square in (1): every internal $\xi_b$ pairs only with $\zeta_b$. Consequently the contraction on the actual null vector $\partial_{X_b}+\epsilon_b\partial_{\xi_b}+(2\epsilon_b)^{-1}\partial_{\zeta_b}$ tends as $\epsilon_b\downarrow0$ to the frozen $(\mathsf T_b)_{X_bX_b}+(\mathsf T_b)_{\xi_b\zeta_b}$. A negative limit gives a negative contraction at finite $\epsilon_b$.

Put $ds_b=\Omega\,dX_b$, $H_b=\Omega_{,X_b}/\Omega^2$ and use primes in $s_b$. In this frozen plane warp write $p_b$ for normal pressure and $N_b$ for that pressure plus density; the limit above is $\Omega^2N_b$. The Ricci slots are $-3(H_b'+H_b^2)$ normal and $-(H_b'+3H_b^2)$ tangential, with Hessian slots $R'',H_bR'$. Substitution into (1) gives
$$
\begin{aligned}
 p_b&=3d_{b,0}H_b^2+3d_{b,3}H_b^4+18d_{b,1}(2H_bH_b''+6H_b^2H_b'-(H_b')^2),\\
 N_b&=-2d_{b,0}H_b'-4d_{b,3}H_b^2H_b'-12d_{b,1}(H_b'''+6(H_b')^2+3H_bH_b'').
\end{aligned}
$$
In particular $p_b'=-3H_bN_b$. At zero $H_b=0$, $H_b'=A_b/P_b^2$; on $X_b>0$ the rate has sign $\sigma_b=\operatorname{sgn}A_b$, since $\psi_b'$ is proportional to the integral of $e^{-v^2}$ from $k_bX_b/m_b$ to $k_bX_b$. At infinity $H_b,H_b',H_b''$ vanish. If $N_b\ge0$, monotonicity gives $\sigma_b p_b(0)\ge0$, so $\sigma_b d_{b,1}\le0$. Equality forces $p_b\equiv0$ by its equal endpoint values, hence $d_{b,0}=d_{b,3}=0$ since $H_b^2$ varies.

For a nontrivial triple we would therefore have $\sigma_b d_{b,1}<0$. Put $V_b=\sigma_b H_b$. On any eventually nonincreasing positive tail with the same flat limits, integration of $N_b\ge0$ gives
$$
 0\le 2d_{b,0}H_b+\tfrac43 d_{b,3}H_b^3+12d_{b,1} H_b''+36d_{b,1}H_b H_b'
       -36d_{b,1}\int_{s_b}^\infty (H_b')^2\,ds_b .
$$
The integral is at most $\sup_{\rm tail}|H_b'|\,V_b(s_b)$. Hence $V_b''\le C_b V_b$ for some $C_b>0$. From any late $s_{b,*}$, comparison gives $V_b(s_b)\ge V_b(s_{b,*})e^{-\sqrt{C_b}(s_b-s_{b,*})}$: the difference vanishes at $s_{b,*}$ and tends to zero, and a negative interior minimum would contradict the differential inequality. This also rules out smooth termination at a finite flat collar by continuation by zero, under the same center and one-sign hypotheses.

For the Gaussian, with $b_g=k_b^2/m_b^2$, the primitive gives $\Omega_{,X_b}=O(e^{-b_gX_b^2}/X_b)$, whereas $\Omega_{,X_bX_b}$ is asymptotic to a negative constant times $A_b e^{-b_g X_b^2}$. Thus $H_b'=\Omega_{,X_bX_b}/\Omega^3-2\Omega_{,X_b}^2/\Omega^4$ eventually has sign $-\sigma_b$. The explicit exponential derivatives give the stated flat limits. Since $\Omega$ has upper and positive lower bounds, $s_b$ grows comparably to $X_b$, so $V_b$ decays faster than any exponential, a contradiction. Apply the argument also to $-\mathsf T_b$ for the other sign. No conclusion about arbitrary nonmonotone tails or about a quantum state follows.

**Why a good contraction on the line is not a residual hypothesis.** For a concrete variant take $0<\gamma_b<1$, $\kappa_b>0$, $P_b=B_b^{\gamma_b}$, $\psi_b=(1-\cos(k_b X_b))/k_b^2$, $B_b=1-\epsilon b_0(\xi_b)$ with $b_0$ a nonnegative smooth bump having a nondegenerate maximum at zero. Set $\alpha=-6\gamma_b\kappa_b$, $\beta=3(1+2\gamma_b)\kappa_b$, $a_q=-\beta$. For small $\epsilon>0$ the preceding completeness and floor arguments still apply. On the axis the mixed Ricci tensor is $R/6$ times the identity plus $R/3$ times the transverse $X_b$ projector and a null $d\xi_b^2$ part with one index raised. Its square thus contributes $(R/3)R_{kk}$, so $H^{(3)}_{kk}=-RR_{kk}/3$. Using (1) and $R=(1-B_b)/\kappa_b$ there gives
$$
 S_{{\rm cl},kk}=B_bR_{kk}+2\gamma_b B_b''
 =2\gamma_b(1-\gamma_b)(B_b')^2/B_b,\qquad Q_{q,kk}=-(1+2\gamma_b)B_b'' .
$$
The field integrates to zero, the assigned sum positively, the total negatively by $-2\int(P_b'/P_b)^2d\ell$. But at $\xi_b=0$ put $z_b^*=1-\cos(k_b X_b)$. To first order $\Omega-1=(B_b-1)(\gamma_b+z_b^*/(6\kappa_b k_b^2))$ and $R=-(B_b-1)(1-z_b^*)/\kappa_b$. Only $-2\partial_{\xi_b}^2\Omega$ and $\alpha\partial_{\xi_b}^2R/3$ contribute to the residual null component at this order. Thus
$$
 S_{{\rm cl},\xi_b\xi_b}=-(2\gamma_b+1/(3\kappa_b k_b^2))z_b^* \partial_{\xi_b}^2 B_b+O(\epsilon^2 z_b^*).
$$
The extra factor follows by differentiating the smooth remainder in $z_b^*$ (odd transverse derivatives pair) and using exact vanishing at the axis at this maximum. Since $\partial_{\xi_b}^2 B_b>0$ is first order, **no open tube** obeys residual NEC. The rank restriction also fails where the null and transverse terms coexist. Globally the residual, total, model, assigned field, sum and nonzero compensation each fail all four pointwise tests: use this transverse failure, the total and model negative integrals, the sign change of $B_b''$, the negative inverse-weighted sum and the difference of total and sum, respectively. This comparison concerns neither a global matter realization nor a small-and-slow FRW witness.

## References

1. N. Graham and K. D. Olum, [Achronal averaged null energy condition](https://arxiv.org/pdf/0705.3193v2), arXiv:0705.3193v2 (2007), Condition 1.
2. D. Urban and K. D. Olum, [Averaged null energy condition violation in a conformally flat spacetime](https://arxiv.org/pdf/0910.5925v2), arXiv:0910.5925v2 (2009).
3. W. Cesar e Silva and I. L. Shapiro, [Bounce and stability in the early cosmology with anomaly-induced corrections](https://arxiv.org/pdf/2012.10554v2), arXiv:2012.10554v2 (2020).
4. L. Gao, P. R. Anderson and R. S. Link, [Backreaction and order reduction in initially contracting models of the universe](https://arxiv.org/pdf/2308.11040v1), *Phys. Rev. D* **108**, 105011 (2023), arXiv:2308.11040v1.
5. N. L. Burwig and D. A. Easson, [Affine ANEC selects the closed FRW branch for geodesically complete cosmology](https://arxiv.org/pdf/2605.18965v2), arXiv:2605.18965v2 (2026), Sections 2 and 4.
6. K. Skenderis and P. K. Townsend, [Hidden supersymmetry of domain walls and cosmologies](https://arxiv.org/pdf/hep-th/0602260v2), arXiv:hep-th/0602260v2 (2006).
7. L. Grisa and O. Pujolàs, [Dressed Domain Walls and Holography](https://arxiv.org/pdf/0712.2786v3), *JHEP* **0806**, 059 (2008), arXiv:0712.2786v3.
8. C. Barceló and M. Visser, [Scalar fields, energy conditions, and traversable wormholes](https://arxiv.org/pdf/gr-qc/0003025v2), arXiv:gr-qc/0003025v2 (2000).
9. Y. Nakayama, [Does anomalous violation of null energy condition invalidate holographic c-theorem?](https://arxiv.org/pdf/1211.4628v1), arXiv:1211.4628v1 (2012).
10. O. Pujolàs, [Strongly Coupled Radiation from Moving Mirrors and Holography in the Karch-Randall model](https://arxiv.org/pdf/0809.0005v2), *JHEP* **0812**, 057 (2008), arXiv:0809.0005v2.
11. S. W. Hawking, T. Hertog and H. S. Reall, [Trace anomaly driven inflation](https://arxiv.org/pdf/hep-th/0010232v4), *Phys. Rev. D* **63**, 083504 (2001), arXiv:hep-th/0010232v4.
12. L. Parker and J. Z. Simon, [Einstein Equation with Quantum Corrections Reduced to Second Order](https://arxiv.org/pdf/gr-qc/9211002v1), §III.
13. J. Santos, M. J. Rebouças and J. S. Alcaniz, [Energy conditions constraints on a class of $f(R)$ gravity](https://arxiv.org/pdf/0807.2443v2), (1)–(7).
14. G. J. Galloway, E. Ling and J. Sbierski, [Timelike completeness as an obstruction to $C^0$-extensions](https://arxiv.org/pdf/1704.00353), Theorem 1.
15. J. Z. Simon, [Higher-derivative Lagrangians, nonlocality, problems, and solutions](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), *Phys. Rev. D* **41**, 3720 (1990), p. 3730.
16. J. Z. Simon, [Stability of flat space, semiclassical gravity, and higher derivatives](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7), *Phys. Rev. D* **43**, 3308 (1991), pp. 3314–15.
17. J. Z. Simon, [No Starobinsky inflation from self-consistent semiclassical gravity](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), *Phys. Rev. D* **45**, 1953 (1992), pp. 1954–55, [1957–58](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=5).
18. A. A. Starobinskiĭ, [Evolution of small perturbations of isotropic cosmological models with one-loop quantum gravitational corrections](http://jetpletters.ru/ps/1520/article_23236.pdf), *JETP Lett.* **34**, 438 (1981), pp. 438–39.
19. E.-A. Kontou and P. Meda, [Semiclassical Homogeneous Gravitational Collapse of a Conformally Coupled Field: An Initial Value Problem Approach](https://arxiv.org/pdf/2612.37425v1), arXiv:2612.37425v1, pp. 13–16, 19–22.
20. K. Sanders, [Static symmetric solutions of the semi-classical Einstein-Klein-Gordon system](https://arxiv.org/pdf/2007.14311v2), arXiv:2007.14311v2, (6), (24), Theorem 3.1.
21. C. J. Fewster and E.-A. Kontou, [A new derivation of singularity theorems with weakened energy hypotheses](https://eprints.whiterose.ac.uk/id/eprint/155342/8/Fewster_2020_Class._Quantum_Grav._37_065010.pdf#page=11), *Class. Quantum Grav.* **37**, 065010 (2020), (22)–(25).
22. E. Ling, A. Ohanyan and E. Woolgar, [The Penrose singularity theorem, MOTS stability, and horizon topology in weighted spacetimes](https://arxiv.org/pdf/2510.26675v1#page=9), Theorem 3.1(i).
23. E. Woolgar and W. Wylie, [Curvature-dimension bounds for Lorentzian splitting theorems](https://arxiv.org/pdf/1707.09058v2#page=4), Theorem 1.6 and p. 20.
24. J. W. van Holten, [On single scalar field cosmology](https://arxiv.org/pdf/1301.1174v2#page=19), arXiv:1301.1174v2, §8 (113)–(116).
25. N. Pinamonti, [Conformal generally covariant quantum field theory: The scalar field and its Wick products](https://arxiv.org/pdf/0806.0803v2#page=6), Lemmas 2.1–2.4.
26. P. Anderson, [Erratum: Effects of quantum fields on singularities and particle horizons in the early universe](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), *Phys. Rev. D* **28**, 2695 (1983), lower item.
27. J. F. Koksma and T. Prokopec, [Effect of the Trace Anomaly on the Cosmological Constant](https://arxiv.org/pdf/0803.4000v2), arXiv:0803.4000v2, pp. 3, 6, 13–14.
28. W. Cesar e Silva, N. R. Bertini and I. L. Shapiro, [Low-energy limit in the anomaly-induced action and the semiclassical cosmological bounce](https://arxiv.org/pdf/2608.09720v1), arXiv:2608.09720v1, pp. 9–12.
29. Á. Folkestad and S. Hernández-Cuenca, [Conformal Rigidity from Focusing](https://arxiv.org/pdf/2106.09037v1), arXiv:2106.09037v1, (3.1).
30. J. F. Koksma, [Dynamics driven by the Trace Anomaly in FLRW Universes](https://arxiv.org/html/0911.2997v1#S4.E19), arXiv:0911.2997v1, §§II, IV, (3), (7)–(9), (19)–(21).
