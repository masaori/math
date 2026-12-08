# 対象ラベル: claim_log_power
# 零乗の場合の w_p(1/1) = v_p(1) - v_p(1)。
# 左辺は QQ、右辺は ZZ の指数として厳密に計算する。

for p in prime_range(2, 31):
    quotient = QQ(1) / QQ(1)
    left = dict(factor(quotient)).get(ZZ(p), ZZ(0))
    right = ZZ(1).valuation(p) - ZZ(1).valuation(p)
    assert left == right

print('RESULT: PASS')
