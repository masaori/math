# 対象ラベル: claim_fourier_mode_block_entries, claim_fourier_fiber_direction_bijection, claim_fourier_block_fiber_determinant_product, claim_fourier_fiber_direction_determinant
K = CyclotomicField(24)
xroots = PolynomialRing(K, 't').gen()
steps = ((0, 1), (1, 0), (0, -1), (-1, 0))
zeta = K.gen()**3

def target(edge, L):
    i, j, direction = edge
    di, dj = steps[direction]
    return ((i + di) % L, (j + dj) % L)

def phase(direction, following):
    if following == direction:
        return K(1)
    if following == (direction + 1) % 4:
        return zeta
    if following == (direction - 1) % 4:
        return zeta**(-1)
    return K(0)

def twist(edge, L, a, b):
    i, j, direction = edge
    if direction == 0:
        return (-1)**(a * (j == L - 1))
    if direction == 2:
        return (-1)**(a * (j == 0))
    if direction == 1:
        return (-1)**(b * (i == L - 1))
    return (-1)**(b * (i == 0))

def weight(direction, varpi, varsigma):
    di, dj = steps[direction]
    return varpi**dj * varsigma**di

R = PolynomialRing(K, 'x')
x = R.gen()
