-- Inserir dados na tabela Cliente
INSERT INTO Cliente (nome, sobrenome, endereco, cpf, telefone) VALUES
('Luiza', 'Almeida', 'Rua das Flores, 123, Brasília, DF', '12345678901', '61987654321'),
('Carlos', 'Silva', 'Av. Brasil, 456, São Paulo, SP', '23456789012', '11912345678'),
('Mariana', 'Oliveira', 'Rua da Paz, 789, Rio de Janeiro, RJ', '34567890123', '21987654321'),
('Fernando', 'Souza', 'Av. Central, 101, Belo Horizonte, MG', '45678901234', '31912345678'),
('Patrícia', 'Lima', 'Rua Nova, 202, Porto Alegre, RS', '56789012345', '51987654321'),
('Rafael', 'Pereira', 'Av. das Nações, 303, Curitiba, PR', '67890123456', '41912345678'),
('Juliana', 'Costa', 'Rua do Sol, 404, Salvador, BA', '78901234567', '71987654321'),
('Eduardo', 'Martins', 'Av. Horizonte, 505, Fortaleza, CE', '89012345678', '85912345678'),
('Camila', 'Ribeiro', 'Rua Vitória, 606, Manaus, AM', '90123456789', '92987654321'),
('André', 'Gomes', 'Av. das Palmeiras, 707, Recife, PE', '01234567890', '81912345678'),
('Bianca', 'Fernandes', 'Rua das Acácias, 808, Goiânia, GO', '11223344556', '62987654321'),
('Thiago', 'Barbosa', 'Av. Atlântica, 909, Florianópolis, SC', '22334455667', '48912345678'),
('Aline', 'Moura', 'Rua Bela Vista, 111, Vitória, ES', '33445566778', '27987654321'),
('Gustavo', 'Ramos', 'Av. Independência, 222, João Pessoa, PB', '44556677889', '83912345678'),
('Natália', 'Carvalho', 'Rua Primavera, 333, Campinas, SP', '55667788990', '19987654321');

select * from cliente;

INSERT INTO Equipe (nome_equipe) VALUES
('Equipe Diagnóstico'),
('Equipe Montagem'),
('Equipe Pintura');

select * from equipe;

INSERT INTO TipoDePeca (nome_peca, descricao, valor_custo, valor_venda) VALUES
('Filtro de Óleo', 'Filtro para manter o óleo do motor limpo', 15.00, 40.00),
('Pastilha de Freio', 'Pastilhas para freios dianteiros', 30.00, 90.00),
('Disco de Freio', 'Disco de freio dianteiro', 50.00, 150.00),
('Velas de Ignição', 'Conjunto de 4 velas para motor a gasolina', 20.00, 60.00),
('Bateria', 'Bateria 12V para veículos leves', 180.00, 350.00),
('Amortecedor', 'Amortecedor dianteiro', 120.00, 300.00),
('Correia Dentada', 'Correia para sincronismo do motor', 80.00, 200.00),
('Radiador', 'Radiador para sistema de arrefecimento', 200.00, 450.00),
('Filtro de Ar', 'Filtro para entrada de ar do motor', 25.00, 70.00),
('Óleo Lubrificante 5W30', 'Óleo sintético para motor', 60.00, 120.00),
('Junta do Cabeçote', 'Junta para vedação do motor', 35.00, 90.00),
('Pastilha de Embreagem', 'Kit de pastilhas para embreagem', 70.00, 180.00),
('Sensor de Oxigênio', 'Sensor para controle de emissões', 90.00, 220.00),
('Farol Dianteiro', 'Farol completo para carro', 150.00, 400.00),
('Lanterna Traseira', 'Lanterna completa traseira', 120.00, 320.00);

select * from tipodepeca;

