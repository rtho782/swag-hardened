# Generated from a verified, guarded SWAG build.
FROM lscr.io/linuxserver/swag@sha256:e777411b50e12917ccef20882c2fd5ba019b139ed064602171827ccff49d6cb2
LABEL org.opencontainers.image.title="RTHO hardened SWAG" \
      org.opencontainers.image.source="https://github.com/rtho782/swag-hardened" \
      org.opencontainers.image.version="5.12.1-ls511-20261227-ad5577bb8dad" \
      org.opencontainers.image.base.name="lscr.io/linuxserver/swag@sha256:e777411b50e12917ccef20882c2fd5ba019b139ed064602171827ccff49d6cb2"
COPY alpine-packages.lock /usr/local/share/rtho-swag/alpine-packages.lock
COPY module-policy.sh /usr/local/lib/rtho-swag/module-policy.sh
RUN sed -i 's|http://|https://|g' /etc/apk/repositories \
 && xargs apk add --no-cache --upgrade < /usr/local/share/rtho-swag/alpine-packages.lock \
 && chmod 0555 /usr/local/lib/rtho-swag/module-policy.sh \
 && /usr/local/lib/rtho-swag/module-policy.sh
