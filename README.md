# Portfólio de Lucas Marques da Silva

[Abrir o portfólio](https://lucas-marques-dev.onrender.com/) · [Testar a biblioteca](https://leiasj-demo.onrender.com/login) · [LinkedIn](https://www.linkedin.com/in/lucas-marques-da-silva-0688523b3/)

Estudo Análise e Desenvolvimento de Sistemas e trabalho com monitoramento de rotas. Nos projetos abaixo, exploro desde a análise de entregas até a criação de APIs. Os serviços gratuitos podem levar um pouco para abrir após um período de inatividade.

## Projetos

| [Biblioteca LeiaSJ](https://github.com/lucascodes-dotcom/biblioteca-leiasj) | [Central para TVs](https://github.com/lucascodes-dotcom/central-tvs-ssp40) |
| --- | --- |
| ![Catálogo de livros](src/main/resources/static/img/leiasj.webp) | ![Indicadores de entrega](src/main/resources/static/img/tv.webp) |
| React, Flask e SQLite. Selecione **Testar como bibliotecário** no [login](https://leiasj-demo.onrender.com/login) para explorar empréstimos com dados fictícios. | HTML e JavaScript. Os painéis usam um CSV de demonstração com 84 rotas fictícias. |
| **[Portfólio pessoal](https://lucas-marques-dev.onrender.com/)** | **[LogiSmart](https://github.com/lucascodes-dotcom/logismart-pim-c)** |
| ![Portfólio de Lucas](src/main/resources/static/img/portfolio.webp) | ![Relatório no terminal](src/main/resources/static/img/logi.webp) |
| Java, Spring Boot e H2. Pesquise projetos e amplie as imagens. | Programa em C para acompanhar entregas e comparar os resultados por rota. |

### [Coletas NODOS](https://lucas-marques-dev.onrender.com/coletas/index.html)

[![Painel com dados fictícios](src/main/resources/static/img/coletas.webp)](src/main/resources/static/coletas)

O painel compara pacotes únicos e registros de insucesso por rota. A [documentação e o histórico das versões](src/main/resources/static/coletas) mostram como testar a importação e gerar os relatórios.

## Como funciona o portfólio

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
