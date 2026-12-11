/- 具体版が必要十分版の特殊化として得られることの導出。
平滑化の前後の頂点横断数の積表示（`vertex_crossing_number_factorization`）と、`w ≠ v` での各軸の
直進通過数の不変（`smoothing_straight_visit_count_update` の `w ≠ v` の場合）を、
必要十分版 `other_vertex_two_factor_invariance_necSuf` へ渡す。 -/
import Ising2DLambda.KacWard.SmoothingOtherVertexInvariance
import Ising2DLambda.NecSuf.KacWard.SmoothingOtherVertexInvariance

namespace Ising2DLambda.KacWard

/-- `claim_smoothing_other_vertex_crossing_invariance` を必要十分版から導く。 -/
theorem smoothing_other_vertex_crossing_invariance_from_necSuf {m : ℕ} {V : Type}
    [DecidableEq V]
    (vertex : Fin m → V) (visit visit' : Fin m → LocalVisit) (a b : Fin m)
    (hcross : IndexCrossing vertex visit a b)
    (hother : ∀ r, r ≠ a → r ≠ b → visit' r = visit r)
    (ha : (visit' a).turn ≠ .straight) (hb : (visit' b).turn ≠ .straight)
    (w : V) (hw : vertex a ≠ w) :
    ((((Finset.univ ×ˢ Finset.univ).filter fun p : Fin m × Fin m =>
        p.1 < p.2 ∧ IndexCrossing vertex visit' p.1 p.2).filter
          fun p => vertex p.1 = w).card)
      = ((((Finset.univ ×ˢ Finset.univ).filter fun p : Fin m × Fin m =>
          p.1 < p.2 ∧ IndexCrossing vertex visit p.1 p.2).filter
            fun p => vertex p.1 = w).card) := by
  have h₀ := smoothing_straight_visit_count_update vertex visit visit' a b hcross hother ha hb
    w false
  rw [if_neg hw, Nat.add_zero] at h₀
  have h₁ := smoothing_straight_visit_count_update vertex visit visit' a b hcross hother ha hb
    w true
  rw [if_neg hw, Nat.add_zero] at h₁
  exact Ising2DLambda.NecSuf.KacWard.other_vertex_two_factor_invariance_necSuf _ _ _ _ _ _
    (vertex_crossing_number_factorization vertex visit' w) h₀.symm h₁.symm
    (vertex_crossing_number_factorization vertex visit w)

end Ising2DLambda.KacWard
