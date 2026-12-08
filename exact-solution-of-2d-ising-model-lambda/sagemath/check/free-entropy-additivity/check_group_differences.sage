# 対象ラベル: claim_log_additive
# 本文の式ペア: restore_first_difference = group_differences
load('sagemath/check/free-entropy-additivity/_prelude.sage')
assert restore_first_difference == group_differences
print('RESULT: PASS group_differences')
