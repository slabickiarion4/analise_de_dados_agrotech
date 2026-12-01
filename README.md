# AgroTech Solutions — Auditoria de Dados e Indicadores Gerenciais

> Repositório `analise_de_dados_agrotech` · Disciplina de Banco de Dados · ADS — Senac São José dos Pinhais

## 1. Visão geral

**Integrante:** Arion Slabicki.

**Objetivo.** A AgroTech Solutions comercializa produtos agrícolas e consolidou os dados de suas filiais em uma única base. A integração trouxe duplicidades, erros de digitação, valores incorretos, datas incompatíveis e registros de teste. O projeto trata esses problemas, produz um relatório gerencial e cria 10 KPIs para apoiar decisões da diretoria.

**O que foi feito em cada parte:**

- **Preparação:** criação do banco `agropecuaria_db`, da tabela `tb_vendas_agro` e carga de 75 registros.
- **Parte 1 — Limpeza e tratamento:** 10 questões (duplicados, nomes, fornecedores, valores, quantidades, estados, categorias, datas, registros de teste e bloqueio de defensivos). Cada `UPDATE`/`DELETE` foi precedido de um `SELECT` com o mesmo filtro. A base passou de 75 para **68 registros**.
- **Parte 2 — Relatório gerencial:** 10 consultas sobre a base tratada (disponibilidade, fornecedores, valores, estados, estoque e período).
- **Parte 3 — KPIs:** 10 indicadores (KPI 01 a KPI 10) com objetivo, regra de cálculo, consulta, resultado e interpretação.
- **Apresentação:** slides com os 10 KPIs, resultados, interpretações e conclusão gerencial.

**Conteúdo do repositório:**

| Arquivo | Descrição |
|---|---|
| `README.md` | Esta documentação |
| `AgroTech_Integrantes.sql` | Script único: banco, tabela, carga, Partes 1, 2 e 3 |
| `AgroTech_KPIs_Integrantes.pptx` | Slides com os 10 KPIs e a conclusão gerencial |

## 2. Como executar

**Requisitos:** MySQL 8.x (servidor) e um cliente — MySQL Workbench ou linha de comando. Não é preciso criar nada antes: o script parte de um ambiente em que o banco ainda não existe.

**Arquivo a executar:** `AgroTech_Integrantes.sql` (cria o banco, carrega a base, aplica o tratamento e executa o relatório e os KPIs, nesta ordem).

**Pelo MySQL Workbench:** `File > Open SQL Script…` → selecione o arquivo → clique em *Execute* (raio). Os resultados de cada `SELECT` aparecem em abas separadas.

**Pela linha de comando:**

```bash
mysql -u root -p --default-character-set=utf8mb4 < AgroTech_Integrantes.sql
```

**Pontos de atenção:**

- O script começa com `DROP DATABASE IF EXISTS agropecuaria_db;`, o que permite reexecutá-lo do zero. Se já houver um banco com esse nome, ele será recriado.
- `SET SQL_SAFE_UPDATES = 0;` desativa o modo seguro do Workbench, que bloqueia `UPDATE`/`DELETE` sem filtro por chave primária.
- Os filtros de texto da Parte 1 usam `COLLATE utf8mb4_bin`. O MySQL, por padrão, ignora acentos nas comparações (`'Racão' = 'Ração'`); sem o `COLLATE`, o filtro da questão 01 apagaria por engano o registro `Racão Bovina 25kg` (que deve ser preservado) e as conferências listariam registros já corretos.
- Cada parte, questão e KPI é identificado por comentários (`-- PARTE 1 | QUESTÃO 01`, `-- KPI 01`), o que permite localizar qualquer consulta rapidamente.

## 3. Dicionário de dados

**Finalidade da tabela `tb_vendas_agro`:** consolidar, em uma única base, os registros de produtos agropecuários das filiais da AgroTech Solutions, com categoria, fornecedor, estado, quantidade armazenada, valor unitário, data e situação de estoque. É a única tabela do projeto e a fonte de todas as consultas e KPIs.

**O que representa cada linha:** um registro de produto/lote cadastrado em uma filial — um produto de um fornecedor, em um estado, com sua quantidade, seu valor unitário e a data do registro.

