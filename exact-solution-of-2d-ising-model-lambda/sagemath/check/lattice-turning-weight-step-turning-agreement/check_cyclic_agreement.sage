# 対象ラベル: claim_lattice_turning_weight_step_turning_agreement
# 式ペア: t_circ(R)=sum_{s<n-1} vartheta(u_s,u_{s+1})+vartheta(u_{n-1},u_0)（隣接が逆向きでない単位歩の列）。帰属: ZZ。
import itertools
import os
import sys
load(os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), '../../_shared/parallel-staircase-construction.sage'))

checked = 0
for count in range(1, 7):
    for steps in itertools.product(unit_directions(), repeat=count):
        steps = list(steps)
        if any(steps[(index + 1) % count] == (-steps[index][0], -steps[index][1])
               for index in range(count)):
            continue
        assert cyclic_turning(steps) == internal_turning(steps) + quarter_turn(steps[-1], steps[0])
        checked += 1
print(f'RESULT: PASS ({checked} non-backtracking unit step sequences, cyclic_agreement)')
