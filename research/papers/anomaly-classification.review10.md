# A01 / R10 v6 · Independent physical-relevance review 10

<!-- review: physics caa958eba796038d134d63740623a9c8c149af9cd1cb6e55c671decda34d0617 -->

**Verdict: retain the exact classification and both comparisons as conditional statements. Minor clarifications recommended; hold external submission.** I found no failing coefficient ray, missing energy-sign hypothesis in the theorem or error in either new tensor substitution. Neither substitution establishes a controlled semiclassical violation. The scalar case has a concrete Hadamard two-point function; the Maxwell case takes a vacuum stress formula as input. These are different levels of evidence. This is an agent assessment, not peer review, human QFT-on-curved-spacetime approval or a Lean replay.

**Binding and scope.** I read and hashed [v6](anomaly-classification.md): 75,534 bytes, 867 lines, SHA-256 `caa958eba796038d134d63740623a9c8c149af9cd1cb6e55c671decda34d0617`. I checked the predecessor separately (§6). Bare equation numbers and references [1]–[24] follow v6; [25]–[29] are additional primary comparisons. The two vacuum matches have respectively $(D_\star\sup|R|,D_\star\sup|Y''/Y|)=(7.44,2.48)$ and approximately $(2.791,3.070)$, **not** simultaneous small curvature and slow variation. The extension to the full sphere is analytical. No conclusion about the unspecified state, dynamics or global structure of every admitted solution follows.

| Symbol | Meaning in this report |
|---|---|
| $G,T^Q,Q_1,Q_3$ | Total Einstein source, model (1), its first and third tensor contributions $-\alpha H^{(1)}/6,-\beta H^{(3)}$ |
| $S_{\rm res},S_{\rm tr}$ | Residual $G-T^Q$ and transferred source $G-Q_1$ |
| $\alpha,\beta;A,B;D_\star$ | Einstein-unit length-squared coefficients, signed $\varepsilon(\alpha,\beta)$, largest absolute coefficient |
| $\varepsilon,j,r,w$ | Base sign (cosmological positive), slice index, proper base coordinate and warp |
| $H,u,X,Y,F$ | $w'/w,j/w^2,H^2+u,H'-u,2X+Y$; prime means base derivative |
| $\Pi,N; f_R,J$ | Residual base and null coefficients, action-sector factor $1-2AF$, null-Ricci multiplier $f_R-2BX$ |
| $h,\mu,p,a,b$ | Flat limiting and transition rates, $\mu/h,Ah^2,Bh^2$ |
| $p_\star,b_0,d_\star,\bar\xi_\star$ | $1+\sqrt{2/3}$, saturation $1/(2d_\star)$, $p_\star(3-p_\star)$, $p_\star/(3p_\star+1)$ |
| $w_0,c,K,C,x,q$ | Curved central radius, rate, $w_0^{-2},c^2,K/C,(B+5A)/(B-A)$ |
| $h_\infty,\nu,T,\xi,z_\star,L,M$ | Positive limiting rate, transition rate, $\tanh(\nu r),T^2,1-\xi$, flat and curved brackets $N/Y$ |
| $\theta,\lambda,k,\mathcal I(P)$ | Conformal base coordinate, affine parameter, line tangent, affine integral of tensor $P$ on (12) |
| $\Lambda,C_r,\psi,V$ | Cosmological constant, extra radiation density coefficient, reconstructed scalar and its potential |
| $\ell_P,\kappa,\eta$ | Planck length, $8\pi G_{\rm N}$, full Lorentzian matter-side $R^2$ action coefficient |
| $N_s,N_D,N_v,n_E$ | Counts of real conformal scalars, massless Dirac and Maxwell fields, $N_s+11N_D+62N_v$ |

## 1. Findings on the revision

**R10v5M1 and R10v5P1 met.** The abstract now says *suprema*, names the four choices and identifies negative $f_R$ in the positive-transfer example. A pointwise version would fail at $\xi=1/3$; static $R$ is negative. At $p=8/3$, $a=b=3$, $f_R=-15+4\xi$ stays negative, approaching $-11$. The flat weight from (14) has mean $\langle\xi\rangle=p/(3p+1)=8/27$ by integrating the derivative of $T(1-T^2)^{1+1/(2p)}$. Thus $\langle f_R\rangle=-373/27$, $\langle J\rangle=-421/27$; both ratios have **negative denominator**, so both numerators are positive. At $p_\star$, $a=b=6/25$ or $1/3$, the transferred integral is negative then positive and both transferred null brackets are negative near the ends. This confirms A01j and j.1. The metric, and generally the residual potential, changes at fixed coefficients.

**R10v6P1 · minor, abstract and §6.1.** Replace “Other rates give either sign” by “At the same coefficients, allowing the coupling profile to change gives either sign.” With $f_R<0$ everywhere, the integrated Hessian vanishes and $R_{kk}<0$, so *that subclass* cannot give either sign. This is a scope clarification, not a counterexample to the intended reading. The following full threshold calculation is my analytical check, not a v6 claim.

For $p=p_\star$, $a=b$, $b_0\le b<1$, the transferred ratio is $1-2b(d_\star-\bar\xi_\star)$ and its null bracket is $-2+4b(d_\star-\xi)$. Hence the **integral turns positive** precisely for $b>b_I=1/[2(d_\star-\bar\xi_\star)]$, but **pointwise NEC** needs $b\ge b_N=1/[2(d_\star-1)]$. Here
$$
b_0<1/4<b_I<1/(2p_\star)<b_N<1.
$$
Indeed $p_\star<d_\star-\bar\xi_\star=p_\star+(2-p_\star)\bar\xi_\star<2$, $1/2<d_\star-1<p_\star$, $d_\star=p_\star+1/3>2$. The two transfer thresholds are about 0.26764 and 0.43485. In between $b_I$ and $1/(2p_\star)$ the transferred integral is positive **even with positive central** $f_R$; the coupling changes sign before the ends. At $b=1/4$ the zero of $f_R$ is only limiting. No positivity of a kinetic operator follows.

### Closed Maxwell equation: R10v5P2a

