<!-- review: correctness 26bc6e2ce28d5569354e2e187965275e271f26870146ac518a39fadf6cb9ca18 -->
# R23 v4 · independent mathematical correctness review

**Agent verdict: HOLD — revise and recheck.** This is not peer review. I reviewed [these draft lines](frw-anec-classification.md), SHA-256 **26bc6e2ce28d5569354e2e187965275e271f26870146ac518a39fadf6cb9ca18**, not a mutable synthesis of the companions. I find no refutation of the flat $9/11$ implication, the two chart unions in the abstract or the positive-$C_\star$ half-floor theorem. I do find a false unrestricted cosine inference, a missing domain restriction in the multiplier proof, a solvable FRW cell and stale energy-condition entries. The numerical and formal distinctions below matter even where the conclusion survives. No approval carries over from v3.

## Findings

**R23v4M1 — distinguish three cosine tests (Table 2 L107; §4.3 L529–532; Table 6 L723).** The proof without end hypotheses needs negative $\alpha$, **$C_\star>0$**, the whole cosmic axis, full round slices with a line, and global NEC and half-floor. Write $\varrho>2$ in that cell; for $C_\star\le0$ the text itself retains end conditions. The excess argument works: orient $H\ge0$, then $2b_aY\ge C_\star X-1/2$ propagates strict excess, eventually forcing Riccati blow-up. The resulting bounded $X$ gives zero ends, the angle estimate, and the sign contradiction for $B$ via $(Y/v^4)'=r_{\rm cl}/v^6$. This does not establish anything on a hemisphere alone.

The phrase “any admitted positive cosine” cannot include the shifted branch of Theorem 4. Take the **unshifted field list** with vector weight $-18$, $\alpha=-9\beta/31$, $\beta h^2=3/5$, $v=h\cos\eta$. Then $C_\star=26\beta/31$, $X=v^2\sec^2\eta=h^2$, $W_{\rm cl}=N=B_s=0$. Clause 5 at $s=1/2$ applies: $C_\star\ge9b_a/8$ and $(2C_\star-b_a/2)h^2=57/62<1$. Yet $F=77/155<1/2$, and $1-\beta h^2=2/5<21/52$. At $\alpha/\beta=-3/8$, $\beta h^2=1$, the same shifted test even admits the pure-model branch. Restrict those bounds to **strict unshifted calibration** ($\Xi=6h^2$), not just absence of an action shift. Conversely, that calibration *without* the field-list ratio does not give Table 6's $31/52$: e.g. $\alpha=-\beta/2$, $\beta h^2=1$ gives $C_\star=0$. Put both guards in the row. A flat exponential still has a past affine cut.

**R23v4M2 — close the pure negative Euler FRW cell (L98–109, L746).** Here is a new analytical argument, not an exported clause. Under exactly (3) and the stated all-time FRW comparison, $\alpha=0,\ \beta=-b<0$ gives **R**, not a remaining O. We have $F=1+2bX$, $N=-2FY$. At $k=0,+1$, $F>0$ gives $Y\le0$; flat completeness forces staticity, and the full-sphere argument at L471–475 forces closed de Sitter. At $k=-1$, if $F>0$ anywhere orient $H\ge0$ there. Towards the past, $\dot H\le-a^{-2}$ makes $H>0$ and $\dot X=2HY\le0$ keeps $X\ge X_0$, hence $F\ge F_0>0$, on the whole past by continuation. Thus $a\to0$ at least exponentially, but $\dot a^2=1+Xa^2\ge1+X_0a^2\ge1/2$ there eventually, impossible on an infinite past. Therefore $X\le-1/(2b)$ everywhere and $a\le A=\sqrt{2b}$. Integrability in (3) implies $\int |Y|dt\le A\int|Y|dt/a<\infty$. Now $\dot H=Y-a^{-2}$ gives $H(t)\le C-t/A^2$ forward, a Gaussian upper tail for $a$, contradicting affine completeness. This last step is essential: a constant small open radius admits NEC and a **divergent** negative integral. This result neither closes the general Cauchy **W** cell nor invalidates its Cauchy **N** counterexample.

