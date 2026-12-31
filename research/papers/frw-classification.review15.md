<!-- review: correctness e5e22e0da1144f8902d0079dbab3328e423a3b845a9c945d1b1dca14907962b4 -->
# R19 · v8 independent correctness review

**FRWMathVIII · GPT-6.3 Astra · correctness agent. Verdict: support the scoped mathematical claims; HOLD submission.** [Draft](frw-classification.md), 161164 bytes, SHA-256 **e5e22e0da1144f8902d0079dbab3328e423a3b845a9c945d1b1dca14907962b4**. Not human peer review, Lean verification, an attestation of a state or clearance for publication. My calculation below is independent. No code from the evidence was executed.

## Abstract

I found no counterexample to the two differently quantified scalar kernels, the analytical end removal under **global** residual NEC and two divergent affine tails, or the distinct flat WEC/DEC map. The free amplitude interval $117819/59273<c_{\rm flat}<2.47975$ survives; neither sharpness nor general minimizer existence follows. For expanding zero residual at $\beta/\alpha\ge100$, I get lower probes $0.2845234$ and $0.1135497$ on the first length. For the five round and reversed wall recipes I get strictly positive but sub-half minimum coupling, $A>1.8$, and failure of both relative variation tests. A changed radiation allocation is essential to the low-amplitude negative examples. [24] differentiates **backwards** at (3.8); v8 has the right sign and both replacements. [27] is an actual interval state result for a matched flat scalar, not just an anomaly comparison. It gives no small-curvature control: the unshifted single scalar tends to $H^2\ell_P^2=360\pi$. Separately I support the all-ratio derivative obstruction in the **journal only** and obtain a stronger first derivative floor below.

## 1. Evidence, requests and notation

