# A01 / R10 · Independent physical-relevance review 8

<!-- review: physics c8a150b04427bca0e50bda7c83f1a8ab3ca9dab2023bd4091356b5844303752b -->

**Agent verdict: retain the exact classification; minor physical-interpretation revisions recommended; hold external submission.** I found no counterexample to the stated theorem. The examples do not establish a controlled violation of semiclassical achronal ANEC. There is more here than a trace match for selected prescriptions, however. One closed profile even matches the displayed vacuum equations of [5] with positive cosmological constant and no radiation. Separately, **both signs** of the transferred average occur at the same positive coefficients and shape with residual DEC. Neither observation is in the reviewed text as such, or a Lean result. This is an agent assessment, not peer review or human specialist approval.

**Binding.** I hashed and read [revision 5](anomaly-classification.md), 806 lines, SHA-256 `c8a150b04427bca0e50bda7c83f1a8ab3ca9dab2023bd4091356b5844303752b`. I checked the previous checkout's `b2d70111f032fa50292479bf3cf8bcdfd79a3a22a3275b8872b28895b8a55d24` separately. Equation numbers refer to v5 unless qualified. Bracket numbers preserve its bibliography, with [24] added here. Evidence revisions and dispositions are in §§6–7.

| Symbol | Meaning in this report |
| --- | --- |
| $G,T^Q,S_{\rm res},S_{\rm tr}$ | Total Einstein source, prescribed term (1), residual $G-T^Q$, transferred source $G+\alpha H^{(1)}/6$ |
| $\varepsilon,j,r,w$ | Base sign (cosmology positive), curvature index, proper base coordinate, warp |
| $\alpha,\beta; A,B;D_\star$ | Einstein-unit coefficients, signed pair $\varepsilon(\alpha,\beta)$, maximum absolute coefficient |
| $H,u,X,Y,F$ | $w'/w,j/w^2,H^2+u,H'-u,2X+Y$ with base derivatives |
| $\Pi,N$ | Residual base component and residual null coefficient (7), (10) |
| $f_R,J$ | $1-2AF$ and $f_R-2BX$ |
| $h,\mu,p,a,b$ | Flat limiting rate, transition rate, $\mu/h,Ah^2,Bh^2$ |
| $K,C,x,q$ | Central inverse radius squared, squared curved rate, $K/C,(B+5A)/(B-A)$ |
| $h_\infty,\nu,\xi,L$ | Positive limiting rate, transition rate, $\tanh^2(\nu r)$, flat bracket $N/Y$ |
| $\theta,\lambda,k,\mathcal I$ | Conformal base coordinate, affine parameter, tangent, total affine integral in (13) |
| $\ell_P,\kappa,\eta$ | Planck length, $8\pi G_{\rm N}$, full Lorentzian matter-side $R^2$ coefficient |
| $\psi,V,\Lambda$ | Tailored canonical scalar, potential in Einstein units, cosmological constant |

## 1. New physical tests, distinct from the v5 claims

**R10v5P1 · qualify the transfer example, minor.** The abstract is existential and correct. I would add “with negative $f_R$ throughout” to the sentence about the positive transferred average, and avoid using that example to predict a sign for a given species list. The following check addresses the separate proposed lead, **not** a missing step of Theorem 1.

Fix $A=B>0$ in flat cosmology and $p=1+\sqrt{2/3}$. Then $3p^2-6p+1=0$ makes the endpoints in (15) identical:
$$
L=L_0=L_1=-2+4a(p+1/3),\quad
N/h^2=pL(1-\xi),\quad
\Pi/h^2=3(1-a)+\tfrac32L(1-\xi).
$$
For **both** $a=6/25,1/3$, $L>0$ (use $9/5<p<11/6$) and
$$
(2\Pi-N)/h^2=6(1-a)+(3-p)L(1-\xi)>0.
$$
Thus the residual passes NEC/WEC/DEC **globally**, not by sampling or invoking the $p>2$ table. SEC fails near the ends. The transferred null bracket is $L-4a\xi$, negative near the ends for both, so the transferred tensor fails all four global tests even when its average is positive.

Writing $T=\tanh(\mu r)$, (14) gives weight $(1-T^2)^{1/(2p)}dT$; integrating the derivative of $T(1-T^2)^{1+1/(2p)}$ gives $m=\langle\xi\rangle=p/(3p+1)$. Dividing by $\mathcal I<0$,
$$
\frac{\mathcal I(S_{\rm res})}{\mathcal I}=-L/2,\qquad
\frac{\mathcal I(S_{\rm tr})}{\mathcal I}=-L/2+2am=1-2a[p+(2-p)m].
$$
At $6/25$, the last expression exceeds $1-4a=1/25$; at $1/3$ it is below $1-2p/3<0$. Thus the **transferred integral is negative then positive**, while the total is negative and the residual positive in both. These are different metrics at fixed coefficients and different tailored potentials, not a single unchanged solution giving two signs for one observable. The zero occurs at $a=1/(2[p+(2-p)m])$. The infima $(f_R,J)$ are $(1/25,-11/25)$ and $(-1/3,-1)$; neither case passes the joint scale test: $(12a,4ap^2)$ respectively $(2.88,3.168)$ and $(4,4.400)$ to three decimals. The v5 homogeneous comparison instead has $p=8/3,a=b=3,m=8/27$, giving $-373/27,-421/27$ for transferred and residual ratios. Its transferred bracket is $26/3+64\xi$, so its DEC result does not generalize to these new rates.

