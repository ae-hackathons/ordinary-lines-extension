import Raw

namespace Exclude
variable {m c w : Nat} {p q : Row} {cs : List Nat}

theorem Partition.rename (h : Partition m p q c w) (f : Nat → Nat) :
    Partition m (p.map f) (q.map f) c w := by
  induction h with
  | nil => exact .nil
  | @cons block p q c w live size tail ih =>
    have tmp := Partition.cons (block:=block.map f) (by simpa using live) (by simpa using size) ih
    simpa [List.map_reverse] using tmp

theorem Interval.rename (h : Interval m p q c w) (f : Nat → Nat) :
    Interval m (p.map f) (q.map f) c w := by
  induction h with
  | stop p => exact .stop _
  | @step a block b q c w lo hi tail ih =>
    simp only [List.map_append, List.map_reverse] at ih
    have tmp := Interval.step (a:=a.map f) (block:=block.map f) (b:=b.map f)
      (by simpa using lo) (by simpa using hi) ih
    simpa using tmp

theorem Trace.rename (h : Trace m p q cs w) (f : Nat → Nat) :
    Trace m (p.map f) (q.map f) cs w := by
  induction h with
  | done => exact .done _
  | stage mk gp _ ih => exact .stage (mk.rename f) (gp.rename f) ih

theorem number_in_order (p : Row) (nd : p.Nodup) :
    ∃ f : Nat → Nat, p.map f = List.range p.length := by
  induction p with
  | nil => exact ⟨id,rfl⟩
  | cons x xs ih =>
    obtain ⟨fresh,nd'⟩ := List.nodup_cons.mp nd
    obtain ⟨f,hf⟩ := ih nd'
    let g (y : Nat) := if y = x then 0 else (f y).succ
    refine ⟨g,?_⟩
    have eq : xs.map g = xs.map (Nat.succ ∘ f) := by
      refine List.map_congr_left ?_
      intro y hy
      have ne : y ≠ x := fun h => fresh (h ▸ hy)
      simp [g,ne]
    rw [List.map_cons,eq,List.length_cons,List.range_succ_eq_map,← hf,List.map_map]
    simp [g]

/-- Cut before stage r. Use the first r stages again with the positions
    mirrored, then label in the new starting order. The total crossing
    weight forces each block to be increasing in the new labels. -/
theorem recut (h : Trace m p p.reverse cs (pairs p.length)) (nd : p.Nodup) (r : Nat) :
    Walk m (List.range p.length) (List.range p.length).reverse (Sweep.cut cs r) := by
  obtain ⟨s,a,b,l,g,e⟩ := h.split r
  have joined : Trace m s s.reverse (Sweep.cut cs r) (pairs p.length) := by
    rw [e,Nat.add_comm]
    exact g.join l.mirror
  have perm := l.saturate.1
  obtain ⟨f,eq⟩ := number_in_order s (perm.symm.nodup nd)
  rw [perm.length_eq] at eq
  have rotated := joined.rename f
  rw [List.map_reverse,eq] at rotated
  apply rotated.saturate.2.2
  rw [rev_inversions (List.pairwise_lt_range _),List.length_range,
    sorted_inversions (List.pairwise_lt_range _),Nat.zero_add]

def budget (m : Nat) := if m ≤ 4 then 6 else 8

theorem cut_length (cs : List Nat) (r : Nat) : (Sweep.cut cs r).length = cs.length := by
  simp only [Sweep.cut,List.length_append,List.length_drop,List.length_take]
  omega

/-- This is the full finite implication. The proof that plane points
    produce such a trace is a different theorem. -/
theorem finite_bound (low : 3 ≤ m) (blocked : Blocked m (budget m))
    (size : p.length = 15-m) (nd : p.Nodup) (len : cs.length = m)
    (h : Trace m p p.reverse cs (pairs p.length)) : 9 ≤ cs.sum := by
  by_cases lt : 9 ≤ cs.sum
  · exact lt
  have first := recut h nd 0
  simp only [Sweep.cut, List.drop_zero,List.take_zero,List.append_nil,size] at first
  have total : cs.sum ≤ budget m := by
    unfold budget
    split
    · exact small_budget low (by assumption) len (by omega) first
    · omega
  obtain ⟨r,_,good⟩ := Sweep.rotation cs (budget m) (by omega) total
  have path := recut h nd r
  rw [size] at path
  have clen := cut_length cs r
  apply False.elim
  refine blocked (Sweep.cut cs r) (clen.trans len) ?_ path
  intro i hi
  have bound := good (i+1) (by omega)
  rw [len] at bound
  simpa [Nat.add_comm 1 i] using bound

end Exclude
