/-
「閉歩道の族の二次符号の積は切断線偶奇の和の二次符号と台の交差数で書ける」の導出版。
具体版 `torusQuadraticSign_walkFamily` の結論を、必要十分版 `walk_family_quadratic_sign_product_necSuf` の
特殊化として得る。具体版の証明はこのファイルに依存しない。

特殊化: 係数の住処は `Qbar`、歩道は `ClosedNonbacktrackingWalkData L`、添字は `Fin (len + 1)`、
辺の標識は無向辺、切断線の指示子は `horizontalSeamParity`・`verticalSeamParity`、
辺の座標は行・列の番号の剰余類、横辺・縦辺は番号が `L²` 未満か以上か、切断線の座標は `−1`、交差数は `evenEdgeChainIntersection`。
引用する主張の結論は、台の偶辺鎖性（`closedWalkSupport_even`）と交差数の切断線表示
（`evenEdgeChainIntersection_eq_cutParity`）の具体版から得る。切断線の指示子が座標の指示子であることは、
`def_seam_parities` の指示子の定義と、列・行の番号と剰余類 `−1` の対応（`natCast_eq_neg_one_iff_of_lt`）から得る。
-/
import Ising2DLambda.KacWard.WalkFamilyQuadraticSignProduct
import Ising2DLambda.KacWard.TorusQuadraticSignFromNecSuf
import Ising2DLambda.NecSuf.KacWard.WalkFamilyQuadraticSignProduct

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.PartitionPolynomial Ising2DLambda.AlgebraicEigenvalue

variable {L : ℕ} [NeZero L]

/-- 台の対ごとの交差数の和の具体版は、必要十分版の和を交差数 `evenEdgeChainIntersection` へ特殊化したもの。 -/
theorem chainPairIntersectionSum_eq_walkPairIntersectionSum (Cs : List (Finset (Edge L))) :
    chainPairIntersectionSum Cs =
      NecSuf.KacWard.walkPairIntersectionSum (evenEdgeChainIntersection L) Cs := by
  induction Cs with
  | nil => rfl
  | cons C Cs ih =>
    rw [chainPairIntersectionSum, NecSuf.KacWard.walkPairIntersectionSum, ih]

omit [NeZero L] in
/-- 閉歩道の切断線偶奇は、無向辺の切断線の指示子の歩道の添字にわたる和の、二を法とした余り。 -/
theorem walkData_seam_eq_sum (δ : ClosedNonbacktrackingWalkData L) :
    δ.seam.1 = (∑ k, horizontalSeamParity ((δ.walk k).1, false)) % 2 ∧
      δ.seam.2 = (∑ k, verticalSeamParity ((δ.walk k).1, false)) % 2 := by
  simp only [ClosedNonbacktrackingWalkData.seam, edgeSequenceSeamParities_apply, List.map_ofFn,
    List.sum_ofFn]
  exact ⟨rfl, rfl⟩

omit [NeZero L] in
/-- 横の切断線の指示子は、横辺で列の剰余類が `−1` であることの指示子（`def_seam_parities`）。 -/
theorem seamParity_horizontal_indicator [NeZero L] (e : Edge L) :
    ((horizontalSeamParity (e, false) : ℕ) : ZMod 2) =
      if e.val < L ^ 2 ∧ (edgeColumn L e : ZMod L) = -1 then 1 else 0 := by
  have hiff := natCast_eq_neg_one_iff_of_lt (edgeColumn_lt_side e)
  unfold horizontalSeamParity
  simp only [hiff]
  by_cases h1 : e.val < L ^ 2 <;> by_cases h2 : edgeColumn L e = L - 1 <;> simp [h1, h2]

omit [NeZero L] in
/-- 縦の切断線の指示子は、縦辺で行の剰余類が `−1` であることの指示子（`def_seam_parities`）。 -/
theorem seamParity_vertical_indicator [NeZero L] (e : Edge L) :
    ((verticalSeamParity (e, false) : ℕ) : ZMod 2) =
      if L ^ 2 ≤ e.val ∧ (edgeRow L e : ZMod L) = -1 then 1 else 0 := by
  have hiff := natCast_eq_neg_one_iff_of_lt (edgeRow_lt_side e)
  unfold verticalSeamParity
  simp only [hiff]
  by_cases h1 : e.val < L ^ 2 <;> by_cases h2 : edgeRow L e = L - 1 <;>
    simp [h1, h2, Nat.not_lt.mpr, not_le.mpr]

