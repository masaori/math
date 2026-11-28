/-
本文から参照用ノート（`structured-latex/notes/`）へ退避した主張 claim_decomposition_of_identity_matrix_into_matrix_units（単位行列は対角の行列単位の和である） の必要十分版。
どの定理の証明にも引かれないので、2026-11-28 の Lean の点検（全ての具体版が本文の定理のどれかへ繋がること）で本文から外した。
このファイルはその形式化の記録として残す。繋がり・一対一・未定義の記号の検査はこの置き場を数えない。
-/
import CliffordMatrixIsomorphism.NecSuf.ComplexMatrixAlgebra.MatrixUnits.MatrixUnits

namespace CliffordMatrixIsomorphism.NecSuf.ComplexMatrixAlgebra

open CliffordMatrixIsomorphism.NecSuf.VectorSpace

universe u uK

variable {K : Type uK} {X : Type u}

open MatrixUnits

variable [Add K] [Mul K] [One K] [Zero K]

/-- もとの本文の主張 claim_decomposition_of_identity_matrix_into_matrix_units（参照用ノートへ退避した） の必要十分版：Σ_{x∈X} 1 ∗ E_{x,x} = 1。 -/
theorem sum_matrixUnit_diagonal_eq_one (L : ValuedMapsLaws K) (hX : IsFiniteSet X) [DecidableEq X] :
    sumOverFiniteSet (matricesVectorSpace L X) hX (fun _ => 1) (fun x => matrixUnit x x) = Mat.one :=
  Mat.ext fun p q => by
  let S := coefficientsVec L
  -- （準備）1 ·_{K^vec} ent_{p,q}(E_{x,x}) = δ_{p,x} ·_{K^vec} δ_{q,x}
  have hprep : ∀ x : X, S.smul 1 (entryMap p q (matrixUnit x x : Mat K X))
      = S.smul (kroneckerDelta p x) (kroneckerDelta q x) := fun x => calc
    S.smul 1 (entryMap p q (matrixUnit x x : Mat K X))
        = S.smul 1 (Mat.entry (matrixUnit x x : Mat K X) p q) := rfl
    _ = S.smul 1 ((kroneckerDelta x p : K) * kroneckerDelta x q) := rfl
    _ = 1 * ((kroneckerDelta x p : K) * kroneckerDelta x q) := rfl
    _ = (kroneckerDelta x p : K) * kroneckerDelta x q := by
        rw [L.one_mul ((kroneckerDelta x p : K) * kroneckerDelta x q)]
    _ = (kroneckerDelta p x : K) * kroneckerDelta q x := by
        rw [kroneckerDelta_swap x p, kroneckerDelta_swap x q]
    _ = S.smul (kroneckerDelta p x) (kroneckerDelta q x) := rfl
  calc Mat.entry (sumOverFiniteSet (matricesVectorSpace L X) hX (fun _ => 1) (fun x => matrixUnit x x)) p q
      = entryMap p q
          (sumOverFiniteSet (matricesVectorSpace L X) hX (fun _ => 1) (fun x => matrixUnit x x)) := rfl
    _ = sumOverFiniteSet S hX (fun _ => 1) (fun x => entryMap p q (matrixUnit x x : Mat K X)) :=
        (entryMap_isLinearMap L X p q).map_sumOverFiniteSet (L.add_zero 0) hX _ _
    _ = sumOverFiniteSet S hX (fun x => (kroneckerDelta p x : K)) (fun x => (kroneckerDelta q x : K)) :=
        sumOverFiniteSet_congr S hX _ _ _ _ hprep
    _ = kroneckerDelta q p :=
        sumOverFiniteSet_kroneckerDelta S (L.add_zero 0) hX (fun x => (kroneckerDelta q x : K)) p
    _ = kroneckerDelta p q := kroneckerDelta_swap q p
    _ = Mat.entry (Mat.one : Mat K X) p q := rfl

end CliffordMatrixIsomorphism.NecSuf.ComplexMatrixAlgebra
