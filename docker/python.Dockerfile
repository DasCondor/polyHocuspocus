# Hardened: a distroless Python runtime (no shell, no pip), run as a non-root user.
FROM gcr.io/distroless/python3-debian13:nonroot@sha256:ea9e345788506e3b546f48ac256f461ab4c98bd08360878ae27fb1ec500304f0
COPY python/hocuspocus.py /app/
ENV PYTHONDONTWRITEBYTECODE=1
USER 65532:65532
ENTRYPOINT ["/usr/bin/python3", "/app/hocuspocus.py"]
