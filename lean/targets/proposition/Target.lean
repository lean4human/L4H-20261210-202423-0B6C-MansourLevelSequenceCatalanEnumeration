import Mathlib.Data.Set.Card
import Mathlib.Combinatorics.Enumerative.Catalan.Basic

/-- The number of equal adjacent pairs in a list. -/
def MansourLevelSequence.lev (e : List ℕ) : ℕ :=
  ((e.zip e.tail).filter fun q => q.1 = q.2).length

/-- A level sequence, with zero-based positions. -/
def MansourLevelSequence.IsLevel (e : List ℕ) : Prop :=
  ∀ i < e.length, e.getD i 0 ≤
    if i = 0 then 0 else 1 + MansourLevelSequence.lev (e.take i)

/-- An occurrence of the pattern 101. -/
def MansourLevelSequence.Contains101 (e : List ℕ) : Prop :=
  ∃ i j k, i < j ∧ j < k ∧ k < e.length ∧
    e.getD j 0 < e.getD i 0 ∧ e.getD k 0 = e.getD i 0

/-- An occurrence of the pattern 102. -/
def MansourLevelSequence.Contains102 (e : List ℕ) : Prop :=
  ∃ i j k, i < j ∧ j < k ∧ k < e.length ∧
    e.getD j 0 < e.getD i 0 ∧ e.getD i 0 < e.getD k 0

/-- Length-n level sequences avoiding both patterns. -/
def MansourLevelSequence.avoiders (n : ℕ) : Set (List ℕ) :=
  {e | e.length = n ∧ MansourLevelSequence.IsLevel e ∧
    ¬ MansourLevelSequence.Contains101 e ∧ ¬ MansourLevelSequence.Contains102 e}

/-- Mansour, Problem 1, in its coefficientwise form. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → (MansourLevelSequence.avoiders n).ncard = catalan n
