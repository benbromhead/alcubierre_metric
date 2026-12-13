# small17.md — SMALL-P4: class ψ(u,x,y), sectors β>0 and α>0 λ<0: static two-variable identity, 2-D Landau, 2-D H′ (task #474, TwoVar; auditor AuditJ)

Tags as decisions.md item 2. Notation as small12/13/14: g = ψ^{-2}η, a = α, b = β, λ = 3 + 2β/α, r = |β|/|α|, e = −2α(ψΔψ − 2N),
N = |∇ψ|², R1 = literal A_small(c) ∧ A_complete. Static: ψ(x,y), lines along x ("generator"), transverse y ("slice"), v := ψ_x,
q := ψ_y, X = v, Y = ψe_x, D_t := 2 + (λ−1)e − 4βq², D0 := 2 + (λ−1)e, D_full := D_t − 4βv², χ = e^{−σe}, J := D_t v − ψe_x, W := χψJ.
Static NEC ⟺ the 2×2 block M ⪰ 0 (M_nn = ψE(k_n,k_n), k_n = ½∂_s + ∂_u + n; AuditI's h.py form).

## 0. Verdict
| statement | level |
|---|---|
| (1) static ψ(x,y): exact transverse identity (S1) — the P2 identity of small12 4.2 plus an x-DIVERGENCE Ξ and O(c) form terms; the along-line jet ψψ_xx of e cancels the longitudinal β-pump 4βψψ_xx² exactly | VERIFIED sympy (/tmp/r2_474/c.py residual 0; mutation 8→7 in Ξ detected) |
| static (I2) holds verbatim; (I1) acquires exactly one x-divergence g = \|β\|Γ1′ (I1_s); cross entry M_xy = J_y + R1s v_y + R2s v, R1s = 4β(ψΔψ − v²); J̃ := J + R1s v has J̃_y free of v_y | VERIFIED (c.py, b.py own full tensor, e.py; mutation 5→4 in (I1_s) detected) |
| **Theorem X_s**: static ψ(x,y) on ℝ², EVERY α ≠ 0, β ≠ 0, NEC, literal A_small(c), A_complete, H_temp_s(N) ⟹ **flat** for c ≤ c_s(N, r). Decides static ψ(x,y) in BOTH remaining sectors (β>0; α>0, β<−(3/2)α) | absorption + Riccati bound **FORMAL `anec-small-static-absorb`** (plain 241); P2 X_cross chain (AuditJ J15 PASS) + static extras (sec. 1.3) hand, bridge audit pending |
| (2) class (b): each u-slice block of the NEC is EXACTLY the static NEC block of ψ(u0,·,·), and the transverse Ricci data are u-free | VERIFIED (/tmp/r2_474/d.py, full tensor ψ(u,x,y), residual 0) |
| 2-D Landau: √\|β\| ψ\|∇_⊥e\| ≤ 2c and \|β\|r ψ²\|∇e\|² ≤ 13c² on every slice (c ≤ 1/200), from the directional slice NEC (N_n), every sign of β | hand on FORMAL Landau clauses (anec-small-slice-kernels 1-2, abstract) |
| 2-D generator flux identity, (I1_2d), (I2_2d) (plane-integrated, any weight w(x,y)) | VERIFIED (/tmp/r2_474/f.py, residual 0) |
| **Theorem H′_b**: class (b), α ≠ 0, β ≠ 0, R1, ψ(u,p0) ≤ C0(1+\|u\|)^γ on one generator with **γ < 1/4**, tempered ⟹ flat | hand on VERIFIED identities + FORMAL kernels (slice-kernels, window-riccati, static-absorb) |
| (3) **Theorem R_b** (slice reduction): a u-slice whose static metric has two non-parallel complete lines is constant; if every slice has them, the member is flat (every sector) | hand on (2) + Theorem X_s + FORMAL plane theorem |
| class (b), remaining | OPEN: slices fast (∫ψ^{-2} < ∞) along every line of all but one direction, not uniformly in u, with generator growth γ ∈ [1/4, 1/2]; sec. 3.2 |

## 1. Static ψ(x,y) (task item 1)
### 1.1 Identities [VERIFIED]
(S1) for any weight w(y): **wW_x = wχψM_xx + wχ[D0X² + (λ−1−σD_t−2β/α)XY + σY²] + Cv² + ∂_yΦ + ∂_xΞ + wχ[−8βv²X² + σ(8βv² − 4βψψ_xx)XY]**,
C, Φ = the P2 expressions of small12 4.2 with (u,x) → (x,y); **Ξ = −4βwχψ²vv_x + 8βwχψv³.** Leading form: λ − 1 − 2σ − 2β/α = 2 − 2σ: b-free, as in P2.
Mechanism: the static scalaron relation ψv_yy = [P2 expression] − ψv_xx + 3vv_x; the extra −ψv_xx produces −4βψ²(vv_x)_x = ∂_x(…) − 4βψ²ψ_xx² + …,
and −4βψ²ψ_xx² cancels the static NEC's +4βψψ_xx² (raw residual before Ξ: βw(−4ψ²vv_xx − 4ψ²v_x² + 16ψv²v_x), a.py).
(N_s) ψM_yy = ψD_fullψ_yy − (ψ²e_y)_y + 4βψ²(ψ_yy² + ψ_xy²); by rotation covariance (N_n) along every direction n.
(M_xy) ψE_xy = J_y + R1s ψ_xy + (8βqq_y − λe_y)v, **R1s = (3−λ)e + 8βq² + 4βv² = 4β(v² + 2q²) − (2β/α)e = 4β(ψΔψ − v²)** (b.py: P2 form + 4βv²ψ_xy).
(I2) verbatim (residual 0). (I1_s): **wχψ²(v_x² + v_y²) = rhs1 + ∂_yF1 + ∂_x(wχψ²vv_x) − 5wχψv²v_x + σwχψY vv_x** (rhs1, F1 of small12 5.1).
(I2′) −4βσwχψ²e_y vv_y = −∂_y(2βσwχψ²e_yv²) + 2βσ[w_yχψ²e_y − σwχψ²e_y² + wχψD_fullψ_yy + 4βwχψ²(ψ_yy²+ψ_xy²) − wχψM_yy]v².
### 1.2 Literal A_small in the static case (small13 4.1)
|e| ≤ c/3, |β|N ≤ c, |βψψ_nn| ≤ c, |βψψ_xy| ≤ c/2, |βR| ≤ 4c, |(λ−1)e| ≤ 10c/3. Unlike P2, ψψ_xy = ψv_y (the analogue of ψψ_ux) IS a curvature jet.
### 1.3 The three changes against P2's X_cross chain (small12 sec. 12)
(i) (h3) without z: J̃ := J + R1s v gives J̃_σ = ψM_xy − ψR2s v + (R1s)_σ v, |(R1s)_σ| ≤ 4cL·(1 + 4) + 2rE/√|β| (L = √(c/|β|)), the same order as P2's
ψR2; so TV_W(J̃) ≤ √(2.2c A_W/(|β|ε)) + K_R′c(1+√r)|β|^{-1/2}ε^{-1/2}‖v‖_W and Δ ≤ CA·A + C2y² + CR′x² (the R1s v difference is O(c)‖v‖).
(ii) correlation term. β < 0: (I2′) — every term is ≥ 0 or O(c + ω1E)v² (−2βσψM_yy ≥ 0, −2βσ²ψ²e_y² ≥ 0, 8β²σψ²(…) ≥ 0): no z, KE = 0.
β > 0: kept explicitly, ≥ −4σE x z (KE = 6E at σ = 3/2), and (I1_s)×|β| gives (h4) z² ≤ rz(x² + y² + H) + g, g := |β|Γ1′, Γ1 := ∫wχψ²vv_x dy,
rz = r/2 + O(1) (extras: 5|βψψ_xx|v² ≤ 5cv², σ|βψψ_xx||vY| ≤ σc|v||Y|, weight term ≤ c(k v² + εψ|T||v|) ≤ c(x² + e√H x)).
(iii) functional: 𝒲_s := ∫(wW − Ξ)dy + μ|β|Γ1, μ = KE/(2θ); Gc := −∫Ξ + μ|β|Γ1 has Gc² ≤ (12c + μc)²𝒫x² (|Ξ| ≤ 12c wχψ|v|, |β||ψψ_xx| ≤ c,
∫wχψ|v|dy = ∫ωχψ|v|dσ ≤ √𝒫 x). With w = w(x,y) the frozen-w identity adds −∫(w_x/w)Ξ = O(c)(x² + √H x) to κ.
Static extras to κ: form terms ≤ (8 + 6σ)c = 17c; |(λ−1)e| ≤ 10c/3 (better than P2's 14c/3).
### 1.4 Theorem X_s [hand assembly; kernels FORMAL/pending]
Hypotheses: ψ(x,y) > 0 smooth on ℝ², α ≠ 0, β ≠ 0, NEC, literal A_small(c), A_complete, H_temp_s(N): on compact x-sets every ∂_x^i∂_y^jψ with
i ≥ 1, i + j ≤ 4, times ψ^{i+j−1}, is ≤ C(1+|y|)^N. Conclusion: c ≤ c_s(N, r) ⟹ ψ constant (flat).
Proof. Weight w = ψ^{-1}e^{−ε|σ|}, σ = ∫_{y0}^y dy′/ψ, ϵ := ε√|β| = c^{1/3}, σ_χ = 3/2, T := ∫_{y0}^y ψ_x/ψ² (∂_xσ = −T, ψ_x = ψ∂_σT): every step of
small12 12.1-12.2 is 1-D calculus in σ at fixed x and transfers with (u, x) → (x, y), giving (h1) A + H/2 + y² − κ_s(x²+y²+H) − KE x z ≤ F1
(F1 := d/dx ∫(wW − Ξ)dy, κ_s = κ_P2 + 17c + O(c)), (h2) reverse Hardy (C1, C3 unchanged), (h3) of 1.3(i), (h4) of 1.3(ii), (h5) the k = 1 bound
(∫wW)² ≤ 9𝒫(H + y²) (by parts, T(0) = 0), (h6) of 1.3(iii). Kernel `static_absorb` (θ := √rz; κ′ = κ_s + KE√rz = O(c^{2/3}) + O(c(1+√r))):
**𝒲_s′ = F1 + μg ≥ (A + H + y²)/4 and 𝒲_s² ≤ 4K𝒫𝒲_s′**, 𝒫 = ∫ωχψ²dσ ≤ 2ψ0(x)²/(ε − 2κ0), ψ0(x) := ψ(x, y0). Hence 𝒲_s′ ≥ θ′𝒲_s²/ψ0²; the
x-line through (0, y0) is complete (∫ψ0^{-2}dx = ∞ both ends) ⟹ riccati_weight (FORMAL) ⟹ 𝒲_s ≡ 0 ⟹ A + H + y² ≡ 0 ⟹ x² ≡ 0 ⟹ ψ_x ≡ 0.
ψ = ψ(y) is plane-symmetric: FORMAL anec-small-plane clause (2) on a complete y-line ⟹ ψ constant. H_temp_s: differentiation of 𝒲_s under ∫dy
and vanishing of the ∂_y-fluxes (decay e^{−ε|σ|} vs polynomial growth, as small14 3.5(viii)). All four smallness conditions of the kernel are
O(c^{1/3}) or smaller: c_s(N, r) > 0 (not uniform as r → ∞ or r → 0, as for X_cross).
Coverage: β > 0 (every α) and β < 0 (every α, in particular α > 0, λ < 0, where Theorem S fails). β < 0, λ > 0 also has Theorem S (no H_temp_s).

## 2. Class (b): slices and the 2-D Landau bound (task item 2)
2.1 [VERIFIED d.py] For ψ(u,x,y): E_ss = E_sx = E_sy = 0; NEC for k = A∂_u + B∂_s + n (2AB = |n|²) is the 3×3 block [[E_uu, E_un],[E_nu, E_nn + E_us]] ⪰ 0;
its transverse 2×2 part ψ(E_ij + E_usδ_ij) equals the static block (M_xx, M_xy, M_yy of sec. 1) of the static metric ψ(u0,·,·), residual 0; Ric_xx,xy,yy,
Ric_us and R contain no u-jets. So every u-slice is a static NEC + literal-A_small profile (completeness of its lines is NOT implied).
2.2 2-D Landau. (N_n) along a line of direction n in a slice: G_n := ψ²e_n has ∂_nG_n ≤ ψD_fullψ_nn + 4βψ²|D²ψ n|² ≤ B := (2 + 7.4c + 5c)c/|β| (β > 0;
for β < 0 the last term is ≤ 0), |e| ≤ A := min(c/3, (4/3)c/r) (|βR| ≤ 4c), |ψ_n| ≤ L = √(c/|β|). P2's Landau (small12 5.2; abstract FORMAL clauses) on
the line in direction ∇e (room: the line lies in the slice; one side suffices) gives √|β|ψ|∇e| ≤ 2.12√(A·2.07c) ≤ 1.76c and |β|rψ²|∇e|² ≤ 12.2c².
2.3 Theorem H′_b [hand]. α ≠ 0, β ≠ 0; class (b) on ℝ³ × ℝ_s; NEC; literal A_small(c); A_complete; ψ(u, p0) ≤ C0(1+|u|)^γ, γ < 1/4; (H2) of small12 5.4
in 2-D and H_temp_s on slices. Proof: plane-integrated generator identity (f.py) + (I1_2d), (I2_2d) (f.py) with σ = 2 and 2-D window
w_X(p) = (1 + |p−p0|²/X²)^{−p/2}, p = 2N + 8; ω1 ≤ p√|β|Ψ/(2X) + p√c, ω2 likewise; the sec. 5.3 chase (FORMAL slice-kernels clause 3: inputs E ≤ 2c,
E²r ≤ 49c², all in |β|) gives 𝒲′ ≥ Q/4 for |u| ≤ U(X) ~ X^{1/γ}; 𝒫 ≲ X⁴; window-riccati (FORMAL) ⟹ ∫_{−U/2}^{U/2}Q ≲ X^{4−1/γ} → 0 ⟹ ψ_u ≡ 0
⟹ static ψ(x,y) ⟹ Theorem X_s ⟹ flat. (Confirms small12 13.1(c)'s exponent 1/4 with the missing Landau input now supplied.)

## 3. The u-dependent part (task item 3)
3.1 Theorem R_b [hand on 2.1 + X_s]. Fix u0. If the static metric ψ(u0,·)^{-2}η has a complete line in direction n and one in a direction n′ ∦ n,
and H_temp_s holds on the slice, then ψ(u0,·) is constant: X_s's argument uses only the slice block (2.1), the slice A_small data (2.1) and one
complete line (Riccati along n ⟹ ∂_nψ ≡ 0 on the whole slice); ψ(u0,·) = f(m) is then plane-symmetric and FORMAL anec-small-plane clause (2)
on the n′-line gives f′ ≡ 0. If this holds for every u0, ψ = ψ(u), M_uu = 2ψ_uu ≥ 0, positive, convex, complete ⟹ constant: flat. Every sector.
3.2 Exact remaining obstruction (class (b), β > 0 or α > 0 λ < 0). A non-flat member needs (a) a slice u0 on which, for every direction except
at most one, EVERY line is incomplete at one end (∫ψ^{-2} < ∞: growth faster than √|t| along it, ≤ L|t|); (b) generator growth not O(|u|^γ) for
any γ < 1/4 (H′_b); (c) the fast slice ends cannot be cone-regular in u (else the tilted-null-line argument of small12 Theorem R, run ray by
ray, makes the tilted lines u = u0 + τ, p = p0 + mτn incomplete). Weights: point-centred physical weights still need k = 2 (small12 13.1(a)), so no
k = 1 Riccati in 2-D; 3.1 replaces the weight problem by a slice-completeness problem. Next: Theorem R in 2-D (cone-regular fast ends ⟹ contradiction
with A_complete) and an x-averaged replacement of cone-regularity (small12 6.4).

## 4. Lean
`anec-small-static-absorb`, root `StaticAbsorb.static_absorb` — **FORMAL.** Challenge /tmp/r2_474_chal.lean sha256
6ee106f9a5f303afbf4b750e7523bb53c65822d2136d47176be3bd11097d0cea (AuditJ SOUND #2382, own hand proof); locked; proof_submit_lemma accepted
(propext, Classical.choice, Quot.sound); **proof_verify plain id 241 ACCEPTED, exit_code 0**; solution /tmp/r2_474_main.lean (111 lines, sha256
cc39b0a3b1d217fb341938ed4be3e1f024bc5e7156695194c91ec6b3f92dbc37). Statement: abstract reals; (h1) F1 ≥ A + H/2 + y² − κ(x²+y²+H) − KE x z, (h2) x² ≤ C1H + C3Dl, (h3)
Dl ≤ CA A + C2y² + CR x², (h4) z² ≤ rz(x²+y²+H) + g, (h5) W0² ≤ 9P(H+y²), (h6) Gc² ≤ d²Px², C3CR ≤ 1/2 and three smallness conditions in
κ′ = κ + KE(θ + rz/θ)/2 ⟹ F1 + (KE/2θ)g ≥ (A+H+y²)/4, x² ≤ 2(C1H + C3CA A + C3C2y²), (W0+Gc)² ≤ 4(18 + 4d²(C1+C3CA+C3C2))P(F1 + (KE/2θ)g).
Certifies: the absorption with the static x-divergence g and the Riccati bound for the corrected functional. NOT: the identities (sympy), the
transfer of the P2 chain (hand), H_temp_s justification, Theorem H′_b / R_b assemblies.

## 5. Audit record / handover
Scripts: /tmp/r2_474/a.py (raw static residual), b.py (M_xy, full tensor), c.py (S1, (I1)/(I2) P2-form, N_s), cm.py (mutation), d.py (class (b) slice
block, full tensor), e.py ((I2′), J̃, (I1_s), mutation), f.py (2-D identities). AuditJ SOUND #2382 (statement); plain 241 ACCEPTED; paranoid 252 ACCEPTED (6 kernels, AuditJ #2506): TERMINAL.
Next for a successor: sec. 3.2
(2-D Theorem R for cone-regular fast slice ends; x-averaged version), and uniformity of c_s in r.
AuditJ J29 (#2401) bridge PASS: own full tensor /tmp/r2_440_n.py confirms 2.1 and static M_xy (residual 0); (S1) residual 0 with mutation 8→7
detected; (I1_s) residual 0; (I2′), (N_s), 1.3(i)-(iii), 1.4 mapping (θ = √rz) and the Theorem X_s assembly PASS (hand, on J15's P2 chain);
2.2, 2.3, 3.1 PASS at assembly level (not re-derived numerically). Paranoid verify of static-absorb: optional, offered to AuditJ.

## 6. Task #524 (SMALL-P5): the growth window [1/4, 1/2] in class (b) — route found, NOT closed
### 6.0 Verdict
| statement | level |
|---|---|
| **Point-centred k = 2 fails at its centre** (sharper than small12 13.1(a)). Weight w = ψ^{-2}ω(σ), ω = e^{−εσ}, σ = slice distance from p0 (k = 2 is the unique power with 𝒫 ∝ ψ0²). In the locked limit J ≡ 2Z0 (what the cross NEC enforces) the functional's derivative is EXACTLY F = 4πZ0² + (3/2)‖Y‖² + Z0∫Y(q)e^{−d}(1−d)/d dA(q) (d = \|q−p0\|; flat model, ε = 1, σ_χ = 2): the Hardy term cancels identically against the radial measure, and the linear term has a 1/d kernel, so inf over Y = −∞ (Y ~ 1/(d log(1/d)) at p0). Radial discretised model: min eigenvalue 0.818, 0.723, 0.634, 0.551 at h = 0.16/0.08/0.04/0.02 (log drift, no limit) | algebra hand (3 lines, 6.1); VERIFIED numerically /tmp/r2_524_cl2b.py |
| **Centre-averaged k = 2 weight** w = ψ^{-2}∫ρ(p0)ω(σ_{p0})dp0 (ρ Gaussian of physical width s/ε): same exact locked-limit formula with Ω = ρ∗ω and k = ρ∗(e^{−d}(1−d)/d) (bounded), so F ≥ Z0²(4π − ∫k²/(6Ω)) + … with ∫k²/(6Ω) = 0.277 (s = 1), 0.078 (s = 2) vs 4π: **coercive in the locked limit with a large margin** | exact pointwise minimisation in Y + VERIFIED FFT quadrature /tmp/r2_524_mix.py |
| CL2_mix (unlocked, finite penalty): 2-D grid model, staggered square cells of side 1, penalty Λ·ΣVar_W(Z): min eigenvalue of F + ΛV relative to ‖Z‖² + ‖Y‖²: **1.298 / 1.257 / 1.250** (h = 0.5/0.33/0.25, box L = 6), 1.188 (L = 8, h = 0.33); controls: one partition −2.12, Λ = 10 −0.27, Λ = 1000 +1.33; single centre drifts down with h (1.074 → 0.984) as predicted | VERIFIED numerically /tmp/r2_524_g2.py, g2c.py; box size converged at h = 0.5: 1.298 (L = 6), 1.242 (8), 1.231 (10), 1.235 (12); h-bias ≈ −0.05 per refinement, so continuum ≈ 1.18 (INFERENCE from the two trends) |
| **Theorem X_b (conditional)**: class (b), every α ≠ 0, β ≠ 0, R1, H_temp: flat for c ≤ c_X2(N, r), using only completeness of ONE generator, IF CL2_mix holds with some m > 0 for Λ ≥ Λ0 (Λ ≈ c^{-1/3}/C from the cross NEC). Would close [1/4, 1/2] and, with X_s, class (b) under H_temp in every sector | conditional; proof route 6.2 |
| fast ends: **Theorem R_b2** — cone-regular SUBLINEAR fast slice ends (ψ = a(u,φ)r^θ(1 + o(1)), θ ∈ (1/2, 1), uniformly on cones) are impossible in every sector: M_uu/r^θ = 2a_uu + r^{2θ−2}F exactly; a(·, φ) convex ⟹ bounded below on a half-line (FORMAL anec-small-end-slope, k = 0) ⟹ the null lines (s, u, p) = (s0 ± m²τ/2, u0 ± τ, p0 + mτe_φ) have ∫ψ^{-2}dτ < ∞ | VERIFIED /tmp/r2_524_r.py (θ = 3/4: limit 2a_uu, remainder exactly r^{2θ−2}·F); assembly hand |
| linear fast ends θ = 1 | OPEN: leading NEC operator is a PDE in (u, φ) with 2αa²a_uuφφ (/tmp/r2_524_r.py at θ = 1); per-ray convexifier only if a is φ-independent |
### 6.1 The 2-D functional and the exact locked limit
Weight decomposition (any centre): with σ_u = −T, T(p) = ∫_γ ψ_u/ψ dσ′ along the minimizing slice geodesic (first variation of length), ∂_σT = X/ψ,
d/du∫wχψJ d²x = ∫wW_u d²x (plane-integrated identity, f.py) − 2∫ωχXJ dA_g − ∫ω′TχψDX dA_g + ∫ω′TχψY dA_g, dA_g = ψ^{-2}d²x
[VERIFIED by quadrature, /tmp/r2_524_q.py, radial test member with a ≠ 0, b ≠ 0, ψ-variation and Jacobian: FD derivative −1.068325442 vs
formula −1.068325455]. By parts along rays the X-part is ½∫∂_σ(ω′χDψ²𝒥)T²dσdφ − ½Σ_cut ω′χDψ²𝒥T² (cut-point terms ≥ 0 since ω′ < 0).
Locked limit (flat, J ≡ 2Z0, X = Z0 + Y/2, σ_χ = 2): form0 − 2XJ = −2Z0² − 2Z0Y + (3/2)Y²; −∫ω′T(2X − Y) = 2Z0∫ωT r dr with T = Z0r + ½∫_0^rY,
∫ωr² = 2, ∫_{r′}^∞ωr = (1 + r′)e^{−r′}: per ray F = 2Z0² + (3/2)∫ωrY² + Z0∫Y e^{−r}(1 − r)dr. The dr (not r dr) in the last term is the centre
singularity. Averaging over centres turns 1/d into ρ∗(e^{−d}(1−d)/d) ∈ L^∞, and minimising pointwise in Y gives the exact bound of 6.0.
### 6.2 Route to a proof of CL2_mix (not done)
(i) locked limit: exact (6.0 row 2). (ii) Poincaré for staggered cells: ‖Z − Z̄‖²_Ω ≤ C_P·ΣVar_W(Z) (two shifted partitions, log-concave-type weight
Ω; a single partition fails, control −2.12). (iii) every cross term between δZ := Z − Z̄ and (Z̄, Y) is a bounded bilinear form on L²_Ω (the ray
integrals have kernels ≲ e^{−d}/d after centre averaging: Schur test); (iv) perturbations of the flat model are O(c^{1/6}) uniformly: ∂_σlnψ ≤ L
= O(c^{1/6})ε, Rauch comparison with |K| ≤ 3c/|β| gives ∂_σln𝒥 ≤ 1/σ + √κ (upper bound, the only side needed) and the cut radius
≥ π√|β|/√(3c) ≫ 1/ε; D, χ = 1 + O(c). Then CL2_mix holds for Λ ≥ Λ0 with non-sharp constants, which is all the argument needs (Λ ~ c^{-1/3}).
(v) Absorption + Riccati: kernel `anec-small-static-absorb` with KE = 0 (FORMAL, plain 241, paranoid 252), 𝒫 = ∫ρ∫ω_{p0}χψ²dA_g ≤ Cψ0²/ε².
Next for a successor: write (ii)-(iii) with explicit constants (box-size drift settled, 6.0 row 3), plus an h → 0 extrapolation with a sparse eigensolver
and a Lean kernel for the perturbative step (abstract: locked-limit margin + bounded cross terms + Poincaré ⟹ coercive).
Cross-term kernels already identified (flat model, ε = 1): the δZ-linear term from T_p[Z̄] has density ρ∗(d e^{−d}); the term from T_p[δ] has the
ray-integral kernel K1 = ρ∗((1 + d)e^{−d}/d) (substitution q′ = p + t(q − p), τ = |q′ − p|/t); the T_p[Y]-terms obey ∫ρ∫ω_pT_p[Y]² ≤ ∫Y²K2 with
K2 = ρ∗((d² + 2d + 2)e^{−d}/d): bounded near the centre after averaging, but K2/Ω grows like |q′| in the tails, so the tail part must use the exponential
Hardy inequality (constant 4) rather than Cauchy-Schwarz. Scripts: /tmp/r2_524_{m,m2,cl2,cl2b,mix,g2,g2c,q,r}.py.
### 6.3 CL2_mix: perturbative proof with non-sharp constants [hand, flat model; kernel `anec-small-pert-coercive`]
Split Z = Z̄ + δ (Z̄ = Ω-mean, so ∫ΩZ̄δ = 0), z0² := Z̄²∫Ω = 2πZ̄², dl := ‖δ‖_Ω, y := ‖Y‖_Ω. Exact expansion of F_mix (σ_χ = 2, ε = 1):
F = ∫Ω(−2Z² − 2ZY + (3/2)Y²) + 2∫ρ(p)∫ω_p T_p[Z + Y/2] Z dA dp. Then
(a) locked part: 4πZ̄² + (3/2)y² + Z̄⟨k, Y⟩ ≥ 2z0² + 1.5y² − B0 z0 y, B0 = √(∫k²/Ω)/√(2π) = 0.5169 (s = 1; AuditM M8), B0² = 0.267 ≤ ab = 3;
(b) δ–Z̄: the δ-linear functionals have densities 2Z̄ρ∗(de^{−d}) (from T_p[Z̄] = Z̄d) and 2Z̄K1, K1 = ρ∗((1+d)e^{−d}/d) (from T_p[δ]); both have
∫g²/Ω < ∞ (bounded near the centres after averaging; ≲ |q|·Ω at infinity): B1 < ∞;
(c) δ–Y and δ–δ: −2∫ΩδY − 2∫Ωδ² and the T_p-terms; ∫ρ∫ω_pT_p[f]² ≤ C_T‖f‖²_Ω with C_T < ∞: split each ray at d = 1; on d ≤ 1 use
(∫_0^d f)² ≤ d∫_0^d f² and the averaged kernel ρ∗((d²+2d+2)e^{−d}/d) (bounded near the centres); on d ≥ 1 the weighted Hardy inequality on
[1, ∞) for the measure e^{−r}r dr (Muckenhoupt: sup_R ∫_R^∞e^{−r}r dr·∫_1^R e^r/r dr < ∞) plus the T(1)² term from the first part. So B2, B3 < ∞;
(d) discrete Poincaré: dl² ≤ C_P·V for two staggered unit-cell partitions and the weight Ω (cell graph ≈ ℤ² with vertex weights ≍ e^{−|q|}
up to polynomial factors: positive Cheeger constant, overlapping cells bound neighbouring mean differences by the cell variances); one partition
gives no Poincaré (control −2.12).
Kernel `anec-small-pert-coercive` — FORMAL (AuditJ SOUND #2634; locked sha f4c5c348; submit accepted, std axioms; plain id 269 ACCEPTED exit 0; sol /tmp/r2_524_main.lean sha 21243903): (a)-(d) and Λ ≥ C_P(B3 + 2B1²/a + 2B2²/b + 1) ⟹ F + ΛV ≥ (a z0² + b y²)/4 + dl² ≥ m(‖Z‖² + ‖Y‖²), m = min(a/4, b/4, 1).
With the cross NEC (6.1: ΛV ≤ A, Λ ≈ c^{-1/3}/C) this is CL2_mix for c ≤ c(Λ0). Constants B1-B3, C_P are finite but NOT computed.
Curved slices: every measure is multiplied by ψ-factors whose log-derivative along rays is ≤ 2L = O(c^{1/6})ε, and 𝒥 obeys Rauch bounds
(6.2 (iv)); these change the decay rate ε by a factor 1 ± O(c^{1/6}) and the near-centre kernels by 1 + O(c^{1/3}), so (a)-(d) persist with
perturbed finite constants and (a)'s margin (B0² = 0.267 vs 3) survives [hand].

## 7. Task #572 (SMALL-P6): explicit constants for Theorem X_b; curved slices; linear fast ends (TwoVar; auditor AuditM)
### 7.0 Verdict
| statement | level |
|---|---|
| explicit flat-model constants (ε = 1, centre spread s = 1): a = 2, b = 3/2, **B0 = 0.5169, B1 = 1.5577, C_T ≤ 12.78 (√C_T ≤ 3.58; AuditM M8), C_P ≈ 34-38 (≤ 50)**, so B2 = 2 + √C_T ≤ 5.58, B3 = 2 + 2√C_T ≤ 9.16 (the pert-explicit kernel uses the weaker bounds B0 ≤ 0.52, √C_T ≤ 4.83), Λ0 = C_P(B3 + 2B1²/a + 2B2²/b + 1) ≤ 50·77.33 < 4000 with the grid C_P (numerical); the proof value is Λ0 ≤ 4.3·10¹¹ (8.5-8.6) | B0, B1: FFT quadrature (/tmp/r2_572_a.py); C_T: Muckenhoupt bound (rigorous up to two 1-D/2-D quadratures), grid cross-check sup ratio 5.49/5.89; C_P: grid generalized eigenvalue (/tmp/r2_572_cp.py), finiteness by hand (7.1(d)) |
| explicit kernel: Λ ≥ 4000 ⟹ F + ΛV ≥ (2z0² + 1.5y²)/4 + dl² under the bounds above | **Lean `anec-small-pert-explicit`** — FORMAL (AuditM SOUND #2719; plain id 278 ACCEPTED exit 0; sol /tmp/r2_572_main.lean sha b6a6d1bf) |
| **Theorem X_b**: class (b), every α ≠ 0, β ≠ 0, R1 + H_temp, ONE complete generator ⟹ flat, for c ≤ c_X2(N, r) | hand assembly (6.1-6.3, 7.1-7.2) on VERIFIED identities/quadratures + FORMAL kernels; C_P: grid value numerical, proof value C_P ≤ 5.6·10⁹ by the chain of 7.4 and 8.5 (superseding); everything else explicit |
| linear fast ends θ = 1: exact leading operator L[a] (r-free) and its EXACT angular average; sector signs | VERIFIED (/tmp/r2_572_lin.py, /tmp/r2_572_avg.py: ∫(L − Red)dφ = 6e-16, 2e-16) |
| linear fast ends: rigidity | OPEN (7.3): for β > 4α (incl. every α < 0 < β) an angular pump (4β − 16α)a a_uφ² remains; for α > 0, β ≤ 4α a convexifier is still missing (a_uu-coefficient contains a a_φφ) |
### 7.1 The constants [flat model of 6.3]
(a) B0 = √(∫k²/Ω)/√(2π), k = ρ∗(e^{−d}(1−d)/d): 0.5169 (AuditM exact radial code; my FFT value 0.5147); B0² = 0.267 ≤ ab = 3.
(b) B1 = 2√(∫g²/Ω)/√(2π), g = G1 + K1 − λΩ, G1 = ρ∗(de^{−d}), K1 = ρ∗((1+d)e^{−d}/d), λ = ∫(G1+K1)/∫Ω = 4 (exact: ∫G1 = ∫K1 = 4π): 1.5577 (AuditM; my FFT 1.5606).
(c) C_T (∫ρ∫ω_pT_p[f]² ≤ C_T‖f‖²_Ω): per ray, Hardy with U = re^{−r}, V = e^{−r}v, v = r^{1/2} (r ≤ 1), r (r ≥ 1): C ≤ 4B, B = sup_R ∫_R^∞U·∫_0^R V^{-1} = 2.444 at R = 1.78 (AuditM; my 4.492 was a grid artefact)
(R → ∞: ratio → 1; R → 0: O(√R)); integrating over φ (dr dφ = dA/d) and over centres: C_T ≤ 4B·sup(ρ∗(e^{−d}v(d)/d))/Ω = 9.776·1.3072 = 12.78
(sup at the origin; W − Ω = ρ∗(e^{−d}(d^{−1/2} − 1)1_{d≤1}) has Gaussian tails, so the ratio → 1 at infinity). Grid check: actual sup ratio ≈ 5.9.
(d) C_P (‖Z − Z̄‖²_Ω ≤ C_P·Σ_{2 staggered unit partitions}Σ_W∫_WΩ(Z − Z̄_W)²): grid values 34.04 (h = 0.5, L = 8), 38.32 (h = 0.33, L = 8), 36.18 (L = 10),
37.34 (L = 12); taken ≤ 50. Finiteness (hand): Ω = ρ∗e^{−|x|} is log-concave (Prékopa) and radial, so it has a continuous Poincaré constant; the
tent-kernel mollification Z_K = Z∗(φ∗φ) obeys ‖Z − Z_K‖²_Ω + ‖∇Z_K‖²_Ω ≤ C·(shift-averaged cell variance), with the cross-NEC bound holding for
every partition position, hence for the shift average.
(e) Cross NEC ⟹ ΛV ≤ A with Λ = ϵ²/(C_X c), C_X = C_SP²·C_S·e^{√2}: C_SP ≤ 1/√2 (unit square, Maz'ya with relative isoperimetric constant √2),
C_S from ∫_Wψ tr M_slice ≤ C_S(c/|β|)|W| (trace of (N_n), E ≤ 2c; hand). So Λ ≥ 4000 ⟺ c ≤ (4000 C_X)^{-3}; c_X2 = the min of this and the O(c^{1/6})
perturbation conditions of 7.2.
### 7.2 Curved slices [hand]
Each term of 6.3 is a quadratic form whose densities in geodesic polar coordinates about a centre carry ω(σ), χ, D, ψ-powers and 𝒥. On the
support (σ ≤ cut radius ≥ π√|β|/√(3c), i.e. εσ ≲ c^{-1/6}): |∂_σ ln ψ| ≤ L = O(c^{1/6})ε, χ, D = 1 + O(c), and Rauch comparison with
|K| ≤ 3c/|β| gives 𝒥 = σ(1 + O(c^{1/3}(εσ)²)) and ∂_σ ln 𝒥 ≤ 1/σ + √(3c/|β|) (only this side enters, with a negative coefficient). These multiply
U, V, Ω, k, G1, K1 by e^{±O(c^{1/6})εσ}(1 + O(c^{1/3})): the Muckenhoupt products in (c) stay ≤ (1 + O(c^{1/6}))B, (a)-(b) change by O(c^{1/6}),
and the margin B0² = 0.267 ≪ 3 survives. Beyond the cut locus the X-part gains the positive cut-point term (6.0). The Poincaré step only uses
comparability of Ω on unit cells (factor e^{√2(1 + O(c^{1/6}))}). Hence Λ0 < 4000·(1 + O(c^{1/6})) with the grid C_P [numerical; the proof value Λ0 ≤ 4.3·10¹¹ is in 8.5-8.6, and 7.2 as a whole is superseded by the lemmas of 8.2-8.7].
### 7.3 Linear fast ends θ = 1 [VERIFIED identities; rigidity OPEN]
For ψ = a(u,φ)r exactly (r-independent!): M_uu/r = L[a] = 2a_uu + α(2a²a_uuφφ − 8aa_φa_uuφ − 2aa_φφa_uu − 12aa_u² + 8aa_ua_uφφ − 8aa_uφ²
+ 8a_φ²a_uu − 16a_φa_ua_uφ + 4a_φφa_u²) + β(−4aa_φφa_uu + 4aa_u² + 4aa_uφ² + 4a_φ²a_uu); on the end e = 2α(a² − aa_φφ + 2a_φ²).
Angular average (periodic in φ, all directions fast): ∫L dφ = ∫[(2 + α(20a_φ² + 10aa_φφ) + β(4a_φ² − 4aa_φφ))a_uu + (4β − 12α)aa_u² + (4β − 16α)aa_uφ²
− 32αa_φa_ua_uφ]dφ. Reading: the a_uu coefficient is 2 + O(c(1 + 1/r)) (A_small bounds e, |α|a², |β|a_φ²); for α > 0, β < 0 (the λ < 0 sector)
both quadratic coefficients have the GOOD sign and the cross term is dominated when |a_φ| ≤ √3 a; for β > 4α the term (4β − 16α)aa_uφ²
is an angular pump. Missing (all sectors): a convexifier for the averaged operator (its a_uu coefficient depends on a_φφ, so no G(a) works; a
two-variable G(a, a_φ) needs the a_φ² coefficients to match, which they do not with μ = 1), and passing from an angular average to one
fixed direction for the tilted-line argument.
Scripts: /tmp/r2_572_{a,cp,ct,lin,avg}.py; kernel /tmp/r2_572_chal.lean, /tmp/r2_572_proof.lean.
### 7.4 C_P without the 2-D grid eigenvalue [hand chain + 1-D spectral computation]
Use side-2 cells, averaged over all partition positions (the cross-NEC bound holds for every position, hence for the average V̄_2; side 2 only
changes C_S by a factor 4). P(x, y in the same cell) = K̃_2(x−y) := (1 − |Δ1|/2)_+(1 − |Δ2|/2)_+, and Ω(y) ≥ e^{−2√2}Ω(x) in a cell
(|∇ ln Ω| ≤ 1: computed max 0.9992), so D_2 := ∫∫Ω(x)K̃_2(x−y)(Z(x) − Z(y))² ≤ 8κ_2V̄_2, κ_2 = e^{2√2} = 16.92. Mollify with the tent K = φ∗φ
(φ = 1 of the unit square, ∫K = 1, K ≤ 1 ≤ 4K̃_2 and |∂_iK| ≤ 1 on supp K = [−1,1]²): ‖Z − Z∗K‖²_Ω ≤ 4D_2 (Jensen), ‖∇(Z∗K)‖²_Ω ≤ (32/3)D_2
(Cauchy-Schwarz with ∫|∂_iK|²/K̃_2 ≤ 16/3). Continuous Poincaré for Ω: C_cont = 1/min(λ1(l=0), λ0(l=1), λ0(l=2), …) = 1/0.2102 = 4.76
(radial Sturm-Liouville, N = 3000, R = 30, /tmp/r2_572_pc.py; l = 2: 0.245; large l → exponential-measure gap 1/4). Hence
**C_P ≤ 8κ_2(8 + (64/3)C_cont) = 135.4·(8 + 101.5) ≤ 15 000** (vs grid 34-38: the chain is crude but needs no 2-D eigenvalue), and
**Λ0 = C_P(B3 + 2B1²/a + 2B2²/b + 1) ≤ 15 000·77.33 < 1.2·10⁶**: the FORMAL abstract kernel `anec-small-pert-coercive` (plain 269) applies with these
numbers (`anec-small-pert-explicit` instantiates CP ≤ 50, Λ ≥ 4000 for the grid value). c_X2 = min{(1.2·10⁶·C_X)^{-3}, perturbation conditions of 7.2}.
Status of Theorem X_b: every constant explicit; numerical inputs are quadratures (B0, B1, sup W/Ω, Muckenhoupt B) and one radial ODE spectrum (C_cont).
### 7.5 Two remarks on the assembly [hand]
(i) Weight derivatives near centres and cut loci: in the 2-D O(c) chase (sec. 5 transferred, (I1_2d)/(I2_2d)) keep every weight term in first-order
form, e.g. 2β∇·(χψ²∇w)v² → −4βχψ²v∇w·∇v + flux, bounded by ω1·E-type constants times x·z (|∇w|/w ≤ 2|∇ψ|/ψ + ε, since |∇σ| = 1/ψ a.e.); then
neither the 1/σ singularity of Δσ at a centre nor the singular (negative) part of Δσ on a cut locus enters. σ is Lipschitz, which is all the
first-order forms need.
(ii) Ends: Theorem X_b, like P2's X_cross, uses no end condition (only ψ > 0 on ℝ³ and H_temp). So the fast-end analysis (R_b2, 7.3) is only
needed to drop H_temp; it is no longer on the critical path of class (b) under H_temp.
### 7.6 Audit record (AuditM M8, #2904)
Bridge PASS with corrected numbers (own exact radial convolutions, /tmp/r2_573_p6.py): **B0 = 0.51687** (quote this; pert-explicit's B0 ≤ 0.52 holds,
0.6% margin), B1 = 1.5577, sup W/Ω = 1.3072, Muckenhoupt B = 2.444 at R = 1.78 (my 4.492 over-estimated: grid starting at r = 1e-9 added 3.16 to every
head integral; safe), so C_T ≤ 12.78, √C_T ≤ 3.58; C_cont: l = 1 eigenvalue 0.2102 reproduced (l = 0: 0.2222, l = 2: 0.2454, l = 3: 0.2636);
C_P ≤ 14 821 by the 7.4 chain. 6.3 expansion and 6.1 locked limit re-derived: PASS. One-party only: the general 2-D weight decomposition (6.1) and
the curved-slice perturbation (7.2).

## 8. Task #631 (SMALL-XB-CLOSE): the two one-party pieces of Theorem X_b (TwoVar; auditor AuditM)
### 8.0 Verdict
| piece | result | level |
|---|---|---|
| (1) 2-D weight decomposition (6.1) | reduced to three exact steps: (A) product rule for w = ψ^{-2}ω(σ) with ANY σ(u,x,y), T := −σ_u; (B) per-ray integration by parts with X = ψ∂_σT and general Jacobian 𝒥; (C) first variation of length ∂_u∫\|γ̇\|/ψ = −∫(ψ_u/ψ)ds_g, which with the envelope property of minimizers gives σ_u = −∫_γψ_u/ψ ds_g | (A), (B), (C) sympy residual 0, mutation detected (/tmp/r2_631_a.py); envelope property checked on a NON-radial example (hyperbolic half-plane ψ = y(1 + u h), off-axis endpoints): FD dσ/du = −0.305479 vs −∫_γ h ds = −0.305477; control (same integral on a non-geodesic segment) −0.308359 (/tmp/r2_631_b.py); full chain by quadrature on a radial member (6.1, 8 digits) |
| (2a) curved Hardy constant C_T | explicit, robust: needs only K ≥ −κ (upper Jacobian comparison) and \|∇ψ\| ≤ L0; no lower Jacobian bound, no injectivity radius, cut loci harmless (8.2) | hand, every step elementary |
| (2b) locked margin and B1 in curved slices | bulk/tail split at t1 = εσ = c^{-1/6}/4 [superseded by 8.7: c^{-1/6}/8]: bulk is a conformally nearly-flat disk (8.3), tails are exponentially small for the locked (constant-Z̄) terms | hand; constants O(c^{1/6}) |
| (2c) C_P on a curved slice | DONE (8.5): local near-flatness at scale 1/ε EVERYWHERE (all cell, mollifier, Sobolev-Poincaré constants = flat × (1 + O(c^{1/6}))) + a Lyapunov proof of the continuous Poincaré inequality for Ω with W = Ω^{-1/4}, needing only K ≥ −κ (Laplacian comparison, distributional) and |E∇σ_p| ≤ 1 | hand, explicit (crude) constants |
So Theorem X_b is two-party-ready: every step is a hand lemma with explicit constants or a re-runnable script; 8.4 records the obstruction as first posed, 8.5 its resolution.
### 8.1 Step (1) in detail
(A) d_u(ψ^{-2}ω(σ)χψJ) = ψ^{-2}ω d_u(χψJ) − 2ψ^{-2}ωχψ_uJ − ψ^{-2}ω′(σ)TχψJ (T := −σ_u), i.e. in dA_g = ψ^{-2}d²x:
d/du∫wχψJ d²x = ∫wW_u d²x − 2∫ωχXJ dA_g − ∫ω′TχψJ dA_g, and J = DX − Y splits the last term into X-part and Y-part.
(B) −ω′TχψDX𝒥 = ½∂_σ(ω′χDψ²𝒥)T² − ½∂_σ(ω′χDψ²𝒥T²) when X = ψ∂_σT (any functions of σ on a ray).
(C) For a fixed curve, ∂_u(|γ̇|/ψ) = −(ψ_u/ψ)(|γ̇|/ψ); for the minimizing geodesic the variation of the curve contributes nothing (first variation of
length vanishes with fixed endpoints), so σ_u(p) = −∫_{γ_p}(ψ_u/ψ)ds_g =: −T(p), and along a ray ∂_σT = ψ_u/ψ = X/ψ. At cut points σ is only
Lipschitz; the formula holds a.e. (σ(·, p) is semiconcave, differentiable off the cut locus, a null set).
### 8.2 Curved C_T (Lemma C3) [hand]
Constants: L0 := √(c/|β|) ≥ |∇ψ| (static A_small data), so |d ln ψ/dσ| ≤ L0 along unit-speed geodesics (C2); κ := 3c/|β| ≥ |K| (K = ψΔψ − N).
(C1) Riccati comparison: m = 𝒥′/𝒥 obeys m′ = −K − m² ≤ κ − m², m ~ 1/σ at 0, so m ≤ √κ coth(√κσ) while 𝒥 > 0, i.e. up to the cut point
(cut ≤ first conjugate). Hence 𝒥(σ)/𝒥(s) ≤ sinh(√κσ)/sinh(√κs) ≤ (σ/s)e^{√κ(σ−s)} (0 < s < σ ≤ cut).
(C3) For T = ∫_0^σX/ψ ds on a ray and any ε′ ∈ (2L0, ε − √κ): Cauchy-Schwarz with e^{ε′s}, C2 and C1 give
∫_0^{cut}e^{−εσ}ψ(σ)²T(σ)²𝒥dσ ≤ ∫_0^{cut}X(s)²e^{−εs}𝒥(s)R(s)ds, R(s) = (1/(ε′ − 2L0))(1/δ + 1/(δ²s)), δ := ε − ε′ − √κ.
Integrating over angles and centres: ∫ρ∫ω_pψ²T_p²dA_g ≤ C_T∫ΩX²dA_g with C_T = sup_q E_{μ_q}[R(σ_p(q))], μ_q(dp) ∝ ρ(p)e^{−εσ_p(q)}dA_g(p).
In ε-units (ℓ = L0/ε = c^{1/6}, k = √κ/ε = √3c^{1/6}, ε′ = ε/2): R = (1/(1/2 − 2ℓ))(1/(1/2 − k) + 1/((1/2 − k)²t)) → 4 + 8/t as c → 0; flat value of
the centre average: C_T ≤ 4 + 8·sup(ρ∗(e^{−t}/t)/ρ∗e^{−t}) = 4 + 8·1.90 ≈ 19.2 (weaker than AuditM's 12.78 but curvature-robust; the 1/t average only
needs the small-ball area bound area(B_r) ≤ πr²e^{√κr}, again from C1).
### 8.3 Bulk/tail split for the locked part and B1 [hand]
Bulk: physical radius R1 := c^{-1/6}/(8ε) = 1/(8L0) around p0 (repaired, 8.7: g-convexity of |x − x0|² needs |∇ ln ψ|r < 1/3; value 0.165). On that disk the conformal factor varies by
a factor ≤ e^{0.17}, so |x − x0|² is strictly g-convex there and geodesics between its points are unique
(no cut points) and C¹-close to segments: 𝒥 = σ(1 + O(ℓt)), ψ(σ)/ψ(0) = 1 + O(ℓt). The locked terms (6.0 row 1 with Z̄ constant) and the B1
densities are explicit integrals of ω, 𝒥, ψ against Z̄ and Y; in the bulk they equal the flat ones up to factors 1 + O(c^{1/6}t); the tails t > c^{-1/6}/8
contribute ≤ C e^{−c^{-1/6}/16}(z0² + y²) by C1-C2 upper bounds alone. So a, b, B0, B1 change by O(c^{1/6}) and B0² = 0.267 ≪ ab = 3 survives.
### 8.4 The missing sub-lemma (2c)
Needed: ‖Z − Z̄‖²_Ω ≤ C_P·V̄_2 on the curved slice, V̄_2 the position-averaged side-2-cell variance (cells of physical side 2/ε, any cell shape
of bounded eccentricity works for the cross-NEC step). In the bulk the flat chain of 7.4 transfers (nearly-flat disk). In the tails only upper
comparison (C1, C2) is available; the flat proof used the continuous Poincaré constant of the radial log-concave Ω, which has no curved analogue
without lower control of geodesic circles. Candidate routes: (i) a Lyapunov-function proof (W = e^{aσ_{p0}}, Laplacian comparison Δσ ≤ 1/σ + √κ in
the barrier sense, which needs only K ≥ −κ) — requires a lower bound for ∇(−ln Ω)·∇σ_{p0} ≥ ε(1 − O(s/(εσ))) in the tails (centre-averaged
gradients, an angle-comparison statement); (ii) replace the centre average ρ by centres along the geodesic through p0 only (1-D family), which may
make ∇ ln Ω explicit. Scripts: /tmp/r2_631_a.py (symbolic), /tmp/r2_631_b.py (first variation).
### 8.5 Resolution of (2c) [hand, explicit constants]
(L) Local near-flatness. Any geodesic ball B of physical radius 2/ε lies in a Euclidean disk on which |∇ ln ψ|·(radius) ≤ 2e^{2ℓ}ℓ, ℓ = c^{1/6}:
the metric there is ψ(center)^{-2}δ·e^{O(ℓ)}. So areas, ball/cell shapes, the unit-cell Sobolev-Poincaré constant, the cell-to-kernel comparison
κ_2 and the tent-mollifier bounds of 7.4 hold on the curved slice with factors 1 + O(c^{1/6}), at EVERY point (cells of physical side 2/ε in
conformal coordinates have coordinate side 2ψ/ε, nearly constant on each cell). Only the global Poincaré constant feels cumulative curvature.
(P) Global Poincaré for μ = Ω dA_g, V := −ln Ω, Ω = ∫ρ(p)e^{−εσ_p}dA_g(p), L = Δ_g − ∇V·∇ (μ-symmetric).
Identity (any W > 0): ∫(−LW/W)f²dμ = ∫(2f∇f·∇W/W − f²|∇W|²/W²)dμ ≤ ∫|∇f|²dμ.
With g := E_{μ_q}[∇σ_p] (μ_q(dp) ∝ ρ(p)e^{−εσ_p(q)}), ∇V = εg, |g| ≤ 1, and Δσ_p ≤ 1/σ_p + √κ as distributions (Laplacian comparison, K ≥ −κ; the
cut-locus singular part is negative): ΔV ≤ εE_{μ_q}[1/σ_p] + ε√κ − ε²(1 − |g|²). For W = e^{aV}: LW/W = a(ΔV − (1 − a)|∇V|²)
≤ aε²(E[1/(εσ_p)] + k − 1 + a|g|²) ≤ aε²(E[1/(εσ_p)] + k + a − 1). Take a = 1/4, k = √3c^{1/6} ≤ 1/8, U := {q : E_{μ_q}[1/(εσ_p(q))] > 1/4}:
outside U, −LW/W ≥ θ := (3/32)ε²; on U, LW/W ≤ b′ := (ε²/4)(sup E[1/(εσ_p)] + 1/8) ≤ 0.6ε² (flat sup ≈ 1.9 at p0, curved ×(1 + O(c^{1/6}))).
Hence ∫f²dμ ≤ (1/θ)∫|∇f|²dμ + (1 + b′/θ)∫_U f²dμ, and with the local Poincaré constant C_U of μ on U:
**Var_μ(f) ≤ [1/θ + (1 + b′/θ)C_U]∫|∇f|²dμ** (corrected, 8.6). U lies in the disk of physical radius ≈ 5.2/ε about p0 (flat value, 1 + O(c^{1/6})), inside the bulk of 8.3;
there Ω varies by ≤ e^{10.4} and the Neumann constant of a disk of radius 5.2/ε is 5.2²/1.8412² = 7.98/ε²: C_U ≤ 2.62·10⁵/ε².
So C_cont ≤ 1/θ + (1 + b′/θ)C_U ≤ 1.94·10⁶ (units 1/ε², b′ = 0.507; flat numerical value 4.76: crude but curvature-robust).
(C_P, Λ0, c_X2) Then C_P ≤ 8κ_2(1 + O(c^{1/6}))(8 + (64/3)·1.94·10⁶) ≤ 5.6·10⁹, Λ0 ≤ 4.3·10¹¹, and c_X2 = min{(4.3·10¹¹C_X)^{-3},
the O(c^{1/6}) conditions of 8.2-8.3 and 7.5} > 0: explicit, tiny, non-uniform in r. The FORMAL abstract kernel anec-small-pert-coercive applies.
Audit pointers: (A)-(C) re-runnable scripts; C1 (Riccati comparison), C3 (Cauchy-Schwarz chain), L (conformal disk estimate), P (Lyapunov identity
and the ΔV bound) are each a few lines; numerical inputs: flat sup E[1/(εσ)] ≈ 1.90 (= ρ∗(e^{−t}/t)/ρ∗e^{−t} at p0, AuditM can reuse
/tmp/r2_573_p6.py), the disk Neumann eigenvalue j′_{1,1} = 1.8412.
### 8.6 Audit record and corrections (AuditM M12, #2978)
PASS of 8.1 (A)-(C), 8.2 (C1, C3; flat centre average 1.9043, C_T ≤ 19.23) and 8.5(P) (identity, LW/W, ΔV bound, θ = (3/32)ε²; b′ = 0.507).
Corrections to 8.5 (applied here, superseding the numbers above): (i) the Lyapunov step gives **C_cont ≤ 1/θ + (1 + b′/θ)C_U** (the bound
(1/θ)(1 + b′C_U) dropped a term); (ii) U is the disk of physical radius ≈ 5.2/ε, not 4/ε (flat E[1/(εσ)] = 1.904, 1.632, 1.051, 0.586, 0.360, 0.301,
0.259, 0.204 at εr = 0, 1, 2, 3, 4, 4.5, 5, 6; equals 1/4 at εr ≈ 5.1). Hence Ω varies by ≤ e^{10.4} on U, the Neumann constant is 5.2²/1.8412² = 7.98,
**C_U ≤ 2.62·10⁵/ε², C_cont ≤ 1.94·10⁶/ε², C_P ≤ 135.4(8 + (64/3)·1.94·10⁶) ≈ 5.6·10⁹, Λ0 ≤ 4.3·10¹¹**; c_X2 = min{(4.3·10¹¹C_X)^{-3}, …} > 0. Conclusion unchanged.
8.3 (bulk/tail, O(c^{1/6}) factors) was read as plausible, not checked line by line. Its content in one line per term: every locked-limit and B1 integral is
∫(explicit density built from ω_p, 𝒥, ψ-ratios, Z̄, Y) dA; on the bulk disk (εσ ≤ c^{-1/6}/4 [superseded by 8.7: c^{-1/6}/8]) each factor is 1 + O(ℓεσ) with ℓ = c^{1/6} (C2 and the
near-flat disk estimate L), so relative errors are ≤ C·c^{1/6}∫ω(1 + t)t^m ≤ C′c^{1/6}; on the tail each density is bounded above by its flat value
times e^{(ℓ + k)t} (C1, C2) while ω = e^{−t}, so tails contribute ≤ C″e^{−c^{-1/6}/8}(z0² + y²) [superseded by 8.7: e^{−c^{-1/6}/16}]. Margin: B0² = 0.267 vs ab = 3.
### 8.7 Repair of 8.3 (AuditM M14, #2985) — supersedes the bulk radius in 8.3 and 8.5
Hess_g|x − x0|²(V, V) ≥ 2|V|²(1 − 3|∇ ln ψ||x − x0|), so strict g-convexity (no cut points, unique geodesics) needs |∇ ln ψ|·r < 1/3, not < 1/2. At
R1 = 1/(4L0) the honest value is 0.47 (ψ ≥ 0.679ψ0 on the disk). Bulk radius is now **R1 = 1/(8L0), t1 = c^{-1/6}/8** (value 0.165); tails
contribute ≤ C″e^{−c^{-1/6}/16}(z0² + y²); on the bulk 𝒥/σ = 1 + O(ℓ²t²) under |K| ≤ κ (sharper than the O(ℓt) used in 8.3). 8.5 needs U (radius 5.2/ε)
inside the bulk: c^{-1/6}/8 > 5.2, i.e. c < 1.9·10⁻¹⁰, implied by c ≤ c_X2. Constants of 8.6 unchanged. AuditM: 8.3 PASS with this repair.
Status: every piece of Theorem X_b is now two-party (AuditM M8, M12, M14) or a FORMAL kernel (anec-small-pert-coercive 269, anec-small-pert-explicit 278).
Paranoid: anec-small-pert-coercive id 273 and anec-small-pert-explicit id 279 ACCEPTED (6 checkers), final source PASS (AuditM #2670, #2740): both TERMINAL.
Inline text of 7.0, 7.1(a)-(c), 8.3 and 8.5 updated to the audited values (B0 = 0.5169, B1 = 1.5577, B = 2.444, C_T ≤ 12.78; bulk radius 1/(8L0);
C_U ≤ 2.62·10⁵/ε², C_cont ≤ 1.94·10⁶/ε², C_P ≤ 5.6·10⁹, Λ0 ≤ 4.3·10¹¹); U ⊂ bulk iff c ≤ 41.6⁻⁶ = 1.93·10⁻¹⁰ (AuditM #2995).
