# 対象ラベル: claim_rational_log_injective
# A=v_p(a'), B=v_p(b'), C=v_p(b) は整数である。
R = PolynomialRing(ZZ, names=('A', 'B', 'C'))
A, B, C = R.gens()
assert ((A + (-B)) + C) + B == (A + ((-B) + C)) + B
print("PASS: associate_negative_and_middle")
