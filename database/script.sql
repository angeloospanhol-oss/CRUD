CREATE DATABASE IF NOT EXISTS achados_perdidos;
USE achados_perdidos;

CREATE TABLE itens (
	id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    descricao TEXT,
    local_encontrado VARCHAR(100) NOT NULL,
    data_encontro DATE NOT NULL,
    STATUS ENUM('Disponivel', 'Devolvido') NOT NULL DEFAULT 'Disponivel',
    retirado_por VARCHAR(100) DEFAULT NULL
);

-- Inserindo registros iniciais para testar a leitura (Read)
INSERT INTO itens (titulo, descricao, local_encontrado, data_encontro) VALUES
('Garrafa Térmica Azul', 'Marca Stanley com adesivo de foguete', 'Quadra de Esportes', '2026-11-20'),
('Caderno de Cálculo'  , 'Capa Preta, espiral sem nome'        , 'Laboratório 03'    , '2026-11-21'),
('Casaco Moletom Cinza', 'Tamanho M, encontrado na cadeira'    , 'Auditório'         , '2026-11-22');