import { defineNotes, displayMath, math, paragraph, ref } from "../schema.ts";

export default defineNotes([
  {
    id: "note_thermodynamic_limit_def_rational_log_order_group_sequence_lower_set_downward_closed_archived",
    targets: ["def_rational_log_order_group_sequence_lower_set"],
    title: { text: "参照用: 列が定める下組の下閉性" },
    body: [
      paragraph([
        "旧主張。", ref("def_rational_log_order_group_sequence_lower_set"),
        " の列 ", math(String.raw`(\lambda_L)_{L\ge1}`),
        " が定める集合 ", math(String.raw`A`),
        " について、任意の ", math(String.raw`\mu,\mu'\in\Lambda_{\mathbb Q}`),
        " で次が成り立つ。",
      ]),
      displayMath(String.raw`\mu\in A,\quad\mu'\le_{\Lambda_{\mathbb Q}}\mu\quad\Longrightarrow\quad\mu'\in A.`),
      paragraph([
        "証明は ", math(String.raw`\mu\in A`),
        " の証人 ", math(String.raw`\varepsilon,N`),
        " を引き継ぐ。", ref("claim_rational_log_order_group_add_monotone"),
        " と ", ref("claim_rational_log_order_group_order_transitive"),
        " により、", math(String.raw`N\le L`), " のとき次の鎖を得る。",
      ]),
      displayMath(String.raw`\mu'+\varepsilon\le_{\Lambda_{\mathbb Q}}\mu+\varepsilon\le_{\Lambda_{\mathbb Q}}\lambda_L.`),
      paragraph([
        "後続の到達点は下組の定義と所属の証人を直接使い、この下閉性を引用しない。独立した到達点でもないため本文から退避した。有限検算と Lean 二版は保管した。",
      ]),
    ],
  },  {
    id: "note_real_escape_claim_twisted_mode_product_sum_reindex_archived",
    targets: ["claim_twisted_mode_product_bijection"],
    title: { text: "参照用: 横・縦モードの有限和の再添字付け" },
    body: [
      paragraph([
        "旧主張。", ref("claim_twisted_mode_product_bijection"),
        " の全単射 ", math(String.raw`\Theta_{L,a,b}`),
        " について、任意の写像 ",
        math(String.raw`F:E_{L,a}\times E_{L,b}\to\mathbb C`),
        " は次の等式を満たす。",
      ]),
      displayMath(String.raw`\sum_{(\varpi,\varsigma)\in\mathcal U_a\times\mathcal W_b}F(\Theta_{L,a,b}(\varpi,\varsigma))=\sum_{(z,w)\in E_{L,a}\times E_{L,b}}F(z,w).`),
      paragraph([
        "有限和の再添字付けは全単射から従う。後続のモード和は全単射を直接引用し、この独立した主張を引用しないため本文から退避した。有限検算は全単射の検証として残した。",
      ]),
    ],
  },
  {
    id: "note_thermodynamic_limit_def_fisher_zero_count_in_rational_disc_density_limsup_liminf_archived",
    targets: ["def_fisher_zero_count_in_rational_disc", "claim_fisher_zero_mult_count_le_edge_bound"],
    title: { text: "参照用: 格子点数あたりの Fisher 零点数とその上極限・下極限（本文から退避）" },
    body: [
      paragraph([
        "旧定義「有理円板内の格子点数あたりの Fisher 零点数」、旧主張「有理円板内の格子点数あたりの Fisher 零点数は 2 を超えない」、",
        "旧定義「格子点数あたりの Fisher 零点数の列の上極限と下極限（実数体への脱出: 完備性）」。",
        "どの主定理の証明も引かないので本文に置かない。",
        "零点密度の章の主定理は、", ref("claim_fisher_zero_mult_count_le_edge_bound"),
        " の個数の挟み込みを自然数の不等式のまま述べており、格子点数で割った有理数も、その列の上極限・下極限も使わない。",
        "Lean の具体版・必要十分版・導出は lean/archive/thermodynamic-limit-unused-claims/、SageMath の検算は sagemath/archive/fisher-zero-density-in-rational-disc-le-two/ に保管した。",
      ]),
      paragraph([
        math(String.raw`L\ge1`), "、", math(String.raw`c\in\mathbb{Q}\times\mathbb{Q}`), "、",
        math(String.raw`r\in\mathbb{Q}_{>0}`), " に対し、", ref("def_fisher_zero_count_in_rational_disc"),
        " の個数を格子点数で割った有理数を",
      ]),
      displayMath(String.raw`\nu_{L}(c,r):=\frac{N_{L}(c,r)}{L^{2}}\ \in\ \mathbb{Q}`),
      paragraph([
        "と置いていた。", math(String.raw`0\le\nu_{L}(c,r)`), " は自然数の商であることから、",
        math(String.raw`\nu_{L}(c,r)\le2`), " は ", math(String.raw`N_{L}(c,r)\le\lvert\mathcal{F}_{L}\rvert\le2L^{2}`),
        " を正の分母 ", math(String.raw`L^{2}`), " で割ることから従う。",
      ]),
      paragraph([
        "上極限・下極限は、列を包含写像 ", math(String.raw`\iota_{\mathbb{Q}\to\mathbb{R}}`),
        " で実数体へ送り、尾部 ",
        math(String.raw`T_{N}(c,r):=\{\iota_{\mathbb{Q}\to\mathbb{R}}(\nu_{L}(c,r))\mid N\le L\}`),
        " の上限 ", math(String.raw`s_{N}`), "・下限 ", math(String.raw`i_{N}`),
        " を取り（空でなく ", math(String.raw`0`), " と ", math(String.raw`2`), " で上下に有界）、",
      ]),
      displayMath(String.raw`\overline{\nu}(c,r):=\inf\{s_{N}(c,r)\mid N\ge1\},\qquad \underline{\nu}(c,r):=\sup\{i_{N}(c,r)\mid N\ge1\}`),
      paragraph([
        "と定めていた。実数体への脱出の理由は完備性で、極限の存在 ",
        math(String.raw`\overline{\nu}(c,r)=\underline{\nu}(c,r)`), " は主張していなかった。",
      ]),
    ],
  },
  {
    id: "note_thermodynamic_limit_def_finite_free_entropy_density_periodic_bounds_archived",
    targets: ["def_finite_free_entropy_density", "claim_open_square_free_entropy_density_nonnegative", "claim_open_square_free_entropy_density_upper_bound"],
    title: { text: "参照用: 周期境界の有限系の自由エントロピー密度の非負性と上界（本文から退避）" },
    body: [
      paragraph([
        "旧主張「正の有理点での分配多項式の値は 1 以上である」「有限系の自由エントロピー密度は非負である」",
        "「正の有理点での分配多項式の値の上からの評価」「有限系の自由エントロピー密度の上からの評価」。",
        "どの主定理の証明も引かないので本文に置かない。",
        "熱力学極限の段が使うのは開境界正方形の密度の非負性 ", ref("claim_open_square_free_entropy_density_nonnegative"),
        " と上界 ", ref("claim_open_square_free_entropy_density_upper_bound"),
        " で、その証明は周期境界の側を引かずに自前の準備で閉じている。",
        "Lean の具体版と導出は lean/archive/thermodynamic-limit-unused-claims/、",
        "SageMath の検算は sagemath/archive/ の finite-free-entropy-density-nonnegative・finite-free-entropy-density-upper-bound・partition-value-upper-bound-at-positive-rational に保管した。",
        "値が 1 以上であることの検算は、全て正の定数配位の検算と同じファイルで、sagemath/archive/partition-value-ge-one-at-positive-rational に保管した。",
      ]),
      paragraph([
        math(String.raw`L\ge1`), "、", math(String.raw`q\in\mathbb{Q}_{>0}`),
        " に対し、旧主張は次の四つの不等式だった（", math(String.raw`\sigma_+`), " は全ての頂点に ",
        math(String.raw`+1`), " を割り当てる定数配位（参照用ノート「全て正の定数配位」）、", math(String.raw`\Psi_L(q)`), " は ",
        ref("def_finite_free_entropy_density"), "）。",
      ]),
      displayMath(String.raw`1\le Z_L(q),\qquad 0\le_{\Lambda_{\mathbb{Q}}}\Psi_L(q),\qquad Z_L(q)\le 2^{L^2}\cdot(1+q)^{2L^2},\qquad \Psi_L(q)\le_{\Lambda_{\mathbb{Q}}}\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}(\ell_2)+2\cdot\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}\bigl(\log(1+q)\bigr)`),
      paragraph([
        "第一は ", math(String.raw`Z_L(q)=\sum_{\sigma}q^{b(\sigma)}`), " から ", math(String.raw`\sigma_+`),
        " の項 ", math(String.raw`q^{b(\sigma_+)}=q^0=1`), "（", math(String.raw`b(\sigma_+)=0`),
        "）を分離し、残りの和が正の有理数の有限和なので ", math(String.raw`0`), " 以上であることから従う。",
        "第三は各項 ", math(String.raw`q^{b(\sigma)}`), " の底を ", math(String.raw`1+q`), " へ、指数を ",
        math(String.raw`b(\sigma)\le2L^2`), " から ", math(String.raw`2L^2`), " へ上げ、配位の個数 ",
        math(String.raw`2^{L^2}`), " を掛けることから従う。",
        "第二と第四は、それぞれ第一と第三を対数 ", ref("def_rational_log"), " と有理数倍 ",
        math(String.raw`\frac{1}{L^2}\cdot\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}(\cdot)`),
        " で順序を保って移したもので、開境界正方形の二つの主張の証明と同じ鎖である（",
        math(String.raw`\log Z^{\mathrm{op}}_{L,L}(q)`), " を ", math(String.raw`\Phi_L(q)=\log Z_L(q)`),
        " に替える）。",
      ]),
    ],
  },
  {
    id: "note_thermodynamic_limit_claim_open_rectangle_gluing_inequality_rational_one_le_side_archived",
    targets: [
      "claim_open_rectangle_gluing_inequality_rational",
      "claim_open_rectangle_iterated_gluing_first_rational",
      "claim_open_rectangle_iterated_gluing_second_rational",
      "claim_open_square_block_tiling_rational",
      "claim_open_square_block_tiling_log",
      "claim_open_square_block_tiling_density",
    ],
    title: { text: "参照用: 接合不等式からブロック敷き詰めの密度までの 1 ≤ q の側（本文から退避）" },
    body: [
      paragraph([
        "旧主張は、以下の六つの主張のそれぞれに ", math(String.raw`1\le q`),
        " の場合を並べていた。どの主定理も ", math(String.raw`0<q\le1`),
        " の場合だけを述べ、その証明は ", math(String.raw`1\le q`),
        " の側を引かないので、本文の主張を ", math(String.raw`0<q\le1`), " の側へ割った。",
        "Lean の具体版と導出は lean/archive/thermodynamic-limit-unused-claims/ の名前が OneLe で終わるファイルに保管した。",
        "必要十分版は ", math(String.raw`0<q\le1`), " の側と共有しているので本体に残した。",
        "SageMath の検算は、各主張の検算から ", math(String.raw`1\le q`), " の検査と ", math(String.raw`1`),
        " より大きい有理点を外した。",
      ]),
      paragraph([
        math(String.raw`a,b,c,k\ge1`), "、", math(String.raw`q\in\mathbb{Q}_{>0}`), "、", math(String.raw`1\le q`),
        " のとき、旧主張の ", math(String.raw`1\le q`), " の側は次のとおりだった（",
        ref("claim_open_rectangle_gluing_inequality_rational"), "、",
        ref("claim_open_rectangle_iterated_gluing_first_rational"), "、",
        ref("claim_open_rectangle_iterated_gluing_second_rational"), "、",
        ref("claim_open_square_block_tiling_rational"), "、",
        ref("claim_open_square_block_tiling_log"), "、",
        ref("claim_open_square_block_tiling_density"), " の順）。",
      ]),
      displayMath(String.raw`\begin{aligned}
&Z^{\mathrm{op}}_{a,b}(q)Z^{\mathrm{op}}_{c,b}(q)\le Z^{\mathrm{op}}_{a+c,b}(q)\le q^b Z^{\mathrm{op}}_{a,b}(q)Z^{\mathrm{op}}_{c,b}(q),\qquad
Z^{\mathrm{op}}_{a,b}(q)Z^{\mathrm{op}}_{a,c}(q)\le Z^{\mathrm{op}}_{a,b+c}(q)\le q^a Z^{\mathrm{op}}_{a,b}(q)Z^{\mathrm{op}}_{a,c}(q),\\
&\bigl(Z^{\mathrm{op}}_{a,b}(q)\bigr)^k\le Z^{\mathrm{op}}_{ka,b}(q)\le q^{(k-1)b}\bigl(Z^{\mathrm{op}}_{a,b}(q)\bigr)^k,\qquad
\bigl(Z^{\mathrm{op}}_{a,b}(q)\bigr)^k\le Z^{\mathrm{op}}_{a,kb}(q)\le q^{(k-1)a}\bigl(Z^{\mathrm{op}}_{a,b}(q)\bigr)^k,\\
&\Bigl(\bigl(Z^{\mathrm{op}}_{a,a}(q)\bigr)^k\Bigr)^k\le Z^{\mathrm{op}}_{ka,ka}(q)\le q^{(k-1)(ka)}\Bigl(q^{(k-1)a}\bigl(Z^{\mathrm{op}}_{a,a}(q)\bigr)^k\Bigr)^k,\\
&k^2\log Z^{\mathrm{op}}_{a,a}(q)\le_{\Lambda}\log Z^{\mathrm{op}}_{ka,ka}(q)\le_{\Lambda}2k(k-1)a\log q+k^2\log Z^{\mathrm{op}}_{a,a}(q),\\
&\Psi^{\mathrm{op}}_{a}(q)\le_{\Lambda_{\mathbb{Q}}}\Psi^{\mathrm{op}}_{ka}(q)\le_{\Lambda_{\mathbb{Q}}}\tfrac{2(k-1)}{ka}\cdot\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}(\log q)+\Psi^{\mathrm{op}}_{a}(q).
\end{aligned}`),
      paragraph([
        "証明はどれも ", math(String.raw`0<q\le1`), " の側と同じ鎖で、不等式の向きだけが反転する。",
        "接合不等式では、接合面の破れ辺数 ", math(String.raw`0\le s\le b`), " に対する自然数冪の順序が ",
        math(String.raw`1\le q^{s}\le q^{b}`), " になり、項ごとに掛けて有限和を取る。",
        "反復接合は同じ帰納法で接合不等式の ", math(String.raw`1\le q`), " の側を引き、敷き詰めは二方向の反復接合を同じ順に合成する。",
        "対数化は ", ref("claim_rational_log_order_iff"), " で比較を移し、密度は ",
        ref("claim_scaled_embedding_order_transfer"), " で ", math(String.raw`\frac{1}{(ka)^2}\cdot\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}`),
        " を通して移す。両端の値を開く準備の等式は ", math(String.raw`0<q\le1`), " の側と共通である。",
      ]),
    ],
  },
  {
    id: "note_thermodynamic_limit_claim_open_rectangle_gluing_inequality_rational_log_form_archived",
    targets: ["claim_open_rectangle_gluing_inequality_rational"],
    title: { text: "参照用: 開境界長方形の接合不等式の対数化（本文から退避）" },
    body: [
      paragraph([
        "旧主張「開境界長方形の接合不等式の対数化（Λ の鎖）」。どの主定理の証明も引かないので本文に置かない。",
        "熱力学極限の段は、対数化を正方形のブロック敷き詰めの評価 ", ref("claim_open_square_block_tiling_log"),
        " の段で行い、長方形の接合不等式そのものの対数化は使わない。",
        "Lean の具体版と導出は lean/archive/thermodynamic-limit-unused-claims/ の OpenRectangleGluingInequalityLog・OpenRectangleGluingInequalityLogFromNecSuf、",
        "SageMath の検算は sagemath/archive/open-rectangle-gluing-inequality-log/ に保管した。",
      ]),
      paragraph([
        math(String.raw`a,b,c\ge1`), "、", math(String.raw`q\in\mathbb{Q}_{>0}`), " について、旧主張は第一の座標の向きで次の二場合を述べていた（",
        math(String.raw`\log`), " は ", ref("def_rational_log"), "、", math(String.raw`\le_{\Lambda}`), " は ",
        ref("def_log_order_group_order"), "）。第二の座標の向きは ", math(String.raw`Z^{\mathrm{op}}_{c,b}`), " を ",
        math(String.raw`Z^{\mathrm{op}}_{a,c}`), " へ、", math(String.raw`Z^{\mathrm{op}}_{a+c,b}`), " を ",
        math(String.raw`Z^{\mathrm{op}}_{a,b+c}`), " へ、係数 ", math(String.raw`b`), " を ", math(String.raw`a`), " へ置き換えたものである。",
      ]),
      displayMath(String.raw`\begin{array}{ll}
0<q\le1:&b\log q+\log Z^{\mathrm{op}}_{a,b}(q)+\log Z^{\mathrm{op}}_{c,b}(q)\le_{\Lambda}\log Z^{\mathrm{op}}_{a+c,b}(q)\le_{\Lambda}\log Z^{\mathrm{op}}_{a,b}(q)+\log Z^{\mathrm{op}}_{c,b}(q),\\[2mm]
1\le q:&\log Z^{\mathrm{op}}_{a,b}(q)+\log Z^{\mathrm{op}}_{c,b}(q)\le_{\Lambda}\log Z^{\mathrm{op}}_{a+c,b}(q)\le_{\Lambda}b\log q+\log Z^{\mathrm{op}}_{a,b}(q)+\log Z^{\mathrm{op}}_{c,b}(q).
\end{array}`),
      paragraph([
        "証明は、両端の値 ", math(String.raw`q^{b}Z^{\mathrm{op}}_{a,b}(q)Z^{\mathrm{op}}_{c,b}(q)`), " と ",
        math(String.raw`Z^{\mathrm{op}}_{a,b}(q)Z^{\mathrm{op}}_{c,b}(q)`), " の対数を ", ref("claim_log_additive"), " と ",
        ref("claim_log_power"), " で開き、", ref("claim_open_rectangle_gluing_inequality_rational"),
        " の有理数の比較を ", ref("claim_rational_log_order_iff"), " で ", math(String.raw`\Lambda`), " へ移すものだった。",
      ]),
    ],
  },
  {
    id: "note_thermodynamic_limit_def_open_square_realized_lower_set_free_energy_density_archived",
    targets: ["def_open_square_realized_lower_set", "def_periodic_free_energy_density_le_one"],
    title: { text: "参照用: 開境界正方形の自由エネルギー密度と、周期境界の密度との一致（本文から退避）" },
    body: [
      paragraph([
        "旧定義「下組の実現像の上限としての開境界正方形の自由エネルギー密度（実数体への脱出: 完備性）」と、",
        "旧定義「周期境界の自由エネルギー密度」に添えていた等式 ", math(String.raw`f^{\mathrm{per}}(q)=f^{\mathrm{op}}(q)`),
        "。どの主定理の証明も引かないので本文に置かない。",
        "熱力学極限の段は周期境界の密度 ", ref("def_periodic_free_energy_density_le_one"),
        " を直接扱い、その上限が定まることは開境界正方形の実現像 ", ref("def_open_square_realized_lower_set"),
        " が空でなく上に有界であることから引く。開境界正方形の側で上限を取った実数は使わない。",
        "Lean の具体版は lean/archive/thermodynamic-limit-unused-claims/ の OpenSquareFreeEnergyDensitySupremum・PeriodicFreeEnergyDensityEqOpenSquare に保管した。",
      ]),
      paragraph([
        math(String.raw`q\in\mathbb{Q}_{>0}`), " に対し、", ref("def_open_square_realized_lower_set"),
        " の実現像が空でなく上に有界であることと実数体の完備性から、",
      ]),
      displayMath(String.raw`f^{\mathrm{op}}(q):=\sup\rho_{\mathbb{R}}\bigl(A^{\mathrm{op}}(q)\bigr)\ \in\ \mathbb{R}`),
      paragraph([
        "と定めていた。上限の定義により、任意の ", math(String.raw`\mu\in A^{\mathrm{op}}(q)`), " で ",
        math(String.raw`\rho_{\mathbb{R}}(\mu)\le f^{\mathrm{op}}(q)`), "（上界である）、任意の ", math(String.raw`b\in\mathbb{R}`),
        " について全ての ", math(String.raw`\mu\in A^{\mathrm{op}}(q)`), " で ", math(String.raw`\rho_{\mathbb{R}}(\mu)\le b`),
        " ならば ", math(String.raw`f^{\mathrm{op}}(q)\le b`), "（最小である）という二つの特徴づけを添えていた。",
        math(String.raw`0<q\le1`), " では ", ref("claim_periodic_density_lower_set_eq_open_square_le_one"),
        " により上限を取る二つの集合が等しいので、同じ集合の上限として ", math(String.raw`f^{\mathrm{per}}(q)=f^{\mathrm{op}}(q)`),
        " が従う。",
      ]),
    ],
  },
  {
    id: "note_thermodynamic_limit_def_open_square_free_entropy_density_per_prime_value_archived",
    targets: ["def_open_square_free_entropy_density"],
    title: { text: "参照用: 開境界正方形の自由エントロピー密度の各素数での値（本文から退避）" },
    body: [
      paragraph([
        "旧定義に添えていた等式。どの証明も引かないので本文に置かない（定義を使う証明は、有理数倍と ",
        math(String.raw`\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}`), " の性質を直接引く）。",
        "Lean の具体版は消した。SageMath の検算からも外した。",
        math(String.raw`L\ge1`), "、", math(String.raw`q\in\mathbb{Q}_{>0}`), "、素数 ", math(String.raw`p`), " について次の三段だった（",
        ref("def_rational_log_order_group"), " の有理数倍と ", math(String.raw`\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}`), " の定義、",
        math(String.raw`\mathbb{Q}`), " の積）。",
      ]),
      displayMath(String.raw`\bigl(\Psi^{\mathrm{op}}_L(q)\bigr)(p)=\frac{1}{L^2}\,\bigl(\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}(\log Z^{\mathrm{op}}_{L,L}(q))\bigr)(p)=\frac{1}{L^2}\,\bigl((\log Z^{\mathrm{op}}_{L,L}(q))(p)/1\bigr)=\frac{(\log Z^{\mathrm{op}}_{L,L}(q))(p)}{L^2}\ \in\ \mathbb{Q}`),
    ],
  },
  {
    id: "note_thermodynamic_limit_def_rational_disc_real_axis_distance_archived",
    targets: ["def_rational_disc"],
    title: { text: "参照用: 実軸上の有理点との距離の二乗との一致（本文から退避）" },
    body: [
      paragraph([
        "旧定義に添えていた等式。どの証明も引かないので本文に置かない。Lean の具体版は消した。",
        math(String.raw`q\in\mathbb{Q}`), " と ", math(String.raw`\xi\in\overline{\mathbb{Q}}`),
        " について、", ref("def_distance_squared_to_rational"), " の ", math(String.raw`\mathrm{dsq}`),
        " と両辺の定義式が一致する（", math(String.raw`b-0=b`), "）ので、次が成り立つ。",
      ]),
      displayMath(String.raw`\mathrm{dsq}_{2}(\xi,(q,0))=\mathrm{dsq}(\xi,q)`),
    ],
  },
  {
    id: "note_thermodynamic_limit_def_finite_free_entropy_density_per_prime_value_archived",
    targets: ["def_finite_free_entropy_density"],
    title: { text: "参照用: 有限系の自由エントロピー密度の各素数での値（本文から退避）" },
    body: [
      paragraph([
        "旧定義に添えていた等式。どの証明も引かないので本文に置かない（定義を使う証明は、有理数倍と ",
        math(String.raw`\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}`), " の性質を直接引く）。Lean の具体版は消した。",
        math(String.raw`L\ge1`), "、", math(String.raw`q\in\mathbb{Q}_{>0}`), "、素数 ", math(String.raw`p`), " について次の三段だった（",
        ref("def_rational_log_order_group"), " の有理数倍と ", math(String.raw`\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}`), " の定義、",
        math(String.raw`\mathbb{Q}`), " の積）。",
      ]),
      displayMath(String.raw`\bigl(\Psi_L(q)\bigr)(p)=\frac{1}{L^2}\,\bigl(\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}(\Phi_L(q))\bigr)(p)=\frac{1}{L^2}\,\bigl(\Phi_L(q)(p)/1\bigr)=\frac{\Phi_L(q)(p)}{L^2}\ \in\ \mathbb{Q}`),
    ],
  },
  {
    id: "note_thermodynamic_limit_def_rational_log_order_group_order_decision_procedure_archived",
    targets: ["def_rational_log_order_group_order"],
    title: { text: "参照用: 有理係数の対数順序群の順序の決定手続き（本文から退避）" },
    body: [
      paragraph([
        "旧定義に添えていた言い換え。どの証明も引かないので本文に置かない。Lean の具体版は消した。",
        ref("claim_rational_log_order_group_order_some_iff_all"), " を両方の共通分母 ",
        math(String.raw`N_{\lambda}N_{\mu}`), "（", ref("claim_common_common_denominator_exists"), "）で読み、",
        ref("claim_common_denominator_multiple"), " により ",
        math(String.raw`\lambda_{N_{\lambda}N_{\mu}}=N_{\mu}\lambda_{N_{\lambda}}`), "、",
        math(String.raw`\mu_{N_{\lambda}N_{\mu}}=N_{\lambda}\mu_{N_{\mu}}`),
        " とすれば、次が成り立つ。右辺は ", ref("def_log_order_group_order"),
        " の判定（二つの有理数の比較）一度で決まるので、この関係は決定可能である。",
      ]),
      displayMath(String.raw`\lambda\le_{\Lambda_{\mathbb{Q}}}\mu\quad\Longleftrightarrow\quad N_{\mu}\lambda_{N_{\lambda}}\le_{\Lambda}N_{\lambda}\mu_{N_{\mu}}`),
    ],
  },
  {
    id: "note_thermodynamic_limit_claim_rational_log_order_group_reflexive_antisymmetric_archived",
    targets: ["claim_rational_log_order_group_order_transitive", "claim_rational_log_order_group_order_total"],
    title: { text: "参照用: 有理係数の対数順序群の順序の反射律と反対称律（本文から退避）" },
    body: [
      paragraph([
        "旧主張は推移律・比較可能性に加えて反射律と反対称律を述べていた。どの証明も反射律と反対称律を引かないので、本文には推移律と比較可能性の二つの主張だけを残した。",
        "Lean の具体版・必要十分版・導出は lean/archive/thermodynamic-limit-unused-claims/ の RationalLogOrderGroupReflAntisymm で始まるファイルに保管した。",
        "任意の ", math(String.raw`\lambda,\mu\in\Lambda_{\mathbb{Q}}`), " について、",
        math(String.raw`\lambda\le_{\Lambda_{\mathbb{Q}}}\lambda`), "（反射律）、および ",
        math(String.raw`\lambda\le_{\Lambda_{\mathbb{Q}}}\mu`), " かつ ", math(String.raw`\mu\le_{\Lambda_{\mathbb{Q}}}\lambda`),
        " ならば ", math(String.raw`\lambda=\mu`), "（反対称律）。",
      ]),
      paragraph([
        "証明は推移律と同じく共通の共通分母 ", math(String.raw`N\ge1`), " の証人へ移し、", ref("claim_log_order_group_linear_order"),
        " の反射律・反対称律へ落とす。反対称律は ", math(String.raw`\lambda_N=\mu_N`), " から次で ",
        math(String.raw`\Lambda_{\mathbb{Q}}`), " の等号へ戻す（", ref("def_rational_log_order_group"), " の有理数倍の結合則、",
        ref("def_common_denominator"), "）。",
      ]),
      displayMath(String.raw`\lambda=\bigl(N^{-1}\cdot N\bigr)\cdot\lambda=N^{-1}\cdot\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}(\lambda_N)=N^{-1}\cdot\iota_{\Lambda\to\Lambda_{\mathbb{Q}}}(\mu_N)=\bigl(N^{-1}\cdot N\bigr)\cdot\mu=\mu`),
    ],
  },
  {
    id: "note_thermodynamic_limit_claim_periodic_open_boundary_comparison_rational_one_le_side_archived",
    targets: ["claim_periodic_open_boundary_comparison_rational"],
    title: { text: "参照用: 周期境界と開境界の境界評価の 1 ≤ q の側（本文から退避）" },
    body: [
      paragraph([
        "旧主張は ", math(String.raw`1\le q`), " の場合も並べていた。どの主定理も ", math(String.raw`0<q\le1`),
        " の場合だけを述べ、その証明は ", math(String.raw`1\le q`), " の側を引かないので、本文の主張を ",
        math(String.raw`0<q\le1`), " の側へ割った。",
        "Lean の具体版と導出は lean/archive/thermodynamic-limit-unused-claims/ の PeriodicOpenComparisonInequalityRationalOneLe で始まるファイルに保管した。",
        "必要十分版は ", math(String.raw`0<q\le1`), " の側と共有しているので本体に残した。",
        math(String.raw`L\ge1`), "、", math(String.raw`q\in\mathbb{Q}`), "、", math(String.raw`1\le q`), " のとき",
      ]),
      displayMath(String.raw`Z^{\mathrm{op}}_{L,L}(q)\le Z_L(q)\le q^{2L}Z^{\mathrm{op}}_{L,L}(q)`),
      paragraph([
        "である。証明は ", ref("claim_periodic_open_boundary_comparison_rational"), " と同じ和の書き換えの後、自然数冪の順序が ",
        math(String.raw`1\le q^{\,s^{\mathrm{bd}}_L(\tau)}\le q^{2L}`), " になり、項ごとに掛けて有限和を取る。",
      ]),
    ],
  },
]);
