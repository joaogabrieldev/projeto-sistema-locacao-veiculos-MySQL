USE `db_sistemaLocacao`;

UPDATE CLIENTE 
SET email = 'bruno.novo@gmail.com' 
WHERE id_cliente = 2;

UPDATE RESERVA 
SET statusReserva = 'Cancelada' 
WHERE id_reserva = 7;

DELETE FROM VEICULO 
WHERE id_veiculo = 20;

UPDATE VEICULO 
SET status_veiculo = 'Manutenção' 
WHERE id_veiculo = 10;

