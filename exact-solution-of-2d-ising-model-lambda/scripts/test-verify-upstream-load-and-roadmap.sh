#!/usr/bin/env bash
# 構成／assertion の分離の検査そのものが、壊れた形を本当に見つけられるかを確かめる。
#
# 2026-09-05 に起きた事故の回帰試験である。下流の検算が上流の check.sage を読んでいたため、
# 一本の検算を走らせるだけで先行 36 本の assertion が再実行され、自動ループの tick が
# 2700 秒の上限で打ち切られた（終了コード 124）。分離を戻してしまったときに気づけるよう、
# 検査器へ壊れた入力を渡して「NG を出すこと」を確かめる。読み込み先の書き方
# （根からの相対パス、`..`、`.parent.parent`）ごとに確かめる。
#
#   bash scripts/test-verify-upstream-load-and-roadmap.sh
set -uo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
TOOL="$PROJECT_DIR/sagemath/tools/verify-construction-separation.py"

work="$(mktemp -d "${TMPDIR:-/tmp}/verify-construction-separation.XXXXXX")"
trap 'rm -rf "$work"' EXIT

failures=0
expect() {
  local want="$1" name="$2" root="$3"
  local output status
  output="$(python3 "$TOOL" "$root" 2>&1)"; status=$?
  if [ "$status" -eq "$want" ]; then
    printf '✓ %s\n' "$name"
  else
    printf '✗ %s（終了コード %d、期待 %d）\n%s\n' "$name" "$status" "$want" "$output"
    failures=$((failures + 1))
  fi
}

# 上流 upstream（構成と検算）と、それを読む下流 downstream の最小の組。
make_case() {
  local root="$work/$1"
  mkdir -p "$root/sagemath/check/upstream" "$root/sagemath/check/downstream" "$root/sagemath/_shared"
  printf '%s\n' 'def shared_value():' '    return 1' > "$root/sagemath/_shared/defs.sage"
  printf '%s\n' 'VALUE = 1' > "$root/sagemath/check/upstream/construction.sage"
  printf '%s\n' 'load("sagemath/check/upstream/construction.sage")' 'assert VALUE == 1' \
    > "$root/sagemath/check/upstream/check.sage"
  printf '%s\n' 'load("sagemath/check/upstream/construction.sage")' 'assert VALUE == 1' \
    > "$root/sagemath/check/downstream/check.sage"
  echo "$root"
}

downstream() {
  local root="$1"; shift
  printf '%s\n' "$@" > "$root/sagemath/check/downstream/check.sage"
}

# --- 通るべき形 ---------------------------------------------------------------------

root="$(make_case ok)"
expect 0 "根からの相対パスで構成だけを読む形は通る" "$root"

root="$(make_case ok_dotdot)"
downstream "$root" 'import os' \
  "load(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'upstream', 'construction.sage'))" \
  'assert VALUE == 1'
expect 0 "\`..\` で辿って構成だけを読む形は通る" "$root"

root="$(make_case ok_parent)"
downstream "$root" 'from pathlib import Path' \
  'load(str(Path(__file__).resolve().parent.parent / "upstream" / "construction.sage"))' \
  'assert VALUE == 1'
expect 0 "\`.parent.parent\` で辿って構成だけを読む形は通る" "$root"

root="$(make_case ok_shared)"
downstream "$root" 'import os' \
  "load(os.path.join(os.path.dirname(__file__), '..', '..', '_shared', 'defs.sage'))" \
  'assert shared_value() == 1'
expect 0 "共通定義を読む形は通る" "$root"

root="$(make_case ok_unrelated_names)"
downstream "$root" 'load("sagemath/check/upstream/construction.sage")' \
  "rows = {'upstream': 1, 'check.sage': 2}" \
  "for name in ('check_a.sage', 'check_b.sage'):" '    pass' 'assert VALUE == 1'
expect 0 "ディレクトリ名と同じ辞書の鍵や、ファイル名の並びはパスとみなさない" "$root"

