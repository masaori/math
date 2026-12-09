import os
import sys

directory = os.path.dirname(os.path.abspath(sys.argv[0]))
for name in ('construction.sage', 'check_product_square_distribution.sage',
             'check_fixed_mode_substitution.sage', 'check_orbit_multiplicity.sage',
             'check_partition_reindex.sage',
             'check_constant_term_and_identification.sage'):
    load(os.path.join(directory, name))
print('RESULT: PASS signed even subgraph orbit product')
