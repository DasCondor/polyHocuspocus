# Hardened: the package manager is removed after install; runs as a non-root user.
FROM alpine:3@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc
RUN apk upgrade --no-cache && apk add --no-cache lua5.4 && apk --purge del apk-tools
COPY lua/hocuspocus.lua /app/
USER 65534:65534
ENTRYPOINT ["lua5.4", "/app/hocuspocus.lua"]
