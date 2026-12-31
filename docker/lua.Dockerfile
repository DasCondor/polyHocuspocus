# Hardened: the package manager is removed after install; runs as a non-root user.
FROM alpine:3@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
RUN apk upgrade --no-cache && apk add --no-cache lua5.4 && apk --purge del apk-tools
COPY lua/hocuspocus.lua /app/
USER 65534:65534
ENTRYPOINT ["lua5.4", "/app/hocuspocus.lua"]
