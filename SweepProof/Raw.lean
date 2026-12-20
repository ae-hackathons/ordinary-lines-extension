import Pairs

/- A geometric witness need only give a row of distinct labels, a sequence
   of reversals with the prescribed costs, and the total number of pairs
   reversed with multiplicity. No increasing-order assumption is needed. -/
namespace Exclude

inductive Partition (m : Nat) : Row → Row → Nat → Nat → Prop
  | nil : Partition m [] [] 0 0
  | cons {block p q : Row} {c w : Nat} (live : block ≠ []) (size : block.length < m)
      (tail : Partition m p q c w) :
      Partition m (block ++ p) (block.reverse ++ q)
        ((if block.length = 1 then 1 else 0) + c) (pairs block.length + w)

inductive Interval (m : Nat) : Row → Row → Nat → Nat → Prop
  | stop (p : Row) : Interval m p p 0 0
  | step {a block b q : Row} {c w : Nat}
      (lo : 2 ≤ block.length) (hi : block.length ≤ m)
      (tail : Interval m (a ++ block.reverse ++ b) q c w) :
      Interval m (a ++ block ++ b) q ((if block.length = 2 then 1 else 0) + c)
        (pairs block.length + w)

inductive Trace (m : Nat) : Row → Row → List Nat → Nat → Prop
  | done (p : Row) : Trace m p p [] 0
  | stage {p u v q : Row} {a b i j k : Nat} {cs : List Nat}
      (mk : Partition m p u a i) (gp : Interval m u v b j) (tail : Trace m v q cs k) :
      Trace m p q ((a+b) :: cs) ((i+j)+k)

/-- A reversal of k entries adds at most k choose 2 inversions. -/
theorem inv_max (p : Row) : inv p ≤ pairs p.length ∧
    (inv p = pairs p.length → p.Pairwise (· > ·)) := by
  induction p with
  | nil => exact ⟨Nat.le_refl _, fun _ => .nil⟩
  | cons x xs ih =>
    have lim : below x xs ≤ xs.length := List.length_filter_le _ _
    rw [inv,List.length_cons,pairs,List.pairwise_cons]
    constructor
    · omega
    intro full
    have e : (xs.filter fun y => y < x) = xs :=
      (List.filter_sublist _).eq_of_length (show below x xs = xs.length by omega)
    exact ⟨fun y hy => of_decide_eq_true ((List.filter_eq_self.mp e) y hy), ih.2 (by omega)⟩

theorem flip_bound (block : Row) : inv block.reverse ≤ inv block + pairs block.length ∧
    (inv block.reverse = inv block + pairs block.length → block.Pairwise (· < ·)) := by
  have t := inv_max block.reverse
  rw [List.length_reverse,List.pairwise_reverse] at t
  exact ⟨by omega, fun _ => t.2 (by omega)⟩

variable {m c w : Nat} {p q : Row} {cs : List Nat}

theorem Partition.saturate (h : Partition m p q c w) :
    q.Perm p ∧ inv q ≤ inv p + w ∧
      (inv q = inv p + w → Marked m p q c) := by
  induction h with
  | nil => exact ⟨.nil,Nat.le_refl _,fun _ => .nil⟩
  | @cons block p q c w live size tail ih =>
    obtain ⟨perm,ineq,eqn⟩ := ih
    refine ⟨(List.reverse_perm _).append perm,?_⟩
    have hb := flip_bound block
    rw [inv_join,inv_join,between_left q (List.reverse_perm _),between_right block perm]
    exact ⟨by omega, fun _ => .cons live size (hb.2 (by omega)) (eqn (by omega))⟩

theorem Interval.saturate (h : Interval m p q c w) :
    q.Perm p ∧ inv q ≤ inv p + w ∧
      (inv q = inv p + w → Gap m p q c) := by
  induction h with
  | stop p => exact ⟨List.Perm.refl _,Nat.le_refl _,fun _ => .stop _⟩
  | @step a block b q c w lo hi tail ih =>
    obtain ⟨perm,ineq,eqn⟩ := ih
    refine ⟨perm.trans (((List.reverse_perm block).append_left a).append_right b),?_⟩
    have hb := flip_bound block
    have e : inv (a ++ block.reverse ++ b) + inv block =
        inv (a ++ block ++ b) + inv block.reverse := by
      rw [List.append_assoc,List.append_assoc,inv_join a,inv_join a,
        inv_join block.reverse,inv_join block,
        between_right a ((List.reverse_perm _).append_right b),
        between_left b (List.reverse_perm block)]
      omega
    exact ⟨by omega, fun _ => .step lo hi (hb.2 (by omega)) (eqn (by omega))⟩

