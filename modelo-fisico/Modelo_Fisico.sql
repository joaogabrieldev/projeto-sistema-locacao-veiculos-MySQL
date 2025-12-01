
-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- 01_ddl_create.sql -> Criado a partir do Modelo Logico

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
DROP SCHEMA `db_sistemaLocacao`;
CREATE SCHEMA IF NOT EXISTS `db_sistemaLocacao` DEFAULT CHARACTER SET utf8mb4;
USE `db_sistemaLocacao` ;

-- -----------------------------------------------------
-- Table `mydb`.`CLIENTE`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_sistemaLocacao`.`CLIENTE` (
  `id_cliente` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(100) NOT NULL,
  `cpf` VARCHAR(14) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  `data_cadastro` DATETIME NOT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE INDEX `id_cliente_UNIQUE` (`id_cliente` ASC))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`FILIAL`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_sistemaLocacao`.`FILIAL` (
  `id_filial` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(100) NOT NULL,
  `cidade` VARCHAR(45) NOT NULL,
  `UF` VARCHAR(2) NOT NULL,
  PRIMARY KEY (`id_filial`),
  UNIQUE INDEX `id_filial_UNIQUE` (`id_filial` ASC))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`CATEGORIA`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_sistemaLocacao`.`CATEGORIA` (
  `id_categoria` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NOT NULL,
  `descricao` TEXT NOT NULL,
  `valor_diaria_padrao` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`id_categoria`),
  UNIQUE INDEX `id_categoria_UNIQUE` (`id_categoria` ASC))
ENGINE = InnoDB;

DROP TABLE `db_sistemaLocacao`.`CATEGORIA`;
-- -----------------------------------------------------
-- Table `mydb`.`VEICULO`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_sistemaLocacao`.`VEICULO` (
  `id_veiculo` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `modelo` VARCHAR(50) NOT NULL,
  `marca` VARCHAR(50) NOT NULL,
  `placa` VARCHAR(10) NOT NULL,
  `ano` INT UNSIGNED NOT NULL,
  `status` ENUM('Disponível', 'Alugado', 'Manutenção') NOT NULL,
  `id_filial` INT UNSIGNED NOT NULL,
  `id_categoria` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`id_veiculo`, `id_filial`, `id_categoria`),
  UNIQUE INDEX `id_veiculo_UNIQUE` (`id_veiculo` ASC),
  UNIQUE INDEX `placa_UNIQUE` (`placa` ASC),
  INDEX `fk_VEICULO_FILIAL1_idx` (`id_filial` ASC),
  INDEX `fk_VEICULO_CATEGORIA1_idx` (`id_categoria` ASC),
  CONSTRAINT `fk_VEICULO_FILIAL1`
    FOREIGN KEY (`id_filial`)
    REFERENCES `db_sistemaLocacao`.`FILIAL` (`id_filial`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_VEICULO_CATEGORIA1`
    FOREIGN KEY (`id_categoria`)
    REFERENCES `db_sistemaLocacao`.`CATEGORIA` (`id_categoria`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `mydb`.`RESERVA`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_sistemaLocacao`.`RESERVA` (
  `id_reserva` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_filialRetirada` INT UNSIGNED NOT NULL,
  `id_filialDevolucaoPrev` INT UNSIGNED NOT NULL,
  `data_inicioReservaPrev` DATETIME NOT NULL,
  `data_fimReservaPrev` DATETIME NOT NULL,
  `statusReserva` VARCHAR(45) NOT NULL,
  `id_cliente` INT UNSIGNED NOT NULL,
  `id_veiculo` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`id_reserva`, `id_cliente`, `id_veiculo`, `id_filialRetirada`, `id_filialDevolucaoPrev`),
  UNIQUE INDEX `id_reserva_UNIQUE` (`id_reserva` ASC) ,
  INDEX `fk_RESERVA_CLIENTE1_idx` (`id_cliente` ASC) ,
  INDEX `fk_RESERVA_VEICULO1_idx` (`id_veiculo` ASC) ,
  CONSTRAINT `fk_RESERVA_CLIENTE1`
    FOREIGN KEY (`id_cliente`)
    REFERENCES `db_sistemaLocacao`.`CLIENTE` (`id_cliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_RESERVA_VEICULO1`
    FOREIGN KEY (`id_veiculo`)
    REFERENCES `db_sistemaLocacao`.`VEICULO` (`id_veiculo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`LOCACAO`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_sistemaLocacao`.`LOCACAO` (
  `id_locacao` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_filialDevolucao` INT UNSIGNED NOT NULL,
  `data_retirada` DATETIME NOT NULL,
  `km_retirada` INT NOT NULL,
  `data_devolucao_prevista` DATE NOT NULL,
  `data_devolucao_real` DATE NULL,
  `km_devolucao` INT NOT NULL,
  `renavam` VARCHAR(11) NOT NULL,
  `valor_diaria` DECIMAL(10,2) NOT NULL,
  `taxas` DECIMAL(10,2) NOT NULL,
  `multa` DECIMAL(10,2) NOT NULL,
  `valor_total` DECIMAL(10,2) NULL,
  `id_reserva` INT UNSIGNED NOT NULL,
  `id_cliente` INT UNSIGNED NOT NULL,
  `id_veiculo` INT UNSIGNED NOT NULL,
  `id_filialRetirada` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`id_locacao`, `id_filialDevolucao`),
  UNIQUE INDEX `id_locacoes_UNIQUE` (`id_locacao` ASC) ,
  UNIQUE INDEX `renavam_UNIQUE` (`renavam` ASC) ,
  INDEX `fk_LOCACAO_RESERVA1_idx` (`id_reserva` ASC, `id_cliente` ASC, `id_veiculo` ASC, `id_filialRetirada` ASC) ,
  CONSTRAINT `fk_LOCACAO_RESERVA1`
    FOREIGN KEY (`id_reserva` , `id_cliente` , `id_veiculo` , `id_filialRetirada`)
    REFERENCES `db_sistemaLocacao`.`RESERVA` (`id_reserva` , `id_cliente` , `id_veiculo` , `id_filialRetirada`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`FUNCIONARIO`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_sistemaLocacao`.`FUNCIONARIO` (
  `id_funcionario` INT UNSIGNED NOT NULL,
  `nome` VARCHAR(100) NOT NULL,
  `cpf` VARCHAR(14) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  `id_filial` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id_filial`, `id_funcionario`),
  UNIQUE INDEX `id_funcionario_UNIQUE` (`id_funcionario` ASC) ,
  UNIQUE INDEX `id_filial_UNIQUE` (`id_filial` ASC) ,
  CONSTRAINT `id_filial`
    FOREIGN KEY (`id_filial`)
    REFERENCES `db_sistemaLocacao`.`FILIAL` (`id_filial`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
