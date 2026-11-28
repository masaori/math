import { defineNotes, displayMath, math, paragraph, ref } from "../schema.ts";

// 章「同型の証明」に紐づく参照用ノート。文書本体ではないので最終成果物には載らない。

export default defineNotes([
  {
    id: "note_isomorphism_claim_existence_of_orthogonal_basis_for_nondegenerate_quadratic_form_route_through_orthogonal_complement",
    targets: ["claim_existence_of_orthogonal_basis_for_nondegenerate_quadratic_form"],
    title: { text: "採らなかった経路：直交する部分空間へ移って基底の長さで帰納する" },
    body: [
      paragraph([
        "よく知られた証明は、", math(String.raw`q(v)\neq 0`), " の元 ", math(String.raw`v`), " を取り、", math(String.raw`v`), " と ", math(String.raw`B_q`),
        " で直交する元の全体 ", math(String.raw`v^{\perp}`), " へ移って、その上で ", math(String.raw`q`), " が非退化であることと、",
        math(String.raw`b_j-\bigl(B_q(b_j,v)/B_q(v,v)\bigr)v`), " が ", math(String.raw`v^{\perp}`), " の基底であることを示し、基底の長さについての帰納法を回す。",
      ]),
      paragraph([
        "この経路では、部分空間 ", math(String.raw`v^{\perp}`), " を ℂ-線型空間として定め、",
        math(String.raw`v^{\perp}`), " の元を ", math(String.raw`V`), " の元として使うための包含写像に名前を付け、", math(String.raw`q`),
        " を ", math(String.raw`v^{\perp}`), " へ制限した写像が二次形式で非退化であることを示す必要がある。本文はこれを避け、",
        "元をすべて ", math(String.raw`V`), " の中に置いたまま、「第 k 元まで直交化された基底」の k についての帰納法で示した。",
        "基底の取り替えは「各元に一つの元の倍を足した族」の一種類だけで済み、非退化性は ", math(String.raw`V`), " の上で一度だけ使う。",
        "包含写像を通した行き来（同一視の置き場）が生じないので、この経路は採らなかった。",
      ]),
    ],
  },
  {
    id: "note_isomorphism_theorem_homomorphisms_between_general_clifford_algebra_and_matrices_indexed_by_numbers_are_mutually_inverse_isomorphisms_correspondence_with_ising_paper",
    targets: ["theorem_homomorphisms_between_general_clifford_algebra_and_matrices_indexed_by_numbers_are_mutually_inverse_isomorphisms"],
    title: { text: "複素行列版イジングの論文の設定・記号との対応" },
    body: [
      paragraph([
        "複素行列版イジングの論文（exact-solution-of-2d-ising-model の structured-latex。ラベル def_kronecker、def_site_pauli_matrices、def_jordan_wigner_Z_matrices、def_jordan_wigner_Y_matrices を 2026-11-13 と 2026-11-14 に読んだ）は、",
        "各成分が 1 か 2 である組の全体を添字とし、組 ", math(String.raw`I`), " をあちらの論文の写像 ", math(String.raw`\nu`), " による番号 ", math(String.raw`\nu(I)=1+\sum_{k}(i_k-1)2^{M-k}`), " と同一視して ",
        math(String.raw`\mathrm{Mat}(2^{M},\mathbb{C})`), " のクロネッカー積を定める。本文はこの番号を ", math(String.raw`\mathrm{num}_M`), "（", ref("def_number_of_tuple_with_first_site_as_highest_digit"),
        "）として名前を付け、同一視の代わりに全単射であること（", ref("claim_number_of_tuple_with_first_site_as_highest_digit_is_bijection"), "）を示してから、",
        "同じ形のクロネッカー積・サイトごとの Pauli 行列・", math(String.raw`Z^{(2^M)}_m`), "・", math(String.raw`Y^{(2^M)}_m`), " を定めた。",
      ]),
      paragraph([
        "あちらの虚数単位 ", math(String.raw`i`), " は、この本文の ", math(String.raw`\mathrm{i}`), "（", ref("def_imaginary_unit"), "）に当たり、", math(String.raw`(Y,Q)`), " を ",
        math(String.raw`(\mathbb{C}^{2M},\sum_a v_a^2)`), "、", math(String.raw`e`), " を標準基底にとった場合があちらの設定である。この場合に系の同型 ",
        math(String.raw`\widehat{\Omega}`), " は、", math(String.raw`\gamma_Y(e_m)`), "・", math(String.raw`\gamma_Y(e_{M+m})`), " をあちらの ", math(String.raw`Z_m`), "・", math(String.raw`Y_m`), " へ送る（",
        ref("theorem_homomorphism_to_matrices_indexed_by_numbers_sends_first_half_of_orthonormal_basis_to_jordan_wigner_z_matrix"), "、",
        ref("theorem_homomorphism_to_matrices_indexed_by_numbers_sends_second_half_of_orthonormal_basis_to_jordan_wigner_y_matrix"), "）。",
      ]),
      paragraph([
        "番号付け ", math(String.raw`r_M`), " は、本文の 2 進の番号付け（", ref("claim_binary_numbering_is_numbering_of_power_set"), " の写像。", math(String.raw`M`),
        " を含むかどうかが最上位の桁）とは桁の向きが逆である。2 進の番号付けで付け替えると、あちらの行列とは添字の並べ替えだけ違う行列になる。",
        "Jordan–Wigner の弦 ", math(String.raw`\sigma^x_1\cdots\sigma^x_{m-1}`), " は、生成作用素の行列の符号 ", math(String.raw`\varsigma(N_m(T))`), " を担うクロネッカー積の因子 ",
        math(String.raw`\sigma^z`), "（", math(String.raw`k<m`), "）を、", math(String.raw`K\sigma^z=\sigma^x K`), " で移したものである。",
      ]),
    ],
  },
  {
    id: "note_isomorphism_claim_annihilation_generator_times_vacuum_element_is_zero_route_not_adopted",
    targets: ["def_vacuum_element_of_split_clifford_algebra"],
    title: { text: "本文から外した主張：消滅作用素にあたる元を真空への射影にあたる元に左から掛けると零になる" },
    body: [
      paragraph([
        "本文から外した主張（もとのラベル claim_annihilation_generator_times_vacuum_element_is_zero）。Ψ と Φ が互いに逆であることの証明は、真空にあたる元を生成・消滅にあたる元の積で挟んだ形（", ref("claim_vacuum_element_sandwich_of_annihilation_and_creation_products"), "）で扱い、消滅にあたる元と真空にあたる元の積が零になることはどの定理の証明にも引かれない。2026-11-28 の Lean の点検（全ての具体版が本文の定理のどれかへ繋がること）で、どの定理にも至らない主張として本文から退避した。Lean の形式化は lean/CliffordMatrixIsomorphism/RoutesNotAdopted/ に置く。",
      ]),
      paragraph(["主張。"]),
      paragraph([
        math(String.raw`M`), "、", math(String.raw`\mathrm{Cl}(V,q)`), " を ", ref("def_clifford_algebra_of_split_quadratic_space"), " のもの、",
        math(String.raw`a_i`), " を ", ref("def_annihilation_generator_of_split_clifford_algebra"), " の元、", math(String.raw`P`), " を真空への射影にあたる元（",
        ref("def_vacuum_element_of_split_clifford_algebra"), "）とする。すべての ", math(String.raw`i\in\{1,\dots,M\}`), " について次が成り立つ。",
      ]),
      displayMath(String.raw`a_i\cdot_{\mathrm{Cl}(V,q)}P=0_{\mathrm{Cl}(V,q)}`),
      paragraph(["証明。"]),
      paragraph([
        math(String.raw`A:=\mathrm{Cl}(V,q)`), " と置き、", math(String.raw`x_j`), "（", math(String.raw`j\in\{1,\dots,M\}`), "）を ",
        ref("def_vacuum_factor_of_split_clifford_algebra"), " のものとする。", math(String.raw`L:=\prod_{A,\,j=1}^{i-1}x_j`), "、",
        math(String.raw`R:=\prod_{A,\,r=1}^{M-i}x_{i+r}`), " と置く（", ref("def_ordered_product_in_algebra"), "）。",
      ]),
      paragraph([
        "準備。", math(String.raw`j\in\{1,\dots,i-1\}`), " なら ", math(String.raw`j\neq i`), " なので ", math(String.raw`a_i\cdot_A x_j=x_j\cdot_A a_i`), " である（",
        ref("claim_annihilation_generator_commutes_with_other_number_pair"), "）。したがって ", ref("claim_element_commuting_with_each_factor_commutes_with_ordered_product"),
        " を ", math(String.raw`u:=a_i`), "、", math(String.raw`n:=i-1`), "、族 ", math(String.raw`x_1,\dots,x_{i-1}`), " に当てて、",
        math(String.raw`a_i\cdot_A L=L\cdot_A a_i`), " が成り立つ。",
      ]),
      displayMath(String.raw`\begin{aligned}
a_i\cdot_A P
&=a_i\cdot_A\Bigl(L\cdot_A\bigl(x_i\cdot_A R\bigr)\Bigr)
&&\left(\because\ n:=M\text{、}p:=i\text{。}\blkref{def_vacuum_element_of_split_clifford_algebra}\text{、}\blkref{claim_ordered_product_in_algebra_with_one_factor_singled_out}\right)\\
&=\bigl(a_i\cdot_A L\bigr)\cdot_A\bigl(x_i\cdot_A R\bigr)
&&\left(\because\ U_{\mathrm{ring}}(A)\ \text{の乗法の結合法則。}\blkref{def_unital_ring}\right)\\
&=\bigl(L\cdot_A a_i\bigr)\cdot_A\bigl(x_i\cdot_A R\bigr)
&&\left(\because\ \text{準備}\right)\\
&=L\cdot_A\Bigl(a_i\cdot_A\bigl(x_i\cdot_A R\bigr)\Bigr)
&&\left(\because\ U_{\mathrm{ring}}(A)\ \text{の乗法の結合法則。}\blkref{def_unital_ring}\right)\\
&=L\cdot_A\Bigl(\bigl(a_i\cdot_A x_i\bigr)\cdot_A R\Bigr)
&&\left(\because\ U_{\mathrm{ring}}(A)\ \text{の乗法の結合法則。}\blkref{def_unital_ring}\right)\\
&=L\cdot_A\Bigl(\bigl(a_i\cdot_A(a_i\cdot_A a^{\dagger}_i)\bigr)\cdot_A R\Bigr)
&&\left(\because\ x_i\ \text{の置き方。}\blkref{def_vacuum_factor_of_split_clifford_algebra}\right)\\
&=L\cdot_A\Bigl(\bigl((a_i\cdot_A a_i)\cdot_A a^{\dagger}_i\bigr)\cdot_A R\Bigr)
&&\left(\because\ U_{\mathrm{ring}}(A)\ \text{の乗法の結合法則。}\blkref{def_unital_ring}\right)\\
&=L\cdot_A\Bigl(\bigl(0_A\cdot_A a^{\dagger}_i\bigr)\cdot_A R\Bigr)
&&\left(\because\ \blkref{claim_square_of_annihilation_generator_is_zero}\right)\\
&=L\cdot_A\bigl(0_A\cdot_A R\bigr)
&&\left(\because\ \blkref{claim_zero_times_element_in_algebra_is_zero}\right)\\
&=L\cdot_A 0_A
&&\left(\because\ \blkref{claim_zero_times_element_in_algebra_is_zero}\right)\\
&=0_A
&&\left(\because\ \blkref{claim_element_times_zero_in_algebra_is_zero}\right).
\end{aligned}`),
    ],
  },
  {
    id: "note_isomorphism_claim_vacuum_element_times_creation_generator_is_zero_route_not_adopted",
    targets: ["def_vacuum_element_of_split_clifford_algebra"],
    title: { text: "本文から外した主張：真空への射影にあたる元に生成作用素にあたる元を右から掛けると零になる" },
    body: [
      paragraph([
        "本文から外した主張（もとのラベル claim_vacuum_element_times_creation_generator_is_zero）。Ψ と Φ が互いに逆であることの証明は、真空にあたる元を生成・消滅にあたる元の積で挟んだ形（", ref("claim_vacuum_element_sandwich_of_annihilation_and_creation_products"), "）で扱い、真空にあたる元と生成にあたる元の積が零になることはどの定理の証明にも引かれない。2026-11-28 の Lean の点検（全ての具体版が本文の定理のどれかへ繋がること）で、どの定理にも至らない主張として本文から退避した。Lean の形式化は lean/CliffordMatrixIsomorphism/RoutesNotAdopted/ に置く。",
      ]),
      paragraph(["主張。"]),
      paragraph([
        math(String.raw`M`), "、", math(String.raw`\mathrm{Cl}(V,q)`), " を ", ref("def_clifford_algebra_of_split_quadratic_space"), " のもの、",
        math(String.raw`a^{\dagger}_i`), " を ", ref("def_creation_generator_of_split_clifford_algebra"), " の元、", math(String.raw`P`), " を真空への射影にあたる元（",
        ref("def_vacuum_element_of_split_clifford_algebra"), "）とする。すべての ", math(String.raw`i\in\{1,\dots,M\}`), " について次が成り立つ。",
      ]),
      displayMath(String.raw`P\cdot_{\mathrm{Cl}(V,q)}a^{\dagger}_i=0_{\mathrm{Cl}(V,q)}`),
      paragraph(["証明。"]),
      paragraph([
        math(String.raw`A:=\mathrm{Cl}(V,q)`), " と置き、", math(String.raw`x_j`), "（", math(String.raw`j\in\{1,\dots,M\}`), "）を ",
        ref("def_vacuum_factor_of_split_clifford_algebra"), " のものとする。", math(String.raw`L:=\prod_{A,\,j=1}^{i-1}x_j`), "、",
        math(String.raw`R:=\prod_{A,\,r=1}^{M-i}x_{i+r}`), " と置く（", ref("def_ordered_product_in_algebra"), "）。",
      ]),
      paragraph([
        "準備。", math(String.raw`r\in\{1,\dots,M-i\}`), " なら ", math(String.raw`i+r\neq i`), " なので ", math(String.raw`a^{\dagger}_i\cdot_A x_{i+r}=x_{i+r}\cdot_A a^{\dagger}_i`),
        " である（", ref("claim_creation_generator_commutes_with_other_number_pair"), " の ", math(String.raw`j`), " に ", math(String.raw`i+r`), " を当てる）。したがって ",
        ref("claim_element_commuting_with_each_factor_commutes_with_ordered_product"), " を ", math(String.raw`u:=a^{\dagger}_i`), "、", math(String.raw`n:=M-i`),
        "、族 ", math(String.raw`r\mapsto x_{i+r}`), " に当てて、", math(String.raw`a^{\dagger}_i\cdot_A R=R\cdot_A a^{\dagger}_i`), " が成り立つ。",
      ]),
      displayMath(String.raw`\begin{aligned}
P\cdot_A a^{\dagger}_i
&=\Bigl(L\cdot_A\bigl(x_i\cdot_A R\bigr)\Bigr)\cdot_A a^{\dagger}_i
&&\left(\because\ n:=M\text{、}p:=i\text{。}\blkref{def_vacuum_element_of_split_clifford_algebra}\text{、}\blkref{claim_ordered_product_in_algebra_with_one_factor_singled_out}\right)\\
&=L\cdot_A\Bigl(\bigl(x_i\cdot_A R\bigr)\cdot_A a^{\dagger}_i\Bigr)
&&\left(\because\ U_{\mathrm{ring}}(A)\ \text{の乗法の結合法則。}\blkref{def_unital_ring}\right)\\
&=L\cdot_A\Bigl(x_i\cdot_A\bigl(R\cdot_A a^{\dagger}_i\bigr)\Bigr)
&&\left(\because\ U_{\mathrm{ring}}(A)\ \text{の乗法の結合法則。}\blkref{def_unital_ring}\right)\\
&=L\cdot_A\Bigl(x_i\cdot_A\bigl(a^{\dagger}_i\cdot_A R\bigr)\Bigr)
&&\left(\because\ \text{準備}\right)\\
&=L\cdot_A\Bigl(\bigl(x_i\cdot_A a^{\dagger}_i\bigr)\cdot_A R\Bigr)
&&\left(\because\ U_{\mathrm{ring}}(A)\ \text{の乗法の結合法則。}\blkref{def_unital_ring}\right)\\
&=L\cdot_A\Bigl(\bigl((a_i\cdot_A a^{\dagger}_i)\cdot_A a^{\dagger}_i\bigr)\cdot_A R\Bigr)
&&\left(\because\ x_i\ \text{の置き方。}\blkref{def_vacuum_factor_of_split_clifford_algebra}\right)\\
&=L\cdot_A\Bigl(\bigl(a_i\cdot_A(a^{\dagger}_i\cdot_A a^{\dagger}_i)\bigr)\cdot_A R\Bigr)
&&\left(\because\ U_{\mathrm{ring}}(A)\ \text{の乗法の結合法則。}\blkref{def_unital_ring}\right)\\
&=L\cdot_A\Bigl(\bigl(a_i\cdot_A 0_A\bigr)\cdot_A R\Bigr)
&&\left(\because\ \blkref{claim_square_of_creation_generator_is_zero}\right)\\
&=L\cdot_A\bigl(0_A\cdot_A R\bigr)
&&\left(\because\ \blkref{claim_element_times_zero_in_algebra_is_zero}\right)\\
&=L\cdot_A 0_A
&&\left(\because\ \blkref{claim_zero_times_element_in_algebra_is_zero}\right)\\
&=0_A
&&\left(\because\ \blkref{claim_element_times_zero_in_algebra_is_zero}\right).
\end{aligned}`),
    ],
  },
]);
