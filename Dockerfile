# Generated from a verified, guarded SWAG build.
FROM lscr.io/linuxserver/swag@sha256:fd8f4e67d882f588d7acb76c6981deb7f255e39b2bbef0ff5bea13d4e77cb06b
LABEL org.opencontainers.image.title="RTHO hardened SWAG" \
      org.opencontainers.image.source="https://github.com/rtho782/swag-hardened" \
      org.opencontainers.image.version="5.12.1-ls509-20261218-1a522dbed774" \
      org.opencontainers.image.base.name="lscr.io/linuxserver/swag@sha256:fd8f4e67d882f588d7acb76c6981deb7f255e39b2bbef0ff5bea13d4e77cb06b"
COPY alpine-packages.lock /usr/local/share/rtho-swag/alpine-packages.lock
COPY module-policy.sh /usr/local/lib/rtho-swag/module-policy.sh
RUN sed -i 's|http://|https://|g' /etc/apk/repositories \
 && xargs apk add --no-cache --upgrade < /usr/local/share/rtho-swag/alpine-packages.lock \
 && chmod 0555 /usr/local/lib/rtho-swag/module-policy.sh \
 && /usr/local/lib/rtho-swag/module-policy.sh
