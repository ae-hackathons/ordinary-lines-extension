import Rows10
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000

private theorem combine {pivot : Nat} {l r : Bank} {f : Test}
    (a : l.all f = true) (b : r.all f = true) :
    (Bank.node pivot l r).all f = true := by
  rw [Bank.all, a, b]
  rfl
theorem init10 : mark 10 (8/10) t10_1.has 0 (List.range 5) = true := by decide +kernel
theorem good_t10_1 : t10_1.all (cell 10 (1*8/10) t10_1 (follow 10 8 1 t10_2)) = true := by decide +kernel
theorem ok10_1 : check 10 8 1 t10_1 t10_2 = true := good_t10_1
theorem good_t10_2 : t10_2.all (cell 10 (2*8/10) t10_2 (follow 10 8 2 t10_3)) = true := by decide +kernel
theorem ok10_2 : check 10 8 2 t10_2 t10_3 = true := good_t10_2
theorem good_t10_3 : t10_3.all (cell 10 (3*8/10) t10_3 (follow 10 8 3 t10_4)) = true := by decide +kernel
theorem ok10_3 : check 10 8 3 t10_3 t10_4 = true := good_t10_3
theorem good_t10_4 : t10_4.all (cell 10 (4*8/10) t10_4 (follow 10 8 4 t10_5)) = true := by decide +kernel
theorem ok10_4 : check 10 8 4 t10_4 t10_5 = true := good_t10_4
theorem good_t10_5 : t10_5.all (cell 10 (5*8/10) t10_5 (follow 10 8 5 t10_6)) = true := by decide +kernel
theorem ok10_5 : check 10 8 5 t10_5 t10_6 = true := good_t10_5
theorem good_t10_6 : t10_6.all (cell 10 (6*8/10) t10_6 (follow 10 8 6 t10_7)) = true := by decide +kernel
theorem ok10_6 : check 10 8 6 t10_6 t10_7 = true := good_t10_6
theorem good_t10_7 : t10_7.all (cell 10 (7*8/10) t10_7 (follow 10 8 7 t10_8)) = true := by decide +kernel
theorem ok10_7 : check 10 8 7 t10_7 t10_8 = true := good_t10_7
theorem good_t10_8 : t10_8.all (cell 10 (8*8/10) t10_8 (follow 10 8 8 t10_9)) = true := by decide +kernel
theorem ok10_8 : check 10 8 8 t10_8 t10_9 = true := good_t10_8
theorem good_t10_9 : t10_9.all (cell 10 (9*8/10) t10_9 (follow 10 8 9 t10_10)) = true := by decide +kernel
theorem ok10_9 : check 10 8 9 t10_9 t10_10 = true := good_t10_9
theorem good_t10_10 : t10_10.all (cell 10 (10*8/10) t10_10 (follow 10 8 10 Bank.nil)) = true := by decide +kernel
theorem ok10_10 : check 10 8 10 t10_10 Bank.nil = true := good_t10_10
#print axioms ok10_10
end Exclude
