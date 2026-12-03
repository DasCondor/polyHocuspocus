# Hardened: a distroless Node.js runtime (no shell, no npm), run as a non-root user.
# Node.js 24 runs TypeScript directly by stripping the types.
FROM gcr.io/distroless/nodejs24-debian13:nonroot@sha256:8beef58914f2d015cc01f24e8b004761363b7613163049cb7b751eb475cfe5a7
COPY typescript/hocuspocus.ts /app/
USER 65532:65532
ENTRYPOINT ["/nodejs/bin/node", "--no-warnings", "/app/hocuspocus.ts"]
