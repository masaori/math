/- 具体版が必要十分版の平行階段への特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.ParallelStaircaseTransverseWidth
import Ising2DLambda.NecSuf.KacWard.ParallelStaircaseTransverseWidth

namespace Ising2DLambda.KacWard

/-- 平行階段は、必要十分版の順序付き二段階階段に二つの単位歩を入れたもの（定義の展開）。 -/
lemma windingParallelStaircase_eq_necSuf (L : ℕ) (wh wv : ℤ) (s : ℕ) :
    windingParallelStaircase L wh wv s =
      NecSuf.KacWard.orderedTwoPhaseStaircase (0 < wh * wv) (L * wh.natAbs) (L * wv.natAbs)
        (0, Int.sign wh) (Int.sign wv, 0) s := rfl

/-- 積が正の場合の二つの歩の横断座標と幅（`def_winding_transverse_coordinate` と符号の定義）。 -/
lemma windingParallelStaircase_order_values (L : ℕ) (wh wv : ℤ) (h : 0 < wh * wv) :
    0 ≤ wv * Int.sign wh ∧ 0 ≤ wh * Int.sign wv ∧
      windingTransverseCoordinate wh wv (0, Int.sign wh) = -(wv * Int.sign wh) ∧
      windingTransverseCoordinate wh wv (Int.sign wv, 0) = wh * Int.sign wv ∧
      ((L * wh.natAbs : ℕ) : ℤ) * (wv * Int.sign wh) = (L : ℤ) * |wh * wv| ∧
      ((L * wv.natAbs : ℕ) : ℤ) * (wh * Int.sign wv) = (L : ℤ) * |wh * wv| := by
  simp only [windingTransverseCoordinate, AddMonoidHom.coe_mk, ZeroHom.coe_mk,
    Nat.cast_mul, Int.natCast_natAbs, abs_mul]
  rcases lt_trichotomy wh 0 with hwh | hwh | hwh <;>
    rcases lt_trichotomy wv 0 with hwv | hwv | hwv
  all_goals first
    | (subst_vars; simp at h)
    | (exfalso; nlinarith)
    | skip
  · simp [Int.sign_eq_neg_one_of_neg hwh, Int.sign_eq_neg_one_of_neg hwv,
      abs_of_neg hwh, abs_of_neg hwv]
    refine ⟨by omega, by omega, by ring, by ring⟩
  · simp [Int.sign_eq_one_of_pos hwh, Int.sign_eq_one_of_pos hwv,
      abs_of_pos hwh, abs_of_pos hwv]
    refine ⟨by omega, by omega, by ring, by ring⟩

/-- 積が正でない場合の二つの歩の横断座標と幅。 -/
lemma windingParallelStaircase_not_order_values (L : ℕ) (wh wv : ℤ) (h : ¬0 < wh * wv) :
    0 ≤ -(wh * Int.sign wv) ∧ 0 ≤ -(wv * Int.sign wh) ∧
      windingTransverseCoordinate wh wv (Int.sign wv, 0) = -(-(wh * Int.sign wv)) ∧
      windingTransverseCoordinate wh wv (0, Int.sign wh) = -(wv * Int.sign wh) ∧
      ((L * wv.natAbs : ℕ) : ℤ) * (-(wh * Int.sign wv)) = (L : ℤ) * |wh * wv| ∧
      ((L * wh.natAbs : ℕ) : ℤ) * (-(wv * Int.sign wh)) = (L : ℤ) * |wh * wv| := by
  simp only [windingTransverseCoordinate, AddMonoidHom.coe_mk, ZeroHom.coe_mk,
    Nat.cast_mul, Int.natCast_natAbs, abs_mul]
  rcases lt_trichotomy wh 0 with hwh | hwh | hwh <;>
    rcases lt_trichotomy wv 0 with hwv | hwv | hwv
  all_goals first
    | (exfalso; exact h (by nlinarith))
    | skip
  all_goals first
    | (subst_vars; simp)
    | skip
  · simp [Int.sign_eq_neg_one_of_neg hwh, Int.sign_eq_one_of_pos hwv,
      abs_of_neg hwh, abs_of_pos hwv]
    refine ⟨by omega, by omega, by ring, by ring⟩
  · simp [Int.sign_eq_one_of_pos hwh, Int.sign_eq_neg_one_of_neg hwv,
      abs_of_pos hwh, abs_of_neg hwv]
    refine ⟨by omega, by omega, by ring, by ring⟩

/-- `claim_parallel_staircase_transverse_width_bound` の幅を必要十分版から導いたもの。 -/
theorem windingParallelStaircase_transverse_width_bound_from_necSuf
    (L : ℕ) (wh wv : ℤ) (Q : ℤ × ℤ) (s : ℕ)
    (hs : s ≤ L * wh.natAbs + L * wv.natAbs) :
    -(L : ℤ) * |wh * wv| ≤
        windingTransverseCoordinate wh wv (Q + windingParallelStaircase L wh wv s) -
          windingTransverseCoordinate wh wv Q ∧
      windingTransverseCoordinate wh wv (Q + windingParallelStaircase L wh wv s) -
          windingTransverseCoordinate wh wv Q ≤ 0 := by
  rw [windingParallelStaircase_eq_necSuf, neg_mul]
  exact NecSuf.KacWard.translatedPath_coordinate_between_necSuf
    (windingTransverseCoordinate wh wv) (0 < wh * wv) (L * wh.natAbs) (L * wv.natAbs)
    (0, Int.sign wh) (Int.sign wv, 0) ((L : ℤ) * |wh * wv|)
    (wv * Int.sign wh) (wh * Int.sign wv) (-(wh * Int.sign wv)) (-(wv * Int.sign wh))
    (windingParallelStaircase_order_values L wh wv)
    (windingParallelStaircase_not_order_values L wh wv) Q s hs

/-- `claim_parallel_staircase_transverse_width_bound` の帯外条件を必要十分版から導いたもの。 -/
theorem windingParallelStaircase_above_band_avoids_periodicPlaneLift_from_necSuf
    (m L : ℕ) (base : ℤ → ℤ × ℤ) (wh wv : ℤ) (Q : ℤ × ℤ) (Kmax : ℤ)
    (hbase : Kmax < windingTransverseCoordinate wh wv Q - (L : ℤ) * |wh * wv|)
    (hm : 0 < m)
    (hupper : ∀ r : ℤ, 0 ≤ r → r < (m : ℤ) →
      windingTransverseCoordinate wh wv (base r) ≤ Kmax)
    (s : ℕ) (hs : s ≤ L * wh.natAbs + L * wv.natAbs) (k : ℤ) :
    Q + windingParallelStaircase L wh wv s ≠ periodicPlaneLift m base L wv wh k := by
  rw [windingParallelStaircase_eq_necSuf]
  exact NecSuf.KacWard.translatedPath_above_upper_avoids_family_necSuf
    (windingTransverseCoordinate wh wv) (0 < wh * wv) (L * wh.natAbs) (L * wv.natAbs)
    (0, Int.sign wh) (Int.sign wv, 0) ((L : ℤ) * |wh * wv|)
    (wv * Int.sign wh) (wh * Int.sign wv) (-(wh * Int.sign wv)) (-(wv * Int.sign wh))
    (windingParallelStaircase_order_values L wh wv)
    (windingParallelStaircase_not_order_values L wh wv)
    (fun k : ℤ => periodicPlaneLift m base L wv wh k) Q Kmax hbase
    (fun k => periodicPlaneLift_transverseCoordinate_le_of_period_le m L hm base wv wh Kmax hupper k)
    s hs k

end Ising2DLambda.KacWard
