# verify-firstorder.md — adversarial verification of firstorder.md (task #17, verifier Referee2)

## 0. Verdict
1. **Mathematics: PASS.** Identities I1–I3, the sign of the delay, Theorem 1 *under (F)*, Corollaries 1–2, the tangent-plane correction to the coordinator's sketch, and "no support point when Q > 0" all survive independent re-derivation and my own tests (a time-dependent two-velocity source, a non-axisymmetric negative-core source, an exact pp-wave). The author's scripts (a), (b) reproduce digit for digit. No false formula found.
2. **Application to Flanagan–Wald: NOT ESTABLISHED as written.** Hypothesis (F) (firstorder.md:22) is not supplied by FW and is false in two concrete senses: (i) in FW's own gauge `h_ab λ^a λ^b = 0` throughout M, so D ≡ 0 and (F) must fail whenever I⁽¹⁾ ≠ 0; (ii) its ∂²h clause fails in *every* gauge for a first-order solution carrying gravitational radiation along ±k (explicit regular vacuum wave packet, linearised Riemann ∝ 1/v, §4). For the retarded part Δh⁽¹⁾ of FW's example state (F) is unverified. So firstorder.md §0 items 1, 3 (last clause), 4 and its two closing lines are **INFERENCE conditional on a fall-off hypothesis that still has to be reformulated and proved**, not theorems.
3. **The conclusion itself looks robust.** Theorem 1's limit still holds numerically when (F) is violated by that wave packet (§4, F3), the audit shows the proof uses far less than (F) (§3), and in the exact pp-wave model of a collimated beam with a node the axis geodesic has ∫R_kk < 0, no conjugate point, and is chronal with zero approximation error (§5). I found nothing pointing the other way.
4. Overstatements to correct in firstorder.md: line 6 "no complete null line parallel to k exists" is proved only per differentiable family γ_ε → a fixed line (ε-threshold depends on (u0,x0,y); tilt O(ε)); line 7 "unsmeared S2 holds at first order" inherits (F) and the non-perturbative caveat of statement.md §8; line 39 "c = 8GQ" needs local regularity of E (any c < 8GQ suffices).

Status **done**: every checkable claim passed; the one item that does not hold is (F) for FW's solutions (firstorder.md:22, 47), which the author had already tagged unverified.

## 1. Claim-by-claim status
| claim (firstorder.md) | status | evidence |
|---|---|---|
| I1 `R⁽¹⁾_vv = −½∇²_⊥h_vv + ∂_vW` (l.16) | VERIFIED, unconditional | §2 item 2 (Cartesian, general h); author's (a) rerun |
| I2 gauge: δR⁽¹⁾ = 0, δh_vv = 2∂_vξ_v (l.17) | VERIFIED, unconditional | §2 item 3 |
| I3 `∇²_⊥D = −16πG E`, `D = −8G E∗ln + H` (l.18) | VERIFIED on static Plummer and on moving lumps (u-dependent) | §2 item 4; §3 checks 0a–0c |
| delay sign, Δu = ½εD, far rays earlier for M > 0 (l.19) | VERIFIED, unconditional | §2 item 4 |
| Theorem 1 (l.24–36) | VERIFIED **under (F)**: audit + ε-scaling of exact geodesics | §3 |
| Corollary 1, Corollary 2 (l.38–39) | follow from Theorem 1 (so **under (F)**) + elementary convexity; grids confirm | §5 |
| tangent-plane, not global-minimum (l.8) | VERIFIED (exact pp-wave row where the smaller-delay rival loses) | §5 |
| FW citations (5.5), (6.28), (6.29)–(6.35), (6.37), (6.42)–(6.50), (E7); PSW (III.2.15)–(III.2.18) and Sec. I; Gao–Wald Thm 1 + fn 1; VBL (1)–(10) | quotes match the fetched texts | pdftotext of gr-qc/9602052v2, 9301015, 0007021, 9908023 |
| Q = ∫I_F d²x ≥ 0, K̃(0) = 1, tail of Ī ∝ −\|x\|⁻⁴ (l.44, 47) | VERIFIED (FW (6.31), (6.37); tail: `d/ds ∫k^s J0 = 4/r⁴` at s = 3) | §4 F4 |
| H = const for finite-energy incoming radiation (l.47) | VERIFIED for one explicit wave packet only | §4 F2 |
| (F) holds for FW's retarded solutions (l.47, INFERENCE) | **NOT VERIFIED; false in FW's gauge and for incoming radiation along k** | §4 |
| "FW geodesic is chronal", "S2 first order holds" (l.4, 7, 142–143) | INFERENCE, conditional on a repaired (F) | §4, §6 |
| §6 numbers | reproduced exactly | rerun of (a), (b) |

