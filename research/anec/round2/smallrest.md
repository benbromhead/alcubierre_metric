# smallrest.md — smallness + A_gh, remaining sectors (task #891, Wedge; auditor AuditL2)

Units 8πG = 1, (−+++), T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H, E = Ein − T^Q, η = −2 ds du + dx² + dy², Γ = {u = x = y = 0} (tangent ∂_s).
Homothety (anec-wgh-full R11): normalise α = σ ∈ {−1, +1}, β ↦ β/|α| (sign sectors preserved). w = ln Ω, g = e^{2w}η.
Remaining sectors: S₋ = {α < 0, β ≤ (3/4)|α|}, S₊ = {α > 0, β ≥ −(3/2)α}.

## 0. Decision
| sector | MC[T_anom α β, A_small(c) ∧ A_gh] | mechanism | level |
|---|---|---|---|
| β = 0 (both α) | **TRUE** for c < 3, line-local (no A_gh needed) | anec = ∫E_kk/f + ∫(f′/f)² ≥ 0, f = 1 − (α/3)R ≥ 1 − c/3 | on record: verdict2 row "smallness, β = 0" (anec-small-plane comp_kernel, AuditH) |
| α < 0, 0 < β ≤ (3/4)\|α\| | **FALSE, every c > 0** | off-centre two-sided scalaron mode cosh x + λ sinh x, λ² > 3\|α\|/(2β) − 1, u-independent; mirror.md §1–§4 with (cos, sin) → (cosh, sinh), A_small jet bound taken on the lens image (cosh, sinh unbounded; §5 item 4), new sign kernel (normalisation c² − s² = 1) | exact leading algebra (§2) + hand (AuditP N18 PASS) + numerics |
| α > 0, β > 0 | **FALSE, every c > 0** | off-crest mode cos x + λ sin x, λ² > 1 + 3α/(2β), u-independent | as above |
| α < 0, β < 0 | **FALSE, every c > 0** | Jordan (u-linear) scalaron mode, §3 | exact second order (§3.1–3.2, K66 reproduced) + exact normalised sign on Γ incl. support ends, explicit box for every β < 0, ε³ Taylor step, A_small, A_gh (§3.4: AuditP N16–N17 PASS for (a)–(e), (g), (h); (f) repaired by the boost B_δ, AuditP N19 PASS) |
| α > 0, −(3/2)α ≤ β < 0 | **FALSE, every c > 0** (incl. the endpoint β = −(3/2)α) | same Jordan mode | as above |
All witnesses live on the lens charts of anec-wgh-full / anec-wgh-mirror (extendible, null-incomplete off the axis); Γ complete, achronal,
ANEC = −2∫ψ′² dσ < 0. Combined with wgh_full / wgh_mirror: **smallness + global hyperbolicity rescues ANEC iff β = 0** (α ≠ 0).
Answer to spec (B): no line-local theorem exists for any β ≠ 0 (the witnesses only use NEC on an arbitrarily thin neighbourhood of Γ);
the single-line obstruction exists exactly at β = 0. The thresholds 3/4 and 3/2 were artefacts of the two modes tried (e^x, cos x at
its crest), not of the sectors.

## 1. The second-order line budget (exact; the organising identity)
For w = εw₁ + ε²w₂ with (1 + α□)w₁ = 0 near Γ (forced at first order: E⁽¹⁾(n,n) = −2(n·∂)²(1 + α□)w₁) and flat ends,
  **∫E⁽²⁾_ss ds = ∫[−6ζ² + 2βΔ⊥(ζ²)] ds on Γ, ζ := ∂_s w₁**   (w₂ drops: it enters as −2∂_s²(1 + α□)w₂).
[Equivalent to smallgen F (two-party VERIFIED) after ∫∂_u(ζζ_s) ds = 0; re-checked here numerically on a u-dependent w₁, residual 1e-18,
 /tmp/wedge/t2.py.] Consequences:
