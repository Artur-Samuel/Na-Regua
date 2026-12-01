-- Remove os dados de exemplo inseridos por seed_demo.sql (IDs a partir de 101 / agendamentos a partir de 10001).
SET NAMES utf8mb4;
START TRANSACTION;
DELETE FROM avaliacoes WHERE agendamentoId >= 10001;
DELETE FROM agendamento_servicos WHERE agendamentoId >= 10001;
DELETE FROM agendamentos WHERE agendamentoId >= 10001;
DELETE FROM convites WHERE barbeariaId >= 101 OR barbeiroId >= 101;
DELETE FROM jornadas WHERE barbeiroId >= 101;
DELETE FROM servicos WHERE servicoId >= 101;
DELETE FROM barbeiros WHERE barbeiroId >= 101;
DELETE FROM barbearias WHERE barbeariaId >= 101;
DELETE FROM sessoes WHERE userId >= 101;
DELETE FROM users WHERE userId >= 101;
COMMIT;
