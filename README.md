# Portfólio — Lucas Marques da Silva

> **Em desenvolvimento:** teste local básico com Java 25 e Maven 3.9.6: a página e os projetos carregaram; o formulário retornou sucesso com dados fictícios.
> O banco H2 é persistente: editar `data.sql` não substitui registros já existentes. A configuração atual é para desenvolvimento local e precisa de revisão antes de publicar.


Site de portfólio pessoal full stack:

- **Backend:** Java 17 + Spring Boot (API REST)
- **Banco de dados:** SQL (H2, salvo em arquivo local, com tabelas `skills`, `projects`, `contact_messages`)
- **Frontend:** HTML, CSS e JavaScript puro, consumindo a API via `fetch`

## Estrutura

```
portfolio/
├── pom.xml
├── src/main/java/com/lucasmarques/portfolio/
│   ├── PortfolioApplication.java       (classe principal)
│   ├── model/                          (entidades JPA: Project, Skill, ContactMessage)
│   ├── repository/                     (acesso ao banco SQL)
│   └── controller/                     (API REST: /api/projects, /api/skills, /api/contact)
└── src/main/resources/
    ├── application.properties          (configuração do banco SQL)
    ├── data.sql                        (dados iniciais: skills e projetos)
    └── static/                         (frontend: index.html, css/, js/)
```

## Como executar

### Pré-requisitos
- Apenas o **Java 17 ou superior** instalado (`java -version`). **Não precisa instalar o Maven** — o projeto já vem com o Maven Wrapper, que baixa o Maven automaticamente na primeira execução.

### Passos

1. Extraia o `.zip` e abra um terminal dentro da pasta `portfolio/`.
2. Execute:

**Windows (PowerShell, CMD ou terminal do VS Code):**
```bash
.\mvnw.cmd spring-boot:run
```

**Linux/Mac:**
```bash
./mvnw spring-boot:run
```

Na primeira vez, ele vai baixar o Maven automaticamente (precisa de internet). Da segunda execução em diante já fica rápido.

3. Acesse no navegador: **http://localhost:8080**

> Se preferir usar o Maven já instalado na sua máquina, os comandos `mvn spring-boot:run` continuam funcionando normalmente — o wrapper é só uma alternativa para quem não tem o Maven instalado.

O banco de dados SQL é criado automaticamente na primeira execução (pasta `./data/`), e os dados de skills/projetos já vêm pré-cadastrados pelo `data.sql`.

### Ver o banco de dados pelo navegador (opcional)

Acesse **http://localhost:8080/h2-console** com:
- JDBC URL: `jdbc:h2:file:./data/portfolio`
- User: `sa`
- Password: (em branco)

Lá você pode rodar comandos SQL direto nas tabelas `skills`, `projects` e `contact_messages` (onde caem as mensagens enviadas pelo formulário de contato).

## Como personalizar

- **Projetos e skills:** edite `src/main/resources/data.sql` (ou use o H2 Console para inserir/editar direto no banco).
- **Textos da página (bio, links, etc.):** edite `src/main/resources/static/index.html`.
- **Cores e estilo:** edite `src/main/resources/static/css/style.css` (as cores principais estão no topo, em `:root`).
- **Foto de perfil:** troque o círculo com iniciais "LM" em `index.html` (`.avatar-circle`) por uma `<img>` apontando para um arquivo em `static/img/`.

## Importar no IntelliJ / Eclipse / VS Code

Basta abrir a pasta `portfolio/` como projeto Maven — a IDE detecta o `pom.xml` e baixa as dependências automaticamente.

## Publicar online (sugestões gratuitas)

- **Render** ou **Railway**: suportam deploy direto de projetos Spring Boot via Git.
- Para algo 100% gratuito sem manter servidor ligado, você também pode separar o frontend (GitHub Pages) do backend, mas a forma mais simples é publicar o projeto inteiro como está em um desses serviços.
