# Koodisto

Koodisto is an application for managing and distributing common codecs to ease up intercommunication
between services.

## Technologies

Koodisto is Spring Boot application which uses PostgreSQL database as persistent data storage.

## Developing

### Prerequisites

* Java 21
* tmux
* docker
* Node.js 24

Install frontend dependencies with:

```bash
cd koodisto-app
nvm use
corepack enable
pnpm ci
```

### Running tests

Run `oph-koodisto-test-db` (e.g. with the start local env script)

`./mvnw clean test`

### Running application locally

Run `./start-local-env.sh`
