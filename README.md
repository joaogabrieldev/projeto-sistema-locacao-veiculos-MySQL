# Sistema de Locação de Veículos

## Descrição do Domínio

Este projeto implementa um sistema de gerenciamento de locação de veículos, desenvolvido como trabalho final da disciplina de Banco de Dados II. O sistema permite que uma empresa de locação gerencie sua frota de veículos distribuída em múltiplas filiais, controlando desde a reserva inicial até a devolução do veículo, incluindo cálculo de valores, taxas e multas por atraso.

O sistema contempla o cadastro de clientes, veículos categorizados por tipo (Econômico, Intermediário, SUV, Luxo, Utilitário), filiais em diferentes cidades, e o controle completo do ciclo de vida de uma locação. Cada locação pode ser iniciada a partir de uma reserva prévia, permitindo que clientes garantam a disponibilidade de um veículo em uma data futura. O sistema também gerencia o status dos veículos (Disponível, Alugado, Manutenção), quilometragem, e calcula automaticamente valores finais considerando diárias, taxas adicionais e multas por atraso na devolução.

Além das operações básicas de CRUD, o sistema inclui views para relatórios de faturamento mensal e utilização da frota, procedures para registro de devoluções com cálculo automático de multas, e funções auxiliares para cálculos financeiros. O banco de dados foi projetado para suportar operações em múltiplas filiais, permitindo retirada e devolução em locais diferentes, o que é essencial para empresas com presença em várias cidades.

## Como Executar os Scripts

A execução dos scripts deve seguir a ordem abaixo para garantir a criação correta do esquema e a integridade referencial:

1. **modelo-fisico/Modelo_Fisico.sql** - Cria o esquema do banco de dados `db_sistemaLocacao` e todas as tabelas base (CLIENTE, FILIAL, CATEGORIA, VEICULO, RESERVA, LOCACAO, FUNCIONARIO).

2. **evolucao-esquema/02_ddl_alter.sql** - Aplica alterações no esquema, incluindo adição de colunas (como `km_ultima_revisao` em VEICULO), modificação de tipos de dados, criação da tabela LOGS_SISTEMA e renomeação de colunas.

3. **dml/03_dml_insert.sql** - Insere dados iniciais nas tabelas: filiais, categorias de veículos, clientes, veículos, reservas e locações.

4. **dml/04_dml_update_delete.sql** - Executa operações de atualização e exclusão para demonstração das funcionalidades DML.

5. **consultas/05_queries_select.sql** - Executa consultas SELECT complexas para relatórios operacionais, incluindo joins, agregações e subconsultas.

6. **objetos/06_view.sql** - Cria as views do sistema (vw_faturamento_mensal e vw_utilizacao_frota).

7. **objetos/07_procedure_function.sql** - Cria as funções e procedures armazenadas (calcular_multa_atraso e registrar_devolucao).

## Dependências e Configurações

### Versão do MySQL

O sistema foi desenvolvido e testado para MySQL 8.0 ou superior. É recomendado o uso de MySQL 8.0+ devido ao suporte completo a funções e procedures armazenadas, views, e recursos de integridade referencial utilizados no projeto.

### Configurações Necessárias

- **Charset**: O banco de dados utiliza `utf8mb4` como conjunto de caracteres padrão para suportar caracteres especiais e emojis.

- **Engine**: Todas as tabelas utilizam o engine `InnoDB` para suportar transações e integridade referencial.

### Permissões Necessárias

O usuário do banco de dados precisa ter permissões para:
- CREATE DATABASE
- CREATE TABLE
- ALTER TABLE
- INSERT, UPDATE, DELETE, SELECT
- CREATE VIEW
- CREATE ROUTINE (para procedures e functions)
- EXECUTE (para chamar procedures)

## Glossário de Tabelas e Campos Relevantes

### CLIENTE
Armazena informações dos clientes do sistema de locação.

