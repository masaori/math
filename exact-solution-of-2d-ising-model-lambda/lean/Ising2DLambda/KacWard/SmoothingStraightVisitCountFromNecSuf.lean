/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.SmoothingStraightVisitCount
import Ising2DLambda.NecSuf.KacWard.SmoothingStraightVisitCount
import Ising2DLambda.KacWard.ClosedWalkPassesFromNecSuf

namespace Ising2DLambda.KacWard

open Ising2DLambda.NecSuf.KacWard
open Ising2DLambda.PartitionPolynomial

theorem smoothedStraightVisitCount_from_necSuf {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (k l : Fin (m + 1))
    (w : Vertex L) (a : ZMod 2) :
    smoothedStraightVisitCount γ hγ k l w a =
      Ising2DLambda.NecSuf.KacWard.smoothedStraightVisitCount γ orientedTarget
        (fun e f => stepTurning e f = 0)
        (fun e => directionAxis (directionNumber e)) k l w a := by
  simp only [smoothedStraightVisitCount,
    Ising2DLambda.NecSuf.KacWard.smoothedStraightVisitCount,
    smoothedExitEdge, Ising2DLambda.NecSuf.KacWard.smoothedSuccessorEdge,
    closedWalkSuccessor_from_necSuf]

/-- 具体版 `smoothing_straight_visit_count_update` を、必要十分版
`flip_single_membership_card_necSuf` から導く。横断の頂点では、軸 `ax` に属する側の添字
（`a` か `b`）だけが平滑化で直進を失い、他の添字の帰属は変わらないので、その一元を `x` として
必要十分版を適用する。横断の頂点でない `w` では、どの添字の帰属も変わらない。 -/
theorem smoothing_straight_visit_count_update_from_necSuf {m : ℕ} {V : Type}
    [DecidableEq V]
    (vertex : Fin m → V) (visit visit' : Fin m → LocalVisit) (a b : Fin m)
    (hcross : IndexCrossing vertex visit a b)
    (hother : ∀ r, r ≠ a → r ≠ b → visit' r = visit r)
    (ha : (visit' a).turn ≠ .straight) (hb : (visit' b).turn ≠ .straight)
    (w : V) (ax : Bool) :
    (Finset.univ.filter fun k : Fin m => vertex k = w ∧
        (visit k).turn = .straight ∧ (visit k).vertical = ax).card
      = (Finset.univ.filter fun k : Fin m => vertex k = w ∧
          (visit' k).turn = .straight ∧ (visit' k).vertical = ax).card
        + (if vertex a = w then 1 else 0) := by
  classical
  obtain ⟨hvtx, hsa, hsb, haxne⟩ := hcross
  by_cases hw : vertex a = w
  · -- 人手証明の「w = v の場合」: 軸 ax に属する側の添字がちょうど一つ除かれる
    rw [if_pos hw]
    by_cases hax : (visit a).vertical = ax
    · -- 除かれる一元は a
      refine flip_single_membership_card_necSuf Finset.univ _ _ a (Finset.mem_univ a)
        ⟨hw, hsa, hax⟩ (fun hQ => ha hQ.2.1) ?_
      intro y _ hya
      by_cases hyb : y = b
      · subst hyb
        constructor
        · rintro ⟨_, _, hbx⟩
          exact absurd (hbx.trans hax.symm) (Ne.symm haxne)
        · rintro ⟨_, hbt, _⟩
          exact absurd hbt hb
      · rw [hother y hya hyb]
    · -- 除かれる一元は b（Bool は二値なので b の軸が ax に一致する）
      have hbx : (visit b).vertical = ax := by
        cases h1 : (visit a).vertical <;> cases h2 : (visit b).vertical <;>
          cases ax <;> simp_all
      have hbw : vertex b = w := hvtx.symm.trans hw
      refine flip_single_membership_card_necSuf Finset.univ _ _ b (Finset.mem_univ b)
        ⟨hbw, hsb, hbx⟩ (fun hQ => hb hQ.2.1) ?_
      intro y _ hyb
      by_cases hya : y = a
      · subst hya
        constructor
        · rintro ⟨_, _, hax'⟩
          exact absurd hax' hax
        · rintro ⟨_, hat, _⟩
          exact absurd hat ha
      · rw [hother y hya hyb]
  · -- 人手証明の「w ≠ v の場合」: どの添字の帰属も変わらない
    rw [if_neg hw, Nat.add_zero]
    have hbw : vertex b ≠ w := by
      rw [← hvtx]
      exact hw
    have hiff : ∀ y ∈ (Finset.univ : Finset (Fin m)),
        ((vertex y = w ∧ (visit y).turn = .straight ∧ (visit y).vertical = ax) ↔
          (vertex y = w ∧ (visit' y).turn = .straight ∧ (visit' y).vertical = ax)) := by
      intro y _
      by_cases hya : y = a
      · subst hya
        constructor
        · rintro ⟨hyw, _, _⟩
          exact absurd hyw hw
        · rintro ⟨hyw, _, _⟩
          exact absurd hyw hw
      · by_cases hyb : y = b
        · subst hyb
          constructor
          · rintro ⟨hyw, _, _⟩
            exact absurd hyw hbw
          · rintro ⟨hyw, _, _⟩
            exact absurd hyw hbw
        · rw [hother y hya hyb]
    rw [Finset.filter_congr hiff]

end Ising2DLambda.KacWard
