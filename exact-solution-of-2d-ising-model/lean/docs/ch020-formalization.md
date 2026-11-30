# 臨界点の章「臨界点 K_c と d²f/dK² の対数発散」の Lean 形式化

正本: `structured-latex/content/critical_point_and_log_divergence.ts`（臨界点の章。`κ`・`A`・臨界条件・`γ` の `κ` 微分・`G''` と `f''` の対数発散と、章の冒頭の (R5)(R6) の注記）と `structured-latex/content/020_critical_point.ts`（数学的道具立てとして残った (R3)(R4) の注記と、`cosh,sinh` の加法定理と、正弦およびそれを含む積分の評価の 4 ブロック）

この文書は `lean/README.md` への統合前の記録である（統合は呼び出し元が行う）。

## 0. 土台の選択

章 020 は章 012（Onsager の自由エネルギー）の続きで、対象は最初から
**実数 `ℝ` 上の 1 変数・2 変数の初等関数と Riemann（区間）積分**である。
行列も転送行列も現れない。したがって土台は `ℝ`、`Real.sinh` / `Real.cosh` / `Real.arsinh` /
`Real.sin` / `Real.log`、および `intervalIntegral` である。

**この章は本プロジェクトで実数解析へ最も深く踏み込む章である。** 原文はそのことを自覚しており、
`remark_real_analysis_escape_chapter_E`（ラベル `remark_real_analysis_escape_chapter_E`）で
新たに外から持ち込む事実を **(R3)〜(R6) の 4 つだけ**に限定している。形式化にあたって
それぞれの mathlib での所在を調査した結果は次のとおり。

| 原文 | 内容 | mathlib での所在 |
| --- | --- | --- |
| (R3) 線型性・単調性 | `∫(λg+νh)=λ∫g+ν∫h`、各点 `g ≤ h` ⇒ `∫g ≤ ∫h` | `intervalIntegral.integral_add` / `integral_smul` / `integral_sub` / `integral_mono_on` |
| (R4) 微分積分学の基本定理 | `F' = g` 連続 ⇒ `∫_a^b g = F(b)-F(a)` | `intervalIntegral.integral_eq_sub_of_hasDerivAt` |
| (R5) 積分記号下の微分 | 有界閉長方形上で `g`, `∂g/∂x` 連続 ⇒ `(∫g)' = ∫∂g/∂x` | **そのままの形は無い。** 優関数版 `intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le` から `Ising2D/NecSuf/DiffUnderIntegral.lean` で導いた。具体版（`TheoremSecondDerivativeLogDivergence.lean` の `hasDerivAt_Gfun`・`hasDerivAt_Gfirst`）は必要十分版を使わず、証明の中で同じ優関数版に定数の上界を渡して受ける。特殊化としての導出は `TheoremSecondDerivativeLogDivergenceFromNecSuf.lean` |
| (R6) 置換積分（`θ ↦ 2π-θ`） | `∫_a^b g(d-t)dt = ∫_{d-b}^{d-a} g` | `intervalIntegral.integral_comp_sub_left` |

**(R5) だけが mathlib に「連続性だけを仮定した形」で存在しない。** これが必要十分版
`Ising2D/NecSuf/DiffUnderIntegral.lean` を立てた理由である
（コンパクト集合上の連続関数は有界だから、優関数を定数として取れば導ける）。

さらに原文は (4)(5) 等で `cosh 0.2 ≤ 1.02007` のような**初等関数の数値評価を外から持ち込む**と
宣言している。**本形式化ではこれを一切持ち込まず**、`cosh t ≤ (1-t²/2)⁻¹`
（mathlib の `Real.cosh_le_exp_half_sq` から出る）と `1 + t²/2 ≤ cosh t`、および
`Real.pi_gt_d6` / `Real.pi_lt_d6` だけから全ての数値評価を導いた。詳細は §4。

## 1. 形式化した定理の一覧

### 1.1 `MathematicalTools/RealSquareRootExponentialAndHyperbolicFunctions/ClaimCoshAdditionAndHalfAngle.lean`（旧ラベル `cosh_addition_and_half_angle`。人手証明の列の (2)〜(5) はその項の番号）

| Lean の名前 | 内容 | 人手証明 |
| --- | --- | --- |
| `Ising2D.cosh_add_formula` / `cosh_sub_formula` | `cosh` の加法定理（複号 `+` の 8 行・複号 `−` の 6 行と 1 対 1 の `calc`） | `cosh_addition_formula` |
| `Ising2D.sinh_add_formula` / `sinh_sub_formula` | `sinh` の加法定理（複号 `+` の 8 行・複号 `−` の 6 行と 1 対 1 の `calc`） | `sinh_addition_formula` |
| `Ising2D.cosh_add_formula_of_necSuf` / `cosh_sub_formula_of_necSuf` / `sinh_add_formula_of_necSuf` / `sinh_sub_formula_of_necSuf` | 同じ 4 本を `NecSuf.symmetrized_add_formula'` ほか 3 本の特殊化として得る（`ClaimCoshAdditionAndHalfAngleFromNecSuf.lean`） | `cosh_addition_formula`・`sinh_addition_formula` |
| `Ising2D.cosh_eq_one_add_two_sinh_half_sq` | **`cosh x = 1 + 2 sinh²(x/2)`** | (2) |
| `Ising2D.sinh_eq_two_sinh_half_mul_cosh_half` | **`sinh x = 2 sinh(x/2) cosh(x/2)`**（人手の 4 行と 1 対 1 の `calc`。最後に Lean にだけ乗法の結合律の段がある） | `sinh_double_angle_formula` |
| `Ising2D.sinh_eq_two_sinh_half_mul_cosh_half_of_necSuf` | 同じ主張を `NecSuf.double_angle_formula'` の特殊化として得る（`ClaimCoshAdditionAndHalfAngleFromNecSuf.lean`） | `sinh_double_angle_formula` |
| `Ising2D.real_neg_lt_neg_of_lt` / `sinh_strictly_increasing` | **`x < y ⟹ sinh x < sinh y`**（準備の 2 本の鎖・3 本の含意・`sinh y − sinh x` の 4 行の鎖・最後の含意と 1 対 1。`ClaimSinhStrictlyIncreasing.lean`） | `sinh_strictly_increasing` |
| `Ising2D.sinh_le_sinh_of_le` | 人手の「`x ≤ y` と `sinh_strictly_increasing`（等号のときは等しい）」の読み方（`ClaimSinhStrictlyIncreasing.lean`） | `sinh_strictly_increasing` |
| `Ising2D.sinh_eq_mul_one_half` / `sinh_strictly_increasing_of_necSuf` | 同じ主張を `NecSuf.oddPart_strictly_increasing'` の特殊化として得る（`ClaimSinhStrictlyIncreasingFromNecSuf.lean`） | `sinh_strictly_increasing` |
| `Ising2D.sinh_injective_real` | `sinh` は単射（人手の対偶の 3 行と 1 対 1） | `sinh_is_injective` |
| `Ising2D.arsinh_eq_log_form` | 原文の `arcsinh y = log(y+√(y²+1))` が mathlib の `Real.arsinh` と一致 | (4) |
| `Ising2D.sinh_arsinh_eq` / `sinh_eq_iff_eq_arsinh` | `arsinh` の逆関数性 | (4) |
| `Ising2D.hasDerivAt_arsinh_form` | **`arcsinh'(y) = 1/√(1+y²)`** | (4) |
| `Ising2D.self_le_sinh_of_nonneg` | **`t ≤ sinh t`**（`t ≥ 0`） | (5) 前半 |
| `Ising2D.sinh_le_mul_cosh_of_nonneg` | **`sinh t ≤ t cosh t`**（`t ≥ 0`。`t = 0` の場合と、`t > 0` の 7 行の鎖と 1 対 1） | `sinh_at_most_argument_times_cosh` |
| `Ising2D.sinh_le_mul_cosh_of_nonneg_of_necSuf` | 同じ主張を `NecSuf.sinh_le_mul_cosh` の特殊化として得る（`ClaimCoshAdditionAndHalfAngleFromNecSuf.lean`） | `sinh_at_most_argument_times_cosh` |
| `Ising2D.cosh_addition_and_half_angle_five` | (1)〜(5) をまとめた形 | 主張全体 |

