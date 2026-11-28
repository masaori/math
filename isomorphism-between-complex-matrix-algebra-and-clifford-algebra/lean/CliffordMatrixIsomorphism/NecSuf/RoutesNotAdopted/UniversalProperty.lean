/-
本文から参照用ノート（`structured-latex/notes/`）へ退避した主張 claim_homomorphism_from_quotient_algebra_composing_with_projection_is_unique（射影との合成が元の準同型になる商代数からの準同型はただ一つである） の必要十分版。
どの定理の証明にも引かれないので、2026-11-28 の Lean の点検（全ての具体版が本文の定理のどれかへ繋がること）で本文から外した。
このファイルはその形式化の記録として残す。繋がり・一対一・未定義の記号の検査はこの置き場を数えない。
-/
import CliffordMatrixIsomorphism.NecSuf.MathematicalToolkit.IdealAndQuotientAlgebra.UniversalProperty

namespace CliffordMatrixIsomorphism.NecSuf.AlgebraOver

universe u v uK

variable {K : Type uK} [Add K] [Mul K] [One K] {A : Type u} {B : Type v}

/-- もとの本文の主張 claim_homomorphism_from_quotient_algebra_composing_with_projection_is_unique（参照用ノートへ退避した）：
商代数からの準同型 ψ が ψ(π_I(a)) = φ(a) を満たすなら ψ = φ̄。X の代表 a を全射性でとる。
本文の前提のうち「ψ は ℂ-代数の準同型」は証明で使わないので置かない（ψ は A/I から B への写像であればよい）。 -/
theorem eq_inducedMap_of_comp_eq [Zero K] {SA : AlgebraOver K A} {SB : AlgebraOver K B} {n : K} {I : Set A}
    {φ : A → B} (hI : IsLeftIdeal SA I) (hL : CongruenceLaws K n)
    (hφ : VectorSpace.IsLinearMap SA.toVectorSpace SB.toVectorSpace φ)
    (hφI : ∀ x ∈ I, φ x = SB.zero) (ψ : QuotientSet SA n I → B)
    (hψφ : ∀ a : A, ψ (projection SA n I a) = φ a) (X : QuotientSet SA n I) :
    ψ X = inducedMap SA n I φ X := by
  obtain ⟨a, rfl⟩ := projection_surjective SA n I X
  calc ψ (projection SA n I a) = φ a := hψφ a
    _ = inducedMap SA n I φ (projection SA n I a) := (inducedMap_projection hI hL hφ hφI a).symm

end CliffordMatrixIsomorphism.NecSuf.AlgebraOver
