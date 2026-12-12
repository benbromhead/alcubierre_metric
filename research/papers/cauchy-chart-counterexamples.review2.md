# A07i / A07h.1 · R20 — physical relevance, first cycle

**Independent agent verdict: revise; hold submission.** I found no physical-sign or regime error overturning the two chart counterexamples. I did find a **false flat-rigidity implication** in §5. Neither chart proves a violation in a controlled semiclassical system. This is not a human referee report. Independent human review by a QFT-on-curved-spacetime specialist is required before submission.

**Reviewed bytes.** [Draft](cauchy-chart-counterexamples.md) SHA-256 `becb7dc8d90ad40f98329827ff92f39b9232398fcade1b613c2ccffd71a53cf4` (computed, matches assignment). [Ledger](../../DISCOVERIES.md) SHA-256 `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a`, lines 41–74, 89, 125, 399–407, 421–423. No earlier report on this pair or pre-existing itemized R20 row in that snapshot. I checked the applicable A01 and A02 first-report concerns (`5f7a3484d6e5`, `74a801efbeac`, respectively); their dispositions do not transfer. The ledger's earlier unaudited pinched-chart note predates the corner evidence below. No other current review used.

## New requests

1. **R20P1 — major, §5 line 177.** Replace `β ≥ 0, f > 0` by `β ≥ 0, F = f − 2βH² > 0` throughout the flat comparison; give the alternative cutoff $c\le9/11$. [A08a](flat-frw-rigidity.md) (`8ad66b1d39e2`, lines 42–76, 109–132, 194) really needs the uppercase test. This is not just a missing citation. In fixed length units set $\alpha=-1,\ \beta=24,\ a=\cosh(4t)^{1/4}$ on flat full slices, a specialization of [A01](anomaly-classification.md) (`a0352f9f7324`, §4 (14)–(15)). With $H=\tanh(4t)$, $u=H^2$, $Y=\dot H=4(1-u)$, one has $f=9-4u>0$, $F=9-52u$ and
   $$D_{nn}/(n^t)^2=-2FY-\ddot f+H\dot f=14Y>0.$$
   Indeed $\dot f=-8HY$, $\dot Y=-8HY$. The scale factor is nonconstant, $a\ge1$ gives two-sided affine completeness via $d\lambda=a\,dt$, and $-2\int Y/a\,dt$ is finite negative on a conformally straight null line. The residual is conserved by the FRW identity. This refutes the draft's comparison, **not** A08a or either new root.
2. **R20P2 — substantive, §§4–5.** Do not leave [1] at its thin-wall passage. Compare its finite-thickness stress law, horizon assumption, independent traceless term, scheme and explicit discussion of cutoff-scale bounces (details below). State that the zero of $F$ in the wave and the sign changes in the throat defeat strict positive-coupling tests; neither quantity alone is a calculation of the propagating Newton coupling, stability or ghosts. Explicitly distinguish the local implication from [6], and the unreduced system from [7].
3. **R20P3 — quantitative, abstract and §4 line 160.** Add dimensionless numbers, e.g. $|\alpha R(0)|=32/3$, $|\beta R^x{}_x(0)|=16r$, versus $|\beta\lambda_{\rm Ric}|=3/2$ on the wave. Call $b(0)$ the **minimum de Sitter slice radius**, not a fixed area radius of a static throat; $L$ is the AdS background scale, not a bound on tidal curvature. Identify the frame and chart length unit when discussing the short pulse. Give the species threshold or equivalent inequalities and distinguish the two vector prescriptions below. The abstract already states the coefficient ranges, cut, incomplete other rays and non-realization.
4. **R20P4 — minor, §§1, 5–6.** Name $f,F$ explicitly in line 180, not “both coefficients positive” beside $\alpha<0$. Use `\lvert\alpha\rvert` in rows 179–180 (raw pipes can split Markdown cells). Reserve $v$ for the wave coordinate rather than also a vector, distinguish the two local $x$ coordinates and local use of $T$ from $T_0$ in the notation key; use one abstract/reference format across the series. Add the Cauchy predicate and actual root locations below to the formal map. Label board chronology as reported until independently archived.
5. **R20P5 — minor, §§2–3, optional strengthening.** Add the sharp central cut test and complete sheet below. Say the full-slice comparison concerns null completeness; a nonsingular coordinate continuation alone proves neither general geodesic completeness nor maximality. No stronger spacetime claim is needed for the chart theorem.

