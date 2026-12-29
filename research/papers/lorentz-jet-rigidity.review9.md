# A08e / R17 · v5 · independent physics review

<!-- review: physics edeae436141633df3598f01e40338912fa01cc23107e17478563d94019f65803 -->

**Role and verdict.** JetPhysics, independent agent, not a peer referee. Retain the [exact v5 draft](lorentz-jet-rigidity.md) as a mathematical companion; **hold external submission**. I find the conditional application valid for the specified local tensor. It is neither a theorem about self-consistent quantum matter nor a general small-and-slow ANEC result. The very condition that makes the products work is cancellation of the null Ricci coefficient, not weak backreaction. I independently checked the hash, primary texts and calculations below. No approval from another report is assumed.

**Evidence key.** The marker is the SHA-256 of the reviewed bytes. I used the [request list](../../logs/003-review-requests.md) `f7b883ed…`, [six-draft questions](../../logs/002-six-draft-review.md) `4003a69e…`, [v4 closeout and auxiliary calculations](../../logs/20261228T180002Z.md) `6442307cd6bd196128f0bc8c3013843cfc6613c9d1a9d1034b334b38820af216`, and only the first 41,948 bytes of the [next auxiliary record](../../logs/20261229T090002Z.md) `e4b433649c421190ecd04e8d20c676e80980f2018117477950b72023426b4866` for .25–29. Numbers [1]–[13] below retain the draft's bibliography numbers. Equations without a source designation are in v5. My checks of supplemental claims do not put them in v5 or in Lean.

| Notation in this report | Single meaning |
|---|---|
| $q,Q,\ell,p,p_j,H,U$ | Minkowski square, transported argument, normalized affine parameter, inverse factor, argument jets, $p^2$, $pp_1$ |
| $m,X,R,u,v,N,\kappa,T$ | (1) and (4), with $T=E_{kk}$ on a normalized crossing |
| $g,G,T^Q,E,J$ | Metric, Einstein tensor, local model (8), residual, Minkowski-lowered position tensor |
| $f,F,D_*,c$ | $1-\alpha R/3$, $f-8\beta m$, largest absolute coefficient, spectral ceiling |
| $L,K,w,C_s$ | Example radius, $L^{-2}$, product sign, radial traceless constant |
| $\mu,Z_c,A_c,B_{\rm th},S_c$ | Throat inverse squared scale, cosine squared, $\mu\alpha,\mu\beta,\mu C_s$ |
| $r_c,y_c,z_c,D_c$ | $\alpha/\beta,\beta u/c,\beta v/c,3y_c+z_c$ only when defined |

## 1. Requested changes and scope

- **R17v5P1 · S10e / S10.8.** Keep the observer correction, but rename the point $\nu$ of the sphere in §3.4 (already the exponent in (7d)), and use e.g. $\mathcal C$ rather than $U$ for the curvature field in the joint test. $U$ already means $pp_1$. The positive coercivity constant after (7a) also uses the later correction label $d$. The notation key and numbered bibliography are otherwise useful. In §4 “$5/6$ in the extension” needs “through $1/2$”; for the new full range the **pre-rigidity** estimate there is $21/26$. That smaller floor still suffices. Do not use the conclusion $f=1$ as an input.
- **R17v5P2 · R2/R5.** In the abstract identify the residual as relative to the **prescribed local model (8), without a traceless addition**. The present numerical and geometric qualifiers are right: $3/11$ recorded, $15/26$ analytical inclusive, $3/4$ obstruction not optimality, no derivative premise and no integrable product violation. But the assumption on the split is physically decisive; see §3 below. This is a request for explicit scope, not a refutation of (1).
- **R17v5P3 · R7 / A08e-P5 / R24e / R24v3E12.** The [Track B synthesis](non-frw-anec-counterexamples.md) I checked is now `cbe9a2a26bdf3d687f2c1e737f829b0089ba72b6ae9c4f178daed2d4f181b10c`, **not** `14b99da4…`. Its abstract, comparison table, §6.1 and Appendix A.2 still describe the v4 $1/2$ proof and correctly distinguish the fixed witness and product signs. That is a valid weaker comparison. Pin that specific version when referring to it, or update those four locations together on transfer and review the new synthesis independently. Its §6.2 componentwise scalar derivative test is not v5's simultaneous scalar and Riemann norm test. Do not label them identical or transfer this review.

**R17a, R17c/c.1, R17v3E1–2, R17v4E1–2.** The real-line hypothesis concerns $\ell$, not $Q$; positivity gives the local inverse, not initially all arguments. No prescribed end values or continuous fourth jet. $8\alpha Qp^3$ vanishes at $Q=0$ as well as $\alpha=0$; no division by it. The zero profile with $p_1=1$, $Q=p_2=p_3=p_4=0$ defeats weakened positivity. A constant positive profile supplies full feasibility for every nonnegative ceiling in range. The second literal conjunct is weaker. In the first extension the only null direction of the corner form requires $\sigma=0$; nonzero limiting expansion would force $m+X\to0$ via (7b), incompatible with $\beta(m+X)\to-1/24$. The primitive comparison integrates the continuous form, not a possibly discontinuous $T$. Retain this independent endpoint proof as the historical bridge, not as a premise for (7d).

