/- 退避: 本文から参照用ノートへ移した定義・主張の形式化で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/NecSuf/KacWard/FirstHitConnectingStaircase.lean）。ビルドの対象ではない。 -/
/-
「接続階段は元の持ち上げと始点でのみ、移動後の持ち上げと終点でのみ交わる」
の必要十分版。

格子から切り離すと、必要なのは単射な点列、上端以下にある元の点族、一定量だけ
座標を上げた移動後の点族、正の最初の当たり歩数だけである。
-/
import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.KacWard

/-- 最初に移動後の点族へ当たる正の歩数の有限集合。 -/
noncomputable def firstHitStepSet {I X : Type*} (path : ℕ → X)
    (translated : I → X) (bound : ℕ) : Finset ℕ := by
  classical
  exact (Finset.Icc 1 bound).filter (fun s => ∃ i, path s = translated i)

/-- 当たり歩数の有限集合の最小元。 -/
noncomputable def firstHitStep {I X : Type*} (path : ℕ → X)
    (translated : I → X) (bound : ℕ)
    (hnonempty : (firstHitStepSet path translated bound).Nonempty) : ℕ :=
  (firstHitStepSet path translated bound).min' hnonempty

/-- 最初の当たりで止めた点列。定義域は始点から最初の当たりまで。 -/
noncomputable def firstHitPrefix {I X : Type*} (path : ℕ → X)
    (translated : I → X) (bound : ℕ)
    (hnonempty : (firstHitStepSet path translated bound).Nonempty) :
    Fin (firstHitStep path translated bound hnonempty + 1) → X :=
  fun s => path s.val

/-- 最初の当たりで打ち切った単射な点列は、二つの点族と両端でだけ交わる。 -/
theorem first_hit_prefix_meets_families_only_at_ends_necSuf
    {I X : Type*} (path : ℕ → X) (original translated : I → X)
    (coordinate : X → ℤ) (hit : ℕ) (baseIndex : I) (lower upper shift : ℤ)
    (hinjective : Function.Injective path)
    (hbase : path 0 = original baseIndex)
    (hbaseCoordinate : coordinate (path 0) = upper)
    (hlower : ∀ i : I, lower ≤ coordinate (original i))
    (htranslatedCoordinate : ∀ i : I,
      coordinate (translated i) = coordinate (original i) + shift)
    (hgap : shift > upper - lower)
    (_hhitPositive : 1 ≤ hit)
    (horiginal : ∀ s : ℕ, 1 ≤ s → s ≤ hit → ∀ i : I, path s ≠ original i)
    (hhit : ∃ i : I, path hit = translated i)
    (hminimal : ∀ s : ℕ, 1 ≤ s → s < hit → ∀ i : I, path s ≠ translated i) :
    (∀ s s' : ℕ, s ≤ hit → s' ≤ hit → path s = path s' → s = s') ∧
      path 0 = original baseIndex ∧
      (∀ s : ℕ, 1 ≤ s → s ≤ hit → ∀ i : I, path s ≠ original i) ∧
      (∃ i : I, path hit = translated i) ∧
      (∀ s : ℕ, s < hit → ∀ i : I, path s ≠ translated i) := by
  constructor
  · intro s s' _hs _hs' heq
    exact hinjective heq
  constructor
  · exact hbase
  constructor
  · exact horiginal
  constructor
  · exact hhit
  · intro s hs i
    by_cases hs0 : s = 0
    · subst s
      intro heq
      have htranslated := htranslatedCoordinate i
      have horiginalLower := hlower i
      rw [← heq, hbaseCoordinate] at htranslated
      omega
    · exact hminimal s (Nat.one_le_iff_ne_zero.mpr hs0) hs i

end Ising2DLambda.NecSuf.KacWard
