# A01 / R10 v7 · Independent physical-relevance review 12

<!-- review: physics 664596b2849ca5374a51b113f281edeec71b5a531268f980efe7d08cf4e05182 -->

**Verdict: retain the local-law theorem, the analytical extension arguments and the two conditional tensor comparisons. Revise the scalar prescription citation; hold external submission.** This is agent review, not peer review, human specialist approval or an independent proof replay. I checked [v7](anomaly-classification.md), 90,275 bytes, 953 lines, SHA-256 `664596b2849ca5374a51b113f281edeec71b5a531268f980efe7d08cf4e05182`. Equation numbers and [1]–[30] follow those bytes. [31] below is additional primary evidence.

**Scope and regime.** The two vacuum comparisons have coefficient-scaled curvature and derivative costs $(7.44,2.48)$ and approximately $(2.791,3.070)$. Neither is small and slow. Both have positive $f_R$ floors but sign-changing $J$ and negative transferred averages. In neither case does this prove stability, perturbative selection, small fluctuations or a controlled violation of semiclassical achronal ANEC. The explicit scalar kernel plus matched local prescription is substantially stronger evidence than substitution in a displayed spin-one formula. The distinction matters for applying the classification.

| Symbol | Meaning here |
|---|---|
| $G,T^Q,Q_1,Q_3$ | Total Einstein source, model (1), its $-\alpha H^{(1)}/6$ and $-\beta H^{(3)}$ parts |
| $S_{\rm res},S_{\rm tr}$ | Residual $G-T^Q$, transferred right side $G-Q_1$ |
| $\alpha,\beta;D_\star;A,B$ | Length-squared coefficients; larger absolute value; signed pair $\varepsilon(\alpha,\beta)$ |
| $\varepsilon,j,r,w$ | Base sign (cosmology positive), slice index, proper base coordinate and warp |
| $H,u,X,Y,F$ | $w'/w,j/w^2,H^2+u,H'-u,2X+Y$; prime is $d/dr$ |
| $\Pi,N; f_R,J$ | Residual base component and null coefficient; $1-2AF$, $f_R-2BX$ |
| $h,\mu,p,a,b$ | Flat limiting and transition rates, $\mu/h,Ah^2,Bh^2$ |
| $p_\star,b_0,b_I,b_N$ | $1+\sqrt{2/3}$ and its equal-coefficient residual, transferred-integral and transferred-NEC thresholds |
| $c,w_0,C,K,x_c,q_c$ | Curved rate, central radius, $c^2,w_0^{-2},K/C,(B+5A)/(B-A)$ |
| $\nu,h_\infty,T,\xi,z_\star,L,M$ | Transition and asymptotic rates, $\tanh(\nu r),T^2,1-\xi$, flat and curved brackets $N/Y$ |
| $\theta,\lambda,k,\mathcal I(P)$ | Conformal base parameter, affine parameter, tangent and integral of tensor $P$ on (12) |
| $\Lambda,\rho_\star,\psi,V$ | Cosmological constant, central radiation density, reconstructed residual scalar and potential |
| $\ell_P,\kappa,d_0,\eta$ | Planck length, $8\pi G_{\rm N}$, $G_{\rm N}/(360\pi)$, full Lorentzian matter $R^2$ coefficient |
| $N_s,N_D,N_v,n_E$ | Real scalar, Dirac and Maxwell counts, $N_s+11N_D+62N_v$ |
| $W_0,W_g,s,\sigma$ | Minkowski vacuum kernel and its rescaling, signed squared geodesic separation and $s/2$ |

## 1. State and prescription attack

### R10v7P1 · revise §6.5, Moretti normalization

