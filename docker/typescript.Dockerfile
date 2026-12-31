# Hardened: a distroless Node.js runtime (no shell, no npm), run as a non-root user.
# Node.js 24 runs TypeScript directly by stripping the types.
FROM gcr.io/distroless/nodejs24-debian13:nonroot@sha256:5fdb66b60fd1637afb585b529db7d4a3c58df77d6deecae93e6fb918844497fe
COPY typescript/hocuspocus.ts /app/
USER 65532:65532
ENTRYPOINT ["/nodejs/bin/node", "--no-warnings", "/app/hocuspocus.ts"]
