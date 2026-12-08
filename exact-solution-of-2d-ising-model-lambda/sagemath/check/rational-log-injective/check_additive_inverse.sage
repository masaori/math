# 対象ラベル: claim_rational_log_injective
# A=v_p(a'), B=v_p(b'), C=v_p(b) は整数である。
R = PolynomialRing(ZZ, names=('A', 'B', 'C'))
A, B, C = R.gens()
assert (A + C) + ((-B) + B) == (A + C) + 0
print("PASS: additive_inverse")