**R10v5P2 · state how close the examples get to a physical source, recommended discussion, not a theorem correction.** Distinguish “no state assumed or constructed by this classification” from “no state interpretation available.” Two concrete comparisons merit specialist scrutiny:

1. **Closed vacuum equation.** In §6.1's non-strict equality family, take $x=13/37$, $AC=3/25$, $BC=31/50$, $\varepsilon=1$. Then $A/B=6/31=12/62$: exactly pure Maxwell counts in the **plus 12** prescription of [5], no extra shift. Both (19) brackets vanish: $2C[(2+x)A+xB]=2C(B-A)=1$. Equation (10) gives $S_{\rm res}=-\Lambda g$, $\Lambda=3C(1-BC)=57C/50$. Hence on the **full round extension**, $G+\Lambda g=T^Q$ matches [5, (2.13), (3.1), (4.1)–(4.3)] at the tensor level with zero radiation, taking their stated spin-one counts and vacuum formula as input. No scalar reconstruction needed. Unlike their de Sitter ansatz, $X$ is not constant; its tail $X\to C$ obeys the **upper** root of [5, (4.6a)] since $\beta C>1/2$. Their discussion rejects the root diverging at fixed $\Lambda$ as the quantum coefficient vanishes. Here $\Lambda$ is tied to $C$, not held fixed in a perturbative family. The line still has (18), $\inf f_R=13/25$, $\inf J=-18/25$, and scaled pair $(186/25,62/25)$; both Planck tests fall below one iff $N_v>216\pi/5$ using $\beta=62N_v\ell_P^2/(360\pi)$. This is **conditional matching to the unreduced equation**, not an independent derivation of the vector vacuum stress, branch selection, or semiclassical validity. A scheme switch without compensation destroys this match.
2. **Flat scalar candidate.** The entire flat cosmology in §4 is conformal to an open Minkowski **time strip**. The strip is causally convex and globally hyperbolic, so the restricted zero-stress Minkowski vacuum is the natural input. In conformal coordinates the candidate two-point kernel is $W_0(P,P')/[w(P)w(P')]$ with $W_0$ the restricted massless vacuum kernel. The identity from the strip to its rescaling preserves orientation and time orientation; both metrics are globally hyperbolic and the multiplier is smooth positive at every interior point. [24, Definitions 1.1–1.2, Lemmas 2.1, 2.3–2.4] supplies the field equation, commutator and microlocal transformation; positivity is preserved by the real test-function weights. This is not a transformation theorem for the **renormalized stress**. If one adopts [3, (28)–(32)] locally with that vacuum and subtraction, its flat state term vanishes and the result is precisely (1) for unshifted conformal scalars. The special bounded, localized hypotheses of [3, (5)–(7)] for their excited-state argument are **not** satisfied; only the local transformation formula is relevant. A specialist should assess the prescription and backreaction interpretation. No analogous vacuum inference on the non-globally-hyperbolic static domains without boundary data.

Neither comparison controls discarded terms, fluctuations, stability, or a perturbatively selected branch. Lowering Planck ratios by multiplicity does not lower the coefficient ratios. Nor does failure of these two diagnostics prove all semiclassical reasoning impossible. There is no propulsion, time-machine or other engineering inference.

## 2. Signed reduction, coupling and simultaneous scales

Let $e_i$ be an orthonormal frame adapted to the base. The second fundamental form is proportional to $H$ times the fibre metric since $\partial_r g_{ij}=2Hg_{ij}$. The normal sectional curvature is $\varepsilon w''/w$, and Gauss adds $\varepsilon H^2$ to $\varepsilon u$ tangentially; Codazzi gives zero mixed components. Thus the Ricci endomorphism eigenvalues are $3\varepsilon(X+Y)$ and $\varepsilon(3X+Y)$, the latter triple. Multiply the difference by $-\varepsilon$ for the crossing-null coefficient $-2Y$. For $H^{(3)}$ multiply again by the eigenvalue sum less $2R/3=4\varepsilon F$, leaving $4\varepsilon XY$. The null Hessian of $R$ gives $R''-HR'$. These give (7); (10) follows by retaining the metric multiples. Differentiating (10) and adding $3HN$ cancels the $B$ terms by $X'=2HY$ and the $A$ terms by $F'=4HY+Y'$. No division at the bounce. Section 8 checks all blocks independently from the sectional data.

