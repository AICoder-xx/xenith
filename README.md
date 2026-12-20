**English** | [简体中文](./docs/README.zh-CN.md) | [繁體中文](./docs/README.zh-TW.md) | [日本語](./docs/README.ja.md) | [한국어](./docs/README.ko.md)

# Xenith v2.3.0

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

High-efficiency multi-coin NVIDIA CUDA miner supporting **33 PoW GPU coins** (including **Pearl `PRL` / `pearlhash`**) and co-resident dual mining (`--co-coin`) on Linux `x86_64`, HiveOS, Docker, and Windows 10 / 11 (`POWCOINS Desktop 2.3.0`) — built for GeForce RTX 50 / 40 / 30 and B200 / H200 / H100 / A100 GPUs.
Developer fee: **0.5%** on Pearl (`PRL`) and **2.0%** on supported altcoins. **[Web Configurator & Live Benchmarks (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[Latest Releases](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. Downloads

| Platform | Package / Image | Size |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.3.0-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.0/xenith-2.3.0-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.0/xenith-2.3.0-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.0/install.sh) | 40.7 MiB |
| **HiveOS Custom Miner** | [`xenith-2.3.0.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.0/xenith-2.3.0.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.0/xenith-2.3.0.tar.gz) | 48.9 MiB |
| **Docker & Cloud GPUs** | `ghcr.io/aicoder-xx/xenith:2.3.0` · [Cloud Templates](./docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.3.0 (`win64`)** installer and portable ZIP on [GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.3.0) & [powcoins.ai/xenith](https://powcoins.ai/xenith). | — |

<details>
<summary>SHA-256 Checksums (v2.3.0)</summary>

```text
87157ffb127fa72bd422e37729561a40350446d26e0d955104f753602a7ad2c7  xenith-2.3.0-linux-x86_64.tar.zst
889c177df31c801ecd663ee075c09584daffa359a90cde7256b414f704c6df2b  xenith-2.3.0.tar.gz
fead22743fc616f7b0175d2750c45e8adc35c4e67094d171cb819ac3ded98a1b  install.sh
```

Verify with `sha256sum -c SHA256SUMS.txt` ([`SHA256SUMS.txt`](./SHA256SUMS.txt)).

</details>

## 2. Quick Start

**Linux (`systemd` install & 1-line upgrade):**

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s --   --algo pearlhash --pool 'tls://hk.pool.peryn.ai:3443'   --pool 'singapore.pool.peryn.ai:3333' --wallet '<YOUR_PRL_WALLET>' --worker 'rig01' --auto-tune

# Upgrade existing rig (keeps /etc/xenith/config.json):
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

**HiveOS Custom Miner** ([`hiveos/pearl.json`](./hiveos/pearl.json)):
- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.3.0/xenith-2.3.0.tar.gz`
- **Hash algorithm**: `pearlhash` · **Miner name**: `xenith`
- **Template**: `%WAL%.%WORKER_NAME%` · **Pool URL**: `hk.pool.peryn.ai:3333`
- **Extra args**: `--auto-tune` (or `--rig-power-cap <W>`)

**Docker & Cloud GPUs** ([Vast.ai](./docker/templates/vastai-template.json) · [RunPod](./docker/templates/runpod-template.json) · [Clore.ai](./docker/templates/clore-template.json)):

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.3.0
```

## 3. Common Options

| Flag | Description |
| :--- | :--- |
| `--pool` | Pool endpoint (repeat in priority order for failover; `tls://` enables TLS). |
| `--wallet` / `--worker` | Pearl payout address and worker name (`--pass` defaults to `x`). |
| `--auto-tune` / `--re-tune` | Per-GPU online tuning (cached in `/etc/xenith/autotune.json`); `--re-tune` recalibrates. |
| `--rig-power-cap <W>` | Whole-rig power budget in watts (allocates watts across mixed GPUs). |
| `--mem-lock` / `--core-lock` / `--core-offset` / `--power-limit` | Lock memory/core clocks (MHz), core offset (MHz), and power limit (W). Requires `sudo`. |
| `--temp-target` / `--mem-temp-target` | Core (`°C`, default `83`) and VRAM (`°C`, default `95`) thermal ceilings. |
| `-x` / `--proxy` | Fail-closed SOCKS5 proxy for Stratum and probes (`socks5://host:1080`, RFC 1929 auth). |

## 4. Benchmarks (Peryn Pool Net Hashrate)

Measured from share work credited by Peryn Pool after each miner's developer fee (`1 TH/s` = `10^12` MAC/s):

| GPU | Miner | Dev Fee | Net Hashrate (TH/s) | Board Efficiency (TH/W) |
| :--- | :--- | :---: | :---: | :---: |
| RTX 5090 | `Xenith` | 0.5% | **443.8** | **0.894** |
| RTX 5090 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.3` / `B*Miner 100.90` | 1–2% | 382.2 / 427.6 / 329.9 | 0.764 / 0.855 / 0.660 |
| RTX 4090 | `Xenith` | 0.5% | **365.5** | **0.880** |
| RTX 4090 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.3` / `B*Miner 100.90` | 1–2% | 365.5 / 352.5 / 339.4 | 0.813 / 0.785 / 0.755 |
| RTX 5080 | `Xenith` | 0.5% | **227.8** | **0.884** |
| RTX 5080 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.1` / `B*Miner 100.90` | 1–2% | 205.7 / 201.9 / 198.9 | 0.800 / 0.785 / 0.771 |

![Net User Hashrate by GPU](./docs/assets/benchmark-hashrate.png)

![Net Board Efficiency by GPU](./docs/assets/benchmark-efficiency.png)

Full 38-GPU reference benchmarks and live pool presets: **[powcoins.ai/xenith](https://powcoins.ai/xenith)**.

## 5. Changelog (v2.3.0)

- **Parano1d (`NOID` / Poseidon2b) `+3.39%` Kernel Optimization & Epic Cash (`EPIC`) Stratum Upgrade**: Higher Poseidon2b GPU throughput across RTX 50/40/30 and Hopper/Blackwell GPUs, full upstream `EpicCash/epic` Stratum compatibility (`pre_pow` hashing, 63-bit multi-GPU nonce partitions, `Epicbox` `address@domain#worker` logins, idle `keepalive`), hardened host-device share integrity, and `4096`-character post-quantum wallet validation.
- **Interactive Zero-CDN Web Console (`--ui-console`) & Power Profiles (`--power-profile quiet|balanced|turbo`)**: Built-in `:4068/dashboard` telemetry & live hardware tuning console (`--live-apply`) plus one-shot `--re-tune` / `--profit-scan` digest caching (`--bypass-tune-cache` to override).
- **Net-Profit Clock & Voltage Scanner (`--profit-scan [fast|deep]`, `--apply-scan`)**: Crash-resumable grid search ranking operating points by net electricity-adjusted profit with periodic re-evaluation (`--reprice-interval`).
- **Precision Clock, Thermal Fan-Curve & Rail-Topology Tuning**: Native NVML locked-clock, V/F offset, power, and hysteresis thermal fan-curve control (`--core-lock`, `--core-offset`, `--mem-lock`, `--power-limit`, `--thermal-fan 60C@25-75`, `--fan-response`), rail-topology validation (`--core-mv`, `--undervolt-seek`, `--fabric-scale`, `--fabric-floor-mv`, `--fabric-cap-mhz`, `--sram-floor-mv`, gracefully reporting `driver_locked` on PMU-locked Linux drivers), and `--fault-trace` crash forensics.
- **Desktop Co-Existence & Regional TLS Failover**: Automatic desktop/3D workload yield (`--desktop-yield`, `--compute-quota`, `--vram-cap`, `--hold-mem-lock`), latency-ranked regional failover (`--region-rtt-rank`, `--primary-hold-sec`), and SPKI public-key pinning (`--cert-pin-first`, `--cert-pubkey-sha256`).
- **33 GPU PoW Coins, Co-Mining (`--co-coin`) & POWCOINS Desktop 2.3.0 (`win64`)**: Full 33-coin CUDA kernel suite (0.5% developer fee on Pearl `PRL`, 2.0% on supported altcoins) with seamless backward compatibility for existing `/etc/xenith/config.json`, `autotune.json`, and `v2.0.x` CLI scripts; see [docs/PARAMETERS.md](./docs/PARAMETERS.md).

## 6. Support & License

- **Runtime**: Self-contained Linux `x86_64` (`glibc >= 2.31`) — no Python, `zstd`, or CUDA Toolkit required.
- **Bug Reports**: Attach OS/kernel, GPU & driver version, pool URL, and the first ~40 lines of `/var/log/xenith/miner.log` (`/var/log/miner/custom/xenith.log` on HiveOS).
- **License**: Proprietary binary release — see [LICENSE](./LICENSE) and [THIRD_PARTY_NOTICES.md](./docs/THIRD_PARTY_NOTICES.md).
