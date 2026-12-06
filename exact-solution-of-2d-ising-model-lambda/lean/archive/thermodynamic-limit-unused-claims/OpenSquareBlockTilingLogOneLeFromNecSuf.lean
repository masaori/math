import Ising2DLambda.ThermodynamicLimit.OpenSquareBlockTilingLogFromNecSuf

namespace Ising2DLambda.ThermodynamicLimit

open FreeEntropy
open NecSuf.ThermodynamicLimit

theorem logOrderLE_openSquareBlockTilingLog_bounds_of_one_le_from_necSuf
    (a k : ℕ) (ha : 0 < a) (hk : 1 ≤ k) {q : ℚ} (hq : 1 ≤ q) :
    logOrderLE ((k * k) • logRat (openPartitionValueRat a a q))
        (logRat (openPartitionValueRat (k * a) (k * a) q)) ∧
      logOrderLE (logRat (openPartitionValueRat (k * a) (k * a) q))
        ((2 * (k * ((k - 1) * a))) • logRat q +
          (k * k) • logRat (openPartitionValueRat a a q)) := by
  have hq0 : 0 < q := lt_of_lt_of_le one_pos hq
  -- 準備の第一: 値と両側の評価の値の正値性
  have hZa : 0 < openPartitionValueRat a a q := openPartitionValueRat_pos a a hq0
  have hZka : 0 < openPartitionValueRat (k * a) (k * a) q :=
    openPartitionValueRat_pos (k * a) (k * a) hq0
  have hinner : 0 < q ^ ((k - 1) * a) * openPartitionValueRat a a q ^ k :=
    mul_pos (pow_pos_by_induction_rat hq0 _) (pow_pos_by_induction_rat hZa _)
  have hlow : 0 < q ^ ((k - 1) * (k * a)) *
      (q ^ ((k - 1) * a) * openPartitionValueRat a a q ^ k) ^ k :=
    mul_pos (pow_pos_by_induction_rat hq0 _) (pow_pos_by_induction_rat hinner _)
  have hup : 0 < (openPartitionValueRat a a q ^ k) ^ k :=
    pow_pos_by_induction_rat (pow_pos_by_induction_rat hZa _) _
  -- ブロック敷き詰め評価（claim_open_square_block_tiling_rational の 1≤q の場合）
  have hbounds := openPartitionValueRat_squareBlockTiling_bounds_of_one_le a k ha hk hq
  -- lower・upper の役割を 0<q≤1 の場合から入れ替えて、同じ必要十分版を引く
  exact NecSuf.ThermodynamicLimit.twoSided_bounds_transport_through_monotone_map_necSuf
    (K := {r : ℚ // 0 < r})
    (leK := fun u v => u.1 ≤ v.1) (leA := logOrderLE)
    (ell := fun u => logRat u.1)
    (lower := ⟨(openPartitionValueRat a a q ^ k) ^ k, hup⟩)
    (x := ⟨openPartitionValueRat (k * a) (k * a) q, hZka⟩)
    (upper := ⟨q ^ ((k - 1) * (k * a)) *
      (q ^ ((k - 1) * a) * openPartitionValueRat a a q ^ k) ^ k, hlow⟩)
    (lowForm := (k * k) • logRat (openPartitionValueRat a a q))
    (upForm := (2 * (k * ((k - 1) * a))) • logRat q +
      (k * k) • logRat (openPartitionValueRat a a q))
    (fun {u v} huv => (logRat_le_iff u.2 v.2).mp huv)
    hbounds.1 hbounds.2
    (logRat_blockTilingUpperValue_eq a k hq0)
    (logRat_blockTilingLowerValue_eq a k hq0)

end Ising2DLambda.ThermodynamicLimit
