import Ising2DLambda.FisherZero.EnumeratedOrderedSubfieldIsMaximal
import Ising2DLambda.FisherZero.PositiveConeElementQbarSquareRoot
import Ising2DLambda.FisherZero.SquareRootAdjoinedPositiveConeExtension
import Ising2DLambda.FisherZero.QuadraticPositiveConeSubfieldPositiveCone

namespace Ising2DLambda.FisherZero

open Ising2DLambda.AlgebraicEigenvalue

/-- `claim_maximal_ordered_subfield_positive_is_square` の具体版。
`claim_enumerated_ordered_subfield_is_maximal` の極大な正錐付き部分体 `(R, C_R)` について、
正錐の元は `R` の零でない元の平方であり、特に `a = s` の場合も成り立つ。

  人手証明                                              このファイル
  `a ∈ C_R` の零でない平方根 `b`（`claim_positive_cone_element_qbar_square_root`）
                                                        `positiveConeElement_hasQbarSquareRoot`
  `b ∉ R` なら `R(b)` へ正錐を延長（`claim_square_root_adjoined_positive_cone_extension`）
                                                        `squareRootAdjoined_positiveCone_extension`
  極大性で `E = R`（`claim_enumerated_ordered_subfield_is_maximal`）
                                                        `enumeratedOrderedSubfield_isMaximal`
  `s ∈ P_s` と `P_s = C_R ∩ Q_s` から `s ∈ C_R`          `quadraticGenerator_mem_positiveCone`、延長の等号 -/
theorem maximalOrderedSubfield_positive_isSquare
    (s : Qbar) (hs : s * s = algebraMap ℚ Qbar 2) :
    (∀ a : Qbar, a ∈ enumeratedMaximalCone s hs →
      ∃ b : Qbar, b ∈ enumeratedMaximalSubfield s hs ∧ b ≠ 0 ∧ b * b = a) ∧
    (∃ b : Qbar, b ∈ enumeratedMaximalSubfield s hs ∧ b ≠ 0 ∧ b * b = s) := by
  obtain ⟨hbase, hmax⟩ :=
    Classical.choose_spec (Classical.choose_spec (enumeratedOrderedSubfield_isMaximal s hs))
  have hC := hbase.cone_E
  have hgeneral : ∀ a : Qbar, a ∈ enumeratedMaximalCone s hs →
      ∃ b : Qbar, b ∈ enumeratedMaximalSubfield s hs ∧ b ≠ 0 ∧ b * b = a := by
    intro a ha
    -- 本文の第一段: Qbar 内で零でない平方根を取る。
    obtain ⟨b, hb0, hb⟩ := positiveConeElement_hasQbarSquareRoot _ _ hC a ha
    by_cases hbR : b ∈ enumeratedMaximalSubfield s hs
    · exact ⟨b, hbR, hb0, hb⟩
    -- 本文の背理法: R(b) 上の正錐は極大性と矛盾する。
    obtain ⟨CE, hCE⟩ := squareRootAdjoined_positiveCone_extension _ _ hC a b ha hb hbR
    have hER : Subfield.closure
        ((enumeratedMaximalSubfield s hs : Set Qbar) ∪ ({b} : Set Qbar)) =
        enumeratedMaximalSubfield s hs := hmax _ CE hCE
    have hbE : b ∈ Subfield.closure
        ((enumeratedMaximalSubfield s hs : Set Qbar) ∪ ({b} : Set Qbar)) :=
      Subfield.subset_closure (Set.mem_union_right _ (Set.mem_singleton b))
    exact False.elim (hbR (hER ▸ hbE))
  refine ⟨hgeneral, ?_⟩
  -- 本文の末尾: s ∈ P_s と P_s = C_R ∩ Q_s から s ∈ C_R。
  have hsQs : s ∈ quadraticFieldSet s := by
    change ∃ a b : ℚ, s = algebraMap ℚ Qbar a + algebraMap ℚ Qbar b * s
    refine ⟨0, 1, ?_⟩
    simp
  have hsP : s ∈ quadraticPositiveConeAmbient s :=
    ⟨hsQs, quadraticGenerator_mem_positiveCone s hs⟩
  have hsC : s ∈ enumeratedMaximalCone s hs := ((hbase.inter_eq s).2 hsP).1
  exact hgeneral s hsC

end Ising2DLambda.FisherZero
