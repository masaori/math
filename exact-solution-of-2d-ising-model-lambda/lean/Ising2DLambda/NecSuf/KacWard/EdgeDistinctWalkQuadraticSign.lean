/-
「辺の重複がない閉歩道の位相は二次符号と横断数で決まる」（`claim_edge_distinct_walk_quadratic_sign`）の
必要十分版。本文の証明の二つの式鎖を同じ順に辿る。

前半（一つの `δ` を固定した式鎖、`crossing_free_walk_quadratic_sign_necSuf`）:
接触消去の族 `(α_j)` の位相の式と `(−1)` の冪の指数の和、各子への頂点単純な閉歩道の二次符号、
族の二次符号の積の主張と切断線偶奇。
後半（`edge_distinct_walk_quadratic_sign_necSuf`）: ねじれ符号の積、族への分割と整数指数の加法則、
各 `δ_i` へ前半を適用した等式、族の二次符号の積の主張と切断線偶奇、横断数の偶奇。

仮定は、引用する主張の結論だけである:
- `htwist`: ねじれ符号の積（`claim_walk_twist_sign_product`）。
- `hturn`・`hseamH`・`hseamV`・`hcross`・`hdsFamily`・`helim` の族 `ds`: 横断消去の族
  （`claim_edge_distinct_crossing_elimination_parity`）。
- `helim`: 各 `δ_i` の接触消去の族（`claim_crossing_free_contact_elimination_phase`）。
- `hzeroContact`: 通過する頂点が相異なれば接触対数は零（`claim_zero_contact_iff_distinct_pass_vertices`）。
- `hvertex`: 頂点単純な閉歩道の二次符号（`claim_vertex_simple_orbit_quadratic_sign`）。
- `hfamily`: 族の二次符号の積（`claim_walk_family_quadratic_sign_product`）。`Pfam` は族の台の対ごとの交差形式の和。
二次符号は切断線偶奇の対の関数 `q` として扱い、その値は使わない。

係数の住処には体を仮定する。削れない理由: 回転数は負にもなる整数なので、`ζ_8^{Σ t_i} = Π ζ_8^{t_i}` に
`ζ_8` の逆元が要る（`hz : z ≠ 0` と `zpow_add₀`）。`(−1)^{n−1}` を有限積の外へ出し、
`(−1)^P` と二次符号を並べ替えるのに積の可換性が要る。`(−1)` と符号の掛け算に環の演算が要る。
切断線偶奇の読みは二を法とした余りで、`𝔽₂` の値 `P` の整数代表 `ZMod.val` を指数に使う。
-/
import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace Ising2DLambda.NecSuf.KacWard

/-- `(−1)` の冪の指数は二を法として読める。 -/
theorem neg_one_pow_mod_two_necSuf {K : Type*} [Ring K] (n : ℕ) :
    (-1 : K) ^ n = (-1 : K) ^ (n % 2) := by
  conv_lhs => rw [← Nat.mod_add_div n 2]
  rw [pow_add, pow_mul, neg_one_sq, one_pow, mul_one]

/-- `(−1)` の冪の平方は `1`。 -/
theorem neg_one_pow_mul_self_necSuf {K : Type*} [CommRing K] (n : ℕ) :
    (-1 : K) ^ n * (-1 : K) ^ n = 1 := by
  rw [← mul_pow]; norm_num

/-- 整数指数の加法則: 回転数の有限和を指数とする冪は、各冪の有限積である。 -/
theorem zpow_list_sum_necSuf {K W : Type*} [Field K] (z : K) (hz : z ≠ 0) (t : W → ℤ)
    (es : List W) : z ^ (es.map t).sum = (es.map fun d => z ^ t d).prod := by
  induction es with
  | nil => simp
  | cons d es ih =>
    simp only [List.map_cons, List.sum_cons, List.prod_cons]
    rw [zpow_add₀ hz, ih]

/-- 符号付きの有限積の展開: `−(−1)^{e_j}` を `p` 個掛けると `(−1)^{p + Σ_j e_j}`。 -/
theorem signed_phase_list_prod_necSuf {K W : Type*} [Field K] (z : K) (a b : ℕ)
    (sH sV : W → ℕ) (t : W → ℤ) (es : List W) :
    (es.map fun d => -((-1 : K) ^ (a * sH d + b * sV d)) * z ^ t d).prod =
      (-1 : K) ^ (es.length + (a * (es.map sH).sum + b * (es.map sV).sum)) *
        (es.map fun d => z ^ t d).prod := by
  induction es with
  | nil => simp
  | cons d es ih =>
    simp only [List.map_cons, List.prod_cons, List.length_cons, List.sum_cons, ih]
    simp only [pow_add, pow_one, Nat.mul_add, pow_add]
    ring

