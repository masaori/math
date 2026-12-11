/-
「符号付き偶部分グラフ多項式の自己双対変換は符号を除いて一致する」
（`claim_signed_even_subgraph_duality_up_to_sign`）の具体版のうち、二つの式鎖の段。
平方の差の因数分解と零因子の無さ（`claim_qbar_polynomial_zero_product`）で符号を取り出す段は
`SignedEvenSubgraphDualityUpToSign.lean` にある。

  人手証明                                                    このファイル・引く具体版
  `deg Q^{a,b}_L ≤ |E_L| = 2N`                                `signedEvenSubgraphPolynomial_natDegree_le`
  一つ目の式鎖（`F^{a,b}_L ∈ Qbar[x]`）                       `dualityDenominatorCleared_ratFunc`
    一行目: `def_kw_dual_transform` と有限和の分配律
    二行目: `j ≤ 2N` と有理関数体の約分
    三行目: `Qbar[x]` は有限和と積で閉じる
  平方の式鎖 `(F^{a,b}_L)^2 = (2^N Q^{a,b}_L)^2`               `signedEvenSubgraphDuality_squares`
    一行目: `claim_determinant_signed_even_subgraph_square`    `kacWardDeterminant_eq_signedEvenSubgraphPolynomial_sq`
    二行目: `claim_dispersion_mode_product`                    `dispersion_mode_product`
    三行目: `|𝒰_a × 𝒲_b| = N`（`claim_twisted_mode_sets_card`） `fourierModePair_card_eq`
    四行目: `claim_dispersion_kw_duality`                      `dispersion_kw_duality`
    五行目: `claim_dispersion_mode_product`                    `dispersion_mode_product`
    六行目: `claim_determinant_signed_even_subgraph_square`    `kacWardDeterminant_eq_signedEvenSubgraphPolynomial_sq`

本文は `F^{a,b}_L := (1+x)^{2N} Q^{a,b}_L(KW(x))` と置いて一つ目の式鎖でそれが `Qbar[x]` に属することを示す。
Lean は一つ目の式鎖の右辺 `Σ_j c_j (1−x)^j (1+x)^{2N−j}` を `dualityDenominatorCleared` として `Qbar[x]` に置き
（三行目）、有理関数体 `Qbar(x)` への埋め込みでの像が `(1+x)^{2N} Q^{a,b}_L(KW(x))` に等しいこと（一行目・二行目）を示す。
平方の式鎖は `Qbar(x)` で辿り、埋め込みの単射性で `Qbar[x]` の等式へ戻す。
本文の `N = L^2`、`ζ_8` は `z ^ 4 = -1` を満たす `z : Qbar` で受ける。
必要十分版の定理・定義は使わない。住処は Qbar・Qbar[x]・Qbar(x)。実数体・複素数体は現れない。
-/
import Ising2DLambda.KacWard.SignedEvenSubgraphDualityPolynomiality
import Ising2DLambda.KacWard.DispersionKwDuality
import Ising2DLambda.KacWard.DispersionModeProduct
import Ising2DLambda.KacWard.DeterminantSignedEvenSubgraphSquare
import Ising2DLambda.KacWard.TwistedModeCard

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

/-- 平方の式鎖の三行目の根拠: `|𝒰_a × 𝒲_b| = N`（`claim_twisted_mode_sets_card`）。 -/
theorem fourierModePair_card_eq (L : ℕ) [NeZero L] (s : SpinStructure) :
    Fintype.card (FourierModePair L s) = L ^ 2 := by
  classical
  have hL : 0 < L := Nat.pos_of_ne_zero (NeZero.ne L)
  -- 本文: `claim_twisted_mode_sets_card` による `|U_a| = |W_b| = L`
  obtain ⟨hh0, hh1, hv0, hv1⟩ := twistedModeSets_ncard L hL
  have hUcard : (horizontalTwistedModes L s).ncard = L := by
    rcases s with ⟨a, b⟩
    cases a <;> cases b
    · exact hh0
    · exact hh0
    · exact hh1
    · exact hh1
  have hWcard : (verticalTwistedModes L s).ncard = L := by
    rcases s with ⟨a, b⟩
    cases a <;> cases b
    · exact hv0
    · exact hv1
    · exact hv0
    · exact hv1
  rw [← Nat.card_eq_fintype_card]
  change Nat.card {p : Qbar × Qbar //
    p ∈ horizontalTwistedModes L s ×ˢ verticalTwistedModes L s} = L ^ 2
  rw [Nat.card_coe_set_eq, Set.ncard_prod, hUcard, hWcard]
  ring

