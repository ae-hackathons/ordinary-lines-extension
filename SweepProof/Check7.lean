import Rows7
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000

private theorem combine {pivot : Nat} {l r : Bank} {f : Test}
    (a : l.all f = true) (b : r.all f = true) :
    (Bank.node pivot l r).all f = true := by
  rw [Bank.all, a, b]
  rfl
theorem init7 : mark 7 (8/7) t7_1.has 0 (List.range 8) = true := by decide +kernel
theorem good_t7_1 : t7_1.all (cell 7 (1*8/7) t7_1 (follow 7 8 1 t7_2)) = true := by decide +kernel
theorem ok7_1 : check 7 8 1 t7_1 t7_2 = true := good_t7_1
theorem good_t7_2 : t7_2.all (cell 7 (2*8/7) t7_2 (follow 7 8 2 t7_3)) = true := by decide +kernel
theorem ok7_2 : check 7 8 2 t7_2 t7_3 = true := good_t7_2
theorem good_t7_3 : t7_3.all (cell 7 (3*8/7) t7_3 (follow 7 8 3 t7_4)) = true := by decide +kernel
theorem ok7_3 : check 7 8 3 t7_3 t7_4 = true := good_t7_3
theorem good_t7_4 : t7_4.all (cell 7 (4*8/7) t7_4 (follow 7 8 4 t7_5)) = true := by decide +kernel
theorem ok7_4 : check 7 8 4 t7_4 t7_5 = true := good_t7_4
theorem good_t7_5 : t7_5.all (cell 7 (5*8/7) t7_5 (follow 7 8 5 t7_6)) = true := by decide +kernel
theorem ok7_5 : check 7 8 5 t7_5 t7_6 = true := good_t7_5
theorem good_t7_6 : t7_6.all (cell 7 (6*8/7) t7_6 (follow 7 8 6 t7_7)) = true := by decide +kernel
theorem ok7_6 : check 7 8 6 t7_6 t7_7 = true := good_t7_6
theorem good_t7_7 : t7_7.all (cell 7 (7*8/7) t7_7 (follow 7 8 7 Bank.nil)) = true := by decide +kernel
theorem ok7_7 : check 7 8 7 t7_7 Bank.nil = true := good_t7_7
#print axioms ok7_7
end Exclude
