# small11.md — general class P2 = psi(u,x) (and class (b)) of the literal rung R1: Hill/Floquet pumping (task #394, SmallG; auditor AuditI)

Tags as decisions.md item 2. Units 8piG = 1, (-+++), g = psi^-2 eta, eta = -2 ds du + dx^2 + dy^2, E := Ein - T^Q (= S_cl).
M := E2/psi (2x2 (u,x) block, small10 sec. 4): M = D^2 h + eps H2 - 4 b psi det(H2) e_u e_u, h = psi(3-f), f = 1+e,
e = -2a(psi psi_xx - 2 psi_x^2), eps = 3e + 4b p, p = psi_x^2. R1 := literal A_small(c) and A_complete. a = alpha, b = beta.
HF = high-frequency (Floquet/averaged) regime: many u-oscillations per slow growth scale (the parametric-resonance regime).

## 0. Verdict (general P2 / class (b), every row literal R1; beta != 0)
| statement | a>0,b>0 | a>0,b<0 | a<0,b>0 | a<0,b<0 | level |
|---|---|---|---|---|---|
| HF (Hill/Floquet) pumping of the generator inequality on a full slice x in R | possible locally (nodes); no window >= 1 sustains u^g growth (numerics) | EXCLUDED for \|b\| < (3/2)a; antinode-local for \|b\| > (3/2)a | EXCLUDED (no admissible fast scalaron mode) | EXCLUDED (twice) | averaged formula VERIFIED (sympy); sector algebra + ODE step FORMAL `anec-small-scalaron-mode`; multiscale reduction formal/sympy, NOT a theorem about non-HF members |
| local HF pumping on a finite x-window (tube) | yes, \|zeta\| < 0.56 sqrt(a) psi0 | yes iff \|b\| > (3/2)a | yes; uniform (all x) iff b > (3/4)\|a\| = RefD W_D | no | sec. 3, sec. 4 (homogenised DSS t* > 0 exactly there) |
| general P2 member, R1 | OPEN | OPEN | OPEN | OPEN | obstruction sec. 5 |
| axis a = 0, class (b), every b | TRUE, rigid (c < 1/8) | | | | sec. 2, hand (Schur), on VERIFIED identity |
Spec item (1): the unconstrained 2-D search was run (sec. 4); NO violator candidate survives on a full slice; the positive
control fires exactly where the averaged theory predicts (finite windows, a<0 b>0; narrow windows a>0). Spec item (2):
pumping is excluded in the HF regime for a<0 (every b) and for a>0, -(3/2)a < b < 0; it is NOT excluded for moderate
frequencies (O(1) oscillations per slow scale), nor globally for a>0 with b>0 or b<-(3/2)a. No sector is decided.

## 1. Exact identities (VERIFIED, math_python /tmp/r2_394/m.py, residual 0)
- Jet formula of M (uu, ux, xx) equals E2/psi of the closed chart formula on an explicit non-symmetric psi (exact rational point).
- **Einstein-frame identity, every conformally flat psi(s,u,x,y):** with Psi := psi/sqrt(f) (g~ = f g = Psi^-2 eta),
  **E2 = psi[2 f^{3/2} D^2 Psi - (3/2)(psi/f) df(x)df - 4 b W H + 4 b psi H eta^-1 H]**, W = psi box psi - N (all 16 entries 0).
  The alpha-part is Einstein-frame convexity of Psi minus the scalaron kinetic term: oscillation of f alone always COSTS
  (anti-pump); every pump term carries beta. Along a generator of P2: M_uu = 2f^{3/2}Psi_uu - (3/2)(psi/f)e_u^2 + 4b(p psi_uu - psi det H2) ... (b-terms).

