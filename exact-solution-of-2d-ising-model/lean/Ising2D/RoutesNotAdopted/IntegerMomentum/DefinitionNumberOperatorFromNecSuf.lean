/-
# フェルミオン数演算子（導出: 具体版は必要十分版の特殊化である）

具体版 `Ising2D/RoutesNotAdopted/IntegerMomentum/DefinitionNumberOperator.lean`（参照用ノート
`structured-latex/notes/integer_momentum_route_not_adopted.ts` の `def_number_operator`・`number_operator_idempotent`・
`number_operators_commute` の形式化の記録）の主張が、必要十分版 `Ising2D/NecSuf/NumberOperator.lean`
（任意の環と CAR と 2-捩れが無いことだけを仮定する）の特殊化として得られることを述べる。
具体版の証明はノートの人手の鎖をたどり、本ファイルを使わない。
2-捩れが無いことは本文の `EigenvalueProblem/EigenvaluesOfVPlus/DefinitionCheckNumberOperator.lean` の `tensorPow_two_torsion_free` で受ける。
-/
import Ising2D.RoutesNotAdopted.IntegerMomentum.DefinitionNumberOperator
import Ising2D.NecSuf.NumberOperator

namespace Ising2D

namespace FermiSetup

variable {M : ℕ} {K : IsingConst} (F : FermiSetup M K)

/-- `n_μ` が必要十分版 `NecSuf.num` の特殊化であること。 -/
theorem nOp_eq_num_of_necSuf (i : F.Idx) : F.nOp i = NecSuf.num F.cre F.ann i := rfl

/-- `cre_sq` を必要十分版 `NecSuf.sq_eq_zero_of_acomm_self` の特殊化として得る。 -/
theorem cre_sq_of_necSuf (i : F.Idx) : F.cre i * F.cre i = 0 :=
  NecSuf.sq_eq_zero_of_acomm_self tensorPow_two_torsion_free (F.acomm_cre_cre i i)

/-- `ann_sq` を必要十分版 `NecSuf.sq_eq_zero_of_acomm_self` の特殊化として得る。 -/
theorem ann_sq_of_necSuf (i : F.Idx) : F.ann i * F.ann i = 0 :=
  NecSuf.sq_eq_zero_of_acomm_self tensorPow_two_torsion_free (F.acomm_ann_ann i i)

/-- `ann_mul_cre` を必要十分版 `NecSuf.ann_mul_cre` の特殊化として得る。 -/
theorem ann_mul_cre_of_necSuf (i : F.Idx) : F.ann i * F.cre i = 1 - F.nOp i :=
  NecSuf.ann_mul_cre F.cre F.ann i (F.acomm_cre_ann_self i)

/-- `nOp_mul_self` を必要十分版 `NecSuf.num_mul_num` の特殊化として得る。 -/
theorem nOp_mul_self_of_necSuf (i : F.Idx) : F.nOp i * F.nOp i = F.nOp i :=
  NecSuf.num_mul_num F.cre F.ann i tensorPow_two_torsion_free
    (F.acomm_cre_cre i i) (F.acomm_ann_ann i i) (F.acomm_cre_ann_self i)

/-- `commute_cre_nOp` を必要十分版 `NecSuf.commute_cre_num` の特殊化として得る。 -/
theorem commute_cre_nOp_of_necSuf {i j : F.Idx} (hij : i ≠ j) :
    F.cre i * F.nOp j = F.nOp j * F.cre i :=
  NecSuf.commute_cre_num F.cre F.ann (F.acomm_cre_cre i j) (F.acomm_cre_ann_eq_zero hij)

/-- `commute_ann_nOp` を必要十分版 `NecSuf.commute_ann_num` の特殊化として得る。 -/
theorem commute_ann_nOp_of_necSuf {i j : F.Idx} (hij : i ≠ j) :
    F.ann i * F.nOp j = F.nOp j * F.ann i :=
  NecSuf.commute_ann_num F.cre F.ann (F.acomm_ann_cre_eq_zero hij) (F.acomm_ann_ann i j)

/-- `nOp_mul_nOp_of_ne` を必要十分版 `NecSuf.commute_num_num` の特殊化として得る。 -/
theorem nOp_mul_nOp_of_ne_of_necSuf {i j : F.Idx} (hij : i ≠ j) :
    F.nOp i * F.nOp j = F.nOp j * F.nOp i :=
  NecSuf.commute_num_num F.cre F.ann (F.acomm_cre_cre i j) (F.acomm_cre_ann_eq_zero hij)
    (F.acomm_ann_cre_eq_zero hij) (F.acomm_ann_ann i j)

end FermiSetup

end Ising2D
