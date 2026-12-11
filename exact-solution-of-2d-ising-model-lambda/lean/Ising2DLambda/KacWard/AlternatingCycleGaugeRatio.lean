/-
「短い対と基準の長い対の対角変換因子の比」（claim_alternating_cycle_gauge_ratio）の具体版。
実際の対角変換の成分 u_e（diagonalGaugeWeight）、v_e（diagonalGaugeInverseWeight）と
重み w_{e,f}（gaugePairWeight）について、本文の証明の段を次の順に示す。必要十分版は呼ばない。
  準備: v_e = u_e⁻¹（def_diagonal_gauge、claim_diagonal_gauge_inverse）→ diagonalGaugeInverseWeight_eq_inv。
    全ての u_e は非零 → diagonalGaugeWeight_ne_zero。反転した方向の代表との差（def_direction_standard_representative
    の四つの値の比較）→ directionStandardRepresentative_reversal_double。
  一つ目の式鎖（三等号。各辺の比の平方は負の一）→ diagonalGaugeWeight_reversal_ratio_sq。
  二つ目の式鎖（六等号。比の値は (-1)^k）→ alternating_cycle_gauge_ratio_quotient。
    巡回再添字付けの段 → prod_fin_cyclic_pred。
  分母の非零（claim_gauge_pair_weight_nonzero）→ longPairWeight_prod_ne_zero。
  三つ目の式鎖（二等号。長い対の重みの積を掛け戻す）→ alternating_cycle_gauge_ratio。
閉路の添字は Fin (m + 1) の巡回の減法で読む（本文の ℤ/kℤ で k = m + 1）。
閉路の性質（非後退・交互閉路）は使わないので、任意の巡回辺列について述べる。
-/
import Ising2DLambda.KacWard.GaugedTerminalSkew
import Ising2DLambda.KacWard.GaugePairWeightNonzero
import Ising2DLambda.KacWard.EdgeDistinctCrossingEliminationParity

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
open scoped BigOperators

/-- 本文の準備の v_e = u_e⁻¹。def_diagonal_gauge の対角成分と、claim_diagonal_gauge_inverse の
    UV = I の (e,e) 成分から得る。 -/
lemma diagonalGaugeInverseWeight_eq_inv {L : ℕ} (z : Qbar) (hz : z ^ (4 : ℕ) = -1)
    (s : SpinStructure) (e : OrientedEdge L) :
    diagonalGaugeInverseWeight z s e = (diagonalGaugeWeight z s e)⁻¹ := by
  have h := congrFun (congrFun (diagonalGauge_mul_inverse L z hz s).1 e) e
  have hentry : (diagonalGauge L z s * diagonalGaugeInverse L z s) e e =
      diagonalGaugeWeight z s e * diagonalGaugeInverseWeight z s e := by
    rw [Matrix.mul_apply, Finset.sum_eq_single e]
    · simp [diagonalGauge, diagonalGaugeInverse]
    · intro g _ hg
      simp [diagonalGauge, hg]
    · intro he
      exact absurd (Finset.mem_univ e) he
  rw [hentry, Matrix.one_apply_eq] at h
  exact eq_inv_of_mul_eq_one_right h

/-- 本文の準備の「全ての u_e は非零」。def_diagonal_gauge の u_e は ζ₈ の冪の積である。 -/
lemma diagonalGaugeWeight_ne_zero {L : ℕ} (z : Qbar) (hz : z ≠ 0)
    (s : SpinStructure) (e : OrientedEdge L) : diagonalGaugeWeight z s e ≠ 0 :=
  mul_ne_zero (zpow_ne_zero _ hz) (zpow_ne_zero _ hz)

/-- 本文の準備: def_direction_standard_representative の四つの値を比べると、方向番号を 2 ずらした
    代表と元の代表の差は 2 または -2 なので、その二倍は四または負の四である（四つの値の確認）。 -/
lemma directionStandardRepresentative_reversal_double (d : ZMod 4) :
    2 * (directionStandardRepresentative (d + 2) - directionStandardRepresentative d) = 4 ∨
      2 * (directionStandardRepresentative (d + 2) - directionStandardRepresentative d) = -4 := by
  fin_cases d <;> decide

/-- 本文の一つ目の式鎖（三等号）。各辺について (u_e / u_{ι(e)})² = -1。
    calc の初めの五段が一行目（def_diagonal_gauge と、def_twist_parity による反転でのねじれ偶奇の一致
    `hq`。指数の整理は同じ根拠の ring）、六段目が二行目の claim_reversal_direction_shift、
    七段目が二行目の def_direction_standard_representative と三行目（ζ₈⁴ = ζ₈⁻⁴ = -1）である。 -/
