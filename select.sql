USE academia_formafit;

SELECT a.nome AS aluno,
       p.nome_plano,
       m.status,
       m.data_inicio
FROM MATRICULA m 
JOIN ALUNO a ON a.id_aluno = m.id_aluno
JOIN PLANO p ON p.id_plano = m.id_plano
WHERE m.status = 'ATIVA'
ORDER BY a.nome;

SELECT a.nome AS aluno,
       t.nome_treino,
       t.objetivo,
       i.nome AS instrutor
FROM TREINO t 
JOIN ALUNO a ON a.id_aluno = t.id_aluno
JOIN INSTRUTOR i ON i.id_instrutor = t.id_instrutor
ORDER BY a.nome, t.nome_treino;

SELECT t.nome_treino,
       e.nome_exercicio,
       e.grupo_muscular,
       te.series,
       te.repeticoes
FROM TREINO_EXERCICIO te
JOIN TREINO t ON t.id_treino = te.id_treino
JOIN EXERCICIO e ON e.id_exercicio = te.id_exercicio
WHERE t.nome_treino = 'Treino A';

SELECT a.nome,
       COUNT(p.id_presenca) AS total_presencas
FROM PRESENCA p
JOIN ALUNO a ON a.id_aluno = p.id_aluno
GROUP BY a.id_aluno, a.nome
ORDER BY total_presencas DESC
LIMIT 5;

SELECT a.nome,
       av.data_avaliacao,
       av.peso,
       av.imc,
       av.percentual_gordura
FROM AVALIACAO_FISICA av 
JOIN ALUNO a ON a.id_aluno = av.id_aluno
WHERE a.nome = 'Joao Otavio'
ORDER BY av.data_avaliacao;
