-- =====================================================================
-- AgroTech Solutions — Auditoria de Dados e Indicadores Gerenciais
-- Disciplina: Banco de Dados (ADS) — Senac São José dos Pinhais
-- Integrante: Arion Slabicki
-- Arquivo único: preparação da base + Parte 1 + Parte 2 + Parte 3
-- SGBD alvo: MySQL 8.x (executar de cima para baixo)
-- =====================================================================

-- =====================================================================
-- PREPARAÇÃO DA BASE
-- =====================================================================

-- Garante execução a partir de um ambiente limpo (o banco é recriado).
DROP DATABASE IF EXISTS agropecuaria_db;
CREATE DATABASE agropecuaria_db CHARACTER SET utf8mb4;
USE agropecuaria_db;

-- Garante que acentos (Grãos, Rações, SÃO PAULO...) sejam lidos corretamente.
SET NAMES utf8mb4;

-- Necessário no Workbench: permite UPDATE/DELETE com filtro fora da chave primária.
SET SQL_SAFE_UPDATES = 0;

-- Criação da tabela
CREATE TABLE tb_vendas_agro (
    id             INT PRIMARY KEY,
    produto        VARCHAR(100),
    categoria      VARCHAR(50),
    fornecedor     VARCHAR(100),
    estado         VARCHAR(50),
    quantidade     INT,
    valor_unitario DECIMAL(10,2),
    data_venda     DATE,
    estoque        BOOLEAN
);

