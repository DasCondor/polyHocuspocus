# Hardened: an empty image holding one static binary, run as a non-root user.
FROM alpine:3@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e AS build
RUN apk add --no-cache build-base
WORKDIR /src
COPY c/hocuspocus.c .
RUN cc -std=c99 -Wall -Wextra -O2 -static -fstack-protector-strong -D_FORTIFY_SOURCE=2 hocuspocus.c -o /hocuspocus

FROM scratch
COPY --from=build --chmod=0555 /hocuspocus /hocuspocus
USER 65532:65532
ENTRYPOINT ["/hocuspocus"]
