<!-- review: correctness 0e823e30e2a19ec1fe6e65b4c645314400e27ff1da97424baa06f92625fe40e1 -->
# R21 · Correctness review of *One positive kinetic law for a pulsed shift and four signed loadings*

## Abstract

**Independent agent verdict on v6 [1]: the scoped mathematics passes; hold submission.** Not peer approval or a Lean replay. On $(-1,121)\times\mathbb R^3$ with slope $-10^{-3}$ and $\rho=\mu/10^4$, I recover the necessary $\mu<7.2\cdot10^{-8}$ and sufficient separate loadings $h=10^{-22},\epsilon=10^{-5}$ through $1.9\cdot10^{-12}$ for the specified extensions. At $\mu=5\cdot10^{-13}$ and $L/\ell_P=3\cdot10^{17}$ I obtain on-point magnitude $7.73414\cdot10^{-42}$ numerically and central relative derivative $2/225$; uniform relative edge tests fail. For the operational sine window a fixed spatial probability cancelling along drifts tending to zero needs radius at least $.05$, with precisely the stated equality laws. For **one** drift in the necessary range I prove the separate P12t.24g handoff below: the minimum is instead a forward axial contact between $.02499$ and $.024999$. Neither aperture result is certified by the exported roots.

| Symbol here | Meaning |
|---|---|
| $j,g,N,b,\omega$ | operational metric, Einstein metric, operational normal, shift coefficient, log conformal scale |
| $a,\Omega,L,\ell_P,M_*$ | positive slope magnitude, conformal factor, physical coordinate unit, Planck length, reduced Planck mass |
| $m,\mu,\rho,h,\epsilon$ | generic drift, on drift, launch radius, selector coefficient, probe magnitude parameter |
| $A,B,T,D,e_1$ | launch and receiver marks, chart time, translated distance, positive axial unit vector |
| $\Pi,c_n,k,R,\mathbf y$ | packet kernel, its moments, angular frequency, spatial support bound, receiver displacement |
| $z,F_0,Q_\mu,R_\mu,\lambda$ | distance offset from 120, oscillatory factor in offset coordinates, axial secant, first axial zero, interpolation fraction |

Equation and section numbers refer to [1] unless qualified. Issue IDs follow [2–5]; all findings refer to the marker bytes.

## 1. Specification, propagation and support

**R21M3, R21v2M1 — addressed, §§1–4, 6.** I compared [6] Challenge 8–185, 198–240 and [7] 266–310 with their submitted sources. The common declarations through Loaded agree after deleting comments and whitespace; each root statement matches its own Main. The displayed inverse and determinant give the exported coordinate arrays: the selector flux carries $h\Omega^2$, the probe flux just the inverse operational metric. The target derivative is at fixed material point, entrywise. In [7] Mission.one assumes Inputs and positive loadings for the mission and exports the general mixed bound; its differing extensions need not differ on the slab. In [6] comparison has **nonnegative** drift, equal displacement and time derivative, an interior forcing time but a closed spatial inequality. The second conjunct takes **real** drift, smooth compact velocity and zero displacement, with a globally smooth extension solving the equation only on the slab. The third fixes one entire law before both Booleans. The plateau extends through $t<122$; the flat sample needs positive distance and $0<t\le120$. The seed calibration, marks, clock, point minima, off-ball exclusion, signed samples and lower half of (10) are included. Not the upper estimate, all mixed bounds, material Euler equations, rider, extensions, numerical choices, (10a) or (15)–(27).

Main 4260–72 uses a cap (absolute supremum and supremum of absolute value agree by monotonicity of the pulse). Main 6126–49, 6443–44, 6520ff., 7097–7152 and 7170–7238 first provide the ingredients, take a minimum with half the positivity tolerance, solve anew, trim and then fix one pair. Calling complete at the cap is not choosing the final drift. This avoids circular dependence on small-packet gradients.

For (5) transport of the normal derivative gives the negative divergence correction $-b_xV$ and negative forcing. The active left and right **distances** have material derivatives $mI'-b$ and $b$; squaring and subtracting both makes the gap decrease at least at rate $2(T-w)$. This dominates the spatial flux, including at endpoint changes by $C^1$ regularity. Each of three shift terms costs at most its derivative bound times the energy, and the value term at most the energy. Damping leaves a strict negative multiple wherever energy and weight are positive; the boundary terms vanish and continuity recovers the tip. This gives an enclosure, not an integrated trajectory.

