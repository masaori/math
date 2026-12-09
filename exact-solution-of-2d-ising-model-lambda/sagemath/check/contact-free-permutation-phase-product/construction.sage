"""接触の無い非後退置換の位相積が、軌道ごとの巻き付き二次符号の積に一致することを
厳密検査する。

対象: 参照用ノート「不採用経路: 置換の接触対の個数」と参照用ノート「不採用経路: 接触の無い置換の位相積」。

一辺 L=2 のトーラスで、非後退置換を全列挙し、置換の接触対の個数
  N_ct(φ) = |{ {e,f} ⊆ M(φ) : e ≠ f, tgt(e) = tgt(f) }|
が零のものについて、四つのスピン構造 (a,b) ごとに
  Π_C ( - Π_{e∈C} M^{a,b}_{e,φ(e)} ) = Π_C χ_{a,b}(h(γ^φ_C), v(γ^φ_C))
を Q(ζ8) で比較する。併せて証明の中間段（各軌道列の通過の頂点が相異なること
= n_ct(γ^φ_C) = 0）と、基点を一つ回した選択でも右辺が変わらないことを確かめる。
浮動小数点は使わない。
"""

load("sagemath/archive/kac-ward-nonbacktracking-sum/construction.sage")


def permutation_contact_pair_count(phi):
    """def_permutation_contact_pair_count。M(φ) の二元部分集合で終点が一致する個数。"""
    moved = [edge for edge in oriented if phi[edge] != edge]
    count = 0
    for i in range(len(moved)):
        for j in range(i + 1, len(moved)):
            if endpoints(L, moved[i])[1] == endpoints(L, moved[j])[1]:
                count += 1
    return count


def quadratic_sign(a, b, h_parity, v_parity):
    """def_torus_quadratic_sign。χ_{a,b}(h,v) = (-1)^{hv+(1-a)h+(1-b)v}。"""
    exponent = h_parity * v_parity + (1 - a) * h_parity + (1 - b) * v_parity
    return K8(ZZ(-1) ** exponent)


def walk_parities(walk):
    """軌道列の二つの切断線偶奇 (h, v)。def_edge_sequence_seam_parities。"""
    h_parity = sum(seam_parities(L, edge)[0] for edge in walk) % 2
    v_parity = sum(seam_parities(L, edge)[1] for edge in walk) % 2
    return h_parity, v_parity


contact_free = 0
checked = 0
