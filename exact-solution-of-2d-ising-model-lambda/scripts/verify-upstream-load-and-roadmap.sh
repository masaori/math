#!/usr/bin/env bash
# 上流検算の読み込み方と、Onsager 積分へ至る段取りの公開状態を機械で検査する。
#
# 二つのことを一度に確かめる。
#
# 一つ目は、下流の検算が上流の「assertion まで」読み直していないこと。
# 各ディレクトリは construction.sage（再利用する厳密構成）と check.sage
# （観測の出力と assertion）に分かれ、下流は construction.sage だけを読む。
# 上流の check.sage を読むと、検算を一本走らせるだけで先行検算の assertion が
# すべて再実行される。先行検算を握り潰していないことも要るので、
# 読まれる構成の隣に check.sage が残り、それが自分の構成を読んでいることも検査する。
# sagemath/check/ の全ての検算と、そこから読まれる退避先（sagemath/archive/）の構成が対象である。
#
# 二つ目は、平方恒等式から Onsager 積分までの五つの段が、証明の正本（構造化テキスト）と
# 公開している論文 HTML の両方から、この順に読めること。段ごとに、その段を述べるブロックを
# ラベルで決めておき、正本にそのブロックがあること、公開 HTML にそのブロックが同じ題名で
# 載っていること、ブロックが段の順に並んでいることを確かめる。
#
#   bash scripts/verify-upstream-load-and-roadmap.sh              # 正本だけを検査
#   bash scripts/verify-upstream-load-and-roadmap.sh --published  # 公開 HTML も検査（公開先は PUBLISHED_BASE_URL で渡す）
set -uo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$PROJECT_DIR"

check_published=0
for arg in "$@"; do
  case "$arg" in
    --published) check_published=1 ;;
    *) echo "不明な引数: $arg" >&2; exit 2 ;;
  esac
done

failures=0
fail() { printf 'NG: %s\n' "$1"; failures=$((failures + 1)); }
ok() { printf 'OK: %s\n' "$1"; }

# --- 読み込みと、構成／assertion の分離 -------------------------------------------

if python3 sagemath/tools/verify-construction-separation.py "$PROJECT_DIR"; then
  ok "全ての検算は上流の構成だけを読み、構成に assertion が無く、読まれる構成の隣に自分の構成を読む check.sage がある"
else
  fail "読み込みまたは構成／assertion の分離が壊れている"
fi

# --- 段取りが正本と公開物から読めること -----------------------------------------
#
# 段と、その段を述べるブロックのラベル。一つの段を二つのブロックで述べるときは両方を書く。
# 熱力学極限は、分配多項式の両側評価（極限を取る前の可算の側）と、極限を取って密度を
# 積分で表す定理の二つで述べる。後者は Onsager 積分の段の入口も兼ねる。
STAGES="$(cat <<'TABLE'
平方恒等式	claim_determinant_signed_even_subgraph_square
四つの有限トーラス行列式	claim_determinant_square_root_torus_formula
有限 Fourier 分解	claim_dispersion_mode_product
熱力学極限	claim_partition_log_order_bounds theorem_periodic_density_onsager_integral
Onsager 積分	theorem_periodic_density_onsager_integral claim_onsager_hyperbolic_integral_form
TABLE
)"

html=""
if [ "$check_published" -eq 1 ]; then
  if [ -z "${PUBLISHED_BASE_URL:-}" ]; then
    echo "公開先の基底 URL を環境変数 PUBLISHED_BASE_URL で渡す（例: 公開の名前空間の URL。末尾の / は付けない）" >&2
    exit 2
  fi
  PUBLISHED_URL="$PUBLISHED_BASE_URL/ising-lambda/"
  html="$(mktemp)"
  trap 'rm -f "$html"' EXIT
  if ! curl -fsS "$PUBLISHED_URL" -o "$html"; then
    fail "公開している論文 HTML を取得できない: $PUBLISHED_URL"
    html=""
  fi
fi

stage_output="$(STAGES="$STAGES" python3 - "$html" <<'PYTHON'
import glob, html as htmllib, json, os, re, sys