## 2. Independent derivation of the identities (sympy, Cartesian (t,x,y,z), k = (∂_t+∂_z)/√2, n = (∂_t−∂_z)/√2)
Command: `mcp__proof_finder_proof_finder_math_python @/tmp/v17_c.py --timeout-seconds 120` (and `v17_g.py`). The first-order Ricci formula was checked against Christoffels for generic h and against the ε-derivative of the *exact* Ricci tensor of η + ε·diag(A,B,C,F) with generic functions. Output:
```
1a. generic h: Christoffel-based R1 == closed formula: True
1b. exact Ricci of eta+eps*diag(A,B,C,F), d/d eps at 0, == closed formula: True
2. R1_kk + Lap_perp(h_kk)/2 - (k.d)W == 0: True   [Lorenz gauge: W = (n.d)h_kk = d_u h_vv]
3. delta R1 == 0: True ; delta h_kk - 2 (k.d)(xi.k) == 0: True
4. R1_tt - 4 pi G rho == 0: True ; R1_kk - 8 pi G T_kk == 0 (T_kk=rho/2): True
   d(dt/dz)/de at e=0 = 2*G*M/sqrt(a**2 + x**2 + y**2 + z**2) (>0 for M>0: a positive mass DELAYS)
   dD/db = -4*sqrt(2)*G*M*b/(a**2 + b**2) (<0: far rays arrive earlier);  int R1_kk dv + Lap_perp(D)/2 = 0
   Q = int E d2x = sqrt(2)*M/2 (= M/sqrt2 = -P.k);  b dD/db + 8 G Q at infinity: 0
5. h_kk + 2 (k.d) xi_k = 0 ; d/db[xi_k(+L)-xi_k(-L)] as L->oo = 2*sqrt(2)*G*M*b/(a**2 + b**2)
(v17_g) R1_vAvB + d_A d_B h_vv/2 - d_v[(d_A h_vB + d_B h_vA - d_v h_AB)/2] == 0: True ; R1_vv - sum_A R1_vAvA == 0: True ; gauge invariance of R1_vAvB: True
```
Here W = (n·∂)h_kk + k^b∂^c h_cb − ½(k·∂)h, equal to the author's W. Two consequences the file does not state:
- Item 5: with ξ_k = −½∫h_kk dv (light-cone-type gauge) h_kk ≡ 0, so **D and its x-differences are gauge artefacts unless a fall-off condition is imposed**; I2's proviso is essential, not cosmetic.
- v17_g: `Hess_⊥ D(u0,x)_AB = −2 ∫ R⁽¹⁾_vAvB dv` up to a boundary term. D modulo affine functions (all the tangent-plane criterion uses) is therefore the potential of the integrated tidal tensor, a gauge-invariant object. INFERENCE: Theorem 1 should be restated with this definition; its hypothesis then concerns curvature, not h.

