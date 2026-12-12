# A two-end scalar calibration for closed FRW rigidity (A07d)

A fourth-order scalar inequality on a conformal strip $(p,q)\subseteq(-\pi/2,\pi/2)$ forces the reciprocal scale profile to be a multiple of cosine when $\alpha\le0$, a pointwise curvature-coordinate bound $(2\beta+4\alpha)\Xi<3$ holds (automatic for $\beta\le-2\alpha$), the residual null projection is nonnegative, and a specific boundary expression vanishes at both ends. The key is a derivative identity with a strictly positive coefficient on the square of the first-order defect. The result concerns a prescribed unreduced local curvature model—not a quantum state or general ANEC theorem—and does **not** exclude positive profiles on shorter intervals unless one adds an endpoint condition on the profile itself. For the broader FRW synthesis that integrates this calibration with flat rigidity and closed counterexamples, see [the FRW classification draft](frw-classification.md).

## Scalar theorem

Let $\alpha,\beta,p,q$ be real, $-\pi/2\le p<q\le\pi/2$, and $I=(p,q)$. Take four functions $v,u,z,j:\mathbb R\to\mathbb R$ with $v'=u$, $u'=z$, $z'=j$ and $j$ differentiable at every point of $I$. Primes denote ordinary derivatives in $\eta$; no continuity of $j'$ or endpoint regularity is required. Write

$$
C=2\beta+4\alpha,\quad T=\tan\eta,\quad W=u+vT,\quad
\Xi=(u-vT)^2+2v^2T^2+6v^2.
$$

Define the scalar data on $I$ by

$$
\begin{aligned}
X&=u^2+v^2, & Y&=-v(z+v),\\
r&=v^2[-u(z+v)-v(j+u)]-4vuY,\\
N&=-2(1-CX-2\alpha Y)Y+2\alpha r',\\
Q&=-\tfrac13 vu^3-v^3u-(T^3/3+T)v^4,\\
B&=2\alpha r+2(vu+Tv^2)+2C Q.
\end{aligned}
$$

**Theorem (`ClosedRigid.closed_rigid`).** Assume

$$
\alpha\le0,\qquad C\Xi<3\ \text{and}\ N\ge0\ \text{pointwise on }I,
\qquad \lim_{\eta\downarrow p}B(\eta)=\lim_{\eta\uparrow q}B(\eta)=0.
$$

Then $W=Y=0$ on $I$, and there is a real constant $h$ such that $v(\eta)=h\cos\eta$ throughout $I$. Each of the following separately implies $v\equiv0$ on $I$:

- $q<\pi/2$ and $\lim_{\eta\uparrow q}v(\eta)=0$;
- $p>-\pi/2$ and $\lim_{\eta\downarrow p}v(\eta)=0$.

The root theorem also asserts two unconditional algebraic facts:

1. For all real $\alpha,\beta,h$, the jets $(h\cos\eta,-h\sin\eta,-h\cos\eta,h\sin\eta)$ give $N=0$ for every real $\eta$, and $B=0$ wherever $\cos\eta\ne0$.
2. For all real $\alpha,\beta,a,b,t$, if $C\le0$ then $C[(b-at)^2+2a^2t^2+6a^2]<3$.

In particular the bound is automatic for $\beta\le-2\alpha$. Otherwise it is a strict, pointwise hypothesis in the chosen conformal coordinate, not a bound on $X$ alone. No uniform gap is assumed.

## Proof

Since $\cos\eta>0$ on $I$, $T'=1+T^2$. The jet assumptions make $r$ differentiable and give $r=v^2Y'-4vuY$. First,

$$
(vu+Tv^2)'=u^2+vz+(1+T^2)v^2+2Tvu=W^2-Y.
$$

For the quartic correction, differentiation gives

$$
Q'=-v(u^2+v^2)z-\tfrac13u^4-3v^2u^2
 -(1+T^2)^2v^4-4(T^3/3+T)v^3u.
$$

Subtracting $XY=-v(u^2+v^2)(z+v)$ cancels $z$. The remaining polynomial factors as

