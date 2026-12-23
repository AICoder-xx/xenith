# syntax=docker/dockerfile:1
FROM ubuntu:22.04

LABEL org.opencontainers.image.title="Xenith Pearl (PRL) GPU Miner" \
      org.opencontainers.image.description="High-efficiency NVIDIA CUDA & Tensor Core PearlHash miner (B200/H200/H100/A100 & RTX 50/40/30) with Per-Die Silicon Auto-Tune" \
      org.opencontainers.image.url="https://powcoins.ai/xenith" \
      org.opencontainers.image.source="https://github.com/AICoder-xx/xenith" \
      org.opencontainers.image.version="2.3.4"

ARG XENITH_VERSION=2.3.4
ARG XENITH_SHA256="63c79a795fe3cde2c21b1c4e551e68b9130a927fa8b3d9d984bbba4422e32287"
ARG LOCAL_ARCHIVE=""

ENV DEBIAN_FRONTEND=noninteractive \
    NVIDIA_VISIBLE_DEVICES=all \
    NVIDIA_DRIVER_CAPABILITIES=compute,utility \
    CUDA_DEVICE_ORDER=PCI_BUS_ID \
    POOL="tls://hk.pool.peryn.ai:3443" \
    BACKUP_POOL="singapore.pool.peryn.ai:3333" \
    PROXY="" \
    WALLET="" \
    WORKER="auto" \
    PASS="x" \
    AUTO_TUNE="0" \
    TUNE_MODE="efficiency" \
    TEMP_TARGET="83" \
    MEM_TEMP_TARGET="95" \
    MCLOCK="" \
    PL="" \
    CCLOCK="" \
    COFF="" \
    MOFF="" \
    CORE_MV="" \
    COMPUTE_QUOTA="" \
    DEVICES="auto" \
    API_BIND="127.0.0.1:4068" \
    STATS_INTERVAL="15" \
    EXTRA_ARGS=""

RUN apt-get update && apt-get install -y --no-install-recommends \
      ca-certificates \
      curl \
      tini \
      zstd \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /opt/xenith /etc/xenith /var/log/xenith \
    && chmod 0700 /etc/xenith

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
COPY . /tmp/build-ctx/

RUN set -eux; \
    if [ -n "${LOCAL_ARCHIVE}" ] && [ -f "/tmp/build-ctx/${LOCAL_ARCHIVE}" ]; then \
      cp "/tmp/build-ctx/${LOCAL_ARCHIVE}" /tmp/xenith.tar.zst; \
    else \
      curl -fsSL --retry 3 "https://dl.powcoins.ai/xenith/v${XENITH_VERSION}/xenith-${XENITH_VERSION}-linux-x86_64.tar.zst" -o /tmp/xenith.tar.zst \
      || curl -fsSL --retry 3 "https://github.com/AICoder-xx/xenith/releases/download/v${XENITH_VERSION}/xenith-${XENITH_VERSION}-linux-x86_64.tar.zst" -o /tmp/xenith.tar.zst; \
    fi; \
    if [ -z "${XENITH_SHA256}" ]; then \
      echo "XENITH_SHA256 build-arg is required" >&2; \
      exit 1; \
    fi; \
    echo "${XENITH_SHA256}  /tmp/xenith.tar.zst" | sha256sum -c -; \
    tar --zstd -xf /tmp/xenith.tar.zst -C /opt/xenith; \
    ln -sf /opt/xenith/bin/xenith /usr/local/bin/xenith; \
    chmod 0755 /usr/local/bin/docker-entrypoint.sh; \
    rm -rf /tmp/xenith.tar.zst /tmp/build-ctx; \
    /opt/xenith/bin/xenith --version

WORKDIR /opt/xenith
EXPOSE 4068

HEALTHCHECK --interval=30s --timeout=5s --start-period=25s --retries=3 \
  CMD bash -c 'p="${API_PORT:-${API_BIND##*:}}"; curl -fsS "http://127.0.0.1:${p:-4068}/" >/dev/null || exit 1'

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/docker-entrypoint.sh"]