INSERT INTO TipoDeServico (nome_servico, descricao) VALUES
('Troca de Óleo', 'Substituição do óleo do motor e filtro de óleo'),
('Alinhamento', 'Ajuste das rodas para melhorar dirigibilidade e desgaste dos pneus'),
('Pastilhas de Freio', 'Substituição das pastilhas de freio dianteiras e traseiras'),
('Troca Amortecedores', 'Troca dos amortecedores dianteiros ou traseiros'),
('Correia Dentada', 'Substituição da correia dentada do motor'),
('Revisão Geral', 'Inspeção completa do veículo com troca de peças necessárias'),
('Troca de Bateria', 'Troca da bateria por nova e teste do sistema elétrico'),
('Velas de Ignição', 'Substituição das velas de ignição do motor'),
('Faróis e Lanternas', 'Troca ou instalação de faróis e lanternas'),
('Serviço de Pintura', 'Pintura de peças ou retoques no veículo');

select * from tipodeservico;

SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO Veiculo (fk_id_cliente, placa, chassi, marca, modelo, ano, cor, quilometragem) VALUES
(1, 'ABC1234', '9BWZZZ377VT004251', 'Toyota', 'Corolla', 2018, 'Prata', 45000),
(1, 'DEF5678', '9BWZZZ377VT004252', 'Honda', 'Civic', 2017, 'Preto', 60000),

(2, 'GHI9012', '9BWZZZ377VT004253', 'Ford', 'Fiesta', 2016, 'Branco', 75000),

(3, 'JKL3456', '9BWZZZ377VT004254', 'Chevrolet', 'Onix', 2019, 'Vermelho', 30000),
(3, 'MNO7890', '9BWZZZ377VT004255', 'Volkswagen', 'Golf', 2020, 'Azul', 20000),

(4, 'PQR1234', '9BWZZZ377VT004256', 'Nissan', 'Versa', 2018, 'Cinza', 50000),

(5, 'STU5678', '9BWZZZ377VT004257', 'Hyundai', 'HB20', 2019, 'Preto', 35000),
(5, 'VWX9012', '9BWZZZ377VT004258', 'Renault', 'Sandero', 2017, 'Branco', 65000),
(5, 'YZA3456', '9BWZZZ377VT004259', 'Jeep', 'Renegade', 2020, 'Verde', 25000),

(6, 'BCD7890', '9BWZZZ377VT004260', 'Fiat', 'Uno', 2016, 'Prata', 80000),

(7, 'EFG1234', '9BWZZZ377VT004261', 'Toyota', 'Etios', 2018, 'Azul', 40000),

(8, 'HIJ5678', '9BWZZZ377VT004262', 'Honda', 'HR-V', 2019, 'Vermelho', 30000),

(9, 'KLM9012', '9BWZZZ377VT004263', 'Chevrolet', 'Cruze', 2020, 'Preto', 15000),
(9, 'NOP3456', '9BWZZZ377VT004264', 'Volkswagen', 'Polo', 2017, 'Cinza', 55000),

(10, 'QRS7890', '9BWZZZ377VT004265', 'Ford', 'Ka', 2016, 'Branco', 70000);


select * from veiculo;

INSERT INTO Mecanico (fk_id_equipe, nome, sobrenome, endereco, especialidade) VALUES
(1, 'João', 'Silva', 'Rua das Flores, 100, Brasília, DF', 'Diagnóstico de motores'),
(1, 'Carlos', 'Pereira', 'Av. Central, 250, Brasília, DF', 'Sistema elétrico'),
(1, 'Mariana', 'Oliveira', 'Rua Nova, 75, Brasília, DF', 'Transmissão e câmbio'),

(2, 'Fernanda', 'Costa', 'Av. das Nações, 120, Brasília, DF', 'Montagem e manutenção geral'),
(2, 'Rafael', 'Souza', 'Rua da Paz, 210, Brasília, DF', 'Suspensão e freios'),
(2, 'Patrícia', 'Lima', 'Rua do Sol, 50, Brasília, DF', 'Motor e injeção eletrônica'),

(3, 'Eduardo', 'Martins', 'Av. Horizonte, 300, Brasília, DF', 'Pintura e acabamento'),
(3, 'Aline', 'Ramos', 'Rua Vitória, 180, Brasília, DF', 'Funilaria'),
(3, 'Thiago', 'Barbosa', 'Av. Atlântica, 90, Brasília, DF', 'Pintura automotiva'),
(3, 'Camila', 'Fernandes', 'Rua Bela Vista, 45, Brasília, DF', 'Detalhamento e estética');

select * from mecanico;

