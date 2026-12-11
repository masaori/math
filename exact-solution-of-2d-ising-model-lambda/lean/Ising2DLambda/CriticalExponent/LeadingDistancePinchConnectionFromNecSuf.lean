/- `claim_leading_distance_pinching_implies_predicate` の具体版が必要十分版の特殊化として得られること。
具体版と同じく η・L・ξ・q と三つの平方証人を用意し、零元でない平方証人 z の構成を
必要十分版 `pinch_bound_necSuf` を R に当てて得る。 -/
import Ising2DLambda.CriticalExponent.LeadingDistancePinchConnection
import Ising2DLambda.NecSuf.CriticalExponent.LeadingDistancePinchConnection

namespace Ising2DLambda.CriticalExponent

open Ising2DLambda.AlgebraicEigenvalue
open Ising2DLambda.FisherZero

theorem leadingDistance_pinching_implies_predicate_from_necSuf
    (data : RealClosedSubfieldSqrtTwoData s) (hs : s * s = 2)
    (hHyp : ∀ eta : ℚ, 0 < eta →
      ∃ (L : ℕ) (inst : NeZero L) (hL : 2 ≤ L),
        realAlgebraicLt data.toRealClosedSubfieldData
          (@leadingDistance L inst hL data.toRealClosedSubfieldData s hs)
          ⟨(eta : Qbar),
            rational_mem_realClosedCarrier data.toRealClosedSubfieldData eta⟩)
    :
    phaseTransitionCountableStatement data.toRealClosedSubfieldData := by
  -- 結論「任意の ε について Pinch(ε)」は `def_phase_transition_countable_statement` そのもの。
  intro eps
  classical
  let base := data.toRealClosedSubfieldData
  -- η := ε²/4 ∈ Q_{>0}（Q の四則と順序）。
  set etaQ : ℚ := eps.1 * eps.1 / 4 with hetaQ_def
  have hetaQ : 0 < etaQ := div_pos (mul_pos eps.2 eps.2) (by norm_num)
  obtain ⟨L, instL, hL, hd1⟩ := hHyp etaQ hetaQ
  haveI := instL
  -- 上界の同値の第一→第二: ξ ∈ F_L を取る。
  obtain ⟨xi, hxi, hdsq⟩ :=
    (leadingDistance_lt_iff L hL base s hs
      ⟨(etaQ : Qbar), rational_mem_realClosedCarrier base etaQ⟩).mp hd1
  -- 有理近似: q ∈ Q_{>0} を取る。
  obtain ⟨q, hq, happrox⟩ :=
    criticalPoint_exists_positiveRational_squareDiff_lt data hs etaQ hetaQ
  -- 一意表示の係数と臨界点・有理点・η の R への埋め込み。
  let ab := realClosedComponents base xi
  -- x_c ∈ R（`claim_critical_point_mem_real_closed`）の元。
  let xc : base.carrier := Classical.choose (criticalPoint_mem_realClosed base s hs)
  let qR : base.carrier := ⟨(q : Qbar), rational_mem_realClosedCarrier base q⟩
  let etaR : base.carrier := ⟨(etaQ : Qbar), rational_mem_realClosedCarrier base etaQ⟩
  -- 証人 c₁: η − dsq_c(ξ) の零元でない平方表示（狭義順序の定義そのもの）。
  have hCrit : ∃ c1 : base.carrier, c1 ≠ 0 ∧
      etaR - ((ab.1 - xc) * (ab.1 - xc) + ab.2 * ab.2) = c1 * c1 := by
    simpa [distanceSquaredToCriticalPoint, criticalPointRealClosed, realAlgebraicLt, ab, xc, etaR]
      using hdsq
  -- 証人 c₂: η − (x_c − q)² の零元でない平方表示。
  have hApprox : ∃ c2 : base.carrier, c2 ≠ 0 ∧
      etaR - (xc - qR) * (xc - qR) = c2 * c2 := by
    simpa [criticalPointRealClosed, realAlgebraicLt, xc, qR, etaR] using happrox
  -- 証人 g: 和の平方の評価の差の平方表示（等号の枝は g := 0）。
  have hSquare : ∃ g : base.carrier,
      ((1 + 1) * ((ab.1 - xc) * (ab.1 - xc)) + (1 + 1) * ((xc - qR) * (xc - qR)))
        - ((ab.1 - xc) + (xc - qR)) * ((ab.1 - xc) + (xc - qR)) = g * g := by
    rcases squareOfSum_le_twiceSumOfSquares base (ab.1 - xc) (xc - qR) with hlt | heq
    · obtain ⟨g, _, hgeq⟩ := hlt
      exact ⟨g, by linear_combination hgeq⟩
    · exact ⟨0, by linear_combination -heq⟩
  -- t·t = 2（本文: claim_two_is_square_in_real_closed）。
  obtain ⟨t, -, ht⟩ := two_is_square_in_realClosed base
  obtain ⟨z3, hz30, hz⟩ :=
    Ising2DLambda.NecSuf.CriticalExponent.pinch_bound_necSuf
      (realClosed_sum_of_two_squares_is_square base)
      (fun a b hab => realClosed_sq_add_sq_eq_zero base a b (by exact_mod_cast hab))
      t ht ab.1 ab.2 xc qR etaR hCrit hApprox hSquare
  -- Pinch の証人: L（1 ≤ L は 2 ≤ L から）、ξ ∈ F_L、q ∈ Q_{>0}。
  refine ⟨⟨L, by omega⟩, xi, ⟨q, hq⟩, hxi, ?_⟩
  refine ⟨z3, hz30, ?_⟩
  -- ε² = 4·η（Q の四則）を R の元の等式として書き戻す。
  have hepsEta : (⟨((eps.1 * eps.1 : ℚ) : Qbar),
      rational_mem_realClosedCarrier base (eps.1 * eps.1)⟩ : base.carrier)
      = ((1 + 1) * (1 + 1)) * etaR := by
    apply Subtype.ext
    have hQ : (eps.1 * eps.1 : ℚ) = (1 + 1) * (1 + 1) * etaQ := by
      rw [hetaQ_def]; ring
    calc ((eps.1 * eps.1 : ℚ) : Qbar)
        = (((1 + 1) * (1 + 1) * etaQ : ℚ) : Qbar) :=
          congrArg (fun r : ℚ => (r : Qbar)) hQ
      _ = ((1 + 1) * (1 + 1)) * ((etaQ : ℚ) : Qbar) := by push_cast; ring
  have hdsqEq : distanceSquaredToRational base xi q
      = (ab.1 - qR) * (ab.1 - qR) + ab.2 * ab.2 := rfl
  show (⟨((eps.1 * eps.1 : ℚ) : Qbar),
      rational_mem_realClosedCarrier base (eps.1 * eps.1)⟩ : base.carrier)
      - distanceSquaredToRational base xi q = z3 * z3
  rw [hepsEta, hdsqEq]
  exact hz

end Ising2DLambda.CriticalExponent
