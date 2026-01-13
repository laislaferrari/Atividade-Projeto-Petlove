select * from clientes;
select * from Pets;
select * from Produtos;
select * from Associados;
select * from Planos;
select * from Pagamentos;

-- Criar as consultas que devolvam os dados que são mostrados no site;

-- Itens com a categoria medicamento:
select nome_produto, categoria, preco from produtos
where categoria = 'Medicamentos';

-- Todos os produtos vendidos (sem os planos), com preço e forma de pagamento:

select nome_produto, preco, forma_pagamento from produtos
join pagamentos on id_produto = fk_pg_produto;

--consulta para uso interno, Pessoas que contrataram os diferentes tipos de planos com o preço pago por mes e telefone para contato:
select nome, preco_mensal, telefone, nome_plano, cobertura from Clientes
join Planos on id_cliente = fk_pl_cliente;

--consulta para saber quantos pets cada cliente tem cadastrado no sistema:
select nome, count(nome_pet) as Quantidade_pet
from Clientes
join Pets on id_cliente = fk_pet_cliente 
group by nome;
