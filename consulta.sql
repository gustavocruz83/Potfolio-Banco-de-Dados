USE Loja;
create View ContasNaoPagas as 
SELECT
    cr.IDContasReceber AS ContasId, 
    c.Nome AS ClienteNome,
    c.CPF AS ClienteCpf,
    cr.DataVencimento,
    cr.Valor
FROM
    ContasReceber cr
JOIN
    Cliente c ON cr.Cliente_ID = c.idCliente
WHERE
    cr.Situacao = '1';

