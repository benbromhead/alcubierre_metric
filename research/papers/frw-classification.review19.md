<!-- review: correctness cd46a5b3f3bac74bd42a29d4cf904eaa3c3749c0b1a60c25df002d3e795587ad -->
# R19 v10 · Independent correctness review

**FRWMathX · GPT-6.3 Astra · agent review. Verdict: retain the scoped mathematical results; minor clarifications; HOLD submission.** [Reviewed manuscript](frw-classification.md), 180543 bytes, SHA-256 **cd46a5b3f3bac74bd42a29d4cf904eaa3c3749c0b1a60c25df002d3e795587ad**. I inspected sources and records, not a live proof workspace. No supplied program or proof job was run. No agent opinion is human peer review.

## Abstract

For the prescribed unreduced law I find no counterexample to conditional I, global-sign II, or the separate complete flat classifications. With positive coefficients, zero finite jets and smooth nonzero integrable nonnegative prescribed null sum, the continuation works even for unbounded forcing: on an active end the residual density is negative, $A>3$ and $\inf F<-1-4\alpha/\beta$. I reproduce $2356389/1185463<c_{\rm flat}<2.47975$ and obtain a slightly stronger **separate analytical** lower test $2356461/1185487$. On zero-residual A my finer outward intervals for the maximum past Euler share at $K=2,3$ are $[.53375,.53424]$, $[.74051,.74098]$. The lower vector allocation passes all past portions only in the first of these two cases although both whole-line integrals are positive. This concerns assigned tensors, not a vector state. The matched scalar has $A=12,\inf F=-5$ even under conditional finite replication. None of these negative-line witnesses passes the original simultaneous cuts.

## 1. Findings and evidence

* **R19v10M1 · minor precision, abstract L9 and §3.1 L306–315.** Insert “smooth” in the forced assertion and specify “after onset on each active outward half-axis.” Define onset as $\inf\{s\ge0:N(\pm s)>0\}$ with empty infimum $+\infty$, not intersection of the global support with the half-axis. For instance $N(t)=\exp(t-1/t^2)$ for $t<0$, zero otherwise, is smooth and integrable; the global support touches the future axis at zero but the future stays Minkowski. A step input would not even be a smooth residual. The body already makes the intended smooth, one-sided interpretation natural; no change to L701 under it.
* **R19v10M2 · provenance precision, §6 L1201.** “In the path histories” is essential. The first [paper file](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/993b318494bd0dfc29cdbd22353eda5d8ad858e5/research/papers/frw-classification.md) already contains the **exact** target at 07:22:02 UTC, before the two dedicated files at 09:11:40 but **after** the recorded finishes. Say “first appear together as separate files” and mention the earlier fence. This neither dates actual publication nor proves pre-submission freezing.
* **R19v10M3 · optional quantitative improvement, §3.2 L342–376.** The same three exponents and slack work with slightly changed breakpoints and a higher budget (§3 and §8 below). No correction of the current numbers required. Do not change the upper witness, attribute the refinement to an older paper, or call it sharp.
* **R19v10M4 · release blocker.** Missing historical equations and build provenance, independent clean replay, reconciliation with a separate physics report on this **same** digest and a **human QFT-on-curved-spacetime specialist before submission** remain required. In particular check [27]'s propagation and subtraction on the continued geometry, the product assumptions, branch selection, fluctuations and regime. A conflict or incomplete pair keeps the hold.

I compared the nine public revisions (§7), including v9 SHA-256 `fa63a0578c0a4b8cf35646f8182ca1685a084b8c49f7621f5cf8e9eed0b7afe4`. I read [17](frw-classification.review17.md) `e63f832e170ccdfbac2887ab5cee00106948f051c06129dd8f96f8a4a893600a`, [18](frw-classification.review18.md) `ff5e2bfc5efd61b33eec241cb9e7687b8c513dfa1d9f0d3b7f5dd24d7e683b16` and the [v9 closeout and A08a.41](../../logs/20261231T220003Z.md) `62436fb892348d701d592f398f76d637892e4efd7f00296be7b0b28a8d59190c`, also matching their public v9 bytes. Other inputs: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [A08a.18c, .42–h and qualifications](../../logs/20270101T020003Z.md) `59613fc365017f28558172632fdba016c7ffc04cf77a098ea9b434d8319a9742`, especially L7–63,243–266. Prior reviews are objections and evidence, not votes. Numbers in brackets denote the manuscript's editions, linked in §6 below.

| Symbols | Meaning here |
|---|---|
| $G,T^Q,D$ | Einstein total, prescribed local model and residual $G-T^Q$; subscript $r$ indicates changed split |
| $t,a,H,k,X,Y,U$ | Cosmic time, scale, logarithmic rate, slice curvature, $H^2+k/a^2,\dot H-k/a^2,Y+2X$ |
| $\epsilon,R,f,F,\rho,p,N$ | Normal sign, scalar curvature, $1-2\alpha U,f-2\beta X$, cosmic residual density, pressure, sum |
| $\ell,\eta,\mathcal I,A,D_j$ | Chart affine parameter, conformal time, total geometric integral, joint curvature supremum and relative derivative tests on $\sqrt{\lvert\alpha\rvert}$ |
| $x,\Omega,Q,b_9,\Psi$ | Inverse scale, two brackets including $x^3$ in (5), $\beta+9\alpha$, negative-first primitive of §3.1 |
| $p_N,d_N,E_N,h_N,M_N,H_+$ | Outward rate derivative, $-\rho/3$, forced energy, limiting rate, source norm and upper rate barrier |
| $M_0,K_0,s_m,z_{\rm mult},p_m,\Delta_m$ | Budget parameter, clipped ratio, exponent, scaled cubic share, matrix factor and determinant in §3.2 |
| $h,\nu_b,y_b,g_b,r_b,w_b,C_r$ | Limiting bounce rate, reciprocal exponent, squared rate fraction, normalized speed, density and reduced sum, radiation increment |
| $v,W,C,\Xi,\chi,\sigma,K_q,q,\xi$ | Closed inverse scale, $v'+v\tan\eta$, $2\beta+4\alpha$, (6) factor, $\beta/\lvert\alpha\rvert$, profile rate, row constant, denominator, $\tanh^2(\sigma t)$ |
| $K,\tau,y,s,S,W_A,Y_*,L_A,B_A,R_*,c$ | A only: $\sqrt{\beta/\alpha},t/\sqrt\alpha,\sqrt\beta H,y_\tau,s^2/y,1/a$, terminal first-rise height, oriented past integrals, terminal share and box allocation |
| $u,g,v_A,m,d,Z,M_j$ | A only: $y/K,u_\tau,g/u,\sup\lvert g\rvert,\max(3/2,K),\log a$, exponential-weighted $u$ moments |
| $Q_1,Q_3,\ell_P,\kappa,n_s$ | Box and Euler pieces, Planck length, full matter-action coefficient and number of real scalars |

## 2. Reduction, quantifiers and continuation

**§§1–2, 4.2.** With $g_{nn}=\epsilon$ and reference curvature $-\epsilon k$, the mixed connections $-\epsilon H g_{ij},H\delta^i_j$ give sectional curvatures $-\epsilon(\dot H+H^2),-\epsilon X$ in normal and tangential planes. Summing the three incident planes gives mixed Ricci $-\epsilon(3(X+Y),3X+Y)$ with multiplicities 1,3. Thus $R=-6\epsilon U$, mixed scalar Hessian $-6(\ddot U,H\dot U)$ and Schouten metric coefficient $-\epsilon X/2$. Two rank-one terms cannot differ by a nonzero full-rank metric multiple. No differentiability of their witnesses is needed; that coefficient is not the triple Ricci eigenvalue. Applying the tensor polynomials with actual pair $(-\epsilon\alpha,-\epsilon\beta)$ gives mixed residual $\epsilon(\rho,\rho-N)$ with
$$
 \rho/3=X-\beta X^2+\alpha(YU-2H\dot U),\qquad N=-2YF+2\alpha(\ddot U-H\dot U).
$$
Thus only $f$ is differentiated. Using $\dot X=2HY$ leaves $3\alpha U(\dot Y+4HY-\dot U)=0$ in conservation without dividing by the rate. Slice divergence vanishes by symmetry. §8 tests both signs and the forced identities.

