import Ising2DLambda.Tools.FiniteSimpleGraph

namespace Ising2DLambda.Tools

/-- The edges of the induced graph are precisely the ambient edges with both endpoints in `U`. -/
noncomputable def FiniteInducedSubgraphEdgeData {n : ℕ}
    (G : FiniteSimpleGraphEdgeData n) (U : Finset (Fin n)) :
    FiniteSimpleGraphEdgeData (Fintype.card U) := by
  classical
  let e : U ≃ Fin (Fintype.card U) := Fintype.equivFin U
  let edges : Finset (Sym2 (Fin (Fintype.card U))) :=
    Finset.univ.filter (fun p =>
      Sym2.map (fun v : Fin (Fintype.card U) => (e.symm v).val) p ∈ G.edges)
  refine ⟨edges, ?_⟩
  intro v hv
  have h : s((e.symm v).val, (e.symm v).val) ∈ G.edges := by
    simpa [edges] using hv
  exact G.noLoops _ h

theorem finiteInducedSubgraphEdgeData_iff {n : ℕ}
    (G : FiniteSimpleGraphEdgeData n) (U : Finset (Fin n)) :
    (FiniteInducedSubgraphEdgeData G U).toSimpleGraph =
      (G.toSimpleGraph.induce U).comap (Fintype.equivFin U).symm := by
  classical
  ext u v
  simp [FiniteInducedSubgraphEdgeData, FiniteSimpleGraphEdgeData.toSimpleGraph,
    SimpleGraph.comap, SimpleGraph.induce]

end Ising2DLambda.Tools
