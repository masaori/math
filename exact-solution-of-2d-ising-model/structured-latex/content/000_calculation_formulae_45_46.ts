import { defineBlocks, paragraph, math, displayMath, list, ref } from "../schema.ts";

export default defineBlocks([
  {
    id: "calculation_formulae_046_claim_conjugation_is_ring_homomorphism",
    kind: "claim",
    origin: { path: "_old/typst/parts/000_計算公式/045_claim_共役写像は環準同型.typ", ordinal: 46 },
    title: { text: "共役写像は環準同型" },
    labels: ["conjugation_is_ring_homomorphism"],
    lean: ["Ising2D.Conjugation.conj_mul_matrix", "Ising2D.Conjugation.conj_one_matrix", "Ising2D.Conjugation.conj_comp_matrix", "Ising2D.Conjugation.conj_comp_matrix_of_chains", "Ising2D.Conjugation.mul_mul_inv_rev_matrix", "Ising2D.Conjugation.inv_rev_mul_mul_matrix", "Ising2D.Conjugation.units_mul_inv_rev_matrix", "Ising2D.Conjugation.conj_mul_tensorPow", "Ising2D.Conjugation.conj_one_tensorPow"],
    statement: [
      paragraph([math(String.raw`n \in \mathbb{Z}_{\geq 1}`), " とする。"]),
      paragraph([
        math(String.raw`B \in (\mathrm{Mat}(n,\mathbb{C}))^\times`),
        "（正則）について、",
        ref("mat_conj"),
        " の共役写像 ",
        math(String.raw`T_B : \mathrm{Mat}(n,\mathbb{C}) \to \mathrm{Mat}(n,\mathbb{C})`),
        "、",
        math(String.raw`T_B(A) = (BA)B^{-1}`),
        "（",
        ref("mat_conj"),
        " の定義）は次を満たす。ここで、正則な ",
        math(String.raw`P \in \mathrm{Mat}(n,\mathbb{C})`),
        " について ",
        math(String.raw`P^{-1}`),
        " は ",
        math(String.raw`PP^{-1} = I`),
        " かつ ",
        math(String.raw`P^{-1}P = I`),
        " を満たす行列である（正則の意味。",
        math(String.raw`I := I_{\mathrm{Mat}(n,\mathbb{C})}`),
        "）。",
      ]),
      list([
        ["乗法的: 任意の ", math(String.raw`A, C \in \mathrm{Mat}(n,\mathbb{C})`), " について ", math(String.raw`T_B(AC) = T_B(A) T_B(C)`)],
        ["単位的: ", math(String.raw`T_B(I) = I`)],
        [
          "合成則: ",
          math(String.raw`G, H \in (\mathrm{Mat}(n,\mathbb{C}))^\times`),
          "（正則）について ",
          math(String.raw`GH`),
          " は正則であり、",
          ref("mat_conj"),
          " の共役写像 ",
          math(String.raw`T_G, T_H, T_{GH}`),
          " について ",
          math(String.raw`T_G \circ T_H = T_{GH}`),
        ],
      ]),
    ],
    proof: [
      paragraph([
        "鎖が引く 3 つの主張（行列の積の結合律と、単位行列を左右から掛けること）は、どれもその行列の大きさをすべてこの主張の ",
        math("n"),
        " として使う。",
      ]),
      paragraph(["乗法性を示す。", math(String.raw`A, C \in \mathrm{Mat}(n,\mathbb{C})`), " とする。"]),
      displayMath(
        String.raw`\begin{aligned}
T_B(AC)
&= \bigl(B(AC)\bigr)B^{-1}
&&\bigl(\because\ \blkref{mat_conj}\text{ の }T_B\text{ の定義}\bigr)\\
&= \bigl((BA)C\bigr)B^{-1}
&&\bigl(\because\ \blkref{mat_mult_associative}\bigr)\\
&= \bigl((BA)(IC)\bigr)B^{-1}
&&\bigl(\because\ \blkref{identity_matrix_is_left_unit_of_mat_mult}\bigr)\\
&= \Bigl((BA)\bigl((B^{-1}B)C\bigr)\Bigr)B^{-1}
&&\bigl(\because\ B^{-1}B = I\bigr)\\
&= \Bigl((BA)\bigl(B^{-1}(BC)\bigr)\Bigr)B^{-1}
&&\bigl(\because\ \blkref{mat_mult_associative}\bigr)\\
&= \Bigl(\bigl((BA)B^{-1}\bigr)(BC)\Bigr)B^{-1}
&&\bigl(\because\ \blkref{mat_mult_associative}\bigr)\\
&= \bigl((BA)B^{-1}\bigr)\bigl((BC)B^{-1}\bigr)
&&\bigl(\because\ \blkref{mat_mult_associative}\bigr)\\
&= T_B(A)\bigl((BC)B^{-1}\bigr)
&&\bigl(\because\ \blkref{mat_conj}\text{ の }T_B\text{ の定義}\bigr)\\
&= T_B(A) T_B(C)
&&\bigl(\because\ \blkref{mat_conj}\text{ の }T_B\text{ の定義}\bigr)
\end{aligned}`,
      ),
      paragraph(["単位性を示す。"]),
      displayMath(
        String.raw`\begin{aligned}
T_B(I)
&= (BI)B^{-1}
&&\bigl(\because\ \blkref{mat_conj}\text{ の }T_B\text{ の定義}\bigr)\\
&= BB^{-1}
&&\bigl(\because\ \blkref{identity_matrix_is_right_unit_of_mat_mult}\bigr)\\
&= I
&&\bigl(\because\ BB^{-1} = I\bigr)
\end{aligned}`,
      ),
      paragraph([
        "合成則を示す。",
        math(String.raw`G, H \in (\mathrm{Mat}(n,\mathbb{C}))^\times`),
        "（正則）とする。準備として、",
        math(String.raw`GH`),
        " が正則で ",
        math(String.raw`(GH)^{-1} = H^{-1}G^{-1}`),
        " であることを確認する。",
        math(String.raw`H^{-1}G^{-1}`),
        " が ",
        math(String.raw`GH`),
        " の右逆元かつ左逆元であることを示せばよい。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(GH)(H^{-1}G^{-1})
&= G\bigl(H(H^{-1}G^{-1})\bigr)
&&\bigl(\because\ \blkref{mat_mult_associative}\bigr)\\
&= G\bigl((HH^{-1})G^{-1}\bigr)
&&\bigl(\because\ \blkref{mat_mult_associative}\bigr)\\
&= G(IG^{-1})
&&\bigl(\because\ HH^{-1} = I\bigr)\\
&= GG^{-1}
&&\bigl(\because\ \blkref{identity_matrix_is_left_unit_of_mat_mult}\bigr)\\
&= I
&&\bigl(\because\ GG^{-1} = I\bigr)
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
(H^{-1}G^{-1})(GH)
&= H^{-1}\bigl(G^{-1}(GH)\bigr)
&&\bigl(\because\ \blkref{mat_mult_associative}\bigr)\\
&= H^{-1}\bigl((G^{-1}G)H\bigr)
&&\bigl(\because\ \blkref{mat_mult_associative}\bigr)\\
&= H^{-1}(IH)
&&\bigl(\because\ G^{-1}G = I\bigr)\\
&= H^{-1}H
&&\bigl(\because\ \blkref{identity_matrix_is_left_unit_of_mat_mult}\bigr)\\
&= I
&&\bigl(\because\ H^{-1}H = I\bigr)
\end{aligned}`,
      ),
      paragraph([
        "よって、",
        math(String.raw`H^{-1}G^{-1}`),
        " は ",
        math(String.raw`GH`),
        " の両側逆元であり、",
        math(String.raw`GH`),
        " は正則である。",
        math(String.raw`(GH)^{-1}`),
        " は ",
        math(String.raw`(GH)^{-1}(GH) = I`),
        " を満たすので（正則の意味）、逆元は一つに定まる。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(GH)^{-1}
&= (GH)^{-1}I
&&\bigl(\because\ \blkref{identity_matrix_is_right_unit_of_mat_mult}\bigr)\\
&= (GH)^{-1}\bigl((GH)(H^{-1}G^{-1})\bigr)
&&\bigl(\because\ \text{上の右逆元の鎖}\bigr)\\
&= \bigl((GH)^{-1}(GH)\bigr)(H^{-1}G^{-1})
&&\bigl(\because\ \blkref{mat_mult_associative}\bigr)\\
&= I(H^{-1}G^{-1})
&&\bigl(\because\ (GH)^{-1}(GH) = I\bigr)\\
&= H^{-1}G^{-1}
&&\bigl(\because\ \blkref{identity_matrix_is_left_unit_of_mat_mult}\bigr)
\end{aligned}`,
      ),
      paragraph([
        "任意の ",
        math(String.raw`X \in \mathrm{Mat}(n,\mathbb{C})`),
        " に対して、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(T_G \circ T_H)(X)
&= T_G\bigl(T_H(X)\bigr)
&&\bigl(\because\ \text{写像の合成の定義}\bigr)\\
&= T_G\bigl((HX)H^{-1}\bigr)
&&\bigl(\because\ \blkref{mat_conj}\text{ の }T_B\text{ の定義（}B \to H\text{）}\bigr)\\
&= \Bigl(G\bigl((HX)H^{-1}\bigr)\Bigr)G^{-1}
&&\bigl(\because\ \blkref{mat_conj}\text{ の }T_B\text{ の定義（}B \to G\text{）}\bigr)\\
&= \Bigl(\bigl(G(HX)\bigr)H^{-1}\Bigr)G^{-1}
&&\bigl(\because\ \blkref{mat_mult_associative}\bigr)\\
&= \Bigl(\bigl((GH)X\bigr)H^{-1}\Bigr)G^{-1}
&&\bigl(\because\ \blkref{mat_mult_associative}\bigr)\\
&= \bigl((GH)X\bigr)(H^{-1}G^{-1})
&&\bigl(\because\ \blkref{mat_mult_associative}\bigr)\\
&= \bigl((GH)X\bigr)(GH)^{-1}
&&\bigl(\because\ (GH)^{-1} = H^{-1}G^{-1}\bigr)\\
&= T_{GH}(X)
&&\bigl(\because\ \blkref{mat_conj}\text{ の }T_B\text{ の定義（}B \to GH\text{）}\bigr)
\end{aligned}`,
      ),
      paragraph([
        "が成り立つ。よって、任意の ",
        math(String.raw`X \in \mathrm{Mat}(n,\mathbb{C})`),
        " について ",
        math(String.raw`(T_G \circ T_H)(X) = T_{GH}(X)`),
        " であるから、",
        math(String.raw`T_G \circ T_H = T_{GH}`),
        " である。",
      ]),
    ],
    conversion: {
      status: "converted",
      notes: [
        "2026-11-02: 主張の中で T_B(A) = BAB^{-1} と定義し直していた共役写像を mat_conj の T_B（(BA)B^{-1} と読む）として述べ直し、合成則の T_A・T_{AB} も同じ写像とし、AB が正則であることを主張に入れた（証明の準備で示していた）。" +
          "三つの鎖の括弧を外した行（BACB^{-1} など）を括弧付きの行にし、名前だけの根拠「行列の積の結合法則」「単位元の性質」を mat_mult_associative・identity_matrix_is_left_unit_of_mat_mult・identity_matrix_is_right_unit_of_mat_mult へのラベル参照にした。結合法則を 1 行に 2 回使っていた行を 1 回ずつに割った（乗法性の鎖は 7 行から 9 行、合成則の鎖は 6 行から 8 行、逆元の 2 本は 4 行から 5 行）。合成則の正則な行列を A, B から G, H に、変数 M を X にした（乗法性の A と主張の頭の B、行列の大きさの文字と紛れないように）。「逆元の一意性から (AB)^{-1} = B^{-1}A^{-1}」を、(GH)^{-1}(GH) = I と右逆元の鎖から (GH)^{-1} = H^{-1}G^{-1} を出す 5 行の鎖にした（左逆元の鎖は GH が正則であることに使う）。正則の意味（正則な P について P^{-1} が満たす 2 式）を主張に書いた。主張は弱めていない（「GH は正則」を足した分だけ強めた）。" +
          "Lean の対応は Ising2D.Conjugation.conj_mul_matrix・conj_one_matrix・mul_mul_inv_rev_matrix・inv_rev_mul_mul_matrix・mulUnitOfChains（GH が正則）・units_mul_inv_rev_matrix・conj_comp_matrix・conj_comp_matrix_of_chains（ClaimConjugationIsRingHom.lean）、必要十分版 NecSuf.Conj.sandwich_mul・sandwich_one・sandwich_comp を同じ段の calc にした。数値検証: sagemath/check/117_conjugation_is_ring_homomorphism/check_02_chains.sage。",
        "式変形の書き方の統一（2026-08-09）。Step 1 / Step 2 / Step 3 という番号での区切りを、それぞれの中間目標の名前（乗法性・単位性・合成則）へ変えた。合成則の中の逆元の公式は式変形ではなく準備なので、そう呼び直した。証明の冒頭に置かれていた共役写像の定義への参照を、それを使った各鎖の直後へ移した（この生成器は \\blkref を定義していないので、(∵ …) の中には題を書き、ラベル参照は式の直後に置く）。式変形の段は 1 つも増減していない。",
        "2026-08-31 の式変形統一で、五本の鎖に行中の \\quad(\\because …) で置かれていた根拠 20 行を、他の証明と同じ行末の根拠列（aligned の &&）へ揃えた。内容・式変形・参照は変えていない。",
        "2026-11-17（Lean の通しの証明のゴールラインの確認）: 上の 2026-08-09 の記録にある「この生成器は \\blkref を定義していない」は当時の状態で、いまとは合わない。いまの生成器は \\blkref を定義しており（tools/build-latex.ts は \\cref に、tools/build-html.ts はブロックへのリンクに展開する）、本文のブロックは式の行の (∵ …) の中から \\blkref で引ける。",
      ],
    },
  },
  {
    id: "calculation_formulae_047_claim_commutator_via_anticommutators",
    kind: "claim",
    origin: { path: "_old/typst/parts/000_計算公式/046_claim_交換子と反交換子の関係.typ", ordinal: 47 },
    title: { text: "交換子と反交換子の関係" },
    labels: ["commutator_via_anticommutators"],
    lean: ["Ising2D.matComm_mul_eq_matAcomm_sub_matAcomm"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        " とする。",
        math(String.raw`a, b, c \in \mathrm{Mat}(n,\mathbb{C})`),
        " について、交換子を ",
        math(String.raw`[x, y] := xy - yx`),
        "、反交換子を ",
        math(String.raw`[x, y]_+ := xy + yx`),
        " と定めるとき、",
      ]),
      displayMath(String.raw`[ab, c] = a[b, c]_+ - [a, c]_+ b`),
      paragraph(["が成り立つ。"]),
    ],
    proof: [
      displayMath(
        String.raw`\begin{aligned}
[ab, c]
&= (ab)c - c(ab) &&\bigl(\because \text{交換子の定義}\bigr) \\
&= abc - cab &&\bigl(\because \text{行列の積の結合律}\bigr) \\
&= abc + acb - acb - cab &&\bigl(\because\ acb - acb = O\bigr) \\
&= a(bc + cb) - acb - cab &&\bigl(\because \text{行列の積の分配律}\bigr) \\
&= a(bc + cb) - (ac + ca)b &&\bigl(\because \text{行列の積の分配律}\bigr) \\
&= a[b, c]_+ - [a, c]_+ b &&\bigl(\because \text{反交換子の定義}\bigr)
\end{aligned}`,
      ),
    ],
    conversion: {
      status: "converted",
      notes: [
        "式変形の書き方の統一（2026-08-09）。原文は右辺から始めて左辺へ着く鎖だったので、主張の左辺 [ab, c] から始める向きへ書き直した。原文が黙って使っていた「acb - acb = O を足す」段を 1 行として明示し、原文が 1 行にまとめていた結合法則と分配法則の適用を分けた。段は増えており、減った段は無い。",
        "2026-09-01 の式変形統一で、五段の根拠を行中の \\quad(\\because …) から他の証明と同じ行末の根拠列（aligned の &&）へ揃えた。内容・式変形・根拠は変えていない。",
        "2026-09-03 の式変形統一で、二箇所への分配法則を一行にまとめていた段を、左の括り出しと右の括り出しの二段へ分けた。内容・根拠は変えていない。",
      ],
    },
  },
  {
    id: "finite_matrix_definition_difference",
    kind: "definition",
    title: { text: "行列の差" },
    labels: ["def_matrix_difference"],
    lean: ["Ising2D.matrix_sub_apply", "Ising2D.vec_sub_apply", "Ising2D.matrix_conf_sub_apply", "Ising2D.matrix_conf_sub_tensorPow_apply", "Ising2D.matrix_conf_sub_tensorPow_apply_as_tensorPow", "Ising2D.tensorPow_sub_matrix_conf_apply", "Ising2D.tensorPow_sub_apply", "Ising2D.confVec_sub_apply"],
    statement: [
      paragraph([
        math(String.raw`m, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(m,p,\mathbb{C})`),
        " について、差 ",
        math(String.raw`A - B \in \mathrm{Mat}(m,p,\mathbb{C})`),
        " を、成分ごとに",
      ]),
      displayMath(String.raw`(A - B)_{ik} := A_{ik} - B_{ik}
\qquad (i \in \{1,\dots,m\},\ k \in \{1,\dots,p\})`),
      paragraph([
        "で定める。右辺は ",
        ref("def_complex_difference"),
        " の複素数の差である。数ベクトルの差も ",
        ref("def_complex_number_vectors"),
        " のとおり ",
        math(String.raw`m`),
        " 行 1 列の行列の差としてこの式で定まる。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 本文の多くの証明が「行列の差は成分ごと」を定義のブロックを置かずに根拠にしていた。eigenvector_of_A_theta_tilde Step 1 の同値の鎖を定義から引けるよう足した。",
        "2026-11-26（Lean の点検の直し、状態台帳の行「行列とその演算」の三単位目）: 数ベクトルを n 行 1 列の行列として扱う根拠を、mat_mult の「みなし」の文（名前を付けた写像を通さない同一視で、削った）から、定義のブロック def_complex_number_vectors（ℂ^n := Mat(n,1,ℂ)）の参照にした。式は不変。",
        "2026-11-26（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の三単位目）: 欄 lean に、Lean の TensorPow M（添字が 𝓘_M の行列）の差がこの定義の成分の式を ν を通して読んだものに等しいことを述べる補題 Ising2D.tensorPow_sub_apply を足した（MathematicalTools/KroneckerProductAndMultiFactorBasis/DefinitionMatrixOperationsOverMultiIndices.lean）。式は不変。",
        "2026-11-28（Lean の点検の直し、状態台帳の行「行列とその演算」の四単位目）: 欄 lean に、左右の項の一方を Matrix (Conf M) (Conf M) ℂ、他方を TensorPow M と書いた差の成分がこの定義の成分の式に等しいことを述べる補題 Ising2D.matrix_conf_sub_tensorPow_apply・Ising2D.matrix_conf_sub_tensorPow_apply_as_tensorPow・Ising2D.tensorPow_sub_matrix_conf_apply を足した（MathematicalTools/KroneckerProductAndMultiFactorBasis/DefinitionMatrixOperationsOverMultiIndices.lean）。式は不変。",
      ],
    },
  },
  {
    id: "finite_matrix_definition_zero_matrix",
    kind: "definition",
    title: { text: "零行列" },
    labels: ["def_zero_matrix"],
    lean: ["Ising2D.matrix_zero_apply", "Ising2D.vec_zero_apply", "Ising2D.matrix_conf_zero_apply", "Ising2D.tensorPow_zero_apply", "Ising2D.confVec_zero_apply"],
    statement: [
      paragraph([
        math(String.raw`m, p \in \mathbb{Z}_{\geq 1}`),
        " について、",
        math(String.raw`O \in \mathrm{Mat}(m,p,\mathbb{C})`),
        " を、成分ごとに",
      ]),
      displayMath(String.raw`O_{ik} := 0
\qquad (i \in \{1,\dots,m\},\ k \in \{1,\dots,p\})`),
      paragraph([
        "で定め、零行列と呼ぶ。",
        math(String.raw`p = 1`),
        " のとき（数ベクトルのとき）は ",
        math(String.raw`0`),
        " と書いて零ベクトルと呼ぶ。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 本文の証明が「零行列」「零ベクトル」を定義のブロックを置かずに使っていた。matrix_difference_zero_iff_equal と def_eigenvector が引けるよう足した。",
        "2026-11-26（Lean の点検の直し、状態台帳の行「行列とその演算」の一単位目）: 欄 lean に、Lean の TensorPow M（添字が 𝓘_M の行列）の演算がこの定義の成分の式を ν を通して読んだものに等しいことを述べる補題 Ising2D.tensorPow_zero_apply を足した（MathematicalTools/KroneckerProductAndMultiFactorBasis/DefinitionMatrixOperationsOverMultiIndices.lean）。本文は変えていない。",
        "2026-11-27（Lean の点検の直し、状態台帳の行「行列とその演算」の四単位目）: 欄 lean に、Lean の数ベクトル Conf M → ℂ（本文の ℂ^{2^M} の元を、第 k 成分を ν^{-1}(k) での値として持つ）の零ベクトルの成分がこの定義の p = 1 の場合 O_{k1} := 0 を ν を通して読んだものに等しいことを述べる補題 Ising2D.confVec_zero_apply を足した（同じファイル）。本文は変えていない。",
      ],
    },
  },
  {
    id: "finite_matrix_definition_negation",
    kind: "definition",
    title: { text: "行列の符号反転" },
    labels: ["def_matrix_negation"],
    lean: ["Ising2D.matrix_neg_apply", "Ising2D.matrix_conf_neg_apply", "Ising2D.tensorPow_neg_apply"],
    statement: [
      paragraph([
        math(String.raw`m, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,p,\mathbb{C})`),
        " について、",
        math(String.raw`-A \in \mathrm{Mat}(m,p,\mathbb{C})`),
        " を、成分ごとに",
      ]),
      displayMath(String.raw`(-A)_{ik} := -A_{ik}
\qquad (i \in \{1,\dots,m\},\ k \in \{1,\dots,p\})`),
      paragraph([
        "で定める。右辺の ",
        math(String.raw`-A_{ik} \in \mathbb{C}`),
        " は ",
        ref("multiply_by_minus_one"),
        " による。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: 本文の証明が行列の符号反転 -A を定義のブロックを置かずに使っていた（pauli_matrix_products の反可換性の 3 式など）。pauli_matrix_products が引けるよう足した。",
        "2026-11-26（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の二単位目）: 欄 lean に、Lean の TensorPow M（添字が 𝓘_M の行列）の符号反転がこの定義の成分の式を ν を通して読んだものに等しいことを述べる補題 Ising2D.tensorPow_neg_apply を足した（MathematicalTools/KroneckerProductAndMultiFactorBasis/DefinitionMatrixOperationsOverMultiIndices.lean）。本文は変えていない。",
      ],
    },
  },
  {
    id: "finite_matrix_claim_difference_is_zero_iff_equal",
    kind: "claim",
    title: { text: "行列の差が零行列であることと等しいことの同値" },
    labels: ["matrix_difference_zero_iff_equal"],
    lean: ["Ising2D.matrix_sub_eq_zero_iff", "Ising2D.vec_sub_eq_zero_iff", "Ising2D.matrix_sub_eq_zero_iff_tensorPow", "Ising2D.vec_sub_eq_zero_iff_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, p \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(m,p,\mathbb{C})`),
        " について",
      ]),
      displayMath(String.raw`A - B = O \iff A = B`),
      paragraph([
        "が成り立つ。",
        math(String.raw`A - B`),
        " は ",
        ref("def_matrix_difference"),
        "、",
        math(String.raw`O`),
        " は ",
        ref("def_zero_matrix"),
        " による。",
      ]),
    ],
    proof: [
      paragraph([
        "行列が等しいことは、同じ大きさのもとですべての成分が等しいことである。",
        math(String.raw`i`),
        " は ",
        math(String.raw`\{1,\dots,m\}`),
        "、",
        math(String.raw`k`),
        " は ",
        math(String.raw`\{1,\dots,p\}`),
        " を動く。",
      ]),
      displayMath(String.raw`\begin{aligned}
&A - B = O \\
&\iff \forall i, k,\ (A - B)_{ik} = O_{ik}
   &&\bigl(\because \text{行列の等号は成分ごと}\bigr) \\
&\iff \forall i, k,\ A_{ik} - B_{ik} = O_{ik}
   &&\bigl(\because \blkref{def_matrix_difference}\bigr) \\
&\iff \forall i, k,\ A_{ik} - B_{ik} = 0
   &&\bigl(\because \blkref{def_zero_matrix}\bigr) \\
&\iff \forall i, k,\ A_{ik} = B_{ik}
   &&\bigl(\because \text{移項}\bigr) \\
&\iff A = B
   &&\bigl(\because \text{行列の等号は成分ごと}\bigr)
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: eigenvector_of_A_theta_tilde Step 1 の「Av = λv ⟺ Av − λv = 0」が「移項」とだけ書いて行列（数ベクトル）の差の定義を経ていなかったので、成分ごとの移項に帰着する主張として足した。",
        "2026-11-27（Lean の点検の直し、状態台帳の分離の行「TensorPow 上の行列の基本恒等式」の二十一単位目）: 欄 lean に、Mat(2^M, ℂ) の場合の具体版 Ising2D.matrix_sub_eq_zero_iff_tensorPow を足した（MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimTensorPowMatrixDifferenceZeroIffEqual.lean。番号 ν^{-1} で Fin n の行列へ移して、この主張の Fin n の具体版 Ising2D.matrix_sub_eq_zero_iff を引く）。主張・証明は不変。",
      ],
    },
  },
  {
    id: "finite_matrix_claim_difference_distributes_over_vector_product",
    kind: "claim",
    title: { text: "行列の差と数ベクトルの積の分配律" },
    labels: ["matrix_difference_mul_vector"],
    lean: ["Ising2D.sub_mulVec_eq", "Ising2D.sub_mulVec_eq_apply", "Ising2D.sub_mulVec_tensorPow"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`v \in \mathbb{C}^n`),
        " について",
      ]),
      displayMath(String.raw`Av - Bv = (A - B) v`),
      paragraph([
        "が成り立つ。差は ",
        ref("def_matrix_difference"),
        "、行列と数ベクトルの積は ",
        ref("mat_mult"),
        " による。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,m\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
(Av - Bv)_i
&= (Av)_i - (Bv)_i
   &&\bigl(\because \blkref{def_matrix_difference}\bigr) \\
&= \sum_{j=1}^{n} A_{ij}\,v_j - \sum_{j=1}^{n} B_{ij}\,v_j
   &&\bigl(\because \blkref{mat_mult}\bigr) \\
&= \sum_{j=1}^{n} \left(A_{ij}\,v_j - B_{ij}\,v_j\right)
   &&\bigl(\because \text{有限和の差は項ごとの差の和}\bigr) \\
&= \sum_{j=1}^{n} \left(A_{ij} - B_{ij}\right) v_j
   &&\bigl(\because \text{分配律}\bigr) \\
&= \sum_{j=1}^{n} (A - B)_{ij}\,v_j
   &&\bigl(\because \blkref{def_matrix_difference}\bigr) \\
&= ((A - B) v)_i
   &&\bigl(\because \blkref{mat_mult}\bigr)
\end{aligned}`),
      paragraph([
        "よって全ての成分が一致し、主張を得る。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: eigenvector_of_A_theta_tilde Step 1 が「行列とベクトルの積の分配則」を証明なしに根拠にしていたので足した。",
      ],
    },
  },
  {
    id: "finite_matrix_claim_vector_product_distributes_over_vector_difference",
    kind: "claim",
    title: { text: "行列と数ベクトルの差の積の分配律" },
    labels: ["mat_mult_vector_difference"],
    statement: [
      paragraph([
        math(String.raw`m, n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(m,n,\mathbb{C})`),
        "、",
        math(String.raw`u, w \in \mathbb{C}^n`),
        " について",
      ]),
      displayMath(String.raw`A(u - w) = Au - Aw`),
      paragraph([
        "が成り立つ。差は ",
        ref("def_matrix_difference"),
        "、行列と数ベクトルの積は ",
        ref("mat_mult"),
        " による。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`i \in \{1,\dots,m\}`),
        " を取る。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(A(u - w)\bigr)_i
&= \sum_{j=1}^{n} A_{ij}\,(u - w)_j
   &&\bigl(\because \blkref{mat_mult}\bigr) \\
&= \sum_{j=1}^{n} A_{ij}\,(u_j - w_j)
   &&\bigl(\because \blkref{def_matrix_difference}\bigr) \\
&= \sum_{j=1}^{n} \left(A_{ij}\,u_j - A_{ij}\,w_j\right)
   &&\bigl(\because \text{分配律}\bigr) \\
&= \sum_{j=1}^{n} A_{ij}\,u_j - \sum_{j=1}^{n} A_{ij}\,w_j
   &&\bigl(\because \text{有限和の差は項ごとの差の和}\bigr) \\
&= (Au)_i - (Aw)_i
   &&\bigl(\because \blkref{mat_mult}\bigr) \\
&= (Au - Aw)_i
   &&\bigl(\because \blkref{def_matrix_difference}\bigr)
\end{aligned}`),
      paragraph([
        "よって全ての成分が一致し、主張を得る。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: trace_of_idempotent Step 1 の Q(x − Qx) = Qx − Q(Qx) が「行列の積の分配則」を証明なしに根拠にしていたので、行列の差についての matrix_difference_mul_vector と対をなす、数ベクトルの差についての分配則として足した。",
      ],
    },
  },
  {
    id: "finite_matrix_definition_eigenvector",
    kind: "definition",
    title: { text: "固有ベクトル" },
    labels: ["def_eigenvector"],
    lean: ["Ising2D.IsEigenvector"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(n,\mathbb{C})`),
        "、",
        math(String.raw`\lambda \in \mathbb{C}`),
        " とする。",
        math(String.raw`v \in \mathbb{C}^n`),
        " が",
      ]),
      displayMath(String.raw`v \neq 0 \quad\text{かつ}\quad Av = \lambda v`),
      paragraph([
        "を満たすとき、",
        math(String.raw`v`),
        " を ",
        math(String.raw`A`),
        " の ",
        math(String.raw`\lambda`),
        " に属する固有ベクトルと呼ぶ。",
        math(String.raw`0`),
        " は ",
        math(String.raw`\mathbb{C}^n`),
        " の零ベクトル（",
        ref("def_zero_matrix"),
        "）、",
        math(String.raw`Av`),
        " は ",
        ref("mat_mult"),
        " の行列とベクトルの積、",
        math(String.raw`\lambda v`),
        " は ",
        ref("def_matrix_scalar_multiple"),
        " のスカラー倍である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: eigenvector_of_A_theta_tilde の statement と Step 2 が「固有ベクトル」を定義せずに使っていたので足した。",
      ],
    },
  },
  {
    id: "finite_matrix_definition_eigenvalue",
    kind: "definition",
    title: { text: "固有値" },
    labels: ["def_eigenvalue"],
    lean: ["Ising2D.IsEigenvalue"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(n,\mathbb{C})`),
        " とする。",
        math(String.raw`\lambda \in \mathbb{C}`),
        " について、",
        math(String.raw`A`),
        " の ",
        math(String.raw`\lambda`),
        " に属する固有ベクトル（",
        ref("def_eigenvector"),
        "）が存在するとき、すなわち",
      ]),
      displayMath(String.raw`\exists\, v \in \mathbb{C}^n,\quad v \neq 0 \ \text{かつ}\ Av = \lambda v`),
      paragraph([
        "が成り立つとき、",
        math(String.raw`\lambda`),
        " を ",
        math(String.raw`A`),
        " の固有値と呼ぶ。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: eigenvector_of_A_theta_tilde の Step 1 が「固有値」を定義せずに「固有値 ⟺ det(A(θ) − λI) = 0」を使っていたので足した。",
      ],
    },
  },
  {
    id: "finite_matrix_definition_simple_eigenvalue",
    kind: "definition",
    title: { text: "単純固有値" },
    labels: ["def_simple_eigenvalue"],
    lean: ["Ising2D.IsSimpleEigenvalue", "Ising2D.eigenSubspace"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(n,\mathbb{C})`),
        "、",
        math(String.raw`\lambda \in \mathbb{C}`),
        " とし、",
      ]),
      displayMath(String.raw`E_\lambda(A) := \left\{x \in \mathbb{C}^n \mid Ax = \lambda x\right\}`),
      paragraph([
        "とおく（",
        math(String.raw`Ax`),
        " は ",
        ref("mat_mult"),
        " の行列とベクトルの積、",
        math(String.raw`\lambda x`),
        " は ",
        ref("def_matrix_scalar_multiple"),
        " のスカラー倍）。",
        ref("eigenvalue_equation_solution_set_is_subspace"),
        " より ",
        math(String.raw`E_\lambda(A)`),
        " は ",
        math(String.raw`\mathbb{C}^n`),
        " の部分空間（",
        ref("def_subspace"),
        "）であり、その次元 ",
        math(String.raw`\dim_{\mathbb{C}} E_\lambda(A)`),
        " は ",
        ref("def_dimension"),
        " による。",
      ]),
      displayMath(String.raw`\dim_{\mathbb{C}} E_\lambda(A) = 1`),
      paragraph([
        "が成り立つとき、",
        math(String.raw`\lambda`),
        " を ",
        math(String.raw`A`),
        " の単純固有値と呼ぶ。この論文で「単純」と言うのは、",
        math(String.raw`\lambda`),
        " に属する固有ベクトル（",
        ref("def_eigenvector"),
        "）に零ベクトルを足した集合 ",
        math(String.raw`E_\lambda(A)`),
        " の次元が ",
        math(String.raw`1`),
        " であることだけである。特性多項式の根としての重複度は、この論文では定義せず使わない。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-21: max_eigenvalue_of_V_plus_simple の題と (3)、eigenvector_of_max_eigenvalue の章の道筋が「単純固有値」「単純」を定義せずに使っていたので足した。中身は max_eigenvalue_of_V_plus_simple (3) が示していること（固有空間が im Q̌_{(1,…,1)} に一致し、その次元が 1）に合わせ、固有空間の次元で定めた。",
        "2026-11-21: 部分空間と次元を定義せずに使っていたので、E_λ(A) が部分空間であること（eigenvalue_equation_solution_set_is_subspace）と次元の定義（def_dimension）を引いた。定義の中身は変えていない。",
      ],
    },
  },
  {
    id: "finite_matrix_definition_determinant_two_by_two",
    kind: "definition",
    title: { tex: String.raw`2 \times 2 \text{ 行列の行列式}` },
    labels: ["def_det_two_by_two"],
    lean: ["Ising2D.det_two_by_two_def"],
    statement: [
      paragraph([
        math(String.raw`B \in \mathrm{Mat}(2,\mathbb{C})`),
        " について、その行列式 ",
        math(String.raw`\det B \in \mathbb{C}`),
        " を",
      ]),
      displayMath(String.raw`\det B := B_{11}B_{22} - B_{12}B_{21}`),
      paragraph([
        "で定める。この論文で行列式を使うのは ",
        math(String.raw`2 \times 2`),
        " 行列に対してだけである。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: eigenvector_of_A_theta_tilde と diagonalization_check_P_D が「2×2 行列の行列式の定義」を本文に置かずに引いていたので足した。一般の n×n の行列式（Leibniz の定義）は使わない。",
      ],
    },
  },
  {
    id: "finite_matrix_claim_nonzero_kernel_iff_determinant_zero_two_by_two",
    kind: "claim",
    title: { tex: String.raw`2 \times 2 \text{ 行列が } 0 \text{ でないベクトルを } 0 \text{ へ送ることと行列式が } 0 \text{ であることの同値}` },
    labels: ["nonzero_kernel_iff_det_zero_two_by_two"],
    lean: ["Ising2D.exists_ne_zero_mulVec_eq_zero_iff_det_fin_two"],
    statement: [
      paragraph([
        math(String.raw`B \in \mathrm{Mat}(2,\mathbb{C})`),
        " について、",
      ]),
      displayMath(String.raw`\left(\exists\, v \in \mathbb{C}^2,\quad v \neq 0 \ \text{かつ}\ Bv = 0\right)
\iff \det B = 0`),
      paragraph([
        "が成り立つ。",
        math(String.raw`Bv`),
        " は ",
        ref("mat_mult"),
        "、",
        math(String.raw`\det B`),
        " は ",
        ref("def_det_two_by_two"),
        " による。",
      ]),
    ],
    proof: [
      paragraph([
        "（⇒）",
        math(String.raw`v = (v_1, v_2)^{\mathsf T} \in \mathbb{C}^2`),
        " が ",
        math(String.raw`v \neq 0`),
        " かつ ",
        math(String.raw`Bv = 0`),
        " を満たすとする。",
        ref("mat_mult"),
        " より ",
        math(String.raw`(Bv)_1 = B_{11}v_1 + B_{12}v_2`),
        "、",
        math(String.raw`(Bv)_2 = B_{21}v_1 + B_{22}v_2`),
        " である。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\det B \cdot v_1
&= \left(B_{11}B_{22} - B_{12}B_{21}\right)v_1
   &&\bigl(\because \blkref{def_det_two_by_two}\bigr) \\
&= B_{11}B_{22}v_1 - B_{12}B_{21}v_1
   &&\bigl(\because \text{分配律}\bigr) \\
&= B_{22}B_{11}v_1 - B_{12}B_{21}v_1
   &&\bigl(\because \mathbb{C}\text{ の乗法の可換律}\bigr) \\
&= B_{22}B_{11}v_1 - B_{12}B_{21}v_1 + \left(B_{22}B_{12}v_2 - B_{22}B_{12}v_2\right)
   &&\bigl(\because x - x = 0\ (x := B_{22}B_{12}v_2)\bigr) \\
&= B_{22}B_{11}v_1 - B_{12}B_{21}v_1 + \left(B_{22}B_{12}v_2 - B_{12}B_{22}v_2\right)
   &&\bigl(\because \mathbb{C}\text{ の乗法の可換律}\bigr) \\
&= B_{22}B_{11}v_1 + B_{22}B_{12}v_2 - B_{12}B_{21}v_1 - B_{12}B_{22}v_2
   &&\bigl(\because \mathbb{C}\text{ の加法の交換律と結合律}\bigr) \\
&= B_{22}\left(B_{11}v_1 + B_{12}v_2\right) - B_{12}\left(B_{21}v_1 + B_{22}v_2\right)
   &&\bigl(\because \text{分配律}\bigr) \\
&= B_{22}(Bv)_1 - B_{12}(Bv)_2
   &&\bigl(\because \blkref{mat_mult}\bigr) \\
&= B_{22}\cdot 0 - B_{12}\cdot 0
   &&\bigl(\because Bv = 0\bigr) \\
&= 0
   &&\bigl(\because \mathbb{C}\text{ の四則}\bigr)
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
\det B \cdot v_2
&= \left(B_{11}B_{22} - B_{12}B_{21}\right)v_2
   &&\bigl(\because \blkref{def_det_two_by_two}\bigr) \\
&= B_{11}B_{22}v_2 - B_{12}B_{21}v_2
   &&\bigl(\because \text{分配律}\bigr) \\
&= B_{11}B_{22}v_2 - B_{21}B_{12}v_2
   &&\bigl(\because \mathbb{C}\text{ の乗法の可換律}\bigr) \\
&= B_{11}B_{22}v_2 - B_{21}B_{12}v_2 + \left(B_{11}B_{21}v_1 - B_{11}B_{21}v_1\right)
   &&\bigl(\because x - x = 0\ (x := B_{11}B_{21}v_1)\bigr) \\
&= B_{11}B_{22}v_2 - B_{21}B_{12}v_2 + \left(B_{11}B_{21}v_1 - B_{21}B_{11}v_1\right)
   &&\bigl(\because \mathbb{C}\text{ の乗法の可換律}\bigr) \\
&= B_{11}B_{21}v_1 + B_{11}B_{22}v_2 - B_{21}B_{11}v_1 - B_{21}B_{12}v_2
   &&\bigl(\because \mathbb{C}\text{ の加法の交換律と結合律}\bigr) \\
&= B_{11}\left(B_{21}v_1 + B_{22}v_2\right) - B_{21}\left(B_{11}v_1 + B_{12}v_2\right)
   &&\bigl(\because \text{分配律}\bigr) \\
&= B_{11}(Bv)_2 - B_{21}(Bv)_1
   &&\bigl(\because \blkref{mat_mult}\bigr) \\
&= B_{11}\cdot 0 - B_{21}\cdot 0
   &&\bigl(\because Bv = 0\bigr) \\
&= 0
   &&\bigl(\because \mathbb{C}\text{ の四則}\bigr)
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`v \neq 0`),
        " なので、",
        math(String.raw`v_i \neq 0`),
        " となる ",
        math(String.raw`i \in \{1, 2\}`),
        " がある。上の 2 本の鎖のうちその ",
        math(String.raw`i`),
        " の鎖から ",
        math(String.raw`\det B \cdot v_i = 0`),
        " である。",
        math(String.raw`\mathbb{C}`),
        " は体（",
        ref("complex_numbers_form_a_field"),
        "）ゆえ零因子を持たないので、",
        math(String.raw`\det B = 0`),
        " または ",
        math(String.raw`v_i = 0`),
        " であり、後者は ",
        math(String.raw`v_i \neq 0`),
        " に反する。よって ",
        math(String.raw`\det B = 0`),
        " である。",
      ]),
      paragraph([
        "（⇐）",
        math(String.raw`\det B = 0`),
        " とする。",
        math(String.raw`B`),
        " の 1 行目 ",
        math(String.raw`(B_{11}, B_{12})`),
        " と 2 行目 ",
        math(String.raw`(B_{21}, B_{22})`),
        " が零であるかどうかで、次の 3 つの場合に分ける。3 つの場合は互いに重ならず、すべての ",
        math(String.raw`B`),
        " を尽くす。",
      ]),
      paragraph([
        "1 行目が零でない場合（",
        math(String.raw`(B_{11}, B_{12}) \neq (0, 0)`),
        "）。",
        math(String.raw`v := (B_{12},\ -B_{11})^{\mathsf T}`),
        " と置く。",
        math(String.raw`B_{12} \neq 0`),
        " または ",
        math(String.raw`-B_{11} \neq 0`),
        " なので ",
        math(String.raw`v \neq 0`),
        " である。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(Bv)_1
&= B_{11}B_{12} + B_{12}\left(-B_{11}\right)
   &&\bigl(\because \blkref{mat_mult}\bigr) \\
&= B_{11}B_{12} - B_{12}B_{11}
   &&\bigl(\because \mathbb{C}\text{ の四則}\bigr) \\
&= B_{11}B_{12} - B_{11}B_{12}
   &&\bigl(\because \mathbb{C}\text{ の乗法の可換律}\bigr) \\
&= 0
   &&\bigl(\because x - x = 0\bigr)
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
(Bv)_2
&= B_{21}B_{12} + B_{22}\left(-B_{11}\right)
   &&\bigl(\because \blkref{mat_mult}\bigr) \\
&= B_{21}B_{12} - B_{22}B_{11}
   &&\bigl(\because \mathbb{C}\text{ の四則}\bigr) \\
&= B_{12}B_{21} - B_{11}B_{22}
   &&\bigl(\because \mathbb{C}\text{ の乗法の可換律}\bigr) \\
&= -\left(B_{11}B_{22} - B_{12}B_{21}\right)
   &&\bigl(\because \mathbb{C}\text{ の四則}\bigr) \\
&= -\det B
   &&\bigl(\because \blkref{def_det_two_by_two}\bigr) \\
&= -0
   &&\bigl(\because \det B = 0\bigr) \\
&= 0
   &&\bigl(\because \mathbb{C}\text{ の四則}\bigr)
\end{aligned}`,
      ),
      paragraph([
        "1 行目が零で 2 行目が零でない場合（",
        math(String.raw`B_{11} = B_{12} = 0`),
        " かつ ",
        math(String.raw`(B_{21}, B_{22}) \neq (0, 0)`),
        "）。",
        math(String.raw`v := (B_{22},\ -B_{21})^{\mathsf T}`),
        " と置く。",
        math(String.raw`B_{22} \neq 0`),
        " または ",
        math(String.raw`-B_{21} \neq 0`),
        " なので ",
        math(String.raw`v \neq 0`),
        " である。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(Bv)_1
&= B_{11}B_{22} + B_{12}\left(-B_{21}\right)
   &&\bigl(\because \blkref{mat_mult}\bigr) \\
&= 0\cdot B_{22} + 0\cdot\left(-B_{21}\right)
   &&\bigl(\because B_{11} = B_{12} = 0\bigr) \\
&= 0
   &&\bigl(\because \mathbb{C}\text{ の四則}\bigr)
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
(Bv)_2
&= B_{21}B_{22} + B_{22}\left(-B_{21}\right)
   &&\bigl(\because \blkref{mat_mult}\bigr) \\
&= B_{21}B_{22} - B_{22}B_{21}
   &&\bigl(\because \mathbb{C}\text{ の四則}\bigr) \\
&= B_{21}B_{22} - B_{21}B_{22}
   &&\bigl(\because \mathbb{C}\text{ の乗法の可換律}\bigr) \\
&= 0
   &&\bigl(\because x - x = 0\bigr)
\end{aligned}`,
      ),
      paragraph([
        "1 行目も 2 行目も零の場合（",
        math(String.raw`B_{11} = B_{12} = B_{21} = B_{22} = 0`),
        "）。",
        math(String.raw`v := (1,\ 0)^{\mathsf T}`),
        " と置く。",
        math(String.raw`1 \neq 0`),
        " なので ",
        math(String.raw`v \neq 0`),
        " である。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(Bv)_1
&= B_{11}\cdot 1 + B_{12}\cdot 0
   &&\bigl(\because \blkref{mat_mult}\bigr) \\
&= 0\cdot 1 + 0\cdot 0
   &&\bigl(\because B_{11} = B_{12} = 0\bigr) \\
&= 0
   &&\bigl(\because \mathbb{C}\text{ の四則}\bigr)
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
(Bv)_2
&= B_{21}\cdot 1 + B_{22}\cdot 0
   &&\bigl(\because \blkref{mat_mult}\bigr) \\
&= 0\cdot 1 + 0\cdot 0
   &&\bigl(\because B_{21} = B_{22} = 0\bigr) \\
&= 0
   &&\bigl(\because \mathbb{C}\text{ の四則}\bigr)
\end{aligned}`,
      ),
      paragraph([
        "どの場合も ",
        math(String.raw`v \neq 0`),
        " かつ ",
        math(String.raw`Bv = 0`),
        " となる ",
        math(String.raw`v \in \mathbb{C}^2`),
        " がある。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-01: eigenvector_of_A_theta_tilde の Step 1 が「λ が固有値であることは det(A(θ) − λI) = 0 と同値」を証明なしに使っていたので、その中身として足した。一般の n×n の行列式の理論（余因子展開・乗法性）は使わず、2×2 の成分計算だけで示す。",
        "数値検証: sagemath/check/nonzero_kernel_iff_det_zero_two_by_two/。",
      ],
    },
  },
  {
    id: "finite_matrix_definition_adjugate_two_by_two",
    kind: "definition",
    title: { tex: String.raw`2 \times 2 \text{ 行列の余因子行列}` },
    labels: ["def_adjugate_two_by_two"],
    lean: ["Ising2D.adjTwo"],
    statement: [
      paragraph([
        math(String.raw`B \in \mathrm{Mat}(2,\mathbb{C})`),
        " について、その余因子行列 ",
        math(String.raw`\operatorname{adj} B \in \mathrm{Mat}(2,\mathbb{C})`),
        " を",
      ]),
      displayMath(String.raw`\operatorname{adj} B := \begin{pmatrix} B_{22} & -B_{12} \\ -B_{21} & B_{11} \end{pmatrix}`),
      paragraph([
        "で定める。成分の ",
        math(String.raw`-B_{12}`),
        "・",
        math(String.raw`-B_{21}`),
        " は ",
        ref("multiply_by_minus_one"),
        " による。この論文で余因子行列を使うのは ",
        math(String.raw`2 \times 2`),
        " 行列に対してだけである。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-11（Lean の通しの証明）: diagonalization_check_P_D の Step 4 が「det P̌_μ ≠ 0 より P̌_μ は可逆」を根拠なしに使っていたので、逆元を具体的に書くために足した。一般の n×n の余因子行列は使わない。",
      ],
    },
  },
  {
    id: "finite_matrix_claim_matrix_times_adjugate_two_by_two",
    kind: "claim",
    title: { tex: String.raw`2 \times 2 \text{ 行列に右から余因子行列を掛けると行列式倍の単位行列になる}` },
    labels: ["matrix_times_adjugate_two_by_two"],
    lean: ["Ising2D.mul_adjTwo"],
    statement: [
      paragraph([
        math(String.raw`B \in \mathrm{Mat}(2,\mathbb{C})`),
        " について、",
      ]),
      displayMath(String.raw`B\,(\operatorname{adj} B) = (\det B)\,I_{\mathrm{Mat}(2,\mathbb{C})}`),
      paragraph([
        "が成り立つ。",
        math(String.raw`\operatorname{adj} B`),
        " は ",
        ref("def_adjugate_two_by_two"),
        "、",
        math(String.raw`\det B`),
        " は ",
        ref("def_det_two_by_two"),
        "、積は ",
        ref("mat_mult"),
        "、単位行列は ",
        ref("def_identity_matrix"),
        "、スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        " による。",
      ]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(2,\mathbb{C})`),
        " の元なので、4 つの成分が一致することを示せばよい。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl(B\,(\operatorname{adj} B)\bigr)_{11}
&= B_{11}(\operatorname{adj} B)_{11} + B_{12}(\operatorname{adj} B)_{21}
   &&(\because\ \blkref{mat_mult})\\
&= B_{11}B_{22} + B_{12}(-B_{21})
   &&(\because\ \blkref{def_adjugate_two_by_two})\\
&= B_{11}B_{22} + \bigl(-(B_{12}B_{21})\bigr)
   &&(\because\ \blkref{complex_times_negation_is_negation_of_product_in_cc}\ (z \to B_{12},\ w \to B_{21}))\\
&= B_{11}B_{22} - B_{12}B_{21}
   &&(\because\ \blkref{def_complex_difference}\ \text{を右辺から左辺へ})\\
&= \det B
   &&(\because\ \blkref{def_det_two_by_two}\ \text{を右辺から左辺へ})\\
&= (\det B)\,1_{\mathbb{C}}
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の単位元を右辺から左辺へ})\\
&= (\det B)\,\delta_{11}
   &&(\because\ \blkref{def_kronecker_delta}\ \text{を右辺から左辺へ})\\
&= (\det B)\,\bigl(I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{11}
   &&(\because\ \blkref{def_identity_matrix}\ \text{を右辺から左辺へ})\\
&= \bigl((\det B)\,I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{11}
   &&(\because\ \blkref{def_matrix_scalar_multiple}\ \text{を右辺から左辺へ})
\end{aligned}`),
      displayMath(String.raw`\begin{aligned}
\bigl(B\,(\operatorname{adj} B)\bigr)_{12}
&= B_{11}(\operatorname{adj} B)_{12} + B_{12}(\operatorname{adj} B)_{22}
   &&(\because\ \blkref{mat_mult})\\
&= B_{11}(-B_{12}) + B_{12}B_{11}
   &&(\because\ \blkref{def_adjugate_two_by_two})\\
&= \bigl(-(B_{11}B_{12})\bigr) + B_{12}B_{11}
   &&(\because\ \blkref{complex_times_negation_is_negation_of_product_in_cc}\ (z \to B_{11},\ w \to B_{12}))\\
&= \bigl(-(B_{11}B_{12})\bigr) + B_{11}B_{12}
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の可換律})\\
&= 0_{\mathbb{C}}
   &&(\because\ \blkref{negation_plus_self_is_zero_in_cc}\ (x \to B_{11}B_{12}))\\
&= (\det B)\,0_{\mathbb{C}}
   &&(\because\ \blkref{complex_times_zero_is_zero}\ \text{を右辺から左辺へ})\\
&= (\det B)\,\delta_{12}
   &&(\because\ \blkref{def_kronecker_delta}\ \text{を右辺から左辺へ})\\
&= (\det B)\,\bigl(I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{12}
   &&(\because\ \blkref{def_identity_matrix}\ \text{を右辺から左辺へ})\\
&= \bigl((\det B)\,I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{12}
   &&(\because\ \blkref{def_matrix_scalar_multiple}\ \text{を右辺から左辺へ})
\end{aligned}`),
      displayMath(String.raw`\begin{aligned}
\bigl(B\,(\operatorname{adj} B)\bigr)_{21}
&= B_{21}(\operatorname{adj} B)_{11} + B_{22}(\operatorname{adj} B)_{21}
   &&(\because\ \blkref{mat_mult})\\
&= B_{21}B_{22} + B_{22}(-B_{21})
   &&(\because\ \blkref{def_adjugate_two_by_two})\\
&= B_{21}B_{22} + \bigl(-(B_{22}B_{21})\bigr)
   &&(\because\ \blkref{complex_times_negation_is_negation_of_product_in_cc}\ (z \to B_{22},\ w \to B_{21}))\\
&= B_{21}B_{22} + \bigl(-(B_{21}B_{22})\bigr)
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の可換律})\\
&= \bigl(-(B_{21}B_{22})\bigr) + B_{21}B_{22}
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の加法の可換律})\\
&= 0_{\mathbb{C}}
   &&(\because\ \blkref{negation_plus_self_is_zero_in_cc}\ (x \to B_{21}B_{22}))\\
