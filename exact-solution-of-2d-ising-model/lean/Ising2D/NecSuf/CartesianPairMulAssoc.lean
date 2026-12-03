/-
# 組の積の結合律（**必要十分版**）

具体版: `Ising2D/MathematicalTools/SetNotationAndComplexCartesianArithmetic/ClaimComplexMultiplicationIsAssociative.lean`
（人手 `complex_multiplication_is_associative`）。具体版をこのファイルの系として導くのは
`Ising2D/MathematicalTools/SetNotationAndComplexCartesianArithmetic/ClaimComplexMultiplicationIsAssociativeFromNecSuf.lean`。

具体版の `calc` の段と、このファイルの `calc` の段は同じ番号で対応する（1・2 段目と 16・17 段目は組の積の定義、
3・15 段目は `hsubDef`、4 段目は `hrdistrib`、5 段目は `hnegMul`、6・12 段目は `hnegAdd`、7 段目は `hmulAssoc`、
8・10・11 段目は `haddAssoc`、9 段目は `haddComm`、13 段目は `hmulNeg`、14 段目は `hldistrib`）。

## 何が効いているか / 効いていないか

- 効くのは、組の積の式 `(a, b)(c, d) = (ac − bd, ad + bc)` と、係数での次の等式だけである:
  差の定義 `y − t = y + (−t)`、左右の分配律、積の結合律、和の結合律と可換律、`(−x)t = −(xt)`・`x(−t) = −(xt)`・`−(x + y) = (−x) + (−y)`。
- 係数の積の可換律、単位元（`0`・`1`）、`−x` が和の逆元であること、係数が実数であることは効いていない。
  とくに積の可換律は効いていないので、具体版の鎖は可換でない係数でも同じ手順で閉じる。
- どの仮定も、上に書いた段で使い、外すと具体版と同じ手順では閉じない。
-/
import Ising2D.NecSuf.CartesianPairMulZero

namespace Ising2D.NecSuf

