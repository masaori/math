/-
「補辺の両向きはちょうど活動点である」の必要十分版。
本文の段を同じ順に行う: 台が補辺に入ることと、x を含む D の対 {x, mate x} が短い標識であることの同値
（補辺の定義・非零項の支持・端点の一意性。共通の段 `tagged_complement_iff_short_endpoint_necSuf`）、
短い標識であることと活動点であることの同値（本文が引く claim_tagged_symmetric_difference_active_vertices の
結論を仮定 hactive で受ける）。

舞台は `TaggedMatchingEvenComplement` の必要十分版と同じで、加えて次だけを使う。
* 相手 mate は昇順対の第一成分を第二成分へ送る対合である（hfirst・hmate）。点を含む対の二元集合を
  {x, mate x} と読む段に要る。
* 短い標識の二元集合の族 T は、対の二元集合が T に属することと対が t に属することが同値な族である（hT）。
  本文の標識付き対称差の定義（具体版 shortUnderlyingPairs_iff）で、二元集合から標識を読む段に要る。
* 活動点であることと {x, mate x} ∈ T の同値（hactive）。本文が引く
  claim_tagged_symmetric_difference_active_vertices の結論で、その主張自身に必要十分版がある。
-/
import Ising2DLambda.NecSuf.KacWard.TaggedMatchingEvenComplement
import Mathlib.Data.Set.Insert

namespace Ising2DLambda.NecSuf.KacWard

theorem tagged_complement_iff_active_necSuf {X B : Type*} [DecidableEq X]
    (base : X → B) (rev : X → X) (pairs t : Finset (X × X)) (P : Finset B)
    (mate : X → X) (T : Set (Set X)) (active : X → Prop)
    (hrevBase : ∀ x, base (rev x) = base x)
    (hsame : ∀ x y, base x = base y → x = y ∨ x = rev y)
    (ht : t ⊆ pairs)
    (hcover : ∀ x, ∃ p ∈ pairs, x = p.1 ∨ x = p.2)
    (hdisj : ∀ p ∈ pairs, ∀ q ∈ pairs, ∀ x, x ∈ [p.1, p.2] → x ∈ [q.1, q.2] → p = q)
    (hLong : ∀ p ∈ pairs \ t, p.2 = rev p.1)
    (hP : ∀ b, b ∈ P ↔ ¬ ∃ p ∈ pairs \ t, base p.1 = b ∧ base p.2 = b)
    (hfirst : ∀ p ∈ pairs, mate p.1 = p.2) (hmate : Function.Involutive mate)
    (hT : ∀ p ∈ pairs, ({p.1, p.2} : Set X) ∈ T ↔ p ∈ t)
    (hactive : ∀ x, active x ↔ ({x, mate x} : Set X) ∈ T) (x : X) :
    base x ∈ P ↔ active x := by
  have hPendpoint := tagged_complement_iff_short_endpoint_necSuf base rev pairs t P
    hrevBase hsame ht hcover hdisj hLong hP x
  -- x を含む対 p について、二元集合 {x, mate x} は p の二元集合である。
  have hpair (p : X × X) (hp : p ∈ pairs) (hx : x = p.1 ∨ x = p.2) :
      ({x, mate x} : Set X) = {p.1, p.2} := by
    have hm := hfirst p hp
    rcases hx with rfl | rfl
    · rw [hm]
    · rw [← hm, hmate, Set.pair_comm]
  -- 補辺に入ることは、x を含む D の対が短い標識であることと同値である。
  have hPshort : base x ∈ P ↔ ({x, mate x} : Set X) ∈ T := by
    rw [hPendpoint]
    constructor
    · rintro ⟨p, hp, hx⟩
      rw [hpair p (ht hp) hx]
      exact (hT p (ht hp)).2 hp
    · intro hshort
      obtain ⟨p, hp, hx⟩ := hcover x
      rw [hpair p hp hx] at hshort
      exact ⟨p, (hT p hp).1 hshort, hx⟩
  -- 短い標識であることは活動点であることである。
  exact hPshort.trans (hactive x).symm

end Ising2DLambda.NecSuf.KacWard
