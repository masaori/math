# 対象ラベル: claim_kw_dual_transform_involution
# 式ペア: \bigl(((1+\xi)+\xi)+(-1)\bigr)\cdot(1+\xi)^{-1} = \bigl((1+(\xi+\xi))+(-1)\bigr)\cdot(1+\xi)^{-1}
load('sagemath/archive/kw-dual-transform-involution/_prelude.sage')

count = 0
for xi in test_points:
    assert one + xi != zero
    inverse = (one + xi)^(-1)
    value = kw(xi)
    assert one + value != zero
    value_inverse = (one + value)^(-1)
    double_value = kw(value)
    expr1 = (((one+xi)+xi)+(-one))*inverse
    expr2 = ((one+(xi+xi))+(-one))*inverse
    assert expr1 == expr2, (xi, expr1, expr2)
    count += 1
assert count == 16
print("RESULT: PASS minus_inner_association; 16 algebraic numbers")
