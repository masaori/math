/-
本文から参照用ノート（`structured-latex/notes/`）へ退避した主張 claim_decomposition_of_identity_matrix_into_matrix_units（単位行列は対角の行列単位の和である） の導出版。
どの定理の証明にも引かれないので、2026-11-28 の Lean の点検（全ての具体版が本文の定理のどれかへ繋がること）で本文から外した。
このファイルはその形式化の記録として残す。繋がり・一対一・未定義の記号の検査はこの置き場を数えない。
-/
import CliffordMatrixIsomorphism.NecSuf.RoutesNotAdopted.MatrixUnits
import CliffordMatrixIsomorphism.ComplexMatrixAlgebra.MatrixUnits.MatrixUnitsFromNecSuf

-- 添字の再帰的な定義（2^M・個数 N_i(T)・整数の番号順の和など）は具体版と必要十分版に同じ式で別に置いてあり、
-- 変数での値は再帰の展開でしか一致しないので、このファイルでは smartUnfolding を切って定義どおりに展開させる。
set_option smartUnfolding false

namespace CliffordMatrixIsomorphism.ComplexMatrixAlgebra

open CliffordMatrixIsomorphism.ComplexVectorSpace

universe u

variable {X : Type u}

/-- もとの本文の主張 claim_decomposition_of_identity_matrix_into_matrix_units（参照用ノートへ退避した） を必要十分版から得る。 -/
theorem sum_matrixUnit_diagonal_eq_one_of_necSuf (hX : IsFiniteSet X) [DecidableEq X] :
    sumOverFiniteSet (matricesVectorSpace X) hX (fun _ => 1) (fun x => matrixUnit x x) = Mat.one := by
  rw [sumOverFiniteSet_eq_necSuf]
  exact NecSuf.ComplexMatrixAlgebra.sum_matrixUnit_diagonal_eq_one complexValuedMapsLaws hX.toNecSuf

end CliffordMatrixIsomorphism.ComplexMatrixAlgebra
