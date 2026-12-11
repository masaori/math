// Generated file — do not edit by hand.
// Generated from: the file lists of content/ and notes/
// Regenerate: node <system>/codegen/structured-text-index/cli.ts --project <this directory>
//
// Concatenates the whole document into one tuple type and asserts **uniqueness across files** at compile time.
// Duplicates within one file are rejected by the type arguments of defineBlocks / defineNotes, but duplicates
// across files can be detected only by this module, which sees both at once. Nothing imports it at runtime
// (it exists only to be included in type checking).

import type {
  Assert,
  AssertNoDuplicate,
  Block,
  BlockIdsOf,
  FindDuplicate,
  LabelsOf,
  Note,
  NoteIdsOf,
} from '../../structured-latex/domain-model/index.ts'
import type { AnyLocaleLabel, Label, TranslationOnlyLabel } from './labels.generated.ts'
import blocks_binary_ca_logarithmic_counts from './content/binary-ca-logarithmic-counts.ts'
import blocks_binary_ca_positive_count_domain from './content/binary-ca-positive-count-domain.ts'
import blocks_binary_field_linear_rule_class from './content/binary-field-linear-rule-class.ts'
import blocks_block_partition_rule_class from './content/block-partition-rule-class.ts'
import blocks_causal_set_primary_literature from './content/causal-set-primary-literature.ts'
import blocks_causal_structure_comparison from './content/causal-structure-comparison.ts'
import blocks_composed_neighborhood_closure from './content/composed-neighborhood-closure.ts'
import blocks_composite_map_essential_dependency from './content/composite-map-essential-dependency.ts'
import blocks_conjugacy_class_code_image_bijection from './content/conjugacy-class-code-image-bijection.ts'
import blocks_cyclic_offset_projection from './content/cyclic-offset-projection.ts'
import blocks_cyclic_rule_restriction from './content/cyclic-rule-restriction.ts'
import blocks_cyclic_stage_local_agreement from './content/cyclic-stage-local-agreement.ts'
import blocks_cyclic_stage_logarithmic_density from './content/cyclic-stage-logarithmic-density.ts'
import blocks_cyclic_stage_uniform_conditional_kernel from './content/cyclic-stage-uniform-conditional-kernel.ts'
import blocks_cyclic_stage_uniform_marginals from './content/cyclic-stage-uniform-marginals.ts'
import blocks_dependency_order_substructures from './content/dependency-order-substructures.ts'
import blocks_essential_dependency from './content/essential-dependency.ts'
import blocks_finite_bath_count_canonical_boundary from './content/finite-bath-count-canonical-boundary.ts'
import blocks_finite_combinatorial_scattering_data from './content/finite-combinatorial-scattering-data.ts'
import blocks_finite_difference_temperature_derivative_boundary from './content/finite-difference-temperature-derivative-boundary.ts'
import blocks_finite_discrete_continuous_symmetry_boundary from './content/finite-discrete-continuous-symmetry-boundary.ts'
import blocks_finite_exact_solution_certificates from './content/finite-exact-solution-certificates.ts'
import blocks_finite_gibbs_weight_boundary from './content/finite-gibbs-weight-boundary.ts'
import blocks_finite_neighborhood_assignment_monoid from './content/finite-neighborhood-assignment-monoid.ts'
import blocks_finite_permutation_complex_phase_boundary from './content/finite-permutation-complex-phase-boundary.ts'
import blocks_finite_power_bound_certificate from './content/finite-power-bound-certificate.ts'
import blocks_finite_propagation_boundary from './content/finite-propagation-boundary.ts'
import blocks_finite_rational_entropy_boundary from './content/finite-rational-entropy-boundary.ts'
import blocks_finite_signed_coefficient_extraction from './content/finite-signed-coefficient-extraction.ts'
import blocks_finite_submultiplicative_count_bounds from './content/finite-submultiplicative-count-bounds.ts'
import blocks_finite_transfer_matrix_comparison from './content/finite-transfer-matrix-comparison.ts'
import blocks_finite_word_complexity_boundary from './content/finite-word-complexity-boundary.ts'
import blocks_finite_word_real_normalization_boundary from './content/finite-word-real-normalization-boundary.ts'
import blocks_finite_yang_baxter_decision from './content/finite-yang-baxter-decision.ts'
import blocks_global_map_iteration from './content/global-map-iteration.ts'
import blocks_inverse_map_locality from './content/inverse-map-locality.ts'
import blocks_iterate_monoid_conjugacy_invariance from './content/iterate-monoid-conjugacy-invariance.ts'
import blocks_iterate_monoid_conjugacy_numerical_profile from './content/iterate-monoid-conjugacy-numerical-profile.ts'
import blocks_iterate_monoid_cycle_idempotent from './content/iterate-monoid-cycle-idempotent.ts'
import blocks_iterate_monoid_cyclic_group from './content/iterate-monoid-cyclic-group.ts'
import blocks_iterate_monoid_idempotents from './content/iterate-monoid-idempotents.ts'
import blocks_iterate_monoid_minimal_period from './content/iterate-monoid-minimal-period.ts'
import blocks_iterate_monoid_principal_ideal_tail from './content/iterate-monoid-principal-ideal-tail.ts'
import blocks_iterate_monoid_root_depth_preperiod_correspondence from './content/iterate-monoid-root-depth-preperiod-correspondence.ts'
import blocks_iterate_monoid_stabilization_index from './content/iterate-monoid-stabilization-index.ts'
import blocks_iterate_monoid_stable_fiber_depth from './content/iterate-monoid-stable-fiber-depth.ts'
import blocks_iterate_monoid_stable_fiber_dynamics from './content/iterate-monoid-stable-fiber-dynamics.ts'
import blocks_iterate_monoid_stable_fiber_layer_branching from './content/iterate-monoid-stable-fiber-layer-branching.ts'
import blocks_iterate_monoid_stable_fiber_layer_preimage from './content/iterate-monoid-stable-fiber-layer-preimage.ts'
import blocks_iterate_monoid_stable_fiber_predecessor_count from './content/iterate-monoid-stable-fiber-predecessor-count.ts'
import blocks_iterate_monoid_stable_fiber_rooted_tree from './content/iterate-monoid-stable-fiber-rooted-tree.ts'
import blocks_iterate_monoid_stable_image from './content/iterate-monoid-stable-image.ts'
import blocks_iterate_monoid_stable_partition from './content/iterate-monoid-stable-partition.ts'
import blocks_iterate_monoid_tail_cycle_decomposition from './content/iterate-monoid-tail-cycle-decomposition.ts'
import blocks_iterate_monoid_tail_equivalence from './content/iterate-monoid-tail-equivalence.ts'
import blocks_iterate_monoid from './content/iterate-monoid.ts'
import blocks_local_rule_representation from './content/local-rule-representation.ts'
import blocks_locality_restricts_cycle_type from './content/locality-restricts-cycle-type.ts'
import blocks_minimal_preperiod_period from './content/minimal-preperiod-period.ts'
import blocks_neighborhood_assignment_composition_idempotents from './content/neighborhood-assignment-composition-idempotents.ts'
import blocks_neighborhood_assignment_intersection_minimal_counterexample from './content/neighborhood-assignment-intersection-minimal-counterexample.ts'
import blocks_neighborhood_assignment_intersection_nondistributivity from './content/neighborhood-assignment-intersection-nondistributivity.ts'
import blocks_neighborhood_assignment_monoid_center from './content/neighborhood-assignment-monoid-center.ts'
import blocks_neighborhood_assignment_monoid_units from './content/neighborhood-assignment-monoid-units.ts'
import blocks_neighborhood_assignment_reachability_closure from './content/neighborhood-assignment-reachability-closure.ts'
import blocks_neighborhood_assignment_reachability_preorder from './content/neighborhood-assignment-reachability-preorder.ts'
import blocks_neighborhood_assignment_reachability_quotient_order from './content/neighborhood-assignment-reachability-quotient-order.ts'
import blocks_neighborhood_assignment_reachability_realization_of_finite_posets from './content/neighborhood-assignment-reachability-realization-of-finite-posets.ts'
import blocks_neighborhood_assignment_subset_union_action from './content/neighborhood-assignment-subset-union-action.ts'
import blocks_neighborhood_assignment_transpose_involution from './content/neighborhood-assignment-transpose-involution.ts'
import blocks_neighborhood_assignment_union_distributivity from './content/neighborhood-assignment-union-distributivity.ts'
import blocks_neighborhood_assignment_union_preserving_image from './content/neighborhood-assignment-union-preserving-image.ts'
import blocks_neighborhood_covering_relation_of_finite_poset from './content/neighborhood-covering-relation-of-finite-poset.ts'
import blocks_ordered_neighborhood_assignment_monoid from './content/ordered-neighborhood-assignment-monoid.ts'
import blocks_periodic_point_count from './content/periodic-point-count.ts'
import blocks_positive_fixed_point_count_domain from './content/positive-fixed-point-count-domain.ts'
import blocks_prime_logarithm from './content/prime-logarithm.ts'
import blocks_probabilistic_rule_class from './content/probabilistic-rule-class.ts'
import blocks_recursive_preimage_tree_code from './content/recursive-preimage-tree-code.ts'
import blocks_redundant_neighbor from './content/redundant-neighbor.ts'
import blocks_reversibility_finite_decidability from './content/reversibility-finite-decidability.ts'
import blocks_reversible_global_map_cycle_type from './content/reversible-global-map-cycle-type.ts'
import blocks_second_order_rule_class from './content/second-order-rule-class.ts'
import blocks_self_neighborhood_reversible_map_group from './content/self-neighborhood-reversible-map-group.ts'
import blocks_self_transpose_composition_closure from './content/self-transpose-composition-closure.ts'
import blocks_self_transpose_composition_total_closure_characterization from './content/self-transpose-composition-total-closure-characterization.ts'
import blocks_self_transpose_neighborhood_assignment_count from './content/self-transpose-neighborhood-assignment-count.ts'
import blocks_stage_reversible_composition_nonclosure from './content/stage-reversible-composition-nonclosure.ts'
import blocks_time_expansion_dependency from './content/time-expansion-dependency.ts'
import blocks_totalistic_rule_class from './content/totalistic-rule-class.ts'
import blocks_transitive_closure_antisymmetry from './content/transitive-closure-antisymmetry.ts'



