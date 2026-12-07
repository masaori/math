# 対象ラベル: claim_lattice_turning_weight_reversal
# 式ペア: -(a_2b_1-a_1b_2)=-vartheta(a,b)。帰属: ZZ。
import os
import sys
load(os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), '../../_shared/parallel-staircase-construction.sage'))

checked = 0
for a1 in range(-3, 4):
    for a2 in range(-3, 4):
        for b1 in range(-3, 4):
            for b2 in range(-3, 4):
                a1z, a2z, b1z, b2z = ZZ(a1), ZZ(a2), ZZ(b1), ZZ(b2)
                assert -(a2z * b1z - a1z * b2z) == -quarter_turn((a1z, a2z), (b1z, b2z))
                checked += 1
print(f'RESULT: PASS ({checked} cases, swapped_fold)')
