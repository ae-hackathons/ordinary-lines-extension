import Proof4Part0
import Proof4Part1
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000

private theorem combine {pivot : Nat} {l r : Bank} {f : Test}
    (a : l.all f = true) (b : r.all f = true) :
    (Bank.node pivot l r).all f = true := by
  rw [Bank.all, a, b]
  rfl
theorem init4 : mark 4 (6/4) t4_1.has 0 (List.range 11) = true := by decide +kernel
theorem ok4_1 : check 4 6 1 t4_1 t4_2 = true := good_t4_1
theorem good_t4_2a : t4_2a.all (cell 4 (2*6/4) t4_2 (follow 4 6 2 t4_3)) = true := combine (pivot := 41203775126083) good_t4_2aa good_t4_2ab
theorem good_t4_2b : t4_2b.all (cell 4 (2*6/4) t4_2 (follow 4 6 2 t4_3)) = true := combine (pivot := 145558472037283) good_t4_2ba good_t4_2bb
theorem good_t4_2 : t4_2.all (cell 4 (2*6/4) t4_2 (follow 4 6 2 t4_3)) = true := combine (pivot := 80608607353363) good_t4_2a good_t4_2b
theorem ok4_2 : check 4 6 2 t4_2 t4_3 = true := good_t4_2
theorem good_t4_3 : t4_3.all (cell 4 (3*6/4) t4_3 (follow 4 6 3 t4_4)) = true := combine (pivot := 124474997777444) good_t4_3a good_t4_3b
theorem ok4_3 : check 4 6 3 t4_3 t4_4 = true := good_t4_3
theorem good_t4_4a : t4_4a.all (cell 4 (4*6/4) t4_4 (follow 4 6 4 Bank.nil)) = true := combine (pivot := 23586083990086) good_t4_4aa good_t4_4ab
theorem good_t4_4b : t4_4b.all (cell 4 (4*6/4) t4_4 (follow 4 6 4 Bank.nil)) = true := combine (pivot := 114667581674806) good_t4_4ba good_t4_4bb
theorem good_t4_4 : t4_4.all (cell 4 (4*6/4) t4_4 (follow 4 6 4 Bank.nil)) = true := combine (pivot := 105862917216166) good_t4_4a good_t4_4b
theorem ok4_4 : check 4 6 4 t4_4 Bank.nil = true := good_t4_4
#print axioms ok4_4
end Exclude
