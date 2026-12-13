# small8.md — literal rung R1 = A_small ∧ A_complete and restated rung R2 = A_small⁺ ∧ A_complete (task #284, SmallE; successor of small7.md; plane part by SmallD #285 / SmallC #305; auditor AuditH)

Tags as decisions.md item 2. Units 8πG = 1, signature (−+++), T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H, E := Ein − T^Q (= S_cl on shell).
g = ψ⁻²η, η = −2ds du + dx² + dy². R1 := literal A_small(c) ∧ A_complete (Lean predicates). R2 := R1 ∧ |β||R| ≤ c (A_small⁺).
Labels: [R1] literal, [R2] restated, [frame] chart-frame smallness (clause of A_bdd′), [sym] symmetry-restricted.

## 0. Verdict (per rung and sign sector)
| members | rung | α>0,β>0 | α>0,β<0 | α<0,β>0 | α<0,β<0 | level |
|---|---|---|---|---|---|---|
| plane-symmetric [sym] | R1, c₀ = 3/20 | TRUE | TRUE | TRUE | TRUE | Theorem Q + Corollary (small7 D10, AuditH SOUND #1465); kernel FORMAL `anec-small-planeq` (plain 158, paranoid 159; small9.md) |
| plane-symmetric [sym] | R2, c₀ = 3/20 | TRUE | TRUE | TRUE | TRUE | monotone from R1 (A stronger); on complete plane members R1 ⟹ \|β\|\|R\| ≤ 12c, so R2 adds nothing there |
| axis β = 0 (α > 0 and α < 0), ANY member | f > 0 on Γ alone (A_small(c), c < 3, suffices) | TRUE on the axis | — | TRUE on the axis | — | item 5: existing FORMAL `comp_kernel` at β = 0 + Small2's identity; no symmetry, no global hypothesis |
| transversally periodic, [frame] c₀ = 1/9 | Theorem P (item 2) | TRUE | TRUE | TRUE | TRUE | kernel FORMAL `anec-small-avg` (plain 165) + FORMAL identity (`anec-small-bdd-2` (1)) + hand bridge (AuditH SOUND #1622) |
| general conformally flat | R1 | OPEN | OPEN | OPEN | OPEN | obstruction item 4 |
| general conformally flat | R2 | OPEN | OPEN | OPEN | OPEN | item 4: R2 bounds only Re of a complex Ricci pair; none of the obstruction terms |

1. **Plane symmetry: both rungs TRUE and rigid, uniform c₀ = 3/20, every (α, β ≠ 0) [R1, R2; sym].** Not my work:
   SmallD's Theorem Q (completeness closes the complex-pair loophole: |β||N| ≤ c, F ≥ 1 − 7c/3), SmallC's Lean kernel.
   So spec item (1) is answered: NO plane-symmetric literal violator exists; spec item (2), plane part: done with a
   uniform constant under R1 itself. The restatement A_small⁺ is not needed in plane symmetry.
   [R2, sym] line-local form (hand, 2 lines, on the FORMAL kernel): if A_small⁺(c) holds only ON a complete null
   line Γ normal to the planes, then |β||N| = |β||R/6 − λ⊥| ≤ 7c/6, |β||λ⊥| ≤ c, f ≥ 1 − c/3, and clause (3) of
   `anec-small-planeq` with c′ := 7c/6 ≤ 3/20 gives ψ constant on Γ: **uniform c₀ = 9/70, every (α, β), no
   A_complete and no hypothesis off Γ** (what A_small⁺ buys: Small's original "smallness on the line alone" form;
   under literal A_small that form is unproved, since F is not bounded pointwise (small7 D10.3(i)), and Theorem Q
   uses completeness of the transverse null family instead).
2. **THEOREM P / B⁺⁺ (non-symmetric; nonlinear replacement of the cut-off in Theorem B) [frame].** N = {u = u₀} a full
   null hyperplane, v := ψ_s, D := ψ²v², and Sk, G = ψ³v g₁, g₁ := 6f − 4β(ψΔ⊥ψ − h + vq), U = ψ⁴f, J, B as in
   `anec-small-bdd-2` clause (1) (FORMAL identity Sk = ∂_sG − ∂_s²U + div⊥J − (6f − 4βB)D). For a transverse weight
   ω = e^{4a(x⊥)}: **ωSk = ∂_s(ωG) − ∂_s²(ωU) + div⊥(ωJ − 2βψ⁴v²∇ω) − ωC_a D**, C_a as in small7 D8 (VERIFIED §6 (b)).
   With 𝒰 := ∫ωU, 𝒢 := ∫ωG, 𝒟 := ∫ωD, 𝒴 := 𝒰′ − 𝒢 (integrals over the transverse plane, or over a period cell with
   a ≡ 0): Sk ≥ 0, C_a ≥ δ, zero transverse flux ⟹ **𝒴′ ≤ −δ𝒟**; g₁² ≤ K²f ⟹ **𝒢² ≤ K²𝒰𝒟** (Cauchy–Schwarz). Then
   W := 𝒴/𝒰^{1/2} obeys dW/dΛ ≤ −((8δ − K²)/(16δ))W², dΛ := ds/𝒰^{1/2} (the quadratic form
   δγ²/K² + Wγ/2 + W²/2, γ = 𝒢/𝒰^{1/2}, has minimum W²(1/2 − K²/(16δ))). Kernel (Lean, item 3): K² < 8δ and
   ∫ds/𝒰^{1/2} = ∞ at both ends ⟹ 𝒟 ≡ 0, i.e. **ψ_s ≡ 0 on N**. (Plane-symmetric check: 𝒴 = −ψ²fZ·|cell|, the
   Riccati of small.md; exact values K² = g₁²/f ≈ 36, δ ≈ 6.)
   NEW relative to Theorem B/B⁺: (i) no bound on any derivative; (ii) ψ may GROW along the generators up to the
   completeness borderline (only ∫ds/(∫ωψ⁴f)^{1/2} = ∞ is used; the linear cut-off c(ks) caps at ψ ≲ |s|^p, p < 1/4);
   (iii) the hypothesis list is complete (AuditH's objection to B⁺, #1385: the transverse flux).
   **Theorem P (periodic).** ψ periodic in x⊥ under a rank-2 lattice (cell C), a ≡ 0: the flux term integrates to
   zero exactly. Hypotheses on N: Sk ≥ 0; 6f − 4βB ≥ δ; g₁² ≤ K²f, K² < 8δ; ∫₀^{±∞}ds/(∫_Cψ⁴f)^{1/2} = ±∞. Then ψ_s ≡ 0.
   **Rung A_per(c)** := g = ψ⁻²η on ℝ⁴, ψ periodic under two translations spanning a spacelike plane Π; smallness
   clause of A_bdd′(c) (|α||R| ≤ c, |β|(15ψ|D²ψ|_op + 6|Dψ|²) ≤ c); averaged completeness on every null hyperplane
   normal to the two null directions ⊥ Π. For c ≤ 1/9: δ = 6 − 6c, |g₁ − 6f| ≤ 2c/3, K² ≤ (6 + 8c/3)²/(1 − c/3) =
   41.17 < 8δ = 42.67 ⟹ ψ_s ≡ ψ_u ≡ 0 ⟹ ψ(x⊥) periodic, bounded with all derivatives ⟹ flat by Theorem B (FORMAL
   kernel). **MC[T_anom α β, A_per(1/9)] TRUE, rigid, every (α, β).** Averaged completeness holds as soon as
   ∫min(1, ψ⁻²)ds = ∞ at both ends of ONE generator of N (max_Cψ ≤ ψ(·, x₀) + G·diam C, G² = c/(6|β|)).
   **B⁺⁺ (weighted, non-periodic), hand; INFERENCE until audited.** Same conclusion if a ∈ C²(ℝ²) has C_a ≥ δ on N,
   K² < 8δ, averaged completeness, and (H3): for every compact s-interval I, ∫e^{4a} sup_I(ψ⁴ + |∂_sU| + |∂_s²U| + |G|
   + |∂_sG| + D + |Sk|) d²x⊥ < ∞ and liminf_ρ ∫_I∮_{|x⊥|=ρ}|e^{4a}J − 2βψ⁴v²∇e^{4a}| = 0. This is the corrected B⁺.
   LIMIT: C_a ≥ δ with an s-independent a forces sup_s|β|ψ²(|Δ⊥a| + |∇⊥a|²) small: ψ bounded along the generators
   unless a ≡ 0. Scaling weights ω(x⊥/ℓ(s)), ℓ ∝ ψ: the error (C_k²K²/2δ)(ℓ′/ℓ)²𝒰 ≈ 243·D against a good term ≈ 3.5·D
   (k = 4, hand): fails by a constant, not by scaling.
3. **Lean kernel FORMAL: project `anec-small-avg`, root `AvgRiccati.avg_riccati`.** Challenge sha256
   d59904c990922945e6187cc98776b5cd2d14fe75f9482cb822fbf3bf72af44bb (44 lines; AuditH SOUND #1622 for the exact
   text), proof_submit_lemma accepted (axioms propext, Classical.choice, Quot.sound), **proof_verify plain id 165
   accepted, exit_code 0** (nanoda, lean-default), solution sha256
   a2b66d1c4cd98c2a376e0d222d4e64de7de399b49080a49110331e5a4a59b6ce (241 lines, import Mathlib; copy
   /tmp/r2_284/main.lean). Paranoid / final-source re-check: AuditH, queued.
   Clauses: (1) U > 0, D ≥ 0, U′ = Y + G, Y′ ≤ −δD, G² ≤ K²UD, K² < 8δ,
   ∫₀^s U^{−1/2} onto ℝ ⟹ Y ≡ 0 ∧ G ≡ 0 ∧ D ≡ 0. (2) satisfiable (U = 1). (3) completeness cannot be dropped:
   U = D = e^{2s}, G = 6e^{2s}, Y = −4e^{2s}, δ = K = 6. Proof: `riccati_weight` (verbatim from `anec-small-plane`)
   for w = Y/√U, a = 1/√U; the inequality is 16δ²UD + 8δYG + K²Y² ≥ 0 ⟸ K²(…) ≥ (4δG + K²Y)².
   LEVELS: Lean = the 1-D step. NOT Lean: clause (1) of `anec-small-bdd-2` is the FORMAL jet identity; the weighted
   form (sympy §6 (b)); differentiation under the integral over a compact cell, Cauchy–Schwarz, periodicity (hand).
4. **General members: exact remaining obstruction [R1 and R2], all four sign sectors.**
   (a) Invariant NEC (audit-D §3.1; AuditH #1151): for null k, **E(k,k) = (f − (2β/3)R)R_kk + β|Ric(k)|²_g − ∇_k∇_kf**.
   If Ric is ℝ-diagonalisable (eigenvalues λ₀ timelike, λ_j): R_kk = Σ_jκ_j, κ_j := (λ_j − λ₀)(k^j)², and
   E(k,k) = Σ_j F_jκ_j − f_λλ, F_j := f − (2β/3)R + β(λ_j + λ₀). R1 and R2 give |F_j − f| ≤ 14c/3 but NOT
   |Σ_j(F_j − F̄)κ_j| ≤ Cc|R_kk|: the κ_j have no common sign and are unbounded under boosts of k against the
   eigenframe. Equality holds iff k lies in an invariant 2-plane (all proved classes: plane, FRW_k, A_L, static
   spherical) or the boost is bounded (frame rungs). With a complex pair μ ± iν (R = 2μ + λ₃ + λ₄) R2 bounds μ only;
   ν = |R_kkR_ll|^{1/2} stays free.
   (b) Even on such geodesics f_λλ ≤ Fκ with a free F ∈ [1 ± 5c] is not rigid (small6 §2): a proof needs F_λ, i.e.
   τ_λ = transverse divergence of P(k,·) + terms ∝ θ, κ (Cotton-flatness; small6 item 4). It is removed only by
   integrating over a transverse section (item 2), which needs chart-frame control of B = 7τ + P(k̂,l̂) + 5N + (15/2)h
   (N = η(dψ,dψ), h = |∇⊥ψ|²: not curvature) and of the growth of ψ along generators.
   (c) Gradient: **d(N/ψ) = 2P(∇ψ,·)** (VERIFIED §6 (e)); along a null geodesic with θ ≠ 0, m := N/θ obeys
   m_λ = 2P(k, l_ξ), l_ξ the null direction of span(k, ∇ψ). Theorem Q is the case 2P(k,l_ξ) = −2N − λ⊥ (τ = −N: the
   conformal gradient IS curvature in plane symmetry). In general N is chart-gauge (inverted flat regions) and
   completeness gives only |θ| ≤ (sup_Γ|R_kk|/2)^{1/2} on Γ, with R_kk again unbounded under R1/R2 (null-dust parts).
   So: SmallD's question "A_small ∧ A_complete ⟹ |β||η(dψ,dψ)| ≤ Cc for non-symmetric members" has no proof by
   the Theorem Q mechanism; OPEN, and it is not the only missing input (item 2 LIMIT).
5. **Axis β = 0 (every α): TRUE for every conformally flat member, no symmetry, no global hypothesis (kernel already
   FORMAL; possibly known to lanes RO/FEFF for FRW).** At β = 0: S_cl(k,k) = fκ − f_λλ on every null geodesic
   (Small2's identity, VERIFIED ×3) and θ_λ = −θ² − κ/2. Clause (1) of `anec-small-plane` (`comp_kernel`, plain 88)
   with β := 0, τ := A := B := 0 (its compensator hypothesis reads 0′ = 0) gives: T ≥ 0, f > 0 on a complete Γ ⟹
   θ ≡ 0, κ ≡ 0, f′ ≡ 0 on Γ, anec = 0. Equivalent hand form: Ψ := ψ/√f is convex on the η-line
   (2f^{3/2}ψΨ″ = ψ²E(n,n) + (3/2)ψ²f′²/f) with ∫Ψ⁻²dσ = ∞ at both ends, hence constant. So
   **MC[T_anom α 0, A_small(c)] is TRUE for every c < 3 (f ≥ 1 − c/3 > 0), without A_complete**; c = 3 is the M2
   witness value |α||R| = 3. **For β ≠ 0 the literal rung is OPEN for every α, α = 0 included** (small2's α = 0
   theorem needs ψ, ∇ψ bounded and F ≥ F₀ in a chart frame; item 4(a) is a pointwise loophole at α = 0).
6. **Null-Killing class (b) g = ψ(u,x⊥)⁻²η (where the boost loophole and RefD's waves live) [R1 = R2 up to 4c].**
   VERIFIED (§6 (c),(d)): E(∂_s,·) = 0; g⁻¹Ric has the real eigenvalues λ_su = ψΔ⊥ψ − 3h (double) and those of
   2ψD²⊥ψ + λ_su; so literal A_small(c) ⟺ transverse bounds |β|ψ|D²⊥ψ| ≤ c, |β|h ≤ c, |β||R| ≤ 4c, and on the
   hyperplanes s = const the coefficients of item 2 are LITERAL: 6f − 4βB ≥ 6 − 82c, |g₁ − 6| ≤ 14c (q = ψ_s = 0).
   𝒫₂ := ψ(u,x): **𝓔₂ = 2B′ψH₂ − Hess_wf − 4βψ²det(H₂) e_u⊗e_u**, B′ = f + 2βψ_x², H₂ = D²_{(u,x)}ψ; NEC ⟺ 𝓔₂ ⪰ 0;
   α = 0: NEC ⟺ ψ convex in (u,x) ⟹ flat on complete members.
   **THEOREM E [R1; class (b); β < 0] (hand + FORMAL kernel + FORMAL identity; AuditH SOUND per step, #1635).**
   g = ψ(u,x⊥)⁻²η with the conformal image containing the full null hyperplane {s = s₀} (all u ∈ ℝ, all x⊥: "class B
   on the hyperplane", NOT implied by A_complete), literal A_small(c), c ≤ 1/200, S_cl(∂_u,∂_u) ≥ 0 on it, and
   **sup_uψ(u, x₀) = M₀ < ∞ on ONE generator**. Then
   ψ_u ≡ 0. Proof: ψ ≤ M₀ + G₀r, G₀² = c/|β|, r = |x⊥ − x₀|. Weight ω = (1 − ε²r²)₊⁴ (C³, compact support: no
   integrability or flux hypothesis). Weighted identity with C_ω = 𝔠 − 2β(ψ²Δω + 10ψ∇ψ·∇ω)/ω; for β < 0 the edge
   term 8|β|k(k−1)ε⁴r²ψ²φ⁻² (φ = 1 − ε²r², k = 4) has the GOOD sign and absorbs half of the cross term (AM–GM):
   C_ω ≥ 6 − 82c − 132c·k/(k−1) − 16|β|k(k+1)ε²M₀²/(k−1) = 6 − 258c − O(ε²). So 𝒴′ ≤ −δ𝒟, δ → 6 − 258c;
   K² ≤ (6 + 14c)²/(1 − c/3) = 36.9 < 8δ = 37.7 at c = 1/200; 𝒰 ≤ const (averaged completeness is automatic);
   kernel `anec-small-avg` ⟹ ψ_u ≡ 0 on r < 1/ε; ε → 0.
   Corollary [R1; 𝒫₂; β < 0] (AuditH SOUND #1635): literal A_small(1/200) ∧ A_complete ∧ ψ(·, x₀) bounded ⟹ ψ = ψ(x),
   plane-symmetric (static), flat by Theorem Q's rung.
   Tilted lines (reduction written out; hand, not audited): L_m: u′ = u, x′ = x − mu, y′ = y, s′ = s − mx + m²u/2
   has −2ds′du′ + dx′² + dy′² = −2ds du + dx² + dy² (expand), so it is an η-isometry; ψ̃(u′,x′,y′) := ψ(u′, x′ + mu′, y′)
   is again s′-independent; A_small, NEC and the hypothesis on the hyperplane are chart-independent; the null line
   x = x₀ + mu, y = y₀ is the generator x′ = x₀ of the new chart. Hence "one generator" may be ANY null line not
   parallel to ∂_s, with conclusion ψ = Ψ(x − mu, y) (𝒫₂: a static plane profile in the rotated chart, then flat).
   Slow growth (hand, not audited): on a finite interval the same Riccati gives |W| ≤ 2/(κ·Λ-distance to the ends);
   with ε = ε_U ∝ 1/(|β|^{1/2}M_U), M_U := sup_{|u|≤U}ψ(u,x₀): 𝒰^{1/2} ≲ M_U^{5/2} (one transverse variable) resp. M_U³
   (two), so ∫_{|u|≤U/2}𝒟 ≲ M_U⁵/U resp. M_U⁶/U: **ψ(u,x₀) = o(|u|^{1/5}) (𝒫₂) or o(|u|^{1/6}) (class (b)) suffices**;
   completeness allows |u|^{1/2}. The same compact weight gives the general β < 0 form of B⁺⁺ without (H3): N a
   full hyperplane, 6f − 4βB ≥ 𝔠₀, |β||∇⊥ψ|² ≤ c₁ on N, K² < 8(𝔠₀ − 176c₁), ψ bounded on one generator ⟹ ψ_s ≡ 0 on N.
   **So for β < 0 a class-(b) violator must have ψ unbounded on EVERY non-Killing null line.** β > 0: the edge term
   has the bad sign, compact weights fail; with ω = (1 + ε²r²)⁻⁴ and (H3): C_a ≥ 6 − 562c − O(ε), c ≤ 1/400
   (INFERENCE; the missing a-priori bound is the transverse growth of ψ²ψ_u², RefD's mechanism).
   Growth along a generator (hand, not audited): with p⃗ := ∇⊥ψ, Σ = 4|p⃗_λ|², so f_λλ ≤ Aκ + 4β|p⃗_λ|², |p⃗| ≤ G₀,
   A ∈ [1 ± 19c/3]; for β ≤ 0, on a complete end where κ has one sign ψ is bounded (κ ≥ 0: ψ convex in u; κ ≤ 0:
   Q := f_λ + 2A₋θ is non-increasing with Q_λ ≤ −(Q − f_λ)²/(2A₋), so Q ≥ 0 and ψ ≤ ψ(λ₀)e^{c/(3A₋)}). Unbounded
   growth needs infinitely many sign changes of ψ_uu with A − f = −2βW oscillating in phase (pumping), i.e. a
   transverse standing wave of θ with k⊥² ≳ 3/(2|β|); on its nodal generators there is no pumping. Not a proof.
   (ii) Every non-constant
   slice u = u₀ is a static NEC profile with an AdS-like incomplete end (small.md Riccati); formal asymptotics at an
   end ψ ≈ a(u)(x − x₊(u)): 𝓔_ux → 2aa′x(1 + 2βa²), 𝓔_xx → 0, 𝓔_uu → −2Aa²x x₊″ + O(x²a′, x²a″), so NEC forces
   a′ = 0 and x₊″ ≤ 0, and then the lines x = mu, m > sup x₊′, are incomplete. Not a proof (the scalaron f is not
   controlled at the end; α > 0 oscillating ends as in small4 item 1). No violator constructed; no search run.

## 1. Audit record (spec item 3)
AuditH #1385 on SmallD's request 3: D3 K-static reduction PASS (K = −1, generic Φ; K = +1 not checked); D5 Theorem D′
SOUND (c ≤ 1/42); D4 Lemma K SOUND (caveat: "every complete member is a violator" needs R_kk integrable; achronal on
D₃ = H³); D4(a) NOT audited; D7 identities PASS, loophole real for the Riccati proof alone (c₀ = 1.455/(|β/α| + 6.49));
D7.2 family ψ⁻² = A + B NOT audited (superseded by Theorem Q); D8 formula C_a PASS, Theorem B⁺ NOT passed (transverse
flux hypothesis missing) — repaired in item 2 (B⁺⁺, hypothesis (H3)). AuditH #1465: Theorem Q SOUND.

## 2. What Theorem P does and does not say
- It is a hyperplane-local rigidity statement like Theorem B; the rung A_per is true by collapse to flat members.
- Not literal: the coefficient 6f − 4βB and K involve chart-frame quantities (h, vq); under R1/R2 they are controlled
  only in class (b) (item 6), where transversally periodic members are already flat slice by slice (small4 item 2).
- Not a statement about quantum fields (decision 7).

## 3. Dead ends (this task)
- Spherical analogue of Theorem Q (ψ(t,r)): τ = (1 + 2ψ²𝑟_s𝑟_u)/𝑟², 𝑟 = r/ψ; the monotonicity of |τ| fails in the
  untrapped positive-mass zone 0 < 𝑟²τ < 1 (areal radius below (|β|/ν)^{1/2}) and the geodesic changes null family at
  the centre. Not pursued (Main: symmetry-restricted work stops).
- Weights adapted to ψ along the generators (ω(x⊥/ℓ(s)), ψ^{−m}): constant-factor failure (item 2 LIMIT); ψ^{−m}
  reintroduces the free scalaron term ψ^{3−m}vf_s (small5 §2).
- Null cones instead of hyperplanes: a cone is a hyperplane of an inverted chart, where the gradient part of B is
  large at zero curvature; no gain.
- Static two-variable profiles with unbounded ψ (class (b) after ψ_u ≡ 0, two transverse variables): still OPEN
  (small7 §0 item 4).

## 4. HANDOVER / next steps
(a) `anec-small-avg` is locked and verified (plain 165); AuditH's paranoid is queued. (b) Class 𝒫₂ = ψ(u,x) is the
smallest undecided class containing the boost loophole. Known now: β < 0: a violator has ψ unbounded (faster than
|u|^{1/5}) on every non-Killing null line (Theorem E); β > 0: the same under (H3), i.e. unless ∫ψ²ψ_u²du grows
faster than every power across the generators (boost growing transversally: RefD's mechanism with bounded ψ).
To decide it: prove that a complete member has one null line with ψ = o(|u|^{1/5}) (growth lemma + nodal generators
of the pumping wave, item 6), or construct the pumping member; for β > 0 find an a-priori transverse bound from the
cross condition 𝓔_ux² ≤ 𝓔_uu𝓔_xx (it is what forces a′ = 0 at AdS-like ends; averaged formula for ψ = xP(ln x):
⟨𝓔_xx⟩ = −2⟨Ṗ²⟩ − 4α⟨P²P̈²⟩ − 4β⟨P²Ṗ²⟩ + (12α − 4β)⟨PṖ³⟩ − ((8α+4β)/3)⟨Ṗ⁴⟩, VERIFIED c.py; INFERENCE: negative for
α > 0 at small c, so α > 0 log-bounded ends are exact AdS). (c) General rung: any proof must control β|Ric(k)|² under
boosts (item 4(a)); any violator must have β ≠ 0, Ric not ℝ-diagonalisable-with-bounded-boost along Γ, and ψ
unbounded on a generator of every null hyperplane through Γ in every conformal chart (β < 0), resp. (H3) failing.
Strategies tried and why they fail: §3; small6 §2-3; small7 D9.

## 5. Final lines
[R1, sym] plane-symmetric members: MC TRUE, rigid, c₀ = 3/20, every (α, β ≠ 0): Theorem Q (SmallD) + FORMAL kernel `anec-small-planeq` (SmallC).
[R2, sym] the same (monotone); A_small⁺ is implied by R1 on complete plane-symmetric members.
[literal, general] β = 0: MC[T_anom α 0, A_small(c)] TRUE for every α and c < 3, any conformally flat member, no A_complete (FORMAL `comp_kernel` at β = 0 + Small2's identity; AuditH SOUND #1622). β ≠ 0: R1 and R2 OPEN in all four sign sectors (and at α = 0); obstruction item 4.
[frame] Theorem P: transversally periodic hyperplanes, growth along generators allowed: TRUE, rigid, c₀ = 1/9; kernel FORMAL `anec-small-avg` (plain 165), identity FORMAL, bridge hand (AuditH SOUND). B⁺⁺ (weighted): hand, INFERENCE.
[R1 = R2, null-Killing class, β < 0] Theorem E: literal A_small(1/200), full null hyperplane in the chart image, and ψ bounded on one generator ⟹ ψ independent of the generator parameter (one transverse variable + A_complete: flat); hand + FORMAL kernel `anec-small-avg` + FORMAL identity; AuditH SOUND per step (#1635).

## 6. Checks (math_python; /tmp/r2_284/a.py, b.py, c.py; kept for the audit)
c.py: ψ = xP(ln x): `E_xx depends on x explicitly: False`; `<E_xx> - formula: 0` (P = (1/3)(1 + cos(3t)/7), exact
period average, symbolic α, β); exact AdS-like end ψ = a(u)x: `E_xx = 0`, `E_ux/x = 2(2βa² + 1)aa′`,
`E_uu/x² = 2a(a″ + 2βa²a″ + 2βaa′² − 12αaa′²)`.
a.py (ψ(s,x,y), free q, f; symbolic β): `(a) Theorem B jet identity residual: 0`; `(b) weighted identity residual: 0`
(ω = e^{4a(x,y)}, C_a of small7 D8); `(b2) U_s-G-psi^2 f Z: 0` (Z = σ_f + 2θ − (4β/f)θ(ψΔ⊥ψ − h + vq)).
b.py (closed chart formula ψ²E(n,n) = 2(f − 2βW)ψψ_nn − (ψ²f_n)_n + 4βψ²(Hη⁻¹H)_nn of small7 D1, AuditH #1385):
`(c) E2_s. components: [0, 0, 0, 0]`; `(c) charpoly - (lsu-lam)^2 det(2 psi D2perp psi + lsu - lam): 0`;
`(c) E2_uu - [2A psi psi_uu + 4b psi^2|grad_perp psi_u|^2 - (psi^2 f_u)_u]: 0`;
`(d) P2 block - (2B' psi H2 - F - 4b psi^2 det H2 e_u e_u): Matrix([[0, 0], [0, 0]])`; `(d) y-row of E2 (uy, xy): 0 0`;
`(e) d(N/psi) - 2 P(grad psi,.): [0, 0, 0, 0]`; `(f) H-form minus P-form on null n: 0`
(2(f − 2βW)ψH + 4βψ²Hη⁻¹H = 2(f − βR/3)ψ²P + 4βψ⁴Pη⁻¹P on null vectors, P = H/ψ − Nη/(2ψ²)).
Lean scratch (src/Scratch_r2_avg.lean): 0 errors, 0 warnings, 0 sorry, 6.9 s; `#print axioms`: propext, Classical.choice, Quot.sound.
