CAPE-DB
Sistema de banco de dados desenvolvido para a CAPE — instituição que acolhe crianças e adolescentes em tratamento médico vindos de outras cidades, oferecendo estadia, assistência social e gestão de doações.

Trabalho extensionista desenvolvido na disciplina de Banco de Dados — PUC Minas (2025)


Sobre o projeto
A CAPE enfrenta um desafio real: com o crescimento no número de hóspedes, doadores, voluntários e eventos beneficentes, a gestão manual em planilhas deixou de ser viável. Este projeto propõe e implementa um banco de dados relacional completo para digitalizar e organizar todas essas operações.
O sistema permite à CAPE:

Registrar e acompanhar hóspedes (crianças de 0–19 anos) e seus responsáveis
Controlar estadias, acomodações e encaminhamentos hospitalares
Gerenciar doações financeiras e de itens, com rastreabilidade completa
Registrar voluntários, funcionários e eventos beneficentes
Controlar entregas de itens para hóspedes, responsáveis e ONGs parceiras


Modelagem
O banco foi desenvolvido em três camadas:
Conceitual — Diagrama Entidade-Relacionamento com 13 entidades principais:
Jovem, Acompanhante, Hospital, Acomodacao, Funcionario, Voluntario, Evento, Doador, Doacao, Item, Entrega, ONG_Parceira, Distribui
Lógico — Tradução do DER para modelo relacional com definição de chaves primárias, estrangeiras e restrições de integridade.
Físico — Implementação no MySQL Workbench com diagrama EER, tipos de dados otimizados e scripts de criação e população.

Tecnologias

MySQL — banco de dados relacional
MySQL Workbench — modelagem e implementação
SQL — scripts de DDL e DML


Estrutura do repositório
cape-db/
├── relatorio/
│   └── CAPE-DB_relatorio.pdf   # documentação completa com todos os diagramas
├── sql/
│   ├── criacao.sql             # DDL: criação de todas as tabelas
│   └── populacao.sql           # DML: dados de exemplo
└── README.md

Como executar
Pré-requisitos: MySQL 8.0+ instalado.
bash# 1. Crie o schema e as tabelas
mysql -u root -p < sql/criacao.sql

# 2. Popule com dados de exemplo
mysql -u root -p < sql/populacao.sql
Ou importe os arquivos diretamente pelo MySQL Workbench via File > Run SQL Script.

Principais decisões de modelagem

Doações anônimas são suportadas: a chave estrangeira Doador em Doacao aceita NULL, permitindo registros sem vínculo a um doador identificado.
Entrega flexível: um mesmo item pode ser distribuído em múltiplas entregas para diferentes destinatários (hóspede, responsável ou ONG parceira), controlado pela tabela Distribui.
Voluntários supervisionados: a entidade Voluntario possui FK para Funcionario, registrando o colaborador responsável por cada voluntário.
Histórico de estadias: o modelo permite múltiplas estadias por hóspede ao longo do tempo, mantendo rastreabilidade completa de ocupação.


Autor
Mateus Ribeiro Fernandes
Ciência da Computação — PUC Minas