### `MathematicalTools/RealSquareRootExponentialAndHyperbolicFunctions/ClaimCoshIsEven.lean`（ラベル `cosh_is_even`）

| Lean の名前 | 内容 | 人手証明 |
| --- | --- | --- |
| `Ising2D.cosh_is_even` | **`cosh(−x) = cosh x`**（人手の 4 行と 1 対 1） | 主張全体 |
| `Ising2D.cosh_is_even_of_necSuf` | 同じ主張を `NecSuf.symmetrized_sum_is_even'` の特殊化として得る（`ClaimCoshIsEvenFromNecSuf.lean`） | 主張全体 |

### `MathematicalTools/RealSquareRootExponentialAndHyperbolicFunctions/ClaimSinhIsOdd.lean`（ラベル `sinh_is_odd`）

| Lean の名前 | 内容 | 人手証明 |
| --- | --- | --- |
| `Ising2D.sinh_is_odd` | **`sinh(−x) = −sinh x`**（人手の 11 行と 1 対 1） | 主張全体 |
| `Ising2D.sinh_is_odd_of_necSuf` | 同じ主張を `NecSuf.antisymmetrized_difference_is_odd'` の特殊化として得る（`ClaimSinhIsOddFromNecSuf.lean`） | 主張全体 |

### `MathematicalTools/RealSquareRootExponentialAndHyperbolicFunctions/ClaimCoshAtLeastOne.lean`（ラベル `cosh_at_least_one`）

| Lean の名前 | 内容 | 人手証明 |
| --- | --- | --- |
| `Ising2D.cosh_at_least_one` | **`cosh x ≥ 1`**（人手の含意の 3 式と鎖の 3 行と 1 対 1。半角公式は `cosh_eq_one_add_two_sinh_half_sq`） | 主張全体 |
| `Ising2D.cosh_at_least_one_of_necSuf` | 同じ主張を `NecSuf.one_add_two_mul_sq_ge_one'` の特殊化として得る（`ClaimCoshAtLeastOneFromNecSuf.lean`） | 主張全体 |

### `MathematicalTools/RealSquareRootExponentialAndHyperbolicFunctions/ClaimCoshSinhBasicProperties.lean`（ラベル `cosh_sinh_basic_properties` の (1)・(2)・(3)）

本文の置き場は `003_exp_linear_map.ts`。章「V^{(+)} の最大固有値に属する固有ベクトル」の `trace_of_epsilon_V_plus_via_check_eigenvalues` Step 6 が (3) の `sinh x > 0` を引く。(4) は未形式化。

| Lean の名前 | 内容 | 人手証明 |
| --- | --- | --- |
| `Ising2D.cosh_sub_sinh_eq_exp_neg`・`Ising2D.cosh_add_sinh_eq_exp` | `cosh x ∓ sinh x = exp(∓x)`（人手の 4 行の鎖 2 本と 1 対 1） | (1) |
| `Ising2D.cosh_sub_sinh_pos`・`Ising2D.real_cosh_gt_sinh`・`Ising2D.two_cosh_pos`・`Ising2D.cosh_pos_of_two_cosh_pos` | `cosh x − sinh x > 0`・`cosh x > sinh x`・`2cosh x > 0`・`cosh x > 0`（人手の鎖と含意と 1 対 1） | (1) |
| `Ising2D.cosh_sinh_basic_properties_1` | (1) の主張全体 | (1) |
| `Ising2D.cosh_sinh_basic_properties_2` | `(cosh x)² − (sinh x)² = 1`（人手の 5 行の鎖と 1 対 1。`scalar_exp_product`・`scalar_exp_zero` は mathlib の `Real.exp_add`・`Real.exp_zero`） | (2) |
| `Ising2D.cosh_sq_eq_one_add_sinh_sq` | (2) を移項した形 `(cosh x)² = 1 + (sinh x)²`（人手が「(2) を移項」と引く行の受け口） | (2) |
| `Ising2D.real_neg_lt_zero_of_pos`・`Ising2D.real_exp_neg_lt_one`・`Ising2D.real_one_lt_exp`・`Ising2D.real_exp_sub_exp_neg_pos`・`Ising2D.real_sinh_pos_of_pos` | `x > 0` から `sinh x > 0` までの含意と鎖（人手の行と 1 対 1。`real_exp_strictly_increasing` は mathlib の `Real.exp_lt_exp`） | (3) |
| `Ising2D.cosh_sinh_basic_properties_3` | (3) の主張全体 `cosh x > sinh x > 0` | (3) |
| `Ising2D.cosh_sinh_basic_properties_1_of_necSuf`・`Ising2D.cosh_sinh_basic_properties_2_of_necSuf`・`Ising2D.cosh_sinh_basic_properties_3_of_necSuf` | 同じ主張を `NecSuf/HyperbolicBasicPropertiesFromMonotoneMap.lean` の特殊化として得る（`ClaimCoshSinhBasicPropertiesFromNecSuf.lean`） | (1)・(2)・(3) |

### 1.2 `CriticalPoint/CriticalPointAndLogDivergence/DefinitionKappaAndCritical.lean`（ラベル `def_kappa`, `def_critical_sinh_product_A`, `gamma_kappa_identity`, `critical_point_iff_kappa_zero`, `isotropic_A_equals_one`, `def_isotropic_dual_coupling`, `def_isotropic_kappa_of_K`, `isotropic_kappa_equals_kappa_of_K`, `isotropic_gamma_in_kappa`）

