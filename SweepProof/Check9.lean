import Rows9
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000

private theorem combine {pivot : Nat} {l r : Bank} {f : Test}
    (a : l.all f = true) (b : r.all f = true) :
    (Bank.node pivot l r).all f = true := by
  rw [Bank.all, a, b]
  rfl
theorem init9 : mark 9 (8/9) t9_1.has 0 (List.range 6) = true := by decide +kernel
theorem good_t9_1 : t9_1.all (cell 9 (1*8/9) t9_1 (follow 9 8 1 t9_2)) = true := by decide +kernel
theorem ok9_1 : check 9 8 1 t9_1 t9_2 = true := good_t9_1
theorem good_t9_2 : t9_2.all (cell 9 (2*8/9) t9_2 (follow 9 8 2 t9_3)) = true := by decide +kernel
theorem ok9_2 : check 9 8 2 t9_2 t9_3 = true := good_t9_2
theorem good_t9_3 : t9_3.all (cell 9 (3*8/9) t9_3 (follow 9 8 3 t9_4)) = true := by decide +kernel
theorem ok9_3 : check 9 8 3 t9_3 t9_4 = true := good_t9_3
theorem good_t9_4 : t9_4.all (cell 9 (4*8/9) t9_4 (follow 9 8 4 t9_5)) = true := by decide +kernel
theorem ok9_4 : check 9 8 4 t9_4 t9_5 = true := good_t9_4
theorem good_t9_5 : t9_5.all (cell 9 (5*8/9) t9_5 (follow 9 8 5 t9_6)) = true := by decide +kernel
theorem ok9_5 : check 9 8 5 t9_5 t9_6 = true := good_t9_5
theorem good_t9_6 : t9_6.all (cell 9 (6*8/9) t9_6 (follow 9 8 6 t9_7)) = true := by decide +kernel
theorem ok9_6 : check 9 8 6 t9_6 t9_7 = true := good_t9_6
theorem good_t9_7 : t9_7.all (cell 9 (7*8/9) t9_7 (follow 9 8 7 t9_8)) = true := by decide +kernel
theorem ok9_7 : check 9 8 7 t9_7 t9_8 = true := good_t9_7
theorem good_t9_8 : t9_8.all (cell 9 (8*8/9) t9_8 (follow 9 8 8 t9_9)) = true := by decide +kernel
theorem ok9_8 : check 9 8 8 t9_8 t9_9 = true := good_t9_8
theorem good_t9_9 : t9_9.all (cell 9 (9*8/9) t9_9 (follow 9 8 9 Bank.nil)) = true := by decide +kernel
theorem ok9_9 : check 9 8 9 t9_9 Bank.nil = true := good_t9_9
#print axioms ok9_9
end Exclude
