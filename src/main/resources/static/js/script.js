document.getElementById('year').textContent = new Date().getFullYear();

// Carrega skills do banco SQL via API Java
fetch('/api/skills')
    .then(res => res.json())
    .then(skills => {
        const container = document.getElementById('skills-list');
        container.innerHTML = '';
        if (!skills.length) {
            container.innerHTML = '<p class="loading">Nenhuma skill cadastrada ainda.</p>';
            return;
        }
        skills.forEach(skill => {
            const chip = document.createElement('span');
            chip.className = 'skill-chip';
            chip.textContent = skill.name;
            container.appendChild(chip);
        });
    })
    .catch(() => {
        document.getElementById('skills-list').innerHTML =
            '<p class="loading">Não foi possível carregar as skills (API offline).</p>';
    });

// Carrega projetos do banco SQL via API Java
fetch('/api/projects')
    .then(res => res.json())
    .then(projects => {
        const container = document.getElementById('projects-list');
        container.innerHTML = '';
        if (!projects.length) {
            container.innerHTML = '<p class="loading">Nenhum projeto cadastrado ainda.</p>';
            return;
        }
        projects.forEach(project => {
            const card = document.createElement('div');
            card.className = 'project-card';
            card.innerHTML = `
                <div>
                    <h4>${project.title}</h4>
                    <p>${project.description}</p>
                </div>
                ${project.githubUrl ? `<a href="${project.githubUrl}" target="_blank" rel="noopener">Ver no GitHub →</a>` : ''}
            `;
            container.appendChild(card);
        });
    })
    .catch(() => {
        document.getElementById('projects-list').innerHTML =
            '<p class="loading">Não foi possível carregar os projetos (API offline).</p>';
    });

// Envia formulário de contato para a API Java, que grava no banco SQL
document.getElementById('contact-form').addEventListener('submit', async (e) => {
    e.preventDefault();
    const feedback = document.getElementById('form-feedback');
    feedback.textContent = 'Enviando...';
    feedback.className = 'form-feedback';

    const payload = {
        name: document.getElementById('name').value,
        email: document.getElementById('email').value,
        message: document.getElementById('message').value
    };

    try {
        const res = await fetch('/api/contact', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(payload)
        });

        if (!res.ok) throw new Error('Falha no envio');

        feedback.textContent = 'Mensagem enviada com sucesso! Obrigado pelo contato.';
        feedback.className = 'form-feedback success';
        e.target.reset();
    } catch (err) {
        feedback.textContent = 'Erro ao enviar mensagem. Tente novamente mais tarde.';
        feedback.className = 'form-feedback error';
    }
});
