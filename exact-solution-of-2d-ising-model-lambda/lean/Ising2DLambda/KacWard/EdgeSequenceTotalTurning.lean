import Ising2DLambda.KacWard.ClosedNonbacktrackingWalk
import Ising2DLambda.KacWard.StepTurning

open scoped BigOperators

namespace Ising2DLambda.KacWard

/-- `def_total_turning`。実際の向き付き辺列の隣接二辺の回転数を足す。 -/
def edgeSequenceTotalTurning {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L) : ℤ :=
  ∑ k : Fin m, stepTurning (γ (Fin.castSucc k)) (γ (Fin.succ k))

theorem edgeSequenceTotalTurning_eq {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L) :
    edgeSequenceTotalTurning γ =
      ∑ k : Fin m, stepTurning (γ (Fin.castSucc k)) (γ (Fin.succ k)) := rfl

/-- `def_total_turning` の和を、本文どおり整数の添字 `k` を走らせて読む。辺列を自然数の添字の列
`E` の始めの `m+1` 項として与えると、`t = Σ_{k<m} τ(E_k, E_{k+1})` である。 -/
theorem edgeSequenceTotalTurning_eq_sum_range {L : ℕ} (m : ℕ) (E : ℕ → OrientedEdge L) :
    edgeSequenceTotalTurning (fun j : Fin (m + 1) => E j.val) =
      ∑ k ∈ Finset.range m, stepTurning (E k) (E (k + 1)) :=
  Fin.sum_univ_eq_sum_range (fun k => stepTurning (E k) (E (k + 1))) m

end Ising2DLambda.KacWard
