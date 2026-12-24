# syntax=docker/dockerfile:1
FROM maven:3.9-eclipse-temurin-17 AS build

ADD pom.xml /pom.xml
ADD src /src
ADD ci_settings.xml /ci_settings.xml

# GitHub supplies individual secrets. GitLab Auto DevOps forwards a single file.
RUN --mount=type=secret,id=SETTINGS_XML_USERNAME,env=SETTINGS_XML_USERNAME \
    --mount=type=secret,id=SETTINGS_XML_PASSWORD,env=SETTINGS_XML_PASSWORD \
    --mount=type=secret,id=auto-devops-build-secrets \
    set -e; \
    if [ -f /run/secrets/auto-devops-build-secrets ]; then \
      set -a; . /run/secrets/auto-devops-build-secrets; set +a; \
    fi; \
    mvn clean install -s /ci_settings.xml

FROM eclipse-temurin:17-jre

COPY --from=build target/smart-service-registration.jar /smart-service-registration.jar

RUN apt-get update && apt-get install -y curl

ENV TZ="Europe/Amsterdam"

EXPOSE 8080

ENTRYPOINT [ "sh", "-c", "java -jar /smart-service-registration.jar" ]
