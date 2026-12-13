# small2.md — candidate true rung MC[T_anom, A_small ∧ A_complete] (task #111, Small2; auditor RefD)

Tags as decisions.md item 2. Units 8πG = 1, signature (−+++), T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H, S_cl := G − T^Q.
Conformal frame: g = ψ⁻²η, η = −2 ds du + dx² + dy²; on a null hyperplane N = {u = u₀} the generators
(x, y fixed) have affine tangent k = ψ²∂_s, κ := R_kk, f := 1 − (α/3)R, ′ := ψ²∂_s, τ := screen trace of the
Schouten tensor (= R/6 + 2P(k, ∂_u)), F := f − 2βτ.

## 0. Verdict
1. **A_complete made precise (FORMAL-checked definition).** In the Master prelude (namespace `MasterConjecture`):
   `def A_complete : Admissibility := fun g _ => ∀ (p : Pt) (v : Fin 4 → ℝ), v ≠ 0 → ∑ i, ∑ j, g p i j * v i * v j = 0 → ∃ Γ : ℝ → Pt, IsCompleteGeodesic g Γ ∧ Γ 0 = p ∧ vel Γ 0 = v`
   (every null initial datum extends to an affinely complete geodesic). lean_check after lines 1-241 of the locked
   `anec-master-conjecture` Challenge: 0 errors, together with a proved `example`: Minkowski satisfies `A_complete`
   (straight lines; all Christoffels vanish). Chart reading (Feff3 #598): hemisphere charts of ℝ×S³ are NOT A_complete.
2. **Exact identity, every α, β, every conformally flat ψ (VERIFIED, sympy /tmp/r2_111_a.py (deleted after use), built from the Challenge
   definitions Gam/Riem/Ric/scal/hess/H1/H3 for generic ψ(s,u,x,y), jet residual exactly 0; RefD re-derived by hand #591):**
   **S_cl(k,k) = (f − 2βτ) κ − f″ + 4β ψ⁴ (ψ_sx² + ψ_sy²),  κ = 2ψ³ψ_ss.**
   Equivalently (ϑ := −ψ_s): S_cl(k,k)/ψ³ = −2Fϑ_s − (2ψ_s f_s + ψ f_ss) + 4βψ|∇⊥ϑ|². The only transverse coupling is the
   β-gradient term; the only scalaron coupling is f″.
3. **α = 0 (every β): TRUE, non-perturbatively (kernel FORMAL).** Project `anec-small-complete`, root
   `SmallComplete.small_complete_alpha_zero`, Challenge sha256 e78bdd4fcbe30a1b4948bb428216d9d03b9548dec5cbb0e3241297a061e66fd1
   (RefD SOUND #591), proof_submit_lemma accepted (axioms propext, Classical.choice, Quot.sound), **proof_verify plain
   id 113 accepted, exit_code 0** (nanoda, lean-default), solution sha256 bfdb10d08e7e906f50f6ce113e5326e4ad4cbb6c4c909c80326fa9782cc3707c
   (477 lines, import Mathlib; copy /tmp/r2_111_main.lean). Clauses:
   (1) Riccati–Hamilton–Jacobi rigidity: bounded, jointly continuous χ(s,x,y) on ℝ×ℝ² with χ_s ≤ −cχ² + C|∇ₓχ|²
   (c > 0, C ≥ 0) vanishes. Proof: penalised maximum Φ = χ − a/(1 + (ca/2)(s−s₁)) − ε|x−x₁|² on a compact box;
   transverse first-order conditions, LEFT one-sided s-derivative ≥ 0 at the maximiser, Riccati comparison; χ ↦ −χ(−s,·)
   preserves the inequality.
   (2) α = 0: on a full null hyperplane with m ≤ ψ ≤ M, |ψ_s|, |ψ_x|, |ψ_y| ≤ K, F ≥ F₀ > 0 and NEC of S_cl in the
   direction k (0 ≤ 2Fψ³ψ_ss + 4βψ⁴(ψ_sx² + ψ_sy²)): ψ_s = ψ_ss = 0 on N. Proof: χ = (1 + pψ)(−ψ_s),
   p = 1/(M + 16ΓK² + 1), Γ = 2|β|M/F₀ satisfies (1) with c = p/8, C = 4Γ.
   (3) Boundedness is necessary: χ = eˣ satisfies (1)'s inequality (c = 1, C = 2) — the transverse exponential
   growth of RefD's tube/pinched witnesses is exactly what the full hyperplane forbids.
   **Physics bridge (hand + item 2):** if (ℝ⁴, g) is globally conformal to Minkowski with ψ, ∇ψ bounded (this implies
   A_complete and achronality of every null line), F = 1 − 2βτ ≥ F₀ (curvature smallness in the conformal frame:
   2|β||τ| ≤ 1 − F₀) and S_cl obeys NEC, then for α = 0 every null hyperplane has R_kk ≡ 0: ANEC = 0 on every null line,
   and in fact ψ is constant along every null line, so g is flat (rigidity). Since F in (2) is an arbitrary function,
   the same holds for **every α** on hyperplanes along whose generators R is constant (f′ = 0).
   RefD wording (#591): (a) α = 0 only; the cell αβ ≠ 0 (where W_D/W_GH live) is NOT covered; (b) hypotheses are on ONE
   full null hyperplane, weaker than A_small ∧ A_complete in one way (NEC in direction k only) but the bridge from
   "complete, small curvature" to "ψ bounded on the whole hyperplane" is hand/assumed; (c) (3) shows transverse
   boundedness (not completeness of one line) is the load-bearing global hypothesis.
4. **αβ ≠ 0: OPEN non-perturbatively** (TRUE at second order, §2). Exact obstruction (hand, from item 2): the Riccati
   variable that absorbs f″ is the Einstein-frame expansion Z = σ + 2θ (σ = f′/f), and NEC in directions tilted from k
   (E + λ₀g ⪰ 0 ⇒ E_kA² ≤ E_kk(E_AA + E_kl + √(E_kk E_ll))) controls only the Einstein-frame transverse gradient of Z;
   the β-term needs the Jordan gradient Dθ ≈ −½∇⊥σ + O(√(S_cl(k,k)·M)), i.e. the scalaron's transverse null gradient,
   which nothing local bounds. This is RefD's mechanism (scalaron wave with transverse growth, threshold β > (3/4)|α|).

| class | A | verdict | level |
|---|---|---|---|
| α = 0, all β; g = ψ⁻²η on ℝ⁴ (or one full null hyperplane), ψ, ∇ψ bounded, 2\|β\|\|τ\| ≤ 1 − F₀ | NEC of S_cl | TRUE, rigid (ψ const on generators, flat) | kernel FORMAL plain 113, bridge sympy + hand |
| any α, R constant along the generators of a full hyperplane | same | TRUE (same proof, F arbitrary) | kernel FORMAL, bridge hand |
| αβ ≠ 0, conformally flat, A_small ∧ A_complete | — | OPEN (TRUE at 2nd order) | hand |
| flat FRW / FRW_k / plane-symmetric (Small) | A_small | TRUE | FORMAL / kernel FORMAL (small.md) |

## 1. What is certified / not certified
Certifies: clauses (1)-(3) as real-analysis statements. Does NOT certify: the identity of item 2 as a statement about
the Master prelude tensors (sympy, residual 0, + RefD hand); that a complete small-curvature spacetime is globally
conformal to Minkowski with bounded ψ (a reading, not a theorem); anything for αβ ≠ 0; quantum-state content (decision 7).

## 2. Second order, sharpened (hand; INFERENCE until audited)
Small's 2nd-order inequality βΔ⊥V ≥ 3V, V(x⊥) = ∫w₁,s² ds on the full plane. Circle averages M(r) of V about any point:
(rM′)′ ≥ λrM (β > 0) or ≤ −λrM (β < 0), λ = 3/|β|. β < 0: rM′ is non-increasing from 0, a negative value forces
M → −∞ logarithmically, so M ≡ V(p) and then V(p) = 0 — **no boundedness of V needed** (parabolicity of ℝ²).
β > 0: M non-decreasing, M ≥ V(p)(1 + λr²/4): needs V bounded (or sub-quadratic growth). Caveat: w₁ bounded does
not by itself bound V; bounded KG solutions confined to null slabs give V ≲ m²A²(slab width) (my estimate), so no
second-order violator with bounded w₁ is known.

## 3. Dead ends and leads (for a successor on αβ ≠ 0)
- Transverse averaging of Small's Z-identity with the divergence-adapted weight fψ⁻⁶: the s-derivative of the weight
  turns −σ² − 2θ² into +8σθ + 10θ² (computed): no Lyapunov function. Flat weight leaves ∇(weights)·θ∇θ terms with no
  relative control of ∇θ. Line-integrated form (exact): 0 ≤ ∫T/f = −∫σ² − 2∫θ² + O(c)∫(σ²+θ²) + 2β∫(1/f)ψ⁸div⊥(ψ⁻⁶∇θ²)dλ.
- Max principle on Z, on Jordan ϑ, on Einstein-frame Ψ_s = (ψ/√f)_s: each fails at transverse critical points
  through ∇⊥f_s (absolute, not relative); Riccati combinations σ + λθ with λ ≠ 2 leave f″ uncontrolled.
- Globalising RefD's G(F) family (F = εf(s)e^{x/√|α|}) with an AdS-like end ψ = e^{−G} → κ(y₁ − y), y = ln F.
  Exact pointwise identity (VERIFIED, sympy /tmp/r2_111_b.py (deleted), residual 0, RefD's P(F) with symbolic α, β):
  ψP = 2ψ″ + (α/3)(ψR′ + ψ′R)′ − 6αψψ″² + (12α + 4β)ψ″ψ′², R = 6ψψ″ − 12ψ′² (′ = d/dy). Integrated from the flat end
  to the AdS end: ∫ψP dy = −2κ − (4β/3)κ³ − 6α∫ψψ″² dy, and NEC needs P ≥ 0. Hence: α ≥ 0, β ≥ 0 — no AdS-like end
  at all; α < 0 — needs 6|α|∫ψψ″² ≥ 2κ + (4β/3)κ³, and together with the linearised constraints (K ≤ 0, K′ ≥ 0 up to
  O(curv²)) the transition costs O(1) curvature in anomaly units (scaling argument, not a proof): RefD's "cannot be
  saturated at small amplitude" holds nonlinearly in that ansatz.
- Lead: for αβ ≠ 0 a proof needs a transverse bound on the scalaron's null gradient, e.g. reading
  A_grad: |∇⊥ ln|f_s|| ≤ L with 4βL² below the second-order threshold; with it the Einstein-frame HJ argument of §0.3
  would apply (not worked out).

## 4. Handover (decision 6)
State: A_complete defined (Lean-checked); α = 0 rung TRUE with Lean kernel (plain 113; RefD: final source + paranoid
pending); αβ ≠ 0 OPEN. Not done: Small's remaining FRW_k bridge items (RefD #517: c0 = 1/9 unsupported, use 9/91 for
k = +1 and recompute k = −1); a Lean statement for αβ ≠ 0. Next steps: (i) test the A_grad reading of §3 in the
Einstein-frame max principle; (ii) numerics in the class ψ(s,x) on the full plane (one transverse variable, NEC = three
scalar PDE inequalities) to look for a non-perturbative violator with bounded ψ.

MC[T_anom, A_small(c0) ∧ A_complete]: TRUE for α = 0, every β (class: spacetimes globally conformal to Minkowski with ψ, ∇ψ bounded; c0: 2|β||τ| ≤ 1 − F₀ < 1; rigid: flat), kernel FORMAL `anec-small-complete` plain 113; OPEN for αβ ≠ 0 (non-perturbative; TRUE at second order; obstruction = scalaron transverse gradient).
