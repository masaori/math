// 自動生成ファイル — 直接編集しない。
// 生成元: content/ notes/ のファイル一覧
// 再生成: node <system>/codegen/structured-text-index/cli.ts --project <このディレクトリ>
//
// 文書全体を 1 本のタプル型へ連結し、**ファイルを跨いだ一意性**をコンパイル時に主張する。
// 1 ファイル内の重複は defineBlocks / defineNotes の型引数が落とすが、ファイル間の重複は
// 両方を同時に見るこのモジュールでしか判定できない。実行時には誰も import しない
// （型検査の対象に入れるためだけに存在する）。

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


/** 文書順（キー昇順 × 配列順）に連結した全ブロック。 */
export type AllBlocks = [
  ...BlocksOfSections<typeof blocks_main_text>,
]

/** 全ノート。 */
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
 * 型が壊れていないことの確認（ここが落ちたら生成物かスキーマの不整合）。
 * Assert<T extends true> の制約で包む。制約なしの "A extends B ? true : never" だと
 * 条件が偽でも「never という別名が定義されるだけ」でエラーにならない。
 */
export type _BlocksAreBlocks = Assert<AllBlocks extends readonly Block<Label>[] ? true : never>
export type _NotesAreNotes = Assert<AllNotes extends readonly Note<Label>[] ? true : never>

/** content が空でないこと（I3。空なら「0 件で検証通過」という無意味な状態になる）。 */
export type _ContentIsNotEmpty = Assert<AllBlocks extends readonly [] ? never : true>

/** ブロック id・ノート id・ラベルは文書全体で一意（I1）。重複するとその値が型エラーに出る。 */
export type _UniqueBlockIds = AssertNoDuplicate<FindDuplicate<AllBlockIds>>
export type _UniqueNoteIds = AssertNoDuplicate<FindDuplicate<AllNoteIds>>
export type _UniqueLabels = AssertNoDuplicate<FindDuplicate<AllLabels>>

/** ノート id はブロック id とも衝突しない（アンカーが一意に決まらなくなるため）。 */
export type _NoIdCollision = AssertNoDuplicate<FindDuplicate<[...AllBlockIds, ...AllNoteIds]>>

/** labels.generated.ts と content の実状が一致すること（両方向）。 */
export type _NoStaleGeneratedLabel = AssertNoDuplicate<Exclude<Label, AllLabels[number]>>
export type _NoMissingGeneratedLabel = AssertNoDuplicate<Exclude<AllLabels[number], Label>>

/** 翻訳ロケール用のラベル型は原文のラベルを必ず含む。 */
export type _AnyLocaleLabelIncludesLabel = Assert<Label extends AnyLocaleLabel ? true : never>

/** 翻訳限定のラベルは原文のラベルと交わらない（交わればどちらの版のものか決まらない）。 */
export type _TranslationOnlyLabelIsDisjoint = AssertNoDuplicate<Extract<TranslationOnlyLabel, Label>>
