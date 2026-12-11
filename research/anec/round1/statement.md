# statement.md — the pinned conjecture: variants S1–S3 of self-consistent achronal ANEC (task #1)

## 0. Verdict
1. Graham–Olum (GO) never define "self-consistent" formally and build a regime restriction (curvature well below Planck) into their own conjecture. GO's conjecture is therefore **S2-type**; the strict S1 is stronger than anything GO claimed.
2. On-shell the conjecture is purely geometric: ANEC for the *total* stress tensor is `liminf ∫_γ R_ab k^a k^b dλ ≥ 0`. It is independent of how `<T_ab>` is split into point-split part + local curvature terms; the split (α, β, μ) only changes the *solution set*.
3. **Rigidity form (INFERENCE, §5):** S1/S2 ⇔ "no null line of a self-consistent solution contains a generic point" ⇔ `R_kk ≡ 0` and the tidal term ≡ 0 along every null line. Hence the inequality can never be strict on a null line: every satisfying example has ANEC integral exactly 0, and a disproof is equivalent to exhibiting a self-consistent solution with a null line carrying any `R_kk ≠ 0` (either sign) or tidal curvature.
4. Vacuity: the hypothesis set is non-empty (Minkowski/vacuum; de Sitter/Bunch–Davies) but every known member saturates, as item 3 forces. In generic solutions the conjecture is the statement "there are no null lines".
5. S1 is ill-posed/expected false without two extra hypotheses (classical sector obeys NEC; some control of spurious higher-derivative solutions). S2 beyond perturbation theory and S3 beyond perturbation theory about Minkowski are **not pinned statements in the literature** (FW say so themselves). The one concrete undecided candidate counterexample to unsmeared S2 is FW's first-order mixed-state violation, whose achronality is unknown.

Tags: THEOREM = stated in the cited source (fetched this session; not re-derived here), QUOTE, VERIFIED, INFERENCE, OPEN.

## 1. Sources fetched this session (full text via arxiv.org/pdf, pdftotext; GO also via e-print TeX)
GO = Graham–Olum arXiv:0705.3193v2 · FW = Flanagan–Wald gr-qc/9602052v2 · Wall = arXiv:0910.5751v2 · KO15 = Kontou–Olum arXiv:1507.00297v2 · KO12 = Kontou–Olum arXiv:1212.2290 · UO = Urban–Olum arXiv:0910.5925v2 · BV = Barceló–Visser gr-qc/0003025v2 · Gal = Galloway math/9909158 · JA = Juárez-Aubry arXiv:1903.03924v3 · KS = Kontou–Sanders review arXiv:2003.01815.
Not fetched (cited only through the above): Wald–Yurtsever 1991, Borde 1987, Tipler 1978, Hawking–Ellis, Visser gr-qc/9604008.

## 2. (a) GO's own wording
- QUOTE GO abstract: "there is a weaker condition, which is free of known violations, requiring only that there is no self-consistent spacetime in semiclassical gravity in which ANEC is violated on a complete, achronal null geodesic."
- QUOTE GO Sec. I: "**Condition 1 (self-consistent achronal ANEC)** There is no self-consistent solution in semiclassical gravity in which ANEC is violated on a complete, achronal null geodesic. We conjecture that all semiclassical systems obey self-consistent achronal ANEC."
- "Achronal" — QUOTE GO Sec. I: "achronal geodesics (those that do not contain any points connected by a timelike path)".
- "Self-consistent" — the only definition is prose. QUOTE GO Sec. I: "we consider a situation in which Einstein's equation relates the spacetime curvature to the full stress-energy tensor, comprising both the classical contribution from ordinary matter and the induced quantum contribution one obtains in the background of this curvature."
- Regime — QUOTE GO Sec. I: "Condition 1 should be expected to hold only in cases where the curvature is well below the Planck scale, where a semiclassical analysis of a quantum field on a classical curved space background is applicable." GO Sec. III also places a drastic change of renormalisation scale μ "far from the domain of validity of the semiclassical approximation".
- Later explicit definitions: QUOTE UO Sec. V: "self-consistency, that is, that the field and geometry be a solution to the semiclassical Einstein equation G_μν = 8π<T_μν>, where T_μν is the stress tensor of some state of a set of fields in the background whose Einstein tensor is G_μν"; QUOTE Wall Sec. 1: "semiclassically 'self-consistent' spacetimes, meaning that the semiclassical Einstein equation is satisfied".
- VERIFIED (grep of e-print `paper.tex` line 68): GO eq. (1) reads `\int_\gamma T_{ab} k^a k^b > 0` (strict), against the abstract's "never negative". Strict `>` is violated by Minkowski vacuum; we take `≥`.
- GO give no dimension, field content, state class, treatment of α/β, asymptotics, or convergence convention. Sec. III uses the d=4 anomaly coefficient a = 1/(2880π²), so d=4 is implicit.