**R23v4M3 — fix the pointwise multiplier proof (L385–405).** As printed at $M=64/25$ the second upper line for $\zeta_m$ need not be an upper bound: its denominator vanishes at $K=24/73$ and is negative below it. Even Minkowski with $\alpha=\beta>0$, $K=1/4$, $\xi_m=\zeta_m=0$ violates the displayed minimum. Discard $K\le5/8$ ($r_m=1$) and $\zeta_m\le0$ **before** division. For $K=1$ use $\zeta_m+\xi_m\le1$. In the remaining range the join and compactness calculations give the claimed strict gap: at $257/100$, expanding $25600K^2\Delta$ at $K=7/8$ gives $(951/16,-2067,602108,789504)$, and $602108-789504/4=404732$. The old bound and (24) are successive, not competing threshold claims.

Supply the omitted general form. With $r=r_m,s=s_m$ locally, $m,\theta,\sigma_f$ as at (16),

$$
-f^{s-1}V_m'=\frac{N}{a^2 f}+s\sigma_f^2+[s(2-rm)-2]\sigma_f\theta+
 [2-rm-3M(1-r)\zeta_m]\theta^2 .
$$

Use its determinant for **both** jets, not the special $s=2$ determinant. At the exclusion bound, uniform coercivity and the bounds on $f^{1-s}$ give $V_m'\le-\delta V_m^2$ on the whole affine axis. For the method obstruction at $189/95$, $H=0$ forces $\theta=0$; a negative determinant there is not itself an offending jet. Use strict negativity and perturb inward to $H^2>0$ while respecting both amplitude bounds, tune $\ddot H$ for the desired $\sigma_f/\theta$, then $H'''$ for $N=0$. Only a local obstruction results. Also spell out the bounded-$H$, $\alpha<0$ step at L397–398: the monotone bump-bounded $\Psi$ has finite limits, $\dot H\in L^2$; translates about a tail cluster value $z$ converge locally uniformly to $z$ by Cauchy–Schwarz. Testing the derivative terms against the bump gives limit $-2z+4\beta z^3/3$. Finitely many roots and a connected cluster set give one limit per end; completeness forces past $H_-\le0$, future $H_+\ge0$, so $\beta H^2\le3/2$ forces $\Psi\equiv0$. Do not treat this or the Hardy boundary/absorption steps of L385 as consequences of the monotonicity clause alone. State in the abstract that *coefficients and profiles* vary.

**R23v4M4 — wrong unknown and incomplete diagnostics (L296–302, L733, L749).** The cited [bag](null-complete-bag.md) L278–303, 325–368 and [comparison](non-frw-anec-counterexamples.md) L638–656 give an independent *pointwise* argument for $D+Q_q$: **1000**, not ?000, in the stated split. For $A=-\alpha$, $\kappa=a_q/A\ge0$, this sum is $(1+\kappa)\mathcal T_0-\kappa G$, $\mathcal T_0=G-AH^{(1)}/6$. Use the companion's normal sign test at polynomial parameter zero on the **same** metric, including the actual switching margin $(4/22-3301/20000)z^5>0$ on $[2,3]$, zero caps and $G_{kk}\le0$. The neck and cap obstructions to WEC and SEC remain. Cite this as analytical, not a consequence of a positive integral or of the bag root. The companion also gives failure of $D$-DEC through $1\le\varrho\le8$ (L372–390), not just a near-1 test. Say constant-$\sigma$ complete lines rather than “other complete rays”. I checked this implication and margin, not an independent regeneration of every step polynomial.

Further reduction for **U1**: put $b=-\beta/\alpha$, $z=z_U$, $e=e^{-2w}$; in units $\mu_U=1$ we get $X=-e/z^2$, $Y=(z+1)e/z^2$, $U=(z-1)e/z^2$, $F=1-16(z-1+b)e/z^2$. The subtracted factor decreases for $z\ge3/2$; $F(0)$ is the **minimum**. Also $Y$ peaks centrally and $D_2\ge(352/15)\max(1,b)$ from $Y''(0)/Y(0)=-44/15$ in width units. At fixed $b$, $\dot w^2=1-e$, $\ddot w=e$ give $\rho\sim93e/z^2$, $N\sim62e/z$ by (8)–(9); thus DEC fails for **every** U1. At zero $3N-2\rho=(-516+3072b)/81$, excluding SEC at least for $b<43/256$ (otherwise undetermined by this test). G3 has affine $F$ with minimum at zero; its stated DEC follows by integrating the affine null bracket. For the round $\varrho>6$ W profile the same identity gives DEC and central SEC failure. For HW3 ($4<\varrho\le6$) include at least $A_{\rm amp}\ge3$ by the tail, $\inf F\le4/\varrho-1$, a derivative test from the displayed profile and the analytical DEC/SEC disposition or explicit unknowns separate from W. Do not leave the comparison-only charts silently inheriting FRW diagnostics. Map small **and** slow separately (or explicitly mark unresolved per class); a lens can pass the eigenvalue test without the chosen component test.