| Coluna | Tipo | Descrição | Restrições / regras | Exemplo (base tratada) |
|---|---|---|---|---|
| `id` | INT | Identificador do registro | Chave primária; única e não nula. Em duplicidades, o menor id é o original | `1` |
| `produto` | VARCHAR(100) | Nome do produto | Grafia padronizada (ex.: `Milho Safrinha`, `Inseticida Power`) | `Milho Safrinha` |
| `categoria` | VARCHAR(50) | Categoria do produto | Valores válidos: Grãos, Rações, Fertilizantes, Defensivos, Minerais, Sementes | `Grãos` |
| `fornecedor` | VARCHAR(100) | Fornecedor do produto | Valores válidos: AgroSul, Campo Verde, NutriCampo, AgroMax, BioPlant, Solo Forte | `AgroSul` |
| `estado` | VARCHAR(50) | Estado (UF) do registro | Sigla de 2 letras (ex.: PR, MT, SP) | `PR` |
| `quantidade` | INT | Unidades armazenadas no registro | Maior que 0 na base tratada | `120` |
| `valor_unitario` | DECIMAL(10,2) | Valor de cada unidade, em reais | Maior que 0; duas casas decimais | `89.90` |
| `data_venda` | DATE | Data do registro (AAAA-MM-DD) | Até 31/12/2025 (limite do período operacional válido) | `2025-01-10` |
| `estoque` | BOOLEAN | Disponibilidade para comercialização | `true`/1 = disponível; `false`/0 = indisponível (em falta ou bloqueado) | `true` |

**Como interpretar as colunas principais:**

- **`quantidade`** é a quantidade de **unidades** do registro. Somar `quantidade` dá unidades; contar linhas (`COUNT(*)`) dá **registros**. São medidas diferentes e aparecem separadas nos resultados.
- **`estoque`** indica se o registro está liberado para comercialização. `false` não significa necessariamente falta física: os defensivos acima de R$ 800,00 foram marcados `false` por decisão da diretoria (Parte 1, questão 10).
- **`data_venda`** é a data do registro na base; a base não informa a quantidade efetivamente vendida em cada operação. Por isso, `quantidade × valor_unitario` é tratado como **valor potencial do estoque** e nunca como faturamento ou lucro.

## 4. Resultados do tratamento e do relatório gerencial

### 4.1 Parte 1 — Tratamento dos dados

A base foi carregada com **75 registros** e terminou com **68 registros** (7 removidos: 3 duplicados + 4 com data posterior a 31/12/2025). As demais correções alteraram valores sem apagar registros.

| Questão | Problema | Ação | Registros afetados |
|---|---|---|---|
| 01 | Duplicados de Milho Safrinha, Soja Premium e Ração Bovina 25kg | `DELETE` mantendo o menor id (ids 51, 52, 53) | 3 removidos |
| 02 | Nomes de produtos com erro de digitação | `UPDATE` com `CASE` (5 nomes) | 5 corrigidos |
| 03 | Fornecedores escritos errado | `UPDATE` (Campo Vrede, NutriCamp, Bio Planti) | 3 corrigidos |
| 04 | Valores unitários baixo, alto, negativo e zerado | `UPDATE` por produto + condição do erro | 4 corrigidos |
| 05 | Quantidades negativa e zerada | `UPDATE` (Milho Tradicional → 170; Ração Ovina → 66) | 2 corrigidos |
| 06 | Estados por extenso | `PARANA` → `PR`; `SÃO PAULO` → `SP` | 2 corrigidos |
| 07 | Categorias sem acentuação | `Graos` → `Grãos`; `Racao` → `Rações` | 2 corrigidos |
| 08 | Datas posteriores a 31/12/2025 (2028, 2035, 2040, 2099) | `DELETE WHERE data_venda > '2025-12-31'` | 4 removidos |
| 09 | Registros de teste (XXXXX, TESTE PRODUTO etc.) | `DELETE` por produto/categoria/fornecedor | 0 removidos (já saíram na questão 08) |
| 10 | Bloqueio de defensivos com valor > R$ 800,00 | `UPDATE estoque = false` | 6 registros localizados; 5 mudaram de disponível para indisponível (1 já estava `false`) |

