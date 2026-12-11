import Ising2DLambda.KacWard.LocalPairingCrossingCount
import Ising2DLambda.KacWard.LocalPairingSignedSumFromNecSuf
import Ising2DLambda.KacWard.LocalPairingTaggedMatchingCorrespondenceFromNecSuf
import Ising2DLambda.NecSuf.KacWard.LocalPairingCrossingCount

/-!
具体版 `shortPairCrossingNumber_eq_localPairingCrossingCount` を、必要十分版を半辺 `OrientedEdge L`・
頂点 `Vertex L`・対の集合 `t`・頂点 `orientedSource p.1`・横断 `shortPairsTransverse`・
頂点の数 `localPairingCrossingIndicator` に特殊化して得る導出版と、それを使った
`claim_local_pairing_signed_sum` の二つ目の等式の導出版。
-/

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.AlgebraicEigenvalue Ising2DLambda.PartitionPolynomial
  Ising2DLambda.TransferMatrix Ising2DLambda.FisherZero
open scoped Classical

variable {L : ℕ} [NeZero L]

/-- 方向は全単射 `portEquiv` の方向番号を `ZMod 4` へ送ったものである。 -/
theorem portDirection_portEquiv (h : OrientedEdge L) :
    Ising2DLambda.NecSuf.KacWard.portDirection portEquiv h = directionNumber h := by
  unfold Ising2DLambda.NecSuf.KacWard.portDirection
  rw [portEquiv_apply]
  exact Equiv.apply_symm_apply _ _

/-- 短い対どうしの横断は、必要十分版の横断を半辺 `OrientedEdge L`・`portEquiv`・反転・終点・一歩の回転数に
取ったものである（`def_nonbacktracking_successors` と `def_direction_axis` を開く）。 -/
theorem shortPairsTransverse_iff_portTransverse (p q : OrientedEdge L × OrientedEdge L) :
    shortPairsTransverse p q ↔
      Ising2DLambda.NecSuf.KacWard.portTransverse portEquiv reversal orientedTarget stepTurning p q := by
  unfold shortPairsTransverse edgeTransverseCrossing Ising2DLambda.NecSuf.KacWard.portTransverse
  simp only [nonbacktrackingSuccessors, Finset.mem_filter, Finset.mem_univ, true_and,
    portDirection_portEquiv, portEquiv_apply]
  rfl

theorem shortPairCrossingNumber_eq_localPairingCrossingCount_from_necSuf {z : Qbar}
    {s : SpinStructure} {D : PerfectMatching (OrientedEdge L)}
    {t : Finset (OrientedEdge L × OrientedEdge L)} (P : Finset (Edge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (hP : taggedComplementEdges D t = P)
    (κ : Vertex L → Fin 4 → Fin 4) (hκ : κ ∈ vertexLocalPairingChoices P)
    (hmate : ∀ v i, i ∈ selectedPortNumbers P v →
      perfectMatchingMate D (portEquiv.symm (v, i)) = portEquiv.symm (v, κ v i)) :
    shortPairCrossingNumber t = localPairingCrossingCount P κ := by
  subst hP
  obtain ⟨hLong, hShort⟩ := taggedMatching_nonzero_term_support z s D t hterm
  unfold shortPairCrossingNumber localPairingCrossingCount
  rw [Finset.filter_congr (fun pq _ => and_congr_right_iff.mpr
    (fun _ => shortPairsTransverse_iff_portTransverse pq.1 pq.2))]
  exact Ising2DLambda.NecSuf.KacWard.port_crossing_pair_count_eq_indicator_sum portEquiv reversal
    orientedTarget stepTurning t (selectedPortNumbers (taggedComplementEdges D t)) κ
    (perfectMatchingMate D)
    -- 反転の終点は元の始点（`def_edge_reversal`）
    (fun h => orientedTarget_reversal h)
    -- 反転は対合（`claim_reversal_is_involution`）
    (fun h => reversal_involutive h)
    -- 反転の方向は二つ進む（`claim_reversal_direction_shift`）
    (fun h => by rw [portDirection_portEquiv, portDirection_portEquiv, directionNumber_reversal])
    -- 非後退な接続では回転数零と方向の一致は同値
    (fun e f h₁ h₂ => by
      rw [portDirection_portEquiv, portDirection_portEquiv]
      exact stepTurning_eq_zero_iff e f
        (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h₁, h₂⟩))
    ((vertexLocalPairingChoices_mem_iff _ κ).mp hκ)
    -- 短い対は相手の組
    (fun p hp => by
      have hpD := Finset.mem_filter.mp (ht hp)
      exact perfectMatchingMate_eq_of_pair D p.1 p.2 hpD.2.1.ne' hpD.2.2)
    -- 短い対の第一成分の方向番号は選ばれている（`claim_tagged_matching_complement_endpoint`）
    (fun p hp => (base_mem_iff_port_selected _ p.1).mp
      ((complement_iff_short_endpoint D t ht hLong p.1).mpr ⟨p, hp, Or.inl rfl⟩))
    hmate hShort
    -- 選んだ半辺を含む短い対は一つだけ（`claim_tagged_matching_local_pairs`）
    (fun v i hi => (taggedMatching_local_pair_unique z s D t ht hterm v _).mp
      ⟨(mem_selectedPortNumbers_iff _ v i).mp hi, orientedSource_portEquiv_symm v i⟩)

theorem nonzeroTaggedMatchings_signed_crossing_sum_eq_one_from_necSuf (z : Qbar)
    (hz : z ^ (4 : ℕ) = -1) (s : SpinStructure) (P : Finset (Edge L))
    (hP : IsEvenEdgeSubset L P) :
    ∑ x ∈ nonzeroTaggedMatchings z s P, (-1 : ℤ) ^ shortPairCrossingNumber x.2 = 1 := by
  rw [nonzeroTaggedMatchings_sum_eq_localPairing_sum_from_necSuf z hz s P _
    (fun κ => (-1 : ℤ) ^ localPairingCrossingCount P κ)]
  · exact localPairingFamilies_signed_sum_eq_one_from_necSuf P hP
  · intro κ hκ
    obtain ⟨_, ht, hterm, hP'⟩ :=
      Finset.mem_filter.mp (localPairingTaggedMatching_mem z hz s P κ hκ)
    rw [shortPairCrossingNumber_eq_localPairingCrossingCount_from_necSuf P ht hterm hP' κ hκ
      (localPairingTaggedMatching_mate P κ hκ)]

end Ising2DLambda.KacWard
