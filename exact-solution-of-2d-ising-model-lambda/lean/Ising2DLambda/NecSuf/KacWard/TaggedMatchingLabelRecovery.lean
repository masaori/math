/-
「復元した完全マッチングの長短の標識は元の標識に等しい」の必要十分版。
本文の二つの包含（r ∈ T なら台が補辺に入る、台が補辺に入る r は T に入る）と外延性を、
次の一般の対象で行う。

* 向き付き辺の代わりに任意の型 X、台の写像 base : X → B、反転 rev : X → X を置く。
  反転が台を保つこと（hrevBase）と、同じ台の二元は等しいか反転であること（hsame）だけを使う。
  後者は一つの辺の向きが二つしかないことで、r の第一成分が長い対 q に含まれることを読むのに要る。
* 昇順対の集合 pairs は端点を共有しないこと（hdisj、本文の完全列挙）だけを使い、完全マッチングであることは使わない。
* hLong は本文が引く非零項の支持（長い標識の対は反転対）の結論、hP は補辺の定義である。
-/
import Mathlib.Data.Finset.Filter
import Mathlib.Data.Finset.Basic
import Mathlib.Data.List.Basic

namespace Ising2DLambda.NecSuf.KacWard

theorem tagged_labels_eq_complement_filter_necSuf {X B : Type*} [DecidableEq X]
    (base : X → B) (rev : X → X)
    (hrevBase : ∀ x, base (rev x) = base x)
    (hsame : ∀ x y, base x = base y → x = y ∨ x = rev y)
    (pairs t : Finset (X × X)) (P : Finset B)
    (ht : t ⊆ pairs)
    (hdisj : ∀ p ∈ pairs, ∀ q ∈ pairs, ∀ x, x ∈ [p.1, p.2] → x ∈ [q.1, q.2] → p = q)
    (hLong : ∀ p ∈ pairs \ t, p.2 = rev p.1)
    (hP : ∀ b, b ∈ P ↔ ¬ ∃ p ∈ pairs \ t, base p.1 = b ∧ base p.2 = b)
    [DecidablePred (fun p : X × X => base p.1 ∈ P)] :
    t = pairs.filter (fun p => base p.1 ∈ P) := by
  ext r
  constructor
  · -- r ∈ T なら台は補辺に入る。
    intro hrt
    refine Finset.mem_filter.mpr ⟨ht hrt, (hP _).mpr ?_⟩
    rintro ⟨q, hq, hq1, hq2⟩
    have hqs : q ∈ pairs := (Finset.mem_sdiff.mp hq).1
    have hqn : q ∉ t := (Finset.mem_sdiff.mp hq).2
    -- 長い対 q は r の第一成分を含む（同じ台の向きは q の二つだけ）。
    have hrq : r.1 ∈ [q.1, q.2] := by
      rcases hsame r.1 q.1 hq1.symm with h | h
      · simp [h]
      · simp [h, hLong q hq]
    -- 完全列挙では各向き付き辺はただ一つの昇順対に現れるので r = q。
    have hreq : r = q := hdisj r (ht hrt) q hqs r.1 (by simp) hrq
    exact hqn (hreq ▸ hrt)
  · -- 台が補辺に入る r は T に入る。
    intro hr
    obtain ⟨hrs, hrP⟩ := Finset.mem_filter.mp hr
    by_contra hrt
    have hrl : r ∈ pairs \ t := Finset.mem_sdiff.mpr ⟨hrs, hrt⟩
    -- 長い対は反転対で、その二つの台は base r.1 である。
    exact (hP _).mp hrP ⟨r, hrl, rfl, by rw [hLong r hrl, hrevBase]⟩

end Ising2DLambda.NecSuf.KacWard
