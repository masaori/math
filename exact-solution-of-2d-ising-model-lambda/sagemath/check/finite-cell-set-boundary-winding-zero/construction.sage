"""Exact finite checks for claim_finite_cell_set_boundary_winding_zero."""

from itertools import combinations


def boundary_edges(L, i, j):
    return [
        (0, i, j, 1),
        (1, i, (j + 1) % L, 1),
        (0, (i + 1) % L, j, -1),
        (1, i, j, -1),
    ]


checked = 0
