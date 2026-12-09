#!/usr/bin/env python3
"""全ての検算が、上流のディレクトリから構成（construction.sage）だけを読んでいるかを検査する。

各ディレクトリは

    construction.sage  再利用する厳密構成（関数の外に assert と print を置かない）
    check.sage         観測の出力と assertion（自分の construction.sage を読む）

に分け、ほかのディレクトリ（上流）からは construction.sage だけを読む。上流の check.sage や
その他のファイルを読むと、検算を一本走らせるだけで上流の assertion が全て再実行される
（弧署名の検算では読み込みだけで 13 分かかった）。上流の assertion を握り潰していないことも要るので、
読まれる構成の隣に check.sage が残り、それが自分の構成を読んでいることも検査する。

    python3 sagemath/tools/verify-construction-separation.py <プロジェクトの根>

走査するのは sagemath/check/ の下の全ての .sage と .py と、そこから読まれる sagemath/archive/ の構成である。
読み込み先は実行せずに字句から解く。一つの式の中で隣り合う文字列（`,` と `/` だけで区切られたもの）を
一つのパスとしてつなぎ、次のどれかで行き先を決める。

- `sagemath/check/<名前>/...`・`sagemath/archive/<名前>/...` を含むパス
- `..` で始まるパス（ファイルのディレクトリから辿る）
- 同じ式に `.parent.parent`・`.parents[`・`os.pardir`・`dirname(dirname(` があるときの、その後のパス
  （sagemath/check/ から辿る）

行き先が自分のディレクトリでも sagemath/_shared/ でもなければ上流の参照であり、同じ式の中で
`<名前>/construction.sage` まで書かれていなければならない。上の階層へ辿るのに行き先が同じ式に無いもの、
ディレクトリ名の無い `sagemath/check/` は、行き先を決められないので落とす。

問題があれば行ごとに理由を出力して終了コード 1 を返す。
"""
import ast
import fnmatch
import io
import os
import re
import sys
import tokenize
import warnings

warnings.filterwarnings("ignore", category=SyntaxWarning)

CHECK = os.path.join("sagemath", "check")
ARCHIVE = os.path.join("sagemath", "archive")
SHARED = os.path.join("sagemath", "_shared")
CONSTRUCTION = "construction.sage"
OWN_CHECK = "check.sage"

UPWARD_CODE = re.compile(
    r"\.parent\s*\.\s*parent\b|\.parents\s*\[|\bos\.pardir\b|dirname\s*\(\s*(?:os\.path\.)?dirname\s*\("
)


# --- 字句から読み込み先を解く --------------------------------------------------------


def logical_lines(source):
    """コメントを除いたトークンを、括弧の中の改行をまたいだ論理行ごとに返す。"""
    line, depth = [], 0
    for token in tokenize.generate_tokens(io.StringIO(source).readline):
        if token.type == tokenize.COMMENT:
            continue
        line.append(token)
        if token.type == tokenize.OP and token.string in "([{":
            depth += 1
        elif token.type == tokenize.OP and token.string in ")]}":
            depth -= 1
        elif token.type == tokenize.NEWLINE or (token.type == tokenize.NL and depth == 0):
            yield line
            line = []
    if line:
        yield line


def string_value(token):
    try:
        value = ast.literal_eval(token.string)
    except (ValueError, SyntaxError):
        return None
    return value if isinstance(value, str) else None


