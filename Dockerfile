# ---- Étape 1 : build avec Maven ----
FROM maven:3.9-eclipse-temurin-27 AS build
WORKDIR /build
COPY pom.xml .
# Cache des dépendances : cette couche n'est reconstruite que si le pom change
RUN mvn -q dependency:go-offline
COPY src ./src
# Les tests sont exécutés par la CI, pas pendant le build de l'image
RUN mvn -q package -DskipTests

# ---- Étape 2 : image finale avec JRE uniquement ----
FROM eclipse-temurin:27-jre
WORKDIR /app

# Utilisateur non-root
RUN useradd --create-home --uid 1000 appuser

COPY --from=build /build/target/todo-api.jar app.jar

USER appuser
EXPOSE 8080

ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75", "-jar", "app.jar"]
