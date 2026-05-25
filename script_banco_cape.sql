
-- Criação e uso do schema
DROP SCHEMA IF EXISTS `SD` ;
CREATE SCHEMA IF NOT EXISTS `SD` DEFAULT CHARACTER SET utf8 ;
USE `SD` ;

-- Drop de tabelas (em ordem de dependência)
DROP TABLE IF EXISTS `Distribui`;
DROP TABLE IF EXISTS `Entrega`;
DROP TABLE IF EXISTS `Possui`;
DROP TABLE IF EXISTS `Doacao`;
DROP TABLE IF EXISTS `Doador`;
DROP TABLE IF EXISTS `Item`;
DROP TABLE IF EXISTS `Participa`;
DROP TABLE IF EXISTS `Organiza`;
DROP TABLE IF EXISTS `Evento`;
DROP TABLE IF EXISTS `Funcionario`;
DROP TABLE IF EXISTS `Voluntario`;
DROP TABLE IF EXISTS `Acompanhante`;
DROP TABLE IF EXISTS `Jovem`;
DROP TABLE IF EXISTS `Acomodacao`;
DROP TABLE IF EXISTS `Hospital`;
DROP TABLE IF EXISTS `ONG_Parceira`;

-- Tabelas base
CREATE TABLE IF NOT EXISTS Hospital (
    Id_Hospital INT PRIMARY KEY,
    Nome VARCHAR(100),
    Cidade VARCHAR(50),
    Contato VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS Acomodacao (
    Id_Acomodacao INT PRIMARY KEY,
    Entrada DATE,
    Saida DATE
);

CREATE TABLE IF NOT EXISTS Jovem (
    Id_Jovem INT PRIMARY KEY,
    Nome VARCHAR(100),
    CPF CHAR(11),
    Registro_Medico TEXT,
    Detalhes_Doenca TEXT,
    Endereco VARCHAR(150),
    Data_Nascimento DATE,
    Acomodacao INT,
    Hospital INT,
    FOREIGN KEY (Acomodacao) REFERENCES Acomodacao(Id_Acomodacao),
    FOREIGN KEY (Hospital) REFERENCES Hospital(Id_Hospital)
);

CREATE TABLE IF NOT EXISTS Acompanhante (
    Id_Acompanhante INT PRIMARY KEY,
    Nome VARCHAR(100),
    CPF CHAR(11),
    Telefone VARCHAR(20),
    Endereco VARCHAR(150),
    Relacao VARCHAR(50),
    Jovem INT,
    FOREIGN KEY (Jovem) REFERENCES Jovem(Id_Jovem)
);

CREATE TABLE IF NOT EXISTS Voluntario (
    Id_Voluntario INT PRIMARY KEY,
    Funcionario INT, -- Agora é FK, não BOOLEAN
    Nome VARCHAR(100),
    CPF CHAR(11),
    Telefone VARCHAR(20),
    Endereco VARCHAR(150),
    Atuacao VARCHAR(100),
    FOREIGN KEY (Funcionario) REFERENCES Funcionario(Id_Funcionario)
);

CREATE TABLE IF NOT EXISTS Funcionario (
    Id_Funcionario INT PRIMARY KEY,
    Nome VARCHAR(100),
    CPF CHAR(11),
    Telefone VARCHAR(20),
    Endereco VARCHAR(150)
);

CREATE TABLE IF NOT EXISTS Evento (
    Id_Evento INT PRIMARY KEY,
    Nome VARCHAR(100),
    Tipo VARCHAR(50),
    Data DATE,
    Descricao TEXT
);

CREATE TABLE IF NOT EXISTS Organiza (
    Evento INT,
    Funcionario INT,
    FOREIGN KEY (Evento) REFERENCES Evento(Id_Evento),
    FOREIGN KEY (Funcionario) REFERENCES Funcionario(Id_Funcionario)
);

CREATE TABLE IF NOT EXISTS Participa (
    Evento INT,
    Jovem INT,
    FOREIGN KEY (Evento) REFERENCES Evento(Id_Evento),
    FOREIGN KEY (Jovem) REFERENCES Jovem(Id_Jovem)
);

CREATE TABLE IF NOT EXISTS ONG_Parceira (
    Id_ONG_Parceira INT PRIMARY KEY,
    Nome VARCHAR(100),
    Contato VARCHAR(100),
    Cidade VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS Distribui (
    Funcionario INT,
    Jovem INT,
    ONG_Parceira INT,
    FOREIGN KEY (Funcionario) REFERENCES Funcionario(Id_Funcionario),
    FOREIGN KEY (Jovem) REFERENCES Jovem(Id_Jovem),
    FOREIGN KEY (ONG_Parceira) REFERENCES ONG_Parceira(Id_ONG_Parceira)
);

CREATE TABLE IF NOT EXISTS Item (
    Id_Item_Recebido INT PRIMARY KEY,
    Nome VARCHAR(100),
    Validade DATE,
    Tamanho VARCHAR(20),
    Quantidade INT,
    Descricao TEXT
);

CREATE TABLE IF NOT EXISTS Doador (
    Id_Doador INT PRIMARY KEY,
    Nome VARCHAR(100),
    CPF_CNPJ VARCHAR(20),
    Endereco VARCHAR(150),
    Telefone VARCHAR(20),
    Email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS Doacao (
    Id_Doacao INT PRIMARY KEY,
    Doador INT,
    Data_Doacao DATE,
    Valor DECIMAL(10,2),
    Tipo VARCHAR(50),
    Descricao TEXT,
    FOREIGN KEY (Doador) REFERENCES Doador(Id_Doador)
);

CREATE TABLE IF NOT EXISTS Possui (
    Doacao INT,
    Item_Recebido INT,
    FOREIGN KEY (Doacao) REFERENCES Doacao(Id_Doacao),
    FOREIGN KEY (Item_Recebido) REFERENCES Item(Id_Item_Recebido)
);

CREATE TABLE IF NOT EXISTS Entrega (
    Id_Entrega INT PRIMARY KEY,
    Item INT,
    Funcionario INT,
    Data_Entrega DATE,
    Quantidade INT,
    FOREIGN KEY (Item) REFERENCES Item(Id_Item_Recebido),
    FOREIGN KEY (Funcionario) REFERENCES Funcionario(Id_Funcionario)
);
