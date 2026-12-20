import Rows13
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000

private theorem combine {pivot : Nat} {l r : Bank} {f : Test}
    (a : l.all f = true) (b : r.all f = true) :
    (Bank.node pivot l r).all f = true := by
  rw [Bank.all, a, b]
  rfl
theorem init13 : mark 13 (8/13) t13_1.has 0 (List.range 2) = true := by decide +kernel
theorem good_t13_1 : t13_1.all (cell 13 (1*8/13) t13_1 (follow 13 8 1 t13_2)) = true := by decide +kernel
theorem ok13_1 : check 13 8 1 t13_1 t13_2 = true := good_t13_1
theorem good_t13_2 : t13_2.all (cell 13 (2*8/13) t13_2 (follow 13 8 2 t13_3)) = true := by decide +kernel
theorem ok13_2 : check 13 8 2 t13_2 t13_3 = true := good_t13_2
theorem good_t13_3 : t13_3.all (cell 13 (3*8/13) t13_3 (follow 13 8 3 t13_4)) = true := by decide +kernel
theorem ok13_3 : check 13 8 3 t13_3 t13_4 = true := good_t13_3
theorem good_t13_4 : t13_4.all (cell 13 (4*8/13) t13_4 (follow 13 8 4 t13_5)) = true := by decide +kernel
theorem ok13_4 : check 13 8 4 t13_4 t13_5 = true := good_t13_4
theorem good_t13_5 : t13_5.all (cell 13 (5*8/13) t13_5 (follow 13 8 5 t13_6)) = true := by decide +kernel
theorem ok13_5 : check 13 8 5 t13_5 t13_6 = true := good_t13_5
theorem good_t13_6 : t13_6.all (cell 13 (6*8/13) t13_6 (follow 13 8 6 t13_7)) = true := by decide +kernel
theorem ok13_6 : check 13 8 6 t13_6 t13_7 = true := good_t13_6
theorem good_t13_7 : t13_7.all (cell 13 (7*8/13) t13_7 (follow 13 8 7 t13_8)) = true := by decide +kernel
theorem ok13_7 : check 13 8 7 t13_7 t13_8 = true := good_t13_7
theorem good_t13_8 : t13_8.all (cell 13 (8*8/13) t13_8 (follow 13 8 8 t13_9)) = true := by decide +kernel
theorem ok13_8 : check 13 8 8 t13_8 t13_9 = true := good_t13_8
theorem good_t13_9 : t13_9.all (cell 13 (9*8/13) t13_9 (follow 13 8 9 t13_10)) = true := by decide +kernel
theorem ok13_9 : check 13 8 9 t13_9 t13_10 = true := good_t13_9
theorem good_t13_10 : t13_10.all (cell 13 (10*8/13) t13_10 (follow 13 8 10 t13_11)) = true := by decide +kernel
theorem ok13_10 : check 13 8 10 t13_10 t13_11 = true := good_t13_10
theorem good_t13_11 : t13_11.all (cell 13 (11*8/13) t13_11 (follow 13 8 11 t13_12)) = true := by decide +kernel
theorem ok13_11 : check 13 8 11 t13_11 t13_12 = true := good_t13_11
theorem good_t13_12 : t13_12.all (cell 13 (12*8/13) t13_12 (follow 13 8 12 t13_13)) = true := by decide +kernel
theorem ok13_12 : check 13 8 12 t13_12 t13_13 = true := good_t13_12
theorem good_t13_13 : t13_13.all (cell 13 (13*8/13) t13_13 (follow 13 8 13 Bank.nil)) = true := by decide +kernel
theorem ok13_13 : check 13 8 13 t13_13 Bank.nil = true := good_t13_13
#print axioms ok13_13
end Exclude
