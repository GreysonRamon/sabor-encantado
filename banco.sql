-- ==========================================================================
-- SABOR ENCANTADO — criação do banco de dados (MySQL)
-- --------------------------------------------------------------------------
-- COMO USAR (no XAMPP):
-- 1. Abra o phpMyAdmin (http://localhost/phpmyadmin).
-- 2. Clique na aba "Importar".
-- 3. Escolha este arquivo (banco.sql) e clique em "Executar".
-- Pronto: o banco "sabor_encantado_db" e a tabela "produtos" serão
-- criados com 3 produtos de exemplo. Apague os exemplos e cadastre
-- os produtos reais na aba "Inserir" da tabela produtos.
--
-- O QUE CADA COLUNA SIGNIFICA:
-- id         número do produto (criado sozinho, um por um)
-- nome       nome do produto, ex.: "Coxinha de frango (cento)"
-- categoria  grupo do produto, ex.: "Salgados", "Doces", "Kits Festa"
-- preco      preço com 2 casas decimais, ex.: 45.00
-- descricao  texto curto que aparece no cartão do produto
-- tem_opcao  1 = o produto tem escolha (ex.: frito ou congelado),
--            0 = não tem escolha
-- ==========================================================================

CREATE DATABASE IF NOT EXISTS sabor_encantado_db
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE sabor_encantado_db;

CREATE TABLE IF NOT EXISTS produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    categoria VARCHAR(80) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    descricao TEXT,
    tem_opcao TINYINT(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Produtos de exemplo (apague e cadastre os reais):
INSERT INTO produtos (nome, categoria, preco, descricao, tem_opcao) VALUES
('Coxinha de frango (cento)', 'Salgados', 45.00, 'Cento de coxinhas de frango fritas na hora.', 1),
('Brigadeiro gourmet (cento)', 'Doces', 60.00, 'Cento de brigadeiros gourmet.', 0),
('Kit festa pequeno (100 pessoas)', 'Kits Festa', 299.90, 'Kit festa para 100 pessoas: salgados, doces e bolo.', 0);
