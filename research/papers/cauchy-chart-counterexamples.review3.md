# R20 · A07i / A07h.1 — independent correctness review, cycle 2

**Agent verdict: chart mathematics passes; minor revision and submission hold.** [Draft](cauchy-chart-counterexamples.md) SHA-256 `8d43cbdf2bfc5751709e1381e56886f1652d6246d5a47fcd6ecadf8af666dea0`. The false flat comparison is repaired. No human sign-off or public replay established.

Evidence: [first correctness](cauchy-chart-counterexamples.review.md) `81fc5bf7e923`, [first physical](cauchy-chart-counterexamples.review2.md) `072ca015155a`, both addressing `becb7dc8d90ad40f98329827ff92f39b9232398fcade1b613c2ccffd71a53cf4`; [ledger](../../DISCOVERIES.md) `ac2e90d0e4b8948dded7e89f6575f851ca2fb44c76e79147dbe482878d6aa046`, lines 43, 64–66, 74–82. Short hashes are SHA-256 prefixes.

## Requests on this revision

1. **R20v2M1 — minor, open.** §4’s vector citation [1, (3.3)–(3.5)] stops at the Euler density. Cite (3.4), **(3.6), (3.8)** and the Majorana convention immediately following; (3.9) for the supersymmetric specialization. The numbers and finite shift themselves check.
2. **R20v2M2 — minor, open.** §5 uses $V$ as a new null coordinate although §1 reserves it for a test vector. Use $\tilde v$. Define $c$ in the flat row as the common pointwise ceiling on $\lvert\alpha R\rvert$ and every real $\lvert\beta\lambda_{\rm Ric}\rvert$; §4 gives the threshold but not this symbol.

- **R20M1 / R20P1 closed.** [A08a](flat-frw-rigidity.md) `8ad66b1d39e2`, lines 42–75, (3), (5)–(6): spatial Schouten eigenvalue $H^2/2$ gives precisely $F_{\rm flat}=f-2\beta H^2$. Both prior counterexamples fail this strict test ($1/2-2H^2$ and $9-52H^2$), and both exceed $9/11$ already at the center. The disjunction now matches the theorem.
- **R20M2 / R20P4 partial.** [A03](positive-coupling.md) `385fd92010dd`, (2), Theorem 1: both *factors* positive, not parameters. Bars, local coordinates, affine/eigenvalue distinction, non-FRW argument and root locations fixed. Remaining notation above. Keep the board narrative explicitly **reported**, not independently verified, under R1; “Internal provenance” alone does not authenticate audit order. Series-wide template not assessed.
- **R20M3 / R20P3 closed for scales.** Abstract now gives radius, magnitudes and frame caveat; §4 distinguishes chart width, proper scales and species threshold. Fix the citation per R20v2M1.
- **R20M4 / R20P5 closed.** The complete sheet, immediate central obstruction, larger NEC-preserving domain, noncompact diamond and null-only comparison are all present and valid.
- **R20P2 closed.** §§4–5 now separate horizon regularity, coupling signs, state, perturbative reduction and stability. No propagating-coupling inference.

## Mathematical checks

