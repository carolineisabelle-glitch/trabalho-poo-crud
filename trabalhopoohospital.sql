CREATE DATABASE Trabalhopoohospital;
USE Trabalhopoohospital;




-- Primeiro Exame e Receita
CREATE TABLE Exame (
    id_exame INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    tipo VARCHAR(20),
    resultado VARCHAR(60)
);

CREATE TABLE Receita(
	id_receita INT PRIMARY KEY AUTO_INCREMENT,
    nome varchar(100),
	data_emissao DATE,
	observacoes_gerais VARCHAR(100)
);
CREATE TABLE Medicamento(
	id_medicamento INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100), 
    dosagem INT,
    frequencia VARCHAR(20),
    orientacoes VARCHAR(60)
    );
CREATE TABLE ReceitaMedicamento(
	id_receitamedicamento INT PRIMARY KEY AUTO_INCREMENT,
	fk_id_receita INT NOT NULL,
    fk_id_medicamento INT NOT NULL,
    FOREIGN KEY (fk_id_receita)REFERENCES Receita(id_receita),
    FOREIGN KEY (fk_id_medicamento)REFERENCES Medicamento(id_medicamento),
    frequencia VARCHAR(50),
    duracao VARCHAR(50)
    );

CREATE TABLE Atendimento (
    id_atendimento INT PRIMARY KEY AUTO_INCREMENT,
    data  DATE,
    tipo VARCHAR(20),
    horario TIME,
    hipoteseDiagnostica VARCHAR(60),
    fk_id_exame INT NULL,
    fk_id_receita INT NULL,
    data_Solicitacao DATE,
    status_exame VARCHAR(20),
    FOREIGN KEY (fk_id_exame) REFERENCES Exame(id_exame),
    FOREIGN KEY (fk_id_receita) REFERENCES Receita(id_receita)
);

CREATE TABLE Procedimento (
    id_procedimento INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    tipo VARCHAR(50),
    descricao VARCHAR(60),
    materiais_necessarios VARCHAR(100),
    duracao_estimada VARCHAR(20),
    fk_id_atendimento INT,
    status VARCHAR(20),
    data_realizacao DATE,
    observacoes VARCHAR(100),
    FOREIGN KEY (fk_id_atendimento) REFERENCES Atendimento(id_atendimento)

);


CREATE TABLE Internacao (
   id_internacao INT PRIMARY KEY AUTO_INCREMENT,
    data_entrada DATE NOT NULL,
    data_saida DATE,
    motivo VARCHAR(60),
    observacao VARCHAR(60)
);

CREATE TABLE InternacaoProcedimento(
	id_internacaoprocedimento INT PRIMARY KEY auto_increment,
    fk_id_internacao  INT NOT NULL,
    fk_id_procedimento INT NOT NULL,
    FOREIGN KEY (fk_id_internacao) REFERENCES Internacao(id_internacao),
    FOREIGN KEY (fk_id_procedimento) REFERENCES Procedimento(id_procedimento)
);
CREATE TABLE Quarto_Leito(
	id_quarto_leito INT PRIMARY KEY AUTO_INCREMENT,
	tipo VARCHAR(40),
    capacidade INT,
    numero INT
);
CREATE TABLE Paciente (
	id_paciente INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(100),
	CPF VARCHAR(20) NOT NULL UNIQUE,
	data_Nascimento DATE,
	telefone VARCHAR(14),
	sexo CHAR(1),
	telefone_emergencia VARCHAR(20),
	tipo VARCHAR(60),
	Alergia  VARCHAR(20),
	endereco VARCHAR(60),
    fk_id_atendimento INT ,
    FOREIGN KEY (fk_id_atendimento) references atendimento(id_atendimento),
    fk_id_quarto_leito INT ,
    FOREIGN KEY (fk_id_quarto_leito) references Quarto_Leito(id_quarto_leito)
);

CREATE TABLE Setor (
	id_setor INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(60) NOT NULL,
    descricao VARCHAR(60),
    fk_id_quarto_leito int,
    FOREIGN KEY (fk_id_quarto_leito) references Quarto_leito(id_quarto_leito)
   
);

CREATE TABLE Enfermeiro (
	id_enfermeiro INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(100),
	coren VARCHAR(20) UNIQUE,
	telefone VARCHAR(14),
    fk_id_internacao INT,
	FOREIGN KEY(fk_id_internacao)REFERENCES Internacao(id_internacao)
);

CREATE TABLE Enfermeiro_Setor(
	id_enfermeirosetor INT PRIMARY KEY auto_increment,
    fk_id_setor INT NOT NULL,
    fk_id_enfermeiro INT NOT NULL,
    FOREIGN KEY (fk_id_setor) REFERENCES Setor(id_setor),
    FOREIGN KEY (fk_id_enfermeiro) REFERENCES Enfermeiro(id_enfermeiro)
);

CREATE TABLE Medico ( 
	id_medico INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(100),
    CRM VARCHAR(20) UNIQUE,
    telefone VARCHAR(14),
    tipo VARCHAR(60),
     fk_id_atendimento INT,
    FOREIGN KEY (fk_id_atendimento) REFERENCES Atendimento(id_atendimento)
);

CREATE TABLE Medico_Setor(
	id_medicosetor INT PRIMARY KEY auto_increment,
    fk_id_setor INT NOT NULL,
    fk_id_medico INT NOT NULL,
    FOREIGN KEY (fk_id_setor) REFERENCES Setor(id_setor),
    FOREIGN KEY (fk_id_medico) REFERENCES Medico(id_medico)
);

CREATE TABLE Especialidade(
    id_especialidade INT PRIMARY KEY AUTO_INCREMENT,
	nome  VARCHAR(100) NOT NULL,
    descricao VARCHAR(60)
);

CREATE TABLE Medico_Especialidade(
	id_medicoespecialidade INT PRIMARY KEY auto_increment,
    fk_id_especialidade INT NOT NULL,
    fk_id_medico INT NOT NULL,
    FOREIGN KEY (fk_id_especialidade) REFERENCES Especialidade(id_especialidade),
    FOREIGN KEY (fk_id_medico) REFERENCES Medico(id_medico)
);
describe MEDICO;
DESCRIBE Medico_Especialidade;