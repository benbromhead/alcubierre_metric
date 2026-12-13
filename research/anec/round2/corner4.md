# corner4.md — corner {α = 0, β < 0}, WEC law, chart A_gh: the two-conical-end product witness (task #589 M2-CORNER6, worker Glue3D; auditor AuditN)

## 0. Verdict
**Update (task #751, Cert): Theorem W′ (§9).** The reduced witness (D′_κ ⊂ D_R, all of Γ inside, CauchyTime chart) satisfies WEC everywhere, for κ ≤ κ₀(R).
- Level: [exact CAS I1–I9 (§10.2) + Lean kernel `anec-corner-cert` (plain 352 accepted) + hand §9 (AuditN2 PASS at hand level, N13)]. The breakdown is in §10.
- The original numerical candidate text follows, unchanged.
(Original status: numerical candidate, NOT yet audited, NOT formal.)
b = −β = 1 (general b by homothety u → u/√b). Law: WEC of S_cl = Ein − b·⁽³⁾H. Admissibility: chart A_gh.
**Candidate witness W_R (every R > 0 tested: 0.125 … 64): MC FAILS in the open cell.**
- Domain D_R ⊂ ℝ^{1,3} (bounded, causally convex ⇒ globally hyperbolic; star-shaped ⇒ chart ℝ⁴ with a Cauchy time x⁰).
- g = u⁻²η with u = u₁u₂/C: the corner2 §9 conical-end model at A₁ = 0 (future cone) times the same model at A₂ = (v = 1, w = 0, y = 0) (past cone, point-reflected), C = RF(1)/2.
- Γ = {w = 0, y = 0, 0 < v < 1}: an achronal null geodesic, complete in both directions, with u|_Γ = (RF(1)/2)·v(1 − v), so ANEC = ∫2u u_vv dv = −R²F(1)²/6 < 0 (F(1) = 1 + 3/√2).
- WEC and negative type hold at every one of ≈ 4.7 million test points (bulk, both ends, Γ, all boundary strata and corners, structured grid, adversarial local minimisation), each evaluated with the exact WEC test in every causal direction; every point where double precision is not conclusive was re-evaluated fully in 60–80-digit arithmetic. 0 violations.
- So the corner-cell row "WEC | chart A_gh" moves from OPEN to **FALSE [numerical, unaudited]**. Upgrading needs (i) AuditN's independent re-run, (ii) a certificate (interval enclosure on a compactified 3-variable domain, or an algebraic sign proof); Lean is not attempted here.

## 1. The model in closed form (original frame; new, hand + CAS)
η = −2dv dw + |dy|², y ∈ ℝ². The §9 model F(x) = (3/2)√(1 + x) + (1/2)(1 + x) at A = 0 with disc radius R (tilde frame ỹ = y/v, |ỹ| < R) is
  u^R(v, w, y) = (1/(2R))·[(3/2)·D^{1/4}P^{1/2} + (1/2)P],  D = (R²v + 2w)² − 4R²|y|²,  P = √D + R²v − 2w,
  x = (R²v − 2w)/√D,  and D − (R²v − 2w)² = 4R²N,  N = 2vw − |y|² = −η(x, x).
(Derivation: U_R(X, r) = R·U_1(X/R², r/R) with ρ cosh σ = ½√(4X + (1 − X − r²)²), sinh σ = (1 − X − r²)/(2ρ) in the upper half space; u = vU, X = N/v², ỹ = y/v.) Degree-1 homogeneous; u = RF(1)v/2 on Γ; du^R|_Γ = (RF(1)/2, 3/(2√2 R), 0) in (v, w, y).
- Natural domain M^R = K^R ∩ {x > −1}, K^R = {R²v + 2w > 2R|y|} = I⁺(L), L = ℝ·(2, −R², 0, 0) a spacelike line through A. {x > −1} ∩ K = K ∖ {N ≤ 0, R²v < 2w}. Boundary pieces: (a) the cone of A outside the disc (x → −1, u → 0: conformal infinity); (b) the null hypersurface ∂K (x → +∞, u finite, S unbounded: singular, at finite affine distance); they meet along the edge generators |ỹ| = R of the cone of A.
- **Positive control (single model, exact test):** WEC and negative type hold on ALL of M^R, including beyond the horizon (x ∈ (1, ∞)); margins → 0 only on the Killing horizon (x = 1). So the model is a WEC solution on the whole cone K^R (§9 had checked x ≤ 1.2). Amplitude scan (u → λu at b = 1): WEC fails near x = −1 for λ ≤ 0.94 and holds for λ ≥ 0.95, consistent with the Omori–Yau threshold λ ≥ 2√2/3 ≈ 0.943.

## 2. The witness
u₁ = u^R(v, w, y), u₂ = u^R(1 − v, −w, −y), u = u₁u₂/C, C = RF(1)/2 (forced: near A₁, u₂ → C; near A₂, u₁ → C, so each end is exactly the model to leading order).
D_R := M₁ ∩ M₂ = K₁ ∩ K₂ ∩ {x₁ > −1} ∩ {x₂ > −1} ⊂ {0 < v < 1, |w| < R²/2, |y| < R/4}.
**Causal structure (hand, complete).**
1. ℝ⁴ ∖ M₁ is a past set. Let p ∉ M₁, q ≤ p. If q ∉ K₁ done. Otherwise p ∈ K₁ (future set), so N(p) ≤ 0 and R²v_p < 2w_p. q ∉ I⁺(A₁) (else p ∈ I⁺(A₁)), and I⁻(A₁) ∩ K₁ = ∅, so N(q) ≤ 0; the same holds on the segment [q, p] ⊂ K₁ (K₁ convex). If R²v_q ≥ 2w_q, the linear function R²v − 2w vanishes at some r ∈ [q, p], where D(r) = 4R²N(r) ≤ 0, contradicting r ∈ K₁ (D > 0 on K₁). So q ∉ M₁. Hence M₁ is a future set; by the reflection, M₂ is a past set; **D_R is causally convex in Minkowski space**, so its causal diamonds are compact Minkowski diamonds and (D_R, g) is globally hyperbolic.
2. **Star-shaped about the midpoint m = (½, 0, 0, 0) of Γ:** K convex; for p ∈ M₁ ∩ K, if R²v_p ≥ 2w_p the linear function stays > 0 on [m, p] (it is R²/2 > 0 at m); otherwise p ∈ I⁺(A₁) and (m ∈ ∂I⁺(A₁), I⁺(A₁) convex) the half-open segment (m, p] lies in I⁺(A₁) ⊂ {N > 0}. Same for M₂. (Numerical check: 80 000 segments, 0 exits.)
3. Chart: M₁ = {t > f₁(x⃗)}, M₂ = {t < f₂(x⃗)} with f_i 1-Lipschitz, D_R = {f₁ < t < f₂} over Ω = proj D_R, star-shaped ⇒ Ω ≅ ℝ³; σ = {t = (f₁ + f₂)/2} is a Cauchy surface ≅ ℝ³, so (Bernal–Sánchez) D_R ≅ ℝ × ℝ³ with a Cauchy temporal function as x⁰, i.e. CauchyTime/A_gh holds for the pulled-back chart [hand, standard].
4. Γ ⊂ D_R (x₁ = x₂ = 1 on Γ), achronal (a Minkowski null segment), null geodesic of g, complete: ∫dv/u² = ∞ at both ends. R_kk dλ = 2u u_vv dv integrable; ANEC = −R²F(1)²/6.
**Physical caveat.** (D_R, g) is not null complete: null geodesics reach ∂K₁ ∪ ∂K₂ at finite affine parameter, where u is finite but S (and curvature) blow up. So the witness answers the chart-level A_gh question only; the physical reading (GH + null complete / inextendible) is untouched.

## 3. Numerical method (scripts /tmp/r2_589/, venv /tmp/r2_589/venv)
- Exact tensor (lib.py): E := u Hess_η u + ½(1/(2b) − |du|²_η)η; u²S = 4b[trE·E − Eη⁻¹E − ½((trE)² − |E|²)η] + (3/(4b))η; u²Ein(t,t) = 2E_tt + 2trE − 3/(2b). Controls: (a) model u, two rational points, full Christoffel → Ricci → Ein − ⁽³⁾H (sympy): rel. diff 1.7e-15, 2.6e-15 (t1.py); (b) **product u**, two points, independent mpmath numerical differentiation of the metric (no use of the E formula): rel. diff 9.3e-16, 8.7e-16 (t17.py); (c) flat u: WEC margin −2e-16 (= 0).
- WEC in every causal direction, exactly: for t = (1, x⃗), |x⃗| ≤ 1 in a Cartesian η-frame, min of the quadratic u²S(t, t) over the closed unit ball by the trust-region secular equation (interior case + boundary root + hard case); negative type likewise (max of E(t,t) + (1 − |x⃗|²)(trE + 3/(4b)) ≤ 0). Checked against 4000-direction sampling (double) and against 2·10⁵-direction brute force on 300 random problems (mpmath version, t18.py).
- Precision: near ∂K and the cones, |S| reaches 1e14–1e28 with O(1e-12) margins, and double-precision TRS gives spurious large negatives (I first saw "violations" at all of ∂K₁, the A₁-cone and the edge generators; all were float artefacts). Every point with margin < 1e-7·max(1, |S|) is therefore recomputed entirely in mpmath (80 digits: jets, S, the TRS secular equation), in parallel (mpcheck.py).

## 4. Results (all R tested; 0 violations of WEC or negative type after mp recheck)
| test (script) | R | points | min WEC (g-units, t⁰ = 1) |
|---|---|---|---|
| random bulk + log-scale ends + Γ (t5/t6) | 0.125 … 64 | 1.4 M | > 0 (double negatives: all artefacts, mp-positive) |
| strata: A₁-cone (x₁ → −1, both sides), ∂K₁ (x₁ → ∞), mirrors, offsets 1e-10 … 1e-1 (t11) | 0.25, 1, 4, 16 | 0.9 M | 3e-18 … 1e-5, 0 neg |
| edge generators of A₁/A₂ cones (|ỹ| = R, cone ∩ ∂K), scales v = 1e-7 … 0.5, rel. offsets 1e-11 … 0.3 (t11) | 0.25, 1, 4, 16 | 0.23 M | 2e-14 … 2e-12, 0 neg |
| corners ∂K₁∩∂K₂, cone(A₁)∩∂K₂, mirror, triple point, + bulk (t14) | 0.25, 1, 4, 16 | 1.2 M | 4e-5 … 0.2, 0 neg |
| structured boundary-clustered (v, a, |y|) grid + 120 Nelder–Mead descents of WEC/(1 + |S|) (t19) | 0.25, 1, 4 | see §6 | see §6 |
Margins → 0 exactly on the degenerate sets (horizon generators at both ends, the cones, ∂K), as they must.
**Why it works (hand, first order):** near A₁, u = u₁(1 + O(|x|)) and the blow-up limit is the model; on the model horizon S(k′,k′) = 0 and the perturbation gives δS(k′,k′) = 4bδK_{k′k′}Φ_{k′}/u with Φ ≤ 0 (corner2 §10.1) and δK_{k′k′} = (2u₁′u₂′ + u₁u₂″)/C ≤ 0 for EVERY generator k′ of the disc, because du₂(A₁)·k′ = −RF(1)/2 − (3/(2√2R))|ỹ|²/2 < 0 and u₂ is concave on null lines. Same at A₂. The naive "effective b" leading-order argument at the conformal boundary x₁ → −1 (where f = u₂/C drops to 0.18) predicts failure for f < 0.943 but is wrong: the cross terms u₁f(du₁⊗df + df⊗du₁ − ⟨du₁, df⟩η) are of the same order as the degenerate margins there; the exact test is positive at f = 0.40 … 0.90 down to N₁ = 1e-16 v² (t13.py).

## 5. Lean / certification status
None. The obstruction to a kernel is the certificate, not the algebra: S is a rational function of (v, w, |y|, D₁^{1/4}, P₁^{1/2}, D₂^{1/4}, P₂^{1/2}), and the margins degenerate on the horizons, cones and ∂K, so an interval enclosure needs blow-up charts at the ends, the cones and ∂K. Suggested route: (1) AuditN independent re-run (own code: full tensor from Christoffels + own WEC test); (2) reduce WEC to sign conditions on the eigen-structure of S in the SO(2)-adapted frame (S is block-diagonal: the y-rotation generator is an eigenvector), giving polynomial inequalities in 3 variables + 4 radicals; (3) interval/Bernstein certificate on compact pieces + asymptotic expansions at each stratum.

## 6. Grid + adversarial descent (task #751, Cert; superseded)
The t19 run of Glue3D never finished, and /tmp/r2_589 was lost in the restart. Main stopped all further sampling (#751 directive): the open question is an exact sign at the degenerate strata, not more points. Cert's fresh code is in /tmp/r2_751 (lib.py, sympy jets of u = u₁u₂/C). The only sampling it ran was 3 × 2·10⁴ random points (R = 0.25, 1, 4: 0 negatives, worst points on the A₁ cone outside the disc) and a few stratum scaling probes (strata.py, horizon.py, inv.py). It also has one exact check: **u²(Ein − b·⁽³⁾H) equals the E-formula of §3** for a generic polynomial u at a rational point, residual 0 (t_formula.py, ⁽³⁾H = R_a^cR_cb − (2/3)RR_ab − ½R_cdR^cd g + ¼R²g; with the opposite sign of b the residual is 15.6).

## 7. Exact leading-order signs at every degenerate stratum (task #751; CAS, exact; not yet audited)
Convention: b = 1, S^a_b = η^{ac}(u²S)_cb, so every eigenvalue below is in g-orthonormal units. WEC ⇔ (type I) ρ ≥ 0 and ρ + p_i ≥ 0. Equivalently (S-lemma), there is a λ ≥ 0 with S + λη ⪰ 0, which is a frame-free statement.
**7.0 The "zero margins" on the cones and on ∂K are a frame effect.** In the boost-invariant Hawking–Ellis eigenvalues, the A₁ cone outside the disc and ∂K₁ are not degenerate. At (v, r) = (0.1, 0.2) on the cone, the limit is ρ = 6.58 with p = 9.33, 7.39, 9.33. At (0.2, 0.05) on ∂K₁, ρ ∼ ℓ^{−3/2} with p/ρ → 0.58, 0.61, 0.84 (inv.py). The fixed-frame S-lemma margins of §4 go to 0 only because the adapted frame is boosted by γ ∼ N^{−1/2} (resp. ℓ^{−·}). The only genuine degeneracy is at the vertices A₁, A₂ along the model horizon (ρ + p_x → 0 like √λ).
**7.1 Γ, exact on the whole segment (gamma_exact2.py).** The 2-jet of u on Γ comes from homogeneity (u₁ = vU(w/v, y/v), U = u^R(1,·,·), U-jets at 0: U₀ = C, U_a = 3√2/(4R), U_aa = −3√2/(4R³), U_zz = −(4 + 9√2)/(4R), U_z = U_az = 0). On Γ, S^a_b is block-diagonal: the (v,w) block is [[d, M₀₁],[M₁₀, d]], and p_{y₁} = p_{y₂} = p_y. With q := v(1 − v) ∈ (0, ¼]:
- 4d = (11 + 6√2)q² + (27 + 30√2)q − (23 + 24√2);
- M₀₁ = −3Q₄/(4R²), M₁₀ = −R²qQ_d/2, Δ := M₀₁M₁₀ = (3/8)qQ_dQ₄;
- Q_d = (182 + 126√2) − (251 + 177√2)q, Q₄ = (36 + 26√2)q² − (81 + 60√2)q + (42 + 28√2);
- 16p_y = (828 + 612√2)q² − (1058 + 810√2)q + (457 + 318√2).
d, Δ and p_y do not depend on R. Sign proof (exact):
- Q_d(¼) = 119.25 + 81.75√2 > 0 and Q_d is decreasing, so Q_d > 0.
- Q₄ and 16p_y are convex in q with vertices at q ≈ 1.14 and q ≈ 0.65 > ¼, so their minima on [0, ¼] are Q₄(¼) = 24 + 14.625√2 > 0 and 16p_y(¼) = 244.25 + 153.75√2 > 0.
- 4d is increasing, so 4d ≤ 4d(¼) = −15.5625 − 16.125√2 < 0.
Since M₀₁ < 0, the timelike eigenvector has eigenvalue d − √Δ. Hence **ρ = √Δ − d ≥ −d > 0, ρ + p_x = 2√Δ > 0, ρ + p_y ≥ p_y − d > 0 on the open segment.** The only zeros are ρ + p_x ∼ 2√((3/8)(182 + 126√2)(42 + 28√2))·√v ≈ 210√v at the ends (matches the mp probes: 0.21 at v = 10⁻⁶).
**7.2 Vertex A₁, horizon generators (horizon_exact.py).** X = λk_t with k_t = (1, t²/2, t, 0), |t| < R (R = 1, c := √(1 − t²)). Then S = S₀ + λS₁ + O(λ²).
- S₀ is the §9 model on its Killing horizon, with k_t an exact eigenvector: S₀^a_b k^b = e₀k^a, e₀ = −(23/4 + 6√2), and S₀(k,k) = 0.
- S₀ is type II, e₀δ + νk⊗k♭, with ν = 3Q₄(0)/(4R²) = (63 + 42√2)/(2R²) > 0 (Jordan coefficient read off at t = 0; for every t it follows by the model's SO(2,1) invariance).
- S₁ = DS(E₁)[δE] with δE = 2ℓE₁ + (u₁(k_t)/C)(du₁⊗α + α⊗du₁ − ⟨du₁,α⟩η) − (ℓ/2b)η, α = du₂(A₁) = (−½ − 3√2/4, −3√2/4, 0, 0), ℓ = α·k_t/C. Exactly:
  **S₁(k_t, k_t) = (7/2)c⁴[(35 + 24√2) − (9 + 6√2)c²] > 0 for 0 < c ≤ 1.**
- So the Jordan pair splits into real eigenvalues, with δ² = λνS₁(k,k) + O(λ²) > 0, and ρ + p_x ≈ 2√(λνS₁(k,k)) > 0.
- The c⁴ factor is the normalisation of k_t: u₁(k_t) = c²C, and the invariant first-order coefficient is finite up to the disc edge.
- The other model eigenvalues are strict on the horizon: ρ₀ = 23/4 + 6√2, and ρ₀ + p_⊥ > 0 (§9.3 polynomials at s = √2; Γ: p_y(0) = 56.67).
- **Leading sign correct (no FAIL).**
**7.3 Vertex A₁ off the horizon.** The blow-up limit is the model. WEC is strict on x ∈ (−1, 1) and for x > 1 (corner2 §9.3 polynomials + beyond-horizon sign flips, audited AuditM #2841); it degenerates only at x = 1 (7.2).
**7.4 A₁ cone outside the disc (stratum S1), exact leading model (s1_model.py).** Near a cone point P ≠ A₁ with |ỹ| > R:
- u₁ = A√N + BN with A, B analytic and **A ≡ 3/(2√2) on the whole stratum** (N = 0 gives √D = 2w − R²v).
- In Milne–H³ variables only the restriction of the smooth prefactor to the generator through P survives (its transverse derivatives are O(√N)). So the leading metric is **u_∞ = α(v)√N**, α(λ) = (3/(2√2))·u₂(λk̂_P)/C, and B drops out.
- For u = α(v)√N the invariants are exactly independent of w. With A₀ = α, A₁ = vα′, A₂ = v²α″, P₁ = A₀(A₀ − 2A₁):
  - (v,w) block [[d, c₀₁],[c₁₀, d]] with d = −P₁(bP₁ − 2) and c₀₁c₁₀ = Δ = A₀³(A₀ − 4A₁ − 4A₂)Q², Q = 2bP₁ − 1;
  - p_y = A₀(bA₀³ − 4bA₀²A₁ − 4bA₀²A₂ + A₀ − 2A₁).
- WEC at leading order ⇔ Q > 0, A₀ − 4A₁ − 4A₂ ≥ 0, ρ = √Δ − d ≥ 0, ρ + p_y ≥ 0 (ρ + p_x = 2√Δ).
- Check: constant α gives ℝ × H³ with ρ = 3α²(bα² − 1) and ρ + p = α²(4bα² − 2): the a² ≤ b threshold.
- At A₁ (α = 3/(2√2), A₁ = A₂ = 0): Q = 5/4, ρ = 27/64, ρ + p_x = ρ + p_y = 45/16. **Strict.**
- Along the generators α′ < 0 and α″ ≤ 0 (u₂ decreases and is concave on null lines), so A₀ − 4A₁ − 4A₂ ≥ A₀ > 0 automatically. Q > 0 and ρ > 0 still have to be checked where f = u₂/C is small (f drops to ≈ 0.18 on the full D_R). Not proved on all of D_R; on the reduced domain of §8 they hold by continuity from the A₁ values (f = 1 + O(κ)).
**7.5 ∂K₁ inside the disc (stratum S2), leading term (hand, from the general expansion u = U₀ + Ũ₁ℓ^{1/4} + Ũ₂ℓ^{1/2} + …, ℓ = R²v + 2w − 2R|y|).** dℓ = n is null, Hess ℓ = −(2R/|y|)·(perp projector), Hess ℓ(n♯, n♯) = 0, and ⟨n, dL⟩ = 0 for L = R²v − 2w.
- The most singular part is null dust: S = 4bAℓ^{−3/4}(trB + 2σ)·n⊗n + O(ℓ^{−3/2}), A = −(3/16)U₀Ũ₁ℓ^{−7/4}.
- So the coefficient is (3b/8)U₀Ũ₁²ℓ^{−5/2}[U₀R/|y| + ⟨n, dU₀⟩], and its sign is that of **R/|y| + n♯·∇ ln f₂** (U₀ = f₂L/(4R)).
- Here R/|y| > 4 on D_R, and n♯ = (−2, −R², −2Rŷ) is past null, along which f₂ = u₂/C increases (INFERENCE). The ℓ^{−3/2} level (which sets the eigenvalues) is not yet expanded.
- This stratum is not needed for the reduced witness of §8.

## 8. Reduced witness W_R′ (task #751, hand; removes ∂K and the far parts of the cones)
Fix 0 < κ < R²/2, φ(v) = κv(1 − v), c±(v) = (v, ±φ(v), 0, 0), and **D′ := I⁺(c₋) ∩ I⁻(c₊)** (Minkowski chronology). Same metric g = u⁻²η.
1. D′ ⊂ D_R: M₁ is a future set (§2.1). c₋(v) ∈ K₁ (R²v − 2φ > 0), and x₁(c₋(v)) = (R²v + 2φ)/(R²v − 2φ) > 1, so c₋ ⊂ M₁ and I⁺(c₋) ⊂ M₁. By reflection I⁻(c₊) ⊂ M₂.
2. Γ ⊂ D′: γ(v′) − c₋(v) = (v′ − v, φ(v)) is future timelike for v < v′, and likewise for c₊.
3. D′ is causally convex (an open future set intersected with an open past set), so (D′, g) is globally hyperbolic. D′ is star-shaped about m = γ(½):
   - φ is symmetric and increasing on (0, ½], so c₋(1 − v) ≥ c₋(v) causally. Every X ∈ I⁺(c₋) is therefore ≫ c₋(v) for some v < ½, and so is m. The segment [m, X] stays in I⁺(c₋), and the same holds for c₊.
   - So the CauchyTime chart follows as in §2.3.
4. Closure: if X_n ∈ D′, X_n ≫ c₋(v_n), X_n → Z ∉ M₁, then v_n → 0 and Z ∈ J⁺(A₁). Hence cl(D′) ∖ D_R ⊂ {A₁-cone points with |ỹ| ≥ R, v ≤ κ/(2R²), w ≤ κ/4} ∪ (mirror at A₂). **∂K₁, ∂K₂, all corners ∂K∩∂K, cone∩∂K′ and the triple points are not in cl(D′).**
   - Near the edge generators, D′ stays inside I⁺(A₁): a point beyond the A₁ cone would need 2φ(v₁) > R²v₁.
   - The beyond-horizon part of D′ near A₁ is the ray layer |ỹ|² ≲ 2κ, −κ/2 < N/v² < 0 around Γ.
5. Unavoidable: every causally convex open set containing Γ contains I⁺(A₁) ∩ J⁻(q) for any q ∈ I⁺(γ(½)) in the set. So the A₁-cone points with |ỹ| > R within distance ∼ κ of A₁ are always in the closure.
**Consequence for the certificate.** Write D′ = (D′ ∩ B(A₁,δ)) ∪ (D′ ∩ B(A₂,δ)) ∪ K_core, with δ ≥ κ.
- cl(K_core) is a compact subset of D_R. WEC there is strict (no stratum, interior + Γ, 7.1), so a finite interval enclosure on a compact 3-variable set suffices (SO(2)).
- D′ ∩ B(A₁, δ) is the model plus O(|X|). Its degenerate stratum is the horizon (7.2, correct sign). Its other limit sets are strict: the model on (−1, 1) and the x > 1 layer (7.3), the cone outside the disc (7.4 at f = 1 + O(κ)), and Γ (7.1).
**Status of the certificate:** every leading-order sign at every degenerate stratum of W_R′ is exact and correct. **No FAIL found.** Items (i)-(ii) below are closed qualitatively by §9 (Theorem W′); they remain open only for an explicit κ₀:
- (i) uniform remainder bounds near the vertex in the model-invariant (SO(2,1)-adapted) frame: a Schur-complement argument around the type-II horizon, uniform in t up to the disc edge, where horizon and conformal boundary meet (expansion parameter |α|·|X|_Euclid ≤ Cκ);
- (ii) the interval enclosure on cl(K_core);
- (iii) for W_R on all of D_R, the S2 eigenvalue level and S1 with small f.
Lean: kernel `anec-corner-cert`, root `CornerCert.corner_cert` (Challenge chal.lean, 57 lines, sha256 621531f0e5a35bd64fd50dbcab1e0ed46d14e0edeba24d7bcbee3c3d98b7ed44; proof main.lean, sha256 b4eb2041eccfdd29bd0dec0a0204f0992a125ba8ecff810d47f3e93dc6546991, both in /tmp/r2_751).
- Clauses: Gamma (7.1: Δ > 0, ρ > 0, ρ + p_y > 0); Horizon (7.2: S₁(k_t, k_t) > 0); Model (corner2 §9.3 p(s) < 0 and the 7.4 values 27/64, 45/16); GammaGeom (ANEC = −(2/3)C² and 1/u² not integrable on (0,1)).
- Scratch: 0 errors, 0 warnings, 0 sorry; axioms propext, Classical.choice, Quot.sound. Statement sent to AuditN2 for audit; not locked.
- Does NOT certify: the CAS reductions S → polynomials, the D′ geometry, or the §9 continuity argument.

## 9. Theorem W′ (task #751, hand proof on top of the exact inputs of §7; for audit)
**Statement.** Fix R > 0, b = 1 (general b by u → u/√b), A₁ = (0,0,0,0), A₂ = (1,0,0,0) (the two cone vertices = the ends of Γ), and C = RF(1)/2, u = u₁u₂/C. Let φ_κ(v) = κv(1 − v). The curves are c±: (0,1) → ℝ⁴, c±(v) = A₁ + v(A₂ − A₁) ± φ_κ(v)∂_w = (v, ±κv(1 − v), 0, 0). Set
  D′_κ := I⁺(c₋) ∩ I⁻(c₊) = ⋃_{0<v₁<v₂<1} I⁺(c₋(v₁)) ∩ I⁻(c₊(v₂))   (Minkowski chronology).
The pieces are open Minkowski diamonds. The diamond for (v₁, v₂) is nonempty iff c₊(v₂) − c₋(v₁) = (v₂ − v₁, φ(v₁) + φ(v₂)) is future timelike, iff v₁ < v₂. Note I⁺(A₁) ∩ I⁻(A₂) = ∅ for the flat null segment itself; the vertical offsets ±φ are what make D′ nonempty.
Then **there is κ₀ = κ₀(R) ∈ (0, R²/2) such that for every 0 < κ ≤ κ₀, (D′_κ, g = u⁻²η) has a CauchyTime chart ℝ⁴ → D′_κ, contains the whole open segment Γ = {(v,0,0,0): 0 < v < 1} as a complete achronal null geodesic with ANEC = −R²F(1)²/6 < 0, and satisfies WEC of Ein − ⁽³⁾H at every point.** So MC[WEC, A_gh] fails at α = 0, β < 0.
**9.1 Geometry.**
- (a) D′ ⊂ D_R: §8.1.
- (b) All of Γ lies in D′. Given 0 < v′ < 1, take v₁ ∈ (0, v′) and v₂ ∈ (v′, 1). Then γ(v′) − c₋(v₁) = (v′ − v₁, φ(v₁), 0, 0) has −η = 2(v′ − v₁)φ(v₁) > 0 and is future, and c₊(v₂) − γ(v′) = (v₂ − v′, φ(v₂), 0, 0) likewise.
- (c) Causal convexity: I⁺(c₋) is an open future set, so J⁺(I⁺(c₋)) = I⁺(c₋); likewise I⁻(c₊) is an open past set. A causal curve between two points of D′ therefore stays in D′. Minkowski diamonds are compact, and g is conformal to η, so (D′, g) is globally hyperbolic.
- (d) Star-shaped about m = γ(½) (§8.3). So the projection Ω of D′ to {t = 0} is star-shaped open, hence ≅ ℝ³.
- (e) CauchyTime chart: take a smooth Cauchy temporal function τ (Bernal–Sánchez) on (D′, g). Every vertical line {x⃗} × (f₁, f₂) is an inextendible timelike curve, so each Cauchy surface τ = c projects homeomorphically onto Ω ≅ ℝ³. Hence D′ ≅ ℝ × ℝ³ with x⁰ = τ.
  - Along any curve with IsCausalFD (x⁰ increasing, causal), boundedness of x⁰ above means the curve is not future-inextendible in D′. So it has a future end point in D′; likewise to the past. This is CauchyTime/A_gh of decision GH. [hand, standard]
- (f) Γ is a null geodesic of g (conformal invariance of null geodesics) with g-affine parameter dλ_g = dv/u², u|_Γ = Cv(1 − v). ∫₀^{1/2} dv/(C²v²(1 − v)²) = ∞, and likewise at v → 1, so Γ is complete in both directions. It is achronal in (D′, g): a g-timelike curve is an η-timelike curve, and γ(v₂) − γ(v₁) is η-null.
- (g) ANEC: R_kk dλ_g = 2u u_vv dv = −4C²v(1 − v) dv, so ∫ = −2C²/3 = −R²F(1)²/6.
- (h) Regions near the vertices (§8.4, quantified): D′ ∩ B(A₁, δ) ⊂ I⁺(A₁) ∪ L_κ, where L_κ (the points of D′ beyond the A₁ cone) satisfies |b| ≤ κa and N ≥ −2κa² for X = (a, b, y).
  - In model levels this gives x₁ ≤ 1/√(1 − 8R²κ/(R² − 2κ)²) = 1 + O(κ).
  - Proof: X ≫ c₋(v₁) gives 2(a − v₁)(b + κv₁) > |y|²; maximising over v₁ gives N ≥ −(κa − b)²/(2κ) when b < κa, and no point with N < 0 otherwise. Also b > −κv₁ ≥ −κa.
**9.2 Group reduction at A₁.** Let G = {X ↦ μΛX : μ > 0, Λ ∈ SO(2,1)}, where SO(2,1) is the Lorentz stabiliser of the disc (equivalently of the spacelike n with disc boundary = null directions ⊥ n).
- u₁(μΛX) = μu₁(X), so G acts by isometries of g₁ = u₁⁻²η. Its orbits in the model domain are the level sets of x₁ (corner2 §9.1: static time × H²).
- For X = Ψ(Y) := μΛY: Ψ*g = (u₁·F)⁻²η with F := f₂∘Ψ, f₂ = u₂/C. So the WEC margins of g at X equal those of (u₁F)⁻²η at Y.
**9.2′ The compact link and the uniform jet bound (AUDIT LINE BY LINE).**
- *Link.* Every point of (I⁺(A₁) ∪ L_{κ₀}) ∩ B(A₁, δ) is X = μΛY with Y in the link 𝓛 := {Y(x) : x ∈ (−1, x_max]}, where Y(x) = (1, w(x), 0, 0) is the level-x point of the slice y = 0 and x_max = 1 + O(κ₀) (9.1(h)).
  - 𝓛 is covered by two compact pieces: 𝓛_mod = {Y(x) : x ∈ [x_a, x_max]} (with the model frame) and 𝓛_∞ = {x ∈ (−1, x_a]}, compactified by ζ := e^σ ∈ [0, ζ_a] (x = tanh σ) with the ℝ × H³ frame.
  - The point ζ = 0 is the ℝ × H³ end, where Φ = (3/(2√2))√(1 + ζ²) + ζ/2 is analytic in ζ.
- *Uniform bound for Λ ∈ SO(2,1), however large.*
  - Fix a Euclidean norm |·|_n in which ℝn ⊥ n^⊥ (equivalent to the coordinate norm, with fixed constants), and split Y = Y_∥ + Y_⊥.
  - On 𝓛, Y_∥ is timelike: m(Y)² := −η(Y_∥, Y_∥) = −η(Y,Y) + η(Y,n)²/η(n,n) > 0. On the cone this is the term η(Y,n)²/η(n,n), and η(Y,n) ≠ 0 there, because the cone points of 𝓛 are inside the disc (horizon) or outside it (ζ = 0), never on its edge. In L_{κ₀}, η(Y,Y) ≤ 2κ₀a² is small. m(Y) and the rapidity χ_Y of Y_∥ are continuous on the compact pieces, so m ≥ m₀ > 0 and χ_Y ≤ χ₀.
  - For Λ of rapidity χ (‖Λ‖ ≤ e^χ): |ΛY_∥|_n ≥ −η(ΛY_∥, e₀) = −η(Y_∥, Λ⁻¹e₀) ≥ m cosh(χ − χ_Y) ≥ (m₀e^{−χ₀}/2)‖Λ‖.
  - So **μ‖Λ‖ ≤ c₁|X|_n with c₁ := 2e^{χ₀}/m₀**, uniformly in Λ, because Λ fixes Y_⊥ and |X|_n ≥ μ|ΛY_∥|_n.
- *Jets.* The pulled-back factor is F = f₂∘Ψ, measured in a frame {e_a(Y)} continuous on 𝓛 (model frame on 𝓛_mod, ℝ × H³ frame on 𝓛_∞), with sup_𝓛|e_a|_n =: c₂ and c₃ := sup_𝓛|∇_{e_a}e_b|_n finite (AuditN2 R1: only the frame-on-frame derivative enters e_ae_bF; the plain |∇e| is unbounded at ζ → 0 in the ℝ × H³ frame).
  - |F(Y) − 1| ≤ |df₂|·|X|, |e_aF| ≤ μ‖Λ‖c₂|df₂|, |e_ae_bF| ≤ (μ‖Λ‖)²c₂²|Hess f₂| + μ‖Λ‖c₃|df₂|, with norms over B(A₁, δ).
  - Hence **|J(F) − J(1)| ≤ C₁|X|_n with C₁ := (1 + c₁c₂ + c₁c₃)‖f₂‖_{C²(B(A₁,r₂))}(1 + c₁c₂)**, a proven finite constant (sup of continuous functions on compact sets), independent of Λ. Here r₂ > 0 is chosen with cl B(A₁, r₂) inside the smooth domain of u₂ (A₁ lies on the regular past horizon of the A₂ model), and δ ≤ r₂.
  - The disc edge is reached only as Λ → ∞, so it costs nothing.
- *Remainder.* At each Y ∈ 𝓛 the margin data (S, and the S-lemma matrix Q = S + λη) are polynomial in the 15 jet entries of F. Their coefficients (the model jets at Y) are continuous on the compact pieces, so the second-order Taylor remainder is ≤ C₂|J − J(1)|² with C₂ := sup over 𝓛 × {|J − J(1)| ≤ 1} of the second derivative (finite). **Remainder ≤ C₂C₁²|X|².**
**9.3 Vertex lemma (uniform).** There is δ₀ > 0 with WEC strict on (I⁺(A₁) ∪ L_{κ₀}) ∩ B(A₁, δ₀) ∩ D_R, and the mirror statement at A₂. Leading terms on the compact link:
- (i) 𝓛_mod away from the horizon, x ∈ [x_a, 1 − ε₀]: the model margin m₀(x) is positive (corner2 §9.3 exact polynomials), so s₁ := min m₀ > 0 by compactness. The first-order term is ≤ C₃C₁|X| (C₃ = sup of first derivatives). So the margin is ≥ s₁ − C₃C₁|X| − C₂C₁²|X|² > 0 for |X| < δ₁.
- (ii) 𝓛_mod near the horizon, |x − 1| ≤ ε₀ (horizon and L_κ): use the S-lemma form Q = S + λη with λ(x) = ρ(x), the model's −e_T, continuous, → ρ₀ = 23/4 + 6√2 > 0.
  - For the model, Q₀(x) ⪰ 0 with a simple zero eigenvalue on its timelike eigenvector t(x) → k (normalised).
  - At x = 1: Q₀ = νk♭⊗k♭ + (p_⊥ + ρ₀)h_⊥ with ν > 0 and p_⊥ + ρ₀ > 0 (7.2). So the other three eigenvalues are ≥ c′ > 0 for |x − 1| ≤ ε₀.
  - The perturbation B := S(x, J) − S₀(x) has B(t̂, t̂) ≥ m₁|X| − C|x − 1||X| − C|X|².
    - m₁ > 0 is the exact first-order coefficient of 7.2, per unit |X|. For X = λk_t, write k_t = c²Λk₀, so the pulled-back point is Y = λc²k₀. Invariance gives S_pb(Y)(k₀, k₀) = c⁻⁴S(X)(k_t, k_t) = λ(7/2)[(35 + 24√2) − (9 + 6√2)c²] + O(λ²). Hence m₁ ≥ (7/2)(26 + 18√2)/max|k_t|_E ≥ (7/3)(26 + 18√2), uniformly in the generator up to the disc edge.
    - At levels x ≠ 1, the attained first-order jet set is within O(|x − 1|) of the x = 1 set, because |ΛY(x)|/|ΛY(1)| = 1 + O(|x − 1|) uniformly in Λ (9.2). That gives the −C|x − 1||X| term.
    - Its sign comes from du₂(A₁)·k_t < 0 for every generator, together with the model's Φ_k < 0.
  - Schur complement: q₀ + B_tt − |B_t⊥|²/(c′ − |B|) ≥ m₁|X|/2 − C|X|² > 0 for |x − 1| ≤ ε₀ (shrunk) and |X| < δ₂.
  - Here C collects C₂C₁² and (C₃C₁)²/c′; all are proven finite sups on 𝓛_mod ∩ {|x − 1| ≤ ε₀}.
  - The leading term m₁ is the uniform positive lower bound s₀ := inf over generators 0 < c ≤ 1 of the exact coefficient (7/2)[(35 + 24√2) − (9 + 6√2)c²] ≥ (7/2)(26 + 18√2). This is orbit-invariant: c⁻⁴S(λk_t)(k_t, k_t)/λ, transported to the link point k₀, up to the fixed positive normalisation of k₀.
- (iii) Levels x → −1 (cone outside the disc near A₁): write g = (ΦF)⁻²(ℝ × H³), with Φ = (3/(2√2))√(1 + e^{2σ}) + e^σ/2 (exact, from F(x) of corner2 §9.3, x = tanh σ).
  - In a ℝ × H³ unit frame, Φ − 3/(2√2) = O(e^σ) in C² (e^σ is smooth with |∇^k e^σ|_h ≲ e^σ). F − f₂(X) = O(|X|) in C² (unit-frame vectors have Euclidean size ≤ |X|).
  - The constant factor 3/(2√2) is strict: ρ = 27/64, ρ + p = 45/16 (7.4, exact, x_beyond.py). WEC margins of ψ⁻²(ℝ × H³) are continuous in the unit-frame 2-jet of ψ.
  - On the unit ℝ × H³ ball around Y(ζ), σ ≤ ln ζ + 1, so ‖Φ − 3/(2√2)‖_{C²} ≤ C₄ζ with C₄ finite. With 9.2′, the unit-frame 2-jet of ψ = ΦF is within C₄ζ + C₁′|X| of the constant 3/(2√2). WEC margins of ψ⁻²(ℝ × H³) are locally Lipschitz in that jet (polynomial in ψ, ∇ψ, ∇²ψ, ψ⁻¹), with constant C₅.
  - So the margin is ≥ min(27/64, 45/16) − C₅(C₄ζ + C₁′|X|) > 0 for ζ ≤ ζ_a := 27/(128C₅C₄) and |X| < δ₃. Set x_a := tanh ln ζ_a, which fixes the split of 𝓛.
- Take δ₀ = min(δ₁, δ₂, δ₃). The A₂ statement follows from the reflection (v, w, y) ↦ (1 − v, −w, −y), which preserves u and D′.
- Order of choices: ζ_a (from (iii)), then ε₀ (from (ii)), then δ₁, δ₂, δ₃, then κ₀ (9.4). Every constant is a finite sup over the compact link or an exact value of §7, so the control near the vertices is uniform, not pointwise continuity.
**9.4 Core and choice of κ.**
- On Γ ∩ {δ₀/2 ≤ v ≤ 1 − δ₀/2}, S is type I with ρ > 0 and ρ + p_i > 0 (7.1, exact). Hence S + λη ≻ 0 for some λ ∈ (max(0, −p_i), ρ), an open condition. So WEC is strict on an open neighbourhood U of that compact segment.
- D′_κ ⊂ {0 < v < 1, |w| < κ/4, |y|² < κ} (since |y|² < 2(v − v₁)(w + φ(v₁)) ≤ 2(φ(v₁) + φ(v₂))) shrinks to Γ̄ as κ → 0. So for κ ≤ κ₀ small, D′_κ ∖ (B(A₁, δ₀) ∪ B(A₂, δ₀)) ⊂ U, and L_κ ⊂ L_{κ₀}.
- Together with 9.3 this covers every point of D′_κ, including both vertex ends of Γ.
- Negative type then holds everywhere by Theorem W (WEC on the connected D′; ANEC < 0 excludes positive type). ∎
**What is exact and what is qualitative.** Exact (CAS, residual 0, sign proved): the E-formula, the Γ polynomials (7.1), the horizon type-II data and first-order sign (7.2), the S1 leading invariants and the ℝ × H³ constant (7.4), the model polynomials (corner2 §9.3, audited). Qualitative (compactness/continuity, no explicit numbers): δ₀ and κ₀. An explicit κ₀ would need explicit Taylor-remainder bounds of the polynomial map (jets → S) in 9.3(ii) and an interval enclosure of 9.4. It is not needed for the existence statement.

## 10. What is formal vs what is proved by hand (task #751; Main #3675)
**10.1 Formal (Lean kernel).** Project `anec-corner-cert`, root `CornerCert.corner_cert`. Challenge sha256 621531f0e5a35bd64fd50dbcab1e0ed46d14e0edeba24d7bcbee3c3d98b7ed44 (AuditN2 SOUND, then locked). **Plain proof_verify id 352 accepted, exit_code 0**; solution sha256 b4eb2041eccfdd29bd0dec0a0204f0992a125ba8ecff810d47f3e93dc6546991; axioms propext, Classical.choice, Quot.sound. Clauses, verbatim content:
- ClauseGamma: for 0 < q ≤ ¼, s = √2, Δ := (3/8)qQ_d Q₄ > 0, √Δ − d₄/4 > 0, and √Δ − d₄/4 + py₁₆/16 > 0 (polynomials of 7.1).
- ClauseHorizon: 0 < c ≤ 1 ⇒ (7/2)c⁴[(35 + 24s) − (9 + 6s)c²] > 0.
- ClauseModel: p(s) = 228s⁵ + 377s⁴ − 744s³ − 1436s² − 960s − 108 < 0 on (0, √2], and at a = 3/(2√2): 3a²(a² − 1) = 27/64 and a²(4a² − 2) = 45/16.
- ClauseGammaGeom: ∫₀¹ 2(Cv(1 − v))(−2C) dv = −(2/3)C², and 1/(Cv(1 − v))² is not integrable on (0,1).
**10.2 CAS identities: all EXACT symbolic (residual identically 0); none is numeric-only.** Scripts are in /tmp/r2_751.
| id | identity | where used | script | status |
|---|---|---|---|---|
| I1 | u²(Ein − b⁽³⁾H)(u⁻²η) = 4b[trE·E − Eη⁻¹E − ½((trE)² − \|E\|²)η] + (3/(4b))η, E = u Hess u + ½(1/(2b) − \|du\|²)η: generic 2-jet (15 symbols), symbolic b, Christoffels → Ricci from scratch | everything (§3, 7, 9) | exact_identities.py | exact, residual 0 (the earlier rational-point check is t_formula.py) |
| I2 | E[u₁u₂/C] = f₂²E₁ + f₁²E₂ + f₁f₂(du₁⊗du₂ + du₂⊗du₁ − ⟨du₁,du₂⟩η) + (1/(4b))(1 − f₁² − f₂²)η, generic jets | 7.2 (δE), 9.2 | exact_identities.py | exact, residual 0 |
| I3 | u^R(v,w,y) = v·u^R(1, w/v, y/v) (v > 0) | 7.1 jets on Γ, 7.2 | exact_identities.py | exact, residual 0 |
| I4 | S^a_b on Γ: off-block entries 0, p_{y₁} = p_{y₂}, M₀₀ = M₁₁ = d₄/4, M₀₁ = −3Q₄/(4R²), M₁₀ = −R²qQ_d/2, Δ = (3/8)qQ_dQ₄, p_y = py₁₆/16 | 7.1, Lean ClauseGamma; ν of 7.2 (q = 0) | gamma_exact2.py (sympy factor, exact 2-jets of U at 0 via I3) + exact_identities.py (difference to the q-polynomials = 0) | exact |
| I5 | S(λk_t)(k_t,k_t) = 0·λ⁰ + (7/2)c⁴[(35 + 24√2) − (9 + 6√2)c²]λ + O(λ²), R = b = 1 | 7.2, 9.3(ii), Lean ClauseHorizon | horizon_exact.py (first variation DS(E₁)[δE]) and exact_I5.py (independent route: exact 3-jet Taylor polynomial of u₂ at A₁, full S, series in λ) | exact, both routes residual 0 |
| I6 | horizon type II: S₀^a_b k_t = e₀k_t^a, e₀ = −(23/4 + 6√2), S₀(k_t,k_t) = 0 | 7.2, 9.3(ii) | horizon_exact.py | exact, residual 0 |
| I7 | u = α(v)√N: invariants (d, Δ, p_y, block structure) | 7.4, 9.3(iii) | s1_model.py (sympy simplify/factor, symbolic A₀, A₁, A₂, b) | exact |
| I8 | constant α = 3/(2√2): Q = 5/4, ρ = 27/64, ρ + p_x = ρ + p_y = 45/16 | 7.4, 9.3(iii), Lean ClauseModel | x_beyond.py | exact |
| I9 | model polynomials (ρ, ρ + p_x, ρ + p_⊥, G-components) for F = (3/2)√(1 + x) + (1 + x)/2 | 9.3(i), (ii) beyond-horizon signs | corner2 §9.2–9.3 (/tmp/r2_565/h2.py; AuditM #2841 residual 0, own code) | exact (audited) |
Numerical material that the proof does NOT use: the probes in §4, §6, 7.0 (inv.py, strata.py, horizon.py) and the 7.5 null-dust leading term (INFERENCE). D′ avoids ∂K (§8.4), so 7.5 is not needed. On the cone, 7.4/I7–I8 replace 7.0.
**10.3 Hand steps (audited by AuditN2 at the hand level, N13, with fix R1 applied).**
- (H1) Domain geometry: §2.1, §8.1–8.4, §9.1(a)–(e), (h). D′ ⊂ D_R; all of open Γ ⊂ D′; causal convexity ⇒ global hyperbolicity; star-shaped; Bernal–Sánchez ⇒ CauchyTime chart on ℝ⁴; the beyond-cone layer L_κ.
- (H2) Γ: null geodesic by conformal invariance; achronal in (D′, g) because it is a Minkowski null segment; u|_Γ = Cv(1 − v) (I3 at w = y = 0). Completeness and the ANEC value are Lean (GammaGeom).
- (H3) The uniform vertex control: 9.2′ and 9.3, the step to audit line by line. The ingredients are the G = dilation × SO(2,1) reduction onto the compact link, the timelike Y_∥ bound μ‖Λ‖ ≤ c₁|X|, the jet bound C₁, the remainder C₂C₁², the Schur step at the type-II horizon with s₀ from I5, the ℝ × H³ end with I8, and the order of constants.
- (H4) Core: the open-condition neighbourhood of the compact middle of Γ (I4 + ClauseGamma), D′_κ → Γ̄ as κ → 0 (9.4).
- (H5) Negative type: Theorem W (m2gh.md §20.2, kernel corner-w + hand; audited earlier) applied on the connected D′, with ANEC < 0.
**10.4 Unproved implications.** None known in the chain for the existence statement "∃ κ > 0: (D′_κ, g) satisfies WEC of Ein − ⁽³⁾H with A_gh, Γ complete achronal, ANEC < 0".
- The constants δ₀, κ₀ are not computed. They are finite by compactness, with uniformity proved in 9.2′.
- Open and not claimed: W_R on the full D_R (strata ∂K at the eigenvalue level, the cone where f is small; §8 (iii)) and the physical reading (D′ is extendible and not null-complete, §2 caveat).
