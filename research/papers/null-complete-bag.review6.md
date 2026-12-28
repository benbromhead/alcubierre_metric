<!-- review: physics 6b1f88e012c20ae3128ea559bc3e0ce48549ada6974db2e910b7211b28cdb50b -->
# R22 · Physical relevance review, cycle 3

## Abstract

**Independent agent review · minor revision; hold submission.** I rehashed [A07i.4 v3](null-complete-bag.md) as SHA-256 `6b1f88e012c20ae3128ea559bc3e0ce48549ada6974db2e910b7211b28cdb50b`. For $\alpha<0$, $r=\beta/|\alpha|\ge1$ on the unrestricted chart with conformal image $\sigma>-1$, the geometric result survives. **I independently obtain shifted NEC everywhere, including the actual switch**, and $C>B>M>0$ on each branch. In the stated $0\le\kappa\le r$ prescription the crossing integrals of the Einstein-side effective total and the field term separately are negative; the conditional matter sum has a positive integral but negative neck density. These split tests are analytical, not in the formal conclusion. The residual has no demonstrated matter realization. At the $3L/2$ de Sitter neck the amplitude tests give $10.7066\ldots,16.02r$, the relative normal Hessian $10.7369\ldots r$, and the residual null multiplier reaches $-578/225-64r/9$. Neither small nor slow. The WEC construction uses an existential threshold $0<\epsilon_0\le1/50000$, not a certified endpoint choice. This is neither peer review nor a clean replay.

## 1. Dispositions on this digest

| Request | Recheck of v3 |
|---|---|
| R22M1 | Met, abstract and §§1–3. Proper open image, sphere vs slice radius, units, cap threshold and derivative variables now explicit. |
| R22M2 | Met, §4. Orientation reversal, constant-invariant lines, absolute crossing factor and formal affine rescaling check. |
| R22M3 | Met on the conservative route, §5.3. Off-neck DEC failure through 8 is rigorous; no transfer of a sufficient bound at 9 for a potentially smaller cap threshold. |
| R22M4 | Partial, §6. Exact final public inputs verified; ordered development, builds, replay and specialist gates remain. |
| R22P1 | Met, abstract and §5.1. Opposite signs for the two totals, now also a separate negative field integral; see §3 below. |
| R22P2 | Met conditionally, §§5.1–2. Weight, signs and both retunings check. Scalar transport is not a realization of the entire right-hand side. |
| R22P3 | Met, §5.4. Planck counts, scale failure, relative divergences and algebraic minima check. |
| R22P4 | Met, §5.3. No positive floor; finite on-shell canonical scalar obstruction only. |
| R22P5 | Met, §§1–4. Not the planar extension. Stronger completeness and extension claims use additional arguments. |
| R22P6 | Requested wall precedent, units and notation met. New field-only comparison warrants the specific addition below. |
| R22P7 | Partial, §6. Public access now established. This is one physical role only; historical verification is not reproducible as such. |
| R22v2M1 | Met, §5.3. Both endpoint-polynomial tests **and** continuous switch verified, not inferred from a mean. |
| R22v2P1 | Met. The scaled intercept and slope in (11) are negative. The prior physics uncertainty on NEC is resolved analytically on v3 only. |
| R22v2M2 | Met. Bernstein coordinate, degree and indices, Taylor index and margin distinct from speed, tangents and curvature entries. |
| R22v2P2 | Met, §§1, 3, 5.4. Projecting vector, affine tangent and finite-action derivative distinguished. |
| R22v2M3 | Open release conditions as M4/P7; preserve earlier version-specific findings. |

**R22v3P1 — minor, §§5.2, 6.** Compare the new field-only claim directly with Urban–Olum [7, §III, (37)–(42)]. They already obtain negative anomalous ANEC for a conformally transported vacuum, to leading nontrivial order in a localized Gaussian deformation. Their bounded compact deformation (5)–(7) belongs to the *other*, excited-state construction. Their Gaussian is not compactly supported either. What is distinctive here is the uniform exact sign for the specified cap and coefficient interval alongside residual WEC and the opposite shifted sign, not the possibility of a negative vacuum integral. The draft's local-law use is sound; this is a comparison request, not a refutation.

**R22v3P2 — scope clarification, §5.4.** [3, (1)] prints strict $>0$; `MC` uses $\ge0$. Mention the difference for zero lines. It affects neither a strictly negative crossing nor the absence of an established self-consistent semiclassical system. Do not infer null genericity here: one can keep an entire null line at fixed large $\sigma$ in the flat exterior.

| Symbol | Meaning in this report |
|---|---|
| $A,r,L$ | $-\alpha>0$, $\beta/A$, $\sqrt{A/8}$ |
| $G,Q,D$ | Einstein-side effective total, prescribed local term (1), residual $G-Q$, all in curvature units |
| $a_q,\kappa,Q_q,\mathcal T,\mathcal T_0$ | assigned field box coefficient, $a_q/A$, field term, $D+Q_q$, and this sum evaluated at $\kappa=0$ on the same metric |
| $\ell_P,\alpha_0,n_0,n_D,n_1$ | Planck length, finite action coefficient, real scalar, Dirac and vector counts |
| $X,T,\sigma,\Omega,W$ | Minkowski position, time, squared norm, $L\exp W$, dimensionless log factor |
| $s,n,a_*,\lambda,k,\ell$ | Minkowski line parameter and tangent, $\eta(X_0,n)$, physical affine parameter and tangent, formal affine parameter |
| $x,Z,V,z,u,e$ | normal distance in $L$ units, dimensionless radius, $Z_x$, radius argument, potential (3), its branch parameter $\epsilon$ or zero |
| $z_0,z_c,w,b,S,\theta,l$ | $3/2,43/2,z-z_0,z_c-z$, exponential profile, smooth step, $S'/S$ before cutoff |
| $\chi_i,Y,\mathcal R,J_R,K_R$ | $z^iu^{(i)}$, $u-\chi_1/2$, $L^2 R$, $z^3\mathcal R'$, $z^4\mathcal R''$ (primes in $z$) |
| $m_x,m_\parallel,h_x,h_\parallel$ | normal and slice mixed Ricci entries times $L^2$, then mixed scalar Hessian entries times $L^4$ |
| $E,p,N,\Pi,\Phi_N,\Phi_E,\mathcal N_0$ | residual density, normal pressure and sum in $L^2$ units; $z^4$ times pressure, sum and density; similarly scaled sum for $\mathcal T_0$ |
| $v,\mu,M,B,C$ | $\sqrt{1-u}$, positive layer measure, its mass, scalar and field-comparison moments |
| $f,F,f_g$ | scalar factor, residual algebraic null multiplier, shifted gravitational action derivative |

## 2. Reduction and the full pointwise test

For the spacelike-normal foliation the cross connections are $-Vg_{ij}/(L^2 Z)$ and $V\delta^i_j/Z$. The unit Lorentzian fiber has sectional curvature $+1$. Hence the two sectional curvatures in $L$ units are $-Z_{xx}/Z=u'/(2z)$ and $(1-V^2)/z^2=u/z^2$. Counting normal and slice planes gives
$$
2z^2(m_x,m_\parallel)=(3\chi_1,4u+\chi_1),\quad z^2\mathcal R=6u+3\chi_1,
\quad J_R=3(\chi_2+\chi_1-4u),\quad K_R=3(\chi_3-6\chi_1+12u).
$$
The two scaled Hessians $z^4(h_x,h_\parallel)$ are $((1-u)K_R-\chi_1J_R/2,(1-u)J_R)$. There is no extra timelike sign in a **mixed** entry. Subtracting slice from normal in (1) cancels isotropic terms and gives
$$
\Phi_N=(\chi_1-2u)[z^2+8z^2\mathcal R/3-16ru]
 -\tfrac83[(1-u)(K_R-J_R)-\chi_1J_R/2].
