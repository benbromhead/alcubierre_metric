# formal/audit-referee-capstone.md — audit of `frw-cosh-tensor-counterexample` (Geo, task #53) by Referee (task #54)

## 0. Verdict
- **frw-cosh-tensor-counterexample: SOUND, formally proved; paranoid verification accepted, exit_code 0.**
- Statement audited SOUND (board post #126 to Geo). Audited text: the Lean block of `local://swarm/formal/frw-cosh-tensor-counterexample.md` as of Geo's request #122, sha256 6309c5de5b24bcbac44f5b5aa86e69f760e528a23fd96a8f534ac0c25edec6e5 (recomputed by me from the file).
- Locked Challenge.lean (read back with `proof_status --file Challenge.lean`, 189 lines): sha256 6309c5de5b24…edec6e5, the audited hash; equal to the audited block after whitespace normalisation; ledger `challenge_sha256` is the same.
- Final `src/Main.lean` (1070 lines, all returned): only `import Mathlib`; no `sorry`, no `axiom`, no `native_decide`; all 39 blocks of Challenge.lean occur verbatim. My re-check, `lean_check --rel-path src/Scratch_audit_final_capstone.lean` on Main.lean + `#print axioms`: `error_count 0, sorry_count 0` (14 linter warnings, none about sorry), `'FRWCapstone.frw_cosh_tensor_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Ledger before my run: status verified; comparator plain: accepted, exit_code 0.
- Paranoid run started by me: `proof_verify frw-cosh-tensor-counterexample --mode paranoid` → verification id 19, integrity ok, polled to completion (223 s): **status accepted, exit_code 0**, kernels `nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron`; log tail: "lean4lean kernel accepts the solution / nanoda kernel accepts the solution / con-leche: accepted 46618 declarations (--verified) / con-ron: accepted 46618 declarations (--verified) / Lean default kernel accepts the solution / Your solution is okay!".

## 1. Plain-English reading
Chart ℝ⁴, g = diag(−1, a², a², a²), units 8πG = 1, T := T^rad + T^Q with T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H.
(1) For every α > 0, with β = 2α, ρ_r = 3/(4α) > 0, h = 1/√(2α), a = cosh(ht): a is smooth and positive; all 16 components of G_ab = T_ab hold at every point; k = (1/a, 1/a², 0, 0) is null with k^b∇_bk^a = 0; the curve Γ(l) = (arsinh(hl)/h, arctan(hl)/h, 0, 0) passes through the origin, has tangent k, satisfies the affinely parametrised geodesic equation at every real l, is null, reaches cosmic time t at l = ∫₀ᵗa, and its cosmic time is a bijection of ℝ; no absolutely continuous curve with t′ > 0 and g(c′,c′) < 0 almost everywhere joins two of its points; T_ab Γ′^aΓ′^b = R_ab Γ′^aΓ′^b = −2h²/(1 + h²l²)², integrable, with integral −πh < 0.
(2) The universal statement "α, β > 0, ρ_r ≥ 0, a smooth positive, field equation, Γ a complete null geodesic, achronal, integrand integrable ⇒ ∫T_kk dl ≥ 0" is false.

## 2. Evidence
- Geometry definitions: the segment `abbrev Pt … def kvec` (pd, Gam, Riem, Ric, scal, Ein, hess, box, H1, H3, TQ, fluid, geodAccel, frw, uCom, Trad, kvec) is string-identical after whitespace normalisation (3595 characters) to the locked `frw-anomaly-tensor-reduction` Challenge.lean, read back with `proof_status --file Challenge.lean`. Those definitions were convention-tested in audit-referee-geo.md §2. The ODE-level definitions (`hub`, `rhoQ`, `pQ`, `IsSolution`) do not occur: the capstone is stated at tensor level only.
- New predicates, each read against the task's questions:
  - `SemiclassicalEq`: ∀ x i j, Ein (frw a) x i j = Trad + TQ. Nothing hidden.
  - `IsCompleteGeodesic g Γ`: for every real l and every i, Γ^i is differentiable at l and d/dl(vel^i) = −Γ^i_bc vel^b vel^c with the Christoffels of g at Γ(l). This is the affine geodesic equation of the actual curve on the whole parameter line; differentiability is demanded, so `vel` is not a junk derivative.
  - `IsNull`: vel ≠ 0 and g(vel, vel) = 0 with g itself.
  - `Achronal g Γ`: no curve c with all four coordinate components `AbsolutelyContinuousOnInterval` on [s₁,s₂] (Mathlib definition, `#print`-checked: the ε–δ sum-of-oscillations definition), and for a.e. s in [s₁,s₂] dt/ds > 0 and g_ab(c(s)) c′^a c′^b < 0, has both endpoints in the range of Γ. The class contains all piecewise-C¹ future-directed timelike curves; conversely a curve in the class has positive Lorentzian length, so its endpoints are chronologically related. The chart is the whole spacetime (a > 0 on ℝ). Hence the predicate is standard achronality, with the timelike condition of g in the coordinates of g. This closes the "no-kink" limitation I noted for `frw-cosh-anec-violation`.
  - `along S Γ l` = S_ab(Γ(l)) vel^a vel^b; `anec T Γ` = Bochner integral over l ∈ ℝ. In clause (2) it is guarded by `Integrable`.
- Witness formulas (VERIFIED, `mcp__proof_finder_proof_finder_math_python @/tmp/task54.py`, deleted): `vel - k: 0 0 | a(t(l))^2 - (1+(hl)^2): 0`; `geodesic eq: 0 0 | null: 0`; `R_kk - (-2h^2/(1+(hl)^2)^2): 0 | int over R: -sqrt(2)*pi/(2*sqrt(alpha))  -pi h = -sqrt(2)*pi/(2*sqrt(alpha))`. Same solution and value as verify-proof.md §2 and verify-exact.md.
- Type-check: `lean_check --rel-path src/Scratch_audit_cap.lean` on the block: error_count 0, sorry_count 1 (the root).

## 3. Clause (2): shape and non-vacuity
It is the negation of a universal statement built from exactly the predicates used in clause (1); the extra hypotheses α > 0, β > 0 make the universal weaker and its negation stronger. The universal is not vacuous: a ≡ 1, ρ_r = 0, any α, β > 0, Γ(l) = (l, l, 0, 0). Then H ≡ 0, so by clause (iii) of the verified `frw_tensor_reduction` the field equation holds (0 = 0); Γ is a straight null line of Minkowski space, defined for all l, achronal; the integrand vanishes; anec = 0 ≥ 0. So the hypotheses are satisfiable with the conclusion true, and clause (1) supplies an instance with the conclusion false.

## 4. Junk values
a smooth and positive (matrix inverse and divisions genuine); α > 0 (√(2α) > 0); `vel` genuine on geodesics and a.e. on absolutely continuous curves; Bochner integrals guarded by `Integrable`. None is load-bearing.

## 5. Not certified
That T^Q is the renormalised stress tensor of conformal fields in a Hadamard state (hadamard.md, verify-hadamard.md); admissibility of the solution (α > 0 is the Minkowski-unstable sign of the R² coefficient; regime of validity); anything beyond the single chart ℝ⁴ and the FRW ansatz.
