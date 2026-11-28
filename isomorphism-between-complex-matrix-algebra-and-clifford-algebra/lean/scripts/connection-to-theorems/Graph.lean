/-
具体版の宣言が全て、本文の定理のどれかの依存に入っているかの検査（`check.sh`）が読む、依存の書き出し。
`check.sh` が `lake env lean` で実行する。ライブラリの一部ではない。どの宣言から辿るかと、届いたかの判定は `connection.ts` が行う。

この論文の到達点は、主定理と系の定理（本文の kind が theorem のブロック）である。通しの定理は一つではないので、
辿る起点は本文の定理のブロックに対応する具体版の宣言の全てとする（対応は docstring に最初に現れる本文のラベルで取る。
`verify-label-correspondence.ts` と同じく、docstring がそのラベルを名指す宣言をそのブロックの宣言とみなす）。

書き出すもの（タブ区切り、一行に一件）:
- `COUNTED  <宣言>  <モジュール>`: 数える具体版の宣言。分類は分離の検査
  （リポジトリ直下 `scripts/lean-concrete-necsuf-separation/Separation.lean.in`）と同じで、必要十分版
  （モジュール名か宣言の名前に `NecSuf` の成分を持つ）と導出（モジュール名の最後の成分が `FromNecSuf` で終わる、
  または名前の最後の成分に `necSuf` を含む）と、本文から退避した経路の置き場（モジュール名に `RoutesNotAdopted` の成分を持つ）を除く。
- `EDGE  <宣言>  <使う宣言>`: 宣言の主張・本体・帰納型の構成子が使う、ライブラリの宣言。
- `DOC  <宣言>  <docstring>`: docstring を持つ具体版の宣言（タブと改行は空白に替える）。

`.eq_1`・`._proof_1`・`.match_1` のような自動生成の定数と、構成子・射影は、それを生んだ宣言の側に数える
（複素行列版イジングの論文の `scripts/connection-to-final-theorem/Connection.lean` と同じ戻し方）。強制のインスタンスは数えない。
たどる道は必要十分版・導出の定数も通る。分離の台帳が空なので、具体版から導出・必要十分版への依存は無く、
「具体版の宣言が全て、具体版だけを通って定理に届く」が成り立つ。
-/
import CliffordMatrixIsomorphism
open Lean

def userName (n : Name) : Name := (privateToUserName? n).getD n

/-- 親の名前を環境で引く。private の宣言から生まれた match の式などは、親が private の接頭辞付きの名前では
見つからず公開名で在ることがあるので、両方を引く。 -/
def findParent (env : Environment) (p : Name) : Option Name :=
  if env.contains p then some p
  else match privateToUserName? p with
    | some u => if env.contains u then some u else none
    | none => none

/-- 数字と `_` だけからなり、数字で始まり数字で終わるか（`1`・`1_1`）。 -/
def isDigits (s : String) : Bool :=
  !s.isEmpty && s.all (fun c => c.isDigit || c == '_') && s.front.isDigit && s.back.isDigit

/-- `eq_1`・`match_2`・`match_1_1`・`proof_3` のような番号付きの自動生成の名前か。 -/
def numberedGenerated (s : String) : Bool :=
  ["eq_", "match_", "proof_"].any fun pre => s.startsWith pre && isDigits (s.drop pre.length).toString

/-- 自動生成の定数・構成子・射影を、それを生んだ宣言へ戻す。
ユーザーの宣言を畳まないよう、名前の形だけでなく親の種類も見る。帰納型の付属物（`rec` など）は親が帰納型のとき、
`inj`・`injEq`・`sizeOf_spec`・`noConfusion`・`elim`（構成子ごとに自動で作られる `PauliLabel.x.elim` の類）は親が構成子のときだけ畳む。`ext`・`ext_iff` は手で書いた定理と見分けられないので畳まない。 -/
partial def rootDecl (env : Environment) (n : Name) : Name :=
  match env.find? n with
  | some (.ctorInfo c) => rootDecl env c.induct
  | _ =>
    if let some info := env.getProjectionFnInfo? n then
      match env.find? info.ctorName with
      | some (.ctorInfo c) => rootDecl env c.induct
      | _ => n
    else
      match n with
      | .str p s =>
        match findParent env p with
        | none => n
        | some q =>
          let parentIsInductive := match env.find? q with
            | some (.inductInfo _) => true
            | _ => false
          let parentIsCtor := match env.find? q with
            | some (.ctorInfo _) => true
            | _ => false
          let generated := s.startsWith "_" || numberedGenerated s ||
            s == "eq_def" || s == "eq_unfold" || s == "splitter" || s == "congr_simp" ||
            (parentIsCtor && (s == "inj" || s == "injEq" || s == "sizeOf_spec" || s == "noConfusion" || s == "elim")) ||
            (parentIsInductive && ["casesOn", "recOn", "rec", "noConfusion", "noConfusionType",
              "ctorIdx", "below", "brecOn", "ibelow", "binductionOn",
              "ofNat", "toCtorIdx", "ctorElim", "ctorElimType", "ofNat_ctorIdx"].contains s)
          if generated then rootDecl env q else n
      | _ => n

