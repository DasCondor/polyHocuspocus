# Hardened: the package manager is removed; runs as a non-root user.
FROM bash:5@sha256:7735d3c2e575aa30afc281d80934d6ad89e55920de2d70094c8a6d92197f11d4
RUN apk upgrade --no-cache && apk --purge del apk-tools
COPY bash/hocuspocus.sh /app/
USER 65534:65534
ENTRYPOINT ["bash", "/app/hocuspocus.sh"]
