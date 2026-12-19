package com.lucasmarques.portfolio;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class PortfolioApplication {

    public static void main(String[] args) {
        SpringApplication.run(PortfolioApplication.class, args);
        System.out.println("\n==============================================");
        System.out.println(" Portfólio rodando em: http://localhost:8080");
        System.out.println(" Console do banco H2:  http://localhost:8080/h2-console");
        System.out.println("==============================================\n");
    }
}
