/-
具体版の宣言が、起点の定理の依存に入っているかの検査が読む、依存の書き出し。
`check.sh` が `lake env lean` で実行する。ライブラリの一部ではない。

起点は二種類ある。通しの定理 `Ising2DLambda.RealEscape.goalTheorems`（到達点の四つを仮定の無い一つの主張として述べる定理。
`scripts/check-no-sorry.sh` が登録する）と、本文で主定理（`standing: "mainTheorem"`）を宣言した全てのブロックの具体版である。
主定理の具体版は、`check.sh` が本文から書き出した `.lake/connection-to-goal-theorems/main-theorems.tsv`
（一行に「ブロックの id<TAB>欄 `lean:` の名前」）のうち、下の分類で具体版に数える名前である。名前をここに手で並べない
（主定理の印を足し引きすれば起点も変わる）。README の章立ては到達点の四つが引かない章も論文の一部とし、主定理だけを
順に読めば論文全体の主張が追えるように選んでいるので、それらの章の Lean も主定理から届くかで見る。
起点の主張と証明から、Ising2DLambda の定数の主張・本体・帰納型の構成子を推移的にたどり、届いた定数を集める。
mathlib の定数は Ising2DLambda の定数を使わないので、たどるのは Ising2DLambda のモジュールの定数だけでよい。

数える宣言は具体版のものだけである。分類は分離の検査
（リポジトリ直下 `scripts/lean-concrete-necsuf-separation/Separation.lean.in`）と同じで、必要十分版
（モジュール名か宣言の名前に `NecSuf` の成分を持つ）と導出（モジュール名の最後の成分が `FromNecSuf` で終わる、
または名前の最後の成分に `necSuf` を含む）を除く。本文から退避した経路の Lean は `lean/archive/` にあり、
ライブラリに入らないので、ここには現れない。

`.eq_1`・`._proof_1`・`.match_1` のような自動生成の定数と、構成子・射影は、それを生んだ宣言の側に数える。
親の宣言かそれから生まれた定数のどれかに届けば、その宣言は届いたとみなす。強制のインスタンスは数えない（`isCoercionInstance`）。

たどる道は、数えないモジュール（必要十分版・導出）の定数も通る。導出を経てしか使われない具体版も
届いたと数えるが、分離の検査の台帳が空なら具体版から導出・必要十分版への依存は無いので、
「具体版の宣言が全て、具体版だけを通って起点に届く」は、この検査の台帳と分離の台帳がともに空のとき成り立つ。

書き出すもの（タブ区切り、一行に一件）: `UNCONNECTED  <宣言>  <モジュール>`、
数えた宣言のどれも届かないモジュールの `MODULE_WITHOUT_CONNECTED  <モジュール>`、
数える宣言とそれから生まれた定数の本体で、使わずに捨てる束縛の `DISCARDED  <宣言>  <形と束縛の名前>  <モジュール>`
（`discardedBindings`。捨てる束縛の値も依存に数えられるので、依存を作るために置いたものを見つける）、
起点の数の `ROOTS  <起点の定数の数>`、最後に `TOTAL  <数えた具体版の宣言の数>`。
-/
import Ising2DLambda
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
`inj`・`injEq`・`sizeOf_spec`・`noConfusion`・`elim`（構成子ごとの除去子）は親が構成子のときだけ畳む。`ext`・`ext_iff` は手で書いた定理と見分けられないので畳まない。 -/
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

