# syntax=docker/dockerfile:1
# Service: customer-profile
# Owner: team-identity
ARG BUILD_DATE
FROM eclipse-temurin:17.0.9_9-jdk-focal AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:17.0.21.1_2-jre-jammy
WORKDIR /opt/app
COPY --from=build /src/target/customer-profile.jar /opt/app/customer-profile.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/customer-profile.jar"]
