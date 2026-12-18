Multi-coin NVIDIA CUDA GPU miner (**33 PoW GPU coins** + **Pearl `PRL` / `pearlhash`**) for **Linux**, **HiveOS**, **Docker**, and **Windows 10 / 11 (`POWCOINS Desktop 2.0.0`)**.

### Major Highlights (`v2.0.0`)

* **33 GPU PoW Coins & Unified Multi-Chain Engine**: Add native CUDA kernels, C99 host share verification, and multi-pool failover across **33 GPU PoW coins** (`pearl`, `quantus`, `proxima`, `neb`, `parano1d`, `zano`, `quai`, `ravencoin`, `conflux`, `ergo`, `firo`, `karlsen`, `ironfish`, `vertcoin`, `abelian`, `clore`, `neurai`, `meowcoin`, `evrmore`, `telestai`, `epic_cash`, `rethereum`, `mercatura`, `xelis`, `tari_c29`, `qubitcoin`, `flux`, `beam`, `nexa`, `bittensor_btx`, `cryptix`, `csd_coin`, `midstate`). Developer fee remains **0.5%** on Pearl (`PRL`) and **2.0%** on supported altcoins.
* **Co-Resident SM Spatial Dual Mining (`--dual-coin`)**: Co-schedule memory-bound primary workloads (`ergo`, `conflux`, `mercatura`) alongside ALU-bound secondary workloads (`quantus`, `proxima`, `parano1d`) on the same GPU with automatic GDDR thermal throttling.
* **Native Windows Workstation (`POWCOINS Desktop 2.0.0`)**: Native `x64` Windows desktop client (`POWCOINS-Desktop-2.0.0-win64-setup.exe` and `POWCOINS-Desktop-2.0.0-win64-clean.zip`) with hardware auto-detection, live net-profit switcher, and multi-DPI workstation UI.
* **Live Pool Dialect & Account Upgrades**: Add native support for K1Pool (`Kr...`) and Kryptex (`krx...` / email) unified accounts, Conflux Octopus Stratum (`octopus_v1`), Tari `xmrig`, Beam JSON-RPC, Flux Zcash Stratum, and multi-region WebPKI TLS failover.

---

### Downloads

| Platform | Package / Image | Size | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-2.0.0-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.0/xenith-2.0.0-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.0.0/xenith-2.0.0-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.0/xenith-2.0.0-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.0/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 37.5 MiB<br>1002.3 KiB | `1c2eda6a1952c0b2bb1183f120cb8542b5bb4bc74326f5f309e9a1d20585445b`<br>`532b2c39b57596ddcd546bdf9bbb122a0675bbf931ecf1787246cfc063002c98` |
| **HiveOS**<br>Custom Miner | [`xenith-2.0.0.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.0/xenith-2.0.0.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.0.0/xenith-2.0.0.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.0/xenith-2.0.0.tar.gz.sha256) | 45.0 MiB | `eb33ce727569927e89dbe5a560de040489d9c8f7fd035b6f1f190810a5bed3e7` |
| **Windows 10 / 11 (`x64`)**<br>POWCOINS Desktop 2.0.0 | [`POWCOINS-Desktop-2.0.0-win64-setup.exe`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.0/POWCOINS-Desktop-2.0.0-win64-setup.exe) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.0/POWCOINS-Desktop-2.0.0-win64-setup.exe.sha256)<br>Portable ZIP: [`POWCOINS-Desktop-2.0.0-win64-clean.zip`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.0/POWCOINS-Desktop-2.0.0-win64-clean.zip) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.0/POWCOINS-Desktop-2.0.0-win64-clean.zip.sha256) | 251.4 MiB<br>269.5 MiB | `e3e5b6791bf695fa63c54f059e3b1d5994bc96158192abfa4cf59a24410c37f1`<br>`1c4d2728ff8b29ee150c3d6b9f1faf24e341ffee0385267ca6b1b7355ccce31b` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:2.0.0` · [Cloud Templates](https://github.com/AICoder-xx/xenith/tree/v2.0.0/docker/templates) | — | — |

[Web Configurator & Benchmarks](https://powcoins.ai/xenith) · Partner Pools: [K1Pool](https://k1pool.com/invite/7e95852fa3) · [Kryptex Pool](https://pool.kryptex.com/?ref=f2dbe7c4) · Docs: [English](https://github.com/AICoder-xx/xenith/blob/v2.0.0/README.md) · [简体中文](https://github.com/AICoder-xx/xenith/blob/v2.0.0/docs/README.zh-CN.md) · [繁體中文](https://github.com/AICoder-xx/xenith/blob/v2.0.0/docs/README.zh-TW.md) · [日本語](https://github.com/AICoder-xx/xenith/blob/v2.0.0/docs/README.ja.md) · [한국어](https://github.com/AICoder-xx/xenith/blob/v2.0.0/docs/README.ko.md)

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

- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.0.0/xenith-2.0.0.tar.gz`
- **Hash algorithm**: `pearlhash` · **Template**: `%WAL%.%WORKER_NAME%` · **Extra args**: `--auto-tune` (or `--rig-power-cap 1550`)

**Docker & Cloud GPUs:**

```bash
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  -e AUTO_TUNE='1' \
  ghcr.io/aicoder-xx/xenith:2.0.0
```
