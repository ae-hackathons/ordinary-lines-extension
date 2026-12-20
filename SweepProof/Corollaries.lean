import RealPappus
import Events
import Examples
import Fifteen

namespace Ordinary

/-- The remaining geometric reduction at 15, formulated separately
    so the conditional result cannot be mistaken for an unconditional one.
    For a set with a collinear triple, a proof should take a largest line
    and record the reversals between two successive orders at opposite
    orientations. The cost need only be bounded by the true count. -/
def Encodes15 : Prop :=
  ∀ P : Fin 15 → Point, Function.Injective P → Spans P →
    (∀ i j k, i ≠ j → i ≠ k → j ≠ k → ¬Col (P i) (P j) (P k)) ∨
    ∃ (m : Nat) (p : Exclude.Row) (cs : List Nat),
      3 ≤ m ∧ m < 15 ∧ p.length = 15-m ∧ p.Nodup ∧
      cs.length = m ∧ cs.sum ≤ count P ∧
      Exclude.Trace m p p.reverse cs (Exclude.pairs p.length)

theorem general_position {P : Fin 15 → Point}
    (h : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → ¬Col (P i) (P j) (P k)) :
    count P = 105 := by
  classical
  have e (i j : Fin 15) : IsOrdinary P i j ↔ i < j := by
    refine ⟨And.left,fun hij => ⟨hij,?_⟩⟩
    intro k col
    by_cases a : k = i
    · exact Or.inl a
    by_cases b : k = j
    · exact Or.inr b
    exact False.elim (h i j k (ne_of_lt hij) (Ne.symm a) (Ne.symm b) col)
  unfold count
  simp only [e]
  decide +kernel

theorem minimum15_given_encoding (bridge : Encodes15) :
    Lower 15 9 ∧ Attained 15 9 := by
  refine ⟨?_,fifteen_upper⟩
  intro P inj spans
  rcases bridge P inj spans with gp | ⟨m,p,cs,lo,hi,size,nd,len,price,tr⟩
  · rw [general_position gp]
    decide
  · exact le_trans (Exclude.fifteen_sweep lo hi size nd len tr) price

/-- An explicit coverage target for the larger search. P' permits
    reindexing the original 17 points to match the supplied labels. -/
def Covers17 : Prop :=
  ∀ P : Fin 17 → Point, Function.Injective P → Spans P → count P ≤ 11 →
    ∃ r ∈ Sweep.supplied, ∃ (P' : Nat → Point) (e : Fin 17 ≃ Fin 17),
      (∀ i : Fin 17, P' i.val = P (e i)) ∧ Realizes P' (Sweep.incidence r.m r.steps)

theorem minimum17_given_coverage (bridge : Covers17) :
    Lower 17 12 ∧ Attained 17 12 := by
  refine ⟨?_,seventeen_upper⟩
  intro P inj spans
  by_contra h
  obtain ⟨r,hr,P',_,_,ht⟩ := bridge P inj spans (by omega)
  exact forty_unrealizable.2 r hr P' ht

#print axioms Ordinary.minimum15_given_encoding
#print axioms Ordinary.minimum17_given_coverage
end Ordinary