For the new proof, an outer finite nonzero endpoint has $H\to0$ by affine divergence and bounded $H'$ there; $qU^2=H(U-m)$ then forces $U\to0$. At infinity a nonzero limit of $U/q$ makes $H$ negative or asymptotically quadratic. This justifies integrating back **even on a proper image**. With $w_q=qU/H$ as in v5 the increasing branch has $b_q^{-1}\ge12(w_q-1/2)^2+3/2$; use the first hit or the sequence approaching half slope, not a presumed extremum. For $w_q\le1/2$ the sum bound is $1/3+1/12$; above it the clip quadratics after clearing denominators have discriminants $-24113952,-29952$. The sign in the clip follows from $\theta=-U$: it bounds $\beta(U+m/2)$, not $\beta(U-m/2)$. At $d=3,\nu=12/5$ the pivot is positive and §7 checks the minimum over all corner and crease lifts. Convexity applies to the matrices. $\beta=0$ makes the corrections vanish; $c=0,\beta\ne0$ forces $X=m=0$, whence $p_2=0$ by continuity and the two ends exclude a nonconstant affine profile. Neither sign of $\alpha$ is singled out. The sufficient pairs of lower bounds on $(f,F)$ are $(10/11,6/11),(5/6,1/6),(21/26,1/26)$ at the respective cutoffs, not measured minima. On the rigid solutions both minima are one; no nonzero anomaly coefficient is necessary. The general interval above $15/26$ and below $3/4$ is not settled by these tests.

## 2. Physics of the bridge, cuts and extensions

