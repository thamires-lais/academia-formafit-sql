DROP DATABASE IF EXISTS academia_formafit;
CREATE DATABASE academia_formafit;
USE academia_formafit;

CREATE TABLE PLANO (
     id_plano INT AUTO_INCREMENT PRIMARY KEY,
     nome_plano VARCHAR(50) NOT NULL,
     duracao_meses TINYINT NOT NULL,
     valor_mensal DECIMAL(8,2) NOT NULL
);

CREATE TABLE INSTRUTOR (
     id_instrutor INT AUTO_INCREMENT PRIMARY KEY,
     nome VARCHAR(100) NOT NULL,
     cref VARCHAR(20),
     telefone VARCHAR(20),
     email VARCHAR(100)
);

CREATE TABLE ALUNO (
     id_aluno INT AUTO_INCREMENT PRIMARY KEY,
     nome VARCHAR(100) NOT NULL,
     cpf CHAR(11),
     data_nascimento DATE,
     telefone VARCHAR(20),
     email VARCHAR(100),
     CONSTRAINT uq_aluno_cpf UNIQUE (cpf)
);
     
CREATE TABLE MATRICULA (
	id_matricula INT AUTO_INCREMENT PRIMARY KEY,
	data_inicio DATE NOT NULL,
	data_fim DATE,
	status ENUM('ATIVA', 'TRANCADA', 'CANCELADA') DEFAULT 'ATIVA',
	id_aluno INT NOT NULL,
	id_plano INT NOT NULL,
	CONSTRAINT fk_matricula_aluno FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno),
	CONSTRAINT fk_matricula_plano FOREIGN KEY (id_plano) REFERENCES PLANO(id_plano)
);
          
CREATE TABLE TREINO (
	id_treino INT AUTO_INCREMENT PRIMARY KEY,
	nome_treino VARCHAR(100) NOT NULL,
	objetivo VARCHAR(255),
	id_aluno INT NOT NULL,
	id_instrutor INT NOT NULL,
	CONSTRAINT fk_treino_aluno FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno),
	CONSTRAINT fk_treino_instrutor FOREIGN KEY (id_instrutor) REFERENCES INSTRUTOR(id_instrutor)
);
			
CREATE TABLE EXERCICIO (
    id_exercicio INT AUTO_INCREMENT PRIMARY KEY,
    nome_exercicio VARCHAR(100) NOT NULL,
    grupo_muscular VARCHAR(50)
);

CREATE TABLE AVALIACAO_FISICA (
    id_avaliacao INT AUTO_INCREMENT PRIMARY KEY,
    data_avaliacao DATE NOT NULL,
    peso DECIMAL(5,2),
    imc DECIMAL(4,2),
    percentual_gordura DECIMAL(5,2),
    id_aluno INT NOT NULL,
    id_instrutor INT NOT NULL,
    CONSTRAINT fk_avaliacao_aluno FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno),
    CONSTRAINT fk_avaliacao_instrutor FOREIGN KEY (id_instrutor) REFERENCES INSTRUTOR(id_instrutor)
);

CREATE TABLE PRESENCA (
    id_presenca INT AUTO_INCREMENT PRIMARY KEY,
    data_presenca DATE NOT NULL,
    id_aluno INT NOT NULL,
    CONSTRAINT fk_presenca_aluno FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno)
 );
 
 CREATE TABLE TREINO_EXERCICIO (
     id_treino INT NOT NULL,
     id_exercicio INT NOT NULL,
     series TINYINT,
     repeticoes TINYINT,
     PRIMARY KEY (id_treino, id_exercicio),
     CONSTRAINT fk_te_treino FOREIGN KEY (id_treino) REFERENCES TREINO(id_treino),
     CONSTRAINT fk_te_exercicio FOREIGN KEY (id_exercicio) REFERENCES EXERCICIO(id_exercicio)
);
