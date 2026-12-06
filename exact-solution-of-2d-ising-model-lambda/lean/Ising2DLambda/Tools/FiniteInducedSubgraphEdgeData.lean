import Ising2DLambda.Tools.FiniteTreeEdgeData
import Mathlib.Combinatorics.SimpleGraph.Acyclic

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

/-- On numbered vertices, the paper's tree condition is mathlib's tree condition. -/
theorem finiteTree_iff_isTree {m : ℕ} (H : FiniteSimpleGraph m) :
    FiniteTree H ↔ H.IsTree := by
  constructor
  · rintro ⟨⟨hne, hpaths⟩, hcycles⟩
    refine { connected := ?_, isAcyclic := ?_ }
    · refine { preconnected := ?_, nonempty := hne }
      intro u v
      exact (hpaths u v).some.1.reachable
    · intro u p hp
      exact hcycles u ⟨⟨p, hp⟩⟩
  · intro hTree
    refine ⟨⟨hTree.connected.nonempty, ?_⟩, ?_⟩
    · intro u v
      classical
      let p := (hTree.connected.preconnected u v).some.toPath
      exact ⟨⟨p.1, p.2⟩⟩
    · rintro u ⟨⟨p, hp⟩⟩
      exact hTree.isAcyclic p hp

/-- The induced graph of the paper is a tree exactly when mathlib's induced graph is a tree. -/
theorem finiteTreeEdgeData_inducedSubgraph_iff_isTree {n : ℕ}
    (T : FiniteSimpleGraph n) [DecidableRel T.Adj] (U : Finset (Fin n)) :
    FiniteTreeEdgeData
        (FiniteInducedSubgraphEdgeData (FiniteSimpleGraphEdgeData.ofSimpleGraph T) U) ↔
      (FiniteInducedSubgraph T (U : Set (Fin n))).IsTree := by
  classical
  rw [finiteTreeEdgeData_iff, finiteInducedSubgraphEdgeData_iff,
    FiniteSimpleGraphEdgeData.toSimpleGraph_ofSimpleGraph, finiteTree_iff_isTree]
  let iso : (T.induce (U : Set (Fin n))).comap (Fintype.equivFin U).symm ≃g
      T.induce (U : Set (Fin n)) := {
    __ := (Fintype.equivFin U).symm
    map_rel_iff' := Iff.rfl
  }
  exact iso.isTree_iff

end Ising2DLambda.Tools
