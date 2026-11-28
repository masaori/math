/-
本文から参照用ノート（`structured-latex/notes/`）へ退避した主張 claim_annihilation_generator_times_vacuum_element_is_zero（消滅作用素にあたる元を真空への射影にあたる元に左から掛けると零になる）と claim_vacuum_element_times_creation_generator_is_zero（真空への射影にあたる元に生成作用素にあたる元を右から掛けると零になる） の導出版。
どの定理の証明にも引かれないので、2026-11-28 の Lean の点検（全ての具体版が本文の定理のどれかへ繋がること）で本文から外した。
このファイルはその形式化の記録として残す。繋がり・一対一・未定義の記号の検査はこの置き場を数えない。
-/
import CliffordMatrixIsomorphism.NecSuf.RoutesNotAdopted.LocalIdentities
import CliffordMatrixIsomorphism.Isomorphism.LocalIdentities.LocalIdentitiesFromNecSuf

-- 添字の再帰的な定義（2^M・個数 N_i(T)・整数の番号順の和など）は具体版と必要十分版に同じ式で別に置いてあり、
-- 変数での値は再帰の展開でしか一致しないので、このファイルでは smartUnfolding を切って定義どおりに展開させる。
set_option smartUnfolding false

namespace CliffordMatrixIsomorphism.Clifford.SplitData

open CliffordMatrixIsomorphism.Isomorphism
open CliffordMatrixIsomorphism.ComplexMatrixAlgebra (PowerSet)
open CliffordMatrixIsomorphism.ComplexAlgebra
open CliffordMatrixIsomorphism.ComplexVectorSpace

universe u

noncomputable section

variable {W : Type u} (D : SplitData W)

/-- もとの本文の主張 claim_annihilation_generator_times_vacuum_element_is_zero（参照用ノートへ退避した） を必要十分版から得る。 -/
theorem annihilation_mul_vacuumElement_of_necSuf {i : ℕ} (hi : 1 ≤ i ∧ i ≤ D.M) :
    D.space.cliffordAlgebra.mul (D.annihilation i) D.vacuumElement = D.space.cliffordAlgebra.zero := by
  apply D.equal_of_toN_eq
  intro Φ hΦ hΦγ
  rw [hΦ.map_mul, toN_annihilation hΦγ, toN_vacuumElement hΦ hΦγ, toN_zero hΦ]
  exact D.toNecSuf.annihilation_mul_vacuumElement complexCliffordLaws add_neg_cancel hi

/-- もとの本文の主張 claim_vacuum_element_times_creation_generator_is_zero（参照用ノートへ退避した） を必要十分版から得る。 -/
theorem vacuumElement_mul_creation_of_necSuf {i : ℕ} (hi : 1 ≤ i ∧ i ≤ D.M) :
    D.space.cliffordAlgebra.mul D.vacuumElement (D.creation i) = D.space.cliffordAlgebra.zero := by
  apply D.equal_of_toN_eq
  intro Φ hΦ hΦγ
  rw [hΦ.map_mul, toN_creation hΦγ, toN_vacuumElement hΦ hΦγ, toN_zero hΦ]
  exact D.toNecSuf.vacuumElement_mul_creation complexCliffordLaws add_neg_cancel hi

end

end CliffordMatrixIsomorphism.Clifford.SplitData
