/-
「辺の重複がない閉歩道の位相は二次符号と横断数で決まる」の具体版 `edgeDistinctWalk_quadraticSign` の結論が、
必要十分版 `edge_distinct_walk_quadratic_sign_necSuf` の特殊化として得られることを示す導出版。
具体版の証明はこのファイルに依存しない。

特殊化: 係数の住処は `Qbar`、族は横断消去の具体版が与える `ClosedNonbacktrackingWalkData L` のリスト、
`a`・`b` はスピン構造の成分の `Bool.toNat`、二次符号 `q` は切断線偶奇の対での巻き付き二次符号、
`Pfam` は台の対ごとの交差形式の和 `chainPairIntersectionSum`。引用する主張の結論は、横断消去・接触消去・
接触対数の零・頂点単純な閉歩道の二次符号・ねじれ符号の積の具体版と、族の二次符号の積の導出版から得る。
前半の式鎖は必要十分版の中で示すので、具体版の前半 `crossingFreeWalk_quadraticSign` は使わない。
-/
import Ising2DLambda.KacWard.EdgeDistinctWalkQuadraticSign
import Ising2DLambda.NecSuf.KacWard.EdgeDistinctWalkQuadraticSign
import Ising2DLambda.KacWard.WalkFamilyQuadraticSignProductFromNecSuf

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial Ising2DLambda.AlgebraicEigenvalue

variable {L : ℕ} [NeZero L]

/-- 接触消去の具体版を、必要十分版の仮定 `helim` の形へ読み替える。 -/
theorem contactElimination_for_necSuf {z : Qbar} (hz4 : z ^ 4 = -1)
    (δ : ClosedNonbacktrackingWalkData L) (hinj : Function.Injective fun r => (δ.walk r).1)
    (hzero : δ.crossing = 0) :
    ∃ αs : List (ClosedNonbacktrackingWalkData L), αs ≠ [] ∧
      (∀ α ∈ αs, (Function.Injective fun r => (α.walk r).1) ∧
        Function.Injective (orientedTarget ∘ α.walk)) ∧
      (αs.map fun α => α.seam.1).sum % 2 = δ.seam.1 ∧
      (αs.map fun α => α.seam.2).sum % 2 = δ.seam.2 ∧
      z ^ δ.turning = (-1 : Qbar) ^ (((αs.length - 1 : ℕ) : ZMod 2) +
        chainPairIntersectionSum (αs.map (·.support))).val *
        (αs.map fun α => z ^ α.turning).prod := by
  obtain ⟨αs, hne, hgood, -, -, hseam, hphase⟩ :=
    crossing_free_contact_elimination_phase hz4 δ.walk δ.closed hinj hzero
  exact ⟨αs, hne, fun α hα => ⟨(hgood α hα).1, (hgood α hα).2.1⟩,
    congrArg Prod.fst hseam, congrArg Prod.snd hseam, hphase⟩

/-- `claim_edge_distinct_walk_quadratic_sign` の証明の前半を必要十分版から導く。 -/
theorem crossingFreeWalk_quadraticSign_from_necSuf {m : ℕ} (s : SpinStructure) {z : Qbar}
    (hz4 : z ^ 4 = -1)
    (δ : Fin (m + 1) → OrientedEdge L) (hδ : closedNonbacktrackingWalk δ)
    (hinj : Function.Injective fun r => (δ r).1) (hzero : closedWalkCrossingNumber δ hδ = 0) :
    -((-1 : Qbar) ^ (s.1.toNat * (edgeSequenceSeamParities (List.ofFn δ)).1 +
          s.2.toNat * (edgeSequenceSeamParities (List.ofFn δ)).2)) *
        z ^ cyclicTotalTurning δ hδ =
      ((torusQuadraticSign s.1 s.2
          (decide ((edgeSequenceSeamParities (List.ofFn δ)).1 = 1))
          (decide ((edgeSequenceSeamParities (List.ofFn δ)).2 = 1)) : ℤ) : Qbar) := by
  rcases s with ⟨a, b⟩
  obtain ⟨αs, hne, hgood, hH, hV, hphase⟩ :=
    contactElimination_for_necSuf hz4 ⟨m, δ, hδ⟩ hinj hzero
  simp only [ClosedNonbacktrackingWalkData.turning, ClosedNonbacktrackingWalkData.seam] at hH hV hphase
  refine Ising2DLambda.NecSuf.KacWard.crossing_free_walk_quadratic_sign_necSuf z a.toNat b.toNat
    (fun α => α.seam.1) (fun α => α.seam.2) (·.turning)
    (fun h v => ((torusQuadraticSign a b (decide (h = 1)) (decide (v = 1)) : ℤ) : Qbar))
    (fun αs => chainPairIntersectionSum (αs.map (·.support)))
    (fun α => Function.Injective fun r => (α.walk r).1)
    (fun α => Function.Injective (orientedTarget ∘ α.walk))
    (fun α => contactPairCount α.walk α.closed = 0)
    ?_ ?_ ?_ αs hne ?_ _ _ _ ?_ ?_ ?_
  -- claim_zero_contact_iff_distinct_pass_vertices
  · exact fun α hα => (contactPairCount_eq_zero_iff_pass_vertices_injective α.walk α.closed).mpr hα
  -- claim_vertex_simple_orbit_quadratic_sign
  · exact fun α hα => vertexSimpleOrbit_quadraticSign (a, b) hz4 α.walk α.closed hα
  -- claim_walk_family_quadratic_sign_product
  · exact fun βs hβs => torusQuadraticSign_walkFamily_from_necSuf (a, b) βs hβs
  -- claim_crossing_free_contact_elimination_phase
  · exact hgood
  · exact hH
  · exact hV
  · exact hphase

