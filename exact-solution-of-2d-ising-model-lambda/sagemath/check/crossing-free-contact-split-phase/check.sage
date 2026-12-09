"""横断のない閉歩道の接触点分割における自己横断と回転位相を検算する。"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/check/crossing-free-contact-split-phase/construction.sage")

assert actual_local_cases == expected_local_cases

# 構成側でも回している文をここでもう一度回すので、累算器を初期化し直す。
checked = 0
for walk in edge_simple_walks:
    if crossing_count(walk) != 0:
        continue
    for k in range(len(walk)):
        for l in range(k+1, len(walk)):
            if tgt(walk[k]) != tgt(walk[l]):
                continue
            first = walk[k+1:l+1]
            second = walk[l+1:] + walk[:k+1]
            assert crossing_count(first) == crossing_count(second) == 0
            shift = total_turning(first) + total_turning(second) - total_turning(walk)
            mixed = mixed_crossing_count(first, second)
            assert mixed in (0, 1)
            assert mixed % 2 == intersection(first, second)
            assert shift in (-4, 0, 4)
            assert (shift // 4 - (1 + mixed)) % 2 == 0
            assert zeta**total_turning(walk) == (-1)**(1 + intersection(first, second)) * zeta**(total_turning(first) + total_turning(second))
            checked += 1

assert checked > 0

print("PASS: crossing-free contact splits", checked)
