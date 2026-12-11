# verify-frw.md — Referee report on frw.md (task #8)

## 0. Verdict
1. **frw.md passes.** Its ODE, kinematic lemma, and every number I re-ran reproduce with an independent derivation and an independent integrator (different state variables), to the digits quoted. Counterexamples A, A′, B and the open family B⁻ are confirmed as numerical solutions; no failing line found.
2. **One exclusion in frw.md is broken, one survives, and one verdict line is superseded** (§4):
   - "k=+1, δ>0: none found" is true only in vacuum. With thermal radiation, closed bounces at large radius have L < π and F < 0 (e.g. δ=1, a(0)=10: L − π = −2.716, F = −0.2376). Same sign of δ as A/A′, so the overall verdict does not move.
   - "k=+1, δ<−1/4: none" survives two families the author did not run (non-time-symmetric data, radiation): 49 complete solutions, all with L > π and F > 0.
   - **New family K (Referee-found; needs an independent re-check):** k=−1, δ < −1, vacuum. An open set of bounces that are Milne-like (ȧ → ±1, R → 0) at both ends: null-complete, every null geodesic achronal, curvature bounded, flat space stable, no fine-tuning, F < 0. frw.md listed k=−1 as not covered. Its closing line "none found for δ ≤ −1/4" must read "none found for −1 ≤ δ ≤ −1/4".
3. **Status of existence, per example:** A — proved (unstable manifold of a hyperbolic saddle plus a Lyapunov function); the cosh solution of verify-proof.md — exact; A′, B⁻, K — open sets ending on attractors, numerical; B — one-parameter shooting, numerical. For S1 in the stable sign B is not needed: B⁻ (−1/4 < δ ≤ −1/9, curvature unbounded) and K (δ < −1, curvature bounded) are open sets.
4. Check (ii) (Hadamard) was **not** verified here; it is INFERENCE in frw.md and is the subject of tasks #24/#25. I add one supporting computation: the tensor used reproduces the known Einstein-static Casimir energy (§1).
5. Observation for the synthesis (VERIFIED on 10 solutions, no proof): on every FRW counterexample the coefficient of R_kk in the null-null field equation, `F_eff = 1 − 2X − δR/3`, is ≤ 0 somewhere (§5). None of them is a counterexample to the reduced-order (perturbative) conjecture.

Tags: VERIFIED = `mcp__proof_finder_proof_finder_math_python`, run by the Referee this session (scripts /tmp/task8{a..h}.py + /tmp/frwlib.py, deleted; specified below) · PROVED · SOURCE = text re-fetched. Units as frw.md: 8πGβ_A = 1 (H_0 = 1), δ = α_A/β_A, X = H² + k/a², F = ∫R_kk dλ, L = ∫dt/a.

## 1. Independent derivation (sympy, from eq. (6) of arXiv:2110.01104 as fetched in task #9; metrics with χ-coordinates sin χ / sinh χ / χ, not frw.md's r-coordinate)
For k = +1, −1, 0 each line printed 0:
`R − 6(H′+2H²+k/a²) = 0 | E00 − 3(X − X² − δY) = 0 | H‴(trace eq) − formula = 0 | div T = [0,0,0,0] | R_kk + 2(H′ − k/a²)/a² = 0 | k·k = 0, geodesic = [0,0,0,0]`
with `Y = (HṘ + XR − R²/12)/3` and my evolution formula `H‴ = (R − 12(Ḣ+H²)X)/(6δ) − HṘ/2 − (4Ḣ² + 4HḦ − 2kḢ/a² + 4kH²/a²)`.
- `kin: R_kk a² − [2 d/dη(b b′) + 2(k b² − b′²)] = 0` (b = 1/a): frw.md §2 identity confirmed.
- `rip: τ⁴(H⁴ + δY)/q² = 6δq + 3δ + q²`: exponent q = 3|δ| + √(9δ² + 3|δ|), q ≥ 1 ⇔ δ ≤ −1/9. Confirmed.
- `Einstein static: rho = 3(α+β)/a0⁴`. With the point-splitting/zeta coefficients quoted from SOURCE HHR hep-th/0010232 eqs. (2.6), (2.8) this is 1/(480π²a⁴) for a conformal scalar, 17/(960π²a⁴) for a Dirac field, 11/(240π²a⁴) for Maxwell — the textbook Casimir energies of the Einstein universe (from memory, not fetched: INFERENCE). So eq. (6) with the point-splitting α is the stress tensor of the Einstein-static-conformal vacuum, and "no counterterm" means the point-splitting value.
- Achronality for k=+1 (PROVED): in ℝ×S³ two points of a null geodesic at conformal-time separation Δη ≤ π are at spatial distance exactly Δη, so no timelike curve joins them; hence achronal ⇔ L ≤ π. For k=0 and k=−1 the chart is conformal to an open subset of Minkowski (slab; interior of a light cone via t = e^η cosh χ, r = e^η sinh χ), so every null geodesic is achronal (verify-proof.md §1).
- Wirtinger step: b → 0 at both ends of an interval of length L ≤ π gives ∫b′² ≥ (π/L)²∫b² ≥ ∫b², so F ≤ 0. Correct.
- SOURCE checks: HHR eqs. (2.6), (2.8), "d can be adjusted to any desired value", "We shall therefore always take α < 0", "one can neglect graviton loops", "much smaller than the Planck mass because N is large"; Gao–Wald gr-qc/0007021 abstract; Parker–Simon gr-qc/9211002 abstract; Dappiaggi–Hack–Pinamonti 1009.5179 abstract — all as quoted. Simon PRD 45 not on arXiv, not checked.

