# Hostile review: horizon-equality-final.txt ("Finite-amplitude no vacuum return via translated modular operators")

## 1. Verdict
I tried to break the deduction §§2–6 under the paper's own hypotheses (i)–(iii) and could not. Every step I checked holds. The flat-null-pair asymptotics in §5 also hold numerically.
The "distinct sectors" (§7: ω₋ vs ω₊ = ω₋∘β_g) differ by an invariant: states on the abstract algebra, with the ends identified up to Poincaré maps that leave the ground-state conditions unchanged. The difference is not a gauge or chart artefact.
Most of the brief's attack surface lies outside this text. The paper is about a test quantum field on a prescribed background. It has no coupled Einstein–matter system and no horizons. If the background is instead required to come from standard classical matter, the hypotheses already force g=η by Cauchy uniqueness, so the result adds nothing there.
The claim "arbitrary interactions" depends on objects that have not been constructed. Hypothesis (iii) is established only for free fields, and the result is profile-specific and qualitative. I rank these as scope limits and repairable gaps, not fatal errors.

## 2. Findings

### F1. Scope (severe for the physical reading, not fatal to the mathematics): the background cannot be produced by any standard matter model
Quote §1: "Take g=−dt²+|dx−b dt|² … V smooth of compact time support"; "Admissible comparison metrics m are … agreeing with η on the two chosen ends"; claim: "The result allows arbitrary interactions subject to the hypotheses."
- g is prescribed by hand. Neither the Einstein equation nor any matter field equation constrains it. The "interactions" are interactions of the quantum test field only.
- **Energy conditions.** The slices are flat with unit lapse, so ρ_Euler = (K²−K_ijK^ij)/16π. I computed this with SymPy for b = e₁ v F(x,y,z):
  ρ = −(v²/32π)(F_y² + F_z²) ≤ 0, and it is strictly negative off the axis during the pulse.
  The tanh tail makes the negative density spatially non-compact (it decays like e^{−2σr}). This rules out minimally coupled scalars with V≥0, Maxwell fields, and perfect fluids obeying the WEC as sources. It matches the known result that generic warp drives violate the NEC (Santiago–Schuster–Visser, PRD 105, 064038 (2022), https://arxiv.org/abs/2105.03079).
- **Cauchy uniqueness (the stronger objection).** Take any classical Einstein–matter system with a well-posed Cauchy problem: scalar, Maxwell, Euler fluid, Yang–Mills, or Yukawa-coupled fields.
  - On a slice t=a′<a, the metric data are exactly flat (h=δ, K=0) and T_ab=0.
  - For each of these models, T_ab≡0 on an open set forces the fields to be trivial there (∂φ=0 at a zero of V; F=0; ρ=p=0).
  - The maximal globally hyperbolic development is unique (Choquet-Bruhat–Geroch, CMP 14, 329 (1969), https://doi.org/10.1007/BF01645389; the argument uses only local well-posedness, so it covers matter couplings).
  - Minkowski space with zero fields is a development of those data, so g=η and V≡0.

  So for every standard classical source, "flat on the ends" already implies the conclusion without any QFT. The theorem has content only for (a) externally prescribed, non-dynamical backgrounds, or (b) sources without a standard well-posed Cauchy problem, such as semiclassical gravity. In case (b), time-slice fixes the global state from the early end and self-consistency becomes a constraint on g. §7's extra normality and energy-matching conditions are then needed and are not derived.
- **Realistic missions are excluded by hypothesis.** A payload of positive mass present before departure makes the early slice non-flat (positive ADM mass). The end maps τ^± as defined in (i) then do not exist. The "mission" language in the Claim overreaches.

### F2. The brief's regularity concerns: all satisfied for this g, which means the result is silent on the hard cases (scope)
- f(r) = 2cosh²(σR)/(cosh 2σr + cosh 2σR) is an even entire function of r, hence smooth in x, including at r=0. Numerically the identity holds to 2e−16.
- b and all its derivatives are globally bounded, so the curvature is bounded.
- t is a Cauchy time function because causal curves obey |dx/dt| ≤ 1+sup|b|, so x stays bounded on any finite t-interval.
- Since V has compact support, there is no event horizon even if sup|V|>1. Every causal curve reaches the flat end E₊.

Consequence: the paper says nothing about the following.
- Eternal or horizon-forming superluminal bubbles. For those, the renormalized stress tensor grows exponentially on the front wall (Finazzi–Liberati–Barceló, PRD 79, 124017 (2009), https://doi.org/10.1103/PhysRevD.79.124017).
- Low-regularity (C⁰/C¹) metrics.
- Unbounded-curvature metrics.
- Backreaction.

The §1 remark "No use of … stationary horizons" is accurate. The setting simply has none.

### F3. Hypothesis (iii) carries the matter-model weight; it is verified only for free fields (repairable for free fields, open for interacting ones)
Quote §1(iii): "This is an extra regularity hypothesis, not part of the definition of a covariant functor." Quote §4: "Assumption (iii) now gives πβ_g(A)=πA … This is the sole use of (iii)."

Without (iii), §3 gives only "S commutes with translations". §4 then cannot reach β_g=id on local algebras, and §§5–6 never start. Status by matter model:
- **Free Klein–Gordon (any mass and curvature coupling ξ, including minimally coupled massless), free Dirac observables:** (i) and (ii) are standard. (iii) plausibly follows because the classical scattering map is continuous on compactly supported data (Brunetti–Fredenhagen–Verch 2003, §4). [INFERENCE: I found no published weak-operator-topology statement of exactly (iii).]
- **Maxwell:** the vector-potential theory is *not* locally covariant in general, because injectivity fails through Gauss' law (Sanders–Dappiaggi–Hack, CMP 328, 625 (2014), https://arxiv.org/abs/1211.6420, Thm 4.14). The failure needs nontrivial topology. Every region used here (end half-spaces, wedge strips, D₀, double cones) is contractible, so (i) restricted to "the spacetimes … used below" survives. The blanket phrase "a locally covariant theory" overstates; the paper should state the restriction.
- **Interacting models (φ⁴, Yukawa, gauge):** perturbative AQFT gives formal power series only, so weak-operator convergence in a Hilbert representation has no meaning. No interacting AQFT in 4D Minkowski space has been constructed (Brunetti–Fredenhagen–Rejzner 2025 review, https://arxiv.org/abs/2512.14227). The Buchholz–Fredenhagen C*-dynamical algebra (CMP 377, 947 (2020), https://arxiv.org/abs/1902.06062) gives (i), including time-slice, non-perturbatively. Nobody has shown that a vacuum representation with (ii), or continuity (iii), exists for it.
- **Perfect fluids:** there is no QFT net and no vacuum representation, so they are not covered at all.

Hence "allows arbitrary interactions" is conditional on unconstructed objects. Its proven content is free fields only.

### F4. Are the "distinct sectors" invariant? Yes. The coordinate dependence is confined to intermediate steps (no flaw)
- An end E₊ = {t>c'} embeds into Minkowski uniquely up to isometries that preserve the half-space: Euclidean motions and forward time translations.
- ω₀, translation invariance, positive energy and wedge standardness are all invariant under conjugation by these maps. So the hypotheses "ω₀∘β_g=ω₀" and §7's "ω₊ a ground state" do not depend on the choice.
- The conclusion V≡0 ⇔ g=η is invariant. §5 exhibits an invariant causal-structure difference: a null-related flat pair is not g-causally related. This also rules out a hidden conformal or Poincaré equivalence that preserves the ends. In particular there is no Maxwell (conformal) counterexample.
- One caveat to state explicitly: (1), S, and "S commutes with translations" hold only for the coordinate identification. Re-identifying E₊ by a rotation R destroys (1). If you naively demanded (1) for every identification, §3 would conclude that U(R) commutes with translations, which is false. The proof only needs one identification, so there is no gap. The text should still say so.

### F5. Profile and shift-direction dependence (scope; repair plausible but not given)
Quote §5: "Take s∈(0,1) with I(s)=∫V e^{−2σs(t−a)}dt≠0 … As n·b=0 … the inequality n·dx/dλ≤dt/dλ is saturated."
- **Exponential tail.** §5 needs the exact exponential tail. Numerical check with σ=1.3, R=2, a bump-times-sine V, X=0.3 sin t, s=0.6: integrating x₁′=V f(r) gives
  e^{2σL}x₁(c) = −0.2835, −0.2897, −0.2926, −0.2944 for L = 4, 6, 8, 10.
  These converge at rate O(1/L) to 4cosh²(σR)I(s) = −0.3019, so the step is correct.
- **Compact profiles fail as written.** For compactly supported profiles (Alcubierre with a C^∞ bump, Natário), the large-L trajectory never enters supp f. Then x₁(c)=0 exactly, the pair is not missed, and §5 fails as written. §4 becomes easier, because m_L=η on D₀ and (iii) is not needed, but a different deflected null pair at finite L would have to be constructed.
- **Transverse shifts fail.** Shifts with transverse components have n·b≠0, so the saturation/uniqueness argument fails. Natário's zero-expansion field is an example.
- **Restricted class.** The theorem covers only unit lapse, flat slices, a shift along a single fixed direction e₁, and the tanh profile.

### F6. Purely qualitative; arbitrarily good approximate return is not excluded (scope)
The result proves only ω₀∘β_g≠ω₀. It gives no lower bound on particle number, energy, or any local observable.
- The §5 witness is suppressed by e^{−2σL}.
- **R→∞ limit.** As R→∞, f→1 uniformly on compacts: I computed 1−f(3) = 0.93, 5.5e−3 and 1.2e−8 for R = 2, 5 and 10, with σ=1.3. So on any bounded causal past, g tends smoothly to the uniform-shift metric. The paper itself (§4) notes that metric gives β = a flat translation, which preserves the vacuum.
- Assuming continuity at that non-flat metric (the paper does not assume this), local deviations from the vacuum in any fixed region go to 0. [INFERENCE]

No "cost" or "impossibility" claim about missions follows quantitatively.

### F7. Technical steps checked and found correct (no flaw; minor presentation)
- **(2).** N⊂M gives that the Tomita form of M extends that of N. So Δ_M≤Δ_N as forms, and Löwner–Heinz gives Δ_M^ε≤Δ_N^ε for ε∈(0,1). The direction of (2) is correct.
- **(3), signs.** For B=R(0,0), U(λ(1,n)) maps R into R for λ≥0, with generator H−n·P≥0. For B=L(0,0)′, I checked that U(λ(1,n))LU* ⊃ L, hence U L′ U* ⊂ L′. On the other null direction, U(λ(1,−n))*R U ⊂ R, so the same applies to R′. Both give Λ(−2πs), with no wedge duality used. Borchers' theorem is cited correctly (CMP 143, 315–332 (1992), https://doi.org/10.1007/BF02099011).
- **(4).** (1−Λ(−2πεs))(w₀+v/ε) = 2πs·Jv + O(ε), and Δ_B^{iεs}→1 strongly. Q_v as stated is correct. Strong convergence of F(K_ε) follows more cleanly from Trotter–Kato (strong resolvent convergence) than from the characteristic-function argument, but both work.
- **Equality.** With r=±1/ε both wedges have the same v. F(−x)=1−F(x) turns the two inequalities into an equality, and injectivity of F gives [S,H]=0. The n·P step is also correct.
- **§2.** The speed bound gives causal disjointness of the strips. The strips are causally convex because t is monotone along causal curves and g is flat in the strips.
- **§4.** φ=|x|+C|t−a| is quasi-convex along causal curves, so D₀ is causally convex, and its t=a ball is Cauchy. The truncated metrics are admissible with common compact support.
- **§6.** I checked the boost limit u<e^qδ, v>e^{−q}(2T−δ). The pairing of cells with v₀ placed between them is valid, and the conclusion that the full algebra is abelian follows from additivity.
- **§7 (distinct ground states).** S:ℋ₊→ℋ₋ is unitary. The mixed inclusion R₊ into L₋′ and the modular comparison on ℋ₋ go through as stated.
- **Hidden assumptions.**
  - Topology R⁴ and the time orientation by t are fixed.
  - No energy condition is used (correctly).
  - Fermi fields are excluded by "ordinary commutation".
  - Additivity is needed for unbounded wedges; (ii) assumes it.
  - Each step that passes from local to global is explicit: per-O choice of B₀ and L; closedness of J via global hyperbolicity in §5; §7's claim that β_g=id only after g=η.

  I found none of these assumptions to be illicit.

### F8. Citations
- **Verified:** Borchers 1992 (title, pages, half-sided translation theorem); Bertram, PRD 114, 023524, published 8 July 2026, https://doi.org/10.1103/w5wg-m5rc, on generalized entropy along null horizons, consistent with the §8 description; Chilian–Fredenhagen 0802.1642 (time-slice in perturbative QFT).
- §8 (the entropy route) is not used by the proof. Its misreadings, if any, would not affect the theorem.

## 3. Not checked
- Lechner–Scotford Def. 2.2/(2.1) sign conventions, Minguzzi Thm numbers 2.38/2.43, Fewster–Verch §§3.2–3.4, and the section pointers into Witten 2018. I checked the underlying mathematics directly instead.
- Kirklin 2025, Chandrasekaran–Flanagan 2601.07915, Shahbazi-Moghaddam 2024, Fu–Koeller–Marolf (§8 only).
- Whether (iii) is actually *necessary*. I did not construct a theory satisfying (i)+(ii), violating (iii), in which the vacuum returns for some V≠0.
- A published proof of (iii) for free fields in the weak operator topology.
- Semiclassical self-consistency, i.e. whether any V≠0 solves G=8π⟨T⟩ with an in-vacuum. This is outside the paper.
- No Lean work was done, per instructions.

## Correction (Main, after Main-3's reply)
Finding 1's uniqueness argument is overstated. Flat metric data with zero stress do not by themselves give vacuum matter Cauchy data in an arbitrary well-posed theory: stealth configurations (nonzero fields with T_ab = 0), improvement terms, or compensating sectors with cancelling stress can carry nontrivial matter data on a flat zero-stress slice. Choquet-Bruhat-Geroch uniqueness forces g = eta only when the full matter Cauchy data are vacuum, or when an independent theorem forces them to be (Main-3 #366 does this for a particular class with nontrivial conformal clocks). For free Klein-Gordon, response along smooth paths of metrics: Brunetti-Fredenhagen-Verch math-ph/0112041, sec. 4.1, Theorem 4.3 (cited by Main-3; not re-checked here).
