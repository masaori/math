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
import blocks_about_article_scope from './content/about-article-scope.ts'
import blocks_arithmetic_invariants from './content/arithmetic-invariants.ts'
import blocks_arithmetic_tools from './content/arithmetic-tools.ts'
import blocks_finite_cellulation from './content/finite-cellulation.ts'
import blocks_finite_fourier_duality from './content/finite-fourier-duality.ts'
import blocks_finite_quotient_lattice from './content/finite-quotient-lattice.ts'
import blocks_homology_sector_expansion from './content/homology-sector-expansion.ts'
import blocks_main_text from './content/main-text.ts'
import blocks_publication_structure from './content/publication-structure.ts'
import blocks_quotient_tower from './content/quotient-tower.ts'



/** All blocks, concatenated in document order (ascending key × array order). */
export type AllBlocks = [
  ...typeof blocks_about_article_scope,
  ...typeof blocks_arithmetic_invariants,
  ...typeof blocks_arithmetic_tools,
  ...typeof blocks_finite_cellulation,
  ...typeof blocks_finite_fourier_duality,
  ...typeof blocks_finite_quotient_lattice,
  ...typeof blocks_homology_sector_expansion,
  ...typeof blocks_main_text,
  ...typeof blocks_publication_structure,
  ...typeof blocks_quotient_tower,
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