- **id_cliente**: Identificador único do cliente (chave primária, auto-incremento)
- **nome**: Nome completo do cliente (VARCHAR(100))
- **cpf**: CPF do cliente com formatação (VARCHAR(14), único)
- **email**: Endereço de e-mail do cliente (VARCHAR(150))
- **data_cadastro**: Data e hora do cadastro do cliente no sistema (DATETIME)

### FILIAL
Representa as unidades físicas da empresa de locação.

- **id_filial**: Identificador único da filial (chave primária, auto-incremento)
- **nome**: Nome da filial (VARCHAR(100))
- **cidade**: Cidade onde a filial está localizada (VARCHAR(45))
- **UF**: Unidade federativa (estado) da filial (VARCHAR(2))

### CATEGORIA
Define as categorias de veículos disponíveis para locação.

- **id_categoria**: Identificador único da categoria (chave primária, auto-incremento)
- **nome**: Nome da categoria (VARCHAR(45), ex: Econômico, Intermediário, SUV, Luxo, Utilitário)
- **descricao**: Descrição detalhada da categoria (TEXT)
- **valor_diaria_padrao**: Valor padrão da diária para veículos desta categoria (DECIMAL(10,2))

### VEICULO
Armazena informações dos veículos da frota.

- **id_veiculo**: Identificador único do veículo (chave primária, auto-incremento)
- **modelo**: Modelo do veículo (VARCHAR(50))
- **marca**: Marca do veículo (VARCHAR(50))
- **placa**: Placa do veículo (VARCHAR(10), único)
- **ano**: Ano de fabricação do veículo (INT UNSIGNED)
- **status_veiculo**: Status atual do veículo (ENUM: 'Disponível', 'Alugado', 'Manutenção')
- **km_ultima_revisao**: Quilometragem na última revisão (INT UNSIGNED, adicionado via ALTER)
- **id_filial**: Referência à filial onde o veículo está alocado (chave estrangeira para FILIAL)
- **id_categoria**: Referência à categoria do veículo (chave estrangeira para CATEGORIA)

### RESERVA
Representa uma reserva prévia de um veículo por um cliente.

- **id_reserva**: Identificador único da reserva (chave primária, auto-incremento)
- **id_filialRetirada**: Filial onde o veículo será retirado (chave estrangeira para FILIAL)
- **id_filialDevolucaoPrev**: Filial prevista para devolução do veículo (chave estrangeira para FILIAL)
- **data_inicioReservaPrev**: Data e hora prevista para início da reserva (DATETIME)
- **data_fimReservaPrev**: Data e hora prevista para fim da reserva (DATETIME)
- **statusReserva**: Status da reserva (VARCHAR(45), ex: 'Ativa', 'Concluída', 'Cancelada')
- **id_cliente**: Referência ao cliente que fez a reserva (chave estrangeira para CLIENTE)
- **id_veiculo**: Referência ao veículo reservado (chave estrangeira para VEICULO)

### LOCACAO
Representa uma locação efetiva de um veículo, que pode ser originada de uma reserva.

- **id_locacao**: Identificador único da locação (chave primária, auto-incremento)
- **id_filialDevolucao**: Filial onde o veículo foi ou será devolvido (chave estrangeira para FILIAL)
- **data_retirada**: Data e hora da retirada do veículo (DATETIME)
- **km_retirada**: Quilometragem do veículo no momento da retirada (INT)
- **data_devolucao_prevista**: Data prevista para devolução do veículo (DATE)
- **data_devolucao_real**: Data real da devolução do veículo (DATE, pode ser NULL se ainda não devolvido)
- **km_devolucao**: Quilometragem do veículo no momento da devolução (INT)
- **renavam**: Número RENAVAM do veículo (VARCHAR(11), único)
- **valor_diaria**: Valor da diária aplicada nesta locação (DECIMAL(10,2))
- **taxas**: Valor de taxas adicionais (DECIMAL(10,2))
- **multa**: Valor da multa por atraso, se houver (DECIMAL(10,2))
- **valor_total**: Valor total da locação calculado (DECIMAL(10,2), pode ser NULL se ainda não finalizada)
- **id_reserva**: Referência à reserva que originou esta locação (chave estrangeira composta para RESERVA)
- **id_cliente**: Referência ao cliente (chave estrangeira para CLIENTE, também parte da FK composta)
- **id_veiculo**: Referência ao veículo (chave estrangeira para VEICULO, também parte da FK composta)
- **id_filialRetirada**: Filial de retirada (chave estrangeira para FILIAL, também parte da FK composta)

