<!-- review: correctness ba5c5f3b816f23e73e37353eaac2a55ad6199222d2c013e55fd92731ce13ad7a -->
# A02 / R11 · v5 · Independent correctness review

**Verdict: retain the scoped theorem and analytical constructions; minor clarifications, HOLD external submission.** I found no counterexample to §§2–6 or fatal gap in the new full-component argument or pure-axis thresholds. This is an agent calculation, not peer review, a comparator replay or a quantum-source determination.

## Abstract

I obtained SHA-256 `ba5c5f3b816f23e73e37353eaac2a55ad6199222d2c013e55fd92731ce13ad7a` for the complete [draft](small-curvature.md). The theorem gives **one witness per triple** $a<0$, $b/|a|>3/4$, $c>0$, with small scalar and real Ricci eigenvalues, residual NEC and a negative total on a complete achronal generator, not a complete spacetime. At $c=.01$, ratios $1,31/9$, I recover maximal fixed-family amplitudes $.002264617,.001314292$, sector infima $.9966667,.9980626$, and numerical axis averages $-4.199886\,10^{-6},-1.415242\,10^{-6}$. At $31/6-10^{-4}$ and $.0008$ the shifted sum alone changes sign near $x=-1.838$ in the indicated vector assignment. The separate $ab\ne0$ construction survives a full DEC check on its own cut. None of these small pulses passes the relative box test. Neither that construction nor the pure Euler comparisons nor the two additional journal excerpts are certified by the two roots.

## 1. Evidence and notation

I used the [six-draft letters](../../logs/002-six-draft-review.md), [request register](../../logs/003-review-requests.md), [numbered suffixes](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L67-L78) and the earlier A02 reports, not blanket closure annotations. Numbered references below use **v5's** list. I compared [16] `02128100bafb`, [25] `286cb563d343`, [22–23] `ec90707e95cd`, `0aa5c2e0702a`, [24] `36452901d9d5` (especially 1–70, 176–219, 233–255, 258–304), [26] `b8f50ae1db20`:167–171 and [29] `47977c6e658e`:7–102,176,234–238. These are SHA-256 prefixes. I used static source data only; the appendix is my own code.

| Symbol | Meaning here |
|---|---|
| $a,b,m,d,c$ | net box and Euler couplings, $m=\lvert a\rvert$, $d=b/m$ when defined, amplitude cap |
| $\hat a,\hat b$ | $a/m,b/m$ for $m>0$ |
| $G,T^Q,X$ | Einstein total, prescribed net local term, residual $G-T^Q$ |
| $a_q,\Delta a,q_{\rm sh},T_q,\mathcal T_q$ | field box coefficient, $a-a_q$, $a_q/m$, assigned local term, $X+T_q$ |
| $\mathcal F,\mathcal F_q,Z$ | net and compensator sector derivatives, Ricci multiplier of §3 |
| $s,u,x,y,\eta,\lambda$ | flat coordinates, $-2ds\,du+dx^2+dy^2$, §6 affine parameter |
| $f,F,W,U,D$ | envelope, exponential argument, profile, $e^{-2w}$, $F\partial_F$ |
| $A,B,C,J,r$ | $w_x,w_{xx},B-A^2,B+2A^2,mR$ for the pulse |
| $P,Q,L,\Pi$ | §3 nonmetric coefficients, $(\log f)''$, normalized normal pressure |
| $\mu,\mathcal I,\mathcal K$ | offset amplitude, total integral, scalar-weighted to total ratio |
| $v_J,z_J,\Phi_J,K_J$ | §7.6.1 linear and quadratic exponent terms, transformed quadratic term, mixing coefficient |
| $D_J,U_J,t_J,J_J$ | frozen boost, scaled null coordinate, jet amplitude, transverse weight |
| $Z_J,T_J,M_J,Y_J,V_J$ | divided full residual, its $yy$ entry, representative modulo $\eta$, positive matrix, potential coefficient |
| $L_E,P_E,U_E$ | §7.6.2 scaled mixed Ricci, residual polynomial, endpoint inverse conformal factor |

## 2. Core reduction, signs, scales and split

**Reproduction.** Constant metric scaling by $m$ fixes covariant Ricci and $G$, divides scalar, mixed Ricci and both covariant local tensors by $m$. In the divergence of $H^{(1)}$ the commutator gives $+2R_j{}^kR_{,k}$; in that of $H^{(3)}$ the Cotton-free difference contracts to $(R_j{}^kR_{,k}-RR_{,j})/6$, canceling the rest. For $w(s,x)$ the conformal connection gives
$$
 R_{su}=-R_{yy}=J,\quad R_{xx}=-3B,\quad R_{si}=-2(w_{si}-w_s w_i)\ (i=s,x).
$$
All other independent entries vanish. Raising a row makes the matrix triangular in order $s,x,y,u$, with diagonal $U(-J,-3B,-J,-J)$ in normalized units. Thus its squared trace invariant is $U^2(3J^2+9B^2)$. The scalar Hessian has $xx$ entry $r_{xx}-Ar_x$ and trace $U(r_{xx}+2Ar_x)$. Substitution gives $H^{(1)}_{xx}=-6Ar_x+18U(A^4-B^2)$ and $H^{(3)}_{xx}=3UA^4$. This also explains why §8.1 needs no derivative of $L$: scalar reduction has already lost the $s$ derivatives. It tests transverse divergence, not full conservation or the two-null jets.

In the original profile $Dr=-6U(DB-2A^3)$. With $p_s=(\log f)'$, $w_{sx}=Bp_s$, $w_{ss}=Bp_s^2+AL$, I get $X_{sx}=Pp_s$, $X_{xx}-X_{yy}=P$, $X_{ss}=Pp_s^2+QL$ and $H^{(3)}_{ss}=-4U(CA^2p_s^2+ABL)$. In particular the Hessian **must** be retained here. Null trial vectors $(1,z^2/2,z,0)$ at $z=-p_s$ and $|z|\to\infty$ force the two signs separately. The quadratic coefficients are $24\gamma-6,12\gamma-4d$; Taylor's remainder preserves half the strict margins per fixed $d$, without bounding the poles. At $d=3/4,\gamma=1/4$ the cubics require $5/24\le\tau_3\le11/96$, impossible only for this analytic profile. Edge flatness applies before any division. §5's Cartesian bounds $6\delta+10\delta^2$, $24\delta+24\delta^2$ imply the stated $16,48$, then $64$ by the largest component; no diagonalizability hypothesis.

