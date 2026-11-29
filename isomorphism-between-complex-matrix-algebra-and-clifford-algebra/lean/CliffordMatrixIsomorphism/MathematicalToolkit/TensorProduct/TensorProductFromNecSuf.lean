/-
節「テンソル積」の具体版が、必要十分版の K := ℂ への特殊化として得られることを示す導出版。
具体版のファイルはどれも必要十分版を引かない。このファイルだけが両方を引き、
具体版の主張と同じ形の主張 `…_of_necSuf` を、必要十分版の主張に ℂ の性質（mathlib の補題）を渡して示す。

  具体版                                 必要十分版の特殊化
  replaceComponent・basisTuple           …_eq_necSuf（同じ式。rfl）
  IsMultilinearMap・IsTensorProduct      isMultilinearMap_iff_necSuf・isTensorProduct_of_necSuf
  complexValuedMapsVectorSpace           complexValuedMapsVectorSpace_of_necSuf と、具体版との一致（rfl）
  partialOrderedProduct・orderedProduct  …_eq_necSuf（帰納法の各段が rfl）
  coordinateTensor                       coordinateTensor_eq_necSuf（座標の写像は具体版と必要十分版で別々に選ぶので、
                                         1,…,n の番号で値が一致すること `coordinate_eq_necSuf` を通す）
  inducedLinearMap                       inducedLinearMap_eq_necSuf
  各主張                                 …_of_necSuf

n 進の番号付け（`BaseNNumbering.lean`）は ℂ を含まず、具体版と必要十分版に同じ式で別に置いてある。
  natPower・baseNNumbering              natPower_eq_necSuf・baseNNumbering_eq_necSuf（同じ式）
  baseNNumbering_isNumbering・isFiniteSet_maps  …_of_necSuf
-/
import CliffordMatrixIsomorphism.MathematicalToolkit.TensorProduct.CoordinateConstruction
import CliffordMatrixIsomorphism.MathematicalToolkit.FiniteSetSum.FiniteSetSumFromNecSuf
import CliffordMatrixIsomorphism.NecSuf.MathematicalToolkit.TensorProduct.CoordinateConstruction
import CliffordMatrixIsomorphism.MathematicalToolkit.FiniteSetSum.NumberingFromNecSuf

namespace CliffordMatrixIsomorphism.ComplexVectorSpace

universe u v v' w

variable {V : Type u} {U : Type v} {U' : Type v'}

/-! ### ℂ の性質の組 -/

/-- ℂ^X を線型空間にするのに要る ℂ の性質。 -/
theorem complexValuedMapsLaws : NecSuf.VectorSpace.ValuedMapsLaws ℂ where
  add_assoc := _root_.add_assoc
  add_comm := _root_.add_comm
  add_zero := _root_.add_zero
  exists_neg a := ⟨-a, add_neg_cancel a⟩
  mul_assoc := mul_assoc
  one_mul := one_mul
  left_distrib := mul_add
  right_distrib := add_mul

/-! ### 定義の対応 -/

theorem replaceComponent_eq_necSuf {k : ℕ} (v : Tuple V k) (r : Idx k) (x : V) :
    replaceComponent v r x = NecSuf.VectorSpace.replaceComponent v r x := rfl

theorem basisTuple_eq_necSuf (b : ℕ → V) {n k : ℕ} (x : MapsBetweenInitialSegments n k) :
    basisTuple b x = NecSuf.VectorSpace.basisTuple b x := rfl

theorem isMultilinearMap_iff_necSuf (SV : ComplexVectorSpace V) (SU : ComplexVectorSpace U)
    (k : ℕ) (h : Tuple V k → U) :
    IsMultilinearMap SV SU k h ↔ NecSuf.VectorSpace.IsMultilinearMap SV.toNecSuf SU.toNecSuf k h :=
  ⟨fun hh => ⟨hh.map_add, hh.map_smul⟩, fun hh => ⟨hh.map_add, hh.map_smul⟩⟩

