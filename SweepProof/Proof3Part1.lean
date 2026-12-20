import Rows3
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000
theorem good_t3_1ab : t3_1ab.all (cell 3 (1*6/3) t3_1 (follow 3 6 1 t3_2)) = true := by decide +kernel
theorem good_t3_2baab : t3_2baab.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := by decide +kernel
theorem good_t3_3aaabab : t3_3aaabab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3abaaab : t3_3abaaab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3abbbab : t3_3abbbab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3babaab : t3_3babaab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3bbabab : t3_3bbabab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
end Exclude
