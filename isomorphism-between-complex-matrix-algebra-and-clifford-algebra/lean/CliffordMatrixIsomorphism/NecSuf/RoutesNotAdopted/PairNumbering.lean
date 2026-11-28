/-
本文から参照用ノート（`structured-latex/notes/`）へ退避した主張 claim_number_of_pairs_of_subsets_is_at_least_one（部分集合の組全体の番号付けの長さは 1 以上である） の必要十分版。
本文でこれを引いていた行が引かなくなり、どの定理の証明にも引かれないので、2026-11-28 の Lean の点検（全ての具体版が本文の定理のどれかへ繋がること）で本文から外した。
このファイルはその形式化の記録として残す。繋がり・一対一・未定義の記号の検査はこの置き場を数えない。
-/
import CliffordMatrixIsomorphism.NecSuf.ComplexMatrixAlgebra.PowerSetNumbering.PairNumbering

namespace CliffordMatrixIsomorphism.NecSuf.ComplexMatrixAlgebra

/-- もとの本文の主張 claim_number_of_pairs_of_subsets_is_at_least_one（参照用ノートへ退避した）：2^M ≥ 1 なので N_M = 2^M · (2^M · 1) ≥ 1。 -/
theorem one_le_pairCount (M : ℕ) : 1 ≤ pairCount M := by
  have h := one_le_twoPower M
  show 1 ≤ twoPower M * (twoPower M * 1)
  rw [Nat.mul_one]
  exact Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by omega) (by omega))

end CliffordMatrixIsomorphism.NecSuf.ComplexMatrixAlgebra
