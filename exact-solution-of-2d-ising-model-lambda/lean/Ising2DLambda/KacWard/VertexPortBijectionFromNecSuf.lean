/-
具体版が必要十分版の特殊化として得られることの導出。

頂点の口の全単射（`claim_vertex_port_bijection`）の二つの主張を、必要十分版
`fiber_bijective`・`selected_fiber_bijective` に写像「向き付き辺 ↦ (始点, 方向番号)」と
その全単射性 `sourceDirection_bijective` を代入して得る。
-/
import Ising2DLambda.KacWard.VertexPortBijection
import Ising2DLambda.NecSuf.KacWard.VertexPortBijection

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial Ising2DLambda.TransferMatrix

theorem vertexPort_bijective_from_necSuf {L : ℕ} [NeZero L] (v : Vertex L) :
    Function.Bijective
      (fun e : {e : OrientedEdge L // orientedSource e = v} => directionNumber e.1) :=
  Ising2DLambda.NecSuf.KacWard.fiber_bijective
    (fun e : OrientedEdge L => (orientedSource e, directionNumber e))
    sourceDirection_bijective v

theorem selectedVertexPort_bijective_from_necSuf {L : ℕ} [NeZero L]
    (v : Vertex L) (P : Finset (Edge L)) :
    Set.BijOn directionNumber
      {e : OrientedEdge L | orientedSource e = v ∧ e.1 ∈ P}
      {d : ZMod 4 | ∃ e : OrientedEdge L,
        orientedSource e = v ∧ e.1 ∈ P ∧ directionNumber e = d} :=
  Ising2DLambda.NecSuf.KacWard.selected_fiber_bijective
    (fun e : OrientedEdge L => (orientedSource e, directionNumber e))
    sourceDirection_bijective.1 v (fun e => e.1 ∈ P)

end Ising2DLambda.KacWard
