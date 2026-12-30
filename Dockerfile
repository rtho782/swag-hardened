# Generated from a verified, guarded SWAG build.
FROM lscr.io/linuxserver/swag@sha256:b5c736ed4d4705be9f5e083d72f86251f5f80f8bf3eaaa6e21c26816095cdbb5
LABEL org.opencontainers.image.title="RTHO hardened SWAG" \
      org.opencontainers.image.source="https://github.com/rtho782/swag-hardened" \
      org.opencontainers.image.version="5.12.1-ls512-20261230-7f3f33cca936" \
      org.opencontainers.image.base.name="lscr.io/linuxserver/swag@sha256:b5c736ed4d4705be9f5e083d72f86251f5f80f8bf3eaaa6e21c26816095cdbb5"
COPY alpine-packages.lock /usr/local/share/rtho-swag/alpine-packages.lock
COPY module-policy.sh /usr/local/lib/rtho-swag/module-policy.sh
RUN sed -i 's|http://|https://|g' /etc/apk/repositories \
 && xargs apk add --no-cache --upgrade < /usr/local/share/rtho-swag/alpine-packages.lock \
 && chmod 0555 /usr/local/lib/rtho-swag/module-policy.sh \
 && /usr/local/lib/rtho-swag/module-policy.sh
