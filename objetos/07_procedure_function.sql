USE `db_sistemaLocacao`;

DELIMITER $$
CREATE FUNCTION calcular_multa_atraso(diasAtraso INT, valorDiaria DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE valorMulta DECIMAL(10,2) DEFAULT 0.00;
    
    IF diasAtraso > 0 THEN
        SET valorMulta = diasAtraso * (valorDiaria * 0.5);
    END IF;
    
    RETURN valorMulta;
END$$
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE registrar_devolucao(
    IN p_idLocacao INT, 
    IN p_dtDevolucao DATE, 
    IN p_kmDevolucao INT
)
BEGIN
    DECLARE v_dtPrevista DATE;
    DECLARE v_valorDiaria DECIMAL(10,2);
    DECLARE v_taxas DECIMAL(10,2);
    DECLARE v_diasAtraso INT;
    DECLARE v_multa DECIMAL(10,2);
    DECLARE v_diasTotais INT;
    DECLARE v_valorTotal DECIMAL(10,2);
    DECLARE v_idVeiculo INT;

    SELECT data_devolucao_prevista, valor_diaria, taxas, id_veiculo
    INTO v_dtPrevista, v_valorDiaria, v_taxas, v_idVeiculo
    FROM LOCACAO
    WHERE id_locacao = p_idLocacao;

    SET v_diasAtraso = DATEDIFF(p_dtDevolucao, v_dtPrevista);
    IF v_diasAtraso < 0 THEN SET v_diasAtraso = 0; END IF;

    SET v_multa = calcular_multa_atraso(v_diasAtraso, v_valorDiaria);

    SET v_diasTotais = DATEDIFF(p_dtDevolucao, (SELECT data_retirada FROM LOCACAO WHERE id_locacao = p_idLocacao));
    IF v_diasTotais = 0 THEN SET v_diasTotais = 1; END IF;

    SET v_valorTotal = (v_diasTotais * v_valorDiaria) + v_taxas + v_multa;

    UPDATE LOCACAO
    SET data_devolucao_real = p_dtDevolucao,
        km_devolucao = p_kmDevolucao,
        multa = v_multa,
        valor_total = v_valorTotal
    WHERE id_locacao = p_idLocacao;

    UPDATE VEICULO
    SET status_veiculo = 'Disponível',
        km_ultima_revisao = p_kmDevolucao 
    WHERE id_veiculo = v_idVeiculo;

END$$
DELIMITER ;

UPDATE LOCACAO 
SET data_devolucao_real = NULL, 
    valor_total = NULL, 
    multa = 0 
WHERE id_locacao = 5;

UPDATE VEICULO 
SET status_veiculo = 'Alugado' 
WHERE id_veiculo = 16;

SELECT calcular_multa_atraso(2, 100.00) AS Teste_Multa;

SELECT * FROM vw_utilizacao_frota;

SELECT 
    l.id_locacao, 
    l.data_devolucao_prevista, 
    l.data_devolucao_real, 
    l.valor_total,
    v.modelo,
    v.status_veiculo
FROM LOCACAO l
JOIN VEICULO v ON l.id_veiculo = v.id_veiculo
WHERE l.id_locacao = 5;

CALL registrar_devolucao(5, '2025-11-12', 3100);

SELECT id_locacao, data_devolucao_real, valor_total, multa FROM LOCACAO WHERE id_locacao = 5;

SELECT 
    id_veiculo, 
    modelo, 
    status_veiculo, 
    km_ultima_revisao 
FROM VEICULO 
WHERE id_veiculo = 16;
WHERE id_veiculo = 16;