/-- 型の結論が `Coe` の類の型クラスであるインスタンスか。強制はエラボレーションで中身へ展開され、使った側の項に
インスタンスの名前が残らないので、依存をたどっても届かない。数える宣言から外す。 -/
def isCoercionInstance (ci : ConstantInfo) : Bool :=
  match ci.type.getForallBody.getAppFn.constName? with
  | some c => [``Coe, ``CoeOut, ``CoeTail, ``CoeHead, ``CoeHTCT, ``CoeTC, ``CoeOTC, ``CoeHTC,
      ``CoeSort, ``CoeFun, ``CoeDep, ``CoeT].contains c
  | none => false

def hasComponent (n : Name) (c : String) : Bool :=
  n.components.any fun x => x.toString == c

def isLibraryModule (m : Name) : Bool := (`CliffordMatrixIsomorphism).isPrefixOf m

/-- 具体版で、本文から退避した経路の置き場（`RoutesNotAdopted`）でないモジュールか。 -/
def countedModule (m : Name) : Bool :=
  isLibraryModule m && !hasComponent m "NecSuf" && !m.getString!.endsWith "FromNecSuf" &&
    !hasComponent m "RoutesNotAdopted"

/-- 宣言の名前が必要十分版か導出のものか。 -/
def necSufOrDerivationName (u : Name) : Bool :=
  hasComponent u "NecSuf" ||
    match u with
    | .str _ last => (last.toLower.splitOn "necsuf").length > 1
    | _ => false

def usedConstants (ci : ConstantInfo) : Array Name :=
  ci.type.getUsedConstants ++ match ci with
    | .inductInfo i => i.ctors.toArray
    | _ => match ci.value? (allowOpaque := true) with
      | some v => v.getUsedConstants
      | none => #[]

#eval show CoreM Unit from do
  let env ← getEnv
  let moduleNames := env.header.moduleNames
  let libraryModules : Array Bool := moduleNames.map isLibraryModule
  let countedModules : Array Bool := moduleNames.map countedModule
  let inLibrary (n : Name) : Bool :=
    match env.getModuleIdxFor? n with
    | some idx => libraryModules[idx.toNat]!
    | none => false
  let out ← IO.FS.Handle.mk (System.FilePath.mk ".lake/connection-to-theorems/graph.tsv") .write
  let mut edges : Std.HashMap Name (Std.HashSet Name) := {}
  let mut counted : Std.HashMap Name Name := {}
  for (n, ci) in env.constants.toList do
    unless inLibrary n do continue
    let r := rootDecl env n
    let mut s := edges.getD r {}
    for d in usedConstants ci do
      if inLibrary d then
        let dr := rootDecl env d
        if dr != r then s := s.insert dr
    edges := edges.insert r s
    if isCoercionInstance ci then continue
    let some ridx := env.getModuleIdxFor? r | continue
    unless countedModules[ridx.toNat]! do continue
    if necSufOrDerivationName (userName r) then continue
    counted := counted.insert r moduleNames[ridx.toNat]!
  for (r, m) in counted.toList do
    out.putStrLn s!"COUNTED\t{userName r}\t{m}"
    let doc ← findDocString? env r
    if let some d := doc then
      out.putStrLn s!"DOC\t{userName r}\t{(d.replace "\t" " ").replace "\n" " "}"
  for (r, s) in edges.toList do
    for d in s.toList do
      out.putStrLn s!"EDGE\t{userName r}\t{userName d}"
