FROM dhi.io/caddy:2.11.9-debian13@sha256:ff8686142942093761eb53e2997bbec3145a693c599cc63f43f56c312b29948d

COPY /build /srv

ENV PORT=8080
ENV TZ=Europe/Oslo
COPY build-config/caddy/Caddyfile /etc/caddy/Caddyfile
USER 65532
EXPOSE 8080