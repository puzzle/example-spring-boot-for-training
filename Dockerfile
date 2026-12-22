FROM registry.access.redhat.com/ubi10/openjdk-25

LABEL org.opencontainers.image.authors="midcicd@puzzle.ch" \
      io.k8s.description="APPUiO Example Spring Boot App" \
      io.k8s.display-name="APPUiO Spring Boot App" \
      io.openshift.expose-services="8080:http" \
      io.openshift.tags="springboot"

EXPOSE 8080 9000

# Temporär als root wechseln, um Rechte sauber zu setzen
USER root
RUN mkdir -p /tmp/src/
COPY --chown=185:0 . /tmp/src/
# Sicherstellen, dass auch ein vorhandener build-Ordner bzw. /deployments beschreibbar ist
RUN chown -R 185:0 /tmp/src/ /deployments/

# Zurück zum Standard-Benutzer des Images
USER 185

RUN cd /tmp/src && sh gradlew build --no-daemon

RUN ln -s /tmp/src/build/libs/springboots2idemo*.jar /deployments/springboots2idemo.jar