import Rows8
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000

private theorem combine {pivot : Nat} {l r : Bank} {f : Test}
    (a : l.all f = true) (b : r.all f = true) :
    (Bank.node pivot l r).all f = true := by
  rw [Bank.all, a, b]
  rfl
theorem init8 : mark 8 (8/8) t8_1.has 0 (List.range 7) = true := by decide +kernel
theorem good_t8_1 : t8_1.all (cell 8 (1*8/8) t8_1 (follow 8 8 1 t8_2)) = true := by decide +kernel
theorem ok8_1 : check 8 8 1 t8_1 t8_2 = true := good_t8_1
theorem good_t8_2 : t8_2.all (cell 8 (2*8/8) t8_2 (follow 8 8 2 t8_3)) = true := by decide +kernel
theorem ok8_2 : check 8 8 2 t8_2 t8_3 = true := good_t8_2
theorem good_t8_3 : t8_3.all (cell 8 (3*8/8) t8_3 (follow 8 8 3 t8_4)) = true := by decide +kernel
theorem ok8_3 : check 8 8 3 t8_3 t8_4 = true := good_t8_3
theorem good_t8_4 : t8_4.all (cell 8 (4*8/8) t8_4 (follow 8 8 4 t8_5)) = true := by decide +kernel
theorem ok8_4 : check 8 8 4 t8_4 t8_5 = true := good_t8_4
theorem good_t8_5 : t8_5.all (cell 8 (5*8/8) t8_5 (follow 8 8 5 t8_6)) = true := by decide +kernel
theorem ok8_5 : check 8 8 5 t8_5 t8_6 = true := good_t8_5
theorem good_t8_6 : t8_6.all (cell 8 (6*8/8) t8_6 (follow 8 8 6 t8_7)) = true := by decide +kernel
theorem ok8_6 : check 8 8 6 t8_6 t8_7 = true := good_t8_6
theorem good_t8_7 : t8_7.all (cell 8 (7*8/8) t8_7 (follow 8 8 7 t8_8)) = true := by decide +kernel
theorem ok8_7 : check 8 8 7 t8_7 t8_8 = true := good_t8_7
theorem good_t8_8 : t8_8.all (cell 8 (8*8/8) t8_8 (follow 8 8 8 Bank.nil)) = true := by decide +kernel
theorem ok8_8 : check 8 8 8 t8_8 Bank.nil = true := good_t8_8
#print axioms ok8_8
end Exclude
