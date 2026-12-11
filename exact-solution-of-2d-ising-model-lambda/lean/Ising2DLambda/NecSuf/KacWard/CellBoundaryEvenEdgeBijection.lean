/-
「穴のないセル集合の部分集合と偶辺集合は境界で一対一に対応する」
（`claim_cell_boundary_even_edge_bijection`）の必要十分版。

格子・セルの形は外し、セルの型 `α`、辺の型 `β`、頂点の型 `γ` と、各セルの辺の有限集合
`edgesOf`、境界 `boundary`、頂点と辺の接続 `incident` だけを置く。本文の証明の段を同じ順に辿る。
1. 写像が指定した集合へ入ること: 境界の辺は部分集合のセルの辺なので、全体のセル集合の辺に属する。
   各頂点で境界の四辺の指示値の和が二を法として零であること（`hvertex`、本文が引く
   `claim_plane_cell_boundary_even_at_vertex`）を、四辺の和と接続辺の本数の偶奇の対応
   （`hincident`、本文が引く `claim_grid_incident_four_edge_parity`）で接続辺の本数の偶数性へ移す。
2. 単射: 境界が等しければ部分集合が等しい（`hinj`、本文が引く `claim_plane_cell_boundary_injective`）。
3. 全射: 指定した偶辺集合は部分集合の境界である（`hpreimage`、本文が引く
   `claim_even_edge_set_cell_boundary`）。
-/
import Mathlib

namespace Ising2DLambda.NecSuf.KacWard

variable {α β γ : Type*} [DecidableEq β]

/-- 偶辺集合: 全体のセル集合 `ambient` の辺に含まれ、各頂点に接する辺の本数が偶数の有限集合。 -/
def IsEvenEdgeSubsetNecSuf (edgesOf : α → Finset β) (incident : γ → β → Prop)
    [∀ v, DecidablePred (incident v)] (ambient : Finset α) (E : Finset β) : Prop :=
  E ⊆ ambient.biUnion edgesOf ∧ ∀ v, Even (E.filter (incident v)).card

/-- 本文の写像 `T ↦ B(T)`（`T ⊆ S`）。値が偶辺集合であることは段 1 で示す。 -/
def boundaryEvenEdgeMapNecSuf (edgesOf : α → Finset β) (boundary : Finset α → Finset β)
    (incident : γ → β → Prop) [∀ v, DecidablePred (incident v)]
    (fourSum : Finset β → γ → ZMod 2) (ambient : Finset α)
    (hboundaryEdges : ∀ A, boundary A ⊆ A.biUnion edgesOf)
    (hvertex : ∀ A v, fourSum (boundary A) v = 0)
    (hincident : ∀ E v, fourSum E v = 0 → Even (E.filter (incident v)).card)
    (A : {T : Finset α // T ⊆ ambient}) :
    {E : Finset β // IsEvenEdgeSubsetNecSuf edgesOf incident ambient E} :=
  ⟨boundary A.1,
    -- 段 1 の前半: 境界の辺は `A` のセルの辺であり、`A ⊆ ambient` なので全体の辺に属する
    (hboundaryEdges A.1).trans (Finset.biUnion_subset_biUnion_of_subset_left edgesOf A.2),
    -- 段 1 の後半: 各頂点の四辺の和が零なので、接続辺の本数は偶数
    fun v => hincident (boundary A.1) v (hvertex A.1 v)⟩

/-- `claim_cell_boundary_even_edge_bijection` の必要十分版。 -/
theorem boundary_even_edge_bijective_necSuf (edgesOf : α → Finset β)
    (boundary : Finset α → Finset β)
    (incident : γ → β → Prop) [∀ v, DecidablePred (incident v)]
    (fourSum : Finset β → γ → ZMod 2) (ambient : Finset α)
    (hboundaryEdges : ∀ A, boundary A ⊆ A.biUnion edgesOf)
    (hvertex : ∀ A v, fourSum (boundary A) v = 0)
    (hincident : ∀ E v, fourSum E v = 0 → Even (E.filter (incident v)).card)
    (hinj : Function.Injective boundary)
    (hpreimage : ∀ E, IsEvenEdgeSubsetNecSuf edgesOf incident ambient E →
      ∃ A, A ⊆ ambient ∧ boundary A = E) :
    Function.Bijective (boundaryEvenEdgeMapNecSuf edgesOf boundary incident fourSum ambient
      hboundaryEdges hvertex hincident) := by
  constructor
  -- 段 2: 単射
  · intro A B hAB
    exact Subtype.ext (hinj (congrArg Subtype.val hAB))
  -- 段 3: 全射
  · intro E
    obtain ⟨A, hA, hboundary⟩ := hpreimage E.1 E.2
    exact ⟨⟨A, hA⟩, Subtype.ext hboundary⟩

end Ising2DLambda.NecSuf.KacWard
