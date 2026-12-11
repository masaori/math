/-
章「有限系の自由エントロピー」の具体版（人手証明と 1 対 1 に対応させる）。

人手証明の正本は `structured-latex/content/main-text.ts`。
このファイルは人手証明の定義 4 件をそのまま Lean の定義へ写したものである。

  人手証明のラベル              このファイル
  def_prime_exponent            primeExponent
  def_log_order_group           LogOrderGroup / generator
  def_rational_log              rationalExponent / logNat / logRat
  def_finite_free_entropy       freeEntropy

住処: 人手証明のこれらのブロックは可算側（ℕ / ℤ / Λ）を宣言している。
したがってここに ℝ / ℂ は現れない。Λ は素数から ℤ への有限台の写像として書く
（`Nat.Primes →₀ ℤ`。有限台であることが `Finsupp` そのものである）。
`log` は級数でも実対数でもなく素因数分解である。素因数分解の指数は、本文どおり、算術の基本定理による
表示 `n = ∏ p_i^{e_i}` の指数として定める。算術の基本定理（表示の存在と、並べ方を除いた一意性）は
本文が一般論として定義せずに用いるもので、それを mathlib の `Nat.factorization` から取り出すのは
`fundamentalTheoremOfArithmetic_exists` と `fundamentalTheoremOfArithmetic_unique` の二つだけである。
-/
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Polynomial.AlgebraMap
import Ising2DLambda.PartitionPolynomial.Basic

namespace Ising2DLambda.FreeEntropy

open Finset

/-- `def_prime_exponent` の表示 `n = ∏_{i=1}^{k} p_i^{e_i}`。相異なる素数の有限集合 `S`（`p_1,…,p_k`）と、
`S` の各素数の 1 以上の指数 `e`。 -/
def IsPrimePowerProductRepresentation (n : ℕ) (S : Finset Nat.Primes) (e : Nat.Primes → ℕ) : Prop :=
  (∀ p ∈ S, 1 ≤ e p) ∧ n = ∏ p ∈ S, (p : ℕ) ^ e p

/-- 算術の基本定理の存在の側（本文が一般論として定義せずに用いる）。1 以上の整数は、相異なる有限個の
素数の 1 以上の冪の積として書ける。 -/
theorem fundamentalTheoremOfArithmetic_exists (n : ℕ) (hn : n ≠ 0) :
    ∃ (S : Finset Nat.Primes) (e : Nat.Primes → ℕ), IsPrimePowerProductRepresentation n S e := by
  classical
  refine ⟨n.primeFactors.subtype Nat.Prime, fun p => n.factorization p, ?_, ?_⟩
  · intro p hp
    have hp' : (p : ℕ) ∈ n.primeFactors := Finset.mem_subtype.mp hp
    rw [← Nat.support_factorization, Finsupp.mem_support_iff] at hp'
    exact Nat.one_le_iff_ne_zero.mpr hp'
  · have h1 := Finset.prod_subtype_eq_prod_filter (s := n.primeFactors)
      (fun p : ℕ => p ^ n.factorization p) (p := Nat.Prime)
    rw [Finset.filter_true_of_mem (fun p hp => Nat.prime_of_mem_primeFactors hp),
      ← Nat.support_factorization] at h1
    exact (Nat.prod_factorization_pow_eq_self hn).symm.trans h1.symm

