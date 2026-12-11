/- `claim_sector_value_duality` とその代数的数での版・自己双対点での版の具体版を、必要十分版から導く。 -/
import Ising2DLambda.FisherZero.SectorValueDuality
import Ising2DLambda.NecSuf.FisherZero.SectorValueDuality

namespace Ising2DLambda.FisherZero

open Finset Ising2DLambda.PartitionPolynomial Ising2DLambda.AlgebraicEigenvalue

theorem sectorValueDuality_from_necSuf (L : ℕ) [NeZero L]
    (sector : Fin 2 × Fin 2) {q : ℚ} (hq : q ∈ unitIntervalRationals) :
    intPolynomialEval q (highTemperatureSectorPolynomial L sector) =
      (1 + q) ^ (2 * L ^ 2) *
        intPolynomialEval (kwDualRational q) (sectorGeneratingPolynomial L sector) := by
  classical
  rcases hq with ⟨hqPositive, hqLtOne⟩
  have hOnePlusPositive : 0 < 1 + q := by linarith
  have hOnePlusNe : 1 + q ≠ 0 := ne_of_gt hOnePlusPositive
  have hDual : (1 + q) * kwDualRational q = 1 - q := by
    calc
      (1 + q) * kwDualRational q =
          (1 + q) * ((1 - q) * (1 + q)⁻¹) := by
        rw [kwDualRational]
      _ = (1 - q) * ((1 + q) * (1 + q)⁻¹) := by ring
      _ = (1 - q) * 1 := by rw [mul_inv_cancel₀ hOnePlusNe]
      _ = 1 - q := by rw [mul_one]
  rw [highTemperatureSectorPolynomial, sectorGeneratingPolynomial]
  simp only [intPolynomialEval_sum, intPolynomialEval_mul, intPolynomialEval_pow,
    intPolynomialEval_add, intPolynomialEval_sub, intPolynomialEval_one,
    intPolynomialEval_X, ← hDual]
  exact Ising2DLambda.NecSuf.FisherZero.sector_value_duality_necSuf
    ((Finset.univ : Finset (Finset (Edge L))).filter
      (fun A => IsInTorusHomologySector L A sector))
    (2 * L ^ 2) Finset.card (1 + q) (kwDualRational q)
    (by
      intro A hA
      calc
        A.card ≤ Fintype.card (Edge L) := Finset.card_le_univ A
        _ = 2 * L ^ 2 := card_edge L)

/-- `claim_sector_value_duality_at_algebraic_point` の具体版を必要十分版から導く。
逆元には `(1 + xi)⁻¹` を渡し、`KW(xi) = (1 - xi) * (1 + xi)⁻¹` は定義どおりである。 -/
theorem sectorValueDualityAtAlgebraicPoint_from_necSuf (L : ℕ) [NeZero L]
    (sector : Fin 2 × Fin 2) {xi : Qbar} (hDomain : 1 + xi ≠ 0) :
    qbarPolynomialEval xi (highTemperatureSectorPolynomial L sector) =
      (1 + xi) ^ (2 * L ^ 2) *
        qbarPolynomialEval (kwDualTransform xi) (sectorGeneratingPolynomial L sector) := by
  classical
  rw [highTemperatureSectorPolynomial, sectorGeneratingPolynomial]
  simp only [qbarPolynomialEval_sum, qbarPolynomialEval_mul, qbarPolynomialEval_pow,
    qbarPolynomialEval_add, qbarPolynomialEval_sub, qbarPolynomialEval_one,
    qbarPolynomialEval_X]
  exact Ising2DLambda.NecSuf.FisherZero.sector_value_duality_at_algebraic_point_necSuf
    ((Finset.univ : Finset (Finset (Edge L))).filter
      (fun A => IsInTorusHomologySector L A sector))
    (2 * L ^ 2) Finset.card xi (1 + xi)⁻¹ (mul_inv_cancel₀ hDomain)
    (by
      intro A hA
      calc
        A.card ≤ Fintype.card (Edge L) := Finset.card_le_univ A
        _ = 2 * L ^ 2 := card_edge L)

/-- `claim_self_dual_point_low_high_sector_correspondence` の具体版を必要十分版から導く。
体は `Qbar`、`2 ≠ 0` は `Qbar` の標数零から得る。 -/
theorem selfDualPointLowHighSectorCorrespondence_from_necSuf (L : ℕ) [NeZero L]
    (sector : Fin 2 × Fin 2) (s : Qbar) (hs : s * s = 2) :
    qbarPolynomialEval (-1 + s) (highTemperatureSectorPolynomial L sector) =
      (1 + (-1 + s)) ^ (2 * L ^ 2) *
        qbarPolynomialEval (-1 + s) (sectorGeneratingPolynomial L sector) := by
  classical
  rw [highTemperatureSectorPolynomial, sectorGeneratingPolynomial]
  simp only [qbarPolynomialEval_sum, qbarPolynomialEval_mul, qbarPolynomialEval_pow,
    qbarPolynomialEval_add, qbarPolynomialEval_sub, qbarPolynomialEval_one,
    qbarPolynomialEval_X]
  exact Ising2DLambda.NecSuf.FisherZero.self_dual_point_low_high_sector_correspondence_necSuf
    ((Finset.univ : Finset (Finset (Edge L))).filter
      (fun A => IsInTorusHomologySector L A sector))
    (2 * L ^ 2) Finset.card
    (by
      intro A hA
      calc
        A.card ≤ Fintype.card (Edge L) := Finset.card_le_univ A
        _ = 2 * L ^ 2 := card_edge L)
    s two_ne_zero hs

end Ising2DLambda.FisherZero
