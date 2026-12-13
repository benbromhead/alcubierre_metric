# mirror.md — smallness alone in the mirror wedge {α > 0, β < −(3/2)α} (task #875, Mirror; auditor AuditL2)

Units 8πG = 1, signature (−+++), T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H, E := Ein − T^Q (= S_cl on shell). Null coordinates
η = −2 ds du + dx² + dy² (s = t + z, u = (t − z)/2). Homothety (anec-wgh-full R11, FORMAL there): for k > 0,
T^Q[α, β](k g) = T^Q[α/k, β/k](g), Ein, Ric, Γ unchanged, scal and real Ricci eigenvalues scale by 1/k, CauchyTime /
geodesic / null / achronal unchanged. So A_small α β c (α g₁) ⇔ A_small 1 (β/α) c g₁. **Below α = 1, m := −β > 3/2.**

## 0. Verdict (Stage 1: hand + CAS, AuditL2 K50 PASS; Stage 2: Lean, §5)
**MC[T_anom α β, A_small(c) ∧ A_gh] is FALSE for every α > 0, β < −(3/2)α, c > 0** (mirror of `wgh_full`).
Witness: the α > 0 scalaron mode f(s) cos x (oscillatory, where W_GH's α < 0 mode e^x is evanescent), completed
at second order, on a TWO-SIDED lens. The wedge is the exact range of this mechanism: at x = 0 the window for p (§2)
is non-empty iff m > 3/2, the same threshold as small3.md 0.3(iii) (∫A₂ ds = 2(2m − 3)∫f′² ds at second order).
Level now: exact CAS identity (§1, sympy own code + independent numeric cross-check) + exact leading-order algebra
(§2) + Taylor/compactness argument with uniform control (§2) + hand chart/axis bridge reusing FORMAL lemmas of
anec-wgh-full (§4). Numerics (§3) illustrate only.

## 1. Witness profile and the exact NEC identity
- f := fb, fb(s) = expNegInvGlue(1 − s²) (support |s| ≤ 1, all derivatives vanish for s² ≥ 1, log-concave on |s| < 1,
  0 < fb ≤ e⁻¹; FORMAL in anec-wgh-full F: `fb_contDiff`, `fb_pos`, `fb_le_one`, `iter_fb_zero`, `fb_logconcave`).
- F̃ := εf(s), a := F̃ cos x, b := F̃ sin x, **w := a + p(a² + b²) + q(a² − b²) = F̃ cos x + F̃²(p + q cos 2x)**,
  **q := −1/4, p := (6β − 17)/8 = −(6m + 17)/8**; h := e^{2w}η (independent of u, y).
- Jets close: ∂ₓ(a, b) = (−b, a); where f > 0, ∂ₛ(a, b) = r(a, b), r := f′/f, ∂ₛr = L := (ln f)″ ≤ 0.
  So every jet w_{sⁱxʲ} is a polynomial in (a, b, r, L) (i ≤ 2, j ≤ 4 suffice).
- **Identity A (VERIFIED, sympy from the prelude definitions Gam/Riem/Ric/scal/hess/box/H1/H3 for e^{2W}η with a
  generic W(s, x)):** for every η-null n with n_s ≠ 0 (n_u = (n_x² + n_y²)/(2n_s)),
  E(n, n) = 𝒜 n_s² + ℬ n_s n_x + 𝒞 n_x², with (α general, E2 := e^{2W})
  𝒜 = 2(w_s² − w_ss) − (2/E2)(6α w_s²w_x² + 6α w_s²w_xx − 12α w_s w_sx w_x − 6α w_s w_sxx + 2α w_ssx w_x + α w_ssxx
      + 2α w_sx² − 2β w_s²w_x² − 2β w_s²w_xx + 4β w_s w_sx w_x + 2β w_ss w_xx − 2β w_sx²),
  ℬ = 4(w_s w_x − w_sx) − (4/E2)(6α w_s w_x³ − 3α w_s w_xxx − 6α w_sx w_x² + 2α w_sx w_xx − α w_sxx w_x + α w_sxxx
      − 2β w_s w_x³ + 2β w_sx w_x²),
  𝒞 = 2(w_x² − w_xx) − (2/E2)(6α w_x⁴ − 6α w_x² w_xx − 4α w_x w_xxx + 2α w_xx² + α w_xxxx − 2β w_x⁴ + 2β w_x² w_xx).
  n_y and n_u drop out; for n_s = 0 the null n is ∝ ∂_u and E_uu = 0 (VERIFIED). Cross-check: E(n, n) from the full
  tensor of the explicit metric (f = e^{−s²}, ε = 1/500, m = 2, point (s, x) = (0.3, 0.05), three random null n)
  equals the decomposition to 20 digits.
- **Identity B (VERIFIED):** with the jet rules, 𝒜 = A_L(a, b)·L + A_r(a, b)·r², ℬ = B_r(a, b)·r, 𝒞 = C(a, b)
  (no other (L, r)-monomials), where A_L, A_r, B_r, C are fixed real-analytic functions of (a, b) (polynomials and
  e^{−2G(a,b)}·polynomials, G(a, b) := a + p(a² + b²) + q(a² − b²)).
- Hence at a point with f > 0: **NEC(E) ⇔ A_L ≤ 0, A_r ≥ 0, C ≥ 0, 4A_rC ≥ B_r²** (L ≤ 0 makes A_L L n_s² ≥ 0;
  the rest is the 2×2 form in (r n_s, n_x)). Where f = 0 every jet of fb vanishes, w's jets vanish, E = 0.

## 2. Exact sign on a cone (proof with uniform control)
Taylor data at (a, b) = 0 (VERIFIED, exact; for general p, q):
A_L = −4[(1 − β + p − 3q)a² + (1 + p + 3q)b²] + O(ρ³), A_r = −2[(7 − 2β + 4p − 12q)a² + (4 − 2β + 4p + 12q)b²] + O(ρ³),
B_r = 12(1 − 8q)ab + O(ρ³), C = −6[4q a² + (1 − 4q)b²] + O(ρ³), ρ := F̃ = |(a, b)|. (No constant or linear terms:
E⁽¹⁾ ≡ 0 because w₁ = f cos x solves (1 + αΔ⊥)w₁ = 0.) With q = −1/4, p = −(6m + 17)/8:
**A_L₂ = −½[(2m − 3)a² − (15 + 6m)b²], A_r₂ = (2m − 3)a² + (15 + 2m)b², B_r₂ = 36ab, C₂ = 6a² − 12b².**
(p is the midpoint of the window 3q − 1 − m < p < 3q − (7 + 2m)/4, non-empty iff m > 3/2.)
**Cone.** τ := tan²x ≤ τ₀ := (2m − 3)/(400m), X0 := arctan √τ₀ (so τ₀ ≤ 1/200 and 15 + 6m ≤ 16m). With a² = ρ²/(1 + τ) ≥ ρ²/1.005:
- −A_L₂ ≥ ½[(2m − 3) − 16m τ₀]a² = 0.48(2m − 3)a² ≥ 0.47(2m − 3)ρ²;
- A_r₂ ≥ (2m − 3)a² ≥ 0.99(2m − 3)ρ²;  C₂ ≥ (6 − 12/200)a² ≥ 5.9ρ²;
- D₄ := 4A_r₂C₂ − B_r₂² ≥ [4·5.94(2m − 3) − 1296τ₀]a⁴ ≥ [23.76 − 2.16](2m − 3)a⁴ ≥ 21(2m − 3)ρ⁴ (1296/(400m) ≤ 2.16).
**Remainders.** K ∈ {A_L, A_r, C} is real-analytic in (a, b) with K(0) = 0, ∇K(0) = 0, so Taylor on the closed unit
disc gives |K − K₂| ≤ M_K ρ³; D := 4A_rC − B_r² vanishes to order 4 with quartic part D₄, so |D − D₄| ≤ M_D ρ⁵
(M_K, M_D depend on m only). **Hence for 0 < ρ ≤ ρ₀ := min(1, 0.47(2m − 3)/M_{A_L}, 0.99(2m − 3)/M_{A_r}, 5.9/M_C,
21(2m − 3)/M_D) the four conditions hold strictly on the whole cone |x| ≤ X0**, uniformly in x. Since ρ = εf ≤ ε/e,
NEC holds exactly at every point with |x| ≤ X0 for ε ≤ ε₀ := e ρ₀ (and trivially where f = 0).
(For the Lean kernel: the same statement in the form of `sign_kernel`, two-variable: ∃ ρ₀ > 0 ∀ ρ ∈ (0, ρ₀], |x| ≤ X0:
A_L ≤ 0 ∧ 0 ≤ A_r ∧ 0 ≤ C ∧ B_r² ≤ 4A_rC, by continuity of K/ρ² − K₂/ρ² on [0, 1] × [−X0, X0].)

## 3. Numerics (illustration only; exact coefficients in floats)
Largest |x| range found with all four conditions on 0 < ρ ≤ ρ₀/2: m = 2: ρ₀ ≈ 4.4e−3, |x| ≤ 0.13 (the proof's X0 =
arctan √(1/800) ≈ 0.035); m = 1.6: ρ₀ ≈ 8.8e−4, 0.065; m = 1.55: ρ₀ ≈ 3.9e−4, 0.05; m = 5: 0.275; m = 20: 0.385.

## 4. Region, chart, Cauchy time, axis (hand; the anec-wgh-full lemmas with q e^x replaced by 2q cosh x)
- Q := 1/(2 cosh X0) < 1/2. q₊(s) := Q·smoothTransition(2s + 3) (0 for s ≤ −3/2, Q for s ≥ −1, non-decreasing),
  q₋(s) := q₊(−s), q̂ := q₊q₋/Q = min(q₊, q₋). E(v) := expNegInvGlue v.
- **ρ±(s, x) := (1/6)E(1 − 2q±(s) cosh x).** With v = 1 − 2q cosh x: |∂ₓ(2q cosh x)| = 2q|sinh x| ≤ 2q cosh x = 1 − v,
  so (∂ₓρ)² ≤ (1/36)E(v)²(1 − v)²/v⁴ ≤ (2/3)E(v) = 4ρ (E(v) ≤ 24v⁴, 0 < v ≤ 1), the SAME bound as R2 with equality
  replaced by ≤; ∂ₛρ₊ = −(1/3)E′(v)q₊′ cosh x ≤ 0, ∂ₛρ₋ ≥ 0; ρ₊ constant for s ≤ −3/2.
- H, h₊ = H(s, ρ₊), h₋ = −H(−s, ρ₋) unchanged, so 2∂ₛh± + (∂ₓh±)² ≤ 0 (achronal graphs) by R2's argument verbatim.
  gap := h₊ − h₋ > 0 ⇔ 2q̂ cosh x < 1. On |s| ≤ 1: q̂ = Q, so gap > 0 ⇔ |x| < X0: **the lens over |s| < 1 lies in the
  NEC cone of §2**; for |s| ≥ 1 the metric is flat. On the axis x = 0: 2q̂ ≤ 2Q < 1, h₋ < 0 < h₊.
- Chart φ(y0, a, ξ, y3): s = a, **sinh x = sinh ξ/(1 + κ sinh²ξ)^{1/2}, κ := 4q̂(a)²/(1 − 4q̂(a)²)** (smooth, κ = 0 ⇒
  x = ξ), u = h₋ + gap·logistic(y0 − a), t = s/2 + u, z = s/2 − u, y = y3. Image of ξ ↦ x is exactly {2q̂ cosh x < 1}
  (cosh²x = 1 + sinh²ξ/(1 + κ sinh²ξ) < 1/(4q̂²)); inverse sinh ξ = sinh x/(1 − κ sinh²x)^{1/2}, y0 = s +
  ln((u − h₋)/(h₊ − u)). ∂x/∂ξ > 0.
- IsSpacetime.time, chart_cone, CauchyTime: R5/R6's proofs use only the achronality of h±, gap > 0 on the image,
  |h±| bounded, and continuity of the inverse on {gap > 0}: unchanged (Λ = ln(u − h₋) − ln(h₊ − u) non-decreasing
  along future causal curves; bounded y0 ⇒ s, Λ bounded ⇒ the Minkowski image converges inside the lens).
  ConfFlat with Ω = e^{w∘φ}; IsSpacetime.lorentz with P = J⁻¹e^{−w}.
- Axis Γ = {u = x = y = 0} in affine parameter (R8): w(s, 0) = εf + ε²(p + q)f² ≥ 0 for ε small (p + q < 0, εf|p + q| ≤ 1),
  compactly supported, not constant; complete null geodesic; achronal (u strictly increasing along timelike curves, u = 0
  on Γ); **ANEC = −2∫ψ′² dσ < 0**, ψ = e^{−w(s,0)} (R8's `ΓW_anec` argument for any such w).
- S := Ein g ∈ T_anom(1, −m) g: ConfFlat; S_cl := Ein − T^Q smooth, symmetric, conserved (div Ein = div H1 = div H3 = 0
  on conformally flat metrics; anec-wgh-full proves it per profile, the computation is generic in w), NEC by §1–§2.
- A_small(c): on the image, |s| ≤ 1 and |x| < X0 where w ≠ 0; every jet of w is ε × (bounded) there (fb and its
  derivatives bounded), so |scal| ≤ C₁ε and |λ| ≤ C₂ε (eigenvalue ≤ 4·max|Ric_ab|·e^{−2w}, R10's argument; w ≥ 0 on
  the region for small ε since cos x > 0 on |x| < X0). Take ε ≤ min(ε₀, c/C₁, c/(m C₂)); homothety k = α gives every α > 0.

## 5. Lean (Stage 2)
Stage 1: AuditL2 K50 PASS (own code, Identity A to 40 digits, B, §2, §4 ρ bound and chart; not re-read by K50: gap/lens
carry-over, now certified by Lean). Statement: AuditL2 K51 SOUND; locked as `anec-wgh-mirror`, Challenge sha256
080fc447c952ac26684a68f41708b145c293a0a372f5647cbcc9ad3358359be5 (= anec-wgh-full's Challenge, lines 1-261 byte-identical,
only the root changed):
`wgh_mirror (α β c : ℝ) (hα : 0 < α) (hβ : β < -(3 / 2) * α) (hc : 0 < c) : ¬ MC (T_anom α β) (fun g S => A_small α β c g S ∧ A_gh g S)`.
Main: /tmp/mirror/Main.lean, 4520 lines, sha256 b0a682bc5780fb913d41d0460e298e63226866c0c1571fd753e1b66051f3891b; import
Mathlib only, no sorry/axiom/set_option/native_decide; scratch lean_check 0 errors 80 s; `proof_submit_lemma` accepted,
axioms [propext, Classical.choice, Quot.sound].
Formal witness (differs from §1/§4 only in normalisation, all exact):
- α̂ := 1/σ², σ := sg γ = (2m - 3)/(6400 m), m = -β/α, γ := -(6m + 17)/8 (the p of §1), q = -1/4; profile
  w = a + γ(a² + b²) - ¼(a² - b²), (a, b) = ε fb(s)(cos σx, sin σx) (the α̂ = 1/σ² scalaron mode; thin cone by small σ
  instead of a β-dependent lens). g = k · φW*(e^{2w}η), k = α σ² (homothety: T^Q[α, β](k g₀) = T^Q[1/σ², -m/σ²](g₀)).
- E identity (Lean `enn_jets` + `AJ_sub`/`BJ_sub`/`CJ_sub` + `enn_wW`): (εf)² E(v, v) = KLp·ε²(f f″ - f′²) n_s² + Krp (εf′)² n_s²
  + KBp (εf′)(εf) n_s n_x + KCp (εf)² n_x², polynomial coefficients (σ-general version of §1 Identity B).
- Sign kernel (Lean `mirror_kernel`): for m > 3/2, 0 < σ ≤ 1, ∃ F₀ > 0 with KLp ≤ 0, Krp ≥ 0, KCp ≥ 0, KBp² ≤ 4 Krp KCp for
  0 < F ≤ F₀ on the cone 400 m s² ≤ (2m - 3) c², c² + s² = 1 (exact decompositions K = F²K₂ + F³Q₃ + (e^{-2Fg} - 1 + 2Fg)F Q₁,
  compactness bounds on Q₃, Q₁, g; leading forms KL₂ ≤ -(2/5)(2m-3), Kr₂ ≥ (4/5)(2m-3), KC₂ ≥ 4σ², disc ≥ 16σ²(2m-3)).
- Lens: anec-wgh-full's lens with e^x replaced by cosh x (ρ± = E(1 - q± cosh x)/6, (∂ₓρ)² ≤ 4ρ via sinh² ≤ cosh²), two-sided;
  chart x = arsinh(sinh ξ/√(1 + κ sinh² ξ)), κ = q̂²/(1 - q̂²), inverse arsinh(sinh x/√(1 - κ sinh² x)); gap > 0 ⇔ q̂ cosh x < 1.
  On |s| < 1: cosh x < 2 ⇒ x² < 8 ⇒ sin²(σx) ≤ 8σ² ⇒ the cone (Lean `cone_of_cosh`). CauchyTime proof of anec-wgh-full
  unchanged (holds for every conformal factor).
- A_small: all jets |∂^{≤2}w| ≤ ε(M + 4M²(|γ| + 1)) globally; |w| ≤ 1/2 gives |scal| ≤ 144δ, |λ| ≤ 192δ; ε chosen with
  144δ ≤ cσ², 192 m δ ≤ cσ². Axis: w(s, 0) = εfb + (γ - ¼)(εfb)², complete, achronal, ANEC = -∫2 w_s² S′² < 0 (needs
  2ε(¼ - γ) < 1).
Plain verify: id 374 **accepted, exit_code 0**, kernels nanoda + lean-default (solution sha b0a682bc...). Paranoid: AuditL2's
slot; final source check AuditL2 K53 PASS (sha, prelude, root, token scan); **paranoid id 376 accepted, exit 0, all 6
kernels: TERMINAL (K53)**. Not certified: the physical reading (the lens is extendible and null-incomplete off the axis, as
for wgh_full); anything under A_complete; T^Q as a quantum stress tensor.
