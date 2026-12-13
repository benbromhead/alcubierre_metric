# small4.md — boost loophole of A_small, and MC[T_anom, A_small ∧ A_complete] / MC[T_anom, A_bdd ∧ A_complete] for αβ ≠ 0 (task #125, Small4; auditor RefF)

Tags as decisions.md item 2. Units 8πG = 1, signature (−+++), T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H, E := Ein − T^Q (= S_cl on shell).
η = −2 ds du + dx² + dz² (s, u null). For g = e^{2w}η = ψ⁻²η: R_ab = −2(w_ab − w_a w_b) − η_ab(□w + 2|∂w|²),
R = −6e^{−2w}(□w + |∂w|²), E(n,n) = R_nn(1 − ((α+2β)/3)R) + (α/3)∇_n∇_nR + β g^{ce}R_ncR_ne (audit-D §3.1).
r := |α|/|β|. "Small's plane theorem" = small.md 0.5 (kernel FORMAL `anec-small-plane` clause 2, bridge c0 = 3/35, hand+sympy).

## 0. Verdict
1. **Loophole, class (a): bent profiles. Exact reduction (VERIFIED) + rigidity for α < 0 (hand; kernel FORMAL).**
   g = ψ(y)⁻²η, y := x + φ(s), φ, ψ > 0 arbitrary smooth. Ric = (static part of ψ(x)⁻²η at x = y) − 2w_yφ″(s) ds⊗ds:
   a null-dust component of ARBITRARY frame amplitude, invisible to A_small: char. polynomial of g⁻¹Ric = that of the
   static profile (eigenvalues λ₁ = 3(ψψ″ − ψ′²) once, λ₃ = ψψ″ − 3ψ′² three times). For every null n, ξ := n_sφ′ + n_x:
   **E(n,n) = ξ²P(y) + φ″(s)n_s²Q(y)**,  ψP = 2[ψ″ + αψ²ψ⁗ − 5αψψ″² + 2(β−α)ψ′²ψ″],
   ψQ = 2[ψ′B₁ + αψ²ψ‴], B₁ := 1 − (5α+2β)ψψ″ + (4α+2β)ψ′²   (′ = d/dy).
   NEC ⟺ P ≥ 0 on ℝ (ξ free, y onto ℝ) and φ″Q ≥ 0; so Q ≤ 0 on ℝ if φ″ < 0 somewhere, Q ≥ 0 if φ″ > 0 somewhere.
   y ↦ −y maps P ↦ P, Q ↦ −Q (mirror), so WLOG φ concave, Q ≤ 0. Bending makes completeness ONE-SIDED: the bent lines
   see y → −∞ only (a concave non-affine y(σ) = x₀ + n^xσ + φ(n^sσ)), the end y → +∞ is never reached.
   **THEOREM A (α < 0, every β ≠ 0).** A bent member of T_anom α β with A_small[α,β;c], c ≤ c_A(r) := min(3/35, 3/(46r + 20)),
   and A_complete is flat. Proof. (i) A_small: 2ψ′² = λ₁/3 − λ₃ ⇒ ψ′² ≤ 2c/(3|β|), |ψψ″| ≤ c/|β| ⇒ |B₁ − 1| ≤ c(23r + 10)/3 ≤ 1/2.
   (ii) Q ≤ 0, α < 0 ⇒ ψ‴ ≥ B₁ψ′/(|α|ψ²) ≥ ψ′/(2|α|ψ²) wherever ψ′ ≥ 0. (iii) No stretch from a local min a to the next
   local max b (ψ′ > 0 on (a,b)): ψ″(b) − ψ″(a) ≥ (1/(2|α|))(1/ψ(a) − 1/ψ(b)) > 0 contradicts ψ″(a) ≥ 0 ≥ ψ″(b). So ψ′ has
   eventually one sign. (iv) Eventually ψ′ > 0: ψ″ increasing, ψ′ bounded (i) ⇒ ψ″ → 0 ⇒ ψ″(y) ≤ −(1/(2|α|))(1/ψ(y) − 1/ψ(∞));
   ψ unbounded would give ψψ″ ≤ −1/(2|α|), R ≤ −3/|α|, |α||R| ≥ 3 > c. So ψ is bounded above as y → +∞, ∫^{+∞}ψ⁻² = ∞.
   (v) Completeness of the bent s-lines (|dy/dσ| ≥ δ > 0 on their y → −∞ end) gives ∫_{−∞}ψ⁻²dy = ∞. (vi) Hence every null
   line of the static metric ψ(x)⁻²η crossing the planes is complete, obeys NEC (E = n_x²P ≥ 0) and A_small(3/35): Small's
   plane theorem ⇒ ψ′ ≡ 0. ∎  (φ″ of both signs ⇒ Q ≡ 0, covered; φ affine = static, Small directly.)
   **α > 0:** steps (iv) and the mirror work (eventually increasing unbounded ψ ⇒ αψψ″ ≥ 1/2 ⇒ |α||R| ≥ 3 − 8cr), but (iii)
   fails: OPEN only for profiles whose unseen end OSCILLATES with unbounded amplitude (U := ψ + αψ²ψ″ obeys
   U′ ≤ O(c)|ψ′|, so the total variation must exceed ψ by a factor ~1/c). RefD's W_GH (y = ln F = x − s²/(2ℓ²) + ln ε, α < 0)
   is in this class: by Theorem A it has no null-complete extension WITHIN THE BENT CLASS under A_small(c_A) (RefF wording).
   AUDIT: RefF #724 PASS (identity re-derived with own full-tensor code; steps (i)-(vi), mirror, Q ≡ 0 case re-checked).