**Como conferimos:** (1) todo `UPDATE`/`DELETE` foi precedido de um `SELECT` com o mesmo filtro; (2) a consulta de validação final (`PARTE 1 | VALIDAÇÃO FINAL`) conta valores, quantidades, estados, datas, categorias e fornecedores fora do padrão — todos retornam **0**; (3) o total de registros foi comparado antes e depois da limpeza (75 → 68).

**Decisões e limitações:** os registros com nomes incorretos (ids 54 a 58) foram **preservados** e apenas corrigidos, conforme a atividade; por isso, depois da padronização, alguns produtos aparecem mais de uma vez com valores diferentes (ex.: `Milho Safrinha` nos ids 1 e 54). Eles são registros distintos da base, não duplicados exatos.

### 4.2 Parte 2 — Relatório gerencial

Todas as consultas foram executadas sobre a base tratada. *Registros* = linhas; *unidades* = soma de `quantidade`.

**Q01 — Produtos disponíveis:** **48 registros** com `estoque = true` (de 68).

**Q02 — Registros por fornecedor:**

| fornecedor | quantidade_registros |
|---|---|
| Campo Verde | 16 |
| NutriCampo | 14 |
| AgroSul | 11 |
| Solo Forte | 10 |
| BioPlant | 9 |
| AgroMax | 8 |

*Campo Verde lidera com 16 registros; AgroMax tem o menor número (8).*

**Q03 — 10 registros de maior valor unitário:**

| produto | categoria | valor_unitario | estado |
|---|---|---|---|
| Herbicida Platinum | Defensivos | 980,00 | SP |
| Herbicida Platinum | Defensivos | 980,00 | SP |
| Fungicida Premium | Defensivos | 950,00 | MT |
| Fungicida Premium | Defensivos | 950,00 | MT |
| Inseticida Ultra | Defensivos | 890,00 | SP |
| Fungicida Rural | Defensivos | 845,00 | MT |
| Fungicida Max | Defensivos | 799,90 | PR |
| Inseticida Verde | Defensivos | 720,00 | MS |
| Herbicida AgroPlus | Defensivos | 620,00 | GO |
| Inseticida Power | Defensivos | 599,00 | MT |

*Os 10 maiores valores são todos de Defensivos.*

**Q04 — Valor unitário médio por categoria:**

| categoria | valor_unitario_medio |
|---|---|
| Defensivos | R$ 739,91 |
| Fertilizantes | R$ 296,74 |
| Grãos | R$ 136,02 |
| Sementes | R$ 117,44 |
| Rações | R$ 113,68 |
| Minerais | R$ 58,17 |

**Q05 — Registros por estado:**

| estado | quantidade_registros |
|---|---|
| MT | 14 |
| PR | 12 |
| GO | 11 |
| MS | 8 |
| SC | 7 |
| SP | 7 |
| RS | 6 |
| MG | 3 |

*MT (14 registros) e PR (12) concentram a maior parte dos registros; MG tem o menor (3).*

**Q06 — Sementes e Grãos disponíveis:** 18 registros (lista completa na consulta `PARTE 2 | QUESTÃO 06`).

**Q07 — Registros com mais de 200 unidades:** 11 registros, do maior para o menor:

| produto | quantidade | estado |
|---|---|---|
| Calcário Fino | 340 | PR |
| Calcário Rural | 330 | PR |
| Calcário Premium | 310 | PR |
| Calcário Agrícola | 300 | PR |
| Calcário Premium | 300 | PR |
| Soja Exportação | 260 | MT |
| Milho Exportação | 250 | MS |
| Soja Exportação | 250 | MT |
| Milho Exportação | 250 | MS |
| Soja Safra 2025 | 230 | MS |
| Milho Híbrido | 210 | MS |

**Q08 — Valor potencial do estoque disponível:** **R$ 769.784,00** (`SUM(quantidade × valor_unitario)` com `estoque = true`). É valor potencial, não faturamento.

**Q09 — Categorias com produtos indisponíveis:**

| categoria | registros_indisponiveis |
|---|---|
| Defensivos | 7 |
| Sementes | 4 |
| Fertilizantes | 3 |
| Grãos | 3 |
| Rações | 2 |
| Minerais | 1 |

**Q10 — Registros entre 01/03/2025 e 31/05/2025:** 51 registros, do mais antigo (`2025-03-01`) ao mais recente (`2025-05-17`).

## 5. Catálogo e resultados dos 10 KPIs

