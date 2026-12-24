# Coletas NODOS

[Abrir a demonstração](https://lucas-marques-dev.onrender.com/coletas/index.html) · [Histórico do painel](https://github.com/lucascodes-dotcom/portfolio-java/commits/main/src/main/resources/static/coletas/index.html)

![Resumo de coletas com dados fictícios](../img/coletas.webp)

Uma encomenda pode aparecer em mais de uma rota. Para saber quantos pacotes ficaram sem coleta, o painel conta IDs únicos. Para avaliar as tentativas, conta os registros de insucesso de cada rota. Um pacote que falhou em duas rotas gera um ID com falha e dois registros de insucesso.

## Experimente

1. Em **DCs e NEXs**, escolha uma unidade para conferir as rotas e os motivos.
2. Em **Análise**, filtre por transportadora ou por código de NODO. Os registros sem identificação continuam disponíveis para revisão.
3. Em **Report do dia**, baixe as duas partes ou uma imagem em retrato ou paisagem. O texto para WhatsApp inclui os IDs das falhas. Revise o conteúdo antes de compartilhar.
4. Para testar a importação, copie estas linhas com o cabeçalho e cole em **Importar**.

```tsv
Data	Transportadora	Rota Original	Parada	Endereço	Shipment	Coletado	Obs	DC ou NEX?
15/04/2026	Via Norte Demo	70004	1	Rua Exemplo Azul 10	901500001	Coletado		BRNDEMO01
15/04/2026	Via Norte Demo	70004	2	Avenida Modelo 30	901500002	Falha	Local fechado	BRDDEMO03 | BRNDEMO03
```

## Implementação

O arquivo [index.html](index.html) contém React, JavaScript, estilos e um gerador de 468 registros fictícios para três dias. Pode ser aberto localmente. O painel usa localStorage e Canvas e funciona sem o servidor do portfólio. O servidor Spring Boot disponibiliza o arquivo estático e os dados do cartão de apresentação.

Use apenas dados de teste. Os dados importados ficam no navegador. A opção de WhatsApp abre um serviço externo. A cópia pela área de transferência depende das permissões do navegador.

## Evolução

As versões disponíveis foram adaptadas para demonstração e registradas em sequência. Os links mostram o código de cada etapa. Os commits representam a publicação desse histórico.

| Versão | Alteração |
| --- | --- |
| [1.2](https://github.com/lucascodes-dotcom/portfolio-java/blob/282de905dd0d2c4bcdfc04a249b266b34d9aea41/src/main/resources/static/coletas/index.html) | Cria o painel local de coletas com importação, análise e relatório diário |
| [1.3](https://github.com/lucascodes-dotcom/portfolio-java/blob/c57e8a2bac312f88a9deec1600e08f58c09fc2fe/src/main/resources/static/coletas/index.html) | Amplia fontes e indicadores na exportação em PNG |
| [1.4](https://github.com/lucascodes-dotcom/portfolio-java/blob/272edffc3d89232d6c9af37e57f70984496ef0d4/src/main/resources/static/coletas/index.html) | Divide o relatório em duas imagens e destaca os cinco locais com mais falhas |
| [1.5](https://github.com/lucascodes-dotcom/portfolio-java/blob/f6fd19d624ec559f46cffb8315d14f52695565a4/src/main/resources/static/coletas/index.html) | Detalha erros de importação e permite atualizar só as linhas copiadas |
| [1.6](https://github.com/lucascodes-dotcom/portfolio-java/blob/add98f21288dcbdc70ad622e2fbd0371616bf502/src/main/resources/static/coletas/index.html) | Adiciona o relatório horizontal em duas colunas |
| [1.7](https://github.com/lucascodes-dotcom/portfolio-java/blob/065cc023ddab154fb7491775aac13a051f3e44c1/src/main/resources/static/coletas/index.html) | Oferece retrato e resume os IDs por rota nas imagens |
| [2.0](https://github.com/lucascodes-dotcom/portfolio-java/blob/46e792401479ab092c393c0a563e29c518e87c97/src/main/resources/static/coletas/index.html) | Cria o cadastro e os rankings de DCs, NEXs e transportadoras |
| [2.1](https://github.com/lucascodes-dotcom/portfolio-java/blob/ac0de8350471c5fec3e1a91ba01e7a659efd8539/src/main/resources/static/coletas/index.html) | Reserva registros sem unidade identificada para análise interna |
| [2.2](https://github.com/lucascodes-dotcom/portfolio-java/blob/7a65b5645a991164c7727a2f13e1bf66dec831e2/src/main/resources/static/coletas/index.html) | Agrupa paradas com pendências pelo código da unidade |
| [2.3](https://github.com/lucascodes-dotcom/portfolio-java/blob/3bc943191a179ab6feffe72a8d9be9003659bf16/src/main/resources/static/coletas/index.html) | Identifica unidades no relatório escrito e no ranking de falhas |
| [2.4](https://github.com/lucascodes-dotcom/portfolio-java/blob/ecb06c3b41b1316217ff8ad97ebc765de9de31b2/src/main/resources/static/coletas/index.html) | Representa um ponto compartilhado por DC e NEX |
| [2.5](https://github.com/lucascodes-dotcom/portfolio-java/blob/cce1b74ab79528e9ffd6221b41620560b3dc7054/src/main/resources/static/coletas/index.html) | Permite revisar a unidade dos insucessos de uma parada específica |
| [2.6](https://github.com/lucascodes-dotcom/portfolio-java/blob/c2c120cbe71817b7714b2797423be543059b57e0/src/main/resources/static/coletas/index.html) | Prioriza códigos e aumenta a legibilidade dos relatórios |
| [2.7](https://github.com/lucascodes-dotcom/portfolio-java/blob/941b11ac402330e41bd5f36b1908e58bae144c0a/src/main/resources/static/coletas/index.html) | Consolida o volume compartilhado sem duplicar falhas |
| [2.8](https://github.com/lucascodes-dotcom/portfolio-java/blob/b364924dfce9166ae1460c94d076fb1db97b0e1e/src/main/resources/static/coletas/index.html) | Identifica registros sem código de NODO na análise |
| [2.9](https://github.com/lucascodes-dotcom/portfolio-java/blob/c9a39749ebee21057c78b3d164eac672a03211d5/src/main/resources/static/coletas/index.html) | Consolida totais por unidade e reconhece locais compartilhados |
| [3.0](https://github.com/lucascodes-dotcom/portfolio-java/blob/af7ca0a11b36bff42d51ab2a96923fd239fa7a12/src/main/resources/static/coletas/index.html) | Exibe DC e NEX por escrito ao lado de cada código |
| [3.1](https://github.com/lucascodes-dotcom/portfolio-java/blob/ca0225c4fd33aecc5e69b6fa88f0179a54e7bc6c/src/main/resources/static/coletas/index.html) | Classifica prefixos BRD e BRN e permite relatórios separados |
| [3.2](https://github.com/lucascodes-dotcom/portfolio-java/blob/9f39aa957cbbb9d36ce523c520f04ede63a5eeac/src/main/resources/static/coletas/index.html) | Substitui nomes comerciais por códigos no painel e cadastro |
| [3.3](https://github.com/lucascodes-dotcom/portfolio-java/blob/15ca6a5adffdd0b02eef92aba17d714ba1638c2a/src/main/resources/static/coletas/index.html) | Mostra a rua quando a unidade não tem código confirmado |
| [3.4](https://github.com/lucascodes-dotcom/portfolio-java/blob/73e84fb00243fb113ecf4af32311103ef1d39c30/src/main/resources/static/coletas/index.html) | Importa a coluna DC ou NEX e reúne os volumes compartilhados |
| [3.5](https://github.com/lucascodes-dotcom/portfolio-java/blob/a07657616c7b81803112a67bd792c04156395eec/src/main/resources/static/coletas/index.html) | Mantém os códigos compartilhados na mesma linha |
| [3.6](https://github.com/lucascodes-dotcom/portfolio-java/blob/ced02ee43b8b8485069037cbff245a88b0c84509/src/main/resources/static/coletas/index.html) | Agrupa unidades críticas por código e filtra pendências de identificação |
| [3.7](https://github.com/lucascodes-dotcom/portfolio-java/blob/a791081a14db1f5b326baa08b6ff06d6d94e3429/src/main/resources/static/coletas/index.html) | Usa códigos na análise, na busca e no filtro de reincidência |
| [3.8](https://github.com/lucascodes-dotcom/portfolio-java/blob/2d3e05932a1128bc86f88f759ebd29b52fd8d589/src/main/resources/static/coletas/index.html) | Restringe endereços aos registros sem identificação nas demais telas |
| [3.9](https://github.com/lucascodes-dotcom/portfolio-java/blob/34038f060660796b5d2aaea5bab36c26b642c885/src/main/resources/static/coletas/index.html) | Padroniza o título Coletas NODOS no painel, nas imagens e no WhatsApp |
| [4.0](https://github.com/lucascodes-dotcom/portfolio-java/blob/fab365d136e826b1721d17879e0f75bd8327e85d/src/main/resources/static/coletas/index.html) | Alinha a data e o fechamento diário no cabeçalho exportado |
| [4.1](https://github.com/lucascodes-dotcom/portfolio-java/blob/c27330a8d7c20870e8096de2abbc0910ce97ff74/src/main/resources/static/coletas/index.html) | Equilibra a altura das colunas e centraliza o rodapé horizontal |
| [4.2](https://github.com/lucascodes-dotcom/portfolio-java/blob/d9602b2b42a1fc8d1615baa607d26cfa7b7be3d1/src/main/resources/static/coletas/index.html) | Define duas imagens como padrão e mantém as exportações individuais |
| [4.3](https://github.com/lucascodes-dotcom/portfolio-java/blob/b7edffd636e44b019325e8f8a7364536e42ed8ee/src/main/resources/static/coletas/index.html) | Distingue IDs únicos de registros de insucesso por rota |
| [4.4](https://github.com/lucascodes-dotcom/portfolio-java/blob/602305a14eaf8d8238fe5d1c07cdbbb3b3e3fedc/src/main/resources/static/coletas/index.html) | Renomeia a seção de cadastro para Cadastro de PLACES |
