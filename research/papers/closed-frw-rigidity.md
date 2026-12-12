# A two-end scalar calibration for closed FRW rigidity (A07d)

A fourth-order scalar inequality forces the reciprocal scale profile to be a multiple of cosine when a specific boundary expression vanishes at both ends. The key is a derivative identity with a strictly positive coefficient on the square of the first-order defect. The result does **not** exclude positive profiles on shorter intervals unless one adds an endpoint condition on the profile itself.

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

## Closed FRW reading (outside the formal theorem)

For the four-dimensional metric $-dt^2+a(t)^2d\Omega_3^2$ with unit round spatial curvature, impose $a>0$, $d\eta=dt/a$, $v=1/a$. With dots denoting cosmic time, $d/dt=v\,d/d\eta$ gives

$$
H=\dot a/a=-u,\quad X=H^2+a^{-2},\quad Y=\dot H-a^{-2},\quad r=v(\dot Y+4HY).
$$

In the specified anomaly model one **takes** $N$ above to be the classical residual $\rho_{\rm cl}+p_{\rm cl}$ after subtracting the quantum contribution from the Einstein source. Its nonnegativity is a pointwise classical null energy condition, not a premise about an averaged quantum stress tensor. No field content, state or renormalization prescription is inferred from the two free coefficients.

A sufficient endpoint criterion is $a\to\infty$ with $H,Y,\dot Y$ bounded at that end. Indeed $v\to0$, $r\to0$, and bounded $u=-H$ gives $v=O(d)$ by the mean value theorem after continuous extension by zero, where $d$ is distance to the endpoint. Even at a tangent pole $T=O(1/d)$, so $vT$ stays bounded. Every other term in $B$ contains at least one factor $v$ after grouping powers of $vT$, hence tends to zero. This is a sufficient argument, not an automatic consequence of the formal jet hypotheses.

With $v>0$ the conclusion has $h>0$ and $a=1/(h\cos\eta)$, the closed de Sitter profile, possibly restricted to a subinterval. Indeed $t-t_0=h^{-1}\operatorname{artanh}(\sin\eta)$ gives $a=h^{-1}\cosh(h(t-t_0))$. Divergence of $a$ at both ends then forces the full strip. In the usual curvature convention the FRW Ricci components are $R_{tt}=-3(\dot H+H^2)$ and $R_{ij}=(\dot H+3H^2+2/a^2)g_{ij}$. Nullity therefore gives $R_{ab}k^ak^b=-2Y(k^t)^2=0$. Its affine integral vanishes wherever defined; for a complete ray this is saturation of the geometric averaged null condition. Neither geodesic completeness nor a spacetime isometry nor an ANEC integral is a Lean conclusion here.

## Relation to primary work

- [Galloway, *Maximum Principles for Null Hypersurfaces and Null Splitting Theorems*](https://arxiv.org/abs/math/9909158) obtains a totally geodesic null hypersurface from a null line under null completeness and null convergence. [Galloway and Solis, *Uniqueness of de Sitter space*](https://arxiv.org/abs/gr-qc/0703131) use a null line joining conformal infinities in globally hyperbolic asymptotically de Sitter geometry, with vacuum and qualified matter results. Here symmetry is built into the scalar reduction; there is no null line hypothesis, and $N\ge0$ does not simply posit geometric null convergence.
- [Burwig and Easson, *Affine ANEC selects the closed FRW branch for geodesically complete cosmology*](https://arxiv.org/abs/2605.18965) show how positive spatial curvature permits complete classical FRW examples satisfying affine ANEC. The present rigidity depends instead on the strip, the two boundary limits and the signed calibration. It is not uniqueness among closed ANEC cosmologies.
- [Carlson et al., *Future singularities if the universe underwent Starobinsky inflation in the past*](https://arxiv.org/abs/1607.01699) analyze semiclassical backreaction with conformal fields and an $R^2$ term. [Urban and Olum, *Averaged null energy condition violation in a conformally flat spacetime*](https://arxiv.org/abs/0910.5925) distinguish state-dependent from anomalous violations. Fixing the scalar $N$ here neither determines those theories' coefficients nor controls arbitrary state-dependent terms. The comparison concerns the scope of the calibration, not priority.

## Formal record

A07d · `anec-m2-gh-6` · `ClosedRigid.closed_rigid`. Submission **184** proved the root; comparator **146** (plain) and **148** (paranoid) were accepted, both exit 0. Reported axioms: `propext`, `Classical.choice`, `Quot.sound`. Independent audit: AuditH **1111/1180**. The comparator receipts cover the frozen scalar conjunctions, not the geometric interpretation, sufficient endpoint criterion or literature comparisons.

| Artifact | SHA-256 |
| --- | --- |
| Frozen `Challenge.lean` | `33f2db47a6c654ac76e5bd047679f50f022d805f38051c408e2c21863baa4495` |
| Submitted `Main.lean` | `42e3159deaa4f0ddc88fceab636eabf5dd1e56eab0cbc31f0f7cff5f3a671be8` |
