# Generated from a verified, guarded SWAG build.
FROM lscr.io/linuxserver/swag@sha256:803a1e5e622df08b8f16167096e513bd6094d9801664c35b031502b512de3dd7
LABEL org.opencontainers.image.title="RTHO hardened SWAG" \
      org.opencontainers.image.source="https://github.com/rtho782/swag-hardened" \
      org.opencontainers.image.version="5.12.0-ls508-20261216-b3d25e60c0d1" \
      org.opencontainers.image.base.name="lscr.io/linuxserver/swag@sha256:803a1e5e622df08b8f16167096e513bd6094d9801664c35b031502b512de3dd7"
COPY alpine-packages.lock /usr/local/share/rtho-swag/alpine-packages.lock
COPY module-policy.sh /usr/local/lib/rtho-swag/module-policy.sh
RUN sed -i 's|http://|https://|g' /etc/apk/repositories \
 && xargs apk add --no-cache --upgrade < /usr/local/share/rtho-swag/alpine-packages.lock \
 && chmod 0555 /usr/local/lib/rtho-swag/module-policy.sh \
 && /usr/local/lib/rtho-swag/module-policy.sh
