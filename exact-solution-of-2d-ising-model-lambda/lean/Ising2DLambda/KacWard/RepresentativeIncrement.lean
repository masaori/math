/-
「剰余類を一つ進めたときの代表」（`claim_representative_increment`）の具体版。人手証明と 1 対 1 に対応させる。

  人手証明                                                         Lean
  s(y+1) は「0 ≤ r ≤ L-1 かつ red(r) = y+1」を満たす唯一の整数    `hunique`（def_residue_maps の代表の一意性）
  s(y) ≤ L-2 の場合: r := s(y)+1、red(r) = red(s(y)) + red(1) = y + 1
                                                                   `residueProjection_representative`
  s(y) = L-1 の場合: r := 0、y + 1 = red(s(y)) + red(1) = red(L) = red(0)
                                                                   `residueProjection_representative`
-/
import Ising2DLambda.PartitionPolynomial.Basic
import Mathlib

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial

/-- The standard integer representative increases by one, except at the seam. -/
theorem residueRepresentative_increment (L : ℕ) [NeZero L] (y : ZMod L) :
    Ising2DLambda.PartitionPolynomial.residueRepresentative L (y + 1) =
      if Ising2DLambda.PartitionPolynomial.residueRepresentative L y ≤ (L : ℤ) - 2 then
        Ising2DLambda.PartitionPolynomial.residueRepresentative L y + 1
      else 0 := by
  have hL : (1 : ℤ) ≤ L := by
    exact_mod_cast Nat.one_le_iff_ne_zero.mpr (NeZero.ne L)
  -- def_residue_maps: 0 ≤ r ≤ L-1 かつ red(r) = z を満たす整数 r は s(z) に限る（除法の原理）
  have hunique : ∀ (z : ZMod L) (r : ℤ), 0 ≤ r → r ≤ (L : ℤ) - 1 →
      residueProjection L r = z → residueRepresentative L z = r := by
    intro z r hr0 hr1 hred
    subst hred
    have hrL : r < (L : ℤ) := by omega
    obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hr0
    have hnL : n < L := by exact_mod_cast hrL
    unfold residueRepresentative residueProjection
    rw [Int.cast_natCast, ZMod.val_natCast, Nat.mod_eq_of_lt hnL]
  have hs0 := residueRepresentative_nonneg L y
  have hs1 := residueRepresentative_lt L y
  -- red(s(y)) = y（def_residue_maps）と 1̄ = red(1)（def_residue_addition_notation）
  have hy : residueProjection L (residueRepresentative L y) + residueProjection L 1 = y + 1 := by
    rw [residueProjection_representative L y]
    simp [residueProjection]
  split_ifs with h
  · -- s(y) ≤ L-2 の場合。r := s(y)+1
    apply hunique (y + 1) (residueRepresentative L y + 1) (by omega) (by omega)
    calc residueProjection L (residueRepresentative L y + 1)
        = residueProjection L (residueRepresentative L y) + residueProjection L 1 := by
          -- 剰余類の加法の定義: red(a) + red(b) = red(a+b)
          simp [residueProjection]
      _ = y + 1 := hy
  · -- s(y) = L-1 の場合。r := 0
    have hsy : residueRepresentative L y = (L : ℤ) - 1 := by omega
    apply hunique (y + 1) 0 le_rfl (by omega)
    calc residueProjection L 0
        = residueProjection L (L : ℤ) := by
          -- L - 0 = L ∈ Lℤ なので L と 0 は同じ剰余類に属する
          simp [residueProjection]
      _ = residueProjection L (residueRepresentative L y + 1) := by rw [hsy]; ring_nf
      _ = residueProjection L (residueRepresentative L y) + residueProjection L 1 := by
          -- 剰余類の加法の定義
          simp [residueProjection]
      _ = y + 1 := hy

end Ising2DLambda.KacWard
