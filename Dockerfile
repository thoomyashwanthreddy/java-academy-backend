FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /build
COPY pom.xml .
COPY src src
RUN mvn -B verify
FROM eclipse-temurin:21-jre
WORKDIR /app
RUN groupadd -r academy && useradd -r -g academy academy
COPY --from=build /build/target/java-academy-backend-5.2.0.jar app.jar
USER academy
EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]
