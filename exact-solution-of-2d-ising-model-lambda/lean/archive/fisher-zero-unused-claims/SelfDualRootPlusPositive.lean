/-
参照用ノートへ移した「根 −1+s の表示」「根 −1+s は正である」の具体版。
もとは Ising2DLambda/FisherZero/SelfDualPositiveRoot.lean に置いていた。
-/
import Ising2DLambda.FisherZero.SelfDualPositiveRoot

namespace Ising2DLambda.FisherZero

open Ising2DLambda.AlgebraicEigenvalue

/-- `claim_self_dual_root_plus_representation` の具体版。 -/
theorem selfDualRootPlus_representation (s : Qbar)
    (hs : s * s = algebraMap ℚ Qbar 2) :
    quadraticRepresentation s (selfDualRootPlus s) = (-1, 1) := by
  -- 本文の第一の所属 `-1+s ∈ Q_s`。表示写像の値の所属は表示対の型で担う。
  have hmem : -1 + s ∈ quadraticFieldSet s := selfDualRootPlus_mem s
  let root : QuadraticFieldElement s := ⟨-1 + s, hmem⟩
  let p : ℚ × ℚ := quadraticRepresentation s root
  have hvalue : algebraMap ℚ Qbar p.1 + algebraMap ℚ Qbar p.2 * s =
      algebraMap ℚ Qbar (-1) + algebraMap ℚ Qbar 1 * s := calc
    _ = -1 + s := (quadraticRepresentation_spec s root).symm
    _ = (-(algebraMap ℚ Qbar 1)) + s :=
      congrArg (fun x : Qbar => -x + s) (map_one (algebraMap ℚ Qbar)).symm
    _ = algebraMap ℚ Qbar (-1) + s :=
      congrArg (fun x : Qbar => x + s) (map_neg (algebraMap ℚ Qbar) (1 : ℚ)).symm
    _ = algebraMap ℚ Qbar (-1) + 1 * s :=
      congrArg (fun x : Qbar => algebraMap ℚ Qbar (-1) + x) (one_mul s).symm
    _ = algebraMap ℚ Qbar (-1) + algebraMap ℚ Qbar 1 * s :=
      congrArg (fun x : Qbar => algebraMap ℚ Qbar (-1) + x * s)
        (map_one (algebraMap ℚ Qbar)).symm
  have hcoeff := quadraticRepresentationUnique s hs p.1 p.2 (-1) 1 hvalue
  exact Prod.ext hcoeff.1 hcoeff.2

/-- `claim_self_dual_root_plus_positive` の具体版。 -/
theorem selfDualRootPlus_mem_positiveCone (s : Qbar)
    (hs : s * s = algebraMap ℚ Qbar 2) :
    selfDualRootPlus s ∈ quadraticPositiveCone s := by
  -- 本文の第一の所属 `-1+s ∈ Q_s`。残る二所属は表示対の型と二つの射影の型で担う。
  have hmem : -1 + s ∈ quadraticFieldSet s := selfDualRootPlus_mem s
  let root : QuadraticFieldElement s := ⟨-1 + s, hmem⟩
  let p : ℚ × ℚ := quadraticRepresentation s root
  let a : ℚ := p.1
  let b : ℚ := p.2
  have hrep : p = (-1, 1) := selfDualRootPlus_representation s hs
  have ha : a = -1 := congrArg Prod.fst hrep
  have hb : b = 1 := congrArg Prod.snd hrep
  -- 本文の二つの符号比較。
  have haNeg : a < 0 := calc
    a = -1 := ha
    _ < 0 := by norm_num
  have hbPos : 0 < b := calc
    (0 : ℚ) < 1 := by norm_num
    _ = b := hb.symm
  -- 本文の平方比較。負号の積と単位元の積を別々の行にする。
  have hSquare : a * a < (2 * b) * b := calc
    a * a = (-1) * (-1) := congrArg (fun x : ℚ => x * x) ha
    _ = 1 * 1 := neg_mul_neg (1 : ℚ) 1
    _ = 1 := one_mul (1 : ℚ)
    _ < 2 := by norm_num
    _ = 2 * 1 := (mul_one (2 : ℚ)).symm
    _ = 2 * (1 * 1) := congrArg (fun x : ℚ => 2 * x) (one_mul (1 : ℚ)).symm
    _ = 2 * (b * b) := congrArg (fun x : ℚ => 2 * (x * x)) hb.symm
    _ = (2 * b) * b := (mul_assoc (2 : ℚ) b b).symm
  -- 正錐の第三条件への挿入。
  exact Or.inr (Or.inr ⟨haNeg, hbPos, hSquare⟩)

end Ising2DLambda.FisherZero
