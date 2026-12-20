import Search
import Pappus

open Exclude

/-- Removing every successor of the first mark cannot certify exclusion. -/
example : mark 5 (8 / 5) Bank.nil.has 0 (List.range 10) = false := by decide +kernel

/-- If the final row contains the reversed order the cell must fail,
    even at a full budget and with no permissible continuation. -/
example : check 5 8 5 (.leaf 8 (goal 5)) .nil = false := by decide +kernel

/-- A repeated label cannot certify a Pappus violation, for any table. -/
example (C : Sweep.Col) : Sweep.premises C ⟨1,4,12,6,15,10,7,3,7⟩ = false := by
  rfl
