/**
 * 代数的固有値の章と道具の章の、どの主定理の証明の閉包にも入らない主張を本文から移した参照用ノート。
 */
import { defineNotes, displayMath, math, paragraph, ref } from "../schema.ts";

export default defineNotes([
  {
    id: "note_algebraic_eigenvalue_claim_first_root_of_unity_set_archived",
    targets: ["def_root_of_unity_set"],
    title: { text: "参照用: 1 乗して 1 になる代数的数は 1 だけである（本文から退避）" },
    body: [
      paragraph(["旧主張「1 乗して 1 になる代数的数は 1 だけである」。どの主定理の証明の閉包にも入らないので本文に置かない。本文のどの証明もこの主張を引かない。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/algebraic-eigenvalue-unused-claims/FirstRootOfUnitySet*.lean、SageMath の検算は sagemath/archive/first-root-of-unity-set に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph(["元の主張:"]),
                              paragraph([
                                ref("def_root_of_unity_set"), " の ", math(String.raw`\mu_1`),
                                " は、体 ", math(String.raw`\overline{\mathbb{Q}}`), "（",
                                ref("def_algebraic_numbers"), "）の積の単位元 ", math(String.raw`1`),
                                " だけからなる集合である。すなわち",
                              ]),
                              displayMath(String.raw`\mu_1=\{1\}`),
                              paragraph([
                                "である。したがって ", math(String.raw`t+\widehat{-1}`),
                                " は相異なる根を 1 個持つ。これは、",
                                math(String.raw`t^{\,n}+\widehat{-1}`), " が相異なる根を ",
                                math(String.raw`n`), " 個持つことを示す帰納法の出発点である。",
                              ]),
      paragraph(["元の証明:"]),
                              paragraph([
                                "集合の等号を両包含で示す。まず ", math(String.raw`w\in\mu_1`),
                                " を任意に取る。",
                              ]),
                              displayMath(String.raw`\begin{aligned}
w
&=w^{\,1}
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の元の 1 乗}\bigr)\\
&=1
&&\bigl(\because\ w\in\mu_1\ \text{と}\ \blkref{def_root_of_unity_set}\bigr)
\end{aligned}`),
                              paragraph([
                                "ゆえに ", math(String.raw`w\in\{1\}`), " であり、",
                                math(String.raw`\mu_1\subseteq\{1\}`), " である。逆に、",
                                math(String.raw`w\in\{1\}`), " を任意に取る。すると ",
                                math(String.raw`w=1`), " なので、",
                              ]),
                              displayMath(String.raw`\begin{aligned}
w^{\,1}
&=1^{\,1}
&&\bigl(\because\ w=1\bigr)\\
&=1
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の積の単位元の 1 乗}\bigr)
\end{aligned}`),
                              displayMath(String.raw`w\in\mu_1
\quad\bigl(\because\ w^{\,1}=1,\ \blkref{def_root_of_unity_set}\bigr)`),
                              paragraph([
                                math(String.raw`\{1\}\subseteq\mu_1`), " である。両包含から求める集合の等号を得る。",
                                "この議論に実数体も複素数体も現れない。",
                              ]),
    ],
  },
  {
    id: "note_algebraic_eigenvalue_claim_orbit_sum_divides_pow_L_archived",
    targets: ["def_row_config_orbit_set"],
    title: { text: "参照用: 軌道ごとの和は、格子の一辺を指数とする冪と単位元の逆元との和の因子である（本文から退避）" },
    body: [
      paragraph(["旧主張「軌道ごとの和は、格子の一辺を指数とする冪と単位元の逆元との和の因子である」。どの主定理の証明の閉包にも入らないので本文に置かない。この主張を引いていたのは、既に参照用ノートへ移した「シフト行列の特性多項式は、t^L - 1 の軌道の個数乗を割り切る」だけである。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/algebraic-eigenvalue-unused-claims/OrbitSumDividesPowL*.lean、SageMath の検算は sagemath/archive/orbit-sum-divides-pow-L に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph(["元の主張:"]),
                        paragraph([
                          "軌道 ",
                          math(String.raw`O\in\mathcal{O}_L`),
                          "（",
                          ref("def_row_config_orbit_set"),
                          "）を任意に取る。このとき ",
                          math(String.raw`L=\lvert O\rvert\cdot k`),
                          " を満たす ",
                          math(String.raw`k\in\mathbb{N}`),
                          " が存在し、その ",
                          math(String.raw`k`),
                          " について",
                        ]),
                        displayMath(
                          String.raw`t^{L}+\iota\bigl(-\kappa(1)\bigr)
=\Bigl(\sum_{\psi\in\mathfrak{B}_{O}}W_{O}\bigl(\mathrm{ch}(U),\psi\bigr)\Bigr)\cdot\sum_{j\in\{j'\in\mathbb{N}\,\mid\,j'<k\}}t^{\lvert O\rvert j}`,
                        ),
                        paragraph([
                          "が成り立つ（",
                          math(String.raw`\mathfrak{B}_{O}`),
                          " は ",
                          ref("def_orbit_bijection_set"),
                          "、",
                          math(String.raw`W_{O}`),
                          " は ",
                          ref("def_orbit_term_factor"),
                          "、",
                          math(String.raw`U`),
                          " は ",
                          ref("def_shift_matrix"),
                          "、",
                          math(String.raw`\mathrm{ch}`),
                          " は ",
                          ref("def_characteristic_matrix"),
                          "、",
                          math(String.raw`t`),
                          " は ",
                          ref("def_indeterminate_element"),
                          "、",
                          math(String.raw`\iota`),
                          " は ",
                          ref("def_second_constant_embedding"),
                          "、",
                          math(String.raw`\kappa`),
                          " は ",
                          ref("def_constant_polynomial"),
                          "、",
                          math(String.raw`L`),
                          " は ",
                          ref("def_lattice"),
                          "）。",
                          "すなわち ",
                          ref("claim_shift_char_orbit_product"),
                          " に現れる各因子は、",
                          math(String.raw`t^{L}+\iota(-\kappa(1))`),
                          " を ",
                          math(String.raw`\mathbb{Z}[x][t]`),
                          " の中で割り切る。",
                          math(String.raw`\mathbb{Z}[x][t]`),
                          " の中の等式であり、実数体も複素数体も現れない。",
                        ]),
      paragraph(["元の証明:"]),
                        paragraph([
                          "以下 ",
                          math(String.raw`u:=\iota\bigl(-\kappa(1)\bigr)\in\mathbb{Z}[x][t]`),
                          " と書き、",
                          math(String.raw`\sum_{j<n}`),
                          " は ",
                          math(String.raw`\sum_{j\in\{j'\in\mathbb{N}\,\mid\,j'<n\}}`),
                          " の略記とする。",
                        ]),
                        paragraph([
                          "まず ",
                          math(String.raw`k`),
                          " を作る。",
                          ref("def_row_config_orbit_set"),
                          " より ",
                          math(String.raw`O=O(\tau_0)`),
                          " を満たす ",
                          math(String.raw`\tau_0\in R_L`),
                          " が取れる。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\lvert O\rvert
&=\lvert O(\tau_0)\rvert
&&\bigl(\because\ O=O(\tau_0)\bigr)\\
&=e(\tau_0)
&&\bigl(\because\ \blkref{claim_row_config_orbit_card}\bigr)
\end{aligned}`),
                        paragraph([
                          "であり、",
                          math(String.raw`e(\tau_0)`),
                          " は ",
                          math(String.raw`L`),
                          " を割り切るので（",
                          math(String.raw`\because`),
                          " ",
                          ref("claim_row_config_minimal_period_divides_L"),
                          "）、自然数の整除の定義から ",
                          math(String.raw`k\in\mathbb{N}`),
                          " が存在する。この ",
                          math(String.raw`k`),
                          " について",
                        ]),
                        displayMath(String.raw`\begin{aligned}
L&=e(\tau_0)\cdot k
&&\bigl(\because\ e(\tau_0)\mid L\text{ と自然数の整除の定義}\bigr)\\
&=\lvert O\rvert\cdot k
&&\bigl(\because\ \blkref{claim_row_config_orbit_card}\bigr)
\end{aligned}`),
                        paragraph(["である。したがって次が成り立つ。"]),
                        displayMath(String.raw`\begin{aligned}
t^{L}+u
&=t^{\lvert O\rvert k}+u
&&\bigl(\because\ L=\lvert O\rvert\cdot k\bigr)\\
&=\bigl(t^{\lvert O\rvert}+u\bigr)\cdot\sum_{j<k}t^{\lvert O\rvert j}
&&\bigl(\because\ \text{参照用ノートの元の主張「倍数を指数とする冪と単位元の逆元との和は、約数を指数とするそれと冪の有限和との積である」}\ \text{の}\ d=\lvert O\rvert\ \text{の場合}\bigr)\\
&=\Bigl(\sum_{\psi\in\mathfrak{B}_{O}}W_{O}\bigl(\mathrm{ch}(U),\psi\bigr)\Bigr)\cdot\sum_{j<k}t^{\lvert O\rvert j}
&&\bigl(\because\ \blkref{claim_orbit_sum_two_terms}\bigr)
\end{aligned}`),
                        paragraph([
                          "現れるのは ",
                          math(String.raw`\mathbb{Z}[x][t]`),
                          " の元と自然数だけであり、実数体も複素数体も現れない。",
                        ]),
    ],
  },
  {
    id: "note_algebraic_eigenvalue_claim_power_sum_telescope_archived",
    targets: ["def_indeterminate_element"],
    title: { text: "参照用: 倍数を指数とする冪と単位元の逆元との和は、約数を指数とするそれと冪の有限和との積である（本文から退避）" },
    body: [
      paragraph(["旧主張「倍数を指数とする冪と単位元の逆元との和は、約数を指数とするそれと冪の有限和との積である」。どの主定理の証明の閉包にも入らないので本文に置かない。この主張を引いていたのは、ここに移した「軌道ごとの和は、格子の一辺を指数とする冪と単位元の逆元との和の因子である」だけである。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/algebraic-eigenvalue-unused-claims/PowerSumTelescope*.lean、SageMath の検算は sagemath/archive/power-sum-telescope に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph(["元の主張:"]),
                        paragraph([
                          "自然数 ",
                          math(String.raw`d\in\mathbb{N}`),
                          " と ",
                          math(String.raw`k\in\mathbb{N}`),
                          " を任意に取る。このとき",
                        ]),
                        displayMath(
                          String.raw`t^{dk}+\iota\bigl(-\kappa(1)\bigr)
=\Bigl(t^{d}+\iota\bigl(-\kappa(1)\bigr)\Bigr)\cdot\sum_{j\in\{j'\in\mathbb{N}\,\mid\,j'<k\}}t^{dj}`,
                        ),
                        paragraph([
                          "が成り立つ（",
                          math(String.raw`t`),
                          " は ",
                          ref("def_indeterminate_element"),
                          "、",
                          math(String.raw`\iota`),
                          " は ",
                          ref("def_second_constant_embedding"),
                          "、",
                          math(String.raw`\kappa`),
                          " は ",
                          ref("def_constant_polynomial"),
                          "）。",
                          math(String.raw`\mathbb{Z}[x][t]`),
                          " の中の等式であり、実数体も複素数体も現れない。",
                        ]),
                        paragraph([
                          "通常 ",
                          math(String.raw`t^{dk}-1=(t^{d}-1)(1+t^{d}+\dots+t^{d(k-1)})`),
                          " と書かれる等式である（",
                          math(String.raw`\mathbb{Z}[x][t]`),
                          " の引き算を使わずに書くため、単位元 ",
                          math(String.raw`\iota(\kappa(1))`),
                          " の加法についての逆元 ",
                          math(String.raw`\iota(-\kappa(1))`),
                          " を足す形で述べる）。",
                          "これを使うのは、",
                          ref("claim_shift_char_orbit_product"),
                          " の各因子の値（",
                          ref("claim_orbit_sum_two_terms"),
                          "）が ",
                          math(String.raw`d=\lvert O\rvert`),
                          " と取ったこの左辺の形をしており、軌道の元の個数が格子の一辺を割り切ること（",
                          ref("claim_row_config_minimal_period_divides_L"),
                          " と ",
                          ref("claim_row_config_orbit_card"),
                          "）から ",
                          math(String.raw`L=\lvert O\rvert k`),
                          " と書けるためである。",
                        ]),
      paragraph(["元の証明:"]),
                        paragraph([
                          "準備を 2 つ置く。以下 ",
                          math(String.raw`u:=\iota\bigl(-\kappa(1)\bigr)\in\mathbb{Z}[x][t]`),
                          " と書き、",
                          math(String.raw`\sum_{j<n}`),
                          " は ",
                          math(String.raw`\sum_{j\in\{j'\in\mathbb{N}\,\mid\,j'<n\}}`),
                          " の略記とする。",
                        ]),
                        paragraph([
                          "第一に、",
                          math(String.raw`\iota(\kappa(1))`),
                          " は ",
                          math(String.raw`\mathbb{Z}[x][t]`),
                          " の単位元、",
                          math(String.raw`\iota(\kappa(0))`),
                          " は零元である（",
                          math(String.raw`\because`),
                          " ",
                          ref("def_constant_polynomial"),
                          " と ",
                          ref("def_second_constant_embedding"),
                          "）。",
                        ]),
                        paragraph([
                          "第二に、",
                          math(String.raw`\iota`),
                          " は和を和へ写すので（",
                          math(String.raw`\because`),
                          " ",
                          ref("def_second_constant_embedding"),
                          "）、",
                        ]),
                        displayMath(String.raw`\begin{aligned}
\iota(\kappa(1))+u
&=\iota(\kappa(1))+\iota\bigl(-\kappa(1)\bigr)
&&(\because\ u\text{ の置き方})\\
&=\iota\bigl(\kappa(1)+(-\kappa(1))\bigr)
&&(\because\ \blkref{def_second_constant_embedding}\text{ の加法保存})\\
&=\iota(\kappa(0))
&&(\because\ \mathbb{Z}[x]\text{ の加法逆元と }\kappa(0)\text{ の定義})
\end{aligned}`),
                        paragraph([
                          "である。すなわち ",
                          math(String.raw`u`),
                          " は単位元の加法についての逆元である。",
                        ]),
                        paragraph([
                          math(String.raw`d`),
                          " を固定し、",
                          math(String.raw`k`),
                          " についての帰納法で示す。",
                        ]),
                        paragraph([
                          math(String.raw`k=0`),
                          " のとき。添字の集合は ",
                          math(String.raw`\{j'\in\mathbb{N}\mid j'<0\}=\emptyset`),
                          " である。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
t^{d\cdot 0}+u
&=t^{0}+u
&&(\because\ d\cdot 0=0)\\
&=\iota\bigl(\kappa(1)\bigr)+u
&&(\because\ t^{0}=\iota(\kappa(1)))\\
&=\iota\bigl(\kappa(0)\bigr)
&&(\because\ \text{準備の第二})\\
&=\bigl(t^{d}+u\bigr)\cdot\iota\bigl(\kappa(0)\bigr)
&&(\because\ \text{零元を掛けた積は零元である})\\
&=\bigl(t^{d}+u\bigr)\cdot\sum_{j<0}t^{dj}
&&(\because\ \text{空集合にわたる有限和は零元である})
\end{aligned}`),
                        paragraph([
                          "である。",
                        ]),
                        paragraph([
                          math(String.raw`k`),
                          " で成り立つと仮定し、",
                          math(String.raw`k+1`),
                          " で示す。",
                          math(String.raw`\{j'\in\mathbb{N}\mid j'<k+1\}`),
                          " は ",
                          math(String.raw`\{j'\in\mathbb{N}\mid j'<k\}`),
                          " に ",
                          math(String.raw`k`),
                          " を足したものであり、",
                          math(String.raw`k`),
                          " は ",
                          math(String.raw`\{j'\in\mathbb{N}\mid j'<k\}`),
                          " に属さない。",
                        ]),
                        displayMath(String.raw`\begin{aligned}
t^{d(k+1)}+u
&=t^{d(k+1)}+\iota\bigl(\kappa(0)\bigr)+u
&&(\because\ \text{零元を足しても変わらない})\\
&=t^{d(k+1)}+\Bigl(\iota\bigl(\kappa(0)\bigr)\cdot t^{dk}\Bigr)+u
&&(\because\ \text{零元を掛けた積は零元である})\\
&=t^{d(k+1)}+\Bigl(\bigl(\iota\bigl(\kappa(1)\bigr)+u\bigr)\cdot t^{dk}\Bigr)+u
&&(\because\ \text{準備の第二})\\
&=t^{d(k+1)}+\Bigl(\iota\bigl(\kappa(1)\bigr)\cdot t^{dk}+u\cdot t^{dk}\Bigr)+u
&&(\because\ \mathbb{Z}[x][t]\ \text{の分配則})\\
&=t^{d(k+1)}+\Bigl(t^{dk}+u\cdot t^{dk}\Bigr)+u
&&(\because\ \text{準備の第一})\\
&=\bigl(t^{dk}+u\bigr)+\bigl(t^{d(k+1)}+u\cdot t^{dk}\bigr)
&&(\because\ \mathbb{Z}[x][t]\ \text{の加法の結合則と可換則})\\
&=\bigl(t^{dk}+u\bigr)+\bigl(t^{d}\cdot t^{dk}+u\cdot t^{dk}\bigr)
&&(\because\ t^{d}\cdot t^{dk}=t^{d+dk}\ \text{と}\ d+dk=d(k+1))\\
&=\bigl(t^{dk}+u\bigr)+\bigl(t^{d}+u\bigr)\cdot t^{dk}
&&(\because\ \mathbb{Z}[x][t]\ \text{の分配則})\\
&=\bigl(t^{d}+u\bigr)\cdot\sum_{j<k}t^{dj}+\bigl(t^{d}+u\bigr)\cdot t^{dk}
&&(\because\ \text{帰納法の仮定})\\
&=\bigl(t^{d}+u\bigr)\cdot\Bigl(\sum_{j<k}t^{dj}+t^{dk}\Bigr)
&&(\because\ \mathbb{Z}[x][t]\ \text{の分配則})\\
&=\bigl(t^{d}+u\bigr)\cdot\sum_{j<k+1}t^{dj}
&&(\because\ \text{添字の集合に属さない元を 1 つ足した有限和は、もとの和とその項の和である})
\end{aligned}`),
                        paragraph([
                          "である。これで帰納法が閉じた。",
                        ]),
                        paragraph([
                          "現れるのは ",
                          math(String.raw`\mathbb{Z}[x][t]`),
                          " の元と自然数だけであり、実数体も複素数体も現れない。",
                        ]),
    ],
  },
  {
    id: "note_algebraic_eigenvalue_claim_qbar_geometric_telescope_archived",
    targets: ["def_algebraic_numbers"],
    title: { text: "参照用: 代数的数の冪の有限和は、1 を引いたものを掛けると伸縮する（本文から退避）" },
    body: [
      paragraph(["旧主張「代数的数の冪の有限和は、1 を引いたものを掛けると伸縮する」。どの主定理の証明の閉包にも入らないので本文に置かない。この主張を引いていたのは、ここに移した「1 でない 1 の冪根の、冪の有限和は零元である」だけである。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/algebraic-eigenvalue-unused-claims/QbarGeometricTelescope*.lean、SageMath の検算は sagemath/archive/qbar-geometric-telescope に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph(["元の主張:"]),
                              paragraph([
                                math(String.raw`z\in\overline{\mathbb{Q}}`),
                                "（",
                                ref("def_algebraic_numbers"),
                                "）を任意に取り、",
                                math(String.raw`n\in\mathbb{N}`),
                                " を任意に取る。",
                              ]),
                              displayMath(
                                String.raw`G_{n}(z):=\sum_{k=0}^{n-1}z^{k}\in\overline{\mathbb{Q}}`,
                              ),
                              paragraph([
                                "と置く（",
                                math(String.raw`n=0`),
                                " のときは空和であり ",
                                math(String.raw`G_{0}(z)=0`),
                                "、",
                                math(String.raw`n+1`),
                                " のときは ",
                                math(String.raw`G_{n+1}(z)=G_{n}(z)+z^{n}`),
                                " である）。このとき",
                              ]),
                              displayMath(String.raw`(z-1)\,G_{n}(z)=z^{n}-1`),
                              paragraph([
                                "が成り立つ。",
                              ]),
      paragraph(["元の証明:"]),
                              paragraph([
                                math(String.raw`z\in\overline{\mathbb{Q}}`),
                                " を固定する。",
                              ]),
                              paragraph([
                                "準備。任意の ",
                                math(String.raw`k\in\mathbb{N}`),
                                " について ",
                                math(String.raw`z\,z^{k}=z^{k}z`),
                                " が成り立つ（冪の約束（",
                                ref("def_root_of_unity_set"),
                                "）が与えるのは ",
                                math(String.raw`z^{k+1}=z^{k}z`),
                                " の向きだけなので、",
                                math(String.raw`z\,z^{k}`),
                                " をこれへ結び付けるにはこの等式が要る）。",
                                math(String.raw`k`),
                                " についての帰納法で示す。",
                              ]),
                              displayMath(String.raw`\begin{aligned}
z\,z^{0}&=z\cdot 1
&&\bigl(\because\ \blkref{def_root_of_unity_set}\ \text{の約束}\ z^{0}=1\bigr)\\
&=z
&&\bigl(\because\ 1\ \text{は}\ \overline{\mathbb{Q}}\ \text{の積の単位元}\bigr)\\
&=1\cdot z
&&\bigl(\because\ 1\ \text{は}\ \overline{\mathbb{Q}}\ \text{の積の単位元}\bigr)\\
&=z^{0}z
&&\bigl(\because\ \blkref{def_root_of_unity_set}\ \text{の約束}\ z^{0}=1\bigr)
\end{aligned}`),
                              paragraph([
                                math(String.raw`z\,z^{k}=z^{k}z`),
                                " を仮定する。",
                              ]),
                              displayMath(String.raw`\begin{aligned}
z\,z^{k+1}&=z\bigl(z^{k}z\bigr)
&&\bigl(\because\ \blkref{def_root_of_unity_set}\ \text{の約束}\ z^{k+1}=z^{k}z\bigr)\\
&=\bigl(z\,z^{k}\bigr)z
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の積の結合則}\bigr)\\
&=\bigl(z^{k}z\bigr)z
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&=z^{k+1}z
&&\bigl(\because\ \blkref{def_root_of_unity_set}\ \text{の約束}\ z^{k+1}=z^{k}z\bigr)
\end{aligned}`),
                              paragraph([
                                "以下、主張を ",
                                math(String.raw`n`),
                                " についての帰納法で示す。",
                              ]),
                              paragraph([
                                "出発点（",
                                math(String.raw`n=0`),
                                "）。",
                              ]),
                              displayMath(String.raw`\begin{aligned}
(z-1)\,G_{0}(z)&=(z-1)\cdot 0
&&\bigl(\because\ G_{0}(z)\ \text{は空和である}\bigr)\\
&=0
&&\bigl(\because\ 0\ \text{は}\ \overline{\mathbb{Q}}\ \text{の積の零元}\bigr)\\
&=1-1
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の加法の逆元}\bigr)\\
&=z^{0}-1
&&\bigl(\because\ \blkref{def_root_of_unity_set}\ \text{の約束}\ z^{0}=1\bigr)
\end{aligned}`),
                              paragraph([
                                "一歩（",
                                math(String.raw`n`),
                                " から ",
                                math(String.raw`n+1`),
                                " へ）。",
                                math(String.raw`(z-1)\,G_{n}(z)=z^{n}-1`),
                                " を仮定する。",
                              ]),
                              displayMath(String.raw`\begin{aligned}
(z-1)\,G_{n+1}(z)&=(z-1)\bigl(G_{n}(z)+z^{n}\bigr)
&&\bigl(\because\ G_{n+1}(z)\ \text{の定義}\bigr)\\
&=(z-1)\,G_{n}(z)+(z-1)z^{n}
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の分配則}\bigr)\\
&=(z^{n}-1)+(z-1)z^{n}
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&=(z^{n}-1)+\bigl(z\,z^{n}-1\cdot z^{n}\bigr)
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の分配則}\bigr)\\
&=(z^{n}-1)+\bigl(z\,z^{n}-z^{n}\bigr)
&&\bigl(\because\ 1\ \text{は}\ \overline{\mathbb{Q}}\ \text{の積の単位元}\bigr)\\
&=(z^{n}-1)+\bigl(z^{n}z-z^{n}\bigr)
&&\bigl(\because\ \text{準備の}\ z\,z^{n}=z^{n}z\bigr)\\
&=(z^{n}-1)+\bigl(z^{n+1}-z^{n}\bigr)
&&\bigl(\because\ \blkref{def_root_of_unity_set}\ \text{の約束}\ z^{n+1}=z^{n}z\bigr)\\
&=z^{n+1}-1
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の加法の結合則と可換則により}\ z^{n}\ \text{が相殺する}\bigr)
\end{aligned}`),
                              paragraph([
                                "出発点と一歩により、すべての ",
                                math(String.raw`n\in\mathbb{N}`),
                                " について主張が成り立つ。",
                              ]),
                              paragraph([
                                "この段が ",
                                math(String.raw`\overline{\mathbb{Q}}`),
                                " について使っているのは、加法群であること（結合則・可換則・零元・加法の逆元）と、",
                                "積が和へ分配されること、積が結合的であること（準備の段で使う）、積の単位元があること、",
                                "そして零元との積が零元であることだけである。",
                                "積の可換則も、積の逆元の存在も、代数閉であることも使っていない（",
                                math(String.raw`z`),
                                " は自分自身の冪とだけ掛け合わされ、",
                                math(String.raw`z\,z^{k}=z^{k}z`),
                                " は準備の段で結合則から出している）。",
                                "元は代数的数、指数は自然数であり、実数体も複素数体も現れない。",
                              ]),
                              paragraph([
                                "これは、",
                                math(String.raw`\mu_{n}`),
                                "（",
                                ref("def_root_of_unity_set"),
                                "）の元 ",
                                math(String.raw`z`),
                                " が ",
                                math(String.raw`z\ne1`),
                                " を満たすとき ",
                                math(String.raw`G_{n}(z)=0`),
                                " を出すための足場である（",
                                math(String.raw`z^{n}-1=0`),
                                " と、体に零因子が無いことによる）。",
                              ]),
    ],
  },
  {
    id: "note_algebraic_eigenvalue_claim_root_of_unity_geometric_sum_zero_archived",
    targets: ["def_root_of_unity_set"],
    title: { text: "参照用: 1 でない 1 の冪根の、冪の有限和は零元である（本文から退避）" },
    body: [
      paragraph(["旧主張「1 でない 1 の冪根の、冪の有限和は零元である」。どの主定理の証明の閉包にも入らないので本文に置かない。この主張を引いていたのは、既に参照用ノートへ移した「異なる方向の双対 Fourier ベクトルの内積は零である」だけである。1 の冪根の全体にわたる冪の和を、原始根を取って有限幾何和の値として書き直す経路のための段だった。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/algebraic-eigenvalue-unused-claims/RootOfUnityGeometricSumZero*.lean、SageMath の検算は sagemath/archive/root-of-unity-geometric-sum-zero に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph(["元の主張:"]),
                              paragraph([
                                math(String.raw`n\in\mathbb{N}`),
                                " を任意に取り、",
                                math(String.raw`z\in\mu_{n}`),
                                "（",
                                ref("def_root_of_unity_set"),
                                "）が ",
                                math(String.raw`z\ne1`),
                                " を満たすとする。このとき、",
                                math(String.raw`G_{n}(z)=\sum_{k=0}^{n-1}z^{k}`),
                                "（",
                                "参照用ノートの元の主張「代数的数の冪の有限和は、1 を引いたものを掛けると伸縮する」",
                                " で置いた元）について",
                              ]),
                              displayMath(String.raw`G_{n}(z)=0`),
                              paragraph([
                                "が成り立つ。",
                              ]),
      paragraph(["元の証明:"]),
                              paragraph([
                                "準備。",
                                math(String.raw`z-1\ne0`),
                                " である。実際、",
                                math(String.raw`z-1=0`),
                                " とすると両辺に ",
                                math(String.raw`1`),
                                " を足して ",
                                math(String.raw`z=1`),
                                " となり、仮定 ",
                                math(String.raw`z\ne1`),
                                " に反する。",
                              ]),
                              displayMath(String.raw`\begin{aligned}
(z-1)\,G_{n}(z)&=z^{n}-1
&&\bigl(\because\ \text{参照用ノートの元の主張「代数的数の冪の有限和は、1 を引いたものを掛けると伸縮する」}\text{ の伸縮等式}\bigr)\\
&=1-1
&&\bigl(\because\ \blkref{def_root_of_unity_set}\text{ により }z\in\mu_{n}\text{ ならば }z^{n}=1\bigr)\\
&=0
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の同じ元どうしの差は零元}\bigr)
\end{aligned}`),
                              paragraph([
                                "この等式へ、積が零元ならば零元でない方で割って他方が零元と分かること（",
                                ref("claim_qbar_no_zero_divisors"),
                                "）を ",
                                math(String.raw`a=z-1`),
                                "、",
                                math(String.raw`b=G_{n}(z)`),
                                " として当てる。仮定 ",
                                math(String.raw`ab=0`),
                                " は上の等式であり、仮定 ",
                                math(String.raw`a\ne0`),
                                " は準備で示した ",
                                math(String.raw`z-1\ne0`),
                                " である。よって ",
                                math(String.raw`G_{n}(z)=0`),
                                " を得る。",
                              ]),
                              paragraph([
                                "この段が ",
                                math(String.raw`\overline{\mathbb{Q}}`),
                                " について新たに使うのは、引いた 2 つの主張が要求する性質に加えて、",
                                "同じ元どうしの差が零元であること、および ",
                                math(String.raw`z-1=0`),
                                " と ",
                                math(String.raw`z=1`),
                                " が同値であること（加法群であること）のみである。",
                                "積の可換則も代数閉であることも使わず、実数体も複素数体も現れない。",
                              ]),
    ],
  },
  {
    id: "note_tools_claim_empty_pfaffian_determinant_archived",
    targets: ["def_qbar_polynomial_pfaffian"],
    title: { text: "参照用: 空の添字集合では Pfaffian も行列式も一である（本文から退避）" },
    body: [
      paragraph(["旧主張「空の添字集合では Pfaffian も行列式も一である」。どの主定理の証明の閉包にも入らないので本文に置かない。本文のどの証明もこの主張を引かない。"]),
      paragraph(["Lean の具体版・導出・必要十分版は lean/archive/algebraic-eigenvalue-unused-claims/EmptyPfaffianDeterminant*.lean、SageMath の検算は sagemath/archive/empty-pfaffian-determinant に保管した。以下は本文にあったときの文と証明である。"]),
      paragraph(["元の主張:"]),
                      paragraph(["空の線型順序集合 ", math(String.raw`\mathcal J=\varnothing`), " 上の唯一の零対角反対称行列 ", math(String.raw`A:\mathcal J\times\mathcal J\to\overline{\mathbb Q}[x]`), " について、", ref("def_qbar_polynomial_pfaffian"), " と ", ref("def_qbar_polynomial_determinant"), " の値は"]),
                      displayMath(String.raw`\operatorname{Pf}(A)=1,\qquad \det_x(A)=1,\qquad \operatorname{Pf}(A)^2=\det_x(A)\quad\text{in }\overline{\mathbb Q}[x]`),
                      paragraph(["である。"]),
      paragraph(["元の証明:"]),
                      paragraph(["空集合の完全マッチングは空の対の族だけである。その昇順対の集合も空であり、", ref("def_perfect_matching_sign"), " の符号は ", ref("claim_perfect_matching_sign_enumeration_independent"), " の後半により ", math(String.raw`1`), " である。従って"]),
                      displayMath(String.raw`\begin{aligned}
\operatorname{Pf}(A)
&=\sum_{D\in\{\varnothing\}}c_Db_D&&\bigl(\because\ \blkref{def_qbar_polynomial_pfaffian}\bigr)\\
&=c_{\varnothing}b_{\varnothing}&&\bigl(\because\ \text{一項の和}\bigr)\\
&=1\cdot1&&\bigl(\because\ \blkref{claim_perfect_matching_sign_enumeration_independent},\ \text{空積}\bigr)\\
&=1&&\bigl(\because\ \overline{\mathbb Q}[x]\text{ の単位元則}\bigr)
\end{aligned}`),
                      paragraph(["空集合の置換は空置換だけで、その符号は一、行列成分の積は空積である。よって"]),
                      displayMath(String.raw`\begin{aligned}
\det_x(A)
&=\sum_{\sigma\in\{\operatorname{id}_{\varnothing}\}}\widehat{\iota_{\mathbb Z}(\operatorname{sgn}(\sigma))}\prod_{i\in\varnothing}A_{i,\sigma(i)}&&\bigl(\because\ \blkref{def_qbar_polynomial_determinant}\bigr)\\
&=\widehat{\iota_{\mathbb Z}(\operatorname{sgn}(\operatorname{id}_{\varnothing}))}\prod_{i\in\varnothing}A_{i,\operatorname{id}_{\varnothing}(i)}&&\bigl(\because\ \text{一項の和}\bigr)\\
&=\widehat{\iota_{\mathbb Z}(1)}\prod_{i\in\varnothing}A_{i,\operatorname{id}_{\varnothing}(i)}&&\bigl(\because\ \blkref{def_permutation_sign},\ \text{空の転倒数}\bigr)\\
&=1\cdot\prod_{i\in\varnothing}A_{i,\operatorname{id}_{\varnothing}(i)}&&\bigl(\because\ \blkref{def_qbar_constant_embedding},\ \text{単位元の保存}\bigr)\\
&=1\cdot1&&\bigl(\because\ \text{空積}\bigr)\\
&=1&&\bigl(\because\ \overline{\mathbb Q}[x]\text{ の単位元則}\bigr)
\end{aligned}`),
                      displayMath(String.raw`\begin{aligned}
\operatorname{Pf}(A)^2
&=1^2&&\bigl(\because\ \operatorname{Pf}(A)=1\bigr)\\
&=1&&\bigl(\because\ \text{単位元の平方}\bigr)\\
&=\det_x(A)&&\bigl(\because\ \det_x(A)=1\bigr)
\end{aligned}`),
    ],
  },
  {
    id: "note_algebraic_eigenvalue_claim_qbar_power_difference_factorization_archived",
    targets: ["def_algebraic_numbers"],
    title: { text: "参照用: 代数的数の冪の差は、もとの 2 元の差を因子に持つ（本文から退避）" },
    body: [
      paragraph(["旧主張「代数的数の冪の差は、もとの 2 元の差を因子に持つ」。どの主定理の証明の閉包にも入らないので本文に置かない。本文のどの証明もこの主張を引かない。因数定理が使うのは、住む環を代数的数係数の多項式環に固定した主張「不定元と定数の冪の差は、その 2 元の差を因子に持つ」であり、その主張は同じ鎖を多項式環の中で書いている。w=1 と取ると、この主張は「代数的数の冪の有限和は、1 を引いたものを掛けると伸縮する」に一致する（伸縮の等式を 2 元へ広げたもの）。"]),
      paragraph(["Lean の具体版と導出は lean/archive/algebraic-eigenvalue-unused-claims/QbarPowerDifferenceFactorization*.lean、SageMath の検算は sagemath/archive/qbar-power-difference-factorization に保管した（必要十分版は多項式版の導出が使うので本文側に残した）。以下は本文にあったときの文と証明である。"]),
      paragraph(["元の主張:"]),
                          paragraph([
                            math(String.raw`z,w\in\overline{\mathbb{Q}}`),
                            "（",
                            ref("def_algebraic_numbers"),
                            "）を任意に取り、",
                            math(String.raw`n\in\mathbb{N}`),
                            " を任意に取る。",
                            math(String.raw`H_{n}(z,w)\in\overline{\mathbb{Q}}`),
                            " を ",
                            math(String.raw`n`),
                            " についての次の約束で定める。",
                          ]),
                          displayMath(
                            String.raw`H_{0}(z,w):=0,\qquad H_{n+1}(z,w):=H_{n}(z,w)\,w+z^{n}`,
                          ),
                          paragraph([
                            "このとき",
                          ]),
                          displayMath(String.raw`(z-w)\,H_{n}(z,w)=z^{n}-w^{n}`),
                          paragraph([
                            "が成り立つ。",
                          ]),
      paragraph(["元の証明:"]),
                          paragraph([
                            math(String.raw`z,w\in\overline{\mathbb{Q}}`),
                            " を固定する。",
                          ]),
                          paragraph([
                            "準備。任意の ",
                            math(String.raw`k\in\mathbb{N}`),
                            " について ",
                            math(String.raw`z\,z^{k}=z^{k}z`),
                            " が成り立つ（冪の約束（",
                            ref("def_root_of_unity_set"),
                            "）が与えるのは ",
                            math(String.raw`z^{k+1}=z^{k}z`),
                            " の向きだけなので、",
                            math(String.raw`z\,z^{k}`),
                            " をこれへ結び付けるにはこの等式が要る。",
                            "この主張の眼目は ",
                            math(String.raw`z`),
                            " と ",
                            math(String.raw`w`),
                            " が可換であること以外を使わない点にあるので、ここを積の可換則で埋めることはできない）。",
                            math(String.raw`k`),
                            " についての帰納法で示す。",
                          ]),
                          displayMath(String.raw`\begin{aligned}
z\,z^{0}&=z\cdot 1
&&\bigl(\because\ \blkref{def_root_of_unity_set}\ \text{の約束}\ z^{0}=1\bigr)\\
&=z
&&\bigl(\because\ 1\ \text{は}\ \overline{\mathbb{Q}}\ \text{の積の単位元}\bigr)\\
&=1\cdot z
&&\bigl(\because\ 1\ \text{は}\ \overline{\mathbb{Q}}\ \text{の積の単位元}\bigr)\\
&=z^{0}z
&&\bigl(\because\ \blkref{def_root_of_unity_set}\ \text{の約束}\ z^{0}=1\bigr)
\end{aligned}`),
                          paragraph([
                            math(String.raw`z\,z^{k}=z^{k}z`),
                            " を仮定する。",
                          ]),
                          displayMath(String.raw`\begin{aligned}
z\,z^{k+1}&=z\bigl(z^{k}z\bigr)
&&\bigl(\because\ \blkref{def_root_of_unity_set}\ \text{の約束}\ z^{k+1}=z^{k}z\bigr)\\
&=\bigl(z\,z^{k}\bigr)z
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の積の結合則}\bigr)\\
&=\bigl(z^{k}z\bigr)z
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&=z^{k+1}z
&&\bigl(\because\ \blkref{def_root_of_unity_set}\ \text{の約束}\ z^{k+1}=z^{k}z\bigr)
\end{aligned}`),
                          paragraph([
                            "以下、主張を ",
                            math(String.raw`n`),
                            " についての帰納法で示す。",
                          ]),
                          paragraph([
                            "出発点（",
                            math(String.raw`n=0`),
                            "）。",
                          ]),
                          displayMath(String.raw`\begin{aligned}
(z-w)\,H_{0}(z,w)&=(z-w)\cdot 0
&&\bigl(\because\ H_{0}(z,w)=0\ \text{の約束}\bigr)\\
&=0
&&\bigl(\because\ 0\ \text{は}\ \overline{\mathbb{Q}}\ \text{の積の零元}\bigr)\\
&=1-1
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の加法の逆元}\bigr)\\
&=z^{0}-1
&&\bigl(\because\ \blkref{def_root_of_unity_set}\ \text{の約束}\ z^{0}=1\bigr)\\
&=z^{0}-w^{0}
&&\bigl(\because\ \blkref{def_root_of_unity_set}\ \text{の約束}\ w^{0}=1\bigr)
\end{aligned}`),
                          paragraph([
                            "一歩（",
                            math(String.raw`n`),
                            " から ",
                            math(String.raw`n+1`),
                            " へ）。",
                            math(String.raw`(z-w)\,H_{n}(z,w)=z^{n}-w^{n}`),
                            " を仮定する。",
                          ]),
                          displayMath(String.raw`\begin{aligned}
(z-w)\,H_{n+1}(z,w)&=(z-w)\bigl(H_{n}(z,w)\,w+z^{n}\bigr)
&&\bigl(\because\ H_{n+1}(z,w)\ \text{の約束}\bigr)\\
&=(z-w)\bigl(H_{n}(z,w)\,w\bigr)+(z-w)z^{n}
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の分配則}\bigr)\\
&=\bigl((z-w)H_{n}(z,w)\bigr)w+(z-w)z^{n}
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の積の結合則}\bigr)\\
&=\bigl(z^{n}-w^{n}\bigr)w+(z-w)z^{n}
&&\bigl(\because\ \text{帰納法の仮定}\bigr)\\
&=\bigl(z^{n}w-w^{n}w\bigr)+(z-w)z^{n}
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の分配則}\bigr)\\
&=\bigl(z^{n}w-w^{n+1}\bigr)+(z-w)z^{n}
&&\bigl(\because\ \blkref{def_root_of_unity_set}\ \text{の約束}\ w^{n+1}=w^{n}w\bigr)\\
&=\bigl(z^{n}w-w^{n+1}\bigr)+\bigl(z\,z^{n}-w\,z^{n}\bigr)
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の分配則}\bigr)\\
&=\bigl(z^{n}w-w^{n+1}\bigr)+\bigl(z^{n}z-w\,z^{n}\bigr)
&&\bigl(\because\ \text{準備の等式}\ z\,z^{n}=z^{n}z\bigr)\\
&=\bigl(z^{n}w-w^{n+1}\bigr)+\bigl(z^{n+1}-w\,z^{n}\bigr)
&&\bigl(\because\ \blkref{def_root_of_unity_set}\ \text{の約束}\ z^{n+1}=z^{n}z\bigr)\\
&=\bigl(z^{n}w-w^{n+1}\bigr)+\bigl(z^{n+1}-z^{n}w\bigr)
&&\bigl(\because\ z\ \text{と}\ w\ \text{が可換であること}\bigr)\\
&=z^{n+1}-w^{n+1}
&&\bigl(\because\ \overline{\mathbb{Q}}\ \text{の加法の結合則と可換則により}\ z^{n}w\ \text{が相殺する}\bigr)
\end{aligned}`),
                          paragraph([
                            "出発点と一歩により、すべての ",
                            math(String.raw`n\in\mathbb{N}`),
                            " について主張が成り立つ。",
                          ]),
                          paragraph([
                            "この段が ",
                            math(String.raw`\overline{\mathbb{Q}}`),
                            " について使っているのは、加法群であること（結合則・可換則・零元・加法の逆元）、",
                            "積が和へ分配されること、積が結合的であること、積の単位元があること、",
                            "零元との積が零元であること、そして ",
                            math(String.raw`z`),
                            " と ",
                            math(String.raw`w`),
                            " が可換であることだけである（一歩の鎖で ",
                            math(String.raw`z`),
                            " と ",
                            math(String.raw`w`),
                            " の可換性を使っているのは第 10 の等号の 1 箇所",
                            "（",
                            math(String.raw`w\,z^{n}=z^{n}w`),
                            "）だけである。第 8 の等号の ",
                            math(String.raw`z\,z^{n}=z^{n}z`),
                            " は同じ元どうしの入れ替えであり、準備の段で積の結合則と単位元だけから示してある）。",
                            "積の逆元の存在も、代数閉であることも使っていない。実数体も複素数体も現れない",
                            "（元は代数的数、指数は自然数である）。",
                          ]),
                          paragraph([
                            "これは、",
                            math(String.raw`\mu_{n}`),
                            "（",
                            ref("def_root_of_unity_set"),
                            "）がちょうど ",
                            math(String.raw`n`),
                            " 個の元を持つことを示すための足場である。",
                            "その論法は「",
                            math(String.raw`z^{n}-1`),
                            " の根が高々 ",
                            math(String.raw`n`),
                            " 個であること」を経由し、そこで根 ",
                            math(String.raw`w`),
                            " を持つ多項式が ",
                            math(String.raw`(t-w)`),
                            " を因子に持つことを使う。この主張はその因数分解を与える等式である。",
                          ]),
    ],
  },
  {
    id: "note_algebraic_eigenvalue_orbit_permutation_sign_plus_minus_one_archived",
    targets: ["claim_orbit_permutation_sign_square"],
    title: { text: "参照用: 軌道の上の全単射の符号は +1 か -1 である" },
    body: [
      paragraph([
        "本文で後続の証明から引かれない主張「軌道の上の全単射の符号は +1 か -1 である」を保存する。",
      ]),
      paragraph([
        math(String.raw`O\in\mathcal{O}_L`),
        "（",
        ref("def_row_config_orbit_set"),
        "）と ",
        math(String.raw`\psi\in\mathfrak{B}_{O}`),
        "（",
        ref("def_orbit_bijection_set"),
        "）を任意に取る。",
        ref("def_orbit_permutation_sign"),
        " の符号について ",
        math(String.raw`\mathrm{sgn}_{O}(\psi)=+1`),
        " または ",
        math(String.raw`\mathrm{sgn}_{O}(\psi)=-1`),
        " である。",
      ]),
      paragraph([
        "証明。",
        ref("def_orbit_inversion_count"),
        " の転倒数 ",
        math(String.raw`\mathrm{inv}_{O}(\psi)`),
        " は自然数であり、自然数は偶数か奇数のいずれかである。この 2 つの場合に分ける。",
      ]),
      paragraph([
        "転倒数が偶数の場合。ある ",
        math(String.raw`k\in\mathbb{N}`),
        " があって ",
        math(String.raw`\mathrm{inv}_{O}(\psi)=2k`),
        " である（",
        math(String.raw`\because`),
        " 偶数の定義）。",
      ]),
      displayMath(String.raw`\begin{aligned}
\mathrm{sgn}_{O}(\psi)
&=(-1)^{\mathrm{inv}_{O}(\psi)}
&&\bigl(\because\ \blkref{def_orbit_permutation_sign}\bigr)\\
&=(-1)^{2k}
&&\bigl(\because\ \mathrm{inv}_{O}(\psi)=2k\bigr)\\
&=\bigl((-1)^{2}\bigr)^{k}
&&\bigl(\because\ \text{指数法則}\bigr)\\
&=1^{k}
&&\bigl(\because\ (-1)^{2}=1\bigr)\\
&=1
&&\bigl(\because\ 1\ \text{の冪は}\ 1\bigr)
\end{aligned}`),
      paragraph([
        "転倒数が奇数の場合。ある ",
        math(String.raw`k\in\mathbb{N}`),
        " があって ",
        math(String.raw`\mathrm{inv}_{O}(\psi)=2k+1`),
        " である（",
        math(String.raw`\because`),
        " 奇数の定義）。",
      ]),
      displayMath(String.raw`\begin{aligned}
\mathrm{sgn}_{O}(\psi)
&=(-1)^{\mathrm{inv}_{O}(\psi)}
&&\bigl(\because\ \blkref{def_orbit_permutation_sign}\bigr)\\
&=(-1)^{2k+1}
&&\bigl(\because\ \mathrm{inv}_{O}(\psi)=2k+1\bigr)\\
&=(-1)^{2k}\cdot(-1)
&&\bigl(\because\ \text{指数法則}\bigr)\\
&=\bigl((-1)^{2}\bigr)^{k}\cdot(-1)
&&\bigl(\because\ \text{指数法則}\bigr)\\
&=1^{k}\cdot(-1)
&&\bigl(\because\ (-1)^{2}=1\bigr)\\
&=1\cdot(-1)
&&\bigl(\because\ 1\ \text{の冪は}\ 1\bigr)\\
&=-1
&&\bigl(\because\ 1\ \text{は乗法の単位元}\bigr)
\end{aligned}`),
      paragraph([
        "いずれの場合も ",
        math(String.raw`\mathrm{sgn}_{O}(\psi)=+1`),
        " または ",
        math(String.raw`\mathrm{sgn}_{O}(\psi)=-1`),
        " である。",
      ]),
    ],
  },
  {
    id: "note_tools_perfect_matching_sign_empty_archived",
    targets: ["claim_perfect_matching_sign_enumeration_independent"],
    title: { text: "参照用: 空集合の唯一の完全マッチングの符号は 1 である" },
    body: [
      paragraph([
        "本文で後続の証明から引かれない主張「空集合の唯一の完全マッチングの符号は 1 である」を保存する。",
        "主張「完全マッチングの符号は対の列挙順序に依存しない」の特別な場合として述べていた。",
      ]),
      paragraph(["空集合では対の列挙も端点の列も空である。", ref("def_matching_word_sign"), " の置換は空集合上の恒等置換で、転倒対は存在しない。したがって"]),
      displayMath(String.raw`\begin{aligned}
\operatorname{sgn}(\varnothing)&=\operatorname{sgn}(\operatorname{id}_{\varnothing})&&\bigl(\because\ \blkref{def_perfect_matching_sign}\bigr)\\
 &=(-1)^0&&\bigl(\because\ \blkref{def_permutation_sign},\ \text{転倒対は空}\bigr)\\
 &=1&&\bigl(\because\ \text{整数の零乗}\bigr)
\end{aligned}`),
    ],
  },
]);
