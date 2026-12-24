package com.lucasmarques.portfolio;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.jdbc.Sql;
import org.springframework.test.web.servlet.MockMvc;

import static org.hamcrest.Matchers.hasSize;
import static org.hamcrest.Matchers.startsWith;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest(properties = "spring.datasource.url=jdbc:h2:mem:teste")
@AutoConfigureMockMvc
class PortfolioTest {
    @Autowired MockMvc mvc;

    @Test
    @Sql("/data.sql")
    void recarregarDadosNaoDuplicaProjetos() throws Exception {
        var resposta = mvc.perform(get("/api/projects")).andExpect(status().isOk())
            .andExpect(jsonPath("$", hasSize(5)))
            .andExpect(jsonPath("$[4].title").value("Coletas NODOS"))
            .andExpect(jsonPath("$[0].title").value("Biblioteca LeiaSJ"));
        for (int i = 0; i < 5; i++) {
            resposta.andExpect(jsonPath("$[" + i + "].githubUrl",
                startsWith("https://github.com/lucascodes-dotcom/")));
        }
    }

    @Test
    void tecnologiasEmOrdem() throws Exception {
        mvc.perform(get("/api/skills")).andExpect(status().isOk())
            .andExpect(jsonPath("$[0].name").value("HTML"));
    }
}
