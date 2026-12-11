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
  BlocksOfSections,
  FindDuplicate,
  LabelsOf,
  Note,
  NoteIdsOf,
} from '../../structured-latex/domain-model/index.ts'
import type { AnyLocaleLabel, Label, TranslationOnlyLabel } from './labels.generated.ts'
import blocks_main_text from './content/main-text.ts'
import notes_algebraic_eigenvalue_claim_uses from './notes/algebraic-eigenvalue-claim-uses.ts'
import notes_algebraic_eigenvalue_unused_claims from './notes/algebraic-eigenvalue-unused-claims.ts'
import notes_algebraic_eigenvalue_unused_definitions from './notes/algebraic-eigenvalue-unused-definitions.ts'
import notes_connected_graph_crossing_edge from './notes/connected-graph-crossing-edge.ts'
import notes_critical_exponent from './notes/critical-exponent.ts'
import notes_fisher_zero_claim_uses from './notes/fisher-zero-claim-uses.ts'
import notes_fisher_zero_unused_claims from './notes/fisher-zero-unused-claims.ts'
import notes_formal_square_root_archive from './notes/formal-square-root-archive.ts'
import notes_free_entropy from './notes/free-entropy.ts'
import notes_kac_ward from './notes/kac-ward.ts'
import notes_partition_polynomial from './notes/partition-polynomial.ts'
import notes_qbar_action_iteration from './notes/qbar-action-iteration.ts'
import notes_qbar_tool_claim_uses from './notes/qbar-tool-claim-uses.ts'
import notes_thermodynamic_limit from './notes/thermodynamic-limit.ts'
import notes_transfer_matrix_counts from './notes/transfer-matrix-counts.ts'


/** All blocks, concatenated in document order (ascending key × array order). */
export type AllBlocks = [
  ...BlocksOfSections<typeof blocks_main_text>,
]

/** All notes. */
export type AllNotes = [
  ...typeof notes_algebraic_eigenvalue_claim_uses,
  ...typeof notes_algebraic_eigenvalue_unused_claims,
  ...typeof notes_algebraic_eigenvalue_unused_definitions,
  ...typeof notes_connected_graph_crossing_edge,
  ...typeof notes_critical_exponent,
  ...typeof notes_fisher_zero_claim_uses,
  ...typeof notes_fisher_zero_unused_claims,
  ...typeof notes_formal_square_root_archive,
  ...typeof notes_free_entropy,
  ...typeof notes_kac_ward,
  ...typeof notes_partition_polynomial,
  ...typeof notes_qbar_action_iteration,
  ...typeof notes_qbar_tool_claim_uses,
  ...typeof notes_thermodynamic_limit,
  ...typeof notes_transfer_matrix_counts,
]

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