| Lean の名前 | 内容 | 人手証明 |
| --- | --- | --- |
| `Ising2D.kappaP` | **`κ := 2K_1 - 2K_2^*`** | `def_kappa` |
| `Ising2D.AP` | **`A := sinh 2K_1 sinh 2K_2^*`** | `def_critical_sinh_product_A` |
| `Ising2D.one_sub_cos_eq` | `1 - cos θ = 2 sin²(θ/2)` | `gamma_kappa_identity` の途中 |
| `Ising2D.gamma1R_eq_cosh_kappa_add` | **`γ_1(θ) = cosh κ + 2A sin²(θ/2)`** | `gamma_kappa_identity` (1) |
| `Ising2D.Sparam` / `Sparam_nonneg` / `Sparam_even` | `S(θ) := sinh²(κ/2) + A sin²(θ/2)`、Step 3 の準備 `S ≥ 0`（Step 2 から）、κ についての偶関数性 | `gamma_kappa_identity` |
| `Ising2D.sinh_half_gammaFn_sq` | **`sinh²(γ(θ)/2) = sinh²(κ/2) + A sin²(θ/2)`** | `gamma_kappa_identity` (2) |
| `Ising2D.gammaFn_eq_two_arsinh` | **`γ(θ) = 2 arcsinh √S`** | `gamma_kappa_identity` (3) |
| `Ising2D.sinh_two_mul_sinh_two_Kstar` | `sinh 2K sinh 2K^* = 1`（`K^*` は `def_second_dual_coupling_constant` の `Kstar`。`s2star_eq_inv_s2` から） | `second_dual_coupling_relation`（`isotropic_A_equals_one` の鎖の 3→4 行目が引く） |
| `Ising2D.isoParam_K2star` | 等方な場合の `K_2^*` は `Kstar K`（定義から `rfl`） | `isotropic_kappa_equals_kappa_of_K` の準備の `K_2^* = K^*` |
| `Ising2D.critical_point_iff_kappa_zero` | **`sinh 2K_1 sinh 2K_2 = 1 ⟺ K_1 = K_2^* ⟺ κ = 0`** | `critical_point_iff_kappa_zero` |
| `Ising2D.isoParam` / `AP_isoParam` | 等方な場合 `K_1=K_2=K` と **`A = 1`** | `isotropic_A_equals_one` |
| `Ising2D.kappaK` / `kappaP_isoParam` | **`κ(K) = 2K - 2K^*`** | `def_isotropic_kappa_of_K` / `isotropic_kappa_equals_kappa_of_K` |
| `Ising2D.gammaFn_isoParam` | 等方な場合の `γ(θ) = 2 arcsinh√(sinh²(κ/2)+sin²(θ/2))` | `isotropic_gamma_in_kappa` |

### 1.3 `CriticalPoint/CriticalPointAndLogDivergence/ClaimKappaOfKBasic.lean`（ラベル `kappa_of_K_basic`）

| Lean の名前 | 内容 | 人手証明 |
| --- | --- | --- |
| `Ising2D.sqrt_two_bounds` / `cosh_02_bounds` / `sinh_02_bounds` | 数値評価の下準備（外部数値を使わず導出） | (4)(5) の数値部分 |
| `Ising2D.Kc` / `sinh_two_Kc` / `cosh_two_Kc` | **臨界点 `K_c := arsinh 1 / 2`**、`sinh 2K_c = 1` | (1) |
| `Ising2D.Kc_gt_tenth` / `Kc_pos` | `K_c > 0.1 > 0` | (1) |
| `Ising2D.hasDerivAt_tanh_real` / `hasDerivAt_Kstar` | `(tanh)' = 1/cosh²`、**`dK^*/dK = -1/sinh 2K`**（`K^* = -(1/2) log(tanh K)` を微分） | (1) の証明 |
| `Ising2D.hasDerivAt_kappaK` / `kappaDeriv` | **`κ'(K) = 2 + 2/sinh 2K`** | (1) |
| `Ising2D.hasDerivAt_kappaDeriv` / `kappaSecond` | **`κ''(K)`** | (3) |
| `Ising2D.kappaK_Kc` / `kappaK_eq_zero_iff` | **`κ(K_c) = 0`、`κ(K) = 0 ⟺ K = K_c`**（`critical_point_iff_kappa_zero` の (1) ⟺ (3) と `sinh` の単射性） | (2) |
| `Ising2D.Dnbhd` / `pos_of_mem_Dnbhd` | 近傍 `D = [K_c-0.1, K_c+0.1]` と、その点が正であること | (4) |
| `Ising2D.sinh_two_Kc_sub_fifth` / `sinh_two_Kc_sub_fifth_ge` / `two_Kc_sub_fifth_pos` | 端点の式 `sinh(2K_c − 1/5) = cosh(1/5) − √2 sinh(1/5)`、`sinh(2K_c − 1/5) ≥ 0.7313`（原文は `0.7353`）、`2K_c − 1/5 > 0` | (4) |
| `Ising2D.sinh_two_K_bounds` | `D` 上での `sinh 2K` の上下界 | (4) |
| `Ising2D.kappaDeriv_bounds` | **`D` 上で `3.52 ≤ κ' ≤ 4.74`**（原文は `[3.53, 4.72]`） | (4) |
| `Ising2D.hCoshOverSinhSq` / `hasDerivAt_hCoshOverSinhSq` / `hCoshOverSinhSq_deriv_neg` / `hCoshOverSinhSq_antitone` | `h(t) = cosh t/sinh² t`、`h'(t) = (−1 − cosh² t)/sinh³ t < 0`、(R3)(R4) による `0 < a ≤ b ⟹ h(b) ≤ h(a)` | (4) の証明 |
| `Ising2D.cosh_two_Kc_sub_fifth_le` | `cosh(2K_c − 1/5) ≤ 1.2431`（原文は `1.2413`） | (4) の証明 |
| `Ising2D.abs_kappaSecond_le` | **`D` 上で `\|κ''\| ≤ 9.3`**（原文は `9.19`。`4h(2K) ≤ 4h(2K_c − 1/5)` の鎖） | (4) |
| `Ising2D.abs_kappaK_bounds` | **`3.52\|K-K_c\| ≤ \|κ(K)\| ≤ 4.74\|K-K_c\|`**（人手の準備 `a = min{K,K_c}`, `b = max{K,K_c}` と (R3)(R4) の鎖を証明の中の段で 1 対 1 に書き、必要十分版を使わない） | (5) |
| `Ising2D.Dnbhd_convex` / `interior_Dnbhd` / `mem_Dnbhd_of_mem_interior` / `Kc_mem_Dnbhd` / `deriv_kappaK_on` / `continuousOn_kappaK` / `differentiableOn_kappaK` / `kappaDerivSq_Kc` / `continuousOn_kappaDerivSq` / `differentiableOn_kappaDerivSq`（`ClaimKappaOfKBasicFromNecSuf.lean`） | 必要十分版の平均値の評価が取る仮定（`D` の凸性、連続性と内部での微分可能性、`deriv` の値、`K_c ∈ D`、`κ'(K_c)² = 16`）を `D = Dnbhd` で満たす導出だけの補題。具体版は使わない | (5) の導出 |
| `Ising2D.abs_kappaK_bounds_of_necSuf`（`ClaimKappaOfKBasicFromNecSuf.lean`） | `abs_kappaK_bounds` を `NecSuf.abs_sub_bounds_of_deriv_bounds` の `D = Dnbhd`, `f = κ`, `c_lo = 3.52`, `c_hi = 4.74` への特殊化として導出した版 | (5) |
| `Ising2D.kappaDerivSq` / `abs_deriv_kappaDerivSq_le` | `(κ'²)'` と **`\|(κ'²)'\| ≤ 88.2`**（原文は `87`） | (4) |
| `Ising2D.abs_kappaDerivSq_sub_le` | **`\|κ'(K)² - 16\| ≤ 25.1\|κ(K)\|`**（原文は `24.7`。人手の `G = κ'²`・`κ'(K_c) = 4`・`∫_a^b G'` の挟み込みと 7 行の鎖を証明の中の段で 1 対 1 に書き、必要十分版を使わない） | (5) |
| `Ising2D.abs_kappaDerivSq_sub_le_of_necSuf`（`ClaimKappaOfKBasicFromNecSuf.lean`） | `abs_kappaDerivSq_sub_le` を `NecSuf.abs_sub_le_of_abs_deriv_le` の `f = κ'²`, `C = 88.2` への特殊化として導出した版 | (5) |

