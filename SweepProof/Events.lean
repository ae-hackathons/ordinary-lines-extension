import Chart

/- A direction is either the initial vertical mark or one real slope.
   Each pair of off-line points belongs to a unique event. -/
noncomputable section
namespace Ordinary.Frame
variable (F : Frame)

def value (p : Point) : Option ℝ → ℝ
  | none => (F.xy p).1
  | some t => F.height p t

def event (p q : Point) : Option ℝ :=
  if (F.xy p).1 = (F.xy q).1 then none
  else some (((F.xy p).2 - (F.xy q).2) / ((F.xy p).1 - (F.xy q).1))

theorem tie_iff_event {p q : Point} (hp : F.Off p) (hq : F.Off q) (ne : p ≠ q)
    (t : Option ℝ) : F.value p t = F.value q t ↔ t = F.event p q := by
  cases t with
  | none =>
    unfold event
    split <;> simp_all only [value,not_false_eq_true,reduceCtorEq,iff_self]
  | some t =>
    by_cases x : (F.xy p).1 = (F.xy q).1
    · have y : (F.xy p).2 ≠ (F.xy q).2 := fun e => ne (F.xy_injective hp hq (Prod.ext x e))
      simp [event,value,height,x,y]
    · simp only [event,value,height,if_neg x,Option.some.injEq,
        eq_div_iff (sub_ne_zero.mpr x)]
      constructor <;> intro e <;> linear_combination -e

theorem event_line {p q r : Point} (hp : F.Off p) (hq : F.Off q) (hr : F.Off r)
    (ne : p ≠ q) :
    Col p q r ↔ F.value p (F.event p q) = F.value r (F.event p q) := by
  rw [F.finite_col hp hq hr]
  by_cases x : (F.xy p).1 = (F.xy q).1
  · have y : (F.xy q).2 - (F.xy p).2 ≠ 0 := sub_ne_zero.mpr (fun e =>
      ne (F.xy_injective hp hq (Prod.ext x e.symm)))
    simp only [event,if_pos x,value,Col]
    rw [← x,sub_self,zero_mul,eq_comm,mul_eq_zero,sub_eq_zero]
    rw [or_iff_right (fun h => y (sub_eq_zero.mpr h)),sub_eq_zero]
    exact eq_comm
  · have nz := sub_ne_zero.mpr x
    simp only [event,if_neg x,value,height,Col]
    constructor
    · intro h
      field_simp
      linear_combination h
    · intro h
      field_simp at h
      linear_combination h

/-- The intersection of a pair of affine functions is a simple crossing. -/
theorem exchange {p q : Point} {t : ℝ} (h : F.height p t = F.height q t)
    (lt : (F.xy p).1 < (F.xy q).1) (s : ℝ) :
    F.height p s < F.height q s ↔ s < t := by
  have fact : F.height q s - F.height p s =
      (t-s) * ((F.xy q).1 - (F.xy p).1) := by
    unfold height at h ⊢
    linear_combination -h
  rw [← sub_pos,fact,mul_pos_iff_of_pos_right (sub_pos.mpr lt),sub_pos]

end Ordinary.Frame
