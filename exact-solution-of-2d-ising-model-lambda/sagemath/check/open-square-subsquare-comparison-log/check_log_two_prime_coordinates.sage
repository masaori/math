# 対象ラベル: claim_open_square_subsquare_comparison_log_le_one
# 帰属: p と v_p(2) は自然数、値は整数。浮動小数点を使わない。

for p in prime_range(2, 50):
    exponent = ZZ(2).valuation(p)
    piecewise_value = ZZ(1) if p == 2 else ZZ(0)
    assert exponent == piecewise_value

print("RESULT: PASS; 素数 15 個について指数の場合分けを厳密に確認")