2. **Loophole, class (b): null-Killing profiles g = e^{2w(u,x,z)}η (∂_s null Killing; u ↦ λu, s ↦ s/λ is an η-isometry,
   so the u-dependence is pure boost gauge and A_small sees only transverse jets). Exact reduction (VERIFIED + hand).**
   E_ss = E_sx = E_sz = 0; E_xx + E_su, E_zz + E_su, E_xz and the char. polynomial of g⁻¹Ric contain NO u-derivative.
   For n = ∂_s + a e + (a²/2)∂_u: E(n,n) = a²(E_ee + E_su) + O(a³) ⇒ NEC implies, for every u₀, NEC of the static slice
   g_{u₀} := e^{2w(u₀,x,z)}η (for it E(n,n) = |n_⊥|²(E_êê + E_su) exactly); A_small(c) of g ⟺ of every slice.
   **Reduction (RefF #724: identities VERIFIED; GAP fixed by an explicit hypothesis):** A_complete of g does NOT give null
   completeness of the slices (crossing geodesics have u = u₀ + (a²/2)σ, never inside one slice). So: if two-variable static
   profiles are rigid under NEC ∧ A_small(c) ∧ (slice null-complete), and every slice g_{u₀} is null complete (an added
   hypothesis; a transfer from A_complete of g is OPEN), then w = w(u), Ric = −2(w″ − w′²)du⊗du,
   R ≡ 0, ⁽¹⁾H = ⁽³⁾H = 0, S = S_cl obeys NEC, every ANEC integral ≥ 0 (= 0 by small3 0.2). Conversely a non-flat static
   slice with ψ bounded and one integrable crossing line is itself a violator. Under the slice hypothesis the loophole adds
   nothing in this class.
   **Consequence of 1-2:** a violator using the loophole needs no null Killing vector and no bent structure (or α > 0
   oscillating ends); the symmetric loophole classes reduce to static problems, where A_small and frame bounds agree.
3. **Second order about Minkowski, β < 0: rigid with no bound on V (hand; RefF #724 PASS; closes flag #694 at that level).**
   Fejér weight: W_L(x_⊥) := ∫(1 − |s|/L)_+ w₁,s² ds. The second-order NEC (audit-D 3.2) integrated with it along each line:
   6W_L − 2βΔ_⊥W_L ≤ 4 sup|ũ₂|/L + (4|β|/L)|∫ sgn(s) ∂_u(w₁,s²) ds| → 0 (ũ₂ bounded, w₁,s w₁,su integrable on lines);
   W_L ↑ V := ∫w₁,s² ds. β < 0: W_L − O(L⁻¹)|x|² is superharmonic, so V(p) < ∞ at one point (the given line) bounds all disc
   means ⇒ V ∈ L¹_loc, and 6V + 2|β|ΔV ≤ 0 in D′(ℝ²): V ≥ 0 superharmonic on ℝ² ⇒ constant ⇒ V ≡ 0. No bound on V is used;
   the hypothesis sup_{x⊥}∫|∂_u(w₁,s²)| ds < ∞ IS frame-dependent (RefF). β > 0: needs V bounded (small3 0.4).
4. **A_bdd (the frame-bounded reading, spec item 2):** A_bdd(c) := ConfFlat with φ = id (g = ψ⁻²η on the chart),
   m ≤ ψ ≤ M, and |α|^{1+k/2}|∂^k Ric|_η ≤ c (k = 0, 1) in the η-frame (bounded boost w.r.t. ∂_t). Under it A_complete is
   automatic (ψ bounded) and V_L is bounded for each L. Status: TRUE at second order for both signs of β (item 3 for β < 0,
   small3 0.4 for β > 0); non-perturbatively OPEN (§2 route).

| class | A | verdict | level |
|---|---|---|---|
| bent ψ(x + φ(s)), α < 0 (W_GH's class) | A_small(c_A(r)) ∧ A_complete | TRUE, rigid (flat) | VERIFIED identities + hand + kernel FORMAL (`anec-small-plane`) |
| bent, α > 0 | same | TRUE unless the unseen end oscillates with unbounded amplitude (OPEN) | hand |
| null-Killing w(u, x_⊥), slices null complete (added hyp.) | A_small(c) | ⟸ static two-variable rigidity at the same c | VERIFIED + hand, RefF PASS |
| αβ ≠ 0, 2nd order, β < 0 / β > 0 | A_complete + ∫|∂_u(w₁,s²)| bounded / A_bdd ∧ A_complete | TRUE (rigid) | hand, RefF PASS (β < 0) |
| αβ ≠ 0, general conformally flat | A_small ∧ A_complete; A_bdd | OPEN | — |

## 1. Checks (math_python; scripts deleted after use)
- r2_125_a: generic W(x + φ(s)), symbolic α, β, null n = (n_s, (n_x² + n_z²)/(2n_s), n_x, n_z): `E_nn residual: 0` against
  ξ²P + φ″n_s²Q; ψ-forms of P, Q as in item 1.
- r2_125_c: `bent charpoly - static charpoly (shifted): 0`; static charpoly `(λe^{2W} + 3W″)(λe^{2W} + 2W′² + W″)³e^{−8W}`;
  V(u,x,z): `E_ss, E_sx, E_sz = [0, 0, 0]`, `E_xx+E_su / E_zz+E_su / E_xz contains u-derivatives: False`,
  `charpoly contains u-derivatives: False`.
- r2_125_b (exploratory): vacuum (P ≡ 0) trajectories of the bent ODE from ψ = 1 ∓ εe^{y} (α = −1, β ∈ [0.8, 30]): none
  turns around; all reach ψ → 0 or blow up with |α||R| or |β||λ| ≥ 0.27 first (consistent with Theorem A).

## 2. Dead ends, corrections, route for the general case
- CORRECTION (own error, first draft of this file): "A_small ⇒ |ψ′| bounded ⇒ crossing lines complete" is FALSE: linear
  growth of ψ gives ∫ψ⁻² < ∞. Theorem A needs steps (iii)-(v) for that reason; bending makes the unseen end free.
- General route (hand, not closed): integrate Small2's exact identity S_cl(k,k) = Fκ − f″ + 4βψ⁴|∇_⊥ψ_s|² divided by F over
  a null hyperplane with a cut-off. Good side: 2∫ψ_s² + ∫ψ²f_s²/F² − 4β∫ψ²|∇ψ_s|²/F; bad side 2β∫ψ²f_sτ_s/F², τ = ψΔ_⊥ψ +
  2ψ_sψ_u − |∇_⊥ψ|². Its main part −2β∫ψ³∇_⊥f_s·∇_⊥ψ_s/F² cancels the β-gradient term EXACTLY when f_s = 2ψ_s (first-order
  vacuum), leaving 6∫ψ_s² (the second-order "−6V"). A non-perturbative proof needs ∫|∇_⊥(f − 2ψ)_s|² ≤ C c·(good terms):
  the scalaron must track 2ψ in transverse-null H¹; NEC gives h := 2ψ − f null-convex up to O(c)|κ| + |β|Σ only pointwise.

## 3. HANDOVER (decision 6; task #125 released `open`)
State: items 1-3 audited by RefF #724 (PASS; wording + the null-Killing slice-completeness gap applied above). No Lean yet.
Slug reserved: anec-small-complete-3. Open sub-question from the audit: transfer of A_complete of g to the static slices.
Next, in order:
(a) Lean kernel for Theorem A (pure 1-D real analysis; Challenge in a fresh namespace, no tensor prelude needed), H := ψ″ + 1/(2Aψ), A = |α|:
   (K1) no strict min→max stretch: a < b, ψ′(a) = ψ′(b) = 0, ψ′ > 0 on (a,b), ψ‴ ≥ ψ′/(2Aψ²) on [a,b], ψ > 0 ⇒ False
        (H monotone on [a,b]; ψ″(a) ≥ 0, ψ″(b) ≤ 0 from one-sided quotients; ψ(b) > ψ(a)).
   (K2) eventually increasing: ψ′ ≥ 0 and ψ‴ ≥ ψ′/(2Aψ²) on [y₀,∞), |ψ′| ≤ K, ψψ″ > −1/(2A) ⇒ ψ bounded above on [y₀,∞)
        (H ≥ H(y₀) > 0; ψ → ∞ would force ψ″ ≥ H(y₀)/2 eventually, ψ′ unbounded).
   (K3) completeness: ψ > 0 continuous, ψ ≤ M on [0,∞) ⇒ t ↦ ∫₀ᵗ ψ⁻² tends to +∞.
   Hand glue: components of {ψ′ > 0} ∩ (0,∞) are (K1)-excluded unless unbounded; then (K2); A_small ⇒ ψψ″ = R/6 + 2ψ′² ≥
   −c/(6|α|) > −1/(2|α|) for c < 3, and B₁ ≥ 1/2 (item 1(i)). Then Small's plane theorem (FORMAL).
(b) α > 0 bent class, oscillating unseen end: try the exact identity (μψQ)′ = μψP + 2μS, μ = ψ^{3+2β/α},
    S = ((3α+2β)/α)ψ′²/ψ + [9α + 2β − (3α+2β)(5α+2β)/α]ψ′²ψ″ + ((3α+2β)(4α+2β)/α)ψ′⁴/ψ − 2βψψ″² (hand from item 1's P, Q;
    re-derive with sympy before use): for α > 0, −(3/2)α < β < 0 it gives S ≥ 0 at small c, hence μψQ non-decreasing.
(c) Static two-variable profiles e^{2w(x,z)}η (the kernel of class (b)): NEC ⟺ E_⊥ + E_su·1 ⪰ 0 on ℝ²; first order:
    W := w₁ + αΔw₁ concave on ℝ² ⇒ (1 + αΔ)w₁ = const; try Theorem A's ODE barrier along lines + 1-D transverse averaging.
(d) General αβ ≠ 0: §2 route. Strategies tried and why they fail: small2 §3, small3 §3, and §2 above.
