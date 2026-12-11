/-
「二次体の正錐は部分体の正錐である」の必要十分版。

具体版と同じ手順（外側の集合 `C := {z | z ∈ F かつ ⟨z,_⟩ ∈ P}` について、台への包含は第一成分から、
和と積の閉性は二元を `F` の元として取り直して元の上の閉性を当て、三分法は外側の三分法の主張から）を、
次の構造だけで行う。
- 外側の型 `K` は零・和・積・符号反転を持つ（正錐の四条件を述べるのに要るだけで、演算の法則は使わない）。
- 台 `F ⊆ K` と、`F` の元の上の集合 `P`。
- `F` の元の和と積 `addE`・`mulE` で、外側へ戻すと `K` の和と積になるもの。
- `P` が `addE`・`mulE` で閉じること（正錐の和と積の閉性の主張）、外側の集合の三分法（外側の三分法の主張）。
-/
import Ising2DLambda.NecSuf.FisherZero.SubfieldPositiveCone

namespace Ising2DLambda.NecSuf.FisherZero

theorem ambient_positiveCone_of_element_closed_necSuf {K : Type}
    [Zero K] [Add K] [Mul K] [Neg K]
    (F : Set K) (P : Set F) (addE mulE : F → F → F)
    (haddE : ∀ ξ η : F, ((addE ξ η : F) : K) = (ξ : K) + (η : K))
    (hmulE : ∀ ξ η : F, ((mulE ξ η : F) : K) = (ξ : K) * (η : K))
    (hPadd : ∀ ξ η : F, ξ ∈ P → η ∈ P → addE ξ η ∈ P)
    (hPmul : ∀ ξ η : F, ξ ∈ P → η ∈ P → mulE ξ η ∈ P)
    (htri : ∀ z, z ∈ F →
      ((z = 0 ∨ z ∈ {w | ∃ hw : w ∈ F, (⟨w, hw⟩ : F) ∈ P} ∨
          -z ∈ {w | ∃ hw : w ∈ F, (⟨w, hw⟩ : F) ∈ P}) ∧
        ¬ (z = 0 ∧ z ∈ {w | ∃ hw : w ∈ F, (⟨w, hw⟩ : F) ∈ P}) ∧
        ¬ (z = 0 ∧ -z ∈ {w | ∃ hw : w ∈ F, (⟨w, hw⟩ : F) ∈ P}) ∧
        ¬ (z ∈ {w | ∃ hw : w ∈ F, (⟨w, hw⟩ : F) ∈ P} ∧
          -z ∈ {w | ∃ hw : w ∈ F, (⟨w, hw⟩ : F) ∈ P}))) :
    IsPositiveConeOn F {w | ∃ hw : w ∈ F, (⟨w, hw⟩ : F) ∈ P} := by
  refine ⟨?_, ?_, ?_, htri⟩
  · -- 台への包含: 外側の集合の元は第一成分で F に属する。
    intro z hz
    exact hz.1
  · -- 和の閉性: x, y を F の元 ξ, η として取り直し、元の上の和の閉性を当てる。
    intro x y hx hy
    rcases hx with ⟨hxF, hxP⟩
    rcases hy with ⟨hyF, hyP⟩
    let ξ : F := ⟨x, hxF⟩
    let η : F := ⟨y, hyF⟩
    have hxy : addE ξ η ∈ P := hPadd ξ η hxP hyP
    have hval : ((addE ξ η : F) : K) = x + y := haddE ξ η
    have hmem : x + y ∈ F := hval ▸ (addE ξ η).property
    refine ⟨hmem, ?_⟩
    have heq : (⟨x + y, hmem⟩ : F) = addE ξ η := Subtype.ext hval.symm
    rw [heq]
    exact hxy
  · -- 積の閉性: 和と同じく、元の上の積の閉性を当てる。
    intro x y hx hy
    rcases hx with ⟨hxF, hxP⟩
    rcases hy with ⟨hyF, hyP⟩
    let ξ : F := ⟨x, hxF⟩
    let η : F := ⟨y, hyF⟩
    have hxy : mulE ξ η ∈ P := hPmul ξ η hxP hyP
    have hval : ((mulE ξ η : F) : K) = x * y := hmulE ξ η
    have hmem : x * y ∈ F := hval ▸ (mulE ξ η).property
    refine ⟨hmem, ?_⟩
    have heq : (⟨x * y, hmem⟩ : F) = mulE ξ η := Subtype.ext hval.symm
    rw [heq]
    exact hxy

end Ising2DLambda.NecSuf.FisherZero