Flat positivity forces $Ap(3-p)>0$ and $B+Ap(2p-3)>0$; adding $A(3-p)(2p+3)>0$ to the latter gives $B+9A>0$. In (17) the respective losses from $B+9A$ are at most $9As$ or $11|A|s$, less than half the available amount. The sum prescribes $h\ell$, not $h^2$. On $\alpha=0$ use curved sign $\operatorname{sgn}\beta$; on $\beta=-9\alpha\ne0$ use $-\operatorname{sgn}\alpha$. The homogeneous cover gives flat $L_0=26/3,L_1\ge2/3$ including the seam, curved $M_0>2/3,M_1>74/3$ beyond. At zero the residual is total. For flat cosmology alone with $\alpha=0$, $H$ cannot cross two interior threshold levels upwards for $\beta>0$; touching a threshold forces an exponential bound on one affine tail even allowing plateaus. Then $H'\le0$ as also for $\beta\le0$. Any nonzero value repeats the finite-tail contradiction to nonzero constant $w\dot t$ on the complete geodesic. This is not a general spacetime rigidity result.

Use $D_\star$ times both suprema below; primes are in the unit geodesic base direction. $Y>0$ at finite points and $Y''/Y=2\nu^2(3\xi-1)$; at zeros a relative bound must require $|D_\star Y''|\le\delta |Y|$, $\delta<1$, not discard the point. This is not a boost-uniform tensor norm or a ratio of sup norms.

| Family | $\sup\lvert R\rvert$ | $\sup\lvert Y''/Y\rvert$ | $\inf f_R$ | $\inf J$ |
| --- | --- | --- | --- | --- |
| Flat | $6h^2\max(p,2)$ | $4p^2h^2$ | $1-2\max(ap,2a)$ | $1-2\max(ap,2a+b)$ |
| Curved $C=2K$ | $24K$ | $8K$ | $1-2K\max(3A,4A)$ | $1-2K\max(3A+B,4A+2B)$ |

* In (17), $2<p<4$ and $2|a|p|3-p|\ge1$ give scaled values $>3,>4$. More generally the flat centre for $A>0$ gives $D_\star h^2\ge2/9$; $A<0$ needs $p>3$ and $b>1/2$ at the tail. Either excludes small amplitude. At $p=1/5,a=b=2$ the brackets are $62/25,46/25$ but the diagnostics are $24,8/25$; $a=b=1/p$ sends the derivative test to zero while amplitude diverges. The correction to the abstract's scope is needed and present.
* For (19), adding $2+x$ copies of the tail inequality to the centre gives $BC\ge(3+x)/(4(1+x))>1/2$. Hence $12D_\star C>6$, $4D_\star C>2$ even before (20). There $24BK=q+7+10/q\ge7+2\sqrt{10}$, $8BK$ one third as large, $\inf J=-(q^2+q+2)/(2q)$. At $A=0$, $|\beta R|=9(3+\xi)/2\in[27/2,18)$, scaled derivative supremum 6, $f_R=1$, $J\in(-2,-1/2]$. Neither 18 nor $-2$ is attained.
* Homogeneous flat gives $(48,256/3)$ in $|\alpha|$ units, $\min f_R=-15$, $\inf J=\min(-15,-11-6B/A)$; multiply the scale pair by $D_\star/|\alpha|$ for the joint test. Homogeneous curved gives $(96,32)$ in $B$ units, $\inf J=-15-32A/B$; $A/B=1/28$ gives a finite zero of $f_R=(1-2\xi)/7$.
* $N/w^2=JR_{kk}-d^2 f_R/d\lambda^2$. The first affine derivative $-2AF'/w$ tends to zero at each end. Bounded $N/Y,J$ and (13) give absolute integrability; strict residual brackets imply $\int JR_{kk}>0$, so $J<0$ somewhere. This need not be a crossing, nor is $J$ a general action derivative. Positive $f_R$ alone does not rescue the argument. The simultaneous small-and-slow question outside these profiles remains open.

**Units.** In $\hbar=c_{\rm light}=1$ Einstein units the trace slots are $\alpha\Box R-\beta E_4/2$ from $-6\Box R,E_4/2$. With $N_s$ real conformal scalars, $N_D$ massless Dirac fields (twice as many Majoranas), $N_v$ Maxwell vectors and $n_E=N_s+11N_D+62N_v$, [12] gives
$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(N_s+6N_D+v_{\rm vec}N_v,n_E)+(-96\pi G_{\rm N}\eta,0).
$$
The quoted dimensional versus zeta/point-split choices $v_{\rm vec}=12,-18$ are prescriptions, not universal rules; $B$ is not a species count. Nonempty lists have $\beta>0$. The inverse-metric derivative per volume of the full $R^2$ integral is $-H^{(1)}$, so $-2\delta W/\sqrt{-g}$ per inverse-metric variation adds $2\eta H^{(1)}$. Hence $\Delta\alpha=-12\kappa\eta$; half the action coefficient gives $-48\pi G_{\rm N}\eta$. Weyl variation independently gives $-12\Box R$. Changing $12\to-18$ lowers $\alpha$ by $G_{\rm N}N_v/(12\pi)$; increasing $\eta$ by $N_v/(1152\pi^2)$ mimics the change, decreasing compensates it. A change at fixed Einstein split changes the NEC test; transferring unchanged terms does not. Multiply coefficient tests by $\ell_P^2/D_\star$ for Planck tests. Both below one require $n_E>6480\pi$ for tuned $\alpha=0$ in (20), $N_s>30720\pi$ for homogeneous unshifted scalar-only flat. Below one is not well below one.

## 3. Energy tests and realization

