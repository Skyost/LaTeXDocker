FROM texlive/texlive:latest
LABEL maintainer="Skyost <me@skyost.eu>"

LABEL \
  org.opencontainers.image.title="Docker Image of TeXLive" \
  org.opencontainers.image.authors="Skyost <me@skyost.eu>" \
  org.opencontainers.image.source="https://github.com/Skyost/LaTeXDocker" \
  org.opencontainers.image.licenses="MIT"

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

WORKDIR /__w/

COPY \
  setup.sh \
  /__w/

RUN apt-get update \
    && apt-get install -y --no-install-recommends locales \
    && sed -i 's/^# *\(fr_FR.UTF-8 UTF-8\)/\1/' /etc/locale.gen \
    && locale-gen fr_FR.UTF-8 \
    && update-locale LANG=fr_FR.UTF-8 \
    && rm -rf /var/lib/apt/lists/*

ENV LANG=fr_FR.UTF-8
ENV LANGUAGE=fr_FR:fr
ENV LC_ALL=fr_FR.UTF-8
ENV PATH="/usr/local/texlive/2022/bin/x86_64-linux:${PATH}"

RUN ./setup.sh

