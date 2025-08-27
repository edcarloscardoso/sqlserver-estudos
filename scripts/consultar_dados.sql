SELECT * FROM [TABELA DE CLIENTES];

SELECT * FROM [TABELA DE PRODUTOS];

SELECT * FROM [TABELA DE VENDEDORES];

SELECT 
	[NOME],
	[ESTADO]
FROM
	[TABELA DE CLIENTES];

SELECT 
	[CODIGO DO PRODUTO],
	[NOME DO PRODUTO],
	[EMBALAGEM],
	[TAMANHO],
	[SABOR],
	[PRECO DE LISTA]
FROM 
	[TABELA DE PRODUTOS];


SELECT 
	[NOME],
	[ESTADO]
FROM
	[TABELA DE CLIENTES]
ORDER BY [NOME];

SELECT
	[NOME],
	[CPF],
	[ESTADO]
FROM 
	[TABELA DE CLIENTES];

SELECT
	[NOME] AS [NOME DO CLIENTE],
	[CPF],
	[ESTADO] AS [UF]
FROM 
	[TABELA DE CLIENTES];


SELECT [MATRICULA] AS IDENTIFICADOR,
	[NOME] AS [NOME DO VENDEDOR]
FROM 
	[TABELA DE VENDEDORES];

SELECT * FROM [TABELA DE PRODUTOS];

SELECT * INTO [TABELA DE PRODUTOS_BACKUP]
FROM [TABELA DE PRODUTOS];


SELECT DISTINCT
	[SABOR]
FROM 
	[TABELA DE PRODUTOS];

-- ALTERANDO OS DADOS DA TABELA DE PRODUTOS A COLUNA ESTAVA COM DADOS EM COLUNAS DIFERENTES, OU SEJA, DADO DA COLUNA SABOR ESTAVA EM TAMANHO E DADOS DE INFORMAÇÕES ESTAVA NA COLUNA SABOR

UPDATE [TABELA DE PRODUTOS]
SELECT
    [CODIGO DO PRODUTO],
    [NOME DO PRODUTO],
    [EMBALAGEM],

    -- Ajusta o TAMANHO
    CASE 
        WHEN [TAMANHO] NOT LIKE '%ml%'
             AND [TAMANHO] NOT LIKE '%Litro%'
             AND [TAMANHO] NOT LIKE '%Litros%'
             AND ([SABOR] LIKE '%ml%' OR [SABOR] LIKE '%Litro%' OR [SABOR] LIKE '%Litros%')
        THEN [SABOR]
        ELSE [TAMANHO]
    END AS TAMANHO_CORRIGIDO,

    -- Ajusta o SABOR
    CASE 
        WHEN [TAMANHO] NOT LIKE '%ml%'
             AND [TAMANHO] NOT LIKE '%Litro%'
             AND [TAMANHO] NOT LIKE '%Litros%'
             AND ([SABOR] LIKE '%ml%' OR [SABOR] LIKE '%Litro%' OR [SABOR] LIKE '%Litros%')
        THEN [TAMANHO]
        ELSE [SABOR]
    END AS SABOR_CORRIGIDO,

    [PRECO DE LISTA]
FROM [TABELA DE PRODUTOS];

UPDATE P
SET 
    P.[TAMANHO] = CASE 
                     WHEN P.[TAMANHO] NOT LIKE '%ml%'
                          AND P.[TAMANHO] NOT LIKE '%Litro%'
                          AND P.[TAMANHO] NOT LIKE '%Litros%'
                          AND (P.[SABOR] LIKE '%ml%' OR P.[SABOR] LIKE '%Litro%' OR P.[SABOR] LIKE '%Litros%')
                     THEN P.[SABOR]
                     ELSE P.[TAMANHO]
                  END,
    P.[SABOR] = CASE 
                     WHEN P.[TAMANHO] NOT LIKE '%ml%'
                          AND P.[TAMANHO] NOT LIKE '%Litro%'
                          AND P.[TAMANHO] NOT LIKE '%Litros%'
                          AND (P.[SABOR] LIKE '%ml%' OR P.[SABOR] LIKE '%Litro%' OR P.[SABOR] LIKE '%Litros%')
                     THEN P.[TAMANHO]
                     ELSE P.[SABOR]
                END
FROM [TABELA DE PRODUTOS] P;
