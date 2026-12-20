import Quad
namespace Ordinary

/-- Exact affine points. Each pair (a,b) in a coordinate denotes a + b√2.
    A convenient way to derive them from the octagon is the affine chart
    (420x/w,420y/w), where w = x + 3y + 2z. Only this explicit list enters
    the proof. Points 15 and 16 extend the first fifteen to seventeen. -/
def coords : List Exact :=
  [((140,0), (0,0)),      ((210,-105), (210,-105)),
   ((0,0), (84,0)),       ((210,-210), (-210,210)),
   ((-420,0), (0,0)),     ((210,105), (210,105)),
   ((0,0), (420,0)),      ((210,210), (-210,-210)),
   ((60,-90), (120,30)),  ((-210,0), (210,0)),
   ((-840,-630), (420,210)), ((420,0), (0,0)),
   ((60,90), (120,-30)),  ((105,0), (105,0)),
   ((-840,630), (420,-210)), ((0,0), (140,0)), ((0,0), (0,0))]

def exampleP (n : ℕ) (i : Fin n) : Exact := coords[i.val]?.getD ((0,0),(0,0))

set_option maxRecDepth 8192
set_option maxHeartbeats 20000000

theorem fifteen_upper : Attained 15 9 :=
  witness (exampleP 15) 0 1 2 9 (by decide +kernel) (by decide +kernel) (by decide +kernel)

theorem seventeen_upper : Attained 17 12 :=
  witness (exampleP 17) 0 1 2 12 (by decide +kernel) (by decide +kernel) (by decide +kernel)

#print axioms Ordinary.fifteen_upper
#print axioms Ordinary.seventeen_upper
end Ordinary
