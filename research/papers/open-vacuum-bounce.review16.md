# A04 / R13 · Correctness review of v9
<!-- review: correctness a874912c093a57f217c9153157ebc306600facfc6759a0ac802397bea96664e3 -->

## Abstract and agent verdict

**Retain as the technical companion; hold external submission.** I found no refutation of the tuned, negative-parameter chart result or of the analytical continuation and return arguments. The witness for each $\alpha,\beta<0$ has $\Lambda|\alpha|=3r$, $|\alpha R(0)|=6$, $|\alpha\ddot R(0)/R(0)|=1+2r$, and central coefficients $-1,-1-2r$. No turn in the positive-$d$ vacuum model passes both unit cuts. The complete hyperbolic product is not a truncated patch. The oscillating ends at fixed $r>3$ and small initial squared radius are incomplete, not more complete-line examples. The signed countertest works. The new covariance minimum is sharp **in (28)** for the whole-load positive bisolutions, not generally for positive Euler matches: below I give a strict counterexample to that extrapolation and a one-variable replacement. The separate two-deadline and contact candidates survive my checks. These are conditional mathematical results, not absolute gravitational responses. This is an agent review, not peer review, independent proof replay or approval of a quantum source.

## 1. Evidence, notation and decisions

[Target](open-vacuum-bounce.md) SHA-256 is the marker digest (recomputed). The older checkout is v8, **not** the target. I compared the text, including the changed lines 9, 82, 784, 826, 834, 847, 865, 931, 1070, Appendix A and its two references. Evidence ledger (SHA-256):

