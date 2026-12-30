# A07d v7 · independent correctness review

<!-- review: correctness fee2c88a4eadf1de3c41ebd9203ee40150d4f49ae255729a3a26ab3951b806bf -->

## Abstract and decision

**Agent verdict: support the scalar implications and the scoped analytical conclusions; HOLD external submission.** RoundMathVII, correctness, OpenAI Codex GPT-6.3 Astra. I examined [v7](closed-frw-rigidity.md), 82,924 bytes, SHA-256 as above, independently of the other current role. I found no counterexample to either strict test with its **own** two limits. For the unreduced zero-extra-radiation model on the smooth whole cosmic axis, full unit round sections, height at most $\pi$, $\alpha<0<\beta$ and global residual NEC, the WEC result includes $\chi=17/6$ and the $A\le9/11$ result includes $51/2$. This is saturation on complete achronal lines, not a negative geometric average. One unshifted vector at $h\ell_P=.001$ gives $A\simeq1.91\cdot10^{-7}$, zero rates and $F\simeq.99999995402$. In the **changed** split I get $G_NV_{\phi\phi}(0)=-5{,}988{,}113.74$ at the stated positive slack versus $+1.98853\cdot10^{-6}$ at reversal, on one and the same low-curvature geometry.

Two corrections are needed in **earlier journal evidence, not v7**: the covariant first-tensor sign and the one-vector static normalization. Do not use those journal numbers unchanged. Independent clean replay, unresolved originals and an independent **human QFT-on-curved-spacetime specialist** remain necessary before submission. This is an agent review, not peer review.

| Notation | Meaning here |
|---|---|
| $t,\eta,v,u,z,j,h$ | cosmic and conformal times, inverse radius, its first three conformal jets, cosine scale |
| $H,X,Y,U,R$ | expansion, $H^2+v^2,\dot H-v^2,Y+2X,6U$ |
| $G,T^Q,D,K,N,J$ | Einstein tensor, local model, residual $G-T^Q$, additional model radiation constant, residual null sum, positive future affine momentum; subscript $K$ denotes that changed split |
| $b,C,\chi,T,W,\Xi,r,Q,B$ | $-\alpha,2\beta+4\alpha,\beta/b$ when $b>0$, tangent, defect and auxiliaries in (1) |
| $s,Q_s,B_s,S_X,A,D_i(L)$ | constant shift, bracket and shifted primitive, supremum of $X$, amplitude and variation tests of §3 |
| $f,F,y,e$ | $1-2\alpha U,f-2\beta X,\beta h^2,(h\ell_P)^2/(360\pi)$ |
| $\varepsilon,\xi,\zeta,m,m_1,P_c,L_c,d,\phi,V$ | §4.1 deformation, squared cosine, sine, $1+\varepsilon\xi^2,m(1)$, threshold quotient, divided difference, excess $d_c^{\rm sl}$, canonical field and potential |
| $g_0,g,\ell,P_*,u_*,c,r_*$ | §5 below: scale, normalized profile, absolute sine, outward speed, central quotient, cubic coefficient and quadratic zero |
| $w,n,M,\Phi$ | field-space speed, unit velocity, potential Hessian, field multiplet |

