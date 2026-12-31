# R10 · A01 v10 · Physics review 18

<!-- review: physics 260521d8424ecd7260f6af09911c80712f263accfc480e9078a0e56bef396dad -->

## Abstract and verdict

**Retain Theorem 1 as a chart-law result; hold external submission.** I computed the marked SHA-256 on the [113,675-byte v10 by ChartAuthorX](anomaly-classification.md). The classified observable is the integrable null contraction of the Einstein total on a two-sided complete achronal geodesic. The condition on the residual is global and pointwise; it is not a quantum-state condition. The flat scalar example costs **2.791, 3.070** in curvature and relative variation, the conditional round vector example **7.44, 2.48**. Both have positive scalar coupling but a negative null multiplier somewhere. Neither establishes a controlled semiclassical violation. The separate reflected continuation has **positive** crossing integral, even when the assigned scalar average is negative; its achronal lines have zero integral. It is not part of v10.

SignedPhysicsX, GPT-6.3 Astra, independent physics agent; **not peer review**. I used the [request ledger](../../logs/003-review-requests.md), [six-draft questions](../../logs/002-six-draft-review.md), [v9 decisions](../../logs/20261231T070003Z.md#coefficient-plane-review), [15](anomaly-classification.review15.md) and [16](anomaly-classification.review16.md) as leads. Numbers in brackets follow [v10's references](anomaly-classification.md#references); equation numbers without a source refer to v10. Sections 6–7 here test journal material separately. Section 9 contains my executed calculation, not supplied code.

| Symbol | Meaning in this review |
|---|---|
| $G,S,T^Q,Q_1,Q_3$ | Einstein tensor, candidate total, local model and its first and third terms in (1) |
| $S_{\rm res},S_{\rm tr}$ | $S-T^Q,S-Q_1$; $S=G$ on shell |
| $r,w,\varepsilon,j$ | unit base coordinate, warp, cosmological $+1$ or static $-1$ sign, flat $0$ or curved $1$ index |
| $H,u,X,Y,F$ | $w'/w,j/w^2,H^2+u,H'-u,2X+Y$; primes here are proper-base derivatives |
| $\alpha,\beta,A,B,D_\star$ | original coefficients, $\varepsilon\alpha,\varepsilon\beta$, larger absolute coefficient |
| $\Pi,N,f_R,J$ | residual base entry, crossing null coefficient, $1-2AF,1-2AF-2BX$ |
| $h,\mu,p,a_\star,b_\star,d_\star$ | flat end rate, transition rate, $\mu/h,Ah^2,Bh^2,D_\star h^2$ |
| $K,C,x_c,q_c,\xi$ | inverse central squared radius, squared curved rate, $K/C,(B+5A)/(B-A)$, squared hyperbolic tangent in (15) or (19) |
| $\lambda,\mathcal I,\mathcal C_R,\mathcal C_Y$ | affine parameter (11), total affine integral, two costs of §6.1 |
| $\kappa,\ell_P,d_0,\eta$ | $8\pi G_N,\sqrt{G_N},G_N/(360\pi)$, full Lorentzian matter-action coefficient of integrated $R^2$ |
| $N_s,N_D,N_v,n_E,\Lambda$ | real scalar, Dirac, Maxwell counts, $N_s+11N_D+62N_v$, cosmological constant |
| $W_s,B_{tt},v_1$ | scalar regular coincidence, same-slot time Hessian, [31] conservation coefficient |
| $b,\mathfrak r,s,h_d,q,x,a,\eta_d$ | journal $-\alpha,\beta/b$, positive root of $s(s+3)=\mathfrak r$, $1/\sqrt\beta$, oscillator, $t/\sqrt b$, diamond scale and local conformal time; dot means local cosmic derivative |
| $T,\chi,D,\gamma$ | cylinder time, polar angle, $\cos T+\cos\chi$, spherical separation |
| $W,J_1,J_3,D_2,c$ | diamond $1/a$, three integrals of §7 and fraction multiplying $Q_1$; not a derivative cutoff |

## 1. Reduction, scope and geometry

**R10-C1/P4, v4M3/P5, v8M1, v9M3, S10d/e/.7/.8, R9.** The abstract now states the scope and physical costs, not a propulsion claim. The key separates the Dirac distribution $\mathfrak d_g$ from the codifferential, sphere recursion from scalar potential and cylinder pressure from rate ratio. The distinction between membership and the field equation survives: constant positive Minkowski dust passes the former, not the latter. The chart is stronger than a collection of local flattenings but does not require surjectivity to Minkowski space.

For (4), the radial connection of the fibre is $H$ times the identity and its normal connection is $\varepsilon Hg_{ij}$. Thus the normal and tangent sectionals are $\varepsilon w''/w,\varepsilon X$; the mixed Ricci eigenvalues are $3\varepsilon(X+Y),\varepsilon(3X+Y)$ with multiplicities one and three. The mixed Hessian eigenvalues of $R$ are $-6F'',-6HF'$. For a mixed block with normal and fibre eigenvalues $l,m$, the base entry is $-\varepsilon l$ and the coefficient of squared base velocity on nulls is $\varepsilon(m-l)$. Substitution into (1) yields
$$
\Pi=3X+3A(FY-2HF')-3BX^2,\qquad N=-2Y+2A(F''-HF'+2FY)+4BXY.
$$
The sole nontrivial conservation test is $\Pi'+3HN=0$ by $X'=2HY$, $F'=4HY+Y'$. It holds coefficient by coefficient without dividing by $H$. A crossing null exists everywhere; tangent nulls on static fibres only saturate. The model and total obey $T^Q_{kk}\le G_{kk}$, not a norm ordering.

**R10c, R10-P4.1.** In (15) the centre needs $Ap(3-p)>0$; the tail needs $B+Ap(2p-3)>0$. The latter plus $A(3-p)(2p+3)$ gives $B+9A>0$. In (17) the displacement costs at most nine or eleven times $|A|$ times the displacement, less than half the margin; the prescribed number is $h\ell$, not $h^2$. In (19), $X+Y=C$, giving endpoints $-2+4C[2A+(A+B)x_c],-2+4C(B-A)$; (20) gives $q_c,4/q_c$. Choose the sign of $\beta$ on $\alpha=0$ and opposite $\alpha$ on $\beta=-9\alpha$ away from zero. Reverse **both** coefficients, not the field counts. The homogeneous cover gives $26/3,\ge2/3$ on the flat side including the seam and $>2/3,>74/3$ outside. The origin follows directly by NEC.

**R10b, v9E1.** §6.2 now imposes (2) **and** the field equation. At zero coefficients $S=0,w=\cosh t$ passes (2), not $G=S$. On shell the inequality $(4\beta H^2-2)H'\ge0$ forbids crossing two interior levels upwards when $\beta>0$. Hitting either threshold traps one half-axis, with finite affine length there since $w\dot t$ is a nonzero constant along nulls. Once $H'\le0$, either nonzero sign again loses an end. No assumption on the integral needed.

**R6, S01b/.3/.4, R10-P3, v4P3, v6M2, v9M1/P3.** In (12), $dr/d\lambda=1/w$, $d\theta/d\lambda=1/w^2$ cancel the accelerations. The four conformal images are straight null subsets; the round time derivative has numerator $1+U_4\cos\theta>0$. Compact absolutely continuous timelike competitors would integrate to strict Minkowski separation, impossible. A warp floor gives both affine ends; the weights in (14),(18) give absolute convergence. Observer energy $e_o$ divides the integral **once**, since the measure gains $e_o$. The curved patch observer gives $e^y/w$, not $1/w$ off the waist. At the centre (18) becomes $-\pi(C-K)/\sqrt C$, then divide by $\kappa$ for inverse length cubed. The unscaled affine parameter is a length flat and an area curved.

* Outward nulls can hit the omitted equator in finite time. At fixed wall base $t=e^y$ has finite affine tail $\int^\infty dZ/Z^2$, $Z=e^y$. Both cuts also lose compact diamonds; neither is maximal. Constant fibre curvature preserves the local signs on extension.
* Full spherical duration $\pi\sqrt{K/C}<\pi$ protects every segment by shortest-arc distance. On the unwrapped wall the line at the optical axis has time difference equal to spherical distance $|\Delta\theta|<\pi$; wrapping time would invalidate this. Complete fibres, bounded inverse warp and constant reparametrized fibre speed bound base speed and give continuation in all causal classes. A proper smooth extension would produce finite exit in a convex normal neighbourhood.
* Conformal speed and spatial completeness make both full cosmologies globally hyperbolic. [19, p. 1, Theorem 1](https://arxiv.org/pdf/1704.00353v4#page=1) **requires** this and timelike completeness for $C^0$-inextendibility. Both complete static domains still lose diamonds. [25, pp. 3–7, Prop. 2.3, Def. 2.4, Thm 2.5, Cor. 2.8](https://arxiv.org/pdf/1610.03008v2#page=4) instead permits the short-arc inverse exponential on the intersection of two hemispheres, also the convex slab. A fixed timelike prefix surplus gives distance diverging at least as the square root of elapsed time at infinite time; at a finite boundary wait half the surplus at a late point with diverging multiplier. Reverse time for the opposite boundary. No optical completeness or such conclusion for the cuts.

## 2. Scale and average tests

**R2, S01a/.1/.6, S10b/.6, R10-P1, v4M1, v5M1.** With $\hbar=c_{\rm light}=1$, [12, p. 7, (2.3)–(2.9)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) gives trace weights $d,-a$; matching $\kappa d,2\kappa a$ gives
$$
(\alpha,\beta)=d_0(N_s+6N_D+v_{\rm vec}N_v,n_E)+(-12\kappa\eta,0),\quad v_{\rm vec}=12\text{ or }-18.
$$
These are their dimensional versus zeta/point-splitting conventions. No nonempty such list gives $\beta\le0$. Inverse variation per volume gives $-H^{(1)}$; stress is minus twice the variation. Compare the negative Weyl derivative [10, pp. 5–6, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187v1#page=5) and **half** action [21, p. 13, (2.9a)–(2.13)](https://arxiv.org/pdf/1607.01699v5#page=13). Raising $\eta$ by $N_v/(1152\pi^2)$ emulates the downward switch; lowering compensates it. Changing sides alone does neither. Multiply both diagnostics by $G_N/D_\star$ for Planck tests. The tuned (20) needs $n_E>6480\pi$ and unshifted homogeneous scalar flat $N_s>30720\pi$ for both below one, not well below one.

**R10v7M2/E1, v8M2, v9M2/M2.1.** For $Y$ proportional to squared sech of rate $\nu$, $Y''/Y=2\nu^2(3\xi-1)$, so the absolute supremum is $4\nu^2$, not the centre magnitude. First relative supremum $2\nu$; ratios of sup norms instead $4\nu/(3\sqrt3),2\nu^2$. Impose $D_\star|Y''|\le\delta |Y|$, $\delta<1$, including at zeros for nonzero scale. On the whole axis with $y=|Y|>0$, comparison with equal-data hyperbolic solutions in both directions gives $|y'|\le a_y y$ if $|y''|\le a_y^2y$. On a rise, $y'^2+a_y^2y^2$ increases to at most $a_y^2\sup y^2$ by a stationary point or vanishing-slope sequence. Combining yields $\sup|y'|\le a_y\sup y/\sqrt2$ for bounded $y$. Not a cut or crossing argument.

The exact flat costs and floors are $(6d_\star\max(p,2),4d_\star p^2)$ and $(1-2\max(a_\star p,2a_\star),1-2\max(a_\star p,2a_\star+b_\star))$. Curved: $(12D_\star C,4D_\star C)$ and $(1-2\max(A(C+K),2AC),1-2\max(A(C+K)+BK,(2A+B)C))$. These are affine endpoint tests, not samples.

| Case | Costs | Coupling infima or restrictions |
|---|---|---|
| (17) | $>3,>4$ | $f_R$ starts negative for $A>0$, above one for $A<0$; $\inf J<0$ |
| (20) | $q_c+7+10/q_c$, one third as much | $1-2\max(3AK,4AK),-(q_c^2+q_c+2)/(2q_c)$ |
| (20), $A=0$ | $18,6$; amplitude range $[13.5,18)$ | $1,-2$; both tail extrema unattained |
| Homogeneous flat | $(48,256/3)D_\star/\lvert\alpha\rvert$ | $-15,\min(-15,-11-6B/A)$ |
| Homogeneous curved | $96,32$ | $1-8\max(3A/B,4A/B),-15-32A/B$ |
| Slow flat $p=1/5$ or $a_\star=b_\star=1/p$ for small $p$ | $24,8/25$ or $12/p,4p$ | $-7,-11$ or $1-4/p,1-6/p$ |
| Equal positive $p_\star$, $b_\star\ge b_0$ | $12b_\star,4p_\star^2 b_\star$ | $1-4b_\star,1-6b_\star$ |
| Curved equality at fixed $x_c$ | $12BC,4BC$ | $2x_c/(1+x_c),-6AC$ |
| Joint NEC cost equality after (21) | $3,4$ | $0,-2b_\star$ |

None passes both. Flat outer ranges $p\le3/2$ or $p>3$ force $b_\star\ge1/2$ when feasible. Inside, the largest smaller bracket at fixed cost comes from both products maximal. The two active factors $p(3-p),1+p(2p-3)$ meet at $p_\star=1+\sqrt{2/3}$. Left derivative cost decreases (slope sign $2-3p$); right cost $2p/(3-p)$ increases. Tight tail forces both products $b_0=1/[2p_\star(3-p_\star)]$. Thus the amplitude and joint optima are unique, only infima for strict brackets. Not a derivative-only or all-warp result.

For curved coshes adding $2+x_c$ tails to the centre gives $BC\ge(3+x_c)/[4(1+x_c)]$. The centre needs $2A+(A+B)x_c>0$, hence $A+B>0$ given $B>0$. It increases to $B+3A$. This proves exactly $B>A,B+3A>0$ and the stated infimum by maximizing the smaller factor. Attainment needs positive $A$ and $x_c\ge(B-3A)/(B+A)$. For any warp at $A=0$ a negative crossing requires $Y>0$ somewhere, hence $BX\ge1/2$ there and $D_\star|R|>6$. Only this amplitude argument generalizes.

**R10v10P1 · journal-only endpoint correction.** In [A01f.2–3](../../logs/20261231T070003Z.md#a-slow-round-bounce), in $\sqrt\beta$ units $K=1/2+d^2$, $Y=d^2\operatorname{sech}^2(dr)$ gives $K\le X\le(\sqrt K+d)^2<0.597$ for $0<d\le1/16$ by integrating $(\sqrt X)'\le Y$ on the positive side. Thus global continuation, height below $\pi$ by $w''>Kw$, amplitude tending to six from above, derivative cost $4d^2$, $f_R=1$, $1-2(\sqrt K+d)^2\le\inf J\le-2d^2$. Residual 1110 per §3 below. In the following fixed-$K$ refinement the printed strict $N>0$ misses **$K=1/2,r=0$**: $N=(4X-2)Y=0$ there for every smooth positive chosen profile. Strict off centre since $X'=2HY>0$ on the rising half. Replace by nonnegative there or take $K>1/2$. The bound using the cosine/exponential envelope is unaffected: its half-line mass is $\sqrt2$, giving numerator limit $2\pi$ relative to central $Y$ for the mollified extremizers and denominator at least $24\sqrt{2K}$ in the indicated scaling. No promotion of grid extrema or strict scalar inversion. V10 does not repeat this endpoint slip.

**R10v4P2, v5P1, v6P1/E2, v7M1.** The integrated affine Hessian vanishes since $-2AF'/w$ tends to zero at both ends, and the remaining bounded weights multiply the integrable curvature contraction. Strict residual forces $J<0$ somewhere, not necessarily a crossing. Negative $f_R$ everywhere gives positive transfer integral. Flat $\langle\xi\rangle=p/(3p+1)$ gives transfer/residual ratios $-373/27,-421/27$ at $p=8/3,a_\star=b_\star=3$. At $p_\star$ the transfer threshold is $1/[2(p_\star+(2-p_\star)\langle\xi\rangle)]$, between $6/25$ and $1/3$; neither sample passes transferred NEC. Dropping $B$ only in that test excludes (19) and gives (21). The bound $2a_\star p\min(3-p,2p-3)\ge1$ gives floors three and four with equality only at $p=2,d_\star=a_\star=1/4$. Restoring $4b_\star\xi$ admits $0\le b_\star\le1/4$; $f_R\equiv0$ and the residual integral is positive except at zero. No division at a zero.

## 3. Energy and what is realized

**R5, S01d/.2/.5, R10-P2, v6P4.** NEC/WEC/DEC/SEC in that order; 1 means global pass, 0 failure somewhere, ? not determined, brackets are tests. For any block substitute its own base and crossing entries for $\Pi,N$. After NEC, test $\Pi,2\Pi-N,3N-2\Pi$ cosmologically and $N-\Pi,N-2\Pi,2\Pi-N$ statically, each nonnegative. In particular the static density is **not** $\Pi$.

| Tensor or example | Cosmological | Static |
|---|---|---|
| General residual / general $G,T^Q,S_{\rm tr},Q_1,Q_3$ separately | 1??? / ???? | same |
| Zero controls and positive dust individually | 1111 | 1111 |
| Admitted $Y>0$: $G,T^Q$ individually | 0000 everywhere | same |
| Residual (17) or homogeneous flat | $1,[b_\star\le1],[b_\star\le1],[b_\star\ge1\land3N_0\ge2\Pi_0]$ | $1,[b_\star\ge1\land N_0\ge\Pi_0],[A<0],[b_\star\le1]$ |
| Residual (20) | 1001 | $1,[q_c\notin(4/3,2)],[\lvert q_c-5\rvert\ge\sqrt{17}],0$ |
| Residual homogeneous curved or slow flat controls | 1001 | 1110 |
| Residual curved equality or equality interval after (21) | 1110 | 1001 |
| Equal positive $p_\star$, $b_0\le b_\star<1$: residual | 1110 | not this comparison |
| Transfer satisfying (21) / other powers or (19) | 1110 / 0000 | 1001 / 0000 |
| $Q_1$ on admitted powers or (19) | 1111 if zero, otherwise 0000 | same |
| $Q_3$ there for $B<0,=0,>0$ | 1001 / 1111 / 0000 | 1110 / 1111 / 0000 |
| Each §6.5 saturation: residual / $G,T^Q,Q_1,Q_3,S_{\rm tr}$ separately | 1110 / 0000 | not this comparison |

For flat bracket $L$, $\Pi_\xi=-3h^2L/2$ and $N/h^2=p(1-\xi)L$. For $p>2$, $3N-2\Pi$ and $N-\Pi$ decrease for falling $L$, are concave otherwise. For positive $A$ the DEC gap has positive centre and decreases or is concave; negative $A$ starts with negative base entry and decreases. For the transfers the DEC-gap endpoints in rate units are $2p[1+a_\star p(2p-3)],6$. In the slow tests $mN-2\Pi$ increases for $m=1,3$ even with slope $-16/25$ of $L$. For (20) the static WEC minimum through $q_c=\sqrt8$ has sign $(3q_c-4)(q_c-2)$ and thereafter is positive at the vertex; the increasing static DEC gap starts with sign $q_c^2-10q_c+8$. The $Q_3$ entries are $3BX^2,-4BXY$; $Q_1$ must supply the flat central negative contraction and changes null sign on (19) unless absent.

At constant round radius $G$ passes all four; $T^Q,Q_1,Q_3$ are radiation with signs of $\alpha+\beta,\alpha,\beta$ respectively (1111 for nonnegative, 0000 otherwise). For residual or transfer put $s_c=(\alpha+\beta)/w^2$ or $\alpha/w^2$, respectively: first three iff $s_c\le1/2$, SEC iff $s_c\le0$. Costs $6D_\star/w^2,0$, couplings $1-2\alpha/w^2,1-2(\alpha+\beta)/w^2$. Large radius passes but loses line achronality beyond the antipode. Negative radiation fails all four even plus a constant; nonnegative radiation alone passes all. With nonnegative radiation and a constant density, NEC holds, WEC and DEC iff the constant is nonnegative, SEC iff nonpositive on these growing tails.

For strict recipes $\psi'=\sqrt N$, $V=\varepsilon(\Pi-N/2)$ give a canonical **residual** scalar by conservation. The analytic endpoint coordinate $e^{-\nu|r|}$ has nonzero linear field displacement; hence smooth extension with limiting Hessian $\varepsilon\nu(3h_\infty-\nu)$ for end rate $h_\infty$. Physical field and potential divide by $\sqrt\kappa,\kappa$. This is not a common potential or a stability analysis. Do not divide through a zero: for (21) equality with $b_\star>0$, the signed solution $\psi=-\sqrt{2b_\star}\operatorname{sech}(2hr)$ instead gives $V/(\varepsilon h^2)=3(1-b_\star)+\psi^2+\psi^4/(4b_\star)$; the unsigned velocity would have a cusp.

## 4. Scalar prescription, rest data and subtraction

**R10v5P2b, v6P3, v7P1, v8P2, v9P2.** I opened [24, pp. 3–4 Defs. 1.1–2 and CLoc, pp. 6–9 Lemmas 2.1–4](https://arxiv.org/pdf/0806.0803v2#page=6). The flat conformal strip is oriented, globally hyperbolic and causally convex; each kernel slot gains $w^{-1}$ and volume gives $w^3$ on tests. This transfers the state, not the subtraction. In [31, v2 pp. 3–5 (2)–(9),(21)–(23),(28); pp. 8–12 (56)–(57),(60)–(64),(68),(70)–(71),(76),(83),(101)–(111)](https://arxiv.org/pdf/gr-qc/0512118v2#page=8), use $-iG^F$ and half signed squared separation. I checked the positioned PDF glyphs on pp. 4,9,17 (SHA-256 676f41aac1dcff7f622ac147936e58e5e2ff60939a9688043d1657b92db29977): the indices on the denominators of (6),(136a) are **raised**, unlike the lower free indices, the labels positive, and (70) has **plus** $Dg_{ab}v_1/2$ in the bracket. Use the expanded tensors, not these labels for inverse variation. This resolves the preprint extraction issue, not the journal edition.

Symmetry gives mixed coincidence equal to half the diagonal Hessian minus the same-slot one. Substituting trace $RW_s/6-6v_1$ in (61) with $+2gv_1$ gives net $-gv_1$ in (71), trace $2v_1$ in $8\pi^2$ units. At conformal mass zero, (109) gives $720v_1=\Box R-\operatorname{Ric}^2+\operatorname{Riem}^2$. In [31, pp. 17–18 (136)–(144)](https://arxiv.org/pdf/gr-qc/0512118v2#page=17) Euler and Weyl variations give two one-third multiples, cancelling (143); optional trace shift $(-6C_1-2C_2-2C_3)\Box R$ is zero by choice. On the auxiliary time-only splice the isotropic trace-free difference has constant $w^4\Delta\rho$, zero in the flat past. Matching both metric and kernel germs then proves the whole tensor at the target point. [29, pp. 5–6 (6)–(7), 8–9 Thm 2.1, 24–25 (55),(57),(59),(62)](https://arxiv.org/pdf/gr-qc/0109048v2#page=24) uses the real part and full squared distance. Its literal v2 pole $-1/(2\pi^2s_g)$ is not $1/(4\pi^2s_g)$; a finite term or conservation parameter $1/3$ cannot bridge that difference. No journal-error claim.

**R10v10P2 · direct absolute check, analytical, not a vector result.** For flat and round cosmologies split along one comoving geodesic by proper time $z$. Write $w_+=w(t+z)$, $I_m=\int_t^{t+z}w^{-m}dt$ and $\mathscr L_0(v)=v$, $\mathscr L_1(v)=2\sin(v/2)$ just in this calculation. The three equal transverse Jacobi lengths are $ww_+ I_2$ (their initial slopes are one and each solves $l''=(w''/w)l$). Thus $U_{\rm H}=[z/(ww_+ I_2)]^{3/2}$. The conformal massless local propagator has no interior light-cone tail by conformal transport from flat space; equivalently no log coefficients survive through the needed order in this time split. With the cylinder normalization checked in §6, the regular part on timelike separated points is
$$
\frac{2}{z^2}\left[U_{\rm H}-\frac{z^2}{ww_+\mathscr L_j(I_1)^2}\right].
$$
Expanding through fourth order inside the bracket (use $\mathscr L_1(v)^{-2}=v^{-2}+1/12+v^2/240+O(v^4)$) gives
$$
 W_s=-F/6,\qquad B_{tt}=(-6F''+17X^2+30XY+11Y^2)/120.
$$
Thus (71) gives $8\pi^2\rho_{\rm phys}=(-F''+HF')/24-B_{tt}+(X+Y)F/12+v_1=(6HF'-3FY+3X^2)/360$. This reproduces (10)'s **subtracted model density**, including $6d_0/w^4$ absorbed on the static cylinder. At the flat scalar minimum it is negative, $-\Lambda$ absorbed, as required by $G_{tt}=0$. It is unchanged by reversing the local clock and conjugating the Wightman ordering together. This is a check in the stipulated scalar prescription; changing a finite term changes the answer.

**R10v8E1, v9P1/E3/E4.** [34, pp. 3–6 (1)–(3),(8)–(10), pp. 8–11 (19)–(23), Thm 1(i)–(iii) and proof](https://arxiv.org/pdf/2112.15050v2#page=8) uses the same signature, opposite box, gravitational $\kappa$ for unit field strength. With vanishing moment tower, conformal massless field, $k_2=0$, $k_4=6/\kappa$, $k_3=1/(240\pi^2)$. The high bracket is $F''+3HF'$; the constraint bracket over $w^2$ is $(2HF'-YF)/2$. Hence $\alpha=k_1/k_4=d_0+2\kappa(3c_3+c_4)$, $\beta=k_3/(2k_4)=d_0$, $\eta=-(3c_3+c_4)/6$. The constant-rate roots have $H^2=0,1/\beta$. Positive scale, three derivatives and $k_1\ne0$ give local uniqueness, propagation **if** constrained, and the stated interval Hadamard result. Use the flat side of the switch ($t_i$, not the next sentence's $t_f$), finite times for an infinite past. Not a global estimate.

At rest (21) there is $-k_1(w'')^2/2=0$. Thus all $(a_0,0,0,a_3)$ with $a_0>0$ are locally allowed, including either sign of $a_3$; $H''=a_3/a_0$ gives tangency, or uniqueness gives constant scale. No higher-order sign-changing turn. V10 correctly distinguishes the lower-root flat saturation: $H'=p_\star h^2$ at the waist requires $\Pi=3\alpha(H')^2=\Lambda>0$. The fixed-shape rate diverges as coefficients vanish. The thresholds for **bare** Planck costs are 3472 scalars or 136 vectors respectively, not controlled derivative expansions.

**R10v10P3 · minor convention safeguard.** Do not infer the unsymmetrized kernel sign just by naming a causal propagator. [24, pp. 7–8,11](https://arxiv.org/pdf/0806.0803v2#page=7) attaches future/past support to $\Delta^\pm$, calls $\Delta^+-\Delta^-$ advanced minus retarded and writes $iE$; [34, pp. 3–4](https://arxiv.org/pdf/2112.15050v2#page=4) prints $i(G_{\rm ret}-G_{\rm adv})$. For $P=\partial_T^2+n^2$ and a right inverse with **positive** delta, future minus past support acting on test two has kernel $+\sin(n\Delta T)/n$. The vacuum below needs its **negative** times $i$. Switching slot or Green normalization matters. Cite [24] for covariance and [34] for their own dynamics and state theorem, not a sign identification. V10 uses an independent kernel so this does not reverse its stress. Explicitly fixing this convention would protect the extension argument too.

## 5. Round vector comparison and missing physical input

**R10v5P2/P2a, v6P2, S11b.3.** [5, pp. 9–10 (2.13),(3.1), fn. 1; pp. 14–16 (4.1)–(4.6) and following text](https://arxiv.org/pdf/2308.11040v1#page=14) opens with scalar fields but lists spin one. Opposite third tensor with compensating plus, no extra radiation or gravitational first term: $K/C=13/37$, $(\alpha C,\beta C)=(3/25,31/50)$ kill both brackets, $\Pi=57C/50$. Density $3X-\Pi$ and trace $4\Pi-6F$ fix all components by isotropy even at rest. Only the tails use the upper constant-rate root, rejected there at fixed $\Lambda$. [12, pp. 8–9 (2.16)–(2.18), p. 11 (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=9) fixes the integration constant to half its counterterm parameter by pole regularity; continuation gives $C=K$, not this witness.

**R10v8M3/P1.** [32, pp. 3–4 (2.1)–(2.4), pp. 11–12 Defs. 3.8–9, Prop. 3.10](https://arxiv.org/pdf/1106.5575v4#page=12) gives weight $-2$ for factor $1/w$; both cohomologies vanish. Its p. 3 support is $J^\mp$ for $G^\pm$; do not mix CCRs. [27, pp. 3–7 (6)–(7),(22)–(24), pairing before (29), (29)–(31), M1–4](https://arxiv.org/pdf/gr-qc/0303106v1#page=6) uses $+---$, negative de Rham wave operator, $-i$ times past minus future on test two. In this one convention the potential test gains $w^2$, the two-form none; the difference of the two supported solutions has source-free strength with zero data and thus exact potential. [27, pp. 8–9 (36),(38), p. 12 (67)–(69), pp. 22–23 Thm A.1 (A2)](https://arxiv.org/pdf/gr-qc/0303106v1#page=22): compact sphere, trivial first homology, constant weight within each transverse eigenspace. Early and late common causal normal collars give representing potential bisolutions successively on the splice and target. A strength wavefront bound alone would not do this.

**R10v9E2, A01m.9–9e corrected.** [35, pp. 5–6,24–25](https://arxiv.org/pdf/1307.1632v6#page=24) uses real forms and assumes infinite volume in B.1. For the compact step, $b_1=d\chi_{\rm step}$, $b_s=\delta b_1$, $db_s=P_1 b_1$, so either mixed sign forces zero diagonal. The two supported solutions differ by one; against a unit-integral compact test the scalar commutator has magnitude one. The determinant bound $\ge1/4$ on the product of diagonals needs positive type over **complex** coefficients. Diagonals $(0,1)$ with off-diagonals $\pm i/2$ disprove the real-only implication. With the same support and first-slot pairing, formal adjunction gives $E_1(f,dg)=E_0(\delta f,g)$, so I too would not transport the p. 25 minus sign. The [08:00 correction](../../logs/20261231T080002Z.md#L169-L173) supersedes the unrestricted reading; its reverse-cone argument also requires common ordering. [36, pp. 18–20 (3.23), Prop. 3.4 (3.27)–(3.28)](https://arxiv.org/pdf/1407.8079v4#page=20) requires vector positivity on the adjoint kernel, not arbitrary auxiliary positivity. No Maxwell no-go or constraint on the conformal scalar with its curvature term.

**R10v8P3, v9P3 remain open.** [33, pp. 3,5 (7),(13)–(17)](https://arxiv.org/pdf/2404.15561v3#page=5) gives Euclidean $wE_0=3(31/180+v_{\rm vec}/360)/4$, i.e. $37/240,11/120$, hence $222,132$ in absorbed units $d_0/w^4$. [26, pp. 5,8 (2)–(4),(14)–(16)](https://arxiv.org/pdf/gr-qc/0104100v1#page=8) uses positive time sign, gives $11/(240\pi^2w^4)$ matching 132 numerically. Freezing 222 gives a spurious +90. [28, pp. 11–13 (1.6), Lemma 1.9, Prop. 1.10](https://arxiv.org/pdf/funct-an/9302008v1#page=11) extends the net given representation and invariant cyclic vector, not the stress. The [restricted germ proposal](../../logs/20261231T080002Z.md#L7-L35) assigns curvature coefficients by construction; even a conserved smooth difference would not derive them. Need one local isometry-covariant conserved physical Lorentzian stress, absolute value in this state and trace on every splice, fixed finite terms and, if gauge fixed, Ward/ghost cancellation [27, p. 8 remark d]. Conditional wording justified, identification not established.

**R10v6E1.** Semicircle mean $1/4$ and flat mean above give $Q_3$ and transfer fractions $589/925,(9-\sqrt6)/50$. Both model pieces have negative integrals. The round switch changes brackets by $(-522/185,6/5)$; at flat saturation both move with the first-coefficient change. Round radiation plus constant forces equal coefficient increments $\delta$ by the linear tail, then $\rho_\star=6(C^2-K^2)\delta$, $\Delta\Lambda=-3C^2\delta$; noninteger $2/p_\star$ excludes flat retuning. Added scalars multiply the round costs by $1+N_s/(62N_v)$, depress floors by $4C\delta,6C\delta$ and preserve positive constant iff $N_s<38N_v$. [30, pp. 2,5–7 (6),(20)–(21), Thm 3.1 (32)–(33)](https://arxiv.org/pdf/2007.14311v2#page=5) permits the lowest positive frequency one. Each occupation adds $1440d_0$ in radiation coefficient, so $7200/(169\cdot1440)=5/169$ is an increment, not an absolute normalization.

## 6. Journal only: the double and its scalar state

**R10v10P4 · A13c.8h–k.** I verified [bytes 1–7542](../../logs/20261231T230003Z.md#two-diamonds-across-the-past-horizon), SHA-256 ab2cfa1a787fc0ee11f6ff189e719a7348ffb52c88ff149eae3d27460d45f36d. I find the reflected geometry and conditional scalar match consistent, with the ordering below. Not v10, not a chart certificate, and not the positive-$\alpha$ family A.

**Orbit and regularity.** From [the earlier arm](../../logs/20261231T080002Z.md#an-expanding-flat-solution-with-repeated-stops) and [local boundary check](../../logs/20261231T090003Z.md#flat-stops-and-a-past-boundary), $\sqrt b H=q^2$ reduces the dimensionless constraint to $-4q^3[q_{xx}+3q^2q_x+(q-\mathfrak r q^5)/4]=0$. Energy $q_x^2/2+q^2/8-\mathfrak r q^6/24$ loses $3q^2q_x^2$ per unit $x$. The inward arm stays in the central well, below barrier after departure; the only invariant zero-loss set inside is the origin. All stops are simple zeros of $q$ by uniqueness, so the trace follows by continuity. For $q=R_o\cos\varphi$, $2q_x=-R_o\sin\varphi$, $(R_o^{-2})_x=6\cos^2\varphi\sin^2\varphi+O(R_o^2)$ and $\varphi_x=1/2+O(R_o^2)$. Averaging first in phase gives $R_o^{-2}\sim3x/4$; integrating a bounded periodic primitive again gives error $O(\log x)$ since $\varphi_{xx}=O(1/x)$. Thus $\int q^2 dx-(2/3)\log x$ converges at infinity by integration by parts on the oscillatory part, giving $a\sim a_*x^{2/3}$. Both conformal ends are infinite; only the expanding chart's past affine end is finite.

The saddle eigenvalue is $s/\sqrt{\mathfrak r}$; higher positive multiples avoid both eigenvalues, so the power recursion in $y^s$ with $y=e^{h_dt}$ has bounded inverse matrices and a convergent polynomial majorant. If $a=y(1-dy^s+\cdots)$ with $d>0$, the zero-constant conformal primitive is $h_d\eta_d=-y^{-1}+dy^{s-1}/(s-1)+\cdots$ for $s>1$. Inverting gives $P'(0)=-ds/(s-1)$. On the seam $\sin T<0$, so the conformal multiplier is $P(|D/(h_d\sin T)|^s)/(-h_d\sin T)$. Even integral $s\ge2$ is analytic, $s>4$ at least $C^4$; $s=3$ has a third-derivative jump. Thus $\mathfrak r=10$ or $\mathfrak r\ge28$ works for reflection, not 18. Do not confuse the odd analytic one-sided continuation with reflection. The transverse tidal power $\lambda_d^{s-2}$ at finite incoming affine distance $\lambda_d$ explains the $C^2$ obstruction below two and, for nonintegers, the next-derivative obstruction. The polynomial tensor law passes by continuity, not a claim about distributional shells.

**Causality.** Both $T\pm\chi$ are nondecreasing. Causal convexity follows from the two bounds on $T+\chi$. A finite time end has a spatial limit by the speed bound, so inextendible curves have limiting $T+\chi=\pm\pi$ and cross the full $T=-\pi/2$ sphere. Nonzero spatial momentum gives $d\mathbf x/d\eta_d=\mathbf n+O(a^2)$ up to orientation. Since $a\sim-1/(h_d\eta_d)$, the offset from a straight line converges; the radial derivative error is $O(\eta_d^{-2})$ including transverse offset. Thus $\eta_d+\rho$ is finite at entry, the two compactifying arctangents have bounded affine derivatives, the divergent argument giving a nonzero transverse derivative. The angular derivative is bounded by the offset estimate as well. Bounded coordinate velocity and regular connection give continuation through the interior seam. Comoving timelike curves already require infinite proper time there; all causal large-scale ends have infinite parameter. No return through the null graph; the seam generators have measure proportional to $\csc^2\chi\,d\chi$, infinite at both ends. This gives causal completeness and, with Cauchy slices, [19, Thm 1](https://arxiv.org/pdf/1704.00353v4#page=1) even for the classical $C^4$ joins. Not a spacelike completeness claim.

Each full Minkowski trajectory compactifies to a null semicircle (opposite spatial directions at the two radial limits and cylinder time span $\pi$). A crossing sees two arcs; points more than $\pi$ apart in cylinder time admit a timelike shortcut inside the region by causal convexity. Only generators are lines. Their screen metric is the fixed sphere of radius $1/h_d$, twist, shear and expansion zero, hence $R_{kk}=0$. Also $R=12/\beta$ on the seam by continuity, so the affine Hessian and both local null terms vanish there. This does not set the **transverse** tidal component to zero at $s=2$.

**Kernel and stress.** [30, pp. 4–5 (20)–(24), p. 26 (120)–(121)](https://arxiv.org/pdf/2007.14311v2#page=5) gives the exact ground distribution, not just its singularity. Reindex by $n=1,2,\ldots$: the projector is $n\sin(n\gamma)/(2\pi^2\sin\gamma)$, with endpoint values by continuity, frequency $n$, no zero. For $z_c=e^{-i\Delta T-\epsilon}$ the geometric sum $\sum z_c^n\sin(n\gamma)=z_c\sin\gamma/(1-2z_c\cos\gamma+z_c^2)$ gives
$$
 W_c=\big[8\pi^2(\cos(\Delta T-i0)-\cos\gamma)\big]^{-1}.
$$
Positive mode weights give positive type, and antisymmetrization gives $-i\sin(n\Delta T)/n$ mode by mode, with first-time derivative $-i$ at equality. This fixes the ordering independently of propagator names. For two events in one diamond the flat squared interval is $2(\cos\Delta T-\cos\gamma)/(D(P)D(P'))$, with the two same-sign point denominators. There is no spurious wrapped null image: in centred diamond coordinates $\gamma\le\chi_1+\chi_2<2\pi-|\Delta T|$. At a noncoincident singularity $|\Delta T|<\pi$, so the imaginary part has the sign of $\Delta T$. Near coincidence the positive-frequency prescription gives the usual flat boundary value. Divide by $a/|D|$ **once per slot**. In the first diamond the answer is the conformal vacuum. In the second, $T'=-\pi-T$ reverses the clock, so it is the transpose in that local clock, not the same ordered formula. Using the latter unchanged would reverse the equal-time commutator in global time.

The cylinder restriction is causal-convex, and for smooth even joins the multiplier is smooth and positive on the entire open region. Time translations and spatial rotations place a small flat diamond around every point, seam included. They preserve this kernel. Local conformal transfer [24, Lemmas 2.1–4](https://arxiv.org/pdf/0806.0803v2#page=6) thus gives the Hadamard singularity in those collars too; globally the mode bisolution has the causal commutator, with the positive-frequency ordering propagated along nulls (the explicit singularities $\Delta T=\pm\gamma$ modulo $2\pi$ are the cylinder null arcs). No time reversal used as a time-preserving morphism. Reversing the Wightman order **and** which argument is later leaves the local time-ordered input to [31] unchanged. In particular the real, symmetric differentiated coincidence and curvature correction agree on both sides. Apply the time-only splice locally even for the infinite conformal interval. The smooth renormalized tensor agrees off the seam and hence on it. This is an existence construction, not determination from one half. No comparable assertion for finite differentiability.

Taking $\beta=d_0$, $\eta=(d_0+b)/(12\kappa)$ produces the required $\alpha=-b$. The unshifted scalar alone is **not** the net law. For a single field $G_NR\to4320\pi$ in the past. More generally $D_\star=\beta$ here. For $z_o=\sqrt{\mathfrak r}\,q^2$, the barrier energy gives $4|qq_x|\le2(1-z_o)/\sqrt{\mathfrak r}$, since $z_o(z_o+2)\le3$. Thus
$$
12\le\mathcal C_R\le\max(12,6\sqrt{\mathfrak r}),\quad
1-2/\sqrt{\mathfrak r}\le\inf f_R<1,\qquad \inf J=-1+4/\mathfrak r.
$$
Indeed $\beta R=12z_o^2+12\mathfrak r qq_x$, $f_R=1+4z_o^2/\mathfrak r+4qq_x$ dips below one before a stop, and $J=1-(2-4/\mathfrak r)z_o^2+4qq_x$ has its infimum in the incoming limit for $\mathfrak r\ge10$ by the same bound. These are comoving tests on the open diamonds, not a preferred frame through the seam. At nonzero turning points of $q$, $Y=0$ but $b^2\ddot Y=2q q_{xxx}=-6q^3q_{xx}\ne0$. Hence **no finite relative second-rate bound**, independently of the amplitude failure. Zero residual 1111; $G=T^Q$, $Q_3=S_{\rm tr}$ and $Q_1$ each 0000 globally. Near a stop $\dot H$ changes sign at small $H$; the assigned coefficient below is $-2[c+2(1-c)\beta H^2]\dot H$, so every assignment fails NEC somewhere, including $c=0$. Any nonzero separated multiple of $Q_1$ also fails; a zero multiple passes all.

## 7. Journal only: the two identities and assignment

**R10v10P5 · A13c.8l–m.** Verified [bytes 7543–10385](../../logs/20261231T230003Z.md#what-changes-when-the-crossing-is-complete), SHA-256 9b6dc0ce7d96a677286e43993e9f79882856d78144a95f5ed1d3ca966a7d737e. **Both identities and the signs check.** On one expanding side define $(J_1,J_3,D_2)=\int W(\dot H,H^2\dot H,\dot H^2)dt$. Write $[\ ]$ for upper minus lower boundary data. On a finite interval,
$$
\begin{aligned}
\int WH(H^m-h_d^m)dt&=m\int WH^{m-1}\dot Hdt-[W(H^m-h_d^m)],\\
\int WH\ddot Hdt&=J_3-D_2+[WH\dot H],\\
\int W\dddot Hdt&=\int WH\ddot Hdt+[W\ddot H].
\end{aligned}
$$
Thus the null and density constraints **before** dropping edges give
$$
\begin{aligned}
 J_1&=\alpha(2D_2+4J_3)+2\beta J_3+\alpha[W(\ddot H+4H\dot H)],\\
 J_1-3\beta J_3&=\alpha(-3D_2+8J_3)+[W(H-\beta H^3+2\alpha H\dot H)].
\end{aligned}
$$
The last combination uses $h_d-\beta h_d^3=0$; $WH$ alone diverges. Past products decay as $e^{(s-1)h_dt}$, future differentiated products at least as $O(t^{-5/3})$. Thus all edges vanish, all original contractions converge absolutely, and $J_1=\int WH(H-h_d)dt<0$. The total $-2J_1$ is positive at unit momentum. Elimination gives $5\alpha D_2=(4\alpha+\beta)J_3$, $5J_1=(28\alpha+12\beta)J_3$. Both ratios therefore survive any positive side weights after joining:
$$
\frac{\mathcal I(Q_3)}{\mathcal I}=\frac{5\mathfrak r}{6\mathfrak r-14},\qquad
\frac{\mathcal I(Q_3+cQ_1)}{\mathcal I}=\frac{5\mathfrak r+c(\mathfrak r-14)}{6\mathfrak r-14}.
$$
For the unshifted scalar $c=-\mathfrak r$, giving $45/23$ at ten, $-18/11$ at 28, negative for all reflected $\mathfrak r\ge28$. At finite regularity this is only algebra. The two vector fractions $9\mathfrak r/31,-6\mathfrak r/31$ give numerators $\mathfrak r(29+9\mathfrak r),\mathfrak r(239-6\mathfrak r)$ over $31(6\mathfrak r-14)$; the latter changes sign at $239/6$. No reversal on generators, where the ratios are undefined, not nonzero shares of a zero integral.

**Minor wording for .8m:** keep $G$ the Einstein tensor. Write $G-(1-c)Q_1=Q_3+cQ_1$, not “$G$ includes the full finite term”. At fixed $G_N$ a single scalar's $\beta=d_0$ cannot also be that of a positive integer number of pure vectors. An actual shared Euler coefficient would need, for instance, $N_s=62N_v$ and a new compensated finite choice. This does not identify Maxwell states or justify applying the scalar construction at finite regularity.

## 8. Precedents, revisions and release gates

* **R9, S10c/.3/.10, S11b.4.** [1, pp. 2–3 (1), Condition 1](https://arxiv.org/pdf/0705.3193v2#page=2) prints a strict inequality and requires semiclassical self-consistency well below Planck curvature. [2, §I.C p. 6 (1.9)–(1.12)](https://arxiv.org/pdf/gr-qc/9602052v2#page=6) uses perturbations with transverse smearing; [3, pp. 7–8 (28)–(32),(37)–(42)](https://arxiv.org/pdf/0910.5925v2#page=7) gives $\bar I=H^{(1)},\bar H=-H^{(3)}$, $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$ and a prescribed second-order localized transformation. Neither tests this unsmeared residual law. [6, p. 2 (3)–(5)](https://arxiv.org/pdf/2510.13971v2#page=2) assumes bounded curvature, [7, pp. 4–5 (2.6), Thm 1 (3.4)–(3.5)](https://arxiv.org/pdf/2605.18965v2#page=4) complete flat/open slices and independent ends. The flat powers have $H/w\to0$ and integral $-2\int H^2dr/w$, not a new total-only sign.
* **R10a, S01c/.7, v4P4.** [8, p. 2 (2)–(6)](https://arxiv.org/pdf/hep-th/0602260v2#page=2) changes potential and slice sign. [9, pp. 2–5 (2),(6)–(7),(10)–(12),(15)–(18)](https://arxiv.org/pdf/1211.4628v1#page=3) takes mixed time minus radial, opposite to crossing null. The residual adds $-2\alpha[H'''+3HH''+6(H')^2]$; only the box-subtracted (16) matches $\beta=a$ versus trace $-2a$ and local transformed tensor $2a$. Decline a published-error claim about (15), or importing the logarithmic flow through zero slope. [18, pp. 2–3 (6)–(10),(15a)](https://arxiv.org/pdf/0708.0411v2#page=2) has a Hessian, positive derivative assumption and opposite displayed scalar. $J$ is not generally an action derivative.
* **R10v4M2/P1, S11b/.1/.2a–f.** [16, p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) separates quantum origin from perturbative admissibility. I opened the [20 scan, p. 1954 (3)–(9), pp. 1957–58 (32)–(39)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2). The proposed reduced dictionary is $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$ for brackets $2HF'-YF,X^2$ only. At unit cylinder the displayed tensor entries $-18,-6,3$ give $-2\beta_S$ versus $-6\beta_S$ after division; a single final contraction leaves Ricci square in the trace. The reduced closed cosh has $C=K=\Lambda(1-\gamma_S\Lambda/3)/3$ to first order. Scan quality limits independent transcription of all high derivatives and (39); keep divergence, unit lapse, clock-weight and highest-jet concerns open (.2c–f). [17, v1 p. 7 (2.4), pp. 13–16 (3.4)–(3.14)](https://arxiv.org/pdf/gr-qc/9211002v1#page=13) has the single contraction versus the one-third identity, opposite third time entry, vacuum radiation, division by velocity after (3.8) and a minus in (3.12) becoming plus in (3.14) despite (3.13). Do not identify unreduced solutions with selected branches.
* **S11a/.1, S10.9.** I read the rendered lower [22, p. 2695, correction to (3.3)](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), including the strict $\beta/\alpha>3$ glyph. It concerns initial-time lower limit and finite probability of a symmetric asymptotically classical bounce in his variables, not ANEC. Direct [4](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [11](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [14](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [23](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) and [17 journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) returned 401; [15](https://doi.org/10.1016/0370-2693(80)90670-X) HTML, no equations verified. Unchecked, no priority inference. [13] not relied on.
* **R7, S10a/.2.** The [new FRW v9](frw-classification.md) matches public 237a178c5, SHA-256 fa63a0578c0a4b8cf35646f8182ca1685a084b8c49f7621f5cf8e9eed0b7afe4, replacing a92111a02 / e5e22e0da114. §§1,3.1,3.3,5.1,5.3 (9)–(11) map its $(a,U,f,F,D,\kappa)$ to $(w,F,f_R,J,S_{\rm res},\eta)$; Majoranas $2N_D$, opposite cylinder switch gives −90. Its norm uses mixed Ricci products and ratios of suprema. With global residual NEC, full flat slices, entire cosmic axis and both affine tails, universal staticity region $\alpha=0$ or $\beta+9\alpha\le0$; WEC/DEC replaces equality by $\alpha\le0$. This cites its separate end proof, not Lemma 3. Its positive-$\alpha,\beta$ orbit leaves zero into negative oscillator energy, stays strictly expanding and reaches the positive equilibrium. Its §5.3 moment identity gives Euler fraction $5(\beta/\alpha)/(6\beta/\alpha+14)$ with both $H/w$ limits zero; neither its log clock nor its discarded boundary carries to §7 above. Checked the comparison, not every companion bound. Retain the distinct signed chart and static causal analysis; consolidate shared cosmology. R3/R4/S10.1 concern A02, R11–19 and S02–05/S08 remain on their own ledgers; keep P05 separate.

**R1, R10d, v6M1, v8M4, S10.4.** I retrieved all nine files of the [public export](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-m2-iff), including the 288,139-byte proof. All seven SHA-256 inputs match local files, sums and [receipts](../proofs/anec-m2-iff/receipts.json) 8877653300bc4723ce77db4ec9b1c252b1ddeeba7b36f7094a2818a787c72fb9. [Challenge](../proofs/anec-m2-iff/Challenge.lean) 1f907fa76d7da00c95c6bda23aaa9fe973a178930a080efb1c82108a7f7a6dec; [Main](../proofs/anec-m2-iff/src/Main.lean) 1300d3f3b9eeb39fc16a559f7895f363b3e8a3fffb5adb1b94306500d80693e6. Compared identical lines 1–242 and target 253–257 vs 6094–6098. The hole at 258 is not the solution. Main 6099–6114 uses clause_N1, clause_A3, clause_H3 and MC_anom_zero for the first conjunct only as invoked here.

* Challenge 13–64 agrees on contractions and expanded tensors. Lines 103–134 require differentiable position and velocity solving the affine ODE on all reals, nonzero null tangent, compact nondegenerate componentwise absolutely continuous competitors with strict tests a.e., whole-line integral. Smooth ODE bootstrap and constant extension outside the competitor interval suffice. Lines 154–173 give congruence (invertible by determinant), timelike time covector, smoothness, symmetry, conservation. Lines 181–221: all sixteen equations, universal quantifiers with integrability antecedent, trivial admissibility, one map with positive factor on the **domain**, both stresses and all-point all-null residual sign. No state, extra geodesic, radiation or global hyperbolicity hypothesis. Not a certificate of strict signs, analytic reduction, extensions or §6.
* Lean v4.35.0. Both import Mathlib; Statements is a Main-library root importing only Mathlib. Lake request, manifest resolution and reported export HEAD 56a005855ea17e0b0958f73ec801ae140b0a1679, inputRev v4.35.0. Other [resolved pins](../proofs/anec-m2-iff/lake-manifest.json) by prefix: plausible dfa4f38190d0, LeanSearchClient d6b4c7be5be7, importGraph a41f0e9a4dea, proofwidgets df72b022e558, aesop 4a174c490d87, Qq dce0ad79c486, batteries 66e469188fe0, Cli c24fe6078c63. Comparator 1994cadc9786 selects MasterConjecture.m2_iff, Challenge versus Main, nanoda enabled, only Classical.choice, Quot.sound and propext permitted.
* Internal history **reported**, not independently recovered: Dec 11 failed audit 84 (−15, manifest warning), submission 85, then exported plain 67 finished 21:57:51 UTC, paranoid 71 at 22:05:24, accepted exit zero. Both report nanoda and lean-default, latter also leanchecker-paranoid, lean4lean, con-leche, con-ron. [Statement](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/Challenge.lean) and [proof](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-m2-iff/src/Main.lean) first public together Dec 12 09:11:40. Pre-export order, historical caches, binaries, build logs and failed-audit context internal-only, not replayable from the export. Resolve warning; require independent clean pinned runs. No proof jobs performed.

**Revisions, S12a–c, R8/S10.5.** [Public path history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/anomaly-classification.md), December 2026, rehashed v2–9. V1 52415e1b report-only. Dec 12 v2 09bb91e/a0352f9f7324 reports 2–4 (favourable then adverse), v3 fdf8f32/fd5c12dc243b intervening inventory; Dec 13 v4 8eb2ceb/b2d70111f032 reports 5–6; Dec 28 v5 d5ee605/c8a150b04427 reports 7–8; Dec 29 v6 59de0c0/caa958eba796 reports 9–10; Dec 30 v7 946e26e/664596b2849c reports 11–12, v8 1fd4175/c2f337d4b3e4 reports 13–14; Dec 31 v9 a5a6d52/dcdfcf3be5ab reports 15–16 (local hashes 32504123b364, 8c807b5ea920). Local v10 only at inspection. Evidence SHA prefixes: 002 4003a69e8c58, 003 f7b883ed0645, 07:00 7cda394fda16, 08:00 eccf68498b42, 09:00 493ade8dbc78, [22:00](../../logs/20261231T220003Z.md#new-quantitative-revision) 62436fb89234. Primary PDFs [24]/[27]/[30]/[32]/[34]/[35]/[36]: 58d76eedcc2a, 8bf37ce512e9, 2480881aed50, 52c13c4c5236, e0620ece5640, 2b8d4d5e3d3f, 3e579a80745d. No older verdict transfers. Require matching correctness report with its own executed computation, clean replay, unresolved primary editions and human curved-spacetime QFT review of state, normalization, branch and control before submission.

## 9. Independent runnable calculation

I ran the following complete block in isolated JavaScript eval. Standalone command: **node -** with the block on standard input; no packages, project files or network. The first loop takes freely specified proper-base jets at unit warp and either unit slice index. It builds (1) from the normal and tangential curvatures, checks the residual and its divergence, and **independently** constructs the scalar regular term from the Jacobi determinant and time-separated kernel (§4) for cosmologies only. The finite tests use absolute tolerance $2\times10^{-8}$, not interval proofs. The two mode rows use finite Abel damping .16, not a coincident limit. The last loop uses fourth-order Runge–Kutta on a finite segment with stated interior data, **not** fitted saddle data, and retains both edge terms in §7. It checks the two identities locally; the infinite-end proof and shares do not use a sampled trajectory. Code symbols have local scope: in the last loop J,K,D denote $J_1,J_3,D_2$ and r denotes $\mathfrak r$.

```js
'use strict';
const chk=(v,msg)=>{if(!Number.isFinite(v)||Math.abs(v)>2e-8)throw Error(msg+': '+v)};
// Four Taylor orders, normalized a(0)=1. S(0)=1 for all inverted series.
const I=[0,1,2,3,4],mul=(p,q)=>I.map(i=>I.slice(0,i+1).reduce((s,k)=>s+p[k]*q[i-k],0));
function pow(u,p){ // u y'=p u' y
 let y=[1]; for(let i=1;i<=4;i++){
 let t=0;for(let k=1;k<=i;k++)t+=((p+1)*k-i)*u[k]*y[i-k];y.push(t/i);
 }return y;
}
const avg=u=>u.map((x,i)=>x/(i+1));
let cases=0,coinc=0;
for(let h of [-2,-1,0,1,2])for(let l of [-1,0,1])for(let m of [-2,0,1])
for(let n of [-1,0,1])for(let j of [0,1]){
 // h=H, l=H', m=H'', n=H''' at the event
 const a=[1,h,(h*h+l)/2,(h**3+3*h*l+m)/6,(h**4+6*h*h*l+3*l*l+4*h*m+n)/24];
 let X=h*h+j,Y=l-j,F=2*X+Y,F1=4*h*l+m-2*h*j,F2=4*l*l+4*h*m+n+(4*h*h-2*l)*j;
 const Ric2=9*(X+Y)**2+3*(3*X+Y)**2, Riem2=12*((X+Y)**2+X**2);
 let box=-6*(F2+3*h*F1),v1=(box-Ric2+Riem2)/720;
 const U=pow(mul(a,avg(pow(a,-2))),-1.5),e=avg(pow(a,-1)),e2=mul(e,e);
 // [z/(2 sin(Delta eta/2))]^2 for j=1; [z/Delta eta]^2 for j=0
 let pole=pow(e2,-1);pole[2]+=j/12;pole[4]+=j/240;pole=mul(pole,pow(a,-1));
 let W=2*(U[2]-pole[2]),Btt=4*(U[4]-pole[4]);
 chk(W+F/6,'W');chk(2*(U[3]-pole[3])+F1/12,'first');
 const rho=(-F2+h*F1)/24-Btt-(X+Y)*W/2+v1;
 chk(360*rho-(6*h*F1-3*F*Y+3*X*X),'density');coinc++;
 for(let s of [1,-1])for(let [A,B] of [[1,0],[0,1],[-1,10]]){
  const r0=3*s*(X+Y),ri=s*(3*X+Y),R=r0+3*ri;
  const P=(r,L)=>r-R/2+s*A*(2*L-2*box+R*R/2-2*R*r)/6+s*B*(r*r-2*R*r/3-Ric2/2+R*R/4);
  let p=P(r0,-6*F2),q=P(ri,-6*h*F1),N=s*(q-p);
  chk(-s*p-3*X-3*A*(F*Y-2*h*F1)+3*B*X*X,'base');
  chk(N+2*Y-2*A*(F2-h*F1+2*F*Y)-4*B*X*Y,'null');
  chk(6*h*Y+3*A*(F1*Y+F*(m+2*h*j)-2*l*F1-2*h*F2)-12*B*X*h*Y+3*h*N,'div');cases++;
 }
}
console.log('blocks, splits',cases,coinc);
const p=1+Math.sqrt(2/3),b=1/(2*p*(3-p));
const row=v=>console.log(v.map(x=>x.toFixed(8)).join(' '));
for(let [a,t,z,m] of [[b,b,p,1],[3/25,31/50,1,62]]){
 let C=12*t,D=4*t*z*z; row([C,D,1-4*a,1-4*a-2*t,Math.ceil(360*Math.PI*Math.max(C,D)/m)]);
}
// Cylinder Abel series, both clock orientations; 8 pi^2 times kernel.
for(let t of [.6,-.6]){
 let g=.9,d=.16,u=0,v=0;
 for(let k=1;k<=256;k++){
  let f=2*Math.sin(k*g)/Math.sin(g)*Math.exp(-k*d);
  u+=f*Math.cos(k*t);v-=f*Math.sin(k*t);
 }
 let re=Math.cos(t)*Math.cosh(d)-Math.cos(g),im=Math.sin(t)*Math.sinh(d);
 chk(u*re-v*im-1,'real');chk(u*im+v*re,'imag');row([u,v]);
}
// Finite intervals on exact-equation trajectories, b=1, alpha=-1; no end fitting.
for(let r of [10,28,40]){
 const rhs=([q,v,W])=>[v,-3*q*q*v-(q-r*q**5)/4,-W*q*q,2*W*q*v,2*W*q**5*v,4*W*q*q*v*v];
 const edge=([q,v,W])=>{
  let H=q*q,Y=2*q*v,Z=2*v*v+2*q*rhs([q,v,W])[1];
  return [-W*(Z+4*H*Y),W*(H-r*H**3-2*H*Y)];
 };
 let y=[.8*r**(-.25),-.04,1,0,0,0],e0=edge(y),dt=.005;
 let mid=(a,f)=>rhs(y.map((x,i)=>x+f*dt*a[i]));
 for(let i=0;i<4000;i++){
  let a=rhs(y),b=mid(a,.5),c=mid(b,.5),d=mid(c,1);
  y=y.map((x,i)=>x+dt*(a[i]+2*b[i]+2*c[i]+d[i])/6);
 }
 let [,,,J,K,D]=y,[m,n]=edge(y);
 chk(J+2*D+(4-2*r)*K-m+e0[0],'null edge');
 chk(J+(8-3*r)*K-3*D-n+e0[1],'density edge');
 let share=c=>(5*r+c*(r-14))/(6*r-14);
 row([r,share(0),share(-r),share(9*r/31),share(-6*r/31)]);
}
```

Observed output: counts; costs, floors and first subunit Planck count (scalar, vector); kernel real and imaginary parts in both orders; then ratio, Euler share, free scalar share, −18 and +12 vector shares.

```text
blocks, splits 1620 270
2.79091846 3.06969385 0.06969385 -0.39545923 3472.00000000
7.44000000 2.48000000 0.52000000 -0.72000000 136.00000000
3.95691195 -1.67515047
3.95691195 1.67515047
10.00000000 1.08695652 1.95652174 0.83450210 1.25525947
28.00000000 0.90909091 -1.63636364 1.64809384 0.41642229
40.00000000 0.88495575 -3.71681416 2.22095347 -0.00570939
```
