import Search
namespace Exclude

/-- Splitting a row into increasing nonempty blocks shorter than m.
    A block contributes one precisely for a singleton. -/
inductive Marked (m : Nat) : Row → Row → Nat → Prop
  | nil : Marked m [] [] 0
  | cons {block p q : Row} {c : Nat} (live : block ≠ []) (size : block.length < m)
      (inc : block.Pairwise (· < ·)) (tail : Marked m p q c) :
      Marked m (block ++ p) (block.reverse ++ q)
        ((if block.length = 1 then 1 else 0) + c)

/-- Zero or more unmarked reversals. Each increasing interval has size
    at least two and at most m. Only an interval of length two costs one. -/
inductive Gap (m : Nat) : Row → Row → Nat → Prop
  | stop (p : Row) : Gap m p p 0
  | step {a block b q : Row} {c : Nat}
      (lo : 2 ≤ block.length) (hi : block.length ≤ m)
      (inc : block.Pairwise (· < ·))
      (tail : Gap m (a ++ block.reverse ++ b) q c) :
      Gap m (a ++ block ++ b) q ((if block.length = 2 then 1 else 0) + c)

/-- A stage starts with a mark and ends with a gap. -/
inductive Walk (m : Nat) : Row → Row → List Nat → Prop
  | done (p : Row) : Walk m p p []
  | stage {p u v q : Row} {a b : Nat} {cs : List Nat}
      (mk : Marked m p u a) (gp : Gap m u v b) (tail : Walk m v q cs) :
      Walk m p q ((a+b) :: cs)

theorem Bank.covers (t : Bank) (f : Test) (h : t.all f = true)
    (d : Nat) (p : Row) (hit : t.has d p = true) : f d p = true := by
  unfold Bank.has at hit
  induction t with
  | nil => simp [Bank.lookup] at hit
  | leaf e q =>
    simp [Bank.lookup] at hit
    obtain ⟨rfl,rfl⟩ := hit
    exact h
  | node a l r il ir =>
    rw [Bank.all, Bool.and_eq_true] at h
    rw [Bank.lookup] at hit
    split at hit
    · exact il h.1 hit
    · exact ir h.2 hit

theorem choices_take (f : Row → Row → Bool) (x : Nat) (back xs rest : Row) (more : Nat)
    (small : xs.length ≤ more) (inc : (x :: xs).Pairwise (· < ·))
    (ok : choices f x back (xs ++ rest) more = true) :
    f (xs.reverse ++ x :: back) rest = true := by
  induction xs generalizing x back more with
  | nil =>
    cases more with
    | zero => exact ok
    | succ n =>
      simp only [List.nil_append, choices, Bool.and_eq_true] at ok
      exact ok.1
  | cons y ys ih =>
    cases more with
    | zero => simp at small
    | succ n =>
      have e : x < y := (List.pairwise_cons.mp inc).1 y (by simp)
      simp only [List.cons_append, choices, Bool.and_eq_true, if_pos e] at ok
      rw [List.reverse_cons, List.append_assoc]
      exact ih y (x :: back) n (by simpa using small) (List.pairwise_cons.mp inc).2 ok.2

theorem Marked.cover {m : Nat} {p q : Row} {cost : Nat} (h : Marked m p q cost)
    (lim : Nat) (f : Test) (n d : Nat) (acc : Row)
    (afford : d + cost ≤ lim) (ok : marks m lim f n d acc p = true) :
    f (d + cost) (acc ++ q) = true := by
  induction h generalizing n d acc with
  | nil => simpa [marks] using ok
  | @cons block p q c live size inc tail ih =>
    cases block with
    | nil => contradiction
    | cons x xs =>
      cases n with
      | zero => simp [marks] at ok
      | succ n =>
        cases xs with
        | nil =>
          have lt : d < lim := by simp at afford; omega
          simp only [List.cons_append,List.nil_append, marks, Bool.and_eq_true, if_pos lt] at ok
          have z := ih n (d+1) (acc ++ [x]) (by simp at afford; omega) ok.1
          simpa [List.append_assoc,Nat.add_assoc] using z
        | cons y ys =>
          have xy : x < y := (List.pairwise_cons.mp inc).1 y (by simp)
          change marks m lim f (n+1) d acc (x :: y :: (ys ++ p)) = true at ok
          simp only [marks, Bool.and_eq_true, if_pos xy] at ok
          have taken := choices_take _ y [x] ys p (m-3)
            (by simp at size; omega) (List.pairwise_cons.mp inc).2 ok.2
          have z := ih n d (acc ++ (ys.reverse ++ [y,x])) (by simpa using afford) taken
          simpa [List.reverse_cons,List.append_assoc] using z

