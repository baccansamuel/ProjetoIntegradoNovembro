-- Dados de exemplo: Estela Bolos e Doces
USE estela_bi;

-- Categorias
INSERT INTO categoria (nome) VALUES ('Laticínios');
INSERT INTO categoria (nome) VALUES ('Ovos');
INSERT INTO categoria (nome) VALUES ('Farinhas e Grãos');
INSERT INTO categoria (nome) VALUES ('Açúcares e Adoçantes');
INSERT INTO categoria (nome) VALUES ('Chocolates e Cacau');
INSERT INTO categoria (nome) VALUES ('Frutas e Polpas');
INSERT INTO categoria (nome) VALUES ('Embalagens');

-- Fornecedores
INSERT INTO fornecedor (nome, telefone) VALUES ('Atacado', NULL);
INSERT INTO fornecedor (nome, telefone) VALUES ('Supermercado', NULL);
INSERT INTO fornecedor (nome, telefone) VALUES ('Hortifrúti', NULL);
INSERT INTO fornecedor (nome, telefone) VALUES ('Casa de embalagens', NULL);

-- Insumos
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Leite condensado (lata 395g)', 1, 'lata', 8.50, 29.0, 109.5, 1);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Creme de leite (caixa 200g)', 1, 'un', 4.50, 7.0, 11.0, 1);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Leite integral', 1, 'L', 5.20, 4.2, 17.1, 2);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Manteiga', 1, 'kg', 42.00, 1.5, 5.25, 2);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Leite Ninho (lata 380g)', 1, 'lata', 21.00, 2.0, 2.3, 1);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Ovos', 2, 'un', 0.85, 32.0, 125.0, 2);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Farinha de trigo', 3, 'kg', 5.50, 3.5, 7.1, 1);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Açúcar refinado', 4, 'kg', 4.80, 3.15, 12.5, 1);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Chocolate', 5, 'kg', 42.00, 1.05, 5.5, 1);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Creme de avelã', 5, 'kg', 45.00, 0.15, 1.0, 1);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Morango', 6, 'kg', 15.00, 2.45, 10.05, 3);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Uva', 6, 'kg', 12.00, 1.5, 2.5, 3);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Cereja', 6, 'un', 0.15, 100.0, 100.0, 2);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Coco ralado', 6, 'kg', 22.00, 0.65, 0.48, 1);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Forminha de docinho', 7, 'un', 0.12, 300.0, 623.0, 4);
INSERT INTO insumo (nome, id_categoria, unidade, custo_unitario, estoque_minimo, qtd_atual, id_fornecedor) VALUES ('Caixa para bolo', 7, 'un', 2.80, 8.0, 20.0, 4);

-- Receitas
INSERT INTO receita (nome, rendimento, preco_venda) VALUES ('Bolo de festa 25 fatias', 25, 200.00);
INSERT INTO receita (nome, rendimento, preco_venda) VALUES ('Bolo de festa 35 fatias', 35, 250.00);
INSERT INTO receita (nome, rendimento, preco_venda) VALUES ('Bolo de festa 55 fatias (M)', 55, 350.00);
INSERT INTO receita (nome, rendimento, preco_venda) VALUES ('Bolo de festa 75 fatias (G)', 75, 450.00);
INSERT INTO receita (nome, rendimento, preco_venda) VALUES ('Brigadeiro (cento)', 100, 150.00);
INSERT INTO receita (nome, rendimento, preco_venda) VALUES ('Beijinho (cento)', 100, 150.00);
INSERT INTO receita (nome, rendimento, preco_venda) VALUES ('Docinho de uva (cento)', 100, 160.00);
INSERT INTO receita (nome, rendimento, preco_venda) VALUES ('Copinho de avelã com cereja (cento)', 100, 180.00);

-- Ficha técnica: Bolo 25 fatias
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (1, 7, 0.4);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (1, 6, 4);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (1, 3, 0.5);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (1, 8, 0.375);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (1, 4, 0.175);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (1, 1, 2.5);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (1, 2, 1);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (1, 9, 0.075);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (1, 11, 0.3);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (1, 16, 1);

-- Ficha técnica: Bolo 35 fatias
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (2, 7, 0.56);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (2, 6, 5);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (2, 3, 0.7);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (2, 8, 0.525);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (2, 4, 0.245);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (2, 1, 3.5);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (2, 2, 1);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (2, 9, 0.105);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (2, 11, 0.42);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (2, 16, 1);