### 1.4 `CriticalPoint/CriticalPointAndLogDivergence/ClaimGammaDerivativesInKappa.lean`（ラベル `gamma_derivatives_in_kappa`）

| Lean の名前 | 内容 | 人手証明 |
| --- | --- | --- |
| `Ising2D.Sfun` / `Qfun` / `gammaK` | `S(θ,κ) := sinh²(κ/2)+sin²(θ/2)`、`Q := S(1+S)`、`γ := 2 arcsinh√S` | (1) |
| `Ising2D.Sfun_nonneg` / `Sfun_pos_of_ne_zero` / `Qfun_pos_of_ne_zero` / `sqrt_Qfun_pos` | 正値性（`κ ≠ 0` で `S > 0`） | (1) |
| `Ising2D.sinh_half_gammaK` / `cosh_half_gammaK` / `sinh_gammaK` / `cosh_gammaK` | **`sinh(γ/2)=√S`, `cosh(γ/2)=√(1+S)`, `sinh γ = 2rt = 2√Q`, `cosh γ = 1+2S`** | (1) |
| `Ising2D.hasDerivAt_Sfun` / `hasDerivAt_gammaK` | `∂S/∂κ`, `∂γ/∂κ` の存在と値 | (2) |
| `Ising2D.dgammaK` | **`∂γ/∂κ = sinh κ / sinh γ`**（定義） | (2) 第 1 式 |
| `Ising2D.abs_dgammaK_le_one` | **`\|∂γ/∂κ\| ≤ 1`** | (3) |
| `Ising2D.hasDerivAt_dgammaK` / `d2gammaK` | **`∂²γ/∂κ² = cosh κ/sinh γ - sinh²κ cosh γ/sinh³γ`**（定義） | (2) 第 2 式 |
| `Ising2D.abs_dgammaK_le_one` の証明の中 | `sinh²γ - sinh²κ = 4 sin²(θ/2)(1+S+sinh²(κ/2)) ≥ 0` | (3) |
| `Ising2D.continuous_*`（10 本） | `S, Q, γ, ∂γ/∂κ, ∂²γ/∂κ²` の（2 変数・1 変数固定の）連続性 | (R5) 適用のため |

### 1.5 `MathematicalTools/TrigonometricEstimatesFiniteSumsAndIntegrals/ClaimElementarySineBounds.lean`（ラベル `elementary_sine_bounds`・`sine_half_angle_linear_bounds`・`def_sine_bound_constant`）

| Lean の名前 | 内容 | 人手証明 |
| --- | --- | --- |
| `Ising2D.c0` / `c0_bounds` / `c0_pos` / `c0_le_one` | **`c_0 := 1 - π²/24`**、`0.5887 ≤ c_0 ≤ 0.5888` | `def_sine_bound_constant`・`sine_bound_constant_numerical_bounds` |
| `Ising2D.elementary_sine_bounds_cube` | **`θ/2 - sin(θ/2) ≤ θ³/48`**（`0 ≤ θ ≤ π`） | `elementary_sine_bounds` |
| `Ising2D.elementary_sine_bounds_linear` | **`c_0(θ/2) ≤ sin(θ/2) ≤ θ/2`**（`0 ≤ θ ≤ π`） | `sine_half_angle_linear_bounds`（証明は人手の鎖と 1 対 1 でない） |

### 1.6 `MathematicalTools/TrigonometricEstimatesFiniteSumsAndIntegrals/ClaimClosedFormLogIntegral.lean`（ラベル `closed_form_log_integral`・`arcsinh_two_sided_log_bounds`・`log_integral_two_sided_bounds`・`three_halves_power_integral_bound`）

| Lean の名前 | 内容 | 人手証明 |
| --- | --- | --- |
| `Ising2D.integral_inv_sqrt_pi` | **`∫_0^π dθ/√(δ²+θ²/4) = 2 arcsinh(π/(2δ))`**（人手の準備・`F'` の鎖・`F(0)` の鎖・積分の鎖を証明の中の段で 1 対 1 に書き、必要十分版を使わない） | `closed_form_log_integral` |
| `Ising2D.integral_inv_sqrt_pi_of_necSuf`（`ClaimClosedFormLogIntegralFromNecSuf.lean`） | `integral_inv_sqrt_pi` を `NecSuf.integral_inv_sqrt_quad` の `a = 1/2`, `b = π` への特殊化として導出した版 | `closed_form_log_integral` |
| `Ising2D.arsinh_log_bounds` | **`log(2y) ≤ arcsinh y ≤ log(2y)+1/(4y²)`**（人手の準備・下からの評価・上からの評価の鎖を証明の中の段で 1 対 1 に書き、必要十分版を使わない） | `arcsinh_two_sided_log_bounds` |
| `Ising2D.arsinh_log_bounds_of_necSuf`（`ClaimClosedFormLogIntegralFromNecSuf.lean`） | `arsinh_log_bounds` を `NecSuf.log_two_mul_le_arsinh`・`NecSuf.arsinh_le_log_two_mul_add` の組として導出した版 | `arcsinh_two_sided_log_bounds` |
| `Ising2D.integral_inv_sqrt_pi_bounds` | **`2log(π/δ) ≤ ∫ ≤ 2log(π/δ)+2δ²/π²`** | `log_integral_two_sided_bounds` |
| `Ising2D.integral_inv_pow_three_half_pi` | **`∫_0^π dθ/(δ²+a²θ²/4)^{3/2} ≤ 2/(aδ²)`**（人手の準備・`w'`・`r'`・`G'` の鎖・背理法・`1/r(π)` の鎖・積分の鎖を証明の中の段で 1 対 1 に書き、必要十分版を使わない） | `three_halves_power_integral_bound` |
| `Ising2D.integral_inv_pow_three_half_pi_of_necSuf`（`ClaimClosedFormLogIntegralFromNecSuf.lean`） | `integral_inv_pow_three_half_pi` を `NecSuf.integral_inv_pow_three_half_le` の `A = a/2`, `b = π` への特殊化として導出した版 | `three_halves_power_integral_bound` |

### 1.7 `MathematicalTools/TrigonometricEstimatesFiniteSumsAndIntegrals/ClaimSineIntegralTwoSided.lean`（ラベル `sine_integral_two_sided`）

**対数発散の源。**

| Lean の名前 | 内容 | 人手証明 |
| --- | --- | --- |
| `Ising2D.Bconst` / `Bconst_le` / `Bconst_nonneg` | **`B := π²/(12c_0(1+c_0))`**、`0 ≤ B ≤ 0.88` | 主張中の `B` |
| `Ising2D.continuous_sineIntegrand` / `continuous_quadIntegrand` | 被積分関数の連続性 | 積分可能性 |
| `Ising2D.sine_integral_two_sided` | **`2log(π/δ) ≤ ∫_0^π dθ/√(δ²+sin²(θ/2)) ≤ 2log(π/δ)+2δ²/π²+B`**（人手の準備・各点の大小・下からの評価・差の各点評価・差の積分の評価・上からの評価を証明の中の段で 1 対 1 に書き、必要十分版を使わない） | 主張全体 |
| `Ising2D.sine_integral_two_sided_of_necSuf`（`ClaimSineIntegralTwoSidedFromNecSuf.lean`） | `sine_integral_two_sided` を各点評価 `NecSuf.inv_sqrt_diff_bound` の `a = 1/2`, `c₀ = c_0`, `C = 1/48`, `w = sin(θ/2)` への特殊化から導出した版 | `sine_integral_two_sided` |