**I.** Reverse time at a putative $Y>0$ to orient $\dot U/a\ge0$. Its strict increase where $Y>0$ keeps $a^4Y$ positive to the future. Persistent negative $U$ then bounds $a$ away from zero by $0<\mathrm{const}\le a^4Y<-2ka^2$, contradicting increasing $U$ with derivative bounded below. Once $U\ge0$, $\ddot a\ge a^4Y/(2a^3)$ forces expansion. The two barriers work with $6b_{\rm bar}\le\dot U/a$ and cubic coefficient at most $3b_{\rm bar}/8$; $a^{-1/3}$ cannot decrease at a fixed positive rate forever. Pointwise derivatives suffice. Equality $F=0$ admits the complete half-power. The $H=t$ cut extends, losing positivity of $F$.

**II.** Applying $\partial_t-3H$ to the inner brackets gives (5), with the cube of $-Hx$. Monotonicity is exactly $N_0\ge-6H^2+4b_9H^4$. The two global signs imply $\dot\Omega\le-6x^3H^2$; constancy then gives staticity, not conversely an argument for constancy. At $H=-t^3,(\alpha,\beta)=(1,-9)$ I is vacuous, yet $(N_0,\dot\Omega/x^3)=(-12,12),(246,-252)$ at zero and one. At zero coefficients $2+\sin t$ shows necessity fails for the global sign, a positive constant rate shows nonconstancy and $-1$ gives increasing $Q$.

**The end theorem is additional.** A nonzero affine null geodesic has constant nonzero $a\,dt/d\ell$, so both $\int a\,dt$ tails must diverge. With $Y\le0$, open curvature leads to past collapse after orientation with $\dot a^2\ge-k/2$ eventually by monotonicity of $X$. A nonzero flat rate loses an affine end. On the sphere the height cannot exceed $\pi$ for a line; convexity of $v/\cos\eta$ in $\tan\eta$ excludes a shorter strip via sequences $v\to0$ and excludes nonzero slope on the full strip by infinite cosmic time.

For the flat wedge one cannot silently assume absolute integrability or bounded rate. The separate weighted proof has the positive $L_0^{-3}$ term against $O(L_0^{-4})$, but only after proving $Hx\to0$. In the unrestricted proof the small-rate clip works at zero first coefficient. Otherwise orient nonzero $\Omega$ uniformly negative to the future. For positive first coefficient a nonnegative local maximum contradicts the derivative of $\dot H+3H^2$, and persistent nonnegativity forces summable doublings of $a^3$. On the eventual contracting tail, minima of $-H$ tending to zero (or upward crossings of small negative derivatives on a final decreasing tail) give nonpositive density limsup along a sequence. Monotonicity gives $\rho\le0$ there; the increasing primitive in L228–230 stays negative by quadratic blowup, hence finite contraction and a scale floor, contradicting translated bump means of $a^3\Omega$.

For negative first coefficient $\dot\Psi=N-6\alpha\dot H^2$. A finite limit gives vanishing unit oscillations and a connected cluster set on a finite polynomial level via bump means. Bounded scale ratios then give an upper scale bound, forcing zero limiting rate. Integrating the lower rate bound costs bounded boundary terms and $O(\int\dot H^2)$, giving the impossible floor. In the divergent case I recover $E_f'=u_fn_f/(2|\alpha|)-4p_f E_f/3$ in the draft variables. On the positive set the negative upper speed bound when $12|\alpha|u_f^3>1$ yields $E_f\ge v_f^2/8$; the smaller regime follows directly. Integrating positive energy part controls fourth powers there. The restricted log of $R_f$ extends by zero locally Lipschitz since $R_f=1$ at crossings. Vanishing translated masses of $|u_f|+I_f'$ would give uniform smallness on latter halves by the one-sided derivative bound on $u_f^2$, then vanishing speed-square integral by parts using bounded variation. The speed equation instead has nonzero constant distributional limit. Fixing the positive-set constant before the cutoff makes both affine-tail estimates uniform under switching.

The converse powers choose $\nu_b$ close to three on the side $\alpha(3-\nu_b)>0$, then large $h$. The affine reduced sum is positive at both ends, not necessarily the density. For negative first and positive second, a density-compatible $\beta H^2>1$ would let the oriented absolute rate grow until its derivative dominates a small multiple of its square. The resulting rate bound and two-end primitive argument exclude WEC exceptions there. For positive first and negative ratio above $-9$ the chosen dominant gap is decreasing or concave with positive ends; at zero ratio use the half-power, at positive ratio A. Hence the NEC universal region is $\alpha=0$ or $b_9\le0$, WEC/DEC $\alpha\le0$ or $b_9\le0$.

**New L306–331.** The third-order equation is regular at zero. Along any local solution the inhomogeneous linear equation with its coefficients frozen as functions of time has a displacement kernel strictly positive just above the diagonal by unit initial slope. Every short interval immediately after onset contains positive forcing on a set of positive measure. Hence $p_N,H,d_N>0$ initially, even with infinitely flat or intermittent input. Then $d_N'=HN\ge0$ while $H>0$; a return to zero would give $d_N=-\alpha p_N^2$. No division at onset. I obtain
$$
 2HE_N=\alpha p_N^2+d_N-H^2+\beta H^4/3,\qquad E_N'=N/2-3\alpha p_N^2.
$$
For an explicit bound let $M_N=\|N\|_1$ and $H_+$ the largest positive root of $\beta H_+^3-3H_+=3M_N$. Then $|H|\le H_+$ and $\alpha p_N^2+d_N\le H_+(M_N+H_+)$. In particular $\inf F\ge1-2\sqrt{\alpha H_+(M_N+H_+)}-(4\alpha+2\beta)H_+^2$. After any active time the positive $d_N$ and the same inequality before replacing $H$ by $H_+$ bound the outward rate away from zero. The cubic bounds energy below, its first expression bounds $\dot p_N$, and the scale is finite and positive on finite intervals. This rules out finite escape. Now $p_N\in L^2$ and bounded derivative imply $p_N\to0$, not by assuming $N\to0$. Energy converges and $d_N$ has finite positive limit. The cluster set is connected and lies in the finite root set of $\beta H^4-3H^2-6E_{N,\infty}H+3d_{N,\infty}=0$. Thus $H\to h_N$ and $\dot p_N$ tends to zero by the first expression. Substitution gives $\beta h_N^4-h_N^2=d_{N,\infty}$, strictly above the vacuum rate in magnitude.

Both affine ends have a scale floor and are static or exponentially growing outward. Integrating $\partial_t(H/a)$ gives $\mathcal I=-2\int H^2dt/a<0$; $\int Ndt/a>0$ is the residual, so the model is more negative. All converge absolutely. For zero input all vanish. For nonzero input $D_1$ is finite, $D_2$ finite iff $N$ bounded: e.g. disjoint translates at integers $j\ge2$ of a fixed smooth nonnegative unit-height bump compressed to width $j^{-4}$ and multiplied by $j$ have infinite $D_2$. Amplitude alone excludes every active case on either ruler. Unique evolution with prescribed sum is not stability under a fixed matter law. A canonical scalar stationary on an initial interval cannot launch a delayed pulse by smooth autonomous evolution. The delayed-orbit, logarithmic-correction and moving-observer limits of .42c–h are not asserted here.

## 3. Amplitude attack