A mesma identificação (KPI 01 a KPI 10) é usada nos comentários do SQL (`-- KPI 01 — …`), neste README e nos slides. Todos os KPIs usam a tabela `tb_vendas_agro` após o tratamento (68 registros). Percentuais e valores em R$ têm duas casas decimais e as divisões usam `NULLIF(denominador, 0)`: se o denominador fosse zero, o resultado seria `NULL` em vez de erro.

> **Valor potencial do estoque** = `quantidade × valor_unitario`. Não é faturamento nem lucro: a base não informa custos nem a quantidade efetivamente vendida.

### KPI 01 — Taxa de disponibilidade de produtos

| Item | Descrição |
|---|---|
| Tema | Disponibilidade |
| Objetivo | Medir que parcela do catálogo está liberada para comercialização. |
| Tabela e colunas | `tb_vendas_agro` — `estoque` |
| Regra de cálculo | Registros com estoque = true ÷ total de registros × 100. |
| Numerador | Registros disponíveis (estoque = true) |
| Denominador | Todos os registros |
| Divisão por zero | `NULLIF(denominador, 0)` → retorna `NULL` |
| Filtros / base | Todos os registros (compara disponíveis × total) |
| Unidade de medida | % de registros |
| Tipo | percentual |

**Resultado na base tratada:**

| registros_disponiveis | total_registros | taxa_disponibilidade_pct |
|---|---|---|
| 48 | 68 | 70,59% |

**Interpretação gerencial:** 70,59% dos registros estão disponíveis; 20 dos 68 estão indisponíveis. Quase um terço do catálogo não pode ser vendido hoje.

**Possível decisão:** Investigar as causas da indisponibilidade (reposição × bloqueio comercial) e definir um plano de reposição. Sugestão do grupo (não é meta da empresa): acompanhar a taxa mês a mês, com referência inicial de 80%.

### KPI 02 — Taxa de indisponibilidade por categoria

| Item | Descrição |
|---|---|
| Tema | Disponibilidade · Categorias |
| Objetivo | Comparar categorias e identificar onde a falta de produtos é mais intensa. |
| Tabela e colunas | `tb_vendas_agro` — `categoria, estoque` |
| Regra de cálculo | Registros com estoque = false da categoria ÷ total de registros da categoria × 100. |
| Numerador | Registros indisponíveis da categoria |
| Denominador | Registros da categoria |
| Divisão por zero | `NULLIF(denominador, 0)` → retorna `NULL` |
| Filtros / base | Todos os registros (por categoria) |
| Unidade de medida | % de registros |
| Tipo | percentual · comparação |

**Resultado na base tratada:**

| categoria | registros_indisponiveis | total_registros | taxa_indisponibilidade_pct |
|---|---|---|---|
| Defensivos | 7 | 14 | 50,00% |
| Sementes | 4 | 9 | 44,44% |
| Fertilizantes | 3 | 9 | 33,33% |
| Grãos | 3 | 16 | 18,75% |
| Rações | 2 | 13 | 15,38% |
| Minerais | 1 | 7 | 14,29% |

**Interpretação gerencial:** Defensivos lidera com 50,00% (7 de 14), seguida de Sementes (44,44%); Minerais tem a menor taxa (14,29%). Em Defensivos, 5 dos 7 indisponíveis vêm do bloqueio comercial de itens acima de R$ 800,00 (Parte 1, questão 10) — é decisão da diretoria, não falta física.

**Possível decisão:** Priorizar a reavaliação do bloqueio em Defensivos e a reposição de Sementes, categorias com taxa acima de 40% (critério adotado pelo grupo para destacar "alta").

### KPI 03 — Unidades disponíveis e participação no volume total

| Item | Descrição |
|---|---|
| Tema | Estoque e logística |
| Objetivo | Dimensionar o volume físico liberado para venda, em unidades (e não em registros). |
| Tabela e colunas | `tb_vendas_agro` — `quantidade, estoque` |
| Regra de cálculo | SUM(quantidade) com estoque = true ÷ SUM(quantidade) de todos os registros × 100. |
| Numerador | Unidades dos registros disponíveis |
| Denominador | Unidades de todos os registros |
| Divisão por zero | `NULLIF(denominador, 0)` → retorna `NULL` |
| Filtros / base | Todos os registros (compara disponíveis × total) |
| Unidade de medida | unidades e % |
| Tipo | percentual |

