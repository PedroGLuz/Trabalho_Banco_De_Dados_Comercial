-- =====================================================================
-- TESTES DO BANCO comercial
-- Rode DEPOIS do comercial_final.sql (que deixa as tabelas vazias).
-- Se rodar de novo os inserts sem recriar o banco, os IDs mudam
-- (2, 3...) e as chaves estrangeiras abaixo (1) precisam acompanhar.
-- =====================================================================
USE comercial;

-- ---------------------------------------------------------------------
-- PARTE 1: INSERCOES VALIDAS (pais antes dos filhos). Devem funcionar.
-- ---------------------------------------------------------------------
INSERT INTO comclien (c_codiclien, c_nomeclien, c_razaclien, d_dataclien, c_cnpjclien, c_foneclien, c_cidaclien, c_estaclien)
VALUES ('C001', 'Maria Silva', 'Maria Silva ME', '2026-12-03', '12.345.678/0001-90', '(81) 99999-1111', 'Recife', 'Pernambuco');

INSERT INTO comforne (c_codiforne, c_nomeforne, c_razaforne, c_foneforne)
VALUES ('F001', 'Tech Distribuidora', 'Tech Distribuidora LTDA', '(81) 3333-2222');

INSERT INTO comvende (c_codivende, c_nomevende, c_razavende, c_fonevende, n_porcvende)
VALUES ('V001', 'Joao Souza', 'Joao Souza ME', '(81) 98888-3333', 5.00);

INSERT INTO comprodu (c_codiprodu, c_descprodu, n_valoprodu, c_situprodu, n_numeforne)
VALUES ('P001', 'Mouse sem fio', 50.00, 'A', 1);

INSERT INTO comvenda (c_codivenda, n_numeclien, n_numeforne, n_numevende, n_valovenda, n_descvenda, n_totavenda, d_datavenda)
VALUES ('VD001', 1, 1, 1, 100.00, 10.00, 90.00, '2026-12-03');

INSERT INTO comivenda (n_numevenda, n_numeprodu, n_valoivenda, n_qtdeivenda, n_descivenda)
VALUES (1, 1, 50.00, 2, 0.00);

-- Conferir
SELECT * FROM comclien;
SELECT * FROM comforne;
SELECT * FROM comvende;
SELECT * FROM comprodu;
SELECT * FROM comvenda;
SELECT * FROM comivenda;

-- ---------------------------------------------------------------------
-- PARTE 2: INSERCOES QUE DEVEM FALHAR
-- Descomente e rode UMA por vez (o primeiro erro interrompe o resto).
-- ---------------------------------------------------------------------

-- 2.1 Fornecedor inexistente -> esperado: erro 1452 (chave estrangeira)
-- INSERT INTO comprodu (c_codiprodu, c_descprodu, n_valoprodu, c_situprodu, n_numeforne)
-- VALUES ('P002', 'Teclado', 80.00, 'A', 999);

-- 2.2 Produto sem fornecedor (campo obrigatorio) -> esperado: erro 1364
--     (em modo nao estrito vira 0 e da erro 1452 do mesmo jeito)
-- INSERT INTO comprodu (c_codiprodu, c_descprodu) VALUES ('P003', 'Monitor');

-- 2.3 NULL explicito em campo obrigatorio -> esperado: erro 1048
-- INSERT INTO comvenda (c_codivenda, n_numeclien, n_numeforne, n_numevende, d_datavenda)
-- VALUES ('VD002', NULL, 1, 1, '2026-12-03');

-- 2.4 Venda com cliente inexistente -> esperado: erro 1452
-- INSERT INTO comvenda (c_codivenda, n_numeclien, n_numeforne, n_numevende, d_datavenda)
-- VALUES ('VD003', 999, 1, 1, '2026-12-03');

-- 2.5 Item com venda inexistente -> esperado: erro 1452
-- INSERT INTO comivenda (n_numevenda, n_numeprodu, n_valoivenda, n_qtdeivenda, n_descivenda)
-- VALUES (999, 1, 50.00, 1, 0.00);

-- 2.6 Tipo errado: texto em campo de data -> esperado: erro 1292
-- INSERT INTO comclien (c_codiclien, d_dataclien) VALUES ('C999', 'abc');

-- 2.7 Tipo errado: texto em campo numerico -> esperado: erro 1366
-- INSERT INTO comprodu (c_codiprodu, n_valoprodu, n_numeforne) VALUES ('P004', 'caro', 1);

-- 2.8 Dado maior que o tamanho do campo (situacao e VARCHAR(1)) -> esperado: erro 1406
-- INSERT INTO comprodu (c_codiprodu, c_situprodu, n_numeforne) VALUES ('P005', 'ATIVO', 1);

-- ---------------------------------------------------------------------
-- PARTE 3: DELECAO
-- ---------------------------------------------------------------------

-- 3.1 Apagar PAI que tem FILHOS -> esperado: erro 1451 (barrado pelo banco)
-- DELETE FROM comforne WHERE n_numeforne = 1;
-- DELETE FROM comclien WHERE n_numeclien = 1;
-- DELETE FROM comprodu WHERE n_numeprodu = 1;
-- DELETE FROM comvenda WHERE n_numevenda = 1;

-- 3.2 Apagar na ordem correta (filhos primeiro) -> deve FUNCIONAR
-- DELETE FROM comivenda;
-- DELETE FROM comvenda;
-- DELETE FROM comprodu;
-- DELETE FROM comvende;
-- DELETE FROM comforne;
-- DELETE FROM comclien;

-- Conferir que tudo foi apagado
-- SELECT COUNT(*) FROM comclien;
