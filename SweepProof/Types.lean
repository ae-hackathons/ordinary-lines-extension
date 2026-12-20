import Mathlib.Data.Real.Irrational
import Mathlib.Tactic.Ring

namespace Ordinary
abbrev Point := ℝ × ℝ

def Col (a b c : Point) : Prop :=
  (b.1 - a.1) * (c.2 - a.2) = (b.2 - a.2) * (c.1 - a.1)

variable {n : ℕ}

def Spans (P : Fin n → Point) := ∃ i j k, ¬ Col (P i) (P j) (P k)

/-- Each line with exactly two indexed points has a unique pair i < j. -/
def IsOrdinary (P : Fin n → Point) (i j : Fin n) : Prop :=
  i < j ∧ ∀ k, Col (P i) (P j) (P k) → k = i ∨ k = j

noncomputable def count (P : Fin n → Point) : ℕ := by
  classical
  exact (Finset.univ.filter fun ij : Fin n × Fin n => IsOrdinary P ij.1 ij.2).card

def Attained (n k : ℕ) :=
  ∃ P : Fin n → Point, Function.Injective P ∧ Spans P ∧ count P = k

def Lower (n k : ℕ) :=
  ∀ P : Fin n → Point, Function.Injective P → Spans P → k ≤ count P

end Ordinary
