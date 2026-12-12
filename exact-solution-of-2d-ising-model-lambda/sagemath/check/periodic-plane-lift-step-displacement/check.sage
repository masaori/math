# 対象ラベル: claim_periodic_plane_lift_step_displacement
load('sagemath/check/periodic-plane-lift-period-turning/construction.sage')
_step_displacement_dir = Path('sagemath/check/periodic-plane-lift-step-displacement').resolve()
for filename in (
    'check_base_representative.sage',
    'check_interior_successor.sage',
    'check_boundary_index.sage',
    'check_boundary_definition.sage',
    'check_endpoint_winding.sage',
    'check_boundary_last_index.sage',
    'check_translate_index.sage',
    'check_translate_definition.sage',
    'check_translate_distribute.sage',
    'check_translate_back.sage',
    'check_step_index.sage',
    'check_step_reorder.sage',
    'check_step_translate.sage',
    'check_step_cancel.sage',
    'check_step_successor.sage',
    'check_step_base.sage',
    'check_step_recurrence.sage',
    'check_step_displacement.sage',
    'check_step_original_direction.sage',
):
    load(str(_step_displacement_dir / filename))
print('RESULT: PASS')