[29, v2, pp. 4–9, (2), (6)–(7), (13), Theorem 2.1 (18)–(23)](https://arxiv.org/pdf/gr-qc/0109048v2#page=5) does **state** conservation without external potential, a geometric conformal trace and zero massless Minkowski value. Its correction parameter is $4/[2(4+2)]$, not $\eta$. But I would not use that preprint as a literal implementation of the subtraction for this $W_g$. I checked the rendered formulas, not just the text extraction (PDF `fb2b3117f435e2a9bfbd85e1761883790ad33bee966b1c35c29ec7c81f57d5c4`).

* [29, Appendix A pp. 24–25, (55), (57), (59), (62)](https://arxiv.org/pdf/gr-qc/0109048v2#page=24) takes $s>0$ spacelike, **full** squared distance. At dimension four its printed even-dimensional $\beta^{(1)}_4=-\Gamma(1)/(2\pi^2)$ and $U_0(x,x)=1$. Thus at equal times (7) subtracts a leading **$-1/(2\pi^2s)$**. Equation (6) takes the real part, not twice the real part.
* The positively normalized massless Minkowski two-point function at equal times is $+1/(4\pi^2 s)$ (Fourier measure $d^3p/[2|\mathbf p|(2\pi)^3]$, exponential regulator then limit). Independently [30, pp. 5, 8–9, (24), (42)–(43), (46)–(48)](https://arxiv.org/pdf/2007.14311v2#page=5) gives $1/[8\pi^2 w^2(1-\cos\chi)]$ for equal times on the conformal cylinder, $s=w^2\chi^2$, and leading $1/(8\pi^2\sigma)$. The two physical checks agree. The literal difference with [29] still has $3/(4\pi^2s)$, already before differentiation. A finite $R^2$ term cannot repair a leading singularity. This is a comparison of the printed **v2** expressions, not a judgment on the journal edition or the mathematical idea of a conservation correction.

A direct comparison that avoids guessing a correction: **[31] Y. Décanini and A. Folacci, [Hadamard renormalization of the stress-energy tensor for a quantized scalar field in a general spacetime of arbitrary dimension, v2](https://arxiv.org/pdf/gr-qc/0512118v2#page=12)**, PDF `676f41aac1dcff7f622ac147936e58e5e2ff60939a9688043d1657b92db29977`. I checked pp. 3–5 (2)–(6), (21)–(23): same curvature commutator, scalar equation up to overall sign, $G^F=i\langle\mathrm T\Phi\Phi\rangle$, $2\sigma=s$. Their pp. 8–11 (63)–(64), (68), (70)–(71), (83), (101) keep the local conservation correction, with leading $i/(8\pi^2\sigma)$ at spacelike separation. Take a normalized Hadamard state, four dimensions, zero mass, coupling $1/6$, no boundary and **no additional** conserved ambiguity $\Theta_{ab}$. Then p. 12 (109)–(111) gives the physical trace
$$
\frac{\Box R-R_{ab}R^{ab}+R_{abcd}R^{abcd}}{2880\pi^2}
=\frac{\Box R-E_4/2}{2880\pi^2}
$$
in conformal flatness, exactly the coefficient required. In Minkowski vacuum the massless singular part is the whole local propagator and the geometric correction vanishes. [31, pp. 17–18 (136)–(144)](https://arxiv.org/pdf/gr-qc/0512118v2#page=17) explicitly permits shifting the box term; its (144) traces the three curvature ambiguities to $(-6,-2,-2)\Box R$ in its coefficient convention. This is an independent **prescription check**, not a claim that the two papers' unadjusted subtractions coincide. Cite the normalized prescription and keep [29] only as a structural comparison pending edition reconciliation.

### Flat scalar and localization

[24, pp. 3–4, Definitions 1.1–1.2 and CLoc, pp. 6–9, (1)–(3), Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803v2#page=3): the entire open time strip is causally convex by monotonicity of time. Its complete Euclidean slices and speed bound exclude a causal endpoint at an interior time without continuation. The identity to its positive rescaling preserves both orientations and global hyperbolicity. Restricting $W_0$ gives the correct commutator by causal convexity and Green uniqueness. The weight-one identity $(-\Box_g+R/6)(f/w)=w^{-3}(-\Box_m f)$ and volume give $W_g(f_1,f_2)=W_0(w^3 f_1,w^3 f_2)$. Thus compact interior tests, positivity, commutator and Hadamard singularities work; no endpoint extension is required. These facts alone cannot fix stress.

[3, pp. 3–4 (2), (5)–(7), pp. 7–8 (28)–(32), (37)–(42)](https://arxiv.org/pdf/0910.5925v2#page=7): the **mixed** flat state term scales as $w^{-4}$ and vanishes here. The local terms have $\bar H=-H^{(3)}$, $\bar I=H^{(1)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$. Neither excited-state shrinkage assumptions nor the truncated localized example are a derivation for this warp. Instead fix the matched prescription on all auxiliary backgrounds. A **time-only** compact splice of $\log w$ retains spatial symmetry. The difference of the two conserved tensors with identical trace is radiation; $\partial_\theta(w_{\rm aux}^4\Delta\rho)=0$ and the flat past fixes zero. Local agreement of both metrics and kernels on the unchanged interval transfers that equality. This argument is sufficient given those inputs. A spatial cutoff, equal trace on just the final metric, or a Hadamard bound alone would not be. No analogous wall claim follows.

### Closed Maxwell

[5, pp. 9–10 (2.13a,b), (2.14a–f), (3.1a,b) and n. 1; pp. 14–16 (4.1)–(4.6b) and following paragraph](https://arxiv.org/pdf/2308.11040v1#page=9) opens §IV with scalars but (4.3) lists spin one. Take that formula, their extra gravitational first-tensor coefficient zero, no additional radiation in either representation, full round slices. Their tensors are $H^{(1)},-H^{(3)}$, the third with opposite prefactor. At $C=1$ substitution into (2.14c–f) gives absorbed density $3X-57/50$ and trace $4(57/50)-6(1+X)$, $X=(13+24\xi)/37$. Isotropy fixes pressures even at zero velocity. This fixes the radiation constant **in the assumed equation**, not by trace alone. It is not (4.4): $Y>0$. At the ends $\beta X\to31/50$, not $19/50$; [5] rejects the upper branch as $\beta\to0$ at fixed source. Here $\beta\Lambda$ is fixed. The scalar match instead takes the lower limiting root $b_0<1/4$, yet $h^2=b_0/\beta$ is just as singular at fixed shape.

On the static cylinder the time components of $(H^{(1)},H^{(3)})$ are $(-18,-3)/w^4$. Vacuum density per vector is $222$ or $132$ in $d_0/w^4$. [26, pp. 5, 8 (2)–(4), (14)–(16)](https://arxiv.org/pdf/gr-qc/0104100v1#page=8) uses $+---$ and unit lapse; $\kappa\,11/(240\pi^2 w^4)$ gives **132**, a numerical match only. Holding 222 fixed while switching to the latter local tensor fabricates **+90**, not a gas. [27, pp. 8–9, 12 (36), (38), §IV, (67)–(69)](https://arxiv.org/pdf/gr-qc/0303106v1#page=8) constructs a transverse-mode Fock vacuum with co-closed potential tests on a compact ultrastatic base of trivial first homology, as on $S^3$; field-strength tests enter by codifferentiation. [28, pp. 11–13 (1.6), Lemma 1.9, Prop. 1.10](https://arxiv.org/pdf/funct-an/9302008v1#page=11) extends a conformal net **given** its representation and invariant cyclic vector. Neither identifies the transported state with the required vacuum or normalizes its full conserved stress. A static-past splice needs compatible transport, locality and the same cylinder density and trace. A choice of boundaries at the omitted equator cannot replace these. Keep this match explicitly conditional.

## 2. Fixed geometry, signs and retuning

**R10v6E1.** At fixed Einstein normalization and metric an uncompensated $\Delta\alpha$ alone changes the closed endpoints by $4C\Delta\alpha(2+x_c,-1)$: either sign breaks NEC; switching the same vectors gives $(-522/185,6/5)$. Flat gives $4h^2p_\star\Delta\alpha(3-p_\star,2p_\star-3)$: both factors positive, so only a negative change breaks NEC, both lose saturation. Moving the unchanged first term to gravity instead preserves the residual. At fixed physics a changed subtraction requires compensation.

For the general closed retuning the $z_\star$ coefficient in $N$ changes by $4(C-K)C(\Delta\beta-\Delta\alpha)$, so radiation forces equal changes $\delta$. The quadratic then gives $8(C^2-K^2)\delta=4\rho_\star/3$ and the end density gives $\Delta\Lambda=-3C^2\delta$. Conservation supplies sufficiency without dividing at the centre. At fixed $\Lambda$ nothing changes. The flat exponent $1<2/p_\star<2$ forces zero linear, radiation and quadratic coefficients successively; the centre fixes $\alpha$, the end $\beta$, then the density fixes $\Lambda$. Not valid as a power-separation proof at $p=1,2$.

For $V_0$ original vectors and unshifted $-18$ counts $(N_s,N_D,N_v)$, subtract slots to get $N_D+16N_v=10V_0$; with fixed $\Lambda$, $N_s=114N_v-48V_0$, $8V_0/19\le N_v\le5V_0/8$. No match for one; two match $(18,4,1)$ at $(24,124)d_0$. Instead add scalars to the original vectors: $Cd_0=1/(100V_0)$ gives $\rho_\star/K^2=7200N_sd_0/169$ and positive final constant iff $N_s<38V_0$. [30, pp. 2, 5–7 (6), (20)–(24), Theorem 3.1 (32)–(33)](https://arxiv.org/pdf/2007.14311v2#page=6) has $m^2+R/6=1>0$ on the unit cylinder. The normalized constant mode is $1/\sqrt{2\pi^2}$, frequency one. Excess mean occupation $\mathfrak n$ adds $\mathfrak n\cos(\theta-\theta')/(2\pi^2)$, a smooth positive-type increment. In (6) derivative energy and $G_{tt}/6$ each supply half the excess density; the squared-field increment at coincidence is constant. Transport of this **difference** gives $\kappa\mathfrak n/(2\pi^2w^4)=1440d_0\mathfrak n/w^4$. Thus $\mathfrak n=5/169$ per scalar. The vacuum reference is still a separate premise.

**R10v6P1, E2.** On (12) the residual projection is $JR_{kk}-d^2f_R/d\lambda^2$, the transferred one replaces $J$ by $f_R$. The first derivative $-2AF'/w$ vanishes separately at both ends; bounded multipliers and brackets times $Y/w^2$ give absolute convergence. Strict $N$ forces $J<0$ somewhere; $f_R<0$ throughout forces a positive transferred integral. At $p=8/3$, $a=b=3$, the ratios to the negative total are $-373/27$ transferred and $-421/27$ residual. At $p_\star$ the flat weight has mean $\xi=p/(3p+1)$ by integrating the derivative of $T(1-T^2)^{1+1/(2p)}$. Therefore the transferred ratio is $1-2b[p+(2-p)p/(3p+1)]$ and the bracket is $L-4b\xi$. This gives $b_0<1/4<b_I<1/(2p)<b_N<1$ with the values in §8: $6/25,1/3$ give negative then positive integrals, both failing transferred NEC. Between $b_I$ and $1/(2p)$ the coupling crosses from positive to negative. The geometry changes. At the two saturations $\langle J\rangle=0$; $\langle f_R\rangle=2\beta\langle X\rangle$ gives $589/925$ (semicircle mean $1/4$) and $(9-\sqrt6)/50$. Thus $Q_1,Q_3$ separately have negative integrals, not just their sum.

Set $B=0$ **only in the evaluation** of the transferred tensor. Curved ends demand opposite signs of $A$. Flat ends require $2ap(3-p),2ap(2p-3)\ge1$, equivalent to (21); in particular $a>0$. Below two, $2ap\ge1/(2p-3)>1$; above two, $4a\ge2/[p(3-p)]>1$. At two, $a\ge1/4$. Thus $\sup f_R<0$ except $p=2,a=1/4$, where $f_R=0$ identically, $S_{\rm tr}=-3\varepsilon h^2g$. Both scaled costs are at least $(3,4)$ by these same inequalities. With $b=a=1/4$ both attain equality and $N/h^2=2\xi(1-\xi)$. One must not divide by this degenerate action derivative. This is not a theorem about other profiles.

## 3. Reduction, scales and limits of application

From $\Gamma^r_{ij}=\varepsilon Hg_{ij}$, $\Gamma^i_{rj}=H\delta^i_j$ and intrinsic fibre Ricci $2\varepsilon j\gamma$, I get mixed Ricci eigenvalues $3\varepsilon(X+Y),\varepsilon(3X+Y)$. Their difference times $-\varepsilon$ is $-2Y$; their sum minus $2R/3$ is $-2\varepsilon X$. The null Hessian of $R$ at unit crossing speed is $R''-HR'$. Thus
$$
\Pi=3X+3A(FY-2HF')-3BX^2,\qquad N=-2Y+2A(F''-HF'+2FY)+4BXY.
$$
$X'=2HY$, $F'=4HY+Y'$ give $\Pi'+3HN=0$ without division. The fibre divergence vanishes by the isotropic block. A crossing null direction exists everywhere; fibre-null saturation in the static case does not suffice. §8 evaluates the tensors before reduction.

The two positive flat end factors $Ap(3-p),B+Ap(2p-3)$ imply $B+9A>0$ by adding $A(3-p)(2p+3)$ to the latter. The losses in (17) are at most $9A$ or $11|A|$ times the displacement from three, below half the margin; the formula gives $h\ell$, not $h^2$. Choose the flat sign of $\beta+9\alpha$ where available, curved sign of $\beta$ at $\alpha=0$ and opposite to $\alpha$ at $\beta=-9\alpha\ne0$. Homogeneous brackets are $26/3,\ge2/3$ including the inner seam and $>2/3,>74/3$ outside. At zero integrate NEC; Minkowski is nonvacuous. For §6.2 with positive $\beta$, upward passage between two interior levels of $|H|<1/\sqrt{2\beta}$ contradicts $H'\le0$ there. Even touching a boundary forces exponential decay on one tail, incompatible with the affine primitive of $w$ having nonzero constant slope on all reals. Then $H'\le0$ everywhere (immediate for $\beta\le0$), and either nonzero sign fails a tail. This is flat-chart rigidity only.

In the geodesic base frame $Y''/Y=2\nu^2(3\xi-1)$, $\sup|Y'/Y|=2\nu$; zeros would need $Y''=0$ in $D_\star|Y''|\le\delta|Y|$, $0\le\delta<1$. These are not ratios of sup norms ($4\nu/(3\sqrt3),2\nu^2$), nor boost-uniform tests. The Kretschmann scalar is $12[(X+Y)^2+X^2]$. Endpoint extrema below follow by affine dependence, **not sampling**; a sole extremum at $\xi=1$ is not attained.

| Profile | $\sup\lvert R\rvert$ | $\sup\lvert Y''/Y\rvert$ | $\inf f_R$ | $\inf J$ |
|---|---|---|---|---|
| Flat | $6h^2\max(p,2)$ | $4p^2h^2$ | $1-2\max(ap,2a)$ | $1-2\max(ap,2a+b)$ |
| Curved | $12C$ | $4C$ | $1-2\max(A(C+K),2AC)$ | $1-2\max(A(C+K)+BK,(2A+B)C)$ |

* Multiply the first two by $D_\star$. In (17) the centre bound forces costs $>3,>4$. More generally $a>0$ requires $a\ge2/9$, while $a<0$ requires $p>3,b>1/2$. No joint pass. The slow $p=1/5$ control gives $(24,8/25)$ and floors $(-7,-11)$; $a=b=1/p$ for small $p$ gives $(12/p,4p)$ and $(1-4/p,1-6/p)$.
* In (19) add $2+x_c$ copies of the tail to the centre: $BC\ge(3+x_c)/[4(1+x_c)]>1/2$. Costs exceed six and two. At equality $AC=BC-1/2$, floors $2x_c/(1+x_c),-6AC$. In (20) $D_\star=B$; amplitude $q_c+7+10/q_c\ge7+2\sqrt{10}$, derivative cost one third, $\inf J=-(q_c^2+q_c+2)/(2q_c)$. At $A=0$, $|\beta R|\in[27/2,18)$, variation cost six, $f_R=1$, $J\in(-2,-1/2]$.
* Homogeneous flat: $(48,256/3)$ times $D_\star/|\alpha|$, floors $-15,\min(-15,-11-6B/A)$. Homogeneous curved: $(96,32)$, $\inf J=-15-32A/B$; $f_R$ has a finite zero iff $1/32<A/B\le1/24$. Maxwell: $(186/25,62/25)$, floors $(13/25,-18/25)$; added scalars multiply costs by $1+N_s/(62V_0)$, decrease floors by $4C\delta,6C\delta$ at unchanged metric. Flat $p_\star$: $(12b,4p_\star^2b)$, floors $(1-4b,1-6b)$; at $b_0$ the costs are $((36-9\sqrt6)/5,(8+3\sqrt6)/5)$.

**Physical units.** [12, p. 7 (2.3)–(2.9)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) gives $\kappa(d_{\rm HHR},2a_{\rm HHR})$ by tracing (1). At $\hbar=c_{\rm light}=1,\ell_P^2=G_{\rm N}$,
$$
(\alpha,\beta)=d_0(N_s+6N_D+v_{\rm vec}N_v,n_E)+(-96\pi G_{\rm N}\eta,0).
$$
Two Majoranas per Dirac, $v_{\rm vec}=12,-18$ in the dimensional and zeta/point-splitting examples quoted there, not universal rules. No nonempty list gives nonpositive $\beta$. Inverse-metric variation of the full $R^2$ integral per volume is $-H^{(1)}$, so $-2$ times that derivative adds $2\eta H^{(1)}$. The Weyl variation independently gives $-12\Box R$. [10, pp. 5–6 (12)–(15)](https://arxiv.org/pdf/hep-th/0307187v1#page=5) takes the **negative** Weyl derivative; [21, p. 13 (2.9a)–(2.13)](https://arxiv.org/pdf/1607.01699v5#page=13) uses half the action coefficient, hence half the shift. Raising $\eta$ by $N_v/(1152\pi^2)$ mimics $+12\to-18$, lowering compensates. [30, p. 10 (57), (59)–(61)](https://arxiv.org/pdf/2007.14311v2#page=10) allows metric and Einstein terms (fix both) and curvature variations: Euler variation and vanishing first variation of Weyl square reduce the last two to a third of the first, $-H^{(1)}/3$ here.

Planck costs multiply by $\ell_P^2/D_\star$: both strictly below one require $n_E>6480\pi$ for tuned (20), $N_s>30720\pi$ for homogeneous unshifted scalars, $N_v>216\pi/5$ for Maxwell (136 minimum), $N_s>360\pi(8+3\sqrt6)/5$ for flat scalar saturation (3472 minimum), respectively. Multiplicity alone need not control the anomaly expansion. The diagnostic is neither a validity theorem nor a general exclusion of large-species limits.

## 4. Energy and realization

Global flags in **NEC/WEC/DEC/SEC** order: 1 everywhere, 0 failure somewhere, ? unknown. For any block replace $\Pi,N$ by its base and null coefficients. After NEC the three extra tests are nonnegativity of $(\Pi,2\Pi-N,3N-2\Pi)$ cosmologically, $(N-\Pi,N-2\Pi,2\Pi-N)$ statically.

| Tensor / domain | Flags |
|---|---|
| $G,T^Q$ separately on admitted $Y>0$ witnesses | 0000 each, at every point by crossing sums $-2Y,-2Y-N$ |
| All zero tensors on Minkowski | 1111 |
| Residual flat (17) or homogeneous, cosmological | 1; $b\le1$; $b\le1$; $b\ge1$ and $3N_0\ge2\Pi_0$ |
| Residual same flat, static | 1; $b\ge1$ and $N_0\ge\Pi_0$; $A<0$; $b\le1$ |
| Residual curved (20) or homogeneous, cosmological | 1001 |
| Residual (20) static | 1; $q_c\le4/3$ or $q_c\ge2$; $q_c\le5-\sqrt{17}$ or $q_c\ge5+\sqrt{17}$; 0 |
| Residual homogeneous curved static | 1110 |
| Residual curved equality or flat $p=2,a=b=1/4$, cosmology / static | 1110 / 1001 |
| Residual slow controls, cosmology / static | 1001 / 1110 |
| Residual equal-positive flat $p_\star$, $b_0\le b<1$ cosmology | 1110 |
| $S_{\rm tr}$ in (21), cosmology / static | 1110 / 1001 |
| $S_{\rm tr}$ remaining powers or (19) | 0000 |
| $Q_1$ on (15),(19) witnesses | 1111 if $A=0$, else 0000 |
| $Q_3$ there, cosmology / static | $B<0$: 1001 / 1110; $B=0$: 1111; $B>0$: 0000 |
| Cylinder $G$; $T^Q,Q_1,Q_3$ separately | 1111; 1111 iff $\alpha+\beta,\alpha,\beta$ respectively nonnegative, else 0000 |
| Cylinder residual / transfer, $s_c=(\alpha+\beta)/w^2$ / $\alpha/w^2$ | first three iff $s_c\le1/2$, SEC iff $s_c\le0$ |
| Radiation alone; constant plus radiation | nonnegative alone 1111; with constant, 1, WEC and DEC iff final constant nonnegative, SEC iff nonpositive; negative radiation 0000 even with constant |
| General law residual; $G,T^Q,Q_1,Q_3,S_{\rm tr}$ separately | 1???; ???? each |

For $p>2$, $\Pi_\xi=-3h^2L/2$; $3N-2\Pi,N-\Pi$ are concave for increasing $L$, decreasing otherwise. For $A>0$ the DEC expression $2\Pi-N$ starts positive and is decreasing for increasing $L$, concave otherwise; for $A<0$, $\Pi<0$. Slow cases instead have $N_0-2\Pi_0>0$ and $(mN-2\Pi)_\xi/h^2=(3-mp)L+mpz_\star L_\xi>0$ for $m=1,3$. In (20), $\Pi_\xi=-3KM/2$; static DEC starts with sign $q_c^2-10q_c+8$ and increases, WEC minimizes at the centre through $\sqrt8$, then at a positive vertex by $q_c^2-5q_c+10\ge15/4>8/(q_c^2-4)$. Cosmological SEC has derivative $3Kz_\star M_\xi$ and positive endpoints. Homogeneous curved $\Pi_0<0$ and decreases.

For (21) $2P_{\rm tr}/h^2-pz_\star L_{\rm tr}$ has endpoints $2p[1+ap(2p-3)],6$ and derivative $(p-3)L_{\rm tr}-pz_\star L'_{\rm tr}$ in $\xi$. It decreases when the bracket increases, otherwise is concave. Thus static **SEC**, not DEC: limiting density is negative. $Q_1$ fails at the flat centre or by a curved sign change; $Q_3$ has entries $(3BX^2,-4BXY)$. On the cylinder $(\rho,p_{\rm cyl})=(3-3s_c,-1-s_c)/w^2$ gives the listed thresholds; $D_\star|R|=6D_\star/w^2$, variation zero, $f_R=1-2\alpha/w^2$, $J=1-2(\alpha+\beta)/w^2$. A large cylinder can pass both cutoffs but loses achronality beyond the antipode. At either vacuum saturation $S_{\rm res}=-\Lambda g$ and $G+\Lambda g=T^Q$; no positive radiation can be moved to the model without losing residual NEC. In an admitted retuning, model plus radiation has the same negative null sum as $G$; moving radiation out leaves a pure constant with the same global flags as the constant-plus-nonnegative-radiation row.

The inequality $T^Q_{kk}\le G_{kk}$ is not a tensor norm bound. Call $G-T^Q$ a **residual**. Strict brackets do allow one tailored canonical scalar per profile: $\psi'=\sqrt N$, $V=\varepsilon(\Pi-N/2)$, $V_{,\psi}=-\varepsilon(\psi''+3H\psi')$ by conservation. The analytic series in $e^{-\nu|r|}$ has nonzero linear field coefficient by strict end positivity, giving smooth inverse and potential extension. $V_{,\psi\psi}\to\varepsilon\nu(3h_\infty-\nu)$ gives $-7h^2/4,8h^2/9$ in the named cosmologies. Physical field and potential are $\psi/\sqrt\kappa,V/\kappa$. No universal potential, inversion at saturation, stability conclusion or realization of $T^Q$ follows.

## 5. Domains and global tests

The flat base substitution, round quotient ($1+U_4\cos\theta>0$ in the time derivative) and polar wedge map preserve the future cone and put (12) on individual Minkowski null lines. Smooth composition on compact images preserves absolute continuity; integrating strict timelike speed excludes shortcuts. $d\lambda=w\,dr$ and fibre speeds squared $\varepsilon$ give affine, nonzero tangents and both infinite ends. Substitution of $T$ gives absolute integrals $2h\int_{-1}^1(1-T^2)^{1/(2p)}dT<4h$ and $\pi(C-K)/(cw_0)$. These magnitudes use the stated normalization.

* Equator: finite-time null exit and missing diamond limits, not globally hyperbolic or complete. Full sphere: every chosen segment realizes distance $\Delta\theta<\pi\sqrt{K/C}<\pi$. No shortcut. Complete slices and conformal speed bounds give Cauchy time here and in the flat cosmology.
* Both static charts lose diamond limits at optical faces. Only the curved patch also loses the fibre ray $t=e^y$, fixed base, $z=0$, at the Poincaré horizon in affine tail proportional to $\int^\infty dZ/Z^2$ with $Z=e^y$. Its quadric limit is $(0,1,0,0)$, not conformal infinity. On the **unwrapped** extension $\rho=0,\tau=\theta$ on the selected line; sphere distance bounds spatial length below by $|\Delta\theta|$, excluding timelike shortcuts. Diamonds still escape at $\rho=\pi/2$. Periodic time invalidates the argument.
* Constant slice curvature preserves all local signs and reconstruction. The conserved full and fibre speeds give $-\varepsilon\dot r^2=E-E_f/w^2$, fibre parameter rate $w^{-2}$. These and base acceleration are bounded on finite intervals. Complete fibres, including lifts of the quadric equation $\mathcal Q''=E_f\mathcal Q$, yield all-type completeness of both flat models and both extensions. A convex-normal first exit precludes smooth extensions. [19, p. 1 Theorem 1, p. 8 §3](https://arxiv.org/pdf/1704.00353v4#page=1) gives continuous inextendibility for the smooth time-oriented, globally hyperbolic complete cosmologies only.
* **R10v6M2.** [25, pp. 3–7 §2.1, Proposition 2.3, Definition 2.4, Theorem 2.5 and Corollary 2.8](https://arxiv.org/pdf/1610.03008v2#page=4) covers proper isometric extensions of equal dimension into connected continuous Lorentzian spacetimes, not just globally hyperbolic interiors. Use its piecewise timelike curves. The lifted optical region is the intersection of two open hemispheres: no antipodes, positive sine weights keep shorter arcs inside, inverse exponential gives the required star domain. The slab is convex. Thus both are future one-connected. A fixed prefix has surplus $\delta>0$ over spatial length. For unbounded elapsed time $s_t$ the minimizing connector gives distance at least $w_*\sqrt{2s_t\delta-\delta^2}$. For bounded time a spatial limit exists in the completion; an interior limit is an endpoint. At each omitted face $w$ diverges or $\cos\rho\to0$ on the lifted wall, so the physical multiplier diverges. Arriving $\delta/2$ early and waiting gives divergent **distance**, not necessarily length of the original curve. Reverse time. This excludes both boundaries required in the alternative by Proposition 2.3, proving continuous inextendibility of the slab and lifted wall only. Neither this nor the full-sphere analysis is certified by the chart root.

## 6. Other primary checks and evidence boundaries

PDF pages unless journal pagination is indicated. I opened the equations and theorem statements; no inference of priority.

* [1, pp. 2–3 (1), Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2) prints strict positivity, requires semiclassical self-consistency and anticipates well below Planck curvature. [2, pp. 4–7 §I.C (1.9)–(1.12)](https://arxiv.org/pdf/gr-qc/9602052v2#page=6) uses reduced perturbations about Minkowski and transverse smearing. Neither is (3). [6, p. 2 (3)–(5)](https://arxiv.org/pdf/2510.13971v2#page=2) assumes bounded invariants and null completeness; [7, p. 5 Theorem 1 (3.4)–(3.5)](https://arxiv.org/pdf/2605.18965v2#page=5) uses complete slices and two null ends with independent endpoint limits, no such curvature assumption. These flat cosmologies meet both; $H/w\to0$ gives $-2\int H^2/w\,dr$, not a residual test. [8, p. 2 (2)–(6)](https://arxiv.org/pdf/hep-th/0602260v2#page=2) reverses potential and slice curvature with base sign, not two anomaly coefficients.
* [9, pp. 2–5 (2), (6)–(7), (10)–(12), (15)–(18)](https://arxiv.org/pdf/1211.4628v1#page=3): expanded first tensor, time minus radial, opposite to crossing null. Residual contribution $-2\alpha[H'''+3HH''+6(H')^2]$. After removing the box term (16) puts his $a_{\rm Nak}$ in the $\beta$ slot, whereas trace and local tensor suggest $-2a_{\rm Nak},2a_{\rm Nak}$. No common normalization or allegation about (15); the logarithmic flow cannot cross $H=0$. [18, pp. 2–3 (6)–(10), (15a)](https://arxiv.org/pdf/0708.0411v2#page=2) retains the undivided Hessian, assumes positive action derivative for divided inequalities and prints the opposite flat scalar sign. At $\beta=0$ our action is $R-\alpha R^2/6$; $J$ is not generally its derivative. [12, pp. 8–9 (2.16), after (2.18), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=8) fixes the vacuum integration constant by pole regularity to half **their** parameter, and $cw_0=1,Y=0$.
* [16, Simon 1990 p. 3730 end §V and §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes quantum origin from small-correction selection. [20, Simon 1992 pp. 1954, 1957–58 (3)–(9), (30)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2): writing $U_2=w''/w$ gives $2HF'-YF=2Hw'''/w-U_2^2+2H^2U_2-3H^4-2uH^2+u^2$. Thus $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ in **(9) only**. The matterless particle-free positive-$\Lambda$ expandable closed branch gives $C=K=\Lambda(1-\gamma_S\Lambda/3)/3$ through first order by (35)–(38), not this bounce. I read the same scans as v6 (`5618b4f4…`, `c57d14a5…`).
* Unit static cylinder entries $-18,-6,3$ in [20] put $-2\beta_S$ in the equation divided by three, against $-6\beta_S$ in (9). The single last contraction of [20, (4)] and [17, v1 p. 7 (2.3)–(2.5)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7) leaves $R_{ab}R^{ab}-2\Box R$, not the one-third trace. On conformally flat metrics the displayed second tensor differs from a third of the first by $R^{cd}R_{cadb}$, by comparison to the **negative** of [30, (60)]. Its divergence is $\nabla_b(R^2/12)$: use $\nabla^a R_{ab}=\nabla_b R/2$ and the Codazzi identity for $R_{ab}-Rg_{ab}/6$ in the Weyl-free contraction. Flat $H=t$ gives 72 at one. Separately [20, (39)]'s printed lapse cross term has denominator cubed, giving weight two rather than one under constant time rescaling. Its unit-lapse variation still supplies $2\partial_t(ww'w'')$ in the first bracket, yielding (9) after combining with the other terms and dividing by $w^3$. These are literal diagnostics, not proposed corrections. [17, pp. 13–16 (3.4)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002v1#page=13) includes closed vacuum energy in radiation, third base $+3X^2$, nonzero velocity division in (3.8); expanding (3.12) via (3.13) keeps the minus on $\widetilde\alpha_3/\widetilde a_0^6$ unlike (3.14).
* [22, lower erratum p. 2695 to (3.3)](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) starts at the universe's beginning; among asymptotically classical solutions only the symmetric bounce gives finite probability, **his** ratio above three. Not ANEC. **Unchecked**: publisher and Harvest 401 for [4](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [11](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [14](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [23](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) and [17 journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339); [15](https://doi.org/10.1016/0370-2693(80)90670-X) HTML and PDF 403. [13] background only. No abstract substitutions.

**Changed evidence.** [R19 v6](frw-classification.md) `5953222a30ed5ec0bd5417a4371af8fc96303b88df59fd74d5b29f3de0d592f2`, not v5 `ea87cbb8…` of the prior pair. §§1, 3.3, 5.1, 5.3 (9)–(11) still agree: its $(a,U,f,F,D,\kappa)$ are $(w,F,f_R,J,S_{\rm res},\eta)$ here; Majorana count $2N_D$. It uses a different norm and the opposite cylinder switch, hence $-90$. Its stronger flat claim needs global residual NEC and both affine ends; I did not re-certify the companion's extensions or bounds.

**Chronology.** [Paper history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/anomaly-classification.md), [statement](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/Challenge.lean) and [proof](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/src/Main.lean) path records retrieved via public API after HTML rate limiting. I hashed public v2–v6 and local reports 1–10, including matching public [9](anomaly-classification.review9.md) `46d406bbdee400b23f7456fcf9924ac33fa93f961203af6f77d42964b726db9c` and [10](anomaly-classification.review10.md) `664b8b27c65fcee1c48a1a107a5a6304d27abb9eb1cdc2dfcc6c176005c50b6b`. Dates in December 2026 UTC are records, not independent timestamps.

| Revision and order | Draft SHA-256 | Agent evidence |
|---|---|---|
| v1 report only | `52415e1b2aded46346daefc804057b06c6f411ff9751f939bf32ac58a56b050a` | 1 minor revision, bytes unconfirmed |
| v2 Dec 12 `09bb91e` | `a0352f9f732453f27e300d1ab804a61826624831644edc5443c1288211faff1a` | 2 favourable, then 3–4 adverse `73387c7`; joint proof export next |
| v3 Dec 12 `fdf8f32` | `fd5c12dc243b5aa9ecd870f7e9e2e6a148752ac69fc0605452bd51872d697123` | Not covered by next pair |
| v4 Dec 13 `8eb2ceb` | `b2d70111f032fa50292479bf3cf8bcdfd79a3a22a3275b8872b28895b8a55d24` | 5–6 held |
| v5 Dec 28 `d5ee605` | `c8a150b04427bca0e50bda7c83f1a8ab3ca9dab2023bd4091356b5844303752b` | 7–8 held |
| [v6 Dec 29 `59de0c0`](https://github.com/benbromhead/alcubierre_metric/tree/59de0c084ec2c6dca199e60b9852d9d95c214abe/research/papers) | `caa958eba796038d134d63740623a9c8c149af9cd1cb6e55c671decda34d0617` | 9–10 held; last public path result |

v7 bound above; no public release inferred. Request records rehashed: [002](../../logs/002-six-draft-review.md) `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b`, [003](../../logs/003-review-requests.md) `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc`, [v6 closeout](../../logs/20261229T050002Z.md#classification-review) `c47b5bb8255b0391567d64ba802e1e5c8a94ab7e67a3255ec637fb0c2fa0c392`.

**Existing evidence only.** All seven [public export](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff) inputs, [SHA256SUMS](../proofs/anec-m2-iff/SHA256SUMS) and [receipts](../proofs/anec-m2-iff/receipts.json) `8877653300bc4723ce77db4ec9b1c252b1ddeeba7b36f7094a2818a787c72fb9` matched this checkout and both input hash maps. [Challenge](../proofs/anec-m2-iff/Challenge.lean) `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`, [Main](../proofs/anec-m2-iff/src/Main.lean) `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6` match existing `proof_status` for `anec-m2-iff`, intact lock. Dec 11 creation 21:48:25 → failed audit 84 21:51:09 (−15, Mathlib manifest warning) → proved 85 21:54:43 → plain 67 finished 21:57:51 → paranoid 71 22:05:24. Both accepted exit 0, nanoda and lean-default plus leanchecker-paranoid, lean4lean, con-leche and con-ron for 71. Public backfill together Dec 12 09:11:40, not public statement-first registration. Historical execution, failed audit and ordering internal-only, not replayable from these bytes. No proof job.

[Toolchain](../proofs/anec-m2-iff/lean-toolchain) v4.35.0; [Lake](../proofs/anec-m2-iff/lakefile.toml), [manifest](../proofs/anec-m2-iff/lake-manifest.json) and reported Mathlib export HEAD agree `56a005855ea17e0b0958f73ec801ae140b0a1679`, inputRev `v4.35.0`. Other resolved prefixes: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. `Statements` is a Main library root importing Mathlib; both principal files import Mathlib directly. [Comparator](../proofs/anec-m2-iff/comparator.json): Challenge versus Main, `MasterConjecture.m2_iff` alone, nanoda enabled, only `Classical.choice`, `Quot.sound`, `propext`.

Lines 1–242 agree. Challenge 13–64 implements the curvature and tensor signs, not a variational sign by comment; 103–134 all-real affine ODE, nonzero null velocity, componentwise AC competitors on nondegenerate compact intervals, strict future and timelike tests a.e., whole-line integral. Smooth ODE bootstrap and constant extension of competitors justify the prose. Lines 154–173 impose smooth Lorentz congruence, timelike $dt$, symmetry and conservation. Lines 181–221 quantify over metric, stress and curve, all sixteen equations everywhere, integrability before sign, trivial admissibility, all-null residual at every point, one map and positive domain factor. No state or global-hyperbolicity cut. Target 253–257 equals Main 6094–6098; 258 is a statement hole. Main 6099–6114 uses `clause_N1` 2621, `clause_A3` 4353, `clause_H3` 5949, `MC_anom_zero` 6066. First conjunct only: no WEC equivalence, strict pointwise sign, specific recipe, global extension, state or scale bound follows from that conjunct alone.

## 7. Dispositions on v7 only

| Request | Decision |
|---|---|
| R10v6M1 | Met, §7 Lake roots and direct imports checked. |
| R10v6M2 | Met analytically for the complete slab and unwrapped wall, not the patch (§5). |
| R10v6P1 | Met, abstract and §6.1 distinguish changed rates and coupling profile; thresholds checked (§2). |
| R10v6P2 | Equation, spin qualification, cylinder shift and conditional splice met; independent Maxwell transport and stress identification open (§1). |
| R10v6P3 | Kernel, locality, matching finite terms and time splice met conditionally. Literal prescription normalization open: R10v7P1, §1. |
| R10v6P4 | Met, components, cylinder and global unknowns separated (§4). |
| R10v6E1 | Retuning, species and occupation arithmetic met as a difference test only (§2). |
| R10v6E2 | Met for the powers, including zero coupling and static SEC (§§2, 4). |
| R1, R10d | Partial: definitions, export, status and pins checked. Obtain historical cache and checker revisions, warning diagnostics and an independent clean pinned replay with logs. |
| R2, S10b | Met locally: numerical scope, field and action dictionary, both scale tests and Planck conversion (§3). |
| R3, R4 | A02-specific slow and proper-image/extension requests not closed here. |
| R5, R6 | Global tensor and realization tests (§4); full sphere separately checked (§5). |
| R7, S10a | Keep signed exceptional-line and static proof distinct, use existing FRW synthesis for shared hypothesis map. |
| R8 | **Open: require a human QFT-on-curved-spacetime specialist before submission**, particularly for both prescriptions, transport and branch/control questions. |
| R9, S10c | Local model, not propulsion, P05, state theorem or replay methodology. |
| R10a / b / c | Reduced normalization only, no allegation about [9]; flat threshold contact and homogeneous seams checked. |
| R10-C1, P4, P4.1 | Local notation table, numbered references and $h\ell$ in (17) checked. |
| R10-P1 / P2 / P3 | Negative multiplier somewhere, strict scalar realization with smooth ends, cuts and covers checked separately. |
| R10v4M1 / M2 / M3 | Four named recipes only; both Simon scans; generic block and vector labels separated. |
| R10v4P1 / P2 / P3 | Printed-equation dictionary only; transfer versus law change; two-sided lines and incomplete wall with AdS fibres. |
| R10v4P4 / P5 | Expanded [9], opposite scalar in [18], versions [10], [12] and current R19 convention checked. |
| R10v5M1 / P1 / P2 | Suprema, negative-coupling subclass and non-exclusion of states explicit. |
| R10v5P2a / P2b | Maxwell upper and scalar lower limiting roots, not controlled branches. State qualifications as for v6P2–3. |
| S01a / b / c / d | 18 unattained; two cuts; no allegation; contraction only. S01.1–7 correspond to a, d, R6, b, R5, R2, c. |
| S10d / e | Scope, local key and numbered references met; not a series-wide style approval. |
| S11a / a.1 | Originals open; lower erratum checked. |
| S11b / b.1 / b.2 / b.3 / b.4 | Closed continuation and Jordan comparison checked; Parker–Simon v1 only; Simon printed discrepancies, divergence and lapse diagnostics (b.2a–d) remain edition-sensitive; [5] checked through branch rejection. No half-ray or subtracted proxy for the whole-line tensor. |
| S12a / b / c | Physics role only; require separate same-digest correctness calculation. Ordered evidence and runnable tensor check, not replay. Preserve prior dissent and holds. |

S10.1–10 correspond to R3, S10a/R7, S10c/R9, R1/S12b, S12a–c/R8, R2, S10d, S10e, S11a–b, S10c. No disposition of sibling-specific R11–R19, S02–05 or S08. No automated clearance.

### Separate analytical cross-check outside v7

For the review lead's flat $w=(\cosh(ht)+q)/(1+q)$, $0\le q\le1$, $h>0$, $(a,b,\Lambda/h^2)=(2/5,9/10,3/10)$, write $x=ht$, $v=1/(\cosh x+q)$ (not the slice variable $u$), $D=1-q^2$. Then $X/h^2=1-2qv-Dv^2$, $Y/h^2=qv+Dv^2$, $5f_R=-3+12qv+4Dv^2$. Substituting $v'=-Hv$ in (10) gives **yes**:
$$
\Pi/h^2=3/10+6qDv^3/5+9D^2v^4/10,\qquad N/h^2=6Dv^2(qv+Dv^2)/5.
$$
The residual is positive constant plus nonnegative dust and radiation, 1110; $G,T^Q$ fail all four. $D_\star\sup|R|=54/5$ already excludes a joint pass. For $I_n=\int_{\mathbb R}v^n\,dx$, integrate the derivative of $(H/h)v^n$ to get $nI_n=(2n+1)qI_{n+1}+(n+1)DI_{n+2}$. The affine Hessian boundary vanishes. Using $n=3,2$ in $-2\int f_R Y\,dt/w$ yields
$$
\mathcal I(S_{\rm tr})=-\tfrac65 h(1+q)q(I_2-qI_3).
$$
Since $v^2(1-qv)>0$, this is zero exactly at zero, negative otherwise, including $q=1$ without dividing by $D$. This is a separate calculation, not a v7 assertion or receipt.

## 8. Independent executable check

I executed the following block with fresh globals in isolated Python eval. Equivalent command: `python3 -` with the block on standard input, assertions enabled, standard library only. Observed output follows. Assumptions: four-dimensional warped metric, fibre Ricci $2\varepsilon j\gamma$, normalized local warp $w(r_0)=1$ by absorbing its value into the fibre (so `u0` is the actual slice contribution), unit limiting rate for profiles. `a,b` in the code are signed dimensionless coefficients. The order-five ordinary Taylor jets evaluate (1) and the crossing partner directly using the connection, not a Lean run. Rational substitutions are **checks**, not proofs of extrema or of all identities; the affine sign arguments are above. Decimal output is rounded.

```python
from fractions import Fraction as F
from math import pi, sqrt, floor

# Ordinary Taylor coefficients, order 5: differentiate curvature twice and check divergence.
n = 6
class Jet(tuple):
    def __add__(x,y): return Jet(a+b for a,b in zip(x,j(y)))
    __radd__ = __add__
    def __neg__(x): return Jet(-a for a in x)
    def __sub__(x,y): return x + (-y)
    def __rsub__(x,y): return (-x) + y
    def __mul__(x,y):
        y = j(y)
        return Jet(sum(x[i]*y[k-i] for i in range(k+1)) for k in range(n))
    __rmul__ = __mul__
    def __truediv__(x,y):
        y = j(y); t = []
        for k in range(n): t.append((x[k]-sum(t[i]*y[k-i] for i in range(k)))/y[0])
        return Jet(t)
    def d(x): return Jet([i*x[i] for i in range(1,n)]+[F(0)])
def j(a): return a if isinstance(a,Jet) else Jet([F(a)]+[F(0)]*(n-1))
def solve(w,H0,u0,e,A,B):
    H = w.d()/w
    u = j(u0)/(w*w)
    assert H[0] == H0 and w[0] == 1
    X = H*H+u; Y = H.d()-u
    # Christoffel contraction: trace of radial connection = 3H;
    # fibre Ricci = intrinsic + (H'+2H^2)+3H^2-2H^2 times signed block.
    rr = -3*H.d()-3*H*H
    rf = e*(2*u+H.d()+3*H*H)
    R = -e*rr+3*rf
    sq = rr*rr+3*rf*rf
    box = -e*(R.d().d()+3*H*R.d())
    def source(m,r,k):
        G = r-m*R/2
        H1 = 2*k-2*m*box+m*R*R/2-2*R*r
        H3 = m*r*r-2*R*r/3-m*sq/2+m*R*R/4
        return G,-e*A*H1/6,-e*B*H3
    # In the fibre take a unit crossing partner of squared norm e.
    a = source(-e,rr,R.d().d()); b = source(e,e*rf,-H*R.d())
    for i in range(3): assert (a[i].d()+3*H*(a[i]+b[i]))[0] == 0
    P = a[0]-a[1]-a[2]; N = P+b[0]-b[1]-b[2]
    U = 2*X+Y
    assert (R-6*e*U)[0] == (a[0]+b[0]+2*Y)[0] == 0
    assert (P-3*X-3*A*(U*Y-2*H*U.d())+3*B*X*X)[0] == 0
    assert (N+2*Y-2*A*(U.d().d()-H*U.d()+2*Y*U)-4*B*X*Y)[0] == 0
    return P[0], N[0], (N+a[2]+b[2])[0], (1-2*A*U)[0]

def warp(H):
    t=[F(1)]
    for k in range(5): t.append(sum(t[i]*H[k-i] for i in range(k+1))/(k+1))
    return Jet(t)
def power(T,p):
    H=[T]
    for k in range(4): H.append(p*((k==0)-sum(H[i]*H[k-i] for i in range(k+1)))/(k+1))
    return warp(H)
for e in (-1,1):
    solve(Jet(map(F,[1,-2,4,-5,9,-8])),-2,F(3,4),e,F(-3,5),F(5,7))
    for i in range(5):
        T=F(i,5); z=1-T*T; x=F(13,37); a=F(3,25); b=F(31,50)
        for d in [0,F(1,100),-F(1,100)]:
            P,N,nt,f=solve(power(T,1),T,x*z,e,a+d,b+d)
            rad=6*(1-x*x)*d*z*z
            assert P == F(57,50)-3*d+rad and N == 4*rad/3
        for p in map(F,['1/5','3/2','9/5','2','8/3','3','7/2']):
            a = 1/(2*p*min(3-p,2*p-3)) if F(3,2)<p<3 else F(1)
            P,N,nt,f=solve(power(T,p),T,0,e,a,a)
            assert nt == p*z*(-2+4*a*p*((3-p)*z+(2*p-3)*T*T))
            if p==2: assert nt==f==0 and N==2*T*T*z and P==3-3*T**4/4
print('both signs: blocks, conservation, retuning, transfer and exceptional point OK')
print('occupation',6*(1/x**2-1)/1440,'vector switch',4*(2+x)*F(-3,10))
p=1+sqrt(6)/3; b0=1/(2*p*(3-p)); m=p/(3*p+1)
print('thresholds',*(round(v,8) for v in (b0,1/(2*(p+(2-p)*m)),1/(2*(p*(3-p)-1)))))
print('vacuum ratios',2*b*(x+(1-x)/4),round(2*b0*m,9))
print('count minima',floor(216*pi/5)+1,floor(360*pi*4*p*p*b0)+1)
for q in (F(0),F(1,5),F(2,3),F(1)):
    D=1-q*q
    for i in range(5):
        v=F(i,5); ch=(1+v*v)/(1-v*v); sh=2*v/(1-v*v); u=1/(ch+q)
        w=Jet([F(1),sh*u,ch*u/2,sh*u/6,ch*u/24,sh*u/120])
        P,N,nt,f=solve(w,sh*u,0,1,F(2,5),F(9,10))
        assert P==F(3,10)+6*q*D*u**3/5+9*D*D*u**4/10
        assert N==6*D*u*u*(q*u+D*u*u)/5 and 5*f==-3+12*q*u+4*D*u*u
print('outside v7: 20 exact shifted-cosh substitutions OK')
```

```text
both signs: blocks, conservation, retuning, transfer and exceptional point OK
occupation 5/169 vector switch -522/185
thresholds 0.23257654 0.26764013 0.43484692
vacuum ratios 589/925 0.131010205
count minima 136 3472
outside v7: 20 exact shifted-cosh substitutions OK
```