/-- `Qbar(x)` で `1 + x ≠ 0`（`KW(x) = (1−x)/(1+x)` の分母）。 -/
theorem onePlusX_ratFunc_ne_zero : (1 + RatFunc.X : RatFunc Qbar) ≠ 0 := by
  have h : (1 + Polynomial.X : QbarPoly) ≠ 0 := by
    intro h
    have := congrArg (fun p : QbarPoly => p.coeff 1) h
    simp [Polynomial.coeff_one] at this
  rw [← RatFunc.algebraMap_X, ← map_one (algebraMap QbarPoly (RatFunc Qbar)), ← map_add]
  exact (map_ne_zero_iff _ (RatFunc.algebraMap_injective Qbar)).mpr h

/-- 本文の一つ目の式鎖: 分母を払った多項式 `Σ_j c_j (1−x)^j (1+x)^{n−j}` を有理関数体 `Qbar(x)` へ送ると
`(1+x)^n p(KW(x))` である（`deg p ≤ n`）。 -/
theorem dualityDenominatorCleared_ratFunc (n : ℕ) (p : QbarPoly) (hn : p.natDegree ≤ n) :
    algebraMap QbarPoly (RatFunc Qbar) (dualityDenominatorCleared n p) =
      (1 + RatFunc.X) ^ n *
        p.eval₂ RatFunc.C ((1 - RatFunc.X) / (1 + RatFunc.X) : RatFunc Qbar) := by
  have hX : (1 + RatFunc.X : RatFunc Qbar) ≠ 0 := onePlusX_ratFunc_ne_zero
  rw [dualityDenominatorCleared, map_sum, Polynomial.eval₂_eq_sum_range' RatFunc.C (Nat.lt_succ_of_le hn),
    Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  have hjle : j ≤ n := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
  have hpow : (1 + RatFunc.X : RatFunc Qbar) ^ n =
      (1 + RatFunc.X) ^ (n - j) * (1 + RatFunc.X) ^ j := by
    rw [← pow_add, Nat.sub_add_cancel hjle]
  simp only [map_mul, map_pow, map_sub, map_add, map_one, RatFunc.algebraMap_X,
    RatFunc.algebraMap_C, Polynomial.smul_eq_C_mul, RatFunc.algebraMap_eq_C]
  rw [hpow, div_pow]
  field_simp

/-- 本文の平方の式鎖 `(F^{a,b}_L)^2 = (2^N Q^{a,b}_L)^2`（符号を取り出す前）。式鎖を有理関数体 `Qbar(x)` で辿り、
多項式環から有理関数体への埋め込みの単射性で `Qbar[x]` の等式へ戻す。 -/
theorem signedEvenSubgraphDuality_squares (L : ℕ) [NeZero L]
    (z : Qbar) (hz : z ^ 4 = -1) (s : SpinStructure) :
    (signedEvenSubgraphDualityCleared L (spinComponentFin s.1)
      (spinComponentFin s.2)) ^ 2 =
      (2 ^ (L ^ 2) *
        (signedEvenSubgraphPolynomial L (spinComponentFin s.1)
          (spinComponentFin s.2)).map (Int.castRingHom Qbar)) ^ 2 := by
  classical
  let ι := algebraMap QbarPoly (RatFunc Qbar)
  let KW : RatFunc Qbar := (1 - RatFunc.X) / (1 + RatFunc.X)
  let q : QbarPoly :=
    (signedEvenSubgraphPolynomial L (spinComponentFin s.1)
      (spinComponentFin s.2)).map (Int.castRingHom Qbar)
  let d : QbarPoly := kacWardDeterminant (kacWardTransitionMatrix L z s)
  have hX : (1 + RatFunc.X : RatFunc Qbar) ≠ 0 := onePlusX_ratFunc_ne_zero
  -- 一つ目の式鎖: `F_L^{a,b} ∈ Qbar[x]`（次数の上界は `def_lattice` の `|E_L| = 2N`）
  have hF : ι (signedEvenSubgraphDualityCleared L (spinComponentFin s.1) (spinComponentFin s.2)) =
      (1 + RatFunc.X) ^ (2 * L ^ 2) * q.eval₂ RatFunc.C KW :=
    dualityDenominatorCleared_ratFunc (2 * L ^ 2) q
      (Polynomial.natDegree_map_le.trans (signedEvenSubgraphPolynomial_natDegree_le L _ _))
  -- `claim_determinant_signed_even_subgraph_square`
  have hsq : d = q ^ 2 := kacWardDeterminant_eq_signedEvenSubgraphPolynomial_sq z hz s
  -- `claim_dispersion_mode_product`
  have hmode : d = ∏ m : FourierModePair L s, dispersionPolynomial m.1.1 m.1.2 :=
    dispersion_mode_product z hz s
  -- `claim_twisted_mode_sets_card`
  have hcard : Fintype.card (FourierModePair L s) = L ^ 2 := fourierModePair_card_eq L s
  -- `claim_dispersion_kw_duality`
  have hfac : ∀ m : FourierModePair L s,
      (1 + RatFunc.X) ^ 4 * (dispersionPolynomial m.1.1 m.1.2).eval₂ RatFunc.C KW =
        4 * ι (dispersionPolynomial m.1.1 m.1.2) := by
    intro m
    have h := dispersion_kw_duality RatFunc.X (RatFunc.C m.1.1) (RatFunc.C m.1.2) hX
    simp only [dispersionPolynomial, map_sub, map_add, map_mul, map_pow, map_one,
      Polynomial.eval₂_sub, Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_pow,
      Polynomial.eval₂_one, Polynomial.eval₂_ofNat, Polynomial.eval₂_X, Polynomial.eval₂_C, RatFunc.algebraMap_X, RatFunc.algebraMap_C,
      RatFunc.algebraMap_eq_C, map_inv₀, KW, ι]
    exact h
  apply RatFunc.algebraMap_injective Qbar
  change ι (_ ^ 2) = ι ((2 ^ (L ^ 2) * q) ^ 2)
  calc
    ι (signedEvenSubgraphDualityCleared L (spinComponentFin s.1) (spinComponentFin s.2) ^ 2)
        = ((1 + RatFunc.X) ^ (2 * L ^ 2) * q.eval₂ RatFunc.C KW) ^ 2 := by
          -- `F^{a,b}_L` の像（一つ目の式鎖）
          rw [map_pow, hF]
    _ = (1 + RatFunc.X) ^ (4 * L ^ 2) * d.eval₂ RatFunc.C KW := by
          -- 一行目: `claim_determinant_signed_even_subgraph_square`
          rw [hsq, Polynomial.eval₂_pow]
          ring
    _ = (1 + RatFunc.X) ^ (4 * L ^ 2) *
          ∏ m : FourierModePair L s, (dispersionPolynomial m.1.1 m.1.2).eval₂ RatFunc.C KW := by
          -- 二行目: `claim_dispersion_mode_product`
          rw [hmode, Polynomial.eval₂_finset_prod]
    _ = ∏ m : FourierModePair L s,
          (1 + RatFunc.X) ^ 4 * (dispersionPolynomial m.1.1 m.1.2).eval₂ RatFunc.C KW := by
          -- 三行目: `|𝒰_a × 𝒲_b| = N`（`claim_twisted_mode_sets_card`）
          rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, hcard, ← pow_mul,
            mul_comm 4 (L ^ 2)]
    _ = ∏ m : FourierModePair L s, 4 * ι (dispersionPolynomial m.1.1 m.1.2) := by
          -- 四行目: `claim_dispersion_kw_duality`
          exact Finset.prod_congr rfl (fun m _ => hfac m)
    _ = 4 ^ (L ^ 2) * ι d := by
          -- 五行目: `claim_dispersion_mode_product`
          rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, hcard, hmode, map_prod]
    _ = ι ((2 ^ (L ^ 2) * q) ^ 2) := by
          -- 六行目: `claim_determinant_signed_even_subgraph_square`
          rw [hsq]
          simp only [map_pow, map_mul, map_ofNat]
          rw [show (4 : RatFunc Qbar) ^ (L ^ 2) = (2 ^ (L ^ 2)) ^ 2 by
            rw [← pow_mul, mul_comm, pow_mul]; norm_num]
          ring

end Ising2DLambda.KacWard
