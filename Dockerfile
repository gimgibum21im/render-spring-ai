# Stage 1: Build the Spring Boot application with Gradle (Groovy DSL)
FROM gradle:8.14-jdk21-alpine AS build

WORKDIR /app

# Copy build scripts first to leverage Docker layer caching
COPY build.gradle settings.gradle ./
RUN gradle dependencies --no-daemon || true

# Copy source and build an executable Spring Boot JAR
COPY src ./src
RUN gradle bootJar --no-daemon

# Stage 2: Run the application on a lightweight JRE image
FROM eclipse-temurin:21-jre-alpine AS runtime

WORKDIR /app
ENV PORT=8080

COPY --from=build /app/build/libs/*.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75.0", "-jar", "/app/app.jar"]