Equation numbers (1)–(7) and references [1]–[26] retain [v7's numbering and edition links](closed-frw-rigidity.md#6-primary-comparisons). Journal labels are not publication citations.

## 1. Revision and request dispositions

I compared the actual v6 file (76,474 bytes, `af2794c6f618e511400d61b9ec106abbe3fa86b62cf346271c3b837e20e74f60`), [correctness 10](closed-frw-rigidity.review10.md) `c512b7f48753`, [physics 11](closed-frw-rigidity.review11.md) `249b12427ef5`, older objections and the [02:00 closeout](../../logs/20261230T020002Z.md#closed-frw-review). The core scalar and end-control proofs have not changed. Dispositions below concern this exact revision.

| Request | Recheck |
|---|---|
| R16v6M1 | **Addressed**, §4 line 325. For the unshifted strict inequality only, $6Ch^2<3$ implies $F>1/2$. At $b/\beta=9/31$, $y=3/5$ the half-shift product is $57/62$, $Q_{1/2}\ge5/62$, yet $F=77/155$, $A=324/155$. The shifted calibration holds; the joint diagnostic fails. |
| R16v6M2 | **Addressed**, §4.2 line 438. Lorentz isotropy of a fully de Sitter invariant difference forces proportionality to $g_{ab}$ and trace zero kills it. Spatial invariance alone permits the frequency-one occupation. It is conserved radiation, 1111, on a fixed metric, not a self-consistent perturbation holding the residual fixed. Recomputing it gives $N_K<0$. |
| R16v6P1 | **Addressed**, §4.1 lines 389–417 and abstract. The two mass formulas, signs, dimensions and numerical corner survive independent tensor interpolation (§8). This tests one canonical field, not every realization or stability. |
| R16v6P2 | **Addressed**, §4.3 lines 480–495, §6 [18,22]. I verified the scale warnings, variance distinction, and singular zero-increment limit of the relative rates. No controlled semiclassical violation follows. |
| R16v6P3 | **Addressed**, §4.2 lines 440–442, §6 [18,19,25,26]. PDF p. 7 is right. The leading coefficient, smooth-difference subtraction and absolute finite stress are separate questions. |

**Historical corrections.** [02:00 line 260](../../logs/20261230T020002Z.md#L260) calls $-18YU+6H\dot R$ the covariant first time entry. It is the **mixed** one, as the static check $H^{(1)}_{tt}=-18$ at unit radius shows. Keep v7 (3)–(4). [The same log line 300](../../logs/20261230T020002Z.md#L300) uses half the vector value of $Ch^2$; see E3 below. Neither slip should change a frozen statement.

## 2. Scalar proof, tensor sign and barriers

**R16f, R16P1, S12b.** The $z$ coefficient in $Q'$ is $-vX$, exactly the one in $XY$. Substituting $u=W-vT$ into the remaining difference gives $-W^2\Xi/3$. Thus $(vW)'=W^2-Y$ yields (2), including **minus** $4\alpha Y^2$. The mean value theorem on any inner compact interval requires no continuity of the fourth derivative. Both limits squeeze the monotone primitive to zero; strictness need not be uniform. $W'-TW=z+v$ covers $\alpha=0$ and zeros of $v$. The ratio divided out is by cosine, not the profile. Either interior end needs its own additional zero profile limit. At weak equality a nonzero patch would have $C\Xi=3$, $\alpha r=0$ and $C(u^2-uvT+v^2T^2+3v^2)=3$; restricting further to $vT\ne0$ gives $u/v=2T+3/T$, so $\Xi$ is a nonzero multiple of $T^4(T^2+3)$, not constant. No need to differentiate an inequality at an isolated equality.

Independently, $\Gamma^t_{ij}=Hg_{ij}$ and $\Gamma^i_{tj}=H\delta^i_j$ together with unit intrinsic curvature give orthonormal $R_{0i0i}=-(\dot H+H^2)$ and $R_{ijij}=X$ for distinct spatial indices. Hence temporal and spatial mixed Ricci entries $E=3(X+Y)$ and $S=3X+Y$, mixed Hessian $-\ddot R,-H\dot R$. In **covariant** time components the first tensor gives $-6H\dot R-R^2/2+2RE=18YU-6H\dot R$, the third $(3S^2-E^2)/2+2RE/3-R^2/4=-3X^2$. Spatial minus temporal mixed entries give $2(\ddot R-H\dot R+2RY)$ and $(S-E)(S+E-2R/3)=4XY$. Add with **positive** $\alpha/6,\beta$ to Einstein for the residual. This recovers (4); $r=v^2U'=v\dot U$ and $\dot X=2HY$ give $\dot\rho_D=-3HN$ including turns. The coordinate recipe is separately reproducible; I did not execute manuscript code.

**R16e, R16P3.** Bounded expansion at a zero profile end gives $v=O(\text{distance})$, bounding $vT$ even at poles. Then $vW,Q,v^2W^2T$ vanish, and so does $r=v(\dot Y+4HY)$ at regular ends. Bounded $X$ and infinite affine or cosmic tails give the zero limits by Lipschitz continuity, not the derivative bound: $v=\delta+\delta^3\sin(\delta^{-2})/10$ near a pole at distance $\delta$ has bounded $u$ but unbounded $Y$. This is not an NEC example. Pass to the limit in the **two-point** arcsine inequality from above; the appropriate end controls $v^2(1+T^2)\le S_X$, hence $\Xi\le6S_X$, not necessarily $6X$. A maximizing turn hits angle $\pi/2$ and requires both full half-widths. The upper cones from the ends and lower cone from that peak coincide.

For (6) the derivative of the added term has cross term $-8bsvWTY$, using $vW'=vTW-Y$. With the shifted limits, integration on inner intervals and an independent-endpoint nonnegative liminf exclude a strictly positive inner cost. This does **not** give a monotone primitive. For $b=0$ on the full strip, a moving component would have bounded strictly monotone ratio with both limits $1/\sqrt{2C}$: at a pole use a sequence $W\to0$ by nonintegrability of the secant. A nonpolar strip end is not such a boundary. See §5 for the actual exception.

**Whole-axis tests.** Expanding $\ddot U-H\dot U=\ddot Y+3H\dot Y+4(\dot H-H^2)Y$ gives the $-6Y^2$ barrier in §3.1. Bounded $X$ bounds the forcing from above. Two signed unit means separated by at least one time unit give a bounded derivative somewhere by MVT. Forward integration with $a^3$ over at most three units costs at most $e^{9\sqrt{S_X}}$ in fixed units; time reversal bounds the other sign. This gives regularity, not slowness. The upper $U$ barrier follows by orienting excessive $|H|$ toward contraction. With $F\ge\delta$ and $C>0$ a strict excess $CX>1-\delta$ persists in expansion, even from rest, and forces Riccati blow-up.

The density ceiling does not assume NEC in its proof. Above $X_0>1/\beta$, $Y\ge0$ forces $2H\dot U\ge Y^2+2XY+\mu X^2\ge\min(1/2,\mu/4)U^2$ with $\mu=(\beta-1/X_0)/b$. Rest is excluded, $\dot Y>0$ on the exit face in expansion, and $H\le\sqrt{U/2}$ forces finite-time blow-up. Thus $Y<0$ there. Contracting from any such high point leads to a turn no lower, else nondecreasing $v$ contradicts finite height. The positive sine kernel gives $v\ge v_0\cos(\text{distance})$ on the stated fixed buffer, excluding threshold exit and an infinite cosmic tail in it. The high turns therefore form a compact interior set controlling **all** higher values. Angle equality at the maximum would give a cosine of negative density.

At other attained maxima $Y=0$; at escaping penalized ones $v\to0$, $H^2\to S_X>0$, $2HY\to0$. Thus $A\ge\max(12b,3\beta)S_X$. For $2<\chi<41/16$ the old factor $12(1-2/\chi)<3$ suffices; above that join the half-shift factor $4-17/(2\chi)$ reaches $1,11/3$ at the two claimed endpoints. The positive $bv^2/2$ is essential for equality. $A\le3/4$ works at every positive ratio. For $0<C/b\le9/8$ completing in $vT$ gives the printed $k_*$ strictly larger than the $v^2$ coefficient in units of $b$; both floors give $5/14$ at the join. The $11/9$ infimum concerns one algebraic estimate, not all dynamics. These extensions are analytical.

## 3. Geometry, energy tests and numerical regimes

Full sphere null arcs of length $\Delta\eta<\pi$ minimize; a timelike competitor has strictly smaller integrated speed. Longer arcs admit shortcuts. Compactness and bounded spatial speed give Cauchy slices even on time cuts. Angular chart incompleteness is not spacetime incompleteness. Future $l^t=Jv$ gives $d\lambda=d\eta/(Jv^2)$ and just one factor $J$ in each affine integral. On the symmetric cosine cut the affine span is $2/(Jh^2)$; the half cut has only one infinite end. Both embed as proper open images, not proper maps. On each whole-axis example with positive lower radius, fixed spatial momentum and norm bound all velocities on finite affine intervals; compact time slabs then give continuation, even for spacelike geodesics. A first exit along a short normal-neighborhood geodesic excludes connected same-dimensional $C^2$ extension. This is not a rough-extension result.

Use NEC/WEC/DEC/SEC in that order, 1 including saturation; 0 means failure somewhere. Unspecified states and signs not imposed before rigidity are unknown. Cosines with $K=0$ give three vacuum densities $3h^2,3\beta h^4,3h^2(1-y)$: NEC saturated, WEC/DEC iff density nonnegative, SEC iff nonpositive. With radiation increment $w_r$ on top of vacuum density $d_0$, test $4w_r/3,d_0+w_r,2(d_0+w_r/3),2(w_r-d_0)$, including the null test for all four. Model and residual increments are opposite. At the zero pair, $K=-12/h^2$, residual SEC on the central cut fails near the poles. Positive $K$ and changed NEC would force strictly positive original $N$, impossible under the remaining rigidity premises.

| Example | $G$ | $T^Q$ | $D$ | $T^Q_K$ | $D_K$ |
|---|---|---|---|---|---|
| One-limit static, cut or extended | 1111 | 1111 | 1111 | same | same |
| Missing bracket static, cut or extended | 1111 | 1111 | 1110 | same | same |
| Polynomial cut | 0000 | 0000 | 1001 | same | same |
| Entire polynomial | 0000 | 0000 | 0000 | same | same |
| §4.1 strict or equality, zero pair | 0000 | 1111 | 0000 | 0000 | 1110 |
| §4.1 strict or equality, nonzero pair | 0000 | 0000 | 0000 | 0000 | 1110 |
| Positive average only, zero pair | 0000 | 1111 | 0000 | 0000 | 0000 |
| §4.3 positive increment | 0000 | 0000 | 1111 | 0000 | 1111 |

The static cuts have $(A,\min F)=(0,1),(3/4,1/4)$, zero rates, pass jointly and are incomplete. Their complete products lose achronality on long arcs. For the polynomial use $x_p=\eta^2$ and $r'=2v^2U_{x_p}+4x_p(v^2U_{x_p})_{x_p}$. I get first coefficients $6,18,84,-348,-78,366$ for density then pressure in table order of v7 §5. Higher terms bounded together per polynomial by $.22x_p$ on the cut suffice for four attained strict minima and two maxima. $A=18$, unattained $\inf F>2.996$, $D_1(L_0)>.239$, $D_2(L_0)\ge24$: both tests fail independently of Planck scaling. At one $r'=560,N=-1582$; on extension $F\to-\infty$, $f\to+\infty$, amplitude unbounded, rates undefined. Finite tails and long shortcuts coexist with inextendibility: $R\sim+6\eta^8$ along any escape from compact slabs. The three canonical potentials at the indicated points are $2,13/8,-25$ via $V=\rho_D-N/2$, not a common matter model.

For §4.1, integrating $W^2$ uses $\int\cos^8\eta\sin^2\eta\,d\eta=7\pi/256$ over the strip. Geometric average $-7\pi J\varepsilon^2h^2/8$ is negative. At $|K|h^2=2\varepsilon^2$ and zero coefficients the changed average gains at least $\pi J\varepsilon^2h^2$ but the center still fails. At small products, $(v^2U')'$ gives $Z_c(1)=-48m_1^2$; $m(M_c)_\xi-4m_\xi M_c>5.98-.008(5.01)>0$ proves the maximum at one, not by sampling. The vector threshold $|K|/G_N\simeq5982.034522$ is below 6000. Original model NEC at $0^+,5/6,1$ in $\xi$ would require $\beta\ge-2\alpha,\alpha\le0,\beta m_1+\alpha(-4+6\varepsilon)\le0$, leaving only zero. Under the specified transfers $\rho_{D_K}>2.99h^2$, $0\le N_K<.05h^2$ suffice for DEC, not SEC at the ends. All these deformed geometries are complete, inextendible and achronal on null lines. For the scale box, $A<1.21\cdot10^{-5}$, $F\ge.999993$, $D_1\le.058,D_2\le.00036$ at every active length, in either split. The average-only signs persist outside the box but $h\ell_P=1$ forces $D_2(\ell_P)>16$. No changed sign repairs the original premise.

At equality $\phi_\xi=-m\sqrt{2\varepsilon L_c}$ is analytic and nonzero through the turn and limiting field value. This is inversion in $\xi$, not time. At positive slack one instead has analytic inversion in $\zeta$ even at the two distinct limiting values. Writing $\dot\phi/\dot\phi(0)=1+[-1-4\varepsilon/m_1+L_c(1)/(2d)]\zeta^2+O(\zeta^4)$ in the differentiated field equation gives the negative mass formula. At equality use $V_\xi=(\rho_{D_K})_\xi-(N_K)_\xi/2$ and $V_{\phi\phi}=(V_{\xi\xi}-V_\xi\phi_{\xi\xi}/\phi_\xi)/\phi_\xi^2$, giving the **plus** $3(L_c)_\xi/L_c$ in the bracket. The positive-root limit uses $|\zeta|$; it is not the reversal.

## 4. Coefficients, states and the other branch

**R2–6, R16P2.** Divide absorbed stresses by $8\pi G_N$; $G_N=\ell_P^2$, and $\alpha,\beta,K$ have area units. The trace $\alpha\Box R-\beta E_4/2$ gives real scalar, Majorana, Dirac and vector pairs $(1,1),(3,11/2),(6,11),(-18,62)$ in $G_N/(360\pi)$ units. The inverse metric variational derivative per volume of the curvature-square term is $-H^{(1)}$; a full Lorentzian source coefficient $\kappa$ gives $\Delta\alpha=-96\pi G_N\kappa$. Changing to $+12$ needs $\kappa=n_v/(1152\pi^2)$ compensation. Otherwise unshifted sign admission changes, not the cosine stress. No nonempty list has $\beta=0$. One vector's lengths are $\ell_P/\sqrt{20\pi}$ and $\ell_P\sqrt{31/(180\pi)}$. The static trace examples give $L_0^2/G_N=16n/(27\pi)$ for $n$ copies of $(18,0,1)$ and $31n/(360\pi)$ for the polynomial's $n$ vectors with first shift $-13n$ in count units.

On admitted unshifted cosines $b/\beta\le9/31$. Strict $Ch^2<1/2$ yields $1-y>21/52$; full-strip pole $s(1-s)\le1/4$ instead allows $1-y=33/95$, $F=43/95$ at half shift with positive interior slack. The amplitude test gives $1-y\ge8/11$. At $y=1$ the respective calibration cutoffs are $b/\beta>3/8$ and $\ge6/17$. At $\beta\Lambda=297/400$ both vector roots $9/20,11/20$ give constant $F=193/310,167/310$, $A=243/155,297/155$, rates zero and $RG_N\simeq98.50/n,120.39/n$. Many species can lower Planck curvature without curing amplitude. Every upper root fails it.

The improved scalar difference on the full sphere reduces after $\psi=a\Phi_{\rm quantum}$ to the cylinder oscillator energy plus an integrated Laplacian, zero by compactness. Smooth differences justify mode summation; the ground-subtracted frequencies $n_{\rm mode}+1$ are positive. No negative increment follows in that common prescription. For the tuned scalar $\kappa=1/(34560\pi^2)$; $K=8\pi G_Nm_{\rm occ}/(2\pi^2)=3\beta c_\omega$. For $0<c_\omega<1$, substitution gives $\beta(X+Y)=\sigma^2/(\sigma^2-c_\omega)$, $d\lambda/d\mathcal H\to\beta/J$, $d\eta/d\mathcal H<1/\sigma$. The sphere continuation has both infinite tails, height below $\pi$, and the integrable negative geometric integrand $-4Jc_\omega\sigma/[\beta(\sigma^2+c_\omega)^2]$. This is not exterior matching. The multiplier has unattained infimum $-1$; $A=3/(1-c_\omega)$ and $R_{\max}G_N=4320\pi/(1-c_\omega^2)$ are turn maxima. At $\mathcal H=\sqrt{1-c_\omega}/2$ multiplying the three derivative factors in §4.3 gives $D_1(\sqrt\beta)\ge1024/(3125\sqrt{1-c_\omega})$; at zero $D_2(\sqrt\beta)\ge4(1+c_\omega^2)/(1-c_\omega)^3$. The joint test fails even as the increment tends to zero; at zero $Y$ vanishes identically and rates are assigned zero.

## 5. Journal attacks, not v7 or checker conclusions

**R16v6E1** ([02:00](../../logs/20261230T020002Z.md#what-a-small-occupation-does-not-control)). For the global excitation Hamiltonian in the specified normal Fock class, integer spectrum gives $E_{\rm exc}(E_{\rm exc}-1)\ge0$. Mean $\mu=c_\omega/480$ implies vacuum probability at least $1-\mu$ and relative variance at least $1/\mu-1$. Occupying level $k$ with probability $\mu/k$ realizes $k/\mu-1$ at unchanged two-point function. The geometric law instead gives $1/\mu+1$. For multiple species apply the same inequality after subtracting the integer part of the total mean; adjacent-number mixtures attain the bound. At $c_\omega=1/2$ and 28,800 copies the mean is 30, $R_{\max}G_N=\pi/5$, yet $A=6$, $D_2(\sqrt\beta)\ge40$. This does not bound a local stress fluctuation.

**R16v6E3 — correct before reuse** ([02:00](../../logs/20261230T020002Z.md#which-boundary-data-matter)). For $v=h$, write $p_*=Ch^2$ and $b_*=bh^2$. The stated formulas for $B,B_1,Q_1$ are right. For one vector **$p_*=(124-72)e=52e$, not $26e$**. Hence $b_*/p_*=9/26$, $\beta h^2/p_*=31/26$, $A=124e$, $F=1-88e$, height $2\arctan\sqrt{3(1-p_*)/p_*}$. At $h\ell_P=.001$ I get $1.09640071908\cdot10^{-7},.999999922191,3.14134505688$. The family works: for $0<p_*<1/4$, $Q_1\ge1-17p_*/13>0$, $N=2h^2F>0$, $B\to0$ but $B_1/h^2\to\pm4b_*[3(1-p_*)/p_*]^{3/2}$. All rates vanish; $G,T^Q,D$ give 1111,1111,1110. Like the simpler $b=.1,\beta=13/40,v=1$ example in report 10, this refutes **mixing** limits, not a paired test. Infinite height of the static extension destroys achronality; the original cut is incomplete.

**R16v6E2/E4 and R16v7E1** ([02:00](../../logs/20261230T020002Z.md#one-pole-is-enough-for-the-zero-box-weak-average), [03:00](../../logs/20261230T030002Z.md#a-regularity-boundary-for-the-one-pole-comparison), [04:00](../../logs/20261230T040002Z.md#L189), [17:00 lines 1–51](../../logs/20261230T170002Z.md#how-many-complete-strips-pass-the-weak-averaged-test)). I support .8i–k under its fixed phase, $\alpha=K=0$, $C=2\beta>0$, weak bracket, positive $C^2$ profile, two infinite affine tails and nonnegative independent-endpoint residual liminf. Delete zero-coefficient terms before differentiating. Bounded $u,vT,v$ and completeness give zero profile and primitive limits. Hence zero cost, not pointwise NEC. Put $g_0=(2C)^{-1/2}$, $g=v/(g_0\cos\eta)$, $W/g_0=(1-\zeta^2)g_\zeta$. On a moving component the latter solves the quadratic of .8i. A right pole implies limit one for $g$ by the vanishing-speed sequence. Decrease to one forces incompatible signs in the quadratic; increase forces $W/g_0>4\zeta g$. Reflect for a left pole. Interior component boundaries force one; joins away from zero are impossible by the local bound $|g_\zeta|\lesssim|g-1|$. Strict monotonicity excludes two interior boundaries or a single component joining two nonpolar zero ends. No hidden waiting intervals remain.

On a moving half use $\ell=|\zeta|$, $P_*=-(1-\ell^2)g_\ell>0$, $u_*=(1-g)/\ell^2$. Substitution gives $P_*^2+4\ell gP_*+6(g^2-1)=0$. Comparing the quadratic terms forces $u_*(0)=0$ or 1. For 1, the log-radius equation in §8 has linearization $-1/2$; the difference of any two approaching one grows at least like $\ell^{-1/4}$ backwards unless zero. Existence follows by moving $-(u_*-1)/2$ to the left and integrating the analytic remainder against $t_*^{-1/2}$ on $0<t_*<1$; derivative below $1/4$ on a sufficiently small even analytic ball gives contraction. This branch has $g=1-\ell^2-.9\ell^4+O(\ell^6)$ and both sides must use it.

For zero jet the logarithmic derivative of $u_*$ in log radius is $1+O(\ell^2+u_*)$. First $u_*=O(\sqrt\ell)$; then the error is integrable in log radius, forcing $u_*/\ell\to c>0$ on each moving side. Its regularized derivative at zero is $-9c^2/4$, reversing to $+9c^2/4$ in the older left coordinate. Thus $-c|\zeta|^3$ cannot join a constant or opposite cubic in $C^3$. This also proves the one-pole exclusion with just a primitive limit at the other end: for a constant-side $C^3$ join even without a prescribed direction of movement, $g-1=o(\zeta^3)$, $W=o(\zeta^2)$ make the derivative of $\log(|g-1|/|\zeta|^3)$ bounded, impossible. At $C^2$ the cubic halves join freely.

A moving half reaches zero before one because the speed is bounded below after $g$ falls below a fixed value less than one. Transversality and ODE uniqueness exclude crossing, including at the zero. Shooting inward from any zero strictly between the quadratic zero $r_*$ and 1 stays below one and above the quadratic profile over their common interior. Hence $0<u_*<u_{\rm quadratic}$ there. Below $1-\delta$ sufficiently near zero the logarithmic derivative stays uniformly positive: once in this region the solution stays there inwards and tends to zero. Otherwise it tends to one, excluded by uniqueness. This proves surjectivity, not just ordering or a numerical fit. With constant halves assigned radius 1, moving cubic heights fill $(2\arcsin r_*,\pi)$; the unique quadratic height is the lower endpoint. The remaining full cosines have $0<h\le g_0$.

Direct differentiation gives $X/g_0^2=6-2\ell gP_*-5g^2$ and $Y/g_0^2=(4g^2P_*+2\ell g\,P_*^2/2)/(P_*+2\ell g)$. The latter is a weighted mean bounded by 4 and strictly below $6-X/g_0^2$. With $\beta g_0^2=1/4$, $P_*\to\sqrt6$ at a regular zero gives exact $A=9/2$, $\inf F=-2$, neither attained. On the quadratic branch $Y/g_0^2=2-6\eta^2/5+O(\eta^4)$ gives $D_2(\sqrt\beta)\ge3/20$. Cubic joins have a derivative jump in $Y$. All three tensors are 0000 since $Y>0$ and $CX<1$ just off the center on a moving half. The residual integral is zero, geometric integral negative. All ends are simple, with divergent cosmic and affine tails; full sphere, bounded $v$ and the continuation argument give complete, achronal null lines and $C^2$-inextendibility, not smoothness of a cubic join.

**R16v6E5** ([15:00](../../logs/20261230T150002Z.md#a-local-test-for-the-mixed-lapse-coefficient), [16:00](../../logs/20261230T160002Z.md#L64)). Write lapse $n_L$, coordinate speed $v_L$, mixed coefficient $b_L$. The highest quadratic part evaluated on clock variations $(v_L,n_L)s_L''$ in its Hessian gives $4av_L^2(n_L^{-3}-n_L b_L)(s_L'')^2$. Affine highest-jet terms cannot supply this leading frequency power and total derivatives do not change the Euler identity. Thus $b_L=n_L^{-4}$ is necessary at arbitrary lapse, agreeing with substitution $N_{\rm conf}=n_L/a$ into [29, (2.1)–(2.3)](https://arxiv.org/pdf/gr-qc/0407103#page=2). The cubed denominator in the scan gives $16,0,-1/2$ at unit $a,v_L$ and lapses $1/2,1,2$. Off-shell diagnostic only.

**R16v6E6 and E7** ([15:00](../../logs/20261230T150002Z.md#more-fields-cannot-smooth-the-limiting-potential), [16:00](../../logs/20261230T160002Z.md#a-turning-field-at-the-round-endpoint)). Different changed family, $a^2=(1+q_0\cosh(2ht))/(2h^2)$, $q_0>1$, $\beta<0$, zero transfer slack in that family's convention. Put $d_0'=(q_0^2-1)/(4h^2)$, $w=C_0v^4$ with $C_0=\sqrt{-8\beta}\,d_0'$, remaining length $s_0\sim B_0v^4$, $B_0=C_0/(4h)$. With a finite canonical target and $C^2$ potential, endpoint gradient must vanish or acceleration tends to a nonzero vector despite vanishing velocity. Then $\nabla V=w(Hn-\dot n)=O(w)$ gives bounded $\dot n$ and the differentiated equation bounds $\ddot n$. Translated local $C^1$ limits solve the constant-coefficient equation with polynomial $\lambda^2-5h\lambda+4h^2+\mu_0$ in eigenvalue $\mu_0$. Only constants at $-4h^2$ are bounded on both sides. For that projection $P$, $|Pn|\to1$. A Hessian error below $(5-\epsilon)v^2$ eventually would give $\ddot b_p-5H\dot b_p>0$ for $b_p=|Pn|^2/2$ since $\dot H-4H^2=-4h^2+5v^2+6d_0'v^4$. Then $a^{-5}\dot b_p$ increases to zero, contradicting convergence from below to $1/2$. This proves the $5/\sqrt{B_0}$ limsup cost in units $\sqrt{s_0}$, attained along a straight line. A parallel frame converges by integrability along the finite tail on a smooth positive target with regular endpoint. No phantom extension: compare [28, (9)–(11)](https://arxiv.org/pdf/0711.4300v2#page=3).

At neighborhood Hölder-half regularity the forcing error is $O(v^2)$. Integrating the projected equation from infinity gives $Pn=e_0+O(v^2)$ for a unit vector $e_0$ and transverse size $O(v)$. Variation of constants removes growing modes; the only order-$v$ mode is $-h$, requiring eigenvalue $-10h^2$; a resonant $t e^{-2ht}$ is still $o(v)$. If $n=e_0+v v_0+o(v)$ then $(1-e_0^tn)/v^2\to |v_0|^2/2$. Applying $\partial_t^2-5h\partial_t$ to the translated limiting exponential gives $7h^2|v_0|^2$ at zero. Local equicontinuity of the scaled Hessian follows from field increments $O(v^4|\Delta t|)$, so the distributional limit gives pointwise radial coefficient $5+7h^2|v_0|^2$. For .14j, differentiating its remainder with respect to its first field $X_f$ gives $k(12v^3+14d_0'v^5)/\sqrt{1-k^2v^2}$. Thus remainder times the second coordinate on the cutoff cone has derivatives $O(X_f^{11/4-i})$ through order three. Splitting separations at half the larger first coordinate proves Hölder-$3/4$ Hessian for this term across the tip. The longitudinal second derivative is constant plus $O(\sqrt{X_f})$ with the stated fractional power series. A partition preserves gradients because the values agree along the monotone graph. These are analytical, not numerical or stability certifications.

**R16v7E2, .11q–s** ([17:00 lines 53–84](../../logs/20261230T170002Z.md#a-second-scalar-trades-mass-for-turn-rate)). I support this separate construction. For each $d>0$, $\dot\psi=\sqrt{8\varepsilon d}\,v^2/h$ gives $\ddot\psi=-2H\dot\psi$. With potential $U_d=\dot\psi^2/4$, $U_d'=-H\dot\psi$ and $U_d''=2H^2-\dot H$, of magnitude below $3.05h^2$. Its density $6\varepsilon d v^4/h^2$ and one-third pressure add precisely the changed residual radiation. It is 1111; reversal and sum 1110, total and changed model 0000. Inversion extends through the ends at each fixed $d$; the new range shrinks like $\sqrt d$, no common potential asserted.

For a canonical multiplet, differentiating the field equation and projecting along velocity gives $n^tMn-|\dot n|^2=-\ddot w/w-3\dot H-3H\dot w/w$. At zero this is exactly the single-field curvature above. The example gives $\ell_P|\dot n|=2447.0622673$ but $G_Nn^tMn=-1.006005\cdot10^{-6}$. Uniformly bounded Hessian on a **fixed** neighborhood implies the stated inner limit: set $A_0=h\sqrt{8\varepsilon}m_1^2$, $b_0=h m_1\sqrt{L_c(1)}$, $\tau=b_0t/\sqrt d$. For velocity $u_f$, initial velocity and acceleration are orthogonal with lengths $A_0\sqrt d,A_0 b_0+O(d)$. The differentiated equation bounds acceleration uniformly, hence $u_f=O(\sqrt d)$ and $\ddot u_f=O(\sqrt d)$ for bounded $\tau$ since $H=O(\sqrt d)$. Taylor integration gives $u_f/(A_0\sqrt d)=(1,\tau,0,\ldots)+O(d)$ in $C^1$ of $\tau$ in the adapted frame. Normalization is regular, giving rate $1/(1+\tau^2)$ in that variable and length $2\arctan T_0$ on $[-T_0,T_0]$. Only **then** take $T_0\to\infty$. Compare [27, (31)–(34), (41), (46), (49)](https://arxiv.org/pdf/astro-ph/0009131#page=4) and [30, §7.1 p. 19](https://arxiv.org/pdf/2511.18522v5#page=19) for velocity projections and no-turn fiducial evolution, not a perturbation calculation through $H=0$ here.

## 6. Primary evidence and older objections

I opened the primary passages below; numbers link through [the pinned editions in §6](closed-frw-rigidity.md#6-primary-comparisons). Source-specific conclusions are limited to those passages.

- **R16b–d:** [1] p. 11 Cor. 1 and following paragraph require geometric convergence, genericity, null completeness and compact Cauchy surface in global hyperbolicity. De Sitter fails genericity. [2] §5.2 Fig. 6 compares equal height/width with taller focusing diagrams. [3] p. 16 Thm 4.1 yields a totally geodesic null hypersurface, not a spacetime identification. [4] pp. 3,13–14 Thms 1.2,3.7,4.1 and A–D (4.2) require asymptotically de Sitter ends, a connecting line, global hyperbolicity and positive-$\Lambda$ Einstein assumptions. Vacuum or restricted matter (DEC, trace sign near infinity, null saturation implying vanishing, falloff) gives an open subset containing a Cauchy surface; maximal vacuum development gives more. Vacuum energy left in matter fails C. [5] pp. 8–9 Thms 1–2 use geometric convergence and bounded log rescaling of the complete zero-null-curvature background, or lower bound with both null complete. [6] pp. 4,8 (2.5)–(2.6),(5.7)–(5.9) uses independent ends and the total tensor; flat cosh is not closed saturation.
- **S11b, R16v3M3/P4, v4P3–4, v5P2:** [7] pp. 9–11 (3.2),(3.4)–(3.9) separates state and trace with Majorana counts. [8] pp. 7–11 (2.6)–(2.11),(2.16)–(2.19),(2.22),(2.27)–(2.28) counts Dirac fields, gives both vector choices and a Euclidean finite term. Regular poles set their constant to half their parameter; $\alpha/\beta=2\alpha_{\rm HHR}$ by trace. [9] pp. 12–13 (2.6)–(2.15) uses flat dark energy, half action, $+12$ and pair $8\pi(-6\alpha_{\rm C},6\beta_{\rm C})$ at unit Newton constant. [10] pp. 7–8 (27)–(33),(41)–(42) gives equal positive scalar weights; integrated Hessian deletion is not pointwise. [11] pp. 9,14–16 (2.13a,b),(4.1)–(4.6b) opens with scalars but includes spin one, opposite third tensor with compensating sign and classical-limit branch selection. [13] (6)–(8),(15a) separates Jordan matter and Hessian signs with positive derivative and opposite displayed scalar sign. Here at zero $\beta$, $fR_{ll}-\nabla^2 f(l,l)$ needs no division and $-1/\alpha$ is a fixed-trace-source operator parameter only. [14] (6)–(8) has additional logarithmic radiation.
- **v4M4/P1, v5M2/E4/E6:** [12] v1 p. 7 (2.3)–(2.5), pp. 14–16 (3.8),(3.12)–(3.14) divides by nonzero speed and has opposite correction signs on direct expansion. [15] 1990 p. 3730 §§V–VI distinguishes quantum origin from perturbative smallness; 1991 p. 3313 (18)–(24) linearizes about flat space. In the [1992 scan](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) `c57d14a515a0`, pp. 1954–55 (3)–(10), 1957–58 (32)–(39), only (9) gives $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. Varying static $36n_L$ in inverse time metric gives $+18$ at unit lapse versus expanded $-18$. The three printed time entries $-18,-6,+3$ give $-2\beta_S$, not $-6\beta_S$, after division. A single final contraction in (4) leaves a Ricci-square trace excess. At (39) I read a cube, not fourth power. Printed-minus-square mixed term $-2Z(n_L-1)\dot n_L/n_L^4$, $Z=a\dot a\ddot a$, gives lapse Euler difference $2\dot Z(n_L-1)/n_L^4$, hence $2(n_L-1)$ at the constant-lapse cosh turn. Along a compact clock shift the quadratic integral is $\int\dot Z(s_L')^2$ by parts. This tests print, not authorial intent or implementation.
- **v4P2, v5P1, v6P2:** [18] v1 `9171a6f75159` (4)–(5),(69a),(79), Prop. 3.1 (91)–(96),(111)–(121) uses closed $C^4$ FLRW and sufficiently regular homogeneous isotropic massless conformal scalar. Its first tensor is negated, third the same; $\alpha=8\pi G_N[6\alpha_{\rm KM}+1/(2880\pi^2)]$. Reference (119) sets zero increment, not a second Casimir term. Prop. 3.5 (139)–(141) starts contracting; Prop. 5.1 and Thm 5.2 (186)–(210) use the regular upper branch, $0<c_\omega<1$, $L_+\le\chi_0<\pi/2$ for the **stellar future half**. Restore $8\pi G_NJ$ to (206). Remark 3.3 and p. 42 explicitly warn about the analytical branch. [22] pp. 2–3 (1), Condition 1 gives strict printed sign, self-consistency and well-sub-Planck applicability. [20] (3.1)–(3.4) instead subtracts Casimir and selects minus. [21] (2),(14)–(16) gives static photon density $11/(240\pi^2a_0^4)$, i.e. 132 versus 222 in the two absorbed conventions. [23] pp. 5,8,12 (36),(67)–(69) gives co-closed tests and transverse ultrastatic vacuum with compact section and trivial first homology. This does not fix a transported conserved subtraction. [24] Appendix B (B23)–(B32) has a signed root $\dot\phi=H$ already, in an Einstein scalar toy model.
- **v6P3:** [18] pp. 14–15 (64)–(67), [19] (42)–(43),(48), [25] PDF p. 7 Def. 2 (5)–(6) give half squared distance and unit coincidence leading coefficient. [19] (6), Thm 3.1 (32)–(33), (63),(74)–(79), p. 12 ground evaluation use static symmetry and positive effective squared frequency; no nonstationary noise theorem. [26] v2 pp. 5–6 (6)–(7), pp. 24–25 (55),(57),(59),(62) instead gives real part, full squared distance and literally $-1/(2\pi^2s_{\rm geo})$ in four dimensions. Abel damping gives $1/[4\pi^2(r_s^2+\epsilon^2)]$ at equal times, agreeing in the limit with the first group. A finite counterterm cannot fix a pole; a common subtraction cancels in smooth differences without fixing absolute finite terms.
- **S11a open:** [16] pp. 438–39 (1)–(4) has opposite signature, photon $62,-18$ and nonlocal polarization. [17] p. 2695 lower notice changes the start of (3.3) and singles out a time-symmetric bounce for finite probability. The extracted inequality glyph is ambiguous; I do not certify its direction from OCR. APS requests for the original Fischetti–Hartle–Hu, Anderson I/II and journal Parker–Simon and Simon 1992 failed (401/403); Starobinsky 1980 publisher PDF returned 403. Those originals remain unchecked. No priority inference.

## 7. Provenance and remaining gates

[Six-draft requests](../../logs/002-six-draft-review.md) `4003a69e8c58`, [R ledger](../../logs/003-review-requests.md) `f7b883ed0645`. December journal SHA-256 prefixes: 29 06/07 `dc786adb53b4 a1250712b5c0`; 30 00/02/03/04/15/16 `bd43f555ea15 093368496514 fbb124a052cf f717d400b929 870577114fee bf52a33ae664`. For 30 17:00, lines 1–51 with LF `925ef465a7955476705f6f01d4efc374e2cef9ccdc398836a3f0f7e330ed671e`, lines 53–84 with LF `ccd5c32f38d19058e130af64aceab96b0002bc9bf47d4538e9942c87794007f0`. No later material covered.

**R16a, v4M3.** I checked the [public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/closed-frw-rigidity.md), draft bytes at all eight §7 revisions and all eleven public reports against local copies. December UTC: 12 06:17:31 v1 `4e1524e1` + report 1 → 08:25:07 reports 2–3 → 09:11:40 [both specifications and proofs added together](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) still v1 → 19:14:16 v2 `410906ff` without matching pair → 13 05:25:44 v3 `6d64882e` + 4–5 → 28 15:28:35 v4 `f9e16e12` + 6–7 → 29 06:33:33 v5 `67f5df15` + 8–9 → 30 02:49:10 v6 `af2794c6` + 10–11. Public repository timestamps, not authenticated discovery times. AuditH 1111/1180/1566 are internal references, not checker IDs.

**R1, S12b, v4M2, v5P3.** All 18 files at the [public proof pin](https://github.com/benbromhead/alcubierre_metric/tree/e23beb54f4105b40e68194f6896798f5ab4c1846/research/proofs) returned 200. Both seven-input checksum lists and receipt maps match the public bytes. I used existing project status and file records only; after removing line numbers the four source texts match, both locks intact, attempts proved. Both modes report accepted exit zero with both matching hashes and the export reports a matched sidecar.

| Root | Challenge / Main SHA-256 | Creation → attempt → finishes, 12 December UTC |
|---|---|---|
| `ClosedRigid.closed_rigid` | [Challenge](../proofs/anec-m2-gh-6/Challenge.lean#L49) `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495` / [Main](../proofs/anec-m2-gh-6/src/Main.lean#L236) `42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` | 05:51:29 → 184 05:51:53 → [146,148](../proofs/anec-m2-gh-6/receipts.json) 05:53:17,05:57:32 |
| `ClosedRigid2.closed_rigid2` | [Challenge](../proofs/anec-m2-gh-7/Challenge.lean#L62) `2df5523797ad31d7fdb183beb8676041f24ee9b062e266270b92722bbfe9eff8` / [Main](../proofs/anec-m2-gh-7/src/Main.lean#L246) `d695ff73807c025603765b6af2cbba37d4b2108969dbc1c86c88bccef3787b22` | 07:12:17 → 194 07:12:41 → [160,167](../proofs/anec-m2-gh-7/receipts.json) 07:14:03,07:54:35 |

Definitions and theorem types agree. `v1,v2,v3` are $u,z,j$; `Xc,Yc,rc,Nc,Bc` include `deriv rc`; `wj,Qs,B2` are $W,Q_s,B_s$. The jets and strict bounds are on `Ioo`, filters right at the left end and left at the right end. No positivity or endpoint jets assumed. Cosine $N=0$ globally, primitive zero guarded by nonzero cosine. A07d's automatic condition is universal. A07j's zero-shift equality and clause 4 have no sign guard; clause 5 needs the sign, coefficient restriction, **both** bounds and strict product. `K` there is not radiation. Holes in specifications, not submitted Main files. No tensor, weak inequality, average, spacetime, state, WEC threshold or potential statement is certified.

Lean 4.35.0; both implicit options false, `Statements` imports Mathlib. `Challenge` vs `Main` at the named roots, nanoda enabled, `Classical.choice`, `Quot.sound`, `propext` permitted. Plain reports `nanoda`, `lean-default`; paranoid adds `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`. Lake, resolved Mathlib and reported export HEAD agree on `56a005855ea17e0b0958f73ec801ae140b0a1679`. Other resolved revisions match pairwise (`dfa4f381 d6b4c7be a41f0e9a df72b022 4a174c49 dce0ad79 66e46918 c24fe607`). Different manifest hashes `a7d06b1afdcd` and `21c0a3ac8ab3`. All four tails warn “manifest out of date: git revision of dependency 'mathlib' changed”. Tag versus requested commit is consistent with that warning, not proof of the historical cause. Historical raw execution and checker/dependency bytes are internal-only or unavailable, not publicly replayable as that run. Require independent pinned clean replay in both modes.

**Older ledger.** v3M1–2/P1–2 corrected in §5; v3P3 restricted to unchanged split; M3/P4 qualified at fixed source and scheme; M4/P5 and R19 comparison distinguish curvature substitution, two flat tails, conditional versus global signs and paired shifted limits (also [Track A row 4](frw-anec-classification.md#L151)). v4M1/E1 affine factor and transfer, v5M1/M3 rates and scalar-only zero, v5E3 signed turn addressed above. v5E1–2: the strict integral proof works, but [the separate averaged construction](../../logs/20261229T060002Z.md#a-sharp-boundary-for-the-averaged-premise) has weighted-square infimum $1/4$ after conjugating by square root of cosh. Widen, amplify, then translate the second pulse before shrinking the perturbation. The first taper still has $Y>0$, $\ddot Y/Y\to+\infty$ and negative residual sum. No pointwise sharpness inference. v5E5/E7: [reversal](../../logs/20261229T070002Z.md#a-scalar-that-turns-rather-than-crossing) and [inflections](../../logs/20261230T020002Z.md#two-inflections-for-every-positive-slack) are separate. The weighted .207 error bound gives derivative errors $.104,.156,.389$; both terms in the differentiated inflection numerator have negative sign for positive slack using $-A_*'>d+5.62$, $|A_*''|<.043d+1.46$ in that log's notation. Balancing $d$ against $\zeta^4$ gives fourth-root sine distance, square-root field distance. These are not v7 root statements. I did not rerun prior agents' scripts, the pulse grids, far-end quadratures, or sibling classifications.

R7/R9, S10: retain this as technical support for one FRW map, not a second classification, stationary P05 claim or reproducible pipeline. R2–6, S01b, S03a–c, S08 addressed only where intersecting the above examples. No closure of separate R10–15, R17–19 or S01–05/S08 projects. S12a–c: this is only the correctness role. Recheck changed bytes separately; R1, R8 and S11a remain open.

## 8. Independent runnable calculations

Executed my own two blocks separately in isolated Python eval namespaces. Reproduce each with **`python3 -`** and the corresponding block on stdin, standard library, assertions enabled. No manuscript or journal code executed. This is neither general formal verification nor a Lean certificate.

**Exact center test.** Units $h=1$, $h\ell_P=\varepsilon=.001$, $(\alpha h^2,\beta h^2)=(10^{-6},-10^{-6})$. Code `t` means $\zeta^2$, not cosmic time. From the sectional curvature calculation, the mixed eigenvalues have degree at most five, squared speed of `t` at most seven. Thus both mixed stress entries have degree at most ten; eleven rational nodes recover them **exactly** by Newton differences. The divided conservation identity has degree at most twelve; fourteen distinct checks suffice. At reversal `a,b` are the first two coefficients of the squared field derivative in `t`, obtained by cancelling the common simple zero. At positive slack use the regular sine coordinate instead. Only the printed decimals and last static evaluation use floating point.

```python
from fractions import Fraction as Q
from math import pi, atan, sqrt
# Recover power coefficients from the exact values at 0,1/10,...,1.
def poly(f):
    row=[f(Q(i,10)) for i in range(11)]
    z=[Q(0)]*11; basis=[Q(1)]
    for k in range(11):
        for i,b in enumerate(basis): z[i]+=row[0]*b
        row=[b-a for a,b in zip(row,row[1:])]
        basis=[(10*a-k*b)/(k+1) for a,b in zip([0]+basis,basis+[0])]
    return z

def diff(z,t,n=1):
    for _ in range(n): z=[k*a for k,a in enumerate(z) if k]
    return sum(a*t**k for k,a in enumerate(z))

eps=Q(1,1000); al=Q(1,10**6); be=-al
# t=sin^2 eta, h=1.  E,S: mixed Ricci; G: squared cosmic speed of t.
def geo(t):
    x=1-t; m=1+eps*x*x; j=1+5*eps*x*x
    hd=x*m*(j-20*eps*t*x); v2=x*m*m; h2=t*j*j
    return 3*(hd+h2),hd+3*h2+2*v2,4*t*x*x*m*m,2*t*j*x*m,v2*v2
R=poly(lambda t:geo(t)[0]+3*geo(t)[1]); G=poly(lambda t:geo(t)[2])
def stress(t):
    E,S,g,p,a4=geo(t); r=E+3*S
    ht=-(g*diff(R,t,2)+diff(G,t)*diff(R,t)/2); hs=-p*diff(R,t)
    def entry(l,hess):
        I=2*hess-2*(ht+3*hs)+r*r/2-2*r*l
        III=l*l-2*r*l/3-(E*E+3*S*S)/2+r*r/4
        return l-r/2+al*I/6+be*III
    rho=-entry(E,ht)
    return rho,rho+entry(S,hs)
rho=poly(lambda t:stress(t)[0]); null=poly(lambda t:stress(t)[1])
for i in range(14):
    t=Q(2*i+1,28); x=1-t; m=1+eps*x*x; j=1+5*eps*x*x
    assert (diff(rho,t,0),diff(null,t,0))==stress(t)
    assert 2*x*m*diff(rho,t)+3*j*diff(null,t,0)==0
c=-3*null[0]/(4*geo(Q(0))[4]); print('critical %.14f'%c)
for d in [Q(0),Q(1,10**12)]:
    K=-c-6*eps*d
    B=poly(lambda t:K*geo(t)[4]); N=[u-4*b/3 for u,b in zip(null,B)]
    V=[u-b-w/2 for u,b,w in zip(rho,B,N)]
    if d==0:
        assert N[0]==0
        a=N[1]/G[1]; b=(N[2]-G[2]*a)/G[1]
        mass=(2*V[2]-V[1]*b/(2*a))/a
        L=N[1]/(8*eps*(1+eps)**4)
    else:
        mass=2*V[1]*(1+eps)**2/N[0]
        turn2=(1+eps)**2*L/d
        assert mass+turn2==-(1+eps)*(1+5*eps)
    print('GN Vpp %.12g'%(al*mass))
print('L, turn %.12g %.12g'%(L,sqrt(al*turn2)))
e=1e-6/(360*pi); p=2*62*e-4*18*e
print('static A,F,height %.12g %.12g %.12g'%(124*e,1-p-36*e,2*atan(sqrt(3*(1-p)/p))))
```

Observed:

```text
critical 0.00598209576039
GN Vpp 1.98852670249e-06
GN Vpp -5988113.74005
L, turn 5.97615545298 2447.0622673
static A,F,height 1.09640071908e-07 0.999999922191 3.14134505688
```

**Width diagnostic only.** Same fixed tangent phase as .8i; integrate the rationalized central quotient in log absolute sine from −22, leading cubic data or unit quadratic data. Columns: steps per log unit, four cubic zeros at $c=.1,1,10,100$, then quadratic zero. Bisection locates a numerical step crossing, **not** an enclosure of the exact zero. I get a quadratic estimate slightly lower than the journal's finite-start samples. Neither precision nor uniqueness is inferred from agreement of grids.

```python
from math import exp,sqrt
# v/(g0 cos eta)=1-r^2 u, r=abs(sin eta), l=log r.
def rhs(l,u):
    a=exp(2*l); g=1-a*u
    return u*(6*(1+g)/((1-a)*(sqrt(4*g*g+6*u*(1+g))+2*g))-2)

def cross(c,n):
    l=-22.; u=1. if c is None else c*exp(l)
    def step(h):
        a=rhs(l,u); b=rhs(l+h/2,u+h*a/2)
        f=rhs(l+h/2,u+h*b/2); e=rhs(l+h,u+h*f)
        return u+h*(a+2*b+2*f+e)/6
    h=1/n
    while l+h<0:
        nxt=step(h)
        if exp(2*(l+h))*nxt>=1:
            a,b=0.,h
            for _ in range(34):
                m=(a+b)/2
                if exp(2*(l+m))*step(m)<1: a=m
                else: b=m
            return exp(l+b)
        l+=h; u=nxt
    raise ArithmeticError
for n in (256,1024):
    print(n,*('%.9f'%cross(c,n) for c in (.1,1.,10.,100.,None)))
```

Observed:

```text
256 0.934806182 0.848448724 0.777185708 0.744077020 0.726370109
1024 0.934806180 0.848448724 0.777185708 0.744077020 0.726370109
```
