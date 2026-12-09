High-efficiency NVIDIA CUDA miner for **Pearl (`PRL` / `pearlhash`)** on **Linux**, **HiveOS**, and **Docker**.

New in `v1.1.3`: Smooth 30s local hashrate telemetry & background async Stratum TLS pre-warming (eliminating transient rolling-window dips), multi-pool verified-TLS routing & failover, 1-rig Stratum mux, 12s zero-loss failover, SOCKS5 proxy, PearlHash V3 `zstd` & RTX 40 boost.

[Web Configurator & Benchmarks](https://powcoins.ai/xenith) · Guides: [English](https://github.com/AICoder-xx/xenith/blob/v1.1.3/README.md) · [繁體中文](https://github.com/AICoder-xx/xenith/blob/v1.1.3/README.zh-TW.md) · [日本語](https://github.com/AICoder-xx/xenith/blob/v1.1.3/README.ja.md) · [한국어](https://github.com/AICoder-xx/xenith/blob/v1.1.3/README.ko.md)

## Choose Your Platform (Downloads)

| Platform | Download / Image | Size | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-1.1.3-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v1.1.3/xenith-1.1.3-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 176.0 MiB<br>1000.9 KiB | `8c2c72047016906a8605ce3c801c7b97882a06f10d3d31e036b6e399e8b0427b`<br>`aa8b1a2e462d2adc5640df434945e50662eb875e725ed1bfaefa1ea29ecb6888` |
| **HiveOS**<br>Custom Miner | [`xenith-1.1.3.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v1.1.3/xenith-1.1.3.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3.tar.gz.sha256)<br>*(Named `xenith-1.1.3.tar.gz` as required by HiveOS `custom-get`)* | 198.0 MiB | `43efad0cadcd78197868e76aeb6d8cbfe753bfa687a301b14262e249d16f8bf7` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:1.1.3` · [Cloud Templates](https://github.com/AICoder-xx/xenith/tree/v1.1.3/docker/templates) | — | — |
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

- **Installation URL**: `https://dl.powcoins.ai/xenith/v1.1.3/xenith-1.1.3.tar.gz` (or `https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3.tar.gz`)
- **Hash algorithm**: `pearlhash` · **Template**: `%WAL%.%WORKER_NAME%` · **Extra args**: `--auto-tune` (or `--mclock 810`; optional `--proxy socks5://proxy-host:1080`)

### 3. Docker & Cloud GPUs (Vast.ai / RunPod / Clore)

```bash
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  -e AUTO_TUNE='1' \
  ghcr.io/aicoder-xx/xenith:1.1.3
```

---

## What's New in v1.1.3

- **Smooth 30s Local Hashrate Telemetry & Async Stratum TLS Pre-Warming** — Unified per-GPU sliding-window work accounting across high-frequency Stratum job transitions and moved upstream verified-TLS session handshakes onto a non-blocking background thread, eliminating transient 30-second rolling-window dips in the local `:4068` API, HiveOS, TUI, and fleet dashboards.
- **Multi-Pool Verified-TLS Routing & Failover** — Expanded pinned Mozilla WebPKI root certificates (`Sectigo`, `USERTrust`, `DigiCert Global Root G2`, `ISRG Root X1/X2`) and added same-pool verified-TLS priority with multi-endpoint TLS failover across major Pearl (`PRL`) pools (`Peryn`, `Kryptex`, `2Miners`, `HeroMiners`, `SkyPool`, `Suprnova`).
- **RTX 40 / `4070m` (`sm_89`) Hashrate & Mobile Ada `P5` Fix** — Restored `sm_89` default routing to the broadcast-reordered `compact-b8a3` kernel with SM-proportional wave sizing (`<= 400 ms/scan` on `24–46 SM` cards such as `RTX 4070m` / `RTX 4060`), delivering `+6.8%` `TH/s/GHz` under `5s` job rotation vs `v1.1.1`'s `38,016`-row `compact-k6x32` at lower power, and updated HiveOS `pearl.json` + `--auto-tune` memory probing so mobile/workstation Ada GPUs avoid `-10%` to `-15%` `P5` core-clock drops under `--mclock 810`.
- **SOCKS5 Proxy Tunnel (`-x` / `--proxy` / `--socks5`)** — Full RFC 1928 + RFC 1929 (username/password auth) client routing all upstream Stratum, failover, and health-probe connections via remote DNS (`ATYP=0x03`, fail-closed with zero direct fallback). Credentials are forwarded privately via `XENITH_SOCKS5_PROXY` (never exposed in worker `ps aux` / `/proc/<pid>/cmdline`), redacted in logs and TUI header (`Proxy: socks5h://***@host:port`), and supported in `config.json`, `install.sh`, HiveOS, and Docker (`-e PROXY=...`).
- **Fix V3 Compressed Proof Guard (`pearlhash.io` & Lower Upload Bandwidth)** — Scoped `SAFE_EXPANSION_GUARD` strictly to `cert_version == 4` so sparse V3 `zstd` proofs (~5.3 KB, ~480x compression) are no longer degraded to 3.38 MB uncompressed frames. Fixes disconnects on strict pools such as `pearlhash.io` and cuts V3 share upload latency.
- **`PearlHash.io` Built-in Presets & Self-Signed TLS Support** — Updated `pearlhash-tls`, `pearlhash-{hk,sg,eu,us,br}-tls` (`:9443`), `pearlhash-{hk,sg,eu,us,br}-proxy` (`:9001`, diff 32768), and `pearlhash-{hk,sg,eu,us,br}-proxy-tls` (`:9444`) aliases for seamless `pearlhash.io` connectivity.
- **Single-Socket Stratum Multiplexer (`1 Rig = 1 Upstream Socket`) & `12s` Blackhole Failover** — `pearl-daemon` now multiplexes all local GPU workers over a single upstream TCP/TLS/SOCKS5 Stratum connection per rig (eliminating multi-GPU per-IP worker connection caps on pools such as `pearlhash.io`), broadcasts new jobs to all GPUs in `<1 ms` without restarting CUDA workers on pool failover/reconnect, and detects silent `mining.submit` blackholes within `12s` (`--submit-timeout`) with exponential blackhole cooldown and zero-loss same-header share resubmission.