&= (\det B)\,0_{\mathbb{C}}
   &&(\because\ \blkref{complex_times_zero_is_zero}\ \text{を右辺から左辺へ})\\
&= (\det B)\,\delta_{21}
   &&(\because\ \blkref{def_kronecker_delta}\ \text{を右辺から左辺へ})\\
&= (\det B)\,\bigl(I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{21}
   &&(\because\ \blkref{def_identity_matrix}\ \text{を右辺から左辺へ})\\
&= \bigl((\det B)\,I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{21}
   &&(\because\ \blkref{def_matrix_scalar_multiple}\ \text{を右辺から左辺へ})
\end{aligned}`),
      displayMath(String.raw`\begin{aligned}
\bigl(B\,(\operatorname{adj} B)\bigr)_{22}
&= B_{21}(\operatorname{adj} B)_{12} + B_{22}(\operatorname{adj} B)_{22}
   &&(\because\ \blkref{mat_mult})\\
&= B_{21}(-B_{12}) + B_{22}B_{11}
   &&(\because\ \blkref{def_adjugate_two_by_two})\\
&= \bigl(-(B_{21}B_{12})\bigr) + B_{22}B_{11}
   &&(\because\ \blkref{complex_times_negation_is_negation_of_product_in_cc}\ (z \to B_{21},\ w \to B_{12}))\\
&= B_{22}B_{11} + \bigl(-(B_{21}B_{12})\bigr)
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の加法の可換律})\\
&= B_{11}B_{22} + \bigl(-(B_{12}B_{21})\bigr)
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の可換律を 2 か所へ})\\
&= B_{11}B_{22} - B_{12}B_{21}
   &&(\because\ \blkref{def_complex_difference}\ \text{を右辺から左辺へ})\\
