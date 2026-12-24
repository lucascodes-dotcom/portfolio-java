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

INSERT INTO projects (title, description, github_url, display_order)
SELECT 'Biblioteca LeiaSJ', 'Biblioteca escolar com React, Flask e SQLite. Permite buscar por título ou autor, solicitar empréstimos e acompanhar prazos e devoluções.', 'https://github.com/lucascodes-dotcom/biblioteca-leiasj', 1
WHERE NOT EXISTS (SELECT 1 FROM projects WHERE title = 'Biblioteca LeiaSJ');

UPDATE projects SET github_url = 'https://github.com/lucascodes-dotcom/biblioteca-leiasj'
WHERE title = 'Biblioteca LeiaSJ' AND COALESCE(TRIM(github_url), '') = '';

INSERT INTO projects (title, description, github_url, display_order)
SELECT 'Central para TVs', 'Dois painéis de logística em HTML e JavaScript. Um CSV com 84 rotas fictícias permite comparar transportadoras e exportar telas offline.', 'https://github.com/lucascodes-dotcom/central-tvs-ssp40', 2
WHERE NOT EXISTS (SELECT 1 FROM projects WHERE title = 'Central para TVs');

UPDATE projects SET github_url = 'https://github.com/lucascodes-dotcom/central-tvs-ssp40'
WHERE title = 'Central para TVs' AND COALESCE(TRIM(github_url), '') = '';

INSERT INTO projects (title, description, github_url, display_order)
SELECT 'Portfólio pessoal', 'Esta página usa uma API REST em Java e Spring Boot. O Spring Data JPA consulta projetos e tecnologias em um banco SQL H2.', 'https://github.com/lucascodes-dotcom/portfolio-java', 3
WHERE NOT EXISTS (SELECT 1 FROM projects WHERE title = 'Portfólio pessoal');

UPDATE projects SET github_url = 'https://github.com/lucascodes-dotcom/portfolio-java'
WHERE title = 'Portfólio pessoal' AND COALESCE(TRIM(github_url), '') = '';

INSERT INTO projects (title, description, github_url, display_order)
SELECT 'LogiSmart - PIM II', 'Simulador em C para cadastrar entregas, acompanhar ocorrências e calcular a taxa de sucesso por rota e o faturamento em centavos.', 'https://github.com/lucascodes-dotcom/logismart-pim-c', 4
WHERE NOT EXISTS (SELECT 1 FROM projects WHERE title = 'LogiSmart - PIM II');

UPDATE projects SET github_url = 'https://github.com/lucascodes-dotcom/logismart-pim-c'
WHERE title = 'LogiSmart - PIM II' AND COALESCE(TRIM(github_url), '') = '';

INSERT INTO projects (title, description, github_url, display_order)
SELECT 'Coletas NODOS', 'Painel em React e JavaScript para identificar falhas por rota e unidade. Diferencia pacotes únicos de tentativas e gera relatórios em PNG e texto para WhatsApp. Demo com dados fictícios.', 'https://github.com/lucascodes-dotcom/portfolio-java/tree/main/src/main/resources/static/coletas', 5
WHERE NOT EXISTS (SELECT 1 FROM projects WHERE title = 'Coletas NODOS');
