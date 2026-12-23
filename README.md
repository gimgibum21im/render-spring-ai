# render-spring-ai

A minimal Spring Boot 4 application using Spring MVC and Thymeleaf, prepared for deployment on [Render](https://render.com/).

## Stack

- Java 21
- Spring Boot 4.0.1
- Spring MVC
- Thymeleaf
- Gradle (Groovy DSL)

## Run locally

```bash
gradle bootRun
```

Open [http://localhost:8080](http://localhost:8080).

## Build and run with Docker

The multi-stage `Dockerfile` builds the executable JAR in a Gradle/JDK image and runs it in a lightweight JRE image.

```bash
docker build -t render-spring-ai .
docker run --rm -p 8080:8080 -e PORT=8080 render-spring-ai
```

The application listens on `0.0.0.0` and uses Render's `PORT` environment variable (default: `8080`). No GitHub Actions workflow is included; configure Render to build from the repository's Dockerfile.