## 2. Independent numerics
My integrator: Dormand–Prince 5(4), state (ln a, H, Ḣ, Ḧ) + (η, F, λ, W), evolution by the trace equation, 00-constraint monitored relative to max(H² + |k|/a², X², |δY|, c_r/a⁴). Tails added analytically (de Sitter: 1/(aH); rip: q = H²/Ḣ, η-tail q/((q+1)aH), F-tail −2H/((q−1)a)). frw.md uses (a, ȧ, R, Ṙ).

| item | frw.md | Referee | settings varied |
|---|---|---|---|
| A, δ=1: F | −0.8796302 | −0.8796302 | H_i = 1e-4 / 1e-5, tol 1e-11 / 1e-12; residual 3.9e-12 |
| A, δ=6/11: F | −1.1161121 | −1.1161121 | residual 2.9e-11 |
| A′ (1,0.02), (1,0.5), (4,0.1): I_V | 0.896935, 1.207065, 0.779415 | 0.896934940, 1.207065192, 0.779414522 | task #9 run, tol 1e-13, both time directions |
| B, δ=−0.2: a_c | 1.0747366576 | 1.07473665763 | 48 bisections, cut a = 1e7 |
| B: L − π, F | −0.3193371, −0.5756598 | −0.3193371, −0.5756598 | cut a = 1e2/1e3/1e4, tol 1e-12/1e-10; residual 1.2e-13; max R 12.1158 |
| B⁻, a(0) = a_c − 0.002 | q 1.5798, L−π −0.32548, F −0.61136 | q 1.580, −0.325477, −0.611361 | H_stop 60 / 400 |
| C, δ=−12/73 | 1.13762885, −0.545639, −0.907775 | 1.13762885290, −0.5456386, −0.9077751 | max R 12.3794 |
| C, δ=−0.24 | 1.01393483, −0.064427, −0.126285 | 1.01393483307, −0.0644269, −0.1262852 | |
| C, δ=−0.1 | 1.28529532, −0.970010, −1.365648 | 1.28529531920, −0.9700099, −1.3656484 | |

- A first bisection of mine gave a_c = 1.07460: I had classified "rip" by H > 40 with a cap at a = 1e6, which counts slow rips as non-rips. With the correct discriminator (H > 1 or H < 1 at a = 1e7) the value above results. Reported because it shows the critical orbit is sensitive to the classifier, not to the integrator.
- B⁻ across the family (δ=−0.2, time-symmetric, rip at both ends): a(0) = 1.0005, 1.005, 1.02, 1.04, 1.06, 1.0727: L − π = −0.0103, −0.0671, −0.1833, −0.2739, −0.3212, −0.3255; F = −0.0320, −0.2047, −0.5224, −0.6956, −0.7003, −0.6114; residual ≤ 1.1e-12; affine length at the stopping point grows as τ^{1−q} (1.55e4 → 4.92e4 when H_stop goes 60 → 400), so the geodesics are complete. Rip exponents at δ = −0.24, −12/73, −0.12, −0.1, −0.05: 1.833, 1.351, 1.060, 0.925, 0.565 (theory 1.8328, 1.3513, 1.0597, 0.9245, 0.5653).
- Openness of B⁻ in the full 2-parameter data (δ=−0.2): a(0)=1.04 with Ḧ(0) = 1e-3, −1e-2, 3e-2 still rips at both ends, L − π = −0.273859, −0.273133, −0.266232, F = −0.695580, −0.693223, −0.670953 (symmetric: −0.273866, −0.695604); likewise (1.02, 1e-2) and (1.06, 1e-2). Larger asymmetry (Ḧ(0) = 0.1 at a(0)=1.04; 0.2–2 at other radii, 7 cases) ends in a crunch or an unresolved oscillation on one side, so the complete set is open but not large.

