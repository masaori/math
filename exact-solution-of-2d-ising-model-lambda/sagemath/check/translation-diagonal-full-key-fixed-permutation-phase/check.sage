"""奇数辺長の全辺鍵で、対角固定置換の位相対消滅の必要条件を検査する。

対象: 参照用ノート「不採用経路: 選択集合への偶部分グラフの対称差作用」,
      claim_selection_sum_character_evaluation。

一辺 L の対角平行移動 (1,1)（位数 L）で固定され選択文字が非自明なファイバー鍵は、
奇数辺長では全辺鍵 (D,E)=(空集合, E_L) だけだった
（translation-diagonal-fixed-nontrivial-character）。この鍵のファイバー上に
対角部分群と可換な符号反転完全マッチングが存在するための必要条件を検査する。

群の元 g が置換 u を固定し、不変なマッチング M が対 {u,v} を含むなら、
{g u, g v} = {u, g v} も M に属し、u の属する対は一つなので g v = v である。
従って固定置換は固定置換同士で対にされる。候補辺は四つのスピン構造すべてで
位相寄与を反転するから、固定置換の位相ベクトル（四つのスピン構造の位相寄与の組）の
多重集合は符号反転で不変でなければならない。これは必要条件であり、
固定置換同士を結ぶ候補辺が実在するかは別途の検査である。

全辺鍵のファイバーは「各基底辺の向きを一つ選ぶ割当で全頂点の入次数と出次数が
2 になるもの（氷型配向）」と「各頂点での入辺 2 本から出辺 2 本への全単射」の組と
一対一に対応する。動く辺の逆向き辺は動かないので、非後退条件は自動で満たされる。
対角固定置換は、配向が対角辺軌道上で一定で、対応が頂点軌道の代表から対角平行移動で
運ばれるものに限る。一辺二では全辺鍵のファイバー 288 個を直接列挙して固定置換を
両側から数え、構成法そのものを検証する。
計算は有限集合・有限写像と Q(zeta8) の等号だけで行う。浮動小数点は使わない。
"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/check/translation-diagonal-full-key-fixed-permutation-phase/construction.sage")

assert len(side2_fiber) == 288

assert ice_orientation_count(2) == 18

assert as_sets(side2_direct_fixed) == as_sets(side2_constructed)

print(f"L=2: full-key fiber {len(side2_fiber)}, "
      f"diagonal-fixed permutations {len(side2_constructed)} "
      f"(invariant ice orientations {side2_invariant_ice})")

assert (side2_invariant_ice, len(side2_constructed)) == (6, 24)

print(f"L=3: ice orientations {side3_ice}, full-key fiber size {side3_fiber_size}")

assert side3_ice == 148

assert side3_fiber_size == 75776

for side in (3, 5, 7):
    invariant_ice, fixed_permutations = invariant_fixed_permutations(side)
    vectors = [phase_vector(side, phi) for phi in fixed_permutations]
    counts = {}
    for vector in vectors:
        counts[vector] = counts.get(vector, 0) + 1
    negated = {tuple(-component for component in vector): count
               for vector, count in counts.items()}
    negation_invariant = counts == negated
    phase_sums = tuple(
        sum((vector[index] for vector in vectors), K8(0))
        for index in range(4)
    )
    print(f"L={side}: invariant ice orientations {invariant_ice}, "
          f"diagonal-fixed permutations {len(fixed_permutations)}, "
          f"negation-invariant multiset {negation_invariant}, "
          f"phase sums {phase_sums}")
    assert invariant_ice == expected[side]["invariant_ice"]
    assert len(fixed_permutations) == expected[side]["fixed_count"]
    assert negation_invariant == expected[side]["negation_invariant"]
    assert phase_sums == tuple(
        K8(entry) for entry in expected[side]["phase_sums"]
    )

print("PASS: translation-diagonal-full-key-fixed-permutation-phase")
