# Hardened: an empty image holding one static binary, run as a non-root user.
FROM golang:1-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS build
WORKDIR /src
COPY go/hocuspocus.go .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /hocuspocus hocuspocus.go

FROM scratch
COPY --from=build --chmod=0555 /hocuspocus /hocuspocus
USER 65532:65532
ENTRYPOINT ["/hocuspocus"]
