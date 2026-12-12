# P05 — Independent adversarial review: radial trace obstruction

**Verdict: accept the scoped mathematical result; minor editorial revisions recommended.** I found no counterexample to the quantified theorem, no mismatch with the frozen conjunction, and no sign or multiplicity error in the hand reduction. I would not accept a claim of new curvature invariants, a general semiclassical no-go result, or priority on this evidence. The main contribution worth isolating is the signed obstruction **with arbitrary constant coefficient of the derivative term**. The invariant algebra without that term is already very close to published formulas.

## Revision and evidence examined

One manuscript revision only, *A signed angular obstruction for stationary radial Alcubierre profiles*, §§1–6. No earlier draft, subsequent revision or author response is covered. SHA-256:

| Item | Digest |
|---|---|
| `research/papers/radial-trace-obstruction.md` | `8156af88ce9a9f5b93d3adea8cd3639cef8414f34d375d12591050b3c8e31f70` |
| `Challenge.lean` | `58000d582398f62225f7d95e3ded90cd6f60aedf943a4216fc4ce335fef7a7fd` |
| `src/Main.lean` | `33f686992db6bbdd682e6a1ab744cefb6900ed1a31df25fa965c8303d6b73fab` |

I hashed the draft bytes and independently reconstructed both complete texts from read-only `proof_status` for `alcubierre-mode-trace` (91 and 280 lines; remove line-number prefixes, restore final LF). Both hashes match comparator **ID 114**, mode **plain**, status **accepted**, exit **0**, kernels `nanoda` and `lean-default`; challenge integrity reports intact. The definitions before the frozen theorem and the type of `WarpSource.subvacuum_and_source_obstruction` match textually in Main. Attempt **147** records `proved`, zero errors/sorries, `propext`, `Classical.choice`, `Quot.sound`. The `sorry` warning names the challenge statement, not the submitted proof. The stale Mathlib manifest warning does limit reproducibility claims. This is inspection of a recorded acceptance, not a rerun, a paranoid check or verification of the geometric interpretation.

## Independent tensor check

I computed the curvature before choosing a meridian. In the coframe $\vartheta^0=dt$, $\vartheta^1=dx-b\,dt$, $\vartheta^2=dy$, $\vartheta^3=dz$, the only nonclosed form has $d\vartheta^1=b_i\vartheta^0\wedge\vartheta^i$. Solving the torsion and metric equations gives $\omega^0{}_i=\omega^i{}_0=S_{ij}\vartheta^j$ and $\omega^i{}_j=(b_i\delta_{1j}-b_j\delta_{1i})\vartheta^0/2$. From $d\omega+\omega\wedge\omega$, lowering the first index with signature $-+++$, the independent families for transverse $A,B\in\{2,3\}$ are

$$
\begin{aligned}
R_{0101}&=-bb_{xx}-b_x^2+(b_y^2+b_z^2)/4,\\
R_{010A}&=-bb_{xA}/2-b_xb_A,&R_{0A0B}&=-3b_A b_B/4,\\
R_{0i1A}&=b_{iA}/2,&R_{1A1B}&=-b_A b_B/4.
\end{aligned}
$$

The $b\partial_x$ derivative in $dS$ is essential even in a time-independent metric. At $z=0$, $b_z=0$ but $b_{zz}=2p$, so $R_{0313}=p$ survives. With $b_i=2x_i p$ and $b_{ij}=2\delta_{ij}p+4x_ix_jq$ the seven entries of §2 follow. As checks on index positions, $R_{01}=(b_{yy}+b_{zz})/2$, $R_{0A}=-b_{xA}/2$, and $R_{1A}=bb_{xA}/2+b_xb_A$. Ricci contraction gives $R=4F+2Pw$ and $G_{00}=-Pw$. In the bivector contraction the weight of each off-diagonal square is $8$ for $0102$ but $-8$ for $0112,0212,0313$; the Ricci time-space squares have weight $-2$. This reproduces (3), including the terms not proportional to $b$.

I get the following alternative check by collecting the *whole* contractions, with the notation of the draft:

$$
\begin{aligned}
E_4&=16P+32pqw,\\
\frac{3C^2}{16}&=F^2-2FPw+4P^2w^2+3uw(T+2P)^2-3swq^2.
\end{aligned}
$$

Thus the quadratic coefficient in the second line is $4(T+P)^2+4P(T+P)+4P^2-3(T+2P)^2=T^2$. It is **not** necessary or valid to assume $C^2$ itself is positive in Lorentz signature. For the wave operator, $g^{tx}=-b$, $g^{xx}=1-b^2$, $|\det g|=1$. Stationarity removes the mixed terms. On functions of $(s,u)$ the spatial Laplacian is $4s\partial_{ss}+8u\partial_{su}+4u\partial_{uu}+6\partial_s+2\partial_u$; $\partial_x=2x(\partial_s+\partial_u)$. Acting on $U+uA$ gives (4), in particular $[u^2]\Box R=-4(b^2 A')'$, with $A''=8bk+28pj+20q^2$. This calculation is pointwise and does not require continuity of $k$. It certifies nothing about the existence of a quantum stress tensor at that regularity.

## Attempts to break the proof and scope

- The actual order is every wall, every constant $c,e,h$ with $c\ne0$, every real function pair $m,n$, **then** some $s>0$. The samples $0,s,s/2$ are physical points on one sphere; the factor from $u^2$ is $s^2/2$, not $s^2$. All affine terms disappear without derivatives of $m,n$. With $G=b^2A'$ this leaves $c\delta_sD=2s^2[(4/3)c^2T^2-chG']$. Failure everywhere pins $chG$ to zero by monotonicity and both endpoint values. This works even for $h=0$, negative $ch$, oscillating profiles or a discontinuous fourth derivative. It would force $T=0$ everywhere inside. Independently, $A\ge0$ everywhere would pin $bp$ by $(bp)'=A/8+p^2/4$, forcing $b=0$ by the mean value theorem. Hence some $A<0$ and there $T<0$, a contradiction. No integration of a possibly irregular derivative is hidden here.
- **Sign wording (§1):** “reverses for negative $c$” should say *at the existential witness for those coefficients*. It is false as a pointwise rule under $c\mapsto-c$. For the draft's $b=s/(1+s)$ at $s=1$, $T=-1/8$, $A=-5/8$, $A'=1/4$, $A''=7/8$, $G'=9/32$. Thus $\delta_1D=(2c-27h)/48$. With $h=1$ both $c=1$ and $c=-1$ give negative differences; with $h=2c/27$ the difference vanishes there despite scalar drop. This checks the draft's example and defeats any inference from a particular scalar witness.
- A smooth transition exists because the two arguments of $H$ sum to one, so at least one is positive. It realizes the exact $[0,1]$ and $[2,\infty)$ plateaus with tail $-2$. In either interior all curvature terms vanish: no strict inequality on every sphere. Removing nontriviality admits $b=0$; allowing $c=e=h=0$ permits affine cancellation, as does adding a free quadratic coefficient for any $c,e,h$. The wall hypotheses do **not** imply asymptotic curvature decay: $b=1-\sin(s)/s$, smoothly filled in at zero, meets them but $R(s,s)=8\sin s+o(1)$. No asymptotic flatness should be inferred solely from the tail.
- The derivative assumptions are ordinary two-sided `HasDerivAt` at every $s\ge0$ for functions on $\mathbb R$, not smoothness of an arbitrary function of unsquared radius. For **each** $0<a<d$ with unequal endpoint values the slope is nonzero at some $r\in(a,d)$; $-rp(r)^2<-ap(r)^2<0$. At that same squared radius, but on the axis rather than the equator, $G^a{}_b$ splits off the indicated block, eigenvalues $\pm2ip(r)$. `¬ restPossible` rules out even the two real equations with nonzero time component, not a formal classification of a stress tensor. Neither $r$ nor the scalar-drop witness is identified with the trace witness. The independent mode signs at $\theta=\varphi$ follow from $a^2\mp a$ for $0<a<1$ and persist in neighborhoods of that **same** phase. Only positivity of the original mode's period integral is frozen; the displayed value follows by elementary integration. There is no state-to-wall implication.