**R4, R6, A08e-P1/P3, R17v3C1.** With signature $-+++$ and (8), the mixed Ricci tensor is $uI+8pp_2x\otimes x^\flat_\eta$. Its rank-one part squares to $8X$ times itself, including on the cone. Thus the third tensor contracts to $(2u+8X-2R/3)\mathrm{Ric}_{nn}=-8m\mathrm{Ric}_{nn}$. The first contributes the scalar Hessian with the minus sign in $E_{nn}=F\mathrm{Ric}_{nn}-\nabla_n\nabla_n f$ (Hessian contraction). For $b=2\eta(x,n)\ne0$ normalizing to $b=1$ gives $d\ell=dq/p^2$, $k=p^2 n$ and $T=p^2N$, not $N$ or $\kappa$. Reversal does not change the sign. $q$ and $\ell$ have units length squared, $k$ inverse length, $T,\kappa$ inverse fourth power. Where $G_{kk}<0$ and $T\ge0$, $T^Q_{kk}\le G_{kk}<0$; this is one contraction, not a tensor norm (S01d). More explicitly, writing $l_a=\partial_a\log p$, the two derivative terms of the connection contract to $2\partial_a l_b+\eta_{ab}\partial^i l_i$ and the products to $2(l_a l_b-\eta_{ab}l^i l_i)$. Substitution gives (1) for the trace without diagonalizing. The null Hessian uses $b^2(f''+2p_1 f'/p)$, which accounts for the differentiated $p^2$ in (9).

- Only an unbroken, two-sided divergent variable chord gives (2) on the line. Only **after** rigidity is its argument onto. A common profile then fixes the entire chart, not its image or topology. Removing an off-line point permits an incomplete, extendible flat chart. A past-sheet bump at $-2<q<-1$ misses the line $(t,t-1,0,0)$, which sees those arguments only at positive $t$; some negative second derivative defeats the global zero-coefficient sign. A proper open subset is not a proper-map claim. Straight null segments have no chart timelike shortcuts by conformality; this alone says nothing about arbitrary extensions.
- Inversion maps the one-ended flat examples into Minkowski; the omitted finite end is not a continuation of the given jets. Minkowski is geodesically complete. On the entire sine or bump example $V/p^2$ has derivative $-2g(V,V)(p_1/p)x$ in affine time; the bounded coefficients give at most linear growth, all-geodesic completeness and therefore no connected same-dimensional proper $C^2$ extension. The sine changes residual sign. These examples have $f=F=1$ and zero weighted costs; zero coefficients make the extra tests vacuous, not evidence of slow curvature.
- De Sitter: $b=0$ lines through zero are complete but impose no sign test on $N$. The primitive $-4L^2/p$ is finite at both ends of $0<q<L^2$, divergent only at the lower end of the maximal chord. The embedding has last coordinate $>-L$; the full hyperboloid is complete by the linear ambient geodesic equation. Any finite projected great-circle arc on its full cylinder has length $<\pi$, below the antipodal cut; no timelike shortcut. The signs persist on extension. This is not the A01 hemisphere problem. Amplitudes $(1/4,1/16,1/16)$ and constant $(f,F)=(11/12,7/8)$ still do not supply the chord.
- The polynomial point in §3.3 has $R=u=v=0$, not zero Ricci. $N=30,\kappa=-2$ and $R_q=-72$; §7 checks the residual. On the closed $10^{-3}$ slab the elementary bounds give amplitudes $<(.073,.025,.025)$ and $N/p>29$; by continuity any positive spectral cut can be met on a thinner slab. The two artificial variable ends are finite. On the full positive component $N/p\to 2(q_--1)<0$ at the simple negative root (infinite affine end); $R\sim-4q^5$ at the finite-affine upper exit. Constant-argument lines are complete. Thus this achronal-chord domain is null incomplete but admits no regular $C^2$ exit. Indeed short successive null flows in four independent directions have invertible endpoint differential at zero durations, so a connected proper extension would yield a finite broken null path with a first regular exit. The same test gives inextendibility for the null-complete examples. No claim about lower regularity.
- On either product, $Q=wL^2\exp(w\ell/L^2)$, so zero and infinity in $|q|$ are both infinite-affine ends. Separation gives complete geodesics of the line and full hyperquadric factors. The chart is already inextendible in the above sense, with achronal null chords. $\kappa=-1/(2L^4)$ on variable chords integrates to $-\infty$, not an $L^1$ witness; constant-argument contractions vanish. A change of clock by a nonzero affine scale does not fix integrability.

## 3. Couplings, observers and matter

**R2, R3, A08e-P2, R17v4P1 and R17v4E4 (.20–24).** The observer repair works. In the positive product use $L^{-1}\partial_{t_{\rm dS}}$; the angular pair is only local. The global mixed spatial legs have Gram matrix $n_i n_j+(\delta_{ij}-n_i n_j)$ for sphere normal $n$. In the negative product use the unit time leg. Spatial rotations preserve the component norm. For an independent boost test let $P$ be the metric projected onto the curved three-factor in an orthonormal frame boosted with rapidity $\chi$ between the radial and time/space directions. Its Euclidean singular values are $1,1,0,\cosh(2\chi)$ (the affected rank-one block is the outer product of a boosted unit leg). Since the curvature components are $wK(P_{ac}P_{bd}-P_{ad}P_{bc})$, the squared unsigned sum is
$$
 2K^2[(\operatorname{tr}P^2)^2-\operatorname{tr}P^4]=K^2[4+8\cosh^2(2\chi)].
$$
Thus the adapted value is minimal, not boost invariant. Equivalently the signed contraction bounds the unsigned square from below. In the conformal Cartesian frame fixed-$q$ whole orbits give unbounded $x_0^2$ in $\mathrm{Ric}_{00}=-u+8pp_2x_0^2$. At positive $D_*$ uniform component control there forces $p_2=0$; a nonconstant affine profile cannot give two divergent ends. This needs orbit coverage and the specified observer, not just a chord.

De Sitter and products have zero covariant derivatives, infinite variation lengths for nonzero curvature, and component costs $\sqrt{24}/48$ and $3\sqrt{12}/8$ at the stated tunings. Neither meets a simultaneous $10^{-2}$ ceiling there. At fixed coefficients, decreasing $K$ lets de Sitter pass both small tests but never supplies the missing chord. At a nonvertex polynomial cone point $dR=-144x_a dx^a$, so the relative length $|R|/\|dR\|$ is zero; the first derivative already fails regardless of how narrow the cut is. The Hessian is $-144g+384J$. At positive $D_*$ the undivided first test along compact paths gives Grönwall propagation of a scalar zero. This is restrictive even apart from nilpotent curvature. The whole polynomial slab fails uniform Cartesian component control as well. No general derivative-controlled spacetime theorem follows.

§7 gives exact closed slab minima for $f,F$ (open infima). On $q<0$ both derivatives are positive termwise; on $[0,10^{-3}]$ subtracting the absolute negative derivative terms leaves $>23$. Since $q_-<-11/10$, the Bernstein bounds on $[0,3]$ and positive shifted coefficients at 3 put the full-component infima at the omitted root, $1-16m(q_-),1-24m(q_-)$, both negative. No sampling argument is needed.

**Product optimizations.** $T=F\kappa$, so the global residual NEC requires $w(\alpha+\beta)\ge L^2/2$. Minimizing $\max(6|\alpha|,2|\beta|)/L^2$ gives $3/4$ at $wL^2(1,3)/8$, with $(f,F)=(3/4,0)$. For $\beta>0,w=1$ at fixed $r_c>-1$, saturate $L^2=2\beta(1+r_c)$ to obtain $\max(3|r_c|,1)/(1+r_c)$; there is no such solution at $r_c\le-1$. Minimizing **component** cost gives $D_*\ge L^2/4$ with equality at $\alpha=\beta=wL^2/4$, spectral cost $3/2$, component cost $\sqrt{12}/4$, $(f,F)=(1/2,0)$. The products fail even a very weak “small” simultaneous test. At $w=-1$, $\beta>0$, changing $\alpha$ to $-L^2/2-\beta$ keeps the tuned sum, now $f=-2\beta/L^2,F=0$ and scalar amplitude $3+6\beta/L^2$. This is not the excluded negative field pair.

**Field conversion.** In light-speed-one units multiplying physical stress by $8\pi G_{\rm N}$ gives curvature units and $\ell_P^2=G_{\rm N}\hbar$. Traces of the bare tensors are $-6\Box R$ and $R^2/3-\mathrm{Ric}^2=\mathcal E_4/2$. Matching [1]–[3] gives, in units $\ell_P^2/(360\pi)$, the pair $(n_s+3n_M-18n_v,n_s+11n_M/2+62n_v)$ or replace $-18$ by $+12$, with $n_M=2n_D$. Nonempty conformal lists give $\beta>0$. A Lorentzian source term $+\hbar\zeta\int\sqrt{-g}R^2$ adds $+2\hbar\zeta H^{(1)}$ before conversion, so $\Delta\alpha/\ell_P^2=-96\pi\zeta$ and $\Delta\beta=0$. No additional metric term is included. These statements concern local terms, not massive-field stress or a prescribed Hadamard state.

One scalar permits $|R|\ell_P^2\le1080\pi/11$ by the original scalar test alone, $2700\pi/13$ at the new cutoff. De Sitter then has $L^2/\ell_P^2=2/(15\pi)$, $R\ell_P^2=90\pi$ at the stated tuning. The positive product field choices $(n_s,n_M,n_v)=(58,0,1),(13,0,1)$ give weight pairs $(40,120),(25,75)$ respectively, $L^2/\ell_P^2=8/(9\pi),5/(9\pi)$ and $R\ell_P^2=27\pi/4,54\pi/5$. At equal coefficients one scalar gives $1/(90\pi)$ for $L^2/\ell_P^2$ and $540\pi$ for $R\ell_P^2$. Replication lowers Planck curvature inversely with multiplicity but leaves the tuned spectral and frame costs fixed. At fixed counts the radius squared instead collapses with $\hbar$; neither procedure establishes perturbative control.

**Independent split stress test, outside v5.** A conserved traceless radial addition $C_s p^4 q^{-3}(J/p^2-qg/4)$ has on either product the mixed radial-first entries $C_s K^2(3,-1,-1,-1)/4$ and null projection $w C_s/(4L^6)$. It therefore replaces $\alpha+\beta$ in the total model by $\alpha+\beta-C_s/4$. Setting $C_s=4(\alpha+\beta)-2wL^2$ algebraically restores the tuned residual for arbitrarily small fixed-coefficient spectral and adapted component costs as $L$ grows, with parallel curvature. This is a **different model**, not an evasion of (1), not a finite average, and not evidence that any state supplies this constant. It explains why the split must be explicit. On domains including a smooth nonvertex cone the same free term diverges unless the adjacent integration constants vanish. No analogous regularity premise holds on these products.

## 4. Energy conditions and realization

**R5.** Order NEC/WEC/DEC/SEC, Y true everywhere in the stated case, N at least one failure, ? insufficient information. The point and slab rows do not assert the signs throughout the polynomial extension.

| Case | $G$ | $T^Q$ | $E$ |
|---|---|---|---|
| Only all-null residual sign known | ???? | ???? | Y??? |
| Constant, inverted flat charts, flat completion | YYYY | YYYY | YYYY |
| Sine and sheet bump at zero coefficients | NNNN | YYYY | NNNN |
| Stated de Sitter chart or complete extension | YYYN | YYYN | YYYN |
| Nilpotent nonvertex point and sufficiently thin slab | NNNN | NNNN | YNNY |
| Whole positive polynomial component | NNNN | NNNN | NNNN |
| Negative product, tuned or same summed coefficient | NNNN | NNNN | YNNY |
| Positive product, tuned or same summed coefficient | NNNN | NNNN | YYYN |
| Unspecified quantum state or unspecified matter sector | ???? | ???? | ???? |

A negative null projection rules out the other tests by the timelike limit. A pure term $-\rho g$ with $\rho>0$ passes all but SEC; reversing the sign leaves NEC and SEC. This handles the three de Sitter terms and $E=-3wKg/2$ on tuned products. Radial-first $H^{(1)}/6=H^{(3)}=K^2\operatorname{diag}(3,-1,-1,-1)$ is **bare** Y Y N Y at $w=+1$ (density 1, pressures $3,-1,-1$ in units $K^2$), NNNN at $w=-1$. At both original tunings each weighted piece fails all four, as does the sum. For the negative-product positive-$\beta$ shift the first still fails all four, the third has $(\rho;P_i)=\beta K^2(3;1,1,1)$ and passes all four. Bare de Sitter tensors are zero and $3K^2g$ respectively (YYYY, YNNY); zero coefficients give zero weighted tensors, irrespective of bare signs.

At the cone $G=-8J,T^Q=-144g-128J,E=144g+120J$. Timelike boosts suppress $J$ arbitrarily in the density test; trace reversal gives a positive timelike contraction. The bare first is $864g+768J$ (YNNY), the bare third zero (YYYY). On a sufficiently thin slab $E=A_Eg+4NJ/p^2$, $N>0$ and $-A_E-2qN<0$ by continuity, proving SEC; the cone defeats WEC and DEC. $H^{(3)}_{nn}=-8m\mathrm{Ric}_{nn}$ changes sign across zero. At $q=2$, $m=0,N/p=-190/9$ and $\kappa>0$ force negative first-tensor contraction somewhere on the full extension. None of this realizes a quantum source.

Conservation plus $\phi'=\sqrt N/p$ gives $|d\phi|^2=4qN$ and single-valued $\mathcal V=-A_E-2qN$ on the field image. The canonical scalar tensor is exactly $E$ on the strict slab and obeys its field equation by divergence off the vertex and continuity at the vertex. This local construction fails for $N<0$; it does not specify boundary data or a state for $T^Q$. A signed vacuum term could supply the pure metric residuals. Otherwise retain “residual,” not “classical matter.” A mere sign along one direction need not even imply all-null NEC for a general unknown tensor.

**Bare versus weighted follow-through (.24).** At zero coefficients even bare failures contribute nothing. For the sine, at $q=\pi/2$, $R=-72q$, $R_{qq}=p_1=0$ and $\kappa<0$ give $H^{(1)}_{kk}=2(\ddot R-R\kappa)<0$; just above that point $m<0$, $\kappa<0$ give $H^{(3)}_{kk}<0$. On the past-sheet bump there are rising points with $p_1,p_2>0$ and hence $m>0$ and negative third contraction. If the first were nonnegative, $\ddot R-\kappa R\ge0$ with zero initial data at the left support edge would give $R\ge0$ locally: divide by a local positive solution $h$ of $\ddot h=\kappa h$ starting at one, so $(h^2(R/h)^{\displaystyle\cdot})^{\displaystyle\cdot}\ge0$. But $[q^2(1/p)']'=-qR/(24p^3)\ge0$ forces $p\le1$ there, impossible at the start of a nonnegative nontrivial bump. Thus each bare tensor fails all four globally in these examples. On the thin slab the bare first has the same local YNNY reasoning as at the cone, the third fails all four globally; weighting by the stated negative factors makes both NNNN there. On the full polynomial component the same weighted failures remain, and both bare tensors fail all four. Neither bare calculation is a state assignment.

## 5. Separate auxiliary evidence, not in v5

**R17v4E3 · .10b–c and .29/.29a.** Put $r_q=\log(q/q_{\rm ref})$, $Z_c=\cos^2(r_q/\sqrt8)$, $|r_q|<\pi\sqrt2$, $p^2=2\mu qZ_c/3$. Then $w_q=1/2-\tan(r_q/\sqrt8)/\sqrt8$; $b_q=2Z_c/3$ at Ricci ceiling $|\beta|\mu$, so the barrier is saturated. The slopes $\sqrt{3/8}$ and $3/4$ attain the expansion and $4b_qw_q^2$ bounds respectively, **not** sharpness of the clipped rigidity threshold. Both finite argument boundaries are genuine divergent affine ends: $d\ell=3\,dr_q/(2\mu Z_c)$, so $\ell=3\sqrt2\tan(r_q/\sqrt8)/\mu$ up to translation. Chords are achronal. In proper radius $x$, $Z_c=\mathrm{sech}^2(\sqrt{\mu/3}\,x)$ and the de Sitter warp is $\sqrt{3/(2\mu Z_c)}$. The positive lower radius bounds inverse-square slice speed and radial speed via the conserved signed slice norm; the slices and radial line are complete, so the full geodesics exist globally. The null-chain test excludes regular extension. In the conformal strip $dr_q^2/4+ds^2_{\mathrm{dS}_3}$, two events at $r_q=0$ and fixed angles separated by more than $\pi\sqrt2$ in slice time enclose diamond points arbitrarily close to the missing timelike edge. The diamond is not compact. This is not a globally hyperbolic chart; it retracts to $S^2$. State dynamics and admissible data at both timelike edges are **unknown**; no horizon where a radius vanishes forces the integration constant to zero.

From the warp, $u/\mu=2Z_c-1,v/\mu=-1,R/\mu=6Z_c-4$; the mixed Hessian of $R$ divided by $\mu^2$ has radial and tangential entries $8Z_c-12Z_c^2,-4Z_c(1-Z_c)$ by differentiating twice and using the logarithmic warp derivative. A model addition as in §3 gives mixed entries $\mu S_c Z_c^2(3,-1,-1,-1)/9$. Contracting (8) yields, with $D_0=1+2(B_{\rm th}-A_c)/3$, $D_1=2A_c/3-2B_{\rm th}+2S_c/9$,
$$
 E_{\rm rad}/\mu=1+B_{\rm th}/3-3D_0Z_c-3D_1Z_c^2/2,\quad
 (E_{\rm rad}-E_{\rm tan})/\mu=-2Z_c(D_0+D_1Z_c).
$$
Since $\kappa=-\mu^2 Z_c^2/3$, the crossing ratio is $D_0+D_1Z_c$. The log-radius integrals of $Z_c,Z_c^2$ are $\pi\sqrt2,3\pi\sqrt2/4$. Thus $I_G=-\pi\mu/\sqrt2$, $I_E/I_G=1-(A_c+5B_{\rm th}-S_c)/6$. Slice rays have zero null projection. The global NEC requires both endpoints of the linear ratio to be nonpositive, exactly $A_c\ge B_{\rm th}+3/2$ and $B_{\rm th}\ge3/4+S_c/6$. The finite average does not imply the pointwise sign. For example $A_c=B_{\rm th}=1/4,S_c=-5$ gives positive $I_E$ yet fails near the ends. Here, at $A_c=0,B_{\rm th}>0,S_c=0$, and at $(9/4,3/4,1)$ each of $G$, the summed model and $E$ fails all four globally (test the ends and center separately).

For $B_{\rm th}>0$ in the NEC region $E_{\rm rad}$ is nondecreasing in $Z_c$ and $E_{\rm rad}+E_{\rm tan}=\mu(2+2B_{\rm th}/3-4D_0Z_c-D_1Z_c^2)>0$; near zero the density $-E_{\rm tan}$ is negative. Thus $E$ is YNNY, and both $G$ and the model are NNNN. The traceless addition alone has YYNY for $S_c>0$, NNNN for $S_c<0$, YYYY for zero. The spectral cost is $\max(4|A_c|,|B_{\rm th}|)$ (supremum). With no addition the minimum is 9 at $(9/4,3/4)$, $E=5\mu g/4$, $\min f=-1/2,\min F=-3/2$. With the addition the infimum is 6, not attained for $B_{\rm th}>0$: take $A_c=B_{\rm th}+3/2,S_c=6B_{\rm th}-9/2$ and $B_{\rm th}\downarrow0$. On this branch $\min f=1-2A_c/3,\min F=1-2A_c/3-4B_{\rm th}/3$. The curvature varies on scale $\sqrt{3/\mu}$, with $|\partial_xR|=8\mu^{3/2}/3$ at the scalar zero. The simultaneous test fails. A signed vacuum residual is possible at saturation, not a construction of the model. Unshifted free lists have $A_c\le B_{\rm th}$. With $n$ conformal scalars the no-addition tuning needs $\mu\ell_P^2=270\pi/n$ and the extra $\Delta\alpha=2\beta$, i.e. $\zeta=-n/(17280\pi^2)$. This checks the proposed physics use as a high-amplitude boundary example only. In an adapted observer frame, the three slice sectional curvatures are $(1-a_x^2)/a^2=\mu(Z_c-1/3)$ and the three radial ones are $-a_{xx}/a=-\mu/3$, with $a$ the warp radius. Thus $\|\mathrm{Riem}\|^2=12\mu^2[(Z_c-1/3)^2+1/9]$ and the maximum is $20\mu^2/3$ for the squared norm, at the center. This alone gives component cost $(9/4)\sqrt{20/3}$ at the no-addition tuning, independently of the derivative obstruction.

**.25–27.** I obtain the stated support test, including the sign dependence. For fixed $z_c$, clip $[z_c-3,z_c+3]$ by $|r_cD_c|\le1$. In maximizing $(4/3+2r_c)D_c-10z_c/3$, the lower endpoint never decreases and the upper endpoint can rise from $z_c=-1$ only if $|r_c|<1/2$, then too slowly to offset the loss. At $r_c=-2/3$ the coefficient of $D_c$ drops out. My exact support values at $(-9/31,0,6/31,1/2,1,3/2,2)$ are $(150/31,6,210/31,8,20/3,56/9,6)$, giving respective capped ceilings $(1,1,31/35,3/4,9/10,27/28,1)$. This is a relaxation, not optimality; the two vector ratios are scheme-specific.

The independent derivative of $\Phi=-HW$ in $q$ is $HN+(6f-24\beta m+8\beta X)U^2$, agreeing with the support test. To check the proposed proof take a positive future flux lower bound $a_0$ (reflection also negates $\alpha,\beta$, not an invariance of a fixed positive field list). Bounded $U$ up to a finite end, even at zero by the outer estimate, forces $H\to0$ there; then $\dot f\le(2f-8\beta m)U-a_0/H$ contradicts its floor. At $+\infty$ **assume** $H/q\to0$, giving $U\to0$. In (7d) with $d=8/3,\nu=1$, both correction magnitudes are bounded by $4/3+o(1)$ for $c\le1$, so the limiting determinant lower bound is $2/9$. The future reciprocal argument yields $W_d/f\ge0$, whence $0<a_0\le d\beta qU^3$. For $\beta<0$ integrating $H'=2U$ violates positivity. For $\beta>0$ it makes $H$ unbounded and $\dot{\log f}\ge U/2=\dot{\log H}/4$ eventually, also impossible. With zero flux, $U\ne0$ on an interval would require support equality and $z_c=-1$; $r_c=-2/3$ cannot saturate at $c\le1$. Thus $m,X$ are constant. $X=0$ gives $y_c=z_c=-1$ and support at most zero by the scalar bound; otherwise $m'=0$ forces $p_1=p/(2q)$ away from zero and then $v=0$, impossible. Zero-ceiling and zero-$\beta$ cases use the affine or uncorrected arguments. This supports the **conditional** inclusive $3/4$ claim; the product has $H/|q|=K$, not zero. Neither a general endpoint nor a revision of the strict flux receipt follows.

**.28.** Without the rate premise, $24m=R-2v$ gives $M=(2+1/k_0)/24$ for $|\alpha|\ge k_0|\beta|$, $k_0\ge1$. The half-slope hit has $b_q\le4M$, so above half use denominator $12(w_q-1/2)^2+1/(4M)$; below it $2M$ suffices. The three negative discriminants and positive corner determinants in §7 support the sufficient cutoffs $9/13,3/4,9/11$ at $k_0=1,3/2,3$ respectively, with $d=8/3,\nu=5/2$. This tests both signs, not just the positive scalar. A failed larger box is not a solution. The $1/3$ product ratio is outside every row. No transfer to the flat-Friedmann result or to any receipt. For the two unshifted conformal lists, $|\alpha|\le\beta$ term by term with equality for nonempty lists only for scalars alone. Thus only the first row applies without a finite shift, and only at that pure-scalar ratio.

## 6. Literature and public proof audit

**Primary texts opened.** Locations and conventions below refer to the actual linked texts, not abstracts. R17b, A08e-P3/P4, R17v3C2/L1 and S11b are supported in this narrow comparison; no priority conclusion.

1. [Grisa–Pujolàs](https://arxiv.org/pdf/0712.2786v3), (2.2)–(2.4), (3.2)–(3.10), especially conservation after (3.3), horizon discussion pp. 9–10 and the finite-term paragraph after (3.9): spatial warp, inverse fourth power, Majorana counts, negative Euler trace and $-18$ vector. Their regular zero-radius horizon argument does not select boundary data on the throat. Their (3.10) uses zero box coefficient.
2. [Gao–Anderson–Link](https://arxiv.org/pdf/2308.11040), (2.13a,b), (4.1)–(4.3b): minus functional derivative, same first and opposite third tensor; their plus third coefficient yields our minus. Spin-half weights 6,11 versus Majorana 3,11/2. Their homogeneous conformal vacuum plus radiation discussion is not a theorem for these domains.
3. [Hawking–Hertog–Reall](https://arxiv.org/pdf/hep-th/0010232), (2.3)–(2.10), (2.12)–(2.18), (2.27)–(2.28): Dirac count, zeta/point splitting $-18$ versus dimensional $+12$, Euclidean finite term, radiation integration constant and equatorial continuation to closed cosh de Sitter. Edition caveat: on p. 8 the displayed (2.14) has $3b/b'$ multiplying $p+\rho$, whereas (2.13) and (2.15) together give $3b'/b$ on ordinary intervals. Use (2.15) for the conservation combination and (2.28) for the continuation; neither the printed factor in (2.14) nor a Lorentzian action sign inferred from Euclidean (2.9) is needed.
4. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98), §2 (1)–(3): opposite signature and argument, minimal scalar further tied to the logarithm of their conformal factor. Shared symmetry, not the compensated jet inequality.
5. [Folkestad–Hernández-Cuenca](https://arxiv.org/pdf/2106.09037v1), §4 Lemmas 1–2, (4.1)–(4.2): complete background affine line in zero null curvature, constant factor or reciprocal decay under convergence; bounded inverse transfers completeness forward and bounded factor backward. A complete rescaled chord alone is different.
6. [Jacobson–Kang–Myers](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (24)–(27): horizon area expansion plus derivative of the logarithmic entropy multiplier. Use $2\theta$ for their expansion and $f$ for their positive multiplier when $\beta=0$; no event horizon required here.
7. [Woolgar–Wylie](https://arxiv.org/pdf/1707.09058v2), (1.1), Definitions 1.2–1.3, Theorem 1.6(i) and next paragraph, (4.7), §5 proof after Lemma 5.2: at dimension five $\varphi=-\log f$ gives $(T+8\beta m\kappa)/f$, not the corrected expansion. The printed extra proviso omits finite five; the proof uses completeness after conformal change. The measure $f\,d\ell$ is complete on the given chord, not necessarily globally. Neither global null completeness nor global NCD follows from one chord; decline splitting.
8. [Nakayama](https://arxiv.org/pdf/1211.4628v1), (2), (11)–(13) and adjoining counterterm discussion, (16)–(18): spacelike warp, derivative anomaly set to zero and non-anomalous sign. No claim about (15) or equivalence to (8).
9. [Parker–Simon](https://arxiv.org/pdf/gr-qc/9211002v1), §3.1 (3.5)–(3.11), explicitly after (3.8): radiation and cosmological term, first-order substitution dividing by nonzero scale-factor velocity. Not an exact inequality across a bounce. No reliance on (2.3)–(2.6) or (3.12)–(3.14); journal corrections not checked.
10. [Santos et al.](https://arxiv.org/pdf/0708.0411), (3),(5)–(9) and positivity qualification below (9): opposite fluid signature, positive action derivative, Hessian contribution distinguished from matter. Not their perfect-fluid test on this non-Friedmann domain.
11. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 end §V and §VI: quantum origin alone does not impose constraints, small perturbative corrections motivate them; vacuum statement expressly qualified for matter. Scan SHA-256 `5618b4f41f52751c7be23c6e5fb32bb80d506f89de0505b7c972f0bf1f0ab65a`.
12. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954, 1957–58 (6)–(9),(30)–(38), scan `c57d14a515a038219b0a60611795dfa8e028d5ce5420760ef5034be2e453ea4e`. I read (9),(30)–(38) from page images. The third bracket in (9) is the square of the classical Friedmann combination, hence $\Lambda^2/9$ at leading order; the other bracket vanishes on the expanding/contracting classical de Sitter branch. Thus (35)–(38) give $\Lambda(1-\gamma_S\Lambda/3)$, cosh, not literal cos in (31). No general action dictionary or identification with $\beta$. S11b.2 edition limit: isolating the $\alpha_S+\beta_S$ sector, the $k^2/a^4$ term has coefficient $-6(\alpha_S+\beta_S)$ **in (9)**.
13. **S11a open.** [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [Starobinsky](https://www.sciencedirect.com/science/article/pii/037026938090670X): my direct requests returned 403. [Alternate Starobinsky](https://www.researchgate.net/publication/222625284_A_New_Type_of_Isotropic_Cosmological_Models_Without_Singularity) also inaccessible; [INSPIRE](https://inspirehep.net/literature/157549) and [Anderson metadata](https://inspirehep.net/literature/195125) do not substitute for the equations. Unchecked.

**R1 / S12b.** I retrieved all 27 public files under the three [pinned project directories](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs) and compared bytes to this checkout; no mismatches. I also checked both checksum lists, receipt status, mode, target pair and exit zero for all eleven records. The observed run-start order is plane on Dec 11 UTC, jet then flux on Dec 12. P denotes paranoid, others plain; submission IDs are historical attributions, not receipt numbers.

| Project / reported submission → recorded runs | Challenge then Main SHA-256 |
|---|---|
| [Plane](../proofs/anec-small-plane/receipts.json) 132 → 88,95P | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5` / `e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| [Jet](../proofs/anec-small-lorentz/receipts.json) 183 → 144,145P | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5` / `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| [Flux](../proofs/anec-small-lorentz-rigid/receipts.json) 254 → 223,224,225,227,230,232,245P | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497` / `8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

Lean `leanprover/lean4:v4.35.0`, one Challenge → Main target each, Nanoda true, only `Classical.choice`, `Quot.sound`, `propext`. Same nine full revisions in the [manifests](../proofs/anec-small-lorentz/lake-manifest.json); Mathlib input tag `v4.35.0`, resolved/Lake/export `56a005855ea17e0b0958f73ec801ae140b0a1679`. Other resolved prefixes: plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.

I compared [jet Challenge](../proofs/anec-small-lorentz/Challenge.lean) 9–18 to (1), 36–56 verbatim to [Main](../proofs/anec-small-lorentz/src/Main.lean) 215–235. The universal quantifiers, positive profile, five pointwise derivatives, absolute tests, sign, joint conclusion and literal three-part second conjunct match. Main 238–334 uses $p^2\,\mathrm{dfL}$, $4m$ and the primitive of **one**; 335–340 gives the witness. Challenge's `sorry` is specification only. Plane Main 11–181 equals jet 22–192, so credit shared kernel reuse. The [flat companion](flat-frw-rigidity.md) `4b1eb3f2…` (1),(7)–(9) uses a Hubble cubic, the same coefficient in both corrected terms, unlike $h-e=-8\beta X/f$ here. Its $9/11$ and separate nonnegative-$\beta$ test are not jet results. [Flux Challenge](../proofs/anec-small-lorentz-rigid/Challenge.lean) 12–23 equals Main 80–91: bounded full-axis profile, bounded corrections and product derivative, both inverse-square tails and **strictly positive** coercivity. The application in §4 uses $q$, not $\ell$; $P^2N-\Phi_r$ has coefficient $-6+2\alpha R+\beta(4u-2v)$ multiplying $P^2P_r^2$. Hence the strict sufficient cutoff and the additional assumptions, not a formal equality case.

I recovered the hashes of [v1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/6d93a11/research/papers/lorentz-jet-rigidity.md) `02ceaf87…` and [v2](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/lorentz-jet-rigidity.md) `bcb61a88…`. Historical record: reports 1–3 on v1, no retroactive v2 pair, 4–5 on `7184aa9e…`, 6–7 on `65729156…`, then this v5. [Small6 §0](../anec/round2/small6.md) `b34b73fd…` assumes a whole inverse image, [H9](../anec/round2/audit-G.md#L98) `9f51da97…` (first 101 lines `88931b2a…`) separates hand bridge and kernel, [Small16 §9.3](../anec/round2/small16.md#L224) `8341f24f…` uses the gradient square, not the residual polynomial. These are corroborating records, not proof inputs. Public files do not authenticate raw historical runs, checker binaries, cached dependencies, pre-backfill history or within-revision order. Those runs are **internal-only, not replayable as run** from this evidence. No independent clean replay, Lean run or verification of historical runtime warnings here.

## 7. Independently executed calculation

Python 3 standard library; command `python3 -` with the complete block below on stdin. Executed in an isolated eval namespace. I constructed the connection from the logarithmic gradient and differentiated it, then used the scalar trace derivatives and full mixed tensors including metric terms. Three exact jet evaluations (nonvertex, spacelike, timelike) are checks, not symbolic proofs or global bounds. The coefficient controls and finite vertex tests are exhaustive for their indicated polynomial bases and polytopes. The throat entries test the shifted quadratic at three arguments, including the limiting zero; endpoint inequalities in §5 give the global conclusions. Not a Lean certificate.

```python
from fractions import Fraction as Q
from itertools import product, combinations
from math import comb
I=range(4); s=(-1,1,1,1)
def tensor(x,j,a,b):
    p,d,r,h,t=map(Q,j); a,b=Q(a),Q(b)
    y=[s[i]*x[i] for i in I]; q=sum(x[i]*y[i] for i in I)
    def C(k,i,l,w):
        return s[i]*(i==l)*s[k]*w[k]-(k==i)*w[l]-(k==l)*w[i]
    w=[2*v*d/p for v in y]
    dw=[[2*s[i]*(i==l)*d/p+4*y[i]*y[l]*(r/p-(d/p)**2) for l in I] for i in I]
    def mat(fn): return [[fn(i,l) for l in I] for i in I]
    def tr(A):return sum(A[i][i] for i in I)
    Rm=mat(lambda i,l:s[i]*p*p*sum(C(k,i,l,dw[k])-C(k,i,k,dw[l])+
        sum(C(k,k,e,w)*C(e,i,l,w)-C(k,l,e,w)*C(e,i,k,w) for e in I) for k in I))
    R=tr(Rm); m=p*d-q*d*d; X=q*p*r
    assert R==48*m+24*X
    R1=24*(3*(p-q*d)*r+q*p*h)
    R2=24*(-3*q*r*r+(4*p-2*q*d)*h+q*p*t)
    S=mat(lambda i,l:s[i]*p*p*(4*R2*y[i]*y[l]+2*R1*(s[i]*(i==l)-sum(C(k,i,l,w)*y[k] for k in I))))
    RR=mat(lambda i,l:sum(Rm[i][e]*Rm[e][l] for e in I))
    def row(i,l):
        A=2*S[i][l]-2*R*Rm[i][l]+(i==l)*(R**2/2-2*tr(S))
        B=RR[i][l]-2*R*Rm[i][l]/3+(i==l)*(R**2/4-tr(RR)/2)
        return Rm[i][l]-(i==l)*R/2+a*A/6+b*B
    E=mat(row); N=8*a*q*p**3*t+32*a*p**3*h+p*(2+16*(a-b)*m-40*a*X)*r
    A=tr(E)/4-q*N
    assert E==mat(lambda i,l:A*(i==l)+4*N*x[i]*y[l])
    return R,N,A,E[0][1]
for data in [((1,1,0,0),(1,0,-1,1,0),1,1),((2,3,1,0),(2,1,-2,3,-1),-1,2),
             ((3,1,0,0),(1,2,1,3,4),1,-1)]:print(*tensor(*data))
for a in [[1,24,-16,4,-4,Q(4,3)],[1,32,-20,8,Q(-26,3),Q(8,3)]]:
    val=lambda x:sum(t*x**j for j,t in enumerate(a))
    print(val(-Q(1,1000)),min(sum(a[j]*3**j*Q(comb(i,j),comb(5,j)) for j in range(i+1)) for i in range(6)),val(-Q(11,10)))
    assert all(sum(a[j]*comb(j,i)*3**(j-i) for j in range(i,6))>0 for i in range(6))
def det(E,H,n):return n*(2-H)-(n*(2-E)-2)**2/4
# Boundary lines in the unit square after fixing lowest or highest t.
vals=[]
for Y,Z in [*product((-1,1),repeat=2),(1,-Q(3,5)),(Q(13,15),-1)]:
    for B in (-Q(5,7),Q(5,7)):
        m=B*(3*Y-Z)/24; X=B*(Z-Y)/8
        t=B*max(-Q(371,1000),Q(3*Y-Z,48)-Q(223,500))
        vals.append(det(5*m-3*t,5*m+X-6*t,Q(12,5)))
print(len(vals),min(vals))
for M,J,B in [(Q(1,8),Q(287,1000),Q(9,10)),(Q(1,9),Q(13,50),1),(Q(7,72),Q(23,100),Q(9,8))]:
    print((12*J+1)**2-48*J*(3*J+J/(4*M)),min(det(8*B*(2*i*M+j*J)/3,16*B*(i*M+j*J)/3,Q(5,2)) for i,j in product((-1,1),repeat=2)))
# mu=1, de Sitter-sliced warp: radial,tangential; degree at most 2.
for A,B,S in [(Q(9,4),Q(3,4),1),(Q(7,4),Q(1,4),-3),(Q(1,4),Q(1,4),-5)]:
    for z in map(Q,(0,Q(1,3),1)):
        v,u=-1,2*z-1; R=v+3*u; j,h=8*z-12*z*z,-4*z*(1-z)
        def e(l,r,c):
            H1=2*r-2*(j+3*h)+R*R/2-2*R*l
            H3=l*l-2*R*l/3-(v*v+3*u*u)/2+R*R/4
            return l-R/2+A*H1/6+B*H3-c*S*z*z/9
        D=1+2*(B-A)/3; Dp=2*A/3-2*B+Q(2*S,9)
        er,et=e(v,j,3),e(u,h,-1)
        assert er==1+B/3-3*D*z-3*Dp*z*z/2 and er-et==-2*z*(D+Dp*z)
    print(er,et,1-(A+5*B-S)/6)
```

Observed output, in order: $(R,N,A_E,E^0{}_1)$; two slab/control triples; vertex count and minimum; three discriminant/minimum pairs; three center radial/tangential entries and average ratios.

```text
0 30 144 120
-768 2680 -83472 64320
1440 1250 -35624 15000
731987996996999/750000000000000 -247/5 -4356581/75000
362992496996749/375000000000000 -421/5 -2150789/25000
12 29279/12250000
-607/31250 43679/1000000
-38/625 2939/72900
-41/4375 1199/14400
11/12 49/36 1/6
13/12 13/12 0
1/4 -23/36 -1/12
```

**Disposition.** R7/S10a, S10.2: keep one shared comparison, not a separate pipeline claim. R9/S10c,d and S10.3,7,10: no warp-drive inference, no field-equation or state claim, separate P05. S10.1,4–6,8–9 map respectively to §§3,6, this review requirement, §3, §1 and §6. R10–16, R18–19 and S01–05/S08 sibling-specific obligations are not disposed of for those papers by this check. R1/S12b remain open for independent pinned replay and missing historical evidence. S12a is satisfied here only for the physics role; require a separate correctness report on the same digest. S11a remains open; S11b is limited to the cited editions and steps. **R8 / S12c: a human specialist in QFT on curved spacetime must review the actual final text before submission.**
