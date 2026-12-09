"""一辺三の全辺鍵で、Hall 障害を担う対角固定置換の局所形を分類する。

対象: 参照用ノート「不採用経路: 選択集合への偶部分グラフの対称差作用」,
      claim_selection_sum_character_evaluation。

前段（translation-diagonal-full-key-fixed-permutation-matching）で、対角固定置換
80 個の候補二部グラフに完全マッチングが無く、|S|=32, |N(S)|=8 の Hall 障害が
あることを固定した。ここでは障害の由来を特定するため、固定置換を
「不変氷型配向（動く辺集合）」と「位相ベクトル」で分類し、候補辺が使う
偶部分グラフ H を対角不変な辺軌道和の全列挙と突き合わせる。

さらに、位相ベクトルが二値（v0 と -v0）に退化していることを確かめ、
正側と負側の任意の全単射が位相反転対を与えること（固定点上ではどの全単射も
対角平行移動と自明に可換である）を、実際に一つ構成して検証する。

計算は有限集合・有限写像と Q(zeta8) の等号だけで行う。浮動小数点は使わない。
"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/check/translation-diagonal-full-key-hall-structure/construction.sage")

assert len(orientations) == 10

assert all(len(keys_on) == 8 for keys_on in per_orientation.values())

print(f"orientation sign splits (positive, negative): {split_distribution}")

assert split_distribution == {(4, 4): 10}

print(f"available diagonal-invariant odd-winding even H: {len(available_h)}")

assert len(available_h) == 8

assert all(len(subset) == 9 for subset in available_h)

# 構成側でも回している文をここでもう一度回すので、累算器を初期化し直す。
used_h = {}
for (left, right), (source_key, subset) in witness.items():
    shifted = frozenset(
        diagonal_translate_base(side, base, 1) for base in subset
    )
    assert shifted == subset
    assert subset in set(available_h)
    used_h[subset] = used_h.get(subset, 0) + 1

print(f"H actually used by candidate edges: "
      f"{sorted((len(subset), count) for subset, count in used_h.items())}")

assert set(used_h) == set(available_h)

assert used_h_counts == {44: 6, 52: 2}

print(f"orientation-level candidate pairs: {len(orientation_pair_counts)}")

print(f"orientation-level degrees: {sorted(orientation_degrees.values())}")

assert len(orientation_pair_counts) == 16

assert sorted(orientation_degrees.values()) == [2] * 8 + [8, 8]

assert len(hub_orientations) == 2

print(f"orientations touched by S: {len(hall_orientations)}, "
      f"by N(S): {len(neighbor_orientations)}, "
      f"by matched vertices: {len(matched_orientations)}")

assert len(hall_orientations) == 8

assert hall_orientations == set(orientations) - hub_orientations

assert neighbor_orientations == hub_orientations

assert len(matched_orientations) == 5

print(f"S per orientation: {sorted(hall_left_per_orientation.values())}")

assert sorted(hall_left_per_orientation.values()) == [4] * 8

print(f"N(S) per orientation: {sorted(hall_right_per_orientation.values())}")

assert sorted(hall_right_per_orientation.values()) == [4, 4]

print(f"distinct phase vectors: {len(vector_counts)}, "
      f"counts: {sorted(vector_counts.values())}")

print(f"phase vectors in S: {len(hall_left_vectors)} "
      f"({sorted(hall_left_vectors.values())}), "
      f"in N(S): {len(hall_right_vectors)} "
      f"({sorted(hall_right_vectors.values())})")

assert sorted(vector_counts.values()) == [40, 40]

assert sorted(hall_left_vectors.values()) == [32]

assert sorted(hall_right_vectors.values()) == [8]

assert len(positive_vectors) == 1

assert len(negative_vectors) == 1

assert next(iter(negative_vectors)) == tuple(
    -component for component in base_vector
)

print(f"two-valued phase vector: v0 = {base_vector}")

assert len(direct_pairs) == 40

for left, right in direct_pairs:
    assert phase_vector(side, by_key[right]) == tuple(
        -component for component in phase_vector(side, by_key[left])
    )

print(f"direct phase-reversing bijection on fixed points: {len(direct_pairs)} pairs")

print(f"positive degree distribution: {sorted(positive_degrees.items())}")

print(f"negative degree distribution: {sorted(negative_degrees.items())}")

assert sorted(positive_degrees.items()) == [(4, 12), (6, 12), (8, 8), (14, 2), (26, 6)]

assert sorted(negative_degrees.items()) == [(4, 12), (6, 12), (8, 8), (14, 2), (26, 6)]

print("PASS: translation-diagonal-full-key-hall-structure")
