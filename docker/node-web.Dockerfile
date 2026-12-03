# The Node.js web version: pages rendered on the server.
# Hardened: a distroless Node.js runtime (no shell, no npm), run as a non-root user.
FROM gcr.io/distroless/nodejs24-debian13:nonroot@sha256:8beef58914f2d015cc01f24e8b004761363b7613163049cb7b751eb475cfe5a7
COPY web/shared/hocuspocus.css /app/web/shared/
COPY web/node/server.js /app/web/node/
ENV HOST=0.0.0.0 PORT=3000 NODE_ENV=production
EXPOSE 3000
USER 65532:65532
ENTRYPOINT ["/nodejs/bin/node", "/app/web/node/server.js"]