Global tests: yes means everywhere, no means failure somewhere, ? means not fixed by hypotheses. Centre values carry subscript 0. For the general law, no universal positive or negative conclusions beyond residual NEC follow from the examples and the Minkowski control alone.

| Tensor and regime | NEC | WEC | DEC | SEC |
| --- | --- | --- | --- | --- |
| $G$ or $T^Q$, every $Y>0,N\ge0$ witness | no | no | no | no |
| All source tensors, Minkowski | yes | yes | yes | yes |
| Residual (17) or homogeneous flat, cosmology | yes | $b\le1$ | $b\le1$ | $b\ge1$ and $3N_0\ge2\Pi_0$ |
| Residual same flat choices, static | yes | $b\ge1$ and $N_0\ge\Pi_0$ | $A<0$ | $b\le1$ |
| Residual (20) or homogeneous curved, cosmology | yes | no | no | yes |
| Residual (20), static | yes | $q\le4/3$ or $q\ge2$ | $q\le5-\sqrt{17}$ or $q\ge5+\sqrt{17}$ | no |
| Residual homogeneous curved, static | yes | yes | yes | no |
| Residual curved equality, cosmology / static | yes / yes | yes / no | yes / no | no / yes |
| Residual slow examples of v5 §6.4, cosmology / static | yes / yes | no / yes | no / yes | yes / no |
| Residual both new flat examples in §1 | yes | yes | yes | no |
| $S_{\rm tr}$ equal-positive homogeneous flat cosmology | yes | yes | yes | no |
| $S_{\rm tr}$ both new flat examples; or $-\beta H^{(3)}$ in all three transfer comparisons | no | no | no | no |
| Residual general law | yes | ? | ? | ? |
| $G,T^Q,S_{\rm tr}$ individually, general law | ? | ? | ? | ? |

The coefficients $-2Y,-2Y-N$ give a violating null vector at **each** point for $G,T^Q$; the stronger tests imply NEC. $T^Q_{kk}\le G_{kk}$ is not a norm inequality. The remaining third-tensor term has coefficient $-4BXY$ in the positive flat examples. Given residual NEC, the WEC/DEC/SEC tests reduce respectively to $\Pi,2\Pi-N,3N-2\Pi$ cosmologically and $N-\Pi,N-2\Pi,2\Pi-N$ statically (transverse pressure equals minus density). Equality gives a constant multiple of the metric. In flat cases $\Pi_\xi=-3h^2L/2$, $\Pi_0=3h^2ap^2$, $\Pi_\infty=3h^2(1-b)$. For $p>2$, $3N-2\Pi,N-\Pi$ are decreasing for decreasing $L$, concave otherwise. For $A>0,p<3$ the DEC expression $2\Pi-N$ starts positive, is decreasing for increasing $L$, concave otherwise. For $A<0$ the base component stays negative. For the slow cases $N-2\Pi,3N-2\Pi$ instead start positive and increase by the derivative in §6.4. For (20) the static DEC minimum is $K(q^2-10q+8)/(2q)$; the WEC minimum is central for $q\le\sqrt8$, otherwise positive at the vertex since $q^2-5q+10\ge15/4>8/(q^2-4)$. The cosmological SEC derivative has the sign of $4/q-q$ with both endpoints positive. In the homogeneous curved case $\Pi_0<0$ and $\Pi$ decreases.

For strict brackets $\psi'=\sqrt N$, $V=\varepsilon(\Pi-N/2)$ give the exact canonical stress. Differentiation using conservation yields $V_{,\psi}=-\varepsilon(\psi''+3H\psi')$. At either end $\sqrt N$ is $e^{-\nu|r|}$ times an analytic function of its square positive at zero. Thus the scalar has a finite limit with nonzero linear coefficient in that variable and the potential extends smoothly; $V_{,\psi\psi}\to\varepsilon\nu(3h_\infty-\nu)$, giving $-7h^2/4$ and $8h^2/9$ for the two cosmological rates quoted. This is neither a mode test nor a universal matter theory. In the new flat cases DEC also gives nonnegative potential along the solution. The equality profile does not require inversion at $N=0$.

## 4. Domain and extension attack

For (12), $d\lambda=w\,dr$ covers both tails by the positive lower bound; the squared fibre speeds in $\theta$ are $\varepsilon$, $d\theta/d\lambda=w^{-2}$. The conformal images are collinear null segments, not necessarily complete in Minkowski. The future cone maps to the future cone (round time numerator $1+U_4\cos\theta>0$); compact-interval absolutely continuous competitors would integrate to strict timelike displacement. Changing variables in (13) gives finite absolute integrals below $4h$ flat and exactly $\pi(C-K)/(cw_0)$ curved, $c=\sqrt C$, $w_0=K^{-1/2}$.

