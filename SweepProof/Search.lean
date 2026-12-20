import Std
namespace Exclude

abbrev Row := List Nat
abbrev Test := Nat → Row → Bool

inductive Bank where
  | nil
  | leaf (d : Nat) (p : Row)
  | node (pivot : Nat) (lo hi : Bank)

def code : Row → Nat
  | [] => 0
  | x :: xs => 16 * code xs + x

def Bank.lookup (d : Nat) (p : Row) (k : Nat) : Bank → Bool
  | .nil => false
  | .leaf e q => d == e && p == q
  | .node a l r => if k < a then l.lookup d p k else r.lookup d p k

def Bank.has (t : Bank) (d : Nat) (p : Row) : Bool :=
  t.lookup d p (16 * code p + d)

def Bank.all (f : Test) : Bank → Bool
  | .nil => true
  | .leaf d p => f d p
  | .node _ l r => l.all f && r.all f

/-- Try all increasing prefixes ending at or after x. The callback receives
    the reversed prefix and untouched tail. 'more' limits additional labels. -/
def choices (f : Row → Row → Bool) (x : Nat) (back : Row) (tail : Row) (more : Nat) : Bool :=
  match more with
  | 0 => f (x :: back) tail
  | n+1 => f (x :: back) tail && match tail with
    | [] => true
    | y :: ys => if x < y then choices f y (x :: back) ys n else true

/-- Give every affordable marked partition to f. acc holds the
    already processed prefix, in its new order. -/
def marks (m lim : Nat) (f : Test) (fuel d : Nat) (acc p : Row) : Bool :=
  match p with
  | [] => f d acc
  | x :: xs =>
    match fuel with
    | 0 => false
    | n+1 =>
      (if d < lim then marks m lim f n (d+1) (acc ++ [x]) xs else true) &&
      match xs with
      | [] => true
      | y :: ys =>
        if x < y then
          choices (fun rev rest => marks m lim f n d (acc ++ rev) rest) y [x] ys (m-3)
        else true

/-- Scan all positions for an affordable unmarked reversal. -/
def gaps (m lim : Nat) (f : Test) (d : Nat) (acc p : Row) : Bool :=
  match p with
  | [] => true
  | x :: xs =>
    (match xs with
     | [] => true
     | y :: ys => if x < y then
        (if d < lim then f (d+1) (acc ++ y :: x :: ys) else true) &&
        match ys with
        | [] => true
        | z :: zs => if y < z then
            choices (fun rev rest => f d (acc ++ (rev ++ rest))) z [y,x] zs (m-3)
          else true
       else true) && gaps m lim f d (acc ++ [x]) xs

def mark (m lim : Nat) (f : Test) (d : Nat) (p : Row) :=
  marks m lim f p.length d [] p

def cell (m lim : Nat) (t : Bank) (next : Test) (d : Nat) (p : Row) : Bool :=
  gaps m lim t.has d [] p && next d p

def goal (m : Nat) := (List.range (15-m)).reverse

def follow (m B j : Nat) (nxt : Bank) : Test :=
  if j = m then fun _ p => !(p == goal m)
  else mark m ((j+1)*B/m) nxt.has

def check (m B j : Nat) (t nxt : Bank) : Bool :=
  t.all (cell m (j*B/m) t (follow m B j nxt))

end Exclude
