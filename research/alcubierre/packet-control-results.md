# Configurable subvacuum energy and the Alcubierre metric

**Verdict:** A free quantum field model admits configurable below-vacuum expectation values at sufficiently small amplitude. This does not establish a way to prepare the state, control the full stress tensor, create an Alcubierre geometry, or send a signal faster than light.

This summary covers the results through comparator #134 and swarm `s-8e3629` (23 tasks). It distinguishes formal certificates, separate Lean checks, and analytical arguments. No novelty claim is made.

## 1. What Lean proved

Project `weak-band-packet-control`, theorem `WeakPackets.compact_profile_control`: plain comparator **#134 accepted, exit 0**, with `nanoda` and `lean-default`. All 11 nodes closed. The submitted theorem uses only `propext`, `Classical.choice`, and `Quot.sound`; the admission in the frozen reference template is not in the solution.

The physical interpretation is a free, massless, minimally coupled real scalar field in four-dimensional Minkowski spacetime. The reference is its vacuum, the observable the normal-ordered canonical energy density in a specified inertial frame. The state is a normalized superposition of the vacuum and a symmetric two-particle packet. Lean takes the explicit energy-density integrals as definitions; it does not derive them from Fock space.

For any nonempty compact spacetime region $K$, continuous real target $F$ on $K$, tolerance $\varepsilon>0$, and nonempty open band $S$ of total pair four-momenta $(E,\mathbf k)$ with $E>|\mathbf k|>0$, there is **one** smooth compactly supported packet $\psi$ and a threshold $a_0>0$ such that

$$
|\rho_\psi(a,x)-aF(x)|<a\varepsilon
\quad\text{for every }x\in K,\quad 0<a<a_0.
$$

The packet's support maps into $S$ under $(p,q)\mapsto(|p|+|q|,p+q)$. Its norm is finite but not uniformly bounded. The whole state, not the packet alone, is normalized. The sign is fixed where $|F|\ge\varepsilon$. There is no lower bound on $a_0$ that is uniform in targets, tolerances, or bands.

The proof realizes individual waves by symmetrized smooth momentum bumps, extends their closed span from one open band by analytic continuation, and applies Stone–Weierstrass. Compactness makes the nonlinear correction uniformly small for the chosen packet.

## 2. Alcubierre wall shape

Separate Lean checks, outside #134, specialize the theorem to

$$
s=(x-vt)^2+y^2+z^2,\qquad W=(y^2+z^2)p(s)^2,\qquad F=-W
$$

for continuous $p$. Wherever $W\ge\varepsilon$, the approximating density is strictly negative. A concrete example takes $p(s)=2-s$ on the track $(t,vt,1,0)$ for $0\le t\le1$. There $W=1$, and one packet gives $-3a/2<\rho<-a/2$ throughout the track for every sufficiently small positive $a$.

This controls a shape, not the metric's required normalization. The example is one track, not a whole shell. The parameter $v$ specifies where the field is sampled. Even a superluminal interference pattern would not by itself transmit information.

Earlier project `alcubierre-mode-trace`, comparator **#114 accepted**, rules out an exact stationary radial wall for a specific reduced trace equation: nonzero net Weyl-squared coefficient, arbitrary Euler and scalar wave-operator coefficients, and additional trace terms affine in longitudinal position squared at fixed radius. The reduced curvature formulas are model inputs. A separate analytical parity argument extends the obstruction to smooth time-dependent radial shifts along a fixed axis under the same trace law. Neither result excludes arbitrary matter traces or geometries.

## 3. Strength, duration and fluctuations

The following results were independently reviewed analytically, **not certified by #134**. They concern the same vacuum-plus-two-particle class unless stated otherwise. Use $\hbar=c=1$ except where SI units are indicated.