### 1.8 `CriticalPoint/CriticalPointAndLogDivergence/TheoremSecondDerivativeLogDivergence.lean`（ラベル `second_derivative_log_divergence`）

| Lean の名前 | 内容 | 人手証明 |
| --- | --- | --- |
| `Ising2D.Gfun` / `Gfirst` / `Gsecond` | **`G(κ) := (1/4π)∫_0^{2π}γ dθ`** とその 1・2 階導関数の式 | 主張の設定 |
| `Ising2D.hasDerivAt_Gfun` | **Step 1**: `G' = (1/4π)∫∂γ/∂κ`（(R5) 1 回目） | Step 1 |
| `Ising2D.hasDerivAt_Gfirst` | **Step 1**: `G'' = (1/4π)∫∂²γ/∂κ²`（(R5) 2 回目） | Step 1 |
| `Ising2D.hasDerivAt_Gfun_of_necSuf` / `hasDerivAt_Gfirst_of_necSuf`（`TheoremSecondDerivativeLogDivergenceFromNecSuf.lean`） | `hasDerivAt_Gfun`・`hasDerivAt_Gfirst` を `NecSuf.hasDerivAt_integral_of_continuousOn` の `[a,b] = [0,2π]`, `s = {x \| x ≠ 0}` への特殊化から得る | Step 1 |
| `Ising2D.abs_Gfirst_le_pos` | `\|G'(κ)\| ≤ 1/2`（`0 < κ`。`\|∂γ/∂κ\| ≤ 1` から） | Step 1 の系 |
| `Ising2D.Sfun_two_pi_sub` / `d2gammaK_two_pi_sub` / `integral_fold` | **Step 2**: `θ ↦ 2π-θ` の対称性で `[0,2π]` を `[0,π]` へ折り畳む（(R6)） | Step 2 |
| `Ising2D.Jint` / `Iint` / `Tint` | 3 つの積分 `J, I, T` の定義 | Step 3 |
| `Ising2D.continuous_Jintegrand` / `continuous_Iintegrand` / `continuous_Tintegrand` | 被積分関数の連続性 | Step 3 |
| `Ising2D.integral_d2gammaK_eq` | **Step 3**: `∫∂²γ/∂κ² = cosh κ · J/2 - T` の分解 | Step 3 |
| `Ising2D.Sfun_le_cosh_sq` / `inv_sqrt_diff_S_Q` / `abs_Jint_sub_Iint` | **Step 4**: `0 ≤ I - J ≤ (π/2)cosh(κ/2)` | Step 4 |
| `Ising2D.coshgamma_div_sinhgamma_cube_le` / `inv_pow_three_half_mono` / `Tint_le` | **Step 5**: `0 ≤ T ≤ 2cosh²(κ/2)/c_0` | Step 5 |
| `Ising2D.two_pi_mul_Gsecond` | `2πG'' = cosh κ·log(π/sinh(κ/2)) + (cosh κ/2)(J - 2log(π/sinh(κ/2))) - T` | Step 6 の分解 |
| `Ising2D.step6_bound` | **Step 6**: `\|cosh κ·log(π/sinh(κ/2)) - log(1/κ)\| ≤ 2.201` | Step 6 |
| `Ising2D.second_derivative_log_divergence_pos` | **`\|G''(κ) - (1/2π)log(1/κ)\| ≤ 6/5`**（`0 < κ ≤ 1/2`） | 主張（`κ>0` の場合） |
| `Ising2D.Sfun_neg` / `gammaK_neg` / `Gfun_neg` | `S(θ,−κ) = S(θ,κ)`、`γ(θ,−κ) = γ(θ,κ)` と **`G(−κ) = G(κ)`** | Step 0 の鎖（`gamma_kappa_identity`） |
| `Ising2D.Gfirst_eq_neg_Gfirst_neg` / `abs_Gfirst_neg` / `Gsecond_eq_Gsecond_neg` / `Gsecond_neg` | 合成関数の微分で **`G'(κ) = −G'(−κ)`、`\|G'(−κ)\| = \|G'(κ)\|`、`G''(κ) = G''(−κ)`** | Step 0（主張の `\|κ\|` への一般化） |
| `Ising2D.abs_Gfirst_le` | `\|G'(κ)\| ≤ 1/2`（`κ ≠ 0`。`κ < 0` は Step 0 の `\|G'(−κ)\| = \|G'(κ)\|` で `abs_Gfirst_le_pos` から） | 主張の一つ目（Step 0 と Step 1） |
| `Ising2D.second_derivative_log_divergence` | **`\|G''(κ) - (1/2π)log(1/\|κ\|)\| ≤ 6/5`（`0 < \|κ\| ≤ 1/2`）** | **主張全体** |
| `Ising2D.Gsecond_ge`（`RoutesNotAdopted/ClaimsUnusedByChapterGoals/ClaimSecondDerivativeOfGDivergesToInfinity.lean`） | `G''(κ) ≥ (1/2π)log(1/\|κ\|) - 6/5` | 参照用ノートへ退避した「とくに `G''(κ) → +∞`」の証明の 1 行目（本文の主張ではない） |

### 1.9 `CriticalPoint/CriticalPointAndLogDivergence/TheoremSpecificHeatLogDivergence.lean`（ラベル `specific_heat_log_divergence`）

**章 020 の到達点。** 章 012・018 の自由エネルギー（極限で与えられる）と本章の `G ∘ κ` を
結ぶ橋渡しを含む。

