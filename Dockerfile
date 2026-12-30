ARG NODE_VERSION=22.24
ARG UMAMI_VERSION=3.5.1

FROM node:${NODE_VERSION}-alpine AS patched-node

FROM ghcr.io/umami-software/umami:${UMAMI_VERSION}

ARG NODE_VERSION

COPY --from=patched-node \
    /usr/local/bin/node \
    /usr/local/bin/node

ENV NODE_VERSION=${NODE_VERSION}

RUN version="$(node --version)" \
    && { test "$version" = "v${NODE_VERSION}" || test "${version%.*}" = "v${NODE_VERSION}"; }
