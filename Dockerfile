# ---- Build stage: compile the Spring Boot app with Maven ----
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app

# Download dependencies first so they are cached between builds
COPY pom.xml .
RUN mvn -q dependency:go-offline

COPY src ./src
RUN mvn -q package -DskipTests

# ---- Run stage: a small Java runtime image ----
FROM eclipse-temurin:17-jre
WORKDIR /app

COPY --from=build /app/target/*.war app.war

# Render sets PORT; application.properties falls back to 8081 locally
EXPOSE 8081
ENTRYPOINT ["java", "-jar", "app.war"]
