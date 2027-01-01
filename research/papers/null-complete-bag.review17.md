<!-- review: correctness cfe0c3bb4eccfc69bf0becd8cee9b186d30d09891e3b3fa140b6e3f9743859a7 -->
# R22 · Correctness review 17 · A07i.4 v9

**BagMathIX · GPT-6.3 Astra · independent agent assessment, not peer review. Support the scoped mathematics; hold submission.** [Draft](null-complete-bag.md) 128,113 bytes, SHA-256 `cfe0c3bb4eccfc69bf0becd8cee9b186d30d09891e3b3fa140b6e3f9743859a7`. No other v9 report consulted. Equation and reference numbers follow this draft. I used evidence as data only. The independent calculation in §7 is analytical, not Lean.

## Abstract

For $A=-\alpha>0$, $r=\beta/A\ge1$, $0<\epsilon\le\min(1/50000,1/(8r))$ on the filled image $\sigma>-1$, I find residual WEC, complete null data and strictly negative Einstein averages on crossings, not on every line. The assigned field averages negatively but the conditional sum positively for $0\le\kappa\le r$. Residual DEC fails through 8.43, holds from 8.6 and is mixed at 8.5. At $(-.647,9.058)$ in $(\kappa,r)$ the sum is positive here and negative on the full throat. At the **exact midpoint** allocation with $9.06934<r<9.070852$ it switches between $10^{-5}$ and $2\cdot10^{-5}$ on filled caps alone. I get an endpoint magnitude above $5.22\cdot10^{-8}$ in (24)'s normalization. A common one-field theory works for those two endpoints but not the intervening continuum. The two-at-one-equilibrium and countability bounds survive repeated potential values.

Neither geometry passes simultaneous amplitude and derivative tests: the cap gives $803/75,801r/50$ and a relative normal Hessian above $10.7r$. At five, 90,591 tuned scalars pass curvature and 93,010 also pass principal residual stress. These are not all-source or fluctuation tests. I find a **fourth-derivative sign error in the separate journal certificate**, not in v9. With that correction the joint maximum and its count conclusions stand. No microscopic signed-list realization, controlled semiclassical regime or submission clearance follows.

## 1. Findings and evidence locks

