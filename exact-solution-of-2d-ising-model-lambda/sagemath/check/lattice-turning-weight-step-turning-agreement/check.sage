# 対象ラベル: claim_lattice_turning_weight_step_turning_agreement
import os
import sys

# Sage 10.9 のファイル実行では __file__ が対象を指さないため、CLI の元の引数を使う。
check_directory = os.path.dirname(os.path.abspath(sys.argv[0]))
check_files = [
    'check_turn_case_straight.sage',
    'check_turn_case_positive.sage',
    'check_turn_case_negative.sage',
    'check_turn_table.sage',
    'check_reversal_direction_negation.sage',
    'check_cyclic_agreement.sage',
]
for check_file in check_files:
    load(os.path.join(check_directory, check_file))
print('RESULT: PASS (all lattice-turning-weight-step-turning-agreement line checks)')