In (6) spatial projection commutes with differentiation, **not** multiplication. Commuting derivatives of the gradient produces the lower row $-(\nabla b)\partial_xW_n$. The real energy pairing cancels the free differentiated terms and bounds rather than cancels the displacement pairing. One grade for the tail and one for the operator give the stated two-grade loss. Smooth compact periodized data give all those grades; polynomially weighted summability passes the modal equations and their time derivatives. No projected support is assumed. Main 3124–42 and 3183–3201 extend in time first. For $R_0+|t|<r<D_{\rm box}$ the backward flat cone stays beyond $R_0$ and below $D_{\rm box}+122<2D_{\rm box}-R_0$. Scaling even by negative query time squares the flat residual multiplier. This yields the collar before spatial extension. Independently [8] §1.1, Definition 5.1, Example 5.2 use past-directed temporal gradient and positivity on the cone of $dt$; the least eigenvalue here is $\xi_0+b\xi_1-|\boldsymbol\xi|$. Theorem 5.3 on earlier slices gives the strict-time implication, not just support closure in Corollary 5.4 (12). Corollary 5.5 and Theorem 5.6 apply to the smooth symmetric rows on the global Cauchy slices; the gradient defect has homogeneous transport.

**R21M1, R21v3M1, R21v2M4 — addressed, §3.** The angular wave residual of $t$ times the seed is $t^{-1}$ times its angular Laplacian for $t\ne0$; integrate then continue smoothly. The even primitive of the odd integrand in (8) gives a smooth even radial lift before trimming. Only launch velocity is radial: at on point time $B$ responds but the opposite point at $x=-220$ does not. A forced discrepancy must be on or outside the core during the pulse. Incoming and outgoing inequalities give $-1\le x\le2.5$, squared radius at most $134$ even for the closed small aperture. Thus the positive-response infima from launch precede the point minima by $\rho$, with zero at contact. The late central endpoint saturates both aperture offsets: strict on everywhere iff radius below $\rho$, off silent everywhere iff at most $\mu-\rho$. Restricting the moment to $[\rho/4,\rho/2]$ gives $3\rho^2/32$ before the bump and inverse-distance factors, hence (10a), including point masses. Projecting causal curves contracts transverse displacement; the drift integral has the required derivative. Negative $m=-1/2$ violates the mixed increment order even on the null axis, and a negative launch radius cannot be taken out of its square unchanged. Both restrictions are now present.

## 2. Setting contrast

**R21v5M1, R21v5P2 — addressed, §5.8.** At $120<T\le120.5$ the proof, not the root, still works: the moving weight misses the box sides, and $2.5^2+20.6^2-16.5^2=158.36<289$. Compare with the untrimmed translate. The radial integral supplies two powers of $\rho$, the time change a third. Interchanging integrals gives $c_{2n}=\int_0^1 u^{2n+2}E(1-u^2)du/(2n+1)$ and zero odd moments. [9] (5)–(7) uses displacement with zero velocity and differentiates time times the mean. Here the $T$ weight removes the denominator, whereas constant and quadratic weights give opposite strict signs since $c_0-\rho^2c_2/D^2>0$. Reweighting by Einstein time gives $T-aT^2$ and positive contrast under common normalization. The bounded derivative in (23) and distance drop in $(.99\mu,\mu]$ give sharp $O(\epsilon\mu^4)$ for fixed windows, not a lower bound for every window. The constant-window normalized estimate using 119 in both denominators is below $1.36\cdot10^{-71}$ at the example.

Uniform convergence of the differentiated average on the axial diameter forces $(\mathfrak w(D)/D)'=0$ under the pointwise little-oh hypothesis; compact sub-balls avoid leakage in the converse. At one center subtract the linear multiple of $T$ without changing normalization. The first surviving jet has the proposed sign because $|-1+\xi/10^4|>|\xi/10^4|$. A positive right-sided flat addition is missed on and seen off, so even infinite-order agreement need not give equality.

**R21v5M2, R21v5P3, R21v6M1 — pass, §5.9, P12t.24–24f.** Evenness leaves a positive cosine factor in (24). Replacing polar cosine by distance gives (25) even for a sphere enclosing the source, with lower endpoint the absolute difference. This is the multiplicative mean [10] (1),(4)–(5) in dimension three for the oscillatory term only; division in (2) fails at the zero. [11] Example 2.3 concerns all congruent copies of a domain, not weighted axial translates. Radial smoothing contributes a second strictly positive multiplier at bump radius $.005$. The density is positive precisely on the open annulus, not its boundary. The signs at $.04,.05,.06$ are negative, zero, positive. Both polarity readings survive.

