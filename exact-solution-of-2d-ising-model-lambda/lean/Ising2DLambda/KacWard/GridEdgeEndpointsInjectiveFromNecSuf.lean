/-
具体版が必要十分版の特殊化として得られることの導出。

格子辺の端点の集合 `gridEdgeEndpoints` は、必要十分版の `coordinateEdgeEndpoints` の
歩幅を一にしたものに等しい。歩幅が正であることだけを渡して単射性を得る。
-/
import Ising2DLambda.KacWard.GridEdgeEndpointsInjective
import Ising2DLambda.NecSuf.KacWard.GridEdgeEndpointsInjective

namespace Ising2DLambda.KacWard

theorem gridEdgeEndpoints_eq_coordinateEdgeEndpoints :
    gridEdgeEndpoints = Ising2DLambda.NecSuf.KacWard.coordinateEdgeEndpoints 1 := by
  funext e
  rcases e with ⟨b, r, c⟩
  cases b <;> rfl

/-- `claim_grid_edge_endpoint_encoding_injective` を必要十分版から導く。 -/
theorem gridEdgeEndpoints_injective_from_necSuf : Function.Injective gridEdgeEndpoints := by
  rw [gridEdgeEndpoints_eq_coordinateEdgeEndpoints]
  exact Ising2DLambda.NecSuf.KacWard.coordinateEdgeEndpoints_injective 1 one_pos

end Ising2DLambda.KacWard
