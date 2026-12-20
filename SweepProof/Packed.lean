import Search
namespace Exclude

/-- A compact way to print literal rows. The checker uses the unpacked
    list itself at every leaf, so no correctness assumption about this
    encoding or the lookup index is needed. -/
def unpack (k : Nat) (n : Nat) : Row :=
  match n with
  | 0 => []
  | n+1 => k % 16 :: unpack (k / 16) n

end Exclude