-- Carga dos dados fornecidos (75 registros, incluindo os registros com problemas)
INSERT INTO tb_vendas_agro
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(1, 'Milho Safrinha', 'Grãos', 'AgroSul', 'PR', 120, 89.90, '2025-01-10', true),
(2, 'Soja Premium', 'Grãos', 'Campo Verde', 'MT', 200, 145.50, '2025-01-15', true),
(3, 'Ração Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 80, 110.00, '2025-01-18', true),
(4, 'Fertilizante NPK', 'Fertilizantes', 'AgroMax', 'GO', 50, 320.75, '2025-01-22', false),
(5, 'Herbicida ForteMax', 'Defensivos', 'BioPlant', 'MS', 30, 450.00, '2025-01-25', true),
(6, 'Calcário Agrícola', 'Minerais', 'Solo Forte', 'PR', 300, 45.90, '2025-01-27', true),
(7, 'Semente de Trigo', 'Sementes', 'AgroSul', 'RS', 90, 99.99, '2025-02-01', false),
(8, 'Inseticida Power', 'Defensivos', 'Campo Verde', 'MT', 25, 599.00, '2025-02-03', true),
(9, 'Farelo de Soja', 'Rações', 'NutriCampo', 'SC', 110, 76.50, '2025-02-05', true),
(10, 'Adubo Orgânico', 'Fertilizantes', 'BioPlant', 'SP', 60, 180.00, '2025-02-08', true),
(11, 'Milheto', 'Sementes', 'AgroSul', 'GO', 70, 88.80, '2025-02-10', false),
(12, 'Sal Mineral Bovino', 'Minerais', 'NutriCampo', 'MG', 95, 67.40, '2025-02-12', true),
(13, 'Soja Convencional', 'Grãos', 'Campo Verde', 'MT', 180, 139.00, '2025-02-15', true),
(14, 'Ração Suína 20kg', 'Rações', 'NutriCampo', 'SC', 55, 98.00, '2025-02-17', false),
(15, 'Fungicida Max', 'Defensivos', 'AgroMax', 'PR', 22, 799.90, '2025-02-20', true),
(16, 'Semente de Aveia', 'Sementes', 'AgroSul', 'RS', 65, 72.30, '2025-02-22', true),
(17, 'Ureia Agrícola', 'Fertilizantes', 'Solo Forte', 'GO', 140, 210.00, '2025-02-25', true),
(18, 'Milho Híbrido', 'Grãos', 'Campo Verde', 'MS', 210, 155.90, '2025-03-01', false),
(19, 'Ração Equina', 'Rações', 'NutriCampo', 'SP', 40, 132.75, '2025-03-04', true),
(20, 'Herbicida Select', 'Defensivos', 'BioPlant', 'MT', 28, 499.90, '2025-03-06', true),
(21, 'Calcário Premium', 'Minerais', 'Solo Forte', 'PR', 310, 55.50, '2025-03-08', true),
(22, 'Semente de Pastagem', 'Sementes', 'AgroSul', 'GO', 85, 120.00, '2025-03-10', false),
(23, 'Soja Exportação', 'Grãos', 'Campo Verde', 'MT', 260, 160.00, '2025-03-12', true),
(24, 'Fertilizante Potássico', 'Fertilizantes', 'AgroMax', 'MS', 48, 420.00, '2025-03-14', true),
(25, 'Inseticida Ultra', 'Defensivos', 'BioPlant', 'SP', 18, 890.00, '2025-03-16', false),
(26, 'Ração Avícola', 'Rações', 'NutriCampo', 'SC', 130, 89.50, '2025-03-18', true),
(27, 'Milho Orgânico', 'Grãos', 'AgroSul', 'PR', 95, 110.00, '2025-03-20', true),
(28, 'Adubo Nitrogenado', 'Fertilizantes', 'Solo Forte', 'GO', 75, 275.00, '2025-03-22', true),
(29, 'Semente de Arroz', 'Sementes', 'Campo Verde', 'RS', 60, 140.00, '2025-03-24', false),
(30, 'Fungicida Premium', 'Defensivos', 'AgroMax', 'MT', 15, 950.00, '2025-03-26', true),
(31, 'Farelo Bovino', 'Rações', 'NutriCampo', 'MG', 120, 82.30, '2025-03-28', true),
(32, 'Soja Safra 2025', 'Grãos', 'Campo Verde', 'MS', 230, 150.00, '2025-03-30', false),
(33, 'Calcário Fino', 'Minerais', 'Solo Forte', 'PR', 340, 42.00, '2025-04-01', true),
(34, 'Herbicida AgroPlus', 'Defensivos', 'BioPlant', 'GO', 26, 620.00, '2025-04-03', true),
(35, 'Ração Premium Bovina', 'Rações', 'NutriCampo', 'SC', 88, 145.00, '2025-04-05', false),
(36, 'Semente de Feijão', 'Sementes', 'AgroSul', 'PR', 77, 115.90, '2025-04-07', true),
(37, 'Milho Tradicional', 'Grãos', 'Campo Verde', 'MT', 170, 100.00, '2025-04-10', true),
(38, 'Fertilizante Especial', 'Fertilizantes', 'AgroMax', 'SP', 54, 380.00, '2025-04-12', true),
(39, 'Inseticida Verde', 'Defensivos', 'BioPlant', 'MS', 19, 720.00, '2025-04-15', false),
(40, 'Sal Mineral Premium', 'Minerais', 'Solo Forte', 'MG', 105, 92.00, '2025-04-18', true),
(41, 'Ração Ovina', 'Rações', 'NutriCampo', 'RS', 66, 118.00, '2025-04-20', true),
(42, 'Soja Natural', 'Grãos', 'Campo Verde', 'GO', 190, 148.00, '2025-04-22', false),
(43, 'Semente Especial', 'Sementes', 'AgroSul', 'PR', 59, 132.50, '2025-04-24', true),
(44, 'Fungicida Rural', 'Defensivos', 'AgroMax', 'MT', 24, 845.00, '2025-04-26', true),
(45, 'Adubo Premium', 'Fertilizantes', 'Solo Forte', 'SC', 81, 299.90, '2025-04-28', false),
(46, 'Milho Exportação', 'Grãos', 'Campo Verde', 'MS', 250, 170.00, '2025-05-01', true),
(47, 'Ração Campo Forte', 'Rações', 'NutriCampo', 'GO', 74, 136.40, '2025-05-03', true),
(48, 'Calcário Rural', 'Minerais', 'Solo Forte', 'PR', 330, 48.90, '2025-05-05', false),
(49, 'Herbicida Platinum', 'Defensivos', 'BioPlant', 'SP', 17, 980.00, '2025-05-07', true),
(50, 'Semente Premium', 'Sementes', 'AgroSul', 'RS', 68, 155.00, '2025-05-10', true),

-- REGISTROS COM PROBLEMAS PARA LIMPEZA E TRATAMENTO DE DADOS

-- PRODUTOS DUPLICADOS
(51, 'Milho Safrinha', 'Grãos', 'AgroSul', 'PR', 120, 89.90, '2025-05-12', true),
(52, 'Soja Premium', 'Grãos', 'Campo Verde', 'MT', 200, 145.50, '2025-05-12', true),
(53, 'Ração Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 80, 110.00, '2025-05-12', true),

-- NOMES INCORRETOS DE PRODUTOS
(54, 'Milhho Safrinha', 'Grãos', 'AgroSul', 'PR', 95, 88.00, '2025-05-13', true),
(55, 'Sojjja Premium', 'Grãos', 'Campo Verde', 'MT', 180, 140.00, '2025-05-13', true),
(56, 'Racão Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 70, 105.00, '2025-05-13', true),
(57, 'Fertilizanti NPK', 'Fertilizantes', 'AgroMax', 'GO', 45, 310.00, '2025-05-13', false),
(58, 'Insetcida Power', 'Defensivos', 'Campo Verde', 'MT', 20, 580.00, '2025-05-13', true),

-- FORNECEDORES ESCRITOS ERRADOS
(59, 'Milho Híbrido', 'Grãos', 'Campo Vrede', 'MS', 190, 150.00, '2025-05-14', true),
(60, 'Ração Equina', 'Rações', 'NutriCamp', 'SP', 38, 130.00, '2025-05-14', true),
(61, 'Herbicida Select', 'Defensivos', 'Bio Planti', 'MT', 27, 495.00, '2025-05-14', true),

-- PREÇOS INCORRETOS / SUSPEITOS
(62, 'Soja Exportação', 'Grãos', 'Campo Verde', 'MT', 250, 1.99, '2025-05-15', true),
(63, 'Fungicida Premium', 'Defensivos', 'AgroMax', 'MT', 12, 99999.99, '2025-05-15', true),
(64, 'Calcário Premium', 'Minerais', 'Solo Forte', 'PR', 300, -45.00, '2025-05-15', true),
(65, 'Adubo Nitrogenado', 'Fertilizantes', 'Solo Forte', 'GO', 70, 0.00, '2025-05-15', true),

-- QUANTIDADES INCORRETAS
(66, 'Milho Tradicional', 'Grãos', 'Campo Verde', 'MT', -10, 100.00, '2025-05-16', true),
(67, 'Ração Ovina', 'Rações', 'NutriCampo', 'RS', 0, 118.00, '2025-05-16', true),

-- ESTADOS INCORRETOS
(68, 'Semente Especial', 'Sementes', 'AgroSul', 'PARANA', 59, 132.50, '2025-05-16', true),
(69, 'Herbicida Platinum', 'Defensivos', 'BioPlant', 'SÃO PAULO', 17, 980.00, '2025-05-16', true),

-- CATEGORIAS INCORRETAS
(70, 'Milho Exportação', 'Graos', 'Campo Verde', 'MS', 250, 170.00, '2025-05-17', true),
(71, 'Ração Campo Forte', 'Racao', 'NutriCampo', 'GO', 74, 136.40, '2025-05-17', true),

-- DATAS INCONSISTENTES
(72, 'Calcário Rural', 'Minerais', 'Solo Forte', 'PR', 330, 48.90, '2035-01-01', false),
(73, 'Semente Premium', 'Sementes', 'AgroSul', 'RS', 68, 155.00, '2028-12-30', true),

-- REGISTROS COMPLETAMENTE INCONSISTENTES
(74, 'XXXXX', 'ERRO', 'DESCONHECIDO', 'XX', -999, -500.00, '2040-01-01', false),
(75, 'TESTE PRODUTO', 'TESTE', 'TESTE', 'TT', 99999, 999999.99, '2099-01-01', true);

-- Conferência da carga: devem existir 75 registros
SELECT COUNT(*) AS total_registros_carga FROM tb_vendas_agro;

-- =====================================================================
-- PARTE 1 — LIMPEZA E TRATAMENTO DE DADOS
-- Observação técnica: o MySQL compara texto sem diferenciar acentos
-- (ex.: 'Racão' = 'Ração'). Por isso os filtros de texto usam
-- COLLATE utf8mb4_bin, que compara exatamente a grafia digitada e evita
-- afetar registros corretos por engano.
-- =====================================================================

-- PARTE 1 | QUESTÃO 01 — Remoção de registros duplicados
-- Regra: nos 3 produtos estratégicos, manter o menor id (original) e remover os demais.
-- Conferência (SELECT com o mesmo filtro do DELETE):
SELECT id, produto, fornecedor, estado, quantidade, valor_unitario, data_venda
FROM tb_vendas_agro
WHERE produto COLLATE utf8mb4_bin IN ('Milho Safrinha', 'Soja Premium', 'Ração Bovina 25kg')
  AND id NOT IN (
        SELECT id_original FROM (
            SELECT MIN(id) AS id_original
            FROM tb_vendas_agro
            WHERE produto COLLATE utf8mb4_bin IN ('Milho Safrinha', 'Soja Premium', 'Ração Bovina 25kg')
            GROUP BY produto
        ) AS originais
  )
ORDER BY id;
-- Ação:
DELETE FROM tb_vendas_agro
WHERE produto COLLATE utf8mb4_bin IN ('Milho Safrinha', 'Soja Premium', 'Ração Bovina 25kg')
  AND id NOT IN (
        SELECT id_original FROM (
            SELECT MIN(id) AS id_original
            FROM tb_vendas_agro
            WHERE produto COLLATE utf8mb4_bin IN ('Milho Safrinha', 'Soja Premium', 'Ração Bovina 25kg')
            GROUP BY produto
        ) AS originais
  );

-- PARTE 1 | QUESTÃO 02 — Padronização dos nomes dos produtos
-- Conferência:
SELECT id, produto
FROM tb_vendas_agro
WHERE produto COLLATE utf8mb4_bin IN ('Milhho Safrinha', 'Sojjja Premium', 'Racão Bovina 25kg', 'Fertilizanti NPK', 'Insetcida Power')
ORDER BY id;
-- Ação:
UPDATE tb_vendas_agro
SET produto = CASE produto COLLATE utf8mb4_bin
        WHEN 'Milhho Safrinha'    THEN 'Milho Safrinha'
        WHEN 'Sojjja Premium'     THEN 'Soja Premium'
        WHEN 'Racão Bovina 25kg'  THEN 'Ração Bovina 25kg'
        WHEN 'Fertilizanti NPK'   THEN 'Fertilizante NPK'
        WHEN 'Insetcida Power'    THEN 'Inseticida Power'
    END
WHERE produto COLLATE utf8mb4_bin IN ('Milhho Safrinha', 'Sojjja Premium', 'Racão Bovina 25kg', 'Fertilizanti NPK', 'Insetcida Power');

-- PARTE 1 | QUESTÃO 03 — Padronização dos fornecedores
-- Conferência:
SELECT id, produto, fornecedor
FROM tb_vendas_agro
WHERE fornecedor COLLATE utf8mb4_bin IN ('Campo Vrede', 'NutriCamp', 'Bio Planti')
ORDER BY id;
-- Ação:
UPDATE tb_vendas_agro
SET fornecedor = CASE fornecedor COLLATE utf8mb4_bin
        WHEN 'Campo Vrede' THEN 'Campo Verde'
        WHEN 'NutriCamp'   THEN 'NutriCampo'
        WHEN 'Bio Planti'  THEN 'BioPlant'
    END
WHERE fornecedor COLLATE utf8mb4_bin IN ('Campo Vrede', 'NutriCamp', 'Bio Planti');

-- PARTE 1 | QUESTÃO 04 — Correção dos valores unitários
-- Cada filtro combina produto + condição do erro, preservando os registros válidos
-- do mesmo produto (ex.: Soja Exportação a R$ 160,00 não é alterada).
-- Conferência:
SELECT id, produto, valor_unitario
FROM tb_vendas_agro
WHERE (produto COLLATE utf8mb4_bin = 'Soja Exportação'   AND valor_unitario < 10)
   OR (produto COLLATE utf8mb4_bin = 'Fungicida Premium' AND valor_unitario > 10000)
   OR (produto COLLATE utf8mb4_bin = 'Calcário Premium'  AND valor_unitario < 0)
   OR (produto COLLATE utf8mb4_bin = 'Adubo Nitrogenado' AND valor_unitario = 0)
ORDER BY id;
-- Ação:
UPDATE tb_vendas_agro
SET valor_unitario = CASE produto COLLATE utf8mb4_bin
        WHEN 'Soja Exportação'   THEN 160.00
        WHEN 'Fungicida Premium' THEN 950.00
        WHEN 'Calcário Premium'  THEN 55.50
        WHEN 'Adubo Nitrogenado' THEN 275.00
    END
WHERE (produto COLLATE utf8mb4_bin = 'Soja Exportação'   AND valor_unitario < 10)
   OR (produto COLLATE utf8mb4_bin = 'Fungicida Premium' AND valor_unitario > 10000)
   OR (produto COLLATE utf8mb4_bin = 'Calcário Premium'  AND valor_unitario < 0)
   OR (produto COLLATE utf8mb4_bin = 'Adubo Nitrogenado' AND valor_unitario = 0);

-- PARTE 1 | QUESTÃO 05 — Correção das quantidades
-- Conferência:
SELECT id, produto, quantidade
FROM tb_vendas_agro
WHERE (produto COLLATE utf8mb4_bin = 'Milho Tradicional' AND quantidade < 0)
   OR (produto COLLATE utf8mb4_bin = 'Ração Ovina'       AND quantidade = 0)
ORDER BY id;
-- Ação:
UPDATE tb_vendas_agro
SET quantidade = CASE produto COLLATE utf8mb4_bin
        WHEN 'Milho Tradicional' THEN 170
        WHEN 'Ração Ovina'       THEN 66
    END
WHERE (produto COLLATE utf8mb4_bin = 'Milho Tradicional' AND quantidade < 0)
   OR (produto COLLATE utf8mb4_bin = 'Ração Ovina'       AND quantidade = 0);

-- PARTE 1 | QUESTÃO 06 — Padronização dos estados
-- Conferência:
SELECT id, produto, estado
FROM tb_vendas_agro
WHERE estado COLLATE utf8mb4_bin IN ('PARANA', 'SÃO PAULO')
ORDER BY id;
-- Ação:
UPDATE tb_vendas_agro
SET estado = CASE estado COLLATE utf8mb4_bin
        WHEN 'PARANA'    THEN 'PR'
        WHEN 'SÃO PAULO' THEN 'SP'
    END
WHERE estado COLLATE utf8mb4_bin IN ('PARANA', 'SÃO PAULO');

-- PARTE 1 | QUESTÃO 07 — Padronização das categorias
-- Conferência (o COLLATE bin evita listar 'Grãos' e 'Rações', que já estão corretas):
SELECT id, produto, categoria
FROM tb_vendas_agro
WHERE categoria COLLATE utf8mb4_bin IN ('Graos', 'Racao')
ORDER BY id;
-- Ação:
UPDATE tb_vendas_agro
SET categoria = CASE categoria COLLATE utf8mb4_bin
        WHEN 'Graos' THEN 'Grãos'
        WHEN 'Racao' THEN 'Rações'
    END
WHERE categoria COLLATE utf8mb4_bin IN ('Graos', 'Racao');

-- PARTE 1 | QUESTÃO 08 — Exclusão de datas incompatíveis (data_venda > 31/12/2025)
-- Conferência:
SELECT id, produto, categoria, data_venda
FROM tb_vendas_agro
WHERE data_venda > '2025-12-31'
ORDER BY id;
-- Ação:
DELETE FROM tb_vendas_agro
WHERE data_venda > '2025-12-31';

-- PARTE 1 | QUESTÃO 09 — Exclusão de registros de teste
-- Os registros de teste (ids 74 e 75) já saíram na questão 08 (datas 2040 e 2099);
-- por isso a conferência e o DELETE abaixo não encontram nada (0 registros).
-- Conferência:
SELECT id, produto, categoria, fornecedor
FROM tb_vendas_agro
WHERE produto COLLATE utf8mb4_bin IN ('XXXXX', 'TESTE PRODUTO')
   OR categoria COLLATE utf8mb4_bin IN ('ERRO', 'TESTE')
   OR fornecedor COLLATE utf8mb4_bin IN ('DESCONHECIDO', 'TESTE');
-- Ação:
DELETE FROM tb_vendas_agro
WHERE produto COLLATE utf8mb4_bin IN ('XXXXX', 'TESTE PRODUTO')
   OR categoria COLLATE utf8mb4_bin IN ('ERRO', 'TESTE')
   OR fornecedor COLLATE utf8mb4_bin IN ('DESCONHECIDO', 'TESTE');

-- PARTE 1 | QUESTÃO 10 — Bloqueio comercial de defensivos (valor_unitario > 800)
-- Conferência:
SELECT id, produto, categoria, valor_unitario, estoque
FROM tb_vendas_agro
WHERE categoria = 'Defensivos' AND valor_unitario > 800
ORDER BY id;
-- Ação:
UPDATE tb_vendas_agro
SET estoque = false
WHERE categoria = 'Defensivos' AND valor_unitario > 800;

-- PARTE 1 | VALIDAÇÃO FINAL — conferência geral da base tratada
-- Total de registros após a limpeza (75 carregados − 3 duplicados − 4 com data inválida = 68):
SELECT COUNT(*) AS total_registros_tratados FROM tb_vendas_agro;
-- Nenhuma inconsistência conhecida deve restar (todos os contadores abaixo devem ser 0):
SELECT
    SUM(CASE WHEN valor_unitario <= 0 OR valor_unitario > 10000 THEN 1 ELSE 0 END) AS valores_invalidos,
    SUM(CASE WHEN quantidade <= 0 THEN 1 ELSE 0 END)                               AS quantidades_invalidas,
    SUM(CASE WHEN CHAR_LENGTH(estado) <> 2 THEN 1 ELSE 0 END)                      AS estados_fora_do_padrao,
    SUM(CASE WHEN data_venda > '2025-12-31' THEN 1 ELSE 0 END)                     AS datas_invalidas,
    SUM(CASE WHEN categoria COLLATE utf8mb4_bin NOT IN ('Grãos','Rações','Fertilizantes','Defensivos','Minerais','Sementes') THEN 1 ELSE 0 END) AS categorias_fora_do_padrao,
    SUM(CASE WHEN fornecedor COLLATE utf8mb4_bin NOT IN ('AgroSul','Campo Verde','NutriCampo','AgroMax','BioPlant','Solo Forte') THEN 1 ELSE 0 END) AS fornecedores_fora_do_padrao
FROM tb_vendas_agro;

-- =====================================================================
-- PARTE 2 — RELATÓRIO GERENCIAL DA AGROTECH SOLUTIONS
-- Base: tb_vendas_agro após a Parte 1 (68 registros).
-- Atenção: "registros" = linhas da tabela; "unidades" = soma da coluna quantidade.
-- =====================================================================

-- PARTE 2 | QUESTÃO 01 — Produtos disponíveis (registros com estoque = true)
SELECT COUNT(*) AS total_registros_disponiveis
FROM tb_vendas_agro
WHERE estoque = true;

-- PARTE 2 | QUESTÃO 02 — Participação dos fornecedores (quantidade de registros)
SELECT fornecedor, COUNT(*) AS quantidade_registros
FROM tb_vendas_agro
GROUP BY fornecedor
ORDER BY quantidade_registros DESC, fornecedor;

-- PARTE 2 | QUESTÃO 03 — 10 registros de maior valor unitário
SELECT produto, categoria, valor_unitario, estado
FROM tb_vendas_agro
ORDER BY valor_unitario DESC, id
LIMIT 10;

-- PARTE 2 | QUESTÃO 04 — Valor unitário médio por categoria
SELECT categoria, ROUND(AVG(valor_unitario), 2) AS valor_unitario_medio
FROM tb_vendas_agro
GROUP BY categoria
ORDER BY valor_unitario_medio DESC;

-- PARTE 2 | QUESTÃO 05 — Distribuição por estado (quantidade de registros)
SELECT estado, COUNT(*) AS quantidade_registros
FROM tb_vendas_agro
GROUP BY estado
ORDER BY quantidade_registros DESC, estado;

-- PARTE 2 | QUESTÃO 06 — Sementes e Grãos disponíveis em estoque
SELECT produto, categoria, quantidade, valor_unitario, estado
FROM tb_vendas_agro
WHERE categoria IN ('Sementes', 'Grãos')
  AND estoque = true
ORDER BY categoria, produto, id;

-- PARTE 2 | QUESTÃO 07 — Registros com mais de 200 unidades armazenadas
SELECT produto, quantidade, estado
FROM tb_vendas_agro
WHERE quantidade > 200
ORDER BY quantidade DESC, id;

-- PARTE 2 | QUESTÃO 08 — Valor potencial do estoque disponível (quantidade × valor_unitario, estoque = true)
SELECT ROUND(SUM(quantidade * valor_unitario), 2) AS valor_potencial_estoque_disponivel
FROM tb_vendas_agro
WHERE estoque = true;

-- PARTE 2 | QUESTÃO 09 — Categorias com produtos indisponíveis (estoque = false)
SELECT categoria, COUNT(*) AS registros_indisponiveis
FROM tb_vendas_agro
WHERE estoque = false
GROUP BY categoria
HAVING COUNT(*) >= 1
ORDER BY registros_indisponiveis DESC, categoria;

-- PARTE 2 | QUESTÃO 10 — Vendas entre 01/03/2025 e 31/05/2025 (inclusive)
SELECT produto, categoria, data_venda, valor_unitario, estado
FROM tb_vendas_agro
WHERE data_venda BETWEEN '2025-03-01' AND '2025-05-31'
ORDER BY data_venda, id;

-- =====================================================================
-- PARTE 3 — KPIs DA AGROTECH SOLUTIONS (base tratada, 68 registros)
-- Convenções: percentuais e valores em R$ com 2 casas decimais;
-- divisões protegidas com NULLIF(denominador, 0);
-- "valor potencial do estoque" = quantidade × valor_unitario
-- (NÃO é faturamento nem lucro: a base não tem custos nem vendas efetivas).
-- =====================================================================

-- KPI 01 — Taxa de disponibilidade de produtos
-- Objetivo: medir que parcela do catálogo está liberada para comercialização.
-- Regra de cálculo: registros com estoque = true ÷ total de registros × 100.
-- Numerador: registros disponíveis | Denominador: todos os registros.
-- Base: todos os registros. Unidade: % (registros).
SELECT
    SUM(CASE WHEN estoque = true THEN 1 ELSE 0 END) AS registros_disponiveis,
    COUNT(*)                                        AS total_registros,
    ROUND(100.0 * SUM(CASE WHEN estoque = true THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS taxa_disponibilidade_pct
FROM tb_vendas_agro;

-- KPI 02 — Taxa de indisponibilidade por categoria
-- Objetivo: comparar categorias e identificar onde a falta de produtos é mais intensa.
-- Regra de cálculo: registros com estoque = false da categoria ÷ total de registros da categoria × 100.
-- Numerador: registros indisponíveis da categoria | Denominador: registros da categoria.
-- Base: todos os registros. Unidade: % (registros).
SELECT
    categoria,
    SUM(CASE WHEN estoque = false THEN 1 ELSE 0 END) AS registros_indisponiveis,
    COUNT(*)                                         AS total_registros,
    ROUND(100.0 * SUM(CASE WHEN estoque = false THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS taxa_indisponibilidade_pct
FROM tb_vendas_agro
GROUP BY categoria
ORDER BY taxa_indisponibilidade_pct DESC, categoria;

-- KPI 03 — Unidades armazenadas disponíveis e participação no volume total
-- Objetivo: dimensionar o volume físico liberado para venda, em unidades (não em registros).
-- Regra de cálculo: SUM(quantidade) com estoque = true ÷ SUM(quantidade) de todos os registros × 100.
-- Numerador: unidades dos registros disponíveis | Denominador: unidades de todos os registros.
-- Base: compara disponíveis × todos. Unidade: unidades e %.
SELECT
    SUM(CASE WHEN estoque = true THEN quantidade ELSE 0 END) AS unidades_disponiveis,
    SUM(quantidade)                                          AS unidades_totais,
    ROUND(100.0 * SUM(CASE WHEN estoque = true THEN quantidade ELSE 0 END) / NULLIF(SUM(quantidade), 0), 2) AS participacao_unidades_disponiveis_pct
FROM tb_vendas_agro;

-- KPI 04 — Concentração de unidades armazenadas por estado
-- Objetivo: mostrar onde está o volume físico e o risco logístico de concentração regional.
-- Regra de cálculo: SUM(quantidade) do estado ÷ SUM(quantidade) total (subquery) × 100.
-- Numerador: unidades do estado | Denominador: unidades de todos os registros.
-- Base: todos os registros. Unidade: unidades e %. Usa subquery.
SELECT
    estado,
    SUM(quantidade) AS unidades_estado,
    ROUND(100.0 * SUM(quantidade) / NULLIF((SELECT SUM(quantidade) FROM tb_vendas_agro), 0), 2) AS participacao_unidades_pct
FROM tb_vendas_agro
GROUP BY estado
ORDER BY unidades_estado DESC, estado;

-- KPI 05 — Valor potencial do estoque disponível (R$)
-- Objetivo: estimar o valor financeiro potencial dos produtos liberados para comercialização.
-- Regra de cálculo: SUM(quantidade × valor_unitario) com estoque = true.
-- Base: apenas registros disponíveis. Unidade: R$. Não representa faturamento nem lucro.
SELECT
    ROUND(SUM(quantidade * valor_unitario), 2) AS valor_potencial_disponivel_rs,
    COUNT(*)                                   AS registros_considerados
FROM tb_vendas_agro
WHERE estoque = true;

-- KPI 06 — Valor potencial retido em produtos indisponíveis e sua participação (R$ e %)
-- Objetivo: medir quanto do valor potencial está em registros com estoque = false (bloqueados ou em falta).
-- Regra de cálculo: SUM(quantidade × valor_unitario) com estoque = false ÷ SUM(quantidade × valor_unitario) de todos × 100.
-- Numerador: valor potencial dos indisponíveis | Denominador: valor potencial de todos os registros.
-- Base: compara indisponíveis × todos. Unidade: R$ e %.
SELECT
    ROUND(SUM(CASE WHEN estoque = false THEN quantidade * valor_unitario ELSE 0 END), 2) AS valor_potencial_indisponivel_rs,
    ROUND(SUM(quantidade * valor_unitario), 2)                                           AS valor_potencial_total_rs,
    ROUND(100.0 * SUM(CASE WHEN estoque = false THEN quantidade * valor_unitario ELSE 0 END) / NULLIF(SUM(quantidade * valor_unitario), 0), 2) AS participacao_indisponivel_pct
FROM tb_vendas_agro;

-- KPI 07 — Valor potencial do estoque por categoria e participação (R$ e %)
-- Objetivo: comparar categorias pelo valor potencial e apontar onde está concentrado o valor.
-- Regra de cálculo: SUM(quantidade × valor_unitario) da categoria ÷ valor potencial total (subquery) × 100.
-- Numerador: valor potencial da categoria | Denominador: valor potencial de todos os registros.
-- Base: todos os registros. Unidade: R$ e %. Usa subquery.
SELECT
    categoria,
    ROUND(SUM(quantidade * valor_unitario), 2) AS valor_potencial_rs,
    ROUND(100.0 * SUM(quantidade * valor_unitario) / NULLIF((SELECT SUM(quantidade * valor_unitario) FROM tb_vendas_agro), 0), 2) AS participacao_valor_pct
FROM tb_vendas_agro
GROUP BY categoria
ORDER BY valor_potencial_rs DESC;

-- KPI 08 — Participação de cada fornecedor no catálogo
-- Objetivo: medir a dependência do catálogo em relação a cada fornecedor.
-- Regra de cálculo: registros do fornecedor ÷ total de registros (subquery) × 100.
-- Numerador: registros do fornecedor | Denominador: todos os registros.
-- Base: todos os registros. Unidade: % (registros). Usa subquery.
SELECT
    fornecedor,
    COUNT(*) AS registros_fornecedor,
    ROUND(100.0 * COUNT(*) / NULLIF((SELECT COUNT(*) FROM tb_vendas_agro), 0), 2) AS participacao_registros_pct
FROM tb_vendas_agro
GROUP BY fornecedor
ORDER BY registros_fornecedor DESC, fornecedor;

-- KPI 09 — Concentração do valor potencial nos 3 maiores fornecedores
-- Objetivo: avaliar o risco de dependência financeira de poucos fornecedores.
-- Regra de cálculo: valor potencial dos 3 fornecedores com maior valor potencial ÷ valor potencial total × 100.
-- Numerador: soma do valor potencial dos 3 maiores fornecedores | Denominador: valor potencial de todos os registros.
-- Base: todos os registros. Unidade: R$ e %. Usa subquery.
SELECT
    ROUND(SUM(valor_fornecedor), 2) AS valor_potencial_top3_rs,
    ROUND((SELECT SUM(quantidade * valor_unitario) FROM tb_vendas_agro), 2) AS valor_potencial_total_rs,
    ROUND(100.0 * SUM(valor_fornecedor) / NULLIF((SELECT SUM(quantidade * valor_unitario) FROM tb_vendas_agro), 0), 2) AS concentracao_top3_pct
FROM (
    SELECT fornecedor, SUM(quantidade * valor_unitario) AS valor_fornecedor
    FROM tb_vendas_agro
    GROUP BY fornecedor
    ORDER BY valor_fornecedor DESC
    LIMIT 3
) AS top3;
-- Detalhe do KPI 09 — valor potencial por fornecedor (mostra quais são os 3 maiores):
SELECT fornecedor, ROUND(SUM(quantidade * valor_unitario), 2) AS valor_potencial_rs
FROM tb_vendas_agro
GROUP BY fornecedor
ORDER BY valor_potencial_rs DESC;

-- KPI 10 — Registros de grande volume (mais de 200 unidades)
-- Objetivo: medir quanto do volume físico está concentrado em poucos registros de grande porte.
-- Critério: 200 unidades é uma sugestão do grupo (mesmo corte da Parte 2, questão 07), não uma meta da empresa.
-- Regra de cálculo: (a) registros com quantidade > 200 ÷ total de registros × 100;
--                   (b) unidades desses registros ÷ unidades totais × 100.
-- Numeradores: registros e unidades com quantidade > 200 | Denominadores: total de registros e total de unidades.
-- Base: todos os registros. Unidade: % (registros e unidades).
SELECT
    SUM(CASE WHEN quantidade > 200 THEN 1 ELSE 0 END)          AS registros_grande_volume,
    COUNT(*)                                                   AS total_registros,
    ROUND(100.0 * SUM(CASE WHEN quantidade > 200 THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS pct_registros_grande_volume,
    SUM(CASE WHEN quantidade > 200 THEN quantidade ELSE 0 END) AS unidades_grande_volume,
    SUM(quantidade)                                            AS unidades_totais,
    ROUND(100.0 * SUM(CASE WHEN quantidade > 200 THEN quantidade ELSE 0 END) / NULLIF(SUM(quantidade), 0), 2) AS pct_unidades_grande_volume
FROM tb_vendas_agro;

-- =====================================================================
-- FIM DO SCRIPT
-- =====================================================================
