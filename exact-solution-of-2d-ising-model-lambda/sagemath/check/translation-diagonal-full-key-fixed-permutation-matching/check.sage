"""一辺三の全辺鍵で、対角固定置換だけの位相反転候補グラフを検査する。

対象: 参照用ノート「不採用経路: 選択集合への偶部分グラフの対称差作用」,
      claim_selection_sum_character_evaluation。

全辺鍵 (D,E)=(空集合,E_3) の対角固定置換について、偶部分グラフ H に沿う
頂点組み替えで互いに移る二置換を候補辺で結ぶ。H の巻き付き文字は非自明、
四つのスピン構造の位相寄与は全て反転するものに限る。固定置換だけからなる
有限二部グラフを作り、完全マッチングの有無を判定する。

二置換の動く向き付き辺集合の差から H は一意に決まる。H 外から H 外への
遷移が保たれていれば、残る遷移は各頂点で自由な到着と出発を結ぶ全単射であり、
既に非後退置換である候補置換そのものが頂点組み替えの一候補になる。
計算は有限集合・有限写像と Q(zeta8) の等号だけで行う。
"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/check/translation-diagonal-full-key-fixed-permutation-matching/construction.sage")

assert all(phase_vector(side, phi)[0] in (K8(1), K8(-1)) for phi in by_key.values())

assert len(positive) == len(negative)

# 構成側でも回している文をここでもう一度回すので、累算器を初期化し直す。
directed_candidates = 0
witness = {}
for source_key, source in by_key.items():
    for target_key, target in by_key.items():
        if source_key == target_key:
            continue
        subset = rewiring_witness(side, source, target)
        if subset is None:
            continue
        if phase_vector(side, target) != tuple(-value for value in phase_vector(side, source)):
            continue
        directed_candidates += 1
        assert (source_key in positive) != (target_key in positive)
        if source_key in positive:
            left, right = source_key, target_key
        else:
            left, right = target_key, source_key
        adjacency[left].add(right)
        witness.setdefault((left, right), (source_key, subset))

assert hall_right == set().union(*(adjacency[left] for left in hall_left))

for left, right in matching:
    source_key, subset = witness[(left, right)]
    target_key = right if source_key == left else left
    assert rewiring_witness(side, by_key[source_key], by_key[target_key]) == subset
    assert phase_vector(side, by_key[right]) == tuple(
        -value for value in phase_vector(side, by_key[left])
    )

assert len(keys) == 80

assert (len(positive), len(negative)) == (40, 40)

assert directed_candidates == 416

assert undirected_candidates == 368

assert (isolated_positive, isolated_negative) == (0, 0)

assert len(matching) == 16

assert len(matched_vertices) == 32

assert (len(hall_left), len(hall_right)) == (32, 8)

print(f"L={side}: fixed vertices {len(keys)} "
      f"(positive {len(positive)}, negative {len(negative)})")

print(f"directed candidates {directed_candidates}, "
      f"undirected candidates {undirected_candidates}")

print(f"isolated vertices by side: {isolated_positive}, {isolated_negative}")

print(f"maximum matching pairs {len(matching)}, covered vertices {len(matched_vertices)}")

print(f"Hall obstruction: |S|={len(hall_left)}, |N(S)|={len(hall_right)}")

print("PASS: translation-diagonal-full-key-fixed-permutation-matching")