def path_runs(line):
    """論理行の中で、一つのパスを組み立てる文字列の並びを (開始位置, つないだパス) で返す。

    文字列をつなぐのは `/` 演算子（Path）と、`join(...)`・`Path(...)`・`joinpath(...)` の引数を区切る `,` である。
    それ以外の `,`（タプルや関数の引数）は並びを切る。隣り合う文字列（暗黙の連結）は一つの文字列にする。
    改行を含む文字列（説明文）はパスとみなさない。f 文字列は値が決まらないので、パスらしい部分を含むときは
    None をパスとして返す。
    """
    fstring_start = getattr(tokenize, "FSTRING_START", None)
    fstring_end = getattr(tokenize, "FSTRING_END", None)
    runs, current, start, pending_separator = [], [], None, False
    joining = []  # 開いている括弧ごとに、中の `,` がパスを区切るか

    def flush():
        nonlocal current, start, pending_separator
        if current:
            runs.append((start, "/".join(current)))
        current, start, pending_separator = [], None, False

    index = 0
    previous_name = None
    while index < len(line):
        token = line[index]
        if fstring_start is not None and token.type == fstring_start:
            depth, text = 0, []
            while index < len(line):
                piece = line[index]
                text.append(piece.string)
                if piece.type == fstring_start:
                    depth += 1
                elif piece.type == fstring_end:
                    depth -= 1
                    if depth == 0:
                        break
                index += 1
            flush()
            if re.search(r"sagemath/(check|archive)|\.\./|/\.\.|/construction\.sage|/check\.sage|/_prelude", "".join(text)):
                runs.append((token.start, None))
            previous_name = None
        elif token.type == tokenize.STRING:
            value = string_value(token)
            if value is None or "\n" in value:
                flush()
            elif current and not pending_separator:
                current[-1] += value
            elif current:
                current.append(value)
                pending_separator = False
            else:
                current, start = [value], token.start
            previous_name = None
        elif token.type == tokenize.OP and token.string == "(":
            flush()
            joining.append(previous_name in ("join", "joinpath", "Path", "PurePath", "PosixPath"))
            previous_name = None
        elif token.type == tokenize.OP and token.string in ")]}":
            flush()
            if joining:
                joining.pop()
            previous_name = None
        elif token.type == tokenize.OP and token.string == "/" and current and not pending_separator:
            pending_separator = True
        elif (token.type == tokenize.OP and token.string == "," and current and not pending_separator
              and joining and joining[-1]):
            pending_separator = True
        elif token.type in (tokenize.NL, tokenize.NEWLINE, tokenize.INDENT, tokenize.DEDENT):
            pass
        else:
            flush()
            if token.type == tokenize.OP and token.string in "[{":
                joining.append(False)
            previous_name = token.string if token.type == tokenize.NAME else None
        index += 1
    flush()
    return runs


def line_code_before(line, position):
    """論理行のうち、位置 position より前の文字列以外のトークンを空白を入れずにつないだもの。"""
    return "".join(
        token.string for token in line
        if token.type != tokenize.STRING and token.start < position
    )


def segments(path):
    return [part for part in path.split("/") if part not in ("", ".")]


class Reference:
    def __init__(self, source, line_number, kind, target, text):
        self.source = source          # 参照を書いたファイル（根からの相対）
        self.line_number = line_number
        self.kind = kind              # "same" / "shared" / "upstream" / "unresolved"
        self.target = target          # 根からの相対パス（決まらなければ None）
        self.text = text              # 報告用の式


_directory_names = {}


def directory_names(base):
    """sagemath/check/ か sagemath/archive/ の直下のディレクトリ名の集合。"""
    if base not in _directory_names:
        _directory_names[base] = (
            {name for name in os.listdir(base) if os.path.isdir(os.path.join(base, name))}
            if os.path.isdir(base) else set())
    return _directory_names[base]


_references = {}


