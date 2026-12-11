/- 具体版が、必要十分版を向き付き辺・始点・終点・方向番号・反転・方向単位ベクトルへ適用して
得られることの導出。 -/
import Ising2DLambda.KacWard.LiftedNonbacktracking
import Ising2DLambda.NecSuf.KacWard.LiftedNonbacktracking

namespace Ising2DLambda.KacWard

theorem liftedAdjacentSteps_not_opposite_from_necSuf {L : ℕ} [NeZero L]
    (e f : OrientedEdge L) (hf : f ∈ nonbacktrackingSuccessors e) :
    orientedEdgeLatticeStep f ≠ -orientedEdgeLatticeStep e := by
  rw [orientedEdgeLatticeStep_eq_directionUnitVector,
    orientedEdgeLatticeStep_eq_directionUnitVector]
  exact NecSuf.KacWard.lifted_steps_do_not_reverse_necSuf
    orientedSource orientedTarget directionNumber reversal directionUnitVector
    (by decide) (fun d => by fin_cases d <;> decide)
    (fun e => by rcases e with ⟨edge, false | true⟩ <;> rfl)
    directionNumber_reversal
    (fun a b hsrc hdir => sourceDirection_bijective.1 (Prod.ext hsrc hdir))
    e f (Finset.mem_filter.mp hf).2.1 (Finset.mem_filter.mp hf).2.2

end Ising2DLambda.KacWard
