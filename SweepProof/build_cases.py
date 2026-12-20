"""Turn the ordinary part of words.txt into Lean data and propose witnesses."""
from pathlib import Path
from check import read_word, obstruction, certify

rows = Path("ordinary.txt").read_text().splitlines()
if len(rows) != 40 or len(set(rows)) != len(rows):
    raise ValueError("Expected 40 distinct words")
print("""import Pappus
namespace Sweep
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192
""")
names = []
for i, row in enumerate(rows):
    tag, L, blocks = read_word(row)
    cert = obstruction(L, blocks)
    certify(L, cert)
    kind, A, B, X, _ = cert
    if kind != "Pappus" or tag not in ("O4","O5"):
        raise ValueError((kind, tag))
    steps = ", ".join("("+s+")" for s in row.split()[1:])
    labels = ", ".join(str(x) for x in A+B+X)
    name = f"word{i:02}"
    print(f"def {name} : Case := ⟨{tag[1:]}, [{steps}], ⟨{labels}⟩⟩")
    print(f"theorem {name}_bad : rejects {name} = true := by decide +kernel")
    names.append(name)
print("def supplied : List Case := [" + ", ".join(names) + "]")
print("""theorem forty : supplied.length = 40 ∧
    ∀ r ∈ supplied, ¬ Pappian (incidence r.m r.steps) := by
  refine ⟨by decide, ?_⟩
  have h : supplied.all rejects = true := by
    simp only [supplied, List.all_cons, List.all_nil, Bool.and_true, """)
print("      "+", ".join(n+"_bad" for n in names)+"]")
print("""  intro r hr
  exact obstruction r (List.all_eq_true.mp h r hr)

#print axioms Sweep.forty
end Sweep""")
