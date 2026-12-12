import Lemmas.RegularStar
import Lemmas.ExactStar
import Lemmas.ExactVacuum
import Lemmas.MarkedStar
import Lemmas.MarkedFlat
import Lemmas.FirstOptical
import Lemmas.ClockComparison
import Lemmas.RadiusExists
open Set Filter MeasureTheory
open scoped BigOperators Interval ContDiff Topology
namespace FiniteMatterClock
noncomputable section
theorem finite_clock_counterexample : ∃ u ρ : Profile, u = starU ∧ ρ = starDensity ∧
    RegularShell u ρ ∧ ExactChargedDust u ρ ∧ ExactChargedDust flatU (fun _ => 0) ∧
    0 < surveyLength u 2 ∧ ∀ L > surveyLength u 2, ∃ R > 2,
      surveyLength u R = L ∧ surveyLength flatU L = L ∧
      MarkedExperiment u L R ∧ MarkedExperiment flatU L L ∧
      FirstLight u R (opticalClock u R) ∧ FirstLight flatU L L ∧
      0 < opticalClock u R ∧ opticalClock u R < L := by
  obtain ⟨hs, h1, hm, hlt, _⟩ := shellProfile
  obtain ⟨hp, hr⟩ := radiusExists starU hs.continuous h1
  refine ⟨starU, starDensity, rfl, rfl, regularStar, exactStar, exactVacuum, hp, ?_⟩
  intro L hL
  obtain ⟨R, hR, rfl⟩ := hr L hL
  have hpos (r : ℝ) : 0 < starU r := lt_of_lt_of_le zero_lt_one (h1 r)
  refine ⟨R, hR, rfl, flatSurvey _, markedStar R hR, markedFlat _, firstOptical _ hs hpos _ (by linarith), ?_, clockComparison _ hs.continuous h1 hm hlt R hR⟩
  simpa [opticalClock, flatU] using firstOptical flatU (by exact contDiff_const) (by intro; exact zero_lt_one) (surveyLength starU R) (by linarith)
end
end FiniteMatterClock
