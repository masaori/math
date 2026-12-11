/-
補辺（長い標識に使われない辺）についての三つの主張の必要十分版:
「長い標識に使われない辺は偶部分グラフをなす」「補辺の各半辺はただ一つの局所的な短い対に属する」
「非選択辺の向き付き辺の相手は反転辺である」。

共通の舞台は次のとおりで、格子も完全マッチングの型も使わない。

* 向き付き辺の代わりに型 X、台の写像 base : X → B、反転 rev : X → X。
  反転が台を保つこと（hrevBase）と、同じ台の二元は等しいか反転であること（hsame、一つの辺の向きは二つ）
  だけを使う。hsame は、台が同じ長い対が与えられた向き付き辺を含むことを読む段に要る。
* 昇順対の集合 pairs は、全元を覆うこと（hcover）と端点を共有しないこと（hdisj）だけを使う
  （本文の完全列挙）。短い標識の対の集合 t ⊆ pairs。
* hLong（長い標識の対は反転対）と hShortSrc（短い対の二辺は同じ始点）は本文が引く非零項の支持の結論、
  hP は補辺の定義である。
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Nat.Even
import Mathlib.Algebra.BigOperators.Group.Finset.Lemmas
import Mathlib.Data.Fintype.Basic

namespace Ising2DLambda.NecSuf.KacWard

open Finset

section

variable {X B : Type*} [DecidableEq X] (base : X → B) (rev : X → X)
  (pairs t : Finset (X × X)) (P : Finset B)

/-- 本文の共通の段。台が補辺に入ることと、短い標識の対の端点であることは同値である。
前向きは、x を含む昇順対が長いなら台の二向きを組にする長い対があって補辺の定義に反すること、
後ろ向きは、台の長い対が x を含み端点の一意性で短い対と一致して矛盾すること、による。 -/
theorem tagged_complement_iff_short_endpoint_necSuf
    (hrevBase : ∀ x, base (rev x) = base x)
    (hsame : ∀ x y, base x = base y → x = y ∨ x = rev y)
    (ht : t ⊆ pairs)
    (hcover : ∀ x, ∃ p ∈ pairs, x = p.1 ∨ x = p.2)
    (hdisj : ∀ p ∈ pairs, ∀ q ∈ pairs, ∀ x, x ∈ [p.1, p.2] → x ∈ [q.1, q.2] → p = q)
    (hLong : ∀ p ∈ pairs \ t, p.2 = rev p.1)
    (hP : ∀ b, b ∈ P ↔ ¬ ∃ p ∈ pairs \ t, base p.1 = b ∧ base p.2 = b) (x : X) :
    base x ∈ P ↔ ∃ p ∈ t, x = p.1 ∨ x = p.2 := by
  constructor
  · intro hx
    obtain ⟨p, hp, hxp⟩ := hcover x
    by_cases hpt : p ∈ t
    · exact ⟨p, hpt, hxp⟩
    · have hpl : p ∈ pairs \ t := Finset.mem_sdiff.mpr ⟨hp, hpt⟩
      have hrev := hLong p hpl
      have hbase : base p.1 = base x := by
        rcases hxp with rfl | rfl
        · rfl
        · rw [hrev, hrevBase]
      exact absurd ⟨p, hpl, hbase, by rw [hrev, hrevBase, hbase]⟩ ((hP _).mp hx)
  · rintro ⟨p, hpt, hxp⟩
    refine (hP _).mpr ?_
    rintro ⟨q, hq, hq1, _⟩
    have hqs : q ∈ pairs := (Finset.mem_sdiff.mp hq).1
    have hqn : q ∉ t := (Finset.mem_sdiff.mp hq).2
    have hxq : x ∈ [q.1, q.2] := by
      rcases hsame x q.1 hq1.symm with h | h
      · simp [h]
      · simp [h, hLong q hq]
    have hxp' : x ∈ [p.1, p.2] := by rcases hxp with rfl | rfl <;> simp
    have hpq := hdisj p (ht hpt) q hqs x hxp' hxq
    exact hqn (hpq ▸ hpt)

