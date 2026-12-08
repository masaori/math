# 対象ラベル: claim_log_additive
# 指数値は整数なので、各等号を整数係数多項式の恒等式として検査する。
R = PolynomialRing(ZZ, names=('a1', 'a2', 'b1', 'b2'))
a1, a2, b1, b2 = R.gens()
expanded_product = (a1 + a2) - (b1 + b2)
split_denominator = (a1 + a2) - b1 - b2
negated_subtrahend = (a1 + a2) + (-b1) - b2
associate_second = (a1 + (a2 + (-b1))) - b2
commute_second = (a1 + ((-b1) + a2)) - b2
associate_first = ((a1 + (-b1)) + a2) - b2
restore_first_difference = ((a1 - b1) + a2) - b2
group_differences = (a1 - b1) + (a2 - b2)
