/- 具体版が必要十分版の整数格子上の反復階段と周期持ち上げへの特殊化であることの導出。 -/
import Ising2DLambda.KacWard.StaircaseFromBandTopAvoidsPeriodicPlaneLift
import Ising2DLambda.NecSuf.KacWard.StaircaseAboveUpperAvoidsFamily

namespace Ising2DLambda.KacWard

/-- `claim_staircase_from_band_top_meets_lift_only_at_base` を必要十分版から導いたもの。 -/
theorem iteratedTransverseStaircase_ne_periodicPlaneLift_of_band_top_from_necSuf
    (m L : ℕ) (base : ℤ → ℤ × ℤ) (wv wh : ℤ) (Q : ℤ × ℤ) (Kmax : ℤ)
    (hwind : (wh, wv) ≠ (0, 0))
    (hbase : Kmax ≤ windingTransverseCoordinate wh wv Q)
    (hm : 0 < m)
    (hupper : ∀ r : ℤ, 0 ≤ r → r < (m : ℤ) →
      windingTransverseCoordinate wh wv (base r) ≤ Kmax)
    (t s : ℕ) (ht : 1 ≤ t) (hs : 1 ≤ s)
    (hsle : s ≤ t * (wh.natAbs + wv.natAbs)) (k : ℤ) :
    iteratedTransverseStaircase wh wv Q s ≠ periodicPlaneLift m base L wv wh k :=
  NecSuf.KacWard.staircase_above_upper_avoids_family_necSuf
    (iteratedTransverseStaircase wh wv Q) (fun k : ℤ => periodicPlaneLift m base L wv wh k)
    (windingTransverseCoordinate wh wv) Q Kmax hbase
    (iteratedTransverseStaircase_lower_bound wh wv Q hwind).2.2.1
    (fun k => periodicPlaneLift_transverseCoordinate_le_of_period_le
      m L hm base wv wh Kmax hupper k) s hs k

end Ising2DLambda.KacWard
