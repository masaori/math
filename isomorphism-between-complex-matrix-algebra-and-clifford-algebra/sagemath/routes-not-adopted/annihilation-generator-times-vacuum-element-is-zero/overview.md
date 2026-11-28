# 消滅作用素にあたる元を真空への射影にあたる元に左から掛けると零になることの検算

- 置き場: 対象の主張は 2026-11-28 に本文から参照用ノートへ退避した（どの定理の証明にも引かれないため）。この検算は退避した主張の記録として sagemath/check/ の外に置く。下の「対象ラベル」は本文に無い。

- 対象ラベル: `claim_annihilation_generator_times_vacuum_element_is_zero`
- 対象ラベル: `claim_annihilation_generator_commutes_with_other_number_pair`（方法の項の途中の行）
- 検算: [check_annihilation_generator_times_vacuum_element_is_zero.sage](check_annihilation_generator_times_vacuum_element_is_zero.sage)
- 方法: クリフォード代数の中の等式を、準同型 $`\Phi`$（$`\Phi(a^{\dagger}_i)=c_i`$、$`\Phi(a_i)=c_i^{\mathsf T}`$、$`\Phi(1)=I`$）による行列の像で確かめる。$`a^{\dagger}_S`$・$`a_T`$・$`P`$ の像は、因子の像を同じ順に掛けた行列の積とし、$`x_i`$ の像は $`c_i^{\mathsf T}c_i`$ とする。各 $`i`$ について、番号の違う $`x_j`$ との交換 $`c_i^{\mathsf T}x_j=x_jc_i^{\mathsf T}`$（`claim_annihilation_generator_commutes_with_other_number_pair` の像）、一つの因子を取り出す分解 $`\Phi(P)=L(x_iR)`$、準備の $`c_i^{\mathsf T}L=Lc_i^{\mathsf T}`$、$`c_i^{\mathsf T}c_i^{\mathsf T}=0`$ と、主張の像 $`c_i^{\mathsf T}\Phi(P)=0`$ を確かめる。否定コントロールとして、$`c_i\Phi(P)\neq0`$ を確かめた。計算は整数行列の厳密計算（`ZZ`）である。
- 実行: `micromamba run -n sage sage sagemath/routes-not-adopted/annihilation-generator-times-vacuum-element-is-zero/check_annihilation_generator_times_vacuum_element_is_zero.sage`（SageMath 10.9、2026-11-12。途中の行の対象ラベルを足した 2026-11-15 に再実行して通過）。
- 結果: 通過。$`M=1,2,3`$ のすべてで全項目が成り立った。
- 位置づけ: 行列への像での確認であり、クリフォード代数の中の等式の証明ではない。有限個の $`M`$ での裏取りであり、すべての $`M`$ についての証明でもない。