theorem diagonalGaugeWeight_reversal_ratio_sq {L : ℕ} (z : Qbar) (hz : z ^ (4 : ℕ) = -1)
    (s : SpinStructure) (e : OrientedEdge L) :
    (diagonalGaugeWeight z s e / diagonalGaugeWeight z s (reversal e)) ^ (2 : ℕ) = -1 := by
  have hnz := diagonalGauge_root_ne_zero z hz
  let p := directionGaugeExponent e
  let p' := directionGaugeExponent (reversal e)
  let q := twistGaugeExponent s e
  have hq : twistGaugeExponent s (reversal e) = q := rfl
  have hfour : z ^ (4 : ℤ) = -1 := (zpow_natCast z 4).trans hz
  have hnegfour : z ^ (-4 : ℤ) = -1 := by
    rw [zpow_neg, hfour, inv_neg, inv_one]
  calc
    (diagonalGaugeWeight z s e / diagonalGaugeWeight z s (reversal e)) ^ (2 : ℕ) =
        ((z ^ p * z ^ q) / (z ^ p' * z ^ q)) ^ (2 : ℕ) := by
      simp only [diagonalGaugeWeight, hq, p, p', q]
    _ = (z ^ (p + q) / z ^ (p' + q)) ^ (2 : ℕ) := by
      rw [zpow_add₀ hnz, zpow_add₀ hnz]
    _ = (z ^ ((p + q) - (p' + q))) ^ (2 : ℕ) := by rw [zpow_sub₀ hnz]
    _ = z ^ (((p + q) - (p' + q)) * 2) := by
      rw [zpow_mul]
      exact (zpow_natCast _ 2).symm
    _ = z ^ (2 * (directionStandardRepresentative (directionNumber (reversal e)) -
          directionStandardRepresentative (directionNumber e))) := by
      congr 1
      simp only [p, p', directionGaugeExponent]
      ring
    _ = z ^ (2 * (directionStandardRepresentative (directionNumber e + 2) -
          directionStandardRepresentative (directionNumber e))) := by
      rw [directionNumber_reversal]
    _ = -1 := by
      rcases directionStandardRepresentative_reversal_double (directionNumber e) with h | h
      · rw [h, hfour]
      · rw [h, hnegfour]

/-- 本文の「分母は claim_gauge_pair_weight_nonzero により非零である」。各因子が非零なので積も非零。 -/
lemma longPairWeight_prod_ne_zero {L : ℕ} (z : Qbar) (hz : z ^ (4 : ℕ) = -1)
    (s : SpinStructure) {m : ℕ} (γ : Fin (m + 1) → OrientedEdge L) :
    ∏ r : Fin (m + 1), gaugePairWeight z s (γ r) (reversal (γ r)) ≠ 0 :=
  Finset.prod_ne_zero_iff.mpr fun _ _ => gaugePairWeight_ne_zero z hz s _ _

/-- 本文の二つ目の式鎖の二行目の根拠「有限積の巡回再添字付け」: 添字を一つずらしても積は変わらない。 -/
lemma prod_fin_cyclic_pred {m : ℕ} (f : Fin (m + 1) → Qbar) :
    ∏ r : Fin (m + 1), f (r - 1) = ∏ r : Fin (m + 1), f r :=
  Fintype.prod_equiv (Equiv.subRight (1 : Fin (m + 1))) _ _ (fun _ => rfl)

/-- 本文の二つ目の式鎖（六等号）。短い対と長い対の重みの積の比は (-1)^k である。
    一行目は def_gauged_terminal_matrix の定義（rfl）。三行目「非零の共通因子の約分」は、
    商の積への分配と ζ₈² の約分の二段で書く。 -/
theorem alternating_cycle_gauge_ratio_quotient {L : ℕ} (z : Qbar) (hz : z ^ (4 : ℕ) = -1)
    (s : SpinStructure) {m : ℕ} (γ : Fin (m + 1) → OrientedEdge L) :
    (∏ r : Fin (m + 1), gaugePairWeight z s (reversal (γ (r - 1))) (γ r)) /
        (∏ r : Fin (m + 1), gaugePairWeight z s (γ r) (reversal (γ r))) =
      (-1) ^ (m + 1) := by
  have hnz := diagonalGauge_root_ne_zero z hz
  have htwo : z ^ (2 : ℕ) ≠ 0 := pow_ne_zero 2 hnz
  let u : OrientedEdge L → Qbar := diagonalGaugeWeight z s
  let v : OrientedEdge L → Qbar := diagonalGaugeInverseWeight z s
  calc
    (∏ r : Fin (m + 1), gaugePairWeight z s (reversal (γ (r - 1))) (γ r)) /
        (∏ r : Fin (m + 1), gaugePairWeight z s (γ r) (reversal (γ r))) =
        (∏ r : Fin (m + 1), z ^ (2 : ℕ) * (v (reversal (γ (r - 1))) * u (γ r))) /
          (∏ r : Fin (m + 1), z ^ (2 : ℕ) * (v (γ r) * u (reversal (γ r)))) := rfl
    -- 二行目: 有限積の巡回再添字付け（prod_fin_cyclic_pred）。
    _ = (∏ r : Fin (m + 1), z ^ (2 : ℕ) * (v (reversal (γ r)) * u (γ r))) /
          (∏ r : Fin (m + 1), z ^ (2 : ℕ) * (v (γ r) * u (reversal (γ r)))) := by
      congr 1
      calc
        ∏ r : Fin (m + 1), z ^ (2 : ℕ) * (v (reversal (γ (r - 1))) * u (γ r)) =
            (∏ r : Fin (m + 1), z ^ (2 : ℕ)) *
              ((∏ r : Fin (m + 1), v (reversal (γ (r - 1)))) * ∏ r : Fin (m + 1), u (γ r)) := by
          rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib]
        _ = (∏ r : Fin (m + 1), z ^ (2 : ℕ)) *
              ((∏ r : Fin (m + 1), v (reversal (γ r))) * ∏ r : Fin (m + 1), u (γ r)) := by
          rw [prod_fin_cyclic_pred (fun r => v (reversal (γ r)))]
        _ = ∏ r : Fin (m + 1), z ^ (2 : ℕ) * (v (reversal (γ r)) * u (γ r)) := by
          rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib]
    -- 三行目の前半: 商の積への分配。
    _ = ∏ r : Fin (m + 1), (z ^ (2 : ℕ) * (v (reversal (γ r)) * u (γ r))) /
          (z ^ (2 : ℕ) * (v (γ r) * u (reversal (γ r)))) :=
      (Finset.prod_div_distrib _ _).symm
    -- 三行目の後半: 非零の共通因子 ζ₈² の約分。
    _ = ∏ r : Fin (m + 1), (v (reversal (γ r)) * u (γ r)) / (v (γ r) * u (reversal (γ r))) := by
      refine Finset.prod_congr rfl fun r _ => ?_
      exact mul_div_mul_left _ _ htwo
    -- 四行目: v_e = u_e⁻¹（diagonalGaugeInverseWeight_eq_inv）と u_e の非零。
    _ = ∏ r : Fin (m + 1), (u (γ r) / u (reversal (γ r))) ^ (2 : ℕ) := by
      refine Finset.prod_congr rfl fun r _ => ?_
      have hu := diagonalGaugeWeight_ne_zero z hnz s (γ r)
      have hu' := diagonalGaugeWeight_ne_zero z hnz s (reversal (γ r))
      simp only [v, u, diagonalGaugeInverseWeight_eq_inv z hz]
      field_simp
    -- 五行目: 一つ目の式鎖で求めた各因子の値。
    _ = ∏ _r : Fin (m + 1), (-1 : Qbar) := by
      refine Finset.prod_congr rfl fun r _ => ?_
      exact diagonalGaugeWeight_reversal_ratio_sq z hz s (γ r)
    -- 六行目: 有限積の定義（定数の積は冪）。
    _ = (-1) ^ (m + 1) := by
      rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin]

/-- 本文の主張。短い標識の対の重みの積は、長い標識の対の重みの積の (-1)^k 倍である。
    証明は本文の三つ目の式鎖（二等号）。 -/
theorem alternating_cycle_gauge_ratio {L : ℕ} (z : Qbar) (hz : z ^ (4 : ℕ) = -1)
    (s : SpinStructure) {m : ℕ} (γ : Fin (m + 1) → OrientedEdge L) :
    ∏ r : Fin (m + 1), gaugePairWeight z s (reversal (γ (r - 1))) (γ r) =
      (-1) ^ (m + 1) * ∏ r : Fin (m + 1), gaugePairWeight z s (γ r) (reversal (γ r)) := by
  have hlong := longPairWeight_prod_ne_zero z hz s γ
  calc
    ∏ r : Fin (m + 1), gaugePairWeight z s (reversal (γ (r - 1))) (γ r) =
        ((∏ r : Fin (m + 1), gaugePairWeight z s (reversal (γ (r - 1))) (γ r)) /
            (∏ r : Fin (m + 1), gaugePairWeight z s (γ r) (reversal (γ r)))) *
          ∏ r : Fin (m + 1), gaugePairWeight z s (γ r) (reversal (γ r)) :=
      (div_mul_cancel₀ _ hlong).symm
    _ = (-1) ^ (m + 1) * ∏ r : Fin (m + 1), gaugePairWeight z s (γ r) (reversal (γ r)) := by
      rw [alternating_cycle_gauge_ratio_quotient z hz s γ]

end Ising2DLambda.KacWard