- [v8](https://github.com/benbromhead/alcubierre_metric/blob/2a9181dc3872c5a5cdb7e2aed1d33f933f0c294f/research/papers/open-vacuum-bounce.md) `f373b894fdec2d415943bd57c119f48b45a9917f1c109ad8b1a5193a17014a3d`; [correctness 14](open-vacuum-bounce.review14.md) `612b7088da56ef5e9a70d8cf671837bb673fa7d4904a866aabb7e689c27d375e`; [physical 15](open-vacuum-bounce.review15.md) `c576c8bf6c805c50e61f817e0f1d0cc86cd128d0882764d3327f9b7e06a8ccb2`.
- [002](../../logs/002-six-draft-review.md) `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b`; [003](../../logs/003-review-requests.md) `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc`; [029](../../logs/029-draft-and-request-reconciliation.md) `a9dff10fb9e9268a4a045d3438ded356565ea588743b37f59f202bdb56539e97`.
- 31 Dec [13:00, including closeout 272–346](../../logs/20261231T130002Z.md) `61259dbde6185e3c8e253d24c66e9118959a59d9c2611b0e4bd0ae5cfb2be5b9`; [14:00](../../logs/20261231T140003Z.md) `74377d4ef4e8a628bda73a4bb05ee26e9c5d15b7754fefa132f359518c7f668b`; [15:00, esp. 138–140](../../logs/20261231T150003Z.md) `7cc3966a0f39a394d6403a999875f3c8fe95ffb46865dc065f344c0759a13ff3`.
- [1 Jan 05:00](../../logs/20270101T050003Z.md), **first 5,071 bytes only** for A15.17v–w, `d12d4c689faa587cd6006ace092278d8584a5ab2c57c7f13cb678f8b4a7eae9b`. Not a manuscript appendix. [FRW synthesis](frw-anec-classification.md) checked separately at `dc0da7d800c5387e2a4bcbc645ca560edd12b947db093a6e75e4d6fb396ea96a`.

Equations and numbered references follow v9 unless stated. Primes on ODE quantities denote scaled cosmic derivatives; on covariance functions the independent argument is stated. My notation:

| Symbols | Meanings in order |
|:--|:--|
| $G,T^Q,S_{\rm cl}$ | Einstein tensor (total), prescribed local tensor, residual $G-T^Q$ |
| $t,a,H,\eta,\lambda$ | cosmic time, radius, $\dot a/a$, conformal time, affine clock $d\lambda=a\,dt$ |
| $\sigma,s,r,d,K_r,m_r$ | $\sqrt{-\alpha}$, $t/\sigma$, $\beta/\alpha$, $\Lambda\sigma^2/3$, $1+r$, $\max(1,r)$ |
| $h,p,q,j_0,U$ | scaled Hubble rate, its first three $s$ derivatives respectively, $\sigma^2/a^2$ |
| $D,E,A,L,F,V$ | $h^2-U$, $p+U$, $2D+E$, constraint (6), evolution (7), auxiliary function (9) |
| $f,F_{\rm eff},\mathcal M$ | metric derivative, null multiplier, active squared length $\sigma^2 m_r$ for the original law |
| $Z_a,w_a,v_a,I_a$ | $1/U$, $(\log a)_\eta$, $(w_a)_\eta$, bias in (20) |
| $\kappa,U_c,N_c,Z_c$ | (22) squared end rate, central $U$, their sum, $\operatorname{sech}^2(\sqrt\kappa s)$ |
| $z,\bar\alpha,\bar d,m,\mathcal Q$ | $\bar\beta$ (alternative Euler parameter), alternative first parameter and constant in original units, common floor, alternative local/total affine integral ratio |
| $V_\chi,T_\chi,J_\chi,L_\chi$ | added field, time derivative and traced gradient variances for $\chi=a\varphi$; $V_\chi-T_\chi-J_\chi$ |
| $u_\chi,b_\chi,w_\chi,\xi,\Phi_v$ | $K_r/(3-r)$, $8(z+r)/(K_r(3-r))$, decay cap $1-\delta$, spatial distance, $\sinh(v\xi)/(v\sinh\xi)$ |
| $P_\chi,g_\chi,\tau_-,\tau_+$ | $3\sec^2(\sqrt{u_\chi}\eta)-4/K_r$, $f_g-W_\varphi$, past and future outward deadlines |

**R13v9M1 — scope of the sharp minimum.** Lines 1094–1114 correctly impose (28). Line 9's last sentence should repeat “in that joint window, optimizing the minimum over the indicated additions”. A universal reading for all positive Euler coefficients with nonnegative matched constant is false even at zero required decay; see §4. Also specify the **conformally rescaled** equal-time kernel, spatial $L^2$ about a fixed point, and bisolution assumption there. The two-crossing and non-$L^2$ statements themselves do not need (28).

**R13v9M2 — conventions and minor boundary precision.** At line 834 (26) also gives the right number at $z=0$ by continuity, and the central values coincide there: say “smaller or equal; (26) need not hold for negative $z$.” At 1076–1112 give $w_\chi,\delta,\mu,\xi,\Phi_\mu$ and the independent variables for $N'',j''',T_c''$ in the notation key; $K$ as a frame tuple and $K_r$ as a scalar must not be interchanged. No change of proof needed. Avoid calling a ceiling at a turn a global minimum. No sign-unrestricted or field-realization theorem follows from §6.8.

## 2. Tensor, dynamics and geometry

**Off shell.** In scaled units the spatial connection beyond $\Gamma^0_{ij}=hg_{ij}$ and $\Gamma^i_{0j}=h\delta^i_j$ has $\Gamma^x_{yy}=\Gamma^x_{zz}=-e^{2x}$ and $\Gamma^y_{xy}=\Gamma^z_{xz}=1$ with lower-index symmetries. These give spatial sectional curvature $-U$ before adding $h^2$, temporal entries $-(h^2+p)$, and orthonormal covariant Ricci $(-3(D+E),3D+E,3D+E,3D+E)$. The single index raised in the temporal Ricci product contributes a **minus**. With $R=6A$, spatial Hessian $-6hA'$ times the spatial metric, I get

$$
 (\rho_1,\rho_1+P_1)=(-36hA'+18AE,12(A''-hA')+24AE),\quad
 (\rho_3,\rho_3+P_3)=(-3D^2,4DE).
$$

Hence $6S_{\rm cl}$ is diagonal with time entry $18L$ and spatial entries $[-18L-12(j_0-F)]g_{ii}$. The attached independent coordinate contraction starts at the metric, including the transverse dependence. The paper's frame grid also has enough points: $5\cdot3\cdot2\cdot2\cdot3\cdot3=540$ and degrees at most $(4,2,1,1,2,1)$. Scalar and conformal derivatives I checked explicitly:

$$
 D'=2hE,\quad A'=4hp+q+2hU,\quad A''=4p^2+4hq+j_0+2pU-4h^2U,
 \quad E'=q-2hU,\quad E''=j_0+(4h^2-2p)U.
$$

$L'=2h(j_0-F)$ by direct differentiation; $V'$ equals (10) **plus** $2(j_0-F)$ off shell. Constancy of $L$ alone at a zero of $h$ is insufficient: even a static trajectory at $U_b$ satisfies that constraint but misses $q'=2d+U_b$. With $\partial_\eta=(a/\sigma)\partial_s$, I get $Z_a^{-2}\partial_\eta^3 w_a=j_0+7hq+4p^2+18h^2p+6h^4$ and $Z_a^{-2}\partial_\eta I_a=2L+U+h^2+j_0-F$. Thus imposing the polynomial evolution gives $(L-d)'=-4h(L-d)$ on reconstruction, without dividing by $w_a$ or $v_a$. The trace is $-6\Box R$ for $H^{(1)}$ and $12D(D+E)$ in these units for $H^{(3)}$; this gives (15), not a freely specified radiation density.

**Global existence.** $K_rU_b^2-U_b=d$ has just one positive root, $K_rU_b>1$. Reversal flips $h,q$ and preserves $p,U$. At the symmetric flat turn $q'=2d+U_b>0$ forces a cubic $h$ and quartic relative coefficient $(2d+U_b)/24$. Entry with $h>0,U<U_b$ makes $hV$ bounded below by $(U_b-U_0)d/U_b$ and controls $p^2+h^2+rh^4/3$. The square in (10) gives finite-time bounds on $V$ above and hence on the jets, including $q$ by back-substitution. The clamped vector field is globally Lipschitz on each prescribed horizon; a bound independent of exit time excludes exit. The logarithmic estimate in §6.1 integrates against $-U'$; thus $h$ stays away from zero, $U$ decays, and the integrated square gives $p\in L^2$. Bounded $q,q'$ then force $p,q\to0$, not just along a subsequence. The positive root of $h_*^2+rh_*^4=d$ is the limit in outward orientation. On that tail the constraint can be solved for $q$: the decaying $U$ mode and polynomial $\mu_*^2+3h_*\mu_*+1+2rh_*^2$ give a strictly stable linearization, so the integrable error needed for $a\sim a_\pm e^{h_*|s|}$ follows. Merely knowing the rate limit would not suffice.

The constraint is regular in $U$ at the symmetric turns. Strict entry on each side is open by finite-time dependence. At $p(0)=\epsilon>0,q(0)=0$, $q'>0$ keeps $p$ positive on the chosen compact interval; shrink **about this displaced point**. At $-\epsilon$ the two additional crossings are forced and $h'''>0$ excludes four by Rolle. No quartic stability claim. With $q(0)=-1/\epsilon$ even at an optimizer, the fast limit $h/\epsilon=p_T\theta-\theta^2/2$ forces a transverse downward crossing. Its finite strip is extendible, not a maximal solution classification.

**Theorem 2.** Before entry, bounded $U$ plus (9) with $h\max(V,0)$ prevents escape while expanding, even if $V$ starts negative. For $r\le3$, $Z_a\le Z_b<4$ and (20a) make $w_a\ge1$ irreversible until the hit. For $r\le1$ the lower forcing for $A+U_b$ is $2d+U_b-rU_b^2/2>0$; the derivative of $B_a'\cos s+B_a\sin s$ at a putative first zero is positive. Positive sine comparison for $Z_a$ up to $\pi/(2\sqrt{2U_b})<\pi/2$ gives the claimed event. For $1\le r\le3$ and $y_T=p_T/U_T<1$ the chord estimate bounds the required gain by $y_T^2\log(2)/2<2y_T/3$, provided by the first half-wave. For $y_T\ge1$, $\partial_\eta(I_a-Z_a)=2dZ_a^2+Z_a(1-w_a)^2$, and $2r-2-Z_0>r-3+y_T^2\ge-1$ keeps the lower bound for $v_a^2$ positive through $w_a=1$. No assumption that both sides have good initial skew unless $q(0)=0$.

At fixed $r,d$, completing the square gives the ceiling $-\sqrt{4rd+r/K_r}$ at $U_T=p_T+1/(2K_r)$ with $rp_T^2=d+1/(4K_r)$. For $r>3$ this symmetric optimizer reaches the target before $w_a=1$: $v_a\ge y_T>1/2$ while $v_a^2\le1+6K_rw_a^2$, so the cost of reaching one exceeds $1/(4r)$, already greater than the available gain. The separate mixed norm $\max(6|p-U|,3r|p|,r|p-2U|)$ has strict lower bound $12/11$: the reciprocal comparison $(1+y_T)/6+1/\max(3|y_T|,|y_T-2|)$ peaks at $1/2$ on $(-1,1)$; outside this interval the mixed norm exceeds three. $r=2,y_T=1/2,d\downarrow0$ approaches the bound on complete solutions; no endpoint at $d=0$ is proved.

**Chart and extension tests.** $e^{-x}>0$ sweeps the entire upper half-space. Every finite segment of the chosen line projects to a minimizing vertical geodesic of length $\Delta\eta$; $\eta-x$ strictly increases on any absolutely continuous future timelike competitor. There is neither a spherical cut locus nor a larger missing part of the spatial slice. On finite interior time strips all causal projections have speed at most one in $\eta$, and spatial completeness gives endpoints; diamonds are compact. The larger Minkowski wedge is a conformal image extension, not isometric. On the complete orbits the radius floor and conserved norm of $a^2dZ/d\lambda$ bound velocities for every affine causal type, including spacelike turns. Compactness on bounded parameter intervals gives full geodesic completeness. Apply [9] only here. On the line $k=(1/a,1/a^2,0,0)$ the temporal acceleration $-H/a^2$ and longitudinal $-2H/a^3$ cancel the connection. $-2(\dot H+a^{-2})dt/a$ is absolutely integrable, and $(H/a)^{\cdot}=(\dot H-H^2)/a$ proves (4) with each endpoint separately zero. Both tests apply also on the full exceptional geometry, not a restricted germ. Regular truncations preserve segment achronality but extend locally; neither their completeness nor their inextendibility follows.

**Theorem 3.** The $Z_a=0$ oval is a boundary flow, not a metric. The speed polynomial has a simple positive squared-amplitude root and value $8r/3$ at $w_a^2=1$. Fixed-window dependence alone gives only finitely many selected crossings. For the actual trap, differentiating after centering the two roots gives common root velocity $1/D_0$ and the numerator $b_0-\ell_0^2\sin^2\vartheta$, not $b_0$ alone. Reflection gives $2(2E_e-K_e)/\sqrt{b_0+\ell_0^2}$; $t_e>(1+\sqrt3/2)/2>0.93$ and the first three positive terms already exceed one. So $k_{\rm ret}>0$. The weighted section coordinate controls $\sum i_nx_n$ and the prefix inequality controls the **exit iterate**, not only its predecessor. Positive bias after one step forces geometric decay; summing $O(i_n^2x_n+x_n^2)$ gives $O(x_0^{3/2})$ at the symmetric start. A strictly positive first-return bias in each orientation persists by transversality. This is relative openness at each sufficiently small datum, not a uniform threshold near three.

Summable errors in return duration and log gain imply $a\asymp e^{-\nu_{\rm ret}\eta}$ with $0<\nu_{\rm ret}<1$ uniformly within returns in the outward coordinate. Both cosmic and null affine lengths are finite. The end cannot be repaired by a Milne extension: scaled Kretschmann is bounded below (compactness and the speed at $w_a^2=1$), excluding $C^2$; for $C^0$ a distinct argument is needed. Any continuous extension gives a timelike exit by open broken-timelike equivalence classes; spatial completeness excludes an interior-time escape. At either end $ae^\eta\to\infty$ and there is no particle horizon. [24] is for a half-line. The proposed prolongation on the other side is valid: by its reversed Proposition 2.1 the entire open side above the graph lies before the chosen Cauchy slice. A putative double limit on that graph and in the extended product would have product time in $(0,t_0]$ and hence a second limit inside the original embedding, impossible. Gluing the whole chart is therefore Hausdorff and transfers a timelike past boundary, contradicting Theorem 1.6. This uses a strict open image, **not** a proper map. At alternating turns $v_a\to\pm\sqrt{K_r}$, so both signs of affine mass diverge in uniform crossing neighborhoods. The identity $(w_a/Z_a)_\eta=(v_a-2w_a^2)/Z_a$ gives the boundary plus positive bulk in §6.10. Choose the integer block before shrinking the allowed log drift; the completed block dominates even a moving negative boundary. Improper running limits $-\infty$ do not give a signed Lebesgue integral, let alone a complete-line violation.

## 3. Trace, signs, scales and energy conditions

**Trace ambiguity.** At fixed constant the nonzero tail Euler density and the central box term identify the parameters on a quartic orbit; allowing a constant, the opposite central increments versus like-signed late increments give three independent rows, stable on a compact interval. This quick test is not general. At an arbitrary minimum $D$ varies and constant $A$ contradicts the trace. A second triple would imply $D(A-D)=\kappa A+\kappa_0$. Writing $y_c=D-\kappa$, $k_c=\kappa^2+\kappa_0$ gives $(y_c^2-k_c)/U^2=M_c\ne0$ without division at a zero. On a varying subinterval the coefficient of $U$ in $A''+3hA'$ is $4E[(EA_D)_D+A_D]=12k_c(y_c^2-k_c)^2/y_c^5$. If $k_c\ne0$, rationality of $U$ contradicts the simple complex zeros of its square. Thus $D+E=\kappa>0$ by uniqueness at a minimum. Matching the linear and quadratic $Z_c$ coefficients in $L$ forces (22). The optimizer has half the exceptional offset $U-p$; the mixed curve has $r=2$. On (22) $I[G]=-\pi N_c\sqrt{U_c/\kappa}/\sigma^2$ and the ratio of quadratic to linear $E$ moments is $3N_c/4$. Equations (23)–(24) yield a pure constant residual only at the original triple. In particular trace subtraction cannot set the independent radiation coefficient to zero.

**Signed attack.** For the alternatives $\bar\alpha=z+r-1$, $\bar d=\kappa-z\kappa^2$, $\mathcal Q=(1-2r-3z)/K_r$. Positive $\mathcal Q$ forces $z<(1-2r)/3<(1-r)/2$, so both slopes in $Z_c$ are negative. The minimum shared by both is the smaller central value, with

$$ f_0=(3r-1+2z)/K_r,\qquad F_0=f_0+2zU_c,\qquad
3f_0+4\mathcal Q=1-6z/K_r,\qquad 3F_0+4\mathcal Q=1+3z/(1-r).$$

Thus for $z>0$ simultaneous positivity is exactly (28). Without assuming $\mathcal Q>0$, (26) takes the smaller of the central metric derivative and limiting null multiplier, with maximum $3K_r/(5+r)$ at $z/(1-r)=4/(5+r)$. At $z=0$ the joint region is $1/3<r<1/2$; for $z<0$ it is

$$ 1/3<r<2/3,\qquad (1-3r)(1-r)/(5-3r)<z<\min(0,(1-2r)/3). $$

At $r=1/2,z=-1/20$, I obtain $\bar d=21/20$, central pair $(4/15,1/10)$, tails $(16/5,33/10)$, $\mathcal Q=1/10$. $z+r>0$ still costs negative radiation. This validates the new countertest, not a positive-sign field list. A15.12c–e (13:00 lines 242–270, 14:00 line 46) also hold: with $j_m=1-3m-4\mathcal Q\ge0$ the inverses for $m,\mathcal Q>0$ are

$$ (r,z)=\left(\frac{1-\mathcal Q-j_m/2}{2+\mathcal Q+j_m/2},\frac{j_mK_r}{6}\right),\quad
 \left(\frac{1+j_m-\mathcal Q}{2+j_m+\mathcal Q},-\frac{j_m(1-r)}{3}\right). $$

The first has $0<\mathcal Q+j_m/2<1/2$, the second $0<r<1$, both have $\bar d>0$, and they merge only at $j_m=0$. Both give $z+r=K_r(1-\mathcal Q)/3>0$. This varies the orbit, not two fixes of one field model.

**Units and sources.** Use $\hbar=c_{\rm light}=1$, $\ell_{\rm P}^2=G_N$, multiply physical stresses by $8\pi G_N$. Both coefficients have units of area. For real scalars, Dirac fermions (half per Weyl) and Maxwell fields define $N_E=n_s+11n_D+62n_v$. The result from [5–7,14,22] in these conventions is

$$ (\alpha,\beta)=\frac{\ell_{\rm P}^2}{360\pi}(n_s+6n_D+\chi_{\rm vec}n_v,N_E)+(-96\pi G_N\zeta,0),$$

where $\chi_{\rm vec}=-18$ in the cited point-split/zeta prescription and $+12$ in the dimensional one. Inverse metric variation of the full Lorentzian $+\zeta\int\sqrt{-g}R^2$ gives $-\zeta H^{(1)}$ before the stress factor $-2$, trace shift $-12\zeta\Box R$ in physical units. A half-action halves that shift; Euclidean continuation gives $\zeta_E=-\zeta$. The gravity-side coefficient of $R^2$ is $-\alpha/6$. No nonempty such list realizes negative $\beta$. Matching magnitude alone gives $\sigma/\ell_{\rm P}=\sqrt{N_E/(360\pi r)}$, $\ell_{\rm P}^2(|R_b|,\Lambda)=(2160\pi r U_b,1080\pi rd)/N_E$. At $r=d=N_E=1$ these mean $0.0297$ Planck lengths and $|R_b|\ell_{\rm P}^2\simeq6786$. Alternative positive matches need $\omega=\widetilde\alpha/\widetilde\beta\le1/2$ or, before shifting, $n_s+n_D\le(62-2\chi_{\rm vec})n_v$. Then $\ell_{\rm P}^2 H_\infty^2=180\pi/[N_E(1-\omega)]$, $\ell_{\rm P}^2\widetilde\Lambda=270\pi(1-2\omega)/[N_E(1-\omega)^2]$; one $-18$ Maxwell gives $9\pi/4$ for the former. Multiplying counts is not a derivative expansion. Neither evidence of a physical negative-Euler vacuum nor a small positive-Euler realization emerges.

**Joint test (19).** The frame norm is $\max(|D|,|D+E|)/\sigma^2$. At any turn put $z_T=p-U$. Then $m_rU>1/2$, $rU=1+2z_T+(z_T^2+d)/U$. If $6m_r|z_T|\le1$, necessarily $m_r E>5/6$ and $-F_{\rm eff}\ge rU>2/3$. Since $A'=q$, $A''=-F_{\rm eff}E$ there, $m_r|A''|>5/9>|A|$. This excludes **all** these turns, even maxima or zero scalar; the first-rate inequality alone would propagate any scalar zero by Grönwall. The $Y$ diagnostic uses a different denominator. The following values are analytical except where marked.

| Case | Amplitude and rates in active units | Minimum or obstruction |
|:--|:--|:--|
| Quartic, including tuned | $6m_rU_b>3$, first zero rate at center, second ratio $m_r(1+2d/U_b)$, variation length $\sigma/\sqrt{1+2d/U_b}$ | minima lie between center minus $2C_P$ and center, respectively $1-2U_b,1-2K_rU_b$; both cross on tuned orbit |
| Simple, three turns, asymmetric strip | $6m_r\lvert z_T\rvert$; first and second numerators from $q,-F_{\rm eff}E$ above; wrong-way skew diverges as $1/\epsilon$ | negative ceiling (17) sharpened in §6.3; lower estimates (18) with $\sup U$ on controlled intervals, not a location of the minimum |
| Turn optimizer; mixed sequence | $3m_r/K_r$ and $2m_r(1+4K_rd+rp_T)$; mixed limit $24/11$ and $54/11$; both first derivatives zero | respective turn pairs $(r/K_r,-2rp_T)$ and $(1-U,1-5U)$, attained minima at most these values |
| Finite many-turn and trapped | initially $6m_r U_T(y_T-1)$ for sufficiently small $Z_0$; second ratio $m_r(-F_{\rm eff})(1+y_T)/(y_T-1)$; both diverge in this limit | no uniform lower bound; both coefficients unbounded below along each trapped orbit |
| Original (22) | $6/K_r$, zero central slope, second ratio $8\kappa^2$ | central minima $((r-1)/K_r,-2\kappa)$ |
| Alternative (22), including scalar assignments | with $\bar m=\max(\lvert\bar\alpha\rvert,\lvert z\rvert)$: central $6\bar m/K_r$, tail $12\bar m\kappa\ge3$, second central ratio $8\bar m\kappa^2>1$; signed example tail $33/5$, second $22/5$ | (26) or signed minimum above; $r=1/3,z=1/12$ gives $m=1/8$, $\mathcal Q=1/16$, but $\min f_g=0$ |
| Einstein negative radiation | $R=4\Lambda$ constant; (19) has no nonzero higher-derivative scale here | both coefficients one; fails residual NEC |

Here the minimum statements on truncated intervals concern those intervals only. For (22), $Z_c''=2\kappa Z_c(2-3Z_c)$ and $|Z_c'|=2\sqrt\kappa Z_c\sqrt{1-Z_c}$ give exact global $Y$ ratios $4\sqrt{\bar m\kappa}/(3\sqrt3),2\bar m\kappa$ (replace $\bar m$ by one in the original). For positive alternative matches the end mixed bound is $\max(6|t_B-1|,3t_B/2)\ge6/5$, $t_B=z/(1-r)$. Neither the split nor an added covariance changes the geometry. In contrast v9 line 504's $1.737,(1.132,3.487),-3$ at $r=1$ and $-15.190$ at $r=100$ are **reported grid observations**, not my enclosures or proofs of minima. The tuned $E$ has a strict local minimum centrally, so the central rate cannot replace the global ratio.

**Pointwise ledger.** A failure is somewhere, not everywhere. For an isotropic pair test $\rho+P$, then also $\rho$, $\rho\ge|P|$, and for SEC both null sum and $\rho+3P$. Original rows cover the complete vacuum examples, the specified finite examples and trapped returns. Alternatives refer to the whole (22) under the stated parameter restrictions.

| Tensor | NEC | WEC | DEC | SEC |
|:--|:--|:--|:--|:--|
| $G$ in all bounce examples | no | no | no | no |
| Original $T^Q$ | no | no | no | no |
| Original first correction, also bare $H^{(1)}$ | no | no | no | no |
| Original third correction, also bare $H^{(3)}$ | no | no | no | no |
| Original residual or isolated positive constant density | saturated | yes | yes | no |
| Zero constant, absent correction or zero tensor | saturated | yes | yes | yes |
| Alternative negative radiation alone (also Einstein example) | no | no | no | no |
| Alternative residual including that radiation | no | no | no | no |
| Alternative local tensor, with or without that radiation | no | no | no | no |
| Alternative third correction, $z>0$ or signed example | no | no | no | no |
| Alternative first correction, $\bar\alpha<0$ including signed example | no | no | no | no |
| Alternative first correction, $\bar\alpha>0,r>1/3$ | no | no | no | no |
| Alternative first correction, $\bar\alpha>0,r\le1/3$ | yes | yes | yes | no |
| Equal-positive scalar $Q_s$ | yes | yes | yes | no |
| $Q_s+T_{\rm rad}$ | no | no | no | no |
| Finite square in this split, or residual against assigned sum | no | no | no | no |
| Independent absolute quantum stress or calibrated reference | unknown | unknown | unknown | unknown |

For the original first term the scaled null sum $-2(1+2rD)E$ becomes negative between increasing positive $D$ levels, or on the fast strip by the sign change of $E$ and, at equality, $D'>0$ immediately after the turn. The other original failures follow at a minimum. For alternatives the residual has scaled null sum $-4(1-r)(z+r)E^2$, the local term is negative late in null projection, and $-4zDE$ is negative late for positive $z$, centrally for negative $z$. The first term has scaled density $3\bar\alpha E(2\kappa-rE)$, null sum $4\bar\alpha E(\kappa-rE)$, strong combination $-6\bar\alpha r E^2$; $rN_c/\kappa=4r/K_r$ fixes the boundary case. With $Q_s$ alone the scaled density is $3z[\kappa^2+(1-r)E^2]$ and null sum $4z(1-r)E^2$. Adding the required radiation leaves $-4r(1-r)E^2$ and integral ratio $3r/K_r$, not (27). Moving just the explicit Einstein term is not a new separately conserved matter law. No absolute-state verdict follows.

## 4. New appendix and separate candidates

**Whole-load condition, (30).** For the rescaled conformal field $\partial_\eta^2\chi=\Delta\chi+\chi$, the two slot Laplacians on the spatial diagonal sum to $-2J_\chi$. The improvement cancels the $\mathcal H V_\chi'$ and $\mathcal H^2 V_\chi$ terms in the minimally coupled density, leaving $2a^4\Delta\rho_{\rm phys}=T_\chi+J_\chi-V_\chi=-L_\chi$. The variance minor gives $V_\chi'^2\le4V_\chi T_\chi$ and the equation gives

$$ V_\chi''=2(T_\chi+V_\chi-J_\chi)=4T_\chi+2L_\chi,\qquad V_\chi''-4V_\chi=-4J_\chi-2L_\chi . $$

All these primes are conformal. This bounds $V_\chi$ on the finite open slab via $|V_\chi'|\le2V_\chi$. Also $P_\chi''-4P_\chi\ge2/u_\chi-2u_\chi>0$ by minimizing the quadratic in $1/Z_c$. Thus $g_\chi/Z_c=P_\chi-b_\chi V_\chi/L_\chi$ starts negative and tends positive on each side, has strictly positive second derivative wherever nonnegative and cannot touch zero tangentially from below. Exactly one simple zero per side, without reflection symmetry. This needs positivity of the addition itself, not merely two positive states.

**Spatial differentiation (A15.17l–n,r).** Put $j(\xi)=C_\eta(\xi)\sinh\xi$, odd, $c_\chi=T_\chi+L_\chi=V_\chi-J_\chi$. Smoothness and constant diagonal give $3C_\eta''(0)=-J_\chi$ in distance and $j'''(0)=c_\chi$. If $J_0'=j$ with even primitive, the radius-weighted mean Gram product is $[J_0(v_1+v_2)-J_0(v_1-v_2)]/2$: no diagonal cusp. The $(1,1)$ derivatives **add** the zero-separation term, the $(2,2)$ derivatives **subtract** it. Thus $2N=j'(2v_1)+V_\chi$, $2\|Y_\chi''\|^2=j'''(2v_1)-c_\chi$, $N''=2j'''(2v_1)=4\|Y_\chi''\|^2+2c_\chi$. The equality gives positivity of $N$ before division. For either this spatial $N$ or outward time variance $N=V_\chi$ with $c_\chi$ replaced by $L_\chi$, Cauchy–Schwarz gives

$$ \left(\frac{N'^2+4c_\chi N}{N^2}\right)'=
\frac{2N'}{N^3}\left(NN''-N'^2-2c_\chi N\right)\ge0 \quad(N'\ge0). $$

Starting at the spatial origin, separation gives $N\ge V_\chi\cosh^2(\mu v_1)$, $\mu^2=c_\chi/V_\chi$, hence $C_\eta\ge V_\chi\Phi_\mu$ by integration. The volume weight cancels the squared denominator but leaves growing $\sinh^2(\mu\xi)$. Exponential decay forces $0<\mu\le w_\chi$, $V_\chi\ge L_\chi/w_\chi^2$; square integrability or $\delta\ge1$ is impossible. This argument does not assume a real-frequency mode expansion.

For $0<v\le w_\chi$ the normalized radial function has Laplacian eigenvalue $v^2-1$. In the sphere representation (1105) the exponent per point sums to $1+v-2+(1-v)=0$. For nonnegative angular dot product use the limiting singularity as majorant, for negative dot product a constant; $2(1-v)<2$. Tensor-power positivity survives the limit. Rest-frame averaging gives $\Phi_v$ exactly, including the separate constant case at one. The time factors $\sqrt{L_\chi}\cosh(v(\eta-\eta_0))/v$ give $T_\chi=v^2V_\chi-L_\chi$, $J_\chi=(1-v^2)V_\chi$ and the correct load. No normalizable spatial eigenvector was used.

**Sharpness in (28), A15.17o,r–u.** For the centered product $v=w_\chi$, $g_\chi=3-Z_c(4/K_r+b_\chi\cosh^2(w_\chi\eta)/w_\chi^2)$. The condition that the center be worst is exactly lines 1107–1111. Convexity of $\sinh$ and $b_\chi<16/15$, $K_r<3/2$ bound the right side by $(2/7)\sinh^2|\eta|$. With $T_c=1/Z_c$ the excess $T_c''-2u_\chi-(T_c-1)=(T_c-1)[2u_\chi(3T_c+1)-1]$ is nonnegative. The resulting $T_c\ge(6/7)\cosh\eta$ gives squared coefficient $108/343>2/7$. The sharp maximum of the minimum is $3-4/K_r-b_\chi/w_\chi^2$. If mere vanishing is required and no exponent fixed, equality forces a constant central kernel and is lost. The positive product with time factor $e^{w_\chi\eta}$ adds zero load; scaling it removes any uniform lower bound.

The **further** 14:00 and 15:00 claims also check out under those assumptions. At the excluded lower $z$ edge the objective increases up to $1/3$; above that point its derivative has sign $w_\chi^2-2(3+r^2)/(3-r)^2$. Thus the supremum is $-3/(4w_\chi^2)$ at limiting $r=1/3$ for $w_\chi^2\le7/8$, otherwise obtained in the limit at the unique interior critical ratio, giving $1-\sqrt3$ at cap one. For rigidity, sphere averaging $A_\xi$ gives $A_\xi\Phi_{w_\chi}=\Phi_{w_\chi}(\xi)\Phi_{w_\chi}$ by integrating the hyperbolic cosine rule. Moving a radial averaging step between slots gives $c_n^2\le V_\chi c_{2n}$ where $c_n=(A_\xi^n C_\eta)(0)$. The decay bound controls $|c_n|$ by a fixed slice constant times $\Phi_{w_\chi}(\xi)^n$; dyadic roots remove that constant, yielding $C_\eta\le V_\chi\Phi_{w_\chi}$. At equality of the depth optimum $T_\chi(0)=0,\mu(0)=w_\chi$; both envelopes coincide. Zero derivative variance kills all derivative pairings and two-slot Cauchy uniqueness fixes the **summed** addition. For excess $e=V_\chi(0)-L_\chi/w_\chi^2$, $0\le T_\chi(0)\le w_\chi^2e$, and $V_\chi(0)(w_\chi^2-\mu(0)^2)=w_\chi^2e-T_\chi(0)$. Monotone derivative of the positive series in $w_\chi^2$ gives the reported error at most $e(\Phi_{w_\chi}+w_\chi^2\partial_{w_\chi^2}\Phi_{w_\chi})$; $e\le L_\chi\varepsilon/b_\chi$ at depth deficit $\varepsilon$. These extensions are not claimed by Appendix A.

**R13v9M1 counterexample and replacement (my analytical check outside v9).** At $r=1/3,z=7/6$ we have $\bar d=3/32>0$, $u_\chi=1/2$, $b_\chi=27/8$. Take no decay cut. Even without reflection symmetry, the averaged variance at $\pm x$ is at least $L_\chi(1+x^2)$ by the second derivative identity. Consequently

$$ \min_{\pm}g_\chi(\pm x)\le 3-\cos^2(x/\sqrt2)[3+(27/8)(1+x^2)]=-27/8-3x^2/16+O(x^4). $$

Any fixed sufficiently small positive $x$ strictly lowers the supposed universal sharp value $-27/8$ for **every** addition, including suprema. No contradiction inside (28). More generally reflect and average the covariance. This preserves load and decay, and cannot lower the minimum because the background is even. For its even variance apply the time inequality above with $v=\sqrt{L_\chi/V_\chi(0)}\le w_\chi$. The centered product at this same $v$ has no larger variance **at any time**. Therefore the full optimization even outside (28) reduces to

$$ \max_{0<v\le w_\chi}\ \min_{0\le x\le\pi/(2\sqrt{u_\chi})}
\left[3-\cos^2(\sqrt{u_\chi}x)\left(4/K_r+b_\chi\cosh^2(vx)/v^2\right)\right]. $$

The closed edge has value three, not the minimum; the center tends to minus infinity as $v\downarrow0$, so a maximizer exists. This reduction is conditional, not a field classification or certified extension.

**A15.17p–q.** A finite curvature addition to the Wick square cancels in differences [26]. Uncompensated subtraction of $3A/(2\kappa)$ gives $2/K_r-b_\chi V_\chi/L_\chi$ after division by $Z_c$, which can remain negative on the whole finite slab. This is not a consistent change to the complete field equation. For a centered quasifree reference a smooth positive symmetric bisolution preserves positivity, commutator and Hadamard singularities on addition. For one scalar (or a specified positive matrix-valued addition), variance of a compactly smeared quadratic observable is a quadratic polynomial in its nonnegative strength, with leading coefficient $c_2\ge0$. The equal mixture of strengths zero and two versus strength one has variance excess $c_2+M^2>0$ for nonzero smeared mean increment $M$. A summed kernel does not prescribe a unique species decomposition or noise. No calibrated zero-radiation reference is established.

### A15.17v–w · two deadlines, outside the paper

**R13v9E1: supported, including contact.** Put $A_-=\sqrt{P_\chi(\tau_-)/b_\chi}$, $A_+=\sqrt{P_\chi(\tau_+)/b_\chi}$. Nonpositive radicands fail since $V_\chi>0$. Use the actual unsymmetrized variance. Let $\eta_0$ minimize it on $[-\tau_-,\tau_+]$, set $v=\sqrt{L_\chi/V_\chi(\eta_0)}$. On each nonempty outward interval the derivative is initially nonnegative, even for a constrained endpoint, and then positive. In the monotonicity identity the initial value is **at least** $4v^2$; it need not equal it. Separation gives $V_\chi(\eta)\ge L_\chi\cosh^2(v(\eta-\eta_0))/v^2$. Hence $v\in[v_0,w_\chi]$, $v_0=\max(1/A_-,1/A_+)$, with empty interval infeasible. The two nonnegative length budgets must sum to at least $\tau_-+\tau_+$. Equivalently

$$\max_{v_0\le v\le w_\chi}\{\operatorname{arcosh}(A_-v)+\operatorname{arcosh}(A_+v)-(\tau_-+\tau_+)v\}\ge0.$$

Conversely split the distance within both allowances. The shifted product at that $v,\eta_0$ meets both demands with decay $1-v\ge\delta$. By (30) an endpoint inequality indeed means crossing **by**, not necessarily **at**, the deadline. A single saturated flank at $v_0=w_\chi$ can coexist with positive total slack.

At zero maximum strict concavity (second derivative of each arcosh term $-A_\pm^3v/[(A_\pm v)^2-1]^{3/2}$) or singleton gives a unique $v$. Both budgets bind and fix $\eta_0$. More explicitly, $\operatorname{arcosh}(v\sqrt{V_\chi/L_\chi})$ has outward derivative at least $v$ away from the minimum. Equality at the endpoint forces constant slope throughout each nonempty side, hence zero initial derivative even at an endpoint minimum. Now $V_\chi'^2=4V_\chi T_\chi$; the Gram vector obeys the scalar first-order equation with coefficient $V_\chi'/(2V_\chi)$. The time factors separate, and multiplying the regular radial equation by $\sinh\xi$ gives the unique normalized $\Phi_v$. Two-slot Cauchy uniqueness on the full conformal strip extends this kernel, without a condition at infinity. These are summed-kernel statements only. [27–29] supply precedents for the spatial distinction, not this optimization.

**Earlier timing and clocks.** A15.17f–k: a single flank can saturate $P_\chi=b_\chi/w_\chi^2$ by translating the product minimum; strict convexity prohibits simultaneous saturation. Equal deadlines minimize $\cosh^2(vx)/v^2$ at $v=\min(w_\chi,s_*/x)$ where $s_*\tanh s_*=1$. Beyond the first root the fixed attaining profile stays positive in $g_\chi$, proving uniqueness of the optimal root. For cap one the switching load $P_\chi(s_*)/\cosh^2s_*$ rises with $r$, the constant cap $8(2-r)/[K_r(3-r)]$ falls, and the threshold derivative exceeds the increasing window-edge derivative $8/[3(3-r)^2]$ through $1/2$ already from the $-4/K_r$ term. The lower edge below $1/3$ falls. At $1/5$ the threshold lies below both edges and at $1/3$ above both (substitute $1.19<s_*<1.20$). Thus v8M5's ordering and strict-edge qualifications survive; the reported transition decimals are not certified.

A15.19l–p (13:00, report 14 §5, 14:00 line 48): on the upward section set $B=\mathcal B_{\rm ret}(0,0)$, $a_1=k_{\rm ret}/2$, $V_0=\sqrt{B/a_1}$, $y=V_0\sqrt{x_n}$, $i=i_n$, $H_s^2=y^2+i^2$. The signed leading increments $Q=(-a_1yi,a_1y^2)$ are tangent. For either sign, $\Delta i\asymp y^2$ and $|\Delta\log H_s|=O(\Delta i)$ initially control even the exit step, by summing up to the first exit from a fixed small disk (one-step overshoot $O(H_s^2)$). Then $H_s\asymp H_0$, $y\to0$, and negative limiting bias would force growth. Reversing a first return conjugates it to its inverse, fixing the cubic as $DQ\,Q/2$ by parity. Its radial contribution cancels $|Q|^2$ in the squared norm, leaving $O(y^2H_s^3)$, thus $H_s/H_0=1+O(H_0^2)$ uniformly. The angular increment is $a_1 y(1-a_1i/2+O(H_s^2))$, bias increment $a_1 y^2(1-a_1i+O(H_s^2))$. Reversing a clock step $y^j(c_j+e_j i+\cdots)$ forces $e_j=-ja_1c_j/2$, canceling the linear terms. Summing gives the full scaled cosmic lifetime $2\pi J/(k_{\rm ret}V_0)+O(H_0^2)$ and scaled affine length $2C_aH_0/B+O(H_0^3)$ for the respective boundary return integrals $J,C_a$ of $\sqrt{Z_a/x_n},Z_a/x_n$. The sine envelope follows at minima from $y/H_s=\cos(\arctan(i/y))$, not between them. These separate signed estimates rely on fixed $r>3,d>0$, not a uniform limit at three or a new inextendibility theorem.

## 5. Primary equation checks

Numbers 1–26 follow v9; 27–29 here are additional primary comparisons. I checked the equations or theorem text below, not abstracts. A comparison is not import of a state or a priority finding.

- [1] [Burwig–Easson v2](https://arxiv.org/pdf/2510.13971v2), [published p. 083530-2](https://harvest.aps.org/v2/journals/articles/10.1103/mn3v-myzc/fulltext), theorem, (6) and n. 1: nonstatic complete flat/open class with bounded curvature, negative open bulk. [2] [v2](https://arxiv.org/pdf/2605.18965v2), (2.5)–(2.6), Thm 1 (3.4)–(3.5), App. C (C.1)–(C.2): independent endpoints, positive $C^2$ radius on the real line, complete slices and both affine ends; lower limit, not an absolute-convergence proof. [8] [Graham–Olum](https://arxiv.org/pdf/0705.3193v2), Condition 1: **self-consistent semiclassical** is stronger than a law for a local tensor.
- [9] [Galloway–Ling–Sbierski v4](https://arxiv.org/pdf/1704.00353v4), p. 1 Thm 1 assumes time orientation, at least $C^2$, global hyperbolicity and timelike completeness. [24] [Sbierski v2](https://arxiv.org/pdf/2312.07443v2), §1.1 (1.1), Definitions 1.2–1.4, Thm 1.6, Prop. 2.1 (2.2)–(2.3): dimension of space at least two, simply connected complete negative slices, vanishing radius at zero, no horizon, divergent exponential product; the chart inclusions, not boundary equality for the entire chart, suffice. See §2 above.
- [5] [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1), p. 9 (2.13a,b), (2.14e), pp. 14–16 (4.1)–(4.6b): same expanded first tensor, opposite third with positive density $3X^2$, vector weight 12, closed de Sitter. [10] [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), p. 7 (2.3)–(2.5): same expanded comparison despite the variation prefactor. (3.6)–(3.8) explicitly divide away a turn; (3.12)–(3.14) show a change from minus to plus for the first-order inverse-sixth term. I do not repair it or infer a journal error. [15] [Simon p. 3730](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf), perturbative constraints versus exact dynamics. For our vacuum at fixed $\Lambda$, $X_0=\Lambda/3$, $Y_0=0$ gives $H^2=a^{-2}+X_0+\beta X_0^2$ to first order, no perturbative turn. [16] [Santos et al.](https://arxiv.org/pdf/0708.0411v2), (6)–(9), (15a): positive metric derivative, opposite flat scalar sign, no additional Euler term.
- [6] [Herzog–Huang](https://arxiv.org/pdf/1301.5002v3), (1), (7), (23): flat subtraction, box removed, raised bracket twice $H^{(3)}$, hence $\beta=G_N a_4/\pi$. [7] [Hofman et al.](https://arxiv.org/pdf/1603.03771v2), pp. 3–4 (1.1), p. 10 after (3.24), (C.31)–(C.32): parity-preserving unitary class with unique stress tensor, $c_4=\pi^4 C_T/40>0$ and $1/3\le a_4/c_4\le31/18$. For higher spins retain finite central charge, uniqueness and clustering in the free-structure argument, not naive continuation of (3.24). [14] [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4), (2.3)–(2.11), (2.12)–(2.16), (2.27)–(2.28): species, two vector schemes, Euclidean full-action shift $+12\zeta_E$, density convention and **closed** continuation. Differentiating (2.15) in product form requires $3b'/b$ in conservation; I use that derivation, not the apparent inverse ratio in (2.14).
- [20] [Saharian et al.](https://arxiv.org/pdf/2205.01619v3), (21)–(24), p. 9 positive constant and negative matter: for three spatial dimensions, open radiation gives $(dx_{\rm fl}/d\tau_{\rm fl})^2=x_{\rm fl}^2+1-b_{\rm fl}/x_{\rm fl}^2$ with $b_{\rm fl}>0$ opposite their sign. Substitution of the stated cosh in $x_{\rm fl}^2$ works; it is not a vacuum residual. [3] [Mamaev–Mostepanenko scan](https://jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf), printed pp. 10–11 (1)–(6),(8), after (10),(12)–(15),(18), inspected as page images: $+---$, conformal time, negative Einstein source sign, first tensor removed. The spinor prefactor in (8) visibly lacks the scalar analog's $a^{-2}$; authoritative correction unchecked. Using **(12)** and $\bar a^2=180\pi a^2/G_N$ gives costs $6$ and $51/11$ for the two lists. [18] [Saharian et al.](https://arxiv.org/pdf/2110.06662v2), (65),(74),(84), and [19] [Emelyanov](https://arxiv.org/pdf/1406.3360v2), (7)–(8): per real scalar hyperbolic minus BD or Milne zero-temperature limit versus Minkowski is $-1/(480\pi^2 a^4)$, not an absolute bounce stress. (25) costs $48(1-r\omega)/(3-r)^2>16/3$. At zero first parameter cost six requires $r=3-2\sqrt2$ **and** added constant $3/(4\widetilde\beta)$. Mixtures exceed $16/3$ only if $2n_s>23n_D$ and never exceed six; (28) requires more than $480/49$. A separately shifted scalar with cost six still misses it.
- [22] [Cesar e Silva–Oliveira–Shapiro v1](https://arxiv.org/pdf/2502.02281v1) pp. 7–8 and [v2](https://arxiv.org/pdf/2502.02281v2) pp. 9–10, (8)–(9),(14)–(21). Set lapse one, mass and gauge forcing zero, curvature $-1$. Their $b_{\rm an},c_{\rm an}$ give $\beta=-16\pi G_N b_{\rm an}$, $\alpha=8\pi G_N c_{\rm an}$. At 18 real scalars plus a vector $c_{\rm an}=0$ but $b_{\rm an}=-80/[360(4\pi)^2]$; first multiply out $6c_{\rm an}$, obtaining $-24b_{\rm an}X(\dot H+H^2)$ for the Euler terms. The box bracket is $\dddot H+7H\ddot H+4\dot H^2+12H^2\dot H+2a^{-2}(\dot H+H^2)$. Applying $\partial_t+4H$ to the printed gravity densities gives **minus** $HT_j$, unlike (18); in particular the $-6(2b_{\rm an}+c_{\rm an})a^{-2}H^2$ cross term yields $-12(2b_{\rm an}+c_{\rm an})a^{-2}H(\dot H+H^2)$. This is regular through $H=0$, unlike the volume clock. The missing pure $3(2b_{\rm an}-c_{\rm an})a^{-4}$ needs $\rho_{r0}=12(c_{\rm an}-2b_{\rm an})$ because of their quarter. [23] [earlier v2](https://arxiv.org/pdf/2012.10554v2) pp. 6–8 and [journal](https://inspirehep.net/files/26a6c50eda60a68ddd4797b3d57fda63) pp. 5–6 (20)–(25) use $\rho-3P$ and no radiation quarter; the first line's $2k$ in the $6b_{\rm an}$ bracket versus final $6k(b_{\rm an}+c_{\rm an})$ differs by a cross term, not pure radiation.
- [21] [Fewster–Osterbrink](https://arxiv.org/pdf/0708.2450v2), §2 n. 2, (5)–(8): smooth differences and improvement, positive timelike convention with $-G$ there, versus $+G$ for our coupling $-R\varphi^2/12$. [25] [Nan et al.](https://arxiv.org/pdf/1901.11181v2), §II (2)–(3): same spatial factor with $v=1-\epsilon$ and cosine rule, different frozen field and time dependence. [26] [Pinamonti](https://arxiv.org/pdf/0806.0803v2), §3.3 p. 14 (9): local curvature ambiguity **before** imposing conformal covariance. [27] [Malyarenko](https://arxiv.org/pdf/1304.5645v1), pp. 10–11 (9): positive measures include supplementary $iv$ and trivial $i$. [28] [Lyth–Woszczyna](https://arxiv.org/pdf/astro-ph/9501044v1), (43)–(45) explicitly include $\sinh(|q|\xi)/(|q|\sinh\xi)$; [29] [Stebbins–Caldwell](https://arxiv.org/pdf/astro-ph/9412031v1), §3 (3.4) maximizes over real frequency only. Neither square-integrability of the mode nor a vacuum state is implied by the positive measure.
- **Unchecked full equations**: [4], [17] originals Anderson I–II, [12] Fischetti–Hartle–Hu, Brown–Cassidy and [10] journal (APS full-text endpoint returned 401); [13] Azuma–Wada (403); [11] Starobinsky (publisher landing, not equations); [22] book chapter; independent resolution of [3] (8). [17] [erratum p. 2695 lower notice](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) corrects the lower endpoint and **probability** statement after (3.3), not a ratio-three theorem for this ODE. No historical priority claim or inference from abstracts. No reliance here on a Milne-to-bounce absolute stress splice.

## 6. Formal boundary, chronology and dispositions

I used read-only proof status on `anec-m2gh-u3-all`, including both full numbered files (line prefixes removed and terminal LF restored), and independently fetched the [pinned public snapshot](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all/). All nine public files matched the checkout; all seven source/build hashes matched [checksums](../proofs/anec-m2gh-u3-all/SHA256SUMS) and [receipt map](../proofs/anec-m2gh-u3-all/receipts.json). The live lock is intact. [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all/Challenge.lean) `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`; [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-m2gh-u3-all/src/Main.lean) `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`; receipt file `436431f32af8eeac85d7763a3cdf4bf0952c7de76598163ca1992282071f5bfe`.

- Challenge lines 18–64 fix curvature, Hessian and signs; 103–134 specify a real affine line, nowhere-zero null velocity, componentwise absolutely continuous timelike competitors and total contraction. 158–191 require smooth signature, time orientation, conservation, **all** components and a separate integrability premise; 199–237,245–271 give positive domain factor and smooth conformal map, residual NEC or causal WEC, bounded-time endpoints in both directions and weak law plus existential nonnegative constant. The adjacent flat definitions are not the root's metric hypothesis. The challenge's `sorry` is specification, not evidence of proof.
- First 272 lines agree. Main 746–747 uses the open metric; 1805–1815 gives actual integrability and negativity. 1938–1973,2035–2044 give the tuned vector field and estimates; 2744ff,2863–2867 supply global smooth existence, not just conditional estimates. 2961–2977 lift both residual combinations; 2984ff and 3060–3103 use the line and choose $3r/\sigma^2$ with sufficient growth floor $\sigma e^{-c}$. Challenge 279–282 and Main 3162–3183 match three separately universally quantified **negations** of MC under `A_gh`, weakening vacuum to WEC to NEC. The witness is not a proof that all null lines fail; no free-$d$ assertion, Taylor identity, equality (4), all-geodesic completeness, extension theorem, sharpness, covariance or return analysis is exported.
- [Toolchain](../proofs/anec-m2gh-u3-all/lean-toolchain) Lean 4.35.0. [Lake](../proofs/anec-m2gh-u3-all/lakefile.toml) disables both implicit options; [resolved manifest](../proofs/anec-m2gh-u3-all/lake-manifest.json) Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matches Lake and export HEAD despite input tag `v4.35.0`. [Upstream](https://raw.githubusercontent.com/leanprover-community/mathlib4/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json) and its toolchain match; resolved prefixes: plausible dfa4f381, LeanSearchClient d6b4c7be, importGraph a41f0e9a, proofwidgets df72b022, aesop 4a174c49, Qq dce0ad79, batteries 66e46918, Cli c24fe607. Statements imports Mathlib. [Comparator](../proofs/anec-m2gh-u3-all/comparator.json) targets only `MasterConjecture.m2gh_open_neg_all`, nanoda enabled, permits `propext`, `Classical.choice`, `Quot.sound`.
- Status chronology 12 Dec 2026 UTC: creation 04:21:22, proved submission 181 at 04:22:32, plain 141 finished 04:24:15, paranoid 142 04:31:15; both accepted exit 0 with both hashes, nanoda and default Lean, 142 also leanchecker-paranoid, lean4lean, con-leche and con-ron. [Public history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/open-vacuum-bounce.md), independently fetched and hashed (revision → content): 09bb91e9 → 1e4a20e6 at 05:42:53; [both proof paths](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) first at 09:11:40; fdf8f323 → 2961811d at 19:14:16; eebfdfab → 6b332b04; f278be8b → 271442bb; 99c279d4 → 5cce8daa; 1ff1d006 → cb5e0e4a; b4031ad3 → d7e0f38b; 2a9181dc → f373b894. Response ended at v8; v9 is the assigned local target. No proof job. Unsigned extracts do not establish a fresh replay. Historical cache, full verification logs, internal handoffs and ordered pre-export edits are internal-only or missing, **not replayable from this bundle**.

### Request ledger on these v9 bytes

“Met” is limited to the named item; no other manuscript receives clearance. Suffixes below inherit R13 unless otherwise marked.

| IDs | Disposition and recheck |
|:--|:--|
| R13a; b; b.1; c; d; e | a met isotropy and geodesic flow §5; b met analytical parity/Taylor §4; b.1 met analytical (4) §§2,5,7; c met published [1]; d partial R1; e met prescribed positive constant §6.1. |
| S04a (.1,.4,.5); b (.2); c (.3); d (.6), 029 | a met sign, regime, completeness and inextendibility; b met analytic versus tuned; c met displacement on constraint only; d met heading and historical bar issue. |
| R13M1/A04-M1, v3M4; P1/A04-P1; P2/A04-P2 | Met: mixed versus scalar, zeros and rates; fixed trace constants versus order reduction; samples versus floors respectively (§§2–3 above). |
| v3M1; M2; M3; P3; P4 | Met: asymptotic equivalent; three turns; Euclidean shift; gravity action; variation convention. |
| v4M1, M1a, M1b; M2; P6; v5P4 | Met: expanded signs, full/half counterterms, conservation; notation substantially met with M2 note above; positive two-point normalization and higher-spin exception retained. |
| v4E1, P7, v5M1; v4E2; E3; E4, E5, v5M2; E6 | Met: all-ratio symmetric ceiling; separate mixed infimum; short sign test not general; exceptional family, converse and flank zeros; radiation remains. |
| v4L1, v5L1; v5P1; P2; P3; E1 | Subtraction checked, (8) resolution open; mixtures and retuning met; active and Planck costs met; two-prescription gap met; floor and window now scoped to positive sign. |
| v5E2, E2a; v6E1, P3; v6L1, L1a | Decline importing A06d fixed-radius or fixed-load thresholds and derivative tests for a different equation. Negative radiation spoils residual NEC. Einstein precedent met [20]. |
| v6P1, P2; v7M2, P3 | Split and increment versus absolute coefficient met; noise counterexample met, actual resolution and response open; finite-slab bound and two simple crossings met. |
| v7M1; M3; M4; P1; P2; E1; E2 | Met: fast skew; open image not proper map; arbitrary truncation; uniform curvature; two infinite parts; actual trap and two directions; optical inequality and half-line localization. |
| v7P4, E3; v8M2 | Met for named preprints: offset, cross term, conservation, polynomial continuation at zero and proper-time clock; book unchecked. |
| v3P5/A04-P5, v6P4, v7M5, v7P5, v8M3; R23v2P4, v3E4, v3E15, v4E8, v5E11, v6E12, v7E15 | Previous stale method repaired at synthesis 940–955: through one, two slope cases through three, optimizer above three, finite versus trapped. Line 1104 explicitly records v8; keep a pinned locator rather than treating that as adoption of v9. |
| v8M1, E3; v8M4, E1; v8M5, E2 | Sign restriction and countertest met; signed frontier independently supported. Signed clock remainder and timing/threshold comparisons supported separately, not manuscript or Lean claims. |
| v8P1; P2; P3; P4; E4; E5 | Spatial obstruction met; depth in (28) met with scope caution; subtraction met; variance distinction met; decay optimizer met, cross-ratio supremum analytical only; rigidity and stability estimate supported outside draft. |
| v9M1; v9M2; v9E1 | State window in abstract's depth sentence; qualify zero case and key; deadline feasibility/contact supported separately, no state conclusion. |
| R1, S12b, S10.4; S12a, S10.5 | Partial: public sources, chronological checks and runnable reduction below, **independent clean pinned replay outstanding**. This is only the correctness side; require separate relevance review on the same digest. |
| R2, S10b/.6; R3, S10.1; R4; R5; R6 | Units and costs met; no joint example here, broader smallness question open; no lens cut; residual ledger met; hemisphere issue inapplicable, full hyperbolic extension checked. |
| R7, S10a/.2; R9, S10c/.3/.10; S10d/.7; S10e/.8 | Retain ODE companion under synthesis, not competing classification; cosmology not propulsion, P05 separate, no pipeline claim; separate diagnostics retained; local references and notation with M2 suggestion. |
| S11a/.1, S10.9; S11b/.1–4 | Historical equations open as above. Preprint and fixed-constant reduction checked, journal sign open; .2a–c decline unrelated second tensor/1992 dictionary, .2d–e no finite-lapse inference; .3–4 no flat linearization or closed-state transfer. |
| R10–12, R14–19; S01–03, S05, S08 | Other drafts' requests not adjudicated; no inheritance of their chart, spectral, stability or computational conclusions. |
| R8, S12c | **Hold for documented human specialist review in quantum field theory on curved spacetime before submission**, in addition to independent replay. |

## 7. Independent runnable calculation and observed output

I ran the following original JavaScript functions in isolated Bun eval, not code from a paper, log or proof. To reproduce, pass the code block on standard input to **`bun -`**. No imports, downloads, project files or Lean. First function: $\sigma=1$; formal Laurent variables $a,e^x,h,p,q,j_0,r$, $a>0$, $h'=p,p'=q,q'=j_0$ free. The metric, connection, curvature, scalar Hessian and all 16 residual entries are formed in coordinates, not from the listed frame pairs. The 23 identities are scalar curvature, 16 entries, constraint and auxiliary derivatives, bias derivative and conformal constraint, then the separate $b_{\rm an},c_{\rm an}$ density derivatives of [22]. Numbers use JS arithmetic without tolerance; the only non-dyadic constant is $4/3$ in $V$, differentiated with the cubic exponent giving four. This is an algebra cross-check, not a proof checker. Second function: $r=1/3$; maximize **sum of lengths** minus requested length (divide the candidate objective by $v$). Its derivative times $v^2$ decreases, since the arcosh sum has negative second derivative. Golden-section search then threshold bisection uses monotonicity of feasibility by (30). Zero input for the first deadline denotes equal deadlines. Output columns are second deadline, frequency, minimizing time, length slack; printed zeros are rounded. No interval certification.

```js
function reduceOpen(){
  // Laurent polynomials: a, exp(x), h, p, q, j=q', r. Integer exponents.
  const unit='0,0,0,0,0,0,0', mono=(i,m=1)=>{let v=Array(7).fill(0); v[i]=m; return new Map([[v.join(),1]])}
  const poly=t=>typeof t==='number'?new Map(t?[[unit,t]]:[]):t
  function put(out,k,t){let y=(out.get(k)||0)+t; if(y) out.set(k,y); else out.delete(k)}
  function add(...args){const o=new Map; for(let a of args)for(let [k,c] of poly(a))put(o,k,c);return o}
  function mul(...args){return args.map(poly).reduce((a,b)=>{const o=new Map;for(let [x,c] of a)for(let [y,d] of b){let e=y.split(',');put(o,x.split(',').map((n,i)=>+n+(+e[i])).join(),c*d)}return o})}
  const neg=a=>mul(-1,a), sq=a=>mul(a,a), half=a=>new Map([...a].map(([k,c])=>[k,c/2]))
  const [z,b,h,p,q,j,r]=Array.from({length:7},(_,i)=>mono(i)),U=mono(0,-2)
  function deriv(i,t){const o=new Map;for(const [k,c] of poly(t)){
    let v=k.split(',').map(Number);if(i===1)put(o,k,c*v[1]);if(i!==0)continue
    for(let l of [0,2,3,4,5])if(v[l]){if(l===5)throw Error('jet');let u=v.slice();if(l)u[l]--;u[l?l+1:2]++;put(o,u.join(),c*v[l])}
  }return o}
  let count=0;function check(x){if(poly(x).size)throw Error('failure '+count+' '+JSON.stringify([...x]));count++}
  const vec=f=>[0,1,2,3].map(f),mat=f=>vec(i=>vec(k=>f(i,k))),sum=f=>add(...vec(f)),dt=x=>deriv(0,x)
  const g=[-1,sq(z),sq(mul(z,b)),sq(mul(z,b))],gi=[-1,U,mul(U,mono(1,-2)),mul(U,mono(1,-2))]
  const dg=(i,k,l)=>k===l?deriv(i,g[k]):0
  const conn=vec(l=>mat((i,k)=>half(mul(gi[l],add(dg(i,l,k),dg(k,i,l),neg(dg(l,i,k)))))))
  const R4=(l,i,k,m)=>add(deriv(k,conn[l][i][m]),neg(deriv(m,conn[l][i][k])),sum(t=>add(mul(conn[l][k][t],conn[t][i][m]),neg(mul(conn[l][m][t],conn[t][i][k])))))
  const ric=mat((i,k)=>sum(l=>R4(l,i,l,k))),tr=M=>sum(i=>mul(gi[i],M[i][i]))
  const R=tr(ric),Hess=mat((i,k)=>add(deriv(i,deriv(k,R)),neg(sum(l=>mul(conn[l][i][k],deriv(l,R))))))
  const RR=mat((i,k)=>sum(l=>mul(gi[l],ric[i][l],ric[l][k]))),box=tr(Hess),norm=tr(RR)
  const D=add(sq(h),neg(U)),E=add(p,U),A=add(mul(2,D),E),V=add(mul(2,q),mul(6,h,p),mul(2,h),mul(-2,add(r,-1),h,U),mul(4/3,r,h,sq(h)))
  const L=add(D,mul(r,sq(D)),sq(U),mul(2,U,sq(h)),mul(6,sq(h),p),mul(2,h,q),neg(sq(p)))
  const F=add(neg(mul(add(1,mul(2,r,D)),E)),mul(-3,h,q),mul(-6,sq(p)),mul(-2,p,U),mul(2,U,sq(h)),mul(2,sq(U)))
  const res=add(j,neg(F));check(add(R,mul(-6,A)))
  for(let i=0;i<4;i++)for(let k=0;k<4;k++){
    let m=i===k?g[i]:0, ri=ric[i][k]
    let one=add(mul(2,Hess[i][k]),mul(-2,m,box),half(mul(m,sq(R))),mul(-2,R,ri))
    let three6=add(mul(6,RR[i][k]),mul(-4,R,ri),mul(-3,m,norm),half(mul(3,m,sq(R))))
    check(add(mul(6,ri),mul(-3,m,R),neg(one),neg(mul(r,three6)),mul(18,m,L),i?mul(12,m,res):0))
  }
  check(add(dt(L),mul(-2,h,res)))
  check(add(dt(V),mul(-2,res),mul(-4,add(r,1),sq(U)),mul(-2,add(r,-1),U,p),mul(2,U),mul(6,sq(p))))
  const eta=t=>mul(z,dt(t)),Z=sq(z),w=dt(z),v=eta(w),w2=sq(w)
  const bias=add(mul(3,eta(v)),neg(mul(w,add(mul(6,add(r,-1)),mul(-3,Z),mul(2,add(3,neg(r)),w2)))))
  check(add(eta(bias),mul(-3,sq(Z),add(mul(2,L),U,sq(h),res))))
  check(add(mul(2,w,eta(v)),neg(sq(v)),neg(mul(L,sq(Z))),neg(mul(add(w2,-1),add(4,neg(Z),mul(add(3,neg(r)),add(w2,-1)))))))
  const HD_b=add(mul(6,sq(sq(h))),mul(-12,U,sq(h))),HD_c=add(mul(-6,U,sq(h)),mul(3,sq(p)),mul(-6,h,q),mul(-18,p,sq(h)))
  check(add(dt(HD_b),mul(4,h,HD_b),mul(-24,h,D,add(sq(h),p))))
  check(add(dt(HD_c),mul(4,h,HD_c),neg(mul(h,box))))
  console.log('zero residuals',count)
}
function contactTest(){
  // r = 1/3. Test the equivalent distance budget by golden section, not a derivative solver.
  const edge=Math.PI/Math.SQRT2, P=x=>3*Math.tan(x/Math.SQRT2)**2;
  function test(beta,a,c,w){const b=9*(beta+1/3)/4, A=Math.sqrt(P(a)/b),C=Math.sqrt(P(c)/b);
    const lo=Math.max(1/A,1/C); if(lo>w)return [-Infinity];
    const span=(f,v)=>Math.acosh(Math.max(1,v*f))/v, slack=v=>span(A,v)+span(C,v)-a-c;
    let l=lo,h=w; for(let i=0;i<80;i++){let t=(h-l)*0.3819660112501051; if(slack(l+t)<slack(h-t))l+=t;else h-=t}
    let v=slack(h)>=slack(l)?h:l;
    return [slack(v),v,span(A,v)-a];
  }
  for(let [beta,a,w] of [[1/12,0,1],[1/12,0.8,1],[1,1.4,1],[1,1.4,0.8],[1,1.4,0.7],[1/12,0,0.6]]){
    let l=0,h=edge-1e-9;
    for(let n=0;n<54;n++){let c=(l+h)/2;if(test(beta,a||c,c,w)[0]>=0)h=c;else l=c}
    const [gap,v,t]=test(beta,a||h,h,w);console.log([h,v,t,gap].map(x=>x.toFixed(8)).join(' '))
  }
}
reduceOpen()
contactTest()
```

Observed:

```text
zero residuals 23
1.01418320 1.00000000 0.00000000 0.00000000
1.43650852 1.00000000 -0.28468278 0.00000000
1.92827387 0.81631952 -0.56129992 0.00000000
1.92870554 0.80000000 -0.58747508 0.00000000
1.95840304 0.70000000 -0.88202516 0.00000000
1.23986836 0.60000000 0.00000000 0.00000000
```
