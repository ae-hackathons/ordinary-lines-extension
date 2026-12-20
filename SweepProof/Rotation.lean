import Std

/- Cutting a cyclic list of nonnegative integer costs.
   This proof does not assume a particular number of points or marks. -/
namespace Sweep

private theorem sum_append (a b : List Nat) : (a ++ b).sum = a.sum + b.sum := by
  induction a with
  | nil => simp
  | cons x a ih => simp only [List.cons_append, List.sum_cons, ih, Nat.add_assoc]

private theorem peak (s : Nat → Int) (n : Nat) :
    ∃ r, r ≤ n ∧ ∀ j, j ≤ n → s j ≤ s r := by
  induction n with
  | zero => exact ⟨0, Nat.le_refl _, by intro j hj; simp [show j = 0 by omega]⟩
  | succ n ih =>
    obtain ⟨r, hr, best⟩ := ih
    by_cases h : s (n+1) ≤ s r
    · refine ⟨r, by omega, ?_⟩
      intro j hj
      by_cases e : j = n+1
      · exact e.symm ▸ h
      · exact best j (by omega)
    · refine ⟨n+1, Nat.le_refl _, ?_⟩
      intro j hj
      by_cases e : j = n+1
      · simp [e]
      · have := best j (by omega)
        omega

/-- Start at position r (zero-based), wrapping after the last stage. -/
def cut (c : List Nat) (r : Nat) := c.drop r ++ c.take r

/-- If the total cost fits in B, some cut respects every rounded prefix budget. -/
theorem rotation (c : List Nat) (B : Nat) (pos : 0 < c.length) (total : c.sum ≤ B) :
    ∃ r, r < c.length ∧ ∀ k, k ≤ c.length →
      ((cut c r).take k).sum ≤ k * B / c.length := by
  let score (i : Nat) : Int := ↑((c.take i).sum * c.length) - (↑(i * B) : Int)
  obtain ⟨r, hr, best⟩ := peak score (c.length - 1)
  have tr := Nat.mul_le_mul_right c.length total
  rw [Nat.mul_comm B] at tr
  have bound (i : Nat) (hi : i ≤ c.length) :
      (c.take i).sum * c.length + r * B ≤ (c.take r).sum * c.length + i * B := by
    by_cases h : i = c.length
    · subst i
      rw [List.take_length]
      have h0 := best 0 (by omega)
      simp [score] at h0
      omega
    · have h1 := best i (by omega)
      unfold score at h1
      omega
  refine ⟨r, by omega, ?_⟩
  intro k hk
  apply (Nat.le_div_iff_mul_le pos).mpr
  unfold cut
  have tailLen := List.length_drop r c
  by_cases hn : k ≤ (c.drop r).length
  · rw [List.take_append_of_le_length hn]
    have h := bound (r+k) (by omega)
    rw [List.take_add, sum_append, Nat.add_mul, Nat.add_mul r k B] at h
    omega
  · let j := k - (c.drop r).length
    have hj : j ≤ r := by unfold j; omega
    have e : k = (c.drop r).length + j := by unfold j; omega
    have h := bound j (by omega)
    have hsum := congrArg (fun t : List Nat => t.sum) (List.take_append_drop r c)
    change (c.take r ++ c.drop r).sum = c.sum at hsum
    rw [sum_append] at hsum
    rw [← hsum, Nat.add_mul] at tr
    have he := congrArg (fun t => t * B) (show k + r = c.length + j by omega)
    simp only [Nat.add_mul] at he
    rw [e, List.take_append, List.take_take, Nat.min_eq_left hj, sum_append, Nat.add_mul]
    rw [← e]
    omega

/-- For maximum line size at most four, the nonordinary lines use
    multiples of three pairs. Only the arithmetic implication is asserted. -/
theorem cap15 (t₂ t₃ t₄ : Nat) (pairs : t₂ + 3*t₃ + 6*t₄ = 105) (h : t₂ ≤ 8) :
    t₂ ≤ 6 := by omega

theorem cap17 (t₂ t₃ t₄ : Nat) (pairs : t₂ + 3*t₃ + 6*t₄ = 136) (h : t₂ ≤ 11) :
    t₂ ≤ 10 := by omega

#print axioms Sweep.rotation
#print axioms Sweep.cap15
#print axioms Sweep.cap17
end Sweep
