FROM ubuntu:24.04

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       ca-certificates \
       git \
       libasound2t64 \
       libatk-bridge2.0-0t64 \
       libatk1.0-0t64 \
       libc6 \
       libcairo2 \
       libcups2t64 \
       libdbus-1-3 \
       libdrm2 \
       libgbm1 \
       libglib2.0-0t64 \
       libgtk-3-0t64 \
       libnspr4 \
       libnss3 \
       libpango-1.0-0 \
       libpangocairo-1.0-0 \
       libsecret-1-0 \
       libx11-6 \
       libx11-xcb1 \
       libxcb1 \
       libxcomposite1 \
       libxdamage1 \
       libxext6 \
       libxfixes3 \
       libxrandr2 \
       libxshmfence1 \
       libxtst6 \
       libfuse2t64 \
       openssh-client \
       squashfs-tools \
       xvfb \
    && rm -rf /var/lib/apt/lists/*

COPY orca-linux.AppImage /tmp/orca-linux.AppImage
RUN chmod 0755 /tmp/orca-linux.AppImage \
    && /tmp/orca-linux.AppImage --appimage-extract \
    && mv /squashfs-root /opt/orca \
    && rm -f /tmp/orca-linux.AppImage \
    && test -x /opt/orca/orca-ide

RUN useradd --create-home --uid 10001 --shell /usr/sbin/nologin orca \
    && mkdir -p /var/lib/orca /srv/repos \
    && chown -R orca:orca /var/lib/orca /srv/repos /opt/orca

COPY entrypoint.sh /usr/local/bin/orca-entrypoint
RUN chmod 0755 /usr/local/bin/orca-entrypoint

USER orca
WORKDIR /var/lib/orca

ENV ORCA_PORT=6768
ENV DISPLAY=:99

EXPOSE 6768
ENTRYPOINT ["/usr/local/bin/orca-entrypoint"]
