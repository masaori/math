/-
具体版が必要十分版の特殊化として得られることの導出。

点列を持ち上げ点の組 `(row k, col k)`、変位の族を四つの単位変位
`(-1,0)`・`(1,0)`・`(0,-1)`・`(0,1)` に取る。四辺の通過回数は、それぞれ格子点 `(a,b)` と
その点に単位変位を足した点を結ぶ辺の通過回数に読み替える（単位格子歩なので、縦辺を横切る段の
列は動かず、横辺を横切る段の行は動かない）。
-/
import Ising2DLambda.KacWard.VertexIncidentEdgeTraversalEven
import Ising2DLambda.NecSuf.KacWard.VertexIncidentEdgeTraversalEven

namespace Ising2DLambda.KacWard

open BigOperators

/-- `claim_vertex_incident_edge_traversal_even` を必要十分版から導く。 -/
theorem vertexIncidentEdgeTraversal_even_from_necSuf
    (n : ℕ) (row col : ℕ → ℤ) (a b : ℤ)
    (hunit : IsUnitGridWalk n row col)
    (hclosedRow : row n = row 0) (hclosedCol : col n = col 0) :
    verticalEdgeTraversalCount n row col (a - 1) b +
        verticalEdgeTraversalCount n row col a b +
        horizontalEdgeTraversalCount n row col a (b - 1) +
        horizontalEdgeTraversalCount n row col a b =
      2 * vertexVisitCount n row col a b := by
  let δ : Fin 4 → ℤ × ℤ := ![(-1, 0), (1, 0), (0, -1), (0, 1)]
  let P : ℕ → ℤ × ℤ := fun k => (row k, col k)
  have hδinj : Function.Injective δ := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp_all [δ, Prod.ext_iff]
  have hδzero : ∀ i, δ i ≠ 0 := by
    intro i
    fin_cases i <;> simp [δ, Prod.ext_iff]
  have hδneg : ∀ i, ∃ j, δ j = -δ i := by
    intro i
    fin_cases i
    · exact ⟨1, by simp [δ]⟩
    · exact ⟨0, by simp [δ]⟩
    · exact ⟨3, by simp [δ]⟩
    · exact ⟨2, by simp [δ]⟩
  have hstep : ∀ k < n, ∃ i, P (k + 1) = P k + δ i := by
    intro k hk
    rcases hunit k hk with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
    · exact ⟨1, by simp [P, δ, h₁, h₂]⟩
    · exact ⟨0, by simp [P, δ, h₁, h₂, sub_eq_add_neg]⟩
    · exact ⟨3, by simp [P, δ, h₁, h₂]⟩
    · exact ⟨2, by simp [P, δ, h₁, h₂, sub_eq_add_neg]⟩
  have hclosed : P n = P 0 := by simp [P, hclosedRow, hclosedCol]
  have hmain := NecSuf.KacWard.vertex_incident_edge_traversal_even_necSuf
    δ hδinj hδzero hδneg n P (a, b) hstep hclosed
  -- 四辺の通過回数を、`(a,b)` と `(a,b) + δ i` を結ぶ辺の通過回数へ読み替える
  have hread : ∀ i : Fin 4,
      (∑ k ∈ Finset.range n,
        if (P k = (a, b) ∧ P (k + 1) = (a, b) + δ i) ∨
          (P k = (a, b) + δ i ∧ P (k + 1) = (a, b)) then 1 else 0) =
        ![verticalEdgeTraversalCount n row col (a - 1) b,
          verticalEdgeTraversalCount n row col a b,
          horizontalEdgeTraversalCount n row col a (b - 1),
          horizontalEdgeTraversalCount n row col a b] i := by
    intro i
    fin_cases i <;>
      simp only [verticalEdgeTraversalCount, horizontalEdgeTraversalCount] <;>
      (apply Finset.sum_congr rfl
       intro k hk
       rcases hunit k (Finset.mem_range.mp hk) with
         ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ <;>
         simp only [P, δ, crossesRowLevel, crossesColLevel, Prod.ext_iff, Prod.fst_add,
           Prod.snd_add, h₁, h₂] <;>
         simp <;> split_ifs <;> omega)
  have hvisit : vertexVisitCount n row col a b =
      ∑ k ∈ Finset.range n, if P k = (a, b) then 1 else 0 := by
    unfold vertexVisitCount
    simp [P, Prod.ext_iff]
  rw [hvisit, ← hmain, Fin.sum_univ_four, hread 0, hread 1, hread 2, hread 3]
  rfl

end Ising2DLambda.KacWard
