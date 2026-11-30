/-
章「複素行列環」の、有限集合で添字づけた行列の集合が ℂ-代数であることの具体版。人手証明と 1 対 1 に対応させる。

  本文のラベル                                                  このファイル
  claim_matrices_indexed_by_finite_set_form_complex_algebra     matricesComplexAlgebra（二つ目の条件の組は定義により
                                                                matricesVectorSpace そのもの）・各条件の定理
                                                                matricesComplexAlgebra_add_assoc ほか

本文の四つの条件の根拠は、欄ごとに次のとおりである。
  環の加法の四つ（一つ目の条件）・スカラー倍の四つ（二つ目の条件）   matricesVectorSpace の欄
  乗法の結合法則                                                     mat_mul_assoc
  乗法の単位元（右・左）                                             mat_mul_one・mat_one_mul
  分配法則（左・右）                                                 mat_mul_add・mat_add_mul
  スカラー倍と乗法の両立（左の因子・右の因子）                       mat_smul_mul_left・mat_smul_mul_right
`ComplexAlgebra` は環の加法の四つと線型空間の加法の四つを重ねて置かない（`ComplexAlgebra/Definitions.lean`）ので、
本文の「二つの組は同じ集合・同じ加法・同じ加法の単位元をもつ」は、二つ目の条件の組 `toComplexVectorSpace` が
`matricesVectorSpace X` と一致すること（rfl）として書く。

必要十分版は `NecSuf/ComplexMatrixAlgebra/MatrixAlgebra/Algebra.lean`、導出版は `MatrixAlgebraFromNecSuf.lean`。
-/
import CliffordMatrixIsomorphism.ComplexMatrixAlgebra.MatrixAlgebra.VectorSpace
import CliffordMatrixIsomorphism.ComplexMatrixAlgebra.MatrixAlgebra.Product
import CliffordMatrixIsomorphism.MathematicalToolkit.ComplexAlgebra.Definitions

namespace CliffordMatrixIsomorphism.ComplexMatrixAlgebra

open CliffordMatrixIsomorphism.ComplexVectorSpace

universe u

