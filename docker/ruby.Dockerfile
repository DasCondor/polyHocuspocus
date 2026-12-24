# Hardened: the package manager is removed; runs as a non-root user.
FROM ruby:3-alpine@sha256:9dcabcff41be1383e226da7504827406e535d3b694763881608240759dc68cdc
RUN apk upgrade --no-cache && apk --purge del apk-tools
COPY ruby/hocuspocus.rb /app/
USER 65534:65534
ENTRYPOINT ["ruby", "/app/hocuspocus.rb"]
