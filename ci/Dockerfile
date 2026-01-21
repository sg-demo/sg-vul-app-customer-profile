# syntax=docker/dockerfile:1
# Service: customer-profile
# Owner: team-identity
# Image: registry.sg-vul-app.example/customer-profile
ARG APP_VERSION=2.9.0
FROM eclipse-temurin:17.0.8_7-jdk-focal
LABEL org.opencontainers.image.title="customer-profile-ci"
ENV CI=true MAVEN_OPTS=-Xmx1g
WORKDIR /build
COPY . /build
RUN mkdir -p /build/reports
USER 10001
VOLUME /build/reports
ENTRYPOINT ["sh","-c","./mvnw -B verify"]
