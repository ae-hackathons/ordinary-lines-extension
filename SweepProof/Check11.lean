import Rows11
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000

private theorem combine {pivot : Nat} {l r : Bank} {f : Test}
    (a : l.all f = true) (b : r.all f = true) :
    (Bank.node pivot l r).all f = true := by
  rw [Bank.all, a, b]
  rfl
theorem init11 : mark 11 (8/11) t11_1.has 0 (List.range 4) = true := by decide +kernel
theorem good_t11_1 : t11_1.all (cell 11 (1*8/11) t11_1 (follow 11 8 1 t11_2)) = true := by decide +kernel
theorem ok11_1 : check 11 8 1 t11_1 t11_2 = true := good_t11_1
theorem good_t11_2 : t11_2.all (cell 11 (2*8/11) t11_2 (follow 11 8 2 t11_3)) = true := by decide +kernel
theorem ok11_2 : check 11 8 2 t11_2 t11_3 = true := good_t11_2
theorem good_t11_3 : t11_3.all (cell 11 (3*8/11) t11_3 (follow 11 8 3 t11_4)) = true := by decide +kernel
theorem ok11_3 : check 11 8 3 t11_3 t11_4 = true := good_t11_3
theorem good_t11_4 : t11_4.all (cell 11 (4*8/11) t11_4 (follow 11 8 4 t11_5)) = true := by decide +kernel
theorem ok11_4 : check 11 8 4 t11_4 t11_5 = true := good_t11_4
theorem good_t11_5 : t11_5.all (cell 11 (5*8/11) t11_5 (follow 11 8 5 t11_6)) = true := by decide +kernel
theorem ok11_5 : check 11 8 5 t11_5 t11_6 = true := good_t11_5
theorem good_t11_6 : t11_6.all (cell 11 (6*8/11) t11_6 (follow 11 8 6 t11_7)) = true := by decide +kernel
theorem ok11_6 : check 11 8 6 t11_6 t11_7 = true := good_t11_6
theorem good_t11_7 : t11_7.all (cell 11 (7*8/11) t11_7 (follow 11 8 7 t11_8)) = true := by decide +kernel
theorem ok11_7 : check 11 8 7 t11_7 t11_8 = true := good_t11_7
theorem good_t11_8 : t11_8.all (cell 11 (8*8/11) t11_8 (follow 11 8 8 t11_9)) = true := by decide +kernel
theorem ok11_8 : check 11 8 8 t11_8 t11_9 = true := good_t11_8
theorem good_t11_9 : t11_9.all (cell 11 (9*8/11) t11_9 (follow 11 8 9 t11_10)) = true := by decide +kernel
theorem ok11_9 : check 11 8 9 t11_9 t11_10 = true := good_t11_9
theorem good_t11_10 : t11_10.all (cell 11 (10*8/11) t11_10 (follow 11 8 10 t11_11)) = true := by decide +kernel
theorem ok11_10 : check 11 8 10 t11_10 t11_11 = true := good_t11_10
theorem good_t11_11 : t11_11.all (cell 11 (11*8/11) t11_11 (follow 11 8 11 Bank.nil)) = true := by decide +kernel
theorem ok11_11 : check 11 8 11 t11_11 Bank.nil = true := good_t11_11
#print axioms ok11_11
end Exclude
