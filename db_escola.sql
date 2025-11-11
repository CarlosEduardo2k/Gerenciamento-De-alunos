CREATE DATABASE IF NOT EXISTS db_escola
CHARSET utf8mb4 COLLATE utf8mb4_general_ci;

USE db_escola;

CREATE TABLE IF NOT EXISTS tb_professor (
    id_professor INT AUTO_INCREMENT PRIMARY KEY,
    nome_professor VARCHAR(100) NOT NULL,
    disciplina VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS tb_turma (
    id_turma INT AUTO_INCREMENT PRIMARY KEY,
    nome_turma VARCHAR(50) NOT NULL,
    ano_letivo INT NOT NULL,
    professor_id INT, 
	CONSTRAINT fk_id_professor FOREIGN KEY (professor_id) REFERENCES tb_professor(id_professor) ON DELETE SET NULL 
);

CREATE TABLE IF NOT EXISTS tb_aluno (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome_aluno VARCHAR(100) NOT NULL,
    data_nascimento DATE,
    turma_id INT, 
    CONSTRAINT fk_turma_id FOREIGN KEY (turma_id) REFERENCES tb_turma(id_turma) ON DELETE CASCADE 
);

SELECT * FROM tb_aluno;
SELECT * FROM tb_professor;
SELECT * FROM tb_turma;