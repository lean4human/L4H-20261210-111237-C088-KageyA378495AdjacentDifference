-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Derangements.AdjacentDifferenceRefutation

open D5.S3.Combinatorics.Derangements

private theorem a378495Derangements_eq (n : ℕ) :
    a378495Derangements n = TerminalDifference.D n := by
  classical
  apply Finset.ext
  intro p
  simp only [a378495Derangements, TerminalDifference.D, Finset.mem_filter,
    Finset.mem_univ, true_and]

private theorem a378495Count_eq (n k : ℕ) :
    a378495Count n k = TerminalDifference.T n k := by
  classical
  unfold a378495Count TerminalDifference.T
  apply congrArg Finset.card
  apply Finset.ext
  intro p
  simp only [Finset.mem_filter, a378495Derangements_eq]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, AdjacentDifferenceRefutation.claim, a378495Count_eq,
    a238474Value, AdjacentDifferenceRefutation.b] using AdjacentDifferenceRefutation.result
