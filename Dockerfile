# ===== Stage 1 — Build app =====
FROM gradle:8-jdk21 AS builder
WORKDIR /app
COPY . .
RUN gradle bootJar --no-daemon

# ===== Stage 2 — Run app =====
FROM eclipse-temurin:21-jdk
WORKDIR /app

COPY --from=builder /app/build/libs/*.jar app.jar

ENV SPRING_DATASOURCE_URL=jdbc:postgresql://db:5432/lab_11
ENV SPRING_DATASOURCE_USERNAME=user
ENV SPRING_DATASOURCE_PASSWORD=useruser

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
