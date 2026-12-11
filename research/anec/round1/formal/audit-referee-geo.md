# formal/audit-referee-geo.md — audit of `frw-anomaly-tensor-reduction` (Geo, task #48) by Referee (task #50)

## 0. Verdict
- **frw-anomaly-tensor-reduction: SOUND, formally proved.** One line: for every smooth positive a the coordinate-defined Einstein tensor, anomaly tensor of eq. (6) of 2110.01104 and R_kk of diag(−1, a², a², a²) are exactly the `hub`/`rhoQ`/`pQ`/`Rkk` expressions of `frw-cosh-anec-violation`, the 16 component equations are equivalent to its `IsSolution`, and k = (1/a, 1/a², 0, 0) is an affinely parametrised null geodesic field.
- Statement audited: the Lean block of `local://swarm/formal/frw-anomaly-tensor-reduction.md` as of Geo's request #113, sha256 e7f44185c80ea24f… (computed by me from the file). Verdict posted as #115.
- Locked Challenge.lean (read back with `proof_status --file Challenge.lean`, 162 lines): sha256 e7f44185c80ea24f…, the audited hash; it equals the formal file's block after whitespace normalisation. Both corrections to the task's shape are in it: `H1 := 2 * hess g (scal g) x i j - 2 * g x i j * box g (scal g) x + g x i j * scal g x ^ 2 / 2 - 2 * scal g x * Ric g x i j` (MTW signs) and `kvec := ![1 / a (x 0), 1 / a (x 0) ^ 2, 0, 0]`.
- Final `src/Main.lean` (462 lines, all returned): no `sorry`, no `axiom`, no `native_decide`; all 31 blocks of Challenge.lean occur verbatim in it. My re-check, `lean_check --rel-path src/Scratch_audit_final_geo.lean` on Main.lean + `#print axioms`: `error_count 0, sorry_count 0` (3 linter warnings), `'FRWTensor.frw_tensor_reduction' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Ledger (`proof_status --project-id frw-anomaly-tensor-reduction`): status verified; comparator mode plain: accepted, exit_code 0, challenge_sha256 e7f44185…; a paranoid run was listed as running at the time of my check (Referee2's close-out, not part of this audit).

## 1. Plain-English reading
For every smooth positive a(t) and the chart metric g = diag(−1, a², a², a²) on ℝ⁴, with Christoffel symbols, Riemann, Ricci, scalar curvature, Einstein tensor, covariant Hessian and box defined by the textbook coordinate formulas:
(i) R_00 = −3(Ḣ + H²), R_ii = (Ḣ + 3H²)a², R = 6(Ḣ + 2H²), G_00 = 3H², G_ii = −(2Ḣ + 3H²)a², off-diagonals 0;
(ii) T^Q := −(α/6)⁽¹⁾H − β⁽³⁾H has T^Q_00 = rhoQ, T^Q_ii = pQ·a², off-diagonals 0;
(iii) g(u,u) = −1 for u = ∂_t, and "all 16 components of G = T^rad + T^Q at every point" ⇔ `IsSolution α β a ρr`;
(iv) k = (1/a, 1/a², 0, 0) is null with k^b∇_bk^a = 0, and R_kk = G_kk = −2Ḣ/a².

## 2. Evidence
- Definitions, transcribed literally into sympy with the same index placement (VERIFIED, `mcp__proof_finder_proof_finder_math_python @/tmp/task50.py`, deleted):
  `C1 Schwarzschild: Ric == 0: True`; `C2 R x S^2 x R: Ric = diag(0, 1, sin²x, 0), scal = 2`; `C3 de Sitter flat chart: scal = 12*H0**2 ; Ric - 3 H0^2 g == 0: True`. So the conventions are MTW with signature (−+++).
- Claims: `i Ric00+3(H'+H^2): 0 | Ric_ii-(H'+3H^2)a^2: [0,0,0] | offdiag 0: True | scal-6(H'+2H^2): 0 | Ein00-3H^2: 0 | Ein_ii+(2H'+3H^2)a^2: [0,0,0] | offdiag 0: True`; `ii TQ00-rhoQ: 0 | TQii-pQ a^2: [0,0,0] | offdiag 0: True`; `ii TQ - [eq.(6) of 2110.01104] == 0: True`; `iii g(u,u): -1 | E00 - [3H^2 - rho_r/a^4 - rhoQ]: 0 | E_ii/a^2 - [-(2H'+3H^2) - rho_r/(3a^4) - pQ]: [0,0,0] | offdiag 0: True`; `iv g(k,k): 0 | geodAccel: [0,0,0,0] | Ric_kk + 2H'/a^2: 0 | Ein_kk + 2H'/a^2: 0`.
- Anomaly tensor: ⁽¹⁾H = 2∇∇R − 2g□R + ½gR² − 2RR_ab is Urban–Olum's I_ab (0910.5925 eq. (32), fetched in task #9) and ⁽³⁾H is their −H̄_ab (eq. (31)); −(α/6)⁽¹⁾H − β⁽³⁾H is eq. (6) of 2110.01104 term by term, the tensor verified in verify-proof.md §2. The Birrell–Davies-sign form in the task spec belongs to signature (+−−−); Geo's change is correct.
- `hub`, `rhoQ`, `pQ`, `IsSolution`, `Rkk`: string-identical (whitespace-normalised, including docstrings) to the locked `frw-cosh-anec-violation` Challenge.lean, read back with `proof_status --file Challenge.lean`.
- Type-check: `lean_check --rel-path src/Scratch_audit_geo.lean` on the block: error_count 0, sorry_count 1 (the root).

## 3. Vacuity, hypotheses, junk values
- Hypotheses are only "a smooth, a > 0"; satisfiable (a = 1, a = cosh). The equivalence in (iii) is two-sided; smoothness and positivity inside `IsSolution` are supplied by the hypotheses.
- Positivity is needed: at a zero of a the matrix inverse is Lean's junk value and `hub` divides by 0. Smoothness is needed for the third derivative of H in pQ (four derivatives of a).
- No hidden content in definitions: every tensor is built from `pd` (a one-variable `deriv` along a coordinate line) and matrix inverse.

## 4. What it does and does not certify
Certifies the bridge "(b)" left open by `frw-cosh-anec-violation`: the two ODEs and R_kk = −2Ḣ/a² are the components of the tensor equation G = T^rad + T^Q for the flat FRW chart metric, and k is an affinely parametrised null geodesic field. Does not certify that T^Q is the renormalised stress tensor of a Hadamard state, achronality, completeness, or agreement of the chart formulas with an abstract manifold formalism. The link to the cosh project is textual identity of the five shared definitions (separate namespace, no import).
