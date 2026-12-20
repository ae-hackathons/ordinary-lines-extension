import Rows6
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000

private theorem combine {pivot : Nat} {l r : Bank} {f : Test}
    (a : l.all f = true) (b : r.all f = true) :
    (Bank.node pivot l r).all f = true := by
  rw [Bank.all, a, b]
  rfl
theorem init6 : mark 6 (8/6) t6_1.has 0 (List.range 9) = true := by decide +kernel
theorem good_t6_1 : t6_1.all (cell 6 (1*8/6) t6_1 (follow 6 8 1 t6_2)) = true := by decide +kernel
theorem ok6_1 : check 6 8 1 t6_1 t6_2 = true := good_t6_1
theorem good_t6_2 : t6_2.all (cell 6 (2*8/6) t6_2 (follow 6 8 2 t6_3)) = true := by decide +kernel
theorem ok6_2 : check 6 8 2 t6_2 t6_3 = true := good_t6_2
theorem good_t6_3 : t6_3.all (cell 6 (3*8/6) t6_3 (follow 6 8 3 t6_4)) = true := by decide +kernel
theorem ok6_3 : check 6 8 3 t6_3 t6_4 = true := good_t6_3
theorem good_t6_4 : t6_4.all (cell 6 (4*8/6) t6_4 (follow 6 8 4 t6_5)) = true := by decide +kernel
theorem ok6_4 : check 6 8 4 t6_4 t6_5 = true := good_t6_4
theorem good_t6_5 : t6_5.all (cell 6 (5*8/6) t6_5 (follow 6 8 5 t6_6)) = true := by decide +kernel
theorem ok6_5 : check 6 8 5 t6_5 t6_6 = true := good_t6_5
theorem good_t6_6 : t6_6.all (cell 6 (6*8/6) t6_6 (follow 6 8 6 Bank.nil)) = true := by decide +kernel
theorem ok6_6 : check 6 8 6 t6_6 Bank.nil = true := good_t6_6
#print axioms ok6_6
end Exclude
