# 対象ラベル: claim_log_additive
# 本文の式ペア: associate_first = restore_first_difference
load('sagemath/check/free-entropy-additivity/_prelude.sage')
assert associate_first == restore_first_difference
print('RESULT: PASS restore_first_difference')
