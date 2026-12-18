Multi-coin NVIDIA CUDA GPU miner (**33 PoW GPU coins** + **Pearl `PRL` / `pearlhash`**) for **Linux**, **HiveOS**, **Docker**, and **Windows 10 / 11 (`POWCOINS Desktop 2.0.1`)**.

### Major Highlights (`v2.0.1`)

* **PearlHash Multi-Region Direct TLS (`tls://`)**: Add built-in SPKI public-key verification (with standard WebPKI CA priority) across all 6 regional PearlHash TLS endpoints (`pearl-hk-1`, `pearl-hk-2`, `pearl-sg-1`, `pearl-eu-1`, `pearl-us-1`, `pearl-br-1` on `:9443` and `:9444`) across Linux, HiveOS, Docker, and Windows Desktop — enabling verified `tls://` connections out-of-the-box without `--tls-insecure` alongside automatic primary-pool failback.
* **33 GPU PoW Coins & Unified Multi-Chain Engine**: Native CUDA kernels, C99 host share verification, and multi-pool failover across **33 GPU PoW coins** (`pearl`, `quantus`, `proxima`, `neb`, `parano1d`, `zano`, `quai`, `ravencoin`, `conflux`, `ergo`, `firo`, `karlsen`, `ironfish`, `vertcoin`, `abelian`, `clore`, `neurai`, `meowcoin`, `evrmore`, `telestai`, `epic_cash`, `rethereum`, `mercatura`, `xelis`, `tari_c29`, `qubitcoin`, `flux`, `beam`, `nexa`, `bittensor_btx`, `cryptix`, `csd_coin`, `midstate`). Developer fee remains **0.5%** on Pearl (`PRL`) and **2.0%** on supported altcoins.
* **Co-Resident SM Spatial Dual Mining (`--dual-coin`)**: Co-schedule memory-bound primary workloads (`ergo`, `conflux`, `mercatura`) alongside ALU-bound secondary workloads (`quantus`, `proxima`, `parano1d`) on the same GPU with automatic GDDR thermal throttling.
* **Native Windows Workstation (`POWCOINS Desktop 2.0.1`)**: Native `x64` Windows desktop client (`POWCOINS-Desktop-2.0.1-win64-setup.exe` and `POWCOINS-Desktop-2.0.1-win64-clean.zip`) with hardware auto-detection, verified PearlHash regional TLS presets, live net-profit switcher, and multi-DPI workstation UI.

---

### Downloads

| Platform | Package / Image | Size | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-2.0.1-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/xenith-2.0.1-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.0.1/xenith-2.0.1-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/xenith-2.0.1-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 37.6 MiB<br>1002.3 KiB | `d2addac9b5d0c94d1eba7bcc17862021089c38d45b086037575d7d6760ce8eb9`<br>`00b06a3bd040dde32a5f3ec534788462dca6f202c8ac89de31b5741c606d7d06` |
| **HiveOS**<br>Custom Miner | [`xenith-2.0.1.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/xenith-2.0.1.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.0.1/xenith-2.0.1.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/xenith-2.0.1.tar.gz.sha256) | 45.1 MiB | `f2ba6ca4dc8c44698c36fe1e2d1b686577170b34e03ec0da10171821d605c9ef` |
| **Windows 10 / 11 (`x64`)**<br>POWCOINS Desktop 2.0.1 | [`POWCOINS-Desktop-2.0.1-win64-setup.exe`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/POWCOINS-Desktop-2.0.1-win64-setup.exe) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/POWCOINS-Desktop-2.0.1-win64-setup.exe.sha256)<br>Portable ZIP: [`POWCOINS-Desktop-2.0.1-win64-clean.zip`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/POWCOINS-Desktop-2.0.1-win64-clean.zip) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/POWCOINS-Desktop-2.0.1-win64-clean.zip.sha256) | 251.4 MiB<br>269.6 MiB | `337a26eebe9c453182055fba6db0bc1556c3b0388eda6a2cf7709b5dc8a21211`<br>`ccf62523be1ad49f500601a09dee401e2bcea19c3e32ca5ee2c1b21fe6507ab4` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:2.0.1` · [Cloud Templates](https://github.com/AICoder-xx/xenith/tree/v2.0.1/docker/templates) | — | — |

[Web Configurator & Benchmarks](https://powcoins.ai/xenith) · Partner Pools: [K1Pool](https://k1pool.com/invite/7e95852fa3) · [Kryptex Pool](https://pool.kryptex.com/?ref=f2dbe7c4) · Docs: [English](https://github.com/AICoder-xx/xenith/blob/v2.0.1/README.md) · [简体中文](https://github.com/AICoder-xx/xenith/blob/v2.0.1/docs/README.zh-CN.md) · [繁體中文](https://github.com/AICoder-xx/xenith/blob/v2.0.1/docs/README.zh-TW.md) · [日本語](https://github.com/AICoder-xx/xenith/blob/v2.0.1/docs/README.ja.md) · [한국어](https://github.com/AICoder-xx/xenith/blob/v2.0.1/docs/README.ko.md)

---

### Quick Start

**Linux (upgrade existing rig, keeps `/etc/xenith/config.json`):**

```bash
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

**Linux (fresh `systemd` install for Pearl `PRL`):**

```bash
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --algo pearlhash \
  --url 'tls://hk.pool.peryn.ai:3443' \
  --url 'singapore.pool.peryn.ai:3333' \
  --user '<YOUR_PRL_WALLET>' \
  --worker 'rig01' \
  --auto-tune
```

**HiveOS Custom Miner:**

- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.0.1/xenith-2.0.1.tar.gz`
- **Hash algorithm**: `pearlhash` · **Template**: `%WAL%.%WORKER_NAME%` · **Extra args**: `--auto-tune` (or `--rig-power-cap 1550`)

**Docker & Cloud GPUs:**

```bash
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  -e AUTO_TUNE='1' \
  ghcr.io/aicoder-xx/xenith:2.0.1
```