/-- 切断線偶奇が二を法として等しければ、ねじれ符号の冪も等しい。 -/
theorem seam_sign_mod_two_necSuf {K W : Type*} [Ring K] (a b H V : ℕ) (sH sV : W → ℕ)
    (es : List W) (hH : (es.map sH).sum % 2 = H % 2) (hV : (es.map sV).sum % 2 = V % 2) :
    (-1 : K) ^ (a * H + b * V) = (-1 : K) ^ (a * (es.map sH).sum + b * (es.map sV).sum) := by
  rw [neg_one_pow_mod_two_necSuf (a * H + b * V),
    neg_one_pow_mod_two_necSuf (a * (es.map sH).sum + b * (es.map sV).sum)]
  congr 1
  rw [Nat.add_mod, Nat.mul_mod, ← hH, Nat.mul_mod b, ← hV, ← Nat.mul_mod, ← Nat.mul_mod,
    ← Nat.add_mod]

/-- `𝔽₂` の和を指数にした `(−1)` の冪は積に分かれる。 -/
theorem neg_one_pow_zmod_two_val_add_necSuf {K : Type*} [Ring K] (x y : ZMod 2) :
    (-1 : K) ^ (x + y).val = (-1 : K) ^ x.val * (-1 : K) ^ y.val := by
  rw [ZMod.val_add, ← pow_add, ← neg_one_pow_mod_two_necSuf]

/-- 自然数を `𝔽₂` へ送ってから指数にしても `(−1)` の冪は変わらない。 -/
theorem neg_one_pow_natCast_zmod_two_val_necSuf {K : Type*} [Ring K] (n : ℕ) :
    (-1 : K) ^ ((n : ZMod 2)).val = (-1 : K) ^ n := by
  rw [ZMod.val_natCast, ← neg_one_pow_mod_two_necSuf]

/-- 本文の証明の前半: 横断のない閉歩道 `δ` の位相は二次符号 `q(h(δ), v(δ))`。 -/
theorem crossing_free_walk_quadratic_sign_necSuf {K W : Type*} [Field K]
    (z : K) (a b : ℕ) (sH sV : W → ℕ) (t : W → ℤ) (q : ℕ → ℕ → K)
    (Pfam : List W → ZMod 2) (fam distinctPass zeroContact : W → Prop)
    (hzeroContact : ∀ α, distinctPass α → zeroContact α)
    (hvertex : ∀ α, zeroContact α →
      -((-1 : K) ^ (a * sH α + b * sV α)) * z ^ t α = q (sH α) (sV α))
    (hfamily : ∀ βs : List W, (∀ β ∈ βs, fam β) →
      q ((βs.map sH).sum % 2) ((βs.map sV).sum % 2) =
        (-1 : K) ^ (Pfam βs).val * (βs.map fun β => q (sH β) (sV β)).prod)
    (αs : List W) (hne : αs ≠ []) (hgood : ∀ α ∈ αs, fam α ∧ distinctPass α)
    (hδ vδ : ℕ) (tδ : ℤ)
    (hseamH : (αs.map sH).sum % 2 = hδ) (hseamV : (αs.map sV).sum % 2 = vδ)
    (hphase : z ^ tδ = (-1 : K) ^ (((αs.length - 1 : ℕ) : ZMod 2) + Pfam αs).val *
      (αs.map fun α => z ^ t α).prod) :
    -((-1 : K) ^ (a * hδ + b * vδ)) * z ^ tδ = q hδ vδ := by
  obtain ⟨k, hk⟩ : ∃ k, αs.length = k + 1 :=
    ⟨αs.length - 1, (Nat.succ_pred_eq_of_pos (List.length_pos_iff.mpr hne)).symm⟩
  have hmod : (-1 : K) ^ (a * hδ + b * vδ) =
      (-1 : K) ^ (a * (αs.map sH).sum + b * (αs.map sV).sum) :=
    seam_sign_mod_two_necSuf a b hδ vδ sH sV αs
      (by rw [← hseamH, Nat.mod_mod]) (by rw [← hseamV, Nat.mod_mod])
  calc -((-1 : K) ^ (a * hδ + b * vδ)) * z ^ tδ
      -- 接触消去の位相の式と `(−1)` の冪の指数の和
      = (-1 : K) ^ (Pfam αs).val *
          (αs.map fun α => -((-1 : K) ^ (a * sH α + b * sV α)) * z ^ t α).prod := by
        rw [signed_phase_list_prod_necSuf, hphase, hmod, hk, Nat.add_sub_cancel,
          neg_one_pow_zmod_two_val_add_necSuf, neg_one_pow_natCast_zmod_two_val_necSuf,
          pow_add (-1 : K) (k + 1), pow_succ (-1 : K) k]
        ring
      -- 各子へ頂点単純な閉歩道の二次符号を適用
    _ = (-1 : K) ^ (Pfam αs).val * (αs.map fun α => q (sH α) (sV α)).prod := by
        congr 2
        exact List.map_congr_left fun α hα => hvertex α (hzeroContact α (hgood α hα).2)
      -- 族の二次符号の積と切断線偶奇
    _ = q hδ vδ := by
        rw [← hseamH, ← hseamV]
        exact (hfamily αs fun α hα => (hgood α hα).1).symm

