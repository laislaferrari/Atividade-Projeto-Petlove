# Atividade-Projeto-Petlove
Este projeto simula petshop online, gerenciando desde o cadastro de clientes e seus pets até a venda de produtos e planos de saúde/veterinária. Site: [Petlove](https://www.petlove.com.br/) Nomes: Lais Ferrari, Elisa Kappaun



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
