# 生成・消滅作用素にあたる元が、番号の違う消滅と生成の積と交換することの検算

- 対象ラベル: `claim_creation_generator_commutes_with_other_number_pair`
- 対象ラベル: `claim_annihilation_generator_commutes_with_other_number_pair`
- 検算: [check_generators_commute_with_other_number_pair.sage](check_generators_commute_with_other_number_pair.sage)
- 方法: クリフォード代数の中の等式を、準同型 $`\Phi`$（$`\Phi(a^{\dagger}_i)=c_i`$、$`\Phi(a_i)=c_i^{\mathsf T}`$、$`\Phi(1)=I`$）による行列の像で確かめる。$`i\neq j`$ の各組で、生成の側は証明の準備 $`c_ic_j^{\mathsf T}+c_j^{\mathsf T}c_i=0`$ と、$`c_i(c_j^{\mathsf T}c_j)`$ から $`(c_j^{\mathsf T}c_j)c_i`$ までの式変形の 11 の値を隣どうし比べる。消滅の側は準備の反交換 $`c_i^{\mathsf T}c_j+c_jc_i^{\mathsf T}=0`$・$`c_i^{\mathsf T}c_j^{\mathsf T}=-c_j^{\mathsf T}c_i^{\mathsf T}`$ と主張の像を確かめる。否定コントロールとして、$`j=i`$ では $`c_i`$・$`c_i^{\mathsf T}`$ が $`c_i^{\mathsf T}c_i`$ と交換しないことを確かめた。計算は整数行列の厳密計算（`ZZ`）である。
- 実行: `micromamba run -n sage sage sagemath/check/generators-commute-with-other-number-pair/check_generators_commute_with_other_number_pair.sage`（SageMath 10.9、2026-11-28）。
- 結果: 通過。$`M=1,2,3`$ のすべてで全項目が成り立った（$`M=1`$ は $`i\neq j`$ の組が無く、否定コントロールだけを確かめた）。
- 位置づけ: 行列への像での確認であり、クリフォード代数の中の等式の証明ではない。有限個の $`M`$ での裏取りであり、すべての $`M`$ についての証明でもない。これまでこの二つの主張は、本文から退避した「消滅作用素にあたる元と真空への射影にあたる元の積」「真空への射影にあたる元と生成作用素にあたる元の積」の検算（`sagemath/routes-not-adopted/`）の途中の行で確かめていた。
