/-
本文から参照用ノート（`structured-latex/notes/`）へ退避した主張 claim_homomorphism_from_quotient_algebra_composing_with_projection_is_unique（射影との合成が元の準同型になる商代数からの準同型はただ一つである） の導出版。
どの定理の証明にも引かれないので、2026-11-28 の Lean の点検（全ての具体版が本文の定理のどれかへ繋がること）で本文から外した。
このファイルはその形式化の記録として残す。繋がり・一対一・未定義の記号の検査はこの置き場を数えない。
-/
import CliffordMatrixIsomorphism.NecSuf.RoutesNotAdopted.UniversalProperty
import CliffordMatrixIsomorphism.MathematicalToolkit.IdealAndQuotientAlgebra.IdealAndQuotientAlgebraFromNecSuf

namespace CliffordMatrixIsomorphism.ComplexAlgebra

universe u v

variable {A : Type u} {B : Type v}

/-- もとの本文の主張 claim_homomorphism_from_quotient_algebra_composing_with_projection_is_unique（参照用ノートへ退避した） を、必要十分版から得たもの（名前は `eq_` で始めない。分離の検査が自動生成の等式の補題と見なすため）。 -/
theorem equal_inducedMap_of_comp_eq_of_necSuf {SA : ComplexAlgebra A} {SB : ComplexAlgebra B}
    {I : Set A} {φ : A → B} (hI : IsTwoSidedIdeal SA I) (hφ : IsComplexAlgebraHomomorphism SA SB φ)
    (hφI : ∀ x ∈ I, φ x = SB.zero) (ψ : QuotientSet SA I → B)
    (_hψ : IsComplexAlgebraHomomorphism (quotientAlgebra hI) SB ψ)
    (hψφ : ∀ a : A, ψ (projection SA I a) = φ a) (X : QuotientSet SA I) :
    ψ X = inducedMap SA I φ X := NecSuf.AlgebraOver.eq_inducedMap_of_comp_eq ((isTwoSidedIdeal_iff_necSuf SA I).1 hI).toIsLeftIdeal
    complexCongruenceLaws ((isComplexAlgebraHomomorphism_iff_necSuf SA SB φ).1 hφ).isLinearMap hφI
    ψ hψφ X

end CliffordMatrixIsomorphism.ComplexAlgebra
