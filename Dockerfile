FROM dhi.io/caddy:2.11.9-debian13@sha256:c8de33b600c58af4695b8192b72a0edaa2a3728fa949c578471e0b28dd3ce6fe

COPY /build /srv

ENV PORT=8080
ENV TZ=Europe/Oslo
COPY build-config/caddy/Caddyfile /etc/caddy/Caddyfile
USER 65532
EXPOSE 8080