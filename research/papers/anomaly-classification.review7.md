# A01 / R10 v5 · Independent correctness review 7

<!-- review: correctness c8a150b04427bca0e50bda7c83f1a8ab3ca9dab2023bd4091356b5844303752b -->

**Agent verdict: the classification and the stated analytical results survive. Hold external submission.** I found no broken implication, sign error, missed ray or failed energy-table entry on the stated hypotheses. One optional wording change below. This is a mathematical agent assessment, not peer review, a fresh Lean replay or specialist approval. It says nothing about the existence of a compatible quantum state.

**Reviewed bytes.** [A01, revision 5](anomaly-classification.md), 806 lines, 65,049 bytes, SHA-256 `c8a150b04427bca0e50bda7c83f1a8ab3ca9dab2023bd4091356b5844303752b`. I checked that digest and the preceding `b2d70111f032fa50292479bf3cf8bcdfd79a3a22a3275b8872b28895b8a55d24`. Equation and reference numbers below follow v5. The **new optimization in §3 is not in v5**. The independent executable calculation in §8 starts from an orthonormal noncoordinate frame, not either earlier report's code.

**R10v5M1 · optional precision, abstract.** Write “the two suprema $D_\star\sup\lvert R\rvert$ and $D_\star\sup\lvert Y''/Y\rvert$ each exceed one” in the sentence naming the four prescriptions. The current cutoff reading is supported by §6.1, but a pointwise reading fails: $R<0$ in the static examples and $Y''=0$ at $\xi=1/3$ in all of them. Keep the specific numerical range, negative infimum, two-sided line, chart cuts and model limitations. No need to make the sharper result below a premise of Theorem 1.

| Symbol | Meaning in this report |
| --- | --- |
| $\varepsilon,j,r,w$ | Base sign, slice indicator, unit base coordinate, positive warp in (4) |
| $\alpha,\beta;A,B;D_\star$ | Physical Einstein-unit coefficients; signed $\varepsilon(\alpha,\beta)$; maximum absolute coefficient |
| $H,u,X,Y,F$ | $w'/w,j/w^2,H^2+u,H'-u,2X+Y$; prime is a base derivative |
| $G,T^Q,S_{\rm res},S_{\rm tr}$ | Total, local model, residual $G-T^Q$, transferred right-hand side |
| $\Pi,N$ | Residual base component and coefficient of $(v^r)^2$ on null vectors |
| $f_R,J$ | $1-2AF$, $f_R-2BX$ |
| $h,\mu,p;b_\star$ | Flat asymptotic and transition rates, ratio $\mu/h$; $Bh^2$ |
| $w_0,c,K,C;x_c,q_c$ | Curved central radius, rate, $w_0^{-2},c^2$; $K/C,(B+5A)/(B-A)$ |
| $h_\infty,\nu,\xi,z_\star$ | Positive limiting rate, transition rate, $\tanh^2(\nu r),1-\xi$ |
| $L,M$ | Flat and curved affine brackets $N/Y$ respectively; subscripts 0, 1 denote their endpoints |
| $\theta,\lambda,k$ | Optical base variable, affine parameter, tangent in (11)–(12) |
| $\psi,V$ | Tailored canonical field and potential |
| $\ell_{\rm P},\kappa,\eta$ | Planck length, $8\pi G_{\rm N}$, coefficient of the **full** matter-side curvature-squared integral |
| $a,b,t_\star,p_\star,\mathcal D$ | $A/D_\star,B/D_\star,D_\star h^2$, optimizing rate ratio, larger of the two diagnostics (§3) |

## 1. Tensor signs and coefficient cover