## 3. Common definitions (decisions.md conventions; (−+++), ħ=c=1, ℓ_P² = G)
- **Solution** D = (M, g, ω, T^cl; α, β, Λ): (M,g) smooth, time-oriented, globally hyperbolic, d=4; ω a Hadamard state of a fixed finite set of free quantum fields on (M,g) (FW Sec. II C: Hadamard is what makes `<T_ab>` defined; only the 2-point function enters, FW Sec. I C); T^cl a conserved classical stress tensor obeying NEC (hypothesis H-cl); and
  **SEE:** `G_ab + Λ g_ab = 8πG ( T^cl_ab + <T_ab>^{ps,μ}_ω + α A_ab + β B_ab )`, with A_ab, B_ab the variations of ∫C² and ∫R² (THEOREM FW eqs. (2.6)–(2.9)). T^tot := the bracket.
- **Null line** = inextendible achronal null geodesic (Gal, text before Thm 4.1; achronal ⇔ every segment maximal). **Complete** = affine parameter ranges over all of ℝ.
- **ANEC functional** `A[γ] := liminf_{λ1→−∞, λ2→+∞} ∫_{λ1}^{λ2} T^tot_ab k^a k^b dλ`; "ANEC holds on γ" ⇔ A[γ] ≥ 0. The liminf form is a choice: KS Sec. 4.1 eq. (83) restricts to absolutely convergent integrals, KS eq. (84) and Sec. 5.1 eq. (112) use liminf (the form Tipler's focusing theorem needs); GO are silent. On-shell `A[γ] = (8πG)^{-1} liminf ∫ R_ab k^a k^b dλ` (g_ab k^a k^b = 0 kills Λ).

## 4. (b) The variants
**S1[α,β] (strict).** ∀ D solving SEE exactly with H-cl, ∀ complete null line γ ⊂ (M,g): A[γ] ≥ 0. No size restriction on curvature; spurious/runaway solutions included. "S1" without indices means ∀(α,β) ∈ ℝ².

**S2 (regime of validity).** Only the order-by-order form is pinned:
- S2-bg (leading order; the setting of Wall Sec. 3–5 and KO15 Sec. II): (M,g0,T^cl) a classical solution obeying NEC (KO: only the null convergence condition near γ0 is used, KO12 Sec. II C), γ0 a complete null line of g0, ω Hadamard on (M,g0) ⇒ `liminf ∫_{γ0} <T_ab>_ω k^a k^b dλ ≥ 0`.
- S2^(n) (FW form): for a one-parameter family (g(ε), ω(ε)) solving the *reduced-order* SEE to order n about a classical NEC solution, in the long-wavelength limit L ≫ ℓ_P, and a family γ(ε) of complete null lines of g(ε): A[γ(ε)] ≥ 0 through order εⁿ.
- S2-full ("S1 restricted to sub-Planckian, non-spurious exact solutions") is **OPEN as a definition**: THEOREM FW Sec. IV C: perturbatively expandable (analytic-in-ħ) exact solutions "will exist only in very exceptional cases"; FW Sec. IV D: "it is not obvious if and/or how the reduction of order procedure could be applied to the full, nonlinear semiclassical Einstein equation." Any worker using S2-full must state its own class of admissible solutions.

**S3 (transversely smeared, FW).** Smeared integral (THEOREM FW eqs. (1.10), (5.1)–(5.4)): `Ī_s(γ;Λ_T) = lim_{Λ→∞} lim_{Λ_L→0} ∫ d⁴x √−g Θ_γ G_ab λ^a λ^b`, transverse profile `S(x) ∝ 1/(1+|x|⁴/Λ_T⁴)` (eq. (1.12)), `Λ_T > Λ_T,crit = 8π √(a/ν0) L_p` (eq. (6.45)).
- S3-pert (THEOREM FW Sec. I C, Table I; massless scalar, any ξ, d=4, perturbation about Minkowski/vacuum, reduced-order equations, long-wavelength limit): Ī_s^(1) = 0 for pure incoming states, > 0 for mixed; Ī_s^(2) > 0 for pure states when incoming classical gravitational radiation does not dominate h^(1). Unsmeared: first order mixed "can be < 0", second order pure "can be < 0".
- S3-gen (general spacetimes) is **OPEN as a definition**: QUOTE FW Sec. I C: positivity "holds in our perturbation expansion only when the transverse smearing function S falls off like x⁻⁴ or more slowly … the smeared ANEC integral with transverse smearing of compact support is not always positive … we do not even have an obvious candidate for a 'smeared ANEC conjecture' outside of this context." KS Sec. 4.3 states the target informally as "(ii) On-shell configurations can violate the AANEC only over Planck scale distances in directions transversal to the null geodesic."

| | S1[α,β] | S2-bg / S2^(n) | S3-pert |
|---|---|---|---|
| dimension | 4 | 4 | 4 |
| fields | free, minimally coupled (+ classical NEC matter) | KO15: free massless minimal scalar; Wall: any minimally coupled quantum fields (fn 3 excludes non-minimal); FW: massless scalar, any ξ | massless scalar, any ξ |
| state | Hadamard, pure or mixed | Hadamard; FW: regularity of App. C, incoming data at scri⁻ | same as FW |
| α, β | fixed parameters of the theory; statement indexed by them | S2-bg: enter only via ∫(αA+βB)_kk on γ0 (§6); FW: "valid for all values of α and β" (Sec. II B), assumed O(1) at μ = L_p | all α, β |
| completeness | γ complete both ways | same | Minkowski geodesic at 0th order |
| achronality | of γ in the exact (M,g) | S2-bg: of γ0 in g0 only; S2^(n): of γ(ε) in g(ε), non-perturbative | not used in FW's proof |
| asymptotics | none assumed | Wall eq. (13): horizon stationary in far past/future; KO15: bounded curvature in a tube, conclusion only "cannot converge uniformly to negative values on all geodesics in M′" (Thm 1); FW: asymptotically Minkowski | asymptotically Minkowski |

d=2: THEOREM (reported in GO Sec. I and KS Sec. 4.3): Wald–Yurtsever proved achronal ANEC for a massless scalar in 1+1 globally hyperbolic spacetimes as a test-field statement. INFERENCE (textbook, not fetched): G_ab ≡ 0 in d=2, so SEE is degenerate and "self-consistent" needs a different gravity model; the variants above are pinned for d=4 only.

## 5. Rigidity reformulation (INFERENCE; the main structural point for provers)
1. THEOREM (GO Sec. I, proof of Lemma 1, citing Borde and Hawking–Ellis; liminf form in KS eq. (112)): a complete null geodesic on which the averaged condition on R_kk holds and which has a generic point has a pair of conjugate points, hence is chronal.
2. VERIFIED (math_python, numpy, random tensor with all Riemann symmetries, null k): `g^{de} k^a k^b k_[c R_d]ab[e k_f] = −¼ R_kk k_c k_f`; output "contraction identity holds: True". (My first run printed False because the check script contracted the wrong index pair for Ricci; the corrected script is the one reported.) So failure of the generic condition at a point forces R_kk = 0 there.
3. Therefore, for a complete null line γ of a solution D: A[γ] ≥ 0 ⇒ no generic point on γ ⇒ R_kk ≡ 0 on γ ⇒ A[γ] = 0. Conversely no generic point ⇒ A[γ] = 0 ≥ 0. So **S1 ⇔ no complete null line of any solution has a generic point**; A[γ] > 0 is impossible on a null line.
4. Consequences: S1 is the semiclassical analogue of Galloway's null splitting theorem (THEOREM Gal Thm 4.1: NEC + null geodesic completeness + null line ⇒ the line lies in a totally geodesic null hypersurface), with NEC replaced by SEE. Step 1 is used per geodesic although GO state it for globally generic spacetimes; a Referee should check Borde's exact hypotheses against the liminf convention (Borde not fetched).

## 6. Renormalisation ambiguity: does the ANEC integral depend on it?
- THEOREM FW eqs. (2.9), (2.10): `<T_ab>` is fixed only up to αA_ab + βB_ab; μ → changes it by 4π ln μ (aA_ab + bB_ab), so μ is redundant with (α,β).
- Test field on a fixed background: **yes at second order in curvature.** From FW eq. (2.8), `B_ab k^a k^b = 2 d²R/dλ² − 2 R R_kk` (INFERENCE, one line). VERIFIED (math_python, sympy+mpmath): g = Ω²η, Ω = 1 + 0.3 e^{−(t²+x²+y²+z²)}, null geodesic (s, s, ½, 0): `∫ R R_kk dλ = 1.0957 ≠ 0`, so ∫B_kk dλ = −2.19. The ln μ dependence is Visser's anomalous term J_γ = ∫Z_ab k^a k^b (THEOREM GO eqs. (3)–(7)).
- **No at first order in curvature:** the local terms are total derivatives along γ (THEOREM KO15 eq. (162); FW Sec. VI E, text at eq. (6.32)).
- Self-consistent statement: T^tot is the object (GO Sec. I quote in §2), so the integrand is R_kk/8πG and the statement is split-independent; (α,β) index the theory. Asking ANEC of the point-split part alone is a different statement, off by α∫A_kk + β∫B_kk.
- OPEN: on a general NEC background with matter, is ∫A_kk dλ along a null line a boundary term? (B_kk is, since R_kk = 0 on the null-splitting hypersurface; A_kk and B_kk vanish identically on Ricci-flat and Einstein backgrounds — INFERENCE.)

## 7. (c) Vacuity audit
Examples satisfying every hypothesis (all saturate, as §5 requires):
- E1 Minkowski + vacuum: the "trivial solution" of SEE (FW Sec. I B); all null geodesics achronal (KS Sec. 4.3); A = 0. Satisfies S1, S2, S3 (FW Table I: smeared integral is > 0 "except for the trivial flat spacetime/vacuum solution").
- E2 de Sitter + free Klein–Gordon field in the Bunch–Davies state: exact SEE solutions exist (THEOREM JA abstract, Sec. 3–4); de Sitter contains null lines (Gal, remark after Thm 4.1); R_ab ∝ g_ab ⇒ R_kk = 0 ⇒ A = 0.
- S2-bg: classical NEC backgrounds with null lines exist (Wall Sec. 3: Kerr–Newman–(A)dS, pp-waves; Gal: Minkowski, de Sitter, anti-de Sitter, plane waves), with T^cl_kk = 0 on the horizon through γ0 (Wall Sec. 3).
- Generic case: THEOREM GO Lemma 1: a generic spacetime obeying Condition 1 has no complete achronal null geodesic; Wall Sec. 1: "there are no generic spacetimes which satisfy their condition except trivially (by having no null lines at all)". Wall adds that the perturbed spacetime need not contain any null line.
- OPEN: no exact solution with a null line and non-maximal symmetry was found in the fetched sources.

Why each hypothesis is needed:
- drop **achronal**: Minkowski compactified in one direction and Schwarzschild/Boulware violate ANEC on chronal geodesics (THEOREM GO Sec. II; test fields). With backreaction at first order: point mass + vacuum polarisation has `I = −6ma|u·λ| / ((2π)⁴ κ Δ_T⁴) < 0` on all geodesics missing the mass (THEOREM FW App. E eq. (E7)); FW second-order pure states (FW Table I), which GO Sec. II argue are chronal.
- drop **self-consistent**: conformally coupled scalar in conformally flat, asymptotically flat spacetimes violates achronal ANEC by an arbitrarily large amount, state-dependent and anomaly-only versions (THEOREM UO abstract, Sec. II–III, V; test field, "without attempting to impose self-consistency"); Visser's rescaling violation via J_γ (GO Sec. III).
- drop **complete**: half-geodesic above a Dirichlet plate, T_kk = −1/(16π² z⁴) (THEOREM GO Sec. IV D; not self-consistent); radial Schwarzschild geodesics are achronal but incomplete (GO footnote 1).
- drop **H-cl / sub-Planckian**: a classical scalar with ξ > 0 violates ANEC and supports traversable wormholes at trans-Planckian field values (THEOREM BV abstract); GO Sec. I exclude this as leaving the semiclassical regime; FW Sec. II A: classical ANEC holds for ξ < 0, likely fails for some ξ > 0. INFERENCE: S1 with a ξ > 0 classical sector is false at tree level if the wormhole's radial null geodesics are null lines (not checked here).
- drop **transverse smearing** (S3 → S2^(1)): unsmeared first-order integral is negative for mixed states with a transverse node, leading term `B ∝ −ν0 Λ²_T,crit ∇²_T Ī_F(0) · ln α/α⁵` (THEOREM FW eqs. (6.42)–(6.45), (6.50)). INFERENCE (my reading of (6.42)–(6.44), not stated by FW in this form): the violation sits within ~ℓ_P of the node transversally and has relative size (ℓ_P/L)² ln(L/ℓ_P). QUOTE GO Sec. II: "in this case we cannot be sure whether the geodesics are chronal or not." **OPEN: this is the sharpest undecided candidate counterexample to unsmeared S2.**
- **global hyperbolicity**: GO Theorems 2–3 apply Condition 1 to a generator of a Cauchy horizon H⁺(S), outside the globally hyperbolic region where ω and SEE are defined; FW Sec. I A notes `<T_ab>` is argued to be singular at a chronology horizon. INFERENCE: the variants as pinned do not cover that application.
- **spurious solutions** (S1 only): pathological solutions of the linearised SEE exist at L ~ L_p,eff (THEOREM FW Sec. II B, App. A). OPEN: whether any of them has a null line with a generic point; this is the natural place to look for an S1 disproof.

## 8. (d) What counts as proof / disproof
- **S1[α,β] proof:** a complete argument for all D, stating the convergence convention; by §5 equivalently a rigidity theorem for null lines of SEE solutions. Results for one field type or α = β = 0 must be labelled partial. **Disproof:** one explicit D passing decisions.md §2 (i)–(iii), (v). By §5, (v) may be replaced by "γ is a proven complete null line with one generic point", subject to Referee acceptance of step 1.
- **S2-bg proof:** exists in restricted form (KO15 Thm 1; Wall conditional on the GSL) — assessment belongs to the proof-map task. **S2^(n) proof/disproof:** must control achronality of γ(ε) in g(ε) non-perturbatively. INFERENCE: achronality over infinite affine length is not decidable at finite perturbative order, so a perturbative ANEC sign alone proves nothing; a disproof needs a structural achronality argument (conformal flatness, a horizon generator, or γ on the boundary of a future set). INFERENCE (from Wall Sec. 7 footnote 14): if the first-order integral on γ0 is strictly positive the perturbed spacetime has no null line near γ0, so S2 beyond leading order is decided only in the degenerate case where the first-order integral vanishes.
- **S3 proof:** S3-pert is FW's theorem within their approximations; S3-gen first needs a definition (smearing profile and its domain in curved spacetime). **Disproof of S3-pert-type claims:** a reduced-order family with Ī_s < 0 for some Λ_T > Λ_T,crit and FW's profile; of S3-gen: only against a stated definition.
- Not a proof of any variant: "no counterexample known"; a test-field ANEC theorem without the passage to the exact solution's null lines; positivity at one perturbative order.
