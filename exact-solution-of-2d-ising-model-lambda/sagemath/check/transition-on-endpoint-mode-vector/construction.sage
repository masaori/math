# 対象ラベル: claim_transition_on_endpoint_mode_vector
# 本文の各等号を円分体に含まれる代数的数の厳密等号で照合する。
R = PolynomialRing(QQbar, 't')
t = R.gen()
steps = ((0, 1), (1, 0), (0, -1), (-1, 0))
zeta = QQbar.zeta(8)

def target(edge, L):
    i, j, direction = edge
    di, dj = steps[direction]
    return ((i + di) % L, (j + dj) % L)

def phase(direction, following):
    if following == direction:
        return QQbar(1)
    if following == (direction + 1) % 4:
        return zeta
    if following == (direction - 1) % 4:
        return zeta**(-1)
    return QQbar(0)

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

