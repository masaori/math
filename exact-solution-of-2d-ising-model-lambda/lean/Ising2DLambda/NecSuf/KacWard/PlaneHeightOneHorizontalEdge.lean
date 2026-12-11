import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.KacWard

/-- A binary adjacent-row parity selects the edge exactly when one height is one. -/
theorem binaryHeight_horizontal_edge (top bottom edge : ZMod 2)
    (hjump : top + bottom = edge) :
    ((top = 1 ∧ bottom ≠ 1) ∨ (top ≠ 1 ∧ bottom = 1)) ↔ edge = 1 := by
  have hcases (x : ZMod 2) : x = 0 ∨ x = 1 := by
    fin_cases x <;> first | exact Or.inl rfl | exact Or.inr rfl
  rcases hcases top with ht | ht <;>
  rcases hcases bottom with hb | hb <;>
  rcases hcases edge with he | he <;>
  simp [ht, hb, he] at hjump ⊢

/-- 後半: 高さ一のセルの集合の境界辺であることは、上下のセルのちょうど一方が高さ一であることで、
前半によりそれは辺が選ばれていることと同値である。 -/
theorem binaryHeight_horizontal_boundary_necSuf (top bottom edge : ZMod 2)
    (hjump : top + bottom = edge)
    (inTop inBottom inBoundary inEdges : Prop)
    (hTop : inTop ↔ top = 1) (hBottom : inBottom ↔ bottom = 1)
    (hBoundary : inBoundary ↔ (inTop ∧ ¬ inBottom) ∨ (¬ inTop ∧ inBottom))
    (hEdges : inEdges ↔ edge = 1) :
    inBoundary ↔ inEdges := by
  rw [hBoundary, hTop, hBottom, hEdges]
  exact binaryHeight_horizontal_edge top bottom edge hjump

end Ising2DLambda.NecSuf.KacWard
