FROM maven:3.10.2-amazoncorretto-21-al2023@sha256:42d2cf0ecd88292708c764d43f9355da1b3b451b06038f3dc4cb22a97a712d28 AS build
WORKDIR /build
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ENV NVM_DIR=/opt/nvm

COPY .nvmrc ./
COPY scripts/lib/nvm.sh ${NVM_DIR}/nvm.sh

RUN source "$NVM_DIR/nvm.sh" --no-use \
  && nvm install

COPY koodisto-app ./koodisto-app
WORKDIR /build/koodisto-app

RUN source "$NVM_DIR/nvm.sh" --no-use \
  && nvm use \
  && corepack enable \
  && pnpm ci \
  && pnpm run build

WORKDIR /build
COPY koodisto-service ./koodisto-service
COPY koodisto-api ./koodisto-api
COPY pom.xml .
COPY codebuild-mvn-settings.xml .

RUN mvn clean package -s codebuild-mvn-settings.xml -DskipTests

FROM amazoncorretto:21.0.13@sha256:9eb1adc70aa8efe5c731b2ab4f0988c43e9ce3ff4de746518f169f1089aa7b63
WORKDIR /app

COPY --from=build /build/koodisto-service/target/koodisto-service.jar koodisto-service.jar
COPY --chmod=755 <<"EOF" /app/entrypoint.sh
#!/bin/bash
set -o errexit -o nounset -o pipefail
exec java -XX:MaxRAMPercentage=75 -jar koodisto-service.jar
EOF

ENTRYPOINT ["/app/entrypoint.sh"]
