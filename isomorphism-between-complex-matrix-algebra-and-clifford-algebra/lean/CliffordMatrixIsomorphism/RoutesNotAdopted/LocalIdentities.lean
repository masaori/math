/-
本文から参照用ノート（`structured-latex/notes/`）へ退避した主張 claim_annihilation_generator_times_vacuum_element_is_zero（消滅作用素にあたる元を真空への射影にあたる元に左から掛けると零になる）と claim_vacuum_element_times_creation_generator_is_zero（真空への射影にあたる元に生成作用素にあたる元を右から掛けると零になる） の具体版。
どの定理の証明にも引かれないので、2026-11-28 の Lean の点検（全ての具体版が本文の定理のどれかへ繋がること）で本文から外した。
このファイルはその形式化の記録として残す。繋がり・一対一・未定義の記号の検査はこの置き場を数えない。
-/
import CliffordMatrixIsomorphism.Isomorphism.LocalIdentities.LocalIdentities

namespace CliffordMatrixIsomorphism.Clifford.SplitData

open CliffordMatrixIsomorphism.Isomorphism
open CliffordMatrixIsomorphism.ComplexMatrixAlgebra
open CliffordMatrixIsomorphism.ComplexAlgebra

universe u

noncomputable section

variable {W : Type u} (D : SplitData W)

/-- もとの本文の主張 claim_annihilation_generator_times_vacuum_element_is_zero（参照用ノートへ退避した）：a_i ·_{Cl} P = 0_{Cl}。 -/
theorem annihilation_mul_vacuumElement {i : ℕ} (hi : 1 ≤ i ∧ i ≤ D.M) :
    D.space.cliffordAlgebra.mul (D.annihilation i) D.vacuumElement = D.space.cliffordAlgebra.zero := by
  let A := D.space.cliffordAlgebra
  let x := D.vacuumFactor
  let L := ComplexAlgebra.orderedProduct A (i - 1) x
  let R := ComplexAlgebra.orderedProduct A (D.M - i) (fun r => x (i + r))
  -- 準備：a_i ·_A L = L ·_A a_i
  have hprep : A.mul (D.annihilation i) L = A.mul L (D.annihilation i) :=
    commute_orderedProduct A (D.annihilation i) (i - 1) x fun k hk1 hk =>
      D.annihilation_commute_vacuumFactor hi ⟨hk1, by omega⟩ (by omega)
  calc A.mul (D.annihilation i) D.vacuumElement
      = A.mul (D.annihilation i) (A.mul L (A.mul (x i) R)) := by
        rw [vacuumElement, orderedProduct_singleOut A D.M i hi.1 hi.2 x]
    _ = A.mul (A.mul (D.annihilation i) L) (A.mul (x i) R) := (A.mul_assoc _ _ _).symm
    _ = A.mul (A.mul L (D.annihilation i)) (A.mul (x i) R) := by rw [hprep]
    _ = A.mul L (A.mul (D.annihilation i) (A.mul (x i) R)) := A.mul_assoc _ _ _
    _ = A.mul L (A.mul (A.mul (D.annihilation i) (x i)) R) := by
        rw [A.mul_assoc (D.annihilation i) (x i) R]
    _ = A.mul L (A.mul (A.mul (D.annihilation i) (A.mul (D.annihilation i) (D.creation i))) R) := rfl
    _ = A.mul L (A.mul (A.mul (A.mul (D.annihilation i) (D.annihilation i)) (D.creation i)) R) := by
        rw [A.mul_assoc (D.annihilation i) (D.annihilation i) (D.creation i)]
    _ = A.mul L (A.mul (A.mul A.zero (D.creation i)) R) := by rw [D.annihilation_mul_self i]
    _ = A.mul L (A.mul A.zero R) := by rw [zero_mul_eq_zero A (D.creation i)]
    _ = A.mul L A.zero := by rw [zero_mul_eq_zero A R]
    _ = A.zero := mul_zero_eq_zero A L

/-- もとの本文の主張 claim_vacuum_element_times_creation_generator_is_zero（参照用ノートへ退避した）：P ·_{Cl} a†_i = 0_{Cl}。 -/
theorem vacuumElement_mul_creation {i : ℕ} (hi : 1 ≤ i ∧ i ≤ D.M) :
    D.space.cliffordAlgebra.mul D.vacuumElement (D.creation i) = D.space.cliffordAlgebra.zero := by
  let A := D.space.cliffordAlgebra
  let x := D.vacuumFactor
  let L := ComplexAlgebra.orderedProduct A (i - 1) x
  let R := ComplexAlgebra.orderedProduct A (D.M - i) (fun r => x (i + r))
  -- 準備：a†_i ·_A R = R ·_A a†_i
  have hprep : A.mul (D.creation i) R = A.mul R (D.creation i) :=
    commute_orderedProduct A (D.creation i) (D.M - i) (fun r => x (i + r)) fun r hr1 hr =>
      D.creation_commute_vacuumFactor hi ⟨by omega, by omega⟩ (by omega)
  calc A.mul D.vacuumElement (D.creation i)
      = A.mul (A.mul L (A.mul (x i) R)) (D.creation i) := by
        rw [vacuumElement, orderedProduct_singleOut A D.M i hi.1 hi.2 x]
    _ = A.mul L (A.mul (A.mul (x i) R) (D.creation i)) := A.mul_assoc _ _ _
    _ = A.mul L (A.mul (x i) (A.mul R (D.creation i))) := by rw [A.mul_assoc (x i) R (D.creation i)]
    _ = A.mul L (A.mul (x i) (A.mul (D.creation i) R)) := by rw [hprep]
    _ = A.mul L (A.mul (A.mul (x i) (D.creation i)) R) := by rw [A.mul_assoc (x i) (D.creation i) R]
    _ = A.mul L (A.mul (A.mul (A.mul (D.annihilation i) (D.creation i)) (D.creation i)) R) := rfl
    _ = A.mul L (A.mul (A.mul (D.annihilation i) (A.mul (D.creation i) (D.creation i))) R) := by
        rw [A.mul_assoc (D.annihilation i) (D.creation i) (D.creation i)]
    _ = A.mul L (A.mul (A.mul (D.annihilation i) A.zero) R) := by rw [D.creation_mul_self i]
    _ = A.mul L (A.mul A.zero R) := by rw [mul_zero_eq_zero A (D.annihilation i)]
    _ = A.mul L A.zero := by rw [zero_mul_eq_zero A R]
    _ = A.zero := mul_zero_eq_zero A L

end

end CliffordMatrixIsomorphism.Clifford.SplitData