variable {X : Type u}

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の一つ目の条件の加法の結合法則（ℂ-線型空間の一つ目の条件と同じ主張。`claim_matrices_indexed_by_finite_set_form_complex_vector_space`）。 -/
theorem matricesComplexAlgebra_add_assoc (A B C : Mat X) :
    Mat.add (Mat.add A B) C = Mat.add A (Mat.add B C) :=
  (matricesVectorSpace X).add_assoc A B C

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の一つ目の条件の加法の交換法則（ℂ-線型空間の条件と同じ主張）。 -/
theorem matricesComplexAlgebra_add_comm (A B : Mat X) :
    Mat.add A B = Mat.add B A :=
  (matricesVectorSpace X).add_comm A B

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の一つ目の条件の加法の単位元（ℂ-線型空間の条件と同じ主張）。 -/
theorem matricesComplexAlgebra_add_zero (A : Mat X) :
    Mat.add A Mat.zero = A :=
  (matricesVectorSpace X).add_zero A

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の一つ目の条件の加法の逆元（ℂ-線型空間の条件と同じ主張）。 -/
theorem matricesComplexAlgebra_exists_add_inverse (A : Mat X) :
    ∃ A' : Mat X, Mat.add A A' = Mat.zero :=
  (matricesVectorSpace X).exists_add_inverse A

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の一つ目の条件の乗法の結合法則（`claim_matrix_product_is_associative`）。 -/
theorem matricesComplexAlgebra_mul_assoc (hX : IsFiniteSet X) (A B C : Mat X) :
    Mat.mul hX (Mat.mul hX A B) C = Mat.mul hX A (Mat.mul hX B C) :=
  mat_mul_assoc hX A B C

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の一つ目の条件の乗法の単位元（右。`claim_identity_matrix_is_right_unit_of_matrix_product`）。 -/
theorem matricesComplexAlgebra_mul_one (hX : IsFiniteSet X) [DecidableEq X] (A : Mat X) :
    Mat.mul hX A Mat.one = A :=
  mat_mul_one hX A

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の一つ目の条件の乗法の単位元（左。`claim_identity_matrix_is_left_unit_of_matrix_product`）。 -/
theorem matricesComplexAlgebra_one_mul (hX : IsFiniteSet X) [DecidableEq X] (A : Mat X) :
    Mat.mul hX Mat.one A = A :=
  mat_one_mul hX A

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の一つ目の条件の分配法則（左。`claim_matrix_product_distributes_over_sum_in_right_factor`）。 -/
theorem matricesComplexAlgebra_left_distrib (hX : IsFiniteSet X) (A B C : Mat X) :
    Mat.mul hX A (Mat.add B C) = Mat.add (Mat.mul hX A B) (Mat.mul hX A C) :=
  mat_mul_add hX A B C

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の一つ目の条件の分配法則（右。`claim_matrix_product_distributes_over_sum_in_left_factor`）。 -/
theorem matricesComplexAlgebra_right_distrib (hX : IsFiniteSet X) (A B C : Mat X) :
    Mat.mul hX (Mat.add A B) C = Mat.add (Mat.mul hX A C) (Mat.mul hX B C) :=
  mat_add_mul hX A B C

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の二つ目の条件のスカラー倍の結合法則（ℂ-線型空間の条件と同じ主張）。 -/
theorem matricesComplexAlgebra_smul_assoc (l m : ℂ) (A : Mat X) :
    Mat.smul (l * m) A = Mat.smul l (Mat.smul m A) :=
  (matricesVectorSpace X).smul_assoc l m A

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の二つ目の条件のスカラー倍の単位元（ℂ-線型空間の条件と同じ主張）。 -/
theorem matricesComplexAlgebra_one_smul (A : Mat X) :
    Mat.smul 1 A = A :=
  (matricesVectorSpace X).one_smul A

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の二つ目の条件のベクトルの加法についての分配法則（ℂ-線型空間の条件と同じ主張）。 -/
theorem matricesComplexAlgebra_smul_add (l : ℂ) (A B : Mat X) :
    Mat.smul l (Mat.add A B) = Mat.add (Mat.smul l A) (Mat.smul l B) :=
  (matricesVectorSpace X).smul_add l A B

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の二つ目の条件のスカラーの加法についての分配法則（ℂ-線型空間の条件と同じ主張）。 -/
theorem matricesComplexAlgebra_add_smul (l m : ℂ) (A : Mat X) :
    Mat.smul (l + m) A = Mat.add (Mat.smul l A) (Mat.smul m A) :=
  (matricesVectorSpace X).add_smul l m A

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の三つ目の条件（`claim_scalar_multiple_is_compatible_with_matrix_product_in_left_factor`）。 -/
theorem matricesComplexAlgebra_smul_mul_left (hX : IsFiniteSet X) (l : ℂ) (A B : Mat X) :
    Mat.smul l (Mat.mul hX A B) = Mat.mul hX (Mat.smul l A) B :=
  mat_smul_mul_left hX l A B

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra` の四つ目の条件（`claim_scalar_multiple_is_compatible_with_matrix_product_in_right_factor`）。 -/
theorem matricesComplexAlgebra_smul_mul_right (hX : IsFiniteSet X) (l : ℂ) (A B : Mat X) :
    Mat.smul l (Mat.mul hX A B) = Mat.mul hX A (Mat.smul l B) :=
  mat_smul_mul_right hX l A B

/-- 本文 `claim_matrices_indexed_by_finite_set_form_complex_algebra`：
(Mat_X(ℂ), +_{Mat_X}, ·_{Mat_X}, ∗_{Mat_X}, 0_{Mat_X}, 1_{Mat_X}) は ℂ-代数である。各条件は上の定理による。 -/
noncomputable def matricesComplexAlgebra (hX : IsFiniteSet X) [DecidableEq X] : ComplexAlgebra (Mat X) where
  add := Mat.add
  mul := Mat.mul hX
  zero := Mat.zero
  one := Mat.one
  add_assoc := matricesComplexAlgebra_add_assoc
  add_comm := matricesComplexAlgebra_add_comm
  add_zero := matricesComplexAlgebra_add_zero
  exists_add_inverse := matricesComplexAlgebra_exists_add_inverse
  mul_assoc := matricesComplexAlgebra_mul_assoc hX
  mul_one := matricesComplexAlgebra_mul_one hX
  one_mul := matricesComplexAlgebra_one_mul hX
  left_distrib := matricesComplexAlgebra_left_distrib hX
  right_distrib := matricesComplexAlgebra_right_distrib hX
  smul := Mat.smul
  smul_assoc := matricesComplexAlgebra_smul_assoc
  one_smul := matricesComplexAlgebra_one_smul
  smul_add := matricesComplexAlgebra_smul_add
  add_smul := matricesComplexAlgebra_add_smul
  smul_mul_left := matricesComplexAlgebra_smul_mul_left hX
  smul_mul_right := matricesComplexAlgebra_smul_mul_right hX

end CliffordMatrixIsomorphism.ComplexMatrixAlgebra
