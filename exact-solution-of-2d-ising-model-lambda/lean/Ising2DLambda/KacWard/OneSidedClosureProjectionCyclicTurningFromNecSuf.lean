/-
具体版が必要十分版の特殊化として得られることの導出。

必要十分版 `translated_injective_path_whitney_turning_necSuf` の点の型を ℤ × ℤ、添字を `N` 未満の自然数、
閉包を実際の一側閉包 `W`、持ち上げを射影辺列の平面への再持ち上げ、
離散 Whitney の結論を実際の閉歩道についての具体版 `vertexSimpleWalk_cyclicTotalTurning_four` に取ると、
具体版 `oneSidedClosureProjection_cyclicTurning` と同じ主張を得る。
-/
import Ising2DLambda.KacWard.OneSidedClosureProjectionCyclicTurning
import Ising2DLambda.NecSuf.KacWard.OneSidedClosureProjectionCyclicTurning

namespace Ising2DLambda.KacWard

/-- `claim_one_sided_closure_projection_cyclic_turning` を必要十分版から導く。 -/
theorem oneSidedClosureProjection_cyclicTurning_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hcontact : contactPairCount γ hγ = 0)
    (hwind : (horizontalDirectedWindingNumber γ,
      verticalDirectedWindingNumber γ) ≠ (0, 0))
    (k₀ : ℤ)
    (hmax : ∀ i : ℕ, i < m + 1 →
      windingTransverseCoordinateFromWalk γ (periodicPlaneLiftFromWalk γ i) ≤
        windingTransverseCoordinateFromWalk γ (periodicPlaneLiftFromWalk γ k₀)) :
    ∀ t c : ℕ, 0 < t → 0 < c →
      let W := oneSidedClosurePoint (m + 1) L (planeLiftIntegerBase γ)
        (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) k₀ t c
      let N := oneSidedClosureLength (m + 1) L
        (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) t c
      let Γ : Fin (N - 1 + 1) → OrientedEdge L := fun j =>
        projectedUnitStep L (W j.val) (W (j.val + 1) - W j.val)
      ∃ hΓ : closedNonbacktrackingWalk Γ,
        cyclicTotalTurning Γ hΓ = 4 ∨ cyclicTotalTurning Γ hΓ = -4 := by
  have hsimple := oneSidedClosurePointFromWalk_injective γ hγ hcontact hwind k₀ hmax
  have hprojection :=
    oneSidedClosureProjectionFromWalk_closedNonbacktracking_of_point_injective
      γ hγ hwind k₀ hsimple
  have hzero := oneSidedClosureProjectionFromWalk_winding_zero_of_projection
    γ hγ hwind k₀ hprojection
  intro t c ht hc
  have hz := hzero t c ht hc
  have hs := hsimple t c ht hc
  dsimp only at hz hs ⊢
  obtain ⟨hΓ, hv, hh⟩ := hz
  refine ⟨hΓ, ?_⟩
  let W := oneSidedClosurePoint (m + 1) L (planeLiftIntegerBase γ)
    (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) k₀ t c
  let N := oneSidedClosureLength (m + 1) L
    (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) t c
  have hsum : 0 < (horizontalDirectedWindingNumber γ).natAbs +
      (verticalDirectedWindingNumber γ).natAbs := by
    by_contra h
    have hh0 : horizontalDirectedWindingNumber γ = 0 :=
      Int.natAbs_eq_zero.mp (by omega)
    have hv0 : verticalDirectedWindingNumber γ = 0 :=
      Int.natAbs_eq_zero.mp (by omega)
    exact hwind (Prod.ext hh0 hv0)
  have hN : N - 1 + 1 = N := by
    dsimp [N, oneSidedClosureLength]
    have hb := Nat.mul_pos ht hsum
    omega
  -- 射影の平面持ち上げは閉包点列の平行移動である
  have htranslation := (projectedPlaneCycleLift_translation_and_winding_zero_ofWalk L (N - 1) W
    (by rw [hN]; exact oneSidedClosureFromWalk_closed γ k₀ t c hc)
    (by
      intro j hj
      exact oneSidedClosureFromWalk_unit_steps γ hγ hwind k₀ t c ht hc j (by omega))
    hΓ).1
  apply Ising2DLambda.NecSuf.KacWard.translated_injective_path_whitney_turning_necSuf
    (Set.univ : Set (Fin (N - 1 + 1))) (fun i => W i.val)
    (fun i => planeLift (fun j : Fin (N - 1 + 1) =>
      projectedUnitStep L (W j.val) (W (j.val + 1) - W j.val)) i.castSucc)
    (planeLift (fun j : Fin (N - 1 + 1) =>
      projectedUnitStep L (W j.val) (W (j.val + 1) - W j.val)) 0 - W 0)
  · intro i _ j _ hij
    exact Fin.ext (hs i.val (by omega) j.val (by omega) hij)
  · intro i _
    rw [htranslation i.castSucc]
    simp only [Fin.val_castSucc]
    abel
  · intro hlift
    exact vertexSimpleWalk_cyclicTotalTurning_four _ hΓ hh hv
      (fun i j hij => hlift (Set.mem_univ i) (Set.mem_univ j) hij)

end Ising2DLambda.KacWard
