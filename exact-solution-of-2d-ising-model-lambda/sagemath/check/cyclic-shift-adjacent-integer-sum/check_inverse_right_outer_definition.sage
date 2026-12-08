# 対象ラベル: claim_cyclic_shift_adjacent_integer_sum
load('sagemath/check/cyclic-shift-adjacent-integer-sum/_prelude.sage')
for m, k, j in index_cases:
    assert rho(m, k, rem(m, j - k)) == rem(m, rem(m, j - k) + k)
print('PASS: check_inverse_right_outer_definition: %d indices and shifts' % len(index_cases))
