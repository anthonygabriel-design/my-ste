# Build da aplicação Spring Boot
FROM maven:3.9.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn -q -DskipTests dependency:go-offline
COPY src ./src
RUN mvn -q -DskipTests package

# Imagem final enxuta
FROM eclipse-temurin:17-jre
WORKDIR /app
RUN useradd -r -u 10001 spring && mkdir -p /var/data/uploads /var/data/backups && chown -R spring:spring /app /var/data
COPY --from=build /app/target/leo-moveis-1.0.0.jar app.jar
USER spring
EXPOSE 8080
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75", "-Dspring.profiles.active=prod", "-jar", "/app/app.jar"]