**R23v4M5 — domain and integral qualifiers (Table 1 L84; L202–207).** A positive radius floor gives the stated affine diffeomorphism on a whole real base, not a coordinate cut ($a=1$ on $(-1,1)$). For a general interval require divergence at both ends. Give (11) first on corresponding finite intervals, then under absolute integrability as in (3). E.g. flat $a=2+\sin t$ gives a complete achronal line but $Y/a$ has recurring positive and negative pieces, not an $L^1$ integral. For static fibers $l^r=0$ can be nonzero null; define $N$ by (8), the ratio only when $l^r\ne0$.

**R23v4M6 — minor presentation/scope.** Define $\xi=\tanh^2(c_0r)$ again at (14), not the width of (13). Table 1 is improved but $m$ (Minkowski metric vs Riccati ratio), $\phi$ (pullback vs scalar), $S$ (total vs clause-5 bound), $P$ (Schouten vs speed polynomial), $K$ (multiplier vs recipe) and $x$ in different profiles still overload symbols. Index or rename them. Fix the unmatched code tick before V–VI at L132 and the 1979–84 heading at L824 (includes 1977). Equations 1–43 and references 1–48 run in order; table separator counts agree. In Table 3 distinguish the scalar implications from (29)–(30), identities in the proofs rather than separately exposed root clauses.

## Independent checks and request dispositions

**R23a–d; R1–9; S01–04, S08, S10.** Accept one flat-first synthesis and separate Track B/propulsion boundaries (R7,9); revise map, notation, tensor table and scope per M1–6 (R2–6). R23b.1: do not reinstate the old objection to the shifted limit, common upper bound or vector symbol: L508 uses $B_s$ and both $X,v^2\sec^2\eta\le S$, and $\chi_{\rm vec}$ is distinct. R10a–d, R12a–e, R13a–e, R14a–c, R16, R19a–f are addressed here only for their Track A reductions, scales, cuts, endpoints and verification levels as detailed below, not closed for other manuscripts. R11/17/18, R20/22/24 and P05/R15 are comparisons or outside scope; no imported claim of a common all-null, Cauchy, small example. R1/R8 and S11–12 remain gated below.

