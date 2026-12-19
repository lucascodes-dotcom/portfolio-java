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
    (
        'Sistema de Gerenciamento de Arquivos para Biblioteca',
        'Sistema desenvolvido para organizar e controlar arquivos e documentos de uma biblioteca, facilitando o gerenciamento e a busca de informações.',
        'https://github.com/littlemagro5k/Biblioteca-login-aluno',
        1
    ),
    (
        'Portfólio Pessoal',
        'Site pessoal para apresentação de projetos, habilidades e informações profissionais, construído com Java, Spring Boot e banco de dados SQL.',
        'https://github.com/littlemagro5k',
        2
    )
) AS tmp
WHERE NOT EXISTS (SELECT 1 FROM projects);
