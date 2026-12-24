# Hardened: a distroless Java runtime (no shell, no package manager), run as a non-root user.
FROM eclipse-temurin:21-jdk@sha256:a23dfdaf46f0fed2a5332565fe504fc02cfe0149ca68f6a58722ab96020cf68d AS build
WORKDIR /src
COPY java/HocusPocus.java .
RUN javac -d /out HocusPocus.java

FROM gcr.io/distroless/java21-debian13:nonroot@sha256:249e69f52732caa6fe4d316fbad209a624ca9652f9c3f61a0dfc91105bdee0e3
COPY --from=build /out /app
USER 65532:65532
# -XX:-UsePerfData writes nothing to /tmp, so it runs on a read-only filesystem.
ENTRYPOINT ["/usr/bin/java", "-XX:-UsePerfData", "-cp", "/app", "HocusPocus"]
