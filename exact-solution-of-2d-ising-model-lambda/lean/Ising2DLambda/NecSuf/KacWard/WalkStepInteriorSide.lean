/-
「歩の両側のセルのちょうど一方が内部で、その側が決まる」の必要十分版（平面単純多角形の循環総回転数の証明の段）。

格子から切り離し、本文の段をそのまま運ぶ。歩の向きの四つの場合それぞれで、歩の辺が内部セルの境界辺である
こと（歩の辺が内部の境界に属する主張と境界辺集合の定義）を「左のセルと右のセルのちょうど一方が内部」として
受け取り、内部のセルが左にあるかを真偽値 `left` で記録する。
-/
import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.KacWard

/-- 二つのセルのちょうど一方が内部なら、内部が左かを表す真偽値がある。 -/
theorem boundary_step_interior_side (A B : Prop) (h : (A ∧ ¬ B) ∨ (¬ A ∧ B)) :
    ∃ left : Bool, (A ↔ left = true) ∧ (B ↔ left = false) := by
  rcases h with ⟨hA, hB⟩ | ⟨hA, hB⟩
  · exact ⟨true, by simp [hA], by simp [hB]⟩
  · exact ⟨false, by simp [hA], by simp [hB]⟩

/-- 歩の向きの四つの場合それぞれで、左のセルと右のセルのちょうど一方が内部なら、
内部が左かを表す真偽値が一つあり、その場合の左右のセルの所属を記述する。 -/
theorem boundary_step_interior_side_cases_necSuf
    (P1 Q1 P2 Q2 P3 Q3 P4 Q4 A1 B1 A2 B2 A3 B3 A4 B4 : Prop)
    (h : (P1 ∧ Q1 ∧ ((A1 ∧ ¬ B1) ∨ (¬ A1 ∧ B1))) ∨
      (P2 ∧ Q2 ∧ ((A2 ∧ ¬ B2) ∨ (¬ A2 ∧ B2))) ∨
      (P3 ∧ Q3 ∧ ((A3 ∧ ¬ B3) ∨ (¬ A3 ∧ B3))) ∨
      (P4 ∧ Q4 ∧ ((A4 ∧ ¬ B4) ∨ (¬ A4 ∧ B4)))) :
    ∃ left : Bool,
      (P1 ∧ Q1 ∧ (A1 ↔ left = true) ∧ (B1 ↔ left = false)) ∨
      (P2 ∧ Q2 ∧ (A2 ↔ left = true) ∧ (B2 ↔ left = false)) ∨
      (P3 ∧ Q3 ∧ (A3 ↔ left = true) ∧ (B3 ↔ left = false)) ∨
      (P4 ∧ Q4 ∧ (A4 ↔ left = true) ∧ (B4 ↔ left = false)) := by
  rcases h with ⟨hp, hq, hs⟩ | ⟨hp, hq, hs⟩ | ⟨hp, hq, hs⟩ | ⟨hp, hq, hs⟩
  · obtain ⟨left, hA, hB⟩ := boundary_step_interior_side _ _ hs
    exact ⟨left, Or.inl ⟨hp, hq, hA, hB⟩⟩
  · obtain ⟨left, hA, hB⟩ := boundary_step_interior_side _ _ hs
    exact ⟨left, Or.inr (Or.inl ⟨hp, hq, hA, hB⟩)⟩
  · obtain ⟨left, hA, hB⟩ := boundary_step_interior_side _ _ hs
    exact ⟨left, Or.inr (Or.inr (Or.inl ⟨hp, hq, hA, hB⟩))⟩
  · obtain ⟨left, hA, hB⟩ := boundary_step_interior_side _ _ hs
    exact ⟨left, Or.inr (Or.inr (Or.inr ⟨hp, hq, hA, hB⟩))⟩

end Ising2DLambda.NecSuf.KacWard
