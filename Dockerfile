# Generated from a verified, guarded SWAG build.
FROM lscr.io/linuxserver/swag@sha256:ec9c81261334e9294d8ef1e9cef4bbde3a617955942482a9d4c0139b79b463ab
LABEL org.opencontainers.image.title="RTHO hardened SWAG" \
      org.opencontainers.image.source="https://github.com/rtho782/swag-hardened" \
      org.opencontainers.image.version="5.12.1-ls512-20261229-dbb36ced47a7" \
      org.opencontainers.image.base.name="lscr.io/linuxserver/swag@sha256:ec9c81261334e9294d8ef1e9cef4bbde3a617955942482a9d4c0139b79b463ab"
COPY alpine-packages.lock /usr/local/share/rtho-swag/alpine-packages.lock
COPY module-policy.sh /usr/local/lib/rtho-swag/module-policy.sh
RUN sed -i 's|http://|https://|g' /etc/apk/repositories \
 && xargs apk add --no-cache --upgrade < /usr/local/share/rtho-swag/alpine-packages.lock \
 && chmod 0555 /usr/local/lib/rtho-swag/module-policy.sh \
 && /usr/local/lib/rtho-swag/module-policy.sh