stages = [line.split("\t") for line in os.environ["STAGES"].strip().splitlines()]
stages = [(name, labels.split()) for name, labels in stages]
html_path = sys.argv[1]

# 正本: ラベルを宣言するブロックの id と題名を、宣言の位置とともに引く。
declared = {}
for path in sorted(glob.glob("structured-latex/content/*.ts")):
    lines = open(path, encoding="utf-8").read().split("\n")
    for number, line in enumerate(lines):
        match = re.match(r"(\s*)labels:\s*\[(.*)\]", line)
        if not match:
            continue
        indent = match.group(1)
        block_id = title = None
        for back in range(number - 1, -1, -1):
            previous = lines[back]
            if previous.strip() and not previous.startswith(indent):
                break
            if previous.startswith(indent + "id:") and block_id is None:
                block_id = json.loads(re.match(r'\s*id:\s*("(?:[^"\\]|\\.)*")', previous).group(1))
            title_match = re.match(r'\s*title:\s*\{\s*text:\s*("(?:[^"\\]|\\.)*")', previous)
            if previous.startswith(indent + "title:") and title is None and title_match:
                title = json.loads(title_match.group(1))
        for label in re.findall(r'"([^"]+)"', match.group(2)):
            declared.setdefault(label, []).append((path, number + 1, block_id, title))

page = open(html_path, encoding="utf-8").read() if html_path else None
failures = 0
source_positions, page_positions = [], []
for name, labels in stages:
    for label in labels:
        found = declared.get(label, [])
        if len(found) != 1:
            print("NG: 段「%s」を述べるブロック %s が正本に %d 個ある（1 個であるべき）" % (name, label, len(found)))
            failures += 1
            continue
        path, line, block_id, title = found[0]
        if not block_id or not title:
            print("NG: 段「%s」のブロック %s の id か題名を正本から読めない（%s の %d 行目）" % (name, label, path, line))
            failures += 1
            continue
        source_positions.append(((path, line), name, label))
        print("OK: 段「%s」は正本のブロック %s（%s）が述べる" % (name, label, title))
        if page is None:
            continue
        anchor = page.find('id="blk-%s"' % block_id)
        if anchor < 0:
            print("NG: 段「%s」のブロック %s が公開している論文に無い" % (name, label))
            failures += 1
            continue
        # 見出しは <div class="head">、畳んで載せる補助のブロックでは <summary class="head"> にある。
        head = re.match(r'id="blk-[^"]+">(?:<details[^>]*>)?<(div|summary) class="head">(.*?)</\1>',
                        page[anchor:anchor + 4000], re.S)
        head_text = htmllib.unescape(re.sub(r"<[^>]+>", "", head.group(2))) if head else ""
        if "（%s）" % title not in head_text:
            print("NG: 段「%s」のブロック %s の公開 HTML の見出しに題名「%s」が無い（見出し: %s）"
                  % (name, label, title, head_text))
            failures += 1
            continue
        page_positions.append((anchor, name, label))
        print("OK: 段「%s」のブロック %s は公開している論文に「%s」として載っている" % (name, label, head_text))

for where, positions in (("正本", source_positions), ("公開している論文", page_positions)):
    for earlier, later in zip(positions, positions[1:]):
        if earlier[0] > later[0]:
            print("NG: %sで段「%s」のブロック %s が段「%s」のブロック %s より前にある"
                  % (where, later[1], later[2], earlier[1], earlier[2]))
            failures += 1
if failures == 0:
    print("OK: 五つの段が正本%sに段の順で並んでいる" % ("と公開している論文" if page is not None else ""))
sys.exit(1 if failures else 0)
PYTHON
)"
stage_status=$?
printf '%s\n' "$stage_output"
if [ "$stage_status" -ne 0 ]; then
  stage_failures="$(printf '%s\n' "$stage_output" | grep -c '^NG:')"
  failures=$((failures + (stage_failures > 0 ? stage_failures : 1)))
fi

if [ "$failures" -eq 0 ]; then
  echo "PASS: 上流の読み込み方と段取りの公開状態はどちらも要求どおりである"
  exit 0
fi
echo "FAIL: $failures 件"
exit 1