**Throat (2)–(5).** For normal and slice mixed eigenvalues $a,c_s$, the two normal-minus-slice differences are $2(R''-KR')+4RY$ and $(a-c_s)(a+c_s-2R/3)=-4XY$. Normal $H^{(3)}=3X^2$. Thus $D=G-AH^{(1)}/6+rAH^{(3)}$ gives (3), with slice entry $-E$, and differentiating gives conservation without dividing by $K$. In (4), decreasing $B$ has opposite signs at $0.27,0.28$; the cubic tail multiplier $199/4-19w-12w^2$ exceeds 43 through $0.28$. Exact expansion below confirms both branches. $r$ increases both signs. The conformal product gives $d\lambda=b^2d\zeta$, contraction $-2Y/b^2$, integrable by the exponential tail. Bounded planar time bounds spatial variation; strict longitudinal speed excludes timelike competitors. Fixed-normal slice null rays have zero normal acceleration but finite planar past length. Full de Sitter projection is complete, and $b^2$ bounded below preserves null completeness; the selected comoving line has $T=\zeta$ in global coordinates, still achronal. This is neither the original chart nor a maximality proof.

**Lens (6)–(9).** Mixed Ricci equals $mI+2UB_0''e_x dx-2Uh''e_v ds$, $m=UB_0''-3B_0'^2$. The nilpotent term contributes by the derivative of the residual polynomial, yielding exactly the overlap term in (7). For the cap set $t_c=2(s+2)$, $M=\sqrt{t_c^2+d^2}$, $a_c=M+t_c$. The derivative inequality reduces to $2t_c^2a_c\le M(2d+a_c)^2$, by $a_c\ge2t_c$ for positive $t_c$ and $a_c=d^2/(M-t_c)$ for negative $t_c$. Where $d_s\ne0$, $t_c>0$ and $C_d\ge0$. The two signed differences $v-h_\pm$ increase weakly; finite $s,v$ variation bounds transverse length by $\sqrt{2\Delta s\Delta v}$. The clearance argument thus gives interior endpoints. On each stated line $U$ is bounded, $dv=0$ forbids timelike shortcuts even after extension, and integration by parts gives (9). The diamond segments satisfy $x_j^2<1$. At $s=0,x>\log2$ the bracket is strictly positive even beyond the transition, but $h''<0$. Cap rays are incomplete; in the full extension $x=s,v=s/2$ also has finite past affine length. No inference about all extensions.

**§4.** Both charts: $G,Q$ fail NEC/WEC/DEC/SEC by a negative total null contraction and residual NEC. Throat $D$ passes NEC/WEC, fails SEC in the tail, fails DEC at least for $r<167/128$ in range by $\widehat E-\widehat p=4(r-1)-39/32$ centrally; otherwise unclassified here. Lens $D$ passes NEC only: negative wave density, and $T_0'/(1-T_0)^2\to\infty$ defeats static SEC. Differentiating the decreasing profile factors confirms minima $(-23/9,1-64(r+1/2)/9)$ versus $(1,0)$. Throat $A\lvert R''/R\rvert=32/3$, width $\sqrt{A/8}$, spectral amplitude $16r$; lens spectral amplitude $3/2$ misses $-4U/e$ in the stated frame and local scale $1/U$. Neither survives the joint test by amplitude alone. No sample minimum used.

## Sources and formal boundary

Numbering as in draft; primary texts opened. [1](https://arxiv.org/pdf/0712.2786v3#page=11) (2.2)–(2.4), (2.11)–(2.12), (3.1)–(3.10), pp. 9–11: same slicing, pressure law, $p_0/b^4$ removed at a horizon, cutoff warning for negative-$p_0$ bounces. [5](https://arxiv.org/pdf/1607.01699v5#page=12) pp. 12–13 (2.5a–c), (2.8)–(2.15): flat RW conformal vacuum, opposite third-tensor density convention, stress-side $+\alpha_0H^{(1)}$. Multiplying by $8\pi\ell_P^2$ gives numerators $(1,6,12)$ and $(1,11,62)$ over $360\pi$, first shifted by $-48\pi\alpha_0$; [1] counts two Majoranas per Dirac, vector difference $30/(360\pi)$ absorbed by $1/(576\pi^2)$. Thus scalar tuning gives $b(0)^2/\ell_P^2=n/(1280\pi)$ and $\lvert R(0)\rvert\ell_P^2=3840\pi/n$; no such counts give negative $\beta$.

[2](https://arxiv.org/pdf/2509.04049v2#page=3) (5) is static spherical; [3](https://arxiv.org/pdf/hep-th/0612068v1#page=5) (16)–(18) has profile $-2c''Y_0$ after cancellation of the cross and square terms, additional scalar dynamics. [4](https://arxiv.org/pdf/0910.5925v2#page=7) (28)–(32), (37)–(38), §V: $\bar H=-H^{(3)},\bar I=H^{(1)}$, small prescribed deformation. [6](https://arxiv.org/pdf/0705.3193v2#page=2) Condition 1 and following discussion require physical self-consistency well below Planck curvature; [7](https://arxiv.org/pdf/gr-qc/9211002v1#page=9) §2 after (2.9), pp. 9–11 uses perturbative substitution, not fixed-ratio divergent curvature.

Read-only status: de-numbered challenges with terminal LF and submitted Main strings independently hashed; **all four full hashes match §6**. Both intact, plain accepted exit 0, `nanoda`, `lean-default`; `propext`, `Classical.choice`, `Quot.sound`. UTC 2026-12-12 creation → submission → receipt finish:

- `anec-m2gh-wedge` 07:35:28 → 198 07:36:07 → 164 07:37:48. Challenge 226–237, 247–271; Main 1724–25, 1828, 2050, 2265, 2352, 2451: swapped density/pressure with negated inputs, causal WEC including equality edge.
- `anec-corner-nec-gh` 07:44:59 → 200 07:46:00 → 166 07:48:20. Challenge 253–269; Main 2076, 2351–57, 3352, 3511, 3771–84, 3833, 3879, 3918: same logistic pullback and null formula, NEC only, no amplitude premise.

Common Challenge 48–64, 103–134, 158–221: conserved residual and total, conformal map, nowhere-zero affine line, AC exclusion and integrable **total**, with both Cauchy endpoints. No formal extension, DEC/SEC or field realization. Lean `v4.35.0`, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` declared; status denied resolved manifests and comparator files. [Public formal directory](https://github.com/benbromhead/alcubierre_metric/tree/main/research/anec/round1/formal) and [releases](https://github.com/benbromhead/alcubierre_metric/releases) did not establish exact public artifacts or revision chain. **Internal only; not publicly replayable.**

**Register.** R1 open: immutable challenges first, proofs, resolved pins, config, receipts, history and commands. R2 numerical checks pass, citation pending. R3 addressed for these witnesses only. R4 chart and extension addressed, inextendibility open. R5 satisfied. R6 analogous comparison only, not A01’s sphere. R7 separate non-FRW pair justified by spacelike WEC and degenerate lens; naming pending. R8 **human QFT-on-curved-spacetime specialist required before submission**. R9 satisfied. S10a notation pending, b dictionary and open WEC cell present, c mathematical result only, P05 separate. S11a historical survey unchecked; b Parker–Simon checked, standalone Simon, Jordan-frame and closed cosmology unchecked. S12a this role only, require independent same-digest physics report; b tensor checks below, public history pending; c retain open items and human gate.

## Independent calculation

Run `python3 -` with this block on stdin. Executed in isolated Python; standard library. Units $\mu=1$, $A=8$, formal jets $w'=t,t'=S,S'=-2tS$ (not necessarily physical points); lens inputs $U,B_0',B_0'',h'',\beta$. Finite substitution checks, plus exact polynomial checks, **not a Lean certificate**.

```python
from fractions import Fraction as q
from math import comb
for r in (1,2):
 for w in map(q,range(8)):
  z=w+q(3,2)
  for t in map(q,range(0,6)):
   S=1-t*t
   if not S: continue
   a=-3*S/z; c=2*S/z**2-S/z; R=a+3*c
   g=(z-1)/z**2; u=(2-z)/z**3; v=(2*z-6)/z**4
   H=-6*S*((v-4*u+4*g)*t*t+(u-2*g)*S); K=-6*S*t*t*(u-2*g)/z
   def D(x,y): return (x-R/2-8*(2*y-2*(H+3*K)+R**2/2-2*R*x)/6+8*r*(x**2-2*R*x/3+R**2/4-(a*a+3*c*c)/2))*z**4/(8*S)
   P=(124*w**3+432*w**2+331*w-121)/16; B=-12*w**3-43*w**2-32*w+q(49,4)
   assert D(a,H)==3*(7*z*z/8-1+r*S+t*t*(3*z*z-2*z-3))
   assert -D(c,K)==P+S*(B+(r-1)*(4*z+1))
print('throat OK')
for U,d,j,h,b in [(q(2),-1,0,3,q(-1,2)),(q(2),0,1,0,q(-1,2)),(q(2),0,1,-3,q(-1,2))]:
 m=U*j-3*d*d; a=m+2*U*j; R=a+3*m
 def T(x): return x-R/2+b*(x*x-2*R*x/3+R**2/4-(a*a+3*m*m)/2)
 print(T(a),(T(a)-T(m))/U**2,2*h*(1+b*(2*m-2*R/3))/U)
P=[q(i,16) for i in (-121,331,432,124)];B=[q(49,4),-32,-43,-12]
def addprod(a,b,c):
 out=[q(0)]*(len(b)+len(c)-1)
 for i,u in enumerate(a): out[i]+=u
 for i,u in enumerate(b):
  for j,v in enumerate(c): out[i+j]+=u*v
 return out
p=addprod(P,B,[1,-2,1]);a=q(6,25)
print(p,(p[1]+129*a*a)**2-4*p[2]*(p[0]-86*a**3))
f=addprod(B,P,[1,2,2,1,q(1,4)])
print(all(sum(f[j]*comb(j,i)*q(27,100)**(j-i) for j in range(i,8))>0 for i in range(8)))
```

Observed:

```text
throat OK
3/2 0 0
0 1 0
0 1 -9
[Fraction(75, 16), Fraction(-573, 16), Fraction(241, 4), Fraction(199, 4), Fraction(-19, 1), Fraction(-12, 1)] -3762767559/100000000
True
```
