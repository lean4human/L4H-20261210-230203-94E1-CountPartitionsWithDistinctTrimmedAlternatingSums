-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Words.Compositions.TrimmedAlternatingPartitions

private theorem a392698SumsFrom_eq_upstream (z : ℤ) (parts : List ℕ) :
    a392698SumsFrom z parts =
      D5.S1.Words.Compositions.TrimmedAlternatingPartitions.sumsFrom z parts := by
  induction parts generalizing z with
  | nil => rfl
  | cons part rest ih =>
      simp only [a392698SumsFrom, D5.S1.Words.Compositions.TrimmedAlternatingPartitions.sumsFrom, ih]

theorem wishpool_solution : wishpool_target_prop := by
  intro n
  have upstreamCount :=
    D5.S1.Words.Compositions.TrimmedAlternatingPartitions.card_trimmedSums_eq_distincts n
  refine Eq.trans (congrArg (fun s : Finset (Nat.Partition n) => s.card) ?_) upstreamCount
  apply Finset.ext
  intro p
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, a392698TrimmedSums,
    D5.S1.Words.Compositions.TrimmedAlternatingPartitions.trimmedSums,
    a392698SumsFrom_eq_upstream]
