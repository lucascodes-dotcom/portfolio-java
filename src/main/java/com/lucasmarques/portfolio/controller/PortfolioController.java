package com.lucasmarques.portfolio.controller;

import com.lucasmarques.portfolio.model.Project;
import com.lucasmarques.portfolio.model.Skill;
import com.lucasmarques.portfolio.repository.ProjectRepository;
import com.lucasmarques.portfolio.repository.SkillRepository;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api")
public class PortfolioController {

    private final ProjectRepository projectRepository;
    private final SkillRepository skillRepository;

    public PortfolioController(ProjectRepository projectRepository,
                                SkillRepository skillRepository) {
        this.projectRepository = projectRepository;
        this.skillRepository = skillRepository;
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

}
