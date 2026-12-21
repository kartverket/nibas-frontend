FROM dhi.io/caddy:2.11.9-debian13@sha256:30e5d672d8445178f6781ea16521bafaf672c40119bd866b22372c977441794a

COPY /build /srv

ENV PORT=8080
ENV TZ=Europe/Oslo
COPY build-config/caddy/Caddyfile /etc/caddy/Caddyfile
USER 65532
EXPOSE 8080