import Std

/- Signed slot convention from Seventeen/sweep.cpp.
   A slot of -(i+1) denotes a marked block starting at i.
   The mark's label advances when the first block of the partition is read.
   This file decodes supplied traces. It does not certify the enumeration. -/
namespace Sweep

abbrev Step := Int × Nat
abbrev Lines := List (List Nat)
abbrev Col := Nat → Nat → Nat → Bool

def decode (order : List Nat) (next : Nat) : List Step → Lines
  | [] => []
  | (s,k) :: rest =>
    let i := match s with | .negSucc t => t | .ofNat t => t
    let next' := if s == -1 then next + 1 else next
    let b := (order.drop i).take k
    let line := if s < 0 then (next' - 1) :: b else b
    line :: decode (order.take i ++ b.reverse ++ order.drop (i+k)) next' rest

def incidence (m : Nat) (steps : List Step) : Col :=
  let n := 17 - m
  let lines := ((List.range 17).drop n) :: decode (List.range n) n steps
  fun a b c => lines.any fun l => l.contains a && l.contains b && l.contains c

structure Nine where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  f : Nat
  x : Nat
  y : Nat
  z : Nat

/-- Two disjoint triples on distinct lines. No chosen vertex is at
    their common point. The crossed joins meet at x,y,z respectively.
    This tests only triples of distinct labels. -/
def premises (C : Col) (w : Nine) : Bool :=
  let ⟨a,b,c,d,e,f,x,y,z⟩ := w
  let labels := [a,b,c,d,e,f,x,y,z]
  labels.all (· < 17) && decide labels.Nodup &&
  C a b c && C d e f &&
  !(C a b d) && !(C a b e) && !(C a b f) &&
  !(C d e a) && !(C d e b) && !(C d e c) &&
  !(C a c d) && !(C b c d) &&
  C a e x && C b d x && C a f y && C c d y && C b f z && C c e z

/-- The finite incidence implication that every real configuration
    of 17 distinct labels must satisfy, by the classical Pappus theorem. -/
def Pappian (C : Col) : Prop :=
  ∀ w : Nine, premises C w = true → C w.x w.y w.z = true

structure Case where
  m : Nat
  steps : List Step
  w : Nine

def rejects (r : Case) : Bool :=
  let C := incidence r.m r.steps
  premises C r.w && !(C r.w.x r.w.y r.w.z)

theorem obstruction (r : Case) (h : rejects r = true) :
    ¬ Pappian (incidence r.m r.steps) := by
  intro pap
  simp only [rejects, Bool.and_eq_true, Bool.not_eq_true'] at h
  have := pap r.w h.1
  rw [h.2] at this
  contradiction

end Sweep
