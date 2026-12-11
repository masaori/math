/- 具体版が、一つずつ減った二つの因子の積の必要十分版を、各軸の直進通過数の更新と
頂点横断数の因数分解へ適用して得られることの導出。 -/
import Ising2DLambda.KacWard.SmoothingVertexCrossingNumber
import Ising2DLambda.NecSuf.KacWard.SmoothingStraightVisitCount

namespace Ising2DLambda.KacWard

theorem smoothing_vertex_crossing_number_update_from_necSuf {m : ℕ} {V : Type}
    [DecidableEq V]
    (vertex : Fin m → V) (visit visit' : Fin m → LocalVisit) (a b : Fin m)
    (hcross : IndexCrossing vertex visit a b)
    (hother : ∀ r, r ≠ a → r ≠ b → visit' r = visit r)
    (ha : (visit' a).turn ≠ .straight) (hb : (visit' b).turn ≠ .straight) :
    ((((Finset.univ ×ˢ Finset.univ).filter fun p : Fin m × Fin m =>
        p.1 < p.2 ∧ IndexCrossing vertex visit' p.1 p.2).filter
          fun p => vertex p.1 = vertex a).card)
      = ((Finset.univ.filter fun k : Fin m => vertex k = vertex a ∧
          (visit k).turn = .straight ∧ (visit k).vertical = false).card - 1)
        * ((Finset.univ.filter fun k : Fin m => vertex k = vertex a ∧
          (visit k).turn = .straight ∧ (visit k).vertical = true).card - 1) :=
  by
  have h₀ := smoothing_straight_visit_count_update vertex visit visit' a b hcross hother ha hb
    (vertex a) false
  have h₁ := smoothing_straight_visit_count_update vertex visit visit' a b hcross hother ha hb
    (vertex a) true
  simp only [if_pos rfl] at h₀ h₁
  exact NecSuf.KacWard.two_factor_after_single_decrement_necSuf _ _ _ _ _ h₀ h₁
    (vertex_crossing_number_factorization vertex visit' (vertex a))

end Ising2DLambda.KacWard
