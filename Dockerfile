# Generated from a verified, guarded SWAG build.
FROM lscr.io/linuxserver/swag@sha256:f61b985594855a3fc76f6f42d1328bf8713120d6261d2e613e9a81033887cbcc
LABEL org.opencontainers.image.title="RTHO hardened SWAG" \
      org.opencontainers.image.source="https://github.com/rtho782/swag-hardened" \
      org.opencontainers.image.version="5.9.0-ls498-20261208-9b387f35f035" \
      org.opencontainers.image.base.name="lscr.io/linuxserver/swag@sha256:f61b985594855a3fc76f6f42d1328bf8713120d6261d2e613e9a81033887cbcc"
COPY alpine-packages.lock /usr/local/share/rtho-swag/alpine-packages.lock
COPY module-policy.sh /usr/local/lib/rtho-swag/module-policy.sh
RUN sed -i 's|http://|https://|g' /etc/apk/repositories \
 && xargs apk add --no-cache --upgrade < /usr/local/share/rtho-swag/alpine-packages.lock \
 && chmod 0555 /usr/local/lib/rtho-swag/module-policy.sh \
 && /usr/local/lib/rtho-swag/module-policy.sh