&= \det B
   &&(\because\ \blkref{def_det_two_by_two}\ \text{を右辺から左辺へ})\\
&= (\det B)\,1_{\mathbb{C}}
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の単位元を右辺から左辺へ})\\
&= (\det B)\,\delta_{22}
   &&(\because\ \blkref{def_kronecker_delta}\ \text{を右辺から左辺へ})\\
&= (\det B)\,\bigl(I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{22}
   &&(\because\ \blkref{def_identity_matrix}\ \text{を右辺から左辺へ})\\
&= \bigl((\det B)\,I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{22}
   &&(\because\ \blkref{def_matrix_scalar_multiple}\ \text{を右辺から左辺へ})
\end{aligned}`),
      paragraph(["よって 4 つの成分がすべて一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-11（Lean の通しの証明）: two_sided_inverse_of_two_by_two_with_nonzero_det の右逆元の側の準備として足した。数値検証: sagemath/check/matrix_times_adjugate_two_by_two/。",
        "2026-11-11（Lean の通しの証明）: 準備 (a)・(c) を主張 complex_times_negation_is_negation_of_product_in_cc・negation_plus_self_is_zero_in_cc（000_calculation_formulae_30_44.ts）へ移し、成分の鎖から引くようにした。値と主張は不変。",
      ],
    },
  },
  {
    id: "finite_matrix_claim_adjugate_times_matrix_two_by_two",
    kind: "claim",
    title: { tex: String.raw`2 \times 2 \text{ 行列に左から余因子行列を掛けると行列式倍の単位行列になる}` },
    labels: ["adjugate_times_matrix_two_by_two"],
    lean: ["Ising2D.adjTwo_mul"],
    statement: [
      paragraph([
        math(String.raw`B \in \mathrm{Mat}(2,\mathbb{C})`),
        " について、",
      ]),
      displayMath(String.raw`(\operatorname{adj} B)\,B = (\det B)\,I_{\mathrm{Mat}(2,\mathbb{C})}`),
      paragraph([
        "が成り立つ。",
        math(String.raw`\operatorname{adj} B`),
        " は ",
        ref("def_adjugate_two_by_two"),
        "、",
        math(String.raw`\det B`),
        " は ",
        ref("def_det_two_by_two"),
        "、積は ",
        ref("mat_mult"),
        "、単位行列は ",
        ref("def_identity_matrix"),
        "、スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        " による。",
      ]),
    ],
    proof: [
      paragraph([
        "両辺はともに ",
        math(String.raw`\mathrm{Mat}(2,\mathbb{C})`),
        " の元なので、4 つの成分が一致することを示せばよい。",
      ]),
      displayMath(String.raw`\begin{aligned}
\bigl((\operatorname{adj} B)\,B\bigr)_{11}
&= (\operatorname{adj} B)_{11}B_{11} + (\operatorname{adj} B)_{12}B_{21}
   &&(\because\ \blkref{mat_mult})\\
&= B_{22}B_{11} + (-B_{12})\,B_{21}
   &&(\because\ \blkref{def_adjugate_two_by_two})\\
&= B_{22}B_{11} + \bigl(-(B_{12}B_{21})\bigr)
   &&(\because\ \blkref{negation_times_complex_is_negation_of_product_in_cc}\ (z \to B_{12},\ w \to B_{21}))\\
&= B_{11}B_{22} + \bigl(-(B_{12}B_{21})\bigr)
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の可換律})\\
&= B_{11}B_{22} - B_{12}B_{21}
   &&(\because\ \blkref{def_complex_difference}\ \text{を右辺から左辺へ})\\
