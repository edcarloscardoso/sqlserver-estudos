## 📚 Estudos em SQL Server

Este repositório reúne meus estudos do curso SQL Server: conhecendo SQL da Alura.
O objetivo é registrar os conceitos aprendidos, exemplos práticos e scripts SQL desenvolvidos durante as aulas.

Observação sobre o ambiente: O SQL Server 2022 foi instalado via Docker, e para realizar as consultas e atividades utilizei o DBeaver como interface de gerenciamento de banco de dados.

🔑 Conceitos principais

Ao longo do curso conhecemos vários comandos que exercem diferentes papéis em um banco de dados relacional. Esses comandos podem ser agrupados conforme o seu impacto e propósito:

🏗️ DDL – Data Definition Language (Linguagem de Definição de Dados)

Define a estrutura dos dados em um banco. Permite criar tabelas, definir campos, criar índices e alterar ou excluir estruturas.

Principais comandos: CREATE, ALTER, DROP

✍️ DML – Data Manipulation Language (Linguagem de Manipulação de Dados)

Manipula os dados armazenados em tabelas, permitindo inserir, atualizar e excluir registros.

Principais comandos: INSERT, UPDATE, DELETE

🔍 DQL – Data Query Language (Linguagem de Consulta de Dados)

Utilizada para consultar e recuperar informações armazenadas no banco.

Principal comando: SELECT

### Conceitos para complementar os que foram apresentados no curso:

🔒 DCL – Data Control Language (Linguagem de Controle de Dados)

Responsável por gerenciar permissões e controlar o acesso aos dados.

Principais comandos: GRANT, REVOKE

🔄 TCL – Transaction Control Language (Linguagem de Controle de Transações)

Garante a consistência e controle de transações no banco de dados.

Principais comandos: COMMIT, ROLLBACK, SAVEPOINT

### 💻 Exemplos práticos

~~~ bash

-- Criando uma tabela (DDL)
CREATE TABLE Produtos (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    preco DECIMAL(10,2),
    categoria VARCHAR(50)
);

-- Inserindo dados (DML)
INSERT INTO Produtos (id, nome, preco, categoria)
VALUES 
(1, 'Suco de Laranja', 5.50, 'Bebidas'),
(2, 'Maçã', 2.00, 'Frutas'),
(3, 'Refrigerante', 6.00, 'Bebidas');

-- Consultando dados (DQL) com filtros WHERE
SELECT * FROM Produtos
WHERE categoria = 'Bebidas' AND preco > 5;

-- Consultando usando OR
SELECT * FROM Produtos
WHERE categoria = 'Frutas' OR preco < 5;

-- Consultando usando NOT
SELECT * FROM Produtos
WHERE NOT categoria = 'Bebidas';

-- Atualizando dados (DML) com filtro WHERE
UPDATE Produtos
SET preco = 6.50
WHERE nome = 'Suco de Laranja';

-- Deletando dados (DML) com filtro WHERE
DELETE FROM Produtos
WHERE preco < 3;

 ~~~

 📂 Estrutura do repositório

scripts/ → Contém os arquivos .sql desenvolvidos no curso

README.md → Documentação com conceitos, exemplos e conclusão

### Aprendizados até aqui

1 - Diferença entre DDL, DML, DQL, DCL e TCL
2 - Criação e alteração de tabelas
3 - Inserção, atualização e exclusão de dados com filtros
4 - Consultas simples e filtradas com SELECT
5 - Aplicação de operadores lógicos: AND, OR, NOT
6 - Uso de WHERE para consultas, atualizações e exclusões

 ## 🎯 Objetivos do curso

Ao final do curso, obtive os seguintes conhecimentos:

- Instalei o SQL Server 2022 via Docker e utilizei o DBeaver para executar consultas e gerenciar os bancos.

- Conheci o caso de uso da Frutally para entender o tipo de informações e dados a serem trabalhados.

- Aprendi a criar e excluir bancos de dados e tabelas, entendendo a definição da estrutura de dados (DDL).

- Inseri dados usando INSERT em diferentes tipos de colunas, incluindo bit, data e texto, individualmente e em múltiplas linhas.

- Realizei consultas com SELECT, aplicando filtros com WHERE e operadores lógicos como AND, OR e NOT.

- Alterei e deletei informações usando UPDATE e DELETE.

- Entendi a importância de praticar a sintaxe e os tipos de dados para consolidar o conhecimento.

- Comecei a perceber conceitos de relações entre tabelas e a importância de chaves primárias e estrangeiras.

---