
-- Pensar em quais automações o site tem e recriar elas com trigger;
--trigger para desconto com pagamento no pix:

create or replace function aplica_desconto_pix()
returns trigger as $$
begin
	if new.forma_pagamento = 'pix' then
	new.desconto := new.valor_total * 0.10;
    new.valor_total := new.valor_total - new.desconto;
	else
	new.desconto := 0.00;
	end if;
	return new;	
end;
$$ language plpgsql;

create or replace trigger trg_desconto_pix
before insert on PagameNtos
for each row
execute function aplica_desconto_pix();

--inserção de teste da triggers: 
insert into Pagamentos (data_compra, valor_total, forma_pagamento, fk_pg_cliente, fk_pg_produto) values
(current_timestamp, 120.00, 'pix', 1, 1);

--select para tirar a "prova real". Funcionando =)

select id_pagamento, valor_total, desconto, forma_pagamento
from Pagamentos
order by id_pagamento;


--Diminuir item do estoque após compra:
create or replace function atualiza_estoque()
returns trigger as $$
begin

   if new.fk_pg_produto is not null then
   update Produtos
   set estoque = estoque - 1
   where id_produto = new.fk_pg_produto;
   end if;
   return new;
end;
$$ language plpgsql;


create or replace trigger trg_atualiza_estoque
after insert on Pagamentos
for each row
execute function atualiza_estoque();

--teste de dimunir estoque:

insert into Produtos (nome_produto, estoque, preco) values ('produto de teste', 10, 100.00);


select * from pagamentos;

--inserção de 1 compra do produto teste:
insert into Pagamentos (fk_pg_produto, data_compra, valor_total) values (10, current_timestamp, 100.00);

--teste para verificar a diminuição do estoque:
select * from Produtos; --estoque baixou 1 item, funcionando corretamente!


--Impedir estoque negativo:

create or replace function valida_estoque()
returns trigger as $$
declare
   qtd int;
begin
   if new.fk_pg_produto is not null then
   select estoque into qtd from Produtos where id_produto = new.fk_pg_produto;
   if qtd <= 0 then
   raise exception 'Ops! Produto sem estoque disponível!';
   end if;
   end if;
   return new;
end;
$$ language plpgsql;

create or replace trigger trg_valida_estoque
before insert on Pagamentos
for each row
execute function valida_estoque();

--9 vendas no estoque de 9:
insert into Pagamentos (fk_pg_produto, data_compra, valor_total) values 
(10, current_timestamp, 100.00), (10, current_timestamp, 100.00), (10, current_timestamp, 100.00), (10, current_timestamp, 100.00), (10, current_timestamp, 100.00), (10, current_timestamp, 100.00), (10, current_timestamp, 100.00), (10, current_timestamp, 100.00), (10, current_timestamp, 100.00);

--mais uma venda no estoque de 0, suspense...:
insert into Pagamentos (fk_pg_produto, data_compra, valor_total) values 
(10, current_timestamp, 100.00);

-- funcionou! Mensagem: Ops! Produto sem estoque disponível!
