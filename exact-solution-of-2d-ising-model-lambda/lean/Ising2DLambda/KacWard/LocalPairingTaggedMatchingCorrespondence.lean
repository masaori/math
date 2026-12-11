import Ising2DLambda.KacWard.LocalPairingSignedSum
import Ising2DLambda.KacWard.TaggedMatchingTermNonzero
import Ising2DLambda.KacWard.TaggedCyclePairWalk

/-!
`claim_local_pairing_signed_sum`（偶部分グラフ上の局所対合の符号付き和は一である）の
二つ目の等式のうち、非零の標識付き完全マッチングと局所対合族の一対一対応の段の具体版。

人手証明の段落（`claim_local_pairing_signed_sum` の証明の、一つ目の等式の後の最初の段落）の文の順との対応:

1. 「`claim_tagged_matching_local_pairs` により非零項の短い対は頂点ごとの対合を与える。非零項では長い標識の対が
   反転の対であり短い標識の対の二つの半辺の始点が等しいこと（`claim_tagged_matching_nonzero_support`）と、…から、
   補辺に乗る半辺の相手は同じ始点を持つ短い標識の対のもう一方であり、相手写像は対合である
   （`claim_perfect_matching_involution`）。」: `nonzeroTaggedMatching_mate_short`（相手は補辺に乗り始点が等しい）と、
   `nonzeroTaggedMatching_localPairing` の前半（相手の方向番号を読む `matchingLocalPairing` が局所対合族に属する）。
2. 「各頂点 `v` で `claim_vertex_port_bijection` の全単射 `d_v : H_v → I` により対合族を向き付き辺の上の局所対合へ
   移す」: `vertexPortInverse`・`portEquiv`・`mem_selectedPortNumbers_iff`・`base_mem_iff_port_selected` と、
   `halfEdgePairing`・`halfEdgePairing_*`。
3. 「`claim_local_pairing_matching_construction` と `claim_local_pairing_matching_term_nonzero` は各対合族から非零項を作り、
   その短い標識は `claim_local_pairing_matching_label_support` の `T_P` であり、
   `claim_local_pairing_matching_complement_recovery` によりその補辺は固定した `P` に等しい」:
   `localPairingTaggedMatching`・`localPairingTaggedMatching_mem`。
4. 「`claim_local_pairing_matching_local_mate_recovery` により、作った項で選択辺の半辺の相手は元の対合族が指す半辺
   なので、異なる対合族からは異なる項ができる」: `localPairingTaggedMatching_mate`・`localPairingTaggedMatching_injective`。
5. 「`claim_tagged_matching_label_recovery` は元の項を回復する」: `localPairingTaggedMatching_eq_of_mate` と
   `nonzeroTaggedMatching_localPairing` の後半。
6. 「上の一対一対応による和の再添字付け」: `nonzeroTaggedMatchings_sum_eq_localPairing_sum`。

一つ目の文が引く「昇順対の端点が向き付き辺の完全列挙をなすこと
（`claim_perfect_matching_enumeration_complete`）」は、`nonzeroTaggedMatching_mate_short` で、補辺に乗る半辺 h を含む
短い対が、h を含む E_D のただ一つの元 asc(h, m_D(h)) に等しいことを述べる段で使う。

`t_P(κ) = t(D,T)` の段と、一つ目の等式との合成は別の段で行う。住処は有限集合で、ℝ / ℂ は現れない。
必要十分版を呼ばない。
-/

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.AlgebraicEigenvalue Ising2DLambda.PartitionPolynomial
  Ising2DLambda.TransferMatrix

variable {L : ℕ} [NeZero L]

/-- 頂点 `v` の全単射 `d_v : H_v → I`（`claim_vertex_port_bijection`）の逆で、
    始点 `v`・方向番号 `i` の向き付き辺を取る。 -/
