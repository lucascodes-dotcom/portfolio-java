package com.lucasmarques.portfolio.controller;

import com.lucasmarques.portfolio.model.ContactMessage;
import com.lucasmarques.portfolio.model.Project;
import com.lucasmarques.portfolio.model.Skill;
import com.lucasmarques.portfolio.repository.ContactMessageRepository;
import com.lucasmarques.portfolio.repository.ProjectRepository;
import com.lucasmarques.portfolio.repository.SkillRepository;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api")
public class PortfolioController {

    private final ProjectRepository projectRepository;
    private final SkillRepository skillRepository;
    private final ContactMessageRepository contactMessageRepository;

    public PortfolioController(ProjectRepository projectRepository,
                                SkillRepository skillRepository,
                                ContactMessageRepository contactMessageRepository) {
        this.projectRepository = projectRepository;
        this.skillRepository = skillRepository;
        this.contactMessageRepository = contactMessageRepository;
    }

    // Retorna todos os projetos cadastrados no banco SQL
    @GetMapping("/projects")
    public List<Project> getProjects() {
        return projectRepository.findAllByOrderByDisplayOrderAsc();
    }

    // Retorna todas as skills cadastradas no banco SQL
    @GetMapping("/skills")
    public List<Skill> getSkills() {
        return skillRepository.findAllByOrderByDisplayOrderAsc();
    }

    // Recebe uma mensagem do formulário de contato e grava no banco SQL
    @PostMapping("/contact")
    public ResponseEntity<?> sendMessage(@Valid @RequestBody ContactMessage message) {
        ContactMessage saved = contactMessageRepository.save(message);
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(Map.of(
                        "status", "ok",
                        "message", "Mensagem recebida com sucesso!",
                        "id", saved.getId()
                ));
    }
}
