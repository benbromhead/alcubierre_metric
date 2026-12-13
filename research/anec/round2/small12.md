# small12.md — α > 0 pump sectors (β > 0; β < −(3/2)α) of the literal rung R1: can HF pumping zones be chained? (task #412, SmallH1; auditor AuditI)

Tags as decisions.md item 2. Notation as small11 (class 𝒫₂, ψ = ψ(u,x), M = E₂/ψ, R1 = literal A_small(c) ∧ A_complete,
a = α, b = β). HF class = small11 sec. 3 two-scale members ψ = ψ0(u,x) + ε ψ1(u,x,θ) + ε²ψ2, θ = u/ε, ε → 0;
V := ⟨ψ1_θ²⟩ ≥ 0, ' = ∂_x at fixed u, Π = the averaged pump of small11 sec. 3(a).

## 0. Verdict
| statement | α>0, β>0 | α>0, β<−(3/2)α | level |
|---|---|---|---|
| HF pump is a pure transverse divergence: Π = J′ − κV/ψ0, κ ≥ 6 − 36c | yes | yes (all 4 sectors) | VERIFIED sympy (identity holds without the scalaron ODE) |
| chaining/tiling HF pumping zones gives net pump on some admissible weight scale | NO: ∫wΠ = [Ψ] − ∫D ≤ [Ψ], D ≥ 0 | NO | class-restricted (HF); kernel FORMAL `anec-small-hf-flux` (plain id 191 accepted) |
| HF violator of R1 | reduces to problem W (sec. 3), which contains the non-HF problem | same | reduction proved (sec. 2); W OPEN |
| literal R1 member (general 𝒫₂) | OPEN | OPEN | obstruction sec. 3 |
Answer to the spec: the transverse-flux obstruction DOES forbid chaining, at the HF (averaged) level, in both sectors and on every
weight scale ≳ 2√|β| ψ0, including slices with AdS ends (the flux vanishes there, sec. 2.4). Local pumping (small11 sec. 3(b),
nodes for β > 0, antinodes for β < −(3/2)α) is exactly boundary flux [J] imported from the neighbouring zones, which pay for it.
No violator candidate exists, so no AuditI numerics re-run is required by the spec; the sectors are NOT decided at the literal level.

