/-
「分配多項式の値の双対分解」と「双対な点どうしの自由エントロピーの関係」の具体版。
人手証明と同じく、高温展開の多項式恒等式とセクター分解を有理点で評価し、
四セクターの値の双対関係を適用して共通因子を括り出し、
正値性を確認してから対数の加法性と冪の法則を一段ずつ適用する。
住処は Q と Lambda であり、R / C は現れない。
-/
import Ising2DLambda.FisherZero.HighTemperatureSectorDecomposition
import Ising2DLambda.FisherZero.HighTemperaturePolynomial
import Ising2DLambda.FisherZero.LowTemperatureTrivialSectorExpression
import Ising2DLambda.FisherZero.SectorValueDuality
import Ising2DLambda.FreeEntropy.Additivity
import Ising2DLambda.FreeEntropy.AtOne
import Ising2DLambda.FreeEntropy.ValuePositive

namespace Ising2DLambda.FisherZero

open Ising2DLambda.PartitionPolynomial Ising2DLambda.FreeEntropy

noncomputable def dualSectorValueSum (L : ℕ) [NeZero L] (q : ℚ) : ℚ :=
  intPolynomialEval (kwDualRational q) (sectorGeneratingPolynomial L (0, 0)) +
    intPolynomialEval (kwDualRational q) (sectorGeneratingPolynomial L (0, 1)) +
    intPolynomialEval (kwDualRational q) (sectorGeneratingPolynomial L (1, 0)) +
    intPolynomialEval (kwDualRational q) (sectorGeneratingPolynomial L (1, 1))

lemma intPolynomialEval_eq_eval₂ (q : ℚ) (f : Polynomial ℤ) :
    intPolynomialEval q f = Polynomial.eval₂ (Int.castRingHom ℚ) q f := rfl

/-- `claim_partition_value_dual_factorization` の具体版。
人手証明の鎖と同じく、高温展開の多項式恒等式（第 1 の等号）、セクター分解（第 2 の等号）、
四つのセクターへのセクター多項式の値の双対関係（第 4 の等号）、共通因子の括り出し（第 5 の等号）の順に進む。 -/
theorem partitionValueDualFactorization (L : ℕ) [NeZero L]
    {q : ℚ} (hq : q ∈ unitIntervalRationals) :
    2 ^ (L ^ 2) * Polynomial.eval₂ (Int.castRingHom ℚ) q (partitionPolynomial L) =
      (1 + q) ^ (2 * L ^ 2) * dualSectorValueSum L q := by
  have hHigh := congrArg (intPolynomialEval q) (highTemperaturePolynomial_identity L)
  have hDecomposition := congrArg (intPolynomialEval q) (highTemperatureSectorDecomposition L)
  simp only [intPolynomialEval_add] at hDecomposition
  simp only [intPolynomialEval_mul, intPolynomialEval_pow] at hHigh
  have hTwo : intPolynomialEval q 2 = 2 := by
    simp [intPolynomialEval]
  rw [hTwo] at hHigh
  have hHigh' : 2 ^ (L ^ 2) * Polynomial.eval₂ (Int.castRingHom ℚ) q (partitionPolynomial L) =
      intPolynomialEval q (highTemperaturePolynomial L) := by
    rw [← intPolynomialEval_eq_eval₂]
    exact hHigh
  calc
    2 ^ (L ^ 2) * Polynomial.eval₂ (Int.castRingHom ℚ) q (partitionPolynomial L) =
        intPolynomialEval q (highTemperaturePolynomial L) := hHigh'
    _ = intPolynomialEval q (highTemperatureSectorPolynomial L (0, 0)) +
          intPolynomialEval q (highTemperatureSectorPolynomial L (0, 1)) +
          intPolynomialEval q (highTemperatureSectorPolynomial L (1, 0)) +
          intPolynomialEval q (highTemperatureSectorPolynomial L (1, 1)) := hDecomposition
    _ = (1 + q) ^ (2 * L ^ 2) *
            intPolynomialEval (kwDualRational q) (sectorGeneratingPolynomial L (0, 0)) +
          (1 + q) ^ (2 * L ^ 2) *
            intPolynomialEval (kwDualRational q) (sectorGeneratingPolynomial L (0, 1)) +
          (1 + q) ^ (2 * L ^ 2) *
            intPolynomialEval (kwDualRational q) (sectorGeneratingPolynomial L (1, 0)) +
          (1 + q) ^ (2 * L ^ 2) *
            intPolynomialEval (kwDualRational q) (sectorGeneratingPolynomial L (1, 1)) := by
      rw [sectorValueDuality L (0, 0) hq, sectorValueDuality L (0, 1) hq,
        sectorValueDuality L (1, 0) hq, sectorValueDuality L (1, 1) hq]
    _ = (1 + q) ^ (2 * L ^ 2) * dualSectorValueSum L q := by
      simp only [dualSectorValueSum]
      ring

/-- `claim_free_entropy_dual_relation` の具体版。 -/
theorem freeEntropyDualRelation (L : ℕ) [NeZero L]
    {q : ℚ} (hq : q ∈ unitIntervalRationals) :
    (L ^ 2) • generator ⟨2, Nat.prime_two⟩ + freeEntropy L q =
      (2 * L ^ 2) • logRat (1 + q) + logRat (dualSectorValueSum L q) := by
  rcases hq with ⟨hqPos, hqLtOne⟩
  have hOnePlus : 0 < 1 + q := by linarith
  have hZ : 0 < Polynomial.eval₂ (Int.castRingHom ℚ) q (partitionPolynomial L) :=
    partitionPolynomial_eval_pos L hqPos
  have hFactor := partitionValueDualFactorization L ⟨hqPos, hqLtOne⟩
  have hSum : 0 < dualSectorValueSum L q := by
    have hLeft : 0 < 2 ^ (L ^ 2) * Polynomial.eval₂ (Int.castRingHom ℚ) q (partitionPolynomial L) :=
      mul_pos (pow_pos (by norm_num) _) hZ
    have hCommon : 0 < (1 + q) ^ (2 * L ^ 2) := pow_pos hOnePlus _
    nlinarith
  calc
    (L ^ 2) • generator ⟨2, Nat.prime_two⟩ + freeEntropy L q =
        (L ^ 2) • logRat 2 + logRat (Polynomial.eval₂ (Int.castRingHom ℚ) q (partitionPolynomial L)) := by
      rw [freeEntropy, logRat_two]
    _ = logRat (2 ^ (L ^ 2)) + logRat (Polynomial.eval₂ (Int.castRingHom ℚ) q (partitionPolynomial L)) := by
      rw [logRat_pow (by norm_num : (0 : ℚ) < 2)]
    _ = logRat (2 ^ (L ^ 2) * Polynomial.eval₂ (Int.castRingHom ℚ) q (partitionPolynomial L)) := by
      rw [logRat_mul (pow_pos (by norm_num) _) hZ]
    _ = logRat ((1 + q) ^ (2 * L ^ 2) * dualSectorValueSum L q) := by rw [hFactor]
    _ = logRat ((1 + q) ^ (2 * L ^ 2)) + logRat (dualSectorValueSum L q) := by
      rw [logRat_mul (pow_pos hOnePlus _) hSum]
    _ = (2 * L ^ 2) • logRat (1 + q) + logRat (dualSectorValueSum L q) := by
      rw [logRat_pow hOnePlus]

end Ising2DLambda.FisherZero