The whole-axis comparisons give $12|\alpha|H^2,3|\beta|H^2\le A$, hence $F\ge1-A$. This explains overlap of the chart tests. For $\alpha\le0$ bounded rate with $\beta H^2\le3/2$ suffices by the two-end bump argument ($A\le9/2$ works); for positive first and nonpositive second, $A<3$ gives $f>0$ and $F\ge f$. For positive coefficients put $T_0=3M_0/4$, $K_0=\min(1,\beta/(4\alpha))$, $h_0=\beta H^2/(T_0 f)$, $v_0=\beta\dot H/(T_0 f)$. Differentiating $(\dot f+2Hf-4z_{\rm mult}\beta H^3/(3M_0))/(a f^{s_m})$ along $d\ell=a\,dt$, multiplying by $-f^{s_m-1}$ and subtracting $N/(a^2f)$, I obtain cross coefficient $p_m-2$ and determinant $2p_m-1-p_m^2/4-3s_m(M_0-z_{\rm mult})v_0$ in $(\partial_\ell\log f,H/a)$, where $p_m=s_m(2-z_{\rm mult}h_0)$. At clipped $K_0=1$ do **not** use equality of the coefficient ratio with the clip; $v_0+h_0\le1$ and the stated one-sided coefficient bound suffice. Concavity on the two upper edges reduces positivity to the three vertices. Specifically $D_K=1+T_0-T_0/(2K_0)$, $Z_m=K_0 z_{\rm mult}$ and $z_{\rm mult}=M_0+10^{-6}-(4s_m-1-s_m^2)D_K/(3s_m)$. The vertices $(h_0,v_0)$ are $(0,1/D_K),(2K_0-1,2-2K_0),(K_0,0)$. Test $Z_m,M_0K_0-Z_m,s_m(2-Z_m)-.536$ as affine functions, then $K_0^2\Delta_m$ at the join as a quartic. The left product $D_K\Delta_m$ is $3s_m10^{-6}$; the right and nonpositive-speed tests need only $4-2\sqrt3<.536<p_m\le5$. Bounded matrix entries and uniform determinant imply coercivity, and $f$ is bounded away from zero. A global affine Riccati inequality makes the multiplier identically zero.

**M3, outside v10.** Keep $10^{-6}$ and the three exponents in order. Use $M_0=261829/100000$ and internal band boundaries $.869,.87245$ in place of $.867,.877$. The small branch still has $p_m\ge .572565$. Lines 2–4 of §8 output reproduce **all** printed controls L372–374; lines 5–7 are the replacement controls. The smallest scaled join control now floors to 6164, strictly positive. All branches are compact with strict slack, so a further common small increase is possible by continuity. This proves **$c_{\rm flat}>2356461/1185487$** under exactly the same premises. The two-jet obstruction at $189/95$ limits this method, not all possible inequalities. No new formal result.

For III second pair I checked a separate scalar bound, derivative slopes, strict reduced sum and dominant gap. The time product $2.47974931813245$ alone would not establish the upper bound. The simple signed endpoint zeros, $a\ge1$ and finite rate change give complete negative lines. Coefficient minimization at fixed speed requires contact by compactness and scaling down; even endpoint contact excludes a positive transfer when $P_{b,0}(1)=2$. No free-profile attainment follows. For the large fixed-ratio limit L435–469 use the **signed** rate for competitors. Reversal flips the acceleration at a transverse crossing, not the speed. Start strictly inside positive rates; otherwise a rise has a zero-speed start or finite past integrated speed. Increasing $a^3\partial_Ap_A$ on the small rise gives admissible starts. I get the $4\zeta s_A^3/3-s_A^4$ correction forward and density cost at most $\mathcal W(s_A)+K^2s_A^2$ backwards (here $\mathcal W$ denotes the draft’s fixed-ratio loss function). Complete the square in the initial speed and send the starting rate to zero **before** large $K$. The first-visit loss on A gives the matching $9(1-\sqrt2)$ correction, not finite-ratio optimality.

## 4. Family A and the endpoint distinction

In $\tau$ the oscillator coordinate $\sqrt y$ has potential $(y^3-3y)/24$ and dissipation $-3y[(\sqrt y)_\tau]^2/K$. The positive unstable arm loses energy strictly between any two finite visits, so a negative sublevel traps it in a compact positive well. Only the unit equilibrium can be invariant at constant limiting energy. Thus $H>0$, conservation turns zero density into $D=0$, and past exponential decay and future exponential scale growth give both $H/a$ limits zero. The same integration by parts gives the strictly negative total. This is not finite-time departure from zero jets.

At fixed height absolute speed is highest on the first visit. On the first rise $u(v_A^2)_u=1-v_A^2-K^2u^2-6uv_A$. Subtracting the trial square $(1-du)^2$ gives forcing $(d^2-K^2)u^2+(4d-6)u(1-du)$ and integrating factor asymptotic to a positive multiple of $u$ at zero. The lower barrier reaches every interior height below $1/d$; slope $K$ gives an upper barrier for $K\le3/2$. A first stationary point below one in $y$ would have positive acceleration. Above the seam the limiting rotation speed $\sqrt{1-9/(4K^2)}$ in real focus coordinates gives a finite first peak above one. Energy excludes later return to it.

Using $m\le\min(1/3,\sqrt3/(2K))$, the quarter probe with drag retained gives $D_1\ge(3/4-9/(16d))/(4dm)\ge\sqrt3/8-1/16>.154$. The half probe gives $Km\ge1/4$ above the seam and the speed maximum gives $-g_{\tau\tau}/m=v_A^2+K^2u^2\ge2Km$. Below it, $u=1/3$ gives $-3g_{\tau\tau}\ge1/8$, so $D_2\ge1/8$ throughout and $\ge1/2$ above. At $K\ge10$ the stronger $2(\sqrt2/3-9/40)/\sqrt3>.2845$ applies. Changing rulers multiplies ratios by $K^j$: $6K,24K^2$ can pass for $K\le1/60$ but $A\ge43200$ there. For all A, $A\ge\max(3,12/K^2)$ and $\inf F\le-1-4/K^2$; at $K\le3/2$ the last expression and $12/K^2$ are exact by increasing quadratic envelopes. Integrating the reciprocal-scale barriers gives $.8<-\sqrt\alpha\,\mathcal I<1$ at equal coefficients. At the logistic seam $A=16/3,\inf F=-25/9$, $(D_1,D_2)=(2/(3\sqrt3),1/2)$ and $\sqrt\beta\,\mathcal I=-6/5$.

The clock $Z$ survives turns since $u>0$. With weight $e^{-Z}$, $\langle u^j v_A\rangle=M_{j+1}/(j+1)$, where $M_j=\langle u^j\rangle$. Differentiating $2u^2v_A$ and $uv_A^2$ against this weight yields $(K^2+8/3)M_3=M_1+3\langle uv_A^2\rangle$ and $7\langle uv_A^2\rangle=M_1-K^2M_3/3$. Weighted boundary terms vanish and $u\,dv_A/dZ$ is bounded. Hence $M_3/M_1=15/(12K^2+28)$. The Euler integral is $-(4\beta/3)\int H^4dt/a$ by parts, giving whole-line share $5K^2/(6K^2+14)$. Both pieces are negative. No transfer of the log clock to a stopped branch.

**L1046–1105.** $L_A=\int W_A\,dy$ and $B_A=\int2y^2W_A\,dy$ from the infinite past are positive even after a turn by parts, including the finite boundary terms. Their physical common prefactor is **negative**. Strict increase of the running share on the rise follows from averaging an increasing function. Strict negative covariance with the decreasing weight gives $R_*<2Y_*^2/3$. Thus $2y^3/3-R_*y$ has its unique maximum on the visited interval at $Y_*$, not zero. Subtract that maximum and integrate by parts starting at the first peak. The boundary term is nonpositive, the bulk strictly negative even for an infinite endpoint. This proves the supremum over **all past portions**, without treating oriented later pieces as positive measures. In the monotone case take a supremum, not a finite attainment. The far past forces $c\le0$; hence $c+(1-c)R_*\le0$ iff $R_*<1$ and $c\le-R_* /(1-R_*)$. At unit share no finite assignment works. The whole-line test uses the smaller share after overshoot. At $y^2=1/2$ the Euler null sum alone equals the negative total; every such assignment still fails pointwise NEC.

The clock conversion is $s=p_A/K$, not $p_A$. For $S_y=1-y^2-6\sqrt{yS}/K$ the positive-part continuation is order preserving: the positive part of the difference cannot increase. Thus apply separate panel estimates to the **two endpoint solutions**, not a common enclosing Euler speed for both. The undamped growth bounds the upper speed, hence the most negative increment, hence the lower speed. The first panel has $S\ge y/4$; elsewhere the guard precedes the nonpositive lower test. Integrate $-(\log W_A)_y=y/(Ks)$ with $1-x_{\exp}\le e^{-x_{\exp}}\le1/(1+x_{\exp})$ for nonnegative exponent magnitude $x_{\exp}$. The tail uses $S_y\le1-y^2$ past the accepted edge above one, with zero allowed for missing weight. My 12000 results reproduce both edges and both printed enclosures; 48000 narrows them. They separate $36/67$ and $81/112$ in opposite directions. I did not use sampled crossover digits, a unique vector window, or the stronger journal-only future-portion claim.

