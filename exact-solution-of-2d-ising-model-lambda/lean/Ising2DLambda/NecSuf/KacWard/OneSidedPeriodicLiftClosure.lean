/-
「一側閉包は閉じた単位格子路である」（`claim_one_sided_periodic_lift_closure_closed_unit_steps`）の
必要十分版。

本文の証明の段（四部分の境界の一致、閉性、各部分の連続差、第三部分の商と余りの二場合）を
`one_sided_closure_point_closed_unit_steps_necSuf` の中で示す。仮定は次のとおり。

- 点は加法可換群 `G`、単位格子ベクトルは述語 `Unit`。`hneg`: 単位格子ベクトルの符号を変えても
  単位格子ベクトル（四つの単位格子ベクトルの集合という具体の対象の性質）。
- 周期持ち上げ `lift`: `htranslate` は周期の並進（`def_periodic_plane_lift`）、`hliftUnit` は一歩が
  単位格子ベクトル（本文が引く `claim_periodic_plane_lift_step_displacement`・
  `claim_displacement_is_direction_unit`・`def_direction_unit_vector`）。
- 反復横断階段 `T`: `hT0`・`hTb` は始点と `b` 歩目の値（`def_iterated_transverse_staircase` の定義式）、
  `hTunit` は一歩が単位格子ベクトル（本文が引く `claim_iterated_transverse_staircase_lower_bound`）。
- 平行階段 `path`: `hpath0`・`hpathn` は始点と終点（`def_winding_parallel_staircase` の定義式）、
  `hpathNegUnit` は一歩の逆向きが単位格子ベクトル（本文が引く `claim_winding_parallel_staircase_step_increase`）。

四部分を連結して閉性と一歩を読む最後の段は、補題 `one_sided_four_segments_closed_steps_necSuf` が担う
（境界の一致と各部分の一歩は、上の主定理の中で示してから渡す）。
-/
import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.KacWard

/-- 長さ `a`, `b`, `c`, `b` の四部分を、第四部分だけ逆向きに連結する有限路。 -/
def oneSidedFourSegmentPath {X : Type*}
    (first second third fourth : ℕ → X) (a b c j : ℕ) : X :=
  if j < a then first j
  else if j < a + b then second (j - a)
  else if j < a + b + c then third (j - a - b)
  else fourth (a + 2 * b + c - j)