-- Ficha técnica: Bolo 55 fatias (M)
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (3, 7, 0.88);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (3, 6, 8);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (3, 3, 1.1);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (3, 8, 0.825);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (3, 4, 0.385);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (3, 1, 5.5);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (3, 2, 2);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (3, 9, 0.165);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (3, 11, 0.66);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (3, 5, 0.5);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (3, 16, 1);

-- Ficha técnica: Bolo 75 fatias (G)
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (4, 7, 1.2);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (4, 6, 11);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (4, 3, 1.5);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (4, 8, 1.125);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (4, 4, 0.525);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (4, 1, 7.5);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (4, 2, 2);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (4, 9, 0.225);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (4, 11, 0.9);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (4, 5, 0.5);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (4, 16, 1);

-- Ficha técnica: Docinhos (cento)
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (5, 1, 2.5);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (5, 2, 1);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (5, 9, 0.18);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (5, 4, 0.05);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (5, 15, 100);

INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (6, 1, 2.5);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (6, 14, 0.25);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (6, 4, 0.05);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (6, 8, 0.1);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (6, 15, 100);

INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (7, 1, 2.5);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (7, 5, 0.5);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (7, 12, 0.4);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (7, 15, 100);

INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (8, 1, 1.5);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (8, 10, 0.25);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (8, 9, 0.3);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (8, 2, 1);
INSERT INTO item_receita (id_receita, id_insumo, quantidade) VALUES (8, 13, 100);

-- Movimentações de estoque (Entradas, Baixas e Perdas - 30 registros)
-- Entradas (Compras)
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (1, 'ENTRADA', 60, '2026-10-05', NULL, 'Compra mensal');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (2, 'ENTRADA', 25, '2026-10-05', NULL, 'Compra mensal');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (4, 'ENTRADA', 6, '2026-10-05', NULL, 'Compra mensal');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (6, 'ENTRADA', 120, '2026-10-10', NULL, 'Reposição');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (11, 'ENTRADA', 12, '2026-10-12', NULL, 'Compra feira');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (12, 'ENTRADA', 4, '2026-11-03', NULL, 'Compra feira');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (9, 'ENTRADA', 5, '2026-11-05', NULL, 'Compra mensal');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (15, 'ENTRADA', 1000, '2026-11-08', NULL, 'Compra embalagens');

-- Baixas (Uso na produção)
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (1, 'BAIXA', 25, '2026-10-15', 1, NULL);
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (6, 'BAIXA', 40, '2026-10-15', 1, NULL);
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (11, 'BAIXA', 3, '2026-10-18', 2, NULL);
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (1, 'BAIXA', 30, '2026-10-25', 5, NULL);
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (9, 'BAIXA', 2, '2026-11-10', 5, NULL);
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (12, 'BAIXA', 1.6, '2026-11-12', 7, NULL);
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (14, 'BAIXA', 1.5, '2026-11-15', 6, NULL);
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (16, 'BAIXA', 18, '2026-11-20', 3, NULL);

-- Perdas e Sobras
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (1, 'PERDA', 12, '2026-10-20', NULL, 'Perda no preparo');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (4, 'PERDA', 1.5, '2026-10-20', NULL, 'Perda no preparo');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (11, 'PERDA', 2.5, '2026-10-22', NULL, 'Perda no preparo');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (6, 'PERDA', 24, '2026-10-25', NULL, 'Perda no preparo');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (2, 'PERDA', 8, '2026-10-28', NULL, 'Perda no preparo');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (9, 'PERDA', 1, '2026-11-02', NULL, 'Perda no preparo');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (12, 'PERDA', 0.4, '2026-11-05', NULL, 'Perda no preparo');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (1, 'PERDA', 15, '2026-11-12', NULL, 'Sobra de produção');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (7, 'PERDA', 4, '2026-11-14', NULL, 'Sobra de produção');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (8, 'PERDA', 5, '2026-11-14', NULL, 'Sobra de produção');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (3, 'PERDA', 6, '2026-11-18', NULL, 'Sobra de produção');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (5, 'PERDA', 2, '2026-11-20', NULL, 'Sobra de produção');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (14, 'PERDA', 0.5, '2026-11-22', NULL, 'Perda no preparo');
INSERT INTO movimentacao_estoque (id_insumo, tipo, quantidade, data_mov, id_receita, motivo) VALUES (16, 'PERDA', 5, '2026-11-25', NULL, 'Sobra de produção');
