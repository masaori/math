import { defineBlocks, paragraph, math, displayMath, list, ref } from "../schema.ts";

export default defineBlocks([
  {
    id: "heading_exp_linear_map",
    kind: "heading",
    level: 2,
    origin: { path: "_old/typst/main.typ", ordinal: 4 },
    title: { text: "線型写像のexp" },
    labels: [],
  },
  {
    id: "exp_linear_map_definition_factorial",
    kind: "definition",
    title: { text: "階乗" },
    labels: ["def_factorial"],
    lean: ["Ising2D.nat_factorial_zero_and_succ"],
    statement: [
      paragraph([
        math(String.raw`m \in \mathbf{N}`),
        " について、階乗 ",
        math(String.raw`m! \in \mathbf{N}`),
        " を、",
        math(String.raw`m`),
        " についての帰納法（",
        ref("set_and_algebra_notation"),
        " の ",
        math(String.raw`\mathbb{N}`),
        " の再帰による定義。",
        math(String.raw`X \to \mathbf{N}`),
        "、",
        math(String.raw`a \to 1_{\mathbb{N}}`),
        "、",
        math(String.raw`f(m, y) \to (m +_{\mathbb{N}} 1_{\mathbb{N}}) \cdot_{\mathbb{N}} y`),
        "）で",
      ]),
      displayMath(String.raw`0_{\mathbb{N}}! := 1_{\mathbb{N}},
\qquad
(m +_{\mathbb{N}} 1_{\mathbb{N}})! := (m +_{\mathbb{N}} 1_{\mathbb{N}}) \cdot_{\mathbb{N}} m!`),
      paragraph([
        "と定める（再帰による定義により、この二つの式を満たす写像はただ一つである）。和 ",
        math(String.raw`+_{\mathbb{N}}`),
        "・積 ",
        math(String.raw`\cdot_{\mathbb{N}}`),
        "・",
        math(String.raw`0_{\mathbb{N}}`),
        "・",
        math(String.raw`1_{\mathbb{N}}`),
        " は ",
        ref("set_and_algebra_notation"),
        " の ",
        math(String.raw`\mathbb{N}`),
        " のものである。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-12-04（Lean の点検の直し、行「指数関数の行が待つ、極限・階乗・和の範囲・行列のノルムの記号」の階乗の単位）: 原文（Typst）に対応ブロックは無い。本文は指数級数の係数 1/m! を多くのブロックで使いながら、m! を定めるブロックを持たず、real_exp_series_converges・scalar_exp_is_limit_of_partial_sums の主張の中で「0! := 1」とだけ置き、証明の根拠に「(m+1)! = (m+1)·m!」「0! = 1」と名前なしで書いていた（real_exp_series_converges・matrix_exp_series_converges・theorem_exp_zero・scalar_exp_zero・real_exp_strictly_increasing の証明と、005 の ad_binomial の Pascal の法則の行）。それらの行はこのブロックを引く形に替えた。inclusion_nn_to_zz と同じ形（ℕ の再帰による定義）で定め、最初に使う real_exp_series_converges の前に置いた。Lean の具体版は mathlib の Nat.factorial で、Nat.factorial は同じ二つの式で定義されているので、一致は定義を開くだけの補題一本 Ising2D.nat_factorial_zero_and_succ（MathematicalTools/MatrixExponentialAndCommutators/DefinitionFactorial.lean）である。",
      ],
    },
  },
  {
    id: "exp_linear_map_000a_claim_real_exp_series_converges",
    kind: "claim",
    origin: { path: "structured-latex/content/003_exp_linear_map.ts", ordinal: 1 },
    title: { text: "非負実数の指数級数の収束" },
    labels: ["real_exp_series_converges"],
    statement: [
      paragraph([
        math(String.raw`a \in \mathbb{R}_{\ge 0}`),
        " とし、",
        math(String.raw`N \in \mathbb{Z}_{\ge 0}`),
        " について",
      ]),
      displayMath(
        String.raw`E_N(a) := \sum_{m=0}^{N}\frac{a^m}{m!}
\qquad (a^0 := 1)`,
      ),
      paragraph(["とおく（階乗 ", math(String.raw`m!`), " は ", ref("def_factorial"), " のもの）。このとき次が成り立つ。"]),
      list([
        [
          "(1) ",
          math(String.raw`(E_N(a))_{N\ge 0}`),
          " は単調非減少かつ上に有界であり、収束する。その極限を ",
          math(String.raw`E(a) := \sum_{m=0}^{\infty}\frac{a^m}{m!}`),
          " と書く。",
        ],
        [
          "(2) すべての ",
          math(String.raw`N`),
          " について ",
          math(String.raw`E_N(a)\le E(a)`),
          "。",
        ],
        [
          "(3) 剰余 ",
          math(String.raw`R_N(a) := E(a)-E_N(a)`),
          " は非負であり ",
          math(String.raw`R_N(a)\to 0\ (N\to\infty)`),
          "。さらに ",
          math(String.raw`p,q\in\mathbb{Z}_{\ge 1},\ p\le q`),
          " について ",
          math(String.raw`\sum_{m=p}^{q}\dfrac{a^m}{m!}\le R_{p-1}(a)`),
          "。",
        ],
      ]),
    ],
    proof: [
      paragraph([
        "Step 1: 単調非減少性。",
        math(String.raw`a\ge 0`),
        " より各項 ",
        math(String.raw`a^m/m!\ge 0`),
        " であるから",
      ]),
      displayMath(
        String.raw`E_{N+1}(a)-E_N(a)=\frac{a^{N+1}}{(N+1)!}\ge 0`,
      ),
      paragraph([
        "Step 2: 上に有界であること。Archimedes の原理より ",
        math(String.raw`m_0\in\mathbb{Z}_{\ge 1}`),
        " で ",
        math(String.raw`m_0\ge 2a`),
        " を満たすものがとれる。",
        math(String.raw`m\ge m_0`),
        " のとき ",
        math(String.raw`m+1>m_0\ge 2a`),
        " すなわち ",
        math(String.raw`a/(m+1)\le 1/2`),
        " であるから",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\frac{a^{m+1}}{(m+1)!}
&= \frac{a}{m+1}\cdot\frac{a^m}{m!}
&&\bigl(\because\ \blkref{def_factorial}\ \text{の}\ (m+1)! := (m+1)\cdot m!\bigr)\\
&\le \frac{1}{2}\cdot\frac{a^m}{m!}
&&\bigl(\because\ a/(m+1)\le 1/2 \text{ と } a^m/m!\ge 0\bigr)
\end{aligned}`,
      ),
      paragraph([
        "これを ",
        math(String.raw`k`),
        " に関する帰納法で繰り返すと ",
        math(String.raw`k\in\mathbb{Z}_{\ge 0}`),
        " について",
      ]),
      displayMath(
        String.raw`\frac{a^{m_0+k}}{(m_0+k)!}\le\left(\frac{1}{2}\right)^k\frac{a^{m_0}}{m_0!}`,
      ),
      paragraph([
        "（",
        math(String.raw`k=0`),
        " は等号。",
        math(String.raw`k`),
        " から ",
        math(String.raw`k+1`),
        " へは上の不等式を ",
        math(String.raw`m=m_0+k\ (\ge m_0)`),
        " に適用する。）よって ",
        math(String.raw`N\ge m_0`),
        " のとき等比数列の和の公式より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\sum_{m=m_0}^{N}\frac{a^m}{m!}
&\le \frac{a^{m_0}}{m_0!}\sum_{k=0}^{N-m_0}\left(\frac{1}{2}\right)^k
&&\bigl(\because\ \text{各項へ直前の評価 } a^{m_0+k}/(m_0+k)!\le (1/2)^k a^{m_0}/m_0! \text{ を適用した}\bigr)\\
&= \frac{a^{m_0}}{m_0!}\left(2-\left(\frac{1}{2}\right)^{N-m_0}\right)
&&\bigl(\because\ \text{等比数列の和の公式}\bigr)\\
&\le \frac{2a^{m_0}}{m_0!}
&&\bigl(\because\ (1/2)^{N-m_0}\ge 0\bigr)
\end{aligned}`,
      ),
      paragraph([
        "したがって ",
        math(String.raw`N\ge m_0`),
        " について ",
        math(String.raw`E_N(a)\le E_{m_0-1}(a)+\dfrac{2a^{m_0}}{m_0!}=:C`),
        "。",
        math(String.raw`N<m_0`),
        " のときは Step 1 より ",
        math(String.raw`E_N(a)\le E_{m_0-1}(a)\le C`),
        "。よって ",
        math(String.raw`(E_N(a))`),
        " は ",
        math(String.raw`C`),
        " で上に有界である。",
      ]),
      paragraph([
        "Step 3: (1)。単調非減少かつ上に有界な実数列は収束する（",
        math(String.raw`\mathbb{R}`),
        " の連続性、すなわち上に有界な集合が上限をもつことによる）。よって ",
        math(String.raw`E(a):=\lim_{N\to\infty}E_N(a)`),
        " が存在する。",
      ]),
      paragraph([
        "Step 4: (2)。単調非減少な収束列の極限はその上限であるから、すべての ",
        math(String.raw`N`),
        " について ",
        math(String.raw`E_N(a)\le E(a)`),
        "。",
      ]),
      paragraph([
        "Step 5: (3)。(2) より ",
        math(String.raw`R_N(a)=E(a)-E_N(a)\ge 0`),
        " であり、",
        math(String.raw`E_N(a)\to E(a)`),
        " より ",
        math(String.raw`R_N(a)\to 0`),
        "。また ",
        math(String.raw`1\le p\le q`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\sum_{m=p}^{q}\frac{a^m}{m!}
&= E_q(a)-E_{p-1}(a)
&&\bigl(\because\ E_N(a)=\sum_{m=0}^{N}a^m/m! \text{ の差}\bigr)\\
&\le E(a)-E_{p-1}(a)
&&\bigl(\because\ (2)\bigr)\\
&= R_{p-1}(a)
&&\bigl(\because\ R_N(a)=E(a)-E_N(a) \text{ の定義}\bigr)
\end{aligned}`,
      ),
    ],
    conversion: {
      status: "added",
      notes: [
        "原文（Typst）に対応ブロックは無い。exp 級数の収束（labels: exp_converges）と" +
          "可換行列の exp 積公式（labels: theorem_exp_product）の証明が土台として使う" +
          "実数の指数級数の収束と剰余評価を、章の冒頭に置いた。",
        "2026-09-01 の式変形統一で、三本の鎖に行中の \\quad(\\because …) で置かれていた根拠 8 行を、" +
          "他の証明と同じ行末の根拠列（aligned の &&）へ揃えた。内容・式変形・根拠は変えていない。",
      ],
    },
  },
  {
    id: "exp_linear_map_000b_claim_matrix_exp_series_converges",
    kind: "claim",
    origin: { path: "structured-latex/content/003_exp_linear_map.ts", ordinal: 1 },
    title: { text: "行列の exp 級数はノルム収束する" },
    labels: ["matrix_exp_series_converges"],
    statement: [
      paragraph(["行列積は ", ref("mat_mult"), "、実数係数を複素数として使うときの包含は ", ref("inclusion_rr_to_cc"), " による。"]),
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        "、",
        math(String.raw`n \in \mathbb{Z}_{\ge 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(n,K)`),
        " とし、ノルムと収束は ",
        ref("def_matrix_norm"),
        " のものとする。",
        math(String.raw`A^0 := I`),
        "（単位行列）とおき",
      ]),
      displayMath(String.raw`S_N(A) := \sum_{m=0}^{N}\frac{1}{m!}A^m \in \mathrm{Mat}(n,K)`),
      paragraph(["とおくと、次が成り立つ。"]),
      list([
        [
          "(1) ",
          math(String.raw`\sum_{m=0}^{\infty}\frac{1}{m!}A^m := \lim_{N\to\infty}S_N(A)`),
          " は ",
          math(String.raw`\mathrm{Mat}(n,K)`),
          " において存在する。",
        ],
        [
          "(2) ",
          math(String.raw`M_A := \|I\| + E(\|A\|)`),
          "（",
          math(String.raw`E`),
          " は ",
          ref("real_exp_series_converges"),
          " の極限）とおくと、すべての ",
          math(String.raw`N`),
          " について ",
          math(String.raw`\|S_N(A)\| \le M_A`),
          " であり、",
          math(String.raw`\left\|\sum_{m=0}^{\infty}\frac{1}{m!}A^m\right\| \le M_A`),
          "。",
        ],
      ]),
    ],
    proof: [
      paragraph([
        "Step 1: ",
        math(String.raw`m\ge 1`),
        " について ",
        math(String.raw`\|A^m\|\le\|A\|^m`),
        "。",
        math(String.raw`m`),
        " に関する帰納法で示す。",
        math(String.raw`m=1`),
        " のときは等号。",
        math(String.raw`m`),
        " で成り立つとすると ",
        ref("matrix_norm_submultiplicativity"),
        " より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\|A^{m+1}\|
&= \|A^m A\|
&&\bigl(\because\ A^{m+1}=A^m A\bigr) \\
&\le \|A^m\|\cdot\|A\|
&&\bigl(\because\ \text{ノルムの劣乗法性}\bigr) \\
&\le \|A\|^m\cdot\|A\|
&&\bigl(\because\ \text{帰納法の仮定}\bigr) \\
&= \|A\|^{m+1}
&&\bigl(\because\ \text{冪の定義}\bigr)
\end{aligned}`,
      ),
      paragraph([
        "Step 2: 実数級数 ",
        math(String.raw`\sum_{m=0}^{\infty}\left\|\frac{1}{m!}A^m\right\|`),
        " の収束。",
        ref("matrix_norm_triangle_inequality"),
        " (2) より ",
        math(String.raw`\left\|\frac{1}{m!}A^m\right\|=\frac{1}{m!}\|A^m\|`),
        "（",
        math(String.raw`1/m!>0`),
        " なので ",
        math(String.raw`|1/m!|=1/m!`),
        "）であるから、Step 1 より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\sum_{m=0}^{N}\left\|\frac{1}{m!}A^m\right\|
&= \|I\| + \sum_{m=1}^{N}\frac{\|A^m\|}{m!}
&&\bigl(\because\ m=0 \text{ の項は } \|A^0\|=\|I\| \text{、他の項は上の等式}\bigr) \\
&\le \|I\| + \sum_{m=1}^{N}\frac{\|A\|^m}{m!}
&&\bigl(\because\ \text{Step 1}\bigr) \\
&= \|I\| + \bigl(E_N(\|A\|) - 1\bigr)
&&\bigl(\because\ \blkref{real_exp_series_converges}\ \text{の}\ E_N(a)\ \text{の定義}\ (a \to \|A\| \in \mathbb{R}_{\ge 0},\ \blkref{def_matrix_norm})\ \text{で}\ m=0\ \text{の項は}\ \|A\|^0/0! = 1\ (\blkref{def_factorial}\ \text{の}\ 0! := 1)\text{。}N=0\ \text{では左の和は空の和}\ 0\ \text{で}\ E_0(\|A\|)-1=0\bigr) \\
&\le \|I\| + E_N(\|A\|)
&&\bigl(\because\ 1 \ge 0\ \text{より}\ E_N(\|A\|) - 1 \le E_N(\|A\|)\bigr) \\
&\le \|I\| + E(\|A\|)
&&\bigl(\because\ \blkref{real_exp_series_converges}\ (2)\ (a \to \|A\|)\bigr) \\
&= M_A
&&\bigl(\because\ M_A \text{ の定義}\bigr)
\end{aligned}`,
      ),
      paragraph([
        "この実数級数は非負項なので部分和は単調非減少であり、いま ",
        math(String.raw`M_A`),
        " で上に有界であるから収束する（",
        math(String.raw`\mathbb{R}`),
        " の連続性）。",
      ]),
      paragraph([
        "Step 3: (1)。Step 2 と ",
        ref("matrix_completeness"),
        " (2)（絶対収束判定）より ",
        math(String.raw`\sum_{m=0}^{\infty}\frac{1}{m!}A^m`),
        " は ",
        math(String.raw`\mathrm{Mat}(n,K)`),
        " において収束する。",
      ]),
      paragraph([
        "Step 4: (2)。有限和については",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\|S_N(A)\|
&\le \sum_{m=0}^{N}\left\|\frac{1}{m!}A^m\right\|
&&\bigl(\because\ \blkref{matrix_norm_triangle_inequality}\ (3)\ \text{を繰り返し用いる}\bigr) \\
&\le M_A
&&\bigl(\because\ \text{Step 2 の評価}\bigr)
\end{aligned}`,
      ),
      paragraph(["である。無限和については"]),
      displayMath(
        String.raw`\begin{aligned}
\left\|\sum_{m=0}^{\infty}\frac{1}{m!}A^m\right\|
&\le \sum_{m=0}^{\infty}\left\|\frac{1}{m!}A^m\right\|
&&\bigl(\because\ \blkref{matrix_completeness}\ (2)\ \text{の後半}\bigr) \\
&\le M_A
&&\bigl(\because\ \text{Step 2 の評価}\bigr)
\end{aligned}`,
      ),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "原文（Typst）に対応ブロックは無い。原文の exp 級数の収束（labels: exp_converges）は" +
          "「各点収束」だけを主張しているが、可換行列の exp 積公式（labels: theorem_exp_product）の証明は" +
          "Mat(n,K) におけるノルム収束を必要とするため、独立した主張として切り出した。",
        "2026-09-01 の式変形統一で、四本の鎖に行中の \\quad (\\because …) で置かれていた根拠 12 行を、" +
          "他の証明と同じ行末の根拠列（aligned の &&）へ揃えた。内容・式変形・根拠は変えていない。",
        "2026-11-17（Lean の通しの証明のゴールラインの確認）: 式変形の後に置いていた、引いたブロックを挙げる段落を削り、その行の (∵ …) で名前だけで書いていた根拠を \\blkref{<ラベル>} に替えた（docs/context/証明の書き方.md の「根拠は式変形の各行から引く。証明の末尾に参照の一覧を置かない」）。式・鎖の両端・段数は不変。",
        "2026-11-18（Lean の通しの証明のゴールラインの確認）: Step 2 の鎖の行 ‖I‖ + Σ_{m=1}^{N}‖A‖^m/m! ≤ ‖I‖ + E(‖A‖) は、real_exp_series_converges (2) が与える E_N(a) ≤ E(a) の左辺が m = 0 の項 1 を含むのに、その項を抜いた和を抑えるのに要る「1 ≥ 0 を落とす」段を書いていなかった。行を 3 段に割った。1 段目で Σ_{m=1}^{N}‖A‖^m/m! を E_N の定義（a → ‖A‖。‖A‖ ∈ ℝ_{≥0} は def_matrix_norm）で E_N(‖A‖) − 1 と書き（N = 0 では左の和は空の和 0 で E_0(‖A‖) − 1 = 0）、2 段目で 1 ≥ 0 より E_N(‖A‖) − 1 ≤ E_N(‖A‖)、3 段目で (2) により E_N(‖A‖) ≤ E(‖A‖) とした（鎖の両端は不変）。",
      ],
    },
  },
  {
    id: "exp_linear_map_001_theorem_exp_series_pointwise_converges",
    kind: "theorem",
    standing: "mainTheorem",
    origin: {
      path: "_old/typst/parts/003_線型写像のexp/000_theorem_線型写像のexpの級数が各点収束すること.typ",
      ordinal: 1,
    },
    title: { text: "exp 級数の各点収束（数ベクトルへの作用・成分・行列への線型写像）" },
    labels: ["exp_converges"],
    statement: [
      paragraph(["行列と数ベクトルの積は ", ref("mat_mult"), "、非負実数の平方根は ", ref("definition_of_sqrt_r_positive"), "、実数係数の複素数への包含は ", ref("inclusion_rr_to_cc"), " による。"]),
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        "、",
        math(String.raw`n \in \mathbb{Z}_{\ge 1}`),
        " とし、ノルムと収束は ",
        ref("def_matrix_norm"),
        " のものとする。",
      ]),
      paragraph([
        "(1) ",
        math(String.raw`A \in \mathrm{Mat}(n,K)`),
        " とし、",
      ]),
      displayMath(
        String.raw`S_N := \sum_{m=0}^{N}\frac{1}{m!}A^m \in \mathrm{Mat}(n,K), \qquad
S := \sum_{m=0}^{\infty}\frac{1}{m!}A^m \in \mathrm{Mat}(n,K)`,
      ),
      paragraph([
        "とおく（",
        math(String.raw`S`),
        " の存在は ",
        ref("matrix_exp_series_converges"),
        " (1) による）。このとき次が成り立つ。",
      ]),
      list([
        [
          "(1a)（数ベクトルへの作用の各点収束）すべての ",
          math(String.raw`v \in K^n`),
          " について ",
          math(String.raw`S_N v \to S v`),
          " が ",
          math(String.raw`K^n`),
          " において成り立つ。",
        ],
        [
          "(1b)（成分ごとの収束）すべての ",
          math(String.raw`i, j \in \{1,\dots,n\}`),
          " について ",
          math(String.raw`(S_N)_{ij} \to S_{ij}`),
          "、すなわち ",
          math(String.raw`\left|(S_N)_{ij}-S_{ij}\right| \to 0`),
          "。",
        ],
      ]),
      paragraph([
        "(2) ",
        math(String.raw`\Phi : \mathrm{Mat}(n,K) \to \mathrm{Mat}(n,K)`),
        " を ",
        math(String.raw`K`),
        "-線型写像とする。すなわち ",
        math(String.raw`Y, Z \in \mathrm{Mat}(n,K)`),
        "、",
        math(String.raw`c \in K`),
        " について ",
        math(String.raw`\Phi(Y+Z)=\Phi(Y)+\Phi(Z)`),
        " かつ ",
        math(String.raw`\Phi(cY)=c\,\Phi(Y)`),
        " が成り立つとする。",
        math(String.raw`k, l \in \{1,\dots,n\}`),
        " について行列単位 ",
        math(String.raw`E^{(k,l)} \in \mathrm{Mat}(n,K)`),
        " を",
      ]),
      displayMath(
        String.raw`\left(E^{(k,l)}\right)_{ij} :=
\begin{cases} 1 & ((i,j)=(k,l)) \\ 0 & (\text{それ以外}) \end{cases}`,
      ),
      paragraph([" で定め、"]),
      displayMath(
        String.raw`c_{\Phi} := \sqrt{\sum_{k=1}^{n}\sum_{l=1}^{n}\left\|\Phi\!\left(E^{(k,l)}\right)\right\|^2}^{\,(\mathbb{R}_{\ge 0})}
\in \mathbb{R}_{\ge 0}`,
      ),
      paragraph([
        " とおく。また ",
        math(String.raw`\Phi^0 := \mathrm{id}_{\mathrm{Mat}(n,K)}`),
        "、",
        math(String.raw`\Phi^{m+1} := \Phi \circ \Phi^{m}`),
        "（",
        math(String.raw`m \in \mathbb{Z}_{\ge 0}`),
        "）とおく。このとき次が成り立つ。",
      ]),
      list([
        [
          "(2a) すべての ",
          math(String.raw`Y \in \mathrm{Mat}(n,K)`),
          " について ",
          math(String.raw`\|\Phi(Y)\| \le c_{\Phi}\,\|Y\|`),
          "。",
        ],
        [
          "(2b) すべての ",
          math(String.raw`m \in \mathbb{Z}_{\ge 0}`),
          " について ",
          math(String.raw`\Phi^m`),
          " は ",
          math(String.raw`K`),
          "-線型であり、",
          math(String.raw`\|\Phi^m(Y)\| \le c_{\Phi}^{\,m}\,\|Y\|`),
          "（",
          math(String.raw`c_{\Phi}^{\,0}:=1`),
          "）。",
        ],
        [
          "(2c)（各点収束）すべての ",
          math(String.raw`Y \in \mathrm{Mat}(n,K)`),
          " について、部分和 ",
          math(String.raw`T_N(Y) := \sum_{m=0}^{N}\frac{1}{m!}\Phi^m(Y)`),
          " は ",
          math(String.raw`\mathrm{Mat}(n,K)`),
          " において収束する。その極限を ",
          math(String.raw`T(Y) := \sum_{m=0}^{\infty}\frac{1}{m!}\Phi^m(Y)`),
          " と書く。",
        ],
        [
          "(2d) ",
          math(String.raw`T : \mathrm{Mat}(n,K) \to \mathrm{Mat}(n,K)`),
          " は ",
          math(String.raw`K`),
          "-線型写像である。",
        ],
      ]),
    ],
    proof: [
      paragraph([
        "以下、",
        math(String.raw`\|\cdot\|`),
        " と収束は ",
        ref("def_matrix_norm"),
        " のもの（",
        math(String.raw`K^n`),
        " と ",
        math(String.raw`\mathrm{Mat}(n,K)`),
        " の成分の平方和の平方根）である。",
      ]),
      paragraph([
        "Step 1: 成分の絶対値はノルム以下である。",
        math(String.raw`B=(b_{ij})\in\mathrm{Mat}(n,K)`),
        " と ",
        math(String.raw`i,j\in\{1,\dots,n\}`),
        " について、",
        ref("def_matrix_norm"),
        " の定義に現れる平方和は非負項の有限和であり ",
        math(String.raw`|b_{ij}|^2`),
        " はその項の 1 つであるから",
      ]),
      displayMath(
        String.raw`\begin{aligned}
|b_{ij}|^2
&\le \sum_{k=1}^{n}\sum_{l=1}^{n}|b_{kl}|^2
&&(\because\ \text{非負項の有限和は各項以上である})\\
&= \|B\|^2
&&(\because\ \text{ノルムの定義と}\ \left(\sqrt{a}^{(\mathbb{R}_{\ge 0})}\right)^2=a)
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`|b_{ij}|\ge 0`),
        " かつ ",
        math(String.raw`\|B\|\ge 0`),
        " であるから ",
        ref("matrix_norm_triangle_inequality"),
        " の Step 0（非負実数の平方の単調性）より",
      ]),
      displayMath(String.raw`|b_{ij}| \le \|B\| \qquad (i,j\in\{1,\dots,n\})`),
      paragraph([
        "Step 2: (1b)。",
        ref("matrix_exp_series_converges"),
        " (1) と ",
        ref("def_matrix_norm"),
        " の収束の定義より ",
        math(String.raw`\|S_N-S\|\to 0`),
        "。行列の差は成分ごとの差であるから ",
        math(String.raw`(S_N-S)_{ij}=(S_N)_{ij}-S_{ij}`),
        " であり、Step 1 を ",
        math(String.raw`B=S_N-S`),
        " に適用して",
      ]),
      displayMath(
        String.raw`\begin{aligned}
0
&\le \left|(S_N)_{ij}-S_{ij}\right|
&&(\because\ \text{絶対値は非負である})\\
&= \left|(S_N-S)_{ij}\right|
&&(\because\ \text{行列の差は成分ごとの差である})\\
&\le \|S_N-S\|
&&(\because\ \text{Step 1 を}\ B=S_N-S\ \text{に適用する})
\end{aligned}`,
      ),
      paragraph([
        "右辺は ",
        math(String.raw`0`),
        " に収束するから ",
        math(String.raw`\left|(S_N)_{ij}-S_{ij}\right|\to 0`),
        "。",
      ]),
      paragraph([
        "Step 3: (1a)。",
        math(String.raw`v\in K^n`),
        " を固定する。行列と数ベクトルの積は分配律を満たすから ",
        math(String.raw`S_Nv-Sv=(S_N-S)v`),
        " であり、",
        ref("matrix_norm_vector_bound"),
        " より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
0
&\le \|S_Nv-Sv\|
&&(\because\ \text{ノルムは非負である})\\
&= \|(S_N-S)v\|
&&(\because\ \text{行列と数ベクトルの積の分配律})\\
&\le \|S_N-S\|\cdot\|v\|
&&(\because\ \text{行列のノルムによる数ベクトルの評価})
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`\|v\|`),
        " は ",
        math(String.raw`N`),
        " によらない非負定数であり、Step 2 より ",
        math(String.raw`\|S_N-S\|\to 0`),
        " であるから右辺は ",
        math(String.raw`0`),
        " に収束する。よって ",
        math(String.raw`\|S_Nv-Sv\|\to 0`),
        " すなわち ",
        math(String.raw`S_Nv\to Sv`),
        "。",
      ]),
      paragraph([
        "Step 4: 行列単位による展開。",
        math(String.raw`Y=(y_{kl})\in\mathrm{Mat}(n,K)`),
        " について",
      ]),
      displayMath(
        String.raw`Y=\sum_{k=1}^{n}\sum_{l=1}^{n}y_{kl}E^{(k,l)}`,
      ),
      paragraph([
        "が成り立つ。",
        math(String.raw`i, j \in \{1,\dots,n\}`),
        " を固定し、右辺の ",
        math(String.raw`(i,j)`),
        " 成分を求める。準備として、",
        math(String.raw`k, l \in \{1,\dots,n\}`),
        " について ",
        math(String.raw`t_{kl} := y_{kl}\left(E^{(k,l)}\right)_{ij} \in K`),
        " と置く。",
        math(String.raw`(k,l) \neq (i,j)`),
        " なら",
      ]),
      displayMath(String.raw`\begin{aligned}
t_{kl}
&= y_{kl}\left(E^{(k,l)}\right)_{ij}
&&\bigl(\because\ \text{上の}\ t_{kl}\ \text{の置き方}\bigr)\\
&= y_{kl}\cdot 0
&&\bigl(\because\ E^{(k,l)}\ \text{の定義の}\ (i,j) \neq (k,l)\ \text{の場合}\bigr)\\
&= 0
&&\bigl(\because\ K = \mathbb{R}\ \text{なら}\ \blkref{real_times_zero_is_zero}\ (x \to y_{kl})\text{、}K = \mathbb{C}\ \text{なら}\ \blkref{complex_times_zero_is_zero}\ (z \to y_{kl})\bigr)
\end{aligned}`),
      paragraph(["であり、"]),
      displayMath(String.raw`\begin{aligned}
t_{ij}
&= y_{ij}\left(E^{(i,j)}\right)_{ij}
&&\bigl(\because\ \text{上の}\ t_{kl}\ \text{の置き方}\ (k \to i,\ l \to j)\bigr)\\
&= y_{ij}\cdot 1
&&\bigl(\because\ E^{(i,j)}\ \text{の定義の}\ (i,j) = (k,l)\ \text{の場合}\ (k \to i,\ l \to j)\bigr)\\
&= y_{ij}
&&\bigl(\because\ K = \mathbb{R}\ \text{なら}\ 1\ \text{は}\ \mathbb{R}\ \text{の乗法の単位元}\ x\cdot 1 = x\ (x \to y_{ij})\ \text{（}\blkref{set_and_algebra_notation}\text{）、}K = \mathbb{C}\ \text{なら}\ \blkref{complex_numbers_form_a_field}\ \text{の積の単位元}\ (z \cdot 1_{\mathbb{C}} = z,\ z \to y_{ij})\bigr)
\end{aligned}`),
      paragraph([
        "である。さらに ",
        math(String.raw`k \in \{1,\dots,n\}`),
        " について ",
        math(String.raw`s_k := \sum_{l=1}^{n} t_{kl} \in K`),
        " と置く。",
        math(String.raw`k \neq i`),
        " なら、すべての ",
        math(String.raw`l`),
        " で ",
        math(String.raw`(k,l) \neq (i,j)`),
        " なので",
      ]),
      displayMath(String.raw`\begin{aligned}
s_k
&= \sum_{l=1}^{n} t_{kl}
&&\bigl(\because\ \text{上の}\ s_k\ \text{の置き方}\bigr)\\
&= \sum_{l=1}^{n} 0
&&\bigl(\because\ \text{上の}\ (k,l) \neq (i,j)\ \text{の}\ t_{kl}\ \text{の鎖を各項へ}\bigr)\\
&= 0
&&\bigl(\because\ K = \mathbb{R}\ \text{なら}\ 0\ \text{の有限和は}\ 0\text{、}K = \mathbb{C}\ \text{なら}\ \blkref{finite_sum_of_complex_zeros}\ (m \to n)\bigr)
\end{aligned}`),
      paragraph(["であり、"]),
      displayMath(String.raw`\begin{aligned}
s_i
&= \sum_{l=1}^{n} t_{il}
&&\bigl(\because\ \text{上の}\ s_k\ \text{の置き方}\ (k \to i)\bigr)\\
&= t_{ij}
&&\bigl(\because\ l \neq j\ \text{なら}\ (i,l) \neq (i,j)\ \text{なので上の鎖より}\ t_{il} = 0\text{。}K = \mathbb{R}\ \text{なら一つの項のほかが}\ 0\ \text{の有限和はその項、}K = \mathbb{C}\ \text{なら}\ \blkref{finite_sum_with_single_nonzero_term}\ (\text{主張の}\ m \to n,\ \text{和の添字}\ j \to l,\ z_l \to t_{il},\ \text{主張の}\ n \to j)\bigr)\\
&= y_{ij}
&&\bigl(\because\ \text{上の}\ t_{ij}\ \text{の鎖}\bigr)
\end{aligned}`),
      paragraph(["である。したがって"]),
      displayMath(String.raw`\begin{aligned}
\Bigl(\sum_{k=1}^{n}\sum_{l=1}^{n}y_{kl}E^{(k,l)}\Bigr)_{ij}
&= \sum_{k=1}^{n}\Bigl(\sum_{l=1}^{n}y_{kl}E^{(k,l)}\Bigr)_{ij}
&&\bigl(\because\ K = \mathbb{R}\ \text{なら行列の有限和の成分は成分の有限和、}K = \mathbb{C}\ \text{なら}\ \blkref{finite_sum_of_matrices_entrywise}\ (\text{主張の}\ m, n, r \to n,\ \text{和の添字}\ j \to k,\ X_k \to \textstyle\sum_{l=1}^{n}y_{kl}E^{(k,l)},\ \text{成分の}\ (i,k) \to (i,j))\bigr)\\
&= \sum_{k=1}^{n}\sum_{l=1}^{n}\left(y_{kl}E^{(k,l)}\right)_{ij}
&&\bigl(\because\ K = \mathbb{R}\ \text{なら行列の有限和の成分は成分の有限和、}K = \mathbb{C}\ \text{なら}\ \blkref{finite_sum_of_matrices_entrywise}\ (\text{主張の}\ m, n, r \to n,\ \text{和の添字}\ j \to l,\ X_l \to y_{kl}E^{(k,l)},\ \text{成分の}\ (i,k) \to (i,j))\ \text{を各}\ k\ \text{の項へ}\bigr)\\
&= \sum_{k=1}^{n}\sum_{l=1}^{n}y_{kl}\left(E^{(k,l)}\right)_{ij}
&&\bigl(\because\ K = \mathbb{R}\ \text{なら行列のスカラー倍は成分ごと、}K = \mathbb{C}\ \text{なら}\ \blkref{def_matrix_scalar_multiple}\ (a \to y_{kl},\ A \to E^{(k,l)})\ \text{を各項へ}\bigr)\\
&= \sum_{k=1}^{n}\sum_{l=1}^{n}t_{kl}
&&\bigl(\because\ \text{上の}\ t_{kl}\ \text{の置き方}\bigr)\\
&= \sum_{k=1}^{n}s_k
&&\bigl(\because\ \text{上の}\ s_k\ \text{の置き方}\bigr)\\
&= s_i
&&\bigl(\because\ k \neq i\ \text{なら上の鎖より}\ s_k = 0\text{。}K = \mathbb{R}\ \text{なら一つの項のほかが}\ 0\ \text{の有限和はその項、}K = \mathbb{C}\ \text{なら}\ \blkref{finite_sum_with_single_nonzero_term}\ (\text{主張の}\ m \to n,\ \text{和の添字}\ j \to k,\ z_k \to s_k,\ \text{主張の}\ n \to i)\bigr)\\
&= y_{ij}
&&\bigl(\because\ \text{上の}\ s_i\ \text{の鎖}\bigr)\\
&= Y_{ij}
&&\bigl(\because\ Y = (y_{kl})\ \text{の書き方}\bigr)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`(i,j)`),
        " は任意なので、両辺の成分はすべて一致する。",
      ]),
      paragraph([
        "【",
        math(String.raw`|0_K|`),
        " と ",
        math(String.raw`|1_K|`),
        "】",
        math(String.raw`E^{(k,l)}`),
        " の定義の ",
        math(String.raw`0`),
        " と ",
        math(String.raw`1`),
        " は ",
        math(String.raw`K`),
        " の元 ",
        math(String.raw`0_K`),
        "、",
        math(String.raw`1_K`),
        " であり、",
        math(String.raw`|\cdot|`),
        " は ",
        ref("def_matrix_norm"),
        " の絶対値である。",
        math(String.raw`K = \mathbb{R}`),
        " のとき、",
        ref("def_real_absolute_value"),
        " の ",
        math(String.raw`0 \geq 0`),
        "・",
        math(String.raw`1 \geq 0`),
        " の場合より ",
        math(String.raw`|0_{\mathbb{R}}| = 0`),
        "、",
        math(String.raw`|1_{\mathbb{R}}| = 1`),
        " である。",
        math(String.raw`K = \mathbb{C}`),
        " のとき、",
        ref("abs_basic_properties"),
        " (3) の ",
        math(String.raw`z = 0_{\mathbb{C}} \Rightarrow |z| = 0`),
        " の向き（",
        math(String.raw`z \to 0_{\mathbb{C}}`),
        "）より ",
        math(String.raw`|0_{\mathbb{C}}| = 0`),
        " であり、",
      ]),
      displayMath(String.raw`\begin{aligned}
|1_{\mathbb{C}}|
&= |\iota_{\mathbb{R}\to\mathbb{C}}(1_{\mathbb{R}})|
&&\bigl(\because\ 1_{\mathbb{C}}\ \text{は}\ \blkref{inclusion_rr_to_cc}\ \text{の略記}\ (1_{\mathbb{R}})_{\mathbb{C}} = \iota_{\mathbb{R}\to\mathbb{C}}(1_{\mathbb{R}})\bigr)\\
&= |1_{\mathbb{R}}|
&&\bigl(\because\ \blkref{abs_basic_properties}\ (6)\ (x \to 1_{\mathbb{R}})\bigr)\\
&= 1
&&\bigl(\because\ \blkref{def_real_absolute_value}\ \text{の}\ 1 \geq 0\ \text{の場合}\bigr)
\end{aligned}`),
      paragraph([
        "である。どちらの場合も ",
        math(String.raw`|0_K| = 0`),
        "、",
        math(String.raw`|1_K| = 1`),
        " である。",
      ]),
      paragraph([
        "【",
        math(String.raw`E^{(k,l)}`),
        " の成分の絶対値の二乗】",
        math(String.raw`k, l \in \{1,\dots,n\}`),
        " を固定する。",
        math(String.raw`i, j \in \{1,\dots,n\}`),
        "、",
        math(String.raw`(i,j) \neq (k,l)`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\left|\left(E^{(k,l)}\right)_{ij}\right|^2
&= |0_K|^2
&&\bigl(\because\ E^{(k,l)}\ \text{の定義の}\ (i,j) \neq (k,l)\ \text{の場合}\bigr)\\
&= 0^2
&&\bigl(\because\ \text{上の}\ |0_K| = 0\bigr)\\
&= 0 \cdot 0
&&\bigl(\because\ \blkref{square_of_real_number_is_product}\ (r \to 0)\bigr)\\
&= 0
&&\bigl(\because\ \blkref{real_zero_times_is_zero}\ (x \to 0)\bigr)
\end{aligned}`),
      paragraph(["であり、"]),
      displayMath(String.raw`\begin{aligned}
\left|\left(E^{(k,l)}\right)_{kl}\right|^2
&= |1_K|^2
&&\bigl(\because\ E^{(k,l)}\ \text{の定義の}\ (i,j) = (k,l)\ \text{の場合}\bigr)\\
&= 1^2
&&\bigl(\because\ \text{上の}\ |1_K| = 1\bigr)\\
&= 1
&&\bigl(\because\ \blkref{power_of_real_one_is_one}\ (m \to 2)\bigr)
\end{aligned}`),
      paragraph([
        "である。【行ごとの和】",
        math(String.raw`i \in \{1,\dots,n\}`),
        "、",
        math(String.raw`i \neq k`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{n}\left|\left(E^{(k,l)}\right)_{ij}\right|^2
&= 0 + \cdots + 0
&&\bigl(\because\ i \neq k\ \text{なのですべての}\ j\ \text{で}\ (i,j) \neq (k,l)\text{。上の}\ (i,j) \neq (k,l)\ \text{の鎖を各項へ。和は}\ \blkref{def_finite_sum_of_real_numbers}\ \text{の左から順に足したもの。}\ 0\ \text{が}\ n\ \text{個}\bigr)\\
&= 0
&&\bigl(\because\ \mathbb{R}\ \text{で}\ 0 + 0 = 0\ \text{を左から順に}\bigr)
\end{aligned}`),
      paragraph(["であり、"]),
      displayMath(String.raw`\begin{aligned}
\sum_{j=1}^{n}\left|\left(E^{(k,l)}\right)_{kj}\right|^2
&= 0 + \cdots + 0 + \left|\left(E^{(k,l)}\right)_{kl}\right|^2 + 0 + \cdots + 0
&&\bigl(\because\ j \neq l\ \text{なら}\ (k,j) \neq (k,l)\text{。上の}\ (i,j) \neq (k,l)\ \text{の鎖を}\ l\ \text{以外の各項へ。和は}\ \blkref{def_finite_sum_of_real_numbers}\ \text{の左から順に足したもの。}\ \left|\left(E^{(k,l)}\right)_{kl}\right|^2\ \text{の前に}\ 0\ \text{が}\ l-1\ \text{個、後に}\ n-l\ \text{個（}0\ \text{個のときは書かない）}\bigr)\\
&= \left|\left(E^{(k,l)}\right)_{kl}\right|^2
&&\bigl(\because\ \mathbb{R}\ \text{で}\ 0 + a = a\ \text{と}\ a + 0 = a\ (a \in \mathbb{R})\ \text{を左から順に}\bigr)\\
&= 1
&&\bigl(\because\ \text{上の}\ \left|\left(E^{(k,l)}\right)_{kl}\right|^2 = 1\bigr)
\end{aligned}`),
      paragraph(["である。【ノルム】したがって"]),
      displayMath(String.raw`\begin{aligned}
\left\|E^{(k,l)}\right\|
&=\sqrt{\sum_{i=1}^{n}\sum_{j=1}^{n}\left|\left(E^{(k,l)}\right)_{ij}\right|^2}^{\,(\mathbb{R}_{\ge 0})}
&&\bigl(\because\ \blkref{def_matrix_norm}\ (n \to n,\ A \to E^{(k,l)})\bigr)\\
&=\sqrt{0 + \cdots + 0 + \sum_{j=1}^{n}\left|\left(E^{(k,l)}\right)_{kj}\right|^2 + 0 + \cdots + 0}^{\,(\mathbb{R}_{\ge 0})}
&&\bigl(\because\ \text{上の}\ i \neq k\ \text{の行ごとの和を}\ k\ \text{以外の各項へ。外側の和は}\ \blkref{def_finite_sum_of_real_numbers}\ \text{の左から順に足したもの。}\ i = k\ \text{の項の前に}\ 0\ \text{が}\ k-1\ \text{個、後に}\ n-k\ \text{個（}0\ \text{個のときは書かない）}\bigr)\\
&=\sqrt{\sum_{j=1}^{n}\left|\left(E^{(k,l)}\right)_{kj}\right|^2}^{\,(\mathbb{R}_{\ge 0})}
&&\bigl(\because\ \mathbb{R}\ \text{で}\ 0 + a = a\ \text{と}\ a + 0 = a\ (a \in \mathbb{R})\ \text{を左から順に}\bigr)\\
&=\sqrt{1}^{\,(\mathbb{R}_{\ge 0})}
&&\bigl(\because\ \text{上の}\ i = k\ \text{の行の和}\bigr)\\
&=1
&&\left(\because\ \blkref{sqrt_of_real_one_is_one}\right).
\end{aligned}`),
      paragraph([
        "Step 5: (2a)。",
        math(String.raw`\Phi`),
        " の線型性を Step 4 の有限和に繰り返し適用すると（項数に関する帰納法）",
      ]),
      displayMath(
        String.raw`\Phi(Y)=\sum_{k=1}^{n}\sum_{l=1}^{n}y_{kl}\,\Phi\!\left(E^{(k,l)}\right)`,
      ),
      paragraph([
        ref("matrix_norm_triangle_inequality"),
        " (3) を有限個の項に繰り返し用い、続いて同 (2) を用いると",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\|\Phi(Y)\|
&= \left\|\sum_{k=1}^{n}\sum_{l=1}^{n}y_{kl}\,\Phi\!\left(E^{(k,l)}\right)\right\|
&&(\because\ \text{直前の等式})\\
&\le \sum_{k=1}^{n}\sum_{l=1}^{n}\left\|y_{kl}\,\Phi\!\left(E^{(k,l)}\right)\right\|
&&(\because\ \text{三角不等式を有限個の項に繰り返し用いる})\\
&= \sum_{k=1}^{n}\sum_{l=1}^{n}|y_{kl}|\,\left\|\Phi\!\left(E^{(k,l)}\right)\right\|
&&(\because\ \text{スカラー倍のノルム})
\end{aligned}`,
      ),
      paragraph([
        "この二重和に Cauchy--Schwarz の不等式を適用する。全単射",
      ]),
      displayMath(
        String.raw`\sigma : \{1,\dots,n\}^2 \to \{1,\dots,n^2\},
\qquad \sigma(k,l) := (k-1)n+l`,
      ),
      paragraph([
        " により二重和を 1 重の和へ書き換え（有限和の項の並べ替え）、",
        ref("matrix_norm_triangle_inequality"),
        " の Step 4（有限列に対する Cauchy--Schwarz の不等式）を ",
        math(String.raw`u_{\sigma(k,l)}:=|y_{kl}|`),
        "、",
        math(String.raw`v_{\sigma(k,l)}:=\left\|\Phi\!\left(E^{(k,l)}\right)\right\|`),
        " に適用すると",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left(\sum_{k=1}^{n}\sum_{l=1}^{n}|y_{kl}|\,\left\|\Phi\!\left(E^{(k,l)}\right)\right\|\right)^2
&\le\left(\sum_{k=1}^{n}\sum_{l=1}^{n}|y_{kl}|^2\right)
\left(\sum_{k=1}^{n}\sum_{l=1}^{n}\left\|\Phi\!\left(E^{(k,l)}\right)\right\|^2\right)
&&(\because\ \text{有限列に対する Cauchy--Schwarz の不等式})\\
&=\|Y\|^2\,c_{\Phi}^2
&&(\because\ \left(\sqrt{a}^{(\mathbb{R}_{\ge 0})}\right)^2=a\ \text{を両方の和に用いる})\\
&=\left(c_{\Phi}\|Y\|\right)^2
&&(\because\ \text{非負実数の積の平方})
\end{aligned}`,
      ),
      paragraph([
        "左辺の平方の中身 ",
        math(String.raw`\sum_{k,l}|y_{kl}|\,\left\|\Phi\!\left(E^{(k,l)}\right)\right\|`),
        " と ",
        math(String.raw`c_{\Phi}\|Y\|`),
        " はともに非負であるから、",
        ref("matrix_norm_triangle_inequality"),
        " の Step 0 より",
      ]),
      displayMath(
        String.raw`\sum_{k=1}^{n}\sum_{l=1}^{n}|y_{kl}|\,\left\|\Phi\!\left(E^{(k,l)}\right)\right\|
\le c_{\Phi}\|Y\|`,
      ),
      paragraph([
        "以上を合わせて ",
        math(String.raw`\|\Phi(Y)\|\le c_{\Phi}\|Y\|`),
        "。",
      ]),
      paragraph([
        "Step 6: (2b)。",
        math(String.raw`m`),
        " に関する帰納法で示す。",
        math(String.raw`m=0`),
        " のとき ",
        math(String.raw`\Phi^0=\mathrm{id}_{\mathrm{Mat}(n,K)}`),
        " は線型である。ノルムについては",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left\|\Phi^0(Y)\right\|
&=\|Y\|
&&(\because\ \Phi^0=\mathrm{id}_{\mathrm{Mat}(n,K)})\\
&=c_{\Phi}^{\,0}\|Y\|
&&(\because\ \text{非負実数の零乗は }1)
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`m`),
        " で成り立つとすると、",
        math(String.raw`Y,Z\in\mathrm{Mat}(n,K)`),
        "、",
        math(String.raw`c\in K`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\Phi^{m+1}(Y+Z)
&= \Phi\!\left(\Phi^m(Y+Z)\right)
&&(\because\ \Phi^{m+1}=\Phi\circ\Phi^m) \\
&= \Phi\!\left(\Phi^m(Y)+\Phi^m(Z)\right)
&&(\because\ \Phi^m \text{ の線型性}) \\
&= \Phi\!\left(\Phi^m(Y)\right)+\Phi\!\left(\Phi^m(Z)\right)
&&(\because\ \Phi \text{ の線型性}) \\
&= \Phi^{m+1}(Y)+\Phi^{m+1}(Z)
&&(\because\ \Phi^{m+1}=\Phi\circ\Phi^m) \\
\Phi^{m+1}(cY)
&= \Phi\!\left(\Phi^m(cY)\right)
&&(\because\ \Phi^{m+1}=\Phi\circ\Phi^m) \\
&= \Phi\!\left(c\,\Phi^m(Y)\right)
&&(\because\ \Phi^m \text{ の線型性}) \\
&= c\,\Phi\!\left(\Phi^m(Y)\right)
&&(\because\ \Phi \text{ の線型性}) \\
&= c\,\Phi^{m+1}(Y)
&&(\because\ \Phi^{m+1}=\Phi\circ\Phi^m)
\end{aligned}`,
      ),
      paragraph([
        "であるから ",
        math(String.raw`\Phi^{m+1}`),
        " は ",
        math(String.raw`K`),
        "-線型。ノルムについては Step 5 と帰納法の仮定より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left\|\Phi^{m+1}(Y)\right\|
&= \left\|\Phi\!\left(\Phi^m(Y)\right)\right\|
&&(\because\ \Phi^{m+1}=\Phi\circ\Phi^m)\\
&\le c_{\Phi}\left\|\Phi^m(Y)\right\|
&&(\because\ \text{Step 5 を}\ Y=\Phi^m(Y)\ \text{に適用する})\\
&\le c_{\Phi}\cdot c_{\Phi}^{\,m}\|Y\|
&&(\because\ \text{帰納法の仮定と}\ c_{\Phi}\ge 0)\\
&= c_{\Phi}^{\,m+1}\|Y\|
&&(\because\ \text{非負実数の冪の指数法則})
\end{aligned}`,
      ),
      paragraph([
        "Step 7: (2c)。",
        math(String.raw`Y\in\mathrm{Mat}(n,K)`),
        " を固定する。",
        ref("matrix_norm_triangle_inequality"),
        " (2)（",
        math(String.raw`1/m!>0`),
        " なので ",
        math(String.raw`|1/m!|=1/m!`),
        "）と (2b) より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\sum_{m=0}^{N}\left\|\frac{1}{m!}\Phi^m(Y)\right\|
&= \sum_{m=0}^{N}\frac{\left\|\Phi^m(Y)\right\|}{m!}
&&(\because\ \text{スカラー倍のノルムと}\ |1/m!|=1/m!)\\
&\le \|Y\|\sum_{m=0}^{N}\frac{c_{\Phi}^{\,m}}{m!}
&&(\because\ \text{(2b) を各項に適用する})\\
&\le \|Y\|\,E(c_{\Phi})
&&(\because\ \blkref{real_exp_series_converges}\ \text{(2) を}\ a=c_{\Phi}\ \text{に適用し、}\ \|Y\|\ge 0)
\end{aligned}`,
      ),
      paragraph([
        "左辺は非負項の実数級数の部分和なので単調非減少であり、いま ",
        math(String.raw`\|Y\|\,E(c_{\Phi})`),
        " で上に有界であるから収束する（",
        math(String.raw`\mathbb{R}`),
        " の連続性）。よって ",
        ref("matrix_completeness"),
        " (2)（絶対収束判定）より ",
        math(String.raw`\sum_{m=0}^{\infty}\frac{1}{m!}\Phi^m(Y)`),
        " は ",
        math(String.raw`\mathrm{Mat}(n,K)`),
        " において収束する。極限が一意であることは ",
        ref("matrix_norm_triangle_inequality"),
        " (4) による。",
      ]),
      paragraph([
        "Step 8: (2d)。まず ",
        math(String.raw`T_N`),
        " は線型である。実際 (2b) より各 ",
        math(String.raw`\Phi^m`),
        " は線型であり、行列の和とスカラー倍の性質から ",
        math(String.raw`T_N(Y+Z)=T_N(Y)+T_N(Z)`),
        "、",
        math(String.raw`T_N(cY)=c\,T_N(Y)`),
        " が成り立つ（有限和なので項ごとに確かめればよい）。",
      ]),
      paragraph([
        math(String.raw`Y,Z\in\mathrm{Mat}(n,K)`),
        " について、",
        math(String.raw`T_N`),
        " の線型性と ",
        ref("matrix_norm_triangle_inequality"),
        " (3) より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
0
&\le \left\|T_N(Y+Z)-\left(T(Y)+T(Z)\right)\right\|
&&(\because\ \text{ノルムは非負である})\\
&= \left\|\left(T_N(Y)-T(Y)\right)+\left(T_N(Z)-T(Z)\right)\right\|
&&(\because\ T_N\ \text{の線型性})\\
&\le \left\|T_N(Y)-T(Y)\right\|+\left\|T_N(Z)-T(Z)\right\|
&&(\because\ \text{三角不等式})
\end{aligned}`,
      ),
      paragraph([
        "右辺は Step 7（",
        math(String.raw`T_N(Y)\to T(Y)`),
        " と ",
        math(String.raw`T_N(Z)\to T(Z)`),
        "）より ",
        math(String.raw`0`),
        " に収束するから ",
        math(String.raw`T_N(Y+Z)\to T(Y)+T(Z)`),
        "。一方、",
        math(String.raw`T`),
        " の定義より ",
        math(String.raw`T_N(Y+Z)\to T(Y+Z)`),
        " であるから、",
        ref("matrix_norm_triangle_inequality"),
        " (4)（極限の一意性）より ",
        math(String.raw`T(Y+Z)=T(Y)+T(Z)`),
        "。",
      ]),
      paragraph([
        "同様に ",
        math(String.raw`c\in K`),
        " について、",
        math(String.raw`T_N`),
        " の線型性と ",
        ref("matrix_norm_triangle_inequality"),
        " (2) より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
0
&\le \left\|T_N(cY)-c\,T(Y)\right\|
&&(\because\ \text{ノルムは非負である})\\
&= \left\|c\left(T_N(Y)-T(Y)\right)\right\|
&&(\because\ T_N\ \text{の線型性})\\
&= |c|\cdot\left\|T_N(Y)-T(Y)\right\|
&&(\because\ \text{スカラー倍のノルム})
\end{aligned}`,
      ),
      paragraph([
        "であり、右辺は Step 7 より ",
        math(String.raw`0`),
        " に収束する。よって ",
        math(String.raw`T_N(cY)\to c\,T(Y)`),
        " であり、",
        math(String.raw`T_N(cY)\to T(cY)`),
        " と極限の一意性より ",
        math(String.raw`T(cY)=c\,T(Y)`),
        "。したがって ",
        math(String.raw`T`),
        " は ",
        math(String.raw`K`),
        "-線型写像である。",
      ]),
    ],
    conversion: {
      status: "converted",
      notes: [
        "原文は「有限次元行列表現に帰着し、各成分が絶対収束する（証明略）」として TODO を置いていた。" +
          "ここでは原文の道筋（行列への帰着、絶対収束）を保ったまま証明を完成させた。" +
          "行列側のノルム収束は別ブロック（labels: matrix_exp_series_converges）に切り出している。",
        "原文の「各成分は絶対収束する」を、Mat(n,K) におけるノルムでの絶対収束" +
          "（labels: matrix_completeness の絶対収束判定）と、成分ごとの評価 |b_ij| <= ||B||（Step 1）" +
          "として実装した。",
        "この主張は以前、体 K 上の抽象的な有限次元ノルム線型空間 V とその自己準同型 X : V -> V " +
          "について述べており、証明で基底の存在・座標写像 c : V -> K^d・線型同型・dim_K V を使っていた。" +
          "README 4 節（主張は複素行列について具体的に述べる。一般論へ持ち上げない）と " +
          "README 3 節 4（未定義の概念を残さない。本文には「ノルム線型空間」の定義が無かった）に反するため、" +
          "本文で実際に必要な 2 つの形（(1) Mat(n,K) の行列が K^n のベクトルへ作用する場合、" +
          "(2) Mat(n,K) 上の K-線型写像の場合）へ具体的に述べ直した。" +
          "行列単位 E^(k,l) による展開は「基底が存在する」という一般論ではなく、" +
          "行列の成分の定義からその場で確かめられる等式である。" +
          "抽象的な一般化（任意の有限次元ノルム線型空間で同じ結論が成り立つこと）は " +
          "notes/003_exp_abstract_normed_space.ts へ退避した。",
        "2026-09-01 の式変形統一で、Step 6 の線型性の鎖に行中の \\quad (\\because …) で置かれていた" +
          "根拠 8 行を、他の証明と同じ行末の根拠列（aligned の &&）へ揃えた。内容・式変形・根拠は変えていない。",
        "2026-11-08（Lean の通しの証明のゴールラインの確認）: Step 4 の ‖E^{(k,l)}‖ の鎖の 1 行目「√1（行列ノルムの定義と E^{(k,l)} の成分の定義）」（ノルムの定義・成分の値・|0_K| = 0 と |1_K| = 1（K = ℝ・ℂ の場合分け）・0 の項を二重の和から落とすことを 1 行で使っていた）を、|0_K|・|1_K| の準備（K = ℂ の |0_C| は abs_basic_properties (3)、|1_C| は 3 行の鎖）、成分の絶対値の二乗の 2 本の鎖、行ごとの和の 2 本の鎖、ノルムの 5 行の鎖に割った（trace_power_upper_bound の【e_k のノルム】と同じ書き方。値と主張は不変）。",
        "2026-11-08（Lean の通しの証明のゴールラインの確認）: Step 4 の ‖E^{(k,l)}‖ の鎖の最後の行の根拠「ℝ_{≥0} における 1 の非負平方根」を sqrt_of_real_one_is_one の参照にした。値と主張は不変。",
        "2026-11-14（Lean の通しの証明のゴールラインの確認）: Step 4 の成分の絶対値の二乗の鎖（(i,j) ≠ (k,l) の側）の最後の行 0·0 = 0 の根拠が名前だけの「ℝ で 0·x = 0（ℝ は体）の x → 0」だった（0 を掛けると 0 になることは体の公理に含まれない）ので、real_zero_times_is_zero（x → 0）の参照に替えた（式は不変）。",
        "2026-11-15（Lean の通しの証明のゴールラインの確認）: Step 4 の地の文の y_{kl}·0 = 0（K の元に右から 0 を掛ける）に根拠が無かったので、K = ℝ なら real_times_zero_is_zero（x → y_{kl}）、K = ℂ なら complex_times_zero_is_zero（z → y_{kl}）の参照を添えた（式は不変）。Lean の具体版は無い。数値検証: sagemath/check/145_exp_converges/check_03_matrix_unit_zero_entry.sage。",
        "2026-11-15（Lean の通しの証明のゴールラインの確認）: Step 4 の行列単位による展開の (i,j) 成分の議論が地の文の式変形のままで、y_{ij}·1 = y_{ij} と 0 の項を和から落とす段に根拠が無かったので、t_{kl} := y_{kl}(E^{(k,l)})_{ij}・s_k := Σ_l t_{kl} を置く準備の鎖（t_{kl} = 0（(k,l) ≠ (i,j)）、t_{ij} = y_{ij}、s_k = 0（k ≠ i）、s_i = y_{ij}）と、右辺の (i,j) 成分から Y_{ij} に着く 8 行の鎖に書き直した（準備の各鎖は置き方を開く行から始める）。K = ℂ の側は finite_sum_of_matrices_entrywise・def_matrix_scalar_multiple・complex_numbers_form_a_field の積の単位元・finite_sum_of_complex_zeros・finite_sum_with_single_nonzero_term の参照、K = ℝ の側は、実数の行列の和・スカラー倍の主張と、一つの項のほかが 0 の実数の有限和の主張が本文に無いので名前のまま（x·1 = x は set_and_algebra_notation）とした。0 の実数の有限和は finite_sum_of_constant_real_number と real_times_zero_is_zero で引けるが、ほかの ℝ の側の行とそろえて名前のままにした。主張と式の両端は不変。Lean の具体版は無い。数値検証: sagemath/check/145_exp_converges/check_04_matrix_unit_expansion_entry_chain.sage。",
        "2026-11-17（Lean の通しの証明のゴールラインの確認）: Step 7 の鎖の後の段落の「（最後の不等号で引いたのは real_exp_series_converges (2) である）」を削り、鎖の最後の行の根拠「非負実数の指数級数の部分和の上界を a = c_Φ に適用し」を \\blkref{real_exp_series_converges} (2) の参照にした（根拠を式変形の行から引く。式・鎖の両端・段数は不変）。",
        "2026-11-17（Lean の通しの証明のゴールラインの確認）: Step 4 の |1_C| の鎖の 1 行目の根拠を、multiplicative_group_of_cc の証明の冒頭の前置き（別の主張の証明の中の文）を経由する書き方から、「1_C は inclusion_rr_to_cc の略記 (1_R)_C = ι_{R→C}(1_R)」の直接の参照に替えた。式・鎖の両端・段数は不変。",
      ],
    },
  },
  {
    id: "exp_linear_map_definition_matrix_power",
    kind: "definition",
    title: { text: "行列の冪" },
    labels: ["def_matrix_power"],
    lean: ["Ising2D.realMatrix_conf_pow_zero_and_succ", "Ising2D.tensorPow_pow_zero_and_succ", "Ising2D.matrix_conf_pow_zero_and_succ", "Ising2D.matrix_fin_pow_zero_and_succ", "Ising2D.realMatrix_fin_pow_zero_and_succ"],
    statement: [
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        "、",
        math(String.raw`n \in \mathbb{Z}_{\ge 1}`),
        " とする。",
        math(String.raw`\mathrm{Mat}(n,K)`),
        " は、",
        math(String.raw`K = \mathbb{C}`),
        " なら ",
        ref("def_complex_matrices"),
        "、",
        math(String.raw`K = \mathbb{R}`),
        " なら ",
        ref("def_real_matrices"),
        " のものとする。行列の積と単位行列 ",
        math(String.raw`I`),
        " は、",
        math(String.raw`K = \mathbb{C}`),
        " なら ",
        ref("mat_mult"),
        " と ",
        ref("def_identity_matrix"),
        "、",
        math(String.raw`K = \mathbb{R}`),
        " なら ",
        ref("def_real_matrix_product"),
        " と ",
        ref("def_real_identity_matrix"),
        " のものとする。",
        math(String.raw`A \in \mathrm{Mat}(n,K)`),
        " と ",
        math(String.raw`m \in \mathbb{Z}_{\geq 0}`),
        " について、冪 ",
        math(String.raw`A^m \in \mathrm{Mat}(n,K)`),
        " を ",
        math(String.raw`m`),
        " についての帰納法で",
      ]),
      displayMath(String.raw`A^0 := I,
\qquad
A^{m+1} := A^m A`),
      paragraph(["と定める。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-26（Lean の点検の直し、状態台帳の行「行列とその演算」の三単位目）: 原文（Typst）に対応ブロックは無い。行列の冪は def_exp (1) の中で exp の定義と一緒に置かれ、冪だけを根拠に引く本文の行（A^0 := I・A^{m+1} := A^mA を当てる行）も def_exp (1) を引いていたので、def_power_of_real_number と同じ形（零乗から始める帰納法）の定義のブロックとして切り出し、冪だけを引く行をこのブロックの参照にした。Lean の具体版は mathlib の Matrix の冪で、K = ℝ・添字 Conf M（本文の Mat(2^M,ℝ)）の場合の一致を Ising2D.realMatrix_conf_pow_zero_and_succ で示す（MathematicalTools/KroneckerProductAndMultiFactorBasis/DefinitionRealMatrixOperationsOverMultiIndices.lean）。",
      ],
    },
  },
  {
    id: "exp_linear_map_002_definition_exp_of_endomorphism",
    kind: "definition",
    origin: {
      path: "_old/typst/parts/003_線型写像のexp/001_definition_有限次元線型空間の自己準同型のexpの定義.typ",
      ordinal: 2,
    },
    title: { text: "exp の定義（行列の場合と、行列への線型写像の場合）" },
    labels: ["def_exp"],
    statement: [
      paragraph([
        "行列の積と単位行列 ",
        math(String.raw`I`),
        " は、",
        math(String.raw`K = \mathbb{C}`),
        " なら ",
        ref("mat_mult"),
        " と ",
        ref("def_identity_matrix"),
        "、",
        math(String.raw`K = \mathbb{R}`),
        " なら ",
        ref("def_real_matrix_product"),
        " と ",
        ref("def_real_identity_matrix"),
        " のものとする。実数係数の複素数への包含は ",
        ref("inclusion_rr_to_cc"),
        " を用いる。階乗 ",
        math(String.raw`m!`),
        " は ",
        ref("def_factorial"),
        " のものとする。",
      ]),
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        "、",
        math(String.raw`n \in \mathbb{Z}_{\ge 1}`),
        " とし、ノルムと収束は ",
        ref("def_matrix_norm"),
        " のものとする。",
      ]),
      paragraph([
        "(1)（行列の exp）",
        math(String.raw`A \in \mathrm{Mat}(n,K)`),
        " について、冪 ",
        math(String.raw`A^m`),
        " を ",
        ref("def_matrix_power"),
        " のものとして",
      ]),
      displayMath(
        String.raw`\exp(A) := \sum_{m=0}^{\infty}\frac{1}{m!}A^m
= \lim_{N\to\infty}\sum_{m=0}^{N}\frac{1}{m!}A^m
\in \mathrm{Mat}(n,K)`,
      ),
      paragraph([
        " と定める。この極限は ",
        ref("matrix_exp_series_converges"),
        " (1) により存在し、",
        ref("matrix_norm_triangle_inequality"),
        " (4) により一意である。これにより写像 ",
        math(String.raw`\exp : \mathrm{Mat}(n,K) \to \mathrm{Mat}(n,K)`),
        " が定まる。",
      ]),
      paragraph([
        "(2)（行列への線型写像の exp）",
        math(String.raw`\Phi : \mathrm{Mat}(n,K) \to \mathrm{Mat}(n,K)`),
        " を ",
        math(String.raw`K`),
        "-線型写像とし、",
        math(String.raw`\Phi^0 := \mathrm{id}_{\mathrm{Mat}(n,K)}`),
        "、",
        math(String.raw`\Phi^{m+1} := \Phi \circ \Phi^{m}`),
        " とおく。写像 ",
        math(String.raw`\exp(\Phi) : \mathrm{Mat}(n,K) \to \mathrm{Mat}(n,K)`),
        " を",
      ]),
      displayMath(
        String.raw`\left(\exp(\Phi)\right)(Y) := \sum_{m=0}^{\infty}\frac{1}{m!}\Phi^m(Y)
= \lim_{N\to\infty}\sum_{m=0}^{N}\frac{1}{m!}\Phi^m(Y)
\qquad (Y \in \mathrm{Mat}(n,K))`,
      ),
      paragraph([
        " で定める。各 ",
        math(String.raw`Y`),
        " についてこの極限が存在すること（各点収束）は ",
        ref("exp_converges"),
        " (2c) により、一意であることは ",
        ref("matrix_norm_triangle_inequality"),
        " (4) による。また ",
        ref("exp_converges"),
        " (2d) より ",
        math(String.raw`\exp(\Phi)`),
        " は ",
        math(String.raw`K`),
        "-線型写像である。",
      ]),
    ],
    conversion: {
      status: "converted",
      notes: [
        "2026-11-26（Lean の点検の直し、状態台帳の行「行列とその演算」の三単位目）: (1) の冪 A^0 := I、A^{m+1} := A^mA を定義のブロック def_matrix_power へ切り出し、(1) はそれを引く形にした。冒頭の段落の積と単位行列の指定と、exp の定義は変えていない。",
        "2026-11-06（Lean の通しの証明のゴールラインの確認）: K = ℝ の冪の積と単位行列を定めるブロックが無かった（mat_mult・def_identity_matrix は係数が ℂ のものだけ）ので、冒頭の段落で K ごとに def_real_matrix_product・def_real_identity_matrix を引くようにした。K = ℂ の内容は不変。",
        "原文は「有限次元線型空間 V の自己準同型 X ∈ End(V) の exp」として定義していた。" +
          "README 4 節（主張は複素行列について具体的に述べる）に従い、" +
          "本文で exp が実際に適用される 2 つの形だけを具体的に定義した。" +
          "(1) は Mat(n,K) の行列（転送行列の V_1, V_2 は labels: def_end_iso の同一視により " +
          "Mat(2^M,C) の行列として扱われる）、" +
          "(2) は Mat(n,K) 上の K-線型写像（labels: def_ad_X_matrix の ad_X がこれに当たる）である。" +
          "抽象的な有限次元線型空間 V と End(V) は本文から取り除いた。" +
          "採用しなかった一般化は notes/003_exp_abstract_normed_space.ts に記録している。",
      ],
    },
  },
  {
    id: "exp_linear_map_claim_matrix_power_exponent_law",
    kind: "claim",
    title: { tex: String.raw`\text{行列の冪の指数法則 } A^{p+q} = A^pA^q` },
    labels: ["matrix_power_exponent_law"],
    lean: ["Ising2D.matrix_power_exponent_law"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A \in \mathrm{Mat}(n,\mathbb{C})`),
        " とし、冪は ",
        ref("def_matrix_power"),
        " のもの、積は ",
        ref("mat_mult"),
        " のものとする。すべての ",
        math(String.raw`p, q \in \mathbb{Z}_{\geq 0}`),
        " について",
      ]),
      displayMath(String.raw`A^{p+q} = A^pA^q`),
      paragraph(["である。"]),
    ],
    proof: [
      paragraph([
        math(String.raw`p \in \mathbb{Z}_{\geq 0}`),
        " を固定し、",
        math(String.raw`q`),
        " についての帰納法で示す。",
        math(String.raw`q = 0`),
        " のとき",
      ]),
      displayMath(String.raw`\begin{aligned}
A^{p+0}
&= A^p
&&(\because \mathbb{Z}\ \text{で}\ p + 0 = p) \\
&= A^p\,I_{\mathrm{Mat}(n,\mathbb{C})}
&&(\because \blkref{identity_matrix_is_right_unit_of_mat_mult}) \\
&= A^pA^0
&&(\because \blkref{def_matrix_power}\ \text{の}\ A^0 := I)
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`q`),
        " で成り立つとすると",
      ]),
      displayMath(String.raw`\begin{aligned}
A^{p+(q+1)}
&= A^{(p+q)+1}
&&(\because \mathbb{Z}\ \text{の加法の結合律}) \\
&= A^{p+q}A
&&(\because \blkref{def_matrix_power}\ \text{の}\ A^{m+1} := A^mA\ \text{を}\ m = p+q\ \text{に適用}) \\
&= (A^pA^q)A
&&(\because \text{帰納法の仮定}) \\
&= A^p(A^qA)
&&(\because \blkref{mat_mult_associative}) \\
&= A^pA^{q+1}
&&(\because \blkref{def_matrix_power}\ \text{の}\ A^{m+1} := A^mA\ \text{を}\ m = q\ \text{に適用})
\end{aligned}`),
      paragraph([
        "であり、",
        math(String.raw`q+1`),
        " でも成り立つ。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-04: 原文（Typst）に対応ブロックは無い。trace_power_upper_bound の証明が W^{2a} = W^aW^a・W^{2a+1} = W^aWW^a を「冪の指数法則」と名前だけで根拠にしていた。def_exp (1) の冪は A^{m+1} := A^mA の右からの漸化式だけで定まり、指数法則は本文に無かったので足した。数値検証: sagemath/check/matrix_power_exponent_law/。",
      ],
    },
  },
  {
    id: "exp_linear_map_claim_commuting_matrix_commutes_with_exp",
    kind: "claim",
    title: { text: "可換な行列は exp とも可換" },
    labels: ["commuting_matrix_commutes_with_exp"],
    statement: [
      paragraph([
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`A, B \in \mathrm{Mat}(n,\mathbb{C})`),
        " が ",
        math(String.raw`AB = BA`),
        " を満たすとする。積は ",
        ref("mat_mult"),
        "、冪 ",
        math(String.raw`B^p`),
        "（",
        math(String.raw`p \in \mathbb{Z}_{\geq 0}`),
        "）は ",
        ref("def_matrix_power"),
        "、",
        math(String.raw`\exp`),
        " は ",
        ref("def_exp"),
        " (1) による。このとき",
      ]),
      displayMath(String.raw`A\exp(B) = \exp(B)A`),
      paragraph([
        "が成り立つ。証明の極限の段だけが ",
        math(String.raw`\mathbb{R}`),
        " を使う（",
        ref("def_matrix_norm"),
        " の収束が実数列 ",
        math(String.raw`\|\cdot\|`),
        " の ",
        math(String.raw`0`),
        " への収束だからである）。",
      ]),
    ],
    proof: [
      paragraph([
        "準備。",
        math(String.raw`N \in \mathbb{Z}_{\geq 0}`),
        " について部分和を",
      ]),
      displayMath(String.raw`S_N := \sum_{p=0}^{N}\left(\tfrac{1}{p!}\right)_{\mathbb{C}} B^p \in \mathrm{Mat}(n,\mathbb{C})`),
      paragraph([
        "と置く（",
        math(String.raw`\left(\tfrac{1}{p!}\right)_{\mathbb{C}}`),
        " は ",
        ref("inclusion_rr_to_cc"),
        " の略記、和は ",
        ref("def_finite_sum_of_matrices"),
        " を添字 ",
        math(String.raw`p = j-1`),
        " で書いたもの）。",
        ref("def_finite_sum_of_matrices"),
        " より ",
        math(String.raw`S_0 = \left(\tfrac{1}{0!}\right)_{\mathbb{C}}B^0`),
        "、",
        math(String.raw`S_{N+1} = S_N + \left(\tfrac{1}{(N+1)!}\right)_{\mathbb{C}}B^{N+1}`),
        " である。",
        math(String.raw`E := \exp(B)`),
        " と置くと、",
        ref("def_exp"),
        " (1) と ",
        ref("matrix_exp_series_converges"),
        " (1) より ",
        math(String.raw`S_N \to E`),
        "、すなわち実数列 ",
        math(String.raw`\|S_N - E\|`),
        " は ",
        math(String.raw`0`),
        " に収束する（",
        ref("def_matrix_norm"),
        "）。",
      ]),
      paragraph([
        "Step 1（冪との可換性）。すべての ",
        math(String.raw`p \in \mathbb{Z}_{\geq 0}`),
        " について ",
        math(String.raw`AB^p = B^pA`),
        " を ",
        math(String.raw`p`),
        " についての帰納法で示す。",
        math(String.raw`p = 0`),
        " のとき、",
      ]),
      displayMath(String.raw`\begin{aligned}
AB^0
&= AI_{\mathrm{Mat}(n,\mathbb{C})}
&&(\because\ \blkref{def_matrix_power}\ \text{の}\ B^0 := I)\\
&= A
&&(\because\ \blkref{identity_matrix_is_right_unit_of_mat_mult})\\
&= I_{\mathrm{Mat}(n,\mathbb{C})}A
&&(\because\ \blkref{identity_matrix_is_left_unit_of_mat_mult})\\
&= B^0A
&&(\because\ \blkref{def_matrix_power}\ \text{の}\ B^0 := I)
\end{aligned}`),
      paragraph([
        math(String.raw`p`),
        " で成り立つとすると、",
      ]),
      displayMath(String.raw`\begin{aligned}
AB^{p+1}
&= A(B^pB)
&&(\because\ \blkref{def_matrix_power}\ \text{の}\ B^{p+1} := B^pB)\\
&= (AB^p)B
&&(\because\ \blkref{mat_mult_associative})\\
&= (B^pA)B
&&(\because\ \text{帰納法の仮定}\ AB^p = B^pA)\\
&= B^p(AB)
&&(\because\ \blkref{mat_mult_associative})\\
&= B^p(BA)
&&(\because\ \text{仮定}\ AB = BA)\\
&= (B^pB)A
&&(\because\ \blkref{mat_mult_associative})\\
&= B^{p+1}A
&&(\because\ \blkref{def_matrix_power}\ \text{の}\ B^{p+1} := B^pB)
\end{aligned}`),
      paragraph([
        "Step 2（部分和との可換性）。すべての ",
        math(String.raw`N \in \mathbb{Z}_{\geq 0}`),
        " について ",
        math(String.raw`AS_N = S_NA`),
        " を ",
        math(String.raw`N`),
        " についての帰納法で示す。",
        math(String.raw`c_p := \left(\tfrac{1}{p!}\right)_{\mathbb{C}} \in \mathbb{C}`),
        " と書く。",
        math(String.raw`N = 0`),
        " のとき、",
      ]),
      displayMath(String.raw`\begin{aligned}
AS_0
&= A(c_0B^0)
&&(\because\ \text{準備の}\ S_0 = c_0B^0)\\
&= c_0(AB^0)
&&(\because\ \blkref{scalar_multiple_factors_out_of_right_factor})\\
&= c_0(B^0A)
&&(\because\ \text{Step 1 の}\ p = 0)\\
&= (c_0B^0)A
&&(\because\ \blkref{scalar_multiple_factors_out_of_left_factor})\\
&= S_0A
&&(\because\ \text{準備の}\ S_0 = c_0B^0)
\end{aligned}`),
      paragraph([
        math(String.raw`N`),
        " で成り立つとすると、",
      ]),
      displayMath(String.raw`\begin{aligned}
AS_{N+1}
&= A\left(S_N + c_{N+1}B^{N+1}\right)
&&(\because\ \text{準備の}\ S_{N+1} = S_N + c_{N+1}B^{N+1})\\
&= AS_N + A\left(c_{N+1}B^{N+1}\right)
&&(\because\ \blkref{mat_mult_distributes_over_sum_in_right_factor})\\
&= S_NA + A\left(c_{N+1}B^{N+1}\right)
&&(\because\ \text{帰納法の仮定}\ AS_N = S_NA)\\
&= S_NA + c_{N+1}\left(AB^{N+1}\right)
&&(\because\ \blkref{scalar_multiple_factors_out_of_right_factor})\\
&= S_NA + c_{N+1}\left(B^{N+1}A\right)
&&(\because\ \text{Step 1 の}\ p = N+1)\\
&= S_NA + \left(c_{N+1}B^{N+1}\right)A
&&(\because\ \blkref{scalar_multiple_factors_out_of_left_factor})\\
&= \left(S_N + c_{N+1}B^{N+1}\right)A
&&(\because\ \blkref{mat_mult_distributes_over_sum_in_left_factor})\\
&= S_{N+1}A
&&(\because\ \text{準備の}\ S_{N+1} = S_N + c_{N+1}B^{N+1})
\end{aligned}`),
      paragraph([
        "Step 3（左からの積の極限）。",
        math(String.raw`AS_N \to AE`),
        " を示す。各 ",
        math(String.raw`N`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
AS_N - AE
&= AS_N + \bigl(-(AE)\bigr)
&&(\because\ \blkref{matrix_difference_is_sum_with_negation})\\
&= AS_N + A(-E)
&&(\because\ \blkref{negation_factors_out_of_right_factor})\\
&= A\bigl(S_N + (-E)\bigr)
&&(\because\ \blkref{mat_mult_distributes_over_sum_in_right_factor})\\
&= A(S_N - E)
&&(\because\ \blkref{matrix_difference_is_sum_with_negation})
\end{aligned}`),
      paragraph([
        "である。",
        math(String.raw`\eta \in \mathbb{R}_{>0}`),
        " を任意に取り、",
        math(String.raw`\eta' := \eta/(\|A\|+1) \in \mathbb{R}_{>0}`),
        " と置く（",
        ref("matrix_norm_triangle_inequality"),
        " (1) より ",
        math(String.raw`\|A\| + 1 \geq 1 > 0`),
        "）。準備の ",
        math(String.raw`\|S_N - E\| \to 0`),
        " より、",
        math(String.raw`N_0 \in \mathbb{Z}_{\geq 0}`),
        " が存在して ",
        math(String.raw`N \geq N_0`),
        " ならば ",
        math(String.raw`\|S_N - E\| < \eta'`),
        " である。このとき ",
        math(String.raw`N \geq N_0`),
        " について",
      ]),
      displayMath(String.raw`\begin{aligned}
\|AS_N - AE\|
&= \|A(S_N - E)\|
&&(\because\ \text{上の鎖})\\
&\leq \|A\|\,\|S_N - E\|
&&(\because\ \blkref{matrix_norm_submultiplicativity})\\
&\leq (\|A\|+1)\,\|S_N - E\|
&&(\because\ \|S_N - E\| \geq 0\ \text{。}\blkref{matrix_norm_triangle_inequality}\ (1))\\
&< (\|A\|+1)\,\eta'
&&(\because\ \|S_N - E\| < \eta'\ \text{と}\ \|A\|+1 > 0)\\
&= \eta
&&(\because\ \eta'\ \text{の定義})
\end{aligned}`),
      paragraph([
        "であるから、実数列 ",
        math(String.raw`\|AS_N - AE\|`),
        " は ",
        math(String.raw`0`),
        " に収束し、",
        math(String.raw`AS_N \to AE`),
        " である（",
        ref("def_matrix_norm"),
        "）。",
      ]),
      paragraph([
        "Step 4（右からの積の極限と結論）。",
        ref("matrix_multiplication_continuity"),
        " を ",
        math(String.raw`A_N \to S_N`),
        "、",
        math(String.raw`A \to E`),
        "、",
        math(String.raw`B \to A`),
        " で引くと ",
        math(String.raw`S_NA \to EA`),
        " である。行列の列 ",
        math(String.raw`C_N := AS_N`),
        " は、Step 3 より ",
        math(String.raw`AE`),
        " に収束し、Step 2 より ",
        math(String.raw`C_N = S_NA`),
        " だから ",
        math(String.raw`EA`),
        " にも収束する。よって",
      ]),
      displayMath(String.raw`\begin{aligned}
A\exp(B)
&= AE
&&(\because\ E\ \text{の定義})\\
&= EA
&&(\because\ (C_N)\ \text{の二つの極限に}\ \blkref{matrix_norm_triangle_inequality}\ (4)\ \text{の極限の一意性})\\
&= \exp(B)A
&&(\because\ E\ \text{の定義})
\end{aligned}`),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-02（全証明の SageMath 検算 epsilon_commutes_with_transfer_matrices）: 原文（Typst）に対応ブロックは無い。ε と転送行列の可換性の証明が、可換なら冪・部分和・exp とも可換であることを散文で 4 回使っていたので、一つの主張として切り出した。",
      ],
    },
  },
  {
    id: "exp_linear_map_003_theorem_exp_product_formula_commuting_matrices",
    kind: "theorem",
    standing: "mainTheorem",
    origin: { path: "_old/typst/parts/003_線型写像のexp/002_theorem_可換行列のexpの積公式.typ", ordinal: 3 },
    title: { text: "可換行列の exp 積公式" },
    labels: ["theorem_exp_product"],
    statement: [
      paragraph(["行列積は ", ref("mat_mult"), "、成分の演算は ", ref("complex_numbers_form_a_field"), "、実数係数の包含は ", ref("inclusion_rr_to_cc"), "、非負平方根は ", ref("definition_of_sqrt_r_positive"), " による。二項係数とPascalの関係式は ", ref("ad_binomial"), " の定義と証明の準備で述べたものを使う。"]),
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        "、",
        math(String.raw`n \in \mathbb{Z}_{\geq 1}`),
      ]),
      paragraph([
        math(String.raw`A, B \in \mathrm{Mat}(n, K)`),
        " が ",
        math(String.raw`AB = BA`),
        " を満たすとき、",
      ]),
      displayMath(String.raw`\exp(A)\exp(B) = \exp(A + B)`),
    ],
    proof: [
      paragraph([
        "以下、",
        ref("def_exp"),
        " (1) の ",
        math(String.raw`\exp`),
        " を",
      ]),
      displayMath(
        String.raw`\exp(A)=\sum_{m=0}^{\infty}\frac{1}{m!}A^m \in \mathrm{Mat}(n,K)`,
      ),
      paragraph([
        "（",
        ref("def_matrix_norm"),
        " の意味での収束）として扱う。この級数が収束することは ",
        ref("matrix_exp_series_converges"),
        " による。記号を",
      ]),
      displayMath(
        String.raw`S_N := \sum_{m=0}^{N}\frac{1}{m!}A^m, \qquad
T_N := \sum_{m=0}^{N}\frac{1}{m!}B^m, \qquad
C_N := \sum_{k=0}^{N}\frac{1}{k!}(A+B)^k`,
      ),
      paragraph([
        " と定め、",
        math(String.raw`a:=\|A\|,\ b:=\|B\|\in\mathbb{R}_{\ge 0}`),
        " とおく。",
      ]),
      paragraph([
        "Step 1: ",
        math(String.raw`A`),
        " は ",
        math(String.raw`B`),
        " の冪と可換である。すなわち ",
        math(String.raw`m\in\mathbb{Z}_{\ge 0}`),
        " について ",
        math(String.raw`AB^m=B^mA`),
        "。",
        math(String.raw`m`),
        " に関する帰納法で示す。",
        math(String.raw`m=0`),
        " のときは",
      ]),
      displayMath(
        String.raw`\begin{aligned}
AI
&= A
&&(\because\ I\ \text{は単位行列である})\\
&= IA
&&(\because\ I\ \text{は単位行列である})
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`m`),
        " で成り立つとすると、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
AB^{m+1}
&= (AB^m)B
&&(\because\ B^{m+1}=B^mB\ \text{と積の結合律})\\
&= (B^mA)B
&&(\because\ \text{帰納法の仮定})\\
&= B^m(AB)
&&(\because\ \text{積の結合律})\\
&= B^m(BA)
&&(\because\ AB=BA)\\
&= B^{m+1}A
&&(\because\ \text{積の結合律と}\ B^mB=B^{m+1})
\end{aligned}`,
      ),
      paragraph([
        "Step 2: 二項定理。",
        math(String.raw`k\in\mathbb{Z}_{\ge 0}`),
        " について",
      ]),
      displayMath(
        String.raw`(A+B)^k=\sum_{j=0}^{k}\binom{k}{j}A^jB^{k-j}`,
      ),
      paragraph([
        "を ",
        math(String.raw`k`),
        " に関する帰納法で示す。",
        math(String.raw`k=0`),
        " のときは両辺とも ",
        math(String.raw`I`),
        "。",
        math(String.raw`k`),
        " で成り立つとすると、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(A+B)^{k+1}
&= (A+B)^k(A+B)
&&(\because\ \text{冪の定義})\\
&= \left(\sum_{j=0}^{k}\binom{k}{j}A^jB^{k-j}\right)(A+B)
&&(\because\ \text{帰納法の仮定})\\
&= \sum_{j=0}^{k}\binom{k}{j}A^jB^{k-j}A
 + \sum_{j=0}^{k}\binom{k}{j}A^jB^{k-j}B
&&(\because\ \text{積の分配律})\\
&= \sum_{j=0}^{k}\binom{k}{j}A^{j+1}B^{k-j}
 + \sum_{j=0}^{k}\binom{k}{j}A^{j}B^{k-j+1}
&&(\because\ \text{Step 1 を第 1 和の各項へ当てる})\\
&= \sum_{j=1}^{k+1}\binom{k}{j-1}A^{j}B^{k+1-j}
 + \sum_{j=0}^{k}\binom{k}{j}A^{j}B^{k+1-j}
&&(\because\ \text{第 1 和で}\ j \to j-1\ \text{と添字を付け替えた})\\
&= \sum_{j=0}^{k+1}\left(\binom{k}{j-1}+\binom{k}{j}\right)A^{j}B^{k+1-j}
&&\left(\because\ \binom{k}{-1}:=0,\ \binom{k}{k+1}:=0\ \text{として和をまとめた}\right)\\
&= \sum_{j=0}^{k+1}\binom{k+1}{j}A^{j}B^{k+1-j}
&&(\because\ \text{Pascal の関係式})
\end{aligned}`,
      ),
      paragraph([
        "Step 3: 部分和の書き換え。",
        math(String.raw`\binom{k}{j}\frac{1}{k!}=\frac{1}{j!\,(k-j)!}`),
        " であるから、Step 2 より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
C_N
&= \sum_{k=0}^{N}\frac{1}{k!}\sum_{j=0}^{k}\binom{k}{j}A^jB^{k-j}
&&(\because\ \text{Step 2 を各}\ k\ \text{へ当てる})\\
&= \sum_{k=0}^{N}\sum_{j=0}^{k}\frac{1}{j!\,(k-j)!}A^jB^{k-j}
&&\left(\because\ \binom{k}{j}\frac{1}{k!}=\frac{1}{j!\,(k-j)!}\right)\\
&= \sum_{(j,l)\in D_N}\frac{1}{j!\,l!}A^jB^{l}
&&(\because\ l:=k-j\ \text{と置くと添字は}\ D_N:=\{(j,l)\in\mathbb{Z}_{\ge 0}^2 \mid j+l\le N\}\ \text{を走る})
\end{aligned}`,
      ),
      paragraph(["一方、有限和の積を展開して"]),
      displayMath(
        String.raw`\begin{aligned}
S_NT_N
&= \left(\sum_{j=0}^{N}\frac{1}{j!}A^j\right)\left(\sum_{l=0}^{N}\frac{1}{l!}B^l\right)
&&(\because\ S_N,\ T_N\ \text{の置き方})\\
&= \sum_{(j,l)\in Q_N}\frac{1}{j!\,l!}A^jB^{l}
&&(\because\ \text{積の分配律。添字は}\ Q_N:=\{0,1,\dots,N\}^2\ \text{を走る})
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`(j,l)\in D_N`),
        " ならば ",
        math(String.raw`j\le j+l\le N`),
        " かつ ",
        math(String.raw`l\le N`),
        " であるから ",
        math(String.raw`D_N\subseteq Q_N`),
        "。よって",
      ]),
      displayMath(
        String.raw`S_NT_N-C_N=\sum_{(j,l)\in Q_N\setminus D_N}\frac{1}{j!\,l!}A^jB^{l}`,
      ),
      paragraph([
        "Step 4: 各項のノルム評価。",
        math(String.raw`\|I\|\ge 1`),
        " である（",
        ref("def_matrix_norm"),
        " より ",
        math(String.raw`\|I\|=\sqrt{n}^{\,(\mathbb{R}_{\ge 0})}`),
        " であり ",
        math(String.raw`n\ge 1`),
        "）。",
        ref("matrix_exp_series_converges"),
        " の Step 1 より ",
        math(String.raw`j\ge 1`),
        " で ",
        math(String.raw`\|A^j\|\le a^j`),
        "、",
        math(String.raw`j=0`),
        " では ",
        math(String.raw`\|A^0\|=\|I\|`),
        " であるから、いずれの場合も",
      ]),
      displayMath(String.raw`\|A^j\|\le\|I\|\,a^j \qquad (j\in\mathbb{Z}_{\ge 0})`),
      paragraph([
        math(String.raw`B`),
        " についても同様。よって ",
        ref("matrix_norm_submultiplicativity"),
        " と ",
        ref("matrix_norm_triangle_inequality"),
        " (2) より",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left\|\frac{1}{j!\,l!}A^jB^{l}\right\|
&= \frac{\|A^jB^l\|}{j!\,l!}
&&(\because\ \text{ノルムのスカラー倍についての等式と}\ 1/(j!\,l!)>0)\\
&\le \frac{\|A^j\|\,\|B^l\|}{j!\,l!}
&&(\because\ \text{行列ノルムの劣乗法性と}\ 1/(j!\,l!)>0)\\
&\le \|I\|^2\cdot\frac{a^j}{j!}\cdot\frac{b^l}{l!}
&&(\because\ \|A^j\|\le\|I\|\,a^j\ \text{と}\ \|B^l\|\le\|I\|\,b^l)
\end{aligned}`,
      ),
      paragraph([
        "Step 5: ",
        math(String.raw`\|S_NT_N-C_N\|\to 0`),
        "。まず添字集合を評価する。",
        math(String.raw`(j,l)\in Q_N\setminus D_N`),
        " とすると ",
        math(String.raw`j+l>N`),
        " であるから ",
        math(String.raw`2j>N`),
        " または ",
        math(String.raw`2l>N`),
        " である（もし ",
        math(String.raw`2j\le N`),
        " かつ ",
        math(String.raw`2l\le N`),
        " なら ",
        math(String.raw`j+l\le N`),
        " となり矛盾）。",
        math(String.raw`P_N\in\mathbb{Z}_{\ge 1}`),
        " を ",
        math(String.raw`P_N\ge (N+1)/2`),
        " を満たす最小の整数とすると、整数 ",
        math(String.raw`j`),
        " について ",
        math(String.raw`2j>N`),
        " は ",
        math(String.raw`2j\ge N+1`),
        " すなわち ",
        math(String.raw`j\ge P_N`),
        " と同値であるから",
      ]),
      displayMath(
        String.raw`Q_N\setminus D_N\subseteq
\left(\{P_N,\dots,N\}\times\{0,\dots,N\}\right)
\cup\left(\{0,\dots,N\}\times\{P_N,\dots,N\}\right)`,
      ),
      paragraph([
        "（",
        math(String.raw`P_N>N`),
        " のときは対応する部分は空集合とする。）",
        ref("matrix_norm_triangle_inequality"),
        " (3) を有限個の項に繰り返し用い、Step 4 の評価と、非負項を付け加えても和が増えるだけであることを使うと、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\|S_NT_N-C_N\|
&\le \sum_{(j,l)\in Q_N\setminus D_N}\left\|\frac{1}{j!\,l!}A^jB^{l}\right\|
&&(\because\ \text{三角不等式を有限個の項に繰り返し用いる})\\
&\le \|I\|^2\sum_{(j,l)\in Q_N\setminus D_N}\frac{a^j}{j!}\cdot\frac{b^l}{l!}
&&(\because\ \text{Step 4 を各項へ当てる})\\
&\le \|I\|^2\left(
\left(\sum_{j=P_N}^{N}\frac{a^j}{j!}\right)\left(\sum_{l=0}^{N}\frac{b^l}{l!}\right)
+\left(\sum_{j=0}^{N}\frac{a^j}{j!}\right)\left(\sum_{l=P_N}^{N}\frac{b^l}{l!}\right)
\right)
&&(\because\ \text{上の添字集合の包含と、非負項を付け加えても和は増えるだけであること})\\
&= \|I\|^2\left(
\left(\sum_{j=P_N}^{N}\frac{a^j}{j!}\right)E_N(b)
+E_N(a)\left(\sum_{l=P_N}^{N}\frac{b^l}{l!}\right)
\right)
&&(\because\ \blkref{real_exp_series_converges}\ \text{の}\ E_N(b),\ E_N(a)\ \text{の定義（和の変数}\ m\ \text{を}\ l,\ j\ \text{と書いた）})\\
&\le \|I\|^2\left(R_{P_N-1}(a)\,E_N(b)+E_N(a)\,R_{P_N-1}(b)\right)
&&(\because\ N\ge 1\ \text{なら}\ N\ge (N+1)/2\ \text{と}\ P_N\ \text{の最小性より}\ P_N\le N\ \text{で、}\blkref{real_exp_series_converges}\ \text{(3)}\ (p\to P_N,\ q\to N)\text{。}N=0\ \text{なら}\ P_N\in\mathbb{Z}_{\ge 1}\ \text{と最小性より}\ P_N=1>N\ \text{で和は空の和}\ 0\ \text{なので (3) の}\ R_{P_N-1}\ge 0\text{。掛かる}\ E_N(\cdot)\ \text{は非負の項の和で}\ \ge 0\text{、}\|I\|^2\ge 0)\\
&\le \|I\|^2\left(R_{P_N-1}(a)\,E(b)+E(a)\,R_{P_N-1}(b)\right)
&&(\because\ \blkref{real_exp_series_converges}\ \text{(2) で}\ E_N(\cdot)\le E(\cdot)\ \text{に替える。掛かる因子}\ R_{P_N-1}(\cdot)\ \text{は (3) より}\ \ge 0\text{、}\|I\|^2\ge 0)
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`P_N\ge (N+1)/2`),
        " より ",
        math(String.raw`P_N-1\to\infty`),
        " であり、",
        ref("real_exp_series_converges"),
        " (3) より ",
        math(String.raw`R_{P_N-1}(a)\to 0`),
        "、",
        math(String.raw`R_{P_N-1}(b)\to 0`),
        "。",
        math(String.raw`\|I\|^2,\ E(a),\ E(b)`),
        " は ",
        math(String.raw`N`),
        " によらない定数であるから ",
        math(String.raw`\|S_NT_N-C_N\|\to 0`),
        "。",
      ]),
      paragraph([
        "Step 6: ",
        math(String.raw`S_NT_N\to\exp(A)\exp(B)`),
        "。",
        ref("matrix_norm_triangle_inequality"),
        " (3)、",
        ref("matrix_norm_submultiplicativity"),
        "、および ",
        ref("matrix_exp_series_converges"),
        " (2) の評価 ",
        math(String.raw`\|S_N\|\le M_A`),
        "、",
        math(String.raw`\|\exp(B)\|\le M_B`),
        "（",
        math(String.raw`M_A=\|I\|+E(\|A\|)`),
        "、",
        math(String.raw`M_B=\|I\|+E(\|B\|)`),
        " は ",
        ref("matrix_exp_series_converges"),
        " (2) をそれぞれ ",
        math(String.raw`A`),
        "、",
        math(String.raw`B`),
        " に適用したもの）より、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left\|S_NT_N-\exp(A)\exp(B)\right\|
&\le \left\|S_NT_N-S_N\exp(B)\right\|+\left\|S_N\exp(B)-\exp(A)\exp(B)\right\|
&&(\because\ \text{三角不等式})\\
&= \left\|S_N\left(T_N-\exp(B)\right)\right\|+\left\|\left(S_N-\exp(A)\right)\exp(B)\right\|
&&(\because\ \text{積の分配律})\\
&\le \|S_N\|\cdot\left\|T_N-\exp(B)\right\|+\left\|S_N-\exp(A)\right\|\cdot\|\exp(B)\|
&&(\because\ \text{行列ノルムの劣乗法性を 2 つの項へ当てる})\\
&\le M_A\left\|T_N-\exp(B)\right\|+M_B\left\|S_N-\exp(A)\right\|
&&(\because\ \|S_N\|\le M_A\ \text{と}\ \|\exp(B)\|\le M_B)
\end{aligned}`,
      ),
      paragraph([
        ref("matrix_exp_series_converges"),
        " (1) より ",
        math(String.raw`\|S_N-\exp(A)\|\to 0`),
        "、",
        math(String.raw`\|T_N-\exp(B)\|\to 0`),
        " であるから右辺は ",
        math(String.raw`0`),
        " に収束する。",
      ]),
      paragraph([
        "Step 7: ",
        math(String.raw`C_N\to\exp(A+B)`),
        "。",
        ref("matrix_exp_series_converges"),
        " を行列 ",
        math(String.raw`A+B`),
        " に適用すれば、",
        math(String.raw`C_N`),
        " は ",
        math(String.raw`\exp(A+B)`),
        " の部分和列であるから ",
        math(String.raw`\|C_N-\exp(A+B)\|\to 0`),
        "。",
      ]),
      paragraph([
        "Step 8: 結論。",
        ref("matrix_norm_triangle_inequality"),
        " (3) より各 ",
        math(String.raw`N`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
0
&\le\left\|\exp(A)\exp(B)-\exp(A+B)\right\|
&&(\because\ \text{ノルムは非負実数として定まる})\\
&\le\left\|\exp(A)\exp(B)-S_NT_N\right\|+\left\|S_NT_N-\exp(A+B)\right\|
&&(\because\ \text{三角不等式})\\
&\le\left\|\exp(A)\exp(B)-S_NT_N\right\|
+\left\|S_NT_N-C_N\right\|
+\left\|C_N-\exp(A+B)\right\|
&&(\because\ \text{第 2 項へもう一度三角不等式})
\end{aligned}`,
      ),
      paragraph([
        "右辺は Step 5・Step 6・Step 7 より ",
        math(String.raw`N\to\infty`),
        " で ",
        math(String.raw`0`),
        " に収束する（",
        math(String.raw`\|\exp(A)\exp(B)-S_NT_N\|=\|S_NT_N-\exp(A)\exp(B)\|`),
        " は ",
        ref("matrix_norm_triangle_inequality"),
        " (2) を ",
        math(String.raw`c=-1`),
        " に適用し ",
        math(String.raw`|-1|=1`),
        " を用いて得られる）。左辺は ",
        math(String.raw`N`),
        " によらない非負定数であるから ",
        math(String.raw`\left\|\exp(A)\exp(B)-\exp(A+B)\right\|=0`),
        " であり、",
        ref("matrix_norm_triangle_inequality"),
        " (1) より",
      ]),
      displayMath(String.raw`\begin{aligned}
\exp(A)\exp(B)
&=\exp(A+B)
&&(\because\ \text{直前のノルム零の結論と}\ \blkref{matrix_norm_triangle_inequality}\text{ (1)})
\end{aligned}`),
      paragraph([
        "なお、この証明で用いたのは行列の積・和の計算と ",
        ref("def_matrix_norm"),
        " のノルムに関する評価のみであり、微分は用いていない。",
      ]),
    ],
    conversion: {
      status: "converted",
      notes: [
        "原文の proof は証明の骨格（3 ステップの outline）と結語のみで、詳細計算は原文自体が省いていた。" +
          "ここでは原文の骨格（二項定理・部分和の比較・劣乗法性によるノルム評価）に沿って証明を完成させた。",
        "部分和の差の評価では、実数の指数関数の加法定理 e^a e^b = e^(a+b) を使わずに済むよう、" +
          "j+l>N かつ j,l<=N なら j または l が N/2 より大きいことを用いて剰余の積で抑える経路をとった" +
          "（labels: real_exp_series_converges の剰余評価のみで完結する）。",
        "2026-09-01 の式変形統一で、Step 1 の帰納法の初期値にあった一行三等号 " +
          "AI=A=IA を、単位行列を根拠とする二段の行末根拠つきの鎖へ開いた。" +
          "内容・式変形・根拠・ラベル参照は変えていない。",
        "2026-11-17（Lean の通しの証明のゴールラインの確認）: Step 5 の剰余の評価の鎖の後の段落の「最後の不等号で引いたのは real_exp_series_converges の (2)(3) である。」を削り、鎖の最後の行の根拠「非負実数の指数級数の収束の (2)(3)」を \\blkref{real_exp_series_converges} の (2)(3) の参照にした（根拠を式変形の行から引く。式・鎖の両端・段数は不変）。",
        "2026-11-18（Lean の通しの証明のゴールラインの確認）: Step 5 の剰余の評価の鎖の最後の行は、(3) の不等式が p ≤ q を要るのに P_N > N となる N = 0 の場合を書いておらず、因子を大きい値に替えるのに使う非負性も書いていなかった。行を 3 段に割った。1 段目で Σ_{j=0}^{N}・Σ_{l=0}^{N} を E_N の定義で E_N(a)・E_N(b) と書き、2 段目で Σ_{j=P_N}^{N}・Σ_{l=P_N}^{N} を (3) で R_{P_N−1} に替え（N ≥ 1 では N ≥ (N+1)/2 と P_N の最小性より P_N ≤ N なので p → P_N, q → N、N = 0 では P_N = 1 で空の和 0 を (3) の R_{P_N−1} ≥ 0 で抑える）、3 段目で E_N を (2) で E に替えた。不等号の段に、掛かる因子と ‖I‖^2 が 0 以上であることを書いた（鎖の両端は不変）。",
      ],
    },
  },
  {
    id: "exp_linear_map_004_theorem_exp_zero_is_identity",
    kind: "theorem",
    origin: { path: "_old/typst/parts/003_線型写像のexp/003_theorem_零行列のexpはI.typ", ordinal: 4 },
    title: { tex: String.raw`\exp(O) = I` },
    labels: ["theorem_exp_zero"],
    statement: [
      paragraph(["行列指数は ", ref("def_exp"), "、行列の冪は ", ref("def_matrix_power"), "、成分積は ", ref("mat_mult"), "、実数係数の包含は ", ref("inclusion_rr_to_cc"), " による。実数級数の収束は ", ref("real_exp_series_converges"), " を引数1に適用する。"]),
      paragraph([math(String.raw`d \in \mathbb{Z}_{\ge 1}`), " とし、", math(String.raw`O,I \in \mathrm{Mat}(d,\mathbb{C})`), " とする。"]),
      paragraph([
        math(String.raw`O`),
        " を零行列、",
        math(String.raw`I`),
        " を単位行列とするとき、",
      ]),
      displayMath(String.raw`\exp(O) = I`),
    ],
    proof: [
      paragraph([
        "準備として、零行列の冪を書き下しておく。",
        math(String.raw`k \in \mathbb{Z}_{\geq 1}`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
O^k
&= O^{k-1}\,O
&&(\because\ \blkref{def_matrix_power}\ \text{の}\ A^{m+1} := A^m A\ (K \to \mathbb{C},\ n \to d,\ A \to O,\ m \to k-1))\\
&= O
&&(\because\ \blkref{zero_matrix_is_right_zero_of_mat_mult}\ (m, n, p \to d,\ A \to O^{k-1}))
\end{aligned}`,
      ),
      paragraph(["である。"]),
      displayMath(
        String.raw`\begin{aligned}
\exp(O)
&= \sum_{n=0}^{\infty} \frac{O^n}{n!}
&&(\because\ \text{exp の定義（行列の場合と、行列への線型写像の場合）。}\blkref{def_exp})\\
&= \frac{O^0}{0!} + \sum_{n=1}^{\infty} \frac{O^n}{n!}
&&(\because\ \text{収束級数の第 0 項を分ける})\\
&= \frac{I}{0!} + \sum_{n=1}^{\infty} \frac{O^n}{n!}
&&(\because\ \blkref{def_matrix_power}\ \text{の}\ A^0 := I\ (K \to \mathbb{C},\ n \to d,\ A \to O))\\
&= \frac{I}{0!} + \sum_{n=1}^{\infty} \frac{O}{n!}
&&(\because\ \text{準備の}\ O^k = O\ (k \to n)\ \text{を}\ n \geq 1\ \text{の各項へ})\\
&= I + \sum_{n=1}^{\infty} \frac{O}{n!}
&&(\because\ \blkref{def_factorial}\ \text{の}\ 0! := 1)\\
&= I + \Bigl(\sum_{n=1}^{\infty} \frac{1}{n!}\Bigr)_{\mathbb{C}} O
&&(\because\ \text{収束級数のスカラー倍は各項のスカラー倍の和である。実数の係数は}\ \blkref{inclusion_rr_to_cc}\ \text{の記法}\ r_{\mathbb{C}}\ \text{で}\ \mathbb{C}\ \text{へ移す})\\
&= I + O
&&(\because\ \blkref{scalar_multiple_of_zero_matrix}\ \bigl(a = \bigl(\textstyle\sum_{n=1}^{\infty} 1/n!\bigr)_{\mathbb{C}}\bigr))\\
&= I
&&(\because\ \blkref{matrix_plus_zero_matrix}\ (X = I))
\end{aligned}`,
      ),
    ],
    conversion: {
      status: "converted",
      notes: [
        "2026-09-03 の式変形統一で、証明末尾の参照一覧を削除し、exp の定義を使う最初の等式行の行末へラベル参照を移した。内容・式変形・根拠は変えていない。",
        "2026-11-02: 「零行列のスカラー倍は零行列である」「零行列は行列の加法の単位元である」の名前だけの根拠を scalar_multiple_of_zero_matrix・matrix_plus_zero_matrix へのラベル参照に替えた。あわせて、スカラーを右に書いていた O · Σ 1/n! を def_matrix_scalar_multiple の書き方に合わせ、実数の和を inclusion_rr_to_cc の記法で ℂ へ移した (Σ 1/n!)_ℂ O に直した。",
        "2026-11-15（Lean の通しの証明のゴールラインの確認）: 準備の地の文「行列の冪の定義より O^0 = I、n ≥ 1 のとき O^n = O」はラベルの無い根拠だったので、k ≥ 1 の O^k = O を def_exp (1) の A^{m+1} := A^m A（K → ℂ、n → d、A → O、m → k−1）と zero_matrix_is_right_zero_of_mat_mult（m, n, p → d、A → O^{k−1}）の 2 行の鎖にし（冪の指数を k としたのは、引く 2 つの主張の次元の文字 n と分けるため）、本体の鎖の O^0 = I の行の根拠を def_exp (1) の A^0 := I の参照に替えた（主張と本体の鎖の式は不変）。Lean の具体版は無い（Lean は mathlib の NormedSpace.exp_zero を引く）。",
      ],
    },
  },
  {
    id: "exp_linear_map_005_definition_one_by_one_matrix",
    kind: "definition",
    origin: { path: "structured-latex/content/003_exp_linear_map.ts", ordinal: 5 },
    title: { text: "数を成分とする 1 行 1 列の行列" },
    labels: ["def_one_by_one_matrix"],
    statement: [
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        " とする。",
        math(String.raw`x \in K`),
        " に対して、ただ 1 つの成分が ",
        math(String.raw`x`),
        " である 1 行 1 列の行列を",
      ]),
      displayMath(String.raw`[x]_K \in \mathrm{Mat}(1,K), \qquad \left([x]_K\right)_{11} := x`),
      paragraph([
        "と書く。これにより写像 ",
        math(String.raw`[\,\cdot\,]_K : K \to \mathrm{Mat}(1,K)`),
        " が定まる。",
        math(String.raw`\mathrm{Mat}(1,K)`),
        " の元 ",
        math(String.raw`A`),
        " は成分 ",
        math(String.raw`A_{11}`),
        " だけで決まるので、",
        math(String.raw`A = [A_{11}]_K`),
        " である。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "数の exp（labels: def_scalar_exp）を行列の exp（labels: def_exp）から定義するために置いた。数と 1 行 1 列の行列を同一視せず、行き来をこの写像と成分の取り出し A ↦ A_11 の 2 本に限る。",
      ],
    },
  },
  {
    id: "exp_linear_map_claim_scalar_limit_is_unique",
    kind: "claim",
    origin: { path: "structured-latex/content/003_exp_linear_map.ts", ordinal: 5 },
    title: { text: "数の列の極限は一意" },
    labels: ["scalar_limit_is_unique"],
    statement: [
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        " とし、",
        math(String.raw`(a_N)_{N \in \mathbb{Z}_{\ge 0}}`),
        " を ",
        math(String.raw`K`),
        " の列、",
        math(String.raw`a, a' \in K`),
        " とする。",
        ref("def_matrix_norm"),
        " の ",
        math(String.raw`K`),
        " の列の収束の意味で ",
        math(String.raw`a_N \to a`),
        " かつ ",
        math(String.raw`a_N \to a'`),
        " ならば、",
        math(String.raw`a = a'`),
        " である。絶対値の値は ",
        math(String.raw`\mathbb{R}_{\ge 0}`),
        " に入り（",
        math(String.raw`K = \mathbb{C}`),
        " では ",
        ref("def_abs_arg"),
        " の絶対値で、",
        ref("abs_basic_properties"),
        " (1) により実数の平方根、",
        math(String.raw`K = \mathbb{R}`),
        " では実数の絶対値）、収束は実数列の収束なので（理由: 極限）、ここで ",
        math(String.raw`\mathbb{R}`),
        " へ脱出している。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`u, v \in K`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
[u]_K - [v]_K
&= \left[\left([u]_K - [v]_K\right)_{11}\right]_K
   \quad (\because \text{1 行 1 列の行列は成分だけで決まる。}\blkref{def_one_by_one_matrix}) \\
&= \left[\left([u]_K\right)_{11} - \left([v]_K\right)_{11}\right]_K
   \quad (\because \text{行列の差は成分ごと}) \\
&= [u - v]_K
   \quad (\because \blkref{def_one_by_one_matrix})
\end{aligned}`,
      ),
      paragraph([
        "であり、",
        math(String.raw`w \in K`),
        " について（ノルムの値は ",
        math(String.raw`\mathbb{R}_{\ge 0}`),
        " に入る。理由: 実数の平方根）",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left\|[w]_K\right\|
&= \sqrt{\sum_{i=1}^{1}\sum_{j=1}^{1}\left|\left([w]_K\right)_{ij}\right|^2}^{\,(\mathbb{R}_{\ge 0})}
   \quad (\because \blkref{def_matrix_norm}\text{ を } n = 1 \text{ で}) \\
&= \sqrt{\left|\left([w]_K\right)_{11}\right|^2}^{\,(\mathbb{R}_{\ge 0})}
   \quad (\because \text{和は } i = j = 1 \text{ の 1 項だけ}) \\
&= \sqrt{|w|^2}^{\,(\mathbb{R}_{\ge 0})}
   \quad (\because \blkref{def_one_by_one_matrix}) \\
&= |w|
   \quad (\because |w| \in \mathbb{R}_{\ge 0} \text{ かつ } |w|^2 = |w|^2 \text{ なので、}\blkref{definition_of_sqrt_r_positive}\text{ の値の一意性。}\blkref{sqrt_nonnegative_existence_uniqueness})
\end{aligned}`,
      ),
      paragraph([
        "である。",
        math(String.raw`b \in \{a, a'\}`),
        " とすると、",
        math(String.raw`N \in \mathbb{Z}_{\ge 0}`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left\|[a_N]_K - [b]_K\right\|
&= \left\|[a_N - b]_K\right\|
   \quad (\because \text{上の } [u]_K - [v]_K = [u - v]_K) \\
&= \left|a_N - b\right|
   \quad (\because \text{上の } \|[w]_K\| = |w|) \\
&\to 0 \quad (N \to \infty)
   \quad (\because \text{仮定 } a_N \to b\text{。}\blkref{def_matrix_norm}\text{ の } K \text{ の列の収束})
\end{aligned}`,
      ),
      paragraph([
        "である。すなわち ",
        ref("def_matrix_norm"),
        " の意味で ",
        math(String.raw`[a_N]_K \to [a]_K`),
        " かつ ",
        math(String.raw`[a_N]_K \to [a']_K`),
        " である。よって",
      ]),
      displayMath(
        String.raw`\begin{aligned}
a
&= \left([a]_K\right)_{11}
   \quad (\because \blkref{def_one_by_one_matrix}) \\
&= \left([a']_K\right)_{11}
   \quad (\because [a]_K = [a']_K\text{。}\blkref{matrix_norm_triangle_inequality}\text{ (4) を } n = 1 \text{ で、上の二つの収束へ}) \\
&= a'
   \quad (\because \blkref{def_one_by_one_matrix})
\end{aligned}`,
      ),
      paragraph(["である。"]),
    ],
    conversion: {
      status: "added",
      notes: [
        "対角行列の exp の成分（labels: exp_of_diagonal_matrix）が、成分の列の極限を二通りに求めて一致させるために、ラベル付きの根拠として置いた。行列の極限の一意性（labels: matrix_norm_triangle_inequality (4)）へ 1 行 1 列の行列（labels: def_one_by_one_matrix）を通して帰着させる。",
      ],
    },
  },
  {
    id: "exp_linear_map_006_definition_scalar_exp",
    kind: "definition",
    origin: { path: "structured-latex/content/003_exp_linear_map.ts", ordinal: 6 },
    title: { text: "実数と複素数の exp" },
    labels: ["def_scalar_exp"],
    statement: [
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        " とし、",
        math(String.raw`x \in K`),
        " に対して",
      ]),
      displayMath(String.raw`\exp(x) := \bigl(\exp([x]_K)\bigr)_{11} \in K`),
      paragraph([
        "と定める。右辺の ",
        math(String.raw`\exp`),
        " は ",
        ref("def_exp"),
        " (1) の行列の exp を ",
        math(String.raw`n = 1`),
        " で ",
        ref("def_one_by_one_matrix"),
        " の ",
        math(String.raw`[x]_K`),
        " に適用したものであり、",
        math(String.raw`\exp([x]_K) \in \mathrm{Mat}(1,K)`),
        " だからその成分は ",
        math(String.raw`K`),
        " の元である。これにより写像 ",
        math(String.raw`\exp : \mathbb{R} \to \mathbb{R}`),
        " と ",
        math(String.raw`\exp : \mathbb{C} \to \mathbb{C}`),
        " が定まる。以後、",
        math(String.raw`\exp`),
        " の引数が実数ならば前者、複素数ならば後者、行列ならば ",
        ref("def_exp"),
        " の行列の exp を表す。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "それまで本文は指数関数を e^x・e^{iθ} や定義のない exp(x) で書いていた。新しい極限の議論を持ち込まず、既に定義と収束が済んでいる行列の exp の 1 行 1 列の場合として定めた。級数で直接定義する経路は、負の引数や複素数の引数での収束と積公式を数について証明し直す必要があるため採らなかった。",
      ],
    },
  },
  {
    id: "exp_linear_map_007_claim_scalar_exp_is_limit_of_partial_sums",
    kind: "claim",
    origin: { path: "structured-latex/content/003_exp_linear_map.ts", ordinal: 7 },
    title: { text: "数の exp は指数級数の部分和の極限" },
    labels: ["scalar_exp_is_limit_of_partial_sums"],
    lean: ["Ising2D.CheckFermiSetup.complex_exp_partial_sum_tendsto"],
    statement: [
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        "、",
        math(String.raw`x \in K`),
        " とする。",
        math(String.raw`N \to \infty`),
        " のとき",
      ]),
      displayMath(String.raw`\sum_{m=0}^{N}\frac{x^m}{m!} \to \exp(x)`),
      paragraph([
        "が ",
        math(String.raw`K`),
        " において（",
        ref("def_matrix_norm"),
        " の ",
        math(String.raw`K`),
        " の列の収束の意味で）成り立つ。ここで ",
        math(String.raw`x^0 := 1`),
        "、",
        math(String.raw`x^{m+1} := x^m\,x`),
        "（",
        math(String.raw`m \in \mathbb{Z}_{\ge 0}`),
        "）、",
        "階乗 ",
        math(String.raw`m!`),
        " は ",
        ref("def_factorial"),
        " のものとする。",
      ]),
    ],
    proof: [
      paragraph([
        "Step 1（",
        math(String.raw`[x]_K^{\,m} = [x^m]_K`),
        "）。",
        math(String.raw`m \in \mathbb{Z}_{\ge 0}`),
        " に関する帰納法で示す。",
        math(String.raw`m = 0`),
        " では",
      ]),
      displayMath(
        String.raw`\begin{aligned}
[x]_K^{\,0}
&= I
   \quad (\because \text{行列の冪の定義 } A^0 := I\text{。}\blkref{def_matrix_power}) \\
&= \left[I_{11}\right]_K
   \quad (\because \text{1 行 1 列の行列は成分だけで決まる。}\blkref{def_one_by_one_matrix}) \\
&= [1]_K
   \quad (\because \text{単位行列の対角成分は } 1) \\
&= [x^0]_K
   \quad (\because \text{主張の約束 } x^0 := 1)
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`m`),
        " で成り立つと仮定すると",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left([x]_K^{\,m+1}\right)_{11}
&= \left([x]_K^{\,m}[x]_K\right)_{11}
   \quad (\because \text{行列の冪の定義 } A^{m+1} := A^m A\text{。}\blkref{def_matrix_power}) \\
&= \sum_{j=1}^{1}\left([x]_K^{\,m}\right)_{1j}\left([x]_K\right)_{j1}
   \quad (\because \text{行列の積の成分。}\blkref{mat_mult}) \\
&= \left([x]_K^{\,m}\right)_{11}\left([x]_K\right)_{11}
   \quad (\because \text{和は } j=1 \text{ の 1 項だけ}) \\
&= \left([x^m]_K\right)_{11}\left([x]_K\right)_{11}
   \quad (\because \text{帰納法の仮定}) \\
&= x^m\,x
   \quad (\because \blkref{def_one_by_one_matrix}) \\
&= x^{m+1}
   \quad (\because \text{主張の約束 } x^{m+1} := x^m\,x)
\end{aligned}`,
      ),
      paragraph(["であるから"]),
      displayMath(
        String.raw`\begin{aligned}
[x]_K^{\,m+1}
&= \left[\left([x]_K^{\,m+1}\right)_{11}\right]_K
   \quad (\because \text{1 行 1 列の行列は成分だけで決まる。}\blkref{def_one_by_one_matrix}) \\
&= [x^{m+1}]_K
   \quad (\because \text{上の鎖})
\end{aligned}`,
      ),
      paragraph([
        "Step 2（部分和の成分）。",
        ref("matrix_exp_series_converges"),
        " の部分和 ",
        math(String.raw`S_N([x]_K) = \sum_{m=0}^{N}\frac{1}{m!}[x]_K^{\,m} \in \mathrm{Mat}(1,K)`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left(S_N([x]_K)\right)_{11}
&= \sum_{m=0}^{N}\frac{1}{m!}\left([x]_K^{\,m}\right)_{11}
   \quad (\because \text{行列の和とスカラー倍は成分ごと}) \\
&= \sum_{m=0}^{N}\frac{1}{m!}\left([x^m]_K\right)_{11}
   \quad (\because \text{Step 1 を各項へ適用}) \\
&= \sum_{m=0}^{N}\frac{x^m}{m!}
   \quad (\because \blkref{def_one_by_one_matrix})
\end{aligned}`,
      ),
      paragraph([
        "Step 3（極限）。",
        math(String.raw`N \in \mathbb{Z}_{\ge 0}`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left|\sum_{m=0}^{N}\frac{x^m}{m!} - \exp(x)\right|
&= \left|\left(S_N([x]_K)\right)_{11} - \exp(x)\right|
   \quad (\because \text{Step 2}) \\
&= \left|\left(S_N([x]_K)\right)_{11} - \left(\exp([x]_K)\right)_{11}\right|
   \quad (\because \blkref{def_scalar_exp}) \\
&\to 0 \quad (N \to \infty)
   \quad (\because \blkref{exp_converges}\text{ (1b) を } n = 1,\ A = [x]_K,\ i = j = 1 \text{ に適用。}\textstyle\sum_{m=0}^{\infty}\frac{1}{m!}[x]_K^{\,m} = \exp([x]_K)\text{ は }\blkref{def_exp}\text{ (1)})
\end{aligned}`,
      ),
      paragraph([
        "であり、これは ",
        ref("def_matrix_norm"),
        " の ",
        math(String.raw`K`),
        " の列の収束の定義そのものである。",
      ]),
    ],
    conversion: { status: "added", notes: ["数の exp を行列の exp から定義したことに伴い、指数級数との関係を主張として置いた。"] },
  },
  {
    id: "exp_linear_map_008_claim_scalar_exp_product",
    kind: "claim",
    origin: { path: "structured-latex/content/003_exp_linear_map.ts", ordinal: 8 },
    title: { tex: String.raw`\exp(x)\exp(y) = \exp(x+y)` },
    labels: ["scalar_exp_product"],
    statement: [
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        "、",
        math(String.raw`x, y \in K`),
        " について",
      ]),
      displayMath(String.raw`\exp(x)\exp(y) = \exp(x+y)`),
    ],
    proof: [
      paragraph([
        "準備。1 行 1 列の行列 ",
        math(String.raw`A, B \in \mathrm{Mat}(1,K)`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(AB)_{11}
&= \sum_{j=1}^{1} A_{1j}B_{j1}
   \quad (\because \text{行列の積の成分。}\blkref{mat_mult}) \\
&= A_{11}B_{11}
   \quad (\because \text{和は } j=1 \text{ の 1 項だけ})
\end{aligned}`,
      ),
      paragraph(["である。これを使うと"]),
      displayMath(
        String.raw`\begin{aligned}
\left([x]_K[y]_K\right)_{11}
&= \left([x]_K\right)_{11}\left([y]_K\right)_{11}
   \quad (\because \text{準備の } (AB)_{11} = A_{11}B_{11}) \\
&= xy
   \quad (\because \blkref{def_one_by_one_matrix}) \\
&= yx
   \quad (\because K \text{ の積の可換性}) \\
&= \left([y]_K\right)_{11}\left([x]_K\right)_{11}
   \quad (\because \blkref{def_one_by_one_matrix}) \\
&= \left([y]_K[x]_K\right)_{11}
   \quad (\because \text{準備の } (AB)_{11} = A_{11}B_{11})
\end{aligned}`,
      ),
      paragraph(["であり、"]),
      displayMath(
        String.raw`\begin{aligned}
[x]_K[y]_K
&= \left[\left([x]_K[y]_K\right)_{11}\right]_K
   \quad (\because \text{1 行 1 列の行列は成分だけで決まる。}\blkref{def_one_by_one_matrix}) \\
&= \left[\left([y]_K[x]_K\right)_{11}\right]_K
   \quad (\because \text{上の鎖}) \\
&= [y]_K[x]_K
   \quad (\because \text{1 行 1 列の行列は成分だけで決まる。}\blkref{def_one_by_one_matrix})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
[x]_K + [y]_K
&= \left[\left([x]_K + [y]_K\right)_{11}\right]_K
   \quad (\because \text{1 行 1 列の行列は成分だけで決まる。}\blkref{def_one_by_one_matrix}) \\
&= \left[\left([x]_K\right)_{11} + \left([y]_K\right)_{11}\right]_K
   \quad (\because \text{行列の和は成分ごと}) \\
&= [x+y]_K
   \quad (\because \blkref{def_one_by_one_matrix})
\end{aligned}`,
      ),
      paragraph(["である。以上を使って"]),
      displayMath(
        String.raw`\begin{aligned}
\exp(x)\exp(y)
&= \bigl(\exp([x]_K)\bigr)_{11}\bigl(\exp([y]_K)\bigr)_{11}
   \quad (\because \blkref{def_scalar_exp}) \\
&= \bigl(\exp([x]_K)\exp([y]_K)\bigr)_{11}
   \quad (\because \text{準備の } (AB)_{11} = A_{11}B_{11}) \\
&= \bigl(\exp([x]_K+[y]_K)\bigr)_{11}
   \quad (\because [x]_K[y]_K = [y]_K[x]_K \text{ と可換行列の exp 積公式。}\blkref{theorem_exp_product}) \\
&= \bigl(\exp([x+y]_K)\bigr)_{11}
   \quad (\because [x]_K+[y]_K = [x+y]_K) \\
&= \exp(x+y)
   \quad (\because \blkref{def_scalar_exp})
\end{aligned}`,
      ),
    ],
    conversion: { status: "added", notes: ["数の exp を行列の exp から定義したことに伴い、指数法則を可換行列の exp 積公式から導いた。"] },
  },
  {
    id: "exp_linear_map_009_claim_scalar_exp_zero",
    kind: "claim",
    origin: { path: "structured-latex/content/003_exp_linear_map.ts", ordinal: 9 },
    title: { tex: String.raw`\exp(0) = 1` },
    labels: ["scalar_exp_zero"],
    statement: [
      paragraph([
        math(String.raw`K := \mathbb{R}`),
        " または ",
        math(String.raw`K := \mathbb{C}`),
        " とし、",
        math(String.raw`0, 1`),
        " を ",
        math(String.raw`K`),
        " の零元と単位元とするとき",
      ]),
      displayMath(String.raw`\exp(0) = 1`),
    ],
    proof: [
      paragraph([
        "準備。",
        math(String.raw`O \in \mathrm{Mat}(1,K)`),
        " を零行列とすると ",
        math(String.raw`O = [0]_K`),
        "（",
        ref("def_one_by_one_matrix"),
        "）である。",
        math(String.raw`m \in \mathbb{Z}_{\ge 1}`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left([0]_K^{\,m}\right)_{11}
&= \left([0]_K^{\,m-1}[0]_K\right)_{11}
   \quad (\because \text{行列の冪の定義 } A^{m} := A^{m-1} A\text{。}\blkref{def_matrix_power}) \\
&= \sum_{j=1}^{1}\left([0]_K^{\,m-1}\right)_{1j}\left([0]_K\right)_{j1}
   \quad (\because \text{行列の積の成分。}\blkref{mat_mult}) \\
&= \left([0]_K^{\,m-1}\right)_{11}\left([0]_K\right)_{11}
   \quad (\because \text{和は } j=1 \text{ の 1 項だけ}) \\
&= \left([0]_K^{\,m-1}\right)_{11}\cdot 0
   \quad (\because \blkref{def_one_by_one_matrix}) \\
&= 0
   \quad (\because K = \mathbb{R} \text{ なら }\blkref{real_times_zero_is_zero}\ (x \to ([0]_K^{\,m-1})_{11})\text{、} K = \mathbb{C} \text{ なら }\blkref{complex_times_zero_is_zero}\ (z \to ([0]_K^{\,m-1})_{11}))
\end{aligned}`,
      ),
      paragraph(["であるから"]),
      displayMath(
        String.raw`\begin{aligned}
[0]_K^{\,m}
&= \left[\left([0]_K^{\,m}\right)_{11}\right]_K
   \quad (\because \text{1 行 1 列の行列は成分だけで決まる。}\blkref{def_one_by_one_matrix}) \\
&= [0]_K
   \quad (\because \text{上の鎖}) \\
&= O
   \quad (\because \text{上の } O = [0]_K)
\end{aligned}`,
      ),
      paragraph([
        "である。",
        ref("matrix_exp_series_converges"),
        " の部分和について、",
        math(String.raw`N = 0`),
        " では",
      ]),
      displayMath(
        String.raw`\begin{aligned}
S_0([0]_K)
&= \sum_{m=0}^{0}\frac{1}{m!}[0]_K^{\,m}
   \quad (\because \blkref{matrix_exp_series_converges}\text{ の } S_N\ (N \to 0)) \\
&= \sum_{j=1}^{1}\frac{1}{(j-1)!}[0]_K^{\,j-1}
   \quad (\because K = \mathbb{R} \text{ なら添字を 1 ずらす、} K = \mathbb{C} \text{ なら }\blkref{def_finite_sum_of_matrices_from_index_zero}\ (\text{和の上端} \to 0,\ X_k \to \tfrac{1}{k!}[0]_{\mathbb{C}}^{\,k})) \\
&= \frac{1}{0!}[0]_K^{\,0}
   \quad (\because K = \mathbb{R} \text{ なら 1 項だけの和はその項、} K = \mathbb{C} \text{ なら }\blkref{def_finite_sum_of_matrices}\text{ の } \textstyle\sum_{j=1}^{1} X_j := X_1) \\
&= \frac{1}{0!}I
   \quad (\because \text{行列の冪の定義 } A^0 := I\text{。}\blkref{def_matrix_power}) \\
&= I
   \quad (\because \blkref{def_factorial}\ \text{の}\ 0! := 1) \\
&= \left[I_{11}\right]_K
   \quad (\because \text{1 行 1 列の行列は成分だけで決まる。}\blkref{def_one_by_one_matrix}) \\
&= [1]_K
   \quad (\because \text{単位行列の対角成分は } 1)
\end{aligned}`,
      ),
      paragraph([
        "であり、",
        math(String.raw`N \in \mathbb{Z}_{\ge 1}`),
        " では",
      ]),
      displayMath(
        String.raw`\begin{aligned}
S_N([0]_K)
&= \sum_{m=0}^{N}\frac{1}{m!}[0]_K^{\,m}
   \quad (\because \blkref{matrix_exp_series_converges}\text{ の } S_N) \\
&= \frac{1}{0!}[0]_K^{\,0} + \sum_{m=1}^{N}\frac{1}{m!}[0]_K^{\,m}
   \quad (\because \text{第 0 項を分ける}) \\
&= \frac{1}{0!}I + \sum_{m=1}^{N}\frac{1}{m!}[0]_K^{\,m}
   \quad (\because \text{行列の冪の定義 } A^0 := I\text{。}\blkref{def_matrix_power}) \\
&= I + \sum_{m=1}^{N}\frac{1}{m!}[0]_K^{\,m}
   \quad (\because \blkref{def_factorial}\ \text{の}\ 0! := 1) \\
&= I + \sum_{m=1}^{N}\frac{1}{m!}O
   \quad (\because \text{上の } [0]_K^{\,m} = O\ (m \ge 1)) \\
&= I + \sum_{m=1}^{N}O
   \quad (\because K = \mathbb{R} \text{ なら零行列のスカラー倍は零行列、} K = \mathbb{C} \text{ なら }\blkref{scalar_multiple_of_zero_matrix}\ (\text{主張の } m, n \to 1,\ a \to (1/m!)_{\mathbb{C}})\text{ を各項へ}) \\
&= I + O
   \quad (\because K = \mathbb{R} \text{ なら零行列どうしの和は零行列、} K = \mathbb{C} \text{ なら }\blkref{finite_sum_of_zero_matrices}\ (\text{主張の } m, n \to 1,\ r \to N)) \\
&= I
   \quad (\because K = \mathbb{R} \text{ なら零行列は行列の加法の単位元、} K = \mathbb{C} \text{ なら }\blkref{matrix_plus_zero_matrix}\ (\text{主張の } m, n \to 1,\ X \to I)) \\
&= \left[I_{11}\right]_K
   \quad (\because \text{1 行 1 列の行列は成分だけで決まる。}\blkref{def_one_by_one_matrix}) \\
&= [1]_K
   \quad (\because \text{単位行列の対角成分は } 1)
\end{aligned}`,
      ),
      paragraph(["である。したがって"]),
      displayMath(
        String.raw`\begin{aligned}
\left\|S_N([0]_K) - [1]_K\right\|
&= \left\|[1]_K - [1]_K\right\|
   \quad (\because N = 0 \text{ なら上の } N = 0 \text{ の鎖、} N \ge 1 \text{ なら上の } N \in \mathbb{Z}_{\ge 1} \text{ の鎖}) \\
&= \|O\|
   \quad (\because K = \mathbb{R} \text{ なら行列の差は成分ごと、} K = \mathbb{C} \text{ なら }\blkref{matrix_difference_zero_iff_equal}\ (\text{主張の } m, p \to 1,\ A, B \to [1]_{\mathbb{C}})\text{ の } \Leftarrow) \\
&= 0
   \quad (\because \blkref{matrix_norm_triangle_inequality}\text{ (1)})
\end{aligned}`,
      ),
      paragraph([
        "がすべての ",
        math(String.raw`N \in \mathbb{Z}_{\ge 0}`),
        " で成り立ち、値が 0 の定数の実数列は 0 に収束するので、",
        ref("def_matrix_norm"),
        " の意味で ",
        math(String.raw`S_N([0]_K) \to [1]_K`),
        " である。一方 ",
        ref("def_exp"),
        " (1) より ",
        math(String.raw`S_N([0]_K) \to \exp([0]_K)`),
        " である。",
        ref("matrix_norm_triangle_inequality"),
        " (4) の極限の一意性より ",
        math(String.raw`\exp([0]_K) = [1]_K`),
        " であり、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\exp(0)
&= \bigl(\exp([0]_K)\bigr)_{11}
   \quad (\because \blkref{def_scalar_exp}) \\
&= \left([1]_K\right)_{11}
   \quad (\because \exp([0]_K) = [1]_K) \\
&= 1
   \quad (\because \blkref{def_one_by_one_matrix})
\end{aligned}`,
      ),
    ],
    conversion: {
      status: "added",
      notes: [
        "数の exp を行列の exp から定義したことに伴い置いた。数の列の極限の一意性はラベルを持つブロックが無いので、行列の部分和 S_N([0]_K) が定数列 [1]_K であることと、行列の極限の一意性（labels: matrix_norm_triangle_inequality (4)）から示した。",
        "2026-11-15（Lean の通しの証明のゴールラインの確認）: 準備の ([0]^m)_11 の鎖の最後の行の根拠が名前だけの「K の元に 0 を掛けると 0」だったので、K = ℝ なら real_times_zero_is_zero、K = ℂ なら complex_times_zero_is_zero（どちらも x・z → ([0]^{m-1})_11）の参照に替えた（式は不変）。Lean の具体版は無い（Lean は mathlib の Real.exp_zero・Complex.exp_zero を引く）。",
        "2026-11-15（Lean の通しの証明のゴールラインの確認）: 部分和の鎖の「零行列のスカラー倍は零行列」「零行列どうしの和は零行列」「零行列は行列の加法の単位元」と差のノルムの鎖の「行列の差は成分ごと」は名前だけの根拠だったので、K = ℂ の側をそれぞれ scalar_multiple_of_zero_matrix（a → (1/m!)_ℂ）・finite_sum_of_zero_matrices（r → N）・matrix_plus_zero_matrix（X → I）・matrix_difference_zero_iff_equal（A, B → [1]_ℂ の ⇐）の参照に替えた。K = ℝ の側は実数の行列の和・スカラー倍・差・零行列を定めるブロックが本文に無いので名前のまま残した。finite_sum_of_zero_matrices は項の数が 1 以上の和についての主張で、N = 0 では第 0 項を分けた後の Σ_{m=1}^{0} が def_finite_sum_of_matrices で定まらないので、部分和の鎖を N = 0（def_finite_sum_of_matrices_from_index_zero と def_finite_sum_of_matrices の Σ_{j=1}^{1} X_j := X_1 で 1 項だけの和にする鎖）と N ∈ ℤ_{≥1}（もとの鎖）に分けた。どちらも [1]_K に着くので、すべての N ∈ ℤ_{≥0} で S_N([0]_K) = [1]_K であり、主張ともとの鎖の式は不変。",
      ],
    },
  },
  {
    id: "exp_linear_map_claim_real_exp_of_finite_sum",
    kind: "claim",
    title: { text: "実数の有限和の exp は exp の有限積" },
    labels: ["real_exp_of_finite_sum"],
    lean: ["Ising2D.real_exp_of_finite_sum"],
    statement: [
      paragraph([
        math(String.raw`m \in \mathbb{Z}_{\geq 1}`),
        "、",
        math(String.raw`x_1,\dots,x_m \in \mathbb{R}`),
        " について",
      ]),
      displayMath(String.raw`\exp\!\Bigl(\sum_{j=1}^{m} x_j\Bigr) = \prod_{j=1}^{m} \exp(x_j)`),
      paragraph([
        "が成り立つ。",
        math(String.raw`\exp`),
        " は ",
        ref("def_scalar_exp"),
        " の ",
        math(String.raw`\exp : \mathbb{R} \to \mathbb{R}`),
        "、左辺の和は ",
        ref("def_finite_sum_of_real_numbers"),
        " の有限和、右辺の積は ",
        ref("def_finite_product_of_real_numbers"),
        " の有限積である。",
      ]),
    ],
    proof: [
      paragraph([
        math(String.raw`m`),
        " についての帰納法で示す。",
        math(String.raw`m = 1`),
        " のとき",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\exp\!\Bigl(\sum_{j=1}^{1} x_j\Bigr)
&= \exp(x_1)
   \quad (\because \blkref{def_finite_sum_of_real_numbers}) \\
&= \prod_{j=1}^{1} \exp(x_j)
   \quad (\because \blkref{def_finite_product_of_real_numbers}\ (r_j \to \exp(x_j))\ \text{を右辺から左辺へ})
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`m`),
        " で成り立つと仮定すると",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\exp\!\Bigl(\sum_{j=1}^{m+1} x_j\Bigr)
&= \exp\!\Bigl(\Bigl(\sum_{j=1}^{m} x_j\Bigr) + x_{m+1}\Bigr)
   \quad (\because \blkref{def_finite_sum_of_real_numbers}) \\
&= \exp\!\Bigl(\sum_{j=1}^{m} x_j\Bigr)\exp(x_{m+1})
   \quad (\because \blkref{scalar_exp_product}\ (K \to \mathbb{R},\ x \to \textstyle\sum_{j=1}^{m} x_j,\ y \to x_{m+1})\ \text{を右辺から左辺へ}) \\
&= \Bigl(\prod_{j=1}^{m} \exp(x_j)\Bigr)\exp(x_{m+1})
   \quad (\because \text{帰納法の仮定}) \\
&= \prod_{j=1}^{m+1} \exp(x_j)
   \quad (\because \blkref{def_finite_product_of_real_numbers}\ (r_j \to \exp(x_j))\ \text{を右辺から左辺へ})
\end{aligned}`,
      ),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-04: 原文（Typst）に対応ブロックは無い。trace_of_check_Vprime の Step 2 が exp(ǧ(ε)) = Π_μ exp(γ(θ̃_μ)(ε_μ − 1/2)) を「実数の指数法則（theorem_exp_product (n=1)）」と名前だけで根拠にしていた。theorem_exp_product は二つの行列の主張で、有限個の和には帰納法が要るので足した。Lean は具体版 Ising2D.real_exp_of_finite_sum（MathematicalTools/MatrixExponentialAndCommutators/ClaimRealExpOfFiniteSum.lean）、必要十分版 Ising2D.NecSuf.map_finSumLeft（和を積へ送る写像。NecSuf/AdditiveToMultiplicativeMapOfFiniteSum.lean）。数値検証: sagemath/check/real_exp_of_finite_sum/。",
      ],
    },
  },
  {
    id: "exp_linear_map_010_claim_real_exp_positive",
    kind: "claim",
    origin: { path: "structured-latex/content/003_exp_linear_map.ts", ordinal: 10 },
    title: { tex: String.raw`\exp(x) > 0` },
    labels: ["real_exp_positive"],
    lean: ["Ising2D.real_exp_positive", "Ising2D.real_exp_mul_exp_neg", "Ising2D.real_exp_ne_zero", "Ising2D.real_exp_nonneg"],
    statement: [
      paragraph([
        math(String.raw`x \in \mathbb{R}`),
        " について ",
        math(String.raw`\exp(x) > 0`),
        "。",
      ]),
    ],
    proof: [
      paragraph([
        "Step 1（0 でない）。",
        math(String.raw`-x \in \mathbb{R}`),
        " であり、",
        ref("def_scalar_exp"),
        " より ",
        math(String.raw`\exp(x), \exp(-x) \in \mathbb{R}`),
        " である。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\exp(x)\exp(-x)
&= \exp\bigl(x + (-x)\bigr)
   \quad (\because \blkref{scalar_exp_product}) \\
&= \exp(0)
   \quad (\because \text{加法の逆元}) \\
&= 1
   \quad (\because \blkref{scalar_exp_zero})
\end{aligned}`,
      ),
      paragraph([
        "である。",
        math(String.raw`\exp(x) = 0`),
        " と仮定すると",
      ]),
      displayMath(
        String.raw`\begin{aligned}
1
&= \exp(x)\exp(-x)
   \quad (\because \text{上の鎖}) \\
&= 0 \cdot \exp(-x)
   \quad (\because \text{仮定 } \exp(x) = 0) \\
&= 0
   \quad (\because \blkref{real_zero_times_is_zero}\ \text{の } x \text{ に } \exp(-x) \text{ を入れる})
\end{aligned}`,
      ),
      paragraph([
        "となり ",
        math(String.raw`1 \neq 0`),
        " に反する。よって ",
        math(String.raw`\exp(x) \neq 0`),
        "。",
      ]),
      paragraph([
        "Step 2（非負）。",
        math(String.raw`\frac{x}{2} \in \mathbb{R}`),
        " であり、",
        ref("def_scalar_exp"),
        " より ",
        math(String.raw`\exp\!\left(\frac{x}{2}\right) \in \mathbb{R}`),
        " である。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\exp(x)
&= \exp\!\left(\frac{x}{2} + \frac{x}{2}\right)
   \quad (\because \tfrac{x}{2} + \tfrac{x}{2} = x) \\
&= \exp\!\left(\frac{x}{2}\right)\exp\!\left(\frac{x}{2}\right)
   \quad (\because \blkref{scalar_exp_product}) \\
&= \left(\exp\!\left(\frac{x}{2}\right)\right)^2
   \quad (\because \text{冪の定義}) \\
&\ge 0
   \quad (\because \blkref{real_square_is_nonnegative}\ (r \to \exp(\tfrac{x}{2})))
\end{aligned}`,
      ),
      paragraph([
        "Step 2 の ",
        math(String.raw`\exp(x) \ge 0`),
        " と Step 1 の ",
        math(String.raw`\exp(x) \neq 0`),
        " より ",
        math(String.raw`\exp(x) > 0`),
        "。",
      ]),
    ],
    conversion: {
      status: "added",
      notes: [
        "2026-11-28（Lean の点検の直し、行「ℝ の数・順序・差・商」の順序の (a)）: 名前だけで引いていた「実数の平方は非負」を主張 real_square_is_nonnegative の参照にした。Step 2 の最後の行（r → exp(x/2)）。Lean の具体版 Ising2D.real_exp_nonneg の同じ段も、mathlib の sq_nonneg から具体版 Ising2D.real_square_is_nonnegative に替えた。",
        "実数の exp を行列の exp から定義したことに伴い置いた。",
        "2026-11-15（Lean の通しの証明のゴールラインの確認）: Step 1 の背理の鎖の最後の行 0·exp(−x) = 0 の根拠が名前だけの「ℝ の元に 0 を掛けると 0」だったので、real_zero_times_is_zero（その x に exp(−x) を入れる）の参照に替えた（式は不変）。Lean の具体版 Ising2D.real_exp_ne_zero の同じ段も、mathlib の zero_mul から具体版 Ising2D.real_zero_times_is_zero に替えた。",
      ],
    },
  },
  {
    id: "exp_linear_map_011_claim_real_exp_strictly_increasing",
    kind: "claim",
    origin: { path: "structured-latex/content/003_exp_linear_map.ts", ordinal: 11 },
    title: { text: "実数の exp は狭義単調増加" },
    labels: ["real_exp_strictly_increasing"],
    statement: [
      paragraph([
        math(String.raw`x, y \in \mathbb{R}`),
        " が ",
        math(String.raw`x < y`),
        " を満たすなら ",
        math(String.raw`\exp(x) < \exp(y)`),
        "。",
      ]),
    ],
    proof: [
      paragraph([
        "Step 1（",
        math(String.raw`a > 0`),
        " なら ",
        math(String.raw`\exp(a) > 1`),
        "）。",
        math(String.raw`a \in \mathbb{R}`),
        "、",
        math(String.raw`a > 0`),
        " とする。",
        ref("real_exp_series_converges"),
        " の ",
        math(String.raw`E_N(a) = \sum_{m=0}^{N}\frac{a^m}{m!}`),
        " と ",
        math(String.raw`E(a) = \lim_{N\to\infty}E_N(a)`),
        " を使う（",
        math(String.raw`a \in \mathbb{R}_{\ge 0}`),
        " なので適用できる）。",
        math(String.raw`u \in \mathbb{R}`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left\|[u]_{\mathbb{R}}\right\|
&= \sqrt{\sum_{i=1}^{1}\sum_{j=1}^{1}\left|\left([u]_{\mathbb{R}}\right)_{ij}\right|^2}^{\,(\mathbb{R}_{\ge 0})}
   \quad (\because \blkref{def_matrix_norm}\text{ を } n = 1 \text{ で}) \\
&= \sqrt{\left|\left([u]_{\mathbb{R}}\right)_{11}\right|^2}^{\,(\mathbb{R}_{\ge 0})}
   \quad (\because \text{和は } i = j = 1 \text{ の 1 項だけ}) \\
&= \sqrt{|u|^2}^{\,(\mathbb{R}_{\ge 0})}
   \quad (\because \blkref{def_one_by_one_matrix}) \\
&= |u|
   \quad (\because |u| \in \mathbb{R}_{\ge 0} \text{ かつ } |u|^2 = |u|^2 \text{ なので、}\blkref{definition_of_sqrt_r_positive}\text{ の値の一意性。}\blkref{sqrt_nonnegative_existence_uniqueness})
\end{aligned}`,
      ),
      paragraph([
        "であり、",
        math(String.raw`u, v \in \mathbb{R}`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
[u]_{\mathbb{R}} - [v]_{\mathbb{R}}
&= \left[\left([u]_{\mathbb{R}} - [v]_{\mathbb{R}}\right)_{11}\right]_{\mathbb{R}}
   \quad (\because \text{1 行 1 列の行列は成分だけで決まる。}\blkref{def_one_by_one_matrix}) \\
&= \left[\left([u]_{\mathbb{R}}\right)_{11} - \left([v]_{\mathbb{R}}\right)_{11}\right]_{\mathbb{R}}
   \quad (\because \text{行列の差は成分ごと}) \\
&= [u - v]_{\mathbb{R}}
   \quad (\because \blkref{def_one_by_one_matrix})
\end{aligned}`,
      ),
      paragraph([
        "である。よって ",
        math(String.raw`N \in \mathbb{Z}_{\ge 0}`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left\|[E_N(a)]_{\mathbb{R}} - [E(a)]_{\mathbb{R}}\right\|
&= \left\|[E_N(a) - E(a)]_{\mathbb{R}}\right\|
   \quad (\because \text{上の } [u]_{\mathbb{R}} - [v]_{\mathbb{R}} = [u - v]_{\mathbb{R}}) \\
&= \left|E_N(a) - E(a)\right|
   \quad (\because \text{上の } \|[u]_{\mathbb{R}}\| = |u|) \\
&\to 0 \quad (N \to \infty)
   \quad (\because E(a) \text{ は } (E_N(a))_N \text{ の極限。}\blkref{real_exp_series_converges}\text{ (1)})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
\left\|[E_N(a)]_{\mathbb{R}} - [\exp(a)]_{\mathbb{R}}\right\|
&= \left\|[E_N(a) - \exp(a)]_{\mathbb{R}}\right\|
   \quad (\because \text{上の } [u]_{\mathbb{R}} - [v]_{\mathbb{R}} = [u - v]_{\mathbb{R}}) \\
&= \left|E_N(a) - \exp(a)\right|
   \quad (\because \text{上の } \|[u]_{\mathbb{R}}\| = |u|) \\
&= \left|\sum_{m=0}^{N}\frac{a^m}{m!} - \exp(a)\right|
   \quad (\because \blkref{real_exp_series_converges}\text{ の } E_N(a) \text{ の定義。冪 } a^m \text{ の約束は }\blkref{scalar_exp_is_limit_of_partial_sums}\text{ と同じ}) \\
&\to 0 \quad (N \to \infty)
   \quad (\because \blkref{scalar_exp_is_limit_of_partial_sums}\text{ を } K = \mathbb{R},\ x = a \text{ で})
\end{aligned}`,
      ),
      paragraph([
        "である。",
        ref("def_matrix_norm"),
        " の意味で ",
        math(String.raw`[E_N(a)]_{\mathbb{R}} \to [E(a)]_{\mathbb{R}}`),
        " かつ ",
        math(String.raw`[E_N(a)]_{\mathbb{R}} \to [\exp(a)]_{\mathbb{R}}`),
        " だから、",
        ref("matrix_norm_triangle_inequality"),
        " (4) の極限の一意性より ",
        math(String.raw`[E(a)]_{\mathbb{R}} = [\exp(a)]_{\mathbb{R}}`),
        " であり、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
E(a)
&= \left([E(a)]_{\mathbb{R}}\right)_{11}
   \quad (\because \blkref{def_one_by_one_matrix}) \\
&= \left([\exp(a)]_{\mathbb{R}}\right)_{11}
   \quad (\because [E(a)]_{\mathbb{R}} = [\exp(a)]_{\mathbb{R}}) \\
&= \exp(a)
   \quad (\because \blkref{def_one_by_one_matrix})
\end{aligned}`,
      ),
      paragraph(["である。よって"]),
      displayMath(
        String.raw`\begin{aligned}
\exp(a)
&= E(a)
   \quad (\because \text{上の } E(a) = \exp(a)) \\
&\ge E_1(a)
   \quad (\because \blkref{real_exp_series_converges}\text{ (2)}) \\
&= 1 + a
   \quad (\because E_1(a) = \tfrac{a^0}{0!} + \tfrac{a^1}{1!}\text{。}\blkref{def_factorial}\ \text{の}\ 0! := 1\ \text{と}\ 1! = (0+1)\cdot 0! = 1) \\
&> 1
   \quad (\because a > 0)
\end{aligned}`,
      ),
      paragraph([
        "Step 2。",
        math(String.raw`x < y`),
        " より ",
        math(String.raw`y - x \in \mathbb{R}`),
        " は ",
        math(String.raw`y - x > 0`),
        " を満たすので、Step 1 を ",
        math(String.raw`a := y - x`),
        " に適用して ",
        math(String.raw`\exp(y - x) > 1`),
        " である。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\exp(y)
&= \exp\bigl(x + (y-x)\bigr)
   \quad (\because x + (y - x) = y) \\
&= \exp(x)\exp(y-x)
   \quad (\because \blkref{scalar_exp_product}) \\
&> \exp(x)\cdot 1
   \quad (\because \exp(y-x) > 1 \text{ の両辺に } \exp(x) > 0\ \blkref{real_exp_positive}\text{ を掛ける}) \\
&= \exp(x)
   \quad (\because 1 \text{ は乗法の単位元})
\end{aligned}`,
      ),
    ],
    conversion: { status: "added", notes: ["実数の exp を行列の exp から定義したことに伴い置いた。"] },
  },
  {
    id: "exp_linear_map_012_claim_complex_exp_of_real_argument",
    kind: "claim",
    origin: { path: "structured-latex/content/003_exp_linear_map.ts", ordinal: 12 },
    title: { text: "実数の exp と複素数の exp は実数上で一致する" },
    labels: ["complex_exp_of_real_argument"],
    statement: [
      paragraph([
        math(String.raw`x \in \mathbb{R}`),
        " について、",
        ref("inclusion_rr_to_cc"),
        " の記法で",
      ]),
      displayMath(String.raw`\exp\!\left(x_{\mathbb{C}}\right) = \left(\exp(x)\right)_{\mathbb{C}}`),
      paragraph([
        "が成り立つ。左辺は複素数の exp、右辺の内側は実数の exp である（",
        ref("def_scalar_exp"),
        "）。",
      ]),
    ],
    proof: [
      paragraph([
        "準備。",
        math(String.raw`a, b \in \mathbb{R}`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
a_{\mathbb{C}} + b_{\mathbb{C}}
&= (a,0) + (b,0)
   \quad (\because \blkref{inclusion_rr_to_cc}) \\
&= (a+b,\ 0+0)
   \quad (\because \blkref{definition_of_cc}\text{ の和}) \\
&= (a+b,\ 0)
   \quad (\because 0+0 = 0) \\
&= (a+b)_{\mathbb{C}}
   \quad (\because \blkref{inclusion_rr_to_cc})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
a_{\mathbb{C}}\,b_{\mathbb{C}}
&= (a,0)\,(b,0)
   \quad (\because \blkref{inclusion_rr_to_cc}) \\
&= (ab - 0\cdot 0,\ a\cdot 0 + 0\cdot b)
   \quad (\because \blkref{definition_of_cc}\text{ の積}) \\
&= (ab - 0,\ a\cdot 0 + 0\cdot b)
   \quad (\because \blkref{real_zero_times_is_zero}\ (x \to 0)) \\
&= (ab - 0,\ 0 + 0\cdot b)
   \quad (\because \blkref{real_times_zero_is_zero}\ (x \to a)) \\
&= (ab - 0,\ 0 + 0)
   \quad (\because \blkref{real_zero_times_is_zero}\ (x \to b)) \\
&= (ab,\ 0 + 0)
   \quad (\because \blkref{real_minus_zero_is_self}\ (a \to ab)) \\
&= (ab,\ 0)
   \quad (\because 0+0 = 0) \\
&= (ab)_{\mathbb{C}}
   \quad (\because \blkref{inclusion_rr_to_cc})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
a_{\mathbb{C}} - b_{\mathbb{C}}
&= a_{\mathbb{C}} + \left(-b_{\mathbb{C}}\right)
   \quad (\because \mathbb{C}\text{ の差は加法の逆元を足すこと}) \\
&= a_{\mathbb{C}} + (-1)_{\mathbb{C}}\, b_{\mathbb{C}}
   \quad (\because \blkref{multiply_by_minus_one}\text{。}-1_{\mathbb{C}} \text{ は }\blkref{inclusion_rr_to_cc}\text{ の略記 } r_{\mathbb{C}} \text{ の } r = -1) \\
&= a_{\mathbb{C}} + \left((-1)\,b\right)_{\mathbb{C}}
   \quad (\because \text{上の積の鎖}) \\
&= \left(a + (-1)\,b\right)_{\mathbb{C}}
   \quad (\because \text{上の和の鎖}) \\
&= (a-b)_{\mathbb{C}}
   \quad (\because \text{実数の四則})
\end{aligned}`,
      ),
      paragraph([
        "次に、",
        math(String.raw`m \in \mathbb{Z}_{\ge 0}`),
        " について ",
        math(String.raw`\left(x_{\mathbb{C}}\right)^m = \left(x^m\right)_{\mathbb{C}}`),
        " を ",
        math(String.raw`m`),
        " に関する帰納法で示す（冪の約束 ",
        math(String.raw`x^0 := 1`),
        "、",
        math(String.raw`x^{m+1} := x^m\,x`),
        " は ",
        ref("scalar_exp_is_limit_of_partial_sums"),
        " のもので、左辺は ",
        math(String.raw`K = \mathbb{C}`),
        "、右辺の内側は ",
        math(String.raw`K = \mathbb{R}`),
        " の冪である）。",
        math(String.raw`m = 0`),
        " では",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left(x_{\mathbb{C}}\right)^0
&= 1_{\mathbb{C}}
   \quad (\because \text{冪の約束 } x^0 := 1 \text{ を } K = \mathbb{C} \text{ で。}\blkref{scalar_exp_is_limit_of_partial_sums}) \\
&= \left(x^0\right)_{\mathbb{C}}
   \quad (\because 1_{\mathbb{C}} \text{ は }\blkref{inclusion_rr_to_cc}\text{ の略記 } r_{\mathbb{C}} \text{ の } r = 1\text{ と、冪の約束 } x^0 := 1 \text{ を } K = \mathbb{R} \text{ で。}\blkref{scalar_exp_is_limit_of_partial_sums})
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`m`),
        " で成り立つと仮定すると",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left(x_{\mathbb{C}}\right)^{m+1}
&= \left(x_{\mathbb{C}}\right)^m x_{\mathbb{C}}
   \quad (\because \text{冪の約束 } x^{m+1} := x^m\,x \text{ を } K = \mathbb{C} \text{ で。}\blkref{scalar_exp_is_limit_of_partial_sums}) \\
&= \left(x^m\right)_{\mathbb{C}}\, x_{\mathbb{C}}
   \quad (\because \text{帰納法の仮定}) \\
&= \left(x^m\,x\right)_{\mathbb{C}}
   \quad (\because \text{上の積の鎖}) \\
&= \left(x^{m+1}\right)_{\mathbb{C}}
   \quad (\because \text{冪の約束 } x^{m+1} := x^m\,x \text{ を } K = \mathbb{R} \text{ で。}\blkref{scalar_exp_is_limit_of_partial_sums})
\end{aligned}`,
      ),
      paragraph([
        "である。よって ",
        math(String.raw`m \in \mathbb{Z}_{\ge 0}`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\frac{\left(x_{\mathbb{C}}\right)^m}{m!}
&= \left(\frac{1}{m!}\right)_{\mathbb{C}}\left(x_{\mathbb{C}}\right)^m
   \quad (\because K = \mathbb{C} \text{ の } x^m/m! \text{ は実数係数 } 1/m! \text{ を }\blkref{inclusion_rr_to_cc}\text{ で掛けたもの。}\blkref{scalar_exp_is_limit_of_partial_sums}\text{ の Step 2、}\blkref{def_exp}) \\
&= \left(\frac{1}{m!}\right)_{\mathbb{C}}\left(x^m\right)_{\mathbb{C}}
   \quad (\because \text{上の } \left(x_{\mathbb{C}}\right)^m = \left(x^m\right)_{\mathbb{C}}) \\
&= \left(\frac{1}{m!}\,x^m\right)_{\mathbb{C}}
   \quad (\because \text{上の積の鎖}) \\
&= \left(\frac{x^m}{m!}\right)_{\mathbb{C}}
   \quad (\because \text{実数の四則})
\end{aligned}`,
      ),
      paragraph([
        "である。",
        math(String.raw`N \in \mathbb{Z}_{\ge 0}`),
        " について ",
        math(String.raw`E_N := \sum_{m=0}^{N}\frac{x^m}{m!} \in \mathbb{R}`),
        " とおき、",
        math(String.raw`\sum_{m=0}^{N}\frac{\left(x_{\mathbb{C}}\right)^m}{m!} = \left(E_N\right)_{\mathbb{C}}`),
        " を ",
        math(String.raw`N`),
        " に関する帰納法で示す。",
        math(String.raw`N = 0`),
        " では",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\sum_{m=0}^{0}\frac{\left(x_{\mathbb{C}}\right)^m}{m!}
&= \frac{\left(x_{\mathbb{C}}\right)^0}{0!}
   \quad (\because \text{和は } m = 0 \text{ の 1 項だけ}) \\
&= \left(\frac{x^0}{0!}\right)_{\mathbb{C}}
   \quad (\because \text{上の項の鎖}) \\
&= \left(E_0\right)_{\mathbb{C}}
   \quad (\because E_0 \text{ の定義})
\end{aligned}`,
      ),
      paragraph([
        math(String.raw`N`),
        " で成り立つと仮定すると",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\sum_{m=0}^{N+1}\frac{\left(x_{\mathbb{C}}\right)^m}{m!}
&= \sum_{m=0}^{N}\frac{\left(x_{\mathbb{C}}\right)^m}{m!} + \frac{\left(x_{\mathbb{C}}\right)^{N+1}}{(N+1)!}
   \quad (\because \text{有限和の最後の項を分ける}) \\
&= \left(E_N\right)_{\mathbb{C}} + \frac{\left(x_{\mathbb{C}}\right)^{N+1}}{(N+1)!}
   \quad (\because \text{帰納法の仮定}) \\
&= \left(E_N\right)_{\mathbb{C}} + \left(\frac{x^{N+1}}{(N+1)!}\right)_{\mathbb{C}}
   \quad (\because \text{上の項の鎖}) \\
&= \left(E_N + \frac{x^{N+1}}{(N+1)!}\right)_{\mathbb{C}}
   \quad (\because \text{上の和の鎖}) \\
&= \left(E_{N+1}\right)_{\mathbb{C}}
   \quad (\because E_{N+1} \text{ の定義と、有限和の最後の項を分ける})
\end{aligned}`,
      ),
      paragraph([
        "である。また ",
        math(String.raw`u, v, w \in \mathbb{C}`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
[u]_{\mathbb{C}} - [v]_{\mathbb{C}}
&= \left[\left([u]_{\mathbb{C}} - [v]_{\mathbb{C}}\right)_{11}\right]_{\mathbb{C}}
   \quad (\because \text{1 行 1 列の行列は成分だけで決まる。}\blkref{def_one_by_one_matrix}) \\
&= \left[\left([u]_{\mathbb{C}}\right)_{11} - \left([v]_{\mathbb{C}}\right)_{11}\right]_{\mathbb{C}}
   \quad (\because \blkref{def_matrix_difference}\text{ を } m = p = 1,\ i = k = 1 \text{ で}) \\
&= [u - v]_{\mathbb{C}}
   \quad (\because \blkref{def_one_by_one_matrix})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
\left\|[w]_{\mathbb{C}}\right\|
&= \sqrt{\sum_{i=1}^{1}\sum_{j=1}^{1}\left|\left([w]_{\mathbb{C}}\right)_{ij}\right|^2}^{\,(\mathbb{R}_{\ge 0})}
   \quad (\because \blkref{def_matrix_norm}\text{ を } n = 1 \text{ で}) \\
&= \sqrt{\left|\left([w]_{\mathbb{C}}\right)_{11}\right|^2}^{\,(\mathbb{R}_{\ge 0})}
   \quad (\because \text{和は } i = j = 1 \text{ の 1 項だけ}) \\
&= \sqrt{|w|^2}^{\,(\mathbb{R}_{\ge 0})}
   \quad (\because \blkref{def_one_by_one_matrix}) \\
&= |w|
   \quad (\because |w| \in \mathbb{R}_{\ge 0} \text{ かつ } |w|^2 = |w|^2 \text{ なので、}\blkref{definition_of_sqrt_r_positive}\text{ の値の一意性。}\blkref{sqrt_nonnegative_existence_uniqueness})
\end{aligned}`,
      ),
      paragraph([
        "である。以下の ",
        math(String.raw`\exp(x) \in \mathbb{R}`),
        " と ",
        math(String.raw`\exp(x_{\mathbb{C}}) \in \mathbb{C}`),
        " は極限で定まる量であり、ここで ",
        math(String.raw`\mathbb{R}`),
        " へ脱出している（理由: 極限。",
        ref("def_exp"),
        "）。部分和 ",
        math(String.raw`E_N`),
        " は有限和である。以上を使うと、",
        math(String.raw`N \in \mathbb{Z}_{\ge 0}`),
        " について",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\left\|\left[\left(E_N\right)_{\mathbb{C}}\right]_{\mathbb{C}} - \left[\left(\exp(x)\right)_{\mathbb{C}}\right]_{\mathbb{C}}\right\|
&= \left\|\left[\left(E_N\right)_{\mathbb{C}} - \left(\exp(x)\right)_{\mathbb{C}}\right]_{\mathbb{C}}\right\|
   \quad (\because \text{上の } [u]_{\mathbb{C}} - [v]_{\mathbb{C}} = [u - v]_{\mathbb{C}}) \\
&= \left|\left(E_N\right)_{\mathbb{C}} - \left(\exp(x)\right)_{\mathbb{C}}\right|
   \quad (\because \text{上の } \|[w]_{\mathbb{C}}\| = |w|) \\
&= \left|\left(E_N - \exp(x)\right)_{\mathbb{C}}\right|
   \quad (\because \text{上の差の鎖}) \\
&= \left|E_N - \exp(x)\right|
   \quad (\because \blkref{abs_basic_properties}\text{ (6)}) \\
&= \left|\sum_{m=0}^{N}\frac{x^m}{m!} - \exp(x)\right|
   \quad (\because E_N \text{ の定義}) \\
&\to 0 \quad (N \to \infty)
   \quad (\because \blkref{scalar_exp_is_limit_of_partial_sums}\text{ を } K = \mathbb{R} \text{ で。}\blkref{def_matrix_norm}\text{ の } K \text{ の列の収束})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
\left\|\left[\left(E_N\right)_{\mathbb{C}}\right]_{\mathbb{C}} - \left[\exp\!\left(x_{\mathbb{C}}\right)\right]_{\mathbb{C}}\right\|
&= \left\|\left[\left(E_N\right)_{\mathbb{C}} - \exp\!\left(x_{\mathbb{C}}\right)\right]_{\mathbb{C}}\right\|
   \quad (\because \text{上の } [u]_{\mathbb{C}} - [v]_{\mathbb{C}} = [u - v]_{\mathbb{C}}) \\
&= \left|\left(E_N\right)_{\mathbb{C}} - \exp\!\left(x_{\mathbb{C}}\right)\right|
   \quad (\because \text{上の } \|[w]_{\mathbb{C}}\| = |w|) \\
&= \left|\sum_{m=0}^{N}\frac{\left(x_{\mathbb{C}}\right)^m}{m!} - \exp\!\left(x_{\mathbb{C}}\right)\right|
   \quad (\because \text{上の部分和の鎖}) \\
&\to 0 \quad (N \to \infty)
   \quad (\because \blkref{scalar_exp_is_limit_of_partial_sums}\text{ を } K = \mathbb{C} \text{ で。}\blkref{def_matrix_norm}\text{ の } K \text{ の列の収束})
\end{aligned}`,
      ),
      paragraph([
        "である。",
        ref("def_matrix_norm"),
        " の意味で ",
        math(String.raw`\left[\left(E_N\right)_{\mathbb{C}}\right]_{\mathbb{C}} \to \left[\left(\exp(x)\right)_{\mathbb{C}}\right]_{\mathbb{C}}`),
        " かつ ",
        math(String.raw`\left[\left(E_N\right)_{\mathbb{C}}\right]_{\mathbb{C}} \to \left[\exp\!\left(x_{\mathbb{C}}\right)\right]_{\mathbb{C}}`),
        " だから、",
        ref("matrix_norm_triangle_inequality"),
        " (4) の極限の一意性より ",
        math(String.raw`\left[\exp\!\left(x_{\mathbb{C}}\right)\right]_{\mathbb{C}} = \left[\left(\exp(x)\right)_{\mathbb{C}}\right]_{\mathbb{C}}`),
        " であり、",
      ]),
      displayMath(
        String.raw`\begin{aligned}
\exp\!\left(x_{\mathbb{C}}\right)
&= \left(\left[\exp\!\left(x_{\mathbb{C}}\right)\right]_{\mathbb{C}}\right)_{11}
   \quad (\because \blkref{def_one_by_one_matrix}) \\
&= \left(\left[\left(\exp(x)\right)_{\mathbb{C}}\right]_{\mathbb{C}}\right)_{11}
   \quad (\because \left[\exp\!\left(x_{\mathbb{C}}\right)\right]_{\mathbb{C}} = \left[\left(\exp(x)\right)_{\mathbb{C}}\right]_{\mathbb{C}}) \\
&= \left(\exp(x)\right)_{\mathbb{C}}
   \quad (\because \blkref{def_one_by_one_matrix})
\end{aligned}`,
      ),
      paragraph(["である。"]),
    ],
    conversion: { status: "added", notes: ["実数の exp と複素数の exp を別々の写像として定義したので、両者の関係を主張として置いた。", "2026-11-01: 1 行 1 列の複素行列の差の鎖で名前だけの根拠だった「行列の差は成分ごと」を、行列の差の定義 def_matrix_difference へのラベル参照に替えた。式と段は変えていない。", "2026-11-15（Lean の通しの証明のゴールラインの確認）: 準備の積の鎖の (ab − 0·0, a·0 + 0·b) = (ab, 0) の行は、ℝ の 0·0 = 0・a·0 = 0・0·b = 0 と ab − 0 = ab・0 + 0 = 0 を名前だけの根拠 1 つで束ねていたので、real_zero_times_is_zero（x → 0）・real_times_zero_is_zero（x → a）・real_zero_times_is_zero（x → b）・ℝ で u − 0 = u（u → ab）・0 + 0 = 0 の 5 行に割った（鎖の両端は不変）。Lean の具体版は無い（Lean は mathlib の Complex.ofReal_exp を引く）。数値検証: sagemath/check/complex_exp_of_real_argument/check_preparation_sum_product_difference.sage。", "2026-11-15（Lean の通しの証明のゴールラインの確認）: 同じ鎖の名前だけの根拠「ℝ で u − 0 = u（u → ab）」を real_minus_zero_is_self（a → ab）の参照に替えた（式は不変）。"] },
  },
  {
    id: "calc_formulae_definition_cosh_sinh",
    kind: "definition",
    origin: { path: "structured-latex/content/000_calculation_formulae_00_09.ts", ordinal: 1 },
    title: { text: "双曲線余弦と双曲線正弦" },
    labels: ["def_cosh_sinh"],
    statement: [
      paragraph([math(String.raw`x\in\mathbb R`), " に対して、", ref("def_scalar_exp"), " の実数の exp を使い"]),
      displayMath(String.raw`\cosh x:=\frac{\exp(x)+\exp(-x)}2,\qquad \sinh x:=\frac{\exp(x)-\exp(-x)}2`),
      paragraph(["と定める。"]),
    ],
    conversion: { status: "added", notes: ["双曲線関数の定義と、その性質を依存境界で分離した。", "定義のない実数値の指数関数を使っていたので、実数の exp（labels: def_scalar_exp）を引く形にし、計算公式の章から実数の exp の直後へ移した。"] },
  },
  {
    id: "calc_formulae_000_cosh_sinh_product",
    kind: "theorem",
    origin: { path: "_old/typst/parts/000_計算公式/000_theorem_cosh_sinhの掛け算.typ", ordinal: 1 },
    title: { tex: "\\cosh,\\sinh\\text{の掛け算}" },
    labels: ["cosh_sinh_product"],
    statement: [
      paragraph([ref("def_cosh_sinh"), " の記号を用いる。"]),
      displayMath("\\forall a,b\\in\\mathbb{R}"),
      displayMath(String.raw`\begin{aligned}
\cosh(a)\sinh(b) &= \frac{1}{2}\left(\sinh(a+b)-\sinh(a-b)\right) \\
\cosh(a)\cosh(b) &= \frac{1}{2}\left(\cosh(a+b)+\cosh(a-b)\right)
\end{aligned}`),
    ],
    proof: [
      paragraph([
        math(String.raw`a,b\in\mathbb R`), " なので ", math(String.raw`-a,\ -b,\ a+b,\ a-b\in\mathbb R`),
        " であり、以下に現れる exp はすべて ", ref("def_scalar_exp"), " の実数の exp である。",
      ]),
      paragraph(["1 つめの等式。"]),
      displayMath(String.raw`\begin{aligned}
\cosh(a)\sinh(b)
&=
\frac{\exp(a)+\exp(-a)}{2}
\cdot
\frac{\exp(b)-\exp(-b)}{2}
&&(\because\ \cosh,\ \sinh\ \text{の定義。}\blkref{def_cosh_sinh})
\\
&=
\frac{1}{4}
\bigl(\exp(a)+\exp(-a)\bigr)
\bigl(\exp(b)-\exp(-b)\bigr)
&&(\because\ \text{分数の積})
\\
&=
\frac{1}{4}
\bigl(
\exp(a)\exp(b)
-\exp(a)\exp(-b)
+\exp(-a)\exp(b)
-\exp(-a)\exp(-b)
\bigr)
&&(\because\ \text{分配律})
\\
&=
\frac{1}{4}
\bigl(
\exp(a+b)
-\exp(a+(-b))
+\exp((-a)+b)
-\exp((-a)+(-b))
\bigr)
&&(\because\ \exp(s)\exp(t)=\exp(s+t)\ \text{を 4 箇所へ。}\blkref{scalar_exp_product})
\\
&=
\frac{1}{4}
\bigl(
\exp(a+b)
-\exp(a-b)
+\exp(-(a-b))
-\exp(-(a+b))
\bigr)
&&(\because\ a+(-b)=a-b,\ (-a)+b=-(a-b),\ (-a)+(-b)=-(a+b))
\\
&=
\frac{1}{4}
\Bigl(
\bigl(\exp(a+b)-\exp(-(a+b))\bigr)
-
\bigl(\exp(a-b)-\exp(-(a-b))\bigr)
\Bigr)
&&(\because\ \text{項の並べ替えとくくり})
\\
&=
\frac{1}{2}\cdot\frac{1}{2}
\Bigl(
\bigl(\exp(a+b)-\exp(-(a+b))\bigr)
-
\bigl(\exp(a-b)-\exp(-(a-b))\bigr)
\Bigr)
&&(\because\ \tfrac14=\tfrac12\cdot\tfrac12)
\\
&=
\frac{1}{2}
\left(
\frac{\exp(a+b)-\exp(-(a+b))}{2}
-
\frac{\exp(a-b)-\exp(-(a-b))}{2}
\right)
&&(\because\ \text{分配律})
\\
&=
\frac{1}{2}
\left(
\sinh(a+b)-\sinh(a-b)
\right)
&&(\because\ \sinh\ \text{の定義を 2 箇所へ。}\blkref{def_cosh_sinh})
\end{aligned}`),
      paragraph(["2 つめの等式。"]),
      displayMath(String.raw`\begin{aligned}
\cosh(a)\cosh(b)
&=
\frac{\exp(a)+\exp(-a)}{2}
\cdot
\frac{\exp(b)+\exp(-b)}{2}
&&(\because\ \cosh\ \text{の定義。}\blkref{def_cosh_sinh})
\\
&=
\frac{1}{4}
\bigl(\exp(a)+\exp(-a)\bigr)
\bigl(\exp(b)+\exp(-b)\bigr)
&&(\because\ \text{分数の積})
\\
&=
\frac{1}{4}
\bigl(
\exp(a)\exp(b)
+\exp(a)\exp(-b)
+\exp(-a)\exp(b)
+\exp(-a)\exp(-b)
\bigr)
&&(\because\ \text{分配律})
\\
&=
\frac{1}{4}
\bigl(
\exp(a+b)
+\exp(a+(-b))
+\exp((-a)+b)
+\exp((-a)+(-b))
\bigr)
&&(\because\ \exp(s)\exp(t)=\exp(s+t)\ \text{を 4 箇所へ。}\blkref{scalar_exp_product})
\\
&=
\frac{1}{4}
\bigl(
\exp(a+b)
+\exp(a-b)
+\exp(-(a-b))
+\exp(-(a+b))
\bigr)
&&(\because\ a+(-b)=a-b,\ (-a)+b=-(a-b),\ (-a)+(-b)=-(a+b))
\\
&=
\frac{1}{4}
\Bigl(
\bigl(\exp(a+b)+\exp(-(a+b))\bigr)
+
\bigl(\exp(a-b)+\exp(-(a-b))\bigr)
\Bigr)
&&(\because\ \text{項の並べ替えとくくり})
\\
&=
\frac{1}{2}\cdot\frac{1}{2}
\Bigl(
\bigl(\exp(a+b)+\exp(-(a+b))\bigr)
+
\bigl(\exp(a-b)+\exp(-(a-b))\bigr)
\Bigr)
&&(\because\ \tfrac14=\tfrac12\cdot\tfrac12)
\\
&=
\frac{1}{2}
\left(
\frac{\exp(a+b)+\exp(-(a+b))}{2}
+
\frac{\exp(a-b)+\exp(-(a-b))}{2}
\right)
&&(\because\ \text{分配律})
\\
&=
\frac{1}{2}
\left(
\cosh(a+b)+\cosh(a-b)
\right)
&&(\because\ \cosh\ \text{の定義を 2 箇所へ。}\blkref{def_cosh_sinh})
\end{aligned}`),
    ],
  },
  {
    id: "calc_formulae_000b_claim_cosh_sinh_basic_properties",
    kind: "claim",
    origin: { path: "structured-latex/content/000_calculation_formulae_00_09.ts", ordinal: 1 },
    title: { tex: String.raw`\cosh,\ \sinh\text{ の基本性質}` },
    labels: ["cosh_sinh_basic_properties"],
    lean: ["Ising2D.cosh_sinh_basic_properties_1", "Ising2D.cosh_sinh_basic_properties_2", "Ising2D.cosh_sinh_basic_properties_3", "Ising2D.cosh_sub_sinh_eq_exp_neg", "Ising2D.cosh_add_sinh_eq_exp", "Ising2D.cosh_sub_sinh_pos", "Ising2D.real_cosh_gt_sinh", "Ising2D.two_cosh_pos", "Ising2D.cosh_pos_of_two_cosh_pos", "Ising2D.real_neg_lt_zero_of_pos", "Ising2D.real_exp_neg_lt_one", "Ising2D.real_one_lt_exp", "Ising2D.real_exp_sub_exp_neg_pos", "Ising2D.real_sinh_pos_of_pos"],
    statement: [
      paragraph([
        ref("def_cosh_sinh"), " の ", math(String.raw`x\in\mathbb R`), " における値について、次が成り立つ。",
      ]),
      list([
        [
          "(1) ",
          math(String.raw`\cosh x - \sinh x = \exp(-x) > 0`),
          " かつ ",
          math(String.raw`\cosh x + \sinh x = \exp(x) > 0`),
          "。特に ",
          math(String.raw`\cosh x > 0`),
          " かつ ",
          math(String.raw`\cosh x > \sinh x`),
          "。",
        ],
        ["(2) ", math(String.raw`(\cosh x)^2 - (\sinh x)^2 = 1`), "。"],
        [
          "(3) ",
          math(String.raw`x > 0`),
          " ならば ",
          math(String.raw`\cosh x > \sinh x > 0`),
          "。",
        ],
        [
          "(4) ",
          math(String.raw`a, b \in \mathbb{R}_{>0}`),
          " について ",
          math(String.raw`a^2 = b^2 \iff a = b`),
          "。",
        ],
      ]),
    ],
    proof: [
      paragraph(["(1) の証明。"]),
      displayMath(
        String.raw`\begin{aligned}
\cosh x - \sinh x
&= \frac{\exp(x) + \exp(-x)}{2} - \frac{\exp(x) - \exp(-x)}{2}
&&(\because\ \cosh,\ \sinh\ \text{の定義})\\
&= \frac{\bigl(\exp(x) + \exp(-x)\bigr) - \bigl(\exp(x) - \exp(-x)\bigr)}{2}
&&(\because\ \text{分母の等しい分数の差})\\
&= \frac{2\exp(-x)}{2}
&&(\because\ \text{分子の整理})\\
&= \exp(-x)
&&(\because\ \text{約分})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
\cosh x + \sinh x
&= \frac{\exp(x) + \exp(-x)}{2} + \frac{\exp(x) - \exp(-x)}{2}
&&(\because\ \cosh,\ \sinh\ \text{の定義})\\
&= \frac{\bigl(\exp(x) + \exp(-x)\bigr) + \bigl(\exp(x) - \exp(-x)\bigr)}{2}
&&(\because\ \text{分母の等しい分数の和})\\
&= \frac{2\exp(x)}{2}
&&(\because\ \text{分子の整理})\\
&= \exp(x)
&&(\because\ \text{約分})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
\cosh x - \sinh x
&= \exp(-x)
&&(\because\ \text{上の第 1 式})\\
&> 0
&&(\because\ \exp\ \text{の正値性。}\blkref{real_exp_positive})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
\cosh x - \sinh x > 0
&\Longrightarrow \cosh x > \sinh x
&&(\because\ \text{両辺に}\ \sinh x\ \text{を加える})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
2\cosh x
&= (\cosh x - \sinh x) + (\cosh x + \sinh x)
&&(\because\ \text{右辺の整理})\\
&= \exp(-x) + \exp(x)
&&(\because\ \text{上の 2 式})\\
&> 0
&&(\because\ \exp\ \text{の正値性。}\blkref{real_exp_positive})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
2\cosh x > 0
&\Longrightarrow \cosh x > 0
&&(\because\ \text{両辺を}\ 2 > 0\ \text{で割る})
\end{aligned}`,
      ),
      paragraph(["(2) の証明。"]),
      displayMath(
        String.raw`\begin{aligned}
(\cosh x)^2 - (\sinh x)^2
&= (\cosh x - \sinh x)(\cosh x + \sinh x)
&&(\because\ \text{2 乗の差の因数分解})\\
&= \exp(-x)\exp(x)
&&(\because\ \text{(1) の 2 式})\\
&= \exp(-x + x)
&&(\because\ \blkref{scalar_exp_product})\\
&= \exp(0)
&&(\because\ -x + x = 0)\\
&= 1
&&(\because\ \blkref{scalar_exp_zero})
\end{aligned}`,
      ),
      paragraph(["(3) の証明。"]),
      displayMath(
        String.raw`\begin{aligned}
x>0
&\Longrightarrow -x<0
&&(\because\ \text{両辺に }-1<0\text{ を掛けると不等号の向きが反転する})\\
x>0
&\Longrightarrow 0<x
&&(\because\ \text{同じ不等式の左右を入れ替える})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
\exp(-x)
&< \exp(0)
&&(\because\ -x < 0\ \text{と}\ \blkref{real_exp_strictly_increasing})\\
&= 1
&&(\because\ \blkref{scalar_exp_zero})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
1
&= \exp(0)
&&(\because\ \blkref{scalar_exp_zero})\\
&< \exp(x)
&&(\because\ 0 < x\ \text{と}\ \blkref{real_exp_strictly_increasing})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
\exp(-x)<1<\exp(x)
&\Longrightarrow \exp(-x)<\exp(x)
&&(\because\ \mathbb R\text{ の順序の推移律})\\
&\Longrightarrow \exp(x)-\exp(-x)>0
&&(\because\ \text{両辺に }-\exp(-x)\text{ を加える})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
\sinh x
&= \frac{\exp(x) - \exp(-x)}{2}
&&(\because\ \sinh\ \text{の定義})\\
&> 0
&&(\because\ \text{正の実数を}\ 2 > 0\ \text{で割った値は正})
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
\cosh x>\sinh x\ \land\ \sinh x>0
&\Longrightarrow \cosh x>\sinh x>0
&&(\because\ \text{(1) と直前の不等式})
\end{aligned}`,
      ),
      paragraph([
        "(4) の証明。両方向を別々に示すので、ここは一続きの式にしない。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
a=b
&\Longrightarrow a^2=b^2
&&(\because\ \text{等しい実数を二乗しても等しい})
\end{aligned}`,
      ),
      paragraph([
        "逆に ",
        math(String.raw`a^2 = b^2`),
        " とする。",
      ]),
      displayMath(
        String.raw`\begin{aligned}
(a - b)(a + b)
&= a^2 - b^2
&&(\because\ \text{2 乗の差の因数分解})\\
&= 0
&&(\because\ a^2 = b^2)
\end{aligned}`,
      ),
      displayMath(
        String.raw`\begin{aligned}
a>0\ \land\ b>0
&\Longrightarrow a+b>0
&&(\because\ \text{正の実数の和は正})\\
&\Longrightarrow a+b\ne0
&&(\because\ \text{正の実数は }0\text{ でない})\\
(a-b)(a+b)=0\ \land\ a+b\ne0
&\Longrightarrow a-b=0
&&(\because\ \mathbb R\text{ は整域})\\
&\Longrightarrow a=b
&&(\because\ \text{両辺に }b\text{ を加える})
\end{aligned}`,
      ),
    ],
    conversion: {
      status: "added",
      notes: [
        "原文（Typst）に対応ブロックは無い。cosh, sinh の定義から直ちに従う基本性質" +
          "（cosh - sinh = e^{-x} > 0、cosh^2 - sinh^2 = 1、x>0 での正値性、正実数の自乗の単射性）は、" +
          "008_TV1_hatZ_hatY_part2 の γ_1 の偏角・臨界条件 c_1 = s_1 c_2 ⟺ s_1 s_2 = 1 の証明で必要になるが、" +
          "従来どのブロックにも主張として置かれていなかったため、cosh, sinh の積公式" +
          "（calc_formulae_000_cosh_sinh_product）の直後に追加した。",
        "計算公式の章から実数の exp の直後へ移し、前提として列挙していた指数関数の性質（積公式・exp(0)=1・正値性・狭義単調増加）を、実数の exp の主張への参照に置き換えた。",
      ],
    },
  },
]);