- β = 0: −6∫ζ² < 0 — the single-line obstruction (TRUE row).
- u-independent w₁ (null Killing ∂_u; more generally any line orthogonal to a null Killing field): Δ⊥ζ = −ζ/α on Γ, so the integrand is
  −(6 + 4β/α)ζ² + 4β|∇⊥ζ|². With ζ = f′(s)h(x), h″ = −h/α, Λ := |α|h′(0)²/h(0)² ∈ [0, ∞) is FREE (choose the phase of h):
  α < 0: −(6 − 4r) + 4rΛ, r = β/|α|; α > 0: (4m − 6) − 4mΛ, m = −β/α. Positive for some Λ iff β > 0 (any α) or m > 3/2.
  e^x is Λ = 1 (threshold 3/4, RefD), cosh is Λ = 0 (threshold 3/2, Small #431), cos at the crest is Λ = 0 (mirror, m > 3/2).
- u-dependent w₁: Δ⊥ζ|_Γ is no longer tied to ζ (∂_s ζ_u = (Δ⊥ζ + ζ/α)/2), so Δ⊥(ζ²)|_Γ is free and every β ≠ 0 is unobstructed.
  Compact s-support of a u-dependent KG solution forces a terminating Jordan chain (all u-moments must vanish): §3.

## 2. β > 0: u-independent off-centre modes (exact leading algebra)
w = ρ(h + λk) + ρ²(p₁h² + p₂hk + p₃k²), ρ = εfb(s), (h, k) = (cosh x, sinh x) for α = −1, (cos x, sin x) for α = +1 (jets close as in
mirror §1: ∂_x(h, k) = (k, h) resp. (−k, h)). Identity A (mirror §1) re-derived with own tensor code (/tmp/wedge/lib.py; agrees with
mirror's Identity A to 30 digits at two random (α, β) points, t1.py) and Identity B (structural: E = 𝒜n_s² + ℬn_sn_x + 𝒞n_x²,
𝒜 = A_L L + A_r r², ℬ = B_r r). Exact order-ρ² coefficients at x = 0 (t3.py, sympy):
- α = −1: A_L = 4(λ² − 1 − β + p₁ + 2p₃), A_r = 2(2β(λ² − 1) + 4λ² − 7 + 4p₁ + 8p₃), B_r = 12(2p₂ − λ), C = 6(2p₁ + 2p₃ − λ²);
  A_r − 2A_L = 2(2β(1 + λ²) − 3).
- α = +1: A_L = 4(β − λ² − 1 + p₁ − 2p₃), A_r = 2(2β(λ² + 1) − 4λ² − 7 + 4p₁ − 8p₃), B_r = 12(2p₂ − λ), C = −6(λ² + 2p₁ − 2p₃);
  A_r − 2A_L = 2(2β(λ² − 1) − 3)   (λ = 0, p₁ = p + q, p₃ = p − q reproduces mirror §2 exactly).
Choice: p₂ = λ/2 (B_r = 0); p₁ + 2p₃ (resp. p₁ − 2p₃) at the midpoint of the window A_L < 0 < A_r, which is non-empty iff A_r − 2A_L > 0,
i.e. **β(1 + λ²) > 3/2 (α = −1) resp. β(λ² − 1) > 3/2 (α = +1)**; then p₃ → −∞ along that line makes C > 0. All four conditions are
strict at x = 0, hence (quadratic forms in (h, k), ρ-homogeneous) strict on a cone |x| ≤ X₀, and mirror §2's Taylor/compactness step,
§4's lens/chart/CauchyTime/axis steps apply verbatim (the lens only needs to pinch onto |x| < X₀; the profile enters nowhere else); A_small
for α < 0 needs the jet bound on the lens image (|x| ≤ arccosh 2 where fb ≠ 0), not mirror's global bound (§5 item 4).
Examples: α = −1, β = 3/10 (inside the old OPEN range): λ = 3, (p₁, p₂, p₃) = (877/40, 3/2, −15): A_L = −3/2, A_r = 3, C = 29.1.
α = +1, β = 1/2: λ = 3, (−185/8, 3/2, −16). Full nonlinear E(n,n) on fb, ε = 1e−5, s ∈ [−0.97, 0.97], |x| ≤ 0.05, 400 null directions:
min ≥ 0 (both; t10.py); fails at |x| = 0.2 (outside the cone), as expected.

## 3. β < 0: the Jordan mode (exact second order on Γ)
### 3.1 Witness
α = −1: h₀ = −K cosh x, φ = cosh x − (K/2)x sinh x;  α = +1: h₀ = −K cos x, φ = cos x − (K/2)x sin x  (φ(0) = 1, φ′(0) = 0,
(∂_x² + 1/α)φ = h₀, (∂_x² + 1/α)h₀ = 0). P(s) = fb(s) (log-concave, L = (ln P)″ ≤ −2).
  **w₁ = P′(s)φ(x) + (u/2)P(s)h₀(x)**, (1 + α□)w₁ = 0 exactly (t4.py), compactly supported in s for every u (∫P′ = 0).
On Γ: ζ = P″, Δ⊥(ζ²) = 2P″²(φφ″ + φ′²)(0) = 2P″²(h₀(0) − 1/α), so the line integrand is the CONSTANT κ′ times 2P″²:
  **κ′ = 2β(1 − K) − 3 (α = −1),  κ′ = −(2β(K + 1) + 3) (α = +1)**;  κ′ > 0 iff K > 1 + 3/(2|β|) resp. K > 3/(2|β|) − 1.
Sanity: K = 0 is u-independent and gives κ′ = 2β − 3 (cosh, Small's 3/2) and 2m − 3 (mirror). The mode works for every β ≠ 0
(K < 0 for β > 0); it is needed only for β < 0.
### 3.2 Exact second order on Γ [sympy, t5.py, t7.py, residual 0]
Q := order-ε² NEC tensor of w₁ (mod η). Pointwise on Γ:
  Q_ss = 2[a₁PP‴ + a₂P′P″]′ + 2κ′P″²,  (a₁, a₂) = (K, 2Kβ + K − 2β − 2) (α = −1), (−K, 2Kβ − K + 2β − 2) (α = +1).
w₂ := T_w(s) + S(s)u + (k_uu/2)u² + (k_xx/2)x² with (1 + α□)w₂ = Φ₂ := φ₀ + (k_uu/2)u² + (k_xx/2)x² exactly (t6.py), where
  φ₀ = a₁PP″ + (a₂ − a₁)P′²/2 − κ′P²/2 (local, compact support), k_uu = −C_uP², k_xx = −C_x(P² + P′²), S = 2αk_uu′, T_w = φ₀ − α(k_xx − 4αk_uu″).
Then the second-order tensor M of w = εw₁ + ε²w₂ on Γ is (P_i = P⁽ⁱ⁾; e.g. α = −1, β = −1/2, K = 6):
  **M_ss = 2κ′(P₂² + P₁² + P₀P₂)**, M_su = −(12P₀P₂ + 23P₁²)/2, M_uu = 2P₀²(C_u − 45), M_xx = 2C_x(P₀² + P₁²) − 48P₀P₂ + (119/2)P₁²,
  M_yy = βP₁², all other entries 0 (general K, β, both α: t4/t7 output).
Lemma (hand): q² − t ≥ 2 (q = P′/P, t = P″/P, i.e. L ≤ −2) ⇒ t² + t + q² ≥ (1/4)(1 + t² + q²); so M_ss ≥ (κ′/2)(P² + P′² + P″²).
Hence, with the S-lemma multiplier μ := |β|j₁² + 1 and the explicit thresholds on C_u, C_x of §3.4(c) (which supersede the earlier numerical
values), **second-order NEC is strict on Γ** (AuditP N16 PASS).
### 3.3 Numerics (illustration)
Full nonlinear E(n,n), α = 1, β = −1, K = 2, C_u = 50, C_x = 60, ε = 1e−8: ≥ 0 on s ∈ [−0.93, 0.93], |u| ≤ 0.01, |x| ≤ 0.02 (fails at |x| = 0.05
near s = −0.75: the cone is thin, as in mirror). Second-order M(n,n) (Richardson in ε), α = −1, β = −1/2, K = 6, C_u = 1600: ≥ 0 on
s ∈ [−0.95, 0.95], |u| ≤ 0.002, |x| ≤ 0.01 (t12.py). Too large C_u·ε (ε = 1e−6, C_u = 2200) visibly breaks positivity at third order.
### 3.4 Uniform neighbourhood, explicit constants, higher orders, A_small, A_gh (Main #3971 follow-up; replaces the first hand sketch)
Not resting on numerics: (a)–(c) are exact, (d) is explicit for every β < 0 (AuditP's constants), (e) is a Taylor step with a proven finite sup, (f) uses a Minkowski boost so that no constant depends on the support width.
(a) **Normalised jets of fb (exact, t13.py).** z := 1/(1 − s²), R := z², ζ := 1 − s² = 1/z. Then P⁽ᵏ⁾ = P Rᵏ j_k(s) with polynomials
   j₀ = 1, j₁ = −2s, j₂ = 6s⁴ − 2, j₃ = −24s⁷ − 12s⁵ + 40s³ − 12s, j₄ = 120s¹⁰ + 180s⁸ − 528s⁶ + 232s⁴ + 24s² − 12,
   j₅ = −720s¹³ − 2160s¹¹ + 6120s⁹ − 2400s⁷ − 2112s⁵ + 1360s³ − 120s. Ends s = ±1 (ζ = 0): j_k = (∓2)ᵏ.
(b) **Weight bound (exact, sympy, both α, symbolic K, β, C_u, C_x; t15.py, t17.py).** Give P⁽ᵏ⁾ weight k and u weight +1. Every monomial
   of M_ab then has weight ≤ w_ab, with (ss, su, uu, sx, ux, xx, yy) = (4, 2, 0, 3, 1, 2, 2) (M_sy = M_uy = M_xy = 0). Set ñ := (R n_s, n_u/R, n_x, n_y)
   (a boost, so η(ñ, ñ) = η(n, n)) and u′ := u/R. Then
   **M(n, n) = P²R² 𝔐(s, u′, x)(ñ, ñ), 𝔐_ab = Σ_d c_{ab,d} ζ^{2(w_ab − d)} with P⁽ᵏ⁾ → j_k.** 𝔐 is a polynomial in (s, u′, x, cosh x, sinh x).
   It is continuous on [−1, 1] × ℝ², INCLUDING the support ends ζ = 0. This is the exact form of "the edge is locally exponential".
(c) **Exact sign on Γ, every β < 0.** On u′ = x = 0 (t14.py, t16.py):
   - 𝔐_ss = 2κ′f_ss, f_ss = 2(3s¹² − 10s¹⁰ + 27s⁸ + 4s⁶ − 23s⁴ + 6s² + 1). **f_ss ≥ 73/1000 on [−1, 1]** (f_ss − 73/1000 has no real root there).
   - 𝔐_su = A j₂ + B j₁², 𝔐_uu = 2C_u − 5K²/2, 𝔐_xx = 2C_x(ζ⁴ + j₁²) + A′j₂ + B′j₁², 𝔐_yy = βj₁², all other entries 0
     (su, xx, yy modulo η: the η-invariants su + yy, xx − yy, ss, uu are exact; AuditP N16).
   - α = −1: A = 5K − K², B = −K²β − K² + 2Kβ + 2K − β, A′ = 4K − 2K², B′ = 4K²β + 4K² − 4Kβ − 4K + β.
   - α = +1: A = K² + 5K, B = −K²β + K² − 2Kβ + 2K − β, A′ = 2K² + 4K, B′ = 4K²β − 4K² + 4Kβ − 4K + β.
   Take μ := |β|j₁² + 1 and B_* := 4|A| + 4|B| + 4|β| + 1. Use j₂ ∈ [−2, 4], j₁² ≤ 4, and ζ⁴ + j₁² = (1 − s²)⁴ + 4s² ≥ 1.
   - **C_x ≥ 2(|A′| + |B′|)** gives 𝔐_xx + μ ≥ 1. Also 𝔐_yy + μ = 1.
   - **C_u ≥ 5K²/4 + (B_*² + 1)/(0.292κ′)** gives 𝔐_ss ≥ 0.146κ′ and det_(s,u)(𝔐 + μη) ≥ 0.146κ′(2C_u − 5K²/2) − B_*² ≥ 1.
   Hence 𝔐 + μη ≻ 0 at every point of Γ, the support ends included. This holds for every β < 0, with κ′ > 0 as in §3.1.
(d) **Uniform box.**
   - *General, explicit (AuditP N16).* On Γ, 𝔐 + μη is block-diagonal; the (s, u) block has det ≥ 1 and trace ≤ 32κ′ + 2C_u, and the xx, yy entries are ≥ 1,
     so its least eigenvalue is ≥ e_M := min(1, 1/(32κ′ + 2C_u)). Coefficient-sum Lipschitz bounds over |s|, |u′|, |x| ≤ 1, all components summed:
     α = −1: ΣL_u ≤ 358.95|β|K² + 545.57|β||K| + 88C_u + 814.99K² + 1204.33|K|; ΣL_x ≤ 3589.93|β|K² + 5860.59|β||K| + 1740.9|β| + 1472C_x + 10062.9K² + 12496.2|K| + 1928;
     α = +1: ΣL_u ≤ 192|β|K² + 256|β||K| + 88C_u + 433.5K² + 616|K|; ΣL_x ≤ 2050|β|K² + 3184|β||K| + 960|β| + 1472C_x + 5385K² + 6828|K| + 1056.
     With **U = X := e_M/(4Σ(L_u + L_x))** (≤ 1): 𝔐(s, u′, x)(ñ, ñ) ≥ (e_M/2)|ñ|² for null ñ on |s| ≤ 1, |u′| ≤ U, |x| ≤ X. All constants depend on
     (α, β, K, C_u, C_x) only.
   - *Explicit example* (α = −1, β = −1/2, K = 6, κ′ = 2, C_u = 3000, C_x = 1; t16.py).
     - 𝔐 + μη − (1/10)I ⪰ 0 on Γ, certified by four polynomials in s with no root in [−1, 1]: 𝔐_ss − e, det of the (s, u) block minus eI, 𝔐_xx + μ − e, 𝔐_yy + μ − e.
     - Lipschitz sums over |u′|, |x| ≤ 1 (coefficient-sum bounds with cosh 1, sinh 1) are Σ_ab L_u ≤ 1.92·10⁵ and Σ_ab L_x ≤ 3.07·10⁵.
     - So for null ñ, 𝔐(ñ, ñ) ≥ (1/10 − 2(L_u U + L_x X))|ñ|² ≥ (1/20)|ñ|² when **U = X = 5·10⁻⁸**.
(e) **Order ε³ and beyond.**
   - The map (4-jet of w, null n) ↦ E(n, n) is Lorentz covariant. So E(n, n)[J] = E(ñ, ñ)[J̃], where J̃ is the boost-normalised jet.
   - By the weights of w₁ (exactly 1) and w₂ (≤ 2), J̃ = A𝒥₁ + A²𝒥₂ with A := εPR. Here 𝒥₁, 𝒥₂ are polynomials in (j_k, ζ², u′, x, cosh x, sinh x), bounded on the box.
   - E(ñ, ñ)[·] is real-analytic, and its first order vanishes (exact KG). Hence E(n, n) ≥ A²(𝔐(ñ, ñ) − C₃A|ñ|²), with C₃ := sup of the third jet-derivative
     over {|J̃| ≤ 1} × box × {|ñ| = 1} (finite; qualitative, like Cert's κ₀ in corner4 §9).
   - A = εPR ≤ 4exp(−2)ε (sup_s fb·R = sup z²e^{−z} = 4exp(−2); exp = Euler). Margin m := e_M/2 from (d) (m = 1/20 in the example).
     **NEC of w = εw₁ + ε²w₂ holds exactly on the box 𝔅 := {|s| < 1, |u|/R(s) ≤ U, |x| ≤ X} for ε ≤ ε₀ := min(exp(2)/4, m·exp(2)/(8C₃))**
     (then A ≤ 1 and C₃A ≤ m/2). ε₀ does not depend on any support width.
(f) **Support width, lens, A_gh.**
   (Repair of AuditP N17: a support rescaling P_δ = fb(s/δ) is NOT used; it breaks the normalisation through the non-covariant lower-weight terms of w₂.)
   - Keep P = fb and the w of (a)–(e). Let B_δ(s, u, x, y) := (δs, u/δ, x, y), a Minkowski isometry (B_δ*η = η), and set **w^δ := w∘B_δ⁻¹**,
     i.e. w^δ(s, u, x, y) = w(s/δ, δu, x, y), and g^δ := e^{2w^δ}η = (B_δ⁻¹)*(e^{2w}η). Then E[g^δ] = (B_δ⁻¹)*E[g], so NEC of g^δ holds exactly on
     B_δ(𝔅) ⊇ {|s| < δ, |u| ≤ U/δ, |x| ≤ X} (R ≥ 1), with the δ-INDEPENDENT U, X, e_M, ε₀ of (d)–(e); w^δ ≡ 0 (flat) for |s| ≥ δ.
     (w^δ ≠ the P_δ-family: w₁∘B_δ⁻¹ = δ w₁[P_δ], but w₂∘B_δ⁻¹ ≠ δ²w₂[P_δ].)
   - Chart: anec-wgh-mirror's two-sided lens L_X with pinch half-width X (Q := 1/(2 cosh X)): on |s| ≤ 1, gap > 0 ⇔ |x| < X, and its u-range is
     ≤ G = G(X) (|h±| bounded, mirror §4).
   - **Chain (no circularity):** fix (α, β, K, C_u, C_x) as in (c) → e_M, U, X by (d) → C₃, m, ε₀ by (e) → G = G(X) → **δ := min(1, U/G)** → then ε by (g).
     Every point of L_X with |s| < δ has |u| ≤ G ≤ U/δ and |x| < X, so lies in B_δ(𝔅); every other point of L_X has w^δ = 0.
   - IsSpacetime, ConfFlat (Ω = e^{w^δ∘φ}) and **CauchyTime**: mirror §4 verbatim (only the lens geometry is used; the proof holds for every conformal
     factor). So A_gh holds. (Equivalently: keep w and boost the lens, B_δ⁻¹(L_X).)
(g) **A_small(c) for every c > 0.**
   - On the bounded set {|s| ≤ δ, |x| ≤ X, |u| ≤ G} (δ already fixed), all chart jets of order ≤ 2 of w^δ = εw₁∘B_δ⁻¹ + ε²w₂∘B_δ⁻¹ are ≤ εC_J(δ).
     C_J(δ) := sup of |∂^{≤2}(w₁∘B_δ⁻¹)| + |∂^{≤2}(w₂∘B_δ⁻¹)| there: finite (polynomials in u times bounded functions); it is fixed before ε.
     (Equivalently: scal and the Ricci eigenvalues are isometry invariants, so they can be evaluated for g on B_δ⁻¹ of that set.)
   - For ε ≤ 1/(2C_J), |w| ≤ 1/2. Then |scal| ≤ C₁ε and |λ| ≤ 4 max|Ric_ab| e^{−2w} ≤ C₂ε (mirror §4 / R10).
   - Choose ε ≤ min(ε₀, 1/(2C_J(δ)), c/C₁, c/(|β̂|C₂)) at the normalisation α̂ = ±1, β̂ = β/|α|.
   - Homothety k = |α| (anec-wgh-full R11, FORMAL): A_small α β c (k g₁) ⇔ A_small (±1) β̂ c g₁. This gives **every c > 0 and every α ≠ 0**.
(h) **Axis.**
   - w^δ(s, 0, 0, 0) = ε fb′(s/δ) + ε²w₂(s/δ, 0, 0) is non-constant and compactly supported.
   - Γ is complete (w bounded) and achronal (u ≡ 0 on Γ, and u is strictly increasing along future timelike curves; mirror §4).
   - **ANEC = −2∫ψ_σ² dσ < 0**, with ψ = e^{−w^δ(s,0,0,0)} (R8).

## 5. β > 0: clause-by-clause check against the anec-wgh-mirror statement (Main #3971)
Root form: ¬MC (T_anom α β) (fun g S => A_small α β c g S ∧ A_gh g S), prelude unchanged. Witness = mirror's formal witness with these changes:
1. **Profile.** w = a + λb + p₁a² + p₂ab + p₃b².
   - α > 0: (a, b) = εfb(s)(cos σx, sin σx) with α̂ = 1/σ², exactly as in mirror.
   - α < 0: (a, b) = εfb(s)(cosh σx, sinh σx) with α̂ = −1/σ². The jets still close: ∂_x(a, b) = σ(b, a).
   - Homothety k = |α|σ² in both cases.
2. **NEC kernel.** At x = 0 the four conditions are strict (§2). They are quadratic forms in (a, b), so they stay strict on a cone |σx| ≤ X₀(β, λ, p).
   The remainder is handled by mirror's decomposition K = F²K₂ + F³Q₃ + (e^{−2Fg} − 1 + 2Fg)FQ₁, with compactness bounds.
   Where fb = 0, E = 0. So NEC holds on the lens for ε ≤ ε₀. The lens pinch is as in mirror: cosh x < 2 on |s| < 1, so |σx| ≤ 1.32σ, which lies in the cone for σ ≤ X₀/1.32.
3. **Chart, IsSpacetime, ConfFlat, CauchyTime.** Two-sided cosh lens, chart x = arsinh(sinh ξ/√(1 + κ sinh²ξ)), unchanged. CauchyTime holds for every conformal factor.
4. **A_small.** Mirror bounds the jets globally (cos and sin are bounded). For α < 0, cosh σx and sinh σx are unbounded in x, so the bound has to be taken on the lens image instead.
   - w ≠ 0 only where |s| < 1, and there the lens has |x| ≤ 1.32. So |∂^{≤2}w| ≤ εC there.
   - Then |scal| ≤ C₁ε and |λ| ≤ C₂ε, and homothety covers every c > 0.
   - This changes the proof, not the statement.
5. **Axis.** w(s, 0) = εfb + p₁(εfb)² is non-constant. It is compactly supported and ≥ 0 for ε small, which is the analogue of R8's condition 2ε|γ − ¼| < 1.
   Γ is complete and achronal, and ANEC = −2∫ψ_σ² dσ < 0.
6. **Conservation and symmetry of S_cl.** Generic: div Ein = div H1 = div H3 = 0 on conformally flat metrics.
So every clause holds. Candidate Lean root: `wgh_pos (α β c : ℝ) (hα : α ≠ 0) (hβ : 0 < β) (hc : 0 < c) : ¬ MC (T_anom α β) (fun g S => A_small α β c g S ∧ A_gh g S)`.
It uses the same Challenge lines 1–261 as anec-wgh-mirror. The α > 0 and α < 0 branches differ only in the trig/hyperbolic pair.

## 6. Level, audit record, next steps
**AuditL2 K66 (#891), own code:**
- §2: PASS. The forms at x = 0 for both α, and the window, cone and Taylor transfer, were reproduced.
- §3.1–3.2: REPRODUCED. KG; (1 + α□)w₂ = Φ₂; E⁽¹⁾_ss = 0 on Γ; M_ss, M_uu, M_su + M_yy, M_xx − M_yy; M_sx = M_ux = 0.
- The §3.2 lemma: PASS.

**AuditP N16–N18 (audit-N.md):** §3.2 constants and §3.4 (a)–(e), (g), (h) PASS; §2/§5 PASS with remarks (applied in §0, §2: A_small on the lens image for α < 0,
new sign kernel); §3.4 (f) FAILED as written (support rescaling P_δ). (f) rewritten with the boost w∘B_δ⁻¹ (task #914): **AuditP N19 PASS** (nits in (g), (h) applied).

**Exact (sympy, own code):** §1, §2, §3.1–3.2, §3.4 (a)–(c), and (d)'s certificate polynomials and coefficient sums.

**Qualitative (proven finite sups):**
- C₃ in (e);
- C_J, C₁, C₂ in (g);
- (the general-β box in (d) is now explicit: AuditP's e_M, Lipschitz polynomials, U = X = e_M/(4Σ(L_u + L_x))).

**Numerics:** illustration only (§2 end, §3.3).

**Lean:** none started. Main: no Lean before AuditL2's verdict and Main's go.

**Scripts** (/tmp/wedge/):
- lib.py: tensor code;
- t1: Identity A check;
- t2: line identity;
- t3: β > 0 forms;
- t4–t7, t14: Jordan exact;
- t13: normalised jets and f_ss bound;
- t15, t17: weight bound;
- t16: example box certificate;
- t9: constants;
- t8, t10, t12: numerics.