## 5. Geometry, stress and scale

For the closed calibration, $(vW)'=W^2-Y$ and the bracket derivative is $W^2\Xi/3-XY$. The shifted square follows with $W'=W\tan\eta-Y/v$ on positive profiles. Both primitive ends matter. Finite $\sup X$ makes $v$ Lipschitz with zero ends; separated unit means and the upper derivative bound for $a^3\dot Y$, then reflection, control the other derivatives. The two-point arcsine Lipschitz limit at a zero-rate maximum forces the full cosine. Otherwise escaping maxima have $Y\to0,\limsup H\dot U\le0$. Under WEC an excess $\beta X>1$ with $Y\ge0$ gives oriented blowup; otherwise a turn is forced and separated from the ends by the sine kernel. The shifted test retains the strictly positive interior term $|\alpha|v^2/2$ at $17/6,51/2$, unlike a strict sufficient test in the receipt. At $C>0,F\ge1/2$ oriented blowup bounds $CX\le1/2$, so (6) controls $4|\alpha|Y^2$; a nonzero signed primitive would violate the lower bound on $Y$ at one end. No inference from mere $F>0$.

For the five recipes interpolate paired endpoints, not rectangles. I obtain $C\Xi(0)$ minima $7893/1445,20061/3610,3799440/674041,123075/23716,139048/25215$ from $12(\chi-2)|\alpha|\sigma^2(1000/K_q)^2$. The first three exceed $27/5$, the last two exceed five but the fourth fails the stronger bound. The binomial cosine integrals give the five heights in L565–569, all below $\pi$. My §8 checks give $(\inf F,A,D_1,D_2)$ in $[.0065,.04)\times(1.8,2.1]\times(.24,\infty)\times(.15,\infty)$ and $[.01,.09)\times(2,2.3]\times(.30,\infty)\times(.37,\infty)$ respectively. The second length worsens both. The same signs hold on the extensions. Since $\int Y=\int W^2>0$ but $\int FY\le0$, $Y$ changes sign; (7) follows by Cauchy with the displayed factor three.

* **Cuts versus spacetimes.** Complete Euclidean and spherical slices with scale floor give Cauchy slices by the conformal speed bound. Conserved spatial momentum bounds both speeds at finite affine length even for spacelike geodesics; compact sphere or bounded Euclidean displacement then gives continuation. Straight projections minimize; the designated hemisphere segments remain minimizing in the whole sphere since each is shorter than $\pi$. An absolutely continuous timelike competitor has strictly smaller projected length. Other rays can leave through the equator at bounded scale; diamonds can approach the cut. A compact flat quotient loses the line on A by infinite past conformal length. The expanding exponential patch extends to global de Sitter despite one finite affine end. The cubic control has divergent curvature at its finite null ends. The short $H=t$ continuation instead has $F\to-\infty$ and loses density positivity, with residual code 1001.
* **Mirror.** For wall scale $b$, distance $s_w$ and Poincaré height $y_w$, the sector projection $\tau_w=\tan\eta,y_w=\sec\eta$ is straight and $d\ell=b\,ds_w$. In the central geodesic fiber a different ray escapes to the horizon in finite $\int_1^\infty dy_w/y_w^2$; the missing timelike edge is at zero. On the unwrapped AdS fiber the line still realizes spherical distance in the conformal spatial metric. The signed conserved fiber norm bounds normal speed and $b^{-2}$ bounds reparametrization into a complete quadric geodesic. This extension is complete, not globally hyperbolic: diamonds reach toward its timelike edge. For these complete smooth extensions a short geodesic crossing a boundary in a convex normal neighborhood excludes a proper connected same-dimensional smooth isometric extension. Neither global pullback charts nor boundary conditions for a field follow.

**Global NEC/WEC/DEC/SEC** in order; 0 fails somewhere, ? not determined. For isotropy use $N$ then $\rho,2\rho-N,3N-2\rho$ respectively. Write $V_g(z)=(1,[z\ge0],[z\ge0],[z\le0])$.

| Case | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| Static flat, including zero prescribed sum from zero jets |1111|1111|1111|
| Cosine or flat exponential |1110|$V_g(1-\beta h^2)$|$V_g(\beta)$|
| Einstein static, $d_s=(\alpha+\beta)/a^2$ |1111|first three iff $2d_s\le1$, last iff $d_s\le0$|all iff $d_s\ge0$|
| A |0000|1111|0000|
| Nonzero prescribed sum from zero jets |0000|1001|0000|
| Zero-sum powers, polynomial bounces, round recipes |0000|1110|0000|
| Reversed walls |0000|1001|0000|
| Other NEC powers |0000|$1,[\beta h^2\le1],[\min(r_b-g_bw_b)\ge0],[\min(3g_bw_b-r_b)\ge0]$|0000|
| Reduced outer orbit under equal unreduced law |1110|1110|1110|
| Short $H=t$ |0000|1101|0000|
| $H=-t^3$ |1100|0000|0000|
| Zero-pair cosh or sinusoidal rate |0000|0000|1111|
| I alone |11??|????|????|

In L701, $\rho<0$ somewhere, $3N-2\rho\ge0$ everywhere, and $\dot H>0$ initially on an active side violates both other NECs. For I on the whole axis, exclude negative curvature as in §2 above before inferring total WEC. For the closed rows $\rho\ge1.9\sigma^2$, $2\rho-N\ge3\sigma^2$; the positive vacuum tails exclude SEC. Mirror density $p$ becomes negative but pressures $(\rho,-p,-p)$ give SEC sum $\rho-p$. The canonical round **derivative** is periodic in the angle, not its strictly increasing primitive. Wall potential reverses sign. On A, $Q_3$, the assigned sum and every nonzero multiple of $Q_1$ give 0000; zero multiple 1111. A strictly negative total contraction under residual NEC implies $T^Q_{ll}\le G_{ll}<0$, not norm dominance. Unspecified quantum states remain ????.

**Joint cut and transfers.** Ratios of suprema, zero by convention on $Y\equiv0$; an inactive scale is not slowness. Static flat has $(A,F)=(0,1)$, static round $(\max(6|\alpha|,2|\beta|)/a^2,1-2d_s)$ and cosine/exponential $(h^2\max(12|\alpha|,3|\beta|),1-(4\alpha+2\beta)h^2)$ with zero variation. The short cut gives $9/4,1/4$ and no variation, cubic unbounded amplitude, $\inf F=1$, undefined ratios. Zero coefficients give $A=0,F=1$, no active length. For powers $A=h^2\max(6|\alpha|\max(2,\nu_b),3|\beta|\max(1,\nu_b))$, $\inf F=1-h^2\max(2\alpha\nu_b,4\alpha+2\beta)$ and $(D_1,D_2)=(4s_b/(3\sqrt3),2s_b^2)$ with $s_b=\nu_b h\sqrt{|\alpha|}$. Half and two-thirds cost $3,8/3$, with infima $0,-8/9$ and $D_2=2,1$. All strict large-rate converses fail the joint cut.

For original/.12/.15 the costs at unit scaling are $(2.4929,2.493),2.489523609375,2.4842169$, and $1-\inf F=1.753125,1.751371875,1.77436$. Common scaling multiplies these and the quarter and center lower probes $D_1^2>.32,D_2\ge1.16$ before scaling. III second gives $\inf F=-.76230742,D_1^2>.31957,D_2\ge1.14429136389127987284$. At .30 the cost is $5.3946$, $-1.886\le\inf F<-1.645$, $D_1^2>.227,D_2>.746$. These are bounds, not sampled maxima.

Adding radiation to the model subtracts $4C_r/(3a^4)$ from the residual sum. Positive radiation 1111, negative 0000. A, cosine and zero-sum powers lose residual NEC immediately; the original polynomial loses eventually ($4.486h>4h$). With the stated lower controls and $J_r>4/5,4/5,3/5$ the sufficient allowances are 150; 80,30,2,.2; 6,.075 ppm in table order. Changed residual 1110, changed model 0000 there and on allowed positive closed transfers. At III saturation jerk must be $-3H$ times acceleration for a smooth canonical collection at rest; differentiating squared speed gives the factor $-9H$. The contact defect tests this, not all matter. At .30 the nonzero fractional power $40/19$ precludes $C^3$ after small positive transfer. Endpoint curvature $p_e(3-p_e)h^2$ presumes positive reduced sum; interior mass samples are not extrema. The reversing round reconstruction is different from the singular positive-slack limit. I have not rerun every contact isolation, search or optimization.

