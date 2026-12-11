/-
「横断のない閉歩道を接触点で分けても各子に横断は生じない」の具体版が、必要十分版
`contact_vertex_passes`・`contact_split_child_crossing_free` の特殊化として得られることの記録。
通過の添字を歩道の添字、頂点を入辺の終点、入る方向・出る方向を入辺・出辺の方向番号、
元の横断と子の横断を `indexPairCrossing`、子の添字の写像を `smoothedSplitIndexA`・`smoothedSplitIndexB` に取る。
-/
import Ising2DLambda.KacWard.CrossingFreeContactSplitChildren
import Ising2DLambda.NecSuf.KacWard.CrossingFreeContactSplitChildren
import Ising2DLambda.NecSuf.KacWard.ContactSplitConnections
import Ising2DLambda.NecSuf.KacWard.EdgeSimpleReconnection

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial

variable {L m : ℕ} [NeZero L]

theorem contact_vertex_passes_from_necSuf (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (hinj : Function.Injective fun r => (γ r).1)
    {k l : Fin (m + 1)} (hkl : k ≠ l) (hcontact : orientedTarget (γ k) = orientedTarget (γ l))
    (r : Fin (m + 1)) (hr : orientedTarget (γ r) = orientedTarget (γ k)) : r = k ∨ r = l :=
  Ising2DLambda.NecSuf.KacWard.contact_vertex_passes (fun r => orientedTarget (γ r))
    (fun r => directionNumber (γ r)) (fun r => directionNumber (γ (closedWalkSuccessor r)))
    (fun r p d hv hr hp => pass_shared_halfEdge_eq γ hγ hinj r p d hv hr hp)
    (pass_halfEdges_ne γ hγ) k l hkl hcontact r hr

theorem contact_split_child_crossing_free_from_necSuf (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (hinj : Function.Injective fun r => (γ r).1)
    {k l : Fin (m + 1)} (hkl : k ≠ l) (hcontact : orientedTarget (γ k) = orientedTarget (γ l))
    (hzero : closedWalkCrossingNumber γ hγ = 0)
    {n : ℕ} (δ : Fin (n + 1) → OrientedEdge L) (hδ : closedNonbacktrackingWalk δ)
    (p : Fin (n + 1) → Fin (m + 1)) (hp : Function.Injective p) (hpos : ∀ j, δ j = γ (p j))
    (hsucc : ∀ j, δ (closedWalkSuccessor j) = smoothedExitEdge γ k l (p j))
    (hnot : ∀ i j, p i = k → p j = l → False) :
    closedWalkCrossingNumber δ hδ = 0 := by
  unfold closedWalkCrossingNumber indexPairCrossing at hzero ⊢
  convert Ising2DLambda.NecSuf.KacWard.crossing_free_contact_split_children_necSuf
    orientedTarget edgeTransverseCrossing
    (fun a b c d h => h.2.2.1)
    (fun a b c d h => ⟨h.2.1, h.1, h.2.2.1.symm, h.2.2.2.2.1, h.2.2.2.1, Ne.symm h.2.2.2.2.2⟩)
    γ closedWalkSuccessor δ closedWalkSuccessor
    (fun r => directionNumber (γ r)) (fun r => directionNumber (γ (closedWalkSuccessor r)))
    (fun r p d hv hr hp => pass_shared_halfEdge_eq γ hγ hinj r p d hv hr hp)
    (pass_halfEdges_ne γ hγ) k l hkl hcontact p hp hpos
    (fun j hjk hjl => by
      rw [hsucc j]
      unfold smoothedExitEdge
      rw [if_neg hjk, if_neg hjl])
    (by convert hzero) hnot

theorem crossing_free_contact_split_children_from_necSuf (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (hinj : Function.Injective fun r => (γ r).1)
    (hzero : closedWalkCrossingNumber γ hγ = 0)
    {k l : Fin (m + 1)} (hkl : k < l) (hcontact : orientedTarget (γ k) = orientedTarget (γ l)) :
    closedWalkCrossingNumber (smoothedSplitWalkA γ hγ k l)
        (contactSplitWalkA_closed γ hγ hinj hkl hcontact) = 0 ∧
      closedWalkCrossingNumber (smoothedSplitWalkB γ hγ k l)
        (contactSplitWalkB_closed γ hγ hinj hkl hcontact) = 0 := by
  have hne : k ≠ l := ne_of_lt hkl
  refine ⟨contact_split_child_crossing_free_from_necSuf γ hγ hinj hne hcontact hzero _ _
      (smoothedSplitIndexA k l) (smoothedSplitIndexA_injective hkl)
      (smoothedSplitWalkA_apply γ hγ k l) (smoothedSplitWalkA_successor γ hγ hkl) ?_,
    contact_split_child_crossing_free_from_necSuf γ hγ hinj hne hcontact hzero _ _
      (smoothedSplitIndexB k l) (smoothedSplitIndexB_injective hkl)
      (smoothedSplitWalkB_apply γ hγ k l) (smoothedSplitWalkB_successor γ hγ hkl) ?_⟩
  · intro i _ hi _
    exact lt_irrefl _ ((smoothedSplitIndexA_range γ hγ hkl k).2 ⟨i, hi⟩).1
  · intro _ j _ hj
    apply (smoothedSplitIndexB_range γ hγ hkl l).2 ⟨j, hj⟩
    change (closedWalkTextIndex k).val < (closedWalkTextIndex l).val ∧
      (closedWalkTextIndex l).val ≤ (closedWalkTextIndex l).val
    rw [closedWalkTextIndex_lt_iff, closedWalkTextIndex_le_iff]
    exact ⟨hkl, le_refl _⟩

/-- 本文の添字 `n`（`1, …, m + 1` を巡回的に延ばしたもの）が指す `γ` の添字 `(n - 1) mod (m + 1)`。
`n + m` の剰余で書くので、`n = 0` は最後の添字 `m` を指す。 -/
def contactSplitTextIndex (m n : ℕ) : Fin (m + 1) :=
  ⟨(n + m) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩

omit [NeZero L] in
theorem contactSplitTextIndex_succ_val (j : Fin (m + 1)) :
    contactSplitTextIndex m (j.val + 1) = j := by
  apply Fin.ext
  simp only [contactSplitTextIndex]
  rw [show j.val + 1 + m = j.val + (m + 1) by ring, Nat.add_mod_right]
  exact Nat.mod_eq_of_lt j.isLt

omit [NeZero L] in
/-- 本文の巡回後続 `σ` で一つ進めた添字は、`γ` の巡回後続の添字である。 -/
theorem contactSplitTextIndex_successor (r : ℕ) :
    contactSplitTextIndex m (if r = m + 1 then 1 else r + 1) =
      closedWalkSuccessor (contactSplitTextIndex m r) := by
  unfold contactSplitTextIndex
  rw [closedWalkSuccessor_mod]
  apply Fin.ext
  simp only
  split_ifs with hr
  · subst hr
    rw [show m + 1 + m + 1 = (m + 1) + (m + 1) by ring, Nat.add_mod_right, Nat.mod_self,
      show 1 + m = m + 1 by ring, Nat.mod_self]
  · rw [show r + 1 + m = r + m + 1 by ring]

omit [NeZero L] in
/-- 必要十分版 `contactSplitConnections_necSuf` を、本文の添字の辺列 `n ↦ γ_{(n - 1) mod (m + 1)}`、
接続の関係「非後退な後続」、接触対 `k + 1 < l + 1` に適用したもの。 -/
theorem contactSplitConnections_of_walk (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (hinj : Function.Injective fun r => (γ r).1)
    {k l : Fin (m + 1)} (hkl : k < l) (hcontact : orientedTarget (γ k) = orientedTarget (γ l)) :
    let edge : ℕ → OrientedEdge L := fun n => γ (contactSplitTextIndex m n)
    let Next : OrientedEdge L → OrientedEdge L → Prop := fun e f => f ∈ nonbacktrackingSuccessors e
    (∀ r, k.val + 1 < r → r < l.val + 1 → Next (edge r) (edge (r + 1))) ∧
    Next (edge (l.val + 1)) (edge (k.val + 1 + 1)) ∧
    (∀ r, l.val + 1 < r → r < m + 1 → Next (edge r) (edge (r + 1))) ∧
    (l.val + 1 < m + 1 → Next (edge (m + 1)) (edge 1)) ∧
    (∀ r, 1 ≤ r → r < k.val + 1 → Next (edge r) (edge (r + 1))) ∧
    Next (edge (k.val + 1))
      (edge (if l.val + 1 = m + 1 then 1 else l.val + 1 + 1)) := by
  intro edge Next
  have hkl' : k.val < l.val := hkl
  let σ : ℕ → ℕ := fun r => if r = m + 1 then 1 else r + 1
  let ν : ℕ → ℕ := fun r =>
    if r = k.val + 1 then σ (l.val + 1) else if r = l.val + 1 then σ (k.val + 1) else σ r
  have hne : k.val + 1 ≠ l.val + 1 := by omega
  have hlk : l.val ≠ k.val := by omega
  have hedgeσ (r : ℕ) : edge (σ r) = γ (closedWalkSuccessor (contactSplitTextIndex m r)) := by
    simp only [edge, σ]
    rw [contactSplitTextIndex_successor]
  have hk : edge (k.val + 1) = γ k := by simp only [edge, contactSplitTextIndex_succ_val]
  have hl : edge (l.val + 1) = γ l := by simp only [edge, contactSplitTextIndex_succ_val]
  have hσk : edge (σ (k.val + 1)) = γ (closedWalkSuccessor k) := by
    rw [hedgeσ, contactSplitTextIndex_succ_val]
  have hσl : edge (σ (l.val + 1)) = γ (closedWalkSuccessor l) := by
    rw [hedgeσ, contactSplitTextIndex_succ_val]
  exact Ising2DLambda.NecSuf.KacWard.contactSplitConnections_necSuf Next edge (m + 1)
    (k.val + 1) (l.val + 1) σ ν (fun r => rfl)
    (by simp only [ν, if_pos rfl])
    (by simp [ν, hlk])
    (fun r hrk hrl => by simp only [ν, if_neg hrk, if_neg hrl])
    (fun r _ _ => by
      show edge (σ r) ∈ nonbacktrackingSuccessors (edge r)
      rw [hedgeσ]
      exact closedWalkPass_valid γ hγ (contactSplitTextIndex m r))
    (by
      show edge (σ (l.val + 1)) ∈ nonbacktrackingSuccessors (edge (k.val + 1))
      rw [hσl, hk]
      exact contactSwappedExit_mem_nonbacktrackingSuccessors γ hγ hinj hcontact)
    (by
      show edge (σ (k.val + 1)) ∈ nonbacktrackingSuccessors (edge (l.val + 1))
      rw [hσk, hl]
      exact contactSwappedExit_mem_nonbacktrackingSuccessors γ hγ hinj hcontact.symm)
    (by omega) (by have := l.isLt; omega)

omit [NeZero L] in
/-- `γ_A` が閉じた非後退辺列であること（`contactSplitWalkA_closed`）を、必要十分版
`contactSplitConnections_necSuf` が与える終辺 `e_l` から始辺 `e_{k+1}` への接続から導く。 -/
theorem contactSplitWalkA_closed_from_necSuf (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (hinj : Function.Injective fun r => (γ r).1)
    {k l : Fin (m + 1)} (hkl : k < l) (hcontact : orientedTarget (γ k) = orientedTarget (γ l)) :
    closedNonbacktrackingWalk (smoothedSplitWalkA γ hγ k l) := by
  apply closedWalkSegment_closed γ hγ
  have hk' : k.val < l.val := hkl
  have hconn := (contactSplitConnections_of_walk γ hγ hinj hkl hcontact).2.1
  simp only at hconn
  have hl : contactSplitTextIndex m (l.val + 1) = l := contactSplitTextIndex_succ_val l
  have hfirst : contactSplitTextIndex m (k.val + 1 + 1) =
      (⟨(k.val + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ : Fin (m + 1)) := by
    apply Fin.ext
    simp only [contactSplitTextIndex]
    rw [show k.val + 1 + 1 + m = (k.val + 1) + (m + 1) by ring, Nat.add_mod_right]
  have hlast : (⟨(k.val + 1 + (l.val - k.val - 1)) % (m + 1),
      Nat.mod_lt _ (Nat.succ_pos m)⟩ : Fin (m + 1)) = l := by
    apply Fin.ext
    simp only
    rw [show k.val + 1 + (l.val - k.val - 1) = l.val by omega]
    exact Nat.mod_eq_of_lt l.isLt
  rw [hlast, ← hfirst, ← hl]
  exact hconn

omit [NeZero L] in
/-- `γ_B` が閉じた非後退辺列であること（`contactSplitWalkB_closed`）を、必要十分版
`contactSplitConnections_necSuf` が与える終辺 `e_k` から始辺 `e_{σ(l)}` への接続から導く。 -/
theorem contactSplitWalkB_closed_from_necSuf (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (hinj : Function.Injective fun r => (γ r).1)
    {k l : Fin (m + 1)} (hkl : k < l) (hcontact : orientedTarget (γ k) = orientedTarget (γ l)) :
    closedNonbacktrackingWalk (smoothedSplitWalkB γ hγ k l) := by
  apply closedWalkSegment_closed γ hγ
  have hk' : k.val < l.val := hkl
  have hl' := l.isLt
  have hconn := (contactSplitConnections_of_walk γ hγ hinj hkl hcontact).2.2.2.2.2
  simp only at hconn
  have hk : contactSplitTextIndex m (k.val + 1) = k := contactSplitTextIndex_succ_val k
  have hfirst : contactSplitTextIndex m
      (if l.val + 1 = m + 1 then 1 else l.val + 1 + 1) =
      (⟨(l.val + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ : Fin (m + 1)) := by
    apply Fin.ext
    simp only [contactSplitTextIndex]
    split_ifs with hlm
    · rw [show 1 + m = m + 1 by ring, hlm]
    · rw [show l.val + 1 + 1 + m = (l.val + 1) + (m + 1) by ring, Nat.add_mod_right]
  have hlast : (⟨(l.val + 1 + (m - l.val + k.val)) % (m + 1),
      Nat.mod_lt _ (Nat.succ_pos m)⟩ : Fin (m + 1)) = k := by
    apply Fin.ext
    simp only
    rw [show l.val + 1 + (m - l.val + k.val) = (m + 1) + k.val by omega, Nat.add_mod_left]
    exact Nat.mod_eq_of_lt k.isLt
  rw [hlast, ← hfirst, ← hk]
  exact hconn


omit [NeZero L] in
/-- 接触対の出辺交換が非後退であること（`contactSwappedExit_mem_nonbacktrackingSuccessors`）を、
必要十分版 `reversal_avoidance_necSuf` から得る。向き付き辺 `(辺, 向き)` を
`(辺, 向きの 0/1)` の整数の対へ送ると、反転は `(辺, 1 - 向き)` へ送られる。
台の辺の一致から対の一致が従うことは、台の辺の相異性 `hinj` が与える。 -/
theorem contactSwappedExit_mem_nonbacktrackingSuccessors_from_necSuf
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (hinj : Function.Injective fun r => (γ r).1)
    {k l : Fin (m + 1)} (hcontact : orientedTarget (γ k) = orientedTarget (γ l)) :
    γ (closedWalkSuccessor l) ∈ nonbacktrackingSuccessors (γ k) := by
  let code : OrientedEdge L → Edge L × ℤ := fun e => (e.1, (e.2.toNat : ℤ))
  have hcode_reversal (e : OrientedEdge L) :
      code (reversal e) = ((code e).1, 1 - (code e).2) := by
    rcases e with ⟨edge, direction⟩
    cases direction <;> rfl
  have hd : (code (γ k)).2 = 0 ∨ (code (γ k)).2 = 1 := by
    cases (γ k).2 <;> simp [code]
  have hcase : (code (γ (closedWalkSuccessor l))).1 = (code (γ k)).1 →
      code (γ (closedWalkSuccessor l)) = code (γ k) := by
    intro h
    have hindex : closedWalkSuccessor l = k := hinj h
    rw [hindex]
  have havoid := Ising2DLambda.NecSuf.KacWard.reversal_avoidance_necSuf
    (code (γ k)) (code (γ (closedWalkSuccessor l))) hd hcase
  refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,
    hcontact.trans (closedWalk_target_eq_source γ hγ l), fun hrev => ?_⟩
  apply havoid
  rw [hrev, hcode_reversal]

end Ising2DLambda.KacWard
