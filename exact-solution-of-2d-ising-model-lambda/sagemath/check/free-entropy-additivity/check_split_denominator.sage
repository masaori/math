# 対象ラベル: claim_log_additive
# 本文の式ペア: expanded_product = split_denominator
load('sagemath/check/free-entropy-additivity/_prelude.sage')
assert expanded_product == split_denominator
print('RESULT: PASS split_denominator')