* The hemisphere loses other null geodesics at the equator in finite affine time; a diamond with half conformal duration larger than the distance to that face is noncompact. On the full sphere **each** segment of the chosen great circle realizes distance $\Delta\theta<\pi\sqrt{x}<\pi$, so no timelike shortcut. The full and flat cosmologies have Cauchy slices by the conformal speed bound and complete spatial metric.
* Both static charts have finite-distance omitted optical faces, hence noncompact diamonds. The flat slab is nevertheless geodesically complete. The Poincaré fibre loses $t=Z=e^y$ at finite affine tail $\int^\infty dZ/Z^2$ at fixed base. This is a horizon, not the timelike boundary. In the **unwrapped** fibre the chosen quadric line is $(\cos\theta,\sin\theta,0,0)$. The spatial optical embedding $(\sin\rho\,e^{i\varphi},\cos\rho\,e^{i\theta})$ bounds length below by $|\Delta\theta|$, excluding a faster path even outside the patch. Diamonds still escape at $\rho=\pi/2$.
* Both extensions preserve the local tensor tests, scalar where applicable and selected integral. With constant full and reparametrized fibre squared speeds $E,E_f$, $-\varepsilon\dot r^2=E-E_f/w^2$ and fibre parameter rate $w^{-2}$ are bounded on finite intervals. Complete fibres, including lifted quadric geodesics with acceleration $E_f$ times position, give continuation for all causal types in both extensions and both flat metrics. Smooth extension would give a finite exiting geodesic in a convex normal neighbourhood. [19] adds continuous inextendibility for the two full globally hyperbolic cosmologies only. Static continuous inextendibility **unchecked**; the extended models need not satisfy the one-chart specification. No global-hyperbolicity classification follows.

## 5. Primary texts checked

PDF locations unless journal pagination is given. I inspected the indicated equations or theorem statements, not just abstracts. These comparisons do not establish historical priority.