**Tensor test met, physical identification open.** I used [5, pp. 9–10, (2.13)–(2.14), (3.1) and footnote 1; pp. 14–16, (4.1)–(4.6) and next paragraph](https://arxiv.org/pdf/2308.11040v1#page=9). Their first tensor is the same; their third has the opposite sign *and* the opposite stress prefactor. They put $G_{\rm N}=1$ and set the extra gravitational first-tensor coefficient to zero. Their separate radiation component must not be added twice. I compared their **density and trace independently** to the mixed tensor (§8). Their equations require $\kappa\langle\rho\rangle=3X-\Lambda$, $\kappa\langle T^a{}_a\rangle=4\Lambda-6F$ with no extra radiation. Isotropy fixes the spatial pressure without division by $H$.

At $x=13/37$, $\alpha C=3/25$, $\beta C=31/50$ both brackets vanish identically, $\Pi/C=57/50$. The ratio is $12/62$ as required. $Y=(C-K)z_\star>0$, so this is **not** [5]'s constant-curvature ansatz. Only at the ends is $X=C$ a root of $X(1-\beta X)=\Lambda/3$. The roots multiplied by $\beta$ are $31/50,19/50$; this chooses the **upper**, rejected in [5] at fixed $\Lambda$ as $\beta\to0$. Holding $\beta\Lambda$ fixed instead sends both the tuned $\Lambda$ and $C$ to infinity. Neither this branch nor [5, p. 12, (3.2)]'s substitution of lower-order derivatives is selected by the theorem. The full round extension is necessary for this comparison, not a quantization with reflecting conditions at the missing equator.

**R10v6P2 · recommend clarifying the Maxwell source and the subtraction test, §6.5.** The opening of [5, §IV] literally says scalar fields; (4.3) **explicitly** lists massless spin one. Call this a substitution in the displayed spin-one formula, not a separate derivation there of a globally transported Maxwell state. On the cylinder a useful independent control is [28, pp. 5, 8, (2)–(4), (14)–(16)](https://arxiv.org/pdf/gr-qc/0104100v1#page=8): Altaie uses $+---$, unit time lapse, and quotes the physical zero-temperature photon density $11/(240\pi^2w^4)$. Multiplication by $8\pi G_{\rm N}$ gives **132**, not **222**, in the paper's units $\ell_P^2/(360\pi w^4)$. The former agrees numerically with the $-18$ prescription, not proof of its full subtraction prescription. The $+90$ offset to $+12$ is exactly $3\Delta\alpha$ in numerator units. It is not evidence for an additional gas. In the direction $+12\to-18$, holding the *old* cylinder number fixed would manufacture **positive** radiation.

The sensitivity is stronger than a mismatch at one point. With geometry and $\beta$ fixed an uncompensated change gives
$$
(\delta M_0,\delta M_1)=4C\delta\alpha\,(2+x,-1).
$$
Either nonzero sign breaks residual NEC at the centre or near the ends. For the vector switch $C\delta\alpha=-3/10$, these are $-522/185,6/5$. A conserved radiation adjustment has null sum $4C_r/(3w^4)=O(z_\star^2)$; it **cannot restore saturation** because the shift has a nonzero $z_\star$ term. Changing $\Lambda$ cannot cancel a null component. Keeping the net coefficient fixed by compensation is a different operation.

I checked the [earlier Maxwell qualifications](../anec/round2/hadamard3.md#L79) and [net argument](../anec/round2/hadamard4.md#L9). [25, Fewster–Pfenning, pp. 8–9, 12, (36), §IV, (69)](https://arxiv.org/pdf/gr-qc/0303106#page=8) treat a potential on co-closed tests, with an ultrastatic compact base of trivial first homology (true for $S^3$). [26, Brunetti–Guido–Longo, pp. 11–15, (1.6)–(1.7), Lemma 1.9, Prop. 1.10, Cor. 2.2](https://arxiv.org/pdf/funct-an/9302008#page=11) start with a covariant net, representation and invariant cyclic vector; extending it and uniqueness for a given vacuum do not by themselves equate a separately constructed cylinder Fock state with that vector. A possible **conditional** bridge: splice the round conformal warp to a static past, transport the same state, use equal traces and conservation to fix $w^4\Delta\rho$ in that past, and use locality to return to the original interval. This needs an actual compatible field-strength transport and a common conserved prescription with the matched cylinder value. A field-strength wavefront test alone is not a proof of (36) or of that value. No such identification or human assessment is established by this report.

### Flat scalar strip: R10v5P2b

**Kernel and conditional local argument met.** On the entire open conformal time strip, Minkowski causal segments cannot leave and return. Finite interior time endpoints of inextendible causal curves are excluded by the speed bound and completeness of $\mathbb R^3$. Both metrics are globally hyperbolic; the conformal identity is orientation and time-orientation preserving with positive smooth interior multiplier. No uniform endpoint control is required for compact test supports. [24, Pinamonti, pp. 3–4, Defs. 1.1–1.2 and CLoc; pp. 6–9, (1)–(3), Lemmas 2.1–2.4](https://arxiv.org/pdf/0806.0803v2#page=3) applies. The weight-one solution is $f/w$; inverse test weight three gives $w^3 f$ because $d{\rm vol}_g=w^4d{\rm vol}_m$. Hence positivity follows by smearing the restricted vacuum with $w^3 f$ in each argument, the antisymmetric part agrees with the causal propagator and the wavefront condition transports. This does not differentiate a renormalized coincidence limit.

I read [3, Urban–Olum, p. 7, (28)–(32)](https://arxiv.org/pdf/0910.5925v2#page=7) including the **mixed** indices. $w^{-4}$ multiplies the flat vacuum stress, zero. The transformed terms are $-2\beta_{\rm UO}(-H^{(3)})-\gamma_{\rm UO}H^{(1)}/6$, $\gamma_{\rm UO}=-2\beta_{\rm UO}=1/(2880\pi^2)$. Their (33) after null and boundary simplifications would **not** suffice for the full tensor. The paper's compact cutoff of $\log w$ about an interior diamond is valid given the same local prescription: both the local metric and the restricted two-point distribution agree there. The cutoff is not required to satisfy the shrinkage and compact-deviation conditions of [3, p. 4, (5)–(7)] used for a different, excited-state construction. The actual warp does not satisfy that set of conditions. No analogous inference on the non-GH static domains.

**R10v6P3 · recommended stress check, not a theorem defect.** Keep the prescription conditional; distinguish the above kernel proof from a choice of conserved stress by citing a point-splitting construction. [27, Moretti, p. 4 (2), pp. 8–9, Thm. 2.1 (18)–(23), especially (a),(b),(e)](https://arxiv.org/pdf/gr-qc/0109048v2#page=8) gives a conserved local prescription, a geometric conformal trace and zero massless Minkowski vacuum value. Its on-shell correction parameter is **not** the matter-action $\eta$. It does not by itself identify every finite term with [3]. As a second check of [A13c](../../logs/20261228T170002Z.md#scalar-state-provenance), use a **time-only** smooth splice to $w=1$ outside a compact interior time interval on auxiliary Minkowski space. This preserves homogeneity. With identical geometric trace in a single prescription, the conserved isotropic stress difference has $(w^4\Delta\rho)'=0$, vanishes in the flat past and hence vanishes locally on the original strip. A general spacetime cutoff would *not* justify that homogeneous ODE; v6 correctly uses the spacetime cutoff only for the direct local formula.

At $a=b=b_0=(12-3\sqrt6)/20$, $\Pi=3h^2(1-b_0)$ and $N=0$ exactly. This time $\beta h^2<1/4$ selects the lower limiting root, but $h^2=b_0/\beta$ still diverges at fixed shape. An uncompensated $\delta\alpha$ at fixed geometry changes the two brackets by $4h^2p_\star\delta\alpha\,(3-p_\star,2p_\star-3)$. Both factors are positive: either sign loses the vacuum equality, but **only a negative change** loses residual NEC. This differs from the closed case. The kernel and zero flat normalization alone cannot fix this freedom.

**What is actually negative in the two matches?** In both, $S_{\rm res}=-\Lambda g$, so $\mathcal I(T^Q)=\mathcal I(G)<0$ and $\mathcal I(S_{\rm res})=0$. The affine boundary term integrates to zero. Normalizing by $-R_{kk}\,d\lambda$ gives $\langle J\rangle=0$ and
$$
\frac{\mathcal I(S_{\rm tr})}{\mathcal I(G)}=\langle f_R\rangle=2\beta\langle X\rangle
=\begin{cases}589/925&\text{Maxwell},\\ (9-\sqrt6)/50&\text{scalar}.\end{cases}
$$
For the round line the weight in $T$ is $\sqrt{1-T^2}$, mean $\xi=1/4$, so $\langle X\rangle/C=19/37$. Flat gives $2b_0\bar\xi_\star=1/(2p_\star+4)$. Thus even the **transferred averages are negative** in these comparisons, as are the separate $Q_1,Q_3$ averages. In each case $J$ is strictly decreasing affine in $\xi$, crossing at the corresponding mean, although $f_R$ has a positive floor. These are analytical consequences, not a kinetic or stability diagnosis.

## 2. Signed reduction, regimes and units

The base block of the connection follows from $\partial_r g_{ij}=2Hg_{ij}$: $\Gamma^r_{ij}=\varepsilon Hg_{ij}$ and $\Gamma^i_{rj}=H\delta^i_j$. Tangential sectional curvature is $\varepsilon X$, normal sectional curvature $\varepsilon(X+Y)$; Codazzi cross terms vanish. The mixed Ricci eigenvalues are $3\varepsilon(X+Y),\varepsilon(3X+Y)$ with multiplicities one and three. The base-minus-fibre difference times $-\varepsilon$ gives $-2Y$; in the third tensor multiply by the eigenvalue sum minus $2R/3$. Explicitly, the factor is
$$
3\varepsilon(X+Y)+\varepsilon(3X+Y)-\tfrac23 R=-2\varepsilon X,
$$
so the third tensor contributes $4\varepsilon XY$ before multiplication. The null Hessian gives $R''-HR'$ for unit base component. Restoring metric terms yields
$$
\Pi=3X+3A(FY-2HF')-3BX^2,\qquad
N=-2Y+2A(F''-HF'+2FY)+4BXY.
$$
$X'=2HY$, $F'=4HY+Y'$ cancel $\Pi'+3HN$ even at $H=0$. Fibre-null saturation does not negate the crossing-null test at each point. §8 checks both blocks for the two signs and both slice choices. The [free-jet coordinate derivation](anomaly-classification.review5.md#7-independent-executable-check) is a separate reproducible route, not code I executed.

* Flat (15) needs $Ap(3-p)>0$ and $B+Ap(2p-3)>0$; adding $A(3-p)(2p+3)>0$ to the latter gives $B+9A>0$. In (17) the losses are bounded by $9As$ or $11|A|s$ for its displacement $s$ from 3, less than half the available margin. The recipe gives $h\ell$, not $h^2$. At $\alpha=0$ use the curved sign of $\beta$ and on $\beta=-9\alpha\ne0$ the curved sign opposite $\alpha$. The alternative has $L_0=26/3,L_1\ge2/3$ inside including the seam and $M_0>2/3,M_1>74/3$ outside. The origin reduces to integrable NEC; Minkowski is nonvacuous.
* At $\alpha=0$ in flat cosmology, a positive-$\beta$ upward crossing between two strictly interior levels of $|H|<1/\sqrt{2\beta}$ violates the residual inequality. Even touching either threshold forces an exponential bound giving finite $\int w\,dt$ at one end. This contradicts nonzero constant $w\dot t$ on an all-real affine geodesic. Thus $H'\le0$ (immediate at $\beta\le0$); any nonzero value gives the same contradiction. Not a general spacetime rigidity theorem.
* On (12), $N/w^2=JR_{kk}-d^2 f_R/d\lambda^2$. The first derivative $-2AF'/w$ vanishes at both ends separately. Bounded multipliers and $N/Y$ with (13) give absolute convergence. For strict brackets $\int JR_{kk}>0$, forcing $J<0$ somewhere, not necessarily a crossing. No division by either coupling is safe without its own sign check.

Use the unit geodesic base direction, not all boosts. For $Y>0$, $Y''/Y=2\nu^2(3\xi-1)$ and $\sup|Y'/Y|=2\nu$. A bound at zeros would require $D_\star|Y''|\le\delta|Y|$ there too, $\delta<1$. This is not the [R19 §5.1](frw-classification.md#51-a-joint-diagnostic-and-reproducible-bounds) ratio of sup norms: here those unscaled first and second ratios are $4\nu/(3\sqrt3),2\nu^2$. The mixed Ricci maximum magnitude is $3(X+Y)$ on these profiles. Direct endpoint optimization gives:

| Profile | $\sup\lvert R\rvert$ | $\sup\lvert Y''/Y\rvert$ | $\inf f_R$ | $\inf J$ |
|---|---|---|---|---|
| Flat | $6h^2\max(2,p)$ | $4p^2h^2$ | $1-2\max(ap,2a)$ | $1-2\max(ap,2a+b)$ |
| Curved | $12C$ | $4C$ | $1-2\max(A(C+K),2AC)$ | $1-2\max(A(C+K)+BK,(2A+B)C)$ |

An extremum only at $\xi=1$ is not attained. Multiply the first two columns by $D_\star$ for the joint test, and by $\ell_P^2$ instead for the Planck test.

1. In (17), $2<p<4$, $2|a|p|3-p|\ge1$ force scaled values $>3,>4$; $A<0$ has $f_R>1$ but $A>0$ starts negative. Even for general (15), $a>0$ forces $a\ge2/9$, and $a<0$ forces $p>3,b>1/2$. Neither passes amplitude. Slow controls $A=B=1$, $p=1/5,h^2=2$ give $(24,8/25)$, floors $(-7,-11)$ and brackets $(62/25,46/25)$. For $h^2=1/p$ at small $p>0$ the costs are $(12/p,4p)$ and floors $(1-4/p,1-6/p)$. Small relative derivative alone is possible.
2. Adding $2+x$ copies of the curved end inequality to the centre in (19) gives $BC\ge(3+x)/(4(1+x))>1/2$. Thus costs $>6,>2$. At equality $AC=(1-x)/(4(1+x))$, $N=0$, floors $(2x/(1+x),-6AC)$. In (20), $D_\star=B$, costs $q+7+10/q\ge7+2\sqrt{10}$ and one third of it, $\inf J=-(q^2+q+2)/(2q)$. At $A=0$, $|\beta R|\in[27/2,18)$, derivative cost 6, $f_R=1$, $J\in(-2,-1/2]$.
3. Homogeneous flat costs $(48,256/3)$ in $|\alpha|$ units (scale by $D_\star/|\alpha|$), floors $(-15,\min(-15,-11-6B/A))$. Homogeneous curved costs $(96,32)$ in $B$ units, $\inf J=-15-32A/B$; $A/B=1/28$ gives the genuine crossing $f_R=(1-2\xi)/7$. The flat $p_\star$ family costs $(12b,4p_\star^2b)$ and floors $(1-4b,1-6b)$, including $(1/25,-11/25)$ and $(-1/3,-1)$ at the two strict rates. None passes the joint test.
4. At the Maxwell match the exact costs are $(186/25,62/25)$ and floors $(13/25,-18/25)$. At scalar saturation they are $((36-9\sqrt6)/5,(8+3\sqrt6)/5)$ and $(1-4b_0,1-6b_0)$. The [previous optimization](anomaly-classification.review7.md#3-separate-analytical-lead-sharp-simultaneous-flat-profile-test) is consistent: outside $3/2<p<3$ the flat end gives $D_\star h^2\ge1/2$ when feasible. Inside, $A=B=D_\star$ maximizes both brackets; lower bounds $2p/(3-p)$ and $2p^2/(1+2p^2-3p)$ on the derivative cost increase and decrease respectively and meet at $p_\star>\sqrt3$. There amplitude is smaller. This is not an optimum over all metrics or the R19 diagnostic.

**Field and action dictionary.** $\hbar=c_{\rm light}=1$, $\ell_P^2=G_{\rm N}$; multiply physical stress by $\kappa$. Traces are $-6\Box R,E_4/2$ in conformal flatness, so $\operatorname{tr}T^Q=\alpha\Box R-\beta E_4/2$. From [12],
$$
(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(N_s+6N_D+v_{\rm vec}N_v,n_E)+(-96\pi G_{\rm N}\eta,0).
$$
One Dirac is two Majoranas; $v_{\rm vec}=12,-18$ in the dimensional versus zeta/point-split prescriptions quoted there, not universal regulator rules. No nonempty such list gives $\beta\le0$. Signed $B$ is not a species count. Inverse-metric variation of $\int\sqrt{-g}R^2$ per volume gives $-H^{(1)}$; the $-2$ stress definition adds $2\eta H^{(1)}$ so $\Delta\alpha=-12\kappa\eta$ (half action $-48\pi G_{\rm N}\eta$). A Weyl variation gives $-12\Box R$ independently. Raising $\eta$ by $N_v/(1152\pi^2)$ mimics $12\to-18$, lowering it compensates. Changing the coefficient at fixed operator changes the residual test; moving a term intact keeps that residual and changes the operator, not an order reduction.

Both Planck diagnostics strictly below one require $n_E>6480\pi$ for tuned (20), $N_s>30720\pi$ for unshifted scalar-only homogeneous flat. At the two vacuum matches the respective requirements are $N_v>216\pi/5$ (**136** minimum), $N_s>360\pi(8+3\sqrt6)/5$ (**3472** minimum); e.g. enclose $\pi$ between 3.14159 and 3.14160 and $\sqrt6$ between 2.44948 and 2.44950. These are not “well below” guarantees. Increasing the counts at fixed shape does not reduce the coefficient-scaled ratios, or supply an estimate of stress fluctuations, stability or omitted terms. Failure of the illustrative cutoffs is also **not** a general no-go result for large-species limits.

## 3. Energy and realization attack

Entries below are global, in **NEC/WEC/DEC/SEC** order. “No” means failure somewhere, “?” not determined. The subscript 0 is the centre. I used the cosmological principal values $(\Pi;N-\Pi,N-\Pi,N-\Pi)$ and static $(N-\Pi;\Pi,\Pi-N,\Pi-N)$; the three extra tests after NEC reduce to $(\Pi,2\Pi-N,3N-2\Pi)$ and $(N-\Pi,N-2\Pi,2\Pi-N)$ respectively. The same rule applies to other blocks after replacing both coefficients.

| Tensor / regime | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G$ and $T^Q$ separately on all $Y>0,N\ge0$ witnesses | no | no | no | no |
| All zero tensors in Minkowski | yes | yes | yes | yes |
| Residual flat (17) or homogeneous, cosmological | yes | $b\le1$ | $b\le1$ | $b\ge1$ and $3N_0\ge2\Pi_0$ |
| Residual same flat choices, static | yes | $b\ge1$ and $N_0\ge\Pi_0$ | $A<0$ | $b\le1$ |
| Residual curved (20) or homogeneous, cosmological | yes | no | no | yes |
| Residual curved (20), static | yes | $q\le4/3$ or $q\ge2$ | $q\le5-\sqrt{17}$ or $q\ge5+\sqrt{17}$ | no |
| Residual homogeneous curved, static | yes | yes | yes | no |
| Residual curved saturation, cosmological / static | yes / yes | yes / no | yes / no | no / yes |
| Residual slow controls, cosmological / static | yes / yes | no / yes | no / yes | yes / no |
| Residual cosmological $p_\star$, $a=b\in[b_0,1)$ | yes | yes | yes | no |
| $S_{\rm tr}$ same $p_\star$ interval | $b\ge b_N$ | $b\ge b_N$ | $b\ge b_N$ | no |
| $S_{\rm tr}$ all curved witnesses or slow controls | no | no | no | no |
| $S_{\rm tr}$ flat (17) or homogeneous, cosmological / static | $A>0$ / $A>0$ | $A>0$ / no | $A>0$ / no | no / $A>0$ |
| $Q_1$ on witnesses | $A=0$ | $A=0$ | $A=0$ | $A=0$ |
| $Q_3$ on witnesses, cosmological / static | $B\le0$ / $B\le0$ | $B=0$ / $B\le0$ | $B=0$ / $B\le0$ | $B\le0$ / $B=0$ |
| Residual, unrestricted law | yes | ? | ? | ? |
| $G,T^Q,S_{\rm tr}$ separately, unrestricted law | ? | ? | ? | ? |

* $T^Q_{kk}\le G_{kk}<0$ on the chosen line compares one contraction, not norms. At each point there is a crossing direction, so both fail all four there. With positive cosmological $\Lambda$ at either vacuum match, $-\Lambda g$ passes the first three and fails SEC, and $G+\Lambda g=T^Q$. No NEC slack exists there: assigning any $C_r>0$ to the model at fixed geometry subtracts $4C_r/(3w^4)$ from residual $N$. A negative reassignment need not be a realizable state. For the strict $p_\star$ cases the positive allowance is exactly $\tfrac34\inf w^4N=3h^2p_\star L/4$ since $1-2/p_\star<0$; for the homogeneous fast flat case it is zero since $1-2/p>0$. This is a split test, not the unmodified law or evidence of an occupation spectrum. Positive radiation alone passes all four tests, negative radiation fails all four.
* Flat $\Pi_\xi=-3h^2L/2$, $\Pi_0=3ah^2p^2$, $\Pi_\infty=3h^2(1-b)$. For $p>2$ the tests $3N-2\Pi,N-\Pi$ are decreasing for decreasing $L$, concave otherwise. For $A>0$, $2\Pi-N$ starts positive and is decreasing for increasing $L$, concave otherwise. For $A<0$, $\Pi$ stays negative. At the slow rates $N-2\Pi,3N-2\Pi$ instead start positive and increase by §6.4's derivative ($L\ge46/25,L_\xi=-16/25$ in the fixed control). For the $p_\star$ residual, $(2\Pi-N)/h^2=6(1-b)+(3-p_\star)Lz_\star>0$ and $\Pi_\infty>0$.
* In (20), $\Pi_\xi/K=-3M/2$, $M=q+(4/q-q)\xi$, $\Pi_\infty<0$. Static DEC reduces to the increasing test with centre sign $q^2-10q+8$; static WEC is minimized at the centre with sign $(3q-4)(q-2)$ for $q\le\sqrt8$, otherwise at a vertex with sign $q^2-5q+10-8/(q^2-4)>0$. Cosmological SEC has derivative $3Kz_\star M_\xi$ and positive endpoints. Homogeneous curved $\Pi_0/K=3(1+3AK-BK)<0$ and decreases. These are endpoint and vertex checks, not samples.
* **R10v6P4 · optional completion, §6.4.** The extra transfer and separate-term entries above are my extensions, not attributed to v6. For $S_{\rm tr}$ set $B=0$ at fixed metric in the residual formulas. The curved brackets then demand opposite signs of $A$, impossible. In the fast flat cases the end fails when $A<0$; for $A>0$, $p>2$ ensures the end is above the positive centre. In the slow cases the end fails. At $p_\star$, once the transferred NEC holds, the DEC test has second $\xi$ derivative $-4bh^2(2p_\star-3)<0$ and positive endpoints, while the limiting density $3h^2$ precludes SEC. For $Q_1$ the flat centre already fails since $X=0$; the curved bracket $-4A[(2C+K)-(3C+K)\xi]$ changes sign unless zero. $Q_3$ has base and null coefficients $(3BX^2,-4BXY)$, giving the listed signs. The static cylinder **normalization control**, not a $Y>0$ witness, has $G$ passing all four; each of $T^Q,Q_1,Q_3$ is radiation, passing all iff the corresponding coefficient $\alpha+\beta,\alpha,\beta$ is nonnegative and failing all otherwise. For the Einstein-static cylinder residual set $s_c=(\alpha+\beta)/w^2$ and for $S_{\rm tr}$ set $s_c=\alpha/w^2$: first three iff $s_c\le1/2$, SEC iff $s_c\le0$.

**Realization.** $\psi'=\sqrt N$, $V=\varepsilon(\Pi-N/2)$ give $N\,dr^2+\varepsilon(N-\Pi)g$ and $V_{,\psi}=-\varepsilon(\psi''+3H\psi')$ by conservation for strict brackets. The derivative in $e^{-\nu|r|}$ is analytic with nonzero endpoint limit since the end bracket is positive, so the potential extends past the finite field endpoints. $V_{,\psi\psi}\to\varepsilon\nu(3h_\infty-\nu)$, including cosmological $-7h^2/4$ at $p=7/2$ and $8h^2/9$ at $8/3$. The physical field and potential are $\psi/\sqrt\kappa,V/\kappa$. This realizes the **residual** with separately tailored potentials, not a common Lagrangian, a stability result or a state for the model tensor. No inversion at $N=0$ is needed.

## 4. Domain cuts, completeness and extensions

The four maps in §3 preserve the future cone (round time numerator $1+U_4\cos\theta>0$) and send (12) into individual Minkowski null lines. Absolute continuity on a compact interval survives smooth composition; strict timelike speed a.e. integrates to strict timelike separation. Neither surjectivity nor completeness of the image in Minkowski space is needed. $d\lambda=w\,dr$, $d\theta/d\lambda=w^{-2}$ and the fibre speeds squared $\varepsilon$ give nonzero affine tangents on both infinite tails. The absolute integrals are $2h\int_{-1}^1(1-T^2)^{1/(2p)}dT<4h$ and $\pi(C-K)/(cw_0)$ respectively; compare signs or ratios, not absolute values under different affine normalizations.

* A nearby ray exits the hemisphere at the equator during bounded cosmic time, hence at finite affine time; a diamond can accumulate there. The full sphere restores the missing points. **Every** selected segment realizes spherical distance $\Delta\theta<\pi\sqrt{x}<\pi$ (Maxwell: $\pi\sqrt{13/37}$ as full duration). Thus no timelike shortcut. Complete slices and the conformal speed bound give Cauchy time for the full round and Euclidean cosmologies.
* Both static charts admit escaping diamonds at finite optical distance. The flat slab nevertheless has complete geodesics. The curved chart separately loses the fibre null path $t=Z=e^y$ at fixed base and $z=0$ with finite tail $\int^\infty dZ/Z^2$; the quadric limit $(0,1,0,0)$ is a patch horizon, not the timelike boundary. In the unwrapped fibre the selected path has $\rho=0,\tau=\theta$. The optical map $(\sin\rho\,e^{i\varphi},\cos\rho\,e^{i\theta})$ into $S^3$ bounds path length **below** by $|\Delta\theta|$, whereas a future timelike path needs strictly less. Diamonds still escape at $\rho=\pi/2$. Periodic time would invalidate this argument.
* The constant slice curvature preserves the energy tests, realization and selected integral on each extension. With full and reparametrized fibre squared speeds $E,E_f$, $-\varepsilon\dot r^2=E-E_f/w^2$ and the parameter rate $w^{-2}$ are bounded; on finite intervals the base acceleration is bounded too. Complete fibres (including quadric geodesics with ambient acceleration $E_f$ times position, lifted to the cover) give all-type completeness of both flat models and both extensions. First exit in a convex normal neighbourhood excludes smooth extensions. [19, Galloway–Ling–Sbierski, p. 1, Thm. 1](https://arxiv.org/pdf/1704.00353v4#page=1) adds continuous inextendibility only for the smooth time-oriented timelike-complete **globally hyperbolic** cosmologies. Static continuous inextendibility unchecked. The curved cuts themselves are smoothly extendible and non-GH; the extensions need not meet the chart specification. No full-plane GH theorem follows.

## 5. Primary literature and overlap

These are checks at the stated equations or theorems, not abstract-based endorsements. PDF pages unless journal pagination is specified. The state sources [3], [5], [24]–[28] and the inextendibility theorem [19] are compared in §§1, 4.

* [1, Graham–Olum, pp. 2–3, (1), Condition 1 and validity paragraph](https://arxiv.org/pdf/0705.3193v2#page=2) print a strict sign and restrict attention to self-consistent semiclassical systems well below Planck curvature. The present non-strict integrable test has no such selection. [2, Flanagan–Wald, §I.C pp. 5–7, (1.9)–(1.12)](https://arxiv.org/pdf/gr-qc/9602052v2#page=6) use perturbations of Minkowski, reduced equations and transverse smearing. [3, pp. 8, 10, (37)–(42), §V](https://arxiv.org/pdf/0910.5925v2#page=8) truncate a localized transformation to second order and explicitly do not impose self-consistency. Their example is not v6's scalar substitution.
* [6, Burwig–Easson, p. 2, (2)–(5)](https://arxiv.org/pdf/2510.13971v2#page=2) use curvature control and null completeness. [7, same authors, PDF pp. 4–5, (2.3)–(2.6), Thm. 1 (3.4)–(3.5)](https://arxiv.org/pdf/2605.18965v2#page=5) require complete slices, positive whole-time $C^2$ scale factor and both null ends; independent-endpoint limits, no bounded-curvature requirement for that theorem. The nonstatic flat cosmologies meet these conditions; $H/w\to0$ gives $-2\int H^2/w\,dr$. This gives the total sign, not compatibility with the residual. [8, Skenderis–Townsend, p. 2, (2)–(6)](https://arxiv.org/pdf/hep-th/0602260v2#page=2) reverse scalar potential and slice curvature with the base sign, not two local coefficients.
* [9, Nakayama, pp. 2–5, PDF (2), (6)–(7), (10)–(12), (15)–(18)](https://arxiv.org/pdf/1211.4628v1#page=2): the expanded first tensor's time-minus-radial difference is opposite the null contraction, giving residual $-2\alpha[H'''+3HH''+6(H')^2]$. Only (16), after removing the box term, puts his $a_{\rm Nak}$ in the $\beta$ slot. His trace suggests $-2a_{\rm Nak}$, his local tensor $2a_{\rm Nak}$. Direct radial-minus-time for $-H^{(3)}$ is $4H^2H'$; do not infer a common normalization or allege a journal error. The logarithmic flow does not extend through these sign-changing $H$ profiles.
* [10, Asorey–Gorbar–Shapiro v1, pp. 5–6, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187v1#page=5) use a **negative** Weyl derivative. [21, Carlson et al. v5, p. 13, (2.9a)–(2.13)](https://arxiv.org/pdf/1607.01699v5#page=13) put a half in the action and a single coefficient in the stress. [12, Hawking–Hertog–Reall v4, pp. 7–9, (2.3)–(2.9), (2.16)–(2.18) and succeeding paragraphs, p. 11, (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7): match $\kappa(d_{\rm HHR},2a_{\rm HHR})$, not a Euclidean action sign. Pole regularity fixes the integration constant to **half** their counterterm parameter. Their closed continuation has $cw_0=1,Y=0$.
* [16, Simon 1990, journal p. 3730, end §V and §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes quantum origin from imposing genuinely small corrections. [20, Simon 1992, pp. 1954, 1957–58, (3)–(9), (30)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) uses particle-free homogeneous isotropic data. I read the scans, SHA-256 `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`, `c57d14a515a038219b0a60611795dfa8e028d5ce5420760ef5034be2e453ea4e`. With $U_2=w''/w$, $2HF'-YF=2Hw'''/w-U_2^2+2H^2U_2-3H^4-2uH^2+u^2$. Thus $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ **only in printed (9)**. For positive $\Lambda$, no matter, closed, perturbatively expandable, (35)–(38) yield $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ to first order and $C=K$, not the Maxwell witness.
* [17, Parker–Simon v1, pp. 7, 13–16, (2.3)–(2.5), (3.4)–(3.15)](https://arxiv.org/pdf/gr-qc/9211002v1#page=7) have third base component $+3X^2$, a closed vacuum contribution in the radiation reference after (3.5), and explicit nonzero-velocity division at (3.8) in first-order reduction. Expanding (3.12) by (3.13) gives $-\widetilde\alpha_3/\widetilde a_0^6$ versus plus in (3.14). Do not attribute a correction to the unchecked journal. [18, Santos et al., pp. 2–3, (6)–(10), (15a)](https://arxiv.org/pdf/0708.0411v2#page=2) include a Hessian and assume positive derivative for divided inequalities; their displayed flat scalar has opposite sign. Compare the undivided equation; at $\beta=0$ the transferred action here is $R-\alpha R^2/6$, not a general identification of $J$ with an action derivative.
* **Off-shell check of the changed R19 evidence.** On the unit cylinder [20, (3)–(5)] give $-18,-6,3$ in the time slots: coefficient $-2\beta_S$ after division by three versus $-6\beta_S$ from (9). Contracting the literal last term in [20, (4); 17, (2.4)] once leaves $R_{ab}R^{ab}-2\Box R$, not $-2\Box R$. Independently, $R_{ab}R^{ab}=R^2/3+(C_{abcd}C^{abcd}-E_4)/2$ for Weyl tensor $C_{abcd}$; the squared Weyl first variation vanishes on conformally flat backgrounds and Euler variation is a boundary term. Thus a common variational sign would require the one-third relation there. For the [later divergence test](../../logs/20261229T040002Z.md#a-conservation-test-for-the-printed-tensors), put $Z_{ab}=R^{cd}R_{cadb}$. Commuting one derivative of the Schouten Codazzi identity gives $\Box R_{ab}=\nabla_a\nabla_b R/3+g_{ab}\Box R/6+R_a{}^cR_{cb}-Z_{ab}$. The printed second tensor less $H^{(1)}/3$ then equals $Z=-H^{(3)}+gR^2/12$, with divergence $d(R^2/12)$, e.g. time component 72 for $H=t,j=0$ at $t=1$. This checks the literal formulas, not authorial intent; no extension of the dictionary beyond (9).
* [22, Anderson, lower erratum p. 2695, (3.3)](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), scan `2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0`: lower limit at the beginning of the universe; finite probability only for the time-symmetric bounce among asymptotically classical solutions, existing for **his** ratio above three. Not ANEC. Another nearby model [29, Cesar e Silva–Shapiro, pp. 5–7, (8), (10)–(12)](https://arxiv.org/pdf/2402.18785v3#page=5) has radiation and a logarithmic correction divided by the fourth power of the scale factor, not the present zero-additional-radiation tensor equation.

**Unavailable/unchecked.** Publisher PDFs or Harvest returned 401/403 for [4, Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [23, II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [11, Brown–Cassidy](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [14, Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757) and [17 journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339). [15, Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) publisher PDF and [alternate record](https://www.researchgate.net/publication/222625284_A_New_Type_of_Isotropic_Cosmological_Models_Without_Singularity) gave 403. No use of abstracts or secondary accounts in lieu of the equations. [13] background only. No priority verdict.

## 6. Evidence revisions and formal boundary

**Request snapshots, SHA-256.** I rehashed [002](../../logs/002-six-draft-review.md) `4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b`, [003](../../logs/003-review-requests.md) `f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc`, [047](../../logs/047-review-anomaly-classification.md) `74c68c9ebbfa139f6672f15ad60fe4a9f6355382e2121eefd87663d1c99830a4` and [R10 v5 closeout](../../logs/20261228T140002Z.md#classification-review) `cbd9c963ef993ce8516bf92fa4c548f31f3f0663f542d25e65dff3fe6902c3c7`. These are request records, not authentication of a third-party review. The state handoff texts linked in §1 hash to `d586a415144887f8dbc879984bc0066b085209d469b1a79880fa5dcba1922aed` and `7a1047a803530515bdcb62c0588a3a8920bfb99b9b9ecc6687327be45f524ee0`.

**R19 changed** from `02662d37` in the preceding reviews to [v5](frw-classification.md) `ea87cbb8423f511c7ace5a01400b5aa4f08c4aa07c953941d793dd8b5f66e58b`. §§1, 3.3, 5.1, 5.3 (9)–(13) agree after translating its $(a,U,f,F,D)$ to $(w,F,f_R,J,S_{\rm res})$ and its action coefficient to our $\eta$, not our $\kappa$. Its Majorana count is $2N_D$. The full shift, vacuum numbers, fixed-source root rejection and positive-versus-negative radiation direction agree. Do not revive the older half-action warning. Keep [R19v5P3](../../logs/20261229T040002Z.md#L316)'s distinction between a compensated prescription and an actual law change. Its new transfer profiles and open requests are not certified by this comparison.

**Order.** I checked the [public paper history](https://github.com/benbromhead/alcubierre_metric/commits/main/research/papers/anomaly-classification.md) and rehashed the raw drafts below and **all eight** corresponding public report files against the local reports. Dates are repository records, not independent time attestations. Report 1 names `52415e1b2aded46346daefc804057b06c6f411ff9751f939bf32ac58a56b050a` (minor revision; v1 not independently recovered).

| Public snapshot | Draft SHA-256 and earlier reports (report digest prefixes) |
|---|---|
| [09bb91e, Dec 12](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa/research/papers) | v2 `a0352f9f732453f27e300d1ab804a61826624831644edc5443c1288211faff1a`; [1](anomaly-classification.review.md) `5f7a3484` on v1, [2](anomaly-classification.review2.md) `06a539b9` favourable on v2 |
| [73387c7, Dec 12](https://github.com/benbromhead/alcubierre_metric/tree/73387c733b9058afaade6408544d7c2d2ec32cac/research/papers) | [3](anomaly-classification.review3.md) `5ebbeaff` and [4](anomaly-classification.review4.md) `5b172218` held v2 |
| [8c403a4, Dec 12](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff) | Statement and proof backfilled together |
| [fdf8f32, Dec 12](https://github.com/benbromhead/alcubierre_metric/tree/fdf8f323260ff7f56a8db2a3943a09c16c9a701b/research/papers) | v3 `fd5c12dc243b5aa9ecd870f7e9e2e6a148752ac69fc0605452bd51872d697123`, not the next reviewed digest |
| [8eb2ceb, Dec 13](https://github.com/benbromhead/alcubierre_metric/tree/8eb2cebf6fa5f09ac602d1fbb603c5d2125ad4bc/research/papers) | v4 `b2d70111f032fa50292479bf3cf8bcdfd79a3a22a3275b8872b28895b8a55d24`; [5](anomaly-classification.review5.md) `be5952f6`, [6](anomaly-classification.review6.md) `c1651943`, held |
| [d5ee605, Dec 28](https://github.com/benbromhead/alcubierre_metric/tree/d5ee60578ea88896ef67fbd34eff9e5b9398714f/research/papers) | v5 `c8a150b04427bca0e50bda7c83f1a8ab3ca9dab2023bd4091356b5844303752b`, also original checkout; [7](anomaly-classification.review7.md) `3b823309372735255bfca87e3e385557605ecfc83d24242ad3cfdd8fb0bfd1ec`, [8](anomaly-classification.review8.md) `3e793178178d9c1e90c7a4b654d99e5fb6864753da046f6107a7343c35e7be49`, held |

I did not establish a public release of v6. [Statement history](https://github.com/benbromhead/alcubierre_metric/commits/main/research/proofs/anec-m2-iff/Challenge.lean) and [proof history](https://github.com/benbromhead/alcubierre_metric/commits/main/research/proofs/anec-m2-iff/src/Main.lean) do not establish **public** statement-first registration.

**Static export plus existing `proof_status` for `anec-m2-iff` only.** I downloaded the seven public inputs and both maps at `8c403a4`. Every input matched both [SHA256SUMS](../proofs/anec-m2-iff/SHA256SUMS) and the [receipts](../proofs/anec-m2-iff/receipts.json) (`8877653300bc4723ce77db4ec9b1c252b1ddeeba7b36f7094a2818a787c72fb9`). [Challenge](../proofs/anec-m2-iff/Challenge.lean) `1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec`, [Main](../proofs/anec-m2-iff/src/Main.lean) `1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6`. Both agree with both internal receipts. `Statements.lean` imports Mathlib. Lean `v4.35.0`; [Lake request](../proofs/anec-m2-iff/lakefile.toml), [resolved manifest](../proofs/anec-m2-iff/lake-manifest.json) and reported export HEAD give Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` although `inputRev` is `v4.35.0`. Other resolved prefixes: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. [Comparator](../proofs/anec-m2-iff/comparator.json) selects only `MasterConjecture.m2_iff`, Challenge versus Main, nanoda enabled, permits `propext`, `Classical.choice`, `Quot.sound`.

The ledger reports intact challenge and this UTC order on 11 Dec 2026: creation 21:48:25 → failed declaration audit 84 at 21:51:09 (return −15 with manifest warning) → accepted submission 85 at 21:54:43 → plain 67 finished 21:57:51 → paranoid 71 finished 22:05:24. Both comparator verdicts accepted exit zero; modes, hashes, times and reported kernels match the public records (`nanoda`, `lean-default`, plus `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron` for 71). [Replay instructions](../proofs.md) are not a replay. Original execution, failed-audit trail and pre-export order are internal-only, not replayable from that export. No authenticated historic dependency cache, resolution of the warning or independent clean comparator run.

**Definition audit.** Public lines 1–242 agree. Challenge 13–64 gives coordinate derivatives, curvature, contraction order, Hessian and both tensor signs; read definitions rather than the action comment. Lines 103–134 demand affine acceleration on all reals, nonzero null velocity, componentwise AC competitors on nondegenerate compact intervals with strict future timelikeness a.e., and whole-line integration. Smooth coefficients bootstrap the ODE; constant extension of competitors preserves the a.e. tests. Lines 154–173 impose smooth Lorentz congruence, timelike $dt$, symmetry and conservation. Lines 181–221 quantify over the metric, source and curve, impose all sixteen equations everywhere, `Integrable` before sign, trivial extra admissibility, one smooth map with positive **domain** factor, both stress requirements and every residual null direction. No hidden matter, cosmological, radiation or GH assumption. Target 253–257 matches Main 6094–6098; the hole at 258 is not the separate solution. Main 6099–6114 uses `clause_N1`, `clause_A3`, `clause_H3` and `MC_anom_zero`. Only the first conjunct gives the biconditional. No WEC equivalence, pointwise strictness, tensor calculation, optimizer, extension or state claim follows just from that conjunct.

## 7. Request-by-request dispositions on these bytes

“Met” means checked locally, not publication approval. Earlier adverse decisions stand for their versions. R10-C1 and R10-P1–P4.1 include the corresponding A01 aliases.

| Request | Decision |
|---|---|
| R1 / R10d | Source package and definition correspondence checked (§6); historical provenance, warning and independent clean replay still open. |
| R2 | Met: numerical abstract, signs, species, units, action and simultaneous diagnostics (§§1–2). |
| R3 / R4 | A02-specific slow-variation and proper-image/domain-extension problems remain with R11. No transfer of this profile exclusion. |
| R5 | Met for named sources, including the added transfer examples. More detailed component tests in §3, P4 optional. |
| R6 | Met analytically: full-sphere segment distance, global tests, completeness, Cauchy property and inextendibility separately (§4). |
| R7 | Retain distinct signed static/curved classification. Cross-reference one FRW hypothesis map; do not duplicate the synthesis here. |
| R8 | **Open.** Obtain a human QFT-on-curved-spacetime assessment of both state bridges, subtraction and branch selection before submission. |
| R9 | Met: title and abstract describe a local law, not propulsion or a controlled semiclassical result. |
| R10a | Met for attribution and reduced-equation normalization only; no adjudication of [9] (15). |
| R10b | Met: flat staticity including threshold contact (§2). |
| R10c | Met: homogeneous cover, seam included; sharp profile necessity retained (§2). |
| R10-C1 / P4 / P4.1 | Met locally: notation key, different null coefficient and scalar curvature variables, curve versus tensor, numbered references; (17) prescribes $h\ell$. |
| R10-P1 / P2 / P3 | Met: affine obstruction and sign (§2), tailored scalar including smooth endpoints (§3), slab versus patch versus cover (§4). |
| R10v4M1 | Met: four named prescriptions; slow-only cases correctly outside fast energy rows. |
| R10v4M2 / R10v4P1 | Met: both Simon scans, particle-free matterless comparison and equation-only dictionary (§5). |
| R10v4M3 | Met: $\mathsf P_{rr}$ versus $\Pi$, vector weight versus null argument; both cuts named. |
| R10v4P2 | Met: coefficient change versus transfer and both integrated ratios; no current R19 half-action discrepancy. |
| R10v4P3 | Met: two-sided line, incomplete non-GH cuts, wall with Poincaré AdS$_3$ fibres, not AdS$_4$. |
| R10v4P4 | Met: [9] expanded tensor, [18] opposite displayed flat scalar sign and undivided comparison. |
| R10v4P5 | Met locally: [10] v1 and [12] v4, R19 notation translation; not a series-wide template audit. |
| R10v5M1 / P1 | Both met in the abstract. Clarify the coupling range of “either sign” as R10v6P1 above. |
| R10v5P2 | Met as framing: absence of a state assumption is not a nonexistence result. |
| R10v5P2a | Equation, no additional radiation, vector subtraction, upper root and full extension checked here; no independent global Maxwell state or specialist approval (R10v6P2). |
| R10v5P2b | Scalar strip, weights, local cutoff and dependence on fixed finite terms checked; point splitting conditional, not exported to walls (R10v6P3). |
| S01a / b / c / d | a: 18 is not attained. b: both cuts and extensions separated. c: no error allegation or human adjudication. d: contraction only. S01.1–7 map to a, d, R6, b, R5, R2, c. |
| S10a / b / c / d / e | a: shared FRW comparison, keep signed proof distinct. b: physical dictionary and limits, no broad small-and-slow answer. c: model theorem; keep P05 separate. d: scope fixed. e: local notation and references aligned. |
| S11a / a.1 | Historical equations open except checked lower erratum; no priority inference. |
| S11b / b.1 / b.2 / b.3 | Closed-slice and Jordan comparisons checked; Parker–Simon v1 checked, journal open; both Simon scans checked, literal discrepancy retained (b.2c needs edition check); Gao checked through rejected root. |
| S12a / b / c | a: this is the physics role only; require a separate same-hash correctness report and calculation. b: independent tensor check below plus ordered evidence, not replay. c: specific dispositions, retain R8 and the holds. |

S10.1–10 respectively map to R3, S10a/R7, S10c/R9, R1/S12b, S12a–c/R8, R2, S10d, S10e, S11a–b, S10c. No independent disposition of sibling-only R11–R19 or S02–S05/S08. New R10v6P1–P4 refine the interpretation, not the theorem. Recheck dependent claims if the underlying evidence changes.

## 8. Independent executable check

I ran this standalone Python 3 calculation by `exec` with fresh globals in isolated eval. Equivalent command: `python3 -` with the block on stdin and assertions enabled. Standard library only. No project or reviewer code was run. **Not Lean verification.**

Assumptions: four dimensions, §2's connection and sectional curvatures, warp-only Hessian, unit limiting rate. Thus $H=T$, $u=x(1-T^2)$ (zero flat), $d/dr=\nu(1-T^2)d/dT$; the first four warp derivatives divided by the warp are $H,U_2,U_3,U_4$. Code `v` is $\nu$ in those units. I compared [5, (2.14c–f)] density and trace, with the signs of (4.2), to direct mixed-block evaluation of (1) **before** testing (7), (9), (10). The static check reverses both input coefficients to hold the signed pair fixed. This is polynomial arithmetic in $\mathbb Q(\sqrt6)[T]$ for the listed profiles, not interpolation or a free-metric proof. The switch holds the old metric fixed; the slow case is scaled to unit limiting rate. For a null coefficient polynomial the measure is proportional to $(1-T^2)^{1/(2\nu)-1}\,dT$. After multiplying by the common denominator $(1+\nu)(1+3\nu)$, its normalized moments of orders 0, 2, 4 are exactly the three entries in `w` by integration by parts. The optional ratio assertions are exact, not tests of decimal agreement.

```python
from fractions import Fraction as Q
from math import sqrt, pi, floor

# Exact coefficients of T**i * sqrt(6)**j, j=0,1.
class P(dict):
    def __add__(a,b):
        d = P(a)
        for k,v in poly(b).items():
            d[k] = d.get(k,0) + v
            if not d[k]: del d[k]
        return d
    __radd__ = __add__
    def __neg__(a): return a*(-1)
    def __sub__(a,b): return a+(-b)
    def __rsub__(a,b): return b+(-a)
    def __mul__(a,b):
        d = P()
        for (i,j),v in a.items():
            for (n,m),s in poly(b).items():
                k = i+n,(j+m)%2
                d[k] = d.get(k,0)+v*s*(6 if j+m==2 else 1)
                if not d[k]: del d[k]
        return d
    __rmul__ = __mul__
    def __pow__(a,n):
        r = poly(1)
        for _ in range(n): r = r*a
        return r
    def diff(a): return P({(i-1,j):i*v for (i,j),v in a.items() if i})
def poly(v): return v if isinstance(v,P) else (P({(0,0):Q(v)}) if v else P())
def num(v,t=0): return sum(float(a)*t**i*sqrt(6)**j for (i,j),a in poly(v).items())
T,rt = P({(1,0):Q(1)}),P({(0,1):Q(1)})
p = 1+rt*Q(1,3)
b0 = (12-3*rt)*Q(1,20)
z = 1-T*T

def test(name,v,x,a,b,ratio=None):
    H,u = T,x*z
    def d(f): return v*z*f.diff()
    U2 = d(H)+H**2
    U3 = d(U2)+H*U2
    U4 = d(U3)+H*U3
    X,Y = H**2+u,U2-H**2-u
    # Independent density and trace from [5] (2.14c-f), including curvature.
    rho1 = -36*H*U3+18*U2**2-36*U2*H**2+54*H**4+36*u*H**2-18*u**2
    tr1 = 36*U4+108*H*U3+36*U2**2-180*H**2*U2-72*u*U2
    rho = -a*Q(1,6)*rho1+3*b*X**2
    tr = -a*Q(1,6)*tr1-12*b*U2*X
    for e in (1,-1):
        # Eigenvalues of the mixed Ricci and Hessian in the two blocks.
        al,be = e*a,e*b
        r,s = 3*e*U2,e*(U2+2*X)
        R = r+3*s
        l,m = -e*d(d(R)),-e*H*d(R)
        def block(t,hess):
            one = 2*hess-2*(l+3*m)+Q(1,2)*R**2-2*R*t
            three = t**2-Q(2,3)*R*t-Q(1,2)*(r**2+3*s**2)+Q(1,4)*R**2
            return t-Q(1,2)*R,-al*Q(1,6)*one,-be*three
        G,P1,P3 = block(r,l)
        Jg,Q1,Q3 = block(s,m)
        assert not (P1+P3+e*rho) and not (P1+P3+3*(Q1+Q3)-e*tr)
        Pi = -e*(G-P1-P3)
        nr = e*(Jg-G-Q1+P1-Q3+P3)
        nt = e*(Jg-G-Q1+P1)
        ng = e*(Jg-G)
        assert not (ng+2*Y) and not (d(Pi)+3*H*nr)
        F = R*e*Q(1,6)
        assert not (Pi-3*X-3*a*(F*Y-2*H*d(F))+3*b*X**2)
        assert not (nr+2*Y-2*a*(d(d(F))-H*d(F)+2*F*Y)-4*b*X*Y)
        if ratio is not None:
            assert not nr and not (Pi-3*(1-b))
    # Integrate the actual null polynomials with weight z**(1/(2*v)-1).
    def moment(f):
        assert all(i in (0,2,4) for i,j in f)
        w = [(1+v)*(1+3*v),v*(1+3*v),3*v**2]
        return sum(c*rt**j*w[i//2] for (i,j),c in f.items())
    if ratio is not None: assert not (moment(nt)-ratio*moment(ng))
    print(name, 'Pi0,N0,dNtail,transfer', *(f'{x:.8f}' for x in
          (num(Pi),num(nr),-num(nr.diff(),1)/2,num(moment(nt))/num(moment(ng)))))

for label,v,x,a,b,r in [
    ('vector',1,Q(13,37),Q(3,25),Q(31,50),Q(589,925)),
    ('switch',1,Q(13,37),-Q(9,50),Q(31,50),None),
    ('scalar',p,0,b0,b0,(9-rt)*Q(1,50)),
    ('low',p,0,Q(6,25),Q(6,25),None),
    ('high',p,0,Q(1,3),Q(1,3),None),
    ('fast',Q(8,3),0,3,3,None),
    ('slow',Q(1,5),0,2,2,None)]:
    test(label,v,x,a,b,r)
print('minimum counts',floor(216*pi/5)+1,floor(360*pi*num(4*p*p*b0))+1)
```

Observed stdout (rounded display, **not bounds**). `dNtail` is $-\tfrac12\partial_T N(1)=\lim_{\xi\to1}N/(1-\xi)$, not $N/Y$; `transfer` is the transferred integral divided by the negative total. The count line is a numerical check of the inequalities in §2.

```text
vector Pi0,N0,dNtail,transfer 1.14000000 0.00000000 0.00000000 0.63675676
switch Pi0,N0,dNtail,transfer 0.35110299 -1.83024105 0.77837838 1.54486486
scalar Pi0,N0,dNtail,transfer 2.30227038 0.00000000 0.00000000 0.13101021
low Pi0,N0,dNtail,transfer 2.37575508 0.11595918 0.11595918 0.10327348
high Pi0,N0,dNtail,transfer 3.29965983 1.57388509 1.57388509 -0.24545350
fast Pi0,N0,dNtail,transfer 64.00000000 23.11111111 225.77777778 -13.81481481
slow Pi0,N0,dNtail,transfer 0.24000000 0.49600000 0.36800000 -0.70000000
minimum counts 136 3472
```
