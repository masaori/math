/-
「補辺の両向きはちょうど活動点である」の必要十分版。
本文の段を同じ順に行う: 台が補辺に入ることと、x を含む D の対 {x, mate x} が短い標識であることの同値
（補辺の定義・非零項の支持・端点の一意性。共通の段 `tagged_complement_iff_short_endpoint_necSuf`）、
短い標識であることと活動点であることの同値（本文が引く claim_tagged_symmetric_difference_active_vertices の
結論を仮定 hactive で受ける）。

舞台は `TaggedMatchingEvenComplement` の必要十分版と同じで、加えて相手 mate は昇順対の第一成分を
第二成分へ送る対合であること、短い標識の二元集合の族 T は短い昇順対の二元集合であること（hT）だけを使う。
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
    (hT : ∀ q, q ∈ T ↔ ∃ p ∈ t, q = {p.1, p.2})
    (hactive : ∀ x, active x ↔ ({x, mate x} : Set X) ∈ T) (x : X) :
    base x ∈ P ↔ active x := by
  rw [tagged_complement_iff_short_endpoint_necSuf base rev pairs t P hrevBase hsame ht hcover
    hdisj hLong hP x, hactive, hT]
  constructor
  · -- x を含む短い対の二元集合は {x, mate x} である。
    rintro ⟨p, hp, hxp⟩
    refine ⟨p, hp, ?_⟩
    have hpair := hfirst p (ht hp)
    rcases hxp with rfl | rfl
    · rw [hpair]
    · have hback : mate p.2 = p.1 := by rw [← hpair]; exact hmate p.1
      rw [hback, Set.pair_comm]
  · rintro ⟨p, hp, hq⟩
    have hx : x ∈ ({p.1, p.2} : Set X) := by rw [← hq]; exact Set.mem_insert x _
    exact ⟨p, hp, hx⟩

end Ising2DLambda.NecSuf.KacWard
