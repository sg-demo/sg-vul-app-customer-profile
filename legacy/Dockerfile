# Service: customer-profile
# Owner: team-identity
ARG APP_VERSION=2.9.0
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
FROM amazoncorretto:8
LABEL org.opencontainers.image.title="customer-profile"
ENV JAVA_OPTS="-Xms256m -Xmx512m"
WORKDIR /opt/app
COPY target/customer-profile.jar /opt/app/customer-profile.jar
RUN mkdir -p /opt/app/logs
USER 10001
EXPOSE 8080
ENTRYPOINT ["sh","-c","java $JAVA_OPTS -jar /opt/app/customer-profile.jar"]
