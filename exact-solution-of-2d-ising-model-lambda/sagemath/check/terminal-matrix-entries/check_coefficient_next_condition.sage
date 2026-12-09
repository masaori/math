# 対象ラベル: claim_terminal_matrix_entries
if 'terminal_cases' not in globals():
    load('sagemath/check/terminal-matrix-entries/construction.sage')

terminal_check_pairs('check_coefficient_next_condition.sage', terminal_coefficient_chain, 1)
