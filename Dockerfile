FROM ubuntu:24.04

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       ca-certificates \
       git \
       openssh-client \
       nodejs \
       npm \
       libasound2t64 \
       libdbus-1-3 \
       libgbm1 \
       libglib2.0-0t64 \
       libnss3 \
       libx11-6 \
       libx11-xcb1 \
       libxcb1 \
       libxcomposite1 \
       libxdamage1 \
       libxext6 \
       libxfixes3 \
       libxrandr2 \
       tar \
    && npm install --global @anthropic-ai/claude-code @openai/codex @opencode/cli \
    && claude --version \
    && codex --version \
    && opencode --version \
    && rm -rf /var/lib/apt/lists/* /root/.npm

COPY orca-server-linux-x64.tar.gz /tmp/orca-server.tar.gz
RUN mkdir -p /opt/orca \
    && tar -xzf /tmp/orca-server.tar.gz -C /opt/orca \
    && rm -f /tmp/orca-server.tar.gz

RUN useradd --create-home --uid 10001 --shell /usr/sbin/nologin orca \
    && mkdir -p /var/lib/orca /srv/repos \
    && chown -R orca:orca /var/lib/orca /srv/repos /opt/orca

COPY entrypoint.sh /usr/local/bin/orca-entrypoint
RUN chmod 0755 /usr/local/bin/orca-entrypoint

USER orca
WORKDIR /var/lib/orca

ENV ORCA_PORT=6768

EXPOSE 6768
ENTRYPOINT ["/usr/local/bin/orca-entrypoint"]
