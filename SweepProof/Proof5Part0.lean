import Rows5
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000
theorem good_t5_1 : t5_1.all (cell 5 (1*8/5) t5_1 (follow 5 8 1 t5_2)) = true := by decide +kernel
theorem good_t5_2b : t5_2b.all (cell 5 (2*8/5) t5_2 (follow 5 8 2 t5_3)) = true := by decide +kernel
theorem good_t5_4a : t5_4a.all (cell 5 (4*8/5) t5_4 (follow 5 8 4 t5_5)) = true := by decide +kernel
theorem good_t5_5aa : t5_5aa.all (cell 5 (5*8/5) t5_5 (follow 5 8 5 Bank.nil)) = true := by decide +kernel
theorem good_t5_5ba : t5_5ba.all (cell 5 (5*8/5) t5_5 (follow 5 8 5 Bank.nil)) = true := by decide +kernel
end Exclude