| Lean の名前 | 内容 | 人手証明 |
| --- | --- | --- |
| `Ising2D.gammaFn_isoParam_eq_gammaK` | **橋渡しの核**: 等方な場合 `γ_P(θ) = γ(θ, κ(K))`（`gammaFn (isoParam K hK) θ = gammaK θ (kappaK K)`）。`gammaFn_isoParam` を展開すると両辺は**定義的に等しい**（`rfl`） | Step 1 |
| `Ising2D.integral_gammaFn_isoParam` | **橋渡し**: `(1/4π)∫_0^{2π} γ_P dθ = G(κ(K))` | Step 1 |
| `Ising2D.fFun` | **`f(K) := (1/2)log(2 sinh 2K) + G(κ(K))`** | 主張の設定 |
| `Ising2D.onsager_free_energy_isoParam` | **橋渡し（章 012 へ）**: `(1/M)log Λ^{(δ)}_M → f(K)` | Step 1 |
| `Ising2D.onsager_exact_solution_isoParam` | **橋渡し（章 018 へ）**: Onsager の厳密解の自由エネルギーは等方な場合ちょうど `f(K)`。仮定は `onsager_exact_solution` と同じ 3 つ（`hc`, `hZ1`, `hZ2`）だけで、**追加の仮定は無い** | Step 1 |
| `Ising2D.fFirst` / `Ising2D.fSecond` | `f'`, `f''` の式 | Step 2, 3 |
| `Ising2D.hasDerivAt_logTerm` / `hasDerivAt_logTermDeriv` | `((1/2)log(2 sinh 2K))' = cosh 2K/sinh 2K`、`(cosh 2K/sinh 2K)' = -2/sinh²2K` | Step 2 |
| `Ising2D.hasDerivAt_fFun` / `hasDerivAt_fFirst` | 合成関数の 1・2 階微分（`f'' = G''κ'² + G'κ''`） | Step 3 |
| `Ising2D.eventually_hasDerivAt_fFun` / `hasDerivAt_deriv_fFun` / `deriv_deriv_fFun` | `K ≠ K_c` の近傍で `deriv f = fFirst` となることを経由して、**`deriv (deriv fFun) K = fSecond K`** | Step 3 |
| `Ising2D.abs_logTerm_second_le` | **Step 2**: `\|((1/2)log(2 sinh 2K))''\| ≤ 3.74`（原文 `3.70`） | Step 2 |
| `Ising2D.abs_Gfirst_mul_kappaSecond_le` | **Step 3**: `\|G'κ''\| ≤ 4.65`（原文 `4.60`） | Step 3 |
| `Ising2D.abs_Gsecond_le` | `\|G''(κ)\| ≤ (1/2π)log(1/\|κ\|) + 6/5` | Step 4 の下準備 |
| `Ising2D.abs_kappaDerivSq_sub_mul_Gsecond_le` | **Step 4**: `\|(κ'²-16)G''\| ≤ 15.75`（原文 `15.44`） | Step 4 |
| `Ising2D.abs_sixteen_Gsecond_sub_le` | **Step 5**: `\|16G'' - (8/π)log(1/\|κ\|)\| ≤ 19.2` | Step 5 |
| `Ising2D.abs_fSecond_sub_le` | **Step 6**: `\|f''(K) - (8/π)log(1/\|κ(K)\|)\| ≤ 45` | Step 6 |
| `Ising2D.specific_heat_log_divergence` | **主張全体**: `K ∈ D`, `K ≠ K_c` で `f` は 2 回微分可能かつ **`\|d²f/dK² - (8/π)log(1/\|κ(K)\|)\| ≤ 45`** | **主張全体** |
| `Ising2D.fSecond_ge` | 帰結: `d²f/dK² ≥ (8/π)log(1/\|κ\|) - 45` | 主張の帰結 |
| `Ising2D.log_474_le` / `abs_log_kappa_sub_log_dist_le` | **Step 7**: `log 4.74 ≤ 1.5636`、`\|log(1/\|κ\|) - log(1/\|K-K_c\|)\| ≤ 1.5636` | Step 7 |
| `Ising2D.specific_heat_log_divergence_dist` | **Step 7**: `\|d²f/dK² - (8/π)log(1/\|K-K_c\|)\| ≤ 49` | Step 7 |
| `Ising2D.tendsto_log_inv_dist_atTop` | `K → K_c` で `log(1/\|K-K_c\|) → +∞` | Step 8 |
| `Ising2D.specific_heat_ratio_tendsto` | **Step 8**: `lim_{K→K_c} (d²f/dK²)/log(1/\|K-K_c\|) = 8/π` | Step 8 |

**`specific_heat_log_divergence` が仮定しているもの**: `K ∈ Dnbhd`（`= [K_c-1/10, K_c+1/10]`）
と `K ≠ K_c` の 2 つだけで、これは原文の `0 < |K-K_c| ≤ 1/10` そのものである。
**橋渡しに追加の仮定は要らなかった**——`gammaFn (isoParam K hK) θ` と `gammaK θ (kappaK K)` は
`isotropic_gamma_in_kappa`（`gammaFn_isoParam`）を展開すると定義的に等しく、
章 012 の `onsager_free_energy_expression` の極限値の積分項がそのまま `Gfun (kappaK K)` になる。

`d²f/dK²` は `deriv (deriv fFun)`（mathlib の `deriv` の 2 回適用）で表した。
`deriv fFun` は `K_c` を除いた近傍でのみ `fFirst` に一致する（`κ(K) = 0` すなわち `K = K_c` では
`G` の微分を与える `hasDerivAt_Gfun` が使えない）ので、
`eventually_hasDerivAt_fFun` で「近傍で一致する」ことを示してから
`HasDerivAt.congr_of_eventuallyEq` で 2 階微分へ渡している。

### 1.10 `CriticalPoint/CriticalPointAndLogDivergence/ClaimCriticalPointSinhKcAndSecondDerivativeLogDivergence.lean`（ラベル `critical_point_sinh_K_c_and_second_derivative_log_divergence`）

臨界点の章の最後に置いたゴールの主張。既存の定理を並べるだけで、仮定は `K > 0` だけである。

| Lean | 内容 | 人手 |
| --- | --- | --- |
| `Ising2D.Kc_eq_half_log_and_unique` | `K_c = (1/2)log(1+√2)`、`K_c > 0`、`sinh 2K_c = 1`、`sinh 2K = 1` を満たす正の `K` は `K_c` だけ | (1) |
| `Ising2D.critical_point_sinh_K_c_and_second_derivative_log_divergence` | (1) と、全ての `K > 0` で `(1/2)log(2 sinh 2K) + (1/4π)∫γ = fFun K`（証明 (2) の式変形）と、(2) `0 < \|K-K_c\| ≤ 1/10` で 2 回微分可能（`K` のまわりの開区間の各点で `HasDerivAt fFun (deriv fFun y) y`、`HasDerivAt (deriv fFun) (deriv (deriv fFun) K) K`。人手 `def_derivative_of_real_function`・`def_second_derivative_of_real_function`）、`\|d²f/dK² - (8/π)log(1/\|K-K_c\|)\| ≤ 49` | 主張全体 |
| `Ising2D.onsager_exact_solution_end_to_end`（`TheoremOnsagerExactSolutionEndToEnd.lean`） | 通しの定理（`scripts/check-end-to-end.sh` が固定する型）。全ての `K_1, K_2 > 0` での 2 重極限と閉形式（人手 `c_plus_value_c_sandwich_and_double_limit_of_log_Z` (3)）と、`f` を閉形式そのもので書いた (1)・(2)。`K > 0` の近くで閉形式と `fFun` が等しいことから `F'`・`F''` を `fFun` のものへ移す | 主張全体（本文の到達点） |

## 2. 具体版と必要十分版の 2 本立ての対応

