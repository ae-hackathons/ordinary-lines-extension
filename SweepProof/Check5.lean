import Proof5Part0
import Proof5Part1
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000

private theorem combine {pivot : Nat} {l r : Bank} {f : Test}
    (a : l.all f = true) (b : r.all f = true) :
    (Bank.node pivot l r).all f = true := by
  rw [Bank.all, a, b]
  rfl
theorem init5 : mark 5 (8/5) t5_1.has 0 (List.range 10) = true := by decide +kernel
theorem ok5_1 : check 5 8 1 t5_1 t5_2 = true := good_t5_1
theorem good_t5_2 : t5_2.all (cell 5 (2*8/5) t5_2 (follow 5 8 2 t5_3)) = true := combine (pivot := 4975604597523) good_t5_2a good_t5_2b
theorem ok5_2 : check 5 8 2 t5_2 t5_3 = true := good_t5_2
theorem ok5_3 : check 5 8 3 t5_3 t5_4 = true := good_t5_3
theorem good_t5_4 : t5_4.all (cell 5 (4*8/5) t5_4 (follow 5 8 4 t5_5)) = true := combine (pivot := 2630668859286) good_t5_4a good_t5_4b
theorem ok5_4 : check 5 8 4 t5_4 t5_5 = true := good_t5_4
theorem good_t5_5a : t5_5a.all (cell 5 (5*8/5) t5_5 (follow 5 8 5 Bank.nil)) = true := combine (pivot := 422116407127) good_t5_5aa good_t5_5ab
theorem good_t5_5b : t5_5b.all (cell 5 (5*8/5) t5_5 (follow 5 8 5 Bank.nil)) = true := combine (pivot := 4811043992406) good_t5_5ba good_t5_5bb
theorem good_t5_5 : t5_5.all (cell 5 (5*8/5) t5_5 (follow 5 8 5 Bank.nil)) = true := combine (pivot := 3713018394968) good_t5_5a good_t5_5b
theorem ok5_5 : check 5 8 5 t5_5 Bank.nil = true := good_t5_5
#print axioms ok5_5
end Exclude
