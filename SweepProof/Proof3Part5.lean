import Rows3
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000
theorem good_t3_2aaab : t3_2aaab.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := by decide +kernel
theorem good_t3_2bbab : t3_2bbab.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := by decide +kernel
theorem good_t3_3aabaab : t3_3aabaab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3ababab : t3_3ababab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3baaaab : t3_3baaaab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3babbab : t3_3babbab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3bbbaab : t3_3bbbaab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
end Exclude
