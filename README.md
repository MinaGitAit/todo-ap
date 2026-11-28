# Todo API (Java / Spring Boot)

API de gestion de tâches (Spring Boot 4 + PostgreSQL) pour un projet DevOps.

## Lancer en local
    docker compose up --build

- Liveness  : http://localhost:8080/actuator/health/liveness
- Readiness : http://localhost:8080/actuator/health/readiness
- API       : http://localhost:8080/tasks

## Tests (Java 27 + Maven requis)
    mvn test

## Exemples
    curl -X POST localhost:8080/tasks -H "Content-Type: application/json" -d '{"title":"Ma tâche"}'
    curl localhost:8080/tasks