## 1. Exact identities (VERIFIED, math_python /tmp/r2_412_a.py, residual 0)
With L0 = 2 + 2e0 + 4b(ψ0′² − ψ0ψ0″), e0 = −2a(ψ0ψ0″ − 2ψ0′²) and small11's
Π = −3L0V/ψ0 + 2b(ψ0V″ − 2ψ0′V′ + 2ψ0″V):
- **Π = J′ − κV/ψ0, J := 2b(ψ0V′ − 3ψ0′V), κ := 3L0 − 10bψ0ψ0″ = 6 + 6e0 + 12bψ0′² − 22bψ0ψ0″.** (No ODE used.)
- **Weighted form, any C² weight w: (wJ − 2bw′ψ0V)′ = wΠ + D, D := (V/ψ0)(κw − 2bψ0²w″ − 8bψ0ψ0′w′).**
- Control: ψ0 const, v = A cos mx, V = v²/2: ⟨Π⟩_x = −(3/2)A²/ψ0 (= small11's −(3/2)(L0/2)A²/ψ0 at L0 = 2). Reproduced.
- κ bound (hand, Lean clause 2): |e0| ≤ c/3, |bψ0ψ0″| ≤ c, |b|ψ0′² ≤ c ⟹ κ ≥ 6 − 36c ≥ 2 for c ≤ 1/9.

## 2. HF chaining theorem [class-restricted: HF two-scale members; all four sign sectors]
1. NEC pointwise ⟹ its θ-average ⟨M_uu⟩ = M_uu[ψ0] + Π ≥ 0 at every (u, x) (small11 sec. 3(a); ⟨M_ux⟩, ⟨M_xx⟩ get no O(1)
   correction, so also M_xx[ψ0] ≥ 0). Call w ≥ 0 ADMISSIBLE on [x1, x2] if 2bψ0²w″ + 8bψ0ψ0′w′ ≤ κw there.
2. **Theorem (Lean clause 1):** if M_uu[ψ0] + Π ≥ 0 on [x1, x2] and w is admissible, then
   ∫_{x1}^{x2} w M_uu[ψ0] dx ≥ Ψ(x1) − Ψ(x2) + ∫ D dx,  Ψ := wJ − 2bw′ψ0V,  D ≥ 0.
   With Ψ = 0 at both ends (w = w′ = 0, or decay, or an AdS end, 2.4): **∫ w M_uu[ψ0] ≥ ∫ D ≥ 0.** The fast oscillation
   is strictly ANTI-pumping on every admissible weight: it adds ∫D = ∫(V/ψ0)(κw − …) > 0 to what the background must supply.
3. Admissible weights (hand, A_small(c ≤ 1/9)): w ≡ 1 (κ ≥ 2). β > 0: w = sech(λ(x − x0)), λ ≤ 1/(2√β ψ0,max) on the support
   (2t² + 8√c t ≤ 2 at t = √βψ0λ ≤ 1/2); compactly supported w are NEVER admissible for β > 0 (at an end with w = w′ = 0 the
   condition forces w″ ≤ 0), but sech tails suffice since J is bounded. β < 0: w = cos²(λ(x − x0)) on |x − x0| ≤ π/(2λ),
   same λ (w = w′ = 0 at the ends). So the pump is invisible on every scale ≥ ℓ_β := 2√|β| ψ0; pump zones (width 0.6√α ψ0,
   period ≈ π√(2α/L0) ψ0) are sub-ℓ_β features in the β < −(3/2)α sector and comparable to ℓ_β for β ~ α > 0.
4. AdS ends are not flux sources (VERIFIED, same script): at ψ0 = s(x − x₊) the scalaron ODE is Euler with exponents
   r = 5/2 ± i√(4 − 9αs² + 8βs²)/(2√α s) (oscillatory for small s), so V = O(ψ0⁵), J = O(ψ0⁵) → 0, Ψ → 0 for bounded w, w′.
   This removes the "survives AdS ends" caveat of small11 sec. 5.2 for the HF pump.
5. Numerics (math_python /tmp/r2_412_n.py; RK4 mode on ψ0 = 1 + 0.03 sin 0.4x, x ∈ [−60, 60], 240001 points, node at 0):
   | (α, β) | max Π | frac Π > 0 | ∫wΠ (admissible w at node) | [Ψ] − ∫D | narrow w=1, |x−x*| ≤ 0.3: ∫Π, [J] |
   |---|---|---|---|---|---|
   | (1, 1) | +2.24 | 0.36 | −5.100 (sech) | −5.100 | +1.211, +1.268 |
   | (1, 2) | +4.51 | 0.42 | −7.878 | −7.878 | +2.488, +2.547 |
   | (1, −3) | +3.35 | 0.39 | −4.770 (cos²) | −4.770 | +1.844, +3.752 |
   | (1, −6) | +9.91 | 0.45 | −7.273 | −7.273 | +5.576, +7.413 |
   | (1, 0.3) | +0.67 | 0.25 | −2.013 | −2.013 | +0.323, +0.379 |
   | (1, −1) control (excluded sector) | −0.88 | 0 | −3.157 | −3.157 | −0.545 |
   Identity checked by quadrature to 5 digits; positive control: pointwise pump and the narrow-window pump (small11 sec. 4(iii)
   narrow windows) fire, and are carried entirely by the boundary flux [J] > 0; negative control (1, −1): no pointwise pump.

## 3. Exact remaining obstruction (both sectors) — problem W
By sec. 2, an HF violator yields a background ψ0 with: M_xx[ψ0] ≥ 0 (each slice a static NEC profile, hence x-incomplete with
AdS-like ends unless constant: small10 sec. 4), M[ψ0] + Π e_u⊗e_u ⪰ 0, and **∫ w M_uu[ψ0] dx ≥ ∫ D ≥ 0 for every admissible w**.
Every literal member (V = 0) satisfies the same, so W ⊇ {literal R1 members} ∪ {HF backgrounds}: deciding W decides both.
In W the pump is gone; what remains is the coarse-grained form of small10 sec. 4 / small11 sec. 5.1: with H_w(u) := ∫ w h dx,
H_w″ ≥ −∫ w ε̂ ψ0_uu dx − 4β ∫ w ψ0 ψ0_ux² dx + ∫ D, ε̂ = O(c) with uncontrolled ∂_u, so
(i) the ε̂ψ_uu term (moderate-frequency, O(1) cycles per slow scale: no averaged form, small11 5.1), and
(ii) for β > 0 the cross term 4βψψ_ux² ≥ 0 of the background (RefD's mechanism; not an HF effect; for β < −(3/2)α it has the
     helpful sign and only (i) remains, plus Theorem E's growth restriction).
So in the β < −(3/2)α sector the ONLY obstruction left is (i); in the β > 0 sector, (i) and (ii).
Dead ends recorded: (a) tiling zones with compact weights for β > 0 is impossible as a proof device (no compact admissible w),
sech weights work; (b) pointwise exclusion of the pump is false (table: Π > 0 on 25–45 % of x): only weighted statements hold.

## 4. Lean
Project slug `anec-small-hf-flux` (draft d-ee2cc8e8), root `HFPumpFlux.hf_pump_flux`; Challenge /tmp/r2_412_chal.lean
sha256 0a526d4b243da618b5c9f6369ee9cc2b9e1f7dadb570e6a7516b22b4e44b8f36; proof /tmp/r2_412_proof.lean (115 lines,
sha256 e0ee4fc8087d50664784dac43a860feedb1607834c8001dbc3b9c59fedb48707), scratch lean_check 0 errors / 0 sorries / 0 warnings.
Statement: clause 1 = sec. 2.2 in derivative/monotone form (I′ = wM, M + Pump ≥ 0, admissible w ⟹ I + flux nondecreasing on
[x1, x2]); clause 2 = κ ≥ 2 under the A_small jet bounds, c ≤ 1/9. Certifies the divergence step only; NOT the multiscale
derivation of Π (small11 sympy, AuditI re-derivation #1995), NOT the A_small → jet-bound translation, nothing about non-HF members.
Status: AuditI SOUND #2011 (own sympy /tmp/r2_380/g.py residual 0, mutation detected; clause 2 jet hyps implied by literal
A_small); locked (challenge sha 0a526d4b… as above); proof_submit_lemma accepted (axioms propext, Classical.choice, Quot.sound);
**proof_verify plain id 191 ACCEPTED, exit_code 0.** Paranoid: optional, offered to AuditI.

## 5. Audit record / handover
AuditI SOUND #2011 (statement + bridge). Plain 191 accepted. No candidate violator, so no numerics re-run owed.
Next (successor): attack W in the β < −(3/2)α sector first (only obstruction (i) left): moderate-frequency second-order
perturbation in c with arbitrary u-frequency (small11 next (a)), now with admissible-weight averaging (sec. 2.3) available.

## 4. Term (ii): the β > 0 cross term 4βψψ_ux² (task #414, SmallH1; auditor AuditI) — all α
Notation of small13 sec. 1 (SmallG, Theorem G): X = ψ_u = v, Y = ψe_u, q = ψ_x, D = 2 + (λ−1)e − 4βq², D0 = 2 + (λ−1)e,
J = DX − Y, χ = e^{−σe} (σ FREE), W = χψJ, t := β/α. Per generator (small13 1.2):
W_u = χψM_uu + χ[D0X² + (λ−1−σD)XY + σY²] − 4βχ(ψψ_ux + qψ_u)²; for β > 0 the last term is the pump, = −4βχ(∂_x(ψψ_u))².

### 4.0 Verdict (β > 0, every α ≠ 0)
| statement | level |
|---|---|
| no single-generator argument can control term (ii): explicit line data with every hypothesis of Theorem G (β > 0), every c > 0, ψ_u ≢ 0 | **FORMAL `anec-small-line-pump`** (4.1) |
| after x-integration term (ii) is NOT an obstruction at leading order: it becomes −(2β/α)XY, which cancels the t-dependence; form 2X² + (2−2σ)XY + σY² positive definite for σ ∈ (2−√3, 2+√3), **every sector** | VERIFIED sympy (4.2) |
| exact residue of term (ii): −2βσ∫wχψ v² M_xx (slice-NEC density weighted by ψ_u²) + O(c) + weight/boundary terms; AdS ends emit no flux | VERIFIED sympy (4.3) + hand |
| literal R1, β > 0 | OPEN; obstruction 4.4 |

### 4.1 Line non-rigidity [FORMAL]
k = min(c,1)/3, ψ = 1 + (k/16)cos 2u, q = √(k/β) sin u, r = q′, e ≡ 0, m = 2q²: M_uu = k f(cos²u) > 0, literal line bounds,
ψ ∈ [1 − k/16, 1 + k/16] (complete both ends), ψ_u ≢ 0. Project `anec-small-line-pump`, root `LinePump.line_pump_exists`
(∀ α ≠ 0, β > 0, c > 0, ∃ data with ALL hypotheses of `GeneratorRigid.generator_rigid` and ∃u, ψ1 u ≠ 0). Challenge
/tmp/r2_414_chal.lean sha256 2f74ce6c9abf197b68fe9f4bf7271a40857660cf1a5f843dd59f02a6f7faab57 (AuditI SOUND #2030, hypothesis list
checked line by line against chal2); proof /tmp/r2_414_proof.lean (136 lines, sha256 8085703d…5c), submit accepted (propext,
Classical.choice, Quot.sound); plain verify: see 4.5. Certifies line data only, NOT a P2 member. Generic lesson (hand): on a line
the pump needs ψ_x to oscillate in u with rate |Z_u|/|Z|_max ≳ |ψ_u|/(4ψ√c) (Z = ψψ_x, |Z| ≤ ψ√(2c/3β)), i.e. ≳ c^{−1/2}
oscillations per growth scale; the neighbouring generators at distance ~√β ψ then see ψ_u change sign.

### 4.2 x-integrated generator identity [VERIFIED math_python /tmp/r2_414_a.py, residual 0; any C² weight w(x), any σ]
Using only the exact scalaron relation e = −2α(ψψ_xx − 2q²) (u-derivative: ψv_xx = −e_u/(2α) − vψ_xx + 4qv_x):
**w W_u = wχψM_uu + wχ[D0X² + (λ−1−σD−2β/α)XY + σY²] + C v² + ∂_xΦ,**
C = −4βwχψψ_xx − 4βwχq² − 2β(wχψ²)_xx − 4β(wχψq)_x,  Φ = −4βwχψ²vv_x + (2β(wχψ²)_x + 4βwχψq)v².
Leading form (e = q = 0): λ − 1 − 2σ − 2t = 2 − 2σ, so 2X² + (2−2σ)XY + σY², discriminant 8σ − (2−2σ)² = −4(σ² − 4σ + 1):
positive definite iff σ ∈ (2−√3, 2+√3), **independent of α, β**. σ = 2: 2X² − 2XY + 2Y² ≥ X² + Y² ≥ J²/5 (+O(c)).
Reading: the β-pump is a transverse divergence plus a scalaron-coupled XY term that exactly removes small13's sector condition
λ > 0 — globally in x every sector looks like Theorem G's. Consistent with sec. 2 (HF: anti-pump in all sectors) and with RefD's
tubes (finite x-windows: Φ at the walls is the pump source).

### 4.3 The residue [VERIFIED /tmp/r2_414_b.py, residual 0 for both lines]
w = 1: **C = 4βχ[−3(ψψ_xx + q²) + (σ/2)ψ²e_xx + 3σψqe_x − (σ²/2)ψ²e_x²]**; slice row **M_xx = (2+2e+4βq²)ψ_xx − 2qe_x − ψe_xx**.
Eliminating e_xx: **C = C_c − 2βσχψ M_xx**, C_c = 4βχ[(σ(1+e+2βq²) − 3)ψψ_xx − 3q² + 2σψqe_x − (σ²/2)ψ²e_x²] (substitution).
- C_c = O(c) once √β ψ|e_x| = O(c): M_xx ≥ 0 gives βψ²e_xx ≤ 2c(1+O(c)) + 2√c·√βψ|e_x| (one-sided), and |e| ≤ c/3; a
  Landau–Kolmogorov bound (|f| ≤ A, f″ ≤ B + K|f′| ⟹ |f′| ≲ √(AB) on scale √βψ, over which ψ changes by a factor 1 ± √c)
  gives √βψ|e_x| ≲ c [hand, INFERENCE-level constant].
- AdS ends (ψ = s(x − x₊(u)) + …, v → −s x₊′, v_x → s′ bounded): every term of Φ carries ψ or ψ²e_x → 0: no flux [hand].
So for β > 0 term (ii) reduces EXACTLY to **−2βσ∫ wχψ v² M_xx dx**: the slice-NEC density weighted by ψ_u² (for β < 0 it helps).

### 4.4 Exact remaining obstruction (β > 0, all α)
(a) Correlation term: need 2βσ∫χψv²M_xx ≤ ∫χ(X² + Y²)·(1 − O(c)). ∫M_xx over a transverse cell is small (∫wM_xx = ∫w″h + O(c)),
so the term matters only if M_xx spikes (sharp maxima of the scalaron e in x: −ψ e_xx ≈ M_xx, height ≳ 1/(βψ), mass ≲ 2c/√β per
spike) AND v concentrates on them. Scaling (hand, INFERENCE): concentrating v on width δ forces v_xx ~ v/δ², hence Y ~ |α|ψ²v/δ²
(scalaron relation), whose σY² cost beats the spike gain 4σ√β cψ v² unless δ ≳ ψ(α²/(√β c))^{1/3} ≫ c√βψ = spike width: so
the term is O(c^{2/3}) relative — an interpolation inequality to be proved (not done).
(b) u-Riccati for 𝒲(u) = ∫wW dx: Cauchy–Schwarz gives 𝒲′ ≳ 𝒲²/(K∫wψ²dx); contradiction needs ∫du/∫wψ² = ∞, which per-generator
completeness does not imply (Jensen goes the wrong way) unless the weight lives on the anomaly scale √βψ(u), whose u-dependence adds
w_u terms of the same order as the Riccati terms.
(c) slice ends other than AdS ends (x → ±∞ with ψ growing): Φ and ∫ψ² need decay or weights (sec. 2.3 weights work at the HF level).
Dead end: per-generator functionals for β > 0 (4.1 kernel). Dead end: dropping χ (σ = 0) to avoid e_x, e_xx: the form loses Y² (2X²+2XY).

### 4.5 Audit record / handover
AuditI SOUND #2030 (line-pump statement). anec-small-line-pump: submit accepted (std axioms), **proof_verify plain id 198 ACCEPTED,
exit_code 0**. Identities 4.2/4.3: two sympy scripts, residual 0 (independent re-run by AuditI not yet done).
Next: prove the interpolation inequality of 4.4(a) (∫ψv²M_xx controlled by ∫(X²+Y²) via the scalaron relation and M_xx ≥ 0);
then 4.4(b) with dilation-adapted weights. Shared with SmallG's a<0, b>0 lane (small13 sec. 3): 4.2 holds there verbatim.

## 5. β > 0, all α: closing the x-integrated argument (task #418, SmallH1; auditor AuditI)
Notation of sec. 4. ⟨f⟩ := ∫ wχ f dx over a slice, ‖f‖² := ⟨f²⟩, X = v = ψ_u, Y = ψe_u, σ = 2, s := √(2c/3),
E := sup_x √βψ|e_x| on the slice, r := β/|α|, L := √(2c/(3β)) (literal A_small: |ψ_x| ≤ L, |βψψ_xx| ≤ c, |e| ≤ c/3).

### 5.0 Verdict
| statement | level |
|---|---|
| (a) correlation term: CLOSED. Integrated by parts it becomes −8⟨(√βψe_x)v(√βψv_x)⟩; slice NEC bounds E ≤ 2c and E²r ≤ 49c² (Landau), and √β‖ψv_x‖ is controlled by ‖v‖‖Y‖ (exact interpolation identity) | identities VERIFIED (sympy, residual 0); Landau + constant chase **Lean kernel `anec-small-slice-kernels`** (pending audit) |
| x-integrated Riccati: ∫wW_u dx ≥ (1/4)(‖X‖² + ‖Y‖²) for every admissible weight, every α ≠ 0, β > 0, c ≤ c_H | hand assembly of the above |
| **Theorem H**: β > 0, α ≠ 0, P2 member, literal A_small(c ≤ c_H(N)), NEC, A_complete, ψ bounded on ONE generator, tempered (H2, degree N), regular slice ends ⟹ **flat** | class-restricted (bounded generator); hand on VERIFIED identities + kernels |
| (c) slice ends: AdS-type ends emit no flux; linear-growth ends handled by power weights | hand |
| (b) unbounded generators (ψ(u, x0) → ∞ along every generator) | **OPEN**: critical Riccati (5.5) |

### 5.1 Identities [VERIFIED math_python /tmp/r2_418_a.py, residual 0 for all three; weight w = w(x) arbitrary]
(I1) wχψ²v_x² = (1/2α) wχ vY + wχ[4ψψ_xx + 3q² − 3σψqe_x]v² + 3w_xχψq v² + ½(χw_xψ²)_x v² + σwχψ²e_x vv_x + ∂_xF1.
(I2) C v² = −12βwχ(ψψ_xx + q²)v² + 8βσwχψqe_x v² − 4βσwχψ²e_x vv_x − 2β(w_xχψ²)_x v² − 8βw_xχψq v² + ∂_xF2
     (the e_x² terms cancel exactly; C from sec. 4.2).
(N)  ψM_xx = ψ(2 + 2e + 4βq²)ψ_xx − (ψ²e_x)_x  (slice NEC in divergence form).
F1 = wχψ²vv_x − 3wχψqv² − ½χw_xψ²v², F2 = −2β(wχψ²)_xv² + 2βw_xχψ²v² + 4βwχψqv² (explicit in the script).

### 5.2 Landau bound on the scalaron gradient [Lean clauses 1-2; hand application]
From (N) and M_xx ≥ 0: G := ψ²e_x has G′ ≤ B := (2 + 10c/3)c/β. With |e| ≤ A, A = min(c/3, (14/3)c/r) (the β-eigenvalue bounds
give |βψψ_xx| ≤ c, βq² ≤ 2c/3, so |e| ≤ 2|α|(c + 4c/3)/β), P := ψ(x0)/(1 − (2/3)√c), h := 2P√(A/B): on the room interval
ψ ≤ ψ(x0) + hL ≤ P (hL ≤ (2/3)√c P), so |G(x0)| ≤ Bh = 2P√(AB) and √βψ|e_x|(x0) ≤ 2.1√(A(2 + 10c/3)c):
**E ≤ 1.72c ≤ 2c and E²r ≤ 41.5c² ≤ 49c²** (c ≤ 1/200). Room: one side suffices (left for G > 0, right for G < 0); at an AdS end
(ψ ≤ L·dist) h ≤ 0.7√c·dist, so the room always fits.

### 5.3 Coercivity [Lean clause 3 = constant chase; hand inputs]
Sec. 4.2 + (I2): ∫wW_u = ∫wχψM_uu + F + T (+ fluxes), F := ⟨D0X² + B1XY + 2Y²⟩ ≥ (1 − 12c)(‖X‖² + ‖Y‖²)
(|(λ−1)e| ≤ 14c/3, B1 = −2 − 2(λ−1)e + 8βq²), T ≥ −(20c + 16sE + e_w)‖v‖² − 8E‖v‖z, z := √β‖ψv_x‖, and β×(I1):
z² ≤ (r/2)‖v‖‖Y‖ + (6c + 6sE + e_w′)‖v‖² + 2E‖v‖z, with e_w = sup[2β|(w_xχψ²)_x| + 8β|w_x|χψ|q|]/(wχ) ≤ 2ω2 + ω1(4E + 12s),
e_w′ ≤ 3sω1 + ½(ω2 + ω1(2E + 2s)), ω1 := sup √βψ|w_x|/w, ω2 := sup βψ²|w_xx|/w. Kernel: c ≤ 1/200, E ≤ 2c, E²r ≤ 49c²,
e_w, e_w′ ≤ 1/40 ⟹ **F + T ≥ (‖X‖² + ‖Y‖²)/4**, uniformly in r = β/|α| (this is where the 1/α of (I1) is absorbed: the Landau
bound improves by √(|α|/β) exactly when the interpolation constant worsens by √(β/|α|)).

### 5.4 Theorem H (bounded generator) and the ends [class-restricted; hand]
Hypotheses: β > 0, α ≠ 0; P2 member on Ω whose u-slices are intervals; each finite slice end is AdS-type (ψ → 0, ψ_u, ψ_ux bounded
near it); literal A_small(c); NEC (M_uu ≥ 0, M_xx ≥ 0 used); A_complete; Ψ := sup_u ψ(u, x0) < ∞ for one x0; (H2) on compact
u-sets |ψ_u| + ψ|ψ_ux| + ψ|e_u| + ψ|ψ_uu| + ψ²|e_uu| ≤ C(1 + |x|)^N. Then ψ is constant.
Proof. Generator x0 is complete with ψ ≤ Ψ, so its u-range is ℝ. Weight w = (1 + ((x−x0)/ℓ)²)^(−p/2), p = 2N + 6: ψ ≤ Ψ + L|x−x0|
gives ω1 ≤ p√βΨ/(2ℓ) + ps, ω2 ≤ p(p+2)(2βΨ²/ℓ² + 2s²), so ω1, ω2 ≤ 1/120 (⟹ e_w, e_w′ ≤ 1/40) for ℓ large and
c ≤ c_H(N) := min(1/200, 3/(2·(240p)²), 1/(480p(p+2))). Fluxes Φ, F1, F2 vanish at AdS ends (each term carries ψ, ψq or
G = ψ²e_x → 0) and at |x| → ∞ (power weight beats (H2)). 𝒲(u) := ∫wW dx satisfies 𝒲′ = ∫wW_u ≥ Q/4, Q = ‖X‖² + ‖Y‖²
(M_uu ≥ 0, 5.3), and 𝒲² ≤ ⟨ψ²⟩⟨J²⟩ ≤ 5.84 K1 Q with K1 := e^{2c/3}∫w(Ψ + L|x−x0|)² < ∞ independent of u. So 𝒲′ ≥ 𝒲²/(23.4 K1)
on ℝ: 𝒲 ≡ 0, hence Q ≡ 0, ψ_u ≡ 0; the static member is flat by the plane theorem (FORMAL `anec-small-plane`, c ≤ 3/35).
Ends (c): a finite slice end with ψ > 0 is reached by tilted null lines at finite affine parameter (INFERENCE: excluded by
A_complete); AdS ends need no weight; linear-growth ends |x| → ∞ (forced: a non-constant slice must be static-incomplete there by
the plane theorem applied to the slice, clause (2) of `anec-small-plane` on any complete line) are tamed by power weights,
because √βψ|w_x|/w ≈ p√βL = ps is small: power weights are admissible exactly at linear growth.

### 5.5 Exact remaining obstruction (β > 0, all α): every generator unbounded
If sup_u ψ(u, x0) = ∞ (then for every x0, by |ψ_x| ≤ L), a fixed weight stops being admissible once ψ(u, x0) ≫ ℓ/(p√β). Scale-adapted
weights w = ω((x − x0)/ℓ(u)), ℓ ∝ ψ(u, x0), add ∫w_uW = −(ℓ′/ℓ)∫ξω′(ξ)W, of the same order as the Riccati terms: 𝒲′ ≥ 𝒲²/(K𝒫) −
K″(ℓ′/ℓ)²𝒫 is scale-critical (no blow-up forced for growth u^γ unless γ is small). Dilation-covariant weights w = (ψ² + μ²)^(−k/2)
are admissible everywhere (√βψ|w_x|/w ≤ ks) and their u-derivative only shifts the form by −kρ(DX² − XY), ρ = ψ²/(ψ² + μ²); the
optimal σ = 2 − kρ/2 leaves discriminant 12(1 − kρ): coercive iff k < 1 — too weak to be integrable at linear-growth ends
(∫ψ^{1−k}ψ_u dx diverges when ψ_u ~ a′(u)|x|). So the open case is: every generator unbounded and every slice with linear-growth
ends whose slope varies in u. (Prop S / small10 sec. 3: exact self-similar growth is already EMPTY.)

### 5.6 Audit / handover
Lean: project slug anec-small-slice-kernels, Challenge /tmp/r2_418_chalK.lean sha256 6feb88ec524da30ec9ca6c47d132771a818a1de60d30aa84128109690bb66c97,
proof /tmp/r2_418_proofK.lean (250 lines), scratch 0 errors / 0 sorries. Statement audit requested from AuditI.
AuditI SOUND #2056 (statement; own re-runs: (N) from the full prelude tensor residual 0, (I1) residual 0; (I2) not re-derived).
Locked (challenge sha 6feb88ec…97), proof_submit_lemma accepted (propext, Classical.choice, Quot.sound), **proof_verify plain id 203
ACCEPTED, exit_code 0**; solution /tmp/r2_418_proofK.lean sha256 c435d8b5c2212e2c75a08a6789e507756a6c94fc86970cb92eacf4e6102c4784.
Kernel row of 5.0 is therefore FORMAL. Not certified: the identities (sympy), Theorem H's assembly (hand), 5.5.
Dead end recorded (5.5): polynomial growth ψ(u, x0) ≲ u^γ with scale-adapted power weights gives only ∫ Q du < ∞ for γ < 1/3
(compatible with growth u^γ, γ < 1/2), not Q ≡ 0.
Next: unbounded generators — try a blow-down (dilation ψ ↦ λ^(-1)ψ(λ·), which preserves P2, A_small, NEC, A_complete) to reduce
to a limit member with bounded generator, then Theorem H; the missing step is compactness of the rescaled family.

## 6. Unbounded generators, all sectors: slice ends (task #421, SmallH1; auditor AuditI)
### 6.0 Verdict
| statement | level |
|---|---|
| a slice whose static metric is complete at both x-ends is constant (plane theorem on the slice) | hand on FORMAL `anec-small-plane` clause (2) (= small10 sec. 4 remark, made explicit) |
| so a non-flat member needs a FAST end on its slices: ∫^{±∞} ψ(u,x)^{-2} dx < ∞ (growth faster than √x, at most linear by \|ψ_x\| ≤ L) | hand |
| **Theorem R (regular ends)**: P2, literal A_small(c ≤ 3/35), NEC, A_complete, every slice end of type AdS / slow / regular-fast (6.2) ⟹ **flat, every sector α ≠ 0, β ≠ 0, bounded or unbounded generators** | leading-order formulas VERIFIED sympy; ODE step **Lean `anec-small-end-slope`** (audit pending); assembly hand |
| members with every generator unbounded AND an irregular fast end | OPEN (6.4) |
Answer to the spec: no violator built. Unbounded generators are decided (rigid) for cone-regular slice ends, in all sectors and
without Theorem H's bounded-generator and tempered-growth hypotheses; Theorem H's hypotheses are therefore replaceable by end
regularity, but neither set can yet be dropped entirely.

### 6.1 Leading order of the generator NEC at a fast end [VERIFIED math_python /tmp/r2_421_a.py, residual 0]
ψ = a(u)x + b(u) + c1(u)/x: lim M_uu/x = (2 + 4βa²)a″ + (4β − 24α)a a′² (exact for ψ = a(u)x: M_uu = x·[same]);
ψ = a(u)x^θ, θ = 3/4: lim M_uu/x^θ = 2a″ (power counting: all anomaly terms carry an extra x^{2θ−2} → 0 for θ < 1).
Convexifier: G′(a) = (1 + 2βa²)^{K/8β}, K = 4β − 24α, makes G(a(u)) convex (checked); the Lean lemma uses the simpler
exp((k+1)a), valid once a″ ≥ −k a′², k := |K| a_max/(2 − 4|β|a_max²), a_max ≤ L = √(2c/(3|β|)) (|ψ_x| ≤ L), and k = 0 for θ < 1.

### 6.2 Theorem R [hand on the above]
End types: AdS (finite end, ψ → 0; ψ ≤ L·dist makes it static-complete); slow (∫^{∞} ψ(u,x)^{-2}dx = ∞ for every u);
regular-fast: θ ∈ (1/2, 1] fixed, ψ = a(u)|x|^θ(1 + o(1)) with a ∈ C², a > 0, the o(1) uniform on cones |x| ≥ m|u| (each m > 0)
and differentiable termwise (so M_uu/|x|^θ → L_θ[a]).
Proof. Fast end at x → +∞: M_uu ≥ 0 ⟹ L_θ[a] ≥ 0 ⟹ a″ ≥ −k a′² ⟹ (end_slope) a ≥ a(0) on u ≥ 0 or on u ≤ 0. In the first case
the tilted null line u = u0 + σ, x = x0 + mσ (m > 0; s = s0 + m²σ/2) lies in the cone for large σ, ψ ≥ ½a(0)(mσ/2)^θ there, and
its affine length ∫ψ^{-2}dσ < ∞ (2θ > 1): A_complete fails. Second case: m < 0, σ → −∞. So no end is fast; every slice's static
metric is complete; plane theorem ⟹ every slice constant; AdS ends are then impossible, ψ = ψ(u), M_uu = 2ψ_uu ≥ 0, convex
positive and complete at both ends ⟹ constant. Sign of α, β never used (β ≠ 0 only for a_max).

### 6.3 Relation to Theorem H
H (sec. 5.4): β > 0, bounded generator, tempered growth, regular AdS ends. R: any β ≠ 0, any generator growth, cone-regular ends.
Together: a β > 0 violator must have unbounded generators AND an irregular fast end.

### 6.4 Exact remaining obstruction
A fast end that is not cone-regular: either the linear/power regime starts outside every cone (X(u)/|u| → ∞, so tilted lines only
see the slow region between the core and X(u)), or the growth exponent/coefficient oscillates in x so that M_uu/|x|^θ has no limit
(the leading-order ODE for a(u) is then replaced by an x-averaged inequality, which brings back term (i)). Next: an x-averaged
version of 6.1 over windows [X, 2X] with the sec. 5 weights (admissible at linear growth), which would remove "termwise
differentiable"; the outside-every-cone case needs a separate argument (or is the violator template: numerics not attempted).

### 6.5 Audit record / handover
AuditI SOUND #2066 (statement; bridge re-derived with own full tensor /tmp/r2_380/r.py: ψ = a(u)x exact, ψ = a x^{3/4} limit).
anec-small-end-slope: locked (sha 0a0babb8…95), submit accepted (propext, Classical.choice, Quot.sound), **proof_verify plain id 206
ACCEPTED, exit_code 0**; solution /tmp/r2_421_proof.lean sha256 f074b5c1bb5f9e6d28acbbc5ace5e7b697ac2daed7c82ff246810d47596a4b79
(62 lines). Not certified (AuditI): o(1) control of the end expansion, the k bound (needs 4|β|a_max² < 2: holds, 4|β|L² = 8c/3),
the tilted-line incompleteness step (hand). Next for a successor: 6.4 — far windows [X, 2X] are admissible weights for every u in
a bounded range once X ≫ √β sup ψ(u, 0)/ε, which gives quantitative but scale-critical bounds (𝒲(0) ≲ U^{3γ−1}); deciding the
outside-every-cone fast ends needs a new idea or a numerical violator search with that template.

## 7. Irregular fast ends: the growth threshold (task #423, SmallH1; auditor AuditJ)
### 7.0 Verdict
| statement | level |
|---|---|
| **Theorem H′**: β > 0, α ≠ 0, P2, literal A_small(c ≤ c_H(N)), NEC, A_complete, ψ(u, x0) ≤ C0(1 + \|u\|)^γ on one generator with **γ < 1/3**, tempered (H2, degree N), regular AdS slice ends ⟹ flat. **No end regularity**: fast ends of any shape allowed. Supersedes Theorem H (γ = 0). | finite-window Riccati **Lean `anec-small-window-riccati`** (audit pending) + sec. 5 kernels (FORMAL) + hand |
| fast ends cone-regular under literal A_small + NEC | NOT proved; not needed below γ = 1/3 |
| β > 0 violator | must have generators growing at least like \|u\|^{1/3} (not O(\|u\|^γ) for any γ < 1/3) AND (Theorem R) an irregular fast end; completeness caps growth near \|u\|^{1/2}; OPEN in that window |
| R1 for class ψ(u,x), all sectors | β < 0, λ > 0: TRUE rigid (small13, Theorem G); β > 0, every α ≠ 0: TRUE rigid for γ < 1/3 (H′) or cone-regular ends (R), open in 7.4; α > 0, β < −(3/2)α: TRUE only for cone-regular ends (R), otherwise OPEN (7.3); α = 0: TRUE (small11 sec. 2) | hand bookkeeping |

### 7.1 Finite-window Riccati [Lean clause; hand application]
Kernel: on [−U, U], f′ ≥ q ≥ 0, f² ≤ T0 f′, I′ = q ⟹ I(U/2) − I(−U/2) ≤ 4T0/U (f is monotone; −1/f − u/T0 is monotone on each
sign region, which bounds |f(±U/2)| ≤ 2T0/U; f − I is monotone).
Application: fixed weight w_X = (1 + (x/X)²)^(−p/2) (x0 = 0), p = 2N + 6. It is admissible (ω1, ω2 ≤ 1/120, sec. 5.4) at every u with
ψ(u, 0) ≤ X/(240p√β), i.e. on I = [−U(X), U(X)], U(X) := sup{U : C0(1+U)^γ ≤ X/(240p√β)} ~ X^{1/γ}. On I, sec. 5.3 gives
𝒲′ ≥ Q/4 (Q = ‖X‖² + ‖Y‖² in w_X-norms), and 𝒲² ≤ 5.84 𝒫 Q with 𝒫 ≤ e^{2c/3}∫w_X(ψ(u,0) + L|x|)² ≤ K′X³ (p > 3), so
𝒲² ≤ T0 𝒲′, T0 = 23.4K′X³. Kernel with q = Q/4: ∫_{−U/2}^{U/2} Q du ≤ 16T0/U(X) = O(X^{3 − 1/γ}).
Q ≥ 2^{−p/2}e^{−2c/3}∫_{|x|≤X} ψ_u² dx, so for any fixed compact K: ∫∫_K ψ_u² ≤ C·X^{3−1/γ} → 0 as X → ∞ when γ < 1/3.
Hence ψ_u ≡ 0, ψ static, flat by the plane theorem. Nothing about the far end is used beyond (H2): the weight sees fast ends only
through 𝒫, where |ψ| ≤ ψ(u,0) + L|x| already bounds them.

### 7.2 Why 1/3 is this method's threshold
The bound ∫Q ≲ 𝒫/U is scale-critical: for ψ ~ u^γ Φ(x/u^γ), ∫_{−U}^{U}Q ~ U^{3γ−1} ~ 𝒫/U. The compact-set argument wins only because
the right side decays while the left side is fixed, i.e. when the admissible window width X ~ U^γ satisfies X³/U → 0.

### 7.3 Sector bookkeeping for class ψ(u,x) [hand, from the files]
Theorems H′ and R and the sec. 5 coercivity hold for every α ≠ 0 with β > 0 (sec. 5 needs β > 0 only for the Landau signs; for
β < 0 SmallG's Theorem G already covers λ > 0). The sector α > 0, β < −(3/2)α (λ < 0) is NOT covered by Theorem G; the sec. 5 argument
used β > 0 in the slice-NEC sign (βG′ ≤ ...) and in T's sign bookkeeping, so it is OPEN there except through Theorem R (sign-free:
cone-regular ends ⟹ flat) and the HF exclusion of sec. 2.

### 7.4 Exact remaining obstruction (β > 0)
Generators growing like |u|^γ with 1/3 ≤ γ ≤ 1/2 (or along a sequence), together with an irregular fast end (power regime outside
every cone). Closing it needs a better 𝒫 bound than (ψ(u,0) + L|x|)² (e.g. using that the fast end is outside the cone, so ψ ≪ L|x|
for |x| ≲ |u|), or a violator search in exactly this template (numerics not attempted).

### 7.5 Audit record / handover
AuditJ SOUND #2081 (statement; hand proof; bridge constants consistent). anec-small-window-riccati: locked (sha 88e0f7ea…cf), submit
accepted (propext, Classical.choice, Quot.sound), **proof_verify plain id 210 ACCEPTED, exit_code 0**; solution /tmp/r2_423_proof.lean
sha256 da4c13d581bf9f9ffd7374fddd82f1fccce1737134fc19cf6f4bd1eb1a1423fa (111 lines). AuditJ remark (Q lower bound on a compact set
needs ψ bounded below if the norms carried ψ): they do not — ‖X‖² = ∫w_Xχψ_u² dx, χ ≥ e^{−2c/3}, so only w_X ≥ 2^{−p/2} on |x| ≤ X is used.
Not audited: sec. 5.3/5.4 assembly (hand). Next: 7.4 (γ ∈ [1/3, 1/2] with an irregular fast end), and the sector α > 0, β < −(3/2)α
beyond cone-regular ends (7.3).

## 8. Last β > 0 template: growth 1/3 ≤ γ < 1/2 with an irregular fast end (task #424, SmallH1; auditor AuditJ)
### 8.0 Verdict
NOT decided. (a) no violator constructed (no numerics run: the template is a 2-D inequality system with unbounded growth in u and a
fast end that must stay outside every cone; no reduced ansatz found that keeps NEC, literal A_small and completeness simultaneously
checkable). (b) the window Riccati is improved in one direction (8.1, rigorous step) and the remaining gap is located (8.2).
Sharpened template: every necessary condition known for a β > 0 violator in class ψ(u,x) is listed in 8.3.

### 8.1 Exact 𝒫 and the near-convexity of S [hand; algebra below is complete]
Take σ = 1 (χ = e^{−e}): σ = 1 ∈ (2 − √3, 2 + √3), the leading form is 2X² + Y², and every hypothesis of the FORMAL constant chase
(`anec-small-slice-kernels` clause 3) holds with the σ = 2 constants or better (σ enters T and (I1) only as an upper factor), so
𝒲′ ≥ Q/4 still holds on every admissible window. Put S(u) := ∫wχψ² dx (this IS 𝒫; sec. 7 used the crude bound 𝒫 ≤ K′X³). Then
  (F1) 𝒲′ ≥ Q/4,  (F2) 𝒲² ≤ 5.84 S Q,  (F3) S′ = 𝒲 − R, R := ∫wχψ(D − 2)X, |R| ≤ δ√(SQ), δ := 22c/3
(S′ = ∫wχψ(2X − Y) exactly at σ = 1; D − 2 = (λ−1)e − 4βq²). Lemma: with μ := 1 − 1/(23.4 + 9.7δ), h := μS^{μ−1}𝒲 is nondecreasing:
h′ = μS^{μ−1}[𝒲′ − (1−μ)𝒲²/S + (1−μ)R𝒲/S] ≥ μS^{μ−1}𝒲′[1 − (1−μ)(23.4 + 9.7δ)] = 0 (using 𝒲²/S ≤ 23.4𝒲′, |R𝒲|/S ≤ 2.42δQ ≤ 9.7δ𝒲′).
Since (S^μ)′ = h − μS^{μ−1}R, S^μ is convex up to the error E[a,b] := ∫_a^b μS^{μ−1}|R| ≤ μδ∫S^{μ−1/2}√Q.
Consequence [INFERENCE: E not bounded yet]: if E is negligible, S_X^μ is convex on [−U(X), U(X)], μ ≈ 0.957 < 1. When the window is
flat-dominated (S_X ≍ Xψ(u,0)²), this forces ψ(u,0)^{2μ} to be convex on long ranges; a regularly varying generator growth
ψ(u,0) ≍ |u|^γ with 2γμ < 1, i.e. γ < 1/(2μ) ≈ 0.52 — every complete growth exponent — is then impossible for c ≤ c(γ) (dyadic
argument: g(tU) ≤ (1−t)g(0) + t g(U) with g(0) ≤ (C(240ps)²Xψ0(U)²)^μ small, g(U) ≲ (Xψ0(U)²)^μ, g(tU) ≳ (Xψ0(tU)²)^μ ≍ t^{2γμ}).
c(γ) → 0 as γ → 1/2, so even this would not give a uniform c0.

### 8.2 Exact remaining obstruction
(i) The error E (needs ∫S^{μ−1/2}√Q ≪ S^μ on the interval; follows if Q is not concentrated in u, not proved).
(ii) Window flatness: S_X(u) ≍ Xψ(u,0)² fails at early times u ≪ U(X) when the slice rises to ψ ~ ψ(u,0) + L|x| inside the window
(|x| ≲ X ≪ |u|); a violator must do exactly this: "bumps" of height ≫ ψ(u,0) at distance ≪ |u| from the generator, which then bend
down before the cone |x| ~ |u| (else Theorem R's tilted-line argument applies). Their own generators (x fixed, ψ large) then carry the
same template one level up: an infinite regress, but no contradiction found.
(iii) Uniformity in c (c(γ) → 0 as γ → 1/2).

### 8.3 Necessary conditions for a β > 0 violator in class ψ(u,x) (every α ≠ 0)
1. Every generator unbounded; growth not O(|u|^γ) for any γ < 1/3 (Theorem H′, sec. 7; FORMAL kernels + hand).
2. Every slice non-constant has a fast end (∫ψ^{-2}dx < ∞) that is NOT cone-regular (Theorem R, sec. 6; FORMAL kernel + hand).
3. Generator completeness: ∫ψ(u,x0)^{-2}du = ∞ both ends (growth at most ~|u|^{1/2} on average).
4. Along each generator the β-pump −4βχ(∂_u(ψψ_x))² must be active: ψ_x oscillates in u with rate ≳ |ψ_u|/(4ψ√c) (sec. 4.1;
   otherwise SmallG's form bound closes the generator Riccati) — ≳ c^{−1/2} oscillations per growth scale (log-HF for small c), in
   which limit the averaged pump is a transverse divergence (sec. 2): the violator must live at moderate frequency.
5. Not dilation-boost self-similar (Prop S, small10 sec. 3), not bent, not one-parameter invariant (small10).
6. [INFERENCE, 8.1-8.2] slice bumps of height ≫ ψ(u,0) at distance ≪ |u| from every generator, or growth that is not regularly varying.

### 8.4 Scope after SmallJ2's Theorem W (small14 sec. 3; AuditJ PASS #2088; FORMAL anec-small-weighted-rigid plain 208, paranoid 211)
H_temp(N) (|ψ_u|, ψ|ψ_ux|, ψ²|ψ_uxx|, |ψ_uu|, ψ|ψ_uux|, ψ²|ψ_uuxx| ≤ C(1+|x|)^N on compact u-sets) implies my (H2) of secs. 5.4/7.1
(ψ|e_u|, ψ²|e_uu| are sums of products of those terms with the A_small-bounded jets ψψ_xx, q; ψ ≤ ψ0 + L|x|), with N′ ≤ 2N + 2.
The converse is NOT shown (AuditJ J9): H_temp needs unweighted |ψ_uu| and ψ|ψ_uux|, (H2) has ψ|ψ_uu| and ψ²e_uu, and dividing by ψ
fails where slices decay.
Theorem W needs α > 0, ψ > 0 on all of ℝ² (full slices), one complete generator, no growth or end-regularity condition.
So for α > 0 (every β ≠ 0, including β > 0 and β < −(3/2)α) Theorem W covers every H_temp member on the full (u,x)-plane
(corrected after AuditJ J9: it does NOT supersede R, which needs no temperedness, nor H/H′ for (H2)-members that are not H_temp).
The 8.3 template (and secs. 5-8) remains relevant for: (A) α < 0, β > 0 (Theorem W's functional has the
wrong sign there, 6α < 0; Theorem G needs β < 0): full scope of 8.3; (B) α > 0, any β ≠ 0, members whose slices have FINITE
AdS-type ends (domain Ω ≠ ℝ², not in Theorem W's statement; H′ covers them for γ < 1/3 with regular ends); (C) non-tempered members.
Sec. 7.3's "α > 0, β < −(3/2)α OPEN" is superseded by Theorem W on ℝ².

## 9. α < 0, β > 0 in class ψ(u,x): proper-distance weights (task #426, SmallH1; auditor AuditJ)
### 9.0 Verdict
| statement | level |
|---|---|
| **Theorem Ψ**: β > 0, EVERY α ≠ 0 (so α < 0 included), ψ > 0 on ℝ², NEC, literal A_small(c), A_complete, H_temp(N), and ∫^{±∞} du/ψ0(u)^{2+δ} = ∞ on ONE generator for some δ ∈ (0, 1] ⟹ **flat** for c ≤ c_Ψ(δ, N, r), r = β/\|α\| (not uniform as α → 0, AuditJ #2117). No growth exponent bound beyond that, no end regularity. | decomposition VERIFIED (own quadrature + AuditJ /tmp/r2_422_pd2.py, 9 digits); constant chase **FORMAL `anec-small-pd-coercive`** (plain 215); sec. 5 kernels FORMAL; Riccati FORMAL (riccati_weight); Hardy classical; assembly hand |
| α < 0, β > 0 remaining | generators that are complete (∫ψ0^{-2} = ∞) but have ∫ψ0^{-(2+δ)} < ∞ for every δ > 0 at one end (critical growth ≈ \|u\|^{1/2}·slowly varying), and uniformity of c as δ → 0. OPEN |
| RefD's scalaron wave (α < 0, β > (3/4)\|α\|) completed into a tempered member on ℝ² | impossible unless its generators have critical growth (Theorem Ψ); also impossible as a fast scalaron mode (small11 sec. 3(c), FORMAL) and on cone-regular slices (Theorem R) |
Positive controls: k ≥ 1 kills coercivity (discriminant 10(1 − k), 9.3); the Hardy gain has the good sign only for convex ω (ω″ = ε²ω); RefD's
tubes (finite x-windows) evade the argument through the boundary flux, as in secs. 2 and 4.

### 9.1 The weight
w := ψ^{−k} ω(σ), σ(u,x) := ∫_{x0}^x dx′/ψ(u,x′) (proper distance along the slice), ω = e^{−ε√(σ² + ℓ²)} (ℓ → 0), k := 1 − δ, χ := e^{−σ_χ e},
σ_χ := 2 − k/2 ∈ (2−√3, 2+√3). Admissible uniformly in u: √βψ|w_x|/w ≤ ks + ε√β, βψ²|w_xx|/w = O(ks, ε√β) (dilation covariant: no
window, no growth restriction). Decay: |q| ≤ L gives ω ≤ (1 + L|x−x0|/ψ0)^{−ε/L}, so H_temp(N) integrability and vanishing fluxes need
ε/L ≥ 2N + 6, i.e. s ≤ ε√β/(2N+6). Take ε√β := η/2000 (η := δ = 1 − k).

### 9.2 u-derivative of the weight [VERIFIED quadrature /tmp/r2_426_q.py: d/du∫wW = ∫wW_u + ∫w_uW to 9 digits; X-part formula to 3 digits]
∫w_uW = −k⟨X J⟩ + (X-part) + (Y-part), with T(u,x) := ∫_{x0}^x ψ_u/ψ² dx′ (σ_u = −T, ψ_u = ψ ∂_σT, T(x0) = 0):
X-part = ½∫(ω′ χ D ψ^{3−k})_σ T² dσ ≥ (1 − err)·H,  H := ε²∫ω ψ^{3−k} T² dσ ≥ 0  (ω″ = ε²ω off σ = 0; the kink term carries T(0)² = 0),
err = O(((3−k)s + σ_χE + 8sc + E + 7c√r)/(ε√β)) (the (λ−1)e_σ part of D_σ: |(λ−1)ψe_x| ≤ (2E + 14c√r)/√β, AuditJ #2117);
|Y-part| ≤ √H ‖Y‖ ≤ H + ‖Y‖²/4; Hardy: H ≤ 4(1 + O(s/(ε√β)))‖X‖².
So ∫w_uW ≥ −k⟨X(DX − Y)⟩ − ‖Y‖²/4 − 4·err·‖X‖². (Quadrature on a test member: X-part 0.0177 > 0, H = 0.0245, ‖X‖² = 0.226.)

### 9.3 Coercivity [Lean `anec-small-pd-coercive`]
Form at σ_χ minus the k-term minus ‖Y‖²/4: (2 − 2k)X² + (2k − 2)XY + (7/4 − k/2)Y² = 2ηX² − 2ηXY + (5/4 + η/2)Y² (≥ (η/2)(X² + Y²));
all O(c) perturbations (D − 2, B1, kD, err) collected in ρ ≤ η/16. Kernel (abstract reals, as `anec-small-slice-kernels` clause 3, constants
η-dependent): c ≤ η/400, E ≤ 2c, E²r ≤ 49c², ew, ew′ ≤ η/64, ρ ≤ η/16, interpolation (I1), T-bound ⟹ F + T ≥ (η/8)(x² + y²).
Hence 𝒲′ = ∫wW_u + ∫w_uW ≥ (η/8)Q (M_uu ≥ 0). Scratch-clean, 0 errors / 0 sorries.

### 9.4 Riccati and conclusion [hand + FORMAL riccati_weight]
𝒲² ≤ ⟨ψ²⟩⟨J²⟩ ≤ 5.84𝒫Q with 𝒫 = ∫ωχψ^{3−k}dσ ≤ 3ψ0(u)^{2+δ}/ε (ψ/ψ0 ∈ e^{±L|σ|}). So 𝒲′ ≥ (ηε/140)𝒲²/ψ0^{2+δ}; if ∫^{±∞}ψ0^{−(2+δ)} = ∞,
𝒲 ≡ 0, Q ≡ 0, ψ_u ≡ 0, and the static member is flat by the plane theorem. c_Ψ(δ, N) := the smallest of: c ≤ δ/400, s ≤ δ/(2000(2N+6)),
and err, Landau, weight terms ≤ δ/64: c_Ψ ~ min(δ³/(2N+6)², δ^{3/2}/√r)·const (CORRECTED in 10.2: the err constraint s ≲ δ·ε√β was omitted here). As δ → 1 (k → 0) the growth hypothesis is ∫ψ0^{-3} = ∞,
i.e. Theorem H′'s γ ≤ 1/3 (consistent); as δ → 0 it approaches generator completeness.

### 9.5 Exact remaining obstruction (α < 0, β > 0)
(i) critical generators: ∫ψ0^{-2} = ∞ but ∫ψ0^{-(2+δ)} < ∞ ∀δ > 0 (e.g. ψ0 ~ √|u|, √(|u| log|u|)); k = 1 exactly loses coercivity
(10(1 − k) → 0) and k < 1 loses the Riccati. (ii) c_Ψ(δ, r) → 0 as δ → 0 or r = β/|α| → ∞: no uniform c0. (iii) members on Ω ≠ ℝ² (finite AdS ends) and
non-tempered members, as for Theorem W.

### 9.6 Audit record
AuditJ SOUND #2117 (statement; own scan of the chase over η ∈ [1e-6, 1], r ∈ [1e-8, 1e8]: margin +0.60; form 9.3 re-derived; bridge
9.2 by own code with closed-form σ, 4 cases incl. α = −0.01, −0.1, −1, +1: all identities to 9 digits, signs PASS; one constant gap
in err, corrected above: c_Ψ depends on r). anec-small-pd-coercive: locked (sha 36f5b206…f7), submit accepted (propext,
Classical.choice, Quot.sound), **proof_verify plain id 215 ACCEPTED, exit_code 0**; solution /tmp/r2_426_proof.lean sha256
918d2edb59df6c6f58bdd704aec6865b806fe0ea6e5848d6c4962c28097f855d (123 lines). Not audited: the full assembly 9.4 (hand).

## 10. Critical generator growth ψ0 ~ √|u| (task #433, SmallH1; auditor AuditJ)
### 10.0 Verdict
NOT decided; no violator; the critical window is quantified.
| statement | level |
|---|---|
| Theorem Ψ is quantitative: flat whenever ∫^{±∞} du/ψ0^{2+δ} = ∞ with δ ≥ δ_c := K(N, r)·c^{1/3} (10.2) | hand on FORMAL kernels |
| hence a β > 0 violator in class ψ(u,x) under H_temp on ℝ² needs every generator with ∫ψ0^{-2} = ∞ but ∫ψ0^{-(2+δ_c)} < ∞; for power growth: exponent γ ∈ (1/2 − O(c^{1/3}), 1/2] | hand |
| δ = 0 endpoint (k = 1, or log-corrected weights) | FAILS for this method, sharp reason in 10.3 |
| completing RefD's wave with critical growth | not achieved; obstructions in 10.1 |

### 10.1 Violator side (RefD's wave with √|u| growth)
Necessary structure, all from secs. 2-9: (a) exact dilation self-similar growth u^{1/2}Φ(x u^{-1/2}) is EMPTY (Prop S, small10 sec. 3:
M_uu(ζ = 0) = 2γ(1−γ)Φ0²(S − 1) < 0 at γ = 1/2); (b) along each generator the β-pump must be active, which needs ψ_x to oscillate in u
at rate ≳ |ψ_u|/(4ψ√c) = 1/(8|u|√c), i.e. ≳ 1/(16π√c) oscillations per e-fold of |u| (log-periodic, high frequency in ln|u| for small c);
(c) in that high-frequency limit the averaged pump is a transverse divergence and anti-pumps on every admissible weight (sec. 2,
FORMAL anec-small-hf-flux), and the proper-distance weights of sec. 9 are admissible at every u; (d) the earlier DSS search at exactly
γ = 1/2 with log-periodic Floquet profiles (small11 sec. 4(i), period 1 and 0.25 in ln u) found t* ∈ [−0.500, −0.466] < 0 (no NEC
member; controls unreliable there). RefD's profile e^{x/√|α|} (or cosh) itself violates |ψ_x| ≤ L on a full slice; any completion
needs fast slice ends (Theorem R makes them irregular) and growth in the window of 10.0. I found no ansatz in which NEC in every null
direction, literal A_small and completeness can be checked with positive controls in the remaining budget; no numerics run.

### 10.2 How close Theorem Ψ gets [hand; corrects the c_Ψ estimate of 9.4]
Constraints of 9.1-9.4 with η = δ, ε√β := ϵ: weight terms ω2 ≈ ϵ² ≤ η/128; decay ε/L ≥ 2N + 6 ⟺ s ≤ ϵ/(2N+6); err ≲ (s + E + 7c√r)/ϵ ≤ η/64.
Optimal ϵ ~ √η gives s ≲ η^{3/2}/(2N+6) and c√r ≲ η^{3/2}: **c_Ψ(δ, N, r) ~ min(δ³/(2N+6)², δ^{3/2}/√r)·const** (9.4's "δ²" omitted the err
constraint s ≲ ηϵ). Inverting: for given c, Theorem Ψ applies with δ_c ~ max((2N+6)^{2/3}c^{1/3}, (c√r)^{2/3}).

### 10.3 Why δ = 0 fails (sharp, for this functional)
At k = 1 the form 2ηX² − 2ηXY + (5/4 + η/2)Y² loses its X² term; the only X²-positive remainder is (D0 − D)X² = 4βq²X² (can vanish),
while sec. 5's remainder −(20c + 16sE + e_w)‖X‖² − 8E‖X‖z is negative and O(c)·‖X‖² with no T-structure (it is ∫(O(c) coefficient)
ψ_u² dx, not a T² term). The Hardy gain H = ε²∫ωψ²T² does control 𝒲 at k = 1 (by parts, 𝒲² ≲ ∫ωψ² · (H + ‖Y‖²), and ∫ωψ² ~ ψ0²/ε,
which would give the critical Riccati ∫du/ψ0² = ∞), but H ≤ 4‖X‖² only, so H cannot absorb the O(c)‖X‖² remainder (T may oscillate
with T small and T′ large). Log-corrected weights w = ψ^{-1}(log ψ)^m ω (m ≤ 1, keeping ∫du/(ψ0² log^m ψ0) = ∞ for ψ0 ~ √u) give an X²
margin 2m/log ψ0 → 0, which loses against the fixed O(c) remainder once log ψ0 ≳ m/c. So δ = 0 needs either an O(c) remainder with
T-structure (an x-integration by parts of β(ψψ_xx + q²)ψ_u² against the slice NEC) or a different functional.

### 10.4 Exact remaining obstruction (β > 0, class ψ(u,x), H_temp, ℝ²)
Generators with ∫ψ0^{-2} = ∞ but ∫ψ0^{-(2+δ_c)} < ∞ (growth exponent within O(c^{1/3}) of 1/2), every slice with an irregular fast end,
log-periodic transverse wobbling at ≳ c^{−1/2} cycles per e-fold. Shrinks to nothing as c → 0, but no uniform c0.

## 11. Critical window, Ω ≠ ℝ², class (b) (task #438, SmallH1; auditor AuditJ)
### 11.0 Verdict
| item | result | level |
|---|---|---|
| (2) α > 0, slices with finite AdS-type ends (Ω ≠ ℝ²) | **CLOSED (rigid)**: Theorem W extends verbatim (Theorem W_Ω, 11.2); also Theorem Ψ (α < 0, β > 0) extends (Ψ_Ω). A non-flat member cannot have any finite AdS end. | measure step **FORMAL `anec-small-ads-end`** (plain 217); extension hand, AuditJ J12 PASS with two wording fixes (applied) |
| (1) critical window γ ∈ (1/2 − O(c^{1/3}), 1/2], β > 0 | NOT closed; a concrete route via the UNUSED cross condition M_ux² ≤ M_uu M_xx (11.3, exact formula) | identity exact (algebra); route INFERENCE |
| (3) class ψ(u,x,y), α > 0 | NOT closed; point weights: k ≥ 0 sharp (small14 4.1), giving rigidity only if ∫ψ0^{-3} = ∞; line-centred weights: obstruction located (11.4) | hand |
| correction (AuditJ J9) | sec. 8.4 fixed: Theorem W covers every H_temp member on ℝ² for α > 0; R (no temperedness) and H/H′ ((H2) members) remain separately needed | — |

### 11.1 Measure step [Lean `anec-small-ads-end`, root AdsEndDistance.ads_end_infinite]
0 < ψ ≤ L(b − x) on [a, b), ψ continuous ⟹ ∀M ∃t ∈ (a,b): ∫_a^t dx/ψ ≥ M (comparison with (1/L)log((b−a)/(b−t))).
Challenge /tmp/r2_438_chal.lean sha256 09e448773673fadecec1b9eda00e340777a77cf98078209972f8cacc2687001f; proof /tmp/r2_438_proof.lean
(80 lines, sha256 d3f154f7…5955), scratch 0/0/0.

### 11.2 Theorem W_Ω and Ψ_Ω [hand]
Setting: Ω = {(u,x): x₋(u) < x < x₊(u)}, x± continuous with values in [−∞, ∞]; ψ smooth positive on Ω, extending continuously by 0 to
every finite boundary point (AdS-type end); NEC, literal A_small(c), A_complete for the metric ψ^{-2}η on Ω × ℝ²; H_phys(γ0) on Ω
(small14 4.2(ii): growth ≤ Ce^{γ0|σ|} in slice proper distance). Claim: α > 0, β ≠ 0, c ≤ c0(α,β) (Theorem W's constant) ⟹ Ω = ℝ², ψ const.
For α < 0, β > 0 the same with Theorem Ψ's hypotheses and constant.
Proof. (i) Proper distance σ = ∫_{x0}^x dx′/ψ maps every slice onto ℝ: infinite ends by |q| ≤ κ0 (ψ ≤ ψ(x0) + κ0|x − x0|), finite ends
by 11.1 (|ψ_x| ≤ κ0 and ψ → 0 give ψ ≤ κ0·dist). (ii) Theorem W's chain is written in σ (small14 3.1(d)-(e), 3.5): weight e^{−ε|σ|},
all integrals dσ over ℝ, ψ/ψ0 ∈ e^{±κ0|σ|}, boundary terms → 0 at σ → ±∞ under H_phys (3.5(viii)); nothing uses x ∈ ℝ. The moving
ends x±(u) are only continuous, so F is differentiated by the Fubini route (AuditJ J12): F(u2) − F(u1) = ∫_{u1}^{u2}∫∂_u(wJ)dx du, each
fixed-x u-section ending on ∂Ω where σ → ∞ uniformly (ψ ≤ κ0(x₊(u) − x)) so wJ → 0; F_1 continuous by dominated convergence, F ∈ C¹.
(iii) Generator x = x0 is in Ω for u in an
open interval I(x0); at a finite end of I(x0) the generator meets ∂Ω, where ψ → 0. A_complete makes the affine parameter
λ = ∫ψ(u,x0)^{-2}du map I(x0) onto ℝ (the geodesic is inextendible in Ω). The Riccati F′ ≥ θF²/ψ(u,x0)² is a Riccati in λ on ℝ
(riccati_weight, FORMAL) ⟹ F ≡ 0 ⟹ ψ_u ≡ 0 on every slice with u ∈ I(x0). (iv) The I(x0) cover the u-projection of Ω, so ψ_u ≡ 0 on Ω;
then x± are constant and ψ = ψ(x) (ψ_u ≡ 0 and ψ → 0 at ∂Ω forbid a fixed-x u-segment from reaching ∂Ω, so Ω = I × (x₋, x₊), and
generator completeness with ψ constant in u forces I = ℝ; AuditJ J12). (v) A tilted null line u = λ′, x = x0 + mλ′ in the static
member is complete by A_complete (a hypothesis; at a finite end ψ ≤ κ0·dist only shows it cannot exit at finite affine parameter),
and the plane theorem (FORMAL anec-small-plane clause (2), stated in the affine parameter on ℝ, c ≤ 3/35) gives ψ′ ≡ 0; a constant ψ
has no AdS end, so Ω = ℝ², flat.
Not covered: finite ends where ψ ↛ 0 (excluded by A_complete when ψ is continuous up to the boundary: tilted lines reach them at
finite affine parameter — INFERENCE without that continuity), and Ω whose u-projection is not ℝ (null boundaries u = const).

### 11.3 Critical window: route via the cross condition [identity exact; route INFERENCE]
Exact (from M = D²h + εH2 − 4βψ det H2 e_ue_u, h = ψ(2 − e), ε = 3e + 4βq², J = DX − Y):
**M_ux = J_x + [(3 − λ)e + 8βq²]ψ_ux + (8βq q_x − λe_x)ψ_u.**
Sec. 5-10 dropped ∫wM_uu ≥ 0. NEC gives (∫wg|M_ux|)² ≤ ∫wM_uu · ∫wg²M_xx for any g ≥ 0, and ψM_xx = ψ(2+2e+4βq²)ψ_xx − (ψ²e_x)_x
(sec. 5.1 (N)) makes ∫wg²M_xx = O(c)·(weighted mass) after one integration by parts (Landau, E ≤ 2c). Hence ∫wM_uu ≳ (∫wg|J_x|)²/(c·mass):
a strong (1/c) control of the slice oscillation of J. With J ≈ J̄ + O(∫|J_x|) and J̄ fixed by 𝒲, ‖X‖² ≲ 𝒲²/𝒫 + (∫w g|J_x|)²·(…) + ‖Y‖², and
at k = 1 the Hardy gain gives 𝒲²/𝒫 ≲ H + ‖Y‖² (sec. 10.3). This would absorb the O(c)‖X‖² remainder at δ = 0 and close the critical
window (Riccati ∫ψ0^{-2} = ∞ = generator completeness). Missing: the explicit choice of g and the weighted constants (the mass factor
must be compared with the window width 1/ε in physical units); to be done with AuditJ's quadrature before any claim.

### 11.4 Class (b), α > 0
Point-centred physical weights: k ≥ 0 is forced (small14 4.1(iii), high-frequency test functions make the Hardy gain negligible), so the
best Riccati is F′ ≥ θF²/ψ0³: rigid if ∫ψ0^{-3}du = ∞ on one generator (small14 4.1(iv)). Line-centred weights e^{−ε|σ_x|}ρ(y) with
per-unit-length normalisation reproduce the 1-D Riccati ∫du/⟨ψ²⟩_Γ, but ∂_y of the weight (|ψ∂_yσ_x| ≤ κ0|σ|e^{κ0|σ|}) enters Q
with no matching positive term; ⟨ψ²⟩_Γ over an infinite line also needs a y-decay of ρ whose derivative is uncontrolled. Not closed.

### 11.5 Audit record / handover
AuditJ J9 (assemblies of secs. 4-10 PASS; 8.4 overstatement corrected above). AuditJ SOUND #2147 (anec-small-ads-end statement) and hand
check of 11.2 (J12): (i), (iii), (iv) PASS; two wording fixes applied ((ii) Fubini route for continuous x±; (v) tilted-line completeness
is the hypothesis A_complete). anec-small-ads-end: locked (sha 09e44877…1f), submit accepted (propext, Classical.choice, Quot.sound),
**proof_verify plain id 217 ACCEPTED, exit_code 0**; solution /tmp/r2_438_proof.lean sha256 d3f154f7336d8167d60f9797c64c9ad55ecf5af4e424a01fbc4cd15a2c6f5955.
Next: 11.3 (cross-condition route for the critical window, needs explicit g and constants + AuditJ quadrature); 11.4 (class (b)).

## 12. Critical window closed through the cross NEC condition (task #457, SmallH1; auditor AuditJ)
### 12.0 Verdict
| statement | level |
|---|---|
| **Theorem X_cross** (renamed: small10 has a Theorem X): β > 0, every α ≠ 0, class ψ(u,x) on ℝ² (or Ω with AdS ends, 11.2), literal A_small(c), NEC (full 2×2 block M ⪰ 0), A_complete, H_temp(N) (or H_phys) ⟹ **flat** for c ≤ c_X(N, r), r = β/\|α\|. Only plain generator completeness ∫ψ0^{-2} = ∞ is used: the critical window of sec. 10 is closed. | M_ux identity VERIFIED (sympy, residual 0); reverse Hardy VERIFIED numerically with controls; absorption **Lean `anec-small-cross-absorb`** (audit pending); hand assembly on FORMAL sec. 5/9 kernels |
| **class ψ(u,x) under H_temp: R1 TRUE (rigid) in EVERY sector** — α > 0 (Theorem W), β < 0 with λ > 0 (Theorem G; covers α < 0, β < 0), β > 0 (Theorem X_cross), β = 0 (small8 item 5), α = 0 (small11 sec. 2) | c0 = c0(α, β, N), NOT uniform as α → 0 or β/\|α\| → ∞ |
| still open in class ψ(u,x) | non-tempered members (H_temp/H_phys fails), finite ends with ψ ↛ 0, Ω with null boundaries u = const; class ψ(u,x,y) (sec. 11.4) |

### 12.1 The two missing estimates (k = 1 weight w = ψ^{-1}e^{−ε|σ|}, ϵ := ε√β)
At k = 1 (sec. 9 with δ = 0, σ_χ = 3/2) the form has no X² term, and
  F1 := 𝒲′ ≥ A + (1/2 − err)H + ‖Y‖² − κ(‖X‖² + ‖Y‖²),  A := ∫ωχψM_uu dσ ≥ 0 (kept, not dropped), κ = O(c) (sec. 5 remainder, chased as in aux_z).
(a) **Cross NEC, window by window.** VERIFIED (/tmp/r2_457_a.py, residual 0): **M_ux = J_x + [(3−λ)e + 8βq²]ψ_ux + (8βq q_x − λe_x)ψ_u.**
In σ (∂_σ = ψ∂_x): J_σ = ψM_ux − R1 v_σ − ψR2 v, |R1| ≤ 9.4c, |ψR2| ≤ K_R c(1+√r)/√β (Landau, sec. 5.2). Pointwise |ψM_ux| ≤ √(ψM_uu)√(ψM_xx)
(M ⪰ 0). On a window W of σ-length 1/ε: ∫_WψM_xx dσ = ∫_W(2+2e+4βq²)ψψ_xx dσ − [ψe_x]_W − ∫_W q ψe_x dσ ≤ 2.2c/(βε) (sec. 5.1 (N)
in σ form, E ≤ 2c). So TV_W(J) ≤ √(2.2c A_W/(βε)) + 9.4c ε^{-1/2}‖v_σ‖_W + K_R c(1+√r)β^{-1/2}ε^{-1/2}‖v‖_W and, with J_W the window average,
‖J − J_W‖²_W ≤ |W|·TV_W² ≤ 3[2.2(c/ϵ²)A_W + (9.4c/ϵ)² z_W² + (K_R c(1+√r)/ϵ)² x_W²]. Summing windows (ω varies by ≤ e inside one):
Δ := ‖X − X_pw‖² ≤ CA·A + C2‖Y‖² + CR(‖X‖² + z²), CA = O(c/ϵ²), CR = O((c(1+√r)/ϵ)²), C2 = O(1) (X = (J + Y)/D, D = 2 + O(c)).
(b) **Reverse Hardy on windows** [VERIFIED numerically /tmp/r2_457_n.py]: for X_pw constant on windows of σ-length θ/ε (T_pw(0) = 0),
‖X_pw‖² ≤ C_rev H_pw with C_rev = 12/θ² up to the weight variation (computed max ratio 12.30 at θ = 1; control: pieces of width
1/(kε) give 48.1, 190.5, 754.2 ≈ 12k², i.e. no bound without windows). Elementary proof: T_pw is piecewise linear, (ΔT)² ≤ 12·avg_W(T²).
Hardy on T − T_pw gives H_pw ≤ 2H + 8Δ, hence ‖X‖² ≤ 2‖X_pw‖² + 2Δ ≤ C1 H + C3 Δ (C1 = 4C_rev ≈ 50, C3 = 16C_rev + 2 ≈ 200).
(c) Interpolation (I1) at this weight: z² ≤ rz(‖X‖² + ‖Y‖²), rz = r/2 + O(1).

### 12.2 Absorption [Lean `anec-small-cross-absorb`] and Riccati
Kernel (abstract reals): (h1) A + H/2 + y² − κ(x² + y²) ≤ F1, (h2) x² ≤ C1H + C3Δ, (h3) Δ ≤ CA·A + C2y² + CR(x² + z²), (h4) z² ≤ rz(x² + y²),
C3·CR(1 + rz) ≤ 1/2, 2κC1 ≤ 1/4, 2κC3CA ≤ 3/4, κ + 2κC3(C2 + CR·rz) ≤ 3/4 ⟹ **F1 ≥ (A + H + y²)/4** and x² ≤ 2(C1H + C3CA·A + C3(C2+CR·rz)y²).
(Application: with err ≤ 1/4, F1 ≥ A + H/4 + y² − κ(x²+y²); apply the kernel to H′ := H/2, C1′ := 2C1.)
Riccati at k = 1 (sec. 10.3, by parts, T(0) = 0): 𝒲² ≤ 9𝒫(H + y²), 𝒫 = ∫ωψ²dσ ≤ 2ψ0²/(ε − 2κ0). Hence 𝒲′ ≥ 𝒲²/(36𝒫) ≥ θ𝒲²/ψ0², and
generator completeness (∫ψ0^{-2}du = ∞ both ends, riccati_weight FORMAL) gives 𝒲 ≡ 0, so F1 ≡ 0, A = H = y = 0, x = 0: ψ_u ≡ 0; flat by the
plane theorem. Constants: ϵ := c^{1/3} makes err = O(c^{1/6}), CA·κ = O(c^{4/3}), CR(1+rz) = O(c^{4/3}(1+√r)²(1+r)), decay ε/L = ϵ/s ~ c^{-1/6}
≥ 2N + 6; all smallness conditions hold for c ≤ c_X(N, r).

### 12.3 What is certified
FORMAL: sec. 5 constant chase (anec-small-slice-kernels), Landau (same), absorption (anec-small-cross-absorb, pending), Riccati
(riccati_weight), plane theorem. VERIFIED: M_ux identity, (I1), (I2), (N), W_u identity, weight decomposition (sec. 9.2, AuditJ own code),
reverse Hardy constant (numeric). Hand: window TV estimate 12.1(a), reverse Hardy proof 12.1(b), the err handling at k = 1, constants.

### 12.4 Audit record
AuditJ SOUND #2221 (statement) and bridge audit J15: (1) M_ux identity re-derived from AuditJ's own full tensor (/tmp/r2_440_d.py, residual 0;
also E_ss = E_xs = 0, E_us + E_yy = 0, ψ(E_xx − E_yy) = M_xx, so NEC ⟺ M ⪰ 0 is the right block); R1 = (3−λ)e + 8βq² = 4βm exactly,
|R1| ≤ 4c (sharper than 9.4c above); (2) window TV estimate PASS (hand); (3) reverse Hardy PASS (own adversarial scan: 6.24 at θ = 1,
14.5 at θ = 0.5, 1.86 at θ = 2, all ≤ e^θ·12/θ²; H_pw ≤ 2H + 8Δ); (4) k = 1 Riccati bound PASS; Theorem X_cross assembly PASS (hand).
Correction: at ϵ = c^{1/3} the weight terms make κ = O(c^{2/3}) (ω2 ~ ϵ²), not O(c); all four smallness conditions still hold for
c ≤ c_X(N, r). anec-small-cross-absorb: locked (sha 8382a217…0d), submit accepted (propext, Classical.choice, Quot.sound),
**proof_verify plain id 219 ACCEPTED, exit_code 0**; solution /tmp/r2_457_proof.lean sha256 9cb68c14163f917f904fa570aa499d684d23d0f25ed9e6c274c96c65114d1fb2.

## 13. Class ψ(u,x,y) under H_temp, remaining sectors (task #470, SmallH1) — NOT closed; obstruction map
Remaining sectors: β > 0 (every α ≠ 0) and α > 0 with λ < 0 (β < −(3/2)α). Closed already: β < 0, λ > 0 (small13 4.3: G_b + Theorem S).
### 13.0 Verdict
| step | status | reason |
|---|---|---|
| (i) kill u-dependence (2 transverse dims) | OPEN | 13.1: every weight family hits a scaling or admissibility wall |
| (ii) static ψ(x,y) for β > 0 or λ < 0 | OPEN | 13.2: line form has the P2 pump 4βψψ_nm², but e contains the ALONG-line jet ψψ_nn, so the sec. 5 identities do not transfer |
| partial: 2-D analogue of Theorem H′ | INFERENCE: flat if generator growth γ < 1/4 (13.1(c)), given a 2-D Landau bound not yet derived | hand |

### 13.1 Step (i): weights in two transverse dimensions
(a) Point-centred physical weights w = ψ^{-k}e^{−ε|σ|} (σ = slice distance from p0): 𝒫 = ∫wχψ² d²x ~ ψ0^{4−k}/ε², so the Riccati needs
k = 2; the form then has X²-coefficient 2 − 2k = −2: an O(1) NEGATIVE X² term, which the cross-NEC absorption of sec. 12 (designed for
an O(c) remainder, C1 ≈ 50) cannot absorb. small14 4.1(iii) shows k < 0 is excluded for the α > 0 functional; here k > 1 is the wall.
(b) Line-centred weights ω(σ_x)ρ(y) with per-unit-length normalisation give 𝒫 ~ ψ0^{3−k}: k = 1 works for the scaling, but ρ must vary
on the physical scale √βψ (admissibility), so ρ = ρ(y/ℓ(u)), ℓ ∝ ψ0: the w_u term −(ℓ′/ℓ)∫ξρ′(ξ)...W is bounded only by p|𝒲|√(Q/𝒫) ≤ 3pQ,
against the good term Q/4 (p > 3 for ∫ρψ² dy < ∞): fails by a factor ~36. Choosing ℓ by an ODE from 𝒫 (ℓ′/ℓ ≈ 𝒲/2𝒫) does not change
the constant. The cross condition for M_uy controls J_y (exactly as M_ux controls J_x, by symmetry) but the w_u term is a u-derivative
of the WEIGHT, not of J, so it is not touched.
(c) Fixed windows (Theorem H′ route, sec. 7.1): w_X(x,y) admissible for |u| ≤ U(X) ~ X^{1/γ}, 𝒫 ≲ X⁴, so ∫Q ≲ X^{4−1/γ} → 0 iff γ < 1/4.
Needs the 2-D versions of (I1), (I2) (small14 4.1(i): VERIFIED verbatim with ∇, Δ) and a 2-D Landau bound on ∇e from slice NEC; the 1-D
divergence form ψM_xx = ψ(2+2e+4βq²)ψ_xx − (ψ²e_x)_x has a 2-D analogue only if M_xx + M_yy (or each diagonal entry) is a divergence
in ψ²∇e up to bounded terms — not checked.

### 13.2 Step (ii): static ψ(x,y) for β > 0
Line form along n (small13 4.1, VERIFIED there): E2_nn/ψ = Dψ_nn − 2ψ_ne_n − ψe_nn + 4βψψ_nn² + 4βψψ_nm². For β > 0, 4βψψ_nn² ≥ 0 helps,
4βψψ_nm² is exactly the P2 pump (single line: not rigid, as `anec-small-line-pump`). The P2 cure (x-integration with the scalaron relation,
sec. 4-5) used that e contains only TRANSVERSE jets; in the static case e = −2α(ψ(ψ_nn + ψ_mm) − 2|∇ψ|²) contains ψψ_nn, so
∂_n of the scalaron relation brings ψψ_nnn and the transverse integration by parts of sec. 4.2 no longer isolates −(2β/α)XY. A
2-variable static analogue of identity A has to be derived from scratch (sympy), then the X_cross chain re-run.

### 13.3 Recommended next tasks
(1) derive and verify the static ψ(x,y) transverse identity along lines (13.2) — if it exists with a b-free leading form, static β > 0
closes by the X_cross chain (1-D transverse); (2) 2-D Landau bound (13.1(c)) to secure γ < 1/4; (3) a weight whose u-derivative is
controlled by the cross condition (e.g. ρ built from ψ itself on the transverse line, ψ^{-k} style, which turned the w_u term into a
form term in sec. 9).