def isIsingModule (m : Name) : Bool := (`Ising2DLambda).isPrefixOf m

/-- 具体版のモジュールか（必要十分版でも導出でもない）。 -/
def countedModule (m : Name) : Bool :=
  isIsingModule m && !hasComponent m "NecSuf" && !m.getString!.endsWith "FromNecSuf"

/-- 宣言の名前が必要十分版か導出のものか。 -/
def necSufOrDerivationName (u : Name) : Bool :=
  hasComponent u "NecSuf" ||
    match u with
    | .str _ last => (last.toLower.splitOn "necsuf").length > 1
    | _ => false

/-- 捨てる名前か。`_` で始まる名前（`have _h`・`obtain ⟨_h, …⟩`）と、`_` から作られて名前で引けない名前
（`have _ :`・`obtain ⟨_, …⟩`。マクロのスコープを持つ）。 -/
def discardName (n : Name) : Bool :=
  n.hasMacroScopes ||
    match n.eraseMacroScopes with
    | .str _ s => s.startsWith "_"
    | _ => false

/-- 項の中の、捨てる名前の束縛で、本体がその束縛を使わないもの。束縛の値は項に残るので、値が使う定数は
宣言の依存に数えられるが、主張の証明には効いていない。数えるのは、捨てる値が Ising2DLambda のほかの宣言への依存を作るもの
（`mentions` が真のもの。`discardedValueUsesIsing`）だけである。mathlib の定理だけを使う値や束縛した変数だけの値は、繋がりにも一対一にも数える
依存を作らない（本文の証明が使わない段を書き、具体版が一対一にそれを写したものもある）。見るのは三つの形である。
`have`・`let`（`letE`）、`fun` をすぐ値に当てたもの（β 簡約できる適用）、帰納型の `casesOn`（`obtain`・`rcases`）で
動機が分解する対象に依らず、全ての場合の全てのフィールドが捨てる名前で使われないもの。
`omega`・`simp` などが仮定として使った束縛は、本体（補助の証明 `_proof_N` への引数を含む）に現れるので数えない。 -/
partial def discardedBindings (env : Environment) (mentions : Expr → Bool) (e : Expr) :
    StateM (Std.HashSet Expr × Array (String × String)) Unit := do
  -- 証明の項は部分項を共有するので、一度見た部分項は見ない（見ないと共有の数だけ指数的に増える）。
  if (← get).1.contains e then return
  modify fun (seen, acc) => (seen.insert e, acc)
  let push (kind : String) (n : String) : StateM (Std.HashSet Expr × Array (String × String)) Unit :=
    modify fun (seen, acc) => (seen, acc.push (kind, n))
  match e with
  | .letE n t v b _ =>
    if discardName n && !b.hasLooseBVar 0 && mentions v then push "have" (toString n.eraseMacroScopes)
    discardedBindings env mentions t
    discardedBindings env mentions v
    discardedBindings env mentions b
  | .app .. =>
    let fn := e.getAppFn
    let args := e.getAppArgs
    if let .lam n _ b _ := fn then
      if discardName n && !b.hasLooseBVar 0 && args.size > 0 && mentions args[0]! then
        push "fun" (toString n.eraseMacroScopes)
    if let some names := casesOnDiscards fn args then push "casesOn" names
    discardedBindings env mentions fn
    for x in args do
      discardedBindings env mentions x
  | .lam _ t b _ => discardedBindings env mentions t; discardedBindings env mentions b
  | .forallE _ t b _ => discardedBindings env mentions t; discardedBindings env mentions b
  | .mdata _ b => discardedBindings env mentions b
  | .proj _ _ b => discardedBindings env mentions b
  | _ => pure ()
where
  /-- `I.casesOn` の適用で、全ての場合のフィールドが捨てる名前で使われないなら、フィールドの名前を `,` でつないで返す。 -/
  casesOnDiscards (fn : Expr) (args : Array Expr) : Option String := do
    let .const (.str ind "casesOn") _ := fn | none
    let some (.inductInfo iv) := env.find? ind | none
    let motivePos := iv.numParams
    let majorPos := iv.numParams + 1 + iv.numIndices
    let minorsStart := majorPos + 1
    guard (args.size ≥ minorsStart + iv.ctors.length)
    guard (mentions args[majorPos]!)
    -- 動機が分解する対象に依るなら（`rfl` の置き換えなど）、場合分けは型を変えるので数えない。
    let mut motive := args[motivePos]!
    for _ in [0:iv.numIndices + 1] do
      let .lam _ _ b _ := motive | none
      motive := b
    for j in [0:iv.numIndices + 1] do
      guard (!motive.hasLooseBVar j)
    let mut names : Array Name := #[]
    for i in [0:iv.ctors.length] do
      let some (.ctorInfo cv) := env.find? iv.ctors[i]! | none
      let mut minor := args[minorsStart + i]!
      let mut binders : Array Name := #[]
      for _ in [0:cv.numFields] do
        let .lam n _ b _ := minor | none
        binders := binders.push n
        minor := b
      -- 本体が使うフィールドがあれば、場合分けは効いている。
      for j in [0:cv.numFields] do
        guard (!minor.hasLooseBVar j)
      for n in binders do
        guard (discardName n)
      names := names ++ binders.map Name.eraseMacroScopes
    guard (names.size > 0)
    return ", ".intercalate (names.toList.map toString)

/-- 捨てる値が、ほかの Ising2DLambda の宣言への依存を作るか。値の中の Ising2DLambda の定理（宣言 `r` から生まれた
定数を除く）か、値の頭の Ising2DLambda の定数を数える。値の型の引数に現れる定義（`Qbar` など）は、捨てなくても値の型として
現れるので数えない。宣言 `r` から生まれた補助の証明（`have _h : P := by simp [補題]` は `r._proof_N` になる）は、その本体を同じ規則で見る。 -/
partial def discardedValueUsesIsing (env : Environment) (inIsing : Name → Bool) (r : Name) (x : Expr) : Bool :=
  let isTheorem (c : Name) : Bool := match env.find? c with
    | some (.thmInfo _) => true
    | _ => false
  let headUses := match x.consumeMData.getAppFn with
    | .const c _ => inIsing c && rootDecl env c != r
    | _ => false
  headUses || (x.find? fun y => match y with
    | .const c _ =>
      inIsing c &&
        if rootDecl env c != r then isTheorem c
        else c != r && match env.find? c with
          | some (.thmInfo t) => discardedValueUsesIsing env inIsing r t.value
          | _ => false
    | _ => false).isSome

def usedConstants (ci : ConstantInfo) : Array Name :=
  ci.type.getUsedConstants ++ match ci with
    | .inductInfo i => i.ctors.toArray
    | _ => match ci.value? (allowOpaque := true) with
      | some v => v.getUsedConstants
      | none => #[]

#eval show CoreM Unit from do
  let env ← getEnv
  let finalTheorem := `Ising2DLambda.RealEscape.goalTheorems
  unless (env.find? finalTheorem).isSome do
    throwError "通しの定理 {finalTheorem} が無い"
  -- モジュールの番号ごとの判定を先に作る（定数ごとにモジュール名を引くと遅い）。
  let moduleNames := env.header.moduleNames
  let isingModules : Array Bool := moduleNames.map isIsingModule
  let countedModules : Array Bool := moduleNames.map countedModule
  let inIsing (n : Name) : Bool :=
    match env.getModuleIdxFor? n with
    | some idx => isingModules[idx.toNat]!
    | none => false
  -- 本文の主定理の欄 `lean:` から、具体版に数える名前を起点に足す。
  let rows ← IO.FS.lines (System.FilePath.mk ".lake/connection-to-goal-theorems/main-theorems.tsv")
  let mut roots : Array Name := #[finalTheorem]
  let mut blocksWithRoot : Std.HashSet String := {}
  let mut blocks : Std.HashSet String := {}
  for row in rows do
    if row.isEmpty then continue
    let some (block, nameText) := (match row.splitOn "\t" with
      | [b, t] => some (b, t)
      | _ => none) | throwError "main-theorems.tsv の行の形が違う: {row}"
    blocks := blocks.insert block
    let n := nameText.toName
    unless (env.find? n).isSome do
      throwError "主定理 {block} の欄 lean の {n} が Lean の環境に無い"
    let some idx := env.getModuleIdxFor? n | continue
    unless countedModules[idx.toNat]! do continue
    if necSufOrDerivationName n then continue
    roots := roots.push n
    blocksWithRoot := blocksWithRoot.insert block
  for b in blocks.toList do
    unless blocksWithRoot.contains b do
      throwError "主定理 {b} の欄 lean に具体版の名前が無い"
  -- 起点から Ising2DLambda の定数を推移的にたどる。
  let mut reached : Std.HashSet Name := {}
  let mut stack : Array Name := roots
  while h : stack.size > 0 do
    let n := stack[stack.size - 1]
    stack := stack.pop
    if reached.contains n then continue
    reached := reached.insert n
    let some ci := env.find? n | continue
    for d in usedConstants ci do
      if inIsing d && !reached.contains d then
        stack := stack.push d
  let reachedRoots : Std.HashSet Name :=
    reached.fold (init := {}) fun s n => s.insert (rootDecl env n)
  -- 数える具体版の宣言（親の宣言だけ）を集め、届かなかったものを書き出す。
  let mut counted : Std.HashMap Name Name := {}
  for (n, ci) in env.constants.toList do
    unless inIsing n do continue
    if isCoercionInstance ci then continue
    let r := rootDecl env n
    let some ridx := env.getModuleIdxFor? r | continue
    unless countedModules[ridx.toNat]! do continue
    let m := moduleNames[ridx.toNat]!
    if necSufOrDerivationName (userName r) then continue
    counted := counted.insert r m
  let out ← IO.FS.Handle.mk (System.FilePath.mk ".lake/connection-to-goal-theorems/unconnected.tsv") .write
  -- 数える具体版の宣言と、それから生まれた定数（`_proof_N` など）の本体の、捨てる名前の束縛を書き出す。
  for (n, ci) in env.constants.toList do
    unless inIsing n do continue
    let r := rootDecl env n
    let some m := counted.get? r | continue
    let some v := ci.value? (allowOpaque := true) | continue
    let ((), (_, found)) := (discardedBindings env (discardedValueUsesIsing env inIsing r) v).run ({}, #[])
    for (kind, b) in found do
      out.putStrLn s!"DISCARDED\t{userName r}\t{kind} {b}\t{m}"
  let mut modulesWithReached : Std.HashSet Name := {}
  let mut modules : Std.HashSet Name := {}
  for (r, m) in counted.toList do
    modules := modules.insert m
    if reachedRoots.contains r then
      modulesWithReached := modulesWithReached.insert m
    else
      out.putStrLn s!"UNCONNECTED\t{userName r}\t{m}"
  for m in modules.toList do
    unless modulesWithReached.contains m do
      out.putStrLn s!"MODULE_WITHOUT_CONNECTED\t{m}"
  out.putStrLn s!"ROOTS\t{roots.size}"
  out.putStrLn s!"TOTAL\t{counted.size}"
