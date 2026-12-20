import Types
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

noncomputable section
namespace Ordinary.Projective

abbrev Triple := ℝ × ℝ × ℝ

def det (a b c : Triple) : ℝ :=
  a.1 * (b.2.1*c.2.2 - b.2.2*c.2.1) -
  a.2.1 * (b.1*c.2.2 - b.2.2*c.1) +
  a.2.2 * (b.1*c.2.1 - b.2.1*c.1)

def dot (a b : Triple) : ℝ := a.1*b.1 + a.2.1*b.2.1 + a.2.2*b.2.2

def lin (u v w x : Triple) : Triple := (dot u x, dot v x, dot w x)

set_option maxHeartbeats 3000000

theorem transform (u v w x y z : Triple) :
    det (lin u v w x) (lin u v w y) (lin u v w z) = det u v w * det x y z := by
  simp only [det,lin,dot]
  ring

def line (a b : Point) : Triple := (a.2-b.2,b.1-a.1,a.1*b.2-a.2*b.1)
def hom (a : Point) : Triple := (a.1,a.2,1)
def area (a b c : Point) := det (hom a) (hom b) (hom c)

theorem area_zero (a b c : Point) : area a b c = 0 ↔ Col a b c := by
  have e : area a b c =
      (b.1-a.1)*(c.2-a.2) - (b.2-a.2)*(c.1-a.1) := by
    simp only [area,hom,det]
    ring
  rw [e,sub_eq_zero,Col]

theorem line_eval (a b c : Point) : dot (line a b) (hom c) = area a b c := by
  simp only [dot,line,area,hom,det]
  ring

theorem factor (a b d e : Point) :
    det (line d e) (line a b) (line a d) = area a b d * area d e a := by
  simp only [line,area,hom,det]
  ring

def chart (a b d e x : Point) := (area d e x, area a b x, area a d x)

theorem chart_det (a b d e x y z : Point) :
    det (chart a b d e x) (chart a b d e y) (chart a b d e z) =
      area a b d * area d e a * area x y z := by
  have h := transform (line d e) (line a b) (line a d) (hom x) (hom y) (hom z)
  simp only [lin,line_eval,factor] at h
  exact h

theorem col_iff (a b d e : Point) (h : ¬Col a b d) (g : ¬Col d e a) (x y z : Point) :
    det (chart a b d e x) (chart a b d e y) (chart a b d e z) = 0 ↔ Col x y z := by
  rw [chart_det,mul_eq_zero,mul_eq_zero,area_zero,area_zero,area_zero]
  simp [h,g]

end Ordinary.Projective
