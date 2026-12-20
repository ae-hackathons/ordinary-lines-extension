import Cross
import Forty
namespace Ordinary
open Projective

theorem pappus {a b c d e f x y z : Point}
    (abc : Col a b c) (def' : Col d e f)
    (abd : ¬Col a b d) (abe : ¬Col a b e) (abf : ¬Col a b f)
    (dea : ¬Col d e a) (deb : ¬Col d e b) (dec : ¬Col d e c)
    (acd : ¬Col a c d) (bcd : ¬Col b c d)
    (aex : Col a e x) (bdx : Col b d x)
    (afy : Col a f y) (cdy : Col c d y)
    (bfz : Col b f z) (cez : Col c e z) : Col x y z := by
  let t := chart a b d e
  have iffT (p q r : Point) : det (t p) (t q) (t r) = 0 ↔ Col p q r :=
    col_iff a b d e abd dea p q r
  have A : (t a).1 ≠ 0 := mt (area_zero d e a).mp dea
  have B : (t b).1 ≠ 0 := mt (area_zero d e b).mp deb
  have C : (t c).1 ≠ 0 := mt (area_zero d e c).mp dec
  have D : (t d).2.1 ≠ 0 := mt (area_zero a b d).mp abd
  have E : (t e).2.1 ≠ 0 := mt (area_zero a b e).mp abe
  have F : (t f).2.1 ≠ 0 := mt (area_zero a b f).mp abf
  have za : (t a).2.1 = 0 := (area_zero a b a).mpr (by simp [Col])
  have zb : (t b).2.1 = 0 := (area_zero a b b).mpr (by simp [Col,mul_comm])
  have zc : (t c).2.1 = 0 := (area_zero a b c).mpr abc
  have zd : (t d).1 = 0 := (area_zero d e d).mpr (by simp [Col])
  have ze : (t e).1 = 0 := (area_zero d e e).mpr (by simp [Col,mul_comm])
  have zf : (t f).1 = 0 := (area_zero d e f).mpr def'
  apply (iffT x y z).mp
  exact three_crossings
    (distinct A za B zb (mt (iffT a b d).mp abd))
    (distinct A za C zc (mt (iffT a c d).mp acd))
    (distinct B zb C zc (mt (iffT b c d).mp bcd))
    (on_join A za E ze ((iffT a e x).mpr aex))
    (on_join B zb D zd ((iffT b d x).mpr bdx))
    (on_join A za F zf ((iffT a f y).mpr afy))
    (on_join C zc D zd ((iffT c d y).mpr cdy))
    (on_join B zb F zf ((iffT b f z).mpr bfz))
    (on_join C zc E ze ((iffT c e z).mpr cez))

/-- Exact realization of a labelled incidence table on the first 17 natural
    numbers. The map can be padded arbitrarily beyond these labels. We
    only constrain collinearity for triples of distinct indices. -/
def Realizes (P : Nat → Point) (C : Sweep.Col) : Prop :=
  ∀ i j k, i < 17 → j < 17 → k < 17 → i ≠ j → i ≠ k → j ≠ k →
    (C i j k = true ↔ Col (P i) (P j) (P k))

set_option maxHeartbeats 3000000

theorem realized_pappian {P : Nat → Point} {C : Sweep.Col} (h : Realizes P C) :
    Sweep.Pappian C := by
  rintro ⟨a,b,c,d,e,f,x,y,z⟩ hw
  simp only [Sweep.premises,List.all_cons,List.all_nil,Bool.and_eq_true,decide_eq_true_eq,
    and_true,List.nodup_cons,List.mem_cons,List.not_mem_nil,not_or,
    List.nodup_nil,Bool.not_eq_true',← Bool.not_eq_true] at hw
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨bounds,apart⟩,Habc⟩,Hdef⟩,Habd⟩,Habe⟩,Habf⟩,Hdea⟩,Hdeb⟩,Hdec⟩,Hacd⟩,Hbcd⟩,Haex⟩,Hbdx⟩,Hafy⟩,Hcdy⟩,Hbfz⟩,Hcez⟩ := hw
  obtain ⟨ha,hb,hc,hd,he,hf,hx,hy,hz⟩ := bounds
  obtain ⟨⟨anb,anc,and,ane,anf,anx,any,anz,_⟩,
    ⟨bnc,bnd,bne,bnf,bnx,bny,bnz,_⟩,
    ⟨cnd,cne,cnf,cnx,cny,cnz,_⟩,
    ⟨dne,dnf,dnx,dny,dnz,_⟩,
    ⟨enf,enx,eny,enz,_⟩,
    ⟨fnx,fny,fnz,_⟩,
    ⟨xny,xnz,_⟩,
    ⟨ynz,_⟩,_⟩ := apart
  apply (h x y z hx hy hz xny xnz ynz).mpr
  exact pappus
    ((h a b c ha hb hc anb anc bnc).mp Habc)
    ((h d e f hd he hf dne dnf enf).mp Hdef)
    (mt (h a b d ha hb hd anb and bnd).mpr Habd)
    (mt (h a b e ha hb he anb ane bne).mpr Habe)
    (mt (h a b f ha hb hf anb anf bnf).mpr Habf)
    (mt (h d e a hd he ha dne (Ne.symm and) (Ne.symm ane)).mpr Hdea)
    (mt (h d e b hd he hb dne (Ne.symm bnd) (Ne.symm bne)).mpr Hdeb)
    (mt (h d e c hd he hc dne (Ne.symm cnd) (Ne.symm cne)).mpr Hdec)
    (mt (h a c d ha hc hd anc and cnd).mpr Hacd)
    (mt (h b c d hb hc hd bnc bnd cnd).mpr Hbcd)
    ((h a e x ha he hx ane anx enx).mp Haex)
    ((h b d x hb hd hx bnd bnx dnx).mp Hbdx)
    ((h a f y ha hf hy anf any fny).mp Hafy)
    ((h c d y hc hd hy cnd cny dny).mp Hcdy)
    ((h b f z hb hf hz bnf bnz fnz).mp Hbfz)
    ((h c e z hc he hz cne cnz enz).mp Hcez)

theorem forty_unrealizable : Sweep.supplied.length = 40 ∧
    ∀ r ∈ Sweep.supplied, ∀ P : Nat → Point,
    ¬ Realizes P (Sweep.incidence r.m r.steps) := by
  refine ⟨Sweep.forty.1, ?_⟩
  intro r hr P hp
  exact Sweep.forty.2 r hr (realized_pappian hp)

#print axioms Ordinary.forty_unrealizable
end Ordinary
