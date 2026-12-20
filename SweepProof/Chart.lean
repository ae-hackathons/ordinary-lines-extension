import Cross

/- Use a marked direction itself as the cut at infinity. No generic
   choice of slope, angle, trigonometry, or perturbation is needed. -/
noncomputable section
namespace Ordinary
open Projective
structure Frame where
  a : Point
  b : Point
  c : Point
  good : ¬Col a b c

namespace Frame
variable (F : Frame)

def raw (p : Point) := chart F.c F.b F.a F.b p
def xy (p : Point) : Point := ((F.raw p).2.2 / (F.raw p).1, (F.raw p).2.1 / (F.raw p).1)
def slope (r : Point) := (F.raw r).2.1 / (F.raw r).2.2
def height (p : Point) (t : ℝ) := (F.xy p).2 - t * (F.xy p).1

def Mark (r : Point) := Col F.a F.b r
def Off (p : Point) := ¬ F.Mark p

theorem first : (F.raw F.a).2.1 ≠ 0 := by
  have eq : area F.c F.b F.a = -area F.a F.b F.c := by
    simp only [area,det,hom]
    ring
  change area F.c F.b F.a ≠ 0
  rw [eq,neg_ne_zero]
  exact mt (area_zero _ _ _).mp F.good

theorem raw_col (p q r : Point) :
    det (F.raw p) (F.raw q) (F.raw r) = 0 ↔ Col p q r :=
  col_iff F.c F.b F.a F.b (mt (area_zero _ _ _).mpr F.first) F.good p q r

theorem same {p q : Point} (h : ∀ r, Col p q r) : p = q := by
  have h₀ := h (0,0)
  have h₁ := h (1,0)
  have h₂ := h (0,1)
  unfold Col at h₀ h₁ h₂
  apply Prod.ext
  · linear_combination h₀ - h₂
  · linear_combination h₁ - h₀

theorem mark_zero {r : Point} (h : F.Mark r) : (F.raw r).1 = 0 :=
  (area_zero _ _ _).mpr h

theorem denom {p : Point} (h : F.Off p) : (F.raw p).1 ≠ 0 :=
  mt (area_zero _ _ _).mp h

theorem axis : F.raw F.a = (0,(F.raw F.a).2.1,0) := by
  have h : area F.c F.a F.a = 0 := (area_zero _ _ _).mpr (by simp [Col,mul_comm])
  have k : area F.a F.b F.a = 0 := (area_zero _ _ _).mpr (by simp [Col])
  simp only [raw,chart,h,k]

theorem mark_denom {r : Point} (hr : F.Mark r) (ne : r ≠ F.a) : (F.raw r).2.2 ≠ 0 := by
  intro hz
  apply ne
  apply same
  intro s
  rw [← F.raw_col,F.axis]
  simp [det,F.mark_zero hr,hz]

def normal (p : Point) : Triple := (1,(F.xy p).2,(F.xy p).1)
def direction (r : Point) : Triple := (0,F.slope r,1)
theorem finite_rep {p : Point} (hp : F.Off p) :
    F.raw p = sm (F.raw p).1 (F.normal p) := by
  have ne := F.denom hp
  simp [sm,normal,xy,mul_div_cancel₀ _ ne]

theorem mark_rep {r : Point} (hr : F.Mark r) (ne : r ≠ F.a) :
    F.raw r = sm (F.raw r).2.2 (F.direction r) := by
  have z := F.mark_zero hr
  have nz := F.mark_denom hr ne
  apply Prod.ext
  · simp [sm,direction,z]
  · simp [sm,direction,slope,mul_div_cancel₀ _ nz]

theorem equal_of_proportional {p q : Point} {x : Triple} {u v : ℝ}
    (ep : F.raw p = sm u x) (eq : F.raw q = sm v x) : p = q := by
  apply same
  intro r
  rw [← F.raw_col,ep,eq]
  simp only [det,sm]
  ring

theorem xy_injective {p q : Point} (hp : F.Off p) (hq : F.Off q)
    (eq : F.xy p = F.xy q) : p = q := by
  apply F.equal_of_proportional (F.finite_rep hp)
  rw [show F.normal p = F.normal q by simp [normal,eq]]
  exact F.finite_rep hq

theorem slope_injective {p q : Point} (hp : F.Mark p) (hq : F.Mark q)
    (np : p ≠ F.a) (nq : q ≠ F.a) (eq : F.slope p = F.slope q) : p = q := by
  apply F.equal_of_proportional (F.mark_rep hp np)
  rw [show F.direction p = F.direction q by simp [direction,eq]]
  exact F.mark_rep hq nq

theorem vertical {p q : Point} (hp : F.Off p) (hq : F.Off q) :
    Col F.a p q ↔ (F.xy p).1 = (F.xy q).1 := by
  rw [← F.raw_col, F.axis, F.finite_rep hp, F.finite_rep hq]
  have aux (a : ℝ) (x y : Point) (u v : ℝ) :
      det (0,a,0) (sm u (1,x.2,x.1)) (sm v (1,y.2,y.1)) = a*u*v*(x.1-y.1) := by
    simp only [sm,det]
    ring
  unfold normal
  rw [aux]
  simp [mul_eq_zero, F.first,F.denom hp,F.denom hq,sub_eq_zero]

theorem tie {r p q : Point} (hr : F.Mark r) (ne : r ≠ F.a) (hp : F.Off p) (hq : F.Off q) :
    Col r p q ↔ F.height p (F.slope r) = F.height q (F.slope r) := by
  rw [← F.raw_col,F.mark_rep hr ne,F.finite_rep hp,F.finite_rep hq,scaled]
  have h : det (F.direction r) (F.normal p) (F.normal q) =
      F.height q (F.slope r) - F.height p (F.slope r) := by
    simp only [det,normal,direction,height]
    ring
  rw [h]
  simp [mul_eq_zero,F.mark_denom hr ne,F.denom hp,F.denom hq,sub_eq_zero]
  exact eq_comm

theorem finite_col {p q r : Point} (hp : F.Off p) (hq : F.Off q) (hr : F.Off r) :
    Col p q r ↔ Col (F.xy p) (F.xy q) (F.xy r) := by
  rw [← F.raw_col,F.finite_rep hp,F.finite_rep hq,F.finite_rep hr,scaled]
  have h : det (F.normal p) (F.normal q) (F.normal r) =
      - area (F.xy p) (F.xy q) (F.xy r) := by
    simp only [det,normal,area,hom]
    ring
  rw [h]
  simp [mul_eq_zero,F.denom hp,F.denom hq,F.denom hr,area_zero]

end Frame
end Ordinary