$$
Independently the normal entry gives $\Pi=-3uz^2+8(1-u)J_R+24(r-1)u^2+6\chi_1^2$. Differentiating with $z\chi_i'=i\chi_i+\chi_{i+1}$ yields $3\Phi_N=4\Pi-z\Pi'$, $\Phi_E=\Phi_N-\Pi$. Multiply by $V$ for conservation through the turn; never divide there. At polynomial parameter zero the displayed projection expands to (13); equivalently the terms proportional to $S^i$ in $b^4\Pi$ acquire the operator $(4b^2-4zb-iz b^2l+zb^2\partial_b)/3$ of (12), with $\partial_b z=-1$. This evaluates $\mathcal T_0$ without changing the physical ratio or metric.

The direct cap formula $W_\sigma=-1/(1+\sigma)$ gives $\mathrm{Ric}=3\epsilon g/L^2$, $H^{(1)}=0$, $D=-3\epsilon(1-8r\epsilon)g/L^2$ including the cone. For $\sigma>0$ the incoming match lies on the descending exact quadratic part; $u<1$ away from the turn on the interpolated layers. The simple slope $-801/400$ gives finite turning coordinate and $V_\zeta>0$. Both potentials coincide near the turn; at the outer cutoff $V=1$ and the flat exponential tail gives smooth constant $W$. No surface stress.

**Off-step.** I reconstructed the polynomials from the projection above, not the printed $P_i$ or any stored certificate. Section 7 gives my runnable calculation. All eight shifted comparisons at their actual degrees have strictly positive controls after subdivision. On $[2,3]$ this checks the **unswitched** margin $4z^5 S$ only. The tail interpolates in $e$ because the pure quadratic contribution to the null test vanishes and the remaining linear coefficient is affine. At the cutoff use the pure profile directly. The sixteen residual comparisons also pass. For the residual one must first subtract $\Phi_E[ez^2]=3ez^4(1-8er)$, with *negative* $r$-slope when $e>0$. The remaining slopes after dividing by $S$ are $16(2-zl)(ez^2+S)$ for the sum and $-16ez^2(1+zl)+8S(1-2zl)$ for density. At $e=0$ on the switch, $\Phi_N,\Phi_E\ge S$ at $r=1$, and $Y,u-2zu'>0$. These strict signs persist uniformly for some positive $e$ interval by compactness and smoothness of the jet. The actual slopes $32uY,8u(u-2zu')$ then suffice. This argument does not choose the upper endpoint for residual WEC.

**Actual switch.** On $0<t_s=z-2\le1/2$ write $g_s=\theta(1-\theta)$ and $p_s=t_s^{-2}+(1-t_s)^{-2}$. Then $\theta'=g_sp_s$, $g_s'=(1-2\theta)g_sp_s$, $-2t_s^{-3}\le p_s'\le0$ and $p_s''=6[t_s^{-4}+(1-t_s)^{-4}]$. Differentiating again gives the third derivative divided by $g_s$ as $p_s''+3(1-2\theta)p_sp_s'+(1-6g_s)p_s^3$. The middle term is nonpositive, and $-1/2\le1-6g_s\le1$. Thus one can take the **larger** of $p_s''+p_s^3$ and $6p_st_s^{-3}+p_s^3/2$, not their sum. Likewise the second derivative costs at most $g_s\max(2t_s^{-3},p_s^2)$. Reflection covers the other half; endpoint jets vanish.

On the first quarter $g_s\le\exp(4/3-1/t_s)$; maximize $y^j\exp(-y)$ at $y=j$ for $j=4,5,6$ and minorize the exponential in the denominator by Taylor degree 12. On the remaining four cells I used decreasing powers at the left and $U/(1+U)^2$ at the right with $U$ the degree-12 lower bound for $\exp(1/t_s-1/(1-t_s))$; the rational function decreases above one. This gives all five bounds in §7, including the narrow $749.946659<750$ check. Consequently $(4,32,850)$ works for the first three derivatives everywhere.

The four increments from $ez^2\theta$ divided by $ez^5$ cost at most $(1/8,5/4,81/4,952)$ by the product rule; for the last use $6\cdot4/z^2+6\cdot32/z+850$. Since $z^i e^{-2w}$ decreases here for $i\le3$, the entire jet segment has absolute entries below $(0.4,2,8,32)$ as checked below. In (13) the absolute $u$ partial is bounded by $192(0.4)+72(2)+8(8)+8(32)+146<700$; the $\chi_1$ partial by $72(0.4)+24(2)+4(8)+65<180$; the other two by $8(1-u)+4|\chi_1|\le16$ and $8(1-u)\le8$. The loss is at most $8252.5ez^5\le0.16505z^5$. But $S>1/22$ by the exponential upper bound in §7. This leaves **more than $0.01676z^5$** in $\mathcal N_0$ on the switch, not just at its endpoints. Slice invariance makes each null test proportional to the squared normal component; on the cap and flat end it vanishes. Since $G_{kk}\le0$ by the sign lemma and $\mathcal T=(1+\kappa)\mathcal T_0-\kappa G$, shifted NEC holds for all $\kappa\ge0$ on the chosen witness.

| Global tensor test | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ | no | no | no | no |
| $Q$ | no | no | no | no |
| $D$ | yes | yes | no for $1\le r\le8$; undetermined here above 8 | no |
| $Q_q$, $0\le\kappa\le r$ | no | no | no | no |
| $\mathcal T$, $\kappa\ge0$ | yes | no | no | no |
| finite term $Q-Q_q$, $\kappa\ge0$ | no | no | no | no |

At the neck $Q_{kk}\le G_{kk}<0$ on the crossing. For a null vector with physical unit normal component in $L^2z_0^4$ units, $Q_q$ gives $(2039221853/128000000)\kappa-32rY<0$, since $Y>5/2$. The finite term gives $-(2039221853/128000000)(1+\kappa)$. Every other listed condition implies NEC by a limiting null test. The scaled $\mathcal T_0$ null sum and density are $598141853/128000000$ and $-2395148947/128000000$, respectively. Subtracting the scaled $G$ density $-14427/3200$ from the latter yields the negative slope in (11). On the cap $\mathcal T=G$ has negative trace-reversed timelike contraction. Neither density nor SEC decides NEC.

For $D$ the principal pressures are $p,-E,-E$, so given WEC one needs $2E-N\ge0$ for DEC and $2E-N\le0$ for SEC. Near the outgoing cutoff both scaled sum and density lead with $8z^3S/b^6$ and their ratio tends to one, violating SEC. At outgoing $z=9/4$, §7 evaluates the exact jets, $c_0<-54,c_1<225$ at 8 in §5.3, and $S<16/67$; hence $(2\Phi_E-\Phi_N)/S<-54+225(16/67)<0$. Its $r$-slope before division is $-16S^2(1+zl)>0$. This excludes DEC down to 1, even above the neck-only exclusion. It is not a classification for larger $r$.

