"""共変な全候補集合の切断・接合位置（局在頂点数）による選択規則の候補を検査する。

対象: 参照用ノート「不採用経路: 選択集合への偶部分グラフの対称差作用」,
      claim_selection_sum_character_evaluation。

一辺 L=2 の単一の偶部分グラフでは覆えない 16 ファイバーの、全ての位相反転候補を
保持した共変な候補辺集合について、次を数える。
(1) 各候補辺の逆向き辺（終点を始点、始点を終点とする候補辺）が集合に含まれるか、
    含まれるときの局在頂点数・軌道変化の対応。
(2) 各候補元の候補のうち一頂点変更（局在頂点数 1）の本数の分布。
(3) 一頂点変更の候補がちょうど一本の候補元だけにその候補を選ばせる規則が、
    候補辺の両端で一致する（選んだ先も一意で、選び返す）か。
局在頂点数と軌道変化は平行移動で不変なので、この規則は候補が一意に定まる限り
平行移動と可換である。計算は有限集合・有限写像と Q(zeta_8) の等号だけで行う。
"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/check/even-subgraph-orbit-locality-selection/construction.sage")

assert len(edge_info) == 6400

assert locality_distribution == {1: 2816, 2: 3584}

assert kind_distribution == {"split": 5376, "merge": 1024}

assert len(candidates_by_source) == 2624

print(f"distinct candidate edges: {len(edge_info)}")

print(f"edges whose reverse edge is present: {reverse_present_count}")

print(f"(locality, kind, reverse locality, reverse kind) distribution: "
      f"{sorted(reverse_pair_distribution.items())}")

print(f"one-vertex candidate count distribution over sources: "
      f"{sorted(one_vertex_count_distribution.items())}")

print(f"sources with a unique one-vertex candidate: {len(unique_one_vertex_selection)}")

print(f"mutual unique one-vertex selections: {mutual_selection_count}")

print(f"selected target is not a source: {target_not_a_source_count}")

print(f"selected target lacks a unique one-vertex candidate: "
      f"{target_without_unique_selection_count}")

print(f"selected target selects a different permutation: {target_selects_other_count}")

assert reverse_present_count == 0

assert reverse_pair_distribution == {}

assert one_vertex_count_distribution == {0: 576, 1: 1280, 2: 768}

assert len(unique_one_vertex_selection) == 1280

assert mutual_selection_count == 0

assert target_not_a_source_count == 640

assert target_without_unique_selection_count == 0

assert target_selects_other_count == 640

print("PASS: even-subgraph-orbit-locality-selection")
