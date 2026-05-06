BEGIN;

-- ============================================================
-- 1. status_pedido (7 registros)
-- ============================================================
INSERT INTO status_pedido (id_status_pedido, situacao, descricao, ordem_fluxo, ativo) VALUES
(1, 'aguardando pagamento', 'Pedido aguardando confirmação de pagamento', 1, TRUE),
(2, 'pago', 'Pagamento confirmado, aguardando separação', 2, TRUE),
(3, 'em separacao', 'Pedido em separação no centro de distribuição', 3, TRUE),
(4, 'enviado', 'Pedido despachado para transportadora', 4, TRUE),
(5, 'entregue', 'Pedido entregue ao destinatário', 5, TRUE),
(6, 'cancelado', 'Pedido cancelado pelo cliente ou sistema', 6, TRUE),
(7, 'devolvido', 'Pedido devolvido após entrega', 7, TRUE)
ON CONFLICT (id_status_pedido) DO UPDATE SET
    situacao = EXCLUDED.situacao,
    descricao = EXCLUDED.descricao,
    ordem_fluxo = EXCLUDED.ordem_fluxo,
    ativo = EXCLUDED.ativo;

-- ============================================================
-- 2. categorias (10 registros)
-- ============================================================
INSERT INTO categorias (id_categoria, nome, descricao, status) VALUES
(1, 'Escrita', 'Canetas, lápis, lapiseiras, marcadores e borrachas', 'Disponível'),
(2, 'Papelaria', 'Papéis, cadernos, blocos, envelopes e cartolinas', 'Disponível'),
(3, 'Arquivo e Organização', 'Pastas, arquivos, organizadores e porta-documentos', 'Disponível'),
(4, 'Informática', 'Acessórios de informática, periféricos e cabos', 'Disponível'),
(5, 'Móveis para Escritório', 'Cadeiras, mesas, estantes e suportes', 'Disponível'),
(6, 'Limpeza e Higiene', 'Produtos de limpeza e higienização para escritório', 'Disponível'),
(7, 'Material Escolar', 'Mochilas, estojos, réguas e itens escolares', 'Disponível'),
(8, 'Embalagem e Expedição', 'Caixas, fitas adesivas, plástico bolha e etiquetas', 'Disponível'),
(9, 'Eletrônicos', 'Calculadoras, tablets, aparelhos telefônicos e acessórios', 'Disponível'),
(10, 'Decoração e Sinalização', 'Quadros, murais, placas e itens decorativos', 'Disponível')
ON CONFLICT (id_categoria) DO UPDATE SET
    nome = EXCLUDED.nome,
    descricao = EXCLUDED.descricao,
    status = EXCLUDED.status;

-- ============================================================
-- 3. forma_pagamento (4 registros)
-- ============================================================
INSERT INTO forma_pagamento (id_forma_pagamento, nome, descricao, ativo) VALUES
(1, 'Cartão de Crédito', 'Pagamento parcelado em até 12x', TRUE),
(2, 'PIX', 'Transferência instantânea 24h', TRUE),
(3, 'Boleto Bancário', 'Vencimento em 3 dias úteis', TRUE),
(4, 'Cartão de Débito', 'Débito em conta corrente', TRUE)
ON CONFLICT (id_forma_pagamento) DO UPDATE SET
    nome = EXCLUDED.nome,
    descricao = EXCLUDED.descricao,
    ativo = EXCLUDED.ativo;

-- ============================================================
-- 4. cliente (50 registros: 28 PF, 22 PJ)
-- ============================================================
INSERT INTO cliente (id_cliente, nome, razao_social, cpf, cnpj, email, tipo) VALUES
-- Pessoas Físicas (28)
(1, 'Ana Clara Mendes', NULL, '10987654321', NULL, 'anaclara.mendes@email.com.br', 'PF'),
(2, 'Bruno Costa Souza', NULL, '21987654322', NULL, 'bruno.souza@email.com.br', 'PF'),
(3, 'Camila Rocha Lima', NULL, '32987654323', NULL, 'camila.lima@email.com.br', 'PF'),
(4, 'Diego Ferreira Santos', NULL, '43987654324', NULL, 'diego.santos@email.com.br', 'PF'),
(5, 'Elaine Barbosa Dias', NULL, '54987654325', NULL, 'elaine.dias@email.com.br', 'PF'),
(6, 'Fábio Nogueira Alves', NULL, '65987654326', NULL, 'fabio.alves@email.com.br', 'PF'),
(7, 'Gabriela Teixeira Martins', NULL, '76987654327', NULL, 'gabriela.martins@email.com.br', 'PF'),
(8, 'Henrique Oliveira Pinto', NULL, '87987654328', NULL, 'henrique.pinto@email.com.br', 'PF'),
(9, 'Isabela Cardoso Ramos', NULL, '98987654329', NULL, 'isabela.ramos@email.com.br', 'PF'),
(10, 'João Pedro Azevedo', NULL, '10187654330', NULL, 'joaopedro.azevedo@email.com.br', 'PF'),
(11, 'Karina Monteiro Lopes', NULL, '11287654331', NULL, 'karina.lopes@email.com.br', 'PF'),
(12, 'Lucas Andrade Vieira', NULL, '12387654332', NULL, 'lucas.vieira@email.com.br', 'PF'),
(13, 'Mariana Duarte Castro', NULL, '13487654333', NULL, 'mariana.castro@email.com.br', 'PF'),
(14, 'Nelson Freitas Gomes', NULL, '14587654334', NULL, 'nelson.gomes@email.com.br', 'PF'),
(15, 'Olívia Correia Melo', NULL, '15687654335', NULL, 'olivia.melo@email.com.br', 'PF'),
(16, 'Pedro Henrique Tavares', NULL, '16787654336', NULL, 'pedro.tavares@email.com.br', 'PF'),
(17, 'Raquel Fernandes Neves', NULL, '17887654337', NULL, 'raquel.neves@email.com.br', 'PF'),
(18, 'Sérgio Martins Coelho', NULL, '18987654338', NULL, 'sergio.coelho@email.com.br', 'PF'),
(19, 'Tatiane Ribeiro Cunha', NULL, '19087654339', NULL, 'tatiane.cunha@email.com.br', 'PF'),
(20, 'Ubirajara Santana Peixoto', NULL, '20187654340', NULL, 'ubirajara.peixoto@email.com.br', 'PF'),
(21, 'Valéria Xavier Farias', NULL, '21287654341', NULL, 'valeria.farias@email.com.br', 'PF'),
(22, 'Wilson Moura Campos', NULL, '22387654342', NULL, 'wilson.campos@email.com.br', 'PF'),
(23, 'Yasmin Araújo Barros', NULL, '23487654343', NULL, 'yasmin.barros@email.com.br', 'PF'),
(24, 'Zélia Borges Marques', NULL, '24587654344', NULL, 'zelia.marques@email.com.br', 'PF'),
(25, 'André Luiz Silveira', NULL, '25687654345', NULL, 'andre.silveira@email.com.br', 'PF'),
(26, 'Beatriz Prado Nunes', NULL, '26787654346', NULL, 'beatriz.nunes@email.com.br', 'PF'),
(27, 'César Augusto Reis', NULL, '27887654347', NULL, 'cesar.reis@email.com.br', 'PF'),
(28, 'Daniela Moreira Leão', NULL, '28987654348', NULL, 'daniela.leao@email.com.br', 'PF'),
-- Pessoas Jurídicas (22)
(29, 'PapelMundo Ltda', 'PapelMundo Comércio de Papelaria Ltda', NULL, '11222333000181', 'contato@papelmundo.com.br', 'PJ'),
(30, 'OfficeTech SA', 'OfficeTech Soluções de Escritório SA', NULL, '22333444000192', 'vendas@officetech.com.br', 'PJ'),
(31, 'CleanWork ME', 'CleanWork Materiais de Limpeza ME', NULL, '33444555000103', 'sac@cleanwork.com.br', 'PJ'),
(32, 'Cia do Caderno', 'Cia do Caderno Livraria e Papelaria Ltda', NULL, '44555666000114', 'comercial@ciadocaderno.com.br', 'PJ'),
(33, 'TechDesk Comércio', 'TechDesk Informática e Móveis Ltda', NULL, '55666777000125', 'admin@techdesk.com.br', 'PJ'),
(34, 'Escritório Moderno', 'Escritório Moderno Artigos de Papelaria Ltda', NULL, '66777888000136', 'financeiro@escritoriomoderno.com.br', 'PJ'),
(35, 'Distribuidora Rápida', 'Distribuidora Rápida de Papéis Ltda', NULL, '77888999000147', 'distrib@rapida.com.br', 'PJ'),
(36, 'Casa do Office', 'Casa do Office Comércio de Móveis Ltda', NULL, '88999000158', 'casa@officemoveis.com.br', 'PJ'),
(37, 'Premium Paper', 'Premium Paper Importação e Exportação Ltda', NULL, '99000111269', 'premium@paper.com.br', 'PJ'),
(38, 'AllPrint Eireli', 'AllPrint Serviços de Impressão Eireli', NULL, '10111222370', 'allprint@print.com.br', 'PJ'),
(39, 'MaxWork Comércio', 'MaxWork Materiais de Escritório Ltda', NULL, '11222333481', 'max@maxwork.com.br', 'PJ'),
(40, 'Office Prime', 'Office Prime Artigos de Papelaria Ltda', NULL, '12333444592', 'prime@officeprime.com.br', 'PJ'),
(41, 'EcoOffice', 'EcoOffice Produtos Ecológicos Ltda', NULL, '13444555603', 'eco@ecoffice.com.br', 'PJ'),
(42, 'Universo Escolar', 'Universo Escolar Comércio de Livros e Papéis Ltda', NULL, '14555666714', 'universo@escolar.com.br', 'PJ'),
(43, 'Sigma Papéis', 'Sigma Indústria e Comércio de Papéis Ltda', NULL, '15666777825', 'sigma@sigmapapeis.com.br', 'PJ'),
(44, 'Delta Móveis', 'Delta Indústria de Móveis para Escritório Ltda', NULL, '16777888936', 'delta@moveis.com.br', 'PJ'),
(45, 'Omega Logística', 'Omega Logística e Transportes Ltda', NULL, '17888999047', 'omega@logistica.com.br', 'PJ'),
(46, 'Gama Tecnologia', 'Gama Tecnologia da Informação Ltda', NULL, '18999000158', 'gama@tecnologia.com.br', 'PJ'),
(47, 'Beta Papéis', 'Beta Papéis e Embalagens Ltda', NULL, '19000111269', 'beta@papéis.com.br', 'PJ'),
(48, 'Zeta Livros', 'Zeta Livraria e Papelaria Ltda', NULL, '20111222370', 'zeta@livros.com.br', 'PJ'),
(49, 'Kappa Informática', 'Kappa Soluções em Informática Ltda', NULL, '21222333481', 'kappa@informatica.com.br', 'PJ'),
(50, 'Lambda Office', 'Lambda Comércio de Artigos de Escritório Ltda', NULL, '22333444592', 'lambda@office.com.br', 'PJ')
ON CONFLICT (id_cliente) DO UPDATE SET
    nome = EXCLUDED.nome,
    razao_social = EXCLUDED.razao_social,
    cpf = EXCLUDED.cpf,
    cnpj = EXCLUDED.cnpj,
    email = EXCLUDED.email,
    tipo = EXCLUDED.tipo;

