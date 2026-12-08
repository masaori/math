# 対象ラベル: claim_odd_degree_weighted_square_sum_avoids_minus_one
# 積の係数を添字の和が 2m の畳み込みへ展開する等号を QQ[t] で検算する。
import os
import sys
load(os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), '_coefficient_cases.sage'))

for c, g in cases:
    for m in range(1, 5):
        left = ac(R(1), 2*m) + sum((ac(R(c[i]) * g[i] * g[i], 2*m) for i in range(len(c))), QQ(0))
        right = ac(R(1), 2*m) + sum((
            sum((ac(R(c[i]), r) * ac(g[i] * g[i], 2*m-r) for r in range(2*m+1)), QQ(0))
            for i in range(len(c))
        ), QQ(0))
        assert left == right, (c, g, m)
print('RESULT: PASS')
