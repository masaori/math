import { defineNotes, paragraph, math, displayMath, list, ref } from "../schema.ts";
import type { Label } from "../schema.ts";

// どの章のゴールの主張からも使われない主張（本文不採用）。文書本体ではない。
//
// 2026-10-31 の章立ての組み直しで、各章のゴールの主張から依存を辿ってもどの章にも入らなかった項のうち、
// 本文のどこからも使われていない 5 項である。内容はそのまま運び、退避したラベルへの参照は
// 〔ラベル〕という文字列に置き換えてある。
//
// **本文には採用しなかった。** 理由: 本文の到達点（各章のゴールの主張）の証明は、どれもこれらを引かない。
// - F^{(+)} の複素部分線型空間性を言い直した主張（def_eigenspaces_of_epsilon）: 本文は言い直す前の
//   even_eigenspace_is_complex_subspace を直接引くので、言い直しを経る必要がない。
// - ε の固有値が ±1 に限ること: 本文が要るのは ε^2 = I（epsilon_square_identity）と、Q̌_ε についての
//   ε の固有値の計算で、その計算は ε^2 = I から直接行う。
// - H_1^{(+)}, H_2 を Ž, Y̌ で書く式: V^{(+)} の指数表示は共役写像の作用の比較で導き、
//   H_1^{(+)}, H_2 そのものを Ž, Y̌ で書き直す必要がない。
// - (V^{(+)})^{-1} の正定値性と tr((V^{(+)})^{-1}) の正値性: V^{(+)} の固有値と最大固有値の決定に使わない。
//
// 2026-11-01 に、eigenvector_of_A_theta_tilde の statement のうち「固有ベクトルは v_{±,μ} の ℂ^× 倍に限る」の側と
// その証明（Step 3）を足した。理由: 後段（diagonalization_check_P_D ほか）が使うのは λ_{±,μ} の値と
// A(θ̃_μ)v_{±,μ} = λ_{±,μ}v_{±,μ} だけで、「限る」の側はどこからも使われない。加えて Step 3 は「階数」「固有空間」
// 「次元」を本文で定義しないまま使っていた（Lean でも形式化していない）。

// 2026-11-05 に、gamma_is_continuous の statement のうち「周期 2π をもつ」の側とその証明（Step 1・Step 3 の周期性の文）を足した。
// 理由: 本文で gamma_is_continuous を引く箇所（riemann_sum_to_integral の適用）は連続性だけを使い、周期性はどこからも使われない。
// 加えて、このブロックは根拠の「cos は周期 2π をもつ」を前提として宣言していなかった（本文では定義も証明もされていない）。

// 2026-11-13 に、tensor_basis の (3) のうち一般の基底 {u_1,u_2} についての前半と、その証明の Step 3・Step 5 を足した。
// 理由: 本文で tensor_basis (3) を引く箇所は標準基底の族 (f_I) が基底であることだけを使い、一般の基底の側はどこからも使われない。
// 加えて Step 3 (a)「張る有限族の元数は次元以上」は本文で証明していない一般論だった。

// 2026-11-13 に、tensor_basis の (2)（Mat(2,C) の任意の基底のクロネッカー積の族は Mat(2^M,C) の基底）とその証明の Step 3 を足した。
// 理由: Z_Y_generate_algebra は kronecker_family_of_spanning_family_spans を、Z_Y_linearly_independent は
// kronecker_family_of_independent_family_is_independent を直接引くようになり、(2) を引く箇所が本文に無くなった。

// 2026-11-30 に、second_derivative_log_divergence の statement のうち「とくに G''(κ) → +∞（κ → 0）であり、対数発散である」の側と
// その証明（末尾の G''(κ) ≥ (1/2π)log(1/|κ|) − 6/5 → +∞）を足した。理由: 本文で second_derivative_log_divergence を引く箇所
// （specific_heat_log_divergence の Step 4・Step 5）は絶対値の評価 |G''(κ) − (1/2π)log(1/|κ|)| ≤ 6/5 だけを使い、発散の側はどこからも使われない。
// 補足: その導出は「log(1/|κ|) → +∞」と、+∞ へ発散する関数で下から抑えられる関数の発散を、本文で定義も証明もせずに使っていた
// （同じ使い方をしていた specific_heat_log_divergence の Step 8 も、2026-12-01 に同じ理由でこのノートへ退避した）。

// 2026-12-01 に、specific_heat_log_divergence の statement のうち「とくに両側の評価が成り立ち、臨界点 K → K_c で f'' → +∞ が
// 係数 8/π の対数発散として起こる（lim f''(K)/log(1/|K−K_c|) = 8/π）」の側と、その証明（Step 8）を足した。理由: 本文で
// specific_heat_log_divergence を引く箇所（critical_point_sinh_K_c_and_second_derivative_log_divergence (2)）は二つ目の不等式
// |f''(K) − (8/π)log(1/|K−K_c|)| ≤ 49 と 2 回微分可能であることだけを使い、両側の評価と極限はどこからも使われない。
// 補足: Step 8 は「log(1/|K−K_c|) → +∞」と、0 へ収束する関数で上から抑えた非負の関数の収束を、本文で定義も証明もせずに使っていた。

const NOT_ADOPTED = paragraph<Label>([
  "【本文不採用。理由: 本文のどの章のゴールの主張の証明もこの主張を引かず、本文のどこからも使われないため。】",
]);

