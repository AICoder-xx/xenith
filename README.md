**English** | [简体中文](./docs/README.zh-CN.md) | [繁體中文](./docs/README.zh-TW.md) | [日本語](./docs/README.ja.md) | [한국어](./docs/README.ko.md)

# Xenith v2.0.0

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

High-efficiency multi-coin NVIDIA CUDA miner supporting **33 PoW GPU coins** (including **Pearl `PRL` / `pearlhash`**) and co-resident dual mining (`--dual-coin`) on Linux `x86_64`, HiveOS, Docker, and Windows 10 / 11 (`POWCOINS Desktop 2.0.0`) — built for GeForce RTX 50 / 40 / 30 and B200 / H200 / H100 / A100 GPUs.
Developer fee: **0.5%** on Pearl (`PRL`) and **2.0%** on supported altcoins. **[Web Configurator & Live Benchmarks (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[Latest Releases](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. Downloads

| Platform | Package / Image | Size |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.0.0-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.0/xenith-2.0.0-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.0.0/xenith-2.0.0-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.0/install.sh) | 37.5 MiB |
| **HiveOS Custom Miner** | [`xenith-2.0.0.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.0/xenith-2.0.0.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.0.0/xenith-2.0.0.tar.gz) | 45.0 MiB |
| **Docker & Cloud GPUs** | `ghcr.io/aicoder-xx/xenith:2.0.0` · [Cloud Templates](./docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.0.0 (`win64`)** installer and portable ZIP on [GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.0.0) & [powcoins.ai/xenith](https://powcoins.ai/xenith). | — |

<details>
<summary>SHA-256 Checksums (v2.0.0)</summary>

```text
1c2eda6a1952c0b2bb1183f120cb8542b5bb4bc74326f5f309e9a1d20585445b  xenith-2.0.0-linux-x86_64.tar.zst
eb33ce727569927e89dbe5a560de040489d9c8f7fd035b6f1f190810a5bed3e7  xenith-2.0.0.tar.gz
532b2c39b57596ddcd546bdf9bbb122a0675bbf931ecf1787246cfc063002c98  install.sh
```

Verify with `sha256sum -c SHA256SUMS.txt` ([`SHA256SUMS.txt`](./SHA256SUMS.txt)).

</details>

## 2. Quick Start

**Linux (`systemd` install & 1-line upgrade):**

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s --   --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443'   --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' --auto-tune

# Upgrade existing rig (keeps /etc/xenith/config.json):
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

**HiveOS Custom Miner** ([`hiveos/pearl.json`](./hiveos/pearl.json)):
- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.0.0/xenith-2.0.0.tar.gz`
- **Hash algorithm**: `pearlhash` · **Miner name**: `xenith`
- **Template**: `%WAL%.%WORKER_NAME%` · **Pool URL**: `hk.pool.peryn.ai:3333`
- **Extra args**: `--auto-tune` (or `--rig-power-cap <W>`)

**Docker & Cloud GPUs** ([Vast.ai](./docker/templates/vastai-template.json) · [RunPod](./docker/templates/runpod-template.json) · [Clore.ai](./docker/templates/clore-template.json)):

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.0.0
```

## 3. Common Options

| Flag | Description |
| :--- | :--- |
| `--url` | Pool endpoint (repeat in priority order for failover; `tls://` enables TLS). |
| `--user` / `--worker` | Pearl payout address and worker name (`--pass` defaults to `x`). |
| `--auto-tune` / `--re-tune` | Per-GPU online tuning (cached in `/etc/xenith/autotune.json`); `--re-tune` recalibrates. |
| `--rig-power-cap <W>` | Whole-rig power budget in watts (allocates watts across mixed GPUs). |
| `--mclock` / `--cclock` / `--coff` / `--pl` | Lock memory/core clocks (MHz), core offset (MHz), and power limit (W). Requires `sudo`. |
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

## 5. Changelog (v2.0.0)

- **33 GPU PoW Coins**: Add native CUDA kernels, C99 host share verification, and 17-partner-pool presets across 33 GPU PoW coins (`--coin <id>`), with 0.5% developer fee on Pearl (`PRL`) and 2.0% on supported altcoins.
- **Co-Resident SM Spatial Dual Mining (`--dual-coin`)**: Co-schedule memory-bound primary workloads (`ergo`, `conflux`, `mercatura`, `ravencoin`, `xelis`) with ALU-bound secondary workloads (`quantus`, `proxima`, `parano1d`, `csd_coin`, `midstate`) on the same GPU.
- **POWCOINS Desktop 2.0.0 (`win64`)**: Launch native Windows 10 / 11 desktop workstation (`setup.exe` and portable `clean.zip`) with automatic GPU detection, net-profit switcher, and multi-DPI UI.
- **Unified Pool Accounts & TLS Failover**: Support K1Pool (`Kr...` — [Sign up](https://k1pool.com/invite/7e95852fa3)) and Kryptex (`krx...` / email — [Sign up](https://pool.kryptex.com/?ref=f2dbe7c4)) unified accounts, Conflux `octopus_v1`, Tari `xmrig`, Beam JSON-RPC, and Flux Zcash Stratum.
- Preserve existing `/etc/xenith/config.json` and `/etc/xenith/autotune.json` profiles seamlessly when upgrading from `v1.1.x`.

## 6. Support & License

- **Runtime**: Self-contained Linux `x86_64` (`glibc >= 2.31`) — no Python, `zstd`, or CUDA Toolkit required.
- **Bug Reports**: Attach OS/kernel, GPU & driver version, pool URL, and the first ~40 lines of `/var/log/xenith/miner.log` (`/var/log/miner/custom/xenith.log` on HiveOS).
- **License**: Proprietary binary release — see [LICENSE](./LICENSE) and [THIRD_PARTY_NOTICES.md](./docs/THIRD_PARTY_NOTICES.md).
