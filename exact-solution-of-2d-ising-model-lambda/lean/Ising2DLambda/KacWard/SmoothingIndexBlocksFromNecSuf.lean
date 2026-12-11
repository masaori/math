/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.SmoothingIndexBlocks
import Ising2DLambda.NecSuf.KacWard.SmoothingIndexBlocks

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial

theorem smoothingIndexBlockA_from_necSuf {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (k l : Fin (m + 1)) :
    smoothingIndexBlockA γ hγ k l =
      Ising2DLambda.NecSuf.KacWard.smoothingIndexBlockA k l := by
  ext r
  change ((closedWalkTextIndex k).val < (closedWalkTextIndex r).val ∧
    (closedWalkTextIndex r).val ≤ (closedWalkTextIndex l).val) ↔ (k < r ∧ r ≤ l)
  rw [closedWalkTextIndex_lt_iff, closedWalkTextIndex_le_iff]

theorem smoothingIndexBlockB_from_necSuf {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (k l : Fin (m + 1)) :
    smoothingIndexBlockB γ hγ k l =
      Ising2DLambda.NecSuf.KacWard.smoothingIndexBlockB k l := by
  ext r
  change r ∉ smoothingIndexBlockA γ hγ k l ↔
    r ∉ Ising2DLambda.NecSuf.KacWard.smoothingIndexBlockA k l
  rw [smoothingIndexBlockA_from_necSuf]

/-- `smoothingIndexBlockB_membership` を必要十分版から導く（二つの区間を必要十分版の区間に書き換える）。 -/
theorem smoothingIndexBlockB_membership_from_necSuf {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (k l r : Fin (m + 1)) :
    r ∈ smoothingIndexBlockB γ hγ k l ↔ r ≤ k ∨ l < r := by
  rw [smoothingIndexBlockB_from_necSuf]
  exact Ising2DLambda.NecSuf.KacWard.smoothingIndexBlockB_membership k l r

/-- `smoothingIndexBlocks_partition` を必要十分版から導く。 -/
theorem smoothingIndexBlocks_partition_from_necSuf {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (k l r : Fin (m + 1)) :
    (r ∈ smoothingIndexBlockA γ hγ k l ∧ r ∉ smoothingIndexBlockB γ hγ k l) ∨
      (r ∉ smoothingIndexBlockA γ hγ k l ∧ r ∈ smoothingIndexBlockB γ hγ k l) := by
  rw [smoothingIndexBlockA_from_necSuf, smoothingIndexBlockB_from_necSuf]
  exact Ising2DLambda.NecSuf.KacWard.smoothingIndexBlocks_partition k l r

/-- `smoothingIndexBlocks_nonempty` を必要十分版から導く。 -/
theorem smoothingIndexBlocks_nonempty_from_necSuf {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    {k l : Fin (m + 1)} (hkl : k < l) :
    l ∈ smoothingIndexBlockA γ hγ k l ∧ k ∈ smoothingIndexBlockB γ hγ k l := by
  rw [smoothingIndexBlockA_from_necSuf, smoothingIndexBlockB_from_necSuf]
  exact Ising2DLambda.NecSuf.KacWard.smoothingIndexBlocks_nonempty hkl

end Ising2DLambda.KacWard
