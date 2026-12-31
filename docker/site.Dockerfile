# The whole website: builds the Angular, React and Vue versions, assembles
# the site with tools/build_site.py, and serves it with nginx.
# Hardened: Alpine's nginx run as its non-root user on port 8080, with security
# headers, no package manager and no entrypoint scripts; only /tmp is written to.
FROM node:24-alpine@sha256:deb5d6677935319519001805859a80efb24b45a7e9e291f574809f3b938eba6f AS build
RUN apk add --no-cache python3
WORKDIR /src
COPY web/angular/package.json web/angular/package-lock.json web/angular/
COPY web/react/package.json web/react/package-lock.json web/react/
COPY web/vue/package.json web/vue/package-lock.json web/vue/
# --ignore-scripts: no dependency gets to run install scripts during the build.
RUN for app in angular react vue; do npm ci --prefix web/$app --ignore-scripts --no-audit --no-fund || exit 1; done
COPY . .
RUN for app in angular react vue; do npm run build --prefix web/$app || exit 1; done \
 && python3 tools/build_site.py

FROM alpine:3@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
RUN apk upgrade --no-cache && apk add --no-cache nginx && apk --purge del apk-tools \
 && rm -rf /etc/nginx/http.d /var/lib/nginx/html
COPY docker/nginx.conf /etc/nginx/nginx.conf
COPY --from=build /src/_site /usr/share/nginx/html
# Alpine's nginx user and group
USER 100:101
EXPOSE 8080
ENTRYPOINT ["nginx", "-e", "/dev/stderr", "-g", "daemon off;"]