/-- 「長い標識に使われない辺は偶部分グラフをなす」。始点が v で台が補辺に入る向き付き辺の個数は偶数である。
本文の段: 昇順対による全体の和の分割、短い対の二辺はともに補辺の上で同じ始点を持つので寄与は 0 か 2、
長い対の二辺の台は補辺に入らないので寄与は 0。昇順対の二端が相異なること hne は分割の段に要る。 -/
theorem tagged_even_complement_necSuf [Fintype X] [DecidableEq B] {V : Type*} [DecidableEq V]
    (source : X → V) (v : V)
    (hrevBase : ∀ x, base (rev x) = base x)
    (hsame : ∀ x y, base x = base y → x = y ∨ x = rev y)
    (ht : t ⊆ pairs)
    (hcover : ∀ x, ∃ p ∈ pairs, x = p.1 ∨ x = p.2)
    (hdisj : ∀ p ∈ pairs, ∀ q ∈ pairs, ∀ x, x ∈ [p.1, p.2] → x ∈ [q.1, q.2] → p = q)
    (hne : ∀ p ∈ pairs, p.1 ≠ p.2)
    (hLong : ∀ p ∈ pairs \ t, p.2 = rev p.1)
    (hShortSrc : ∀ p ∈ t, source p.2 = source p.1)
    (hP : ∀ b, b ∈ P ↔ ¬ ∃ p ∈ pairs \ t, base p.1 = b ∧ base p.2 = b) :
    Even (∑ x : X, if base x ∈ P ∧ source x = v then 1 else 0) := by
  classical
  let w : X → ℕ := fun x => if base x ∈ P ∧ source x = v then 1 else 0
  have hcomp := tagged_complement_iff_short_endpoint_necSuf base rev pairs t P hrevBase hsame ht
    hcover hdisj hLong hP
  -- 昇順対による全体の和の分割。
  let pairSet : X × X → Finset X := fun p => {p.1, p.2}
  have hpdisj : (↑pairs : Set (X × X)).PairwiseDisjoint pairSet := by
    intro p hp q hq hpq
    apply Finset.disjoint_left.mpr
    intro x hxp hxq
    exact hpq (hdisj p hp q hq x (by simpa [pairSet] using hxp) (by simpa [pairSet] using hxq))
  have hpcover : pairs.biUnion pairSet = Finset.univ := by
    ext x
    simp only [Finset.mem_biUnion, Finset.mem_univ, iff_true]
    obtain ⟨p, hp, hx⟩ := hcover x
    exact ⟨p, hp, by rcases hx with rfl | rfl <;> simp [pairSet]⟩
  have hsplit : (∑ x : X, w x) = ∑ p ∈ pairs, (w p.1 + w p.2) := by
    calc
      (∑ x : X, w x) = ∑ x ∈ pairs.biUnion pairSet, w x := by rw [hpcover]
      _ = ∑ p ∈ pairs, ∑ x ∈ pairSet p, w x := Finset.sum_biUnion hpdisj
      _ = ∑ p ∈ pairs, (w p.1 + w p.2) := by
        apply Finset.sum_congr rfl
        intro p hp
        simp [pairSet, hne p hp]
  change Even (∑ x : X, w x)
  rw [hsplit]
  apply Finset.even_sum
  intro p hp
  by_cases hpt : p ∈ t
  · -- 短い対: 二辺の台はともに補辺に入り、始点は等しい。
    have hp₁ : base p.1 ∈ P := (hcomp p.1).mpr ⟨p, hpt, Or.inl rfl⟩
    have hp₂ : base p.2 ∈ P := (hcomp p.2).mpr ⟨p, hpt, Or.inr rfl⟩
    have hs := hShortSrc p hpt
    by_cases hv : source p.1 = v
    · simp [w, hp₁, hp₂, hs, hv]; exact ⟨1, rfl⟩
    · simp [w, hp₁, hp₂, hs, hv]
  · -- 長い対: 二辺の台は補辺に入らない。
    have hpl : p ∈ pairs \ t := Finset.mem_sdiff.mpr ⟨hp, hpt⟩
    have hrev := hLong p hpl
    have hp₁ : base p.1 ∉ P := fun h =>
      (hP _).mp h ⟨p, hpl, rfl, by rw [hrev, hrevBase]⟩
    have hp₂ : base p.2 ∉ P := by rw [hrev, hrevBase]; exact hp₁
    simp [w, hp₁, hp₂]

