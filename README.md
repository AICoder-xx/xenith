**English** | [简体中文](./docs/README.zh-CN.md) | [繁體中文](./docs/README.zh-TW.md) | [日本語](./docs/README.ja.md) | [한국어](./docs/README.ko.md)

# Xenith v2.3.4

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

High-efficiency multi-coin NVIDIA CUDA miner supporting **34 PoW GPU coins** (including **Pearl `PRL` / `pearlhash`**) and co-resident dual mining (`--co-coin`) on Linux `x86_64`, HiveOS, Docker, and Windows 10 / 11 (`POWCOINS Desktop 2.3.4`) — built for GeForce RTX 50 / 40 / 30 and B200 / H200 / H100 / A100 GPUs.
Developer fee: **0.5%** on Pearl (`PRL`) and **2.0%** on supported altcoins. **[Web Configurator & Live Benchmarks (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[Latest Releases](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. Downloads

| Platform | Package / Image | Size |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.3.4-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/xenith-2.3.4-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/install.sh) | 41.2 MiB |
| **HiveOS Custom Miner** | [`xenith-2.3.4.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/xenith-2.3.4.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4.tar.gz) | 49.5 MiB |
| **Docker & Cloud GPUs** | `ghcr.io/aicoder-xx/xenith:2.3.4` · [Cloud Templates](./docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.3.4 (`win64`)** installer and portable ZIP on [GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.3.4) & [powcoins.ai/xenith](https://powcoins.ai/xenith). | — |

<details>
<summary>SHA-256 Checksums (v2.3.4)</summary>

```text
63c79a795fe3cde2c21b1c4e551e68b9130a927fa8b3d9d984bbba4422e32287  xenith-2.3.4-linux-x86_64.tar.zst
03777f029a20e8d7779d9ebab10a941fb7c6537c6820303d3d7c1aa447969329  xenith-2.3.4.tar.gz
b15080ae66c35bc4093a15fa61a8aa57a3ec42a17f6e88af5c1af5ea89425bbd  install.sh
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
- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4.tar.gz`
- **Hash algorithm**: `pearlhash` · **Miner name**: `xenith`
- **Template**: `%WAL%.%WORKER_NAME%` · **Pool URL**: `hk.pool.peryn.ai:3333`
- **Extra args**: `--auto-tune` (or `--rig-power-cap <W>`)

**Docker & Cloud GPUs** ([Vast.ai](./docker/templates/vastai-template.json) · [RunPod](./docker/templates/runpod-template.json) · [Clore.ai](./docker/templates/clore-template.json)):

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.3.4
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

## 5. Changelog (v2.3.4)

- **RTX 30 & 40 Series Pearl Kernel Pipeline Bug Fix (`+10%..+14%` Net Hashrate) & Native Diskless Fleet Support (`v2.3.4`)**: Fixed an `sm_86`/`sm_89` CUDA kernel pipeline scheduling bug that previously under-fed Tensor Cores and caused abnormally low board power draw on RTX 30/40 GPUs (restoring `98.9%–99.6%` dense physical ceiling utilization: **RTX 4090** `345.8 TH/s` net @ `359 W` `810 MHz` / `369.9 TH/s` net turbo; **RTX 4060 Ti** `96.6 TH/s` stock / `101.3 TH/s` @ `132 W` / `104.3 TH/s` turbo; **RTX 3060 12GB** `50.3 TH/s` stock / `54.4 TH/s` @ `136 W` / `56.3 TH/s` turbo after `0.5%` fee) while cutting locked-clock dynamic power on RTX 50 GPUs. Added Linux `--tune-profile-url` per-MAC HTTP/HTTPS curve pull/push, `--tune-model-fallback`, `--export-oc-config`, read-only NFS compatibility, Windows diskless read-only game-disk template seeding with `{HOST}`/`{MAC}` worker expansion and model-name OC lookup, custom Stratum proxy `--pool-format` `wallet.worker` pass-through, and Windows `zstd` share verification + live `--compute-quota` slider throttling.
- **Parano1d (`NOID` / Poseidon2b) `+3.39%` Kernel Optimization & Epic Cash (`EPIC`) Stratum Upgrade**: Higher Poseidon2b GPU throughput across RTX 50/40/30 and Hopper/Blackwell GPUs, full upstream `EpicCash/epic` Stratum compatibility (`pre_pow` hashing, 63-bit multi-GPU nonce partitions, `Epicbox` `address@domain#worker` logins, idle `keepalive`), hardened host-device share integrity, and `4096`-character post-quantum wallet validation.
- **Interactive Zero-CDN Web Console (`--ui-console`) & Power Profiles (`--power-profile quiet|balanced|turbo`)**: Built-in `:4068/dashboard` telemetry & live hardware tuning console (`--live-apply`) plus one-shot `--re-tune` / `--profit-scan` digest caching (`--bypass-tune-cache` to override).
- **Net-Profit Clock & Voltage Scanner (`--profit-scan [fast|deep]`, `--apply-scan`)**: Crash-resumable grid search ranking operating points by net electricity-adjusted profit with periodic re-evaluation (`--reprice-interval`).
- **Precision Clock, Thermal Fan-Curve & Rail-Topology Tuning**: Native NVML locked-clock, V/F offset, power, and hysteresis thermal fan-curve control (`--core-lock`, `--core-offset`, `--mem-lock`, `--power-limit`, `--thermal-fan 60C@25-75`, `--fan-response`), rail-topology validation (`--core-mv`, `--undervolt-seek`, `--fabric-scale`, `--fabric-floor-mv`, `--fabric-cap-mhz`, `--sram-floor-mv`, gracefully reporting `driver_locked` on PMU-locked Linux drivers), and `--fault-trace` crash forensics.
- **Desktop Co-Existence & Regional TLS Failover**: Automatic desktop/3D workload yield (`--desktop-yield`, `--compute-quota`, `--vram-cap`, `--hold-mem-lock`), latency-ranked regional failover (`--region-rtt-rank`, `--primary-hold-sec`), and SPKI public-key pinning (`--cert-pin-first`, `--cert-pubkey-sha256`).
- **34 GPU PoW Coins, Co-Mining (`--co-coin`) & POWCOINS Desktop 2.3.4 (`win64`)**: Full 34-coin CUDA kernel suite (0.5% developer fee on Pearl `PRL`, 2.0% on supported altcoins) with seamless backward compatibility for existing `/etc/xenith/config.json`, `autotune.json`, and `v2.0.x` CLI scripts; see [docs/PARAMETERS.md](./docs/PARAMETERS.md).

## 6. Support & License

- **Runtime**: Self-contained Linux `x86_64` (`glibc >= 2.30`) — no Python, `zstd`, or CUDA Toolkit required.
- **Bug Reports**: Attach OS/kernel, GPU & driver version, pool URL, and the first ~40 lines of `/var/log/xenith/miner.log` (`/var/log/miner/custom/xenith.log` on HiveOS).
- **License**: Proprietary binary release — see [LICENSE](./LICENSE) and [THIRD_PARTY_NOTICES.md](./docs/THIRD_PARTY_NOTICES.md).
