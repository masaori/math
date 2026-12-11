/-
論文との一対一の突き合わせに使う、具体版の定数の直接依存。
出力は「使う宣言・主張か本体か・使われる宣言」の TSV。
補助補題を越える追跡と本文との照合は別の段階で行う。
-/
import Ising2DLambda
open Lean

-- `moduleNames` は `env.header.moduleNames` を一度だけ読んだもの。`env.header` は読むたびに
-- 数ミリ秒かかるので、定数ごとに読むと依存の書き出しが数十分かかる。
def isProjectConstant (env : Environment) (moduleNames : Array Name) (n : Name) : Bool :=
  match env.getModuleIdxFor? n with
  | none => false
  | some i => (`Ising2DLambda).isPrefixOf moduleNames[i.toNat]!

def isMathlibTheorem (env : Environment) (moduleNames : Array Name) (n : Name) : Bool :=
  match env.getModuleIdxFor? n with
  | none => false
  | some i =>
    if !(`Mathlib).isPrefixOf moduleNames[i.toNat]! then false
    else
      match env.find? n with
      | some (.thmInfo _) => true
      | _ => false

def isConcreteConstant (env : Environment) (moduleNames : Array Name) (n : Name) : Bool :=
  if !isProjectConstant env moduleNames n then false
  else
    let name := n.toString
    (name.toLower.splitOn "necsuf").length == 1

#eval show CoreM Unit from do
  let env ← getEnv
  let moduleNames := env.header.moduleNames
  let out ← IO.FS.Handle.mk
    (System.FilePath.mk ".lake/one-to-one/direct-dependencies.unsorted.tsv") .write
  let roots := (← IO.FS.readFile ".lake/one-to-one/concrete-names.txt").splitOn "\n"
  let mut pending : Array Name := (roots.filter (· != "")).map String.toName |>.toArray
  let mut visited : Std.HashSet Name := {}
  while !pending.isEmpty do
    let n := pending.back!
    pending := pending.pop
    if visited.contains n then continue
    visited := visited.insert n
    unless isConcreteConstant env moduleNames n do continue
    let some ci := env.find? n | throwError "具体版の宣言が Lean 環境にありません: {n}"
    let kind := match ci with
      | .thmInfo _ => "theorem"
      | _ => "other"
    out.putStrLn s!"{n}\tdecl\t{kind}"
    for d in ci.type.getUsedConstants do
      if isProjectConstant env moduleNames d && n != d then
        out.putStrLn s!"{n}\ttype\t{d}"
    if let some value := ci.value? (allowOpaque := true) then
      for d in value.getUsedConstants do
        if isProjectConstant env moduleNames d && n != d then
          out.putStrLn s!"{n}\tvalue\t{d}"
          if isConcreteConstant env moduleNames d then
            if let some (.thmInfo _) := env.find? d then
              pending := pending.push d
        else if isMathlibTheorem env moduleNames d then
          out.putStrLn s!"{n}\tmathlibTheorem\t{d}"
