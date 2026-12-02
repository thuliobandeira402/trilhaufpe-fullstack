-- Atividade 2 · Parte 2: escreva uma consulta (SELECT) embaixo de cada marcador.
-- Não apague nem renomeie as linhas "-- Q1", "-- Q2"... os testes usam elas para achar cada resposta.
-- Selecione exatamente as colunas pedidas, na ordem pedida.

-- Q1 · Título e data de todos os eventos, do mais cedo para o mais tarde.
SELECT title, date FROM events ORDER BY date ASC;

-- Q2 · Títulos dos eventos com capacidade de pelo menos 30 pessoas, em ordem alfabética.
SELECT title FROM events WHERE capacity >= 30 ORDER BY title ASC;

-- Q3 · Nomes de quem está inscrito na "Oficina de Python", em ordem alfabética.
SELECT u.name FROM users u
JOIN registrations r ON u.id = r.user_id
JOIN events e ON r.event_id = e.id
WHERE e.title = 'Oficina de Python'
ORDER BY u.name ASC;

-- Q4 · Títulos dos eventos em que a Carla está inscrita, em ordem alfabética.
SELECT e.title FROM events e
JOIN registrations r ON e.id = r.event_id
JOIN users u ON r.user_id = u.id
WHERE u.name = 'Carla'
ORDER BY e.title ASC;

-- Q5 · Para cada evento com inscrições: o título e o número de inscritos,
--      do mais cheio para o mais vazio (empate: ordem alfabética do título).
SELECT e.title, COUNT(r.user_id) AS num_inscritos
FROM events e
JOIN registrations r ON e.id = r.event_id
GROUP BY e.id, e.title
ORDER BY num_inscritos DESC, e.title ASC;
