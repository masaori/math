/-
「射影した閉歩道の台の合併は補辺になる」の必要十分版。

マッチングと格子から切り離し、本文の段をそのまま運ぶ。活動点の集合 `J` の上に、短い相手 `τ`、長い相手 `υ`、
二歩置換 `step`（`step z = υ (τ z)`）、その軌道 `O`、成分 `B`（`O i ∪ O (τ i)`）、成分の最小元 `μ`、
第一色 `C`（`x ∈ O (μ x)`）、後続置換 `σ`、一周期の長さ `n` を置く。
軌道の不変性、最小元の基点の一致、後続が色を反転させること、交互閉路が `μ i` を通る `σ` の軌道で
一周期の列挙に尽くされ周期が偶数であること、`τ` の対合性、長い相手が色を反転させること、
各点が自分の成分に属すること、補辺と活動点の対応は、引用する主張の結論として受け取る。
-/
import Mathlib

namespace Ising2DLambda.NecSuf.KacWard

/-- 閉辺列の台の合併は補辺の集合に等しい。準備（第一色が列挙の偶数番目で尽くされること）を示し、
両方向の包含を本文の場合分けどおりに示す。 -/
theorem projectedCycleSupportUnion_necSuf {J E : Type*}
    (σ step τ υ μ : J → J) (O B : J → Set J) (n : J → ℕ) (C : Set J)
    (p pr : J → E) (P : Set E)
    (hO0 : ∀ x, x ∈ O x)
    (hOinv : ∀ y z, z ∈ O y → step z ∈ O y)
    (hstep : ∀ z, step z = υ (τ z))
    (hB : ∀ i x, x ∈ B i ↔ x ∈ O i ∨ x ∈ O (τ i))
    (hC : ∀ x, x ∈ C ↔ x ∈ O (μ x))
    (hμmem : ∀ i, μ i ∈ B i)
    (hμbase : ∀ i x, x ∈ B i → μ x = μ i)
    (hsucc : ∀ x, σ x ∈ C ↔ x ∉ C)
    (hcycle : ∀ i x, x ∈ B i ↔ ∃ s < n i, σ^[s] (μ i) = x)
    (hn : ∀ i, Even (n i))
    (hττ : ∀ x, τ (τ x) = x)
    (hυC : ∀ x, υ x ∈ C ↔ x ∉ C)
    (hself : ∀ x, x ∈ B x)
    (hpr : ∀ x, pr x = p x)
    (hυp : ∀ x, p (υ x) = p x)
    (hPin : ∀ x, p x ∈ P)
    (hPout : ∀ e ∈ P, ∃ x, p x = e) :
    {e | ∃ i r, r < n i / 2 ∧ pr (σ^[2 * r] (μ i)) = e} = P := by
  -- 準備の前半: 最小元は第一色で、`σ^[s] (μ i)` が第一色であることと `s` が偶数であることは同値。
  have hμC : ∀ i, μ i ∈ C := by
    intro i
    rw [hC, hμbase i (μ i) (hμmem i)]
    exact hO0 (μ i)
  have hparity : ∀ i s, σ^[s] (μ i) ∈ C ↔ Even s := by
    intro i s
    induction s with
    | zero => exact ⟨fun _ => ⟨0, rfl⟩, fun _ => hμC i⟩
    | succ s ih =>
      rw [Function.iterate_succ_apply', hsucc, Nat.even_add_one, ih]
  -- 準備の後半: 閉路の第一色の点は一周期の列挙の偶数番目である。
  have henum : ∀ i x, x ∈ B i → x ∈ C → ∃ r, r < n i / 2 ∧ σ^[2 * r] (μ i) = x := by
    intro i x hx hxC
    obtain ⟨s, hs, hsx⟩ := (hcycle i x).1 hx
    obtain ⟨r, hr⟩ := (hparity i s).1 (hsx ▸ hxC)
    obtain ⟨k, hk⟩ := hn i
    refine ⟨r, by omega, ?_⟩
    rw [show 2 * r = s by omega]
    exact hsx
  ext e
  constructor
  · -- 右辺の元は活動点の台なので補辺に入る。
    rintro ⟨i, r, -, rfl⟩
    rw [hpr]
    exact hPin _
  · intro he
    obtain ⟨x, rfl⟩ := hPout e he
    by_cases hxC : x ∈ C
    · obtain ⟨r, hr, hrx⟩ := henum x x (hself x) hxC
      exact ⟨x, r, hr, by rw [hrx, hpr]⟩
    · -- 第二色なら、長い相手は第一色で同じ閉路に属する。
      have hυC' : υ x ∈ C := (hυC x).2 hxC
      have hυB : υ x ∈ B x := by
        rw [hB]
        right
        have h := hOinv (τ x) (τ x) (hO0 (τ x))
        rwa [hstep, hττ] at h
      obtain ⟨r, hr, hrx⟩ := henum x (υ x) hυB hυC'
      exact ⟨x, r, hr, by rw [hrx, hpr, hυp]⟩

end Ising2DLambda.NecSuf.KacWard
