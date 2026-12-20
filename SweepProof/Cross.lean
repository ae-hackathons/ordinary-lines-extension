import Determinant
noncomputable section
namespace Ordinary.Projective

def top (x : Triple) := x.2.2 / x.1
def side (x : Triple) := x.2.2 / x.2.1

theorem on_join {a b x : Triple}
    (ha : a.1 ≠ 0) (ha' : a.2.1 = 0) (hb : b.2.1 ≠ 0) (hb' : b.1 = 0)
    (h : det a b x = 0) : x.2.2 = top a * x.1 + side b * x.2.1 := by
  simp only [det,ha',hb'] at h
  unfold top side
  field_simp
  linear_combination h

theorem distinct {a b p : Triple}
    (ha : a.1 ≠ 0) (ha' : a.2.1 = 0) (hb : b.1 ≠ 0) (hb' : b.2.1 = 0)
    (h : det a b p ≠ 0) : top a ≠ top b := by
  intro eq
  have cross := (div_eq_div_iff ha hb).mp eq
  apply h
  simp only [det,ha',hb']
  linear_combination p.2.1 * cross

def sm (k : ℝ) (x : Triple) : Triple := (k*x.1,k*x.2.1,k*x.2.2)
def diff (a b d e : ℝ) : Triple := (d-e,a-b,a*d-b*e)

theorem intersection {a b d e : ℝ} {x : Triple}
    (h : x.2.2 = a*x.1 + e*x.2.1)
    (g : x.2.2 = b*x.1 + d*x.2.1) :
    sm (a-b) x = sm x.2.1 (diff a b d e) := by
  apply Prod.ext
  · simp only [sm,diff]
    linear_combination g - h
  · apply Prod.ext
    · simp only [sm,diff]; ring
    · simp only [sm,diff]
      linear_combination a*g - b*h

theorem scaled (x y z : Triple) (p q r : ℝ) :
    det (sm p x) (sm q y) (sm r z) = p*q*r*det x y z := by
  simp only [det,sm]
  ring

theorem three_crossings {a b c d e f : ℝ} {x y z : Triple}
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (h1 : x.2.2 = a*x.1 + e*x.2.1) (h2 : x.2.2 = b*x.1 + d*x.2.1)
    (h3 : y.2.2 = a*y.1 + f*y.2.1) (h4 : y.2.2 = c*y.1 + d*y.2.1)
    (h5 : z.2.2 = b*z.1 + f*z.2.1) (h6 : z.2.2 = c*z.1 + e*z.2.1) :
    det x y z = 0 := by
  have ne := mul_ne_zero (mul_ne_zero (sub_ne_zero.mpr ab) (sub_ne_zero.mpr ac))
    (sub_ne_zero.mpr bc)
  apply (mul_eq_zero.mp (show (a-b)*(a-c)*(b-c)*det x y z = 0 from ?_)).resolve_left ne
  have dep : det (diff a b d e) (diff a c d f) (diff b c e f) = 0 := by
    simp only [det,diff]
    ring
  rw [← scaled,intersection h1 h2,intersection h3 h4,intersection h5 h6,
    scaled,dep,mul_zero]

end Ordinary.Projective
