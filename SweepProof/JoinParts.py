from pathlib import Path
s="import Recut\n"+''.join(f'import Check{m}\n' for m in range(3,15))+'\nnamespace Exclude\n\n'
for m in range(3,15):
    b=6 if m<=4 else 8
    valid=f'(.last ok{m}_{m})'
    for j in reversed(range(1,m)):
        valid=f'(.more (by decide) ok{m}_{j} {valid})'
    s+=f'theorem blocked{m} : Blocked {m} {b} :=\n  certified init{m}\n    {valid}\n\n'
s+='''theorem all_cases (m : Nat) (lo : 3 ≤ m) (hi : m < 15) : Blocked m (budget m) := by
  have cases15 : '''+' ∨ '.join(f'm = {m}' for m in range(3,15))+''' := by omega
  rcases cases15 with '''+'|'.join(['rfl']*12)+'\n'+''.join(f'  · exact blocked{m}\n' for m in range(3,15))
s+='''
/-- All abstract 15-point marked sweeps pay at least nine, even when
    labels may repeat across crossing events. The trace must reverse the
    starting order and its total crossing weight must be n choose 2. -/
theorem fifteen_sweep {m : Nat} {p : Row} {costs : List Nat}
    (lo : 3 ≤ m) (hi : m < 15) (size : p.length = 15 - m)
    (distinct : p.Nodup) (stages : costs.length = m)
    (h : Trace m p p.reverse costs (pairs p.length)) : 9 ≤ costs.sum :=
  finite_bound lo (all_cases m lo hi) size distinct stages h

#print axioms Exclude.fifteen_sweep
end Exclude
'''
Path("Fifteen.lean").write_text(s)
