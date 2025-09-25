-- CONSULTAS 
use oficina;

-- Listar todos os clientes cadastrados
SELECT nome, sobrenome, telefone 
	FROM cliente;

-- Procurar clientes pelo CPF e endereço
SELECT nome, sobrenome 
	FROM cliente 
	WHERE cpf = 23456789012 and endereco = 'Av. Brasil, 456, São Paulo, SP';

-- Mostrar veículos com seus donos
SELECT v.marca, v.placa, v.modelo, concat(c.nome,' ',c.sobrenome) AS Clientes
	FROM veiculo v
	JOIN cliente c on v.fk_id_cliente = c.id_cliente
	LIMIT 5;


-- O status do servico e o nome do serviço que estão em andamento e aguardando peças
SELECT o.id_ordem_servico, ts.nome_servico, o.status_servico
FROM OrdemServico_TipoServico osts
JOIN OrdemDeServico o ON osts.fk_id_ordem_servico = o.id_ordem_servico
JOIN TipoDeServico ts ON osts.fk_id_tipo_servico = ts.id_tipo_servico
WHERE o.status_servico IN ('Em andamento', 'Aguardando Peças');


-- Mostrar ordens com clientes e veículos
SELECT o.id_Ordem_servico, concat(c.nome,' ', c.sobrenome) AS Clientes, v.placa, o.status_servico 
	FROM OrdemDeServico o
	JOIN cliente c on o.fk_id_cliente = c.id_cliente
	JOIN veiculo v on o.id_Ordem_servico = v.id_veiculo;


-- Nome dos clientes que autorizaram o serviço utilizando CASE e JOIN
SELECT concat(c.nome ,' ',c.sobrenome) AS Clientes,
	   CASE 
       WHEN autorizacao = 1 then 'Autorizado'
       WHEN autorizacao = 0 then 'Não autorizado'
       ELSE 'Em aberto'
       END AS Status_Autorizado
from Ordemdeservico o
join cliente c on o.fk_id_cliente = c.id_cliente;

-- Mostrar ordens e serviços feitos e o nome do cliente
SELECT o.id_Ordem_servico, concat(c.nome,' ', c.sobrenome) AS Clientes,
	GROUP_CONCAT(ts.nome_servico SEPARATOR ' - ') AS servicos
	FROM OrdemServico_TipoServico osts
	JOIN OrdemDeServico o on osts.fk_id_Ordem_servico = o.id_Ordem_servico
    JOIN cliente c on o.fk_id_cliente = c.id_cliente
	JOIN TipoDeServico ts on osts.fk_id_tipo_servico = ts.id_tipo_servico
	GROUP BY o.id_ordem_servico, Clientes;

-- Mostrar ordens e peças usadas
SELECT o.id_Ordem_servico, 
	GROUP_CONCAT(tp.nome_peca SEPARATOR ' - ') AS Peças_usadas
	FROM OrdemDeServico_Peca ostp
	JOIN OrdemDeServico o on ostp.fk_id_Ordem_servico = o.id_Ordem_servico
	JOIN TipoDePeca tp on ostp.fk_id_tipo_peca = tp.id_tipo_peca
	GROUP BY o.id_ordem_servico;


-- Mostrar mecânicos e suas ordens
SELECT os.id_Ordem_servico, os.Status_servico,
	GROUP_CONCAT(concat(m.nome,' ',m.sobrenome)SEPARATOR ' - ') AS Mecanicos
	FROM  Mecanico_OrdemDeServico mos
	JOIN Mecanico m on mos.fk_id_mecanico = m.id_mecanico
	JOIN OrdemDeServico os on mos.fk_id_ordem_servico = os.id_ordem_servico
    GROUP BY os.id_Ordem_servico, os.Status_servico;


-- Consultas de análise (relatórios simples)

-- Quantidade de ordens por status
 SELECT status_servico, COUNT(*) Total
 FROM OrdemDeServico
 GROUP BY status_servico;
 
 -- Valor total faturado em ordens concluídas
 SELECT SUM(Valor_total) AS Faturamento_total , Status_servico
 FROM OrdemDeServico
 WHERE status_servico = 'Concluído';
 
 -- Meânico, sua especialidade e valorHora
 SELECT 
	CONCAT(m.nome, ' ', m.sobrenome) AS Mecanico,
	mo.descricao AS Servico,
	mo.valor_hora AS ValorHora
	FROM Mecanico_MaoDeObra mmo
	JOIN Mecanico m ON mmo.fk_id_mecanico = m.id_mecanico
	JOIN MaoDeObra mo ON mmo.fk_id_mao_obra = mo.id_mao_obra
	ORDER BY Mecanico;


-- Mecanico e o valorHora total
SELECT 
    CONCAT(m.nome, ' ', m.sobrenome) AS Mecanico,
	SUM(mo.valor_hora) AS CustoTotal
	FROM Mecanico_MaoDeObra mmo
	JOIN Mecanico m ON mmo.fk_id_mecanico = m.id_mecanico
	JOIN MaoDeObra mo ON mmo.fk_id_mao_obra = mo.id_mao_obra
	GROUP BY m.id_mecanico;


