# 対象ラベル: claim_rational_log_injective
# A=v_p(a'), B=v_p(b'), C=v_p(b) は整数である。
R = PolynomialRing(ZZ, names=('A', 'B', 'C'))
A, B, C = R.gens()
assert (A + ((-B) + C)) + B == (A + (C + (-B))) + B
print("PASS: commute_negative_and_middle")
