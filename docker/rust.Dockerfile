# Hardened: an empty image holding one static binary, run as a non-root user.
FROM rust:1-alpine@sha256:18f976945a72e7862f00f6aa3b3c96e4abb0db4316dbb098498b0eb1b936c915 AS build
WORKDIR /src
COPY rust/hocuspocus.rs .
RUN rustc -O -C target-feature=+crt-static -C strip=symbols hocuspocus.rs -o /hocuspocus

FROM scratch
COPY --from=build --chmod=0555 /hocuspocus /hocuspocus
USER 65532:65532
ENTRYPOINT ["/hocuspocus"]