**Resultado na base tratada:**

| unidades_disponiveis | unidades_totais | participacao_unidades_disponiveis_pct |
|---|---|---|
| 5.681 | 7.387 | 76,91% |

**Interpretação gerencial:** 5.681 unidades (76,91%) estão em registros disponíveis e 1.706 unidades estão em registros indisponíveis. Em unidades a disponibilidade (76,91%) é maior que em registros (70,59%): os registros indisponíveis têm, em média, menos unidades.

**Possível decisão:** Direcionar a logística para o volume realmente disponível e avaliar o destino das unidades paradas.

### KPI 04 — Concentração de unidades armazenadas por estado

| Item | Descrição |
|---|---|
| Tema | Estoque e logística · Estados |
| Objetivo | Mostrar onde está o volume físico e o risco logístico de concentração regional. |
| Tabela e colunas | `tb_vendas_agro` — `estado, quantidade` |
| Regra de cálculo | SUM(quantidade) do estado ÷ SUM(quantidade) total (subquery) × 100. |
| Numerador | Unidades do estado |
| Denominador | Unidades de todos os registros |
| Divisão por zero | `NULLIF(denominador, 0)` → retorna `NULL` |
| Filtros / base | Todos os registros (por estado) |
| Unidade de medida | unidades e % |
| Tipo | percentual · comparação · subquery |

**Resultado na base tratada:**

| estado | unidades_estado | participacao_unidades_pct |
|---|---|---|
| PR | 2.107 | 28,52% |
| MT | 1.561 | 21,13% |
| MS | 1.227 | 16,61% |
| GO | 899 | 12,17% |
| SC | 614 | 8,31% |
| RS | 415 | 5,62% |
| MG | 320 | 4,33% |
| SP | 244 | 3,30% |

**Interpretação gerencial:** PR lidera com 2.107 unidades (28,52%). PR, MT e MS somam 4.895 de 7.387 unidades (cerca de dois terços); SP tem a menor parcela (3,30%).

**Possível decisão:** Avaliar redistribuição de estoque e pontos de apoio logístico nas regiões com pouco volume, reduzindo a dependência do eixo PR-MT-MS.

### KPI 05 — Valor potencial do estoque disponível

| Item | Descrição |
|---|---|
| Tema | Valor financeiro do estoque |
| Objetivo | Estimar o valor financeiro potencial dos produtos liberados para comercialização. |
| Tabela e colunas | `tb_vendas_agro` — `quantidade, valor_unitario, estoque` |
| Regra de cálculo | SUM(quantidade × valor_unitario) com estoque = true. |
| Filtros / base | Apenas registros disponíveis (estoque = true) |
| Unidade de medida | R$ |
| Tipo | financeiro |

**Resultado na base tratada:**

| valor_potencial_disponivel_rs | registros_considerados |
|---|---|
| R$ 769.784,00 | 48 |

**Interpretação gerencial:** Os 48 registros disponíveis representam um valor potencial de R$ 769.784,00. É valor potencial do estoque — não é faturamento nem lucro, pois a base não traz custos nem vendas efetivas.

**Possível decisão:** Usar como referência de capacidade comercial imediata para planejamento de metas de venda e de capital de giro.

### KPI 06 — Valor potencial retido em produtos indisponíveis

| Item | Descrição |
|---|---|
| Tema | Valor financeiro do estoque · Disponibilidade |
| Objetivo | Medir quanto do valor potencial está em registros com estoque = false (em falta ou bloqueados). |
| Tabela e colunas | `tb_vendas_agro` — `quantidade, valor_unitario, estoque` |
| Regra de cálculo | SUM(quantidade × valor_unitario) com estoque = false ÷ SUM(quantidade × valor_unitario) de todos × 100. |
| Numerador | Valor potencial dos registros indisponíveis (R$) |
| Denominador | Valor potencial de todos os registros (R$) |
| Divisão por zero | `NULLIF(denominador, 0)` → retorna `NULL` |
| Filtros / base | Todos os registros (compara indisponíveis × total) |
| Unidade de medida | R$ e % |
| Tipo | financeiro · percentual |

**Resultado na base tratada:**

