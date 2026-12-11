/-
具体版が必要十分版の特殊化として得られることの導出。

体を `Qbar`、`q` を符号付き偶部分グラフ多項式の係数を `Qbar` へ送ったもの、`f` を分母を払った多項式、
`d` を Kac--Ward 行列式、`disp` をモードの対ごとの分散多項式、`n` を `L^2` にとって必要十分版を適用する。
-/
import Ising2DLambda.KacWard.SignedEvenSubgraphDualityUpToSign
import Ising2DLambda.NecSuf.KacWard.SignedEvenSubgraphDualityUpToSign

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

/-- `claim_signed_even_subgraph_duality_up_to_sign` を必要十分版から導く。 -/
theorem signedEvenSubgraphDuality_up_to_sign_from_necSuf (L : ℕ) [NeZero L]
    (z : Qbar) (hz : z ^ 4 = -1) (s : SpinStructure) :
    signedEvenSubgraphDualityCleared L (spinComponentFin s.1)
        (spinComponentFin s.2) =
        2 ^ (L ^ 2) *
          (signedEvenSubgraphPolynomial L (spinComponentFin s.1)
            (spinComponentFin s.2)).map (Int.castRingHom Qbar) ∨
      signedEvenSubgraphDualityCleared L (spinComponentFin s.1)
        (spinComponentFin s.2) =
        -(2 ^ (L ^ 2) *
          (signedEvenSubgraphPolynomial L (spinComponentFin s.1)
            (spinComponentFin s.2)).map (Int.castRingHom Qbar)) := by
  have hX : (1 + RatFunc.X : RatFunc Qbar) ≠ 0 := onePlusX_ratFunc_ne_zero
  exact Ising2DLambda.NecSuf.KacWard.duality_up_to_sign_necSuf (L ^ 2)
    ((signedEvenSubgraphPolynomial L (spinComponentFin s.1)
      (spinComponentFin s.2)).map (Int.castRingHom Qbar))
    (signedEvenSubgraphDualityCleared L (spinComponentFin s.1) (spinComponentFin s.2))
    (kacWardDeterminant (kacWardTransitionMatrix L z s))
    (fun m : FourierModePair L s => dispersionPolynomial m.1.1 m.1.2)
    (Polynomial.natDegree_map_le.trans (signedEvenSubgraphPolynomial_natDegree_le L _ _))
    rfl
    (kacWardDeterminant_eq_signedEvenSubgraphPolynomial_sq z hz s)
    (dispersion_mode_product z hz s)
    (fourierModePair_card_eq L s)
    (by
      intro m
      have h := dispersion_kw_duality RatFunc.X (RatFunc.C m.1.1) (RatFunc.C m.1.2) hX
      simp only [dispersionPolynomial, map_sub, map_add, map_mul, map_pow, map_one,
        Polynomial.eval₂_sub, Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_pow,
        Polynomial.eval₂_one, Polynomial.eval₂_ofNat, Polynomial.eval₂_X, Polynomial.eval₂_C,
        RatFunc.algebraMap_X, RatFunc.algebraMap_C, RatFunc.algebraMap_eq_C, map_inv₀]
      exact h)

end Ising2DLambda.KacWard
