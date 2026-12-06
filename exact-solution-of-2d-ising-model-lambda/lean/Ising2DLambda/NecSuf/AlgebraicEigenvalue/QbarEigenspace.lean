/-
主張「固有空間はスカラー倍で閉じる」の必要十分版。和で閉じる側の必要十分版は、本文から
参照用ノートへ移した主張とともに `lean/archive/algebraic-eigenvalue-unused-claims/` へ退避した。

証明手順は具体版（`Ising2DLambda.AlgebraicEigenvalue.QbarEigenspace`）と同じである
（作用がスカラー倍を保つことで開く → 固有空間の条件を当てる → 2 つのスカラー倍を入れ替える）。

  使っている性質                なぜ削れないか
  倍: `hact_smul`               作用がスカラー倍を保つこと。鎖の第 1 段。
  倍: `hsmul_comm`              2 つのスカラー倍が交換できること
                                （`c ⊙ (z ⊙ v) = z ⊙ (c ⊙ v)`）。鎖の第 5 段から第 7 段まで。
                                具体版ではこれが値の側の積の結合則と可換性から出る。

削れたもの: **値の型にも列ベクトルの型にも代数構造を一切仮定していない。** 半環も、
有限和も、添字の型が有限であることも、値が代数的数であることも、添字が行配位であることも、
行列であることさえ使っていない。作用は `V → V` の勝手な写像でよい。

スカラー倍で閉じることはスカラー倍どうしの交換を要求する（具体版ではそこが積の可換性である）。

住処: ここに ℝ / ℂ は現れない（型は勝手な型である）。
-/
import Mathlib.Logic.Basic

namespace Ising2DLambda.NecSuf.AlgebraicEigenvalue

/-- 必要十分版（その 2）。作用がスカラー倍を保ち、2 つのスカラー倍が交換できるならば、
固有空間の条件はスカラー倍で閉じる。 -/
theorem eigenspace_smul_necSuf
    {V S : Type*} (act : V → V) (smul : S → V → V)
    (hact_smul : ∀ (c : S) (v : V), act (smul c v) = smul c (act v))
    (hsmul_comm : ∀ (c z : S) (v : V), smul c (smul z v) = smul z (smul c v))
    (z c : S) (v : V) (hv : act v = smul z v) :
    act (smul c v) = smul z (smul c v) :=
  calc act (smul c v)
      = smul c (act v) := hact_smul c v
        -- 第 1 段。作用がスカラー倍を保つこと。
    _ = smul c (smul z v) := by
        -- 第 3 段。固有空間の条件（v ∈ E_A(z)）。
        rw [hv]
    _ = smul z (smul c v) := hsmul_comm c z v
        -- 第 5 段から第 7 段。2 つのスカラー倍の交換（具体版では積の結合則と可換性）。

end Ising2DLambda.NecSuf.AlgebraicEigenvalue