**Sharpness.** The worst §7.1 lower estimate is $.327556$ for $P/(2UF^2)$; $Q/(2UF^2)\le6\gamma-2d<0$. All three amplitudes increase to the bracket endpoints since $DY_0>2AY_0$ there for $Y_0=B,B+A^2,J$. The active test is first $6U(B+A^2)$, then $3dUB$ since $3B-J=2C>0$, $2(B+A^2)/B<2.005$. Thus the vector branch is **simple** (R24v4D1). With $t=2W$, upper $1-t+t^2/2$ on the left and lower $1-t+t^2/2-t^3/6$ on the right give cap differences approximately $(-7.22\,10^{-8},5.28\,10^{-7})$ and $(-1.90\,10^{-8},1.02\,10^{-6})$. The occupied range $[0,2\varepsilon/e)$ excludes the crossing at equality but contains violations at every larger amplitude. $D(UA^2)=2UAC>0$ proves the most negative integral at that amplitude, **only** at fixed profile, aperture, generator and affine scale. Integral decimals are not enclosures. The infima in the abstract are not minima ($299/300$ exactly for the first); $Z$ attains one. Without fixing affine scaling the negative integral is unbounded below.

**Physical dictionary and clocks.** In $(-+++)$ the trace is $a\Box R-bE_4/2$. In units of $\ell_P^2/(360\pi)=\hbar G_N/(360\pi)$ the pairs $(a_q,b)$ per real conformal scalar, Dirac and Maxwell are $(1,1),(6,11),(-18,62)$ or $(12,62)$ as in [3,9]. Inverse-metric variation of the Lorentzian $R^2$ action density gives $-H^{(1)}$, so the stated matter sign gives $\Delta a=-96\pi\ell_P^2\kappa_{\rm act}$. Keeping the net pair requires a $-30$ compensator change per vector. Shifted scalars ($\Delta a=-2b$) and unshifted $-18$ vectors give $\sqrt m/\ell_P=\sqrt{N_s/(360\pi)},\sqrt{N_v/(20\pi)}$; one/ten Planck lengths require respectively 1131/113098 or 63/6284. Supremal Planck scalar/spectral numbers are about $(11.31,5.645)/N_s,(.3652,.1824)/N_v$; my **samples** of $\ell_P^2R_{\hat t\hat t}$ at $.9, e^x=1.9$ are $-74.874/N_s,-2.4142/N_v$. They are not observer bounds. Incident energy is $\sqrt m/2$, hence the unit-energy average is $2\mathcal I/\sqrt m$, not the length-clock $\mathcal I/\sqrt m$. Planck-length multiples are about $-2.825\,10^{-4}/\sqrt{N_s},-2.244\,10^{-5}/\sqrt{N_v}$. Divide by $8\pi G_N$ for physical stress; replace $\sqrt m$ by $\sqrt a\,\sigma_{\rm mir}$ in both original mirror clocks, not in its angular wavelength.

**Split.** The integrated Hessian vanishes by the affine tails. Integrating $2re^{-w}(e^{-w})''$ by parts gives the weighted mean $\mathcal K=\langle r-Dr/A\rangle=6\langle U(DB/A-B-3A^2)\rangle$. Thus $\int\mathcal T_{q,kk}/\mathcal I=1+(1+q_{\rm sh})\mathcal K/3$ with the same measure. The transverse pressure inequality gives the positive lower bound in §7.5 for $c\le3$, not for arbitrary ends. $DB/A=1+6\gamma F/(1+2\gamma F)$ puts the two benchmark means on opposite sides of six. Three is not a finite-amplitude floor at zero split. Integrating $U^2AB L$ differentiates **both** factors of $U$; the resulting field kernel at $q_{\rm sh}/d=-9/31$ exceeds $22/31+1-146/93=13/93$ after extracting $2dU$ since $B<1/3$ at $|r|\le1$. This proves negative field averages for those species assignments, not arbitrary subtractions.