&= \det B
   &&(\because\ \blkref{def_det_two_by_two}\ \text{を右辺から左辺へ})\\
&= (\det B)\,1_{\mathbb{C}}
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の単位元を右辺から左辺へ})\\
&= (\det B)\,\delta_{11}
   &&(\because\ \blkref{def_kronecker_delta}\ \text{を右辺から左辺へ})\\
&= (\det B)\,\bigl(I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{11}
   &&(\because\ \blkref{def_identity_matrix}\ \text{を右辺から左辺へ})\\
&= \bigl((\det B)\,I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{11}
   &&(\because\ \blkref{def_matrix_scalar_multiple}\ \text{を右辺から左辺へ})
\end{aligned}`),
      displayMath(String.raw`\begin{aligned}
\bigl((\operatorname{adj} B)\,B\bigr)_{12}
&= (\operatorname{adj} B)_{11}B_{12} + (\operatorname{adj} B)_{12}B_{22}
   &&(\because\ \blkref{mat_mult})\\
&= B_{22}B_{12} + (-B_{12})\,B_{22}
   &&(\because\ \blkref{def_adjugate_two_by_two})\\
&= B_{22}B_{12} + \bigl(-(B_{12}B_{22})\bigr)
   &&(\because\ \blkref{negation_times_complex_is_negation_of_product_in_cc}\ (z \to B_{12},\ w \to B_{22}))\\
&= B_{22}B_{12} + \bigl(-(B_{22}B_{12})\bigr)
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の可換律})\\
&= \bigl(-(B_{22}B_{12})\bigr) + B_{22}B_{12}
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の加法の可換律})\\
&= 0_{\mathbb{C}}
   &&(\because\ \blkref{negation_plus_self_is_zero_in_cc}\ (x \to B_{22}B_{12}))\\
