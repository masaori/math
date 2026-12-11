/-
「平行階段の横断座標は両端の水準の間に収まる」
（`claim_parallel_staircase_transverse_width_bound`）の必要十分版。

本文の証明の段をそのまま辿る: 横断座標の加法性で基点を外し、二段階の階段の場合ごとに
横断座標を代入して `-width` 以上 `0` 以下に評価し、その下界と基点の帯外条件と点族の上界を
順に比べる。仮定は次のとおり。

- 点の型は加法可換群 `G`、横断座標は加法準同型 `coordinate : G →+ ℤ`
  （`def_winding_transverse_coordinate` の加法性）。
- 平行階段は二つの歩 `a`・`b` を順序の命題 `order` で並べた二段階の階段
  （`def_winding_parallel_staircase` の定義式）。
- `horder`・`hnot`: 各順序の場合の二つの歩の横断座標と、歩数と横断座標の積が幅 `width` に
  等しいこと（`def_winding_parallel_staircase`・`def_winding_transverse_coordinate` と
  符号 `ε` の三場合の定義を読んだ値。各値は非負）。
- `hbase`: 基点の帯外条件（主張の仮定）。
- `hfamily`: 点族の横断座標の上界（本文が引く `claim_periodic_plane_lift_transverse_bounded` と
  `K_max` の定義）。
-/
import Ising2DLambda.NecSuf.KacWard.WindingParallelStaircase

namespace Ising2DLambda.NecSuf.KacWard

/-- 二段階の階段の横断座標は `-width` 以上 `0` 以下である（本文の場合ごとの代入と順序の段）。 -/
theorem parallelTwoPhaseStaircase_coordinate_between_necSuf
    {G : Type*} [AddCommGroup G] (coordinate : G →+ ℤ)
    (H V : ℕ) (firstStep secondStep : G) (p q width : ℤ)
    (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hfirst : coordinate firstStep = -p) (hsecond : coordinate secondStep = q)
    (hHp : (H : ℤ) * p = width) (hVq : (V : ℤ) * q = width)
    (s : ℕ) (hs : s ≤ H + V) :
    -width ≤ coordinate (twoPhaseStaircase H firstStep secondStep s) ∧
      coordinate (twoPhaseStaircase H firstStep secondStep s) ≤ 0 := by
  unfold twoPhaseStaircase
  split_ifs with hsH
  · -- 第一段: κ(s • a) = -s p
    have hcoord : coordinate (s • firstStep) = -((s : ℤ) * p) := by
      rw [map_nsmul, hfirst, nsmul_eq_mul]
      ring
    have hsH' : (s : ℤ) ≤ H := by exact_mod_cast hsH
    rw [hcoord, ← hHp]
    constructor <;> nlinarith
  · -- 第二段: κ(H • a + (s - H) • b) = -H p + (s - H) q
    have hcoord : coordinate (H • firstStep + (s - H) • secondStep) =
        -((H : ℤ) * p) + ((s - H : ℕ) : ℤ) * q := by
      rw [map_add, map_nsmul, map_nsmul, hfirst, hsecond, nsmul_eq_mul, nsmul_eq_mul]
      ring
    have hrest : ((s - H : ℕ) : ℤ) ≤ V := by
      have : s - H ≤ V := by omega
      exact_mod_cast this
    have hrest0 : (0 : ℤ) ≤ ((s - H : ℕ) : ℤ) := Int.natCast_nonneg _
    have hmul : ((s - H : ℕ) : ℤ) * q ≤ (V : ℤ) * q := mul_le_mul_of_nonneg_right hrest hq
    have hmul0 : 0 ≤ ((s - H : ℕ) : ℤ) * q := mul_nonneg hrest0 hq
    rw [hcoord, hHp]
    constructor <;> linarith

/-- 平行階段の横断座標の幅: `-width ≤ κ(Q + G_s) - κ(Q) ≤ 0`。 -/
theorem translatedPath_coordinate_between_necSuf
    {G : Type*} [AddCommGroup G] (coordinate : G →+ ℤ)
    (order : Prop) [Decidable order] (H V : ℕ) (a b : G) (width pT qT pF qF : ℤ)
    (horder : order → 0 ≤ pT ∧ 0 ≤ qT ∧ coordinate a = -pT ∧ coordinate b = qT ∧
      (H : ℤ) * pT = width ∧ (V : ℤ) * qT = width)
    (hnot : ¬order → 0 ≤ pF ∧ 0 ≤ qF ∧ coordinate b = -pF ∧ coordinate a = qF ∧
      (V : ℤ) * pF = width ∧ (H : ℤ) * qF = width)
    (base : G) (s : ℕ) (hs : s ≤ H + V) :
    -width ≤ coordinate (base + orderedTwoPhaseStaircase order H V a b s) - coordinate base ∧
      coordinate (base + orderedTwoPhaseStaircase order H V a b s) - coordinate base ≤ 0 := by
  -- 横断座標の加法性で基点を外す。
  rw [map_add, add_sub_cancel_left]
  unfold orderedTwoPhaseStaircase
  split_ifs with ho
  · obtain ⟨hp, hq, ha, hb, hHp, hVq⟩ := horder ho
    exact parallelTwoPhaseStaircase_coordinate_between_necSuf coordinate H V a b pT qT width
      hp hq ha hb hHp hVq s hs
  · obtain ⟨hp, hq, hb, ha, hVp, hHq⟩ := hnot ho
    exact parallelTwoPhaseStaircase_coordinate_between_necSuf coordinate V H b a pF qF width
      hp hq hb ha hVp hHq s (by omega)

/-- 帯外条件を満たす基点から始まる平行階段は、点族と交わらない。 -/
theorem translatedPath_above_upper_avoids_family_necSuf
    {I G : Type*} [AddCommGroup G] (coordinate : G →+ ℤ)
    (order : Prop) [Decidable order] (H V : ℕ) (a b : G) (width pT qT pF qF : ℤ)
    (horder : order → 0 ≤ pT ∧ 0 ≤ qT ∧ coordinate a = -pT ∧ coordinate b = qT ∧
      (H : ℤ) * pT = width ∧ (V : ℤ) * qT = width)
    (hnot : ¬order → 0 ≤ pF ∧ 0 ≤ qF ∧ coordinate b = -pF ∧ coordinate a = qF ∧
      (V : ℤ) * pF = width ∧ (H : ℤ) * qF = width)
    (family : I → G) (base : G) (upper : ℤ)
    (hbase : upper < coordinate base - width)
    (hfamily : ∀ i, coordinate (family i) ≤ upper)
    (s : ℕ) (hs : s ≤ H + V) (i : I) :
    base + orderedTwoPhaseStaircase order H V a b s ≠ family i := by
  -- 上で示した幅の下界
  have hwidth := (translatedPath_coordinate_between_necSuf coordinate order H V a b
    width pT qT pF qF horder hnot base s hs).1
  intro heq
  rw [heq] at hwidth
  have := hfamily i
  omega

end Ising2DLambda.NecSuf.KacWard
