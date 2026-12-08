#!/usr/bin/env bash
# lake build の後に回す Lean の五つの検査（sorry の不在・分離・一対一・繋がり・一般論）を同時に起動し、
# 全ての終わりを待つ。lake build が通った後に打つ。
#
# 使い方:
#   cd exact-solution-of-2d-ising-model-lambda/lean && lake build && bash scripts/check-after-build.sh
#
# どの検査も lake build の成果物を読むだけで、書き出すのは .lake/ の下のそれぞれ別のディレクトリと
# 一時ディレクトリだけなので、同時に走らせても互いの結果を変えない。重いのはどれもライブラリ全体を
# 読み込む lake env lean で、一つずつ回すと検査の数だけ待つ。
#
# 検査は成果物を読むので、成果物が今のソースから作られたものでなければ、結果はソースについて何も言わない。
# 始める前に lake build --no-build で、作り直しの要るモジュールが無いことを確かめる。
#
# 止めるときは、このスクリプトのプロセスの番号へ kill を送る。五つの検査とその子も止まる。
#
# 終了コード 0 = 全て通った。それ以外 = 作り直しの要るモジュールがあった、または落ちた検査があった
# （名前とログの場所を表示する）。
set -uo pipefail

lean_dir="$(cd "$(dirname "$0")/.." && pwd)"
project_dir="$(cd "$lean_dir/.." && pwd)"
repo_dir="$(cd "$project_dir/.." && pwd)"
logs="$lean_dir/.lake/check-after-build"
rm -rf "$logs"
mkdir -p "$logs"

if ! (cd "$lean_dir" && lake build --no-build) > "$logs/build-up-to-date.log" 2>&1; then
  echo "NG: 作り直しの要るモジュールがある。lake build を通してから打つ。ログ: $logs/build-up-to-date.log" >&2
  grep -E '^✖|^error' "$logs/build-up-to-date.log" | tail -n 15 >&2
  exit 1
fi

names=(no-sorry separation one-to-one connection general-theory)
declare -A commands=(
  [no-sorry]="cd '$lean_dir' && bash scripts/check-no-sorry.sh"
  [separation]="cd '$lean_dir' && bash scripts/check-concrete-necsuf-separation.sh"
  [one-to-one]="cd '$project_dir' && bash lean/scripts/check-proof-correspondence.sh"
  [connection]="cd '$lean_dir' && bash scripts/connection-to-goal-theorems/check.sh"
  [general-theory]="cd '$repo_dir' && bash scripts/lean-concrete-general-theory/check.sh '$lean_dir'"
)
declare -A pids

# 子孫を先に、プロセスの番号で辿って止める。止まった後に子が拾われ直さないよう、親より子を先に送る。
stop_tree() {
  local child
  for child in $(pgrep -P "$1"); do
    stop_tree "$child"
  done
  kill -TERM "$1" 2>/dev/null
}
stop_all() {
  trap - TERM INT HUP
  local name
  for name in "${!pids[@]}"; do
    stop_tree "${pids[$name]}"
  done
  echo "止めた: 五つの検査（ログ: $logs/）" >&2
  exit 143
}
trap stop_all TERM INT HUP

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
# 通った成果物を作業ツリーの外へ残し、次の回の seed-build-from-other-worktrees.sh が取り込めるようにする。
bash "$lean_dir/scripts/save-build-cache.sh" || echo "注意: 成果物を残せなかった（検査の結果は変わらない）" >&2
