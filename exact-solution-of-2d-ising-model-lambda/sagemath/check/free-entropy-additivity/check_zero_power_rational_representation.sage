# 対象ラベル: claim_log_power
# 零乗の場合の w_p(1) = w_p(1/1)。
# 全ての量は QQ または ZZ に属する。

for p in prime_range(2, 31):
    one = QQ(1)
    quotient = QQ(1) / QQ(1)
    assert one == quotient
    left = dict(factor(one)).get(ZZ(p), ZZ(0))
    middle = dict(factor(quotient)).get(ZZ(p), ZZ(0))
    assert left == middle

print('RESULT: PASS')