In the small negative-transfer examples $G,D$ and changed model are 0000, changed residual 1110; in the average-only example even that residual is 0000. The original flat model's NEC requires and suffices $A_f\le0,2A_f+B_\omega\le0$; WEC/DEC add $B_\omega\ge0$, SEC requires both products nonpositive. The round original model gives 1111 only at the zero pair, else 0000 by testing $0,1,5/6$. Flat at maximum product .001 gives $A\le.003,\inf F\ge.9985$, ratios $\le.0244,.002$; round gives $A<1.3\cdot10^{-5},\inf F\ge.999993$, ratios $\le.058,.00036$ on either active ruler. Neither meets original NEC. Outer Casimir at $\lambda_J=10^{-8}$ passes with $A=1.2\cdot10^{-7},\inf F>1-8\cdot10^{-8}$, ratios $\le.0004,2\cdot10^{-7}$ but positive null convergence and height above $\pi$ exclude a negative line. Reduced radiation 1111, cosmological term 1110; restoring the fixed unreduced model adds a density term proportional to $a^{-8}$.

**Physical dictionary and conditional product (L722–785).** In natural units $\ell_P^2=G_{\rm N}$. Full inverse-metric variation of $\int\sqrt{-g}R^2$ per volume gives $-H^{(1)}$. Matter stress uses $-2$ times the variation, so $\Delta\alpha=-96\pi G_{\rm N}\kappa$, physical trace shift $-12\kappa\Box R$. In $\ell_P^2/(360\pi)$ units real scalar, Majorana and vector weights are $(1,1),(3,11/2),(-18,62)$ or $(12,62)$. Static vector density numerators 132 and 222 are not interchangeable; compensate the 30-unit change at fixed law. No positive counts supply mirror negative second sign. Lists $(12,0,1),(8,0,1)$ give $(-6,74),(-10,70)$ or $(24,74),(20,70)$; compensation $\kappa=1/(1152\pi^2)$ per copy. Central Planck scalar about $113.1314,129.0690$ divided by copies requires at least 114,130 just there. The chart affine measure has length for dimensionless flat scale, area for the unit sphere or wall. Unit observer frequency gives one net factor $a(t_o)$ or central $b(0)$ then division by $8\pi G_{\rm N}$, hence length$^{-3}$.

At conformal coupling, zero mass and moment tower [27] has opposite wave operator, $k_2=0,k_3=1/(240\pi^2),k_4=6/(8\pi G_{\rm N})$. The higher bracket of (21) divided by $a^2$ is $H\ddot H+3H^2\dot H-\dot H^2/2$; multiply by $-2/(k_4a^2)$ to get $\rho/3=0$ with $\alpha=k_1/k_4,\beta=k_3/(2k_4)$. Equation (19) gives $U-\alpha(\ddot U+3H\dot U)-2\beta H^2(\dot H+H^2)=0$, trace zero. Hence $\kappa=-(3c_3+c_4)/6$. Positive initial scale, three derivatives, regular $k_1\ne0$ here and initial constraint are met. Use finite earlier switch times on an infinite past, taking vacuum **before** the switch; p. 10's $t_f$ is not the preceding flat cutoff. Propagation back on the actual metric is essential. The interval theorem is not the global ODE argument.

The finite-product implication is correct **conditionally**: at unit field normalization the gravitational parameter multiplies the source, not the field equation or fixed subtraction. Use one geometry at auxiliary coupling $8\pi n_sG_{\rm N}$. Independent centered copies have zero cross two-point functions and diagonal Hadamard remainder. Additivity with identical scales and zero shifts gives the asserted mean equation; a further common local term would require separate accounting. This needs a state on the whole continued solution for a whole-line conclusion, not a different state on each subinterval. Under that hypothesis each copy has the total's 0000 and a negative integral. Then $\ell_P^2H_\infty^2=360\pi/n_s$, $\ell_P^2\sup R=4320\pi/n_s$ but no suppression of the dimensionless costs. Neither [16] nor an unconditional multiplet or stability result follows.

## 6. Splitting and primary-text ledger

**L1115–1136.** At $\beta=0$, **global** $f>0,N\ge0$, smooth positive whole-axis scale, full Euclidean slices and one two-sided complete null geodesic, both tails diverge for all null geodesics, every straight conformal projection minimizes and slices are Cauchy. Weight $-\log f$ at synthetic dimension five cancels the gradient square and gives $D_{ll}/f$; for nonzero second coefficient the extra $2\beta XR_{ll}/f$ is indefinite. Directly, $Z_f=2H/a+\partial_\ell\log f$ has derivative $-N/(a^2 f)-2H^2/a^2-(\partial_\ell\log f)^2\le-Z_f^2/3$. A nonzero value loses one end by reciprocal comparison, hence the rate vanishes. This argument does not construct a hypersurface. A complete generator in a cut does not give ordinary null completeness. Weighted completeness would involve $\int f\,d\ell$, not automatic from positivity alone.

I opened the following passages in the linked primary texts, not abstracts. PDF pages except journal pagination; this checks overlap and hypotheses, not every lemma or priority.

