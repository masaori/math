/-
具体版が必要十分版の特殊化として得られることの導出。

閉じた列を平面持ち上げの頂点の代表の座標、一歩の差を格子歩の成分、
周期の補正を切断線の寄与に取る。
-/
import Ising2DLambda.KacWard.ClosedWalkPlaneDisplacement
import Ising2DLambda.NecSuf.KacWard.ClosedWalkPlaneDisplacement

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial

/-- `claim_closed_walk_plane_displacement` を、必要十分版の「閉じた列の代表の差の総和」へ
平面持ち上げの代表の座標・格子歩の成分・切断線の寄与を渡して得る。 -/
theorem closedWalk_planeDisplacement_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) :
    (∑ k : Fin (m + 1), (orientedEdgeLatticeStep (γ k)).1 =
        (L : ℤ) * verticalDirectedWindingNumber γ) ∧
    (∑ k : Fin (m + 1), (orientedEdgeLatticeStep (γ k)).2 =
        (L : ℤ) * horizontalDirectedWindingNumber γ) := by
  have hclose : planeLiftVertex γ (Fin.last (m + 1)) = planeLiftVertex γ 0 := by
    change orientedTarget (γ (Fin.last m)) = orientedSource (γ 0)
    exact (Finset.mem_filter.mp hγ.2).2.1
  have hrow (k : Fin (m + 1)) :
      residueRepresentative L (planeLiftVertex γ k.succ).1 -
          residueRepresentative L (planeLiftVertex γ k.castSucc).1 =
        (orientedEdgeLatticeStep (γ k)).1 -
          (L : ℤ) * ((verticalSeamParity (γ k) : ℤ) *
            (1 - 2 * ((γ k).2.toNat : ℤ))) := by
    rw [planeLiftVertex_succ_source γ hγ.1 k]
    change residueRepresentative L (orientedTarget (γ k)).1 -
      residueRepresentative L (orientedSource (γ k)).1 = _
    have h := congrArg Prod.fst (edge_representative_displacement L (γ k))
    simpa only [mul_assoc] using h
  have hcol (k : Fin (m + 1)) :
      residueRepresentative L (planeLiftVertex γ k.succ).2 -
          residueRepresentative L (planeLiftVertex γ k.castSucc).2 =
        (orientedEdgeLatticeStep (γ k)).2 -
          (L : ℤ) * ((horizontalSeamParity (γ k) : ℤ) *
            (1 - 2 * ((γ k).2.toNat : ℤ))) := by
    rw [planeLiftVertex_succ_source γ hγ.1 k]
    change residueRepresentative L (orientedTarget (γ k)).2 -
      residueRepresentative L (orientedSource (γ k)).2 = _
    have h := congrArg Prod.snd (edge_representative_displacement L (γ k))
    simpa only [mul_assoc] using h
  constructor
  · have h := Ising2DLambda.NecSuf.KacWard.closed_sequence_displacement_sum
      (m + 1) (L : ℤ)
      (fun k => residueRepresentative L (planeLiftVertex γ k).1)
      (fun k => (orientedEdgeLatticeStep (γ k)).1)
      (fun k => (verticalSeamParity (γ k) : ℤ) *
        (1 - 2 * ((γ k).2.toNat : ℤ)))
      (congrArg (fun p => residueRepresentative L p.1) hclose) hrow
    simpa only [verticalDirectedWindingNumber] using h
  · have h := Ising2DLambda.NecSuf.KacWard.closed_sequence_displacement_sum
      (m + 1) (L : ℤ)
      (fun k => residueRepresentative L (planeLiftVertex γ k).2)
      (fun k => (orientedEdgeLatticeStep (γ k)).2)
      (fun k => (horizontalSeamParity (γ k) : ℤ) *
        (1 - 2 * ((γ k).2.toNat : ℤ)))
      (congrArg (fun p => residueRepresentative L p.2) hclose) hcol
    simpa only [horizontalDirectedWindingNumber] using h

end Ising2DLambda.KacWard