theorem Trace.saturate (h : Trace m p q cs w) :
    q.Perm p ∧ inv q ≤ inv p + w ∧
      (inv q = inv p + w → Walk m p q cs) := by
  induction h with
  | done p => exact ⟨List.Perm.refl _,Nat.le_refl _,fun _ => .done _⟩
  | stage mk gp tail ih =>
    obtain ⟨p₁,b₁,e₁⟩ := mk.saturate
    obtain ⟨p₂,b₂,e₂⟩ := gp.saturate
    obtain ⟨p₃,b₃,e₃⟩ := ih
    refine ⟨p₃.trans (p₂.trans p₁),by omega,?_⟩
    intro hfull
    exact .stage (e₁ (by omega)) (e₂ (by omega)) (e₃ (by omega))

theorem Partition.join {r s : Row} {d v : Nat} (a : Partition m p q c w)
    (b : Partition m r s d v) : Partition m (p ++ r) (q ++ s) (c+d) (w+v) := by
  induction a with
  | nil => simpa using b
  | cons live size tail ih =>
    rw [List.append_assoc,List.append_assoc,Nat.add_assoc,Nat.add_assoc (pairs _)]
    exact .cons live size ih

theorem Partition.mirror (h : Partition m p q c w) :
    Partition m p.reverse q.reverse c w := by
  induction h with
  | nil => exact .nil
  | @cons block p q c w live size tail ih =>
    have single : Partition m block.reverse block.reverse.reverse
        (if block.length = 1 then 1 else 0) (pairs block.length) := by
      have k := Partition.cons (m:=m) (block:=block.reverse) (by simpa using live)
        (by simpa using size) .nil
      simpa using k
    rw [List.reverse_append,List.reverse_append,Nat.add_comm _ c,Nat.add_comm _ w]
    exact ih.join single

theorem Interval.mirror (h : Interval m p q c w) :
    Interval m p.reverse q.reverse c w := by
  induction h with
  | stop p => exact .stop _
  | @step a block b q c w lo hi tail ih =>
    have rev : Interval m (b.reverse ++ block.reverse.reverse ++ a.reverse) q.reverse c w := by
      simpa [List.reverse_append,List.append_assoc] using ih
    have tmp := Interval.step (a:=b.reverse) (block:=block.reverse) (b:=a.reverse)
      (by simpa using lo) (by simpa using hi) rev
    simpa [List.reverse_append,List.append_assoc] using tmp

theorem Trace.mirror (h : Trace m p q cs w) : Trace m p.reverse q.reverse cs w := by
  induction h with
  | done p => exact .done _
  | stage mk gp _ ih => exact .stage mk.mirror gp.mirror ih

theorem Trace.join {r : Row} {ds : List Nat} {v : Nat} (a : Trace m p q cs w)
    (b : Trace m q r ds v) : Trace m p r (cs ++ ds) (w+v) := by
  induction a with
  | done => simpa using b
  | stage mk gp _ ih =>
    rw [Nat.add_assoc]
    exact .stage mk gp (ih b)

theorem Trace.split (h : Trace m p q cs w) (r : Nat) :
    ∃ s a b, Trace m p s (cs.take r) a ∧ Trace m s q (cs.drop r) b ∧ w = a+b := by
  induction h generalizing r with
  | done p => exact ⟨p,0,0,by simp; exact .done _,by simp; exact .done _,rfl⟩
  | @stage p u v q a b i j k cs mk gp tail ih =>
    cases r with
    | zero => exact ⟨p,0,_,.done _,.stage mk gp tail,(Nat.zero_add _).symm⟩
    | succ r =>
      obtain ⟨s,x,y,l,g,e⟩ := ih r
      exact ⟨s,_,y,.stage mk gp l,g,by omega⟩

end Exclude
