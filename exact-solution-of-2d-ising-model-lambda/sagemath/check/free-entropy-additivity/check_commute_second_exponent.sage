# 対象ラベル: claim_log_additive
# 本文の式ペア: associate_second = commute_second
load('sagemath/check/free-entropy-additivity/_prelude.sage')
assert associate_second == commute_second
print('RESULT: PASS commute_second_exponent')