export default defineNotes([
  {
    id: "note_transfer_matrix_004_definition_eigenspaces_of_epsilon_unused_by_chapter_goals",
    targets: ["def_even_eigenvectors_of_epsilon"],
    title: { tex: String.raw`\varepsilon\text{ の固有値 }+1\text{ の固有ベクトル集合は複素部分線型空間である}` },
    origin: { path: "structured-latex/content/004_transfer_matrix.ts", ordinal: 1 },
    body: [
      NOT_ADOPTED,
      paragraph(["（もと content/004_transfer_matrix.ts の主張ブロック transfer_matrix_004_definition_eigenspaces_of_epsilon。labels: def_eigenspaces_of_epsilon。以下は本文にあったときの内容のまま。）"]),
      paragraph([
        ref("def_even_eigenvectors_of_epsilon"),
        " で定めた ",
        math(String.raw`\mathcal{F}^{(+)}`),
        " は ",
        math(String.raw`\mathbb{C}^{2^{M_{\mathrm{col}}}}`),
        " の ",
        math(String.raw`\mathbb{C}`),
        "-部分線型空間である（",
        math(String.raw`\because`),
        " ",
        ref("even_eigenspace_is_complex_subspace"),
        "）。",
      ]),
    ],
  },
  {
    id: "note_transfer_matrix_004c_claim_epsilon_action_eigenvalues_unused_by_chapter_goals",
    targets: ["epsilon_square_identity"],
    title: { tex: String.raw`\varepsilon\text{ の行列作用の固有値候補}` },
    origin: { path: "structured-latex/content/004_transfer_matrix.ts", ordinal: 1 },
    body: [
      NOT_ADOPTED,
      paragraph(["（もと content/004_transfer_matrix.ts の主張ブロック transfer_matrix_004c_claim_epsilon_action_eigenvalues。labels: epsilon_action_eigenvalues_are_signs。以下は本文にあったときの内容のまま。）"]),
      paragraph([
        math(String.raw`M_{\mathrm{col}}\in\mathbb{Z}_{\geq 1}`),
        " とし、",
        ref("def_transfer_matrix_symbols"),
        " の ",
        math(String.raw`\varepsilon\in\mathrm{Mat}(2^{M_{\mathrm{col}}},\mathbb{C})`),
        " を考える。非零ベクトル ",
        math(String.raw`f\in\mathbb{C}^{2^{M_{\mathrm{col}}}}\setminus\{0\}`),
        " と複素数 ",
        math(String.raw`\lambda\in\mathbb{C}`),
        " が ",
        math(String.raw`\varepsilon f=\lambda f`),
        " を満たすなら、",
        math(String.raw`\lambda`),
        " は ",
        math(String.raw`1`),
        " または ",
        math(String.raw`-1`),
        " に限る。",
      ]),
      paragraph(["証明."]),
      paragraph([
        ref("epsilon_square_identity"),
        "、行列と数ベクトルの積の結合律 ",
        ref("mat_mult"),
        "、および複素数の体の法則 ",
        ref("complex_numbers_form_a_field"),
        " を用いる。まず、この証明で使う行列作用の結合律を成分から確かめる。任意の ",
        math(String.raw`A,B\in\mathrm{Mat}(2^{M_{\mathrm{col}}},\mathbb{C})`),
        "、",
        math(String.raw`g\in\mathbb{C}^{2^{M_{\mathrm{col}}}}`),
        "、",
        math(String.raw`i\in\{1,\dots,2^{M_{\mathrm{col}}}\}`),
        " について、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
((AB)g)_i
&=\sum_{k=1}^{2^{M_{\mathrm{col}}}}(AB)_{ik}g_k
&&(\because\ \blkref{mat_mult}\ \text{の数ベクトルへの作用の定義})\\
&=\sum_{k=1}^{2^{M_{\mathrm{col}}}}\left(\sum_{\ell=1}^{2^{M_{\mathrm{col}}}}A_{i\ell}B_{\ell k}\right)g_k
&&(\because\ \blkref{mat_mult}\ \text{の行列積の成分の定義})\\
&=\sum_{k=1}^{2^{M_{\mathrm{col}}}}\sum_{\ell=1}^{2^{M_{\mathrm{col}}}}(A_{i\ell}B_{\ell k})g_k
&&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の分配律を有限回適用})\\
&=\sum_{k=1}^{2^{M_{\mathrm{col}}}}\sum_{\ell=1}^{2^{M_{\mathrm{col}}}}A_{i\ell}(B_{\ell k}g_k)
&&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の結合律})\\
&=\sum_{\ell=1}^{2^{M_{\mathrm{col}}}}\sum_{k=1}^{2^{M_{\mathrm{col}}}}A_{i\ell}(B_{\ell k}g_k)
&&(\because\ \text{有限二重和の順序交換})\\
&=\sum_{\ell=1}^{2^{M_{\mathrm{col}}}}A_{i\ell}\left(\sum_{k=1}^{2^{M_{\mathrm{col}}}}B_{\ell k}g_k\right)
&&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の分配律を有限回適用})\\
&=(A(Bg))_i
&&(\because\ \blkref{mat_mult}\ \text{の数ベクトルへの作用の定義}).
\end{aligned}`,
      ),
      paragraph([
        "したがって ",
        math(String.raw`(AB)g=A(Bg)`),
        " である。同様に、任意の ",
        math(String.raw`\mu\in\mathbb{C}`),
        " について、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(A(\mu g))_i
&=\sum_{k=1}^{2^{M_{\mathrm{col}}}}A_{ik}(\mu g_k)
&&(\because\ \blkref{mat_mult}\ \text{の数ベクトルへの作用の定義})\\
&=\sum_{k=1}^{2^{M_{\mathrm{col}}}}(A_{ik}\mu)g_k
&&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の結合律})\\
&=\sum_{k=1}^{2^{M_{\mathrm{col}}}}(\mu A_{ik})g_k
&&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の交換律})\\
&=\sum_{k=1}^{2^{M_{\mathrm{col}}}}\mu(A_{ik}g_k)
&&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の結合律})\\
&=\mu\sum_{k=1}^{2^{M_{\mathrm{col}}}}A_{ik}g_k
&&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の分配律を有限回適用})\\
&=(\mu(Ag))_i
&&(\because\ \blkref{mat_mult}\ \text{の数ベクトルへの作用の定義}).
\end{aligned}`,
      ),
      paragraph([
        "したがって ",
        math(String.raw`A(\mu g)=\mu(Ag)`),
        " である。また、単位行列の作用も成分から確かめると、任意の ",
        math(String.raw`i\in\{1,\dots,2^{M_{\mathrm{col}}}\}`),
        " について、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(I_{\mathrm{Mat}(2^{M_{\mathrm{col}}},\mathbb{C})}f)_i
&=\sum_{k=1}^{2^{M_{\mathrm{col}}}}(I_{\mathrm{Mat}(2^{M_{\mathrm{col}}},\mathbb{C})})_{ik}f_k
&&(\because\ \blkref{mat_mult}\ \text{の数ベクトルへの作用の定義})\\
&=f_i
&&(\because\ \text{単位行列の成分と }\blkref{complex_numbers_form_a_field}\ \text{の }0,1\text{ の法則}).
\end{aligned}`,
      ),
      paragraph([
        "したがって ",
        math(String.raw`I_{\mathrm{Mat}(2^{M_{\mathrm{col}}},\mathbb{C})}f=f`),
        " である。以上の三つの等式と仮定 ",
        math(String.raw`\varepsilon f=\lambda f`),
        " を二回適用すると、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
f
&=I_{\mathrm{Mat}(2^{M_{\mathrm{col}}},\mathbb{C})}f
&&(\because\ \text{直前に成分ごとに示した単位行列の作用})\\
&=\varepsilon^2f
&&(\because\ \blkref{epsilon_square_identity})\\
&=\varepsilon(\varepsilon f)
&&(\because\ \blkref{mat_mult},\blkref{complex_numbers_form_a_field}\ \text{から直前に成分ごとに示した結合律})\\
&=\varepsilon(\lambda f)
&&(\because\ \varepsilon f=\lambda f)\\
&=\lambda(\varepsilon f)
&&(\because\ \blkref{mat_mult},\blkref{complex_numbers_form_a_field}\ \text{から直前に成分ごとに示した複素線型性})\\
&=\lambda(\lambda f)
&&(\because\ \varepsilon f=\lambda f)\\
&=(\lambda\lambda)f
&&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の積の結合律})\\
&=\lambda^2f
&&(\because\ \lambda^2=\lambda\lambda\ \text{という二乗の定義}).
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`f\neq 0`),
        " だから、ある ",
        math(String.raw`j\in\{1,\dots,2^{M_{\mathrm{col}}}\}`),
        " について ",
        math(String.raw`f_j\neq 0`),
        " である。等式 ",
        math(String.raw`f=\lambda^2f`),
        " の第 ",
        math(String.raw`j`),
        " 成分を比べると ",
        math(String.raw`f_j=\lambda^2f_j`),
        " だから、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\lambda^2f_j-f_j&=0
&&(\because\ f_j=\lambda^2f_j\ \text{の両辺から }f_j\text{ を引く})\\
(\lambda^2-1)f_j&=\lambda^2f_j-1f_j
&&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の分配律})\\
&=\lambda^2f_j-f_j
&&(\because\ 1f_j=f_j)\\
&=0
&&(\because\ \lambda^2f_j-f_j=0)\\
\lambda^2-1&=0
&&(\because\ f_j\neq0\ \text{と }\blkref{complex_numbers_form_a_field}\ \text{の零積則})\\
(\lambda-1)(\lambda+1)&=\lambda^2-1
&&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の分配律})\\
&=0
&&(\because\ \lambda^2-1=0)\\
\lambda-1=0\quad\text{または}\quad\lambda+1&=0
&&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の零積則})\\
\lambda=1\quad\text{または}\quad\lambda&=-1
&&(\because\ \blkref{complex_numbers_form_a_field}\ \text{の加法}).
\end{aligned}`,
      ),
    ],
  },
  {
    id: "note_evensector_007_claim_H1_H2_via_check_Z_Y_unused_by_chapter_goals",
    targets: ["def_H1_plus", "def_H2"],
    title: { tex: String.raw`H_1^{(+)}, H_2 \text{ を } \check{Z}, \check{Y} \text{ で表す}` },
    origin: { path: "structured-latex/content/013_even_sector_modes.ts", ordinal: 1 },
    body: [
      NOT_ADOPTED,
      paragraph(["（もと content/013_even_sector_modes.ts の主張ブロック evensector_007_claim_H1_H2_via_check_Z_Y。labels: H1_H2_via_check_Z_Y。以下は本文にあったときの内容のまま。）"]),
      displayMath(
        String.raw`H_1^{(+)} = \frac{1}{M_{\mathrm{col}}}\sum_{\mu=1}^{M_{\mathrm{col}}} \check{Y}_\mu\,\check{Z}_{M_{\mathrm{col}}+1-\mu}\,\exp(-i\tilde\theta_\mu),
\qquad
H_2 = \frac{1}{M_{\mathrm{col}}}\sum_{\mu=1}^{M_{\mathrm{col}}} \check{Z}_{M_{\mathrm{col}}+1-\mu}\,\check{Y}_\mu`,
      ),
      paragraph([
        "が成り立つ（",
        math(String.raw`H_1^{(+)}`),
        " は ",
        ref("def_H1_plus"),
        " のもの、",
        math(String.raw`H_2`),
        " は ",
        ref("def_H2"),
        " のもの）。和の添字 ",
        math(String.raw`\mu`),
        " も共役添字 ",
        math(String.raw`M_{\mathrm{col}}+1-\mu`),
        " も ",
        ref("def_check_index_set"),
        " (2) により ",
        math(String.raw`\check{\mathcal{M}}`),
        " の中にとどまる。",
      ]),
      paragraph(["証明."]),
      paragraph([
        "まず ",
        ref("def_half_integer_checkZ"),
        " と ",
        ref("conjugate_index_of_check_Z_Y"),
        " (2) から ",
        math(String.raw`\check{Z}_{M_{\mathrm{col}}+1-\mu}`),
        " の表示を用意する。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\check{Z}_{M_{\mathrm{col}}+1-\mu}
&= \sum_{k=1}^{M_{\mathrm{col}}} Z_k\,\exp(-ik\tilde\theta_{M_{\mathrm{col}}+1-\mu})
&& (\because \blkref{def_half_integer_checkZ}) \\
&= \sum_{k=1}^{M_{\mathrm{col}}} Z_k\,\exp(ik\tilde\theta_\mu)
&& (\because \blkref{conjugate_index_of_check_Z_Y}\text{ (2)})
\end{aligned}`,
      ),
      paragraph([
        "次に ",
        math(String.raw`1 \leq j,k \leq M_{\mathrm{col}}`),
        " より ",
        math(String.raw`|k-j| < M_{\mathrm{col}}`),
        " なので、",
        ref("antiperiodic_exp_sum"),
        " より内側の和は ",
        math(String.raw`k = j`),
        " のとき ",
        math(String.raw`M_{\mathrm{col}}`),
        "、そうでないとき ",
        math(String.raw`0`),
        " である。これと ",
        ref("def_half_integer_checkZ"),
        " と ",
        ref("def_half_integer_checkY"),
        "、",
        ref("theorem_exp_product"),
        "、",
        ref("def_H2"),
        " を順に使うと、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\frac{1}{M_{\mathrm{col}}}\sum_{\mu=1}^{M_{\mathrm{col}}}\check{Z}_{M_{\mathrm{col}}+1-\mu}\check{Y}_\mu
&= \frac{1}{M_{\mathrm{col}}}\sum_{\mu=1}^{M_{\mathrm{col}}}\left(\sum_{k=1}^{M_{\mathrm{col}}}Z_k \exp(ik\tilde\theta_\mu)\right)
   \left(\sum_{j=1}^{M_{\mathrm{col}}}Y_j \exp(-ij\tilde\theta_\mu)\right)
&& (\because \text{準備した }\check Z_{M_{\mathrm{col}}+1-\mu}\text{ の表示と }\blkref{def_half_integer_checkY}) \\
&= \frac{1}{M_{\mathrm{col}}}\sum_{\mu=1}^{M_{\mathrm{col}}}\sum_{k=1}^{M_{\mathrm{col}}}\sum_{j=1}^{M_{\mathrm{col}}} Z_kY_j\,
   \exp(ik\tilde\theta_\mu)\exp(-ij\tilde\theta_\mu)
&& (\because \text{積を二重和へ分配}) \\
&= \frac{1}{M_{\mathrm{col}}}\sum_{\mu=1}^{M_{\mathrm{col}}}\sum_{k=1}^{M_{\mathrm{col}}}\sum_{j=1}^{M_{\mathrm{col}}} Z_kY_j\,
   \exp(i(k-j)\tilde\theta_\mu)
&& (\because \blkref{theorem_exp_product}\ (n=1)) \\
&= \frac{1}{M_{\mathrm{col}}}\sum_{k=1}^{M_{\mathrm{col}}}\sum_{j=1}^{M_{\mathrm{col}}} Z_kY_j
   \sum_{\mu=1}^{M_{\mathrm{col}}} \exp(i(k-j)\tilde\theta_\mu)
&& (\because \text{有限和の順序交換}) \\
&= \frac{1}{M_{\mathrm{col}}}\sum_{j=1}^{M_{\mathrm{col}}} Z_jY_j\cdot M_{\mathrm{col}}
&& (\because \blkref{antiperiodic_exp_sum}) \\
&= \sum_{j=1}^{M_{\mathrm{col}}} Z_jY_j
&& (\because \text{スカラー } \tfrac{1}{M_{\mathrm{col}}} \text{ と } M_{\mathrm{col}} \text{ の相殺}) \\
&= H_2
&& (\because \blkref{def_H2})
\end{aligned}`,
      ),
      paragraph([
        "もう一方の式の準備として、",
        math(String.raw`1 \leq j,k \leq M_{\mathrm{col}}`),
        " より ",
        math(String.raw`j-k+1`),
        " は ",
        math(String.raw`2-M_{\mathrm{col}}`),
        " 以上 ",
        math(String.raw`M_{\mathrm{col}}`),
        " 以下である。",
        ref("antiperiodic_exp_sum"),
        " より、内側の和が ",
        math(String.raw`0`),
        " でないのは ",
        math(String.raw`j-k+1 = lM_{\mathrm{col}}`),
        " のときに限り、この範囲では ",
        math(String.raw`l = 0`),
        " と ",
        math(String.raw`l = 1`),
        " だけが可能である。",
      ]),
      list([
        [
          math(String.raw`l = 0`),
          "、すなわち ",
          math(String.raw`k = j+1`),
          "（",
          math(String.raw`k \leq M_{\mathrm{col}}`),
          " より ",
          math(String.raw`1 \leq j \leq M_{\mathrm{col}}-1`),
          "）。このとき内側の和は ",
          math(String.raw`M_{\mathrm{col}}(-1)^0 = M_{\mathrm{col}}`),
          "。",
        ],
        [
          math(String.raw`l = 1`),
          "、すなわち ",
          math(String.raw`j-k+1 = M_{\mathrm{col}}`),
          "。",
          math(String.raw`1\leq j,k\leq M_{\mathrm{col}}`),
          " でこれを満たすのは ",
          math(String.raw`j = M_{\mathrm{col}},\ k = 1`),
          " のみ。このとき内側の和は ",
          math(String.raw`M_{\mathrm{col}}(-1)^1 = -M_{\mathrm{col}}`),
          "。",
        ],
      ]),
      paragraph([
        "したがって、",
        ref("def_half_integer_checkZ"),
        " と ",
        ref("def_half_integer_checkY"),
        "、",
        ref("theorem_exp_product"),
        "、",
        ref("def_H1_plus"),
        " を順に使うと、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\frac{1}{M_{\mathrm{col}}}\sum_{\mu=1}^{M_{\mathrm{col}}}\check{Y}_\mu\check{Z}_{M_{\mathrm{col}}+1-\mu}\exp(-i\tilde\theta_\mu)
&= \frac{1}{M_{\mathrm{col}}}\sum_{\mu=1}^{M_{\mathrm{col}}}\left(\sum_{j=1}^{M_{\mathrm{col}}}Y_j \exp(-ij\tilde\theta_\mu)\right)
   \left(\sum_{k=1}^{M_{\mathrm{col}}}Z_k \exp(ik\tilde\theta_\mu)\right) \exp(-i\tilde\theta_\mu)
&& (\because \blkref{def_half_integer_checkY}\text{ と準備した } \check{Z}_{M_{\mathrm{col}}+1-\mu} \text{ の表示}) \\
&= \frac{1}{M_{\mathrm{col}}}\sum_{\mu=1}^{M_{\mathrm{col}}}\sum_{j=1}^{M_{\mathrm{col}}}\sum_{k=1}^{M_{\mathrm{col}}} Y_jZ_k\,
   \exp(-ij\tilde\theta_\mu)\exp(ik\tilde\theta_\mu)\exp(-i\tilde\theta_\mu)
&& (\because \text{積を二重和へ分配}) \\
&= \frac{1}{M_{\mathrm{col}}}\sum_{\mu=1}^{M_{\mathrm{col}}}\sum_{j=1}^{M_{\mathrm{col}}}\sum_{k=1}^{M_{\mathrm{col}}} Y_jZ_k\,
   \exp(-i(j-k+1)\tilde\theta_\mu)
&& (\because \blkref{theorem_exp_product}\ (n=1)) \\
&= \frac{1}{M_{\mathrm{col}}}\sum_{j=1}^{M_{\mathrm{col}}}\sum_{k=1}^{M_{\mathrm{col}}} Y_jZ_k
   \sum_{\mu=1}^{M_{\mathrm{col}}} \exp(-i(j-k+1)\tilde\theta_\mu)
&& (\because \text{有限和の順序交換}) \\
&= \frac{1}{M_{\mathrm{col}}}\left(\sum_{j=1}^{M_{\mathrm{col}}-1} Y_jZ_{j+1}\cdot M_{\mathrm{col}} + Y_{M_{\mathrm{col}}}Z_1\cdot(-M_{\mathrm{col}})\right)
&& (\because \blkref{antiperiodic_exp_sum}\text{ と直上の 2 つの場合分け}) \\
&= \sum_{j=1}^{M_{\mathrm{col}}-1} Y_jZ_{j+1} - Y_{M_{\mathrm{col}}}Z_1
&& (\because \text{スカラー } \tfrac{1}{M_{\mathrm{col}}} \text{ の分配と } \tfrac{1}{M_{\mathrm{col}}}\cdot M_{\mathrm{col}} = 1,\ \tfrac{1}{M_{\mathrm{col}}}\cdot(-M_{\mathrm{col}}) = -1 \text{ の相殺}) \\
&= H_1^{(+)}
&& (\because \blkref{def_H1_plus})
\end{aligned}`,
      ),
    ],
  },
  {
    id: "note_evenEigen_claim_V_plus_inverse_is_positive_definite_unused_by_chapter_goals",
    targets: ["def_V_plus"],
    title: {
      tex: String.raw`\left(V^{(+)}\right)^{-1}\text{ は正定値}`,
    },
    origin: { path: "structured-latex/content/017_even_sector_eigenvalues.ts", ordinal: 1 },
    body: [
      NOT_ADOPTED,
      paragraph(["（もと content/017_even_sector_eigenvalues.ts の主張ブロック evenEigen_claim_V_plus_inverse_is_positive_definite。labels: V_plus_inverse_is_positive_definite。以下は本文にあったときの内容のまま。）"]),
      paragraph([
        ref("V_plus_is_invertible"),
        " で明示した ",
        math(String.raw`\left(V^{(+)}\right)^{-1}`),
        " は正定値（",
        ref("def_hermitian_positive_definite"),
        " の意味）である。",
      ]),
      paragraph(["証明."]),
      paragraph([
        ref("iH_is_real_symmetric"),
        " より ",
        math(String.raw`-\tfrac12S_1^{(+)}`),
        " と ",
        math(String.raw`-S_2`),
        " は実対称、したがってエルミートである。",
        ref("exp_hermitian_is_positive_definite"),
        " より",
      ]),
      list([
        [
          math(String.raw`B_- := \exp(-\tfrac12S_1^{(+)})`),
          " はエルミートかつ正定値",
        ],
        [math(String.raw`A_- := \exp(-S_2)`), " は正定値"],
      ]),
      paragraph([
        math(String.raw`C_-:=\exp(\tfrac12S_1^{(+)})`),
        " と置く。二つの指数の中の行列は、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(-\tfrac12S_1^{(+)})(\tfrac12S_1^{(+)})
&= -\tfrac14(S_1^{(+)})^2
   \quad (\because \text{スカラー倍と行列積の結合律}) \\
&= (\tfrac12S_1^{(+)})(-\tfrac12S_1^{(+)})
   \quad (\because \text{スカラーの積は可換})
\end{aligned}`,
      ),
      paragraph([
        "のように可換である。したがって ",
        ref("theorem_exp_product"),
        " と ",
        ref("theorem_exp_zero"),
        " より、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
B_-C_-
&= \exp(-\tfrac12S_1^{(+)})\exp(\tfrac12S_1^{(+)})
   \quad (\because B_-,\ C_- \text{ の定義}) \\
&= \exp\!\left((-\tfrac12S_1^{(+)})+(\tfrac12S_1^{(+)})\right)
   \quad (\because \text{可換な行列の指数関数の積公式}) \\
&= \exp(0)
   \quad (\because (-\tfrac12+\tfrac12)S_1^{(+)}=0) \\
&= I
   \quad (\because \exp(0)=I), \\
C_-B_-
&= \exp(\tfrac12S_1^{(+)})\exp(-\tfrac12S_1^{(+)})
   \quad (\because C_-,\ B_- \text{ の定義}) \\
&= \exp\!\left((\tfrac12S_1^{(+)})+(-\tfrac12S_1^{(+)})\right)
   \quad (\because \text{可換な行列の指数関数の積公式}) \\
&= \exp(0)
   \quad (\because (\tfrac12-\tfrac12)S_1^{(+)}=0) \\
&= I
   \quad (\because \exp(0)=I).
\end{aligned}`,
      ),
      paragraph([
        "よって ",
        math(String.raw`B_-`),
        " は可逆であり、その逆行列は ",
        math(String.raw`C_-`),
        " である。",
      ]),
      paragraph([
        math(String.raw`B_-`),
        " がエルミートなので ",
        math(String.raw`B_-^*=B_-`),
        " であり、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\exp(-\tfrac12S_1^{(+)})\exp(-S_2)\exp(-\tfrac12S_1^{(+)})
&= B_-A_-B_-
   \quad (\because B_-,\ A_- \text{ の定義}) \\
&= B_-^*A_-B_-
   \quad (\because B_-^*=B_-)
\end{aligned}`,
      ),
      paragraph([
        ref("congruence_preserves_positive_definite"),
        " より ",
        math(String.raw`B_-^*A_-B_-`),
        " は正定値である。",
        math(String.raw`s_2>0`),
        " より ",
        math(String.raw`(2s_2)^{-M_{\mathrm{col}}/2}>0`),
        " であるから、",
        ref("positive_real_multiple_preserves_positive_definite"),
        " より ",
        math(String.raw`(2s_2)^{-M_{\mathrm{col}}/2}B_-^*A_-B_-`),
        " は正定値である。",
      ]),
      paragraph([
        ref("V_plus_is_invertible"),
        " の明示式と ",
        math(String.raw`B_-^*=B_-`),
        " より、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left(V^{(+)}\right)^{-1}
&= (2s_2)^{-M_{\mathrm{col}}/2}\exp(-\tfrac12S_1^{(+)})\exp(-S_2)\exp(-\tfrac12S_1^{(+)})
   \quad (\because \text{逆行列の明示式}) \\
&= (2s_2)^{-M_{\mathrm{col}}/2}B_-A_-B_-
   \quad (\because B_-,\ A_- \text{ の定義}) \\
&= (2s_2)^{-M_{\mathrm{col}}/2}B_-^*A_-B_-
   \quad (\because B_-^*=B_-).
\end{aligned}`,
      ),
      paragraph([
        "したがって ",
        math(String.raw`\left(V^{(+)}\right)^{-1}`),
        " も正定値である。",
      ]),
    ],
  },
  {
    id: "note_evenEigen_claim_V_plus_inverse_positive_and_traces_unused_by_chapter_goals",
    targets: ["def_V_plus"],
    title: {
      tex: String.raw`\mathrm{tr}\!\left(\left(V^{(+)}\right)^{-1}\right)\text{ は正}`,
    },
    origin: { path: "structured-latex/content/017_even_sector_eigenvalues.ts", ordinal: 1 },
    body: [
      NOT_ADOPTED,
      paragraph(["（もと content/017_even_sector_eigenvalues.ts の主張ブロック evenEigen_claim_V_plus_inverse_positive_and_traces。labels: V_plus_inverse_positive_and_trace_positivity。以下は本文にあったときの内容のまま。）"]),
      displayMath(
        String.raw`\mathrm{tr}\!\left(\left(V^{(+)}\right)^{-1}\right) \in \mathbb{R}_{>0}.`,
      ),
      paragraph(["証明."]),
      paragraph([
        "〔V_plus_inverse_is_positive_definite〕",
        " と ",
        ref("trace_of_positive_definite_is_positive"),
        " より ",
        math(String.raw`\mathrm{tr}((V^{(+)})^{-1})>0`),
        " である。",
      ]),
    ],
  },
  {
    id: "note_Athetatilde_004_claim_eigenvector_eigenspace_is_one_dimensional_unused_by_chapter_goals",
    targets: ["eigenvector_of_A_theta_tilde"],
    title: {
      tex: String.raw`A(\tilde\theta_\mu)\text{ の固有ベクトルは }v_{\pm,\mu}\text{ の }\mathbb{C}^\times\text{ 倍に限る}`,
    },
    origin: { path: "structured-latex/content/015_A_theta_tilde_diagonalization.ts", ordinal: 6 },
    body: [
      NOT_ADOPTED,
      paragraph(["（もと content/eigenvalue_problem_diagonalization_and_exponential_form.ts の主張ブロック Athetatilde_004_claim_eigenvector（labels: eigenvector_of_A_theta_tilde）の statement の「対応する固有ベクトルは c ∈ ℂ^× として v_{±,μ} である」の「限る」の側と、その Step 3。以下は本文にあったときの内容のまま。記号は ", ref("eigenvector_of_A_theta_tilde"), " の証明の冒頭の略記による。）"]),
      paragraph([
        "Step 3（固有空間がこれで尽きること）。",
        math(String.raw`\lambda_{+,\mu} \neq \lambda_{-,\mu}`),
        " なので ",
        math(String.raw`A(\theta) - \lambda_{\pm,\mu}I \neq 0`),
        " であり（差を取ると ",
        math(String.raw`(\lambda_{-,\mu}-\lambda_{+,\mu})I \neq 0`),
        "）、その行列式は ",
        math(String.raw`0`),
        " なので階数は ",
        math(String.raw`1`),
        "、したがって各固有空間は ",
        math(String.raw`1`),
        " 次元である。ゆえに固有ベクトルは ",
        math(String.raw`v_{\pm,\mu}`),
        " の ",
        math(String.raw`\mathbb{C}^\times`),
        " 倍に限る。",
      ]),
      paragraph([
        "（退避時の注記: この Step は「階数」「固有空間」「次元」を本文で定義せずに使い、「",
        math(String.raw`B \neq 0`),
        " かつ ",
        math(String.raw`\det B = 0`),
        " なら ",
        math(String.raw`Bv = 0`),
        " の解は 1 次元」を証明なしに使っている。本文へ戻すなら、2×2 の成分計算で「",
        math(String.raw`Bv = 0`),
        " なら、",
        math(String.raw`B`),
        " の第 1 行が 0 でなければ ",
        math(String.raw`v`),
        " は ",
        math(String.raw`(B_{12}, -B_{11})^{\mathsf{T}}`),
        " のスカラー倍、第 1 行が 0 なら（",
        math(String.raw`B \neq 0`),
        " より第 2 行は 0 でなく）",
        math(String.raw`(B_{22}, -B_{21})^{\mathsf{T}}`),
        " のスカラー倍」と示してから引く。また「差を取ると ",
        math(String.raw`(\lambda_{-,\mu}-\lambda_{+,\mu})I \neq 0`),
        "」から言えるのは ",
        math(String.raw`A(\theta) - \lambda_{+,\mu}I`),
        " と ",
        math(String.raw`A(\theta) - \lambda_{-,\mu}I`),
        " が同時には 0 にならないことだけで、それぞれが 0 でないことは非対角成分 ",
        math(String.raw`a = \gamma_2(\tilde\theta_\mu) \neq 0`),
        "（",
        ref("gamma_2_theta_tilde_nonzero"),
        "）から言う必要がある。）",
      ]),
    ],
  },
  {
    id: "note_freeenergy_002_claim_gamma_is_2pi_periodic_unused_by_chapter_goals",
    targets: ["gamma_is_continuous"],
    title: { tex: String.raw`\gamma \text{ は周期 } 2\pi \text{ をもつ}` },
    origin: { path: "structured-latex/content/012_free_energy.ts", ordinal: 4 },
    body: [
      NOT_ADOPTED,
      paragraph(["（もと content/thermodynamic_limit_column_limit_and_closed_form.ts の主張ブロック freeenergy_002_claim_gamma_is_continuous（labels: gamma_is_continuous）の後半。本文にあったときの主張と証明から、周期性に関わる文だけを抜き出した。）"]),
      paragraph([
        ref("def_gamma_theta"),
        " の ",
        math(String.raw`\gamma : \mathbb{R} \to \mathbb{R}_{\geq 0}`),
        " は周期 ",
        math(String.raw`2\pi`),
        " をもつ：",
        math(String.raw`\gamma(\theta + 2\pi) = \gamma(\theta)`),
        "。",
        ref("riemann_sum_to_integral"),
        " を適用するために使うのは連続性だけであり、周期 ",
        math(String.raw`2\pi`),
        " をもつことは ",
        ref("riemann_sum_to_integral"),
        " の仮定には入っていない（積分区間を ",
        math(String.raw`[0,2\pi]`),
        " に取れば十分であることの根拠にはなる）。",
      ]),
      paragraph([
        "証明（もとの Step 1・Step 3 の周期性の文）。",
        math(String.raw`\gamma_1(\theta) = c_1c_2^* - s_1s_2^*\cos\theta`),
        " は定数と ",
        math(String.raw`\cos`),
        " の 1 次式であり、",
        math(String.raw`\cos`),
        " は周期 ",
        math(String.raw`2\pi`),
        " をもつので、",
        math(String.raw`\gamma_1`),
        " も周期 ",
        math(String.raw`2\pi`),
        " をもつ。",
        math(String.raw`\gamma = \mathrm{arccosh}\circ\gamma_1`),
        " の周期性は ",
        math(String.raw`\gamma_1`),
        " の周期性から従う。",
      ]),
      paragraph([
        "退避時の注記: 本文へ戻すなら、全実数上の ",
        math(String.raw`\cos`),
        " とその周期 ",
        math(String.raw`2\pi`),
        " を本文で定めるか外部事実として数えたうえで、独立のブロックにし、",
        math(String.raw`\gamma(\theta+2\pi) = \mathrm{arccosh}(\gamma_1(\theta+2\pi)) = \mathrm{arccosh}(\gamma_1(\theta)) = \gamma(\theta)`),
        " を ",
        ref("def_gamma_theta"),
        " を引く一続きの式変形で書く。Lean の ",
        math(String.raw`\texttt{gamma1R\_periodic}`),
        "・",
        math(String.raw`\texttt{gammaFn\_periodic}`),
        " がこの内容を形式化している。",
      ]),
    ],
  },
  {
    id: "note_linear_space_general_001_theorem_tensor_product_basis_general_vector_basis_unused_by_chapter_goals",
    targets: ["tensor_basis"],
    title: { tex: String.raw`\mathbb{C}^2\text{ の一般の基底のクロネッカー積の族は }\mathbb{C}^{2^M}\text{ の基底である}` },
    origin: { path: "_old/typst/parts/002_線型空間の一般論/000_theorem_テンソル積の基底は基底のテンソル積.typ", ordinal: 1 },
    body: [
      NOT_ADOPTED,
      paragraph(["（もと content/002_linear_space_general.ts の主張ブロック linear_space_general_001_theorem_tensor_product_basis（labels: tensor_basis）の (3) のうち、一般の基底についての前半と、その証明の Step 3・Step 5。本文には (3) の標準基底の場合（族 (f_I) が基底で次元が 2^M）だけを残した。(3) の主張文は一般の基底についての前半だけを写し、Step 3・Step 5 は本文にあったときの内容のまま。）"]),
      paragraph([
        "(3) ",
        math(String.raw`\{u_1,u_2\}`),
        " を ",
        math(String.raw`\mathbb{C}^2`),
        " の任意の ",
        math(String.raw`\mathbb{C}`),
        "-基底とするとき、族 ",
        math(String.raw`\left(u_{a_1}\boxtimes\cdots\boxtimes u_{a_M}\right)_{(a_1,\dots,a_M)\in\{1,2\}^M}`),
        " は ",
        math(String.raw`\mathbb{C}^{2^M}`),
        " の ",
        math(String.raw`\mathbb{C}`),
        "-基底である。",
      ]),
      paragraph([
        "Step 3: 有限次元線型空間についての 2 つの事実。以下で次を使う。",
      ]),
      list([
        [
          "(a) ",
          math(String.raw`d`),
          " 次元 ",
          math(String.raw`\mathbb{C}`),
          "-線型空間を張る有限族の元数は ",
          math(String.raw`d`),
          " 以上である。",
        ],
        [
          "(b) したがって、",
          math(String.raw`d`),
          " 次元 ",
          math(String.raw`\mathbb{C}`),
          "-線型空間を張る、ちょうど ",
          math(String.raw`d`),
          " 個の元からなる族は基底である。実際、線型独立でなければ、ある元が他の元の線型結合になり、その元を除いた ",
          math(String.raw`d-1`),
          " 個の族がなお全体を張るので (a) に反する。",
        ],
      ]),
      paragraph([
        "Step 5: (3) の一般の基底の場合。",
        math(String.raw`\{u_1,u_2\}`),
        " は基底だから、各 ",
        math(String.raw`e_i`),
        "（",
        math(String.raw`i\in\{1,2\}`),
        "）は ",
        math(String.raw`e_i=\sum_{a=1}^{2}d^{(i)}_{a}u_a`),
        "（",
        math(String.raw`d^{(i)}_{a}\in\mathbb{C}`),
        "）と書ける。",
        math(String.raw`I\in\mathcal{I}_M`),
        " を固定し、",
        math(String.raw`f_I=e_{i_1}\boxtimes\cdots\boxtimes e_{i_M}`),
        " の第 ",
        math(String.raw`1`),
        " 因子から順にこの展開を代入する。",
        ref("kronecker_multilinear"),
        " の数ベクトル版を第 ",
        math(String.raw`j`),
        " 因子に適用する操作を ",
        math(String.raw`j=1,2,\dots,M`),
        " と繰り返す（",
        math(String.raw`j`),
        " についての帰納法）と、",
      ]),
      displayMath(
        String.raw`f_I
= \sum_{(a_1,\dots,a_M)\in\{1,2\}^M}
\left(\prod_{k=1}^{M} d^{(i_k)}_{a_k}\right)
\left(u_{a_1}\boxtimes\cdots\boxtimes u_{a_M}\right)
\quad (\because \text{各因子についての線型性})`,
      ),
      paragraph([
        "を得る（各段階で和の項数が ",
        math(String.raw`2`),
        " 倍になり、",
        math(String.raw`M`),
        " 段階で ",
        math(String.raw`2^M`),
        " 項になる）。よって ",
        math(String.raw`f_I`),
        " は族 ",
        math(String.raw`\left(u_{a_1}\boxtimes\cdots\boxtimes u_{a_M}\right)_{(a_1,\dots,a_M)\in\{1,2\}^M}`),
        " の ",
        math(String.raw`\mathbb{C}`),
        "-線型結合である。Step 1 より ",
        math(String.raw`(f_I)`),
        " は ",
        math(String.raw`\mathbb{C}^{2^M}`),
        " を張るから、この族も ",
        math(String.raw`\mathbb{C}^{2^M}`),
        " を張る（既知の基底の各元がこの族の線型結合で書けるので、既知の基底が張る空間はこの族が張る空間に含まれる）。この族の元数は ",
        math(String.raw`\#\{1,2\}^M=2^M`),
        " であり、Step 1 より ",
        math(String.raw`\dim_{\mathbb{C}}\mathbb{C}^{2^M}=2^M`),
        " であるから、Step 3 (b) よりこの族は基底である。",
      ]),
      paragraph([
        "退避時の注記: 本文の ",
        ref("tensor_basis"),
        " を引く箇所のうち (3) を使うのは ",
        math(String.raw`(f_I)_{I\in\mathcal{I}}`),
        " が基底であることだけで、一般の基底 ",
        math(String.raw`\{u_1,u_2\}`),
        " の側はどこからも使われない。加えて、上の Step 3 (a)「張る有限族の元数は次元以上」は本文で証明していない一般論である。本文へ戻すなら、行列についての主張（このノートの次の項目、もとの (2)）の証明と同じく、張ることと線型独立であることを数ベクトルのクロネッカー積について成分の比較で示す主張を置いてから、その二つで基底とする。Lean にはこの内容の形式化は無い。（2026-11-13 に、もとの (2) も退避し、本文に残した (3) の標準基底の場合を (2) に繰り上げた。）",
      ]),
    ],
  },
  {
    id: "note_linear_space_general_001_theorem_tensor_product_basis_kronecker_family_of_basis_unused_by_chapter_goals",
    targets: ["tensor_basis", "kronecker_family_of_spanning_family_spans", "kronecker_family_of_independent_family_is_independent"],
    title: { tex: String.raw`\mathrm{Mat}(2,\mathbb{C})\text{ の一般の基底のクロネッカー積の族は }\mathrm{Mat}(2^M,\mathbb{C})\text{ の基底である}` },
    origin: { path: "_old/typst/parts/002_線型空間の一般論/000_theorem_テンソル積の基底は基底のテンソル積.typ", ordinal: 1 },
    body: [
      NOT_ADOPTED,
      paragraph(["（もと content/002_linear_space_general.ts の主張ブロック linear_space_general_001_theorem_tensor_product_basis（labels: tensor_basis）の (2) と、その証明の Step 3。記号（M、⊠、行列単位、多重添字）は本文の ", ref("tensor_basis"), " と同じ。主張文と Step 3 は本文にあったときの内容のまま。）"]),
      paragraph([
        "(2) ",
        math(String.raw`\mathcal{B}=\{b_1,b_2,b_3,b_4\}`),
        " を ",
        math(String.raw`\mathrm{Mat}(2,\mathbb{C})`),
        " の任意の ",
        math(String.raw`\mathbb{C}`),
        "-基底とするとき、多重添字 ",
        math(String.raw`(a_1,\dots,a_M)\in\{1,2,3,4\}^M`),
        " で添字づけられた ",
        math(String.raw`4^M`),
        " 個の元からなる族",
        math(String.raw`\ \left(b_{a_1}\boxtimes\cdots\boxtimes b_{a_M}\right)_{(a_1,\dots,a_M)\in\{1,2,3,4\}^M}`),
        " は ",
        math(String.raw`\mathrm{Mat}(2^M,\mathbb{C})`),
        " の ",
        math(String.raw`\mathbb{C}`),
        "-基底である。",
      ]),
      paragraph([
        "Step 3: (2)。",
        math(String.raw`\mathcal{B}=\{b_1,\dots,b_4\}`),
        " は ",
        math(String.raw`\mathrm{Mat}(2,\mathbb{C})`),
        " の ",
        math(String.raw`\mathbb{C}`),
        "-基底だから、",
        math(String.raw`\mathrm{Mat}(2,\mathbb{C})`),
        " を張り（任意の ",
        math(String.raw`A \in \mathrm{Mat}(2,\mathbb{C})`),
        " について ",
        math(String.raw`c_1,\dots,c_4 \in \mathbb{C}`),
        " があって ",
        math(String.raw`A = \sum_{a=1}^{4} c_a b_a`),
        "）、かつ線型独立である（",
        math(String.raw`\sum_{a=1}^{4} c_a b_a = O`),
        " ならば ",
        math(String.raw`c_1 = \dots = c_4 = 0_{\mathbb{C}}`),
        "。",
        math(String.raw`O`),
        " は ",
        ref("def_zero_matrix"),
        " の零行列、",
        math(String.raw`0_{\mathbb{C}}`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記）。",
        math(String.raw`\mathcal{P} := \{1,2,3,4\}^M`),
        "、",
        math(String.raw`N := 4^M`),
        " とし、",
        math(String.raw`\pi : \{1,\dots,N\} \to \mathcal{P}`),
        " を全単射（",
        ref("kronecker_family_of_spanning_family_spans"),
        " の主張文のとおり ",
        math(String.raw`\#\mathcal{P} = 4^M`),
        " なので存在する）として ",
        math(String.raw`F_q := b_{\pi(q)_1}\boxtimes\cdots\boxtimes b_{\pi(q)_M}`),
        "（",
        math(String.raw`q \in \{1,\dots,N\}`),
        "）とおく。",
        ref("kronecker_family_of_spanning_family_spans"),
        " より族 ",
        math(String.raw`(F_q)_{q\in\{1,\dots,N\}}`),
        " は ",
        math(String.raw`\mathrm{Mat}(2^M,\mathbb{C})`),
        " を張り、",
        ref("kronecker_family_of_independent_family_is_independent"),
        " より ",
        math(String.raw`(F_q)_{q\in\{1,\dots,N\}}`),
        " は線型独立である。張り、かつ線型独立なので、",
        math(String.raw`(F_q)_{q\in\{1,\dots,N\}}`),
        " は ",
        math(String.raw`\mathrm{Mat}(2^M,\mathbb{C})`),
        " の ",
        math(String.raw`\mathbb{C}`),
        "-基底である。",
        math(String.raw`\pi`),
        " は全単射なので、",
        math(String.raw`(F_q)_{q\in\{1,\dots,N\}}`),
        " は族 ",
        math(String.raw`\left(b_{a_1}\boxtimes\cdots\boxtimes b_{a_M}\right)_{(a_1,\dots,a_M)\in\mathcal{P}}`),
        " の元を ",
        math(String.raw`\pi`),
        " で並べたものであり、この族は ",
        math(String.raw`\mathrm{Mat}(2^M,\mathbb{C})`),
        " の ",
        math(String.raw`\mathbb{C}`),
        "-基底である。",
      ]),
      paragraph([
        "退避時の注記: (2) を引いていた ",
        ref("Z_Y_generate_algebra"),
        " は張ることだけを使うので ",
        ref("kronecker_family_of_spanning_family_spans"),
        " を、",
        ref("Z_Y_linearly_independent"),
        " は線型独立であることだけを使うので ",
        ref("kronecker_family_of_independent_family_is_independent"),
        " を直接引くようになり、(2) は本文のどこからも引かれない。本文へ戻すなら、この主張文と Step 3 をそのまま ",
        ref("tensor_basis"),
        " へ戻せばよい（Step 3 が引く二つの主張は本文にある）。Lean の形式化は ",
        math(String.raw`\texttt{Ising2D.tensor\_basis\_kronecker\_family\_of\_basis}`),
        "（lean/Ising2D/RoutesNotAdopted/ClaimsUnusedByChapterGoals/TheoremTensorBasisKroneckerFamilyOfBasis.lean）にある。",
      ]),
    ],
  },
  {
    id: "note_critical_011_theorem_second_derivative_log_divergence_diverges_to_infinity_unused_by_chapter_goals",
    targets: ["second_derivative_log_divergence"],
    title: { tex: String.raw`G''(\kappa) \to +\infty\ (\kappa \to 0)` },
    origin: { path: "structured-latex/content/020_critical_point.ts", ordinal: 13 },
    body: [
      NOT_ADOPTED,
      paragraph(["（もと content/critical_point_and_log_divergence.ts の定理ブロック critical_011_theorem_second_derivative_log_divergence（labels: second_derivative_log_divergence）の後半。本文にあったときの主張と証明から、発散に関わる文だけを抜き出した。）"]),
      paragraph([
        "とくに ",
        math(String.raw`G''(\kappa) \to +\infty`),
        "（",
        math(String.raw`\kappa \to 0`),
        "）であり、その発散は ",
        math(String.raw`\dfrac{1}{2\pi}\log\dfrac{1}{|\kappa|}`),
        " と有界な差しかもたない対数発散である。",
      ]),
      paragraph([
        "証明（もとの証明の末尾）。",
        ref("second_derivative_log_divergence"),
        " の絶対値の評価と ",
        math(String.raw`\log(1/|\kappa|)\to+\infty`),
        "（",
        math(String.raw`\kappa\to0`),
        "）から",
      ]),
      displayMath(String.raw`\begin{aligned}
G''(\kappa)
&\geq\frac{1}{2\pi}\log\frac{1}{|\kappa|}-\frac65
&&\bigl(\because\ \text{絶対値の評価}\bigr),\\
\frac{1}{2\pi}\log\frac{1}{|\kappa|}-\frac65
&\longrightarrow+\infty
&&\bigl(\because\ \log(1/|\kappa|)\to+\infty,\ 0<\tfrac{1}{2\pi}\bigr).
\end{aligned}`),
      paragraph([
        "退避時の注記: 本文へ戻すなら、実数値関数が ",
        math(String.raw`+\infty`),
        " へ発散することの定義と、",
        math(String.raw`\log(1/|\kappa|)\to+\infty`),
        " を本文で定めるか外部事実として数えたうえで、独立のブロックにする。Lean の形式化は ",
        math(String.raw`\texttt{Ising2D.Gsecond\_ge}`),
        "（lean/Ising2D/RoutesNotAdopted/ClaimsUnusedByChapterGoals/ClaimSecondDerivativeOfGDivergesToInfinity.lean。下からの評価の 1 行目だけ）にある。",
      ]),
    ],
  },
  {
    id: "note_critical_012_theorem_specific_heat_log_divergence_ratio_tends_to_eight_over_pi_unused_by_chapter_goals",
    targets: ["specific_heat_log_divergence"],
    title: { tex: String.raw`\lim_{K\to K_c} \frac{d^2f/dK^2}{\log(1/|K-K_c|)} = \frac{8}{\pi}` },
    origin: { path: "structured-latex/content/020_critical_point.ts", ordinal: 14 },
    body: [
      NOT_ADOPTED,
      paragraph(["（もと content/critical_point_and_log_divergence.ts の定理ブロック critical_012_theorem_specific_heat_log_divergence（labels: specific_heat_log_divergence）の後半。本文にあったときの主張と証明から、両側の評価と極限に関わる文だけを抜き出した。）"]),
      paragraph([
        ref("specific_heat_log_divergence"),
        " の二つ目の不等式から、とくに",
      ]),
      displayMath(
        String.raw`\frac{8}{\pi}\log\frac{1}{\left|K-K_c\right|} - 49
\ \leq\ \frac{d^2f}{dK^2}(K)
\ \leq\ \frac{8}{\pi}\log\frac{1}{\left|K-K_c\right|} + 49`,
      ),
      paragraph([
        "であり、**臨界点 ",
        math(String.raw`K \to K_c`),
        "（",
        math(String.raw`\sinh 2K_1\sinh 2K_2 = 1`),
        "、",
        ref("critical_point_iff_kappa_zero"),
        "）で ",
        math(String.raw`\dfrac{d^2f}{dK^2} \to +\infty`),
        " が係数 ",
        math(String.raw`\dfrac{8}{\pi}`),
        " の対数発散として起こる**：",
      ]),
      displayMath(
        String.raw`\lim_{K\to K_c}\ \frac{\dfrac{d^2f}{dK^2}(K)}{\log\dfrac{1}{\left|K-K_c\right|}} = \frac{8}{\pi}`,
      ),
      paragraph(["証明（もとの証明の Step 8。「Step 7 の評価」は ", ref("specific_heat_log_divergence"), " の二つ目の不等式である）。"]),
      paragraph([
        "Step 8（極限）。",
        math(String.raw`K \to K_c`),
        " のとき ",
        math(String.raw`\log\frac{1}{|K-K_c|} \to +\infty`),
        " なので、Step 7 の評価の各辺を ",
        math(String.raw`\log\frac{1}{|K-K_c|} > 0`),
        " で割ると",
      ]),
      displayMath(
        String.raw`\begin{aligned}
0
&\leq\left|\frac{\dfrac{d^2f}{dK^2}}{\log\dfrac{1}{|K-K_c|}} - \frac{8}{\pi}\right|
&&\bigl(\because\ \text{絶対値の非負性}\bigr)\\
&\leq\frac{49}{\log\dfrac{1}{|K-K_c|}}
&&\bigl(\because\ \text{Step 7 の評価を正の分母で割る}\bigr),\\
\frac{49}{\log\dfrac{1}{|K-K_c|}}
&\xrightarrow[K\to K_c]{}0
&&\bigl(\because\ \log(1/|K-K_c|)\to+\infty\bigr).
\end{aligned}`,
      ),
      paragraph([
        "（",
        math(String.raw`|K-K_c| < \exp(-1)`),
        " なら分母は正である。）これが主張の極限であり、同時に ",
        math(String.raw`\dfrac{d^2f}{dK^2} \to +\infty`),
        " を与える。",
      ]),
      paragraph([
        "退避時の注記: 本文へ戻すなら、実数値関数の極限と ",
        math(String.raw`+\infty`),
        " への発散の定義と、",
        math(String.raw`\log(1/|K-K_c|)\to+\infty`),
        " を本文で定めるか外部事実として数えたうえで、独立のブロックにする。Lean の形式化は ",
        math(String.raw`\texttt{Ising2D.specific\_heat\_ratio\_tendsto}`),
        "・",
        math(String.raw`\texttt{Ising2D.tendsto\_log\_inv\_dist\_atTop}`),
        "・",
        math(String.raw`\texttt{Ising2D.fSecond\_ge}`),
        "（lean/Ising2D/RoutesNotAdopted/ClaimsUnusedByChapterGoals/ClaimSpecificHeatRatioTendsToEightOverPi.lean。fSecond_ge は 45 の評価からの下からの評価で、両側の評価そのものではない）にある。",
      ]),
    ],
  },
]);