* **Reduction (R2; v2M3–4).** For (4) the extra Christoffels are $\Gamma^r_{ij}=\varepsilon H g_{ij}$ and $\Gamma^i_{rj}=H\delta^i_j$. Thus $R_{rr}=-3(X+Y)$, $R_{ij}=\varepsilon(3X+Y)g_{ij}$, $R=6\varepsilon U$; $\nabla^2 f(l,l)=(f''-Hf')(l^r)^2$ in base derivatives. The mixed Ricci eigenvalues give $H^{(3)}_{ll}=-2\varepsilon X R_{ll}$ by the degree-two expression in (1), so the null block uses $F$ multiplying Ricci but the Hessian of **$f$**. The normal block gives (9); $X'=2HY$ yields $\Pi'=-3HN$ without dividing at a turn. The corrected horospheric line and the $T_\eta$ convexity test agree: $d^2(v/\cos\eta)/dT_\eta^2=\cos^3\eta(v''+v)$. Full spatial completeness with $a\ge a_*>0$ bounds geodesic speeds via conserved spatial momentum norm; spatial distance in conformal time tests achronality. A round strip of height at most $\pi$ has no long-arc shortcut, but cuts at positive interior $v$ end at finite affine time. A hemisphere can lose off-axis completeness and Cauchy time. The global wall comparison is not the same as the AdS coordinate patch; a proper open image, full geodesic continuation and $C^0$-inextendibility are separate tests. A02/A02c have finite off-axis cuts; a smooth extension need not retain the global sign.
* **v2M1–2,6–7; E6,6a,7–10,14.** The unrestricted W and Cauchy N unions check out. In m2-iff Main L2636/2660/2673/4295/4323/5983/6019 distinguish W1 through $9\alpha/2$, W2 below the negative seam for positive $\alpha$, W3 both negative, A1/A2 axis/seam, HW1/HW2 curved. Signed flat time needs $\varrho>9$ in the mixed negative-$\alpha$ quadrant, not the static continuation below 9; $C_0=2K_0$ timelike needs $>5$. G3 on $[0,1)$ plus throat A07i from 1 gives W, U4 only static N on $[-7/2,15/4]$. U1 covers the whole positive-$\alpha$, nonpositive-$\beta$ side including the seam. A07l needs $\alpha\ge0,\beta>0,15\alpha^2\le\beta^2+\alpha\beta$; A07h.1 on the negative axis is N only. A02 and mirror are strict small-$c>0$ N constructions, not joint bounds. Round thresholds $>3$ N and $>4$ W use different profiles, leaving $[1,3]$ and $[1,4]$ in general FRW; no adjudication from the unrestricted union. The all-chart zero-$\alpha$ positive-coupling implication is not flatness.
* **v2M5,8; v2P1–5a–e; v3P1–2; E1,5,11–13 incl. 12.1.** Corrected curvature versus derivative tests survive. For width $\gamma$ the global ratio is $2D_{\max}\gamma^2$, not the tail's $4D_{\max}\gamma^2$; homogeneous curved amplitude 24 is not 96. Flat $\nu\ge6$ can have $D_2=1/(3\nu-1)\to0$ and divergent amplitude, not simultaneous control. At $\nu=1/5$ central NEC requires $\alpha\mu_{\rm f}^2\le-5/4$. The closed W/DEC first-quadrant example has $5N/Y=2+4\xi+(44-60\xi)\alpha/\beta$, $L=\pi\sqrt3/2$, $A_{\rm amp}\in[2.4,3.2]$, $D_2=8/5$; conservation gives the L288 triples and tail SEC failure. Flat and closed W/DEC overlap $[3,4]$. The separate list union follows by setting both brackets to zero: $b_{\rm list}=3\kappa_{\rm f}(2-\kappa_{\rm f})$ through 3, then $K_0/C_0=(b_{\rm list}-3)/(b_{\rm list}+1)$; the upper branch starts strictly above $9/4$. This is not a prescribed-state or order-reduction result. At a regular noncosine maximum use $H\ne0$ and $Y=0$, or the penalized maximizing sequence; the interior $+b_av^2/2$ in the shifted bracket gives the **inclusive** $17/6$ W and $51/2$ amplitude exclusions, not absence of cosines. Equation (31) has joint limiting infimum $11/9$, not an optimizer at fixed positive $c_H$. E13: scaling (22) by $1000/1001$ transfers the strict $w>1/1000$ margin and gives the stated upper estimate conditional on those polynomial checks. $P(1)=2.243$ gives endpoint mass squared $h^2P(1)(3-P(1))>0$, not a hilltop at infinity, and defeats every positive radiation transfer in the tails; no extrapolation to other speeds. Keep the species heuristic, largest length, explicit HHR sign, undefined unbounded-$Y$ ratios and sample labels. Remaining restrictions: M1,3,5,6. I do not treat later proposed stronger brackets as v4 results.
* **E2,2a–d.** Independent calculation below supports all ten ppm floors, the interior five-recipe maximum bracket, absolute enclosure, and $0.164904282<C_{r,\max}/A^2|_{\rm limit}<0.164904283$ in end units. At fixed profile $N$ interpolates affinely and $N/\beta$ affinely with the reweighted parameter. The two row-760 tests at 8876 exclude complementary sides of $w=7381/10000$; other rows fail at a shared endpoint test per row. In particular the shared ratio $17/2$ does not determine a tolerance. The positive endpoint of $B_0$, smooth polynomial continuation and compactness keep minimizers away from 1, legitimating passage to the minimum. A03i has memberwise positive $F$ but no shared floor. The Einstein-static reference is $3(\alpha+\beta)$, hence $132\to222$ per vector; holding 132 fixed gives $-90$, **not** an excitation. No state follows. I did not repeat the full two-parameter Bernstein proof of every A03i sign or the isolated vacuum-ratio reports.
* **E3,4,15.** History now distinguished. In (41) the positive entry product bars return at $h_s=0$ and supplies the lower bound for $V_{\rm ode}$; the differential estimate after entry gives bounded jets, exponential ends and square-integrable $p_s$. Uniform continuity then gives $p_s\to0$ and bounded $q_s'$ yields $q_s\to0$; the constraint fixes the positive limiting rate, not local uniqueness. The continuation, tuned $\Lambda$, integral and displaced homogeneous data are analytical. A single simple turn persists near $+\epsilon$, not the quartic datum ($-\epsilon$ gives three). The reported grids at 1 on $[0,10]$ and 100 on $[0,2]$, steps $1/2000,1/4000$, are samples only; the central denominator orders neither global ratio nor global minimum. I did not run an ODE integration.

**Separate optional evidence, not in v4.** For A01p, $B\le1$ and the central NEC bound force the optimizer to $B=1$; differentiating $kL$ gives the maximizing $q=1+\sqrt{1-r/6}$. Then $M-L=2$, $N_c\ge0$ and the DEC lower margin $(3-3q/2)L+6-2q>0$ verifies attainment, including zero ceiling at $9/2$. For A01p.1 the first fractional coefficient after inversion is $(3-q)L/[2(1+d)]-c/3=c(2-q)/[3(4-q)]>0$; $z'\to1,z''=O(u^{d-1})$ give $C^2$ but not $C^3$ at the positive optimum. For A15.10b substitute $\sigma^2X=c-(c+u)Z$, $\sigma^2Y=(c+u)Z$ in (9): cancellation of the linear term gives $\sigma^2=2c(\beta'-\alpha')$, and multiplying the quadratic by the radius factor gives $3(1+c/u)^2[-\beta'+\alpha'(3c-u)/(c+u)]$. This is $-48(\beta'-r\alpha')/(3-r)^2$; $w\le1/2$ gives positive derivative of the magnitude and the stated strict endpoint limits. These are conditional profile checks, not general vacuum or state claims.

## Evidence and limits of this audit

**S11a–b, R8.** Equation-level checks in primary texts, numbering as in the draft:

* [1, Condition 1 and qualification, pp. 2–3](https://arxiv.org/pdf/0705.3193#page=2) concerns self-consistent, sub-Planckian semiclassical systems; (3) is not that physical assertion. [6, (2.4)–(2.5), Thm 1 (3.4)–(3.5)](https://arxiv.org/pdf/2605.18965v2#page=4) uses complete flat/open slices, Einstein equations and independent-endpoint limits, not the residual law or absolute integrability as a premise.
* [9, (1)–(2)](https://arxiv.org/pdf/1301.5002#page=2) removes type D; [10, (1.1), introduction and (5.9), (5.11), (5.13)](https://arxiv.org/pdf/1603.03771#page=18) bounds $a/c$ with unitary, parity-preserving, unique-stress assumptions. Specify that scope rather than deducing a statement about every conceivable unitary theory just from the citation. [11, (3.6)–(3.9)](https://arxiv.org/pdf/0712.2786v3#page=11) counts Majorana vs [12, (2.6)–(2.11), (2.15)–(2.16) and following paragraph](https://arxiv.org/pdf/hep-th/0010232v4#page=7) Dirac, $-18$ vs $+12$ prescriptions; the latter vacuum constant is $\alpha_{\rm HHR}/2$, not a universal zero. Multiplying the trace by $8\pi G_N$ gives $(\alpha,\beta)=\ell_P^2(n_s+3n_M+\chi_{\rm vec}n_v,\ n_s+11n_M/2+62n_v)/(360\pi)$ before the action shift. [21, (2.8b,c)–(2.15)](https://arxiv.org/pdf/1607.01699) uses the half-action convention; with the draft's negative variation $H^{(1)}$, full $\kappa$ shifts $\alpha$ by $-96\pi G_N\kappa$. [25, (2.13a,b), (2.14e), (4.1)–(4.3b), (4.6a,b)](https://arxiv.org/pdf/2308.11040v1#page=9) has the same first tensor but opposite third ($+3X^2$ temporal), explicit radiation split and a discarded divergent branch. [28, (3.8) and following sentence](https://arxiv.org/pdf/gr-qc/9211002v1#page=14) divides by $\dot a$; not a turn argument.
* [29, (28)–(32)](https://arxiv.org/pdf/0910.5925v2#page=7) transports the Minkowski stress and uses the opposite third tensor; [30, (8)–(9), (15a)](https://arxiv.org/pdf/0708.0411#page=3) assumes positive action derivative and opposite scalar convention. [33, (2.7)–(2.8) and integration by parts](https://arxiv.org/pdf/gr-qc/0003025#page=5) uses a scalar denominator; [37, (25)–(26)](https://arxiv.org/pdf/gr-qc/9503020#page=14) a horizon expansion; [47, (16)](https://arxiv.org/pdf/1211.4628#page=5) a wall and non-anomalous source. Not the general chart theorem.
* [40, Def. 1.3, Thm 1.6(i), (4.7), §5 proof](https://arxiv.org/pdf/1707.09058#page=20) uses weighted completeness in the conformal proof even where the printed finite-$N>n$ statement looks weaker; do not use a single generator to supply it. [41, Cor. 1](https://arxiv.org/pdf/gr-qc/0007021#page=11) requires null genericity, NEC, null completeness and compact Cauchy surface; [43, Thms 1.2, 4.1 and A–D](https://arxiv.org/pdf/gr-qc/0703131#page=14) needs asymptotically de Sitter ends and extra matter restrictions or vacuum; [44, Thms 1–2](https://arxiv.org/pdf/2106.09037#page=6) starts at zero null curvature. None replaces the residual argument. [48, Thm 1](https://arxiv.org/pdf/1704.00353#page=1) does apply to smooth time-oriented GH timelike-complete full models, not from one null line alone.
* **Unchecked**: original [8,13,14,17,18] and journal [28] not obtained via publisher links; [26,27] scans did not yield readable text in my extraction. No equation-overlap or historical clearance from errata, abstracts or earlier reviews. Other historical citations not used here, including [15–16,19–20], were not independently verified in this pass. Resolve the disputed sign/trace comparisons against originals, and obtain independent human QFT-on-curved-spacetime review before submission.

**R1, S12a–c.** I compared all 21 exported frozen targets with their Main theorem texts (normalized whitespace and line comments), repeated definitions across 18 chart exports, and Table B.1 selectors, digest pairs and receipt IDs. I rehashed the 179 listed local SHA256SUMS entries with no mismatches. [Public backfill](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs): read and compared public text of Challenge, Main, Statements, manifests, configuration, checksums, receipts and support sources including wide2's 27 and bag's 5 modules; large files by ranges with terminal whitespace normalized, **not** byte authentication of the remote tree. Earlier [snapshot](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs) corroborated 19 receipt sets, not matching mirror/bag records there; wide2, wedge, corner and dswave then plain only. In the later snapshot I found 43 successful plain/paranoid records including both effective-coupling paranoid IDs, matching pairs, zero exits. Lean v4.35.0, manifest Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679 (input v4.35.0; Lakefile hash), nine consistent resolved pins, implicit options off, Challenge vs Main, nanoda enabled, allowed propext, Classical.choice, Quot.sound. Receipt order L805 is not proof-edit order. No clean independent replay, no proof jobs; missing raw pre-backfill submissions/revisions are internal-only, not independently replayable as a history.

Key source boundaries (project names omit anec-): m2gh-open Challenge L20–64,108–126,182–191,209–237,245–265 use affine nowhere-zero null tangent, AC timelike exclusion, field equality, Integrable before inequality, conserved residual, one pullback, causal W and endpoint-based Cauchy time. small-curvature L229–240,291ff tests real eigenvalues; effective-coupling L239–246,270–297 requires pointwise Schouten form and gives MC in clause 5; do not transfer clause 8 without its end signs. frw-rigidity-kernels L36ff uses conditional NEC for I, global for II and antitone $\Omega$, not $Q$. m2-gh-6/7 are scalar, not positive global metrics (identities local in Main around L57–72); m2-gh-7 L62–94 includes two shifted limits. m2-globally-hyperbolic L296–306: MCinf implies MC, so its negation alone does not negate MC. Compare m2gh-open L271, m2gh-wec-gap L272, m2gh-u4 L272, m2-wec-final L249–253 and Main L7386–7451,7642–7706, m2gh-wedge L270, corner-nec-gh L269, m2gh-dswave L273 for the above unions. wgh-full/mirror L271 do not supply slow control; wedge-bag L270–278 quantifies all null data not Cauchy time. effective-coupling-wide/wide2/static-wide L274/274/273 do not certify the quantitative floor. m2gh-u3-all L269,279–282 gives three negations, not (39) or fixed-$\Lambda$ continuation. No receipt covers this entire map.

**Revision lock.** SHA-256 prefixes: v1 81a63e38 → v2 57a6261f (reviews 7864bc22, b183f4e8) → v3 3ad5d4b8 (reviews 5fade4cb, fc2dd645) → v4 above. I used the later inputs at L818, A01 c8a150b0, A08a 3b5a04e2, A09b 02662d37, A07d f9e16e12, A03 b53ff746, A04 271442bb (historical 2961811d, then 6b332b04), R20 1593bded, R22 6b1f88e0, R24 cbe9a2a2. Original logs 002/003/052/054: 4003a69e/f7b883ed/df211b66/3aed42c1. 20261228 hourly objections (UTC hour: lines, digest prefix): 05:170 f0622cda; 06:93–135 038a019e; 07:5–65,113 e658bee1; 13:29–83,193 a8eb3c70; 14:49–58,181–196 cbd9c963; 15:5–42,169,185–204,267,293 38003954; 17:5–43,141,232,246 d8b415e2; 20:132–134 3578b8fc. Separate checkout log 21:7–45,99–118 e727585b only for the optional tests. Earlier no-defect verdict not adopted; a separate same-digest physical review and recheck of revisions remain necessary.

## Independent runnable calculation — not a certificate

Own isolated JS eval, no project imports. To reproduce, feed this block on stdin to **node -** (modern BigInt JS). End units, unit round curvature, $T=\tanh t$, $x=T^2$, $D=(1-T^2)\partial_T$, $a=K\cosh(t)/q$, $q(0)=1000$. Row inputs after polynomial are $-10^5\alpha$ and $2\varrho$ at left/right, then candidate ppm floors. $G=K^2q^2$ is a clearing factor here, not Einstein's tensor. $X,Y,U$ have denominator $G$; F, N and R (density) have denominators $10^5G,10^5G^2,2\cdot10^5G^2$. Signs test floor, Euler cap, density $>1.9$, $2\rho-N>3$, $\rho-N>0$ in order. Also test scalar cap, central amplitude, absolute and relative tolerances. Strict Bernstein positivity uses factorial scaling and dyadic subdivision; failed upper tests are direct evaluations. The last test differentiates (37) at zero amplitude: $2000P=p$, $X_1,Y_1,F_1,U_1$ are the scaled first variations, sufficient because both $Y,F$ vanish initially and the derivative term has an explicit $A$. It tests the limiting polynomial, not the full family of sign inequalities.

```js
(() => {
  const rows = [
    [680, [-820, 485, -446, 289, -129], 2631, 1813, 20, 28, 4799, 5092],
    [760, [-558, 223, -195, 109, -57], 2229, 1517, 28, 40, 8527, 7070],
    [821, [-388, 101, -88, 38, -24], 1759, 1238, 40, 56, 8111, 5996],
    [616, [-1080, 868, -980, 1035, -1008, 669, -235], 3282, 2609, 14, 17, 3653, 3627],
    [615, [-1069, 817, -890, 898, -850, 550, -194], 2674, 2212, 17, 20, 5570, 6018]
  ];
  const plus = (a, b) => Array.from({ length: Math.max(a.length, b.length) }, (_, i) => (a[i] ?? 0n) + (b[i] ?? 0n));
  const mul = (...args) => args.map((a) => Array.isArray(a) ? a : [BigInt(a)]).reduce((a, b) => {
    let v = Array(a.length + b.length - 1).fill(0n);
    a.forEach((c, i) => b.forEach((d, j) => v[i + j] += c * d));
    return v;
  });
  const sub = (a, b) => plus(a, mul(-1, b)), pow = (a, n) => mul(...Array(n).fill(a));
  const T = [0n, 1n], J = [1n, 0n, -1n], D = (p) => mul(J, p.slice(1).map((c, i) => c * BigInt(i + 1)));
  const even = (p) => {
    if (p.some((c, i) => i % 2 && c))
      throw Error("parity");
    return p.filter((_, i) => i % 2 === 0);
  };
  const divJ = (p) => {
    let s = 0n, v = p.map((c) => s += c);
    if (v.pop())
      throw Error("end");
    return v;
  };
  function bern(a) {
    let n = a.length - 1, fac = [1n];
    for (let i = 1;i <= n; i++)
      fac.push(fac[i - 1] * BigInt(i));
    return a.map((_, i) => {
      let b = 0n;
      for (let k = 0;k <= i; k++)
        b += a[k] * (fac[i] / fac[i - k]) * fac[n - k];
      return b;
    });
  }
  function pos(v, depth) {
    if (v.every((c) => c > 0n))
      return true;
    if (!depth || v[0] <= 0n || v.at(-1) <= 0n)
      return false;
    let l = [], r = [];
    while (v.length) {
      let s = BigInt(v.length - 1);
      l.push(v[0] << s);
      r.push(v.at(-1) << s);
      v = v.slice(1).map((c, i) => v[i] + c);
    }
    return pos(l, depth - 1) && pos(r.reverse(), depth - 1);
  }
  const at = (p, n, d) => p.reduceRight(([a, b], c) => [a * BigInt(n) + b * c, b * BigInt(d)], [0n, 1n])[0];
  for (let [i, [K, Q, l, r, v, w, j, k]] of rows.entries()) {
    let entry = function(s, t, j) {
      let B = s * t, F = sub(plus(mul(1e5, G), mul(2, s, U)), mul(B, X));
      let N = sub(mul(-2, Y, F), mul(2, s, K, K, sub(ddU, mul(A, dU))));
      let R = sub(sub(mul(600000, X, G), mul(3, B, X, X)), mul(6, s, sub(mul(Y, U), mul(2, K, K, A, dU))));
      let P = divJ(even(N)), test = (m) => sub(mul(3000000, P), mul(2, m, B, ref));
      const floor = sub(F, mul(i < 3 ? 650 : 1000, G)), cap = sub(mul(i < 3 ? 120000 : 130000, G), mul(B, X));
      const sign = [floor, cap, sub(R, mul(380000, G, G)), sub(sub(R, N), mul(300000, G, G)), sub(R, mul(2, N))].map((p) => +pos(bern(even(p)), 3)).join("");
      let x = j === 8527 ? 117 : j === 8111 ? 83 : 0;
      if (!pos(bern(test(j)), 7) || at(test(j + 1), x, 1024) >= 0n)
        throw Error("ppm");

      const ab = n => sub(mul(3000000000,P),mul(400000,n,ref));
      const [nn,dd] = [[0,1],[2113,20000],[203331,2500000],[0,1],[0,1]][i];
      if (!pos(bern(ab(804467)),3) || at(ab(2853625),nn,dd)>=0n) throw Error('absolute');
      if(K!==760 && at(test(8876), K===821?83:0,1024)>=0n) throw Error('global');
      const capR=mul(i<3?77000:120000,G);
      if (!pos(bern(even(q)),3) || [1,-1].some(k=>!pos(bern(even(plus(capR,mul(k,6,s,U)))),3))) throw Error('cap');
      if(3n*BigInt(B)*(X[0]+Y[0])<=300000n*G[0])throw Error('amp');
      return { sign, B, test };
    };
    const q = [1000, ...Q].flatMap((c) => [BigInt(c), 0n]).slice(0, -1), A = sub(mul(T, q), D(q)), G = mul(K, K, q, q);
    const diff = (p, n) => sub(mul(D(p), q), mul(n, p, D(q)));
    const Z = mul(J, pow(q, 4)), X = plus(mul(K, K, A, A), Z), Y = sub(mul(K, K, diff(A, 1)), Z), U = plus(Y, mul(2, X));
    const dU = diff(U, 2), ddU = diff(dU, 3), ref = even(mul(J, pow(q, 8)));
    let a = entry(l, v, j), b = entry(r, w, k);
    console.log(K, a.sign, b.sign, j, k);
    if (K === 760) {
      let mix = (m) => plus(mul(2619, b.B, a.test(m)), mul(7381, a.B, b.test(m)));
      console.log("interior", pos(bern(mix(8875)), 7), at(mix(8876), 0, 1) < 0n, at(mix(8876), 2113, 20000) < 0n, at(a.test(8876), 2113, 20000) < 0n, at(b.test(8876), 0, 1) < 0n);
    }
  }

  const p = [-7400n,16180n,-2174n,-1880n,389n].flatMap(c=>[c,0n]).slice(0,-1);
  const X1 = mul(2,sub(mul(J,p),mul(T,D(p)))), Y1 = sub(mul(-1,D(D(p))),mul(2,J,p));
  const U1 = plus(Y1,mul(2,X1)), F1 = sub([3600n],X1);
  const L = mul(-3,divJ(even(plus(mul(Y1,F1),mul(2000,sub(D(D(U1)),mul(T,D(U1))))))));
  const cost = j => sub(mul(1000000000,L),mul(8000000,j,[1n,-1n]));
  console.log('limit',pos(bern(cost(164904282)),18),at(cost(164904283),1618989,12500000)<0n);
})();
```

Observed in the isolated eval:

```text
680 11111 11111 4799 5092
760 11111 11111 8527 7070
interior true true true true true
821 11111 11111 8111 5996
616 11111 11111 3653 3627
615 11111 11111 5570 6018
limit true true
```
