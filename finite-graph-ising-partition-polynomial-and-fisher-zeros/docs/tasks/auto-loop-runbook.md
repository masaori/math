# 作業の手順

## 研究対象

研究対象とその状態は [auto-loop-state.md](auto-loop-state.md) の「現在の研究対象」と「次の対象」が正本である。
既存成果を二章構成へ整理した後、README の分配多項式の識別能力を調べるため、
[next-research-target.md](next-research-target.md) の頂点数一から五の有限探索を採用し、完了した。
次の対象は決まっていない。

## 読むもの

- リポジトリ直下の `AGENTS.md`、`CLAUDE.md`、`docs/context/` の全ファイル
- `math-prover` skill（`.claude/skills/math-prover/SKILL.md`）
- このプロジェクトの `README.md`、`MEMORY.md`
- この手順、`auto-loop-state.md`、`task-dependency-graph.md`

## 研究の作業の手順

- remote default branch を特定して fetch し、遅れを安全に取り込む。
- 「現在の研究対象」の未達項目を、表の順に進める。入力範囲と、否定結果を含む終了条件を守る。
- `math-prover` の一ステップ一定理、ラベル参照、記号の所属、`R/C` 脱出規則を守る。
- README に記載した全検証と、変更した `.sage` の実行を通す。
- `auto-loop-state.md` と `MEMORY.md` を、いまの状態に書き換える。Lean 未着手を完了と書かない。
- 回ごとの記録はリポジトリに置かない。台帳と MEMORY には、いまの状態だけを書き換えて置く。
- commit 前に再度 fetch し、成果を remote default branch へ push して ancestry を確認する。

## 止まってよい場合

- 「現在の研究対象」の全項目が閉じたら、成果の追加を止める。冪数や頂点数を勝手に増やさない。
- 次の対象が採用されていないあいだは、閉じた探索を再レビューしただけの記録を台帳や MEMORY へ足さない。

## 次の対象

[next-research-target.md](next-research-target.md) に入力・採否・完了条件を固定した探索は、
2026-09-05 に固定範囲の全件探索と証明書の検算を終えて完了した。現在の研究対象に未達はない。
追加探索はしない。次の対象の候補と、その採否の条件は `auto-loop-state.md` の「次の対象」にある。