I checked SHA-256 for [002](../../logs/002-six-draft-review.md) 4003a69e8c58, [003](../../logs/003-review-requests.md) f7b883ed0645, [original objections](frw-classification.review.md) 4eb767a99628, [13](frw-classification.review13.md) 57ad9ceb6fa1, [14](frw-classification.review14.md) 0d2631574eab and the [v7 closeout](../../logs/20261230T150002Z.md#frw-comparison-review) **870577114fee** (whole file, not the 14575-byte working excerpt). Intake draft 8ba4a7acba89fe5f9f181446e1a7c2c2a6a498de3a9e50386b2e1f6c076e061b is v7, not this review's target. Additional Dec 30 evidence: [16:00](../../logs/20261230T160002Z.md) bf52a33ae664, [17:00](../../logs/20261230T170002Z.md) f6b748533303, [19:00](../../logs/20261230T190002Z.md) b69a85403894, [20:00](../../logs/20261230T200002Z.md) 2ef04bbf0a0f. Prefixes refer to local files. The separate [Dec 31 journal](../../logs/20261231T060002Z.md#a-derivative-obstruction-at-every-positive-ratio) is limited to its first **4748 bytes**, SHA-256 **de8627ead658f6c849a10edc2b9bbfb11e432db81f0688d67158c89d2af55bba**. No inference about subsequent additions.

| Request | Disposition on v8 only |
|---|---|
| R1, R8 | Partial: public byte audit and crosswalk §7; provenance, replay, human and distinct same-version physics review held. |
| R2, R3 | Met in scope: abstract magnitudes and §5.1. Two variation lengths, no certificate upgrade. |
| R4, R6 | Met here: identify proper open images, where signs are lost and where extensions keep them (§§2,4). No A02 extension conclusion. |
| R5, R9 | Met in scope: distinguish geometric residual, field reconstruction, applicability and open cases (§§3–5). |
| R7 | Partial: complementary tools unified; series publication and novelty decisions not certified. |
| R10a–c, R11a–b | §5 handles the FRW convention and full-domain questions. Not the Urban–Olum or alternative-cover audit. R10d, R11c held. |
| R12a–d | Scheme, comparison [9–12], pointwise Schouten uniqueness, wall limits met here. R12e replay held. |
| R13a–e | Only isotropic reduction and [3] overlap, not A04 parity, stability, arbitrary cosmological source, published edition or replay. |
| R14a–c | Met: two ends, overlap and weighted comparison §§2–3. |
| R15, R18 | Outside FRW track; no P05 or screen inference. |
| R16a–d | §4 and [5–8] separate open-strip and causal scope. Board history not authenticated. |
| R17a–b | Not the plane receipt. Weighted comparison for this chart only. |
| S01a–c | Here: separate invariant products, full extensions, no claim about [11] (15). Different curved branch with product 18 not certified here. |
| S02a–d | Here: signs at cuts, fixed-law limits, no massive-scalar inference or global optimum; neighbouring domain optimization open. |
| S03a–e | §§4–5 support minimum intervals, half-floor exclusion, DEC, both weights, Schouten and mirror comparison. Recipe validation, not search provenance or sharp global extrema. |
| S04a–d, S05a–d | Different ODE and radial problem; neither stability nor proposed action changes follow. |
| S08a–d | Chart and overlap met; sharper estimates analytical, negative second coefficient covered under the stated wedge or first-kernel hypotheses. Non-FRW cut and closed examples drop distinct assumptions. Sharp threshold open. |
| S10a–c | Single reduction, map, witness dictionary and separate tracks supported; not an exhaustive classification or replayed method. |
| S11a–b | Partial. See §8: no inference from abstracts to unavailable originals. |
| S12a–c | This role's calculation and evidence limits §§7–9. Other role, exact history, independent replay and specialist not supplied by this report. |
| R19a/a.1 | Met, including abstract and counterexamples. II cannot use just (3). |
| R19b, early M1/P1 | Met under full flat global hypotheses, not a cut. See §2. |
| R19c, d, early M2/P2 | Met: transverse condition, genericity, open subset, conformal log and both center ranges. |
| Early M3/P4 and P3 | Met: cut versus extension, derivative versus primitive, opposite potential. |
| v3 M1/P1, M2, M3/P2, M4/P3, P4 | Full action, two ends, total WEC only under I, separate bridge, state and branch qualifications retained. |
| v4 M1, M2/P1, M3/P2, M4, P3, P4/P4.1, E1 | Diagnostic, signs, isolated rays, vector convention, integrated versus pointwise and analytical improvements retained. Historical editions remain held. |
| v5 M1/P2, M2, M3/P1/E1, M4/E2, P3/P4, E3–5 | Bracket chronology, scaling scope, signed model tests, transfer and endpoint changes, compensation, coordinate maps and both end arguments retained. No new assessment of sibling revisions. |
| v6 M1–3, P1–3 | Key, abstract, truncated positive-set log and order of constants, [22–23], strict transfer restriction and III sample supported. M4 held. |
| v6 E1–3 | Small positive slack, III contact obstruction and paired round certificates supported; no all-slack result needed. |
| v6 E4–7 | Zero residual, two-term asymptote, reduced and unreduced outer comparisons supported. |
| R19v7M1 | Met: signed rate on competitors, square root only on A, positive starts after a crossing and regular zero-rate initial equation. |
| R19v7M2 | Met: (1.1) identified, both variables replaced and clocks distinguished. |
| R19v7P1 | Accept need for clarification; reject reversing the printed backward inequality. |
| R19v7P2 | Met analytically for A at large ratio, not competitors. |
| R19v7P3 | Met: reciprocal power, both lengths, copies versus scalars at the probes. |
| R19v7E1 | V8 correctly separates varying-load optimization from the asymptote. Independent journal check in §6. |
| R19v7E2 | Highest-jet obstruction supported conditionally on scan, not a corrected edition. |
| R19v7E3 | Multiplet modulus supported on the separate equality orbit. |
| R19v7E4 | Resonance and cone extension supported with neighbourhood Hölder hypothesis. |
| R19v7E5 | Met in §5.3 of v8, including distinction between state theorem and continuation. |
| R19v8E1 | Supported for A only, not part of v8. See §6. |
| R19e, f, v7M3 | Public inputs yes, historical replay and human assessment **open**. I can resolve [21]'s strict sign but not missing originals. |

**R19v8M1 (optional, only on future transfer).** Keep the two lengths explicit. The journal proof even gives $D_1\ge\sqrt3/8-1/16>.154$ by combining its two speed bounds rather than maximizing them separately. Derivation in §6. No amendment needed to the narrower v8 result. In §5.1 “positive-coupling example” means **positive $F$**, not positive coefficients; spelling this out would avoid an apparent conflict with family A.

**R19v8M2 (release blocker).** Preserve the evidence boundaries in §§5–7 below. Obtain the missing historical editions, ordered proof and checker evidence, independent clean replay, distinct same-digest physics review and independent **human specialist review in quantum field theory on curved spacetime before submission**. Specifically verify the propagation and subtraction prescription in [27] and the state, scale and order restrictions of any proposed application. Neither agent role closes this.

| Symbols | Meaning in this report |
|---|---|
| $G,T^Q,D$ | Einstein total, prescribed local tensor, residual; subscript $r$ marks reassignment |
| $a,t,H,k,X,Y,U$ | Scale, proper time, logarithmic rate, spatial curvature, $H^2+k/a^2$, $\dot H-k/a^2$, $2X+Y$ |
| $\epsilon,\rho,p,N,f,F$ | Normal sign; cosmological residual density, pressure, sum; $1-2\alpha U$, $f-2\beta X$ |
| $x,\Omega,Q,b_9,\Psi$ | Flat inverse scale and v8 (5) quantities, $\beta+9\alpha$, negative-first-coefficient primitive |
| $\eta,\ell,L,v,u,W,C,\Xi$ | Conformal and normalized affine parameters, strip duration, inverse scale, its conformal derivative, $u+v\tan\eta$, $2\beta+4\alpha$, v8 (6) factor |
| $A,D_j,\ell_P,\kappa,m_c$ | Joint amplitude, relative normal variations on $\sqrt{\lvert\alpha\rvert}$, Planck length, full action coefficient, copies of a list |
| $K_A,y_A,p_A,u_A,\tau_A,M_A$ | $\sqrt{\beta/\alpha}$ for positive pair, signed $\sqrt\beta H$, speed, square root of rate on A only, $t/\sqrt\beta$, supremum of absolute speed on A |
| $h,y_b,g_b,P_{b,0},w_b,r_b,V$ | Positive limiting rate, squared rate fraction, normalized bounce speed, speed factor, reduced sum, normalized density, absorbed potential |
| $K,q,\xi,\sigma,\chi$ | Round recipe constant, profile polynomial, $\tanh^2(\sigma t)$, rate, $\beta/\lvert\alpha\rvert$ before reversal |
| $C_r,C_*,J_r$ | Radiation increment, NEC ceiling, $a^4(1-y_b)$ |
| $x_a,u_a,s_a,v_a,m_a,d_a$ | Journal .34q–s variables: $t/\sqrt\alpha$, $\sqrt\alpha H$, its speed, speed/rate, absolute speed supremum, comparison slope |
| $d_L,\zeta,U_L,W_L,L_*,z_A$ | .35 central speed, visited normalized rate, first-rise speed, square thereof, $\log(K_A/d_L)$, $\sqrt{3/2}$ |
| $z_e,d_e,w_s,s_e,n_e,M_e,B_e$ | .14 reciprocal scale, positive orbit parameter, field speed, remaining length, unit direction, Hessian, leading length coefficient |

## 2. Reduction, scalar scope and competing rigidity arguments

With signature $(-+++)$ and curvature derivative order as in §1, take a normal of sign $\epsilon$ and a slice of intrinsic sectional curvature $-\epsilon k/a^2$. The only mixed connection terms are $-\epsilon H g_{ij}$ in the normal component and $H\delta^i_j$ tangentially. Thus the normal and tangential sectional curvatures are $-\epsilon(\dot H+H^2),-\epsilon X$. Summing three normal planes or one normal and two tangential gives mixed Ricci $-\epsilon(3(X+Y),3X+Y)$ with multiplicities one and three. Scalar $-6\epsilon U$ then gives Hessian eigenvalues $-6(\ddot U,H\dot U)$, Schouten metric coefficient $-\epsilon X/2$, **not** the corresponding Ricci eigenvalue. Two pointwise decompositions cannot differ by a nonzero multiple of the rank-four metric as the remainder difference has rank at most two. No differentiation of witnesses.

Applying the tensor polynomials with coefficients $(-\epsilon\alpha,-\epsilon\beta)$ gives mixed residual $\epsilon(\rho,\rho-N)$ where
$$
\rho/3=X-\beta X^2+\alpha(YU-2H\dot U),\qquad N=-2YF+2\alpha(\ddot U-H\dot U).
$$
In particular $D_{ll}=N(l^n)^2$ on either side. Subtracting mixed Ricci squares produces the $X$ correction to the null multiplier but **no** derivatives of it: the Hessian is of $f$. Since $\dot X=2HY$, the divergence remainder is $3\alpha U(\dot Y+4HY-\dot U)=0$, even at zero rate. Slice divergence vanishes by symmetry. The program checks both signs, including the trace and [27] component substitutions. The jet identities are polynomials with separate degrees at most $(4,2,2,1,1)$ in $(H,Y,k/a^2,\dot Y,\ddot Y)$ after simplification, affine in the coefficient pair. Thus the integer grid suffices by interpolation; it is not testing a discrete selection of solutions to infer global dynamics.

**I.** Reflect so $r=\dot U/a\ge0$ initially. On the positive component of $Y$, $2\alpha a\dot r=N+2YF>0$; $(a^4Y)^{\displaystyle\cdot}=a^5r$ prevents a finite right endpoint. Eventually $r$ has a positive lower bound. If $U<0$ persisted, $0<p_*\le a^4Y<-2ka^2$ would bound $a$ below, impossible since $\dot U=ar$. Thus $\ddot a\ge p_*/(2a^3)$ eventually, excluding persistent nonpositive speed. Differentiating the two barriers of (4) requires $6b_{\rm bar}\le r$ and $4d\le3b_{\rm bar}/2$. They give $\dot a^3\ge da^4$, so $a^{-1/3}$ has uniformly negative derivative. Compact mean values suffice. On the cut $H=t$, $\alpha=1/4$, $\beta=k=0$, $N=1$, $F=1/2-t^2$; the smooth metric extends but the sign fails. Under the separate positive-multiplier and NEC signs at $\alpha=0$ use algebra; at $F=0$ the half-power is a counterexample to weakening strictness.

**II.** For $x>0$ with $\dot x=-Hx$ and the prescribed flat jets, the two brackets have derivative operator $\partial_t-3H$ after removal of $x^3$, giving (5), including the **negative** cube of $Hx$. Exact test: $N_0\ge-6H^2+4b_9H^4$. With $(\alpha,\beta)=(1,-9)$ and $H=-t^3$, (3) is vacuous but the pairs $(N_0,\dot\Omega/x^3)$ are $(-12,12),(246,-252)$ at zero and one. With both coefficients zero $2+\sin t$ violates NEC at zero but gives strict decrease, a positive constant rate refutes automatic constancy and $H=-1$ gives increasing $Q$. Under the sufficient global signs $\dot\Omega\le-6x^3H^2$, so actual constancy forces zero rate. No endpoint theorem is hidden here.

**Geometry.** For nonzero null tangent $a\,dt/d\ell$ is constant nonzero; after normalization $d\ell=a\,dt$. In full flat space both divergent tails give completeness in every null direction and straight minimizing projections; the finite conformal speed bound and complete spatial slices give Cauchy slices. The flat exponential fails the past affine test and embeds in de Sitter; a compact quotient of A loses achronality by infinite past conformal duration. Under I, negative spatial curvature is impossible: orient toward expansion somewhere; in the past $a\to0$, $X$ bounded below, $\dot a^2\ge-k/2$ eventually. For flat nonincreasing rate either nonzero sign costs an affine end. On the sphere a line forces $L\le\pi$ by the antipodal cut. Then $v/\cos\eta$ is convex in $\tan\eta$ under $Y\le0$. For shorter strips endpoint subsequences tending to zero contradict positivity; at the poles nonzero slope would force $v$ bounded below on one tail, contradicting infinite cosmic time. The cosine needs the full strip.

**R19v7M2/P1.** With $\beta=0$, global $f>0,N\ge0$, smooth full flat chart on all real time and one doubly complete null geodesic, the preceding argument supplies spacetime null completeness and a line. At synthetic dimension five, excess one, $\psi=-\log f$ cancels the gradient square: $\mathrm{Ric}^5_\psi(l,l)=D_{ll}/f$. Otherwise the $2\beta X R_{ll}/f$ correction is uncontrolled. Directly $Z_f=2H/a+\partial_\ell\log f$ satisfies $Z_f'=-N/(a^2f)-2H^2/a^2-(\partial_\ell\log f)^2\le-Z_f^2/3$; a nonzero sign gives a reciprocal contradiction at one end. No weighted completeness follows just from positivity of $f$. In [24] p. 11 the sentence **before (3.4)** defines $s=r-\delta-t$ in the source notation. For negative modified expansion, forward (2.8) gives reciprocal derivative at least $+1/3$, backward at most $-1/3$. Integrating backwards from zero gives the **forward arguments** $1/\theta_\psi(0)-1/\theta_\psi(r-\delta)\le-(r-\delta)/3$. The second reciprocal is negative, yielding $\theta_\psi(0)\ge-3/r$ in the limit. Use $\theta_f$ for the lingering $x_f$ in **both** (3.8) and (3.9). This agrees with (3.10); no sign erratum needed. Weight constancy on the generator fixes $f$ at every cosmic time here. This does not prove I or apply to an arbitrary cut.

## 3. Attacks on the flat analytical extension

**Endpoint removal.** With integrability, $g_0=Hx$ obeys $dg_0/d\ell=x^2\dot H-g_0^2$. Subtract the bounded primitive of the first term; the result decreases, cannot diverge negatively by quadratic blow-up, and a finite limit forces $g_0\to0$ by square integrability. Reflection handles the other tail. In the weighted argument the double integral gives $\frac13\int(t+L_0)^{-3}[(x^{3/2})']^2$; completing the square with $2x^{3/2}/(t+L_0)$ contributes $-2x(0)^3/(3L_0^4)$. Bounded $\dot x$ removes the upper boundary, leaving an impossible positive term of order $L_0^{-3}$ against $O(L_0^{-4})$. This estimate alone cannot remove integrability.

Without integrability, at $\alpha=0$ clip the rate near zero where the multiplier is positive. The locally absolutely continuous clip is nonincreasing, so any nonzero sign loses an affine end. Otherwise in the wedge orient a nonzero $\Omega$ to be uniformly negative on a future tail. Translated smooth unit means of $a^3\Omega$ tend to zero if $H\to0$ (integrate derivatives off $H,H^2$); impossible with a scale floor.

* At positive $\alpha$ any nonnegative interior maximum of $H$ on that tail contradicts the positive derivative of $\dot H+3H^2$ there. Nonnegative rate forever instead gives eventually positive first two derivatives of $a^3$ and third derivative bounded below by a positive constant times its square; summable doubling times. Thus $z_f=-H>0$ eventually and $\liminf z_f=0$. Local minima tending to zero suffice; absent these a final nonincreasing tail is forced since a rise after a sufficiently small value produces an interior minimum against an earlier larger value. Upward crossings of derivative levels tending to zero or stationary points supply $z_f,\dot z_f\to0$, $\ddot z_f\ge0$. Then $\limsup\rho\le0$ there and $\dot\rho=3z_fN\ge0$. Consequently $(\dot z_f-3z_f^2/2)'\ge z_f/(2\alpha)$; the primitive stays negative to avoid quadratic blow-up. Its bounded increase gives integrability, its lower bound prevents unbounded peaks by the same comparison, then bounded derivative gives $z_f\to0$ and a scale floor.
* At $\alpha=-a_H<0$, $\dot\Psi=N+6a_H\dot H^2$. Finite future limit gives vanishing unit oscillations by Cauchy–Schwarz. Bump means of the derivative terms are $o(1+|H|)$ on these intervals, insufficient to cancel the leading polynomial even when $\beta=0$. Thus bounded rate and a connected cluster set in a finite level set give convergence. Bounded means of $a^3\Omega$ and bounded scale ratios bound $a$ above; the rate limit must be zero by this and completeness. Hence $\Psi\uparrow0$. The primitive $\dot H+3H^2/2$ has bounded means and derivative; integrate the lower bound on $H$ using $d_f\ge1$. The $H\dot H/d_f$ term is a bounded endpoint difference, and integrating $\ddot H/d_f$ costs bounded endpoints and a bounded multiple of $\int\dot H^2$. This supplies the contradictory scale floor.
* If $\Psi\to+\infty$, use the draft's rescaled variables. I get $p_f=n_f+6a_Hv_f^2$, $E_f'=u_fn_f/(2a_H)-4p_fE_f/3$ and $R_f=1-6a_Hu_f(v_f+2u_f^2)>0$. The last bounds positive $u_f$, so energy has an upper barrier; $(u_f^2)'\le1/(4a_H)$ implies polynomial growth of $R_f$. At points of positive components with $12a_Hu_f^3>1$, substitution of the negative upper bound on $v_f$ into $v_f^2-3u_f^4+u_f/a_H$ yields $(u_f^2+1/(6a_Hu_f))^2\ge v_f^2/4$; more negative $v_f$ only improves the comparison. Thus $E_f\ge v_f^2/8$ there and immediately for the smaller positive rates. Integrating the positive part of energy controls $\int_+v_f^4$ by $O(1+I_f)$. Extending the positive-component log of $R_f$ by zero is locally Lipschitz since internal boundary values vanish and its derivative is locally bounded, even across accumulating intervals. Thus only one endpoint difference is needed for the positive-rate integral. A unit window with $\int(|u_f|+I_f')\to0$ forces uniform smallness on its latter half by the upper derivative bound on $u_f^2$. There $\int n_f\to0$ and $v_f$ is bounded with bounded total variation. Integrating $v_f u_f'$ by parts gives $\int v_f^2\to0$; hence $\int p_f\to0$. Distributionally $v_f'$ would tend both to zero and to $-1/(2a_H)$. Thus the unit lower bound holds also at $b_9=0$. Fix the positive-component constant **before** the small cutoff. Either $I_f$ is large enough for exponential decay up to a polynomial, or the accumulated negative rate gives exponential decay directly. Pointwise alternatives suffice with arbitrary switching. The resulting finite affine tail is impossible.

**Converse and stronger signs.** Inserting $g_b=\nu_b(1-y_b)$ gives endpoint tests $-1+2\alpha h^2\nu_b(3-\nu_b), -1+2h^2[\beta+\alpha\nu_b(2\nu_b-3)]$ for the affine null factor; the second square bracket tends to $b_9$ as $\nu_b\to3$. Approach from the side with $\alpha(3-\nu_b)>0$, then take $h$ large. The power is $1/\nu_b$. At $\alpha<0,\beta>0$, WEC bounds $\beta H^2\le1$: orient a strict excess toward increasing absolute rate. Stationary excess has positive acceleration; while growing, subtracting a small multiple of squared rate from speed gives a derivative bounded strictly below by a positive constant whenever the difference is nonpositive. The ensuing quadratic growth is impossible. With bounded rate, the two limits of $\Psi$ exist by bump means and monotonicity, and $HP_H(H)\le0$ rules out an incorrectly signed end by loss of an affine tail. They coincide at zero. For $-9<\beta/\alpha<0$ with $\alpha>0$, $(r_b-g_bw_b)'=(\nu_b-3)w_b-\nu_b(1-y_b)w_b'$ is nonpositive for increasing $w_b$, otherwise its derivative is $(2\nu_b-3)w_b'<0$, so endpoint positivity gives DEC. The zero-floor half-power covers $\beta=0$.

For clarity the wedge is $b_9\le0$. On this full flat domain a nonstatic NEC counterexample therefore needs $b_9>0$ and $\alpha\ne0$; the converse power choice works for every such pair. WEC and DEC force staticity also for $\alpha\le0$; their complementary positive-first region is covered by the negative-second powers, zero-second half-power and positive-pair A. If $F>0$ globally, I and the algebraic limit settle nonnegative first coefficient; the wedge settles the remaining case unless $\beta>0$, where the positive-coupling chart result applies. The $9/11$ amplitude test supplies $F\ge2/11$ and thus overlaps the positive-coupling test for nonnegative $\beta$. Smallness alone does not give a slow variation theorem. Finite-domain de Sitter cuts cannot furnish the required two-ended geodesic.

**Family A.** Substitution $y_A=u_A^2$ cancels the pure speed squares in density; the resulting potential is $\chi_b(u_A^6-3u_A^2)/24$. The positive unstable arm decays exponentially into the past with rate $K_A/2$ in $u_A$. Dissipation $-3u_A^2(\partial_Au_A)^2$ is strictly negative in integral on every nontrivial interval. After any finite time a negative sublevel traps the orbit away from zero and $3^{1/4}$ with bounded speed. The only invariant set at constant limiting energy in this component is the equilibrium at one. This permits overshoot. Since $H>0$, conservation really gives $N=0$ and **the entire residual vanishes**. Normalize $a(-\infty)=1$; exponential past rate decay and future scale growth give absolute convergence. With $H/a\to0$ at both ends, $-2\int\dot H\,dt/a=-2\int H^2\,dt/a<0$. This proves existence, not monotonicity of every orbit or a state identification by conservation.

**Fixed ratio.** On competitive profiles $p_A\le K_A\sqrt3/2+10/3$, hence $a^3\partial_Ap_A$ increases on positive rises through rate $1/2$ at large ratio. A transverse crossing admits orientation with nonnegative acceleration; start at arbitrarily small **positive** rates just beyond. Otherwise a selected rise between small positive levels starts at zero speed or has finite total past speed, so earlier smaller speeds give the required derivative sign. An initially positive lower rate throughout the past is excluded by completeness. For $W_A=p_A^2$, differentiation gives $[(W_A-K_A^2V_A)/\zeta]'=-6p_A-K_A^2r_A/\zeta^2$. Integrate from a positive start $s_A$, using nonincreasing density. The polynomial loss has the stated $+4\zeta s_A^3/3-s_A^4$ and the initial square survives. This prevents stalling from $1/2$ through $z_A$ for sufficiently small starts and sufficiently large $K_A$; going backwards from $z_A$, the density cost is at most $W_A(s_A)+K_A^2s_A^2$. Rationalize the $O(K_A\zeta)$ remainder against $K_A\sqrt{V_A}\ge K_A\zeta/\sqrt2$. Substitution back costs at most $9z_A^4$ by completing the square in initial speed. Send starts down to zero at fixed ratio first. For A later visits have strictly smaller absolute speed by energy. The first-rise loss is at most $3K_A\zeta^3$; expansion near the unique nondegenerate leading peak gives constant correction $3[z_A^2-3z_AJ_A(z_A)/m_z]=9(1-\sqrt2)$. Displacing the peak only gains $O(1/K_A)$ by quadratic loss. No unrestricted attainment follows.

**Free coefficients.** The whole-axis Riccati comparisons give $3|\beta|H^2,12|\alpha|H^2\le A$ and $F\ge1-A$. Thus substantial overlap with the $9/11$ test; neither $9/7$ nor the higher analytical bounds belong to that receipt. For the multiplier I get cross coefficient $p_m-2$, determinant $2p_m-1-p_m^2/4-3s_m(M_0-z_{\rm mult})v_0$. Use the **upper** bound $2\alpha T_0/\beta\le T_0/2$ in the clipped case $K_0=1$ on the positive edge, not equality. The determinant is concave along each upper edge. At the left vertex the product with $D_K$ is $3s_m10^{-6}$, at the join the three minimum scaled controls exceed $.004728,.00003045,.002257$, and right/negative tests use $4-2\sqrt3<.536<p_m\le5$. The low branch is separate and compact. Uniform strictness persists for a small common increase in $M_0$; bounded entries and positive bounded $f$ give the whole-affine reciprocal contradiction. This proves the strict lower bound, not optimality. The $189/95$ obstruction is to the chosen multiplier class, not global feasibility.

For the upper bound differentiate the density directly: $w_b=-r_b'/3$ even at the turn by continuity. For III second pair the least control is about $3.86509\cdot10^{-8}$; the time product $2.4797493181$ **alone would not suffice**. The scalar upper control is $2.479749490$ and the spatial product bounded by $3\beta h^2$. The two simple zeros in signed rate give whole-time bounces and $a\ge1$. For fixed speed only, compactness of the coefficient rectangle and continuity imply attainment, with contact somewhere by otherwise decreasing both products. For the specified endpoint factor two even endpoint contact precludes positive transfer. No such argument for the free infimum.

## 4. Round comparison, charts and tensor signs

The calibration polynomial in square brackets defining $B$ in v8 §4 has derivative $W^2\Xi/3-XY$; $(vW)'=W^2-Y$, so the last term in (6) is $-4\alpha Y^2$. The shifted square follows from $W'=W\tan\eta-Y/v$ on positive profiles. Both limits are needed; a positive cosine restricted to a shorter strip has vanishing primitive but finite affine distance to an interior cut. With bounded $X$ and infinite cosmic time, Lipschitz $v$ has zero limits. At negative first coefficient the upper forcing bound on $\ddot Y+3H\dot Y$ and separated unit means of $Y$ provide bounded derivative points; forward integration and reflection bound both signs of $\dot Y$, then $Y$. The limiting two-point Lipschitz test for arcsine at a maximum of $X$ with zero rate forces the full cosine. Otherwise at ordinary or escaping penalized maxima $Y\to0$, $\limsup H\dot U\le0$, yielding $3\beta\sup X\le A$ and with WEC $\beta\sup X\le1$. Without assumed boundedness, WEC excludes $Y\ge0$ at strict excess by growth of $U$; contraction at negative $Y$ must turn by finite height. The sine-kernel lower comparison on both sides of each turn keeps all such turns away from endpoints, yielding an attained maximum. After bounding $\Xi\le6\sup X$ by the arcsine estimate, use (6) directly up to $\chi<41/16$ in the active cases. Beyond that, $C\ge9a_H/8$ makes both slack-square coefficients nonnegative. At $17/6,51/2$ the factors $4-17/(2\chi)$ are $1,11/3$; the strictly positive $a_Hv^2/2$ term saves equality. With the half floor, strict $CX>1/2$ would instead force blow-up. Then $B'\ge4a_HY^2$ and either nonzero sign of $B$ after reflection forces $Y\le O(v^4)-\mathrm{const}/v$ from the integral of $(Y/v^4)'$, impossible. This does not close the positive-$F$ WEC interval between $17/6$ and $7$.

My round calculation clears with denominator $K^2q^2$ before squaring, differentiates the numerators, and cancels $1-\xi$ exactly. All eight-cell comparisons at the **ten paired** endpoints pass. Lengths are below $\pi$ by the central-binomial formula; center minima exceed $5.46,5.55,5.63$ then $5.18,5.51$. Only the first group has uniform $>27/5$. The integrated $\int Y=\int W^2>0$ but $\int FY\le0$ forces sign change, and Cauchy–Schwarz gives the $3|\alpha||\mathcal I|/L$ excess in (7), not a pointwise excess everywhere. Coupling, amplitude and first-length bounds in group order are
$$
[.0065,.04),\ (1.8,2.1],\ D_1>.24,\ D_2>.15;\qquad
[.01,.09),\ (2,2.3],\ D_1>.30,\ D_2>.37 .
$$
The $2|\beta|X$ brackets are $(1.06,1.20]$ and $(1.22,1.30]$. Dropping the derivative tensor on the same shape gives negative central multiplier; that is not perturbative reduction. I get all fractional ppm floors at depth seven and both absolute billionth tests including depth twelve. At $K=760$ the fraction, **not** the coupling pair, uses weight $.7381$; the opposite slopes at zero and $2113/20000$ give the upper envelope below 8876 ppm, and 8875 passes everywhere at this weight. The absolute extrema lie between consecutive integers starting at 804467 and 2853624 in $10^9\sigma^2 C_*$ units. This tests the recipes, not the search or an available state.

**Global domains.** Successive latitude sines $\tanh x_i$ give the positive hemisphere with products of squared sech factors. The specified line projects onto the great circle and stays in the hemisphere. Every segment has conformal length below $\pi$ and minimizes also on the sphere; integrating a strict speed bound excludes even absolutely continuous timelike competitors. Outward arcs arbitrarily near the equator exit at bounded scale; diamonds can accumulate at the cut. On full sphere and full flat examples with positive scale floor, conserved spatial momentum bounds both speeds on finite affine intervals, including spacelike; compactness or bounded Euclidean displacement gives continuation. Complete spatial slices and conformal speed give Cauchy sections separately. In the wall chart $x_2=\log y$, the designated straight ray has $y=\sec\eta$, $\tau=\tan\eta$, affine measure $b\,ds$. An unrelated null geodesic in the central fiber reaches the horizon in finite $\int_1^\infty y^{-2}dy$; diamonds can approach $y=0$. In the unwrapped extension the central line still minimizes by the round spatial pullback. Bounded normal speed follows from the **signed** fiber constant; bounded reparametrization rate and complete lifted quadric geodesics ensure continuation. Diamonds still reach arbitrarily close to the timelike boundary, so no global hyperbolicity. Completeness rules out a proper connected smooth same-dimensional extension by a convex-normal exit geodesic, not low-regularity extensions or extendibility of the cuts themselves.

Global NEC/WEC/DEC/SEC in order, $B_v(d)=(1,[d\ge0],[d\ge0],[d\le0])$. Negative null value defeats all four tests. For isotropic NEC add $\rho\ge0$, $2\rho-N\ge0$, $3N-2\rho\ge0$ for WEC, DEC and SEC respectively.

| Profile | Total $G$ | Residual $D$ | Model $T^Q$ |
|---|---|---|---|
| Static flat |1111|1111|1111|
| Cosine or exponential |1110|$B_v(1-\beta h^2)$|$B_v(\beta)$|
| Einstein static, $d_s=(\alpha+\beta)/a^2$ |1111|first three iff $2d_s\le1$, SEC iff $d_s\le0$|all iff $d_s\ge0$|
| Family A |0000|1111|0000|
| Both zero-null-sum powers and polynomial rows |0000|1110|0000|
| Other NEC powers |0000|quadratic tests below|0000|
| Round recipes / walls |0000|1110 / 1001|0000|
| Unreduced scalar comparison on outer Casimir geometry |1110|1110|1110|
| Short $H=t$ / whole $H=-t^3$ |0000 / 1100|1101 / 0000|0000|
| Zero-coefficient cosh and sinusoidal controls |0000|0000|1111|
| Smooth whole-axis I alone |11??|????|????|

For other powers add $\beta h^2\le1$, $\min(r_b-g_bw_b)\ge0$, $\min(3g_bw_b-r_b)\ge0$ respectively, using monotonicity of $r_b$ and quadratic minima. Round $\rho\ge1.9\sigma^2$, $2\rho-N\ge3\sigma^2$, positive limiting vacuum density excludes SEC. Mirror density $p$ becomes negative; pressures $(\rho,-p,-p)$ give SEC sum $\rho-p$. Negative total contraction under residual NEC forces model contraction at most as large there, not a tensor norm statement. Under I alone the open case is impossible so total WEC follows. Unknown states remain ????; a conserved residual does not identify matter. For strict closed profiles $d\phi/dz=\sqrt{\widehat N/(1-\xi)}$ extends periodically and stays positive; the primitive is **not** periodic. Reversing the potential gives the wall stress with spacelike gradient.

## 5. Normalization, variation and matter

Compactly supported inverse-metric variation of the full $R^2$ term gives $-H^{(1)}$; physical stress multiplies variation by $-2$. With absorption $8\pi G_{\rm N}$ this implies $\Delta\alpha=-96\pi G_{\rm N}\kappa$, independently giving physical trace increment $-12\kappa\Box R$. The unshifted weights in $\ell_P^2/(360\pi)$ are $(1,1),(3,11/2),(-18,62)$ or $(12,62)$ per real scalar, Majorana and vector. Compensation of $+30$ per vector in the first numerator preserves the law; changing it uncompensated changes the equation. The vector-only lower ratio $31/9$ on the negative-first side exceeds $17/6$, unlike the distinct $+12$ ratio $31/6$ on the positive side. No such list gives the wall's negative second coefficient. The static vector densities are 132 and 222 in units of $\ell_P^2/(360\pi a^4)$, not discretionary radiation.

* At $(12,0,1)$ and $(8,0,1)$ the first prescription gives $(-6,74)$ and $(-10,70)$ versus $(24,74)$ and $(20,70)$; $\kappa=m_c/(1152\pi^2)$ offsets the difference. Central $R\ell_P^2$ is approximately $113.1314/m_c,129.0690/m_c$, requiring at least 114 and 130 copies just to get below one there. Fixed products and variation ratios do not improve with this rescaling.
* Use ratios of supremum norms, zero convention for $Y\equiv0$, not division at local zeros. An inactive length gives no slowness information. For the cut $H=t$, $A=9/4$, $\inf F=1/4$, no variation of $Y$; for the cubic, $\inf F=1$ with unbounded curvature and no finite variation norm. Static round $A=a^{-2}\max(6|\alpha|,2|\beta|)$, $F=1-2d_s$ and no variation. Cosine or exponential $A=h^2\max(12|\alpha|,3|\beta|)$, $F=1-(4\alpha+2\beta)h^2$. The two powers give $(A,\inf F)=(3,0),(8/3,-8/9)$ and $(D_1,D_2)=(4/(3\sqrt3),2),(4/(3\sqrt6),1)$ from differentiating squared sech. On $\sqrt{|\beta|}$ the first is inactive and the latter gives $(2/\sqrt6,9/4)$. The second power at $(28,0,1)$ with $+12$ has $m_c h^2\ell_P^2=2\pi$; $(82,0,1)$ with $-18$ matches its ratio too. A08a.15 under $(354868,0,13411)$ at $+12$ and $(1066678,0,13411)$ at $-18$ has unshifted first numerators 515800 and 825280 per specified list. My zero-transfer interior sample gives $m_c\ell_P^2 V_{\phi\phi}\simeq-2708.488,-1692.805$ at the last scaling. At III second pair, shifted scalars give $h^2\Delta\alpha=-.26823037$ and $n_s\ell_P^2 V_{\phi\phi}\simeq-1.22065412\cdot10^{10}$; $\inf F=-.76230742$, center $D_2>1.14429$, quarter $D_1^2>.31957$. The samples are not extrema or stability criteria. For .30 at $31/6$ take pure $+12$ vectors: $n_v h^2\ell_P^2=.999(360\pi)/62$, not small for one. The separate fixed-trace mass squared $-1/\alpha$ at $\beta=0$ is not this potential curvature.
* Family A has $A\ge\max(3,12/\chi_b)$, $\inf F\le-1-4/\chi_b$ from its future limit. Energy bounds $|p_A|\le K_A y_A\sqrt{1-y_A^2/3}\le\sqrt3 K_A/2$. For $K_A\ge10$ the first-rise lower square at $1/\sqrt2$ is $5K_A^2/12-3K_A/(2\sqrt2)>0$, with no earlier stall since the loss is at most $3K_A y_A^3$. The speed equation gives $\partial_Ap_A\ge K_A^2\sqrt2/3-9K_A/4$. Divide by $K_AM_A$ and use the forward lower parabola bounded by $M_A$: $2(M_A-p_A)\|\partial_A^2p_A\|_\infty\ge(\partial_Ap_A)^2$. Thus both exceed the $.1$ caps. At $9/4$ I get $A=16/3$, $\inf F=-25/9$, first-length $2/(3\sqrt3),1/2$, second-length $1/\sqrt3,9/8$. The limiting $H^2\ell_P^2$ is $360\pi$ divided by the second numerator. No perturbative control follows.

**[27] and R19v7E5.** Their (1)–(4) use the same signature and the negative of our wave operator. For conformally coupled massless zero moments, (19)–(21) give $k_2=0$, $k_4=6/(8\pi G_{\rm N})$, $k_3=1/(240\pi^2)$. In (21) the bracket divided by $a^2$ is $H\ddot H+3H^2\dot H-\dot H^2/2$; multiplication of the constraint by $-2/(k_4a^2)$ gives $\rho/3=0$, identifying $\alpha=k_1/k_4,\beta=k_3/(2k_4)$. Their fourth-order bracket is $\ddot U+3H\dot U$; (19) is the trace, and (23) yields the zero and $1/\beta$ constant squared rates. Thus $\Delta\alpha=16\pi G_{\rm N}(3c_3+c_4)$ above the equal pair, exactly $\kappa=-(3c_3+c_4)/6$. Theorem 1 requires positive initial scale, three derivatives and nonvanishing logarithmic coefficient, here $k_1\ne0$; A supplies constrained data. Part (iii) gives a Hadamard state on the solution interval. P. 10's vacuum sentence says $t_f$ where the preceding flat region uses $t_i$; take vacuum **before** switching. For $t_i=-\infty$ choose two finite earlier switch slices and propagate back from the common region. This is an application of that proof, not an independent quantum construction or a derivation of the entire expanding orbit from a local uniqueness theorem. The state is not supplied for arbitrary field lists by matching coefficients.

**Radiation and scalar endpoints.** With unit round scale of length, $C_r$ is an area; in dimensionless flat normalization it is inverse area. Adding $C_r/a^4$ to the model subtracts $4C_r/(3a^4)$ from the residual sum. Positive radiation alone is 1111, negative 0000. Under allowed nonnegative transfer the round residual retains DEC since $p_r\le0$ and NEC holds; limiting density excludes SEC. A and both zero-sum powers lose NEC immediately, as does the original polynomial for any positive transfer because $4.486h>4h$ even after rescaling. For .12, .15, III the log losses are below $.157,.102,.398$. With the control floors below this confirms sufficient ppm $150;80,30,2,.2;6,.075$. Strict transfers leave the changed residual 1110 and total and changed model 0000. Endpoint curvature in $h^2$ units is $p_e(3-p_e)$ by the angular second derivative, $1.697951$ originally and $2$ for factor two. At .30 the $4/p_e=40/19$ term survives the inverse-field substitution with coefficient $k_e/63$: the integrated field coefficient $-k_e/[3p_e w_e(1+\gamma_e)]$ changes sign on inversion, and the explicit potential subtraction is $-k_e/3$. Thus curvature $2.09$ and only a $C^2$ endpoint for the stated positive loads, not analytic periodic continuation.

At III saturation I isolate 14 critical cells per pair with one sign change each. The winning local quotients, other-cell lower bounds and $J_r>3/5$ separate the winners. My independent midpoint-log check uses composite Simpson, not the manuscript's power truncation. On $[0,1]$, differentiating $P_{b,0}(\log J_r)'=-Q_b$ four times gives a fourth integrand derivative bound $33591949$, hence error below $6.64\cdot10^{-10}$ before floating conversion. The manuscript's geometric-series error is at most $6.07(.129)^{13}/.871<2\cdot10^{-11}$; the displacement bound $7/2^{23}$ dominates both. Results agree with the ppm intervals $(19.01275,19.01280),(.1672234,.1672242)$. Numerical exponentiation in my code is diagnostic, not an extra interval certificate. At a smooth finite canonical multiplet turn, velocity vanishes and jerk equals $-3H$ times acceleration, forcing $n_b'''=-9\sqrt{y_b}n_b''$ in $ht$. Substituting the contact representation **after** differentiating gives the v8 obstruction; my controls exceed 574 in both boxes. DEC at contact therefore does not supply such a turn.

**Changed versus fixed.** In the flat signed test the changed null condition is exactly $d_t\ge\max(0,-B_\omega/2)$. Original model NEC requires $A_f\le0,2A_f+B_\omega\le0$; WEC and DEC additionally $B_\omega\ge0$, SEC both nonpositive. For $m_f=\max(|\alpha|,|\beta|)\omega_f^2\le.001$, $-C_r\ge\omega_f^2$, the products are bounded by $3m_f$, $\inf F=1-A_f-\max(0,B_\omega)/2$, and the larger active length gives $4\sqrt{m_f}/(3\sqrt3),2m_f$. In this regime $G,D$ and changed model fail all four, changed residual 1110. On the round signed test the coefficient norms below make the derivative numerator $>6-.055-10^{-6}(308+14)>0$. At zero coefficients the integrated threshold $\le7\delta_c^2/4$ is much smaller than the pointwise $6\delta_c/(1+\delta_c)^3$; intermediate changed residual is 0000. The original round model's two endpoint tests force $\alpha\ge0$ and the $5/6$ point $\alpha\le0$, leaving only the zero pair 1111 and all others 0000. On the stated small choice $A<1.3\cdot10^{-5}$, $\inf F\ge.999993$, and even the larger length gives ratios $\le.058,.00036$, but **only changed NEC** holds. Original residual, total and changed model 0000, changed residual 1110. Neither example is a fixed-law exception or negative-radiation state.

At round equality the signed root makes $\partial_c\phi$ nonzero through the turn and retraces one potential; $\|\Pi_c-(6x_c-5)\|_2<.22$ controls two divided-difference derivatives by geometric sums, hence $L_d>5.78$ and logarithmic derivative bounds $.039,.041$. These imply the stated convexity bounds. Positive slack instead gives negative divergent central curvature as slack tends to zero. Differentiating the force gives $W_d-t_d(W_d)_{t_d}=d_{\rm sl}-t_d^2(L_d)_{t_d}$ in v8's notation. The leading terms of $D_d$ are $l_1^3 L_d(1)d_{\rm sl}-l_1 L_d(1)^2 k_d t_d^2$. Local strict concavity and negative margin off the origin give one positive squared root, two arms and the fourth-root width in $|z_c|$ for **small** positive slack. Neither field reversal nor curvature sign on the traversed interval proves dynamical stability.

On [26]'s outer reduced orbit $X=h^2+y_J$, $Y=-2y_J$, so the scale is below the de Sitter cosh and height above $\pi$: no line despite completeness. Reduced radiation and cosmological pieces are 1111 and 1110. Unreduced $3\beta y_J^2$ cannot be absorbed into these; for the equal scalar $w_J<1$, $8\lambda_J<1$ imply positive residual multiplier, positive null sums and positive dominant gaps for all three. Limiting positive densities exclude SEC. At $\lambda_J=10^{-8}$, $A=1.2\cdot10^{-7},D_1\le.0004,D_2\le2\cdot10^{-7}$ by differentiating $a^{-4}$, but total convergence is positive.

## 6. Journal evidence only, not v8 or comparator conclusions

**R19v8E1 · .34q–s.** I rederived the equations in the [assigned excerpt](../../logs/20261231T060002Z.md#a-derivative-obstruction-at-every-positive-ratio). Write $u_a=y_A/K_A$, $s_a=p_A/K_A^2$, $x_a=K_A\tau_A$, $v_a=s_a/u_a$. The density constraint gives $2s_a'/u_a=v_a^2+1-K_A^2u_a^2-6s_a$; the independent zero-sum equation gives $s_a''+3u_as_a'=(1-2K_A^2u_a^2-6s_a)s_a$. Primes are $x_a$ derivatives. At the past saddle $v_a\to1$. At fixed positive rate, oscillator kinetic energy is proportional to $s_a^2/u_a$, strictly smaller on later visits. No return to a first turning height is possible because it already has zero kinetic energy. If no first turn occurs, every visited height is on that rise. Both limiting speeds vanish, so the nonzero absolute speed maximum occurs on the rise. Energy gives $v_a^2\le1-K_A^2u_a^2/3$, $K_Am_a\le\sqrt3/2$; at the positive maximum $6m_a=v_a^2+1-K_A^2u_a^2\le2$.

On the rise $u_a\,d(v_a^2)/du_a=1-v_a^2-K_A^2u_a^2-6u_av_a$. Subtract $(1-d_a u_a)^2$ to obtain the journal equation with forcing $(d_a^2-K_A^2)u_a^2+(4d_a-6)u_a(1-d_a u_a)$. While $v_a>0$ and $u_a<1/d_a$ the integrating factor behaves as a positive constant times $u_a$ at zero; the boundary term vanishes. With $d_a=\max(3/2,K_A)$ this proves $v_a\ge1-d_a u_a$, excluding even limiting stalls before both probes. Conversely at $K_A\le3/2$ taking slope $K_A$ gives $v_a\le1-K_Au_a$ before equilibrium. A first stall below it has strictly positive acceleration, impossible from above, and the upper logistic bound excludes finite arrival at equilibrium. No small-ratio monotonicity shortcut is used for large ratios.

At $u_a=1/(4d_a)$ the quadratic for $s_a'/u_a$ is increasing at $v_a\ge3/4$. Retaining its drag dependence gives
$$
 D_1\ge\frac{3/4-9/(16d_a)}{4d_am_a}.
$$
For $3/2\le d_a\le3\sqrt3/2$ use $m_a\le1/3$; the resulting bound decreases since its derivative has sign $3/2-d_a$. Above the join use $d_am_a=K_Am_a\le\sqrt3/2$; the bound increases. Their common value is $\sqrt3/8-1/16$, proving M1 and the weaker claimed $.1082$. For $K_A\ge3/2$ the half-rate probe gives $K_Am_a\ge1/4$, and at the speed maximum $-s_a''/m_a=v_a^2+K_A^2u_a^2\ge2K_Am_a\ge1/2$. For smaller ratios use $u_a=1/3$, $v_a\ge1/2$. Then
$$
 -3s_a''=5v_a^2/2-2v_a+1/2+(2v_a-1/2)K_A^2/9\ge1/8 .
$$
As $3m_a\le1$, $D_2\ge1/8$. At equality of the regimes the logistic orbit passes both lower estimates.

For $K_A\le3/2$, $m_a\ge1/6$. For $u_a\le1$ the two nonnegative terms in the speed derivative are each at most one. Above one, reached only when possible, the forcing for $s_a'$ has magnitude at most $3s_a\le1$ and $(\partial_{x_a}+3u_a)u_a^{-1}=3-s_a/u_a^2>1$. Comparison at one gives $|s_a'|\le1/u_a$ there. Hence $|s_a'|\le1$, $|s_a''|\le4$ globally. **Multiply** by $K_A^j$ to change to $\sqrt\beta$; the bounds $6K_A,24K_A^2$ both pass at $K_A\le1/60$. But $A\ge12/K_A^2$, limiting $F=-1-4/K_A^2$. This is not simultaneous control or a result for every expanding solution.

**R19v7E1 · .35d–i.** In the [earlier journal](../../logs/20261230T150002Z.md#comparing-first-visits) use the regular zero-sum third-order equation in v8 with data $(0,d_L,0)$, $d_L>0$. Reflection gives odd rate; conservation fixes $K_A^2r_A=d_L^2$. Zero data give staticity, **not** A. The first integral $W_L=d_L^2+K_A^2V_A-6\zeta\int_0^\zeta U_L$ has no linear term since initial speed derivative is zero. Through the cutoff $b_L=\min(1/2,K_A/48)$ for $d_L/K_A\le\min(b_L/32,b_L^2/(8K_A))$ the relative loss is bounded by $b_L^2/3+6b_L/K_A<1/2$ against the undistorted square. The energy loss there is at least $3K_A b_L^2/(8\sqrt2)>K_A d_L/4$. At $d_L/K_A$ the potential is at least $-K_A d_L/4$ and rises to the lower equilibrium for sufficiently small $d_L$, leaving a compact forward trap with only the upper equilibrium invariant at constant energy. At all later visits the speed magnitude is smaller than on first visits, so the latter control all products.

For $D_L=W_L-W_{\rm A}$ and $B_L=U_L+U_{\rm A}$ use $(D_L-d_L^2)/\zeta$ as the regular unknown. Its integrating factor gives the stated exponential kernel; near zero $B_L\le d_L+2K_A\zeta$ and $\zeta/B_L$ stays bounded. Thus the integral diverges logarithmically at fixed small positive rate as $d_L\downarrow0$. At each possible zero $D_L'=-d_L^2/\zeta$, also as a left limit at a simultaneous stop because $D_L/B_L=U_L-U_{\rm A}$. Hence no recrossing or common final height. First choose a small rate cutting off products well below peak, then a small load. Strict improvement on the remaining compactified perturbed rise follows even at an asymptotic stop.

At large $K_A$, the loss is $O(K_A\zeta^2)$ uniformly through $7/5$ for $d_L\le K_A$. The leading peak gap localizes the normal product to $[1,7/5]$ for the small global loads. For arbitrary competitive starts, the damped quotient comparison loses at most $K_A^2s_A$ initially and another $K_A^2s_A$ by integration. Previous no-stall covers the approach to $1/2$; then this bound gives passage beyond the peak. Let $s_A\downarrow0$ first. The kernel bound with $B_L\ge\max(d_L,K_A\zeta)$ excludes $d_L\ge1/32$ uniformly for large $K_A$. For positive load square, twice differentiating gives positive forcing $3(\partial_{d_L^2}W_L)^2/(2U_L^3)$ for the damped second-derivative quotient, with zero initial limit and first sensitivity one at zero. Thus strict convexity of each squared speed rules out two minimizing loads by testing a maximizing height at their midpoint. This is uniqueness within the family only.

For the exponential refinement the normalized kernel is $L_*+O(1+L_*/K_A)$. Comparing at a vacuum maximizer bounds the improving load exponent below by $1/(3z_A)$ in the limit; testing any larger fixed exponent at its own peak and bounding the gain above by $O(d_L^2(1+L_*/K_A)/K_A)$ excludes a larger limiting optimizer exponent. For $L_*/K_A\to1/(3z_A)$ the relative undamped speed error is $O(\zeta/K_A)$, giving only $O(1/K_A)$ in the scaled integral of $1/B_L$ **despite** the logarithm. With $b_p=\sqrt{1-\zeta^2/3}$, the straight inner substitution $\zeta=e^{-L_*}\sinh w_p$ contributes $\log(2\zeta)+1/2$ above $L_*$; restoring shape adds $\log(2/(1+b_p))$ by domination by a multiple of $\zeta$. The exponential correction is $-3\sqrt3\arcsin(\zeta/\sqrt3)L_*/K_A+o(1)$: uniform primitive error $o(1/K_A)$ times $L_*$ is harmless, and the lower-end primitive vanishes linearly. Both peaks have displacement $-3/(2K_A)+O(K_A^{-2})$ since $3J_A(z_A)+z_A m_z=3$ and the leading stationarity slope is $-2$. This contributes $+1/3$ in the offset. Sandwiching the gain at the two maximizers gives the journal factor proportional to $e^{-2s_*}(s_*-c_0+1/2+o(1))$ for $s_*=L_*-K_A/(3z_A)=o(K_A)$. The trial $s_*=c_0$ excludes both unbounded directions; its unique limiting maximum gives offset $.38982715$ and prefactor $1.45914334$. Not an onset estimate or a numerical optimizer.

**R19v7E2 · .13i.** In [20] p. 1958 (39) the mixed denominator looks cubed in the supplied scan. For lapse $n_L$ and arbitrary-coordinate speed $v_L$, the gauge shifts have highest derivatives $(v_L,n_L)$ times the shift's second derivative. The quadratic Hessian contracted twice with this direction is $4av_L^2(n_L^{-3}-n_L b_{\rm mix})$ for mixed coefficient $-2ab_{\rm mix}v_L$. Equivalently in $v_LE_a-n_L\partial E_{n_L}$ the two leading coefficients are the Hessian times that vector. Thus unrestricted invariance forces $b_{\rm mix}=n_L^{-4}$; terms affine in highest jets or total derivatives cannot repair this. At unit scale and speed the printed candidate gives $16,0,-1/2$ at lapses $1/2,1,2$. Blind at unit lapse or turn; no mode claim or journal correction.

**R19v7E3–4 · .14g–j.** Only the [shorter equality orbit](../../logs/20261230T150002Z.md#more-fields-cannot-smooth-the-limiting-potential), $\beta<0$ and changed residual, not III, §4 recipes or [26]. Write $H^2=h^2-z_e^2-d_ez_e^4$, $w_s=4hB_e z_e^4$, $s_e\sim B_e z_e^4$. The limiting gradient is zero (otherwise acceleration tends to a nonzero vector), so it is $O(s_e)$. Differentiating $\nabla V=w_s(Hn_e-\dot n_e)$ gives bounded first and second direction derivatives and
$$
 \ddot n_e-5H\dot n_e=[(-4h^2+5z_e^2+6d_ez_e^4)I-M_e]n_e .
$$
Translated limits in local $C^1$ are bounded entire. The characteristic equation $\lambda^2-5h\lambda+4h^2+\mu=0$ allows only constants at Hessian eigenvalue $-4h^2$. Hence projection there has norm tending to one. If the Hessian error were eventually $\le(5-\varepsilon)z_e^2$, half the squared projected norm would have strictly increasing $a^{-5}$-weighted derivative tending to zero, impossible for a function bounded above by its limit. Thus limsup divided by $\sqrt{s_e}$ is at least $5/\sqrt{B_e}$, attained on the straight arm. Parallel frames converge by finite length in a smooth positive target; there is no commutator in a single trajectory derivative.

With neighbourhood half-Hölder Hessian, the projected derivative is $O(z_e^2)$ by backward integration and perpendicular component $O(z_e)$ by unit length. Complementary forcing is $O(e^{-2ht})$; subtract growing homogeneous modes by the future bound. Even resonance at $-2h$ costs only $te^{-2ht}$. A nonzero first turn $n_e=e_0+z_e v_e+o(z_e)$ requires exponent $-h$, i.e. eigenvalue $-10h^2$. Applying the translated operator to $(1-e_0\cdot n_e)/z_e(t_j)^2$ gives $7h^2|v_e|^2$ at translated time zero in the limiting function. This distributional argument gives a pointwise conclusion because the field increment on each compact translate is $O(z_e(t_j)^4|\Delta t|)$ and the normalized Hessian differences are equicontinuous. Thus the radial coefficient is $5+7h^2|v_e|^2$.

In the [two-field construction](../../logs/20261230T160002Z.md#a-turning-field-at-the-round-endpoint), longitudinal and transverse coordinates are orders $z_e^4,z_e^5$; subtracting the transverse linear gradient leaves order $z_e^7$. With the cone cutoff the potential correction's derivatives through order three cost $O(X_e^{11/4-j})$ in longitudinal coordinate $X_e$. Split separations at half the larger $X_e$: use the third derivative on shorter segments and the two Hessian bounds otherwise. This gives a $3/4$-Hölder Hessian across the zero extension for that term; the longitudinal potential's second derivative is half-Hölder by its convergent fractional expansion. A partition in the monotone coordinate preserves value and gradient since both match on the arc. The probes below use $z_e=.01$, not the journal mesh. No phantom, infinite-dimensional or stability conclusion.

## 7. Static scope and public evidence

I compared original checkout static exports, local copies and [public pin](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs) by SHA-256, **99/99** files across the eight relevant projects (83 bound files including all split modules plus the two digest files per project). No proof job. Prefixes below identify the files, with full hashes in the linked receipts. The solution column identifies Main, not a concatenation of imports.

| anec- suffix | Challenge | Main | Accepted, plain then paranoid |
|---|---|---|---|
| frw-rigidity-kernels | [7073ea57295c](../proofs/anec-frw-rigidity-kernels/Challenge.lean) | [163415add80a](../proofs/anec-frw-rigidity-kernels/src/Main.lean) | [150, 152](../proofs/anec-frw-rigidity-kernels/receipts.json) |
| small-curvature | [3d5bbc73cff9](../proofs/anec-small-curvature/Challenge.lean) | [f66adb512774](../proofs/anec-small-curvature/src/Main.lean) | [79, 91](../proofs/anec-small-curvature/receipts.json) |
| effective-coupling | [1407629e2791](../proofs/anec-effective-coupling/Challenge.lean) | [c8a4109196d2](../proofs/anec-effective-coupling/src/Main.lean) | [57, 58, 60](../proofs/anec-effective-coupling/receipts.json) |
| m2-gh-6 | [33f2db47a6c6](../proofs/anec-m2-gh-6/Challenge.lean) | [42e3159deaa4](../proofs/anec-m2-gh-6/src/Main.lean) | [146, 148](../proofs/anec-m2-gh-6/receipts.json) |
| m2-gh-7 | [2df5523797ad](../proofs/anec-m2-gh-7/Challenge.lean) | [d695ff73807c](../proofs/anec-m2-gh-7/src/Main.lean) | [160, 167](../proofs/anec-m2-gh-7/receipts.json) |
| effective-coupling-wide | [27848f7b387b](../proofs/anec-effective-coupling-wide/Challenge.lean) | [8afe4e9689c0](../proofs/anec-effective-coupling-wide/src/Main.lean) | [120, 121](../proofs/anec-effective-coupling-wide/receipts.json) |
| effective-coupling-static-wide | [94eebbe78717](../proofs/anec-effective-coupling-static-wide/Challenge.lean) | [b9125fd73d71](../proofs/anec-effective-coupling-static-wide/src/Main.lean) | [123, 128](../proofs/anec-effective-coupling-static-wide/receipts.json) |
| effective-coupling-wide2 | [0af3d1e8e98b](../proofs/anec-effective-coupling-wide2/Challenge.lean) | [4f6b9ac3bd18](../proofs/anec-effective-coupling-wide2/src/Main.lean) | [155, 161](../proofs/anec-effective-coupling-wide2/receipts.json) |

All eight target theorem strings matched solutions modulo whitespace; my extraction of definition, structure and abbreviation blocks found 5, 53, 51, 5, 8, 52, 52, 52 matching per row after whitespace removal, using the 27 split modules in the last row. No missing non-Mathlib module in their import lists. That is a textual check, not proof of elaboration equivalence. Challenge/Main module configuration, target names, nanoda, permitted Classical.choice, Quot.sound and propext, both implicit flags disabled, Lean v4.35.0. Same resolved revisions in all eight:

~~~text
mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679
plausible dfa4f38190d07c37e315953e08b90fe2d95b3c24
LeanSearchClient d6b4c7be5be75ec4917c873ac50c756dc1436372
importGraph a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93
proofwidgets df72b022e558978a1c50264cfc4d7fec86fa8e04
aesop 4a174c490d8707121c4a9290800489f105d85e07
Qq dce0ad79c486cb1fb504af04f953c3466b0c6db8
batteries 66e469188fe07963e5cf666c7d4433f45b8131c5
Cli c24fe6078c630e89b489bffe59b3e20ac30d12c8
~~~

Preserve [the export warning](../proofs.md): Mathlib inputRev is tag v4.35.0, Lake requests the exact resolved hash; a present checkout agreeing with that hash cannot prove the historical dependency contents. Receipt status accepted, exit 0, challenge and solution digests match. Plain lists nanoda and lean-default; paranoid adds leanchecker-paranoid, lean4lean, con-leche and con-ron. Reported list, not independently observed checker execution.

* A09b: the final fenced target with terminal LF hashes to 7073ea57295c91f8ad63c277ad5319b3547de584b97f1e937a703df60473a17c. Definitions at Challenge 10–29, Main 73, 428, 478, 578 onward: parameters real constants, derivatives via pointwise HasDerivAt, first chart scalar clause with implications at positive $Y$ only, different universal flat jets and global signs for the second, antitone and conditional constancy consequence. No Einstein-law hypotheses, field states, sign $F$ on all points, existence of limits, geodesics or endpoint removal in this target. I traced the two bracket differentiations and final implication, not a proof replay.
* Small-curvature 291–305 and effective-coupling 277–285: full Euclidean flat chart and all-real nonzero affine solution, smooth scale and component law; no achronality or absolute convergence needed for these flat statements. Global amplitude and positive coupling are separate sufficient tests. Not proofs of the higher analytical thresholds. In m2-gh-6 49–72 and m2-gh-7 62–95, read open-strip jet and both one-sided primitive limits literally. In particular GH in the path is not a certified causal property; clause 5 of the latter is strict.
* Wide 48–64, 103–134, 158–237, 246–262, 274 onward and parallel targets: mixed curvature contraction and one final scalar contraction, all sixteen field components, smooth Lorentzian metric and time function with timelike gradient, smooth symmetric tensors, total conservation, NEC or WEC residual, a single conformal pullback, pointwise Schouten decomposition, $f,F$ floors as specified. MC asks absolute integrability of the total contraction, nonzero all-real affine line and absence of the specified future timelike absolutely continuous competitors (a.e. condition); it is not a claim of causal completeness of the chart. Negations distinguish WEC with both floors, WEC with $F$, NEC with $F$ in the cosmological case versus reversed NEC both or $F$ in the static one. Wide solutions use squared sech (sg) and exponential (Ex) with $x_2=\log y$; see Main 4475,5647 and static Main 3066,3882. The widened proof Main 285,352,425,492 imports the split layer, definitions in [W2Base1](../proofs/anec-effective-coupling-wide2/src/Lemmas/W2Base1.lean); 155/161 do **not** cover the failed monolith. No automatic transfer of the extensions, DEC or coefficient bounds.

**Order.** A09b creation 06:13:09 and attempt 187 at 06:13:37 on Dec 12 2026, alleged earlier freeze and axiom audit are internal evidence. Receipt finishes 06:14:28 and 06:16:59 UTC precede the first public target and solution entries together, [8c403a4e258f](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) at 09:11:40; the split Main path likewise begins there. Public [paper history](https://api.github.com/repos/benbromhead/alcubierre_metric/commits?path=research/papers/frw-classification.md) in my response, oldest first, revision prefix to paper SHA-256 prefix:

~~~text
993b318494bd 0be3e7357931
fdf8f323260f 6e2bf00142ab
cdb6fd77ed6a e26a754dad89
4264879b2963 02662d37bf56
87e3f27df462 ea87cbb8423f
ab624b097dfe 5953222a30ed
b6f0ba6f18d0 8ba4a7acba89
~~~

Last observed paper revision Dec 30 15:33:35 UTC, **not** v8. Missing review 10 is not a vote. Public backfill cannot order target before solution. Historical dependency trees, checker builds, private initial submissions, failed attempts, raw logs and ordered freeze are not independently replayable from these files. Static accessibility resolves only the location issue.

## 8. Primary comparison ledger

Numbering follows v8. I opened the indicated passages of these specific PDFs. Numbers after authors are PDF page indices unless journal pagination is explicit. Hashes identify bytes by SHA-256 prefix. These are comparisons, not verification of the source proofs.

[1](https://arxiv.org/pdf/1707.09058v2) Woolgar–Wylie 2,4,15–16,20 (1.1), Theorem 1.6(i), (4.5),(4.7), Lemma 4.2(2), proof before (5.4). The printed higher-dimension clause and ensuing weighted-completeness language/proof do not align transparently. The conformal affine integral is $\int e^{-2\psi/(n-2)}d\ell=\int f\,d\ell$. I do not infer divergence from ordinary completeness and positivity. (9ef709aeb7bb)

[2](https://arxiv.org/pdf/gr-qc/9503020v1) Jacobson–Kang–Myers 14–15 (25–26): horizon entropy expansion $\theta+\partial\rho$, positivity of $1+P'$ and matter NEC; not two-ended flat staticity. (e86391d32a81)

[3](https://arxiv.org/pdf/2605.18965v2) Burwig–Easson 4–5 (2.6), Theorem 1, (3.4–5): complete flat/open both tails, normalized total $-2[H/a]-2\int H^2dt/a+2k\int dt/a^3$. Joint liminf is not an independent-endpoint equality. (1369f32df130)

[4](https://arxiv.org/pdf/2608.29556v4) Zhang–Zhou 11 §VI Theorem 1: Bianchi I complete geodesic with generator NCC and every time a transverse direction in the momentum kernel satisfying NCC. Isotropy after I suffices. (00f8d5c58832)

[5](https://arxiv.org/pdf/hep-th/0202094v3) Leblond–Marolf–Myers 16 §5.2 Fig. 6: square versus tall conformal diagram, no statement that every tall spacetime has a line. (791249002664)

[6](https://arxiv.org/pdf/gr-qc/0007021v2) Gao–Wald 11 Corollary 1: compact Cauchy surface, global hyperbolicity, null completeness, convergence and genericity; de Sitter fails genericity. (88ad8aae4851)

[7](https://arxiv.org/pdf/gr-qc/0703131v1) Galloway–Solis 3 Theorem 1.2: globally hyperbolic asymptotically de Sitter vacuum in four dimensions with positive cosmological constant and a line between infinities. Open subset containing a Cauchy surface, not maximality. (39fc87bfe645)

[8](https://arxiv.org/pdf/2106.09037v1) Folkestad–Hernández-Cuenca 6 Theorem 1: connected null-complete zero-null-curvature base, bounded $C^2$ logarithm, NCC of rescaled metric forces constancy. Not an arbitrary unbounded reweighting. (f8f279b9fe0d)

[9](https://arxiv.org/pdf/hep-th/0602260v2) Skenderis–Townsend 2 after (4): potential, normal and slice sign changes; not the higher-curvature residual theorem. (d9cfe15edcdb)

[10](https://arxiv.org/pdf/0809.0005v2) Pujolàs 10,15,17 (10),(21–22),(24–25), n.6: AdS slices and Casimir interval with local $R^2$ omission, not a free assignment of the reversed coefficients. (64096ee0c237)

[11](https://arxiv.org/pdf/1211.4628v1) Nakayama 4–5 counterterm discussion (16–18), $b'=0$ choice. No finding of a published error at (15). (bee6789aae3c)

[12](https://arxiv.org/pdf/0712.2786v3) Grisa–Pujolàs 9–11 (3.2),(3.4–9): trace-free state term, Euler with minus sign and local wave term. Majorana counts and negative-vector prescription. (6cc805557b48)

[13](https://arxiv.org/pdf/hep-th/0010232v4) Hawking–Hertog–Reall 7–8 (2.6–11),(2.13–16) and following: Dirac counts; zeta/point splitting −18 versus dimensional +12. Euclidean regular vacuum fixes their constant to half their alpha, not arbitrary flat transfer. (7260b86c383a)

[14](https://arxiv.org/pdf/2308.11040v1) Gao–Anderson–Link 9,12,14–16 (2.13a,b),(3.2a–d),(4.1–6b): opposite third tensor compensated, +12 closed vacuum and separate classical radiation. Reduction inserts classical radiation plus cosmological dynamics in derivatives and rejects divergent root. (ecd5ce6c5f3b)

[15](https://arxiv.org/pdf/gr-qc/9211002v1) Parker–Simon 7,11,13–16 (2.3–6,10–13),(3.5–15): single final contraction, shifted closed radiation already present. Division at (3.8) restricted off a turn; forcing signs differ between (3.12),(3.14) in the preprint. No inference to final printing. (ccde53248f8e)

[16](https://arxiv.org/pdf/0705.3193v2) Graham–Olum 2–3 Condition 1: conjectural self-consistent achronal condition, well below Planck scale. A negative Einstein integral alone does not test its full scope. (1204eaeeb0c6)

[17](https://arxiv.org/pdf/0708.0411v2) Santos et al. 2–3 (6–8),(15a): Jordan-frame Hessian and separate tests; opposite displayed flat scalar sign. Cannot identify residual and geometric NEC. (c503f0fc9aef)

[18](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf) Simon 1990 journal 3730 §§V–VI: vacuum perturbative constraints and matter caveat, not a general exclusion of higher-order exact mathematics. (5618b4f41f52)

[19](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf) Simon 1991 journal 3313–14 (21),(24),(27–28) and following: linearized flat vacuum excluding cosmological term. (61b0ad05165a)

[20](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf) Simon 1992 journal 1954–55 (3–10),1957–58 (30–39). Scan/OCR uneven: conditional component and lapse checks only. In unit cylinder units the displayed tensor candidates give normal components −18, −6, +3; after division by three the second gives $-2\beta_S$ rather than $-6\beta_S$ in (9). The one-third ratio follows independently by Weyl-square and Euler variation. Vacuum perturbative replacement $\Lambda\mapsto\Lambda(1-\gamma_S\Lambda/3)$ discards the nonzero zero-source branch. (c57d14a515a0)

[21](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2) Anderson erratum lower journal 2695 (3.3) and following: I read strict $>3$ on raster for his ratio. Beginning and time-symmetric finite-curvature bounce discussion, not ANEC or independent authentication of I and II. (2d27ae1a6216)

[22](https://arxiv.org/pdf/2604.27103v2) Easson 13–14 (B22–31): $\dot\phi=H$ toy with $5e^{-x}-2e^{-2x}$ gives curvature −3 at zero; not the canonical field reconstruction. (d27f2021e957)

[23](https://arxiv.org/pdf/2612.37425v1) Kontou–Meda 15 (69a),19–22 Proposition 3.1 (90–96,111–119),37–40 (186–210) Proposition 5.1 and Theorem 5.2. Regular homogeneous isotropic scalar on closed $C^4$ background; $I=-H^{(1)}$, $\beta=G_N/(360\pi)$, $\alpha=8\pi G_N\gamma$, $C_r=8\pi G_N C_\omega$ with mode normalization. Stellar comparison $\gamma=0$, upper branch, $0<960\pi^2 C_\omega<1$, $L_+\le\chi_0$ only future half. (9171a6f75159)

[24](https://arxiv.org/pdf/2510.26675v1) Ling–Ohanyan–Woolgar 2,7,9–12 (1.1),(2.8), Theorem 3.1(i), Lemma 3.4(i), (3.3–11). Ordinary null completeness, line and weighted NCC on all null directions with finite positive excess. Weight constant along generators. Clock and variable check §2, independent direct proof there. (5f11c5c33030)

[25](https://arxiv.org/pdf/gr-qc/0505103v1) Mukherjee et al. 3–4 (4),(6–9): logistic case $K_A=3/2$, multiply (7) by $K_3$, $\beta=K_3$, $\alpha=-6K_1$. Doubled contraction in (4) should not be imported; normalize additive constant before comparing (9). (0f86490e2f50)

[26](https://arxiv.org/pdf/2612.15761v1) Jalalzadeh et al. 6,8–12 (3.11),(3.24–25),(4.1–5),(4.9–15). Positive static subtraction $1/(240a)$, density $1/(480\pi^2a^4)$; trace integration admits radiation, restoring anomaly requires solving again. (0f9006ddce3b)

[27](https://arxiv.org/pdf/2112.15050v2) Gottschalk–Rothe–Siemssen 3–6,8–10 (1–4),(8–10),(18–23), Theorem 1(i–iii) and proof. See §5 for wave operator, constraint, branch and switch. Not proof of a state for arbitrary residuals. (e0620ece5640)

**Access hold.** I did not authenticate Fischetti–Hartle–Hu [20.1757](https://doi.org/10.1103/PhysRevD.20.1757), Anderson [I](https://doi.org/10.1103/PhysRevD.28.271) and [II](https://doi.org/10.1103/PhysRevD.29.615), [Brown–Cassidy](https://doi.org/10.1103/PhysRevD.16.1712) or the journal [Parker–Simon](https://doi.org/10.1103/PhysRevD.47.1339) in full (APS PDF access 401; likewise [Simon](https://doi.org/10.1103/PhysRevD.45.1953) there, author scan checked separately). Starobinsky original not checked from article text; landing HTML does not establish an equation. Do not infer exact historical signs or novelty from the accessible later works. No newer publisher version is substituted for a cited preprint here.

## 9. Independent executable calculation

Command: **bun -** with the following complete JS block on standard input (Bun 1.5.0; my run evaluated the literal program in isolated JS with console output captured). No file or network inputs, no dependencies. Hash of program including final newline: **99f50ce1a24263ccc0f0fa660a2fe9ab573ef6be88301a4df851e799d3a28dee**. Assumptions are the sign and normalization of §2, normalized rates in flat tables, unit round recipes at the ten endpoints, and the exact integer data below. Code variables are local to each calculation. BigInt sign tests clear positive denominators; controls start multiplied by factorial of degree, each midpoint step scales by two to that degree. The Pascal updates implement the monomial-to-Bernstein transform. Quotients converted for printing, Simpson, probes, lengths, powers and decimal norm checks use floating arithmetic; not directed rounding. Root variation and integer inequalities use exact arithmetic. In particular the two winning hairline margins must not be rounded to draw an opposite strict conclusion.

Reading the output: closed rows give $K$, $L/\pi$, two center products and two second-variation lower probes. Bands give 100 times the exponent then lower controls of $Z_m,M_0K_0-Z_m,s_m(2-Z_m)$ and join determinant times $K_0^2$. Flat rows in order: original twice, .12, .15 four times, III twice, .30 endpoints. Columns after index are lower $w_b$, potential floor, normal product, scalar upper control, limiting $F$, first variation squared probe, second variation probe, lower $2P_{b,0}w_b$, auxiliary positive-part sum (used only for modified speeds). Contact lines give count, winning box, its local interval, next lower control, approximate log and padded ppm diagnostic, obstruction range. Mass lines distinguish copies for .15 from scalar count for III. The signed test encodes powers of the deformation in radix 32, reserved above the degree of the slice variable; the last probes and load constants are comparisons, not orbit integration, proof of extremality or a replay of any certificate.

~~~js
const ok=x=>{if(!x) throw Error('identity')}, fmt=n=>n.toPrecision(10), out=(...xs)=>console.log(xs.join(' '));
// H, Y, k/a², dY and ddY. Interpolate coefficientwise at integer nodes.
let count=0;
for(let e of [-1,1]) for(let H=-2;H<=2;H++) for(let Y=-1;Y<=1;Y++)
for(let k=-1;k<=1;k++)for(let d=0;d<=1;d++)for(let j=0;j<=1;j++)
for(let [a,b] of [[0,0],[1,0],[0,1]]){
 const X=H*H+k,U=Y+2*X,D=d+4*H*Y,J=j+4*((Y+k)*Y+H*d),F=1-2*a*U-2*b*X;
 const rn=-3*e*(H*H+Y+k),rf=-e*(Y+k+H*H)-2*e*X,R=rn+3*rf,box=-6*(J+3*H*D);
 const sixT=(r,w)=>e*(a*(2*w-2*box+R*R/2-2*R*r)+b*(6*r*r-4*R*r-3*(rn*rn+3*rf*rf)+1.5*R*R));
 const tn=sixT(rn,-6*J),tf=sixT(rf,-6*H*D),rho=3*(X-b*X*X+a*(Y*U-2*H*D)),N=-2*Y*F+2*a*(J-H*D);
 ok(6*rn-3*R-tn===6*e*rho&&6*rf-3*R-tf===6*e*(rho-N));
 ok(tn+3*tf===-6*e*(a*box-12*b*X*(X+Y)));
 ok(2*H*Y*(1-2*b*X)+a*(d*U+Y*D-2*(Y+k)*D-2*H*J)+H*N===0);
 if(!k){
  const A2=H*H+Y,A3=d+3*H*Y+H**3,A4=j+4*H*d+3*Y*Y+6*H*H*Y+H**4;
  ok(A4+3*H*A3+A2*A2-5*H*H*A2===J+3*H*D);
  ok(-2*(H*A3-A2*A2/2+H*H*A2-1.5*H**4)===Y*U-2*H*D);
  const B=b+9*a,O3=-6*a*d-36*a*H*Y+6*H-4*B*H**3;
  ok(-6*a*j-36*a*(Y*Y+H*d)+6*Y-12*B*H*H*Y-3*H*O3===3*(-N-6*H*H+4*B*H**4));
  ok(6*a*(d+9*H*Y)-3*H*(2+6*a*Y+27*a*H*H)===-O3-(117*a+4*b)*H**3);
 } count++
}
out('jets',count);
for(let K of [1/60,.5,1.5,10,101])for(let u of [.003,.1,.2])for(let v of [.1,.6,.95]){
 const d=Math.max(1.5,K), b=1-d*u, s=u*v, J=(v*v+1-(K*u)**2)/2-3*s;
 ok(Math.abs(2*J-2*v*v+2*u*b*d+(1+6*u/(v+b))*(v*v-b*b)-(d*d-K*K)*u*u-(4*d-6)*u*b)<1e-12)
}
const L=2/Math.sqrt(3)*(Math.SQRT2/3-9/40),r=Math.sqrt(5/9-Math.SQRT2/10);
out('large',fmt(r),fmt(L),fmt(L*L/(2-2*r)),'all',fmt(3/(16*Math.sqrt(3))),1/8,'beta',6/60,24/3600);
out('clock',...[.5,1,2].map(n=>4*(n**-3-n**-2)));
for(let [K,q,u,d] of [[680,-820,2044287/98150000,6],[616,-1080,.03282,10]]){
 const t=360*Math.PI*u/d;out('Planck',K,fmt(t),fmt(6*t*(1-q/500+(1000/K)**2)))
}
// Integer homogeneous polynomials. Denominators are common within each expression.
const bi=BigInt, X=[0n,1n], E=[1n,-1n];
function plus(...A){let y=Array(Math.max(...A.map(t=>t.length))).fill(0n);
 for(const t of A)t.forEach((v,i)=>y[i]+=v);while(y.length>1&&!y.at(-1))y.pop();return y}
function times(...A){return A.reduce((p,q)=>{if(!Array.isArray(q))return p.map(u=>u*bi(q));
 let y=Array(p.length+q.length-1).fill(0n);p.forEach((u,i)=>{if(u)q.forEach((v,j)=>y[i+j]+=v*u)});return y},[1n])}
const sq=t=>times(t,t),der=t=>t.slice(1).map((v,i)=>v*bi(i+1));
function strip(t){let z=0n;let a=t.map(v=>z+=v);ok(!a.pop());return a}
const fact=[1n];for(let i=1;i<=100;i++)fact.push(fact[i-1]*bi(i));
function controls(t){const n=t.length-1;let c=t.map((u,j)=>u*fact[j]*fact[n-j]);
 for(let r=1;r<=n;r++)for(let i=n;i>=r;i--)c[i]+=c[i-1];return c}
function halves(c){const n=c.length-1;let a=c.slice(),l=[],r=[];
 for(let w=n;w>=0;w--){l.push(a[0]<<bi(w));r.push(a[w]<<bi(w));for(let i=0;i<w;i++)a[i]+=a[i+1]}
 return [l,r.reverse()]}
function bound(t,h,strict=true){function ck(c,d){if(d){for(let child of halves(c))ck(child,d-1)}else ok(c.every(v=>strict?v>0n:v>=0n))}
 ck(controls(t),h)}
function val(t,i,j=1){let a=0n,b=1n;for(let r=t.length-1;r>=0;r--){a=a*bi(i)+b*t[r];b*=bi(j)}return [a,b/bi(j)]}
const rat=(p,q)=>{let n=Math.max(0,q.toString().length-30),d=10n**bi(n);return Number(p/d)/Number(q/d)};
function quotient(p,q,i,j){let [a,b]=val(p,i,j),[c,d]=val(q,i,j);return rat(a*d,b*c)}
const rows=[
 [680,[-820,485,-446,289,-129],20,2631,4799,28,1813,5092],
 [760,[-558,223,-195,109,-57],28,2229,8527,40,1517,7070],
 [821,[-388,101,-88,38,-24],40,1759,8111,56,1238,5996],
 [616,[-1080,868,-980,1035,-1008,669,-235],14,3282,3653,17,2609,3627],
 [615,[-1069,817,-890,898,-850,550,-194],17,2674,5570,20,2212,6018]];
for(let [k,cs,...params] of rows){
 const q=[1000,...cs].map(bi), k2=bi(k)**2n, B=times(k2,sq(q)), C=sq(B), h=plus(q,times(-2,E,der(q))), curv=times(E,sq(sq(q)));
 // slot denominator k² q^n, differentiation removes one tanh factor
 const J=(t,n)=>times(2,E,plus(times(q,der(t)),times(-n,der(q),t)));
 const Y=plus(times(k2,E,h,q),times(k2,X,J(h,1)),times(-1,curv)),P=plus(times(k2,X,sq(h)),curv),U=plus(Y,times(2,P));
 const Js=J(U,2),JY=J(Y,2),HU=times(k2,X,h,Js),UU=times(k2,plus(times(E,q,Js),times(X,J(Js,3))));
 const den=times(4,E,sq(sq(sq(q)))),normal=times(3,plus(P,Y)),spatial=plus(times(3,P),Y);
 const [F0,F1,x0,x1,R0,A0,A1,d1,d2]=k>620?[65,400,106,120,77,180,210,24,15]:[100,900,122,130,120,200,230,30,37];
 const D=200000n, frac=[], centers=[], sides=[], tests=[];
 let length=0,wt=1;q.forEach((v,i)=>{if(i)wt*=1-.5/i;length+=Number(v)*wt/k});
 bound(plus(q,[-100n]),3);bound(plus([1001n],times(-1,q)),3);bound(times(-1,der(q)),0);
 for(let sg of [1,-1])bound(plus(times(Y[0],B),times(bi(sg)*B[0],Y)),3,false);
 for(let t=0;t<6;t+=3){const a=2n*bi(params[t+1]),b=a*bi(params[t])/2n,floor=bi(params[t+2]);
 const F=plus(times(D,B),times(2,a,U),times(-2,b,P)),rho=times(3,plus(times(D,P,B),times(-b,sq(P)),times(-a,Y,U),times(2,a,HU)));
 const N=times(-2,plus(times(F,Y),times(a,UU),times(-a,HU))),L=strip(N);
 for(let test of [plus(F,times(-20*F0,B)),plus(times(x1,D,B),times(-200,b,P)),U,plus(times(R0,D,B),times(-600,a,U)),normal,spatial,
 ...[normal,spatial].map(l=>plus(times(A1,D,B),times(-100,b,l))),plus(times(5,L),times(-1,C)),plus(times(10,rho),times(-19,D,C)),
 plus(times(2,rho),times(-1,N),times(-3,D,C)),plus(rho,times(-1,N))])bound(test,3,false);
 ok(Y[0]>0n&&val(plus(F,times(-20*F1,B)),27,100)[0]<0n&&val(plus(times(x0,D,B),times(-200,b,P)),27,100)[0]<0n&&100n*b*normal[0]>bi(A0)*D*B[0]);
 ok(val(plus(times(10000,a,X,sq(JY),B[0]**2n),times(-D,bi(d1)**2n,Y[0]**2n,sq(times(q,B)))),4,25)[0]>0n);
 const second=rat(-a*JY[0],D*q[0]*Y[0]);ok(second>d2/100);tests.push(fmt(second));
 centers.push(fmt(rat(60n*(b-2n*a),k2)));ok(2n*b*1000000n>D*k2);
 // P_r=L/(D k^4), so the k^4 in the transfer cancels
 const abs=times(3000000000,L),fracnum=times(3000000,L);
 const test=(n,u,v)=>plus(n,times(-u,v,den));
 bound(test(abs,D,804467),3); if(k===821&&!t)bound(test(abs,D,2853624),12);
 let [i,j]=k===760?[2113,20000]:k===821?[203331,2500000]:[0,1];ok(val(test(abs,D,2853625),i,j)[0]<0n);
 if(k===616&&t)ok(test(abs,D,804468)[0]<0n);ok(test(abs,D,4358000)[0]<0n);
 bound(test(fracnum,b,floor),7);const u=t?0:k===760?117:k===821?83:0;
 ok(val(test(fracnum,b,floor+1n),u,1024)[0]<0n);
 if(k!==760)ok(val(test(fracnum,b,8876),k===821?83:0,1024)[0]<0n);
 else {frac.push([fracnum,b]);sides.push([quotient(fracnum,times(b,den),0,1),quotient(fracnum,times(b,den),2113,20000)])}
 }
 if(k===760){let [[a,b],[c,d]]=frac;const n=plus(times(2619,a,d),times(7381,c,b)),w=times(10000,b,d,den);
 bound(plus(n,times(-8875,w)),7);ok(sides[1][0]<sides[0][0]&&sides[1][1]>sides[0][1]);
 out('ppm probes',fmt(quotient(n,w,0,1)),fmt(quotient(n,w,2113,20000)))}
 out('closed',k,fmt(length),...centers,...tests)
}
function hull(t,h,Q){let lo,hi;function walk(c,m){if(m){for(let k of halves(c))walk(k,m-1)}else for(let a of c){if(lo===undefined||a<lo)lo=a;if(hi===undefined||a>hi)hi=a}}
 walk(controls(t),h);const den=Q*fact[t.length-1]<<bi((t.length-1)*h);return [rat(lo,den),rat(hi,den)]}
// Use K0=(j0+j1 x)/q. Common denominator Z below is 10^6*16*3*S*100²*q.
for(let [j0,j1,q,S] of [[2000,601,3000,250],[867,10,1000,231],[877,123,1000,225]]){
 const k=[j0,j1].map(bi),s=bi(S),u=bi(q),M=2618200n,R=16n*3n*s*100n,
 D=1000000n*R*u,T=plus(times(8000000n+6n*M,k),[-3n*M*u]);
 // T = 8*10^6 q K0 D_K; Zden = 16*10^6*3*S*100*q
 const Z=plus(times(M+1n,R,k),times(-2n*(400n*s-10000n-s*s),T)),delta=plus(times(M,R,k),times(-1,Z));
 const v=plus(times(2,D,k),times(-1,Z,plus(times(2,k),[-u]))),join=times(s,v),w=100n*D;
 const det=plus(times(8,w,k,join),times(-4,w,w,sq(k)),times(-1,sq(join)),times(-24,s,w,k,delta,plus([u],times(-1,k))));
 out('band',S,...[hull(Z,4,D),hull(delta,4,D),hull(plus([2n*s*D],times(-s,Z)),4,w),hull(det,4,4n*w*w*u*u)].map(t=>fmt(t[0])))
}
const coeff=[[1790,146,103,63,66,75],[1790,146,103,63,66,75,...Array(14).fill(0),-243],
[1745,134,93,92,-35,181,...Array(14).fill(0),-210],
[1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102],
[1800,520,200,35,300,0,-955]];
const pairs=[[0,132,297,640,1,1],[0,132,297,640,1000,1001],[1,132,297,640,999,1000],
 ...[[1,1],[40000,40001],[80000,80003],[10000000,10000383]].map(p=>[2,20632,47454,100000,...p]),
 [3,20431,47254,100000,1,1],[3,20430778,47253815,100000000,1,1],[4,1998,8991,9000,1,1],[4,99900,616383,617000,1,1]];
for(let [i,A,B,D0,n,d] of pairs){
 const G=i===3?1000000n:1000n,P=coeff[i].map(bi),g=times(E,P),gp=der(g),a=bi(A)*bi(n),b=bi(B)*bi(n),D=bi(D0)*bi(d),Q=G*G*D;
 const rho3=plus(times(Q,X),times(-b,G,G,sq(X)),times(a,g,plus(g,times(-6,G,X),times(-4,X,gp))));
 const w=times(-1,der(rho3)),V=plus(times(3,G,rho3),times(-1,g,w)),s=i===3&&D0>100000?10:i===3||i===4?6:8;
 const wmin=hull(w,s,Q)[0],margin=hull(V,s,Q*G)[0],scalar=hull(times(6,a,plus(g,times(2,G,X))),s,G*D)[1];
 bound(plus(gp,[3n*G]),6);bound(plus(times(-1,gp),[-G]),6);ok(wmin>0&&margin>0);
 const d1sq=rat(a,D)*quotient(times(g,gp),[G*g[0]],1,4)**2,d2=rat(-2n*a*g[0]*gp[0],Q);
 const Pw=times(P,w),B0=rat(3n*b*g[0],G*D),PB=strip(plus(P,[-P.reduce((z,v)=>z+v)]));
 let loss=0;function sum(c,h){if(h){for(let k of halves(c))sum(k,h-1)}else loss+=rat(c.reduce((u,v)=>u>v?u:v,0n),128n*G*fact[c.length-1]<<bi(6*(c.length-1)))}sum(controls(PB),6);
 out('flat',i,...[wmin,margin,B0,scalar,1-rat(4n*a+2n*b,D),d1sq,d2,hull(times(2,Pw),s,G*Q)[0],loss].map(fmt));
 if(n===10000000||D0===100000000){let arg=n===10000000?678486463:877907208;
 const read=(t,div)=>quotient(t,[div],arg,1073741824),x=arg/1073741824,gv=read(g,G),wv=read(w,Q),mass=2*x*gv/wv*(read(der(der(V)),Q*G)+read(der(V),Q*G)*(1/x+read(gp,G)/gv-read(der(w),Q)/wv)/2);
 out('mass',fmt(mass),...(i===2?[.000144*n/d,.00009*n/d]:[360*B/D0]).map(t=>fmt(t*Math.PI*mass)))}
 if(i!==3)continue;
 const r=plus(der(Pw),times(-1,PB,w)),rp=der(r),C=plus(times(2,X,g,der(rp)),times(rp,plus(times(5,G,X),times(-4,X,P),times(3,g),times(6,X,gp))));
 const boxes=[];function isolate(c,h,j){ok(c[0]&&c.at(-1));let old=0n,changes=0;for(let v of c)if(v){if(v*old<0n)changes++;old=v}if(!changes)return;
 if(!h){ok(changes===1&&c[0]*c.at(-1)<0n);boxes.push(j);return}halves(c).forEach((l,u)=>isolate(l,h-1,2*j+u))}
 isolate(controls(r),22,0);
 function box(t,Q0,j){let c=controls(t);for(let k=21;k>=0;k--)c=halves(c)[(j>>k)&1];let l=c.reduce((u,v)=>u<v?u:v),u=c.reduce((u,v)=>u>v?u:v),den=Q0*fact[c.length-1]<<bi(22*(c.length-1));return [rat(l,den),rat(u,den)]}
 const tests=boxes.map(j=>[...box(times(1500000,Pw),Q*G,j),j]).sort((x,y)=>x[0]-y[0]),[lo,hi,j]=tests[0];
 // Simpson quadrature check only. Evaluate integrand from exact rational arguments.
 let log=0,L=4096;for(let a0=0;a0<=L;a0++)log-=(a0===0||a0===L?1:2+2*(a0%2))*quotient(PB,P,(2*j+1)*a0,2**23*L);
 log*=(2*j+1)/(3*L*2**23);
 out('contact',boxes.length,j,...[lo,hi,tests[1][0],log,lo*Math.exp(log-1e-6),hi*Math.exp(log+1e-6),...box(C,Q*G*G,j)].map(fmt))
}
// Directly parameterize the small signed round deformation. Use an extra digit
// (radix 32) for powers of delta. The few powers of h drop out by scaling.
const Yd=[...Array(32).fill(0n),1n],t=times(Yd,sq(X)),l=plus([1n],t),h=plus([1n],times(5,t)),xx=plus(times(E,sq(h)),times(X,sq(l)));
const dx=p=>p.slice(1).map((v,i)=>v*bi((i+1)%32));
const tc=times(l,[-5n,6n]),yy=times(4,t,tc),uu=plus(yy,times(2,xx)),j=times(X,sq(l),dx(uu));
const nz=plus(times(4,X,E,dx(j)),times([2n,-4n],j));ok(!nz.slice(0,34).some(Boolean));const z=nz.slice(34);
const da=p=>plus(times(l,dx(p)),times(-4,dx(l),p)),norm=p=>p.reduce((s,v,i)=>s+Math.abs(Number(v))*.001**Math.floor(i/32),0);
const ta4=plus(times(-8,uu,tc),times(-1,z)),tb=times(-2,xx,tc);
out('signed',...[norm(plus(da(tc),[-6n])),norm(da(ta4))/4,norm(da(tb)),norm(xx),norm(yy),norm(uu),norm(z),norm(times(-2,X,E,l,h,dx(uu)))].map(fmt));
// Independently differentiate the two-field force in z, using H H_z and T1 T1_z.
for(let b of [0,.5,1,2]){let z=.01,q=.75,u=(b*z)**2,L=1-u,hh=1-z*z-q*z**4,hg=-z-2*q*z**3;
 const gxx=-((4*hh+z*hg)*(1-2*u)+hh*(-4*u+u*(1-2*u)/L))/L;
 const rx=-2*b*(hg*z*z+5*z*hh)+10*b*z;
 out('turn',b,fmt((4+gxx-rx*b*z/L)/(z*z)),5+7*b*b)}
const peak=Math.sqrt(1.5),c=1/3-Math.log(4*peak/(1+1/Math.SQRT2))+Math.PI/(2*Math.SQRT2);
out('load constants',fmt(c),fmt(9*Math.SQRT2/4*Math.exp(-2*c)),fmt(9*(1-Math.SQRT2)))
// A rigorous Simpson error envelope from differentiated P(log J)'=-Q_b.
{
 const P=coeff[3].map(bi),Q=strip(plus(P,[-2000000n])),M=[],choose=[[1],[1,1],[1,2,1],[1,3,3,1],[1,4,6,4,1]],Ds=[];
 let p=P,q=Q;bound(plus(p,[-1749000n]),6);
 const upper=t=>Math.ceil(Math.max(...hull(t,6,1000000n).map(Math.abs)))+1;
 for(let i=0;i<=4;i++){
  Ds.push(upper(p));let a=upper(q);for(let j=1;j<=i;j++)a+=choose[i][j]*Ds[j]*M[i-j];
  M.push(Math.ceil(a/1.74));p=der(p);q=der(q)
 }
 out('Simpson',...M,fmt(M[4]/(180*4096**4)))
}
const d=Math.sqrt(3)/8-1/16;out('stronger alpha probe',fmt(d))
~~~

Observed output:

~~~text
jets 1080
large 0.6435325938 0.2845234328 0.1135497698 all 0.1082531755 0.125 beta 0.1 0.006666666666666667
clock 16 0 -0.5
Planck 680 3.926021612 113.1313694
Planck 616 3.711854552 129.0690147
closed 680 0.9996725643 5.462283737 5.646020761 0.4008206829 0.2762021657
ppm probes 8875.601224 8875.326958
closed 760 0.9992958470 5.557063712 5.672991690 0.3022672613 0.2057153142
closed 821 0.9998287150 5.636808443 5.730452599 0.2138973174 0.1505428533
closed 616 0.9998153092 5.189534491 5.362993338 0.5917676178 0.4704209978
closed 615 0.9976451347 5.514495340 5.614435852 0.4549242843 0.3763248006
band 250 1.381022056 0.3644446111 0.7804039200 0.004728506331
band 231 1.604698223 0.6652811773 0.8813538067 0.00003045971653
band 225 1.592338996 0.7038224040 0.5495847292 0.002257024099
flat 0 0.001236500000 1.607812500 2.492015625 2.492963804 -0.7531250000 0.3410046435 1.213888500 0.004426670000 0.000000000
flat 0 0.0002362637363 1.609203297 2.489526099 2.490473331 -0.7513736264 0.3406639795 1.212675824 0.0008458241758 0.000000000
flat 1 0.00006682825797 1.609204688 2.489523609 2.488388540 -0.7513718750 0.3406636388 1.212674611 0.0002566192017 0.1567101099
flat 2 0.00003837487831 1.576380000 2.484216900 2.484215258 -0.7743600000 0.3254978932 1.160011505 0.0001460757982 0.1018376989
flat 2 0.00001337454395 1.576415590 2.484154796 2.484153155 -0.7743156421 0.3254897560 1.159982505 0.00005094285586 0.1018376989
flat 2 8.748455024e-7 1.576433384 2.484123745 2.484122104 -0.7742934640 0.3254856875 1.159968006 0.000003378168358 0.1018376989
flat 2 7.487544139e-8 1.576434523 2.484121758 2.484120117 -0.7742920446 0.3254854271 1.159967078 3.340688436e-7 0.1018376989
mass -5987301.888 -2708.487827 -1692.804892
flat 3 0.000002432260376 1.582380000 2.479759026 2.479779620 -0.7623200000 0.3195810573 1.144303798 0.00001461818268 0.3974138208
contact 14 3429329 17.46866340 17.46866470 51.27563383 0.08470261231 19.01275796 19.01279740 575.0028667 575.0095978
flat 3 3.865086238e-8 1.582385550 2.479749318 2.479749490 -0.7623074200 0.3195775848 1.144291364 1.767700511e-7 0.3974138208
mass -22840382.44 -1.220654121e+10
contact 14 3429325 0.1536425663 0.1536429354 22.87144404 0.08470286304 0.1672234212 0.1672241573 574.9697482 574.9764790
flat 4 0.01980720978 0.003000000000 5.394600000 2.764196803 -1.886000000 0.3122598838 1.022976000 0.08405342410 0.4339998564
flat 4 0.001295391522 0.003000000000 5.394600000 2.016026841 -1.645649919 0.2277422167 0.7460927066 0.004761443309 0.4339998564
signed 0.05406000000 307.8176719 13.08130320 1.018049000 0.04404400000 2.008054000 727.8983698 0.09648528480
turn 0 5.000450000 5
turn 0.5 6.749999945 6.75
turn 1 11.99924971 12
turn 2 33.00525171 33
load constants 0.3898271494 1.459143336 -3.727922061
Simpson 9 198 7739 440530 33591949 6.630143151e-10
stronger alpha probe 0.1540063509
~~~

**Final disposition: HOLD.** No demonstrated fatal sign, quantifier or arithmetic defect in v8 within its stated scope. The conditional historical checks, independent reproducibility and human QFT-on-curved-spacetime assessment above remain live gates; the journal-only results do not widen the receipt or this digest.
