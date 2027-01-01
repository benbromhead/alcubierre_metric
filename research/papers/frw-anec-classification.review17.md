# R23 · independent correctness review 17 · v10

<!-- review: correctness a7f81d166be31ac018728535757980ee09623545ade3f9910b605ed7576ce682 -->

**Agent verdict: minor revision; hold external release.** Independent mathematical audit by SynthesisCorrectX, not peer review, human signoff, Lean verification or a priority ruling. I found no counterexample to the stated v10 main conclusions. The two v9 mathematical corrections and two source corrections work. One notation defect remains and the evidence qualifications are real. Do **not** change a theorem label or promote an off-paper result on my authority.

**Abstract.** I test the exact unreduced four-dimensional local law, not a general quantum stress tensor, including its scalar reduction, chart quantifiers, two-ended full-flat amplitude bracket $123/61<c_{\rm flat}<2.47975$, speed-III contact thresholds, closed five-shape radiation obstruction at positive Euler weight and static/round extrema. Separate result: the journal's $261/127$ five-band lower test survives exact re-expansion on the same flat hypotheses, with a minor domain clarification. No optimality, slow-derivative, all-spacetime or state theorem follows. Below, numbered references are v10's, and line numbers refer to v10 unless explicitly qualified.

## 1. Evidence and dispositions

SHA-256, exact bytes, local evidence:

| Item | Digest |
|---|---|
| [R23 v10](frw-anec-classification.md) | a7f81d166be31ac018728535757980ee09623545ade3f9910b605ed7576ce682 |
| [15](frw-anec-classification.review15.md) | f494a4b3088a3fa865b4e3c3f3f299a29623b8380d40ca9c5c1146f69dc79144 |
| [16](frw-anec-classification.review16.md) | 7f898a88197ec4a3bfe72621cdf781dd3e4f8287526d72fbfd6f828d0097641e |
| [002](../../logs/002-six-draft-review.md) | 4003a69e8c5803a29e7aa87a63de7e0e9df561cde49060b25153d8486fc56e0b |
| [003](../../logs/003-review-requests.md) | f7b883ed06451fadda20e023065d783dea53709d21e9a3ba9066cceebb37f5bc |
| [060003Z](../../logs/20270101T060003Z.md), especially L239–end and earlier precision tests | 2901bfcddaaea48d5bf9e4533323675c89d1f58f1313c6618e1f6dc6c72de9ee |
| [070003Z](../../logs/20270101T070003Z.md), A03h.14–15 | f0e3d1e42654a3f0993650ec088a8dbdb62e17ca029915c8969765b1c1d41cb8 |
| [210003Z](../../logs/20270101T210003Z.md), **first 11288 bytes only**, A08a.18q L5–47 | a94fa5d8f4ecc78238af59f06e3f881b24eea3a8fe3f2f3a82ad9d980a9b3a92 |

Reports 15 and 16 target **v9** 68c3dd8a117480827c1e2430670a3feacbfbb1691529266425d2a681e07d03cd, not this digest. Recorded manuscript sequence by digest prefix: 81a63e38 → 57a6261f → 3ad5d4b8 → 26bc6e2c → eef5da26 → 9ae404ab → e394562d → dc0da7d8 → 68c3dd8a → a7f81d16. A sequence of snapshots is not an edit-by-edit proof history.

- **R23v9M1 / R23v9P1: addressed**, L110, §4.1. $m_{\rm env}=\sqrt{3\chi_A}/2$ bounds family A, while $m_A$ is the actual speed norm, including at zero load. At the logistic point $p_A=3y_A(1-y_A)/2$ gives $3/8$, not the envelope. Differentiating twice gives the quoted $9/8$ normalized second test. No substitution of the upper bound into a denominator for an upper estimate.
- **R23v9M2: addressed, both clauses**, L336 and §4 opening. The zero-box flat exclusion needs both affine ends and a whole cosmological axis; it does not constrain non-FRW charts. Bounded expansion alone does not obstruct the radiation power: $H=h\tanh ht$ is bounded and its law is outside the monotonicity half-plane.
- **R23v9P2: addressed, both clauses**, L177–181. I checked the probability restriction and the literal cosine, including the lapse issue, below.
- **R23v9M3: partial** (public static artifacts and targeted independent reductions pass; original history, continuous checks and independent replay remain open). **R23v9M4 / R23v9P3: open** for external expertise, primary gaps, independent clean builds and release judgment. The prior complementary agent exists for v9 only. I have not consulted a concurrent report or counted one as approval.
- **R23v9E1: passes the two specified numerical challenges** in §§5–6 below. This does not validate every search in the underlying papers.
- **New R23v10M1 — minor, open.** L111 defines $q_m$ as a ratio parameter and $J_m$ as a multiplier coefficient. L589 uses $q_m$ for an unrelated additive offset; L1178 uses $J_m$ for the signed conserved fiber norm. Rename the offset, e.g. $q_{\rm off}$, and use the already defined $J_s$ of L345 in the appendix. At the fixed L589 law the multiplier ratio would give $2(.9/1.6)-1=1/8$, not the freely variable offset. This is not the old $m_A$ error.
- **New R23v10M2 — evidence gate, open**, continues M3/M4/P3; see §8. **R23v10M3 — journal only**, clarification in §4, not a manuscript objection.

## 2. Reduction and quantifier audit

| Symbol | Meaning in this report |
|---|---|
| $\varepsilon$ | +1 cosmology, −1 static warp |
| $H,X,Y,U$ | $a'/a,H^2+k/a^2,H'-k/a^2,2X+Y$ respectively, normal derivative |
| $G,T^Q,D$ | Einstein, local model, residual $G-T^Q$ respectively |
| $\Pi,N$ | normal residual component and coefficient of squared normal null speed |
| $f,F$ | $1-2\varepsilon\alpha U$, $f-2\varepsilon\beta X$ |
| $A_{\rm amp},D_j$ | joint dimensionless curvature supremum and global normalized normal-derivative tests of order $j$ |
| $\varrho$ | $\beta/\lvert\alpha\rvert$ on the negative-box positive-Euler slice |
| $C_Q,C_D$ | radiation coefficients added to the assigned field and removed from the residual |
| $\sigma_0,b_*$ | closed profile rate and $\beta\sigma_0^2$ |

Local algebra letters in §§3–6 are scoped to their respective calculations. For $g_{rr}=-\varepsilon$ and fiber curvature $\varepsilon k$, $\Gamma^r_{ij}=\varepsilon Hg_{ij}$ and $\Gamma^i_{rj}=H\delta^i_j$. Contracting gives the two mixed eigenvalues $3\varepsilon(X+Y),\varepsilon(3X+Y)$, $R=6\varepsilon U$; the mixed Hessian of $R$ has entries $-\varepsilon R'',-\varepsilon HR'$. Thus $P_{\rm Sch}=\varepsilon Xg/2-Y\,dr^2$; subtracting two proposed rank-one remainders cannot make a nonzero full-rank metric. For mixed residual entries $d_n,d_t$, $\Pi=-\varepsilon d_n$, $N=\varepsilon(d_t-d_n)$. Direct substitution of (1) gives