## 3. Theorem 1: audit and numerical attack
Audit of the steps the author "named and bounded" (all hold under (F)):
- Bootstrap behind `|x_γ′| = O(ε)` (l.31, 36): exact geodesic equation in the parameter v is `X″ = −(Γ^a_bc − X′^aΓ^v_bc)X′^bX′^c`, |Γ| ≤ Cε‖∂h‖. While |x′|,|u′| ≤ 1 and |u−u0| ≤ 1: |x″| ≤ C₁ε/(1+|v|)², so |x′| ≤ |x′(0)| + 2C₁ε; null condition gives |u′| ≤ C₂(ε/(1+|v|) + ε²), so |u−u0| ≤ O(ε ln(1/ε)) on |v| ≤ L_ε. The bootstrap closes for small ε. TRUE.
- Step 1 (r₁), step 3 (integration by parts, boundary terms vanish since φ(±1) = 0), step 4 (`∫|b|²φ′²/L² dv = 4|b|²/L`), step 5 (drift O(ε|v|) against ‖∂³h‖ ≤ C/(1+|v|)^{5/2}), step 6 (`4|b|²/L_ε = εΔ/2`): re-derived, correct. The final "raise w′" step needs an intermediate-value argument in the amount added (the right side depends on w through ε∂_u h); routine.
- What the proof actually uses: sharp decay only of transverse derivatives of **h_vv** (∂_⊥h_vv, ∂²_⊥h_vv, (1+|v|)∂³_⊥h_vv, ln|v|·∂_u∂²_⊥h_vv integrable in v), only for x in a compact set (the drift of γ_ε is bounded by 8C|b|²/Δ); for all other components `ε²∫_{|v|<L_ε}(‖h‖+‖∂h‖)dv = o(ε)` suffices. (F) is much stronger than needed (INFERENCE).

Numerical attack (`@/tmp/v17_d.py`). Metric treated as exact: `g = η + ε Σ_i 2m_i(η + 2U_iU_i)/√(a_i² + Δ·Δ + (U_i·Δ)²)`, two Plummer lumps in uniform motion with **different** velocities (no rest frame; all ten components non-zero, u-dependent; satisfies (F)): m₁ = 1, a₁ = 1, β₁ = (0.3, 0, −0.4); m₂ = −0.12 (negative core), a₂ = 0.1, β₂ = (−0.2, 0.25, 0.3); both through the origin. Closed form found and checked: `D(u0,x) = −4 Σ Q_i ln(|x − x_ci(u0)|² + a_i²)`, Q_i = m_iU_i^u, x_ci(u0) = U_i^⊥u0/U_i^u. Exact null geodesic (x″ from exact Christoffels, u′ from the exact null condition, RK4 in v, sinh grid, relative step 0.4 %), rival curve exactly as in the proof (three segments, kinks on grid nodes), w from the exact null condition.
```
Q_i = [1.1431, -0.0661] Q_tot = 1.07700
0a. D(xb)-D(xa) at u0=0.7: quadrature of h_vv difference -4.56792 ; closed form -4.56792
0b. E(u0,xa) = int T_vv dv: quadrature 0.287085 ; closed form 0.287085
0c. Lap_perp D at xa from quadrature of h_vv: -14.4300 ; -16 pi E(quadrature of T_vv) = -14.4305
A: u0=0, x0=(0,0) [local min of D, E=-1.7401, int R1_vv dv=-43.734], y=(2.5,0)      (2w-4b^2/L)/eps -> -Delta=-7.35536
   eps=1e-02: -7.42379  3e-03: -7.37638  1e-03: -7.36241  3e-04: -7.35748  1e-04: -7.35607  3e-05: -7.35557
B: u0=0.7, x0=(0.4,-0.3) [grad D != 0, E=+0.2871], y=(-1.2,1.0)                       -> -Delta=-10.17763
   eps=1e-02: -10.29425  3e-03: -10.21258  1e-03: -10.18928  3e-04: -10.18112  1e-04: -10.17879  3e-05: -10.17798
C: u0=0, x0=(0,0), y=(0.08,0.05) [inside the convex core, Delta<0: rival must lose]   -> -Delta=+0.12779
   eps=1e-02: +0.13384  3e-03: +0.12954  1e-03: +0.12837  3e-04: +0.12797  1e-04: +0.12785  3e-05: +0.12781
step-halving (case A): eps=1e-03: -3.6847296 vs -3.6847296 ; eps=3e-05: -3.6778931 vs -3.6778931   [2w/eps]
```
In A and B 2w(L_ε)/ε → −Δ/2 < 0 (rival arrives earlier: chronal); in C it stays positive, as the criterion predicts. In all 18 runs |deviation from −Δ| ≤ 2.6·ε ln(1/ε), with the ratio decreasing in ε: inside the theorem's stated O(ε² ln(1/ε)) error for 2w. The transverse drift at v = L_ε converges to (−7.38, 2.50) in case A, i.e. bounded as the proof assumes. (Three defects of my own script were fixed before these runs: a wrong closed form for D, caught by check 0a; rival kinks off the grid nodes and an unconstrained u′ drifting off the null cone, both caught by step-halving.)

