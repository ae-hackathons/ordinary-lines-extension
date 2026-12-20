import Rows5
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000
theorem good_t5_2a : t5_2a.all (cell 5 (2*8/5) t5_2 (follow 5 8 2 t5_3)) = true := by decide +kernel
theorem good_t5_3 : t5_3.all (cell 5 (3*8/5) t5_3 (follow 5 8 3 t5_4)) = true := by decide +kernel
theorem good_t5_4b : t5_4b.all (cell 5 (4*8/5) t5_4 (follow 5 8 4 t5_5)) = true := by decide +kernel
theorem good_t5_5ab : t5_5ab.all (cell 5 (5*8/5) t5_5 (follow 5 8 5 Bank.nil)) = true := by decide +kernel
theorem good_t5_5bb : t5_5bb.all (cell 5 (5*8/5) t5_5 (follow 5 8 5 Bank.nil)) = true := by decide +kernel
end Exclude
