#!/usr/bin/env bash
# 具体版の宣言が全て、起点の定理の依存に入っていることを確かめる
# （Lean の点検の観点「繋がり」。docs/tasks/auto-loop-runbook.md「Lean の点検で見つかった直し」）。
# 起点は、通しの定理 `Ising2DLambda.RealEscape.goalTheorems` と、本文で主定理（`standing: "mainTheorem"`）を宣言した
# 全てのブロックの具体版である。主定理の具体版は本文の欄 `lean:` から structured-latex/tools/list-main-theorem-lean.ts が取る。
# 決まりは姉妹プロジェクトの exact-solution-of-2d-ising-model/lean/scripts/connection-to-final-theorem/ と同じである。
#
# 使い方（lean/ で lake build の後）:
#   bash scripts/connection-to-goal-theorems/check.sh
#
# 見るのはビルド後の Lean の環境で、起点から主張・本体・構成子を推移的にたどった依存である。
# 数える宣言の分類（具体版だけ。必要十分版・導出を除く）は Connection.lean にある。
#
# 既に在る、届かない具体版の宣言は lean/unconnected-concrete-declarations-ledger.txt に一行ずつ載せる。
#   - 台帳に無い、届かない宣言が現れたら落ちる（繋がらない具体版を新しく足さない）。
#   - 台帳にあるのに届くようになった行（または消えた宣言の行）が残っていたら落ちる（直したら同じ回に台帳から消す）。
# 台帳の行は減らすだけにする。行を足して通すことはしない。
#
# 依存は、使わずに捨てる束縛でも作れる（`have _h := 補題 …` の値は項に残る）。そこで同じ環境で、具体版の宣言の本体に、
# 捨てる名前（`_` で始まる名前と、`have _ :`・`obtain ⟨_, …⟩` の名前の無い束縛）の束縛で、定数を含む値を使わずに
# 捨てるものが無いことも確かめる（形は Connection.lean の discardedBindings）。既に在るものは
# lean/discarded-bindings-in-concrete-proofs-ledger.txt に「宣言<TAB>束縛」で一行ずつ載せ、同じく減らすだけにする。
#
# 終了コード 0 = 二つの台帳と一致。1 = 新しく繋がらない宣言・捨てる束縛か、消し忘れた台帳の行がある。
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
cd "$here/../.."

if ! command -v lake >/dev/null 2>&1; then
  if [ -x "$HOME/.elan/bin/lake" ]; then
    PATH="$HOME/.elan/bin:$PATH"
    export PATH
  else
    echo "NG: lake が見つからない（elan を導入し PATH を通すこと）" >&2
    exit 1
  fi
fi

ledger=unconnected-concrete-declarations-ledger.txt
discard_ledger=discarded-bindings-in-concrete-proofs-ledger.txt
work=.lake/connection-to-goal-theorems
dump="$work/unconnected.tsv"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$work"
rm -f "$dump"
node ../structured-latex/tools/list-main-theorem-lean.ts > "$work/main-theorems.tsv"
lake env lean "$here/Connection.lean"
[ -f "$dump" ] || { echo "NG: 依存の書き出しが作られなかった" >&2; exit 1; }

awk -F'\t' '$1 == "UNCONNECTED" { print $2 }' "$dump" | LC_ALL=C sort -u > "$tmp/now.txt"
total="$(awk -F'\t' '$1 == "TOTAL" { print $2 }' "$dump")"
if [ -f "$ledger" ]; then
  { grep -v -e '^#' -e '^$' "$ledger" || true; } | LC_ALL=C sort -u > "$tmp/ledger.txt"
else
  : > "$tmp/ledger.txt"
fi

new="$(LC_ALL=C comm -23 "$tmp/now.txt" "$tmp/ledger.txt")"
stale="$(LC_ALL=C comm -13 "$tmp/now.txt" "$tmp/ledger.txt")"

echo "Ising2DLambda: 数えた具体版の宣言: $total"
echo "Ising2DLambda: 起点の定数: $(awk -F'\t' '$1 == "ROOTS" { print $2 }' "$dump")（通しの定理と、本文の主定理の具体版）"
echo "Ising2DLambda: 起点の依存に入らない具体版の宣言: $(wc -l < "$tmp/now.txt" | tr -d ' ')"
echo "Ising2DLambda: 宣言が一つも起点の依存に入らないモジュール: $(grep -c $'^MODULE_WITHOUT_CONNECTED\t' "$dump" || true)"

status=0
if [ -n "$new" ]; then
  echo "NG: 台帳に無い、起点の依存に入らない具体版の宣言がある:" >&2
  printf '%s\n' "$new" >&2
  echo "宣言のモジュールは $(pwd)/$dump にある。" >&2
  status=1
fi
if [ -n "$stale" ]; then
  echo "NG: 起点の依存に入るようになったか、消えた宣言の台帳の行がある（$ledger から消す）:" >&2
  printf '%s\n' "$stale" >&2
  status=1
fi
[ "$status" -eq 0 ] && echo "OK: 起点の依存に入らない具体版の宣言は台帳と一致する"

awk -F'\t' '$1 == "DISCARDED" { print $2 "\t" $3 }' "$dump" | LC_ALL=C sort -u > "$tmp/discard-now.txt"
if [ -f "$discard_ledger" ]; then
  { grep -v -e '^#' -e '^$' "$discard_ledger" || true; } | LC_ALL=C sort -u > "$tmp/discard-ledger.txt"
else
  : > "$tmp/discard-ledger.txt"
fi
discard_new="$(LC_ALL=C comm -23 "$tmp/discard-now.txt" "$tmp/discard-ledger.txt")"
discard_stale="$(LC_ALL=C comm -13 "$tmp/discard-now.txt" "$tmp/discard-ledger.txt")"
echo "Ising2DLambda: 具体版の本体で、ほかの宣言への依存を作る値を使わずに捨てる束縛: $(wc -l < "$tmp/discard-now.txt" | tr -d ' ')"
discard_status=0
if [ -n "$discard_new" ]; then
  echo "NG: 台帳に無い、使わずに捨てる束縛がある（束縛を消すか、本体で使う。依存を作るために置かない）:" >&2
  printf '%s\n' "$discard_new" >&2
  discard_status=1
fi
if [ -n "$discard_stale" ]; then
  echo "NG: 消えた捨てる束縛の台帳の行がある（$discard_ledger から消す）:" >&2
  printf '%s\n' "$discard_stale" >&2
  discard_status=1
fi
[ "$discard_status" -eq 0 ] && echo "OK: 使わずに捨てる束縛は台帳と一致する"
[ "$discard_status" -eq 0 ] || status=1
exit "$status"