## 4. Is (F) satisfied by FW's first-order solutions? No, not as stated
- THEOREM FW Sec. VI B (text before eq. (6.17)): "we shall not need to solve (4.20) for the metric perturbation h⁽¹⁾_ab; it will be sufficient to work directly with the linearized Einstein tensor." FW Sec. III E (at eq. (3.48)): h⁽¹⁾ = h⁽¹⁾,in (homogeneous, data at J⁻) + Δh⁽¹⁾ (retarded, source (3.44)). FW App. C controls only the Fourier transform of the source (L², continuous off the light cone). **FW give no position-space decay of h⁽¹⁾**; there is nothing in Sec. VI to cite for (F).
- THEOREM FW Sec. V C (after eq. (5.19)): in FW's gauge "h⁽¹⁾_ab vanishes along the geodesic γ, and h⁽¹⁾_ab λ^a λ^b = 0 throughout M". Then D ≡ 0 and by I1 `I⁽¹⁾ = [W]` is a pure boundary term, so ∂h does not decay: **(F) is false in FW's gauge for every state with I⁽¹⁾ ≠ 0**, the violating example included. Theorem 1 must be applied in another gauge, which firstorder.md §1 does not say.
- VERIFIED (`@/tmp/v17_f.py`): a regular finite-energy vacuum solution, Lorenz gauge, `h̄_xx = ψ_zz, h̄_zz = ψ_xx, h̄_xz = −ψ_xz`, ψ = 3[f(t−r) − f(t+r)]/r, f Gaussian of width 1.5 (on-shell plane-wave check `R1/psi == 0: True`; along z it is the TT '+' mode). Along ℓ(u0 = 0.7, x0):
```
   v     | v*h_xx  | v*d_u h_xx | v^2*d_u h_xx [(F): bounded] | v*R1_txtx | v^2.5*R1_txtx [(F): bounded; gauge invariant]
 +1e+03 | -0.4317 | +1.2078    | +1.208e+03                  | -0.09855  | -3.116e+03
 +1e+05 | -0.4281 | +1.2100    | +1.210e+05                  | -0.09714  | -3.072e+06
 -1e+05 | -0.4280 | +1.2100    | -1.210e+05                  | -0.09711  | +3.071e+06
F2. wave packet: D_gw(x0)=-0.00001 D_gw(y)=-0.00001 gradD_gw(x0)=[-0. -0.] -> Delta_gw=-0.00000 ; lumps Delta=+10.17763
F3. lumps only     : dev = (2w-4b^2/L)/eps + Delta = -0.11662 (eps=1e-2)  -0.01165 (1e-3)  -0.00116 (1e-4)
F3. lumps + wave   : dev                           = -0.12700 (eps=1e-2)  -0.01281 (1e-3)  -0.00128 (1e-4)
```
  ‖∂h‖ and the linearised Riemann tensor decay like 1/|v|, against (F)'s 1/v² and 1/|v|^{5/2}; since R⁽¹⁾_abcd is gauge invariant and linear in ∂²h, **no gauge rescues (F) for first-order data with incoming classical gravitational radiation along ±k**, which FW allow. Yet D is unchanged (F2: H = const holds for this packet) and Theorem 1's limit is unchanged (F3). The hypothesis is wrong; the conclusion is not.