theorem edgeDistinctWalk_quadraticSign_from_necSuf {m : ℕ} (s : SpinStructure) {z : Qbar}
    (hz4 : z ^ 4 = -1) (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (hinj : Function.Injective fun r => (γ r).1) :
    -(∏ k, ((twistSign s (γ k) : ℤ) : Qbar)) * z ^ cyclicTotalTurning γ hγ =
      ((torusQuadraticSign s.1 s.2
          (decide ((edgeSequenceSeamParities (List.ofFn γ)).1 = 1))
          (decide ((edgeSequenceSeamParities (List.ofFn γ)).2 = 1)) : ℤ) : Qbar) *
        (-1 : Qbar) ^ closedWalkCrossingNumber γ hγ := by
  rcases s with ⟨a, b⟩
  have hz : z ≠ 0 := by
    intro h
    rw [h] at hz4
    norm_num at hz4
  obtain ⟨δs, hne, -, -, hzero, hinjs, hturn, hseam, hcross⟩ :=
    edge_distinct_crossing_elimination_parity γ hγ hinj
  have hseam1 : (edgeSequenceSeamParities (List.ofFn γ)).1 =
      (δs.map fun δ => δ.seam.1).sum % 2 := (congrArg Prod.fst hseam).symm
  have hseam2 : (edgeSequenceSeamParities (List.ofFn γ)).2 =
      (δs.map fun δ => δ.seam.2).sum % 2 := (congrArg Prod.snd hseam).symm
  refine Ising2DLambda.NecSuf.KacWard.edge_distinct_walk_quadratic_sign_necSuf z hz a.toNat b.toNat
    (fun δ => δ.seam.1) (fun δ => δ.seam.2) (·.turning)
    (fun h v => ((torusQuadraticSign a b (decide (h = 1)) (decide (v = 1)) : ℤ) : Qbar))
    (fun αs => chainPairIntersectionSum (αs.map (·.support)))
    (fun α => Function.Injective fun r => (α.walk r).1)
    (fun α => Function.Injective (orientedTarget ∘ α.walk))
    (fun α => contactPairCount α.walk α.closed = 0)
    ?_ ?_ ?_ δs hne ?_ ?_ _ _ _ _ _ ?_ ?_ ?_ ?_ ?_
  -- claim_zero_contact_iff_distinct_pass_vertices
  · exact fun α hα => (contactPairCount_eq_zero_iff_pass_vertices_injective α.walk α.closed).mpr hα
  -- claim_vertex_simple_orbit_quadratic_sign
  · exact fun α hα => vertexSimpleOrbit_quadraticSign (a, b) hz4 α.walk α.closed hα
  -- claim_walk_family_quadratic_sign_product
  · exact fun βs hβs => torusQuadraticSign_walkFamily_from_necSuf (a, b) βs hβs
  -- claim_edge_distinct_crossing_elimination_parity
  · exact hinjs
  -- claim_crossing_free_contact_elimination_phase を各 δ_i へ
  · exact fun δ hδ => contactElimination_for_necSuf hz4 δ (hinjs δ hδ) (hzero δ hδ)
  -- claim_walk_twist_sign_product
  · rw [prod_twistSign_eq_list, walkTwistSign_product]
    push_cast
    rfl
  · exact hturn
  · exact hseam1.symm
  · exact hseam2.symm
  · exact hcross

end Ising2DLambda.KacWard