At $d=7$ the shifted ratio is below $-1/31$ ($\mathcal K>3$). At $31/6$ the first excess coefficient $35/12$ yields the positive cubic $35\mu^3\int f(f')^2/6$. At $31/6-10^{-4}$ the kernel derivative lower estimate is $2.639\ldots$; differentiating the normalized weight adds nonnegative covariance of increasing functions. Rescaling $s^2/(1-s^2)$ in the two moments gives $8/(27e)>.109$. Hence the target excess near $.00005807$ is between the bounds at $\mu=10^{-5},.0008$, with precisely one zero in $x$ and arbitrary $y$. On this cut $|r|<.00362$, spectral test $<.00934$, $\mathcal F>.99879$, $\min\mathcal F_q=1$. Switching to compensated $+12$ gives $q_{\rm sh}=6d/31>0$, so every sum is negative without changing $X,G$ or the clock. Arbitrarily small caps in the sign-changing sequence change **the law between lenses**. No state or measurement follows.

## 3. Domain, fields and simultaneous bounds

The graph conormals pair nonnegatively with future causal vectors by $2h_s+h_x^2\le0$ (the potentially adverse $H_\rho$ occurs only with $\rho_s=0$). The positive gap-weighted sum with $ds$ is timelike. On AC tails, $s$ and the log gap ratio are nondecreasing; bounded clock controls both. Bounded $u$ and flat speed bounds give spatial convergence, and the monotone gap and bounded ratio keep the limit interior. The reversed gap works to the past. Both endpoint gaps protect entire ambient diamonds. The compact segment losing a graph endpoint disproves properness of the map. Bounded affine conversion and $u$ force complete null lines to have fixed $u,x,y$; opposite tails force $u=0$. Exactly $x<\log2$ remains, two labels and a three-dimensional sheet. Strict timelike increase of $u$ excludes shortcuts even in the full extension. $d\lambda=ds/U$ gives $-2\int[(e^{-w})']^2ds<0$ with compactly supported integrand. Vertical null segments and crossing timelike geodesics lose finite endpoints.

Maximizing $e^{-z}z^2(z-1)^2/6$ gives $z^2-5z+2=0$, hence the sharp common factor $8.70491\ldots$ including equality; a larger factor makes the late boundary timelike at a finite point, defeating diamond compactness. Width $.0112146$ increasing to $.0976222$ is coordinate width only. Full $e^{2w}\ge1$ gives null completeness; nonzero conserved $e^{2w}\dot s$, concavity of $x(s)$ and bounded $w,A$ on each finite proper interval bound momenta and the remaining velocity. Timelike chains therefore exclude a proper connected smooth extension of the **ambient** metric. At $C=0$ the cubic $2A^3-12A^2+15A-6$ is negative on $1<A<2$; taking $\omega$ small makes $P-2Q\omega^2<0$. This is not failure right at the cut.

The transverse divergence is $\Pi_x=-3A(\Pi-T_y)$, with $T_y=UX_{yy}$. Large null slope controls the difference, not $\Pi$ alone. On the original pulse $\Pi=-3\int_0^F UAP\,dv/v<0$, evaluating functions at $v$. Thus $X_{yy}<-P$. The smooth invertible scalar primitive has derivative $\sqrt P/F$ and potential $-U(X_{yy}+P/2)/m=\varphi^2/(2m)+O(\varphi^3)$. The null gradient $(U/m)\partial_u$ transports $QL$ with zero divergence; separate scalar conservation gives its equation since $\partial_x\varphi>0$ inside. Flat jets remove the poles across both edges. This realizes **only the residual**. With a connected matched incoming tail the first-zero test gives $2q_\perp\dot v_\perp=q_\perp^2+dq_\perp^4-\Pi/3>0$ at a hypothetical first zero. Then $d(v_\perp+3q_\perp^2/2)/dw>1/2$ proves the cap reach for positive displacements. The positive barrier for $v_\perp/q_\perp^2$ follows from the positive root of $d-6Y-3Y^2$ and gives finite transverse distance. The spacelike geodesic needs the stated unrestricted product. No general inextendibility obstruction follows.

All four original nonzero relative ratios tend to one on the left since $Dr/r,D^2r/r\to1$. Flat zeros pass the undivided tests. The fixed-position path $u=(s-1)/2$ near $1$ has both gaps positive and normalized tangent $e_{\hat t}$; its time ratio diverges, unlike a claim about the null sequence being timelike. The linear trace has mass squared $1/m$; vacuum order reduction eliminates this mode only when the correction is perturbative. Absolute jets shrinking is different. A fixed exponential stretch off unity gives a negative linear contraction on one side of $\omega=\nu_x/\sqrt2$.

For the mirror, in dilated coordinates $aR=6z_m\cos\theta_m-18z_m^2\cos^2\theta_m+O(z_m^3)$. Substitution in the transverse reduction gives normalized pressure $-3z_m^2$ and difference $(9\cos 2\theta_m-3)z_m^2$ to second order. The angular guard gives strict difference, so the NEC two-block completes to a spacelike square plus null dust. Dust suppression by boost leaves negative trace reversal, as in the original. At $\pi/2$ the difference is negative. The periodic full continuation is null and timelike complete by bounded exponent and transverse derivative, hence smoothly inextendible; the mirror cut instead has the same finite-end defects, with $\cosh x<2$ on the complete sheet. At fixed active angle the gradient limit is $\tan^2\theta_m$ and the crest box limit is $-1$. Neither mirror nor original passes both caps and slow variation.

## 4. Attack on the new analytical results

**§7.6.1, [24,26–28].** The [16] third-derivative-on-a-unit-ball argument does not control a quadratic path: even a square gives a cubic after composition. The conditional chain-rule bound in §7.6 includes the missing $6\,\mathrm d^2\mathscr X[\mathcal J',\mathcal J_2]$ on a large enough ball. It does not validate [16]'s numerical sums. Its off-crest integrated budget $-6+4\hat b(h_1'(0)^2-1/\hat a)$ is not all-direction NEC.

For the new profile $(\partial_x^2+\hat a)(xk_J)=2h_J$ cancels the cross derivative of the $u$ term. In $z_J$, applying $\Box_\eta$ to $u^2p_J/2$ and $2\hat a u p_J'$ gives $-2up_J'$ and $-4\hat a p_J''$ respectively. Thus the **whole** linear variation $2(\eta\Box_\eta-\partial^2)(1+\hat a\Box_\eta)v_J$ vanishes. I checked the metric part independently by tracing: with $S_v=|dv_J|_\eta^2$, $W_v=v_{J,ij}v_J^{,ij}$,
$$
 [\varepsilon^2]\operatorname{tr}_g X=6\Box_\eta\Phi_J+6S_v+4(3\hat a-\hat b)W_v+4(\hat b-6\hat a)v_J^2
$$
in normalized units, using $\Box_\eta S_v=2W_v-2\hat a S_v$. Subtract the flat trace of the null representative in §7.6.1 and divide by four: $2\Box_\eta\Phi_J+3S_v+(-7\hat a+2\hat b)v_J^2+(4\hat a-2\hat b)W_v$. The null $-10$ coefficient combines $+2,-8,-4$ from Ricci, differentiated square and connection. On axis $v_{J,s}=f''$, $v_{J,u}=-K_J f/2$, $v_{J,xx}=-(K_J+\hat a)f'$. Differentiate **before** restriction: $(S_v)_{su}=-K_J^2[(f')^2+ff'']/2$, $(S_v)_{xx}=-K_J(2\hat a+K_J)ff''+2(K_J+\hat a)^2(f')^2$. These reproduce the two pairs $(a_s,b_s),(a_x,b_x)$ with mixed entry $Z_{J,su}+T_J$. $K_J=-\hat a-2/\hat b$ yields unit margin parameter even when $K_J=0$.

Freezing the boost cancels one weight per $s$ derivative, adds one per $u$ derivative and leaves polynomial coefficients through $j_6$ after division. The $ss$ bracket exceeds $4/9$ in the adverse-sign case; otherwise either $j_2^2\ge1/16$ or the second term exceeds $7/324$. Thus the **entry** is at least $1/32$, at most 48. The $uu$ entry is $32(L_J^2+1)$, so the determinant cushion is at least one. $J_J\ge1$ by Bernoulli. In the divided axis limit $\partial_{C_x}Z_J=2J_J(dx^2-\eta)$ changes the gap by $+J_J$ and leaves the actual $xx$ component unchanged. This is why just tuning a null dyad would not suffice.

**Full radius.** After the final increase of $C_x$, each deformed jet costs $\le2\rho_J(B_{J,1}+B_{J,2})<1/2$. Using one instead, I get the scalar costs $6(8,12+2\cdot8,20+4\cdot12+6\cdot8)e^2$. For the Hessian the connection cost of three products is valid here (see C2 below). Cancel metric factors first: $G$ costs 40, $H^{(1)}/6$ costs at most $(1200+4800+576+768)e^2/3=2448e^2$, $H^{(3)}$ at most $4160e^2$. Thus $M_*$ covers **components**, not only null contractions. The auxiliary linear coefficient differentiates the quadratic jet coefficient, with no need for deformed jets to solve the linear equation. The two spatial errors together cost $2X_0M_*/\rho_J^2=\tau_J/2$ and the divided tail $\le2t_JM_*/\rho_J^3\le\tau_J/2$. The matrix loses at most $8\tau_J$ in operator norm; the gap formula actually costs at most $3\tau_J$ (hence five suffices). These are strict against $e_J$ and one. Positive covector squares minus half their metric traces have causal flux by $2|p_0||\mathbf p|\le p_0^2+|\mathbf p|^2$; the positive potential preserves DEC but violates SEC on $o_J$. Use zero physical stress at the edges. This is algebraic, not matter evolution.

The cap follows by the signed row permutation of $\eta^{-1}$, $B_*t_J\le1$, and $fD_J\le4/e^2$. The export uses $1-q\cosh x$, plateau $1/2$, versus [25]'s $1-2q\cosh x$, plateau $1/(2\cosh X_0)$. A boost alone cannot narrow $x$. The **dilated** fixed chart and separate reciprocal field boost give $|x|<X_0$, $|U_J|\le\delta_J^2$ in support and preserve the causal proof. Odd $f'$ cannot cancel an even quadratic term; the new affine integral picks up $1/\delta_J$ by change of variables. The bounded cut has just the stated sheet, finite transverse null and timelike endpoints and a smooth continuation. At fixed amplitude higher terms at the edge carry at least two flat bumps even after derivatives; $m\Box R/R\to-1/\hat a$.

**Ambient stress and escape.** Write $p=w_u$, $D_b=w_{uu}$, $E=w_{su}$, $l=w_{xx}$ on the unboosted axis and $C_b=l-2E-2w_sp$. Then $(C_b)_{uu}=-2D_b'p-4ED_b$ and the squared Ricci row is $-2e^{-2w}R_{su}R_{uu}$. The leading polynomial coefficient in $e^{2w}X_{uu}/2$ is $2(3\hat a-\hat b)D_b'D_b^3$. At $\hat b=3\hat a$ the remainder after removing the Einstein term is exactly $\hat a[4D_bE-10D_b'p+6(pl_u-D_bl)]$: $l$ affine makes the last pair constant, leaving **nonzero** slope $-6\hat aD_b'D_b$. The Gaussian term decays, so one tail fails NEC. Both tails have finite affine length and divergent scalar. In the reflection plane $ds/du>0$ solves the stated Riccati equation; on $[1/4,1/2]$ the leading signs $D_b<0,D_b'>0$ are uniform. Its Gaussian comparison integrates to at most the initial slope divided by $2\sigma_bu_0$, strictly below $1/4$. On finite intervals smooth continuation and uniqueness prevent blowup or hitting zero. Even dropping $e^w\le1$ leaves finite proper time. Uniform cubic growth rules out a regular endpoint. The full geometry is still globally hyperbolic with achronal axis; neither global maximality nor failure of all other extensions follows.

**§7.6.2, [29–31].** At $b=0,c<3$ the log-square cutoff works by $\mathcal F>0$, total integrability and derivative cost inverse in width. For pure Euler, lower one index of [30]'s forms. II dust scales by $P_E'$ and can be suppressed by boost for diagonal tests. In III the cubic tilt beats the quartic square unless the derivative vanishes, leaving only signed dust modulo the block metric. IV's two plane null tests force vanishing imaginary part of $P_E$ on the pair. I recovered the plane value and both gaps by exact interpolation (appendix). Thus IV is impossible at negative sign and allows WEC at positive sign. For $c<1/2$ the positive real-branch factors are at least $1-2c$; an IV pair cannot collide since its real part is $\le 2c-3/2<-c$. **One real-spectrum point on a connected chart** suffices, not one real eigenvalue. The DEC difference decreases with the smaller screen entry (derivative $m_E+n_E-3$), with minimum still positive through $3/2-\sqrt{3/2}$ since $w_E^2>0$. At $c=1/2$ the II jet gives density $3/4$ and screen pressures $1/4$, not a global example.

For negative sign the bad gap implies $4c\ge3+2h_E$, WEC forces $u_E\ge6$, and DEC implies $-4x_E\ge6+2h_E+d_0+9/d_0\ge12$. Without a bad gap, negative II dust needs $P_E'\le0$; at $3/2$ saturation all entries $-3/2$ violate WEC, and for DEC $-i-j\ge6$ requires $c\ge3$. At the NEC and WEC ceilings a strict negative Ricci test persists in an open neighborhood and forces the constant distinct type-I eigenvalues throughout. The Codazzi cross equation puts one side in the timelike eigenspace and one in its orthogonal complement, forcing parallel timelike eigenfield, contrary to nonzero timelike Ricci. These are smooth-domain results, not endpoint pointwise implications. In physical affine time [5] gives $0=R_{kk}+2\Omega''/\Omega$; positivity and concavity on all of $\mathbb R$ imply constancy. Nondegeneracy of the chart suffices; no global inverse needed.

For $U_E=1+x-s^2>0$ in $|b|=1$ units, $\nabla_\eta^2U_E=-2ds^2$, $|dU_E|_\eta^2=1$, hence $\mathrm{Ric}=-3g-4ds^2/U_E$. $P_E(-3)=0,P_E'(-3)=-1$ give pure positive residual dust. The shift to [31] gives $H=-4U_E$, $2\lambda_{\rm Siklos}^2=1$, not a new geometry or an added source. Changing-$s$ chords see a concave quadratic between two simple zeros, giving two infinite affine costs; vertical lines are complete. The axis integral is $-16/3$, achronality is inherited and broken independent null directions rule out a proper connected $C^2$ extension. **Additional check:** timelike completeness also holds here. For proper time let $k=U_E^{-2}\dot s\ne0$. The $x$ momentum gives $x_{ss}=1/(k^2U_E^3)$ along the geodesic, hence $(U_{E,s})^2/2+1/(2k^2U_E^2)+2U_E$ is constant (total $s$ derivatives). This traps $U_E$ away from zero and infinity, bounding $x,\dot x$ on finite intervals; conserved $y$ momentum and normalization then control the rest. But **no GH recut** retains a complete changing-$s$ chord: its finite flat endpoint has spacelike conormal, a small outward timelike step lies in a relevant ambient diamond, and interpolation at equal Minkowski time from the interior route forces all routes inside by openness and compact intrinsic diamond. An earlier cut has finite affine cost. Constant scalar derivatives do not make $c=3$ arbitrarily small.

| Global tests on indicated domains (each named tensor separately) | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G,T^Q$ for original, mirror, two-null cuts and continuations; Euler endpoint | fail | fail | fail | fail |
| $X$ on those three small cuts; original reconstructed scalar | yes | yes | yes | fail |
| Original dust; Euler endpoint $X$; zero compensator | yes | yes | yes | yes |
| $X$ on all three natural full continuations | fail | fail | fail | fail |
| §7.5 $T_q,\mathcal T_q$, nonzero compensator on its lenses | fail | fail | fail | fail |
| [16] original proposals' $X$ | claimed, not verified | unknown | unknown | unknown |
| Independent quantum state; continuation of reconstructed matter | unknown | unknown | unknown | unknown |

For [16] the $G,T^Q$ failures follow conditionally on its negative total and residual NEC. On the proved cuts $T^Q_{kk}\le G_{kk}<0$ somewhere, not a norm inequality. Null failure excludes WEC and SEC by continuity and DEC via WEC. Nonzero split has both signs at first order on the left; at zero split the sum integral suffices. The IV algebraic branch is not a spacetime example.

## 5. Separate evidence, not v5

I hashed the following LF-inclusive ranges of [the later journal](../../logs/20261229T210002Z.md). They change neither root nor the reviewed bytes.

**1–36, `3a3d3e5dcdfff2589bef446b805e9cdc8a80283e71a0152f87b08f20c4eb0598`.** A02i.2: on the axis component continuity in $F$ prevents crossing the first forbidden interval; openness precludes equality. This gives $x<X(s)=\log2+s^2/(1-s^2)$ in support. A vertical interval connected to the axis permits the axis-then-fibre path. For a larger positive endpoint than the stated infimum, take $v>0$ below the excess; a sufficiently early axis point reaches $(s,v,X(s),0)$ timelike and that event reaches the chosen endpoint timelike. Equal-time linear interpolation preserves the speed bound, so compact path and compact intrinsic diamond make the admissible parameter set open and closed. Reverse for the lower bound. A02i.3: the forbidden zero-$u$ curtain has closed causal shadows since bounded targets bound transverse displacements and source times, excluding escape to the diverging aperture. The causally convex complement's axis component realizes the full open interval by the minimizing cost; no claim of a specified smooth clock needed. A02i.4: for $t\ge0$ differentiation gives the displayed strictly ordered sides; the zero-time quadratic gives $z\simeq.1563162983$, central width $1.951676073\ldots$, and $r\sim\log(2)/(4t)$ implies $2tH(t)\to(\log 2)^2$. This excludes a **parallel** bundle, not tilted lines. Compare [32, Smaï §5.1 Lemma 5.2 p.26](https://arxiv.org/pdf/2501.05856#page=26), developing-map diamond image, and [33, §3 Fact 3.1 p.6](https://arxiv.org/pdf/2602.02194v1#page=6), causal convexity implies GH, not optimal width. A02h.2: on any stated transverse timelike crossing $1-s\sim v(\tau_*-\tau)$ and $Dr/r\to1$, so the scaled log derivative tends to $-1/(2v)$. Smooth local free fall is allowed; not every worldline reaches that face.

**105–128, `bf79ba817921741ec4221194b9ebafb1387c1f97aaf027ac850ef797b1261970`.** A02e.13–13a pass. For $\hat a=\hat b=1$, $K_J=-3$, pairs $(-6,0),(6,0)$, $L_J=25$, $C_u=10027.25$. At $C_x=12$ I get gap $12\zeta_J^4+6j_2-10016-M_{J,ss}/2\ge-10052$; increasing to 10065 suffices. The recurrence costs $4(3i)+8i+2$ in coefficient norm. Products of total index at most six cost $\le958313664$ since successive factors increase. The quadratic prefactors total $95378.625$; Leibniz and powers of $x,U_J$ cost at most $64\cdot2$ (no mixed powers in a monomial). Hence $B_{J,2}<1.227\,10^{16}$; for the linear term even $(2+1.5\cdot12+1.5\cdot2)958313664<10^{11}$ suffices. With conservative $B_*=10^{17}$, $M_*<50000,\tau_J>10^{-6}$, width and amplitude ceilings exceed $3.12\,10^{-47},7.81\,10^{-65}$. Choosing $10^{-47},10^{-65}$ gives the quoted caps and $\mathcal F>1-1.28\,10^{-46}$. At $-1/2$, $j_3=25/16$, $f'''\simeq2.31416$; two unfrozen $s$ indices cost $(16/9)^2$, keeping quadratic jet coefficients below $10^{18}$. Thus $R_{ss}<-7\,10^{29}$ and incident $\ell_P^2R_{kk}\simeq-3.6314\,10^{33}/N_s$ despite the spectral cap. $360\pi/\delta_J^2\simeq1.962\,10^{97}$ species give the one-length threshold, not validity. The unshifted scalar assignment is included **here**, not by §2. $T_q=T^Q$ and $\mathcal T_q=G$ fail all four; $X$ passes all but SEC. The edge box limit is still $-1$.

**129–152, `a603b1ce91998ea848316909eaae4554dd3a288d293687ebf6211e253fae1dbd`.** A02i.5–7 / R11v5E1 pass, with the original-chart qualifier essential. For journal labels $(r,v)$ here only, $Q=(x-h)^2-2su=r^2$; the inverse root has derivative $r>0$, also at $s=0$. The Jacobian in $(x,u)$ has determinant $r$. The connected parameter product maps diffeomorphically onto its open image; $x<5/8<\log2$ on support. Substitution in [34, Podolský–Beláň §2 Fig.1 and (8),(11), p.3](https://arxiv.org/pdf/gr-qc/0404068#page=3) at zero wave profile, with their coordinates $(x,u,v)=(r,-v,s/(2r))$, gives the stated flat form. The conormal $-dv$ is future nonnegative by the flat null square; inversion in the **three** projected coordinates reflects across a spacelike normal and scales by $1/Q$, preserving future orientation. The two timelike summands plus the nonnegative null summand give a timelike clock. Bounded future clock bounds each monotone summand separately. A finite projected limit cannot be nonzero null by the inverted clock, or zero by causal separation from any earlier spacelike position vector. The third term protects both $v$ edges. Reverse for past endpoints. The strictly positive constant slope in $s$ gives a global inverse, so this is a Cauchy chart, not merely a local slicing. Each fibre has flat tangent $(1,v^2/2,v,0)$ and a nonconstant compact pulse; hence complete, achronal and strictly negative by the same Dirichlet argument. My two-resolution values agree below. No uniform margin as $r\to\infty$. The vertical segment at the origin is incomplete. Original pointwise signs and derivative failure persist, including all four failures for $G,T^Q$ and SEC alone for $X$ (the same local jets occur on the old active cut). Not [6]'s transported tube. This disproves extending “sheet only” to all recuts, **not** the fixed v5 graph claim.

## 6. Primary equations and verification boundary

I opened the following original passages. No priority conclusion follows.

* [1, Condition 1 pp.2–3](https://arxiv.org/pdf/0705.3193), [4, (22) and next paragraph](https://arxiv.org/pdf/1002.4689#page=6) require semiclassical self-consistency and a state in that geometry; [13, (83) and following](https://arxiv.org/pdf/2003.01815#page=28) uses absolute convergence. Only the integral requirement is ensured here. [6, II.A–C (3)–(5), Theorem 1](https://arxiv.org/pdf/1507.00297#page=3) uses a causally isolated transported tube, geometric null convergence, finite adapted curvature and transverse bounds through third derivatives, a free massless minimally coupled Hadamard field there and uniform negative convergence. Null convergence already fails. [5, (2.3),(3.1), Theorems 1–2](https://arxiv.org/pdf/2106.09037#page=4) tests geometric convergence; the original cut lacks base completeness, the full pulse lacks an upper exponent bound but fits the complete-base lower-bound alternative.
* [3, (3),(28)–(35),(37)–(40), §V](https://arxiv.org/pdf/0910.5925#page=7) gives mixed/covariant weights $-4,-2$, $\bar H=-H^{(3)},\bar I=H^{(1)}$, scalar $\gamma=-2\beta=1/(2880\pi^2)$, Hessian removed **after** integration. In their null convention the mixed derivative of the Gaussian vanishes at $u=0$; the quartic coefficient $4ab_0/r_0^2$ and sign reversal at $v=0,r_0$ defeat the proposed shortcut. [17, Definitions 1.1–2, (1)–(3), Lemmas 2.1–4](https://arxiv.org/pdf/0806.0803#page=3) transports the conformal scalar equation, propagator and microlocal spectrum. GH, orientation and causal convexity permit restriction; volume weight four gives smearing weight three and kernel weight minus one per argument. No finite subtraction is selected.
* [9, (2.2) n.2, (2.3)–(2.11),(2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232#page=7) uses positive signature and positive sphere curvature, minus Euler and the two vector prescriptions; sphere equator to closed de Sitter, not the cut. [8, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187#page=5) has $+12\alpha$ in its trace variation; [2, (2.8)–(2.9)](https://arxiv.org/pdf/gr-qc/9602052#page=10) prints $B=H^{(1)}$ and free local coefficients. Its §I.C (1.10)–(1.12), Table I treats reduced, long-wavelength, incoming-data-dependent transverse smearing, not our exact line.
* [10, p.3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), [14, p.3314 (26)–(29)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7), [15, p.1958 (33)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=6): quantum origin does not itself impose perturbative constraints; retained-order flat vacuum removes the extra modes; the closed branch shifts an existing cosmological constant. [11, §3.1 (3.6)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002#page=13) substitutes lower-order radiation equations away from turns. [12, (3),(5)–(10)](https://arxiv.org/pdf/0708.0411#page=2) uses opposite fluid signature, positive derivative and FLRW effective focusing, not $X$ alone; $-bH^{(3)}$ remains on the right.
* [30, §2.1 (2.9),(2.11),(2.16),(2.18)](https://arxiv.org/pdf/1702.05915#page=5) gives two-upper-index forms, not inequalities already applied to $P_E$. [31, §4 (33)–(35)](https://arxiv.org/pdf/0812.4944#page=6) gives the linear Siklos identification used above. **Unchecked**: [7], [18–20] APS PDFs returned 401; [21] ScienceDirect PDF request returned non-PDF data. Recover actual equations before any historical inference.

**Static audit.** At [full](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-full) and [mirror](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs/anec-wgh-mirror) all 18 public files matched original exports by SHA-256. Each seven-input map matched both receipt and checksum list. Both modes bind the following exact inputs:

| MasterConjecture target; plain/paranoid | Challenge SHA-256 | Main SHA-256 |
|---|---|---|
| wgh_full 139/140 | `7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242` | `af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907` |
| wgh_mirror 374/376 | `080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5` | `b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b` |

All four first-260-line LF prefixes hash to `357e4f6174c61a2bac03230f3518c16fefac4bec4758a5049d3f8cd6c6eef922`. Challenge 19–64 agrees on connection, contractions and signs; 104–134 requires all-real affine evolution, nonzero null tangent and no future timelike AC join. Lines 158–191,199–221 require Lorentz congruence, timelike time differential, smooth symmetric conserved total and residual, all field components, global conformal representation without surjectivity, **every** null direction and **total** integrability. Lines 228–260 quantify nonzero real eigenpairs and both bounded-clock endpoint implications for locally AC causal curves with positive clock speed a.e. Lines 271–273 negate the universal implication per triple; `sorry` is the specification, not Main. No FRW or radiation restriction. Full Main 4509–4572 and mirror 4435–4519 assemble the stated signs, rescaling, chart, integrability and negativity. Mirror 1131–43,2126–34,2614–33,2740,2952–59 confirm profile, guard and aperture.

Both use `leanprover/lean4:v4.35.0`, Challenge → Main, only the named target, nanoda enabled, permitted `Classical.choice`, `Quot.sound`, `propext`. All four unsigned records report accepted/0 with nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. I matched both resolved nine-pin lists and the public repository commit metadata for **each** revision:

    mathlib          56a005855ea17e0b0958f73ec801ae140b0a1679
    plausible        dfa4f38190d07c37e315953e08b90fe2d95b3c24
    LeanSearchClient d6b4c7be5be75ec4917c873ac50c756dc1436372
    importGraph      a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93
    proofwidgets     df72b022e558978a1c50264cfc4d7fec86fa8e04
    aesop            4a174c490d8707121c4a9290800489f105d85e07
    Qq               dce0ad79c486cb1fb504af04f953c3466b0c6db8
    batteries        66e469188fe07963e5cf666c7d4433f45b8131c5
    Cli              c24fe6078c630e89b489bffe59b3e20ac30d12c8

Preserve the Mathlib `inputRev=v4.35.0` versus Lake hash warning: resolved revision equals export HEAD. I checked public snapshot bytes and UTC committer times: December 12 full finishes 04:21:19/04:27:10 → 05:42:53 `09bb91e` v1 `07679616` → 09:11:40 `8c403a4` statement backfill → 19:14:16 `fdf8f32` v2 `26d03a1e` → 13th mirror finishes 05:59:13/06:07:11 → 07:27:40 `e867c76` statement export → 28th 10:24:13 `1fa871d` v3 `e71d079a` → 29th 01:27:46 `b61cee2` v4 `9ec42c65` → this v5. Report SHA prefixes 1–3 `74a801ef,2bbf7634,719afd3b` concern v1, not v2; 4–5 `1d4f26e3,fc39f1ee` concern v3; [27–28] `7ee6c0d7,962f8d40` concern v4. None approves v5. Historical environments, raw logs, intermediate attempts and exact checker builds are **internal-only, not replayable from the exports**. Require isolated independent clean comparisons in both modes for both locks, recording resolved pins, checker builds, outputs and exit codes. No proof job run here.

## 7. New objections and individual dispositions

* **R11v5C1 — scope, §§7.4, 7.6 table and 7.6.2.** At $a=0$, $m=0$: the literal undivided $m$-weighted derivative inequalities are automatic, while the $m$-normalized frame is undefined. State explicitly that the open everywhere-IV question under those inequalities is just the amplitude question. Use $|b|$ or $\max(m,|b|)$ and a regular frame for a nonvacuous slow-variation question. Restrict $g=mg_1$ in the notation table to $a\ne0$. No change to the eigenvalue obstruction.
* **R11v5C2 — proof clarity, §7.6.1 full radius.** Explain the $3\cdot168$ Hessian cost: the last connection term is a contraction, not a single product. The deformed jets remain $y$ independent. For $xx$ one of the two $w_xR_x$ products cancels, leaving three products; $yy$ has three, $su$ cancels the cross terms and off-metric entries have at most two. Alternatively exploit the strict half-size jet bound. Label $\partial_{C_x} Z_J$ explicitly as a divided-axis, zero-amplitude identity, not a finite-amplitude one.
* **R11v5C3 — transfer, abstract/§§2,7.7.** Keep “outside our theorem” tied to the **negative-$a$ §2 theorem**, not to the paper: the unshifted scalar pair falls inside analytical §7.6.1. Keep the sheet-only statement tied to **the §4 graphs**; the tilted recut above defeats any broader claim. These are clarifications, not objections to either root.

| Request | Disposition for the digest above |
|---|---|
| R1 / R11c / v3P5 | Inputs, definitions and snapshot order checked §6; independent replay and full history open. |
| R2 / R11a / S02.6 | Abstract, trace, finite shifts, scales and counts checked §2; see C3. |
| R3 / S02.2 | Negative joint result on the three small constructions, not a general answer; C1. |
| R4 / R11b / S02a / .1 / .4 | Proper image, width, extension failure, finite reach and sheet checked §3. No general inextendible witness; recut qualification C3. |
| R5 / A02-P1 / S01d / S01.2 | Residual terminology, separate equations, edge and global tests §§3–4. Quantum realization unknown. |
| R6 | Decline sphere test here; no hemisphere. |
| R7 / S08d / S08.3 / S10a | Keep as technical support for Track B: dropping homogeneity differs from changing flat spatial curvature. No parallel FRW classification. |
| R8 | **Open**: require an actual human QFT-on-curved-spacetime specialist on subtraction, states, validity, fluctuations and priority. |
| R9 / S10c | Mathematical model theorem, no propulsion or validated pipeline claim; stationary work separate. |
| S02b / .3 | Geometric positive mass and reduction of order checked, not massive quantum matter. |
| S02c / .5 / A02-N1 | Fixed-generator extrema proved, diagnostic samples separate, §2. |
| S02d / S02d.1 / R11-S02d.1 / .7 | Analytic boundary, mirror, two-null alternative and both axes separated §§2–4; IV and large-cap GH questions remain. |
| R11v3C1 | Conditional composition repaired; old boxes and sums remain unchecked, not needed for the new construction. |
| R11v3C2 | Finite factor differs on either side of three; asymptotic only. |
| R11v3C3 | $d$ dimensionless fixed; C1 qualification on $m$. |
| R11v3C4 | §8.1 versions, assertions, silent output and transverse-only check explicit. Static review, not execution. |
| R11v3P1 | Trace, state candidate and gravitational compensation distinguished; Maxwell transformation and chosen subtraction not derived. |
| R11v3P2 | Signed observer sample and relative failure checked, no validity inference. |
| R11v3P3 | Analytical mirror pressure, DEC, SEC, extension and derivative limits checked separately. |
| R11v3P4 | Citation numbering repaired; five unavailable originals still open. |
| R11v3P6 | Matched connected tail, positive displacement, product qualification and original-profile split checked. |
| R11v3E1 / R24v4E1 | A02g.4–6 field sign, cubic, offset uniqueness and fixed-law restriction checked §2. |
| R11v4C1 | Single timelike observer now proved, no free-fall assumption. |
| R11v4C2 | Final transverse coefficient precedes a new valid componentwise bound; C2 above. |
| R11v4C3 | Doubled cutoff versus export and independent dilation/boost checked §4. |
| R11v4P1 | Observer and both incident/length normalizations checked §§2–3. |
| R11v4P2 | Compensated vector control removes the sign transition at fixed net law. |
| R11v4P3 | Exceptional cancellation and later timelike escape checked §4, no global maximality inference. |
| R11v4E1 | A02e.3–12 transfer passes as new analysis, not old decimal witnesses or comparator conclusions. |
| R11v4E2 | A16g–k signs, endpoint rigidity, DEC cutoff and recut obstruction checked §4; C1. |
| S10b,d,e / S08e / S08.8 | Physical table, terms, scales and numbered citations addressed subject to C1–3. S10.1–10 respectively: R3, R7, R9, R1, S12/R8, R2, S10d, S10e, S11, S10c. |
| S11a / a.1 | Open originals [7,18–21], §6. |
| S11b.1 / .2 / .3 | Perturbative constraints, Jordan effective focusing and closed continuation compared individually §6. |
| S12a | Correctness lane only; require separate same-digest physical review and independently run calculation. |
| S12b | Tensor derivations §§2–4, exact and numerical checks below and static order §6. Not Lean replay. |
| S12c | Individual dispositions here, no human or sibling sign-off. R10, R12–19 and unrelated draft letters are not A02 decisions. |

## Appendix. Independent runnable calculation

I ran the following as one JavaScript input in isolated Bun 1.5.0 eval. Equivalent command with Bun installed: `bun -` with this block on stdin (the shell launcher was unavailable here; execution used the embedded runtime). No files, libraries, manuscript code or proof scripts. First two blocks: null basis $\eta_{su}=-1$, four dimensions; signed integer polynomial comparisons. The three-value grids suffice for the displayed identities by degree at most two in **each** variable; the tail sample checks fifth differences and exceptional cancellation, not a global existence proof. Then binary64 bisection and midpoint quadrature, no interval guarantees. I used the direct Ricci row, dropping only the integrated affine Hessian. Cancellation limits precision near the zero.

After counts and recut $(t,H(t))$, optimizer rows are $F_*,\varepsilon_*,\inf\mathcal F,\mathcal I,\mathcal K$ and the one-species observer sample. Next rows are total, $\mathcal K$, sums for $-18,+12$ and field for $-18$, at $10^{-5},.0008$, then offset, then $d=7$. Last diagnostics: equal-case dilation, third derivative, leading component and Planck contraction and species threshold; coefficient bound, prefactor, quadratic majorant, $M_*,\tau_J$; tilted slope, panels, average.

```js
function eq(x,y){if(!Number.isSafeInteger(x)||x!==y)throw Error(x+' != '+y)}
// Mixed polynomial at b<0. Grid suffices by separate degrees <=2.
const R=[-1,0,1]; let nr=0,nc=0;
for(const t of R)for(const x of R)for(const j of R)for(const k of R){
 const y=x+j,z=x+k,S=t+x+y+z,D=t*t+x*x+y*y+z*z,h=j+k,u=t-3*x-h;
 const p=w=>12*w-6*S-12*w*w+8*w*S-3*S*S+6*D;
 eq(p(x)-p(t),4*(x-t)*(3-t+3*x+2*h));
 eq(p(t),6*u-u*u+2*(j*j+k*k+(j-k)**2));
 eq(p(t)+p(x),2*(9+3*(j-k)**2+(u-3-h)*(u+3+h+4*x)));nr++;
}
// IV. All spectral coordinates here are doubled; p is 48 P.
for(const r of [-1,1])for(const m of R)for(const n of R)for(const w of R){
 const a=m+n-3*r,S=2*a+m+n,D=2*(a*a-w*w)+m*m+n*n;
 const p=z=>24*z-12*S+r*(12*z*z-8*S*z+3*S*S-6*D);
 const g=p(a)-12*r*w*w;
 eq(24+r*(24*a-8*S),0);eq(g,-3*r*(12+(m-n)**2));
 for(const i of [m,n])eq(p(i)-g,12*r*((i-a)**2+w*w));nc++;
}
console.log('Euler interpolation',nr,nc);
// Axial tail: w_uu=D, w_su=E, w_u=p, w_s=W, l=w_xx. W(0) arbitrary.
let cases=0;
for(const D of [-4,-2])for(const F of [2,6])for(const a of [-1,1])
for(const b of [-3,-1,1,3])for(const A of [-3,2])for(const B of [-5,4]){
 let col=[];
 for(let u=-3;u<=3;u++){
  const p=D*u+A,E=F*u+B,W=F*u*u/2+B*u+7,l=9-5*u;
  const C=l-2*E-2*W*p,Cu=-5-2*F-2*E*p-2*W*D,Cuu=-2*F*p-4*E*D;
  const rr=-6*C,ru=-6*(Cu-2*p*C),ruu=-6*(Cuu-4*p*Cu+(4*p*p-2*D)*C);
  const uu=2*(p*p-D),su=l-4*E-2*W*p;
  // 6 times polynomial part of exp(2w) X_uu/2, Hessian retained.
  const v=a*(ruu-2*p*ru-rr*uu)+b*(-2*rr*uu-6*su*uu);
  if(b===3*a)eq(v,6*a*(4*D*E-10*F*p+6*(-5*p-D*l)));
  col.push(v);
 }
 for(let i=0;i<5;i++)col=col.slice(1).map((v,j)=>v-col[j]);
 for(const v of col)eq(v,1440*(3*a-b)*F*D**3);cases++;
}
console.log('tail parameter rows',cases);
// Width of recut, positive endpoint at base times t.
for(const t of [0,1,10,100]){
 let l=0,h=1; const L=Math.LN2;
 for(let i=0;i<55;i++){
  let r=(l+h)/2,Z=1-r*r;
  if(4*r*(t+r)<Z*(L*Z+r*r))l=r;else h=r;
 }
 console.log(t,((L+l*l/(1-l*l))**2/(2*(t+l))).toPrecision(11));
}
function geom(d,F){
 const a=(1/8+d/6)*F*F,A=F+2*a,B=F+4*a,U=Math.exp(-2*(F+a));
 return {A,B,U,R:-6*U*(B+A*A),J:B+2*A*A};
}
function obs(d,mu,s){
 const h=1/(1-s*s),p=-2*s*h*h,l=-2*(1+3*s*s)*h**3;
 const {A,B,U,R,J}=geom(d,mu*Math.exp(-h)),C=B-A*A;
 const g=-2*(C*p*p+A*l),t=-2*C*p;
 return [U*g,U*R*g,U*(U*(t*t-2*J*g)-2*R*g/3),U*(g+J)];
}
function line(d,mu){
 const N=4096;let I=0,W=0,E=0;
 for(let i=0;i<N;i++){
  let [a,b,c]=obs(d,mu,(i+.5)/N);
  I+=2*a/N;W+=2*b/N;E+=2*c/N;
 }
 return [I,W/I,I+(1-9*d/31)*W/3,I+(1+6*d/31)*W/3,-3*d/31*W-d*E];
}
function bis(l,h,above){for(let i=0;i<51;i++){let x=(l+h)/2;if(above(x))h=x;else l=x}return l}
function print(...a){console.log(a.map(x=>x.toPrecision(7)).join(' '))}
for(const d of [1,31/9]){
 const f=bis(0,.002,z=>{const {R,U,B,J}=geom(d,z);return Math.max(-R,d*U*Math.max(3*B,J))>.01});
 const a=f*Math.E/2;print(f,a,1+geom(d,f).R/3,...line(d,a).slice(0,2),obs(d,1.9*a,.9)[3]*(d===1?360:20)*Math.PI);
}
const d=31/6-.0001;
for(const m of [.00001,.0008])print(...line(d,m));
print(bis(-4,0,z=>line(d,.0008*Math.exp(z))[2]>0));
print(...line(7,.0001));
const D0=1e-47/Math.acosh(2),f3=25/16*(16/9)**3*Math.exp(-4/3),css=-2*1e-65*f3/D0**2;
print(D0,f3,css,4*360*Math.PI*css,360*Math.PI/D0**2);
let NN=1;for(let i=0;i<6;i++)NN*=20*i+2;
print(NN,6.5+3*10065+6.5*10027.25,NN*128*1e5,40+Math.exp(2)*6700,1/(32*(48+2*10027.25)));
for(const v of [0,.1,-.1])for(const n of [1000,2000]){let I=0;
 for(let i=0;i<n;i++){
  const s=(2*i+1)/n-1,z=1/(1-s*s),F=.002264616961*Math.exp(v*s-z);
  const {U,A}=geom(1,F);I-=4*U*(A*(v-2*s*z*z))**2/n;
 }
 console.log(v,n,I.toPrecision(8));}
```

Observed:

```text
Euler interpolation 81 54
tail parameter rows 128
0 0.97583803667
1 0.22299584129
10 0.024001883331
100 0.0024022442560
0.001666212 0.002264617 0.9966667 -0.000004199886 5.997339 -74.87368
0.0009670018 0.001314292 0.9980626 -0.000001415242 6.001467 -2.414207
-8.191766e-11 6.000027 -4.382867e-15 -4.095866e-10 -1.447184e-9
-5.243989e-7 6.002186 1.605561e-10 -0.000002622738 -0.000009264207
-1.837543
-8.192147e-9 6.000446 8.721928e-9 -4.677738e-8 -1.960875e-7
7.593257e-48 2.314159 -8.027252e+29 -3.631443e+33 1.961535e+97
9.583137e+8 95378.63 1.226641e+16 49546.68 0.000001554533
0 1000 -0.0000041998862
0 2000 -0.0000041998862
0.1 1000 -0.0000042248595
0.1 2000 -0.0000042248595
-0.1 1000 -0.0000042248595
-0.1 2000 -0.0000042248595
```
