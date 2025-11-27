# Multi-stage Maven build -> small runtime image
FROM maven:3.9.0-eclipse-temurin-17-alpine AS build
WORKDIR /workspace
COPY pom.xml .
COPY src ./src
RUN mvn -B -DskipTests package

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
# copy built jar (uses wildcard so we don't need exact name)
COPY --from=build /workspace/target/*.jar app.jar

# expose the port your Spring app uses
EXPOSE 8070

ENTRYPOINT ["java","-jar","/app/app.jar"]
