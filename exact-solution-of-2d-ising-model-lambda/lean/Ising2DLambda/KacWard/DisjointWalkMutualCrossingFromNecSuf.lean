/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.DisjointWalkMutualCrossing
import Ising2DLambda.NecSuf.KacWard.DisjointWalkMutualCrossing
import Ising2DLambda.KacWard.EvenEdgeChainIntersectionValueFromNecSuf

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.PartitionPolynomial Ising2DLambda.TransferMatrix

variable {L : ℕ} [NeZero L]

/-- 具体版の一行目が必要十分版 `mutualCrossing_parity` の特殊化として得られること。
通過の添字を歩道の添字、頂点を格子頂点、方向を方向番号に取る。 -/
theorem closedWalkMutualCrossingNumber_eq_vertexSum_from_necSuf {m n : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (η : Fin (n + 1) → OrientedEdge L) (hη : closedNonbacktrackingWalk η)
    (hdisjE : ∀ r s, (γ r).1 ≠ (η s).1) :
    (closedWalkMutualCrossingNumber γ hγ η hη : ZMod 2) =
      ∑ v, (walkHalfEdgeUse γ v 2 * walkHalfEdgeUse η v 3 +
        walkHalfEdgeUse γ v 1 * walkHalfEdgeUse η v 0) := by
  rw [closedWalkMutualCrossingNumber_eq_directionSum]
  exact Ising2DLambda.NecSuf.KacWard.mutualCrossing_parity
    (fun r => orientedTarget (γ r)) (fun s => orientedTarget (η s))
    (fun r => directionNumber (γ r)) (fun r => directionNumber (γ (closedWalkSuccessor r)))
    (fun s => directionNumber (η s)) (fun s => directionNumber (η (closedWalkSuccessor s)))
    (fun r s hv => passHalfEdges_disjoint γ hγ η hη hdisjE r s hv)

/-- 具体版 `closedWalkSupport_even` が必要十分版 `vertexHalfEdgeUse_four_directions` の
特殊化として得られること。頂点の四半辺の使用回数を台の辺係数へ書き換えたあと、
通過の添字を歩道の添字、頂点を入辺の終点、方向を方向番号に取って必要十分版を適用する。 -/
theorem closedWalkSupport_even_from_necSuf {m : ℕ} (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (hinj : Function.Injective fun k => (γ k).1)
    (i j : ZMod L) :
    horizontalChainCoefficient L (closedWalkSupport γ) i j +
        horizontalChainCoefficient L (closedWalkSupport γ) i (j - 1) +
      verticalChainCoefficient L (closedWalkSupport γ) i j +
        verticalChainCoefficient L (closedWalkSupport γ) (i - 1) j = 0 := by
  obtain ⟨h0, h1, h2, h3⟩ := walkHalfEdgeUse_coefficients γ hγ hinj i j
  rw [← h0, ← h1, ← h2, ← h3]
  have hfour := Ising2DLambda.NecSuf.KacWard.vertexHalfEdgeUse_four_directions
    (fun r => orientedTarget (γ r)) (fun r => directionNumber (γ r))
    (fun r => directionNumber (γ (closedWalkSuccessor r))) (i, j)
  exact hfour

/-- 具体版 `closedWalkMutualCrossingNumber_eq_intersection` が必要十分版
`mutualCrossing_eq_intersection_necSuf` の特殊化として得られること。座標の群を `ZMod L`、ずれを `1`、
台の係数を `horizontalChainCoefficient`・`verticalChainCoefficient`、半辺と係数の対応を
具体版の `walkHalfEdgeUse_coefficients` に取る。 -/
theorem closedWalkMutualCrossingNumber_eq_intersection_from_necSuf {m n : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (η : Fin (n + 1) → OrientedEdge L) (hη : closedNonbacktrackingWalk η)
    (hinjγ : Function.Injective fun k => (γ k).1)
    (hinjη : Function.Injective fun k => (η k).1)
    (hdisjE : ∀ r s, (γ r).1 ≠ (η s).1) :
    (closedWalkMutualCrossingNumber γ hγ η hη : ZMod 2) =
      evenEdgeChainIntersection L (closedWalkSupport γ) (closedWalkSupport η) := by
  rw [closedWalkMutualCrossingNumber_eq_directionSum]
  exact Ising2DLambda.NecSuf.KacWard.mutualCrossing_eq_intersection_necSuf
    (fun r => orientedTarget (γ r)) (fun s => orientedTarget (η s))
    (fun r => directionNumber (γ r)) (fun r => directionNumber (γ (closedWalkSuccessor r)))
    (fun s => directionNumber (η s)) (fun s => directionNumber (η (closedWalkSuccessor s)))
    (fun r s hv => passHalfEdges_disjoint γ hγ η hη hdisjE r s hv) 1
    (horizontalChainCoefficient L (closedWalkSupport γ))
    (verticalChainCoefficient L (closedWalkSupport γ))
    (horizontalChainCoefficient L (closedWalkSupport η))
    (verticalChainCoefficient L (closedWalkSupport η))
    (fun i j => (walkHalfEdgeUse_coefficients γ hγ hinjγ i j).2.2.1)
    (fun i j => (walkHalfEdgeUse_coefficients γ hγ hinjγ i j).2.1)
    (fun i j => (walkHalfEdgeUse_coefficients η hη hinjη i j).2.2.2)
    (fun i j => (walkHalfEdgeUse_coefficients η hη hinjη i j).1)

/-- 具体版 `closedWalkMutualCrossingNumber_eq_cutParity` の導出。第一の等号は上の導出、第二の等号は
`claim_even_edge_chain_intersection` の導出 `coefficientIntersection_eq_cutParity_from_necSuf` を、
台が偶辺鎖であること（`closedWalkSupport_even_from_necSuf`）へ当てて得る。 -/
theorem closedWalkMutualCrossingNumber_eq_cutParity_from_necSuf {m n : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (η : Fin (n + 1) → OrientedEdge L) (hη : closedNonbacktrackingWalk η)
    (hinjγ : Function.Injective fun k => (γ k).1)
    (hinjη : Function.Injective fun k => (η k).1)
    (hdisjE : ∀ r s, (γ r).1 ≠ (η s).1) :
    (closedWalkMutualCrossingNumber γ hγ η hη : ZMod 2) =
        evenEdgeChainIntersection L (closedWalkSupport γ) (closedWalkSupport η) ∧
      evenEdgeChainIntersection L (closedWalkSupport γ) (closedWalkSupport η) =
        (∑ i', horizontalChainCoefficient L (closedWalkSupport γ) i' (-1)) *
            (∑ j', verticalChainCoefficient L (closedWalkSupport η) (-1) j') +
          (∑ j', verticalChainCoefficient L (closedWalkSupport γ) (-1) j') *
            (∑ i', horizontalChainCoefficient L (closedWalkSupport η) i' (-1)) :=
  ⟨closedWalkMutualCrossingNumber_eq_intersection_from_necSuf γ hγ η hη hinjγ hinjη hdisjE,
    coefficientIntersection_eq_cutParity_from_necSuf _ _ _ _
      (closedWalkSupport_even_from_necSuf γ hγ hinjγ)
      (closedWalkSupport_even_from_necSuf η hη hinjη)⟩

end Ising2DLambda.KacWard
