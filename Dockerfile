FROM maven:3.10.0-eclipse-temurin-27 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn -B dependency:go-offline
COPY src src
RUN mvn -B package -DskipTests

FROM eclipse-temurin:25-jre
WORKDIR /app
RUN useradd --system --create-home specradar
COPY --from=build /app/target/*.jar app.jar
USER specradar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
