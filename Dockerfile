# ---- Étape 1 : build avec Maven ----
FROM eclipse-temurin:27-jdk AS build
COPY --from=maven:3.9-eclipse-temurin-21 /usr/share/maven /usr/share/maven
ENV MAVEN_HOME=/usr/share/maven
ENV PATH="${MAVEN_HOME}/bin:${PATH}"

WORKDIR /build
COPY pom.xml .
RUN mvn -q dependency:go-offline
COPY src ./src
RUN mvn -q package -DskipTests

# ---- Étape 2 : image finale avec JRE uniquement ----
FROM eclipse-temurin:27-jre
WORKDIR /app

RUN useradd --create-home --uid 1000 appuser

COPY --from=build /build/target/todo-api.jar app.jar

USER appuser
EXPOSE 8080

ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75", "-jar", "app.jar"]