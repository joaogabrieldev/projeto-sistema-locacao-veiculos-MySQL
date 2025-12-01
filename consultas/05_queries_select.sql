USE `db_sistemaLocacao`;

-- relatório operacional completo
SELECT 
    L.id_locacao,
    C.nome AS Cliente,
    V.modelo AS Veiculo,
    V.placa,
    F.nome AS Filial_Retirada,
    L.data_retirada
FROM LOCACAO L
INNER JOIN CLIENTE C ON L.id_cliente = C.id_cliente
INNER JOIN VEICULO V ON L.id_veiculo = V.id_veiculo
INNER JOIN FILIAL F ON L.id_filialRetirada = F.id_filial;

-- veículos e a data da última locação
SELECT 
    V.modelo,
    V.placa,
    MAX(L.data_retirada) AS ultima_locacao
FROM VEICULO V
LEFT JOIN LOCACAO L ON V.id_veiculo = L.id_veiculo
GROUP BY V.id_veiculo, V.modelo, V.placa;

-- veiculo e filial do mesmo
SELECT 
    V.modelo,
    V.placa,
    F.nome AS Filial_Origem
FROM VEICULO V
RIGHT JOIN FILIAL F ON V.id_filial = F.id_filial;

-- faturamento total de cada filial e da matriz
SELECT 
    F.nome AS Filial,
    SUM(L.valor_total) AS Faturamento_Total
FROM LOCACAO L
INNER JOIN FILIAL F ON L.id_filialRetirada = F.id_filial
WHERE L.valor_total IS NOT NULL
GROUP BY F.nome;

-- maior diária e menor km
SELECT 
    C.nome AS Categoria,
    MAX(C.valor_diaria_padrao) AS Maior_Diaria_Tabela,
    MIN(V.km_ultima_revisao) AS Menor_Km_Revisao
FROM VEICULO V
INNER JOIN CATEGORIA C ON V.id_categoria = C.id_categoria
GROUP BY C.nome; 

-- locações por categoria
SELECT 
    CAT.nome AS Categoria,
    COUNT(L.id_locacao) AS Qtd_Locacoes
FROM LOCACAO L
INNER JOIN VEICULO V ON L.id_veiculo = V.id_veiculo
INNER JOIN CATEGORIA CAT ON V.id_categoria = CAT.id_categoria
GROUP BY CAT.nome;

-- pontualidade de entrega
SELECT 
    L.id_locacao,
    C.nome,
    DATEDIFF(IFNULL(L.data_devolucao_real, NOW()), L.data_devolucao_prevista) AS Dias_Diferenca,
    CASE 
        WHEN L.data_devolucao_real IS NULL AND NOW() > L.data_devolucao_prevista THEN 'Em Atraso (Ativa)'
        WHEN L.data_devolucao_real > L.data_devolucao_prevista THEN 'Devolvido com Atraso'
        WHEN L.data_devolucao_real <= L.data_devolucao_prevista THEN 'No Prazo'
        ELSE 'Em dia (Ativa)'
    END AS Status_Pontualidade
FROM LOCACAO L
JOIN CLIENTE C ON L.id_cliente = C.id_cliente;

-- Top 3 que mais gastaram
SELECT 
    nome, 
    email 
FROM CLIENTE 
WHERE id_cliente IN (
    SELECT id_cliente 
    FROM LOCACAO 
    GROUP BY id_cliente 
    ORDER BY SUM(valor_total) DESC
)
LIMIT 3;