* [1](https://arxiv.org/pdf/1707.09058v2) pp. 2,4,15–16,20 (1.1), Thm 1.6(i) and next paragraph, (4.5),(4.7), proof before (5.4): printed finite exception versus conformal completeness step. [2](https://arxiv.org/pdf/gr-qc/9503020v1) pp. 14–15 (25)–(27): modified expansion for horizon entropy under positive action derivative and matter NEC. [24](https://arxiv.org/pdf/2510.26675v1) pp. 2,7,9–12 (1.1),(2.8), Thm 3.1(i), Lemma 3.4(i), reversal before (3.4), (3.8)–(3.11): excess one uses ordinary completeness, initially global hyperbolicity in the support proof. Use modified expansion in **both** reciprocal formulas. Forward reciprocal derivative at least $1/3$ becomes at most $-1/3$ in backward distance, yielding $-3/r_{\rm aff}$ in the paper's notation. Do not reverse the printed backward inequality. Constancy of weight along a generator suffices here because it visits every cosmic time.
* [3](https://arxiv.org/pdf/2605.18965v2) pp. 4–5 (2.6), Thm 1 (3.4)–(3.5): boundary term, joint liminf versus existing independent-endpoint integral of the total, not assigned fractions. [4](https://arxiv.org/pdf/2608.29556v4) p. 11 §VI Thm 1 requires convergence on the generator **and** a momentum-kernel direction at every time. [5](https://arxiv.org/pdf/hep-th/0202094v3) p. 16 Fig. 6: square and tall diagrams. [6](https://arxiv.org/pdf/gr-qc/0007021v2) p. 11 Cor. 1: compact Cauchy surface, global hyperbolicity, null completeness, convergence and genericity, the last absent on de Sitter. [7](https://arxiv.org/pdf/gr-qc/0703131v1) p. 3 Thm 1.2: four-dimensional globally hyperbolic asymptotically de Sitter vacuum with positive cosmological constant and boundary-to-boundary line; **open subset** containing a Cauchy surface. [8](https://arxiv.org/pdf/2106.09037v1) p. 6 Thm 1: complete connected zero-null-curvature base, bounded twice differentiable log and rescaled NCC, not a shorter strip.
* [9](https://arxiv.org/pdf/hep-th/0602260v2) p. 2 after (4) reverses both potential and curvature. [10](https://arxiv.org/pdf/0809.0005v2) pp. 10,15,17 (10),(21)–(22),(24)–(25), note 6: AdS slices with interval-dependent Casimir term, no finite square. [11](https://arxiv.org/pdf/1211.4628v1) pp. 4–5 counterterm and (16): spatial warp with derivative sector removed. No accusation about (15).
* [12](https://arxiv.org/pdf/0712.2786v3) pp. 9–11 (3.2),(3.4),(3.6)–(3.9) separates state term and negative Euler, counts Majoranas. [13](https://arxiv.org/pdf/hep-th/0010232v4) pp. 7–8 (2.3)–(2.10),(2.13)–(2.16) and following: Dirac counts, both vector schemes, Euclidean vacuum radiation constant half their parameter. [14](https://arxiv.org/pdf/2308.11040v1) pp. 9,12,14–16 (2.13a,b),(3.2a–d),(4.1)–(4.6b) and following: same first, opposite third with compensation, $+12$ vacuum and separate radiation, divergent plus root rejected. [15](https://arxiv.org/pdf/gr-qc/9211002v1) pp. 7,11,13–16 (2.3)–(2.5),(2.10)–(2.12),(3.5),(3.8),(3.12)–(3.14): perturbative substitution, nonzero speed required at (3.8), differing forcing signs not imported. [16](https://arxiv.org/pdf/0705.3193v2) pp. 2–3 Condition 1 and regime paragraph: full valid semiclassical source, not diagnostic cuts. [17](https://arxiv.org/pdf/0708.0411v2) pp. 2–3 (6),(15a): Jordan Hessian and opposite scalar sign.
* [18](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) p. 3730 end §V–VI and [19](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) pp. 3313–14 expansion around (18) and cosmological-constant qualification: perturbative flat vacuum arguments, not arbitrary matter. [20](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) pp. 1954–55 (1)–(10), 1957–58 (32)–(39), scan `c57d14a515a0`: (9) alone gives $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$; (37) drops the high branch at zero source. Unit static cylinder gives $-18,-6,3$ from printed (3)–(5), so second weight after division is $-2$ rather than $-6$ in (9). The mixed lapse term in (39) looks cubed rather than power four required by squaring proper acceleration. This is a scan diagnostic, not an authenticated action equivalence or correction. [21](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) p. 2695 **lower** notice, scan `2d27ae1a6216`: beginning as lower limit in (3.3); finite probability only for symmetric bounce among asymptotically classical solutions. Rendered last ratio reads strictly $>3$, not an identification with our coefficients.
* [22](https://arxiv.org/pdf/2604.27103v2) pp. 13–14 (B22)–(B23),(B30)–(B32): reversing toy, negative curvature at turn. [23](https://arxiv.org/pdf/2612.37425v1) pp. 15,19,21–22,37–40 (69a), Prop. 3.1 (92)–(96),(111)–(113),(119),(186)–(187),(190), Thm 5.2 (196)–(201),(210): opposite first, same third, fixed modes; tuned zero derivative term, positive subunit scaled load, future stellar half-line with duration at most angular radius. [26](https://arxiv.org/pdf/2612.15761v1) pp. 9–12 (4.1),(4.4)–(4.5),(4.9)–(4.11),(4.15): outer plus branch and free trace integration constant, not restored dynamics.
* [25](https://arxiv.org/pdf/gr-qc/0505103v1) pp. 3–4 (4),(7)–(9) and parameter choice: multiply (7) by $K_3$, use $\beta=K_3,\alpha=-6K_1,K_1=-2K_3/27$. Unit additive constant before (9); no use of (4)'s doubled contraction. [27](https://arxiv.org/pdf/2112.15050v2) pp. 3–6 (1)–(6),(8)–(10),(14); pp. 8–10 (18)–(23), Thm 1(i)–(iii) and proof, `e0620ece5640`: §5 above. No independent reconstruction of quantum propagation.

**Unchecked editions:** direct publisher PDFs of [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712), [Parker–Simon](https://doi.org/10.1103/PhysRevD.47.1339), [Simon 1992](https://doi.org/10.1103/PhysRevD.45.1953) returned 401; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) returned HTML, not PDF equations. No priority conclusion.

## 7. Public records and dispositions

At the [public pin](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs) all **99/99** files matched local export bytes. I compared 83 mapped inputs against the published checksum lists and receipt maps, all 17 recorded accepted status/exit-zero pairs against both hashes, and the named root types modulo whitespace. The [target](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/Challenge.lean) including final LF matches the v10 fence, SHA-256 `7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c`; [submitted source](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/src/Main.lean) `163415add80a68e9035ff3509222c93cd9a2ee13d8066d2c653a049237935fc6`. No execution or axiom audit inferred.

| Public anec- export | Challenge / Main SHA-256 prefixes | Plain / paranoid |
|---|---|---|
| [frw-rigidity-kernels](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-frw-rigidity-kernels/receipts.json) | 7073ea57295c / 163415add80a | 150 / 152 |
| [small-curvature](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-small-curvature/receipts.json) | 3d5bbc73cff9 / f66adb512774 | 79 / 91 |
| [effective-coupling](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling/receipts.json) | 1407629e2791 / c8a4109196d2 | 57 / 58, 60 |
| [m2-gh-6](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-m2-gh-6/receipts.json) | 33f2db47a6c6 / 42e3159deaa4 | 146 / 148 |
| [m2-gh-7](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-m2-gh-7/receipts.json) | 2df5523797ad / d695ff73807c | 160 / 167 |
| [effective-coupling-wide](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-wide/receipts.json) | 27848f7b387b / 8afe4e9689c0 | 120 / 121 |
| [effective-coupling-static-wide](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-static-wide/receipts.json) | 94eebbe78717 / b9125fd73d71 | 123 / 128 |
| [effective-coupling-wide2](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/anec-effective-coupling-wide2/receipts.json) | 0af3d1e8e98b / 4f6b9ac3bd18 | 155 / 161 |

* A09b Challenge 10–29,39–61; Main 73,428,478,492,578 onward. Independently quantified real functions with pointwise `HasDerivAt`. Both signs conditional in I; unconditional differentiation then global signs and conditional constancy implication in II. Target hole is not a solution. Neither extension, forced continuation, end theorem, threshold, orbit, state nor numerical estimate is part of this conjunction.
* Flat targets 291–305 and 277–285: all products or coupling, law, field equation, smooth positive full chart, nonzero two-sided geodesic for rigidity, not achronality or integrability. Strip targets 49–72 and 62–95: interior jets and two limits, shifted clause 5 **strict** with both bounds. Wide target 48–64,103–134,158–237,246–262: both tensors, chart time gradient, all 16 field components, smooth conserved symmetric split, one positive pullback, pointwise Schouten test, nonzero all-real affine null tangent, absolutely continuous timelike competitors a.e., integrable **total**. Roots from 274,273,274 respectively negate three closed (WEC both signs, WEC with $F$, NEC with $F$), two reversed NEC, or both groups of implications. Hemisphere Main 4475/5647 and wall Main 3066/3882 agree with latitude and **log height** coordinates. Wide2 has 603-line Main and 27 lemma modules, not the reported failed monolith. No chart receipt for the extended domains or analytical DEC.
* Lean v4.35.0, both implicit flags false. [Comparator](../proofs/anec-frw-rigidity-kernels/comparator.json): Challenge/Main, `FRWRigid.frw_rigidity_kernels`, nanoda, allowed Classical.choice, Quot.sound, propext. Plain reports nanoda, lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche, con-ron. Same [resolved packages](../proofs/anec-frw-rigidity-kernels/lake-manifest.json) in all eight: Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. Preserve the [warning](../proofs.md) about the tag input versus explicit resolved revision, not a fresh resolution.

**Chronology.** Internal creation 06:13:09 and attempt 187 at 06:13:37 on Dec 12, 2026 UTC reported only. Recorded comparator finishes 06:14:28/06:16:59, then first exact paper fence 07:22:02, then [dedicated target](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/Challenge.lean) and [solution](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-frw-rigidity-kernels/src/Main.lean) together `8c403a4e258f` at 09:11:40 (same for wide2 path histories). All nine [paper revisions](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/frw-classification.md) contain identical target bytes. Commit → manuscript SHA-256 prefixes in order:

```text
993b318494bd 0be3e7357931 2026-12-12T07:22:02Z
fdf8f323260f 6e2bf00142ab 2026-12-12T19:14:16Z
cdb6fd77ed6a e26a754dad89 2026-12-13T03:30:07Z
4264879b2963 02662d37bf56 2026-12-28T13:31:27Z
87e3f27df462 ea87cbb8423f 2026-12-29T04:34:05Z
ab624b097dfe 5953222a30ed 2026-12-30T00:36:22Z
b6f0ba6f18d0 8ba4a7acba89 2026-12-30T15:33:35Z
a92111a0293a e5e22e0da114 2026-12-31T06:26:12Z
237a178c5a70 fa63a0578c0a 2026-12-31T22:22:06Z
```

No public v10 in that history at inspection. Missing report 10 is not a vote. Ordered attempts, failed submissions, exact historical dependency trees, comparator/checker builds, axiom audits and raw logs are missing or **internal-only, not independently replayable** from these files.

| Requests | Disposition on this digest |
|---|---|
| R19a/a.1,b,c,d; original M1–3/P1–4 | Met: §§2,5,6 above including both central ranges and global versus conditional signs. |
| v3 M1–4/P1–4; v4 M1–4/P1–4.1/E1 | Full action, two tails, total WEC, scheme and isolated-ray qualifiers retained. Historical authentication open. |
| v5 M1–4/P1–4/E1–5; v6 M1–3/P1–3 | Scaling, end proof, coordinate map, signed changes, reconstruction and interior probes retained. |
| v6 E1–7 | Reversal versus slack, saturation, zero residual, fixed ratio and reduced versus unreduced distinguished; no general optimization certificate. |
| v7 M1–2/P1–3/E1–5 | Positive starts, clocks, powers, copies and derivative tests addressed. Decline backward sign flip, variable-load optimum, action equivalence and unrelated multiplet extensions. |
| v8 M1/M1.1/P1–2/E1–5 | Drag, both rulers, observers, moments and split preserved. Stopped solution separate. Pinned [synthesis (24)](https://github.com/benbromhead/alcubierre_metric/blob/a5dc24e933f1fd7d1f7a4741b2fef9f8d53a348a/research/papers/frw-anec-classification.md#L528-L575) `dc0da7d800c5` matches. R14/R23/R24 now use historical pins, including R24 L922 to v8 §5.4, not this edition. |
| v9 M1/P1/E1 | Met as scoped at L1046–1105. No fitted critical digits, connected-window or future-ray inference. |
| v9 M2; A08a.18b/c | One cell **per band** with stronger parameter reproduced; new M3 separate. |
| v9 P2, A13c.9 | Met conditionally L780–785. Not a multiplet theorem, global state proof or large-species validity claim. |
| R14v9M1/P2, A08a.42–h | Forced nonzero/zero and observer distinctions retained, subject to M1. Later asymptotics not imported. |
| R2–6,R9,R12a–d,R14a–c,R16b–f,S03a–e,S08a–d | In-scope checks above. S03e recipe validation only, not search provenance. No A02 extension or sharp general threshold. |
| R7,S10a–c | Supporting reduction and comparison for one broader synthesis; no pipeline or propulsion inference. |
| R10a–c/S01,R11a–b/S02,R13a–c/e/S04,R15/S05,R17–18 | Alternative covers, massive non-FRW probes, tuned open stability, stationary, jet and screen work belong to other drafts. No sibling disposition changed. |
| R19e,f; v6 M4,v7 M3,v8 M2/P3,v9 M3/P3; R1,R8,R10d,R11c,R12e,R13d,R16a,S11a–b,S12a–c | Public match, primary passages and this role's calculation only. M2 chronology qualification and M4 hold remain. |

## 8. Independent executable calculation

Save the block as `review19.js` and run `bun review19.js`. I ran these components in isolated Bun 1.5.0 eval, with no supplied code, manuscript input, network or proof checker in the calculation. Outputs below in block order. The small integer identities are exact within binary64: degrees at most $(4,2,2,1,1)$ in $(H,k/a^2,Y,\dot Y,\ddot Y)$, affine in the coefficient pair, so the grid suffices by interpolation. The flat checks use $k=0$. All coefficient and event decisions use integers; the square-root guess is corrected by exact inequalities.

For `band` input budget is in millionths, edges in units $1/300000$, exponent in hundredths. The five equally spaced evaluations recover the quartic Bernstein controls exactly: twelve times control 1 is $-13f_0+48f_1-36f_2+16f_3-3f_4$, reverse for control 3, use midpoint for 2. Output minima in millionths, controls in $10^{-10}$. For `peak` output $K$, mesh denominator, last and ceiling edges and share bounds in $10^{-5}$. For mesh denominator $m_{\rm grid}$ the scales of $S,s,W_A$ are $m_{\rm grid}^3,m_{\rm grid}^2,10^{12}$. The two integral sums omit their positive constant factors until division. See §4 for enclosure hypotheses.

For `cert` the initial controls are scaled by degree factorial: Horner generates the falling factorials in $i!/(i-j)!$ on power coefficient $j$ times $(n-j)!$. Each midpoint split clears powers of two. For III, speed in millionths and products in $10^{-8}$ give $r=10^{20}r_b/3,w=10^{20}w_b$; printed central time, limiting coupling and center second variation lower bound have denominators $10^{14},10^8,10^{20}$. For round rows the pair entries are millionths, $Q=K_q^2q^2$ in code, `X,Y,U` are hatted values times that denominator. `F` clears $10^6 Q$, `n,rho` clear $10^6Q^2$. Cancel $1-\xi$ before testing the residual sum. The derivative probes are at $.16$ and zero; coupling probe at $.27$. These are inequalities, not measured extrema or Lean.

```js
function ok(x){if(!x)throw Error('identity')}
let tests=0;
for(const e of [-1,1])for(const [a,b] of [[0,0],[1,0],[0,1]])
for(let h=-2;h<=2;h++)for(let k=-1;k<=1;k++)for(let y=-1;y<=1;y++)
for(let j=0;j<=1;j++)for(let z=0;z<=1;z++){
 const X=h*h+k,U=y+2*X,dh=y+k,du=j+4*h*y,dd=z+4*(h*j+dh*y);
 const r=-3*e*(h*h+dh),t=-e*(h*h+dh+2*X),R=r+3*t,L=r*r+3*t*t,
  m=-6*dd,n=-6*h*du,box=m+3*n;
 function six(v,w){return 6*v-3*R-e*(a*(2*w-2*box+R*R/2-2*R*v)+b*(6*v*v-4*R*v-3*L+3*R*R/2))}
 const rho=3*(X-b*X*X+a*(y*U-2*h*du)),N=-2*y*(1-2*a*U-2*b*X)+2*a*(dd-h*du);
 ok(six(r,m)===6*e*rho&&six(t,n)===6*e*(rho-N));
 ok(2*h*y*(1-2*b*X)+a*(j*U+y*du-2*dh*du-2*h*dd)+h*N===0);
 if(!k){const d=-rho/3;
  ok(6*h*(a*(j+3*h*y)-h)+4*b*h**4===3*(a*y*y+d)-3*h*h+b*h**4);
  ok(a*(z+3*y*y+3*h*j)-y+2*b*h*h*y===N/2-3*a*y*y);
  ok(N===-2*y+4*b*h*h*y+a*(12*y*y+6*h*j+2*z))}
 tests++;
}
console.log('jets',tests);

function band(M,left,right,s){
 const D=1200000n,L=1000000n,B=8n*L*D*300n*s,Q=100n*B*B;
 const floor=(a,b)=>a/b-(a%b<0n?1n:0n);
 const rows=[0n,1n,2n,3n,4n].map(i=>{
  const k=(4n-i)*left+i*right,x=k*(B/D),
   z=(M+1n)*k*2400n*s-(400n*s-10000n-s*s)*((8n*L+6n*M)*k-3n*M*D),
   c=M*x/L-z,p=s*(2n*x*B-z*(2n*x-B)),
   j=8n*p*x*(Q/B)-4n*(x*(Q/B))**2n-p*p-2400n*s*x*c*(B-x)*B;
  return [floor(L*z,B),floor(L*c,B),floor(L*(s*(2n*B-z)-536n*B/10n),100n*B),j];
 });
 const f=rows.map(r=>r[3]),b1=([u,v,w,x,y])=>-13n*u+48n*v-36n*w+16n*x-3n*y;
 const a=12n*f[0],b=b1(f),e=12n*f[4],d=b1([...f].reverse()),c=(192n*f[2]-a-4n*b-4n*d-e)/6n;
 const low=[0,1,2].map(i=>Math.min(...rows.map(r=>Number(r[i]))));
 const controls=[a,b,c,d,e].map(z=>Number(floor(10n**10n*z,48n*Q*Q)));
 console.log([...low,...controls].join(' '));
}
for(const [M,x,y] of [[2618210n,260100n,263100n],[2618290n,260700n,261735n]]){
 band(M,200000n,x,250n);band(M,x,y,231n);band(M,y,300000n,225n);
}
function peak(k,m){
 const ceil=(x,y)=>(x+y-1n)/y,root=x=>{let r=BigInt(Math.floor(Math.sqrt(Number(x))));
  while(r*r>x)r--;while((r+1n)**2n<=x)r++;return r};
 let lo=0n,hi=0n,u=10n**12n,v=u,A=0n,B=0n,C=0n,D=0n;
 for(let i=0n;i<2n*m;i++){
  const T=m*m-i*i,h=i+1n,b=z=>1n+root(h*(z+(T>0n?T:0n))),d=z=>T-2n*i-1n-ceil(6n*b(z),k),
   e=z=>z+(d(z)<0n?d(z):0n),a=z=>root(i*(e(z)>0n?e(z):0n));
  if(i&&e(lo)<=0n){
   if(T>=0n)throw Error('no tail');const j=i+ceil(hi,-T);
   B+=v*(j-i);D+=v*(j**3n-i**3n);
   console.log([k,m,i,j,200000n*C/(3n*m*m*B),ceil(200000n*D,3n*m*m*A)].join(' '));return;
  }
  u-=ceil(u*(i?h:2n),k*(i?a(lo):m));
  if(u<0n||lo>hi||u>v)throw Error('bad interval');
  A+=u;B+=v;C+=u*(h**3n-i**3n);D+=v*(h**3n-i**3n);
  v=ceil(v*k*b(hi),k*b(hi)+i);
  lo+=d(lo);hi+=T-6n*a(hi)/k;
 }
 throw Error('missed event');
}
for(const m of [12000n,48000n])for(const k of [2n,3n])peak(k,m);
const add=(...args)=>{let v=[0n];for(const x of args){const w=Array.isArray(x)?x:[x];w.forEach((c,i)=>v[i]=(v[i]||0n)+BigInt(c))}return v},
 mul=(...args)=>args.reduce((u,x)=>{let z=[],w=Array.isArray(x)?x:[x];u.forEach((c,i)=>w.forEach((b,j)=>z[i+j]=(z[i+j]||0n)+BigInt(b)*c));return z},[1n]),
 der=u=>u.slice(1).map((v,i)=>BigInt(i+1)*v),x=[0n,1n],e=[1n,-1n];
function cert(u,d,strict=true){
 while(u.length>1&&!u.at(-1))u.pop();let n=u.length-1;
 let b=u.map((v,i)=>{for(let j=1;j<=n-i;j++)v*=BigInt(j);return v});
 const a=b.map((v,i)=>{let r=v;for(let j=i-1;j>=0;j--)r=b[j]+r*BigInt(i-j);return r});
 function test(q,h){
  if(q.every(t=>strict?t>0n:t>=0n))return;
  ok(h>0);let l=[],r=[];
  for(let j=n;j>=0;j--){l.push(q[0]<<BigInt(j));r.push(q[j]<<BigInt(j));q=q.slice(1).map((v,i)=>v+q[i])}
  test(l,h-1);test(r.reverse(),h-1);
 }
 test(a,d);
}

const P=[1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102].map(BigInt),
 g=mul(e,P),L=10n**6n,T=10n**8n,a=20430778n,b=47253815n,
 r=add(mul(T*L*L,x),mul(-b*L*L,x,x),mul(a,g,add(g,mul(-6n*L,x),mul(-4,x,der(g))))),w=mul(-1,der(r));
for(const z of [add(P,-1749000),add(der(g),2321000),add(-1600000,mul(-1,der(g))),
 add(247975000n*L,mul(-6n*a,add(g,mul(2n*L,x)))),add(w,-3860000000000n),
 add(mul(2,P,w),-176n*10n**17n),add(mul(3n*L,r),mul(-1,g,w),-158n*10n**24n)])cert(z,10);
console.log('III',String(3n*b*g[0]),String(T-4n*a-2n*b),String(-2n*a*g[0]*g[1]));
const rows=[
 [680,[-820,485,-446,289,-129],26310,263100,18130,253820],
 [760,[-558,223,-195,109,-57],22290,312060,15170,303400],
 [821,[-388,101,-88,38,-24],17590,351800,12380,346640],
 [616,[-1080,868,-980,1035,-1008,669,-235],32820,229740,26090,221765],
 [615,[-1069,817,-890,898,-850,550,-194],26740,227290,22120,221200]];
const at=(p,t)=>p.reduceRight((z,u)=>z*t+u,0n);
for(const [K,coeff,...pair] of rows){
 const R=BigInt(K*K),q=[1000,...coeff].map(BigInt),h=add(q,mul(-2,e,der(q))),Q=mul(R,q,q),
  X=add(mul(R,x,h,h),mul(e,q,q,q,q)),Y=add(mul(R,e,add(mul(h,q),mul(2,x,add(mul(der(h),q),mul(-1,h,der(q)))))),mul(-1,e,q,q,q,q)),
  U=add(Y,mul(2,X)),J=p=>mul(2,e,add(mul(der(p),q),mul(-2,p,der(q)))),j=J(U),
  HJ=mul(R,x,h,j),diff=add(mul(R,e,q,j),mul(2n*R,e,x,add(mul(q,der(j)),mul(-3,j,der(q)))),mul(-1,HJ)),
  [low,high,cost,dc,dd]=K>620?[6500,40000,2100000,24,15]:[10000,90000,2300000,30,37];
 cert(add(q,-100),3);ok(Y[0]>0n);
 for(const sign of [-1,1])cert(add(mul(Y[0],Q),mul(BigInt(sign)*Q[0],Y)),3,false);
 for(let i=0;i<4;i+=2){
  const u=BigInt(pair[i]),b=BigInt(pair[i+1]),F=add(mul(L,Q),mul(2n*u,U),mul(-2n*b,X)),
   n=add(mul(-2,Y,F),mul(-2n*u,diff)),rho=mul(3,add(mul(L,X,Q),mul(-b,X,X),mul(-u,Y,U),mul(2n*u,HJ)));
  ok(at(n,1n)===0n);const ne=n.slice(0,-1).map((_,i)=>at(n.slice(0,i+1),1n));
  for(const t of [add(F,mul(-low,Q)),add(ne,mul(-1,Q,Q)),add(rho,mul(-1900000,Q,Q)),
    add(mul(2,rho),mul(-1,n),mul(-3000000,Q,Q)),add(rho,mul(-1,n)),add(mul(cost,Q),mul(-6n*u,U)),U,
    ...[add(mul(3,X),Y),mul(3,add(X,Y))].flatMap(p=>[p,add(mul(cost,Q),mul(-b,p))])])cert(t,3,false);
  const positive=(p,t)=>{let s=0n;for(let a=0;a<p.length;a++)s+=p[a]*BigInt(t)**BigInt(a)*100n**BigInt(p.length-1-a);ok(s>0n)};
  positive(add(mul(high,Q),mul(-1,F)),27);
  positive(add(mul(10000n*u*Q[0]**2n,x,J(Y),J(Y)),mul(-L*(BigInt(dc)*Y[0])**2n,Q,Q,q,q)),16);
  ok(100n*u*(-J(Y)[0])>L*BigInt(dd)*Y[0]*q[0]&&3n*b*(X[0]+Y[0])>BigInt(cost-300000)*Q[0]);
 }
 console.log('paired',K);
}
```

Observed stdout:

```text
jets 1080
1381028 364445 244384 599063929 830145185 1004568101 897282682 47110852
1604705 665282 345336 1030747 1565499 1614570 1148443 136589
1592346 703823 13565 22407599 162689899 277186156 322869023 236261321
1381077 364448 236573 598841502 832090397 1007466995 893075265 11300934
1607518 667775 359662 64116 139737 156101 111988 6164
1586362 697965 13415 182428 148187994 271809454 323899893 233662656
2 12000 12471 12476 53309 53490
3 12000 13880 13884 73988 74161
2 48000 49891 49896 53375 53424
3 48000 55526 55530 74051 74098
III 247974931813245 -76230742 114429136389127987284
paired 680
paired 760
paired 821
paired 616
paired 615
```

**Disposition:** retain the scoped results. Keep the release hold in R19v10M4.
