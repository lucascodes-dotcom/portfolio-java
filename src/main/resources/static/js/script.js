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

function cartao(projeto) {
    const item = document.createElement('article');
    item.className = 'project-card';
    const titulo = document.createElement('h4');
    titulo.textContent = projeto.title;
    const descricao = document.createElement('p');
    descricao.textContent = projeto.description;
    item.append(titulo, descricao);
    if (/^https:\/\/github\.com\/[\w.-]+\/[\w.-]+\/?$/i.test(projeto.githubUrl)) {
        const link = document.createElement('a');
        link.href = projeto.githubUrl;
        link.target = '_blank';
        link.rel = 'noopener noreferrer';
        link.textContent = 'Ver no GitHub →';
        link.setAttribute('aria-label', 'Ver ' + projeto.title + ' no GitHub');
        item.append(link);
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