| valor_potencial_indisponivel_rs | valor_potencial_total_rs | participacao_indisponivel_pct |
|---|---|---|
| R$ 326.690,50 | R$ 1.096.474,50 | 29,79% |

**Interpretação gerencial:** R$ 326.690,50 (29,79% do valor potencial total de R$ 1.096.474,50) estão em registros indisponíveis. O peso financeiro da indisponibilidade é próximo do peso em registros (20 de 68 registros).

**Possível decisão:** Reavaliar rapidamente o bloqueio de defensivos de alto valor: cada item liberado devolve valor potencial ao catálogo.

### KPI 07 — Valor potencial do estoque por categoria

| Item | Descrição |
|---|---|
| Tema | Valor financeiro do estoque · Categorias |
| Objetivo | Comparar categorias pelo valor potencial e apontar onde o valor está concentrado. |
| Tabela e colunas | `tb_vendas_agro` — `categoria, quantidade, valor_unitario` |
| Regra de cálculo | SUM(quantidade × valor_unitario) da categoria ÷ valor potencial total (subquery) × 100. |
| Numerador | Valor potencial da categoria (R$) |
| Denominador | Valor potencial de todos os registros (R$) |
| Divisão por zero | `NULLIF(denominador, 0)` → retorna `NULL` |
| Filtros / base | Todos os registros (por categoria) |
| Unidade de medida | R$ e % |
| Tipo | financeiro · percentual · comparação · subquery |

**Resultado na base tratada:**

| categoria | valor_potencial_rs | participacao_valor_pct |
|---|---|---|
| Grãos | R$ 433.377,00 | 39,52% |
| Defensivos | R$ 210.105,00 | 19,16% |
| Fertilizantes | R$ 175.034,40 | 15,96% |
| Rações | R$ 110.239,20 | 10,05% |
| Minerais | R$ 94.105,00 | 8,58% |
| Sementes | R$ 73.613,90 | 6,71% |

**Interpretação gerencial:** Grãos concentra 39,52% do valor potencial (R$ 433.377,00), seguida de Defensivos (19,16%). Sementes tem a menor participação (6,71%).

**Possível decisão:** Concentrar o acompanhamento comercial em Grãos, e estudar o potencial de crescimento de Sementes.

### KPI 08 — Participação de cada fornecedor no catálogo

| Item | Descrição |
|---|---|
| Tema | Fornecedores |
| Objetivo | Medir a dependência do catálogo em relação a cada fornecedor. |
| Tabela e colunas | `tb_vendas_agro` — `fornecedor` |
| Regra de cálculo | Registros do fornecedor ÷ total de registros (subquery) × 100. |
| Numerador | Registros do fornecedor |
| Denominador | Todos os registros |
| Divisão por zero | `NULLIF(denominador, 0)` → retorna `NULL` |
| Filtros / base | Todos os registros (por fornecedor) |
| Unidade de medida | % de registros |
| Tipo | percentual · comparação · subquery |

**Resultado na base tratada:**

| fornecedor | registros_fornecedor | participacao_registros_pct |
|---|---|---|
| Campo Verde | 16 | 23,53% |
| NutriCampo | 14 | 20,59% |
| AgroSul | 11 | 16,18% |
| Solo Forte | 10 | 14,71% |
| BioPlant | 9 | 13,24% |
| AgroMax | 8 | 11,76% |

**Interpretação gerencial:** Campo Verde é o maior fornecedor em registros (16; 23,53%) e AgroMax o menor (8; 11,76%). Nenhum fornecedor passa de 25% dos registros (critério do grupo para apontar dependência em número de itens).

**Possível decisão:** Manter a diversificação de fornecedores e monitorar a participação dos maiores nas negociações.

### KPI 09 — Concentração do valor potencial nos 3 maiores fornecedores

| Item | Descrição |
|---|---|
| Tema | Fornecedores · Valor financeiro |
| Objetivo | Avaliar o risco de dependência financeira de poucos fornecedores. |
| Tabela e colunas | `tb_vendas_agro` — `fornecedor, quantidade, valor_unitario` |
| Regra de cálculo | Valor potencial dos 3 fornecedores com maior valor ÷ valor potencial total × 100. |
| Numerador | Soma do valor potencial dos 3 maiores fornecedores (R$) |
| Denominador | Valor potencial de todos os registros (R$) |
| Divisão por zero | `NULLIF(denominador, 0)` → retorna `NULL` |
| Filtros / base | Todos os registros |
| Unidade de medida | R$ e % |
| Tipo | financeiro · percentual · subquery |

