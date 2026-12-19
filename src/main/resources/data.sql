-- Skills
INSERT INTO skills (name, display_order)
SELECT * FROM (VALUES
    ('HTML', 1),
    ('CSS', 2),
    ('JavaScript', 3),
    ('Java', 4),
    ('SQL', 5),
    ('Git', 6),
    ('GitHub', 7),
    ('Banco de Dados', 8),
    ('Lógica de Programação', 9)
) AS tmp
WHERE NOT EXISTS (SELECT 1 FROM skills);

-- Projetos
INSERT INTO projects (title, description, github_url, display_order)
SELECT * FROM (VALUES
    ('Biblioteca LeiaSJ', 'Projeto de biblioteca escolar com catálogo e cadastro de alunos, em andamento.', '', 1),
    ('Central para TVs', 'Central que carrega CSV e gera arquivos offline para duas telas.', '', 2),
    ('Portfólio pessoal', 'Projeto em andamento com Java, Spring Boot, H2 e interface web.', '', 3)
) AS tmp
WHERE NOT EXISTS (SELECT 1 FROM projects);

INSERT INTO projects (title, description, github_url, display_order)
SELECT 'LogiSmart - PIM II', 'Programa acadêmico em C que simula o controle de entregas de uma empresa fictícia.', '', 4
WHERE NOT EXISTS (SELECT 1 FROM projects WHERE title = 'LogiSmart - PIM II');
