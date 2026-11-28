/-
本文から参照用ノート（`structured-latex/notes/`）へ退避した主張 claim_number_of_pairs_of_subsets_is_at_least_one（部分集合の組全体の番号付けの長さは 1 以上である） の導出版。
本文でこれを引いていた行が引かなくなり、どの定理の証明にも引かれないので、2026-11-28 の Lean の点検（全ての具体版が本文の定理のどれかへ繋がること）で本文から外した。
このファイルはその形式化の記録として残す。繋がり・一対一・未定義の記号の検査はこの置き場を数えない。
-/
import CliffordMatrixIsomorphism.NecSuf.RoutesNotAdopted.PairNumbering
import CliffordMatrixIsomorphism.ComplexMatrixAlgebra.PowerSetNumbering.IndexSetsFromNecSuf

namespace CliffordMatrixIsomorphism.ComplexMatrixAlgebra

set_option smartUnfolding false in
/-- もとの本文の主張 claim_number_of_pairs_of_subsets_is_at_least_one（参照用ノートへ退避した） を、必要十分版から得たもの。 -/
theorem one_le_pairCount_of_necSuf (M : ℕ) : 1 ≤ pairCount M :=
  NecSuf.ComplexMatrixAlgebra.one_le_pairCount M

end CliffordMatrixIsomorphism.ComplexMatrixAlgebra