root="$(make_case ok_indirect_own_construction)"
printf '%s\n' 'import os' "for name in sorted(os.listdir('.')):" '    pass' \
  "load(os.path.join(os.path.dirname(__file__), 'check_rows.sage'))" \
  > "$root/sagemath/check/upstream/check.sage"
printf '%s\n' "load('sagemath/check/upstream/construction.sage')" 'assert VALUE == 1' \
  > "$root/sagemath/check/upstream/check_rows.sage"
expect 0 "上流の検算が同じディレクトリのファイルを経て自分の構成を読む形は通る" "$root"

root="$(make_case ok_function_assert)"
printf '%s\n' 'def guarded(value):' '    assert value == 1' '    return value' 'VALUE = 1' \
  > "$root/sagemath/check/upstream/construction.sage"
expect 0 "関数の中の assert は構成に残してよい" "$root"

root="$(make_case ok_reinitialised_accumulator)"
printf '%s\n' 'VALUE = 1' 'checked = 0' 'for _ in range(3):' '    checked += 1' \
  > "$root/sagemath/check/upstream/construction.sage"
printf '%s\n' 'load("sagemath/check/upstream/construction.sage")' 'checked = 0' \
  'for _ in range(3):' '    assert VALUE == 1' '    checked += 1' 'assert checked == 3' \
  > "$root/sagemath/check/upstream/check.sage"
expect 0 "累算器を初期化し直していれば通る" "$root"

root="$(make_case ok_archive)"
mkdir -p "$root/sagemath/archive/old"
printf '%s\n' 'OLD = 2' > "$root/sagemath/archive/old/construction.sage"
printf '%s\n' 'load("sagemath/archive/old/construction.sage")' 'assert OLD == 2' \
  > "$root/sagemath/archive/old/check.sage"
downstream "$root" 'load("sagemath/archive/old/construction.sage")' 'assert OLD == 2'
expect 0 "退避先の構成だけを読む形は通る" "$root"

# --- 落ちるべき形 -------------------------------------------------------------------

root="$(make_case reads_upstream_check)"
downstream "$root" 'load("sagemath/check/upstream/check.sage")' 'assert VALUE == 1'
expect 1 "上流の check.sage を読むと落ちる（事故の形）" "$root"

root="$(make_case reads_upstream_prelude_dotdot)"
printf '%s\n' 'VALUE = 1' > "$root/sagemath/check/upstream/_prelude.sage"
downstream "$root" 'import os' \
  "load(os.path.join(os.path.dirname(__file__), '../upstream/_prelude.sage'))" 'assert VALUE == 1'
expect 1 "\`..\` で上流の構成以外のファイルを読むと落ちる" "$root"

root="$(make_case reads_upstream_check_parent)"
downstream "$root" 'from pathlib import Path' \
  'load(str(Path(__file__).resolve().parent.parent / "upstream" / "check.sage"))' 'assert VALUE == 1'
expect 1 "\`.parent.parent\` で上流の check.sage を読むと落ちる" "$root"

root="$(make_case reads_upstream_check_via_variable)"
downstream "$root" 'from pathlib import Path' 'up = Path(__file__).resolve().parent.parent' \
  'load(str(up / "upstream" / "construction.sage"))' 'assert VALUE == 1'
expect 1 "上の階層へ辿るのに行き先を同じ式に書かないと落ちる" "$root"

root="$(make_case reads_fstring_path)"
downstream "$root" 'name = "upstream"' 'load(f"sagemath/check/{name}/construction.sage")' 'assert VALUE == 1'
expect 1 "値の決まらない f 文字列のパスは落ちる" "$root"

root="$(make_case reads_check_root)"
downstream "$root" 'import os' "names = os.listdir('sagemath/check/')" 'assert VALUE == 1'
expect 1 "ディレクトリ名の無い sagemath/check/ は落ちる" "$root"