theorem torusQuadraticSign_walkFamily_from_necSuf (s : SpinStructure)
    (δs : List (ClosedNonbacktrackingWalkData L))
    (hδs : ∀ δ ∈ δs, Function.Injective fun r => (δ.walk r).1) :
    ((torusQuadraticSign s.1 s.2 (decide ((δs.map fun δ => δ.seam.1).sum % 2 = 1))
        (decide ((δs.map fun δ => δ.seam.2).sum % 2 = 1)) : ℤ) : Qbar) =
      (-1 : Qbar) ^ (chainPairIntersectionSum (δs.map (·.support))).val *
        (δs.map fun δ =>
          ((torusQuadraticSign s.1 s.2 (decide (δ.seam.1 = 1)) (decide (δ.seam.2 = 1)) : ℤ) :
            Qbar)).prod := by
  obtain ⟨a, b⟩ := s
  have h1 : (fun δ : ClosedNonbacktrackingWalkData L => δ.seam.1) =
      fun δ => (∑ k, horizontalSeamParity ((δ.walk k).1, false)) % 2 :=
    funext fun δ => (walkData_seam_eq_sum δ).1
  have h2 : (fun δ : ClosedNonbacktrackingWalkData L => δ.seam.2) =
      fun δ => (∑ k, verticalSeamParity ((δ.walk k).1, false)) % 2 :=
    funext fun δ => (walkData_seam_eq_sum δ).2
  have hres := NecSuf.KacWard.walk_family_quadratic_sign_product_necSuf (K := Qbar) a b
    (fun δ : ClosedNonbacktrackingWalkData L => Fin (δ.len + 1)) (fun δ k => (δ.walk k).1)
    (fun e => e.val < L ^ 2) (fun e => L ^ 2 ≤ e.val)
    (fun e => (edgeRow L e : ZMod L)) (fun e => (edgeColumn L e : ZMod L)) (-1)
    (fun e => horizontalSeamParity (e, false)) (fun e => verticalSeamParity (e, false))
    seamParity_horizontal_indicator seamParity_vertical_indicator
    (fun C => ∀ i j, horizontalChainCoefficient L C i j + horizontalChainCoefficient L C i (j - 1) +
      verticalChainCoefficient L C i j + verticalChainCoefficient L C (i - 1) j = 0)
    (evenEdgeChainIntersection L)
    -- claim_disjoint_walk_mutual_crossing_intersection（台は偶辺鎖）
    (fun δ hδ => closedWalkSupport_even δ.walk δ.closed hδ)
    -- claim_even_edge_chain_intersection
    (fun C D hC hD => by
      rw [evenEdgeChainIntersection_eq_cutParity C D hC hD]
      rfl)
    δs hδs
  have hprod : (δs.map fun δ =>
      ((torusQuadraticSign a b (decide (δ.seam.1 = 1)) (decide (δ.seam.2 = 1)) : ℤ) : Qbar)) =
      δs.map fun δ => ((NecSuf.KacWard.sign (NecSuf.KacWard.quadraticParity a b
        (decide ((∑ k, horizontalSeamParity ((δ.walk k).1, false)) % 2 = 1))
        (decide ((∑ k, verticalSeamParity ((δ.walk k).1, false)) % 2 = 1))) : ℤ) : Qbar) :=
    List.map_congr_left fun δ _ => by
      rw [torusQuadraticSign_from_necSuf, (walkData_seam_eq_sum δ).1, (walkData_seam_eq_sum δ).2]
  rw [h1, h2, hprod, torusQuadraticSign_from_necSuf,
    chainPairIntersectionSum_eq_walkPairIntersectionSum]
  exact hres

end Ising2DLambda.KacWard
