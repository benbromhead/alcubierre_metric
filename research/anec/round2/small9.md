# small9.md — Lean kernel for Theorem Q (plane-symmetric: literal A_small ∧ completeness ⟹ |β||N| ≤ c) and its corollary (task #305, SmallC; math by SmallD, small7.md D10; auditor AuditH)

Tags as decisions.md item 2. g = ψ(s,u)⁻²η, η = −2ds du + dx² + dy², p := ψ_s, q := ψ_u, N := η(dψ,dψ) = −2pq,
λ⊥ := −2ψψ_su + 6pq (double real Ricci eigenvalue), the other pair 2λ⊥ + 3N ± 2ψ√(ψ_ssψ_uu) (small7 D7; VERIFIED there).

## 0. Verdict
**Kernel FORMAL.** Project `anec-small-planeq`, root `PlaneQ.plane_q`, Challenge sha256
2019092489c324177df4b74c9365db468a77403cf223e3c6d881dde83bab61fe (69 lines; AuditH SOUND, reply to #1523),
proof_submit_lemma accepted (axioms propext, Classical.choice, Quot.sound), **proof_verify plain id 158 accepted,
exit_code 0** (nanoda, lean-default), solution sha256 eefb04754d0e33c5a45506977795ea542b97d77f9d77f2b5c035c60b9eb20341
(551 lines, import Mathlib; copy /tmp/r2_305/main.lean). Paranoid / final-source re-check: AuditH, pending.
With the hand glue of §3: **MC[T_anom α β, A_small(3/20) ∧ A_complete] on plane-symmetric conformally flat members is
TRUE and rigid for every (α, β ≠ 0)**; the general (non-symmetric) literal rung is unchanged: OPEN.

## 1. What the Lean theorem says
All functions are values along ONE complete null geodesic in its affine parameter l ∈ ℝ (d/dl = ψ²∂ along the line):
ψ; q, r = first, second chart derivative of ψ along the line; p = chart derivative in the other null direction, so
p_l = ψ²ψ_su = ψ(6pq − λ⊥)/2; w = second chart derivative in the other null direction; `NQ p q = −2pq`.
`QLine β c ψ q r p lam w` := ψ > 0; ψ_l = ψ²q; q_l = ψ²r; p_l = ψ(6pq − lam)/2; r continuous; |β||lam| ≤ c;
(w r ≥ 0 ⟹ |β||2lam + 3N ± 2ψ√(w r)| ≤ c) — the β-clause of literal A_small on the geodesic.
1. **(1) Theorem Q on one geodesic:** QLine ⟹ ∀ l, r(l) > 0 → |β||N(l)| ≤ c.
2. **(2) Two geodesics through a point** (one per null family; matched at l = 0 by q₂ = p₁, p₂ = q₁, r₂ = w₁):
   |β||N| ≤ c at that point. (The either/or step: a complex pair has r > 0 or w > 0.) No NEC, no sign of β in (1), (2).
3. **(3) Corollary kernel, c ≤ 3/20:** f_l = f1, f1_l = (f + 2βN)·2ψ³r − T, T ≥ 0, f ≥ 1 − c/3, |β||lam| ≤ c,
   |β||N| ≤ c on a complete geodesic ⟹ q ≡ 0 ∧ r ≡ 0 (ψ constant on it, R_kk = 0).
4. **(4)** Minkowski (ψ ≡ 1) satisfies QLine for every β, c ≥ 0.

## 2. Proof as formalised (differences from the hand proof of D10)
- (1): where |β||N| > c the pair is complex (`QLine.complex`: average of the two pair bounds + |β||lam| ≤ c), so r ≠ 0.
  Case q(l₀) > 0 (`q_core`): let l* be the first l ≥ l₀ with |β||N| ≤ c (compactness of a closed subset of [l₀, l₁]).
  On [l₀, l*): r > 0 (IVT, r continuous, r ≠ 0), q ≥ q(l₀) > 0 (monotone), and
  **(N²)_l = 4ψq²(6p²q − p·lam) + 8ψ²p²qr ≥ 0** because |lam| ≤ |N| = 2|p|q; so N(l*)² ≥ N(l₀)², contradiction. Hence the
  bound persists on [l₀, ∞), q ≥ q(l₀) there, (1/ψ + q(l₀)(l − l₀))_l = q(l₀) − q ≤ 0, and at
  L = l₀ + 2/(ψ(l₀)q(l₀)): 1/ψ(L) ≤ −1/ψ(l₀) < 0. Case q(l₀) < 0: reflection l ↦ −l (`QLine.reflect`). q(l₀) = 0: N = 0.
  Simpler than D10: monotonicity of N² only (no logarithmic derivative, no division by N, no ν, no c < 3/8), and the
  blow-up is in the affine parameter (no chart integral ∫ψ⁻²).
- (3): `comp_kernel_q` = `comp_kernel` of `anec-small-plane` with the sharper form |4βB| ≤ (6/19)f,
  4βA ≤ 4(4βB) + (6/19)f (here τ = −N, B = −N/2, A = −λ⊥/2 − 2N; e := 4βB/f, |e| ≤ 6/19):
  σ² + 2θ² − e_Aθ² − eσθ ≥ (σ² + θ²)/3 (linear in e; endpoints by completing squares with 9/38) and
  Z² ≤ 7(σ² + θ²), so **Z_l ≤ −Z²/21**, Z = σ_f + (2 − e)θ; `riccati_weight` verbatim. The compensator identity
  (θN)_l = −κN − θ²(λ⊥ + 4N) is derived in Lean from the jet relations (θ = −ψq, κ = 2ψ³r).

## 3. LEVELS: what stays by hand / computer algebra
- NOT Lean (sympy; SmallD d.py, c.py; AuditH re-derivation #1385/#1465): λ⊥ formula and ψ_su = (6pq − λ⊥)/(2ψ); the pair
  eigenvalues 2λ⊥ + 3N ± 2ψ√(ψ_ssψ_uu) of g⁻¹Ric; τ = −N; R = 6λ⊥ + 6N; S_cl(k,k) = (f − 2βτ)κ − f″ (Small2, ×3).
  One-line derivation of the first two from the VERIFIED formula ψ²Ric = 2ψ Hess_η ψ + η(ψ□ψ − 3N) (small5 script A).
- NOT Lean (hand glue): (a) a null geodesic of g with s = const (u = const) is an η-line with dλ = ψ⁻²du; A_complete
  gives the two QLines through every point of the chart image; (b) literal A_small ⟹ `perp`, `pair` (IsRicEigen of the
  three eigenvalue families; a real double eigenvalue at ψ_ssψ_uu = 0 has an eigenvector); (c) from (2): |β||N| ≤ c
  everywhere ⟹ hypotheses of (3) on every complete line of both families (f ≥ 1 − c/3 from |α||R| ≤ c) ⟹ ψ_s ≡ ψ_u ≡ 0
  ⟹ flat; anec = 0. (d) Lines of the two families are the only null geodesics needed (plane symmetry: ψ = ψ(s,u)).
- So: MC[T_anom α β, A_small(3/20) ∧ A_complete] on plane-symmetric conformally flat members, every (α, β ≠ 0): TRUE,
  rigid; kernel FORMAL (plain 158); reduction sympy; glue hand (AuditH SOUND #1465 for the hand proof).

## 4. Lean record
Draft d-c9e970b1; AuditH SOUND for the exact text (own lean_check 0 errors + 1 intended sorry; my proof re-run 0 errors,
0 sorry; faithfulness and truth of (1)-(3) re-derived by hand; not vacuous); locked; submit accepted; plain 158
accepted exit 0. Layout of Main: `NQ`, `QLine`, `riccati_weight` (verbatim from `anec-small-plane`), `comp_kernel_q`,
`babs`, `QLine.complex`, `QLine.reflect`, `q_core`, `q_bound`, root `plane_q`.