## 2. Axis a = 0, class (b) psi(u,x,y) [R1, hand on sec. 1] (P2 version stated in small8 item 6)
At a = 0 sec. 1 gives E2 = psi[k H3 + 4 b psi H3 Pp H3] on (u,x,y) (H3 Hessian in (u,x,y), Pp projector on (x,y), H_s. = 0),
k = 2 - 4bW. Literal A_small: |b| psi |D2perp psi| <= c, |b| |grad_perp psi|^2 <= c, so k >= 2 - 12c and Kp := k I + 4 b psi C
>= 2 - 16c > 0 (c < 1/8), C = D2perp psi. NEC: Q_perp = C Kp >= 0 => C >= 0; b in range C (else Q(t, s w) with w in ker C,
b.w != 0, is unbounded below); v = -t C^+ b gives Q = t^2 k (psi_uu - b^T C^+ b) >= 0. So **H3 >= 0: psi is convex in (u,x,y)**.
A_complete on the generators (x,y fixed): convex positive with int psi^-2 = inf at both ends => psi_u == 0; the static
psi(x,y) is convex on R^2 and complete along every direction => constant. **MC TRUE and rigid on the axis a = 0 of class (b).**

## 3. Floquet/averaging estimate (spec item 2) [P2; formal multiscale + FORMAL kernel]
Ansatz psi = psi0(u,x) + eps psi1(u,x,th) + eps^2 psi2, th = u/eps, psi1 = A cos th + B sin th (any harmonics: same result).
(a) VERIFIED (/tmp/r2_394/ms.py, residual 0): the O(1/eps) part of M_uu is d_th^2[L0 psi1 - psi0 e1], L0 = 2 + 2e0 + 4b(p0 -
psi0 psi0_xx): it must vanish pointwise (it is O(1/eps) and oscillates), so every component v of psi1 obeys the
**linearised scalaron ODE 2a psi0^2 v'' - 8a psi0 psi0' v' + (2a psi0 psi0'' + L0) v = 0** (' = d_x). The theta-average of the
O(1) part is M_uu[psi0] + Pi with **Pi = -3 L0 V/psi0 + 2b[psi0 V'' - 2 psi0' V' + 2 psi0'' V]**, V = <psi1_th^2>
(residual 0 after the ODE; psi2 periodic drops out; <M_ux>, <M_xx> get no O(1) correction).
(b) VERIFIED (/tmp/r2_394/ms2.py): per mode, **Pi = 2b psi0 v'^2 + 4b psi0' v v' - (L0 v^2/psi0)(3/2 + b/a)**, a quadratic form in (v, v').
 - b < 0: Pi <= 0 for all (v,v') iff 2|b| psi0'^2 <= L0(3/2 + b/a) (discriminant, sharp; AuditI #1984). Holds for a < 0 (every
   r = |a|/|b|, c small) and for a > 0, |b| < (3/2)a - O(c). Fails for a > 0, |b| > (3/2)a: pump at antinodes (v' = 0).
 - b > 0: Pi(0, v') = 2b psi0 v'^2 > 0: pump at nodes, both signs of a. Uniform pump (v = e^{mx}, m^2 = 1/(|a|psi0^2), a < 0) iff
   b > (3/4)|a|; cosh profile at x = 0 iff b > (3/2)|a|: **reproduces RefD's (3/4)|a| and Small's #431 (3/2)|a| thresholds.**
 - x-average over a wavelength (a > 0, psi0 const): <Pi>_x = -(3/2)(L0/2) A^2/psi0 < 0 for every b: the pump is local in x.
(c) **a < 0: no admissible fast mode on a full slice.** v = psi0^2 z turns the ODE into z'' = P z with
P psi0^2 = L0/(2|a|) - R/2 >= (1 - 4c - 10cr/3)/|a| =: kappa > 0 under A_small(c), r = |a|/|b| (hand; z-form sympy ms2.py; AuditI re-derived).
A_small on the fast oscillation (|e1| eps <= 2c/3, e1 = L0 psi1/psi0) gives |v| <= K psi0, i.e. |z| psi0 <= K.
**Lemma (FORMAL, clause 1): z'' = P z on R, P psi^2 >= kappa > 0, psi > 0, |z| psi <= K  =>  z == 0.** Proof: y = z^2 is convex
with y'' >= 2Py >= (2kappa/K^2) y^2 (psi^2 <= K^2/y); if y' >= 0 at a point with y > 0 then y'' >= a0 > 0 to the right, the energy
y'^2 - (4kappa/3K^2) y^3 is non-decreasing, sqrt(1/y) decreases at rate >= sqrt(m)/2: finite-x blow-up; mirror for y' < 0.
No completeness and no Lipschitz bound are used. So for a < 0 the fast scalaron oscillation that carries HF pumping cannot
live on a whole slice x in R (RefD's tube W_D is a finite x-range: consistent).
(d) **Lean: project `anec-small-scalaron-mode`, root `NoScalaronMode.no_bounded_scalaron_mode`.** Challenge sha256
0a919d4c5a1d00b9251f72ae54688267418968bc35d6cba82c076d1d7cc59e5c (/tmp/r2_394/chal.lean; AuditI SOUND #1984);
proof_submit_lemma accepted (axioms propext, Classical.choice, Quot.sound); solution sha256
a7406820e7559bd4c402228dfbfcea609fc1e3611e4613f9ed10b13ba9d8205f (281 lines, /tmp/r2_394/proof.lean; scratch 0/0/0);
**proof_verify plain id 187 ACCEPTED, exit_code 0.** Clause 2 = the b < 0 sector algebra of (b). Certifies the ODE and algebra steps only;
NOT the multiscale reduction (sympy) and NOT non-HF pumping.

## 4. Numerical searches (spec item 1; math_python, scripts kept in /tmp/r2_394)
(i) Exact 2-D DSS search (core.py + jobs A_*, B_*, C*): psi = u^g Phi(ln u, x u^-g), Phi periodic in ln u (Floquet in u,
concave growth u^g on the generator x = 0, the class Proposition S misses), spectral basis (K = 2 harmonics, period
T = 1 or 0.25; 9 Gaussians x quadratic in zeta in [-4,4]); SLSQP max t with lam_min(M-hat) >= t and literal A_small(0.1),
(a,b) in {(1,+-1),(1,-2),(-1,1),(-1,2),(-1,-1)}, g = 1/2: t* in [-0.500, -0.466] (no-pump value -2g(1-g) = -0.5).
Controls UNRELIABLE (convex g = 1.5 fired at T = 1, t* = +0.020, failed at T = 0.25; dropping A_small gave -0.21): the
blind optimiser cannot find the scalaron-locked oscillation. Recorded as inconclusive; replaced by (ii)-(iii).
(ii) Exact-equation check of sec. 3 (jobs/X.py): psi = u^{1/2}exp(k zeta^2/2 + (a0/w) sin(w ln u) e^{m zeta}), m = |a|^-1/2:
theta-averaged M-hat_uu(zeta=0) = -0.254, +0.052, +0.78 for a0 = 0.2, 0.32, 0.5 at (a,b) = (-1,2) (prediction -0.5 + 5 a0^2:
-0.30, +0.01, +0.75); (-1,0.5): -0.575.. (pred -0.5 - a0^2); (-1,-1): -0.90.. (pred -0.5 - 7a0^2). Pointwise margin negative
(the psi2 correction was not built). So the averaged pump formula holds on the exact NEC block.
(iii) Homogenised DSS search (hf.drv): unknowns Phi0(zeta), Gram G >= 0 of the fundamental solutions of the scalaron ODE
(RK4), t; constraint lam_min(M-hat[psi0] + (Pi/psi0) e_u e_u) >= t on the window, literal A_small(0.1) on psi0 (the HF
amplitude is free as w -> infinity). g = 1/2 unless noted, baseline without oscillation in brackets:
window |zeta| <= 3: (1,1) -0.461 [-0.467]; (1,-1) -0.500 [-0.500]; (1,-2) -0.496; (1,-3) -0.500; (-1,-1) -0.499;
(-1,1) **+0.065** [-0.500]; (-1,2) **+0.045** [-0.483]; (-1,0.5) -0.399; (-1,0.25) -0.500; g = 1/4 same pattern;
|zeta| <= 6: (-1,1) +0.037, (1,1) -0.461; c = 0.05: (-1,1) +0.038.
narrow windows: |zeta| <= 0.4: (1,1) **+0.109**, (1,-3) **+0.044**, (-1,0.5) **+0.321**, (1,-1) -0.500, (-1,-1) -0.469;
|zeta| <= 1: (1,1) -0.461, (1,-3) -0.486, (-1,0.5) +0.175, (1,-1) -0.500, (-1,-1) -0.483.
Reading: the control (finite window = dropped global-slice constraint) fires exactly in the predicted pump zones
(zone where Pi >= 0 for the single mode, psi0 = 1: |zeta| < 0.56 for (1,1), 0.615 for (1,-3), 0.88 for (-1,0.5); all x for b > (3/4)|a|);
never for (1,-1), (-1,-1). Every a < 0 success needs e^{m x}-type modes, excluded on a full slice by sec. 3(c).

## 5. Exact remaining obstruction (all four sectors)
1. Non-HF pumping: oscillations with O(1) cycles per slow growth scale, amplitude O(c) (A_small), i.e. the full nonlinear
   small-amplitude problem; the multiscale reduction does not apply and the generator inequality has no averaged form.
   A proof must use the 2x2 block globally (cross term) or a transverse weight; known weight obstruction (small8 item 2 LIMIT,
   small10 sec. 4) persists: slices are x-incomplete (AdS-like ends, slope a(u) ~ |u|^-1/2 needed by tilted lines).
2. a > 0, b > 0 and a > 0, b < -(3/2)a: HF pumping is node/antinode-local in x (zone width ~ 0.6 sqrt(a) psi0), with
   <Pi>_x < 0 over each wavelength; a global proof needs an x-weighted average of M_uu[psi0] + Pi along generators that
   survives AdS ends: the same transverse-flux obstruction. Numerically (homogenised DSS) no window >= 1 sustains growth.
3. a < 0 (both b) and a > 0, -(3/2)a < b < 0: HF excluded; any violator must pump at moderate frequency, be non-self-similar,
   non-bent, have every non-constant slice x-incomplete, and (b < 0) be unbounded on every generator (Theorem E).
Dead ends: blind SLSQP on the exact DSS ansatz (cannot find scalaron-locked modes; controls unreliable); Phi = psi g(e,p)
generalisations of Psi = psi/sqrt f along generators (the p- and e''-terms with O(c) coefficients cannot be absorbed:
k g_e = -1 - (e + 4|b|p)/D leaves psi e'' free).

## 6. Scripts (/tmp/r2_394; math_python, kept for the audit)
m.py (jet formula vs E2; Einstein-frame identity), ms.py (multiscale O(1/eps) condition, Pi formula), ms2.py (quadratic
form, z-substitution, sector coefficient -(3a+2b)/(a psi0)), core.py + jobs/*.py (exact DSS search, explicit check X.py,
homogenised search hf.drv), chal.lean, proof.lean.

## 7. Audit record / handover
AuditI SOUND #1984 (statement, bridge re-derived). Plain verify id 187 ACCEPTED exit_code 0; final source PASS #1991; paranoid id 189 ACCEPTED (6 kernels, #1995): TERMINAL.
AuditI #1995: Pi re-derivation PASS with own full-tensor code (/tmp/r2_380/d.py; psi0 u-independent, one harmonic).
SUPERSEDED in part by small13.md (Theorem G, FORMAL `anec-small-generator-rigid`): for b < 0, lam > 0 pumping is excluded at ALL frequencies.
Next: (a) attack sec. 5.1 by second-order perturbation theory in c with arbitrary u-frequency (the averaged form of sec. 3
is its w -> infinity limit); (b) for a > 0 pump sectors, combine the node-local Pi with the slice equation M_xx >= 0 (a > 0
slices are oscillatory-scalaron static profiles) in an x-weighted generator average.
