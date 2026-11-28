# 対象ラベル: claim_one_sided_closure_period_difference_turning
# 対象の行: 非後退性を示す par_γ(r(s)) = -(par_γ(G_{s+1})-par_γ(G_s)) < 0
load('sagemath/check/one-sided-closure-period-difference-turning/_prelude.sage')
rows = [row for row in _difference_rows if row['at_maximum']]
assert rows
for row in rows:
    assert row['scalar']['return_parallel']
print('return_parallel: PASS', len(rows))
