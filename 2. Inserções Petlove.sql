-- Inserir dados reais ou parecidos para visualização:
insert into Clientes (nome, endereco, email, cpf, telefone, data_cadastro) values
('Maria Silva', 'Rua das Flores, 123', 'maria.silva@email.com', '12345678901', '21999992599', '10/01/2024'),
('João Souza', 'Av. Brasil, 456', 'joao.souza@email.com', '98765432100', '21988888888', '15/01/2024'),
('Ana Pereira', 'Rua das Palmeiras, 789', 'ana.pereira@email.com', '45678912300', '21977777777', '05/02/2024'),
('Carlos Mendes', 'Rua Central, 321', 'carlos.mendes@email.com', '32165498700', '21966666666', '20/02/2024'),
('Fernanda Costa', 'Av. Atlântica, 654', 'fernanda.costa@email.com', '74185296300', '21955555555', '01/03/2024'),
('Ricardo Lima', 'Rua das Acácias, 852', 'ricardo.lima@email.com', '85296374100', '21944444444', '15/03/2024'),
('Juliana Rocha', 'Rua das Oliveiras, 963', 'juliana.rocha@email.com', '96385274100', '21933333333', '02/04/2024'),
('Paulo Henrique', 'Av. Paulista, 159', 'paulo.henrique@email.com', '15975348600', '21922222222', '18/04/2024'),
('Beatriz Gomes', 'Rua das Hortênsias, 753', 'beatriz.gomes@email.com', '75395148600', '21911111111', '05/05/2024'),
('Lucas Almeida', 'Rua das Orquídeas, 951', 'lucas.almeida@email.com', '95175348600', '21900000000', '20/05/2024')
;

INSERT INTO Pets (nome_pet, especie, raca, data_nasc, fk_pet_cliente) VALUES
('Mingau', 'Gato', 'Siamês', '10/05/2020', 1),
('Rex', 'Cachorro', 'Vira-lata', '15/02/2019', 2), 
('Thor', 'Cachorro', 'Golden', '20/08/2021', 3), 
('Luna', 'Gato', 'Persa', '05/01/2022', 4), 
('Mel', 'Cachorro', 'Poodle', '30/11/2018', 5), 
('Simba', 'Gato', 'SRD', '12/03/2023', 1), 
('Bob', 'Cachorro', 'Bulldog', '22/07/2020', 7),
('Nina', 'Gato', 'Angorá', '18/09/2019', 9) 
;

insert into Produtos (nome_produto, resumo, descricao, categoria, estoque, preco) values
('Ração Royal Canin Premium Cat', 'Ração seca para gatos castrados', 'Fórmula com calorias moderadas e L-carnitina', 'Ração Gatos', 50, 120.00),
('Ração Golden Special Cães Adultos', 'Ração seca para cães adultos', 'Nutrição balanceada com proteínas de alta qualidade', 'Ração Cães', 80, 99.90),
('Brinquedo Bola Interativa', 'Bola com dispenser de petiscos', 'Estimula o exercício e reduz o estresse', 'Brinquedos', 100, 39.90),
('Shampoo Petlove Neutro', 'Shampoo para cães e gatos', 'Fórmula suave que não irrita a pele', 'Higiene', 60, 29.90),
('Coleira Antipulgas Seresto', 'Coleira para cães e gatos', 'Proteção contra pulgas e carrapatos por até 8 meses', 'Medicamentos', 40, 189.90),
('Areia Sanitária Granulada Petlove', 'Areia higiênica para gatos', 'Alta absorção e controle de odores', 'Higiene', 70, 49.90),
('Petisco Dental Pedigree Dentastix', 'Petisco funcional para cães', 'Auxilia na limpeza dos dentes e combate o tártaro', 'Petiscos', 120, 29.90),
('Casinha Petlove Confort', 'Casinha acolchoada para cães e gatos', 'Design confortável e lavável, ideal para descanso', 'Acessórios', 25, 159.90),
('Brinquedo Mordedor Ossinho', 'Mordedor resistente para cães', 'Ajuda na saúde bucal e reduz ansiedade', 'Brinquedos', 90, 24.90)
;

insert into Associados (nome_fantasia, servico, descricao, cidade, estado) values
('Clínica Amigo Bicho', 'Consultas veterinárias', 'Atendimento especializado em felinos e caninos', 'Petrópolis', 'RJ'),
('Hospital É o Bicho', 'Emergências e internações', 'Estrutura completa para cirurgias e internações', 'Rio de Janeiro', 'RJ'),
('PetCare Laboratório', 'Exames laboratoriais', 'Exames simples e complexos para pets', 'São Paulo', 'SP')
;

insert into Planos (nome_plano, cobertura, preco_mensal, fk_pl_cliente) values
('Petlove Leve', 'Consultas em horário normal, vacinas obrigatórias, microchipagem gratuita, clínico geral a domicílio, exames laboratoriais simples', 14.90, 1),
('Petlove Tranquilo', 'Consultas em horário normal, consultas em horário de plantão, vacinas obrigatórias, procedimentos clínicos, microchipagem gratuita, clínico geral a domicílio, exames laboratoriais simples, exames laboratoriais complexos, exames de imagem', 34.90, 2),
('Petlove Ideal', 'Consultas em horário normal, consultas em horário de plantão, vacinas obrigatórias, procedimentos clínicos, microchipagem gratuita, clínico geral a domicílio, exames laboratoriais simples, exames laboratoriais complexos, exames de imagem, especialistas, exames cardiológicos, cirurgias, anestesia inalatória, internação', 94.90, 9),
('Petlove Essencial', 'Consultas em horário normal, consultas em horário de plantão, vacinas obrigatórias, procedimentos clínicos, microchipagem gratuita, clínico geral a domicílio, exames laboratoriais simples, exames laboratoriais complexos, exames de imagem, especialistas, exames cardiológicos, cirurgias, anestesia inalatória, internação, fisioterapia e acupuntura, exames de alta complexidade, limpeza do tártaro', 204.90, 7)
;

INSERT INTO Pagamentos (data_compra, valor_total, forma_pagamento, desconto, fk_pg_cliente, fk_pg_produto, fk_pg_plano) values
('01/06/2024 10:00:00', 120.00, 'crédito', 0.00, 1, 1, NULL),  
('02/06/2024 14:30:00', 99.90, 'pix', 0.00, 2, 2, NULL),     
('03/06/2024 09:15:00', 39.90, 'débito à vista', 0.00, 3, 3, NULL), 
('04/06/2024 16:45:00', 189.90, 'crédito', 0.00, 5, 5, NULL),
('05/06/2024 11:20:00', 29.90, 'boleto', 0.00, 7, 7, NULL),    
('10/06/2024 08:00:00', 14.90, 'crédito', 0.00, 1, NULL, 1),  
('10/06/2024 08:05:00', 34.90, 'boleto', 0.00, 2, NULL, 2),
('12/06/2024 10:00:00', 204.90, 'pix', 0.00, 7, NULL, 4),
('15/06/2024 15:30:00', 94.90, 'crédito', 0.00, 9, NULL, 3)
;