* **R22v9M1 — support §§5.3.1, 6.2.1.** Explicit comparisons below, including the endpoint force coefficient, derivative of the Euler moment with its boundary, and unrounded sign proof. A midpoint of rounded moments is not a valid replacement. No counterexample to the stated quantifiers found.
* **R22v9M2 — correct R22v9E1 only**, [journal, original lines 24–79](../../logs/20270101T120003Z.md#joint-stress-on-the-filled-cap), A07i.4w.8–10. My lock is the opening through “additional radiation.” plus two LF, SHA-256 `078163c9493803d21cce1952961b920ea12e0db89852b7fb59b9beaeb3689727`. In its positive slope convention the fourth derivative needs **plus** $24d_S/b^4$, not minus. I changed the calculation, not the journal. Do not silently transfer this lock to a later text. §5.4 of the paper uses the **negative** logarithmic derivative and needs no change.
* **R22v9M3 — hold.** Public proof package and local status checked, no historical replay. Missing original inputs, warning resolution, primary editions and human review remain material. Require independent clean pinned checks, comparison of both role calculations on these exact bytes, resolution of findings and an **independent human QFT-on-curved-spacetime specialist before submission**, particularly for stress renormalization, state, force regularity, fluctuations and backreaction.

Historical evidence (SHA-256): [15](null-complete-bag.review15.md) `19a7b276ddfe12eb09424e89be2a5c93c50551263e1b0fb749e2035cb6aa1869`, [16](null-complete-bag.review16.md) `037c736bf2e31ad7da927f12dda8899ea4e79d44c526ef3b9e5953050fd56e74`, both on **v8** `02d83a59b4b71ff0422fd64a401c3df749ebf24a13c1cc7f21fb38f981658bbf`. [21:00](../../logs/20261231T210003Z.md#cap-disposition) `093c2ebd2fc555847ed8b71a8eda425a5a9a3da4047a2376c6288603762e7f52`; [22:00](../../logs/20261231T220003Z.md#what-two-caps-can-share) `62436fb892348d701d592f398f76d637892e4efd7f00296be7b0b28a8d59190c`; [23:00](../../logs/20261231T230003Z.md#L129-L131) `88f931aa936724ffb112cd772280c32b180805989d0d0f284d4828beb468ecea`. Not new approvals.

| Symbol | Meaning in this report |
|---|---|
| $g,\eta,G,R,H^{(1)},H^{(3)}$ | physical and flat metric, Einstein effective total, scalar curvature, tensors (1) |
| $D,Q,Q_q,Q_g,\mathcal T$ | residual $G-Q$, prescribed correction, assigned field, right-hand finite term $Q-Q_q$, conditional matter $D+Q_q$ |
| $\ell_P,G_N,A,\alpha,\beta,r,L$ | Planck length, Newton constant, $-\alpha$, signed box and Euler coefficients, $\beta/A$, $\sqrt{A/8}$ |
| $n_0,n_D,n_1,\mathcal W,a_q,\alpha_0,\kappa,q,t_r$ | scalar/Dirac/vector counts, Euler weight, field box coefficient, half-action coupling, $a_q/A,a_q/\beta,1/r$ |
| $X,T,\mathbf x,t,\sigma,W,\zeta$ | Minkowski point, ambient time, space, chart time, invariant square, log conformal factor excluding $L$, half log positive invariant |
| $s,n,a_*,k,\lambda,\ell,P,h,C_*$ | flat parameter, flat tangent, $\eta(X_0,n)$, physical tangent and clock, formal clock, rescaled momentum, scaled squared speed, first integral |
| $x,Z,V,z,z_0,z_c,b$ | scaled normal distance, scaled radius, $Z_x$, independent radius, $3/2,43/2,z_c-z$ |
| $\epsilon,e,S,\Theta,u,d_S,v,Y,\chi_i$ | cap parameter, branch parameter, baseline, step at $z-2$, profile, $-S'/S$, $\lvert V\rvert$, $u-zu'/2$, $z^i u^{(i)}$; primes in $z$ |
| $m_x,m_\parallel,\mathcal R,h_x,h_\parallel$ | mixed Ricci and scalar in $L^2$ units and scalar Hessian entries in $L^4$ units |
| $E,p,N,\Pi,\Delta_D,\mathcal N_0,\rho_N$ | scaled residual density, normal pressure, sum, $z^4p,z^4(E-p)$, $z^4N$ at formal ratio zero, quotient (15) |
| $f,F,f_g,K_P$ | scalar coefficient, residual null multiplier, action derivative, larger Planck curvature test |
| $\phi,U,d_\phi,v_c,D_0,d_0$ | normalized scalar and potential, distance to equilibrium, endpoint speed, exterior span and excursion floor in Planck field units |
| $M,B,C,a_s,P_s,I_i,q_c,h_c,\kappa_m$ | branch mass, box and Euler moments, $u/z^2,-a_s'$, integrals (23), two zeros in (24)'s discussion, exact midpoint; $\Sigma$ sums arms, subscript $T$ denotes throat analogues |
| $J,K,P_J,a,c,d,b_0$ | journal's two density numerators and pressure polynomial (its $P$), magnitudes of the two density and two pressure coefficients, §4 |
| $E_4,j_R,t_s,n_{\rm cap},w_T,n_T,f_m$ | Euler density, $z^3\mathcal R'$, switch argument, number of caps, throat radius offset, throat zero-allocation null numerator, divided exponential in (21) |

## 2. Geometry and stress audit

**Domain, §§1–4.** $T=\sqrt{1+|\mathbf x|^2}\tanh t$ parametrizes exactly the open image, not a proper map into Minkowski space. The first integral $V^2+u=1$ follows from (4); $1-u$ has a simple zero with derivative $801/400$ at the turn, so the radial integral is finite there and the smooth equations continue uniquely. The two potentials agree near the turn. The descending cap overlaps above cutoff, the flat end has $V=1$, and the ascending pure visit to $3/2$ has $V>0$; inserting $u=S$ there would falsely generate a third contribution.

For $X=X_0+sn$, $\sigma'=2a_*$ with derivative here in $s$. The clock $d\lambda=L\exp(2W)ds$ is all-real by the double pole at $-1$ and constant flat tail, or a constant multiple of $ds$ when $a_*=0$. Multiplying the image initial velocity by $L\exp(2W_0)$ fixes $n$, including past-directed data. Cutting at zero would instead terminate crossings at finite parameter. Filling that cut preserves WEC by $D=-3\epsilon(1-8r\epsilon)g/L^2$. Integrated strict timelike speed forbids even ambient shortcuts. $T\pm\sqrt{1+|\mathbf x|^2}$ increase together, trapping closed ambient diamonds, and bounded $T$ forces spatial limits; if $T$ diverges then $|\mathbf x|\le |T|+O(1)$ forces unbounded chart time. This gives Cauchy time and global hyperbolicity independently.

For arbitrary affine motion $P=\exp(2W)\dot X$, $\dot P=2hW_\sigma X$. Differentiation cancels the two terms in $C_*=\eta(P,X)^2-h\sigma\exp(2W)$. Thus $|\dot\sigma|$ is at most of order $1+\sigma$ at the missing pole and $1+\sqrt\sigma$ at infinity. On compact radial ranges the linear system bounds boosts as well, giving continuation. Smooth same-dimensional open isometric extension to a connected $C^2$ metric fails by first exit in a convex neighborhood. For continuous target metric [8] applies **after** timelike completeness and global hyperbolicity; a non-time-orientable target would give a connected orientation cover and an open smooth lift selecting the image future cone, still missing fibers over omitted points.

The planar throat loses fixed-normal nulls in finite past time ($\int_{-\infty}^0\exp\tau\,d\tau$). Full de Sitter fibers repair that cut: conformal product time dominates normal motion even on the full sphere; bounded time gives endpoints, and the positive radius floor bounds affine normal speed and the change of fiber parameter with derivative $Z_T^{-2}$. Thus all-geodesic completeness and [8] apply there too, not to the planar chart. Its simple spacelike Ricci line fixes the orthogonal leaves, hence their intrinsic radius and its stationarity; scaled radius squared times scalar curvature is $-3$, not $-2409/800$ on the cap's only nondegenerate stationary leaf. The cap is not that extension.

**Reproducible reduction, (5), (11)–(15).** With cross connections $-Vg_{ij}/(L^2 Z)$ and $(V/Z)\delta^i_j$, the normal and slice sectional curvatures in scaled units are $u'/(2z),u/z^2$. Thus $z^2(m_x,m_\parallel)=(3\chi_1/2,2u+\chi_1/2)$, $\mathcal R=m_x+3m_\parallel$. Put $j_R=z^3\mathcal R'=3\chi_2+3\chi_1-12u$. Then $z^4(h_x,h_\parallel)=((1-u)(3\chi_3-18\chi_1+36u)-\chi_1j_R/2,(1-u)j_R)$. Insert these into (1), **negate the slice mixed entry** for density, keep the normal for pressure. I obtain
$$
z^4 E=z^2(u+\chi_1)+J+(r-1)K,\qquad \Pi=-3uz^2+P_J+24ru^2,\qquad 3z^4N=4\Pi-z\Pi'.
$$
The code checks these identities on an exact unisolvent grid, not a fit. With $\chi_1,\chi_2,\chi_3$ independent, degree is at most two per variable, one in $r$; $z\chi_i'=i\chi_i+\chi_{i+1}$. This gives conservation also at $V=0$ after multiplication by $V$. Subtracting twice $\Pi$ recovers (14), including slope $-16u(u+\chi_1)$.

I bypassed the Bernstein tables rather than assuming their bisection counts. For $z\ge3$ subtract the pure quadratic-profile entries **before** dividing by $S$ and multiplying by $b^6$. With $S\in[0,S_{\rm left}]$, my 142 closed cells test the density remainder at one, the null margin $\mathcal N_0-0.7(2z^2Y)$ and the DEC remainder at $8.5$. The removed terms are $3ez^4(1-8er),0,6ez^4(1-8er)$ respectively. Residual density and DEC remainder slopes are nonnegative there since $zd_S>4$; do not differentiate away the pure constraint. On $[2,3]$ test the actual logistic jets, including reflected even derivative sign. The first $1/16$ uses $t_s^{-i}\exp(16/15-1/t_s)$ increasing there for $0\le i\le6$ and $\exp(224/15)>3\cdot10^6$. The covers give $E|_{r=1}>0$, $u+\chi_1<0$, the same strict null margin and positive gap from 8.6 (from 8.5 for $e\le10^{-6}$). The two negative point boxes in §7 exclude DEC through 8.43 and at $e=2\cdot10^{-5},r=8.55$ respectively; the latter also fails at 8.5. The unclassified band remains partial.

On the core divide by $S$ and take second-order interval Taylor jets. For numerator $\mathcal N_0/S$ and denominator $2z^2Y/S$, the quotient derivative numerator changes from negative to positive, strictly increasing throughout $1.564\le z\le1.565$, with the quotient there in $(.106,.107)$. I tested both density at one and gap at 8.5 in the same cover. Thus (15) includes equality, attained at one radius on **two active leaves**, undefined on the pure regions. This establishes the needed strict $N>0$ on both active arms, not a signed-critical reconstruction. The countertest to WEC is local: null and density require respectively $\kappa\ge-598141853/2039221853$ and $\kappa\le-2395148947/1818068947$. No overlap.

## 3. New claims: common potential and moving cap

**§5.3.1.** Null vectors tangent to one slice span it. Canonical sums of squares force all tangential derivatives to vanish, and all derivatives on either pure side. For a single field, $\phi=\sqrt{8\pi G_N}\phi_{\rm phys}$ and $U=8\pi G_NL^2U_{\rm phys}$ give $\phi_x^2=N$, $U=N/2-p$ and $\phi_{xx}+3V\phi_x/Z=U_\phi$. One sign through the turn is compulsory. A locally Lipschitz gradient would force equilibrium continuation at the regular flat join even for finitely many fields. Instead, with $v_c^2=1-ez_c^2$, pressure conservation gives successive leading coefficients $24v_c^2/z_c^2$ for the pressure change in $Sb^{-4}$ and $8v_c^2/z_c$ for $N$ in $Sb^{-6}$. Integrating $\sqrt N/|V|$ gives $d_\phi\sim2\sqrt{8/z_c}\sqrt S/b$. The square root is smooth by flatness and the positive smooth remaining factor. Dividing $|\partial_b U|$ by $\partial_b d_\phi$ recovers
$$
\lim\frac{|U_\phi|}{d_\phi\log^4(1/d_\phi)}=4v_c^2 .
$$
Differentiating once more costs at most $O(\log^4(1/d_\phi))$, integrable with modulus below every power exponent less than one. This is smooth **field**, not Lipschitz **force**. Reconstructing the sum instead for $\kappa\ge0$ multiplies the leading pressure and null terms by $1+\kappa$; do not add $Q_q$ again.

I tried coincident critical values, reversal, nested intervals, touching intervals and accumulation. Smooth inversion on the interior follows from nonzero speed, irrespective of initial $C^1$ regularity of $U$. An interior point cannot have the unbounded one-sided force difference quotient of an endpoint. Hence overlapping interiors force identical intervals; their unordered endpoint limits $\{4,4(1-\epsilon z_c^2)\}$ recover the cap even when $8r\epsilon=1$ or two parameters give the same cap potential value. This last check is essential beyond the monotone range of the 21:00 argument. Disjoint open interiors inject into the rationals by choosing the first contained rational from an enumeration. Unit gaps, translations and cubic interpolation between zero-slope data give a locally finite $C^1$ construction for **any countable selection**, not necessarily globally uniform Hölder constants. Opposite orientations sharing the flat endpoint have common zero value and derivative there; Hölder moduli add. A third interval cannot fit. DEC makes the potential nonnegative, including interpolations, from 8.6.

Using $dv=d_SS\,dz/(2v)$ on both cores, $z-3/2\le-\log(1-v^2)/2$, the 79-panel odd-series sum gives $>.3433773540772$ before the field prefactor, squared coefficient $>1.200517892439$ with $\pi<22/7$. This is displacement only in one field, path length for a multiplet. At most one interior crosses each end of an exterior-value span, so $D_0>(n_{\rm cap}-2)d_0$, $d_0=1.095\sqrt r$, for three or more. The strict integer refinement at positive span follows even for integral $D_0/d_0$; zero span uses two separately. This supports .4s.4–8a and the fixed-source qualification, not a multiplet packing theorem or a signed equality case with extra speed zeros.

**§§5.1, 6.1–6.2.1.** For the given crossing $a_*=1$, $G(n,n)=-2Y/\sigma^2$ on the layer, zero on pure pieces. Invariant lines (including flat generators violating genericity) have identically zero contractions. At both joins and the turn $dR/d\lambda=0$, so the affine Hessian integrates out arm by arm; $H^{(3)}_{kk}=-2uG_{kk}/(L^2z^2)$. Use $|dz|/(zv)$, not an oriented cancellation. In order $G,D,Q,Q_q,Q_g,\mathcal T$ the contributions before $2|a_*|/L$ are
$$
-M,\quad B-M+rC,\quad -B-rC,\quad \kappa B-rC,\quad -(1+\kappa)B,\quad(1+\kappa)B-M .
$$
The primitive of the mass includes $v_c/z_c^2$ on entry. For the throat $Z_T=3/2+\log\cosh x$, $u=\operatorname{sech}^2 x$; $d\lambda_T=LZ_Tdx$ and $dy_T=u\,dx$ for $y_T=\tanh x$ give $8/L$ times (19) per half, not the cap factor. Substituting $\chi_i=(-2Z_T)^iu$ recovers the linear coefficients $1586,-1824$ in $n_T$. Pressure is positive; the three degree-six lower Bernstein minima for the rescaled DEC gap at nine are $52079/144,400889/5120,9083/120$ by the power-to-Bernstein formula; shifting by one gives positive coefficients, higher exponential tail and ratio slope positive. Sufficient from nine, not a sharp transfer to the cap.

My lower and upper sums use the monotonicity of (21) ($S/\sqrt{f_m}$ decreasing and $2(9/5)(1+17.5/64)<5$), and of (19) after the variable change ($2Z_T^2<5(Z_T^2-1)$). The omitted cap tail is below $10^{-11}$ per moment using $d_SS\le(11/4)\exp[-2(z-3/2)]$. The output confirms $C>B>M>0$ also after variation. At $\kappa=-.647$ the two-arm sum exceeds $.00251$ and the throat half is below $-.000111$. The $-18$ list needs at least three fields for this direction with both residuals DEC: $8.43(12/73)>.64803$ excludes two or fewer; below Euler weight 75 even $8.43(6/74)>.64803$. Two Dirac plus one vector and thirteen scalars plus one vector attain the respective minima at distinct net ratios. At $\kappa/r=1.714$ the field alone switches signs (positive cap), outside either list. The 35-scalar two-vector example has **positive sums on both** but opposite global NEC verdicts: $107/397500>0$ versus a throat test $\simeq-.00722451$ at offset $.065$ on two leaves, using adjacent Taylor orders 9,10.

**(23)–(24), .4e.10–15.** $P_s=-a_s'=2Y/z^3$ makes $B+2C=4\int zP_s^2 dz/v$. Vary entry alone. The integrands are unchanged below 2, and $v>3/4$ elsewhere. Integrating the $\Theta'$ term in the mass variation by parts gives $-1/(2v_c)+\int za_s\Theta\,dz/(2v^3)$; my coarser enclosure here overlaps the tighter direct one. The Euler variation has boundary $-8e/v_c$ and integral $I_3$: the two terms in $P_s$ cancel by $(1/v)'=(za_s-z^2P_s/2)/v^3$. Dropping that boundary would give the wrong concavity. The positive subinterval test exceeds zero since $.3(.69)(.060)^2/2.9^3>.00002/.99$, and the second derivative upper estimate is below $-2.467$. Weighting by step **increments**, retaining $e$ all the way to cutoff and differentiating the squared slope gives $\dot B=-I_4+I_5-2\dot C$. The lower bound on $I_4$ is tight: my lower endpoint exceeds $1.44400163$ by $2.93\cdot10^{-11}$.

I get $-.647914<q_c<-.647813$, $.003385<\dot q_c<.003754$, $.78155<\dot h_c<.78334$. The two-arm denominator, but only **one** derivative, belongs in each quotient rule. These bounds use the incoming moment at zero as a limit, not a third spacetime. For weights $(-6,84)$ choose $A=-6/\kappa_m$ in (24)'s units. No circularity: the moments have no $r$ dependence at fixed $e$. Then $r=-14\kappa_m$, the whole interval is allowed, and $B_\Sigma(\kappa_m-q_c)$ goes from positive to negative with one zero by strict increase of $q_c$. Its endpoint magnitude is bounded below using the slope times half the interval width, not a subtraction of overlapping boxes. Only the two selected caps share a guaranteed scalar theory; the interpolation does not.

## 4. Physical checks and the separate stress calculation

With $(-+++)$, $\hbar=c_{\rm light}=1$, $G_N=\ell_P^2$, the trace in (1) is $\alpha\Box R-\beta E_4/2$ in conformal flatness ($E_4$ Euler density). In $\ell_P^2/(360\pi)$ units the box/Euler weights are $(n_0+6n_D+12n_1,\mathcal W)$ or $(n_0+6n_D-18n_1,\mathcal W)$, $\mathcal W=n_0+11n_D+62n_1$. Action $\alpha_0 R^2/2$ gives $\alpha=a_q-48\pi\ell_P^2\alpha_0$; replacing $-18$ by $+12$ at fixed net law adds $n_1/(576\pi^2)$ to $\alpha_0$ (reverse for the reverse switch). Untuned scalars have wrong sign; tune with $\alpha_0=n_0(1+1/r)/(17280\pi^2)$. Untuned negative-box vectors give $r=31/9,\kappa=-1$; compensation changes only allocation to $2/3$, turning $-M$ into $5B/3-M$ for the sum, not changing the field sign.

| Tensor and range | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| $G,Q,Q_q$ on caps for either list, or either signed throat example | no | no | no | no |
| $D$ on caps | yes | yes | partial as §2 | no |
| $D$ on compared throats ($r\ge9$) | yes | yes | yes | no |
| $Q_g$ for $\kappa>-1$ on either comparison | no | no | no | no |
| $Q_g$ at $-1$ (zero) | yes | yes | yes | yes |
| $Q_g$ below $-1$ on caps | yes | no | no | no |
| $\mathcal T$ on caps | iff (15) | no | no | no |
| $\mathcal T$ on throat for either signed example | no | no | no | no |
| Unspecified independent quantum stress | unknown | unknown | unknown | unknown |

The cap field neck test is $2039221853\kappa/128000000-32rY<0$ for $\kappa\le r$. Below $-1$ the finite term is a positive multiple of $\mathcal T_0-G$ (subscript zero denotes zero allocation), hence NEC, negative neck density and SEC failure by outgoing $N/E\to1$ for that difference. The same tail ratio excludes residual SEC. The sum fails SEC already on the pure cap. At either three-field allocation even its NEC fails; at $-.647$ the two neck tests are below $-5.63$ and $-22.4$. The algebraic $1.714$ comparison has sum NEC only on both, using the throat quadratic $19-392w_T+2590w_T^2$ with positive higher terms; negative density at the turn and positive density minus pressure far out. Slice-invariant traceless pressure would scale as $Z^{-4}$ by conservation, singular at the filled cone unless zero. On the throat its absence is an assumption.

**§5.4.** Schouten is metric plus rank at most one. The multiplier $F=f-16ru/z^2$ differs from $f_g=1+(1+\kappa)(f-1)$, $f=1+AR/3$. Baseline monotonicity, $Y\ge0$ and the nonnegative step increments give minima $-578/225-64r/9$ and $1-803(1+\kappa)/225$ (latter for $\kappa\ge-1$). Neither a half-floor for $F$ nor positivity holds. The core jets give $(\mathcal R,m_x,h_x)=(-803/600,-801/400,114956761/64000000)$. The baseline scalar and normal eigenvalue increase to zero, step increments bounded by $(48,21)/50000$, slice magnitude below one. Thus the abstract's two maxima are global. Relative variation length at the turn is about $.3052\sqrt A$, first and second normal derivative ratios diverge like $b^{-2},b^{-4}$ at flat exit. On the throat the corresponding coefficient amplitudes are $32/3,16r$, Hessian ratio $32r/3$, action minimum $1-32(1+\kappa)/9$. Both examples fail joint $9/11$ with 0.1 and the stricter $.01$ tests; a finite relative first-derivative bound alone would propagate any zero on the cap.

$L^2/\ell_P^2=\mathcal W/(2880\pi r)$, $K_P=28836\pi r/(5\mathcal W)$; multiply scaled principal entries by $360r/\mathcal W$ for Planck stress. Pressure decreases radially by conservation, with outer magnitude at most $3/50000$. For density, my first-cell group gives $z^5 E'|_{r=1}<-465$, then upper bounds $3.959,1.659,.711$ below 8; the far jet bounds in §5.4 suffice thereafter. The slope $K/z^4$ is also maximized at the turn. Thus (16)–(18) are extrema, not samples. For $r=5$ the strict cuts are $90590.96576\ldots$ and $93009.03070\ldots$; at 8.5 the joint minimum is 276,714; at $31/9$ curvature controls (62,408 scalars or 1,007 vectors). The retuned sequence $r=j^2,n_0=j^3$ suppresses curvature but not stress. The three-field comparison gives $K_P\simeq1953.75$ and peak density $3750.33$; (24) gives $1956<K_P<1957$ and $3759<\ell_P^4\max\rho_{D,\rm phys}<3762$. Copying the list and couplings cannot suppress the coefficient-scale diagnostics.

**Journal only — A07i.4w.8–10.** Set $J=z^4 E|_{r=1}-z^2(u+\chi_1)$, $K=8u(u-2\chi_1)$, $P_J=24(1-u)(\chi_2+\chi_1-4u)-24u^2+6\chi_1^2$. The two curvature pairs in the journal are $(K-J,-P_J)/z^4$ and $(K,24u^2)/z^4$, so their neck entries are $(a,-b_0)$ and $(c,d)$ with $a=1818068947/648000000$, $b_0=3214409/540000$, $c=22424/2025$, $d=128/27$. The first row of the certificate differentiates $J$. In the journal's convention $S'=-d_SS$, so
$$
S''''/S=d_S^4-6d_S^2d_S'+3(d_S')^2+4d_Sd_S''-d_S'''=d_S^4-12d_S^2/b^3+12/b^6+24d_S/b^4-24/b^5 .
$$
The locked formula understates this by $48d_S/b^4$; not an identity even at $z=3/2$. My **corrected** rows give gaps above $482.481,440.161,299.292$ for $4-z\partial_z$ on $J,K,2K-J$, respectively, on $[1.5,1.55]$, all three positive there. On later rows absolute bounds are below the respective neck maxima; after 8 the absolute jet box $(.01,.02,.08,50)$ gives less than $.11$ after division by $z^4$. Thus linear interpolation of densities on $[-9/31,0]$ and $[0,1]$ is valid. Pressure of $Q$ uses $|p_G|\le4/3$ and residual pressure at one, then affinity in $t_r$. The residual pair is bounded by the model extrema. The finite and sum entries are bounded by $1.34+6.06(1+\max(q,0))$, field pressure by $d+6.06|q|$; both below $c+qa$ at the two endpoints and zero, hence throughout. This proves the corrected **joint principal maximum**, not that every entry peaks there:
$$
\frac{360r^2}{\mathcal W}\max\{c+qa,c-t_ra,d+t_rb_0\} .
$$
For tuned scalars require $n_0>\max(28836\pi r/5,8993748947r^2/1800000)$, crossover $3.62615722\ldots$, e.g. **124,914** at five rather than 93,010. For $q=-9/31$ pressure wins at one, model density at ten (different tunings). No boost, radiation or extra matter covered.

## 5. Public evidence, formal limits and revision order

I fetched [the pinned export](https://github.com/benbromhead/alcubierre_metric/tree/7fb3248f41302c46b0f9eca8e2d8ab02288767e6/research/proofs/anec-wedge-bag), all fourteen files including five full modules. SHA-256s agree with the read-only original archive. All twelve input digests match both [SHA256SUMS](../proofs/anec-wedge-bag/SHA256SUMS) `3ce2939639b6aa2760db0d18ac914b34763f1a29b0cef83e99e5deba416b0f02` and the export map in [receipts](../proofs/anec-wedge-bag/receipts.json) `6455f352eff6a5ef419c6f63998f71a240423f22c4d9fd5484d0ea20e29007bf`. Read-only status on the named existing project: intact lock, verified root `MasterConjecture.wedge_bag_acomplete`, submission 216 proved with zero errors/sorries. No proof job or local replay.

* [Challenge](../proofs/anec-wedge-bag/Challenge.lean#L278) `ec84440db22fb61d43d144ed0a98979d5d66a5e90a4d50a487e60d28cd756fa6`, lines 19–64, 103–134, 158–191, 209–237, 270–280: signs (1), all sixteen equations, smooth oriented Lorentzian metric, conserved symmetric total and conserved residual with causal-vector WEC, one smooth positive conformal pullback (not surjectivity), complete affine nonzero null witness excluding absolutely continuous a.e. future-timelike shortcuts, integrable **total**, negation of nonnegative ANEC. All nonzero null initial velocities must have all-real affine evolution; null preservation and nonvanishing follow by compatibility and uniqueness. Lines 243–265 are not imposed. The placeholder is the spec, not the proof.
* [Main](../proofs/anec-wedge-bag/src/Main.lean#L64) `b39da0791dcf89601561bb1b3491e43935b836729430c8c39ab2ef158eab2bf3`, 64–130 takes the **minimum** of the existential bound and $1/(8r)$. BagK1 11–46,1545–55: `PhiY` is $Y$, not its commented $z^2Y$. BagC1 645–668,1005–28 explicitly ensures overlap above cutoff and closed-endpoint equations. BagBase first 272 lines match the spec; 1353–64,1728–36 radial Ricci and WEC. BagGeo 139–142,842–849,995–1003,1081–87,1182–87 implements the map, all-data clock and achronality. BagWb 41–49,666–72,704–13,759–75,961–75 gives $-2Y/\sigma^2$, a **local germ** above the pole, `Ein - TQ`, the $a_*=1$ line and $W+\log L$, hence $d\ell=Ld\lambda$. No certified numerical ceiling, DEC, Cauchy time, all-geodesic continuation, inextendibility, physical state, reconstruction or split signs.
* [Comparator](../proofs/anec-wedge-bag/comparator.json) `5ca7e0cd28d0de7f45a5a1139e025ea0154c134922061f4ac5a705167131b9c8`: Challenge/Main, one target, nanoda on, `Classical.choice`, `Quot.sound`, `propext`. [Lake](../proofs/anec-wedge-bag/lakefile.toml) requests Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; [manifest](../proofs/anec-wedge-bag/lake-manifest.json) `8861e9d593aa1d50da49f44d338afbf3ac03d0f45376d03a5c9fa8ed959f5cec` resolves the [v4.35.0 input tag](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0) to that commit. Reported export HEAD, [Lean v4.35.0](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lean-toolchain), all eight [upstream pins](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/lake-manifest.json) and [smooth step 40–41,147–148](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L40-L148) agree. The resolved commits, not moving branch labels, matter.

**12 December 2026 UTC.** [Kernel](https://github.com/benbromhead/alcubierre_metric/blob/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/anec-wedge-bag-k1/receipts.json) 174/175 accepted the sign module, not this chart. [Handoff](../anec/round2/bag.md#L90) `77606a9a9474e448073892acbb0815f38593cc2bd49cf6d882b8ae238936d198` and [assembly](../../logs/015-complete-charts-and-pulse-sources.md#L26) distinguish 335's stub from 408. [Order](../../logs/20261228T120002Z.md#L21) and [private reconstruction](../../logs/20261229T230002Z.md#L173) report profile `6dca2c1393e86849d3549aa591d47da10fcbf92adfbb717dd56aae0f9acfeb4a` by 09:01:32 → `28e14e76b68fdae14ddc9105d85383084652f900bbdd170939350efe621888a6` by 09:06:53, only the latter public. Statement audit 1983 at 09:45:27, creation 09:45:45, submission 09:49:19. Plain 188 09:49:27–09:51:34, paranoid 190 09:53:20–09:58:09, accepted exit 0 on both listed hashes. Reported nanoda and Lean default, additionally leanchecker-paranoid, lean4lean, con-leche and con-ron in 190.

[21:00 H1](../../logs/20261231T210003Z.md#L290) reports intervening inventories 09:52:42/45 and a 48-byte comment-only Init at 09:52:55. Main imports BagK1, BagC1, BagWb → BagGeo → BagBase, not Init. The default Lake glob includes more than that chain. Those private observations, predecessor and historical builds are **internal-only or missing, not replayable**. [Public history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/proofs/anec-wedge-bag) shows one export at 10:22:01. The sidecar match is reported; receipt pairs do not authenticate historical imports, dependencies or checkers. The status tails do not resolve the [manifest warning](../proofs.md#L38-L52). Recover versions and raw logs; freeze pins, checker versions, warnings, axioms, targets, exit codes and hashes in independent clean plain and paranoid runs.

I independently hashed the [ordered public manuscript versions](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/null-complete-bag.md), v1–8 (commit:SHA-256 prefixes): `7fb3248f:726fe599`, `e23beb54:92c06feb`, `0a0c5d6b:6b1f88e0`, `9f43a3c3:c5ec6fa0`, `1a7dcbea:6cd05d0e`, `23efed11:c41d074e`, `be06095d:44d65366`, `583fa652:02d83a59`. Local v9 follows these; its public release was not established.

## 6. Primary texts and individual dispositions

I opened the following passages, not just abstracts. Numbers match the paper.

| Reference | Comparison and limits |
|---|---|
| [1](https://arxiv.org/pdf/1607.01699v5#page=11) pp. 11–13 (2.1),(2.5),(2.7)–(2.15) | Flat Robertson–Walker conformal vacuum, $+3H^4=-H^{(3)}_{tt}$ here; half-action sign as §4. Multiply (2.15) by $48\pi G_N$ and negate first entry. Not a state theorem here. |
| [2](https://arxiv.org/pdf/0712.2786v3#page=5) (2.2)–(2.4),(2.11)–(2.12),(3.2)–(3.10) | Reflection-symmetric wall; same transverse conservation and traceless integration constant, removed by horizon regularity. Majorana count twice Dirac, vector $-18$, special zero-box equation. |
| [3](https://arxiv.org/pdf/0705.3193v2#page=2) pp. 2–3 (1), Condition 1, Lemma 1 | Printed strict inequality; zero passes only the chart's nonnegative test. Neither self-consistency nor genericity supplied. |
| [4](https://arxiv.org/pdf/1601.03682v3#page=30) (VII.2)–(VII.4),(VII.6)–(VII.7) | Reverse line-element sign; $u=z^{-2},R=0$, null Ricci difference $-4/z^4$ in scaled units, residual factor $1-16r/z^4$ positive far out, so fails residual NEC. |
| [5](https://arxiv.org/pdf/2509.04049v2#page=3) (1)–(2),(5),(8)–(9) | Static shape-function geometry, classical part set to zero, Euler trace coefficient $8\pi G_N\tilde\alpha=\beta/2$, not our box coefficient. |
| [6](https://arxiv.org/pdf/0806.0803v2#page=3) Definitions 1.1–2 and Lemmas 2.1–4 | Positive orientation-preserving conformal embedding on globally hyperbolic domains; weights one and three, causal propagator and microlocal spectrum transport. Restriction to the convex image then multiplication by inverse factors at both points preserves positivity by smeared weights. |
| [7](https://arxiv.org/pdf/0910.5925v2#page=7) (5)–(7),(28)–(35),(37)–(42) | Scalar mixed transformation has opposite third tensor, same first, $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$, hence $a_q=\beta$ in this prescription. Small Gaussian vacuum calculation discards higher orders, unlike compact-on-ray excited-state construction. Neither supplies spinors/vectors. |
| [8](https://arxiv.org/pdf/1704.00353v4#page=1) Theorem 1 p. 1, conventions pp. 4,8 | Smooth time-oriented, timelike geodesically complete, globally hyperbolic source, smooth embedding, continuous time-orientable target; cover argument §2. |
| [9](https://arxiv.org/pdf/gr-qc/9211002v1#page=9) (2.9)–(2.13); [13](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) p. 3730 §§V–VI | Even reduced nonlinear equations can retain a nonperturbative branch; Simon distinguishes truncation from optional constraints for quantum corrections. No perturbative control here. |
| [10](https://arxiv.org/pdf/0909.5539v2#page=1) (2),(19)–(21), cases p. 4 | Jordan-frame action derivative multiplies Ricci; inequality reverses with sign, not valid division through zero, not the extra rank-one correction. |
| [11](https://arxiv.org/pdf/hep-th/0010232v4#page=7) (2.3)–(2.11),(2.27)–(2.28) | Both vector prescriptions, real scalars and Dirac fields, finite shift; closed instanton continuation is not this asymmetric cap. |
| [12](https://arxiv.org/pdf/1404.2493v2#page=1) (3),(7),(9)–(11a) | Static power-law half-compacton in flat two dimensions, not the logarithmic curved join. |
| [14](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) p. 2695 lower notice | Inspected raster, not OCR: strict ratio $>0$ in the withdrawn horizon statement, $>3$ in the corrected time-symmetric bounce existence qualifier; lower limit is universe start. Original equation and translation unchecked. |

**Unavailable, unchecked (S11a/S10.9/S11b.1):** publisher PDF requests returned 401 for [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), Anderson [I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615), [Brown–Cassidy](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.16.1712), [published Parker–Simon](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339); [Starobinsky](https://www.sciencedirect.com/science/article/pii/037026938090670X/pdfft) returned challenge HTML. Do not infer the published radiation correction from [9]. S11a.1 resolved for notice only. S11b comparisons above; S11b.2a–f homogeneous normalization, conservation, action, gauge and lapse questions remain separate; S11b.3–4 no transfer across different branch and domain hypotheses.

**Companion locks.** I fetched and hashed [R11 v7](https://github.com/benbromhead/alcubierre_metric/blob/d1e9625b53fe7fa72f54e428a84e1256e0a23a9e/research/papers/small-curvature.md#L476-L595) `852acfa7821ea77281db4f1db0f01ee20a7940c3c4448129525004b9e5a3faa0` (503–511,524,575–595,1084–97: analytical DEC, sheet/tilted cut, formal NEC); [R20 v10](https://github.com/benbromhead/alcubierre_metric/blob/259d9117263371f309d1a3a7e9b95b8985972f11/research/papers/cauchy-chart-counterexamples.md#L103-L165) `1569533a7ea266130f808df1674cb2448b0904acca76671ea6ceb50a1e96c1cd` ((2)–(5),680–703: physical normal $Lx$, factor 32); [R20 v11](https://github.com/benbromhead/alcubierre_metric/blob/9443518cef22d995c357e6f40ddbd3c869c381eb/research/papers/cauchy-chart-counterexamples.md#L103-L167) `236eff816ee2045b507f820b81a071d916f6ad2d6d5eeba4236f14563039acd2` (extension, reciprocal v7/8 comparison 856–863); [R24 v8](https://github.com/benbromhead/alcubierre_metric/blob/cbb01ab84e8e33f82abcd5a20a2c6afbed65b414/research/papers/non-frw-anec-counterexamples.md#L664-L749) `5d399b55bdaee944b558333d437a7b5e3d8fa3c8afc6d3b798cd2f2a1929652a` (687–691,696–702,749,884–897,979–983: force, (25) allocation, switch, joint test, two comparisons). Cross-citations are not independent proofs.

**Request disposition on this hash.** IDs from [002](../../logs/002-six-draft-review.md), [003](../../logs/003-review-requests.md), [029](../../logs/029-draft-and-request-reconciliation.md) and the three locked hours above. Suffixes in the first column inherit R22 unless otherwise indicated.

| Request | Disposition |
|---|---|
| v8M1, v8P1, v8E1 | Met: pinned R11, R24 through 749, distinct regularity, Taylor, dyadic and retuning indices. Zero throat integrands before dyadic loop. |
| v8M2, v8P3, .4e.10–15 | Supported now as manuscript claims by §3. Exact allocation, boundary and one-arm derivative essential. |
| v8P2, v8E2, v8E3, .4s.4–8a | Supported §3: 79 panels, critical values, countability and converse, shared endpoint, strict packing; generalized identification by force limits. |
| v8M4 | Notice resolved as above; originals open. |
| v8H1, v8M3, v8P4 | H1 partial only; holds retained §§1,5. |
| v9E1 | .8 certificate sign repair required on locked prefix; .8 corrected conclusion, .9 scalar threshold and .10 signed examples supported §4. |
| a, M3, v3M1, v4M1/P1 | Partial DEC classification met §2. v3E2: decline demanding a sharp curve or convexity from this proof. |
| b, M1, P6; M2, P5, v5M1 | Met §§1–2: conventions, domain, speeds, affine orientation, earlier pure visit, full fibers and distinct invariant. |
| P1, v5E4, v6E2, R24v6M2 | Met §3: absolute Jacobians, primitive and positive denominators, shifted versus effective signs. |
| P2, v6P2, v7P2 | Conditional only §4: signed and compensated prescriptions, no general state. |
| c, P3, v4P2, v5P1, v5E2–3, v6E1 | Supported §4: coupling minima, extrema, separate thresholds and retuning, not arbitrary observer bounds. |
| P4, v5P2, R24v5E7, v6P1, v7P1 | Met §§2–3: no density floor, regularity, stronger distance supersedes shorter bounds. |
| d, v4E1, v5E1 | Decline signed equality reconstruction by this inversion: additional zeros; no claim excluding all alternative continuations. |
| v2M1/P1, v3E1, v5M2 | Met §2: actual switch, inclusive NEC minimum, disjoint WEC requirements. |
| v2M2/P2, v4M2, S08e/.8, S10e/.8 | Notation, template, numbered sources and index distinctions retained. |
| v3M2, v3P1/P2 | Met [3,7,10]: strict sign, genericity, vacuum versus excitation, throat inequality. |
| v3E3, v6M1 | R24 switch and citation extent checked above. |
| v6E3, R20v9E1/M3, R24v7E3; v7M1, v7E1, R20v9E4, R24v7E6 | Supported §3: two-leaf point test distinct from both average tests, directed bounds, discrete minima. |
| M4, P7, v5H1, v2–5 M3, v6M2, v7M1 release part, v3–7 P3 | Open §5 and M3 hold. Static evidence is not replay or human approval. |

* **R1/S10.4/S12b** partial §§5,7; **R8/S10.5/S12a,c** open, this role only. **R2/S01.1/S03c/.4/S10b/.6** scales and dictionary §4. **R3/S01.6/S03a,d/.1,.2,.6/S10.1** both joint tests fail. **R4/S01.4** filled cone versus cut; **R6/S01b/.3** full-slice comparison, no hemisphere, §2. **R5/S01d/.2,.5/S03b/.3/S10.7** residual terminology and energy ledger §§3–4.
* **R7/S10a,d/.2** retain as technical support to Track B for the all-data chart, not another classification. **R9/S10c/.3,.10** no warp or methods inference. No sibling clearance: **R10a–d/S01a,c,.7** static cosmology; **R11a–c/S02a–d** lens optimization, massive scalar; **R12a–e/S03e,.5** mirror and polynomial search; **R13a–e/S04a–d** bounce; **R14a–c/S08a–d** flat rigidity; **R15a–e/S05a–d** radial trace and CAS; **R16a–d, R17a–b, R18a–b, R19a–f** closed strip, jet, screen and synthesis belong to their own reviews.

## 7. Independent runnable calculation and final lock

I executed the self-contained JavaScript below in isolated Bun eval with no imports; save just the code as `check.js`, command `bun check.js`. LF-terminated code SHA-256 `c7e5c0ffe117774c0c5e867edfbca6cfe423d21c7857ebf12664f0d1ba69dab9`. Inputs are the analytic profiles and intervals above, no exported numerical arrays or evidence code. The initial grid uses exactly representable small dyadics. Interval operations use integers with unit $10^{-27}$; $\exp(x/64)$ through degree 26 has tail below one unit on $[0,1]$, then invert and square. For the constant $\log(2)/2$ use the odd series at $1/3$ through power 63 with tail $\le(1/3)^{65}/[65(1-1/9)]$; the variable half-log uses power 55 and tail below one unit. Moment lower sums omit the nonnegative terminal integrands. Endpoints of $\Theta$ give increment widths. The tail proof removes pure terms exactly. Core jets store Taylor coefficients through degree two. The §4 journal row uses the **corrected** sign.

Output pairs are inclusive integer bounds. Divide base, throat, mass derivatives and gap by $10^{10}$, the five integrals and excursion by $10^{13}$, zeros/derivatives/endpoint by $10^{11}$, fixed signs by $10^8$, journal rows by $10^6$. Row order: $J,K-J,K,P_J,2K-J,z^4E|_{r=1}$ divided by $z^4$; first row also the three derivative gaps and $z^5E'|_{r=1}$. Single counts are accepted panels. Final decimal rows (ratio, three journal competitors at $q=-9/31$, curvature, density and scalar joint weights, then crossover) are floating diagnostics, not interval certificates. No assertion that the paper's exact subdivision counts were independently recreated.

```js
// All components below multiplied by 6 z^4; variables x,y,o are scaled jets.
const nodes=[-1,0,1];let checks=0;
for(let u of nodes)for(let x of nodes)for(let y of nodes)for(let o of nodes)for(let Z of nodes)for(let r of [0,1]){
 let m=3*x/2,n=2*u+x/2,R=m+3*n,v=1-u,j=3*y+3*x-12*u,k=v*j,h=v*(3*o-18*x+36*u)-x*j/2;
 function entry(a,b){return 6*Z*(a-R/2)-8*(2*b-2*(h+3*k)+R*R/2-2*R*a)+r*(48*a*a-32*R*a+12*R*R-24*(m*m+3*n*n))}
 let J=8*v*(-4*u+4*x-2*y-o)+x*(4*y+6*x-32*u),E=Z*(u+x)+J+8*(r-1)*u*(u-2*x),P=-3*u*Z+24*v*(y+x-4*u)+6*x*x+24*(r-1)*u*u;
 let DP=-3*Z*(x+2*u)+24*(v*(3*y+o-3*x)-x*(y+x-4*u))+12*x*(x+y)+48*(r-1)*u*x;
 if(6*P!=entry(m,h)||6*E!=-entry(n,k)||4*P-DP!=3*(P+E))throw Error('identity');checks++}
console.log('grid',checks);
const U=10n**27n, dn=(a,b)=>a/b-(a%b<0n?1n:0n), up=(a,b)=>-dn(-a,b);
function I(x){return Array.isArray(x)?x:[BigInt(x)*U,BigInt(x)*U]}
function add(...xs){let a=0n,b=0n;for(let s of xs){let [x,y]=I(s);a+=x;b+=y}return [a,b]}
function neg(s){let [x,y]=I(s);return [-y,-x]}
function mul(...xs){return xs.map(I).reduce(([a,b],[c,d])=>{
 if(a>=0n&&c>=0n)return [a*c/U,up(b*d,U)];
 let l=a*c,h=l;for(let x of [a*d,b*c,b*d]){if(x<l)l=x;if(x>h)h=x}return [dn(l,U),up(h,U)]})}
function div(x,y){let [a,b]=I(x),[c,d]=I(y);if(c<=0n)throw Error('pole');return [dn(U*a,a>=0n?d:c),up(U*b,b>=0n?c:d)]}
const sq=x=>mul(x,x),cu=x=>mul(x,x,x),span=(a,b)=>[I(a)[0],I(b)[1]],rat=(n,d)=>div(n,d);
function isq(n){if(n===0n)return n;let x=1n<<BigInt((n.toString(2).length+1)>>1);for(;;){let y=(x+n/x)/2n;if(y>=x)return x;x=y}}
function root(x){return [isq(x[0]*U),1n+isq(x[1]*U)]}
function ex([l,h]){ // e^-x, x>=0; e^64>10^27
 if(l>=64n*U)return [0n,1n];if(h>64n*U)throw Error('split');
 let f=I(1);for(let k=26;k>0;k--)f=[U+l*f[0]/(U*BigInt(64*k)),U+up(h*f[1],U*BigInt(64*k))];
 f=div(1,[f[0],f[1]+1n]);for(let k=0;k<6;k++)f=sq(f);return f}
const out=(a,n=8)=>{let k=10n**BigInt(27-n);return [dn(a[0],k),up(a[1],k)].join(':')};
const log=(label,xs,n=8)=>console.log(label,xs.map(x=>out(x,n)).join(' '));
const cut=rat(43,2), start=rat(3,2),em=rat(1,50000),range=span(0,em);
function theta(z){if(z[0]<=2n*U)return I(0);if(z[0]>=3n*U)return I(1);
 let x=add(div(1,add(z,-2)),neg(div(1,add(3,neg(z))))),s=x[0]>0n;
 let f=div(1,add(1,ex(s?x:neg(x))));return s?add(1,neg(f)):f}
const base=z=>ex(add(mul(2,z),rat(-61,20),div(1,add(cut,neg(z)))));
function moments(n,T){let sums=[I(0),I(0),I(0)],first;
 for(let i=0;i<n;i++){
  let w=rat(i,n),m,h,k,z,s;
  if(T){s=add(1,neg(sq(w)));let j=0;while(s[0]<U){s=mul(2,s);j++}
   let a=div(add(s,-1),add(s,1)),b=sq(a),f=I(0);
   for(let l=55;l>=1;l-=2)f=add(rat(1,l),mul(b,f));
   z=add(start,mul(j,[346573590279972654708616060n,346573590279972654708616061n]),neg(mul(a,f)),[-1n,0n]);
   s=div(s,2**j);m=div(add(1,z),mul(4,cu(z)));k=div(mul(16,s),sq(z));h=mul(k,add(z,-1));
  }else{w=sq(mul(4,w));z=add(start,w);let b=add(20,neg(w)),a=add(2,div(1,mul(20,b))),y=mul(w,a),d=mul(z,add(2,div(1,sq(b))));
   s=i?ex(y):I(1);let v=root(mul(a,i?div(add(1,neg(s)),y):1));
   m=div(mul(add(2,d),s),mul(cu(z),v));k=div(mul(16,s),sq(z));h=div(mul(k,add(d,-2)),2)}
  let row=[m,mul(m,h),mul(m,k)];if(!i)first=row;
  sums=sums.map((x,k)=>add(x,row[k]));
 }return sums.map((x,i)=>mul(rat(T?1:4,n),[x[0]-first[i][1],x[1]]))}
function variation(){let val=Array.from({length:6},()=>I(0));
 for(let [a,b,n] of [[2,3,32768],[3,7,4096],[7,16,256],[16,21.5,0]]){
  let N=n?(b-a)*n:1, dz=n?rat(1,n):rat(11,2),left=I(a),s0=base(left),t0=theta(left);
  for(let i=1;i<=N;i++){
   let right=n?rat(n*a+i,n):cut,z=span(left,right),s1=n?base(right):I(0),s=span(s1,s0),t1=theta(right),t=span(t0,t1),dt=add(t1,neg(t0));dt[0]=dt[0]<0n?0n:dt[0];
   let Z=sq(z),v=root(add(1,neg(s),neg(mul(range,Z,t)))),v3=cu(v),f=add(div(s,Z),mul(range,t));
   let ds=n?mul(s,add(2,div(1,sq(add(cut,neg(z)))))):span(0,rat(6,10**12));
   let p=add(div(add(ds,div(mul(2,s),z)),Z),a==2?mul(-4,range):0);if(p[0]<0n)p[0]=0n;
   let col=[div(dt,mul(2,v)),div(mul(dz,Z,p,t),mul(4,v3)),div(mul(8,dz,z,sq(f),t),v3),div(mul(8,dt,z,p),v),div(mul(2,dz,cu(z),sq(p),t),v3),div(mul(dz,z,f,t),mul(2,v3))];
   val=val.map((x,k)=>add(x,col[k]));left=right;s0=s1;t0=t1;
  }}
 let [i,j,k,h,g,l]=val,vc=root(add(1,neg(mul(range,sq(cut))))),dc=add(k,neg(div(mul(8,range),vc))),dm=add(l,neg(div(1,mul(2,vc)))),db=add(g,neg(h),mul(-2,dc));
 log('I',val.slice(0,5),13);log('M direct, M parts, B, C',[add(j,neg(i)),dm,db,dc],10);
 return [add(j,neg(i)),db,dc]}
function compare(){let A=moments(65536,false),T=moments(65536,true);log('base',A,10);log('throat',T,10);
 let d=variation(),s=A.map((x,i)=>add(mul(2,add(x,span(0,rat(1,10**11)))),mul(range,d[i])));
 let [m,b,c]=s,q=div(m,b),h=div(c,b),q1=div(add(d[0],neg(mul(q,d[1]))),b),h1=div(add(d[2],neg(mul(h,d[1]))),b);
 log('q,h,q1,h1,endpoint',[add(q,-1),h,q1,h1,div(mul(q1,b),200000)],11);
 log('fixed signs',[add(mul(b,rat(353,1000)),neg(m)),add(mul(T[1],rat(353,1000)),neg(T[0]))]);}
compare();function test(z,r,e){
 let S=span(base([z[1],z[1]]),base([z[0],z[0]])),k=div(1,add(cut,neg(z))),l=add(2,sq(k)),m3=cu(k),Z=sq(z),D=mul(e,Z);
 let t=add(z,-2),right=t[0]>=U/2n;if(right)t=add(1,neg(t));let s,s1,s2,s3;
 if(t[1]<=U/16n){s=span(0,rat(1,3000000));s1=span(0,rat(1,5000));s2=span(rat(-1,10),rat(1,10));s3=span(-60,60)}
 else{let a=div(1,t),b=div(1,add(1,neg(t))),j=ex(add(a,neg(b)));s=div(j,add(1,j));
 let g=mul(s,add(1,neg(s))),h=add(1,mul(-2,s)),p=add(sq(a),sq(b)),dp=mul(2,add(cu(b),neg(cu(a)))),d2=mul(6,add(sq(sq(a)),sq(sq(b))));
 s1=mul(g,p);s2=mul(g,add(dp,mul(h,sq(p))));s3=mul(g,add(d2,mul(3,h,p,dp),mul(add(1,mul(-6,g)),cu(p))))}
 if(right){s=add(1,neg(s));s2=neg(s2)}
 let u=add(S,mul(D,s)),x=add(mul(-1,z,l,S),mul(D,add(mul(2,s),mul(z,s1)))),
 y=add(mul(Z,S,add(sq(l),mul(-2,m3))),mul(D,add(mul(2,s),mul(4,z,s1),mul(Z,s2)))),
 o=add(mul(cu(z),S,add(neg(cu(l)),mul(6,l,m3),mul(-6,m3,k))),mul(D,z,add(mul(6,s1),mul(6,z,s2),mul(Z,s3)))),V=add(1,neg(u));
 let E=add(mul(Z,add(u,x)),mul(8,V,add(mul(-4,u),mul(4,x),mul(-2,y),neg(o))),mul(x,add(mul(4,y),mul(6,x),mul(-32,u)))),P=add(mul(-3,Z,u),mul(24,V,add(y,x,mul(-4,u))),mul(6,sq(x))),H=add(mul(2,u),neg(x));
 return [add(E,neg(P),mul(-16,add(r,-1),u,add(u,x))),E,neg(add(u,x)),add(E,P,neg(mul(H,add(mul(16,u),mul(rat(7,10),Z)))))]}
function cover(f,a,b,n,depth=0){let good=0;for(let i=0;i<n;i++){let x=add(a,mul(rat(i,n),add(b,neg(a)))),y=add(a,mul(rat(i+1,n),add(b,neg(a))));
 let row=f(span(x,y));if(row.every(t=>t[0]>0n))good++;else if(depth<19)good+=cover(f,x,y,2,depth+1);else throw Error([out(x),row.map(t=>out(t))])}return good}
for(let [r,e] of [[rat(43,5),range],[rat(17,2),span(0,rat(1,1000000))]])console.log('switch',cover(z=>test(z,r,e),2,3,16));
log('gap',[test(rat(89,40),rat(843,100),0)[0],test(rat(11,5),rat(171,20),em)[0]],10);
function far(z){let b=add(cut,neg(z)),l=add(1,mul(2,sq(b))),b4=sq(sq(b)),b6=cu(sq(b)),Z=sq(z),q=mul(range,Z),s=span(0,base([z[0],z[0]]));
 let X=neg(mul(z,l)),Y=mul(Z,add(sq(l),mul(-2,b))),O=mul(cu(z),add(neg(cu(l)),mul(6,l,b),mul(-6,sq(b)))),x=mul(X,b4),y=mul(Y,sq(b)),V=add(1,neg(q),neg(s)),H=add(mul(2,b6),neg(x));
 let E=add(mul(Z,add(b6,x)),mul(8,V,add(mul(-4,b6),mul(4,x),mul(-2,y),neg(O))),mul(-12,q,x),mul(add(mul(2,q,sq(b)),mul(X,s)),add(mul(4,Y),mul(6,X,sq(b)),mul(-32,b4)))),
 P=add(mul(-3,Z,b6),mul(24,V,add(y,x,mul(-4,b6))),mul(24,q,x),mul(6,s,sq(X),sq(b)));
 return [E,add(E,P,neg(mul(H,add(mul(16,add(q,s)),mul(rat(7,10),Z))))),add(E,neg(P),mul(-120,add(mul(q,add(mul(4,b6),x)),mul(s,add(b6,x)))))]}
console.log('tail',cover(far,3,cut,37));function core(t,side){let f=x=>Array.isArray(x)&&x.length===3?x:[I(x),I(0),I(0)];
 let sum=(...xs)=>[0,1,2].map(i=>add(...xs.map(x=>f(x)[i]))),prod=(...xs)=>xs.map(f).reduce((a,b)=>[0,1,2].map(i=>add(...a.slice(0,i+1).map((x,k)=>mul(x,b[i-k]))))),sqj=x=>prod(x,x),cube=x=>prod(x,x,x);
 let z=[t,I(1),I(0)],Z=sqj(z),b=div(1,add(cut,neg(t))),k=[b,sq(b),cu(b)],l=sum(2,sqj(k)),p=sum(sqj(l),prod(-2,cube(k))),s=span(base([t[1],t[1]]),base([t[0],t[0]])),S=[s,neg(mul(l[0],s)),div(mul(p[0],s),2)];
 let x=prod(-1,z,l),y=prod(Z,p),o=prod(cube(z),sum(prod(-1,cube(l)),prod(6,l,cube(k)),prod(-6,sqj(sqj(k))))),V=sum(1,prod(-1,S)),H=sum(2,prod(-1,x));
 let E=sum(prod(Z,sum(1,x)),prod(8,V,sum(-4,prod(4,x),prod(-2,y),prod(-1,o))),prod(S,x,sum(prod(4,y),prod(6,x),-32))),P=sum(prod(-3,Z),prod(24,V,sum(y,x,-4)),prod(6,S,sqj(x)));
 let n=sum(E,P,prod(-16,H,S)),g=prod(Z,H),gap=add(E[0],neg(P[0]),mul(-120,s,add(1,x[0]))),common=[E[0],gap,n[0]];
 return common.concat(side?[mul(side,add(mul(n[1],g[0]),neg(mul(n[0],g[1]))))]:[add(mul(n[2],g[0]),neg(mul(n[0],g[2]))),add(mul(1000,n[0]),mul(-106,g[0])),add(mul(107,g[0]),mul(-1000,n[0]))])}
for(let [a,b,k] of [[1500,1564,-1],[1564,1565,0],[1565,2000,1]])console.log('core',cover(z=>core(z,k),rat(a,1000),rat(b,1000),4));function joint(z,T){let B=add(cut,neg(z)),k=div(1,B),l=add(2,sq(k)),S=span(base([z[1],z[1]]),base([z[0],z[0]])),Z=sq(z),m3=cu(k),m4=sq(sq(k)),D=mul(Z,range);
 let [s,s1,s2,s3]=T===1?[span(0,1),span(0,4),span(-32,32),span(-850,850)]:[T===2?1:0,0,0,0];
 let u=add(S,mul(D,s)),x=add(mul(-1,z,l,S),mul(D,add(mul(2,s),mul(z,s1)))),
 y=add(mul(Z,S,add(sq(l),mul(-2,m3))),mul(D,add(mul(2,s),mul(4,z,s1),mul(Z,s2)))),
 o=add(mul(cu(z),S,add(neg(cu(l)),mul(6,l,m3),mul(-6,m4))),mul(D,z,add(mul(6,s1),mul(6,z,s2),mul(Z,s3)))),
 f=mul(sq(Z),S,add(sq(sq(l)),mul(-12,sq(l),m3),mul(24,l,m4),mul(12,sq(m3)),mul(-24,m4,k))),V=add(1,neg(u));
 let A=add(mul(-4,u),mul(4,x),mul(-2,y),neg(o)),B1=add(mul(4,y),mul(6,x),mul(-32,u)),J=add(mul(8,V,A),mul(x,B1)),K=mul(8,u,add(u,mul(-2,x))),P=add(mul(24,V,add(y,x,mul(-4,u))),mul(-24,sq(u)),mul(6,sq(x))),
 dj=add(mul(-8,V,add(mul(5,o),f)),mul(-8,x,A),mul(add(x,y),B1),mul(x,add(mul(14,y),mul(4,o),mul(-26,x)))),dk=mul(8,add(mul(x,add(u,mul(-2,x))),mul(u,add(neg(x),mul(-2,y))))),
 j1=add(mul(4,J),neg(dj)),k1=add(mul(4,K),neg(dk)),E=add(J,mul(Z,add(u,x))),dE=add(dj,mul(Z,add(mul(2,u),mul(4,x),y)),mul(-4,E));
 return [...[J,add(K,neg(J)),K,P,add(mul(2,K),neg(J)),E].map(a=>div(a,sq(Z))),j1,k1,add(mul(2,k1),neg(j1)),dE]}
for(let [a,b,n,T] of [[150,155,25,0],[155,200,225,0],[200,300,100,1],[300,800,50,2]]){
 let box;for(let i=0;i<n;i++){let end=k=>rat(a*n+k*(b-a),100*n),row=joint(span(end(i),end(i+1)),T);
 box=box?row.map(([l,h],k)=>[l<box[k][0]?l:box[k][0],h>box[k][1]?h:box[k][1]]):row}
 log('row '+a,box.slice(0,a==150?10:6),6)}
let s79=I(0);for(let i=1;i<80;i++){
 let a=rat(i*i,20000-i*i),b=sq(a),h=div(1,mul(23,add(1,neg(b))));for(let j=21;j>=1;j-=2)h=add(rat(1,j),mul(b,h));
 let z=add(start,mul(a,h)),t=root(add(2,mul(2,z))).map(x=>x/(10n**17n)*(10n**17n));s79=add(s79,div(t,mul(rat(2003,10),sq(z))))}
log('excursion',[s79,mul(sq(s79),rat(224,22))],13);
let c=22424/2025,a=1818068947/648000000,d=128/27,b=3214409/540000;
for(let r of [1,5,9.058,9.07,10])console.log(r,[c-9*a/31,c-a/r,d+b/r,28836*Math.PI*r/5,360*r*(c*r-2395148947/648000000),360*r*r*(c+a)].map(x=>x.toFixed(5)).join(' '));
console.log('crossover',(28836*Math.PI/5/(360*(c+a))).toFixed(8));
```

Observed output:

```text
grid 486
base 5438791796:5439431260 15444908069:15447190243 26427445166:26431992462
throat 1360041375:1360069633 3849553375:3849653845 6608820540:6609021480
I 5405426501930:5405657209692 547332648831:548539222291 31938007805:32032994495 14440016300293:14459259028809 403406014486:404940711086
M direct, M parts, B, C -4858324561:-4856887279 -4880438598:-4832549974 -14119919004:-14095736709 30330560:32032995
q,h,q1,h1,endpoint -64791375469:-64781396147 171082538319:171138826529 338541995:375373289 78155555598:78332994233 5228:5799
fixed signs 251428:282299 -11773:-11135
switch 902
switch 632
gap -168388508:-168388507 -574410680:-574410679
tail 142
core 25
core 177
core 57
row 150 4513736:8378923 2592458:3748401 8167977:11086241 5599068:6058200 11503147:14157752 3716769:7493703 482481321:718170415 440161663:514106467 299292656:407090884 -702620576:-465640392
row 155 517838:4746298 -581815:3804826 607618:8186156 3378969:5803088 28127:11945060 33322:3958694
row 200 77947:1822424 -1664894:-56429 3126:611013 348604:3585588 -1560583:553446 49682:1658557
row 300 -7:731888 -729773:7 -1:3273 -29:434679 -727658:7 -7:710365
excursion 3433773540772:3433773540773 12005178924390:12005178924391
1 10.25903 8.26792 10.69335 18118.19315 2655.85059 4996.52719
5 10.25903 10.51245 5.93126 90590.96576 93009.03070 124913.17982
9.058 10.25903 10.76384 5.39791 164114.59357 315027.98319 409951.88532
9.07 10.25903 10.76425 5.39704 164332.01189 315879.22038 411038.80986
10 10.25903 10.79301 5.33600 181181.93152 385342.50585 499652.71928
crossover 3.62615722
```

**Final lock:** correctness only, R22 v9 `cfe0c3bb4eccfc69bf0becd8cee9b186d30d09891e3b3fa140b6e3f9743859a7`. Support the scoped paper; correct the separate E1 certificate on the reviewed evidence version. Hold submission under M3. Reopen affected evidence on changes; obtain both fresh roles on new draft bytes.