**Resultado na base tratada:**

| valor_potencial_top3_rs | valor_potencial_total_rs | concentracao_top3_pct |
|---|---|---|
| R$ 754.218,20 | R$ 1.096.474,50 | 68,79% |

Detalhe — valor potencial por fornecedor:

| fornecedor | valor_potencial_rs |
|---|---|
| Campo Verde | R$ 438.754,00 |
| Solo Forte | R$ 181.268,90 |
| AgroMax | R$ 134.195,30 |
| BioPlant | R$ 130.802,20 |
| NutriCampo | R$ 116.642,20 |
| AgroSul | R$ 94.811,90 |

**Interpretação gerencial:** Os 3 maiores fornecedores (Campo Verde, Solo Forte e AgroMax) concentram 68,79% do valor potencial. Só Campo Verde soma R$ 438.754,00, muito acima dos demais — mais do que sua participação em registros sugere.

**Possível decisão:** Reduzir o risco de dependência: negociar contratos de contingência com Campo Verde e ampliar o volume dos fornecedores menores.

### KPI 10 — Registros de grande volume (mais de 200 unidades)

| Item | Descrição |
|---|---|
| Tema | Estoque e logística |
| Objetivo | Medir quanto do volume físico está concentrado em poucos registros de grande porte. |
| Tabela e colunas | `tb_vendas_agro` — `quantidade` |
| Regra de cálculo | Registros com quantidade > 200 ÷ total de registros × 100; unidades desses registros ÷ unidades totais × 100. |
| Numerador | Registros (e unidades) com quantidade > 200 |
| Denominador | Total de registros (e de unidades) |
| Divisão por zero | `NULLIF(denominador, 0)` → retorna `NULL` |
| Filtros / base | Todos os registros |
| Unidade de medida | % de registros e % de unidades |
| Tipo | percentual |

**Resultado na base tratada:**

| registros_grande_volume | total_registros | pct_registros_grande_volume | unidades_grande_volume | unidades_totais | pct_unidades_grande_volume |
|---|---|---|---|---|---|
| 11 | 68 | 16,18 | 3.030 | 7.387 | 41,02 |

**Interpretação gerencial:** 11 de 68 registros (16,18%) guardam 3.030 de 7.387 unidades (41,02%). O corte de 200 unidades é critério sugerido pelo grupo (mesmo da Parte 2, questão 07), não uma meta da empresa.

**Possível decisão:** Priorizar armazenagem, inventário e transporte dos registros de grande volume, onde um problema afeta muitas unidades.

## 6. Conclusão gerencial

Entre os 10 indicadores, os três mais relevantes para a diretoria são:

1. **KPI 02 — Taxa de indisponibilidade por categoria.** Mostra onde está o problema de disponibilidade: Defensivos com 50,00% e Sementes com 44,44% de registros indisponíveis. Apoia a decisão de repor itens e de rever o bloqueio de defensivos.
2. **KPI 06 — Valor potencial retido em produtos indisponíveis.** Traduz a indisponibilidade em dinheiro: R$ 326.690,50 (29,79%) do valor potencial de R$ 1.096.474,50 estão parados. Apoia a decisão de liberar ou manter o bloqueio comercial.
3. **KPI 09 — Concentração do valor potencial nos 3 maiores fornecedores.** Revela dependência financeira: 3 fornecedores concentram 68,79% do valor potencial, com Campo Verde muito à frente. Apoia decisões de negociação e de diversificação de fornecedores.

**Em conjunto:** a disponibilidade concentra o problema em Defensivos e Sementes; o impacto financeiro dessa indisponibilidade é de R$ 326.690,50; e o valor potencial do estoque depende fortemente de poucos fornecedores. A recomendação é rever o bloqueio de defensivos, definir um plano de reposição por categoria e diversificar a base de fornecedores. Metas e critérios citados (80% de disponibilidade, 40% de indisponibilidade, 25% de participação, 200 unidades) são **sugestões do grupo**, não metas fornecidas pela empresa.
