/-
本文から参照用ノート（`structured-latex/notes/`）へ退避した主張 claim_annihilation_generator_times_vacuum_element_is_zero（消滅作用素にあたる元を真空への射影にあたる元に左から掛けると零になる）と claim_vacuum_element_times_creation_generator_is_zero（真空への射影にあたる元に生成作用素にあたる元を右から掛けると零になる） の必要十分版。
どの定理の証明にも引かれないので、2026-11-28 の Lean の点検（全ての具体版が本文の定理のどれかへ繋がること）で本文から外した。
このファイルはその形式化の記録として残す。繋がり・一対一・未定義の記号の検査はこの置き場を数えない。
-/
import CliffordMatrixIsomorphism.NecSuf.Isomorphism.LocalIdentities.LocalIdentities

namespace CliffordMatrixIsomorphism.NecSuf.Clifford.SplitData

open CliffordMatrixIsomorphism.NecSuf.Isomorphism (sign sign_zero sign_succ)
open CliffordMatrixIsomorphism.NecSuf.Isomorphism
  (countBelow countBelow_one countBelow_succ_succ_of_mem countBelow_succ_succ_of_not_mem unionSingleton
    self_mem_unionSingleton mem_unionSingleton_iff_of_ne)
open CliffordMatrixIsomorphism.NecSuf.ComplexMatrixAlgebra (PowerSet)
open CliffordMatrixIsomorphism.NecSuf.AlgebraOver

universe u uK

noncomputable section

variable {K : Type uK} [Add K] [Mul K] [One K] [Zero K] [Neg K] {n : K} (C : CliffordLaws K n)
  {W : Type u} (D : SplitData K W)

/-- もとの本文の主張 claim_annihilation_generator_times_vacuum_element_is_zero（参照用ノートへ退避した） の必要十分版：a_i ·_{Cl} P = 0_{Cl}。 -/
theorem annihilation_mul_vacuumElement (hneg : ∀ a : K, a + -a = 0) {i : ℕ} (hi : 1 ≤ i ∧ i ≤ D.M) :
    ((D.space C).cliffordAlgebra C).mul (D.annihilation C i) (D.vacuumElement C)
      = ((D.space C).cliffordAlgebra C).zero := by
  let A := (D.space C).cliffordAlgebra C
  have h00 : (0 : K) + 0 = 0 := C.congruence.zero_add_zero
  let x := D.vacuumFactor C
  let L := AlgebraOver.orderedProduct A (i - 1) x
  let R := AlgebraOver.orderedProduct A (D.M - i) (fun r => x (i + r))
  -- 準備：a_i ·_A L = L ·_A a_i
  have hprep : A.mul (D.annihilation C i) L = A.mul L (D.annihilation C i) :=
    commute_orderedProduct A (D.annihilation C i) (i - 1) x fun k hk1 hk =>
      D.annihilation_commute_vacuumFactor C hneg hi ⟨hk1, by omega⟩ (by omega)
  calc A.mul (D.annihilation C i) (D.vacuumElement C)
      = A.mul (D.annihilation C i) (A.mul L (A.mul (x i) R)) := by
        rw [vacuumElement, orderedProduct_singleOut A D.M i hi.1 hi.2 x]
    _ = A.mul (A.mul (D.annihilation C i) L) (A.mul (x i) R) := (A.mul_assoc _ _ _).symm
    _ = A.mul (A.mul L (D.annihilation C i)) (A.mul (x i) R) := by rw [hprep]
    _ = A.mul L (A.mul (D.annihilation C i) (A.mul (x i) R)) := A.mul_assoc _ _ _
    _ = A.mul L (A.mul (A.mul (D.annihilation C i) (x i)) R) := by
        rw [A.mul_assoc (D.annihilation C i) (x i) R]
    _ = A.mul L (A.mul (A.mul (D.annihilation C i) (A.mul (D.annihilation C i) (D.creation C i))) R) := rfl
    _ = A.mul L (A.mul (A.mul (A.mul (D.annihilation C i) (D.annihilation C i)) (D.creation C i)) R) := by
        rw [A.mul_assoc (D.annihilation C i) (D.annihilation C i) (D.creation C i)]
    _ = A.mul L (A.mul (A.mul A.zero (D.creation C i)) R) := by rw [D.annihilation_mul_self C hneg i]
    _ = A.mul L (A.mul A.zero R) := by rw [zero_mul_eq_zero h00 A (D.creation C i)]
    _ = A.mul L A.zero := by rw [zero_mul_eq_zero h00 A R]
    _ = A.zero := mul_zero_eq_zero h00 A L

/-- もとの本文の主張 claim_vacuum_element_times_creation_generator_is_zero（参照用ノートへ退避した） の必要十分版：P ·_{Cl} a†_i = 0_{Cl}。 -/
theorem vacuumElement_mul_creation (hneg : ∀ a : K, a + -a = 0) {i : ℕ} (hi : 1 ≤ i ∧ i ≤ D.M) :
    ((D.space C).cliffordAlgebra C).mul (D.vacuumElement C) (D.creation C i)
      = ((D.space C).cliffordAlgebra C).zero := by
  let A := (D.space C).cliffordAlgebra C
  have h00 : (0 : K) + 0 = 0 := C.congruence.zero_add_zero
  let x := D.vacuumFactor C
  let L := AlgebraOver.orderedProduct A (i - 1) x
  let R := AlgebraOver.orderedProduct A (D.M - i) (fun r => x (i + r))
  -- 準備：a†_i ·_A R = R ·_A a†_i
  have hprep : A.mul (D.creation C i) R = A.mul R (D.creation C i) :=
    commute_orderedProduct A (D.creation C i) (D.M - i) (fun r => x (i + r)) fun r hr1 hr =>
      D.creation_commute_vacuumFactor C hneg hi ⟨by omega, by omega⟩ (by omega)
  calc A.mul (D.vacuumElement C) (D.creation C i)
      = A.mul (A.mul L (A.mul (x i) R)) (D.creation C i) := by
        rw [vacuumElement, orderedProduct_singleOut A D.M i hi.1 hi.2 x]
    _ = A.mul L (A.mul (A.mul (x i) R) (D.creation C i)) := A.mul_assoc _ _ _
    _ = A.mul L (A.mul (x i) (A.mul R (D.creation C i))) := by rw [A.mul_assoc (x i) R (D.creation C i)]
    _ = A.mul L (A.mul (x i) (A.mul (D.creation C i) R)) := by rw [hprep]
    _ = A.mul L (A.mul (A.mul (x i) (D.creation C i)) R) := by rw [A.mul_assoc (x i) (D.creation C i) R]
    _ = A.mul L (A.mul (A.mul (A.mul (D.annihilation C i) (D.creation C i)) (D.creation C i)) R) := rfl
    _ = A.mul L (A.mul (A.mul (D.annihilation C i) (A.mul (D.creation C i) (D.creation C i))) R) := by
        rw [A.mul_assoc (D.annihilation C i) (D.creation C i) (D.creation C i)]
    _ = A.mul L (A.mul (A.mul (D.annihilation C i) A.zero) R) := by rw [D.creation_mul_self C hneg i]
    _ = A.mul L (A.mul A.zero R) := by rw [mul_zero_eq_zero h00 A (D.annihilation C i)]
    _ = A.mul L A.zero := by rw [zero_mul_eq_zero h00 A R]
    _ = A.zero := mul_zero_eq_zero h00 A L

end

end CliffordMatrixIsomorphism.NecSuf.Clifford.SplitData
