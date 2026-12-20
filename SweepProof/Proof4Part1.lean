import Rows4
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000
theorem good_t4_2aa : t4_2aa.all (cell 4 (2*6/4) t4_2 (follow 4 6 2 t4_3)) = true := by decide +kernel
theorem good_t4_2ba : t4_2ba.all (cell 4 (2*6/4) t4_2 (follow 4 6 2 t4_3)) = true := by decide +kernel
theorem good_t4_3a : t4_3a.all (cell 4 (3*6/4) t4_3 (follow 4 6 3 t4_4)) = true := by decide +kernel
theorem good_t4_4aa : t4_4aa.all (cell 4 (4*6/4) t4_4 (follow 4 6 4 Bank.nil)) = true := by decide +kernel
theorem good_t4_4ba : t4_4ba.all (cell 4 (4*6/4) t4_4 (follow 4 6 4 Bank.nil)) = true := by decide +kernel
end Exclude
