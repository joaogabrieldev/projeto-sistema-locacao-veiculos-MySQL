USE `db_sistemaLocacao`;

INSERT INTO FILIAL (nome, cidade, UF) VALUES 
('Matriz DF', 'Taguatinga', 'DF'),
('Filial Rio', 'Rio de Janeiro', 'RJ'),
('Filial Sul', 'Curitiba', 'PR');

INSERT INTO CATEGORIA (nome, descricao, valor_diaria_padrao) VALUES 
('Econômico', 'Carros compactos 1.0', 100.00),
('Intermediário', 'Sedans médios 1.4/1.6', 180.00),
('SUV', 'Utilitários Esportivos', 250.00),
('Luxo', 'Carros importados premium', 500.00),
('Utilitário', 'Pickups e furgões', 220.00);

INSERT INTO CLIENTE (nome, cpf, email, data_cadastro) VALUES 
('Ana Silva', '111.111.111-11', 'ana@gmail.com', NOW()),
('Bruno Souza', '222.222.222-22', 'bruno@hotmail.com', NOW()),
('Carlos Lima', '333.333.333-33', 'carlos@empresa.com', NOW()),
('Daniela Dias', '444.444.444-44', 'dani@uol.com.br', NOW()),
('Eduardo Mota', '555.555.555-55', 'edu@gmail.com', NOW()),
('Fernanda Reis', '666.666.666-66', 'fer@outlook.com', NOW()),
('Gabriel Pires', '777.777.777-77', 'gabriel@gmail.com', NOW()),
('Helena Costa', '888.888.888-88', 'helena@yahoo.com', NOW());

INSERT INTO VEICULO (modelo, marca, placa, ano, status_veiculo, id_filial, id_categoria, km_ultima_revisao) VALUES 
('Mobi', 'Fiat', 'ABC-1234', 2023, 'Disponível', 1, 1, 10000),
('Kwid', 'Renault', 'DEF-5678', 2024, 'Disponível', 1, 1, 5000),
('HB20', 'Hyundai', 'GHI-9012', 2023, 'Alugado', 2, 1, 15000),
('Gol', 'VW', 'JKL-3456', 2022, 'Manutenção', 3, 1, 30000),
('Argo', 'Fiat', 'MNO-7890', 2023, 'Disponível', 2, 1, 12000),
('Onix Plus', 'Chevrolet', 'PQR-1111', 2024, 'Disponível', 1, 2, 8000),
('Virtus', 'VW', 'STU-2222', 2023, 'Alugado', 1, 2, 20000),
('Cronos', 'Fiat', 'VWX-3333', 2023, 'Disponível', 2, 2, 18000),
('Corolla', 'Toyota', 'YZA-4444', 2022, 'Disponível', 3, 2, 40000),
('Civic', 'Honda', 'BCD-5555', 2021, 'Manutenção', 3, 2, 50000),
('Creta', 'Hyundai', 'EFG-6666', 2024, 'Alugado', 1, 3, 10000),
('Renegade', 'Jeep', 'HIJ-7777', 2023, 'Disponível', 1, 3, 25000),
('Compass', 'Jeep', 'KLM-8888', 2023, 'Alugado', 2, 3, 22000),
('T-Cross', 'VW', 'NOP-9999', 2024, 'Disponível', 2, 3, 5000),
('Tracker', 'Chevrolet', 'QRS-0000', 2023, 'Disponível', 3, 3, 15000),
('BMW 320i', 'BMW', 'TUV-1212', 2024, 'Alugado', 1, 4, 3000),
('Mercedes C180', 'Mercedes', 'WXY-1313', 2023, 'Disponível', 2, 4, 10000),
('Strada', 'Fiat', 'ZAB-1414', 2023, 'Disponível', 3, 5, 20000),
('Toro', 'Fiat', 'CDE-1515', 2023, 'Alugado', 3, 5, 25000),
('Hilux', 'Toyota', 'FGH-1616', 2022, 'Manutenção', 1, 5, 60000);