* [1. Graham–Olum](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3, Condition 1 and validity paragraph: full self-consistent semiclassical source, well below Planck curvature. [2. Flanagan–Wald](https://arxiv.org/pdf/gr-qc/9602052v2#page=6), §I.C (1.9)–(1.12), transverse smearing and reduced perturbations about Minkowski, not (3). [3. Urban–Olum](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 3–4, 7–8, 10, (2)–(8), (28)–(35), (37)–(42), §V: $\bar H=-H^{(3)},\bar I=H^{(1)}$, real scalar $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$ before absorption. Their localized small-amplitude example does not impose backreaction.
* [5. Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040v1#page=9), pp. 6, 9–10, 14–17, (2.13)–(2.14), (3.1), (4.1)–(4.11): $G_{\rm N}=1$, same first and opposite third tensors, positive coefficient of their third, radiation optional, no extra gravitational $R^2$ in their chosen model. See §1 above. [6. Burwig–Easson](https://arxiv.org/pdf/2510.13971v2#page=2), (2)–(5), bounded curvature; [7. extended theorem](https://arxiv.org/pdf/2605.18965v2#page=4), (2.3)–(2.6), Theorem 1 (3.4)–(3.5), complete slices, two-sided null completeness and independent endpoints. The nonstatic flat cosmologies meet both sets; $H/w\to0$ gives $-2\int H^2/w\,dr$. Neither supplies residual NEC. [8. Skenderis–Townsend](https://arxiv.org/pdf/hep-th/0602260v2#page=2), (2)–(6), flips curvature and scalar potential, not anomaly coefficients.
* [9. Nakayama](https://arxiv.org/pdf/1211.4628v1#page=2), PDF pp. 2–5 (2), (6)–(7), (10)–(12), (15)–(18): the expanded first tensor agrees, the radial null difference reverses the printed time-minus-radial sign, yielding $-2\alpha[H'''+3HH''+6(H')^2]$. After the box subtraction only (16) puts his $a_{\rm Nak}$ in the $\beta$ slot. Trace matching would give $-2a_{\rm Nak}$, the transformed local tensor $+2a_{\rm Nak}$. The mixed radial-minus-time difference for $-H^{(3)}$ is $4H^2H'$ before multiplication. No proposed correction to (15); his $\log H$ flow does not cross a throat. [10. Asorey et al.](https://arxiv.org/pdf/hep-th/0307187v1#page=5), pp. 5–6 (12)–(15), use the negative Weyl derivative. [12. Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232v4#page=7), pp. 7–9, 11 (2.3)–(2.10), (2.16), after (2.18), (2.27)–(2.28): match $\kappa(d_{\rm HHR},2a_{\rm HHR})$ for the trace, not a Euclidean action sign. Pole regularity fixes their integration constant to half their counterterm parameter; round continuation has $C=K$, $Y=0$.
* [16. Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 §§V–VI, scan `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`: quantum origin alone versus requiring genuinely small corrections. [20. Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954, 1957–58 (6)–(9), (30)–(38), scan `c57d14a515a038219b0a60611795dfa8e028d5ce5420760ef5034be2e453ea4e`: expanding $2HF'-YF$ with $F=w''/w+X$ reproduces the long bracket, and $X^2$ the other. Thus $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ **in (9)**. Perturbatively expandable particle-free, matterless closed branch with positive $\Lambda$ gives $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ to first order and (38) gives cosh with $C=K$.
* [17. Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1#page=13), v1 pp. 13–16 (3.4)–(3.15): $+3X^2$ rather than $-3X^2$, reduction for radiation and $\Lambda$ to first order, explicit nonzero-velocity division after (3.8). The correction source from (3.12) via (3.13) is $-\widetilde\alpha_3/\widetilde a_0^6$, not the plus in (3.14). No journal correction inferred. [18. Santos et al.](https://arxiv.org/pdf/0708.0411v2#page=2), pp. 2–3 (6)–(10), (15a): positive derivative assumed for divided focusing inequalities; opposite displayed flat scalar sign. Here moving the first term at $\beta=0$ gives metric action $R-\alpha R^2/6$; use the undivided equation. [19. Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353v4#page=1), Theorem 1: at least $C^2$, time-oriented, timelike complete and globally hyperbolic as used above.
* [21. Carlson et al.](https://arxiv.org/pdf/1607.01699v5#page=13), (2.9a)–(2.13): negative inverse variation and **half** action coefficient give one stress coefficient. [22. Anderson erratum](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), lower item p. 2695, scan `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`: (3.3) starts at the beginning of the universe; only time-symmetric bounce among asymptotically classical solutions has finite probability, existing for **his** ratio above three. No coefficient identification or ANEC conclusion. [24. Pinamonti](https://arxiv.org/pdf/0806.0803v2#page=3), pp. 3–4, 6, 8–9, Definitions 1.1–1.2, CLoc, Lemmas 2.1, 2.3–2.4: four-dimensional massless conformal scalar, field weight one, test weight three; §1 explains applicability and limits.

**Unchecked.** Publisher PDF access failed for [4. Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [11. Brown–Cassidy](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [14. Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [23. Anderson II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) and [17 journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) (401/403); [15. Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) yielded HTML rather than primary equations. [13] not relied upon. Neither abstracts nor citations in later work close these gaps.

## 6. Provenance and formal boundary

**Evidence ledger.** I hashed the original checkout's logs `002-six-draft-review.md` `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b`, `003-review-requests.md` `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc`, `047-review-anomaly-classification.md` `74c68c9ebbfa139f6672f15ad60fe4a9f6355382e2121eefd87663d1c99830a4`. These are records of requests, not authentication of an original outside review. Current [FRW companion](frw-classification.md) `02662d37bf56c275dea2919b79b188998324523cc78ac09c6d0b800471c0c4e6`, §§1, 3.3, 5.3 (9)–(11), **already** has the full $-96\pi$ shift. Its $(a_{\rm FRW},U,f,F_{\rm FRW},D_{\rm FRW})$ denote $(w,F,f_R,J,S_{\rm res})$ and its action coefficient is our $\eta$. Do not revive the older warning as a current discrepancy.

| Report rehashed | SHA-256 |
| --- | --- |
| [1](anomaly-classification.review.md) | `5f7a3484d6e54b309f5204e2743111620351eef5a839e43192d562e5138e43e1` |
| [2](anomaly-classification.review2.md) | `06a539b9078462c1e77b2be6eddb185ddf43a805f2f36d1bb4e2587c04ea8fd6` |
| [3](anomaly-classification.review3.md) | `5ebbeaff3697c25c381915c4c80a9ffd5addaa2538b0ac5433e025dcb2bfab4d` |
| [4](anomaly-classification.review4.md) | `5b1722184a2412e49f0a6f4590bd1fc1d6c657a84a58128454216def937829e4` |
| [5](anomaly-classification.review5.md) | `be5952f6f230b64f01dcefed77d92debb3fcd685d23519007350df1c49c8b94b` |
| [6](anomaly-classification.review6.md) | `c1651943a78c39988d54eaad2e3940351afafe185f7221046ac78418af554a3d` |

Report 1 names `52415e1b2aded46346daefc804057b06c6f411ff9751f939bf32ac58a56b050a` (not independently recovered). I inspected [public history](https://github.com/benbromhead/alcubierre_metric/commits/main/research/papers/anomaly-classification.md) and hashed the December 12 [09bb91e text](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers/anomaly-classification.md) `a0352f9f732453f27e300d1ab804a61826624831644edc5443c1288211faff1a` (reports 2–4), [fdf8f32](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers/anomaly-classification.md) `fd5c12dc243b5aa9ecd870f7e9e2e6a148752ac69fc0605452bd51872d697123`, then December 13 [8eb2ceb](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8eb2cebf6fa5f09ac602d1fbb603c5d2125ad4bc/research/papers/anomaly-classification.md) matching v4 above (reports 5–6). No public v5 chronology established. Old recommendations, including the holds, are evidence for their own versions only.

**Existing records only**, `proof_status` for `anec-m2-iff`: intact challenge, 2026-12-11 UTC creation 21:48:25 → failed audit 84 at 21:51:09 (rc −15, Mathlib manifest warning) → proved 85 at 21:54:43 → plain 67 finished 21:57:51 → paranoid 71 at 22:05:24. Both accepted exit 0. Hashes and times match [public receipts](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/receipts.json) `8877653300bc4723ce77db4ec9b1c252b1ddeeba7b36f7094a2818a787c72fb9`. Reported kernels nanoda and lean-default, plus leanchecker-paranoid, lean4lean, con-leche, con-ron for 71. [Statement history](https://github.com/benbromhead/alcubierre_metric/commits/main/research/proofs/anec-m2-iff/Challenge.lean) and [proof history](https://github.com/benbromhead/alcubierre_metric/commits/main/research/proofs/anec-m2-iff/src/Main.lean) show simultaneous December 12 backfill at `8c403a4e258fbed3b7d139e198120925b7c16d23`, not public statement-first provenance.

I downloaded all seven [export inputs](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff); every digest matched both `SHA256SUMS` and the receipts map. [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/Challenge.lean) `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`; [Main](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff/src/Main.lean) `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`. `src/Statements.lean` imports Mathlib. Lean `v4.35.0`; Lake request, resolved Mathlib and reported HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679` despite `inputRev` `v4.35.0`. Other resolved revisions (prefixes) plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. Comparator: Challenge vs Main, only `MasterConjecture.m2_iff`, nanoda enabled, only `propext`, `Classical.choice`, `Quot.sound`. No independent build, replay or authenticated historical dependency cache. The warning's resolution, original execution and pre-export ordering remain internal-only, not replayable from the export.

**Definition audit.** First 242 lines agree. Challenge 13–64 checks coordinate derivatives, Ricci order, Hessian and both tensors (definitions, not the action comment); 103–134 requires affine motion on all reals, nonzero null velocity, compact nondegenerate absolutely continuous competitors with strict future timelikeness almost everywhere, and whole-line integral. Smooth ODE bootstraps derivatives; constant extension outside an interval does not affect those tests. Lines 154–173 impose smooth congruence-signature metric, timelike $dt$ and smooth symmetric conserved stress; 181–221 impose all components, universal metric/source/line, `Integrable` before sign, trivial admissibility, all-null residual NEC, one smooth map with positive factor on the **domain**. Challenge 253–257 matches Main 6094–6098; the former's `sorry` is not the solution. Main 6099–6114 splits signs and proves the first conjunct; no WEC equivalence, strict sign, rates, matter, extensions or independent numerical results are inferred from it.

## 7. Dispositions on v5 only

| Request | Disposition |
| --- | --- |
| R1, R10d | Partial: bytes, definitions, receipts, pins and backfill checked (§6); independent clean replay and historical provenance open. |
| R2 | Met: quantitative abstract, convention, counts and both diagnostics in §§1.1, 6.1; see §§1–2 above. |
| R3, R4 | A02 derivative and proper-image/extension requests not disposed of here. A01 checks do not settle them. |
| R5, R6 | Met for A01: residual and tailored realization, all four tests, sphere and static extensions checked separately (§§3–4). |
| R7, R9 | Distinct signed reversal and all-chart cover justify this article alongside one FRW synthesis. Local-law title and abstract, no engineering claim. |
| R8 | Open: human QFT-on-curved-spacetime specialist required before submission. |
| R10a, b, c | Met respectively as normalization only, flat staticity including thresholds, homogeneous cover including boundary. |
| R10-C1, R10-P4, P4.1 | Local key, separate symbols, numbered versions and dimensionless $h\ell$ met. No global template certification. |
| R10-P1, P2, P3 | Met: negative $J$ somewhere, strict scalar with smooth ends, slab versus patch versus lifted wall. |
| R10v4M1 | Met: (17), (20) and homogeneous wording; slow example outside flat energy rows. |
| R10v4M2, R10v4P1 | Met: both Simon scans and restricted equation dictionary incorporated. |
| R10v4M3 | Met: generic base block versus $\Pi$, vector weight versus null argument, both curved cuts named. |
| R10v4P2 | Met: fixed-split change versus transfer, signed ratios and companion full coefficient reconciled. New lead in §1 is separate. |
| R10v4P3 | Met: two-sided line, both incomplete non-GH charts, Poincaré **fibres**, not four-dimensional AdS. |
| R10v4P4 | Met: expanded [9] tensor, opposite displayed scalar sign [18], undivided comparison. |
| R10v4P5 | Met locally: [10] v1 and [12] v4, FRW notation translation and numbered sources; series-wide alignment outside this review. |
| S01a, b, c, d | a: 18 unattained. b: full sphere and static global limits checked. c: no error allegation; no human adjudication. d: contraction only. S01.1–7 correspond to a, d, R6, b, R5, R2, c. |
| S10a, b, c, d, e | a: use existing synthesis comparison map, not a second FRW synthesis. b: units, regime, residual supplied; open regimes remain. c: not P05 or a replay method. d: restricted scope explicit. e: local notation and references aligned; no sibling sign-off. |
| S11a | Open despite checked erratum; historical gaps in §5. |
| S11b, b.1, b.2 | Closed and Jordan comparisons checked; Parker–Simon v1 checked, journal open; both Simon scans checked. |
| S12a, b, c | a: physics role and calculation only; require independent correctness assessment on same bytes. b: reproducible frame check and chronology, not historical replay. c: adverse reports preserved; no automated approval. |

S10.1–10 respectively map to R3, S10a/R7, S10c/R9, R1/S12b, S12a–c/R8, R2, S10d, S10e, S11a–b and S10c. Sibling-only R11–R19 and S02–S05/S08 are not re-reviewed. New R10v5P1–P2 in §1 are interpretive recommendations; neither alters the proof.

## 8. Independent executable check

I executed the following standalone Python 3 code in an isolated eval namespace (`exec` with fresh globals); equivalent shell invocation `python3 -` with the block on stdin, assertions enabled. No evidence code imported or run. Assumptions: the orthonormal Gauss, normal and Codazzi curvature relations derived in §2 above, base-only scalar Hessian, and four dimensions. This starts at sectional curvatures, **not** a coordinate differentiation or Lean replay. After using $u'=-2Hu$, block residuals are polynomials of multidegree at most $(4,2,1,1,2)$ in $H,H',H'',H''',u$ by inspection. Exact rational interpolation on the product grid checks the identities; the closed specialization has degree at most four in $T$, so five distinct nodes suffice (outside-strip nodes are algebraic only). The final three lines of numbers are floating evaluations of the moment formulas, **not bounds**. The inequalities in §1 give the sign proof.

```python
from fractions import Fraction as Q
from itertools import product
from math import sqrt

def blocks(e,H,D,E,L,u):
    # Orthonormal frame: D,E,L are the first three derivatives of H.
    # Weyl-flat warped Gauss and normal sectional curvatures.
    s = (-e,e,1,1)
    ix = range(4)
    def curvature(a,b,c,d):
        k = e*(H**2 + (D if 0 in (a,b) else u))
        return k*s[a]*s[b]*((a==c and b==d)-(a==d and b==c))
    R = [sum(s[b]*curvature(a,b,a,b) for b in ix) for a in ix]
    assert all(sum(s[b]*curvature(b,a,b,c) for b in ix)==0
               for a,c in product(ix,repeat=2) if a!=c)
    tr = lambda v: sum(i*j for i,j in zip(s,v))
    t = tr(R)
    d1 = 6*e*(E+4*H*D-2*H*u)
    d2 = 6*e*(L+4*D**2+4*H*E-2*D*u+4*H**2*u)
    J2 = [d2]+[-e*H*d1*i for i in s[1:]]
    G = [r-i*t/2 for r,i in zip(R,s)]
    I = [2*f-2*i*tr(J2)+i*t*t/2-2*t*r for f,i,r in zip(J2,s,R)]
    sq = sum(r*r for r in R)
    U = [i*r*r-2*t*r/3-i*sq/2+i*t*t/4 for r,i in zip(R,s)]
    assert tr(I)==-6*tr(J2) and tr(U)==t*t/3-sq
    X,Y = H**2+u,D-u
    F = 2*X+Y
    assert t==6*e*F
    for v,b,n in [(G,3*X,-2*Y),
                  (I,-6*H*d1+18*e*F*Y,2*(d2-H*d1)+24*e*F*Y),
                  (U,-3*e*X**2,4*e*X*Y)]:
        assert v[0]==b and all(v[a]==s[a]*e*(n-b) for a in (1,2,3))
    return G,I,U

for e,j in product((1,-1),(0,1)):
    checks=0
    # tensor differences polynomial; degree bounds in H,D,E,L,u: 4,2,1,1,2
    for point in product(range(-2,3),range(-1,2),range(2),range(2),
                         (1,2,3) if j else (0,)):
        blocks(e,*map(Q,point)); checks+=1
    print('frame',e,j,checks)

# Closed, pure +12 vectors, no radiation; C=1 as the curvature unit.
A,B,x=Q(3,25),Q(31,50),Q(13,37)
for T in map(Q,(-2,-1,0,1,2)):
    D=1-T*T
    g,i,v=blocks(1,T,D,-2*T*D,2*(3*T*T-1)*D,x*D)
    res=[a+A*b/6+B*c for a,b,c in zip(g,i,v)]
    assert res==[Q(57,50)*k for k in (1,-1,-1,-1)]
print('closed Lambda/C, beta C, alpha/beta:',res[0],B,A/B)

# h=1 in H units. Directly integrate linear brackets via zeroth/second moments.
for p,a in [(8/3,3),(1+sqrt(2/3),6/25),(1+sqrt(2/3),1/3)]:
    m=p/(3*p+1)
    lo=-2+4*a*p*(3-p)
    hi=-2+4*a*(1+p*(2*p-3))
    residual=-((1-m)*lo+m*hi)/2
    moved=residual+2*a*m
    assert min(lo,hi)>0 and abs(moved-(1-2*a*(p+(2-p)*m)))<1e-12
    print('L0 L1 tr/G res/G amp var f J:',*(round(y,8) for y in
          (lo,hi,moved,residual,6*a*max(p,2),4*a*p*p,1-2*a*max(p,2),1-2*a*max(p,3))))
```

Observed output:

```text
frame 1 0 60
frame 1 1 180
frame -1 0 60
frame -1 1 180
closed Lambda/C, beta C, alpha/beta: 57/50 31/50 6/31
L0 L1 tr/G res/G amp var f J: 8.66666667 84.66666667 -13.81481481 -15.59259259 48.0 85.33333333 -15.0 -17
L0 L1 tr/G res/G amp var f J: 0.06383672 0.06383672 0.10327348 -0.03191836 2.88 3.16767344 0.04 -0.44
L0 L1 tr/G res/G amp var f J: 0.86643989 0.86643989 -0.2454535 -0.43321994 4.0 4.39954644 -0.33333333 -1.0
```
