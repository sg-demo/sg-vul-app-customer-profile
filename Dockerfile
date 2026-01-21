# syntax=docker/dockerfile:1
# Service: customer-profile
# Owner: team-identity
ARG BUILD_DATE
FROM eclipse-temurin:17.0.8_7-jdk-focal AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:17.0.8_7-jre-focal
WORKDIR /opt/app
COPY --from=build /src/target/customer-profile.jar /opt/app/customer-profile.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/customer-profile.jar"]
