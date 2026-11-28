/-
本文から参照用ノート（`structured-latex/notes/`）へ退避した主張 claim_decomposition_of_identity_matrix_into_matrix_units（単位行列は対角の行列単位の和である） の具体版。
どの定理の証明にも引かれないので、2026-11-28 の Lean の点検（全ての具体版が本文の定理のどれかへ繋がること）で本文から外した。
このファイルはその形式化の記録として残す。繋がり・一対一・未定義の記号の検査はこの置き場を数えない。
-/
import CliffordMatrixIsomorphism.ComplexMatrixAlgebra.MatrixUnits.MatrixUnits

namespace CliffordMatrixIsomorphism.ComplexMatrixAlgebra

open CliffordMatrixIsomorphism.ComplexVectorSpace

universe u

variable {X : Type u}

open MatrixUnits

/-- もとの本文の主張 claim_decomposition_of_identity_matrix_into_matrix_units（参照用ノートへ退避した）：Σ_{x∈X} 1_ℂ ∗_{Mat_X} E_{x,x} = 1_{Mat_X}。 -/
theorem sum_matrixUnit_diagonal_eq_one (hX : IsFiniteSet X) [DecidableEq X] :
    sumOverFiniteSet (matricesVectorSpace X) hX (fun _ => 1) (fun x => matrixUnit x x) = Mat.one :=
  Mat.ext fun p q => by
  let S := complexNumbersVectorSpace
  -- （準備）1_ℂ ·_{ℂ^vec} ent_{p,q}(E_{x,x}) = δ_{p,x} ·_{ℂ^vec} δ_{q,x}
  have hprep : ∀ x : X, S.smul 1 (entryMap p q (matrixUnit x x))
      = S.smul (kroneckerDelta p x) (kroneckerDelta q x) := fun x => calc
    S.smul 1 (entryMap p q (matrixUnit x x)) = S.smul 1 (Mat.entry (matrixUnit x x) p q) := rfl
    _ = S.smul 1 (kroneckerDelta x p * kroneckerDelta x q) := rfl
    _ = 1 * (kroneckerDelta x p * kroneckerDelta x q) := rfl
    _ = kroneckerDelta x p * kroneckerDelta x q := by
        rw [_root_.one_mul (kroneckerDelta x p * kroneckerDelta x q)]
    _ = kroneckerDelta p x * kroneckerDelta q x := by
        rw [kroneckerDelta_swap x p, kroneckerDelta_swap x q]
    _ = S.smul (kroneckerDelta p x) (kroneckerDelta q x) := rfl
  calc Mat.entry (sumOverFiniteSet (matricesVectorSpace X) hX (fun _ => 1) (fun x => matrixUnit x x)) p q
      = entryMap p q
          (sumOverFiniteSet (matricesVectorSpace X) hX (fun _ => 1) (fun x => matrixUnit x x)) := rfl
    _ = sumOverFiniteSet S hX (fun _ => 1) (fun x => entryMap p q (matrixUnit x x)) :=
        (entryMap_isComplexLinearMap X p q).map_sumOverFiniteSet hX _ _
    _ = sumOverFiniteSet S hX (fun x => kroneckerDelta p x) (fun x => kroneckerDelta q x) :=
        sumOverFiniteSet_congr S hX _ _ _ _ hprep
    _ = kroneckerDelta q p := sumOverFiniteSet_kroneckerDelta S hX (fun x => kroneckerDelta q x) p
    _ = kroneckerDelta p q := kroneckerDelta_swap q p
    _ = Mat.entry (Mat.one : Mat X) p q := rfl

end CliffordMatrixIsomorphism.ComplexMatrixAlgebra
