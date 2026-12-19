-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Words.Compositions.TrimmedAlternatingPartitions

theorem A392698Bridge.sumsFrom_eq (z : ℤ) (parts : List ℕ) :
    a392698SumsFrom z parts =
      D5.S1.Words.Compositions.TrimmedAlternatingPartitions.sumsFrom z parts := by
  induction parts generalizing z with
  | nil => rfl
  | cons part rest ih =>
      simp only [a392698SumsFrom, D5.S1.Words.Compositions.TrimmedAlternatingPartitions.sumsFrom, ih]

theorem A392698Bridge.trimmedSums_eq (parts : List ℕ) :
    a392698TrimmedSums parts =
      D5.S1.Words.Compositions.TrimmedAlternatingPartitions.trimmedSums parts :=
  A392698Bridge.sumsFrom_eq 0 parts

theorem wishpool_solution : wishpool_target_prop := by
  intro n
  convert D5.S1.Words.Compositions.TrimmedAlternatingPartitions.card_trimmedSums_eq_distincts n
    using 3
  rw [A392698Bridge.trimmedSums_eq]
