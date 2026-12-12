import Lemmas.ShellNormalization
import Lemmas.ShellRegional
import Lemmas.ShellProfile
import Lemmas.ShellEnergy
import Lemmas.ShellPoisson
open Set Filter MeasureTheory FiniteMatterClock
open scoped BigOperators Interval ContDiff Topology
noncomputable section
theorem regularStar : RegularShell starU starDensity := by
  obtain ⟨hu,hρ,hn,h0,hi,h2,ht,hI⟩ := shellRegional
  obtain ⟨_,h1,_,_,hc,he⟩ := shellProfile
  exact ⟨shellNormalization,hu,hρ,fun r hr => ⟨lt_of_lt_of_le zero_lt_one (h1 r),hn r hr⟩,fun r _ hr => ⟨hc r hr,h0 r hr⟩,hi,fun r hr => ⟨h2 r hr,he r hr⟩,ht,hI,shellPoisson,shellEnergy⟩
end
