# Portfólio de Lucas Marques da Silva

Aplicação em Java 17 e Spring Boot. A página consulta dois endpoints REST para montar os cartões dos projetos e a lista de tecnologias. A busca local aceita termos sem acento e filtra pelo título e pela descrição.

## Rodar localmente

Use um JDK 17 ou superior e Maven 3.9. Na raiz do projeto, execute

    mvn test
    mvn spring-boot:run

Abra http://localhost:8080 e pesquise por **rotas**, **biblioteca** ou **portfolio**. A variável PORT permite mudar a porta.

## Como os dados chegam à página

- A rota GET /api/projects retorna os projetos por ordem de exibição. Cada cartão inclui um link para o código no GitHub quando há uma URL válida.
- A rota GET /api/skills lista as tecnologias.
- A página de contato abre o cliente de e-mail. Não há formulário de envio para o banco.

O Spring Data JPA consulta o H2. Localmente os registros ficam em data/. O script data.sql inclui os projetos de exemplo ausentes e preenche links em branco, preservando descrições e links já cadastrados. Os testes usam um banco em memória e verificam a ordem dos resultados e a prevenção de duplicatas.

O console web do H2 fica desativado por padrão. Não publique a pasta de dados nem credenciais. O Dockerfile usa H2 em memória para demonstração.

## Executar com Docker

    docker build -t portfolio .
    docker run --rm -p 10000:10000 portfolio

Abra http://localhost:10000. Ao encerrar o contêiner, os dados de demonstração são descartados.