$$
-3(Q'-XY)=u^4+6v^2u^2+4(T^3+3T)v^3u+3(T^4+2T^2)v^4
=(u+vT)^2\Xi.
$$

Thus the same $2\alpha r'$ term occurs in $B'$ and $N$, and

$$
\boxed{B'=N+\tfrac23(3-C\Xi)W^2-4\alpha Y^2.}
$$

All three summands are nonnegative. The mean value theorem on compact subintervals makes $B$ nondecreasing. Each interior value lies between the two one-sided limits, so $B\equiv0$. Consequently $B'=0$ pointwise. Strict positivity of $3-C\Xi$ forces $W=0$; replacing the strict inequality by a weak one would lose this inference at equality. Differentiating $W=0$ yields $0=z+uT+v(1+T^2)=z+v$, hence $Y=0$ even for $\alpha=0$. Also $(v/\cos\eta)'=W/\cos\eta=0$, proving the cosine form by connectedness. At either endpoint strictly inside the cosine strip the corresponding limit of $v$ is $h$ times a positive cosine, so a zero limit forces $h=0$.

For the stated jets, $z+v=j+u=0$, so $Y=r=r'=N=0$ globally. Where cosine is nonzero, $u=-vT$ cancels both $vu+Tv^2$ and $Q$. The last assertion follows because the bracket multiplying $C$ is nonnegative. This proves all three parts.

## Nonvacuity and the role of the ends

For the cosine family, $\Xi=6h^2$ on $I$: the first two terms contribute $6h^2\sin^2\eta$, the last $6h^2\cos^2\eta$. Thus for $\alpha\le0$ every $h>0$ works if $C\le0$, and $0<h<1/\sqrt{2C}$ works if $C>0$. In particular the full strip admits nonzero examples. The same examples restricted to $(-\pi/4,\pi/4)$ still have both $B$ limits zero but both $v$ limits equal to $h/\sqrt2$. The boundary conditions on $B$ do not imply vanishing of $v$ at an interior end.

If $q-p<\pi$, at least one end is interior to the strip. Requiring $v\to0$ there excludes a nonzero solution; requiring it at both ends suffices without knowing which end is interior. Without positivity the identically zero solution remains. The theorem neither derives the interval placement nor assumes $v>0$.

**Sharpness and boundary-condition tests (analytical, outside the formal theorem).**

- *One boundary limit is insufficient:* on $(0,\pi/4)$ with $v\equiv1$ and $\alpha=\beta=0$, one has $N=2\ge0$, $C\Xi=0<3$, and $\lim_{\eta\downarrow0}B=0$, yet $B=2T$ fails the right-end limit and $W=T\ne0$.
- *Dropping the bound $C\Xi<3$ entirely fails:* on $(-\pi/4,\pi/4)$ with $v\equiv1$, $\alpha=0$, $\beta=3/8$, one gets $N=1/2>0$ and $B=\tfrac12 T(1-T^2)\to0$ at both ends, yet $W=T\ne0$ (here $C\Xi=\tfrac94 T^2+\tfrac92\ge9/2$).
- *Strictness vs. weak inequality:* replacing $C\Xi<3$ by $C\Xi\le3$ loses the direct algebraic inference from $B'=0$, though analytically the weak bound still appears to force $W=0$. On any open patch where $W\ne0$, monotonicity still gives $B\equiv0$, $C\Xi\equiv3$, and $\alpha r\equiv0$ (since $\alpha<0$ forces $Y\equiv0$ there). Shrinking to a subinterval where $vT\ne0$ and factoring $Q=-\tfrac13 vW(u^2-uvT+v^2T^2+3v^2)$ yields $C(u^2-uvT+v^2T^2+3v^2)=3$. Subtracting from $C\Xi=3$ forces $u/v=2T+3/T$, hence $v=K\sin^3\eta/\cos^2\eta$ ($K\ne0$), for which $\Xi=3K^2T^4(T^2+3)$ is nonconstant—contradicting $C\Xi\equiv3$. This analytical argument is not part of `ClosedRigid.closed_rigid`.
- *Regular-end amplitude corollary:* if $v\to0$ at **both** ends of $I$ and $M:=\sup_I X<\infty$, then for every $m>\sqrt{M}$ one has $|(\arcsin(v/m))'|=|u|/\sqrt{m^2-v^2}\le1$; integrating from the nearer endpoint (distance $\le\pi/2-|\eta|$) and letting $m\downarrow\sqrt{M}$ gives $|v|\le\sqrt{M}\cos\eta$, hence $|vT|\le\sqrt{M-v^2}$ and $|u|\le\sqrt{M-v^2}$, so $\Xi\le4(M-v^2)+2(M-v^2)+6v^2=6M$ (attained on the cosine family). Thus when $v\to0$ at both ends with bounded $Y,\dot Y$, the uniform bound $CM<1/2$ (and in particular $\beta M<1/4$ for $\alpha\le0$) suffices to imply $C\Xi<3$ and $B\to0$. This is an analytical corollary using extra endpoint hypotheses, not a pointwise replacement of $\Xi$ by $6X$ in the Lean statement.

## Closed FRW reading (outside the formal theorem)

Adopt signature $(-+++)$, $R_{bd}=R^a{}_{bad}$, $\Box=\nabla^a\nabla_a$, and units $8\pi G_{\rm N}=1$ ($\hbar=c=1$, $\ell_P^2=G_{\rm N}$ when restoring scales). For the four-dimensional metric $-dt^2+a(t)^2d\Omega_3^2$ with unit round spatial curvature, impose $a>0$, $d\eta=dt/a$, $v=1/a$. With dots denoting cosmic time, $d/dt=v\,d/d\eta$ gives

$$
H=\dot a/a=-u,\quad X=H^2+a^{-2},\quad Y=\dot H-a^{-2},\quad U=Y+2X,\quad r=v(\dot Y+4HY).
$$

Consider the prescribed local curvature tensor $T^Q=-\tfrac\alpha6 H^{(1)}-\beta H^{(3)}$ with

$$
H^{(1)}_{ab}=2\nabla_a\nabla_b R-2g_{ab}\Box R+\tfrac12 g_{ab}R^2-2RR_{ab},\qquad
H^{(3)}_{ab}=R_a{}^c R_{cb}-\tfrac23 RR_{ab}-\tfrac12 g_{ab}R_{cd}R^{cd}+\tfrac14 g_{ab}R^2,
$$

and define the **residual tensor** $D=G-T^Q$. The mixed Ricci eigenvalues are $\lambda_t=3(X+Y)$ and $\lambda_s=3X+Y$ (triple), with $R=6U$, $f=1-2\alpha U$, and $F=f-2\beta X=1-CX-2\alpha Y$. In this model one obtains

$$
D_{tt}=3X-3\beta X^2+\alpha(3YU-6H\dot U),\qquad
D_{ab}k^a k^b=N(k^t)^2 \quad\text{for any null }k^a,
$$

with conservation $\dot D_{tt}+3HN=0$ holding identically without dividing by $H$. Thus $N\ge0$ is the pointwise **residual** null energy condition for $D$, not a premise about an averaged quantum stress tensor or a realized matter species. Moreover, the trace $\operatorname{tr}T^Q=\alpha\Box R-\beta E_4/2$ ($E_4=2R^2/3-2R_{ab}R^{ab}$) does not determine a conserved traceless isotropic radiation term $\rho_{\rm rad}=K/a^4$, $P_{\rm rad}=K/(3a^4)$; adding such a term to $T^Q$ shifts the actual residual null projection to $N-4K/(3a^4)$, so even arbitrarily small $K>0$ breaks residual NEC on the cosine profile. Conversely, $N\ge0$ is not geometric null convergence in disguise: locally at $\eta=0$ with $\alpha=-1,\beta=2,v=1-\eta^2+\eta^4$, one has $C=0$, $Y=1$ (hence $R_{ab}k^ak^b=-2(k^t)^2<0$), $r'=-16$, and $N=26>0$.

A sufficient endpoint criterion is $a\to\infty$ with $H,Y,\dot Y$ bounded at that end. Indeed $v\to0$, $r\to0$, and bounded $u=-H$ gives $v=O(d)$ by the mean value theorem after continuous extension by zero, where $d$ is distance to the endpoint. Even at a tangent pole $T=O(1/d)$, so $vT$ stays bounded. Every other term in $B$ contains at least one factor $v$ after grouping powers of $vT$, hence tends to zero. This is a sufficient argument, not an automatic consequence of the formal jet hypotheses.

**Strip achronality, completeness, and energy scales.** With $v>0$ the conclusion has $h>0$ and $a=1/(h\cos\eta)$, the closed de Sitter profile, possibly restricted to a subinterval. Indeed $t-t_0=h^{-1}\operatorname{artanh}(\sin\eta)$ gives $a=h^{-1}\cosh(h(t-t_0))$. On the full unit round sphere $S^3$, any strip $(p,q)\subseteq(-\pi/2,\pi/2)$ has conformal length $L=q-p\le\pi$, which already makes every interior great-circle null segment achronal (its conformal duration $\Delta\eta<\pi$ equals spherical distance, while timelike paths cover strictly less distance). Thus the strip imposes a causal restriction, but **not** geodesic completeness: with affine normalization $a\,dt/d\lambda=1$, null affine length is $\lambda=h^{-2}\tan\eta+\mathrm{const}$, which is finite at any interior cut ($p>-\pi/2$ or $q<\pi/2$), where the solution smoothly extends to the full cosine. Divergence of $a$ at both ends forces the full strip $(-\pi/2,\pi/2)$, on which the full spherical spacetime is geodesically complete (and hence smoothly inextendible by a convex-normal-neighborhood boundary argument). In the usual curvature convention the FRW Ricci components are $R_{tt}=-3(\dot H+H^2)$ and $R_{ij}=(\dot H+3H^2+2/a^2)g_{ij}$, so $R_{ab}k^ak^b=-2Y(k^t)^2=0$. Its affine integral vanishes wherever defined; only on the full strip does this yield saturation of geometric ANEC along a two-sided complete achronal null line. Neither geodesic completeness nor a spacetime isometry nor an ANEC integral is a Lean conclusion here.

On a positive cosine solution ($X=h^2$, $Y=0$, $\Xi=6h^2$, $Ch^2<1/2$), one has $f=1-4\alpha h^2\ge1$ and $F=1-Ch^2>1/2$. Each tensor is proportional to $-d\,g$ with $d_G=3h^2$, $d_{T^Q}=3\beta h^4$, and $d_D=3h^2(1-\beta h^2)$; hence NEC is saturated for all three, WEC and DEC hold iff $d\ge0$, and SEC holds iff $d\le0$. Matching only the conformal trace to $(n_s,n_M,n_v)$ real scalars, Majorana fermions, and vectors gives $(\alpha,\beta)=\frac{\ell_P^2}{360\pi}(n_s+3n_M-18n_v,\,n_s+11n_M/2+62n_v)+(\Delta\alpha,0)$, where $\Delta\alpha$ is a finite $R^2$ counterterm. With $\Delta\alpha=0$, every nonempty field list satisfies $\alpha/\beta\ge-9/31$, hence $C\ge26\beta/31$ and $\beta h^2<31/52$, so every admitted positive cosine requires a nonzero residual fraction $1-\beta h^2>21/52$; the pure anomaly de Sitter branch ($\beta h^2=1$) requires $\alpha/\beta<-3/8$, outside the unshifted free-field list. Arbitrarily small curvature amplitudes with vanishing covariant curvature derivatives ($\nabla\mathrm{Riem}=0$) survive as $h\to0$, saturating rather than violating ANEC.

## Relation to primary work

- [Gao and Wald, Corollary 1](https://arxiv.org/abs/gr-qc/0007021) establish visibility of compact Cauchy surfaces under global hyperbolicity, null completeness, geometric null convergence, and **null genericity** (which de Sitter space fails); [Leblond, Marolf and Myers, §5.2](https://arxiv.org/abs/hep-th/0202094) explicitly compare spherical conformal height against the $\pi$ threshold (square de Sitter vs. taller generic diagrams). The classical height threshold itself is not new; the distinction here is replacing geometric null convergence by the fourth-order residual inequality $N\ge0$.
- [Galloway, *Maximum Principles for Null Hypersurfaces and Null Splitting Theorems*](https://arxiv.org/abs/math/9909158) (Theorem 4.1) obtains a totally geodesic null hypersurface from a null line under null completeness and geometric null convergence. [Galloway and Solis, *Uniqueness of de Sitter space*](https://arxiv.org/abs/gr-qc/0703131) (Theorems 1.2 and 4.1) use a null line joining conformal infinities in globally hyperbolic asymptotically de Sitter geometry with positive $\Lambda$ (vacuum or restricted matter satisfying DEC, trace sign near infinity, null saturation forcing vanishing, and falloff) to identify an **open subset** of de Sitter containing a Cauchy surface (global identification requires extra assumptions such as maximal vacuum development). Here symmetry is built into the scalar reduction; while the strip $L\le\pi$ on $S^3$ already enforces achronality of great-circle null paths, the theorem does not posit geometric null convergence, completeness, or vacuum/DEC matter.
- [Folkestad and Hernández-Cuenca, Theorems 1–2](https://arxiv.org/abs/2106.09037) give a close classical conformal comparison: on the full strip the metric is $g=(\cos\eta/v)^2 g_{\rm dS,unit}$, and bounded $C^2$ $\log(\cos\eta/v)$ together with geometric null convergence already forces constant rescaling. A07d instead controls the derivative-dependent residual $N$ via the two-end boundary limit without assuming either geometric null convergence or a two-sided bound on $\log(\cos\eta/v)$.
- [Burwig and Easson, *Affine ANEC selects the closed FRW branch for geodesically complete cosmology*](https://arxiv.org/abs/2605.18965) show how positive spatial curvature permits complete classical FRW examples satisfying total affine ANEC. The present rigidity depends instead on the strip, the two boundary limits, and the signed calibration; it is not uniqueness among closed ANEC cosmologies.
- [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) (*Phys. Lett. B* 91, 99, 1980), [Fischetti, Hartle and Hu](https://doi.org/10.1103/PhysRevD.20.1757) (*Phys. Rev. D* 20, 1757, 1979), [Anderson](https://doi.org/10.1103/PhysRevD.28.271) (*Phys. Rev. D* 28, 271, 1983; 29, 615, 1984), and [Cesar e Silva and Shapiro](https://arxiv.org/abs/2402.18785) (*Phys. Rev. D* 110, 043540, 2024) study trace-anomaly-driven nonsingular FRW cosmologies and bounces. In our convention the $\beta=0$ trace equation $\operatorname{tr} D=-R-\alpha\Box R=\alpha(\ddot R+3H\dot R-\alpha^{-1}R)$ identifies the scalaron mass-squared as $M^2=-1/\alpha$; thus the A07d regime $\alpha<0$ corresponds to the non-tachyonic Starobinsky sign ($M^2>0$), contrasting with the tachyonic $\alpha>0$ rigidity regime of [A09b](frw-classification.md).
- [Carlson et al., *Future singularities if the universe underwent Starobinsky inflation in the past*](https://arxiv.org/abs/1607.01699) analyze semiclassical backreaction with conformal fields and an $R^2$ term; [Hawking, Hertog and Reall](https://arxiv.org/abs/hep-th/0010232) fix the closed-slice radiation constant by Euclidean regularity; [Urban and Olum, *Averaged null energy condition violation in a conformally flat spacetime*](https://arxiv.org/abs/0910.5925) distinguish state-dependent from anomalous violations; [Parker and Simon](https://arxiv.org/abs/gr-qc/9211002) reduce semiclassical equations perturbatively in $\hbar$ (dividing by $\dot a$), whereas the present unreduced calibration retains all fourth-order terms without dividing by $H$. Fixing the scalar $N$ here neither determines those theories' coefficients nor controls arbitrary state-dependent terms. The comparison concerns the scope of the calibration, not priority.

## Formal record

A07d · [`anec-m2-gh-6`](../proofs/anec-m2-gh-6/) · `ClosedRigid.closed_rigid` ([Challenge.lean](../proofs/anec-m2-gh-6/Challenge.lean), [Main.lean](../proofs/anec-m2-gh-6/src/Main.lean), [receipts.json](../proofs/anec-m2-gh-6/receipts.json)). Submission **184** proved the root; local comparator runs **146** (plain: `nanoda`, `lean-default`) and **148** (paranoid: adds `leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`) were recorded accepted, both exit 0. Reported axioms: `propext`, `Classical.choice`, `Quot.sound`. Declared toolchain: Lean 4.35.0, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` (with the historical manifest `inputRev` vs. `rev` warning documented in [proofs.md](../proofs.md)). Internal swarm-board audit posts (**AuditH 1111, 1180**) are internal cross-checks only, **not** comparator receipts or independent human review. The comparator receipts cover the frozen scalar conjunctions only—not the geometric interpretation, sufficient endpoint criterion, weak-bound or amplitude-bound remarks, or literature comparisons. No independent external clean replay (see [replay instructions](../proofs.md)) and no human specialist review in quantum field theory on curved spacetime have been completed.

| Artifact | SHA-256 |
| --- | --- |
| Frozen `Challenge.lean` | `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495` |
| Submitted `Main.lean` | `42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` |
