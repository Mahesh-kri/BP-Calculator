# --- Build stage ---
FROM maven:3.10.0-eclipse-temurin-27 AS build
WORKDIR /app

# Cache dependencies first
COPY pom.xml .
RUN mvn -B -q dependency:go-offline

# Build the application
COPY src ./src
RUN mvn -B -q clean package -DskipTests

# --- Runtime stage ---
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

RUN apk upgrade --no-cache \
    && addgroup -S spring \
    && adduser -S spring -G spring
USER spring:spring

COPY --from=build /app/target/bpcalculator-*.jar app.jar

EXPOSE 5000

ENV JAVA_OPTS="-XX:MaxRAMPercentage=75.0"
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]