root="$(make_case reads_missing_construction)"
downstream "$root" 'load("sagemath/check/missing/construction.sage")'
expect 1 "存在しない上流の構成を読むと落ちる" "$root"

root="$(make_case assert_in_construction)"
printf '%s\n' 'VALUE = 1' 'assert VALUE == 1' > "$root/sagemath/check/upstream/construction.sage"
expect 1 "構成に assertion が残っていると落ちる" "$root"

root="$(make_case print_in_construction)"
printf '%s\n' 'VALUE = 1' 'print("PASS")' > "$root/sagemath/check/upstream/construction.sage"
expect 1 "構成に観測の出力が残っていると落ちる" "$root"

root="$(make_case assert_in_construction_loop)"
printf '%s\n' 'VALUE = 1' 'for _ in range(2):' '    assert VALUE == 1' \
  > "$root/sagemath/check/upstream/construction.sage"
expect 1 "構成の関数の外のループに assertion があると落ちる" "$root"

root="$(make_case assert_in_construction_dependency)"
printf '%s\n' 'VALUE = 1' 'assert VALUE == 1' > "$root/sagemath/check/upstream/_prelude.sage"
printf '%s\n' 'import os' "load(os.path.join(os.path.dirname(__file__), '_prelude.sage'))" \
  > "$root/sagemath/check/upstream/construction.sage"
expect 1 "構成が同じディレクトリから読むファイルに assertion があると落ちる" "$root"

root="$(make_case check_removed)"
rm "$root/sagemath/check/upstream/check.sage"
expect 1 "上流の check.sage を消すと落ちる（assertion の握り潰し）" "$root"

root="$(make_case check_ignores_own_construction)"
printf '%s\n' 'VALUE = 1' 'assert VALUE == 1' > "$root/sagemath/check/upstream/check.sage"
expect 1 "上流の check.sage が自分の構成を読まないと落ちる" "$root"

root="$(make_case double_counted_accumulator)"
printf '%s\n' 'VALUE = 1' 'checked = 0' 'for _ in range(3):' '    checked += 1' \
  > "$root/sagemath/check/upstream/construction.sage"
printf '%s\n' 'load("sagemath/check/upstream/construction.sage")' \
  'for _ in range(3):' '    assert VALUE == 1' '    checked += 1' 'assert checked == 3' \
  > "$root/sagemath/check/upstream/check.sage"
expect 1 "累算器を初期化し直していないと落ちる" "$root"

root="$(make_case assert_in_shared)"
printf '%s\n' 'def shared_value():' '    return 1' 'assert shared_value() == 1' \
  > "$root/sagemath/_shared/defs.sage"
expect 1 "共通定義に assertion があると落ちる" "$root"

root="$(make_case reads_archive_check)"
mkdir -p "$root/sagemath/archive/old"
printf '%s\n' 'OLD = 2' > "$root/sagemath/archive/old/construction.sage"
printf '%s\n' 'load("sagemath/archive/old/construction.sage")' 'assert OLD == 2' \
  > "$root/sagemath/archive/old/check.sage"
downstream "$root" 'load("sagemath/archive/old/check.sage")' 'assert OLD == 2'
expect 1 "退避先の check.sage を読むと落ちる" "$root"

root="$(make_case archive_construction_reads_check)"
mkdir -p "$root/sagemath/archive/old"
printf '%s\n' 'load("sagemath/check/upstream/check.sage")' 'OLD = 2' \
  > "$root/sagemath/archive/old/construction.sage"
printf '%s\n' 'load("sagemath/archive/old/construction.sage")' 'assert OLD == 2' \
  > "$root/sagemath/archive/old/check.sage"
downstream "$root" 'load("sagemath/archive/old/construction.sage")' 'assert OLD == 2'
expect 1 "退避先の構成がさらに上流の check.sage を読むと落ちる" "$root"

if [ "$failures" -eq 0 ]; then
  echo "PASS: 検査器は壊れた形を全て検出する"
  exit 0
fi
echo "FAIL: $failures 件"
exit 1
