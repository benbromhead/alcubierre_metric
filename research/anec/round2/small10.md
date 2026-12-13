# small10.md — null-Killing class g = ψ(u, x⊥)⁻²η under the literal rung R1 (and R2); task #336, SmallF (auditors AuditH → AuditI)

Tags as decisions.md item 2. Units 8πG = 1, signature (−+++), T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H, E := Ein − T^Q (= S_cl on shell).
η = −2ds du + dx² + dy²; class (b): ψ = ψ(u, x⊥) (∂_s null Killing); 𝒫₂: ψ = ψ(u, x). R1 := literal A_small(c) ∧ A_complete;
R2 := R1 ∧ |β||R| ≤ c. In class (b) R1 ⟺ R2 up to c ↦ 4c (small8 item 6), so every verdict below holds for both rungs.
r := |α|/|β|, c_A(r) := min(3/35, 3/(46r + 20)) (Theorem A's constant). Labels: [R1] literal, [sym] subclass-restricted.

## 0. Verdict (per subclass and sign sector; every row is R1 = R2)
| members of class (b) | α>0,β>0 | α>0,β<0 | α<0,β>0 | α<0,β<0 | level |
|---|---|---|---|---|---|
| bent ψ = F(x + φ(u)) (and ψ(x + φ(s))), φ on ℝ, any φ | TRUE, rigid | TRUE, rigid | TRUE, rigid | TRUE, rigid | α<0: Theorem A (FORMAL `anec-small-complete-3`); α>0: **Theorem A⁺, NEW kernel FORMAL `anec-small-bent-pos` (plain 178, paranoid 179)**; α=0: one line (§1.3); bridges small4 (RefF PASS); assembly AuditI PASS #1897 |
| boost-translation self-similar X_κ: ψ = F(ln u − κx) on u > 0 (⊇ ψ = F(x + φ(u)) with φ′ bounded at one end of an unbounded φ-domain) | TRUE, rigid | TRUE | TRUE | TRUE | §2, Theorem X: no new kernel (both ends seen; plane theorem FORMAL); hand, AuditI PASS #1897 |
| dilation-boost self-similar 𝒮_γ: ψ = u^γΦ(x u^{−γ}), γ ≠ 0 | EMPTY | EMPTY | EMPTY | EMPTY | §3, Proposition S: exact M_uu at x = 0 (sympy) + 2 lines; no completeness needed for 0<γ<1; AuditI PASS #1897 (c < 1 suffices) |
| Jordan ψ = uΦ(x/u − k ln u); e^{mu}Φ(xe^{−mu}); Poincaré ψ = xΦ(u) | EMPTY | EMPTY | EMPTY | EMPTY | §3.2 (i)-(iii): sympy + hand on the FORMAL kernels; AuditI PASS #1914 |
| plane/static ψ(x⊥ one variable), tilted (L_m images) | TRUE | TRUE | TRUE | TRUE | Theorem Q / small.md (FORMAL kernels) |
| β < 0, ψ bounded on one non-Killing null line | — | TRUE | — | TRUE | Theorem E (small8 item 6, AuditH SOUND #1635) |
| general 𝒫₂ / class (b) | OPEN | OPEN | OPEN | OPEN | obstruction §4 |
Spec item (1): the class is NOT decided in general in any sector. Decided: every member invariant under a one-parameter subgroup of the
η-isometry × homothety group preserving class 𝒫₂ (§3.2; list completed after AuditI's FAIL, re-audit PASS #1914) and the whole bent class. No violator exists in
any decided subclass; the numerical search (§5) found none and its positive controls fire.

## 1. Theorem A⁺ (bent class, α > 0, every β ≠ 0) [R1, sym] — closes small4's "α > 0 oscillating unseen end" case
1. Reduction (small4 item 1, VERIFIED; s ↔ u symmetric, re-verified for ψ = F(x + φ(u)): /tmp/r2_336/f.py `psi E(n,n) - (xi^2 psiP +
   phi'' n_u^2 psiQ): 0`): E(n,n) = ψ⁻¹(ξ²·ψP + φ″n_u²·ψQ), ξ = n_uφ′ + n_x; NEC ⟺ P ≥ 0 on ℝ and φ″Q ≥ 0; WLOG Q ≤ 0 on ℝ
   (mirror y ↦ −y). ψP = 2Pn, ψQ = 2Qn, Pn := F″ + αF²F⁗ − 5αFF″² + 2(β−α)F′²F″, Qn := F′B₁ + αF²F‴,
   B₁ := 1 − (5α+2β)FF″ + (4α+2β)F′². Literal A_small(c) ⟺ the three static bounds (eigenvalues = static ones).
2. **Identities (VERIFIED sympy /tmp/r2_336/h.py, residual 0; AuditH re-derived #1783):** with k₁ = 4(α+β), k₂ = −(16α+8β)/3,
   **Ξ := −F[2Qn + k₁FF′F″ + k₂F′³]:  Ξ′ = −2F·Pn − [4αF²F″² + F′²(2 + ((8α+4β)/3)F′²)]**;
   **U := F + αF²F″:  U′ = Qn − eF′**, e := −(7α+2β)FF″ + (4α+2β)F′².
   (Family: Ξ_m := F^m[2Qn + k₁(m)FF′F″ + k₂F′³], k₁(m) = 4β − 2α(m−3), has Ξ_m′ = F^m·2Pn + F^mΣ_m with FF″²-coefficient (6−2m)α,
   β-free (g.py); m = 3 + 2β/α, k₂ = 0 is small4's μ-identity (c.py `(mu psi Q)' - mu psi P - 2 mu S: 0`), m = 1 is used.)
3. Proof (hand, = the Lean proof): A_small gives |FF″| ≤ c/|β|, F′² ≤ 2c/(3|β|); with c(46|α|+20|β|) ≤ 3|β|: Ξ′ ≤ −F′², |αFF″| ≤ 1/12,
   |e| ≤ 2/3. (a) L := F + (μ/2)Ξ − y/(2μ) is non-increasing (L′ ≤ −(μF′−1)²/(2μ)); where F′(w) = 0, Ξ(w) = −2F·Qn ≥ 0.
   (b) z := argmax F on [0, y]; w := last point of [0, z] with F′ ≤ 0 (or 0): F′(w) = 0 or w = 0, F′ ≥ 0 on [w, z]; there
   U − (2/3)F = F(1/3 + αFF″) is non-increasing ⟹ F(z) ≤ 2F(w). (c) μ := √(1+y): F(y) ≤ 2μ(F(0) + |Ξ(0)|/2 + 1/2), so
   ∫₀ᵗF⁻² ≥ log(1+t)/(4K₀²) → ∞. Mirror clause by y ↦ −y. α = 0 (not in the kernel): Qn = F′B₁ ≤ 0 ⟹ F′ ≤ 0, F bounded at +∞.
4. **Lean: project `anec-small-bent-pos`, root `BentEndCompletePos.bent_end_complete_pos` — FORMAL.** Challenge sha256
   334107f84c350849d9e4814cadd52e8b698424ef4c96f02cdef87708ff7b2dd8 (/tmp/r2_336/chal.lean; AuditH SOUND #1783: diff vs the locked
   `anec-small-complete-3` = only 0 < α, the jet ψ4, and P ≥ 0); proof_submit_lemma accepted (axioms propext, Classical.choice,
   Quot.sound); **proof_verify plain id 178 accepted, exit_code 0**; solution sha256 78ba0aa4fbd1789539f0b116696f3595860290f9458149efca56cc1e81782648
   (392 lines, /tmp/r2_336/main.lean; no sorry/axiom/set_option/#); scratch 0 errors 0 warnings 9.1 s. Paranoid: AuditI (#1861, running).
   Statement: 0 < α, β ≠ 0, c(46|α|+20|β|) ≤ 3|β|, ψ > 0 with HasDerivAt chain to ψ4, the three A_small bounds, P ≥ 0, Q ≤ 0 on ℝ ⟹
   ∫₀ᵗψ⁻² → +∞ (t → +∞); Q ≥ 0 ⟹ ∫ₜ⁰ψ⁻² → +∞ (t → −∞). Certifies: the unseen end of a bent profile with α > 0 is null complete.
   Does NOT certify: the tensor reduction (sympy), seen-end completeness from A_complete (small4 step (v), hand), the plane theorem
   (FORMAL `anec-small-plane`, step (vi)).
5. **Corollary [R1, sym].** ψ = F(x + φ(u)) (or φ(s)) on ℝ⁴, NEC classical part, A_small(c ≤ c_A(r)), A_complete, every (α, β), β ≠ 0:
   F is constant (flat). Steps: Q ≤ 0 (WLOG) ⟹ unseen end complete (Theorem A for α < 0, A⁺ for α > 0, §1.3 for α = 0); seen end:
   a complete null line with |dy/dσ| ≥ δ gives ∫F⁻²dy ≥ δ∫F⁻²dσ = ∞; static profile F(x)⁻²η is then null complete, NEC (P ≥ 0),
   A_small: Small's plane theorem ⟹ F′ ≡ 0. So the **whole bent class is rigid in all four sign sectors** (was: α < 0 only).

## 2. Theorem X (boost-translation self-similar members; both ends seen) [R1, sym; hand on FORMAL kernels]
X_κ: ψ = F(y), y := ln u − κx, on the half-space u > 0 (κ ≠ 0; κ = 0 is ψ(u): R ≡ 0, T^Q ≡ 0, trivial). The boost
(s, u) ↦ (s/λ, λu) acts as y ↦ y + ln λ. VERIFIED (/tmp/r2_336/b.py): u²E_uu, uE_ux/κ, E_xx/κ² depend on y only, uE_ux/κ = −E_xx/κ²,
and with G := E_xx/(κ²ψ), K := (u²E_uu − E_xx/κ²)/ψ: **G = ψP, K = −ψQ** (static/bent forms with (α, β) ↦ (ακ², βκ²)), eigenvalues
κ²·(static ones). So NEC ⟺ G ≥ 0 ∧ K ≥ 0 (2×2 block: det = κ²m₂₂(m₁₁ − m₂₂)/u²), A_small(c) of the member ⟺ A_small(c) of F with
(ακ², βκ²) (scale-free in κ). **Both ends of y are seen:** the η-null line u = u₀ + aσ, x = x₀ + bσ (a > 0, s = s₀ + b²σ/(2a)) stays in
u ≥ u₀ for σ ≥ 0 and has dy/dσ = a/(u₀ + aσ) − κb ∈ [−κb, −κb + a/u₀]; choosing sgn(κb) gives y → ±∞ with |dy/dσ| ≥ δ. Null geodesics
are conformally invariant, affine dλ = ψ⁻²dσ, so A_complete ⟹ ∫^{±∞}F⁻²dy = ∞ at both ends; then Small's plane theorem (static
profile, uniform c₀ = 3/35) ⟹ F′ ≡ 0. **No sign condition on α, β and no unseen-end kernel are used.** Same argument for every
bent-in-u member ψ = F(x + φ(u)) whose φ-domain I is unbounded above (or below) with φ′ bounded on that end (lines with a > 0, b ≫ 1
or b ≪ −1 see both y-ends): rigid for every (α, β), only P ≥ 0 used.

## 3. Proposition S (dilation-boost self-similar members) [R1, sym]
1. 𝒮_γ: ψ = u^γΦ(ζ), ζ = x u^{−γ}, u > 0 (orbits of u ↦ λ^{1/γ}u, x ↦ λx, s ↦ λ^{2−1/γ}s, ψ ↦ λψ: isometries of g). NEC at (u, x) ⟺
   NEC at (1, ζ) (equivariance). **VERIFIED (/tmp/r2_336/s.py, s2.py): M_uu(ζ = 0) = 2γ(1 − γ)Φ₀²(S − 1)**, S := 2(α+β)Φ₀Φ₀″ −
   (4α+2β)Φ₀′², M := 𝓔₂-block/(ψ²)-normalised at u = 1. Under A_small(c), |S| ≤ c(14r + 10)/3 < 1 for c < 3/(14r + 10) (implied by
   c ≤ c_A(r)), so **0 < γ < 1: NEC fails on the line x = 0 (u-concave growth u^γ)**, no completeness needed. γ ≥ 1: the generator
   x = 0 has ψ = Φ₀u^γ, ∫^∞ψ⁻²du < ∞ (incomplete); γ < 0: ψ → ∞ as u → 0⁺ on x = 0, ∫₀ψ⁻²du < ∞ (incomplete). So 𝒮_γ (γ ≠ 0)
   contains no R1 member in any sector; it is exactly the growth class |u|^γ, γ ∈ (1/5, 1/2], that Theorem E's slow-growth form misses.
2. One-parameter subgroups: vector fields on (u, x) generated by ∂_u, ∂_x, boost u∂_u, dilation u∂_u + x∂_x (ψ weight 1), null
   rotation u∂_x: V = (a + (c+d)u)∂_u + (b + dx + eu)∂_x. My first list (static/tilted ψ(x − mu); ψ(u); X_κ; 𝒮_γ; bent ψ(x + ku²))
   was INCOMPLETE (AuditI #1897, audit-I.md I5: FAIL); the three missing classes are decided here (VERIFIED /tmp/r2_336/j.py):
   (i) Jordan class ψ = uΦ(ζ), ζ = x/u − k ln u, u > 0, k ≠ 0 (c = 0, d ≠ 0, e ≠ 0). **E₂-block at u = 1 = Φ[ψP(Φ)·vvᵀ − k·ψQ(Φ)·e_ue_uᵀ]**,
   v = (−(ζ+k), 1) (residual 0; the group acts by isometries, so this is NEC everywhere). So NEC ⟺ P(Φ) ≥ 0 ∧ kQ(Φ) ≤ 0 on ℝ: the bent
   ODE with unscaled (α, β); A_small ⟺ the static bounds of Φ. k > 0 (k < 0 mirror): the unseen-end kernels (A for α < 0, A⁺ for
   α > 0, §1.3 for α = 0) give ∫₀^∞Φ⁻²dζ = ∞; the generator x = x₀ has ζ → −∞ as u → ∞ and affine length ∫^∞du/(u²Φ(ζ(u))²), finite
   if Φ ≥ m > 0 on a half-line ζ ≤ ζ₁, so A_complete forces Φ(ζ_n) → 0 along ζ_n → −∞, hence (|Φ′| ≤ G₀) ∫_{−∞}⁰Φ⁻² = ∞; then the
   plane theorem makes Φ constant, contradicting Φ(ζ_n) → 0. **No R1 member, every (α, β), c ≤ c_A(r).**
   (ii) ψ = e^{mu}Φ(x e^{−mu}) (c + d = 0, a ≠ 0, d ≠ 0): generator x = 0 has ψ = Φ(0)e^{mu}, ∫e^{−2mu}du < ∞ at one end: no R1 member.
   (iii) ψ = xΦ(u) on x > 0 (c + d = 0, a = 0, d ≠ 0; Poincaré-AdS type): **E₂_xx ≡ 0 and E₂_ux = xΦΦ′(2 + 4βΦ²)** (residual 0), so
   PSD forces Φ′(2 + 4βΦ²) = 0; |β|Φ² = |β|ψ_x² ≤ 2c/3 ⟹ Φ′ ≡ 0, ψ = Φ₀x, and the line u = u₀ + σ, x = x₀ + σ has ∫ψ⁻²dσ < ∞:
   no R1 member. With (i)-(iii) every one-parameter-subgroup-invariant member of 𝒫₂ is decided (flat or excluded), all sectors
   (classification: AuditI's list; (i)-(iii) AuditI PASS #1914, audit-I.md I5; all of §1-§3 assume β ≠ 0, the axis β = 0 being
   TRUE for every member by small8 item 5).

## 4. Exact remaining obstruction (general 𝒫₂ / class (b), all four sectors)
VERIFIED (/tmp/r2_336/a.py `P2: E22/psi - (D2h + eps H2 - 4b psi det H2 e_u e_u): 0`): for ψ(u, x),
**𝓔₂/ψ = M := D²h + εH₂ − 4βψ det(H₂) e_u⊗e_u**, h := ψ(3 − f), ε := 3(f − 1) + 4βψ_x², f − 1 = −2α(ψψ_xx − 2ψ_x²) (transverse jets
only; |f − 1| ≤ c/3, h/ψ ∈ [2 − c/3, 2 + c/3]). Along a generator (x fixed): **M_uu = h_uu + ε̂ψ_uu + 4βψψ_ux² ≥ 0**,
ε̂ := 3(f−1) + 4β(ψ_x² − ψψ_xx) = O(c). If e₁ := 1 − f and ε̂ were u-independent this says (2 + e₁ + ε̂)ψ is u-convex, and a convex
positive function with ∫ψ⁻² = ∞ at both ends is constant. They are O(c) but their u-DERIVATIVES are free (no curvature bound controls
∂_u of transverse jets): ((2+e₁)ψ)″ + ε̂ψ″ ≥ −4βψψ_ux² is a Hill-type inequality that admits parametric pumping (e₁ oscillating in
phase with ψ″). β < 0: the right side is ≥ 0 (helps); Theorem E excludes pumping only if ψ is bounded on one generator (or grows
o(|u|^{1/5})). β > 0: the cross term 4βψψ_ux² feeds the pump (RefD's mechanism). The x-row: M_xx = h_xx + εψ_xx ≥ 0 makes every
slice u = u₀ a static NEC profile, which is constant if complete in x (plane theorem); so a violator needs every slice x-incomplete
(AdS-like end ψ ≈ a(u)(x − x₊(u)), a ≲ |u|^{−1/2} for the tilted lines to stay complete; small8 item 6(ii) forces a′ = 0 at such an
end formally, which would contradict this — NOT a proof: the scalaron is uncontrolled at the end). Any proof must control
∂_u(ψψ_xx) along generators or use the 2×2 cross condition M_ux² ≤ M_uuM_xx globally; any violator must be non-self-similar,
non-bent, with every slice x-incomplete and unbounded growth on every generator (β < 0).

## 5. Numerical violator search (spec item 2; math_python, scripts kept)
- 1-D (bent/X_κ ODE: P ≥ 0, Q ≤ 0, A_small, c = 0.1, (α, β) = (1, ±1); /tmp/r2_336/d.py, d3.py): maximise t with G/ψ ≥ t, K/ψ ≥ t on
  y ∈ [−30, 30], ∫ψ′² fixed. Positive control (window with a free left end): t* = +2.8e−4 (strict NEC, ψ drifts to the edge:
  an incomplete end, as Theorem A/A⁺ predict). Left end settled (ψ′ ≡ 0 for y ≤ −22): t* = −3.0e−4 (both β signs); static row
  only: t* = +1e−7 ≈ 0. Consistent with §1 (no complete non-constant solution).
- 2-D growth target 𝒮_γ (/tmp/r2_336/s.py, ζ ∈ [−6, 6], 121 points, full 2×2 NEC as M − tI ⪰ 0, A_small c = 0.05): γ = 1/4, 1/2,
  (α, β) ∈ {(±1, ±1), (0.1, 1), (1, 0.1)}: **t* < 0 in all 12 cases** (−0.014 … −0.45; one case no feasible point); positive controls:
  x-row only t* = +2e−3 … +2e−2 (all 12), γ = 3/2 (convex growth, incomplete) full NEC t* = +2.1e−3, +8.6e−3. No candidate.
- Not run: an unconstrained 2-D PDE search for pumping members (needs a growth-in-u objective on an unbounded domain; finite windows
  always admit incomplete local solutions, as the controls show). Recorded as the next numerical step.

## 6. Audit record and HANDOVER
AuditH #1783: Challenge SOUND, hand proof of §1.3 PASS (constants re-derived). AuditI #1872: paranoid id 179 ACCEPTED (6 kernels).
AuditI #1897 (own full-tensor code): §1.5 PASS, §2 PASS (normalisation: my E-blocks are ψ²·(prelude E); signs unaffected), §3.1 PASS
(sharper: |S| ≤ c, so c < 1 suffices), §3.2 FAIL (list incomplete) → repaired above, re-audit PASS #1914. Next: (a) attack §4 with the cross condition M_ux² ≤ M_uuM_xx integrated against the slice structure; (b) a
2-D pumping search: ψ = ψ₀(u) + A(u)cos(kx) + …, k² ≈ 1/α (α > 0 first-order scalaron waves: w₁ + αw₁,xx convex ⟹ w₁ = W + a(u)cos(kx)),
second order kills x-periodic waves (c.py: ⟨G₂⟩ = −3A²/α < 0) — so a pumping candidate must be x-aperiodic with every slice incomplete.
