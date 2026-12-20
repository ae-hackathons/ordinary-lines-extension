import Rows3
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000
theorem good_t3_2abaa : t3_2abaa.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := by decide +kernel
theorem good_t3_3aaaaaa : t3_3aaaaaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3aabbaa : t3_3aabbaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3abbaaa : t3_3abbaaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3baabaa : t3_3baabaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3bbaaaa : t3_3bbaaaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
theorem good_t3_3bbbbaa : t3_3bbbbaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := by decide +kernel
end Exclude
