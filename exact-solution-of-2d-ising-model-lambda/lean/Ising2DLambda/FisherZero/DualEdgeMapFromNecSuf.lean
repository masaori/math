/- 必要十分版を、座標 `ℤ/Lℤ`、ずらす量 `1`、辺の番号付け `edgeEquiv L` へ当てる。 -/
import Ising2DLambda.FisherZero.DualEdgeMap
import Ising2DLambda.NecSuf.FisherZero.DualEdgeMap

namespace Ising2DLambda.FisherZero

open Ising2DLambda.PartitionPolynomial Ising2DLambda.TransferMatrix

/-- 具体版の双対辺写像は、必要十分版の写像を `c = 1` と `edgeEquiv L` で読んだものである。 -/
theorem dualEdgeEquiv_eq_necSuf_map (L : ℕ) [NeZero L] :
    (dualEdgeEquiv L : Edge L → Edge L) = fun e =>
      edgeEquiv L (Ising2DLambda.NecSuf.FisherZero.dualCoord (1 : ZMod L) ((edgeEquiv L).symm e)) := by
  funext e
  rcases h : (edgeEquiv L).symm e with ⟨i, j⟩ | ⟨i, j⟩ <;>
    simp [dualEdgeEquiv, dualEdgeCoordinatesEquiv, Ising2DLambda.NecSuf.FisherZero.dualCoord, h]

theorem dualEdgeEquiv_bijective_from_necSuf (L : ℕ) [NeZero L] :
    Function.Bijective (dualEdgeEquiv L) := by
  rw [dualEdgeEquiv_eq_necSuf_map L]
  exact Ising2DLambda.NecSuf.FisherZero.dual_edge_map_bijective_necSuf (1 : ZMod L)
    (edgeEquiv L) (edgeEquiv L).symm (edgeEquiv L).symm_apply_apply (edgeEquiv L).apply_symm_apply

end Ising2DLambda.FisherZero
