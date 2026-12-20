import Rows4
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000
theorem good_t4_1 : t4_1.all (cell 4 (1*6/4) t4_1 (follow 4 6 1 t4_2)) = true := by decide +kernel
theorem good_t4_2ab : t4_2ab.all (cell 4 (2*6/4) t4_2 (follow 4 6 2 t4_3)) = true := by decide +kernel
theorem good_t4_2bb : t4_2bb.all (cell 4 (2*6/4) t4_2 (follow 4 6 2 t4_3)) = true := by decide +kernel
theorem good_t4_3b : t4_3b.all (cell 4 (3*6/4) t4_3 (follow 4 6 3 t4_4)) = true := by decide +kernel
theorem good_t4_4ab : t4_4ab.all (cell 4 (4*6/4) t4_4 (follow 4 6 4 Bank.nil)) = true := by decide +kernel
theorem good_t4_4bb : t4_4bb.all (cell 4 (4*6/4) t4_4 (follow 4 6 4 Bank.nil)) = true := by decide +kernel
end Exclude
