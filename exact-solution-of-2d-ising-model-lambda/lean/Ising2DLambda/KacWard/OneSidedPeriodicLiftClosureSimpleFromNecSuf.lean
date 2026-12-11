/- 実際の閉歩道から作った一側閉包の単純性を、必要十分版（線形順序可換環 `R` の上）を `R = ℤ` へ
特殊化して得る導出。必要十分版が仮定で受ける引用先の主張は、具体版の同じ主張が与える。 -/
import Ising2DLambda.KacWard.OneSidedPeriodicLiftClosureSimpleFromWalk
import Ising2DLambda.KacWard.WindingParallelStaircaseFromNecSuf
import Ising2DLambda.NecSuf.KacWard.OneSidedPeriodicLiftClosureSimple

namespace Ising2DLambda.KacWard

/-- `claim_one_sided_periodic_lift_closure_simple` を必要十分版から導いたもの。 -/
theorem oneSidedPeriodicLiftClosureFromWalk_injective_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hcontact : contactPairCount γ hγ = 0)
    (hwind : (horizontalDirectedWindingNumber γ,
      verticalDirectedWindingNumber γ) ≠ (0, 0))
    (k₀ : ℤ)
    (hmax : ∀ i : ℕ,
      windingTransverseCoordinateFromWalk γ (periodicPlaneLiftFromWalk γ (k₀ + i)) ≤
        windingTransverseCoordinateFromWalk γ (periodicPlaneLiftFromWalk γ k₀))
    (t c : ℕ) (ht : 0 < t) (hc : 0 < c) :
    let wh := horizontalDirectedWindingNumber γ
    let wv := verticalDirectedWindingNumber γ
    let S := periodicPlaneLiftFromWalk γ k₀
    let b := t * (wh.natAbs + wv.natAbs)
    let n := L * wh.natAbs + L * wv.natAbs
    let period := fun i : ℕ => periodicPlaneLiftFromWalk γ (k₀ + i)
    let upper := iteratedTransverseStaircase wh wv (S + c • windingShift L wv wh)
    let parallel := oneSidedParallelReturn L wh wv (S + t • (wh, -wv)) c
    let lower := iteratedTransverseStaircase wh wv S
    ∀ i < c * (m + 1) + 2 * b + c * n,
      ∀ j < c * (m + 1) + 2 * b + c * n,
        oneSidedPeriodicLiftClosure period upper parallel lower
            (c * (m + 1)) b (c * n) i =
          oneSidedPeriodicLiftClosure period upper parallel lower
            (c * (m + 1)) b (c * n) j → i = j := by
  dsimp only
  set wh := horizontalDirectedWindingNumber γ with hwh
  set wv := verticalDirectedWindingNumber γ with hwv
  have hκ := windingTransverseCoordinate_eq_necSuf wh wv
  have hpar := windingParallelCoordinate_eq_necSuf wv wh
  have hN : 0 < wh.natAbs + wv.natAbs := by
    by_contra h
    have hh : wh = 0 := Int.natAbs_eq_zero.mp (by omega)
    have hv : wv = 0 := Int.natAbs_eq_zero.mp (by omega)
    exact hwind (by rw [hh, hv])
  have hn : 0 < L * wh.natAbs + L * wv.natAbs := by
    have hL := NeZero.pos L
    rcases Nat.eq_zero_or_pos wh.natAbs with h | h
    · have : 0 < wv.natAbs := by omega
      have := Nat.mul_pos hL this
      omega
    · have := Nat.mul_pos hL h
      omega
  -- 周期の並進（`def_periodic_plane_lift`）
  have htranslate : ∀ k a : ℤ, periodicPlaneLiftFromWalk γ (k + a * ((m + 1 : ℕ) : ℤ)) =
      periodicPlaneLiftFromWalk γ k + a • ((L : ℤ) * wv, (L : ℤ) * wh) :=
    fun k a => periodicPlaneLift_translate (m + 1) L (by omega) (planeLiftIntegerBase γ) wv wh k a
  -- 基点の横断座標の最大
  have hmax' : ∀ i : ℕ, NecSuf.KacWard.transverseCoordinateOf wh wv
      (periodicPlaneLiftFromWalk γ (k₀ + i)) ≤
      NecSuf.KacWard.transverseCoordinateOf wh wv (periodicPlaneLiftFromWalk γ k₀) := by
    intro i
    rw [← hκ]
    exact hmax i
  -- 反復横断階段の定義の値（始点・基点の並進・`b` 歩目）
  have hT0 : ∀ X, iteratedTransverseStaircase wh wv X 0 = X := by
    intro X
    simp [iteratedTransverseStaircase, iteratedStaircase, windingTransverseStaircase_zero]
  have hTtranslate : ∀ X i, iteratedTransverseStaircase wh wv X i =
      X + iteratedTransverseStaircase wh wv 0 i := by
    intro X i
    simp only [iteratedTransverseStaircase, iteratedStaircase, zero_add]
    abel
  have hTb : ∀ X, iteratedTransverseStaircase wh wv X (t * (wh.natAbs + wv.natAbs)) =
      X + t • ((wh, -wv) : ℤ × ℤ) := by
    intro X
    have hdiv : t * (wh.natAbs + wv.natAbs) / (wh.natAbs + wv.natAbs) = t :=
      Nat.mul_div_cancel t hN
    have hmod : t * (wh.natAbs + wv.natAbs) % (wh.natAbs + wv.natAbs) = 0 :=
      Nat.mul_mod_left t _
    simp only [iteratedTransverseStaircase, iteratedStaircase, hdiv, hmod,
      windingTransverseStaircase_zero, add_zero]
  -- 引用先の主張
  have hTinc : ∀ X i, NecSuf.KacWard.transverseCoordinateOf wh wv
      (iteratedTransverseStaircase wh wv X i) <
      NecSuf.KacWard.transverseCoordinateOf wh wv (iteratedTransverseStaircase wh wv X (i + 1)) := by
    intro X i
    rw [← hκ]
    exact (iteratedTransverseStaircase_lower_bound wh wv X hwind).2.1 i
  have hbandTop : ∀ X K, (∀ k, NecSuf.KacWard.transverseCoordinateOf wh wv
      (periodicPlaneLiftFromWalk γ k) ≤ K) →
      K ≤ NecSuf.KacWard.transverseCoordinateOf wh wv X →
      ∀ j, 0 < j → j ≤ t * (wh.natAbs + wv.natAbs) →
      ∀ k, iteratedTransverseStaircase wh wv X j ≠ periodicPlaneLiftFromWalk γ k := by
    intro X K hall hK j hj hjb k
    rw [← hκ] at hall hK
    have hupper : ∀ r : ℤ, 0 ≤ r → r < ((m + 1 : ℕ) : ℤ) →
        windingTransverseCoordinate wh wv (planeLiftIntegerBase γ r) ≤ K := by
      intro r hr0 hr1
      have h := periodicPlaneLift_transverseCoordinate_eq_base (m + 1) L
        (planeLiftIntegerBase γ) wv wh r
      rw [Int.emod_eq_of_lt hr0 hr1] at h
      rw [← h]
      exact hall r
    have ht1 : 1 ≤ t := by
      rcases Nat.eq_zero_or_pos t with h0 | h0
      · subst h0
        omega
      · exact h0
    exact iteratedTransverseStaircase_ne_periodicPlaneLift_of_band_top (m + 1) L
      (planeLiftIntegerBase γ) wv wh X K hwind hK (by omega) hupper t j ht1 hj hjb k
  have hseparated : ∀ X Y, |wh * wv| < |NecSuf.KacWard.parallelCoordinateOf wv wh X -
      NecSuf.KacWard.parallelCoordinateOf wv wh Y| →
      ∀ i j, i ≤ t * (wh.natAbs + wv.natAbs) → j ≤ t * (wh.natAbs + wv.natAbs) →
      iteratedTransverseStaircase wh wv X i ≠ iteratedTransverseStaircase wh wv Y j := by
    intro X Y hXY i j hi hj
    rw [← hpar] at hXY
    exact parallelSeparatedIteratedTransverseStaircases_ne wh wv hwind X Y t t i j ht ht hi hj hXY
  have hpathInc : ∀ i < L * wh.natAbs + L * wv.natAbs,
      NecSuf.KacWard.parallelCoordinateOf wv wh (windingParallelStaircase L wh wv i) <
      NecSuf.KacWard.parallelCoordinateOf wv wh (windingParallelStaircase L wh wv (i + 1)) := by
    intro i hi
    rw [← hpar]
    exact (windingParallelStaircase_step_increase L wh wv i hi).2
  have hpathWidth : ∀ i ≤ L * wh.natAbs + L * wv.natAbs,
      NecSuf.KacWard.transverseCoordinateOf wh wv (windingParallelStaircase L wh wv i) ≤ 0 := by
    intro i hi
    rw [← hκ]
    have h := (windingParallelStaircase_transverse_width_bound L wh wv (0, 0) i hi).1.2
    simpa using h
  exact NecSuf.KacWard.one_sided_closure_point_injective_necSuf wh wv hwind L (NeZero.pos L)
    (periodicPlaneLiftFromWalk γ) (m + 1) (by omega) htranslate
    (periodicPlaneLiftFromWalk_injective γ hγ hcontact hwind) k₀ hmax'
    (iteratedTransverseStaircase wh wv) t (t * (wh.natAbs + wv.natAbs))
    hT0 hTtranslate hTb hTinc hbandTop hseparated
    (windingParallelStaircase L wh wv) (L * wh.natAbs + L * wv.natAbs) hn
    (windingParallelStaircase_zero L wh wv) (windingParallelStaircase_end L wh wv)
    hpathInc hpathWidth c ht hc

end Ising2DLambda.KacWard
