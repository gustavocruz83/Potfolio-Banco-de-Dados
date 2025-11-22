USE Loja;


SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE ContasReceber;
TRUNCATE TABLE Cliente;
TRUNCATE TABLE Municipio;
TRUNCATE TABLE Estado;


SET FOREIGN_KEY_CHECKS = 1;


INSERT INTO Estado (Nome, UF)
VALUES
('Acre', 'AC'),
('Alagoas', 'AL'),
('Amapá', 'AP'),
('Amazonas', 'AM'),
('Bahia', 'BA'),
('Ceará', 'CE'),
('Distrito Federal', 'DF'),
('Espírito Santo', 'ES'),
('Goiás', 'GO'),
('Maranhão', 'MA'),
('Mato Grosso', 'MT'),
('Mato Grosso do Sul', 'MS'),
('Minas Gerais', 'MG'),
('Pará', 'PA'),
('Paraíba', 'PB'),
('Paraná', 'PR'),
('Pernambuco', 'PE'),
('Piauí', 'PI'),
('Rio de Janeiro', 'RJ'),
('Rio Grande do Norte', 'RN'),
('Rio Grande do Sul', 'RS'),
('Rondônia', 'RO'),
('Roraima', 'RR'),
('Santa Catarina', 'SC'),
('São Paulo', 'SP'),
('Sergipe', 'SE'),
('Tocantins', 'TO');

SELECT '✅ Estados Inseridos (ID 1 a 27)' AS Status;
SELECT * FROM Estado;


INSERT INTO Municipio (Nome, CodIbge, Estado_IdEstado)
VALUES
('Campina Grande', 32552143, 15),
('Recife', 32233200, 17),
('Maceio', 32233299, 2),
('Patos', 32231149, 15),
('Petrolina', 35241149, 17),
('Sousa', 32231149, 15),
('Guarabira', 35241149, 15),
('Campinas', 20231489, 25); 

SELECT '✅ Municípios Inseridos' AS Status;
SELECT * FROM Municipio;


INSERT INTO Cliente (Nome, CPF, Celular, EndLogradouro, EndNumero, EndMunicipio, EndCEP, Municipio_ID)
VALUES
('Gustavo', '07931266987', '83998458871', 'Rua A', '101', 2500, '58437075', 2),
('Joao', '17931266911', '83998458873', 'Rua B', '205', 2600, '58380000', 3),
('Paulo', '27931266988', '85998456874', 'Rua C', '1001', 2700, '57380000', 7),
('Luiz', '37931266999', '84998458875', 'Rua D', '655', 2800, '56380000', 5);

SELECT '✅ Clientes Inseridos' AS Status;
SELECT * FROM Cliente;


INSERT INTO ContasReceber (FaturaVenda, DataConta, DataVencimento, Valor, Situacao, Cliente_ID)
VALUES
(2493, '2025-05-10', '2026-03-30', 2130.15, '1', 1),
(NULL, '2025-05-10', '2026-02-25', 450.58, '2', 2),
(1100, '2025-05-10', '2026-02-25', 800.58, '3', 3);

SELECT '✅ Contas Inseridas' AS Status;
SELECT * FROM ContasReceber;