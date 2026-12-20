import Rows3
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000
theorem good_t3_2aaaa : t3_2aaaa.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := by decide +kernel
theorem good_t3_2bbaa : t3_2bbaa.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := by decide +kernel
theorem good_t3_3aabaaa : t3_3aabaaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3ababaa : t3_3ababaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3baaaaa : t3_3baaaaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3babbaa : t3_3babbaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3bbbaaa : t3_3bbbaaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
end Exclude
