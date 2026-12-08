# 対象ラベル: claim_log_additive
# 本文の式ペア: split_denominator = negated_subtrahend
load('sagemath/check/free-entropy-additivity/_prelude.sage')
assert split_denominator == negated_subtrahend
print('RESULT: PASS negate_first_subtrahend')