&= (\det B)\,0_{\mathbb{C}}
   &&(\because\ \blkref{complex_times_zero_is_zero}\ \text{を右辺から左辺へ})\\
&= (\det B)\,\delta_{12}
   &&(\because\ \blkref{def_kronecker_delta}\ \text{を右辺から左辺へ})\\
&= (\det B)\,\bigl(I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{12}
   &&(\because\ \blkref{def_identity_matrix}\ \text{を右辺から左辺へ})\\
&= \bigl((\det B)\,I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{12}
   &&(\because\ \blkref{def_matrix_scalar_multiple}\ \text{を右辺から左辺へ})
\end{aligned}`),
      displayMath(String.raw`\begin{aligned}
\bigl((\operatorname{adj} B)\,B\bigr)_{21}
&= (\operatorname{adj} B)_{21}B_{11} + (\operatorname{adj} B)_{22}B_{21}
   &&(\because\ \blkref{mat_mult})\\
&= (-B_{21})\,B_{11} + B_{11}B_{21}
   &&(\because\ \blkref{def_adjugate_two_by_two})\\
&= \bigl(-(B_{21}B_{11})\bigr) + B_{11}B_{21}
   &&(\because\ \blkref{negation_times_complex_is_negation_of_product_in_cc}\ (z \to B_{21},\ w \to B_{11}))\\
&= \bigl(-(B_{21}B_{11})\bigr) + B_{21}B_{11}
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の可換律})\\
&= 0_{\mathbb{C}}
   &&(\because\ \blkref{negation_plus_self_is_zero_in_cc}\ (x \to B_{21}B_{11}))\\
