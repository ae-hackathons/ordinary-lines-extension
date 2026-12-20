import Sound
import Rotation

namespace Exclude

inductive Valid (m B : Nat) : Nat → Bank → Prop
  | last {t : Bank} (ok : check m B m t .nil = true) : Valid m B m t
  | more {j : Nat} {t u : Bank} (lt : j < m) (ok : check m B j t u = true)
      (tail : Valid m B (j+1) u) : Valid m B j t

/-- Starting stage j with d lines already charged. -/
def Within (m B j d : Nat) (cs : List Nat) : Prop :=
  ∀ i, i < cs.length → d + (cs.take (i+1)).sum ≤ (j+i)*B/m

theorem advance {m B j d a b : Nat} {p u v : Row} {t r : Bank} {cs : List Nat}
    (checkHere : check m B j t r = true) (start : mark m (j*B/m) t.has d p = true)
    (mk : Marked m p u a) (gp : Gap m u v b) (fit : Within m B j d ((a+b)::cs)) :
    follow m B j r (d+(a+b)) v = true := by
  have lim : d+(a+b) ≤ j*B/m := by simpa using fit 0 (by simp)
  have hit := mk.cover (j*B/m) t.has p.length d [] (by omega) start
  rw [← Nat.add_assoc]
  exact gp.cover (j*B/m) t (follow m B j r) checkHere (d+a) (by omega) hit

theorem Valid.excludes {m B j : Nat} {t : Bank} (v : Valid m B j t)
    (d : Nat) (p q : Row) (cs : List Nat) (start : mark m (j*B/m) t.has d p = true)
    (len : cs.length + j = m + 1)
    (fit : Within m B j d cs) (walk : Walk m p q cs) : q ≠ goal m := by
  induction v generalizing d p q cs with
  | last ok =>
    cases walk with
    | done => simp at len
    | @stage p u w q a b rest mk gp tail =>
      have h := advance ok start mk gp fit
      simp [follow] at h
      have empty : rest = [] := by
        apply List.length_eq_zero.mp
        simp only [List.length_cons] at len
        omega
      subst rest
      cases tail
      exact h
  | @more j t r lt ok tail ih =>
    cases walk with
    | done => simp only [List.length_nil] at len; omega
    | @stage p u w q a b rest mk gp restWalk =>
      have h := advance ok start mk gp fit
      rw [follow, if_neg (Nat.ne_of_lt lt)] at h
      apply ih (d+(a+b)) w q rest h _ _ restWalk
      · simp only [List.length_cons] at len
        omega
      · intro i hi
        have step := fit (i+1) (by simpa using hi)
        rw [List.take_succ_cons, List.sum_cons, ← Nat.add_assoc,
          show j+(i+1)=j+1+i by omega] at step
        exact step

/-- No successful sweep model with these rounded prefix budgets. -/
def Blocked (m B : Nat) : Prop :=
  ∀ cs : List Nat, cs.length = m → Within m B 1 0 cs →
    ¬ Walk m (List.range (15-m)) (goal m) cs

theorem certified {m B : Nat} {t : Bank}
    (first : mark m (B/m) t.has 0 (List.range (15-m)) = true)
    (valid : Valid m B 1 t) : Blocked m B := by
  intro cs len fit path
  exact valid.excludes 0 _ _ cs (by simpa using first) (by omega) fit path rfl

end Exclude
