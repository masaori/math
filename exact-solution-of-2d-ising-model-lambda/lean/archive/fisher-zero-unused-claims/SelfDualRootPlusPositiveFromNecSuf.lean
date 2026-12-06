/-
参照用ノートへ移した「根 −1+s の表示」「根 −1+s は正である」の導出。
もとは Ising2DLambda/FisherZero/SelfDualPositiveRootFromNecSuf.lean に置いていた。
-/
import Ising2DLambda.FisherZero.SelfDualPositiveRoot
import Ising2DLambda.NecSuf.FisherZero.SelfDualPositiveRoot

namespace Ising2DLambda.FisherZero

open Ising2DLambda.AlgebraicEigenvalue

theorem selfDualRootPlus_representation_from_necSuf (s : Qbar)
    (hs : s * s = algebraMap ℚ Qbar 2) :
    quadraticRepresentation s (selfDualRootPlus s) = (-1, 1) := by
  exact Ising2DLambda.NecSuf.FisherZero.selfDualRootPlus_representation_necSuf
    (algebraMap ℚ Qbar) s (quadraticRepresentation s (selfDualRootPlus s))
    (quadraticRepresentation_spec s (selfDualRootPlus s))
    (map_one (algebraMap ℚ Qbar)) (map_neg (algebraMap ℚ Qbar) (1 : ℚ))
    (one_mul s) (quadraticRepresentationUnique s hs)

theorem selfDualRootPlus_mem_positiveCone_from_necSuf (s : Qbar)
    (hs : s * s = algebraMap ℚ Qbar 2) :
    selfDualRootPlus s ∈ quadraticPositiveCone s := by
  exact Ising2DLambda.NecSuf.FisherZero.positive_of_representation_necSuf
    (quadraticRepresentation s) quadraticCoefficientPositive (selfDualRootPlus s)
    (selfDualRootPlus_representation s hs)
    (by norm_num) (by norm_num) (by norm_num)
    (neg_mul_neg (1 : ℚ) 1) (one_mul (1 : ℚ)) (mul_one (2 : ℚ))
    (fun b => (mul_assoc (2 : ℚ) b b).symm)
    (fun _ ha hb hSquare => Or.inr (Or.inr ⟨ha, hb, hSquare⟩))

end Ising2DLambda.FisherZero