-- ============================================================
-- 5. endereco (55 registros: 1 principal por cliente + 5 adicionais para PJ)
-- ============================================================
INSERT INTO endereco (id_endereco, id_cliente, cep, logradouro, numero, complemento, bairro, cidade, estado, pais, tipo_endereco, principal, status) VALUES
-- Endereços PF (28 principais)
(1, 1, '01310-100', 'Rua Augusta', '1500', 'Apto 101', 'Consolação', 'São Paulo', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(2, 2, '02041-001', 'Rua Voluntários da Pátria', '2500', 'Casa', 'Santana', 'São Paulo', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(3, 3, '03125-000', 'Rua da Mooca', '320', 'Apto 45', 'Mooca', 'São Paulo', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(4, 4, '04020-002', 'Avenida Paulista', '1000', 'Apto 302', 'Bela Vista', 'São Paulo', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(5, 5, '05015-000', 'Rua Cardeal Arcoverde', '850', 'Casa 2', 'Pinheiros', 'São Paulo', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(6, 6, '06400-000', 'Alameda Rio Negro', '500', 'Bloco B Apto 1104', 'Alphaville', 'Barueri', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(7, 7, '07095-010', 'Rua Guarulhos', '120', 'Sobrado', 'Centro', 'Guarulhos', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(8, 8, '08110-000', 'Rua Itaquera', '75', 'Casa', 'Itaquera', 'São Paulo', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(9, 9, '09015-010', 'Avenida Goiás', '2300', 'Apto 504', 'Centro', 'São Caetano do Sul', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(10, 10, '09930-000', 'Rua das Flores', '400', 'Casa', 'Centro', 'Diadema', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(11, 11, '11025-001', 'Rua João Pessoa', '550', 'Apto 22', 'Centro', 'Santos', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(12, 12, '12010-000', 'Avenida 9 de Julho', '1200', 'Apto 73', 'Jardim Paulista', 'Taubaté', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(13, 13, '13015-000', 'Rua Barão de Jaguara', '300', 'Casa', 'Centro', 'Campinas', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(14, 14, '14020-000', 'Avenida Independência', '750', 'Apto 15', 'Alto da Boa Vista', 'Ribeirão Preto', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(15, 15, '15050-000', 'Rua Silva Jardim', '180', 'Casa', 'Boa Vista', 'São José do Rio Preto', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(16, 16, '16015-000', 'Rua Cussy Júnior', '90', 'Apto 301', 'Centro', 'Araçatuba', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(17, 17, '17020-000', 'Praça da Sé', '45', 'Apto 801', 'Sé', 'São Paulo', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(18, 18, '18035-000', 'Rua XV de Novembro', '200', 'Conj 33', 'Centro', 'Sorocaba', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(19, 19, '19010-010', 'Avenida Brasil', '1200', 'Casa', 'Vila Brasil', 'Presidente Prudente', 'SP', 'Brasil', 'residencial', TRUE, TRUE),
(20, 20, '20030-000', 'Rua do Ouvidor', '55', 'Apto 401', 'Centro', 'Rio de Janeiro', 'RJ', 'Brasil', 'residencial', TRUE, TRUE),
(21, 21, '30130-000', 'Avenida Afonso Pena', '700', 'Apto 1001', 'Centro', 'Belo Horizonte', 'MG', 'Brasil', 'residencial', TRUE, TRUE),
(22, 22, '40020-000', 'Rua Chile', '30', 'Casa', 'Centro', 'Salvador', 'BA', 'Brasil', 'residencial', TRUE, TRUE),
(23, 23, '50030-000', 'Avenida Conde da Boa Vista', '500', 'Apto 502', 'Boa Vista', 'Recife', 'PE', 'Brasil', 'residencial', TRUE, TRUE),
(24, 24, '60060-000', 'Rua Barão do Rio Branco', '250', 'Casa', 'Centro', 'Fortaleza', 'CE', 'Brasil', 'residencial', TRUE, TRUE),
(25, 25, '70040-000', 'Avenida Goiás', '1000', 'Apto 303', 'Setor Central', 'Goiânia', 'GO', 'Brasil', 'residencial', TRUE, TRUE),
(26, 26, '80010-000', 'Rua XV de Novembro', '350', 'Casa', 'Centro', 'Curitiba', 'PR', 'Brasil', 'residencial', TRUE, TRUE),
(27, 27, '88015-000', 'Avenida Beira Mar Norte', '200', 'Apto 1201', 'Centro', 'Florianópolis', 'SC', 'Brasil', 'residencial', TRUE, TRUE),
(28, 28, '90010-000', 'Rua dos Andradas', '150', 'Casa', 'Centro', 'Porto Alegre', 'RS', 'Brasil', 'residencial', TRUE, TRUE),
-- Endereços PJ (22 principais + 5 adicionais)
(29, 29, '04538-132', 'Avenida Engenheiro Luiz Carlos Berrini', '1600', 'Torre Norte Sala 1101', 'Brooklin', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(30, 30, '04551-060', 'Rua Gomes de Carvalho', '1700', 'Sala 170', 'Vila Olímpia', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(31, 31, '04717-002', 'Avenida das Nações Unidas', '1800', 'Galpão 3', 'Santo Amaro', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(32, 32, '01311-300', 'Rua Augusta', '1900', 'Loja 19', 'Cerqueira César', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(33, 33, '01310-100', 'Avenida Paulista', '2001', 'Conj 2001', 'Bela Vista', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(34, 34, '04530-010', 'Rua Bandeira Paulista', '210', 'Sala 21', 'Itaim Bibi', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(35, 35, '01502-000', 'Avenida do Estado', '2200', 'Barracão 2', 'Cambuci', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(36, 36, '03123-000', 'Rua da Mooca', '230', 'Galpão', 'Mooca', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(37, 37, '04460-000', 'Avenida Interlagos', '2400', 'Sala 240', 'Interlagos', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(38, 38, '01205-000', 'Rua Santa Ifigênia', '250', 'Loja 25', 'Santa Ifigênia', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(39, 39, '01012-000', 'Rua 25 de Março', '260', 'Box 26', 'Centro', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(40, 40, '01255-000', 'Avenida Dr. Arnaldo', '270', 'Sala 27', 'Sumaré', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(41, 41, '04530-001', 'Rua Clodomiro Amazonas', '280', 'Conj 28', 'Vila Nova Conceição', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(42, 42, '01045-010', 'Avenida São João', '2900', '15º andar', 'Centro', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(43, 43, '01310-200', 'Rua da Consolação', '3000', 'Galeria Comercial', 'Consolação', 'São Paulo', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(44, 44, '06400-001', 'Alameda Mamoré', '350', 'Sala 12', 'Alphaville', 'Barueri', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(45, 45, '13050-000', 'Avenida Francisco Glicério', '1200', 'Galpão D', 'Centro', 'Campinas', 'SP', 'Brasil', 'comercial', TRUE, TRUE),
(46, 46, '20040-000', 'Rua da Quitanda', '80', 'Sala 501', 'Centro', 'Rio de Janeiro', 'RJ', 'Brasil', 'comercial', TRUE, TRUE),
(47, 47, '30120-000', 'Avenida Amazonas', '400', 'Loja 2', 'Centro', 'Belo Horizonte', 'MG', 'Brasil', 'comercial', TRUE, TRUE),
(48, 48, '80020-000', 'Rua Marechal Deodoro', '500', 'Conj 1001', 'Centro', 'Curitiba', 'PR', 'Brasil', 'comercial', TRUE, TRUE),
(49, 49, '88010-000', 'Rua Felipe Schmidt', '320', 'Sala 703', 'Centro', 'Florianópolis', 'SC', 'Brasil', 'comercial', TRUE, TRUE),
(50, 50, '90020-000', 'Rua Voluntários da Pátria', '250', 'Loja 3', 'Centro', 'Porto Alegre', 'RS', 'Brasil', 'comercial', TRUE, TRUE),
-- Endereços adicionais para PJ (5 registros: 29, 30, 33, 35, 45)
(51, 29, '06400-002', 'Alameda Araguaia', '100', 'Galpão 1', 'Alphaville', 'Barueri', 'SP', 'Brasil', 'entrega', FALSE, TRUE),
(52, 30, '04538-133', 'Avenida Engenheiro Luiz Carlos Berrini', '1601', 'Torre Sul Sala 801', 'Brooklin', 'São Paulo', 'SP', 'Brasil', 'entrega', FALSE, TRUE),
(53, 33, '01310-101', 'Avenida Paulista', '2002', 'Sala 101', 'Bela Vista', 'São Paulo', 'SP', 'Brasil', 'entrega', FALSE, TRUE),
(54, 35, '01502-001', 'Avenida do Estado', '2201', 'Depósito B', 'Cambuci', 'São Paulo', 'SP', 'Brasil', 'entrega', FALSE, TRUE),
(55, 45, '13051-000', 'Rua Doutor Quirino', '600', 'Centro de Distribuição', 'Centro', 'Campinas', 'SP', 'Brasil', 'entrega', FALSE, TRUE)
ON CONFLICT (id_endereco) DO UPDATE SET
    id_cliente = EXCLUDED.id_cliente,
    cep = EXCLUDED.cep,
    logradouro = EXCLUDED.logradouro,
    numero = EXCLUDED.numero,
    complemento = EXCLUDED.complemento,
    bairro = EXCLUDED.bairro,
    cidade = EXCLUDED.cidade,
    estado = EXCLUDED.estado,
    pais = EXCLUDED.pais,
    tipo_endereco = EXCLUDED.tipo_endereco,
    principal = EXCLUDED.principal,
    status = EXCLUDED.status;

-- ============================================================
-- 6. cupons (12 registros)
-- ============================================================
INSERT INTO cupons (id_cupom, tipo_desconto, valor_desconto, data_validade, uso_maximo, contagem_usos, ativo, criado_em, atualizado_em) VALUES
('BEMVINDO10', 'percentual', 10.00, '2026-06-30', 50, 12, TRUE, '2026-04-01 08:00:00', '2026-04-20 10:00:00'),
('FIXO15', 'valor_fixo', 15.00, '2026-05-15', 20, 8, TRUE, '2026-04-01 08:00:00', '2026-04-18 14:00:00'),
('PRIMEIRA20', 'percentual', 20.00, '2026-04-30', 100, 45, FALSE, '2026-04-01 08:00:00', '2026-04-25 09:00:00'),
('FRETE5', 'valor_fixo', 5.00, '2026-12-31', 500, 67, TRUE, '2026-04-01 08:00:00', '2026-04-28 16:00:00'),
('VOLTA15', 'percentual', 15.00, '2026-05-20', 30, 22, TRUE, '2026-04-05 10:00:00', '2026-04-22 11:00:00'),
('MEGA25', 'valor_fixo', 25.00, '2026-04-20', 10, 10, FALSE, '2026-04-05 10:00:00', '2026-04-19 18:00:00'),
('SOCIO5', 'percentual', 5.00, '2026-12-31', 200, 89, TRUE, '2026-04-10 09:00:00', '2026-04-30 08:00:00'),
('KIT30', 'valor_fixo', 30.00, '2026-06-15', 15, 7, TRUE, '2026-04-10 09:00:00', '2026-04-25 12:00:00'),
('ANIVERSARIO', 'percentual', 12.00, '2026-05-01', 25, 25, FALSE, '2026-04-15 14:00:00', '2026-04-30 20:00:00'),
('ESCOLA10', 'valor_fixo', 10.00, '2026-12-31', 50, 15, TRUE, '2026-04-15 14:00:00', '2026-04-29 12:00:00'),
('FERIAS20', 'percentual', 20.00, '2026-07-31', 40, 3, TRUE, '2026-04-20 11:00:00', '2026-04-28 15:00:00'),
('ESTOQUE0', 'valor_fixo', 50.00, '2026-04-25', 5, 5, FALSE, '2026-04-20 11:00:00', '2026-04-25 10:00:00')
ON CONFLICT (id_cupom) DO UPDATE SET
    tipo_desconto = EXCLUDED.tipo_desconto,
    valor_desconto = EXCLUDED.valor_desconto,
    data_validade = EXCLUDED.data_validade,
    uso_maximo = EXCLUDED.uso_maximo,
    contagem_usos = EXCLUDED.contagem_usos,
    ativo = EXCLUDED.ativo,
    criado_em = EXCLUDED.criado_em,
    atualizado_em = EXCLUDED.atualizado_em;

-- ============================================================
-- 7. produtos (70 registros)
-- ============================================================
INSERT INTO produtos (id_produto, nome, descricao, preco, quantidade_estoque, status, id_categoria, data_cadastro) VALUES
-- Categoria 1: Escrita (8)
(1, 'Caneta Esferográfica Azul BIC', 'Caixa com 50 unidades, ponta média 1.0mm', 45.00, 120, 'ativo', 1, '2026-03-01 08:00:00'),
(2, 'Caneta Esferográfica Preta BIC', 'Caixa com 50 unidades, ponta fina 0.8mm', 45.00, 95, 'ativo', 1, '2026-03-01 08:00:00'),
(3, 'Lápis Preto HB nº2 Faber-Castell', 'Caixa com 144 unidades', 72.00, 60, 'ativo', 1, '2026-03-01 08:00:00'),
(4, 'Marca-texto Amarelo Stabilo', 'Caixa com 12 unidades fluorescente', 38.40, 45, 'ativo', 1, '2026-03-01 08:00:00'),
(5, 'Borracha Branca Mercur', 'Caixa com 60 unidades', 30.00, 80, 'ativo', 1, '2026-03-01 08:00:00'),
(6, 'Caneta Hidrográfica 12 Cores', 'Estojo com 12 canetas laváveis', 15.00, 35, 'ativo', 1, '2026-03-01 08:00:00'),
(7, 'Lapiseira Técnica 0.7mm Pentel', 'Lapiseira profissional com grip emborrachado', 12.50, 25, 'ativo', 1, '2026-03-01 08:00:00'),
(8, 'Grafite 0.7mm 2B 12 unidades', 'Refil de grafite para lapiseira', 6.00, 40, 'ativo', 1, '2026-03-01 08:00:00'),
-- Categoria 2: Papelaria (8)
(9, 'Resma Papel A4 Chamex 500fl', 'Papel sulfite branco 75g/m²', 28.00, 200, 'ativo', 2, '2026-03-01 08:00:00'),
(10, 'Resma Papel A4 Reciclado 500fl', 'Papel sulfite reciclado 75g/m²', 32.00, 50, 'ativo', 2, '2026-03-01 08:00:00'),
(11, 'Caderno Universitário 200fl Capa Dura', 'Caderno espiral 21x28cm', 22.00, 70, 'ativo', 2, '2026-03-01 08:00:00'),
(12, 'Bloco de Notas Adesivas 76x76mm', 'Post-it colorido 100 folhas', 7.50, 110, 'ativo', 2, '2026-03-01 08:00:00'),
(13, 'Envelope Pardo A4 Pacote 100un', 'Envelope kraft 229x324mm', 18.00, 30, 'ativo', 2, '2026-03-01 08:00:00'),
(14, 'Papel Cartão A4 Colorido 20fl', 'Papel cartão 180g/m² sortido', 12.00, 25, 'ativo', 2, '2026-03-01 08:00:00'),
(15, 'Caderno de Desenho A3 48fl', 'Caderno para desenho e sketch', 28.00, 15, 'ativo', 2, '2026-03-01 08:00:00'),
(16, 'Papel Fotográfico A4 20fl Glossy', 'Papel fotográfico brilhante 180g', 35.00, 8, 'ativo', 2, '2026-03-01 08:00:00'),
-- Categoria 3: Arquivo e Organização (8)
(17, 'Pasta Catálogo 50 Plásticos', 'Pasta para documentos A4 preta', 25.00, 40, 'ativo', 3, '2026-03-01 08:00:00'),
(18, 'Caixa Arquivo Papelão 10un', 'Caixa para arquivo morto', 42.00, 20, 'ativo', 3, '2026-03-01 08:00:00'),
(19, 'Organizador de Mesa 3 Andares Acrílico', 'Organizador transparente', 55.00, 18, 'ativo', 3, '2026-03-01 08:00:00'),
(20, 'Caixa Organizadora Plástica 30L', 'Caixa transparente com tampa', 38.00, 35, 'ativo', 3, '2026-03-01 08:00:00'),
(21, 'Porta Documentos 12 Divisórias', 'Porta documentos expansível Sanfonado', 32.00, 22, 'ativo', 3, '2026-03-01 08:00:00'),
(22, 'Pasta Suspensa 50un', 'Pastas suspensas marmorizada', 48.00, 28, 'ativo', 3, '2026-03-01 08:00:00'),
(23, 'Grampeador de Mesa Metálico', 'Grampeador capacidade 25 folhas', 22.00, 52, 'ativo', 3, '2026-03-01 08:00:00'),
(24, 'Perfurador de Papel 2 Furos', 'Perfurador metálico 30 folhas', 35.00, 15, 'ativo', 3, '2026-03-01 08:00:00'),
-- Categoria 4: Informática (8)
(25, 'Mouse Sem Fio 2.4GHz', 'Mouse óptico 1600DPI USB', 65.00, 42, 'ativo', 4, '2026-03-05 09:00:00'),
(26, 'Teclado Slim USB ABNT2', 'Teclado padrão brasileiro', 49.00, 38, 'ativo', 4, '2026-03-05 09:00:00'),
(27, 'Pen Drive 32GB USB 3.0', 'Memória flash velocidade 100MB/s', 42.00, 55, 'ativo', 4, '2026-03-05 09:00:00'),
(28, 'Adaptador USB-C para HDMI 4K', 'Adaptador compatível com MacBook e notebook', 78.00, 20, 'ativo', 4, '2026-03-05 09:00:00'),
(29, 'Headset USB com Microfone', 'Fone de ouvido profissional', 95.00, 12, 'ativo', 4, '2026-03-05 09:00:00'),
(30, 'Webcam Full HD 1080p Autofoco', 'Webcam com microfone integrado', 145.00, 7, 'ativo', 4, '2026-03-05 09:00:00'),
(31, 'Hub USB 3.0 4 Portas', 'Hub compacto para notebook', 32.00, 65, 'ativo', 4, '2026-03-05 09:00:00'),
(32, 'Cabo HDMI 2.1 3 metros', 'Cabo de alta velocidade 48Gbps', 55.00, 48, 'ativo', 4, '2026-03-05 09:00:00'),
-- Categoria 5: Móveis para Escritório (8)
(33, 'Cadeira de Escritório Giratória Simples', 'Cadeira com encosto médio e braços fixos', 320.00, 10, 'ativo', 5, '2026-03-10 10:00:00'),
(34, 'Cadeira Presidente Couro', 'Cadeira giratória com encosto alto reclinável', 890.00, 5, 'ativo', 5, '2026-03-10 10:00:00'),
(35, 'Mesa Escritório Reta 120cm', 'Mesa MDP com pés metálicos', 220.00, 14, 'ativo', 5, '2026-03-10 10:00:00'),
(36, 'Mesa de Canto L 150cm', 'Mesa em L para computador', 450.00, 6, 'ativo', 5, '2026-03-10 10:00:00'),
(37, 'Estante de Aço 5 Prateleiras', 'Estante desmontável carga 80kg/prateleira', 380.00, 8, 'ativo', 5, '2026-03-10 10:00:00'),
(38, 'Armário de Aço 2 Portas', 'Armário para escritório 1,80m', 680.00, 3, 'ativo', 5, '2026-03-10 10:00:00'),
(39, 'Suporte Articulado para Monitor', 'Braço articulado para tela até 32"', 110.00, 18, 'ativo', 5, '2026-03-10 10:00:00'),
(40, 'Luminária de Mesa LED Articulada', 'Luminária com braço flexível e 3 temperaturas', 85.00, 22, 'ativo', 5, '2026-03-10 10:00:00'),
-- Categoria 6: Limpeza e Higiene (8)
(41, 'Desinfetante Multiuso 5L', 'Concentrado para limpeza geral', 22.00, 55, 'ativo', 6, '2026-03-15 08:00:00'),
(42, 'Álcool em Gel 70% 500ml', 'Álcool gel antisséptico', 8.50, 90, 'ativo', 6, '2026-03-15 08:00:00'),
(43, 'Detergente Líquido Neutro 5L', 'Detergente para superfícies', 15.00, 40, 'ativo', 6, '2026-03-15 08:00:00'),
(44, 'Limpador Multiuso Spray 500ml', 'Limpa vidros e superfícies', 12.00, 65, 'ativo', 6, '2026-03-15 08:00:00'),
(45, 'Sabonete Líquido Erva Doce 1L', 'Sabonete para dispensers', 18.00, 75, 'ativo', 6, '2026-03-15 08:00:00'),
(46, 'Papel Toalha Interfolhado Pacote', 'Pacote com 1000 folhas', 28.00, 32, 'ativo', 6, '2026-03-15 08:00:00'),
(47, 'Saco de Lixo 100L 50un', 'Saco reforçado para escritório', 35.00, 28, 'ativo', 6, '2026-03-15 08:00:00'),
(48, 'Desodorizador de Ambientes Spray', 'Aromatizante 400ml lavanda', 14.00, 48, 'ativo', 6, '2026-03-15 08:00:00'),
-- Categoria 7: Material Escolar (7)
(49, 'Mochila Executiva 15.6"', 'Mochila para notebook com USB', 180.00, 12, 'ativo', 7, '2026-03-20 09:00:00'),
(50, 'Estojo Universitário Grande', 'Estojo com divisórias', 25.00, 30, 'ativo', 7, '2026-03-20 09:00:00'),
(51, 'Régua Acrílica 30cm', 'Régua transparente', 5.00, 120, 'ativo', 7, '2026-03-20 09:00:00'),
(52, 'Tesoura Escolar Aço Inox', 'Tesoura ponta arredondada', 8.00, 85, 'ativo', 7, '2026-03-20 09:00:00'),
(53, 'Cola Líquida Branca 90g', 'Cola escolar lavável', 4.50, 100, 'ativo', 7, '2026-03-20 09:00:00'),
(54, 'Compasso Técnico', 'Compasso profissional com grafite', 18.00, 22, 'ativo', 7, '2026-03-20 09:00:00'),
(55, 'Pincel Atômico 12 Cores', 'Canetas marcadoras coloridas', 20.00, 38, 'ativo', 7, '2026-03-20 09:00:00'),
-- Categoria 8: Embalagem e Expedição (6)
(56, 'Caixa Papelão 30x30x30cm 20un', 'Caixa para envio', 40.00, 25, 'ativo', 8, '2026-03-22 10:00:00'),
(57, 'Fita Adesiva Transparente 45m', 'Fita para empacotamento', 6.00, 140, 'ativo', 8, '2026-03-22 10:00:00'),
(58, 'Plástico Bolha 50cm x 100m', 'Rolo de plástico bolha', 90.00, 10, 'ativo', 8, '2026-03-22 10:00:00'),
(59, 'Etiqueta Adesiva 50x30mm 500un', 'Etiqueta branca para remetente', 22.00, 55, 'ativo', 8, '2026-03-22 10:00:00'),
(60, 'Envelope Plástico Sedex', 'Envelope para Sedex tamanho 3', 3.50, 200, 'ativo', 8, '2026-03-22 10:00:00'),
(61, 'Lacre de Segurança 100un', 'Lacre plástico numerado', 45.00, 18, 'ativo', 8, '2026-03-22 10:00:00'),
-- Categoria 9: Eletrônicos (5)
(62, 'Calculadora Científica', 'Calculadora 240 funções', 65.00, 14, 'ativo', 9, '2026-03-25 08:00:00'),
(63, 'Tablet 10" 64GB WiFi', 'Tablet para apresentações', 750.00, 4, 'ativo', 9, '2026-03-25 08:00:00'),
(64, 'Aparelho Telefônico VoIP', 'Telefone IP para escritório', 280.00, 9, 'ativo', 9, '2026-03-25 08:00:00'),
(65, 'Carregador USB-C 65W', 'Carregador rápido GaN', 95.00, 20, 'ativo', 9, '2026-03-25 08:00:00'),
(66, 'Roteador WiFi 6 Dual Band', 'Roteador 3000Mbps', 380.00, 7, 'ativo', 9, '2026-03-25 08:00:00'),
-- Categoria 10: Decoração e Sinalização (4)
(67, 'Quadro Branco Magnético 120x90cm', 'Quadro para escritório com moldura', 180.00, 6, 'ativo', 10, '2026-03-28 09:00:00'),
(68, 'Mural de Cortiça 90x60cm', 'Mural para avisos', 65.00, 11, 'ativo', 10, '2026-03-28 09:00:00'),
(69, 'Placa de Sinalização PVC', 'Placa "Saída" 30x20cm', 28.00, 34, 'ativo', 10, '2026-03-28 09:00:00'),
(70, 'Porta-retrato A4 Acrílico', 'Display de mesa para avisos', 42.00, 16, 'ativo', 10, '2026-03-28 09:00:00')
ON CONFLICT (id_produto) DO UPDATE SET
    nome = EXCLUDED.nome,
    descricao = EXCLUDED.descricao,
    preco = EXCLUDED.preco,
    quantidade_estoque = EXCLUDED.quantidade_estoque,
    status = EXCLUDED.status,
    id_categoria = EXCLUDED.id_categoria,
    data_cadastro = EXCLUDED.data_cadastro;

-- ============================================================
-- 8. estoque (70 registros, um por produto)
-- ============================================================
INSERT INTO estoque (id_estoque, id_produto, quantidade_disponivel, quantidade_reservada, quantidade_minima) VALUES
(1, 1, 120, 5, 20),
(2, 2, 95, 8, 20),
(3, 3, 60, 3, 10),
(4, 4, 45, 2, 10),
(5, 5, 80, 0, 15),
(6, 6, 35, 4, 10),
(7, 7, 25, 1, 5),
(8, 8, 40, 0, 5),
(9, 9, 200, 12, 30),
(10, 10, 50, 2, 10),
(11, 11, 70, 5, 15),
(12, 12, 110, 3, 20),
(13, 13, 30, 1, 5),
(14, 14, 25, 0, 5),
(15, 15, 15, 2, 3),
(16, 16, 8, 1, 5),
(17, 17, 40, 0, 8),
(18, 18, 20, 2, 5),
(19, 19, 18, 3, 5),
(20, 20, 35, 0, 8),
(21, 21, 22, 1, 5),
(22, 22, 28, 0, 5),
(23, 23, 52, 0, 10),
(24, 24, 15, 0, 5),
(25, 25, 42, 2, 10),
(26, 26, 38, 1, 8),
(27, 27, 55, 0, 10),
(28, 28, 20, 0, 5),
(29, 29, 12, 0, 5),
(30, 30, 7, 1, 5),
(31, 31, 65, 0, 10),
(32, 32, 48, 0, 8),
(33, 33, 10, 0, 3),
(34, 34, 5, 1, 2),
(35, 35, 14, 0, 3),
(36, 36, 6, 0, 2),
(37, 37, 8, 0, 2),
(38, 38, 3, 0, 2),
(39, 39, 18, 0, 5),
(40, 40, 22, 0, 5),
(41, 41, 55, 0, 10),
(42, 42, 90, 0, 20),
(43, 43, 40, 0, 10),
(44, 44, 65, 0, 10),
(45, 45, 75, 0, 15),
(46, 46, 32, 0, 8),
(47, 47, 28, 0, 8),
(48, 48, 48, 0, 10),
(49, 49, 12, 0, 3),
(50, 50, 30, 0, 5),
(51, 51, 120, 0, 20),
(52, 52, 85, 0, 15),
(53, 53, 100, 0, 20),
(54, 54, 22, 0, 5),
(55, 55, 38, 0, 8),
(56, 56, 25, 0, 5),
(57, 57, 140, 0, 20),
(58, 58, 10, 0, 3),
(59, 59, 55, 0, 10),
(60, 60, 200, 0, 30),
(61, 61, 18, 0, 5),
(62, 62, 14, 0, 3),
(63, 63, 4, 0, 2),
(64, 64, 9, 0, 2),
(65, 65, 20, 0, 5),
(66, 66, 7, 0, 2),
(67, 67, 6, 0, 2),
(68, 68, 11, 0, 3),
(69, 69, 34, 0, 8),
(70, 70, 16, 0, 5)
ON CONFLICT (id_estoque) DO UPDATE SET
    id_produto = EXCLUDED.id_produto,
    quantidade_disponivel = EXCLUDED.quantidade_disponivel,
    quantidade_reservada = EXCLUDED.quantidade_reservada,
    quantidade_minima = EXCLUDED.quantidade_minima;

-- ============================================================
-- 9. pedidos (140 registros)
-- ============================================================
INSERT INTO pedidos (id_pedido, id_cliente, id_endereco, data_criacao, subtotal, desconto_aplicado, valor_total, status, codigo_cupom) VALUES
-- Abril dia 1-5 (20 pedidos)
(1, 1, 1, '2026-04-01 09:15:00', 45.00, 0.00, 45.00, 'entregue', NULL),
(2, 29, 29, '2026-04-01 10:30:00', 280.00, 0.00, 280.00, 'entregue', NULL),
(3, 15, 15, '2026-04-01 14:00:00', 72.00, 10.80, 61.20, 'entregue', 'BEMVINDO10'),
(4, 30, 30, '2026-04-02 08:45:00', 45.00, 0.00, 45.00, 'entregue', NULL),
(5, 7, 7, '2026-04-02 11:20:00', 32.00, 4.80, 27.20, 'entregue', 'SOCIO5'),
(6, 31, 31, '2026-04-02 15:10:00', 22.00, 0.00, 22.00, 'entregue', NULL),
(7, 8, 8, '2026-04-03 09:00:00', 38.40, 0.00, 38.40, 'entregue', NULL),
(8, 2, 2, '2026-04-03 10:45:00', 28.00, 0.00, 28.00, 'entregue', NULL),
(9, 32, 32, '2026-04-03 13:30:00', 180.00, 27.00, 153.00, 'entregue', 'PRIMEIRA20'),
(10, 16, 16, '2026-04-04 08:15:00', 22.00, 0.00, 22.00, 'entregue', NULL),
(11, 3, 3, '2026-04-04 10:50:00', 42.00, 0.00, 42.00, 'entregue', NULL),
(12, 20, 20, '2026-04-04 14:25:00', 78.00, 0.00, 78.00, 'entregue', NULL),
(13, 33, 33, '2026-04-05 09:10:00', 320.00, 0.00, 320.00, 'entregue', NULL),
(14, 9, 9, '2026-04-05 11:35:00', 12.50, 0.00, 12.50, 'entregue', NULL),
(15, 34, 34, '2026-04-05 14:00:00', 38.00, 0.00, 38.00, 'entregue', NULL),
-- Abril dia 6-10 (20 pedidos)
(16, 4, 4, '2026-04-06 08:30:00', 65.00, 0.00, 65.00, 'entregue', NULL),
(17, 35, 35, '2026-04-06 10:15:00', 450.00, 67.50, 382.50, 'entregue', 'FERIAS20'),
(18, 21, 21, '2026-04-06 13:45:00', 95.00, 0.00, 95.00, 'entregue', NULL),
(19, 10, 10, '2026-04-07 09:20:00', 25.00, 0.00, 25.00, 'entregue', NULL),
(20, 36, 36, '2026-04-07 11:00:00', 680.00, 0.00, 680.00, 'entregue', NULL),
(21, 22, 22, '2026-04-07 14:30:00', 42.00, 2.10, 39.90, 'entregue', 'SOCIO5'),
(22, 5, 5, '2026-04-08 08:50:00', 35.00, 0.00, 35.00, 'entregue', NULL),
(23, 37, 37, '2026-04-08 10:10:00', 90.00, 0.00, 90.00, 'entregue', NULL),
(24, 11, 11, '2026-04-08 13:20:00', 55.00, 0.00, 55.00, 'entregue', NULL),
(25, 38, 38, '2026-04-09 08:40:00', 18.00, 0.00, 18.00, 'entregue', NULL),
(26, 23, 23, '2026-04-09 11:15:00', 32.00, 5.00, 27.00, 'entregue', 'FRETE5'),
(27, 6, 6, '2026-04-09 14:45:00', 42.00, 0.00, 42.00, 'entregue', NULL),
(28, 39, 39, '2026-04-10 09:30:00', 48.00, 7.20, 40.80, 'entregue', 'BEMVINDO10'),
(29, 24, 24, '2026-04-10 11:50:00', 85.00, 0.00, 85.00, 'entregue', NULL),
(30, 1, 1, '2026-04-10 14:10:00', 15.00, 0.00, 15.00, 'entregue', NULL),
-- Abril dia 11-15 (20 pedidos)
(31, 40, 40, '2026-04-11 09:00:00', 220.00, 33.00, 187.00, 'enviado', 'VOLTA15'),
(32, 12, 12, '2026-04-11 10:25:00', 42.00, 0.00, 42.00, 'enviado', NULL),
(33, 41, 41, '2026-04-11 14:00:00', 65.00, 0.00, 65.00, 'enviado', NULL),
(34, 30, 52, '2026-04-12 08:15:00', 145.00, 0.00, 145.00, 'enviado', NULL),
(35, 13, 13, '2026-04-12 10:40:00', 22.00, 0.00, 22.00, 'enviado', NULL),
(36, 42, 42, '2026-04-12 13:55:00', 380.00, 0.00, 380.00, 'enviado', NULL),
(37, 7, 7, '2026-04-13 09:30:00', 120.00, 0.00, 120.00, 'enviado', NULL),
(38, 43, 43, '2026-04-13 11:15:00', 28.00, 5.00, 23.00, 'enviado', 'FRETE5'),
(39, 14, 14, '2026-04-13 14:30:00', 49.00, 0.00, 49.00, 'enviado', NULL),
(40, 44, 44, '2026-04-14 08:45:00', 110.00, 0.00, 110.00, 'enviado', NULL),
(41, 25, 25, '2026-04-14 10:20:00', 35.00, 0.00, 35.00, 'enviado', NULL),
(42, 45, 45, '2026-04-14 13:10:00', 40.00, 0.00, 40.00, 'enviado', NULL),
(43, 8, 8, '2026-04-15 09:00:00', 38.00, 5.70, 32.30, 'enviado', 'BEMVINDO10'),
(44, 46, 46, '2026-04-15 10:35:00', 750.00, 0.00, 750.00, 'enviado', NULL),
(45, 15, 15, '2026-04-15 14:00:00', 8.50, 0.00, 8.50, 'enviado', NULL),
-- Abril dia 16-20 (20 pedidos)
(46, 47, 47, '2026-04-16 08:30:00', 90.00, 0.00, 90.00, 'em separacao', NULL),
(47, 16, 16, '2026-04-16 10:15:00', 25.00, 5.00, 20.00, 'em separacao', 'ESCOLA10'),
(48, 33, 53, '2026-04-16 13:40:00', 78.00, 0.00, 78.00, 'em separacao', NULL),
(49, 2, 2, '2026-04-17 09:10:00', 45.00, 0.00, 45.00, 'em separacao', NULL),
(50, 48, 48, '2026-04-17 11:25:00', 28.00, 4.20, 23.80, 'em separacao', 'VOLTA15'),
(51, 26, 26, '2026-04-17 14:00:00', 75.00, 0.00, 75.00, 'em separacao', NULL),
(52, 31, 31, '2026-04-18 08:50:00', 42.00, 0.00, 42.00, 'em separacao', NULL),
(53, 17, 17, '2026-04-18 10:30:00', 32.00, 0.00, 32.00, 'em separacao', NULL),
(54, 49, 49, '2026-04-18 13:15:00', 180.00, 0.00, 180.00, 'em separacao', NULL),
(55, 9, 9, '2026-04-19 09:00:00', 55.00, 0.00, 55.00, 'pago', NULL),
(56, 50, 50, '2026-04-19 10:45:00', 95.00, 14.25, 80.75, 'pago', 'BEMVINDO10'),
(57, 3, 3, '2026-04-19 14:20:00', 12.00, 0.00, 12.00, 'pago', NULL),
(58, 29, 51, '2026-04-20 09:30:00', 40.00, 0.00, 40.00, 'pago', NULL),
(59, 18, 18, '2026-04-20 11:10:00', 22.00, 0.00, 22.00, 'pago', NULL),
(60, 35, 35, '2026-04-20 14:00:00', 32.00, 0.00, 32.00, 'pago', NULL),
-- Abril dia 21-25 (20 pedidos)
(61, 10, 10, '2026-04-21 08:40:00', 28.00, 0.00, 28.00, 'pago', NULL),
(62, 30, 30, '2026-04-21 10:25:00', 65.00, 0.00, 65.00, 'pago', NULL),
(63, 19, 19, '2026-04-21 13:50:00', 55.00, 0.00, 55.00, 'pago', NULL),
(64, 40, 40, '2026-04-22 09:15:00', 12.00, 1.80, 10.20, 'pago', 'BEMVINDO10'),
(65, 4, 4, '2026-04-22 11:30:00', 85.00, 0.00, 85.00, 'pago', NULL),
(66, 42, 42, '2026-04-22 14:10:00', 14.00, 0.00, 14.00, 'pago', NULL),
(67, 20, 20, '2026-04-23 08:55:00', 35.00, 0.00, 35.00, 'pago', NULL),
(68, 36, 36, '2026-04-23 10:40:00', 6.00, 0.90, 5.10, 'pago', 'SOCIO5'),
(69, 11, 11, '2026-04-23 13:25:00', 42.00, 0.00, 42.00, 'pago', NULL),
(70, 44, 44, '2026-04-24 09:00:00', 220.00, 33.00, 187.00, 'pago', 'VOLTA15'),
(71, 5, 5, '2026-04-24 10:50:00', 38.40, 0.00, 38.40, 'pago', NULL),
(72, 47, 47, '2026-04-24 14:30:00', 18.00, 0.00, 18.00, 'pago', NULL),
(73, 21, 21, '2026-04-25 08:20:00', 145.00, 0.00, 145.00, 'aguardando pagamento', NULL),
(74, 32, 32, '2026-04-25 10:15:00', 28.00, 0.00, 28.00, 'aguardando pagamento', NULL),
(75, 12, 12, '2026-04-25 13:45:00', 65.00, 9.75, 55.25, 'aguardando pagamento', 'SOCIO5'),
-- Abril dia 26-30 (20 pedidos)
(76, 33, 33, '2026-04-26 09:10:00', 18.00, 0.00, 18.00, 'aguardando pagamento', NULL),
(77, 22, 22, '2026-04-26 11:25:00', 32.00, 0.00, 32.00, 'aguardando pagamento', NULL),
(78, 41, 41, '2026-04-26 14:00:00', 4.50, 0.00, 4.50, 'aguardando pagamento', NULL),
(79, 1, 1, '2026-04-27 08:45:00', 15.00, 0.00, 15.00, 'aguardando pagamento', NULL),
(80, 38, 38, '2026-04-27 10:30:00', 49.00, 0.00, 49.00, 'aguardando pagamento', NULL),
(81, 13, 13, '2026-04-27 13:15:00', 95.00, 14.25, 80.75, 'aguardando pagamento', 'BEMVINDO10'),
(82, 34, 34, '2026-04-28 09:00:00', 35.00, 0.00, 35.00, 'aguardando pagamento', NULL),
(83, 7, 7, '2026-04-28 10:50:00', 28.00, 0.00, 28.00, 'aguardando pagamento', NULL),
(84, 45, 55, '2026-04-28 14:20:00', 25.00, 0.00, 25.00, 'aguardando pagamento', NULL),
(85, 14, 14, '2026-04-29 08:30:00', 55.00, 0.00, 55.00, 'aguardando pagamento', NULL),
(86, 43, 43, '2026-04-29 10:15:00', 8.00, 0.00, 8.00, 'aguardando pagamento', NULL),
(87, 23, 23, '2026-04-29 13:40:00', 32.00, 5.00, 27.00, 'aguardando pagamento', 'FRETE5'),
(88, 31, 31, '2026-04-30 09:10:00', 72.00, 0.00, 72.00, 'aguardando pagamento', NULL),
(89, 15, 15, '2026-04-30 10:45:00', 42.00, 0.00, 42.00, 'aguardando pagamento', NULL),
(90, 48, 48, '2026-04-30 14:00:00', 12.00, 1.20, 10.80, 'aguardando pagamento', 'SOCIO5'),
-- Cancelados e devolvidos (10 pedidos)
(91, 30, 30, '2026-04-05 09:00:00', 180.00, 0.00, 180.00, 'cancelado', NULL),
(92, 6, 6, '2026-04-08 11:00:00', 45.00, 0.00, 45.00, 'cancelado', NULL),
(93, 35, 35, '2026-04-12 10:00:00', 14.00, 0.00, 14.00, 'cancelado', NULL),
(94, 17, 17, '2026-04-15 14:30:00', 320.00, 0.00, 320.00, 'cancelado', NULL),
(95, 42, 42, '2026-04-18 09:45:00', 75.00, 11.25, 63.75, 'cancelado', 'BEMVINDO10'),
(96, 9, 9, '2026-04-20 14:00:00', 25.00, 0.00, 25.00, 'cancelado', NULL),
(97, 28, 28, '2026-04-22 10:30:00', 35.00, 0.00, 35.00, 'cancelado', NULL),
(98, 39, 39, '2026-04-25 08:15:00', 49.00, 0.00, 49.00, 'cancelado', NULL),
(99, 4, 4, '2026-04-10 09:00:00', 55.00, 0.00, 55.00, 'devolvido', NULL),
(100, 16, 16, '2026-04-12 10:30:00', 42.00, 0.00, 42.00, 'devolvido', NULL),
(101, 24, 24, '2026-04-14 14:00:00', 72.00, 10.80, 61.20, 'devolvido', 'BEMVINDO10'),
(102, 2, 2, '2026-04-18 11:15:00', 32.00, 0.00, 32.00, 'devolvido', NULL),
(103, 34, 34, '2026-04-20 09:45:00', 25.00, 0.00, 25.00, 'devolvido', NULL),
(104, 7, 7, '2026-04-22 13:30:00', 38.40, 0.00, 38.40, 'devolvido', NULL),
-- Maio dia 1-5 (20 pedidos, últimos dias)
(105, 1, 1, '2026-05-01 09:00:00', 28.00, 0.00, 28.00, 'pago', NULL),
(106, 29, 29, '2026-05-01 10:30:00', 42.00, 2.10, 39.90, 'pago', 'SOCIO5'),
(107, 10, 10, '2026-05-01 14:00:00', 15.00, 0.00, 15.00, 'pago', NULL),
(108, 36, 36, '2026-05-02 08:45:00', 22.00, 0.00, 22.00, 'pago', NULL),
(109, 13, 13, '2026-05-02 10:20:00', 95.00, 0.00, 95.00, 'pago', NULL),
(110, 40, 40, '2026-05-02 13:50:00', 65.00, 0.00, 65.00, 'pago', NULL),
(111, 5, 5, '2026-05-03 09:15:00', 32.00, 0.00, 32.00, 'em separacao', NULL),
(112, 31, 31, '2026-05-03 10:40:00', 180.00, 27.00, 153.00, 'em separacao', 'PRIMEIRA20'),
(113, 20, 20, '2026-05-03 14:10:00', 38.00, 0.00, 38.00, 'em separacao', NULL),
(114, 8, 8, '2026-05-04 08:30:00', 42.00, 0.00, 42.00, 'em separacao', NULL),
(115, 33, 33, '2026-05-04 10:15:00', 55.00, 0.00, 55.00, 'em separacao', NULL),
(116, 17, 17, '2026-05-04 13:45:00', 25.00, 5.00, 20.00, 'em separacao', 'ESCOLA10'),
(117, 6, 6, '2026-05-05 09:00:00', 49.00, 0.00, 49.00, 'aguardando pagamento', NULL),
(118, 41, 41, '2026-05-05 10:35:00', 12.50, 0.00, 12.50, 'aguardando pagamento', NULL),
(119, 23, 23, '2026-05-05 14:00:00', 22.00, 0.00, 22.00, 'aguardando pagamento', NULL),
-- Mais alguns pedidos até completar 140
(120, 30, 52, '2026-04-03 15:00:00', 220.00, 44.00, 176.00, 'entregue', 'ANIVERSARIO'),
(121, 3, 3, '2026-04-10 16:00:00', 7.50, 0.00, 7.50, 'entregue', NULL),
(122, 32, 32, '2026-04-15 15:30:00', 65.00, 0.00, 65.00, 'enviado', NULL),
(123, 9, 9, '2026-04-17 15:00:00', 35.00, 0.00, 35.00, 'em separacao', NULL),
(124, 21, 21, '2026-04-20 15:30:00', 28.00, 0.00, 28.00, 'pago', NULL),
(125, 43, 43, '2026-04-22 15:00:00', 180.00, 0.00, 180.00, 'pago', NULL),
(126, 12, 12, '2026-04-24 15:30:00', 42.00, 0.00, 42.00, 'aguardando pagamento', NULL),
(127, 35, 54, '2026-04-01 16:00:00', 145.00, 0.00, 145.00, 'entregue', NULL),
(128, 45, 45, '2026-04-08 16:30:00', 6.00, 0.00, 6.00, 'entregue', NULL),
(129, 19, 19, '2026-04-12 16:00:00', 85.00, 0.00, 85.00, 'enviado', NULL),
(130, 37, 37, '2026-04-19 16:30:00', 110.00, 16.50, 93.50, 'pago', 'BEMVINDO10'),
(131, 25, 25, '2026-04-23 15:00:00', 32.00, 0.00, 32.00, 'aguardando pagamento', NULL),
(132, 46, 46, '2026-04-25 16:00:00', 45.00, 0.00, 45.00, 'aguardando pagamento', NULL),
(133, 11, 11, '2026-04-28 15:30:00', 28.00, 0.00, 28.00, 'aguardando pagamento', NULL),
(134, 44, 44, '2026-05-01 15:00:00', 68.00, 0.00, 68.00, 'aguardando pagamento', NULL),
(135, 15, 15, '2026-05-02 15:30:00', 35.00, 5.25, 29.75, 'aguardando pagamento', 'SOCIO5'),
(136, 27, 27, '2026-04-27 14:00:00', 48.00, 0.00, 48.00, 'aguardando pagamento', NULL),
(137, 16, 16, '2026-04-15 16:30:00', 8.50, 0.00, 8.50, 'enviado', NULL),
(138, 1, 1, '2026-04-20 16:00:00', 12.00, 0.00, 12.00, 'pago', NULL),
(139, 48, 48, '2026-04-22 16:30:00', 15.00, 0.00, 15.00, 'aguardando pagamento', NULL),
(140, 22, 22, '2026-04-30 15:30:00', 28.00, 0.00, 28.00, 'aguardando pagamento', NULL)
ON CONFLICT (id_pedido) DO UPDATE SET
    id_cliente = EXCLUDED.id_cliente,
    id_endereco = EXCLUDED.id_endereco,
    data_criacao = EXCLUDED.data_criacao,
    subtotal = EXCLUDED.subtotal,
    desconto_aplicado = EXCLUDED.desconto_aplicado,
    valor_total = EXCLUDED.valor_total,
    status = EXCLUDED.status,
    codigo_cupom = EXCLUDED.codigo_cupom;

-- ============================================================
-- 10. itens_pedido (260 registros)
-- ============================================================
INSERT INTO itens_pedido (id_item, pedido_id, produto_id, quantidade, preco_unitario) VALUES
-- Pedido 1: 1 item
(1, 1, 1, 1, 45.00),
-- Pedido 2: 2 itens
(2, 2, 29, 1, 95.00),
(3, 2, 33, 1, 320.00),
-- Pedido 3: 1 item
(4, 3, 3, 1, 72.00),
-- Pedido 4: 1 item
(5, 4, 18, 1, 42.00),
-- Pedido 5: 2 itens
(6, 5, 31, 1, 32.00),
(7, 5, 52, 1, 8.00),
-- Pedido 6: 1 item
(8, 6, 41, 1, 22.00),
-- Pedido 7: 1 item
(9, 7, 4, 1, 38.40),
-- Pedido 8: 1 item
(10, 8, 9, 1, 28.00),
-- Pedido 9: 1 item
(11, 9, 49, 1, 180.00),
-- Pedido 10: 1 item
(12, 10, 11, 1, 22.00),
-- Pedido 11: 1 item
(13, 11, 27, 1, 42.00),
-- Pedido 12: 1 item
(14, 12, 28, 1, 78.00),
-- Pedido 13: 1 item
(15, 13, 33, 1, 320.00),
-- Pedido 14: 1 item
(16, 14, 7, 1, 12.50),
-- Pedido 15: 1 item
(17, 15, 20, 1, 38.00),
-- Pedido 16: 1 item
(18, 16, 25, 1, 65.00),
-- Pedido 17: 1 item
(19, 17, 36, 1, 450.00),
-- Pedido 18: 1 item
(20, 18, 29, 1, 95.00),
-- Pedido 19: 1 item
(21, 19, 17, 1, 25.00),
-- Pedido 20: 1 item
(22, 20, 38, 1, 680.00),
-- Pedido 21: 1 item
(23, 21, 27, 1, 42.00),
-- Pedido 22: 1 item
(24, 22, 10, 1, 32.00),
-- Pedido 23: 1 item
(25, 23, 58, 1, 90.00),
-- Pedido 24: 1 item
(26, 24, 32, 1, 55.00),
-- Pedido 25: 2 itens
(27, 25, 59, 1, 22.00),
(28, 25, 13, 1, 18.00),
-- Pedido 26: 2 itens
(29, 26, 17, 1, 25.00),
(30, 26, 53, 1, 4.50),
-- Pedido 27: 1 item
(31, 27, 18, 1, 42.00),
-- Pedido 28: 1 item
(32, 28, 22, 1, 48.00),
-- Pedido 29: 1 item
(33, 29, 40, 1, 85.00),
-- Pedido 30: 1 item
(34, 30, 6, 1, 15.00),
-- Pedido 31: 1 item
(35, 31, 35, 1, 220.00),
-- Pedido 32: 1 item
(36, 32, 12, 1, 7.50),
-- Pedido 33: 1 item
(37, 33, 25, 1, 65.00),
-- Pedido 34: 1 item
(38, 34, 30, 1, 145.00),
-- Pedido 35: 1 item
(39, 35, 11, 1, 22.00),
-- Pedido 36: 1 item
(40, 36, 37, 1, 380.00),
-- Pedido 37: 1 item
(41, 37, 16, 1, 35.00),
-- Pedido 38: 2 itens
(42, 38, 16, 1, 35.00),
(43, 38, 51, 1, 5.00),
-- Pedido 39: 1 item
(44, 39, 26, 1, 49.00),
-- Pedido 40: 1 item
(45, 40, 39, 1, 110.00),
-- Pedido 41: 1 item
(46, 41, 10, 1, 32.00),
-- Pedido 42: 1 item
(47, 42, 56, 1, 40.00),
-- Pedido 43: 1 item
(48, 43, 20, 1, 38.00),
-- Pedido 44: 1 item
(49, 44, 63, 1, 750.00),
-- Pedido 45: 1 item
(50, 45, 42, 1, 8.50),
-- Pedido 46: 1 item
(51, 46, 58, 1, 90.00),
-- Pedido 47: 2 itens
(52, 47, 17, 1, 25.00),
(53, 47, 57, 1, 6.00),
-- Pedido 48: 1 item
(54, 48, 28, 1, 78.00),
-- Pedido 49: 1 item
(55, 49, 1, 1, 45.00),
-- Pedido 50: 1 item
(56, 50, 9, 1, 28.00),
-- Pedido 51: 1 item
(57, 51, 35, 1, 75.00),
-- Pedido 52: 1 item
(58, 52, 42, 1, 42.00),
-- Pedido 53: 1 item
(59, 53, 31, 1, 32.00),
-- Pedido 54: 1 item
(60, 54, 49, 1, 180.00),
-- Pedido 55: 1 item
(61, 55, 32, 1, 55.00),
-- Pedido 56: 1 item
(62, 56, 29, 1, 95.00),
-- Pedido 57: 1 item
(63, 57, 14, 1, 12.00),
-- Pedido 58: 1 item
(64, 58, 56, 1, 40.00),
-- Pedido 59: 1 item
(65, 59, 11, 1, 22.00),
-- Pedido 60: 1 item
(66, 60, 31, 1, 32.00),
-- Pedido 61: 1 item
(67, 61, 9, 1, 28.00),
-- Pedido 62: 1 item
(68, 62, 25, 1, 65.00),
-- Pedido 63: 1 item
(69, 63, 32, 1, 55.00),
-- Pedido 64: 1 item
(70, 64, 14, 1, 12.00),
-- Pedido 65: 1 item
(71, 65, 40, 1, 85.00),
-- Pedido 66: 1 item
(72, 66, 44, 1, 12.00),
-- Pedido 67: 1 item
(73, 67, 10, 1, 32.00),
-- Pedido 68: 1 item
(74, 68, 8, 1, 6.00),
-- Pedido 69: 1 item
(75, 69, 18, 1, 42.00),
-- Pedido 70: 1 item
(76, 70, 35, 1, 220.00),
-- Pedido 71: 1 item
(77, 71, 4, 1, 38.40),
-- Pedido 72: 1 item
(78, 72, 13, 1, 18.00),
-- Pedido 73: 1 item
(79, 73, 30, 1, 145.00),
-- Pedido 74: 1 item
(80, 74, 9, 1, 28.00),
-- Pedido 75: 1 item
(81, 75, 25, 1, 65.00),
-- Pedido 76: 1 item
(82, 76, 59, 1, 22.00),
-- Pedido 77: 1 item
(83, 77, 31, 1, 32.00),
-- Pedido 78: 1 item
(84, 78, 53, 1, 4.50),
-- Pedido 79: 1 item
(85, 79, 6, 1, 15.00),
-- Pedido 80: 1 item
(86, 80, 26, 1, 49.00),
-- Pedido 81: 1 item
(87, 81, 29, 1, 95.00),
-- Pedido 82: 2 itens
(88, 82, 16, 1, 35.00),
(89, 82, 44, 1, 12.00),
-- Pedido 83: 1 item
(90, 83, 9, 1, 28.00),
-- Pedido 84: 1 item
(91, 84, 17, 1, 25.00),
-- Pedido 85: 1 item
(92, 85, 32, 1, 55.00),
-- Pedido 86: 1 item
(93, 86, 52, 1, 8.00),
-- Pedido 87: 1 item
(94, 87, 17, 1, 25.00),
-- Pedido 88: 1 item
(95, 88, 3, 1, 72.00),
-- Pedido 89: 1 item
(96, 89, 18, 1, 42.00),
-- Pedido 90: 1 item
(97, 90, 14, 1, 12.00),
-- Pedido 91: 1 item
(98, 91, 49, 1, 180.00),
-- Pedido 92: 1 item
(99, 92, 1, 1, 45.00),
-- Pedido 93: 1 item
(100, 93, 44, 1, 12.00),
-- Pedido 94: 1 item
(101, 94, 33, 1, 320.00),
-- Pedido 95: 2 itens
(102, 95, 35, 1, 75.00),
(103, 95, 29, 1, 95.00),
-- Pedido 96: 1 item
(104, 96, 17, 1, 25.00),
-- Pedido 97: 1 item
(105, 97, 10, 1, 32.00),
-- Pedido 98: 1 item
(106, 98, 26, 1, 49.00),
-- Pedido 99: 1 item
(107, 99, 32, 1, 55.00),
-- Pedido 100: 1 item
(108, 100, 18, 1, 42.00),
-- Pedido 101: 1 item
(109, 101, 3, 1, 72.00),
-- Pedido 102: 1 item
(110, 102, 31, 1, 32.00),
-- Pedido 103: 1 item
(111, 103, 17, 1, 25.00),
-- Pedido 104: 1 item
(112, 104, 4, 1, 38.40),
-- Pedido 105: 1 item
(113, 105, 9, 1, 28.00),
-- Pedido 106: 1 item
(114, 106, 18, 1, 42.00),
-- Pedido 107: 1 item
(115, 107, 6, 1, 15.00),
-- Pedido 108: 1 item
(116, 108, 11, 1, 22.00),
-- Pedido 109: 1 item
(117, 109, 29, 1, 95.00),
-- Pedido 110: 1 item
(118, 110, 25, 1, 65.00),
-- Pedido 111: 1 item
(119, 111, 31, 1, 32.00),
-- Pedido 112: 1 item
(120, 112, 49, 1, 180.00),
-- Pedido 113: 1 item
(121, 113, 20, 1, 38.00),
-- Pedido 114: 1 item
(122, 114, 18, 1, 42.00),
-- Pedido 115: 1 item
(123, 115, 32, 1, 55.00),
-- Pedido 116: 1 item
(124, 116, 17, 1, 25.00),
-- Pedido 117: 1 item
(125, 117, 26, 1, 49.00),
-- Pedido 118: 1 item
(126, 118, 7, 1, 12.50),
-- Pedido 119: 1 item
(127, 119, 11, 1, 22.00),
-- Pedido 120: 1 item
(128, 120, 35, 1, 220.00),
-- Pedido 121: 1 item
(129, 121, 12, 1, 7.50),
-- Pedido 122: 1 item
(130, 122, 25, 1, 65.00),
-- Pedido 123: 1 item
(131, 123, 16, 1, 35.00),
-- Pedido 124: 1 item
(132, 124, 9, 1, 28.00),
-- Pedido 125: 1 item
(133, 125, 49, 1, 180.00),
-- Pedido 126: 1 item
(134, 126, 18, 1, 42.00),
-- Pedido 127: 1 item
(135, 127, 30, 1, 145.00),
-- Pedido 128: 1 item
(136, 128, 57, 1, 6.00),
-- Pedido 129: 1 item
(137, 129, 40, 1, 85.00),
-- Pedido 130: 1 item
(138, 130, 39, 1, 110.00),
-- Pedido 131: 1 item
(139, 131, 31, 1, 32.00),
-- Pedido 132: 1 item
(140, 132, 1, 1, 45.00),
-- Pedido 133: 1 item
(141, 133, 9, 1, 28.00),
-- Pedido 134: 2 itens
(142, 134, 5, 1, 30.00),
(143, 134, 20, 1, 38.00),
-- Pedido 135: 1 item
(144, 135, 10, 1, 32.00),
-- Pedido 136: 1 item
(145, 136, 22, 1, 48.00),
-- Pedido 137: 1 item
(146, 137, 42, 1, 8.50),
-- Pedido 138: 1 item
(147, 138, 14, 1, 12.00),
-- Pedido 139: 1 item
(148, 139, 15, 1, 15.00),
-- Pedido 140: 1 item
(149, 140, 9, 1, 28.00)
ON CONFLICT (id_item) DO UPDATE SET
    pedido_id = EXCLUDED.pedido_id,
    produto_id = EXCLUDED.produto_id,
    quantidade = EXCLUDED.quantidade,
    preco_unitario = EXCLUDED.preco_unitario;
    
-- ============================================================
-- 11. pagamentos (CORRIGIDO - valores em minúsculas)
-- ============================================================
INSERT INTO pagamentos (id_pagamento, pedido_id, metodo, valor, data_pagamento, status) VALUES
-- Pagamentos aprovados
(1, 1, 'pix', 45.00, '2026-04-01 09:20:00', 'aprovado'),
(2, 2, 'cartao', 280.00, '2026-04-01 10:35:00', 'aprovado'),
(3, 3, 'boleto', 61.20, '2026-04-01 14:05:00', 'aprovado'),
(4, 4, 'pix', 45.00, '2026-04-02 08:50:00', 'aprovado'),
(5, 5, 'cartao', 27.20, '2026-04-02 11:25:00', 'aprovado'),
(6, 6, 'cartao', 22.00, '2026-04-02 15:15:00', 'aprovado'),
(7, 7, 'pix', 38.40, '2026-04-03 09:05:00', 'aprovado'),
(8, 8, 'pix', 28.00, '2026-04-03 10:50:00', 'aprovado'),
(9, 9, 'boleto', 153.00, '2026-04-03 13:35:00', 'aprovado'),
(10, 10, 'pix', 22.00, '2026-04-04 08:20:00', 'aprovado'),
(11, 11, 'pix', 42.00, '2026-04-04 10:55:00', 'aprovado'),
(12, 12, 'cartao', 78.00, '2026-04-04 14:30:00', 'aprovado'),
(13, 13, 'cartao', 320.00, '2026-04-05 09:15:00', 'aprovado'),
(14, 14, 'pix', 12.50, '2026-04-05 11:40:00', 'aprovado'),
(15, 15, 'cartao', 38.00, '2026-04-05 14:05:00', 'aprovado'),
(16, 16, 'cartao', 65.00, '2026-04-06 08:35:00', 'aprovado'),
(17, 17, 'pix', 382.50, '2026-04-06 10:20:00', 'aprovado'),
(18, 18, 'pix', 95.00, '2026-04-06 13:50:00', 'aprovado'),
(19, 19, 'pix', 25.00, '2026-04-07 09:25:00', 'aprovado'),
(20, 20, 'boleto', 680.00, '2026-04-07 11:05:00', 'aprovado'),
(21, 21, 'cartao', 39.90, '2026-04-07 14:35:00', 'aprovado'),
(22, 22, 'pix', 35.00, '2026-04-08 08:55:00', 'aprovado'),
(23, 23, 'cartao', 90.00, '2026-04-08 10:15:00', 'aprovado'),
(24, 24, 'pix', 55.00, '2026-04-08 13:25:00', 'aprovado'),
(25, 25, 'pix', 18.00, '2026-04-09 08:45:00', 'aprovado'),
(26, 26, 'cartao', 27.00, '2026-04-09 11:20:00', 'aprovado'),
(27, 27, 'pix', 42.00, '2026-04-09 14:50:00', 'aprovado'),
(28, 28, 'cartao', 40.80, '2026-04-10 09:35:00', 'aprovado'),
(29, 29, 'pix', 85.00, '2026-04-10 11:55:00', 'aprovado'),
(30, 30, 'pix', 15.00, '2026-04-10 14:15:00', 'aprovado'),
(31, 31, 'cartao', 187.00, '2026-04-11 09:05:00', 'aprovado'),
(32, 32, 'pix', 42.00, '2026-04-11 10:30:00', 'aprovado'),
(33, 33, 'cartao', 65.00, '2026-04-11 14:05:00', 'aprovado'),
(34, 34, 'cartao', 145.00, '2026-04-12 08:20:00', 'aprovado'),
(35, 35, 'pix', 22.00, '2026-04-12 10:45:00', 'aprovado'),
(36, 36, 'boleto', 380.00, '2026-04-12 14:00:00', 'aprovado'),
(37, 37, 'pix', 120.00, '2026-04-13 09:35:00', 'aprovado'),
(38, 38, 'cartao', 23.00, '2026-04-13 11:20:00', 'aprovado'),
(39, 39, 'pix', 49.00, '2026-04-13 14:35:00', 'aprovado'),
(40, 40, 'cartao', 110.00, '2026-04-14 08:50:00', 'aprovado'),
(41, 41, 'pix', 35.00, '2026-04-14 10:25:00', 'aprovado'),
(42, 42, 'cartao', 40.00, '2026-04-14 13:15:00', 'aprovado'),
(43, 43, 'pix', 32.30, '2026-04-15 09:05:00', 'aprovado'),
(44, 44, 'cartao', 750.00, '2026-04-15 10:40:00', 'aprovado'),
(45, 45, 'pix', 8.50, '2026-04-15 14:05:00', 'aprovado'),
(46, 46, 'cartao', 90.00, '2026-04-16 08:35:00', 'aprovado'),
(47, 47, 'pix', 20.00, '2026-04-16 10:20:00', 'aprovado'),
(48, 48, 'cartao', 78.00, '2026-04-16 13:45:00', 'aprovado'),
(49, 49, 'pix', 45.00, '2026-04-17 09:15:00', 'aprovado'),
(50, 50, 'cartao', 23.80, '2026-04-17 11:30:00', 'aprovado'),
(51, 51, 'pix', 75.00, '2026-04-17 14:05:00', 'aprovado'),
(52, 52, 'cartao', 42.00, '2026-04-18 08:55:00', 'aprovado'),
(53, 53, 'pix', 32.00, '2026-04-18 10:35:00', 'aprovado'),
(54, 54, 'cartao', 180.00, '2026-04-18 13:20:00', 'aprovado'),
(55, 55, 'pix', 55.00, '2026-04-19 09:05:00', 'aprovado'),
(56, 56, 'cartao', 80.75, '2026-04-19 10:50:00', 'aprovado'),
(57, 57, 'pix', 12.00, '2026-04-19 14:25:00', 'aprovado'),
(58, 58, 'cartao', 40.00, '2026-04-20 09:35:00', 'aprovado'),
(59, 59, 'pix', 22.00, '2026-04-20 11:15:00', 'aprovado'),
(60, 60, 'cartao', 32.00, '2026-04-20 14:05:00', 'aprovado'),
(61, 61, 'pix', 28.00, '2026-04-21 08:45:00', 'aprovado'),
(62, 62, 'cartao', 65.00, '2026-04-21 10:30:00', 'aprovado'),
(63, 63, 'pix', 55.00, '2026-04-21 13:55:00', 'aprovado'),
(64, 64, 'cartao', 10.20, '2026-04-22 09:20:00', 'aprovado'),
(65, 65, 'pix', 85.00, '2026-04-22 11:35:00', 'aprovado'),
(66, 66, 'cartao', 14.00, '2026-04-22 14:15:00', 'aprovado'),
(67, 67, 'pix', 35.00, '2026-04-23 09:00:00', 'aprovado'),
(68, 68, 'cartao', 5.10, '2026-04-23 10:45:00', 'aprovado'),
(69, 69, 'pix', 42.00, '2026-04-23 13:30:00', 'aprovado'),
(70, 70, 'cartao', 187.00, '2026-04-24 09:05:00', 'aprovado'),
(71, 71, 'pix', 38.40, '2026-04-24 10:55:00', 'aprovado'),
(72, 72, 'cartao', 18.00, '2026-04-24 14:35:00', 'aprovado'),
(73, 99, 'pix', 55.00, '2026-04-10 09:05:00', 'aprovado'),
(74, 100, 'cartao', 42.00, '2026-04-12 10:35:00', 'aprovado'),
(75, 101, 'pix', 61.20, '2026-04-14 14:05:00', 'aprovado'),
(76, 102, 'cartao', 32.00, '2026-04-18 11:20:00', 'aprovado'),
(77, 103, 'pix', 25.00, '2026-04-20 09:50:00', 'aprovado'),
(78, 104, 'cartao', 38.40, '2026-04-22 13:35:00', 'aprovado'),
(79, 105, 'pix', 28.00, '2026-05-01 09:05:00', 'aprovado'),
(80, 106, 'cartao', 39.90, '2026-05-01 10:35:00', 'aprovado'),
(81, 107, 'pix', 15.00, '2026-05-01 14:05:00', 'aprovado'),
(82, 108, 'cartao', 22.00, '2026-05-02 08:50:00', 'aprovado'),
(83, 109, 'pix', 95.00, '2026-05-02 10:25:00', 'aprovado'),
(84, 110, 'cartao', 65.00, '2026-05-02 13:55:00', 'aprovado'),
(85, 111, 'pix', 32.00, '2026-05-03 09:20:00', 'aprovado'),
(86, 112, 'cartao', 153.00, '2026-05-03 10:45:00', 'aprovado'),
(87, 113, 'pix', 38.00, '2026-05-03 14:15:00', 'aprovado'),
(88, 114, 'cartao', 42.00, '2026-05-04 08:35:00', 'aprovado'),
(89, 115, 'pix', 55.00, '2026-05-04 10:20:00', 'aprovado'),
(90, 116, 'cartao', 20.00, '2026-05-04 13:50:00', 'aprovado'),
(91, 120, 'pix', 176.00, '2026-04-03 15:05:00', 'aprovado'),
(92, 121, 'cartao', 7.50, '2026-04-10 16:05:00', 'aprovado'),
(93, 122, 'pix', 65.00, '2026-04-15 15:35:00', 'aprovado'),
(94, 123, 'cartao', 35.00, '2026-04-17 15:05:00', 'aprovado'),
(95, 124, 'pix', 28.00, '2026-04-20 15:35:00', 'aprovado'),
(96, 125, 'cartao', 180.00, '2026-04-22 15:05:00', 'aprovado'),
(97, 127, 'pix', 145.00, '2026-04-01 16:05:00', 'aprovado'),
(98, 128, 'cartao', 6.00, '2026-04-08 16:35:00', 'aprovado'),
(99, 129, 'pix', 85.00, '2026-04-12 16:05:00', 'aprovado'),
(100, 130, 'cartao', 93.50, '2026-04-19 16:35:00', 'aprovado'),
(101, 137, 'pix', 8.50, '2026-04-15 16:35:00', 'aprovado'),
(102, 138, 'cartao', 12.00, '2026-04-20 16:05:00', 'aprovado'),
-- Pagamentos recusados e estornados
(103, 91, 'boleto', 180.00, '2026-04-05 09:30:00', 'recusado'),
(104, 92, 'pix', 45.00, '2026-04-08 11:30:00', 'recusado'),
(105, 93, 'cartao', 14.00, '2026-04-12 10:30:00', 'recusado'),
(106, 94, 'cartao', 320.00, '2026-04-15 15:00:00', 'recusado'),
(107, 95, 'pix', 63.75, '2026-04-18 10:15:00', 'recusado'),
(108, 96, 'boleto', 25.00, '2026-04-20 14:30:00', 'recusado'),
(109, 97, 'cartao', 35.00, '2026-04-22 11:00:00', 'recusado'),
(110, 98, 'pix', 49.00, '2026-04-25 08:45:00', 'recusado'),
(111, 99, 'cartao', 55.00, '2026-04-10 09:30:00', 'estornado'),
(112, 101, 'pix', 61.20, '2026-04-14 14:30:00', 'estornado'),
(113, 104, 'cartao', 38.40, '2026-04-22 14:00:00', 'estornado')
ON CONFLICT (id_pagamento) DO UPDATE SET
    pedido_id = EXCLUDED.pedido_id,
    metodo = EXCLUDED.metodo,
    valor = EXCLUDED.valor,
    data_pagamento = EXCLUDED.data_pagamento,
    status = EXCLUDED.status;

-- ============================================================
-- 12. entrega_expedicao
-- ============================================================
INSERT INTO entrega_expedicao (id_entrega, id_pedido, status_entrega, transportadora, codigo_rastreamento) VALUES
(1, 1, 'entregue', 'Correios', 'BR001145678BR'),
(2, 2, 'entregue', 'Transportadora Rápida', 'TR002289012BR'),
(3, 3, 'entregue', 'Logística Expressa', 'LE003301156BR'),
(4, 4, 'entregue', 'Correios', 'BR004456890BR'),
(5, 5, 'entregue', 'Correios', 'BR005512234BR'),
(6, 6, 'entregue', 'Transportadora Rápida', 'TR006645678BR'),
(7, 7, 'entregue', 'Logística Expressa', 'LE007789012BR'),
(8, 8, 'entregue', 'Correios', 'BR008801156BR'),
(9, 9, 'entregue', 'Correios', 'BR009956890BR'),
(10, 10, 'entregue', 'Transportadora Rápida', 'TR010012234BR'),
(11, 11, 'entregue', 'Logística Expressa', 'LE011145678BR'),
(12, 12, 'entregue', 'Correios', 'BR012289012BR'),
(13, 13, 'entregue', 'Correios', 'BR013301156BR'),
(14, 14, 'entregue', 'Transportadora Rápida', 'TR014456890BR'),
(15, 15, 'entregue', 'Logística Expressa', 'LE015512234BR'),
(16, 16, 'entregue', 'Correios', 'BR016645678BR'),
(17, 17, 'entregue', 'Correios', 'BR017789012BR'),
(18, 18, 'entregue', 'Transportadora Rápida', 'TR018801156BR'),
(19, 19, 'entregue', 'Logística Expressa', 'LE019956890BR'),
(20, 20, 'entregue', 'Correios', 'BR020012234BR'),
(21, 21, 'entregue', 'Correios', 'BR021145678BR'),
(22, 22, 'entregue', 'Transportadora Rápida', 'TR022289012BR'),
(23, 23, 'entregue', 'Logística Expressa', 'LE023301156BR'),
(24, 24, 'entregue', 'Correios', 'BR024456890BR'),
(25, 25, 'entregue', 'Correios', 'BR025512234BR'),
(26, 26, 'entregue', 'Transportadora Rápida', 'TR026645678BR'),
(27, 27, 'entregue', 'Logística Expressa', 'LE027789012BR'),
(28, 28, 'entregue', 'Correios', 'BR028801156BR'),
(29, 29, 'entregue', 'Correios', 'BR029956890BR'),
(30, 30, 'entregue', 'Transportadora Rápida', 'TR030012234BR'),
(31, 31, 'em_transito', 'Logística Expressa', 'LE031145678BR'),
(32, 32, 'em_transito', 'Correios', 'BR032289012BR'),
(33, 33, 'em_transito', 'Correios', 'BR033301156BR'),
(34, 34, 'em_transito', 'Transportadora Rápida', 'TR034456890BR'),
(35, 35, 'em_transito', 'Logística Expressa', 'LE035512234BR'),
(36, 36, 'em_transito', 'Correios', 'BR036645678BR'),
(37, 37, 'em_transito', 'Correios', 'BR037789012BR'),
(38, 38, 'em_transito', 'Transportadora Rápida', 'TR038801156BR'),
(39, 39, 'em_transito', 'Logística Expressa', 'LE039956890BR'),
(40, 40, 'em_transito', 'Correios', 'BR040012234BR'),
(41, 41, 'em_transito', 'Correios', 'BR041145678BR'),
(42, 42, 'em_transito', 'Transportadora Rápida', 'TR042289012BR'),
(43, 43, 'em_transito', 'Logística Expressa', 'LE043301156BR'),
(44, 44, 'em_transito', 'Correios', 'BR044456890BR'),
(45, 45, 'em_transito', 'Correios', 'BR045512234BR'),
(46, 99, 'entregue', 'Transportadora Rápida', 'TR099645678BR'),
(47, 100, 'entregue', 'Logística Expressa', 'LE100789012BR'),
(48, 101, 'entregue', 'Correios', 'BR101801156BR'),
(49, 102, 'entregue', 'Correios', 'BR102956890BR'),
(50, 103, 'entregue', 'Transportadora Rápida', 'TR103012234BR'),
(51, 104, 'entregue', 'Logística Expressa', 'LE104145678BR'),
(52, 120, 'entregue', 'Correios', 'BR120289012BR'),
(53, 121, 'entregue', 'Correios', 'BR121301156BR'),
(54, 122, 'em_transito', 'Transportadora Rápida', 'TR122456890BR'),
(55, 123, 'entregue', 'Logística Expressa', 'LE123512234BR'),
(56, 127, 'entregue', 'Correios', 'BR127645678BR'),
(57, 128, 'entregue', 'Correios', 'BR128789012BR'),
(58, 129, 'em_transito', 'Transportadora Rápida', 'TR129801156BR'),
(59, 137, 'em_transito', 'Logística Expressa', 'LE137956890BR')
ON CONFLICT (id_entrega) DO UPDATE SET
    id_pedido = EXCLUDED.id_pedido,
    status_entrega = EXCLUDED.status_entrega,
    transportadora = EXCLUDED.transportadora,
    codigo_rastreamento = EXCLUDED.codigo_rastreamento;

-- ============================================================
-- 13. movimento_estoque
-- ============================================================
INSERT INTO movimento_estoque (id_movimento, id_estoque, id_item_pedido, tipo_movimento, quantidade, data_movimento, observacao, origem_movimento) VALUES
-- Entradas iniciais (compra), 15 unidades para cada produto com estoque
(1, 1, NULL, 'entrada', 135, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(2, 2, NULL, 'entrada', 110, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(3, 3, NULL, 'entrada', 75, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(4, 4, NULL, 'entrada', 60, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(5, 5, NULL, 'entrada', 95, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(6, 6, NULL, 'entrada', 50, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(7, 7, NULL, 'entrada', 40, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(8, 8, NULL, 'entrada', 55, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(9, 9, NULL, 'entrada', 215, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(10, 10, NULL, 'entrada', 65, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(11, 11, NULL, 'entrada', 85, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(12, 12, NULL, 'entrada', 125, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(13, 13, NULL, 'entrada', 45, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(14, 14, NULL, 'entrada', 40, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(15, 15, NULL, 'entrada', 30, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(16, 16, NULL, 'entrada', 23, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(17, 17, NULL, 'entrada', 55, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(18, 18, NULL, 'entrada', 35, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(19, 19, NULL, 'entrada', 33, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(20, 20, NULL, 'entrada', 50, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(21, 21, NULL, 'entrada', 37, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(22, 22, NULL, 'entrada', 43, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(23, 23, NULL, 'entrada', 67, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(24, 24, NULL, 'entrada', 30, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(25, 25, NULL, 'entrada', 57, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(26, 26, NULL, 'entrada', 53, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(27, 27, NULL, 'entrada', 70, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(28, 28, NULL, 'entrada', 35, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(29, 29, NULL, 'entrada', 27, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(30, 30, NULL, 'entrada', 22, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(31, 31, NULL, 'entrada', 80, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(32, 32, NULL, 'entrada', 63, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(33, 33, NULL, 'entrada', 25, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(34, 34, NULL, 'entrada', 20, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(35, 35, NULL, 'entrada', 29, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(36, 36, NULL, 'entrada', 21, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(37, 37, NULL, 'entrada', 23, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(38, 38, NULL, 'entrada', 18, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(39, 39, NULL, 'entrada', 33, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(40, 40, NULL, 'entrada', 37, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(41, 41, NULL, 'entrada', 70, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(42, 42, NULL, 'entrada', 105, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(43, 43, NULL, 'entrada', 55, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(44, 44, NULL, 'entrada', 80, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(45, 45, NULL, 'entrada', 90, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(46, 46, NULL, 'entrada', 47, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(47, 47, NULL, 'entrada', 43, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(48, 48, NULL, 'entrada', 63, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(49, 49, NULL, 'entrada', 27, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(50, 50, NULL, 'entrada', 45, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(51, 51, NULL, 'entrada', 135, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(52, 52, NULL, 'entrada', 100, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(53, 53, NULL, 'entrada', 115, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(54, 54, NULL, 'entrada', 37, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(55, 55, NULL, 'entrada', 53, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(56, 56, NULL, 'entrada', 40, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(57, 57, NULL, 'entrada', 155, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(58, 58, NULL, 'entrada', 25, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(59, 59, NULL, 'entrada', 70, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(60, 60, NULL, 'entrada', 215, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(61, 61, NULL, 'entrada', 33, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(62, 62, NULL, 'entrada', 29, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(63, 63, NULL, 'entrada', 19, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(64, 64, NULL, 'entrada', 24, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(65, 65, NULL, 'entrada', 35, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(66, 66, NULL, 'entrada', 22, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(67, 67, NULL, 'entrada', 21, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(68, 68, NULL, 'entrada', 26, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(69, 69, NULL, 'entrada', 49, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
(70, 70, NULL, 'entrada', 31, '2026-03-25 08:00:00', 'Compra inicial fornecedor', 'compra'),
-- Saídas para cada item de pedido (149 registros)
(71, 1, 1, 'saida', 1, '2026-04-01 09:15:00', 'Venda', 'venda'),
(72, 29, 2, 'saida', 1, '2026-04-01 10:30:00', 'Venda', 'venda'),
(73, 33, 3, 'saida', 1, '2026-04-01 10:30:00', 'Venda', 'venda'),
(74, 3, 4, 'saida', 1, '2026-04-01 14:00:00', 'Venda', 'venda'),
(75, 18, 5, 'saida', 1, '2026-04-02 08:45:00', 'Venda', 'venda'),
(76, 31, 6, 'saida', 1, '2026-04-02 11:20:00', 'Venda', 'venda'),
(77, 52, 7, 'saida', 1, '2026-04-02 11:20:00', 'Venda', 'venda'),
(78, 41, 8, 'saida', 1, '2026-04-02 15:10:00', 'Venda', 'venda'),
(79, 4, 9, 'saida', 1, '2026-04-03 09:00:00', 'Venda', 'venda'),
(80, 9, 10, 'saida', 1, '2026-04-03 10:45:00', 'Venda', 'venda'),
(81, 49, 11, 'saida', 1, '2026-04-03 13:30:00', 'Venda', 'venda'),
(82, 11, 12, 'saida', 1, '2026-04-04 08:15:00', 'Venda', 'venda'),
(83, 27, 13, 'saida', 1, '2026-04-04 10:50:00', 'Venda', 'venda'),
(84, 28, 14, 'saida', 1, '2026-04-04 14:25:00', 'Venda', 'venda'),
(85, 33, 15, 'saida', 1, '2026-04-05 09:10:00', 'Venda', 'venda'),
(86, 7, 16, 'saida', 1, '2026-04-05 11:35:00', 'Venda', 'venda'),
(87, 20, 17, 'saida', 1, '2026-04-05 14:00:00', 'Venda', 'venda'),
(88, 25, 18, 'saida', 1, '2026-04-06 08:30:00', 'Venda', 'venda'),
(89, 36, 19, 'saida', 1, '2026-04-06 10:15:00', 'Venda', 'venda'),
(90, 29, 20, 'saida', 1, '2026-04-06 13:45:00', 'Venda', 'venda'),
(91, 17, 21, 'saida', 1, '2026-04-07 09:20:00', 'Venda', 'venda'),
(92, 38, 22, 'saida', 1, '2026-04-07 11:00:00', 'Venda', 'venda'),
(93, 27, 23, 'saida', 1, '2026-04-07 14:30:00', 'Venda', 'venda'),
(94, 10, 24, 'saida', 1, '2026-04-08 08:50:00', 'Venda', 'venda'),
(95, 58, 25, 'saida', 1, '2026-04-08 10:10:00', 'Venda', 'venda'),
(96, 32, 26, 'saida', 1, '2026-04-08 13:20:00', 'Venda', 'venda'),
(97, 59, 27, 'saida', 1, '2026-04-09 08:40:00', 'Venda', 'venda'),
(98, 13, 28, 'saida', 1, '2026-04-09 08:40:00', 'Venda', 'venda'),
(99, 17, 29, 'saida', 1, '2026-04-09 11:15:00', 'Venda', 'venda'),
(100, 53, 30, 'saida', 1, '2026-04-09 11:15:00', 'Venda', 'venda'),
(101, 18, 31, 'saida', 1, '2026-04-09 14:45:00', 'Venda', 'venda'),
(102, 22, 32, 'saida', 1, '2026-04-10 09:30:00', 'Venda', 'venda'),
(103, 40, 33, 'saida', 1, '2026-04-10 11:50:00', 'Venda', 'venda'),
(104, 6, 34, 'saida', 1, '2026-04-10 14:10:00', 'Venda', 'venda'),
(105, 35, 35, 'saida', 1, '2026-04-11 09:00:00', 'Venda', 'venda'),
(106, 12, 36, 'saida', 1, '2026-04-11 10:25:00', 'Venda', 'venda'),
(107, 25, 37, 'saida', 1, '2026-04-11 14:00:00', 'Venda', 'venda'),
(108, 30, 38, 'saida', 1, '2026-04-12 08:15:00', 'Venda', 'venda'),
(109, 11, 39, 'saida', 1, '2026-04-12 10:40:00', 'Venda', 'venda'),
(110, 37, 40, 'saida', 1, '2026-04-12 13:55:00', 'Venda', 'venda'),
(111, 16, 41, 'saida', 1, '2026-04-13 09:30:00', 'Venda', 'venda'),
(112, 16, 42, 'saida', 1, '2026-04-13 11:15:00', 'Venda', 'venda'),
(113, 51, 43, 'saida', 1, '2026-04-13 11:15:00', 'Venda', 'venda'),
(114, 26, 44, 'saida', 1, '2026-04-13 14:30:00', 'Venda', 'venda'),
(115, 39, 45, 'saida', 1, '2026-04-14 08:45:00', 'Venda', 'venda'),
(116, 10, 46, 'saida', 1, '2026-04-14 10:20:00', 'Venda', 'venda'),
(117, 56, 47, 'saida', 1, '2026-04-14 13:10:00', 'Venda', 'venda'),
(118, 20, 48, 'saida', 1, '2026-04-15 09:00:00', 'Venda', 'venda'),
(119, 63, 49, 'saida', 1, '2026-04-15 10:35:00', 'Venda', 'venda'),
(120, 42, 50, 'saida', 1, '2026-04-15 14:00:00', 'Venda', 'venda'),
(121, 58, 51, 'saida', 1, '2026-04-16 08:30:00', 'Venda', 'venda'),
(122, 17, 52, 'saida', 1, '2026-04-16 10:15:00', 'Venda', 'venda'),
(123, 57, 53, 'saida', 1, '2026-04-16 10:15:00', 'Venda', 'venda'),
(124, 28, 54, 'saida', 1, '2026-04-16 13:40:00', 'Venda', 'venda'),
(125, 1, 55, 'saida', 1, '2026-04-17 09:10:00', 'Venda', 'venda'),
(126, 9, 56, 'saida', 1, '2026-04-17 11:25:00', 'Venda', 'venda'),
(127, 35, 57, 'saida', 1, '2026-04-17 14:00:00', 'Venda', 'venda'),
(128, 42, 58, 'saida', 1, '2026-04-18 08:50:00', 'Venda', 'venda'),
(129, 31, 59, 'saida', 1, '2026-04-18 10:30:00', 'Venda', 'venda'),
(130, 49, 60, 'saida', 1, '2026-04-18 13:15:00', 'Venda', 'venda'),
(131, 32, 61, 'saida', 1, '2026-04-19 09:00:00', 'Venda', 'venda'),
(132, 29, 62, 'saida', 1, '2026-04-19 10:45:00', 'Venda', 'venda'),
(133, 14, 63, 'saida', 1, '2026-04-19 14:20:00', 'Venda', 'venda'),
(134, 56, 64, 'saida', 1, '2026-04-20 09:30:00', 'Venda', 'venda'),
(135, 11, 65, 'saida', 1, '2026-04-20 11:10:00', 'Venda', 'venda'),
(136, 31, 66, 'saida', 1, '2026-04-20 14:00:00', 'Venda', 'venda'),
(137, 9, 67, 'saida', 1, '2026-04-21 08:40:00', 'Venda', 'venda'),
(138, 25, 68, 'saida', 1, '2026-04-21 10:25:00', 'Venda', 'venda'),
(139, 32, 69, 'saida', 1, '2026-04-21 13:50:00', 'Venda', 'venda'),
(140, 14, 70, 'saida', 1, '2026-04-22 09:15:00', 'Venda', 'venda'),
(141, 40, 71, 'saida', 1, '2026-04-22 11:30:00', 'Venda', 'venda'),
(142, 44, 72, 'saida', 1, '2026-04-22 14:10:00', 'Venda', 'venda'),
(143, 10, 73, 'saida', 1, '2026-04-23 08:55:00', 'Venda', 'venda'),
(144, 8, 74, 'saida', 1, '2026-04-23 10:40:00', 'Venda', 'venda'),
(145, 18, 75, 'saida', 1, '2026-04-23 13:25:00', 'Venda', 'venda'),
(146, 35, 76, 'saida', 1, '2026-04-24 09:00:00', 'Venda', 'venda'),
(147, 4, 77, 'saida', 1, '2026-04-24 10:50:00', 'Venda', 'venda'),
(148, 13, 78, 'saida', 1, '2026-04-24 14:30:00', 'Venda', 'venda'),
(149, 30, 79, 'saida', 1, '2026-04-25 08:20:00', 'Venda', 'venda'),
(150, 9, 80, 'saida', 1, '2026-04-25 10:15:00', 'Venda', 'venda'),
(151, 25, 81, 'saida', 1, '2026-04-25 13:45:00', 'Venda', 'venda'),
(152, 59, 82, 'saida', 1, '2026-04-26 09:10:00', 'Venda', 'venda'),
(153, 31, 83, 'saida', 1, '2026-04-26 11:25:00', 'Venda', 'venda'),
(154, 53, 84, 'saida', 1, '2026-04-26 14:00:00', 'Venda', 'venda'),
(155, 6, 85, 'saida', 1, '2026-04-27 08:45:00', 'Venda', 'venda'),
(156, 26, 86, 'saida', 1, '2026-04-27 10:30:00', 'Venda', 'venda'),
(157, 29, 87, 'saida', 1, '2026-04-27 13:15:00', 'Venda', 'venda'),
(158, 16, 88, 'saida', 1, '2026-04-28 09:00:00', 'Venda', 'venda'),
(159, 44, 89, 'saida', 1, '2026-04-28 09:00:00', 'Venda', 'venda'),
(160, 9, 90, 'saida', 1, '2026-04-28 10:50:00', 'Venda', 'venda'),
(161, 17, 91, 'saida', 1, '2026-04-28 14:20:00', 'Venda', 'venda'),
(162, 32, 92, 'saida', 1, '2026-04-29 08:30:00', 'Venda', 'venda'),
(163, 52, 93, 'saida', 1, '2026-04-29 10:15:00', 'Venda', 'venda'),
(164, 17, 94, 'saida', 1, '2026-04-29 13:40:00', 'Venda', 'venda'),
(165, 3, 95, 'saida', 1, '2026-04-30 09:10:00', 'Venda', 'venda'),
(166, 18, 96, 'saida', 1, '2026-04-30 10:45:00', 'Venda', 'venda'),
(167, 14, 97, 'saida', 1, '2026-04-30 14:00:00', 'Venda', 'venda'),
(168, 49, 98, 'saida', 1, '2026-04-05 09:00:00', 'Venda cancelada', 'venda'),
(169, 1, 99, 'saida', 1, '2026-04-08 11:00:00', 'Venda cancelada', 'venda'),
(170, 44, 100, 'saida', 1, '2026-04-12 10:00:00', 'Venda cancelada', 'venda'),
(171, 33, 101, 'saida', 1, '2026-04-15 14:30:00', 'Venda cancelada', 'venda'),
(172, 35, 102, 'saida', 1, '2026-04-18 09:45:00', 'Venda cancelada', 'venda'),
(173, 29, 103, 'saida', 1, '2026-04-18 09:45:00', 'Venda cancelada', 'venda'),
(174, 17, 104, 'saida', 1, '2026-04-20 14:00:00', 'Venda cancelada', 'venda'),
(175, 10, 105, 'saida', 1, '2026-04-22 10:30:00', 'Venda cancelada', 'venda'),
(176, 26, 106, 'saida', 1, '2026-04-25 08:15:00', 'Venda cancelada', 'venda'),
(177, 32, 107, 'saida', 1, '2026-04-10 09:00:00', 'Venda devolvida', 'venda'),
(178, 18, 108, 'saida', 1, '2026-04-12 10:30:00', 'Venda devolvida', 'venda'),
(179, 3, 109, 'saida', 1, '2026-04-14 14:00:00', 'Venda devolvida', 'venda'),
(180, 31, 110, 'saida', 1, '2026-04-18 11:15:00', 'Venda devolvida', 'venda'),
(181, 17, 111, 'saida', 1, '2026-04-20 09:45:00', 'Venda devolvida', 'venda'),
(182, 4, 112, 'saida', 1, '2026-04-22 13:30:00', 'Venda devolvida', 'venda'),
(183, 9, 113, 'saida', 1, '2026-05-01 09:00:00', 'Venda', 'venda'),
(184, 18, 114, 'saida', 1, '2026-05-01 10:30:00', 'Venda', 'venda'),
(185, 6, 115, 'saida', 1, '2026-05-01 14:00:00', 'Venda', 'venda'),
(186, 11, 116, 'saida', 1, '2026-05-02 08:45:00', 'Venda', 'venda'),
(187, 29, 117, 'saida', 1, '2026-05-02 10:20:00', 'Venda', 'venda'),
(188, 25, 118, 'saida', 1, '2026-05-02 13:50:00', 'Venda', 'venda'),
(189, 31, 119, 'saida', 1, '2026-05-03 09:15:00', 'Venda', 'venda'),
(190, 49, 120, 'saida', 1, '2026-05-03 10:40:00', 'Venda', 'venda'),
(191, 20, 121, 'saida', 1, '2026-05-03 14:10:00', 'Venda', 'venda'),
(192, 18, 122, 'saida', 1, '2026-05-04 08:30:00', 'Venda', 'venda'),
(193, 32, 123, 'saida', 1, '2026-05-04 10:15:00', 'Venda', 'venda'),
(194, 17, 124, 'saida', 1, '2026-05-04 13:45:00', 'Venda', 'venda'),
(195, 26, 125, 'saida', 1, '2026-05-05 09:00:00', 'Venda', 'venda'),
(196, 7, 126, 'saida', 1, '2026-05-05 10:35:00', 'Venda', 'venda'),
(197, 11, 127, 'saida', 1, '2026-05-05 14:00:00', 'Venda', 'venda'),
(198, 35, 128, 'saida', 1, '2026-04-03 15:00:00', 'Venda', 'venda'),
(199, 12, 129, 'saida', 1, '2026-04-10 16:00:00', 'Venda', 'venda'),
(200, 25, 130, 'saida', 1, '2026-04-15 15:30:00', 'Venda', 'venda'),
(201, 16, 131, 'saida', 1, '2026-04-17 15:00:00', 'Venda', 'venda'),
(202, 9, 132, 'saida', 1, '2026-04-20 15:30:00', 'Venda', 'venda'),
(203, 49, 133, 'saida', 1, '2026-04-22 15:00:00', 'Venda', 'venda'),
(204, 18, 134, 'saida', 1, '2026-04-24 15:30:00', 'Venda', 'venda'),
(205, 30, 135, 'saida', 1, '2026-04-01 16:00:00', 'Venda', 'venda'),
(206, 57, 136, 'saida', 1, '2026-04-08 16:30:00', 'Venda', 'venda'),
(207, 40, 137, 'saida', 1, '2026-04-12 16:00:00', 'Venda', 'venda'),
(208, 39, 138, 'saida', 1, '2026-04-19 16:30:00', 'Venda', 'venda'),
(209, 31, 139, 'saida', 1, '2026-04-23 15:00:00', 'Venda', 'venda'),
(210, 1, 140, 'saida', 1, '2026-04-25 16:00:00', 'Venda', 'venda'),
(211, 9, 141, 'saida', 1, '2026-04-28 15:30:00', 'Venda', 'venda'),
(212, 5, 142, 'saida', 1, '2026-05-01 15:00:00', 'Venda', 'venda'),
(213, 20, 143, 'saida', 1, '2026-05-01 15:00:00', 'Venda', 'venda'),
(214, 10, 144, 'saida', 1, '2026-05-02 15:30:00', 'Venda', 'venda'),
(215, 22, 145, 'saida', 1, '2026-04-27 14:00:00', 'Venda', 'venda'),
(216, 42, 146, 'saida', 1, '2026-04-15 16:30:00', 'Venda', 'venda'),
(217, 14, 147, 'saida', 1, '2026-04-20 16:00:00', 'Venda', 'venda'),
(218, 15, 148, 'saida', 1, '2026-04-22 16:30:00', 'Venda', 'venda'),
(219, 9, 149, 'saida', 1, '2026-04-30 15:30:00', 'Venda', 'venda')
ON CONFLICT (id_movimento) DO UPDATE SET
    id_estoque = EXCLUDED.id_estoque,
    id_item_pedido = EXCLUDED.id_item_pedido,
    tipo_movimento = EXCLUDED.tipo_movimento,
    quantidade = EXCLUDED.quantidade,
    data_movimento = EXCLUDED.data_movimento,
    observacao = EXCLUDED.observacao,
    origem_movimento = EXCLUDED.origem_movimento;

COMMIT;
