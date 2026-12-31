# Hardened: the package manager is removed; runs as a non-root user.
FROM bash:5@sha256:86e6fc84d9b6aee1501da6eeaf3b5c89b7c3dc2b57de12fa4c642d02f8b66fd1
RUN apk upgrade --no-cache && apk --purge del apk-tools
COPY bash/hocuspocus.sh /app/
USER 65534:65534
ENTRYPOINT ["bash", "/app/hocuspocus.sh"]