&= (\det B)\,0_{\mathbb{C}}
   &&(\because\ \blkref{complex_times_zero_is_zero}\ \text{を右辺から左辺へ})\\
&= (\det B)\,\delta_{21}
   &&(\because\ \blkref{def_kronecker_delta}\ \text{を右辺から左辺へ})\\
&= (\det B)\,\bigl(I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{21}
   &&(\because\ \blkref{def_identity_matrix}\ \text{を右辺から左辺へ})\\
&= \bigl((\det B)\,I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{21}
   &&(\because\ \blkref{def_matrix_scalar_multiple}\ \text{を右辺から左辺へ})
\end{aligned}`),
      displayMath(String.raw`\begin{aligned}
\bigl((\operatorname{adj} B)\,B\bigr)_{22}
&= (\operatorname{adj} B)_{21}B_{12} + (\operatorname{adj} B)_{22}B_{22}
   &&(\because\ \blkref{mat_mult})\\
&= (-B_{21})\,B_{12} + B_{11}B_{22}
   &&(\because\ \blkref{def_adjugate_two_by_two})\\
&= \bigl(-(B_{21}B_{12})\bigr) + B_{11}B_{22}
   &&(\because\ \blkref{negation_times_complex_is_negation_of_product_in_cc}\ (z \to B_{21},\ w \to B_{12}))\\
&= B_{11}B_{22} + \bigl(-(B_{21}B_{12})\bigr)
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の加法の可換律})\\
&= B_{11}B_{22} + \bigl(-(B_{12}B_{21})\bigr)
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の可換律})\\
&= B_{11}B_{22} - B_{12}B_{21}
   &&(\because\ \blkref{def_complex_difference}\ \text{を右辺から左辺へ})\\
