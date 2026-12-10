# The Python web version: pages rendered on the server, standard library only.
# Hardened: a distroless Python runtime (no shell, no pip), run as a non-root user.
FROM gcr.io/distroless/python3-debian13:nonroot@sha256:ea9e345788506e3b546f48ac256f461ab4c98bd08360878ae27fb1ec500304f0
COPY web/shared/hocuspocus.css /app/web/shared/
COPY web/python/server.py /app/web/python/
ENV HOST=0.0.0.0 PORT=8000 PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1
EXPOSE 8000
USER 65532:65532
ENTRYPOINT ["/usr/bin/python3", "/app/web/python/server.py"]
