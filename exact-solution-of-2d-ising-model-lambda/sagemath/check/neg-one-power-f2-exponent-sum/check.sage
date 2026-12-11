# 対象ラベル: claim_neg_one_power_f2_exponent_sum
# F_2 の全ての元の組 (x, y) について、零か一として読んだ指数で (-1)^{[x+y]} = (-1)^{[x]} (-1)^{[y]} を
# 代数的数の体（ここでは有理数体に含まれる値）で照合し、証明の商 q が {0,1} に入ることも確かめる。
F2 = GF(2)
cases = 0
for x in F2:
    for y in F2:
        rx, ry, rxy = ZZ(x), ZZ(y), ZZ(x + y)
        assert rx in (0, 1) and ry in (0, 1) and rxy in (0, 1)
        assert rxy == (rx + ry) % 2
        q = (rx + ry - rxy) // 2
        assert q in (0, 1) and rx + ry == rxy + 2*q
        assert QQbar(-1)**rxy == QQbar(-1)**rx * QQbar(-1)**ry
        cases += 1
assert cases == 4
print('RESULT: PASS neg one power f2 exponent sum (4 cases)')