/-- 必要十分版の k 重テンソル積は、具体版の k 重テンソル積である（任意の ℂ-線型空間 U を toNecSuf で渡す）。 -/
theorem isTensorProduct_of_necSuf (SV : ComplexVectorSpace V) (k : ℕ) {T : Type v'}
    (ST : ComplexVectorSpace T) (τ : Tuple V k → T)
    (h : NecSuf.VectorSpace.IsTensorProduct.{u, v', w, 0} SV.toNecSuf k ST.toNecSuf τ) :
    IsTensorProduct.{u, v', w} SV k ST τ where
  multilinear := (isMultilinearMap_iff_necSuf SV ST k τ).2 h.multilinear
  universal U SU g hg := by
    obtain ⟨hbar, ⟨hlin, hcomp⟩, huniq⟩ :=
      h.universal U SU.toNecSuf g ((isMultilinearMap_iff_necSuf SV SU k g).1 hg)
    exact ⟨hbar, ⟨(isComplexLinearMap_iff_necSuf ST SU hbar).2 hlin, hcomp⟩,
      fun g' hg' => huniq g' ⟨(isComplexLinearMap_iff_necSuf ST SU g').1 hg'.1, hg'.2⟩⟩

/-- 本文 `claim_complex_valued_maps_on_set_form_complex_vector_space` を、必要十分版に ℂ の性質を渡して得たもの。 -/
def complexValuedMapsVectorSpace_of_necSuf (X : Type u) : ComplexVectorSpace (X → ℂ) :=
  let N := NecSuf.VectorSpace.complexValuedMapsVectorSpace complexValuedMapsLaws X
  { add := N.add
    smul := N.smul
    zero := N.zero
    add_assoc := N.add_assoc
    add_comm := N.add_comm
    add_zero := N.add_zero
    exists_add_inverse := N.exists_add_inverse
    smul_assoc := N.smul_assoc
    one_smul := N.one_smul
    smul_add := N.smul_add
    add_smul := N.add_smul }

theorem complexValuedMapsVectorSpace_eq_of_necSuf (X : Type u) :
    complexValuedMapsVectorSpace X = complexValuedMapsVectorSpace_of_necSuf X := rfl

theorem complexValuedMapsVectorSpace_toNecSuf (X : Type u) :
    (complexValuedMapsVectorSpace X).toNecSuf
      = NecSuf.VectorSpace.complexValuedMapsVectorSpace complexValuedMapsLaws X := rfl

theorem complexNumbersVectorSpace_toNecSuf :
    complexNumbersVectorSpace.toNecSuf = NecSuf.VectorSpace.coefficientsVec complexValuedMapsLaws := rfl

theorem partialOrderedProduct_eq_necSuf (a : ℕ → ℂ) :
    ∀ m : ℕ, partialOrderedProduct a m = NecSuf.partialOrderedProduct a m
  | 0 => rfl
  | m + 1 => by
    show partialOrderedProduct a m * a (m + 1) = NecSuf.partialOrderedProduct a m * a (m + 1)
    rw [partialOrderedProduct_eq_necSuf a m]

theorem orderedProduct_eq_necSuf (k : ℕ) (a : ℕ → ℂ) :
    orderedProduct k a = NecSuf.orderedProduct k a :=
  partialOrderedProduct_eq_necSuf a k

theorem coordinateFactors_eq_necSuf (S : ComplexVectorSpace V) (n : ℕ) (b : ℕ → V)
    (hb : IsBasisFamily S n b) {k : ℕ} (v : Tuple V k) (x : MapsBetweenInitialSegments n k) :
    coordinateFactors S n b hb v x
      = NecSuf.VectorSpace.coordinateFactors S.toNecSuf n b ((isBasisFamily_iff_necSuf S n b).1 hb) v x := by
  unfold coordinateFactors NecSuf.VectorSpace.coordinateFactors
  rw [extendFamily_toNecSuf]
  congr 1
  funext r
  exact coordinate_eq_necSuf S n b hb (x r).1 (x r).2.1 (x r).2.2 (v r)

theorem coordinateTensor_eq_necSuf (S : ComplexVectorSpace V) (n : ℕ) (b : ℕ → V)
    (hb : IsBasisFamily S n b) (k : ℕ) :
    coordinateTensor S n b hb k
      = NecSuf.VectorSpace.coordinateTensor S.toNecSuf n b ((isBasisFamily_iff_necSuf S n b).1 hb) k := by
  funext v x
  show orderedProduct k (coordinateFactors S n b hb v x) = NecSuf.orderedProduct k _
  rw [orderedProduct_eq_necSuf, coordinateFactors_eq_necSuf]

theorem inducedLinearMap_eq_necSuf (SU : ComplexVectorSpace U) (n : ℕ) (b : ℕ → V) (k : ℕ)
    (h : Tuple V k → U) :
    inducedLinearMap SU n b k h = NecSuf.VectorSpace.inducedLinearMap SU.toNecSuf n b k h := by
  funext F
  exact sumOverFiniteSet_eq_necSuf SU _ F _

/-! ### 主張 -/

theorem IsMultilinearMap.comp_linearMap_of_necSuf {SV : ComplexVectorSpace V}
    {SU : ComplexVectorSpace U} {SU' : ComplexVectorSpace U'} {k : ℕ} {h : Tuple V k → U}
    (hh : IsMultilinearMap SV SU k h) {f : U → U'} (hf : IsComplexLinearMap SU SU' f) :
    IsMultilinearMap SV SU' k (fun v => f (h v)) :=
  (isMultilinearMap_iff_necSuf SV SU' k _).2
    (NecSuf.VectorSpace.IsMultilinearMap.comp_linearMap ((isMultilinearMap_iff_necSuf SV SU k h).1 hh)
      ((isComplexLinearMap_iff_necSuf SU SU' f).1 hf))

theorem coordinateTensor_isMultilinear_of_necSuf (S : ComplexVectorSpace V) (n : ℕ) (b : ℕ → V)
    (hb : IsBasisFamily S n b) (k : ℕ) :
    IsMultilinearMap S (coordinateTensorSpace n k) k (coordinateTensor S n b hb k) := by
  rw [isMultilinearMap_iff_necSuf, coordinateTensor_eq_necSuf]
  exact NecSuf.VectorSpace.coordinateTensor_isMultilinear complexValuedMapsLaws complexUniquenessLaws
    mul_comm S.toNecSuf n b _ k

theorem coordinateTensor_basisTuple_of_necSuf (S : ComplexVectorSpace V) (n : ℕ) (b : ℕ → V)
    (hb : IsBasisFamily S n b) (k : ℕ) (x y : MapsBetweenInitialSegments n k) :
    coordinateTensor S n b hb k (basisTuple b x) y = kroneckerDelta x y := by
  rw [coordinateTensor_eq_necSuf]
  exact NecSuf.VectorSpace.coordinateTensor_basisTuple complexUniquenessLaws S.toNecSuf n b _ k x y

/-- 本文 `claim_coordinate_tensor_space_element_is_sum_of_basis_tensors` を、必要十分版から得たもの（名前は `eq_` で始めない。分離の検査が自動生成の等式の補題と見なすため）。 -/
theorem equal_sum_coordinateTensor_basisTuple_of_necSuf (S : ComplexVectorSpace V) (n : ℕ)
    (b : ℕ → V) (hb : IsBasisFamily S n b) (k : ℕ) (F : MapsBetweenInitialSegments n k → ℂ) :
    F = sumOverFiniteSet (coordinateTensorSpace n k) (isFiniteSet_maps n k) F
      (fun x => coordinateTensor S n b hb k (basisTuple b x)) := by
  rw [sumOverFiniteSet_eq_necSuf, coordinateTensor_eq_necSuf]
  exact NecSuf.VectorSpace.eq_sum_coordinateTensor_basisTuple complexValuedMapsLaws
    complexUniquenessLaws mul_comm S.toNecSuf n b _ k F

theorem inducedLinearMap_isLinearMap_of_necSuf (SU : ComplexVectorSpace U) (n : ℕ) (b : ℕ → V)
    (k : ℕ) (h : Tuple V k → U) :
    IsComplexLinearMap (coordinateTensorSpace n k) SU (inducedLinearMap SU n b k h) := by
  rw [isComplexLinearMap_iff_necSuf, inducedLinearMap_eq_necSuf]
  exact NecSuf.VectorSpace.inducedLinearMap_isLinearMap complexValuedMapsLaws (_root_.add_zero 0)
    mul_zero SU.toNecSuf n b k h

theorem multilinear_eq_of_basisTuple_of_necSuf (S : ComplexVectorSpace V)
    (SU : ComplexVectorSpace U) (n : ℕ) (b : ℕ → V) (hb : IsBasisFamily S n b) (k : ℕ)
    (g g' : Tuple V k → U) (hg : IsMultilinearMap S SU k g) (hg' : IsMultilinearMap S SU k g')
    (hagree : ∀ x : MapsBetweenInitialSegments n k, g (basisTuple b x) = g' (basisTuple b x)) :
    g = g' :=
  NecSuf.VectorSpace.multilinear_eq_of_basisTuple (_root_.add_zero 0) S.toNecSuf SU.toNecSuf n b
    ((isBasisFamily_iff_necSuf S n b).1 hb).spans k g g' ((isMultilinearMap_iff_necSuf S SU k g).1 hg)
    ((isMultilinearMap_iff_necSuf S SU k g').1 hg') hagree

theorem inducedLinearMap_comp_coordinateTensor_of_necSuf (S : ComplexVectorSpace V)
    (SU : ComplexVectorSpace U) (n : ℕ) (b : ℕ → V) (hb : IsBasisFamily S n b) (k : ℕ)
    (h : Tuple V k → U) (hh : IsMultilinearMap S SU k h) :
    (fun v => inducedLinearMap SU n b k h (coordinateTensor S n b hb k v)) = h := by
  rw [inducedLinearMap_eq_necSuf, coordinateTensor_eq_necSuf]
  exact NecSuf.VectorSpace.inducedLinearMap_comp_coordinateTensor complexValuedMapsLaws
    complexUniquenessLaws mul_comm S.toNecSuf SU.toNecSuf n b _ k h
    ((isMultilinearMap_iff_necSuf S SU k h).1 hh)

theorem coordinateTensor_isTensorProduct_of_necSuf (S : ComplexVectorSpace V) (n : ℕ) (b : ℕ → V)
    (hb : IsBasisFamily S n b) (k : ℕ) :
    IsTensorProduct.{u, 0, w} S k (coordinateTensorSpace n k) (coordinateTensor S n b hb k) := by
  apply isTensorProduct_of_necSuf
  rw [coordinateTensor_eq_necSuf]
  exact NecSuf.VectorSpace.coordinateTensor_isTensorProduct.{u, w, 0} complexValuedMapsLaws
    complexUniquenessLaws mul_comm S.toNecSuf n b _ k

end CliffordMatrixIsomorphism.ComplexVectorSpace

/-! ### ℂ の中の番号順の積の主張

具体版の番号順の積（`orderedProduct`）とその主張は名前空間 `CliffordMatrixIsomorphism` に在るので、導出版も同じ名前空間に置く
（導出版の名前は、具体版の名前に接尾辞を足したもの）。 -/

namespace CliffordMatrixIsomorphism

open ComplexVectorSpace

theorem orderedProduct_add_in_one_factor_of_necSuf (k r : ℕ) (hr1 : 1 ≤ r) (hrk : r ≤ k)
    (a a' a'' : ℕ → ℂ) (hne : ∀ s : ℕ, 1 ≤ s → s ≤ k → s ≠ r → a s = a' s ∧ a s = a'' s)
    (hr : a r = a' r + a'' r) :
    orderedProduct k a = orderedProduct k a' + orderedProduct k a'' := by
  simp only [orderedProduct_eq_necSuf]
  exact NecSuf.orderedProduct_add_in_one_factor mul_add add_mul k r hr1 hrk a a' a'' hne hr

theorem orderedProduct_smul_in_one_factor_of_necSuf (k r : ℕ) (hr1 : 1 ≤ r) (hrk : r ≤ k) (l : ℂ)
    (a a' : ℕ → ℂ) (hne : ∀ s : ℕ, 1 ≤ s → s ≤ k → s ≠ r → a s = a' s) (hr : a r = l * a' r) :
    orderedProduct k a = l * orderedProduct k a' := by
  simp only [orderedProduct_eq_necSuf]
  exact NecSuf.orderedProduct_smul_in_one_factor mul_assoc k r hr1 hrk l (fun c => mul_comm c l) a a'
    hne hr

theorem orderedProduct_mul_of_necSuf (k : ℕ) (a b : ℕ → ℂ) :
    orderedProduct k a * orderedProduct k b = orderedProduct k (fun s => a s * b s) := by
  simp only [orderedProduct_eq_necSuf]
  exact NecSuf.orderedProduct_mul (one_mul 1) mul_assoc mul_comm k a b

theorem orderedProduct_of_unit_factors_after_of_necSuf (k r : ℕ) (hrk : r ≤ k) (a : ℕ → ℂ)
    (h1 : ∀ s : ℕ, r < s → s ≤ k → a s = 1) :
    orderedProduct k a = partialOrderedProduct a r := by
  rw [orderedProduct_eq_necSuf, partialOrderedProduct_eq_necSuf]
  exact NecSuf.orderedProduct_of_unit_factors_after mul_one k r hrk a h1

theorem orderedProduct_of_zero_factor_of_necSuf (k r : ℕ) (hr1 : 1 ≤ r) (hrk : r ≤ k) (a : ℕ → ℂ)
    (hr : a r = 0) : orderedProduct k a = 0 := by
  rw [orderedProduct_eq_necSuf]
  exact NecSuf.orderedProduct_of_zero_factor mul_assoc (fun c => mul_comm c 0) zero_mul k r hr1 hrk a hr

theorem orderedProduct_eq_of_equal_factors_of_necSuf (k : ℕ) (a a' : ℕ → ℂ) (h : ∀ r : ℕ, 1 ≤ r → r ≤ k → a r = a' r) :
    orderedProduct k a = orderedProduct k a' := by
  rw [orderedProduct_eq_necSuf, orderedProduct_eq_necSuf]
  exact NecSuf.orderedProduct_eq_of_equal_factors k a a' h

end CliffordMatrixIsomorphism

namespace CliffordMatrixIsomorphism

/-! ### n 進の番号付け -/

theorem natPower_eq_necSuf (n : ℕ) : ∀ k : ℕ, natPower n k = NecSuf.natPower n k
  | 0 => rfl
  | k + 1 => congrArg (n * ·) (natPower_eq_necSuf n k)

/-- 具体版の組 (a, r) と必要十分版の組 (a, r) は、m と m' の番号が同じなら同じである（必要十分版の組が
具体版の組の条件を満たすので、具体版の組の一意性 `digit_unique` から従う）。 -/
theorem digitPair_val_eq_necSuf (n k : ℕ) (m : Idx (natPower n (k + 1)))
    (m' : NecSuf.Idx (NecSuf.natPower n (k + 1))) (hm : m.1 = m'.1) :
    digitHigh n k m.1 m.2.1 m.2.2 = NecSuf.digitHigh n k m'.1 m'.2.1 m'.2.2 ∧
      digitLow n k m.1 m.2.1 m.2.2 = NecSuf.digitLow n k m'.1 m'.2.1 m'.2.2 := by
  have hd := NecSuf.digit_decomposition n k m'.1 m'.2.1 m'.2.2
  rw [← natPower_eq_necSuf n k] at hd
  have hu := digit_unique n k m.1 _ _ m.2.1 m.2.2 hd.1.1 hd.2.1.1 hd.2.1.2 (hm.trans hd.2.2)
  exact ⟨hu.1.symm, hu.2.symm⟩

/-- 具体版の η_{n,k}(m)(s) と必要十分版の η_{n,k}(m')(s) は、m と m' の番号が同じなら同じ番号である（k の帰納法。
各段は二つの版の同じ式の行 `baseNNumbering_succ_of_le`・`baseNNumbering_succ_last` を当てる）。 -/
theorem baseNNumbering_val_eq_necSuf (n : ℕ) :
    ∀ (k : ℕ) (m : Idx (natPower n k)) (m' : NecSuf.Idx (NecSuf.natPower n k)), m.1 = m'.1 →
      ∀ s : Idx k, (baseNNumbering n k m s).1 = (NecSuf.baseNNumbering n k m' s).1
  | 0, _, _, _, s => absurd (le_trans s.2.1 s.2.2) (by omega)
  | k + 1, m, m', hm, s => by
    by_cases hs : s.1 ≤ k
    · rw [baseNNumbering_succ_of_le n k m s hs, NecSuf.baseNNumbering_succ_of_le n k m' s hs]
      apply baseNNumbering_val_eq_necSuf n k
      exact (digitPair_val_eq_necSuf n k m m' hm).2
    · rw [baseNNumbering_succ_last n k m s hs, NecSuf.baseNNumbering_succ_last n k m' s hs]
      exact (digitPair_val_eq_necSuf n k m m' hm).1

/-- 本文 `claim_base_n_numbering_is_numbering_of_maps` を、必要十分版から得たもの。
番号の範囲 n^k が二つの版で同じ数であること（`natPower_eq_necSuf`）で番号を写し、単射と全射の条件を必要十分版から得る。 -/
theorem baseNNumbering_isNumbering_of_necSuf (n k : ℕ) :
    IsNumbering (natPower n k) (baseNNumbering n k) := by
  have h := NecSuf.baseNNumbering_isNumbering n k
  have hp := natPower_eq_necSuf n k
  constructor
  · intro m m' hmm'
    let t : NecSuf.Idx (NecSuf.natPower n k) := ⟨m.1, m.2.1, by rw [← hp]; exact m.2.2⟩
    let t' : NecSuf.Idx (NecSuf.natPower n k) := ⟨m'.1, m'.2.1, by rw [← hp]; exact m'.2.2⟩
    have htt : NecSuf.baseNNumbering n k t = NecSuf.baseNNumbering n k t' := by
      funext s
      apply Subtype.ext
      rw [← baseNNumbering_val_eq_necSuf n k m t rfl s, ← baseNNumbering_val_eq_necSuf n k m' t' rfl s, hmm']
    have hval : t.1 = t'.1 := congrArg Subtype.val (h.injective t t' htt)
    exact Subtype.ext hval
  · intro x
    obtain ⟨t, ht⟩ := h.surjective x
    refine ⟨⟨t.1, t.2.1, by rw [hp]; exact t.2.2⟩, ?_⟩
    funext s
    apply Subtype.ext
    rw [baseNNumbering_val_eq_necSuf n k _ t rfl s, ht]

/-- 本文 `claim_base_n_numbering_is_numbering_of_maps` を、必要十分版から得たもの。 -/
theorem isFiniteSet_maps_of_necSuf (n k : ℕ) : IsFiniteSet (MapsBetweenInitialSegments n k) :=
  IsFiniteSet.ofNecSuf (NecSuf.isFiniteSet_maps n k)

end CliffordMatrixIsomorphism
