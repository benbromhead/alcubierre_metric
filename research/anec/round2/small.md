# small.md — rung M4, quantitative A_eff: achronal ANEC under a curvature-smallness bound (task #103, lane SMALL; auditor RefD)

Tags as decisions.md item 2. Units 8πG = 1, T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H, signature (−+++). FRW_k: H = ȧ/a, X = H² + k/a², Y = Ḣ − k/a², R = 6(Y + 2X), f = 1 − (α/3)R, F = f − 2βX, N = ρ + p of S_cl = G − T^Q.
**A_small[α,β;c]** (Lean def, predicate on g only): at every point |α||R| ≤ c and |β||λ| ≤ c for every REAL eigenvalue λ of Ric relative to g. RefD's mandatory wording (a): it bounds curvature only where Ric is R-diagonalisable (all FRW_k, plane-symmetric metrics below); for null-dust or complex-pair Ricci types it bounds nothing.

## 0. Verdict
1. **Flat FRW, every (α,β): TRUE for c ≤ 9/11 (FORMAL).** Project `anec-small-curvature`, root `MasterConjecture.small_curvature_rung`, Challenge sha256 3d5bbc73cff91555fe1d6d481aaf14ee599cd909c12c0db2a13d1d24904522ab (RefD SOUND #425), proof_submit_lemma accepted (axioms propext, Classical.choice, Quot.sound), **proof_verify plain id 79 accepted, exit_code 0** (nanoda, lean-default), solution sha256 f66adb512774ddfe9d8961d795c8b8f35f6d7fbd938fe368649ec476d84d1aec (1474 lines, import Mathlib). Clauses: (1) A_small on `frw a` ⇔ |α||6(Ḣ+2H²)|, |β||3(Ḣ+H²)|, |β||Ḣ+3H²| ≤ c; (2) on-shell flat FRW member of T_anom + A_small(c ≤ 9/11) + one complete null geodesic ⇒ ȧ ≡ 0; (3) MC[T_anom α β, A_frw ∧ A_small(c)], all α, β, c ≤ 9/11; (4) Minkowski admitted, cosh pair rejected for c < 3. RefD (b): (2)-(3) are near-vacuous like Feff's clause (3) (the admitted class with a complete null geodesic is Minkowski).
2. **FRW of every spatial curvature: ODE kernel FORMAL (clauses 5-7), bridge by hand.** New Lyapunov function (VERIFIED sympy, symbolic k, residual 0; Lean `small_kernel`): along a null geodesic with θ = H/a + ν/a² (ν = ω′/ω, ω″ = −kω in conformal time: u = aω is the conformal factor to flat space on the geodesic), σ = f′/f (affine ′),
   Z := σ + 2θ − (4β/f)θB, B = H²/3 + k/a² − Hn/3 + n²/3, A = H²/3 + 2k/a² − (2/3)Hn + n², n = ν/a:
   **Z′ = −N/(a²f) − σ² − 2θ² + (4β/f)(θ²A + σθB)**, hence Z′ ≤ −Z²/20 whenever f > 0, 4βA ≤ f, |4βB| ≤ f (Lean: 2-variable quadratic-form bound). Riccati rigidity (Feff's `riccati_weight`) then gives θ ≡ 0, R_kk ≡ 0, N ≡ 0: k = 0 static; k = +1 exactly de Sitter on its achronal geodesic (conformal height exactly π; Lean (7): a bounded ν, i.e. height < π, is impossible); k = −1 no solution with a complete null geodesic (Lean (6), ν ≡ 1 ⇒ ȧ = −1).
   Bridge to A_small (hand; RefD (c): (5)-(7) are not statements about A_small, ν enters): (i) ν defined on all of ℝ ⇒ |n| ≤ 2 sup|H| (else n′ = −k/a² − n² − nH blows up in finite affine time); (ii) k = −1: |X| ≤ M on ℝ ⇒ 1/a² ≤ 2M. With |βλ| ≤ c for λ ∈ {3(X+Y), 3X+Y} and |αR| ≤ c: |β|(H², 1/a², |Hn|, n²) ≤ O(c), so c0 = 1/9 suffices (hand constant, INFERENCE until audited). So **MC[T_anom α β, FRW_k ∧ A_small(1/9)] TRUE for k = 0, ±1** (k = 0 FORMAL; k = ±1 kernel FORMAL, bridge hand).
3. **Sharp constant near closed de Sitter (VERIFIED, math_python r2_103_c/d/e).** Vacuum (N ≡ 0) ripples about closed de Sitter a = cosh(ht)/h: the second-order coefficient of L − π (L = ∫dt/a; L < π ⇔ achronal complete violator, Feff/RefB2 enclosure) changes sign at **β* = 3/8 + (3/2)|α| (h = 1)**, i.e. (8β + 12α)h² = 3, equivalently F = f/4 at de Sitter: β* = 0.37650, 0.37950, 0.38250, 0.39000, 0.40500, 0.45000, 0.52501 at α = −0.001, −0.003, −0.005, −0.01, −0.02, −0.05, −0.1 (both parities, Richardson in ε, brentq xtol 1e-7; deviation ≤ 1e-5 for |α| ≤ 0.1). Valid while the ripple is bounded (|α|h² < 1/12; at α = −0.15 the root drifts, at −0.2 none). In A_small units (|β|λ_max = 3βh² on de Sitter): **c*_dS = 9/8 + O(|α|h²)**. Violators exist for every c > 9/8 near closed de Sitter (α < 0, β > β*); none below. Flat FRW: the vacuum witness a = cosh(3t/2)^{2/3}, α = 2/9, β = 1/2 (N ≡ 0, VERIFIED) has sup|αR| = 8/3: flat-FRW violators need c ≥ … (not optimised).
4. **General conformally flat metrics: FALSE under A_small alone, and under A_small ∧ A_gh (RefD, VERIFIED numerically by RefD, RefC #438, RefB2 #440; exact identity for U_d, #489/#494; not Lean).** For α < 0, β > (3/4)|α|, every c > 0: tube chart W_D and the pinched globally hyperbolic region U_d of g = e^{2G(F)}η, F = εf(s)e^{x/√|α|}. My independent second-order computation (VERIFIED sympy r2_103_g/h, #431): for w = εg(s)cosh(mx) + ε²w2, m² = −1/α, the second-order NEC form is c2p² + 2c1p + c0 with det = 6m²g²ch²(4βm² − 6)(ch²g′² − sh²gg″): positive semidefinite for β ≥ (3/2)|α| and log-concave g. Mechanism: a free scalaron wave (1 + α□)w1 = 0 with transverse growth on the anomaly length; curvature amplitude O(ε) but varying on √|α| (RefB2: |α∂²R/R| = 1). Target restated twice on the board (#439, #495).
5. **Plane-symmetric conformally flat metrics, every (α,β): TRUE under smallness on the line alone, no global hypothesis (kernel FORMAL: `anec-small-plane`, RefD SOUND #503, plain 88 accepted; bridge VERIFIED sympy r2_103_i, hand).** g = ψ⁻²(−2ds dn + dx² + dy²), ψ = ψ(s,n), Γ: n, x, y const, K = ψ²∂_s affine. Exact (residual 0): θ = −K ln ψ, κ = R_KK = −2(θ′+θ²), f″ = (f − 2βτ)κ − T, τ′ = κρ − θ(τ + 2π), ρ′ = π, θρ = −τ/2, with τ = tr_screen P = λ⊥ − R/6, π = P(K,N) = (λ⊥ − R/3)/2, ρ = ∂_n ln ψ, T = S_cl(K,K) ≥ 0, λ⊥ the transverse Ricci eigenvalue. Compensator B = τ + θρ = τ/2, A = 2τ + π + 2θρ = (3/2)λ⊥ − R/3: (θB)′ = −κτ/2 − θ²A, so Z = σ + 2θ − (4β/f)θB obeys Z′ ≤ −Z²/20 when 4βA ≤ f, |4βB| ≤ f. Under A_small(c) with R-diagonalisable Ric (|βR| ≤ 4c): **c0 = 3/35**. Then θ ≡ 0, R_KK ≡ 0, anec = 0. Contains flat FRW (ψ = 1/a(η)). RefD's witnesses depend on x: the general identity (VERIFIED, r2_103_i) has exactly one extra term, (4β/f)(ψ⁸/2)div⊥(ψ⁻⁶∇⊥θ²), a transverse divergence: this is where tubes/pinched regions violate.
6. **(ii′) MC[T_anom α β, A_small(c0) ∧ A_complete] (all null geodesics of the chart complete): OPEN non-perturbatively; TRUE at second order about Minkowski (hand + VERIFIED sympy; 1-D Lean step).** For w = εw1 + ε²w2 bounded on ℝ⁴: first-order NEC ⇒ w1 + α□w1 = const (bounded null-convex functions are constant); second order integrated over each null line: ∫E2_kk ds = 2(βΔ⊥V − 3V) with V = ∫(∂_s w1)² ds (VERIFIED for w1 = g(s)h(x,y): 2∫g′²·(4αhΔh + 2βhΔh + 2β|∇h|² + h²) with αΔh = −h); NEC ⇒ βΔ⊥V ≥ 3V, V ≥ 0 bounded ⇒ V ≡ 0 (Liouville: for either sign of β, V is sub- or superharmonic on ℝ², hence constant, hence 0), so A2 = −2∫w1_s² = 0. Lean: clause (3) of `anec-small-plane` (1-D transverse dependence). The 2-D Liouville step and the exact (non-perturbative) case are not formal.

| class | A | verdict | level |
|---|---|---|---|
| flat FRW, all (α,β) | A_small(c ≤ 9/11) | TRUE (static) | FORMAL, plain 79 |
| FRW k = ±1, all (α,β) | A_small(1/9) | TRUE (k=+1: de Sitter, anec 0; k=−1: none) | kernel FORMAL (clauses 5-7), bridge hand |
| closed FRW near de Sitter, α<0 | A_small(c), c > 9/8 | FALSE (vacuum ripples, L<π) | VERIFIED numerics (+RefB2 enclosure at one point) |
| plane-symmetric conformally flat (lines normal to the planes) | A_small(3/35), on the line only | TRUE (anec = 0) | kernel FORMAL (`anec-small-plane`), bridge sympy+hand |
| conformally flat, α<0, β>(3/4)\|α\| | A_small(c) ∧ A_gh, any c>0 | FALSE (RefD W_D/W_GH) | exact identity + numerics, 3 parties; not Lean |
| conformally flat | A_small ∧ A_complete | OPEN; TRUE at 2nd order (Liouville) | hand + sympy; 1-D step FORMAL |

## 1. Lean records
- `anec-small-curvature` (Appendix A): root `MasterConjecture.small_curvature_rung`; plain 79 accepted exit 0. Source: prelude + defs of Appendix A + lines 255-866 of `anec-effective-coupling` Main.lean (FRW tensor reduction, `Nfun_nonneg_of_mem`, `frw_null_geodesic`, `riccati_weight`) + new: `small_kernel` (Lyapunov Z, Z′ ≤ −Z²/20 via the quadratic-form bound (σ + (2−e)θ)² ≤ 10(σ² + θ²), eσθ ≤ (σ²+θ²)/2 for |e| ≤ 1), `frwK_kernel` (change of variables to κ, X, p = aH, s = a², T = N/a²), `open_kernel`, `closed_kernel` (first integral a²/(1+ν²) ⇒ a bounded ⇒ ν + t/K antitone ⇒ ν unbounded), `A_small_frw_iff` (eigenvectors (1,0,0,0), (0,1,0,0)), `frw_static_of_small` (|βH²| ≤ 2c/3, f ≥ 1 − c/3 ≥ 8/11), clauses 3, 4a, 4b. lean_check 0 errors, 0 sorry, `#print axioms` → [propext, Classical.choice, Quot.sound]. First four submits died at the axiom audit with rc=-15 (shared-memory saturation, fixed by Main #453), 5th accepted.
- `anec-small-plane` (Appendix B): root `SmallCurvaturePlane.small_curvature_plane`, Challenge sha256 e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5 (RefD SOUND #503), proof_submit_lemma accepted (axioms propext, Classical.choice, Quot.sound), **proof_verify plain id 88 accepted, exit_code 0** (nanoda, lean-default), solution sha256 e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e (333 lines, import Mathlib). Clauses: (1) compensator kernel, (2) plane-symmetric system, (3) 1-D Liouville step. RefD's wording: (a) ODE-level, bridge (θρ = −τ/2, identification of τ, ρ, π, c0 = 3/35) hand + sympy; (b) only null geodesics normal to the symmetry planes; (c) (3) needs V bounded on all of ℝ (whole family of parallel lines), 1-D transverse dependence only; (d) "smallness on the line alone" holds only through (a).

## 2. Scripts (math_python, /tmp/r2_103_<x>.py, deleted at the end)
a: Z identity, symbolic k (residual 0). b: FRW_k tensor calculus from the Challenge definitions: Ric eigenvalues 3(X+Y), 3X+Y; S_cl isotropic; ρ+p = NK = N; S_cl,kk = N/a²; R_kk = −2Y/a² (all residual 0). c, d, e: closed de Sitter ripple threshold (§0.3). f: closed dS satisfies clause 5 (AK = 2, BK = 1, NK = 0); flat vacuum witness; cosh pair A_small values (|αR| = 3 at t=0, β λ_t = 3). g, h: second-order scalaron NEC form (§0.4). i: general conformally flat Z identity with the transverse divergence; plane-symmetric system and θρ = −τ/2; c_q = τ + P_KN + (9/2)|∇⊥q|² (all residual 0).

## 3. HANDOVER (decision 6; task released `open`)
State: (i) done (FORMAL flat, kernel FORMAL k=±1). (ii) refuted by RefD (A_gh insufficient). (ii′) MC[T_anom, A_small(c0) ∧ A_complete] OPEN non-perturbatively.
Remaining goals: (1) Lean bridge for k = ±1 (needs Master2's hemisphere/horospheric charts, `anec-m2-iff`, `anec-m2-wec`) and the two lemmas of §0.2 (i), (ii); (2) (ii′): either a proof or a violator. 
Strategies: (a) transverse averaging of the general identity of §0.5 over discs D_R of the parallel-line family: ⟨Z⟩′ ≤ −⟨Z⟩²/20 + ⟨(4β/f)ψ⁸div⊥(ψ⁻⁶∇θ²)/2⟩ (Jensen goes the right way); obstruction: 1/f is not constant, leaving ∇θ²·∇f/f², which needs a gradient bound on R (not in A_small; RefB2's remark: W_D varies on √|α|, a criterion bounding |α||∇∇R|/|R| would be natural). (b) the compensator needs B = τ + θ ∂_n ln ψ in general: the term θ²∂_n ln ψ is gauge (not curvature) off plane symmetry; bound it via completeness of the transverse null congruence (analogue of §0.2 (i)). (c) violator search: profiles with bounded first-order data are excluded at second order (Liouville), so a violator must be non-perturbative (amplitude O(1) in anomaly units somewhere) or have V unbounded with w bounded; check RO3's family F (reduced3.md) and RefD's U_d made complete by a non-NEC-violating continuation.
Dead ends: A_gh as global hypothesis (RefD U_d); smallness without symmetry (W_D).

MC[T_anom, A_small(c)]: TRUE for c ≤ c0 = 9/11 on flat FRW (FORMAL), c0 = 1/9 on FRW_k (kernel FORMAL, bridge hand), c0 = 3/35 on plane-symmetric conformally flat lines (kernel FORMAL, bridge sympy+hand); FALSE for c > c1 = 9/8 near closed de Sitter (numerical) and for every c > 0 on non-symmetric conformally flat tubes/globally hyperbolic regions when α<0, β>(3/4)|α| (RefD W_D, W_GH; exact identity + numerics); OPEN under A_small ∧ A_complete (TRUE at second order).

## Appendix A. Challenge text after the Master prelude (slug `anec-small-curvature`, root `MasterConjecture.small_curvature_rung`)
Lines 1-222 are byte-identical to lines 1-222 of the locked Challenge of `anec-effective-coupling` (= the Master prelude: namespace `MasterConjecture`, definitions up to `T_anom`). sha256 of the whole Challenge: 3d5bbc73cff91555fe1d6d481aaf14ee599cd909c12c0db2a13d1d24904522ab. `lean_check` (rel_path `src/Scratch_r2_anec-small-curvature.lean`): 0 errors, 1 warning (`sorry`), 10.5 s.
```lean
/-! ### Rung M4 (quantitative `A_eff`): small curvature in anomaly units -/

/-- Admissibility criterion "the metric is a spatially flat FRW metric of the chart". -/
def A_frw : Admissibility := fun g _ =>
  ∃ a : ℝ → ℝ, ContDiff ℝ ∞ a ∧ (∀ t, 0 < a t) ∧ g = frw a

/-- `lam` is a real eigenvalue of the Ricci tensor relative to the metric at `x`:
`R_ab v^b = lam g_ab v^b` for some non-zero vector `v`. -/
def IsRicEigen (g : Metric) (x : Pt) (lam : ℝ) : Prop :=
  ∃ v : Fin 4 → ℝ, v ≠ 0 ∧ ∀ i : Fin 4, ∑ j, Ric g x i j * v j = lam * ∑ j, g x i j * v j

/-- **Small curvature in anomaly units, `A_small[α, β; c]`**: at every point of the chart
`|α| |R| ≤ c`, and `|β| |lam| ≤ c` for every real eigenvalue `lam` of the Ricci tensor relative to
the metric. The predicate is covariant and does not depend on the stress tensor. On flat FRW it is
characterised by clause (1) of the theorem below. -/
def A_small (α β c : ℝ) : Admissibility := fun g _ =>
  ∀ x : Pt, |α| * |scal g x| ≤ c ∧ ∀ lam : ℝ, IsRicEigen g x lam → |β| * |lam| ≤ c

/-- Hubble rate `H = ȧ/a` of a scale factor `a(t)` (cosmic time). -/
def hub (a : ℝ → ℝ) (t : ℝ) : ℝ := deriv a t / a t

/-! FRW with spatial curvature `k` (`k = 0, 1, -1`: flat, closed, open), as functions of cosmic
time: `a` scale factor, `H = ȧ/a`, `H1, H2, H3` the first three derivatives of `H`;
`X = H² + k/a²`, `Y = Ḣ - k/a²`, `R = 6 (Y + 2X)`. -/

/-- `f = 1 - (α/3) R = 1 - 2α (Ḣ + 2H² + k/a²)` on FRW with spatial curvature `k`. -/
def fK (α k : ℝ) (a H H1 : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * α * (H1 t + 2 * H t ^ 2 + k / a t ^ 2)

/-- `N = ρ + p` of the classical part `G - T^Q[α, β]` on FRW with spatial curvature `k`:
`N = -2 Y F + 2α (Ÿ + 3HẎ + 4Y(Ḣ - H²))`, `F = f - 2βX`, `Ẏ = Ḧ + 2kH/a²`,
`Ÿ = H⃛ + 2k(Ḣ - 2H²)/a²`. For `k = 0` it is
`-2Ḣ + 4βH²Ḣ + α(12Ḣ² + 6HḦ + 2H⃛)`. -/
def NK (α β k : ℝ) (a H H1 H2 H3 : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * (H1 t - k / a t ^ 2) * (fK α k a H H1 t - 2 * β * (H t ^ 2 + k / a t ^ 2))
    + 2 * α * (H3 t + 2 * k * (H1 t - 2 * H t ^ 2) / a t ^ 2
      + 3 * H t * (H2 t + 2 * k * H t / a t ^ 2)
      + 4 * (H1 t - k / a t ^ 2) * (H1 t - H t ^ 2))

/-- With `n = ν/a`, where `ν = ω'(η)/ω(η)` for a positive solution `ω` of `ω'' = -kω` in conformal
time `η` (so `u = aω` is the conformal factor to a flat metric along a null geodesic and
`θ = H/a + ν/a²` its logarithmic affine derivative):
`A = 2X - (8/3) aHθ + a²θ² = H²/3 + 2k/a² - (2/3)Hn + n²`. -/
def AK (k : ℝ) (a H ν : ℝ → ℝ) (t : ℝ) : ℝ :=
  H t ^ 2 / 3 + 2 * k / a t ^ 2 - 2 / 3 * H t * (ν t / a t) + (ν t / a t) ^ 2

/-- `B = X - aHθ + a²θ²/3 = H²/3 + k/a² - (1/3)Hn + n²/3`, `n = ν/a`. -/
def BK (k : ℝ) (a H ν : ℝ → ℝ) (t : ℝ) : ℝ :=
  H t ^ 2 / 3 + k / a t ^ 2 - 1 / 3 * H t * (ν t / a t) + (ν t / a t) ^ 2 / 3

/-- **Rung M4 of the Master Conjecture, quantitative form: small curvature in anomaly units.**
(1) On a flat FRW metric, `A_small[α, β; c]` holds iff at all times `|α| |R| ≤ c`,
`|β| |3(Ḣ + H²)| ≤ c` and `|β| |Ḣ + 3H²| ≤ c` (`R = 6(Ḣ + 2H²)`; the two Ricci eigenvalues).
(2) Rigidity, every `α` and `β`, `c ≤ 9/11`: a flat FRW metric that carries a member of
`T_anom α β` solving the Einstein equation, satisfies `A_small[α, β; c]` and has a complete null
geodesic is static (`ȧ ≡ 0`: Minkowski space).
(3) Hence `MC[T_anom α β, A_frw ∧ A_small[α, β; c]]` is true for every `α`, `β` and `c ≤ 9/11`.
(4) `A_frw ∧ A_small[α, β; c]` admits Minkowski space for every `c ≥ 0`; `A_small[α, 2α; c]`
rejects the cosh bounce of rung M2 for every `α > 0` and `c < 3`.
(5) Kernel for every spatial curvature `k` (ODE level, cosmic time). Let `a > 0`, `H = ȧ/a` with
derivatives `H1, H2, H3`, and let `ν` solve `ν̇ = -(k + ν²)/a` on the whole line. If `N ≥ 0`
(null energy condition for the classical part), `f > 0`, `4βA ≤ f`, `|4βB| ≤ f` at all times, and
`∫ a dt` (the affine parameter of null geodesics) is onto `ℝ`, then at all times `H = -ν/a`,
`Ḣ = k/a²` (i.e. `R_kk = 0`) and `N = 0`.
(6) Open FRW (`k = -1`, `ν ≡ 1`): the hypotheses of (5) are never satisfied.
(7) Closed FRW (`k = 1`): the hypotheses of (5) are never satisfied with a bounded `ν`
(bounded `ν` exists iff the conformal height `∫ dt/a` is `< π`). -/
theorem small_curvature_rung :
    -- (1) A_small on flat FRW
    (∀ (α β c : ℝ) (a : ℝ → ℝ) (S : Stress), ContDiff ℝ ∞ a → (∀ t, 0 < a t) →
      (A_small α β c (frw a) S ↔ ∀ t,
        |α| * |6 * (deriv (hub a) t + 2 * hub a t ^ 2)| ≤ c ∧
        |β| * |3 * (deriv (hub a) t + hub a t ^ 2)| ≤ c ∧
        |β| * |deriv (hub a) t + 3 * hub a t ^ 2| ≤ c)) ∧
    -- (2) rigidity on flat FRW, all signs
    (∀ (α β c : ℝ) (a : ℝ → ℝ) (S : Stress) (Γ : ℝ → Pt), c ≤ 9 / 11 → ContDiff ℝ ∞ a →
      (∀ t, 0 < a t) → S ∈ T_anom α β (frw a) → FieldEq (frw a) S →
      A_small α β c (frw a) S → IsCompleteGeodesic (frw a) Γ → IsNull (frw a) Γ →
      ∀ t, deriv a t = 0) ∧
    -- (3) the rung on flat FRW charts
    (∀ α β c : ℝ, c ≤ 9 / 11 →
      MC (T_anom α β) (fun g S => A_frw g S ∧ A_small α β c g S)) ∧
    -- (4) Minkowski space is admitted; the cosh bounce is rejected
    (∀ (α β c : ℝ) (S : Stress), 0 ≤ c →
      A_frw (frw (fun _ => 1)) S ∧ A_small α β c (frw (fun _ => 1)) S) ∧
    (∀ (α c : ℝ) (S : Stress), 0 < α → c < 3 → ¬ A_small α (2 * α) c (frw (aC α)) S) ∧
    -- (5) kernel for every spatial curvature
    (∀ (α β k : ℝ) (a H H1 H2 H3 ν : ℝ → ℝ), Continuous a → (∀ t, 0 < a t) →
      (∀ t, HasDerivAt a (H t * a t) t) → (∀ t, HasDerivAt H (H1 t) t) →
      (∀ t, HasDerivAt H1 (H2 t) t) → (∀ t, HasDerivAt H2 (H3 t) t) →
      (∀ t, HasDerivAt ν (-(k + ν t ^ 2) / a t) t) →
      (∀ t, 0 ≤ NK α β k a H H1 H2 H3 t) → (∀ t, 0 < fK α k a H H1 t) →
      (∀ t, 4 * β * AK k a H ν t ≤ fK α k a H H1 t) →
      (∀ t, |4 * β * BK k a H ν t| ≤ fK α k a H H1 t) →
      (∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) →
      ∀ t, H t = -(ν t) / a t ∧ H1 t = k / a t ^ 2 ∧ NK α β k a H H1 H2 H3 t = 0) ∧
    -- (6) open FRW
    (∀ (α β : ℝ) (a H H1 H2 H3 : ℝ → ℝ), Continuous a → (∀ t, 0 < a t) →
      (∀ t, HasDerivAt a (H t * a t) t) → (∀ t, HasDerivAt H (H1 t) t) →
      (∀ t, HasDerivAt H1 (H2 t) t) → (∀ t, HasDerivAt H2 (H3 t) t) →
      (∀ t, 0 ≤ NK α β (-1) a H H1 H2 H3 t) → (∀ t, 0 < fK α (-1) a H H1 t) →
      (∀ t, 4 * β * AK (-1) a H (fun _ => 1) t ≤ fK α (-1) a H H1 t) →
      (∀ t, |4 * β * BK (-1) a H (fun _ => 1) t| ≤ fK α (-1) a H H1 t) →
      ¬ ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) ∧
    -- (7) closed FRW below conformal height π
    (∀ (α β C : ℝ) (a H H1 H2 H3 ν : ℝ → ℝ), Continuous a → (∀ t, 0 < a t) →
      (∀ t, HasDerivAt a (H t * a t) t) → (∀ t, HasDerivAt H (H1 t) t) →
      (∀ t, HasDerivAt H1 (H2 t) t) → (∀ t, HasDerivAt H2 (H3 t) t) →
      (∀ t, HasDerivAt ν (-(1 + ν t ^ 2) / a t) t) → (∀ t, |ν t| ≤ C) →
      (∀ t, 0 ≤ NK α β 1 a H H1 H2 H3 t) → (∀ t, 0 < fK α 1 a H H1 t) →
      (∀ t, 4 * β * AK 1 a H ν t ≤ fK α 1 a H H1 t) →
      (∀ t, |4 * β * BK 1 a H ν t| ≤ fK α 1 a H H1 t) →
      ¬ ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) := by
  sorry

end MasterConjecture
```

## Appendix B. Exact Challenge.lean of `anec-small-plane` (sha256 e67b96a5…36f5)
```lean
import Mathlib

open Real MeasureTheory

noncomputable section
namespace SmallCurvaturePlane

/-- **Small-curvature rigidity along a null geodesic: compensator kernel, plane-symmetric
conformally flat metrics, and the transverse Liouville step.**
Notation along an affinely parametrised null geodesic with tangent `K` of a conformally flat metric
`g = ψ⁻² η`: `θ = K(ln u)`, `u = 1/ψ` (half the expansion of the parallel null lines), `κ = R_KK`,
`f = 1 - (α/3) R`, `τ` the trace of the Schouten tensor on the screen `K^⊥ / K`, `T = S_cl(K, K)`
the null-null component of the classical part `G - T^Q[α, β]`.
(1) Compensator kernel (weight `a`: `a⁻¹ d/dt` is the affine derivative). If
`θ' = -θ² - κ/2`, `f'' = (f - 2βτ) κ - T`, and there are functions `A, B` with
`(θ B)' = -κ τ / 2 - θ² A` (a compensator for the term `-2βτκ`), and `T ≥ 0`, `f > 0`,
`4βA ≤ f`, `|4βB| ≤ f`, and the affine parameter is onto `ℝ`, then `θ = 0`, `f' = 0`, `T = 0`,
`κ = 0` everywhere on the geodesic.
(2) Plane-symmetric case, affine parameter `l ∈ ℝ` (`ρ = ∂_{n'} ln ψ`, `pk = P(K, N)` with `N` the
second null direction of the symmetric 2-plane; `pk` = π): if `θ' = -θ² - κ/2`, `f'' = (f - 2βτ) κ - T`,
`τ' = κρ - θ(τ + 2pk)`, `ρ' = pk`, `T ≥ 0`, `f > 0`, `4β(2τ + pk + 2θρ) ≤ f` and
`|4β(τ + θρ)| ≤ f`, then `θ = 0`, `f' = 0`, `T = 0`, `κ = 0` on the whole line.
(3) Liouville step: a twice differentiable `V ≥ 0` on `ℝ` that is bounded above and satisfies
`β V'' ≥ 3 V` with `β ≠ 0` vanishes identically. -/
theorem small_curvature_plane :
    -- (1) compensator kernel
    (∀ (β : ℝ) (a θ f f1 τ κ T A B : ℝ → ℝ), Continuous a → (∀ t, 0 < a t) →
      (∀ t, HasDerivAt θ (a t * (-(θ t) ^ 2 - κ t / 2)) t) →
      (∀ t, HasDerivAt f (a t * f1 t) t) →
      (∀ t, HasDerivAt f1 (a t * ((f t - 2 * β * τ t) * κ t - T t)) t) →
      (∀ t, HasDerivAt (fun t => θ t * B t) (a t * (-(κ t) * τ t / 2 - θ t ^ 2 * A t)) t) →
      (∀ t, 0 ≤ T t) → (∀ t, 0 < f t) →
      (∀ t, 4 * β * A t ≤ f t) → (∀ t, |4 * β * B t| ≤ f t) →
      (∀ M : ℝ, ∃ t, (∫ u in (0:ℝ)..t, a u) = M) →
      ∀ t, θ t = 0 ∧ f1 t = 0 ∧ T t = 0 ∧ κ t = 0) ∧
    -- (2) plane-symmetric conformally flat metrics, null lines normal to the planes
    (∀ (β : ℝ) (θ f f1 τ ρ pk κ T : ℝ → ℝ),
      (∀ l, HasDerivAt θ (-(θ l) ^ 2 - κ l / 2) l) → (∀ l, HasDerivAt f (f1 l) l) →
      (∀ l, HasDerivAt f1 ((f l - 2 * β * τ l) * κ l - T l) l) →
      (∀ l, HasDerivAt τ (κ l * ρ l - θ l * (τ l + 2 * pk l)) l) →
      (∀ l, HasDerivAt ρ (pk l) l) →
      (∀ l, 0 ≤ T l) → (∀ l, 0 < f l) →
      (∀ l, 4 * β * (2 * τ l + pk l + 2 * θ l * ρ l) ≤ f l) →
      (∀ l, |4 * β * (τ l + θ l * ρ l)| ≤ f l) →
      ∀ l, θ l = 0 ∧ f1 l = 0 ∧ T l = 0 ∧ κ l = 0) ∧
    -- (3) Liouville step of the second-order argument on a full null plane
    (∀ (β C : ℝ) (V V1 V2 : ℝ → ℝ), β ≠ 0 →
      (∀ x, HasDerivAt V (V1 x) x) → (∀ x, HasDerivAt V1 (V2 x) x) →
      (∀ x, 0 ≤ V x) → (∀ x, V x ≤ C) → (∀ x, 3 * V x ≤ β * V2 x) →
      ∀ x, V x = 0) := by
  sorry

end SmallCurvaturePlane
```
