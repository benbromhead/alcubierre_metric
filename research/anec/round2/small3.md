# small3.md — MC[T_anom, A_small ∧ A_complete] for αβ ≠ 0, and the FRW_k bridge constants (task #119, Small3; auditor RefD)

Tags as decisions.md item 2. Units 8πG = 1, signature (−+++), T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H, E := Ein − T^Q (= S_cl on shell).
Along an affinely parametrised null geodesic (tangent k, ′ = d/dλ, null frame k, l, e_A with g(k,l) = −1):
f := 1 − (α/3)R, τ := screen trace of the Schouten tensor = R_kl + R/3, F := f − 2βτ, Σ := Σ_A R_kA².

## 0. Verdict
1. **FRW_k bridge constants (Main's addendum; RefD #517). Hand proof + VERIFIED (math_python /tmp/r2_119_a.py, deleted).**
   Small's c0 = 1/9 IS supported for k = ±1 once the bounds are optimised jointly; RefD's 9/91 (k = +1) is valid but cruder.
   **k = +1: c0 = 45/383 ≈ 0.1175. k = −1: c0 = 9/35 ≈ 0.2571. k = 0: 9/11 (FORMAL, plain 79).** Hence c0 = 1/9 works for
   every k. Derivation in §1. Lean for the bridge: not done (lower priority than αβ ≠ 0, per Main).
2. **Rigidity reformulation (hand proof, kernel = round-1 `riccati-focusing` + hand bridge; NEW).** For every g with
   `ConfFlat g` (g = Ω²φ*η on the chart, φ a local diffeomorphism):
   (a) every null geodesic of g is `Achronal` (φ maps it into one straight η-null line, φ maps the x⁰-future cone of g
   to one η-cone everywhere, and an a.c. a.e.-future-timelike η-curve joins only timelike-separated points);
   (b) along every null geodesic Γ, with ω := ln Ω∘Γ and θ := ω′: R_kk = −2θ′ − 2θ² (θ is defined on all of ℝ);
   (c) if Γ is complete and R_kk integrable, then θ → 0 at ±∞, θ ∈ L², and **anec = ∫R_kk dλ = −2∫θ² dλ ≤ 0**, with
   equality iff Ω is constant along Γ.
   Hence for EVERY admissibility A: **MC[T_anom α β, A] ⟺ every (g, S) admitted by (T_anom α β, A) has Ω constant along
   each of its complete null geodesics with integrable S_kk.** The rung is a Liouville/rigidity theorem for the
   inequality system "E(n,n) ≥ 0 for all null n" on conformally flat metrics; a disproof needs ANY non-flat admitted
   spacetime with one integrable complete null geodesic along which Ω varies (no achronality or sign tuning needed).
3. **Exact along-line budget (hand, from RefD's VERIFIED identity audit-D §3.1; every conformally flat g, every Γ).**
   E_kk = F R_kk + (α/3)R″ + βΣ (since g^{ce}R_kcR_ke = −2R_kkR_kl + Σ), hence, when f′/F → 0 at both ends,
   **anec = ∫E_kk/F dλ + ∫f′F′/F² dλ − β∫Σ/F dλ**, F′ = f′ − 2βτ′.
   Consequences: (i) for αβ ≠ 0 pointwise NEC on Γ alone never forces anec ≥ 0 (take 2βτ′ = (1+μ)f′, μ > 0: the
   middle term is −μ∫f′²/F²); (ii) α = 0: f′ = 0 and β < 0 gives anec ≥ 0 at once; (iii) with R_kl′ = 0 the budget is
   (α(α+2β)/9)∫(R′/F)², negative exactly on {α(α+2β) < 0} ⊃ RefD's wedges {α<0, β>(3/4)|α|} and {α>0, β<−(3/2)α}.
4. **Second order about Minkowski under A_complete, ALL sectors: rigid, no boundedness of V needed, PROVIDED the
   first-order field has bounded first derivatives in the chart frame (hand).** With
   V_L(x⊥) := ∫_{−L}^{L} w₁,s² ds the second-order NEC integrated over [−L, L] gives βΔ⊥V_L ≥ 3V_L − K, with K
   bounded uniformly in L and x⊥ (the boundary term [∂_sũ₂] is bounded above exactly when the parallel lines are complete,
   cf. 2(c)); V_L is bounded for each L, so the quadratic-penalty maximum principle on ℝ² gives V_L ≤ K/3 uniformly,
   hence V bounded, hence V ≡ 0 (β > 0: Small's Liouville; β < 0: superharmonic). This removes small2 §2's caveat.
   In the u-independent class (null Killing vector ∂_u) the first-order field is, at each s, a bounded solution of
   (1 + αΔ⊥)w₁ = 0, so V is the Fourier transform of a compactly supported distribution (band-limited, polynomial growth)
   and βΔV ≥ 3V forces V ≡ 0 for every s-dependence.
   CAVEAT: A_small is boost-invariant (eigenvalues). It bounds |w₁| (R⁽¹⁾ ∝ w₁/α) but NOT ∂w₁: a highly boosted
   scalaron wave (p timelike, p·p = −1/|α|, huge components) has small eigenvalues. So V_L need not be bounded for fixed
   L under literal A_small, and the step "V_L bounded" needs a frame bound (reading A_small^frame: chart-frame components
   of Ric ≤ c/|β|). Single boosted plane waves are flat FRW in a boosted chart (Small: rigid); a violator of this kind
   would need superposed waves whose boost grows exponentially transversally in EVERY null direction's hyperplane.
5. **Caveat on the Lean predicate A_small (RefD wording (a), made concrete).** It bounds only REAL Ricci eigenvalues and R.
   For u-independent g = e^{2w}η the eigenvalues are −R_us (double) and those of the transverse block: A_small constrains
   only the transverse 2-jet of w; R_ss, R_sA (all s-derivatives) are unconstrained. No violator exploiting this was
   found: the second-order obstruction of item 4 is independent of the s-frequency (§2).
6. **αβ ≠ 0 non-perturbatively: OPEN (not terminal).** Evidence for TRUE: items 2-4, Small's FRW_k and plane theorems.
   Exact obstruction: τ′ (the null derivative of the screen Schouten trace) enters the budget absolutely, not relatively
   to θ; by Cotton-flatness τ′ = transverse divergence of P_kA (+ terms ∝ θ), so only a transverse averaging argument
   can control it, and the averaging weights are not constant non-perturbatively (small2 §3).

| class | A | verdict | level |
|---|---|---|---|
| FRW k = +1 / k = −1 | A_small(c), c ≤ 45/383 / 9/35 | TRUE | kernel FORMAL (small.md clauses 5-7), bridge hand + numerics (§1) |
| any T_anom member, any A | — | MC ⟺ rigidity on complete integrable null geodesics; anec ≤ 0 always | hand + round-1 kernel |
| αβ ≠ 0, conformally flat | A_small ∧ A_complete, 2nd order | TRUE (rigid), all sectors | hand |
| αβ ≠ 0, conformally flat | A_small ∧ A_complete | OPEN | — |

## 1. FRW_k bridge (hand; numbers VERIFIED)
A_small(c) on FRW_k ⇔ |α|·6|Y+2X| ≤ c, 3|β||X+Y| ≤ c, |β||3X+Y| ≤ c (Ricci eigenvalues 3(X+Y), 3X+Y; small.md script b).
Hence f ≥ 1 − c/3 and |β||X| ≤ 2c/3 (X = ((3X+Y) − (X+Y))/2; tight). Write b = |β|, C = 2c/3, h = |H|, p = 1/a.
- k = +1: X = h² + p², so bh² ≤ C, bp² ≤ C pointwise and bM² ≤ C for M := sup|H|. Lemma (RefD #517): a solution ν of
  ν̇ = −(1+ν²)/a on all of ℝ has |n| ≤ M (n = ν/a obeys ṅ = −1/a² − n² − nH: n > M blows up backward, n < −M forward).
  AK = h²/3 + 2p² − (2/3)Hn + n² ≤ h²/3 + 2p² + (2/3)h√(C/b) + C/b; maximising over h² + p² ≤ C/b gives
  b·AK ≤ (46/15)C (interior maximum at p² = (24/25)C/b). AK ≥ (2/9)h² + 2p² ≥ 0 (so β < 0 is free).
  BK = (1/3)(h² + 3p² − Hn + n²) ∈ [0, (33/8)C/(3b)]. Conditions 4βAK ≤ f, |4βBK| ≤ f hold if
  (368/45)c ≤ 1 − c/3 and (11/3)c ≤ 1 − c/3, i.e. **c ≤ 45/383**.
- k = −1 (clause (6), ν ≡ 1, n = p): Lemma: a > 0 on ℝ with |X| ≤ M_X ⇒ 1/a² ≤ M_X (sharper than RefD's 2M_X).
  Proof: if 1/a(t₀)² > M_X then H² = X + 1/a² > 0 on the component J ∋ t₀ of {1/a² > M_X}, so a is strictly monotone on
  J; J bounded is impossible (equal values at both ends); on an unbounded end either a → a_∞ > 0 with ȧ → 0 along a
  sequence (then X → −1/a_∞², |X| > M_X) or a → 0 with ȧ² = 1 + a²X → 1 (a vanishes in finite time). ∎
  So bp² ≤ C and b|h² − p²| ≤ C. AK = h²/3 − p² − (2/3)Hp ∈ [−(4/3)C/b, ((2√2−1)/3)C/b], BK = (1/3)(h² − 2p² − Hp)
  ∈ [−(3/4)C/b, (√2/3)C/b]. Conditions: β > 0: (4(2√2−1)/3)(2c/3) ≤ 1 − c/3 (c ≤ 0.51); β < 0: (32/9)c ≤ 1 − c/3;
  |4βBK| ≤ 2c ≤ 1 − c/3: **c ≤ 9/35**.
- Check (math_python, 2·10⁶ random admissible points per case): max b·AK/C = 3.045 (k=+1; bound 46/15 = 3.067), min ≥ 0;
  max |b·BK|/C = 1.369 (bound 11/8); k = −1: max 0.6089 (bound 0.6095), min −1.33331 (bound −4/3), max|·| 0.74995 (3/4).
  At c = 45/383: 4·(46/15)·(2c/3) = 0.960836 = 1 − c/3; at c = 9/35: 4·(4/3)·(2c/3) = 0.914286 = 1 − c/3.

## 2. Notes behind items 2-5 (hand)
- 2(c) proof (θ obeys θ′ = −θ² − R_kk/2). Work in the η-affine parameter σ of φ∘Γ: ψ = 1/Ω, dσ/dλ = ψ²,
  R_kk dλ = 2ψψ_σσ dσ, θ² dλ = ψ_σ² dσ; with P = ψ², G = ψψ_σ: if ∫ψ_σ² = ∞ near σ₊ then G → ∞ and
  (1/G)′ ≤ −1/P + |e|/G², e = ψψ_σσ ∈ L¹, contradicts ∫dσ/P = ∞ (completeness); so ∫ψ_σ² < ∞, G has limits L±, and
  L± ≠ 0 forces either incompleteness or ∫ψ_σ² = ∞. Hence anec = 2[G] − 2∫ψ_σ² = −2∫ψ_σ² dσ = −2∫θ² dλ.
  The inequality anec ≤ 0 is also clause-level in round 1 (`riccati-focusing`, n = 2, q = R_kk, Θ = 2θ).
- 4: the uniform bound uses: for bounded V on ℝ² with βΔV ≥ 3V − K (β > 0), sup V ≤ K/3 (maximise V − δ|x − x₀|²,
  ΔV ≤ 4δ there, let δ → 0); for β < 0 a non-negative superharmonic function on ℝ² is constant.
- 5: for g = e^{2w}η with w_u = 0, g⁻¹Ric is block-triangular in (s; u, x, y): eigenvalues −R_us (twice) and those of
  (R_AB); R_ss, R_sA do not enter. Second-order integrated identity (RefD #432/Small): ∫S⁽²⁾_kk ds = 2βΔ⊥V − 6V, all
  terms scale as A²ω for amplitude A and s-frequency ω, so the loophole does not change the obstruction.

## 3. Dead ends (this task)
- Einstein frame Ψ = ψ/√f: NEC ⇔ 2f^{3/2}Ψ_ss ≥ (3/2)Ψf^{−1/2}f_s² + 4βτψ_ss − 4βψ|∇⊥ψ_s|²; expressing ψ_ss via Ψ leaves
  2βτΨf^{−1/2}f_ss (absolute); substituting f_ss from the NEC identity is circular (κ and f″ are independent on a line).
- Bakry-Émery / weighted null splitting (Case; Woolgar-Wylie): E_kk/F = R_kk − f″/F + βΣ/F is of that type only if F = f;
  F/f − 1 = −2βτ/f varies, leaving −(1/6)f²μ′², μ = 2βτ/(fF): again τ′ absolute.
- AdS-like completions (slab sec²(x/a)η, AdS₃×ℝ covers, Poincaré ends): every transition from a conformal boundary to a
  flat end makes ψ concave on lines crossing it (R_kk < 0 at first order in curvature), not compensable at small c.
- Loophole witnesses (null-type Ricci, plane waves): conformally flat plane waves with NEC are flat along every
  complete integrable crossing line by 2(c) (anec ≥ 0 and ≤ 0).
- One-variable profiles W(p·x): p timelike = flat FRW, p null = conformally flat plane wave, p spacelike = static plane:
  all rigid under A_small (Small; item 5). A violator must depend on ≥ 2 non-null directions.

## 4. HANDOVER (decision 6; task #119 released `open`)
State: §1 FRW_k constants done (hand + numerics; audit pending; no Lean). αβ ≠ 0 rung: OPEN non-perturbatively; the
reformulation 0.2 turns it into a rigidity (Liouville) problem; second order rigid under a frame bound (0.4).
Remaining goals, in order of promise:
(a) PROOF route: on each null hyperplane N, average the exact line identity 0.3 over x⊥ with a cutoff and use the
    quadratic-penalty maximum principle (0.4) non-perturbatively. Needed: an exact transverse-divergence form of
    ∫f′F′/F² − β∫Σ/F (at second order it is 2βΔ⊥V − 4V after the first-order vacuum f′ ≈ 2ψ_s); the non-perturbative
    replacement of "first-order vacuum" is that h := 2ψ − f is null-concave up to O(c)·|curvature| on every line
    (pointwise NEC in all directions). Try the reading A_small^frame first (bounded chart-frame components).
(b) VIOLATOR route under literal (boost-invariant) A_small: superpositions of boosted scalaron waves with transverse
    boost growth (0.4 caveat); check the averaged constraint for lines along every null direction (V̄_n = long-line
    average of (∂_n w₁)² must vanish or grow exponentially on every hyperplane) before building anything.
(c) Lean candidates once (a) or (b) closes: 1-D kernel of 0.2(c) with the equality case (extends round-1
    `riccati-focusing`); the FRW_k bridge algebra of §1 (nlinarith-level) and the k = −1 lemma 1/a² ≤ sup|X|.
Strategies tried and why they fail: §3 (Einstein frame, Bakry-Émery, AdS-like completions, loophole witnesses).

MC[T_anom, A_small(c0) ∧ A_complete]: OPEN for αβ ≠ 0 in every sign sector (TRUE at second order under a frame bound;
equivalent to rigidity of admitted spacetimes along integrable null geodesics); TRUE for α = 0 (small2, FORMAL).
FRW_k: c0 = 45/383 (k = +1), 9/35 (k = −1), 9/11 (k = 0).
