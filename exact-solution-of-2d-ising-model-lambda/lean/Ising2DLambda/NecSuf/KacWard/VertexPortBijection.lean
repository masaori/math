import Mathlib

namespace Ising2DLambda.NecSuf.KacWard

/-- 写像 `f : A → B × C` が全単射なら、第一成分を `b` に固定した繊維から第二成分への写像も全単射である。
`hf` の単射性は繊維の上の単射性に、全射性は繊維の上の全射性に要る（どちらを外しても結論の対応する半分が崩れる）。 -/
theorem fiber_bijective {A B C : Type*} (f : A → B × C)
    (hf : Function.Bijective f) (b : B) :
    Function.Bijective
      (fun x : {a : A // (f a).1 = b} => (f x.1).2) := by
  constructor
  · intro x y h
    apply Subtype.ext
    apply hf.1
    apply Prod.ext
    · exact x.2.trans y.2.symm
    · exact h
  · intro c
    obtain ⟨a, ha⟩ := hf.2 (b, c)
    exact ⟨⟨a, congrArg Prod.fst ha⟩, congrArg Prod.snd ha⟩

/-- 第一成分を `b` に固定し、さらに `P` で選んだ元の上で、第二成分への写像は像への全単射である。
像を「選んだ元の第二成分」の集合に取るので全射性は要らず、`hf` は単射性だけを使う
（単射でなければ、同じ第二成分を持つ二つの選んだ元を区別できない）。 -/
theorem selected_fiber_bijective {A B C : Type*} (f : A → B × C)
    (hf : Function.Injective f) (b : B) (P : A → Prop) :
    Set.BijOn (fun a => (f a).2)
      {a | (f a).1 = b ∧ P a}
      {c | ∃ a, (f a).1 = b ∧ P a ∧ (f a).2 = c} := by
  constructor
  · intro a ha
    exact ⟨a, ha.1, ha.2, rfl⟩
  constructor
  · intro a ha a' ha' h
    apply hf
    exact Prod.ext (ha.1.trans ha'.1.symm) h
  · intro c hc
    obtain ⟨a, hb, hp, hdir⟩ := hc
    exact ⟨a, ⟨hb, hp⟩, hdir⟩

end Ising2DLambda.NecSuf.KacWard
