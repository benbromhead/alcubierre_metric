# A04 · Independent correctness review

**Agent verdict: mathematical argument sound for the stated local law; revision and submission hold.** I agree with the first report on the existence proof, not with treating its publication recommendation as clearance. The result is an unreduced ODE construction, not a new ANEC sign theorem or a state of a unitary field theory. Human QFT-on-curved-spacetime review remains mandatory. No proof job or external submission performed.

**Evidence, SHA-256.** [Draft](open-vacuum-bounce.md) `1e4a20e6f53ef1f902da5275b3144ae36ef29e8f0a5f4e437727c2c690f913d8` (23,486 bytes); [first report](open-vacuum-bounce.review.md) `6c0f8804cedf5267663331471f28e3cb2bf9b0001c28f6d77ee94500e4f49bc0`; [register](../../DISCOVERIES.md) snapshot `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a` (lines 40–89, 102, 111, 133, 399, 407). Both paper and first report enter the recorded path history at `09bb91e`; this is the **same** draft as before, not a corrected revision. [Synthesis](frw-classification.md) `0be3e7357931d4e70cc8dffb57c80a6fb8630049373962185ca4db05137d4efc` supplies comparison notation, not A04 evidence. Numbered references [1]–[8] below follow the draft.

## Proof audit and attempts to break it

| Symbol here | Meaning |
|---|---|
| $r,\sigma,s$ | $\beta/\alpha>0,\sqrt{-\alpha},t/\sigma$ |
| $U,D,E,A$ | $\sigma^2/a^2,\sigma^2 X,\sigma^2Y,\sigma^2R/6$ respectively; $A=2D+E$ |
| $d,U_b$ | $\Lambda\sigma^2/3$ and the initial value of $U$ at a quartic minimum |
| $f,\mathcal F$ | $1-\alpha R/3, f-2\beta X$; not the ODE right side $F$ |

**§§3–4.** In the orthonormal coframe $dt,a\,dx,ae^xdy,ae^xdz$, the spatial sectional curvature of the unit slice is $-1$; spacetime curvature components $R_{0i0i}=-(\dot H+H^2)$ and $R_{ijij}=H^2-a^{-2}$ ($i\ne j$) give the covariant Ricci entries used below. For a time scalar the spatial Hessian is $-H\dot R$ in each direction. The sign in the time entry of the Ricci square is negative. Both residual components in (6), the off-shell constraint derivative, (9) and (10) pass the independent calculation below. At $h=p=q=0,U=1$, $L=r$, $q'=2r+1$: the spatial equation really is needed. For example $h=p=q=0,U\equiv1$ would preserve the density constraint forever but fails that equation. Smooth uniqueness plus reversal gives parity; integrating the cubic leading term of $h$ gives the quoted quartic coefficient.

A first return to $h=0$ contradicts (9) since $0<U<1$ there. The bound $rh^3\le3V$ controls the cubic in $2q$ by $4CT$; the cube depends on the target horizon, not the exit time. The clamp need only be Lipschitz. No circular tail estimate: $hV\ge m$ gives $1/V\le h/m$ before using $U'=-2hU$. Integrating (10) controls the squared term by $6V(1)+6C\int_1^\infty U^2$; bounded $q,q'$ then exclude spikes of $p$ and nonvanishing intervals of fixed-sign $q$ as in §6. The positive root of $x+rx^2=r$ is correct. This does not by itself prove convergence of $ae^{-h_*|s|}$.

**§5, S04a.** There is no hemisphere or finite-time excision. $w=e^{-x}$ covers the full upper half-space. The bounded conformal strip is not a metric extension across an affine endpoint. On any future timelike segment $(\eta-x)'>0$ a.e., even with transverse motion; this excludes shortcuts. The affine measure is $a\,dt$, not $dt/a$; (13) bounds the absolute integral by $4(C_P+1)e^c/(c\sigma^2)$. Both endpoint terms vanish separately.