## 3. Five checks (decisions.md §2)
| | (i) residual | (ii) Hadamard | (iii) complete + achronal | (iv) regime | (v) sign of A |
|---|---|---|---|---|---|
| A (k=0, δ>0) | ≤ 3.9e-11; existence PROVED: H = y², ÿ + 3y²ẏ = y(1−y⁴)/(4δ), E = ẏ²/2 − (y²/2 − y⁶/6)/(4δ), Ė = −3y²ẏ² (re-derived by hand) | not verified here (#24/#25) | yes: a → const in the past, e^t in the future; half-space of Minkowski | runaway of the flat-space tachyon | F = −2∫H²/a dt < 0, rigorous |
| A′ (k=0, δ>0, radiation) | ≤ 1e-13 (task #9); exact at δ=1/2 (cosh) | not verified here | yes (slab) | tachyonic sign | rigorous |
| B (k=+1, −1/4<δ<0) | 1.2e-13; critical orbit by shooting | not verified here | dS both ends; L − π = −0.3193371 at δ=−0.2 | flat space stable; curvature ≤ 12.12 H_0²; dS is a saddle (fine-tuned) | F ≤ 0 by Wirtinger since L < π; margin 0.32 ≫ error |
| B⁻ (same δ, δ ≤ −1/9) | ≤ 1.1e-12, open family | not verified here | rips at finite t but infinite affine length; L < π | curvature unbounded | F < 0 |
| K (k=−1, δ<−1) | ≤ 6e-10 (two codes) | not verified here | Milne both ends; conformal to a Minkowski light-cone interior | flat space stable; curvature bounded (§4) | F = −2∫(1/a² + H²)/a dt < 0, rigorous |
None passes (iv) in the reduced-order sense: all have curvature or oscillation frequency set by 1/(8πGβ) or 1/(8πG|α|).

## 4. Attempts to break the exclusions
- **k=+1, δ>0, with radiation (not in frw.md).** Bounce data H=0, Ḣ(0)=h1, c_r = δh1²a0⁴ + a0² − 1 − δ. Results (ends dS|dS, residual ≤ 2.2e-10): (δ, a0, h1) = (1, 10, 0.5): L − π = −2.71635, F = −0.237618; (1, 4, 0.5): −2.08831, −0.544445; (0.25, 10, 0.3): −2.74819, −0.301706; (6/11, 20, 0.2): −2.88952, −0.121956. Mechanism: for a0 ≫ 1 the curvature term is negligible and L ≈ (k=0 conformal span)/a0. The vacuum statement in frw.md (bounces need a0² ≤ 1 + δ, hence L > π) is not contradicted.
- **k=+1, δ<−1/4, non-symmetric data and radiation (not in frw.md).** Scan δ ∈ {−9/31, −0.3, −0.5, −1, −3} × a0 ∈ {0.4, 0.7, 0.9, 1.05, 1.4, 2} × c_r ∈ {0, 0.3, 1} × Ḧ(0) ∈ {0, ±0.5, ±3}, both time directions, tol 1e-8. Complete solutions (rip|rip): 0, 0, 1, 15, 33; min(L − π) = +0.118 (δ=−0.5), +0.0184 (δ=−1), +0.0015 (δ=−3); min F = +0.230, +0.031, +0.0025. Number with L < π: 0. The exclusion stands, numerically, with margins that shrink to 0 as a0 → 1.
- **k=−1 (not in frw.md) — family K.** At H=0 the constraint gives Ḣ(0)² = [1 − (a0² + 1 + c_r)/|δ|]/a0⁴ for δ<0, so vacuum bounces exist iff δ < −1, a0² ≤ |δ| − 1; for δ>0 always. Scan δ ∈ {−1.2, −1.5, −2, −3, −6} × a0/√(|δ|−1) ∈ {0.15, 0.4, 0.7, 0.9, 0.99} × Ḧ(0) ∈ {0, ±0.3, ±2}: 103 of 125 are Milne-like at both ends (25/25, 25/25, 21/25, 19/25, 13/25), the rest crunch on one side.

| δ | a0 | Ḧ(0) | F (cut a=100 / 400) | lemma 2W − 2[H/a] | residual | max R | F_eff range | ȧ at ends | R at ends |
|---|---|---|---|---|---|---|---|---|---|
| −2 | 0.7 | 0 | −18.376825 / −18.376778 | −18.376778 | 5.8e-10 | 7.438 | [−1.959, 1.643] | ∓0.992 | 6.7e-4 |
| −2 | 0.7 | 0.4 | −18.790830 / −18.790809 | −18.790809 | 7.1e-10 | 8.831 | [−2.610, 1.616] | −1.029 / 0.929 | 2e-4 |
| −1.5 | 0.3 | 0 | −173.031510 / −173.031507 | −173.031507 | 6.8e-11 | 49.92 | [−12.64, 7.32] | ∓1.007 | 3.7e-5 |
| −6 | 1.5 | 0 | −2.858086 / −2.858131 | −2.858131 | 5.0e-10 | 0.900 | [−0.430, 1.334] | ∓1.027 | 4.3e-4 |
| −30 | 3.0 | 0 | −0.642251 / −0.642190 | −0.642190 | 1.7e-10 | 0.122 | [−0.096, 1.189] | ∓0.934 | 8.8e-5 |

  Cross-implementation: frw.md's own `rk45`/`run` (copied verbatim, k = −1, tol 1e-12, cut a = 400) gives F = −18.376778, −2.858131, −0.642190 with residual ≤ 9.6e-12. Affine length 8.0e4 at the cut and growing like t². ȧ oscillates about 1 with slowly decaying amplitude (scalaron oscillation in a Milne background); R_end → 0.
  Reading: max R ≈ 4–5 × H_0²/|δ| = (4–5)/(8πG|α_A|) for |δ| ≫ 1, so the curvature is sub-Planckian for a large R² coefficient at any N; in that limit K is a solution of classical R + R²/(6M²) gravity. Not checked: Hadamard property (the state is the conformal image of the Minkowski vacuum on the cone interior; INFERENCE); behaviour for −1 ≤ δ < 0 with a state of negative radiation density (the static-hyperbolic vacuum) — not attempted, OPEN.
  k=−1 with δ>0: dS|dS bounces, F = −5.867542 (δ=1, a0=1), −2.145702 (δ=0.25, a0=2); nothing new for that sign.
- **k=0, δ<0** (frw.md: none). I re-derived the argument rather than scanned: with ρ_r ≥ 0, H cannot vanish; a complete future end needs H > 0 eventually and a complete past end needs H < 0 eventually, or a past limit H → 0⁺ with a → const, which the Lyapunov function excludes. The exclusion stands as INFERENCE; no counter-family found.

## 5. Effective coupling on the counterexamples (VERIFIED; interpretation INFERENCE)
frw.md's kk-equation `R_kk(1 − 2X − δR/3) = −(δ/3)d²R/dλ²` (their sympy line; not re-derived by me). Range of F_eff = 1 − 2X − δR/3 along the solutions: cosh (δ=1/2): [−3.0000, 0.0000] (analytically −3 tanh²); A′ (δ=1, Ḣ(0)=0.5): [−4.7273, 0.0000]; B (δ=−0.2): [−0.2000, 0.0762]; B⁻ (a0=1.04): [−58.89, −0.0405]; K: negative at the bounce, → 1 at both ends (table). On the Starobinsky de Sitter point F_eff = −(1 + 4δ), which changes sign at δ = −1/4, exactly where frw.md finds L − π changing sign. So every FRW counterexample enters F_eff ≤ 0, the analogue of the "effective Newton's constant changes sign" caveat that Kontou–Sanders (2003.01815 §4.3, re-fetched in task #9) attach to classical non-minimally coupled violations. Whether "F_eff > 0 along γ" restores ANEC is OPEN; I have no proof and no counterexample.

## 6. Corrections requested in frw.md
- §0 item 2 and the last S1 line: replace "none found for δ ≤ −1/4" by "none found for −1 ≤ δ ≤ −1/4 (k=−1, δ<−1: family K of verify-frw.md)".
- §3 row "k=+1, δ>0": add "vacuum only; with radiation L < π occurs".
- §0 item 1: B's existence is a shooting argument; cite B⁻ and K as the tuning-free stable-sign examples.
- §4 (ii): all Hadamard entries remain INFERENCE until #24/#25.
- Unchanged and confirmed: the outcome depends on the scheme-dependent δ; S2 survives only through its perturbative (reduced-order) clause.
