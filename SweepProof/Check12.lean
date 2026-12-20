import Rows12
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000

private theorem combine {pivot : Nat} {l r : Bank} {f : Test}
    (a : l.all f = true) (b : r.all f = true) :
    (Bank.node pivot l r).all f = true := by
  rw [Bank.all, a, b]
  rfl
theorem init12 : mark 12 (8/12) t12_1.has 0 (List.range 3) = true := by decide +kernel
theorem good_t12_1 : t12_1.all (cell 12 (1*8/12) t12_1 (follow 12 8 1 t12_2)) = true := by decide +kernel
theorem ok12_1 : check 12 8 1 t12_1 t12_2 = true := good_t12_1
theorem good_t12_2 : t12_2.all (cell 12 (2*8/12) t12_2 (follow 12 8 2 t12_3)) = true := by decide +kernel
theorem ok12_2 : check 12 8 2 t12_2 t12_3 = true := good_t12_2
theorem good_t12_3 : t12_3.all (cell 12 (3*8/12) t12_3 (follow 12 8 3 t12_4)) = true := by decide +kernel
theorem ok12_3 : check 12 8 3 t12_3 t12_4 = true := good_t12_3
theorem good_t12_4 : t12_4.all (cell 12 (4*8/12) t12_4 (follow 12 8 4 t12_5)) = true := by decide +kernel
theorem ok12_4 : check 12 8 4 t12_4 t12_5 = true := good_t12_4
theorem good_t12_5 : t12_5.all (cell 12 (5*8/12) t12_5 (follow 12 8 5 t12_6)) = true := by decide +kernel
theorem ok12_5 : check 12 8 5 t12_5 t12_6 = true := good_t12_5
theorem good_t12_6 : t12_6.all (cell 12 (6*8/12) t12_6 (follow 12 8 6 t12_7)) = true := by decide +kernel
theorem ok12_6 : check 12 8 6 t12_6 t12_7 = true := good_t12_6
theorem good_t12_7 : t12_7.all (cell 12 (7*8/12) t12_7 (follow 12 8 7 t12_8)) = true := by decide +kernel
theorem ok12_7 : check 12 8 7 t12_7 t12_8 = true := good_t12_7
theorem good_t12_8 : t12_8.all (cell 12 (8*8/12) t12_8 (follow 12 8 8 t12_9)) = true := by decide +kernel
theorem ok12_8 : check 12 8 8 t12_8 t12_9 = true := good_t12_8
theorem good_t12_9 : t12_9.all (cell 12 (9*8/12) t12_9 (follow 12 8 9 t12_10)) = true := by decide +kernel
theorem ok12_9 : check 12 8 9 t12_9 t12_10 = true := good_t12_9
theorem good_t12_10 : t12_10.all (cell 12 (10*8/12) t12_10 (follow 12 8 10 t12_11)) = true := by decide +kernel
theorem ok12_10 : check 12 8 10 t12_10 t12_11 = true := good_t12_10
theorem good_t12_11 : t12_11.all (cell 12 (11*8/12) t12_11 (follow 12 8 11 t12_12)) = true := by decide +kernel
theorem ok12_11 : check 12 8 11 t12_11 t12_12 = true := good_t12_11
theorem good_t12_12 : t12_12.all (cell 12 (12*8/12) t12_12 (follow 12 8 12 Bank.nil)) = true := by decide +kernel
theorem ok12_12 : check 12 8 12 t12_12 Bank.nil = true := good_t12_12
#print axioms ok12_12
end Exclude
