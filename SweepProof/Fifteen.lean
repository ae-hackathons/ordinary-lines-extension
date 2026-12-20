import Recut
import Check3
import Check4
import Check5
import Check6
import Check7
import Check8
import Check9
import Check10
import Check11
import Check12
import Check13
import Check14

namespace Exclude

theorem blocked3 : Blocked 3 6 :=
  certified init3
    (.more (by decide) ok3_1 (.more (by decide) ok3_2 (.last ok3_3)))

theorem blocked4 : Blocked 4 6 :=
  certified init4
    (.more (by decide) ok4_1 (.more (by decide) ok4_2 (.more (by decide) ok4_3 (.last ok4_4))))

theorem blocked5 : Blocked 5 8 :=
  certified init5
    (.more (by decide) ok5_1 (.more (by decide) ok5_2 (.more (by decide) ok5_3 (.more (by decide) ok5_4 (.last ok5_5)))))

theorem blocked6 : Blocked 6 8 :=
  certified init6
    (.more (by decide) ok6_1 (.more (by decide) ok6_2 (.more (by decide) ok6_3 (.more (by decide) ok6_4 (.more (by decide) ok6_5 (.last ok6_6))))))

theorem blocked7 : Blocked 7 8 :=
  certified init7
    (.more (by decide) ok7_1 (.more (by decide) ok7_2 (.more (by decide) ok7_3 (.more (by decide) ok7_4 (.more (by decide) ok7_5 (.more (by decide) ok7_6 (.last ok7_7)))))))

theorem blocked8 : Blocked 8 8 :=
  certified init8
    (.more (by decide) ok8_1 (.more (by decide) ok8_2 (.more (by decide) ok8_3 (.more (by decide) ok8_4 (.more (by decide) ok8_5 (.more (by decide) ok8_6 (.more (by decide) ok8_7 (.last ok8_8))))))))

theorem blocked9 : Blocked 9 8 :=
  certified init9
    (.more (by decide) ok9_1 (.more (by decide) ok9_2 (.more (by decide) ok9_3 (.more (by decide) ok9_4 (.more (by decide) ok9_5 (.more (by decide) ok9_6 (.more (by decide) ok9_7 (.more (by decide) ok9_8 (.last ok9_9)))))))))

theorem blocked10 : Blocked 10 8 :=
  certified init10
    (.more (by decide) ok10_1 (.more (by decide) ok10_2 (.more (by decide) ok10_3 (.more (by decide) ok10_4 (.more (by decide) ok10_5 (.more (by decide) ok10_6 (.more (by decide) ok10_7 (.more (by decide) ok10_8 (.more (by decide) ok10_9 (.last ok10_10))))))))))

theorem blocked11 : Blocked 11 8 :=
  certified init11
    (.more (by decide) ok11_1 (.more (by decide) ok11_2 (.more (by decide) ok11_3 (.more (by decide) ok11_4 (.more (by decide) ok11_5 (.more (by decide) ok11_6 (.more (by decide) ok11_7 (.more (by decide) ok11_8 (.more (by decide) ok11_9 (.more (by decide) ok11_10 (.last ok11_11)))))))))))

theorem blocked12 : Blocked 12 8 :=
  certified init12
    (.more (by decide) ok12_1 (.more (by decide) ok12_2 (.more (by decide) ok12_3 (.more (by decide) ok12_4 (.more (by decide) ok12_5 (.more (by decide) ok12_6 (.more (by decide) ok12_7 (.more (by decide) ok12_8 (.more (by decide) ok12_9 (.more (by decide) ok12_10 (.more (by decide) ok12_11 (.last ok12_12))))))))))))

theorem blocked13 : Blocked 13 8 :=
  certified init13
    (.more (by decide) ok13_1 (.more (by decide) ok13_2 (.more (by decide) ok13_3 (.more (by decide) ok13_4 (.more (by decide) ok13_5 (.more (by decide) ok13_6 (.more (by decide) ok13_7 (.more (by decide) ok13_8 (.more (by decide) ok13_9 (.more (by decide) ok13_10 (.more (by decide) ok13_11 (.more (by decide) ok13_12 (.last ok13_13)))))))))))))

theorem blocked14 : Blocked 14 8 :=
  certified init14
    (.more (by decide) ok14_1 (.more (by decide) ok14_2 (.more (by decide) ok14_3 (.more (by decide) ok14_4 (.more (by decide) ok14_5 (.more (by decide) ok14_6 (.more (by decide) ok14_7 (.more (by decide) ok14_8 (.more (by decide) ok14_9 (.more (by decide) ok14_10 (.more (by decide) ok14_11 (.more (by decide) ok14_12 (.more (by decide) ok14_13 (.last ok14_14))))))))))))))

theorem all_cases (m : Nat) (lo : 3 ≤ m) (hi : m < 15) : Blocked m (budget m) := by
  have cases15 : m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨ m = 12 ∨ m = 13 ∨ m = 14 := by omega
  rcases cases15 with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact blocked3
  · exact blocked4
  · exact blocked5
  · exact blocked6
  · exact blocked7
  · exact blocked8
  · exact blocked9
  · exact blocked10
  · exact blocked11
  · exact blocked12
  · exact blocked13
  · exact blocked14

/-- All abstract 15-point marked sweeps pay at least nine, even when
    labels may repeat across crossing events. The trace must reverse the
    starting order and its total crossing weight must be n choose 2. -/
theorem fifteen_sweep {m : Nat} {p : Row} {costs : List Nat}
    (lo : 3 ≤ m) (hi : m < 15) (size : p.length = 15 - m)
    (distinct : p.Nodup) (stages : costs.length = m)
    (h : Trace m p p.reverse costs (pairs p.length)) : 9 ≤ costs.sum :=
  finite_bound lo (all_cases m lo hi) size distinct stages h

#print axioms Exclude.fifteen_sweep
end Exclude
