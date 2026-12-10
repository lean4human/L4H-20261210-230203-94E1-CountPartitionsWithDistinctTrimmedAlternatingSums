import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Data.Fintype.Card

def a392698SumsFrom (z : ℤ) : List ℕ → List ℤ
  | [] => []
  | a :: q => ((a : ℤ) - z) :: a392698SumsFrom ((a : ℤ) - z) q

def a392698TrimmedSums (q : List ℕ) : List ℤ := a392698SumsFrom 0 q

open scoped Classical in
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    ((Finset.univ : Finset (Nat.Partition n)).filter
      (fun p => (a392698TrimmedSums (p.parts.sort (· ≥ ·))).Nodup)).card =
    (Nat.Partition.distincts (n + 1)).card
