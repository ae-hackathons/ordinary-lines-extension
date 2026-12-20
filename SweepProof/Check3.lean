import Proof3Part0
import Proof3Part1
import Proof3Part2
import Proof3Part3
import Proof3Part4
import Proof3Part5
import Proof3Part6
import Proof3Part7
import Proof3Part8
import Proof3Part9
import Proof3Part10
import Proof3Part11
namespace Exclude
set_option maxRecDepth 8192
set_option maxHeartbeats 50000000

private theorem combine {pivot : Nat} {l r : Bank} {f : Test}
    (a : l.all f = true) (b : r.all f = true) :
    (Bank.node pivot l r).all f = true := by
  rw [Bank.all, a, b]
  rfl
theorem init3 : mark 3 (6/3) t3_1.has 0 (List.range 12) = true := by decide +kernel
theorem good_t3_1a : t3_1a.all (cell 3 (1*6/3) t3_1 (follow 3 6 1 t3_2)) = true := combine (pivot := 2824330034689298) good_t3_1aa good_t3_1ab
theorem good_t3_1b : t3_1b.all (cell 3 (1*6/3) t3_1 (follow 3 6 1 t3_2)) = true := combine (pivot := 3017216258750738) good_t3_1ba good_t3_1bb
theorem good_t3_1 : t3_1.all (cell 3 (1*6/3) t3_1 (follow 3 6 1 t3_2)) = true := combine (pivot := 2929736549415698) good_t3_1a good_t3_1b
theorem ok3_1 : check 3 6 1 t3_1 t3_2 = true := good_t3_1
theorem good_t3_2aaa : t3_2aaa.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 152163606144820) good_t3_2aaaa good_t3_2aaab
theorem good_t3_2aab : t3_2aab.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 715349893017940) good_t3_2aaba good_t3_2aabb
theorem good_t3_2aa : t3_2aa.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 185178632180020) good_t3_2aaa good_t3_2aab
theorem good_t3_2aba : t3_2aba.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 1302269074160500) good_t3_2abaa good_t3_2abab
theorem good_t3_2abb : t3_2abb.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 1841339606193940) good_t3_2abba good_t3_2abbb
theorem good_t3_2ab : t3_2ab.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 1541152434110499) good_t3_2aba good_t3_2abb
theorem good_t3_2a : t3_2a.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 1029603942471460) good_t3_2aa good_t3_2ab
theorem good_t3_2baa : t3_2baa.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 2332779193107220) good_t3_2baaa good_t3_2baab
theorem good_t3_2bab : t3_2bab.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 2598521809813540) good_t3_2baba good_t3_2babb
theorem good_t3_2ba : t3_2ba.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 2438400156128020) good_t3_2baa good_t3_2bab
theorem good_t3_2bba : t3_2bba.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 2856548783469460) good_t3_2bbaa good_t3_2bbab
theorem good_t3_2bbb : t3_2bbb.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 2967720453296500) good_t3_2bbba good_t3_2bbbb
theorem good_t3_2bb : t3_2bb.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 2957705232061300) good_t3_2bba good_t3_2bbb
theorem good_t3_2b : t3_2b.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 2734522499424580) good_t3_2ba good_t3_2bb
theorem good_t3_2 : t3_2.all (cell 3 (2*6/3) t3_2 (follow 3 6 2 t3_3)) = true := combine (pivot := 2152193532830020) good_t3_2a good_t3_2b
theorem ok3_2 : check 3 6 2 t3_2 t3_3 = true := good_t3_2
theorem good_t3_3aaaaa : t3_3aaaaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 42102366105942) good_t3_3aaaaaa good_t3_3aaaaab
theorem good_t3_3aaaab : t3_3aaaab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 108071430396822) good_t3_3aaaaba good_t3_3aaaabb
theorem good_t3_3aaaa : t3_3aaaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 77140391063862) good_t3_3aaaaa good_t3_3aaaab
theorem good_t3_3aaaba : t3_3aaaba.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 148041924811061) good_t3_3aaabaa good_t3_3aaabab
theorem good_t3_3aaabb : t3_3aaabb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 342589845291702) good_t3_3aaabba good_t3_3aaabbb
theorem good_t3_3aaab : t3_3aaab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 178423738758582) good_t3_3aaaba good_t3_3aaabb
theorem good_t3_3aaa : t3_3aaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 133432582104102) good_t3_3aaaa good_t3_3aaab
theorem good_t3_3aabaa : t3_3aabaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 640434038178102) good_t3_3aabaaa good_t3_3aabaab
theorem good_t3_3aabab : t3_3aabab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 686393395884342) good_t3_3aababa good_t3_3aababb
theorem good_t3_3aaba : t3_3aaba.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 669914242898742) good_t3_3aabaa good_t3_3aabab
theorem good_t3_3aabba : t3_3aabba.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 756769841879142) good_t3_3aabbaa good_t3_3aabbab
theorem good_t3_3aabbb : t3_3aabbb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 1170295162739382) good_t3_3aabbba good_t3_3aabbbb
theorem good_t3_3aabb : t3_3aabb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 1004358966314022) good_t3_3aabba good_t3_3aabbb
theorem good_t3_3aab : t3_3aab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 712091356977462) good_t3_3aaba good_t3_3aabb
theorem good_t3_3aa : t3_3aa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 447893047756901) good_t3_3aaa good_t3_3aab
theorem good_t3_3abaaa : t3_3abaaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 1273968947720502) good_t3_3abaaaa good_t3_3abaaab
theorem good_t3_3abaab : t3_3abaab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 1541176914740262) good_t3_3abaaba good_t3_3abaabb
theorem good_t3_3abaa : t3_3abaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 1308949308526901) good_t3_3abaaa good_t3_3abaab
theorem good_t3_3ababa : t3_3ababa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 1840740187592502) good_t3_3ababaa good_t3_3ababab
theorem good_t3_3ababb : t3_3ababb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2132046071071782) good_t3_3ababba good_t3_3ababbb
theorem good_t3_3abab : t3_3abab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 1869743454728500) good_t3_3ababa good_t3_3ababb
theorem good_t3_3aba : t3_3aba.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 1735236720898422) good_t3_3abaa good_t3_3abab
theorem good_t3_3abbaa : t3_3abbaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2258475076138902) good_t3_3abbaaa good_t3_3abbaab
theorem good_t3_3abbab : t3_3abbab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2259089490663222) good_t3_3abbaba good_t3_3abbabb
theorem good_t3_3abba : t3_3abba.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2258554314232662) good_t3_3abbaa good_t3_3abbab
theorem good_t3_3abbba : t3_3abbba.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2259132435863862) good_t3_3abbbaa good_t3_3abbbab
theorem good_t3_3abbbb : t3_3abbbb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2293598798715702) good_t3_3abbbba good_t3_3abbbbb
theorem good_t3_3abbb : t3_3abbb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2276692219740822) good_t3_3abbba good_t3_3abbbb
theorem good_t3_3abb : t3_3abb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2259101951701301) good_t3_3abba good_t3_3abbb
theorem good_t3_3ab : t3_3ab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2254096132584342) good_t3_3aba good_t3_3abb
theorem good_t3_3a : t3_3a.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 1268842482711222) good_t3_3aa good_t3_3ab
theorem good_t3_3baaaa : t3_3baaaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2294288590902101) good_t3_3baaaaa good_t3_3baaaab
theorem good_t3_3baaab : t3_3baaab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2324825267196342) good_t3_3baaaba good_t3_3baaabb
theorem good_t3_3baaa : t3_3baaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2298351092583222) good_t3_3baaaa good_t3_3baaab
theorem good_t3_3baaba : t3_3baaba.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2329468315128101) good_t3_3baabaa good_t3_3baabab
theorem good_t3_3baabb : t3_3baabb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2359829422887702) good_t3_3baabba good_t3_3baabbb
theorem good_t3_3baab : t3_3baab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2333173968515382) good_t3_3baaba good_t3_3baabb
theorem good_t3_3baa : t3_3baa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2328948624069462) good_t3_3baaa good_t3_3baab
theorem good_t3_3babaa : t3_3babaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2368877403134262) good_t3_3babaaa good_t3_3babaab
theorem good_t3_3babab : t3_3babab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2427879356176182) good_t3_3bababa good_t3_3bababb
theorem good_t3_3baba : t3_3baba.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2386713869637942) good_t3_3babaa good_t3_3babab
theorem good_t3_3babba : t3_3babba.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2429939512204182) good_t3_3babbaa good_t3_3babbab
theorem good_t3_3babbb : t3_3babbb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2432285346592182) good_t3_3babbba good_t3_3babbbb
theorem good_t3_3babb : t3_3babb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2430350323177782) good_t3_3babba good_t3_3babbb
theorem good_t3_3bab : t3_3bab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2428046252644182) good_t3_3baba good_t3_3babb
theorem good_t3_3ba : t3_3ba.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2368368265367862) good_t3_3baa good_t3_3bab
theorem good_t3_3bbaaa : t3_3bbaaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2434336231602100) good_t3_3bbaaaa good_t3_3bbaaab
theorem good_t3_3bbaab : t3_3bbaab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2434473481811382) good_t3_3bbaaba good_t3_3bbaabb
theorem good_t3_3bbaa : t3_3bbaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2434339003569462) good_t3_3bbaaa good_t3_3bbaab
theorem good_t3_3bbaba : t3_3bbaba.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2434617520628021) good_t3_3bbabaa good_t3_3bbabab
theorem good_t3_3bbabb : t3_3bbabb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2435091857380661) good_t3_3bbabba good_t3_3bbabbb
theorem good_t3_3bbab : t3_3bbab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2435075249871222) good_t3_3bbaba good_t3_3bbabb
theorem good_t3_3bba : t3_3bba.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2434504659587381) good_t3_3bbaa good_t3_3bbab
theorem good_t3_3bbbaa : t3_3bbbaa.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2436191893394742) good_t3_3bbbaaa good_t3_3bbbaab
theorem good_t3_3bbbab : t3_3bbbab.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2592073295488182) good_t3_3bbbaba good_t3_3bbbabb
theorem good_t3_3bbba : t3_3bbba.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2445746084729142) good_t3_3bbbaa good_t3_3bbbab
theorem good_t3_3bbbba : t3_3bbbba.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2668859147059782) good_t3_3bbbbaa good_t3_3bbbbab
theorem good_t3_3bbbbb : t3_3bbbbb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2892313276731702) good_t3_3bbbbba good_t3_3bbbbbb
theorem good_t3_3bbbb : t3_3bbbb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2715951433797941) good_t3_3bbbba good_t3_3bbbbb
theorem good_t3_3bbb : t3_3bbb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2657910507325062) good_t3_3bbba good_t3_3bbbb
theorem good_t3_3bb : t3_3bb.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2435094294889781) good_t3_3bba good_t3_3bbb
theorem good_t3_3b : t3_3b.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2432581789294902) good_t3_3ba good_t3_3bb
theorem good_t3_3 : t3_3.all (cell 3 (3*6/3) t3_3 (follow 3 6 3 Bank.nil)) = true := combine (pivot := 2293902037440821) good_t3_3a good_t3_3b
theorem ok3_3 : check 3 6 3 t3_3 Bank.nil = true := good_t3_3
#print axioms ok3_3
end Exclude
