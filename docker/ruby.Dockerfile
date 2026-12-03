# Hardened: the package manager is removed; runs as a non-root user.
FROM ruby:3-alpine@sha256:6da3ea1a535eac195b4c4c34007936dda0a3c97468199c28c599e265baa195e7
RUN apk upgrade --no-cache && apk --purge del apk-tools
COPY ruby/hocuspocus.rb /app/
USER 65534:65534
ENTRYPOINT ["ruby", "/app/hocuspocus.rb"]
