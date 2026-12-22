# Spring Boot APPUiO Example

A Spring Boot example application for training and deployment on OpenShift / APPUiO.

## Prerequisites

- **Java:** 25 (e.g., GraalVM or OpenJDK 25)
- **Gradle:** 9.x (included via Gradle Wrapper)
- **Container Tools (optional):** Podman / Buildah
- **OpenShift CLI (optional):** `oc`

## Local Build and Test

### Gradle

Build and test the application:

```bash
./gradlew clean build
```

Run the application locally:

```bash
./gradlew bootRun
```

> **Note:** On Windows, use `gradlew.bat` instead of `./gradlew`.

### Container

Build the image with Buildah:

```bash
buildah bud -t example-spring-boot-for-training .
```

Run the image with Podman:

```bash
podman run -ti -p 8080:8080 -p 9000:9000 localhost/example-spring-boot-for-training:latest
```

## How to Deploy on OpenShift / APPUiO

### 1. Create a New OpenShift Project

```bash
oc new-project example-spring-boot
```

### 2. Deploy from Source (Docker Strategy)

Build directly from the Git repository and expose the service:

```bash
oc new-app https://github.com/appuio/example-spring-boot-for-training.git --strategy=docker --name=appuio-spring-boot-ex
oc expose service appuio-spring-boot-ex
```

### 3. Deploy Pre-built Image from DockerHub

Alternatively, use the pre-built image:

```bash
oc new-app appuio/example-spring-boot
```

## Endpoints

- **Application:** <http://localhost:8080>
- **REST API (`Hello`):**
    - `GET /hellos` – List all entries
    - `GET /hellos/{id}` – Get entry by ID
    - `POST /hellos/{name}` – Create a new entry
- **Health (Actuator):** <http://localhost:9000/health>
- **Prometheus Metrics:** <http://localhost:9000/prometheus>

## Configuration

Enable request duration logs by setting the following environment variable:

```bash
LOGGING_LEVEL_CH_APPUIO_TECHLAB_CONTROLLER_REQUESTDURATIONFILTER=DEBUG
```