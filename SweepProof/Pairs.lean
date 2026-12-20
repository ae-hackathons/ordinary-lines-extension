import Sequence

namespace Exclude

def below (x : Nat) (p : Row) := (p.filter fun y => y < x).length

def inv : Row → Nat
  | [] => 0
  | x :: xs => below x xs + inv xs

def between : Row → Row → Nat
  | [], _ => 0
  | x :: xs, p => below x p + between xs p

def pairs : Nat → Nat
  | 0 => 0
  | k+1 => k + pairs k

theorem inv_join (a b : Row) : inv (a ++ b) = inv a + inv b + between a b := by
  induction a with
  | nil => simp [inv,between]
  | cons x xs ih =>
    change inv (x :: (xs ++ b)) = _
    rw [inv, inv, between, ih]
    have : below x (xs ++ b) = below x xs + below x b := by
      simp [below,List.filter_append]
    omega

theorem between_right {a b : Row} (p : Row) (e : a.Perm b) :
    between p a = between p b := by
  induction p with
  | nil => rfl
  | cons x xs ih =>
    have h : below x a = below x b := (e.filter _).length_eq
    rw [between,between,h,ih]

theorem between_left {a b : Row} (p : Row) (e : a.Perm b) :
    between a p = between b p := by
  induction e with
  | nil => rfl
  | cons x _ ih => rw [between,between,ih]
  | swap x y xs => simp only [between]; omega
  | trans _ _ ih jh => exact ih.trans jh

theorem sorted_inversions {p : Row} (h : p.Pairwise (· < ·)) : inv p = 0 := by
  induction p with
  | nil => rfl
  | cons x xs ih =>
    obtain ⟨lo,hi⟩ := List.pairwise_cons.mp h
    have e : below x xs = 0 := by
      unfold below
      rw [List.filter_eq_nil_iff.mpr (by
        intro y hy
        have := lo y hy
        simp only [decide_eq_true_eq]
        omega)]
      rfl
    rw [inv,e,ih hi]

theorem descending_inversions {p : Row} (h : p.Pairwise (· > ·)) :
    inv p = pairs p.length := by
  induction p with
  | nil => rfl
  | cons x xs ih =>
    obtain ⟨lo,hi⟩ := List.pairwise_cons.mp h
    have e : below x xs = xs.length := by
      unfold below
      rw [List.filter_eq_self.mpr (fun y hy => decide_eq_true (lo y hy))]
    rw [inv,e,ih hi,List.length_cons,pairs]

theorem rev_inversions {p : Row} (h : p.Pairwise (· < ·)) :
    inv p.reverse = pairs p.length := by
  have sorted : p.reverse.Pairwise (· > ·) := List.pairwise_reverse.mpr h
  rw [descending_inversions sorted,List.length_reverse]

theorem flip (a p b : Row) (h : p.Pairwise (· < ·)) :
    inv (a ++ p.reverse ++ b) = inv (a ++ p ++ b) + pairs p.length := by
  rw [List.append_assoc, List.append_assoc, inv_join a, inv_join a, inv_join p.reverse,
    inv_join p, sorted_inversions h, rev_inversions h,
    between_right a ((List.reverse_perm p).append_right b),
    between_left b (List.reverse_perm p)]
  omega

theorem Marked.balance {m c : Nat} {p q : Row} (hm : m ≤ 4) (h : Marked m p q c) :
    q.Perm p ∧ ∃ v, inv q + p.length = inv p + c + 3*v := by
  induction h with
  | nil => exact ⟨.nil,0,rfl⟩
  | @cons block p q c live size inc tail ih =>
    obtain ⟨perm,v,hv⟩ := ih
    refine ⟨(List.reverse_perm _).append perm,?_⟩
    have cost : ∃ w, pairs block.length + block.length =
        (if block.length = 1 then 1 else 0) + 3*w := by
      have b0 : 0 < block.length := by cases block <;> simp_all
      have : block.length = 1 ∨ block.length = 2 ∨ block.length = 3 := by omega
      rcases this with one|two|three
      · rw [one]; exact ⟨0,rfl⟩
      · rw [two]; exact ⟨1,rfl⟩
      · rw [three]; exact ⟨2,rfl⟩
    obtain ⟨w,hw⟩ := cost
    refine ⟨w+v,?_⟩
    rw [inv_join,inv_join, List.length_append, sorted_inversions inc, rev_inversions inc,
      between_left q (List.reverse_perm _), between_right block perm]
    omega

theorem Gap.balance {m c : Nat} {p q : Row} (hm : m ≤ 4) (h : Gap m p q c) :
    q.Perm p ∧ ∃ v, inv q = inv p + c + 3*v := by
  induction h with
  | stop p => exact ⟨List.Perm.refl _,0,rfl⟩
  | @step a block b q c lo hi inc tail ih =>
    obtain ⟨perm,v,hv⟩ := ih
    refine ⟨perm.trans (((List.reverse_perm block).append_left a).append_right b),?_⟩
    rw [flip a block b inc] at hv
    have : block.length = 2 ∨ block.length = 3 ∨ block.length = 4 := by omega
    rcases this with two|three|four
    · refine ⟨v,?_⟩; rw [two] at hv ⊢; simp [pairs] at hv ⊢; omega
    · refine ⟨v+1,?_⟩; rw [three] at hv ⊢; simp [pairs] at hv ⊢; omega
    · refine ⟨v+2,?_⟩; rw [four] at hv ⊢; simp [pairs] at hv ⊢; omega

theorem Walk.balance {m : Nat} {p q : Row} {cs : List Nat} (hm : m ≤ 4)
    (h : Walk m p q cs) : ∃ v, inv q + cs.length * p.length = inv p + cs.sum + 3*v := by
  induction h with
  | done => exact ⟨0,by simp⟩
  | @stage p u v q a b rest mk gp tail ih =>
    obtain ⟨pm,w,hw⟩ := Marked.balance hm mk
    obtain ⟨pg,y,hy⟩ := Gap.balance hm gp
    obtain ⟨z,hz⟩ := ih
    rw [(pg.trans pm).length_eq] at hz
    refine ⟨w+y+z,?_⟩
    rw [List.length_cons,Nat.succ_mul,List.sum_cons]
    omega

theorem small_budget {m : Nat} {cs : List Nat} (h3 : 3 ≤ m) (h4 : m ≤ 4)
    (len : cs.length = m) (total : cs.sum ≤ 8)
    (path : Walk m (List.range (15-m)) (goal m) cs) : cs.sum ≤ 6 := by
  obtain ⟨v,hv⟩ := Walk.balance h4 path
  rw [len,List.length_range] at hv
  rcases (show m = 3 ∨ m = 4 by omega) with h|h
  · rw [h] at hv
    change 66 + 3 * 12 = 0 + cs.sum + 3*v at hv
    omega
  · rw [h] at hv
    change 55 + 4 * 11 = 0 + cs.sum + 3*v at hv
    omega

end Exclude