For a **fixed** probability, local uniform convergence in complex distance follows by bounding the polynomial argument in (26) on each compact set. Removing strictly positive prefactors, accumulating zeros make the entire average constant, then zero by real-axis decay. Evaluating at zero rules out any inner mass at outer bound $.05$. This continuation is of a function, not of physical support. On the boundary, differentiating $4z'\mathfrak G''(z')+6\mathfrak G'(z')+\mathfrak G(z')=0$ repeatedly gives coefficient $4n+6$ on the next derivative; the integrating factor in (27) is correct. Positivity below the first zero propagates strictly to every higher signed derivative **at** that zero. The power-$n$ distance coefficient therefore fixes the longitudinal moment of order $n$ after lower ones. Compact moment determinacy gives uniform projected cosine, not uniform area: concentrating azimuth on a single meridian is a counterexample to the latter. Two thin radial annuli straddling the zero give the smooth infimum, unattained. For a single $0<\mu\le.01$ the negative-offset derivative test at $-.0255$ has $kD|\cos(kD)|>200$ versus a sine of modulus at most one. Two small bumps provide opposite signs and hence exact cancellation below $.026$. No joint existence up to $.01$ follows.

### R21v6M2 · P12t.24g, separate handoff only

**Proved analytically for $0<\mu<7.2\cdot10^{-8}$, not a v6 or comparator claim.** Put $k=20\pi$, $F_0(z)=\sin(kz)/(120+z)$ and $Q_\mu(R)=[F_0(R)-F_0(R-\mu)]/\mu$. The minimum cancelling radius for a probability is the first positive zero $R_\mu$ of $Q_\mu$. Only the mass at $R_\mu e_1$ attains it. Smooth probability densities have the same **unattained** infimum.

Indeed the secant is the mean of $F_0'$ on the interval. On $[-.025,.02499]$ the derivative is positive: at nonpositive offset use the signs of cosine and sine; at positive offset $k(120+z)\cos(kz)\ge120k\sin(.0002\pi)>1$. On $[.019,.025]$ it is strictly decreasing, since
$$
(120+z)F_0''(z)=\big[-k^2+2/(120+z)^2\big]\sin(kz)-2k\cos(kz)/(120+z)<0.
$$
At $R=.024999$ the whole averaging interval has phase within $.000068$ of $\pi/2$, so $k(120+z)\cos(kz)<.52<\sin(kz)$. This proves existence, uniqueness in the bracket $(.02499,.024999)$ and absence of any earlier positive contact.

For $\|\mathbf y\|\le R_\mu$ let $z_-,z_+$ be the off and on offsets. Then $z_->z_+>-.025$, and the polarity-corrected contrast has sign **opposite** that of the mean of $F_0'$ on $[z_+,z_-]$. If $z_-\le.020$, that mean is positive. Otherwise $z_+\ge z_--\mu>.019$. Triangle inequality separately bounds the two endpoints; hence
$$
(1-\lambda)z_-+\lambda z_+\le R_\mu-\lambda\mu\qquad(0\le\lambda\le1),
$$
strict throughout except at the forward tip. Strict decrease of $F_0'$ now bounds the mean below by $Q_\mu(R_\mu)=0$, strictly away from the tip. This handles unequal off/on chord lengths without assuming radial symmetry. Positivity of the measure forces concentration on that single zero. For every larger allowed bound take a forward axial point just past contact and the center: their contrasts have opposite signs on small open balls strictly within the bound. Mix smooth probability bumps there in inverse proportion to absolute contrast. The computation below avoids subtracting two nearly identical sines; the final test drift is the ceiling used as a numerical endpoint, not a joint witness.

## 3. Reduction, budgets and extensions

**R21P3, R21v3P3, R21v2P1, R2, R5, S10b/.6 — addressed, §§4–5.3.** The flat residual of the two probes can differ only from the wall region after 100, with less than 21 remaining; thus outside the selector plateau the branches agree locally. The gate interpolates squares, and neither derivative subtraction is windowed. Vary before identifying material fields: scalar Hessians cancel in (15), leaving the target derivative, including $-F'(\Phi^0)(\partial\psi)^2/2$ for the time field. The two auxiliary equations then leave contracted Bianchi paired with the identity material differential. This proves the remaining four equations on these graphs only.

In $(-+++)$ the four material scalars, selector and probe have negative action sign with positive target; no potential, cosmological, anomaly or finite counterterm, quantum species prescription or order reduction. With $c=\hbar=1$, $M_*^2=1/(8\pi\ell_P^2)$, orthonormal curvature scales as $L^{-2}$ and stress as $M_*^2/L^2$, i.e. $1/[8\pi(L/\ell_P)^2]$ in Planck density units. Exterior density $3M_*^2a^2/(L^2\Omega^4)$ has infinite proper-volume integral. **R21v5P1** remains an optional separate diagnostic [4]: the launch probe alone integrates to $\epsilon^2(L/\ell_P)\rho^3\int_0^1 x^2e^{-2/(1-x^2)}dx/4$ in Planck energy, about $7.17\cdot10^{-45}$ for (20b), not additional total energy because the material block compensates.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Each material, selector and probe stress and sum in $g$, also off shell | yes | yes | yes | yes |
| Either slab $G[g]$ and corresponding zero residual | yes | yes | yes | yes |
| Off $G[j]$, both domains | yes | yes | yes | yes |
| On $G[j]$, both domains | no | no | no | no |
| Both continued $G[g]$ and their $G[g]-T_E/M_*^2$ | no | no | no | no |
| Unspecified operational matter, quantum split and related residual | unknown | unknown | unknown | unknown |

Diagonalization gives null and trace-reversed timelike squares and half-sum-of-squares density bounding flux. One negative null contraction defeats all four global tests by timelike limits. Subtracting nonnegative kinetic null stress cannot repair it. A difference without a matter realization is a residual.

**R21M2, R21v2M2, R21v3M2 — addressed, §§5.3–5.4.** My frame contraction below includes the bracket term. The wall normal and forward null values are $-4\mu^2$ and $-16\mu^2-8\mu/35$ operationally. At quarter time the transverse mixed correction is $\omega'b_y$; at quarter radius the background on $(N,e_1)$ contributes $ba^2/\Omega^2$ before subtraction. Axially the spatial correction is $a^2/\Omega^2+3\omega'b_x$. The rational lower bound on the drift coefficient before quadratic loss exceeds 14.19. Peak speed $2\mu<1$ first excludes the large branch, then $B_{\rm w}>13.89$ gives the necessary $7.2\cdot10^{-8}$ or $2.25\cdot10^{-9}$ under the entry budget. These are not maxima. Projecting the differentiated odd integrand on $1,\sqrt3\nu$ gives the sharp weighted gradient bound at the center, maximum at reciprocal argument $(3+\sqrt7)/2$. The rank-one criterion is necessary only after charging the selector. The upward sum below divided by $5\cdot10^{14}$ is below $.14887$ (increasing integrand, truncated positive denominator series, integer ceilings). Together with $\epsilon<.003137$ this gives the universal $5.05\cdot10^{-29}$ point ceiling.

**R21v2E1, R21v3P4, R21v3P5, R21v3M3 — addressed, §5.4.** The common recipe sees launch $C\ge1.9785$ and the origin taper $a/2+4t_c(1-at_c)>615$. At fixed ordinate 332.6 the cap transition lies wholly above 11; reflection replaces it by its midpoint. Differentiating at fixed position gives $|q_t|\simeq1454.67$. These last two samples are extension-specific, not slab costs. Equation (12) then forces $\epsilon<1.216\cdot10^{-7}$ and magnitude below $4.72\cdot10^{-36}$. Gains above 34 and 82 compare that recipe, not arbitrary tied loadings.

For sufficiency the frame counts $1348,1608,1316$ and conformal correction fit $1700|m|$; basis changes and background cost at most $(9\cdot1700\cdot1.002^2+6a^2)|m|$ after scaling. Third spatial shift partials cost at most $2\mu(20000+600/17+12/17^2)<10^{-6}$. For the stated global linear waves the ten weighted spatial rows have commutator spare powers $(\rho/4)^{j'-1}$ for $j'\ge1$ hits on transport and $(\rho/4)^{j'}$ for the zero-order map. The latter norm costs $\sqrt3$ by block orthogonality. Thus $1/2+\sqrt{10}(3+4\sqrt3)<33$ for one pulse. Twice the multi-index weight minus the squared isotropic weight is $1+\sum_i(\rho\xi_i/4)^4$; the displacement reciprocal pole is integrable in three dimensions. The calculated bounds below leave room for the $8000\rho$ trim loss. The scaled costs $(3.04,1,2.89)\cdot10^{-8}$ fit individually below $a^2/32$. The slab minimum eigenvalue is $h$ ($\simeq3.125\cdot10^{-44}$ or $10^{-22}$); whole-target infimum zero. Small $h$ can enlarge canonically normalized selector interactions. Launch positivity and (20b) sandwich the point and shrinking-aperture suprema at order $\mu^2$ **varying the law**.

**R21P1, R21v2P2, R3, S10d/.1 — addressed, §5.5.** The calculation tests (21) jointly, including the linear null term. At packet radius 15 Planck lengths both laws pass the listed 1% tests. The untied point bounds round out to $[3.43\cdot10^{-42},1.92\cdot10^{-41}]$. Neither the velocity ratio nor the operational wall ratio stays bounded from within its edge: the squared logarithmic slope diverges quartically in the respective edge variable. No ratio at zeros, no global wall bound inferred from samples.

**R21v2P4, R21v3P2 — addressed, §5.1.** At $B$ the untapered polar integral gives the signed step starting at 10 and saturated at 11. Changing setting is distributed preparation; changing polarity is stress-invisible. Mark clocks differ from fixed interior clocks by the shift-dependent factor along the latter, $\sqrt{1-b^2}$, and Einstein intervals add $\Omega$. The rider's offset $\mu/2>\rho$ misses both settings; no detector or late choice.

**R21P2, R21v2M3, R21v2P3, R4, S10.7 — addressed, §5.6.** Longitudinal saturation gives achronality on every axis segment. Both affine measures reach both slab cuts finitely; the slab extends. Bounded speed gives Cauchy slices, the logarithmic speed bound prevents interior endpoints, and conserved momentum on the two tails gives divergent causal affine lengths. Only for these smooth time-oriented globally hyperbolic timelike complete continuations does [12] Theorem 1 imply same-dimensional continuous inextendibility. The Einstein null sample at 123.25 is negative; integration by parts on the complete axis leaves $-2\int(\Omega')^2/\Omega^4\,dt$, not a loaded ANEC violation. Reciprocal convexity limits affine reach to 679.151439 in the fixed-cone chart, not in arbitrary extensions. The radius-2000 launch sphere has expansions $-.001,-.003$. [13] §1 reverses both curvature order and Ricci contraction; Remark 1.2(a,b) gives the pointwise $C^2$ condition and averaged mean curvature pairings minus half those expansions. With continued achronality, noncompact Cauchy surface, time orientation and null convergence, Theorem 1.1 forces some future null incompleteness, not necessarily on axis.

## 4. Comparisons and release record

**R21M5, R21P4, R21v3P1 — addressed, §5.7.** [14] end §I, §II (1)–(6), Ricci after (10) already has this signature, curvature, unconstrained Ricci action with $1/\kappa=M_*^2$, identity solution and invertible Bianchi inference. [15] changes the covariant variation from plus to minus in v2 (3); tracing (16) with vanishing multipliers and potential gives coefficient $-M_*^2\operatorname{Ric}$ in the plus-kinetic notation, avoiding undefined off-diagonal division in (19). No inference from (21)–(22). [16] (2)–(10),(18)–(19) has moving center, ADM shift $-b$, opposite extrinsic curvature and density in stress units. [17] (2.2)–(2.3), Theorem 2.4, text after Corollary 2.5 and §4 Corollary 4.1 fix causal evolution and localize changes; projected density and momentum do not determine reflected scalar data. No priority for reconstruction, propagation or the mean theorem.

**R21M4, R21P5, R21v2E2, S08e/S10e/.8 — addressed.** The grade, radial variable, intermediate time, wave, path drift, increment, index sets, deformation, material block, box and clock conventions are distinguishable; the new distance-series symbols have separate entries and references are numbered. **R6, R7, S10a/.2** decline hemisphere extension and merger: full Euclidean slices and a classical loaded graph. **R9, S10c/.3/.10** separate framing passes. **S11a,b/S10.9** no vacuum, order reduction or Jordan gravity hypothesis here. S01–04, S05b–d, S08a–d and R10–19 concern other drafts, not adjudicated.

**R21M6 — attribution correction passes. R21P6, R21v3M4, S05a analogue, S12b/S10.4 — static mapping and independent reduction pass; replay open. R21v2P5, R21v3P6, R21v5M3, R1 — hold.** I compared public HTTP bytes [18] with original exports and the candidate checkout. The four backfill sources match. At v3, v4 and v5 all 18 files per snapshot match, including seven inputs per project matching both checksum lists and receipt maps. Public path and commit metadata give this order (SHA-256 prefixes; full values in [1] §6):

| Revision | Commit prefix | Draft | Reports newly added in that commit |
|---|---|---|---|
| v1 | a1d557c7, child of 8c403a4e | 3edc85796c347a6e | 1–2, revision requests |
| v2 | 765f4876, parent 1e9312c8 still v1 | f6cfc38a83a70756 | 3–4 |
| v3 | 39b544fb | 939c8f749dc31a66 | 5–6 |
| v4 | e86e4b11 | 0929bb01ef70c825 | none |
| v5 | 87deb285, parent 47f542b5 still v4 | 8b9dbe44f9723e4c | 7–8 |

All eight public v5 reports match originals, including [3]. Public main returned v5, not this v6. Attempts 195 error → 196 proved → 162 and 208 proved → 177 are reported history [2,4], not authenticated runs. Both plain receipts record accepted, exit 0, nanoda and lean-default. Challenge against Main only for Mission.one and Mission.positive_realized respectively; permitted axioms Classical.choice, Quot.sound, propext. SHA-256 in Challenge / Main / receipt order:

- 162: c02b3df80d7a41e55ea305e21cd23e7db7016d3e231bcd81bd5d20acd9f780a0 / c2758a1f5813f5a7699038a3bce609daead784bb5ebfe5f960586756ad3bc22c / 657195baa586f30cb4abafb035beb5fcc9fea7d7753a491b664412da7a640b70.
- 177: 8e6c30a2d229137e1b44aac159ca3d49a923ee7a1f81a3c417f38978f2407679 / 95b9f521d5d4aa88d3844cb137115a874fda5c8eae1c6b3cda4d51d6d79f1a66 / ed9b4faa457d8650df3ffcb63c30e7b1f6c526de678da2debc87e0722b3d04ce.

Lean v4.35.0. Both manifest package arrays agree and all nine resolved commit IDs returned matching public metadata: Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679 (Lake request and export HEAD, versus inputRev v4.35.0), plausible dfa4f38190, LeanSearchClient d6b4c7be5b, importGraph a41f0e9a4d, proofwidgets df72b022e5, aesop 4a174c490d, Qq dce0ad79c4, batteries 66e469188f, Cli c24fe6078c. Full pins [6–7]; [19] matches (3). This does not resolve the historical warning. Original failures, logs, caches and dependency checkouts are internal-only or unavailable, not replayable from this evidence [20]. Require public candidate byte and parent checks and a separately authorized independent clean comparison with actual dependency and checker versions, configurations, logs, exits and warning reconciliation.

**R21v2M5, R21P7, R8, S12a,c/S10.5 — open for v6.** Reconcile a separate same-digest physics assessment and calculation with this one. Require a dated human QFT-on-curved-spacetime specialist review and resolution of objections before submission.

## 5. Independent calculation

Run as **bun check.js** with both blocks below concatenated in check.js. Executed in isolated Bun 1.5.0 JavaScript; no dependencies or evidence code. First block: use the orthonormal frame $(N,e_i)/\Omega$. Its only independent brackets are $[E_0,E_i]=-(b_i E_1+\omega'E_i)/\Omega$. Remove the common inverse scale; c is the resulting bracket, gamma twice the Koszul connection, deriv restores the derivative of the removed scale. Contract curvature including the noncoordinate bracket. The comparison array is twice (16)+(18) in the unscaled frame, expanded into axial and transverse entries. The jet rows encode $(\omega',b_x,b_y,b_z)$ and derivatives along $N,\partial_x,\partial_y,\partial_z$. First-jet pair sums of positions $1,3,9,27$ are unique and below second-jet slots 60–69. Each coefficient is far below the $2^{32}$ radix (at most 16 contracted index pairs of products of sums of at most six units), so zero discrepancy checks polynomial coefficients exactly.

Second block: stable axial secant numerator after removing positive factors, bisection in the proved bracket; Simpson integrals with zero upper endpoint; direct midpoint angular derivative normalized by the center derivative at zero drift versus sinc; point lower, on-point estimate, upper and aperture lower, absolute derivatives and probe energy for each choice; off normal, two operational samples and central ratio; transverse and axial coefficients and continuation null sample; trim edge, derivative and packet maximum; integer upper sum; energy, row, displacement and selector constants. Only the integer sum and tensor comparison use exact arithmetic. Tiny angular remainders do not prove a zero.

~~~js
{
const x=n=>1n<<BigInt(32*n), ids=[0,1,2,3], s=i=>i?1n:-1n
// Rows: jet values, N derivatives, x,y,z derivatives
const jet=[[27,1,3,9],[60,61,62,63],[0,64,65,66],[0,65,67,68],[0,66,68,69]].map(row=>row.map(n=>n?x(n):0n))
function c(d,i,j,l){
 if(i>j)return -c(d,j,i,l)
 if(i||!j)return 0n
 return -(l===1?jet[d][j]:0n)-(l===j?jet[d][0]:0n)
}
const gamma=(i,j,l,d=0)=>c(d,i,j,l)+s(l)*(s(j)*c(d,l,i,j)-s(i)*c(d,j,l,i))
const [w,p,q,r]=jet[0],[W,h,u,v]=jet[1],Q=q*q+r*r,
 A=2n*(W+2n*w*w+p*w), B=jet[3][2]+jet[4][3]
// Twice Ricci in the unscaled operational frame; upper triangle
const want=[[-2n*(h+p*p+3n*W+p*w)-Q,B,-jet[2][2],-jet[2][3]],
 [0,2n*(h+p*p+2n*w*p)-Q+A,u+2n*(p+w)*q,v+2n*(p+w)*r],
 [0,0,q*q+A,q*r],[0,0,0,r*r+A]]
const deriv=(a,i,j,l)=>gamma(i,j,l,a+1)-(a===0?w*gamma(i,j,l):0n)
let errors=0
for(let i of ids)for(let j of ids){
 let t=0n
 for(let k of ids){
  t+=2n*(deriv(k,j,i,k)-deriv(j,k,i,k))
  for(let l of ids)t+=gamma(j,i,l)*gamma(k,l,k)-gamma(k,i,l)*gamma(j,l,k)-2n*c(0,k,j,l)*gamma(l,i,k)
 }
 if(t!==2n*want[Math.min(i,j)][Math.max(i,j)])errors++
}
console.log('frame discrepancies:',errors)
}
~~~

~~~js
{
const {PI,cos,sin,exp,sqrt,E}=Math, k=20*PI
const emit=(...a)=>console.log(a.map(t=>t.toPrecision(10)).join(' '))
for(const m of [5e-13,1.9e-12,7.2e-8]){
 const l=k*m/2, F=r=>{let z=r-m/2;return k*(120+z)*cos(k*z)*sin(l)/l-sin(k*z)*cos(l)}
 let lo=.02499,hi=.024999
 for(let j=0;j<48;j++){let r=(lo+hi)/2;if(F(r)>0)lo=r;else hi=r}
 emit(m,F(.02499),F(.024999),lo)
}
function integrate(f){let n=2048,y=f(0);for(let i=1;i<n;i++)y+=2*(1+i%2)*f(i/n);return y/(3*n)}
const g=t=>exp(-1/(1-t*t)), c=integrate(t=>t*t*g(t)),d=integrate(t=>t**4*g(t)/3)
emit(c,d,c/14400e12,-k*c/120)
for(let R of [.04,.05,.06]){
 let a=R/120, n=4096, s=0
 for(let j=1;j<=n;j++){
  let u=(2*j-1)/n-1, e=a*(a+2*u), b=sqrt(1+e), ang=120*k*e/(1+b)
  s+=(1+a*u)/(1+e)*(cos(ang)-sin(ang)/(120*k*b))
 }
 emit(R,s/n,sin(k*R)/(k*R))
}
const m=5e-13,r=m/1e4,L=3e17
for(let e of [sqrt(1e-6/(32*(1+1e36))),1e-5]){
 let h=e*r*r
 emit(h*exp(-4/3)/1920,h*integrate(t=>t*g(t))/(2*(120-m)),h/E/(4*(120-m)),h*exp(-4/3)/2560)
 emit(e/E/L,2*e/E/r**2/L**3,e*e*L*r**3/4*integrate(t=>(t*g(t))**2))
}
emit(3e-6/.879**4/L**2,4*m*m/L**2,(16*m*m+8*m/35)/L**2,2/(r*L)**2)
const p=1/(1+exp(8/3)),v=p*(1-p)*160/9,D=v*((1-2*p)*160/9-3328/480),o=.89975
const t=123.25,z=1-.001*t*(1-p)
emit(o*o*D-.002*o*v,2*o*o*D-.006*o*v,4*(.001*(p-1+t*v)/z)**2-.002*(2*v+t*D)/z)
const y=332.6,b=sqrt(249999.5-y*y),cap=(36099.5+y*y-b*b)/(2*y),f=(3+sqrt(7))/2
emit(cap-1/(4*y),4*b*(1-.0005*(cap-y+b))-.00025*(b/y-1),(2*f*f-2*f-1)*exp(-f))
let N=0n
for(let i=1n;i<=500n;i++){
 let term=1n,total=1n
 for(let j=1n;j<=14n;j++){term*=i*j;total=total*i*j+500n**j}
 N+=1n+(1000000000000n*term-1n)/total
}
console.log(String(N))
const energy=exp(33e-6)*sqrt(4*PI/3*(E**-2+3*(1.1/4)**2+6*(20/16)**2))
emit(energy,4*energy/sqrt(PI),energy/sqrt(PI),1.5/.876*(3+500*sqrt(3)*2580+1500*(.249/.876+2000)))
}
~~~

Observed output:

~~~text
frame discrepancies: 0
5.000000000e-13 3.738396682 -0.5261601765 0.02499788958
1.900000000e-12 3.738397014 -0.5261598448 0.02499788958
7.200000000e-8 3.755454788 -0.5091020657 0.02499792558
0.03510073838 0.003920599929 2.437551276e-18 -0.01837870364
0.04000000000 0.2338723356 0.2338723209
0.05000000000 1.226761206e-14 3.898171833e-17
0.06000000000 -0.1559149026 -0.1559148806
6.067425907e-59 1.367215883e-58 3.387109994e-58 4.550569430e-59
2.167750396e-40 1.926889241e-42 2.240510937e-78
3.432254403e-42 7.734140978e-42 1.916038756e-41 2.574190802e-42
1.226264804e-23 1.090013159e-25 7.169634998e-45
5.583715023e-41 1.111111111e-59 1.269841270e-48 0.008888888889
7.459604391 14.91726538 -2.483515866
11.04182201 1454.669581 0.5522384399
74432024105890
6.386691091 14.41321835 3.603304587 8963655.671
~~~

## 6. References and evidence revisions

1. [Candidate v6](positive-pulse-realization.md), exact digest in marker.
2. [Six-draft requests](../../logs/002-six-draft-review.md) 4003a69e8c5803a2, [register](../../logs/003-review-requests.md) f7b883ed06451fad; [v1 correctness](positive-pulse-realization.review.md), [v1 physics](positive-pulse-realization.review2.md); [v2 extras](../../logs/20261228T080002Z.md#L202-L203).
3. [v5 correctness](positive-pulse-realization.review7.md) bfb4c2020ab12f17 and [physics](positive-pulse-realization.review8.md) 2cbd4bac8b7bf864.
4. [Pulse review, P12t.24–24c, .25, .26](../../logs/20261230T100002Z.md#pulse-review) 79e525476347cfcf, lines 27–60, 81–129.
5. [Support and history](../../logs/20261230T110002Z.md#receiver-support-without-symmetry) d73789e735c7344e, lines 5–57. P12t.24g reviewed separately as supplied, no frozen publication assumed.
6. [Positive Challenge](../proofs/positive-pulse-realization/Challenge.lean), [Main](../proofs/positive-pulse-realization/src/Main.lean), [177](../proofs/positive-pulse-realization/receipts.json), [pins](../proofs/positive-pulse-realization/lake-manifest.json).
7. [Intrinsic Challenge](../proofs/intrinsic-causal-mission/Challenge.lean), [Main](../proofs/intrinsic-causal-mission/src/Main.lean), [162](../proofs/intrinsic-causal-mission/receipts.json), [pins](../proofs/intrinsic-causal-mission/lake-manifest.json).
8. [Bär v2](https://arxiv.org/html/1310.0738v2), §1.1 and §§5.1–5.3, Definition 5.1 through Theorem 5.6.
9. [Kuchment–Kunyansky v1](https://arxiv.org/html/0912.2022v1#S2.SS2), (5)–(7).
10. [Kuznetsov v1](https://arxiv.org/html/2004.03433v1#S1), (1),(2),(4),(5).
11. [Kow et al. v2](https://arxiv.org/html/2204.13934v2#S2), Example 2.3.
12. [Galloway–Ling–Sbierski v4](https://arxiv.org/html/1704.00353v4#S1), Theorem 1.
13. [Kunzinger–Steinbauer–Vickers v2](https://arxiv.org/html/1502.00287v2#S1), Theorem 1.1, Remark 1.2, curvature conventions.
14. [Vasilić v6](https://arxiv.org/html/1507.03093v6), §§I–II, (1)–(6), after (10).
15. Nashed–Nojiri [v1](https://arxiv.org/html/2402.12860v1#S2.E3) and [v2](https://arxiv.org/html/2402.12860v2#S3), (3) and v2 (14)–(22).
16. [Alcubierre](https://arxiv.org/html/gr-qc/0009013), (2)–(10),(18)–(19).
17. [Low v1](https://arxiv.org/html/gr-qc/9812067v1), (2.2)–(2.3), Theorem 2.4, Corollaries 2.5, 4.1.
18. Public [revision and parent metadata](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/positive-pulse-realization.md&per_page=10), [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs), [v5 tree](https://github.com/benbromhead/alcubierre_metric/tree/87deb2858f9a479ec35da9af662084abfcc28e51/research).
19. [Mathlib SmoothTransition](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L34-L150), expNegInvGlue and Real.smoothTransition.
20. [Export limits](../proofs.md#what-the-archive-establishes).