| 必要十分版（`lean/Ising2D/NecSuf/`） | 対応する具体版 | 必要十分版で判明した本質 |
| --- | --- | --- |
| `HyperbolicBounds.lean` | `MathematicalTools/RealSquareRootExponentialAndHyperbolicFunctions/ClaimCoshAdditionAndHalfAngle.lean`, `MathematicalTools/TrigonometricEstimatesFiniteSumsAndIntegrals/ClaimClosedFormLogIntegral.lean`（`arsinh_log_bounds` の特殊化としての導出は `ClaimClosedFormLogIntegralFromNecSuf.lean`） | 原文 (1)〜(5) のうち mathlib に無いのは **`sinh t ≤ t cosh t` 1 本だけ**で、それも `(t cosh t - sinh t)' = t sinh t` の**符号**だけで出る。`t ≥ 0` の仮定は結論の向きのためだけで、単調性自体は `ℝ` 全体で成り立つ。原文の `arcsinh` の逆関数性・微分は**対数発散の本体には効いていない**——効いているのは `arsinh y - log(2y) ∈ [0, 1/(4y²)]` という**平方根の 2 次評価**だけである。 |
| `SymmetrizedSumIsEven.lean` | `MathematicalTools/RealSquareRootExponentialAndHyperbolicFunctions/ClaimCoshIsEven.lean` | `cosh_is_even` に効いているのは引数の側の符号反転の対合性と値の側の和の交換律だけで、`exp` の性質も 2 で割ることも効いていない（`h y = d(f y + f(−y))` の `f`・`d` は任意の写像でよい）。 |
| `AntisymmetrizedDifferenceIsOdd.lean` | `MathematicalTools/RealSquareRootExponentialAndHyperbolicFunctions/ClaimSinhIsOdd.lean` | `sinh_is_odd` に効いているのは引数の側と値の側の符号反転の対合性、値の側の `a − b = a + (−b)`（仮定 `hsub`）・加法の交換律（`hcomm`）・`−(a + b) = (−a) + (−b)`（`hnegadd`。値の側の加法の結合律・零・逆元の公理は要らない）、2 で割ること `d` が 2 の逆数を掛けること `m` と一致し（`hdm`）、`m` が符号反転と交換すること（`hm`）だけで、`exp` の性質も 2 の逆数を掛けることのほかの性質も効いていない（`h y = d(f y − f(−y))` の `f` は任意の写像でよい）。 |
| `SymmetrizedAdditionFormulas.lean` | `MathematicalTools/RealSquareRootExponentialAndHyperbolicFunctions/ClaimCoshAdditionAndHalfAngle.lean`（加法定理 4 本） | `cosh_addition_formula`・`sinh_addition_formula` に効いているのは、`exp` の指数法則 `f(a + b) = f(a)f(b)`、引数の側の `−(x + y) = (−x) + (−y)`（複号 `−` では `x − y = x + (−y)` と `−(−y) = y` も）、値の側が環で `2` が逆元 `⅟2` を持つこと（約分は「分母と分子に 2 を掛ける」段、`⅟2` が任意の元と交換することは「分数の和と積」段で使う）だけで、`f(0) = 1`・正値性・連続性・級数による定義も、引数の側の結合律・交換律・零も、値の側の乗法の可換律と 2 以外の元の逆元も効いていない。 |
| `DoubleAngleFormula.lean` | `MathematicalTools/RealSquareRootExponentialAndHyperbolicFunctions/ClaimCoshAdditionAndHalfAngle.lean`（`sinh_eq_two_sinh_half_mul_cosh_half`） | `sinh_double_angle_formula` に効いているのは、`x = y + y` を満たす元 `y` と、点 `(y, y)` での加法定理（仮定として受け取る）、`c(y)` と `s(y)` の 1 組の交換、値の側の `ab + ab = 2(ab)`（と、主張の括弧の付け方のために Lean にだけある `2(ab) = (2a)b`。どちらも `a = s(y)`、`b = c(y)` の 1 組について）だけで、`exp` の性質も `2` の逆元も零・分配律も乗法の可換律の全体も効いていない。 |
| `OddPartStrictlyIncreasing.lean` | `MathematicalTools/RealSquareRootExponentialAndHyperbolicFunctions/ClaimSinhStrictlyIncreasing.lean`（`sinh_strictly_increasing`） | `sinh_strictly_increasing` に効いているのは、`exp` の狭義単調性、定義域の `Ring`・`AddLeftStrictMono`・`PosMulStrictMono`・`0 < 1`（`−1 < 0` を掛けると不等号が反転する段）、値域の `Ring`・`AddLeftStrictMono`・`PosMulStrictMono` だけである。`/2` は正の元を掛けることとしてしか効かず、`2` の逆元であること・全順序・右から掛ける側の単調性・値域の `0 < 1`・`exp` の正値性・指数法則は効いていない。 |
| `OnePlusTwiceNonnegativeIsAtLeastOne.lean` | `MathematicalTools/RealSquareRootExponentialAndHyperbolicFunctions/ClaimCoshAtLeastOne.lean` | `cosh_at_least_one` に効いているのは、半角公式の形 `h = 1 + 2t²` と、全順序の半環で平方が非負であること・非負の数を掛けることと和が順序を保つことだけで、`cosh`・`exp` の性質も乗法の可換性・減法・逆元も効いていない。 |
| `HyperbolicBasicPropertiesFromMonotoneMap.lean` | `MathematicalTools/RealSquareRootExponentialAndHyperbolicFunctions/ClaimCoshSinhBasicProperties.lean` | `cosh_sinh_basic_properties` の (1)・(2)・(3) を写像 `e` の `c = (e(x)+e(−x))·⅟2`・`s = (e(x)−e(−x))·⅟2`（`⅟2` は `2` の逆元） で述べ直すと、(1) の等式は環と `2` の可逆性（`Invertible 2`）だけで `e` に仮定は要らず、(1) の不等号は `e` の正値性だけ、(3) の `s(x) > 0` は `e` の狭義単調性だけが効く。(1)・(3) では `e(0) = 1`、`e(a+b) = e(a)e(b)`、乗法の可換律、2 以外の元の逆元は効かない。(2)（`evenPart_sq_sub_oddPart_sq'`）は (1) の等式に、`e(x)` と `e(−x)` の可換性・その 1 組での `e(−x)e(x) = e(−x+x)`・定義域の `−x + x = 0`・`e(0) = 1` だけを足し、順序と `e` の正値性・単調性は効かない |
| `MeanValueTwoSided.lean` | `CriticalPoint/CriticalPointAndLogDivergence/ClaimKappaOfKBasic.lean` (5)（特殊化としての導出は `ClaimKappaOfKBasicFromNecSuf.lean`） | 原文は (R4)（微分積分学の基本定理）＋(R3)（積分の単調性）で `3.53\|K-K_c\| ≤ \|κ\| ≤ 4.72\|K-K_c\|` を出すが、**積分は効いていない**。効いているのは (a) 定義域が凸 (b) 導関数が定数で両側から抑えられる (c) 下界が非負、の 3 点だけで、**平均値の定理で足りる**。`κ` が Ising 模型の量であることも `arcsinh` で書けることも効いていない。 |
| `LogDivergentIntegral.lean` | `MathematicalTools/TrigonometricEstimatesFiniteSumsAndIntegrals/ClaimClosedFormLogIntegral.lean`（`integral_inv_sqrt_pi` の特殊化としての導出は `ClaimClosedFormLogIntegralFromNecSuf.lean`）, `MathematicalTools/TrigonometricEstimatesFiniteSumsAndIntegrals/ClaimSineIntegralTwoSided.lean`（特殊化としての導出は `ClaimSineIntegralTwoSidedFromNecSuf.lean`） | **`sin` は効いていない。** 対数発散に効いているのは被積分関数の分母 `w` についての 2 つの各点評価 `c₀(aθ) ≤ w(θ) ≤ aθ` と `aθ - w(θ) ≤ Cθ³` **だけ**である。この 2 条件から差が `δ` に依存しない定数で抑えられ、発散の形は `∫_0^b dθ/√(δ²+(aθ)²) = arsinh(ab/δ)/a` という**完全に初等的な積分**だけで決まる。三角関数も周期性も `θ/2` という内部関数も効いていない。さらに原文の定数 `B = π²/(12c_0(1+c_0))` は必要十分版の `Cb²/(c_0(1+c_0)a²)` に `a=1/2, b=π, C=1/48` を入れたものと**厳密に一致する**（原文の定数は最良化されていないが、必要十分版と同じ値）。 |
| `DiffUnderIntegral.lean` | `CriticalPoint/CriticalPointAndLogDivergence/TheoremSecondDerivativeLogDivergence.lean`（具体版はこの必要十分版を import しない。特殊化としての導出は `TheoremSecondDerivativeLogDivergenceFromNecSuf.lean`） | 原文 (R5) は `[a,b]×[x_1,x_2]`（有界閉長方形）で述べているが、効いているのは (a) 積分区間がコンパクト (b) パラメータの動く範囲が `x_0` の**近傍**（閉区間である必要はない） (c) `g` と `∂g/∂x` がその上で連続、の 3 点だけである。被積分関数が `θ` について偶関数であることも、`γ` が Ising 模型に由来することも効いていない。**mathlib に (R5) のこの形は無く**、優関数版から導出する必要があった（コンパクト上の連続関数の有界性で優関数を定数に取る）。 |