INSERT INTO MaoDeObra (descricao, valor_hora) VALUES
('Troca de óleo e filtro', 50.00),
('Alinhamento e balanceamento', 80.00),
('Substituição de pastilhas de freio', 70.00),
('Troca de amortecedores', 90.00),
('Revisão geral do veículo', 120.00),
('Substituição de bateria', 60.00),
('Serviço de pintura automotiva', 150.00),
('Diagnóstico eletrônico', 85.00);

select * from maodeobra;

INSERT INTO OrdemDeServico 
(fk_id_equipe, fk_id_cliente, fk_id_veiculo, data_emissao, autorizacao, status_servico, data_conclusao, valor_total) 
VALUES
(1, 1, 1, '2025-05-10', 1, 'Em andamento', '2025-05-11', NULL),
(2, 2, 2, '2025-05-11', 0, 'Em aberto', '2025-05-12', NULL),
(3, 3, 3, '2025-05-12', 1, 'Aguardando Peças', '2025-05-13', NULL),
(1, 4, 4, '2025-05-13', 1, 'Aguardando Aprovação', '2025-05-14', NULL),
(2, 5, 5, '2025-05-14', 0, 'Pronto para Entrega', '2025-05-15', 350.00),
(3, 6, 6, '2025-05-15', 1, 'Concluído', '2025-05-16', 500.00),
(1, 7, 7, '2025-05-16', 1, 'Cancelado', '2025-05-17', NULL),
(2, 8, 8, '2025-05-17', 0, 'Em aberto', '2025-05-18', NULL),
(3, 9, 9, '2025-05-18', 1, 'Em aberto', '2025-05-19', NULL),
(1, 10, 10, '2025-05-19', 1, 'Aguardando Peças', '2025-05-20', NULL),
(2, 1, 11, '2025-05-20', 1, 'Pronto para Entrega', '2025-05-21', 420.00),
(3, 2, 12, '2025-05-21', 0, 'Concluído', '2025-05-22', 280.00),
(1, 3, 13, '2025-05-22', 1, 'Em andamento', '2025-05-23', NULL),
(2, 4, 14, '2025-05-23', 1, 'Aguardando Aprovação', '2025-05-24', NULL),
(3, 5, 15, '2025-05-24', 1, 'Concluído', '2025-05-25', 650.00);

select * from ordemdeservico;
truncate ordemdeservico;

INSERT INTO OrdemServico_TipoServico (fk_id_ordem_servico, fk_id_tipo_servico) VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 3),
(3, 2),
(3, 4),
(4, 1),
(4, 3),
(5, 2),
(5, 4),
(6, 1),
(6, 5),
(7, 2),
(8, 3),
(9, 4);

select * from OrdemServico_TipoServico;


INSERT INTO OrdemDeServico_Peca (fk_id_ordem_servico, fk_id_tipo_peca, quantidade) VALUES
(2, 3, 2),
(2, 4, 1),
(3, 5, 1),
(4, 1, 2),
(5, 3, 1),
(6, 2, 2),
(7, 4, 1);

select * from OrdemdeServico_peca;

INSERT INTO TipoDeServico_MaoDeObra (fk_id_tipo_servico, fk_id_mao_obra , tempo_estimado_horas) VALUES
(1, 2, 2.0),
(2, 1, 1.0),
(2, 3, 1.5),
(3, 2, 2.5),
(3, 4, 1.0),
(4, 3, 2.0),
(5, 1, 1.5);

select * from TipoDeServico_MaoDeObra;

INSERT INTO Mecanico_MaoDeObra (fk_id_mecanico, fk_id_mao_obra) VALUES
(2, 1),
(2, 3),
(3, 2),
(3, 4),
(4, 1),
(4, 2),
(5, 3),
(5, 4);

INSERT INTO Mecanico_OrdemDeServico (fk_id_mecanico, fk_id_ordem_servico) VALUES
(2, 2),
(4, 2),
(3, 3),
(5, 3),
(1, 4),
(2, 4),
(4, 5),
(5, 5);

select * from Mecanico_OrdemDeServico;

select c.nome, c.sobrenome from cliente c
join ordemdeservico o on c.id_cliente = o.id_ordem_servico where o.autorizacao = 0;