--Petlove Projeto
--O objetivo foi replicar a estrutura de dados de um e-commerce real (Petlove), criando tabelas relacionais, inserindo dados e desenvolvendo automações com pgSQL.
--Este projeto simula petshop online, gerenciando desde o cadastro de clientes e seus pets até a venda de produtos e planos de saúde/veterinária
--Site: [Petlove](https://www.petlove.com.br/)
--Nomes: Lais Ferrari, Elisa Kappaun
--O banco foi modelado com as seguintes entidades:
--Clientes: Cadastro de dados pessoais e contato.
--Pets: Animais vinculados aos clientes.
--Produtos: Itens do e-commerce com controle de estoque e categorias.
--Planos:  Planos de saúde (Leve, Tranquilo, Ideal, Essencial).
--Associados: Clínicas e hospitais parceiros.
--Pagamentos:  Registro de transações financeiras ligando Cliente, Produto/Plano e Forma de Pagamento.
--Funcionalidades e Automação Trigger de Desconto Automático.
--Desconto no PIX Foi criada uma regra de negócio onde pagamentos via “PIX” recebem automaticamente “10% de desconto” antes de serem salvos no banco.
-- Foi criada uma automação para diminuir item do estoque após compra;
--Trigger para garantir que o estoque não fique abaixo de zero e que aparece uma mensagem de "Produto indisponível".


--ATIVIDADE AVALIATIVA:


--Vocês precisarão escolher um site que vocês gostem.
--A tarefa de vocês será reproduzir um banco de dados que pode atender ao site escolhido ou a página do site escolhido.


-- Colocar no arquivo de texto MD do github ou dentro de algum script com comentário qual foi o site ou página escolhida e o nome de quem fez os scripts  e projeto;
-- Pensar nas tabelas e nos dados de cada tabela;
-- Criar as tabelas de forma que fiquem interligadas;
-- Inserir dados reais ou parecidos para visualização;
-- Criar as consultas que devolvam os dados que são mostrados no site;
-- Pensar em quais automações o site tem e recriar elas com trigger;


DROP TABLE IF EXISTS Pagamentos CASCADE;
DROP TABLE IF EXISTS Planos CASCADE;
DROP TABLE IF EXISTS Associados CASCADE;
DROP TABLE IF EXISTS Produtos CASCADE;
DROP TABLE IF EXISTS Pets CASCADE;
DROP TABLE IF EXISTS Clientes CASCADE;
DROP TYPE IF EXISTS Formapg CASCADE;
DROP TYPE IF EXISTS Categoria CASCADE;


create type Categoria as enum ('Ração Gatos', 'Ração Gatos Filhotes', 'Ração úmida gatos', 'Acessórios', 'Brinquedos', 'Medicamentos', 'Higiene', 'Silvestres e Exóticos', 'Ração Cães', 'Ração Cães Filhotes', 'Ração úmida cães', 'Petiscos');
create type Formapg as enum ('débito à vista', 'crédito', 'pix', 'boleto');
create table Clientes(
	id_cliente serial primary key,
	nome varchar(100) not null,
	endereco varchar(100) not null,
	email varchar(50) not null,
	cpf char(11) not null,
	telefone varchar(30)not null,
	data_cadastro date default current_date
);

	create table Pets (
	id_pet serial primary key,
	nome_pet varchar(50) not null,
	especie varchar(30) not null,
	raca varchar(50) not null,
	data_nasc date,
	fk_pet_cliente int references Clientes(id_cliente)
);

create table Produtos (
	id_produto serial primary key,
	nome_produto varchar(100) not null,
	resumo varchar(500),
	descricao varchar(1000),
	categoria Categoria,	
	estoque int not null,
	preco numeric(10,2)
);

	create table Associados (
	id_associado serial primary key,
	nome_fantasia varchar(100) not null,
	servico varchar(500) not null,
	descricao varchar(1000),
	cidade varchar(20) not null,
	estado char(2) not null
);
	
	create table Planos (
	id_plano serial primary key,
	nome_plano varchar(50) not null,
	cobertura varchar(1000) not null,
	preco_mensal numeric(10,2),
	fk_pl_cliente int references Clientes(id_cliente)
);

	create table Pagamentos (
	id_pagamento serial primary key,
	data_compra timestamp not null,
	valor_total numeric(10,2) not null,
	forma_pagamento Formapg,
	desconto numeric(7,2),
	fk_pg_cliente int references Clientes(id_cliente),
	fk_pg_produto int references Produtos(id_produto),
	fk_pg_plano int references Planos(id_plano)
);