noncomputable def vertexPortInverse (v : Vertex L) (i : Fin 4) :
    {e : OrientedEdge L // orientedSource e = v} :=
  (Equiv.ofBijective _ (vertexPort_bijective v)).symm (ZMod.finEquiv 4 i)

/-- 向き付き辺を始点と方向番号 `Fin 4` の組へ送る全単射。逆は各頂点 `v` の全単射 `d_v`
    （`claim_vertex_port_bijection`）の逆を並べたものである。 -/
noncomputable def portEquiv : OrientedEdge L ≃ Vertex L × Fin 4 where
  toFun e := (orientedSource e, (ZMod.finEquiv 4).symm (directionNumber e))
  invFun x := (vertexPortInverse x.1 x.2).1
  left_inv e := by
    -- `d_v` の単射性: 始点 `src(e)` の辺で方向番号が `dir(e)` のものは `e` である。
    have h := (Equiv.ofBijective _ (vertexPort_bijective (orientedSource e))).symm_apply_apply
      ⟨e, rfl⟩
    change ((Equiv.ofBijective _ (vertexPort_bijective (orientedSource e))).symm
      (ZMod.finEquiv 4 ((ZMod.finEquiv 4).symm (directionNumber e)))).1 = e
    rw [RingEquiv.apply_symm_apply]
    exact congrArg Subtype.val h
  right_inv x := by
    obtain ⟨v, i⟩ := x
    have hdir := (Equiv.ofBijective _ (vertexPort_bijective v)).apply_symm_apply
      (ZMod.finEquiv 4 i)
    refine Prod.ext (vertexPortInverse v i).2 ?_
    change (ZMod.finEquiv 4).symm (directionNumber (vertexPortInverse v i).1) = i
    change directionNumber (vertexPortInverse v i).1 = ZMod.finEquiv 4 i at hdir
    rw [hdir, RingEquiv.symm_apply_apply]

theorem portEquiv_apply (e : OrientedEdge L) :
    portEquiv e = (orientedSource e, (ZMod.finEquiv 4).symm (directionNumber e)) := rfl

/-- 方向番号 `i` が選択方向集合 `S_v(P)` に属することは、始点 `v`・方向番号 `i` の向き付き辺の
    台が `P` に属することと同値である。 -/
theorem mem_selectedPortNumbers_iff (P : Finset (Edge L)) (v : Vertex L) (i : Fin 4) :
    i ∈ selectedPortNumbers P v ↔ (portEquiv.symm (v, i)).1 ∈ P := by
  classical
  have hport : portEquiv (portEquiv.symm (v, i)) = (v, i) := Equiv.apply_symm_apply _ _
  rw [portEquiv_apply] at hport
  constructor
  · intro hi
    obtain ⟨e, he, hdir⟩ := Finset.mem_image.mp hi
    obtain ⟨hsrc, hP⟩ := (Finset.mem_filter.mp he).2
    have heq : e = portEquiv.symm (v, i) := by
      apply portEquiv.injective
      rw [Equiv.apply_symm_apply, portEquiv_apply, hsrc, hdir]
    exact heq ▸ hP
  · intro hP
    apply Finset.mem_image.mpr
    exact ⟨portEquiv.symm (v, i),
      Finset.mem_filter.mpr ⟨Finset.mem_univ _, congrArg Prod.fst hport, hP⟩,
      congrArg Prod.snd hport⟩

/-- 向き付き辺の台が `P` に属することを、その始点の選択方向集合で言い直す。 -/
theorem base_mem_iff_port_selected (P : Finset (Edge L)) (h : OrientedEdge L) :
    h.1 ∈ P ↔ (portEquiv h).2 ∈ selectedPortNumbers P (portEquiv h).1 := by
  rw [mem_selectedPortNumbers_iff, Prod.mk.eta, Equiv.symm_apply_apply]

/-- 局所対合族 `κ` を、向き付き辺の上の写像へ移す: 始点 `v`・方向番号 `i` の辺を、
    始点 `v`・方向番号 `κ_v(i)` の辺へ送る。 -/
noncomputable def halfEdgePairing (κ : Vertex L → Fin 4 → Fin 4)
    (h : OrientedEdge L) : OrientedEdge L :=
  portEquiv.symm ((portEquiv h).1, κ (portEquiv h).1 (portEquiv h).2)

theorem portEquiv_halfEdgePairing (κ : Vertex L → Fin 4 → Fin 4) (h : OrientedEdge L) :
    portEquiv (halfEdgePairing κ h) =
      ((portEquiv h).1, κ (portEquiv h).1 (portEquiv h).2) :=
  Equiv.apply_symm_apply _ _

theorem halfEdgePairing_selected (P : Finset (Edge L)) (κ : Vertex L → Fin 4 → Fin 4)
    (hκ : κ ∈ vertexLocalPairingChoices P) (h : OrientedEdge L) (hh : h.1 ∈ P) :
    (halfEdgePairing κ h).1 ∈ P := by
  classical
  have hv := (Finset.mem_filter.mp ((vertexLocalPairingChoices_mem_iff P κ).mp hκ
    (portEquiv h).1)).2
  rw [base_mem_iff_port_selected, portEquiv_halfEdgePairing]
  exact (hv.2.1 _ ((base_mem_iff_port_selected P h).mp hh)).1

theorem halfEdgePairing_involutive (P : Finset (Edge L)) (κ : Vertex L → Fin 4 → Fin 4)
    (hκ : κ ∈ vertexLocalPairingChoices P) (h : OrientedEdge L) :
    halfEdgePairing κ (halfEdgePairing κ h) = h := by
  classical
  have hv := (Finset.mem_filter.mp ((vertexLocalPairingChoices_mem_iff P κ).mp hκ
    (portEquiv h).1)).2
  apply portEquiv.injective
  rw [portEquiv_halfEdgePairing, portEquiv_halfEdgePairing, hv.2.2]

theorem halfEdgePairing_ne (P : Finset (Edge L)) (κ : Vertex L → Fin 4 → Fin 4)
    (hκ : κ ∈ vertexLocalPairingChoices P) (h : OrientedEdge L) (hh : h.1 ∈ P) :
    halfEdgePairing κ h ≠ h := by
  classical
  have hv := (Finset.mem_filter.mp ((vertexLocalPairingChoices_mem_iff P κ).mp hκ
    (portEquiv h).1)).2
  intro heq
  have hsnd := congrArg (fun e => (portEquiv e).2) heq
  simp only [portEquiv_halfEdgePairing] at hsnd
  exact (hv.2.1 _ ((base_mem_iff_port_selected P h).mp hh)).2 hsnd

theorem halfEdgePairing_source (κ : Vertex L → Fin 4 → Fin 4) (h : OrientedEdge L) :
    orientedSource (halfEdgePairing κ h) = orientedSource h := by
  have h₁ := congrArg Prod.fst (portEquiv_halfEdgePairing κ h)
  rw [portEquiv_apply, portEquiv_apply] at h₁
  exact h₁

/-- 局所対合族 `κ ∈ 𝒞(P)` から作った標識付き完全マッチング `(D, T)`
    （`claim_local_pairing_matching_construction`）。 -/
noncomputable def localPairingTaggedMatching (P : Finset (Edge L))
    (κ : Vertex L → Fin 4 → Fin 4) (hκ : κ ∈ vertexLocalPairingChoices P) :
    PerfectMatching (OrientedEdge L) × Finset (OrientedEdge L × OrientedEdge L) :=
  let D := localPairingMatching P (halfEdgePairing κ)
    (halfEdgePairing_selected P κ hκ) (fun h _ => halfEdgePairing_involutive P κ hκ h)
    (halfEdgePairing_ne P κ hκ)
  (D, localPairingMatchingShortPairs P D)

/-- 補辺が `P` に等しく、項が零でない標識付き完全マッチング全体。 -/
noncomputable def nonzeroTaggedMatchings (z : Qbar) (s : SpinStructure) (P : Finset (Edge L)) :
    Finset (PerfectMatching (OrientedEdge L) × Finset (OrientedEdge L × OrientedEdge L)) := by
  classical
  exact (Finset.univ ×ˢ Finset.univ).filter fun x =>
    x.2 ⊆ matchingOrientedPairs x.1 ∧
      matchingSignPolynomial x.1 *
        ((-1 : Polynomial Qbar) ^ x.2.card *
          (∏ p ∈ matchingOrientedPairs x.1 \ x.2, gaugedLongContribution z s p) *
          (∏ p ∈ x.2, gaugedShortContribution z s p)) ≠ 0 ∧
      taggedComplementEdges x.1 x.2 = P

/-- 対合族から作った項は非零で、補辺は `P` である。 -/
theorem localPairingTaggedMatching_mem (z : Qbar) (hz : z ^ (4 : ℕ) = -1) (s : SpinStructure)
    (P : Finset (Edge L)) (κ : Vertex L → Fin 4 → Fin 4)
    (hκ : κ ∈ vertexLocalPairingChoices P) :
    localPairingTaggedMatching P κ hκ ∈ nonzeroTaggedMatchings z s P := by
  classical
  have hsource : ∀ h, h.1 ∈ P →
      orientedSource (halfEdgePairing κ h) = orientedSource h :=
    fun h _ => halfEdgePairing_source κ h
  unfold nonzeroTaggedMatchings
  refine Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨Finset.mem_univ _, Finset.mem_univ _⟩,
    ?_, ?_, ?_⟩
  · -- `claim_local_pairing_matching_label_support`: 短い標識 `T_P` は作ったマッチングの昇順対である
    exact (localPairingMatching_label_support P (halfEdgePairing κ) _ _ _ hsource).1
  · -- `claim_local_pairing_matching_term_nonzero`
    exact localPairingMatching_term_nonzero z hz s P (halfEdgePairing κ) _ _ _ hsource
  · -- `claim_local_pairing_matching_complement_recovery`
    exact localPairingMatching_complement_edges P (halfEdgePairing κ) _ _ _ hsource

/-- 作った項の上で、選んだ半辺の相手は対合族が指す半辺である
    （`claim_local_pairing_matching_local_mate_recovery`）。 -/
theorem localPairingTaggedMatching_mate (P : Finset (Edge L)) (κ : Vertex L → Fin 4 → Fin 4)
    (hκ : κ ∈ vertexLocalPairingChoices P) (v : Vertex L) (i : Fin 4)
    (hi : i ∈ selectedPortNumbers P v) :
    perfectMatchingMate (localPairingTaggedMatching P κ hκ).1 (portEquiv.symm (v, i)) =
      portEquiv.symm (v, κ v i) := by
  have hh : (portEquiv.symm (v, i)).1 ∈ P := (mem_selectedPortNumbers_iff P v i).mp hi
  change perfectMatchingMate (localPairingMatching P (halfEdgePairing κ)
    (halfEdgePairing_selected P κ hκ) (fun h _ => halfEdgePairing_involutive P κ hκ h)
    (halfEdgePairing_ne P κ hκ)) _ = _
  rw [localPairingMatching_recovers_local_mate P (halfEdgePairing κ) _ _ _ _ hh]
  unfold halfEdgePairing
  rw [Equiv.apply_symm_apply]

/-- 異なる対合族からは異なる項ができる: 対合族は、作った項の選んだ半辺の相手から読み戻せる。 -/
theorem localPairingTaggedMatching_injective (P : Finset (Edge L))
    (κ₁ κ₂ : Vertex L → Fin 4 → Fin 4)
    (hκ₁ : κ₁ ∈ vertexLocalPairingChoices P) (hκ₂ : κ₂ ∈ vertexLocalPairingChoices P)
    (heq : localPairingTaggedMatching P κ₁ hκ₁ = localPairingTaggedMatching P κ₂ hκ₂) :
    κ₁ = κ₂ := by
  classical
  funext v i
  by_cases hi : i ∈ selectedPortNumbers P v
  · have h₁ := localPairingTaggedMatching_mate P κ₁ hκ₁ v i hi
    have h₂ := localPairingTaggedMatching_mate P κ₂ hκ₂ v i hi
    rw [heq, h₂] at h₁
    exact (Prod.mk.inj (portEquiv.symm.injective h₁)).2.symm
  · have hv₁ := (Finset.mem_filter.mp ((vertexLocalPairingChoices_mem_iff P κ₁).mp hκ₁ v)).2
    have hv₂ := (Finset.mem_filter.mp ((vertexLocalPairingChoices_mem_iff P κ₂).mp hκ₂ v)).2
    rw [hv₁.1 i hi, hv₂.1 i hi]

omit [NeZero L] in
/-- 非零項で補辺に乗る半辺は短い標識の対に属し、その相手は対のもう一方である
    （`claim_tagged_matching_local_pairs`）。 -/
theorem nonzeroTaggedMatching_mate_short (z : Qbar) (s : SpinStructure)
    (D : PerfectMatching (OrientedEdge L)) (t : Finset (OrientedEdge L × OrientedEdge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (h : OrientedEdge L) (hh : h.1 ∈ taggedComplementEdges D t) :
    (perfectMatchingMate D h).1 ∈ taggedComplementEdges D t ∧
      orientedSource (perfectMatchingMate D h) = orientedSource h := by
  classical
  obtain ⟨hLong, hShort⟩ := taggedMatching_nonzero_term_support z s D t hterm
  obtain ⟨p, ⟨hp, _, hhp⟩, _⟩ :=
    (taggedMatching_local_pair_unique z s D t ht hterm (orientedSource h) h).mp ⟨hh, rfl⟩
  have hpD := Finset.mem_filter.mp (ht hp)
  -- claim_perfect_matching_enumeration_complete: E_D の昇順対の端点は完全列挙をなすので、h を含む E_D の元は
  -- ただ一つで、それは二元集合が {h, m_D(h)} の昇順対 asc(h, m_D(h)) である（`ascendingMatePair_spec`）。
  -- 従って h を含む短い標識の対 p は asc(h, m_D(h)) に等しく、二元集合は {h, m_D(h)} である。
  obtain ⟨hqmem, hqset⟩ := ascendingMatePair_spec D h
  have hhq : h ∈ [(ascendingPair (h, perfectMatchingMate D h)).1,
      (ascendingPair (h, perfectMatchingMate D h)).2] := by
    unfold ascendingPair
    split_ifs <;> simp
  have hpset : ({p.1, p.2} : Set (OrientedEdge L)) = {h, perfectMatchingMate D h} := by
    rw [matchingOrientedPairs_disjoint D (ht hp) hqmem (x := h)
      (by rcases hhp with rfl | rfl <;> simp) hhq]
    exact hqset
  rcases hhp with rfl | rfl
  · -- h = p.1 なので、相手 m_D(p.1) は p のもう一方 p.2 である。
    have hmate₁ : perfectMatchingMate D p.1 = p.2 := by
      have h₂ : p.2 ∈ ({p.1, perfectMatchingMate D p.1} : Set (OrientedEdge L)) := by
        rw [← hpset]; simp
      rcases h₂ with h₂ | h₂
      · exact (hpD.2.1.ne' h₂).elim
      · exact h₂.symm
    rw [hmate₁]
    exact ⟨(complement_iff_short_endpoint D t ht hLong p.2).mpr ⟨p, hp, Or.inr rfl⟩,
      (hShort p hp).1⟩
  · -- h = p.2 なので、相手 m_D(p.2) は p のもう一方 p.1 である。
    have hmate₂ : perfectMatchingMate D p.2 = p.1 := by
      have h₁ : p.1 ∈ ({p.2, perfectMatchingMate D p.2} : Set (OrientedEdge L)) := by
        rw [← hpset]; simp
      rcases h₁ with h₁ | h₁
      · exact (hpD.2.1.ne h₁).elim
      · exact h₁.symm
    rw [hmate₂]
    exact ⟨(complement_iff_short_endpoint D t ht hLong p.1).mpr ⟨p, hp, Or.inl rfl⟩,
      (hShort p hp).1.symm⟩

/-- 非零項の短い対が与える頂点ごとの対合: 選んだ方向番号 `i` を、その半辺の相手の方向番号へ送る。 -/
noncomputable def matchingLocalPairing (P : Finset (Edge L)) (D : PerfectMatching (OrientedEdge L))
    (v : Vertex L) (i : Fin 4) : Fin 4 := by
  classical
  exact if i ∈ selectedPortNumbers P v then
    (portEquiv (perfectMatchingMate D (portEquiv.symm (v, i)))).2 else i

/-- 非零項 `x` の選んだ半辺の相手が対合族 `κ` の指す半辺に一致すれば、`κ` から作った項は `x` に等しい
    （`claim_tagged_matching_label_recovery`: マッチングと短い標識の両方を回復する）。 -/
theorem localPairingTaggedMatching_eq_of_mate (z : Qbar) (s : SpinStructure) (P : Finset (Edge L))
    (x : PerfectMatching (OrientedEdge L) × Finset (OrientedEdge L × OrientedEdge L))
    (hx : x ∈ nonzeroTaggedMatchings z s P)
    (κ : Vertex L → Fin 4 → Fin 4) (hκ : κ ∈ vertexLocalPairingChoices P)
    (hmate : ∀ v i, i ∈ selectedPortNumbers P v →
      perfectMatchingMate x.1 (portEquiv.symm (v, i)) = portEquiv.symm (v, κ v i)) :
    localPairingTaggedMatching P κ hκ = x := by
  classical
  obtain ⟨D, t⟩ := x
  unfold nonzeroTaggedMatchings at hx
  obtain ⟨_, ht, hterm, hP⟩ := Finset.mem_filter.mp hx
  dsimp only at ht hterm hP hmate
  have hpair : ∀ h, h.1 ∈ taggedComplementEdges D t →
      halfEdgePairing κ h = perfectMatchingMate D h := by
    intro h hh
    have hi := (base_mem_iff_port_selected P h).mp (hP ▸ hh)
    unfold halfEdgePairing
    rw [← hmate _ _ hi, Prod.mk.eta, Equiv.symm_apply_apply]
  subst hP
  obtain ⟨hD, hT⟩ := taggedMatching_recovers_matching_and_labels z s D t ht hterm _
    (halfEdgePairing_selected _ _ hκ) (fun h _ => halfEdgePairing_involutive _ _ hκ h)
    (halfEdgePairing_ne _ _ hκ) hpair
  have hD' : (localPairingTaggedMatching _ κ hκ).1 = D := hD
  apply Prod.ext hD'
  change localPairingMatchingShortPairs _ (localPairingTaggedMatching _ κ hκ).1 = t
  exact hT

/-- 非零項の短い対は局所対合族を与え、その対合族から作った項は元の項に戻る
    （`claim_tagged_matching_local_pairs`・`claim_tagged_matching_label_recovery`）。 -/
theorem nonzeroTaggedMatching_localPairing (z : Qbar) (s : SpinStructure) (P : Finset (Edge L))
    (x : PerfectMatching (OrientedEdge L) × Finset (OrientedEdge L × OrientedEdge L))
    (hx : x ∈ nonzeroTaggedMatchings z s P) :
    ∃ hκ : matchingLocalPairing P x.1 ∈ vertexLocalPairingChoices P,
      localPairingTaggedMatching P (matchingLocalPairing P x.1) hκ = x := by
  classical
  obtain ⟨D, t⟩ := x
  unfold nonzeroTaggedMatchings at hx
  obtain ⟨_, ht, hterm, hP⟩ := Finset.mem_filter.mp hx
  dsimp only at ht hterm hP
  subst hP
  set P := taggedComplementEdges D t with hPdef
  -- 選んだ方向番号では、対合族が指す半辺はマッチングの相手である
  have hkey : ∀ v i, i ∈ selectedPortNumbers P v →
      portEquiv.symm (v, matchingLocalPairing P D v i) =
        perfectMatchingMate D (portEquiv.symm (v, i)) := by
    intro v i hi
    have hh : (portEquiv.symm (v, i)).1 ∈ P := (mem_selectedPortNumbers_iff P v i).mp hi
    obtain ⟨_, hsrc⟩ := nonzeroTaggedMatching_mate_short z s D t ht hterm _ hh
    rw [Equiv.symm_apply_eq]
    symm
    apply Prod.ext
    · rw [portEquiv_apply, hsrc]
      have h₀ := congrArg Prod.fst (Equiv.apply_symm_apply portEquiv (v, i))
      rw [portEquiv_apply] at h₀
      exact h₀
    · simp only [matchingLocalPairing, if_pos hi]
  have hsel : ∀ v i, i ∈ selectedPortNumbers P v →
      matchingLocalPairing P D v i ∈ selectedPortNumbers P v := by
    intro v i hi
    have hh : (portEquiv.symm (v, i)).1 ∈ P := (mem_selectedPortNumbers_iff P v i).mp hi
    rw [mem_selectedPortNumbers_iff, hkey v i hi]
    exact (nonzeroTaggedMatching_mate_short z s D t ht hterm _ hh).1
  have hκ : matchingLocalPairing P D ∈ vertexLocalPairingChoices P := by
    apply (vertexLocalPairingChoices_mem_iff P _).mpr
    intro v
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_, ?_, ?_⟩
    · intro i hi
      simp only [matchingLocalPairing, if_neg hi]
    · intro i hi
      refine ⟨hsel v i hi, ?_⟩
      intro heq
      apply perfectMatchingMate_ne D (portEquiv.symm (v, i))
      rw [← hkey v i hi, heq]
    · intro i
      by_cases hi : i ∈ selectedPortNumbers P v
      · have hback : portEquiv.symm (v, matchingLocalPairing P D v
            (matchingLocalPairing P D v i)) = portEquiv.symm (v, i) := by
          rw [hkey v _ (hsel v i hi), hkey v i hi, perfectMatchingMate_involutive]
        exact (Prod.mk.inj (portEquiv.symm.injective hback)).2
      · simp only [matchingLocalPairing, if_neg hi]
  exact ⟨hκ, localPairingTaggedMatching_eq_of_mate z s P (D, t) hx _ hκ
    (fun v i hi => (hkey v i hi).symm)⟩

/-- 一対一対応による有限和の再添字付け: 補辺が `P` の非零の標識付き完全マッチングにわたる和は、
    局所対合族 `𝒞(P)` にわたる和に等しい。 -/
theorem nonzeroTaggedMatchings_sum_eq_localPairing_sum {M : Type*} [AddCommMonoid M]
    (z : Qbar) (hz : z ^ (4 : ℕ) = -1) (s : SpinStructure) (P : Finset (Edge L))
    (g : PerfectMatching (OrientedEdge L) × Finset (OrientedEdge L × OrientedEdge L) → M)
    (f : (Vertex L → Fin 4 → Fin 4) → M)
    (hgf : ∀ κ hκ, g (localPairingTaggedMatching P κ hκ) = f κ) :
    ∑ x ∈ nonzeroTaggedMatchings z s P, g x = ∑ κ ∈ vertexLocalPairingChoices P, f κ := by
  symm
  apply Finset.sum_bij (fun κ hκ => localPairingTaggedMatching P κ hκ)
  · intro κ hκ
    exact localPairingTaggedMatching_mem z hz s P κ hκ
  · intro κ₁ hκ₁ κ₂ hκ₂ heq
    exact localPairingTaggedMatching_injective P κ₁ κ₂ hκ₁ hκ₂ heq
  · intro x hx
    obtain ⟨hκ, hback⟩ := nonzeroTaggedMatching_localPairing z s P x hx
    exact ⟨_, hκ, hback⟩
  · intro κ hκ
    exact (hgf κ hκ).symm

end Ising2DLambda.KacWard
