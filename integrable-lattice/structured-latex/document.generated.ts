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
import blocks_001_intro from './content/001_intro.ts'
import blocks_002_setup from './content/002_setup.ts'
import blocks_003_archimedean from './content/003_archimedean.ts'
import blocks_004_lambda_finite from './content/004_lambda_finite.ts'
import blocks_005_duality from './content/005_duality.ts'
import blocks_005b_theta_infinity from './content/005b_theta_infinity.ts'
import blocks_005c_ell2_family from './content/005c_ell2_family.ts'
import blocks_006_propositions_TVW from './content/006_propositions_TVW.ts'
import blocks_007_asymmetry_scope from './content/007_asymmetry_scope.ts'
import blocks_008_theta_padic from './content/008_theta_padic.ts'
import blocks_009_s_infinity_decision from './content/009_s_infinity_decision.ts'
import blocks_009_theta_recursion from './content/009_theta_recursion.ts'
import blocks_009c_drop_assumption_b_star from './content/009c_drop_assumption_b_star.ts'
import blocks_010_general_closed_form from './content/010_general_closed_form.ts'

import blocks_en_001_intro from './locales/en/content/001_intro.ts'
import blocks_en_002_setup from './locales/en/content/002_setup.ts'
import blocks_en_003_archimedean from './locales/en/content/003_archimedean.ts'
import blocks_en_003a_reader_guide from './locales/en/content/003a_reader_guide.ts'
import blocks_en_004_lambda_finite from './locales/en/content/004_lambda_finite.ts'
import blocks_en_005_duality from './locales/en/content/005_duality.ts'
import blocks_en_005b_theta_infinity from './locales/en/content/005b_theta_infinity.ts'
import blocks_en_005c_ell2_family from './locales/en/content/005c_ell2_family.ts'
import blocks_en_006_propositions_TVW from './locales/en/content/006_propositions_TVW.ts'
import blocks_en_007_asymmetry_scope from './locales/en/content/007_asymmetry_scope.ts'
import blocks_en_008_theta_padic from './locales/en/content/008_theta_padic.ts'
import blocks_en_009_s_infinity_decision from './locales/en/content/009_s_infinity_decision.ts'
import blocks_en_009_theta_recursion from './locales/en/content/009_theta_recursion.ts'
import blocks_en_009c_drop_assumption_b_star from './locales/en/content/009c_drop_assumption_b_star.ts'
import blocks_en_010_general_closed_form from './locales/en/content/010_general_closed_form.ts'
import blocks_en_010_prior_art from './locales/en/content/010_prior_art.ts'

/** All blocks, concatenated in document order (ascending key × array order). */
export type AllBlocks = [
  ...typeof blocks_001_intro,
  ...typeof blocks_002_setup,
  ...typeof blocks_003_archimedean,
  ...typeof blocks_004_lambda_finite,
  ...typeof blocks_005_duality,
  ...typeof blocks_005b_theta_infinity,
  ...typeof blocks_005c_ell2_family,
  ...typeof blocks_006_propositions_TVW,
  ...typeof blocks_007_asymmetry_scope,
  ...typeof blocks_008_theta_padic,
  ...typeof blocks_009_s_infinity_decision,
  ...typeof blocks_009_theta_recursion,
  ...typeof blocks_009c_drop_assumption_b_star,
  ...typeof blocks_010_general_closed_form,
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

/** All blocks of translation locale en (in document order). */
export type AllBlocks_en = [
  ...typeof blocks_en_001_intro,
  ...typeof blocks_en_002_setup,
  ...typeof blocks_en_003_archimedean,
  ...typeof blocks_en_003a_reader_guide,
  ...typeof blocks_en_004_lambda_finite,
  ...typeof blocks_en_005_duality,
  ...typeof blocks_en_005b_theta_infinity,
  ...typeof blocks_en_005c_ell2_family,
  ...typeof blocks_en_006_propositions_TVW,
  ...typeof blocks_en_007_asymmetry_scope,
  ...typeof blocks_en_008_theta_padic,
  ...typeof blocks_en_009_s_infinity_decision,
  ...typeof blocks_en_009_theta_recursion,
  ...typeof blocks_en_009c_drop_assumption_b_star,
  ...typeof blocks_en_010_general_closed_form,
  ...typeof blocks_en_010_prior_art,
]

export type _TranslationBlocksAreBlocks_en = Assert<
  AllBlocks_en extends readonly Block<AnyLocaleLabel>[] ? true : never
>
export type _TranslationIsNotEmpty_en = Assert<AllBlocks_en extends readonly [] ? never : true>
export type _UniqueTranslationBlockIds_en = AssertNoDuplicate<
  FindDuplicate<BlockIdsOf<AllBlocks_en>>
>
export type _UniqueTranslationLabels_en = AssertNoDuplicate<
  FindDuplicate<LabelsOf<AllBlocks_en>>
>
/** All labels that the translation locales actually have. */
type AllTranslationLabels = LabelsOf<AllBlocks_en>[number]

/** The generated TranslationOnlyLabel matches what the translation locales actually contain (both directions). */
export type _NoStaleTranslationOnlyLabel = AssertNoDuplicate<
  Exclude<TranslationOnlyLabel, AllTranslationLabels>
>
export type _NoMissingTranslationOnlyLabel = AssertNoDuplicate<
  Exclude<AllTranslationLabels, AnyLocaleLabel>
>
