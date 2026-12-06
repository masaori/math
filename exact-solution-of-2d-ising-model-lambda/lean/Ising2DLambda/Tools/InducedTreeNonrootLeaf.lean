import Ising2DLambda.Tools.FiniteInducedSubgraphEdgeData
import Ising2DLambda.Tools.RootedTreeHasNonrootLeaf

namespace Ising2DLambda.Tools

/-- The leaf theorem applies to the actual tree on the unprocessed vertices. -/
theorem inducedTree_has_nonrootLeaf (n : ℕ) (T : SimpleGraph (Fin n))
    [DecidableRel T.Adj] (U : Finset (Fin n))
    (hU : 2 ≤ U.card) (hTree : FiniteTreeEdgeData
      (FiniteInducedSubgraphEdgeData (FiniteSimpleGraphEdgeData.ofSimpleGraph T) U))
    (root : {w : Fin n // w ∈ U}) :
    ∃ leaf parent : {w : Fin n // w ∈ U}, leaf ≠ root ∧
      (FiniteInducedSubgraph T (U : Set (Fin n))).Adj leaf parent ∧
      ∀ w : {w : Fin n // w ∈ U},
        (FiniteInducedSubgraph T (U : Set (Fin n))).Adj leaf w → w = parent := by
  classical
  have hcard : 2 ≤ Fintype.card {w : Fin n // w ∈ U} := by simpa using hU
  exact rootedTree_has_nonrootLeaf {w : Fin n // w ∈ U} hcard
    (FiniteInducedSubgraph T (U : Set (Fin n)))
    ((finiteTreeEdgeData_inducedSubgraph_iff_isTree T U).mp hTree) root

end Ising2DLambda.Tools