Stronger **analytic** check: for any affine geodesic with spatial projection $z$ in the unit hyperbolic metric $\gamma$, $a^2 z'$ is parallel along $z$ by the spatial geodesic equation (here primes denote affine derivatives only). Thus $P_0=a^2|z'|_\gamma$ is constant, $(t')^2=P_0^2/a^2-g(c',c')$, and both speeds are bounded since $a\ge\sigma$. On a finite affine interval the base stays in a compact time interval times a closed bounded hyperbolic ball; bounded velocities there give ODE continuation, including spacelike turning points. Hence **all** geodesics are complete. The conformal product with complete $\mathbb H^3$ is globally hyperbolic: causal curves parametrized by conformal time are spatially 1-Lipschitz, so any interior time endpoint extends; every slice is Cauchy. The smooth time-oriented metric therefore satisfies [Galloway–Ling–Sbierski, Theorem 1, p. 1](https://arxiv.org/pdf/1704.00353v4#page=1), giving $C^0$-inextendibility. These last claims are not outputs of (5).

**R13e / S04b, A15.** Independently checked for any fixed $r,d>0$: take $U_b=(1+\sqrt{1+4(r+1)d})/[2(r+1)]$, $\ell_b=-\log(U_b)/2$, $h=p=q=0$. Then $q'=2d+U_b$, $L=d$, and $hV=p^2+h^2+rh^4/3+(U_b-U)[(r+1)(U_b+U)-1]$. The bracket is at least $d/U_b$. In either expanding orientation, start at any $s_0$ with $h>0$, $0<U_0<U_b$. A first zero is impossible; $V'\le CU_b^2$ bounds $h,p$ on finite intervals and reconstruction bounds $q,\ell$. For $m=(U_b-U_0)d/U_b$, $(\log V)'\le -CU_b U'/(2m)$ gives the uniform bounds and exponential ends. Reflection handles the quartic data, with $a_{\min}=\sigma/\sqrt{U_b}$ and limiting $h^2$ solving $x+rx^2=d$. This proves the mechanism does not require tuning; it does **not** change the checked witness ($d=r,U_b=1$) or settle $d=0$ by the same estimate.

**S04c.** An open-set test is possible without numerics. At fixed $r,d$, the quartic orbit at $\pm\delta$ for small $\delta>0$ satisfies the two strict entry tests above (reverse by $J$ at the past end). Smooth finite-interval dependence preserves both tests on a relative neighborhood in $L=d$; the constraint is regular there since $L_U=2(r+1)U_b-1>0$ at the initial point. Thus both ends persist, though the central degeneracy need not. For a **single simple bounce**, first set $h=q=0$, $p=\epsilon>0$, choose $U$ by $(r+1)U^2-U=d+\epsilon^2$. For small $\delta$, then small $\epsilon$, $q'>0$ throughout $[-\delta,\delta]$, hence $p\ge\epsilon$ there. Shrink around this displaced datum so $p>\epsilon/2$ and both entry tests persist. Exactly one zero of $h$ remains, with positive slope. This is homogeneous constrained persistence, not stability of the quartic profile or a perturbation theorem for the full metric PDE. Neither extension is certified.

## Physical exclusions and energy signs

**New A04-M1 (open, §§2,6; R2/S04a).** Quantify the obstruction even for the optional radius change. At the tuned bounce $\alpha R=6$, $|\beta R|=6r$, $\Lambda|\alpha|=3r$, $\dot R=0$, $\ddot R=6(2r+1)/\sigma^4$. Thus $|\alpha|\,|\ddot R/R|=2r+1$ and the comoving second-derivative length is $\sigma/\sqrt{2r+1}$. For A15 these tests become $\max(|\alpha R|,|\beta R|)=6U_b\max(1,r)>3$ and $|\alpha|\,|\ddot R/R|=1+2d/U_b>1$. Hence **neither quartic family** survives simultaneous unit cutoffs on both scalar amplitudes and this relative derivative, even if one excludes zeros of $R$; this is a nonzero central value, not a sampled supremum. At the tuned center $f=-1$, $\mathcal F=-1-2r$, both positive at infinity. Their attained minima satisfy $-1-2C_P\le\min f\le-1$ and $-1-2C_P-2r\le\min\mathcal F\le-1-2r$ by (13) and $D\ge-1$; exact minima not established. Do not divide through by either coefficient globally.

With $c_{\rm light}=\hbar=1$, $\ell_P^2=G_N$, write the physical trace as $-a_4 E_4/(4\pi)^2+b\Box R$ on conformally flat metrics. Then $\beta=8\pi\ell_P^2\,2a_4/(4\pi)^2$, $\alpha=8\pi\ell_P^2 b$. For real conformal scalars, Dirac fermions and vectors, $360a_4=N_s+11N_D+62N_v$; thus $\beta/\ell_P^2=(N_s+11N_D+62N_v)/(360\pi)$ cannot be negative. In the zero-type-D scheme $b=0$ before shifts; with $T_{ab}=-2\delta W/(\sqrt{-g}\delta g^{ab})$, adding $\zeta\int\sqrt{-g}R^2$ shifts $T$ by $2\zeta H^{(1)}$, hence $b$ by $-12\zeta$, not $a_4$. At the center $|R|\ell_P^2=6\ell_P^2/|\alpha|$, so scalar Planck smallness requires $|\alpha|\gg6\ell_P^2$ and does not remove the coefficient-scale obstruction.

**R5.** Global pointwise conditions; “fails” needs just one event. Entries are in order NEC / WEC / DEC / SEC.

| Tensor | Verdict | Reason |
|---|---|---|
| Residual $G-T^Q=-\Lambda g$ | saturated / yes / yes / fails | $P=-\rho=-\Lambda$ |
| Total $G=S$ | fails / fails / fails / fails | $\sigma^2(\rho,\rho+P)=(-3,-2)$ at zero |
| Model $T^Q$ | fails / fails / fails / fails | same null sum, density $-3(1+r)/\sigma^2$ at zero |
| $H^{(3)}$ | fails / fails / fails / fails | $\sigma^4(\rho_3+P_3)=-4$ at zero |
| $H^{(1)}$ | fails / fails / fails / fails | $\sigma^4(\rho_1+P_1)=-12(1+2rD)E$ on shell. $D$ rises somewhere while positive since it starts at $-1$ and tends to $h_*^2>0$; there $D'=2hE>0$. |

A realizable quantum state's conditions are unknown; none is supplied. Only the residual is fixed as a cosmological term.

## Formal scope and replay

I read `proof_status` for `anec-m2gh-u3-all`, reconstructed all numbered lines with final LF, and obtained:

1. `Challenge.lean` (285 lines) `3d671fc39b2e0b1dad66117de477f1bdb3c3c94a9989ca1ffa29b2be9d2dcde2`.
2. `src/Main.lean` (3,185 lines) `ce1d5144b7dbeb2e9bf36c7d9c130508ec8d6e0abb181037191f26598f06d422`.

Lines 1–271 match. Challenge 27–64, 103–134, 158–191, 199–237, 247–271 implement the curvature sign, all-component equation, smooth conserved tensors, chart endpoint condition, absolutely continuous competitors, nonzero null tangent and separate integrability premise. The placeholder at 283 belongs to the challenge. Challenge 279–282 and Main 3162–3183 match (5), including strict signs, existential nonnegative $\Lambda$ and inclusion of laws, not a universal $\Lambda$. Main 1938–1973, 2035–2044, 2719–2744, 2863–2898 establish more than a conditional estimate. Main 2961–2977, 2984–2990, 3061–3075 and 3079–3138 connect the tuned ODE and line to the root; the proof can use the weaker $C_P+e^{2c}$ bound instead of $C_P+1$. The root does not export the scale factor, Taylor/parity statements, exact integral identity, limiting rate, spacetime inextendibility or open-data result.

Order on 2026-12-12 UTC: challenge creation 04:21:22, submission 181 at 04:22:32 (zero errors/sorries; `propext`, `Classical.choice`, `Quot.sound`), plain 141 accepted/0 at 04:24:15, paranoid 142 accepted/0 at 04:31:15, both matching both hashes. Tails show nanoda and default Lean; 142 adds paranoid Lean, lean4lean, con-leche and con-ron. Declared Lean `v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, both implicit options false. `proof_status` refused `lake-manifest.json` and `comparator.json`; no resolved pins or comparator configuration verified. The [linked revision](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e/research/papers), §7 and register did not establish a public replay package; public tree retrieval was partial then denied. **Internal-only, not independently replayable.** This is not a claim that no archive exists.

## Primary comparisons and dispositions

- [1, v2 p. 2, theorem and (6)](https://arxiv.org/pdf/2510.13971v2#page=2) assumes nonstatic evolution, bounded curvature and null completeness. [2, v2 §§2–3, (2.1)–(2.6), Theorem 1, (3.4)–(3.5), (3.8)](https://arxiv.org/pdf/2605.18965v2#page=4) uses complete spatial slices, both affine ends, $8\pi G=1$ and independent endpoints. Its general conclusion is a joint lower-limit bound, not absolute convergence. Here (13) gives the latter. [Published metadata for 1](https://api.crossref.org/works/10.1103/mn3v-myzc): *Phys. Rev. D* **113**, 083530 (2026); equations checked in the preprint.
- [5, (2.1), (2.14e), (3.1), (4.2)–(4.6)](https://arxiv.org/pdf/2308.11040v1#page=14) includes a radiation-free closed de Sitter comparison, not just order reduction. Its $H^{(3)}_{tt}=+3X^2$ is opposite to (1), compensated by its positive prefactor. [Parker–Simon, (2.3), (2.5), (3.1)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002v1#page=12) likewise reverses the third tensor; reduction to first order in $\hbar$ explicitly divides by $\dot a$ near (3.8), unlike (6). At zero radiation their reduced constraint shifts the constant term, not a fourth-order orbit. [Santos et al., (6)–(9), (15a)](https://arxiv.org/pdf/0708.0411v2#page=3) require positive metric-action derivative for the focusing test and use the opposite flat scalar sign. This is not residual NEC with an extra Euler tensor; $f$ here even crosses zero.
- [6, (1)–(2), discussion after (2), (23)](https://arxiv.org/pdf/1301.5002v3#page=7) has the bracket $2H^{(3)}$ and removable type D; [7, (1.1), pp. 3–4](https://arxiv.org/pdf/1603.03771v2#page=3) gives $a/c\ge1/3$ for the stated unitary parity-preserving, unique-stress class. [Hawking–Hertog–Reall, (2.3)–(2.9), (2.16), (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4#page=7) gives the species dictionary, scheme freedom, radiation integration constant and continuation to **closed** de Sitter, not this open chart. [8, Condition 1 and pp. 2–3](https://arxiv.org/pdf/0705.3193v2#page=2) requires semiclassical self-consistency, not proved here.
- **Unchecked:** [3, (4)–(5), (12)–(15), (18)](https://www.jetp.ras.ru/cgi-bin/dn/e_051_01_0009.pdf) scan not extractable; [4](https://doi.org/10.1103/PhysRevD.29.615), [Fischetti–Hartle–Hu I](https://doi.org/10.1103/PhysRevD.20.1757), [Simon](https://doi.org/10.1103/PhysRevD.41.3720) full texts denied; [Starobinsky](https://doi.org/10.1016/0370-2693(80)90670-X) full text not retrieved. Abstracts, bibliographic records and earlier reports do not close those comparisons.

| Request | Disposition for this digest |
|---|---|
| R13a | Open minor, line 263: replace homogeneity alone by spatial isotropy or $\partial_iP=0$ and zero comoving acceleration. Bianchi already suffices. |
| R13b | Open minor, §§4,7: explicitly mark parity and Taylor coefficient analytic, as for §6. |
| R13c | Open minor, ref. 1: add published citation above. |
| R13d / R1 | Open: publish exact challenge first, proof, resolved manifest, toolchain, comparator, full receipts, ordered history and replay instructions. |
| R13e | Optional: analytic argument checked above; retain tuned statement or separate extension, no new receipt. |
| R2 / R3 | R2 open: put numbers and unit dictionary above into abstract/body. R3 targets A02; A04 analog fails the simultaneous test (M1). |
| R4 / R6 | A02 cut and A01 sphere not applicable. Full hyperbolic slice and inextendibility checked above. |
| R5 | Open: supply the residual/total/model table and distinguish a quantum interpretation. |
| R7 / R8 / R9 | R7: share reduction and sign map; standalone value is global fourth-order existence. R8 outstanding human review. R9 satisfied for title/abstract: no propulsion inference. |
| S04a–d | a partial: lead with ODE, signs, numerical regime, add whole-spacetime argument. b and c checked analytically above, absent from draft. d open: R13 and common heading/notation template; avoid reusing synthesis $U,D,F$ for different objects. |
| S10a–c | a project-wide synthesis not delivered here; b add units, scales and exclusions; c local mathematical theorem, not a replay-method claim. Keep P05 separate. |
| S11a–b | a unresolved access gaps above; b partial, Simon unchecked separately. |
| S12a–c | a correctness calculation below; separate same-digest physical assessment not attested here. b reduction and chronology above, public history incomplete. c dispositions here do not close unchanged text or replace R8. |

## Attached calculation · independent, not a Lean certificate

Command: `python3 -` with the block on stdin (ran in isolated Python eval, standard library). Set $\sigma=1$, $j=q'$, $u=U$ in the code. `t,b` are temporal/spatial Ricci entries, `v,w` scalar derivatives, `data` six times the residual component; all integer divisions are exact ($R$ is a multiple of six and $t,b$ have equal parity). The grid checks off-shell jets, not trajectories or extremal bounds. The tested polynomial differences have degrees at most $(2,5,2,1,2,1)$ in the listed variables, so the grid also suffices by successive univariate interpolation under the frame assumptions above.

```python
from itertools import product
n=0
for r,h,p,q,u,j in product(range(1,4),range(-2,4),range(-1,2),range(2),range(1,4),range(2)):
    z=h*h; D=z-u; E=p+u; up=-2*h*u
    t=-3*(p+z); b=p+3*z-2*u
    R=-t+3*b; v=6*(q+4*h*p-up)
    w=6*(j+4*p*p+4*h*q+2*p*u+2*h*up)
    def data(g,B,K):
        H1=2*K+2*g*(w+3*h*v)+g*R*R//2-2*R*B
        H3=g*B*B-2*R*B//3-g*(t*t+3*b*b)//2+g*R*R//4
        return 6*B-3*g*R-H1-6*r*H3
    a=data(-1,t,w); c=data(1,b,-h*v)
    L=D+r*D*D+u*u+2*u*z+6*z*p+2*h*q-p*p
    F=-(1+2*r*D)*E-3*h*q-6*p*p-2*p*u+2*z*u+2*u*u
    assert a==18*L and a+c==-12*(j-F)
    dL=(1+2*r*D)*2*h*E+2*u*up+2*up*z+4*u*h*p+12*h*p*p+6*z*q+2*h*j
    assert dL==2*h*(j-F)
    V3=6*q+18*h*p+6*(1-(r-1)*u)*h+4*r*h*z
    assert h*V3==3*(p*p+L+u-(r+1)*u*u+z)+r*z*z
    dV3=6*F+18*(p*p+h*q)+6*((1-(r-1)*u)*p-(r-1)*up*h)+12*r*z*p
    assert 2*dV3==((r-1)**2+24*(r+1))*u*u-12*u-((r-1)*u-6*p)**2
    n+=1
print(n,'exact jet checks passed')
```

Observed output: `648 exact jet checks passed`.
