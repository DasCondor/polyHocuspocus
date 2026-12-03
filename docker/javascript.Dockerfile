# Hardened: a distroless Node.js runtime (no shell, no npm), run as a non-root user.
FROM gcr.io/distroless/nodejs24-debian13:nonroot@sha256:8beef58914f2d015cc01f24e8b004761363b7613163049cb7b751eb475cfe5a7
COPY javascript/hocuspocus.js /app/
USER 65532:65532
ENTRYPOINT ["/nodejs/bin/node", "/app/hocuspocus.js"]
