USE academia_formafit;

INSERT INTO PLANO (nome_plano, duracao_meses, valor_mensal) VALUES
('Mensal', 1, 129.90),
('Trimestral', 3, 109.90),
('Anual', 12, 89.90);

INSERT INTO INSTRUTOR (nome, cref, telefone, email) VALUES
('Felipe Freitas', 'CREF12345', '38999990001', 'felipe@formafit.com'),
('Enia Lucia', 'CREF54321', '38999990002', 'enia@formafit.com');

INSERT INTO ALUNO (nome, cpf, data_nascimento, telefone, email) VALUES
('Joao Otavio', '11111111110', '1995-03-10', '37988880001', 'joao@gmail.com'),
('Maria Flor', '22222222221', '1992-07-22', '37988880002', 'maria@gmail.com'),
('Arthur Campos', '33333333332', '2000-01-15', '38988880003', 'arthur@gmail.com');

INSERT INTO MATRICULA (data_inicio, data_fim, status, id_aluno, id_plano) VALUES
('2025-01-01', NULL, 'ATIVA', 1, 1),
('2025-02-01', NULL, 'ATIVA', 2, 2),
('2025-03-01', NULL, 'TRANCADA', 3, 1);

INSERT INTO TREINO (nome_treino, objetivo, id_aluno, id_instrutor) VALUES
('Treino A', 'Hipertrofia membros superiores', 1, 1),
('Treino B', 'Hipertrofia membros inferiores', 2, 2),
('Treino C', 'Emagrecimento geral', 3, 1);

INSERT INTO EXERCICIO (nome_exercicio, grupo_muscular) VALUES
('Supino reto', 'Peito'),
('Agachamento livre', 'Pernas'),
('Remada curvada', 'Costas'),
('Leg press', 'Pernas');

INSERT INTO TREINO_EXERCICIO (id_treino, id_exercicio, series, repeticoes) VALUES
(1, 1, 4, 10),
(1, 3, 4, 10),
(2, 2, 4, 12),
(2, 4, 4, 12),
(3, 2, 3, 15);

INSERT INTO AVALIACAO_FISICA (data_avaliacao, peso, imc, percentual_gordura, id_aluno, id_instrutor) VALUES
('2025-01-05', 80.0, 25.0, 22.5, 1, 1),
('2025-02-05', 78.5, 24.5, 21.8, 1, 1),
('2025-01-10', 90.0, 29.0, 28.0, 2, 2);

INSERT INTO PRESENCA (data_presenca, id_aluno) VALUES
('2025-01-02', 1),
('2025-01-03', 1),
('2025-01-02', 2),
('2025-01-04', 3);
