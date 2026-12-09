# 対象ラベル: claim_terminal_matrix_entries
if 'terminal_cases' not in globals():
    load('sagemath/check/terminal-matrix-entries/construction.sage')

count = 0
for L, oriented in terminal_oriented.items():
    for e in oriented:
        for f in oriented:
            values = terminal_next_chain(L, e, f)
            assert values[2] == values[3]
            count += 1
print('PASS check_next_involution.sage: {} edge pairs'.format(count))
