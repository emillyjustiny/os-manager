-- OS Manager Black Database Schema
-- Sistema de Ordem de Serviço
CREATE DATABASE IF NOT EXISTS techseg_os CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE techseg_os;

-- Tabela de tipos de serviços (códigos fixos) - SEM DEPENDÊNCIAS
CREATE TABLE service_types (
  code VARCHAR(6) PRIMARY KEY,
  description VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabela de tipos de técnicos - SEM DEPENDÊNCIAS
CREATE TABLE tecnico_types (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT NULL,
  active TINYINT(1) NOT NULL DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabela de usuários do sistema - DEPENDE DE tecnico_types
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  password VARCHAR(255) NULL COMMENT 'NULL se usar apenas Google OAuth',
  google_id VARCHAR(255) NULL UNIQUE COMMENT 'ID do Google OAuth',
  google_email VARCHAR(255) NULL COMMENT 'Email do Google',
  role ENUM('admin','tecnico','usuario') NOT NULL DEFAULT 'usuario',
  tecnico_type_id INT NULL COMMENT 'Tipo de técnico associado',
  active TINYINT(1) NOT NULL DEFAULT 1,
  last_login TIMESTAMP NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (tecnico_type_id) REFERENCES tecnico_types(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabela de ordens de serviço - DEPENDE DE service_types E users
CREATE TABLE orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  service_code VARCHAR(6) NOT NULL,
  status ENUM('Pendente','Em Execução','Executado') NOT NULL DEFAULT 'Pendente',
  priority ENUM('Baixa','Normal','Alta','Urgente') NOT NULL DEFAULT 'Normal',
  description TEXT NULL,
  request_date DATE NULL,
  deadline_date DATE NULL,
  created_by INT NULL,
  tecnico_id INT NULL COMMENT 'ID do usuário técnico responsável dentro do OS Manager',
  cliente_id INT NULL COMMENT 'ID interno do cliente, se aplicável',
  assigned_user_id INT NULL COMMENT 'Usuário interno responsável pela execução',
  funcionario_nome VARCHAR(255) NULL COMMENT 'Contato ou referência do cliente',
  cliente_nome VARCHAR(255) NULL COMMENT 'Nome do cliente/empresa',
  started_at DATETIME NULL COMMENT 'Data/hora quando mudou para Em Execução (automático)',
  completed_at DATETIME NULL COMMENT 'Data/hora quando mudou para Executado (automático)',
  timing_manually_set_by INT NULL COMMENT 'ID do admin que alterou manualmente o timing',
  opened_at DATETIME NULL COMMENT 'Data/hora quando OS foi aberta (automático)',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (service_code) REFERENCES service_types(code),
  FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL,
  FOREIGN KEY (tecnico_id) REFERENCES users(id) ON DELETE SET NULL,
  FOREIGN KEY (assigned_user_id) REFERENCES users(id) ON DELETE SET NULL,
  FOREIGN KEY (timing_manually_set_by) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabela de imagens das ordens - DEPENDE DE orders
CREATE TABLE order_images (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  filename VARCHAR(255) NOT NULL,
  original_name VARCHAR(255) NOT NULL,
  image_type ENUM('geral','execucao','executado') NOT NULL DEFAULT 'geral' COMMENT 'Tipo: geral, em execução ou executado',
  uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabela de assinaturas digitais - DEPENDE DE orders
CREATE TABLE order_signatures (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  signature_type ENUM('tecnico','cliente') NOT NULL,
  signature_data TEXT NOT NULL COMMENT 'Base64 da assinatura',
  signed_by_name VARCHAR(255) NOT NULL,
  signed_by_id INT NULL COMMENT 'ID do técnico ou cliente',
  signed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabela de notificações - DEPENDE DE users E orders
CREATE TABLE notifications (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NULL COMMENT 'NULL = notificação para todos',
  order_id INT NULL,
  type ENUM('new_order','order_updated','order_completed','system') NOT NULL DEFAULT 'system',
  title VARCHAR(255) NOT NULL,
  message TEXT NOT NULL,
  read_at DATETIME NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- População inicial dos tipos de serviço
INSERT INTO service_types (code, description) VALUES
('000001','INSTALACAO DE PABX'),
('000002','INSTALACAO DE CAMERAS'),
('000003','INSTALACAO DE INTERFONE'),
('000004','MANUTENCAO EM CAMERAS'),
('000005','MANUTENCAO EM ALARME'),
('000006','MANUTENCAO EM CERCA ELETRICA'),
('000007','MANUTENCAO EM PABX'),
('000008','INSTALACAO DE ALARME'),
('000009','SEGURANCA DIVERSOS'),
('000010','INSTALACAO DE MOTOR'),
('000011','MANUTENCAO EM MOTOR'),
('000012','CONFIGURACAO ACESSO REMOTO/LOCAL'),
('000013','CONFIGURACAO DE CONTROLE'),
('000014','INSTALACAO DE CENTRAL PABX'),
('000015','INSTALACAO DE CONCERTINA'),
('000016','MANUTENCAO EM PABX'),
('000017','DESISTALACAO DE CONCERTINA'),
('000018','DESISTALACAO DE CAMERAS'),
('000019','MANUTENCAO EM INTERFONE'),
('000020','MANUTENCAO NA LOJA'),
('000021','TROCA DE COMPONENTES'),
('000022','ORÇAMENTO'),
('000023','MANUTENCAO EM REDE'),
('000024','SERVICO DE INFORMATICA');

-- Usuários padrão do sistema
INSERT INTO users (name, email, password, role) VALUES
('Administrador OS Manager', 'admin@osmanager.black', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin'),
('Técnico OS Manager', 'tecnico@osmanager.black', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'tecnico');