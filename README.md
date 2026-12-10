**English** | [简体中文](./docs/README.zh-CN.md) | [繁體中文](./docs/README.zh-TW.md) | [日本語](./docs/README.ja.md) | [한국어](./docs/README.ko.md)

# Xenith v1.1.4

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

High-efficiency NVIDIA CUDA miner for **Pearl (`PRL` / `pearlhash`)** on Linux `x86_64`, HiveOS, and Docker — supporting GeForce RTX 50 / 40 / 30 and B200 / H200 / H100 / A100 GPUs.
Launch developer fee: **0.5%** (standard cap 1.0%). **[Web Configurator & Live Benchmarks (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[Latest Releases](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. Downloads

| Platform | Package / Image | Size |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-1.1.4-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/xenith-1.1.4-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/install.sh) | 24.6 MiB |
| **HiveOS Custom Miner** | [`xenith-1.1.4.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/xenith-1.1.4.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4.tar.gz) | 31.4 MiB |
| **Docker & Cloud GPUs** | `ghcr.io/aicoder-xx/xenith:1.1.4` · [Cloud Templates](./docker/templates/) | — |
| **Windows 10 / 11** | Run the Linux or Docker build inside **WSL2 (Ubuntu)** with standard Windows NVIDIA drivers. | — |

<details>
<summary>SHA-256 Checksums (v1.1.4)</summary>

```text
7dfbe3417e3c30bc823dccee5a58fe9b8b62834b05720550ef4b913bf83ffa1b  xenith-1.1.4-linux-x86_64.tar.zst
d0492fe3a1b635d035e3d687bfb02d75b674743177a492c6e94d02206965ebc9  xenith-1.1.4.tar.gz
49a97337decfb1ade7d3df83dbef6b0822c465ebd4e054644d553802c5f113e4  install.sh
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
- **Installation URL**: `https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4.tar.gz`
- **Hash algorithm**: `pearlhash` · **Miner name**: `xenith`
- **Template**: `%WAL%.%WORKER_NAME%` · **Pool URL**: `hk.pool.peryn.ai:3333`
- **Extra args**: `--auto-tune` (or `--rig-power-cap <W>`)

**Docker & Cloud GPUs** ([Vast.ai](./docker/templates/vastai-template.json) · [RunPod](./docker/templates/runpod-template.json) · [Clore.ai](./docker/templates/clore-template.json)):

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:1.1.4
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

## 5. Changelog (v1.1.4)

- (`pearlhash`) Improve `--auto-tune` and `--rig-power-cap <W>`: better power allocation on mixed-GPU rigs, plus automatic post-warmup fine-tuning for slightly higher hashrate within the same power limit.
- Keep saved `--auto-tune` profiles when upgrading from `v1.1.3` (no re-tuning needed).
- Reduce Linux/HiveOS package size to ~25–31 MB for faster updates and lower RAM usage on 4 GB multi-GPU rigs.
- Fix occasional GPU crash (`Xid 62`) when locking memory clock or changing OC settings on RTX 50 / 40 cards.
- Fix slow miner stop/restart on multi-GPU rigs and keep GPU index order fixed by PCI bus ID.

## 6. Support & License

- **Runtime**: Self-contained Linux `x86_64` (`glibc >= 2.31`) — no Python, `zstd`, or CUDA Toolkit required.
- **Bug Reports**: Attach OS/kernel, GPU & driver version, pool URL, and the first ~40 lines of `/var/log/xenith/miner.log` (`/var/log/miner/custom/xenith.log` on HiveOS).
- **License**: Proprietary binary release — see [LICENSE](./LICENSE) and [THIRD_PARTY_NOTICES.md](./docs/THIRD_PARTY_NOTICES.md).