/** All blocks, concatenated in document order (ascending key × array order). */
export type AllBlocks = [
  ...typeof blocks_binary_ca_logarithmic_counts,
  ...typeof blocks_binary_ca_positive_count_domain,
  ...typeof blocks_binary_field_linear_rule_class,
  ...typeof blocks_block_partition_rule_class,
  ...typeof blocks_causal_set_primary_literature,
  ...typeof blocks_causal_structure_comparison,
  ...typeof blocks_composed_neighborhood_closure,
  ...typeof blocks_composite_map_essential_dependency,
  ...typeof blocks_conjugacy_class_code_image_bijection,
  ...typeof blocks_cyclic_offset_projection,
  ...typeof blocks_cyclic_rule_restriction,
  ...typeof blocks_cyclic_stage_local_agreement,
  ...typeof blocks_cyclic_stage_logarithmic_density,
  ...typeof blocks_cyclic_stage_uniform_conditional_kernel,
  ...typeof blocks_cyclic_stage_uniform_marginals,
  ...typeof blocks_dependency_order_substructures,
  ...typeof blocks_essential_dependency,
  ...typeof blocks_finite_bath_count_canonical_boundary,
  ...typeof blocks_finite_combinatorial_scattering_data,
  ...typeof blocks_finite_difference_temperature_derivative_boundary,
  ...typeof blocks_finite_discrete_continuous_symmetry_boundary,
  ...typeof blocks_finite_exact_solution_certificates,
  ...typeof blocks_finite_gibbs_weight_boundary,
  ...typeof blocks_finite_neighborhood_assignment_monoid,
  ...typeof blocks_finite_permutation_complex_phase_boundary,
  ...typeof blocks_finite_power_bound_certificate,
  ...typeof blocks_finite_propagation_boundary,
  ...typeof blocks_finite_rational_entropy_boundary,
  ...typeof blocks_finite_signed_coefficient_extraction,
  ...typeof blocks_finite_submultiplicative_count_bounds,
  ...typeof blocks_finite_transfer_matrix_comparison,
  ...typeof blocks_finite_word_complexity_boundary,
  ...typeof blocks_finite_word_real_normalization_boundary,
  ...typeof blocks_finite_yang_baxter_decision,
  ...typeof blocks_global_map_iteration,
  ...typeof blocks_inverse_map_locality,
  ...typeof blocks_iterate_monoid_conjugacy_invariance,
  ...typeof blocks_iterate_monoid_conjugacy_numerical_profile,
  ...typeof blocks_iterate_monoid_cycle_idempotent,
  ...typeof blocks_iterate_monoid_cyclic_group,
  ...typeof blocks_iterate_monoid_idempotents,
  ...typeof blocks_iterate_monoid_minimal_period,
  ...typeof blocks_iterate_monoid_principal_ideal_tail,
  ...typeof blocks_iterate_monoid_root_depth_preperiod_correspondence,
  ...typeof blocks_iterate_monoid_stabilization_index,
  ...typeof blocks_iterate_monoid_stable_fiber_depth,
  ...typeof blocks_iterate_monoid_stable_fiber_dynamics,
  ...typeof blocks_iterate_monoid_stable_fiber_layer_branching,
  ...typeof blocks_iterate_monoid_stable_fiber_layer_preimage,
  ...typeof blocks_iterate_monoid_stable_fiber_predecessor_count,
  ...typeof blocks_iterate_monoid_stable_fiber_rooted_tree,
  ...typeof blocks_iterate_monoid_stable_image,
  ...typeof blocks_iterate_monoid_stable_partition,
  ...typeof blocks_iterate_monoid_tail_cycle_decomposition,
  ...typeof blocks_iterate_monoid_tail_equivalence,
  ...typeof blocks_iterate_monoid,
  ...typeof blocks_local_rule_representation,
  ...typeof blocks_locality_restricts_cycle_type,
  ...typeof blocks_minimal_preperiod_period,
  ...typeof blocks_neighborhood_assignment_composition_idempotents,
  ...typeof blocks_neighborhood_assignment_intersection_minimal_counterexample,
  ...typeof blocks_neighborhood_assignment_intersection_nondistributivity,
  ...typeof blocks_neighborhood_assignment_monoid_center,
  ...typeof blocks_neighborhood_assignment_monoid_units,
  ...typeof blocks_neighborhood_assignment_reachability_closure,
  ...typeof blocks_neighborhood_assignment_reachability_preorder,
  ...typeof blocks_neighborhood_assignment_reachability_quotient_order,
  ...typeof blocks_neighborhood_assignment_reachability_realization_of_finite_posets,
  ...typeof blocks_neighborhood_assignment_subset_union_action,
  ...typeof blocks_neighborhood_assignment_transpose_involution,
  ...typeof blocks_neighborhood_assignment_union_distributivity,
  ...typeof blocks_neighborhood_assignment_union_preserving_image,
  ...typeof blocks_neighborhood_covering_relation_of_finite_poset,
  ...typeof blocks_ordered_neighborhood_assignment_monoid,
  ...typeof blocks_periodic_point_count,
  ...typeof blocks_positive_fixed_point_count_domain,
  ...typeof blocks_prime_logarithm,
  ...typeof blocks_probabilistic_rule_class,
  ...typeof blocks_recursive_preimage_tree_code,
  ...typeof blocks_redundant_neighbor,
  ...typeof blocks_reversibility_finite_decidability,
  ...typeof blocks_reversible_global_map_cycle_type,
  ...typeof blocks_second_order_rule_class,
  ...typeof blocks_self_neighborhood_reversible_map_group,
  ...typeof blocks_self_transpose_composition_closure,
  ...typeof blocks_self_transpose_composition_total_closure_characterization,
  ...typeof blocks_self_transpose_neighborhood_assignment_count,
  ...typeof blocks_stage_reversible_composition_nonclosure,
  ...typeof blocks_time_expansion_dependency,
  ...typeof blocks_totalistic_rule_class,
  ...typeof blocks_transitive_closure_antisymmetry,
]

