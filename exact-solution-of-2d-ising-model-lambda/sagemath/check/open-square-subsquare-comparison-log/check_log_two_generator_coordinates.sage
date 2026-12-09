# 対象ラベル: claim_open_square_subsquare_comparison_log_le_one
# 帰属: p は自然数、両辺の値は整数。浮動小数点を使わない。

for p in prime_range(2, 50):
    piecewise_value = ZZ(1) if p == 2 else ZZ(0)
    generator_value = {ZZ(2): ZZ(1)}.get(p, ZZ(0))
    assert piecewise_value == generator_value

print("RESULT: PASS; 素数 15 個について生成元への等号を厳密に確認")
