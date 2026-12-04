# Credits

## Exercise illustrations

The exercise art in `assets/art/` comes from
[Workout Guide](https://github.com/bryllim/workout-guide) by
[Bryl Lim](https://bryllim.com), which builds on pose artwork from
[Everkinetic](https://github.com/everkinetic/data).

Both are licensed under
[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), and GymMane's
copy stays under that same license — the rest of the app is GPLv3.

**Changes made.** Each Workout Guide frame is a 512 × 512 SVG holding a single
`<path>`. That path data was lifted into one plain-text file per exercise —
three lines, one per frame — so the app draws it with `path_drawing` and tints
it with the current theme instead of shipping a fixed-colour image. The
geometry is untouched.

Every exercise in the catalogue names the illustration it uses in its `art:`
field, and the files under `assets/art/` are named after the Workout Guide
exercise they come from, so any frame can be traced back to its original.
Several exercises share one illustration when they are the same movement done
with different equipment.

**Taken straight from Everkinetic.** 88 illustrations that Workout Guide does
not use come directly from the Everkinetic `dist/svg/` drawings: each
exercise's two poses (`NNNN-relaxation.svg` and `NNNN-tension.svg`) were
rasterized, cropped to the same box so they stay aligned, recoloured for
monochrome display and vector-traced with potrace into a single path per pose,
the same treatment Workout Guide gives its Everkinetic frames. Those files hold
two lines instead of three.

**From Open Exercise Art.** `reverse-pec-deck` and `bayesian-cable-curl` start from
single drawings of [Open Exercise Art](https://github.com/AlexMollard/Open-Exercise-Art)
by Alex Mollard, under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/):
`reverse-pec-deck.svg` and `one-arm-cable-curl.svg`. The other two frames of each were made
by moving the arms and the machine parts of that same drawing; the body and the line weight
are unchanged.

## Fonts

Nunito, by the Nunito Project Authors, under the SIL Open Font License
(`assets/fonts/Nunito-OFL.txt`).

## Alimentos brasileiros

A composição nutricional e as porções de referência destes seis alimentos vêm da
Tabela Brasileira de Composição de Alimentos (TBCA, USP e FoRC). Os pratos
combinam esses alimentos em porções editáveis. O peso de uma medida caseira
varia conforme o utensílio e o preparo.

- [Arroz branco cozido, BRC0018A](https://www.tbca.net.br/base-dados-en/int_food_composition.php?cod_produto=BRC0018A)
- [Feijão-carioca cozido com caldo, BRC0001T](https://www.tbca.net.br/base-dados-en/int_food_composition.php?cod_produto=BRC0001T)
- [Tapioca sem recheio, BRC0906B](https://www.tbca.net.br/base-dados-en/int_food_composition.php?cod_produto=BRC0906B)
- [Cuscuz de milho cozido, BRC0409A](https://www.tbca.net.br/base-dados-en/int_food_composition.php?cod_produto=BRC0409A)
- [Queijo minas frescal, BRC0052G](https://www.tbca.net.br/base-dados-en/int_food_composition.php?cod_produto=BRC0052G)
- [Pão de queijo assado, BRC0123B](https://www.tbca.net.br/base-dados-en/int_food_composition.php?cod_produto=BRC0123B)

Os valores por 100 g da parte comestível dos alimentos abaixo vêm da Tabela 1 da
[TACO, 4ª edição revisada e ampliada, NEPA/Unicamp, 2011](https://nepa.unicamp.br/tabela-brasileira-de-composicao-de-alimentos-4a-edicao/).
Os pesos das medidas caseiras vêm das fichas da TBCA indicadas abaixo.

| Alimento no app | Item TACO | Medida caseira |
| --- | --- | --- |
| Pão francês | 53 | [1 unidade média (50 g), TBCA BRC0002A](https://www.tbca.net.br/base-dados/int_composicao_alimentos.php?n0REd3kv7e86D%2BViXWYUnQ%3D%3D=VEl0cBnPOcyN476AEIhAIA%3D%3D) |
| Banana-prata crua | 182 | [1 unidade média sem casca (40 g), TBCA BRC0011C](https://www.tbca.net.br/base-dados/int_composicao_alimentos.php?n0REd3kv7e86D%2BViXWYUnQ%3D%3D=2TForHUFkQoNZIv4AIRJVA%3D%3D) |
| Mandioca cozida | 129 | Em gramas |
| Mamão formosa cru | 225 | [1 fatia média (170 g de polpa), TBCA BRC0045C](https://www.tbca.net.br/base-dados/int_composicao_alimentos.php?n0REd3kv7e86D%2BViXWYUnQ%3D%3D=N%2BgREPajSjWOCcTNi5hX7g%3D%3D) |
| Açaí em polpa congelada | 168 | Em gramas |
| Açaí com xarope de guaraná e glicose | 167 | Em gramas |

## Consulta de código de barras

Dados de produtos fornecidos pelos colaboradores da [Open Food Facts](https://world.openfoodfacts.org/)
sob a [Open Database License 1.0](https://opendatacommons.org/licenses/odbl/1-0/).
O Repforja consulta apenas por código e só guarda o alimento após revisão e
salvamento pelo usuário. A fonte continua identificada no formulário do alimento
salvo. As fotos da Open Food Facts são [CC BY-SA](https://creativecommons.org/licenses/by-sa/3.0/).
O Repforja não consulta nem importa essas fotos.

O leitor usa a [câmera do Flutter](https://pub.dev/packages/camera/license)
(BSD-3-Clause) e [zxing_lib](https://pub.dev/packages/zxing_lib/license)
(Apache-2.0) para decodificar os quadros localmente. Essa combinação evita o SDK
de análise de uso do ML Kit e mantém a leitura disponível sem internet.

| Dependência nova | Licença |
| --- | --- |
| camera, camera_android_camerax, camera_avfoundation, camera_platform_interface, camera_web | BSD-3-Clause |
| stream_transform | BSD-3-Clause |
| zxing_lib, charset | Apache-2.0 |
| AndroidX CameraX (Android) | Apache-2.0 |

## Alimentos brasileiros adicionais

Valores por 100 g da parte comestível da [TACO, 4ª edição revisada e ampliada,
NEPA/Unicamp, 2011, Tabela 1](https://nepa.unicamp.br/tabela-brasileira-de-composicao-de-alimentos-4a-edicao/).
A publicação autoriza a reprodução quando a fonte é citada. Os pesos das
medidas caseiras de referência, quando indicados, são estimativas editáveis.

| Alimento | Item da TACO | Porção de referência |
| --- | --- | --- |
| Peito de frango grelhado sem pele | 410 | Em gramas |
| Ovo cozido | 488 | 1 unidade sem casca (50 g) |
| Farofa de mandioca temperada | 131 | 1 colher de sopa (15 g) |
| Carne moída de acém, cozida | 326 | Em gramas |
| Mandioca frita | 132 | Em gramas |
| Iogurte natural | 448 | 1 colher de sopa (15 g) |

O whey concentrado usa a [ficha técnica do Whey 100% Pure baunilha, Integralmédica](https://loca.integralmedica.com.br/WebTrade/Produtos/FichaTecnica/77212.pdf#page=2).
A porção do rótulo tem 30 g (dois dosadores). O catálogo converte os valores
para 100 g e oferece a medida de 15 g por dosador. Os pratos usam os valores
e os ingredientes já creditados neste arquivo. O pão francês com manteiga
combina uma unidade de 50 g com 5 g de manteiga.
