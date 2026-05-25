
USE `SD`;

-- Inserindo dados em Hospital
INSERT INTO Hospital (Id_Hospital, Nome, Cidade, Contato) VALUES
(1, 'Hospital das Crianças', 'São Paulo', 'contato@hospitalcrianca.org'),
(2, 'Hospital Oncológico', 'Rio de Janeiro', 'contato@oncorj.org');

-- Inserindo dados em Acomodacao
INSERT INTO Acomodacao (Id_Acomodacao, Entrada, Saida) VALUES
(1, '2025-01-10', '2025-02-10'),
(2, '2025-03-01', NULL);

-- Inserindo dados em Jovem
INSERT INTO Jovem (Id_Jovem, Nome, CPF, Registro_Medico, Detalhes_Doenca, Endereco, Data_Nascimento, Acomodacao, Hospital) VALUES
(1, 'Lucas Silva', '12345678901', 'RM123', 'Leucemia', 'Rua 1, São Paulo', '2010-05-15', 1, 1),
(2, 'Beatriz Lima', '98765432100', 'RM124', 'Doença Rara', 'Rua 2, Rio de Janeiro', '2008-11-23', 2, 2);

-- Inserindo dados em Acompanhante
INSERT INTO Acompanhante (Id_Acompanhante, Nome, CPF, Telefone, Endereco, Relacao, Jovem) VALUES
(1, 'Ana Silva', '12312312300', '(11)91234-5678', 'Rua A, SP', 'Mãe', 1),
(2, 'Carlos Lima', '32132132100', '(21)92345-6789', 'Rua B, RJ', 'Pai', 2);

-- Inserindo dados em Funcionario
INSERT INTO Funcionario (Id_Funcionario, Nome, CPF, Telefone, Endereco) VALUES
(1, 'Fernanda Rocha', '11122233344', '(11)91111-1111', 'Rua dos Funcionários, SP'),
(2, 'João Mendes', '22233344455', '(21)92222-2222', 'Rua dos Funcionários, RJ');

-- Inserindo dados em Voluntario
INSERT INTO Voluntario (Id_Voluntario, Funcionario, Nome, CPF, Telefone, Endereco, Atuacao) VALUES
(1, 1, 'Lucas Pires', '33344455566', '(11)93333-3333', 'Rua dos Voluntários, SP', 'Recreação'),
(2, NULL, 'Mariana Costa', '44455566677', '(21)94444-4444', 'Rua dos Voluntários, RJ', 'Artes');

-- Inserindo dados em Evento
INSERT INTO Evento (Id_Evento, Nome, Tipo, Data, Descricao) VALUES
(1, 'Festa Junina', 'Cultural', '2025-06-15', 'Comidas típicas e brincadeiras'),
(2, 'Dia das Crianças', 'Lúdico', '2025-10-12', 'Brincadeiras e distribuição de brinquedos');

-- Inserindo dados em Organiza
INSERT INTO Organiza (Evento, Funcionario) VALUES
(1, 1),
(2, 2);

-- Inserindo dados em Participa
INSERT INTO Participa (Evento, Jovem) VALUES
(1, 1),
(2, 2);

-- Inserindo dados em ONG_Parceira
INSERT INTO ONG_Parceira (Id_ONG_Parceira, Nome, Contato, Cidade) VALUES
(1, 'ONG Alegria', 'ongalegria@gmail.com', 'São Paulo'),
(2, 'Cuidar Mais', 'cuidarmais@org.br', 'Rio de Janeiro');

-- Inserindo dados em Distribui
INSERT INTO Distribui (Funcionario, Jovem, ONG_Parceira) VALUES
(1, 1, 1),
(2, 2, 2);

-- Inserindo dados em Item
INSERT INTO Item (Id_Item_Recebido, Nome, Validade, Tamanho, Quantidade, Descricao) VALUES
(1, 'Camiseta Infantil', '2026-01-01', 'P', 20, 'Camiseta branca de algodão'),
(2, 'Kit Higiene', NULL, NULL, 10, 'Sabonete, escova e pasta de dente'),
(3, 'Brinquedo Educativo', NULL, NULL, 5, 'Blocos de montar');

-- Inserindo dados em Doador
INSERT INTO Doador (Id_Doador, Nome, CPF_CNPJ, Endereco, Telefone, Email) VALUES
(1, 'Empresa XYZ', '12345678000199', 'Av. Empresarial, 100', '(11)95555-5555', 'contato@xyz.com'),
(2, 'Carlos Pereira', '99988877766', 'Rua das Flores, 50', '(21)96666-6666', 'carlos.p@gmail.com');

-- Inserindo dados em Doacao
INSERT INTO Doacao (Id_Doacao, Doador, Data_Doacao, Valor, Tipo, Descricao) VALUES
(1, 1, '2025-05-20', 1500.00, 'Financeira', 'Doação para eventos'),
(2, 2, '2025-06-01', 0.00, 'Itens', 'Doação de brinquedos e roupas');

-- Inserindo dados em Possui
INSERT INTO Possui (Doacao, Item_Recebido) VALUES
(2, 1),
(2, 3);

-- Inserindo dados em Entrega
INSERT INTO Entrega (Id_Entrega, Item, Funcionario, Data_Entrega, Quantidade) VALUES
(1, 1, 1, '2025-06-10', 10),
(2, 3, 2, '2025-06-12', 5);
