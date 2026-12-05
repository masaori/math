#!/usr/bin/env bash
# lake build の後に回す Lean の五つの検査（sorry の不在・分離・一対一・繋がり・一般論）を同時に起動し、
# 全ての終わりを待つ。lake build の後に打つ。
#
# 使い方:
#   cd exact-solution-of-2d-ising-model-lambda/lean && lake build && bash scripts/check-after-build.sh
#
# どの検査も lake build の成果物を読むだけで、書き出すのは .lake/ の下のそれぞれ別のディレクトリと
# 一時ディレクトリだけなので、同時に走らせても互いの結果を変えない。重いのはどれもライブラリ全体を
# 読み込む lake env lean で、一つずつ回すと検査の数だけ待つ。
#
# 終了コード 0 = 全て通った。それ以外 = 落ちた検査があった（名前とログの場所を表示する）。
set -uo pipefail

lean_dir="$(cd "$(dirname "$0")/.." && pwd)"
project_dir="$(cd "$lean_dir/.." && pwd)"
repo_dir="$(cd "$project_dir/.." && pwd)"
logs="$lean_dir/.lake/check-after-build"
rm -rf "$logs"
mkdir -p "$logs"

names=(no-sorry separation one-to-one connection general-theory)
declare -A commands=(
  [no-sorry]="cd '$lean_dir' && bash scripts/check-no-sorry.sh"
  [separation]="cd '$lean_dir' && bash scripts/check-concrete-necsuf-separation.sh"
  [one-to-one]="cd '$project_dir' && bash lean/scripts/check-proof-correspondence.sh"
  [connection]="cd '$lean_dir' && bash scripts/connection-to-goal-theorems/check.sh"
  [general-theory]="cd '$repo_dir' && bash scripts/lean-concrete-general-theory/check.sh '$lean_dir'"
)
declare -A pids
for name in "${names[@]}"; do
  bash -c "${commands[$name]}" > "$logs/$name.log" 2>&1 &
  pids[$name]=$!
done

failed=()
for name in "${names[@]}"; do
  if wait "${pids[$name]}"; then
    echo "OK: $name"
  else
    failed+=("$name")
  fi
done

if [ "${#failed[@]}" -gt 0 ]; then
  for name in "${failed[@]}"; do
    echo "NG: $name が落ちた。ログ: $logs/$name.log" >&2
    tail -n 30 "$logs/$name.log" >&2
  done
  exit 1
fi
echo "OK: 五つの検査が全て通った（ログ: $logs/）"