- For Δh⁽¹⁾ of FW's example state (eqs. (6.46)–(6.50), one-particle packet h₁(β)ṽ(k_T), essentially a beam along ζ crossing γ head-on): OPEN. INFERENCE (not verified): the source is free-streaming, the null-plane integrals ∫T_ab dv d²x are u-independent, and T_ab decays rapidly along γ if h₁ vanishes fast at β → 0, so decay of the relevant h_vv derivatives on compact x-sets is plausible; uniformity in x ∈ ℝ² is doubtful (D itself grows like ln|x|), and harmonic-gauge logarithms are expected in ‖h‖.

## 5. "No null line when Q > 0": my profiles (`@/tmp/v17_e.py`)
Closed-form D with `Lap D + 16πE` ≤ 4e-6 and ∫E = Q checked numerically. Scan: x0 on a 61×61 grid over [−6,6]², rivals |y−x0| ∈ [1e-2,1e6] × 48 directions, Δ(x0,y) = D(x0) + ∇D(x0)·(y−x0) − D(y).
```
P1 two +0.5 lumps at (+-1.5,0), -0.15 core at 0 (non-axisymmetric), Q=0.850: min_x0 sup_y Delta = +88.66 ; support points: 0
   at x0=(0,0): E=-0.5137, D locally convex ; smallest |y| with Delta>0: 1.21
P2 ring with node (Q=1) and -0.02 centre (FW-like), Q=0.980: min_x0 sup_y Delta = +108.12 ; support points: 0
   at x0=(0,0): E=-0.0707, D locally convex ; smallest |y| with Delta>0: 0.38 (ring radius 1)
P1 sign-flipped (Q=-0.85): global minimiser x*=(-1.4539,0): sup_y Delta=-5.5e-04 (support point), E(x*)=-0.4367
ring Q=+1, core Q=-1 (Q=0): x*=(0,0): sup_y Delta=-4.4e-03 (support point), E(x*)=-3.5368
```
Q > 0: no support point anywhere, including the negative-energy local minima. Q ≤ 0: support points exist and have E ≤ 0, as Corollary 1 and firstorder.md §4 state.
Exact time-dependent model (no linearisation): pp-wave `ds² = −2du dv + dx² + ε q(v) D(x) dv²`, Gaussian pulse q, exact `R_vv = 8πε q E`; a pulse of null matter crossing the ray head-on. Null geodesics: `x″ = ½ε q ∇D`, `u′ = ½|x′|² + ½ε q D`; arrival time is an action, so a geodesic segment is achronal iff it minimises the action.
```
P2, axis geodesic x=0: int R_vv dv = -1.7778*eps < 0 ; D(b) changes sign at b*=0.340
   eps=1e-02 L=1e+02  [u_rival-u_axis]/eps  b=0.3: +1.869e-01  b=0.6: +5.587e-01  b=1.0: +1.213e+00  b=2.0: +5.254e+00  b=4.0: +2.665e+01
   eps=1e-02 L=1e+04  [u_rival-u_axis]/eps  b=0.3: +8.673e-03  b=0.6: -1.541e-01  b=1.0: -7.665e-01  b=2.0: -2.666e+00  b=4.0: -5.028e+00
   eps=1e-04 L=1e+06  [u_rival-u_axis]/eps  b=0.3: +8.673e-03  b=0.6: -1.541e-01  b=1.0: -7.665e-01  b=2.0: -2.666e+00  b=4.0: -5.028e+00
   prediction 2b^2/(eps L)+D(b)/2 (eps L=100):  b=0.3: +8.673e-03  b=0.6: -1.541e-01  b=1.0: -7.665e-01  b=2.0: -2.666e+00  b=4.0: -5.028e+00
   Jacobi field on the axis (Hess D(0)=1.778 Id): eps=1e-02: xi'(50)=1.4466 ; eps=1: xi'(50)=71.41 ; xi never returns to 0 (no conjugate point)
P1, geodesic entering at x0=(0.5,0.4), gradD(x0)=(2.062,-0.447):       2w(L_eps)/eps, theorem -> exact at eps=1e-2, 1e-3, 1e-4
   y=(0.1,0.1)  Delta=+0.2051  D(y)-D(x0)=-0.8958 : -0.10255 -> -0.10767 -0.10308 -0.10260
   y=(3.0,0.4)  Delta=+7.6538  D(y)-D(x0)=-2.4996 : -3.82689 -> -3.88518 -3.83274 -3.82747
   y=(-3,-2)    Delta=-1.7739  D(y)-D(x0)=-4.3700 : +2.66090 -> +2.66231 +2.66110 +2.66092
```
- The axis geodesic through the node is complete, has negative ∫R_kk, is locally fastest and free of conjugate points, and is still beaten by every rival passing outside b* once εL ≳ 4b²/|D(b)|. This is firstorder.md's mechanism with no error term, for any ε.
- Last row: the rival through y = (−3,−2) has a much smaller delay than x0 yet loses, because Δ < 0. "Smaller delay elsewhere" is neither necessary nor sufficient; the tangent-plane condition is the right one (firstorder.md §0 item 5 confirmed on a case of the opposite kind to the author's).
- INFERENCE: for an impulsive pulse q → δ the action comparison is exact and gives "achronal ⇔ x0 is a tangent-plane support point of D", so in this model the criterion is also sufficient. Whether the collimated pp-wave (with E = K∗I_F) is the right limit of FW's reduced-order solution is not checked.

## 6. Exact remaining gap and the fix it needs
1. Replace (F) by a hypothesis that (a) is local in x, (b) constrains sharply only h_vv's transverse derivatives, or better the curvature integral `Hess D = −2∫R⁽¹⁾_vAvB dv` (§2), (c) tolerates 1/|v| radiative tails and harmonic-gauge logarithms in the other components; rewrite the error budget of steps 1–5 for it. §3 says which bounds are used; §4 F3 is numerical evidence that the result survives.
2. Prove that hypothesis for the Lorenz-gauge retarded solution of FW's reduced-order equation for the example state (6.46)–(6.50), including the K-kernel part with its −|x|⁻⁴ tail. Until then "FW's violating geodesic is chronal" is INFERENCE.
3. State Theorem 1's scope honestly: one differentiable family at a time, tilt O(ε), metric exactly η + εh + ε²j with j under the same hypothesis; ε-threshold not uniform in (u0, x0). "No null line parallel to k in g_ε" needs a uniformity argument that is not in the file.
4. Unaffected: second order (pure states) is still undecided, as firstorder.md §5 says.

## 7. Commands
All through `mcp__proof_finder_proof_finder_math_python @/tmp/v17_X.py --timeout-seconds 120`, scripts deleted afterwards: a, b = author's §8 scripts verbatim (outputs identical to firstorder.md:92–94, 129–138); c, g = sympy identities (§2); d = time-dependent exact-geodesic test (§3, 28 s); e = profile scans and exact pp-wave (§5, 30 s); f = radiating wave packet, (F) violation, H = const, Theorem-1 limit with (F) violated, K-tail (§4, 25 s). Sources: `curl https://arxiv.org/pdf/<id>` + pdftotext for gr-qc/9602052v2, gr-qc/9301015, gr-qc/0007021, gr-qc/9908023.