$$\Pi=3X-3\varepsilon\beta X^2+3\varepsilon\alpha(YU-2HU'),\qquad
 N=-2FY+2\varepsilon\alpha(U''-HU'),\qquad \Pi'+3HN=0.$$

The calculation below checks each identity on a coefficient basis, both signs, with $X'=2HY$, including turns. This is a reproducible **block** reduction, not verification of the full coordinate implementation or proof of the global bridges. Sign duality keeps $\Pi,N$ but changes density from $\Pi$ to $\Pi-N$; static pressures are $\Pi,N-\Pi,N-\Pi$. Thus a static NEC example is not automatically WEC. A common unit vector in the mixed Schouten test is essential; a componentwise metric lower bound would not suffice.

For a unit fiber speed parameter in conformal time, $d\ell=a\,dt$, $G_{ll}=-2Y/a^2$; a positive affine rescaling preserves sign and finiteness. A negative **finite** integral on one achronal complete geodesic refutes the implication, not every version demanding completeness of the spacetime. Do not replace absolute integrability by two independent improper limits or vice versa. The negative open constant-product divergence is not such a witness. In flat and simply connected hyperbolic full fibers minimizing segments persist; on the full sphere require conformal height at most $\pi$. A patch cannot prove the latter by absence of shortcuts outside it.

- Tables 2a–b: unrestricted N is an iff at the origin; the older W root alone leaves a wedge. The Cauchy constructions fill W by union, including the restricted negative Euler product by hand. Negative box with positive Euler: flat N changes **above** 9, W does not follow, and the all-FRW intervals $[1,3]$ (N), $[1,4]$ (W) are not closed by a general-chart example. Positive box, negative Euler: flat cutoff at 9 inclusive on the rigid side. At zero box, a positive $\dot H$ needs $2\beta H^2\ge1$ in flat FRW, and continuation on the corresponding sign branch would lose an affine end. The general rank/floor conclusion is ANEC, not staticity. $H=-t^3$ defeats a proposed local-to-global NEC substitution, not a complete theorem.
- The L320 recipes cover equality in the flat branch and strictly larger absolute ratios in the curved branch. Keep the prescribed normal sign: their **specific** FRW residual gives 1001, the first static recipe 1100, the others 1110, not signs for all retunings. For the product the trace-reversal test needs the trace sign in addition to W; the transverse eigenvalue below −11 also rules out joint smallness. The axis DEC failure survives by approach to the end; the horizon/link controls and compact interior are both needed to pass from axis to a neighborhood. Finite-height transverse escape and the larger smooth domain invalidate any inference of all-null completeness or maximality from that Cauchy cut.
- A positive-cosine subinterval extends to full closed de Sitter; flat exponential misses an affine end. Hemisphere charts may lose off-axis null geodesics even when the marked line survives. In the full round examples $L<\pi$ preserves that line; a smooth positive lower bound for $a$ and a complete fiber control **all** geodesic types by the signed first integral. The AdS cover in Appendix A likewise removes Poincaré incompleteness, but fixed-normal diamonds still escape at the optical boundary; the round-distance comparison protects the designated line only. No GH-based continuous-inextendibility inference there. The §6.3 planar cut, its full fiber extension and the small proper Cauchy lenses are distinct; off-axis continuation does not prove a floor, a slow test or absence of a shortcut. Use [48] only with GH and timelike completeness.
- Thm 3 is conditional on the positive-$Y$ set; it does not require a uniform margin or imply every global solution is de Sitter. Thm 4 uses **two** zero boundary terms: integrating L795 forces the nonnegative terms separately to vanish; $v'+v\tan\eta=0$ then leaves a cosine. A positive end limit at an interior cut cannot be silently set to zero. For $\alpha<0,C_\star>0$ the half-floor gives $2|\alpha|Y\ge C_\star X-1/2$: above the cap, orient $H\ge0$, so $X'=2HY$ propagates the violation into Riccati growth. Bounded $X$, height and the boundary estimates are the extra bridge, not the strict scalar comparator. At 17/6 (W) and 51/2 (small) the positive interior remainder matters. Neither this result nor the shift-method infimum 11/9 settles general charts. In Thm 6 both coefficients are negative and the vacuum constant is existential; prescribed positive loads and displaced data need the separate turn/continuation proof.

## 3. Flat rigidity and amplitude

The derivative of $a^{-3}J_{\rm fl}$ is $a^{-3}[-N-6H^2+4(\beta+9\alpha)H^4]$. A nonzero value can be time-oriented to force $J_{\rm fl}\le-\epsilon a^3$ on a tail. The bump test acts on the **unweighted** numerator. A bound on $H$ does not bound its derivatives; moving derivatives onto the bump is legitimate because $HH'=(H^2)'/2$. For $\alpha<0$, $\Psi'=N-6\alpha(H')^2$ explains why a finite limit suppresses local oscillations. In the divergent case I get $p_e=n_e+6|\alpha|v_e^2$ and $R_e=1-6|\alpha|u_e(v_e+2u_e^2)$, positive by orientation, not by definition alone. At $u_e>0$ the worst allowed negative-velocity boundary makes the energy lower expression $(u_e^2+1/(6|\alpha|u_e))^2$; the positive-part estimate is safe at internal ends where $R_e=1$. Vanishing translated cost would send the distributional acceleration both to zero and to $-1/(2|\alpha|)$; the two resulting large/small log-loss cases each give integrable affine density, even if interlaced. These end arguments are analytical, not the scalar monotone kernel. At $\beta+9\alpha=0$ the quadratic loss still works. No extra integrability premise should be inserted in the unconditional result.

For the amplitude argument take $T>0$, $b=1/(1+T)$, $c=3Tb$. Whole-axis comparison on the scalar and spatial Ricci caps yields $12|\alpha|H^2,3|\beta|H^2\le c$: exceeding the corresponding equilibrium of the differential inequality forces blowup in one time direction. For nonpositive box use the bounded-rate argument with $\beta H^2\le c/3$ when positive; for positive box and nonpositive Euler use $F\ge f\ge b$. The zero pair is direct. For the positive pair write

$$k_m=\beta/(4\alpha),\quad K=\min(k_m,1),\quad y=b/f,\quad (\xi,\zeta)=\beta(H^2,\dot H)/(Tf),\quad n=\xi/y.$$

Then $n\le K$, $\xi+\zeta\le y\le1$ by the time eigenvalue, $2\xi+\zeta=2k_m((1+T)y-1)/T$. Put $q=2K-1$, $t=\max(0,(2\xi+\zeta)/y-1)$, $z=1+t-2n$, $L=1+q+T(q-t)$, $W=T(1+q)$ on the middle/high bands used below. Thus $t\le n$, $t\le q$, $\zeta\le yz$, $y\le(1+q)/L$. For $k_m>1$ use $q=1$ and reduce $k_m$ to one only on a nonnegative bracket; otherwise $y\le b$ suffices.

For constants $p,J$ on a band, let $P=p+J(q-n)$ and set

$$V=\frac{\dot f+2Hf-\beta H^3(1-P)}{ag(f)},\quad s=fg'/g=(1-Tyt(1-p)/2)^{-1}.$$

Since $n=\beta H^2/(Tb)$, $(H^3P)^{\cdot}=H^2\dot H(3P-2Jn)$ also at zero. There is **no** $\dot s\log f$ term: integrate the logarithmic derivative, do not take a variable power. Subtracting $N/(a^2 f)$ from $-(g/f)dV/d\ell$ gives a quadratic form in $(\dot f/(af),H/a)$ with entries

$$s,\quad -sTy[n(1-P)-t(1-p)]/2,\quad 2-T[\xi(1-P)+\zeta(1+3P-2Jn)].$$

The off-diagonal is half the mixed coefficient. Lower bounds for $1/s$ and $1+3P-2Jn$ are $1-Tq_{\max}(1-p)/2$ and $1+3p-J(5-q_{\min})/2$. Replace $\zeta$ by its upper bound. The Schur complement is affine minus a nonnegative multiple of $y^2/(1-By)$, $B=Tt(1-p)/2$, hence concave with value 2 at zero. At the other end multiply by $L^2/s$ to obtain

$$\{2L-W[n(1-P)+z(1+3P-2Jn)]\}\{L-Wt(1-p)/2\}-\{W[n(1-P)-t(1-p)]/2\}^2.$$

Map $q$ affinely, $t=qu$, $n=t+(K-t)v$ on the cube. I expanded in **power coefficients**, transforming each monomial exponent $d$ to degree-$m$ control $i$ by $\binom i d/\binom m d$ per axis. The factor 8640 clears all three denominators. Output lines 1–6 are reciprocal bound, slope bound, number, minimum and its zero-based index. They are control bounds, not physical extrema.

**v10.** At $T=41/20$ the middle band $1/3\le q\le.87$ has $p=0,J=41/305$, giving precisely $A_m$ in §4.1. All 175 pass. On the outside bands $M=4T/3$, $v_m=s_m(2-r_m M\xi)$ give determinant $2v_m-1-v_m^2/4-3s_m M(1-r_m)\zeta$. At $K\le2/3$, full cubic and $s_m=13/4$ give $23/16,146/2025$. At $K\ge187/200$, $r_m M=31/20,s_m=3/2$ give left bound $715/29228$, join endpoints $1503719/64000000,1511/6400$, right bound $1511/6400$. The piecewise envelope and concavity are necessary; a rectangular relaxation would not suffice. Thus the strict $123/61$ improvement is independent of the older (24), the $189/95$ method obstruction and the lower Lean thresholds.

## 4. Separate journal challenge — A08a.18q · R14v10E7 / R19v10E8 / R23v10E1

**Pass as an analytical lower bound, not in v10.** For $T=87/40$, $K\le5/8$ the full cubic with $s_m=7/2$ gives $3/4,839/4096$. For larger $K$ use successive $100q$ edges 25,45,60,75,85,100 and $(100p,100J)=(-3,16),(4,30),(6,26),(7,24),(26,2)$. Output lines 2–6 certify all 875 controls, including the negative offset and the whole $k_m\ge1$ slice. The fourth band gives the smallest lower control, $58433236457/6400000000000$; the second gives $400343/9765625$. The positive margins suffice; there is no need for a minimizing profile.

**R23v10M3.** L25 clipping $t$ alone works on the needed compact $b\le f\le1+c/3$ containing 1. If a global definition on all $f>0$ is intended, it does **not** suffice: at $k_m=1$, $q=1$, $p=.26$, as $y\to\infty$ the clipped $t=1$ and the denominator crosses zero. State the compact domain or cap $yt$ itself by $q$ off range. This does not affect the proof. On that compact domain $g,1/g$ are bounded; $V$ is a bounded linear combination of the two form variables. Uniform coercivity gives $dV/d\ell\le-\delta V^2$. Either nonzero sign blows up on one affine end, so $V=0$ and then $H=0$. A common small increase of $T$ works by continuity of finitely many compact bounds, not a solution-dependent increase. This proves strictness beyond $261/127$ in the stated class, not for extra radiation, a fixed-profile optimum, or a new derivative cutoff.

## 5. Upper witness, saturation and joint tests

**III.** Independently use $x=(H/h)^2$, speed $g=(1-x)P$ in $ht$, $L=\alpha h^2,E=\beta h^2$. With primes in $x$, direct reduction gives

$$w=-1+2Ex+L[6(xg)'+2gg'+2x(g^2)''],\quad N/h^2=2gw,\quad \rho/h^2=3[x-Ex^2+Lg(g-6x-4xg')].$$

The last block below checks $w>0$, $\rho/h^2>2gw$ for both pairs; hence DEC and a positive vacuum tail excluding SEC. $P$ stays between 1.7 and 2.3, so the two ends take infinite time and $a\ge1$; $Y=h^2g>0$ gives a finite strictly negative average. For the sharper pair the checks include $w>3.86\,10^{-8}$, $-3<g'<-1$, $E+L(2+g')>0$, $2.47974946<\sup6L(g+2x)<2.47974949$, the lower probe at $.8775$. Normal and tangent spectral maxima are bounded by $3E\max(P(0),1)$ by these derivative inequalities. Thus scalar dominance, $\inf F=1-4L-2E=-.76230742$, and $c_{\rm flat}<2.47975$. The quarter and center checks give $(D_1^{(\alpha)})^2>.319577$, $D_2^{(\alpha)}>1.144291$; even the shorter test fails jointly. This upper example neither optimizes the speed nor saturates a small-coupling theorem.

**Threshold algorithm.** Put $S=(2-P)/(1-x)$, $J_r=a^4(1-x)$, $J_r(0)=1$, $J_r'/J_r=S/P$. In ppm minimize $J_r R_0$, $R_0=1500000Pw$. The derivative divided by $1500000J_r$ is $D_0=(Pw)'+Sw$. Exact subdivision to depth 22 leaves 14 single simple sign changes each (hence seven interior minima); all other roots and endpoints have $R_0>51,22$ respectively. The 64-cell negative-part sum gives $J_r>e^{-.4}>.6$, enough to dismiss them. Bisection of the winning cells 3429329 and 3429325 to depth 50 also returns the depth-39 indices below. For the exponential I integrated the 20-term geometric expansion of $S/P$ around 2: uniform integral error $\le13(.15)^{20}/1.7$ plus $13\,2^{-50}/1.7$ for cell width, together below $8\,10^{-15}$. At argument between 0 and .1 the degree-15 exponential remainder and all downward Horner roundings are covered by three units at $10^{-20}$. Last two lines: count, depth-39 index, lower/upper ppm times $10^{12}$, then lower/upper obstruction times $10^3$. I get $(19.012777539528,19.012777539529)$ and $(.167223593435,.167223593436)$, within both v10 windows. At contact $N^{\rm rad}$ is proportional to $(1-x)(J_rPw-\mathrm{const})/J_r$. Applying $2\sqrt{x}g\partial_x$ repeatedly, the test for $(N^{\rm rad})'''+9H(N^{\rm rad})''=0$ reduces up to a nonzero factor to

$$2xgD_0''+(5x-4xP+3g+6xg')D_0'=0.$$

The positive enclosures refute this at both contacts. Indeed each smooth homogeneous canonical field must have zero velocity there and differentiated acceleration equation $\phi'''=-3H\phi''$. This excludes finite canonical sums at saturation, not every source. The two windows cannot be interchanged.

**Other extrema.** The small positive load first-rise identity $v_A^2=V_A+d^2/K_A^2-6y_AI_A/K_A$ follows by an integrating factor in rate, not by dividing through the initial zero. Dissipation only orders visits to the same level; reflect the trajectory, not the sign of the speed, and select the first rise. Inserting $I_A(M_A)=1+\sqrt3(2-3\pi/2)/K_A+o(K_A^{-1})$ gives the $27\pi-54+d^2$ second coefficient of $M_A^2$. The limiting $v_A^2=y_A^2(1-y_A^2/3)$ has derivative $-2\sqrt3$ at the outer zero. The stop layer matters for $F$; away from it the leading quadratic term dominates. L716–732 imply $\inf F\to-5$, $D_1\sim2K_A,D_2\sim3.049K_A^2$ for these loads only, not a uniform assertion about competitors. Large $K_A$ is not slow even on the shorter scale.

For HW3 the derivative objective is $2s_D^2\sqrt{1-s_D}B_D/g_D(1)$, $B_D=2g_D+s_Dg_D'$. Here $g_D\in[2,2.3]$, $g_D'\ge-.265$, $g_D''\le.037$, $B_D>3.7$, $B_D''/B_D<.041$; the logarithmic derivative decreases through zero. The second numerator bound uses $0<j_D''\le4.637$ and $B_D(1)=j_D'(1)$, so $D_2=2B_D(1)/g_D(1)$, not 16. The decimal output at .05 is a floating check only. $A_{\rm amp}=3(1+2\delta_D)/(1+\delta_D)$ and $\inf F=4/\varrho-1$. For U4 the code forms L393's rational stationary numerator and **independently sorts** switch fractions by cross multiplication: 24 interleaves without changing the variation bound. $F$ approaches 1 from above, and at the transition the initial zero controls must be deleted. Thus the first positive stationary point is needed below $-311/392$, else use the center. $\min F\le-127/20$, amplitude $(147/40)\max(6,3|\beta|/A_4)$, $D_2=657M_4/32$; the .08 probe gives $D_1>147\sqrt{M_4}/56$. None passes a joint small-and-slow test.

## 6. Closed radiation: cancellation independent of the box convention

Take the five §6.1 shapes with **common** rate and nonnegative barycentric coefficients, not independently interpolated ratios, rates or tensor products. $K,q$ interpolate linearly and stay positive; height is a convex combination reweighted by $K$ since the height integrand is proportional to $q/K$. Set $x=\tanh^2(\sigma_0t)$, $s_x=1-x$, $J_q=q-2s_x q'$, $L_q=K^2 q^2$, $C=L_q^2$. The cleared rate-one $X,Y,U$ numerators over $L_q$ are

$$X_n=xK^2J_q^2+s_xq^4,\quad Y_n=s_x[K^2(J_qq+2x(J_q'q-J_qq'))-q^4],\quad U_n=Y_n+2X_n.$$

Put $A=qU_n'-2q'U_n$, $B=qA'-3q'A$. Direct differentiation gives the box column

$$H_c=4[U_nY_n+s_xK^2(((1-3x)q-xJ_q)A+2xs_x B)].$$

Other columns are $Y_c=2L_qY_n$, $J_c=4X_nY_n$, $R_c=s_x^2q^8$. Dividing by $C$ gives $h_Q,g_Q,j_Q,(\sigma_0a)^{-4}$ respectively. In the code a sixth formal variable retains Taylor terms through order two **after** explicit $q',q''$; differentiating a quadratic truncation of $q$ twice before constructing $U_n$ would lose terms. Using integer tuples instead of normalized tuples cancels by homogeneity.

At $.01$ and $.31$ or $.40$ I find all 495 degree-eight coefficients positive for $H_{c,1},-H_{c,2}$ and all 4845 degree-sixteen coefficients positive per bracket $[H_c,Z]=H_{c,1}Z_2-H_{c,2}Z_1$ for $Z=C,Y_c,J_c,R_c$. Output lines 7–8: second point in hundredths, then minima of **corresponding coefficient ratios** times $10^{12}$ rounded down and exponent indices for

$$[H_c,Y_c]/[H_c,C],\quad[H_c,J_c]/[H_c,C],\quad[H_c,Y_c]/[H_c,J_c],\quad3[H_c,J_c]/(4[H_c,R_c]),\quad3[H_c,Y_c]/(4[H_c,R_c]).$$

Ratios bound all simplex points because the denominator weights are positive; an exponent vector is **not** a minimizing mixture. Positive weighting by $(-h_{Q,2},h_{Q,1})$ eliminates constant box assignments. The field, residual and sum null deficits in rate units before transfer are respectively $a_q\sigma_0^2h_Q+b_*j_Q$, $g_Q-\alpha\sigma_0^2h_Q-b_*j_Q$, $g_Q-(\alpha-a_q)\sigma_0^2h_Q$. With $b_*>0$ the field and sum each fail NEC (possibly at different probes), hence all four tests; the residual is not classified by cancellation alone, but NEC requires $b_*>.19829$. Field repair requires $C_Q/\beta>.08316189$. Simultaneous field and residual NEC requires **$\sigma_0^2(C_Q-C_D)>.01956942$**, absolute, not divided by Euler weight. The strict inequalities use slightly smaller constants than the coefficient floors. Matched transfer changes no sum. No sufficiency, finite tail repair, quantum-state existence, or universal sign of an integral follows.

## 7. Physical scope and inherited requests

Use NEC/WEC/DEC/SEC order; 0 fails globally, 1 holds, ? undetermined. For FRW use $N,\Pi,2\Pi-N,3N-2\Pi$ with the requisite NEC/density conjunctions, not just a trace. In each negative-total example with residual NEC, $T^Q$ fails NEC wherever $G$ does. This argument concerns the **local model**, not a shifted field or measured matter.

| v10 regime | $G$ | $D$ | $T^Q$ |
|---|---|---|---|
| constant flat | 1111 | 1111 | 1111 |
| de Sitter rate $h$ | 1110 | vacuum sign of $1-\beta h^2$ | vacuum sign of $\beta$ |
| Thm 3 general global class; separate $-t^3$ control | 11??; 1100 | ????; 0000 | ????; 0000 |
| flat strictness, optimum power, nonpower, slow powers, speed III, small load, extended flow; first-quadrant W, G3, Thm 5 and open positive vacuum | 0000 | 1110 | 0000 |
| pure radiation power, family A | 0000 | 1111 | 0000 |
| U1; HW3 | 0000 | 1100 to 1101 at SEC threshold; 1111 through SEC root then 1110 | 0000 |
| round (14) N / W choices; static mirror | 0000 | 1001 / 1110; 1001 | 0000 |
| U4; restricted product | 0000 | 1000; 1101 | 0000 |

Vacuum positive/zero/negative means 1110/1111/1001. A nonnegative radiation or dust addition to a positive vacuum need not restore global SEC at infinity. A reconstruction via $\dot\phi=\sqrt N$ works on a strict cosmological profile on its attained field interval; a zero, smooth extension, prescribed potential or fixed field state needs further argument. Do not call a generic residual matter.

With $\hbar=c_{\rm light}=1$, $\ell_P^2=G_N$, stresses in Einstein units, $(\alpha,\beta)$ have units of area. In units $\ell_P^2/(360\pi)$ one scalar, Majorana, vector give $(1,1),(3,11/2),(\chi_{\rm vec},62)$; a Dirac counts twice. $\chi_{\rm vec}=12$ or $-18$ changes only box weight. A gravitational $+\kappa\int R^2$ shifts the net box by $-96\pi G_N\kappa$ (half for a half coefficient), not also the assigned field. A vector changes by $-30$ units, so holding an old static reference fixed shifts the radiation book by $-90$, not an independent state operation. Eighteen scalars plus a −18 vector give the zero-box **axis**, Euler 80; one −18 vector gives $\varrho=31/9$ and $\beta+9\alpha<0$. For dimensionless $B=\beta h^2$ the squared rate in Planck units is $360\pi B/(n_s+11n_M/2+62n_v)$: the +12 vector extended-flow example uses $.999(360\pi)/(62n_v)$, amplitude 5.3946, $\inf F=1-4L-2B$, $D_2>4.6$. Multiplicity lowers dimensional curvature, not these tests.

Finite Thm 5 rows have amplitude $>1.8$, $\inf F\in[.0065,.09)$ and fail derivative smallness separately by the L949 probe tests; A03i has amplitude $>3/2$, $F_\infty=A(9/5+57A/4)\to0$ and shrinking **box** derivatives only. $(2.14,6.15)$ near $.001$ is a sample. Tuned open: amplitude at least 6, $\min F\le-1-2r_{\rm op}$; $(1.132,3.487)$ at 1 sampled, not global. Displaced: amplitude $>12/11$, turn bound on $F$ only, global derivatives unknown. The small lenses give no joint conclusion. These are not certificates for the full numerical families.

**Request crosswalk** (disposition of the synthesis treatment, not closure of constituent reviews):

- R23a,b,b.1; R6–7; R10a–c/S01a–c,.1,.3,.4,.6,.7; R12a–d/S03a,c–d,.1,.2,.4–.6; R16b–f, R19a–d/a.1; S10a,.2: retained with the geometry, height, endpoint, integrability and signature limits in §§2–3. In particular v7M1–3, v8M3–4 remain addressed as scope/derivation, not as comparator results.
- R14a–c/a.1, S08a–b,.1–2,.4,.7; R23v8M2/E1 and v7E12–13: lower and upper tests and first-rise restriction pass as delimited. R23v8E2–9 are historical intermediate evidence, not independent roots. R23v7P2/E2–4, v8M1/P1: use the actual simplex test, not a vertex extrapolation.
- R23c, R2, R5, S01d,.2,.5, S03b,.3, S10b,.6, R13a–e/b.1, A04-P5, S04a–c,.1–5: residual, scales, allocation and state restrictions retained; no validation here of independent open-state constructions or every parameter sweep. v8P4's zero denominator handled as an axis. R20/22/24 comparisons do not transfer a lens or topology conclusion.
- R3–4, R11a–c/S02a–d,.1–7, S08c–d,.3,.5, S10.1: identify remaining cells, no general half-floor or small-plus-slow result. R9, R15/S05a–d,.1–8, R17–18, S10c,.3,.10: distinct tracks, no new closure. R23d/S03e,.7/S04d,.6/S08e,.8/S10d–e,.7–8: retain format and provenance, correct M1.

## 8. Source and formal evidence boundary

Primary passages opened, not abstract matches:

- [19, lower notice p.2695](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2), scan SHA-256 2d27ae1a6216542808065f737ebc3046d034ef55c47845e6fae38c95b15b2fe0. The scan resolves the garbled inequalities as $>0$ and $>3$. Start at the beginning of the universe; the uniqueness among asymptotically classical solutions is for **finite (3.3) probability**, not for existence. No coefficient translation from the erratum.
- [27, pp.1954,1957–58](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), (3)–(9),(30)–(39): compare the particle-free homogeneous equation, not the displayed variations (inverse variation sign, Ricci-square trace and trace sign conflict). Bracket $2H\dot U-YU$ gives $\alpha=6(\alpha_S+\beta_S),\beta=-\gamma_S$. The literal cosine leaves $2\Lambda\tan^2/3$ in (30); cosh solves the shifted equation with $\Lambda(1-\gamma_S\Lambda/3)$. The mixed lapse power in (39) is three versus four on squaring proper acceleration; their difference starts at second order about constant unit lapse. This is not a finite-lapse identity.
- [11 p.11 (3.5)–(3.9)](https://arxiv.org/pdf/0712.2786v3#page=11) explicitly Majorana and −18; [12 pp.7–8 (2.3)–(2.16)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) uses Dirac counts and Euclidean density sign, distinguishes the state integration constant. [21 p.13 (2.9)–(2.10)](https://arxiv.org/pdf/1607.01699v5#page=13) negative inverse variation and half action; [25 pp.9,15–16 (2.13),(4.3),(4.6)](https://arxiv.org/pdf/2308.11040v1#page=9) opposite third tensor, +12 and two de Sitter roots, not unrestricted branch acceptance. [29 pp.7–8 (28)–(33)](https://arxiv.org/pdf/0910.5925v2#page=7) Minkowski conformal transformation before dropping a Hessian; dropping it needs boundary conditions.
- [51 p.4 (7)–(9)](https://arxiv.org/pdf/gr-qc/0505103v1#page=4): emergent power $2/3$, displayed derivatives omit factors of the additive constant unless normalized; no imported stability proof. [56 p.9 (21), Thm 1](https://arxiv.org/pdf/2112.15050v2#page=9): initial constraint, nonzero leading coefficient, massless zero-moment solution on its interval, not automatic global existence. [57 pp.6,8,12 Lemmas 2.1,2.3–4 and Props 3.1–2](https://arxiv.org/pdf/0806.0803v2#page=6): conformal embedding, propagator and microlocal transport, field/test weights 1/3, not stress normalization. [54 p.19 Prop 3.1 (92)–(94)](https://arxiv.org/pdf/2612.37425v1#page=19): closed $C^4$ homogeneous isotropic regular massless conformal scalar, same third tensor with minus sign and separate radiation constant; not arbitrary realization of that constant.
- [6 Thm 1 (3.4)–(3.5), Prop 2](https://arxiv.org/pdf/2605.18965v2): full flat/open, whole-axis null completeness, geometric Einstein average permitting negative infinity, not a residual result. [40 pp.4,16,20 Thm 1.6,(4.7),(5.4)](https://arxiv.org/pdf/1707.09058v2#page=4) and [50 pp.9,12 Thm 3.1,(3.10)](https://arxiv.org/pdf/2510.26675v1#page=9): distinguish ordinary null and weighted completeness, dimension parameter and exceptional umbilic endpoint; a complete marked ray alone is insufficient. [48 p.1 Thm 1](https://arxiv.org/pdf/1704.00353v4) requires smooth GH timelike completeness for continuous inextendibility; [49 p.2 Thm 1.1](https://arxiv.org/pdf/gr-qc/0401112#page=2) yields a temporal splitting, not Euclidean spatial topology.

R23v8P2, S11a/a.1,b/.1–4 including .2a–e, S08.6, S10.9: local corrections pass where checked. Remaining sources, in particular unavailable early originals behind the historical comparison, are **unchecked**, not negative evidence about priority.

**Public static audit.** I fetched the [ac594619384a5e967345031d24b2ecf6b5ba4809 archive](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs): 21 Table B.1 projects plus corner-cert, 186/186 receipt file hashes matched, including exact Challenge.lean and proof sources; the listed Challenge/Main digest pairs agree. 45 recorded acceptances, exit 0. Config names Challenge/Main, nanoda enabled, allowed axioms Classical.choice, Quot.sound, propext; both implicit settings false. Lean v4.35.0, declared Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679 matches resolved manifest, even where inputRev is a tag. Same nine resolutions, other revision prefixes Cli c24fe607, LeanSearchClient d6b4c7be, Qq dce0ad79, aesop 4a174c49, batteries 66e46918, importGraph a41f0e9a, plausible dfa4f381, proofwidgets df72b022. Static pins are not evidence that the old runner actually used those bytes.

Receipt chronology by recorded starts: 57,58,60,67,71,79,82,85,90,91,92,93,98,110,112,120,121,123,128,139–142,146,148,150,152,155,160,161,164,166,167,170,171,176,184–186,188,190,352,355,374,376. Split module successes 155/161 do not turn the failed monolithic 177 into a success. [Earlier snapshot](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) was not equivalent: missing receipt paths for mirror, bag, corner-cert; plain-only wide2, m2gh-wedge, corner-nec-gh, m2gh-dswave. All nine pinned companion text digests matched App B (commit → digest prefixes): R12v8 a5dc24e9→be56af70, R22v7 be06095d→44d65366, R19v8 a92111a0→e5e22e0d, R16v8 cfa9410d→2a686e0c, R14v8 433293c8→33e7cb84, R24v8 cbb01ab8→5d399b55, R13v8 2a9181dc→f373b894, R20v9 3c3deef7→20f98017, R19v10 8d01b5e1→cd46a5b3.

Definition checks in the public Challenges: anec-m2gh-open L50–64,108–126,156–265 (domain guards and designated geodesic); small-curvature L229–240 (real eigenvalues, flat $9/11$); effective-coupling L239–293 (rank test); frw-rigidity-kernels L10–61 vs Main L578–608 (scalar implication); m2-gh-6/7 explicitly assume boundary limits and strict calibration; effective-coupling-wide2 L274–281 distinguishes W/N and no printed numerical floor; m2gh-u3-all L266–282 existential vacuum; wedge-bag L270–279 initial-data conclusion not Cauchy; corner-cert L23–58 scalar inequalities and nonintegrability, not separate affine ends. A name, existential chart or stronger conclusion proved by hand is not a statement that a particular printed witness or extension was checked.

**R23v10M2** inherits R1, R8, R10d, R12e, R16a, R19e–f, R23v7M4/P1/P4, v8M5/P3, S10.4–5 and S12a–c: retain raw successes **and failures**, ordered statement/proof changes, build/import logs, comparator binaries/versions, continuous and search artifacts, independent clean replay and specialist assessment as gates. Missing originals are internal-only, not replayable from the receipts. I ran no proof job or supplied program. Public source access, my exact arithmetic and an archived comparator verdict are three different kinds of evidence.

## 9. Reproduction

Self-contained independent JavaScript, no imports, no repository code or data reads. Command: `bun -` with the entire block on stdin (Bun 1.5.0; I evaluated the same block in the isolated JS evaluator capturing console lines). Assumptions and output order are above. BigInt rational arithmetic except the HW3 decimal bisection. Sparse keys encode exponent digits base 32 for multivariate products, truncating the sixth Taylor coordinate after order two; univariate III uses plain degree indices. This is not Lean.

```js
const B=BigInt,rad=32**5
function gcd(a,b){return b?gcd(b,a%b):a<0n?-a:a}
function z(a,d=1){return [new Map([[0,B(a)]]),B(d)]}
function v(i){return [new Map([[32**i,1n]]),1n]}
function plus(...args){let w=new Map,d=1n;for(const [q,e] of args){let u=gcd(d,e),m=e/u;
 if(m!=1n)for(let [i,b]of w)w.set(i,b*m)
 for(let [i,b]of q)w.set(i,(w.get(i)||0n)+b*(d/u));d*=m}
 for(let [i,b] of w)if(!b)w.delete(i);return [w,d]}
function mul(...args){let w=new Map([[0,1n]]),d=1n;for(const [q,e]of args){let h=new Map;
 for(let [i,b] of w)for(let [j,c] of q)if(i+j<3*rad)h.set(i+j,(h.get(i+j)||0n)+b*c);w=h;d*=e}return [w,d]}
const sub=(p,q)=>plus(p,mul(z(-1),q)),sq=p=>mul(p,p),one=z(1),test=a=>{if(!a)throw Error('check')}
function show(a,b){let g=gcd(a,b);return String(a/g)+'/'+String(b/g)}
function bin(n,k){let b=1n;for(let j=1;j<=k;j++)b=b*B(n+1-j)/B(j);return b}
function idx(i){return [0,1,2,3,4].map(j=>Math.floor(i/32**j)%32)}
function cert([A,d]){let m=null,r,n=0;const co=[...A].map(([i,a])=>[idx(i),a]);
 for(let [[x,y,w,u,h]] of co)test(x<=6&&y<=4&&w<=4&&u+h==0)
 for(let i=0;i<=6;i++)for(let j=0;j<=4;j++)for(let k=0;k<=4;k++){
 let c=0n;for(let [[x,y,w],a] of co)c+=a*bin(i,x)*bin(j,y)*bin(k,w)*8640n/(bin(6,x)*bin(4,y)*bin(4,w));
 test(c>0n);n++;if(m===null||c<m){m=c;r=[i,j,k]}}
 return [n,show(m,8640n*d),r.join(',')]}
function box(T,lo,hi,p,J){let q=plus(lo,mul(v(0),sub(hi,lo))),K=mul(z(1,2),plus(one,q)),t=mul(q,v(1)),n=plus(t,mul(sub(K,t),v(2))),P=plus(p,mul(J,sub(q,n))),S=plus(one,mul(z(3),P),mul(z(-2),J,n)),W=mul(T,plus(one,q)),L=plus(one,q,mul(T,sub(q,t))),N=mul(n,sub(one,P)),I=mul(t,sub(one,p));
 let A=sub(mul(z(2),L),mul(W,plus(N,mul(plus(one,t,mul(z(-2),n)),S)))),C=sub(L,mul(z(1,2),W,I)),E=mul(z(1,2),W,sub(N,I));
 let pivot=sub(one,mul(z(1,2),T,hi,sub(one,p))),slope=plus(one,mul(z(3),p),mul(z(1,2),J,sub(lo,z(5))));
 const out=([a,d])=>show(a.get(0),d);console.log(out(pivot),out(slope),...cert(sub(mul(A,C),sq(E))))}
box(z(41,20),z(1,3),z(87,100),z(0),z(41,305))
for(let [l,h,p,j] of [[25,45,-3,16],[45,60,4,30],[60,75,6,26],[75,85,7,24],[85,100,26,2]])box(z(87,40),z(l,100),z(h,100),z(p,100),z(j,100))
const rows=[[680,1000,-820,485,-446,289,-129],[760,1000,-558,223,-195,109,-57],[821,1000,-388,101,-88,38,-24],[616,1000,-1080,868,-980,1035,-1008,669,-235],[615,1000,-1069,817,-890,898,-850,550,-194]]
function probe(r){const x=plus(z(r,100),v(5)),s=sub(one,x),k=plus(...rows.map((a,i)=>mul(v(i),z(a[0])))),k2=sq(k)
 function poly(d){let p=z(0);for(let j=7;j>=d;j--)p=plus(mul(x,p),...rows.map((a,i)=>mul(v(i),z(B(a[j+1]||0)*bin(j,d)*(d==2?2n:1n)))));return p}
 const q=poly(0),qp=poly(1),J=sub(q,mul(z(2),s,qp)),Jp=sub(mul(z(3),qp),mul(z(2),s,poly(2))),L=mul(k2,sq(q)),V=mul(s,sq(sq(q))),X=plus(mul(x,k2,sq(J)),V),Y=sub(mul(s,k2,plus(mul(J,q),mul(z(2),x,sub(mul(Jp,q),mul(J,qp))))),V),U=plus(Y,mul(z(2),X))
 function diff([a,d]){return [new Map([...a].filter(([i])=>i>=rad).map(([i,b])=>[i-rad,b*B(Math.floor(i/rad))])),d]}
 const step=(a,n)=>sub(mul(q,diff(a)),mul(z(n),qp,a)),A=step(U,2),D=step(A,3),H=mul(z(4),plus(mul(U,Y),mul(s,k2,plus(mul(sub(mul(sub(one,mul(z(3),x)),q),mul(x,J)),A),mul(z(2),x,s,D)))))
 return [H,mul(z(2),L,Y),mul(z(4),X,Y),sq(L),sq(V)].map(([a,d])=>[new Map([...a].filter(([i,b])=>i<rad&&b)),d])}
const [h,...f]=probe(1)
for(let r of [31,40]){let [g,...e]=probe(r),[Y,J,C,R]=e.map((p,i)=>sub(mul(h,p),mul(g,f[i])));
 for(let [[p],d] of [[h,8],[mul(z(-1),g),8],[Y,16],[J,16],[C,16],[R,16]])test(B(p.size)==bin(d+4,4)&&[...p.values()].every(x=>x>0n));
 function ratio([p,d],[q,b],u=1n,w=1n){let a,c,key;for(let [i,y] of q){let x=p.get(i);if(!key||a*y>c*x){a=x;c=y;key=i}}return String(1000000000000n*a*b*u/(c*d*w))+':'+idx(key).join(',')}
 console.log(r,ratio(Y,C),ratio(J,C),ratio(Y,J),ratio(J,R,3n,4n),ratio(Y,R,3n,4n))}
function pd([a,d],i){let q=new Map;for(let [j,b]of a){let n=idx(j)[i];if(n)q.set(j-32**i,B(n)*b)}return [q,d]}
{
 const [h,h1,h2,h3,c]=[0,1,2,3,4].map(v),dx=p=>plus(...[h1,h2,h3,z(0),mul(z(-2),h,c)].map((f,i)=>mul(f,pd(p,i))));
 let X=plus(sq(h),c),Y=sub(h1,c),U=plus(Y,mul(z(2),X)),count=0
 for(let e of [-1,1]){
 let w=z(e),rn=mul(z(3*e),plus(X,Y)),rt=mul(w,plus(mul(z(3),X),Y)),R=plus(rn,mul(z(3),rt)),r2=plus(sq(rn),mul(z(3),sq(rt))),hn=mul(z(-e),dx(dx(R))),ht=mul(z(-e),h,dx(R)),boxR=plus(hn,mul(z(3),ht))
 for(let [a,b]of [[0,0],[1,0],[0,1]]){
 function res(r,g){let oneH=plus(mul(z(2),sub(g,boxR)),mul(z(1,2),sq(R)),mul(z(-2),R,r)),threeH=plus(sq(r),mul(z(-2,3),R,r),mul(z(-1,2),r2),mul(z(1,4),sq(R)));return plus(r,mul(z(-1,2),R),mul(z(a,6),oneH),mul(z(b),threeH))}
 let normal=res(rn,hn),tangent=res(rt,ht),Pi=mul(z(-e),normal),N=mul(w,sub(tangent,normal)),F=plus(one,mul(z(-2*e*a),U),mul(z(-2*e*b),X))
 for(let p of [sub(Pi,plus(mul(z(3),X),mul(z(-3*e*b),sq(X)),mul(z(3*e*a),Y,U),mul(z(-6*e*a),h,dx(U)))),sub(N,plus(mul(z(-2),F,Y),mul(z(2*e*a),sub(dx(dx(U)),mul(h,dx(U)))))),plus(dx(Pi),mul(z(3),h,N))]){test(p[0].size===0);count++}
 }}console.log('tensor identities',count)
}
{
 const t=v(0),pow=(p,n)=>mul(...Array(n).fill(p)),a=pow(plus(one,t),8),b=pow(sub(one,t),8),P=sub(a,b),Q=plus(a,b),D=p=>pd(p,0)
 let prev=null;
 for(let f of [z(-7,2),z(-311,392),z(15,4)]){
 let J=sub(mul(z(49,25),sub(z(4),mul(z(2),f)),sq(sub(P,mul(t,Q)))),mul(z(21,20),sub(mul(z(8),sq(P)),sq(mul(t,Q)))))
 let [p,d]=sub(mul(D(J),Q),mul(z(2),J,D(Q))),F=1n;for(let i=2;i<=25;i++)F*=B(i);
 let c=Array.from({length:26},(_,i)=>[...p].reduce((s,[k,b])=>s+F*b*bin(i,k)/bin(25,k),0n));
 console.log(c.map(t=>t==0n?'0':t>0n?'+':'-').join(''));
 if(prev){let [l,e]=prev,events=[];for(let i=0;i<26;i++)if(c[i]*l[i]<0n){let m=l[i]*d,n=m-c[i]*e;events.push([i,m<0n?-m:m,n<0n?-n:n])}events.sort(([,a,b],[,u,v])=>a*v<b*u?-1:a*v>b*u?1:0);console.log(events.map(t=>t[0]).join(','))}
 prev=[c,d]
 }
}
{
 let a=1/20,d=t=>1+a*t,g=t=>2*(1+a)/d(t)**2+(1+2*a)/d(t)-1+2*a,g1=t=>-a*(4*(1+a)/d(t)**3+(1+2*a)/d(t)**2),g2=t=>a*a*(12*(1+a)/d(t)**4+2*(1+2*a)/d(t)**3),b=t=>2*g(t)+t*g1(t),b1=t=>3*g1(t)+t*g2(t),l=.75,r=.8;for(let i=0;i<52;i++){let t=(l+r)/2;if((4-5*t)*b(t)+2*t*(1-t)*b1(t)>0)l=t;else r=t}console.log('HW3',...[l,2*l*l*Math.sqrt(1-l)*b(l)/g(1),2*b(1)/g(1)].map(t=>t.toFixed(9)))
}
{
const x=v(0),P=[new Map([1749241,148312,110471,92337,21012,497765,-1848945,3716395,2344927,-23079672,27956596,26302476,-61305416,-24939477,55030120,95665983,-93687420,-100000000,60627397,100000000,-67402102].map((b,i)=>[i,B(b)])),1000000n]
const g=mul(P,sub(one,x)),der=([p,d])=>[new Map([...p].filter(([i])=>i).map(([i,b])=>[i-1,b*B(i)])),d],gp=der(g),divS=([p,d])=>{let q=new Map,a=0n;for(let j=0;j<20;j++){a+=p.get(j)||0n;q.set(j,a)}test(a+p.get(20)==0n);return [q,d]},S=divS(sub(z(2),P));
const min=a=>a.reduce((s,t)=>s<t?s:t),max=a=>a.reduce((s,t)=>s>t?s:t)
function ctrl([p,d]){let n=Math.max(...p.keys()),F=1n;for(let i=1;i<=n;i++)F*=B(i);return [Array.from({length:n+1},(_,j)=>[...p].reduce((s,[i,a])=>s+F*bin(j,i)/bin(n,i)*a,0n)),d*F]}
function split([u,d]){let a=[],b=[],n=u.length-1;for(let j=n;j>=0;j--){a.push(u[0]<<B(j));b.unshift(u[j]<<B(j));u=u.slice(1).map((x,i)=>x+u[i])}return [[a,d<<B(n)],[b,d<<B(n)]]}
function cut(p,i,j){let c=ctrl(p);while(j)c=split(c)[Number((i>>B(--j))&1n)];return c}
function positive(p){function check(c,n){if(min(c[0])>0n)return;test(n>0);for(let l of split(c))check(l,n-1)}check(ctrl(p),12)}
function at([p,d],a,b){const n=Math.max(...p.keys());return [[...p].reduce((s,[i,h])=>s+h*a**B(i)*b**B(n-i),0n),d*b**B(n)]}
let loss=0n;for(let i=0n;i<64n;i++){let [p,b]=cut(P,i,6),[s,d]=cut(S,i,6);test(min(p)*10n>17n*b&&max(p)*10n<23n*b&&min(s)>-13n*d&&max(s)<13n*d);if(min(s)<0n)loss+=1n-min(s)*b*100000n/(min(p)*d)}test(loss<40000n*64n)
const r=sub(one,mul(z(1,2),P)),T=10n**20n;let poly=one;for(let i=1;i<20;i++)poly=plus(one,mul(r,poly));let [a,d]=mul(z(1,2),S,poly),fac=1n;for(let i=1;i<=400;i++)fac*=B(i);let prim=[new Map([...a].map(([i,h])=>[i+1,h*fac/B(i+1)])),d*fac];
function exp(q){test(0n<q&&10n*q<T);let h=T;for(let j=15n;j>=1n;j--)h=T+q*h/(j*T);return h}
for(let [l,b] of [[20431000,47254000],[20430778,47253815]]){
 let A=z(l,100000000),E=z(b,100000000),w=plus(z(-1),mul(z(2),x,E),mul(A,plus(mul(z(6),der(mul(x,g))),mul(z(2),g,gp),mul(z(2),x,der(der(sq(g))))))),R=mul(z(1500000),P,w),D=plus(der(mul(P,w)),mul(S,w)),O=plus(mul(z(2),x,g,der(der(D))),mul(der(D),plus(mul(z(5),x),mul(z(-4),x,P),mul(z(3),g),mul(z(6),x,gp))))
 let rho=mul(z(3),plus(x,mul(z(-1),E,sq(x)),mul(A,g,plus(g,mul(z(-6),x),mul(z(-4),x,gp)))));positive(sub(rho,mul(z(2),g,w)));positive(w)
 if(l==20430778){let scalar=mul(z(6),A,plus(g,mul(z(2),x)));for(let p of [sub(w,z(386,10**10)),sub(z(247974949,10**8),scalar),sub(z(-1),gp),plus(z(3),gp),plus(E,mul(A,plus(z(2),gp)))])positive(p);
 let m=z(1749241,10**6);test(at(sub(scalar,z(247974946,10**8)),351n,400n)[0]>0n);test(at(sub(mul(z(4),A,x,sq(mul(g,gp))),mul(z(319577,10**6),sq(m))),1n,4n)[0]>0n);test(at(sub(mul(z(-2),A,m,gp),z(1144291,10**6)),0n,1n)[0]>0n)}
 let roots=[];function walk(c,j,k){let a=c[0];if(min(a)>0n||max(a)<0n)return;if(j===22){test(a[0]*a.at(-1)<0n&&a.slice(1).every((b,i)=>(b-a[i])*a[0]<0n));roots.push(k);return}let [l,r]=split(c);walk(l,j+1,k*2n);walk(r,j+1,k*2n+1n)}walk(ctrl(D),0,0n)
 let k0=l==20431000?3429329n:3429325n;test(roots.includes(k0));for(let k of roots){let [u,b]=cut(R,k,22);if(k!=k0)test(min(u)>(l==20431000?51n:22n)*b)}let [rr,dd]=ctrl(R);test(min([rr[0],rr.at(-1)])>(l==20431000?51n:22n)*dd)
 let [o,t]=cut(O,k0,22);let k=k0;for(let n=23;n<=50;n++){k*=2n;let [u]=cut(D,k,n);test(u[0]<0n&&u.at(-1)!=0n);if(u.at(-1)<0n)k++}
 let [u,vv]=cut(R,k,50),[i,j]=at(prim,k,2n**50n),q=i*T/j,eps=800000n,L=exp(q-eps),U=exp(q+eps)+3n;
 console.log('III',roots.length,String(k>>11n),...[10n**12n*L*min(u)/(T*vv),1n+10n**12n*U*max(u)/(T*vv),1000n*min(o)/t,1n+1000n*max(o)/t].map(String))
}
}
```

Observed output:

```text
433/4000 628/915 175 5696427824747/1220000000000000 6,4,0
79351/160000 53/100 175 74307883493219/1024000000000000 6,4,4
467/1250 7/16 175 400343/9765625 6,4,4
3733/16000 76/125 175 7013831/390625000 0,4,0
22453/160000 7/10 175 58433236457/6400000000000 6,4,0
781/4000 3477/2000 175 862233175321/12800000000000 0,4,0
31 7902408509:0,0,7,9,0 2141484141:0,0,7,9,0 197917615769:0,0,0,0,16 1174233733:0,0,7,9,0 4333104536:0,0,7,9,0
40 48287741982:0,0,3,13,0 203012711457:0,0,4,12,0 198298208375:0,0,0,0,16 83161898867:0,0,3,13,0 19569424897:0,0,3,13,0
tensor identities 18
0+++++-------------------+
000---------------------++
5,24,4,3
0--------+++++++++++++++++
23,22,21,20,19,18,17,16,15,14,13,12,11,10,9
HW3 0.788566252 1.119096420 3.774610540
III 14 449489044041 19012777539528 19012777539529 575002 575010
III 14 449488495530 167223593435 167223593436 574969 574977
```