## 3. Which sign is physical?

Use $d\lambda=L\exp(2W)ds$, $d\sigma=2a_*ds$. The conformal null projection is $-8a_*^2(W_{\sigma\sigma}-W_\sigma^2)=-2a_*^2Y/\sigma^2$ on the layers for tangent $n$. Changing to increasing $z$ on **each** branch uses $|d\zeta|=dz/(zv)$, not signed cancellation. Set $d\mu=Y\,dz/(z^3v)$ and $M,B,C$ its moments with weights $1,-AR/3,16u/z^2$. The turn is integrable. Along the affine line $H^{(1)}_{kk}=2\ddot R-2RG_{kk}$; $\dot R$ vanishes at both constant-curvature ends and at the smooth turn. The difference of the quadratic Ricci entries factors into $G_{kk}$ times $(m_x/3-m_\parallel)/L^2=-2u/(L^2z^2)$. Thus in units $2|a_*|/L$, summing the following entries over the two branches gives the crossing integrals:

| Tensor | Per branch | Sign for $0\le\kappa\le r$ |
|---|---|---|
| $G$ | $-M$ | negative |
| $D$ | $B-M+rC$ | positive |
| $Q$ | $-B-rC$ | negative |
| $Q_q$ | $\kappa B-rC$ | negative |
| $Q-Q_q$ | $-(1+\kappa)B$ | negative |
| $\mathcal T$ | $(1+\kappa)B-M$ | positive |

All are zero on constant-$\sigma$ null lines. This compares contractions, not tensor norms. At fixed geometry and residual, allowing arbitrary finite reallocations would give two different crossing sign changes: $\kappa=\sum M/\sum B-1\in(-1,0)$ for the sum and $\kappa=r\sum C/\sum B>r$ for the field. Neither is in the stated prescription. Setting $a_q=0$ does **not** undo the shift.

