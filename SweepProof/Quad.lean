import Types

namespace Ordinary
abbrev Quad := ℤ × ℤ
abbrev Exact := Quad × Quad

def subQ (x y : Quad) : Quad := (x.1 - y.1, x.2 - y.2)
def mulQ (x y : Quad) : Quad :=
  (x.1 * y.1 + 2*x.2*y.2, x.1*y.2 + x.2*y.1)
noncomputable def val (x : Quad) : ℝ := (x.1:ℝ) + x.2 * Real.sqrt 2
noncomputable def plane (p : Exact) : Point := (val p.1, val p.2)

@[simp] theorem val_sub (x y : Quad) : val (subQ x y) = val x - val y := by
  simp [val, subQ]
  ring

@[simp] theorem val_mul (x y : Quad) : val (mulQ x y) = val x * val y := by
  simp [val,mulQ]
  have h : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  ring_nf
  rw [h]

theorem val_inj : Function.Injective val := by
  intro x y h
  have sub := val_sub x y
  rw [h,sub_self] at sub
  have zero (z : Quad) (hz : val z = 0) : z = (0,0) := by
    unfold val at hz
    by_cases b : z.2 = 0
    · simp [b] at hz
      exact Prod.ext hz b
    · have nb : (z.2:ℝ) ≠ 0 := by exact_mod_cast b
      exfalso
      apply (irrational_iff_ne_rational _).mp irrational_sqrt_two (-z.1) z.2
      rw [eq_div_iff nb, mul_comm, Int.cast_neg]
      exact eq_neg_of_add_eq_zero_right hz
  have e := zero _ sub
  simp [subQ, sub_eq_zero] at e
  exact Prod.ext e.1 e.2

theorem plane_inj : Function.Injective plane := by
  intro x y e
  exact Prod.ext (val_inj (congrArg Prod.fst e)) (val_inj (congrArg Prod.snd e))

def colB (a b c : Exact) : Bool :=
  mulQ (subQ b.1 a.1) (subQ c.2 a.2) == mulQ (subQ b.2 a.2) (subQ c.1 a.1)

@[simp] theorem col_correct (a b c : Exact) :
    colB a b c = true ↔ Col (plane a) (plane b) (plane c) := by
  rw [colB, beq_iff_eq, ← val_inj.eq_iff]
  simp [Col,plane]

variable {n : ℕ}
def pairs (n : ℕ) := (List.finRange n).product (List.finRange n)

@[simp] theorem all_pairs (ij : Fin n × Fin n) : ij ∈ pairs n := by
  cases ij
  simp [pairs]

def ordB (P : Fin n → Exact) (ij : Fin n × Fin n) : Bool :=
  decide (ij.1 < ij.2) && (List.finRange n).all
    (fun k => k == ij.1 || k == ij.2 || !(colB (P ij.1) (P ij.2) (P k)))

theorem ord_correct (P : Fin n → Exact) (ij : Fin n × Fin n) :
    ordB P ij = true ↔ IsOrdinary (plane ∘ P) ij.1 ij.2 := by
  simp only [ordB, IsOrdinary, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true,
    List.mem_finRange, true_implies, Bool.or_eq_true, beq_iff_eq, Bool.not_eq_true',
    ← Bool.not_eq_true, col_correct, Function.comp_apply]
  exact and_congr_right fun _ => forall_congr' fun _ => by tauto

theorem count_correct (P : Fin n → Exact) :
    count (plane ∘ P) = ((pairs n).filter (ordB P)).length := by
  classical
  have nd : (pairs n).Nodup := (List.nodup_finRange n).product (List.nodup_finRange n)
  rw [← List.toFinset_card_of_nodup (nd.filter _),List.toFinset_filter]
  unfold count
  congr 1
  ext ij
  simp [ord_correct]

def apart (P : Fin n → Exact) : Bool :=
  (pairs n).all fun ij => ij.1 == ij.2 || !(P ij.1 == P ij.2)

theorem witness (P : Fin n → Exact) (i j k : Fin n) (number : ℕ)
    (hp : apart P = true) (hc : colB (P i) (P j) (P k) = false)
    (hn : ((pairs n).filter (ordB P)).length = number) : Attained n number := by
  refine ⟨plane ∘ P, ?_, ⟨i,j,k,?_⟩, (count_correct P).trans hn⟩
  · intro a b h
    have he : P a = P b := plane_inj h
    have hab := List.all_eq_true.mp hp (a,b) (all_pairs _)
    simpa [he] using hab
  · change ¬Col (plane (P i)) (plane (P j)) (plane (P k))
    rw [← col_correct,hc]
    decide
end Ordinary
