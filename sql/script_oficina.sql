create database oficina;
use oficina;

CREATE TABLE Cliente(
	idCliente INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(25) NOT NULL,
	sobrenome VARCHAR(100) NOT NULL,
	CPF char(11) NOT NULL UNIQUE,
	Telefone VARCHAR(10) NOT NULL
);

CREATE TABLE Equipe(
	idEquipe INT PRIMARY KEY AUTO_INCREMENT,
	nome_equipe VARCHAR(25) NOT NULL
);

CREATE TABLE Tipo_peca(
	idTipo_peca INT PRIMARY KEY AUTO_INCREMENT,
	nome_peca VARCHAR(255) NOT NULL,
	descricao TEXT NOT NULL,
	valor_custo DECIMAL(10,2),
	valor_venda DECIMAL(10,2)
);

CREATE TABLE TipoDeServico(
	idTipo_servico INT PRIMARY KEY AUTO_INCREMENT,
	nome_servico VARCHAR(25) NOT NULL,
	descricao TEXT NOT NULL,
	Telefone VARCHAR(10) NOT NULL
);

CREATE TABLE Veiculo(
	idVeiculo INT PRIMARY KEY AUTO_INCREMENT,
	fk_id_cliente  INT NOT NULL,
    placa VARCHAR(10) UNIQUE NOT NULL,
    chassi VARCHAR(17) UNIQUE,
    marca VARCHAR(100),
    modelo VARCHAR(100),
    ano INT,
    cor VARCHAR(50),
    quilometragem INT,
    CONSTRAINT fk_veiculo_cliente
    FOREIGN KEY (fk_id_cliente) REFERENCES Cliente(idCliente)
);


CREATE TABLE Mecanico(
    idMecanico INT PRIMARY KEY AUTO_INCREMENT,
    fk_id_Equipe INT NOT NULL,
    nome VARCHAR(25) NOT NULL,
    sobrenome VARCHAR(100) NOT NULL,
    endereco VARCHAR(255) NOT NULL,
    especialidade VARCHAR(100),
    CONSTRAINT fk_mecanico_equipe
    FOREIGN KEY (fk_id_Equipe) REFERENCES Equipe(idEquipe)
);


CREATE TABLE OrdemDeServico(
    id_Ordem_servico INT PRIMARY KEY AUTO_INCREMENT,
    fk_id_Equipe INT NOT NULL,
    fk_id_Cliente INT NOT NULL,
    fk_id_Veiculo INT NOT NULL,
    data_emissao VARCHAR(100) NOT NULL,
    autorizacao TINYINT(1) DEFAULT 0,
    status_servico ENUM('Em aberto', 'Em andamento',  'Aguardando Peças', 'Aguardando Aprovação', 'Pronto para Entrega', 'Concluído', 'Cancelado') DEFAULT 'Em aberto', 
    data_conclusao DATE NOT NULL,
    valor_total FLOAT,
    CONSTRAINT fk_Os_Equipe
    FOREIGN KEY (fk_id_Equipe) REFERENCES Equipe(idEquipe),
    
    CONSTRAINT fk_Os_Cliente
	FOREIGN KEY (fk_id_Cliente) REFERENCES Cliente(idCliente),
    
    CONSTRAINT fk_Os_Veiculo
	FOREIGN KEY (fk_id_Veiculo) REFERENCES Veiculo(idVeiculo)
);



