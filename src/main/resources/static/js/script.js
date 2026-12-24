document.getElementById('year').textContent = new Date().getFullYear();

async function carregar(recurso, destino, renderizar) {
    const painel = document.getElementById(destino);
    try {
        const resposta = await fetch('/api/' + recurso);
        if (!resposta.ok) throw new Error();
        const lista = await resposta.json();
        if (!Array.isArray(lista)) throw new Error();
        painel.replaceChildren();
        renderizar(lista, painel);
    } catch {
        const botao = document.createElement('button');
        botao.className = 'btn btn-outline';
        botao.textContent = 'Tentar novamente';
        botao.onclick = () => {
            botao.disabled = true;
            carregar(recurso, destino, renderizar);
        };
        painel.replaceChildren('Não foi possível carregar esta seção. ', botao);
    }
}

carregar('skills', 'skills-list', (skills, painel) => {
    if (!skills.length) painel.textContent = 'Nenhuma tecnologia cadastrada.';
    for (const skill of skills) {
        const chip = document.createElement('span');
        chip.className = 'skill-chip';
        chip.textContent = skill.name;
        painel.append(chip);
    }
});

const normalizar = valor => valor.normalize('NFD').replace(/\p{M}/gu, '').toLowerCase().trim();

const imagens = new Map([
    ['coletas', ['coletas', 'Ranking de insucessos por unidade com dados fictícios']],
    ['biblioteca-leiasj', ['leiasj', 'Catálogo de livros da LeiaSJ']],
    ['central-tvs-ssp40', ['tv', 'Indicadores de entregas com dados fictícios']],
    ['portfolio-java', ['portfolio', 'Página inicial do portfólio']],
    ['logismart-pim-c', ['logi', 'Relatório do LogiSmart no terminal']]
]);
const dialogo = document.querySelector('dialog');
dialogo.onclick = e => { if (e.target === dialogo) dialogo.close(); };

function cartao(projeto) {
    const item = document.createElement('article');
    item.className = 'project-card';
    const titulo = document.createElement('h4');
    titulo.textContent = projeto.title;
    const descricao = document.createElement('p');
    descricao.textContent = projeto.description;
    const slug = projeto.githubUrl?.split('/').filter(Boolean).pop();
    if (imagens.has(slug)) {
        const [arquivo, legenda] = imagens.get(slug);
        const ampliar = document.createElement('button');
        ampliar.className = 'preview';
        ampliar.setAttribute('aria-label', 'Ampliar imagem de ' + projeto.title);
        const imagem = new Image();
        imagem.alt = legenda;
        imagem.src = 'img/' + arquivo + '.webp';
        ampliar.append(imagem);
        ampliar.onclick = () => {
            dialogo.querySelector('div').replaceChildren(imagem.cloneNode());
            dialogo.showModal();
        };
        item.append(ampliar);
    }
    const links = document.createElement('div');
    item.append(titulo, descricao, links);
    if (slug === 'biblioteca-leiasj' || slug === 'coletas') {
        const demo = document.createElement('a');
        demo.href = slug === 'coletas' ? '/coletas/index.html' : 'https://leiasj-demo.onrender.com/login';
        demo.textContent = 'Testar painel ↗';
        demo.target = '_blank';
        demo.rel = 'noopener';
        links.append(demo);
    }
    if (projeto.githubUrl === 'https://github.com/lucascodes-dotcom/portfolio-java/tree/main/src/main/resources/static/coletas' || /^https:\/\/github\.com\/[\w.-]+\/[\w.-]+\/?$/i.test(projeto.githubUrl)) {
        const link = document.createElement('a');
        link.href = projeto.githubUrl;
        link.target = '_blank';
        link.rel = 'noopener noreferrer';
        link.textContent = 'Ver no GitHub →';
        link.setAttribute('aria-label', 'Ver ' + projeto.title + ' no GitHub');
        links.append(link);
    }
    return item;
}

carregar('projects', 'projects-list', (projetos, painel) => {
    const filtro = document.getElementById('filtrar');
    function atualizar() {
        const termo = normalizar(filtro.value);
        const lista = projetos.filter(p => normalizar(p.title + ' ' + p.description).includes(termo));
        document.getElementById('total').textContent = lista.length
            ? lista.length + ' de ' + projetos.length + ' projetos'
            : 'Nenhum resultado. Tente outro termo.';
        painel.replaceChildren(...lista.map(cartao));
    }
    filtro.addEventListener('input', atualizar);
    atualizar();
});
