<!-- review: correctness f0b4004bce5d8b263eaab5f76d43bbfc816131315fac63223362c9008599b4c2 -->
# R21 · Correctness review of *One positive kinetic law for a pulsed shift and four signed loadings*

## Abstract

**Independent agent verdict on v7 [1]: scoped mathematics passes; clarify one historical attribution; hold submission.** Not a replay or peer review. For the six-scalar construction on $(-1,121)\times\mathbb R^3$, slope $-10^{-3}$ and $\rho=\mu/10^4$, I recover $\mu<7.2\cdot10^{-8}$ necessarily and the separate sufficient loadings through $1.9\cdot10^{-12}$. At $\mu=5\cdot10^{-13}$, $L/\ell_P=3\cdot10^{17}$, (20b) gives about $7.73\cdot10^{-42}$ on point and $7.17\cdot10^{-45}$ Planck energies in the launch probe. Both examples pass the stated 1% tests, not uniform relative edge tests. The positive-distance signs in (5a) are right. For one drift the forward contact in $(.0249978,.024998)$ is sharp. In fact, within radius $.024998$ **more than 97%** of cancelling mass must be in the delayed region, and the minimizing atom also uniquely minimizes the last return time there. The $.05$ result requires a common law along accumulating drifts. None of those aperture refinements is a comparator result.

| Symbol here | Meaning |
|---|---|
| $j,g,N,b,\Omega,a$ | operational and Einstein metrics, operational normal, longitudinal shift, conformal scale and positive slope magnitude |
| $L,\ell_P,M_*$ | chart unit, Planck length and reduced Planck mass |
| $m,\mu,\rho,h,\epsilon$ | generic drift, on drift, launch radius, selector weight and probe loading |
| $A,B,T,e_1,\mathbf y$ | launch and receiving marks, chart time, positive axis and displacement from receiver |
| $D,d_-,d_+,k,f_k$ | distance variable, off and on distances, $20\pi$, and $\sin(kD)/D$ |
| $R,R_\mu,Q_\mu,\alpha$ | trial aperture bound, forward contact radius, forward mean slope and delayed mass fraction |

Other notation and equation numbers follow [1]. Request suffixes M, P and E carry prefix R21; earlier dispositions [2–5] are not proofs.

## 1. Propagation and quantifiers

**M3, v2M1 — pass, §§1–4, 6.** In [6] Challenge 8–185, 198–240 the metric inverse has entries $-1,-b,1-b^2$ in the longitudinal block, determinant $-1$; the two densities reduce to $h\Omega^2j^{-1}$ and $j^{-1}$. The gate interpolates two squares. Positivity is for every target point and selector value; the derivative is entrywise at fixed material point. Comparison assumes nonnegative drift, identical displacement and time derivative, strict intermediate forcing time but closed reach. Linear existence allows real drift and compact smooth velocity with zero displacement. The joint clause constructs one tuple **before** both Booleans. Main 4260–72, 6126–49, 6443–44, 6520–44, 7097–7152, 7170–7238 first get pulse data at the cap, choose below tolerance, solve again, trim and then fix the pair. No circular packet bound. The clock, calibration, point minima, off exclusion, (9) through 120, both signs, lower (10) and silence are exported; the upper estimate, numerical examples, rider, apertures, action argument and extensions are not. In [7] Challenge 266–310, Main 1842–1960 the mission assumes Inputs and positive magnitudes, exports the general mixed bound and changes an extension, not the slab solution.

