# 対象ラベル: claim_lattice_turning_weight_reversal
# 式ペア: vartheta(b,a)=b_2a_1-b_1a_2。帰属: ZZ。
import os
import sys
load(os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), '../../_shared/parallel-staircase-construction.sage'))

checked = 0
for a1 in range(-3, 4):
    for a2 in range(-3, 4):
        for b1 in range(-3, 4):
            for b2 in range(-3, 4):
                a1z, a2z, b1z, b2z = ZZ(a1), ZZ(a2), ZZ(b1), ZZ(b2)
                assert quarter_turn((b1z, b2z), (a1z, a2z)) == b2z * a1z - b1z * a2z
                checked += 1
print(f'RESULT: PASS ({checked} cases, swapped_expansion)')
