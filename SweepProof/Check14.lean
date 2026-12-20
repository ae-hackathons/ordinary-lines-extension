import Rows14
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000

private theorem combine {pivot : Nat} {l r : Bank} {f : Test}
    (a : l.all f = true) (b : r.all f = true) :
    (Bank.node pivot l r).all f = true := by
  rw [Bank.all, a, b]
  rfl
theorem init14 : mark 14 (8/14) t14_1.has 0 (List.range 1) = true := by decide +kernel
theorem good_t14_1 : t14_1.all (cell 14 (1*8/14) t14_1 (follow 14 8 1 t14_2)) = true := by decide +kernel
theorem ok14_1 : check 14 8 1 t14_1 t14_2 = true := good_t14_1
theorem good_t14_2 : t14_2.all (cell 14 (2*8/14) t14_2 (follow 14 8 2 t14_3)) = true := by decide +kernel
theorem ok14_2 : check 14 8 2 t14_2 t14_3 = true := good_t14_2
theorem good_t14_3 : t14_3.all (cell 14 (3*8/14) t14_3 (follow 14 8 3 t14_4)) = true := by decide +kernel
theorem ok14_3 : check 14 8 3 t14_3 t14_4 = true := good_t14_3
theorem good_t14_4 : t14_4.all (cell 14 (4*8/14) t14_4 (follow 14 8 4 t14_5)) = true := by decide +kernel
theorem ok14_4 : check 14 8 4 t14_4 t14_5 = true := good_t14_4
theorem good_t14_5 : t14_5.all (cell 14 (5*8/14) t14_5 (follow 14 8 5 t14_6)) = true := by decide +kernel
theorem ok14_5 : check 14 8 5 t14_5 t14_6 = true := good_t14_5
theorem good_t14_6 : t14_6.all (cell 14 (6*8/14) t14_6 (follow 14 8 6 t14_7)) = true := by decide +kernel
theorem ok14_6 : check 14 8 6 t14_6 t14_7 = true := good_t14_6
theorem good_t14_7 : t14_7.all (cell 14 (7*8/14) t14_7 (follow 14 8 7 t14_8)) = true := by decide +kernel
theorem ok14_7 : check 14 8 7 t14_7 t14_8 = true := good_t14_7
theorem good_t14_8 : t14_8.all (cell 14 (8*8/14) t14_8 (follow 14 8 8 t14_9)) = true := by decide +kernel
theorem ok14_8 : check 14 8 8 t14_8 t14_9 = true := good_t14_8
theorem good_t14_9 : t14_9.all (cell 14 (9*8/14) t14_9 (follow 14 8 9 t14_10)) = true := by decide +kernel
theorem ok14_9 : check 14 8 9 t14_9 t14_10 = true := good_t14_9
theorem good_t14_10 : t14_10.all (cell 14 (10*8/14) t14_10 (follow 14 8 10 t14_11)) = true := by decide +kernel
theorem ok14_10 : check 14 8 10 t14_10 t14_11 = true := good_t14_10
theorem good_t14_11 : t14_11.all (cell 14 (11*8/14) t14_11 (follow 14 8 11 t14_12)) = true := by decide +kernel
theorem ok14_11 : check 14 8 11 t14_11 t14_12 = true := good_t14_11
theorem good_t14_12 : t14_12.all (cell 14 (12*8/14) t14_12 (follow 14 8 12 t14_13)) = true := by decide +kernel
theorem ok14_12 : check 14 8 12 t14_12 t14_13 = true := good_t14_12
theorem good_t14_13 : t14_13.all (cell 14 (13*8/14) t14_13 (follow 14 8 13 t14_14)) = true := by decide +kernel
theorem ok14_13 : check 14 8 13 t14_13 t14_14 = true := good_t14_13
theorem good_t14_14 : t14_14.all (cell 14 (14*8/14) t14_14 (follow 14 8 14 Bank.nil)) = true := by decide +kernel
theorem ok14_14 : check 14 8 14 t14_14 Bank.nil = true := good_t14_14
#print axioms ok14_14
end Exclude