## Prior work, adverse comparison and recommendation

1. **Closest overlap.** Cite [Rodal, *Gen. Relativ. Gravit.* 55, 134 (2023)](https://link.springer.com/article/10.1007/s10714-023-03182-9), not just the later arXiv date. I checked [arXiv v1, Eqs. (9)–(12), (19)–(23)](https://arxiv.org/html/2512.20738v1#S6): $G=-R$, $r_1=J-R^2/4$ (no extra quarter), $I=C^2$. For constant speed, use $f_{ti}=-vf_{Xi}$ in the laboratory frame, so $v(vf f_{Xi}+f_{ti})=bb_{xi}$ and $vf_i=b_i$. In (23), setting $z=0$ only after differentiation gives the compact Weyl expression above; the transverse Hessian difference and mixed Hessian squares combine to $-3swq^2$ in $3C^2/16$. His chosen shape is specified in (19), but the displayed derivative algebra goes much further than one plot. The $h=0$ projection is a short consequence of those formulas plus a nontriviality argument. [Mattingly et al.](https://arxiv.org/abs/2010.13693) also studied invariants at constant speed. Neither comparison establishes originality of the algebra. What I did not find in these sources is the wave-operator flux and two-endpoint argument giving strict sign somewhere for arbitrary $h$ in the presence of affine additions.
2. **Classical side claims.** [Alcubierre](https://arxiv.org/abs/gr-qc/0009013) supplies the metric. [Lobo–Visser, (11)–(12), Appendix A](https://arxiv.org/pdf/gr-qc/0406083) already supply the density and components: on their travel axis (A14) gives $vf'(r_{\rm phys})/r_{\rm phys}=2p$. [Rodal, §4.2, Fig. 6](https://arxiv.org/html/2512.18008v1#S4.F6) explicitly reports a type-IV axial cut for his Alcubierre example. The mean-value bound and real-block contradiction are useful disambiguations, not an independent case for major novelty.
3. **Apparent conflict worth a note.** [Martín-Moruno–Visser, §3.5, (3.40)–(3.53)](https://arxiv.org/pdf/2102.13551) state a broad type-I result on stationary symmetry axes, but start with a circular block metric. For cylindrical radius $\varrho$ here the Killing one-forms are $K=(b^2-1)dt-b\,dx$ and $Z=\varrho^2d\phi$. Then $K\wedge Z\wedge dK=2\varrho^3(1+b^2)p\,dt\wedge d\phi\wedge d\varrho\wedge dx$, nonzero off-axis arbitrarily near the transition point. Hence no such block form for these Killing directions in a neighborhood, even for a small-amplitude wall with $|b|<1$; see [Babichev–Mazza, Eq. (1)](https://arxiv.org/html/2505.08880v3#S2.E1). This objection does not refute §4.
4. **Physical boundary.** [Asorey–Gorbar–Shapiro](https://arxiv.org/abs/hep-th/0307187) motivate the basis and derivative ambiguity; [Varieschi–Burstein, (3)–(9)](https://arxiv.org/pdf/1208.3706) instead vary a Weyl action and use a Bach tensor, not this trace law. [Hiscock, (17)–(24)](https://arxiv.org/pdf/gr-qc/9707024) and [Finazzi–Liberati–Barceló](https://arxiv.org/pdf/0904.0141) concern reduced-dimensional quantum stress and superluminal horizons, the latter dynamical. Extend the Hiscock pinpoint through (24) for the actual divergence. For the separate cosine example compare [Kuo–Ford, (2.15)–(2.16)](https://arxiv.org/pdf/gr-qc/9304008), vacuum/two-particle interference with the same phase dependence after rescaling. None supplies a physical derivation of this residual for all sources.

The search was targeted, not exhaustive. My recommendation concerns a narrow necessary-condition theorem for the prescribed pointwise equation, with the metric bridge checked by hand only. The editorial cautions do not call for a change to the frozen statement.
