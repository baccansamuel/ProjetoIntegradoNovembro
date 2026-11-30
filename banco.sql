-- Banco de dados: Estela Bolos e Doces
-- Autor: Samuel Baccan Noronha

DROP DATABASE IF EXISTS estela_bi;
CREATE DATABASE estela_bi;
USE estela_bi;

CREATE TABLE categoria (
  id_categoria INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(60) NOT NULL
);

CREATE TABLE fornecedor (
  id_fornecedor INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100) NOT NULL,
  telefone VARCHAR(20)
);

CREATE TABLE insumo (
  id_insumo INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100) NOT NULL,
  id_categoria INT NOT NULL,
  unidade VARCHAR(10) NOT NULL,
  custo_unitario DECIMAL(10,2) NOT NULL,
  estoque_minimo DECIMAL(10,3) NOT NULL,
  qtd_atual DECIMAL(10,3) NOT NULL,
  id_fornecedor INT NOT NULL,
  FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria),
  FOREIGN KEY (id_fornecedor) REFERENCES fornecedor(id_fornecedor)
);

CREATE TABLE receita (
  id_receita INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100) NOT NULL,
  rendimento INT NOT NULL,
  preco_venda DECIMAL(10,2) NOT NULL
);

CREATE TABLE item_receita (
  id_item INT PRIMARY KEY AUTO_INCREMENT,
  id_receita INT NOT NULL,
  id_insumo INT NOT NULL,
  quantidade DECIMAL(10,3) NOT NULL,
  FOREIGN KEY (id_receita) REFERENCES receita(id_receita),
  FOREIGN KEY (id_insumo) REFERENCES insumo(id_insumo)
);

CREATE TABLE movimentacao_estoque (
  id_mov INT PRIMARY KEY AUTO_INCREMENT,
  id_insumo INT NOT NULL,
  tipo VARCHAR(20) NOT NULL,
  quantidade DECIMAL(10,3) NOT NULL,
  data_mov DATE NOT NULL,
  id_receita INT NULL,
  motivo VARCHAR(80) NULL,
  FOREIGN KEY (id_insumo) REFERENCES insumo(id_insumo),
  FOREIGN KEY (id_receita) REFERENCES receita(id_receita)
);

-- Consultas (Views) para o Power BI

CREATE VIEW vw_insumos_abaixo_minimo AS
SELECT insumo.nome, categoria.nome AS categoria, insumo.qtd_atual, insumo.estoque_minimo, fornecedor.nome AS fornecedor
FROM insumo
JOIN categoria ON categoria.id_categoria = insumo.id_categoria
JOIN fornecedor ON fornecedor.id_fornecedor = insumo.id_fornecedor
WHERE insumo.qtd_atual < insumo.estoque_minimo;

CREATE VIEW vw_custo_receita AS
SELECT receita.nome AS receita, receita.preco_venda,
       SUM(item_receita.quantidade * insumo.custo_unitario) AS custo_total
FROM receita
JOIN item_receita ON item_receita.id_receita = receita.id_receita
JOIN insumo ON insumo.id_insumo = item_receita.id_insumo
GROUP BY receita.id_receita, receita.nome, receita.preco_venda;

CREATE VIEW vw_perdas_financeiras AS
SELECT movimentacao_estoque.data_mov, insumo.nome AS insumo, movimentacao_estoque.motivo,
       movimentacao_estoque.quantidade, (movimentacao_estoque.quantidade * insumo.custo_unitario) AS valor_perdido
FROM movimentacao_estoque
JOIN insumo ON insumo.id_insumo = movimentacao_estoque.id_insumo
WHERE movimentacao_estoque.tipo = 'PERDA';

CREATE VIEW vw_consumo_mensal AS
SELECT MONTH(movimentacao_estoque.data_mov) AS mes, insumo.nome AS insumo,
       SUM(movimentacao_estoque.quantidade) AS qtd_consumida,
       SUM(movimentacao_estoque.quantidade * insumo.custo_unitario) AS custo_consumo
FROM movimentacao_estoque
JOIN insumo ON insumo.id_insumo = movimentacao_estoque.id_insumo
WHERE movimentacao_estoque.tipo = 'BAIXA'
GROUP BY mes, insumo.nome;
