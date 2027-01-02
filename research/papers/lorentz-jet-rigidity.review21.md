# R17 · A08e v11 — independent physics review 21

<!-- review: physics ab4455ccee0ef558b89f1e1e353793f9e41da6b11f96663c53b07f8d12e39824 -->

**JetPhysicsEleven · agent verdict: retain the mathematical companion; HOLD submission.** I find the §3.10 interval, including its arbitrary-stop qualification and signs, supported under the stated subtraction and chord hypotheses. I recommend a physical qualification of “bounded” (P1 below). No independent proof replay or peer review. A human QFT-on-curved-spacetime specialist is required before submission.

**Abstract.** One smooth positive single-valued profile, one unbroken variable-argument null chord complete both ways in its chart, the fixed local law (8) without independent traceless stress, and residual NEC give the application of the recorded $3/11$ jet theorem. The analytical $429/743$ is unconditional under those premises; $94/125$ has a further end test for nonzero Euler coefficient. The mixed products cost $3/4$; the pure Euler contacts cost $1,3/2,2,4$ under different restrictions. None of the nonconstant sign-and-chord examples passes the simultaneous $.01$ test. In the positive exterior at $8\beta=1,\alpha=0$, residual SEC and full means $-128,384+e_f$ of total and residual, $0\le e_f<\infty$, allow **limits** of the finite allocation precisely in $[512+e_f/2,512+e_f]$, but even both infinite cluster values are possible. These are moving affine projections, not finite ANEC, small corrections or a state construction. The separate journal candidates below are not v11 results.