## Independent physical checks

**Scales and matter.** In units $c=\hbar=1$, the draft's $G,D,Q$ have curvature units; divide by $8\pi G_{\rm N}$ to read physical stress. Tracing (1) gives $-6\Box R$ and $R^2/3-R_{ab}R^{ab}=E_4/2$ for the two tensors on conformally flat metrics. With [5]'s stress-side $+\alpha_0H^{(1)}$, the two dimensionless coefficients are $(n_0+6n_D+12n_1)/(360\pi)-48\pi\alpha_0$ and $(n_0+11n_D+62n_1)/(360\pi)$. The Dirac count corresponds to two Majoranas in [1]. There $d$ instead gives **−18** per vector in the first numerator, same Euler term, a difference equivalent to increasing [5]'s $\alpha_0$ by $n_1/(576\pi^2)$ at fixed counts. This is a scheme comparison, not an additional tunable Euler sign. The real scalar prescription of [4] without the finite shift gives equal **positive** coefficients, neither row.

For $r=1$, $n$ scalars and $\alpha_0=n/(8640\pi^2)$ give $b(0)^2/\ell_P^2=n/(1280\pi)$, $\mu^{-2}/\ell_P^2=n/(2880\pi)$, $|R(0)|\ell_P^2=3840\pi/n$. Even scalar curvature small in Planck units requires $n\gg3840\pi$ here. Increasing $n$ does not lower $A|R''/R|(0)=32/3$. The functions $(Z-1)S/Z^2$ and $(Z-1+r)S/Z^2$ decrease for $Z\ge3/2$, confirming $f_{\min}=-23/9$, $F_{\min}=1-64(r+1/2)/9$; both tend to one at infinity. For the lens $L^2=2|\beta|$, $|R|\ell_P^2=6\ell_P^2/|\beta|$ on the wave, but no nonnegative counts above give $\beta<0$. Here $f=1$, $F_{\min}=0$; the nilpotent Ricci part is invisible to the eigenvalue test. In the specified unit frame $e_0=U\partial_t$, put $W=\mathrm{Ric}(e_0,e_0)-3/L^2=2Uh''$. At $s=0$, $W=-4U/e$ and $e_0(e_0 W)/W=U^2(6-2/(eU))$ in inverse squared chart units, since $h''''(0)=-12/e$. This is a frame-component rate, not a parallel-frame tensor invariant. It diverges towards $x=-\infty$. Neither example passes the joint test for **any** derivative cutoff joined to the stated $9/11$ amplitude cap: one point already suffices. No sampling, optimal cutoff or general slow-variation theorem is involved.

**Energy conditions.** NEC/WEC/DEC/SEC, globally: $G$ and $Q$ each fail all four in both rows (negative $G_{kk}$ somewhere and $Q_{kk}\le G_{kk}$ there; SEC implies the null limit). Throat $D$: yes/yes/unresolved over the whole parameter family/no. More precisely $\widehat E-\widehat p=-39/32+4(r-1)$ at the center, so DEC fails at least for $1\le r<167/128$; this is not a sufficient test above that range. SEC fails at large $w$ by the cubic/quadratic comparison. Lens $D$: yes/no/no/no. On the wave it equals $+3g/(2L^2)$, i.e. a **negative** cosmological-constant density, not positive vacuum energy; SEC fails elsewhere, where $N_x>2p_x$ near $x_*^-$ in the static portion. Concretely $1-T_0$ decays as $\exp(1-1/(x_*-x))$ and $T_0'/(1-T_0)^2$ diverges. The wave constant alone cannot source the transition.

For the throat a possible analytic matter check, **not part of the root**, is a canonical scalar in gravitational units: $\psi'=\sqrt{p+E}>0$, $V(\psi(x))=(E-p)/2$. Its stress has exactly the three slice entries $-E$ and normal entry $p$; $p'=-3K(p+E)$ then gives $\psi''+3K\psi'=V_{,\psi}$. This defines a smooth potential on the attained open field interval, not a prescribed global theory, stable vacuum or quantum state. The central DEC failure corresponds to negative $V$. Keeping the word “residual” is appropriate. No matter interpretation resolves the missing state or controls omitted terms.

**Domain and extension.** For the throat, $g/b^2=d\zeta^2+g_{\mathrm{dS}_3}$; the planar chart loses fixed-$x$ slice rays at finite affine past. In the full product $|d\zeta|\le dT$, angular speed is at most $1/\cosh T$, giving endpoints for bounded time. The selected planar comoving line maps to a fixed global direction with $T=\zeta$ (choose the planar origin); no timelike segment can match its $\Delta\zeta=\Delta T$. The complete product null geodesics retain infinite affine length under $b^2\ge b(0)^2$; local signs persist. Topology $\mathbb R^2\times S^2$ is not the certified chart. No maximality result used.

For the lens, $v=0$, any fixed $x<\log2$ and $y$ gives an entire achronal line with the same (9); both cap clearances are positive at every finite $s$, and $U$ is bounded along each such line, not uniformly over the sheet. Constant-$s,x,y$ rays hit a cap at finite affine length. The embedding is onto a proper open subset, not a proper map. In the uncut metric at $s=0$,
$$D_{ss}=h''(0)\,[2L^2 B_0''+2(1-L^2B_0'^2)/U]<0\quad(x>\log2).$$
Thus even the **interior** of the transition immediately beyond the pinch loses NEC. The full smooth conformal Minkowski extension preserves achronality and the integral, not NEC or all-null completeness (take $x=s,\ v=s/2$, $y$ fixed towards $-\infty$). Failure of this continuation excludes no other extension. The earlier bounded full-background results in the ledger do not cover the unbounded $U$ on a restricted domain.

## Primary-source checks and overlap

Numbers [1]–[5] agree with the draft. These are equation-level comparisons, not priority findings.

1. [Grisa–Pujolàs, 0712.2786v3](https://arxiv.org/pdf/0712.2786v3#page=5), PDF pp. 5, 7–11, (2.1)–(2.4), **(2.11)–(2.12)**, (3.1)–(3.10). Same $\kappa=1$ geometry, same finite-thickness mixed form and transverse conservation. Their symmetric traceless part has $p_0/b^4$; regularity at $b=0$ does not force its absence when $b\ge b(0)>0$. Page 10 discusses a negative-$p_0$ horizonless bounce and cutoff concerns. Their chosen SYM case has $d=0$, unlike this tunable $\alpha<0$ branch. Their (3.10) even shares the $X^2$ pressure term after normalization. The distinction is the specified smooth residual WEC and complete-line chart result, not a new slicing or conservation equation.
2. [Mehdizadeh–Ziaie–Lobo, 2509.04049v2](https://arxiv.org/pdf/2509.04049v2#page=3), pp. 3–4, (1)–(5), text after (8): static areal radius and shape function, trace including Weyl square, classical term set to zero; not (2) with prescribed full $Q$.
3. [Ayón-Beato–Hassaïne, hep-th/0612068v1](https://arxiv.org/pdf/hep-th/0612068v1#page=5), p. 5, (16)–(20): substituting the draft's shifted $v$ cancels both cross and $c'^2$ terms, giving their profile $-2c''Y_0$ with their **minus** sign in (16), $D=4$ spacetime dimensions. Their scalar equations are additional hypotheses.
4. [Urban–Olum, 0910.5925v2](https://arxiv.org/pdf/0910.5925v2#page=7), pp. 7–8, (28)–(35), (37)–(42), p. 10 §V: $\bar I=H^{(1)},\ \bar H=-H^{(3)}$, $\gamma=-2\beta_{\rm UO}=1/(2880\pi^2)$ for one real scalar before gravity. Prescribed background, small localized deformation, not the residual sign problem.
5. [Carlson et al., 1607.01699v5](https://arxiv.org/pdf/1607.01699v5#page=12), pp. 12–13, (2.5), (2.7)–(2.15): flat RW conformal vacuum; their $+3H^4$ is our $-H^{(3)}_{tt}$; (2.9a), (2.12)–(2.13) give the sign and side of the finite term. This does not construct the state in either patch.
6. [Graham–Olum, 0705.3193v2](https://arxiv.org/pdf/0705.3193v2#page=2), pp. 2–3, Condition 1 and following paragraphs: full ordinary plus induced quantum stress, self-consistency and sub-Planckian applicability. The chart implication uses the full tensor but lacks that physical bridge.
7. [Parker–Simon, gr-qc/9211002v1](https://arxiv.org/pdf/gr-qc/9211002v1#page=9), §2 pp. 9–11, discussion after (2.9) and example (2.10)–(2.12): iterative lower-order substitution for perturbatively expandable solutions. Here fixed-ratio scaling to zero couplings drives the throat curvature like $1/A$, wave curvature like $1/|\beta|$. No regular weak-correction limit of these profiles follows; the algebraic $\alpha=0$ wave is not a fourth-derivative runaway diagnosis. No claim about all reduced solutions.

The remaining §5 contrasts match the named scopes: A07d `4e1524e1be27` lines 26–43; A09b `0be3e7357931` lines 46–60, 99–116 (monotonicity needs its signs); A02 `076796168de6` lines 56–69, 193–217 (same caps, different profile); A03 `385fd92010dd` lines 55–75, 91–99 (positive $f,F$, not both model parameters); A04 `1e4a20e6f53e` lines 46–70 (tuned $\Lambda$). A02 already covers the wedge for **NEC**; the gain here is **WEC**, not a new NEC interval.

## Formal evidence and request dispositions

Read-only internal status, not a rebuild. I stripped status line numbers and restored the terminal LF on each challenge; I hashed the submitted root code as returned. All four hashes match the recorded receipts. UTC order on 2026-12-12: creation → submission → completed comparator.

| Project / root | Order and receipt | SHA-256 `Challenge.lean` → `src/Main.lean` |
|---|---|---|
| `anec-m2gh-wedge` / `MasterConjecture.m2gh_wedge` | 07:35:28 → 198 07:36:07 → 164 07:37:48 | `2387a736db02cbf67b8bb05a30a9ea5bdfb322975d21aa2ba6b6ca04d458527d` → `4e6f1ddd360ea63563991a3343e4a6ec6aa1f21e9d9e196e41f54a622793260a` |
| `anec-corner-nec-gh` / `MasterConjecture.corner_nec_gh` | 07:44:59 → 200 07:46:00 → 166 07:48:20 | `14219635c5a5722473ccb94687a7f08b0c62029a0e2b1c8ffccf0a7edf3b761c` → `9a5b4b525536bd751ac2ac6d5bc89e57bee899e4472b2b544023e3bf8fdfcc01` |

Both intact, plain accepted exit 0, `nanoda`, `lean-default`, axiom lists `propext`, `Classical.choice`, `Quot.sound`. Both declare Lean `v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; status refused both resolved manifests and comparator configs. Project descriptions mention audits 1584/1620; other posts, timing of audits and ordered manuscript changes not independently verified. [Public tree](https://github.com/benbromhead/alcubierre_metric), [formal notes](https://github.com/benbromhead/alcubierre_metric/tree/main/research/anec/round1/formal) and [releases](https://github.com/benbromhead/alcubierre_metric/releases) did not establish a bundle; recursive API listing returned 403. **Internal only, not publicly replayable.**

Challenge lines 19–64, 103–134, 158–221 match curvature, conserved total/residual, componentwise equation, one smooth domain multiplier and map, complete nowhere-zero affine null tangent, AC timelike competitors and explicit integrability. Wedge 226–237, 247–265, 270–271 vs corner 242–260, 269 give causal WEC vs all-null NEC and the same two endpoint conditions; corner 235–236 is unused. Main wedge 1149, 1387–88, 1724, 1828, 2050, 2265, 2352–2459; corner 1592, 1740–41, 1911–14, 1945, 2119, 2351–57, 2848, 3352, 3511, 3536, 3714–20, 3771–85, 3833–57, 3879, 3918–42 match profiles, pullback and parameter choices. No formal DEC/SEC, extension or realization claim.

| ID | Disposition on this digest only |
|---|---|
| R1 | **Open**: publish immutable challenges first, solutions, resolved pins, comparator, receipts, ordered revisions and replay instructions. Internal definition check above. |
| R2 | **Partial**: §§1,4 units, signs, counts and scales check; R20P2–3. |
| R3 | **Addressed for these witnesses only**: amplitude already fails; derivative diagnostics above. A02 slow variation remains separate. |
| R4 | **Chart scope addressed** in abstract and §3; R20P5 optional. Inextendible witness/no-go remains open; no proper-map claim. |
| R5 | **Addressed**: residual language and full §4 table including unknown; see analytic refinements above. |
| R6 | **Analogue addressed** in §2: different angular extension from A01; no inextendibility certification. |
| R7 | **Partial**: paired non-FRW paper defensible for spacelike WEC and degenerate wave with causal cut, not a new classification. Correct R20P1, P4. |
| R8 | **Open**: human QFT-on-curved-spacetime specialist required. |
| R9 | **Addressed**: no propulsion or shortcut inference. |
| S10a,b,c | **a** FRW merger out of scope; notation and comparison P1/P4. **b** quantitative dictionary P2–3; WEC corner not settled. **c** P05 separate; mathematical chart result, not public replay or physics theorem. |
| S11a,b | **a** historical cosmology comparisons not relied on here, unchecked. **b** Parker–Simon checked above; standalone Simon, Jordan-frame and closed-slice literature unchecked, no disposition for that broader survey. |
| S12a,b,c | **a** This role and calculation only; pairing independently outstanding. **b** tensor checks below and internal ordering above; public package/history open. **c** requests itemized; recheck revisions and retain R8. |

## Attached independent calculation

Run `python3 -` with the following on stdin (standard library, exact rational arithmetic; executed in isolated Python eval). First block tests P1; the identity for all $u$ is algebraic above. Second uses the warped Ricci eigenvalues $a=-3b''/b$, $c=2(1-b'^2)/b^2-b''/b$ and twice differentiates $R=a+3c$ at the even center. Last uses the mixed Ricci matrix in the comment from the conformal Christoffels, $d=B_0'$, $e=B_0''$, $h=h''(s)$, $L=1$. The null off-diagonal squares to zero, so the residual polynomial acts there by its derivative. Rows are **test jets**, not sampled profile extrema: wave, static, overlap, flat transverse tail. Outputs are $(u,f,F,N/Y)$, then $(R,R'',A|R''/R|,\widehat p,\widehat E)$, then $(p_x,N_x,D_{ss})$. This is neither all-point verification nor a Lean certificate.

```python
from fractions import Fraction as q
# H=tanh(4t), u=H^2. N/(dH/dt) from -2F Y - f'' + H f'.
for u in (0,q(1,2),q(3,4)):
    Y=4*(1-u); f=9-4*u; F=f-48*u
    # f'=-8HY; f''=-8(Y^2-8uY)
    print(u, f, F, -2*F+8*(Y-8*u)-8*u)
# Throat in mu=1 units, A=beta=8, b(0)=3/2, b''=1, b''''=-2.
b=q(3,2); A=8; a=-3/b; c=2/b**2-1/b
R=a+3*c; Rpp=-6*(-2/b-1/b**2+2/b**2+2/b**3)
def D(z,h):
    H1=2*h-2*Rpp+R**2/2-2*R*z
    H3=z**2-2*R*z/3+R**2/4-(a**2+3*c**2)/2
    return z-R/2-A*H1/6+A*H3
print(R,Rpp,abs(A*Rpp/R),D(a,Rpp)*b**4/A,-D(c,0)*b**4/A)
# Lens in (s,v,x,y). Mixed Ricci m I + n e_v e_s^T + j e_x e_x^T.
for U,d,e,h in [(3,-1,0,-2),(3,q(-1,2),1,0),(3,q(-1,2),1,-2),(3,0,0,-2)]:
    m,n,j=U*e-3*d*d,-2*U*h,2*U*e
    R=4*m+j; r2=3*m*m+(m+j)**2; beta=q(-1,2)
    def P(z): return z-q(R,2)+beta*(z*z-q(2,3)*R*z+q(R**2,4)-q(r2,2))
    Dss=-n*(1+beta*(2*m-q(2,3)*R))/U**2
    print(P(m+j),P(m+j)-P(m),Dss)
```

Observed:

```text
0 9 9 14
1/2 7 -17 14
3/4 6 -30 14
-4/3 16/9 32/3 189/32 75/16
3/2 0 0
21/32 9/2 0
21/32 9/2 -5
0 0 -4/3
```
