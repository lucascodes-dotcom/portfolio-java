FROM maven:3.9.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -B package
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/target/portfolio-1.0.0.jar app.jar
ENV SPRING_H2_CONSOLE_ENABLED=false
ENV SPRING_DATASOURCE_URL=jdbc:h2:mem:portfolio
EXPOSE 10000
ENTRYPOINT ["sh", "-c", "exec java -Xmx256m -jar app.jar --server.port=${PORT:-10000}"]