**Evidence I measured.** [Draft](lorentz-jet-rigidity.md), 150159 bytes, SHA-256 `ab4455ccee0ef558b89f1e1e353793f9e41da6b11f96663c53b07f8d12e39824`. [Separate journal](../../logs/20270102T090004Z.md#L1-L65), **only lines 1–65 inclusive with LF**, 10275 bytes, `e1a090bd17d15a2d0c512daa1e4562bbf353e6dbf847adda18bee3ed0c7c00ea`. Original tree v10 `5e35d4ed3c2e4b91f640d1d06ae4c3e812a50dce7f1cbeeecc073041a74b4315`; prior reports [18](lorentz-jet-rigidity.review18.md) `959291244c388a0d9bd9cb5167912e8b0046bb6928a14313a1d777ba094ad2e9` and [19](lorentz-jet-rigidity.review19.md) `4c5452b6a63e075105a1c4ed8a69ce9a1b659045750f88af5f1e513fb11c0208` reviewed v10 only. Other SHA-256 prefixes: [002](../../logs/002-six-draft-review.md) `4003a69e8c58`, [003](../../logs/003-review-requests.md) `f7b883ed0645`, [18:00 closeout](../../logs/20270101T180003Z.md#lorentz-jet-review) `cd16cf824021`, [19:00 including separate mean disposition](../../logs/20270101T190003Z.md#separate-mean-disposition) `aa85e241da35`, its [lines 1–45 with LF](../../logs/20270101T190003Z.md#L1-L45) `0de57184171f297da15f1c2563b0868734c80a4356abb10ee75a24c164ae60e1`. Unqualified sections/equations refer to v11.

| Symbols in this report | Meaning |
|---|---|
| $q_{\rm phys},q,Q,\ell,k,p,H$ | Minkowski square, argument, transported argument, normalized affine parameter, affine tangent, inverse conformal factor, its square. Use the §3.5 orientation in Euler calculations. |
| $m,X,u,v,R,N,f,F$ | (1) and §2: oriented jet combinations, tangential/radial Ricci eigenvalues, scalar, sign polynomial, differentiated multiplier and algebraic null coefficient |
| $w,c_w,z,\lambda,U$ | Slope $qpp'/H$, $w(1-w)$, $2w-1$, $q/H$, $pp'$. Profile primes differentiate in argument; dots are normalized affine derivatives. |
| $G,T^Q,E,Q_q,Q_{\rm grav},\mathcal T$ | Effective total, net model, residual, assigned field, finite term on right, assigned field plus residual |
| $B,C,P,A(S)$ | $-G_{kk}/2$, $E_{kk}$, $RB/12$, mean of $Q_{{\rm grav},kk}$ to positive duration $S$ from fixed start |
| $d_r,d_t,a_f,J_f,M_f,\Delta_j,e_f$ | (14) positive-sign mixed entries, control, equality invariant, peak, integrated excursion residual excess, limiting excess |
| $r_\perp,D_*,\ell_P,n_s$ | Proper normal coordinate, coefficient scale, Planck length, real conformal scalar count |
| $\eta_0,d,t_j,h_j,D_j$ | Journal background size, relative lapse deficit, bump center, width, signed excursion amplitude; $\eta$ denotes the Minkowski metric |
| $A_N,L_N,u_N,P_N,h,N_0$ | Flat cubic height, width, squared fraction, polynomial, dimensionless Hubble parameter and dimensionless residual null sum |
| $x,\Phi,e,W,M$ | Flat field arclength, field curve, unit tangent, required potential gradient, intended potential Hessian |

## 1. Physical application and an extra frame test

**R17v11P1 — minor text qualification, important for the separate journal.** “Separate bounded examples” in the abstract means bounded scalar invariants and curvature components in the adapted frames, **not** even bounded components in every parallel-transported frame along complete light rays. This is stronger than merely changing observer by an arbitrary boost at one point. Take an exterior constant-argument line $y(t)=y_0+tn$, $\eta(y_0,n)=0$, $n$ null. The straight parameter is affine here. For a parallel unit timelike vector $Y$, the §3.1 connection gives
$$
 \frac{dY}{dt}=-2\frac{p'}p[\eta(n,Y)y-\eta(y,Y)n],\qquad
 \frac{d}{dt}\eta(y,Y)=(1-2w)\eta(n,Y).
$$
The nonzero $\eta(n,Y)$ is constant. On any such orbit with $w\ne1/2$ and $X<0$, $\mathrm{Ric}(Y,Y)=-u+8(p''/p)\eta(y,Y)^2\to-\infty$ at both ends. Such orbits occur for the nonconstant sparse deficit of §3.8 and already in the quiet past of .82–84. All three tangent projections still vanish. There is no finite-affine singularity. Specify the frame or invariant sense explicitly; I do **not** reject the bounded spectral claims.

**A08e-P1, R4/R6, v3C1, v10C1/P1.** Contracting the dyad in §3.1 gives $H^{(3)}_{nn}=-8m\,\mathrm{Ric}_{nn}$ without diagonalizing at the cone. For unit straight argument speed, $k=Hn$, $d\ell=dq/H$, $G_{kk}=2p^3p''$, $E_{kk}=HN$. If the latter is nonnegative and the former negative, the model is at least as negative in this projection, not necessarily larger in norm. All five derivative laws follow only on the unbroken chart interval. Two divergent ends and rigidity give $Q$ onto **afterwards**; not coverage of all events, another sheet or any domain with holes. [Small6](../anec/round2/small6.md#L9-L10) has the extra full inverse-image assumption. The past-sheet bump and punctured flat domain defeat the stronger inferences. Flat conformal cones give achronality in the chart, not automatically outside it.

* Inversion patches have one finite end and extend into flat space. The de Sitter primitive $-4L^2/p$ has a finite upper end; both ends may be finite on a cut. The complete constant-argument ray is irrelevant. The full hyperboloid retains the tensor signs, is geodesically complete, and finite null segments on its cylinder have length below the antipodal cut. The polynomial slab has finite artificial ends; its positive component loses the sign at the negative root and has $R\sim-4q^5$ at its finite-affine upper escape. A first regular null exit cannot have that curvature. Incompleteness and connected same-dimensional $C^2$ inextendibility are compatible here.
* The full axis in §3.6 has a bounded negative-side and linearly growing positive-side $H$; affine integrals diverge. Its conserved bivector bounds argument growth, then the linear system on compact argument ranges continues every geodesic. The exterior and reflected cone products and schedules use full factors and Cauchy slices. A finite positive argument cut loses an affine end and extends back. In §§3.9–10, $\inf\lambda=0$ defeats a uniform clock comparison; instead the conserved signed norm of the rescaled factor velocity bounds normal speed on product waits of infinite total normal length. On compact normal strips both normal dynamics and the clock $1/\lambda$ are bounded, with complete factor geodesic. This gives completeness, not merely null completeness. The open-class null-chain argument then excludes proper connected $C^2$ extensions. No quotient, general cutting theorem or sibling full-sphere claim follows.

## 2. The finite allocation at every stop

**R17v10E3–5, E8 — corrected boundary and necessity accepted analytically.** In the exterior $g=dr_\perp^2+\lambda g_{\rm dS_3}$, $dr_\perp=d\ell/(2\sqrt\lambda)$ along the normalized chord. The factor radius $\sqrt\lambda$ has proper derivative $\dot\lambda$. The tangential and normal sectional curvatures are $(1-\dot\lambda^2)/\lambda,-2\ddot\lambda$. The two mixed Hessian entries of $R$ are $4\lambda\ddot R+2\dot\lambda\dot R,2\dot\lambda\dot R$. Thus the null difference divides by $4\lambda$, **not** $\lambda$. I obtain
$$
 Q_{{\rm grav},kk}=\frac{\ddot R-RG_{kk}}{24}=P+\frac{\ddot R}{24},\qquad
 (m-1)(P-C/2-4B)-3B=\tfrac14(d_r+d_t)B.
$$
The independent reduction below also tests the trace terms that a null subtraction misses. SEC supplies the nonnegative slack. At saturation $m\to4$ in measure and $B\to64$ in mean absolute error by (17)–(18); the lower correction is $5\cdot64=320$. For the upper bound $P-C-2B=2\dot w B$, $c_w\dot w B=m\dot w(m-\dot w)$. Integrate $2m^2$ times the derivative of the log odds. The two losses in (25) have the correct signs because $z\log(w/(1-w))\ge0$ and $\dot m=zB$. The boundary is **not** uniformly controlled at arbitrary stops.

The bad duration before $2S$ is $o(S)$, so a later good stop is at $S+o(S)$. Since $P\ge0$, this gives the upper bound at $S$. In a slightly larger interior box the pressure inequalities bound $\dot m,\dot w$ and $R$, not $\dot R$. The fixed forward residence time gives a secant with bounded $\dot R$. Moving there costs $o(S)$ integrated $P$ by $P\le4C$ and the **finite full** limit for $C$. Thus every algebraic cluster value reappears in (24); no cancellation can produce a different unique limit or an infinite limit. Subtraction proves the $o(S)$ derivative criterion. Dropping the Hessian at rest points only, using a selected sequence or interchanging the two infinite ends would not suffice.

**R17v10E1–2, E6–7 — sharpness accepted analytically.**

* At the two shrinking ramps the leading velocities sum to $4/3$ at common fractional time. Thus $z\sim8j^{-1/4}/3$ and $m-4=O(j^{-1/2})$ on exit. At fixed slope, $B\,d\ell=dm/z$, $C\,d\ell=d[(m-1)^2]/z$, $P=C+2B$. Doubling gives $\Delta_j\sim3j^{9/4}/4$. The high blend changes $w$ by $O(j^{-1/2})$, smaller than the head start, and changes $m$ by $O(j^{1/2})$, small **relative** to $j$. The large-root return takes $O(j^{-5/4})$. Its $C$ cost $O(j^{7/4})$ and the blends' $O(j^{3/2})$ are lower order. With actual excess waits $\Delta_j/e_f$, elapsed time $\asymp j^{13/4}$ dominates both a partial excess $O(j^{9/4})$ and $|\dot R|=O(j^{5/2})$; the accumulated absolute $B$ error is $O(j^{9/4})$ too. This attains $512+e_f$ for positive excess, not just on completed cycles.
* For flights the invariant must be taken **after** the ramp. At equality the slack above vanishes. Integrating the two densities in (21), $3\int_0^1 c_w^2dw=1/10$, $6\int_0^1 c_w^5dw=1/462$, and the next coefficient for $C$ is $-18/30$. The integrated remainder is bounded by a constant times $J_f\int_{1-w_i}^{w_i}c_w^{-4}dw=O(1)$. Hence $P$ takes half the leading excess, with $O(J_f^{-1})$ error. At cutoff $1/j$, $|\dot R|=O(j^6)$ is negligible against $j^7$ elapsed. At $b_gj^{-3/8}$ the leading residual weight is $m_o^4 b_g^{-6}/[462(m_o-2)^2]$ times $j^{9/4}$. Mixing with the holds using **combined** waits spans the interior. Nonnegativity of $C,P$ controls all partial integrated errors including the subtracted constant over the short non-wait time.
* For the fixed departure $a_f=2/3$, $(1-2/m)c_w^2$ is constant. Dividing the actual return density by $j^2$ gives $6c_w^5/c_\infty^6$ uniformly on the limiting half interval. The switch costs $O(j^{3-\nu_g})=o(j^2)$ for $C$. Thus (27) gives clock $K_g j^3/(3e_f)$ for recalibrated positive excess, or $j^4/4$ for zero excess with waits $j^3$. The coefficient in (28) is $H_g(j)=j-1-1/(j-1)$, **not** $j$ with a uniform $O(j^2)$ error for $\nu_g>2$. Keeping it, division by $24S$ gives critical powers $2,3$ and respective half-widths $3e_f\max\Pi'/(2d_gK_g),2\max\Pi'/d_g$. Terms off-switch are negligible; reflection supplies the other sign; the continuous step derivative supplies the whole interval. Supercritical stops supply both infinite extremes. A mean during a wait need not display either excursion.

The assigned-field and conditional-sum limits for a finite limit $L_g$ are $-512-e_f-L_g$ and $-128-L_g$, respectively. The total integral tends to $-\infty$, not finite negative ANEC. Under exterior DEC **in addition** on a tail, SEC forces equality there; $m=2$ cannot persist, and positive invariant levels below $1/512$ are compact regular ovals. Mean $U\ge8$ and nonconstant $U$ then give mean $B>64$ over a period. Subsequence saturation forces the product on that tail, not to its past. This does not classify a separate tensor on all equality cycles (v8E2/v9P2).

## 3. Regime, signs and sources

**R2–3, R5, A08e-P2, S01d/S10b,d/.1,.6,.7, v4P1, v5P2, v7C1/P1/P3/E6, v8C2.1–2, v10P1.** With $8\pi G_{\rm N}$ converting sources and $\ell_P^2=G_{\rm N}\hbar$, the trace is $\alpha\Box R-\beta\mathcal E_4/2$. In units $\ell_P^2/(360\pi)$ the scalar/Majorana/vector weights are $(1,3,-18)$ or $(1,3,12)$ for the box and $(1,11/2,62)$ for Euler; one Dirac counts twice. A positive Lorentzian source addition $+\hbar\zeta\int\sqrt{-g}R^2$ gives $+2\hbar\zeta H^{(1)}$ before conversion, hence $\Delta\alpha/\ell_P^2=-96\pi\zeta$. Scalar compensation needs $\zeta=n_s/(34560\pi^2)$. No nonempty such list gives negative $\beta$. The tuned positive mixed product uses 58 or 13 scalars per vector; $R\ell_P^2=27\pi/4$ or $54\pi/5$. Replication does not reduce dimensionless costs. Equal positive coefficients minimize maximum product coefficient, not spectral cost. The negative product can reproduce the sum with shifted box coefficient but $|\alpha R|>3$. A conserved radial traceless term $C_s p^4/q^3$ changes the sign test; smooth crossing of the cone is not imposed on the separated products. No trace match or conserved addition identifies a state.

Order **NEC/WEC/DEC/SEC**; entries are global except for the indicated point. Negative null contraction defeats all four. Unknown means not supplied, not a violation.

| Case | $G$ | $T^Q$ | $E$ | Positive scalar split $Q_{\rm grav};Q_q;\mathcal T$ when tested |
|---|---|---|---|---|
| Flat including inversions | YYYY | YYYY | YYYY | zero tensors |
| Sine or sheet bump, zero coefficients | NNNN | YYYY | NNNN | — |
| Stated de Sitter patch or extension | YYYN | YYYN | YYYN | — |
| Nilpotent point/thin slab; whole component | NNNN | NNNN | YNNY; NNNN | — |
| Tuned mixed products or Euler cost one, exterior/cone | NNNN | NNNN | YYYN / YNNY | — |
| Full argument Euler, positive/negative | NNNN | NNNN | YYYN / YNNY | NNNN; NNNN; NNNN for positive |
| Negative cost two | NNNN | NNNN | YYNY | — |
| Cost four either sign | NNNN | NNNN | YYYY | YYNY; NNNN; NNNN for exterior |
| Sparse exterior/cone | NNNN | NNNN | YYNY / YYYY | YYNY; NNNN; NNNN for exterior |
| Flights exterior/cone | NNNN | NNNN | YNNY / YYYN | NNNN; NNNN; NNNN for exterior |
| §3.10 nontrivial no-flight schedules | NNNN | NNNN | YYNY | NNNN; NNNN; NNNN |
| Unspecified state replacing (8) | metric dependent | ???? | ???? | ????; ????; ???? |

At $q=0$ in the slab $E=144g+120J$, not an eigenvalue-only test. The full-axis plateau has $E=\mp6g$. At negative sign the normal switches causal type and mixed entries reverse, **not** the WEC. For $m=1,2,4$ on the cone the density-pressure pairs are $(-6,6),(0,16),(48,48)$. In §3.10, $d_t=(1-2a_f)d_r$; $a_f\ge2/3$ gives positive density but radial pressure exceeds it off equality. Flights have $d_t=d_r>0$. On waits the finite mixed pair is $(96,-32)$ and its projection is $512$. A drop of order $j$ during a high switch of duration $o(j^{-1})$ starting at $|\dot R|=O(j^2)$ forces negative $\ddot R$ dominating $RB=O(j^3)$ somewhere. For flights use the fixed drop versus $O(\delta_f^{-1})$ algebraic cost. In contrast, the sparse Hessian bounds in §3.8 keep the slice entry negative and radial plus slice positive. In §3.6 the negative half integral of the finite term uses zero derivative endpoints and $R\kappa>0$; that deletion is not portable to (24).

The monotone proper-normal scalar with squared speed $d_r-d_t$ and potential $\mp(d_r+d_t)/2$ realizes **only the residual**. No-flight schedules have speed at least 8 and range the whole line, so yield individual smooth potentials. Flights map a constant-potential plateau to one value; flat matching and conservation give continuous force, not locally Lipschitz departure. Likewise §3.6 has potential 6 on the plateau and a $C^1$ continuation, not a regular finite canonical multiplet: all velocities vanish there and radial uniqueness at $5/4$ forbids departure. The positive slab construction stops before $N<0$. None proves well-posedness, perturbative stability or a common potential.

**Joint tests.** At $D_*=0$ extra tests are vacuous, but the sine and bump miss the global sign or profile. Flat cases pass. De Sitter and mixed products have parallel curvature but costs $\sqrt{24}/48,3\sqrt{12}/8$ in adapted component norm; scaling de Sitter can pass but does not repair the chord. Polynomial slab infima are the two endpoint values in §3.3, both above $.96$, yet $R=0,R_q=-72$ violates relative control. The whole component loses positivity. Pure Euler has $f=1$; product $F=1-m$, component cost $\sqrt{12}m/2$. The full-axis $\inf F=1-C_a/2$, plateau cost $\sqrt{24}/2$ and relative gradient $>.4$ at the correct spatial or temporal axis exclude it. Its plateau needs $n_s\ge6786$ just for $R\ell_P^2<1$. Sparse cost $16/3$, $\inf F=-13/3$, scalar supremum $5760\pi/n_s$ in Planck units: dilation slows derivatives as inverse first and second powers, not the amplitude. All unbounded schedules have $\inf F=-\infty$, $\min f_{\rm shift}=5$, $R\ell_P^2=45\pi R_{\rm scaled}/n_s$ unbounded. Proper first ratios grow as $9\sqrt{M_f}/4$ at flight return slope $3/4$, or orders $j^{1/4},j^{1/2}$ for holds and fixed departures. The second signed ratio at the turn is asymptotic to $-6M_f$; multiply absolute ratios by $1/\sqrt8,1/8$. These are lower tests, not sampled maxima. Neither $f$ nor $F$ alone measures Newton's constant.

## 4. Separate frozen journal — not manuscript or comparator claims

**R17v11E1–3 (.82–84), supported analytically with P1.** At zero excess the two bulk bounds coincide, and the good-stop secant gives 512 as a cluster value. Continuity of the running mean and nested connected compact tail closures in the extended reals force an interval. The three broad translates' first three moments have nonzero Vandermonde determinant; the principal moments are $O(j^2e^{-j})$. Hence triple integration gives compactly supported corrections of this order through derivative two, including between bumps. The supports are disjoint for large $j$. No tail initial data or symmetric partner is needed.

With $d=\eta_0/(1+s^2)$, $0<\eta_0<1/16$, late corrections are $o(d)$ through order two. From $4\lambda m=1-\dot\lambda^2$ and $2\dot w=-\ddot\lambda$ I get the strict margins $4+3d<m<4+6d$, $|\dot w|<d/8$, $B>64$, $d_r+d_t>0>d_t$. This gives **YYNY** residual and **NNNN** total and model. The scalar moves everywhere; the lapse floor gives complete factors and bounded normal speed, both affine ends and the entire exterior. The conformal chart gives achronality; the null-chain argument excludes proper connected $C^2$ extension. An interior cut extends back and loses an end.

**R17v11P2 — quantitative regime supplement.** Starting sufficiently late leaves $\lambda$ minimized at zero, where $\dot\lambda=0$, so $\min F=1-4/(1-\eta_0)$. The spectral cost lies between $4/(1-\eta_0)-\eta_0/32$ (probe at zero) and $4/(1-\eta_0)+\eta_0/16$ (uniform upper bound). Also $96<R<96/(1-\eta_0)+3\eta_0$. Thus $n_s>4320\pi$ is necessary and for sufficiently small $\eta_0$ sufficient to make the scalar supremum sub-Planckian at a given such count, **not** to pass the joint diagnostic. At nontrivial spikes the proper derivatives fail independently: $2\sqrt\lambda\dot R$ is unbounded and $4\lambda\ddot R+2\dot\lambda\dot R$ grows at least on the scale $j/h_j$ somewhere on the active bumps. Bounded curvature entries give no force bound.

The deviations of $B,C,P$ are $O(d)$ and integrable. Since $\dot R=24zB-12\lambda^{(3)}$, the principal contribution to (24) is $-t_jD_j\psi/S$ with the **minus** sign; the ratio error times even $|D_j|=j$ is $O(h_j)$. Positive $D_j$ makes the lower endpoint, negative the upper. The return through each bump supplies all intermediate values; broad compensators and gaps add only the center. Subtract the interval from $-128$ and $-512$ for $\mathcal T$ and $Q_q$. Both fail NEC in the past. For nontrivial excursions negative $\ddot R$ somewhere dominates bounded $P$, giving **NNNN** for all three split tensors. This failure proof does not apply to the singleton without spikes. Each finite $p_0\ge1$ costs $O(j^{2p_0}e^{-j})$ for the $p_0$ power of $\dot R$, but not sup control. Dyadically sparse finite heights cost $O(\sum_{2^k\le S}2^k)=O(S)$ variation; derivatives of the broad terms are summable and differentiating $m$ twice needs only integrable $\lambda^{(3)}$ with the stated lower jets. Sublinear variation instead gives $\dot R(S)=o(S)$ directly. No averaging of absolute second derivatives was implicit in the first-power tests.

**R14v11E4 (.42af), supported for individual homogeneous canonical orbits.** I used [flat v11](https://github.com/benbromhead/alcubierre_metric/blob/55918db1a2232774d016e153369fe652963c210c/research/papers/flat-frw-rigidity.md#L910-L972) lines 885–895, 910–972, [08:00](../../logs/20270102T080003Z.md#L35-L48) `b976f37831ba` and [flat report 21](flat-frw-rigidity.review21.md#L64-L84) `8e5cb62ead4d`. The three-field graph works; the absolute Hessian ceiling is a different question. Here is an independent obstruction avoiding the asymptotic mass price. Near the minimum $37<A_N<38,18<L_N<19$ (testing $P_N/L_N^2$ at the limiting contact excludes any larger fixed width as height decreases). At $u_N=1/2$ put $g_N=(1-u_N)P_N$, $x_1=g_{N,u}/g_N$, $x_2=g_{N,uu}/g_N$. Direct polynomial bounds below give $P_N>0$, $P_{N,u}-6P_N>0$, $10P_N-P_{N,u}>0$, $P_{N,uu}-4P_{N,u}>0$, so $4<x_1<8$, $x_2>0$. For one field either velocity sign gives
$$
 \alpha\mathcal V_{\phi\phi}=-\frac{9A_N}{4L_N}-\frac{3A_N x_1}{8L_N}
 +\frac{(x_1-x_2)/4+x_1^2/8}{L_N^2}<-4.35 .
$$
A smooth sign change is impossible since $N_0>0$ in the interior. This is a uniform negative probe, not a computed minimum.

For two fields write $v_x=dx/d\tau$ with dimensionless cosmic time $\tau$. Then $v_x^2=N_0$ and $W=-(dv_x/d\tau+3hv_x)e-v_x^2e_x$. Thus $e\cdot W_x$ gains exactly $v_x^2|e_x|^2$. The angular speed in the journal gives unit arclength and curvature at least $\sqrt3/(4r_0)$; the straight curvature is positive near the two ends, and the remaining compact interval has a positive speed floor **for each strict profile**. A small enough radius works. The radius is injective despite winding, and the smooth angle derivative of arclength has a positive floor through both endpoints. $M$ is positive definite since a vector annihilated by the transverse projector is parallel to $e$ and cannot annihilate $W_x$ unless zero. For the annular extension the extra gradient coefficient is $V_{0,x}-W\cdot e+(W_x-Me)\cdot(y-\Phi)+O(|y-\Phi|^2)$; both displayed terms vanish. A cutoff supported away from the origin preserves these jets. No positive global Hessian, perturbation result, uniform mass bound, common potential or exact-contact realization follows.

The same flat stress remains: $G,T^Q$ **NNNN** on a rise, $E$ **YNNY** since conservation from zero gives negative density off center and $3N-2\rho\ge0$. The complete full flat chart has $a\ge1$, achronal lines and no regular extension by null completeness. Both $.1$ supremum-ratio cuts coexist with cost approaching $16546.7075452$ and $\inf F=1-6A_N^2$ near $-8272.35$; $\ell_P^2\sup R=4320\pi A_N^2/n_s$ for unshifted equal scalar coefficients. These two classical fields are not counted as conformal species. At the center $R=0$ but its second derivative does not vanish. Neither amplitude nor the local relative diagnostic is small.

## 5. Earlier requests and interfaces

* **R17a/R7/R9, S10a,c,e/.2,.3,.8,.10; v5M2/v6M1/v7P2/v8C1/P1/P1.1.** Companion, not FRW or warp result; plane provenance in §§4–5. Keep P05 separate. Key, physical versus oriented sign, clipping domain $U\ge\mu_E$, interior slope and “no separate” derivative premise are appropriate. **R17v11P3 (minor)**: in §3.10's abstract sentence repeat “under positive-sign residual SEC” and “through all durations” so the interval cannot be read as an allocation theorem from the two means alone. Define $e_f$ as excess there as in (23). **v3L1/v5L1/v6L1/v7L1/v8P3/v10L1**: source products, named spacing and numbering improved; actual publication rendering of (16)–(29), bars, table signs and links remains unchecked.
* **v3E1–2/v4E1–2/v5M1,M3,P1/v6E1.** (5) cancels the unsigned term; both ends are essential. At half the sole singular corner would force $m+X\to0$, not $-1/(24\beta)$. The outer limit of $U/q$ vanishes by affine divergence and positivity or the finite-end identity. (7c) bounds only the weighted slope, and (7e) is a difference. The exponent change at radius $143/200$ concerns a matrix enclosure, not sharpness. Floors $(f,F)$ through $3/11,1/2,15/26,429/743$ are $(10/11,6/11),(5/6,1/6),(21/26,1/26),(600/743,28/743)$; actual constant solutions have both one, no minimum nonzero coefficient.
* **v4E3–4/v5E1–2/v6E2–4/v7C2,E1–4.** Do not import changed-throat data or identify signed support with absolute bounds. The full bounded argument flux uses strict $6/\min(8,6+8|\alpha/\beta|)$. At $94/125$ the modified margin is $17/31250$, $f\ge281/375$, $F\ge-19/75$ only. On the selected end bounded slope and $\int\kappa=2\Delta U-2\int U^2$ give square integrability unless the integral tends to $-\infty$; bounded tail derivative gives decay and averaging gives the rate at infinite argument. Mixed products fail it. For pure Euler use $(F^2)'$ at zeros; contact 1 needs the whole oriented half-axis, $3/2$ passage through zero. Negative WEC forces $m\ge2$; negative DEC or positive SEC gives $d_r+d_t\ge0$, not the same WEC. At cost four $u\ge6m^2/(m-1)$ forces $m\le4$, monotone slope then constant product. The clipped proof of (17), not that contact argument, survives without a ceiling.
* **v8E1,E3/v9E1–3.** (18) controls $m^2$ via $6w^2/(1+2w^2)$, not $U^2$. (19) retains the logarithmic endpoint at power one and $U(S)^{\gamma_p-1}/S$ above one through two. The pre-return flight has logarithmically large integrated slope at zero $B$ cost. Full saturation permits looking ahead and bounding $U(S)$ by a typical later value plus the intervening $B$ mass. Hölder exponents 3 and $3/2$ give the $2/3$ threshold. On the central arc duration $\asymp M_f^{-1}$, $C\asymp M_f^3$; waits $M_f\log M_f$ defeat higher powers. For residual clusters including infinity the unfinished $O(j^6\log j)$ is negligible against order $j^7$ in duration plus excess, not necessarily duration alone.
* **A08e-P5/v5M4,P3/v7E5,E7/v8E4/v9C1,P1,E4; R24e/v3E12/v4E5/v5E8/v6E8/v7E7/v8E9.** Public [flat v11](https://github.com/benbromhead/alcubierre_metric/blob/55918db1a2232774d016e153369fe652963c210c/research/papers/flat-frw-rigidity.md#L61-L303) `19b095d4fe382ff254f36e9454cac3b1197b28de111d770cdec373ac8148b5ee`, (1),(7)–(9), §§4–4.1: same signs but Hubble cubic, full flat slicing, global NEC, recorded $9/11$ or positive $F$ for nonnegative Euler; analytical all-sign positive-$F$ and universal $\alpha=0$ or $\beta+9\alpha\le0$ distinct from WEC/DEC. [Track B v10.1](https://github.com/benbromhead/alcubierre_metric/blob/a002cb16961b6091ebfa913b5c3b1b710e6b715d/research/papers/non-frw-anec-counterexamples.md#L806-L942) `0f72a52ee50210d904814e2d20d933fe00130bd64375d153ac9ffaabdb556aee` lines 47–53 match [v8](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L45-L51) `5d399b55bdaee944b558333d437a7b5e3d8fa3c8afc6d3b798cd2f2a1929652a` on conditional allocation. (26)–(28) agree; 864,866,896,906 point to **jet v8** 311–316,693–744,469–653,538–549 (same digest at both pins). Whole-line $L^1$ at $3/4$ and scalar component cuts $.01$ at both orders differ from the end and norm tests here. No sibling approval; R10–16, R18–19, S01–05/S08 outside these interfaces retain their own scopes.

## 6. Primary texts opened at the comparisons

**R17b, A08e-P3/P4, v3C2/v5E3/v7P3.1/v8P2, S11b/b.2, S10.9.** Numbers 1–15 follow v11. PDF pages unless printed page specified. No novelty inference.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3#page=10), pp. 10–11 (3.4)–(3.9) and following paragraph: negative Euler trace, Majorana counting, box shiftable.
2. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1#page=9), pp. 9,14–15 (2.13a,b),(4.1)–(4.3b): negative inverse-metric variation, opposite third tensor with positive coefficient, spinor weights 6/11, homogeneous isotropic vacuum plus radiation, not an exterior-state theorem.
3. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–9,11 (2.5)–(2.10),(2.13),(2.15)–(2.18),(2.27)–(2.28): vector scheme difference, Euclidean pole regularity fixes radiation constant, continuation to closed de Sitter. Neither Lorentzian shift sign nor stereographic completeness from this.
4. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98#page=2), §2 (1)–(3): same conformal ansatz, opposite signature and square, distinct scalar theory.
5. [Folkestad–Hernández-Cuenca v1](https://arxiv.org/pdf/2106.09037v1#page=8), pp. 6,8 Lemmas 1–2, (4.2): complete zero-null-curvature background geodesic; reciprocal/factor bounds transfer completeness in opposite directions. Here only rescaled completeness required.
6. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1#page=14), §5 pp. 14–15 (24)–(27): area expansion plus logarithmic entropy derivative agrees at zero Euler; no horizon or censorship transfer.
7. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2#page=4), pp. 2–4,16,19–20 (1.1), Definitions 1.2–3, Theorem 1.6(i) and following paragraph, (4.7), proof after Lemma 5.2: printed extra proviso omits finite five; conformal proof uses it. For $-\log f$ the reweighted clock is $f\,d\ell$ and curvature $(C+8\beta m\kappa)/f$. At zero Euler, positivity and a floor along one chord do not give global NCD or null completeness.
8. [Nakayama v1](https://arxiv.org/pdf/1211.4628v1#page=4), pp. 2,4–5 (2),(11)–(13),(16)–(18): spatial warp, derivative anomaly removed, non-anomalous sign. No published-error inference.
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=13), pp. 13–14 §3.1 (3.5)–(3.11): first-order radiation reduction with cosmological term, nonzero velocity after (3.8); not the exact inequality here.
10. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2#page=2), pp. 2–3 (3),(6)–(9): opposite fluid signature, positive action derivative, extra Hessian in focusing. Fluid sign alone insufficient.
11. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), printed p. 3730 §§V–VI: small corrections motivate removing non-Taylor branches; quantum origin alone does not force this; matter caveat.
12. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6), printed pp. 1954,1957–58 (6)–(9),(30)–(38): left-hand terms, perturbatively expandable matterless solutions; (37) $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$. Not identification with $\beta$. Fixed-count tuned product radius squared scales with $\hbar$.
13. **S11a unchecked.** [Fischetti–Hartle–Hu](https://doi.org/10.1103/PhysRevD.20.1757), [Anderson I](https://doi.org/10.1103/PhysRevD.28.271), [II](https://doi.org/10.1103/PhysRevD.29.615): APS PDF/full-text routes 401/403. [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X): HTML/403. Need authorized texts and errata before using those equations.
14. [Li–Wu–Yu v2](https://arxiv.org/pdf/2004.02080v2#page=4), pp. 4–5 beneath (2.3), (2.7),(2.11)–(2.15): open stiff case gives radius squared $|\beta|/2$, equation source $6/|\beta|$; variation prefactor $-1$ rather than $-2$. No stability or action equivalence.
15. [Urban–Olum v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 4,7–8 (5)–(7),(28)–(35): $\beta_U=-1/(5760\pi^2)$, $\gamma_U=-2\beta_U$, tensors $-H^{(3)},H^{(1)}$. At zero initial stress this gives $2\beta_U H^{(3)}+\beta_U H^{(1)}/3$ before conversion: **assigned**, not compensated net. The derivative dropped before (33) has the endpoint in (24). Their compact weight construction and positive factor floor are not premises here.
16. [Konieczka–Ribeiro–Turzyński v3](https://arxiv.org/pdf/1401.6163v3#page=5), p. 5 (2.1): flat canonical plane. Not the prescribed residual speed.
17. [Aragam–Paban–Rosati v4](https://arxiv.org/pdf/1905.07495v4#page=4), pp. 4–6 (2.1)–(2.5), §3 (3.1)–(3.3): covariant field equation reduces to the journal force; the full perturbation operator contains more than the potential Hessian. Helical model not imported.
18. [Ling–Ohanyan–Woolgar v1](https://arxiv.org/pdf/2510.26675v1#page=9), pp. 9,12 Theorem 3.1(i),(3.10)–(3.11): finite excess one needs no extra weighted assumption, still needs global null completeness and Bakry–Émery sign plus line. Decline splitting.
19. [Pinamonti v2](https://arxiv.org/pdf/0806.0803v2#page=3), pp. 3,6–8 Definitions 1.1–2, Lemmas 2.1–4: globally hyperbolic oriented conformal embeddings, operator, propagator and microlocal spectrum transport. Not arbitrary cuts or verification of the renormalized subtraction. Keep .29/.31/.57 conditional.
20. [Gohain–Bhuyan v3](https://arxiv.org/pdf/2404.01355v3#page=3), pp. 3,5–6 (6)–(7),(25),(28)–(29): unit open stiff, zero radiation gives $1-2\alpha_{GB}=-3(\alpha_{GB}-1)$, hence two, not (28)'s plus-one bracket. [Publisher PDF](https://iopscience.iop.org/article/10.1088/1402-4896/ad5238/pdf) 403; A08e.53 edition/errata open, no allegation about the published text.
21. [Burwig–Easson v2](https://arxiv.org/pdf/2605.18965v2#page=4), pp. 4–6 (2.1)–(2.6), Theorem 1 (3.4)–(3.5),(3.8), Appendix C p. 16 bounded-scale case: two infinite affine ends and independent endpoints for total ANEC. Open photon clock $\lambda|d\chi|$ is half ours; contractions and means fourfold. Shrinking excursions lack the positive scale floor.

## 7. Documentary provenance — R1/R17c,c.1/S10.4/S12b/v10H1

I compared all 27 [public snapshot files](https://github.com/benbromhead/alcubierre_metric/tree/100927b4a2e2f7e32cbd5838f62994e286e72677/research/proofs) against original-tree exports: all equal. All 21 receipt-side input hashes (Challenge, Main, Statements, comparator, Lake request, manifest, toolchain) match. All 11 records say accepted/exit 0 with the matching pair. Submission IDs are reported, not independently authenticated; P means paranoid, others plain.

| Export · submission → receipts | Measured SHA-256 Challenge / Main |
|---|---|
| [Plane](../proofs/anec-small-plane/receipts.json) 132 → 88,95P | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5` / `e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| [Jet](../proofs/anec-small-lorentz/receipts.json) 183 → 144,145P | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5` / `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| [Flux](../proofs/anec-small-lorentz-rigid/receipts.json) 254 → 223,224,225,227,230,232,245P | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497` / `8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

Single Challenge/Main targets `SmallCurvaturePlane.small_curvature_plane`, `LorentzClass.lorentz_class_rigid`, `LorentzRigid.lorentz_rigid`; Nanoda enabled, axioms `Classical.choice`, `Quot.sound`, `propext`. Lean `v4.35.0`; [pins](../proofs/anec-small-lorentz/lake-manifest.json) in manifest order, compact JSON `[name,rev]` list SHA-256 `0644754dbf3754cf5c97bdd8a3ea8557549ac64f2c8c3f7ba1cb51c42966096b` in each. Mathlib tag `v4.35.0`, Lake request/resolution/export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; plausible `dfa4f38190d0`, LeanSearchClient `d6b4c7be5be7`, importGraph `a41f0e9a4dea`, proofwidgets `df72b022e558`, aesop `4a174c490d87`, Qq `dce0ad79c486`, batteries `66e469188fe0`, Cli `c24fe6078c63`. Receipt starts UTC Dec 11 22:45–23:01 plane, Dec 12 05:28–05:30 jet, 19:14–19:39 flux. Public path histories for Challenge, Main and receipts show backfills `8c403a4e258f` plane/jet and `c1b15f5dd0b1` flux only. Historical comparator environments, manifest warnings, actual caches, raw jobs and pre-backfill order are unavailable here: **internal-only, not replayable as run**. No Lean execution or independent clean replay.

[Jet Challenge](../proofs/anec-small-lorentz/Challenge.lean) 9–18 and 36–56 equal [Main](../proofs/anec-small-lorentz/src/Main.lean) 9–18 and 215–235. Three reals, six functions, five pointwise derivative laws, positivity, upper cutoff, three absolute cuts and residual sign; both first and second jets vanish. No onto or continuity premise on the fourth jet. The fixed conjunct checks just identity derivative, scalar bound and sign, not the broader source comment. $p=1,Q=\ell$ with higher jets zero supplies all premises for $0\le c\le3/11$; replacing strict positivity allows $p=Q=0,p_1=1$ and other jets zero. Specification `sorry` is not the proof. Plane Main 11–181 equals jet 22–192; jet Main 306–340 takes weight one, primitive of one onto, kernel parameter $4m$, $f_1=H\,\mathrm{dfL}$. [Flux Challenge](../proofs/anec-small-lorentz-rigid/Challenge.lean) 12–23 equals Main 80–91: bounded positive profile on the argument line, three differentiability laws, bounded corrections and derivative product, coercive flux and both inverse-square primitive limits. [Small16](../anec/round2/small16.md#L224-L227) `8341f24f82bf` is an application, not another jet receipt. Small6 `b34b73fd3065`; [H9](../anec/round2/audit-G.md#L98-L101) `9f51da970cef` (first 101 lines with LF `88931b2a4d59`) separates tensor algebra, bridge and formal jet result.

[Public draft history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/lorentz-jet-rigidity.md&per_page=30), bytes rehashed oldest first: `6d93a11→02ceaf872afd`, `fdf8f32→bcb61a880f45`, `08faa4f→7184aa9efc8b`, `9827897→657291567e29`, `681e4c2→edeae4361416`, `78aa572→4dbeffcb87f9`, `d0b025b→75eba34d0343`, `9374a5d→1de26af26f63`, `2aa7f8c→35a534408d86`, `100927b→5e35d4ed3c2e`. Public reports 1–19 matched original bytes: 1 at v1, 2–3 at v2 but targeting v1, pairs 4–5 through 18–19 at v3–10. No v2 pair, within-snapshot order or public v11 inferred. The new §3.10, signs and interfaces are analytical, not changes of root.

## 8. Original runnable calculations — S12a/b

I ran both blocks separately in isolated JavaScript function scopes in eval; reproduction command for **each** is `node -` with the block on standard input, no packages. No manuscript or earlier report code executed. First block: positive exterior, $8\beta=1$, pure Euler, normalized chord, smooth positive lapse. Independent warped-frame derivation in §2 above, with Laurent monomials in the lapse and four ordinary affine jets; all coefficients are small dyadic numbers. It tests $\dot m$, residual projection, full finite term, both algebraic steps for (25), exact pressure slack and third-derivative sign. This complements the Cartesian connection recipe in v11 §5, not a check of all metrics or an ODE existence proof.

```js
// Five independent affine jets of lambda; Laurent only in lambda.
const M=(coef,index=0,power=0)=>{
  const key=[0,0,0,0,0]; key[index]=power; return {[key]:coef}
}
const key=k=>k.split(',').map(Number)
function add(...terms){
  const a={}
  for(const t of terms)for(const [k,v] of Object.entries(t)){
    a[k]=(a[k]||0)+v
    if(!a[k])delete a[k]
  }
  return a
}
function mul(...terms){
  return terms.reduce((a,b)=>{
    if(typeof b==='number')b=M(b)
    const t=[]
    for(const [i,u] of Object.entries(a))for(const [j,v] of Object.entries(b)){
      const e=key(j); t.push({[key(i).map((p,k)=>p+e[k])]:u*v})
    }
    return add(...t)
  },M(1))
}
function D(a){
  const t=[]
  for(const [i,u] of Object.entries(a))key(i).forEach((p,k)=>{
    if(!p)return
    if(k===4)throw Error('missing derivative')
    const e=key(i); e[k]--; e[k+1]++; t.push({[e]:u*p})
  })
  return add(...t)
}
const sub=(a,b)=>add(a,mul(-1,b)), sq=a=>mul(a,a)
const L=M(1,0,1), I=M(1,0,-1), t=D(L), one=M(1)
const kt=mul(I,sub(one,sq(t))), kn=mul(-2,D(t))
const u=add(mul(2,kt),kn), v=mul(3,kn), r=add(kt,kn), R=mul(6,r)
const hr=add(mul(4,L,D(D(R))),mul(2,t,D(R))), ht=mul(2,t,D(R))
const box=add(hr,mul(3,ht))
function row(x,h){
  const G=sub(x,mul(3,r))
  const h1=add(mul(2,sub(h,box)),mul(18,sq(r)),mul(-12,r,x))
  const h3=add(sq(x),mul(-4,r,x),mul(-1.5,sq(u)),mul(-.5,sq(v)),mul(9,sq(r)))
  return [G,add(G,mul(.125,h3)),h1]
}
const nr=row(v,hr), sl=row(u,ht)
const [K,C,H1]=nr.map((a,i)=>mul(.25,I,sub(a,sl[i])))
const B=mul(-.5,K), P=mul(.5,r,B), m=mul(.25,kt), w=mul(.5,sub(one,t))
const W=D(w), c=mul(w,sub(one,w)), z=mul(-1,t)
const zero=[sub(D(m),mul(z,B)),sub(C,mul(2,sub(m,one),B)),
  sub(H1,add(mul(48,P),mul(2,D(D(R))))),
  sub(add(P,mul(-1,C),mul(-2,B)),mul(2,W,B)),
  sub(mul(c,W,B),mul(m,W,sub(m,W))),
  sub(mul(sub(m,one),add(P,mul(-.5,C),mul(-4,B))),
      mul(B,add(M(3),mul(.25,add(nr[1],sl[1]))))),
  sub(D(R),add(mul(24,z,B),mul(-12,D(D(t)))))]
console.log('term counts',zero.map(p=>Object.keys(p).length).join(' '))
const prod=a=>Object.entries(a).reduce((s,[k,n])=>s+(key(k).slice(1).some(Boolean)?0:n*16**(-key(k)[0])),0)
console.log('product',...[K,C,P,H1,nr[1],sl[1],nr[2],sl[2]].map(prod))
console.log('lambda triple/fourth derivative coefficients',D(R)['0,0,0,1,0'],H1['0,0,0,0,1'])
```

Observed (product row: total, residual, bulk, unscaled first-tensor projection, residual pair, unscaled first-tensor pair):

```text
term counts 0 0 0 0 0 0 0
product -128 384 512 24576 48 -48 4608 -1536
lambda triple/fourth derivative coefficients -12 -24
```

Second block: §4's strict cubic at half fraction, $k_0< A_NL_N<k_1$. The four lower margins use independent monomial bounds, dropping positive terms. The two decimal results are rounded, the last a sample only.

```js
// u=1/2; A,L inside (37,38) x (18,19). Ordinary polynomial coefficients in u.
const probe=(A,L)=>{
  const k=A*L, P=[2,-18-L**2,20+24*k,-30*k,2*k*k]
  const half=a=>a.reduceRight((s,t)=>s/2+t,0)
  const deriv=a=>a.slice(1).map((c,i)=>c*(i+1))
  const g=P.concat(0).map((c,i)=>c-(P[i-1]||0))
  const x=half(deriv(g))/half(g), y=half(deriv(deriv(g)))/half(g)
  return -9*A/(4*L)-3*A*x/(8*L)+((x-y)/4+x*x/8)/(L*L)
}
const k0=37*18,k1=38*19
console.log('lower margins', -2-19**2/2+k0*k0/8,
  14+k0*k0/4-12*k1, -22-4*19**2+k0*k0/4,
  32+2*k0*k0-48*k1)
console.log('upper bound, sample',(-9*37/76+10/324).toFixed(6),probe(37.14,18.571).toFixed(6))
```

Observed:

```text
lower margins 55262 102239 109423 852488
upper bound, sample -4.350715 -8.866624
```

**R17v11P4 — open gates (R1, R8, S10.4–5, S11a, S12a–c, v10H1–2).** This is the physics role only. Require the independent correctness review on the identical digest, clean pinned replay and historical qualification, missing originals/errata, publication rendering and human specialist review of subtraction, quantum transport/state, branch, scales, fluctuations, continuation and backreaction. Agent calculations authorize neither submission nor a priority claim.
