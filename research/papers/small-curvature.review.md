# Referee report: Achronal null energy at arbitrarily small Ricci curvature in a conformal-anomaly model

**Verdict: PUBLISH as a mathematical result about the specified local tensor law.** No fatal or major defect, and no mandatory mathematical correction. I would not endorse a claim to have refuted semiclassical achronal ANEC. The abstract and §7 correctly stop short of that claim. The substantive contribution is making the *remainder* nonnegative on the entire null cone while controlling the global domain and keeping a complete line. The negative geometric average alone would not warrant publication.

**Reviewed version.** `research/papers/small-curvature.md`, SHA-256 `076796168de6ba8ef44c1aca3a98c8b64fa0afb0247fd7ddafa6f6100f22ebb7`. Locations below refer to this version.

## Formal evidence and scope (§§2, 8)

I used read-only `proof_status` on `anec-wgh-full`. I compared the locked definitions with the paper and the final application in `src/Main.lean:4509–4572`. I independently hashed the returned source text (removing the status display's line numbers for the challenge). Both digests match both receipts and the paper:

- `Challenge.lean`: `7076a5525346ce4eeac102190d29a188ac9f2ad2d2fec542174da2b8feb94242`; challenge integrity intact.
- `src/Main.lean`: `af321310a20b70abbb5060efa8ec73ca2f0ee371211e24f07a839d97defca907`.
- **#139** plain, **#140** paranoid: each `accepted`, exit code `0`. The verified root is `MasterConjecture.wgh_full`; the recorded axioms are `propext`, `Classical.choice`, `Quot.sound`. These are existing local receipts, not a fresh replay or a public artifact.

The locked statement (`Challenge.lean:271–272`) is, for **each** $a<0$, $b>3|a|/4$, $c>0$, the negation of `MC (T_anom a b) (fun g S => A_small a b c g S ∧ A_gh g S)`. Expanding `MC` (187–191) classically gives exactly the existential failure in §2. The witness may depend on $c$. In particular:

- Lines 19–64, 158–182 and 199–221 fix the curvature signs, require a smooth Lorentzian chart with timelike first-coordinate differential, a global conformal representation, both conserved symmetric smooth sources, all components of the field equation and all null directions for the classical NEC. The radiation/FRW definitions elsewhere in the file are **not** hypotheses. The map need not be onto Minkowski space.
- Lines 228–236 quantify over real generalized eigenpairs with nonzero vector, not a positive-definite Ricci norm. Lines 242–260 require both bounded-time endpoint implications for locally absolutely continuous future causal curves, not inextendibility of the spacetime.
- Lines 104–134 and 187–191 require a nonvanishing null affine tangent on the whole real parameter line, no future timelike joining segment, and integrability of the **total** contraction before testing its sign. No nonintegrable-integral convention or completeness of neighboring rays is used. The proof's final contradiction uses the integrability and strict negativity separately. Neither the additional §7 classification nor a quantum interpretation is certified by this declaration.

## Attempts to break the construction

**§3.1, normalization and conservation — passes.** Constant multiplication by $m>0$ leaves the connection, covariant Ricci and $G$ unchanged, divides each covariant $H$ by $m$, and divides relative Ricci eigenvalues by $m$. Thus $(-1,b/m)$ is correct. In $\operatorname{div} H^{(1)}$ the commutator contributes $+2\operatorname{Ric}(\nabla R,\cdot)$. For $H^{(3)}$, contracting the conformally flat Schouten Codazzi identity with $R^{ik}$ gives $(R_j{}^k R_{,k}-R R_{,j})/6$, canceling the two remaining terms. This would not follow from the contracted Bianchi identity alone on an arbitrary background.

**§§3.2–3.3, signs and nonuniform null directions — passes.** An independent simplification with $U=e^{-2W}$ and $N=B+A^2$ gives

$$
\begin{aligned}
P&=-2C+U(2D^2N-12A\,DN+12A^2N-4dCA^2),\\
Q&=-2A+U(2DN-4dAB).
\end{aligned}
$$

Indeed $Dr=-6U(DN-2AN)$, $C+J=2N-A^2$ and $J-2N=-B$. This checks the delicate cancellation of $d$ at quadratic order in $P$, but not in $Q$. Substituting $N=F+(4\gamma+1)F^2+O(F^3)$ gives $P/F^2\to4d-3$ and $Q/F^2\to-(2d-3/2)$ at the chosen midpoint. For $n=(1,z^2/2,z,0)$ in $(s,u,x,y)$, $z=-(\log f)'$ isolates $QL$ and $|z|\to\infty$ tests $P$. Thus checking just the axis could miss a wrong sign. The exact split, the Taylor bound $M_3 F/6\le\min(p_0,q_0)/2$ and $L<0$ handle both tests simultaneously. The singular logarithmic derivatives are never used at the edges, where the smooth original jets vanish. The proof needs the strict parameter inequality, not uniformity as $d\downarrow3/4$.

**§§4.1–4.3, closing graphs and escape — passes.** At $\rho_+=0$ one has $s>-3/2$, so no singular denominator occurs. At $s<-2$, where $H_\rho$ has the inconvenient sign, $\rho_s=0$. The estimate $e^{-1/v}\le24v^4$ yields $\rho_x^2\le4\rho$; $r^2|\Phi'|\le1$ makes $H_\sigma+2\rho H_\rho^2\le0$. Reflection preserves the required sign. Where one graph alone vanishes the width remains positive; the inverse for $\xi$ fails only when $qe^x=1$, excluded from $V$.

Subtracting $A_+A_-((h_+)_x-(h_-)_x)^2$ from the upper bound on $\eta^{-1}(dT,dT)$ in §4.2 gives its exact value. Both gap differentials are nonnegative on the future cone by completing the square; hence the timelike $dT$ is strictly positive there away from zero.

A direct global check avoids any ambiguity about the endpoint definition: for **every** ambient future causal segment whose endpoints $p,q$ lie in $V$, monotonicity of $u-h_\pm$ implies $u-h_-\ge(u-h_-)(p)>0$ and $h_+-u\ge(h_+-u)(q)>0$ throughout. Thus $V$ is causally convex and each causal diamond equals its compact Minkowski diamond; strong causality is inherited. The stronger specified clock condition also works: bounded future $T=s+\Lambda$ bounds each nondecreasing summand on a future tail; bounded $u$ then bounds $t$, which controls spatial variation. The positive lower gap and bounded $\Lambda$ bound the upper gap away from zero. Interchanging gaps and reversing time proves the past assertion. There is no hidden timelike edge.

**§5, smallness — passes even against a defective Ricci operator.** The second derivatives of $F^2$ cost at most $4(2\varepsilon M)^2$, covered by the stated $K$. The Cartesian Ricci estimate is $6\delta+10\delta^2\le16\delta$, hence the row bound $64\delta$; the scalar estimate is $24(\delta+\delta^2)\le48\delta$. Independently, raising an index on the displayed Ricci form gives eigenvalues $-U(J+2C)$ on $p^\sharp$ and $-UJ$ on its orthogonal complement up to a square-zero term there (flat sharp). The null rank-one part need not be diagonalizable. The test is therefore not passed by having no real spectrum, and the component estimate controls more than the test requires. Scaling by $m$ cancels the factor $|a|$ and leaves $d$ multiplying the normalized spectral bound.

**§§6–7, affine measure, sign and neighboring rays — passes.** A constant metric rescaling does not require a new affine normalization. The two tangent factors and the Jacobian leave $e^{-2w_0}$, giving $2\int\psi\psi''=-2\int(\psi')^2<0$; only the derivative, not $\psi$, needs compact support. Strict increase of $u$ on any future timelike segment excludes every joining pair. As a separate sign check let $I=\int(f')^2 ds>0$. The total integral is $-2\varepsilon^2 I+O(\varepsilon^3)$; the remainder integral is $(8d-6)\varepsilon^2 I+O(\varepsilon^3)$ since $\int f^2 L=-2I$. Equivalently the integrated affine Hessian vanishes, the leading Ricci-square contraction integrates to $4\varepsilon^2\int((f')^2+ff'')=0$, and $\int R R_{kk}\,d\lambda=-12\varepsilon^2I+O(\varepsilon^3)$ in normalized units. This gives the same coefficient directly from §3.2.

On $V$, bounded $w$ makes affine completeness equivalent to the entire flat line being present. Bounded $u$ then forces constant $u,x,y$; the two tail limits force $u=0$, and exactly $x<\log 2$ survives. The $\partial_u$ rays instead have finite affine length. The scale check also survives: $\Gamma^i_{xx}\partial_i r=A Dr$, so $(D^2r-A Dr)/r\to1$. Small amplitude is not a long-wavelength limit.

## Novelty and publication notes

I found no prior demonstration of this conjunction in the primary works checked. This is a limited comparison, not a priority guarantee.

- [Graham–Olum, Condition 1 and §I](https://arxiv.org/pdf/0705.3193) concern the full source in semiclassical gravity. [Urban–Olum, §§III and V](https://arxiv.org/pdf/0910.5925) already give conformal-vacuum anomalous violation, explicitly on a prescribed background; [their later Eq. (22)](https://arxiv.org/pdf/1002.4689) asks for a state and a classical source. [Folkestad–Hernández-Cuenca, Eqs. (2.3), (3.1)](https://arxiv.org/pdf/2106.09037) supply the underlying null-curvature transformation. None of these facts supplies this paper's NEC remainder.
- A concrete test of the closest apparent shortcut: at $w=\tau\omega$ the linear classical tensor is $-2\tau(\partial_i\partial_j-\eta_{ij}\Box_\eta)(1+a\Box_\eta)\omega$. For Urban–Olum Eq. (37), write $\omega=(A_0+B_0x^2/r^2)e^{-(u^2+v^2+x^2+y^2)/r^2}$. On $u=y=0$ the quantity $(1+a\Box_\eta)\omega$ is the Gaussian times a polynomial in $X=x/r$ with $X^4$ coefficient $4aB_0/r^2$. For $aB_0\ne0$ choose $X$ where it is nonzero. Its $v$-second derivative has opposite signs at $v=0,r$. Thus at sufficiently small nonzero amplitude this Gaussian fails the all-direction remainder NEC, even if tuned on the central ray. In contrast the present pulse satisfies $\Box_\eta F=F$ in normalized units. The graph construction controls precisely the troublesome exponential mode.
- [Flanagan–Wald](https://arxiv.org/pdf/gr-qc/9602052) use reduction of order, a long-wavelength regime and transverse averaging for their positivity result. [Kontou–Olum, §II, Theorem 1](https://arxiv.org/pdf/1507.00297) require null convergence, a tube and a different field; their uniform-negativity exclusion is not a claim about one line here. [Calzá–Casalino–Sebastiani, §2](https://arxiv.org/pdf/2205.03329) and [Mehdizadeh–Ziaie–Lobo, §II](https://arxiv.org/pdf/2509.04049) use trace-anomaly constraints in static wormhole models, not this prescribed full local tensor and arbitrary-tolerance chart theorem.

**Minor, §§2 and 7, immediately after the tensor definition or the Urban–Olum comparison.** Add the coefficient dictionary to prevent a physical misreading. In [Urban–Olum, Eqs. (28)–(32)](https://arxiv.org/pdf/0910.5925), their $H=-H^{(3)}$, $I=H^{(1)}$, so their scalar prescription has $a=\gamma_{\rm UO}=-2\beta_{\rm UO}=b>0$, **outside** the theorem. Here $\operatorname{tr}T^Q=a\Box R-bE_4/2$ on conformally flat metrics, with $E_4$ the Euler density. The first coefficient can shift under a finite $R^2$ term; see [Flanagan–Wald, (2.8)–(2.9)](https://arxiv.org/pdf/gr-qc/9602052) and [Asorey–Gorbar–Shapiro, (12)–(15)](https://arxiv.org/pdf/hep-th/0307187). Neither a particular field prescription nor state realization follows from the sign range.

**Minor, §7, opening sentence.** Prefer “isometric embedding onto a proper open subset” to avoid reading “proper” as a property of the inclusion map. At $s=x=y=0$ the closed ambient segment $0\le u\le h_+(0,0)$ has noncompact preimage missing the upper endpoint. This is a genuine extension, not a proper map.

**Reproducibility, §8.** The local-only qualification is accurate. If independent replay is offered at publication, supply immutable sources and the pinned toolchain/dependency manifest with the receipts. The identifiers alone do not enable replay; the analytic proof in §§3–6 does not depend on the availability of such an archive.