&= \det B
   &&(\because\ \blkref{def_det_two_by_two}\ \text{を右辺から左辺へ})\\
&= (\det B)\,1_{\mathbb{C}}
   &&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の単位元を右辺から左辺へ})\\
&= (\det B)\,\delta_{22}
   &&(\because\ \blkref{def_kronecker_delta}\ \text{を右辺から左辺へ})\\
&= (\det B)\,\bigl(I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{22}
   &&(\because\ \blkref{def_identity_matrix}\ \text{を右辺から左辺へ})\\
&= \bigl((\det B)\,I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)_{22}
   &&(\because\ \blkref{def_matrix_scalar_multiple}\ \text{を右辺から左辺へ})
\end{aligned}`),
      paragraph(["よって 4 つの成分がすべて一致し、主張を得る。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-11（Lean の通しの証明）: two_sided_inverse_of_two_by_two_with_nonzero_det の左逆元の側の準備として足した。数値検証: sagemath/check/adjugate_times_matrix_two_by_two/。",
        "2026-11-11（Lean の通しの証明）: 準備 (b) と、matrix_times_adjugate_two_by_two の準備 (c) を引いていた行を、主張 negation_times_complex_is_negation_of_product_in_cc・negation_plus_self_is_zero_in_cc（000_calculation_formulae_30_44.ts）の参照にした。値と主張は不変。",
      ],
    },
  },
  {
    id: "finite_matrix_claim_two_sided_inverse_of_two_by_two_with_nonzero_det",
    kind: "claim",
    title: { tex: String.raw`\text{行列式が } 0 \text{ でない } 2 \times 2 \text{ 行列の両側逆元}` },
    labels: ["two_sided_inverse_of_two_by_two_with_nonzero_det"],
    lean: ["Ising2D.two_sided_inverse_of_two_by_two", "Ising2D.mul_detInv_smul_adjTwo", "Ising2D.detInv_smul_adjTwo_mul"],
    statement: [
      paragraph([
        math(String.raw`B \in \mathrm{Mat}(2,\mathbb{C})`),
        " が ",
        math(String.raw`\det B \neq 0_{\mathbb{C}}`),
        "（",
        ref("def_det_two_by_two"),
        "）を満たすとする。すなわち ",
        math(String.raw`\det B \in \mathbb{C}^{\times}`),
        "（",
        ref("multiplicative_group_of_cc"),
        "）であり、その逆元を ",
        math(String.raw`(\det B)^{-1} \in \mathbb{C}^{\times}`),
        " と書く。",
      ]),
      displayMath(String.raw`h := (\det B)^{-1}\,(\operatorname{adj} B) \in \mathrm{Mat}(2,\mathbb{C})`),
      paragraph([
        "（",
        math(String.raw`\operatorname{adj} B`),
        " は ",
        ref("def_adjugate_two_by_two"),
        "、スカラー倍は ",
        ref("def_matrix_scalar_multiple"),
        "）と置くと、",
      ]),
      displayMath(String.raw`B\,h = I_{\mathrm{Mat}(2,\mathbb{C})} \quad\text{かつ}\quad h\,B = I_{\mathrm{Mat}(2,\mathbb{C})}`),
      paragraph([
        "が成り立つ。すなわち ",
        math(String.raw`h`),
        " は ",
        math(String.raw`B`),
        " の両側逆元である。積は ",
        ref("mat_mult"),
        "、単位行列は ",
        ref("def_identity_matrix"),
        " による。",
      ]),
    ],
    proof: [
      displayMath(String.raw`\begin{aligned}
B\,h
&= B\bigl((\det B)^{-1}\,(\operatorname{adj} B)\bigr)
   &&(\because\ h\ \text{の定義})\\
&= (\det B)^{-1}\bigl(B\,(\operatorname{adj} B)\bigr)
   &&\bigl(\because\ \blkref{scalar_multiple_factors_out_of_right_factor}\ (m, n, p \to 2,\ a \to (\det B)^{-1},\ \text{補題の}\ (A, B) \to (B,\ \operatorname{adj} B))\bigr)\\
&= (\det B)^{-1}\bigl((\det B)\,I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)
   &&(\because\ \blkref{matrix_times_adjugate_two_by_two})\\
&= \bigl((\det B)^{-1}\det B\bigr)\,I_{\mathrm{Mat}(2,\mathbb{C})}
   &&\bigl(\because\ \blkref{scalar_multiple_is_associative}\ (m, n \to 2,\ a \to (\det B)^{-1},\ b \to \det B,\ A \to I_{\mathrm{Mat}(2,\mathbb{C})})\bigr)\\
&= 1_{\mathbb{C}}\,I_{\mathrm{Mat}(2,\mathbb{C})}
   &&(\because\ \blkref{multiplicative_group_of_cc}\ \text{の逆元}\ (\det B \in \mathbb{C}^{\times}))\\
&= I_{\mathrm{Mat}(2,\mathbb{C})}
   &&\bigl(\because\ \blkref{scalar_multiple_by_one}\ (m, n \to 2,\ A \to I_{\mathrm{Mat}(2,\mathbb{C})})\bigr)
\end{aligned}`),
      displayMath(String.raw`\begin{aligned}
h\,B
&= \bigl((\det B)^{-1}\,(\operatorname{adj} B)\bigr)\,B
   &&(\because\ h\ \text{の定義})\\
&= (\det B)^{-1}\bigl((\operatorname{adj} B)\,B\bigr)
   &&\bigl(\because\ \blkref{scalar_multiple_factors_out_of_left_factor}\ (m, n, p \to 2,\ a \to (\det B)^{-1},\ \text{補題の}\ (A, B) \to (\operatorname{adj} B,\ B))\bigr)\\
&= (\det B)^{-1}\bigl((\det B)\,I_{\mathrm{Mat}(2,\mathbb{C})}\bigr)
   &&(\because\ \blkref{adjugate_times_matrix_two_by_two})\\
&= \bigl((\det B)^{-1}\det B\bigr)\,I_{\mathrm{Mat}(2,\mathbb{C})}
   &&\bigl(\because\ \blkref{scalar_multiple_is_associative}\ (m, n \to 2,\ a \to (\det B)^{-1},\ b \to \det B,\ A \to I_{\mathrm{Mat}(2,\mathbb{C})})\bigr)\\
&= 1_{\mathbb{C}}\,I_{\mathrm{Mat}(2,\mathbb{C})}
   &&(\because\ \blkref{multiplicative_group_of_cc}\ \text{の逆元}\ (\det B \in \mathbb{C}^{\times}))\\
&= I_{\mathrm{Mat}(2,\mathbb{C})}
   &&\bigl(\because\ \blkref{scalar_multiple_by_one}\ (m, n \to 2,\ A \to I_{\mathrm{Mat}(2,\mathbb{C})})\bigr)
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-11（Lean の通しの証明）: diagonalization_check_P_D の Step 4 が「det P̌_μ ≠ 0 より P̌_μ は可逆」を根拠なしに使っていたので足した。def_invertible_elements_of_R（M → 1）の可逆の定義の h をこの主張で与える。一般の n×n の行列式の理論（余因子展開・乗法性）は使わず、2×2 の成分計算だけで示す。数値検証: sagemath/check/two_sided_inverse_of_two_by_two_with_nonzero_det/。",
      ],
    },
  },
]);