/-- 「補辺の各半辺はただ一つの局所的な短い対に属する」。
本文の段: 存在は共通の段（補辺の半辺は短い対の端点）、始点の局所性は短い対の二辺の始点の一致、
一意性は端点を共有しないこと。 -/
theorem tagged_local_pair_unique_necSuf {V : Type*} (source : X → V)
    (hrevBase : ∀ x, base (rev x) = base x)
    (hsame : ∀ x y, base x = base y → x = y ∨ x = rev y)
    (ht : t ⊆ pairs)
    (hcover : ∀ x, ∃ p ∈ pairs, x = p.1 ∨ x = p.2)
    (hdisj : ∀ p ∈ pairs, ∀ q ∈ pairs, ∀ x, x ∈ [p.1, p.2] → x ∈ [q.1, q.2] → p = q)
    (hLong : ∀ p ∈ pairs \ t, p.2 = rev p.1)
    (hShortSrc : ∀ p ∈ t, source p.2 = source p.1)
    (hP : ∀ b, b ∈ P ↔ ¬ ∃ p ∈ pairs \ t, base p.1 = b ∧ base p.2 = b)
    (v : V) (j : X) :
    (base j ∈ P ∧ source j = v) ↔
      ∃! p : X × X, p ∈ t ∧ source p.1 = v ∧ (j = p.1 ∨ j = p.2) := by
  have hcomp := tagged_complement_iff_short_endpoint_necSuf base rev pairs t P hrevBase hsame ht
    hcover hdisj hLong hP
  constructor
  · rintro ⟨hj, hjv⟩
    obtain ⟨p, hp, hmember⟩ := (hcomp j).mp hj
    have hsource : source p.1 = v := by
      rcases hmember with rfl | rfl
      · exact hjv
      · exact (hShortSrc p hp).symm.trans hjv
    refine ⟨p, ⟨hp, hsource, hmember⟩, ?_⟩
    rintro q ⟨hq, _, hjq⟩
    have hxp : j ∈ [p.1, p.2] := by rcases hmember with rfl | rfl <;> simp
    have hxq : j ∈ [q.1, q.2] := by rcases hjq with rfl | rfl <;> simp
    exact hdisj q (ht hq) p (ht hp) j hxq hxp
  · rintro ⟨p, ⟨hp, hpv, hmember⟩, _⟩
    refine ⟨(hcomp j).mpr ⟨p, hp, hmember⟩, ?_⟩
    rcases hmember with rfl | rfl
    · exact hpv
    · exact (hShortSrc p hp).trans hpv

/-- 「非選択辺の向き付き辺の相手は反転辺である」。
本文の段: x を含む昇順対 r は、共通の段により短くないので長く、長い対は反転対なので、
r の二つの場合で相手は反転である。相手 mate は昇順対の第一成分を第二成分へ送る対合であることだけを使う。 -/
theorem tagged_mate_outside_complement_necSuf (mate : X → X)
    (hrevBase : ∀ x, base (rev x) = base x)
    (hsame : ∀ x y, base x = base y → x = y ∨ x = rev y)
    (ht : t ⊆ pairs)
    (hcover : ∀ x, ∃ p ∈ pairs, x = p.1 ∨ x = p.2)
    (hdisj : ∀ p ∈ pairs, ∀ q ∈ pairs, ∀ x, x ∈ [p.1, p.2] → x ∈ [q.1, q.2] → p = q)
    (hLong : ∀ p ∈ pairs \ t, p.2 = rev p.1)
    (hP : ∀ b, b ∈ P ↔ ¬ ∃ p ∈ pairs \ t, base p.1 = b ∧ base p.2 = b)
    (hfirst : ∀ p ∈ pairs, mate p.1 = p.2)
    (hmate : Function.Involutive mate) (hrevInv : Function.Involutive rev)
    (x : X) (hx : base x ∉ P) : mate x = rev x := by
  have hcomp := tagged_complement_iff_short_endpoint_necSuf base rev pairs t P hrevBase hsame ht
    hcover hdisj hLong hP
  obtain ⟨p, hp, hxp⟩ := hcover x
  have hnot : p ∉ t := fun hpt => hx ((hcomp x).mpr ⟨p, hpt, hxp⟩)
  have hrev := hLong p (Finset.mem_sdiff.mpr ⟨hp, hnot⟩)
  have hpair := hfirst p hp
  rcases hxp with rfl | rfl
  · exact hpair.trans hrev
  · have hback : mate p.2 = p.1 := by
      rw [← hpair]
      exact hmate p.1
    rw [hback, hrev, hrevInv]

end

end Ising2DLambda.NecSuf.KacWard
