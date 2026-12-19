# Generated from a verified, guarded SWAG build.
FROM lscr.io/linuxserver/swag@sha256:2fc4fe31c3186f86de4745277dc4b13f3f7da432f1207ec10f8f1df2333c855c
LABEL org.opencontainers.image.title="RTHO hardened SWAG" \
      org.opencontainers.image.source="https://github.com/rtho782/swag-hardened" \
      org.opencontainers.image.version="5.12.1-ls510-20261219-d03cd04df0fd" \
      org.opencontainers.image.base.name="lscr.io/linuxserver/swag@sha256:2fc4fe31c3186f86de4745277dc4b13f3f7da432f1207ec10f8f1df2333c855c"
COPY alpine-packages.lock /usr/local/share/rtho-swag/alpine-packages.lock
COPY module-policy.sh /usr/local/lib/rtho-swag/module-policy.sh
RUN sed -i 's|http://|https://|g' /etc/apk/repositories \
 && xargs apk add --no-cache --upgrade < /usr/local/share/rtho-swag/alpine-packages.lock \
 && chmod 0555 /usr/local/lib/rtho-swag/module-policy.sh \
 && /usr/local/lib/rtho-swag/module-policy.sh
