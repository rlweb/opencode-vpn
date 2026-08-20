FROM node:24-bookworm-slim

ARG OPENCODE_VERSION=beta

ENV HOME=/root \
    XDG_CONFIG_HOME=/root/.config \
    XDG_DATA_HOME=/root/.local/share

RUN apt-get update \
    && apt-get install --no-install-recommends -y ca-certificates curl git openssh-client ripgrep \
    && npm install --global "@opencode-ai/cli@${OPENCODE_VERSION}" "pnpm@11.22" playwright \
    && playwright install --with-deps chromium \
    && opencode2 --version \
    && pnpm --version \
    && playwright --version \
    && playwright install --list \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /repo

ENTRYPOINT ["opencode2"]
