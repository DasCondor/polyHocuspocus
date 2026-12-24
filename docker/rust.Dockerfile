# Hardened: an empty image holding one static binary, run as a non-root user.
FROM rust:1-alpine@sha256:1906bb6dd3d6de828a5b0707f06fb35c1f1de4e79c3bceb0193df54e7caa6d32 AS build
WORKDIR /src
COPY rust/hocuspocus.rs .
RUN rustc -O -C target-feature=+crt-static -C strip=symbols hocuspocus.rs -o /hocuspocus

FROM scratch
COPY --from=build --chmod=0555 /hocuspocus /hocuspocus
USER 65532:65532
ENTRYPOINT ["/hocuspocus"]