/-- 四部分の境界が一致し、各部分の一歩が許容されれば、連結路は閉じ、全ての一歩が許容される。 -/
theorem one_sided_four_segments_closed_steps_necSuf
    {X : Type*} (AllowedStep : X → X → Prop)
    (first second third fourth : ℕ → X) (a b c : ℕ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (h12 : first a = second 0)
    (h23 : second b = third 0)
    (h34 : third c = fourth b)
    (h41 : fourth 0 = first 0)
    (hfirst : ∀ i < a, AllowedStep (first i) (first (i + 1)))
    (hsecond : ∀ i < b, AllowedStep (second i) (second (i + 1)))
    (hthird : ∀ i < c, AllowedStep (third i) (third (i + 1)))
    (hfourth : ∀ i < b, AllowedStep (fourth (i + 1)) (fourth i)) :
    oneSidedFourSegmentPath first second third fourth a b c 0 = first 0 ∧
      oneSidedFourSegmentPath first second third fourth a b c (a + 2 * b + c) = first 0 ∧
      ∀ j < a + 2 * b + c,
        AllowedStep
          (oneSidedFourSegmentPath first second third fourth a b c j)
          (oneSidedFourSegmentPath first second third fourth a b c (j + 1)) := by
  constructor
  · simp [oneSidedFourSegmentPath, ha]
  constructor
  · have htotalA : ¬a + 2 * b + c < a := by omega
    have htotalAB : ¬a + 2 * b + c < a + b := by omega
    have htotalABC : ¬a + 2 * b + c < a + b + c := by omega
    simp [oneSidedFourSegmentPath, htotalA, htotalAB, htotalABC, h41]
  · intro j hj
    by_cases hja : j < a
    · by_cases hnext : j + 1 < a
      · simpa [oneSidedFourSegmentPath, hja, hnext] using hfirst j hja
      · have hjeq : j + 1 = a := by omega
        have hjnext : ¬j + 1 < a := hnext
        have hjnextab : j + 1 < a + b := by omega
        simpa [oneSidedFourSegmentPath, hja, hjnext, hjnextab, hjeq, h12, hb] using
          hfirst j hja
    · have haj : a ≤ j := Nat.le_of_not_gt hja
      by_cases hjab : j < a + b
      · by_cases hnext : j + 1 < a + b
        · have hnexta : ¬j + 1 < a := by omega
          have hsub : j + 1 - a = (j - a) + 1 := by omega
          simpa [oneSidedFourSegmentPath, hja, hnexta, hjab, hnext, hsub]
            using hsecond (j - a) (by omega)
        · have hjeq : j + 1 = a + b := by omega
          have hnexta : ¬j + 1 < a := by omega
          have hnextab : ¬j + 1 < a + b := hnext
          have hnextabc : j + 1 < a + b + c := by omega
          have hindex : (j - a) + 1 = b := by omega
          simpa [oneSidedFourSegmentPath, hja, hnexta, hjab, hnextab, hnextabc,
            hjeq, hindex, h23, hc]
            using hsecond (j - a) (by omega)
      · have habj : a + b ≤ j := Nat.le_of_not_gt hjab
        by_cases hjabc : j < a + b + c
        · by_cases hnext : j + 1 < a + b + c
          · have hnexta : ¬j + 1 < a := by omega
            have hnextab : ¬j + 1 < a + b := by omega
            have hsub : j + 1 - a - b = (j - a - b) + 1 := by omega
            simpa [oneSidedFourSegmentPath, hja, hnexta, hjab, hnextab, hjabc, hnext,
              hsub]
              using hthird (j - a - b) (by omega)
          · have hjeq : j + 1 = a + b + c := by omega
            have hnexta : ¬j + 1 < a := by omega
            have hnextab : ¬j + 1 < a + b := by omega
            have hnextabc : ¬j + 1 < a + b + c := hnext
            have hsumA : ¬a + b + c < a := by omega
            have hsumAB : ¬a + b + c < a + b := by omega
            have hsumABC : ¬a + b + c < a + b + c := by omega
            have hthirdIndex : (j - a - b) + 1 = c := by omega
            have hfourthIndex : a + 2 * b + c - (a + b + c) = b := by omega
            simpa [oneSidedFourSegmentPath, hja, hnexta, hjab, hnextab, hjabc,
              hnextabc, hjeq, hsumA, hsumAB, hsumABC, hthirdIndex,
              hfourthIndex, h34]
              using hthird (j - a - b) (by omega)
        · have habcj : a + b + c ≤ j := Nat.le_of_not_gt hjabc
          have hnexta : ¬j + 1 < a := by omega
          have hnextab : ¬j + 1 < a + b := by omega
          have hnextabc : ¬j + 1 < a + b + c := by omega
          have hindex : a + 2 * b + c - j = (a + 2 * b + c - (j + 1)) + 1 := by
            omega
          simpa [oneSidedFourSegmentPath, hja, hnexta, hjab, hnextab, hjabc,
            hnextabc, hindex]
            using hfourth (a + 2 * b + c - (j + 1)) (by omega)

/-- `claim_one_sided_periodic_lift_closure_closed_unit_steps` の必要十分版。周期持ち上げ・横断階段・
平行帰路・横断階段の四部分で作った一側閉包は閉じ、全ての連続差が単位格子ベクトルである。 -/
theorem one_sided_closure_point_closed_unit_steps_necSuf
    {G : Type*} [AddCommGroup G] (Unit : G → Prop) (hneg : ∀ u, Unit u → Unit (-u))
    (lift : ℤ → G) (m : ℕ) (B : G)
    (htranslate : ∀ k a : ℤ, lift (k + a * m) = lift k + a • B)
    (hliftUnit : ∀ k : ℤ, Unit (lift (k + 1) - lift k))
    (T : G → ℕ → G) (b : ℕ) (d : G)
    (hT0 : ∀ X, T X 0 = X) (hTb : ∀ X, T X b = X + d)
    (hTunit : ∀ X i, Unit (T X (i + 1) - T X i))
    (path : ℕ → G) (n : ℕ) (hn : 0 < n) (hpath0 : path 0 = 0) (hpathn : path n = B)
    (hpathNegUnit : ∀ i < n, Unit (-(path (i + 1) - path i)))
    (k₀ : ℤ) (c : ℕ) (hm : 0 < m) (hb : 0 < b) (hc : 0 < c) :
    let F := oneSidedFourSegmentPath (fun i : ℕ => lift (k₀ + i)) (T (lift k₀ + c • B))
      (fun s : ℕ => (lift k₀ + d) + ((c : ℤ) - (s / n : ℕ)) • B - path (s % n))
      (T (lift k₀)) (c * m) b (c * n)
    F 0 = lift k₀ ∧ F (c * m + 2 * b + c * n) = lift k₀ ∧
      ∀ j < c * m + 2 * b + c * n, Unit (F (j + 1) - F j) := by
  intro F
  let S := lift k₀
  let p := fun i : ℕ => lift (k₀ + i)
  let q := T (S + c • B)
  let r := fun s : ℕ => (S + d) + ((c : ℤ) - (s / n : ℕ)) • B - path (s % n)
  let x := T S
  -- 四部分の境界の一致（本文の前半の式鎖）
  have h12 : p (c * m) = q 0 := by
    change lift (k₀ + ((c * m : ℕ) : ℤ)) = T (S + c • B) 0
    rw [hT0, Nat.cast_mul, htranslate k₀ (c : ℤ), natCast_zsmul]
  have h23 : q b = r 0 := by
    change T (S + c • B) b = (S + d) + ((c : ℤ) - (0 / n : ℕ)) • B - path (0 % n)
    rw [hTb, Nat.zero_div, Nat.zero_mod, hpath0, Nat.cast_zero, sub_zero, sub_zero,
      natCast_zsmul]
    abel
  have h34 : r (c * n) = x b := by
    change (S + d) + ((c : ℤ) - (c * n / n : ℕ)) • B - path (c * n % n) = T S b
    rw [hTb, Nat.mul_div_cancel _ hn, Nat.mul_mod_left, hpath0, sub_self, zero_smul]
    abel
  have h41 : x 0 = p 0 := by
    change T S 0 = lift (k₀ + ((0 : ℕ) : ℤ))
    rw [hT0]
    simp [S]
  -- 各部分の連続差（本文の後半）
  have hfirst : ∀ i < c * m, Unit (p (i + 1) - p i) := by
    intro i _
    have he : k₀ + ((i + 1 : ℕ) : ℤ) = k₀ + i + 1 := by push_cast; ring
    change Unit (lift (k₀ + ((i + 1 : ℕ) : ℤ)) - lift (k₀ + i))
    rw [he]
    exact hliftUnit (k₀ + i)
  have hsecond : ∀ i < b, Unit (q (i + 1) - q i) := fun i _ => hTunit _ i
  -- 第三部分: 余りが n - 2 以下なら同じ周期の中、n - 1 なら次の周期の先頭へ移る一歩
  have hthird : ∀ i < c * n, Unit (r (i + 1) - r i) := by
    intro i _
    have hrlt : i % n < n := Nat.mod_lt i hn
    have hreduce : r (i + 1) - r i = -(path (i % n + 1) - path (i % n)) := by
      change ((S + d) + ((c : ℤ) - ((i + 1) / n : ℕ)) • B - path ((i + 1) % n)) -
          ((S + d) + ((c : ℤ) - (i / n : ℕ)) • B - path (i % n)) = _
      have hsucc : i + 1 = (i % n + 1) + n * (i / n) := by
        have := Nat.mod_add_div i n
        omega
      have hdivbase : (i + 1) / n = (i % n + 1) / n + i / n := by
        rw [hsucc, Nat.add_mul_div_left _ _ hn]
      have hmodbase : (i + 1) % n = (i % n + 1) % n := by
        rw [hsucc, Nat.add_mul_mod_self_left]
      by_cases hbefore : i % n + 1 < n
      · have hdiv : (i + 1) / n = i / n := by
          rw [hdivbase, Nat.div_eq_of_lt hbefore, zero_add]
        have hmod : (i + 1) % n = i % n + 1 := by
          rw [hmodbase, Nat.mod_eq_of_lt hbefore]
        rw [hdiv, hmod]
        abel
      · have hrequiv : i % n + 1 = n := by omega
        have hdiv : (i + 1) / n = i / n + 1 := by
          rw [hdivbase, hrequiv, Nat.div_self hn]
          omega
        have hmod : (i + 1) % n = 0 := by
          rw [hmodbase, hrequiv, Nat.mod_self]
        rw [hdiv, hmod, hpath0, hrequiv, hpathn]
        simp only [Nat.cast_add, Nat.cast_one, sub_smul, add_smul, one_smul]
        abel
    rw [hreduce]
    exact hpathNegUnit (i % n) hrlt
  have hfourth : ∀ i < b, Unit (x i - x (i + 1)) := by
    intro i _
    rw [← neg_sub]
    exact hneg _ (hTunit S i)
  have hall := one_sided_four_segments_closed_steps_necSuf (fun P Q => Unit (Q - P)) p q r x
    (c * m) b (c * n) (Nat.mul_pos hc hm) hb (Nat.mul_pos hc hn) h12 h23 h34 h41
    hfirst hsecond hthird hfourth
  have hp0 : p 0 = lift k₀ := by simp [p]
  rw [hp0] at hall
  exact hall

end Ising2DLambda.NecSuf.KacWard
