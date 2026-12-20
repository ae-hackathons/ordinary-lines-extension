import Rows3
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000
theorem good_t3_1aa : t3_1aa.all (cell 3 (1*6/3) t3_1 (follow 3 6 1 t3_2)) = true := by decide +kernel
theorem good_t3_2baaa : t3_2baaa.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := by decide +kernel
theorem good_t3_3aaabaa : t3_3aaabaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3abaaaa : t3_3abaaaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3abbbaa : t3_3abbbaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3babaaa : t3_3babaaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3bbabaa : t3_3bbabaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
end Exclude
