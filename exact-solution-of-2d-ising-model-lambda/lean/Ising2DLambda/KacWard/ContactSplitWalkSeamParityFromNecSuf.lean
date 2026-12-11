/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.ContactSplitWalkSeamParity
import Ising2DLambda.NecSuf.KacWard.SmoothingSplitWalkSeamParity

namespace Ising2DLambda.KacWard

open Finset

variable {L m : ℕ}

/-- 「接触点で分けた二本の閉歩道の切断線偶奇の和は元の切断線偶奇に等しい」の具体版
`closedWalk_contact_split_seam_parity` が、必要十分版 `split_position_reading_pair_necSuf` の特殊化として
得られること。具体版の段（二本の位置の和を位置の写像の像の上の和へ移し、像が `A` と補集合であることから
互いに素な有限和の分割で全体の和にし、両成分を二で割った余りで読む）は平滑化の場合と同じなので、
同じ必要十分版を、添字を `Fin (m + 1)`、`A` を `def_smoothing_index_blocks` の `A`、位置の写像を
`smoothedSplitIndexA`・`smoothedSplitIndexB`、値を ℕ、読み取りを二で割った余りに取って適用する。 -/
theorem closedWalk_contact_split_seam_parity_from_necSuf (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) {k l : Fin (m + 1)} (hkl : k < l) :
    (((edgeSequenceSeamParities (List.ofFn (smoothedSplitWalkA γ hγ k l))).1
          + (edgeSequenceSeamParities (List.ofFn (smoothedSplitWalkB γ hγ k l))).1) % 2,
      ((edgeSequenceSeamParities (List.ofFn (smoothedSplitWalkA γ hγ k l))).2
          + (edgeSequenceSeamParities (List.ofFn (smoothedSplitWalkB γ hγ k l))).2) % 2)
      = edgeSequenceSeamParities (List.ofFn γ) := by
  classical
  simp only [edgeSequenceSeamParities, List.map_ofFn, List.sum_ofFn, Function.comp_apply,
    smoothedSplitWalkA_apply, smoothedSplitWalkB_apply]
  rw [← Nat.add_mod, ← Nat.add_mod]
  exact Ising2DLambda.NecSuf.KacWard.split_position_reading_pair_necSuf
    (univ.filter (fun r => r ∈ smoothingIndexBlockA γ hγ k l))
    (fun r => horizontalSeamParity (γ r)) (fun r => verticalSeamParity (γ r)) (· % 2)
    (smoothedSplitIndexA k l) (smoothedSplitIndexB k l)
    (smoothedSplitIndexA_injective hkl) (smoothedSplitIndexB_injective hkl)
    (smoothedSplitIndexA_image γ hγ hkl) (smoothedSplitIndexB_image γ hγ hkl)

end Ising2DLambda.KacWard
