High-efficiency NVIDIA CUDA miner for **Pearl (`PRL` / `pearlhash`)** on **Linux**, **HiveOS**, and **Docker**.

New in `v1.1.2`: 1-rig Stratum mux, 12s zero-loss failover, SOCKS5 proxy, PearlHash V3 `zstd` & RTX 40 boost.

[Web Configurator & Benchmarks](https://powcoins.ai/xenith) · Guides: [English](https://github.com/AICoder-xx/xenith/blob/v1.1.2/README.md) · [繁體中文](https://github.com/AICoder-xx/xenith/blob/v1.1.2/README.zh-TW.md) · [日本語](https://github.com/AICoder-xx/xenith/blob/v1.1.2/README.ja.md) · [한국어](https://github.com/AICoder-xx/xenith/blob/v1.1.2/README.ko.md)

## Choose Your Platform (Downloads)

| Platform | Download / Image | Size | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-1.1.2-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.2/xenith-1.1.2-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v1.1.2/xenith-1.1.2-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.2/xenith-1.1.2-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.2/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 175.9 MiB<br>1000.9 KiB | `1a89f0b820c51ac39afd5691bd3ea16c2275c4d38c61ee8a56afad623765bfbc`<br>`44492784b753f21c9d76f2fd324a9911feaf871599d3df0a1ab7685ad242deb7` |
| **HiveOS**<br>Custom Miner | [`xenith-1.1.2.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.2/xenith-1.1.2.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v1.1.2/xenith-1.1.2.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.2/xenith-1.1.2.tar.gz.sha256)<br>*(Named `xenith-1.1.2.tar.gz` as required by HiveOS `custom-get`)* | 197.9 MiB | `067e9b831248a154eb832f7fc3d5d7c35f7988f00146695457820dbfb47038fa` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:1.1.2` · [Cloud Templates](https://github.com/AICoder-xx/xenith/tree/v1.1.2/docker/templates) | — | `sha256:7c4fbb39674ae27e5cfc587f038784c5ac10a362f530047f67149763ec9e4260` |
| **Windows 10 / 11** | No standalone `.exe` — run the **Linux** or **Docker** version inside **WSL2 (Ubuntu)** with your standard Windows NVIDIA driver. | — | — |

---

## Quick Start

### 1. Linux (`systemd` One-Line Install)

```bash
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --algo pearlhash \
  --url 'pearl-hk-1.pearlhash.io:9000' \
  --url 'pearl-sg-1.pearlhash.io:9000' \
  --user '<YOUR_PRL_WALLET>' \
  --worker 'rig01' \
  --auto-tune
```

To upgrade an existing Linux rig while keeping `/etc/xenith/config.json`:

```bash
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

### 2. HiveOS Custom Miner

- **Installation URL**: `https://dl.powcoins.ai/xenith/v1.1.2/xenith-1.1.2.tar.gz` (or `https://github.com/AICoder-xx/xenith/releases/download/v1.1.2/xenith-1.1.2.tar.gz`)
- **Hash algorithm**: `pearlhash` · **Template**: `%WAL%.%WORKER_NAME%` · **Extra args**: `--auto-tune` (or `--mclock 810`; optional `--proxy socks5://proxy-host:1080`)

### 3. Docker & Cloud GPUs (Vast.ai / RunPod / Clore)

```bash
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  -e AUTO_TUNE='1' \
  ghcr.io/aicoder-xx/xenith:1.1.2
```

---

## What's New in v1.1.2

- **RTX 40 / `4070m` (`sm_89`) Hashrate & Mobile Ada `P5` Fix** — Restored `sm_89` default routing to the broadcast-reordered `compact-b8a3` kernel with SM-proportional wave sizing (`<= 400 ms/scan` on `24–46 SM` cards such as `RTX 4070m` / `RTX 4060`), delivering `+6.8%` `TH/s/GHz` under `5s` job rotation vs `v1.1.1`'s `38,016`-row `compact-k6x32` at lower power, and updated HiveOS `pearl.json` + `--auto-tune` memory probing so mobile/workstation Ada GPUs avoid `-10%` to `-15%` `P5` core-clock drops under `--mclock 810`.
- **SOCKS5 Proxy Tunnel (`-x` / `--proxy` / `--socks5`)** — Full RFC 1928 + RFC 1929 (username/password auth) client routing all Stratum, primary-recovery probe, and fee/rotation connections via remote DNS (`ATYP=0x03`, fail-closed with zero direct fallback). Credentials are forwarded privately via `XENITH_SOCKS5_PROXY` (never exposed in worker `ps aux` / `/proc/<pid>/cmdline`), redacted in logs and TUI header (`Proxy: socks5h://***@host:port`), and supported in `config.json`, `install.sh`, HiveOS, and Docker (`-e PROXY=...`).
- **Fix V3 Compressed Proof Guard (`pearlhash.io` & Lower Upload Bandwidth)** — Scoped `SAFE_EXPANSION_GUARD` strictly to `cert_version == 4` so sparse V3 `zstd` proofs (~5.3 KB, ~480x compression) are no longer degraded to 3.38 MB uncompressed frames. Fixes disconnects on strict pools such as `pearlhash.io` and cuts V3 share upload latency.
- **`PearlHash.io` Built-in Presets & Self-Signed TLS Support** — Updated `pearlhash-tls`, `pearlhash-{hk,sg,eu,us,br}-tls` (`:9443`), `pearlhash-{hk,sg,eu,us,br}-proxy` (`:9001`, diff 32768), and `pearlhash-{hk,sg,eu,us,br}-proxy-tls` (`:9444`) aliases for seamless `pearlhash.io` connectivity.
- **Single-Socket Stratum Multiplexer (`1 Rig = 1 Upstream Socket`) & `12s` Blackhole Failover** — `pearl-daemon` now multiplexes all local GPU workers over a single upstream TCP/TLS/SOCKS5 Stratum connection per rig (eliminating multi-GPU per-IP worker connection caps on pools such as `pearlhash.io`), broadcasts new jobs to all GPUs in `<1 ms` without restarting CUDA workers on pool failover/reconnect, and detects silent `mining.submit` blackholes within `12s` (`--submit-timeout`) with exponential blackhole cooldown and zero-loss same-header share resubmission.