theorem gaps_skip (m lim : Nat) (f : Test) (d : Nat) (acc a p : Row)
    (ok : gaps m lim f d acc (a ++ p) = true) :
    gaps m lim f d (acc ++ a) p = true := by
  induction a generalizing acc with
  | nil => simpa using ok
  | cons x xs ih =>
    change gaps m lim f d acc (x :: (xs ++ p)) = true at ok
    rw [gaps.eq_def] at ok
    simp only [Bool.and_eq_true] at ok
    simpa [List.append_assoc] using ih (acc ++ [x]) ok.2

theorem gaps_take (m lim : Nat) (f : Test) (d : Nat) (a block b : Row)
    (lo : 2 ≤ block.length) (hi : block.length ≤ m) (inc : block.Pairwise (· < ·))
    (afford : d + (if block.length = 2 then 1 else 0) ≤ lim)
    (ok : gaps m lim f d [] (a ++ block ++ b) = true) :
    f (d + (if block.length = 2 then 1 else 0)) (a ++ block.reverse ++ b) = true := by
  rw [List.append_assoc] at ok
  have h := gaps_skip m lim f d [] a (block ++ b) ok
  match block with
  | [] => simp at lo
  | [x] => simp at lo
  | x :: y :: xs =>
    have xy : x < y := (List.pairwise_cons.mp inc).1 y (by simp)
    match xs with
    | [] =>
      have dl : d < lim := by simp at afford; omega
      change gaps m lim f d a (x :: y :: b) = true at h
      rw [gaps.eq_def] at h
      simp only [if_pos xy, if_pos dl, Bool.and_eq_true] at h
      simpa [List.reverse_cons,List.append_assoc] using h.1.1
    | z :: zs =>
      have yz : y < z := (List.pairwise_cons.mp (List.pairwise_cons.mp inc).2).1 z (by simp)
      change gaps m lim f d a (x :: y :: z :: (zs ++ b)) = true at h
      rw [gaps.eq_def] at h
      simp only [if_pos xy,if_pos yz,Bool.and_eq_true] at h
      have hz : (z::zs).Pairwise (· < ·) := (List.pairwise_cons.mp (List.pairwise_cons.mp inc).2).2
      have got := choices_take _ z [y,x] zs b (m-3) (by simp at hi; omega) hz h.1.2
      simpa [List.reverse_cons,List.append_assoc] using got

theorem Gap.cover {m : Nat} {p q : Row} {cost : Nat} (h : Gap m p q cost)
    (lim : Nat) (t : Bank) (next : Test) (valid : t.all (cell m lim t next) = true)
    (d : Nat) (afford : d + cost ≤ lim) (hit : t.has d p = true) :
    next (d+cost) q = true := by
  induction h generalizing d with
  | stop p =>
    have ht := t.covers _ valid d p hit
    rw [cell, Bool.and_eq_true] at ht
    exact ht.2
  | @step a block b q c lo hi inc tail ih =>
    have ht := t.covers _ valid d _ hit
    rw [cell, Bool.and_eq_true] at ht
    have nx := gaps_take m lim t.has d a block b lo hi inc (by omega) ht.1
    rw [← Nat.add_assoc]
    exact ih _ (by omega) nx

end Exclude