### FUNCIONARIO
Armazena informações dos funcionários vinculados às filiais.

- **id_funcionario**: Identificador único do funcionário (chave primária composta)
- **nome**: Nome completo do funcionário (VARCHAR(100))
- **cpf**: CPF do funcionário (VARCHAR(14), único)
- **email**: Endereço de e-mail do funcionário (VARCHAR(100))
- **id_filial**: Referência à filial onde o funcionário trabalha (chave primária composta e estrangeira para FILIAL)

### LOGS_SISTEMA
Tabela auxiliar para registro de logs do sistema.

- **id**: Identificador único do log (chave primária, auto-incremento)
- **mensagem**: Mensagem do log (VARCHAR(255))
- **data_log**: Data e hora do log (DATETIME, padrão CURRENT_TIMESTAMP)

## Decisões de Modelagem

### Separação entre RESERVA e LOCACAO

A principal decisão de modelagem foi separar as entidades RESERVA e LOCACAO em tabelas distintas. Esta separação foi implementada pelos seguintes motivos:

1. **Ciclo de vida diferente**: Uma reserva representa uma intenção futura de locação, enquanto uma locação representa um contrato efetivo em andamento ou concluído. Uma reserva pode ser cancelada sem gerar uma locação, e uma locação pode existir sem ter sido originada de uma reserva (embora no modelo atual a FK obrigatória force essa relação).

2. **Dados distintos**: As reservas trabalham com datas previstas e status de intenção (Ativa, Concluída, Cancelada), enquanto as locações registram dados reais de retirada e devolução, quilometragem efetiva, valores calculados e multas aplicadas.

3. **Flexibilidade operacional**: Permite que o sistema gerencie reservas que podem não se concretizar em locações, e também permite rastrear o histórico completo desde a intenção até a execução.

4. **Integridade referencial**: A locação referencia a reserva através de uma chave estrangeira composta, garantindo que cada locação esteja vinculada à sua reserva original, mas mantendo a independência dos dados operacionais.

### Chaves Estrangeiras Compostas

A tabela LOCACAO utiliza uma chave estrangeira composta para referenciar RESERVA, incluindo não apenas o `id_reserva`, mas também `id_cliente`, `id_veiculo` e `id_filialRetirada`. Esta decisão garante maior integridade referencial, assegurando que a locação referencie exatamente a mesma combinação de reserva, cliente, veículo e filial que foi registrada na reserva original.

### Status do Veículo como ENUM

O campo `status_veiculo` foi definido como ENUM com valores fixos ('Disponível', 'Alugado', 'Manutenção') para garantir consistência nos dados e facilitar consultas e validações. Esta abordagem evita inconsistências que poderiam ocorrer com valores livres em VARCHAR.

### Campos NULL em LOCACAO

Os campos `data_devolucao_real` e `valor_total` em LOCACAO podem ser NULL, permitindo representar locações em andamento que ainda não foram finalizadas. Esta modelagem permite que o sistema calcule esses valores apenas quando a devolução for efetivamente registrada, através da procedure `registrar_devolucao`.

### Tabela LOGS_SISTEMA

A tabela LOGS_SISTEMA foi criada como parte da evolução do esquema para demonstrar alterações DDL, mas também serve como exemplo de como o sistema pode ser estendido para auditoria e rastreamento de operações.