theorem edge_distinct_walk_quadratic_sign_necSuf {K W : Type*} [Field K]
    (z : K) (hz : z ≠ 0) (a b : ℕ)
    (sH sV : W → ℕ) (t : W → ℤ) (q : ℕ → ℕ → K)
    (Pfam : List W → ZMod 2) (fam distinctPass zeroContact : W → Prop)
    (hzeroContact : ∀ α, distinctPass α → zeroContact α)
    (hvertex : ∀ α, zeroContact α →
      -((-1 : K) ^ (a * sH α + b * sV α)) * z ^ t α = q (sH α) (sV α))
    (hfamily : ∀ βs : List W, (∀ β ∈ βs, fam β) →
      q ((βs.map sH).sum % 2) ((βs.map sV).sum % 2) =
        (-1 : K) ^ (Pfam βs).val * (βs.map fun β => q (sH β) (sV β)).prod)
    (ds : List W) (hne : ds ≠ []) (hdsFamily : ∀ d ∈ ds, fam d)
    (helim : ∀ d ∈ ds, ∃ αs : List W, αs ≠ [] ∧ (∀ α ∈ αs, fam α ∧ distinctPass α) ∧
      (αs.map sH).sum % 2 = sH d ∧ (αs.map sV).sum % 2 = sV d ∧
      z ^ t d = (-1 : K) ^ (((αs.length - 1 : ℕ) : ZMod 2) + Pfam αs).val *
        (αs.map fun α => z ^ t α).prod)
    (εprod : K) (Hγ Vγ cγ : ℕ) (tγ : ℤ)
    (htwist : εprod = (-1 : K) ^ (a * Hγ + b * Vγ))
    (hturn : (ds.map t).sum = tγ)
    (hseamH : (ds.map sH).sum % 2 = Hγ) (hseamV : (ds.map sV).sum % 2 = Vγ)
    (hcross : (cγ : ZMod 2) = ((ds.length - 1 : ℕ) : ZMod 2) + Pfam ds) :
    -εprod * z ^ tγ = q Hγ Vγ * (-1 : K) ^ cγ := by
  obtain ⟨k, hk⟩ : ∃ k, ds.length = k + 1 :=
    ⟨ds.length - 1, (Nat.succ_pred_eq_of_pos (List.length_pos_iff.mpr hne)).symm⟩
  -- 前半を各 `δ_i` へ適用した等式
  have hmember : ∀ d ∈ ds, -((-1 : K) ^ (a * sH d + b * sV d)) * z ^ t d = q (sH d) (sV d) := by
    intro d hd
    obtain ⟨αs, hαne, hgood, hH, hV, hphase⟩ := helim d hd
    exact crossing_free_walk_quadratic_sign_necSuf z a b sH sV t q Pfam fam distinctPass
      zeroContact hzeroContact hvertex hfamily αs hαne hgood (sH d) (sV d) (t d) hH hV hphase
  have hmod : (-1 : K) ^ (a * Hγ + b * Vγ) =
      (-1 : K) ^ (a * (ds.map sH).sum + b * (ds.map sV).sum) :=
    seam_sign_mod_two_necSuf a b Hγ Vγ sH sV ds
      (by rw [← hseamH, Nat.mod_mod]) (by rw [← hseamV, Nat.mod_mod])
  calc -εprod * z ^ tγ
      -- ねじれ符号の積
      = -((-1 : K) ^ (a * Hγ + b * Vγ)) * z ^ tγ := by rw [htwist]
      -- 族への分割と整数指数の加法則
    _ = (-1 : K) ^ k * (ds.map fun d => -((-1 : K) ^ (a * sH d + b * sV d)) * z ^ t d).prod := by
        rw [signed_phase_list_prod_necSuf, ← hturn, zpow_list_sum_necSuf z hz, hk, hmod,
          pow_add (-1 : K) (k + 1), pow_succ (-1 : K) k]
        linear_combination ((-1 : K) ^ (a * (ds.map sH).sum + b * (ds.map sV).sum) *
          (ds.map fun d => z ^ t d).prod) * neg_one_pow_mul_self_necSuf (K := K) k
      -- 上で各 δ_i に示した等式
    _ = (-1 : K) ^ k * (ds.map fun d => q (sH d) (sV d)).prod := by
        congr 2
        exact List.map_congr_left hmember
      -- 族の二次符号の積と切断線偶奇
    _ = (-1 : K) ^ k * ((-1 : K) ^ (Pfam ds).val * q Hγ Vγ) := by
        rw [← hseamH, ← hseamV, hfamily ds hdsFamily]
        linear_combination (-((-1 : K) ^ k * (ds.map fun d => q (sH d) (sV d)).prod)) *
          neg_one_pow_mul_self_necSuf (K := K) (Pfam ds).val
      -- 横断数の偶奇
    _ = q Hγ Vγ * (-1 : K) ^ cγ := by
        rw [← neg_one_pow_natCast_zmod_two_val_necSuf cγ, hcross, hk, Nat.add_sub_cancel,
          neg_one_pow_zmod_two_val_add_necSuf, neg_one_pow_natCast_zmod_two_val_necSuf]
        ring

end Ising2DLambda.NecSuf.KacWard