### 必要十分版を立てなかった主張とその理由

* **`CriticalPoint/CriticalPointAndLogDivergence/ClaimGammaDerivativesInKappa.lean`（`gamma_derivatives_in_kappa`）**:
  内容は「`κ ↦ 2 arcsinh√(sinh²(κ/2)+c)` の 1・2 階導関数を計算する」ことで、効いているのは
  合成関数の微分と `arcsinh' = 1/√(1+y²)` だけ。`θ` は「`κ` に依存しない非負定数 `c` を足す」
  以上の役割を持たない。この観察を必要十分版に切り出しても mathlib の `HasDerivAt` の合成規則を
  書き写すだけになるので、具体版のみとした。
* **`MathematicalTools/TrigonometricEstimatesFiniteSumsAndIntegrals/ClaimElementarySineBounds.lean`（`elementary_sine_bounds`）**:
  原文は (R4)(R3) を 3 段重ねて `t - t³/6 ≤ sin t ≤ t` を導くが、**mathlib はこれをそのまま持つ**
  （`Real.sin_le`, `Real.sin_ge_sub_cube`）。本主張に固有なのは `t = θ/2` と置いて `θ ∈ [0,π]` に
  制限することだけで、必要十分版は mathlib の 2 補題そのものになる。

## 3. 形式化できなかった主張とその理由

| 原文のブロック（ラベル） | 内容 | 形式化しなかった理由 |
| --- | --- | --- |
| `critical_013_remark_physical_specific_heat`（`remark_physical_specific_heat`） | 物理的な比熱 `C = k_B K² d²f/dK²` との対応 | **形式化の対象外。** 数学的主張ではなく、無次元量と物理量の辞書（記号の読み替え）を述べる注記である。2026-10-31 に本文から参照用ノート `structured-latex/notes/critical_point_physical_specific_heat_not_adopted.ts` へ退避した。 |
| `critical_000_remark_escape_to_real_analysis_chapter_E`（`remark_real_analysis_escape_chapter_E`） | (R3)〜(R6) の宣言 | **形式化の対象外（ただし全項目を mathlib へ対応づけ済み）。** これは「この章でどこまで実数解析へ脱出するか」を宣言するメタな注記であり、定理ではない。対応表は §0 に、(R5) の導出は `NecSuf/DiffUnderIntegral.lean` にある。 |

## 4. 人手証明との定数の差（原文の数値評価を持ち込まなかったことによる）

原文は `cosh 0.2 ≤ 1.020067` 等を「初等関数の数値評価」として外から持ち込むと宣言している。
本形式化はこれを持ち込まない。`cosh 0.2` の評価 `cosh_02_bounds` は、具体版の半角の公式 `cosh_eq_one_add_two_sinh_half_sq`・
`self_le_sinh_of_nonneg`・`sinh_le_mul_cosh_of_nonneg`・`cosh_sq_eq_one_add_sinh_sq` から導いた。
この評価では、そのぶん定数が悪くなる。

| 量 | 原文 | 本形式化 |
| --- | --- | --- |
| `sinh 2K` の下界（`D` 上） | `0.7353` | `0.7313` |
| `sinh 2K` の上界（`D` 上） | `1.3048` | `1.3091` |
| `κ'` の範囲 | `[3.53, 4.72]` | `[3.52, 4.74]` |
| `\|κ''\|` の上界 | `9.19` | `9.3` |
| `\|(κ'²)'\|` の上界 | `87` | `88.2` |
| `\|κ'²-16\|/\|κ\|` | `24.7` | `25.1` |

`second_derivative_log_divergence` が持ち込む `sinh(1/4)`・`cosh(1/4)`・`log cosh(1/4)`・`cosh(1/2)`・`log 2`・`log(2π)` の評価は、
`step6_bound`・`second_derivative_log_divergence_pos` の証明の中で mathlib の指数関数の級数の評価（`Real.exp_bound'`・
`Real.sum_le_exp_of_nonneg`・`Real.quadratic_le_exp_of_nonneg`）と `Real.log_two_lt_d9`・`Real.log_two_gt_d9` から受けるので、
この定理の途中の定数（`|R| ≤ 1.621`・`T ≤ 3.615`・Step 6 の `2.201`・`|2πG'' - log(1/κ)| ≤ 6.731`）は原文と同じである。

`specific_heat_log_divergence`（章の到達点）では、上の表の `kappa_of_K_basic` の定数の差を受けて各段の定数がわずかに悪くなる。

| Step | 原文 | 本形式化 |
| --- | --- | --- |
| Step 2 `\|((1/2)log(2 sinh 2K))''\|` | `3.70` | `3.74` |
| Step 3 `\|G'κ''\|` | `4.60` | `4.65` |
| Step 4 `\|(κ'²-16)G''\|` | `15.44` | `15.75` |
| Step 5 `\|16G'' - (8/π)log(1/\|κ\|)\|` | `19.2` | `19.2` |
| 合計 | `42.94` | `43.34` |
| Step 7 `log 4.74`（原文は `log 4.72 ≤ 1.5518`） | `1.5518` | `1.5636` |

**結論の定数 `45` と `49` はいずれも原文のまま成立する**
（`43.34 ≤ 45`、`45 + (8/π)·1.5636 ≤ 48.99 ≤ 49`）。

また原文 (4) は `\|κ''\|` の上界に「`t ↦ 4cosh t/sinh²t` が `t > 0` で単調減少」を使うが、
本形式化では `cosh 2K = √(1+sinh²2K)` に直して「`s ↦ 4√(1+s²)/s²` が `s > 0` で単調減少」という
**代数的な**形で使った（`sinh` の単調性しか要らず、微分が要らない）。

## 5. 人手証明に見つけた不備

`docs/tasks/2026-07_lean-ch009-013/016_ch020-formalization-findings.md` に一次情報つきで記録した。
`structured-latex/` の本文は変更していない。
