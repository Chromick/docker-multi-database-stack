-- mysql-init/01_schema.sql
-- Este script é executado automaticamente na primeira inicialização do MySQL

USE labdb;

-- Tabela de usuários
CREATE TABLE IF NOT EXISTS usuarios (
  id          INT          AUTO_INCREMENT PRIMARY KEY,
  nome        VARCHAR(100) NOT NULL,
  email       VARCHAR(150) NOT NULL UNIQUE,
  telefone    VARCHAR(20),
  criado_em   DATETIME     DEFAULT CURRENT_TIMESTAMP,
  atualizado  DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tabela de pedidos (relacionada a usuários)
CREATE TABLE IF NOT EXISTS pedidos (
  id           INT          AUTO_INCREMENT PRIMARY KEY,
  usuario_id   INT          NOT NULL,
  produto_ref  VARCHAR(50)  COMMENT 'ID do produto no MongoDB',
  quantidade   INT          NOT NULL DEFAULT 1,
  valor_total  DECIMAL(10,2) NOT NULL,
  status       ENUM('pendente','pago','cancelado') DEFAULT 'pendente',
  criado_em    DATETIME     DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

-- Dados de exemplo
INSERT INTO usuarios (nome, email, telefone) VALUES
  ('Ana Souza',    'ana.souza@email.com',   '(11) 91234-5678'),
  ('Carlos Lima',  'carlos.lima@email.com', '(21) 98765-4321'),
  ('Mariana Reis', 'mariana@email.com',     '(31) 99000-1111');

INSERT INTO pedidos (usuario_id, produto_ref, quantidade, valor_total, status) VALUES
  (1, 'notebook_dell_001',    1, 4599.90, 'pago'),
  (1, 'mouse_logitech_001',   2, 1199.80, 'pago'),
  (2, 'teclado_keychron_001', 1,  799.00, 'pendente'),
  (3, 'notebook_dell_001',    1, 4599.90, 'pendente');

SELECT CONCAT('✅ MySQL inicializado! ', COUNT(*), ' usuários criados.') AS status FROM usuarios;
