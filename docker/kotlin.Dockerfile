# Hardened: a distroless Java runtime (no shell, no package manager), run as a non-root user.
FROM eclipse-temurin:21-jdk@sha256:a23dfdaf46f0fed2a5332565fe504fc02cfe0149ca68f6a58722ab96020cf68d AS build
# The Kotlin compiler from the JetBrains GitHub release, checked against its published SHA-256.
ADD --checksum=sha256:7cc140e76daf416a0424a5557f99afd7ca89ebd463ea1101261e3e01c33e75cd \
    https://github.com/JetBrains/kotlin/releases/download/v2.4.21/kotlin-compiler-2.4.21.zip /tmp/kotlin.zip
WORKDIR /opt
RUN jar xf /tmp/kotlin.zip && chmod +x kotlinc/bin/*
WORKDIR /src
COPY kotlin/hocuspocus.kt .
RUN /opt/kotlinc/bin/kotlinc hocuspocus.kt -include-runtime -d /hocuspocus.jar

FROM gcr.io/distroless/java21-debian13:nonroot@sha256:249e69f52732caa6fe4d316fbad209a624ca9652f9c3f61a0dfc91105bdee0e3
COPY --from=build /hocuspocus.jar /app/hocuspocus.jar
USER 65532:65532
# -XX:-UsePerfData writes nothing to /tmp, so it runs on a read-only filesystem.
ENTRYPOINT ["/usr/bin/java", "-XX:-UsePerfData", "-jar", "/app/hocuspocus.jar"]
