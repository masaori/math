/- 退避: 本文の主定理の閉包に入らない「境界鎖と係数が一致する閉歩道の巻き付きは零である」を参照用ノートへ移したため、Ising2DLambda/KacWard/WalkEqualsCellBoundary.lean から退避した（使っていた非公開の補題 walkWeight_sum・cellSetWeight_sum は元のファイルに残る）。ビルドの対象ではない。 -/
import Ising2DLambda.KacWard.WalkEqualsCellBoundary

namespace Ising2DLambda.KacWard

theorem walk_boundary_winding_zero (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (S : Finset (ZMod L × ZMod L))
    (_hclosed : closedNonbacktrackingWalk γ)
    (hcoeff : ∀ edge : Edge L, walkEdgeCoefficient γ edge =
      cellSetEdgeCoefficient L S edge) :
    horizontalDirectedWindingNumber γ = 0 ∧
      verticalDirectedWindingNumber γ = 0 := by
  constructor
  · let weight : Edge L → ℤ := fun edge => (horizontalSeamParity (edge, false) : ℤ)
    have hw (e : OrientedEdge L) :
        (1 - 2 * (e.2.toNat : ℤ)) * weight e.1 = horizontalSeamContribution e := by
      simp [weight, horizontalSeamContribution, horizontalSeamParity, mul_comm]
    calc
      horizontalDirectedWindingNumber γ
          = ∑ k : Fin (m + 1),
              (1 - 2 * ((γ k).2.toNat : ℤ)) * weight (γ k).1 := by
                change ∑ k : Fin (m + 1), horizontalSeamContribution (γ k) = _
                apply Finset.sum_congr rfl
                intro k _
                exact (hw (γ k)).symm
      _ = ∑ edge : Edge L, walkEdgeCoefficient γ edge * weight edge :=
            walkWeight_sum γ weight
      _ = ∑ edge : Edge L, cellSetEdgeCoefficient L S edge * weight edge := by
            apply Finset.sum_congr rfl
            intro edge _
            rw [hcoeff edge]
      _ = cellSetBoundaryEvaluation L S horizontalSeamContribution := by
            rw [← cellSetWeight_sum L S weight]
            congr 1
            funext e
            exact hw e
      _ = 0 := cellSetBoundary_horizontalSeam_sum_zero L S
  · let weight : Edge L → ℤ := fun edge => (verticalSeamParity (edge, false) : ℤ)
    have hw (e : OrientedEdge L) :
        (1 - 2 * (e.2.toNat : ℤ)) * weight e.1 = verticalSeamContribution e := by
      simp [weight, verticalSeamContribution, verticalSeamParity, mul_comm]
    calc
      verticalDirectedWindingNumber γ
          = ∑ k : Fin (m + 1),
              (1 - 2 * ((γ k).2.toNat : ℤ)) * weight (γ k).1 := by
                change ∑ k : Fin (m + 1), verticalSeamContribution (γ k) = _
                apply Finset.sum_congr rfl
                intro k _
                exact (hw (γ k)).symm
      _ = ∑ edge : Edge L, walkEdgeCoefficient γ edge * weight edge :=
            walkWeight_sum γ weight
      _ = ∑ edge : Edge L, cellSetEdgeCoefficient L S edge * weight edge := by
            apply Finset.sum_congr rfl
            intro edge _
            rw [hcoeff edge]
      _ = cellSetBoundaryEvaluation L S verticalSeamContribution := by
            rw [← cellSetWeight_sum L S weight]
            congr 1
            funext e
            exact hw e
      _ = 0 := cellSetBoundary_verticalSeam_sum_zero L S

end Ising2DLambda.KacWard