**Rechecking the inequalities.** Integration of $d\mu=d(v/z^2)+(v+1/v)dz/z^3$ retains $v(z_c)/z_c^2$. For $0<w\le1/4$, $v^2\ge1-e^{-2w}\ge3w/2$ by concavity; then $v>3/5$ from $u\le e^{-1/2}+1/100$. These give the upper bound $0.758525136\ldots$ for $M$. In $-AR/3=8[(z d_S-2)S/z^2-e(4\theta+z\theta')]$ with $d_S=-l$, the first term is nonnegative. On that first quarter $(zd_S-2)/z^2\ge4/9$, $Y\ge5S/2$ and $1/v\ge2/(3\sqrt w)$. Apply these before using $S^2(z_0/z)^3\ge1-(21/5+2)w$, which may be negative. Its integral with $dw/\sqrt w$ is $29/60$. On the switch $Y=S(1+zd_S/2)-ez^3\theta'/2$ gives $z\,d\mu/dz<2$, and $\int\theta' dz=1$. Subtracting at most $8(4U_M+2)/50000$ using that upper bound $U_M$ gives $B>0.84784$, $B/M>1.1177$.

**Independent field-only check, (10).** Algebra gives $(C-B)/8=\int(4u+zu')Y\,dz/(z^5v)$. For $w\le1/4$, $4-zd_S>4-(7/4)(2.01)>12/25$. Use the preceding positive bounds on $Y,1/v$ before linearizing $S^2(z_0/z)^5$ from below by $1-(21/5+10/3)w$ (convex power and $S\ge1-2.1w$). Integration yields $>0.03921$. Until $w=9/20$ the remaining factor stays nonnegative. Further out, even with the step, its increment in $4u+zu'$ is $ez^2(6\theta+z\theta')\ge0$ and that in $Y$ is nonpositive. Given $Y\ge0$, the negative part of their product costs at most $z^2(d_SS)^2/2$. This uses $(zd_S-4)(1+zd_S/2)\le(zd_S)^2/2$ where $zd_S>4$. The maximum of $y^2e^{-y}$ on the positive axis is $4e^{-2}$, so $d_SS\le (20/19)(2+4(3/8)^2)e^{-2w}<(11/4)e^{-2w}$. The tail integral of $e^{-4w}$ is $e^{-9/5}/4<1/24$ since $T_6(9/5)>6$. With $z\ge39/20$, $v>3/5$ the loss is $<0.03542$. The exact rational estimates in §7 yield **$C-B>0.0304$ on each branch**, including the incoming switch. This signs the scalar case $\kappa=r$ as well as smaller nonnegative ratios. No quadrature and no fitted cap parameter.

## 4. Matter, prescription and scale limits

* In $(-+++)$ and the stated Ricci convention the traces are $-6\Box R$ and $E_4/2$ in conformal flatness, so $\mathrm{tr}\,Q=\alpha\Box R-\beta E_4/2$. Set $\hbar=c=1$, $\ell_P^2=G_{\rm N}$. Divide curvature stresses by $8\pi G_{\rm N}$ for physical stresses. Multiplying [1]'s conformal-vacuum coefficients by that same factor gives $a_q$ and $\beta$ as $\ell_P^2/(360\pi)$ times counts weighted $(1,6,12)$ and $(1,11,62)$. The sign of the third tensor follows from $H^{(3)}_{tt}=-3H^4$ here. Varying $+\alpha_0R^2/2$ contributes $+8\pi\ell_P^2\alpha_0H^{(1)}$ on the right, so $\alpha=a_q-48\pi\ell_P^2\alpha_0$. These coefficients have dimensions of area except for dimensionless $\alpha_0$. Continuous theorem parameters need not admit integer counts. [2] uses two Majoranas per Dirac; its vector box weight $-18$ lowers $a_q$ by $n_1\ell_P^2/(12\pi)$. Increase $\alpha_0$ by $n_1/(576\pi^2)$ to mimic that reduction in [1]; decrease it by that amount if switching from [1] to [2] at fixed $\alpha$.
* A **conditional scalar** comparison is well motivated. Restriction to a causally convex globally hyperbolic Minkowski domain respects the causal propagator. The identity conformal embedding preserves orientations. [6] transports $-\Box+R/6$ and the advanced/retarded solutions with weights one and three. The two-point kernel gains $1/(\Omega_1\Omega_2)$, so smearing including the new volume multiplies each old test by $\Omega^3$, preserving positivity; the commutator and microlocal condition transport. The missing pole is harmless for compact tests. [7]'s local law, with zero renormalized flat stress, $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$ and $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$, yields $a_q=\beta$ for real conformal scalars. This uses a specific renormalization. It does not produce the finite action, spinor or vector states, a backreaction stability argument or fluctuation control.
* A cross-check against the freedom in [2]: any **smooth, slice-invariant, traceless conserved difference** on $\sigma>0$ has tangential eigenvalue minus one third of its normal pressure, so that pressure times $Z^4$ is constant by normal conservation. Regularity at the origin where $Z\to0$ along a fixed spacelike direction rules out a nonzero constant. This is a conditional uniqueness check, not a construction of a state from a trace. Without these hypotheses one cannot drop state dependence.
* $D$ is a **residual**. Its flat exterior precludes a positive global density floor. For finitely many smooth on-shell minimally coupled canonical scalars with positive kinetic form and smooth joint potential, vanishing slice-null contractions would kill every tangential derivative: a positive sum of squares vanishes and the slice nulls span the fiber. Zero stress on the flat side then kills normal derivatives. The field equations demand critical constant data there, and the regular normal ODE with friction $3V/Z$ forces constant continuation across the finite join, contradicting nonzero layer stress. Smooth flat matching alone would not imply this without the equations. No general no-source result follows.
* The rank-one Schouten restriction holds: the isotropic coefficient is $u/(2L^2z^2)$ on the layers. Direct projection gives $f=1+AR/3$, $F=f-16ru/z^2$. The pure-profile derivative of $f$ has sign $z^2(d_S^2-2/b^3)-zd_S-4$: for $b\ge1$ use $4z^2-3z-4>0$, for $b<1$ use $d_S^2-2/b^3>d_S$ and $z>20$. The step adds $32e\theta+8ez\theta'\ge0$, and $(u/z^2)'=-2Y/z^3$. On the cap $f=1+32\epsilon$ and $F=f-16r\epsilon\ge-1$. Thus $\min f=-578/225$, $\min F=-578/225-64r/9$. After shifting, the action in Einstein normalization is $R+(A+a_q)R^2/6$ and $\min f_g=1-803(1+\kappa)/225$ for $\kappa\ge0$. All three return to one outside. Neither a global positive divisor nor an inference about the propagator or ghosts is justified.
* The neck has $\mathcal R=-803/600$, $m_x=-801/400$, $\mathcal R_x=0$, $h_x=114956761/64000000$. Therefore $|\alpha R|=803/75$, $|\beta R^x{}_x|=801r/50$, and $\max(A,\beta)|\nabla^2R(e_x,e_x)/R|=344870283r/32120000$ for the physical unit normal. The variation length is approximately $0.3052\sqrt A$. Both amplitude bounds $9/11$ fail, as do Hessian tolerances $0.1$ and $10^{-2}$. On the outgoing side $\mathcal R\sim-3S/(zb^2)$, $V\to1$: the relative normal gradient and Hessian diverge as $b^{-2}$ and $b^{-4}$ in $L$ units **before** the zero even as the absolute jets die. No finite global relative tolerance works. This witness does not resolve the small-and-slow question for other metrics.
* Pure scalars at $\alpha_0=0$ give $\alpha=\beta>0$, outside the wedge. Tuning $\alpha_0=n_0(1+1/r)/(17280\pi^2)$ gives $L^2/\ell_P^2=n_0/(2880\pi r)$. At the neck Planck ratios below unity require $n_0>19272\pi r/5$ for the scalar curvature and $n_0>28836\pi r/5$ for the normal Ricci eigenvalue. The stronger count at $31/9$ is at least 62408. Pure $-18$ vectors at zero counterterm give $A=n_1\ell_P^2/(20\pi)$, $r=31/9$, $L^2/\ell_P^2=n_1/(160\pi)$ and the corresponding minimum count 1007. Here $\kappa=-1$: $Q_q=Q$, $\mathcal T=G$ violate all four conditions and have negative crossing integrals; the finite term vanishes. The $+12$ zero-counterterm case instead has positive $\alpha$. These are local unity tests, not everywhere bounds, much less a guarantee of safe semiclassical scales. Neither large counts nor the large cap radius change the coefficient tests. At fixed $r$ the neck curvature scales as $A^{-1}$; this is not the regular perturbative branch of [9].

## 5. Domain, applications and current comparisons

The time part of the map in (2) has positive $t$ derivative and spatial derivative of norm below one. Thus $dt$ is timelike with the Minkowski time orientation. Absolute continuity survives on compact segments; integrating $dT>|d\mathbf x|$ a.e. gives strict timelike separation. There is no shortcut between points of a null line even in the ambient space. The conformal image is a proper open subset, not a proper map into Minkowski space. Each straight null line has $\sigma=\sigma_0+2a_*s$ and is complete in both orientations: either all $s$ at fixed invariant, or a half-line with divergent cost $\int (1+\sigma)^{-2}|d\sigma|$ at the pole and infinite constant-factor cost at the flat end. Scaling $n$ by $L\exp(2W_0)$ relative to the prescribed image velocity fixes the initial datum. The crossing in §4 runs to decreasing $T$; reversal changes no sign. Nonzero contractions have compact affine support. A cut at $\sigma=0$ would terminate a crossing at finite affine cost; the exact cap continues through that cone with WEC. The pole is different.

Both $T\pm\sqrt{1+|\mathbf x|^2}$ increase along future causal curves. This keeps every ambient causal diamond with interior endpoints inside and yields global hyperbolicity with inherited strong causality. Bounded future chart time precludes $T\to\infty$ since $|\mathbf x|\le T+O(1)$ would force $\tanh t\to1$. Finite $T$ gives a spatial limit by the speed bound, and monotonicity plus bounded time excludes both boundaries; reverse for the past. This checks Cauchy time independently of the formal predicate.

For general affine geodesics put $P=e^{2W}\dot X$. Constancy of $h=\eta(P,\dot X)$ and $\dot P=2hW_\sigma X$ give the first integral $\eta(P,X)^2-h\sigma e^{2W}$. Thus $|\dot\sigma|=O(1+\sigma)$ at the pole and $O(1+\sqrt\sigma)$ at positive infinity, excluding finite-parameter escape. Noncompact boosts still need control: on a compact invariant range the linear $(X,P)$ system has bounded coefficients, so both variables stay bounded on finite intervals and the ODE continues. This proves **spacetime** completeness analytically. A proper connected same-dimensional $C^2$ extension would have a boundary point reachable in a convex normal neighborhood from an interior point. The finite first exit contradicts uniqueness and continuation of the corresponding complete intrinsic geodesic. [8] applies even at $C^0$ by timelike completeness plus global hyperbolicity. Neither extension claim follows just from the null-data root.

**Overlap.** I checked current versions, not just the [v2 closeout](../../logs/045-review-null-complete-bag.md). [A02](small-curvature.md) `e71d079ad9bf49292cff4591a9a3e4c77be482ca9686ae36dd2401f300cea322` §§7.2–3, 8 already has analytical WEC/DEC on a restricted lens, [root](../proofs/anec-wgh-full/Challenge.lean) NEC, small amplitude and Cauchy time; finite-width affine nulls are incomplete. [R20 v5](cauchy-chart-counterexamples.md) `1593bded85dfae38154cf9ed55372237f258020cb141b57c61a96b68eed631b5` §2, [wedge root](../proofs/anec-m2gh-wedge/Challenge.lean), already has WEC and Cauchy time. Its planar fixed-normal null costs only $\int_{-\infty}^0 e^\tau d\tau$ to the past. Restoring the complete de Sitter fiber gives $\mathbb R^2\times S^2$, not this filled chart; even the neck scalar differs ($32/3$ vs $803/75$). The $3L/2$ slice radius here gives two-spheres of radius $(3L/2)\cosh\tau$, not a second asymptotic region or a global area floor.

[Track B v3](non-frw-anec-counterexamples.md) `14b99da49d2f16d2f930ef46df5891083a40611b07a1cf3e8b22d51b9fe0e967` §§5.1–2, 7.2 now subtracts the pure tail, retains $|a_*|$ and the zero lines in (24)–(25), limits DEC sufficiency and marks global shifted NEC pending. The older `56685ec5…` criticism is version-specific. This check is of **R22**, not an approval of R24's different replication or a change to its status. The gain is the single-chart all-null-data cell and cap-specific split comparison. There is no enlarged wedge, FRW classification, traversability or warp result, proof-method validation or disproof of [3].

## 6. Evidence, specification and release conditions

**Revision boundary.** Recomputed the [public v1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/papers/null-complete-bag.md) SHA-256 `726fe599f13f7e589e7a2f16f1f331262d0459a50c2c5b15234b04187e10fa07`, original checkout v2 `92c06febe012f0f0b0d47de0494b1af9d32c9a033bfc421cc7941460ebaa72f7` and local v3 above. I read and hashed [1st report](null-complete-bag.review.md) `3b28df6a82e77b3438f97e779c15b39f16b87b3591e409041c3dd07fe9addf4c`, [2nd](null-complete-bag.review2.md) `7cc2812d2f5dac3aa18b8c5b15d310224fc8a745ac675deb7f40d9002ffde00a`, [3rd](null-complete-bag.review3.md) `9aa7e71d466ae5f36adfb51d46d3d9f7003957683ddaf57f8b451f21bc9c4c2d`, [4th](null-complete-bag.review4.md) `8996a417f0cddb1d5e699db67d9c718f5d0abc4659e017a87a0e6c641a0e5508`. [045](../../logs/045-review-null-complete-bag.md) `2c5af308cd55f7b8048d72d9c8c2b2d9ed4cea3cd41f712b380a3ebc0464b793` and the [later pressure check](../../logs/20261228T080002Z.md#L115) `5aabd6f3…` document the coverage gap, not an earlier global physics endorsement.

**Formal meaning.** I compared the actual [Challenge](../proofs/anec-wedge-bag/Challenge.lean#L278) to [Main](../proofs/anec-wedge-bag/src/Main.lean#L64). Lines 19–64 fix curvature, Hessian and the signs of (1). Lines 103–134 require all-real affine motion, nowhere-zero null tangent and no absolutely continuous, a.e. future timelike connection. Lines 158–191 require smooth Lorentz congruence, timelike $dt$, all component equations, smooth symmetric conserved stress via law membership and integrability of the **total** contraction in `MC`. Lines 209–214 and 225–237 require one smooth positive pullback, not bijectivity, and conserved residual WEC on all causal vectors, not a dynamical matter model. Lines 243–265 define unused `A_gh`. Lines 270–272 require an all-real geodesic for every nonzero null initial vector; metric compatibility and uniqueness propagate nullness and nonvanishing, not another explicit `IsNull` clause. Lines 278–280 specify `∀ α β : ℝ, α < 0 → -α ≤ β → ¬ MC (T_anomW α β) A_complete`. The specification placeholder is not the proof.

Main 64–130 chooses $\min(\epsilon_0,1/(8r))$ and assembles the real profiles. The first 272 specification lines matched [BagBase](../proofs/anec-wedge-bag/src/Lemmas/BagBase.lean) exactly (radial Ricci 1353, WEC 1725). [BagK1](../proofs/anec-wedge-bag/src/Lemmas/BagK1.lean) 11–46, 1210, 1226, 1258, 1433, 1545 and [BagC1](../proofs/anec-wedge-bag/src/Lemmas/BagC1.lean#L645) 645–668 check the potential, compactness threshold and joins. `PhiY` is $Y$, not the comment's $z^2Y$; [pinned Mathlib](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L40) 40–41 and 147–148 give exactly the exponential glue and quotient used in the switch calculation. [BagGeo](../proofs/anec-wedge-bag/src/Lemmas/BagGeo.lean) 139–141, 842, 995–1003, 1081, 1182 and [BagWb](../proofs/anec-wedge-bag/src/Lemmas/BagWb.lean) 41–49, 218, 374, 449, 704, 759–775, 961–1002 match the chart, radial triple $(-\Phi_E/z^4,\Phi_N/(\sigma^2z^2),-2Y/\sigma^2)$, cap, membership, all null data, achronality and crossing $a_*=1$. The formal $ds/d\ell=\exp[-2(W+\log L)]$ gives $d\ell=L\,d\lambda$, scaling the integral by $1/L$. No shifted, field-only, all-geodesic, extension, coupling or state clause was added to that root.

**Order and access.** [011:26](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L26) records different profiles and 61-point checks at $1,27/8,10$, not interval results. [Attribution:137](../../logs/001-discovery-attribution.md#L137) and [015:24–26](../../logs/015-complete-charts-and-pulse-sources.md#L24) report M2Open's cap, SmallC's potential, signs, chart and assembly, BagC1's profile and BagC2's tensors, stub 335 superseded by 408 and profile `6dca2c13…` replaced by `28e14e76…`. AuditI 1983 is an internal audit. The [older kernel 174/175](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag-k1/receipts.json) reports accepted exit zero with solution digest `9e21cfa5…` matching BagK1; [old full Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag/Challenge.lean) returned 404. That full bundle was internal-only at that snapshot.

Read-only existing project status: intact Challenge; UTC 2026-12-12 creation 09:45:45 → proved attempt 216 at 09:49:19 → plain 188 finished 09:51:34 → paranoid 190 finished 09:58:09. Both accepted, exit 0, matching these SHA-256 values:

| Binding | Digest |
|---|---|
| [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/Challenge.lean) | `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6` |
| [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag/src/Main.lean) | `b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3` |

[Path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-wedge-bag) showed one export at 10:22:01 UTC, `7fb3248f41302c46b0f9eca8e2d8ab02288767e6`. I matched public object IDs and byte sizes to the original checkout for **all 14 files** at [root](https://api.github.com/repos/benbromhead/alcubierre_metric/contents/research/proofs/anec-wedge-bag?ref=7fb3248f41302c46b0f9eca8e2d8ab02288767e6), [src](https://api.github.com/repos/benbromhead/alcubierre_metric/contents/research/proofs/anec-wedge-bag/src?ref=7fb3248f41302c46b0f9eca8e2d8ab02288767e6) and [Lemmas](https://api.github.com/repos/benbromhead/alcubierre_metric/contents/research/proofs/anec-wedge-bag/src/Lemmas?ref=7fb3248f41302c46b0f9eca8e2d8ab02288767e6) using the hash of the blob header and bytes. I also rehashed nine public raw files outside Lemmas, including both targets. All twelve exported input SHA-256 values matched both [SHA256SUMS](../proofs/anec-wedge-bag/SHA256SUMS) `3ce2939639b6aa2760db0d18ac914b34763f1a29b0cef83e99e5deba416b0f02` and the map in [receipts](../proofs/anec-wedge-bag/receipts.json) `6455f352eff6a5ef419c6f63998f71a240423f22c4d9fd5484d0ea20e29007bf`. The maps cover export contents; each accepted record binds only its Challenge/Main pair.

[Comparator](../proofs/anec-wedge-bag/comparator.json) compares Challenge vs Main, only `MasterConjecture.wedge_bag_acomplete`, nanoda enabled; permitted axioms `Classical.choice`, `Quot.sound`, `propext`. The receipts report nanoda and Lean default, additionally leanchecker-paranoid, lean4lean, con-leche and con-ron in 190. [Toolchain](../proofs/anec-wedge-bag/lean-toolchain) `leanprover/lean4:v4.35.0`; [manifest](../proofs/anec-wedge-bag/lake-manifest.json) `8861e9d593aa1d50da49f44d338afbf3ac03d0f45376d03a5c9fa8ed959f5cec`. Its Mathlib input tag `v4.35.0` resolves to `56a005855ea17e0b0958f73ec801ae140b0a1679`, matching [Lake](../proofs/anec-wedge-bag/lakefile.toml) and recorded export HEAD. Resolved transitive pins, not input branch names:

~~~text
plausible        dfa4f38190d07c37e315953e08b90fe2d95b3c24
LeanSearchClient d6b4c7be5be75ec4917c873ac50c756dc1436372
importGraph      a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93
proofwidgets     df72b022e558978a1c50264cfc4d7fec86fa8e04
aesop            4a174c490d8707121c4a9290800489f105d85e07
Qq               dce0ad79c486cb1fb504af04f953c3466b0c6db8
batteries        66e469188fe07963e5cf666c7d4433f45b8131c5
Cli              c24fe6078c630e89b489bffe59b3e20ac30d12c8
~~~

**R22v3P3 — hold, R1/R8/S12.** The sidecar match is reported, not an authentication of historical imports or build caches. [Replay notes](../proofs.md) `75d5b37c…` record a historical manifest warning; its resolution is not shown by the retained result tails. The original ordered development including superseded sources is internal-only or missing, and the exact historical checker builds and package contents are not established. That history is **not replayable** from the public export alone. Recover it, document the warning and checker versions, and require an independent clean pinned replay comparing both modes, hashes, target, axioms and exit statuses. No jobs run here. S12a: this physics role and calculation only; require separate independent correctness on the same digest, rechecking changed evidence after revisions. S12b: tensor check supplied; chronology partial. S12c/R8: **independent human QFT-on-curved-spacetime specialist review before submission**. No automated clearance.

[002](../../logs/002-six-draft-review.md) `4003a69e…` and [003](../../logs/003-review-requests.md) `f7b883ed…` applied locally: R2–3/S10b and S03a,c,d (dictionary, joint failure, restricted multipliers); R4–6/S01d/S03b (actual domain, residual tests and cuts; the separate A01 antipodal test does not apply to this ambient Minkowski image); R7/R9/S10a,c,d (distinct companion, no classification, method or propulsion claim); S08e/S10e (common structure, key and references). S11b comparisons below. S11a early Fischetti–Hartle–Hu, Anderson and Starobinsky equations **unchecked here**, not premises; S11b.1 disputed later radiation correction and journal reconciliation also not used or checked. No sibling R10–21, S01–05, S08 or synthesis verdict is inherited.

## 7. Independent runnable calculation

Command actually run in isolated JS `functions.eval`: `Function(physPoly)()` then `Function(physCheck)()` with each string exactly the respective block below. Alternatively concatenate just the blocks into `check.cjs` and run `node check.cjs`. No dependencies, proof workspace, manuscript code or imported scripts. All sign comparisons are integer/rational; decimals display results and the two species counts use floating-point $\pi$.

**A. Direct projection vs conservation, Newton interpolation and de Casteljau subdivision.** Code-local `Z` is $2z$, `E` is $50000e$, `D` is the jet denominator $200000b^6$. Replace $S$ by amplitude `q` in the normalized exponential jet; `jets` returns $12$ times the denominator squared times $(\Phi_N,\Phi_E)$. Twice the linear and quadratic coefficients from values $a,c,d$ at amplitudes $0,1,2$ are $4c-3a-d$ and $a-2c+d$. The switch margin for polynomial parameter zero is $4z^5$; for the two residual checks at one it is 1. Endpoint codes 3, −4, −2, 0, 16 mean $T_3(-y),1/T_4(y),1/T_2(y),0,1/16$, respectively, with $y=-\log S$. The extra division by $b^6$ cancels surplus denominator factors. These are polynomial identities, not sign tests at nodes: after pure subtraction there are at most six inverse powers of $b$ (total exponential derivative order at most three), positive powers of $z$ through five including mixed terms and margin, then at most eight further degrees clearing the Taylor factors. Degree at most 19 suffices. The 20 nodes $b=1,\ldots,20$ determine each polynomial exactly. Newton differences recover power coefficients scaled by $19!$; interval endpoints in the code are **twice** the actual $b$ endpoints. The controls are multiplied by common positive factors $2^n n!$ at degree $n$, and each midpoint split by $2^n$. No singular jet is evaluated at $b=0$.

~~~js
{
const fac=n=>n<2?1n:BigInt(n)*fac(n-1), choose=(n,i)=>fac(n)/fac(i)/fac(n-i);
function jets(b,E,r,q){
  const Z=43n-2n*b,D=200000n*b**6n,H=Z*Z*E*b**6n,S=q*D,
    l=-2n*b*b-1n,u=S+H,c=2n*H+S*Z*l/(2n*b*b),
    j=2n*H+S*Z**2n*(l*l-2n*b)/(4n*b**4n),
    k=S*Z**3n*(l**3n-6n*l*b-6n*b*b)/(8n*b**6n),
    T=6n*u+3n*c,J=3n*(j+c-4n*u),K=3n*(k-6n*c+12n*u),
    X=3n*c,U=4n*u+c,Y=2n*u-c,
    N=(X-U)*(3n*Z*Z*D/2n+16n*T-96n*r*u)-16n*(2n*(D-u)*(K-J)-c*J),
    P=-9n*u*Z*Z*D+96n*(D-u)*J+288n*(r-1n)*u*u+72n*c*c,
    dP=-9n*(c+2n*u)*Z*Z*D+96n*((D-u)*(3n*k+9n*j-9n*c)-c*J)
       +576n*(r-1n)*u*c+144n*c*(c+j);
  if(4n*P-dP!==3n*N||X-U!==-2n*Y)throw Error('projection');
  return [N,N-P];
}
function evalAt(b,E,r,index,h,mid){
  const Z=43n-2n*b,D=200000n*b**6n,
    [a,c,d]=[0n,1n,2n].map(q=>jets(b,E,r,q)[index]),
    A=4n*c-3n*a-d-(mid?(r?24n:3n*Z**5n)*D*D:0n),B=a-2n*c+d;
  let den=1n,num=0n;
  if(h===16){den=16n;num=1n}
  else if(h){
    const t=Math.abs(h),x=20n*b,y=(20n-b)*(40n*b+1n)*(h>0?-1n:1n);
    den=fac(t)*x**BigInt(t);
    for(let i=0;i<=t;i++)num+=fac(t)/fac(i)*x**BigInt(t-i)*y**BigInt(i);
    if(h<0)[num,den]=[den,num];
  }
  const v=A*den+B*num;
  if(v%b**6n)throw Error('pole');
  return v/b**6n;
}
function check(lo,hi,...args){
  let y=Array.from({length:20},(_,i)=>evalAt(BigInt(i+1),...args)),p=Array(20).fill(0n),m=[1n];
  for(let i=0;i<20;i++){
    m.forEach((c,j)=>p[j]+=c*y[0]*(fac(19)/fac(i)));
    y=y.slice(1).map((t,j)=>t-y[j]);
    m=[...m,0n].map((t,j)=>(m[j-1]??0n)-BigInt(i+1)*t);
  }
  while(!p.at(-1)&&p.length)p.pop();
  const n=p.length-1;if(n<0)throw Error('zero');
  const h=p.map((_,i)=>p.slice(i).reduce((a,c,j)=>a+c*choose(j+i,i)*lo**BigInt(j)
    *(hi-lo)**BigInt(i)*2n**BigInt(n-i-j),0n));
  const controls=h.map((_,j)=>h.slice(0,j+1).reduce((s,t,i)=>s+t*choose(j,i)*fac(i)*fac(n-i),0n));
  let leaves=0,max=0;
  function split(v,d){
    if(v.every(t=>t>0n)){leaves++;max=Math.max(d,max);return}
    if(d>14)throw Error('unresolved');
    const l=[],r=[];
    for(let i=n;i>=0;i--){
      l.push(v[0]<<BigInt(i));r.unshift(v[i]<<BigInt(i));
      v=v.slice(1).map((t,j)=>t+v[j]);
    }
    split(l,d+1);split(r,d+1);
  }
  split(controls,0);return [n,leaves,max].join('/');
}
for(const [a,b,E,hs] of [[39n,40n,0n,[3,-4]],[37n,39n,0n,[0,-2]],[0n,37n,0n,[0,16]],[0n,37n,1n,[0,16]]])
 console.log([[0n,0],[1n,0],[1n,1]].flatMap(([r,i])=>hs.map(h=>check(a,b,E,r,i,h,a===37n))).join(' '));
const D=200000n*20n**6n;
console.log(jets(20n,0n,0n,1n).map(t=>String(t*128000000n/(12n*D*D))).join(' '));
}
~~~

Observed: rows in v3 order; degree/leaves/max depth for the two shifted endpoints, then the residual sum pair and density pair. Last row: scaled shifted null sum and density at zero field box coefficient times $128000000$.

~~~text
15/2/1 17/2/1 15/1/0 17/1/0 15/2/1 17/2/1
11/1/0 15/1/0 9/1/0 13/1/0 9/1/0 13/1/0
9/7/6 9/7/6 9/7/6 9/7/6 9/7/6 9/9/8
11/7/6 11/7/6 11/7/6 11/7/6 11/7/6 11/9/8
598141853 -2395148947
~~~

**B. Actual switch, field-only comparison, DEC and neck scales.** Assumptions: $0\le e\le1/50000$ for switch losses; $Y\ge0$ from the actual sign lemma for the integral. No assumption of WEC at the numerical upper endpoint. The fixed numbers in the jet and gradient estimates are derived in §2 above.

~~~js
{
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
function q(a,b=1){if(Array.isArray(a))return a;const n=BigInt(a),d=BigInt(b);if(d<=0n)throw Error('denominator');const g=gcd(n,d);return [n/g,d/g]}
const sum=(...xs)=>xs.map(x=>q(x)).reduce(([a,b],[c,d])=>q(a*d+b*c,b*d)),
 mul=(...xs)=>xs.map(x=>q(x)).reduce(([a,b],[c,d])=>q(a*c,b*d)),
 sub=(a,b)=>sum(a,mul(-1,b)),div=(a,b)=>mul(a,q(q(b)[1],q(b)[0])),pow=(x,n)=>n?mul(x,pow(x,n-1)):q(1),
 high=(a,b)=>sub(a,b)[0]>0n?a:b,lt=(a,b)=>{if(sub(a,b)[0]>=0n)throw Error('not strict')},
 out=(...xs)=>console.log(xs.map(x=>(Number(q(x)[0])/Number(q(x)[1])).toFixed(9)).join(' '));
function T(x,n=12){let t=q(1);for(let j=n;j>0;j--)t=sum(1,div(mul(t,x),j));return t}
const g=[4,5,6].map(j=>div(pow(j,j),T(sub(j,q(4,3)))));out(...g);
const [a,b,c]=[18,80,440];g.forEach((t,i)=>lt(t,[a,b,c][i]));
const h=q(10,9),P=[q(1,4),q(27,100),q(3,10),q(7,20),q(1,2)];
const bounds=[[mul(h,a,q(1,16)),high(q(a,2),mul(h,h,a)),
 high(sum(mul(q(164,27),a),mul(pow(h,3),c)),sum(mul(6,h,b),mul(pow(h,3),c,q(1,2))))]];
for(let i=0;i<4;i++){
 const x=div(1,P[i]),y=div(1,sub(1,P[i])),p=sum(pow(x,2),pow(y,2)),Q=mul(2,pow(x,3)),d=mul(6,sum(pow(x,4),pow(y,4))),
 U=T(sub(div(1,P[i+1]),div(1,sub(1,P[i+1])))),G=div(U,pow(sum(1,U),2));
 bounds.push([p,high(Q,mul(p,p)),high(sum(d,pow(p,3)),sum(mul(3,p,Q),div(pow(p,3),2)))].map(v=>mul(G,v)));
}
bounds.forEach(([x,y,z],i)=>{out(x,y,z);lt(x,4);lt(y,32);lt(z,[836,777,750,677,515][i])});
const t=q(61,20),expUp=sum(T(t),div(pow(t,13),mul(6227020800,sub(1,div(t,14)))));lt(expUp,22);
const inv=q(2,37),l=q(201,100),change=[q(1,8),q(5,4),q(81,4),952],
 jet=[1,l,sum(pow(l,2),mul(2,pow(inv,3))),sum(pow(l,3),mul(6,l,pow(inv,3)),mul(6,pow(inv,4)))]
 .map((x,i)=>sum(mul(2**i,q(3,8),x),mul(q(243,50000),change[i])));
jet.forEach((x,i)=>lt(x,[q(2,5),2,8,32][i]));out(expUp,...jet);
const grad=[700,180,16,8],cost=div(sum(...grad.map((v,i)=>mul(v,change[i]))),50000);
lt(cost,q(4,22));out(cost,sub(q(4,22),cost));
const z=q(3,2),M=sum(q(4,1849),div(sum(q(5,6),q(1,4)),pow(z,3)),div(q(8,3),mul(2,pow(q(7,4),2)))),
 B=sub(div(mul(8,q(4,9),q(5,2),q(29,60)),mul(pow(z,3),z)),mul(q(8,50000),sum(mul(4,M),2))),
 plus=div(mul(q(12,25),q(5,2),sub(1,div(sum(q(21,5),q(10,3)),12))),mul(z,pow(z,5))),
 minus=div(pow(q(11,4),2),mul(2,pow(q(39,20),3),q(3,5),24));
lt(mul(q(20,19),sum(2,mul(4,pow(q(3,8),2)))),q(11,4));lt(6,T(q(9,5),6));
lt(M,q(7586,10000));lt(q(8478,10000),B);lt(q(11177,10000),div(B,M));
lt(q(39,1000),plus);lt(minus,q(36,1000));out(M,B,div(B,M),plus,minus,mul(8,sub(plus,minus)));
const z1=q(9,4), ib=q(4,77), L1=sub(-2,mul(ib,ib)), i1=mul(z1,L1),
 i2=mul(pow(z1,2),sub(pow(L1,2),mul(2,pow(ib,3)))),
 i3=mul(pow(z1,3),sum(pow(L1,3),mul(-6,L1,pow(ib,3)),mul(-6,pow(ib,4)))),
 c0=sum(mul(4,z1,z1),64,mul(sum(pow(z1,2),8),i1),mul(-40,i2),mul(-8,i3)),
 c1=sum(-176,mul(-152,i1),mul(40,i2),mul(8,i3),mul(4,i1,i2));
lt(c0,-54);lt(c1,225);lt(i1,-1);out(i1,i2,i3,c0,c1,sum(-54,mul(225,q(16,67))));
const slope=q(-801,400),c2=mul(z,z,sub(pow(slope,2),q(1,4000))),
 x1=mul(z,slope),R=div(sum(6,mul(3,x1)),pow(z,2)),
 H=div(mul(-1,x1,sum(mul(3,c2),mul(3,x1),-12)),mul(2,pow(z,4))),
 ratio=div(mul(8,H),mul(-1,R)),coef=mul(q(8,3),sub(mul(R,sub(x1,2),z,z),mul(H,pow(z,4))));
out(R,H,ratio,coef);console.log(Math.ceil(28836*Math.PI*(31/9)/5),Math.ceil(1602*Math.PI/5));
}
~~~

Observed: three first-cell moment bounds; five derivative triples; upper exponential and interpolating jet bounds; switch cost and remaining margin; $M$ upper, $B$ lower, ratio, positive and negative estimates for $(C-B)/8$, difference bound for $C-B$; outgoing jets and DEC coefficients with conservative upper bound; neck curvature, Hessian, relative test at $r=1$, null coefficient of $\kappa$; scalar and alternative-vector counts at $31/9$.

~~~text
17.787847766 79.889339079 439.220797654
1.250000000 22.222222222 835.116598080
1.432028409 25.458282833 776.194756582
1.758715973 27.425321556 749.946658612
2.189806842 28.800180690 676.012685995
2.632532303 27.720905302 514.353379321
21.115346365 0.375607500 1.513575000 6.159038812 28.994390842
0.165050000 0.016768182
0.758525136 0.847845664 1.117755529 0.039213535 0.035413517 0.030400136
-4.506071850 20.303264126 -91.475672876 -54.935745570 223.296235480 -0.268656716
-1.338333333 1.796199391 10.736932846 15.931420727
62408 1007
~~~

## References and primary-text comparisons

Locations opened directly. Numbers 1–11 follow v3 (PDF numbering where HTML omits section prefixes); 12–14 are additional S11b comparisons.

1. [Carlson et al., v5, pp. 11–13, (2.1), (2.5), (2.7)–(2.15)](https://arxiv.org/pdf/1607.01699v5#page=11), [action and signs](https://arxiv.org/html/1607.01699v5#S2.E10). MTW, flat Robertson–Walker conformal-vacuum **density**, not a theorem for a spatial wall. Their (2.15) coefficients are the finite coefficient minus one sixth their field coefficient, and one sixth their Euler-related coefficient, not v3's normalized pair. The Weyl variation vanishes here.
2. [Grisa–Pujolàs, v3, pp. 5, 7, 9–11, (2.2)–(2.4), (2.11)–(2.12), (3.2)–(3.10)](https://arxiv.org/pdf/0712.2786v3#page=5). Same transverse conservation at distance $Lx$ and radius $LZ$. Traceless pressure proportional to $(LZ)^{-4}$ before horizon regularity. Reflection symmetry, Majorana counts, vector $-18$ and the zero-box specialization of (3.9)–(3.10) matter; not this asymmetric local law.
3. [Graham–Olum, v2, pp. 2–3, (1), Condition 1 and its qualifications](https://arxiv.org/html/0705.3193v2#S1). Strict printed sign, complete achronal geodesic, **full** self-consistent stress, well below Planck curvature. A conditional scalar stress or a residual defined by subtraction is insufficient.
4. [Bachelot, v3, §I p. 2; §VII pp. 30–31, (VII.2)–(VII.7)](https://arxiv.org/pdf/1601.03682v3#page=30). Opposite line-element sign and reversed Einstein expression. The two-ended Hawking wormhole already has de Sitter throat, conformal flatness, crossing nulls and negative contraction. In our convention $Z=\sqrt{1+x^2}$ in neck units, $u=z^{-2}$, $\mathcal R=0$ and the residual null test has sign $(-4/z^4)(1-16r/z^4)<0$ far out. Not a WEC cap.
5. [Mehdizadeh–Ziaie–Lobo, v2, pp. 3–4, (1)–(10)](https://arxiv.org/pdf/2509.04049v2#page=3). Static Morris–Thorne, zero classical term after (8); $8\pi G_{\rm N}\tilde\alpha=\beta/2$ for the Euler coefficient, not a prescribed box term or full tensor equation.
6. [Pinamonti, v2, pp. 3–8, Definitions 1.1–1.2, Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803v2#page=3), [wave and distribution laws](https://arxiv.org/html/0806.0803v2#S2). Four-dimensional massless conformal scalar on oriented, time-oriented globally hyperbolic domains. Causal compatibility here is checked independently; weights and compact smearing as in §4. Not a stress normalization theorem.
7. [Urban–Olum, v2, p. 4 (5)–(7), pp. 7–8 (28)–(35), (37)–(42)](https://arxiv.org/html/0910.5925v2#S3.E28). Mixed transformation with $\Omega^{-4}$ and compatible Ricci sign. Their integrated simplification (33) is not a pointwise law. Distinguish the scalar-vacuum precedent from the excited-state construction as in R22v3P1.
8. [Galloway–Ling–Sbierski, v4, p. 1, Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1). Smooth (at least $C^2$), time-oriented, timelike geodesically complete and globally hyperbolic. The analytical arguments supply all hypotheses, not null completeness alone.
9. [Parker–Simon, v1, pp. 9–11, discussion after (2.9), (2.10)–(2.13)](https://arxiv.org/pdf/gr-qc/9211002v1#page=9). Select perturbatively expandable solutions; even reduction to second order may retain a spurious branch. No use of the later radiation sign.
10. [Lobo–Oliveira, v2, pp. 1, 3, (1)–(2), (19)–(20)](https://arxiv.org/pdf/0909.5539v2#page=1). Minimally coupled Jordan matter; the metric-action derivative multiplies Ricci and enters a Hessian, with no separate anomaly multiplier. Static effective radial NEC differs from matter NEC. Division by a positive derivative cannot be extended through this zero.
11. [Hawking–Hertog–Reall, v4, pp. 7–8, (2.3)–(2.11), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7). Explicit Dirac and Majorana comparison, both vector prescriptions, Euclidean finite shift, not the Lorentzian normalization of [1]. Equatorial instanton continuation yields closed de Sitter, not the spatial interpolation here.
12. [Simon 1990, p. 3730, end of §V and §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), scan SHA-256 `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`. Quantum origin alone does not force perturbative constraints; demanding genuinely small corrections changes which branches are retained. His vacuum $R^2$ comparison explicitly qualifies the matter case.
13. [Simon 1991, p. 3314, (26)–(29)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=7), scan `61b0ad05165a4677f1a3f4cc8beb25a92b00fd9759e0ec9676664778c4be92aa`. $\hbar\dot G_{ab}=O(\hbar^2)$ uses linearization about flat vacuum, not time differentiation or a stability statement for the cap.
14. [Simon 1992, pp. 1954, 1957–58, (6)–(9), (30)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), scan `c57d14a515a038219b0a60611795dfa8e028d5ce5420760ef5034be2e453ea4e`. Homogeneous isotropic perturbative reduction with no ordinary matter shifts the cosmological constant. It neither constructs nor rules out the present exact residual-supported non-FRW geometry. No priority determination follows from this comparison set.
