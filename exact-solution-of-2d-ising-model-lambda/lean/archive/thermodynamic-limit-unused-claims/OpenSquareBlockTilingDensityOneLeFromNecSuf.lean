import Ising2DLambda.ThermodynamicLimit.OpenSquareBlockTilingDensityFromNecSuf

namespace Ising2DLambda.ThermodynamicLimit

open FreeEntropy

theorem rationalLogOrderLE_openSquareBlockTilingDensity_bounds_of_one_le_from_necSuf
    (a k : ℕ) [NeZero a] [NeZero k] {q : ℚ} (hq : 1 ≤ q) :
    rationalLogOrderLE (openScaledFreeEntropy a q) (openScaledFreeEntropy (k * a) q) ∧
      rationalLogOrderLE (openScaledFreeEntropy (k * a) q)
        (((2 * ((k - 1 : ℕ) : ℚ)) / ((k : ℚ) * a)) • toRational (logRat q) +
          openScaledFreeEntropy a q) := by
  have hbounds := logOrderLE_openSquareBlockTilingLog_bounds_of_one_le a k
    (Nat.pos_of_ne_zero (NeZero.ne a)) (Nat.one_le_iff_ne_zero.mpr (NeZero.ne k)) hq
  -- lower・upper の役割を 0<q≤1 の場合から入れ替えて、同じ必要十分版を引く
  exact NecSuf.ThermodynamicLimit.twoSided_bounds_transport_through_monotone_map_necSuf
    (K := LogOrderGroup) (A := RationalLogOrderGroup)
    (leK := logOrderLE) (leA := rationalLogOrderLE)
    (ell := fun l => ((1 : ℚ) / (((k * a : ℕ) : ℚ) ^ 2)) • toRational l)
    (lower := (k * k) • logRat (openPartitionValueRat a a q))
    (x := logRat (openPartitionValueRat (k * a) (k * a) q))
    (upper := (2 * (k * ((k - 1) * a))) • logRat q +
      (k * k) • logRat (openPartitionValueRat a a q))
    (lowForm := openScaledFreeEntropy a q)
    (upForm := ((2 * ((k - 1 : ℕ) : ℚ)) / ((k : ℚ) * a)) • toRational (logRat q) +
      openScaledFreeEntropy a q)
    (fun {u v} huv => (rationalLogOrderLE_scaled_toRational_iff (k * a) u v).mpr huv)
    hbounds.1 hbounds.2
    (scaled_blockTilingUpperForm_eq a k q)
    (scaled_blockTilingLowerForm_eq a k q)

end Ising2DLambda.ThermodynamicLimit
