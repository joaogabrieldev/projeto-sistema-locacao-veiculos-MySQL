USE `db_sistemaLocacao`;

CREATE OR REPLACE VIEW vw_faturamento_mensal AS
SELECT 
    F.nome AS Filial,
    DATE_FORMAT(L.data_devolucao_real, '%Y-%m') AS Mes_Referencia,
    SUM(L.valor_total) AS Total_Faturado
FROM LOCACAO L
JOIN FILIAL F ON L.id_filialDevolucao = F.id_filial
WHERE L.data_devolucao_real IS NOT NULL
GROUP BY F.nome, DATE_FORMAT(L.data_devolucao_real, '%Y-%m');

CREATE OR REPLACE VIEW vw_utilizacao_frota AS
SELECT 
    C.nome AS Categoria,
    COUNT(V.id_veiculo) AS Total_Veiculos,
    SUM(CASE WHEN V.status_veiculo = 'Alugado' THEN 1 ELSE 0 END) AS Em_Uso,
    SUM(CASE WHEN V.status_veiculo = 'Disponível' THEN 1 ELSE 0 END) AS Disponiveis
FROM VEICULO V
JOIN CATEGORIA C ON V.id_categoria = C.id_categoria
GROUP BY C.nome;