/** All notes. */
export type AllNotes = []

type AllBlockIds = BlockIdsOf<AllBlocks>
type AllNoteIds = NoteIdsOf<AllNotes>
type AllLabels = LabelsOf<AllBlocks>

/**
 * Checks that the types are not broken (if this fails, the generated files and the schema are inconsistent).
 * Wrapped in the constraint Assert<T extends true>. An unconstrained "A extends B ? true : never"
 * would not error even when the condition is false; it would "just define an alias for never".
 */
export type _BlocksAreBlocks = Assert<AllBlocks extends readonly Block<Label>[] ? true : never>
export type _NotesAreNotes = Assert<AllNotes extends readonly Note<Label>[] ? true : never>

/** content is not empty (I3; if empty, validation would "pass with 0 items", which is meaningless). */
export type _ContentIsNotEmpty = Assert<AllBlocks extends readonly [] ? never : true>

/** Block ids, note ids, and labels are unique across the whole document (I1). A duplicate shows its value in the type error. */
export type _UniqueBlockIds = AssertNoDuplicate<FindDuplicate<AllBlockIds>>
export type _UniqueNoteIds = AssertNoDuplicate<FindDuplicate<AllNoteIds>>
export type _UniqueLabels = AssertNoDuplicate<FindDuplicate<AllLabels>>

/** Note ids do not collide with block ids either (otherwise anchors would not be uniquely determined). */
export type _NoIdCollision = AssertNoDuplicate<FindDuplicate<[...AllBlockIds, ...AllNoteIds]>>

/** labels.generated.ts matches what content actually contains (both directions). */
export type _NoStaleGeneratedLabel = AssertNoDuplicate<Exclude<Label, AllLabels[number]>>
export type _NoMissingGeneratedLabel = AssertNoDuplicate<Exclude<AllLabels[number], Label>>

/** The label type for translation locales always includes the source-text labels. */
export type _AnyLocaleLabelIncludesLabel = Assert<Label extends AnyLocaleLabel ? true : never>

/** Translation-only labels do not intersect the source-text labels (if they did, it would be undetermined which version a label belongs to). */
export type _TranslationOnlyLabelIsDisjoint = AssertNoDuplicate<Extract<TranslationOnlyLabel, Label>>