def references_of(path):
    """ファイルの中の、ほかのファイルを指す参照を全て返す。

    上流のディレクトリは、パスの中の名前で特定する（`..` や `.parent.parent` の起点が
    ファイルかディレクトリかに依らないように）。`archive` の直後の名前は sagemath/archive/、
    それ以外は sagemath/check/ のディレクトリとして読む。
    """
    if path in _references:
        return _references[path]
    directory = os.path.dirname(path)
    own = owner_directory(path)
    with open(path, encoding="utf-8") as handle:
        source = handle.read()
    found = []
    known = directory_names(CHECK) | directory_names(ARCHIVE)
    for line in logical_lines(source):
        line_text = " ".join("".join(token.string for token in line).split())
        code = "".join(token.string for token in line if token.type != tokenize.STRING)
        has_upward_code = bool(UPWARD_CODE.search(code))
        resolved_upward = False
        for start, joined in path_runs(line):
            line_number = start[0]
            if joined is None:
                found.append(Reference(path, line_number, "unresolved", None, line_text))
                continue
            parts = segments(joined)
            if not parts:
                continue
            upward = parts[0] == ".." or (has_upward_code and bool(UPWARD_CODE.search(line_code_before(line, start))))

            if "sagemath" in parts:
                tail = parts[parts.index("sagemath"):]
                if len(tail) >= 2 and tail[1] == "_shared":
                    found.append(Reference(path, line_number, "shared", os.path.join(*tail), line_text))
                    resolved_upward = True
                    continue
                if len(tail) < 2 or tail[1] not in ("check", "archive"):
                    continue
                if len(tail) < 3 or any(ch in tail[2] for ch in "*?["):
                    found.append(Reference(path, line_number, "unresolved", None, line_text))
                    continue
                target_path = os.path.join(*tail)
            elif "_shared" in parts:
                found.append(Reference(path, line_number, "shared",
                                       os.path.join(SHARED, *parts[parts.index("_shared") + 1:]), line_text))
                resolved_upward = True
                continue
            else:
                named = [index for index, part in enumerate(parts)
                         if part in known and (index < len(parts) - 1 or upward)]
                if not named:
                    if upward:
                        found.append(Reference(path, line_number, "unresolved", None, line_text))
                    else:
                        # 自分のディレクトリの中のファイル名（または値を作るための断片）
                        found.append(Reference(path, line_number, "same", os.path.join(directory, joined), line_text))
                    continue
                index = named[0]
                base = ARCHIVE if index > 0 and parts[index - 1] == "archive" else CHECK
                target_path = os.path.join(base, *parts[index:])

            owner = owner_directory(target_path)
            resolved_upward = True
            if owner is None:
                found.append(Reference(path, line_number, "unresolved", None, line_text))
            elif owner == own:
                found.append(Reference(path, line_number, "same", target_path, line_text))
            else:
                found.append(Reference(path, line_number, "upstream", target_path, line_text))
        if has_upward_code and not resolved_upward:
            # 上の階層へ辿るのに、行き先が同じ式に書かれていない
            found.append(Reference(path, line[0].start[0], "unresolved", None, line_text))
    _references[path] = found
    return found


def owner_directory(path):
    """sagemath/check/<名前> か sagemath/archive/<名前>。どちらの下でもなければ None。"""
    parts = segments(path)
    for base in (CHECK, ARCHIVE):
        base_parts = segments(base)
        if parts[: len(base_parts)] == base_parts and len(parts) > len(base_parts):
            return os.path.join(*parts[: len(base_parts) + 1])
    return None


def same_directory_closure(start):
    """start から、同じディレクトリの中で読まれうるファイルを辿った全体（start を含む）。"""
    directory = os.path.dirname(start)
    names = set(os.listdir(directory))
    seen, stack = [], [start]
    while stack:
        current = stack.pop()
        if current in seen:
            continue
        seen.append(current)
        for reference in references_of(current):
            if reference.kind != "same":
                continue
            name = os.path.relpath(reference.target, directory)
            if os.sep in name or not name.endswith((".sage", ".py")):
                continue
            matches = fnmatch.filter(names, name) if any(ch in name for ch in "*?[") else (
                [name] if name in names else [])
            for match in matches:
                stack.append(os.path.join(directory, match))
    return seen


# --- 構成の中身 --------------------------------------------------------------------


def toplevel_check_lines(path):
    """関数の外にある assert と print の行番号。構文として読めなければ None。"""
    with open(path, encoding="utf-8") as handle:
        try:
            tree = ast.parse(handle.read())
        except SyntaxError:
            return None
    found = []

    def walk(node):
        for child in ast.iter_child_nodes(node):
            if isinstance(child, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef, ast.Lambda)):
                continue
            if isinstance(child, ast.Assert):
                found.append(child.lineno)
            if (isinstance(child, ast.Call) and isinstance(child.func, ast.Name)
                    and child.func.id == "print"):
                found.append(child.lineno)
            walk(child)

    walk(tree)
    return sorted(found)


def _mutated_names(tree):
    """前の値へ足し込む形で書き換えられる名前（累算器）。"""
    names = set()
    for node in ast.walk(tree):
        if isinstance(node, ast.AugAssign):
            for target in ast.walk(node.target):
                if isinstance(target, ast.Name):
                    names.add(target.id)
        elif (isinstance(node, ast.Attribute) and isinstance(node.value, ast.Name)
              and node.attr in ("append", "update", "add", "setdefault", "extend")):
            names.add(node.value.id)
        elif isinstance(node, ast.Subscript) and isinstance(node.ctx, ast.Store):
            base = node.value
            while isinstance(base, ast.Subscript):
                base = base.value
            if isinstance(base, ast.Name):
                names.add(base.id)
    return names


