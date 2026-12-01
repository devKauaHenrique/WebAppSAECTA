
-- =========================================
-- BANCO DE DADOS SAE-CTA
-- Sistema de Gerenciamento de Atendimentos
-- Autores: Abner Ferreira, Kauã Henrique, Kauê Lauredo, Pedro Paulo e Raquel Menezes
-- =========================================


-- CRIAÇÃO DO BANCO DE DADOS
CREATE DATABASE IF NOT EXISTS gerenciamento 
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE gerenciamento;

-- TABELA USUÁRIOS (Módulo 1)
-- (Quem acessa o sistema: Diretores, Administrativos, Enfermeiros e Médicos)
CREATE TABLE usuarios (
    id_usuario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE, -- UNIQUE: Não repete CPF
    email VARCHAR(100),
    telefone VARCHAR(20),
    login VARCHAR(50) NOT NULL UNIQUE, -- UNIQUE: Não repetir o mesmo login 
    senha VARCHAR(255) NOT NULL,
    cargo VARCHAR(50),
    status VARCHAR(20) NOT NULL DEFAULT 'ATIVO',
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- TABELA PACIENTES (Módulo 2)
-- Pessoas atendidas no SAE-CTA.
CREATE TABLE pacientes (
    id_paciente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    nome_social VARCHAR(100),
    cpf VARCHAR(14) UNIQUE, -- UNIQUE: Não repete CPF
    data_nascimento DATE,
    sexo VARCHAR(20),
    telefone VARCHAR(20),
    email VARCHAR(100),
    endereco VARCHAR(150),
    cidade VARCHAR(100),
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- TABELA ATENDIMENTOS (Módulo 3)
-- Liga um paciente a um usuário (Quem o atendeu).
-- Um paciente tem vários atendimentos; um usuário realiza vários atendimentos.
CREATE TABLE atendimentos (
    id_atendimento INT PRIMARY KEY AUTO_INCREMENT,
    paciente_id INT NOT NULL,
    usuario_id INT NOT NULL,
    data_atendimento DATETIME DEFAULT CURRENT_TIMESTAMP,
    tipo_atendimento VARCHAR(100),
    motivo TEXT,
    status VARCHAR(30) NOT NULL DEFAULT 'ABERTO',
    observacao TEXT,
    prioridade VARCHAR(30) NOT NULL DEFAULT 'MEDIA',
    data_encerramento DATETIME,

    CONSTRAINT fk_atendimento_paciente
    FOREIGN KEY (paciente_id)
    REFERENCES pacientes(id_paciente),

    CONSTRAINT fk_atendimento_usuario
    FOREIGN KEY (usuario_id)
    REFERENCES usuarios(id_usuario)
);

-- TABELA CONSULTAS (Módulo 4)
-- UM atendimento possui UMA consulta
CREATE TABLE consultas (
    id_consulta INT PRIMARY KEY AUTO_INCREMENT,
    atendimento_id INT NOT NULL UNIQUE,
    sintomas TEXT,
    diagnostico TEXT,
    encaminhamento TEXT,
    medicamentos TEXT,
    observacoes TEXT,
    retorno DATE,
    profissional VARCHAR(100),
    data_consulta DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_consulta_atendimento
    FOREIGN KEY (atendimento_id)
    REFERENCES atendimentos(id_atendimento)
    ON DELETE CASCADE
);

-- TABELA EXAMES (Módulo 5)
-- UM atendimento pode ter VÁRIOS exames
CREATE TABLE exames (
    id_exame INT PRIMARY KEY AUTO_INCREMENT,
    atendimento_id INT NOT NULL,
    tipo_exame VARCHAR(100),
    data_solicitacao DATE DEFAULT (CURRENT_DATE),
    data_resultado DATE,
    resultado TEXT,
    laboratorio VARCHAR(100),
    status VARCHAR(30) NOT NULL DEFAULT 'SOLICITADO',
    observacoes TEXT,
    profissional_solicitante VARCHAR(100),

    CONSTRAINT fk_exame_atendimento
    FOREIGN KEY (atendimento_id)
    REFERENCES atendimentos(id_atendimento)
    ON DELETE CASCADE
);

-- Login de teste:  admin / admin123
INSERT INTO usuarios (nome, cpf, email, telefone, login, senha, cargo, status) VALUES
('Administrador Teste', '111.111.111-11', 'admin@teste.com',   '(11) 90000-0001', 'admin',   SHA2('admin123', 256), 'ADMINISTRATIVO', 'ATIVO');

-- Paciente de teste:
INSERT INTO pacientes (nome, nome_social, cpf, data_nascimento, sexo, telefone, email, endereco, cidade) VALUES
('João Santos',  NULL,   '555.555.555-55', '1990-05-14', 'Masculino', '(11) 91111-1111', 'joao@teste.com',  'Rua A, 100', 'Poá');

-- Exemplo de atendimento (paciente 1, atendido pelo usuário 1)
INSERT INTO atendimentos (paciente_id, usuario_id, tipo_atendimento, motivo, status, prioridade) VALUES
(1, 1, 'Consulta médica', 'Atendimento de rotina', 'ABERTO', 'MEDIA');

-- Exemplo de consulta (paciente 1)
INSERT INTO consultas (atendimento_id, sintomas, diagnostico, encaminhamento, medicamentos, retorno, profissional) VALUES
(1, 'Sintomas de teste', 'Diagnóstico de teste', 'Solicitar exames', 'Nenhum', '2026-12-15', 'Dra. Maria Souza');

-- Exemplo de exames (paciente 1)
INSERT INTO exames (atendimento_id, tipo_exame, laboratorio, status, profissional_solicitante) VALUES
(1, 'Exame de teste A', 'Laboratório Central', 'SOLICITADO', 'Dra. Maria Souza'),
(1, 'Exame de teste B', 'Laboratório Central', 'SOLICITADO', 'Dra. Maria Souza');

-- =====================================================================
-- TESTES E CONSULTAS DE VERIFICAÇÃO
-- =====================================================================

-- Conferir se as tabelas foram criadas
SHOW TABLES;

-- Conferir a estrutura de cada tabela
DESCRIBE usuarios;
DESCRIBE pacientes;
DESCRIBE atendimentos;
DESCRIBE consultas;
DESCRIBE exames; 

-- Conferir os dados de teste
SELECT
    p.id_paciente,
    p.nome AS paciente,
    a.id_atendimento,
    a.data_atendimento,
    a.tipo_atendimento,
    a.status AS status_atendimento,

    c.id_consulta,
    c.sintomas,
    c.diagnostico,
    c.profissional,

    e.id_exame,
    e.tipo_exame,
    e.data_solicitacao,
    e.resultado,
    e.status AS status_exame

FROM pacientes p

INNER JOIN atendimentos a
    ON p.id_paciente = a.paciente_id

LEFT JOIN consultas c
    ON a.id_atendimento = c.atendimento_id

LEFT JOIN exames e
    ON a.id_atendimento = e.atendimento_id

WHERE p.nome LIKE '%Joao Santos%';
