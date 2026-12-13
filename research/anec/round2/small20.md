# small20.md — SMALL-MOEB2: asymptotically Moebius ends and l_inf (task #630, Moeb; auditor AuditK)

Tags as decisions.md item 2. Notation as small18: g = psi^-2 eta on R^4, P = g^-1 Ric = 2 psi H + (R/6 - N) Id, H = eta^-1 Hess psi,
N = eta(dpsi, dpsi), n = N/psi, m := inf psi, |.|_E Euclidean chart norm, k an eta-null chart vector, f(t) = psi(x + t k).
**K_+ := sup over R^4 and null k != 0 of eta(Pk,k)/|k|_E^2** (ONE-sided null focusing in chart normalisation; may be +inf;
eta(Pk,k) = psi^2 Ric(k,k)). Literal A_small bounds only real eigenvalues of P, so it does not bound K_+.

## 0. Verdict
| statement | level |
|---|---|
| **Theorem LOG (pure geometry: no NEC, no completeness, no field equation)**: psi in C^2(R^4), m = inf psi > 0. For every x and null k: **psi_k(x)^2 <= K_+ \|k\|_E^2 ln(psi(x)/m)**. Local form: K_+ may be replaced by the sup of eta(Pk,k)/\|k\|_E^2 over the single ray {x + t k', t >= 0}, k' = -sign(psi_k(x)) k (the DEscending ray) | 1-D kernel **FORMAL `anec-small-logbowl`** (root LogBowl.log_bowl; AuditK SOUND, submit accepted std axioms, **plain id 306 ACCEPTED exit 0**); bridge f'' = eta(Pk,k)/(2f) VERIFIED /tmp/r2_630_a.py (own full tensor, two random 3-jets, 5 null k each, residual 0, mutation detected); hand 1.2 |
| **Corollary LOG-1**: \|dpsi\|_E^2 <= 2K_+ ln(psi/m), \|N\| <= 2K_+ ln(psi/m), **\|n\| <= 2K_+ ln(psi/m)/psi <= 2K_+/(e m)** | hand (1.3) |
| **Corollary LOG-2 (asymptotically Moebius ends)**: psi proper (psi -> inf at chart infinity) and K_+ < inf => n -> 0 at chart infinity, hence (GB_prop (iii), small18 sec. 10) **\|N\| <= Lam_1 everywhere** and under literal A_small \|b\|\|N\| <= c(1 + \|b\|/(6\|a\|)). Every asymptotically Moebius end (limsup\|n\| = nu > 0) therefore has K_+ = inf; quantitatively, at each x with \|n(x)\| >= nu the descending rays from x carry eta(Pk,k)/\|k\|_E^2 >= nu psi(x)/(2 ln(psi(x)/m)) | hand on LOG + GB_prop (iii) (AuditK PASS K14) |
| this supersedes small18 sec. 11 (Frame's bounded-P analysis): bounded P does not merely slow incompleteness by a log drift, it EXCLUDES the Moebius end outright. Mechanism: every bowl point has null rays on which psi DEcreases at rate >= sqrt(nu psi); bounded focusing can only stop that descent after psi has fallen by a factor e^{-nu psi/(2K)}, below inf psi. No completeness, no NEC, no bowl chaining needed | hand (1.4) |
| **Corollary LOG-3 (U3/U4, piece (b))**: m <= psi <= M and \|P\|_op <= K (chart norm) => \|D psi\|_E^2 <= 2K ln(M/m), \|H\|_op <= K(5/3 + 2 ln(M/m))/(2m): bounded geometry. Hence **R1_bg (small18 9.0) holds under the curvature-only hypothesis "m <= psi <= M, P bounded in chart norm"**: literal A_small(c), c < 18/(246 + 94\|b\|/\|a\|), NEC => flat. l_inf <= 2K_+ ln(M/m)/m always; with bounded P, GB_bg gives the c-small bound \|N\| <= Lam_2(1 - psi/M) | hand on LOG + R1_bg (audited) |
| **frontier after LOG**: every remaining unbounded-geometry member with inf psi > 0 has UNBOUNDED chart-norm curvature; U1 Moebius ends and gradient-unbounded U3/U4 members need unbounded POSITIVE null focusing K_+ = inf (positive null dust is NEC-compatible: Lemma P, it never pumps). U2 (inf psi = 0) is untouched by LOG (and has GB_prop (i)) | hand |
| **line-level (R) does not exclude complete U1 lines (b < 0)**: psi = sqrt(t) phi(ln t), e = E(ln t) reduces (R) to an autonomous inequality in tau = ln t; periodic data phi = 1 + 0.01 cos 60tau, \|E\| <= 0.0205, c' = 0.07 (>= 3 max\|E\|): min LHS = +4.84 (without the pump term -5.31); int psi^-2 dt = 0.1046 per log-period => complete, psi -> inf | VERIFIED /tmp/r2_630_c.py (reduction sympy residual 0; exact periodic linear solve); REPRODUCED by AuditK K22 (own finite differences: 4.838, -5.313, 0.0205; per-period integral exactly 0.10474) |
| asymptotically Moebius ends with K_+ = inf under literal A_small, NEC, A_complete | **OPEN** (no member, no proof). Template forced by LOG: bowls whose descending null rays are reflected by positive null focusing of size >= nu psi/(2 ln psi), ascending rays bent concave by the pump (b < 0: O(c') real-eigenvalue pump, line-level feasible by the row above; b > 0: type IV out-of-plane) |

## 1. Theorem LOG
1.1 Kernel (Lean, root LogBowl.log_bowl): f, f', f'' : R -> R with HasDerivAt f f', HasDerivAt f' f'' everywhere, m <= f, 0 < m, 0 <= kappa,
f'' f <= kappa on t >= 0, f'(0) <= 0 => **f'(0)^2 <= 2 kappa ln(f(0)/m)**. Proof: E = f'^2 - 2 kappa ln f has E' = (2f'/f)(f''f - kappa) >= 0 while
f' <= 0. If the claim fails, delta := f'(0)^2 - 2 kappa ln(f(0)/m) > 0 and f'(0) < 0. f' stays negative on [0, inf): otherwise at the first zero-crossing
time t1 (inf of a closed set; IVT for t1 > 0) monotonicity of E on [0, t1] gives f'(t1)^2 >= delta > 0 against f'(t1) >= 0 being the first non-negative value.
So E is monotone on [0, inf), f'^2 >= f'(0)^2 - 2 kappa ln(f(0)/f) >= delta, f' <= -sqrt(delta), f(t) <= f(0) - sqrt(delta) t < 0 for large t: contradiction.
Sharp: f''f = kappa gives equality (1-D energy conservation; numerics /tmp/r2_630_b.py: 4.000000 = 4).
1.2 Bridge (hand). f(t) = psi(x + t k): f'' = psi_kk = eta(Pk,k)/(2 psi) (exact, VERIFIED). Replace k by -k if psi_k(x) > 0 (still null, same norm, same
eta(Pk,k)); then f'(0) = -|psi_k(x)| <= 0, f'' f = eta(Pk,k)/2 <= max(K_+,0)|k|_E^2/2 =: kappa >= 0, f >= m. Kernel: psi_k(x)^2 <= max(K_+,0)|k|_E^2 ln(psi(x)/m)
(K_+ < 0 is impossible for non-constant psi; read K_+ as max(K_+, 0) throughout, AuditK K22).
4-D sanity (VERIFIED /tmp/r2_630_b.py): three periodic members (grid sup/min, 14^4 points, 600 null directions): max psi_k^2/(K_+|k|^2 ln(psi/m)) =
0.148, 0.353, 0.739 <= 1; control with the factor 2 of eta(Pk,k) = 2 psi psi_kk dropped: 1.478 > 1 (the test can see a violation).
1.3 Corollary LOG-1. Spatial gradient direction w (unit, grad psi = |grad psi| w): k = (1, w) and k = (-1, w) are null, |k|_E^2 = 2, with
psi_k = psi_0 + |grad psi| and -psi_0 + |grad psi|; so (|psi_0| + |grad psi|)^2 <= 2K_+ ln(psi/m), which bounds |dpsi|_E^2 and |N| = |-psi_0^2 + |grad psi|^2|.
ln(s)/s <= 1/e gives |n| <= 2K_+/(e m).
1.4 Corollary LOG-2. psi proper: psi(y) -> inf as |y| -> inf, so |n(y)| <= 2K_+ ln(psi(y)/m)/psi(y) -> 0: hypothesis of GB_prop (iii) (inf psi > 0, n -> 0 at
chart infinity), which gives |N| <= Lam_1 (real eigenvalues only). Contrapositive and local form give the K_+ = inf statement. Picture: at a bowl point
psi ~ (n/4) sigma_z, the null rays running toward the light cone of the Moebius centre z lose psi linearly; under bounded focusing psi'' <= kappa/psi
the descent cannot stop above psi(x) e^{-psi_k^2/(2 kappa)} (energy f'^2/2 - kappa ln f non-decreasing), which is far below inf psi once psi(x) >> kappa/nu.
1.5 Corollary LOG-3. |R| = |tr P| <= 4K; H = (P - (R/6 - N) Id)/(2 psi), |N| <= 2K ln(M/m) (LOG-1) gives the Hessian bound; |D psi| by LOG-1. These are
exactly the hypotheses of Gen's Theorem BG and of GB_bg, so R1_bg applies.

## 2. What LOG does not do
- No bound in terms of real eigenvalues: K_+ includes boost-hidden null dust, type III and type IV components. LOG-2 turns that into the c-small bound
  only through GB_prop (iii). For non-proper members with sup psi = inf (psi bounded along some escaping sequences) n need not tend to 0: OPEN.
- U2 (inf psi = 0): vacuous. U2 already has GB_prop (i).
- The flux part of Theorem I / BG at infinity for psi -> inf (Gen's area) is untouched: LOG-2 settles only the gradient part of piece (c) of small18 10.0.

## 3. Remaining template (exact consequences of LOG + Theorem N + Lemma P)
A complete U1 member with nu > 0 under literal A_small and NEC must (i) carry positive null focusing >= nu psi/(2 ln(psi/m)) on the descending null rays of
every bowl point (null dust f L L^flat with f >= 0, L an eigenvector of the remaining part of P' with eigenvalue lam_L, is NEC-compatible: |P'k|^2
changes only by 2 f eta(L,k)^2 lam_L = O(c) f, Lemma P); (ii) bend every
ascending null ray from linear growth to int psi^-2 = inf, i.e. eta(Pk,k) < 0 on average there. For b < 0, (ii) is possible at line level (sec. 0, last
VERIFIED row; same O(c')-synchronised real-eigenvalue pump as small16 4(ii), now on a log-periodic scale around sqrt t growth). Neither (i) with (ii) in 4D
nor an obstruction is known.
Consistency: U1 example psi = (1 + |x|^2)^{1/4}: P = O(1/r), K_+ < inf, n = O(r^{-3/2}) -> 0. U3 example psi = 1 + eps f(L.x) with growing frequency:
|D psi| unbounded, so K_+ = inf by LOG-1 (indeed psi_kk = eps f'' (L.k)^2, f'' of both signs and unbounded).

## 4. Lessons
- The descending side of a bowl is the useful one: positivity of psi (inf psi > 0) does the work that completeness was expected to do.
- After LOG the gradient question for inf psi > 0 is a question about unbounded positive null focusing, which NEC does not limit (it is a lower bound on
  E_kk). A proof for Moebius ends must therefore use the ascending rays (completeness) together with the cost of concave bending (pump), or a 4D
  incompatibility between (i) and (ii); the line level alone is exhausted for b < 0.

## 5. Lean record (`anec-small-logbowl`, root LogBowl.log_bowl)
Challenge /tmp/r2_630_chal.lean sha256 f78420e784b95ebb9f5808aeb2d6f7d93369d08fa42acc343d9a0521e8d3cdf5, **AuditK SOUND** (K21), locked; proof
/tmp/r2_630_proof.lean (sha256 397c3641...) proof_submit_lemma accepted (propext, Classical.choice, Quot.sound); **proof_verify plain id 306 ACCEPTED,
exit_code 0**. **AuditK K22: final source PASS, bridge sec. 1.2-1.5 and 3 PASS (hand)**; **paranoid id 308 ACCEPTED exit 0 (6 kernels): TERMINAL** (K23). Certifies the 1-D lemma 1.1 only. NOT certified:
the bridge identity (sympy, own code; small16 Theorem N's companion identity, two parties), the 4-D corollaries (hand), GB_prop (iii) and R1_bg (audited
hand results of small18), the line-level numerics.
Scripts: /tmp/r2_630_a.py (identity), _b.py (LOG sanity + sharpness), _c.py (log-periodic line data).

## 6. Task #673 (SMALL-KINF): K_+ = inf members; scope changed by Main to (B) proper U1 with bounded P
### 6.0 Verdict
| statement | level |
|---|---|
| KINF violator side (reduction, no member built): (1) near-null ripples are boosted FRW, whose pump is the smooth coefficient 4bN psi'' (FRW: \|P'k\|^2 = 2 psi psi'' (2N)), not a sign-synchronised \|psi''\| pump, so FRW-type local data inherit the FRW flux rigidity; (2) n-wave superpositions psi = sum f_i(L_i.x) (R = -12N exactly, e = 4aN, P' = sum 2 psi f_i'' L_i L_i^flat + N Id): along k = L_1^sharp the concave parts of the other waves must be paid by psi e'' with a coefficient of FIXED sign on each L_1-line (f_1' constant there), giving at leading order 2g >= C g' (g = f_j''), i.e. concavity only on half-lines with exponentially decaying curvature; overlapping convex/concave waves are type IV (unconstrained by A_small) and pump for b > 0 only off-plane, while the in-plane lines are exactly these L_i-lines (Boost F2); (3) at a fixed member, rescaling x -> x/l sends the GR term of Theorem N to l^-2 and the anomaly terms to l^-4, so a violator needs curvature at the anomaly scale persisting out to infinity (Gen 9.7 row 4) | hand (leading-order algebra; not audited) |
| **Proposition U1_gamma^P (curvature version of Gen's U1_gamma)**: 0 < m <= psi <= C(1+r)^gamma with **gamma < 1/7**, psi -> inf at chart infinity, P bounded in chart norm (NO hypotheses on D psi, D^2 psi), NEC, literal A_small(c), c < 3/(41 + 9\|b\|/\|a\|) => flat, every (a,b) | hand: Gen's proof (smallgen 10.1) with LOG-1/LOG-2 replacing its derivative hypotheses (6.1) |
| Main's (B) target: proper U1 with bounded P and growth 1/7 <= gamma <= 1/2 | **OPEN, not moved by LOG**. Gen's obstruction is driven by the SIZE of psi (gauge flux int (d_k^2 chi) psi^4/2 against tube cross-sections that must be wider than psi), not by derivative bounds; Gen already assumed |D psi| <= C r^{gamma-1}, |D^2 psi| <= C r^{gamma-2}, which are STRONGER than what LOG gives (|D psi|^2 <= 2K ln(psi/m), |D^2 psi| = O(K ln(psi)/psi)). Exact accounting 6.2 |
### 6.1 Proof of U1_gamma^P (hand; differences from smallgen 10.1 only)
Gradient: LOG-2 (psi proper, K_+ <= \|P\| < inf) gives n -> 0 at chart infinity, so GB_prop (iii) gives \|N\| <= Lam_1 and sup K < 0 for c < 3/(41 + 9\|b\|/\|a\|);
e, R, N, kappa_c = 6e - 4b(R/6 + N) are bounded. Gen's step (a) used \|D psi\| <= C L^{gamma-1} on the lateral shell; LOG-1 gives \|grad psi\| <= (2K ln(psi/m))^{1/2}
<= C (ln L)^{1/2}, so the coefficient psi \|grad psi\|/L is <= C L^{beta gamma - 1}(ln L)^{1/2}, still L^{-delta} for beta gamma < 1. The box chi coefficient psi^2/L^2,
the gauge term (b), the curvature end term (c) and the a-priori polynomial bound on A(L) (psi^2 psi_k^2 <= C L^{2 beta gamma} ln L on the tube) are unchanged.
The iteration closes for beta in (3/(1 - 4gamma), 1/gamma), non-empty iff gamma < 1/7.
### 6.2 Why bounded P does not move gamma = 1/7 (exact accounting)
Write T := sup of psi on the part of the cut-off where it varies. (i) The transverse b-flux, after the V rewrite, is 2b int (box chi) psi^2 (psi^2 psi_k^2) +
20b int psi eta(grad chi, grad psi)(psi^2 psi_k^2): the coefficient psi^2 \|box chi\| ~ T^2/rho^2 forces a cross-section rho >> T (in g-units: a tube of g-width
>> sqrt\|b\|). Derivative bounds only affect the second, smaller coefficient. A psi-adapted width rho = Lam psi (possible with LOG: the new terms are
O(K ln psi/Lam)) changes nothing below. (ii) The d_k-terms: with B_k = d_k f + psi^3 psi_k kappa_c, f = psi^4(1/2 - e), the tube end contributes
int (d_k^2 chi) f ~ rho^3 T^4/S, and (Cauchy-Schwarz) the kappa_c part the same source. With rho >> T ~ S^gamma this is >> S^{7 gamma - 1}. Infinite tubes (no
sigma cut-off) need the end flux rho^3 psi^3 psi_k ~ S^{7 gamma - 1} -> 0: the same exponent. (iii) Signs cannot be used: the gauge term is
int chi d_k^2 f and f > 0 grows at both ends of each line, so every admissible zeta has zeta'' > 0 where f is large; a transverse profile with
b box_perp chi <= 0 everywhere is impossible (2-D Liouville for subharmonic functions). (iv) Line level is no help: with bounded P the b > 0 pump
(b/psi)\|P'k\|^2 is O(K^2/psi), which decays slower than the concavity psi'' ~ -psi sigma^-2 that completeness needs, and the b < 0 pump admits the
log-periodic data of sec. 0. So the window 1/7 <= gamma <= 1/2 needs either a weight other than psi^3 (unique for Theorem I, smallgen 1(C)) or a
genuinely different global identity; bounded P supplies the gradient (LOG-2) but not the flux.
### 6.3 Status / handover
Delivered: the KINF reduction (6.0 rows 1), U1_gamma^P, the exact reason (B) is not closed by LOG. **AuditK K24: sec. 6 PASS** (6.1 hand, with N bounded
by GB_prop (iii); 6.2 consistent; 6.0 row 1 algebra re-derived, the 2g >= Cg' constraint stays leading-order). Not attempted: a KINF
member built numerically (no ansatz survives (1)-(3) globally); the n-wave incompatibility as a theorem (leading-order only).