def _plain_assigned(tree):
    """トップレベルの単純な代入で初期化される名前。"""
    names = set()
    for statement in tree.body:
        if (isinstance(statement, ast.Assign) and len(statement.targets) == 1
                and isinstance(statement.targets[0], ast.Name)):
            names.add(statement.targets[0].id)
    return names


def double_counted_accumulators(construction_path, check_path):
    """構成でも check でも足し込まれるのに、check 側で初期化し直していない累算器。

    構成へ移した文にもとから assert が付いていると、その文は原文のまま check.sage へも
    置く（assertion を減らさないため）。このとき初期化が構成側にしかないと、構成での
    実行ぶんへ check がもう一度足し込み、件数の assert が落ちる
    （実測 2026-09-05: comparisons が 2,436 ではなく 4,872 になった）。
    """
    trees = []
    for path in (construction_path, check_path):
        with open(path, encoding="utf-8") as handle:
            try:
                trees.append(ast.parse(handle.read()))
            except SyntaxError:
                return []
    construction, check = trees
    return sorted(
        _mutated_names(check)
        & _mutated_names(construction)
        & _plain_assigned(construction)
        - _plain_assigned(check)
    )


# --- 検査 --------------------------------------------------------------------------


def files_under(directory):
    for current, _, names in os.walk(directory):
        for name in sorted(names):
            if name.endswith((".sage", ".py")):
                yield os.path.join(current, name)


def verify(root):
    os.chdir(root)
    if not os.path.isdir(CHECK):
        return ["検算のディレクトリが無い: " + CHECK], {}

    problems = []
    upstream_users = {}
    scanned = set()
    queue = list(files_under(CHECK))

    while queue:
        path = queue.pop(0)
        if path in scanned:
            continue
        scanned.add(path)
        try:
            references = references_of(path)
        except (tokenize.TokenError, SyntaxError, IndentationError) as error:
            problems.append("字句として読めない: %s（%s）" % (path, error))
            continue
        for reference in references:
            where = "%s の %d 行目" % (reference.source, reference.line_number)
            if reference.kind == "unresolved":
                problems.append("読み込み先を一つに決められない参照がある: %s: %s" % (where, reference.text))
            elif reference.kind == "upstream":
                if os.path.basename(reference.target) != CONSTRUCTION:
                    problems.append("上流の構成以外を読んでいる: %s -> %s" % (where, reference.target))
                    continue
                upstream_users.setdefault(reference.target, []).append(where)
                if reference.target.startswith(ARCHIVE + os.sep) and os.path.exists(reference.target):
                    # 退避先の構成も、そこから先の読み込みまで検査する
                    queue.extend(same_directory_closure(reference.target))

    for path in files_under(SHARED):
        lines = toplevel_check_lines(path)
        if lines is None:
            problems.append("共通定義を Python の構文として読めない: " + path)
        elif lines:
            problems.append("共通定義に assertion／観測の出力がある: %s の %s 行目"
                            % (path, ", ".join(str(n) for n in lines)))

    for construction, users in sorted(upstream_users.items()):
        directory = os.path.dirname(construction)
        if not os.path.exists(construction):
            problems.append("読まれている構成が無い: %s（%s）" % (construction, users[0]))
            continue
        for path in same_directory_closure(construction):
            lines = toplevel_check_lines(path)
            if lines is None:
                problems.append("構成を Python の構文として読めない（assertion の有無を確かめられない）: " + path)
            elif lines:
                problems.append("構成に assertion／観測の出力が残っている: %s の %s 行目"
                                % (path, ", ".join(str(n) for n in lines)))
        own_check = os.path.join(directory, OWN_CHECK)
        if not os.path.exists(own_check):
            problems.append("構成の隣に検算が無い（assertion が消えている）: " + own_check)
            continue
        if construction not in same_directory_closure(own_check):
            problems.append("検算が自分の構成を読んでいない: " + own_check)
        doubled = double_counted_accumulators(construction, own_check)
        if doubled:
            problems.append("check 側で初期化し直していない累算器がある（二重に足し込む）: %s の %s"
                            % (own_check, "、".join(doubled)))

    print("走査したファイル %d 本、読まれている上流の構成 %d 本、上流を読む箇所 %d"
          % (len(scanned), len(upstream_users), sum(len(v) for v in upstream_users.values())))
    return problems, upstream_users


def main():
    if len(sys.argv) != 2:
        print(__doc__)
        return 2
    problems, _ = verify(sys.argv[1])
    for problem in problems:
        print("NG: " + problem)
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