**R21v7M1 · v6E1 / P12t.27 resolved for correctness, (5)–(5a).** Subtract the waves. Transport of $V$ gives $\operatorname{div}Z-b_xV-P$; transport of $Z$ gives $\nabla V-Z_1\nabla b$. Subtracting $\operatorname{div}(VZ)$ leaves exactly (5), including $-VP$ and $+b_x\mathcal E$. Hold the final observation fixed. Left endpoint velocity $mI'$, right endpoint velocity zero, material velocity $b$: active **outward distances** have rates $mI'-b,b$, not the signs in [4] §1. The latter are inward-offset rates. I agree with [3] §1 and [6] Main 193–231, 276–280, 353–355, 582–596, 678–708. In the current rather than material direction the two unsquared offsets differentiate to $(mI'-b)\mathcal E+VZ_1$ and $b\mathcal E-VZ_1$. This explains the opposite flux signs. The squared positive part differentiates to zero at either switch, including coincidence. With $b=0$ or $b=mI'$ one extra cost vanishes; with collapsed segment at an interior time monotonicity gives zero intervening drift. At the tip the weight itself has zero differential. The gradient norm on the positive gap is twice the distance, so the transport loss dominates the spatial flux. Three coefficient terms cost at most $3B_1\mathcal E$, the value term at most $\mathcal E$; damping leaves strict loss. Bottom data and top/side weights kill the boundary. Interior vanishing and continuity on the vertical approach give comparison, not a path. §5 below tests a nonzero forcing jet and both switches.

In (6), differentiation commutes with projection, not coefficient multiplication. The gradient constraint gives the $-(\nabla b)\partial_x W_n$ term. Free gradient couplings cancel, the displacement pairing is bounded. One operator grade plus one tail grade gives the stated loss; smooth periodization supplies arbitrary higher grades and summable differentiated series. Main 3124–42 and 3183–3201 take the wider time extension **before** flat comparison. The collar cone satisfies $R_0<r-|t|$ and $r+|t|<2D_{\rm box}-R_0$; negative dilation also squares the residual factor. Only then truncate spatially. No finite Fourier sum is assumed to have finite propagation.

**M1, v3M1, v2M4 — pass, §3.** The angular Laplacian integrates to zero in (7); the polar primitive on the plateau gives $1-at$. The odd integrand's even primitive in (8) lifts smoothly through the center before trim. Cancel the sample time factor only at positive time and distance. The two reach inequalities force squared radius at most 134 even for the closed small aperture. At $120-\mu$ the opposite equal-radius point $x=-220$ is silent: only the launch velocity is radial. Contact itself is zero; response infima from launch precede point minima by $\rho$. The latest central sample saturates both aperture thresholds, strict on for radius below $\rho$, off silence through equality at $\mu-\rho$. The restricted first moment $3\rho^2/32$ gives (10a). Project causal paths by integrating the speed bound and using reverse triangle inequality; $m=-1/2$ violates the drift interval, and negative launch radius fails the inference from its square. Both qualifiers are now present.

## 2. Averaging, sharpness and return

**v5M1, v5P2 — pass, §5.8.** Beyond 120 the same comparison proof works up to 120.5; the box still encloses the weight. For the untrimmed translate the forcing radius squared is at most $2.5^2+20.6^2-16.5^2=158.36<289$. Time rescaling adds the third power of $\rho$; the distance drop is in $(.99\mu,\mu]$. Differentiating (23) gives order $O(\epsilon\mu^4)$, sharp for constant and quadratic plateaus with opposite signs. The linear moment cancels; changing the measure to Einstein time gives $T-aT^2$ and positive contrast. Uniform derivative convergence on the axial diameter forces linearity through the origin on the indicated interval under the pointwise little-oh hypothesis. At one center the first surviving Taylor order has integral sign $(-1)^n$ by strict modulus comparison; a right-supported flat perturbation meets only the off packet. No uniqueness from one detector.

**v5M2, v5P3, v6M1, v6P1 — pass, (24)–(27).** Evenness leaves a strictly positive cosine moment. Distance substitution uses the absolute lower endpoint in (25). The small radial bump gives another positive multiplier; the shell signs at $.04,.05,.06$ are negative, zero, positive with densities positive only on open annuli. For a fixed probability, uniform convergence on compact complex distance sets makes (26) entire. Accumulating equality gives a constant, real decay gives zero; evaluation at zero excludes interior mass at bound $.05$. Differentiating the series ODE gives coefficient $4n+6$ and (27); integrating from zero forces strictly alternating derivatives at $\pi^2$ from order one. Thus the triangular expansion fixes all longitudinal moments, hence the law on the compact interval. No azimuth test. Annuli on both sides of the zero give smooth approximants, never smooth attainment.

**v6M2, v6P2 / P12t.24g–i — pass, (28)–(29).** For $0<\mu<7.2\cdot10^{-8}$, the numerator $kD\cos(kD)-\sin(kD)$ is positive from offset $-.025$ through $.0249$. Strict concavity on $[.0248,.025]$ makes the forward secant strictly decreasing in the final band. Using the complementary angle and the paper's bounds on $\pi$, the lower-bracket sine term exceeds 1.0422 and the upper one is below .98181 with cosine above .999. The signs hold throughout each chord. Away from the positive-derivative case the two triangle inequalities order **both** endpoints against the forward chord, strictly except at the forward tip. Integrate the decreasing derivative over unit interpolation parameter; unnormalized differences could not justify this. Thus only the tip atom cancels at contact. Interior bumps at zero and just above contact mix to zero for every larger allowed bound. Their weights depend on the drift. The last numerical drift below is the excluded ceiling, not an existence claim.

**R21v7M2 · stronger analytical check of the new mass and causal claims, §5.9, not in either root.** Write $\alpha=\mathfrak p\{d_->120.0249\}$ with outer bound $.024998$. Divide point contrast by the common positive factor $\epsilon\rho^3\mathfrak A_\rho\mu/Z_{\mathfrak w}$. On the complement of that set the derivative numerator exceeds 1.90 throughout. Indeed $D-120>-.024998072$; up to $-.0249$ the angle above $-\pi/2$ lies between $1.928\cdot10^{-6}k$ and $.0001k$. Use $\sin z\ge z(1-.006284^2/6)$ and $\cos z\ge1-.006284^2/2$ there. On the remaining symmetric interval $kD\cos(kD)>47$. Thus scaled contrast is below $-.99(1.90)/120.1^2$. On the delayed set each chord has offsets in $(.0248,.024998]$; the complementary angle is at least $2\cdot10^{-6}k$. Monotonicity of sine and the same small-angle lower bound **at that endpoint** give $kD\cos(kD)>.947$, so scaled contrast is at most $.053/120^2$. Balancing requires $\alpha>.972$. In particular this much mass cannot return a new on-center result before $120.0498-\mu$.

More sharply, for **any outer bound at most $.025-\mu$**, if $d_+\le120-\mu+R_\mu$ then $d_-\le d_++\mu\le120+R_\mu$. Apply the same derivative comparison with the contact chord: contrast is strictly negative unless both endpoint bounds are equalities, which requires the tip. Hence any other cancelling probability gives positive mass to $d_+>120-\mu+R_\mu$, necessarily $\|\mathbf y\|>R_\mu$. New results there return strictly after $120-\mu+2R_\mu$, achieved at the atom by a flat-base null return. This is a sharp last-return bound for those local center readings, not a detector claim. **Do not remove the radius qualifier:** the two atoms at zero and $-.0255e_1$ have opposite signs by the phase test in §5.9 and can cancel; both null returns then occur at $120-\mu$.

## 3. Matter, costs and geometry

**P3, v3P3, v2P1, R2, R5, S10b/.6 — pass, §§4–5.3.** The flat residual has less than 21 time units to propagate from radius 18. Outside the selector plateau the curvature and both gradients agree locally. Neither gradient subtraction is windowed. Vary before fixing the identity graph. Hessian symmetry cancels the differentiated gradients in (15), leaving the target derivative including $-F'(\partial\psi)^2/2$. The two auxiliary equations, contracted Bianchi and invertible material Jacobian then suffice. This is a graph argument, not nonlinear stability.

With $(-+++)$ and $c_{\rm light}=\hbar=1$, four material scalars, one selector and one probe have action coefficient $-M_*^2/2$ times their positive kinetic form, $M_*^2=(8\pi\ell_P^2)^{-1}$. No potential, cosmological, quantum, anomaly or finite counterterm contribution, no free-species count or reduction of order. Physical orthonormal curvature scales as $L^{-2}$ and stress as $M_*^2/L^2$, i.e. multiply dimensionless frame $G$ by $(\ell_P/L)^2/(8\pi)$ in Planck densities. Exterior density $3M_*^2a^2/(L^2\Omega^4)$ integrates to infinity on each slab slice. A difference without a source realization is a residual.

| Tensor | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Each kinetic block and their sum in $g$, including off shell | yes | yes | yes | yes |
| Both slab $G[g]$ and zero Einstein residuals | yes | yes | yes | yes |
| Off $G[j]$, slab and natural continuation | yes | yes | yes | yes |
| On $G[j]$, both domains | no | no | no | no |
| Both naturally continued $G[g]$ and their specified $G[g]-T_E/M_*^2$ | no | no | no | no |
| Unspecified operational matter, quantum split or associated residual | unknown | unknown | unknown | unknown |

Target diagonalization gives null and trace-reversed timelike squares and half-sum-of-squares density dominating flux. A negative null sample defeats all four global tests by timelike limits; subtracting nonnegative kinetic null stress cannot repair it.

**M2, v2M2, v3M2 — pass, §§5.3–5.4.** My coordinate reduction below includes the inverse metric derivative. At the mid-wall $b_y=-4\mu$, $\Delta_\perp b=-8\mu/35$ give the operational samples $-4\mu^2,-16\mu^2-8\mu/35$. At quarter time the mixed conformal correction is $\omega'b_y$; at quarter radius the unshifted background on the moving $(N,e_1)$ contributes $ba^2/\Omega^2$ before subtraction. Axially the spatial correction is $a^2/\Omega^2+3\omega'b_x$. The rational bound in (20), first with $2\mu<1$, then $\mu<2\cdot10^{-7}$, gives $B_{\rm w}>13.89$. Hence the necessary and entry-budget ceilings $7.2\cdot10^{-8},2.25\cdot10^{-9}$, not maxima. Projection on $1,\sqrt3\nu$ gives the sharp weighted off gradient norm, attained at the center with reciprocal argument $(3+\sqrt7)/2$. The inverse-diagonal rank-one test forces $\epsilon<.003137$. Reciprocal Taylor truncation, right sum and integer ceilings all err upward; the point ceiling is below $5.05\cdot10^{-29}$.

**v2E1, v3P4, v3P5, v3M3 — pass, §5.4.** Launch gives $C\ge1.9785$, origin taper $C>615$. The cap transition lies above 11, so reflection about its midpoint and differentiation at fixed ordinate give $|q_t|\simeq1454.67$. Those later samples depend on the extension. With the entry budget, (12) forces $\epsilon<1.216\cdot10^{-7}$ and point magnitude below $4.72\cdot10^{-36}$. Gains above 34 and 82 compare that recipe only.

The frame costs $1348,1608,1316$ plus conformal variation fit 1700; changing both slots costs at most $9\cdot1700\cdot1.002^2+6a^2<16000$ per unit drift after scaling. Third spatial shift partials cost at most $2\mu(20000+600/17+12/17^2)<10^{-6}$ on the sufficient range. In ten rows each transport commutator with $j'$ hits saves $(\rho/4)^{j'-1}$, each zero-order term $(\rho/4)^{j'}$. Orthogonal outputs give the $\sqrt3$ cost; growth uses $1/2+\sqrt{10}(3+4\sqrt3)<33$ for one unit. Twice the squared Fourier weight minus the isotropic squared weight is $1+\sum_i(\rho\xi_i/4)^4$; the displacement pole is integrable in three dimensions. The row bound below 15, displacement below $4\rho$ and trim addition $8000\rho$ permit 17; the selector bound is below $10^7$. Hence through $1.9\cdot10^{-12}$ the three (20b) costs are at most $(3.04,1,2.89)10^{-8}$ separately. The slab target minima are $h\simeq3.125\cdot10^{-44}$ for (20a), $10^{-22}$ for (20b), whole-target infima zero as $t\to-\infty$. The uniform launch ceiling and (20b) give order $\mu^2$ for the varying-law supremum, also in (10a), not every tuple.

**P1, v2P2, v5P1, R3, S10d/.1 — pass, §5.5.** Launch normal probe half-square times proper spherical volume gives the factor $\epsilon^2(L/\ell_P)\rho^3/4$ multiplying the squared profile moment. The upper bound replaces the exponential by $e^{-2}$; independent sums below reproduce the estimate. Material subtraction compensates it: not extra total energy. At the abstract scale radius 15 Planck lengths gives relative derivative $2/225$; both loadings pass (21) jointly including the linear null cost. The off bound is global on the slab; wall samples are not extrema. Squared logarithmic gradients dominate at both inner approaches to the edges, giving quartic divergence in the respective edge variables for every finite scale.

**v2P4, v3P2 — pass, §5.1.** Spherical reduction gives $sS(T-10)$ at $B$; the setting is already visible by 11. Operational mark time is $L\,dT$, fixed interior time adds $\sqrt{1-b^2}$, Einstein time adds $\Omega$. The point gap is 150000 operational Planck times. The rider misses both packets at offset $\mu/2>\rho$. Polarity is stress-invisible; switching is not a late localized choice.

**P2, v2M3, v2P3, R4, S10.7 — pass, §5.6.** Longitudinal saturation excludes timelike shortcuts on every axial segment. Both $dt$ and $\Omega^2dt$ terminate finitely at both slab cuts; the slab extends. Bounded speed gives Cauchy slices; logarithmic time-speed control prevents interior geodesic endpoints. Conserved tail momentum and positive scale floor give divergent causal lengths. Only the full smooth time-oriented globally hyperbolic, timelike complete metrics get same-dimensional continuous inextendibility [8, §1 Theorem 1], not a spacelike completeness inference. At 123.25 the Einstein null value is negative; the complete axial integral leaves $-2\int (\Omega')^2/\Omega^4\,dt$, not a loaded violation. Reciprocal convexity limits remaining affine length to 679.151439 **in the retained-cone chart**. Separately the radius-2000 expansions $-.001,-.003$ give positive averaged mean-curvature pairings. [9, §1 Theorem 1.1, Remark 1.2(a,b), curvature conventions] reverses operator and contraction together. Its future null incompleteness conclusion for a $C^2$ continuation needs pointwise null convergence, noncompact Cauchy surface and continued achronality of that compact sphere; not necessarily the axis.

## 4. Primary checks and release record

**M5, P4, v3P1 — pass, §§5.7–5.9.** [10] end I, II (1)–(6), Ricci after (10) already gives the same curvature sign, unconstrained Ricci target, identity graph, $1/\kappa=M_*^2$ and invertible Bianchi argument. [11] v1 to v2 II (3) changes the covariant variation sign from plus to minus. In v2 III (14)–(20) trace (16) with zero multipliers and potential to get $-M_*^2\operatorname{Ric}$ in the plus-kinetic convention, avoiding off-diagonal division in (19); no reliance on (21)–(22). [12] §1.1, Definition 5.1, Example 5.2, Theorem 5.3, Corollaries 5.4 (12), 5.5 and Theorem 5.6 use a smooth globally hyperbolic base, spacelike Cauchy slice and past timelike time gradient. The least symbol eigenvalue $\xi_0+b\xi_1-|\boldsymbol\xi|$ is positive on the cone of $dt$. Earlier causal-slice estimates, not support alone, imply strict intermediate forcing. [13] (2)–(10),(18)–(19) has moving center, negative ADM shift, opposite extrinsic curvature and density in stress units. [14] (2.2)–(2.3), Theorem 2.4, text after Corollary 2.5 and §4 Corollary 4.1 use fixed causal matter equations and localized changes; constraint projections are not all scalar data. No maximal-development inference. [15] §2.2 (5)–(7) differentiates time times a normalized spherical mean for displacement, unlike these velocity data. [16] §1 (1)–(5) gives the multiplicative Helmholtz mean for the oscillatory term; division in (2) fails at the zero. [17] §2 Example 2.3 concerns all congruent copies of a bounded domain, not weighted axial translates.

**M4, P5, v2E2, S08e/S10e/.8 — pass.** Numbered references and the key distinguish flat metric, tolerance, grade, radial argument, profile, deformation, box, material block, times, clocks, drift path and increment. **R6, R7, S10a/.2:** decline sphere completion and cosmology merger; full Euclidean slices and distinct classical graphs. **R9, S10c/.3/.10:** separate framing passes. **S11a,b/S10.9:** no vacuum prescription, reduction of order or Jordan gravity claim; cosmology sources unchecked here. No disposition changes for R10–20, S01–04, S05b–d or S08a–d.

**M6 — removed attribution passes. P6, v3M4, S05a analogue, S12b/S10.4 — static mapping and reduction pass, not replay. v5M3 — public comparison through v6 passes, v7 open.** I compared public HTTP bytes [18] to the two local exports. Both backfill Challenge/Main pairs matched. At each v3–v6 snapshot all 18 files matched, including both seven-input sets against checksums and receipt maps. The ten public reports at v6 match original and candidate copies and [1] §6 hashes. Path metadata and parent bytes gave this order; all manuscript hashes match [1].

| Version | Commit prefix | Parent prefix | Draft SHA-256 prefix | Reports added |
|---|---|---|---|---|
| v1 | a1d557c7 | 8c403a4e (backfill) | 3edc85796c347a6e | 1–2 |
| v2 | 765f4876 | 1e9312c8 (v1) | f6cfc38a83a70756 | 3–4 |
| v3 | 39b544fb | adfb82e9 (v2) | 939c8f749dc31a66 | 5–6 |
| v4 | e86e4b11 | eab1c140 (v3) | 0929bb01ef70c825 | none |
| v5 | 87deb285 | 47f542b5 (v4) | 8b9dbe44f9723e4c | 7–8 |
| v6 | d0988fe5 | 9865df7e (v5) | 0e823e30e2a19ec1 | 9–10 |

Public main returned v6, not v7. The common definitions Pulse through Loaded agree across all four files after comment/whitespace removal; each root header matches its respective Main. [19] lines 34–150 agree with (3). Plain receipts record accepted, exit 0, nanoda and lean-default, matched build sidecars and run-file configurations. Challenge versus Main only, permitting Classical.choice, Quot.sound, propext. SHA-256 in Challenge / Main / receipt order:

- 162, Mission.one: `c02b3df80d7a41e55ea305e21cd23e7db7016d3e231bcd81bd5d20acd9f780a0` / `c2758a1f5813f5a7699038a3bce609daead784bb5ebfe5f960586756ad3bc22c` / `657195baa586f30cb4abafb035beb5fcc9fea7d7753a491b664412da7a640b70`.
- 177, Mission.positive_realized: `8e6c30a2d229137e1b44aac159ca3d49a923ee7a1f81a3c417f38978f2407679` / `95b9f521d5d4aa88d3844cb137115a874fda5c8eae1c6b3cda4d51d6d79f1a66` / `ed9b4faa457d8650df3ffcb63c30e7b1f6c526de678da2debc87e0722b3d04ce`.

**R21v7M3 · minor evidence objection, §6.** Reported order 195 error → 196 proved → 162; 208 proved → 177 agrees with [5, 20]. Treat 195 as a **reported check error**, not a negative comparator verdict. But [1] refs. 9–10 say error/proved, as do the logs; they do not establish the new check-versus-submission labels. Neither receipt includes attempt kinds. Cite a dated record explicitly identifying 195 as a check and 196 as a submission, or mark those kinds as internal reports unchecked from public evidence. Do not infer a rejected submission. No mathematical dependency.

**v2P5, v3P6, R1 — warning mechanism confirmed; hold.** Both Lean toolchains v4.35.0. Both package arrays identical; all nine full resolved IDs [6–7] matched public commit metadata: Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, plausible dfa4f38190, LeanSearchClient d6b4c7be5b, importGraph a41f0e9a4d, proofwidgets df72b022e5, aesop 4a174c490d, Qq dce0ad79c4, batteries 66e469188f, Cli c24fe6078c. The Mathlib tag [21], requests, resolutions and reported export heads coincide. At the Lean tag `eb6cafb7`, Resolve.lean 566–581 compares the request string with **inputRev**, here `v4.35.0`, not resolved rev. Lines 599–613 validate before overrides. This suffices to warn despite identical resolved commits. Failed-check source, complete build/checker logs, historical dependency trees and caches remain internal-only or unavailable, not replayable from [22]. Require independently authorized clean replay of both exact roots with actual checkouts, overrides, versions, configurations, logs, exit records and warning analysis.

**v2M5, P7, S12a,c/S10.5, R8 — open.** Compare public candidate bytes and parent history when available. Reconcile a separate same-digest physics report and independent calculation, including v6E1. Require a dated **human QFT-on-curved-spacetime specialist** review of the exact candidate and disposition of objections before submission.

## 5. Independent runnable calculation

Command: `python3 check.py` with the block below as check.py. Executed in isolated Python 3.12.3, standard library only. Locally shear $x\mapsto x-b(p)t$ and divide the metric by the constant $\Omega(p)^2$. This sets shift zero and scale one at the event, with time derivative there along the original normal. Coordinate jets are four first shift derivatives, log-scale rate, ten symmetric second shift derivatives, log-scale acceleration. `g,gg` differentiate the metric, `G,dG` are twice the connection and its derivative (including the inverse derivative). Compare four times coordinate Ricci with (16),(18), and (17) at vanishing scale jets. Linear second jets and quadratic first jets make the integer basis and pair sums exhaustive. The current test uses local algebraic data, not one global pulse; gap rows give position, material derivative and weighted flux. Numerical rows then show wall coefficients and continued null value; taper edge and derivative; off norm, loading and point ceilings; integer sum; energy, row, displacement and selector bounds; simultaneous curvature/relative tests; moments. Each loading gives point lower/estimate/upper and aperture lower, absolute derivatives and constant-window contrast times normalization, then energy ceiling and two estimates. Finally shell factors, drift with bracket mean slopes, contact and return offset, and mass-test constants. Midpoint quadrature, floating-point values and bisections illustrate, not certify, inequalities or exact cancellation.

~~~python
from itertools import combinations_with_replacement
I=range(4); J=range(1,4); s=(-1,1,1,1)
hess=list(combinations_with_replacement(I,2))
def check(v):
    p=v[:4]; w=v[4]; W=v[-1]
    B=lambda i,j:v[5+hess.index((min(i,j),max(i,j)))]
    eta=lambda i,j:s[i]*(i==j)
    off=lambda i,j:int(i+j==1)
    def g(a,i,j):
        return 2*w*(a==0)*eta(i,j)-p[a]*off(i,j)
    def gg(a,b,i,j):
        return ((2*W+4*w*w)*(a==b==0)*eta(i,j)+2*p[a]*p[b]*(i==j==0)
                -(B(a,b)+2*w*((a==0)*p[b]+(b==0)*p[a]))*off(i,j))
    def C(k,i,j):return g(i,k,j)+g(j,k,i)-g(k,i,j)
    def G(k,i,j):return s[k]*C(k,i,j)
    def dG(a,k,i,j):
        return s[k]*(gg(a,i,k,j)+gg(a,j,k,i)-gg(a,k,i,j)-sum(g(a,k,r)*G(r,i,j) for r in I))
    def ric4(i,j):
        return sum(2*(dG(k,k,i,j)-dG(j,k,i,k))+sum(G(k,i,j)*G(r,k,r)-G(k,i,r)*G(r,j,k) for r in I) for k in I)
    def K(i,j):return p[i]*(j==1)+p[j]*(i==1)
    def O(i,j):return K(i,j)-2*p[i]*(j==1)
    def prediction(i,j):
        if i==j==0:return -4*(B(0,1)+3*W+p[1]*w)-sum(K(a,b)**2 for a in J for b in J)
        if i*j==0:return 2*((i+j==1)*sum(B(a,a) for a in J)-B(1,i+j))
        return (2*(B(0,i)*(j==1)+B(0,j)*(i==1)+(p[1]+2*w)*K(i,j))
                +sum(K(i,a)*O(a,j)-O(i,a)*K(a,j) for a in J)
                +4*(i==j)*(W+p[1]*w+2*w*w))
    R={(i,j):ric4(i,j) for i in I for j in I}
    assert all(R[i,j]==prediction(i,j) for i,j in R)
    if w==W==0:
        t=p[2]**2+p[3]**2
        assert R[0,0]+sum(R[i,i] for i in J)==-2*t
        for u in (1,-1):assert R[0,0]+R[1,1]+2*u*R[0,1]==4*(-t+u*(B(2,2)+B(3,3)))
rows=[(i,) for i in range(16)]+list(combinations_with_replacement(range(5),2))
for row in rows:check([row.count(i) for i in range(16)])
print('Ricci entries:',16*len(rows))
from math import pi,exp,sin,cos,sqrt,factorial,fsum
# Polynomial d and b jets at a point: compute dJ via coordinate derivatives
D=3; b=1; p=(5,-3,2,4); db=(-7,2,-4,1); dd=lambda i,j:(i+j)**2+i*j-3
V=p[0]+b*p[1]; z=p[1:]; E=(D*D+V*V+sum(t*t for t in z))/2
v=lambda i:dd(i,0)+db[i]*p[1]+b*dd(i,1)
de=lambda i:D*p[i]+V*v(i)+sum(p[j]*dd(i,j) for j in (1,2,3))
P=-v(0)+sum(dd(i,i) for i in (1,2,3))-db[1]*V-b*v(1)
div=de(0)+db[1]*E+b*de(1)-sum(v(i)*p[i]+V*dd(i,i) for i in (1,2,3))
print('current',P,div,db[1]*(E-V*V-z[0]**2)-sum(db[i]*z[0]*p[i] for i in (2,3))+D*V-V*P)
# Remaining time 5; endpoints -2,0; rates 3,0; material speed 1
for y in (-3,-2,-1,0,1):
    l=max(0,-2-y); r=max(0,y); gap=25-l*l-r*r
    n=-10-2*(l*(3-b)+r*b)
    print('gap',y,n,2*gap*(E*n-2*V*p[1]*(l-r)))
def out(*a):print(*(f'{x:.10g}' for x in a))
a=.001; p0=1/(1+exp(8/3)); v0=p0*(1-p0)*160/9
j0=v0*((1-2*p0)*160/9-104/15); o=1-100.25*a
T=123.25; oo=1-a*T*(1-p0); y=332.6; t=sqrt(249999.5-y*y); c=(36099.5+y*y-t*t)/(2*y)
out(o*o*j0-2*a*o*v0,2*o*o*j0-6*a*o*v0,4*(a*(p0-1+T*v0)/oo)**2-2*a*(2*v0+T*j0)/oo)
out(c-.25/y,4*t*(1-a*(c-y+t)/2)-a*(t/y-1)/4)
z0=(3+sqrt(7))/2; M=(2*z0*z0-2*z0-1)*exp(-z0)
out(M,sqrt(3)*a/M,.003137*(7.2e-12)**2*.14887/(4*119.99),1.216e-7*(2.25e-13)**2/(4*exp(1)*119.99))
Q=lambda n:sum(factorial(14)//factorial(i)*500**i*n**(14-i) for i in range(15))
print('ceilings',sum(-((-10**12*factorial(14)*n**14)//Q(n)) for n in range(1,501)))
H=exp(33e-6)*sqrt(4*pi/3*(exp(-2)+3*(1.1/4)**2+6*(20/16)**2))
out(H,4*H/sqrt(pi),H/sqrt(pi),1.5/.876*(3+500*sqrt(3)*2580+1500*(.249/.876+2000)))
m=5e-13; r=m/1e4; L=3e17
out(3*a*a/.879**4/L**2,4*m*m/L**2,(16*m*m+8*m/35)/L**2,2/(r*L)**2)
def integral(n,i,j=1):
    return fsum(x**i*exp(-j/(1-x*x)) for x in ((k+.5)/n for k in range(n)))/n
c0=integral(8192,2); out(c0,integral(8192,4)/3)
for e in (sqrt(a*a/(32*(1+1e36))),1e-5):
    out(e*r*r*exp(-4/3)/1920,e*r*r*integral(8192,1)/(2*(120-m)),e*r*r*exp(-1)/(4*(120-m)),e*r*r*exp(-4/3)/2560)
    out(e*exp(-1)/L,2*e*exp(-1)/L/(r*L)**2,e*r**3*m*c0/(120*(120-m)))
    scale=e*e*L*r**3/4
    out(scale/3*exp(-2),*(scale*integral(n,2,2) for n in (1024,4096)))
k=20*pi
for R in (.04,.05,.06):out(R,sin(k*R)/(k*R))
# Evaluate mean derivative directly by an independent midpoint sum
for drift in (m,1.9e-12,7.2e-8):
    def deriv(x):return (k*(120+x)*cos(k*x)-sin(k*x))/(120+x)**2
    def q(R):return fsum(deriv(R-drift*(n+.5)/128) for n in range(128))/128
    l=.0249978; u=.024998; out(drift,q(l),q(u))
    for _ in range(40):
        p=(l+u)/2
        if q(p)>0:l=p
        else:u=p
    print(f'{p:.16f}',f'{2*p-drift:.13f}')
lo=.99*1.90/120.1**2; hi=.053/120**2
out(119.975*(20*3.14159)**2*1.928e-6*(1-.006284**2/6)+1-.006284**2/2,120*(20*3.14159)**2*2e-6*(1-.006284**2/6),lo/(lo+hi))
~~~

Observed output:

~~~text
Ricci entries: 496
current 47 -84.0 -84.0
gap -3 -14 -13536.0
gap -2 -10 -10500.0
gap -1 -10 -10500.0
gap 0 -10 -10500.0
gap 1 -12 -12672.0
7.459604391 14.91726538 -2.483515866
11.04182201 1454.669581
0.5522384399 0.003136418406 5.044076392e-29 4.718447037e-36
ceilings 74432024105890
6.386691091 14.41321835 3.603304587 8963655.671
5.583715023e-41 1.111111111e-59 1.26984127e-48 0.008888888889
0.03510073838 0.003920599929
6.067425907e-59 1.367215887e-58 3.387109994e-58 4.55056943e-59
2.167750396e-40 1.926889241e-42 2.69313912e-89
1.321633625e-77 2.240510937e-78 2.240510937e-78
3.432254403e-42 7.734141002e-42 1.916038756e-41 2.574190802e-42
1.226264804e-23 1.090013159e-25 1.523469548e-72
4.229227601e-44 7.169634998e-45 7.169634998e-45
0.04 0.2338723209
0.05 3.898171833e-17
0.06 -0.1559148806
5e-13 2.946512658e-06 -3.631853173e-06
0.0249978895819032 0.0499957791633
1.9e-12 2.946535682e-06 -3.631830149e-06
0.0249978895826032 0.0499957791633
7.2e-08 4.130610287e-06 -2.447755548e-06
0.0249979255816532 0.0499957791633
1.913155087 0.9474741861 0.9725512179
~~~

## 6. References and evidence revisions

1. [Candidate v7](positive-pulse-realization.md), exact SHA-256 in marker.
2. [Six-draft requests](../../logs/002-six-draft-review.md) `4003a69e8c5803a2`; [register](../../logs/003-review-requests.md) `f7b883ed06451fad` (SHA-256 prefixes).
3. [v6 correctness](positive-pulse-realization.review9.md) `0ff66c083e32e007`, §§1–2, 4.
4. [v6 physics](positive-pulse-realization.review10.md) `e2cffd2d07691ebe`, §§1, 4, 6.
5. [Closeout](../../logs/20261231T010002Z.md#L174-L212) `046747f87902e0e0`, also 105–120; [sign and history](../../logs/20261231T020002Z.md#L77-L83) `cd320edebe497923`.
6. [Positive Challenge](../proofs/positive-pulse-realization/Challenge.lean), [Main](../proofs/positive-pulse-realization/src/Main.lean), [177](../proofs/positive-pulse-realization/receipts.json), [pins](../proofs/positive-pulse-realization/lake-manifest.json).
7. [Intrinsic Challenge](../proofs/intrinsic-causal-mission/Challenge.lean), [Main](../proofs/intrinsic-causal-mission/src/Main.lean), [162](../proofs/intrinsic-causal-mission/receipts.json), [pins](../proofs/intrinsic-causal-mission/lake-manifest.json).
8. [Galloway–Ling–Sbierski v4](https://arxiv.org/html/1704.00353v4#S1).
9. [Kunzinger–Steinbauer–Vickers v2](https://arxiv.org/html/1502.00287v2#S1).
10. [Vasilić v6](https://arxiv.org/html/1507.03093v6#S2).
11. Nashed–Nojiri [v1](https://arxiv.org/html/2402.12860v1#S2.E3), [v2](https://arxiv.org/html/2402.12860v2#S3).
12. [Bär v2](https://arxiv.org/html/1310.0738v2#S5).
13. [Alcubierre](https://arxiv.org/html/gr-qc/0009013).
14. [Low v1](https://arxiv.org/html/gr-qc/9812067v1#S2).
15. [Kuchment–Kunyansky v1](https://arxiv.org/html/0912.2022v1#S2.SS2).
16. [Kuznetsov v1](https://arxiv.org/html/2004.03433v1#S1).
17. [Kow–Larson–Salo–Shahgholian v2](https://arxiv.org/html/2204.13934v2#S2).
18. [Path history and parent metadata](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/positive-pulse-realization.md&per_page=10), [backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs), [v6](https://github.com/benbromhead/alcubierre_metric/tree/d0988fe5a26e1124ba2783f45167aae438bcd5f2/research).
19. [Mathlib smooth step](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L34-L150).
20. [P12m.2](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#L53) `ce2380317a57c201`; [v1 correctness 120–123](positive-pulse-realization.review.md#L120-L123), [v1 physics 95–100](positive-pulse-realization.review2.md#L95-L100), hashes in [1] §6.
21. [Lean tag](https://api.github.com/repos/leanprover/lean4/git/ref/tags/v4.35.0), [Lake resolver](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/lake/Lake/Load/Resolve.lean#L566-L613), [Mathlib tag](https://api.github.com/repos/leanprover-community/mathlib4/git/ref/tags/v4.35.0).
22. [Archive limitations](../proofs.md#what-the-archive-establishes), lines 36–52.
