import { defineBlocks, paragraph, math, displayMath, list, ref } from "../schema.ts";

export default defineBlocks([
  {
    id: "heading_linear_space_general",
    kind: "heading",
    level: 2,
    origin: { path: "_old/typst/main.typ", ordinal: 3 },
    title: { text: "線型空間の一般論" },
    labels: [],
  },
  {
    id: "linear_space_general_definition_kronecker_delta",
    kind: "definition",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "クロネッカーのデルタ" },
    labels: ["def_kronecker_delta"],
    lean: ["Ising2D.kroneckerDelta"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        " とする。",
        math(String.raw`i, j \in \{1,\dots,n\}`),
        " について、",
        math(String.raw`\delta_{ij} \in \mathbb{C}`),
        " を",
      ]),
      displayMath(String.raw`\delta_{ij} := \begin{cases} 1_{\mathbb{C}} & (i = j) \\ 0_{\mathbb{C}} & (i \neq j) \end{cases}`),
      paragraph([
        "で定める。",
        math(String.raw`1_{\mathbb{C}} = \iota_{\mathbb{R}\to\mathbb{C}}(1)`),
        "、",
        math(String.raw`0_{\mathbb{C}} = \iota_{\mathbb{R}\to\mathbb{C}}(0)`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。記号 δ_{ij}は本文全体で使われていたが、定めるブロックが無かった。" +
          "可逆元の定義（def_invertible_elements_of_R）の検算のレビューで欠けが見つかり、足した。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_identity_matrix",
    kind: "definition",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "単位行列" },
    labels: ["def_identity_matrix"],
    lean: ["Ising2D.identity_matrix_apply", "Ising2D.tensorPow_one_apply_eq_identity_matrix", "Ising2D.matrix_conf_one_apply_eq_identity_matrix"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        " とする。単位行列 ",
        math(String.raw`I_{\mathrm{Mat}(n,\mathbb{C})} \in \mathrm{Mat}(n,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）を、",
        ref("def_kronecker_delta"),
        " の ",
        math(String.raw`\delta_{ij}`),
        " を使って成分ごとに",
      ]),
      displayMath(String.raw`\left(I_{\mathrm{Mat}(n,\mathbb{C})}\right)_{ij} := \delta_{ij}
\qquad (i, j \in \{1,\dots,n\})`),
      paragraph(["で定める。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。単位行列は本文全体で使われていたが、定めるブロックが無かった。" +
          "可逆元の定義（def_invertible_elements_of_R）の検算のレビューで欠けが見つかり、足した。",
        "2026-11-26（Lean の点検の直し、状態台帳の行「行列とその演算」の一単位目）: 欄 lean に、Lean の TensorPow M（添字が 𝓘_M の行列）の演算がこの定義の成分の式を ν を通して読んだものに等しいことを述べる補題 Ising2D.tensorPow_one_apply_eq_identity_matrix を足した（MathematicalTools/KroneckerProductAndMultiFactorBasis/DefinitionMatrixOperationsOverMultiIndices.lean）。本文は変えていない。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_matrix_scalar_multiple",
    kind: "definition",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "行列のスカラー倍" },
    labels: ["def_matrix_scalar_multiple"],
    lean: ["Ising2D.matrix_smul_apply", "Ising2D.vec_smul_apply", "Ising2D.matrix_conf_smul_apply", "Ising2D.tensorPow_smul_apply", "Ising2D.confVec_smul_apply"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`a \in \mathbb{C}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）とする。",
        math(String.raw`A`),
        " のスカラー倍 ",
        math(String.raw`aA \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        math(String.raw`a \cdot A`),
        " とも書く）を、成分ごとに",
      ]),
      displayMath(String.raw`(aA)_{ij} := a\,A_{ij}
\qquad (i \in \{1,\dots,m\},\ j \in \{1,\dots,n\})`),
      paragraph([
        "で定める。右辺は ",
        ref("definition_of_cc"),
        " の複素数の積である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。行列のスカラー倍は本文全体で使われていたが、定めるブロックが無かった。" +
          "可逆元の定義（def_invertible_elements_of_R）の検算のレビューで欠けが見つかり、足した。",
        "2026-11-26（Lean の点検の直し、状態台帳の行「行列とその演算」の一単位目）: 欄 lean に、Lean の TensorPow M（添字が 𝓘_M の行列）の演算がこの定義の成分の式を ν を通して読んだものに等しいことを述べる補題 Ising2D.tensorPow_smul_apply を足した（MathematicalTools/KroneckerProductAndMultiFactorBasis/DefinitionMatrixOperationsOverMultiIndices.lean）。本文は変えていない。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_matrix_sum",
    kind: "definition",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "行列の和" },
    labels: ["def_matrix_sum"],
    lean: ["Ising2D.matrix_sum_apply", "Ising2D.matrix_conf_add_apply", "Ising2D.tensorPow_add_matrix_conf_apply", "Ising2D.tensorPow_add_apply"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）とする。和 ",
        math(String.raw`A + B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " を、成分ごとに",
      ]),
      displayMath(String.raw`(A + B)_{ij} := A_{ij} + B_{ij}
\qquad (i \in \{1,\dots,m\},\ j \in \{1,\dots,n\})`),
      paragraph([
        "で定める。右辺は ",
        ref("definition_of_cc"),
        " の複素数の和である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。行列の和は本文全体で使われていたが、定めるブロックが無かった。" +
          "トレースの基本性質（trace_basic_properties）の検算で、線型性の行の根拠として欠けが見つかり、足した。",
        "2026-11-26（Lean の点検の直し、状態台帳の行「行列とその演算」の一単位目）: 欄 lean に、Lean の TensorPow M（添字が 𝓘_M の行列）の演算がこの定義の成分の式を ν を通して読んだものに等しいことを述べる補題 Ising2D.tensorPow_add_apply を足した（MathematicalTools/KroneckerProductAndMultiFactorBasis/DefinitionMatrixOperationsOverMultiIndices.lean）。本文は変えていない。",
        "2026-11-28（Lean の点検の直し、状態台帳の行「行列とその演算」の四単位目）: 欄 lean に、左の項を TensorPow M、右の項を Matrix (Conf M) (Conf M) ℂ と書いた和の成分がこの定義の成分の式に等しいことを述べる補題 Ising2D.tensorPow_add_matrix_conf_apply を足した（同じファイル）。本文は変えていない。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_finite_sum_of_matrices",
    kind: "definition",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "行列の有限和" },
    labels: ["def_finite_sum_of_matrices"],
    statement: [
      paragraph([
        math(String.raw`m, n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X_1,\dots,X_r \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）について、有限和 ",
        math(String.raw`\sum_{j=1}^{r} X_j \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " を ",
        math(String.raw`r`),
        " についての帰納法で",
      ]),
      displayMath(String.raw`\sum_{j=1}^{1} X_j := X_1,
\qquad
\sum_{j=1}^{r+1} X_j := \Bigl(\sum_{j=1}^{r} X_j\Bigr) + X_{r+1}`),
      paragraph([
        "と定める（左から順に足す）。和は ",
        ref("def_matrix_sum"),
        " の行列の和である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。行列の有限和は本文全体（指数級数の部分和、基底による展開など）で使われていたが、定めるブロックが無かった。" +
          "複素数の有限和（def_finite_sum_of_complex_numbers）と同じ形で定めた。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_finite_sum_of_matrices_from_index_zero",
    kind: "definition",
    title: { text: "添字が 0 から始まる行列の有限和" },
    labels: ["def_finite_sum_of_matrices_from_index_zero"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`K \in \mathbb{Z}_{\geq 0}`),
        "、",
        math(String.raw`X_0,\dots,X_K \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）について、有限和 ",
        math(String.raw`\sum_{k=0}^{K} X_k \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " を",
      ]),
      displayMath(String.raw`\sum_{k=0}^{K} X_k := \sum_{j=1}^{K+1} X_{j-1}`),
      paragraph([
        "と定める。右辺は ",
        ref("def_finite_sum_of_matrices"),
        " の有限和（",
        math(String.raw`r \to K+1`),
        "、",
        math(String.raw`j`),
        " 番目の項を ",
        math(String.raw`X_{j-1}`),
        " とする）である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。eigenvalues_of_check_Vprime の Step 3・Step 3' の部分和 E_K = Σ_{k=0}^{K}(1/k!)X̌^k は添字が 0 から始まり、" +
          "def_finite_sum_of_matrices（添字 1..r）が覆わなかったので、その和へ添字をずらして定めた。def_finite_sum_of_complex_numbers_from_index_zero と同じ形である。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_finite_sum_of_matrices_entrywise",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "行列の有限和の成分は成分の有限和" },
    labels: ["finite_sum_of_matrices_entrywise"],
    statement: [
      paragraph([
        math(String.raw`m, n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X_1,\dots,X_r \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。行列の有限和は ",
        ref("def_finite_sum_of_matrices"),
        "、右辺の複素数の有限和は ",
        ref("def_finite_sum_of_complex_numbers"),
        " による。このとき、",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " について",
      ]),
      displayMath(String.raw`\Bigl(\sum_{j=1}^{r} X_j\Bigr)_{ik} = \sum_{j=1}^{r} (X_j)_{ik}`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " を固定し、",
        math(String.raw`r`),
        " についての帰納法で示す。",
        math(String.raw`r = 1`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{j=1}^{1} X_j\Bigr)_{ik}
&= (X_1)_{ik}
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\bigr)\\
&= \sum_{j=1}^{1} (X_j)_{ik}
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`r`),
        " で成り立つと仮定すると、",
        math(String.raw`X_1,\dots,X_{r+1} \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{j=1}^{r+1} X_j\Bigr)_{ik}
&= \Bigl(\Bigl(\sum_{j=1}^{r} X_j\Bigr) + X_{r+1}\Bigr)_{ik}
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\bigr)\\
&= \Bigl(\sum_{j=1}^{r} X_j\Bigr)_{ik} + (X_{r+1})_{ik}
&&\bigl(\because\ \blkref{def_matrix_sum}\bigr)\\
&= \Bigl(\sum_{j=1}^{r} (X_j)_{ik}\Bigr) + (X_{r+1})_{ik}
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&= \sum_{j=1}^{r+1} (X_j)_{ik}
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\bigr)
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。対角行列の指数関数（exp_of_diagonal_matrix）と線型写像表示の値（end_agrees_with_matrix_vector_product）の証明が、" +
          "行列の有限和の成分を「行列の和とスカラー倍は成分ごと」と名前だけで根拠にしていたので、引けるよう足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_matrix_plus_zero_matrix",
    kind: "claim",
    title: { text: "零行列を右から足しても行列は変わらない" },
    labels: ["matrix_plus_zero_matrix"],
    lean: ["Ising2D.matrix_add_zero_matrix", "Ising2D.matrix_add_zero_matrix_apply", "Ising2D.matrix_add_zero_matrix_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " について",
      ]),
      displayMath(String.raw`X + O = X`),
      paragraph([
        "が成り立つ。和は ",
        ref("def_matrix_sum"),
        "、",
        math(String.raw`O \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " は ",
        ref("def_zero_matrix"),
        " の零行列である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " を固定し、",
        math(String.raw`a, b \in \mathbb{R}`),
        " を ",
        math(String.raw`X_{ik} = (a,b)`),
        "（",
        ref("definition_of_cc"),
        " の台集合 ",
        math(String.raw`\mathbf{C} = \mathbf{R}^2`),
        " の元として）となるように取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
(X + O)_{ik}
&= X_{ik} + O_{ik}
&&\bigl(\because\ \blkref{def_matrix_sum}\bigr)\\
&= X_{ik} + 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{def_zero_matrix}\bigr)\\
&= (a,b) + 0_{\mathbb{C}}
&&\bigl(\because\ a, b\ \text{の取り方}\bigr)\\
&= (a,b) + (0,0)
&&\bigl(\because\ \blkref{inclusion_rr_to_cc}\bigr)\\
&= (a+0,\ b+0)
&&\bigl(\because\ \blkref{definition_of_cc}\ \text{の和}\bigr)\\
&= (a,b)
&&\bigl(\because\ \mathbb{R}\ \text{で}\ a + 0 = a,\ b + 0 = b\bigr)\\
&= X_{ik}
&&\bigl(\because\ a, b\ \text{の取り方}\bigr)
\end{aligned}`),
      paragraph([
        "であり、すべての成分が等しいので ",
        math(String.raw`X + O = X`),
        " である（行列の等号は成分ごと）。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の七単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.matrix_add_zero_matrix_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowAddAndSubtractZeroMatrix.lean。番号 ν^{-1} で Fin n の行列へ移し、この主張の成分の鎖を引く）。主張と証明は不変。",
        "2026-11-01: 原文（Typst）に対応ブロックは無い。commutator_of_H_and_check_Z_Y Step 1 が「零行列の和は零行列」と名前だけで根拠にしていた段を、" +
          "有限和を O にする段と O を足して消す段に分け、後者を引けるよう足した（前者は 4 か所で添字の集合の上の和のため名前の根拠のまま）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_zero_matrix_plus_matrix",
    kind: "claim",
    title: { text: "零行列を左から足しても行列は変わらない" },
    labels: ["zero_matrix_plus_matrix"],
    lean: ["Ising2D.zero_matrix_add_matrix", "Ising2D.zero_matrix_add_matrix_apply"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " について",
      ]),
      displayMath(String.raw`O + X = X`),
      paragraph([
        "が成り立つ。和は ",
        ref("def_matrix_sum"),
        "、",
        math(String.raw`O \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " は ",
        ref("def_zero_matrix"),
        " の零行列である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " を固定し、",
        math(String.raw`a, b \in \mathbb{R}`),
        " を ",
        math(String.raw`X_{ik} = (a,b)`),
        "（",
        ref("definition_of_cc"),
        " の台集合 ",
        math(String.raw`\mathbf{C} = \mathbf{R}^2`),
        " の元として）となるように取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
(O + X)_{ik}
&= O_{ik} + X_{ik}
&&\bigl(\because\ \blkref{def_matrix_sum}\bigr)\\
&= 0_{\mathbb{C}} + X_{ik}
&&\bigl(\because\ \blkref{def_zero_matrix}\bigr)\\
&= 0_{\mathbb{C}} + (a,b)
&&\bigl(\because\ a, b\ \text{の取り方}\bigr)\\
&= (0,0) + (a,b)
&&\bigl(\because\ \blkref{inclusion_rr_to_cc}\bigr)\\
&= (0+a,\ 0+b)
&&\bigl(\because\ \blkref{definition_of_cc}\ \text{の和}\bigr)\\
&= (a,b)
&&\bigl(\because\ \mathbb{R}\ \text{で}\ 0 + a = a,\ 0 + b = b\bigr)\\
&= X_{ik}
&&\bigl(\because\ a, b\ \text{の取り方}\bigr)
\end{aligned}`),
      paragraph([
        "であり、すべての成分が等しいので ",
        math(String.raw`O + X = X`),
        " である（行列の等号は成分ごと）。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。commutator_of_H_and_check_Z_Y Step 1 の j = 1・j = M_col の鎖が、" +
          "零行列の有限和を左に持つ和を「零行列の和は零行列」と名前だけで根拠にしていたので、引けるよう足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_matrix_minus_zero_matrix",
    kind: "claim",
    title: { text: "零行列を引いても行列は変わらない" },
    labels: ["matrix_minus_zero_matrix"],
    lean: ["Ising2D.matrix_sub_zero_matrix", "Ising2D.matrix_sub_zero_matrix_apply", "Ising2D.matrix_sub_zero_matrix_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " について",
      ]),
      displayMath(String.raw`X - O = X`),
      paragraph([
        "が成り立つ。差は ",
        ref("def_matrix_difference"),
        "、",
        math(String.raw`O \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " は ",
        ref("def_zero_matrix"),
        " の零行列である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " を固定すると",
      ]),
      displayMath(String.raw`\begin{aligned}
(X - O)_{ik}
&= X_{ik} - O_{ik}
&&\bigl(\because\ \blkref{def_matrix_difference}\bigr)\\
&= X_{ik} - 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{def_zero_matrix}\bigr)\\
&= X_{ik} + (-0_{\mathbb{C}})
&&\bigl(\because\ \blkref{def_complex_difference}\bigr)\\
&= X_{ik} + (-1_{\mathbb{C}}) \cdot 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{multiply_by_minus_one}\bigr)\\
&= X_{ik} + (-1,0) \cdot (0,0)
&&\bigl(\because\ \blkref{inclusion_rr_to_cc}\bigr)\\
&= X_{ik} + \bigl((-1)\cdot 0 - 0 \cdot 0,\ (-1)\cdot 0 + 0 \cdot 0\bigr)
&&\bigl(\because\ \blkref{definition_of_cc}\ \text{の積}\bigr)\\
&= X_{ik} + \bigl(0 - 0 \cdot 0,\ 0 + 0 \cdot 0\bigr)
&&\bigl(\because\ \blkref{real_times_zero_is_zero}\ \text{を 2 箇所へ}\ (x \to -1,\ x \to -1)\bigr)\\
&= X_{ik} + (0 - 0,\ 0 + 0)
&&\bigl(\because\ \blkref{real_zero_times_is_zero}\ \text{を 2 箇所へ}\ (x \to 0,\ x \to 0)\bigr)\\
&= X_{ik} + (0,\ 0 + 0)
&&\bigl(\because\ \blkref{real_minus_zero_is_self}\ (a \to 0)\bigr)\\
&= X_{ik} + (0,0)
&&\bigl(\because\ \mathbb{R}\ \text{で}\ 0 + 0 = 0\bigr)\\
&= X_{ik} + 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{inclusion_rr_to_cc}\bigr)\\
&= X_{ik} + O_{ik}
&&\bigl(\because\ \blkref{def_zero_matrix}\bigr)\\
&= (X + O)_{ik}
&&\bigl(\because\ \blkref{def_matrix_sum}\bigr)
\end{aligned}`),
      paragraph([
        "であり、すべての成分が等しいので ",
        math(String.raw`X - O = X + O`),
        " である（行列の等号は成分ごと）。よって",
      ]),
      displayMath(String.raw`\begin{aligned}
X - O
&= X + O
&&\bigl(\because\ \text{上の成分ごとの等式}\bigr)\\
&= X
&&\bigl(\because\ \blkref{matrix_plus_zero_matrix}\bigr)
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の七単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.matrix_sub_zero_matrix_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowAddAndSubtractZeroMatrix.lean。番号 ν^{-1} で Fin n の行列へ移し、この主張の成分の鎖を引く）。主張と証明は不変。",
        "2026-11-01: 原文（Typst）に対応ブロックは無い。commutator_of_H_and_check_Z_Y Step 1 が「零行列を引いても変わらない」と名前だけで根拠にしていたので、引けるよう足した。",
        "2026-11-15（Lean の通しの証明のゴールラインの確認）: 成分の鎖の 7 行目の名前だけの根拠「ℝ の四則」（0 を掛けると 0・0 − 0 = 0・0 + 0 = 0 の 3 つの事実を 1 行で使っていた）を、real_times_zero_is_zero を 2 箇所へ（x → −1, −1）・real_zero_times_is_zero を 2 箇所へ（x → 0, 0）・real_minus_zero_is_self（a → 0）・「ℝ で 0 + 0 = 0」の 4 行に割った（鎖の両端と主張は不変）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_finite_sum_of_zero_matrices",
    kind: "claim",
    title: { text: "零行列の有限和は零行列" },
    labels: ["finite_sum_of_zero_matrices"],
    lean: ["Ising2D.finite_sum_of_zero_matrices"],
    statement: [
      paragraph([
        math(String.raw`m, n, r \in \mathbb{Z}_{\geq 1}`),
        " について、",
        math(String.raw`O \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("def_zero_matrix"),
        "）を ",
        math(String.raw`r`),
        " 個足した有限和（",
        ref("def_finite_sum_of_matrices"),
        " で ",
        math(String.raw`X_1 = \dots = X_r = O`),
        " としたもの）について",
      ]),
      displayMath(String.raw`\sum_{j=1}^{r} O = O`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([math(String.raw`r`), " についての帰納法で示す。", math(String.raw`r = 1`), " のとき"]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{1} O
&= O
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\bigr)
\end{aligned}`),
      paragraph(["である。", math(String.raw`r`), " で成り立つと仮定すると"]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{r+1} O
&= \Bigl(\sum_{j=1}^{r} O\Bigr) + O
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\bigr)\\
&= O + O
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&= O
&&\bigl(\because\ \blkref{matrix_plus_zero_matrix}\ (X = O)\bigr)
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。commutator_of_H_and_check_Z_Y Step 1 が「零行列の和は零行列」と名前だけで根拠にしていた段を引けるよう足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_scalar_multiple_of_zero_matrix",
    kind: "claim",
    title: { text: "零行列のスカラー倍は零行列" },
    labels: ["scalar_multiple_of_zero_matrix"],
    lean: ["Ising2D.matrix_smul_zero_matrix", "Ising2D.matrix_smul_zero_matrix_apply"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`a \in \mathbb{C}`),
        " について",
      ]),
      displayMath(String.raw`aO = O`),
      paragraph([
        "が成り立つ。スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、",
        math(String.raw`O \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " は ",
        ref("def_zero_matrix"),
        " の零行列である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " を固定する。",
      ]),
      displayMath(String.raw`\begin{aligned}
(aO)_{ik}
&= a\,O_{ik}
&&\bigl(\because\ \blkref{def_matrix_scalar_multiple}\bigr)\\
&= a\,0_{\mathbb{C}}
&&\bigl(\because\ \blkref{def_zero_matrix}\bigr)\\
&= 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{complex_times_zero_is_zero}\ (z = a)\bigr)\\
&= O_{ik}
&&\bigl(\because\ \blkref{def_zero_matrix}\bigr)
\end{aligned}`),
      paragraph([
        "であり、すべての成分が等しいので ",
        math(String.raw`aO = O`),
        " である（行列の等号は成分ごと）。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。theorem_exp_zero の証明が「零行列のスカラー倍は零行列である」と名前だけで根拠にしていた段を引けるよう足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_zero_scalar_multiple_is_zero_matrix",
    kind: "claim",
    title: { text: "行列の 0 倍は零行列" },
    labels: ["zero_scalar_multiple_is_zero_matrix"],
    lean: ["Ising2D.matrix_zero_smul", "Ising2D.matrix_zero_smul_apply", "Ising2D.zero_smul_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " について",
      ]),
      displayMath(String.raw`0_{\mathbb{C}}\,A = O`),
      paragraph([
        "が成り立つ。スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、",
        math(String.raw`O \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " は ",
        ref("def_zero_matrix"),
        " の零行列である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " を固定する。",
      ]),
      displayMath(String.raw`\begin{aligned}
(0_{\mathbb{C}}\,A)_{ik}
&= 0_{\mathbb{C}}\,A_{ik}
&&\bigl(\because\ \blkref{def_matrix_scalar_multiple}\bigr)\\
&= 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{complex_zero_times_is_zero}\ (z \to A_{ik})\bigr)\\
&= O_{ik}
&&\bigl(\because\ \blkref{def_zero_matrix}\bigr)
\end{aligned}`),
      paragraph([
        "であり、すべての成分が等しいので ",
        math(String.raw`0_{\mathbb{C}}\,A = O`),
        " である（行列の等号は成分ごと）。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_number_operators_commute の Step 1 の δ_{M+1-ν, M+1-μ} I = O が「δ = 0 を代入する」と「0_ℂ I = O」の 2 段を 1 行で済ませていたので、後者を引けるよう足した。scalar_multiple_of_zero_matrix（aO = O）とは向きが逆である。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の六単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.zero_smul_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowZeroScalarMultipleAndMatrixSumCommutative.lean。番号 ν^{-1} で Fin n の行列へ移し、この主張の成分の鎖を引く）。主張と証明は不変。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_matrix_sum_is_commutative",
    kind: "claim",
    title: { text: "行列の和の可換律" },
    labels: ["matrix_sum_is_commutative"],
    lean: ["Ising2D.matrix_add_comm", "Ising2D.matrix_add_comm_apply", "Ising2D.add_comm_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " について",
      ]),
      displayMath(String.raw`A + B = B + A`),
      paragraph([
        "が成り立つ。和は ",
        ref("def_matrix_sum"),
        " による。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " を固定する。",
      ]),
      displayMath(String.raw`\begin{aligned}
(A + B)_{ik}
&= A_{ik} + B_{ik}
&&\bigl(\because\ \blkref{def_matrix_sum}\bigr)\\
&= B_{ik} + A_{ik}
&&\bigl(\because\ \mathbb{C}\ \text{の加法の交換律。}\blkref{complex_numbers_form_a_field}\bigr)\\
&= (B + A)_{ik}
&&\bigl(\because\ \blkref{def_matrix_sum}\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "であり、すべての成分が等しいので ",
        math(String.raw`A + B = B + A`),
        " である（行列の等号は成分ごと）。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_number_operators_commute の Step 1 の第 3 式が、反交換子が引数の順序に依らないことを行列の和の交換で示す段を、主張を置かずに使っていたので足した。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の六単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.add_comm_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowZeroScalarMultipleAndMatrixSumCommutative.lean。番号 ν^{-1} で Fin n の行列へ移し、この主張の成分の鎖を引く）。主張と証明は不変。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_mat_mult_associative",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "行列の積の結合律" },
    labels: ["mat_mult_associative"],
    lean: ["Ising2D.mat_mult_associative", "Ising2D.mat_mult_associative_apply", "Ising2D.mat_mult_associative_mulVec", "Ising2D.mat_mult_associative_tensorPow", "Ising2D.mat_mult_associative_mulVec_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n, p, q \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`B \in \mathrm{Mat}(n,p,\mathbb{C})`),
        "、",
        math(String.raw`C \in \mathrm{Mat}(p,q,\mathbb{C})`),
        " とする。積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`(AB)C = A(BC)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,q,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,q\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl((AB)C\bigr)_{ik}
&= \sum_{l=1}^{p} (AB)_{il}\,C_{lk}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\bigr)\\
&= \sum_{l=1}^{p} \Bigl(\sum_{j=1}^{n} A_{ij}\,B_{jl}\Bigr) C_{lk}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\ \text{を}\ (AB)_{il}\ \text{へ適用}\bigr)\\
&= \sum_{l=1}^{p} \sum_{j=1}^{n} (A_{ij}\,B_{jl})\,C_{lk}
&&\bigl(\because\ \mathbb{C}\ \text{の分配律を有限和の項の数だけ繰り返す }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \sum_{l=1}^{p} \sum_{j=1}^{n} A_{ij}\,(B_{jl}\,C_{lk})
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \sum_{j=1}^{n} \sum_{l=1}^{p} A_{ij}\,(B_{jl}\,C_{lk})
&&\bigl(\because\ \text{有限個の項の和の順序の入れ替え（}\mathbb{C}\ \text{の加法の結合律・交換律 }\blkref{complex_numbers_form_a_field}\text{）}\bigr)\\
&= \sum_{j=1}^{n} A_{ij} \Bigl(\sum_{l=1}^{p} B_{jl}\,C_{lk}\Bigr)
&&\bigl(\because\ \mathbb{C}\ \text{の分配律を有限和の項の数だけ繰り返す }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \sum_{j=1}^{n} A_{ij}\,(BC)_{jk}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\ \text{を}\ (BC)_{jk}\ \text{へ適用}\bigr)\\
&= \bigl(A(BC)\bigr)_{ik}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。行列の積の結合律は本文全体で根拠として使われていたが、述べるブロックが無かった。" +
          "可逆元の定義（def_invertible_elements_of_R）の検算のレビューで欠けが見つかり、成分計算の鎖で示した。",
        "2026-11-29（Lean の点検の直し、状態台帳の一対一の行「基本の演算律の具体版」）: 欄 lean に具体版 Ising2D.mat_mult_associative（成分の鎖は mat_mult_associative_apply。MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimMatMultAssociative.lean）と、Mat(2^M, ℂ) の場合の Ising2D.mat_mult_associative_tensorPow（同じフォルダの ClaimTensorPowMatMultAssociative.lean。番号 ν^{-1} で Fin n の行列へ移し、この主張の成分の鎖を引く）と、右の因子が数ベクトルの場合（q = 1）の Ising2D.mat_mult_associative_mulVec を足した。主張と証明は不変。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_identity_matrix_is_left_unit_of_mat_mult",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "単位行列を左から掛けても変わらない" },
    labels: ["identity_matrix_is_left_unit_of_mat_mult"],
    lean: ["Ising2D.identity_matrix_mul", "Ising2D.identity_matrix_mulVec", "Ising2D.identity_matrix_mulVec_apply", "Ising2D.identity_matrix_mul_apply", "Ising2D.identity_matrix_mul_tensorPow", "Ising2D.identity_matrix_mulVec_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。単位行列は ",
        ref("def_identity_matrix"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`I_{\mathrm{Mat}(m,\mathbb{C})}\,A = A`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(I_{\mathrm{Mat}(m,\mathbb{C})}\,A\bigr)_{ik}
&= \sum_{j=1}^{m} \bigl(I_{\mathrm{Mat}(m,\mathbb{C})}\bigr)_{ij}\,A_{jk}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\bigr)\\
&= \sum_{j=1}^{m} \delta_{ij}\,A_{jk}
&&\bigl(\because\ \text{単位行列の定義 }\blkref{def_identity_matrix}\bigr)\\
&= \delta_{ii}\,A_{ik} + \sum_{\substack{1 \leq j \leq m \\ j \neq i}} \delta_{ij}\,A_{jk}
&&\bigl(\because\ j = i\ \text{の項を分ける（}\mathbb{C}\ \text{の加法の結合律・交換律 }\blkref{complex_numbers_form_a_field}\text{）}\bigr)\\
&= 1_{\mathbb{C}}\,A_{ik} + \sum_{\substack{1 \leq j \leq m \\ j \neq i}} 0_{\mathbb{C}}\,A_{jk}
&&\bigl(\because\ \delta\ \text{の値 }\blkref{def_kronecker_delta}\bigr)\\
&= A_{ik} + \sum_{\substack{1 \leq j \leq m \\ j \neq i}} 0_{\mathbb{C}}\,A_{jk}
&&\bigl(\because\ 1_{\mathbb{C}}\ \text{は}\ \mathbb{C}\ \text{の積の単位元 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= A_{ik} + \sum_{\substack{1 \leq j \leq m \\ j \neq i}} 0_{\mathbb{C}}
&&\bigl(\because\ 0_{\mathbb{C}} z = 0_{\mathbb{C}}\ \blkref{complex_zero_times_is_zero}\ \text{を各項へ適用}\bigr)\\
&= A_{ik}
&&\bigl(\because\ 0_{\mathbb{C}}\ \text{は}\ \mathbb{C}\ \text{の加法の単位元で、これを項の数だけ繰り返す }\blkref{complex_numbers_form_a_field}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。単位行列を左から掛けても行列が変わらないことは本文全体で根拠として使われていたが、述べるブロックが無かった。" +
          "可逆元の定義（def_invertible_elements_of_R）の検算のレビューで欠けが見つかり、成分計算の鎖で示した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_identity_matrix_is_right_unit_of_mat_mult",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "単位行列を右から掛けても変わらない" },
    labels: ["identity_matrix_is_right_unit_of_mat_mult"],
    lean: ["Ising2D.mul_identity_matrix", "Ising2D.mul_identity_matrix_apply", "Ising2D.mul_identity_matrix_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。単位行列は ",
        ref("def_identity_matrix"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`A\,I_{\mathrm{Mat}(n,\mathbb{C})} = A`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(A\,I_{\mathrm{Mat}(n,\mathbb{C})}\bigr)_{ik}
&= \sum_{j=1}^{n} A_{ij}\,\bigl(I_{\mathrm{Mat}(n,\mathbb{C})}\bigr)_{jk}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\bigr)\\
&= \sum_{j=1}^{n} A_{ij}\,\delta_{jk}
&&\bigl(\because\ \text{単位行列の定義 }\blkref{def_identity_matrix}\bigr)\\
&= A_{ik}\,\delta_{kk} + \sum_{\substack{1 \leq j \leq n \\ j \neq k}} A_{ij}\,\delta_{jk}
&&\bigl(\because\ j = k\ \text{の項を分ける（}\mathbb{C}\ \text{の加法の結合律・交換律 }\blkref{complex_numbers_form_a_field}\text{）}\bigr)\\
&= A_{ik}\,1_{\mathbb{C}} + \sum_{\substack{1 \leq j \leq n \\ j \neq k}} A_{ij}\,0_{\mathbb{C}}
&&\bigl(\because\ \delta\ \text{の値 }\blkref{def_kronecker_delta}\bigr)\\
&= A_{ik} + \sum_{\substack{1 \leq j \leq n \\ j \neq k}} A_{ij}\,0_{\mathbb{C}}
&&\bigl(\because\ 1_{\mathbb{C}}\ \text{は}\ \mathbb{C}\ \text{の積の単位元 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= A_{ik} + \sum_{\substack{1 \leq j \leq n \\ j \neq k}} 0_{\mathbb{C}}
&&\bigl(\because\ z\,0_{\mathbb{C}} = 0_{\mathbb{C}}\ \blkref{complex_times_zero_is_zero}\ \text{を各項へ適用}\bigr)\\
&= A_{ik}
&&\bigl(\because\ 0_{\mathbb{C}}\ \text{は}\ \mathbb{C}\ \text{の加法の単位元で、これを項の数だけ繰り返す }\blkref{complex_numbers_form_a_field}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。単位行列を右から掛けても行列が変わらないことは本文全体で根拠として使われていたが、述べるブロックが無かった。" +
          "可逆元の定義（def_invertible_elements_of_R）の検算のレビューで欠けが見つかり、成分計算の鎖で示した。",
        "2026-11-01: 右から 0 を掛けた項を、積の交換律で左から掛ける形にしてから complex_zero_times_is_zero を使う 2 段を、" +
          "complex_times_zero_is_zero を引く 1 段にした（この主張に乗法の可換則は効いていない）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_scalar_multiple_factors_out_of_left_factor",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "左の因子のスカラー倍は行列の積の外へ出せる" },
    labels: ["scalar_multiple_factors_out_of_left_factor"],
    lean: ["Ising2D.smul_mul_matrix", "Ising2D.smul_mul_matrix_apply", "Ising2D.smul_mulVec_eq", "Ising2D.smul_mulVec_eq_apply", "Ising2D.smul_mul_matrix_tensorPow", "Ising2D.smul_mulVec_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`a \in \mathbb{C}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`B \in \mathrm{Mat}(n,p,\mathbb{C})`),
        " とする。スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`(aA)B = a(AB)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,p,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl((aA)B\bigr)_{ik}
&= \sum_{j=1}^{n} (aA)_{ij}\,B_{jk}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\bigr)\\
&= \sum_{j=1}^{n} (a\,A_{ij})\,B_{jk}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)\\
&= \sum_{j=1}^{n} a\,(A_{ij}\,B_{jk})
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= a \sum_{j=1}^{n} A_{ij}\,B_{jk}
&&\bigl(\because\ \mathbb{C}\ \text{の分配律を有限和の項の数だけ繰り返す }\blkref{complex_numbers_form_a_field}\bigr)\\
&= a\,(AB)_{ik}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\bigr)\\
&= \bigl(a(AB)\bigr)_{ik}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。左の因子のスカラー倍を行列の積の外へ出すことは本文全体で根拠として使われていたが、述べるブロックが無かった。" +
          "可逆元の定義（def_invertible_elements_of_R）の検算のレビューで欠けが見つかり、成分計算の鎖で示した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_scalar_multiple_factors_out_of_right_factor",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "右の因子のスカラー倍は行列の積の外へ出せる" },
    labels: ["scalar_multiple_factors_out_of_right_factor"],
    lean: ["Ising2D.mul_smul_matrix", "Ising2D.mul_smul_matrix_apply", "Ising2D.mul_smul_matrix_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`a \in \mathbb{C}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`B \in \mathrm{Mat}(n,p,\mathbb{C})`),
        " とする。スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`A(aB) = a(AB)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,p,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(A(aB)\bigr)_{ik}
&= \sum_{j=1}^{n} A_{ij}\,(aB)_{jk}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\bigr)\\
&= \sum_{j=1}^{n} A_{ij}\,(a\,B_{jk})
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)\\
&= \sum_{j=1}^{n} (A_{ij}\,a)\,B_{jk}
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \sum_{j=1}^{n} (a\,A_{ij})\,B_{jk}
&&\bigl(\because\ \mathbb{C}\ \text{の積の交換律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \sum_{j=1}^{n} a\,(A_{ij}\,B_{jk})
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= a \sum_{j=1}^{n} A_{ij}\,B_{jk}
&&\bigl(\because\ \mathbb{C}\ \text{の分配律を有限和の項の数だけ繰り返す }\blkref{complex_numbers_form_a_field}\bigr)\\
&= a\,(AB)_{ik}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\bigr)\\
&= \bigl(a(AB)\bigr)_{ik}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。右の因子のスカラー倍を行列の積の外へ出すことは本文全体で根拠として使われていたが、述べるブロックが無かった。" +
          "可逆元の定義（def_invertible_elements_of_R）の検算のレビューで欠けが見つかり、成分計算の鎖で示した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_negation_factors_out_of_left_factor",
    kind: "claim",
    title: { text: "左の因子の符号反転は行列の積の外へ出る" },
    labels: ["negation_factors_out_of_left_factor"],
    lean: ["Ising2D.neg_mul_matrix", "Ising2D.neg_mul_matrix_apply", "Ising2D.neg_mul_matrix_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`B \in \mathrm{Mat}(n,p,\mathbb{C})`),
        " とする。符号反転は ",
        ref("def_matrix_negation"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`(-A)B = -(AB)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,p,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl((-A)B\bigr)_{ik}
&= \sum_{j=1}^{n} (-A)_{ij}\,B_{jk}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\bigr)\\
&= \sum_{j=1}^{n} (-A_{ij})\,B_{jk}
&&\bigl(\because\ \text{符号反転の定義 }\blkref{def_matrix_negation}\bigr)\\
&= \sum_{j=1}^{n} \bigl((-1_{\mathbb{C}})\,A_{ij}\bigr)\,B_{jk}
&&\bigl(\because\ \blkref{multiply_by_minus_one}\bigr)\\
&= \sum_{j=1}^{n} (-1_{\mathbb{C}})\,(A_{ij}\,B_{jk})
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= (-1_{\mathbb{C}}) \sum_{j=1}^{n} A_{ij}\,B_{jk}
&&\bigl(\because\ \mathbb{C}\ \text{の分配律を有限和の項の数だけ繰り返す }\blkref{complex_numbers_form_a_field}\bigr)\\
&= (-1_{\mathbb{C}})\,(AB)_{ik}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\bigr)\\
&= -(AB)_{ik}
&&\bigl(\because\ \blkref{multiply_by_minus_one}\bigr)\\
&= \bigl(-(AB)\bigr)_{ik}
&&\bigl(\because\ \text{符号反転の定義 }\blkref{def_matrix_negation}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。matrix_exp_conjugation の Step 7 が「行列のスカラー倍と積の両立を c=−1 に取ること」と名前だけで根拠にしていた段を引けるよう足した。" +
          "−A は def_matrix_negation の成分ごとの符号反転であって (−1)A ではないので、スカラー倍の主張の特殊化としてではなく、成分計算の鎖で示した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_negation_factors_out_of_right_factor",
    kind: "claim",
    title: { text: "右の因子の符号反転は行列の積の外へ出る" },
    labels: ["negation_factors_out_of_right_factor"],
    lean: ["Ising2D.mul_neg_matrix", "Ising2D.mul_neg_matrix_apply", "Ising2D.mul_neg_matrix_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`B \in \mathrm{Mat}(n,p,\mathbb{C})`),
        " とする。符号反転は ",
        ref("def_matrix_negation"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`A(-B) = -(AB)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,p,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(A(-B)\bigr)_{ik}
&= \sum_{j=1}^{n} A_{ij}\,(-B)_{jk}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\bigr)\\
&= \sum_{j=1}^{n} A_{ij}\,(-B_{jk})
&&\bigl(\because\ \text{符号反転の定義 }\blkref{def_matrix_negation}\bigr)\\
&= \sum_{j=1}^{n} A_{ij}\,\bigl((-1_{\mathbb{C}})\,B_{jk}\bigr)
&&\bigl(\because\ \blkref{multiply_by_minus_one}\bigr)\\
&= \sum_{j=1}^{n} \bigl(A_{ij}\,(-1_{\mathbb{C}})\bigr)\,B_{jk}
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \sum_{j=1}^{n} \bigl((-1_{\mathbb{C}})\,A_{ij}\bigr)\,B_{jk}
&&\bigl(\because\ \mathbb{C}\ \text{の積の交換律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \sum_{j=1}^{n} (-1_{\mathbb{C}})\,(A_{ij}\,B_{jk})
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= (-1_{\mathbb{C}}) \sum_{j=1}^{n} A_{ij}\,B_{jk}
&&\bigl(\because\ \mathbb{C}\ \text{の分配律を有限和の項の数だけ繰り返す }\blkref{complex_numbers_form_a_field}\bigr)\\
&= (-1_{\mathbb{C}})\,(AB)_{ik}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\bigr)\\
&= -(AB)_{ik}
&&\bigl(\because\ \blkref{multiply_by_minus_one}\bigr)\\
&= \bigl(-(AB)\bigr)_{ik}
&&\bigl(\because\ \text{符号反転の定義 }\blkref{def_matrix_negation}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。matrix_exp_conjugation の Step 7 が「行列のスカラー倍と積の両立を c=−1 に取ること」と名前だけで根拠にしていた段を引けるよう足した。" +
          "−B は def_matrix_negation の成分ごとの符号反転であって (−1)B ではないので、スカラー倍の主張の特殊化としてではなく、成分計算の鎖で示した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_finite_sum_of_complex_sums",
    kind: "claim",
    title: { text: "複素数の和の有限和は有限和の和" },
    labels: ["finite_sum_of_complex_sums"],
    lean: ["Ising2D.finite_sum_of_complex_sums", "Ising2D.finite_sum_of_complex_sums_succ", "Ising2D.finite_sum_of_complex_sums_step"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 0}`),
        "、",
        math(String.raw`a_1,\dots,a_n, b_1,\dots,b_n \in \mathbb{C}`),
        " とする。有限和は ",
        ref("def_finite_sum_of_complex_numbers"),
        "、和は ",
        ref("definition_of_cc"),
        " の和による。このとき",
      ]),
      displayMath(String.raw`\sum_{j=1}^{n} (a_j + b_j) = \Bigl(\sum_{j=1}^{n} a_j\Bigr) + \Bigl(\sum_{j=1}^{n} b_j\Bigr)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`n = 0`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{0} (a_j + b_j)
&= 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ \text{の}\ \textstyle\sum_{j=1}^{0} z_j := 0_{\mathbb{C}}\ (z_j \to a_j + b_j)\bigr)\\
&= 0_{\mathbb{C}} + 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の加法の単位元}\ z + 0_{\mathbb{C}} = z\ (z \to 0_{\mathbb{C}})\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\sum_{j=1}^{0} a_j\Bigr) + \Bigl(\sum_{j=1}^{0} b_j\Bigr)
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ \text{の}\ \textstyle\sum_{j=1}^{0} z_j := 0_{\mathbb{C}}\ (z_j \to a_j;\ z_j \to b_j)\ \text{を右辺から左辺へ 2 か所同時適用}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        " は ",
        math(String.raw`n`),
        " についての帰納法で示す。",
        math(String.raw`n = 1`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{1} (a_j + b_j)
&= a_1 + b_1
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\bigr)\\
&= \Bigl(\sum_{j=1}^{1} a_j\Bigr) + \Bigl(\sum_{j=1}^{1} b_j\Bigr)
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\text{ を 2 か所へ同時適用}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`n`),
        " で成り立つと仮定し、",
        math(String.raw`a_1,\dots,a_{n+1}, b_1,\dots,b_{n+1} \in \mathbb{C}`),
        " を取る。",
        math(String.raw`\alpha := \sum_{j=1}^{n} a_j`),
        "、",
        math(String.raw`\beta := \sum_{j=1}^{n} b_j`),
        " とおく（",
        math(String.raw`\alpha, \beta \in \mathbb{C}`),
        "）。",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{n+1} (a_j + b_j)
&= \Bigl(\sum_{j=1}^{n} (a_j + b_j)\Bigr) + (a_{n+1} + b_{n+1})
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\bigr)\\
&= (\alpha + \beta) + (a_{n+1} + b_{n+1})
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&= \alpha + \bigl(\beta + (a_{n+1} + b_{n+1})\bigr)
&&\bigl(\because\ \mathbb{C}\ \text{の和の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \alpha + \bigl((\beta + a_{n+1}) + b_{n+1}\bigr)
&&\bigl(\because\ \mathbb{C}\ \text{の和の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \alpha + \bigl((a_{n+1} + \beta) + b_{n+1}\bigr)
&&\bigl(\because\ \mathbb{C}\ \text{の和の交換律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \alpha + \bigl(a_{n+1} + (\beta + b_{n+1})\bigr)
&&\bigl(\because\ \mathbb{C}\ \text{の和の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= (\alpha + a_{n+1}) + (\beta + b_{n+1})
&&\bigl(\because\ \mathbb{C}\ \text{の和の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \Bigl(\sum_{j=1}^{n+1} a_j\Bigr) + \Bigl(\sum_{j=1}^{n+1} b_j\Bigr)
&&\bigl(\because\ \alpha, \beta\ \text{の置き方と }\blkref{def_finite_sum_of_complex_numbers}\text{ を 2 か所へ同時適用}\bigr)
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。行列の積が右の因子の和・左の因子の和に分配すること（mat_mult_distributes_over_sum_in_right_factor・mat_mult_distributes_over_sum_in_left_factor）の成分の鎖で、" +
          "項ごとの和の有限和を二つの有限和に分ける段を引けるよう足した。和の結合律・交換律の適用を、帰納法の 1 段ずつに割った。",
        "2026-11-25（Lean の点検の直し、状態台帳の行「有限和と有限集合の記号」の三単位目）: def_finite_sum_of_complex_numbers が項の無い族の和 Σ_{j=1}^{0} z_j := 0_ℂ を定めたので、主張の n の範囲を ℤ_{≥1} から ℤ_{≥0} へ広げ、証明の冒頭に n = 0 の鎖（空の和の式と加法の単位元）を足した。n ≥ 1 の帰納法の鎖は変えていない。Lean の n = 0 の段は Fin.sum_univ_zero から finset_sum_fin_complex_eq_finite_sum_of_complex_numbers の空の和の式へ替えた。数値検証に n = 0 を足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_finite_sum_of_matrix_sums",
    kind: "claim",
    title: { text: "行列の和の有限和は有限和の和に等しい" },
    labels: ["finite_sum_of_matrix_sums"],
    lean: ["Ising2D.finite_sum_of_matrix_sums", "Ising2D.finite_sum_of_matrix_sums_apply"],
    statement: [
      paragraph([
        math(String.raw`m, n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X_1,\dots,X_r, Y_1,\dots,Y_r \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。行列の有限和は ",
        ref("def_finite_sum_of_matrices"),
        "、行列の和は ",
        ref("def_matrix_sum"),
        " による。このとき",
      ]),
      displayMath(String.raw`\sum_{j=1}^{r} (X_j + Y_j) = \Bigl(\sum_{j=1}^{r} X_j\Bigr) + \Bigl(\sum_{j=1}^{r} Y_j\Bigr)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{j=1}^{r} (X_j + Y_j)\Bigr)_{ik}
&= \sum_{j=1}^{r} (X_j + Y_j)_{ik}
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\bigr)\\
&= \sum_{j=1}^{r} \bigl((X_j)_{ik} + (Y_j)_{ik}\bigr)
&&\bigl(\because\ \blkref{def_matrix_sum}\text{ を }r\text{ 個の項へ同時適用}\bigr)\\
&= \Bigl(\sum_{j=1}^{r} (X_j)_{ik}\Bigr) + \Bigl(\sum_{j=1}^{r} (Y_j)_{ik}\Bigr)
&&\bigl(\because\ \blkref{finite_sum_of_complex_sums}\ (\text{項の個数を }r\text{、}a_j \to (X_j)_{ik},\ b_j \to (Y_j)_{ik})\bigr)\\
&= \Bigl(\sum_{j=1}^{r} X_j\Bigr)_{ik} + \Bigl(\sum_{j=1}^{r} Y_j\Bigr)_{ik}
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\text{ を右辺から左辺へ、2 箇所へ同時適用}\bigr)\\
&= \Bigl(\Bigl(\sum_{j=1}^{r} X_j\Bigr) + \Bigl(\sum_{j=1}^{r} Y_j\Bigr)\Bigr)_{ik}
&&\bigl(\because\ \blkref{def_matrix_sum}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-13（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。Z_Y_linearly_independent の Step 6 を、係数の族をクロネッカーのデルタで置いて基底の線型独立性へつなぐ鎖に書き直すとき、項ごとの和の有限和を二つの有限和に分ける段を引けるよう足した。複素数の版 finite_sum_of_complex_sums を成分へ当てはめる。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_mat_mult_distributes_over_sum_in_right_factor",
    kind: "claim",
    title: { text: "行列の積は右の因子の和に分配する" },
    labels: ["mat_mult_distributes_over_sum_in_right_factor"],
    lean: ["Ising2D.mul_add_matrix", "Ising2D.mul_add_matrix_apply", "Ising2D.mul_add_matrix_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`B, C \in \mathrm{Mat}(n,p,\mathbb{C})`),
        " とする。和は ",
        ref("def_matrix_sum"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`A(B + C) = AB + AC`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,p,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(A(B + C)\bigr)_{ik}
&= \sum_{j=1}^{n} A_{ij}\,(B + C)_{jk}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\bigr)\\
&= \sum_{j=1}^{n} A_{ij}\,(B_{jk} + C_{jk})
&&\bigl(\because\ \text{行列の和の定義 }\blkref{def_matrix_sum}\bigr)\\
&= \sum_{j=1}^{n} \bigl(A_{ij}\,B_{jk} + A_{ij}\,C_{jk}\bigr)
&&\bigl(\because\ \mathbb{C}\ \text{の分配律 }\blkref{complex_numbers_form_a_field}\text{ を各項へ同時適用}\bigr)\\
&= \Bigl(\sum_{j=1}^{n} A_{ij}\,B_{jk}\Bigr) + \Bigl(\sum_{j=1}^{n} A_{ij}\,C_{jk}\Bigr)
&&\bigl(\because\ \blkref{finite_sum_of_complex_sums}\bigr)\\
&= (AB)_{ik} + (AC)_{ik}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\text{ を 2 か所へ同時適用}\bigr)\\
&= (AB + AC)_{ik}
&&\bigl(\because\ \text{行列の和の定義 }\blkref{def_matrix_sum}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。linearity_of_T の証明が「左からの行列積の分配法則」と名前だけで根拠にしていた段を引けるよう足した。" +
          "sign_flip_conjugation の Step 3 の「共役の ℂ 線型性」（有限和への適用）は、いまは名前だけの根拠であり、共役が和を保つことを示す主張を経てこの主張を引くよう直す予定である。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の九単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.mul_add_matrix_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowMatMultDistributesOverSum.lean。番号 ν^{-1} で Fin n の行列へ移し、この主張の成分の鎖を引く）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_mat_mult_distributes_over_sum_in_left_factor",
    kind: "claim",
    title: { text: "行列の積は左の因子の和に分配する" },
    labels: ["mat_mult_distributes_over_sum_in_left_factor"],
    lean: ["Ising2D.add_mul_matrix", "Ising2D.add_mul_matrix_apply", "Ising2D.add_mul_matrix_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`C \in \mathrm{Mat}(n,p,\mathbb{C})`),
        " とする。和は ",
        ref("def_matrix_sum"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`(A + B)C = AC + BC`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,p,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl((A + B)C\bigr)_{ik}
&= \sum_{j=1}^{n} (A + B)_{ij}\,C_{jk}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\bigr)\\
&= \sum_{j=1}^{n} (A_{ij} + B_{ij})\,C_{jk}
&&\bigl(\because\ \text{行列の和の定義 }\blkref{def_matrix_sum}\bigr)\\
&= \sum_{j=1}^{n} \bigl(A_{ij}\,C_{jk} + B_{ij}\,C_{jk}\bigr)
&&\bigl(\because\ \mathbb{C}\ \text{の分配律 }\blkref{complex_numbers_form_a_field}\text{ を各項へ同時適用}\bigr)\\
&= \Bigl(\sum_{j=1}^{n} A_{ij}\,C_{jk}\Bigr) + \Bigl(\sum_{j=1}^{n} B_{ij}\,C_{jk}\Bigr)
&&\bigl(\because\ \blkref{finite_sum_of_complex_sums}\bigr)\\
&= (AC)_{ik} + (BC)_{ik}
&&\bigl(\because\ \text{行列の積の定義 }\blkref{mat_mult}\text{ を 2 か所へ同時適用}\bigr)\\
&= (AC + BC)_{ik}
&&\bigl(\because\ \text{行列の和の定義 }\blkref{def_matrix_sum}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。linearity_of_T の証明が「右からの行列積の分配法則」と名前だけで根拠にしていた段を引けるよう足した。" +
          "sign_flip_conjugation の Step 3 の「共役の ℂ 線型性」（有限和への適用）は、いまは名前だけの根拠であり、共役が和を保つことを示す主張を経てこの主張を引くよう直す予定である。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の九単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.add_mul_matrix_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowMatMultDistributesOverSum.lean。番号 ν^{-1} で Fin n の行列へ移し、この主張の成分の鎖を引く）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_negation_is_scalar_multiple_by_minus_one",
    kind: "claim",
    title: { text: "行列の符号反転は −1 倍に等しい" },
    labels: ["negation_is_scalar_multiple_by_minus_one"],
    lean: ["Ising2D.neg_eq_neg_one_smul_matrix", "Ising2D.neg_eq_neg_one_smul_matrix_apply", "Ising2D.neg_eq_neg_one_smul_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。符号反転は ",
        ref("def_matrix_negation"),
        "、スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        " による。このとき",
      ]),
      displayMath(String.raw`-A = (-1_{\mathbb{C}})\,A`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`j \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
(-A)_{ij}
&= -A_{ij}
&&\bigl(\because\ \text{符号反転の定義 }\blkref{def_matrix_negation}\bigr)\\
&= (-1_{\mathbb{C}})\,A_{ij}
&&\bigl(\because\ \blkref{multiply_by_minus_one}\bigr)\\
&= \bigl((-1_{\mathbb{C}})\,A\bigr)_{ij}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。sign_flip_conjugation の Step 1 が「パウリ行列の積」と名前だけで根拠にしていた σ_k^zσ_k^x = −(σ_k^xσ_k^z) を一ステップ一定理に割ると、" +
          "サイト k の因子の符号反転をクロネッカー積の外へ出す段で kronecker_multilinear（スカラー倍についての線型性）を使うために、−C を (−1)C に書き直す段が要るので足した。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の十単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.neg_eq_neg_one_smul_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowNegationIsScalarMultipleByMinusOne.lean。番号 ν^{-1} で Fin n の行列へ移し、この主張の成分の鎖を引く）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_scalar_multiple_of_negated_matrix",
    kind: "claim",
    title: { text: "符号反転した行列のスカラー倍はスカラー倍の符号反転に等しい" },
    labels: ["scalar_multiple_of_negated_matrix"],
    lean: ["Ising2D.smul_neg_matrix", "Ising2D.smul_neg_matrix_apply", "Ising2D.smul_neg_matrix_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`a \in \mathbb{C}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、符号反転は ",
        ref("def_matrix_negation"),
        " による。このとき",
      ]),
      displayMath(String.raw`a(-A) = -(aA)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`j \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(a(-A)\bigr)_{ij}
&= a\,(-A)_{ij}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)\\
&= a\,(-A_{ij})
&&\bigl(\because\ \text{符号反転の定義 }\blkref{def_matrix_negation}\bigr)\\
&= a\,\bigl((-1_{\mathbb{C}})\,A_{ij}\bigr)
&&\bigl(\because\ \blkref{multiply_by_minus_one}\bigr)\\
&= \bigl(a\,(-1_{\mathbb{C}})\bigr)\,A_{ij}
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \bigl((-1_{\mathbb{C}})\,a\bigr)\,A_{ij}
&&\bigl(\because\ \mathbb{C}\ \text{の積の交換律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= (-1_{\mathbb{C}})\,(a\,A_{ij})
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= -(a\,A_{ij})
&&\bigl(\because\ \blkref{multiply_by_minus_one}\bigr)\\
&= -(aA)_{ij}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)\\
&= \bigl(-(aA)\bigr)_{ij}
&&\bigl(\because\ \text{符号反転の定義 }\blkref{def_matrix_negation}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。sign_flip_conjugation の Step 4 が「共役はスカラー倍を保つ」と名前だけで根拠にしていた鎖を一ステップ一定理に割ると、" +
          "iK_1(−H_1^{(+)}) = −(iK_1H_1^{(+)}) の段が要るので足した。−A は def_matrix_negation の成分ごとの符号反転であって (−1)A ではないので、スカラー倍の結合律の特殊化としてではなく、成分計算の鎖で示した。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の十六単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.smul_neg_matrix_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowScalarMultipleOfNegatedMatrix.lean。番号 ν^{-1} で Fin n の行列へ移して、この証明の成分の鎖を引く）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_matrix_double_negation",
    kind: "claim",
    title: { text: "行列の符号反転を二回施すと元に戻る" },
    labels: ["matrix_double_negation"],
    lean: ["Ising2D.neg_neg_matrix", "Ising2D.neg_neg_matrix_apply", "Ising2D.neg_neg_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。符号反転は ",
        ref("def_matrix_negation"),
        " による。このとき",
      ]),
      displayMath(String.raw`-(-A) = A`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`j \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(-(-A)\bigr)_{ij}
&= -\bigl((-A)_{ij}\bigr)
&&\bigl(\because\ \text{符号反転の定義 }\blkref{def_matrix_negation}\bigr)\\
&= -(-A_{ij})
&&\bigl(\because\ \text{符号反転の定義 }\blkref{def_matrix_negation}\bigr)\\
&= (-1_{\mathbb{C}})\,\bigl((-1_{\mathbb{C}})\,A_{ij}\bigr)
&&\bigl(\because\ \blkref{multiply_by_minus_one}\text{ を 2 か所へ同時適用}\bigr)\\
&= \bigl((-1_{\mathbb{C}})\,(-1_{\mathbb{C}})\bigr)\,A_{ij}
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= 1_{\mathbb{C}}\,A_{ij}
&&\bigl(\because\ \blkref{minus_one_times_minus_one_is_one_in_cc}\bigr)\\
&= A_{ij}
&&\bigl(\because\ 1_{\mathbb{C}}\ \text{は}\ \mathbb{C}\ \text{の積の単位元 }\blkref{complex_numbers_form_a_field}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。sign_flip_conjugation の Step 1 の合成の段で、k が奇数のときの Uσ_k^yU^{-1} が −(−σ_k^y) になり、" +
          "σ_k^y へ戻す段を引けるよう足した。−A は def_matrix_negation の成分ごとの符号反転なので、成分計算の鎖で示した。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の八単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.neg_neg_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowDoubleNegation.lean。番号 ν^{-1} で Fin n の行列へ移し、この主張の成分の鎖を引く）。主張と証明は不変。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_negation_distributes_over_matrix_sum",
    kind: "claim",
    title: { text: "行列の和の符号反転は符号反転の和に等しい" },
    labels: ["negation_distributes_over_matrix_sum"],
    lean: ["Ising2D.neg_add_matrix", "Ising2D.neg_add_matrix_apply", "Ising2D.neg_add_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。符号反転は ",
        ref("def_matrix_negation"),
        "、和は ",
        ref("def_matrix_sum"),
        " による。このとき",
      ]),
      displayMath(String.raw`-(A + B) = (-A) + (-B)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`j \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(-(A + B)\bigr)_{ij}
&= -\bigl((A + B)_{ij}\bigr)
&&\bigl(\because\ \text{符号反転の定義 }\blkref{def_matrix_negation}\bigr)\\
&= -(A_{ij} + B_{ij})
&&\bigl(\because\ \text{和の定義 }\blkref{def_matrix_sum}\bigr)\\
&= (-1_{\mathbb{C}})\,(A_{ij} + B_{ij})
&&\bigl(\because\ \blkref{multiply_by_minus_one}\bigr)\\
&= (-1_{\mathbb{C}})\,A_{ij} + (-1_{\mathbb{C}})\,B_{ij}
&&\bigl(\because\ \mathbb{C}\ \text{の分配律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= (-A_{ij}) + (-B_{ij})
&&\bigl(\because\ \blkref{multiply_by_minus_one}\text{ を 2 か所へ同時適用}\bigr)\\
&= (-A)_{ij} + (-B)_{ij}
&&\bigl(\because\ \text{符号反転の定義 }\blkref{def_matrix_negation}\text{ を 2 か所へ同時適用}\bigr)\\
&= \bigl((-A) + (-B)\bigr)_{ij}
&&\bigl(\because\ \text{和の定義 }\blkref{def_matrix_sum}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。sign_flip_conjugation の Step 3 の H_2 の鎖で、符号反転した項の有限和 Σ(−(Z_mY_m)) を −Σ Z_mY_m にまとめる段（finite_sum_of_negated_matrices）の帰納法の段に要るので足した。" +
          "−A は def_matrix_negation の成分ごとの符号反転なので、成分計算の鎖で示した。",
        "2026-11-26（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の四単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.neg_add_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimNegationDistributesOverTensorPowSum.lean。番号 ν^{-1} で Fin n の行列へ移し、この主張の成分の鎖を引く）。主張と証明は不変。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_finite_sum_of_negated_matrices",
    kind: "claim",
    title: { text: "符号反転した行列の有限和は有限和の符号反転に等しい" },
    labels: ["finite_sum_of_negated_matrices"],
    lean: ["Ising2D.neg_finite_sum_of_matrices"],
    statement: [
      paragraph([
        math(String.raw`m, n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X_1,\dots,X_r \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。有限和は ",
        ref("def_finite_sum_of_matrices"),
        "、符号反転は ",
        ref("def_matrix_negation"),
        " による。このとき",
      ]),
      displayMath(String.raw`\sum_{j=1}^{r} (-X_j) = -\sum_{j=1}^{r} X_j`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([math(String.raw`r`), " についての帰納法で示す。", math(String.raw`r = 1`), " のとき"]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{1} (-X_j)
&= -X_1
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\ \text{（項 } -X_j\text{）}\bigr)\\
&= -\sum_{j=1}^{1} X_j
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`r`),
        " で成り立つと仮定すると、",
        math(String.raw`X_1,\dots,X_{r+1} \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{r+1} (-X_j)
&= \Bigl(\sum_{j=1}^{r} (-X_j)\Bigr) + (-X_{r+1})
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\ \text{（項 } -X_j\text{）}\bigr)\\
&= \Bigl(-\sum_{j=1}^{r} X_j\Bigr) + (-X_{r+1})
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&= -\Bigl(\Bigl(\sum_{j=1}^{r} X_j\Bigr) + X_{r+1}\Bigr)
&&\bigl(\because\ \blkref{negation_distributes_over_matrix_sum}\ \bigl(A = \textstyle\sum_{j=1}^{r} X_j,\ B = X_{r+1}\bigr)\bigr)\\
&= -\sum_{j=1}^{r+1} X_j
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\bigr)
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。sign_flip_conjugation の Step 3 の H_2 の鎖 UH_2U^{-1} = Σ T_U(Z_mY_m) = Σ(−(Z_mY_m)) = −Σ Z_mY_m の最後の段を引けるよう足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_matrix_difference_is_sum_with_negation",
    kind: "claim",
    title: { text: "行列の差は符号反転した行列との和に等しい" },
    labels: ["matrix_difference_is_sum_with_negation"],
    lean: ["Ising2D.matrix_sub_eq_add_neg", "Ising2D.matrix_sub_eq_add_neg_apply", "Ising2D.sub_eq_add_neg_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。差は ",
        ref("def_matrix_difference"),
        "、符号反転は ",
        ref("def_matrix_negation"),
        "、和は ",
        ref("def_matrix_sum"),
        " による。このとき",
      ]),
      displayMath(String.raw`A - B = A + (-B)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`j \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
(A - B)_{ij}
&= A_{ij} - B_{ij}
&&\bigl(\because\ \text{差の定義 }\blkref{def_matrix_difference}\bigr)\\
&= A_{ij} + (-B_{ij})
&&\bigl(\because\ \text{複素数の差の定義 }\blkref{def_complex_difference}\bigr)\\
&= A_{ij} + (-B)_{ij}
&&\bigl(\because\ \text{符号反転の定義 }\blkref{def_matrix_negation}\bigr)\\
&= \bigl(A + (-B)\bigr)_{ij}
&&\bigl(\because\ \text{和の定義 }\blkref{def_matrix_sum}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。sign_flip_conjugation の Step 3 の H_1^{(+)} の鎖は差 Σ Y_mZ_{m+1} − Y_{M_col}Z_1 を含むので、差を和と符号反転へ戻す段（difference_of_negated_matrices・matrix_conjugation_preserves_difference）に要る。" +
          "行列の差 def_matrix_difference は成分の複素数の差で定まり、和と符号反転とは別に定義されているので、成分計算の鎖で示した。",
        "2026-11-26（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の三単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.sub_eq_add_neg_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowDifferenceIsSumWithNegation.lean。番号 ν^{-1} で Fin n の行列へ移し、この主張の成分の鎖を引く）。主張と証明は不変。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_difference_of_negated_matrices",
    kind: "claim",
    title: { text: "符号反転した行列の差は差の符号反転に等しい" },
    labels: ["difference_of_negated_matrices"],
    lean: ["Ising2D.neg_sub_neg_matrix", "Ising2D.neg_sub_neg_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。差は ",
        ref("def_matrix_difference"),
        "、符号反転は ",
        ref("def_matrix_negation"),
        " による。このとき",
      ]),
      displayMath(String.raw`(-A) - (-B) = -(A - B)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      displayMath(String.raw`\begin{aligned}
(-A) - (-B)
&= (-A) + \bigl(-(-B)\bigr)
&&\bigl(\because\ \blkref{matrix_difference_is_sum_with_negation}\ (A \to -A,\ B \to -B)\bigr)\\
&= -\bigl(A + (-B)\bigr)
&&\bigl(\because\ \blkref{negation_distributes_over_matrix_sum}\ (A \to A,\ B \to -B)\bigr)\\
&= -(A - B)
&&\bigl(\because\ \blkref{matrix_difference_is_sum_with_negation}\ \text{を}\ -(\cdot)\ \text{の中へ右辺から左辺へ}\bigr)
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。sign_flip_conjugation の Step 3 の H_1^{(+)} の鎖で、Σ(−(Y_mZ_{m+1})) − (−(Y_{M_col}Z_1)) を −H_1^{(+)} にまとめる段を引けるよう足した。" +
          "行列の等号の 3 行の鎖で、二重の符号反転 −(−B) は B へ戻さずに negation_distributes_over_matrix_sum の右辺として読む。",
        "2026-11-26（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の四単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.neg_sub_neg_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowDifferenceIsSumWithNegation.lean。この主張の 3 行の行列の等号の鎖を、matrix_difference_is_sum_with_negation と negation_distributes_over_matrix_sum の Mat(2^M, ℂ) の具体版で引く）。主張と証明は不変。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_scalar_multiple_distributes_over_matrix_difference",
    kind: "claim",
    title: { text: "スカラー倍は行列の差に分配する" },
    labels: ["scalar_multiple_distributes_over_matrix_difference"],
    lean: ["Ising2D.matrix_smul_sub", "Ising2D.matrix_smul_sub_apply", "Ising2D.smul_sub_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`c \in \mathbb{C}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(m,p,\mathbb{C})`),
        " とする。スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、差は ",
        ref("def_matrix_difference"),
        " による。このとき",
      ]),
      displayMath(String.raw`c(A - B) = cA - cB`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,p,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(c(A - B)\bigr)_{ik}
&= c\,(A - B)_{ik}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)\\
&= c\,(A_{ik} - B_{ik})
&&\bigl(\because\ \text{差の定義 }\blkref{def_matrix_difference}\bigr)\\
&= c\,\bigl(A_{ik} + (-B_{ik})\bigr)
&&\bigl(\because\ \blkref{def_complex_difference}\bigr)\\
&= c\,A_{ik} + c\,(-B_{ik})
&&\bigl(\because\ \mathbb{C}\ \text{の分配律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= c\,A_{ik} + c\,\bigl((-1_{\mathbb{C}})\,B_{ik}\bigr)
&&\bigl(\because\ \blkref{multiply_by_minus_one}\bigr)\\
&= c\,A_{ik} + \bigl(c\,(-1_{\mathbb{C}})\bigr)\,B_{ik}
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= c\,A_{ik} + \bigl((-1_{\mathbb{C}})\,c\bigr)\,B_{ik}
&&\bigl(\because\ \mathbb{C}\ \text{の積の交換律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= c\,A_{ik} + (-1_{\mathbb{C}})\,(c\,B_{ik})
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= c\,A_{ik} + \bigl(-(c\,B_{ik})\bigr)
&&\bigl(\because\ \blkref{multiply_by_minus_one}\bigr)\\
&= c\,A_{ik} - c\,B_{ik}
&&\bigl(\because\ \blkref{def_complex_difference}\bigr)\\
&= (cA)_{ik} - (cB)_{ik}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\ \text{を 2 箇所へ適用}\bigr)\\
&= (cA - cB)_{ik}
&&\bigl(\because\ \text{差の定義 }\blkref{def_matrix_difference}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。matrix_exp_conjugation の Step 1 の ad_X(cZ) の鎖が「スカラー倍の分配律」と名前だけで根拠にしていた段を引けるよう足した。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の十三単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.smul_sub_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowScalarMultipleDistributesOverMatrixDifference.lean。番号 ν^{-1} で Fin n の行列へ移し、この証明の成分の鎖を引く）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_scalar_multiple_distributes_over_matrix_sum",
    kind: "claim",
    title: { text: "スカラー倍は行列の和に分配する" },
    labels: ["scalar_multiple_distributes_over_matrix_sum"],
    lean: ["Ising2D.matrix_smul_add", "Ising2D.matrix_smul_add_apply", "Ising2D.smul_add_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`c \in \mathbb{C}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、和は ",
        ref("def_matrix_sum"),
        " による。このとき",
      ]),
      displayMath(String.raw`c(A + B) = cA + cB`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`j \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(c(A + B)\bigr)_{ij}
&= c\,(A + B)_{ij}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)\\
&= c\,(A_{ij} + B_{ij})
&&\bigl(\because\ \text{和の定義 }\blkref{def_matrix_sum}\bigr)\\
&= c\,A_{ij} + c\,B_{ij}
&&\bigl(\because\ \mathbb{C}\ \text{の分配律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= (cA)_{ij} + (cB)_{ij}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\ \text{を 2 箇所へ適用}\bigr)\\
&= (cA + cB)_{ij}
&&\bigl(\because\ \text{和の定義 }\blkref{def_matrix_sum}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。スカラー倍を有限和の外へ出す finite_sum_of_scalar_multiples の帰納法の段に要るので足した。" +
          "iH_is_real_symmetric の Step 1・Step 2 の鎖が「スカラー倍の和の分配」と名前だけで根拠にしていた段を、その主張で引けるようにするためである。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の十四単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.smul_add_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowScalarMultipleDistributesOverMatrixSum.lean。番号 ν^{-1} で Fin n の行列へ移し、この証明の成分の鎖を引く）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_scalar_sum_distributes_over_matrix",
    kind: "claim",
    title: { text: "係数の和によるスカラー倍は各係数のスカラー倍の和に等しい" },
    labels: ["scalar_sum_distributes_over_matrix"],
    lean: ["Ising2D.matrix_add_smul", "Ising2D.matrix_add_smul_apply"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`a, b \in \mathbb{C}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、和は ",
        ref("def_matrix_sum"),
        " による。このとき",
      ]),
      displayMath(String.raw`(a + b)A = aA + bA`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`j \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl((a + b)A\bigr)_{ij}
&= (a + b)\,A_{ij}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)\\
&= a\,A_{ij} + b\,A_{ij}
&&\bigl(\because\ \mathbb{C}\ \text{の分配律 }(a+b)c=ac+bc\ (c \to A_{ij})\text{。}\blkref{complex_numbers_form_a_field}\bigr)\\
&= (aA)_{ij} + (bA)_{ij}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\ \text{を 2 箇所へ適用}\bigr)\\
&= (aA + bA)_{ij}
&&\bigl(\because\ \text{和の定義 }\blkref{def_matrix_sum}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-13（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。Z_Y_linearly_independent の Step 6 を、係数の族をクロネッカーのデルタで置いて基底の線型独立性へつなぐ鎖に書き直すとき、係数の和 d_q を F_q に掛ける段を引けるよう足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_finite_sum_of_scalar_multiples",
    kind: "claim",
    title: { text: "スカラー倍した行列の有限和は有限和のスカラー倍に等しい" },
    labels: ["finite_sum_of_scalar_multiples"],
    lean: ["Ising2D.finite_sum_smul_of_matrices"],
    statement: [
      paragraph([
        math(String.raw`m, n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`c \in \mathbb{C}`),
        "、",
        math(String.raw`X_1,\dots,X_r \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。有限和は ",
        ref("def_finite_sum_of_matrices"),
        "、スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        " による。このとき",
      ]),
      displayMath(String.raw`\sum_{j=1}^{r} (cX_j) = c\sum_{j=1}^{r} X_j`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([math(String.raw`r`), " についての帰納法で示す。", math(String.raw`r = 1`), " のとき"]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{1} (cX_j)
&= cX_1
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\ \text{（項 } cX_j\text{）}\bigr)\\
&= c\sum_{j=1}^{1} X_j
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`r`),
        " で成り立つと仮定すると、",
        math(String.raw`X_1,\dots,X_{r+1} \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{r+1} (cX_j)
&= \Bigl(\sum_{j=1}^{r} (cX_j)\Bigr) + cX_{r+1}
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\ \text{（項 } cX_j\text{）}\bigr)\\
&= \Bigl(c\sum_{j=1}^{r} X_j\Bigr) + cX_{r+1}
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&= c\Bigl(\Bigl(\sum_{j=1}^{r} X_j\Bigr) + X_{r+1}\Bigr)
&&\bigl(\because\ \blkref{scalar_multiple_distributes_over_matrix_sum}\ \bigl(A \to \textstyle\sum_{j=1}^{r} X_j,\ B \to X_{r+1}\bigr)\ \text{を右辺から左辺へ}\bigr)\\
&= c\sum_{j=1}^{r+1} X_j
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\bigr)
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。iH_is_real_symmetric の Step 1 の Σ(−iσ_m^x) = −iΣσ_m^x と、Step 2 の Σ(−iσ_m^zσ_{m+1}^z) = −iΣσ_m^zσ_{m+1}^z が" +
          "「スカラー倍の和の分配」と名前だけで根拠にしていた段を引けるよう足した。finite_sum_of_negated_matrices と同じ帰納法の形で示した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_finite_sum_of_scalar_multiples_of_one_matrix",
    kind: "claim",
    title: { text: "一つの行列のスカラー倍の有限和は係数の有限和によるスカラー倍に等しい" },
    labels: ["finite_sum_of_scalar_multiples_of_one_matrix"],
    lean: ["Ising2D.finite_sum_smul_one_matrix", "Ising2D.finite_sum_smul_one_matrix_apply"],
    statement: [
      paragraph([
        math(String.raw`m, n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`c_1,\dots,c_r \in \mathbb{C}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。行列の有限和は ",
        ref("def_finite_sum_of_matrices"),
        "、複素数の有限和は ",
        ref("def_finite_sum_of_complex_numbers"),
        "、スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        " による。このとき",
      ]),
      displayMath(String.raw`\sum_{j=1}^{r} (c_jA) = \Bigl(\sum_{j=1}^{r} c_j\Bigr)A`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{j=1}^{r} (c_jA)\Bigr)_{ik}
&= \sum_{j=1}^{r} (c_jA)_{ik}
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\bigr)\\
&= \sum_{j=1}^{r} c_j\,A_{ik}
&&\bigl(\because\ \blkref{def_matrix_scalar_multiple}\text{ を }r\text{ 個の項へ同時適用}\bigr)\\
&= \Bigl(\sum_{j=1}^{r} c_j\Bigr)A_{ik}
&&\bigl(\because\ \mathbb{C}\text{ の有限和の分配律}\bigr)\\
&= \Bigl(\Bigl(\sum_{j=1}^{r} c_j\Bigr)A\Bigr)_{ik}
&&\bigl(\because\ \blkref{def_matrix_scalar_multiple}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（全証明の SageMath 検算 anticommutator_of_check_Z_Y）: 原文（Typst）に対応ブロックは無い。anticommutator_of_check_Z_Y の証明が二重和の係数をまとめる段を「反交換子の ℂ 双線型性」と名前だけで根拠にしていたので、その段を引けるよう足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_finite_sum_of_matrices_distributes_in_left_factor",
    kind: "claim",
    title: { text: "行列の有限和を左の因子とする積は各項の積の有限和に等しい" },
    labels: ["finite_sum_of_matrices_distributes_in_left_factor"],
    lean: ["Ising2D.finite_sum_mul_of_matrices"],
    statement: [
      paragraph([
        math(String.raw`m, n, p, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X_1,\dots,X_r \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`C \in \mathrm{Mat}(n,p,\mathbb{C})`),
        " とする。有限和は ",
        ref("def_finite_sum_of_matrices"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`\Bigl(\sum_{j=1}^{r} X_j\Bigr)C = \sum_{j=1}^{r} (X_jC)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([math(String.raw`r`), " についての帰納法で示す。", math(String.raw`r = 1`), " のとき"]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{j=1}^{1} X_j\Bigr)C
&= X_1C
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\bigr)\\
&= \sum_{j=1}^{1} (X_jC)
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\ \text{（項 } X_jC\text{）を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`r`),
        " で成り立つと仮定すると、",
        math(String.raw`X_1,\dots,X_{r+1} \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{j=1}^{r+1} X_j\Bigr)C
&= \Bigl(\Bigl(\sum_{j=1}^{r} X_j\Bigr) + X_{r+1}\Bigr)C
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\bigr)\\
&= \Bigl(\sum_{j=1}^{r} X_j\Bigr)C + X_{r+1}C
&&\bigl(\because\ \blkref{mat_mult_distributes_over_sum_in_left_factor}\ \bigl(A \to \textstyle\sum_{j=1}^{r} X_j,\ B \to X_{r+1}\bigr)\bigr)\\
&= \Bigl(\sum_{j=1}^{r} (X_jC)\Bigr) + X_{r+1}C
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&= \sum_{j=1}^{r+1} (X_jC)
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\ \text{（項 } X_jC\text{）を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。eigenvalues_of_check_Vprime の Step 1 が X̌Q̌_ε の展開を「行列の積の分配法則」と名前だけで根拠にしていた段のうち、有限和を左の因子とする積を各項へ配る段を引けるよう足した。finite_sum_of_scalar_multiples と同じ帰納法の形で示した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_finite_sum_of_matrices_distributes_in_right_factor",
    kind: "claim",
    title: { text: "行列の有限和を右の因子とする積は各項の積の有限和に等しい" },
    labels: ["finite_sum_of_matrices_distributes_in_right_factor"],
    lean: ["Ising2D.mul_finite_sum_of_matrices"],
    statement: [
      paragraph([
        math(String.raw`m, n, p, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`C \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`X_1,\dots,X_r \in \mathrm{Mat}(n,p,\mathbb{C})`),
        " とする。有限和は ",
        ref("def_finite_sum_of_matrices"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`C\Bigl(\sum_{j=1}^{r} X_j\Bigr) = \sum_{j=1}^{r} (CX_j)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([math(String.raw`r`), " についての帰納法で示す。", math(String.raw`r = 1`), " のとき"]),
      displayMath(String.raw`\begin{aligned}
C\Bigl(\sum_{j=1}^{1} X_j\Bigr)
&= CX_1
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\bigr)\\
&= \sum_{j=1}^{1} (CX_j)
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\ \text{（項 } CX_j\text{）を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`r`),
        " で成り立つと仮定すると、",
        math(String.raw`X_1,\dots,X_{r+1} \in \mathrm{Mat}(n,p,\mathbb{C})`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
C\Bigl(\sum_{j=1}^{r+1} X_j\Bigr)
&= C\Bigl(\Bigl(\sum_{j=1}^{r} X_j\Bigr) + X_{r+1}\Bigr)
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\bigr)\\
&= C\Bigl(\sum_{j=1}^{r} X_j\Bigr) + CX_{r+1}
&&\bigl(\because\ \blkref{mat_mult_distributes_over_sum_in_right_factor}\ \bigl(A \to C,\ B \to \textstyle\sum_{j=1}^{r} X_j,\ C \to X_{r+1}\ \text{を同時に置き換える}\bigr)\bigr)\\
&= \Bigl(\sum_{j=1}^{r} (CX_j)\Bigr) + CX_{r+1}
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&= \sum_{j=1}^{r+1} (CX_j)
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\ \text{（項 } CX_j\text{）を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。eigenvalues_of_check_Vprime の Step 1 の右から掛ける形（Q̌_εX̌）を「同じ計算を (3) の右から掛ける形に対して行えば」と名前だけで済ませていた段のうち、有限和を右の因子とする積を各項へ配る段を引けるよう足した。finite_sum_of_matrices_distributes_in_left_factor と同じ帰納法の形で示した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_difference_of_scalar_multiples_of_one_matrix",
    kind: "claim",
    title: { text: "一つの行列のスカラー倍の差は係数の差によるスカラー倍に等しい" },
    labels: ["difference_of_scalar_multiples_of_one_matrix"],
    lean: ["Ising2D.smul_sub_smul_matrix", "Ising2D.smul_sub_smul_matrix_apply", "Ising2D.smul_sub_smul_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`a, b \in \mathbb{C}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、行列の差は ",
        ref("def_matrix_difference"),
        "、複素数の差は ",
        ref("def_complex_difference"),
        " による。このとき",
      ]),
      displayMath(String.raw`aA - bA = (a - b)A`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
(aA - bA)_{ik}
&= (aA)_{ik} - (bA)_{ik}
&&\bigl(\because\ \text{差の定義 }\blkref{def_matrix_difference}\bigr)\\
&= a\,A_{ik} - b\,A_{ik}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\ \text{を 2 箇所へ適用}\bigr)\\
&= a\,A_{ik} + \bigl(-(b\,A_{ik})\bigr)
&&\bigl(\because\ \blkref{def_complex_difference}\bigr)\\
&= a\,A_{ik} + (-1_{\mathbb{C}})\,(b\,A_{ik})
&&\bigl(\because\ \blkref{multiply_by_minus_one}\bigr)\\
&= a\,A_{ik} + \bigl((-1_{\mathbb{C}})\,b\bigr)\,A_{ik}
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= a\,A_{ik} + (-b)\,A_{ik}
&&\bigl(\because\ \blkref{multiply_by_minus_one}\ \text{を右辺から左辺へ}\bigr)\\
&= \bigl(a + (-b)\bigr)\,A_{ik}
&&\bigl(\because\ \mathbb{C}\ \text{の分配律 }\blkref{complex_numbers_form_a_field}\ \text{を右辺から左辺へ}\bigr)\\
&= (a - b)\,A_{ik}
&&\bigl(\because\ \blkref{def_complex_difference}\ \text{を右辺から左辺へ}\bigr)\\
&= \bigl((a - b)A\bigr)_{ik}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。eigenvalues_of_check_Vprime の Step 1 が γ(θ̃_μ)(ε_μQ̌_ε − ½Q̌_ε) を (γ(θ̃_μ)(ε_μ − ½))Q̌_ε へまとめる段を「有限和のくくり出し」と名前だけで根拠にしていたので、係数の差をくくり出す段を引けるよう足した。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の十二単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.smul_sub_smul_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowDifferenceOfScalarMultiplesOfOneMatrix.lean。番号 ν^{-1} で Fin n の行列へ移し、この証明の成分の鎖を引く）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_finite_double_sum_of_matrices_interchange",
    kind: "claim",
    title: { text: "行列の二重の有限和は和の順序を入れ替えても等しい" },
    labels: ["finite_double_sum_of_matrices_interchange"],
    lean: ["Ising2D.finite_double_sum_of_matrices_interchange", "Ising2D.finite_double_sum_of_matrices_interchange_apply"],
    statement: [
      paragraph([
        math(String.raw`m, n, r, s \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`a \in \{1,\dots,r\}`),
        "、",
        math(String.raw`b \in \{1,\dots,s\}`),
        " について ",
        math(String.raw`X_{a,b} \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。行列の有限和は ",
        ref("def_finite_sum_of_matrices"),
        " による。このとき",
      ]),
      displayMath(String.raw`\sum_{a=1}^{r}\sum_{b=1}^{s} X_{a,b} = \sum_{b=1}^{s}\sum_{a=1}^{r} X_{a,b}`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{a=1}^{r}\sum_{b=1}^{s} X_{a,b}\Bigr)_{ik}
&= \sum_{a=1}^{r}\Bigl(\sum_{b=1}^{s} X_{a,b}\Bigr)_{ik}
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\bigr)\\
&= \sum_{a=1}^{r}\sum_{b=1}^{s} (X_{a,b})_{ik}
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\text{ を各 }a\text{ へ同時適用}\bigr)\\
&= \sum_{b=1}^{s}\sum_{a=1}^{r} (X_{a,b})_{ik}
&&\bigl(\because\ \mathbb{C}\ \text{の加法の結合律・交換律による有限和の順序交換。}\blkref{complex_numbers_form_a_field}\bigr)\\
&= \sum_{b=1}^{s}\Bigl(\sum_{a=1}^{r} X_{a,b}\Bigr)_{ik}
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\text{ を右辺から左辺へ、各 }b\text{ へ同時適用}\bigr)\\
&= \Bigl(\sum_{b=1}^{s}\sum_{a=1}^{r} X_{a,b}\Bigr)_{ik}
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\text{ を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（全証明の SageMath 検算 recover_Z_Y_from_check_Z_Y）: 原文（Typst）に対応ブロックは無い。recover_Z_Y_from_check_Z_Y の証明が行列の二重和の順序を「有限和の順序交換」と名前だけで入れ替えていたので、その段を引けるよう足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_finite_sum_of_matrices_with_single_nonzero_term",
    kind: "claim",
    title: { text: "一つを除く項が零行列である行列の有限和は、その一つの項に等しい" },
    labels: ["finite_sum_of_matrices_with_single_nonzero_term"],
    lean: ["Ising2D.finite_sum_of_matrices_with_single_nonzero_term", "Ising2D.finite_sum_of_matrices_with_single_nonzero_term_apply"],
    statement: [
      paragraph([
        math(String.raw`m, n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X_1,\dots,X_r \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`q \in \{1,\dots,r\}`),
        " とし、",
        math(String.raw`a \neq q`),
        " のすべての ",
        math(String.raw`a \in \{1,\dots,r\}`),
        " について ",
        math(String.raw`X_a = O`),
        "（",
        ref("def_zero_matrix"),
        " の零行列）とする。行列の有限和は ",
        ref("def_finite_sum_of_matrices"),
        " による。このとき",
      ]),
      displayMath(String.raw`\sum_{a=1}^{r} X_a = X_q`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " を取る。",
        math(String.raw`a \neq q`),
        " なら ",
        math(String.raw`(X_a)_{ik} = O_{ik} = 0_{\mathbb C}`),
        "（",
        ref("def_zero_matrix"),
        "）なので、",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{a=1}^{r} X_a\Bigr)_{ik}
&= \sum_{a=1}^{r} (X_a)_{ik}
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\bigr)\\
&= (X_q)_{ik}
&&\bigl(\because\ \blkref{finite_sum_with_single_nonzero_term}\ (m \to r,\ z_a \to (X_a)_{ik},\ n \to q)\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（全証明の SageMath 検算 recover_Z_Y_from_check_Z_Y）: 原文（Typst）に対応ブロックは無い。recover_Z_Y_from_check_Z_Y の証明が行列の有限和で「k = j の項だけが残る」と名前だけで述べていたので、その段を引けるよう、複素数の finite_sum_with_single_nonzero_term の行列版を足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_scalar_multiple_is_associative",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "スカラー倍を続けて施すことは積のスカラー倍に等しい" },
    labels: ["scalar_multiple_is_associative"],
    lean: ["Ising2D.scalar_multiple_is_associative", "Ising2D.scalar_multiple_is_associative_apply", "Ising2D.scalar_multiple_is_associative_tensorPow", "Ising2D.scalar_multiple_is_associative_confVec"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`a, b \in \mathbb{C}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        " による。このとき",
      ]),
      displayMath(String.raw`a(bA) = (ab)A`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`j \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(a(bA)\bigr)_{ij}
&= a\,(bA)_{ij}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)\\
&= a\,(b\,A_{ij})
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)\\
&= (ab)\,A_{ij}
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \bigl((ab)A\bigr)_{ij}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。スカラー倍を続けて施すことが積のスカラー倍に等しいことは本文全体で根拠として使われていたが、述べるブロックが無かった。" +
          "可逆元の定義（def_invertible_elements_of_R）の検算のレビューで欠けが見つかり、成分計算の鎖で示した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_scalar_multiple_by_one",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "1 倍しても行列は変わらない" },
    labels: ["scalar_multiple_by_one"],
    lean: ["Ising2D.matrix_one_smul", "Ising2D.matrix_one_smul_apply", "Ising2D.one_smul_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、",
        math(String.raw`1_{\mathbb{C}} = \iota_{\mathbb{R}\to\mathbb{C}}(1)`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記による。このとき",
      ]),
      displayMath(String.raw`1_{\mathbb{C}}\,A = A`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`j \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(1_{\mathbb{C}}\,A\bigr)_{ij}
&= 1_{\mathbb{C}}\,A_{ij}
&&\bigl(\because\ \text{スカラー倍の定義 }\blkref{def_matrix_scalar_multiple}\bigr)\\
&= A_{ij}
&&\bigl(\because\ 1_{\mathbb{C}}\ \text{は}\ \mathbb{C}\ \text{の積の単位元 }\blkref{complex_numbers_form_a_field}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。1 倍しても行列が変わらないことは本文全体で根拠として使われていたが、述べるブロックが無かった。" +
          "可逆元の定義（def_invertible_elements_of_R）の検算のレビューで欠けが見つかり、成分計算の鎖で示した。",
        "2026-11-26（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の五単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.one_smul_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowScalarMultipleByOne.lean。番号 ν^{-1} で Fin n の行列へ移し、この主張の成分の鎖を引く）。主張と証明は不変。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_matrix_equals_negation_if_sum_is_zero",
    kind: "claim",
    title: { text: "和が零行列なら一方は他方の符号反転" },
    labels: ["matrix_equals_negation_if_sum_is_zero"],
    lean: ["Ising2D.matrix_eq_neg_of_add_eq_zero", "Ising2D.matrix_sub_neg_eq_zero_of_add_eq_zero", "Ising2D.eq_neg_of_add_eq_zero_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X, Y \in \mathrm{Mat}(m,p,\mathbb{C})`),
        " が ",
        math(String.raw`X + Y = O`),
        " を満たすとする。和は ",
        ref("def_matrix_sum"),
        "、符号反転は ",
        ref("def_matrix_negation"),
        "、",
        math(String.raw`O`),
        " は ",
        ref("def_zero_matrix"),
        " による。このとき",
      ]),
      displayMath(String.raw`X = -Y`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      displayMath(String.raw`\begin{aligned}
X - (-Y)
&= X + \bigl(-(-Y)\bigr)
&&\bigl(\because\ \blkref{matrix_difference_is_sum_with_negation}\ (A \to X,\ B \to -Y)\bigr)\\
&= X + Y
&&(\because\ \blkref{matrix_double_negation})\\
&= O
&&(\because\ \text{仮定}\ X + Y = O)
\end{aligned}`),
      paragraph([
        "であるから、",
        ref("matrix_difference_zero_iff_equal"),
        " を ",
        math(String.raw`A \to X`),
        "、",
        math(String.raw`B \to -Y`),
        " で引いて ",
        math(String.raw`X = -Y`),
        " を得る。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02（全証明の SageMath 検算 epsilon_commutes_with_transfer_matrices）: 原文（Typst）に対応ブロックは無い。tensor_anticommutation_from_single_site の結論 XY + YX = O から XY = -(YX) を引くために足した。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の十七単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.eq_neg_of_add_eq_zero_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowMatrixEqualsNegationIfSumIsZero.lean。番号 ν^{-1} で仮定を Fin n の行列へ移して、この主張を引く）。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_matrix_anticommutator",
    kind: "definition",
    title: { text: "行列の反交換子" },
    labels: ["def_matrix_anticommutator"],
    lean: ["Ising2D.matAcomm", "Ising2D.matAnticomm"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X, W \in \mathrm{Mat}(n,\mathbb{C})`),
        " について、反交換子 ",
        math(String.raw`[X, W]_+ \in \mathrm{Mat}(n,\mathbb{C})`),
        " を",
      ]),
      displayMath(String.raw`[X, W]_+ := XW + WX`),
      paragraph([
        "で定める。積は ",
        ref("mat_mult"),
        "、和は ",
        ref("def_matrix_sum"),
        " による。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_number_operator_idempotent の (1)(2) が「反交換子の定義」を定義のブロックを置かずに根拠にしていたので足した。Lean は Ising2D.matAnticomm（DefinitionMatrixAnticommutator.lean）。",
        "2026-12-03（Lean の点検の直し、状態台帳の行「行列とその演算」の四単位目）: 具体版 Ising2D.matAnticomm の添字を任意の有限型から、それを使う所の場合 n → 2^M（Lean の TensorPow M）に絞った。欄 lean の先頭に、本文どおりの Mat(n,ℂ)（添字 Fin n）の版 Ising2D.matAcomm（ClaimCommutatorViaAnticommutators.lean）を足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_anticommutator_of_finite_sums_of_scalar_multiples",
    kind: "claim",
    title: { text: "スカラー倍の有限和どうしの反交換子は反交換子の二重和に等しい" },
    labels: ["anticommutator_of_finite_sums_of_scalar_multiples"],
    lean: ["Ising2D.acomm_sum_smul"],
    statement: [
      paragraph([
        math(String.raw`n, r, s \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`a_1,\dots,a_r,\ b_1,\dots,b_s \in \mathbb{C}`),
        "、",
        math(String.raw`X_1,\dots,X_r,\ W_1,\dots,W_s \in \mathrm{Mat}(n,\mathbb{C})`),
        " とする。反交換子は ",
        ref("def_matrix_anticommutator"),
        "、行列の有限和は ",
        ref("def_finite_sum_of_matrices"),
        "、スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        " による。二重和は内側から定める：",
        math(String.raw`\sum_{j=1}^{r}\sum_{k=1}^{s} B_{jk} := \sum_{j=1}^{r}\Bigl(\sum_{k=1}^{s} B_{jk}\Bigr)`),
        "。このとき",
      ]),
      displayMath(String.raw`\Bigl[\sum_{j=1}^{r} a_jX_j,\ \sum_{k=1}^{s} b_kW_k\Bigr]_+
= \sum_{j=1}^{r}\sum_{k=1}^{s} (a_jb_k)\,[X_j, W_k]_+`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(n,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`p, q \in \{1,\dots,n\}`),
        " を取る。",
        math(String.raw`S := \sum_{j=1}^{r} a_jX_j`),
        "、",
        math(String.raw`T := \sum_{k=1}^{s} b_kW_k`),
        " と置く。複素数の二重和も内側から定める。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl([S, T]_+\bigr)_{pq}
&= (ST + TS)_{pq}
&&\bigl(\because\ \blkref{def_matrix_anticommutator}\bigr)\\
&= (ST)_{pq} + (TS)_{pq}
&&\bigl(\because\ \blkref{def_matrix_sum}\bigr)\\
&= \sum_{l=1}^{n} S_{pl}\,T_{lq} + \sum_{l=1}^{n} T_{pl}\,S_{lq}
&&\bigl(\because\ \blkref{mat_mult}\text{ を 2 箇所へ同時適用}\bigr)\\
&= \sum_{l=1}^{n} \Bigl(\sum_{j=1}^{r} (a_jX_j)_{pl}\Bigr)\Bigl(\sum_{k=1}^{s} (b_kW_k)_{lq}\Bigr)
 + \sum_{l=1}^{n} \Bigl(\sum_{k=1}^{s} (b_kW_k)_{pl}\Bigr)\Bigl(\sum_{j=1}^{r} (a_jX_j)_{lq}\Bigr)
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\text{ を 4 箇所へ同時適用}\bigr)\\
&= \sum_{l=1}^{n} \Bigl(\sum_{j=1}^{r} a_j(X_j)_{pl}\Bigr)\Bigl(\sum_{k=1}^{s} b_k(W_k)_{lq}\Bigr)
 + \sum_{l=1}^{n} \Bigl(\sum_{k=1}^{s} b_k(W_k)_{pl}\Bigr)\Bigl(\sum_{j=1}^{r} a_j(X_j)_{lq}\Bigr)
&&\bigl(\because\ \blkref{def_matrix_scalar_multiple}\text{ を全ての項へ同時適用}\bigr)\\
&= \sum_{l=1}^{n} \Bigl(\sum_{j=1}^{r} a_j(X_j)_{pl}\Bigr)\Bigl(\sum_{k=1}^{s} b_k(W_k)_{lq}\Bigr)
 + \sum_{l=1}^{n} \Bigl(\sum_{j=1}^{r} a_j(X_j)_{lq}\Bigr)\Bigl(\sum_{k=1}^{s} b_k(W_k)_{pl}\Bigr)
&&\bigl(\because\ \mathbb{C}\text{ の積の交換律を第 2 項の各 }l\text{ へ同時適用。}\blkref{complex_numbers_form_a_field}\bigr)\\
&= \sum_{l=1}^{n}\sum_{j=1}^{r} \bigl(a_j(X_j)_{pl}\bigr)\Bigl(\sum_{k=1}^{s} b_k(W_k)_{lq}\Bigr)
 + \sum_{l=1}^{n}\sum_{j=1}^{r} \bigl(a_j(X_j)_{lq}\bigr)\Bigl(\sum_{k=1}^{s} b_k(W_k)_{pl}\Bigr)
&&\bigl(\because\ \mathbb{C}\text{ の有限和の分配律 }\bigl(\textstyle\sum_j x_j\bigr)y=\sum_j x_jy\text{ を全ての }l\text{ へ同時適用}\bigr)\\
&= \sum_{l=1}^{n}\sum_{j=1}^{r}\sum_{k=1}^{s} \bigl(a_j(X_j)_{pl}\bigr)\bigl(b_k(W_k)_{lq}\bigr)
 + \sum_{l=1}^{n}\sum_{j=1}^{r}\sum_{k=1}^{s} \bigl(a_j(X_j)_{lq}\bigr)\bigl(b_k(W_k)_{pl}\bigr)
&&\bigl(\because\ \mathbb{C}\text{ の有限和の分配律 }x\textstyle\sum_k y_k=\sum_k xy_k\text{ を全ての }(l,j)\text{ へ同時適用}\bigr)\\
&= \sum_{l=1}^{n}\sum_{j=1}^{r}\sum_{k=1}^{s} (a_jb_k)\bigl((X_j)_{pl}(W_k)_{lq}\bigr)
 + \sum_{l=1}^{n}\sum_{j=1}^{r}\sum_{k=1}^{s} (a_jb_k)\bigl((W_k)_{pl}(X_j)_{lq}\bigr)
&&\bigl(\because\ \mathbb{C}\text{ の積の結合律と交換律を全ての項へ同時適用。}\blkref{complex_numbers_form_a_field}\bigr)\\
&= \sum_{j=1}^{r}\sum_{l=1}^{n}\sum_{k=1}^{s} (a_jb_k)\bigl((X_j)_{pl}(W_k)_{lq}\bigr)
 + \sum_{j=1}^{r}\sum_{l=1}^{n}\sum_{k=1}^{s} (a_jb_k)\bigl((W_k)_{pl}(X_j)_{lq}\bigr)
&&\bigl(\because\ \mathbb{C}\text{ の有限和の順序交換（}l\text{ と }j\text{）を 2 箇所へ同時適用}\bigr)\\
&= \sum_{j=1}^{r}\sum_{k=1}^{s}\sum_{l=1}^{n} (a_jb_k)\bigl((X_j)_{pl}(W_k)_{lq}\bigr)
 + \sum_{j=1}^{r}\sum_{k=1}^{s}\sum_{l=1}^{n} (a_jb_k)\bigl((W_k)_{pl}(X_j)_{lq}\bigr)
&&\bigl(\because\ \mathbb{C}\text{ の有限和の順序交換（}l\text{ と }k\text{）を各 }j\text{ の 2 箇所へ同時適用}\bigr)\\
&= \sum_{j=1}^{r}\Bigl(\sum_{k=1}^{s}\sum_{l=1}^{n} (a_jb_k)\bigl((X_j)_{pl}(W_k)_{lq}\bigr)
 + \sum_{k=1}^{s}\sum_{l=1}^{n} (a_jb_k)\bigl((W_k)_{pl}(X_j)_{lq}\bigr)\Bigr)
&&\bigl(\because\ \blkref{finite_sum_of_complex_sums}\text{ を右辺から左辺へ（外側の }j\text{）}\bigr)\\
&= \sum_{j=1}^{r}\sum_{k=1}^{s}\Bigl(\sum_{l=1}^{n} (a_jb_k)\bigl((X_j)_{pl}(W_k)_{lq}\bigr)
 + \sum_{l=1}^{n} (a_jb_k)\bigl((W_k)_{pl}(X_j)_{lq}\bigr)\Bigr)
&&\bigl(\because\ \blkref{finite_sum_of_complex_sums}\text{ を右辺から左辺へ、各 }j\text{ の内側の }k\text{ へ同時適用}\bigr)\\
&= \sum_{j=1}^{r}\sum_{k=1}^{s}\Bigl((a_jb_k)\sum_{l=1}^{n} (X_j)_{pl}(W_k)_{lq}
 + (a_jb_k)\sum_{l=1}^{n} (W_k)_{pl}(X_j)_{lq}\Bigr)
&&\bigl(\because\ \mathbb{C}\text{ の有限和の分配律 }\textstyle\sum_l cx_l=c\sum_l x_l\text{ を全ての }(j,k)\text{ の 2 箇所へ同時適用}\bigr)\\
&= \sum_{j=1}^{r}\sum_{k=1}^{s}(a_jb_k)\Bigl(\sum_{l=1}^{n} (X_j)_{pl}(W_k)_{lq}
 + \sum_{l=1}^{n} (W_k)_{pl}(X_j)_{lq}\Bigr)
&&\bigl(\because\ \mathbb{C}\text{ の分配律 }ca+cb=c(a+b)\text{。}\blkref{complex_numbers_form_a_field}\bigr)\\
&= \sum_{j=1}^{r}\sum_{k=1}^{s}(a_jb_k)\bigl((X_jW_k)_{pq} + (W_kX_j)_{pq}\bigr)
&&\bigl(\because\ \blkref{mat_mult}\text{ を全ての項へ同時適用}\bigr)\\
&= \sum_{j=1}^{r}\sum_{k=1}^{s}(a_jb_k)\,(X_jW_k + W_kX_j)_{pq}
&&\bigl(\because\ \blkref{def_matrix_sum}\bigr)\\
&= \sum_{j=1}^{r}\sum_{k=1}^{s}(a_jb_k)\,\bigl([X_j, W_k]_+\bigr)_{pq}
&&\bigl(\because\ \blkref{def_matrix_anticommutator}\bigr)\\
&= \sum_{j=1}^{r}\sum_{k=1}^{s}\bigl((a_jb_k)[X_j, W_k]_+\bigr)_{pq}
&&\bigl(\because\ \blkref{def_matrix_scalar_multiple}\bigr)\\
&= \sum_{j=1}^{r}\Bigl(\sum_{k=1}^{s}(a_jb_k)[X_j, W_k]_+\Bigr)_{pq}
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\text{ を各 }j\text{ へ同時適用}\bigr)\\
&= \Bigl(\sum_{j=1}^{r}\sum_{k=1}^{s}(a_jb_k)[X_j, W_k]_+\Bigr)_{pq}
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（全証明の SageMath 検算 anticommutator_of_check_Z_Y）: 原文（Typst）に対応ブロックは無い。anticommutator_of_check_Z_Y の証明が「反交換子の ℂ 双線型性」と名前だけで根拠にしていた二重和への展開を、引けるよう足した。Lean は Ising2D.acomm_sum_smul（ClaimCommutatorViaAnticommutators.lean）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_zero_matrix_is_left_zero_of_mat_mult",
    kind: "claim",
    title: { text: "零行列を左から掛けると零行列" },
    labels: ["zero_matrix_is_left_zero_of_mat_mult"],
    lean: ["Ising2D.zero_matrix_mul", "Ising2D.zero_matrix_mul_apply", "Ising2D.zero_matrix_mul_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`B \in \mathrm{Mat}(n,p,\mathbb{C})`),
        " とする。",
        math(String.raw`O_{m,n} \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`O_{m,p} \in \mathrm{Mat}(m,p,\mathbb{C})`),
        " は ",
        ref("def_zero_matrix"),
        " の零行列、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`O_{m,n}\,B = O_{m,p}`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,p,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(O_{m,n}\,B\bigr)_{ik}
&= \sum_{j=1}^{n} \bigl(O_{m,n}\bigr)_{ij}\,B_{jk}
&&\bigl(\because\ \blkref{mat_mult}\bigr)\\
&= \sum_{j=1}^{n} 0_{\mathbb{C}}\,B_{jk}
&&\bigl(\because\ \blkref{def_zero_matrix}\ \text{を各項へ}\bigr)\\
&= \sum_{j=1}^{n} 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{complex_zero_times_is_zero}\ (z \to B_{jk})\ \text{を各項へ}\bigr)\\
&= 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{finite_sum_of_complex_zeros}\ (m \to n)\bigr)\\
&= \bigl(O_{m,p}\bigr)_{ik}
&&\bigl(\because\ \blkref{def_zero_matrix}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_number_operator_idempotent (3) の末尾が「零元との積」を名前だけで根拠にしていたので足した。Lean は具体版 Ising2D.zero_matrix_mul（ClaimZeroMatrixProductAndSumEquations.lean）。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の二十単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.zero_matrix_mul_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowZeroMatrixProductAndSumEquations.lean。番号 ν^{-1} で Fin n の行列へ移して、この主張を引く）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_zero_matrix_is_right_zero_of_mat_mult",
    kind: "claim",
    title: { text: "零行列を右から掛けると零行列" },
    labels: ["zero_matrix_is_right_zero_of_mat_mult"],
    lean: ["Ising2D.matrix_mul_zero_matrix", "Ising2D.matrix_mul_zero_matrix_apply"],
    statement: [
      paragraph([
        math(String.raw`m, n, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。",
        math(String.raw`O_{n,p} \in \mathrm{Mat}(n,p,\mathbb{C})`),
        "、",
        math(String.raw`O_{m,p} \in \mathrm{Mat}(m,p,\mathbb{C})`),
        " は ",
        ref("def_zero_matrix"),
        " の零行列、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`A\,O_{n,p} = O_{m,p}`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,p,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(A\,O_{n,p}\bigr)_{ik}
&= \sum_{j=1}^{n} A_{ij}\,\bigl(O_{n,p}\bigr)_{jk}
&&\bigl(\because\ \blkref{mat_mult}\bigr)\\
&= \sum_{j=1}^{n} A_{ij}\,0_{\mathbb{C}}
&&\bigl(\because\ \blkref{def_zero_matrix}\ \text{を各項へ}\bigr)\\
&= \sum_{j=1}^{n} 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{complex_times_zero_is_zero}\ (z \to A_{ij})\ \text{を各項へ}\bigr)\\
&= 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{finite_sum_of_complex_zeros}\ (m \to n)\bigr)\\
&= \bigl(O_{m,p}\bigr)_{ik}
&&\bigl(\because\ \blkref{def_zero_matrix}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_joint_eigenspace_decomposition の Step 1 の最後の行が「零行列は行列積の零元」を名前だけで根拠にしていたので足した。Lean は具体版 Ising2D.matrix_mul_zero_matrix（ClaimZeroMatrixIsRightZeroOfMatMult.lean）。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_finite_product_of_matrices",
    kind: "definition",
    title: { text: "行列の有限積" },
    labels: ["def_finite_product_of_matrices"],
    lean: ["Ising2D.finiteMatrixProduct", "Ising2D.finiteMatrixProduct_zero", "Ising2D.finiteMatrixProduct_succ"],
    statement: [
      paragraph([
        math(String.raw`n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A_1,\dots,A_r \in \mathrm{Mat}(n,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）について、有限積 ",
        math(String.raw`\prod_{j=1}^{r} A_j \in \mathrm{Mat}(n,\mathbb{C})`),
        " を ",
        math(String.raw`r`),
        " についての帰納法で",
      ]),
      displayMath(String.raw`\prod_{j=1}^{1} A_j := A_1,
\qquad
\prod_{j=1}^{r+1} A_j := \Bigl(\prod_{j=1}^{r} A_j\Bigr)\, A_{r+1}`),
      paragraph([
        "と定める（左から順に掛ける）。積は ",
        ref("mat_mult"),
        "（",
        math(String.raw`m, n, p \to n`),
        "）の行列の積である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_joint_eigenspace_decomposition の Q̌_ε をはじめ本文が行列の有限積を使っていたが、定めるブロックが無かった。" +
          "複素数の有限積（def_finite_product_of_complex_numbers）・行列の有限和（def_finite_sum_of_matrices）と同じ形で定めた。Lean は Ising2D.finiteMatrixProduct（DefinitionFiniteProductOfMatrices.lean）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_finite_product_of_identity_matrices",
    kind: "claim",
    title: { text: "単位行列の有限積は単位行列" },
    labels: ["finite_product_of_identity_matrices"],
    lean: ["Ising2D.finite_product_of_identity_matrices"],
    statement: [
      paragraph([
        math(String.raw`n, r \in \mathbb{Z}_{\geq 1}`),
        " について",
      ]),
      displayMath(String.raw`\prod_{j=1}^{r} I_{\mathrm{Mat}(n,\mathbb{C})} = I_{\mathrm{Mat}(n,\mathbb{C})}`),
      paragraph([
        "が成り立つ。有限積は ",
        ref("def_finite_product_of_matrices"),
        "（",
        math(String.raw`A_1 = \dots = A_r = I_{\mathrm{Mat}(n,\mathbb{C})}`),
        "）、単位行列は ",
        ref("def_identity_matrix"),
        " による。",
      ]),
    ],
    proof: [
      paragraph([math(String.raw`r`), " についての帰納法で示す。", math(String.raw`r = 1`), " のとき"]),
      displayMath(String.raw`\begin{aligned}
\prod_{j=1}^{1} I_{\mathrm{Mat}(n,\mathbb{C})}
&= I_{\mathrm{Mat}(n,\mathbb{C})}
&&(\because\ \blkref{def_finite_product_of_matrices})
\end{aligned}`),
      paragraph([math(String.raw`r`), " で成り立つと仮定すると"]),
      displayMath(String.raw`\begin{aligned}
\prod_{j=1}^{r+1} I_{\mathrm{Mat}(n,\mathbb{C})}
&= \Bigl(\prod_{j=1}^{r} I_{\mathrm{Mat}(n,\mathbb{C})}\Bigr)\, I_{\mathrm{Mat}(n,\mathbb{C})}
&&(\because\ \blkref{def_finite_product_of_matrices})\\
&= I_{\mathrm{Mat}(n,\mathbb{C})}\, I_{\mathrm{Mat}(n,\mathbb{C})}
&&(\because\ \text{帰納法の仮定})\\
&= I_{\mathrm{Mat}(n,\mathbb{C})}
&&\bigl(\because\ \blkref{identity_matrix_is_right_unit_of_mat_mult}\ (m, n \to n,\ A \to I_{\mathrm{Mat}(n,\mathbb{C})})\bigr)
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_joint_eigenspace_decomposition の Step 2 の最後の行が「単位行列の有限積は単位行列」を名前だけで根拠にしていたので足した。Lean は具体版 Ising2D.finite_product_of_identity_matrices（DefinitionFiniteProductOfMatrices.lean）。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_sum_over_binary_words",
    kind: "definition",
    title: { tex: String.raw`\{0,1\}^{r}\ \text{の上の行列の和}` },
    labels: ["def_sum_over_binary_words"],
    lean: ["Ising2D.binaryWordMatrixSum", "Ising2D.binaryWordMatrixSum_zero", "Ising2D.binaryWordMatrixSum_succ"],
    statement: [
      paragraph([
        math(String.raw`r \in \mathbb{Z}_{\geq 1}`),
        " について、",
        math(String.raw`\{0,1\} \subset \mathbb{Z}`),
        " を ",
        ref("def_binary_set_zero_one"),
        " の二値の集合とし、",
        math(String.raw`\{0,1\}^{r}`),
        " は写像 ",
        math(String.raw`\epsilon : \{1,\dots,r\} \to \{0,1\}`),
        " の全体とし、",
        math(String.raw`\epsilon`),
        " を ",
        math(String.raw`(\epsilon_1,\dots,\epsilon_r)`),
        "（",
        math(String.raw`\epsilon_j := \epsilon(j)`),
        "）と書く。",
        math(String.raw`\epsilon' \in \{0,1\}^{r}`),
        " と ",
        math(String.raw`e \in \{0,1\}`),
        " に対して、",
        math(String.raw`(\epsilon', e) \in \{0,1\}^{r+1}`),
        " を",
      ]),
      displayMath(String.raw`(\epsilon', e)_j := \epsilon'_j \quad (j \in \{1,\dots,r\}),
\qquad
(\epsilon', e)_{r+1} := e`),
      paragraph([
        "と定める。",
        math(String.raw`\{0,1\}^{1}`),
        " の元は ",
        math(String.raw`(1)`),
        "（",
        math(String.raw`(1)_1 = 1`),
        "）と ",
        math(String.raw`(0)`),
        "（",
        math(String.raw`(0)_1 = 0`),
        "）の二つである。",
      ]),
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        " と、",
        math(String.raw`\epsilon \in \{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`B_\epsilon \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）について、和 ",
        math(String.raw`\sum_{\epsilon \in \{0,1\}^{r}} B_\epsilon \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " を ",
        math(String.raw`r`),
        " についての帰納法で",
      ]),
      displayMath(String.raw`\sum_{\epsilon \in \{0,1\}^{1}} B_\epsilon := B_{(1)} + B_{(0)},
\qquad
\sum_{\epsilon \in \{0,1\}^{r+1}} B_\epsilon := \sum_{\epsilon' \in \{0,1\}^{r}} \Bigl(B_{(\epsilon',1)} + B_{(\epsilon',0)}\Bigr)`),
      paragraph([
        "と定める（右辺の和は ",
        math(String.raw`\epsilon' \in \{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`B_{(\epsilon',1)} + B_{(\epsilon',0)}`),
        " の和である）。和 ",
        math(String.raw`+`),
        " は ",
        ref("def_matrix_sum"),
        " の行列の和である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_joint_eigenspace_decomposition の (2) の Σ_{ε∈{0,1}^𝓜̌} Q̌_ε と Step 2 の「可換な有限個の因子の積の分配法則による展開」が、{0,1}^𝓜̌ の上の和の足す順序を定めずに使っていたので足した。" +
          "最後の成分で 1 を 0 より先に置くのは、展開する因子 R_μ^{(1)} + R_μ^{(0)} の並びに合わせたためである。Lean は Ising2D.binaryWordMatrixSum（DefinitionSumOverBinaryWords.lean）。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_sum_over_binary_words_of_complex_numbers",
    kind: "definition",
    title: { tex: String.raw`\{0,1\}^{r}\ \text{の上の複素数の和}` },
    labels: ["def_sum_over_binary_words_of_complex_numbers"],
    lean: ["Ising2D.binaryWordComplexSum", "Ising2D.binaryWordComplexSum_zero", "Ising2D.binaryWordComplexSum_succ"],
    statement: [
      paragraph([
        math(String.raw`r \in \mathbb{Z}_{\geq 1}`),
        " について、",
        math(String.raw`\{0,1\}^{r}`),
        " と ",
        math(String.raw`(\epsilon', e) \in \{0,1\}^{r+1}`),
        "（",
        math(String.raw`\epsilon' \in \{0,1\}^{r}`),
        "、",
        math(String.raw`e \in \{0,1\}`),
        "）は ",
        ref("def_sum_over_binary_words"),
        " のものとする。",
        math(String.raw`\epsilon \in \{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`z_\epsilon \in \mathbb{C}`),
        " について、和 ",
        math(String.raw`\sum_{\epsilon \in \{0,1\}^{r}} z_\epsilon \in \mathbb{C}`),
        " を ",
        math(String.raw`r`),
        " についての帰納法で",
      ]),
      displayMath(String.raw`\sum_{\epsilon \in \{0,1\}^{1}} z_\epsilon := z_{(1)} + z_{(0)},
\qquad
\sum_{\epsilon \in \{0,1\}^{r+1}} z_\epsilon := \sum_{\epsilon' \in \{0,1\}^{r}} \Bigl(z_{(\epsilon',1)} + z_{(\epsilon',0)}\Bigr)`),
      paragraph([
        "と定める（右辺の和は ",
        math(String.raw`\epsilon' \in \{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`z_{(\epsilon',1)} + z_{(\epsilon',0)}`),
        " の和である）。和 ",
        math(String.raw`+`),
        " は ",
        ref("definition_of_cc"),
        " の複素数の和である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03: 原文（Typst）に対応ブロックは無い。trace_of_check_Vprime の Step 1 が {0,1}^𝓜̌ で添字付けられた複素数 tr(V̌'Q̌_ε) を足していたが、def_sum_over_binary_words は行列の和しか定めないので足した。足す順序は def_sum_over_binary_words と同じ（最後の成分で 1 を 0 より先に足す）。Lean の具体版は Ising2D.binaryWordComplexSum（DefinitionSumOverBinaryWords.lean）で、TensorPow M の鎖では同じ 2 つの節を持つ必要十分版 Ising2D.NecSuf.binWordSum（α := ℂ）を使う（一致は binaryWordComplexSum_eq_binWordSum）。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_sum_over_binary_words_of_real_numbers",
    kind: "definition",
    title: { tex: String.raw`\{0,1\}^{r}\ \text{の上の実数の和}` },
    labels: ["def_sum_over_binary_words_of_real_numbers"],
    lean: ["Ising2D.binaryWordRealSum", "Ising2D.binaryWordRealSum_zero", "Ising2D.binaryWordRealSum_succ"],
    statement: [
      paragraph([
        math(String.raw`r \in \mathbb{Z}_{\geq 1}`),
        " について、",
        math(String.raw`\{0,1\}^{r}`),
        " と ",
        math(String.raw`(\epsilon', e) \in \{0,1\}^{r+1}`),
        "（",
        math(String.raw`\epsilon' \in \{0,1\}^{r}`),
        "、",
        math(String.raw`e \in \{0,1\}`),
        "）は ",
        ref("def_sum_over_binary_words"),
        " のものとする。",
        math(String.raw`\epsilon \in \{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`x_\epsilon \in \mathbb{R}`),
        " について、和 ",
        math(String.raw`\sum_{\epsilon \in \{0,1\}^{r}} x_\epsilon \in \mathbb{R}`),
        " を ",
        math(String.raw`r`),
        " についての帰納法で",
      ]),
      displayMath(String.raw`\sum_{\epsilon \in \{0,1\}^{1}} x_\epsilon := x_{(1)} + x_{(0)},
\qquad
\sum_{\epsilon \in \{0,1\}^{r+1}} x_\epsilon := \sum_{\epsilon' \in \{0,1\}^{r}} \Bigl(x_{(\epsilon',1)} + x_{(\epsilon',0)}\Bigr)`),
      paragraph([
        "と定める（右辺の和は ",
        math(String.raw`\epsilon' \in \{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`x_{(\epsilon',1)} + x_{(\epsilon',0)}`),
        " の和である）。和 ",
        math(String.raw`+`),
        " は ",
        math(String.raw`\mathbb{R}`),
        " の和である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03: 原文（Typst）に対応ブロックは無い。trace_of_check_Vprime の Step 2 が {0,1}^𝓜̌ で添字付けられた実数 exp(ǧ(ε)) を足していたが、本文は ℂ の和（def_sum_over_binary_words_of_complex_numbers）しか定めていなかったので足した。足す順序は def_sum_over_binary_words と同じ（最後の成分で 1 を 0 より先に足す）。Lean の具体版は Ising2D.binaryWordRealSum（DefinitionSumOverBinaryWords.lean）で、必要十分版 Ising2D.NecSuf.binWordSum（α := ℝ）との一致は binaryWordRealSum_eq_binWordSum。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_real_inclusion_preserves_sum_over_binary_words",
    kind: "claim",
    title: { tex: String.raw`\{0,1\}^{r}\ \text{の上の実数の和の包含は、包含の和に等しい}` },
    labels: ["real_inclusion_preserves_sum_over_binary_words"],
    lean: ["Ising2D.binaryWordComplexSum_ofReal"],
    statement: [
      paragraph([
        math(String.raw`r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`\epsilon \in \{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`x_\epsilon \in \mathbb{R}`),
        " とする。",
        math(String.raw`s_{\mathbb{C}}`),
        "（",
        math(String.raw`s \in \mathbb{R}`),
        "）は ",
        ref("inclusion_rr_to_cc"),
        " の略記である。このとき",
      ]),
      displayMath(String.raw`\sum_{\epsilon \in \{0,1\}^{r}} (x_\epsilon)_{\mathbb{C}} = \Bigl(\sum_{\epsilon \in \{0,1\}^{r}} x_\epsilon\Bigr)_{\mathbb{C}}`),
      paragraph([
        "が成り立つ。左辺の和は ",
        ref("def_sum_over_binary_words_of_complex_numbers"),
        "、右辺の和は ",
        ref("def_sum_over_binary_words_of_real_numbers"),
        " による。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`r`),
        " についての帰納法で、",
        math(String.raw`\{0,1\}^{r}`),
        " で添字付けられた実数の全ての族について示す。",
        math(String.raw`r = 1`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{\epsilon \in \{0,1\}^{1}} (x_\epsilon)_{\mathbb{C}}
&= (x_{(1)})_{\mathbb{C}} + (x_{(0)})_{\mathbb{C}}
&&\bigl(\because\ \blkref{def_sum_over_binary_words_of_complex_numbers}\bigr)\\
&= \bigl(x_{(1)} + x_{(0)}\bigr)_{\mathbb{C}}
&&\bigl(\because\ \blkref{real_inclusion_preserves_sum}\ (a \to x_{(1)},\ b \to x_{(0)})\bigr)\\
&= \Bigl(\sum_{\epsilon \in \{0,1\}^{1}} x_\epsilon\Bigr)_{\mathbb{C}}
&&\bigl(\because\ \blkref{def_sum_over_binary_words_of_real_numbers}\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`r`),
        " で、",
        math(String.raw`\{0,1\}^{r}`),
        " で添字付けられた実数の全ての族について成り立つと仮定する。",
        math(String.raw`\epsilon \in \{0,1\}^{r+1}`),
        " で添字付けられた ",
        math(String.raw`x_\epsilon \in \mathbb{R}`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{\epsilon \in \{0,1\}^{r+1}} (x_\epsilon)_{\mathbb{C}}
&= \sum_{\epsilon' \in \{0,1\}^{r}} \Bigl((x_{(\epsilon',1)})_{\mathbb{C}} + (x_{(\epsilon',0)})_{\mathbb{C}}\Bigr)
&&\bigl(\because\ \blkref{def_sum_over_binary_words_of_complex_numbers}\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \bigl(x_{(\epsilon',1)} + x_{(\epsilon',0)}\bigr)_{\mathbb{C}}
&&\bigl(\because\ \blkref{real_inclusion_preserves_sum}\ (a \to x_{(\epsilon',1)},\ b \to x_{(\epsilon',0)})\ \text{を各項へ同時に}\bigr)\\
&= \Bigl(\sum_{\epsilon' \in \{0,1\}^{r}} \bigl(x_{(\epsilon',1)} + x_{(\epsilon',0)}\bigr)\Bigr)_{\mathbb{C}}
&&\bigl(\because\ \text{帰納法の仮定}\ (x_{\epsilon'} \to x_{(\epsilon',1)} + x_{(\epsilon',0)})\bigr)\\
&= \Bigl(\sum_{\epsilon \in \{0,1\}^{r+1}} x_\epsilon\Bigr)_{\mathbb{C}}
&&\bigl(\because\ \blkref{def_sum_over_binary_words_of_real_numbers}\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03: 原文（Typst）に対応ブロックは無い。trace_of_check_Vprime の Step 1 は ℂ の和 Σ_ε (exp(ǧ(ε)))_ℂ で終わり、Step 2 は ℝ の和 Σ_ε exp(ǧ(ε)) から始まっていて、二つをつなぐ行が無かったので足した。real_inclusion_preserves_finite_sum の {0,1}^r 版である。Lean の具体版は Ising2D.binaryWordComplexSum_ofReal（ClaimRealInclusionPreservesSumOverBinaryWords.lean）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_real_sum_over_binary_words_distributes_in_left_factor",
    kind: "claim",
    title: { tex: String.raw`\{0,1\}^{r}\ \text{の上の実数の和に右から実数を掛けると、各項に掛けた和になる}` },
    labels: ["real_sum_over_binary_words_distributes_in_left_factor"],
    lean: ["Ising2D.binaryWordRealSum_mul"],
    statement: [
      paragraph([
        math(String.raw`r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`\epsilon \in \{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`x_\epsilon \in \mathbb{R}`),
        "、",
        math(String.raw`c \in \mathbb{R}`),
        " とする。和は ",
        ref("def_sum_over_binary_words_of_real_numbers"),
        "、積は ",
        math(String.raw`\mathbb{R}`),
        " の積である。このとき",
      ]),
      displayMath(String.raw`\Bigl(\sum_{\epsilon \in \{0,1\}^{r}} x_\epsilon\Bigr) c = \sum_{\epsilon \in \{0,1\}^{r}} x_\epsilon c`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`r`),
        " についての帰納法で、",
        math(String.raw`\{0,1\}^{r}`),
        " で添字付けられた実数の全ての族について示す。",
        math(String.raw`r = 1`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{\epsilon \in \{0,1\}^{1}} x_\epsilon\Bigr) c
&= \bigl(x_{(1)} + x_{(0)}\bigr) c
&&\bigl(\because\ \blkref{def_sum_over_binary_words_of_real_numbers}\bigr)\\
&= x_{(1)} c + x_{(0)} c
&&\bigl(\because\ \mathbb{R}\ \text{の分配律}\ (a + b)c = ac + bc\ (a \to x_{(1)},\ b \to x_{(0)})\bigr)\\
&= \sum_{\epsilon \in \{0,1\}^{1}} x_\epsilon c
&&\bigl(\because\ \blkref{def_sum_over_binary_words_of_real_numbers}\ (x_\epsilon \to x_\epsilon c)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`r`),
        " で全ての族について成り立つと仮定する。",
        math(String.raw`\{0,1\}^{r+1}`),
        " で添字付けられた族 ",
        math(String.raw`x_\epsilon`),
        " に対して",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{\epsilon \in \{0,1\}^{r+1}} x_\epsilon\Bigr) c
&= \Bigl(\sum_{\epsilon' \in \{0,1\}^{r}} \bigl(x_{(\epsilon',1)} + x_{(\epsilon',0)}\bigr)\Bigr) c
&&\bigl(\because\ \blkref{def_sum_over_binary_words_of_real_numbers}\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \bigl(x_{(\epsilon',1)} + x_{(\epsilon',0)}\bigr) c
&&\bigl(\because\ \text{帰納法の仮定}\ (x_{\epsilon'} \to x_{(\epsilon',1)} + x_{(\epsilon',0)})\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \bigl(x_{(\epsilon',1)} c + x_{(\epsilon',0)} c\bigr)
&&\bigl(\because\ \mathbb{R}\ \text{の分配律}\ (a + b)c = ac + bc\ (a \to x_{(\epsilon',1)},\ b \to x_{(\epsilon',0)})\ \text{を各項へ同時に}\bigr)\\
&= \sum_{\epsilon \in \{0,1\}^{r+1}} x_\epsilon c
&&\bigl(\because\ \blkref{def_sum_over_binary_words_of_real_numbers}\ (x_\epsilon \to x_\epsilon c)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-04: 原文（Typst）に対応ブロックは無い。expansion_of_finite_product_of_two_term_sums_of_real_numbers の帰納法の段が使うので足した。sum_over_binary_words_distributes_in_left_factor（行列）と同じ帰納法で、項と掛ける数を実数にしたもの。Lean は具体版 Ising2D.binaryWordRealSum_mul（ClaimExpansionOfFiniteProductOfTwoTermSumsOfRealNumbers.lean）。数値検証: sagemath/check/real_sum_over_binary_words_distributes_in_left_factor/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_expansion_of_finite_product_of_two_term_sums_of_real_numbers",
    kind: "claim",
    title: { text: "実数の二項の和の有限積の展開" },
    labels: ["expansion_of_finite_product_of_two_term_sums_of_real_numbers"],
    lean: ["Ising2D.expansion_of_finite_product_of_two_term_sums_of_real"],
    statement: [
      paragraph([
        math(String.raw`r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`j \in \{1,\dots,r\}`),
        " と ",
        math(String.raw`e \in \{0,1\}`),
        " で添字付けられた ",
        math(String.raw`a_j^{(e)} \in \mathbb{R}`),
        " とする。有限積は ",
        ref("def_finite_product_of_real_numbers"),
        "、",
        math(String.raw`\{0,1\}^{r}`),
        " の上の和は ",
        ref("def_sum_over_binary_words_of_real_numbers"),
        "、和 ",
        math(String.raw`a_j^{(1)} + a_j^{(0)}`),
        " は ",
        math(String.raw`\mathbb{R}`),
        " の和による。このとき",
      ]),
      displayMath(String.raw`\prod_{j=1}^{r} \Bigl(a_j^{(1)} + a_j^{(0)}\Bigr) = \sum_{\epsilon \in \{0,1\}^{r}} \prod_{j=1}^{r} a_j^{(\epsilon_j)}`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`r`),
        " についての帰納法で、実数の全ての族 ",
        math(String.raw`(a_j^{(e)})`),
        " について示す。",
        math(String.raw`r = 1`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\prod_{j=1}^{1} \Bigl(a_j^{(1)} + a_j^{(0)}\Bigr)
&= a_1^{(1)} + a_1^{(0)}
&&\bigl(\because\ \blkref{def_finite_product_of_real_numbers}\ (m \to 1,\ r_j \to a_j^{(1)} + a_j^{(0)})\bigr)\\
&= a_1^{((1)_1)} + a_1^{((0)_1)}
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ \text{の}\ (1)_1 = 1,\ (0)_1 = 0\bigr)\\
&= \prod_{j=1}^{1} a_j^{((1)_j)} + \prod_{j=1}^{1} a_j^{((0)_j)}
&&\bigl(\because\ \blkref{def_finite_product_of_real_numbers}\ (m \to 1,\ r_j \to a_j^{((1)_j)},\ r_j \to a_j^{((0)_j)})\ \text{を右辺から左辺へ 2 か所}\bigr)\\
&= \sum_{\epsilon \in \{0,1\}^{1}} \prod_{j=1}^{1} a_j^{(\epsilon_j)}
&&\bigl(\because\ \blkref{def_sum_over_binary_words_of_real_numbers}\ (x_\epsilon \to \textstyle\prod_{j=1}^{1} a_j^{(\epsilon_j)})\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`r`),
        " で全ての族について成り立つと仮定する。",
        math(String.raw`j \in \{1,\dots,r+1\}`),
        " で添字付けられた族 ",
        math(String.raw`(a_j^{(e)})`),
        " に対して",
      ]),
      displayMath(String.raw`\begin{aligned}
\prod_{j=1}^{r+1} \Bigl(a_j^{(1)} + a_j^{(0)}\Bigr)
&= \Bigl(\prod_{j=1}^{r} \Bigl(a_j^{(1)} + a_j^{(0)}\Bigr)\Bigr)\Bigl(a_{r+1}^{(1)} + a_{r+1}^{(0)}\Bigr)
&&\bigl(\because\ \blkref{def_finite_product_of_real_numbers}\ (m \to r,\ r_j \to a_j^{(1)} + a_j^{(0)})\bigr)\\
&= \Bigl(\sum_{\epsilon' \in \{0,1\}^{r}} \prod_{j=1}^{r} a_j^{(\epsilon'_j)}\Bigr)\Bigl(a_{r+1}^{(1)} + a_{r+1}^{(0)}\Bigr)
&&\bigl(\because\ \text{帰納法の仮定}\ (a_j^{(e)} \to a_j^{(e)}\ (j \in \{1,\dots,r\}))\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \Bigl(\prod_{j=1}^{r} a_j^{(\epsilon'_j)}\Bigr)\Bigl(a_{r+1}^{(1)} + a_{r+1}^{(0)}\Bigr)
&&\bigl(\because\ \blkref{real_sum_over_binary_words_distributes_in_left_factor}\ (x_{\epsilon'} \to \textstyle\prod_{j=1}^{r} a_j^{(\epsilon'_j)},\ c \to a_{r+1}^{(1)} + a_{r+1}^{(0)})\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \Bigl(\Bigl(\prod_{j=1}^{r} a_j^{(\epsilon'_j)}\Bigr) a_{r+1}^{(1)} + \Bigl(\prod_{j=1}^{r} a_j^{(\epsilon'_j)}\Bigr) a_{r+1}^{(0)}\Bigr)
&&\bigl(\because\ \mathbb{R}\ \text{の分配律}\ a(b + c) = ab + ac\ (a \to \textstyle\prod_{j=1}^{r} a_j^{(\epsilon'_j)},\ b \to a_{r+1}^{(1)},\ c \to a_{r+1}^{(0)})\ \text{を各項へ同時に}\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \Bigl(\Bigl(\prod_{j=1}^{r} a_j^{((\epsilon',1)_j)}\Bigr) a_{r+1}^{((\epsilon',1)_{r+1})} + \Bigl(\prod_{j=1}^{r} a_j^{((\epsilon',0)_j)}\Bigr) a_{r+1}^{((\epsilon',0)_{r+1})}\Bigr)
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ \text{の}\ (\epsilon', e)_j = \epsilon'_j\ (j \leq r),\ (\epsilon', e)_{r+1} = e\ \text{を各項へ同時に}\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \Bigl(\prod_{j=1}^{r+1} a_j^{((\epsilon',1)_j)} + \prod_{j=1}^{r+1} a_j^{((\epsilon',0)_j)}\Bigr)
&&\bigl(\because\ \blkref{def_finite_product_of_real_numbers}\ (m \to r,\ r_j \to a_j^{((\epsilon',e)_j)})\ \text{を右辺から左辺へ、各項の 2 か所へ同時に}\bigr)\\
&= \sum_{\epsilon \in \{0,1\}^{r+1}} \prod_{j=1}^{r+1} a_j^{(\epsilon_j)}
&&\bigl(\because\ \blkref{def_sum_over_binary_words_of_real_numbers}\ (x_\epsilon \to \textstyle\prod_{j=1}^{r+1} a_j^{(\epsilon_j)})\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-04: 原文（Typst）に対応ブロックは無い。trace_of_check_Vprime の Step 2 が Σ_ε exp(ǧ(ε)) = Π_μ(exp(−γ/2) + exp(γ/2)) を「有限個の因子の積の展開」と名前だけで根拠にしていた。本文の展開の主張 expansion_of_finite_product_of_two_term_sums は行列の主張なので、因子を実数にした同じ帰納法を足した。Lean は具体版 Ising2D.expansion_of_finite_product_of_two_term_sums_of_real（ClaimExpansionOfFiniteProductOfTwoTermSumsOfRealNumbers.lean）、必要十分版は行列の場合と同じ Ising2D.NecSuf.finProdLeft_add_eq_binWordSum（R := ℝ）。数値検証: sagemath/check/expansion_of_finite_product_of_two_term_sums_of_real_numbers/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_sum_over_binary_words_distributes_in_left_factor",
    kind: "claim",
    title: { tex: String.raw`\{0,1\}^{r}\ \text{の上の和に右から行列を掛けると、各項に掛けた和になる}` },
    labels: ["sum_over_binary_words_distributes_in_left_factor"],
    lean: ["Ising2D.binaryWordMatrixSum_mul"],
    statement: [
      paragraph([
        math(String.raw`m, n, p, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`\epsilon \in \{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`X_\epsilon \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`C \in \mathrm{Mat}(n,p,\mathbb{C})`),
        " とする。和は ",
        ref("def_sum_over_binary_words"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`\Bigl(\sum_{\epsilon \in \{0,1\}^{r}} X_\epsilon\Bigr) C = \sum_{\epsilon \in \{0,1\}^{r}} X_\epsilon C`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`r`),
        " についての帰納法で、",
        math(String.raw`\{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元の全ての族について示す。",
        math(String.raw`r = 1`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{\epsilon \in \{0,1\}^{1}} X_\epsilon\Bigr) C
&= \bigl(X_{(1)} + X_{(0)}\bigr) C
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ (B_\epsilon \to X_\epsilon)\bigr)\\
&= X_{(1)} C + X_{(0)} C
&&\bigl(\because\ \blkref{mat_mult_distributes_over_sum_in_left_factor}\ (A \to X_{(1)},\ B \to X_{(0)})\bigr)\\
&= \sum_{\epsilon \in \{0,1\}^{1}} X_\epsilon C
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ (B_\epsilon \to X_\epsilon C)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`r`),
        " で全ての族について成り立つと仮定する。",
        math(String.raw`\{0,1\}^{r+1}`),
        " で添字付けられた族 ",
        math(String.raw`X_\epsilon`),
        " に対して",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{\epsilon \in \{0,1\}^{r+1}} X_\epsilon\Bigr) C
&= \Bigl(\sum_{\epsilon' \in \{0,1\}^{r}} \bigl(X_{(\epsilon',1)} + X_{(\epsilon',0)}\bigr)\Bigr) C
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ (B_\epsilon \to X_\epsilon)\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \bigl(X_{(\epsilon',1)} + X_{(\epsilon',0)}\bigr) C
&&\bigl(\because\ \text{帰納法の仮定}\ (X_{\epsilon'} \to X_{(\epsilon',1)} + X_{(\epsilon',0)})\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \bigl(X_{(\epsilon',1)} C + X_{(\epsilon',0)} C\bigr)
&&\bigl(\because\ \blkref{mat_mult_distributes_over_sum_in_left_factor}\ (A \to X_{(\epsilon',1)},\ B \to X_{(\epsilon',0)})\ \text{を各項へ同時適用}\bigr)\\
&= \sum_{\epsilon \in \{0,1\}^{r+1}} X_\epsilon C
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ (B_\epsilon \to X_\epsilon C)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。expansion_of_finite_product_of_two_term_sums の帰納法の段が使うので足した。Lean は具体版 Ising2D.binaryWordMatrixSum_mul（DefinitionSumOverBinaryWords.lean）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_sum_over_binary_words_distributes_in_right_factor",
    kind: "claim",
    title: { tex: String.raw`\{0,1\}^{r}\ \text{の上の和に左から行列を掛けると、各項に掛けた和になる}` },
    labels: ["sum_over_binary_words_distributes_in_right_factor"],
    lean: ["Ising2D.mul_binaryWordMatrixSum"],
    statement: [
      paragraph([
        math(String.raw`m, n, p, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`C \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`\epsilon \in \{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`X_\epsilon \in \mathrm{Mat}(n,p,\mathbb{C})`),
        " とする。和は ",
        ref("def_sum_over_binary_words"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`C \Bigl(\sum_{\epsilon \in \{0,1\}^{r}} X_\epsilon\Bigr) = \sum_{\epsilon \in \{0,1\}^{r}} C X_\epsilon`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`r`),
        " についての帰納法で、",
        math(String.raw`\{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`\mathrm{Mat}(n,p,\mathbb{C})`),
        " の元の全ての族について示す。",
        math(String.raw`r = 1`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
C \Bigl(\sum_{\epsilon \in \{0,1\}^{1}} X_\epsilon\Bigr)
&= C \bigl(X_{(1)} + X_{(0)}\bigr)
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ (m \to n,\ n \to p,\ B_\epsilon \to X_\epsilon)\bigr)\\
&= C X_{(1)} + C X_{(0)}
&&\bigl(\because\ \blkref{mat_mult_distributes_over_sum_in_right_factor}\ (A \to C,\ B \to X_{(1)},\ C \to X_{(0)})\bigr)\\
&= \sum_{\epsilon \in \{0,1\}^{1}} C X_\epsilon
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ (n \to p,\ B_\epsilon \to C X_\epsilon)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`r`),
        " で全ての族について成り立つと仮定する。",
        math(String.raw`\{0,1\}^{r+1}`),
        " で添字付けられた族 ",
        math(String.raw`X_\epsilon`),
        " に対して",
      ]),
      displayMath(String.raw`\begin{aligned}
C \Bigl(\sum_{\epsilon \in \{0,1\}^{r+1}} X_\epsilon\Bigr)
&= C \Bigl(\sum_{\epsilon' \in \{0,1\}^{r}} \bigl(X_{(\epsilon',1)} + X_{(\epsilon',0)}\bigr)\Bigr)
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ (m \to n,\ n \to p,\ B_\epsilon \to X_\epsilon)\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} C \bigl(X_{(\epsilon',1)} + X_{(\epsilon',0)}\bigr)
&&\bigl(\because\ \text{帰納法の仮定}\ (X_{\epsilon'} \to X_{(\epsilon',1)} + X_{(\epsilon',0)})\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \bigl(C X_{(\epsilon',1)} + C X_{(\epsilon',0)}\bigr)
&&\bigl(\because\ \blkref{mat_mult_distributes_over_sum_in_right_factor}\ (A \to C,\ B \to X_{(\epsilon',1)},\ C \to X_{(\epsilon',0)})\ \text{を各項へ同時適用}\bigr)\\
&= \sum_{\epsilon \in \{0,1\}^{r+1}} C X_\epsilon
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ (n \to p,\ B_\epsilon \to C X_\epsilon)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_joint_eigenspace_decomposition の Step 5 の Q̌_{ε'}(Σ_ε y_ε) = Σ_ε Q̌_{ε'}y_ε が「行列の作用の分配法則」を名前だけで根拠にしていたので足した。" +
          "sum_over_binary_words_distributes_in_left_factor と同じ帰納法で、分配を右の因子の側にしたもの。Lean は具体版 Ising2D.mul_binaryWordMatrixSum（DefinitionSumOverBinaryWords.lean）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_sum_over_binary_words_entrywise",
    kind: "claim",
    title: { tex: String.raw`\{0,1\}^{r}\ \text{の上の行列の和の成分は、成分の和に等しい}` },
    labels: ["sum_over_binary_words_entrywise"],
    statement: [
      paragraph([
        math(String.raw`m, n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`\epsilon \in \{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`X_\epsilon \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。行列の和は ",
        ref("def_sum_over_binary_words"),
        "、右辺の複素数の和は ",
        ref("def_sum_over_binary_words_of_complex_numbers"),
        " による。このとき、",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " について",
      ]),
      displayMath(String.raw`\Bigl(\sum_{\epsilon \in \{0,1\}^{r}} X_\epsilon\Bigr)_{ik} = \sum_{\epsilon \in \{0,1\}^{r}} (X_\epsilon)_{ik}`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`r`),
        " についての帰納法で、",
        math(String.raw`\{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元の全ての族について示す。",
        math(String.raw`r = 1`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{\epsilon \in \{0,1\}^{1}} X_\epsilon\Bigr)_{ik}
&= \bigl(X_{(1)} + X_{(0)}\bigr)_{ik}
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ (B_\epsilon \to X_\epsilon)\bigr)\\
&= (X_{(1)})_{ik} + (X_{(0)})_{ik}
&&\bigl(\because\ \blkref{def_matrix_sum}\bigr)\\
&= \sum_{\epsilon \in \{0,1\}^{1}} (X_\epsilon)_{ik}
&&\bigl(\because\ \blkref{def_sum_over_binary_words_of_complex_numbers}\ (z_\epsilon \to (X_\epsilon)_{ik})\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`r`),
        " で全ての族について成り立つと仮定する。",
        math(String.raw`\{0,1\}^{r+1}`),
        " で添字付けられた族 ",
        math(String.raw`X_\epsilon`),
        " に対して",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{\epsilon \in \{0,1\}^{r+1}} X_\epsilon\Bigr)_{ik}
&= \Bigl(\sum_{\epsilon' \in \{0,1\}^{r}} \bigl(X_{(\epsilon',1)} + X_{(\epsilon',0)}\bigr)\Bigr)_{ik}
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ (B_\epsilon \to X_\epsilon)\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \bigl(X_{(\epsilon',1)} + X_{(\epsilon',0)}\bigr)_{ik}
&&\bigl(\because\ \text{帰納法の仮定}\ (X_{\epsilon'} \to X_{(\epsilon',1)} + X_{(\epsilon',0)})\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \bigl((X_{(\epsilon',1)})_{ik} + (X_{(\epsilon',0)})_{ik}\bigr)
&&\bigl(\because\ \blkref{def_matrix_sum}\ \text{を各項へ同時適用}\bigr)\\
&= \sum_{\epsilon \in \{0,1\}^{r+1}} (X_\epsilon)_{ik}
&&\bigl(\because\ \blkref{def_sum_over_binary_words_of_complex_numbers}\ (z_\epsilon \to (X_\epsilon)_{ik})\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-05: 原文（Typst）に対応ブロックは無い。c_plus_equals_Lambda_half_integer の証明の Step 1 が、u = Σ_ε w_ε と V^{(+)}u = Σ_ε (Λ̌_ε)_ℂ w_ε の第 k 成分を成分の和として読むところを、主張の無い帰納法の散文で済ませていたので足した。" +
          "{1,…,r} の上の和の finite_sum_of_matrices_entrywise に当たる。sum_over_binary_words_distributes_in_right_factor と同じ帰納法。Lean は未形式化。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_sum_over_binary_words_with_one_nonzero_term",
    kind: "claim",
    title: { tex: String.raw`\{0,1\}^{r}\ \text{の上の和で、一つの項以外が零行列なら、和はその項に等しい}` },
    labels: ["sum_over_binary_words_with_one_nonzero_term"],
    lean: ["Ising2D.binaryWordMatrixSum_eq_of_eq_zero"],
    statement: [
      paragraph([
        math(String.raw`m, n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`\epsilon' \in \{0,1\}^{r}`),
        "、",
        math(String.raw`\epsilon \in \{0,1\}^{r}`),
        " で添字付けられた ",
        math(String.raw`B_\epsilon \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とし、",
        math(String.raw`\epsilon \neq \epsilon'`),
        " を満たす全ての ",
        math(String.raw`\epsilon`),
        " について ",
        math(String.raw`B_\epsilon = O`),
        " とする。和は ",
        ref("def_sum_over_binary_words"),
        "、",
        math(String.raw`O \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " は ",
        ref("def_zero_matrix"),
        " の零行列である。このとき",
      ]),
      displayMath(String.raw`\sum_{\epsilon \in \{0,1\}^{r}} B_\epsilon = B_{\epsilon'}`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`\{0,1\}^{r}`),
        " の二つの元は写像なので、",
        math(String.raw`\epsilon = \epsilon'`),
        " は全ての ",
        math(String.raw`j \in \{1,\dots,r\}`),
        " で ",
        math(String.raw`\epsilon_j = \epsilon'_j`),
        " であることを指し、",
        math(String.raw`\epsilon \neq \epsilon'`),
        " はある ",
        math(String.raw`j`),
        " で ",
        math(String.raw`\epsilon_j \neq \epsilon'_j`),
        " であることを指す。",
        math(String.raw`r`),
        " についての帰納法で、全ての ",
        math(String.raw`\epsilon' \in \{0,1\}^{r}`),
        " と、仮定を満たす ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元の全ての族について示す。",
      ]),
      paragraph([
        math(String.raw`r = 1`),
        " のとき、",
        math(String.raw`\{0,1\}^{1}`),
        " の元は ",
        math(String.raw`(1)`),
        " と ",
        math(String.raw`(0)`),
        " である（",
        ref("def_sum_over_binary_words"),
        "）。",
        math(String.raw`\epsilon' = (1)`),
        " なら ",
        math(String.raw`(0)_1 = 0 \neq 1 = (1)_1`),
        " なので仮定から ",
        math(String.raw`B_{(0)} = O`),
        " であり、",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{\epsilon \in \{0,1\}^{1}} B_\epsilon
&= B_{(1)} + B_{(0)}
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\bigr)\\
&= B_{(1)} + O
&&\bigl(\because\ B_{(0)} = O\bigr)\\
&= B_{(1)}
&&\bigl(\because\ \blkref{matrix_plus_zero_matrix}\ (X \to B_{(1)})\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`\epsilon' = (0)`),
        " なら ",
        math(String.raw`(1)_1 = 1 \neq 0 = (0)_1`),
        " なので仮定から ",
        math(String.raw`B_{(1)} = O`),
        " であり、",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{\epsilon \in \{0,1\}^{1}} B_\epsilon
&= B_{(1)} + B_{(0)}
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\bigr)\\
&= O + B_{(0)}
&&\bigl(\because\ B_{(1)} = O\bigr)\\
&= B_{(0)}
&&\bigl(\because\ \blkref{zero_matrix_plus_matrix}\ (X \to B_{(0)})\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`r`),
        " で成り立つと仮定する。",
        math(String.raw`\epsilon' \in \{0,1\}^{r+1}`),
        " と、仮定を満たす ",
        math(String.raw`\{0,1\}^{r+1}`),
        " で添字付けられた族 ",
        math(String.raw`B_\epsilon`),
        " を取る。",
        math(String.raw`\delta \in \{0,1\}^{r}`),
        " を ",
        math(String.raw`\delta_j := \epsilon'_j\ (j \in \{1,\dots,r\})`),
        "、",
        math(String.raw`e := \epsilon'_{r+1} \in \{0,1\}`),
        " と置くと、",
        math(String.raw`(\delta, e)_j = \delta_j = \epsilon'_j\ (j \leq r)`),
        "、",
        math(String.raw`(\delta, e)_{r+1} = e = \epsilon'_{r+1}`),
        " なので ",
        math(String.raw`(\delta, e) = \epsilon'`),
        " である（",
        math(String.raw`(\cdot,\cdot)`),
        " は ",
        ref("def_sum_over_binary_words"),
        " のもの）。",
        math(String.raw`\delta' \in \{0,1\}^{r}`),
        " が ",
        math(String.raw`\delta' \neq \delta`),
        " なら、ある ",
        math(String.raw`j \leq r`),
        " で ",
        math(String.raw`\delta'_j \neq \delta_j`),
        " であり、",
        math(String.raw`e'' \in \{0,1\}`),
        " のどちらについても ",
        math(String.raw`(\delta', e'')_j = \delta'_j \neq \delta_j = \epsilon'_j`),
        " なので ",
        math(String.raw`(\delta', e'') \neq \epsilon'`),
        "、仮定から ",
        math(String.raw`B_{(\delta', e'')} = O`),
        " である。全ての ",
        math(String.raw`\delta' \in \{0,1\}^{r}`),
        " について ",
        math(String.raw`C_{\delta'} := B_{(\delta',1)} + B_{(\delta',0)} \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " と置く。",
        math(String.raw`\delta' \neq \delta`),
        " なら",
      ]),
      displayMath(String.raw`\begin{aligned}
C_{\delta'}
&= B_{(\delta',1)} + B_{(\delta',0)}
&&\bigl(\because\ C_{\delta'}\ \text{の定義}\bigr)\\
&= O + O
&&\bigl(\because\ B_{(\delta',1)} = O,\ B_{(\delta',0)} = O\bigr)\\
&= O
&&\bigl(\because\ \blkref{matrix_plus_zero_matrix}\ (X \to O)\bigr)
\end{aligned}`),
      paragraph([
        "であり、",
        math(String.raw`\delta' \in \{0,1\}^{r}`),
        " で添字付けられた族 ",
        math(String.raw`C_{\delta'}`),
        " は ",
        math(String.raw`\epsilon' \to \delta`),
        " について帰納法の仮定の前提を満たす。したがって",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{\epsilon \in \{0,1\}^{r+1}} B_\epsilon
&= \sum_{\delta' \in \{0,1\}^{r}} \Bigl(B_{(\delta',1)} + B_{(\delta',0)}\Bigr)
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\bigr)\\
&= \sum_{\delta' \in \{0,1\}^{r}} C_{\delta'}
&&\bigl(\because\ C_{\delta'}\ \text{の定義を各項へ同時適用}\bigr)\\
&= C_\delta
&&\bigl(\because\ \text{帰納法の仮定}\ (\epsilon' \to \delta,\ B_\epsilon \to C_\epsilon)\bigr)\\
&= B_{(\delta,1)} + B_{(\delta,0)}
&&\bigl(\because\ C_\delta\ \text{の定義}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`e = 1`),
        " なら ",
        math(String.raw`(\delta,0)_{r+1} = 0 \neq 1 = \epsilon'_{r+1}`),
        " なので ",
        math(String.raw`(\delta,0) \neq \epsilon'`),
        "、仮定から ",
        math(String.raw`B_{(\delta,0)} = O`),
        " であり、",
      ]),
      displayMath(String.raw`\begin{aligned}
B_{(\delta,1)} + B_{(\delta,0)}
&= B_{(\delta,1)} + O
&&\bigl(\because\ B_{(\delta,0)} = O\bigr)\\
&= B_{(\delta,1)}
&&\bigl(\because\ \blkref{matrix_plus_zero_matrix}\ (X \to B_{(\delta,1)})\bigr)\\
&= B_{\epsilon'}
&&\bigl(\because\ (\delta,1) = (\delta,e) = \epsilon'\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`e = 0`),
        " なら ",
        math(String.raw`(\delta,1)_{r+1} = 1 \neq 0 = \epsilon'_{r+1}`),
        " なので ",
        math(String.raw`(\delta,1) \neq \epsilon'`),
        "、仮定から ",
        math(String.raw`B_{(\delta,1)} = O`),
        " であり、",
      ]),
      displayMath(String.raw`\begin{aligned}
B_{(\delta,1)} + B_{(\delta,0)}
&= O + B_{(\delta,0)}
&&\bigl(\because\ B_{(\delta,1)} = O\bigr)\\
&= B_{(\delta,0)}
&&\bigl(\because\ \blkref{zero_matrix_plus_matrix}\ (X \to B_{(\delta,0)})\bigr)\\
&= B_{\epsilon'}
&&\bigl(\because\ (\delta,0) = (\delta,e) = \epsilon'\bigr)
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_joint_eigenspace_decomposition の Step 5 の直和の鎖の 1 行目 y_{ε'} = Σ_ε Q̌_{ε'}y_ε が「Step 1 の直交性と冪等性」を名前だけで根拠にしており、" +
          "ε' 以外の項が零の和がその項に等しいことを引ける主張が無かったので足した。Lean は具体版 Ising2D.binaryWordMatrixSum_eq_of_eq_zero（DefinitionSumOverBinaryWords.lean）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_expansion_of_finite_product_of_two_term_sums",
    kind: "claim",
    title: { text: "二項の和の有限積の展開" },
    labels: ["expansion_of_finite_product_of_two_term_sums"],
    lean: ["Ising2D.expansion_of_finite_product_of_two_term_sums"],
    statement: [
      paragraph([
        math(String.raw`n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`j \in \{1,\dots,r\}`),
        " と ",
        math(String.raw`e \in \{0,1\}`),
        " で添字付けられた ",
        math(String.raw`A_j^{(e)} \in \mathrm{Mat}(n,\mathbb{C})`),
        " とする。有限積は ",
        ref("def_finite_product_of_matrices"),
        "、",
        math(String.raw`\{0,1\}^{r}`),
        " の上の和は ",
        ref("def_sum_over_binary_words"),
        "、和 ",
        math(String.raw`A_j^{(1)} + A_j^{(0)}`),
        " は ",
        ref("def_matrix_sum"),
        " による。このとき",
      ]),
      displayMath(String.raw`\prod_{j=1}^{r} \Bigl(A_j^{(1)} + A_j^{(0)}\Bigr) = \sum_{\epsilon \in \{0,1\}^{r}} \prod_{j=1}^{r} A_j^{(\epsilon_j)}`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`r`),
        " についての帰納法で、",
        math(String.raw`\mathrm{Mat}(n,\mathbb{C})`),
        " の元の全ての族 ",
        math(String.raw`(A_j^{(e)})`),
        " について示す。",
        math(String.raw`r = 1`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\prod_{j=1}^{1} \Bigl(A_j^{(1)} + A_j^{(0)}\Bigr)
&= A_1^{(1)} + A_1^{(0)}
&&\bigl(\because\ \blkref{def_finite_product_of_matrices}\ (A_j \to A_j^{(1)} + A_j^{(0)})\bigr)\\
&= A_1^{((1)_1)} + A_1^{((0)_1)}
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ \text{の}\ (1)_1 = 1,\ (0)_1 = 0\bigr)\\
&= \prod_{j=1}^{1} A_j^{((1)_j)} + \prod_{j=1}^{1} A_j^{((0)_j)}
&&\bigl(\because\ \blkref{def_finite_product_of_matrices}\ (A_j \to A_j^{((1)_j)},\ A_j \to A_j^{((0)_j)})\ \text{を右辺から左辺へ 2 か所}\bigr)\\
&= \sum_{\epsilon \in \{0,1\}^{1}} \prod_{j=1}^{1} A_j^{(\epsilon_j)}
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ (B_\epsilon \to \textstyle\prod_{j=1}^{1} A_j^{(\epsilon_j)})\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`r`),
        " で全ての族について成り立つと仮定する。",
        math(String.raw`j \in \{1,\dots,r+1\}`),
        " で添字付けられた族 ",
        math(String.raw`(A_j^{(e)})`),
        " に対して",
      ]),
      displayMath(String.raw`\begin{aligned}
\prod_{j=1}^{r+1} \Bigl(A_j^{(1)} + A_j^{(0)}\Bigr)
&= \Bigl(\prod_{j=1}^{r} \Bigl(A_j^{(1)} + A_j^{(0)}\Bigr)\Bigr)\Bigl(A_{r+1}^{(1)} + A_{r+1}^{(0)}\Bigr)
&&\bigl(\because\ \blkref{def_finite_product_of_matrices}\ (A_j \to A_j^{(1)} + A_j^{(0)})\bigr)\\
&= \Bigl(\sum_{\epsilon' \in \{0,1\}^{r}} \prod_{j=1}^{r} A_j^{(\epsilon'_j)}\Bigr)\Bigl(A_{r+1}^{(1)} + A_{r+1}^{(0)}\Bigr)
&&\bigl(\because\ \text{帰納法の仮定}\ (A_j^{(e)} \to A_j^{(e)}\ (j \in \{1,\dots,r\}))\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \Bigl(\prod_{j=1}^{r} A_j^{(\epsilon'_j)}\Bigr)\Bigl(A_{r+1}^{(1)} + A_{r+1}^{(0)}\Bigr)
&&\bigl(\because\ \blkref{sum_over_binary_words_distributes_in_left_factor}\ (m, n, p \to n,\ X_{\epsilon'} \to \textstyle\prod_{j=1}^{r} A_j^{(\epsilon'_j)},\ C \to A_{r+1}^{(1)} + A_{r+1}^{(0)})\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \Bigl(\Bigl(\prod_{j=1}^{r} A_j^{(\epsilon'_j)}\Bigr) A_{r+1}^{(1)} + \Bigl(\prod_{j=1}^{r} A_j^{(\epsilon'_j)}\Bigr) A_{r+1}^{(0)}\Bigr)
&&\bigl(\because\ \blkref{mat_mult_distributes_over_sum_in_right_factor}\ (m, n, p \to n,\ A \to \textstyle\prod_{j=1}^{r} A_j^{(\epsilon'_j)},\ B \to A_{r+1}^{(1)},\ C \to A_{r+1}^{(0)})\ \text{を各項へ同時適用}\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \Bigl(\Bigl(\prod_{j=1}^{r} A_j^{((\epsilon',1)_j)}\Bigr) A_{r+1}^{((\epsilon',1)_{r+1})} + \Bigl(\prod_{j=1}^{r} A_j^{((\epsilon',0)_j)}\Bigr) A_{r+1}^{((\epsilon',0)_{r+1})}\Bigr)
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ \text{の}\ (\epsilon', e)_j = \epsilon'_j\ (j \leq r),\ (\epsilon', e)_{r+1} = e\ \text{を各項へ同時適用}\bigr)\\
&= \sum_{\epsilon' \in \{0,1\}^{r}} \Bigl(\prod_{j=1}^{r+1} A_j^{((\epsilon',1)_j)} + \prod_{j=1}^{r+1} A_j^{((\epsilon',0)_j)}\Bigr)
&&\bigl(\because\ \blkref{def_finite_product_of_matrices}\ (A_j \to A_j^{((\epsilon',e)_j)})\ \text{を右辺から左辺へ、各項の 2 か所に同時適用}\bigr)\\
&= \sum_{\epsilon \in \{0,1\}^{r+1}} \prod_{j=1}^{r+1} A_j^{(\epsilon_j)}
&&\bigl(\because\ \blkref{def_sum_over_binary_words}\ (B_\epsilon \to \textstyle\prod_{j=1}^{r+1} A_j^{(\epsilon_j)})\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_joint_eigenspace_decomposition の Step 2 が「可換な有限個の因子の積の分配法則による展開」を名前だけで根拠にしていたので足した。" +
          "積は左から掛ける（def_finite_product_of_matrices）ので、因子の可換性は要らない。Lean は具体版 Ising2D.expansion_of_finite_product_of_two_term_sums（ClaimExpansionOfFiniteProductOfTwoTermSums.lean）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_matrix_commuting_with_each_factor_commutes_with_finite_product",
    kind: "claim",
    title: { text: "各因子と可換な行列は有限積とも可換" },
    labels: ["matrix_commuting_with_each_factor_commutes_with_finite_product"],
    lean: ["Ising2D.matrix_commuting_with_each_factor_commutes_with_finite_product"],
    statement: [
      paragraph([
        math(String.raw`n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X, A_1,\dots,A_r \in \mathrm{Mat}(n,\mathbb{C})`),
        " が、全ての ",
        math(String.raw`j \in \{1,\dots,r\}`),
        " について ",
        math(String.raw`XA_j = A_jX`),
        " を満たすとする。有限積は ",
        ref("def_finite_product_of_matrices"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`X\prod_{j=1}^{r} A_j = \Bigl(\prod_{j=1}^{r} A_j\Bigr)X`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`r`),
        " についての帰納法で、仮定を満たす全ての ",
        math(String.raw`X`),
        " と族 ",
        math(String.raw`(A_j)`),
        " について示す。",
        math(String.raw`r = 1`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
X\prod_{j=1}^{1} A_j
&= XA_1
&&(\because\ \blkref{def_finite_product_of_matrices})\\
&= A_1X
&&(\because\ \text{仮定}\ XA_j = A_jX\ (j \to 1))\\
&= \Bigl(\prod_{j=1}^{1} A_j\Bigr)X
&&(\because\ \blkref{def_finite_product_of_matrices}\ \text{を右辺から左辺へ})
\end{aligned}`),
      paragraph([
        math(String.raw`r`),
        " で成り立つと仮定する。",
        math(String.raw`X, A_1,\dots,A_{r+1}`),
        " が全ての ",
        math(String.raw`j \in \{1,\dots,r+1\}`),
        " について ",
        math(String.raw`XA_j = A_jX`),
        " を満たすとき、",
        math(String.raw`X, A_1,\dots,A_r`),
        " は帰納法の仮定の前提を満たすので",
      ]),
      displayMath(String.raw`\begin{aligned}
X\prod_{j=1}^{r+1} A_j
&= X\Bigl(\Bigl(\prod_{j=1}^{r} A_j\Bigr)A_{r+1}\Bigr)
&&(\because\ \blkref{def_finite_product_of_matrices})\\
&= \Bigl(X\prod_{j=1}^{r} A_j\Bigr)A_{r+1}
&&\bigl(\because\ \blkref{mat_mult_associative}\ (m,n,p,q \to n,\ A \to X,\ B \to \textstyle\prod_{j=1}^{r} A_j,\ C \to A_{r+1})\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\Bigl(\prod_{j=1}^{r} A_j\Bigr)X\Bigr)A_{r+1}
&&(\because\ \text{帰納法の仮定})\\
&= \Bigl(\prod_{j=1}^{r} A_j\Bigr)\bigl(XA_{r+1}\bigr)
&&\bigl(\because\ \blkref{mat_mult_associative}\ (m,n,p,q \to n,\ A \to \textstyle\prod_{j=1}^{r} A_j,\ B \to X,\ C \to A_{r+1})\bigr)\\
&= \Bigl(\prod_{j=1}^{r} A_j\Bigr)\bigl(A_{r+1}X\bigr)
&&(\because\ \text{仮定}\ XA_j = A_jX\ (j \to r+1))\\
&= \Bigl(\Bigl(\prod_{j=1}^{r} A_j\Bigr)A_{r+1}\Bigr)X
&&\bigl(\because\ \blkref{mat_mult_associative}\ (m,n,p,q \to n,\ A \to \textstyle\prod_{j=1}^{r} A_j,\ B \to A_{r+1},\ C \to X)\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\prod_{j=1}^{r+1} A_j\Bigr)X
&&(\because\ \blkref{def_finite_product_of_matrices}\ \text{を右辺から左辺へ})
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_joint_eigenspace_decomposition の Step 3 の Q̌_εň_ν = ň_νQ̌_ε が「ň_ν と Q̌_ε の全因子の可換性」を名前だけで根拠にしていたので足した。" +
          "Lean は具体版 Ising2D.matrix_commuting_with_each_factor_commutes_with_finite_product（ClaimFiniteProductsOfCommutingMatrices.lean）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_product_of_two_finite_products_of_matrices",
    kind: "claim",
    title: { text: "二つの有限積の積は、因子ごとの積の有限積" },
    labels: ["product_of_two_finite_products_of_matrices"],
    lean: ["Ising2D.product_of_two_finite_products_of_matrices"],
    statement: [
      paragraph([
        math(String.raw`n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A_1,\dots,A_r, B_1,\dots,B_r \in \mathrm{Mat}(n,\mathbb{C})`),
        " が、",
        math(String.raw`1 \leq j < i \leq r`),
        " を満たす全ての ",
        math(String.raw`i, j \in \{1,\dots,r\}`),
        " について ",
        math(String.raw`A_iB_j = B_jA_i`),
        " を満たすとする。有限積は ",
        ref("def_finite_product_of_matrices"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`\Bigl(\prod_{j=1}^{r} A_j\Bigr)\Bigl(\prod_{j=1}^{r} B_j\Bigr) = \prod_{j=1}^{r} \bigl(A_jB_j\bigr)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`r`),
        " についての帰納法で、仮定を満たす全ての族 ",
        math(String.raw`(A_j), (B_j)`),
        " について示す。",
        math(String.raw`r = 1`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\prod_{j=1}^{1} A_j\Bigr)\Bigl(\prod_{j=1}^{1} B_j\Bigr)
&= A_1B_1
&&(\because\ \blkref{def_finite_product_of_matrices}\ \text{を 2 か所})\\
&= \prod_{j=1}^{1} \bigl(A_jB_j\bigr)
&&\bigl(\because\ \blkref{def_finite_product_of_matrices}\ (A_j \to A_jB_j)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`r`),
        " で成り立つと仮定する。",
        math(String.raw`A_1,\dots,A_{r+1}, B_1,\dots,B_{r+1}`),
        " が ",
        math(String.raw`1 \leq j < i \leq r+1`),
        " で ",
        math(String.raw`A_iB_j = B_jA_i`),
        " を満たすとき、",
        math(String.raw`A_1,\dots,A_r, B_1,\dots,B_r`),
        " は帰納法の仮定の前提を満たす。また ",
        math(String.raw`j \in \{1,\dots,r\}`),
        " なら ",
        math(String.raw`j < r+1`),
        " なので ",
        math(String.raw`A_{r+1}B_j = B_jA_{r+1}`),
        " であり、",
        math(String.raw`X := A_{r+1}`),
        " と ",
        math(String.raw`B_1,\dots,B_r`),
        " は ",
        ref("matrix_commuting_with_each_factor_commutes_with_finite_product"),
        " の前提を満たす。よって",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\prod_{j=1}^{r+1} A_j\Bigr)\Bigl(\prod_{j=1}^{r+1} B_j\Bigr)
&= \Bigl(\Bigl(\prod_{j=1}^{r} A_j\Bigr)A_{r+1}\Bigr)\Bigl(\Bigl(\prod_{j=1}^{r} B_j\Bigr)B_{r+1}\Bigr)
&&(\because\ \blkref{def_finite_product_of_matrices}\ \text{を 2 か所})\\
&= \Bigl(\Bigl(\Bigl(\prod_{j=1}^{r} A_j\Bigr)A_{r+1}\Bigr)\prod_{j=1}^{r} B_j\Bigr)B_{r+1}
&&\bigl(\because\ \blkref{mat_mult_associative}\ (m,n,p,q \to n,\ A \to (\textstyle\prod_{j=1}^{r} A_j)A_{r+1},\ B \to \textstyle\prod_{j=1}^{r} B_j,\ C \to B_{r+1})\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\Bigl(\prod_{j=1}^{r} A_j\Bigr)\Bigl(A_{r+1}\prod_{j=1}^{r} B_j\Bigr)\Bigr)B_{r+1}
&&\bigl(\because\ \blkref{mat_mult_associative}\ (m,n,p,q \to n,\ A \to \textstyle\prod_{j=1}^{r} A_j,\ B \to A_{r+1},\ C \to \textstyle\prod_{j=1}^{r} B_j)\bigr)\\
&= \Bigl(\Bigl(\prod_{j=1}^{r} A_j\Bigr)\Bigl(\Bigl(\prod_{j=1}^{r} B_j\Bigr)A_{r+1}\Bigr)\Bigr)B_{r+1}
&&\bigl(\because\ \blkref{matrix_commuting_with_each_factor_commutes_with_finite_product}\ (r \to r,\ X \to A_{r+1},\ A_j \to B_j)\bigr)\\
&= \Bigl(\Bigl(\Bigl(\prod_{j=1}^{r} A_j\Bigr)\prod_{j=1}^{r} B_j\Bigr)A_{r+1}\Bigr)B_{r+1}
&&\bigl(\because\ \blkref{mat_mult_associative}\ (m,n,p,q \to n,\ A \to \textstyle\prod_{j=1}^{r} A_j,\ B \to \textstyle\prod_{j=1}^{r} B_j,\ C \to A_{r+1})\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\Bigl(\prod_{j=1}^{r} \bigl(A_jB_j\bigr)\Bigr)A_{r+1}\Bigr)B_{r+1}
&&(\because\ \text{帰納法の仮定})\\
&= \Bigl(\prod_{j=1}^{r} \bigl(A_jB_j\bigr)\Bigr)\bigl(A_{r+1}B_{r+1}\bigr)
&&\bigl(\because\ \blkref{mat_mult_associative}\ (m,n,p,q \to n,\ A \to \textstyle\prod_{j=1}^{r} (A_jB_j),\ B \to A_{r+1},\ C \to B_{r+1})\bigr)\\
&= \prod_{j=1}^{r+1} \bigl(A_jB_j\bigr)
&&\bigl(\because\ \blkref{def_finite_product_of_matrices}\ (A_j \to A_jB_j)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_joint_eigenspace_decomposition の Step 1 の Q̌_ε^2 の鎖が「異なる添字の因子の可換性」を名前だけで根拠にしていたので足した。" +
          "要るのは j < i の組の可換性だけで、A_i どうし・B_j どうしの可換性は使わない。Lean は具体版 Ising2D.product_of_two_finite_products_of_matrices（ClaimFiniteProductsOfCommutingMatrices.lean）。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_finite_product_of_matrices_omitting_one_index",
    kind: "definition",
    title: { text: "一つの添字を除いた行列の有限積" },
    labels: ["def_finite_product_of_matrices_omitting_one_index"],
    lean: ["Ising2D.finiteMatrixProductOmitting", "Ising2D.finiteMatrixProductOmitting_def"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`r \in \mathbb{Z}_{\geq 2}`),
        "、",
        math(String.raw`\nu \in \{1,\dots,r\}`),
        "、",
        math(String.raw`A_1,\dots,A_r \in \mathrm{Mat}(n,\mathbb{C})`),
        " とする。写像 ",
        math(String.raw`s_{r,\nu} : \{1,\dots,r-1\} \to \{1,\dots,r\}`),
        " を",
      ]),
      displayMath(String.raw`s_{r,\nu}(j) := \begin{cases} j & (j < \nu) \\ j + 1 & (\nu \leq j) \end{cases}`),
      paragraph([
        "と定める（",
        math(String.raw`j < \nu`),
        " なら ",
        math(String.raw`j \leq r`),
        "、",
        math(String.raw`\nu \leq j \leq r-1`),
        " なら ",
        math(String.raw`j+1 \leq r`),
        " なので、値は ",
        math(String.raw`\{1,\dots,r\}`),
        " に入る）。そのうえで",
      ]),
      displayMath(String.raw`\prod_{j=1,\ j\neq\nu}^{r} A_j := \prod_{j=1}^{r-1} A_{s_{r,\nu}(j)} \ \in\ \mathrm{Mat}(n,\mathbb{C})`),
      paragraph([
        "と定める。右辺の有限積は ",
        ref("def_finite_product_of_matrices"),
        "（",
        math(String.raw`n \to n,\ r \to r-1,\ A_j \to A_{s_{r,\nu}(j)}`),
        "）による（",
        math(String.raw`r - 1 \geq 1`),
        " なので定まる）。",
        math(String.raw`s_{r,\nu}`),
        " は ",
        math(String.raw`\{1,\dots,r\}`),
        " から ",
        math(String.raw`\nu`),
        " を除いた添字を小さい順に並べるので、左辺は ",
        math(String.raw`A_\nu`),
        " 以外の因子を添字の小さい順に左から掛けた積である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_joint_eigenspace_decomposition の Step 1・Step 3 が ∏_{μ≠ν} を、添字が {1,…,r} の形でないのに def_finite_product_of_matrices の積として使っていたので足した。" +
          "Lean は Ising2D.finiteMatrixProductOmitting（DefinitionFiniteProductOfMatricesOmittingOneIndex.lean）。s_{r,ν} は Fin.succAbove。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_moving_one_factor_of_finite_product_to_the_end",
    kind: "claim",
    title: { text: "有限積の一つの因子を末尾へ寄せる" },
    labels: ["moving_one_factor_of_finite_product_to_the_end"],
    lean: ["Ising2D.moving_one_factor_of_finite_product_to_the_end", "Ising2D.moving_one_factor_of_finite_product_to_the_end_two_first", "Ising2D.moving_one_factor_of_finite_product_to_the_end_two_second"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`r \in \mathbb{Z}_{\geq 2}`),
        "、",
        math(String.raw`\nu \in \{1,\dots,r\}`),
        "、",
        math(String.raw`A_1,\dots,A_r \in \mathrm{Mat}(n,\mathbb{C})`),
        " が、",
        math(String.raw`\nu < j \leq r`),
        " を満たす全ての ",
        math(String.raw`j \in \{1,\dots,r\}`),
        " について ",
        math(String.raw`A_\nu A_j = A_j A_\nu`),
        " を満たすとする。有限積は ",
        ref("def_finite_product_of_matrices"),
        " と ",
        ref("def_finite_product_of_matrices_omitting_one_index"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`\prod_{j=1}^{r} A_j = \Bigl(\prod_{j=1,\ j\neq\nu}^{r} A_j\Bigr)A_\nu`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`r`),
        " についての帰納法で、全ての ",
        math(String.raw`\nu \in \{1,\dots,r\}`),
        " と仮定を満たす全ての族 ",
        math(String.raw`(A_j)`),
        " について示す。",
        math(String.raw`r = 2`),
        "、",
        math(String.raw`\nu = 1`),
        " のとき、",
        math(String.raw`s_{2,1}(1) = 2`),
        "（",
        math(String.raw`s_{2,1}`),
        " の定義の ",
        math(String.raw`\nu \leq j`),
        " の場合）なので",
      ]),
      displayMath(String.raw`\begin{aligned}
\prod_{j=1}^{2} A_j
&= \Bigl(\prod_{j=1}^{1} A_j\Bigr)A_2
&&(\because\ \blkref{def_finite_product_of_matrices})\\
&= A_1A_2
&&(\because\ \blkref{def_finite_product_of_matrices})\\
&= A_2A_1
&&(\because\ \text{仮定}\ A_\nu A_j = A_jA_\nu\ (\nu \to 1,\ j \to 2))\\
&= A_{s_{2,1}(1)}A_1
&&(\because\ s_{2,1}(1) = 2)\\
&= \Bigl(\prod_{j=1}^{1} A_{s_{2,1}(j)}\Bigr)A_1
&&\bigl(\because\ \blkref{def_finite_product_of_matrices}\ (r \to 1,\ A_j \to A_{s_{2,1}(j)})\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\prod_{j=1,\ j\neq 1}^{2} A_j\Bigr)A_1
&&\bigl(\because\ \blkref{def_finite_product_of_matrices_omitting_one_index}\ (r \to 2,\ \nu \to 1)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`r = 2`),
        "、",
        math(String.raw`\nu = 2`),
        " のとき、",
        math(String.raw`s_{2,2}(1) = 1`),
        "（",
        math(String.raw`s_{2,2}`),
        " の定義の ",
        math(String.raw`j < \nu`),
        " の場合）なので",
      ]),
      displayMath(String.raw`\begin{aligned}
\prod_{j=1}^{2} A_j
&= \Bigl(\prod_{j=1}^{1} A_j\Bigr)A_2
&&(\because\ \blkref{def_finite_product_of_matrices})\\
&= A_1A_2
&&(\because\ \blkref{def_finite_product_of_matrices})\\
&= A_{s_{2,2}(1)}A_2
&&(\because\ s_{2,2}(1) = 1)\\
&= \Bigl(\prod_{j=1}^{1} A_{s_{2,2}(j)}\Bigr)A_2
&&\bigl(\because\ \blkref{def_finite_product_of_matrices}\ (r \to 1,\ A_j \to A_{s_{2,2}(j)})\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\prod_{j=1,\ j\neq 2}^{2} A_j\Bigr)A_2
&&\bigl(\because\ \blkref{def_finite_product_of_matrices_omitting_one_index}\ (r \to 2,\ \nu \to 2)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`r \geq 2`),
        " で成り立つと仮定し、",
        math(String.raw`\nu \in \{1,\dots,r+1\}`),
        " と、",
        math(String.raw`\nu < j \leq r+1`),
        " で ",
        math(String.raw`A_\nu A_j = A_jA_\nu`),
        " を満たす ",
        math(String.raw`A_1,\dots,A_{r+1}`),
        " を取る。",
        math(String.raw`\nu = r+1`),
        " のとき、全ての ",
        math(String.raw`j \in \{1,\dots,r\}`),
        " で ",
        math(String.raw`j < \nu`),
        " なので ",
        math(String.raw`s_{r+1,r+1}(j) = j`),
        " であり",
      ]),
      displayMath(String.raw`\begin{aligned}
\prod_{j=1}^{r+1} A_j
&= \Bigl(\prod_{j=1}^{r} A_j\Bigr)A_{r+1}
&&(\because\ \blkref{def_finite_product_of_matrices})\\
&= \Bigl(\prod_{j=1}^{r} A_{s_{r+1,r+1}(j)}\Bigr)A_{r+1}
&&(\because\ s_{r+1,r+1}(j) = j\ (j \in \{1,\dots,r\}))\\
&= \Bigl(\prod_{j=1,\ j\neq r+1}^{r+1} A_j\Bigr)A_{r+1}
&&\bigl(\because\ \blkref{def_finite_product_of_matrices_omitting_one_index}\ (r \to r+1,\ \nu \to r+1)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`\nu \leq r`),
        " のとき、",
        math(String.raw`\nu \in \{1,\dots,r\}`),
        " と ",
        math(String.raw`A_1,\dots,A_r`),
        " は帰納法の仮定の前提（",
        math(String.raw`\nu < j \leq r`),
        " で ",
        math(String.raw`A_\nu A_j = A_jA_\nu`),
        "）を満たす。また ",
        math(String.raw`\nu \leq r`),
        " なので ",
        math(String.raw`s_{r+1,\nu}(r) = r+1`),
        "（",
        math(String.raw`\nu \leq j`),
        " の場合）であり、",
        math(String.raw`s_{r+1,\nu}`),
        " と ",
        math(String.raw`s_{r,\nu}`),
        " は同じ式で定まるので ",
        math(String.raw`j \in \{1,\dots,r-1\}`),
        " で ",
        math(String.raw`s_{r+1,\nu}(j) = s_{r,\nu}(j)`),
        " である。よって",
      ]),
      displayMath(String.raw`\begin{aligned}
\prod_{j=1}^{r+1} A_j
&= \Bigl(\prod_{j=1}^{r} A_j\Bigr)A_{r+1}
&&(\because\ \blkref{def_finite_product_of_matrices})\\
&= \Bigl(\Bigl(\prod_{j=1,\ j\neq\nu}^{r} A_j\Bigr)A_\nu\Bigr)A_{r+1}
&&(\because\ \text{帰納法の仮定}\ (\nu \to \nu,\ A_1,\dots,A_r \to A_1,\dots,A_r))\\
&= \Bigl(\prod_{j=1,\ j\neq\nu}^{r} A_j\Bigr)\bigl(A_\nu A_{r+1}\bigr)
&&\bigl(\because\ \blkref{mat_mult_associative}\ (m,n,p,q \to n,\ A \to \textstyle\prod_{j=1,\ j\neq\nu}^{r} A_j,\ B \to A_\nu,\ C \to A_{r+1})\bigr)\\
&= \Bigl(\prod_{j=1,\ j\neq\nu}^{r} A_j\Bigr)\bigl(A_{r+1}A_\nu\bigr)
&&(\because\ \text{仮定}\ A_\nu A_j = A_jA_\nu\ (j \to r+1)\text{。}\nu \leq r < r+1)\\
&= \Bigl(\Bigl(\prod_{j=1,\ j\neq\nu}^{r} A_j\Bigr)A_{r+1}\Bigr)A_\nu
&&\bigl(\because\ \blkref{mat_mult_associative}\ (m,n,p,q \to n,\ A \to \textstyle\prod_{j=1,\ j\neq\nu}^{r} A_j,\ B \to A_{r+1},\ C \to A_\nu)\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\Bigl(\prod_{j=1}^{r-1} A_{s_{r,\nu}(j)}\Bigr)A_{r+1}\Bigr)A_\nu
&&\bigl(\because\ \blkref{def_finite_product_of_matrices_omitting_one_index}\ (r \to r)\bigr)\\
&= \Bigl(\Bigl(\prod_{j=1}^{r-1} A_{s_{r,\nu}(j)}\Bigr)A_{s_{r+1,\nu}(r)}\Bigr)A_\nu
&&(\because\ s_{r+1,\nu}(r) = r+1)\\
&= \Bigl(\Bigl(\prod_{j=1}^{r-1} A_{s_{r+1,\nu}(j)}\Bigr)A_{s_{r+1,\nu}(r)}\Bigr)A_\nu
&&(\because\ s_{r+1,\nu}(j) = s_{r,\nu}(j)\ (j \in \{1,\dots,r-1\}))\\
&= \Bigl(\prod_{j=1}^{r} A_{s_{r+1,\nu}(j)}\Bigr)A_\nu
&&\bigl(\because\ \blkref{def_finite_product_of_matrices}\ (r \to r-1,\ A_j \to A_{s_{r+1,\nu}(j)})\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\prod_{j=1,\ j\neq\nu}^{r+1} A_j\Bigr)A_\nu
&&\bigl(\because\ \blkref{def_finite_product_of_matrices_omitting_one_index}\ (r \to r+1)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_joint_eigenspace_decomposition の Step 1・Step 3 が「因子の可換性により添字 ν の因子を末尾へ寄せる」「異なる添字の因子の可換性」を名前だけで根拠にしていたので足した。" +
          "要るのは ν < j の組の可換性だけである。Lean は具体版 Ising2D.moving_one_factor_of_finite_product_to_the_end（DefinitionFiniteProductOfMatricesOmittingOneIndex.lean）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_matrix_sum_with_itself_zero_implies_zero",
    kind: "claim",
    title: { text: "自分自身との和が零行列なら零行列" },
    labels: ["matrix_sum_with_itself_zero_implies_zero"],
    lean: ["Ising2D.matrix_eq_zero_of_add_self_eq_zero", "Ising2D.matrix_eq_zero_of_add_self_eq_zero_apply", "Ising2D.eq_zero_of_add_self_eq_zero_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X \in \mathrm{Mat}(m,p,\mathbb{C})`),
        " が ",
        math(String.raw`X + X = O`),
        " を満たすとする。和は ",
        ref("def_matrix_sum"),
        "、",
        math(String.raw`O \in \mathrm{Mat}(m,p,\mathbb{C})`),
        " は ",
        ref("def_zero_matrix"),
        " の零行列である。このとき",
      ]),
      displayMath(String.raw`X = O`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`2_{\mathbb{C}} = \iota_{\mathbb{R}\to\mathbb{C}}(2)`),
        " である（",
        ref("inclusion_rr_to_cc"),
        " の略記）。",
      ]),
      displayMath(String.raw`\begin{aligned}
2_{\mathbb{C}}
&= (2,0)
&&\bigl(\because\ \blkref{inclusion_rr_to_cc}\bigr)\\
&\neq (0,0)
&&(\because\ \text{第 1 成分が}\ 2 \neq 0\ (\mathbb{R}))\\
&= 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{inclusion_rr_to_cc}\bigr)
\end{aligned}`),
      paragraph([
        "よって ",
        math(String.raw`2_{\mathbb{C}} \neq 0_{\mathbb{C}}`),
        " なので、",
        ref("complex_numbers_form_a_field"),
        " の逆元の存在から ",
        math(String.raw`2_{\mathbb{C}}^{-1} \in \mathbb{C}`),
        " で ",
        math(String.raw`2_{\mathbb{C}}^{-1}\,2_{\mathbb{C}} = 1_{\mathbb{C}}`),
        " となるものが取れる。両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,p,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
X_{ik}
&= 1_{\mathbb{C}}\,X_{ik}
&&\bigl(\because\ 1_{\mathbb{C}}\ \text{は}\ \mathbb{C}\ \text{の積の単位元 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \bigl(2_{\mathbb{C}}^{-1}\,2_{\mathbb{C}}\bigr)\,X_{ik}
&&\bigl(\because\ 2_{\mathbb{C}}^{-1}\ \text{の取り方}\bigr)\\
&= 2_{\mathbb{C}}^{-1}\bigl(2_{\mathbb{C}}\,X_{ik}\bigr)
&&\bigl(\because\ \mathbb{C}\ \text{の積の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= 2_{\mathbb{C}}^{-1}\bigl((1_{\mathbb{C}} + 1_{\mathbb{C}})\,X_{ik}\bigr)
&&\bigl(\because\ \blkref{one_plus_one_is_two_in_cc}\ \text{を右辺から左辺へ}\bigr)\\
&= 2_{\mathbb{C}}^{-1}\bigl(1_{\mathbb{C}}\,X_{ik} + 1_{\mathbb{C}}\,X_{ik}\bigr)
&&\bigl(\because\ \mathbb{C}\ \text{の分配律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= 2_{\mathbb{C}}^{-1}\bigl(X_{ik} + X_{ik}\bigr)
&&\bigl(\because\ 1_{\mathbb{C}}\ \text{は}\ \mathbb{C}\ \text{の積の単位元 }\blkref{complex_numbers_form_a_field}\ \text{を 2 か所へ}\bigr)\\
&= 2_{\mathbb{C}}^{-1}\,(X + X)_{ik}
&&\bigl(\because\ \blkref{def_matrix_sum}\bigr)\\
&= 2_{\mathbb{C}}^{-1}\,O_{ik}
&&(\because\ \text{仮定}\ X + X = O)\\
&= 2_{\mathbb{C}}^{-1}\,0_{\mathbb{C}}
&&\bigl(\because\ \blkref{def_zero_matrix}\bigr)\\
&= 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{complex_times_zero_is_zero}\ (z \to 2_{\mathbb{C}}^{-1})\bigr)\\
&= O_{ik}
&&\bigl(\because\ \blkref{def_zero_matrix}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_number_operator_idempotent (1) が「同じ項の和」で X + X を 2X とし、行列に「ℂ の四則」を当てて ½ を掛けていたので、成分の鎖で示すこの主張に置き換えた。Lean は具体版 Ising2D.matrix_eq_zero_of_add_self_eq_zero（ClaimZeroMatrixProductAndSumEquations.lean）。",
        "2026-11-10（Lean の通しの証明）: 準備の 1_ℂ+1_ℂ = 2_ℂ の 4 行の鎖を、同じ鎖を置いていたほかの証明と合わせて主張 one_plus_one_is_two_in_cc にし、ここではその参照にした。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の二十単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.eq_zero_of_add_self_eq_zero_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowZeroMatrixProductAndSumEquations.lean。番号 ν^{-1} で Fin n の行列へ移して、この主張を引く）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_matrix_summand_from_sum_equation",
    kind: "claim",
    title: { text: "和の等式から右の項を差で表す" },
    labels: ["matrix_summand_from_sum_equation"],
    lean: ["Ising2D.matrix_eq_sub_of_add_eq", "Ising2D.matrix_eq_sub_of_add_eq_apply", "Ising2D.eq_sub_of_add_eq_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B, C \in \mathrm{Mat}(m,p,\mathbb{C})`),
        " が ",
        math(String.raw`A + B = C`),
        " を満たすとする。和は ",
        ref("def_matrix_sum"),
        "、差は ",
        ref("def_matrix_difference"),
        " による。このとき",
      ]),
      displayMath(String.raw`B = C - A`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,p,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
B_{ik}
&= 0_{\mathbb{C}} + B_{ik}
&&\bigl(\because\ \blkref{complex_zero_plus_is_original}\ (z \to B_{ik})\ \text{を右辺から左辺へ}\bigr)\\
&= \bigl((-A_{ik}) + A_{ik}\bigr) + B_{ik}
&&\bigl(\because\ \blkref{negation_plus_self_is_zero_in_cc}\ (x \to A_{ik})\ \text{を右辺から左辺へ}\bigr)\\
&= (-A_{ik}) + \bigl(A_{ik} + B_{ik}\bigr)
&&\bigl(\because\ \mathbb{C}\ \text{の加法の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= (-A_{ik}) + (A + B)_{ik}
&&\bigl(\because\ \blkref{def_matrix_sum}\bigr)\\
&= (-A_{ik}) + C_{ik}
&&(\because\ \text{仮定}\ A + B = C)\\
&= C_{ik} + (-A_{ik})
&&\bigl(\because\ \mathbb{C}\ \text{の加法の交換律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= C_{ik} - A_{ik}
&&\bigl(\because\ \blkref{def_complex_difference}\ \text{を右辺から左辺へ}\bigr)\\
&= (C - A)_{ik}
&&\bigl(\because\ \blkref{def_matrix_difference}\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_number_operator_idempotent (2) が行列の等式に「ℂ の四則」を当てて ψ̌ψ̌^† = (ψ̌^†ψ̌ + ψ̌ψ̌^†) - ψ̌^†ψ̌ としていたので、成分の鎖で示すこの主張に置き換えた。Lean は具体版 Ising2D.matrix_eq_sub_of_add_eq（ClaimZeroMatrixProductAndSumEquations.lean）。",
        "2026-11-14（Lean の通しの証明のゴールラインの確認）: 左から 0_C を足す行（右辺から左辺へ）の根拠を、complex_numbers_form_a_field の「加法の単位元」（右から足す z + 0_C = z しか示していない）から complex_zero_plus_is_original に替えた。式は不変。",
        "2026-11-14（Lean の通しの証明のゴールラインの確認）: 0_C を (-A_{ik}) + A_{ik}（逆元を左から足した和）に開く行（右辺から左辺へ）の根拠を、complex_numbers_form_a_field の加法の逆元（右から足す z + (-z) = 0_C しか示していない）から negation_plus_self_is_zero_in_cc (x → A_{ik}) に替えた。式は不変。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の二十単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.eq_sub_of_add_eq_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowZeroMatrixProductAndSumEquations.lean。番号 ν^{-1} で Fin n の行列へ移して、この主張を引く）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_matrix_plus_difference_cancels",
    kind: "claim",
    title: { text: "行列 A と差 B − A の和は B" },
    labels: ["matrix_plus_difference_cancels"],
    lean: ["Ising2D.matrix_add_sub_cancel", "Ising2D.matrix_add_sub_cancel_apply", "Ising2D.add_sub_cancel_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(m,p,\mathbb{C})`),
        " について",
      ]),
      displayMath(String.raw`A + (B - A) = B`),
      paragraph([
        "が成り立つ。和は ",
        ref("def_matrix_sum"),
        "、差は ",
        ref("def_matrix_difference"),
        " による。",
      ]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(m,p,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(A + (B - A)\bigr)_{ik}
&= A_{ik} + (B - A)_{ik}
&&\bigl(\because\ \blkref{def_matrix_sum}\bigr)\\
&= A_{ik} + \bigl(B_{ik} - A_{ik}\bigr)
&&\bigl(\because\ \blkref{def_matrix_difference}\bigr)\\
&= A_{ik} + \bigl(B_{ik} + (-A_{ik})\bigr)
&&\bigl(\because\ \blkref{def_complex_difference}\bigr)\\
&= A_{ik} + \bigl((-A_{ik}) + B_{ik}\bigr)
&&\bigl(\because\ \mathbb{C}\ \text{の加法の交換律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= \bigl(A_{ik} + (-A_{ik})\bigr) + B_{ik}
&&\bigl(\because\ \mathbb{C}\ \text{の加法の結合律 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= 0_{\mathbb{C}} + B_{ik}
&&\bigl(\because\ -A_{ik}\ \text{は}\ A_{ik}\ \text{の加法の逆元 }\blkref{complex_numbers_form_a_field}\bigr)\\
&= B_{ik}
&&\bigl(\because\ \blkref{complex_zero_plus_is_original}\ (z \to B_{ik})\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02: 原文（Typst）に対応ブロックは無い。check_joint_eigenspace_decomposition の Step 0 が R_μ^{(1)} + R_μ^{(0)} = ň_μ + (I − ň_μ) = I を「行列の加法（加法逆元と単位元）」とだけ書いて主張を置かずに使っていたので足した。Lean は具体版 Ising2D.matrix_add_sub_cancel（ClaimMatrixPlusDifferenceCancels.lean）。",
        "2026-11-14（Lean の通しの証明のゴールラインの確認）: 左から足した 0_C を消す行の根拠を、complex_numbers_form_a_field の「加法の単位元」（右から足す z + 0_C = z しか示していない）から complex_zero_plus_is_original に替えた。式は不変。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の十八単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.add_sub_cancel_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowMatrixPlusDifferenceCancels.lean。番号 ν^{-1} で Fin n の行列へ移して、この主張の成分の鎖を引く）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_product_of_anticommuting_matrices_commutes",
    kind: "claim",
    title: { text: "反可換な二つの行列の積は可換" },
    labels: ["product_of_anticommuting_matrices_commutes"],
    lean: ["Ising2D.matrix_mul_comm_of_anticomm_pair", "Ising2D.mul_comm_of_anticomm_pair_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`G, X, Y \in \mathrm{Mat}(n,\mathbb{C})`),
        " が ",
        math(String.raw`GX = -(XG)`),
        " と ",
        math(String.raw`GY = -(YG)`),
        " を満たすとする。積は ",
        ref("mat_mult"),
        "、符号反転は ",
        ref("def_matrix_negation"),
        " による。このとき",
      ]),
      displayMath(String.raw`G(XY) = (XY)G`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      displayMath(String.raw`\begin{aligned}
G(XY)
&= (GX)Y
&&(\because\ \blkref{mat_mult_associative})\\
&= \bigl(-(XG)\bigr)Y
&&(\because\ \text{仮定}\ GX = -(XG))\\
&= -\bigl((XG)Y\bigr)
&&(\because\ \blkref{negation_factors_out_of_left_factor})\\
&= -\bigl(X(GY)\bigr)
&&(\because\ \blkref{mat_mult_associative})\\
&= -\Bigl(X\bigl(-(YG)\bigr)\Bigr)
&&(\because\ \text{仮定}\ GY = -(YG))\\
&= -\Bigl(-\bigl(X(YG)\bigr)\Bigr)
&&(\because\ \blkref{negation_factors_out_of_right_factor})\\
&= X(YG)
&&(\because\ \blkref{matrix_double_negation})\\
&= (XY)G
&&(\because\ \blkref{mat_mult_associative})
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02（全証明の SageMath 検算 epsilon_commutes_with_transfer_matrices）: 原文（Typst）に対応ブロックは無い。ε と σ_m^zσ_{m+1}^z、ε と Y_mZ_{m'} の可換性を「反可換性を二回使う」の散文で済ませていたので、一つの主張として切り出した。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の十九単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.mul_comm_of_anticomm_pair_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowProductOfAnticommutingMatricesCommutes.lean。番号 ν^{-1} で二つの仮定を Fin n の行列へ移して、この主張を引く）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_commuting_with_scalar_multiple",
    kind: "claim",
    title: { text: "可換な行列のスカラー倍とも可換" },
    labels: ["commuting_with_scalar_multiple"],
    lean: ["Ising2D.matrix_mul_smul_comm_of_commute", "Ising2D.mul_smul_comm_of_commute_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`c \in \mathbb{C}`),
        "、",
        math(String.raw`G, X \in \mathrm{Mat}(n,\mathbb{C})`),
        " が ",
        math(String.raw`GX = XG`),
        " を満たすとする。スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`G(cX) = (cX)G`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      displayMath(String.raw`\begin{aligned}
G(cX)
&= c(GX)
&&(\because\ \blkref{scalar_multiple_factors_out_of_right_factor})\\
&= c(XG)
&&(\because\ \text{仮定}\ GX = XG)\\
&= (cX)G
&&(\because\ \blkref{scalar_multiple_factors_out_of_left_factor})
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02（全証明の SageMath 検算 epsilon_commutes_with_transfer_matrices）: 原文（Typst）に対応ブロックは無い。ε と転送行列の可換性の証明が「スカラー倍との可換性」を根拠なしで使っていたので足した。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の十五単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.mul_smul_comm_of_commute_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowCommutingWithScalarMultiple.lean。この証明の 3 段を、引く主張の Mat(2^M, ℂ) の具体版で辿る）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_commuting_with_finite_sum",
    kind: "claim",
    title: { text: "可換な行列の有限和とも可換" },
    labels: ["commuting_with_finite_sum"],
    statement: [
      paragraph([
        math(String.raw`n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`G, X_1, \dots, X_r \in \mathrm{Mat}(n,\mathbb{C})`),
        " が、すべての ",
        math(String.raw`j \in \{1,\dots,r\}`),
        " について ",
        math(String.raw`GX_j = X_jG`),
        " を満たすとする。有限和は ",
        ref("def_finite_sum_of_matrices"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`G\Bigl(\sum_{j=1}^{r} X_j\Bigr) = \Bigl(\sum_{j=1}^{r} X_j\Bigr)G`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`r`),
        " についての帰納法で示す。",
        math(String.raw`r = 1`),
        " のとき、",
      ]),
      displayMath(String.raw`\begin{aligned}
G\Bigl(\sum_{j=1}^{1} X_j\Bigr)
&= GX_1
&&(\because\ \blkref{def_finite_sum_of_matrices})\\
&= X_1G
&&(\because\ \text{仮定}\ GX_1 = X_1G)\\
&= \Bigl(\sum_{j=1}^{1} X_j\Bigr)G
&&(\because\ \blkref{def_finite_sum_of_matrices})
\end{aligned}`),
      paragraph([
        math(String.raw`r`),
        " で成り立つとし、",
        math(String.raw`X_1,\dots,X_{r+1}`),
        " がすべて ",
        math(String.raw`G`),
        " と可換とする。",
        math(String.raw`X_1,\dots,X_r`),
        " に帰納法の仮定を当てて",
      ]),
      displayMath(String.raw`\begin{aligned}
G\Bigl(\sum_{j=1}^{r+1} X_j\Bigr)
&= G\Bigl(\Bigl(\sum_{j=1}^{r} X_j\Bigr) + X_{r+1}\Bigr)
&&(\because\ \blkref{def_finite_sum_of_matrices})\\
&= G\Bigl(\sum_{j=1}^{r} X_j\Bigr) + GX_{r+1}
&&(\because\ \blkref{mat_mult_distributes_over_sum_in_right_factor})\\
&= \Bigl(\sum_{j=1}^{r} X_j\Bigr)G + GX_{r+1}
&&(\because\ \text{帰納法の仮定})\\
&= \Bigl(\sum_{j=1}^{r} X_j\Bigr)G + X_{r+1}G
&&(\because\ \text{仮定}\ GX_{r+1} = X_{r+1}G)\\
&= \Bigl(\Bigl(\sum_{j=1}^{r} X_j\Bigr) + X_{r+1}\Bigr)G
&&(\because\ \blkref{mat_mult_distributes_over_sum_in_left_factor})\\
&= \Bigl(\sum_{j=1}^{r+1} X_j\Bigr)G
&&(\because\ \blkref{def_finite_sum_of_matrices})
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02（全証明の SageMath 検算 epsilon_commutes_with_transfer_matrices）: 原文（Typst）に対応ブロックは無い。ε と転送行列の可換性の証明が「行列積の有限和への分配」で済ませていた段を、有限和の定義による帰納法として足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_commuting_with_difference",
    kind: "claim",
    title: { text: "可換な二つの行列の差とも可換" },
    labels: ["commuting_with_difference"],
    lean: ["Ising2D.matrix_mul_sub_eq_sub_mul_of_commute", "Ising2D.mul_sub_eq_sub_mul_of_commute_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`G, X, W \in \mathrm{Mat}(n,\mathbb{C})`),
        " が ",
        math(String.raw`GX = XG`),
        " と ",
        math(String.raw`GW = WG`),
        " を満たすとする。差は ",
        ref("def_matrix_difference"),
        "、積は ",
        ref("mat_mult"),
        " による。このとき",
      ]),
      displayMath(String.raw`G(X - W) = (X - W)G`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      displayMath(String.raw`\begin{aligned}
G(X - W)
&= G\bigl(X + (-W)\bigr)
&&(\because\ \blkref{matrix_difference_is_sum_with_negation})\\
&= GX + G(-W)
&&(\because\ \blkref{mat_mult_distributes_over_sum_in_right_factor})\\
&= XG + G(-W)
&&(\because\ \text{仮定}\ GX = XG)\\
&= XG + \bigl(-(GW)\bigr)
&&(\because\ \blkref{negation_factors_out_of_right_factor})\\
&= XG + \bigl(-(WG)\bigr)
&&(\because\ \text{仮定}\ GW = WG)\\
&= XG + (-W)G
&&(\because\ \blkref{negation_factors_out_of_left_factor})\\
&= \bigl(X + (-W)\bigr)G
&&(\because\ \blkref{mat_mult_distributes_over_sum_in_left_factor})\\
&= (X - W)G
&&(\because\ \blkref{matrix_difference_is_sum_with_negation})
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02（全証明の SageMath 検算 epsilon_commutes_with_transfer_matrices）: 原文（Typst）に対応ブロックは無い。H_1^{(+)} = Σ Y_mZ_{m+1} - Y_{M_col}Z_1 の差の項と ε の可換性を引けるよう足した。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の十一単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.mul_sub_eq_sub_mul_of_commute_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowCommutingWithDifference.lean。この証明の 8 段の鎖を、各段が引く主張の Mat(2^M, ℂ) の具体版で辿る）。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_subspace",
    kind: "definition",
    title: { text: "部分空間" },
    labels: ["def_subspace"],
    lean: ["Ising2D.IsSubspaceMat", "Ising2D.isSubspaceMat_univ"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        " とする。",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " は ",
        ref("mat_mult"),
        " の記号、行列の和は ",
        ref("def_matrix_sum"),
        "、スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、",
        math(String.raw`O \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " は ",
        ref("def_zero_matrix"),
        " の零行列である。部分集合 ",
        math(String.raw`U \subseteq \mathrm{Mat}(m,n,\mathbb{C})`),
        " が次の三つを満たすとき、",
        math(String.raw`U`),
        " を ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の部分空間と呼ぶ。",
      ]),
      list([
        ["(i) ", math(String.raw`O \in U`), "。"],
        ["(ii) ", math(String.raw`A, B \in U`), " ならば ", math(String.raw`A + B \in U`), "。"],
        ["(iii) ", math(String.raw`a \in \mathbb{C}`), "、", math(String.raw`A \in U`), " ならば ", math(String.raw`aA \in U`), "。"],
      ]),
      paragraph([
        math(String.raw`n = 1`),
        " のとき ",
        math(String.raw`\mathrm{Mat}(m,1,\mathbb{C})`),
        " は ",
        ref("def_complex_number_vectors"),
        " により数ベクトル全体 ",
        math(String.raw`\mathbb{C}^m`),
        " であり、このとき ",
        math(String.raw`U`),
        " を ",
        math(String.raw`\mathbb{C}^m`),
        " の部分空間とも呼ぶ。",
        math(String.raw`U = \mathrm{Mat}(m,n,\mathbb{C})`),
        " は (i)〜(iii) を満たす（",
        math(String.raw`O`),
        "・",
        math(String.raw`A + B`),
        "・",
        math(String.raw`aA`),
        " は ",
        ref("def_zero_matrix"),
        "・",
        ref("def_matrix_sum"),
        "・",
        ref("def_matrix_scalar_multiple"),
        " で ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の元として定めたものである）。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。本文は部分空間・基底・次元・直和を定義せずに使っていた（tensor_basis の dim_ℂ、trace_of_idempotent の ℂ^n = im Q ⊕ ker Q と dim_ℂ im Q、def_simple_eigenvalue の dim_ℂ E_λ(A) など）。" +
          "一般のベクトル空間・体へ持ち上げず（README 4 節）、行列全体 Mat(m,n,ℂ)（数ベクトル全体 ℂ^m はその n = 1 の場合）の中で定めた。数値検証は主張の側（linear_combination_of_subspace_elements_stays_in_subspace など）で行う。",
        "2026-11-26（Lean の点検の直し、状態台帳の行「行列とその演算」の三単位目）: 数ベクトルを n 行 1 列の行列として扱う根拠を、mat_mult の「みなし」の文（名前を付けた写像を通さない同一視で、削った）から、定義のブロック def_complex_number_vectors（ℂ^n := Mat(n,1,ℂ)）の参照にした。式は不変。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_linear_combination",
    kind: "definition",
    title: { text: "有限族の線型結合" },
    labels: ["def_linear_combination"],
    lean: ["Ising2D.matLinComb", "Ising2D.MatIsLinComb"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`p \in \mathbb{Z}_{\geq 0}`),
        "、",
        math(String.raw`u_1,\dots,u_p \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）、",
        math(String.raw`c_1,\dots,c_p \in \mathbb{C}`),
        " とする。",
        math(String.raw`p`),
        " 個の元の並び ",
        math(String.raw`(u_1,\dots,u_p)`),
        " を族と呼び、",
        math(String.raw`p`),
        " をその元の個数と呼ぶ（",
        math(String.raw`p = 0`),
        " の族は元を持たない）。",
      ]),
      displayMath(String.raw`\sum_{t=1}^{p} c_t u_t :=
\begin{cases}
  O & (p = 0) \\
  \displaystyle\sum_{t=1}^{p} (c_t u_t) & (p \geq 1)
\end{cases}`),
      paragraph([
        "と定め、族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " の係数 ",
        math(String.raw`c_1,\dots,c_p`),
        " による線型結合と呼ぶ。",
        math(String.raw`O \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " は ",
        ref("def_zero_matrix"),
        " の零行列、",
        math(String.raw`c_t u_t`),
        " は ",
        ref("def_matrix_scalar_multiple"),
        " のスカラー倍、",
        math(String.raw`p \geq 1`),
        " の右辺は ",
        ref("def_finite_sum_of_matrices"),
        " の有限和（",
        math(String.raw`r \to p,\ X_t \to c_t u_t`),
        "）である。",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " について、",
        math(String.raw`A = \sum_{t=1}^{p} c_t u_t`),
        " を満たす ",
        math(String.raw`c_1,\dots,c_p \in \mathbb{C}`),
        " が存在するとき、",
        math(String.raw`A`),
        " は族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " の線型結合であるという。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。「線型結合」「一次結合」は本文で定義されずに使われていた（Z_Y_generate_algebra、V1_restriction_to_eigenspaces など）。" +
          "元を持たない族（p = 0）の線型結合を零行列と定めたのは、零部分空間 {O} の基底を元を持たない族とし、基底の存在（subspace_has_basis）を例外なく述べるためである。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_spanning_family",
    kind: "definition",
    title: { text: "族が部分空間を張る" },
    labels: ["def_spanning_family"],
    lean: ["Ising2D.MatSpans"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`U`),
        " を ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の部分空間（",
        ref("def_subspace"),
        "）、",
        math(String.raw`p \in \mathbb{Z}_{\geq 0}`),
        "、",
        math(String.raw`u_1,\dots,u_p \in U`),
        " とする。",
        math(String.raw`U`),
        " のすべての元が族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " の線型結合（",
        ref("def_linear_combination"),
        "）であるとき、族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " は ",
        math(String.raw`U`),
        " を張る（",
        math(String.raw`\mathbb{C}`),
        " 上張る）という。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。「張る」は kronecker_family_of_spanning_family_spans・Z_Y_generate_algebra などで、その場の言い換え（「すなわち任意の A について…と書ける」）だけで使われていた。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_linearly_independent",
    kind: "definition",
    title: { text: "線型独立" },
    labels: ["def_linearly_independent"],
    lean: ["Ising2D.MatLinIndep"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`p \in \mathbb{Z}_{\geq 0}`),
        "、",
        math(String.raw`u_1,\dots,u_p \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。",
        math(String.raw`c_1,\dots,c_p \in \mathbb{C}`),
        " が ",
        math(String.raw`\sum_{t=1}^{p} c_t u_t = O`),
        "（左辺は ",
        ref("def_linear_combination"),
        "、",
        math(String.raw`O`),
        " は ",
        ref("def_zero_matrix"),
        " の零行列）を満たすならば、すべての ",
        math(String.raw`t \in \{1,\dots,p\}`),
        " について ",
        math(String.raw`c_t = 0_{\mathbb{C}}`),
        " であるとき、族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " は線型独立（",
        math(String.raw`\mathbb{C}`),
        " 上線型独立）であるという。",
        math(String.raw`0_{\mathbb{C}}`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記である。",
        math(String.raw`p = 0`),
        " の族では「すべての ",
        math(String.raw`t`),
        "」が空なので、この条件は満たされる。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。「線型独立」は kronecker_family_of_independent_family_is_independent・Z_Y_linearly_independent などで、その場の言い換えだけで使われていた。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_basis",
    kind: "definition",
    title: { text: "基底" },
    labels: ["def_basis"],
    lean: ["Ising2D.MatIsBasis"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`U`),
        " を ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の部分空間（",
        ref("def_subspace"),
        "）、",
        math(String.raw`p \in \mathbb{Z}_{\geq 0}`),
        "、",
        math(String.raw`u_1,\dots,u_p \in U`),
        " とする。族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " が ",
        math(String.raw`U`),
        " を張り（",
        ref("def_spanning_family"),
        "）、かつ線型独立（",
        ref("def_linearly_independent"),
        "）であるとき、",
        math(String.raw`(u_1,\dots,u_p)`),
        " を ",
        math(String.raw`U`),
        " の基底（",
        math(String.raw`\mathbb{C}`),
        "-基底）と呼ぶ。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。「基底」「ℂ-基底」は tensor_basis・trace_of_idempotent・eigenvalues_of_V_plus などで定義されずに使われていた。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_basis_indexed_by_finite_set",
    kind: "definition",
    title: { text: "有限集合を添字とする族の基底" },
    labels: ["def_basis_indexed_by_finite_set"],
    lean: ["Ising2D.MatIsBasisIndexed"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`U`),
        " を ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の部分空間（",
        ref("def_subspace"),
        "）、",
        math(String.raw`\mathcal{A}`),
        " を元の個数が ",
        math(String.raw`p \in \mathbb{Z}_{\geq 0}`),
        " の有限集合とし、各 ",
        math(String.raw`a \in \mathcal{A}`),
        " について ",
        math(String.raw`u_a \in U`),
        " とする。全単射 ",
        math(String.raw`\pi : \{1,\dots,p\} \to \mathcal{A}`),
        " であって、族 ",
        math(String.raw`(u_{\pi(1)},\dots,u_{\pi(p)})`),
        " が ",
        math(String.raw`U`),
        " の基底（",
        ref("def_basis"),
        "）となるものが存在するとき、族 ",
        math(String.raw`(u_a)_{a \in \mathcal{A}}`),
        " は ",
        math(String.raw`U`),
        " の基底であるという。",
        math(String.raw`\mathcal{A}`),
        " が ",
        math(String.raw`\{1,\dots,p\}`),
        " そのものであるときは、この定義を使わず ",
        ref("def_basis"),
        " の意味で読む。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。tensor_basis の (E_{I,J})_{I,J∈𝓘_M}、eigenvalues_of_V_plus の (q_ε)_ε のように、本文の基底は 1, …, p 以外の有限集合を添字に持つ。" +
          "有限和は 1, …, p の添字でしか定めていない（def_finite_sum_of_matrices）ので、添字集合を 1, …, p へ並べる全単射を通して def_basis へ帰着させた。" +
          "並べ方によらないこと（並べ替えても基底であること）は本文のどこも使わないので主張しない。添字集合が 1, …, p そのものときの二通りの読みを避けるため、その場合はこの定義を使わないと書いた。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_finite_sum_of_complex_numbers_times_complex_number",
    kind: "claim",
    title: { text: "複素数の有限和に右から複素数を掛けると、各項に掛けた和になる" },
    labels: ["finite_sum_of_complex_numbers_times_complex_number"],
    lean: ["Ising2D.finite_sum_of_complex_numbers_times_complex_number"],
    statement: [
      paragraph([
        math(String.raw`m \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`y_1,\dots,y_m, w \in \mathbb{C}`),
        " とする。有限和は ",
        ref("def_finite_sum_of_complex_numbers"),
        "、積は ",
        ref("definition_of_cc"),
        " による。このとき",
      ]),
      displayMath(String.raw`\sum_{j=1}^{m} (y_j w) = \Bigl(\sum_{j=1}^{m} y_j\Bigr) w`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`m`),
        " についての帰納法で示す。",
        math(String.raw`m = 1`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{1} (y_j w)
&= y_1 w
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ (z_j \to y_j w)\bigr)\\
&= \Bigl(\sum_{j=1}^{1} y_j\Bigr) w
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`m`),
        " で成り立つと仮定し、",
        math(String.raw`y_1,\dots,y_{m+1} \in \mathbb{C}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{m+1} (y_j w)
&= \Bigl(\sum_{j=1}^{m} (y_j w)\Bigr) + y_{m+1} w
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ (z_j \to y_j w)\bigr)\\
&= \Bigl(\sum_{j=1}^{m} y_j\Bigr) w + y_{m+1} w
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&= \Bigl(\Bigl(\sum_{j=1}^{m} y_j\Bigr) + y_{m+1}\Bigr) w
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の分配律}\ (a + b)c = ac + bc\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\sum_{j=1}^{m+1} y_j\Bigr) w
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。homogeneous_linear_equations_with_more_unknowns_have_nonzero_solution の証明で、係数の有限和に共通の因子を掛けた形を各項へ配るのに要る。実数の版 finite_sum_of_real_scalar_multiples と同じ帰納法で示した。数値検証: sagemath/check/finite_sum_of_complex_numbers_times_complex_number/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_linear_combination_splits_off_last_term",
    kind: "claim",
    title: { text: "線型結合から最後の項を切り離す" },
    labels: ["linear_combination_splits_off_last_term"],
    lean: ["Ising2D.linear_combination_splits_off_last_term"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`p \in \mathbb{Z}_{\geq 0}`),
        "、",
        math(String.raw`u_1,\dots,u_{p+1} \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`c_1,\dots,c_{p+1} \in \mathbb{C}`),
        " とする。線型結合は ",
        ref("def_linear_combination"),
        "、和は ",
        ref("def_matrix_sum"),
        " による。このとき",
      ]),
      displayMath(String.raw`\sum_{t=1}^{p+1} c_t u_t = \Bigl(\sum_{t=1}^{p} c_t u_t\Bigr) + c_{p+1} u_{p+1}`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([math(String.raw`p = 0`), " のとき"]),
      displayMath(String.raw`\begin{aligned}
\sum_{t=1}^{1} c_t u_t
&= \sum_{t=1}^{1} (c_t u_t)
&&\bigl(\because\ \blkref{def_linear_combination}\ \text{の}\ p \geq 1\ \text{の場合}\ (p \to 1)\bigr)\\
&= c_1 u_1
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\ (r \to 1)\bigr)\\
&= O + c_1 u_1
&&\bigl(\because\ \blkref{zero_matrix_plus_matrix}\ (X \to c_1 u_1)\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\sum_{t=1}^{0} c_t u_t\Bigr) + c_1 u_1
&&\bigl(\because\ \blkref{def_linear_combination}\ \text{の}\ p = 0\ \text{の場合を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph(["である。", math(String.raw`p \geq 1`), " のとき"]),
      displayMath(String.raw`\begin{aligned}
\sum_{t=1}^{p+1} c_t u_t
&= \sum_{t=1}^{p+1} (c_t u_t)
&&\bigl(\because\ \blkref{def_linear_combination}\ (p \to p+1)\bigr)\\
&= \Bigl(\sum_{t=1}^{p} (c_t u_t)\Bigr) + c_{p+1} u_{p+1}
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\ (r \to p,\ X_t \to c_t u_t)\bigr)\\
&= \Bigl(\sum_{t=1}^{p} c_t u_t\Bigr) + c_{p+1} u_{p+1}
&&\bigl(\because\ \blkref{def_linear_combination}\ \text{を右辺から左辺へ。}p \geq 1\bigr)
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。def_linear_combination は元を持たない族（p = 0）の線型結合を零行列と定めたので、def_finite_sum_of_matrices の漸化式を p = 0 から使える形にした。数値検証: sagemath/check/linear_combination_splits_off_last_term/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_matrix_sum_is_associative",
    kind: "claim",
    title: { text: "行列の和の結合律" },
    labels: ["matrix_sum_is_associative"],
    lean: ["Ising2D.matrix_sum_is_associative"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B, C \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。和は ",
        ref("def_matrix_sum"),
        " による。このとき",
      ]),
      displayMath(String.raw`(A + B) + C = A + (B + C)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,n\}`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl((A + B) + C\bigr)_{ik}
&= (A + B)_{ik} + C_{ik}
&&(\because\ \blkref{def_matrix_sum})\\
&= (A_{ik} + B_{ik}) + C_{ik}
&&(\because\ \blkref{def_matrix_sum})\\
&= A_{ik} + (B_{ik} + C_{ik})
&&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の和の結合律})\\
&= A_{ik} + (B + C)_{ik}
&&(\because\ \blkref{def_matrix_sum}\ \text{を右辺から左辺へ})\\
&= \bigl(A + (B + C)\bigr)_{ik}
&&(\because\ \blkref{def_matrix_sum}\ \text{を右辺から左辺へ})
\end{aligned}`),
      paragraph(["であり、行列の等号は成分ごとの等号なので、主張が成り立つ。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。linear_combination_splits_into_two_blocks の帰納法の段で要る。数値検証: sagemath/check/matrix_sum_is_associative/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_linear_combination_splits_into_two_blocks",
    kind: "claim",
    title: { text: "線型結合を前の部分と後ろの部分に分ける" },
    labels: ["linear_combination_splits_into_two_blocks"],
    lean: ["Ising2D.linear_combination_splits_into_two_blocks"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`r, s \in \mathbb{Z}_{\geq 0}`),
        "、",
        math(String.raw`v_1,\dots,v_{r+s} \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`c_1,\dots,c_{r+s} \in \mathbb{C}`),
        " とする。線型結合は ",
        ref("def_linear_combination"),
        "（右辺の第二項は族 ",
        math(String.raw`(v_{r+1},\dots,v_{r+s})`),
        " の係数 ",
        math(String.raw`c_{r+1},\dots,c_{r+s}`),
        " による線型結合）、和は ",
        ref("def_matrix_sum"),
        " による。このとき",
      ]),
      displayMath(String.raw`\sum_{t=1}^{r+s} c_t v_t = \Bigl(\sum_{t=1}^{r} c_t v_t\Bigr) + \Bigl(\sum_{t=1}^{s} c_{r+t} v_{r+t}\Bigr)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`r`),
        " を固定し、",
        math(String.raw`s`),
        " についての帰納法で示す。",
        math(String.raw`s = 0`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{t=1}^{r} c_t v_t
&= \Bigl(\sum_{t=1}^{r} c_t v_t\Bigr) + O
&&\bigl(\because\ \blkref{matrix_plus_zero_matrix}\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\sum_{t=1}^{r} c_t v_t\Bigr) + \Bigl(\sum_{t=1}^{0} c_{r+t} v_{r+t}\Bigr)
&&\bigl(\because\ \blkref{def_linear_combination}\ \text{の}\ p = 0\ \text{の場合を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`s`),
        " で成り立つと仮定し、",
        math(String.raw`v_1,\dots,v_{r+s+1}`),
        "、",
        math(String.raw`c_1,\dots,c_{r+s+1}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{t=1}^{r+s+1} c_t v_t
&= \Bigl(\sum_{t=1}^{r+s} c_t v_t\Bigr) + c_{r+s+1} v_{r+s+1}
&&\bigl(\because\ \blkref{linear_combination_splits_off_last_term}\ (p \to r+s,\ u_t \to v_t)\bigr)\\
&= \Bigl(\Bigl(\sum_{t=1}^{r} c_t v_t\Bigr) + \Bigl(\sum_{t=1}^{s} c_{r+t} v_{r+t}\Bigr)\Bigr) + c_{r+s+1} v_{r+s+1}
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&= \Bigl(\sum_{t=1}^{r} c_t v_t\Bigr) + \Bigl(\Bigl(\sum_{t=1}^{s} c_{r+t} v_{r+t}\Bigr) + c_{r+(s+1)} v_{r+(s+1)}\Bigr)
&&\bigl(\because\ \blkref{matrix_sum_is_associative}\bigr)\\
&= \Bigl(\sum_{t=1}^{r} c_t v_t\Bigr) + \Bigl(\sum_{t=1}^{s+1} c_{r+t} v_{r+t}\Bigr)
&&\bigl(\because\ \blkref{linear_combination_splits_off_last_term}\ (p \to s,\ u_t \to v_{r+t},\ c_t \to c_{r+t})\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。concatenated_bases_of_direct_sum_form_basis で、二つの基底をつないだ族の線型結合を二つの線型結合の和に分けるのに要る。数値検証: sagemath/check/linear_combination_splits_into_two_blocks/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_linear_combination_of_subspace_elements_stays_in_subspace",
    kind: "claim",
    title: { text: "部分空間の元の線型結合は部分空間に属する" },
    labels: ["linear_combination_of_subspace_elements_stays_in_subspace"],
    lean: ["Ising2D.linear_combination_of_subspace_elements_stays_in_subspace"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`U`),
        " を ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の部分空間（",
        ref("def_subspace"),
        "）、",
        math(String.raw`p \in \mathbb{Z}_{\geq 0}`),
        "、",
        math(String.raw`u_1,\dots,u_p \in U`),
        "、",
        math(String.raw`c_1,\dots,c_p \in \mathbb{C}`),
        " とする。このとき ",
        math(String.raw`\sum_{t=1}^{p} c_t u_t \in U`),
        "（",
        ref("def_linear_combination"),
        "）である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`p`),
        " についての帰納法で示す。",
        math(String.raw`p = 0`),
        " のとき、",
        math(String.raw`\sum_{t=1}^{0} c_t u_t = O`),
        "（",
        ref("def_linear_combination"),
        "）であり、",
        ref("def_subspace"),
        " (i) より ",
        math(String.raw`O \in U`),
        " である。",
        math(String.raw`p`),
        " で成り立つと仮定し、",
        math(String.raw`u_1,\dots,u_{p+1} \in U`),
        "、",
        math(String.raw`c_1,\dots,c_{p+1} \in \mathbb{C}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{t=1}^{p+1} c_t u_t
&= \Bigl(\sum_{t=1}^{p} c_t u_t\Bigr) + c_{p+1} u_{p+1}
&&\bigl(\because\ \blkref{linear_combination_splits_off_last_term}\bigr)
\end{aligned}`),
      paragraph([
        "である。帰納法の仮定より ",
        math(String.raw`\sum_{t=1}^{p} c_t u_t \in U`),
        "、",
        ref("def_subspace"),
        " (iii)（",
        math(String.raw`a \to c_{p+1},\ A \to u_{p+1}`),
        "）より ",
        math(String.raw`c_{p+1} u_{p+1} \in U`),
        " なので、",
        ref("def_subspace"),
        " (ii) より右辺は ",
        math(String.raw`U`),
        " に属する。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。concatenated_bases_of_direct_sum_form_basis で、線型結合が直和の各部分空間に属することを言うのに要る。数値検証: sagemath/check/linear_combination_of_subspace_elements_stays_in_subspace/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_linearly_independent_family_has_no_zero_element",
    kind: "claim",
    title: { text: "線型独立な族の元は零行列でない" },
    labels: ["linearly_independent_family_has_no_zero_element"],
    lean: ["Ising2D.linearly_independent_family_has_no_zero_element"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`u_1,\dots,u_p \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とし、族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " は線型独立（",
        ref("def_linearly_independent"),
        "）とする。このとき、すべての ",
        math(String.raw`s \in \{1,\dots,p\}`),
        " について ",
        math(String.raw`u_s \neq O`),
        "（",
        ref("def_zero_matrix"),
        " の零行列）である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`u_s = O`),
        " となる ",
        math(String.raw`s \in \{1,\dots,p\}`),
        " があると仮定して矛盾を導く。",
        math(String.raw`t \in \{1,\dots,p\}`),
        " について ",
        math(String.raw`c_t := \delta_{ts}`),
        "（",
        ref("def_kronecker_delta"),
        "、",
        math(String.raw`n \to p`),
        "）とおく。",
        math(String.raw`t \neq s`),
        " なら",
      ]),
      displayMath(String.raw`\begin{aligned}
c_t u_t
&= 0_{\mathbb{C}}\,u_t
&&\bigl(\because\ \blkref{def_kronecker_delta}\ (n \to p),\ t \neq s\bigr)\\
&= O
&&\bigl(\because\ \blkref{zero_scalar_multiple_is_zero_matrix}\ (A \to u_t)\bigr)
\end{aligned}`),
      paragraph(["であり、"]),
      displayMath(String.raw`\begin{aligned}
c_s u_s
&= c_s\,O
&&(\because\ u_s = O\ \text{の仮定})\\
&= O
&&\bigl(\because\ \blkref{scalar_multiple_of_zero_matrix}\ (a \to c_s)\bigr)
\end{aligned}`),
      paragraph(["である。よって"]),
      displayMath(String.raw`\begin{aligned}
\sum_{t=1}^{p} c_t u_t
&= \sum_{t=1}^{p} (c_t u_t)
&&\bigl(\because\ \blkref{def_linear_combination}\ \text{の}\ p \geq 1\ \text{の場合}\bigr)\\
&= \sum_{t=1}^{p} O
&&\bigl(\because\ \text{上の二つの鎖を各}\ t\ \text{へ同時に適用}\bigr)\\
&= O
&&\bigl(\because\ \blkref{finite_sum_of_zero_matrices}\ (r \to p)\bigr)
\end{aligned}`),
      paragraph([
        "であり、線型独立性の仮定より ",
        math(String.raw`c_s = 0_{\mathbb{C}}`),
        " である。一方 ",
        math(String.raw`c_s = \delta_{ss} = 1_{\mathbb{C}}`),
        "（",
        ref("def_kronecker_delta"),
        "）であり、",
        math(String.raw`1_{\mathbb{C}} = (1,0) \neq (0,0) = 0_{\mathbb{C}}`),
        "（",
        ref("inclusion_rr_to_cc"),
        "。",
        math(String.raw`\mathbb{R}`),
        " で ",
        math(String.raw`1 \neq 0`),
        "）なので矛盾する。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。bases_of_subspace_have_same_number_of_elements（零部分空間の基底は元を持たない族だけ）と one_dimensional_subspace_is_multiples_of_nonzero_element（1 次元の部分空間の基底の元は 0 でない）で要る。数値検証: sagemath/check/linearly_independent_family_has_no_zero_element/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_homogeneous_linear_equations_with_more_unknowns_have_nonzero_solution",
    kind: "claim",
    title: { text: "未知数が式より多い斉次連立一次方程式は、0 でない解を持つ" },
    labels: ["homogeneous_linear_equations_with_more_unknowns_have_nonzero_solution"],
    lean: ["Ising2D.homogeneous_linear_equations_with_more_unknowns_have_nonzero_solution"],
    statement: [
      paragraph([
        math(String.raw`q \in \mathbb{Z}_{\geq 0}`),
        "、",
        math(String.raw`p \in \mathbb{Z}_{\geq 1}`),
        " が ",
        math(String.raw`p > q`),
        " を満たすとし、",
        math(String.raw`i \in \{1,\dots,p\}`),
        "、",
        math(String.raw`j \in \{1,\dots,q\}`),
        " について ",
        math(String.raw`a_{ij} \in \mathbb{C}`),
        " とする。このとき、",
        math(String.raw`c_1,\dots,c_p \in \mathbb{C}`),
        " であって、ある ",
        math(String.raw`i_0 \in \{1,\dots,p\}`),
        " で ",
        math(String.raw`c_{i_0} \neq 0_{\mathbb{C}}`),
        " であり、すべての ",
        math(String.raw`j \in \{1,\dots,q\}`),
        " について",
      ]),
      displayMath(String.raw`\sum_{i=1}^{p} c_i a_{ij} = 0_{\mathbb{C}}`),
      paragraph([
        "を満たすものが存在する（",
        math(String.raw`q = 0`),
        " のとき後者の条件は空である）。有限和は ",
        ref("def_finite_sum_of_complex_numbers"),
        "、",
        math(String.raw`0_{\mathbb{C}}, 1_{\mathbb{C}}`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記による。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`q`),
        " についての帰納法で、すべての ",
        math(String.raw`p > q`),
        " とすべての ",
        math(String.raw`(a_{ij})`),
        " について示す。",
      ]),
      paragraph([
        math(String.raw`q = 0`),
        " のとき。",
        math(String.raw`c_1 := 1_{\mathbb{C}}`),
        "、",
        math(String.raw`c_i := 0_{\mathbb{C}}\ (2 \leq i \leq p)`),
        " とおく。",
        math(String.raw`c_1 = 1_{\mathbb{C}} = (1,0) \neq (0,0) = 0_{\mathbb{C}}`),
        "（",
        ref("inclusion_rr_to_cc"),
        "）であり、方程式の条件は空である。",
      ]),
      paragraph([
        math(String.raw`q`),
        " で成り立つと仮定し、",
        math(String.raw`p > q+1`),
        " と ",
        math(String.raw`a_{ij} \in \mathbb{C}\ (i \in \{1,\dots,p\},\ j \in \{1,\dots,q+1\})`),
        " を取る。",
        math(String.raw`p \geq 2`),
        " なので ",
        math(String.raw`p-1 \in \mathbb{Z}_{\geq 1}`),
        "、また ",
        math(String.raw`p - 1 > q`),
        " である。",
      ]),
      paragraph([
        "場合 1: すべての ",
        math(String.raw`j \in \{1,\dots,q+1\}`),
        " で ",
        math(String.raw`a_{pj} = 0_{\mathbb{C}}`),
        " のとき。",
        math(String.raw`c_i := 0_{\mathbb{C}}\ (1 \leq i \leq p-1)`),
        "、",
        math(String.raw`c_p := 1_{\mathbb{C}}`),
        " とおく。",
        math(String.raw`c_p \neq 0_{\mathbb{C}}`),
        " であり、",
        math(String.raw`j \in \{1,\dots,q+1\}`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{i=1}^{p} c_i a_{ij}
&= \Bigl(\sum_{i=1}^{p-1} c_i a_{ij}\Bigr) + c_p a_{pj}
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ (m \to p-1)\bigr)\\
&= \Bigl(\sum_{i=1}^{p-1} 0_{\mathbb{C}}\,a_{ij}\Bigr) + 1_{\mathbb{C}}\,a_{pj}
&&(\because\ c_i\ \text{の置き方})\\
&= \Bigl(\sum_{i=1}^{p-1} 0_{\mathbb{C}}\Bigr) + 1_{\mathbb{C}}\,a_{pj}
&&\bigl(\because\ \blkref{complex_zero_times_is_zero}\ \text{を各}\ i\ \text{へ同時に適用}\bigr)\\
&= 0_{\mathbb{C}} + 1_{\mathbb{C}}\,a_{pj}
&&\bigl(\because\ \blkref{finite_sum_of_complex_zeros}\ (m \to p-1)\bigr)\\
&= 1_{\mathbb{C}}\,a_{pj}
&&\bigl(\because\ \blkref{complex_zero_plus_is_original}\bigr)\\
&= a_{pj}
&&\bigl(\because\ \blkref{complex_one_is_multiplicative_identity}\bigr)\\
&= 0_{\mathbb{C}}
&&(\because\ \text{場合 1 の仮定})
\end{aligned}`),
      paragraph(["である。"]),
      paragraph([
        "場合 2: ",
        math(String.raw`a_{pj_0} \neq 0_{\mathbb{C}}`),
        " となる ",
        math(String.raw`j_0 \in \{1,\dots,q+1\}`),
        " があるとき。",
        math(String.raw`\alpha := a_{pj_0}^{-1} \in \mathbb{C}`),
        "（",
        ref("complex_numbers_form_a_field"),
        " の乗法の逆元。",
        math(String.raw`\alpha a_{pj_0} = 1_{\mathbb{C}}`),
        "）とし、",
        math(String.raw`j \in \{1,\dots,q+1\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p-1\}`),
        " について",
      ]),
      displayMath(String.raw`\tau_j := -(\alpha a_{pj}) \in \mathbb{C},
\qquad
g_{kj} := a_{kj} + a_{kj_0}\tau_j \in \mathbb{C}`),
      paragraph([
        "とおく。",
        math(String.raw`k \in \{1,\dots,p-1\}`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
g_{kj_0}
&= a_{kj_0} + a_{kj_0}\bigl(-(\alpha a_{pj_0})\bigr)
&&(\because\ g_{kj_0},\ \tau_{j_0}\ \text{の置き方})\\
&= a_{kj_0} + a_{kj_0}(-1_{\mathbb{C}})
&&(\because\ \alpha a_{pj_0} = 1_{\mathbb{C}})\\
&= a_{kj_0} + \bigl(-(a_{kj_0}1_{\mathbb{C}})\bigr)
&&\bigl(\because\ \blkref{complex_times_negation_is_negation_of_product_in_cc}\ (z \to a_{kj_0},\ w \to 1_{\mathbb{C}})\bigr)\\
&= a_{kj_0} + (-a_{kj_0})
&&\bigl(\because\ \blkref{complex_one_is_multiplicative_identity}\bigr)\\
&= 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の加法の逆元}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`q \geq 1`),
        " のときは ",
        math(String.raw`\delta^{q}_{j_0} : \{1,\dots,q\} \to \{1,\dots,q+1\}`),
        "（",
        ref("def_index_skipping_map"),
        "、",
        math(String.raw`m \to q,\ k \to j_0`),
        "）を使い、",
        math(String.raw`b_{kl} := g_{k\,\delta^{q}_{j_0}(l)}\ (k \in \{1,\dots,p-1\},\ l \in \{1,\dots,q\})`),
        " とおく（",
        math(String.raw`q = 0`),
        " のときは ",
        math(String.raw`b`),
        " を置かない）。帰納法の仮定（",
        math(String.raw`p \to p-1,\ a_{ij} \to b_{ij}`),
        "）より、",
        math(String.raw`c'_1,\dots,c'_{p-1} \in \mathbb{C}`),
        " であって、ある ",
        math(String.raw`k_0`),
        " で ",
        math(String.raw`c'_{k_0} \neq 0_{\mathbb{C}}`),
        " であり、すべての ",
        math(String.raw`l \in \{1,\dots,q\}`),
        " で ",
        math(String.raw`\sum_{k=1}^{p-1} c'_k b_{kl} = 0_{\mathbb{C}}`),
        " を満たすものが取れる。",
      ]),
      displayMath(String.raw`S := \sum_{k=1}^{p-1} c'_k a_{kj_0} \in \mathbb{C},
\qquad
c_i := c'_i\ (1 \leq i \leq p-1),
\qquad
c_p := -(S\alpha)`),
      paragraph([
        "とおく。",
        math(String.raw`c_{k_0} = c'_{k_0} \neq 0_{\mathbb{C}}`),
        " である。",
        math(String.raw`j \in \{1,\dots,q+1\}`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{i=1}^{p} c_i a_{ij}
&= \Bigl(\sum_{i=1}^{p-1} c_i a_{ij}\Bigr) + c_p a_{pj}
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ (m \to p-1)\bigr)\\
&= \Bigl(\sum_{k=1}^{p-1} c'_k a_{kj}\Bigr) + \bigl(-(S\alpha)\bigr)a_{pj}
&&(\because\ c_i\ \text{の置き方})\\
&= \Bigl(\sum_{k=1}^{p-1} c'_k a_{kj}\Bigr) + \bigl(-((S\alpha)a_{pj})\bigr)
&&\bigl(\because\ \blkref{negation_times_complex_is_negation_of_product_in_cc}\ (z \to S\alpha,\ w \to a_{pj})\bigr)\\
&= \Bigl(\sum_{k=1}^{p-1} c'_k a_{kj}\Bigr) + \bigl(-(S(\alpha a_{pj}))\bigr)
&&\bigl(\because\ \blkref{complex_multiplication_is_associative}\bigr)\\
&= \Bigl(\sum_{k=1}^{p-1} c'_k a_{kj}\Bigr) + S\bigl(-(\alpha a_{pj})\bigr)
&&\bigl(\because\ \blkref{complex_times_negation_is_negation_of_product_in_cc}\ (z \to S,\ w \to \alpha a_{pj})\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\sum_{k=1}^{p-1} c'_k a_{kj}\Bigr) + S\tau_j
&&(\because\ \tau_j\ \text{の置き方})\\
&= \Bigl(\sum_{k=1}^{p-1} c'_k a_{kj}\Bigr) + \sum_{k=1}^{p-1} \bigl((c'_k a_{kj_0})\tau_j\bigr)
&&\bigl(\because\ S\ \text{の置き方と}\ \blkref{finite_sum_of_complex_numbers_times_complex_number}\ (m \to p-1,\ y_k \to c'_k a_{kj_0},\ w \to \tau_j)\ \text{を右辺から左辺へ}\bigr)\\
&= \sum_{k=1}^{p-1} \bigl(c'_k a_{kj} + (c'_k a_{kj_0})\tau_j\bigr)
&&\bigl(\because\ \blkref{finite_sum_of_complex_sums}\ (n \to p-1)\ \text{を右辺から左辺へ}\bigr)\\
&= \sum_{k=1}^{p-1} \bigl(c'_k a_{kj} + c'_k (a_{kj_0}\tau_j)\bigr)
&&\bigl(\because\ \blkref{complex_multiplication_is_associative}\ \text{を各}\ k\ \text{へ同時に適用}\bigr)\\
&= \sum_{k=1}^{p-1} c'_k \bigl(a_{kj} + a_{kj_0}\tau_j\bigr)
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の分配律を右辺から左辺へ、各}\ k\ \text{へ同時に適用}\bigr)\\
&= \sum_{k=1}^{p-1} c'_k g_{kj}
&&(\because\ g_{kj}\ \text{の置き方})
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`j = j_0`),
        " なら",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{k=1}^{p-1} c'_k g_{kj_0}
&= \sum_{k=1}^{p-1} c'_k\,0_{\mathbb{C}}
&&\bigl(\because\ \text{上の}\ g_{kj_0} = 0_{\mathbb{C}}\ \text{を各}\ k\ \text{へ同時に適用}\bigr)\\
&= \sum_{k=1}^{p-1} 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{complex_times_zero_is_zero}\ \text{を各}\ k\ \text{へ同時に適用}\bigr)\\
&= 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{finite_sum_of_complex_zeros}\ (m \to p-1)\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`j \neq j_0`),
        " なら、",
        math(String.raw`\{1,\dots,q+1\}`),
        " に ",
        math(String.raw`j_0`),
        " 以外の元があるので ",
        math(String.raw`q \geq 1`),
        " であり、",
        ref("index_skipping_map_reaches_every_other_index"),
        "（",
        math(String.raw`m \to q,\ k \to j_0,\ i \to j`),
        "）より ",
        math(String.raw`\delta^{q}_{j_0}(l) = j`),
        " を満たす ",
        math(String.raw`l \in \{1,\dots,q\}`),
        " が取れて",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{k=1}^{p-1} c'_k g_{kj}
&= \sum_{k=1}^{p-1} c'_k g_{k\,\delta^{q}_{j_0}(l)}
&&\bigl(\because\ \delta^{q}_{j_0}(l) = j\bigr)\\
&= \sum_{k=1}^{p-1} c'_k b_{kl}
&&(\because\ b_{kl}\ \text{の置き方})\\
&= 0_{\mathbb{C}}
&&(\because\ c'\ \text{の取り方})
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。基底の元の個数が基底の取り方によらないこと（bases_of_subspace_have_same_number_of_elements）を示すための、交換の議論の中身である。" +
          "消去する未知数を最後の c_p に固定し、c_p の係数が 0 でない式 j_0 を使って消去するので、和の添字を並べ替える議論が要らない（式の番号 j は和の添字ではないので、j_0 を飛ばす写像 δ^q_{j_0} は値を選び直すだけに使う）。" +
          "数値検証: sagemath/check/homogeneous_linear_equations_with_more_unknowns_have_nonzero_solution/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_linearly_independent_family_is_no_longer_than_spanning_family",
    kind: "claim",
    title: { text: "線型独立な族の元の個数は、それらを線型結合で表す族の元の個数以下" },
    labels: ["linearly_independent_family_is_no_longer_than_spanning_family"],
    lean: ["Ising2D.linearly_independent_family_is_no_longer_than_spanning_family"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`p \in \mathbb{Z}_{\geq 0}`),
        "、",
        math(String.raw`q \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`u_1,\dots,u_p, w_1,\dots,w_q \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とする。各 ",
        math(String.raw`u_i`),
        " が族 ",
        math(String.raw`(w_1,\dots,w_q)`),
        " の線型結合（",
        ref("def_linear_combination"),
        "）であり、族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " が線型独立（",
        ref("def_linearly_independent"),
        "）ならば、",
        math(String.raw`p \leq q`),
        " である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`p = 0`),
        " なら ",
        math(String.raw`p \leq q`),
        " である。",
        math(String.raw`p \geq 1`),
        " かつ ",
        math(String.raw`p > q`),
        " と仮定して矛盾を導く。各 ",
        math(String.raw`i \in \{1,\dots,p\}`),
        " について ",
        math(String.raw`u_i = \sum_{j=1}^{q} a_{ij} w_j`),
        " を満たす ",
        math(String.raw`a_{i1},\dots,a_{iq} \in \mathbb{C}`),
        " を取る。",
        math(String.raw`q \geq 1`),
        " なので ",
        ref("def_linear_combination"),
        " より ",
        math(String.raw`u_i = \sum_{j=1}^{q} (a_{ij} w_j)`),
        "（",
        ref("def_finite_sum_of_matrices"),
        " の有限和）である。",
        ref("homogeneous_linear_equations_with_more_unknowns_have_nonzero_solution"),
        " より、",
        math(String.raw`c_1,\dots,c_p \in \mathbb{C}`),
        " であって、ある ",
        math(String.raw`i_0`),
        " で ",
        math(String.raw`c_{i_0} \neq 0_{\mathbb{C}}`),
        " であり、すべての ",
        math(String.raw`j \in \{1,\dots,q\}`),
        " で ",
        math(String.raw`\sum_{i=1}^{p} c_i a_{ij} = 0_{\mathbb{C}}`),
        " を満たすものが取れる。",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{i=1}^{p} c_i u_i
&= \sum_{i=1}^{p} (c_i u_i)
&&\bigl(\because\ \blkref{def_linear_combination}\ \text{の}\ p \geq 1\ \text{の場合}\bigr)\\
&= \sum_{i=1}^{p} \Bigl(c_i \sum_{j=1}^{q} (a_{ij} w_j)\Bigr)
&&(\because\ u_i\ \text{の表示を各}\ i\ \text{へ同時に適用})\\
&= \sum_{i=1}^{p} \sum_{j=1}^{q} \bigl(c_i (a_{ij} w_j)\bigr)
&&\bigl(\because\ \blkref{finite_sum_of_scalar_multiples}\ (r \to q,\ c \to c_i,\ X_j \to a_{ij} w_j)\ \text{を右辺から左辺へ、各}\ i\ \text{へ同時に適用}\bigr)\\
&= \sum_{i=1}^{p} \sum_{j=1}^{q} \bigl((c_i a_{ij}) w_j\bigr)
&&\bigl(\because\ \blkref{scalar_multiple_is_associative}\ (a \to c_i,\ b \to a_{ij},\ A \to w_j)\ \text{を各項へ同時に適用}\bigr)\\
&= \sum_{j=1}^{q} \sum_{i=1}^{p} \bigl((c_i a_{ij}) w_j\bigr)
&&\bigl(\because\ \blkref{finite_double_sum_of_matrices_interchange}\ (r \to p,\ s \to q)\bigr)\\
&= \sum_{j=1}^{q} \Bigl(\Bigl(\sum_{i=1}^{p} c_i a_{ij}\Bigr) w_j\Bigr)
&&\bigl(\because\ \blkref{finite_sum_of_scalar_multiples_of_one_matrix}\ (r \to p,\ c_i \to c_i a_{ij},\ A \to w_j)\ \text{を各}\ j\ \text{へ同時に適用}\bigr)\\
&= \sum_{j=1}^{q} (0_{\mathbb{C}}\,w_j)
&&(\because\ c\ \text{の取り方を各}\ j\ \text{へ同時に適用})\\
&= \sum_{j=1}^{q} O
&&\bigl(\because\ \blkref{zero_scalar_multiple_is_zero_matrix}\ \text{を各}\ j\ \text{へ同時に適用}\bigr)\\
&= O
&&\bigl(\because\ \blkref{finite_sum_of_zero_matrices}\ (r \to q)\bigr)
\end{aligned}`),
      paragraph([
        "である。族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " は線型独立なので ",
        math(String.raw`c_{i_0} = 0_{\mathbb{C}}`),
        " となり、",
        math(String.raw`c_{i_0} \neq 0_{\mathbb{C}}`),
        " に矛盾する。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。基底の存在（subspace_has_basis）と、基底の元の個数が取り方によらないこと（bases_of_subspace_have_same_number_of_elements）の両方の根拠である。" +
          "q ≥ 1 に限ったのは、q = 0 の場合（元を持たない族の線型結合は O）を使う箇所が bases_of_subspace_have_same_number_of_elements の一か所だけで、そこでは linearly_independent_family_has_no_zero_element で直接済むからである。" +
          "数値検証: sagemath/check/linearly_independent_family_is_no_longer_than_spanning_family/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_extending_independent_family_by_element_outside_span",
    kind: "claim",
    title: { text: "線型独立な族に、その線型結合でない元を足しても線型独立" },
    labels: ["extending_independent_family_by_element_outside_span"],
    lean: ["Ising2D.extending_independent_family_by_element_outside_span"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`p \in \mathbb{Z}_{\geq 0}`),
        "、",
        math(String.raw`u_1,\dots,u_p, x \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とし、族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " は線型独立（",
        ref("def_linearly_independent"),
        "）、",
        math(String.raw`x`),
        " は族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " の線型結合（",
        ref("def_linear_combination"),
        "）でないとする。",
        math(String.raw`u_{p+1} := x`),
        " とおくと、族 ",
        math(String.raw`(u_1,\dots,u_{p+1})`),
        " は線型独立である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`c_1,\dots,c_{p+1} \in \mathbb{C}`),
        " が ",
        math(String.raw`\sum_{t=1}^{p+1} c_t u_t = O`),
        " を満たすとする。",
        ref("linear_combination_splits_off_last_term"),
        " より ",
        math(String.raw`\bigl(\sum_{t=1}^{p} c_t u_t\bigr) + c_{p+1}x = O`),
        " であり、",
        math(String.raw`L := \sum_{t=1}^{p} c_t u_t`),
        " とおくと、",
        ref("matrix_sum_is_commutative"),
        " より ",
        math(String.raw`c_{p+1}x + L = O`),
        "、",
        ref("matrix_equals_negation_if_sum_is_zero"),
        "（",
        math(String.raw`X \to c_{p+1}x,\ Y \to L`),
        "）より ",
        math(String.raw`c_{p+1}x = -L`),
        " である。",
      ]),
      paragraph([
        "Step 1: ",
        math(String.raw`c_{p+1} = 0_{\mathbb{C}}`),
        "。",
        math(String.raw`c_{p+1} \neq 0_{\mathbb{C}}`),
        " と仮定し、",
        math(String.raw`\beta := c_{p+1}^{-1}`),
        "（",
        ref("complex_numbers_form_a_field"),
        " の乗法の逆元。",
        math(String.raw`\beta c_{p+1} = 1_{\mathbb{C}}`),
        "）、",
        math(String.raw`\gamma := -\beta`),
        " とおく。",
      ]),
      displayMath(String.raw`\begin{aligned}
x
&= 1_{\mathbb{C}}\,x
&&\bigl(\because\ \blkref{scalar_multiple_by_one}\ \text{を右辺から左辺へ}\bigr)\\
&= (\beta c_{p+1})\,x
&&(\because\ \beta c_{p+1} = 1_{\mathbb{C}})\\
&= \beta\,(c_{p+1}x)
&&\bigl(\because\ \blkref{scalar_multiple_is_associative}\ \text{を右辺から左辺へ}\bigr)\\
&= \beta\,(-L)
&&(\because\ c_{p+1}x = -L)\\
&= \beta\bigl((-1_{\mathbb{C}})L\bigr)
&&\bigl(\because\ \blkref{negation_is_scalar_multiple_by_minus_one}\ (A \to L)\bigr)\\
&= \bigl(\beta(-1_{\mathbb{C}})\bigr)L
&&\bigl(\because\ \blkref{scalar_multiple_is_associative}\bigr)\\
&= \bigl(-(\beta 1_{\mathbb{C}})\bigr)L
&&\bigl(\because\ \blkref{complex_times_negation_is_negation_of_product_in_cc}\ (z \to \beta,\ w \to 1_{\mathbb{C}})\bigr)\\
&= \gamma L
&&\bigl(\because\ \blkref{complex_one_is_multiplicative_identity}\ \text{と}\ \gamma\ \text{の置き方}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`p = 0`),
        " なら ",
        math(String.raw`L = O`),
        "（",
        ref("def_linear_combination"),
        "）なので ",
        math(String.raw`x = \gamma O = O`),
        "（",
        ref("scalar_multiple_of_zero_matrix"),
        "）",
        math(String.raw`= \sum_{t=1}^{0} c_t u_t`),
        " となり、",
        math(String.raw`x`),
        " は元を持たない族の線型結合である。",
        math(String.raw`p \geq 1`),
        " なら",
      ]),
      displayMath(String.raw`\begin{aligned}
\gamma L
&= \gamma \sum_{t=1}^{p} (c_t u_t)
&&\bigl(\because\ L\ \text{の置き方と}\ \blkref{def_linear_combination}\ \text{の}\ p \geq 1\ \text{の場合}\bigr)\\
&= \sum_{t=1}^{p} \bigl(\gamma (c_t u_t)\bigr)
&&\bigl(\because\ \blkref{finite_sum_of_scalar_multiples}\ (r \to p,\ c \to \gamma,\ X_t \to c_t u_t)\ \text{を右辺から左辺へ}\bigr)\\
&= \sum_{t=1}^{p} \bigl((\gamma c_t) u_t\bigr)
&&\bigl(\because\ \blkref{scalar_multiple_is_associative}\ \text{を各}\ t\ \text{へ同時に適用}\bigr)\\
&= \sum_{t=1}^{p} (\gamma c_t) u_t
&&\bigl(\because\ \blkref{def_linear_combination}\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "なので、",
        math(String.raw`x`),
        " は族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " の係数 ",
        math(String.raw`\gamma c_1,\dots,\gamma c_p`),
        " による線型結合である。どちらの場合も仮定に矛盾する。",
      ]),
      paragraph([
        "Step 2: ",
        math(String.raw`t \leq p`),
        " の係数。Step 1 より",
      ]),
      displayMath(String.raw`\begin{aligned}
L
&= L + O
&&\bigl(\because\ \blkref{matrix_plus_zero_matrix}\ \text{を右辺から左辺へ}\bigr)\\
&= L + 0_{\mathbb{C}}\,x
&&\bigl(\because\ \blkref{zero_scalar_multiple_is_zero_matrix}\ (A \to x)\ \text{を右辺から左辺へ}\bigr)\\
&= L + c_{p+1}x
&&(\because\ \text{Step 1})\\
&= O
&&(\because\ \text{冒頭の}\ L + c_{p+1}x = O)
\end{aligned}`),
      paragraph([
        "であり、族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " の線型独立性より ",
        math(String.raw`c_1 = \dots = c_p = 0_{\mathbb{C}}`),
        " である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。subspace_has_basis（極大な線型独立な族は張る）と linearly_independent_family_of_n_vectors_is_basis で要る。数値検証: sagemath/check/extending_independent_family_by_element_outside_span/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_matrix_units_form_basis",
    kind: "claim",
    title: { text: "行列単位を並べた族は行列全体の基底" },
    labels: ["matrix_units_form_basis"],
    lean: ["Ising2D.matrix_units_form_basis", "Ising2D.matUnit_linComb_apply"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`j \in \{1,\dots,n\}`),
        " について行列単位 ",
        math(String.raw`E^{(m,n)}_{ij} \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " を",
      ]),
      displayMath(String.raw`\bigl(E^{(m,n)}_{ij}\bigr)_{kl} := \delta_{ik}\,\delta_{jl}
\qquad (k \in \{1,\dots,m\},\ l \in \{1,\dots,n\})`),
      paragraph([
        "で定める（",
        math(String.raw`\delta_{ik}`),
        " は ",
        ref("def_kronecker_delta"),
        " の ",
        math(String.raw`n \to m`),
        "、",
        math(String.raw`\delta_{jl}`),
        " は ",
        math(String.raw`n \to n`),
        " の場合）。",
        math(String.raw`N := mn`),
        " とし、",
        math(String.raw`\pi : \{1,\dots,N\} \to \{1,\dots,m\}\times\{1,\dots,n\}`),
        " を全単射（",
        math(String.raw`\{1,\dots,m\}\times\{1,\dots,n\}`),
        " の元の個数は ",
        math(String.raw`mn`),
        " なので存在する）として、",
        math(String.raw`\pi(t) = (\pi_1(t), \pi_2(t))`),
        "、",
        math(String.raw`F_t := E^{(m,n)}_{\pi_1(t)\pi_2(t)}`),
        " と書く。このとき族 ",
        math(String.raw`(F_1,\dots,F_N)`),
        " は ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("def_subspace"),
        " の部分空間としての ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " 自身）の基底（",
        ref("def_basis"),
        "）である。",
        math(String.raw`n = 1`),
        "、",
        math(String.raw`\pi(t) := (t, 1)`),
        " とした ",
        math(String.raw`e_t := E^{(m,1)}_{t1} \in \mathbb{C}^m`),
        " を ",
        math(String.raw`\mathbb{C}^m`),
        " の標準基底と呼ぶ。",
      ]),
    ],
    proof: [
      paragraph([
        "Step 1（線型結合の成分）。",
        math(String.raw`b_1,\dots,b_N \in \mathbb{C}`),
        "、",
        math(String.raw`k \in \{1,\dots,m\}`),
        "、",
        math(String.raw`l \in \{1,\dots,n\}`),
        " とし、",
        math(String.raw`t_0 := \pi^{-1}(k,l)`),
        " とおく。",
        math(String.raw`t \neq t_0`),
        " なら ",
        math(String.raw`\pi`),
        " が単射なので ",
        math(String.raw`(\pi_1(t),\pi_2(t)) \neq (k,l)`),
        " であり、",
        math(String.raw`\pi_1(t) \neq k`),
        " なら ",
        math(String.raw`\delta_{\pi_1(t)k} = 0_{\mathbb{C}}`),
        "、",
        math(String.raw`\pi_2(t) \neq l`),
        " なら ",
        math(String.raw`\delta_{\pi_2(t)l} = 0_{\mathbb{C}}`),
        "（",
        ref("def_kronecker_delta"),
        "）なので、",
        ref("complex_times_zero_is_zero"),
        " または ",
        ref("complex_zero_times_is_zero"),
        " より ",
        math(String.raw`\delta_{\pi_1(t)k}\delta_{\pi_2(t)l} = 0_{\mathbb{C}}`),
        " である。よって ",
        math(String.raw`t \neq t_0`),
        " では",
      ]),
      displayMath(String.raw`\begin{aligned}
b_t (F_t)_{kl}
&= b_t \bigl(\delta_{\pi_1(t)k}\,\delta_{\pi_2(t)l}\bigr)
&&\bigl(\because\ F_t\ \text{と}\ E^{(m,n)}_{ij}\ \text{の定め方}\bigr)\\
&= b_t\,0_{\mathbb{C}}
&&(\because\ \text{上の}\ \delta_{\pi_1(t)k}\delta_{\pi_2(t)l} = 0_{\mathbb{C}})\\
&= 0_{\mathbb{C}}
&&(\because\ \blkref{complex_times_zero_is_zero})
\end{aligned}`),
      paragraph(["であり、"]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{t=1}^{N} b_t F_t\Bigr)_{kl}
&= \Bigl(\sum_{t=1}^{N} (b_t F_t)\Bigr)_{kl}
&&\bigl(\because\ \blkref{def_linear_combination}\ \text{の}\ p \geq 1\ \text{の場合}\ (p \to N)\bigr)\\
&= \sum_{t=1}^{N} (b_t F_t)_{kl}
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\ (r \to N,\ X_t \to b_t F_t)\bigr)\\
&= \sum_{t=1}^{N} b_t (F_t)_{kl}
&&\bigl(\because\ \blkref{def_matrix_scalar_multiple}\ \text{を各}\ t\ \text{へ同時に適用}\bigr)\\
&= b_{t_0} (F_{t_0})_{kl}
&&\bigl(\because\ \blkref{finite_sum_with_single_nonzero_term}\ (m \to N,\ z_t \to b_t (F_t)_{kl},\ n \to t_0)\text{。前提は上の}\ t \neq t_0\ \text{の鎖}\bigr)\\
&= b_{t_0} \bigl(\delta_{kk}\,\delta_{ll}\bigr)
&&\bigl(\because\ \pi(t_0) = (k,l)\ \text{と}\ E^{(m,n)}_{kl}\ \text{の定め方}\bigr)\\
&= b_{t_0} (1_{\mathbb{C}} 1_{\mathbb{C}})
&&\bigl(\because\ \blkref{def_kronecker_delta}\bigr)\\
&= b_{t_0}
&&\bigl(\because\ \blkref{complex_one_is_multiplicative_identity}\ \text{を二回}\bigr)
\end{aligned}`),
      paragraph(["である。この式を (C) と呼ぶ。"]),
      paragraph([
        "Step 2（張る）。",
        math(String.raw`F_t \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " である。",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " を取り、",
        math(String.raw`b_t := A_{\pi_1(t)\pi_2(t)}\ (t \in \{1,\dots,N\})`),
        " とおく。",
        math(String.raw`k, l`),
        " について (C) より ",
        math(String.raw`\bigl(\sum_{t=1}^{N} b_t F_t\bigr)_{kl} = b_{\pi^{-1}(k,l)} = A_{kl}`),
        " であり、行列の等号は成分ごとの等号なので ",
        math(String.raw`A = \sum_{t=1}^{N} b_t F_t`),
        " である。よって族 ",
        math(String.raw`(F_1,\dots,F_N)`),
        " は ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " を張る（",
        ref("def_spanning_family"),
        "）。",
      ]),
      paragraph([
        "Step 3（線型独立）。",
        math(String.raw`c_1,\dots,c_N \in \mathbb{C}`),
        " が ",
        math(String.raw`\sum_{t=1}^{N} c_t F_t = O`),
        " を満たすとし、",
        math(String.raw`t_0 \in \{1,\dots,N\}`),
        " を取って ",
        math(String.raw`(k,l) := \pi(t_0)`),
        " とおく。",
      ]),
      displayMath(String.raw`\begin{aligned}
c_{t_0}
&= \Bigl(\sum_{t=1}^{N} c_t F_t\Bigr)_{kl}
&&\bigl(\because\ \text{(C)}\ (b_t \to c_t)\ \text{を右辺から左辺へ}\bigr)\\
&= O_{kl}
&&(\because\ \text{仮定})\\
&= 0_{\mathbb{C}}
&&(\because\ \blkref{def_zero_matrix})
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`t_0`),
        " は任意なので族 ",
        math(String.raw`(F_1,\dots,F_N)`),
        " は線型独立（",
        ref("def_linearly_independent"),
        "）であり、Step 2 と合わせて基底である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。行列全体（と数ベクトル全体 ℂ^m）が元の個数 mn（と m）の基底を持つことを示す。subspace_has_basis の元の個数の上界、dimension_of_matrix_space、linearly_independent_family_of_n_vectors_is_basis、centralizer_is_scalar の Mat(2,ℂ) の基底が使う。" +
          "行列単位の添字の組 (i,j) を 1, …, mn へ並べる全単射 π を任意に取り、どの π でも基底であることを示した。数値検証: sagemath/check/matrix_units_form_basis/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_subspace_has_basis",
    kind: "claim",
    title: { text: "部分空間は基底を持つ" },
    labels: ["subspace_has_basis"],
    lean: ["Ising2D.subspace_has_basis"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`U`),
        " を ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の部分空間（",
        ref("def_subspace"),
        "）とする。このとき ",
        math(String.raw`U`),
        " の基底（",
        ref("def_basis"),
        "）",
        math(String.raw`(u_1,\dots,u_p)`),
        " であって ",
        math(String.raw`p \leq mn`),
        " のものが存在する。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`N := mn`),
        " とし、",
        ref("matrix_units_form_basis"),
        " の全単射 ",
        math(String.raw`\pi`),
        " を一つ取り、その族 ",
        math(String.raw`(F_1,\dots,F_N)`),
        " を使う。",
        math(String.raw`\mathcal{S} \subseteq \mathbb{Z}_{\geq 0}`),
        " を、",
        math(String.raw`u_1,\dots,u_p \in U`),
        " であって族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " が線型独立（",
        ref("def_linearly_independent"),
        "）なものが存在する ",
        math(String.raw`p \in \mathbb{Z}_{\geq 0}`),
        " の全体とする。",
      ]),
      paragraph([
        "Step 1: ",
        math(String.raw`0 \in \mathcal{S}`),
        "。元を持たない族は線型独立である（",
        ref("def_linearly_independent"),
        "）。",
      ]),
      paragraph([
        "Step 2: ",
        math(String.raw`p \in \mathcal{S}`),
        " ならば ",
        math(String.raw`p \leq N`),
        "。",
        math(String.raw`u_1,\dots,u_p \in U`),
        " を線型独立な族とする。各 ",
        math(String.raw`u_t \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " は、",
        ref("matrix_units_form_basis"),
        " より族 ",
        math(String.raw`(F_1,\dots,F_N)`),
        " が ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " を張るので、その線型結合である。",
        math(String.raw`N \geq 1`),
        " なので ",
        ref("linearly_independent_family_is_no_longer_than_spanning_family"),
        "（",
        math(String.raw`q \to N,\ w_j \to F_j`),
        "）より ",
        math(String.raw`p \leq N`),
        " である。",
      ]),
      paragraph([
        "Step 3: 結論。Step 1・2 より ",
        math(String.raw`\mathcal{S}`),
        " は ",
        math(String.raw`\{0,1,\dots,N\}`),
        " の空でない部分集合なので最大元 ",
        math(String.raw`p_0`),
        " を持ち、",
        math(String.raw`u_1,\dots,u_{p_0} \in U`),
        " であって族 ",
        math(String.raw`(u_1,\dots,u_{p_0})`),
        " が線型独立なものが取れる。この族が ",
        math(String.raw`U`),
        " を張る（",
        ref("def_spanning_family"),
        "）ことを示す。",
        math(String.raw`x \in U`),
        " が族 ",
        math(String.raw`(u_1,\dots,u_{p_0})`),
        " の線型結合でないとすると、",
        ref("extending_independent_family_by_element_outside_span"),
        "（",
        math(String.raw`p \to p_0`),
        "）より ",
        math(String.raw`(u_1,\dots,u_{p_0},x)`),
        " は線型独立で、その元はすべて ",
        math(String.raw`U`),
        " に属するので ",
        math(String.raw`p_0 + 1 \in \mathcal{S}`),
        " となり、",
        math(String.raw`p_0`),
        " が最大であることに矛盾する。よって ",
        math(String.raw`U`),
        " のすべての元は族 ",
        math(String.raw`(u_1,\dots,u_{p_0})`),
        " の線型結合であり、この族は ",
        math(String.raw`U`),
        " の基底で、",
        math(String.raw`p_0 \leq N = mn`),
        " である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。次元（def_dimension）が意味を持つための一つ目の主張（基底の存在）である。trace_of_idempotent の Step 2 が im Q と ker Q の基底を取るところ、def_simple_eigenvalue の dim_ℂ E_λ(A) などが使う。" +
          "線型独立な族の元の個数が mn 以下であることから、元の個数が最大の線型独立な族を取り、それが張ることを示した（有限集合の最大元しか使わない）。数値検証: sagemath/check/subspace_has_basis/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_bases_of_subspace_have_same_number_of_elements",
    kind: "claim",
    title: { text: "同じ部分空間の二つの基底は元の個数が等しい" },
    labels: ["bases_of_subspace_have_same_number_of_elements"],
    lean: ["Ising2D.bases_of_subspace_have_same_number_of_elements", "Ising2D.linearly_independent_family_is_no_longer_than_spanning_family_of_zero"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`U`),
        " を ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の部分空間（",
        ref("def_subspace"),
        "）とし、",
        math(String.raw`(u_1,\dots,u_p)`),
        " と ",
        math(String.raw`(w_1,\dots,w_q)`),
        "（",
        math(String.raw`p, q \in \mathbb{Z}_{\geq 0}`),
        "）をどちらも ",
        math(String.raw`U`),
        " の基底（",
        ref("def_basis"),
        "）とする。このとき ",
        math(String.raw`p = q`),
        " である。",
      ]),
    ],
    proof: [
      paragraph([
        "Step 1: ",
        math(String.raw`q = 0`),
        " ならば ",
        math(String.raw`p = 0`),
        "。",
        math(String.raw`q = 0`),
        " かつ ",
        math(String.raw`p \geq 1`),
        " と仮定する。",
        math(String.raw`u_1 \in U`),
        " であり、元を持たない族 ",
        math(String.raw`(w_1,\dots,w_q)`),
        " は ",
        math(String.raw`U`),
        " を張るので、",
        math(String.raw`u_1 = \sum_{t=1}^{0} c_t w_t = O`),
        "（",
        ref("def_spanning_family"),
        "・",
        ref("def_linear_combination"),
        "）である。一方、族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " は線型独立なので ",
        ref("linearly_independent_family_has_no_zero_element"),
        " より ",
        math(String.raw`u_1 \neq O`),
        " であり、矛盾する。",
        math(String.raw`(u_t)`),
        " と ",
        math(String.raw`(w_t)`),
        " の役を入れ替えて、",
        math(String.raw`p = 0`),
        " ならば ",
        math(String.raw`q = 0`),
        " でもある。",
      ]),
      paragraph([
        "Step 2: ",
        math(String.raw`p, q \geq 1`),
        " のとき。各 ",
        math(String.raw`u_s \in U`),
        " は、族 ",
        math(String.raw`(w_1,\dots,w_q)`),
        " が ",
        math(String.raw`U`),
        " を張る（",
        ref("def_basis"),
        "・",
        ref("def_spanning_family"),
        "）のでその線型結合であり、族 ",
        math(String.raw`(u_1,\dots,u_p)`),
        " は線型独立なので、",
        ref("linearly_independent_family_is_no_longer_than_spanning_family"),
        " より ",
        math(String.raw`p \leq q`),
        " である。役を入れ替えて ",
        math(String.raw`q \leq p`),
        " でもあるので ",
        math(String.raw`p = q`),
        " である。",
      ]),
      paragraph([
        "Step 1・2 で ",
        math(String.raw`p, q`),
        " のすべての場合が尽くされている。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。次元（def_dimension）が意味を持つための二つ目の主張（基底の元の個数が基底の取り方によらないこと）である。交換の議論の中身は homogeneous_linear_equations_with_more_unknowns_have_nonzero_solution と linearly_independent_family_is_no_longer_than_spanning_family に置いた。数値検証: sagemath/check/bases_of_subspace_have_same_number_of_elements/。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_dimension",
    kind: "definition",
    title: { text: "次元" },
    labels: ["def_dimension"],
    lean: ["Ising2D.matDim", "Ising2D.matDim_eq_of_isBasis"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`U`),
        " を ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の部分空間（",
        ref("def_subspace"),
        "）とする。",
        ref("subspace_has_basis"),
        " より ",
        math(String.raw`U`),
        " の基底（",
        ref("def_basis"),
        "）",
        math(String.raw`(u_1,\dots,u_p)`),
        " が存在し、",
        ref("bases_of_subspace_have_same_number_of_elements"),
        " よりその元の個数 ",
        math(String.raw`p`),
        " は基底の取り方によらない。この ",
        math(String.raw`p \in \mathbb{Z}_{\geq 0}`),
        " を ",
        math(String.raw`U`),
        " の次元と呼び、",
        math(String.raw`\dim_{\mathbb{C}} U`),
        " と書く。",
        math(String.raw`\dim_{\mathbb{C}} U = d`),
        " のとき、",
        math(String.raw`U`),
        " を ",
        math(String.raw`d`),
        " 次元の部分空間とも呼ぶ。",
      ]),
      paragraph([
        math(String.raw`U`),
        " が ",
        ref("def_basis_indexed_by_finite_set"),
        " の意味の基底 ",
        math(String.raw`(u_a)_{a \in \mathcal{A}}`),
        " を持つときは、その定義の全単射 ",
        math(String.raw`\pi`),
        " で並べた族が元の個数 ",
        math(String.raw`\#\mathcal{A}`),
        " の基底なので、",
        math(String.raw`\dim_{\mathbb{C}} U = \#\mathcal{A}`),
        " である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。dim_ℂ は tensor_basis・trace_of_idempotent・check_joint_eigenspace_decomposition・def_simple_eigenvalue などで定義されずに使われていた。" +
          "well-defined であるための二つの主張（subspace_has_basis、bases_of_subspace_have_same_number_of_elements）を定義の前に置き、定義の中で引いた。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_dimension_of_matrix_space",
    kind: "claim",
    title: { text: "行列全体と数ベクトル全体の次元" },
    labels: ["dimension_of_matrix_space"],
    lean: ["Ising2D.dimension_of_matrix_space"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        " について ",
        math(String.raw`\dim_{\mathbb{C}} \mathrm{Mat}(m,n,\mathbb{C}) = mn`),
        "（",
        ref("def_dimension"),
        "。",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " は ",
        ref("def_subspace"),
        " の部分空間としての自分自身）である。とくに ",
        math(String.raw`n = 1`),
        " として ",
        math(String.raw`\dim_{\mathbb{C}} \mathbb{C}^m = m`),
        "、",
        math(String.raw`m = n`),
        " として ",
        math(String.raw`\dim_{\mathbb{C}} \mathrm{Mat}(n,\mathbb{C}) = n^2`),
        " である。",
      ]),
    ],
    proof: [
      paragraph([
        ref("matrix_units_form_basis"),
        " より、",
        math(String.raw`\{1,\dots,m\}\times\{1,\dots,n\}`),
        " への全単射 ",
        math(String.raw`\pi`),
        " を一つ取ると、族 ",
        math(String.raw`(F_1,\dots,F_{mn})`),
        " は元の個数 ",
        math(String.raw`mn`),
        " の ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の基底である。",
        ref("def_dimension"),
        " より ",
        math(String.raw`\dim_{\mathbb{C}} \mathrm{Mat}(m,n,\mathbb{C}) = mn`),
        " である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。tensor_basis の dim_ℂ Mat(2^M,ℂ) = 4^M・dim_ℂ ℂ^{2^M} = 2^M、trace_of_idempotent の基底の元の個数 n、matrix_exp_conjugation の「次元 n^2」が使う。数値検証: sagemath/check/dimension_of_matrix_space/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_image_of_matrix_is_subspace",
    kind: "claim",
    title: { text: "行列の像は部分空間" },
    labels: ["image_of_matrix_is_subspace"],
    lean: ["Ising2D.image_of_matrix_is_subspace"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`Q \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とし、",
        math(String.raw`\mathrm{im}\,Q := \{Qx \mid x \in \mathbb{C}^n\} \subseteq \mathbb{C}^m`),
        "（",
        math(String.raw`Qx`),
        " は ",
        ref("mat_mult"),
        " の行列と数ベクトルの積）とおく。このとき ",
        math(String.raw`\mathrm{im}\,Q`),
        " は ",
        math(String.raw`\mathbb{C}^m`),
        " の部分空間（",
        ref("def_subspace"),
        "）である。",
      ]),
    ],
    proof: [
      paragraph([
        "(i) ",
        math(String.raw`O_{m,1} = Q\,O_{n,1}`),
        "（",
        ref("zero_matrix_is_right_zero_of_mat_mult"),
        "、",
        math(String.raw`p \to 1`),
        "）なので ",
        math(String.raw`O_{m,1} \in \mathrm{im}\,Q`),
        "。(ii) ",
        math(String.raw`Qx, Qy \in \mathrm{im}\,Q`),
        " について ",
        math(String.raw`Qx + Qy = Q(x + y)`),
        "（",
        ref("mat_mult_distributes_over_sum_in_right_factor"),
        " を右辺から左辺へ、",
        math(String.raw`p \to 1`),
        "）",
        math(String.raw`\in \mathrm{im}\,Q`),
        "。(iii) ",
        math(String.raw`a \in \mathbb{C}`),
        "、",
        math(String.raw`Qx \in \mathrm{im}\,Q`),
        " について ",
        math(String.raw`a(Qx) = Q(ax)`),
        "（",
        ref("scalar_multiple_factors_out_of_right_factor"),
        " を右辺から左辺へ、",
        math(String.raw`p \to 1`),
        "）",
        math(String.raw`\in \mathrm{im}\,Q`),
        "。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。trace_of_idempotent と check_joint_eigenspace_decomposition (4) の dim_ℂ im Q が意味を持つのに要る。im Q の定め方は trace_of_idempotent と同じである。数値検証: sagemath/check/image_of_matrix_is_subspace/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_kernel_of_matrix_is_subspace",
    kind: "claim",
    title: { text: "行列の核は部分空間" },
    labels: ["kernel_of_matrix_is_subspace"],
    lean: ["Ising2D.kernel_of_matrix_is_subspace"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`Q \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " とし、",
        math(String.raw`\ker Q := \{x \in \mathbb{C}^n \mid Qx = O_{m,1}\}`),
        "（",
        math(String.raw`Qx`),
        " は ",
        ref("mat_mult"),
        "、",
        math(String.raw`O_{m,1}`),
        " は ",
        ref("def_zero_matrix"),
        " の零ベクトル）とおく。このとき ",
        math(String.raw`\ker Q`),
        " は ",
        math(String.raw`\mathbb{C}^n`),
        " の部分空間（",
        ref("def_subspace"),
        "）である。",
      ]),
    ],
    proof: [
      paragraph([
        "(i) ",
        math(String.raw`Q\,O_{n,1} = O_{m,1}`),
        "（",
        ref("zero_matrix_is_right_zero_of_mat_mult"),
        "、",
        math(String.raw`p \to 1`),
        "）なので ",
        math(String.raw`O_{n,1} \in \ker Q`),
        "。(ii) ",
        math(String.raw`x, y \in \ker Q`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
Q(x + y)
&= Qx + Qy
&&\bigl(\because\ \blkref{mat_mult_distributes_over_sum_in_right_factor}\ (p \to 1)\bigr)\\
&= O_{m,1} + O_{m,1}
&&(\because\ x, y \in \ker Q)\\
&= O_{m,1}
&&\bigl(\because\ \blkref{matrix_plus_zero_matrix}\ (X \to O_{m,1})\bigr)
\end{aligned}`),
      paragraph([
        "なので ",
        math(String.raw`x + y \in \ker Q`),
        "。(iii) ",
        math(String.raw`a \in \mathbb{C}`),
        "、",
        math(String.raw`x \in \ker Q`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
Q(ax)
&= a(Qx)
&&\bigl(\because\ \blkref{scalar_multiple_factors_out_of_right_factor}\ (p \to 1)\bigr)\\
&= a\,O_{m,1}
&&(\because\ x \in \ker Q)\\
&= O_{m,1}
&&\bigl(\because\ \blkref{scalar_multiple_of_zero_matrix}\bigr)
\end{aligned}`),
      paragraph(["なので ", math(String.raw`ax \in \ker Q`), "。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。trace_of_idempotent の ℂ^n = im Q ⊕ ker Q（def_direct_sum_of_two_subspaces は部分空間の直和）と、Step 2 の ker Q の基底に要る。ker Q の定め方は trace_of_idempotent と同じである。数値検証: sagemath/check/kernel_of_matrix_is_subspace/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_eigenvalue_equation_solution_set_is_subspace",
    kind: "claim",
    title: { tex: String.raw`E_\lambda(A) = \{x \mid Ax = \lambda x\}\ \text{は部分空間}` },
    labels: ["eigenvalue_equation_solution_set_is_subspace"],
    lean: ["Ising2D.eigenvalue_equation_solution_set_is_subspace"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(n,\mathbb{C})`),
        "、",
        math(String.raw`\lambda \in \mathbb{C}`),
        " とし、",
        math(String.raw`E_\lambda(A) := \{x \in \mathbb{C}^n \mid Ax = \lambda x\}`),
        "（",
        math(String.raw`Ax`),
        " は ",
        ref("mat_mult"),
        "、",
        math(String.raw`\lambda x`),
        " は ",
        ref("def_matrix_scalar_multiple"),
        "）とおく。このとき ",
        math(String.raw`E_\lambda(A)`),
        " は ",
        math(String.raw`\mathbb{C}^n`),
        " の部分空間（",
        ref("def_subspace"),
        "）である。",
      ]),
    ],
    proof: [
      paragraph(["(i) ", math(String.raw`O_{n,1}`), " について"]),
      displayMath(String.raw`\begin{aligned}
A\,O_{n,1}
&= O_{n,1}
&&\bigl(\because\ \blkref{zero_matrix_is_right_zero_of_mat_mult}\ (m \to n,\ p \to 1)\bigr)\\
&= \lambda\,O_{n,1}
&&\bigl(\because\ \blkref{scalar_multiple_of_zero_matrix}\ (a \to \lambda)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "なので ",
        math(String.raw`O_{n,1} \in E_\lambda(A)`),
        "。(ii) ",
        math(String.raw`x, y \in E_\lambda(A)`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
A(x + y)
&= Ax + Ay
&&\bigl(\because\ \blkref{mat_mult_distributes_over_sum_in_right_factor}\ (p \to 1)\bigr)\\
&= \lambda x + \lambda y
&&(\because\ x, y \in E_\lambda(A))\\
&= \lambda(x + y)
&&\bigl(\because\ \blkref{scalar_multiple_distributes_over_matrix_sum}\ (c \to \lambda)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "なので ",
        math(String.raw`x + y \in E_\lambda(A)`),
        "。(iii) ",
        math(String.raw`a \in \mathbb{C}`),
        "、",
        math(String.raw`x \in E_\lambda(A)`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
A(ax)
&= a(Ax)
&&\bigl(\because\ \blkref{scalar_multiple_factors_out_of_right_factor}\ (p \to 1)\bigr)\\
&= a(\lambda x)
&&(\because\ x \in E_\lambda(A))\\
&= (a\lambda)x
&&\bigl(\because\ \blkref{scalar_multiple_is_associative}\bigr)\\
&= (\lambda a)x
&&\bigl(\because\ \blkref{complex_multiplication_is_commutative}\bigr)\\
&= \lambda(ax)
&&\bigl(\because\ \blkref{scalar_multiple_is_associative}\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph(["なので ", math(String.raw`ax \in E_\lambda(A)`), "。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。def_simple_eigenvalue の dim_ℂ E_λ(A) が意味を持つのに要る。E_λ(A) の定め方は def_simple_eigenvalue と同じである。数値検証: sagemath/check/eigenvalue_equation_solution_set_is_subspace/。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_direct_sum_of_two_subspaces",
    kind: "definition",
    title: { text: "二つの部分空間の直和" },
    labels: ["def_direct_sum_of_two_subspaces"],
    lean: ["Ising2D.IsDirectSumOfTwoMat"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`V, U, W`),
        " を ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の部分空間（",
        ref("def_subspace"),
        "）で ",
        math(String.raw`U \subseteq V`),
        "、",
        math(String.raw`W \subseteq V`),
        " を満たすものとする。次の二つが成り立つとき、",
        math(String.raw`V`),
        " は ",
        math(String.raw`U`),
        " と ",
        math(String.raw`W`),
        " の直和であるといい、",
        math(String.raw`V = U \oplus W`),
        " と書く。",
      ]),
      list([
        [
          "(i) すべての ",
          math(String.raw`v \in V`),
          " について、",
          math(String.raw`v = u + w`),
          "（",
          ref("def_matrix_sum"),
          "）を満たす ",
          math(String.raw`u \in U`),
          "、",
          math(String.raw`w \in W`),
          " がある。",
        ],
        [
          "(ii) ",
          math(String.raw`U \cap W = \{O\}`),
          "（",
          math(String.raw`O`),
          " は ",
          ref("def_zero_matrix"),
          " の零行列）。",
        ],
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。trace_of_idempotent の ℂ^n = im Q ⊕ ker Q は ⊕ を定義せずに使っていた。証明の Step 1 が示している二つのこと（和で書けること、交わりが零だけであること）をそのまま定義にした。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_direct_sum_over_binary_words",
    kind: "definition",
    title: { tex: String.raw`\{0,1\}^{r}\ \text{で添字付けた有限個の部分空間の直和}` },
    labels: ["def_direct_sum_over_binary_words"],
    lean: ["Ising2D.IsDirectSumOverBinaryWordsMat"],
    statement: [
      paragraph([
        math(String.raw`m, n, r \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`\{0,1\}^{r}`),
        " は ",
        ref("def_sum_over_binary_words"),
        " の記号とする。",
        math(String.raw`V`),
        " と、各 ",
        math(String.raw`\epsilon \in \{0,1\}^{r}`),
        " についての ",
        math(String.raw`U_\epsilon`),
        " を ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の部分空間（",
        ref("def_subspace"),
        "）で ",
        math(String.raw`U_\epsilon \subseteq V`),
        " を満たすものとする。次の二つが成り立つとき、",
        math(String.raw`V`),
        " は ",
        math(String.raw`(U_\epsilon)_{\epsilon \in \{0,1\}^{r}}`),
        " の直和であるといい、",
        math(String.raw`V = \bigoplus_{\epsilon \in \{0,1\}^{r}} U_\epsilon`),
        " と書く。和 ",
        math(String.raw`\sum_{\epsilon \in \{0,1\}^{r}}`),
        " は ",
        ref("def_sum_over_binary_words"),
        " による。",
      ]),
      list([
        [
          "(i) すべての ",
          math(String.raw`v \in V`),
          " について、各 ",
          math(String.raw`\epsilon`),
          " で ",
          math(String.raw`u_\epsilon \in U_\epsilon`),
          " を取って ",
          math(String.raw`v = \sum_{\epsilon \in \{0,1\}^{r}} u_\epsilon`),
          " とできる。",
        ],
        [
          "(ii) 各 ",
          math(String.raw`\epsilon`),
          " で ",
          math(String.raw`u_\epsilon \in U_\epsilon`),
          " を取り ",
          math(String.raw`\sum_{\epsilon \in \{0,1\}^{r}} u_\epsilon = O`),
          "（",
          ref("def_zero_matrix"),
          "）ならば、すべての ",
          math(String.raw`\epsilon`),
          " で ",
          math(String.raw`u_\epsilon = O`),
          " である。",
        ],
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。check_joint_eigenspace_decomposition (5) の ℂ^{2^{M_col}} = ⨁_ε im Q̌_ε は ⨁ を定義せずに使っていた。本文で三つ以上の部分空間の直和が現れるのはこの一か所だけで、その添字は {0,1}^{M_col} であり、証明の Step 5 は def_sum_over_binary_words の和で (i)・(ii) を示している。" +
          "そのため添字を 1, …, k へ並べ直さず、{0,1}^r の上の和のまま定めた（並べ直すと、{0,1}^r の上の和と 1, …, k の有限和が等しいことを別に示す必要が生じる）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_concatenated_bases_of_direct_sum_form_basis",
    kind: "claim",
    title: { text: "直和の二つの部分空間の基底をつなぐと全体の基底になる" },
    labels: ["concatenated_bases_of_direct_sum_form_basis"],
    lean: ["Ising2D.concatenated_bases_of_direct_sum_form_basis"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`V, U, W`),
        " を ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の部分空間で ",
        math(String.raw`V = U \oplus W`),
        "（",
        ref("def_direct_sum_of_two_subspaces"),
        "）を満たすものとし、",
        math(String.raw`(u_1,\dots,u_r)`),
        " を ",
        math(String.raw`U`),
        " の基底、",
        math(String.raw`(w_1,\dots,w_s)`),
        " を ",
        math(String.raw`W`),
        " の基底（",
        ref("def_basis"),
        "。",
        math(String.raw`r, s \in \mathbb{Z}_{\geq 0}`),
        "）とする。",
        math(String.raw`v_t := u_t\ (1 \leq t \leq r)`),
        "、",
        math(String.raw`v_{r+t} := w_t\ (1 \leq t \leq s)`),
        " とおくと、族 ",
        math(String.raw`(v_1,\dots,v_{r+s})`),
        " は ",
        math(String.raw`V`),
        " の基底である。とくに ",
        math(String.raw`\dim_{\mathbb{C}} V = \dim_{\mathbb{C}} U + \dim_{\mathbb{C}} W`),
        "（",
        ref("def_dimension"),
        "）である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`U \subseteq V`),
        "、",
        math(String.raw`W \subseteq V`),
        " なので各 ",
        math(String.raw`v_t \in V`),
        " である。",
      ]),
      paragraph([
        "Step 1（張る）。",
        math(String.raw`x \in V`),
        " を取る。",
        ref("def_direct_sum_of_two_subspaces"),
        " (i) より ",
        math(String.raw`x = u + w`),
        " を満たす ",
        math(String.raw`u \in U`),
        "、",
        math(String.raw`w \in W`),
        " があり、",
        math(String.raw`(u_t)`),
        "・",
        math(String.raw`(w_t)`),
        " はそれぞれ ",
        math(String.raw`U`),
        "・",
        math(String.raw`W`),
        " を張るので ",
        math(String.raw`u = \sum_{t=1}^{r} a_t u_t`),
        "、",
        math(String.raw`w = \sum_{t=1}^{s} b_t w_t`),
        " を満たす ",
        math(String.raw`a_t, b_t \in \mathbb{C}`),
        " がある。",
        math(String.raw`c_t := a_t\ (1 \leq t \leq r)`),
        "、",
        math(String.raw`c_{r+t} := b_t\ (1 \leq t \leq s)`),
        " とおく。",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{t=1}^{r+s} c_t v_t
&= \Bigl(\sum_{t=1}^{r} c_t v_t\Bigr) + \Bigl(\sum_{t=1}^{s} c_{r+t} v_{r+t}\Bigr)
&&\bigl(\because\ \blkref{linear_combination_splits_into_two_blocks}\bigr)\\
&= \Bigl(\sum_{t=1}^{r} a_t u_t\Bigr) + \Bigl(\sum_{t=1}^{s} b_t w_t\Bigr)
&&(\because\ c_t,\ v_t\ \text{の置き方})\\
&= u + w
&&(\because\ a_t,\ b_t\ \text{の取り方})\\
&= x
&&(\because\ u,\ w\ \text{の取り方})
\end{aligned}`),
      paragraph([
        "である。よって族 ",
        math(String.raw`(v_1,\dots,v_{r+s})`),
        " は ",
        math(String.raw`V`),
        " を張る（",
        ref("def_spanning_family"),
        "）。",
      ]),
      paragraph([
        "Step 2（線型独立）。",
        math(String.raw`c_1,\dots,c_{r+s} \in \mathbb{C}`),
        " が ",
        math(String.raw`\sum_{t=1}^{r+s} c_t v_t = O`),
        " を満たすとする。",
        math(String.raw`u := \sum_{t=1}^{r} c_t u_t`),
        "、",
        math(String.raw`w := \sum_{t=1}^{s} c_{r+t} w_t`),
        " とおくと、",
        ref("linear_combination_of_subspace_elements_stays_in_subspace"),
        " より ",
        math(String.raw`u \in U`),
        "、",
        math(String.raw`w \in W`),
        " であり、",
      ]),
      displayMath(String.raw`\begin{aligned}
u + w
&= \Bigl(\sum_{t=1}^{r} c_t v_t\Bigr) + \Bigl(\sum_{t=1}^{s} c_{r+t} v_{r+t}\Bigr)
&&(\because\ u,\ w,\ v_t\ \text{の置き方})\\
&= \sum_{t=1}^{r+s} c_t v_t
&&\bigl(\because\ \blkref{linear_combination_splits_into_two_blocks}\ \text{を右辺から左辺へ}\bigr)\\
&= O
&&(\because\ \text{仮定})
\end{aligned}`),
      paragraph(["である。よって"]),
      displayMath(String.raw`\begin{aligned}
u
&= -w
&&\bigl(\because\ \blkref{matrix_equals_negation_if_sum_is_zero}\ (X \to u,\ Y \to w)\bigr)\\
&= (-1_{\mathbb{C}})\,w
&&\bigl(\because\ \blkref{negation_is_scalar_multiple_by_minus_one}\ (A \to w)\bigr)
\end{aligned}`),
      paragraph([
        "であり、",
        ref("def_subspace"),
        " (iii) より ",
        math(String.raw`u \in W`),
        " である。",
        math(String.raw`u \in U \cap W = \{O\}`),
        "（",
        ref("def_direct_sum_of_two_subspaces"),
        " (ii)）なので ",
        math(String.raw`u = O`),
        " であり、",
      ]),
      displayMath(String.raw`\begin{aligned}
w
&= O + w
&&\bigl(\because\ \blkref{zero_matrix_plus_matrix}\ (X \to w)\ \text{を右辺から左辺へ}\bigr)\\
&= u + w
&&(\because\ u = O)\\
&= O
&&(\because\ \text{上の}\ u + w\ \text{の鎖})
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`\sum_{t=1}^{r} c_t u_t = u = O`),
        " と族 ",
        math(String.raw`(u_t)`),
        " の線型独立性より ",
        math(String.raw`c_1 = \dots = c_r = 0_{\mathbb{C}}`),
        "、",
        math(String.raw`\sum_{t=1}^{s} c_{r+t} w_t = w = O`),
        " と族 ",
        math(String.raw`(w_t)`),
        " の線型独立性より ",
        math(String.raw`c_{r+1} = \dots = c_{r+s} = 0_{\mathbb{C}}`),
        " である（",
        ref("def_linearly_independent"),
        "）。",
      ]),
      paragraph([
        "Step 1・2 より族 ",
        math(String.raw`(v_1,\dots,v_{r+s})`),
        " は ",
        math(String.raw`V`),
        " の基底であり、",
        ref("def_dimension"),
        " より ",
        math(String.raw`\dim_{\mathbb{C}} V = r + s = \dim_{\mathbb{C}} U + \dim_{\mathbb{C}} W`),
        " である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。trace_of_idempotent の Step 2 は「Step 1 の直和分解より v_1, …, v_n は ℂ^n の基底」と根拠なしに書いていた。その根拠として足した。数値検証: sagemath/check/concatenated_bases_of_direct_sum_form_basis/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_matrix_of_basis_columns_has_inverse",
    kind: "claim",
    title: { text: "基底を列に並べた行列は逆行列を持つ" },
    labels: ["matrix_of_basis_columns_has_inverse"],
    lean: ["Ising2D.matrix_of_basis_columns_has_inverse"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`v_1,\dots,v_n \in \mathbb{C}^n`),
        " とし、族 ",
        math(String.raw`(v_1,\dots,v_n)`),
        " は ",
        math(String.raw`\mathbb{C}^n`),
        " の基底（",
        ref("def_basis"),
        "）とする。",
        math(String.raw`P := \left[\,v_1\ \cdots\ v_n\,\right] \in \mathrm{Mat}(n,\mathbb{C})`),
        "（",
        ref("mat_columnwise"),
        " の列に並べた行列）とおく。このとき ",
        math(String.raw`P'P = I`),
        " かつ ",
        math(String.raw`PP' = I`),
        " を満たす ",
        math(String.raw`P' \in \mathrm{Mat}(n,\mathbb{C})`),
        " が存在する。",
        math(String.raw`I := I_{\mathrm{Mat}(n,\mathbb{C})}`),
        " は ",
        ref("def_identity_matrix"),
        "、積は ",
        ref("mat_mult"),
        " による。",
      ]),
    ],
    proof: [
      paragraph([
        "数ベクトル ",
        math(String.raw`y \in \mathbb{C}^n`),
        " の第 ",
        math(String.raw`j`),
        " 成分を ",
        math(String.raw`y_j`),
        " と書く。",
        math(String.raw`e_1,\dots,e_n`),
        " は ",
        ref("matrix_units_form_basis"),
        " の ",
        math(String.raw`\mathbb{C}^n`),
        " の標準基底（",
        math(String.raw`(e_k)_i = \delta_{ik}`),
        "）である。",
      ]),
      paragraph([
        "準備（",
        math(String.raw`P`),
        " と数ベクトルの積は列の線型結合）。",
        math(String.raw`y \in \mathbb{C}^n`),
        "、",
        math(String.raw`i \in \{1,\dots,n\}`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
(Py)_i
&= \sum_{j=1}^{n} P_{ij}\,y_j
&&(\because\ \blkref{mat_mult})\\
&= \sum_{j=1}^{n} (v_j)_i\,y_j
&&\bigl(\because\ \blkref{mat_columnwise}\ \text{の、列に並べた行列の成分の定め方}\bigr)\\
&= \sum_{j=1}^{n} y_j\,(v_j)_i
&&\bigl(\because\ \blkref{complex_multiplication_is_commutative}\ \text{を各}\ j\ \text{へ同時に適用}\bigr)\\
&= \sum_{j=1}^{n} (y_j v_j)_i
&&\bigl(\because\ \blkref{def_matrix_scalar_multiple}\ \text{を右辺から左辺へ、各}\ j\ \text{へ同時に適用}\bigr)\\
&= \Bigl(\sum_{j=1}^{n} (y_j v_j)\Bigr)_i
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\ (m \to n,\ n \to 1,\ r \to n,\ X_j \to y_j v_j)\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\sum_{j=1}^{n} y_j v_j\Bigr)_i
&&\bigl(\because\ \blkref{def_linear_combination}\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "なので ",
        math(String.raw`Py = \sum_{j=1}^{n} y_j v_j`),
        " である。これを (L) と呼ぶ。",
      ]),
      paragraph([
        "Step 1（",
        math(String.raw`PC = I`),
        " を満たす ",
        math(String.raw`C`),
        "）。族 ",
        math(String.raw`(v_1,\dots,v_n)`),
        " は ",
        math(String.raw`\mathbb{C}^n`),
        " を張るので、各 ",
        math(String.raw`k \in \{1,\dots,n\}`),
        " について ",
        math(String.raw`e_k = \sum_{j=1}^{n} c_{jk} v_j`),
        " を満たす ",
        math(String.raw`c_{1k},\dots,c_{nk} \in \mathbb{C}`),
        " がある。",
        math(String.raw`C \in \mathrm{Mat}(n,\mathbb{C})`),
        " を ",
        math(String.raw`C_{jk} := c_{jk}`),
        " で定め、",
        math(String.raw`c^{(k)} \in \mathbb{C}^n`),
        " を ",
        math(String.raw`c^{(k)}_j := c_{jk}`),
        " で定める。",
        math(String.raw`i, k \in \{1,\dots,n\}`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
(PC)_{ik}
&= \sum_{j=1}^{n} P_{ij}\,C_{jk}
&&(\because\ \blkref{mat_mult})\\
&= \sum_{j=1}^{n} P_{ij}\,c^{(k)}_j
&&(\because\ C,\ c^{(k)}\ \text{の定め方})\\
&= \bigl(P c^{(k)}\bigr)_i
&&\bigl(\because\ \blkref{mat_mult}\ \text{を右辺から左辺へ}\bigr)\\
&= \Bigl(\sum_{j=1}^{n} c_{jk} v_j\Bigr)_i
&&\bigl(\because\ \text{(L)}\ (y \to c^{(k)})\bigr)\\
&= (e_k)_i
&&(\because\ c_{jk}\ \text{の取り方})\\
&= \delta_{ik}
&&(\because\ e_k\ \text{の定め方})\\
&= I_{ik}
&&\bigl(\because\ \blkref{def_identity_matrix}\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph(["なので ", math(String.raw`PC = I`), " である。"]),
      paragraph([
        "Step 2（",
        math(String.raw`CP = I`),
        "）。",
        math(String.raw`l \in \{1,\dots,n\}`),
        " を固定し、",
        math(String.raw`y := (CP)e_l - e_l \in \mathbb{C}^n`),
        "（",
        ref("def_matrix_difference"),
        "）とおく。",
      ]),
      displayMath(String.raw`\begin{aligned}
Py
&= P\bigl((CP)e_l\bigr) - Pe_l
&&\bigl(\because\ \blkref{mat_mult_vector_difference}\ (A \to P,\ u \to (CP)e_l,\ w \to e_l)\bigr)\\
&= \bigl(P(CP)\bigr)e_l - Pe_l
&&\bigl(\because\ \blkref{mat_mult_associative}\ \text{を右辺から左辺へ}\bigr)\\
&= \bigl((PC)P\bigr)e_l - Pe_l
&&\bigl(\because\ \blkref{mat_mult_associative}\ \text{を右辺から左辺へ}\bigr)\\
&= (IP)e_l - Pe_l
&&(\because\ \text{Step 1 の}\ PC = I)\\
&= Pe_l - Pe_l
&&\bigl(\because\ \blkref{identity_matrix_is_left_unit_of_mat_mult}\bigr)\\
&= O
&&\bigl(\because\ \blkref{matrix_difference_zero_iff_equal}\ \text{の}\ \Leftarrow\ (A, B \to Pe_l)\bigr)
\end{aligned}`),
      paragraph([
        "であり、(L) より ",
        math(String.raw`\sum_{j=1}^{n} y_j v_j = Py = O`),
        " なので、族 ",
        math(String.raw`(v_1,\dots,v_n)`),
        " の線型独立性（",
        ref("def_linearly_independent"),
        "）よりすべての ",
        math(String.raw`j`),
        " で ",
        math(String.raw`y_j = 0_{\mathbb{C}}`),
        "、すなわち ",
        math(String.raw`y = O`),
        " である。",
        ref("matrix_difference_zero_iff_equal"),
        " の ",
        math(String.raw`\Rightarrow`),
        " より ",
        math(String.raw`(CP)e_l = e_l`),
        " である。",
        math(String.raw`j \in \{1,\dots,n\}`),
        " について、",
        math(String.raw`k \neq l`),
        " なら ",
        math(String.raw`(CP)_{jk}(e_l)_k = (CP)_{jk}\,0_{\mathbb{C}} = 0_{\mathbb{C}}`),
        "（",
        ref("def_kronecker_delta"),
        "、",
        ref("complex_times_zero_is_zero"),
        "）なので",
      ]),
      displayMath(String.raw`\begin{aligned}
(CP)_{jl}
&= (CP)_{jl}\,1_{\mathbb{C}}
&&\bigl(\because\ \blkref{complex_one_is_multiplicative_identity}\ \text{を右辺から左辺へ}\bigr)\\
&= (CP)_{jl}\,(e_l)_l
&&\bigl(\because\ e_l\ \text{の定め方と}\ \blkref{def_kronecker_delta}\bigr)\\
&= \sum_{k=1}^{n} (CP)_{jk}\,(e_l)_k
&&\bigl(\because\ \blkref{finite_sum_with_single_nonzero_term}\ (m \to n,\ n \to l)\ \text{を右辺から左辺へ。前提は上の}\ k \neq l\ \text{の項}\bigr)\\
&= \bigl((CP)e_l\bigr)_j
&&\bigl(\because\ \blkref{mat_mult}\ \text{を右辺から左辺へ}\bigr)\\
&= (e_l)_j
&&(\because\ (CP)e_l = e_l)\\
&= \delta_{jl}
&&(\because\ e_l\ \text{の定め方})\\
&= I_{jl}
&&\bigl(\because\ \blkref{def_identity_matrix}\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`j, l`),
        " は任意なので ",
        math(String.raw`CP = I`),
        " である。",
        math(String.raw`P' := C`),
        " とおけばよい。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。trace_of_idempotent の Step 3 は「v_1, …, v_n は ℂ^n の基底なので P'P = PP' = I を満たす P' が取れる」と根拠なしに書いていた。その根拠として足した。数値検証: sagemath/check/matrix_of_basis_columns_has_inverse/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_one_dimensional_subspace_is_multiples_of_nonzero_element",
    kind: "claim",
    title: { text: "1 次元の部分空間は、0 でない一つの元の倍数の全体" },
    labels: ["one_dimensional_subspace_is_multiples_of_nonzero_element"],
    lean: ["Ising2D.one_dimensional_subspace_is_multiples_of_nonzero_element"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`U`),
        " を ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の部分空間（",
        ref("def_subspace"),
        "）で ",
        math(String.raw`\dim_{\mathbb{C}} U = 1`),
        "（",
        ref("def_dimension"),
        "）のものとする。このとき ",
        math(String.raw`q \in U`),
        "、",
        math(String.raw`q \neq O`),
        "（",
        ref("def_zero_matrix"),
        "）であって、",
        math(String.raw`U = \{cq \mid c \in \mathbb{C}\}`),
        "（",
        math(String.raw`cq`),
        " は ",
        ref("def_matrix_scalar_multiple"),
        "）を満たすものが存在する。",
        math(String.raw`U = \{cq \mid c \in \mathbb{C}\}`),
        " を ",
        math(String.raw`U = \mathbb{C}q`),
        " とも書く。",
      ]),
    ],
    proof: [
      paragraph([
        ref("def_dimension"),
        " と ",
        ref("subspace_has_basis"),
        " より ",
        math(String.raw`U`),
        " は元の個数 ",
        math(String.raw`\dim_{\mathbb{C}} U = 1`),
        " の基底 ",
        math(String.raw`(q)`),
        " を持つ。",
        math(String.raw`q \in U`),
        " であり（",
        ref("def_basis"),
        "）、族 ",
        math(String.raw`(q)`),
        " は線型独立なので ",
        ref("linearly_independent_family_has_no_zero_element"),
        "（",
        math(String.raw`p \to 1`),
        "）より ",
        math(String.raw`q \neq O`),
        " である。",
        math(String.raw`u \in U`),
        " は族 ",
        math(String.raw`(q)`),
        " の線型結合なので、ある ",
        math(String.raw`c_1 \in \mathbb{C}`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
u
&= \sum_{t=1}^{1} c_t q
&&\bigl(\because\ \blkref{def_spanning_family}\bigr)\\
&= \sum_{t=1}^{1} (c_t q)
&&\bigl(\because\ \blkref{def_linear_combination}\ \text{の}\ p \geq 1\ \text{の場合}\bigr)\\
&= c_1 q
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\ (r \to 1)\bigr)
\end{aligned}`),
      paragraph([
        "である。逆に ",
        math(String.raw`c \in \mathbb{C}`),
        " について ",
        math(String.raw`cq \in U`),
        "（",
        ref("def_subspace"),
        " (iii)）なので、",
        math(String.raw`U = \{cq \mid c \in \mathbb{C}\}`),
        " である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。epsilon_eigenvalue_on_check_Q (1) と c_plus_equals_Lambda_half_integer の Step 2 は「dim_ℂ im Q̌_ε = 1 なので im Q̌_ε = ℂq なる q ≠ 0 が取れる」と根拠なしに書いていた。その根拠として足した。数値検証: sagemath/check/one_dimensional_subspace_is_multiples_of_nonzero_element/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_linearly_independent_family_of_n_vectors_is_basis",
    kind: "claim",
    title: { tex: String.raw`\mathbb{C}^n\ \text{の}\ n\ \text{個の元の線型独立な族は基底}` },
    labels: ["linearly_independent_family_of_n_vectors_is_basis"],
    lean: ["Ising2D.linearly_independent_family_of_n_vectors_is_basis"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`v_1,\dots,v_n \in \mathbb{C}^n`),
        " とし、族 ",
        math(String.raw`(v_1,\dots,v_n)`),
        " は線型独立（",
        ref("def_linearly_independent"),
        "）とする。このとき族 ",
        math(String.raw`(v_1,\dots,v_n)`),
        " は ",
        math(String.raw`\mathbb{C}^n`),
        "（",
        ref("def_subspace"),
        " の部分空間としての自分自身）の基底（",
        ref("def_basis"),
        "）である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`(e_1,\dots,e_n)`),
        " を ",
        ref("matrix_units_form_basis"),
        "（",
        math(String.raw`m \to n,\ n \to 1,\ \pi(t) := (t,1)`),
        "）の ",
        math(String.raw`\mathbb{C}^n`),
        " の標準基底とする。",
        math(String.raw`\mathbb{C}^n`),
        " の元がすべて族 ",
        math(String.raw`(v_1,\dots,v_n)`),
        " の線型結合であることを示す。",
        math(String.raw`x \in \mathbb{C}^n`),
        " がその線型結合でないとすると、",
        ref("extending_independent_family_by_element_outside_span"),
        "（",
        math(String.raw`p \to n`),
        "）より族 ",
        math(String.raw`(v_1,\dots,v_n,x)`),
        " は線型独立である。その ",
        math(String.raw`n+1`),
        " 個の元はどれも ",
        math(String.raw`\mathbb{C}^n`),
        " の元なので、",
        math(String.raw`(e_1,\dots,e_n)`),
        " が ",
        math(String.raw`\mathbb{C}^n`),
        " を張ることから族 ",
        math(String.raw`(e_1,\dots,e_n)`),
        " の線型結合である。",
        ref("linearly_independent_family_is_no_longer_than_spanning_family"),
        "（",
        math(String.raw`p \to n+1,\ q \to n`),
        "）より ",
        math(String.raw`n + 1 \leq n`),
        " となり矛盾する。よって族 ",
        math(String.raw`(v_1,\dots,v_n)`),
        " は ",
        math(String.raw`\mathbb{C}^n`),
        " を張り（",
        ref("def_spanning_family"),
        "）、線型独立なので基底である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: 原文（Typst）に対応ブロックは無い。nonzero_elements_of_images_of_check_Q_form_basis（eigenvalues_of_check_Vprime・eigenvalues_of_V_plus の「合わせると ℂ^{2^{M_col}} の基底」の根拠）で、線型独立性だけを示して基底を得るのに要る。数値検証: sagemath/check/linearly_independent_family_of_n_vectors_is_basis/。",
      ],
    },
  },
  {
    id: "linear_space_general_000_definition_kronecker_product",
    kind: "definition",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "クロネッカー積（2 次の複素行列・2 次元数ベクトルの M 個の積）" },
    labels: ["def_kronecker"],
    lean: ["Ising2D.vecKron", "Ising2D.siteProd", "Ising2D.vecKron_apply", "Ising2D.siteProd_apply", "Ising2D.kroneckerNumbering", "Ising2D.kronecker_numbering_injective"],
    statement: [
      paragraph([
        math(String.raw`M \in \mathbb{Z}_{\geq 1}`),
        " とする。各成分が ",
        math(String.raw`1`),
        " か ",
        math(String.raw`2`),
        " である ",
        math(String.raw`M`),
        " 個組の全体",
      ]),
      displayMath(
        String.raw`\mathcal{I}_M := \{1,2\}^M
= \left\{\,(i_1,\dots,i_M) \;\middle|\; i_1,\dots,i_M \in \{1,2\}\,\right\}`,
      ),
      paragraph([
        "を添字集合とする。",
        math(String.raw`\#\mathcal{I}_M = 2^M`),
        " である（下の Step 1）。写像",
      ]),
      displayMath(
        String.raw`\nu : \mathcal{I}_M \to \{1,2,\dots,2^M\},\qquad
\nu(I) := 1 + \sum_{k=1}^{M} (i_k - 1)\,2^{M-k}
\quad (I = (i_1,\dots,i_M))`,
      ),
      paragraph([
        "は全単射である（下の Step 2・Step 3）。以後、",
        math(String.raw`\mathcal{I}_M`),
        " の元 ",
        math(String.raw`I`),
        " を、行番号・列番号 ",
        math(String.raw`\nu(I) \in \{1,\dots,2^M\}`),
        " と同一視して使う。",
      ]),
      paragraph([
        "（1）数ベクトルのクロネッカー積。",
        math(String.raw`v_1,\dots,v_M \in \mathbb{C}^2`),
        " に対し、",
        math(String.raw`v_1 \boxtimes \cdots \boxtimes v_M \in \mathbb{C}^{2^M}`),
        " を成分で",
      ]),
      displayMath(
        String.raw`\left(v_1 \boxtimes \cdots \boxtimes v_M\right)_{\nu(I)}
:= \prod_{k=1}^{M} (v_k)_{i_k}
\qquad (I = (i_1,\dots,i_M) \in \mathcal{I}_M)`,
      ),
      paragraph([
        "と定める（右辺は ",
        ref("def_finite_product_of_complex_numbers"),
        " の複素数の有限積であり、",
        math(String.raw`(v_k)_{i_k}\in\mathbb{C}`),
        " は ",
        math(String.raw`v_k`),
        " の第 ",
        math(String.raw`i_k`),
        " 成分）。",
        math(String.raw`\nu`),
        " が全単射だから、これで ",
        math(String.raw`\mathbb{C}^{2^M}`),
        " の元が 1 つ確定する。",
      ]),
      paragraph([
        "（2）行列のクロネッカー積。",
        math(String.raw`A_1,\dots,A_M \in \mathrm{Mat}(2,\mathbb{C})`),
        " に対し、",
        math(String.raw`A_1 \boxtimes \cdots \boxtimes A_M \in \mathrm{Mat}(2^M,\mathbb{C})`),
        " を成分で",
      ]),
      displayMath(
        String.raw`\left(A_1 \boxtimes \cdots \boxtimes A_M\right)_{\nu(I),\,\nu(J)}
:= \prod_{k=1}^{M} (A_k)_{i_k j_k}
\qquad (I = (i_1,\dots,i_M),\ J = (j_1,\dots,j_M) \in \mathcal{I}_M)`,
      ),
      paragraph([
        "と定める（右辺は ",
        ref("def_finite_product_of_complex_numbers"),
        " の有限積）。これは ",
        math(String.raw`2^M`),
        " 行 ",
        math(String.raw`2^M`),
        " 列の複素行列であって、抽象的なテンソル積ではない。",
      ]),
      paragraph([
        "（3）これらが住む空間。",
        math(String.raw`A_1 \boxtimes \cdots \boxtimes A_M`),
        " は ",
        math(String.raw`2^M`),
        " 次の複素正方行列全体 ",
        math(String.raw`\mathrm{Mat}(2^M,\mathbb{C})`),
        " の元、",
        math(String.raw`v_1 \boxtimes \cdots \boxtimes v_M`),
        " は ",
        math(String.raw`2^M`),
        " 次元数ベクトル全体 ",
        math(String.raw`\mathbb{C}^{2^M}`),
        " の元である。基底（",
        ref("def_basis_indexed_by_finite_set"),
        "）と単位行列に関する帰結は、定義後の成分計算で別に示す。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`\nu`),
        " が定義どおりの写像であり全単射であること（定義が意味をもつために必要な事項）を確かめる。",
      ]),
      paragraph([
        "Step 1: ",
        math(String.raw`\#\mathcal{I}_M = 2^M`),
        "。",
        math(String.raw`M`),
        " についての帰納法による。",
        math(String.raw`M=1`),
        " のとき ",
        math(String.raw`\mathcal{I}_1=\{(1),(2)\}`),
        " で元数は ",
        math(String.raw`2=2^1`),
        "。",
        math(String.raw`M`),
        " で ",
        math(String.raw`\#\mathcal{I}_M=2^M`),
        " とすると、",
        math(String.raw`\mathcal{I}_{M+1}`),
        " の元は ",
        math(String.raw`(I, i_{M+1})`),
        "（",
        math(String.raw`I\in\mathcal{I}_M`),
        "、",
        math(String.raw`i_{M+1}\in\{1,2\}`),
        "）と一対一に対応するから、次の一続きで ",
        math(String.raw`M+1`),
        " でも成り立つ。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\#\mathcal{I}_{M+1}
&=\#\mathcal{I}_M\cdot 2
   &&(\because \text{一対一対応で }I\text{ が }\#\mathcal{I}_M\text{ 通り、}i_{M+1}\text{ が }2\text{ 通り}) \\
&=2^M\cdot 2
   &&(\because \text{帰納法の仮定}\ \#\mathcal{I}_M=2^M) \\
&=2^{M+1}
   &&(\because \text{指数法則}\ 2^M\cdot 2=2^{M+1})
\end{aligned}`,
      ),
      paragraph([
        "Step 2: 値域。まず ",
        math(String.raw`n\in\mathbb{Z}_{\ge 0}`),
        " について ",
        math(String.raw`\sum_{t=0}^{n-1}2^{t}=2^{n}-1`),
        "（",
        math(String.raw`n=0`),
        " のときは空和で ",
        math(String.raw`0=2^0-1`),
        "、",
        math(String.raw`n`),
        " で成り立てば次の一続きで ",
        math(String.raw`n+1`),
        " でも成り立つ）。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\sum_{t=0}^{n}2^t
&=\sum_{t=0}^{n-1}2^t+2^n
   &&(\because \text{有限和の最後の項を分ける}) \\
&=(2^n-1)+2^n
   &&(\because \text{帰納法の仮定}\ \textstyle\sum_{t=0}^{n-1}2^{t}=2^{n}-1) \\
&=2\cdot 2^n-1
   &&(\because \text{加法の結合律と }2^n+2^n=2\cdot 2^n) \\
&=2^{n+1}-1
   &&(\because \text{指数法則}\ 2\cdot 2^n=2^{n+1})
\end{aligned}`,
      ),
      paragraph([
        "各 ",
        math(String.raw`k`),
        " について ",
        math(String.raw`i_k-1\in\{0,1\}`),
        " であるから",
      ]),
      displayMath(
        String.raw`\begin{aligned}
0
&\le \sum_{k=1}^{M}(i_k-1)2^{M-k}
   &&(\because \text{各項は }0\le i_k-1\text{ と }2^{M-k}>0\text{ の積で非負}) \\
&\le \sum_{k=1}^{M}2^{M-k}
   &&(\because \text{各項で }i_k-1\le 1\text{ かつ }2^{M-k}>0) \\
&= \sum_{t=0}^{M-1}2^{t}
   &&(\because \text{添字の置き換え }t:=M-k) \\
&= 2^{M}-1
   &&(\because \text{上の }\textstyle\sum_{t=0}^{n-1}2^{t}=2^{n}-1\text{ を }n:=M\text{ で})
\end{aligned}`,
      ),
      paragraph([
        "であり、",
        math(String.raw`1\le\nu(I)\le 2^M`),
        "。よって ",
        math(String.raw`\nu`),
        " は ",
        math(String.raw`\mathcal{I}_M`),
        " から ",
        math(String.raw`\{1,\dots,2^M\}`),
        " への写像である。",
      ]),
      paragraph([
        "Step 3: 単射性、および全単射性。",
        math(String.raw`I=(i_1,\dots,i_M)\neq J=(j_1,\dots,j_M)`),
        " とし、",
        math(String.raw`i_k\neq j_k`),
        " となる最小の ",
        math(String.raw`k`),
        " をとる。必要なら ",
        math(String.raw`I`),
        " と ",
        math(String.raw`J`),
        " を入れ替えて ",
        math(String.raw`i_k=2,\ j_k=1`),
        " としてよい。",
        math(String.raw`l<k`),
        " では ",
        math(String.raw`i_l=j_l`),
        " だから",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\nu(I)-\nu(J)
&= \Bigl(1+\sum_{l=1}^{M}(i_l-1)2^{M-l}\Bigr)-\Bigl(1+\sum_{l=1}^{M}(j_l-1)2^{M-l}\Bigr)
   &&(\because \nu\text{ の定義}) \\
&= \sum_{l=1}^{M}(i_l-j_l)2^{M-l}
   &&(\because \text{和の差を項ごとに取る。}(i_l-1)-(j_l-1)=i_l-j_l) \\
&= \sum_{l=k}^{M}(i_l-j_l)2^{M-l}
   &&(\because l<k\text{ では }i_l=j_l\text{ で項が }0) \\
&= 2^{M-k} + \sum_{l=k+1}^{M}(i_l-j_l)2^{M-l}
   &&(\because l=k\text{ の項を分ける。}i_k-j_k=2-1=1)
\end{aligned}`,
      ),
      paragraph([
        "であり、",
        math(String.raw`i_l-j_l\in\{-1,0,1\}`),
        " より次の一続きが成り立つ。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left|\sum_{l=k+1}^{M}(i_l-j_l)2^{M-l}\right|
&\le \sum_{l=k+1}^{M}\left|i_l-j_l\right|2^{M-l}
   &&(\because \text{三角不等式と }2^{M-l}>0) \\
&\le \sum_{l=k+1}^{M}2^{M-l}
   &&(\because \text{各項で }|i_l-j_l|\le 1\text{ かつ }2^{M-l}>0) \\
&= \sum_{t=0}^{M-k-1}2^{t}
   &&(\because \text{添字の置き換え }t:=M-l) \\
&= 2^{M-k}-1
   &&(\because \text{Step 2 の }\textstyle\sum_{t=0}^{n-1}2^{t}=2^{n}-1\text{ を }n:=M-k\text{ で}) \\
&< 2^{M-k}
   &&(\because 2^{M-k}-1<2^{M-k})
\end{aligned}`,
      ),
      paragraph([
        "よって ",
        math(String.raw`\nu(I)-\nu(J)\neq 0`),
        " すなわち ",
        math(String.raw`\nu`),
        " は単射である。Step 1 より ",
        math(String.raw`\#\mathcal{I}_M=2^M=\#\{1,\dots,2^M\}`),
        " であり、有限集合の間の単射で元数が等しいものは全射でもあるから（像は ",
        math(String.raw`2^M`),
        " 個の元をもつ ",
        math(String.raw`\{1,\dots,2^M\}`),
        " の部分集合、すなわち全体）、",
        math(String.raw`\nu`),
        " は全単射である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "抽象テンソル積の記法を廃した（README のゴール設定 2 節）。I_{(Mat(2,C))^{⊗M}} を 2^M 次の単位行列 I_{Mat(2^M,C)} へ、Mat(2,C)^{⊗M}（抽象テンソル冪）を具体的な行列空間 Mat(2^M,C) へ、(C^2)^{⊗M} を数ベクトル空間 C^{2^M} へ、A_1⊗⋯⊗A_M 型の積を <def_kronecker> のクロネッカー積 A_1⊠⋯⊠A_M へ置き換えた。主張・証明の内容と段階構造・ラベルは変えていない。",
        "2026-09-01 の式変形統一で、全五本の aligned 鎖にある根拠 20 行を" +
          "行中の \\quad (\\because …) から行末の根拠列（aligned の &&）へ揃えた。" +
          "式変形・根拠・段数・参照は変えていない。",
        "2026-08-17: 式変形の書き方の統一。Step 3（単射性）の二つの式（ν(I)−ν(J) の分解と、残りの和の絶対値の評価）を、" +
          "1 行 1 等号の一続きの鎖と行末の (∵ …) へ揃えた（ν の定義から始め、和の差・l<k の項の消去・l=k の項の分離、" +
          "三角不等式・各項の評価・添字の置き換え・Step 2 の等比和・最後の狭義不等号）。内容は不変で、段は増えており減った段は無い。",
        "2026-08-09: 式変形の書き方の統一。Step 0〜3 という番号での区切りを、" +
          "それぞれの中間目標の名前（多重添字の和を各因子ごとの和の積へ直すこと・" +
          "(1) の証明・(2) の証明・(3) の証明）へ変えた（リポジトリの規約「番号や記号で管理しない」）。" +
          "(2) は式のあとに置かれていた日本語の説明（積が 1 になる条件、ν の単射性）を、" +
          "3 段の一続きの鎖の各行末の (∵ …) へ移した。段は増えており、減った段は無い。",
        "原文（Typst）に対応ブロックは無い。原文および旧構造化テキストは ⊗ を抽象テンソル積の記号として" +
          "定義せずに使っていたため、README のゴール設定（M 個の 2×2 行列の積は具体的な 2^M × 2^M の" +
          "複素行列として専用記号で定義する）に従い、成分の式によるクロネッカー積 ⊠ を本文に置いた。" +
          "移行期には既存章の ⊗ をこの ⊠ の別記法として同一視する注記を置いていたが、" +
          "本文全章の書き換えが完了したので同一視の注記は削除した（本文に ⊗ はもう現れない）。",
        "2026-11-21: 「基底」に def_basis_indexed_by_finite_set を引いた。定義の中身は変えていない",
        "2026-11-25: 欄 lean に ν（Ising2D.kroneckerNumbering）と証明 Step 3 の単射性（Ising2D.kronecker_numbering_injective）を足した。定義の中身は変えていない",
      ],
    },
  },
  {
    id: "linear_space_general_000_definition_inverse_of_kronecker_numbering",
    kind: "definition",
    title: { text: "クロネッカー積の番号付けの逆写像" },
    labels: ["def_inverse_of_kronecker_numbering"],
    lean: ["Ising2D.exists_inverse_of_kronecker_numbering"],
    statement: [
      paragraph([
        math(String.raw`M \in \mathbb{Z}_{\geq 1}`),
        " とする。",
        ref("def_kronecker"),
        " より ",
        math(String.raw`\nu : \mathcal{I}_M \to \{1,\dots,2^M\}`),
        " は全単射なので、各 ",
        math(String.raw`k \in \{1,\dots,2^M\}`),
        " について ",
        math(String.raw`\nu(I) = k`),
        " を満たす ",
        math(String.raw`I \in \mathcal{I}_M`),
        " がただ一つある。この ",
        math(String.raw`I`),
        " を ",
        math(String.raw`\nu^{-1}(k)`),
        " と書き、写像 ",
        math(String.raw`\nu^{-1} : \{1,\dots,2^M\} \to \mathcal{I}_M`),
        " を定める。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-25（Lean の点検の直し、状態台帳の行「有限和と有限集合の記号」の六単位目の二つ目）: def_finite_sum_of_complex_numbers_over_multi_indices・def_finite_sum_of_real_numbers_over_multi_indices が使う ν^{-1} を、和の定義とは別のブロックにした（def_inverse_of_row_configuration_numbering と同じ形）。",
      ],
    },
  },
  {
    id: "linear_space_general_000_definition_finite_sum_of_complex_numbers_over_multi_indices",
    kind: "definition",
    title: { text: "多重添字の集合の上の複素数の有限和" },
    labels: ["def_finite_sum_of_complex_numbers_over_multi_indices"],
    lean: ["Ising2D.finset_sum_conf_complex_eq_finite_sum_over_multi_indices"],
    statement: [
      paragraph([
        math(String.raw`M \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        ref("def_kronecker"),
        " の ",
        math(String.raw`\mathcal{I}_M`),
        " と ",
        ref("def_inverse_of_kronecker_numbering"),
        " の ",
        math(String.raw`\nu^{-1}`),
        " を用いる。写像 ",
        math(String.raw`a : \mathcal{I}_M \to \mathbb{C}`),
        " について、",
        math(String.raw`\mathcal{I}_M`),
        " の上の有限和 ",
        math(String.raw`\sum_{I\in\mathcal{I}_M} a(I) \in \mathbb{C}`),
        " を",
      ]),
      displayMath(
        String.raw`\sum_{I\in\mathcal{I}_M} a(I) := \sum_{k=1}^{2^M} a\bigl(\nu^{-1}(k)\bigr)`,
      ),
      paragraph([
        "と定める。右辺は ",
        ref("def_finite_sum_of_complex_numbers"),
        " の有限和である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-25（Lean の点検の直し、状態台帳の行「有限和と有限集合の記号」の六単位目の二つ目）: kronecker_product_rule の証明などが定義せずに使っている多重添字の集合 𝓘_M の上の和 Σ_{K∈𝓘_M} の定義を置いた（使う側をこの参照に替えることと、kronecker_product_rule の準備の「最後の成分で場合分けした有限和の分割」をこの定義から導く主張は、状態台帳の行「有限和と有限集合の記号」の残り）。Lean の具体版は 𝓘_M（Conf M）の上の和を mathlib の Finset.sum で書くので、本文の定義と一致することを補題一本で示す。",
      ],
    },
  },
  {
    id: "linear_space_general_000_definition_finite_sum_of_real_numbers_over_multi_indices",
    kind: "definition",
    title: { text: "多重添字の集合の上の実数の有限和" },
    labels: ["def_finite_sum_of_real_numbers_over_multi_indices"],
    lean: ["Ising2D.finset_sum_conf_real_eq_finite_sum_over_multi_indices"],
    statement: [
      paragraph([
        math(String.raw`M \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        ref("def_kronecker"),
        " の ",
        math(String.raw`\mathcal{I}_M`),
        " と ",
        ref("def_inverse_of_kronecker_numbering"),
        " の ",
        math(String.raw`\nu^{-1}`),
        " を用いる。写像 ",
        math(String.raw`a : \mathcal{I}_M \to \mathbb{R}`),
        " について、",
        math(String.raw`\mathcal{I}_M`),
        " の上の有限和 ",
        math(String.raw`\sum_{I\in\mathcal{I}_M} a(I) \in \mathbb{R}`),
        " を",
      ]),
      displayMath(
        String.raw`\sum_{I\in\mathcal{I}_M} a(I) := \sum_{k=1}^{2^M} a\bigl(\nu^{-1}(k)\bigr)`,
      ),
      paragraph([
        "と定める。右辺は ",
        ref("def_finite_sum_of_real_numbers"),
        " の有限和である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-25（Lean の点検の直し、状態台帳の行「有限和と有限集合の記号」の六単位目の二つ目）: def_finite_sum_of_complex_numbers_over_multi_indices と同じく、実数の値の和を定義のブロックにした。",
      ],
    },
  },
  {
    id: "linear_space_general_000_claim_finite_sum_of_complex_numbers_in_consecutive_pairs",
    kind: "claim",
    title: { text: "複素数の偶数個の有限和は、隣り合う二項の和の有限和に等しい" },
    labels: ["finite_sum_of_complex_numbers_in_consecutive_pairs"],
    lean: ["Ising2D.finite_sum_of_complex_numbers_in_consecutive_pairs"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 0}`),
        "、",
        math(String.raw`z_1,\dots,z_{2n} \in \mathbb{C}`),
        " とする。有限和は ",
        ref("def_finite_sum_of_complex_numbers"),
        "、和は ",
        ref("definition_of_cc"),
        " の和による。このとき",
      ]),
      displayMath(String.raw`\sum_{j=1}^{2n} z_j = \sum_{k=1}^{n} \bigl(z_{2k-1} + z_{2k}\bigr)`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([math(String.raw`n = 0`), " のとき"]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{0} z_j
&= 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ \text{の}\ \textstyle\sum_{j=1}^{0} z_j := 0_{\mathbb{C}}\bigr)\\
&= \sum_{k=1}^{0} \bigl(z_{2k-1} + z_{2k}\bigr)
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ \text{の}\ \textstyle\sum_{j=1}^{0} z_j := 0_{\mathbb{C}}\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        " は ",
        math(String.raw`n`),
        " についての帰納法で示す。",
        math(String.raw`n = 1`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{2} z_j
&= \Bigl(\sum_{j=1}^{1} z_j\Bigr) + z_2
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ \text{の帰納の式}\ (m \to 1)\bigr)\\
&= z_1 + z_2
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ \text{の}\ \textstyle\sum_{j=1}^{1} z_j := z_1\bigr)\\
&= \sum_{k=1}^{1} \bigl(z_{2k-1} + z_{2k}\bigr)
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ \text{の}\ \textstyle\sum_{j=1}^{1} z_j := z_1\ \text{を右辺から左辺へ}\ (k = 1\ \text{の項は}\ z_1 + z_2)\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        " で成り立つと仮定し、",
        math(String.raw`z_1,\dots,z_{2n+2} \in \mathbb{C}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{2(n+1)} z_j
&= \sum_{j=1}^{2n+2} z_j
&&\bigl(\because\ \mathbb{Z}\ \text{の分配律}\ 2(n+1) = 2n + 2\bigr)\\
&= \Bigl(\sum_{j=1}^{2n+1} z_j\Bigr) + z_{2n+2}
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ \text{の帰納の式}\ (m \to 2n+1)\bigr)\\
&= \Bigl(\Bigl(\sum_{j=1}^{2n} z_j\Bigr) + z_{2n+1}\Bigr) + z_{2n+2}
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ \text{の帰納の式}\ (m \to 2n)\bigr)\\
&= \Bigl(\sum_{j=1}^{2n} z_j\Bigr) + \bigl(z_{2n+1} + z_{2n+2}\bigr)
&&\bigl(\because\ \blkref{definition_of_cc}\ \text{の和は成分ごとの}\ \mathbb{R}\ \text{の和なので、}\blkref{set_and_algebra_notation}\ \text{の加法の結合律を二つの成分へ同時適用}\bigr)\\
&= \Bigl(\sum_{k=1}^{n} \bigl(z_{2k-1} + z_{2k}\bigr)\Bigr) + \bigl(z_{2n+1} + z_{2n+2}\bigr)
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&= \Bigl(\sum_{k=1}^{n} \bigl(z_{2k-1} + z_{2k}\bigr)\Bigr) + \bigl(z_{2(n+1)-1} + z_{2(n+1)}\bigr)
&&\bigl(\because\ \mathbb{Z}\ \text{の分配律}\ 2(n+1) - 1 = 2n + 1,\ 2(n+1) = 2n + 2\bigr)\\
&= \sum_{k=1}^{n+1} \bigl(z_{2k-1} + z_{2k}\bigr)
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ \text{の帰納の式}\ (m \to n)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-25（Lean の点検の直し、状態台帳の行「有限和と有限集合の記号」の六単位目の三つ目）: 原文（Typst）に対応ブロックは無い。finite_sum_over_multi_indices_split_by_last_component が、𝓘_{M+1} の上の和を ν^{-1} で開いた {1,…,2^{M+1}} の上の和を、最後の成分が 1 の項と 2 の項の組へまとめる段を引けるよう足した。",
      ],
    },
  },
  {
    id: "linear_space_general_000_claim_finite_sum_over_multi_indices_split_by_last_component",
    kind: "claim",
    title: { text: "多重添字の集合の上の有限和を、最後の成分で分ける" },
    labels: ["finite_sum_over_multi_indices_split_by_last_component"],
    lean: ["Ising2D.finite_sum_over_multi_indices_split_by_last_component"],
    statement: [
      paragraph([
        math(String.raw`M \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        ref("def_kronecker"),
        " の ",
        math(String.raw`\mathcal{I}_M`),
        "・",
        math(String.raw`\mathcal{I}_{M+1}`),
        " を用いる。",
        math(String.raw`K = (t_1,\dots,t_M) \in \mathcal{I}_M`),
        " と ",
        math(String.raw`t \in \{1,2\}`),
        " について、",
        math(String.raw`(K,t) := (t_1,\dots,t_M,t) \in \mathcal{I}_{M+1}`),
        " と書く。写像 ",
        math(String.raw`a : \mathcal{I}_{M+1} \to \mathbb{C}`),
        " について",
      ]),
      displayMath(String.raw`\sum_{I\in\mathcal{I}_{M+1}} a(I) = \sum_{t=1}^{2}\ \sum_{K\in\mathcal{I}_M} a(K,t)`),
      paragraph([
        "が成り立つ。左辺と内側の和は ",
        ref("def_finite_sum_of_complex_numbers_over_multi_indices"),
        "、外側の和は ",
        ref("def_finite_sum_of_complex_numbers"),
        " の有限和である。",
      ]),
    ],
    proof: [
      paragraph([
        "準備として、",
        math(String.raw`K = (t_1,\dots,t_M) \in \mathcal{I}_M`),
        " と ",
        math(String.raw`t \in \{1,2\}`),
        " について ",
        math(String.raw`\nu(K,t) = 2(\nu(K) - 1) + t`),
        " を示す（左辺の ",
        math(String.raw`\nu`),
        " は ",
        math(String.raw`\mathcal{I}_{M+1}`),
        " の上の、右辺の ",
        math(String.raw`\nu`),
        " は ",
        math(String.raw`\mathcal{I}_M`),
        " の上の ",
        ref("def_kronecker"),
        " の番号付けであり、計算は ",
        math(String.raw`\mathbb{Z}`),
        " の中で行う）。",
        math(String.raw`(s_1,\dots,s_{M+1}) := (K,t)`),
        " とおく。",
      ]),
      displayMath(String.raw`\begin{aligned}
\nu(K,t)
&= 1 + \sum_{k=1}^{M+1} (s_k - 1)\,2^{M+1-k}
&&\bigl(\because\ \blkref{def_kronecker}\ \text{の}\ \nu\ (M \to M+1)\bigr)\\
&= 1 + \Bigl(\sum_{k=1}^{M} (t_k - 1)\,2^{M+1-k}\Bigr) + (t - 1)\,2^{0}
&&\bigl(\because\ \text{和の最後の項}\ k = M+1\ \text{を分ける}\ (s_k = t_k\ (k \le M),\ s_{M+1} = t)\bigr)\\
&= 1 + \Bigl(\sum_{k=1}^{M} (t_k - 1)\,\bigl(2^{M-k}\,2\bigr)\Bigr) + (t - 1)\,1
&&\bigl(\because\ \blkref{def_power_of_integer}\ \text{の}\ a^{m+1} := a^m a\ (m \to M-k)\ \text{と}\ a^0 := 1_{\mathbb{Z}}\bigr)\\
&= 1 + 2\Bigl(\sum_{k=1}^{M} (t_k - 1)\,2^{M-k}\Bigr) + (t - 1)
&&\bigl(\because\ \text{和の各項から共通の因子 } 2 \text{ をくくり出す}\ (\mathbb{Z}\ \text{の乗法の結合律・可換律と分配律を}\ M\ \text{項へ})\ \text{と}\ (t-1)\,1 = t-1\bigr)\\
&= 1 + 2\bigl(\nu(K) - 1\bigr) + (t - 1)
&&\bigl(\because\ \blkref{def_kronecker}\ \text{の}\ \nu\bigr)\\
&= 2\bigl(\nu(K) - 1\bigr) + t
&&\bigl(\because\ \mathbb{Z}\ \text{の加法の結合律と交換律}\bigr)
\end{aligned}`),
      paragraph([
        "次に、",
        math(String.raw`k \in \{1,\dots,2^M\}`),
        " と ",
        math(String.raw`t \in \{1,2\}`),
        " について ",
        math(String.raw`\nu^{-1}\bigl(2(k-1)+t\bigr) = \bigl(\nu^{-1}(k),t\bigr)`),
        " を示す（左辺の ",
        math(String.raw`\nu^{-1}`),
        " は ",
        math(String.raw`\mathcal{I}_{M+1}`),
        " の、右辺の ",
        math(String.raw`\nu^{-1}`),
        " は ",
        math(String.raw`\mathcal{I}_M`),
        " の ",
        ref("def_inverse_of_kronecker_numbering"),
        " の逆写像）。上の準備より",
      ]),
      displayMath(String.raw`\begin{aligned}
\nu\bigl(\nu^{-1}(k),t\bigr)
&= 2\bigl(\nu(\nu^{-1}(k)) - 1\bigr) + t
&&\bigl(\because\ \text{上の準備}\ (K \to \nu^{-1}(k))\bigr)\\
&= 2(k-1) + t
&&\bigl(\because\ \blkref{def_inverse_of_kronecker_numbering}\ \text{の}\ \nu(\nu^{-1}(k)) = k\bigr)
\end{aligned}`),
      paragraph([
        "であり、",
        math(String.raw`\nu\ (M \to M+1)`),
        " の値なので ",
        math(String.raw`2(k-1)+t \in \{1,\dots,2^{M+1}\}`),
        " である。",
        ref("def_inverse_of_kronecker_numbering"),
        " （",
        math(String.raw`M \to M+1`),
        "）より ",
        math(String.raw`\nu(I) = 2(k-1)+t`),
        " を満たす ",
        math(String.raw`I \in \mathcal{I}_{M+1}`),
        " はただ一つで、それが ",
        math(String.raw`\nu^{-1}\bigl(2(k-1)+t\bigr)`),
        " だから、",
        math(String.raw`\nu^{-1}\bigl(2(k-1)+t\bigr) = \bigl(\nu^{-1}(k),t\bigr)`),
        " である。以上の準備のもとで",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{I\in\mathcal{I}_{M+1}} a(I)
&= \sum_{j=1}^{2^{M+1}} a\bigl(\nu^{-1}(j)\bigr)
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers_over_multi_indices}\ (M \to M+1)\bigr)\\
&= \sum_{j=1}^{2 \cdot 2^{M}} a\bigl(\nu^{-1}(j)\bigr)
&&\bigl(\because\ \blkref{def_power_of_integer}\ \text{の}\ a^{m+1} := a^m a\ (a \to 2_{\mathbb{Z}},\ m \to M)\ \text{と}\ \mathbb{Z}\ \text{の乗法の可換律}\bigr)\\
&= \sum_{k=1}^{2^{M}} \Bigl(a\bigl(\nu^{-1}(2k-1)\bigr) + a\bigl(\nu^{-1}(2k)\bigr)\Bigr)
&&\bigl(\because\ \blkref{finite_sum_of_complex_numbers_in_consecutive_pairs}\ (n \to 2^M,\ z_j \to a(\nu^{-1}(j)))\bigr)\\
&= \sum_{k=1}^{2^{M}} \Bigl(a\bigl(\nu^{-1}(2(k-1)+1)\bigr) + a\bigl(\nu^{-1}(2(k-1)+2)\bigr)\Bigr)
&&\bigl(\because\ \mathbb{Z}\ \text{の分配律}\ 2k - 1 = 2(k-1) + 1,\ 2k = 2(k-1) + 2\ \text{を全ての}\ k\ \text{へ同時適用}\bigr)\\
&= \sum_{k=1}^{2^{M}} \Bigl(a\bigl(\nu^{-1}(k),1\bigr) + a\bigl(\nu^{-1}(k),2\bigr)\Bigr)
&&\bigl(\because\ \text{上の準備}\ \nu^{-1}(2(k-1)+t) = (\nu^{-1}(k),t)\ \text{を}\ t = 1, 2\ \text{と全ての}\ k\ \text{へ同時適用}\bigr)\\
&= \Bigl(\sum_{k=1}^{2^{M}} a\bigl(\nu^{-1}(k),1\bigr)\Bigr) + \Bigl(\sum_{k=1}^{2^{M}} a\bigl(\nu^{-1}(k),2\bigr)\Bigr)
&&\bigl(\because\ \blkref{finite_sum_of_complex_sums}\ (n \to 2^M)\bigr)\\
&= \Bigl(\sum_{K\in\mathcal{I}_M} a(K,1)\Bigr) + \Bigl(\sum_{K\in\mathcal{I}_M} a(K,2)\Bigr)
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers_over_multi_indices}\ (K \mapsto a(K,1);\ K \mapsto a(K,2))\ \text{を右辺から左辺へ 2 か所同時適用}\bigr)\\
&= \Bigl(\sum_{t=1}^{1}\ \sum_{K\in\mathcal{I}_M} a(K,t)\Bigr) + \sum_{K\in\mathcal{I}_M} a(K,2)
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ \text{の}\ \textstyle\sum_{j=1}^{1} z_j := z_1\ \text{を右辺から左辺へ}\bigr)\\
&= \sum_{t=1}^{2}\ \sum_{K\in\mathcal{I}_M} a(K,t)
&&\bigl(\because\ \blkref{def_finite_sum_of_complex_numbers}\ \text{の帰納の式}\ (m \to 1)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-25（Lean の点検の直し、状態台帳の行「有限和と有限集合の記号」の六単位目の三つ目）: 原文（Typst）に対応ブロックは無い。kronecker_product_rule の証明の準備が「最後の成分 t_{M+1} = t で場合分けした有限和の分割」と名前だけで根拠にしていた段を、def_finite_sum_of_complex_numbers_over_multi_indices（ν^{-1} で定めた和）から導く主張として立てた。",
      ],
    },
  },
  {
    id: "linear_space_general_000b_claim_kronecker_product_rule",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "クロネッカー積の積の規則（各因子ごとの積になること）" },
    labels: ["kronecker_product_rule"],
    lean: ["Ising2D.kronecker_product_rule_mulVec", "Ising2D.sum_over_multi_index_of_product_eq_product_of_sums"],
    statement: [
      paragraph([
        ref("def_kronecker"),
        " の記号のもと、",
        math(String.raw`A_1,\dots,A_M,B_1,\dots,B_M \in \mathrm{Mat}(2,\mathbb{C})`),
        "、",
        math(String.raw`v_1,\dots,v_M \in \mathbb{C}^2`),
        " について次が成り立つ。",
      ]),
      list([
        [
          "(1) ",
          math(
            String.raw`\left(A_1\boxtimes\cdots\boxtimes A_M\right)\left(B_1\boxtimes\cdots\boxtimes B_M\right)
= (A_1B_1)\boxtimes\cdots\boxtimes(A_MB_M)`,
          ),
          "（左辺は ",
          math(String.raw`2^M`),
          " 次の行列の積、右辺の各 ",
          math(String.raw`A_kB_k`),
          " は ",
          math(String.raw`2`),
          " 次の行列の積）。",
        ],
        [
          "(2) ",
          math(
            String.raw`I_{\mathrm{Mat}(2,\mathbb{C})}\boxtimes\cdots\boxtimes I_{\mathrm{Mat}(2,\mathbb{C})}
= I_{\mathrm{Mat}(2^M,\mathbb{C})}`,
          ),
          "。",
        ],
        [
          "(3) ",
          math(
            String.raw`\left(A_1\boxtimes\cdots\boxtimes A_M\right)\left(v_1\boxtimes\cdots\boxtimes v_M\right)
= (A_1v_1)\boxtimes\cdots\boxtimes(A_Mv_M)`,
          ),
          "。",
        ],
      ]),
    ],
    proof: [
      paragraph(["行列積と列ベクトルへの作用は ", ref("mat_mult"), " に従い、複素数の結合律・可換律・分配律は ", ref("complex_numbers_form_a_field"), " を用いる。"]),
      paragraph([
        "多重添字についての和を、各因子ごとの和の積へ直すこと。",
        math(String.raw`M\in\mathbb{Z}_{\ge 1}`),
        " と、各 ",
        math(String.raw`k\in\{1,\dots,M\}`),
        " ごとに与えられた複素数 ",
        math(String.raw`c_k(1),c_k(2)\in\mathbb{C}`),
        " について",
      ]),
      displayMath(
        String.raw`\sum_{K\in\mathcal{I}_M}\ \prod_{k=1}^{M}c_k(t_k)
= \prod_{k=1}^{M}\left(\sum_{t=1}^{2}c_k(t)\right)
\qquad (K=(t_1,\dots,t_M))`,
      ),
      paragraph([
        "が成り立つ（左辺の和は ",
        ref("def_finite_sum_of_complex_numbers_over_multi_indices"),
        " の和）。",
        math(String.raw`M`),
        " についての帰納法で示す。",
        math(String.raw`M=1`),
        " のときは両辺とも ",
        math(String.raw`c_1(1)+c_1(2)`),
        "。",
        math(String.raw`M`),
        " で成り立つとすると、",
        math(String.raw`K=(t_1,\dots,t_M)\in\mathcal{I}_M,\ t\in\{1,2\}`),
        " について ",
        math(String.raw`(K,t)=(t_1,\dots,t_M,t)\in\mathcal{I}_{M+1}`),
        "（",
        ref("finite_sum_over_multi_indices_split_by_last_component"),
        " の記法）と書き、",
        math(String.raw`(s_1,\dots,s_{M+1}) := (K,t)`),
        " とおいて",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\sum_{(t_1,\dots,t_{M+1})\in\mathcal{I}_{M+1}}\prod_{k=1}^{M+1}c_k(t_k)
&= \sum_{t=1}^{2}\sum_{K\in\mathcal{I}_M}\prod_{k=1}^{M+1}c_k(s_k)
   &&(\because \blkref{finite_sum_over_multi_indices_split_by_last_component}\ (a(I) \to \textstyle\prod_{k=1}^{M+1}c_k(i_k),\ I=(i_1,\dots,i_{M+1}))) \\
&= \sum_{t=1}^{2}\sum_{K\in\mathcal{I}_M}\left(\prod_{k=1}^{M}c_k(t_k)\right)c_{M+1}(t)
   &&(\because \blkref{def_finite_product_of_complex_numbers} \text{ の帰納の式}\ (m \to M)\ \text{を全ての } K, t \text{ へ同時適用。} s_k = t_k\ (k \le M),\ s_{M+1} = t) \\
&= \left(\sum_{K\in\mathcal{I}_M}\prod_{k=1}^{M}c_k(t_k)\right)\left(\sum_{t=1}^{2}c_{M+1}(t)\right)
   &&(\because \text{分配律}) \\
&= \left(\prod_{k=1}^{M}\left(\sum_{s=1}^{2}c_k(s)\right)\right)\left(\sum_{t=1}^{2}c_{M+1}(t)\right)
   &&(\because \text{帰納法の仮定}) \\
&= \prod_{k=1}^{M+1}\left(\sum_{t=1}^{2}c_k(t)\right)
   &&(\because \text{有限積の最後の因子を戻した（積の定義）})
\end{aligned}`,
      ),
      paragraph([
        "(1) の証明。",
        math(String.raw`I=(i_1,\dots,i_M),\ L=(l_1,\dots,l_M)\in\mathcal{I}_M`),
        " を任意に取る。行列の積の定義と、",
        ref("def_kronecker"),
        " の ",
        math(String.raw`\nu`),
        " が全単射であること（和の変数 ",
        math(String.raw`p\in\{1,\dots,2^M\}`),
        " を ",
        math(String.raw`p=\nu(K),\ K=(t_1,\dots,t_M)\in\mathcal{I}_M`),
        " と書き換えてよい）より、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left(\left(A_1\boxtimes\cdots\boxtimes A_M\right)\left(B_1\boxtimes\cdots\boxtimes B_M\right)\right)_{\nu(I),\nu(L)}
&= \sum_{p=1}^{2^M}
\left(A_1\boxtimes\cdots\boxtimes A_M\right)_{\nu(I),p}
\left(B_1\boxtimes\cdots\boxtimes B_M\right)_{p,\nu(L)}
   &&(\because \text{行列の積の定義}) \\
&= \sum_{K\in\mathcal{I}_M}
\left(\prod_{k=1}^{M}(A_k)_{i_kt_k}\right)\left(\prod_{k=1}^{M}(B_k)_{t_kl_k}\right)
   &&(\because \nu \text{ は全単射、} \boxtimes \text{ の定義}) \\
&= \sum_{K\in\mathcal{I}_M}\prod_{k=1}^{M}\left((A_k)_{i_kt_k}(B_k)_{t_kl_k}\right)
   &&(\because \text{複素数の積の可換律・結合律}) \\
&= \prod_{k=1}^{M}\left(\sum_{t=1}^{2}(A_k)_{i_kt}(B_k)_{tl_k}\right)
   &&(\because \text{多重添字の和を各因子ごとの和の積へ直す段を } c_k(t)=(A_k)_{i_kt}(B_k)_{tl_k} \text{ に適用}) \\
&= \prod_{k=1}^{M}(A_kB_k)_{i_kl_k}
   &&(\because \text{行列の積の定義}) \\
&= \left((A_1B_1)\boxtimes\cdots\boxtimes(A_MB_M)\right)_{\nu(I),\nu(L)}
   &&(\because \boxtimes \text{ の定義})
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`\nu`),
        " は全単射だから、これで両辺のすべての成分が一致することが示された。",
      ]),
      paragraph([
        "(2) の証明。",
        math(String.raw`I=(i_1,\dots,i_M),\ J=(j_1,\dots,j_M)\in\mathcal{I}_M`),
        " を任意に取る。単位行列の成分は ",
        math(String.raw`\left(I_{\mathrm{Mat}(2,\mathbb{C})}\right)_{ij}=\delta_{ij}`),
        "（",
        math(String.raw`i=j`),
        " のとき ",
        math(String.raw`1`),
        "、そうでなければ ",
        math(String.raw`0`),
        "）である。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left(I_{\mathrm{Mat}(2,\mathbb{C})}\boxtimes\cdots\boxtimes I_{\mathrm{Mat}(2,\mathbb{C})}\right)_{\nu(I),\nu(J)}
&= \prod_{k=1}^{M}\delta_{i_kj_k}
   &&(\because \boxtimes \text{ の定義と単位行列の成分}) \\
&= \begin{cases}1 & (I=J)\\ 0 & (I\neq J)\end{cases}
   &&(\because \text{積が } 1 \text{ になるのは全ての } k \text{ で } i_k=j_k \text{、すなわち } I=J \text{ のときに限り、そうでなければ因子に } 0 \text{ が現れる}) \\
&= \left(I_{\mathrm{Mat}(2^M,\mathbb{C})}\right)_{\nu(I),\nu(J)}
   &&(\because \nu \text{ は単射なので } I=J \iff \nu(I)=\nu(J) \text{、および単位行列の成分})
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`\nu`),
        " は全単射だから、これで両辺のすべての成分が一致することが示された。",
      ]),
      paragraph([
        "(3) の証明。(1) と同じ計算を、第 2 の因子を数ベクトルに置き換えて行う。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left(\left(A_1\boxtimes\cdots\boxtimes A_M\right)\left(v_1\boxtimes\cdots\boxtimes v_M\right)\right)_{\nu(I)}
&= \sum_{p=1}^{2^M}\left(A_1\boxtimes\cdots\boxtimes A_M\right)_{\nu(I),p}
\left(v_1\boxtimes\cdots\boxtimes v_M\right)_{p}
   &&(\because \text{行列と数ベクトルの積の定義}) \\
&= \sum_{K\in\mathcal{I}_M}
\left(\prod_{k=1}^{M}(A_k)_{i_kt_k}\right)\left(\prod_{k=1}^{M}(v_k)_{t_k}\right)
   &&(\because \nu \text{ は全単射、} \boxtimes \text{ の定義}) \\
&= \sum_{K\in\mathcal{I}_M}\prod_{k=1}^{M}\left((A_k)_{i_kt_k}(v_k)_{t_k}\right)
   &&(\because \text{複素数の積の可換律・結合律}) \\
&= \prod_{k=1}^{M}\left(\sum_{t=1}^{2}(A_k)_{i_kt}(v_k)_{t}\right)
   &&(\because \text{多重添字の和を各因子ごとの和の積へ直す段を } c_k(t)=(A_k)_{i_kt}(v_k)_{t} \text{ に適用}) \\
&= \prod_{k=1}^{M}(A_kv_k)_{i_k}
   &&(\because \text{行列と数ベクトルの積の定義}) \\
&= \left((A_1v_1)\boxtimes\cdots\boxtimes(A_Mv_M)\right)_{\nu(I)}
   &&(\because \boxtimes \text{ の定義})
\end{aligned}`,
      ),
    ],
    conversion: {
      status: "added",
      notes: [
        "原文（Typst）に対応ブロックは無い。「テンソル積上の積は各因子ごとの積」という規則は" +
          "004 章以降の証明で繰り返し根拠として使われているのに、定義も証明も本文に無かった" +
          "（goal-alignment-audit の A-3）。クロネッカー積として定義したことで、成分計算で証明できる" +
          "主張になったのでここに置いた。",
        "2026-11-25（Lean の点検の直し、状態台帳の行「有限和と有限集合の記号」の六単位目の三つ目）: 準備の左辺の和 Σ_{K∈𝓘_M} に def_finite_sum_of_complex_numbers_over_multi_indices を引いた。M → M+1 の 1 行目「最後の成分 t_{M+1}=t で場合分けした有限和の分割」を、finite_sum_over_multi_indices_split_by_last_component の適用と、def_finite_product_of_complex_numbers の帰納の式で最後の因子を分ける段の 2 行に割った。主張は変えていない。",
        "2026-08-10: 式変形の書き方の統一。2 箇所を直した。準備（多重添字の和を各因子ごとの" +
          "和の積へ直す段）の鎖の最終行に根拠が無かったので (∵ …) を付けた。" +
          "(3) の鎖は、1 行で 2 つの定理を同時に適用していた段（ν が全単射であることと ⊠ の定義で" +
          "書き換える段に、複素数の積の可換律・結合律による並べ替えを混ぜていた）を 2 段へ割り、" +
          "さらに最後の行が 1 行に 2 つの等号を並べて根拠を 1 つも書いていなかったので" +
          "2 段へ割って各行に (∵ …) を置いた（(1) の鎖と同じ形になった）。" +
          "段は増えており、減った段は無い。主張も証明の筋も変えていない。",
      ],
    },
  },
  {
    id: "linear_space_general_000c_claim_kronecker_multilinear",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "クロネッカー積の各因子についての線型性" },
    labels: ["kronecker_multilinear"],
    lean: ["Ising2D.siteProd_update_sum_smul", "Ising2D.siteProd_update_sum_smul_apply", "Ising2D.siteProd_update_smul", "Ising2D.vecKron_update_sum_smul", "Ising2D.vecKron_update_sum_smul_apply", "Ising2D.vecKron_update_smul"],
    statement: [
      paragraph([
        ref("def_kronecker"),
        " の記号のもと、",
        math(String.raw`j\in\{1,\dots,M\}`),
        " を固定し、",
        math(String.raw`A_1,\dots,A_M \in \mathrm{Mat}(2,\mathbb{C})`),
        "、",
        math(String.raw`r\in\mathbb{Z}_{\ge 1}`),
        "、",
        math(String.raw`c_1,\dots,c_r\in\mathbb{C}`),
        "、",
        math(String.raw`B_1,\dots,B_r\in\mathrm{Mat}(2,\mathbb{C})`),
        " とする。第 ",
        math(String.raw`j`),
        " 因子が ",
        math(String.raw`A_j=\sum_{a=1}^{r}c_aB_a`),
        " と書けているとき、",
      ]),
      displayMath(
        String.raw`A_1\boxtimes\cdots\boxtimes\overbrace{\left(\sum_{a=1}^{r}c_aB_a\right)}^{j\text{ 番目}}\boxtimes\cdots\boxtimes A_M
= \sum_{a=1}^{r}c_a\left(A_1\boxtimes\cdots\boxtimes\overbrace{B_a}^{j\text{ 番目}}\boxtimes\cdots\boxtimes A_M\right)`,
      ),
      paragraph([
        "が成り立つ。特に ",
        math(String.raw`r=1`),
        " として、",
        math(String.raw`c\in\mathbb{C}`),
        " について",
      ]),
      displayMath(
        String.raw`A_1\boxtimes\cdots\boxtimes\overbrace{(c\,A_j)}^{j\text{ 番目}}\boxtimes\cdots\boxtimes A_M
= c\left(A_1\boxtimes\cdots\boxtimes A_M\right)`,
      ),
      paragraph([
        "である。数ベクトルのクロネッカー積についても、",
        math(String.raw`\mathbb{C}^2`),
        " の元を同じ形に分解したとき同じ等式が成り立つ。",
      ]),
    ],
    proof: [
      paragraph(["成分の複素数の演算には ", ref("complex_numbers_form_a_field"), " の結合律・可換律・分配律を用いる。"]),
      paragraph([
        "準備。",
        math(String.raw`I=(i_1,\dots,i_M),\ J=(j_1,\dots,j_M)\in\mathcal{I}_M`),
        " を任意に取り、両辺の ",
        math(String.raw`(\nu(I),\nu(J))`),
        " 成分を比べる。以下で ",
        math(String.raw`\prod_{k\neq j}(A_k)_{i_kj_k}`),
        " は ",
        math(String.raw`k\in\{1,\dots,M\}\setminus\{j\}`),
        " についての積を表す。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left(A_1\boxtimes\cdots\boxtimes\left(\sum_{a=1}^{r}c_aB_a\right)\boxtimes\cdots\boxtimes A_M\right)_{\nu(I),\nu(J)}
&= \left(\prod_{k\neq j}(A_k)_{i_kj_k}\right)\left(\sum_{a=1}^{r}c_aB_a\right)_{i_jj_j}
&&(\because \boxtimes \text{ の定義}) \\
&= \left(\prod_{k\neq j}(A_k)_{i_kj_k}\right)\left(\sum_{a=1}^{r}c_a(B_a)_{i_jj_j}\right)
&&(\because \text{行列の和・スカラー倍は成分ごとの演算}) \\
&= \sum_{a=1}^{r}c_a\left(\prod_{k\neq j}(A_k)_{i_kj_k}\right)(B_a)_{i_jj_j}
&&(\because \text{複素数の分配律}) \\
&= \sum_{a=1}^{r}c_a\left(A_1\boxtimes\cdots\boxtimes B_a\boxtimes\cdots\boxtimes A_M\right)_{\nu(I),\nu(J)}
&&(\because \boxtimes \text{ の定義}) \\
&= \left(\sum_{a=1}^{r}c_a\left(A_1\boxtimes\cdots\boxtimes B_a\boxtimes\cdots\boxtimes A_M\right)\right)_{\nu(I),\nu(J)}
&&(\because \text{行列の和・スカラー倍は成分ごとの演算})
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`\nu`),
        " は全単射だから、すべての成分が一致し両辺は等しい。",
        math(String.raw`r=1,\ c_1=c,\ B_1=A_j`),
        " とすればスカラーを前に出す式を得る。数ベクトルの場合は、上の計算で ",
        math(String.raw`(A_k)_{i_kj_k}`),
        " を ",
        math(String.raw`(v_k)_{i_k}`),
        " に置き換えれば同じ議論がそのまま通用する。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "原文（Typst）に対応ブロックは無い。「テンソル積の各因子についての C-線型性」" +
          "（スカラーを前に出す・和で展開する）は 004 章以降で繰り返し根拠として使われているのに、" +
          "定義も証明も本文に無かった（goal-alignment-audit の A-3）。",
        "2026-08-10: 式変形の書き方の統一。第 1 段が「⊠ の定義」と「行列の和・スカラー倍は" +
          "成分ごとの演算」の 2 つを同時に適用していたので 2 段に割った（一ステップ一定理）。" +
          "式変形の前に置かれていた成分の分解の式は、鎖の中の 1 段になったので準備から外し、" +
          "式変形の後ろにあった記法の断り（∏_{k≠j} の意味）は準備へ移した。" +
          "段は増えており、減った段は無い。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_matrix_transpose",
    kind: "definition",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "行列の転置" },
    labels: ["def_matrix_transpose"],
    lean: ["Ising2D.matrix_transpose_apply", "Ising2D.matrix_conf_transpose_apply"],
    statement: [
      paragraph([
        math(String.raw`m,n \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）とする。",
        math(String.raw`B`),
        " の転置 ",
        math(String.raw`B^\top \in \mathrm{Mat}(n,m,\mathbb{C})`),
        " を、成分ごとに",
      ]),
      displayMath(String.raw`\left(B^\top\right)_{pq} := B_{qp}
\qquad (p \in \{1,\dots,n\},\ q \in \{1,\dots,m\})`),
      paragraph([
        "で定める。右辺は ",
        math(String.raw`B`),
        " の ",
        math(String.raw`(q,p)`),
        " 成分であり、",
        math(String.raw`q \in \{1,\dots,m\}`),
        "、",
        math(String.raw`p \in \{1,\dots,n\}`),
        " だから定まっている。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 原文（Typst）に対応ブロックは無い。クロネッカー積の転置の主張（kronecker_transpose）が" +
          "主張の中で 2^M 次の行列の転置を定め、証明では 2 次の行列の転置の定義を根拠にしていたが、" +
          "転置を定めるブロックが本文に無かった。1 ブロック 1 主張に従い、定義をこのブロックへ切り出した。",
      ],
    },
  },
  {
    id: "linear_space_general_000d_claim_kronecker_transpose",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "クロネッカー積の転置（因子ごとの転置になること）" },
    labels: ["kronecker_transpose"],
    lean: ["Ising2D.siteProd_transpose", "Ising2D.siteProd_transpose_apply"],
    statement: [
      paragraph([
        ref("def_kronecker"),
        " の記号のもと、",
        math(String.raw`A_1,\dots,A_M \in \mathrm{Mat}(2,\mathbb{C})`),
        " について、",
        ref("def_matrix_transpose"),
        " の転置に関して",
      ]),
      displayMath(
        String.raw`\left(A_1\boxtimes\cdots\boxtimes A_M\right)^\top
= A_1^\top\boxtimes\cdots\boxtimes A_M^\top`,
      ),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`I=(i_1,\dots,i_M),\ J=(j_1,\dots,j_M)\in\mathcal{I}_M`),
        " を任意に取り、両辺の ",
        math(String.raw`(\nu(I),\nu(J))`),
        " 成分を比べる。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left(\left(A_1\boxtimes\cdots\boxtimes A_M\right)^\top\right)_{\nu(I),\nu(J)}
&= \left(A_1\boxtimes\cdots\boxtimes A_M\right)_{\nu(J),\nu(I)}
&&(\because \blkref{def_matrix_transpose} \text{ で } m=n=2^M) \\
&= \prod_{k=1}^{M}(A_k)_{j_ki_k}
&&(\because \blkref{def_kronecker} \text{ を } A_1,\dots,A_M \text{ に適用}) \\
&= \prod_{k=1}^{M}\left(A_k^\top\right)_{i_kj_k}
&&(\because \blkref{def_matrix_transpose} \text{ で } m=n=2 \text{ を各 } k \text{ に適用}) \\
&= \left(A_1^\top\boxtimes\cdots\boxtimes A_M^\top\right)_{\nu(I),\nu(J)}
&&(\because \blkref{def_kronecker} \text{ を } A_1^\top,\dots,A_M^\top \text{（} \blkref{def_matrix_transpose} \text{ により } \mathrm{Mat}(2,\mathbb{C}) \text{ の元）に適用})
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`\nu`),
        " は ",
        ref("def_kronecker"),
        " により全単射であり、",
        math(String.raw`\{1,\dots,2^M\}`),
        " のどの成分の番号も ",
        math(String.raw`\nu(I)`),
        " の形に書けるので、これで両辺のすべての成分が一致することが示された。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "原文（Typst）に対応ブロックは無い。009 章（V の固有値）の実対称性の議論が" +
          "「テンソル積の転置は因子ごとの転置になる」を根拠なしに使っていたので、" +
          "クロネッカー積の成分の定義から証明できる主張としてここに置いた。",
        "式変形の書き方の統一（2026-08-10）。鎖と行末の (∵ …) は既にあったが、" +
          "引いたブロックへのラベル参照が無く、(∵ ⊠ の定義) がどのブロックを指すかが" +
          "式の中からは辿れなかった。式の直後に参照を置いた。" +
          "あわせて、最後の段が「ν は全単射だから」とだけ述べていたところを、" +
          "全単射性がどこで定めたものかと、そこから成分の番号がすべて尽くされることを書いた。" +
          "式変形の段は 1 つも増減しておらず、主張と証明の中身は変えていない。",
        "2026-09-01 の式変形統一で、四段の根拠を行中の \\quad (\\because …) から" +
          "行末の根拠列（aligned の &&）へ揃えた。式変形・根拠・段数・参照は変えていない。",
        "2026-11-01: 主張の中で定めていた 2^M 次の行列の転置と、証明が根拠にしていた 2 次の行列の転置を、" +
          "新しい定義 def_matrix_transpose（m 行 n 列の行列の転置）へ切り出し、第一行と第三行の根拠をそれへの参照にした。第二行と第四行の根拠に、定義をどの行列へ適用したかを書いた。" +
          "式変形の段と主張の中身は変えていない。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_transpose_of_matrix_sum",
    kind: "claim",
    title: { text: "行列の和の転置は転置の和" },
    labels: ["transpose_of_matrix_sum"],
    lean: ["Ising2D.matrix_transpose_add", "Ising2D.matrix_transpose_add_apply"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）とする。和は ",
        ref("def_matrix_sum"),
        "、転置は ",
        ref("def_matrix_transpose"),
        " による。このとき",
      ]),
      displayMath(String.raw`(A + B)^\top = A^\top + B^\top`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(n,m,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`p \in \{1,\dots,n\}`),
        "、",
        math(String.raw`q \in \{1,\dots,m\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl((A + B)^\top\bigr)_{pq}
&= (A + B)_{qp}
&&\bigl(\because\ \blkref{def_matrix_transpose}\ (B \to A + B)\bigr)\\
&= A_{qp} + B_{qp}
&&\bigl(\because\ \blkref{def_matrix_sum}\ (i \to q,\ j \to p)\bigr)\\
&= \left(A^\top\right)_{pq} + \left(B^\top\right)_{pq}
&&\bigl(\because\ \blkref{def_matrix_transpose}\ (B \to A \text{ と } B \to B)\ \text{を 2 箇所へ適用}\bigr)\\
&= \left(A^\top + B^\top\right)_{pq}
&&\bigl(\because\ \blkref{def_matrix_sum}\ (m \to n,\ n \to m,\ A \to A^\top,\ B \to B^\top,\ i \to p,\ j \to q)\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。iH_is_real_symmetric の Step 3 の結論が、S_1^{(+)}・S_2 の転置での対称性を「実係数の有限和」と名前だけで述べていたので、S_1^{(+)}・S_2 の転置の鎖が引けるよう足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_transpose_of_matrix_scalar_multiple",
    kind: "claim",
    title: { text: "行列のスカラー倍の転置は転置のスカラー倍" },
    labels: ["transpose_of_matrix_scalar_multiple"],
    lean: ["Ising2D.matrix_transpose_smul", "Ising2D.matrix_transpose_smul_apply"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`c \in \mathbb{C}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）とする。スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、転置は ",
        ref("def_matrix_transpose"),
        " による。このとき",
      ]),
      displayMath(String.raw`(cA)^\top = c\,A^\top`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(n,m,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`p \in \{1,\dots,n\}`),
        "、",
        math(String.raw`q \in \{1,\dots,m\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl((cA)^\top\bigr)_{pq}
&= (cA)_{qp}
&&\bigl(\because\ \blkref{def_matrix_transpose}\ (B \to cA)\bigr)\\
&= c\,A_{qp}
&&\bigl(\because\ \blkref{def_matrix_scalar_multiple}\ (a \to c,\ i \to q,\ j \to p)\bigr)\\
&= c\,\left(A^\top\right)_{pq}
&&\bigl(\because\ \blkref{def_matrix_transpose}\ (B \to A)\bigr)\\
&= \left(c\,A^\top\right)_{pq}
&&\bigl(\because\ \blkref{def_matrix_scalar_multiple}\ (m \to n,\ n \to m,\ a \to c,\ A \to A^\top,\ i \to p,\ j \to q)\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。iH_is_real_symmetric の Step 3 の S_1^{(+)}・S_2 の転置の鎖が、係数 K_1・K_2^* を転置の外へ出す段を引けるよう足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_transpose_of_matrix_difference",
    kind: "claim",
    title: { text: "行列の差の転置は転置の差" },
    labels: ["transpose_of_matrix_difference"],
    lean: ["Ising2D.matrix_transpose_sub", "Ising2D.matrix_transpose_sub_apply"],
    statement: [
      paragraph([
        math(String.raw`m, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(m,p,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）とする。差は ",
        ref("def_matrix_difference"),
        "、転置は ",
        ref("def_matrix_transpose"),
        " による。このとき",
      ]),
      displayMath(String.raw`(A - B)^\top = A^\top - B^\top`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(p,m,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`k \in \{1,\dots,p\}`),
        "、",
        math(String.raw`i \in \{1,\dots,m\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl((A - B)^\top\bigr)_{ki}
&= (A - B)_{ik}
&&\bigl(\because\ \blkref{def_matrix_transpose}\ (n \to p,\ B \to A - B,\ p \to k,\ q \to i\ \text{を同時に置き換える})\bigr)\\
&= A_{ik} - B_{ik}
&&\bigl(\because\ \blkref{def_matrix_difference}\bigr)\\
&= \left(A^\top\right)_{ki} - \left(B^\top\right)_{ki}
&&\bigl(\because\ \blkref{def_matrix_transpose}\ (n \to p,\ B \to A \text{ と } B \to B,\ p \to k,\ q \to i\ \text{を同時に置き換える})\ \text{を 2 箇所へ適用}\bigr)\\
&= \left(A^\top - B^\top\right)_{ki}
&&\bigl(\because\ \blkref{def_matrix_difference}\ (m \to p,\ p \to m,\ A \to A^\top,\ B \to B^\top,\ i \to k,\ k \to i)\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。iH_is_real_symmetric の Step 3 の S_1^{(+)} = K_1Σσ^z_mσ^z_{m+1} − K_1G の転置の鎖が、差の転置を引けるよう足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_transpose_of_finite_sum_of_matrices",
    kind: "claim",
    title: { text: "行列の有限和の転置は転置の有限和" },
    labels: ["transpose_of_finite_sum_of_matrices"],
    lean: ["Ising2D.finite_sum_transpose_of_matrices"],
    statement: [
      paragraph([
        math(String.raw`m, n, r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X_1,\dots,X_r \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）とする。左辺の有限和は ",
        ref("def_finite_sum_of_matrices"),
        "（",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        " の中）、右辺の有限和は ",
        ref("def_finite_sum_of_matrices"),
        "（",
        math(String.raw`\mathrm{Mat}(n,m,\mathbb{C})`),
        " の中）、転置は ",
        ref("def_matrix_transpose"),
        " による。このとき",
      ]),
      displayMath(String.raw`\Bigl(\sum_{j=1}^{r} X_j\Bigr)^\top = \sum_{j=1}^{r} X_j^\top`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`r`),
        " についての帰納法で示す。",
        math(String.raw`r = 1`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{j=1}^{1} X_j\Bigr)^\top
&= X_1^\top
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\bigr)\\
&= \sum_{j=1}^{1} X_j^\top
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\ (m \to n,\ n \to m,\ X_j \to X_j^\top)\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`r`),
        " で成り立つと仮定すると、",
        math(String.raw`X_1,\dots,X_{r+1} \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{j=1}^{r+1} X_j\Bigr)^\top
&= \Bigl(\Bigl(\sum_{j=1}^{r} X_j\Bigr) + X_{r+1}\Bigr)^\top
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\bigr)\\
&= \Bigl(\sum_{j=1}^{r} X_j\Bigr)^\top + X_{r+1}^\top
&&\bigl(\because\ \blkref{transpose_of_matrix_sum}\ (A \to \textstyle\sum_{j=1}^{r} X_j,\ B \to X_{r+1})\bigr)\\
&= \Bigl(\sum_{j=1}^{r} X_j^\top\Bigr) + X_{r+1}^\top
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&= \sum_{j=1}^{r+1} X_j^\top
&&\bigl(\because\ \blkref{def_finite_sum_of_matrices}\ (m \to n,\ n \to m,\ X_j \to X_j^\top)\bigr)
\end{aligned}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。iH_is_real_symmetric の Step 3 の S_1^{(+)}・S_2 の転置の鎖が、Σσ^x_m・Σσ^z_mσ^z_{m+1} の転置を各項の転置の和にする段を引けるよう足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_transpose_of_matrix_product",
    kind: "claim",
    title: { text: "行列の積の転置は転置を逆の順に掛けた積" },
    labels: ["transpose_of_matrix_product"],
    lean: ["Ising2D.matrix_transpose_mul", "Ising2D.matrix_transpose_mul_apply"],
    statement: [
      paragraph([
        math(String.raw`m, n, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`B \in \mathrm{Mat}(n,p,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）とする。積は ",
        ref("mat_mult"),
        "、転置は ",
        ref("def_matrix_transpose"),
        " による。このとき",
      ]),
      displayMath(String.raw`(AB)^\top = B^\top A^\top`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(p,m,\mathbb{C})`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`k \in \{1,\dots,p\}`),
        "、",
        math(String.raw`l \in \{1,\dots,m\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl((AB)^\top\bigr)_{kl}
&= (AB)_{lk}
&&\bigl(\because\ \blkref{def_matrix_transpose}\ (n \to p,\ B \to AB,\ p \to k,\ q \to l\ \text{を同時に置き換える})\bigr)\\
&= \sum_{j=1}^{n} A_{lj}\,B_{jk}
&&\bigl(\because\ \blkref{mat_mult}\ (i \to l)\bigr)\\
&= \sum_{j=1}^{n} \left(A^\top\right)_{jl}\left(B^\top\right)_{kj}
&&\bigl(\because\ \blkref{def_matrix_transpose}\ \text{を各項の 2 箇所へ同時に適用。}A_{lj}\ \text{へ}\ (B \to A,\ p \to j,\ q \to l)\text{、}B_{jk}\ \text{へ}\ (m \to n,\ n \to p,\ B \to B,\ p \to k,\ q \to j)\text{（それぞれ同時に置き換える）}\bigr)\\
&= \sum_{j=1}^{n} \left(B^\top\right)_{kj}\left(A^\top\right)_{jl}
&&\bigl(\because\ \mathbb{C}\ \text{の積の交換律 }\blkref{complex_numbers_form_a_field}\ \text{を各項へ同時に適用}\bigr)\\
&= \left(B^\top A^\top\right)_{kl}
&&\bigl(\because\ \blkref{mat_mult}\ (m \to p,\ p \to m,\ A \to B^\top,\ B \to A^\top,\ i \to k,\ k \to l)\bigr)
\end{aligned}`),
      paragraph(["よって全ての成分が一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-05（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。W_is_real_symmetric_positive_definite の実対称性の鎖が「転置の積の法則 (ABC)^⊤ = C^⊤B^⊤A^⊤」を名前だけで引いていたので、それを 2 つの因子の積について述べた主張として足した。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_matrix_with_real_entries",
    kind: "definition",
    title: { text: "成分がすべて実数の行列" },
    labels: ["def_matrix_with_real_entries"],
    lean: ["Ising2D.MatrixHasRealEntries"],
    statement: [
      paragraph([
        math(String.raw`m,n \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）とする。",
        math(String.raw`B`),
        " の**成分がすべて実数である**とは、すべての ",
        math(String.raw`p \in \{1,\dots,m\}`),
        "、",
        math(String.raw`q \in \{1,\dots,n\}`),
        " について",
      ]),
      displayMath(String.raw`B_{pq} = r_{\mathbb{C}}`),
      paragraph([
        "を満たす ",
        math(String.raw`r \in \mathbb{R}`),
        " が存在することをいう。",
        math(String.raw`r_{\mathbb{C}}`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03: 原文（Typst）に対応ブロックは無い。iH_is_real_symmetric・def_hermitian_positive_definite の最後の注意・epsilon_is_real_symmetric が「成分がすべて実数」を定義なしに使っていたので、inclusion_rr_to_cc の像に入ることとして定めた（def_hermitian_positive_definite の「z ∈ ℝ_{>0}」の略記と同じ読み方）。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_real_matrices",
    kind: "definition",
    title: { text: "実数を成分とする行列の全体" },
    labels: ["def_real_matrices"],
    lean: ["Ising2D.realMatrix_fin_entries_determine_and_realize", "Ising2D.realMatrix_conf_entries_by_kronecker_numbering"],
    statement: [
      paragraph([
        math(String.raw`m,n \in \mathbb{Z}_{\geq 1}`),
        " とする。添字の集合の直積 ",
        math(String.raw`\{1,\dots,m\} \times \{1,\dots,n\}`),
        "（",
        ref("def_index_set_from_one_to_n"),
        "）から ",
        ref("set_and_algebra_notation"),
        " の ",
        math(String.raw`\mathbb{R}`),
        " への写像の全体を ",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{R})`),
        " と書き、その元を ",
        math(String.raw`m`),
        " 行 ",
        math(String.raw`n`),
        " 列の実数の行列と呼ぶ。",
        math(String.raw`P \in \mathrm{Mat}(m,n,\mathbb{R})`),
        " の ",
        math(String.raw`(p,q) \in \{1,\dots,m\} \times \{1,\dots,n\}`),
        " での値を ",
        math(String.raw`P_{pq} \in \mathbb{R}`),
        " と書き、",
        math(String.raw`P`),
        " の ",
        math(String.raw`(p,q)`),
        " 成分と呼ぶ。",
        math(String.raw`\mathrm{Mat}(n,\mathbb{R}) := \mathrm{Mat}(n,n,\mathbb{R})`),
        " とおく。",
        math(String.raw`P, Q \in \mathrm{Mat}(m,n,\mathbb{R})`),
        " の等号は写像の等号（",
        ref("set_and_algebra_notation"),
        " の「写像の等号は全ての点での値の等号」）であり、成分で書けば",
      ]),
      displayMath(String.raw`P=Q\ \Leftrightarrow\ \bigl(\forall p\in\{1,\dots,m\},\ \forall q\in\{1,\dots,n\},\ P_{pq}=Q_{pq}\bigr)
\qquad \text{（行列の等号は成分ごとの等号）}`),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-26（Lean の点検の直し、状態台帳の行「行列とその演算」の三単位目）: 原文（Typst）に対応ブロックは無い。Mat(m,n,ℝ) は def_real_matrix_of_real_entry_matrix の主張の中で「成分が実数である m 行 n 列の行列の全体」として、写像 ϱ の定義と一緒に置かれていた（1 ブロック 1 主張に反し、行列が何の写像かも書かれていなかった）ので、def_complex_matrices と同じ形の定義のブロックとして切り出した。Lean の具体版は mathlib の Matrix (Conf M) (Conf M) ℝ（本文の Mat(2^M,ℝ)）で、ν^{-1} で番号へ移した成分が行列を定めることと、どの成分の割り当ても行列になることを Ising2D.realMatrix_conf_entries_by_kronecker_numbering で示す（MathematicalTools/KroneckerProductAndMultiFactorBasis/DefinitionRealMatrixOperationsOverMultiIndices.lean）。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_real_matrix_of_real_entry_matrix",
    kind: "definition",
    title: { text: "成分がすべて実数の複素行列から実数の行列への写像" },
    labels: ["def_real_matrix_of_real_entry_matrix"],
    lean: ["Ising2D.realMatrixOfRealEntries", "Ising2D.ofReal_realMatrixOfRealEntries_apply", "Ising2D.realMatrixOfRealEntries_apply_eq"],
    statement: [
      paragraph([
        math(String.raw`m,n \in \mathbb{Z}_{\geq 1}`),
        " とする。",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{R})`),
        "（",
        ref("def_real_matrices"),
        " の記号）を用いる。",
        math(String.raw`\mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の記号）の元のうち ",
        ref("def_matrix_with_real_entries"),
        " の意味で成分がすべて実数であるものの全体を",
      ]),
      displayMath(String.raw`\mathrm{Mat}^{\mathrm{re}}(m,n,\mathbb{C}) := \left\{\, B \in \mathrm{Mat}(m,n,\mathbb{C}) \ \middle|\ B\ \text{の成分はすべて実数} \,\right\}`),
      paragraph([
        "とおく。",
        math(String.raw`B \in \mathrm{Mat}^{\mathrm{re}}(m,n,\mathbb{C})`),
        " と ",
        math(String.raw`p \in \{1,\dots,m\}`),
        "、",
        math(String.raw`q \in \{1,\dots,n\}`),
        " について、",
        math(String.raw`B_{pq} = r_{\mathbb{C}}`),
        " を満たす ",
        math(String.raw`r \in \mathbb{R}`),
        " は ",
        ref("def_matrix_with_real_entries"),
        " より存在し、",
        math(String.raw`r, r' \in \mathbb{R}`),
        " がともにこれを満たすなら ",
        math(String.raw`r_{\mathbb{C}} = B_{pq} = r'_{\mathbb{C}}`),
        " なので ",
        ref("inclusion_rr_to_cc_is_injective"),
        "（",
        math(String.raw`a \to r,\ b \to r'`),
        "）より ",
        math(String.raw`r = r'`),
        " である。この ",
        math(String.raw`r`),
        " を ",
        math(String.raw`w_{pq}(B) \in \mathbb{R}`),
        " と書き、写像",
      ]),
      displayMath(String.raw`\varrho^{m,n}_{\mathbb{C}\to\mathbb{R}} : \mathrm{Mat}^{\mathrm{re}}(m,n,\mathbb{C}) \to \mathrm{Mat}(m,n,\mathbb{R}), \qquad
\bigl(\varrho^{m,n}_{\mathbb{C}\to\mathbb{R}}(B)\bigr)_{pq} := w_{pq}(B)`),
      paragraph([
        "を定める。略記として ",
        math(String.raw`B_{\mathbb{R}} := \varrho^{m,n}_{\mathbb{C}\to\mathbb{R}}(B)`),
        " と書く。",
        math(String.raw`w_{pq}(B)`),
        " の取り方から、すべての ",
        math(String.raw`p, q`),
        " について",
      ]),
      displayMath(String.raw`\bigl((B_{\mathbb{R}})_{pq}\bigr)_{\mathbb{C}} = B_{pq}`),
      paragraph([
        "である。",
        math(String.raw`r_{\mathbb{C}}`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-06: 原文（Typst）に対応ブロックは無い。def_rayleigh_sup が「W は実行列とみなせる」と、成分がすべて実数の複素行列 W を実数の行列として扱っていた（同一視）。証明の書き方の「同一視は写像を定義してからでないとできない」に従い、その行き来の写像に名前を付けて定めた。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_kronecker_of_real_entry_matrices_has_real_entries",
    kind: "claim",
    title: { text: "成分がすべて実数の行列のクロネッカー積は成分がすべて実数" },
    labels: ["kronecker_of_real_entry_matrices_has_real_entries"],
    lean: ["Ising2D.siteProd_hasRealEntries"],
    statement: [
      paragraph([
        ref("def_kronecker"),
        " の記号のもと、",
        math(String.raw`A_1,\dots,A_M \in \mathrm{Mat}(2,\mathbb{C})`),
        " の成分がすべて実数（",
        ref("def_matrix_with_real_entries"),
        " で ",
        math(String.raw`m = n = 2`),
        "）ならば、",
        math(String.raw`A_1\boxtimes\cdots\boxtimes A_M \in \mathrm{Mat}(2^M,\mathbb{C})`),
        " の成分もすべて実数（",
        ref("def_matrix_with_real_entries"),
        " で ",
        math(String.raw`m = n = 2^M`),
        "）である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`I=(i_1,\dots,i_M),\ J=(j_1,\dots,j_M)\in\mathcal{I}_M`),
        " を任意に取る。各 ",
        math(String.raw`k \in \{1,\dots,M\}`),
        " について、仮定（",
        ref("def_matrix_with_real_entries"),
        " で ",
        math(String.raw`B \to A_k,\ p \to i_k,\ q \to j_k`),
        "）から ",
        math(String.raw`(A_k)_{i_kj_k} = (r_k)_{\mathbb{C}}`),
        " を満たす ",
        math(String.raw`r_k \in \mathbb{R}`),
        " がある。",
        ref("finite_product_of_real_inclusions_is_real"),
        "（",
        math(String.raw`m \to M,\ j \to k,\ z_j \to (A_k)_{i_kj_k},\ r_j \to r_k`),
        "）から ",
        math(String.raw`\prod_{k=1}^{M}(A_k)_{i_kj_k} = r_{\mathbb{C}}`),
        " を満たす ",
        math(String.raw`r \in \mathbb{R}`),
        " を取ると",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left(A_1\boxtimes\cdots\boxtimes A_M\right)_{\nu(I),\nu(J)}
&= \prod_{k=1}^{M}(A_k)_{i_kj_k}
&&(\because \blkref{def_kronecker} \text{ を } A_1,\dots,A_M \text{ に適用}) \\
&= r_{\mathbb{C}}
&&(\because r \text{ の取り方})
\end{aligned}`,
      ),
      paragraph([
        "である。",
        math(String.raw`\nu`),
        " は ",
        ref("def_kronecker"),
        " により全単射であり、",
        math(String.raw`\{1,\dots,2^M\}`),
        " のどの成分の番号も ",
        math(String.raw`\nu(I)`),
        " の形に書けるので、",
        math(String.raw`A_1\boxtimes\cdots\boxtimes A_M`),
        " のすべての成分について ",
        ref("def_matrix_with_real_entries"),
        " の条件が示された。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03: 原文（Typst）に対応ブロックは無い。iH_is_real_symmetric の Step 3 と epsilon_is_real_symmetric の証明が「クロネッカー積の成分は各因子の成分の積だから実」を名前だけで述べていたので、引けるよう足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_real_scalar_multiple_of_real_entry_matrix_has_real_entries",
    kind: "claim",
    title: { text: "成分がすべて実数の行列の実数倍は成分がすべて実数" },
    labels: ["real_scalar_multiple_of_real_entry_matrix_has_real_entries"],
    lean: ["Ising2D.real_smul_hasRealEntries", "Ising2D.real_smul_hasRealEntries_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m,n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`c \in \mathbb{R}`),
        " とし、",
        math(String.raw`B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " の成分がすべて実数（",
        ref("def_matrix_with_real_entries"),
        "）とする。このとき ",
        math(String.raw`c_{\mathbb{C}}B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("def_matrix_scalar_multiple"),
        " のスカラー倍。",
        math(String.raw`c_{\mathbb{C}}`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記）の成分もすべて実数である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`p \in \{1,\dots,m\}`),
        "、",
        math(String.raw`q \in \{1,\dots,n\}`),
        " を任意に取る。仮定（",
        ref("def_matrix_with_real_entries"),
        "）から ",
        math(String.raw`B_{pq} = s_{\mathbb{C}}`),
        " を満たす ",
        math(String.raw`s \in \mathbb{R}`),
        " がある。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(c_{\mathbb{C}}B)_{pq}
&= c_{\mathbb{C}}\,B_{pq}
&&(\because \blkref{def_matrix_scalar_multiple}\ (a \to c_{\mathbb{C}},\ A \to B,\ i \to p,\ j \to q)) \\
&= c_{\mathbb{C}}\,s_{\mathbb{C}}
&&(\because s \text{ の取り方}) \\
&= (cs)_{\mathbb{C}}
&&(\because \blkref{real_inclusion_preserves_product}\ (a \to c,\ b \to s))
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`r := cs \in \mathbb{R}`),
        " と取れば ",
        math(String.raw`(c_{\mathbb{C}}B)_{pq} = r_{\mathbb{C}}`),
        " であり、",
        math(String.raw`p, q`),
        " は任意なので ",
        ref("def_matrix_with_real_entries"),
        " の条件が成り立つ。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。iH_is_real_symmetric の Step 3 の G の成分の実性の鎖が、G = (-1)_ℂ(R^y⊠σ^x⊠⋯⊠σ^x⊠R^y) から G の成分が実であることを引くために足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_sum_of_real_entry_matrices_has_real_entries",
    kind: "claim",
    title: { text: "成分がすべて実数の行列の和は成分がすべて実数" },
    labels: ["sum_of_real_entry_matrices_has_real_entries"],
    lean: ["Ising2D.matrix_add_hasRealEntries"],
    statement: [
      paragraph([
        math(String.raw`m,n \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`A, B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " の成分がすべて実数（",
        ref("def_matrix_with_real_entries"),
        "）とする。このとき ",
        math(String.raw`A + B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("def_matrix_sum"),
        " の和）の成分もすべて実数である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`p \in \{1,\dots,m\}`),
        "、",
        math(String.raw`q \in \{1,\dots,n\}`),
        " を任意に取る。仮定（",
        ref("def_matrix_with_real_entries"),
        "）から ",
        math(String.raw`A_{pq} = s_{\mathbb{C}}`),
        " を満たす ",
        math(String.raw`s \in \mathbb{R}`),
        " と、",
        math(String.raw`B_{pq} = t_{\mathbb{C}}`),
        " を満たす ",
        math(String.raw`t \in \mathbb{R}`),
        " がある。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(A + B)_{pq}
&= A_{pq} + B_{pq}
&&(\because \blkref{def_matrix_sum}\ (i \to p,\ j \to q)) \\
&= s_{\mathbb{C}} + t_{\mathbb{C}}
&&(\because s, t \text{ の取り方}) \\
&= (s, 0) + (t, 0)
&&(\because \blkref{inclusion_rr_to_cc}\ \text{を 2 箇所へ同時に適用}) \\
&= (s + t,\ 0 + 0)
&&(\because \blkref{definition_of_cc}\ \text{の和}) \\
&= (s + t,\ 0)
&&(\because \mathbb{R}\ \text{で}\ 0 + 0 = 0) \\
&= (s + t)_{\mathbb{C}}
&&(\because \blkref{inclusion_rr_to_cc})
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`r := s + t \in \mathbb{R}`),
        " と取れば ",
        math(String.raw`(A + B)_{pq} = r_{\mathbb{C}}`),
        " であり、",
        math(String.raw`p, q`),
        " は任意なので ",
        ref("def_matrix_with_real_entries"),
        " の条件が成り立つ。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。iH_is_real_symmetric の Step 3 の結論が「実係数の有限和なので成分がすべて実数」と名前だけで述べていたのを、成分が実の行列の和・差・有限和の主張を引く形にするために足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_difference_of_real_entry_matrices_has_real_entries",
    kind: "claim",
    title: { text: "成分がすべて実数の行列の差は成分がすべて実数" },
    labels: ["difference_of_real_entry_matrices_has_real_entries"],
    lean: ["Ising2D.matrix_sub_hasRealEntries", "Ising2D.matrix_sub_eq_add_real_neg_one_smul", "Ising2D.sub_hasRealEntries_tensorPow", "Ising2D.sub_eq_add_real_neg_one_smul_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m,n \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`A, B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " の成分がすべて実数（",
        ref("def_matrix_with_real_entries"),
        "）とする。このとき ",
        math(String.raw`A - B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("def_matrix_difference"),
        " の差）の成分もすべて実数である。",
      ]),
    ],
    proof: [
      displayMath(
        String.raw`\begin{aligned}
A - B
&= A + (-B)
&&(\because \blkref{matrix_difference_is_sum_with_negation}) \\
&= A + (-1_{\mathbb{C}})B
&&(\because \blkref{negation_is_scalar_multiple_by_minus_one}\ (A \to B)) \\
&= A + (-1)_{\mathbb{C}}B
&&(\because \blkref{inclusion_rr_to_cc} \text{ の略記 } -1_{\mathbb{C}} = \iota_{\mathbb{R}\to\mathbb{C}}(-1))
\end{aligned}`,
      ),
      paragraph([
        "である。",
        math(String.raw`B`),
        " の成分はすべて実数なので、",
        ref("real_scalar_multiple_of_real_entry_matrix_has_real_entries"),
        "（",
        math(String.raw`c \to -1`),
        "）より ",
        math(String.raw`(-1)_{\mathbb{C}}B`),
        " の成分はすべて実数である。",
        math(String.raw`A`),
        " の成分もすべて実数なので、",
        ref("sum_of_real_entry_matrices_has_real_entries"),
        "（",
        math(String.raw`B \to (-1)_{\mathbb{C}}B`),
        "）より ",
        math(String.raw`A + (-1)_{\mathbb{C}}B`),
        " の成分はすべて実数である。上の鎖より、",
        math(String.raw`A - B`),
        " の成分はすべて実数である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。iH_is_real_symmetric の Step 3 の結論で、S_1^{(+)} = (K_1)_ℂΣσ^zσ^z − (K_1)_ℂG の成分が実であることを引くために足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_finite_sum_of_real_entry_matrices_has_real_entries",
    kind: "claim",
    title: { text: "成分がすべて実数の行列の有限和は成分がすべて実数" },
    labels: ["finite_sum_of_real_entry_matrices_has_real_entries"],
    lean: ["Ising2D.finite_sum_hasRealEntries"],
    statement: [
      paragraph([
        math(String.raw`m,n,r \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`X_1,\dots,X_r \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " の成分がすべて実数（",
        ref("def_matrix_with_real_entries"),
        "）とする。このとき ",
        math(String.raw`\sum_{j=1}^{r} X_j \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "（",
        ref("def_finite_sum_of_matrices"),
        " の有限和）の成分もすべて実数である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`r`),
        " についての帰納法で示す。",
        math(String.raw`r = 1`),
        " のとき",
      ]),
      displayMath(
        String.raw`\sum_{j=1}^{1} X_j = X_1
\qquad (\because \blkref{def_finite_sum_of_matrices})`,
      ),
      paragraph([
        "であり、",
        math(String.raw`X_1`),
        " の成分はすべて実数である（仮定）。",
        math(String.raw`r`),
        " で成り立つと仮定し、成分がすべて実数の ",
        math(String.raw`X_1,\dots,X_{r+1} \in \mathrm{Mat}(m,n,\mathbb{C})`),
        " を取る。",
      ]),
      displayMath(
        String.raw`\sum_{j=1}^{r+1} X_j = \Bigl(\sum_{j=1}^{r} X_j\Bigr) + X_{r+1}
\qquad (\because \blkref{def_finite_sum_of_matrices})`,
      ),
      paragraph([
        "である。帰納法の仮定より ",
        math(String.raw`\sum_{j=1}^{r} X_j`),
        " の成分はすべて実数で、",
        math(String.raw`X_{r+1}`),
        " の成分もすべて実数（仮定）なので、",
        ref("sum_of_real_entry_matrices_has_real_entries"),
        "（",
        math(String.raw`A \to \sum_{j=1}^{r} X_j,\ B \to X_{r+1}`),
        "）より ",
        math(String.raw`\sum_{j=1}^{r+1} X_j`),
        " の成分はすべて実数である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。iH_is_real_symmetric の Step 3 の結論で、Σσ_m^x・Σσ_m^zσ_{m+1}^z の成分が実であることを引くために足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_product_of_real_entry_matrices_has_real_entries",
    kind: "claim",
    title: { text: "成分がすべて実数の行列の積は成分がすべて実数" },
    labels: ["product_of_real_entry_matrices_has_real_entries"],
    lean: ["Ising2D.matrix_mul_hasRealEntries", "Ising2D.matrix_mul_hasRealEntries_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m,n,p \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`B \in \mathrm{Mat}(n,p,\mathbb{C})`),
        " の成分がすべて実数（",
        ref("def_matrix_with_real_entries"),
        "）とする。このとき ",
        math(String.raw`AB \in \mathrm{Mat}(m,p,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の積）の成分もすべて実数である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p\}`),
        " を任意に取る。仮定（",
        ref("def_matrix_with_real_entries"),
        "）から、各 ",
        math(String.raw`j \in \{1,\dots,n\}`),
        " について ",
        math(String.raw`A_{ij} = (s_j)_{\mathbb{C}}`),
        " を満たす ",
        math(String.raw`s_j \in \mathbb{R}`),
        " と、",
        math(String.raw`B_{jk} = (t_j)_{\mathbb{C}}`),
        " を満たす ",
        math(String.raw`t_j \in \mathbb{R}`),
        " がある。",
      ]),
      displayMath(String.raw`\begin{aligned}
(AB)_{ik}
&= \sum_{j=1}^{n} A_{ij}B_{jk}
&&(\because \blkref{mat_mult}) \\
&= \sum_{j=1}^{n} (s_j)_{\mathbb{C}}\,(t_j)_{\mathbb{C}}
&&(\because s_j, t_j \text{ の取り方}) \\
&= \sum_{j=1}^{n} (s_jt_j)_{\mathbb{C}}
&&(\because \blkref{real_inclusion_preserves_product}\ (a \to s_j,\ b \to t_j)\ \text{を}\ n\ \text{個の項へ同時に適用}) \\
&= \Bigl(\sum_{j=1}^{n} s_jt_j\Bigr)_{\mathbb{C}}
&&(\because \blkref{real_inclusion_preserves_finite_sum}\ (m \to n,\ r_j \to s_jt_j))
\end{aligned}`),
      paragraph([
        "であり、",
        math(String.raw`\sum_{j=1}^{n} s_jt_j \in \mathbb{R}`),
        "（",
        ref("def_finite_sum_of_real_numbers"),
        "）である。",
        math(String.raw`i, k`),
        " は任意なので ",
        ref("def_matrix_with_real_entries"),
        " の条件が成り立つ。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-04: 原文（Typst）に対応ブロックは無い。trace_power_upper_bound の証明が W の冪の成分を実数として読むのに、成分が実の行列の積の成分が実であることを述べる主張が本文に無かったので足した（power_of_real_symmetric_complex_matrix_is_real_symmetric から引く）。数値検証: sagemath/check/product_of_real_entry_matrices_has_real_entries/。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_real_matrix_product",
    kind: "definition",
    title: { text: "実数の行列の積" },
    labels: ["def_real_matrix_product"],
    lean: ["Ising2D.realMatrix_fin_mul_apply", "Ising2D.realMatrix_conf_mul_apply_eq_def_real_matrix_product", "Ising2D.realMatrix_conf_mul_apply"],
    statement: [
      paragraph([
        math(String.raw`m,n,p \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`P \in \mathrm{Mat}(m,n,\mathbb{R})`),
        "、",
        math(String.raw`Q \in \mathrm{Mat}(n,p,\mathbb{R})`),
        "（",
        ref("def_real_matrices"),
        " の記号）とする。積 ",
        math(String.raw`PQ \in \mathrm{Mat}(m,p,\mathbb{R})`),
        " を、成分ごとに",
      ]),
      displayMath(String.raw`(PQ)_{ik} := \sum_{j=1}^{n} P_{ij}\,Q_{jk}
\qquad (i \in \{1,\dots,m\},\ k \in \{1,\dots,p\})`),
      paragraph([
        "で定める。右辺は ",
        math(String.raw`n`),
        " 個の実数の有限和（",
        ref("def_finite_sum_of_real_numbers"),
        "）である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-06（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。mat_mult は係数が ℂ の行列の積だけを定めており、W_ℝ のような実数の行列の積と、def_exp (1) の K = ℝ の冪の積を定めるブロックが無かったので足した。式は mat_mult と同じで、和が実数の有限和である。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_real_matrix_vector_product",
    kind: "definition",
    title: { text: "実数の行列と実数のベクトルの積" },
    labels: ["def_real_matrix_vector_product"],
    lean: ["Ising2D.realMatrix_conf_mulVec_apply_eq_def_real_matrix_vector_product", "Ising2D.realMatrix_conf_mulVec_apply"],
    statement: [
      paragraph([
        math(String.raw`m,n \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`P \in \mathrm{Mat}(m,n,\mathbb{R})`),
        "（",
        ref("def_real_matrices"),
        " の記号）、",
        math(String.raw`x = (x_1,\dots,x_n) \in \mathbb{R}^n`),
        "（実数の ",
        math(String.raw`n`),
        " 個の組）とする。積 ",
        math(String.raw`Px \in \mathbb{R}^m`),
        " を、成分ごとに",
      ]),
      displayMath(String.raw`(Px)_{i} := \sum_{j=1}^{n} P_{ij}\,x_{j}
\qquad (i \in \{1,\dots,m\})`),
      paragraph([
        "で定める。右辺は ",
        math(String.raw`n`),
        " 個の実数の有限和（",
        ref("def_finite_sum_of_real_numbers"),
        "）である。",
        math(String.raw`x`),
        " を行列として扱うことはせず、この式で定める一つの写像とする。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-06（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。trace_power_upper_bound の (W_ℝ)^a e_k は、係数が ℂ の行列の積 mat_mult（数ベクトルを n 行 1 列の行列とみなす）の成分の式で読んでいた。実数の行列と実数のベクトルの積を定めるブロックが無かったので足した。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_real_vector_inclusion",
    kind: "definition",
    title: { text: "実数のベクトルから複素数のベクトルへの包含" },
    labels: ["def_real_vector_inclusion"],
    lean: ["Ising2D.cvec", "Ising2D.cvec_apply"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        " とする。",
        math(String.raw`\mathbb{R}^n`),
        " は実数の ",
        math(String.raw`n`),
        " 個の組 ",
        math(String.raw`x = (x_1,\dots,x_n)`),
        " の全体、",
        math(String.raw`\mathbb{C}^n`),
        " は数ベクトルの全体（",
        ref("def_complex_number_vectors"),
        "。第 ",
        math(String.raw`i`),
        " 成分の書き方もそこで定める）である。",
        ref("inclusion_rr_to_cc"),
        " の ",
        math(String.raw`\iota_{\mathbb{R}\to\mathbb{C}}`),
        " を成分ごとに当てる写像",
      ]),
      displayMath(String.raw`\iota^{n}_{\mathbb{R}\to\mathbb{C}} : \mathbb{R}^n \to \mathbb{C}^n, \qquad
\bigl(\iota^{n}_{\mathbb{R}\to\mathbb{C}}(x)\bigr)_i := (x_i)_{\mathbb{C}}
\qquad (i \in \{1,\dots,n\})`),
      paragraph([
        "を定める。",
        math(String.raw`r_{\mathbb{C}}`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-06（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。def_sector_rayleigh_sup は実数のベクトルを 𝓕^{(+)}（複素数のベクトルの集合）の元として扱い（𝓕^{(+)} ∩ ℝ^{2^{M_col}}）、c_plus_equals_Lambda_half_integer は証明の準備で同じ写像 ι^n を置いていた。実数のベクトルと複素数のベクトルを行き来する写像に名前を付けるために足した。",
        "2026-11-26（Lean の点検の直し、状態台帳の行「行列とその演算」の三単位目）: ℂ^n を「複素数の n 個の組の全体」と書いていたのを、定義のブロック def_complex_number_vectors（ℂ^n := Mat(n,1,ℂ)、第 i 成分の略記）の参照にした。写像 ι^n の式は不変。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_real_vector_inclusion_is_injective",
    kind: "claim",
    title: { tex: String.raw`\iota^{n}_{\mathbb{R}\to\mathbb{C}}\ \text{は単射}` },
    labels: ["real_vector_inclusion_is_injective"],
    lean: ["Ising2D.real_vector_inclusion_is_injective"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`x, y \in \mathbb{R}^n`),
        " が ",
        ref("def_real_vector_inclusion"),
        " の ",
        math(String.raw`\iota^{n}_{\mathbb{R}\to\mathbb{C}}`),
        " について ",
        math(String.raw`\iota^{n}_{\mathbb{R}\to\mathbb{C}}(x) = \iota^{n}_{\mathbb{R}\to\mathbb{C}}(y)`),
        " を満たすなら ",
        math(String.raw`x = y`),
        " である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,n\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
(x_i)_{\mathbb{C}}
&= \bigl(\iota^{n}_{\mathbb{R}\to\mathbb{C}}(x)\bigr)_i
  &&\bigl(\because\ \blkref{def_real_vector_inclusion}\ \text{を右辺から左辺へ}\bigr)\\
&= \bigl(\iota^{n}_{\mathbb{R}\to\mathbb{C}}(y)\bigr)_i
  &&\bigl(\because\ \text{仮定}\bigr)\\
&= (y_i)_{\mathbb{C}}
  &&\bigl(\because\ \blkref{def_real_vector_inclusion}\ (x \to y)\bigr)
\end{aligned}`),
      paragraph([
        "なので、",
        ref("inclusion_rr_to_cc_is_injective"),
        "（",
        math(String.raw`a \to x_i,\ b \to y_i`),
        "）より ",
        math(String.raw`x_i = y_i`),
        " である。",
        math(String.raw`i`),
        " は任意なので ",
        math(String.raw`x = y`),
        " である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-06（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。def_real_vector_inclusion とともに足した（c_plus_equals_Lambda_half_integer の証明の準備は、同じ事実を「(·)_ℂ の単射性」と呼んで使っている）。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_real_vector_inclusion_intertwines_matrix_vector_product",
    kind: "claim",
    title: { tex: String.raw`\iota^{m}_{\mathbb{R}\to\mathbb{C}}(B_{\mathbb{R}}x) = B\,\iota^{n}_{\mathbb{R}\to\mathbb{C}}(x)` },
    labels: ["real_vector_inclusion_intertwines_matrix_vector_product"],
    lean: ["Ising2D.real_vector_inclusion_intertwines_matrix_vector_product"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`B \in \mathrm{Mat}^{\mathrm{re}}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`B_{\mathbb{R}} := \varrho^{m,n}_{\mathbb{C}\to\mathbb{R}}(B) \in \mathrm{Mat}(m,n,\mathbb{R})`),
        "（",
        ref("def_real_matrix_of_real_entry_matrix"),
        " の記号）、",
        math(String.raw`x \in \mathbb{R}^n`),
        " とする。",
        ref("def_real_matrix_vector_product"),
        " の積 ",
        math(String.raw`B_{\mathbb{R}}x \in \mathbb{R}^m`),
        " と、",
        ref("mat_mult"),
        " の積 ",
        math(String.raw`B\,\iota^{n}_{\mathbb{R}\to\mathbb{C}}(x) \in \mathbb{C}^m`),
        " について",
      ]),
      displayMath(String.raw`\iota^{m}_{\mathbb{R}\to\mathbb{C}}(B_{\mathbb{R}}x) = B\,\iota^{n}_{\mathbb{R}\to\mathbb{C}}(x)`),
      paragraph([
        "が成り立つ。",
        math(String.raw`\iota^{m}_{\mathbb{R}\to\mathbb{C}}`),
        "・",
        math(String.raw`\iota^{n}_{\mathbb{R}\to\mathbb{C}}`),
        " は ",
        ref("def_real_vector_inclusion"),
        " の写像である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,m\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(\iota^{m}_{\mathbb{R}\to\mathbb{C}}(B_{\mathbb{R}}x)\bigr)_i
&= \bigl((B_{\mathbb{R}}x)_i\bigr)_{\mathbb{C}}
  &&\bigl(\because\ \blkref{def_real_vector_inclusion}\ (n \to m,\ x \to B_{\mathbb{R}}x)\bigr)\\
&= \Bigl(\sum_{j=1}^{n} (B_{\mathbb{R}})_{ij}\,x_j\Bigr)_{\mathbb{C}}
  &&\bigl(\because\ \blkref{def_real_matrix_vector_product}\ (P \to B_{\mathbb{R}})\bigr)\\
&= \sum_{j=1}^{n} \bigl((B_{\mathbb{R}})_{ij}\,x_j\bigr)_{\mathbb{C}}
  &&\bigl(\because\ \blkref{real_inclusion_preserves_finite_sum}\ (m \to n,\ r_j \to (B_{\mathbb{R}})_{ij}\,x_j)\ \text{を右辺から左辺へ}\bigr)\\
&= \sum_{j=1}^{n} \bigl((B_{\mathbb{R}})_{ij}\bigr)_{\mathbb{C}}\,(x_j)_{\mathbb{C}}
  &&\bigl(\because\ \blkref{real_inclusion_preserves_product}\ (a \to (B_{\mathbb{R}})_{ij},\ b \to x_j)\ \text{を右辺から左辺へ}\ n\ \text{個の項へ同時に適用}\bigr)\\
&= \sum_{j=1}^{n} B_{ij}\,(x_j)_{\mathbb{C}}
  &&\bigl(\because\ \blkref{def_real_matrix_of_real_entry_matrix}\ \text{の}\ \bigl((B_{\mathbb{R}})_{pq}\bigr)_{\mathbb{C}} = B_{pq}\ (p \to i,\ q \to j)\ \text{を}\ n\ \text{個の項へ同時に適用}\bigr)\\
&= \sum_{j=1}^{n} B_{ij}\,\bigl(\iota^{n}_{\mathbb{R}\to\mathbb{C}}(x)\bigr)_j
  &&\bigl(\because\ \blkref{def_real_vector_inclusion}\ (i \to j)\ \text{を右辺から左辺へ}\ n\ \text{個の項へ同時に適用}\bigr)\\
&= \bigl(B\,\iota^{n}_{\mathbb{R}\to\mathbb{C}}(x)\bigr)_i
  &&\bigl(\because\ \blkref{mat_mult}\ (A \to B,\ a \to \iota^{n}_{\mathbb{R}\to\mathbb{C}}(x))\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`i`),
        " は任意なので主張が成り立つ。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-06（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。成分がすべて実数の複素行列 ε の固有値 +1 の固有ベクトルのうち実数のもの（def_sector_rayleigh_sup の 𝓕^{(+)} ∩ ℝ^{2^{M_col}}）を、実数の行列 ε_ℝ := ϱ(ε) の式 ε_ℝx = x へ言い換えるために足した。",
      ],
    },
  },
  {
    id: "linear_space_general_definition_real_identity_matrix",
    kind: "definition",
    title: { text: "実数の単位行列" },
    labels: ["def_real_identity_matrix"],
    lean: ["Ising2D.realMatrix_fin_one_apply", "Ising2D.realMatrix_conf_one_apply_eq_def_real_identity_matrix", "Ising2D.realMatrix_conf_one_apply"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        " とする。",
        math(String.raw`I_{\mathrm{Mat}(n,\mathbb{R})} \in \mathrm{Mat}(n,\mathbb{R})`),
        "（",
        ref("def_real_matrices"),
        " の記号）を、",
        math(String.raw`s, t \in \{1,\dots,n\}`),
        " について",
      ]),
      displayMath(String.raw`\left(I_{\mathrm{Mat}(n,\mathbb{R})}\right)_{st} := \begin{cases} 1 & (s = t) \\ 0 & (s \neq t) \end{cases} \in \mathbb{R}`),
      paragraph(["で定める。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-06（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。def_identity_matrix は係数が ℂ の単位行列だけを定めており、def_exp (1) の K = ℝ の A^0 := I を定めるブロックが無かったので足した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_real_matrix_vector_product_is_associative",
    kind: "claim",
    title: { text: "実数の行列の積と実数のベクトルへの積の結合律" },
    labels: ["real_matrix_vector_product_is_associative"],
    lean: ["Ising2D.real_matrix_vector_product_is_associative"],
    statement: [
      paragraph([
        math(String.raw`m,n,p \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`P \in \mathrm{Mat}(m,n,\mathbb{R})`),
        "、",
        math(String.raw`Q \in \mathrm{Mat}(n,p,\mathbb{R})`),
        "（",
        ref("def_real_matrices"),
        " の記号）、",
        math(String.raw`x \in \mathbb{R}^p`),
        " とする。このとき",
      ]),
      displayMath(String.raw`(PQ)\,x = P\,(Qx)`),
      paragraph([
        "が成り立つ。",
        math(String.raw`PQ \in \mathrm{Mat}(m,p,\mathbb{R})`),
        " は ",
        ref("def_real_matrix_product"),
        " の積、行列とベクトルの積 ",
        math(String.raw`(PQ)x \in \mathbb{R}^m`),
        "・",
        math(String.raw`Qx \in \mathbb{R}^n`),
        "・",
        math(String.raw`P(Qx) \in \mathbb{R}^m`),
        " は ",
        ref("def_real_matrix_vector_product"),
        " の積である。",
      ]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathbb{R}^m`),
        " の元（実数の ",
        math(String.raw`m`),
        " 個の組）なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,m\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl((PQ)x\bigr)_i
&= \sum_{k=1}^{p} (PQ)_{ik}\,x_k
&&\bigl(\because\ \blkref{def_real_matrix_vector_product}\ (m \to m,\ n \to p,\ P \to PQ,\ x \to x)\bigr)\\
&= \sum_{k=1}^{p} \Bigl(\sum_{j=1}^{n} P_{ij}\,Q_{jk}\Bigr) x_k
&&\bigl(\because\ \blkref{def_real_matrix_product}\ (P \to P,\ Q \to Q)\ \text{を}\ (PQ)_{ik}\ \text{へ、}p\ \text{個の項へ同時に適用}\bigr)\\
&= \sum_{k=1}^{p} x_k \Bigl(\sum_{j=1}^{n} P_{ij}\,Q_{jk}\Bigr)
&&\bigl(\because\ \mathbb{R}\ \text{の乗法の交換律を}\ p\ \text{個の項へ同時に適用}\bigr)\\
&= \sum_{k=1}^{p} \sum_{j=1}^{n} x_k\,(P_{ij}\,Q_{jk})
&&\bigl(\because\ \blkref{finite_sum_of_real_scalar_multiples}\ (m \to n,\ c \to x_k,\ (x_1,\dots,x_n) \to (P_{i1}Q_{1k},\dots,P_{in}Q_{nk}))\ \text{を右辺から左辺へ、}p\ \text{個の項へ同時に適用}\bigr)\\
&= \sum_{k=1}^{p} \sum_{j=1}^{n} (P_{ij}\,Q_{jk})\,x_k
&&\bigl(\because\ \mathbb{R}\ \text{の乗法の交換律を}\ np\ \text{個の項へ同時に適用}\bigr)\\
&= \sum_{k=1}^{p} \sum_{j=1}^{n} P_{ij}\,(Q_{jk}\,x_k)
&&\bigl(\because\ \mathbb{R}\ \text{の乗法の結合律を}\ np\ \text{個の項へ同時に適用}\bigr)\\
&= \sum_{j=1}^{n} \sum_{k=1}^{p} P_{ij}\,(Q_{jk}\,x_k)
&&\bigl(\because\ \blkref{finite_double_sum_of_real_numbers_interchange}\ (n_1 \to p,\ n_2 \to n,\ c_{k,l} \to P_{il}\,(Q_{lk}\,x_k))\bigr)\\
&= \sum_{j=1}^{n} P_{ij} \Bigl(\sum_{k=1}^{p} Q_{jk}\,x_k\Bigr)
&&\bigl(\because\ \blkref{finite_sum_of_real_scalar_multiples}\ (m \to p,\ c \to P_{ij},\ (x_1,\dots,x_p) \to (Q_{j1}x_1,\dots,Q_{jp}x_p))\ \text{を}\ n\ \text{個の項へ同時に適用}\bigr)\\
&= \sum_{j=1}^{n} P_{ij}\,(Qx)_j
&&\bigl(\because\ \blkref{def_real_matrix_vector_product}\ (m \to n,\ n \to p,\ P \to Q,\ x \to x)\ \text{を右辺から左辺へ、}n\ \text{個の項へ同時に適用}\bigr)\\
&= \bigl(P(Qx)\bigr)_i
&&\bigl(\because\ \blkref{def_real_matrix_vector_product}\ (m \to m,\ n \to n,\ P \to P,\ x \to Qx)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`i`),
        " は任意なので、",
        math(String.raw`\mathbb{R}^m`),
        " の二つの元の成分がすべて等しく、",
        math(String.raw`(PQ)x = P(Qx)`),
        " である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-06（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。rayleigh_bounds_operator_norm の帰納法の段 ((W_ℝ)^kW_ℝ)x = (W_ℝ)^k(W_ℝx) が、係数が ℂ の行列の積の結合律 mat_mult_associative（数ベクトルを n 行 1 列の行列とみなす）を実数の行列とベクトルへ当てていたので、def_real_matrix_product と def_real_matrix_vector_product の積について足した。有限和の順序の入れ替えは finite_double_sum_of_real_numbers_interchange を引く（2026-11-06 に足した主張）。数値検証: sagemath/check/real_matrix_vector_product_is_associative/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_real_identity_matrix_is_left_unit_of_real_matrix_vector_product",
    kind: "claim",
    title: { text: "実数の単位行列を実数のベクトルに掛けても変わらない" },
    labels: ["real_identity_matrix_is_left_unit_of_real_matrix_vector_product"],
    lean: ["Ising2D.real_identity_matrix_is_left_unit_of_real_matrix_vector_product"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`x \in \mathbb{R}^n`),
        " とする。",
        math(String.raw`I_{\mathrm{Mat}(n,\mathbb{R})}`),
        " を ",
        ref("def_real_identity_matrix"),
        " の単位行列とすると",
      ]),
      displayMath(String.raw`I_{\mathrm{Mat}(n,\mathbb{R})}\,x = x`),
      paragraph([
        "が成り立つ。左辺の積は ",
        ref("def_real_matrix_vector_product"),
        "（",
        math(String.raw`m \to n,\ n \to n,\ P \to I_{\mathrm{Mat}(n,\mathbb{R})}`),
        "）のものである。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`I := I_{\mathrm{Mat}(n,\mathbb{R})}`),
        " と書き、",
        math(String.raw`r_{\mathbb{C}}`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記とする。両辺はともに ",
        math(String.raw`\mathbb{R}^n`),
        " の元なので、各成分が一致することを示せばよい。",
        math(String.raw`i \in \{1,\dots,n\}`),
        " を取る。",
        math(String.raw`j \in \{1,\dots,n\}`),
        " について ",
        math(String.raw`r_j := I_{ij}\,x_j \in \mathbb{R}`),
        " とおく。",
        math(String.raw`j \neq i`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
(r_j)_{\mathbb{C}}
&= (I_{ij}\,x_j)_{\mathbb{C}}
&&\bigl(\because\ r_j := I_{ij}\,x_j\bigr)\\
&= (0\cdot x_j)_{\mathbb{C}}
&&\bigl(\because\ \blkref{def_real_identity_matrix}\ (s \to i,\ t \to j,\ i \neq j)\bigr)\\
&= (0)_{\mathbb{C}}
&&\bigl(\because\ \blkref{real_zero_times_is_zero}\ (x \to x_j)\bigr)\\
&= 0_{\mathbb{C}}
&&\bigl(\because\ \blkref{inclusion_rr_to_cc}\ \text{の略記}\ 0_{\mathbb{C}} = (0)_{\mathbb{C}}\bigr)
\end{aligned}`),
      paragraph([
        "であり、",
        math(String.raw`j = i`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
r_i
&= I_{ii}\,x_i
&&\bigl(\because\ r_j := I_{ij}\,x_j\ (j \to i)\bigr)\\
&= 1\cdot x_i
&&\bigl(\because\ \blkref{def_real_identity_matrix}\ (s, t \to i)\bigr)\\
&= x_i
&&\bigl(\because\ 1\ \text{は}\ \mathbb{R}\ \text{の乗法の単位元}\bigr)
\end{aligned}`),
      paragraph(["である。よって"]),
      displayMath(String.raw`\begin{aligned}
\bigl((Ix)_i\bigr)_{\mathbb{C}}
&= \Bigl(\sum_{j=1}^{n} I_{ij}\,x_j\Bigr)_{\mathbb{C}}
&&\bigl(\because\ \blkref{def_real_matrix_vector_product}\ (m \to n,\ n \to n,\ P \to I,\ x \to x)\bigr)\\
&= \Bigl(\sum_{j=1}^{n} r_j\Bigr)_{\mathbb{C}}
&&\bigl(\because\ r_j := I_{ij}\,x_j\ \text{を}\ n\ \text{個の項へ同時に適用}\bigr)\\
&= \sum_{j=1}^{n} (r_j)_{\mathbb{C}}
&&\bigl(\because\ \blkref{real_inclusion_preserves_finite_sum}\ (m \to n,\ r_j \to r_j)\ \text{を右辺から左辺へ}\bigr)\\
&= (r_i)_{\mathbb{C}}
&&\bigl(\because\ \blkref{finite_sum_with_single_nonzero_term}\ (m \to n,\ z_j \to (r_j)_{\mathbb{C}},\ n \to i)\ \text{と、上で示した}\ j \neq i\ \text{のときの}\ (r_j)_{\mathbb{C}} = 0_{\mathbb{C}}\bigr)\\
&= (x_i)_{\mathbb{C}}
&&\bigl(\because\ \text{上で示した}\ r_i = x_i\bigr)
\end{aligned}`),
      paragraph([
        ref("inclusion_rr_to_cc_is_injective"),
        "（",
        math(String.raw`a \to (Ix)_i,\ b \to x_i`),
        "）より ",
        math(String.raw`(Ix)_i = x_i`),
        " である。",
        math(String.raw`i`),
        " は任意なので、",
        math(String.raw`\mathbb{R}^n`),
        " の二つの元の成分がすべて等しく、",
        math(String.raw`Ix = x`),
        " である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-06（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。rayleigh_bounds_operator_norm の k = 0 の段 ‖(W_ℝ)^0x‖ = ‖Ix‖ = ‖x‖ が、係数が ℂ の行列の積の左単位 identity_matrix_is_left_unit_of_mat_mult を実数の単位行列と実数のベクトルへ当てていたので、def_real_identity_matrix と def_real_matrix_vector_product について足した。実数の有限和のうち一つの項のほかが 0 のものを述べるブロックが本文に無いので、和を ℂ へ包含して finite_sum_with_single_nonzero_term を当て、単射性で戻す（n = 1 のときも空の和を使わない）。数値検証: sagemath/check/real_identity_matrix_is_left_unit_of_real_matrix_vector_product/。",
        "2026-11-14（Lean の通しの証明のゴールラインの確認）: j ≠ i の鎖の 3 行目 0·x_j = 0 の名前だけの根拠「ℝ で 0·a = 0（a → x_j）」を real_zero_times_is_zero（x → x_j）の参照に替えた。式は不変。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_real_matrix_vector_product_commutes_with_real_scalar_multiple",
    kind: "claim",
    title: { text: "実数のベクトルを実数倍してから実数の行列を掛けると、積の各成分が同じ実数倍になる" },
    labels: ["real_matrix_vector_product_commutes_with_real_scalar_multiple"],
    lean: ["Ising2D.real_matrix_vector_product_commutes_with_real_scalar_multiple"],
    statement: [
      paragraph([
        math(String.raw`m,n \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`P \in \mathrm{Mat}(m,n,\mathbb{R})`),
        "（",
        ref("def_real_matrices"),
        " の記号）、",
        math(String.raw`c \in \mathbb{R}`),
        "、",
        math(String.raw`u, w \in \mathbb{R}^n`),
        " が、すべての ",
        math(String.raw`k \in \{1,\dots,n\}`),
        " で",
      ]),
      displayMath(String.raw`w_k = c\,u_k`),
      paragraph([
        "（",
        math(String.raw`\mathbb{R}`),
        " の積）を満たすとする。このとき、すべての ",
        math(String.raw`i \in \{1,\dots,m\}`),
        " で",
      ]),
      displayMath(String.raw`(Pw)_i = c\,(Pu)_i`),
      paragraph([
        "が成り立つ。積 ",
        math(String.raw`Pw,\ Pu \in \mathbb{R}^m`),
        " は ",
        ref("def_real_matrix_vector_product"),
        " の積、右辺の ",
        math(String.raw`c\,(Pu)_i`),
        " は ",
        math(String.raw`\mathbb{R}`),
        " の積である。",
        math(String.raw`\mathbb{R}`),
        " を使うのは、熱力学極限の章で、成分が実数の値をとる行列とベクトルにこの主張を使うためである。",
        "証明は ",
        math(String.raw`\mathbb{R}`),
        " の乗法の結合律・交換律と有限和だけを使い、極限・完備性を使わない。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,m\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
(Pw)_i
&= \sum_{j=1}^{n} P_{ij}\,w_j
&&\bigl(\because\ \blkref{def_real_matrix_vector_product}\ (m \to m,\ n \to n,\ P \to P,\ x \to w)\bigr)\\
&= \sum_{j=1}^{n} P_{ij}\,(c\,u_j)
&&\bigl(\because\ \text{仮定}\ w_k = c\,u_k\ (k \to j)\ \text{を}\ n\ \text{個の項へ同時に適用}\bigr)\\
&= \sum_{j=1}^{n} (P_{ij}\,c)\,u_j
&&\bigl(\because\ \mathbb{R}\ \text{の乗法の結合律を}\ n\ \text{個の項へ同時に適用}\bigr)\\
&= \sum_{j=1}^{n} (c\,P_{ij})\,u_j
&&\bigl(\because\ \mathbb{R}\ \text{の乗法の交換律を}\ n\ \text{個の項へ同時に適用}\bigr)\\
&= \sum_{j=1}^{n} c\,(P_{ij}\,u_j)
&&\bigl(\because\ \mathbb{R}\ \text{の乗法の結合律を}\ n\ \text{個の項へ同時に適用}\bigr)\\
&= c\sum_{j=1}^{n} P_{ij}\,u_j
&&\bigl(\because\ \blkref{finite_sum_of_real_scalar_multiples}\ (m \to n,\ c \to c,\ x_j \to P_{ij}\,u_j)\bigr)\\
&= c\,(Pu)_i
&&\bigl(\because\ \blkref{def_real_matrix_vector_product}\ (m \to m,\ n \to n,\ P \to P,\ x \to u)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        math(String.raw`i`),
        " は任意なので主張が成り立つ。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-07（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。c_between_Lambda_half_and_twice_Lambda_half の Step 2 は、v̂_k := v_k/‖v‖ について ε_ℝv = v から ε_ℝv̂ = v̂ が従うことを書いていなかった。実数の行列とベクトルの積が実数倍と交換することを述べるブロックが本文に無いので、その行を参照に替えるために足した。ℝ^n の元の実数倍は本文で定めていないので、w を成分の等式で与える（real_bilinear_value_of_scalar_multiple_vector と同じ）。引く def_real_matrix_vector_product の記号 x とぶつからないよう、ベクトルを u・w と書く。数値検証: sagemath/check/real_matrix_vector_product_commutes_with_real_scalar_multiple/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_real_matrix_of_real_entry_matrix_preserves_product",
    kind: "claim",
    title: { tex: String.raw`\varrho_{\mathbb{C}\to\mathbb{R}} \text{ は積を保つ}` },
    labels: ["real_matrix_of_real_entry_matrix_preserves_product"],
    lean: ["Ising2D.real_matrix_of_real_entry_matrix_preserves_product", "Ising2D.real_matrix_of_real_entry_matrix_preserves_product_tensorPow", "Ising2D.realMatrixOfRealEntries_tensorPow_apply_eq_fin"],
    statement: [
      paragraph([
        math(String.raw`m,n,p \in \mathbb{Z}_{\geq 1}`),
        " とし、",
        math(String.raw`A \in \mathrm{Mat}^{\mathrm{re}}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`B \in \mathrm{Mat}^{\mathrm{re}}(n,p,\mathbb{C})`),
        "（",
        ref("def_real_matrix_of_real_entry_matrix"),
        " の記号）とする。",
        ref("product_of_real_entry_matrices_has_real_entries"),
        " より ",
        math(String.raw`AB \in \mathrm{Mat}^{\mathrm{re}}(m,p,\mathbb{C})`),
        "（",
        ref("mat_mult"),
        " の積）であり、",
      ]),
      displayMath(String.raw`(AB)_{\mathbb{R}} = A_{\mathbb{R}}\,B_{\mathbb{R}}`),
      paragraph([
        "が成り立つ。左辺は ",
        ref("def_real_matrix_of_real_entry_matrix"),
        "（",
        math(String.raw`m \to m,\ n \to p,\ B \to AB`),
        "）の略記、右辺の ",
        math(String.raw`A_{\mathbb{R}} \in \mathrm{Mat}(m,n,\mathbb{R})`),
        " と ",
        math(String.raw`B_{\mathbb{R}} \in \mathrm{Mat}(n,p,\mathbb{R})`),
        " の積は ",
        ref("def_real_matrix_product"),
        " のものである。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,m\}`),
        "、",
        math(String.raw`k \in \{1,\dots,p\}`),
        " を任意に取る。",
        math(String.raw`r_{\mathbb{C}}`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記である。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(((AB)_{\mathbb{R}})_{ik}\bigr)_{\mathbb{C}}
&= (AB)_{ik}
&&(\because \blkref{def_real_matrix_of_real_entry_matrix}\ (m \to m,\ n \to p,\ B \to AB)) \\
&= \sum_{j=1}^{n} A_{ij}B_{jk}
&&(\because \blkref{mat_mult}) \\
&= \sum_{j=1}^{n} \bigl((A_{\mathbb{R}})_{ij}\bigr)_{\mathbb{C}}\,\bigl((B_{\mathbb{R}})_{jk}\bigr)_{\mathbb{C}}
&&(\because \blkref{def_real_matrix_of_real_entry_matrix}\ (m \to m,\ n \to n,\ B \to A\ \text{と}\ m \to n,\ n \to p,\ B \to B)\ \text{を}\ n\ \text{個の項へ同時に適用}) \\
&= \sum_{j=1}^{n} \bigl((A_{\mathbb{R}})_{ij}(B_{\mathbb{R}})_{jk}\bigr)_{\mathbb{C}}
&&(\because \blkref{real_inclusion_preserves_product}\ (a \to (A_{\mathbb{R}})_{ij},\ b \to (B_{\mathbb{R}})_{jk})\ \text{を}\ n\ \text{個の項へ同時に適用}) \\
&= \Bigl(\sum_{j=1}^{n} (A_{\mathbb{R}})_{ij}(B_{\mathbb{R}})_{jk}\Bigr)_{\mathbb{C}}
&&(\because \blkref{real_inclusion_preserves_finite_sum}\ (m \to n,\ r_j \to (A_{\mathbb{R}})_{ij}(B_{\mathbb{R}})_{jk})) \\
&= \bigl((A_{\mathbb{R}}B_{\mathbb{R}})_{ik}\bigr)_{\mathbb{C}}
&&(\because \blkref{def_real_matrix_product}\ (P \to A_{\mathbb{R}},\ Q \to B_{\mathbb{R}}))
\end{aligned}`),
      paragraph([
        ref("inclusion_rr_to_cc_is_injective"),
        "（",
        math(String.raw`a \to ((AB)_{\mathbb{R}})_{ik},\ b \to (A_{\mathbb{R}}B_{\mathbb{R}})_{ik}`),
        "）より ",
        math(String.raw`((AB)_{\mathbb{R}})_{ik} = (A_{\mathbb{R}}B_{\mathbb{R}})_{ik}`),
        " である。",
        math(String.raw`i, k`),
        " は任意なので、",
        math(String.raw`\mathrm{Mat}(m,p,\mathbb{R})`),
        " の二つの元の成分がすべて等しく、",
        ref("def_real_matrices"),
        " の行列の等号より ",
        math(String.raw`(AB)_{\mathbb{R}} = A_{\mathbb{R}}B_{\mathbb{R}}`),
        " である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-06（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。W の冪のトレースを W_ℝ の冪のトレースとして読む（trace_of_W_power_via_W_real）のに、ϱ が積を保つことを述べる主張が本文に無かったので足した。数値検証: sagemath/check/real_matrix_of_real_entry_matrix_preserves_product/。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_real_matrix_of_real_entry_matrix_preserves_power",
    kind: "claim",
    title: { tex: String.raw`\varrho_{\mathbb{C}\to\mathbb{R}} \text{ は冪を保つ}` },
    labels: ["real_matrix_of_real_entry_matrix_preserves_power"],
    lean: ["Ising2D.real_matrix_of_real_entry_matrix_preserves_power", "Ising2D.matrix_pow_hasRealEntries", "Ising2D.identity_matrix_hasRealEntries", "Ising2D.identity_matrix_entry_eq_real_identity_entry", "Ising2D.real_matrix_of_real_entry_matrix_preserves_power_tensorPow", "Ising2D.matrix_pow_hasRealEntries_tensorPow", "Ising2D.identity_matrix_tensorPow_hasRealEntries"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}^{\mathrm{re}}(n,n,\mathbb{C})`),
        "（",
        ref("def_real_matrix_of_real_entry_matrix"),
        " の記号）とする。すべての ",
        math(String.raw`q \in \mathbb{Z}_{\geq 0}`),
        " について、",
        math(String.raw`A^q`),
        "（",
        ref("def_matrix_power"),
        " の ",
        math(String.raw`K = \mathbb{C}`),
        " の冪）の成分はすべて実数（",
        ref("def_matrix_with_real_entries"),
        "）であり、",
      ]),
      displayMath(String.raw`(A^q)_{\mathbb{R}} = (A_{\mathbb{R}})^q`),
      paragraph([
        "が成り立つ。左辺は ",
        ref("def_real_matrix_of_real_entry_matrix"),
        "（",
        math(String.raw`m \to n,\ n \to n,\ B \to A^q`),
        "）の略記、右辺は ",
        ref("def_matrix_power"),
        " の ",
        math(String.raw`K = \mathbb{R}`),
        " の冪（積は ",
        ref("def_real_matrix_product"),
        "、",
        math(String.raw`(A_{\mathbb{R}})^0`),
        " は ",
        ref("def_real_identity_matrix"),
        " の ",
        math(String.raw`I_{\mathrm{Mat}(n,\mathbb{R})}`),
        "）である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`q`),
        " についての帰納法で示す。",
        math(String.raw`r_{\mathbb{C}}`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記、",
        math(String.raw`I := I_{\mathrm{Mat}(n,\mathbb{C})}`),
        "（",
        ref("def_identity_matrix"),
        "）と書く。",
      ]),
      paragraph([
        math(String.raw`q = 0`),
        " のとき、",
        math(String.raw`A^0 = I`),
        "（",
        ref("def_matrix_power"),
        "、",
        math(String.raw`K = \mathbb{C}`),
        "）である。",
        math(String.raw`s, t \in \{1,\dots,n\}`),
        " を任意に取ると",
      ]),
      displayMath(String.raw`\begin{aligned}
I_{st}
&= \delta_{st}
&&(\because \blkref{def_identity_matrix}) \\
&= \begin{cases} 1_{\mathbb{C}} & (s = t) \\ 0_{\mathbb{C}} & (s \neq t) \end{cases}
&&(\because \blkref{def_kronecker_delta}) \\
&= \begin{cases} (1)_{\mathbb{C}} & (s = t) \\ (0)_{\mathbb{C}} & (s \neq t) \end{cases}
&&(\because \blkref{inclusion_rr_to_cc}\ \text{の略記}\ 1_{\mathbb{C}} = (1)_{\mathbb{C}},\ 0_{\mathbb{C}} = (0)_{\mathbb{C}}) \\
&= \bigl((I_{\mathrm{Mat}(n,\mathbb{R})})_{st}\bigr)_{\mathbb{C}}
&&(\because \blkref{def_real_identity_matrix})
\end{aligned}`),
      paragraph([
        "なので、",
        math(String.raw`(I_{\mathrm{Mat}(n,\mathbb{R})})_{st} \in \mathbb{R}`),
        " が ",
        ref("def_matrix_with_real_entries"),
        " の ",
        math(String.raw`r`),
        " に当たり、",
        math(String.raw`A^0 = I`),
        " の成分はすべて実数である。さらに",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(((A^0)_{\mathbb{R}})_{st}\bigr)_{\mathbb{C}}
&= (A^0)_{st}
&&(\because \blkref{def_real_matrix_of_real_entry_matrix}\ (m \to n,\ n \to n,\ B \to A^0)) \\
&= I_{st}
&&(\because \blkref{def_matrix_power}\ \text{の}\ A^0 := I\ (K = \mathbb{C})) \\
&= \bigl((I_{\mathrm{Mat}(n,\mathbb{R})})_{st}\bigr)_{\mathbb{C}}
&&(\because \text{上の鎖}) \\
&= \bigl(((A_{\mathbb{R}})^0)_{st}\bigr)_{\mathbb{C}}
&&(\because \blkref{def_matrix_power}\ \text{の}\ (A_{\mathbb{R}})^0 := I\ (K = \mathbb{R}\text{、}I = I_{\mathrm{Mat}(n,\mathbb{R})}\ \text{は}\ \blkref{def_real_identity_matrix}))
\end{aligned}`),
      paragraph([
        "であり、",
        ref("inclusion_rr_to_cc_is_injective"),
        "（",
        math(String.raw`a \to ((A^0)_{\mathbb{R}})_{st},\ b \to ((A_{\mathbb{R}})^0)_{st}`),
        "）より ",
        math(String.raw`((A^0)_{\mathbb{R}})_{st} = ((A_{\mathbb{R}})^0)_{st}`),
        " である。",
        math(String.raw`s, t`),
        " は任意なので、",
        math(String.raw`\mathrm{Mat}(n,\mathbb{R})`),
        " の二つの元の成分がすべて等しく、",
        ref("def_real_matrices"),
        " の行列の等号より ",
        math(String.raw`(A^0)_{\mathbb{R}} = (A_{\mathbb{R}})^0`),
        " である。",
      ]),
      paragraph([
        math(String.raw`q`),
        " で主張が成り立つとする。",
        math(String.raw`A^{q+1} = A^qA`),
        "（",
        ref("def_matrix_power"),
        "、",
        math(String.raw`K = \mathbb{C}`),
        "）であり、帰納法の仮定より ",
        math(String.raw`A^q`),
        " の成分はすべて実数、仮定より ",
        math(String.raw`A`),
        " の成分はすべて実数なので、",
        ref("product_of_real_entry_matrices_has_real_entries"),
        "（",
        math(String.raw`m, n, p \to n,\ A \to A^q,\ B \to A`),
        "）より ",
        math(String.raw`A^{q+1}`),
        " の成分はすべて実数である。さらに",
      ]),
      displayMath(String.raw`\begin{aligned}
(A^{q+1})_{\mathbb{R}}
&= (A^qA)_{\mathbb{R}}
&&(\because \blkref{def_matrix_power}\ \text{の}\ A^{q+1} := A^qA\ (K = \mathbb{C})) \\
&= (A^q)_{\mathbb{R}}\,A_{\mathbb{R}}
&&(\because \blkref{real_matrix_of_real_entry_matrix_preserves_product}\ (m, n, p \to n,\ A \to A^q,\ B \to A)) \\
&= (A_{\mathbb{R}})^q\,A_{\mathbb{R}}
&&(\because \text{帰納法の仮定}) \\
&= (A_{\mathbb{R}})^{q+1}
&&(\because \blkref{def_matrix_power}\ \text{の}\ (A_{\mathbb{R}})^{q+1} := (A_{\mathbb{R}})^qA_{\mathbb{R}}\ (K = \mathbb{R}\text{、積は}\ \blkref{def_real_matrix_product}))
\end{aligned}`),
      paragraph([
        "である。よって ",
        math(String.raw`q + 1`),
        " でも主張が成り立つ。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-06（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。W の冪のトレースを W_ℝ の冪のトレースとして読む（trace_of_W_power_via_W_real）のに、ϱ が冪を保つことを述べる主張が本文に無かったので足した。数値検証: sagemath/check/real_matrix_of_real_entry_matrix_preserves_power/。",
      ],
    },
  },
  {
    id: "linear_space_general_001_theorem_tensor_product_basis",
    kind: "theorem",
    origin: { path: "_old/typst/parts/002_線型空間の一般論/000_theorem_テンソル積の基底は基底のテンソル積.typ", ordinal: 1 },
    title: { text: "クロネッカー積がつくる基底" },
    labels: ["tensor_basis"],
    statement: [
      paragraph([
        math(String.raw`M \in \mathbb{Z}_{\geq 1}`),
        " とし、記号は ",
        ref("def_kronecker"),
        " のものとする。",
        math(String.raw`\mathrm{Mat}(2,\mathbb{C})`),
        " の行列単位を ",
        math(String.raw`E_{ij}`),
        "（",
        math(String.raw`(i,j)`),
        " 成分が ",
        math(String.raw`1`),
        " で他の成分が ",
        math(String.raw`0`),
        "、",
        math(String.raw`i,j\in\{1,2\}`),
        "）、",
        math(String.raw`\mathbb{C}^2`),
        " の標準基底を ",
        math(String.raw`e_1=(1,0),\ e_2=(0,1)`),
        " とする。",
        math(String.raw`I=(i_1,\dots,i_M),\ J=(j_1,\dots,j_M)\in\mathcal{I}_M`),
        " について",
      ]),
      displayMath(
        String.raw`E_{I,J} := E_{i_1j_1}\boxtimes\cdots\boxtimes E_{i_Mj_M} \in \mathrm{Mat}(2^M,\mathbb{C}),
\qquad
f_I := e_{i_1}\boxtimes\cdots\boxtimes e_{i_M} \in \mathbb{C}^{2^M}`,
      ),
      paragraph(["とおく。次が成り立つ。"]),
      list([
        [
          "(1) 族 ",
          math(String.raw`\left(E_{I,J}\right)_{I,J\in\mathcal{I}_M}`),
          " は ",
          math(String.raw`\mathrm{Mat}(2^M,\mathbb{C})`),
          " の ",
          math(String.raw`\mathbb{C}`),
          "-基底（",
          ref("def_basis_indexed_by_finite_set"),
          "）である。特に ",
          math(String.raw`\dim_{\mathbb{C}}\mathrm{Mat}(2^M,\mathbb{C}) = 4^M`),
          "（",
          ref("def_dimension"),
          "）。",
        ],
        [
          "(2) 族 ",
          math(String.raw`\left(f_I\right)_{I\in\mathcal{I}_M}`),
          " は ",
          math(String.raw`\mathbb{C}^{2^M}`),
          " の ",
          math(String.raw`\mathbb{C}`),
          "-基底（",
          ref("def_basis_indexed_by_finite_set"),
          "）である。特に ",
          math(String.raw`\dim_{\mathbb{C}}\mathbb{C}^{2^M}=2^M`),
          "（",
          ref("def_dimension"),
          "）。",
        ],
      ]),
      paragraph([
        "(1) は ",
        math(String.raw`2^M`),
        " 次の複素正方行列全体 ",
        math(String.raw`\mathrm{Mat}(2^M,\mathbb{C})`),
        " の基底についての主張、(2) は ",
        math(String.raw`2^M`),
        " 次元（",
        ref("dimension_of_matrix_space"),
        "）の数ベクトル全体 ",
        math(String.raw`\mathbb{C}^{2^M}`),
        " の基底についての主張である。",
      ]),
    ],
    proof: [
      paragraph([
        "Step 1: (2)。",
        math(String.raw`(e_i)_t=\delta_{it}`),
        " であるから、",
        math(String.raw`K=(k_1,\dots,k_M)\in\mathcal{I}_M`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(f_I)_{\nu(K)}
&= \prod_{k=1}^{M}(e_{i_k})_{k_k}
&&(\because \blkref{def_kronecker} \text{ のクロネッカー積の成分の定め方}) \\
&= \prod_{k=1}^{M}\delta_{i_kk_k}
&&(\because (e_i)_t=\delta_{it}) \\
&= \begin{cases}1 & (I=K)\\ 0 & (I\neq K)\end{cases}
&&(\because I=K \text{ ならばどの因子も } 1\text{、}
I\neq K \text{ ならば } i_k\neq k_k \text{ となる } k \text{ があってその因子が } 0)
\end{aligned}`,
      ),
      paragraph([
        "すなわち ",
        math(String.raw`f_I`),
        " は第 ",
        math(String.raw`\nu(I)`),
        " 成分だけが ",
        math(String.raw`1`),
        " で他が ",
        math(String.raw`0`),
        " の数ベクトル、つまり ",
        math(String.raw`f_I = e_{\nu(I)}`),
        "（",
        math(String.raw`e_t`),
        " は ",
        ref("matrix_units_form_basis"),
        "（",
        math(String.raw`m \to 2^M,\ n \to 1`),
        "）の ",
        math(String.raw`\mathbb{C}^{2^M}`),
        " の標準基底の第 ",
        math(String.raw`t`),
        " 元）である。",
        math(String.raw`\nu`),
        " が全単射だから ",
        math(String.raw`\pi := \nu^{-1} : \{1,\dots,2^M\} \to \mathcal{I}_M`),
        " も全単射で、",
        math(String.raw`f_{\pi(t)} = e_t`),
        " なので、族 ",
        math(String.raw`(f_{\pi(1)},\dots,f_{\pi(2^M)})`),
        " は標準基底 ",
        math(String.raw`(e_1,\dots,e_{2^M})`),
        " に一致し、",
        ref("matrix_units_form_basis"),
        "（",
        math(String.raw`m \to 2^M,\ n \to 1,\ \pi(t) := (t,1)`),
        "）より ",
        math(String.raw`\mathbb{C}^{2^M}`),
        " の基底（",
        ref("def_basis"),
        "）である。",
        ref("def_basis_indexed_by_finite_set"),
        " より族 ",
        math(String.raw`(f_I)_{I\in\mathcal{I}_M}`),
        " は ",
        math(String.raw`\mathbb{C}^{2^M}`),
        " の基底であり、",
        ref("def_dimension"),
        " より ",
        math(String.raw`\dim_{\mathbb{C}}\mathbb{C}^{2^M}=\#\mathcal{I}_M=2^M`),
        "。",
      ]),
      paragraph([
        "Step 2: (1)。同様に ",
        math(String.raw`(E_{ij})_{st}=\delta_{is}\delta_{jt}`),
        " であるから、",
        math(String.raw`K,L\in\mathcal{I}_M`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left(E_{I,J}\right)_{\nu(K),\nu(L)}
&= \prod_{k=1}^{M}(E_{i_kj_k})_{k_kl_k}
&&(\because \blkref{def_kronecker} \text{ のクロネッカー積の成分の定め方}) \\
&= \prod_{k=1}^{M}\delta_{i_kk_k}\delta_{j_kl_k}
&&(\because (E_{ij})_{st}=\delta_{is}\delta_{jt}) \\
&= \begin{cases}1 & (I=K \text{ かつ } J=L)\\ 0 & (\text{それ以外})\end{cases}
&&(\because I=K \text{ かつ } J=L \text{ ならばどの因子も } 1\text{、}
\text{そうでなければ } 0 \text{ となる因子がある})
\end{aligned}`,
      ),
      paragraph([
        "すなわち ",
        math(String.raw`E_{I,J}`),
        " は ",
        math(String.raw`(\nu(I),\nu(J))`),
        " 成分だけが ",
        math(String.raw`1`),
        " で他が ",
        math(String.raw`0`),
        " の ",
        math(String.raw`2^M`),
        " 次行列、つまり ",
        math(String.raw`E_{I,J} = E^{(2^M,2^M)}_{\nu(I)\nu(J)}`),
        "（",
        ref("matrix_units_form_basis"),
        "（",
        math(String.raw`m, n \to 2^M`),
        "）の行列単位）である。",
        math(String.raw`\kappa : \{1,\dots,4^M\} \to \{1,\dots,2^M\}\times\{1,\dots,2^M\}`),
        " を全単射とし（元の個数が ",
        math(String.raw`2^M\cdot 2^M = 4^M`),
        " なので存在する）、",
        math(String.raw`\kappa(t) = (\kappa_1(t),\kappa_2(t))`),
        " と書いて ",
        math(String.raw`\pi(t) := \bigl(\nu^{-1}(\kappa_1(t)),\ \nu^{-1}(\kappa_2(t))\bigr) \in \mathcal{I}_M\times\mathcal{I}_M`),
        " とおく。",
        math(String.raw`\nu`),
        " が全単射だから ",
        math(String.raw`\pi : \{1,\dots,4^M\} \to \mathcal{I}_M\times\mathcal{I}_M`),
        " も全単射で、",
        math(String.raw`E_{\pi(t)} = E^{(2^M,2^M)}_{\kappa_1(t)\kappa_2(t)}`),
        " である。",
        ref("matrix_units_form_basis"),
        "（",
        math(String.raw`m, n \to 2^M,\ \pi \to \kappa`),
        "）より族 ",
        math(String.raw`(E_{\pi(1)},\dots,E_{\pi(4^M)})`),
        " は ",
        math(String.raw`\mathrm{Mat}(2^M,\mathbb{C})`),
        " の基底（",
        ref("def_basis"),
        "）であり、",
        ref("def_basis_indexed_by_finite_set"),
        " より族 ",
        math(String.raw`(E_{I,J})_{I,J\in\mathcal{I}_M}`),
        " は基底である。",
        ref("def_dimension"),
        " より ",
        math(String.raw`\dim_{\mathbb{C}}\mathrm{Mat}(2^M,\mathbb{C})=\#(\mathcal{I}_M\times\mathcal{I}_M)=4^M`),
        "。",
      ]),
    ],
    conversion: {
      status: "converted",
      notes: [
        "抽象テンソル積の記法を廃した（README のゴール設定 2 節）。Mat(2,C)^{⊗M}（抽象テンソル冪）を具体的な行列空間 Mat(2^M,C) へ、(C^2)^{⊗M} を数ベクトル空間 C^{2^M} へ置き換えた。主張・証明の内容と段階構造・ラベルは変えていない。",
        "原文(Typst)のステートメントは「単一のテンソル積が基底である」と読め、" +
          "かつ V の次元とテンソル冪の階数に同じ記号 m を二重使用していた。" +
          "Lean 形式化(lean/Ising2D/MathematicalTools/KroneckerProductAndMultiFactorBasis/TheoremTensorBasis.lean)で判明したため、" +
          "原文側を修正し本ブロックも同期済み。",
        "さらに本ブロックは「任意の体 K 上の任意の n 次元線型空間のテンソル冪の基底」という" +
          "抽象テンソル積の一般論だった。README 2 節がまさにこの主張（基底のテンソル積が基底）を" +
          "本文に置くことを禁じているため、クロネッカー積（<def_kronecker>）についての具体的な主張" +
          "（行列単位のクロネッカー積が Mat(2^M,C) の基底、次元は 4^M）へ置き換えた。" +
          "ラベル <tensor_basis> は参照元（<centralizer_is_scalar>, <Z_Y_linearly_independent>, " +
          "<def_end_iso>, <Z_Y_generate_algebra>, 008 章）を保つためそのままにしている。" +
          "抽象的な見方は notes/002_linear_space_general.ts へ退避した。",
        "参照元が必要とする形はそれぞれ、(1) 行列単位（<centralizer_is_scalar>, <def_end_iso>）、" +
          "(2) 一般の基底 {I,σ^x,σ^y,σ^z}（<Z_Y_linearly_independent>, <Z_Y_generate_algebra>, 008 章）、" +
          "(3) 数ベクトルの標準基底（<def_end_iso> の F の基底）であるため、3 つの形を並べた。",
        "式変形の書き方の統一（2026-08-10）。Step 1 と Step 2 の式が、3 つの等号を 1 行へ潰したうえで" +
          "行末の (∵ ⊠ の定義) を式全体へ 1 つだけ付けていた。どの等号がその根拠によるのかが" +
          "式から読み取れないので、1 行 1 等号の鎖へ分け、各行の末尾に根拠を置いた" +
          "（クロネッカー積の成分の定め方・成分の定義・添字の一致による場合分けの 3 つが" +
          "別々の根拠であることが、これで式の上に現れる）。あわせて、クロネッカー積の成分を" +
          "取り出す段を明示的な 1 段として書き（Step 2 では (E_{i_k j_k})_{k_k l_k} の積を経由する）、" +
          "引いたブロック <def_kronecker> への参照を式の直後に置いた。" +
          "主張と証明の中身、および Step の分け方は変えていない。",
        "2026-09-02 の式変形統一で、Step 1 と Step 2 の二本の鎖の根拠 6 行を行中の \\quad (\\because …) から" +
          "他の証明と同じ行末の根拠列（aligned の &&）へ揃えた。内容・式変形・根拠・参照は変えていない。",
        "2026-11-13（Lean の通しの証明のゴールラインの確認）: Step 4（(2)）は、行列単位を 𝓑 で展開して張ることを示したうえで、元数 4^M と次元 4^M の一致から Step 3 (b) で基底としていた。Step 3 (b) の前提の (a)「張る有限族の元数は次元以上」は本文で証明していない一般論なので、張ることを kronecker_family_of_spanning_family_spans、線型独立であることを kronecker_family_of_independent_family_is_independent で示し、張りかつ線型独立なので基底とする形に書き直した。主張は変えていない。Step 5 は「Step 4 とまったく同じ議論を行えばよい」と書いていたので、書き直す前の Step 4 の議論（展開の代入、j についての帰納法、f_I の展開の表示式、元数と次元の一致と Step 3 (b)）を数ベクトルについて自分で述べる形にした（Step 5 の論法は変えていない）。数値検証: sagemath/check/172_tensor_basis/check_02_kronecker_family_of_basis.sage。Step 3 は Step 5 がまだ使う。",
        "2026-11-13（Lean の通しの証明のゴールラインの確認）: (3) の一般の基底 {u_1,u_2} についての前半と、その証明の Step 5、Step 5 だけが使っていた Step 3（張る有限族の元数は次元以上、という本文で証明していない一般論）を参照用ノート notes/claims_unused_by_chapter_goals_not_adopted.ts へ退避した。理由: 本文で tensor_basis (3) を引く箇所（004 章の f_I が F の基底であること）は標準基底の場合だけを使い、一般の基底の側はどこからも使われない。(3) は (f_I) が基底で次元が 2^M という主張にし、その証明は旧 Step 1 のまま。旧 Step 4（(2)）を Step 3 とした。数値検証: sagemath/check/172_tensor_basis/ から Step 5 の検算を外した。",
        "2026-11-13（Lean の通しの証明のゴールラインの確認）: (2)（Mat(2,C) の任意の基底のクロネッカー積の族は Mat(2^M,C) の基底）とその証明の Step 3 を参照用ノート notes/claims_unused_by_chapter_goals_not_adopted.ts へ退避した。理由: Z_Y_generate_algebra は kronecker_family_of_spanning_family_spans を、Z_Y_linearly_independent は kronecker_family_of_independent_family_is_independent を直接引くようになり、(2) は本文のどこからも引かれない。旧 (3)（(f_I) が基底で次元が 2^M）を (2) とし、引く側（004 章の def_end_iso）の「(3) と (1)」を「(2) と (1)」に直した。証明は Step 1（いまの (2)）と Step 2（(1)）のまま。数値検証: sagemath/check/172_tensor_basis/ から (2) の検算 check_02 を外した。",
        "2026-11-21: 基底・次元を定義せずに使っていたので、主張の「ℂ-基底」に def_basis_indexed_by_finite_set、「dim_ℂ」に def_dimension を引いた。証明の「標準基底全体・行列単位全体と一致し、成分比較で一意に書けるから基底」を、行列単位の族が基底であること（matrix_units_form_basis）と、添字集合を 1, …, 2^M・1, …, 4^M へ並べる全単射（ν^{-1} と κ を通したもの）で述べ直した。主張は変えていない。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_kronecker_family_of_spanning_family_spans",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 1 },
    title: { text: "張る族のクロネッカー積の族は全体を張る" },
    labels: ["kronecker_family_of_spanning_family_spans"],
    lean: ["Ising2D.kronecker_family_of_spanning_family_spans"],
    statement: [
      paragraph([
        math(String.raw`M \in \mathbb{Z}_{\geq 1}`),
        " とし、記号は ",
        ref("def_kronecker"),
        " のものとする。",
        math(String.raw`b_1,b_2,b_3,b_4 \in \mathrm{Mat}(2,\mathbb{C})`),
        " は ",
        math(String.raw`\mathrm{Mat}(2,\mathbb{C})`),
        " を ",
        math(String.raw`\mathbb{C}`),
        " 上張る（",
        ref("def_spanning_family"),
        "）、すなわち任意の ",
        math(String.raw`A \in \mathrm{Mat}(2,\mathbb{C})`),
        " について ",
        math(String.raw`c_1,c_2,c_3,c_4 \in \mathbb{C}`),
        " があって ",
        math(String.raw`A = \sum_{a=1}^{4} c_a b_a`),
        " と書けるとする。",
        math(String.raw`\mathcal{P} := \{1,2,3,4\}^M`),
        "、",
        math(String.raw`N := 4^M`),
        " とし、",
        math(String.raw`\pi : \{1,\dots,N\} \to \mathcal{P}`),
        " を全単射（",
        math(String.raw`\#\mathcal{P} = 4^M`),
        " なので存在する。",
        math(String.raw`\#\mathcal{P} = 4^M`),
        " は ",
        math(String.raw`\mathcal{P}`),
        " の元が各成分 4 通りの選び方の ",
        math(String.raw`M`),
        " 個の組であることによる）として、",
        math(String.raw`q \in \{1,\dots,N\}`),
        " について ",
        math(String.raw`\pi(q) = (\pi(q)_1,\dots,\pi(q)_M)`),
        " と書き",
      ]),
      displayMath(
        String.raw`F_q := b_{\pi(q)_1}\boxtimes\cdots\boxtimes b_{\pi(q)_M} \in \mathrm{Mat}(2^M,\mathbb{C})`,
      ),
      paragraph([
        "とおく。このとき族 ",
        math(String.raw`(F_q)_{q\in\{1,\dots,N\}}`),
        "（",
        math(String.raw`\left(b_{a_1}\boxtimes\cdots\boxtimes b_{a_M}\right)_{(a_1,\dots,a_M)\in\mathcal{P}}`),
        " を ",
        math(String.raw`\pi`),
        " で並べたもの）は ",
        math(String.raw`\mathrm{Mat}(2^M,\mathbb{C})`),
        " を ",
        math(String.raw`\mathbb{C}`),
        " 上張る（",
        ref("def_spanning_family"),
        "）。すなわち任意の ",
        math(String.raw`X \in \mathrm{Mat}(2^M,\mathbb{C})`),
        " について ",
        math(String.raw`d_1,\dots,d_N \in \mathbb{C}`),
        " があって ",
        math(String.raw`X = \sum_{q=1}^{N} d_q F_q`),
        " と書ける。有限和は ",
        ref("def_finite_sum_of_matrices"),
        "、スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        " による。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`\mathcal{S} := \left\{\sum_{q=1}^{N} d_q F_q : d_1,\dots,d_N \in \mathbb{C}\right\} \subseteq \mathrm{Mat}(2^M,\mathbb{C})`),
        " とおく。示すべきことは ",
        math(String.raw`\mathrm{Mat}(2^M,\mathbb{C}) \subseteq \mathcal{S}`),
        " である。",
      ]),
      paragraph([
        "Step 1: ",
        math(String.raw`\mathcal{S}`),
        " は ",
        math(String.raw`\mathbb{C}`),
        "-線型結合（",
        ref("def_linear_combination"),
        "）について閉じる。すなわち ",
        math(String.raw`r \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`X_1,\dots,X_r \in \mathcal{S}`),
        "、",
        math(String.raw`\kappa_1,\dots,\kappa_r \in \mathbb{C}`),
        " について ",
        math(String.raw`\sum_{a=1}^{r}\kappa_a X_a \in \mathcal{S}`),
        "。実際、各 ",
        math(String.raw`a`),
        " について ",
        math(String.raw`X_a = \sum_{q=1}^{N} d^{(a)}_q F_q`),
        "（",
        math(String.raw`d^{(a)}_1,\dots,d^{(a)}_N \in \mathbb{C}`),
        "）と書けるので",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{a=1}^{r}\kappa_a X_a
&= \sum_{a=1}^{r}\kappa_a\Bigl(\sum_{q=1}^{N} d^{(a)}_q F_q\Bigr)
&&(\because\ X_a\ \text{の表示})\\
&= \sum_{a=1}^{r}\sum_{q=1}^{N}\kappa_a\bigl(d^{(a)}_q F_q\bigr)
&&\bigl(\because\ \blkref{finite_sum_of_scalar_multiples}\ \text{を右辺から左辺へ、各}\ a\ \text{へ同時に適用}\bigr)\\
&= \sum_{a=1}^{r}\sum_{q=1}^{N}\bigl(\kappa_a d^{(a)}_q\bigr) F_q
&&\bigl(\because\ \blkref{scalar_multiple_is_associative}\ \text{を各項へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N}\sum_{a=1}^{r}\bigl(\kappa_a d^{(a)}_q\bigr) F_q
&&(\because\ \blkref{finite_double_sum_of_matrices_interchange})\\
&= \sum_{q=1}^{N}\Bigl(\sum_{a=1}^{r}\kappa_a d^{(a)}_q\Bigr) F_q
&&\bigl(\because\ \blkref{finite_sum_of_scalar_multiples_of_one_matrix}\ \text{を各}\ q\ \text{へ同時に適用}\bigr)
\end{aligned}`),
      paragraph([
        "であり、",
        math(String.raw`\sum_{a=1}^{r}\kappa_a d^{(a)}_q \in \mathbb{C}`),
        "（",
        ref("def_finite_sum_of_complex_numbers"),
        "）だから右辺は ",
        math(String.raw`\mathcal{S}`),
        " に属する。",
      ]),
      paragraph([
        "Step 2: ",
        math(String.raw`s \in \{0,1,\dots,M\}`),
        " について次の主張 ",
        math(String.raw`C(s)`),
        " を ",
        math(String.raw`s`),
        " についての帰納法で示す。",
      ]),
      list([
        [
          math(String.raw`C(s)`),
          ": ",
          math(String.raw`A_1,\dots,A_M \in \mathrm{Mat}(2,\mathbb{C})`),
          " が、",
          math(String.raw`s < k \leq M`),
          " のすべての ",
          math(String.raw`k`),
          " について ",
          math(String.raw`A_k \in \{b_1,b_2,b_3,b_4\}`),
          " を満たすならば、",
          math(String.raw`A_1\boxtimes\cdots\boxtimes A_M \in \mathcal{S}`),
          "。",
        ],
      ]),
      paragraph([
        math(String.raw`s = 0`),
        " のとき。すべての ",
        math(String.raw`k`),
        " について ",
        math(String.raw`A_k = b_{a_k}`),
        "（",
        math(String.raw`a_k \in \{1,2,3,4\}`),
        "）と書ける。",
        math(String.raw`q_0 := \pi^{-1}(a_1,\dots,a_M) \in \{1,\dots,N\}`),
        " とおく。",
        math(String.raw`q \neq q_0`),
        " のすべての ",
        math(String.raw`q \in \{1,\dots,N\}`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\delta_{qq_0}F_q
&= 0_{\mathbb{C}}F_q
&&\bigl(\because\ \blkref{def_kronecker_delta}\ (n \to N)\bigr)\\
&= O
&&(\because\ \blkref{zero_scalar_multiple_is_zero_matrix})
\end{aligned}`),
      paragraph(["であり、"]),
      displayMath(String.raw`\begin{aligned}
A_1\boxtimes\cdots\boxtimes A_M
&= b_{a_1}\boxtimes\cdots\boxtimes b_{a_M}
&&(\because\ A_k = b_{a_k})\\
&= F_{q_0}
&&(\because\ q_0\ \text{と}\ F_{q_0}\ \text{の定義})\\
&= 1_{\mathbb{C}}F_{q_0}
&&\bigl(\because\ \blkref{scalar_multiple_by_one}\ \text{を右辺から左辺へ}\bigr)\\
&= \delta_{q_0q_0}F_{q_0}
&&\bigl(\because\ \blkref{def_kronecker_delta}\ (n \to N)\bigr)\\
&= \sum_{q=1}^{N}\delta_{qq_0}F_q
&&\bigl(\because\ \blkref{finite_sum_of_matrices_with_single_nonzero_term}\ (r \to N,\ X_a \to \delta_{aq_0}F_a,\ q \to q_0)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "である（最後の行の前提「",
        math(String.raw`a \neq q_0`),
        " なら ",
        math(String.raw`\delta_{aq_0}F_a = O`),
        "」は、この鎖の前に置いた ",
        math(String.raw`\delta_{qq_0}F_q = O`),
        " の式）。右辺は ",
        math(String.raw`d_q := \delta_{qq_0}`),
        " として ",
        math(String.raw`\mathcal{S}`),
        " に属する。",
      ]),
      paragraph([
        math(String.raw`0 \leq s < M`),
        " で ",
        math(String.raw`C(s)`),
        " が成り立つとする。",
        math(String.raw`A_1,\dots,A_M`),
        " は ",
        math(String.raw`s+1 < k \leq M`),
        " のすべての ",
        math(String.raw`k`),
        " について ",
        math(String.raw`A_k \in \{b_1,b_2,b_3,b_4\}`),
        " を満たすとする。仮定より ",
        math(String.raw`A_{s+1} = \sum_{a=1}^{4} c_a b_a`),
        "（",
        math(String.raw`c_1,\dots,c_4 \in \mathbb{C}`),
        "）と書けるので",
      ]),
      displayMath(String.raw`\begin{aligned}
A_1\boxtimes\cdots\boxtimes A_M
&= A_1\boxtimes\cdots\boxtimes\overbrace{\Bigl(\sum_{a=1}^{4} c_a b_a\Bigr)}^{(s+1)\text{th}}\boxtimes\cdots\boxtimes A_M
&&(\because\ A_{s+1}\ \text{の表示})\\
&= \sum_{a=1}^{4} c_a\Bigl(A_1\boxtimes\cdots\boxtimes\overbrace{b_a}^{(s+1)\text{th}}\boxtimes\cdots\boxtimes A_M\Bigr)
&&\bigl(\because\ \blkref{kronecker_multilinear}\ (j \to s+1,\ r \to 4,\ B_a \to b_a)\bigr)
\end{aligned}`),
      paragraph([
        "である。右辺の各 ",
        math(String.raw`a`),
        " の項の因子は、第 ",
        math(String.raw`s+1`),
        " 因子が ",
        math(String.raw`b_a`),
        "、第 ",
        math(String.raw`s+2`),
        " 以降の因子が ",
        math(String.raw`A_k \in \{b_1,b_2,b_3,b_4\}`),
        " なので、",
        math(String.raw`s < k \leq M`),
        " のすべての ",
        math(String.raw`k`),
        " で ",
        math(String.raw`\{b_1,b_2,b_3,b_4\}`),
        " に属する。よって帰納法の仮定 ",
        math(String.raw`C(s)`),
        " により各項のクロネッカー積は ",
        math(String.raw`\mathcal{S}`),
        " に属し、Step 1（",
        math(String.raw`r \to 4,\ \kappa_a \to c_a,\ X_a \to A_1\boxtimes\cdots\boxtimes b_a\boxtimes\cdots\boxtimes A_M`),
        "）により左辺は ",
        math(String.raw`\mathcal{S}`),
        " に属する。すなわち ",
        math(String.raw`C(s+1)`),
        " が成り立つ。",
      ]),
      paragraph([
        "Step 3: 結論。",
        math(String.raw`X \in \mathrm{Mat}(2^M,\mathbb{C})`),
        " を任意に取る。",
        ref("tensor_basis"),
        " (1) より族 ",
        math(String.raw`(E_{I,J})_{I,J\in\mathcal{I}_M}`),
        " は ",
        math(String.raw`\mathrm{Mat}(2^M,\mathbb{C})`),
        " の基底（",
        ref("def_basis_indexed_by_finite_set"),
        "）なので、",
        math(String.raw`\mathcal{I}_M\times\mathcal{I}_M`),
        " の元をその定義の全単射で ",
        math(String.raw`(I_1,J_1),\dots,(I_{N},J_{N})`),
        " と並べると（",
        math(String.raw`\#(\mathcal{I}_M\times\mathcal{I}_M) = 2^M\cdot2^M = N`),
        "）、族 ",
        math(String.raw`(E_{I_1,J_1},\dots,E_{I_N,J_N})`),
        " は ",
        math(String.raw`\mathrm{Mat}(2^M,\mathbb{C})`),
        " を張り（",
        ref("def_basis"),
        "・",
        ref("def_spanning_family"),
        "）、",
        math(String.raw`X = \sum_{t=1}^{N}\kappa_t E_{I_t,J_t}`),
        "（",
        math(String.raw`\kappa_1,\dots,\kappa_N \in \mathbb{C}`),
        "）と書ける。各 ",
        math(String.raw`E_{I_t,J_t}`),
        " は ",
        ref("tensor_basis"),
        " の定義により ",
        math(String.raw`\mathrm{Mat}(2,\mathbb{C})`),
        " の行列単位の ",
        math(String.raw`M`),
        " 個のクロネッカー積なので、",
        math(String.raw`C(M)`),
        "（",
        math(String.raw`s < k \leq M`),
        " となる ",
        math(String.raw`k`),
        " は無いので条件は空）により ",
        math(String.raw`E_{I_t,J_t} \in \mathcal{S}`),
        "。Step 1（",
        math(String.raw`r \to N,\ a \to t,\ X_a \to E_{I_t,J_t},\ \kappa_a \to \kappa_t`),
        "）により ",
        math(String.raw`X \in \mathcal{S}`),
        "。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-12（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。Z_Y_generate_algebra の Step 3 は {I, σ^x, σ^y, σ^z} のクロネッカー積の族が Mat(2^M,C) を張ることだけを使うのに、" +
          "「dim Mat(2,C) = 4 = #𝓑 より基底」と tensor_basis (2) を経由していた。tensor_basis (2) は張る族の元数が次元に等しければ基底であること（その証明の Step 3 (b)）に依り、その前提の (a)「張る有限族の元数は次元以上」は本文で証明されていない。" +
          "張ることだけを仮定して張ることを結ぶ主張として足し、Z_Y_generate_algebra はこれを引くようにした。数値検証: sagemath/check/kronecker_family_of_spanning_family_spans/。",
        "2026-11-21: 「張る」「線型結合」「基底」を定義せずに使っていたので、def_spanning_family・def_linear_combination・def_basis_indexed_by_finite_set を引いた。Step 3 の「𝓘_M×𝓘_M の元を並べて」を、def_basis_indexed_by_finite_set の全単射で並べると書き直した。主張は変えていない",
      ],
    },
  },
  {
    id: "linear_space_general_claim_kronecker_family_of_independent_family_is_independent",
    kind: "claim",
    title: { text: "線型独立な族のクロネッカー積の族は線型独立" },
    labels: ["kronecker_family_of_independent_family_is_independent"],
    lean: ["Ising2D.kronecker_family_of_independent_family_is_independent"],
    statement: [
      paragraph([
        math(String.raw`M \in \mathbb{Z}_{\geq 1}`),
        " とし、記号は ",
        ref("def_kronecker"),
        " のものとする。",
        math(String.raw`b_1,b_2,b_3,b_4 \in \mathrm{Mat}(2,\mathbb{C})`),
        " は ",
        math(String.raw`\mathbb{C}`),
        " 上線型独立（",
        ref("def_linearly_independent"),
        "）、すなわち ",
        math(String.raw`c_1,c_2,c_3,c_4 \in \mathbb{C}`),
        " が ",
        math(String.raw`\sum_{a=1}^{4} c_a b_a = O`),
        " を満たすならば ",
        math(String.raw`c_1 = c_2 = c_3 = c_4 = 0_{\mathbb{C}}`),
        " であるとする。",
        math(String.raw`\mathcal{P} := \{1,2,3,4\}^M`),
        "、",
        math(String.raw`N := 4^M`),
        " とし、",
        math(String.raw`\pi : \{1,\dots,N\} \to \mathcal{P}`),
        " を任意の全単射として ",
        math(String.raw`\pi(q) = (\pi(q)_1,\dots,\pi(q)_M)`),
        " と書き",
      ]),
      displayMath(
        String.raw`F_q := b_{\pi(q)_1}\boxtimes\cdots\boxtimes b_{\pi(q)_M} \in \mathrm{Mat}(2^M,\mathbb{C}) \qquad (q \in \{1,\dots,N\})`,
      ),
      paragraph([
        "とおく（",
        math(String.raw`\mathcal{P}`),
        "・",
        math(String.raw`\pi`),
        "・",
        math(String.raw`F_q`),
        " の置き方は ",
        ref("kronecker_family_of_spanning_family_spans"),
        " と同じ）。このとき族 ",
        math(String.raw`(F_q)_{q\in\{1,\dots,N\}}`),
        " は ",
        math(String.raw`\mathbb{C}`),
        " 上線型独立（",
        ref("def_linearly_independent"),
        "）である。すなわち ",
        math(String.raw`d_1,\dots,d_N \in \mathbb{C}`),
        " が ",
        math(String.raw`\sum_{q=1}^{N} d_q F_q = O`),
        " を満たすならば、すべての ",
        math(String.raw`q \in \{1,\dots,N\}`),
        " について ",
        math(String.raw`d_q = 0_{\mathbb{C}}`),
        " である。行列の有限和は ",
        ref("def_finite_sum_of_matrices"),
        "、スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、",
        math(String.raw`O`),
        " は ",
        ref("def_zero_matrix"),
        " の零行列、",
        math(String.raw`0_{\mathbb{C}}`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記による。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`d_1,\dots,d_N \in \mathbb{C}`),
        " が ",
        math(String.raw`\sum_{q=1}^{N} d_q F_q = O`),
        " を満たすとする。証明の中だけで使う記号を次のように置く。",
        math(String.raw`s \in \{0,1,\dots,M\}`),
        " について、",
        math(String.raw`\{1,2\}^{s}`),
        " は ",
        math(String.raw`\{1,2\}`),
        " の元の ",
        math(String.raw`s`),
        " 個組の全体、",
        math(String.raw`\{1,2,3,4\}^{M-s}`),
        " は ",
        math(String.raw`\{1,2,3,4\}`),
        " の元の ",
        math(String.raw`M-s`),
        " 個組 ",
        math(String.raw`\tau = (\tau_{s+1},\dots,\tau_M)`),
        "（成分の番号は ",
        math(String.raw`s+1`),
        " から ",
        math(String.raw`M`),
        "）の全体とする。",
        math(String.raw`0`),
        " 個組の集合は空の組 ",
        math(String.raw`()`),
        " だけを元にもつ。",
        math(String.raw`\{1,2\}^{M} = \mathcal{I}_M`),
        " である。",
      ]),
      paragraph([
        "(a) ",
        math(String.raw`q \in \{1,\dots,N\}`),
        "、",
        math(String.raw`U = (u_1,\dots,u_s),\ V = (v_1,\dots,v_s) \in \{1,2\}^{s}`),
        " について ",
        math(String.raw`P^{(s)}_q(U,V) \in \mathbb{C}`),
        " を",
      ]),
      displayMath(
        String.raw`P^{(0)}_q((),()) := 1_{\mathbb{C}},
\qquad
P^{(s)}_q(U,V) := \prod_{k=1}^{s}\bigl(b_{\pi(q)_k}\bigr)_{u_kv_k}\quad (s \geq 1)`,
      ),
      paragraph([
        "と定める（有限積は ",
        ref("def_finite_product_of_complex_numbers"),
        "）。",
        math(String.raw`s \in \{1,\dots,M\}`),
        "、",
        math(String.raw`U' = (u_1,\dots,u_{s-1}),\ V' = (v_1,\dots,v_{s-1}) \in \{1,2\}^{s-1}`),
        "、",
        math(String.raw`u, v \in \{1,2\}`),
        " について ",
        math(String.raw`(U',u) := (u_1,\dots,u_{s-1},u)`),
        "、",
        math(String.raw`(V',v) := (v_1,\dots,v_{s-1},v)`),
        " と書くと",
      ]),
      displayMath(
        String.raw`P^{(s)}_q((U',u),(V',v)) = P^{(s-1)}_q(U',V')\,\bigl(b_{\pi(q)_s}\bigr)_{uv}`,
      ),
      paragraph([
        "が成り立つ。",
        math(String.raw`s \geq 2`),
        " では、",
        math(String.raw`u_s := u`),
        "、",
        math(String.raw`v_s := v`),
        " として",
      ]),
      displayMath(String.raw`\begin{aligned}
P^{(s)}_q((U',u),(V',v))
&= \prod_{k=1}^{s}\bigl(b_{\pi(q)_k}\bigr)_{u_kv_k}
&&\bigl(\because\ P^{(s)}_q\ \text{の定義}\bigr)\\
&= \Bigl(\prod_{k=1}^{s-1}\bigl(b_{\pi(q)_k}\bigr)_{u_kv_k}\Bigr)\bigl(b_{\pi(q)_s}\bigr)_{uv}
&&\bigl(\because\ \blkref{def_finite_product_of_complex_numbers}\ (m \to s-1,\ z_j \to (b_{\pi(q)_j})_{u_jv_j})\bigr)\\
&= P^{(s-1)}_q(U',V')\,\bigl(b_{\pi(q)_s}\bigr)_{uv}
&&\bigl(\because\ P^{(s-1)}_q\ \text{の定義を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "であり、",
        math(String.raw`s = 1`),
        " では",
      ]),
      displayMath(String.raw`\begin{aligned}
P^{(1)}_q((u),(v))
&= \prod_{k=1}^{1}\bigl(b_{\pi(q)_k}\bigr)_{u_kv_k}
&&\bigl(\because\ P^{(1)}_q\ \text{の定義}\ (u_1 := u,\ v_1 := v)\bigr)\\
&= \bigl(b_{\pi(q)_1}\bigr)_{uv}
&&\bigl(\because\ \blkref{def_finite_product_of_complex_numbers}\ \text{の}\ m = 1\ \text{の式}\bigr)\\
&= 1_{\mathbb{C}}\,\bigl(b_{\pi(q)_1}\bigr)_{uv}
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の単位元を右辺から左辺へ}\bigr)\\
&= P^{(0)}_q((),())\,\bigl(b_{\pi(q)_1}\bigr)_{uv}
&&\bigl(\because\ P^{(0)}_q\ \text{の定義を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "である。この式を (R) と呼ぶ。",
      ]),
      paragraph([
        "(b) ",
        math(String.raw`q \in \{1,\dots,N\}`),
        " と ",
        math(String.raw`\tau \in \{1,2,3,4\}^{M-s}`),
        " について ",
        math(String.raw`\chi^{(s)}_q(\tau) \in \mathbb{C}`),
        " を、",
        math(String.raw`s`),
        " を ",
        math(String.raw`M`),
        " から下げる帰納法で",
      ]),
      displayMath(
        String.raw`\chi^{(M)}_q(()) := 1_{\mathbb{C}},
\qquad
\chi^{(s-1)}_q((a,\tau')) := \delta_{\pi(q)_s\,a}\,\chi^{(s)}_q(\tau')
\quad (s \in \{1,\dots,M\},\ a \in \{1,2,3,4\},\ \tau' \in \{1,2,3,4\}^{M-s})`,
      ),
      paragraph([
        "と定める。ここで ",
        math(String.raw`(a,\tau') := (a,\tau'_{s+1},\dots,\tau'_M) \in \{1,2,3,4\}^{M-s+1}`),
        "（成分の番号は ",
        math(String.raw`s`),
        " から ",
        math(String.raw`M`),
        "）であり、",
        math(String.raw`\{1,2,3,4\}^{M-s+1}`),
        " の元はどれもただ一通りにこの形に書ける。",
        math(String.raw`\delta`),
        " は ",
        ref("def_kronecker_delta"),
        "（",
        math(String.raw`n \to 4`),
        "）である。",
      ]),
      paragraph([
        "(c) ",
        math(String.raw`s \in \{0,1,\dots,M\}`),
        " について主張 ",
        math(String.raw`A(s)`),
        " を次で定める（左辺の和は ",
        ref("def_finite_sum_of_complex_numbers"),
        "）。",
      ]),
      list([
        [
          math(String.raw`A(s)`),
          ": すべての ",
          math(String.raw`U, V \in \{1,2\}^{s}`),
          " と ",
          math(String.raw`\tau \in \{1,2,3,4\}^{M-s}`),
          " について ",
          math(String.raw`\sum_{q=1}^{N} d_q\Bigl(P^{(s)}_q(U,V)\,\chi^{(s)}_q(\tau)\Bigr) = 0_{\mathbb{C}}`),
          "。",
        ],
      ]),
      paragraph([
        "Step 1: ",
        math(String.raw`A(M)`),
        " が成り立つ。",
        math(String.raw`U = (u_1,\dots,u_M),\ V = (v_1,\dots,v_M) \in \mathcal{I}_M`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{q=1}^{N} d_q\Bigl(P^{(M)}_q(U,V)\,\chi^{(M)}_q(())\Bigr)
&= \sum_{q=1}^{N} d_q\Bigl(P^{(M)}_q(U,V)\,1_{\mathbb{C}}\Bigr)
&&\bigl(\because\ \chi^{(M)}_q\ \text{の定義を各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N} d_q\,P^{(M)}_q(U,V)
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の単位元を各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N} d_q\prod_{k=1}^{M}\bigl(b_{\pi(q)_k}\bigr)_{u_kv_k}
&&\bigl(\because\ P^{(M)}_q\ \text{の定義を各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N} d_q\,\bigl(F_q\bigr)_{\nu(U),\nu(V)}
&&\bigl(\because\ \blkref{def_kronecker}\ (2)\ (A_k \to b_{\pi(q)_k},\ I \to U,\ J \to V)\ \text{を右辺から左辺へ、各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N} \bigl(d_qF_q\bigr)_{\nu(U),\nu(V)}
&&\bigl(\because\ \blkref{def_matrix_scalar_multiple}\ \text{を右辺から左辺へ、各}\ q\ \text{へ同時に適用}\bigr)\\
&= \Bigl(\sum_{q=1}^{N} d_qF_q\Bigr)_{\nu(U),\nu(V)}
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\ (m, n \to 2^M,\ r \to N,\ X_j \to d_jF_j)\ \text{を右辺から左辺へ}\bigr)\\
&= O_{\nu(U),\nu(V)}
&&\bigl(\because\ \textstyle\sum_{q=1}^{N} d_qF_q = O\ \text{の仮定}\bigr)\\
&= 0_{\mathbb{C}}
&&(\because\ \blkref{def_zero_matrix})
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`\{1,2,3,4\}^{0}`),
        " の元は ",
        math(String.raw`()`),
        " だけなので ",
        math(String.raw`A(M)`),
        " が成り立つ。",
      ]),
      paragraph([
        "Step 2: ",
        math(String.raw`s \in \{1,\dots,M\}`),
        " について、",
        math(String.raw`A(s)`),
        " が成り立てば ",
        math(String.raw`A(s-1)`),
        " が成り立つ。",
        math(String.raw`U', V' \in \{1,2\}^{s-1}`),
        " と ",
        math(String.raw`\tau' \in \{1,2,3,4\}^{M-s}`),
        " を固定し、",
      ]),
      displayMath(
        String.raw`w_q := d_q\Bigl(P^{(s-1)}_q(U',V')\,\chi^{(s)}_q(\tau')\Bigr) \in \mathbb{C}\quad (q \in \{1,\dots,N\}),
\qquad
B := \sum_{q=1}^{N} w_q\,b_{\pi(q)_s} \in \mathrm{Mat}(2,\mathbb{C})`,
      ),
      paragraph([
        "とおく。",
      ]),
      paragraph([
        "(2a) ",
        math(String.raw`B = O`),
        "。",
        math(String.raw`u, v \in \{1,2\}`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
B_{uv}
&= \Bigl(\sum_{q=1}^{N} w_q\,b_{\pi(q)_s}\Bigr)_{uv}
&&(\because\ B\ \text{の定義})\\
&= \sum_{q=1}^{N} \bigl(w_q\,b_{\pi(q)_s}\bigr)_{uv}
&&\bigl(\because\ \blkref{finite_sum_of_matrices_entrywise}\ (m, n \to 2,\ r \to N,\ X_j \to w_jb_{\pi(j)_s})\bigr)\\
&= \sum_{q=1}^{N} w_q\bigl(b_{\pi(q)_s}\bigr)_{uv}
&&\bigl(\because\ \blkref{def_matrix_scalar_multiple}\ \text{を各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N} \Bigl(d_q\Bigl(P^{(s-1)}_q(U',V')\,\chi^{(s)}_q(\tau')\Bigr)\Bigr)\bigl(b_{\pi(q)_s}\bigr)_{uv}
&&\bigl(\because\ w_q\ \text{の定義を各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N} d_q\Bigl(\Bigl(P^{(s-1)}_q(U',V')\,\chi^{(s)}_q(\tau')\Bigr)\bigl(b_{\pi(q)_s}\bigr)_{uv}\Bigr)
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の結合律を各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N} d_q\Bigl(P^{(s-1)}_q(U',V')\Bigl(\chi^{(s)}_q(\tau')\bigl(b_{\pi(q)_s}\bigr)_{uv}\Bigr)\Bigr)
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の結合律を各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N} d_q\Bigl(P^{(s-1)}_q(U',V')\Bigl(\bigl(b_{\pi(q)_s}\bigr)_{uv}\,\chi^{(s)}_q(\tau')\Bigr)\Bigr)
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の可換律を各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N} d_q\Bigl(\Bigl(P^{(s-1)}_q(U',V')\bigl(b_{\pi(q)_s}\bigr)_{uv}\Bigr)\chi^{(s)}_q(\tau')\Bigr)
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の結合律を右辺から左辺へ、各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N} d_q\Bigl(P^{(s)}_q((U',u),(V',v))\,\chi^{(s)}_q(\tau')\Bigr)
&&\bigl(\because\ \text{(R) を右辺から左辺へ、各}\ q\ \text{へ同時に適用}\bigr)\\
&= 0_{\mathbb{C}}
&&\bigl(\because\ A(s)\ (U \to (U',u),\ V \to (V',v),\ \tau \to \tau')\bigr)\\
&= O_{uv}
&&\bigl(\because\ \blkref{def_zero_matrix}\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`u, v \in \{1,2\}`),
        " は任意なので ",
        math(String.raw`B`),
        " と ",
        math(String.raw`O`),
        " の 4 つの成分がすべて一致し、",
        math(String.raw`B = O`),
        "。",
      ]),
      paragraph([
        "(2b) ",
        math(String.raw`B = \sum_{a=1}^{4}\Bigl(\sum_{q=1}^{N} w_q\,\delta_{\pi(q)_s\,a}\Bigr)b_a`),
        "。",
        math(String.raw`q \in \{1,\dots,N\}`),
        " を固定する。",
        math(String.raw`a \neq \pi(q)_s`),
        " のすべての ",
        math(String.raw`a \in \{1,2,3,4\}`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\delta_{\pi(q)_s\,a}\,b_a
&= 0_{\mathbb{C}}\,b_a
&&\bigl(\because\ \blkref{def_kronecker_delta}\ (n \to 4)\bigr)\\
&= O
&&(\because\ \blkref{zero_scalar_multiple_is_zero_matrix})
\end{aligned}`),
      paragraph(["であり、"]),
      displayMath(String.raw`\begin{aligned}
b_{\pi(q)_s}
&= 1_{\mathbb{C}}\,b_{\pi(q)_s}
&&\bigl(\because\ \blkref{scalar_multiple_by_one}\ \text{を右辺から左辺へ}\bigr)\\
&= \delta_{\pi(q)_s\,\pi(q)_s}\,b_{\pi(q)_s}
&&\bigl(\because\ \blkref{def_kronecker_delta}\ (n \to 4)\ \text{を右辺から左辺へ}\bigr)\\
&= \sum_{a=1}^{4}\delta_{\pi(q)_s\,a}\,b_a
&&\bigl(\because\ \blkref{finite_sum_of_matrices_with_single_nonzero_term}\ (\text{このブロックの}\ m, n \to 2,\ r \to 4,\ X_a \to \delta_{\pi(q)_s\,a}b_a,\ \text{このブロックの}\ q \to \pi(q)_s)\ \text{を右辺から左辺へ}\bigr)
\end{aligned}`),
      paragraph([
        "である（最後の行の前提「",
        math(String.raw`a \neq \pi(q)_s`),
        " なら ",
        math(String.raw`\delta_{\pi(q)_s\,a}b_a = O`),
        "」は、この鎖の前に置いた式）。これを使って",
      ]),
      displayMath(String.raw`\begin{aligned}
B
&= \sum_{q=1}^{N} w_q\,b_{\pi(q)_s}
&&(\because\ B\ \text{の定義})\\
&= \sum_{q=1}^{N} w_q\Bigl(\sum_{a=1}^{4}\delta_{\pi(q)_s\,a}\,b_a\Bigr)
&&\bigl(\because\ \text{上の}\ b_{\pi(q)_s}\ \text{の表示を各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N}\sum_{a=1}^{4} w_q\bigl(\delta_{\pi(q)_s\,a}\,b_a\bigr)
&&\bigl(\because\ \blkref{finite_sum_of_scalar_multiples}\ (\text{このブロックの}\ m, n \to 2,\ r \to 4,\ c \to w_q,\ X_j \to \delta_{\pi(q)_s\,j}b_j)\ \text{を右辺から左辺へ、各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N}\sum_{a=1}^{4}\bigl(w_q\,\delta_{\pi(q)_s\,a}\bigr)b_a
&&\bigl(\because\ \blkref{scalar_multiple_is_associative}\ (\text{このブロックの}\ a \to w_q,\ b \to \delta_{\pi(q)_s\,a},\ A \to b_a)\ \text{を各項へ同時に適用}\bigr)\\
&= \sum_{a=1}^{4}\sum_{q=1}^{N}\bigl(w_q\,\delta_{\pi(q)_s\,a}\bigr)b_a
&&\bigl(\because\ \blkref{finite_double_sum_of_matrices_interchange}\ (\text{このブロックの}\ m, n \to 2,\ r \to N,\ s \to 4,\ \text{添字}\ a \to q,\ b \to a)\bigr)\\
&= \sum_{a=1}^{4}\Bigl(\sum_{q=1}^{N} w_q\,\delta_{\pi(q)_s\,a}\Bigr)b_a
&&\bigl(\because\ \blkref{finite_sum_of_scalar_multiples_of_one_matrix}\ (m, n \to 2,\ r \to N)\ \text{を各}\ a\ \text{へ同時に適用}\bigr)
\end{aligned}`),
      paragraph([
        "(2c) (2a) と (2b) より ",
        math(String.raw`\sum_{a=1}^{4}\Bigl(\sum_{q=1}^{N} w_q\,\delta_{\pi(q)_s\,a}\Bigr)b_a = O`),
        " である。",
        math(String.raw`b_1,\dots,b_4`),
        " の線型独立性の仮定（",
        math(String.raw`c_a \to \sum_{q=1}^{N} w_q\,\delta_{\pi(q)_s\,a}`),
        "）より、すべての ",
        math(String.raw`a \in \{1,2,3,4\}`),
        " について ",
        math(String.raw`\sum_{q=1}^{N} w_q\,\delta_{\pi(q)_s\,a} = 0_{\mathbb{C}}`),
        " である。",
      ]),
      paragraph([
        "(2d) ",
        math(String.raw`a \in \{1,2,3,4\}`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{q=1}^{N} d_q\Bigl(P^{(s-1)}_q(U',V')\,\chi^{(s-1)}_q((a,\tau'))\Bigr)
&= \sum_{q=1}^{N} d_q\Bigl(P^{(s-1)}_q(U',V')\Bigl(\delta_{\pi(q)_s\,a}\,\chi^{(s)}_q(\tau')\Bigr)\Bigr)
&&\bigl(\because\ \chi^{(s-1)}_q\ \text{の定義を各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N} d_q\Bigl(P^{(s-1)}_q(U',V')\Bigl(\chi^{(s)}_q(\tau')\,\delta_{\pi(q)_s\,a}\Bigr)\Bigr)
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の可換律を各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N} d_q\Bigl(\Bigl(P^{(s-1)}_q(U',V')\,\chi^{(s)}_q(\tau')\Bigr)\delta_{\pi(q)_s\,a}\Bigr)
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の結合律を右辺から左辺へ、各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N} \Bigl(d_q\Bigl(P^{(s-1)}_q(U',V')\,\chi^{(s)}_q(\tau')\Bigr)\Bigr)\delta_{\pi(q)_s\,a}
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の結合律を右辺から左辺へ、各}\ q\ \text{へ同時に適用}\bigr)\\
&= \sum_{q=1}^{N} w_q\,\delta_{\pi(q)_s\,a}
&&\bigl(\because\ w_q\ \text{の定義を右辺から左辺へ、各}\ q\ \text{へ同時に適用}\bigr)\\
&= 0_{\mathbb{C}}
&&(\because\ \text{(2c)})
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`U', V' \in \{1,2\}^{s-1}`),
        "、",
        math(String.raw`\tau'`),
        "、",
        math(String.raw`a`),
        " は任意で、",
        math(String.raw`\{1,2,3,4\}^{M-s+1}`),
        " の元はどれも ",
        math(String.raw`(a,\tau')`),
        " の形なので、",
        math(String.raw`A(s-1)`),
        " が成り立つ。",
      ]),
      paragraph([
        "Step 3: ",
        math(String.raw`A(0)`),
        "。Step 1 と Step 2 から、",
        math(String.raw`s`),
        " を ",
        math(String.raw`M`),
        " から ",
        math(String.raw`0`),
        " まで下げる帰納法で ",
        math(String.raw`A(0)`),
        " が成り立つ。",
      ]),
      paragraph([
        "Step 4: ",
        math(String.raw`\chi^{(s)}_q`),
        " の値。",
        math(String.raw`s \in \{0,1,\dots,M\}`),
        "、",
        math(String.raw`q \in \{1,\dots,N\}`),
        "、",
        math(String.raw`\tau \in \{1,2,3,4\}^{M-s}`),
        " について、次の主張 ",
        math(String.raw`E(s)`),
        " を ",
        math(String.raw`s`),
        " を ",
        math(String.raw`M`),
        " から下げる帰納法で示す。",
      ]),
      list([
        [
          math(String.raw`E(s)`),
          ": ",
          math(String.raw`s < k \leq M`),
          " のすべての ",
          math(String.raw`k`),
          " で ",
          math(String.raw`\pi(q)_k = \tau_k`),
          " ならば ",
          math(String.raw`\chi^{(s)}_q(\tau) = 1_{\mathbb{C}}`),
          "、そうでなければ ",
          math(String.raw`\chi^{(s)}_q(\tau) = 0_{\mathbb{C}}`),
          "。",
        ],
      ]),
      paragraph([
        math(String.raw`s = M`),
        " のとき、",
        math(String.raw`M < k \leq M`),
        " となる ",
        math(String.raw`k`),
        " は無く条件は空であり、",
        math(String.raw`\chi^{(M)}_q(()) = 1_{\mathbb{C}}`),
        "（",
        math(String.raw`\chi^{(M)}_q`),
        " の定義）。",
        math(String.raw`E(s)`),
        " が成り立つとし、",
        math(String.raw`(a,\tau') \in \{1,2,3,4\}^{M-s+1}`),
        " を取る。",
        math(String.raw`\pi(q)_s = a`),
        " かつ ",
        math(String.raw`s < k \leq M`),
        " のすべての ",
        math(String.raw`k`),
        " で ",
        math(String.raw`\pi(q)_k = \tau'_k`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\chi^{(s-1)}_q((a,\tau'))
&= \delta_{\pi(q)_s\,a}\,\chi^{(s)}_q(\tau')
&&\bigl(\because\ \chi^{(s-1)}_q\ \text{の定義}\bigr)\\
&= 1_{\mathbb{C}}\,\chi^{(s)}_q(\tau')
&&\bigl(\because\ \blkref{def_kronecker_delta}\ (n \to 4)\ \text{と}\ \pi(q)_s = a\bigr)\\
&= 1_{\mathbb{C}}\,1_{\mathbb{C}}
&&\bigl(\because\ \text{帰納法の仮定}\ E(s)\bigr)\\
&= 1_{\mathbb{C}}
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の単位元}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`\pi(q)_s \neq a`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\chi^{(s-1)}_q((a,\tau'))
&= \delta_{\pi(q)_s\,a}\,\chi^{(s)}_q(\tau')
&&\bigl(\because\ \chi^{(s-1)}_q\ \text{の定義}\bigr)\\
&= 0_{\mathbb{C}}\,\chi^{(s)}_q(\tau')
&&\bigl(\because\ \blkref{def_kronecker_delta}\ (n \to 4)\ \text{と}\ \pi(q)_s \neq a\bigr)\\
&= 0_{\mathbb{C}}
&&(\because\ \blkref{complex_zero_times_is_zero})
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`\pi(q)_s = a`),
        " で、",
        math(String.raw`s < k \leq M`),
        " のある ",
        math(String.raw`k`),
        " で ",
        math(String.raw`\pi(q)_k \neq \tau'_k`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\chi^{(s-1)}_q((a,\tau'))
&= \delta_{\pi(q)_s\,a}\,\chi^{(s)}_q(\tau')
&&\bigl(\because\ \chi^{(s-1)}_q\ \text{の定義}\bigr)\\
&= \delta_{\pi(q)_s\,a}\,0_{\mathbb{C}}
&&\bigl(\because\ \text{帰納法の仮定}\ E(s)\bigr)\\
&= 0_{\mathbb{C}}
&&(\because\ \blkref{complex_times_zero_is_zero})
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`(a,\tau')`),
        " の第 ",
        math(String.raw`s`),
        " 成分は ",
        math(String.raw`a`),
        "、第 ",
        math(String.raw`k`),
        " 成分（",
        math(String.raw`s < k \leq M`),
        "）は ",
        math(String.raw`\tau'_k`),
        " なので、三つの場合を合わせて ",
        math(String.raw`E(s-1)`),
        " が成り立つ。",
      ]),
      paragraph([
        "Step 5: 結論。",
        math(String.raw`q_0 \in \{1,\dots,N\}`),
        " を任意に取る。",
        math(String.raw`E(0)`),
        "（",
        math(String.raw`\tau \to \pi(q_0)`),
        "）より、",
        math(String.raw`\pi(q) = \pi(q_0)`),
        " ならば ",
        math(String.raw`\chi^{(0)}_q(\pi(q_0)) = 1_{\mathbb{C}}`),
        "、そうでなければ ",
        math(String.raw`\chi^{(0)}_q(\pi(q_0)) = 0_{\mathbb{C}}`),
        "。",
        math(String.raw`\pi`),
        " は単射なので、",
        math(String.raw`\pi(q) = \pi(q_0)`),
        " は ",
        math(String.raw`q = q_0`),
        " と同値である。よって ",
        math(String.raw`q \neq q_0`),
        " のすべての ",
        math(String.raw`q \in \{1,\dots,N\}`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
d_q\Bigl(P^{(0)}_q((),())\,\chi^{(0)}_q(\pi(q_0))\Bigr)
&= d_q\Bigl(P^{(0)}_q((),())\,0_{\mathbb{C}}\Bigr)
&&\bigl(\because\ E(0)\ \text{と}\ q \neq q_0\bigr)\\
&= d_q\,0_{\mathbb{C}}
&&(\because\ \blkref{complex_times_zero_is_zero})\\
&= 0_{\mathbb{C}}
&&(\because\ \blkref{complex_times_zero_is_zero})
\end{aligned}`),
      paragraph(["であり、"]),
      displayMath(String.raw`\begin{aligned}
d_{q_0}
&= d_{q_0}\,1_{\mathbb{C}}
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の単位元を右辺から左辺へ}\bigr)\\
&= d_{q_0}\bigl(1_{\mathbb{C}}\,1_{\mathbb{C}}\bigr)
&&\bigl(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の単位元を右辺から左辺へ}\bigr)\\
&= d_{q_0}\Bigl(P^{(0)}_{q_0}((),())\,1_{\mathbb{C}}\Bigr)
&&\bigl(\because\ P^{(0)}_{q_0}\ \text{の定義を右辺から左辺へ}\bigr)\\
&= d_{q_0}\Bigl(P^{(0)}_{q_0}((),())\,\chi^{(0)}_{q_0}(\pi(q_0))\Bigr)
&&\bigl(\because\ E(0)\ (q \to q_0,\ \tau \to \pi(q_0))\ \text{を右辺から左辺へ}\bigr)\\
&= \sum_{q=1}^{N} d_q\Bigl(P^{(0)}_q((),())\,\chi^{(0)}_q(\pi(q_0))\Bigr)
&&\bigl(\because\ \blkref{finite_sum_with_single_nonzero_term}\ (m \to N,\ z_j \to d_j(P^{(0)}_j((),())\,\chi^{(0)}_j(\pi(q_0))),\ n \to q_0)\ \text{と上の}\ q \neq q_0\ \text{の項を右辺から左辺へ}\bigr)\\
&= 0_{\mathbb{C}}
&&\bigl(\because\ \text{Step 3 の}\ A(0)\ (U, V \to (),\ \tau \to \pi(q_0))\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`q_0`),
        " は任意なので、すべての ",
        math(String.raw`q \in \{1,\dots,N\}`),
        " について ",
        math(String.raw`d_q = 0_{\mathbb{C}}`),
        "。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-12（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。tensor_basis (2) の証明の Step 4 は、族 (b_{a_1}⊠⋯⊠b_{a_M}) が張り、元数が次元 4^M に等しいことから、その証明の Step 3 (b) で基底と結んでいた。Step 3 (b) の前提の (a)「張る有限族の元数は次元以上」は本文で証明されておらず、" +
          "それを証明する代わりに線型独立性を直接示す（README 3 節の「より初等的な書き方で済むならそちらを採る」）と決めたので、線型独立性を成分の比較とサイトについての帰納法で示す主張として足した。kronecker_family_of_spanning_family_spans と同じ記号で書いた。数値検証: sagemath/check/kronecker_family_of_independent_family_is_independent/。",
        "2026-11-21: 「線型独立」を定義せずに使っていたので def_linearly_independent を引いた。主張は変えていない",
      ],
    },
  },
  {
    id: "linear_space_general_002_claim_scalar_identity_commutes",
    kind: "claim",
    origin: { path: "_old/typst/parts/002_線型空間の一般論/001_lemma_スカラー倍の恒等行列は全行列と可換.typ", ordinal: 2 },
    title: { tex: String.raw`c \cdot I \text{ は全行列と可換}` },
    labels: ["scalar_identity_commutes"],
    lean: ["Ising2D.scalar_identity_commutes"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`c \in \mathbb{C}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(n,\mathbb{C})`),
        " について、",
      ]),
      displayMath(String.raw`[c \cdot I_{\mathrm{Mat}(n,\mathbb{C})},\, A] = O`),
      paragraph([
        "行列積は ", ref("mat_mult"),
        "、交換子は ", ref("commutator_via_anticommutators"),
        "、単位行列 ", math(String.raw`I_{\mathrm{Mat}(n,\mathbb{C})}`), " は ", ref("def_identity_matrix"),
        "、スカラー倍は ", ref("def_matrix_scalar_multiple"),
        "、差は ", ref("def_matrix_difference"),
        "、零行列 ", math(String.raw`O \in \mathrm{Mat}(n,\mathbb{C})`), " は ", ref("def_zero_matrix"),
        " の定義を用いる。",
      ]),
    ],
    proof: [
      paragraph([
        "以下 ",
        math(String.raw`I := I_{\mathrm{Mat}(n,\mathbb{C})}`),
        " と書く。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
[c \cdot I,\, A]
&= (c \cdot I)A - A(c \cdot I)
&&\bigl(\because\ \text{交換子の定義 }\blkref{commutator_via_anticommutators}\bigr) \\
&= c(IA) - A(c \cdot I)
&&\bigl(\because\ \blkref{scalar_multiple_factors_out_of_left_factor}\bigr) \\
&= c(IA) - c(AI)
&&\bigl(\because\ \blkref{scalar_multiple_factors_out_of_right_factor}\bigr) \\
&= cA - c(AI)
&&\bigl(\because\ \blkref{identity_matrix_is_left_unit_of_mat_mult}\bigr) \\
&= cA - cA
&&\bigl(\because\ \blkref{identity_matrix_is_right_unit_of_mat_mult}\bigr) \\
&= O
&&\bigl(\because\ \blkref{matrix_difference_zero_iff_equal}\ \text{の}\ \Leftarrow\ \text{を}\ cA = cA\ \text{へ適用}\bigr)
\end{aligned}`,
      ),
    ],
    conversion: {
      status: "converted",
      notes: [
        "式変形の書き方の統一（2026-08-10）。もとの鎖はどの行にも根拠が書かれておらず、" +
          "さらに第 2 段が 2 つの定理を同時に適用していた" +
          "（スカラー倍を積の外へ出すことと、単位行列を消すこと）。" +
          "この 2 つを別々の段に割り、全 4 段のそれぞれに行末の (∵ …) を付けた。" +
          "段は増えており、減った段は無い。主張と証明の中身は変えていない。",
        "2026-09-01 の式変形統一で、四段の根拠を行中の \\quad (\\because …) から" +
          "他の証明と同じ行末の根拠列（aligned の &&）へ揃えた。内容・式変形・根拠は変えていない。",
        "2026-11-01: 根拠を名前だけで書いていた段（「スカラー倍は行列の積の外へ出せる」「単位行列の性質 IA=A, AI=A」「同じ元の差は零行列」）を、" +
          "左右の因子それぞれの主張と単位元の左右それぞれの主張への参照に替え、二つの主張を同時に使っていた二段を四段に割った。" +
          "右辺の 0 を def_zero_matrix の零行列 O に、I を def_identity_matrix の I_{Mat(n,C)} にした。",
      ],
    },
  },
  {
    id: "linear_space_general_004_lemma_centralizer_is_scalar",
    kind: "claim",
    origin: { path: "_old/typst/parts/002_線型空間の一般論/003_lemma_全行列と可換な行列はスカラー.typ", ordinal: 4 },
    title: { tex: String.raw`\mathrm{Mat}(2^M,\mathbb{C}) \text{ の中で全元と可換な元はスカラー}` },
    labels: ["centralizer_is_scalar"],
    lean: ["Ising2D.centralizer_is_scalar"],
    statement: [
      paragraph(["行列単位の成分積は ", ref("mat_mult"), "、複素係数の演算は ", ref("complex_numbers_form_a_field"), " による。"]),
      paragraph([
        math(String.raw`M \in \mathbb{Z}_{\geq 1}`),
        " とする。",
        math(String.raw`W \in \mathrm{Mat}(2^M,\mathbb{C})`),
        " が、すべての ",
        math(String.raw`x \in \mathrm{Mat}(2^M,\mathbb{C})`),
        " について ",
        math(String.raw`Wx = xW`),
        " を満たすならば、ある ",
        math(String.raw`c \in \mathbb{C}`),
        " が存在して ",
        math(String.raw`W = c\cdot I_{\mathrm{Mat}(2^M,\mathbb{C})}`),
        " が成り立つ。",
      ]),
    ],
    proof: [
      paragraph([
        "Step 1: ",
        math(String.raw`\mathrm{Mat}(2^M,\mathbb{C})`),
        " の行列単位。",
        math(String.raw`\mathrm{Mat}(2,\mathbb{C})`),
        " の行列単位を",
      ]),
      displayMath(
        String.raw`E_{11}=\begin{pmatrix}1&0\\0&0\end{pmatrix},\quad
E_{12}=\begin{pmatrix}0&1\\0&0\end{pmatrix},\quad
E_{21}=\begin{pmatrix}0&0\\1&0\end{pmatrix},\quad
E_{22}=\begin{pmatrix}0&0\\0&1\end{pmatrix}`,
      ),
      paragraph([
        "とする。任意の ",
        math(String.raw`A=\begin{pmatrix}a_{11}&a_{12}\\a_{21}&a_{22}\end{pmatrix}\in\mathrm{Mat}(2,\mathbb{C})`),
        " に対し",
      ]),
      displayMath(
        String.raw`A = a_{11}E_{11} + a_{12}E_{12} + a_{21}E_{21} + a_{22}E_{22} \quad (\because \text{成分比較})`,
      ),
      paragraph([
        " が成り立つので ",
        math(String.raw`\mathcal{E}_0 := \{E_{11},E_{12},E_{21},E_{22}\}`),
        " は ",
        math(String.raw`\mathrm{Mat}(2,\mathbb{C})`),
        " を張る（",
        ref("def_spanning_family"),
        "）。",
        math(String.raw`\mathcal{E}_0`),
        " の元を ",
        math(String.raw`E_{11},E_{12},E_{21},E_{22}`),
        " の順に並べた族は、",
        ref("matrix_units_form_basis"),
        "（",
        math(String.raw`m, n \to 2`),
        "）より ",
        math(String.raw`\mathrm{Mat}(2,\mathbb{C})`),
        " の基底（",
        ref("def_basis"),
        "）である。成分計算により、",
        math(String.raw`i,j,k,l\in\{1,2\}`),
        " について",
      ]),
      displayMath(
        String.raw`E_{ij}E_{kl} = \delta_{jk}E_{il} \quad (\because \text{行列の積の成分計算})`,
      ),
      paragraph([
        "（",
        math(String.raw`\delta_{jk}`),
        " は Kronecker のデルタ）。特に ",
        math(String.raw`E_{11}+E_{22}=\begin{pmatrix}1&0\\0&1\end{pmatrix}=I_{\mathrm{Mat}(2,\mathbb{C})}`),
        "。多重添字 ",
        math(String.raw`I=(i_1,\dots,i_M),\ J=(j_1,\dots,j_M)\in\{1,2\}^M`),
        " について ",
        math(String.raw`E_{IJ}:=E_{i_1 j_1}\boxtimes E_{i_2 j_2}\boxtimes\cdots\boxtimes E_{i_M j_M}\in\mathrm{Mat}(2^M,\mathbb{C})`),
        " とおく（",
        ref("def_kronecker"),
        " のクロネッカー積。これは ",
        math(String.raw`2^M`),
        " 次の複素行列である）。",
        math(String.raw`\mathcal{E}:=\{E_{IJ}:I,J\in\{1,2\}^M\}`),
        " は ",
        math(String.raw`\mathrm{Mat}(2^M,\mathbb{C})`),
        " の基底（",
        ref("def_basis_indexed_by_finite_set"),
        "）である（",
        ref("tensor_basis"),
        " (1)）。その元数は ",
        math(String.raw`\#\mathcal{E}=(2^M)^2=4^M`),
        "。",
      ]),
      paragraph([
        "Step 2: 行列単位 ",
        math(String.raw`E_{IJ}`),
        " の積公式。",
        math(String.raw`I,J,K,L\in\{1,2\}^M`),
        " について、一続きに",
      ]),
      displayMath(
        String.raw`\begin{aligned}
E_{IJ} E_{KL}
&= (E_{i_1 j_1}\boxtimes\cdots\boxtimes E_{i_M j_M})(E_{k_1 l_1}\boxtimes\cdots\boxtimes E_{k_M l_M})
&&(\because E_{IJ} \text{ の定め方}) \\
&= (E_{i_1 j_1}E_{k_1 l_1})\boxtimes\cdots\boxtimes(E_{i_M j_M}E_{k_M l_M})
&&(\because \blkref{kronecker_product_rule}\ (1)) \\
&= (\delta_{j_1 k_1}E_{i_1 l_1})\boxtimes\cdots\boxtimes(\delta_{j_M k_M}E_{i_M l_M})
&&(\because \text{Step 1 の } E_{ij}E_{kl}=\delta_{jk}E_{il}) \\
&= \left(\prod_{r=1}^M \delta_{j_r k_r}\right)E_{IL}
&&(\because \blkref{kronecker_multilinear}\ \text{を各因子へ } M \text{ 回})
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`\delta_{JK}:=\prod_{r=1}^M \delta_{j_r k_r}`),
        " とおくと、これは ",
        math(String.raw`J=K`),
        " のとき ",
        math(String.raw`1`),
        "、そうでなければ ",
        math(String.raw`0`),
        " であるから ",
        math(String.raw`E_{IJ}E_{KL}=\delta_{JK}E_{IL}`),
        "。また、一続きに",
      ]),
      displayMath(
        String.raw`\begin{aligned}
I_{\mathrm{Mat}(2^M,\mathbb{C})}
&= I_{\mathrm{Mat}(2,\mathbb{C})}\boxtimes\cdots\boxtimes I_{\mathrm{Mat}(2,\mathbb{C})}
&&(\because \blkref{kronecker_product_rule}\ (2)\ \text{を右辺から左辺へ}) \\
&= (E_{11}+E_{22})\boxtimes\cdots\boxtimes(E_{11}+E_{22})
&&(\because \text{Step 1 の } I_{\mathrm{Mat}(2,\mathbb{C})}=E_{11}+E_{22}) \\
&= \sum_{P=(p_1,\dots,p_M)\in\{1,2\}^M}
   E_{p_1 p_1}\boxtimes\cdots\boxtimes E_{p_M p_M}
&&(\because \blkref{kronecker_multilinear}\ \text{を各因子へ } M \text{ 回}) \\
&= \sum_{P\in\{1,2\}^M} E_{PP}
&&(\because E_{PP} \text{ の定め方})
\end{aligned}`,
      ),
      paragraph([
        "Step 3: ",
        math(String.raw`W`),
        " を行列単位で展開し、可換性から係数を決定する。",
        math(String.raw`\mathcal{E}`),
        " は基底（",
        ref("def_basis_indexed_by_finite_set"),
        "）であるから ",
        math(String.raw`W`),
        " は一意に ",
        math(String.raw`W=\sum_{I,J\in\{1,2\}^M} w_{IJ}E_{IJ}`),
        "（",
        math(String.raw`w_{IJ}\in\mathbb{C}`),
        "）と展開できる。仮定より各 ",
        math(String.raw`E_{KL}`),
        " について ",
        math(String.raw`W E_{KL}=E_{KL} W`),
        "。左辺は",
      ]),
      displayMath(
        String.raw`\begin{aligned}
W E_{KL}
&= \left(\sum_{I,J} w_{IJ}E_{IJ}\right)E_{KL}
&&(\because W \text{ の基底 } \mathcal{E} \text{ による展開}) \\
&= \sum_{I,J} w_{IJ}(E_{IJ}E_{KL})
&&(\because \text{積の双線型性}) \\
&= \sum_{I,J} w_{IJ}\delta_{JK}E_{IL}
&&(\because \text{Step 2 の積公式}) \\
&= \sum_{I\in\{1,2\}^M} w_{IK}E_{IL}
&&(\because \delta_{JK} \text{ は } J=K \text{ でのみ非零})
\end{aligned}`,
      ),
      paragraph(["右辺は"]),
      displayMath(
        String.raw`\begin{aligned}
E_{KL} W
&= E_{KL}\left(\sum_{I,J} w_{IJ}E_{IJ}\right)
&&(\because W \text{ の基底 } \mathcal{E} \text{ による展開}) \\
&= \sum_{I,J} w_{IJ}(E_{KL}E_{IJ})
&&(\because \text{積の双線型性}) \\
&= \sum_{I,J} w_{IJ}\delta_{LI}E_{KJ}
&&(\because \text{Step 2 の積公式}) \\
&= \sum_{J\in\{1,2\}^M} w_{LJ}E_{KJ}
&&(\because \delta_{LI} \text{ は } I=L \text{ でのみ非零})
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`\mathcal{E}`),
        " は基底であるから両辺の係数は一致する。任意に ",
        math(String.raw`P,Q\in\{1,2\}^M`),
        " を固定し ",
        math(String.raw`E_{PQ}`),
        " の係数を比較する。",
      ]),
      paragraph([
        "場合 1: ",
        math(String.raw`Q=L`),
        " かつ ",
        math(String.raw`P=K`),
        " のとき。左辺で ",
        math(String.raw`E_{PL}`),
        " の係数は ",
        math(String.raw`w_{PK}=w_{KK}`),
        "、右辺で ",
        math(String.raw`E_{KQ}`),
        " の係数は ",
        math(String.raw`w_{LQ}=w_{LL}`),
        " であるから ",
        math(String.raw`w_{KK}=w_{LL}`),
        "。これは任意の ",
        math(String.raw`K,L`),
        " で成立するから対角係数は ",
        math(String.raw`K`),
        " によらない定数 ",
        math(String.raw`c:=w_{KK}`),
        " である。",
      ]),
      paragraph([
        "場合 2: ",
        math(String.raw`K\neq L`),
        " とし ",
        math(String.raw`P=K,\ Q=K`),
        " のとき（",
        math(String.raw`E_{KK}`),
        " の係数比較）。第 2 添字が ",
        math(String.raw`K\neq L`),
        " なので左辺に ",
        math(String.raw`E_{KK}`),
        " は現れず係数は ",
        math(String.raw`0`),
        "、右辺で ",
        math(String.raw`E_{KK}`),
        " の係数は ",
        math(String.raw`w_{LK}`),
        " であるから ",
        math(String.raw`w_{LK}=0`),
        "。すなわち ",
        math(String.raw`I\neq J`),
        " なる非対角係数 ",
        math(String.raw`w_{IJ}`),
        " はすべて ",
        math(String.raw`0`),
        "。",
      ]),
      paragraph(["Step 4: 結論。"]),
      displayMath(
        String.raw`\begin{aligned}
W
&= \sum_{I,J\in\{1,2\}^M} w_{IJ}E_{IJ}
&&(\because \text{Step 3 の } W \text{ の基底 } \mathcal{E} \text{ による展開}) \\
&= \sum_{P\in\{1,2\}^M} w_{PP}E_{PP}
&&(\because \text{Step 3: 非対角係数は } 0) \\
&= \sum_{P\in\{1,2\}^M} c\,E_{PP}
&&(\because \text{Step 3: 対角係数は共通の } c) \\
&= c\sum_{P\in\{1,2\}^M} E_{PP}
&&(\because \text{和のスカラー倍}) \\
&= c\cdot I_{\mathrm{Mat}(2^M,\mathbb{C})}
&&(\because I_{\mathrm{Mat}(2^M,\mathbb{C})}=\sum_{P\in\{1,2\}^M} E_{PP})
\end{aligned}`,
      ),
    ],
    conversion: {
      status: "converted",
      notes: [
        "抽象テンソル積の記法を廃した（README のゴール設定 2 節）。I_{(Mat(2,C))^{⊗M}} を 2^M 次の単位行列 I_{Mat(2^M,C)} へ、Mat(2,C)^{⊗M}（抽象テンソル冪）を具体的な行列空間 Mat(2^M,C) へ置き換えた。主張・証明の内容と段階構造・ラベルは変えていない。",
        "抽象テンソル積の記法を廃した。Mat(2,C)^{⊗M}（抽象テンソル冪）を <def_kronecker> の" +
          "クロネッカー積が住む具体的な空間 Mat(2^M,C) へ、I_{(Mat(2,C))^{⊗M}} を 2^M 次の" +
          "単位行列 I_{Mat(2^M,C)} へ置き換えた（README のゴール設定 2 節に従う）。",
        "2026-08-17: 式変形の書き方の統一。Step 3 の二本の鎖の第 1 段（W E_{KL}・E_{KL} W を展開で書く行）と" +
          "Step 4 の鎖の第 1 段（W の展開）に根拠が無かったので、行末に (∵ W の基底 𝓔 による展開) を置いた。" +
          "段は増減せず、主張も証明の筋も変えていない。",
        "2026-09-01 の式変形統一で、Step 3 の二本の鎖と Step 4 の鎖に行中の \\quad(\\because …) で" +
          "置かれていた根拠 13 行を、他の証明と同じ行末の根拠列（aligned の &&）へ揃えた。" +
          "内容・式変形・根拠・参照は変えていない。",
        "2026-11-17（Lean の通しの証明のゴールラインの確認）: Step 2 の I_{Mat(2^M,ℂ)} の展開の鎖の後に置いていた「（引いたのは kronecker_product_rule (2) と kronecker_multilinear である）」を削り、その鎖の 1 行目の根拠を \\blkref{kronecker_product_rule} (2)、3 行目を \\blkref{kronecker_multilinear} にした（docs/context/証明の書き方.md の「根拠は式変形の各行から引く。証明の末尾に参照の一覧を置かない」）。同じ Step の E_{IJ}E_{KL} の鎖で名前だけで書いていた「クロネッカー積の積の規則」「各因子についての線型性を M 回」も \\blkref{kronecker_product_rule} (1)・\\blkref{kronecker_multilinear} にした。式・鎖の両端・段数は不変。",
        "2026-11-17（Lean の通しの証明のゴールラインの確認）: Step 2 の E_{IJ}E_{KL} の鎖の前の導入の文が、鎖の行の \\blkref と同じ参照（kronecker_product_rule (1)・kronecker_multilinear）と「Step 1 より」を並べていたので、導入の文から削り、Step 1 を引く行の根拠を「Step 1 の E_{ij}E_{kl}=δ_{jk}E_{il}」と書いた。I_{Mat(2^M,ℂ)} の展開の鎖の前の「各因子に I_{Mat(2,ℂ)}=E_{11}+E_{22} を代入して展開すると」も行の根拠と重なるので「また、一続きに」とし、その行の根拠を「Step 1 の I_{Mat(2,ℂ)}=E_{11}+E_{22}」と書いた。E_{IJ}E_{KL} の鎖の 1 行目に欠けていた根拠「E_{IJ} の定め方」を足した。式・鎖の両端・段数は不変。",
        "2026-11-21: 基底・張る・次元を定義せずに使っていたので引いた。Step 1 の「𝓔_0 は Mat(2,ℂ) を張り、dim_ℂ Mat(2,ℂ) = 4 = #𝓔_0 であるから基底」は、張る有限族の元数が次元に等しければ基底であるという本文で証明していない一般論に依っていたので、matrix_units_form_basis（m, n → 2）を直接引く形にした。Step 3 の 𝓔 の基底には def_basis_indexed_by_finite_set を引いた。主張は変えていない",
      ],
    },
  },
  {
    id: "linear_space_general_definition_nonnegative_real_sequence_converges_to_zero",
    kind: "definition",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 3 },
    title: { text: "非負の実数列の 0 への収束" },
    labels: ["def_nonnegative_real_sequence_converges_to_zero"],
    lean: ["Ising2D.nonnegative_real_sequence_tendsto_zero_iff"],
    statement: [
      paragraph([
        "非負の実数の列 ",
        math(String.raw`(r_N)_{N \in \mathbb{Z}_{\ge 0}}`),
        "（",
        math(String.raw`r_N \in \mathbb{R}_{\ge 0}`),
        "）について、",
      ]),
      displayMath(
        String.raw`r_N \to 0 \ (N\to\infty) \overset{\mathrm{def}}{\Longleftrightarrow}
\forall \varepsilon \in \mathbb{R}_{>0},\ \exists N_0 \in \mathbb{Z}_{\ge 0},\ \forall N \in \mathbb{Z}_{\ge N_0},\ r_N < \varepsilon`,
      ),
      paragraph([
        "と定める。",
        math(String.raw`\mathbb{R}_{>0}`),
        " の全ての元を量化するので、ここで非負実数の列の極限として ",
        math(String.raw`\mathbb{R}`),
        " へ脱出している（理由: 極限）。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-12-04（Lean の点検の直し、行「指数関数の行が待つ、極限・階乗・和の範囲・行列のノルムの記号」）: def_matrix_norm が行列の列と K の列の収束を「‖A_N − A‖ → 0」「|a_N − a| → 0」と書きながら「→ 0」を定めていなかったので、その意味を定めるブロックとして直前に足した。",
      ],
    },
  },
  {
    id: "linear_space_general_002b_definition_matrix_norm",
    kind: "definition",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 3 },
    title: { text: "数ベクトル・行列のノルムと収束" },
    labels: ["def_matrix_norm"],
    lean: ["Ising2D.matrix_frobenius_norm_eq_sqrt_sum_sq", "Ising2D.real_sequence_tendsto_iff", "Ising2D.complex_sequence_tendsto_iff", "Ising2D.matrix_sequence_tendsto_iff", "Ising2D.tensorPow_sequence_tendsto_iff", "Ising2D.limUnder_matrix_eq_of_tendsto"],
    statement: [
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        "、",
        math(String.raw`d, n \in \mathbb{Z}_{\geq 1}`),
        " とする。",
      ]),
      paragraph([
        math(String.raw`|\cdot| : K \to \mathbb{R}_{\geq 0}`),
        " を、",
        math(String.raw`K=\mathbb{R}`),
        " のときは実数の絶対値、",
        math(String.raw`K=\mathbb{C}`),
        " のときは ",
        ref("def_abs_arg"),
        " の絶対値とする（",
        ref("abs_basic_properties"),
        " (6) より、",
        math(String.raw`\mathbb{R}`),
        " を ",
        math(String.raw`\iota_{\mathbb{R}\to\mathbb{C}}`),
        "（", ref("inclusion_rr_to_cc"), "）で ",
        math(String.raw`\mathbb{C}`),
        " に埋め込んだとき両者は一致する）。",
      ]),
      paragraph([
        math(String.raw`w = (w_1,\dots,w_d) \in K^d`),
        " のノルムを",
      ]),
      displayMath(
        String.raw`\|w\| := \sqrt{\sum_{i=1}^{d} |w_i|^2}^{\,(\mathbb{R}_{\ge 0})} \in \mathbb{R}_{\ge 0}`,
      ),
      paragraph([
        "と定める。また ",
        math(String.raw`A = (a_{ij})_{1\le i,j\le n} \in \mathrm{Mat}(n,K)`),
        " のノルムを",
      ]),
      displayMath(
        String.raw`\|A\| := \sqrt{\sum_{i=1}^{n}\sum_{j=1}^{n} |a_{ij}|^2}^{\,(\mathbb{R}_{\ge 0})} \in \mathbb{R}_{\ge 0}`,
      ),
      paragraph([
        "と定める（いずれも根号の中は非負実数の有限和なので ",
        ref("definition_of_sqrt_r_positive"),
        " により定まる）。",
      ]),
      paragraph([
        math(String.raw`\mathrm{Mat}(n,K)`),
        " の列 ",
        math(String.raw`(A_N)_{N \in \mathbb{Z}_{\ge 0}}`),
        " と ",
        math(String.raw`A \in \mathrm{Mat}(n,K)`),
        " について、",
      ]),
      displayMath(
        String.raw`A_N \to A \overset{\mathrm{def}}{\Longleftrightarrow}
\|A_N - A\| \to 0 \ (N\to\infty)`,
      ),
      paragraph([
        "と定める（右辺は ",
        ref("def_nonnegative_real_sequence_converges_to_zero"),
        " の意味での非負の実数列 ",
        math(String.raw`(\|A_N-A\|)_N`),
        " の ",
        math(String.raw`0`),
        " への収束）。このとき ",
        math(String.raw`A`),
        " を ",
        math(String.raw`(A_N)`),
        " の極限といい ",
        math(String.raw`A = \lim_{N\to\infty} A_N`),
        " と書く。さらに ",
        math(String.raw`B_0, B_1, \dots \in \mathrm{Mat}(n,K)`),
        " について、部分和 ",
        math(String.raw`S_N := \sum_{m=0}^{N} B_m`),
        " が ",
        math(String.raw`S`),
        " に収束するとき",
      ]),
      displayMath(String.raw`\sum_{m=0}^{\infty} B_m := S`),
      paragraph(["と書く。"]),
      paragraph([
        math(String.raw`K^d`),
        " の列の収束も同様に ",
        math(String.raw`\|w_N - w\| \to 0`),
        " で定める。",
        math(String.raw`K`),
        " の列 ",
        math(String.raw`(a_N)_{N \in \mathbb{Z}_{\ge 0}}`),
        " と ",
        math(String.raw`a \in K`),
        " についても、",
        math(String.raw`a_N \to a`),
        " を ",
        ref("def_nonnegative_real_sequence_converges_to_zero"),
        " の意味での非負の実数列の収束 ",
        math(String.raw`|a_N - a| \to 0`),
        " で定める。すなわち ",
        math(String.raw`a_N \to a \iff \forall \varepsilon \in \mathbb{R}_{>0},\ \exists N_0 \in \mathbb{Z}_{\ge 0},\ \forall N \in \mathbb{Z}_{\ge N_0},\ |a_N - a| < \varepsilon`),
        " である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "原文（Typst）に対応ブロックは無い。原文は行列ノルムの劣乗法性" +
          "（labels: matrix_norm_submultiplicativity）や exp 級数の収束（labels: exp_converges）で" +
          "ノルム記号を使うが、ノルムそのものの定義がどこにも無かったため、" +
          "初出の直前に置いた。採用したのは Frobenius ノルム（成分の平方和の平方根）で、" +
          "これは 005 章の M(n;C) の内積・ノルムの定義（原文では TODO）が意図する" +
          "Hilbert--Schmidt 内積 ⟨A,B⟩ = tr(A^* B) から定まるノルムと同一である。",
          "K の列の収束 a_N → a :⇔ |a_N − a| → 0 は、数の exp が指数級数の部分和の極限であること（labels: scalar_exp_is_limit_of_partial_sums）の主張の収束の意味を定めるために、K^d の列の収束と並べて足した。",
        "2026-12-04（Lean の点検の直し、行「指数関数の行が待つ、極限・階乗・和の範囲・行列のノルムの記号」）: 「→ 0」が何を意味するかを定めずに使っていたので、非負の実数列の 0 への収束を直前の定義のブロック def_nonnegative_real_sequence_converges_to_zero として置き、行列の列の収束と K の列の収束をそれで読むと書いた。K の列の収束はそれを開いた形 ∀ε ∃N_0 ∀N ≥ N_0, |a_N − a| < ε も書いた（limit_of_log_Z_in_N_row の証明が示す形と同じ）。収束の意味は変えていない。",
      ],
    },
  },
  {
    id: "linear_space_general_002c_claim_matrix_norm_triangle_inequality",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 3 },
    title: { text: "ノルムの基本性質（非退化性・斉次性・三角不等式）" },
    labels: ["matrix_norm_triangle_inequality"],
    statement: [
      paragraph([
        ref("def_matrix_norm"),
        " のノルムについて、",
        math(String.raw`A, B \in \mathrm{Mat}(n,K)`),
        "、",
        math(String.raw`c \in K`),
        " に対して次が成り立つ。",
      ]),
      list([
        [
          "(1) ",
          math(String.raw`\|A\| \ge 0`),
          " であり、",
          math(String.raw`\|A\| = 0 \iff A = O`),
          "（",
          math(String.raw`O`),
          " は零行列）。",
        ],
        ["(2) ", math(String.raw`\|cA\| = |c|\,\|A\|`), "。"],
        ["(3) ", math(String.raw`\|A+B\| \le \|A\| + \|B\|`), "。"],
        [
          "(4) ",
          ref("def_matrix_norm"),
          " の意味での極限は、存在すれば一意である。すなわち ",
          math(String.raw`A_N \to A`),
          " かつ ",
          math(String.raw`A_N \to A'`),
          " ならば ",
          math(String.raw`A = A'`),
          "。",
        ],
      ]),
      paragraph([
        math(String.raw`K^d`),
        " のノルムについても同じ 4 つが成り立つ（証明は成分の添字を 1 重にするだけで同一）。",
      ]),
    ],
    proof: [
      paragraph([
        "以下、",
        math(String.raw`A=(a_{ij})`),
        "、",
        math(String.raw`B=(b_{ij})`),
        " とおき、和は ",
        math(String.raw`1\le i,j\le n`),
        " の全体にわたるものとする。",
      ]),
      paragraph([
        "Step 0: 補題（非負実数の平方の単調性）。",
        math(String.raw`u,v\in\mathbb{R}_{\ge 0}`),
        " について",
      ]),
      displayMath(String.raw`u\le v \iff u^2\le v^2`),
      paragraph([
        "が成り立つ。実際、", math(String.raw`u\le v`), " ならば",
      ]),
      displayMath(String.raw`\begin{aligned}
u^2&=u\cdot u &&(\because\ \text{平方の定義})\\
&\le v\cdot u &&(\because\ u\le v,\ u\ge0)\\
&\le v\cdot v &&(\because\ u\le v,\ v\ge0)\\
&=v^2 &&(\because\ \text{平方の定義})
\end{aligned}`),
      paragraph([
        "である。逆に ", math(String.raw`u>v\ (\ge 0)`), " ならば ",
        math(String.raw`u>0`), " であり、",
      ]),
      displayMath(String.raw`\begin{aligned}
u^2&=u\cdot u &&(\because\ \text{平方の定義})\\
&>v\cdot u &&(\because\ u>v,\ u>0)\\
&\ge v\cdot v &&(\because\ u>v,\ v\ge0)\\
&=v^2 &&(\because\ \text{平方の定義})
\end{aligned}`),
      paragraph([
        "であるから、対偶により ",
        math(String.raw`u^2\le v^2\Rightarrow u\le v`),
        "。特に ",
        math(String.raw`u^2=v^2\Rightarrow u=v`),
        "。",
      ]),
      paragraph([
        "Step 1: 絶対値の性質。",
        math(String.raw`z,w\in K`),
        " について",
      ]),
      displayMath(
        String.raw`|z|\ge 0, \qquad |zw|=|z|\,|w|, \qquad |z+w|\le|z|+|w|,
\qquad \left(|z|=0\iff z=0\right)`,
      ),
      paragraph([
        "が成り立つ。",
        math(String.raw`K=\mathbb{C}`),
        " のときは ",
        ref("abs_basic_properties"),
        " (3)(4)(5) と ",
        ref("def_abs_arg"),
        "（値域が ",
        math(String.raw`\mathbb{R}_{\ge 0}`),
        "）による。",
        math(String.raw`K=\mathbb{R}`),
        " のときは、",
        math(String.raw`x,y\in\mathbb{R}`),
        " について ",
        ref("inclusion_rr_to_cc"),
        " の ",
        math(String.raw`\iota_{\mathbb{R}\to\mathbb{C}}`),
        " が和と積を保つこと（",
        ref("real_inclusion_preserves_sum"),
        "・",
        ref("real_inclusion_preserves_product"),
        " の ",
        math(String.raw`r_{\mathbb{C}}`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記 ",
        math(String.raw`r_{\mathbb{C}}:=\iota_{\mathbb{R}\to\mathbb{C}}(r)`),
        " である）",
      ]),
      displayMath(
        String.raw`\iota_{\mathbb{R}\to\mathbb{C}}(x)+\iota_{\mathbb{R}\to\mathbb{C}}(y)
= \iota_{\mathbb{R}\to\mathbb{C}}(x+y)
\quad (\because\ \blkref{real_inclusion_preserves_sum}\ (a \to x,\ b \to y))`,
      ),
      displayMath(
        String.raw`\iota_{\mathbb{R}\to\mathbb{C}}(x)\,\iota_{\mathbb{R}\to\mathbb{C}}(y)
= \iota_{\mathbb{R}\to\mathbb{C}}(xy)
\quad (\because\ \blkref{real_inclusion_preserves_product}\ (a \to x,\ b \to y))`,
      ),
      paragraph([
        "と ",
        ref("abs_basic_properties"),
        " (6) を組み合わせて同じ 4 つの性質が従う。たとえば ",
        math(String.raw`x,y\in\mathbb{R}`),
        " について ",
        math(String.raw`|x+y|=\left|\iota_{\mathbb{R}\to\mathbb{C}}(x+y)\right|
=\left|\iota_{\mathbb{R}\to\mathbb{C}}(x)+\iota_{\mathbb{R}\to\mathbb{C}}(y)\right|
\le\left|\iota_{\mathbb{R}\to\mathbb{C}}(x)\right|+\left|\iota_{\mathbb{R}\to\mathbb{C}}(y)\right|=|x|+|y|`),
        " であり、乗法性・非負性・非退化性も同様である。",
      ]),
      paragraph([
        "Step 2: (1)。",
        ref("definition_of_sqrt_r_positive"),
        " より ",
        math(String.raw`\|A\|\ge 0`),
        "。また Step 0 より ",
        math(String.raw`\|A\|=0`),
        " と ",
        math(String.raw`\|A\|^2=0`),
        " は同値であり、",
      ]),
      displayMath(
        String.raw`\|A\|^2=\sum_{i,j}|a_{ij}|^2`,
      ),
      paragraph([
        "は非負実数の有限和であるから、",
        math(String.raw`\|A\|^2=0`),
        " と「すべての ",
        math(String.raw`i,j`),
        " について ",
        math(String.raw`|a_{ij}|^2=0`),
        "」は同値（非負数の有限和が ",
        math(String.raw`0`),
        " ならば各項が ",
        math(String.raw`0`),
        "、逆も明らか）。Step 1 より ",
        math(String.raw`|a_{ij}|=0\iff a_{ij}=0`),
        " であるから ",
        math(String.raw`\|A\|=0\iff A=O`),
        "。",
      ]),
      paragraph(["Step 3: (2)。Step 1 の乗法性より、"]),
      displayMath(
        String.raw`\begin{aligned}
\|cA\|^2
&= \sum_{i,j}|c\,a_{ij}|^2
&&(\because \text{ノルムの定め方と } (cA)_{ij}=c\,a_{ij}) \\
&= \sum_{i,j}\left(|c|\,|a_{ij}|\right)^2
&&(\because \text{Step 1 の乗法性 } |zw|=|z||w|) \\
&= \sum_{i,j}|c|^2\,|a_{ij}|^2
&&(\because \text{積の平方は平方の積}) \\
&= |c|^2\sum_{i,j}|a_{ij}|^2
&&(\because \text{有限和についての分配律}) \\
&= |c|^2\,\|A\|^2
&&(\because \text{ノルムの定め方}) \\
&= \left(|c|\,\|A\|\right)^2
&&(\because \text{積の平方は平方の積})
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`\|cA\|\ge 0`),
        " かつ ",
        math(String.raw`|c|\,\|A\|\ge 0`),
        " であるから Step 0 より ",
        math(String.raw`\|cA\|=|c|\,\|A\|`),
        "。",
      ]),
      paragraph([
        "Step 4: 有限列に対する Cauchy--Schwarz の不等式。",
        math(String.raw`m\in\mathbb{Z}_{\ge 1}`),
        "、",
        math(String.raw`u_1,\dots,u_m,v_1,\dots,v_m\in\mathbb{R}`),
        " について",
      ]),
      displayMath(
        String.raw`\left(\sum_{k=1}^{m}u_kv_k\right)^2
\le \left(\sum_{k=1}^{m}u_k^2\right)\left(\sum_{k=1}^{m}v_k^2\right)`,
      ),
      paragraph([
        "が成り立つ。実際 ",
        math(String.raw`P:=\sum_k u_k^2,\ Q:=\sum_k v_k^2,\ R:=\sum_k u_kv_k`),
        " とおく。",
        math(String.raw`Q=0`),
        " のときは非負数の有限和が ",
        math(String.raw`0`),
        " であることから各 ",
        math(String.raw`v_k^2=0`),
        " すなわち ",
        math(String.raw`v_k=0`),
        " となり ",
        math(String.raw`R=0`),
        " であるから ",
        math(String.raw`R^2=0=PQ`),
        "。",
        math(String.raw`Q>0`),
        " のときは、任意の ",
        math(String.raw`t\in\mathbb{R}`),
        " について、",
        ref("real_square_is_nonnegative"),
        "（",
        math(String.raw`r\to u_k-tv_k`),
        "）から各 ",
        math(String.raw`k`),
        " で ",
        math(String.raw`0\le(u_k-tv_k)^2`),
        " であり、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
0
&\le\sum_{k=1}^{m}(u_k-tv_k)^2
&&(\because \text{上の}\ 0\le(u_k-tv_k)^2\ \text{と、非負数の有限和は非負}) \\
&= \sum_{k=1}^{m}\left(u_k^2-2tu_kv_k+t^2v_k^2\right)
&&(\because \text{分配律}) \\
&= P-2tR+t^2Q
&&(\because P,\ Q,\ R \text{ の置き方と有限和の分解})
\end{aligned}`,
      ),
      paragraph([
        "であるから、",
        math(String.raw`t:=R/Q`),
        " とおくと",
      ]),
      displayMath(
        String.raw`\begin{aligned}
0
&\le P-2\frac{R}{Q}R+\left(\frac{R}{Q}\right)^2Q
&&(\because \text{上の不等式に } t=R/Q \text{ を代入した}) \\
&= P-2\frac{R^2}{Q}+\frac{R^2}{Q}
&&(\because Q>0 \text{ による約分}) \\
&= P-\frac{R^2}{Q}
&&(\because \text{同類項をまとめた})
\end{aligned}`,
      ),
      paragraph(["となる。したがって"]),
      displayMath(
        String.raw`\begin{aligned}
R^2
&= \frac{R^2}{Q}\cdot Q
&&(\because Q>0 \text{ と } \mathbb{R} \text{ の四則}) \\
&\le P\cdot Q
&&(\because \text{直前の } 0\le P-R^2/Q \text{ の移項による } R^2/Q\le P \text{ と、両辺に正の数 } Q \text{ を掛けても順序が保たれること})
\end{aligned}`,
      ),
      paragraph([
        "を得る。すなわち ",
        math(String.raw`R^2\le PQ`),
        "。",
      ]),
      paragraph([
        "Step 5: (3)。Step 1 の三角不等式と Step 0 より、各 ",
        math(String.raw`i,j`),
        " について ",
        math(String.raw`|a_{ij}+b_{ij}|\le|a_{ij}|+|b_{ij}|`),
        " であり、両辺とも非負なので",
      ]),
      displayMath(
        String.raw`\begin{aligned}
|a_{ij}+b_{ij}|^2
&\le\left(|a_{ij}|+|b_{ij}|\right)^2
&&(\because \text{Step 0 を } u=|a_{ij}+b_{ij}|,\ v=|a_{ij}|+|b_{ij}| \text{ に当てた}) \\
&= |a_{ij}|^2+2|a_{ij}||b_{ij}|+|b_{ij}|^2
&&(\because \text{分配律})
\end{aligned}`,
      ),
      paragraph(["これを ", math(String.raw`i,j`), " について加えると、"]),
      displayMath(
        String.raw`\begin{aligned}
\|A+B\|^2
&= \sum_{i,j}|a_{ij}+b_{ij}|^2
&&(\because \text{ノルムの定め方と } (A+B)_{ij}=a_{ij}+b_{ij}) \\
&\le \sum_{i,j}\left(|a_{ij}|^2+2|a_{ij}||b_{ij}|+|b_{ij}|^2\right)
&&(\because \text{上の各項ごとの不等式を } i,j \text{ について加えた}) \\
&= \sum_{i,j}|a_{ij}|^2+2\sum_{i,j}|a_{ij}||b_{ij}|+\sum_{i,j}|b_{ij}|^2
&&(\because \text{有限和の分解と分配律}) \\
&= \|A\|^2+2\sum_{i,j}|a_{ij}||b_{ij}|+\|B\|^2
&&(\because \text{ノルムの定め方})
\end{aligned}`,
      ),
      paragraph([
        "ここで Step 4 を ",
        math(String.raw`m=n^2`),
        " 個の添字 ",
        math(String.raw`(i,j)`),
        " について ",
        math(String.raw`u_{(i,j)}=|a_{ij}|,\ v_{(i,j)}=|b_{ij}|`),
        " として適用すると",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left(\sum_{i,j}|a_{ij}||b_{ij}|\right)^2
&\le\left(\sum_{i,j}|a_{ij}|^2\right)\left(\sum_{i,j}|b_{ij}|^2\right)
&&(\because \text{Step 4}) \\
&= \|A\|^2\|B\|^2
&&(\because \text{ノルムの定め方}) \\
&= \left(\|A\|\,\|B\|\right)^2
&&(\because \text{積の平方は平方の積})
\end{aligned}`,
      ),
      paragraph(["である。また"]),
      displayMath(
        String.raw`\begin{aligned}
0
&\le \sum_{i,j}|a_{ij}||b_{ij}|
&&(\because\ \text{非負実数の有限和は非負}) \\
0
&\le \|A\|\,\|B\|
&&(\because\ \text{ノルムは非負であり、非負実数の積は非負}) \\
\sum_{i,j}|a_{ij}||b_{ij}|
&\le \|A\|\,\|B\|
&&(\because\ \text{直前の平方の不等式と Step 0})
\end{aligned}`,
      ),
      paragraph(["よって"]),
      displayMath(
        String.raw`\begin{aligned}
\|A+B\|^2
&\le\|A\|^2+2\sum_{i,j}|a_{ij}||b_{ij}|+\|B\|^2
&&(\because \text{上の式変形}) \\
&\le\|A\|^2+2\|A\|\,\|B\|+\|B\|^2
&&(\because \sum_{i,j}|a_{ij}||b_{ij}|\le\|A\|\,\|B\|) \\
&=\left(\|A\|+\|B\|\right)^2
&&(\because \text{分配律})
\end{aligned}`,
      ),
      paragraph([
        "となり、両辺の平方根をとる（Step 0、",
        math(String.raw`\|A+B\|\ge 0`),
        "、",
        math(String.raw`\|A\|+\|B\|\ge 0`),
        "）ことで ",
        math(String.raw`\|A+B\|\le\|A\|+\|B\|`),
        " を得る。",
      ]),
      paragraph([
        "Step 6: (4)。",
        math(String.raw`A_N\to A`),
        " かつ ",
        math(String.raw`A_N\to A'`),
        " とする。各 ",
        math(String.raw`N`),
        " について ",
        math(String.raw`A-A'=(A-A_N)+(A_N-A')`),
        " であるから、Step 5 より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
0
&\le\|A-A'\|
&&(\because \text{(1)}) \\
&\le\|A-A_N\|+\|A_N-A'\|
&&(\because \text{Step 5 を } A-A'=(A-A_N)+(A_N-A') \text{ に当てた}) \\
&= \|A_N-A\|+\|A_N-A'\|
&&(\because\ A-A_N=(-1)(A_N-A) \text{ と Step 3（} c=-1 \text{）、および } |-1|=1 \text{（} K=\mathbb{C} \text{ のときは } \blkref{abs_basic_properties} \text{ (6) より } |-1_{\mathbb{C}}|=|-1|=1 \text{）})
\end{aligned}`,
      ),
      paragraph([
        "右辺は ",
        math(String.raw`N\to\infty`),
        " で ",
        math(String.raw`0`),
        " に収束する実数列であり、左辺の ",
        math(String.raw`\|A-A'\|`),
        " は ",
        math(String.raw`N`),
        " によらない定数である。非負の定数が ",
        math(String.raw`0`),
        " に収束する列で上から抑えられるならその定数は ",
        math(String.raw`0`),
        " であるから ",
        math(String.raw`\|A-A'\|=0`),
        "、Step 2 より ",
        math(String.raw`A-A'=O`),
        " すなわち ",
        math(String.raw`A=A'`),
        "。",
      ]),
      paragraph([
        "Step 7: ",
        math(String.raw`K^d`),
        " の場合。上の Step 2・Step 3・Step 5・Step 6 で添字の組 ",
        math(String.raw`(i,j)`),
        " を単一の添字 ",
        math(String.raw`i`),
        " に置き換えれば、同じ議論がそのまま通用する。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-28（Lean の点検の直し、行「ℝ の数・順序・差・商」の順序の (a)）: 名前だけで引いていた「実数の平方は非負」を主張 real_square_is_nonnegative の参照にした。Cauchy–Schwarz の段の各項の非負（r → u_k − t v_k）を先に述べた。「非負数の有限和は非負」は名前だけのままである。",
        "原文（Typst）に対応ブロックは無い。ノルムの定義（labels: def_matrix_norm）を置いた以上、" +
          "極限の一意性や行列乗算の連続性（labels: matrix_multiplication_continuity）の議論が" +
          "前提としている非退化性・斉次性・三角不等式を明示的に証明しておく必要があるため追加した。",
        "2026-08-10: 式変形の書き方の統一。証明の中の 8 つの式が、1 行に 2 つ以上の等号・不等号を" +
          "並べたうえで根拠を 1 つだけ（あるいは 1 つも）付けていなかったので、" +
          "1 行 1 関係の鎖へ分け、各行の末尾に (∵ …) を置いた。" +
          "対象は、実数を複素数へ送る写像が和と積を保つことの 2 式、斉次性の式、" +
          "Cauchy--Schwarz の証明の 2 式、三角不等式の 4 式、極限の一意性の式である。" +
          "段は増えており、減った段は無い。主張も証明の筋も変えていない。",
        "2026-09-04: 式変形の書き方の統一。Cauchy--Schwarz の結びで散文に埋まっていた" +
          "「両辺に Q>0 を掛けて R^2≤PQ」を、R^2 から始まり PQ へ至る二段の式変形と" +
          "行末の根拠（移項と、正の数を掛けても順序が保たれること）へ開いた。内容と根拠は変えていない。",
        "2026-09-04: 式変形の書き方の統一。Step 5 で平方の不等式から平方根側の" +
          "不等式を得る推論が散文に埋まっていたので、両辺の非負性と Step 0 の適用を" +
          "三行の表示へ開いた。内容と根拠は変えていない。",
        "2026-09-04: 式変形の書き方の統一。Step 6 の最後の等号の根拠が式変形の後の" +
          "散文段落に置かれていたので、その行の末尾の (∵ …) へ移した" +
          "（Step 3 の c=-1 と |-1|=1 の参照を含む）。内容と根拠は変えていない。",
        "2026-11-15（Lean の通しの証明のゴールラインの確認）: Step 1 の ι_{ℝ→ℂ} が積を保つ鎖の 3 行目の名前だけの根拠「0 を掛けた項が消えること」（0 を掛けると 0・xy − 0 = xy・0 + 0 = 0 を 1 行で使っていた）を、real_times_zero_is_zero（x → x）・real_zero_times_is_zero を 2 箇所へ（x → 0, y）・real_minus_zero_is_self（a → xy）・「ℝ で 0 + 0 = 0」の 4 行に割った（鎖の両端は不変）。",
        "2026-11-16（Lean の通しの証明のゴールラインの確認）: Step 1 の ι_{ℝ→ℂ} が和と積を保つ 2 つの鎖は、根拠が「ι_{ℝ→ℂ} の定め方」「複素数の和（積）の定め方」の名前だけで、和の鎖は (x,0)+(y,0) = (x+y,0) の行で definition_of_cc の和と ℝ の 0 + 0 = 0 の 2 つの事実を使っていた。2 つの鎖は本文で証明済みの real_inclusion_preserves_sum・real_inclusion_preserves_product（いずれも a → x, b → y）の証明と同じ計算なので、鎖を外して 1 行ずつその参照にした（2 つの等式と Step 1 の結論は不変）。",
      ],
    },
  },
  {
    id: "linear_space_general_003_claim_matrix_norm_submultiplicativity",
    kind: "claim",
    origin: { path: "_old/typst/parts/002_線型空間の一般論/002_claim_行列ノルムの劣乗法性.typ", ordinal: 3 },
    title: { text: "行列ノルムの劣乗法性" },
    labels: ["matrix_norm_submultiplicativity"],
    statement: [
      paragraph(["行列積の成分式は ", ref("mat_mult"), "、非負実数の平方根は ", ref("definition_of_sqrt_r_positive"), " を用いる。"]),
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        "、",
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(n, K)`),
        " について、",
      ]),
      displayMath(String.raw`\|AB\| \leq \|A\| \cdot \|B\|`),
      paragraph([
        "ここで ",
        math(String.raw`\|\cdot\|`),
        " は ",
        ref("def_matrix_norm"),
        " のノルムである。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`A=(a_{ij})_{1\le i,j\le n}`),
        "、",
        math(String.raw`B=(b_{ij})_{1\le i,j\le n}`),
        " とおく。行列の積の定義より ",
        math(String.raw`(AB)_{ij}=\sum_{k=1}^{n}a_{ik}b_{kj}`),
        " である。",
      ]),
      paragraph([
        "Step 1: 有限和の三角不等式。",
        math(String.raw`m\in\mathbb{Z}_{\ge 1}`),
        "、",
        math(String.raw`z_1,\dots,z_m\in K`),
        " について",
      ]),
      displayMath(
        String.raw`\left|\sum_{k=1}^{m}z_k\right|\le\sum_{k=1}^{m}|z_k|`,
      ),
      paragraph([
        "が成り立つ。",
        math(String.raw`m`),
        " に関する帰納法で示す。",
        math(String.raw`m=1`),
        " のときは両辺とも ",
        math(String.raw`|z_1|`),
        " で等号成立。",
        math(String.raw`m`),
        " で成り立つと仮定すると、",
        ref("matrix_norm_triangle_inequality"),
        " の Step 1（絶対値の三角不等式）より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left|\sum_{k=1}^{m+1}z_k\right|
&= \left|\left(\sum_{k=1}^{m}z_k\right)+z_{m+1}\right| \\
&\le \left|\sum_{k=1}^{m}z_k\right|+|z_{m+1}| &&(\because\ \blkref{matrix_norm_triangle_inequality}\text{ の Step 1}) \\
&\le \sum_{k=1}^{m}|z_k|+|z_{m+1}| &&(\because\ \text{帰納法の仮定}) \\
&= \sum_{k=1}^{m+1}|z_k| &&(\because\ \text{有限和の末項の吸収})
\end{aligned}`,
      ),
      paragraph([
        "Step 2: 各成分の評価。",
        math(String.raw`1\le i,j\le n`),
        " を固定する。Step 1 と絶対値の乗法性（",
        ref("matrix_norm_triangle_inequality"),
        " の Step 1）より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left|(AB)_{ij}\right|
&= \left|\sum_{k=1}^{n}a_{ik}b_{kj}\right| &&(\because\ \text{行列の積の定義}) \\
&\le \sum_{k=1}^{n}\left|a_{ik}b_{kj}\right| &&(\because\ \text{Step 1}) \\
&= \sum_{k=1}^{n}|a_{ik}|\,|b_{kj}| &&(\because\ \text{絶対値の乗法性})
\end{aligned}`,
      ),
      paragraph([
        "である。ここから、",
        ref("matrix_norm_triangle_inequality"),
        " の Step 0（非負実数の平方の単調性）と Step 4（Cauchy--Schwarz の不等式）により",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left|(AB)_{ij}\right|^2
&\le \left(\sum_{k=1}^{n}|a_{ik}|\,|b_{kj}|\right)^2 &&(\because\ \text{直前の評価と }\blkref{matrix_norm_triangle_inequality}\text{ の Step 0}) \\
&\le \left(\sum_{k=1}^{n}|a_{ik}|^2\right)\left(\sum_{k=1}^{n}|b_{kj}|^2\right) &&(\because\ \blkref{matrix_norm_triangle_inequality}\text{ の Step 4 を } u_k=|a_{ik}|,\ v_k=|b_{kj}| \text{ として適用}) \\
&= \left(\sum_{k=1}^{n}|a_{ik}|^2\right)\left(\sum_{l=1}^{n}|b_{lj}|^2\right) &&(\because\ \text{第 2 因子の和の添字の付け替え})
\end{aligned}`,
      ),
      paragraph([
        "Step 3: 全成分についての和。Step 2 の不等式を ",
        math(String.raw`1\le i,j\le n`),
        " について加えると、右辺の第 1 因子は ",
        math(String.raw`i`),
        " のみ、第 2 因子は ",
        math(String.raw`j`),
        " のみに依存するので二重和が積に分解して、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\|AB\|^2
&= \sum_{i=1}^{n}\sum_{j=1}^{n}\left|(AB)_{ij}\right|^2 &&(\because\ \|\cdot\| \text{ の定義と } \left(\sqrt{a}^{(\mathbb{R}_{\ge 0})}\right)^2=a) \\
&\le \sum_{i=1}^{n}\sum_{j=1}^{n}
\left(\sum_{k=1}^{n}|a_{ik}|^2\right)\left(\sum_{l=1}^{n}|b_{lj}|^2\right) &&(\because\ \text{Step 2}) \\
&= \left(\sum_{i=1}^{n}\sum_{k=1}^{n}|a_{ik}|^2\right)
   \left(\sum_{j=1}^{n}\sum_{l=1}^{n}|b_{lj}|^2\right) &&(\because\ \text{有限和の分配律}) \\
&= \|A\|^2\,\|B\|^2 &&(\because\ \|\cdot\| \text{ の定義と } \left(\sqrt{a}^{(\mathbb{R}_{\ge 0})}\right)^2=a) \\
&= \left(\|A\|\cdot\|B\|\right)^2 &&(\because\ \text{非負実数の積の平方 } (xy)^2=x^2y^2)
\end{aligned}`,
      ),
      paragraph([
        "Step 4: 結論。",
        math(String.raw`\|AB\|\ge 0`),
        " かつ ",
        math(String.raw`\|A\|\cdot\|B\|\ge 0`),
        " であるから、",
        ref("matrix_norm_triangle_inequality"),
        " の Step 0 より",
      ]),
      displayMath(String.raw`\|AB\|\le\|A\|\cdot\|B\|
\qquad(\because\ \blkref{matrix_norm_triangle_inequality}\text{ の Step 0 を Step 3 の平方の不等式へ適用})`),
    ],
    conversion: {
      status: "converted",
      notes: [
        "2026-08-10: Step 2（各成分の評価）が、3 つの式を別々の displayMath に置き、" +
          "その間に「両辺は非負であるから」「さらに…適用すると」「よって」という日本語を" +
          "挟んでいた。どの不等号がどの根拠によるのかが式から読み取れないので、" +
          "平方以降を 1 行 1 関係の 3 段の鎖へまとめ、各行の末尾に (∵ …) を置いた" +
          "（平方の単調性・Cauchy--Schwarz・和の添字の付け替えが別々の根拠であることが式の上に現れる）。" +
          "あわせて、鎖の第 1 段（絶対値を行列の積の定義で書き下す段）に根拠が無かったので付けた。" +
          "段は増えており、減った段は無い。主張も証明の筋も変えていない。",
        "2026-08-31: 根拠の無い行が四つ残っていた（Step 1 の末項の吸収の段、Step 2 の" +
          "行列の積の定義で書き下す段、Step 3 のノルムの定義へ戻す段と積の平方へまとめる段）。" +
          "それぞれの行末に (∵ …) を付けた。式・段数・主張・証明の筋は変えていない。",
        "2026-09-02 の式変形統一で、四本の鎖の根拠 14 行を行中の \\quad (\\because …) から" +
          "行末の根拠列（aligned の &&）へ揃えた。式変形・根拠・段数・参照は変えていない。",
        "2026-09-04: 式変形の書き方の統一。Step 4 の結論式の根拠が直前の散文だけに" +
          "置かれていたので、式の行末へ Step 0 と Step 3 の平方の不等式を明記した。" +
          "内容・式変形・根拠は変えていない。",
        "2026-09-04: 式変形の書き方の統一。行列ノルムの基本性質を使う四つの行で、" +
          "根拠名だけを書いていた箇所へ対応ラベルを行末から直接付けた。" +
          "内容・式変形・根拠は変えていない。",
        "原文の proof は TODO のみ。ここで証明を与えた。" +
          "原文にはノルムの定義そのものが無かったため、Frobenius ノルムを定義するブロック" +
          "（labels: def_matrix_norm）とその基本性質のブロック（labels: matrix_norm_triangle_inequality）を" +
          "本ブロックの直前に追加している。",
      ],
    },
  },
  {
    id: "linear_space_general_003c_claim_matrix_norm_vector_bound",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 3 },
    title: { text: "行列ノルムによる数ベクトルの評価" },
    labels: ["matrix_norm_vector_bound"],
    statement: [
      paragraph(["行列と数ベクトルの積は ", ref("mat_mult"), "、零成分の絶対値は ", ref("matrix_norm_triangle_inequality"), " の証明冒頭、0 の項を落とす実数の有限和は ", ref("finite_sum_of_real_numbers_with_single_nonzero_term"), "、積のノルムの評価は ", ref("matrix_norm_submultiplicativity"), " による。"]),
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        "、",
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(n,K)`),
        "、",
        math(String.raw`w \in K^n`),
        " について、",
      ]),
      displayMath(String.raw`\|Aw\| \le \|A\| \cdot \|w\|`),
      paragraph([
        "ここで ",
        math(String.raw`\|\cdot\|`),
        " は ",
        ref("def_matrix_norm"),
        " のノルム（左辺と右辺第 2 因子は ",
        math(String.raw`K^n`),
        " のノルム、右辺第 1 因子は ",
        math(String.raw`\mathrm{Mat}(n,K)`),
        " のノルム）である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`w=(w_1,\dots,w_n)`),
        " に対し、第 1 列が ",
        math(String.raw`w`),
        "、第 2 列以降が ",
        math(String.raw`0`),
        " である行列 ",
        math(String.raw`W\in\mathrm{Mat}(n,K)`),
        " を",
      ]),
      displayMath(
        String.raw`W_{i1} := w_i \quad (1\le i\le n), \qquad
W_{ij} := 0 \quad (1\le i\le n,\ 2\le j\le n)`,
      ),
      paragraph(["で定める。第 1 列の成分は"]),
      displayMath(String.raw`\begin{aligned}
(AW)_{i1}
&=\sum_{k=1}^{n}a_{ik}W_{k1}
&&(\because\ \text{行列の積の定義})\\
&=\sum_{k=1}^{n}a_{ik}w_k
&&(\because\ W\ \text{の第 1 列の定め方})\\
&=(Aw)_i
&&(\because\ \text{行列と数ベクトルの積の定義})
\end{aligned}`),
      paragraph([
        "であり、",
        math(String.raw`2\le j\le n`),
        " について第 ",
        math(String.raw`j`),
        " 列の成分は",
      ]),
      displayMath(String.raw`\begin{aligned}
(AW)_{ij}
&=\sum_{k=1}^{n}a_{ik}W_{kj}
&&(\because\ \text{行列の積の定義})\\
&=\sum_{k=1}^{n}a_{ik}\cdot 0
&&(\because\ W\ \text{の第 2 列以降の定め方})\\
&=\sum_{k=1}^{n}0
&&(\because\ K=\mathbb{R}\ \text{なら}\ \blkref{real_times_zero_is_zero}\text{、}K=\mathbb{C}\ \text{なら}\ \blkref{complex_times_zero_is_zero}\ \text{を各項へ}\ (x \to a_{ik},\ z \to a_{ik}))
\end{aligned}`),
      paragraph([
        "である（",
        math(String.raw`W`),
        " の成分と各項の ",
        math(String.raw`0`),
        " は ",
        math(String.raw`K`),
        " の 0 で、",
        math(String.raw`K=\mathbb{C}`),
        " のときは ",
        math(String.raw`0_{\mathbb{C}}`),
        " である）。右辺の有限和は、",
        math(String.raw`K=\mathbb{C}`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{k=1}^{n}0_{\mathbb{C}}
&=0_{\mathbb{C}}
&&(\because\ \blkref{finite_sum_of_complex_zeros}\ (m \to n))
\end{aligned}`),
      paragraph([
        "、",
        math(String.raw`K=\mathbb{R}`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{k=1}^{n}0
&=\iota_{\mathbb{Z}\to\mathbb{R}}(n)\cdot 0
&&(\because\ \blkref{finite_sum_of_constant_real_number}\ (m \to n,\ r \to 0))\\
&=0
&&(\because\ \blkref{real_times_zero_is_zero}\ (x \to \iota_{\mathbb{Z}\to\mathbb{R}}(n)))
\end{aligned}`),
      paragraph([
        "であるから、",
        math(String.raw`(AW)_{ij}=0`),
        " である。さらに ",
        math(String.raw`1\le i\le n`),
        "、",
        math(String.raw`2\le j\le n`),
        " について（絶対値の中の ",
        math(String.raw`0`),
        " は ",
        math(String.raw`K`),
        " の 0、それ以外の ",
        math(String.raw`0`),
        " は ",
        math(String.raw`\mathbb{R}`),
        " の 0 である）",
      ]),
      displayMath(String.raw`\begin{aligned}
\left|(AW)_{ij}\right|^2
&=\left|0\right|^2
&&(\because\ \text{上の}\ (AW)_{ij}=0)\\
&=0^2
&&(\because\ \blkref{matrix_norm_triangle_inequality}\ \text{の証明の Step 1 の}\ |z|=0 \iff z=0\ (z \to 0))\\
&=0\cdot 0
&&(\because\ \blkref{square_of_real_number_is_product}\ (r \to 0))\\
&=0
&&(\because\ \blkref{real_times_zero_is_zero}\ (x \to 0))
\end{aligned}`),
      paragraph(["、"]),
      displayMath(String.raw`\begin{aligned}
\left|W_{ij}\right|^2
&=\left|0\right|^2
&&(\because\ W\ \text{の第 2 列以降の定め方})\\
&=0^2
&&(\because\ \blkref{matrix_norm_triangle_inequality}\ \text{の証明の Step 1 の}\ |z|=0 \iff z=0\ (z \to 0))\\
&=0\cdot 0
&&(\because\ \blkref{square_of_real_number_is_product}\ (r \to 0))\\
&=0
&&(\because\ \blkref{real_times_zero_is_zero}\ (x \to 0))
\end{aligned}`),
      paragraph([
        "である。したがって ",
        math(String.raw`1\le i\le n`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{n}\left|(AW)_{ij}\right|^2
&=\left|(AW)_{i1}\right|^2
&&(\because\ \blkref{finite_sum_of_real_numbers_with_single_nonzero_term}\ (m \to n,\ r_j \to \left|(AW)_{ij}\right|^2,\ k \to 1)\text{。}j \ne 1\ \text{の項は上の等式により}\ 0)
\end{aligned}`),
      paragraph(["、"]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{n}\left|W_{ij}\right|^2
&=\left|W_{i1}\right|^2
&&(\because\ \blkref{finite_sum_of_real_numbers_with_single_nonzero_term}\ (m \to n,\ r_j \to \left|W_{ij}\right|^2,\ k \to 1)\text{。}j \ne 1\ \text{の項は上の等式により}\ 0)
\end{aligned}`),
      paragraph([
        "である。これらを使って",
      ]),
      displayMath(String.raw`\begin{aligned}
\|AW\|
&=\sqrt{\sum_{i=1}^{n}\sum_{j=1}^{n}\left|(AW)_{ij}\right|^2}^{\,(\mathbb{R}_{\ge 0})}
&&(\because\ \text{ノルムの定義。}\blkref{def_matrix_norm})\\
&=\sqrt{\sum_{i=1}^{n}\left|(AW)_{i1}\right|^2}^{\,(\mathbb{R}_{\ge 0})}
&&(\because\ \text{上の}\ \textstyle\sum_{j=1}^{n}\left|(AW)_{ij}\right|^2=\left|(AW)_{i1}\right|^2\ \text{を各}\ i\ \text{へ})\\
&=\sqrt{\sum_{i=1}^{n}\left|(Aw)_i\right|^2}^{\,(\mathbb{R}_{\ge 0})}
&&(\because\ \text{上の第 1 列の成分の等式})\\
&=\|Aw\|
&&(\because\ \text{ノルムの定義。}\blkref{def_matrix_norm})
\end{aligned}`),
      paragraph([
        "、および",
      ]),
      displayMath(String.raw`\begin{aligned}
\|W\|
&=\sqrt{\sum_{i=1}^{n}\sum_{j=1}^{n}\left|W_{ij}\right|^2}^{\,(\mathbb{R}_{\ge 0})}
&&(\because\ \text{ノルムの定義。}\blkref{def_matrix_norm})\\
&=\sqrt{\sum_{i=1}^{n}\left|W_{i1}\right|^2}^{\,(\mathbb{R}_{\ge 0})}
&&(\because\ \text{上の}\ \textstyle\sum_{j=1}^{n}\left|W_{ij}\right|^2=\left|W_{i1}\right|^2\ \text{を各}\ i\ \text{へ})\\
&=\sqrt{\sum_{i=1}^{n}\left|w_i\right|^2}^{\,(\mathbb{R}_{\ge 0})}
&&(\because\ W\ \text{の第 1 列の定め方})\\
&=\|w\|
&&(\because\ \text{ノルムの定義。}\blkref{def_matrix_norm})
\end{aligned}`),
      paragraph([
        "を得る。したがって",
      ]),
      displayMath(String.raw`\begin{aligned}
\|Aw\|
&=\|AW\|
&&(\because\ \text{上の第 1 の等式})\\
&\le\|A\|\cdot\|W\|
&&(\because\ \text{行列ノルムの劣乗法性。}\blkref{matrix_norm_submultiplicativity})\\
&=\|A\|\cdot\|w\|
&&(\because\ \text{上の第 2 の等式})
\end{aligned}`),
      paragraph([
        "である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "原文（Typst）に対応ブロックは無い。exp 級数の各点収束（labels: exp_converges）の証明で" +
          "行列ノルムから数ベクトルの評価へ移る箇所が必要になるため、劣乗法性の直後に置いた。",
        "2026-08-10: 式変形の書き方を統一した。もとは 4 つの式を別々に置き、その間に" +
          "「行列の積の定義より」「である。|0|=0 より第 2 列以降は平方和に寄与しないので」" +
          "「したがって …より」という日本語を挟んだうえ、1 つの式に 2 つ以上の等号を並べて" +
          "根拠を 1 つも書いていなかった。どの等号がどの根拠によるのかが式から読み取れないので、" +
          "1 行 1 関係の 4 つの鎖へ分け（第 1 列の成分・第 2 列以降の成分・‖AW‖=‖Aw‖ と ‖W‖=‖w‖・" +
          "結論）、各行の末尾に (∵ …) を置いた。この生成器は blkref を定義していないので、" +
          "(∵ …) には引いたブロックの題を書き、ラベル参照は式の直後に置いた。" +
          "段は増えており、減った段は無い（‖W‖=‖w‖ の側はもとが 2 つの等号を 1 行に並べていたので" +
          "4 段へ開いた）。主張も証明の筋も変えていない。",
        "2026-09-02: 三つの鎖の直後に置いていた参照一覧（ノルムの定義・ノルムの基本性質の Step 1・" +
          "劣乗法性）を削り、それらを実際に使う各行末の (∵ …) の \\blkref へ移した" +
          "（blkref が使えるようになったため）。内容・式変形・根拠・参照は不変である。",
        "2026-11-15（Lean の通しの証明のゴールラインの確認）: 第 2 列以降の成分の鎖の最後の行「Σ a_{ik}·0 = 0」の根拠「0 を掛けた項だけの有限和は 0」（右から 0 を掛けると 0 と、0 だけの有限和は 0 の 2 つの事実を 1 行で使っていた）を割った。鎖は Σ 0 で止め、各項を 0 にする行を K = ℝ なら real_times_zero_is_zero、K = ℂ なら complex_times_zero_is_zero の参照にし、Σ 0 = 0 を K = ℂ は finite_sum_of_complex_zeros、K = ℝ は finite_sum_of_constant_real_number と real_times_zero_is_zero の鎖で示した（(AW)_{ij} = 0 という結論は不変）。",
        "2026-11-16（Lean の通しの証明のゴールラインの確認）: ‖AW‖ と ‖W‖ の鎖の 2 行目の根拠「|0| = 0（ノルムの基本性質の Step 1）なので第 2 列以降は平方和に寄与しない」（|0| = 0、0 の平方は 0、0 の項を落とした ℝ の有限和の 3 つの事実を 1 つの根拠で使っていた）を割った。鎖の前に、2 ≤ j ≤ n の |(AW)_{ij}|^2 と |W_{ij}|^2 を |0|^2 = 0^2 = 0·0 = 0（matrix_norm_triangle_inequality の Step 1・square_of_real_number_is_product・real_times_zero_is_zero）とする鎖と、内側の和を新しく足した finite_sum_of_real_numbers_with_single_nonzero_term で第 1 列の項に縮める等式を置き、2 行目の根拠をその等式の参照にした（鎖の両端と主張は不変）。",
        "2026-11-17（Lean の通しの証明のゴールラインの確認）: 上の 2026-08-10 の記録にある「この生成器は \\blkref を定義していない」は当時の状態で、いまとは合わない。いまの生成器は \\blkref を定義しており（tools/build-latex.ts は \\cref に、tools/build-html.ts はブロックへのリンクに展開する）、本文のブロックは式の行の (∵ …) の中から \\blkref で引ける。",
      ],
    },
  },
  {
    id: "linear_space_general_003d_claim_matrix_completeness",
    kind: "claim",
    origin: { path: "structured-latex/content/002_linear_space_general.ts", ordinal: 3 },
    title: { tex: String.raw`\mathrm{Mat}(n,K) \text{ の完備性と絶対収束判定}` },
    labels: ["matrix_completeness"],
    statement: [
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        "、",
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        " とし、ノルムと収束は ",
        ref("def_matrix_norm"),
        " のものとする。",
      ]),
      list([
        [
          "(1)（完備性）",
          math(String.raw`(A_N)_{N\ge 0}`),
          " を ",
          math(String.raw`\mathrm{Mat}(n,K)`),
          " の列とし、Cauchy 列である、すなわち",
          math(
            String.raw`\ \forall\varepsilon\in\mathbb{R}_{>0},\ \exists N_0\in\mathbb{Z}_{\ge 0}\ \text{s.t.}\ \forall N,M\ge N_0,\ \|A_N-A_M\|<\varepsilon\ `,
          ),
          "とする。このとき ",
          math(String.raw`A\in\mathrm{Mat}(n,K)`),
          " が存在して ",
          math(String.raw`A_N\to A`),
          "。",
        ],
        [
          "(2)（絶対収束判定）",
          math(String.raw`B_0,B_1,\dots\in\mathrm{Mat}(n,K)`),
          " について実数列の級数 ",
          math(String.raw`\sum_{m=0}^{\infty}\|B_m\|`),
          " が収束するならば ",
          math(String.raw`\sum_{m=0}^{\infty}B_m`),
          " は ",
          math(String.raw`\mathrm{Mat}(n,K)`),
          " において収束し、",
          math(String.raw`\left\|\sum_{m=0}^{\infty}B_m\right\|\le\sum_{m=0}^{\infty}\|B_m\|`),
          "。",
        ],
      ]),
    ],
    proof: [
      paragraph([
        "Step 1: 成分は ノルムで抑えられる。",
        math(String.raw`A=(a_{ij})\in\mathrm{Mat}(n,K)`),
        " と ",
        math(String.raw`1\le i,j\le n`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
|a_{ij}|^2
&\le\sum_{k=1}^{n}\sum_{l=1}^{n}|a_{kl}|^2
&& (\because \text{非負項の有限和は各項以上})\\
&=\|A\|^2
&& (\because \text{行列ノルムの定義})
\end{aligned}`,
      ),
      paragraph([
        "であり、",
        math(String.raw`|a_{ij}|\ge 0`),
        "、",
        math(String.raw`\|A\|\ge 0`),
        " であるから ",
        ref("matrix_norm_triangle_inequality"),
        " の Step 0 より ",
        "次の一段を得る。",
      ]),
      displayMath(String.raw`|a_{ij}|\le\|A\|
\quad (\because \text{直前の平方の評価と非負実数の平方の単調性})`),
      paragraph([
        "Step 2: ",
        math(String.raw`K`),
        " の Cauchy 列は収束する。",
        math(String.raw`K=\mathbb{R}`),
        " のときは ",
        math(String.raw`\mathbb{R}`),
        " の完備性そのものである。",
        math(String.raw`K=\mathbb{C}`),
        " のとき、",
        math(String.raw`z=(x,y)\in\mathbb{C}`),
        " について ",
        ref("abs_basic_properties"),
        " (2) より、次の一続きの評価を得る。",
      ]),
      displayMath(String.raw`\begin{aligned}
|z|^2
&=x^2+y^2
&& (\because \text{複素数の絶対値の平方})\\
&\ge x^2
&& (\because y^2\ge0)\\
&=|x|^2
&& (\because \text{実数の絶対値の定義})
\end{aligned}`),
      paragraph([
        "最後の等号は実数の絶対値の定義 ",
        math(String.raw`|x|\in\{x,-x\}`),
        " による。",
        ref("matrix_norm_triangle_inequality"),
        " の Step 0 より ",
        math(String.raw`|x|\le|z|`),
        "、同様に ",
        math(String.raw`|y|\le|z|`),
        "。",
        ref("complex_numbers_form_a_field"),
        " より ",
        math(String.raw`\mathbb{C}`),
        " の加法とその逆元は成分ごとである。いま示した評価を ",
        math(String.raw`z=z_N-z_M`),
        " に適用すると",
      ]),
      displayMath(String.raw`\begin{aligned}
z_N-z_M&=(x_N-x_M,\ y_N-y_M)
&& (\because \mathbb C\text{ の減法は成分ごと})\\
|x_N-x_M|&\le|z_N-z_M|
&& (\because \text{直前の第 1 成分の評価})\\
|y_N-y_M|&\le|z_N-z_M|
&& (\because \text{同じ評価の第 2 成分版})
\end{aligned}`),
      paragraph([
        "よって ",
        math(String.raw`\mathbb{C}`),
        " の Cauchy 列 ",
        math(String.raw`(z_N)=((x_N,y_N))`),
        " に対して ",
        math(String.raw`(x_N),(y_N)`),
        " は ",
        math(String.raw`\mathbb{R}`),
        " の Cauchy 列であり、",
        math(String.raw`\mathbb{R}`),
        " の完備性より ",
        math(String.raw`x_N\to x`),
        "、",
        math(String.raw`y_N\to y`),
        " なる ",
        math(String.raw`x,y\in\mathbb{R}`),
        " が存在する。このとき ",
        ref("abs_basic_properties"),
        " (2) より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
|z_N-(x,y)|^2
&=(x_N-x)^2+(y_N-y)^2
&& (\because \text{複素数の絶対値の平方})\\
&\longrightarrow 0
&& (\because x_N\to x\text{ と }y_N\to y)
\end{aligned}`,
      ),
      paragraph([
        "であるから ",
        math(String.raw`|z_N-(x,y)|\to 0`),
        "（非負実数について ",
        math(String.raw`u_N^2\to 0\Rightarrow u_N\to 0`),
        "。実際 ",
        math(String.raw`\varepsilon>0`),
        " に対し ",
        math(String.raw`u_N^2<\varepsilon^2`),
        " なる ",
        math(String.raw`N`),
        " 以降で ",
        ref("matrix_norm_triangle_inequality"),
        " の Step 0 より ",
        math(String.raw`u_N<\varepsilon`),
        "）。",
      ]),
      paragraph([
        "Step 3: (1) の証明。",
        math(String.raw`(A_N)`),
        " を Cauchy 列とすると、Step 1 より各成分について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left|(A_N)_{ij}-(A_M)_{ij}\right|
&=\left|(A_N-A_M)_{ij}\right|
&&(\because\ \text{行列の差は成分ごとである})\\
&\le\|A_N-A_M\|
&&(\because\ \text{Step 1})
\end{aligned}`,
      ),
      paragraph([
        "であるから、",
        math(String.raw`((A_N)_{ij})_N`),
        " は ",
        math(String.raw`K`),
        " の Cauchy 列である。Step 2 よりその極限 ",
        math(String.raw`a_{ij}\in K`),
        " が存在する。",
        math(String.raw`A:=(a_{ij})\in\mathrm{Mat}(n,K)`),
        " とおくと",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\|A_N-A\|^2
&=\sum_{i=1}^{n}\sum_{j=1}^{n}\left|(A_N)_{ij}-a_{ij}\right|^2
&& (\because \text{行列ノルムの定義})\\
&\longrightarrow 0
&& (\because \text{有限個の }0\text{ に収束する実数列の和})
\end{aligned}`,
      ),
      paragraph([
        "であり、Step 2 末尾と同じ理由で ",
        math(String.raw`\|A_N-A\|\to 0`),
        "、すなわち ",
        math(String.raw`A_N\to A`),
        "。",
      ]),
      paragraph([
        "Step 4: (2) の証明。",
        math(String.raw`S_N:=\sum_{m=0}^{N}B_m`),
        "、",
        math(String.raw`T_N:=\sum_{m=0}^{N}\|B_m\|`),
        " とおく。仮定より ",
        math(String.raw`(T_N)`),
        " は収束するので Cauchy 列である。",
        math(String.raw`N>M`),
        " のとき ",
        ref("matrix_norm_triangle_inequality"),
        " (3) を繰り返し用いて",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\|S_N-S_M\|
&=\left\|\sum_{m=M+1}^{N}B_m\right\|
&&(\because\ S_N\ \text{と}\ S_M\ \text{の定義と、有限和の差})\\
&\le\sum_{m=M+1}^{N}\|B_m\|
&&(\because\ \text{行列ノルムの三角不等式を繰り返し用いる})\\
&=T_N-T_M
&&(\because\ T_N\ \text{と}\ T_M\ \text{の定義と、有限和の差})
\end{aligned}`,
      ),
      paragraph([
        "であるから ",
        math(String.raw`(S_N)`),
        " は Cauchy 列であり、(1) より ",
        math(String.raw`S:=\lim_{N\to\infty}S_N`),
        " が存在する。すなわち ",
        math(String.raw`\sum_{m=0}^{\infty}B_m=S`),
        "。",
      ]),
      paragraph([
        "Step 5: ノルムの評価。",
        ref("matrix_norm_triangle_inequality"),
        " (3) より",
      ]),
      displayMath(String.raw`\begin{aligned}
\|S_N\|
&\le T_N
&& (\because \text{行列ノルムの三角不等式を有限回適用})\\
&\le T
&& (\because \text{非負項の級数の部分和はその極限以下})
\end{aligned}`),
      paragraph([
        "ここで ", math(String.raw`T:=\sum_{m=0}^{\infty}\|B_m\|`), " である。",
        math(String.raw`(T_N)`),
        " は非負項の級数の部分和なので単調非減少であり ",
        math(String.raw`T_N\le T`),
        "。また ",
        ref("matrix_norm_triangle_inequality"),
        " (3) より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\|S\|
&\le\|S-S_N\|+\|S_N\|
&&(\because\ S=(S-S_N)+S_N\ \text{と行列ノルムの三角不等式})\\
&\le\|S-S_N\|+T
&&(\because\ \|S_N\|\le T)
\end{aligned}`,
      ),
      paragraph([
        "であり、右辺第 1 項は ",
        math(String.raw`N\to\infty`),
        " で ",
        math(String.raw`0`),
        " に収束する。",
        math(String.raw`\|S\|`),
        " は ",
        math(String.raw`N`),
        " によらない定数であるから ",
        math(String.raw`\|S\|\le T`),
        "。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "原文（Typst）に対応ブロックは無い。exp 級数の収束（labels: exp_converges）と" +
          "可換行列の exp 積公式（labels: theorem_exp_product）が前提とする" +
          "「Mat(n,K) が完備であること」「絶対収束すれば収束すること」を明示するために追加した。",
        "式変形の書き方の統一（2026-08-10）。3 箇所の式が 1 行に 2 つ以上の関係を並べ、" +
          "根拠を 1 つも書いていなかった（Step 3 の成分の評価、Step 4 の部分和の差の評価、" +
          "Step 5 のノルムの評価）。どの関係がどの根拠によるのかが式から読み取れないので、" +
          "それぞれ 1 行 1 関係の鎖へ分け、各行の末尾に (∵ …) を置いた。" +
        "段は増えており、減った段は無い。主張も証明の筋も変えていない。",
        "2026-08-31: 完備性と絶対収束判定の証明に残っていた一行複数関係を開いた。" +
          "成分平方の評価、複素数の成分評価、複素差の二成分評価、極限二箇所、部分和ノルムの二段を、" +
          "一行一関係と行末根拠へ直した。既存の参照・段・主張・証明の筋は変えていない。",
      ],
    },
  },
  {
    id: "linear_space_general_003b_claim_matrix_multiplication_continuity",
    kind: "claim",
    origin: { path: "_old/typst/parts/002_線型空間の一般論/002_claim_行列ノルムの劣乗法性.typ", ordinal: 3 },
    title: { text: "行列乗算の連続性" },
    labels: ["matrix_multiplication_continuity"],
    lean: ["Ising2D.matrix_mul_right_tendsto"],
    statement: [
      paragraph(["ノルムと収束は ", ref("def_matrix_norm"), "、行列積は ", ref("mat_mult"), "、積のノルムの評価は ", ref("matrix_norm_submultiplicativity"), " による。", math(String.raw`(A_N)_{N\in\mathbb Z_{\ge0}}`), " は以下の行列空間の列とする。"]),
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        "、",
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A_N, A, B \in \mathrm{Mat}(n, K)`),
        "、",
        math(String.raw`\|A_N - A\| \to 0`),
        " のとき、",
      ]),
      displayMath(String.raw`\|A_N B - AB\| \to 0`),
    ],
    proof: [
      displayMath(
        String.raw`\begin{aligned}
\|A_N B - AB\|
&= \|(A_N - A)B\|
&&(\because\ \text{行列の積の右分配律})\\
&\leq \|A_N - A\| \cdot \|B\|
&&(\because\ \text{行列ノルムの劣乗法性。}\blkref{matrix_norm_submultiplicativity})\\
&\to 0
&&(\because\ \|A_N - A\| \to 0\ \text{と、収束する実数列に定数を掛けた列の極限})
\end{aligned}`,
      ),
    ],
    conversion: {
      status: "converted",
      notes: [
        "式変形の書き方の統一（2026-08-10）。3 段の鎖はもとから 1 行 1 関係になっていたが、" +
          "どの関係がどの根拠によるのかが式の上に無く、引いたブロックの参照が式の後ろに" +
          "1 つだけ置かれていた。各行の末尾に (∵ …) を置いた（右分配則・劣乗法性・" +
          "収束する実数列に定数を掛けた列の極限が別々の根拠であることが、これで式の上に現れる）。" +
          "段は増えておらず減ってもおらず、主張も証明の筋も変えていない。",
        "2026-09-03 の式変形統一で、証明末尾の参照一覧を削除し、行列ノルムの劣乗法性を" +
          "使う不等式行の行末へラベル参照を移した。内容・式変形・根拠は変えていない。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_matrix_multiplication_continuity_in_right_factor",
    kind: "claim",
    title: { text: "行列乗算の右の因子についての連続性" },
    labels: ["matrix_multiplication_continuity_in_right_factor"],
    lean: ["Ising2D.matrix_mul_left_tendsto"],
    statement: [
      paragraph(["ノルムと収束は ", ref("def_matrix_norm"), "、行列積は ", ref("mat_mult"), "、積のノルムの評価は ", ref("matrix_norm_submultiplicativity"), " による。", math(String.raw`(A_N)_{N\in\mathbb Z_{\ge0}}`), " は以下の行列空間の列とする。"]),
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A_N, A, B \in \mathrm{Mat}(n, \mathbb{C})`),
        "、",
        math(String.raw`\|A_N - A\| \to 0`),
        " のとき、",
      ]),
      displayMath(String.raw`\|B A_N - BA\| \to 0`),
    ],
    proof: [
      displayMath(
        String.raw`\begin{aligned}
\|B A_N - BA\|
&= \|B(A_N - A)\|
&&(\because\ \text{行列の積の左分配律})\\
&\leq \|B\| \cdot \|A_N - A\|
&&(\because\ \blkref{matrix_norm_submultiplicativity}\ (K \to \mathbb{C},\ A \to B,\ B \to A_N - A))\\
&\to 0
&&(\because\ \|A_N - A\| \to 0\ \text{と、収束する実数列に定数を掛けた列の極限。左辺は非負なので、上の評価から挟み撃ちで})
\end{aligned}`,
      ),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。eigenvalues_of_check_Vprime の Step 3' が Q̌_ε(lim E_K) = lim(Q̌_εE_K) を「行列積の連続性」で済ませていたが、matrix_multiplication_continuity は左の因子が動く形 A_NB → AB しか述べていないので、右の因子が動く形を足した。証明は matrix_multiplication_continuity と同じ 3 行で、根拠の名前の付け方も揃えた（分配則の根拠は同じく名前だけ）。係数は使う箇所に合わせて ℂ に固定した。",
      ],
    },
  },
  {
    id: "linear_space_general_claim_scalar_sequence_times_matrix_converges",
    kind: "claim",
    title: { text: "収束する複素数の列による行列のスカラー倍は収束する" },
    labels: ["scalar_sequence_times_matrix_converges"],
    lean: ["Ising2D.smul_matrix_tendsto"],
    statement: [
      paragraph([
        "ノルムと収束は ",
        ref("def_matrix_norm"),
        "、スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "、行列の差は ",
        ref("def_matrix_difference"),
        "、複素数の差は ",
        ref("def_complex_difference"),
        " による。",
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`(c_N)_{N\in\mathbb Z_{\ge0}}`),
        " を ",
        math(String.raw`\mathbb{C}`),
        " の列、",
        math(String.raw`c \in \mathbb{C}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(n, \mathbb{C})`),
        " とし、",
        ref("def_matrix_norm"),
        " の ",
        math(String.raw`\mathbb{C}`),
        " の列の収束の意味で ",
        math(String.raw`c_N \to c`),
        "（すなわち ",
        math(String.raw`|c_N - c| \to 0`),
        "）とする。このとき",
      ]),
      displayMath(String.raw`\|c_N A - cA\| \to 0`),
    ],
    proof: [
      displayMath(
        String.raw`\begin{aligned}
\|c_N A - cA\|
&= \|(c_N - c)A\|
&&(\because\ \blkref{difference_of_scalar_multiples_of_one_matrix}\ (m \to n,\ a \to c_N,\ b \to c))\\
&= |c_N - c| \cdot \|A\|
&&(\because\ \blkref{matrix_norm_triangle_inequality}\ (2)\ (K \to \mathbb{C},\ c \to c_N - c))\\
&\to 0
&&(\because\ |c_N - c| \to 0\ \text{と、収束する実数列に定数を掛けた列の極限})
\end{aligned}`,
      ),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-03（Lean の通しの証明のゴールラインの確認）: 原文（Typst）に対応ブロックは無い。eigenvalues_of_check_Vprime の Step 3・Step 3' の極限の鎖の最後の行が「実指数級数の収束と極限の一意性」で lim((Σ(1/k!)ǧ(ε)^k)Q̌_ε) = exp(ǧ(ε))Q̌_ε を出していた。引いていた real_exp_series_converges は a ∈ ℝ_{≥0} についての主張で、ǧ(ε) < 0 を覆わず、数の列の収束から行列のスカラー倍の列の収束へ移る段も無かった。数の列の極限（scalar_exp_is_limit_of_partial_sums）を行列のスカラー倍の列の極限へ移すために足した。係数は使う箇所に合わせて ℂ に固定した（difference_of_scalar_multiples_of_one_matrix が ℂ だけを述べるため）。",
      ],
    },
  },
]);
