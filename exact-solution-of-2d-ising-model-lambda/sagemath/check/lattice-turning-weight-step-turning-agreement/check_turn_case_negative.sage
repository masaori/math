# 対象ラベル: claim_lattice_turning_weight_step_turning_agreement
# 式ペア: vartheta(u,v)=-1 (negative)。帰属: ZZ。
import os
import sys
load(os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), '../../_shared/parallel-staircase-construction.sage'))

checked = 0
for left in unit_directions():
    right = (-left[1], left[0])
    assert quarter_turn(left, right) == -1
    checked += 1
print(f'RESULT: PASS ({checked} cases, turn_case_negative)')
