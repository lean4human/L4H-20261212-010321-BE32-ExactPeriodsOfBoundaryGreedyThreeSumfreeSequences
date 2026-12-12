-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Words.Sumfree.GreedyThreeSumfreeBoundaryClassification

open D5.S1.Words.Sumfree.GreedyThreeSumfreeBoundaryClassification (classification)
open D5.S1.Words.Sumfree.GreedyThreeSumfreeGeneralFamily (S PeriodFrom)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hClaim
  have hperiod : ∃ N : Nat, PeriodFrom (S 1 3 4) 31 N :=
    (hClaim 4 (by decide) (by decide) (by decide)).1
  obtain ⟨_, _, _, _, _, _, _, hshift, _⟩ := (classification 4 (by decide)).2
  have hdiv : 27 ∣ 31 := (hshift 31 (by decide)).mp hperiod
  exact (by decide : ¬ (27 ∣ 31)) hdiv