A prescribed metric fixes **both** $G$ and its residual. The curvature convention gives mixed Ricci eigenvalues $3\varepsilon(X+Y)$ and $\varepsilon(3X+Y)$, the latter with multiplicity three. The base-minus-fibre difference times $-\varepsilon$ is $-2Y$. In $H^{(3)}$ multiply this by the eigenvalue sum less $2R/3$, i.e. by $-2\varepsilon X$. In $H^{(1)}$ the Hessian contributes $2(R''-HR')$ and the Ricci term $4RY$. Restoring metric terms gives

$$
S_{\rm res}=N\,dr^2+\varepsilon(N-\Pi)g,\qquad
\Pi=3X+3A(FY-2HF')-3BX^2,
\quad N=-2Y+2A(F''-HF'+2FY)+4BXY.
$$

All signs in (7)–(10) follow, including reversal of **both** coefficients rather than the Einstein term. Fibre-null vectors in a static geometry saturate; there is always a null vector with unit base component. The only possible divergence component is $-\varepsilon(\Pi'+3HN)$. Its quadratic part cancels by $X'=2HY$, the derivative part by $F'=4HY+Y'$, even at $H=0$. The frame calculation below checks this independently, including fibre components and traces.

**Flat.** Substituting $F=2H^2+H'$ leaves $H'''+3HH''+6(H')^2$ inside the $2A$ term. The bracket is affine with endpoints (15); a negative limit already fails at a finite point. Positivity of $Ap(3-p)$ and $B+Ap(2p-3)$ is necessary. Adding $A(3-p)(2p+3)>0$ to the latter gives $B+9A$. Conversely (17) loses at most $9As$ or $11\lvert A\rvert s$ respectively from that sum, less than half. Its dimensionless expression is **$h\ell$**, not $h^2$; the inequalities $U_0h^2,(B+9A)h^2>1$ and $2<p<4$ secure strict margins. This proves necessity only for the profile. For general flat cosmology at $\alpha=0$, §6.2 separately excludes even touching either positive-$\beta$ threshold: two intervening levels cannot be traversed upwards, so one exponential tail would have finite $\int w\,dt$. This contradicts constant nonzero $w\dot t$ on an all-real affine geodesic. Now $H'\le0$ (direct for $\beta\le0$); any nonzero $H$ forces the same contradiction. No division at a plateau.

**Curved.** $X+Y=C$ gives $F'=2HY$. The derivative bracket before multiplying by $2A$ and after dividing by $Y$ has endpoints $4C+2K,-2C$. Thus (20) gives $(M_0,M_1)=(q_c,4/q_c)$. For $\alpha=0$ choose $\varepsilon=\operatorname{sgn}\beta$; on $\beta=-9\alpha\ne0$ choose $-\operatorname{sgn}\alpha$. Elsewhere away from zero use the flat sign of $\beta+9\alpha$. At zero integrate the residual NEC; Minkowski is nonvacuous. In the homogeneous alternative the closed inner cone has $L_0=26/3,L_1\ge2/3$, including the seam, and the outside has $M_0>2/3,M_1>74/3$. Neither curvature control nor continuous parameter selection at the origin follows.

## 2. Global checks, distinguished line versus spacetime

The round pullback follows from the nested unit-vector recursion and $m(P,P)=(\cos\theta+U_4)(\cos\theta-U_4)$; the denominator is positive. In the curved static map the planar radius is $e^y$, yielding $e^{2y}(dy^2+d\theta^2)$. The flat maps replace just the base coordinate. Each sends the timelike time vector into the future cone (round numerator $1+U_4\cos\theta$), hence preserves that cone. The fibre velocities in (12) have squared speed $\varepsilon$: the curved paths are a great circle and $t=\tan\theta,e^y=\sec\theta$ with $y_{\theta\theta}=e^{-2y}t_\theta^2$. Differentiation gives $\ddot r=-H/w^2$, $\ddot\theta=-2H/w^3$, canceling the connection terms. $d\lambda=w\,dr$ and the positive lower warp bound give both infinite affine tails. Each image lies on a single Minkowski null line. Smooth composition on a compact curve image preserves absolute continuity; integrating strict timelike speed a.e. rules out every competitor in (3), without a global inverse assumption.

Since $G_{kk}=-2Y/w^2<0$, absolute integrability follows by substituting $\tanh(\nu r)$: the unsigned values are $2h\,\mathrm B(1/2,1+1/(2p))<4h$ and $\pi(C-K)/(cw_0)$, respectively (Euler beta function). Equality $C=K$ loses strict negativity. These are the affine normalizations of (11).

| Domain | Other geodesics and extendibility | Causality |
| --- | --- | --- |
| Flat cosmology | All complete; smooth and continuous inextendibility | Globally hyperbolic |
| Hemisphere | Finite affine exit at the equator; smoothly extendible | Noncompact diamonds near the equator |
| Full round extension | All complete; smooth and continuous inextendibility | Globally hyperbolic; selected segments strictly below antipodal length |
| Flat static slab | All complete; smoothly inextendible, continuous case unchecked | Noncompact diamonds at finite optical distance |
| Poincaré-fibre wall | Finite affine exit at fibre horizon; smoothly extendible | Noncompact diamonds at wedge faces |
| Lifted wall | All complete; smoothly inextendible, continuous case unchecked | Noncompact diamonds at $\rho=\pi/2$; selected line still achronal |

In the hemisphere a nearby point can reach the missing equator in a bounded cosmic-time interval. In the wedge the fixed-base fibre geodesic $t=Z=e^y,z=0$ has finite tail proportional to $\int^\infty dZ/Z^2$ and tends to $(0,1,0,0)$ on the quadric. These cuts are not the infinite-affine endpoints of (12). On the sphere the distance is $\Delta\theta<\pi/(cw_0)<\pi$. On the unwrapped AdS fibre the selected point is at $\rho=0,\tau=\theta$; the optical spatial map $(\sin\rho\,e^{i\varphi},\cos\rho\,e^{i\theta})$ pulls back the round metric. Hence any spatial competitor has length at least $\lvert\Delta\theta\rvert$, whereas timelikeness requires strictly less. Periodic AdS time would not suffice. Both extensions preserve all local tests and the selected integral, not necessarily the chart hypotheses.

For complete fibres the first integral $-\varepsilon\dot r^2=E-E_f/w^2$ bounds base speed, and the fibre parameter rate $w^{-2}$ stays bounded. Thus base position and acceleration stay bounded on finite intervals, and fibre data extend, including on the lifted quadric where the ambient acceleration is $E_f$ times position. A proper smooth extension would give a finite first exit in a convex normal neighbourhood. On complete cosmological slices the conformal speed bound implies spatial convergence at any finite interior time endpoint, hence cosmic time slices are Cauchy. Only there do I apply [19]. Nothing here supplies a globally hyperbolic full-plane theorem.

## 3. Separate analytical lead: sharp simultaneous flat-profile test

**Confirmed, including the equality conditions.** This is an optimization over all signed coefficients and positive rates in (15), not over arbitrary metrics. Take nonzero $D_\star$, so $\max(\lvert a\rvert,\lvert b\rvert)=1$. The endpoint constraints are

$$
2t_\star a p(3-p)\ge1,\qquad 2t_\star[b+a p(2p-3)]\ge1,
\qquad \mathcal D=t_\star\max(12,6p,4p^2).
$$

- $p=3$ is impossible. For $0<p\le3/2$ one needs $a>0$ and the second bracket is at most one. For $p>3$ one needs $a<0$ and the same bound applies. So $\mathcal D\ge6$ on these parts.
- For $3/2<p<3$ both brackets are maximized simultaneously by $a=b=1$. Even ignoring the amplitude, the derivative cost obeys
$$
4p^2t_\star\ \ge\ \max\left(\frac{2p}{3-p},\frac{2p^2}{1+2p^2-3p}\right).
$$
The first expression increases; the second has derivative $2p(2-3p)/(1+2p^2-3p)^2<0$. Their sole intersection here is $p_\star=1+\sqrt{2/3}$ from $3p^2-6p+1=0$. At this point $\sqrt3<p_\star<2$, so the amplitude is strictly smaller than the derivative cost. The minimum is therefore
$$
\boxed{\mathcal D_{\min}=\frac{2p_\star}{3-p_\star}=\frac{8+3\sqrt6}{5}},\qquad
A=B=D_\star,\qquad D_\star h^2=\frac1{2p_\star(3-p_\star)}=\frac{12-3\sqrt6}{20}.
$$

Both brackets must attain their upper bounds, forcing the indicated signed coefficients and scale product. $L_0=L_1=0$ gives $N\equiv0$, **not** a strict residual example. By conservation and the limiting base value, $\Pi=3h^2(1-t_\star)>0$, so $S_{\rm res}=-\varepsilon\Pi g$. Here $D_\star\sup\lvert R\rvert=(36-9\sqrt6)/5$, $\inf f_R=(-7+3\sqrt6)/5>0$, $\inf J=-13/5+9\sqrt6/10<0$. The total contraction remains strictly negative. For strict endpoint brackets increase $t_\star$ arbitrarily little at the same ratio and coefficient direction: the same infimum, no minimum. This does not optimize the FRW synthesis's different norm.

## 4. Regime, source transfer and energy tests

Use the unit geodesic base, not a boosted frame. $R_{abcd}R^{abcd}=12[(X+Y)^2+X^2]$; the absolute mixed Ricci splitting is $2Y$ on these profiles. For $Y>0$ at all finite points, $Y''/Y=2\nu^2(3\xi-1)$. A uniform relative test is $D_\star\lvert Y''\rvert\le\delta Y$ with $\delta<1$ (requiring $Y''=0$ at zeros). The absolute ratio supremum $4\nu^2$ is not $\|Y''\|_\infty/\|Y\|_\infty=2\nu^2$. The analogous first-derivative values are $2\nu$ and $4\nu/(3\sqrt3)$. I used global extrema, not samples.

| Profile | $\sup\lvert R\rvert$ | $\sup\lvert Y''/Y\rvert$ | $\inf f_R$ | $\inf J$ |
| --- | --- | --- | --- | --- |
| Flat | $6h^2\max(2,p)$ | $4p^2h^2$ | $1-2h^2\max(Ap,2A)$ | $1-2h^2\max(Ap,2A+B)$ |
| Curved | $12C$ | $4C$ | $1-2\max(A(C+K),2AC)$ | $1-2\max(A(C+K)+BK,(2A+B)C)$ |

These follow from $F=h^2[p+(2-p)\xi]$ or $C+K+(C-K)\xi$; $\xi=1$ alone gives an unattained extremum. In (17), $2\lvert A\rvert p\lvert3-p\rvert h^2\ge1$ gives scaled tests $>3,>4$. In general (15) the derivative **alone** can shrink: at $A=B=1,h^2=2,p=1/5$ I get $(L_0,L_1)=(62/25,46/25)$, $(24,8/25)$ for the tests, floors $(-7,-11)$. At $h^2=1/p$ the brackets are $10-4p,4/p+8p-14$ and the tests $12/p,4p$ for small $p$. Neither is a small-and-slow example.

Adding the centre constraint of (19) to $2+x_c$ times its tail constraint eliminates $A$ and gives $BC\ge(3+x_c)/(4(1+x_c))>1/2$: the scaled tests exceed 6 and 2. Equality at fixed $x_c$ requires $AC=(1-x_c)/(4(1+x_c)), BC=AC+1/2$; $N=0,\Pi=3C(1-BC)>0$, $\inf f_R=2x_c/(1+x_c)$ and $\inf J=-6AC$. In (20), $D_\star=B$, $24BK=q_c+7+10/q_c\ge7+2\sqrt{10}$, with derivative cost one third that and $\inf J=-(q_c^2+q_c+2)/(2q_c)$. At $A=0$ this is $\lvert\beta R\rvert\in[27/2,18)$, derivative cost 6, $f_R=1$, $-2<J\le-1/2$. The homogeneous flat costs are $(48,256/3)$ in $\lvert\alpha\rvert$ units, $\min f_R=-15$, $\inf J=\min(-15,-11-6B/A)$. Homogeneous curved costs are $(96,32)$ in $\lvert\beta\rvert$ units, $\inf J=-15-32A/B$; $A/B=1/28$ gives the genuine finite zero of $f_R=(1-2\xi)/7$. These profile exclusions cannot answer the unrestricted simultaneous question.

**Field normalization and transfer.** Taking the trace gives $\alpha\Box R-\beta E_4/2$. With $\hbar=c_{\rm light}=1$, $\ell_{\rm P}^2=G_{\rm N}$, real scalar, Dirac and Maxwell counts $N_s,N_D,N_v$ and the [12] schemes,
$$
(\alpha,\beta)=\frac{G_{\rm N}}{360\pi}(N_s+6N_D+v_{\rm vec}N_v,\ N_s+11N_D+62N_v)+(-96\pi G_{\rm N}\eta,0).
$$
One Dirac counts as two Majoranas. The vector slot $v_{\rm vec}$ is $+12$ or $-18$ as quoted, not a universal prescription. No nonempty list has $\beta\le0$. The inverse-metric Euler derivative of the full $R^2$ integral per volume is $-H^{(1)}$, so the $-2$ stress convention adds $2\eta H^{(1)}$, shifting $\alpha$ by $-12\kappa\eta$ (half action: $-48\pi G_{\rm N}\eta$). Equivalently the Weyl variation is $-12\int\sqrt{-g}\,\sigma\Box R$. Increasing $\eta$ by $N_v/(1152\pi^2)$ mimics the $+12\to-18$ switch; decreasing by that compensates it. Multiplying the joint tests by $\ell_{\rm P}^2/D_\star$ requires $N_s+11N_D+62N_v>6480\pi$ for both Planck tests below one in tuned (20), $N_s>30720\pi$ for the unshifted scalar-only homogeneous flat pair. Neither means well below one or small on the coefficient scale.

A shift with Einstein operator fixed requires a new NEC test. Moving the term to the left **changes the operator but not the solution or residual**: $G+\alpha H^{(1)}/6=S_{\rm tr}=S_{\rm res}-\beta H^{(3)}$. The null projection for the residual is $J R_{kk}-d^2 f_R/d\lambda^2$; for the transferred source replace $J$ by $f_R$. The endpoint derivative $-2AF'/w$ vanishes separately; bounded multipliers and brackets and integrability of $R_{kk}$ give absolute convergence. On strict profiles $\int JR_{kk}>0$ forces $J<0$ somewhere even if $f_R>1$; this proves neither a crossing nor instability. At $Ah^2=Bh^2=3$, $p=8/3$, the normalized mean of $\xi$ is $\mathrm B(3/2,19/16)/\mathrm B(1/2,19/16)=8/27$. Averaging $-15+4\xi$ and $-15-2\xi$ gives ratios $-373/27,-421/27$ to the negative total, so **both other averages are positive**. This is not order reduction.

**Global energy verdicts.** Entries are NEC, WEC, DEC, SEC in order. A no means failure somewhere, a question mark no implication from the named assumptions. Given NEC the other tests are nonnegativity of $(\Pi,2\Pi-N,3N-2\Pi)$ cosmologically or $(N-\Pi,N-2\Pi,2\Pi-N)$ statically by the principal pressures. Subscript 0 on tensors means centre.

| Tensor / class | NEC | WEC | DEC | SEC |
| --- | --- | --- | --- | --- |
| $G$ or $T^Q$, $Y>0,N\ge0$ witnesses | no | no | no | no |
| All three, zero Minkowski control | yes | yes | yes | yes |
| Residual, flat (17) or homogeneous, cosmology | yes | $b_\star\le1$ | $b_\star\le1$ | $b_\star\ge1$ and $3N_0\ge2\Pi_0$ |
| Residual, same flat, static | yes | $b_\star\ge1$ and $N_0\ge\Pi_0$ | $A<0$ | $b_\star\le1$ |
| Residual, curved (20) or homogeneous, cosmology | yes | no | no | yes |
| Residual, curved (20), static | yes | $q_c\le4/3$ or $q_c\ge2$ | $q_c\le5-\sqrt{17}$ or $q_c\ge5+\sqrt{17}$ | no |
| Residual, curved homogeneous, static | yes | yes | yes | no |
| Residual, both equality cases above, cosmology / static | yes / yes | yes / no | yes / no | no / yes |
| Residual, both slow flat cases, cosmology / static | yes / yes | no / yes | no / yes | yes / no |
| $S_{\rm tr}$, equal-positive homogeneous flat cosmology | yes | yes | yes | no |
| $-\beta H^{(3)}$, same transfer | no | no | no | no |
| Residual, general law | yes | ? | ? | ? |
| $G$ or $T^Q$, general law | ? | ? | ? | ? |

- In a crossing-null direction the first row fails at each point since $-2Y-N\le-2Y<0$; the stronger conditions each imply NEC. This is a contraction comparison, not tensor-norm dominance. In the transfer row $B$ is omitted at fixed geometry giving $L=26/3+64\xi$ and $\Pi_\infty=3h^2$ for that tensor. The remaining term has null coefficient $-4BXY$ off centre.
- Flat $\Pi_\xi=-3h^2L/2$, $\Pi_0=3Ah^4p^2$, $\Pi_\infty=3h^2(1-b_\star)$. For $p>2$, $3N-2\Pi$ and $N-\Pi$ are concave for increasing $L$, decreasing otherwise. For $A<0$ the base component stays negative; for $A>0,p<3$, $2\Pi-N$ starts positive and is concave for decreasing $L$, decreasing otherwise. The slow rows instead have $N_0-2\Pi_0>0$ and $\Pi_\infty<0$; $(m_\star N-2\Pi)_\xi/h^2=(3-m_\star p)L+m_\star p(1-\xi)L_\xi>0$ for $m_\star=1,3$ in their stated ranges. No extrapolation of the fast rows to all (15).
- Curved (20) gives $M=q_c(1-\xi)+4\xi/q_c$, $\Pi_\xi=-3KM/2$, $\Pi_\infty/K=-(q_c^2-5q_c+10)/(2q_c)<0$. Cosmological SEC has positive endpoints and derivative $3K(1-\xi)M_\xi$. Static DEC increases from a value with sign $q_c^2-10q_c+8$; static WEC minimizes at the centre for $q_c\le\sqrt8$ with sign $(3q_c-4)(q_c-2)$, otherwise at the quadratic vertex with sign $q_c^2-5q_c+10-8/(q_c^2-4)>0$. Homogeneous curved $\Pi_0/K=3(1+3AK-BK)<0$ and decreases. The equality rows are constant multiples of the metric. These are endpoint and vertex arguments, not a parameter grid.

**Realization.** With strict brackets $\psi'=\sqrt N$, $V=\varepsilon(\Pi-N/2)$ reconstruct the residual exactly, and conservation gives $V_{,\psi}=-\varepsilon(\psi''+3H\psi')=\Box\psi$. Since $1-\xi=4s_e^2/(1+s_e^2)^2$ with $s_e=e^{-\nu\lvert r\rvert}$, the positive tail bracket gives an analytic $d\psi/ds_e$ with nonzero limit. Inverting gives smooth endpoints and $V_{,\psi\psi}\to\varepsilon\nu(3h_\infty-\nu)$, hence $-7h^2/4$ versus $8h^2/9$ for the indicated cosmological powers. No universal potential, model-term state, stability or endpoint inversion at $N\equiv0$ follows.

## 5. Primary-source audit

I opened the following texts at the cited locations. Pages are PDF pages except journal pagination for the scans. Agreements are local to the stated equations, not an independent validation of the papers or a priority finding.

- [1. Graham–Olum](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3, Condition 1 and validity discussion: self-consistent semiclassical gravity, curvature well below Planck. [2. Flanagan–Wald](https://arxiv.org/pdf/gr-qc/9602052v2#page=6), §I.C, (1.9)–(1.12): Minkowski perturbations, reduced-order equations and transverse smearing. Neither is the unrestricted unsmeared model here.
- [3. Urban–Olum](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 7–8, (28)–(32), (37)–(42): $\bar I=H^{(1)},\bar H=-H^{(3)}$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ before absorption; localized small-amplitude conformal change, no residual test. [5. Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1#page=9), pp. 9, 14–15, (2.13a,b), (4.1)–(4.4): opposite third tensor with compensating sign, $+12$ vector weight; closed homogeneous isotropic state allows radiation in addition to the conformal vacuum.
- [6. Burwig–Easson](https://arxiv.org/pdf/2510.13971v2#page=2), (3)–(5), bounded curvature and null completeness; [7. same authors](https://arxiv.org/pdf/2605.18965v2#page=5), Theorem 1, (3.2)–(3.5), complete flat/open slices, both affine ends, lower limit and independent endpoints. Our nonstatic flat cosmologies meet both sets, $H/w\to0$ and the total is $-2\int H^2/w\,dr$; neither result yields the residual test. [8. Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2#page=2), (2)–(6): their base sign is $-\varepsilon$; reverse potential and slice curvature, not two anomaly coefficients.
- [9. Nakayama](https://arxiv.org/pdf/1211.4628v1#page=2), PDF pp. 2–5, (2), (6)–(7), (10)–(12), (15)–(18): the **expanded** first tensor gives time minus radial $12[H'''+3HH''+6(H')^2]$, opposite the radial null contraction. Once the box term is removed, (16) puts his $a$ in the $\beta$ slot only there. The displayed trace and transformed local tensor would give $-2a$ and $2a$ respectively. Directly the radial minus time mixed difference for $-H^{(3)}$ is $4H^2H'$. No common identification, adjudication of (15), or transfer of a logarithmic flow through a zero of $H$.
- [10. Asorey–Gorbar–Shapiro v1](https://arxiv.org/pdf/hep-th/0307187v1#page=5), pp. 5–6, (12)–(15): the **negative** Weyl derivative gives positive 12. [21. Carlson et al. v5](https://arxiv.org/pdf/1607.01699v5#page=13), (2.9a)–(2.13): minus inverse-metric derivative, half coefficient in the action gives a single coefficient in the stress. [12. Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–9, (2.3)–(2.10), (2.16) and after (2.18), p. 11 (2.27)–(2.28): trace match $(\kappa d_{\rm HHR},2\kappa a_{\rm HHR})$, vector and Majorana conventions as above, no Lorentzian action sign imported. Pole regularity sets their integration constant to half their counterterm parameter; the round continuation has $cw_0=1$, not $Y>0$.
- [16. Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI, scan `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`: quantum origin alone versus an additional small-correction prescription. [20. Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954, 1957–58 (6)–(9), (30)–(38), scan `c57d14a515a038219b0a60611795dfa8e028d5ce5420760ef5034be2e453ea4e`. I checked (9) visually: putting $Q_w=w''/w$ gives $2Hw'''/w-Q_w^2+2H^2Q_w-3H^4-2uH^2+u^2=2HF'-YF$ and the second bracket is $X^2$. Thus $\alpha=6(\alpha_{\rm S}+\beta_{\rm S}),\beta=-\gamma_{\rm S}$ **in that equation**. With the particle-free state, no matter, closed slices, positive $\Lambda$ and perturbative expandability, (35)–(38) give $\widetilde\Lambda=\Lambda(1-\gamma_{\rm S}\Lambda/3)$ through first order and $C=K$. Not the unreduced witnesses.
- [17. Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=13), pp. 13–16 (3.4)–(3.15): third base component $+3X^2$, first-order radiation plus $\Lambda$, explicit nonzero velocity in (3.8). Expanding (3.12) using (3.13) gives $-\widetilde\alpha_3/\widetilde a_0^6$ versus the plus printed in (3.14); no reliance on that correction or extrapolation to the journal. [18. Santos et al.](https://arxiv.org/pdf/0708.0411v2#page=2), pp. 2–3 (6)–(10), (15a): Hessian in undivided Jordan equation, positive action derivative assumed for inequalities, opposite displayed flat scalar sign. Here $\beta=0$ gives $R-\alpha R^2/6$, but $f_R$ can vanish and $J$ is not generally an action derivative.
- [19. Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353v4#page=1), Theorem 1: smooth (at least $C^2$), time-oriented, timelike complete and globally hyperbolic, as in §2 above. [22. Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), p. 2695 lower correction to (3.3), scan `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`: beginning-of-universe lower limit, finite probability only for the time-symmetric bounce among asymptotically classical solutions; the printed condition is **his** $\beta/\alpha>3$ (checked the glyph, not OCR). Not ANEC.

**Unchecked:** publisher PDF and Harvest routes gave 401 for [4. Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [23. II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [11. Brown–Cassidy](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [14. Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757) and [17. journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339). [15. Starobinsky](https://www.sciencedirect.com/science/article/pii/037026938090670X) PDF route returned HTML, article API 406. No abstract substituted; [13] is background only.

## 6. Formal scope and revision evidence

I checked existing `proof_status` for **anec-m2-iff** only, not a build. Removing the status line labels and restoring LF gives the intact locked digest. At the [public export](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff) I downloaded all seven inputs, [SHA256SUMS](../proofs/anec-m2-iff/SHA256SUMS) and [receipts](../proofs/anec-m2-iff/receipts.json). All seven match both maps, including `src/Statements.lean` (`import Mathlib`). The public [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/Challenge.lean) `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec` and [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/src/Main.lean) `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6` independently match both internal comparator records.

- Lines 1–242 agree. Challenge 13–64 implements the coordinates, derivatives, connection, curvature order, contractions, Hessian and both signs. Definitions control, not comments about variation. Lines 103–134 require differentiability and affine acceleration everywhere on the reals, nonzero null velocity, componentwise absolutely continuous competitors with the strict tests a.e. on a nondegenerate interval and whole-line integration. Smooth coefficients bootstrap the ODE; constant extension of competitors outside the interval suffices.
- Lines 152–173 impose smooth Lorentz congruence (hence invertibility), timelike $dt$, symmetry and conservation. Lines 181–221 impose all sixteen equations, universal metric/source/curve, `Integrable` before sign, `A_true`, every residual null vector, a single smooth pullback with factor evaluated on the **domain**, and both stress conditions. No unused FRW or radiation restriction. Lines 253–257 match Main 6094–6098. The statement hole at 258 is not the solution. Main 6099–6114 uses `clause_N1` (2621), `clause_A3` (4353), `clause_H3` (5949) and `MC_anom_zero` (6066). Only the first conjunct supplies the equivalence. The WEC clauses do not classify $\alpha<0,0\le\beta\le-6\alpha$. Negating `MC` alone does not prove strict pointwise negativity, the signed reduction, integrals, rate tests, extensions, energy table or optimizer.
- [Toolchain](../proofs/anec-m2-iff/lean-toolchain) Lean `v4.35.0`; [Lake request](../proofs/anec-m2-iff/lakefile.toml), [manifest](../proofs/anec-m2-iff/lake-manifest.json) resolved Mathlib and reported export HEAD agree at `56a005855ea17e0b0958f73ec801ae140b0a1679`, though `inputRev` is `v4.35.0`. Other resolved pins (prefixes): plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. [Comparator](../proofs/anec-m2-iff/comparator.json) selects Challenge versus Main, only `MasterConjecture.m2_iff`, nanoda enabled, permitted axioms `propext`, `Classical.choice`, `Quot.sound`.
- Internal timestamps 11 December 2026 UTC: creation 21:48:25, failed declaration audit 84 at 21:51:09 (return −15, manifest warning), successful submission 85 at 21:54:43, plain 67 finished 21:57:51 and paranoid 71 at 22:05:24. Both accepted exit 0; reported `nanoda`, `lean-default`, and additionally on 71 `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. Historical cache, failed audit details and pre-export ordering are internal-only, not replayable from the public files. The sidecar claim does not authenticate dependency bytes or resolve the warning. [Replay notes](../proofs.md) `75d5b37ce8ae017bdc341d4c5e8752beaecf1e82f9f700b032d427611f9038eb` are not a clean replay.

**Public history.** I checked the [paper path](https://github.com/benbromhead/alcubierre_metric/commits/main/research/papers/anomaly-classification.md), individual report and proof paths and raw bytes. Dates are recorded UTC, not independent timestamp attestations. Report 1 identifies `52415e1b2aded46346daefc804057b06c6f411ff9751f939bf32ac58a56b050a`, not recovered separately.

| Public revision | Evidence, SHA-256 |
| --- | --- |
| [09bb91e](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers), Dec 12 05:42:53 | Draft `a0352f9f732453f27e300d1ab804a61826624831644edc5443c1288211faff1a`; [1](anomaly-classification.review.md) `5f7a3484d6e54b309f5204e2743111620351eef5a839e43192d562e5138e43e1`, [2](anomaly-classification.review2.md) `06a539b9078462c1e77b2be6eddb185ddf43a805f2f36d1bb4e2587c04ea8fd6` |
| [73387c7](https://github.com/benbromhead/alcubierre_metric/tree/73387c733b9058afaade6408544d7c2d2ec32cac/research/papers), Dec 12 08:25:07 | [3](anomaly-classification.review3.md) `5ebbeaff3697c25c381915c4c80a9ffd5addaa2538b0ac5433e025dcb2bfab4d`, [4](anomaly-classification.review4.md) `5b1722184a2412e49f0a6f4590bd1fc1d6c657a84a58128454216def937829e4`, adverse assessments on the same bytes as 2 |
| `8c403a4`, Dec 12 09:11:40 | Statement and proof together, **backfill**, not public statement-first registration |
| [fdf8f32](https://github.com/benbromhead/alcubierre_metric/tree/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers), Dec 12 19:14:16 | Draft `fd5c12dc243b5aa9ecd870f7e9e2e6a148752ac69fc0605452bd51872d697123` |
| [8eb2ceb](https://github.com/benbromhead/alcubierre_metric/tree/8eb2cebf6fa5f09ac602d1fbb603c5d2125ad4bc/research/papers), Dec 13 04:22:47 | Predecessor above, [5](anomaly-classification.review5.md) `be5952f6f230b64f01dcefed77d92debb3fcd685d23519007350df1c49c8b94b`, [6](anomaly-classification.review6.md) `c1651943a78c39988d54eaad2e3940351afafe185f7221046ac78418af554a3d`, both held |

I do not infer a public release of v5. Local request snapshots: [047](../../logs/047-review-anomaly-classification.md) `74c68c9ebbfa139f6672f15ad60fe4a9f6355382e2121eefd87663d1c99830a4`, [002](../../logs/002-six-draft-review.md) `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b`, [003](../../logs/003-review-requests.md) `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc`. These are request records, not independent authentication of the original six-draft review.

## 7. Dispositions for v5 only

“Met” below means a local mathematical or textual recheck, not approval of a sibling paper or submission. I retain the adverse reports alongside the earlier favourable recommendation.

| Request | Assessment |
| --- | --- |
| R1, R10d | Partial: public inputs, definitions, pins, chronology and receipts checked (§6). Clean independent replay, historical dependency provenance and manifest warning remain open. |
| R2 | Met: numerical regime in abstract, species, signs, action convention, scales and Planck thresholds (§4). |
| R3, R4 | A02 only: neither its derivative problem nor its domain/proper-image and extension request is closed here. A01 checks are §§2–4. |
| R5 | Met for A01: separate residual, realization and global NEC/WEC/DEC/SEC tests including unknowns (§4). |
| R6 | Met analytically for A01: every full-sphere segment below cut, energy tests preserved, completeness, Cauchy property and inextendibility distinguished (§2). |
| R7 | Keep distinct signed static/curved chart contribution; use the existing FRW synthesis rather than duplicate its map. No series-wide signoff. |
| R8 | Open: human QFT-on-curved-spacetime specialist required before submission. |
| R9 | Met: title and abstract frame an exact local-law result, not propulsion or semiclassical-state physics. |
| R10a, b, c | Met respectively as reduced-equation comparison only, flat staticity including threshold contacts, homogeneous cover including both seam rays (§§1, 5). |
| R10-C1, R10-P4, P4.1 | Met locally: notation and numbered references, identification of different coefficients, dimensionless $h\ell$ in (17). |
| R10-P1, P2, P3 | Met: negative $J$ somewhere on strict witnesses, tailored scalar and endpoints, slab versus incomplete patch versus complete cover. No general stability or static continuous-inextendibility claim. |
| R10v4M1 | Met: four named choices only; slow cases outside fast energy table. See optional R10v5M1 on suprema. |
| R10v4M2 | Met: Simon scans and constrained branch compared in v5 §1.2, checked above. |
| R10v4M3 | Met: generic base component distinct from residual $\Pi$, vector weight distinct from null vector, both chart cuts identified. |
| R10v4P1 | Met: Simon's reduced sign dictionary and matterless restrictions retained; no reliance on the disputed radiation correction. |
| R10v4P2 | Met: coefficient change versus transfer and both ratios rederived. The earlier companion discrepancy is stale for [FRW §5.3](frw-classification.md#53-scheme-before-scale) `02662d37bf56c275dea2919b79b188998324523cc78ac09c6d0b800471c0c4e6`: its (10) now has the full $-96\pi G_{\rm N}$ factor. |
| R10v4P3 | Met: two-sided geodesic, hemisphere and Poincaré cuts, non-GH status, wall with AdS$_3$ fibres, not AdS$_4$. |
| R10v4P4 | Met: expanded [9] tensor, undivided [18] comparison and opposite displayed flat scalar sign. |
| R10v4P5 | Met locally as tracked in 047: [10] v1 and [12] v4 pinned, key translates $(w,F,f_R,J,S_{\rm res})$ to FRW $(a,U,f,F,D)$ and distinguishes the two uses of $\kappa$. |
| S01a, b, c, d | Met: 18 is an unattained supremum; sphere and static cuts separately tested; no allegation about [9] (15) or human adjudication; contraction comparison only. |
| S10a, b, c | Distinct scope justified with FRW map linked; physical dictionary and residual limits checked; P05 separate, no reproducible-method claim. Series consolidation outside A01. |
| S10d, e | Local hypotheses and comparisons scoped, notation and numbered references supplied. Optional abstract precision above, no assessment of all series templates. |
| S11a | Partial only: [22] checked, originals [4, 11, 14, 15, 23] unchecked; no priority claim. |
| S11b, b.1, b.2 | HHR and Jordan comparison checked, Parker–Simon v1 checked but journal open, both Simon scans checked (§5). |
| S12a, b, c | Correctness role only; require independent physics calculation on matching digest. Frame check below and public chronology, not replay. Individual dispositions do not waive R8. |

Numbered aliases in 047: S01.1–7 respectively S01a, S01d, R6, S01b, R5, R2, S01c; S10.1–10 respectively R3, S10a/R7, S10c/R9, R1/S12b, S12a–c/R8, R2, S10d, S10e, S11a–b, S10c. R11–19 and S02–05/S08 belong to other manuscripts; the comparison with R19 above is only about the shared convention.

## 8. Independent executable check

**Method and assumptions.** I executed this standalone block in an isolated Python eval namespace (`exec` with fresh globals, assertions enabled); equivalent shell invocation `python3 -` with the block on standard input. Standard library only. No earlier calculation imported or run. This is polynomial arithmetic, **not** a Lean check.

To obtain the frame inputs from the metrics, use round latitude coordinates $\sin a_i=\tanh x_i$ so the spatial length factors are $w,w\cos a_1,w\cos a_1\cos a_2$. Static curved order is $(r,y,t,z)$ with lengths $1,w,we^{-y},we^{-y}$. The signs in either order are $(-\varepsilon,1,\varepsilon,1)$. Normalize coordinate vectors by these lengths. For each earlier index $i$ the frame derivative of the log of every later length is the same rate. Hence $[e_i,e_j]=-\mathrm{rate}_i e_j$ for $i<j$. Round rates after $H$ are $l=-\tan a_1/w$, $m=-\tan a_2/(w\cos a_1)$; static rates after $H$ are $-1/w,0$; flat ones vanish. This gives the `rule` derivatives below, including $e_2m=-w^{-2}-l^2-m^2$. The code applies Koszul, the noncommuting curvature formula and covariant divergence, not the draft's coordinate Christoffels. Code `d` is $1/w$, `H1` through `H4` are derivatives of $H$, `I1,I3` the two tensors, `S` the residual, `t` the hyperbolic tangent in the profile check. Variables are formal, not picked at sample points. The final two floors are $\inf f_R,\inf J$, in that order. The exact quadratic-field computation checks attainment, not the minimization proof in §3.

```python
from fractions import Fraction as Q
from itertools import product

# A scalar is a sum of ordered products of formally independent real variables.
class P(dict):
    def __add__(x,y):
        z=P(x)
        for k,b in poly(y).items():
            z[k]=z.get(k,0)+b
            if not z[k]: del z[k]
        return z
    __radd__=__add__
    def __neg__(x): return P({k:-v for k,v in x.items()})
    def __sub__(x,y): return x+(-y)
    def __rsub__(x,y): return y+(-x)
    def __mul__(x,y):
        z=P()
        for m,a in x.items():
            for n,b in poly(y).items():
                k=tuple(sorted(m+n))
                z[k]=z.get(k,0)+a*b
                if not z[k]: del z[k]
        return z
    __rmul__=__mul__

def poly(v): return v if isinstance(v,P) else P({():v} if v else {})
def var(n): return P({(n,):1})
def diff(v,rule):
    return sum((P({m[:i]+m[i+1:]:a})*rule[k]
                for m,a in poly(v).items() for i,k in enumerate(m)),P())
I=range(4)
mat=lambda f:[[f(a,b) for b in I] for a in I]
H,H1,H2,H3,H4,d,l,m,A,B,h,p,t,c,K=map(var,range(15))
for e,j in product((1,-1),(0,1)):
    s=(-e,1,e,1)  # frame signs: r, first spatial, second fibre, last spatial
    rates=(H,j*(l if e==1 else -d),j*m if e==1 else 0,0)
    rule=({0:H1,1:H2,2:H3,3:H4,5:-H*d,6:-H*l,7:-H*m,8:0,9:0},
          {i:0 for i in range(10)},{i:0 for i in range(10)},{i:0 for i in range(10)})
    rule[1].update({6:-d*d-l*l,7:-l*m});rule[2][7]=-d*d-l*l-m*m
    def D(a,v): return diff(v,rule[a])
    def br(a,b,k): return -rates[a] if a<b==k else rates[b] if b<a==k else 0
    g={(a,b,k):Q(s[k],2)*(s[k]*br(a,b,k)-s[a]*br(b,k,a)+s[b]*br(k,a,b))
       for a,b,k in product(I,repeat=3)}
    def cur(i,b,a,f):
        return D(a,g[f,b,i])-D(f,g[a,b,i])+sum(
            g[f,b,u]*g[a,u,i]-g[a,b,u]*g[f,u,i]-br(a,f,u)*g[u,b,i] for u in I)
    Ric=mat(lambda a,b:sum(cur(i,a,i,b) for i in I))
    tr=lambda M:sum(s[i]*M[i][i] for i in I)
    R=tr(Ric)
    Hess=mat(lambda a,b:D(a,D(b,R))-sum(g[a,b,i]*D(i,R) for i in I))
    R2=mat(lambda a,b:sum(s[i]*Ric[a][i]*Ric[i][b] for i in I))
    met=lambda a,b:s[a] if a==b else 0
    G=mat(lambda a,b:Ric[a][b]-Q(1,2)*met(a,b)*R)
    I1=mat(lambda a,b:2*Hess[a][b]-2*R*Ric[a][b]+met(a,b)*(Q(1,2)*R*R-2*tr(Hess)))
    I3=mat(lambda a,b:R2[a][b]-Q(2,3)*R*Ric[a][b]+met(a,b)*(Q(1,4)*R*R-Q(1,2)*tr(R2)))
    S=mat(lambda a,b:G[a][b]+e*(Q(1,6)*A*I1[a][b]+B*I3[a][b]))
    X=H*H+j*d*d; Y=H1-j*d*d; F=2*X+Y; Ft=D(0,F)
    N=-2*Y+2*A*(D(0,Ft)-H*Ft+2*F*Y)+4*B*X*Y
    Pi=3*X+A*(3*F*Y-6*H*Ft)-3*B*X*X
    for a,b in product(I,repeat=2):
        if a<b:
            assert not s[b]*cur(a,b,a,b)-e*(X+(Y if a==0 else 0))
    assert not R-6*e*F and not tr(I1)+6*tr(Hess) and not tr(I3)-Q(1,3)*R*R+tr(R2)
    for M,n,o in ((G,-2*Y,3*X),(S,N,Pi)):
        for a,b in product(I,repeat=2):
            assert not M[a][b]-e*met(a,b)*(n-o)-int(a==b==0)*n
        for b in I:
            assert not sum(s[a]*(D(a,M[a][b])-sum(g[a,a,i]*M[i][b]+g[a,b,i]*M[a][i]
                                                     for i in I)) for a in I)
    print(e,j,'sections, traces, blocks, divergence OK')
for j in (0,1):
    z=1-t*t; H=c*t if j else h*t; rate=c if j else p*h
    dt=lambda v:diff(v,{i:rate*z if i==12 else 0 for i in range(8,15)})
    X=H*H+j*K*z; Y=dt(H)-j*K*z; F=2*X+Y
    N=-2*Y+2*A*(dt(dt(F))-H*dt(F)+2*F*Y)+4*B*X*Y
    if j: L0,L1=-2+4*K*(A+B)+8*A*c*c,-2+4*c*c*(B-A)
    else: L0,L1=-2+4*A*p*h*h*(3-p),-2+4*h*h*(B+A*p*(2*p-3))
    assert not N-Y*(z*L0+t*t*L1) and not dt(dt(Y))-2*rate*rate*(3*t*t-1)*Y
    print(j,'brackets, relative derivative OK')

# Pairs a,b represent a+b*sqrt(6). Normalize A=B=D_star=1 here.
P0=(Q(1),Q(1,3)); T0=(Q(3,5),-Q(3,20)); one=(Q(1),Q(0))
def add(x,y): return x[0]+y[0],x[1]+y[1]
def mul(x,y): return x[0]*y[0]+6*x[1]*y[1],x[0]*y[1]+x[1]*y[0]
def times(n,x): return mul((Q(n),Q(0)),x)
def show(x): return f'{x[0]} + ({x[1]}) sqrt(6)'
L=mul(P0,add(times(3,one),times(-1,P0)))
U=add(one,mul(P0,add(times(2,P0),times(-3,one))))
assert times(2,mul(T0,L))==times(2,mul(T0,U))==one
print('amplitude:', show(times(12,T0)))
print('derivative:', show(times(4,mul(T0,mul(P0,P0)))))
for n in (4,6): print('floor:',show(add(one,times(-n,T0))))
```

**Observed output**

```text
1 0 sections, traces, blocks, divergence OK
1 1 sections, traces, blocks, divergence OK
-1 0 sections, traces, blocks, divergence OK
-1 1 sections, traces, blocks, divergence OK
0 brackets, relative derivative OK
1 brackets, relative derivative OK
amplitude: 36/5 + (-9/5) sqrt(6)
derivative: 8/5 + (3/5) sqrt(6)
floor: -7/5 + (3/5) sqrt(6)
floor: -13/5 + (9/10) sqrt(6)
```
