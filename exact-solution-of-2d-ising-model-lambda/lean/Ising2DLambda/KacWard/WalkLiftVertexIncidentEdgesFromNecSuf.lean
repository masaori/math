/-
具体版が必要十分版の特殊化として得られることの導出。

頂点を整数の組 `(row k, col k)`、辺を「縦か横か」と左下の端点の組、歩 `k` が辺を通る関係を
`crossesRowLevel`・`crossesColLevel` で置き、通過回数を縦辺・横辺の通過回数にとって必要十分版を適用する。
四辺の通過回数の和は頂点に接する辺の通過の偶数性から、入る辺の始点と出る辺の終点が異なることは
持ち上げた隣接二歩が引き返さないことから受け取る。
-/
import Ising2DLambda.KacWard.WalkLiftVertexIncidentEdges
import Ising2DLambda.NecSuf.KacWard.LiftedWalkVertexIncidentEdges

namespace Ising2DLambda.KacWard

/-- `claim_lifted_walk_vertex_incident_edges_traversed_at_most_once` を必要十分版から導く。 -/
theorem liftedWalkCoordinates_incident_counts_le_one_from_necSuf
    {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0)
    (hdistinct : Function.Injective
      (fun i : Fin (m + 1) => planeLift γ i.castSucc)) :
    let row : ℕ → ℤ := fun j => (planeLift γ (Fin.ofNat (m + 2) j)).1
    let col : ℕ → ℤ := fun j => (planeLift γ (Fin.ofNat (m + 2) j)).2
    ∀ j < m + 1,
      verticalEdgeTraversalCount (m + 1) row col (row j - 1) (col j) ≤ 1 ∧
      verticalEdgeTraversalCount (m + 1) row col (row j) (col j) ≤ 1 ∧
      horizontalEdgeTraversalCount (m + 1) row col (row j) (col j - 1) ≤ 1 ∧
      horizontalEdgeTraversalCount (m + 1) row col (row j) (col j) ≤ 1 := by
  intro row col j hj
  have hclosed := liftedWalkCoordinates_closed γ hγ hh hv
  have hunit := liftedWalkCoordinates_unit γ
  have hdist := liftedWalkCoordinates_distinct γ hdistinct
  have hneighbors := liftedWalkCoordinates_neighbors_distinct γ hγ hh hv j hj
  change IsUnitGridWalk (m + 1) row col at hunit
  change row (m + 1) = row 0 ∧ col (m + 1) = col 0 at hclosed
  change ∀ k l, k < m + 1 → l < m + 1 → row k = row l → col k = col l → k = l at hdist
  change row (if j = 0 then m else j - 1) ≠ row (j + 1) ∨
    col (if j = 0 then m else j - 1) ≠ col (j + 1) at hneighbors
  let P : ℕ → ℤ × ℤ := fun k => (row k, col k)
  let T : ℕ → Bool × ℤ × ℤ → Prop := fun k x =>
    if x.1 = true then crossesRowLevel row x.2.1 k ∧ col k = x.2.2
    else crossesColLevel col x.2.2 k ∧ row k = x.2.1
  let e : ℤ × ℤ → Fin 4 → Bool × ℤ × ℤ := fun v =>
    ![(true, v.1 - 1, v.2), (true, v.1, v.2), (false, v.1, v.2 - 1), (false, v.1, v.2)]
  let cnt : Bool × ℤ × ℤ → ℕ := fun x =>
    if x.1 = true then verticalEdgeTraversalCount (m + 1) row col x.2.1 x.2.2
    else horizontalEdgeTraversalCount (m + 1) row col x.2.1 x.2.2
  have hresult := Ising2DLambda.NecSuf.KacWard.four_incident_counts_le_one_necSuf
    (m + 1) P T e cnt
    (by simp only [P, hclosed.1, hclosed.2])
    (fun k l hk hl h => hdist k l hk hl (congrArg Prod.fst h) (congrArg Prod.snd h))
    (by
      intro k hk h
      have h1 := congrArg Prod.fst h
      have h2 := congrArg Prod.snd h
      simp only [P] at h1 h2
      rcases hunit k hk with h | h | h | h <;> omega)
    (by
      intro k hk
      simp only [P, T, e]
      rcases hunit k hk with h | h | h | h
      · exact ⟨⟨1, by simp [crossesRowLevel]; omega⟩, ⟨0, by simp [crossesRowLevel]; omega⟩⟩
      · exact ⟨⟨0, by simp [crossesRowLevel]; omega⟩, ⟨1, by simp [crossesRowLevel]; omega⟩⟩
      · exact ⟨⟨3, by simp [crossesColLevel]; omega⟩, ⟨2, by simp [crossesColLevel]; omega⟩⟩
      · exact ⟨⟨2, by simp [crossesColLevel]; omega⟩, ⟨3, by simp [crossesColLevel]; omega⟩⟩)
    (by
      intro k l x hk hl hkx hlx
      obtain ⟨b, r, c⟩ := x
      simp only [P, Prod.mk.injEq]
      cases b
      · simp only [T, Bool.false_eq_true, if_false, crossesColLevel] at hkx hlx
        rcases hunit k hk with h | h | h | h <;> rcases hunit l hl with h' | h' | h' | h' <;>
          omega
      · simp only [T, if_true, crossesRowLevel] at hkx hlx
        rcases hunit k hk with h | h | h | h <;> rcases hunit l hl with h' | h' | h' | h' <;>
          omega)
    (by
      intro k hk x hx
      obtain ⟨b, r, c⟩ := x
      have hle : ∀ f : ℕ → ℕ, f k = 1 → 0 < ∑ i ∈ Finset.range (m + 1), f i := by
        intro f hf
        have := Finset.single_le_sum (fun i _ => Nat.zero_le (f i))
          (Finset.mem_range.mpr hk)
        omega
      cases b
      · simp only [T, Bool.false_eq_true, if_false] at hx
        simp only [cnt, Bool.false_eq_true, if_false]
        exact hle _ (by simp [hx])
      · simp only [T, if_true] at hx
        simp only [cnt, if_true]
        exact hle _ (by simp [hx]))
    j hj
    (by
      have heven := vertexIncidentEdgeTraversal_even (m + 1) row col (row j) (col j)
        hunit hclosed.1 hclosed.2
      rw [Fin.sum_univ_four]
      change verticalEdgeTraversalCount (m + 1) row col (row j - 1) (col j) +
          verticalEdgeTraversalCount (m + 1) row col (row j) (col j) +
          horizontalEdgeTraversalCount (m + 1) row col (row j) (col j - 1) +
          horizontalEdgeTraversalCount (m + 1) row col (row j) (col j) =
        2 * ∑ k ∈ Finset.range (m + 1), if (row k, col k) = (row j, col j) then 1 else 0
      rw [heven]
      unfold vertexVisitCount
      simp only [Prod.mk.injEq])
    (by
      intro h
      have h1 := congrArg Prod.fst h
      have h2 := congrArg Prod.snd h
      simp only [P, show m + 1 - 1 = m by omega] at h1 h2
      rcases hneighbors with h' | h' <;> exact h' (by assumption))
  refine ⟨?_, ?_, ?_, ?_⟩
  · simpa [cnt, e, P] using hresult 0
  · simpa [cnt, e, P] using hresult 1
  · simpa [cnt, e, P] using hresult 2
  · simpa [cnt, e, P] using hresult 3

end Ising2DLambda.KacWard
