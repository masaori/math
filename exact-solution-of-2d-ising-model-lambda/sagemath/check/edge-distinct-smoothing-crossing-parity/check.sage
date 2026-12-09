"""辺が相異なる閉歩道の一回の平滑化と交差形式を有限トーラスで検算する。"""

# 観測の出力と assertion。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
load("sagemath/check/edge-distinct-smoothing-crossing-parity/construction.sage")

# 構成側でも回している文をここでもう一度回すので、累算器を初期化し直す。
checked = 0
for L in (1, 2, 3):
    oriented = edges(L)
    frontier = [(e,) for e in oriented]
    for _ in range(min(8, 2*L*L)):
        next_frontier = []
        for walk in frontier:
            if successor(L, walk[-1], walk[0]):
                for k in range(len(walk)):
                    for l in range(k+1, len(walk)):
                        if not (ends(L, walk[k])[1] == ends(L, walk[l])[1]
                                and straight(walk[k], walk[(k+1) % len(walk)])
                                and straight(walk[l], walk[(l+1) % len(walk)])
                                and axis(walk[k]) != axis(walk[l])):
                            continue
                        A = walk[k+1:l+1]
                        B = walk[l+1:] + walk[:k+1]
                        assert successor(L, A[-1], A[0]) and successor(L, B[-1], B[0])
                        assert crossings(L, walk) == crossings(L, A) + crossings(L, B) + crossings(L, A, B) + 1
                        assert crossings(L, A, B) % 2 == intersection(L, A, B)
                        checked += 1
            if len(walk) < min(8, 2*L*L):
                for e in oriented:
                    if e[:3] not in {f[:3] for f in walk} and successor(L, walk[-1], e):
                        next_frontier.append(walk + (e,))
        frontier = next_frontier

assert checked > 0

print(f'PASS: {checked} distinct-edge smoothing cases')