SELECT * FROM VEICULO;

INSERT INTO RESERVA (id_filialRetirada, id_filialDevolucaoPrev, data_inicioReservaPrev, data_fimReservaPrev, statusReserva, id_cliente, id_veiculo) VALUES
(1, 1, '2025-10-01 10:00', '2025-10-05 10:00', 'Concluída', 1, 3), 
(1, 1, '2025-10-02 08:00', '2025-10-04 18:00', 'Concluída', 2, 7),
(2, 2, '2025-11-01 12:00', '2025-11-10 12:00', 'Concluída', 3, 11), 
(2, 1, '2025-11-05 09:00', '2025-11-07 09:00', 'Concluída', 4, 13), 
(1, 1, '2025-11-10 08:00', '2025-11-12 08:00', 'Concluída', 5, 16), 
(3, 3, '2025-11-15 14:00', '2025-11-20 14:00', 'Concluída', 6, 19), 
(1, 2, '2025-12-01 10:00', '2025-12-05 10:00', 'Ativa', 1, 1), 
(2, 2, '2025-12-02 11:00', '2025-12-03 11:00', 'Ativa', 2, 5), 
(3, 3, '2025-10-20 08:00', '2025-10-22 18:00', 'Cancelada', 7, 9), 
(1, 1, '2025-10-15 09:00', '2025-10-16 09:00', 'Concluída', 8, 2), 
(2, 2, '2025-11-20 10:00', '2025-11-25 10:00', 'Concluída', 3, 8), 
(3, 1, '2025-11-28 13:00', '2025-11-30 13:00', 'Concluída', 4, 15); 

INSERT INTO LOCACAO 
(id_locacao, id_filialDevolucao, data_retirada, km_retirada, data_devolucao_prevista, data_devolucao_real, km_devolucao, renavam, valor_diaria, taxas, multa, valor_total, id_reserva, id_cliente, id_veiculo, id_filialRetirada) 
VALUES
(1, 1, '2025-10-01 10:05', 15000, '2025-10-05', '2025-10-05', 15500, '12345678901', 100.00, 50.00, 0.00, 450.00, 1, 1, 3, 1),
(2, 1, '2025-10-02 08:15', 20000, '2025-10-04', '2025-10-04', 20300, '12345678902', 180.00, 60.00, 0.00, 600.00, 2, 2, 7, 1),
(3, 2, '2025-11-01 12:30', 10000, '2025-11-10', NULL, 0, '12345678903', 250.00, 100.00, 0.00, NULL, 3, 3, 11, 2),
(4, 1, '2025-11-05 09:10', 22000, '2025-11-07', NULL, 0, '12345678904', 250.00, 80.00, 0.00, NULL, 4, 4, 13, 2),
(5, 1, '2025-11-10 08:00', 3000, '2025-11-12', NULL, 0, '12345678905', 500.00, 200.00, 0.00, NULL, 5, 5, 16, 1),
(6, 3, '2025-11-15 14:00', 25000, '2025-11-20', NULL, 0, '12345678906', 220.00, 90.00, 0.00, NULL, 6, 6, 19, 3),
(7, 1, '2025-10-15 09:00', 5000, '2025-10-16', '2025-10-16', 5100, '12345678907', 100.00, 30.00, 0.00, 130.00, 10, 8, 2, 1),
(8, 2, '2025-11-20 10:00', 18000, '2025-11-25', '2025-11-25', 18600, '12345678908', 180.00, 70.00, 0.00, 970.00, 11, 3, 8, 2),
(9, 1, '2025-11-28 13:00', 15000, '2025-11-30', '2025-12-01', 15400, '12345678909', 250.00, 100.00, 125.00, 975.00, 12, 4, 15, 3),
(10, 1, '2025-10-01 10:00', 10000, '2025-10-05', '2025-10-05', 10200, '12345678910', 100.00, 0, 0, 400.00, 1, 1, 3, 1); 