/-- 算術の基本定理の一意性の側（本文が一般論として定義せずに用いる）。同じ整数の二つの表示は、
素数の集合も各素数の指数も一致する。 -/
theorem fundamentalTheoremOfArithmetic_unique {n : ℕ} {S S' : Finset Nat.Primes}
    {e e' : Nat.Primes → ℕ} (h : IsPrimePowerProductRepresentation n S e)
    (h' : IsPrimePowerProductRepresentation n S' e') :
    S = S' ∧ ∀ p ∈ S, e p = e' p := by
  classical
  -- 表示の積を mathlib の素因数分解の各素数で読む。
  have hread : ∀ {T : Finset Nat.Primes} {f : Nat.Primes → ℕ},
      IsPrimePowerProductRepresentation n T f → ∀ q : Nat.Primes,
        n.factorization q = if q ∈ T then f q else 0 := by
    intro T f hT q
    rw [hT.2, Nat.factorization_prod (fun p _ => pow_ne_zero _ p.property.ne_zero),
      Finsupp.finsetSum_apply]
    have hterm : ∀ p ∈ T, ((p : ℕ) ^ f p).factorization q = if p = q then f p else 0 := by
      intro p _
      rw [p.property.factorization_pow, Finsupp.single_apply]
      by_cases hpq : p = q
      · subst hpq; simp
      · have hcoe : (p : ℕ) ≠ (q : ℕ) := fun he => hpq (Subtype.ext he)
        simp [hpq, hcoe]
    rw [Finset.sum_congr rfl hterm, Finset.sum_ite_eq']
  have hval := hread h
  have hval' := hread h'
  have hmem : ∀ p, p ∈ S ↔ p ∈ S' := by
    intro p
    have hp := hval p
    rw [hval' p] at hp
    constructor
    · intro hpS
      by_contra hpS'
      rw [if_pos hpS, if_neg hpS'] at hp
      have := h.1 p hpS
      omega
    · intro hpS'
      by_contra hpS
      rw [if_pos hpS', if_neg hpS] at hp
      have := h'.1 p hpS'
      omega
  refine ⟨Finset.ext hmem, fun p hp => ?_⟩
  have hpv := hval p
  rw [hval' p, if_pos ((hmem p).mp hp), if_pos hp] at hpv
  exact hpv.symm

/-- 1 以上の整数 `n` について、算術の基本定理の存在の側で選んだ表示の素数の集合 `{p_1,…,p_k}`
（`n = 0` には空集合を置く。本文の定義は 1 以上の整数だけを扱う）。 -/
noncomputable def primeFactorSet (n : ℕ) : Finset Nat.Primes :=
  if hn : n = 0 then ∅ else Classical.choose (fundamentalTheoremOfArithmetic_exists n hn)

/-- 同じ表示の指数 `e_i`。 -/
noncomputable def primeFactorExponents (n : ℕ) : Nat.Primes → ℕ :=
  if hn : n = 0 then fun _ => 0
  else Classical.choose (Classical.choose_spec (fundamentalTheoremOfArithmetic_exists n hn))

/-- 選んだ集合と指数は `n` の表示である。 -/
lemma primeFactor_representation {n : ℕ} (hn : n ≠ 0) :
    IsPrimePowerProductRepresentation n (primeFactorSet n) (primeFactorExponents n) := by
  unfold primeFactorSet primeFactorExponents
  rw [dif_neg hn, dif_neg hn]
  exact Classical.choose_spec (Classical.choose_spec (fundamentalTheoremOfArithmetic_exists n hn))

/-- `def_prime_exponent`。1 以上の整数 `n` における素数 `p` の指数 `v_p(n) ∈ ℕ`。
表示 `n = ∏ p_i^{e_i}` について、ある `i` で `p = p_i` なら `e_i`、どの `i` でも `p ≠ p_i` なら `0`。 -/
noncomputable def primeExponent (p : Nat.Primes) (n : ℕ) : ℕ :=
  if p ∈ primeFactorSet n then primeFactorExponents n p else 0

/-- `def_prime_exponent` の「`v_p(n)` は表示の取り方によらない」。任意の表示から指数を読める。 -/
lemma primeExponent_eq_of_representation {n : ℕ} {S : Finset Nat.Primes} {e : Nat.Primes → ℕ}
    (h : IsPrimePowerProductRepresentation n S e) (p : Nat.Primes) :
    primeExponent p n = if p ∈ S then e p else 0 := by
  have hn : n ≠ 0 := by
    rw [h.2]
    exact Finset.prod_ne_zero_iff.mpr (fun q _ => pow_ne_zero _ q.property.ne_zero)
  obtain ⟨hS, he⟩ := fundamentalTheoremOfArithmetic_unique (primeFactor_representation hn) h
  unfold primeExponent
  by_cases hp : p ∈ S
  · have hp' : p ∈ primeFactorSet n := by rw [hS]; exact hp
    rw [if_pos hp', if_pos hp]
    exact he p hp'
  · have hp' : p ∉ primeFactorSet n := by rw [hS]; exact hp
    rw [if_neg hp', if_neg hp]

/-- `def_prime_exponent` の「`v_p(n) ≠ 0` となる素数は `p_1,…,p_k` のいずれか」とその逆
（表示の指数は 1 以上なので、`p_i` では `v_p(n) ≠ 0`）。 -/
lemma primeExponent_ne_zero_iff {n : ℕ} (hn : n ≠ 0) (p : Nat.Primes) :
    primeExponent p n ≠ 0 ↔ p ∈ primeFactorSet n := by
  unfold primeExponent
  by_cases hp : p ∈ primeFactorSet n
  · rw [if_pos hp]
    exact ⟨fun _ => hp, fun _ => Nat.one_le_iff_ne_zero.mp ((primeFactor_representation hn).1 p hp)⟩
  · rw [if_neg hp]
    exact ⟨fun h => absurd rfl h, fun h => absurd h hp⟩

/-- `def_prime_exponent` の有限積表示 `n = ∏_{p : v_p(n) ≠ 0} p^{v_p(n)}`
（添字の有限集合は `primeFactorSet n` で、`primeExponent_ne_zero_iff` により `v_p(n) ≠ 0` の素数の全体）。 -/
lemma prod_primeExponent {n : ℕ} (hn : n ≠ 0) :
    n = ∏ p ∈ primeFactorSet n, (p : ℕ) ^ primeExponent p n := by
  conv_lhs => rw [(primeFactor_representation hn).2]
  refine Finset.prod_congr rfl fun p hp => ?_
  unfold primeExponent
  rw [if_pos hp]

/-- `def_prime_exponent`。`v_p(1) = 0`（`1` の表示は `k = 0` の空積）。 -/
lemma primeExponent_one (p : Nat.Primes) : primeExponent p 1 = 0 := by
  have h : IsPrimePowerProductRepresentation 1 ∅ (fun _ => 0) :=
    ⟨fun q hq => absurd hq (Finset.notMem_empty q), by rw [Finset.prod_empty]⟩
  rw [primeExponent_eq_of_representation h, if_neg (Finset.notMem_empty p)]

/-- 素数 `p` の表示は `p = p^1` なので、`v_q(p)` は `q = p` で `1`、それ以外で `0`。 -/
lemma primeExponent_of_prime {p : ℕ} (hp : p.Prime) (q : Nat.Primes) :
    primeExponent q p = if (q : ℕ) = p then 1 else 0 := by
  have h : IsPrimePowerProductRepresentation p {⟨p, hp⟩} (fun _ => 1) :=
    ⟨fun _ _ => le_rfl, by rw [Finset.prod_singleton, pow_one]⟩
  rw [primeExponent_eq_of_representation h]
  by_cases hq : (q : ℕ) = p
  · have hq' : q = ⟨p, hp⟩ := Subtype.ext hq
    rw [if_pos (Finset.mem_singleton.mpr hq'), if_pos hq]
  · have hq' : q ≠ ⟨p, hp⟩ := fun he => hq (congrArg Subtype.val he)
    rw [if_neg (fun hm => hq' (Finset.mem_singleton.mp hm)), if_neg hq]

/-- `def_prime_exponent` の指数の加法性 `v_p(mn) = v_p(m) + v_p(n)`。本文どおり、有限集合
`S = {v_p(m) ≠ 0} ∪ {v_p(n) ≠ 0}` 上の有限積表示を掛け合わせ、算術の基本定理の一意性で指数を読む。 -/
lemma primeExponent_mul {m n : ℕ} (hm : m ≠ 0) (hn : n ≠ 0) (p : Nat.Primes) :
    primeExponent p (m * n) = primeExponent p m + primeExponent p n := by
  classical
  let S := primeFactorSet m ∪ primeFactorSet n
  have hzero : ∀ {k : ℕ}, k ≠ 0 → ∀ r, r ∉ primeFactorSet k → primeExponent r k = 0 := by
    intro k hk r hr
    by_contra h
    exact hr ((primeExponent_ne_zero_iff hk r).mp h)
  -- `m = ∏_{p : v_p(m) ≠ 0} p^{v_p(m)} = ∏_{p ∈ S} p^{v_p(m)}`
  have hmS : m = ∏ r ∈ S, (r : ℕ) ^ primeExponent r m := by
    calc
      m = ∏ r ∈ primeFactorSet m, (r : ℕ) ^ primeExponent r m := prod_primeExponent hm
      _ = ∏ r ∈ S, (r : ℕ) ^ primeExponent r m :=
        Finset.prod_subset Finset.subset_union_left
          (fun r _ hr => by rw [hzero hm r hr, pow_zero])
  -- `n = ∏_{p : v_p(n) ≠ 0} p^{v_p(n)} = ∏_{p ∈ S} p^{v_p(n)}`
  have hnS : n = ∏ r ∈ S, (r : ℕ) ^ primeExponent r n := by
    calc
      n = ∏ r ∈ primeFactorSet n, (r : ℕ) ^ primeExponent r n := prod_primeExponent hn
      _ = ∏ r ∈ S, (r : ℕ) ^ primeExponent r n :=
        Finset.prod_subset Finset.subset_union_right
          (fun r _ hr => by rw [hzero hn r hr, pow_zero])
  have hmn : m * n = ∏ r ∈ S, (r : ℕ) ^ (primeExponent r m + primeExponent r n) := by
    calc
      m * n = (∏ r ∈ S, (r : ℕ) ^ primeExponent r m) * (∏ r ∈ S, (r : ℕ) ^ primeExponent r n) := by
        rw [← hmS, ← hnS]
      -- 同じ有限集合上の積の乗法
      _ = ∏ r ∈ S, ((r : ℕ) ^ primeExponent r m * (r : ℕ) ^ primeExponent r n) :=
        Finset.prod_mul_distrib.symm
      -- 自然数冪の指数法則
      _ = ∏ r ∈ S, (r : ℕ) ^ (primeExponent r m + primeExponent r n) :=
        Finset.prod_congr rfl fun r _ => (pow_add _ _ _).symm
  have hrep : IsPrimePowerProductRepresentation (m * n) S
      (fun r => primeExponent r m + primeExponent r n) := by
    refine ⟨fun r hr => ?_, hmn⟩
    show 1 ≤ primeExponent r m + primeExponent r n
    rcases Finset.mem_union.mp hr with h | h
    · have := (primeExponent_ne_zero_iff hm r).mpr h
      omega
    · have := (primeExponent_ne_zero_iff hn r).mpr h
      omega
  -- 算術の基本定理の一意性
  rw [primeExponent_eq_of_representation hrep]
  by_cases hp : p ∈ S
  · rw [if_pos hp]
  · rw [if_neg hp, hzero hm p (fun h => hp (Finset.mem_union_left _ h)),
      hzero hn p (fun h => hp (Finset.mem_union_right _ h))]

/-- `def_log_order_group`。対数順序群 `Λ`。
素数から `ℤ` への写像のうち、値が `0` でない素数が有限個であるもの全体。
加法は素数ごと（`Finsupp` の加法がそれである）。 -/
abbrev LogOrderGroup : Type := Nat.Primes →₀ ℤ

/-- `def_log_order_group` の生成元 `ℓ_p`。`p` で `1`、他の素数で `0` をとる写像。 -/
noncomputable def generator (p : Nat.Primes) : LogOrderGroup := Finsupp.single p 1

/-- `def_rational_log` の `w_p(q) = v_p(a) - v_p(b)`（表示 `q = a/b` から作った整数）。 -/
noncomputable def rationalExponent (p : Nat.Primes) (a b : ℕ) : ℤ :=
  (primeExponent p a : ℤ) - (primeExponent p b : ℤ)

/-- 1 以上の整数の対数 `log n = Σ_p v_p(n) ℓ_p ∈ Λ`。値が零でない素数は表示の素数の有限集合に入る。 -/
noncomputable def logNat (n : ℕ) : LogOrderGroup :=
  Finsupp.onFinset (primeFactorSet n) (fun p => (primeExponent p n : ℤ)) (fun p hp => by
    by_contra h
    apply hp
    unfold primeExponent
    rw [if_neg h, Nat.cast_zero])

/-- `logNat` の各素数での値は指数そのものである。 -/
lemma logNat_apply (n : ℕ) (p : Nat.Primes) : logNat n p = (primeExponent p n : ℤ) := rfl

/-- `def_rational_log`。正の有理数 `q` の対数 `log q = Σ_p w_p(q) ℓ_p ∈ Λ`。
表示には `q` の既約表示（`q.num` と `q.den`）を使う。
表示の取り方によらないことは主張「有理数の指数は表示の取り方によらない」で示す。 -/
noncomputable def logRat (q : ℚ) : LogOrderGroup :=
  logNat q.num.natAbs - logNat q.den

/-- `def_rational_log`。`log q` の各素数での値は `w_p(q)` である。 -/
lemma logRat_apply (q : ℚ) (p : Nat.Primes) :
    logRat q p = rationalExponent p q.num.natAbs q.den := rfl

/-- `def_finite_free_entropy`。`Φ_L(q) = log Z_L(q) ∈ Λ`。
`Z_L(q)` は分配多項式 `Z_L ∈ ℤ[x]` の有理点 `q` での値で、本文の定義どおり、係数環 ℤ から ℚ への
環準同型 `Int.castRingHom ℚ` で係数を移して `x` に `q` を代入する評価 `Polynomial.eval₂` で書く。 -/
noncomputable def freeEntropy (L : ℕ) [NeZero L] (q : ℚ) : LogOrderGroup :=
  logRat (Polynomial.eval₂ (Int.castRingHom ℚ) q (PartitionPolynomial.partitionPolynomial L))

end Ising2DLambda.FreeEntropy
