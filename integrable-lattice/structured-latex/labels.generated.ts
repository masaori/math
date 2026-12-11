// Generated file — do not edit by hand.
// Generated from: the labels of all blocks in content/ (and the labels of blocks that exist only in translation locales)
// Regenerate: node <system>/codegen/structured-text-index/cli.ts --project <this directory>
//
// This union type is the complete set of "labels that exist"; ref() and note targets
// accept nothing else. A reference to a nonexistent label fails at compile time.

export const ALL_LABELS = [
  "paper_claim_resultant",
  "paper_def_aL",
  "paper_def_curve",
  "paper_def_graph_tower",
  "paper_def_ladder",
  "paper_def_massieu",
  "paper_four_axes",
  "paper_lemma_V0",
  "paper_positioning",
  "paper_prop_A",
  "paper_prop_B",
  "paper_prop_C",
  "paper_prop_C_trace",
  "paper_prop_C_trace_ladder",
  "paper_prop_D",
  "paper_prop_F",
  "paper_prop_G",
  "paper_prop_G_ell2",
  "paper_prop_G_infty",
  "paper_prop_J",
  "paper_prop_K",
  "paper_prop_L",
  "paper_prop_M",
  "paper_prop_N",
  "paper_prop_Q",
  "paper_prop_R",
  "paper_prop_T",
  "paper_prop_U",
  "paper_prop_V",
  "paper_prop_W",
  "paper_remark_D_limits",
  "paper_remark_asymmetry",
  "paper_remark_formalization",
  "paper_remark_ising_known",
  "paper_remark_qp_motivation",
  "paper_remark_scope",
  "paper_thm_archimedean",
  "paper_wstar_different",
] as const

/** Labels that exist in content/. Cross-references can point only to values of this type. */
export type Label = (typeof ALL_LABELS)[number]

/**
 * Labels of blocks that exist only in translation locales (those allowed, with a reason, by locales.config.ts).
 * **The source text cannot point to these.** If the source text points to one, resolving the source text yields an unresolved reference.
 */
export const TRANSLATION_ONLY_LABELS = [
  "paper_prior_art_countabilisation",
  "paper_prior_art_limits",
  "paper_prior_art_overall",
  "paper_prior_art_propositions",
  "paper_reading_guide",
  "paper_survey_scope",
] as const

export type TranslationOnlyLabel = (typeof TRANSLATION_ONLY_LABELS)[number]

/** Labels used by the content of translation locales: the source-text labels plus the translation-only ones. */
export type AnyLocaleLabel = Label | TranslationOnlyLabel