- **Single instant:** Any finite continuous target on a compact spatial region can be uniformly approximated at fixed strength if the allowed band includes a full high-energy tail above a nonempty bounded open spatial-frequency window whose closure avoids zero. The packet depends on the instant and accuracy. The cutoff can be chosen so the mean total excitation energy tends to zero. An arbitrary sparse unbounded band need not work.
- **Fixed cutoff:** With a common finite upper bound on $|p|+|q|$, arbitrarily accurate approximation at a fixed nonzero strength is impossible for a wall with a zero region of nonempty spatial interior and a nonzero sample on the same slice. Entire spatial extensions and compactness give a qualitative obstruction, not a numerical error floor.
- **Fluctuations:** For a fixed negative margin $D>0$ throughout a ball of fixed radius $R>0$ at one instant, if $\mu=\langle H\rangle\to0$, the variance of the total free Hamiltonian diverges. For any reference energy $E_*>0$,

$$
\liminf_{\mu\to0}\mu\log\!\left(\frac{\operatorname{Var}H}{E_*^2}\right)
\ge \frac{16\pi^3}{105}R^7D^2.
$$

This concerns global energy fluctuations, not a direct test of local stress fluctuations or gravitational stability.

- **Positive duration:** If $\rho\le-A<0$ for time $T>0$ at a fixed lab position, the vacuum probability $P_0$ obeys

$$
P_0\langle H\rangle\ge\frac{\pi^3}{120}A^2T^7.
$$

In SI this implies $\langle H\rangle>(\pi^3/120)(c^6/\hbar)A^2T^7$, with $A$ in J/m³ and $T$ in seconds. The argument uses positivity of the diagonal term, weighted Cauchy–Schwarz on the interference term, and the time sample $t^3(T-t)^3$ on $[0,T]$. It is a necessary bound, not an attainable energy budget.

The flat-space worldline quantum energy inequality gives the additional ceiling $A\le 3.169858\,\hbar/(c^3T^4)$ for the canonical scalar. With total pair energy bounded by $\Lambda$, the packet model also gives $A\le\Lambda^4/[16\pi^2\sqrt{105}(\hbar c)^3]$ in SI. Neither estimate can simply be applied to a curved bubble.

| Uninterrupted duration | Approximate temporal ceiling (J/m³) |
|---|---:|
| 1 attosecond | 1.24 × 10¹³ |
| 1 femtosecond | 12.4 |
| 1 picosecond | 1.24 × 10⁻¹¹ |
| 1 nanosecond | 1.24 × 10⁻²³ |
| 1 second | 1.24 × 10⁻⁵⁹ |

For one packet required to work throughout an amplitude interval, a separate Lean arithmetic check supports a stronger precision penalty. If $F\le-D$, $M=D-\varepsilon>0$, $r^2=2\varepsilon/M<1$, and $B$ is the applicable ceiling, then $a_0 M\le 2rB/(1+r^2)$. The physical ceiling, limiting argument, and identification with the model are external to that check.

## 4. What remains open

A gravitational source must match the full renormalized stress tensor, not just one observer's energy density. Conservation, backreaction, stability, attainable strength, causal preparation and an operational clock comparison still need justification. Nothing here establishes a universal no-go theorem or a realizable drive.

## Evidence and references

- #134 challenge SHA-256: `eae5d545f19cd9b5df42a9d8b2c93e179b793b75f06c65bfea7279698d2ba6bf`.
- #134 `src/Main.lean` SHA-256: `c89e06a446eb8cd1c36e9e3ebedddc8601f422c44ccfc28634da5abbac1b5ce0`. This digest does not cover the ten helper modules. The comparator reported a Mathlib manifest mismatch warning; acceptance is for the environment used, not a clean reproduction with another revision.
- Clean-context adversarial reviews used Fable 5.2 and, when unavailable, the approved Opus 5.5 fallback. Fable passed the complete certificate and scoped synthesis after evidence and wording corrections. Reviews were static; the Lean kernels and verifier provided separate checks. The shared 25 GB cap recorded no OOM kills during the final swarm.
- [Ford, Helfer & Roman, spatially averaged quantum inequalities](https://arxiv.org/abs/gr-qc/0208045): vacuum-plus-pair construction and negative spatial energy at a fixed instant.
- [Fewster & Pfenning, quantum energy inequalities and local covariance](https://arxiv.org/abs/math-ph/0602042): temporal bounds, especially §III A.
- [Lobo & Visser, warp-drive stress tensor](https://arxiv.org/abs/gr-qc/0406083): geometry and stress requirements.

The cited papers supply physical background; the additional approximation and resource arguments above are not attributed to them.