/-- **`complex_multiplication_is_associative`** の必要十分版: 組の積で `(p q) r = p (q r)`。 -/
theorem cartesianPairMul_assoc {R : Type*} [Mul R] [Add R] [Sub R] [Neg R]
    (hsubDef : ∀ y t : R, y - t = y + -t)
    (hrdistrib : ∀ x y t : R, (x + y) * t = x * t + y * t)
    (hldistrib : ∀ x y t : R, x * (y + t) = x * y + x * t)
    (hmulAssoc : ∀ x y t : R, (x * y) * t = x * (y * t))
    (haddAssoc : ∀ x y t : R, (x + y) + t = x + (y + t))
    (haddComm : ∀ x y : R, x + y = y + x)
    (hnegMul : ∀ x t : R, (-x) * t = -(x * t))
    (hmulNeg : ∀ x t : R, x * (-t) = -(x * t))
    (hnegAdd : ∀ x y : R, -(x + y) = (-x) + (-y))
    (p q r : R × R) :
    cartesianPairMul (cartesianPairMul p q) r = cartesianPairMul p (cartesianPairMul q r) := by
  obtain ⟨a, b⟩ := p
  obtain ⟨c, d⟩ := q
  obtain ⟨e, f⟩ := r
  exact
    calc cartesianPairMul (cartesianPairMul (a, b) (c, d)) (e, f)
        = cartesianPairMul (a * c - b * d, a * d + b * c) (e, f) := rfl   -- 1 段目: 組の積の定義
      _ = ((a * c - b * d) * e - (a * d + b * c) * f, (a * c - b * d) * f + (a * d + b * c) * e) := rfl  -- 2 段目
      _ = ((a * c + -(b * d)) * e + -((a * d + b * c) * f), (a * c + -(b * d)) * f + (a * d + b * c) * e) := by
          rw [hsubDef (a * c) (b * d), hsubDef ((a * c + -(b * d)) * e) ((a * d + b * c) * f)]  -- 3 段目
      _ = (((a * c) * e + (-(b * d)) * e) + -((a * d) * f + (b * c) * f),
            ((a * c) * f + (-(b * d)) * f) + ((a * d) * e + (b * c) * e)) := by
          rw [hrdistrib (a * c) (-(b * d)) e, hrdistrib (a * d) (b * c) f,
            hrdistrib (a * c) (-(b * d)) f, hrdistrib (a * d) (b * c) e]  -- 4 段目
      _ = (((a * c) * e + -((b * d) * e)) + -((a * d) * f + (b * c) * f),
            ((a * c) * f + -((b * d) * f)) + ((a * d) * e + (b * c) * e)) := by
          rw [hnegMul (b * d) e, hnegMul (b * d) f]                        -- 5 段目
      _ = (((a * c) * e + -((b * d) * e)) + (-((a * d) * f) + -((b * c) * f)),
            ((a * c) * f + -((b * d) * f)) + ((a * d) * e + (b * c) * e)) := by
          rw [hnegAdd ((a * d) * f) ((b * c) * f)]                          -- 6 段目
      _ = ((a * (c * e) + -(b * (d * e))) + (-(a * (d * f)) + -(b * (c * f))),
            (a * (c * f) + -(b * (d * f))) + (a * (d * e) + b * (c * e))) := by
          rw [hmulAssoc a c e, hmulAssoc b d e, hmulAssoc a d f, hmulAssoc b c f,
            hmulAssoc a c f, hmulAssoc b d f, hmulAssoc a d e, hmulAssoc b c e]  -- 7 段目
      _ = (a * (c * e) + (-(b * (d * e)) + (-(a * (d * f)) + -(b * (c * f)))),
            a * (c * f) + (-(b * (d * f)) + (a * (d * e) + b * (c * e)))) := by
          rw [haddAssoc (a * (c * e)) (-(b * (d * e))) (-(a * (d * f)) + -(b * (c * f))),
            haddAssoc (a * (c * f)) (-(b * (d * f))) (a * (d * e) + b * (c * e))]  -- 8 段目
      _ = (a * (c * e) + ((-(a * (d * f)) + -(b * (c * f))) + -(b * (d * e))),
            a * (c * f) + ((a * (d * e) + b * (c * e)) + -(b * (d * f)))) := by
          rw [haddComm (-(b * (d * e))) (-(a * (d * f)) + -(b * (c * f))),
            haddComm (-(b * (d * f))) (a * (d * e) + b * (c * e))]         -- 9 段目
      _ = (a * (c * e) + (-(a * (d * f)) + (-(b * (c * f)) + -(b * (d * e)))),
            a * (c * f) + (a * (d * e) + (b * (c * e) + -(b * (d * f))))) := by
          rw [haddAssoc (-(a * (d * f))) (-(b * (c * f))) (-(b * (d * e))),
            haddAssoc (a * (d * e)) (b * (c * e)) (-(b * (d * f)))]       -- 10 段目
      _ = ((a * (c * e) + -(a * (d * f))) + (-(b * (c * f)) + -(b * (d * e))),
            (a * (c * f) + a * (d * e)) + (b * (c * e) + -(b * (d * f)))) := by
          rw [← haddAssoc (a * (c * e)) (-(a * (d * f))) (-(b * (c * f)) + -(b * (d * e))),
            ← haddAssoc (a * (c * f)) (a * (d * e)) (b * (c * e) + -(b * (d * f)))]  -- 11 段目
      _ = ((a * (c * e) + -(a * (d * f))) + -(b * (c * f) + b * (d * e)),
            (a * (c * f) + a * (d * e)) + (b * (c * e) + -(b * (d * f)))) := by
          rw [← hnegAdd (b * (c * f)) (b * (d * e))]                        -- 12 段目
      _ = ((a * (c * e) + a * (-(d * f))) + -(b * (c * f) + b * (d * e)),
            (a * (c * f) + a * (d * e)) + (b * (c * e) + b * (-(d * f)))) := by
          rw [← hmulNeg a (d * f), ← hmulNeg b (d * f)]                    -- 13 段目
      _ = (a * (c * e + -(d * f)) + -(b * (c * f + d * e)),
            a * (c * f + d * e) + b * (c * e + -(d * f))) := by
          rw [← hldistrib a (c * e) (-(d * f)), ← hldistrib b (c * f) (d * e),
            ← hldistrib a (c * f) (d * e), ← hldistrib b (c * e) (-(d * f))]  -- 14 段目
      _ = (a * (c * e - d * f) - b * (c * f + d * e), a * (c * f + d * e) + b * (c * e - d * f)) := by
          rw [← hsubDef (c * e) (d * f), ← hsubDef (a * (c * e - d * f)) (b * (c * f + d * e))]  -- 15 段目
      _ = cartesianPairMul (a, b) (c * e - d * f, c * f + d * e) := rfl     -- 16 段目: 組の積の定義
      _ = cartesianPairMul (a, b) (cartesianPairMul (c, d) (e, f)) := rfl   -- 17 段目: 組の積の定義

end Ising2D.NecSuf
