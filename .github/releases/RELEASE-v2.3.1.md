Multi-coin NVIDIA CUDA GPU miner (**33 PoW GPU coins** + **Pearl `PRL` / `pearlhash`**) for **Linux**, **HiveOS**, **Docker**, and **Windows 10 / 11 (`POWCOINS Desktop 2.3.1`)**.

### Major Highlights (`v2.3.1`)

* **Deterministic Multi-GPU PCIe Bus Ordering & Hardware UUID Binding (`POWCOINS Desktop 2.3.1`)**: Multi-GPU rigs now sort strictly by numeric PCIe Bus ID (`domain:bus:device.function`) across the native desktop shell, clock broker, and CUDA worker runtime (`CUDA_DEVICE_ORDER=PCI_BUS_ID` + `GPU-...` UUID binding), displaying accurate per-card live hashrate/power and automatically skipping display-only adapters.
* **First-Class Custom Pool & Solo Node Support + 1-Click Stratum Handshake Test**: Enter bare `host:port`, `stratum+tcp://`, `stratum+ssl://`, `tls://`, or private LAN Solo Node IPs (`192.168.x.x` / `10.x.x.x`) across Simple, Directory, and Pro modes with per-coin saved custom pools, backup endpoints, passwords, short pool usernames, and instant TCP / TLS Stratum `mining.subscribe` handshake & RTT verification.
* **Native Traditional Chinese (`繁體中文`), Simplified Chinese & English UI**: Automatic first-run Windows locale detection for Hong Kong, Taiwan, and Macau (`zh-HK` / `zh-TW` / `zh-MO`) paired with a 3-way `简体 / 繁體 / EN` switcher and authentic regional mining terminology.
* **Full Multi-Generation GPU Stepping & EthProxy / EthereumStratum Compatibility**: Automatic CUDA architecture stepping clamp across GeForce RTX 30 / 40 / 50, Hopper, and Blackwell families, automatic Keccak-256 seed-to-epoch resolution on 3-field EthProxy and `EthereumStratum/1.0.0` pools, and clear actionable runtime diagnostics on older architectures.
* **33 GPU PoW Coins, Co-Mining (`--co-coin`) & Zero-CDN Web Console (`--ui-console`)**: Full 33-coin CUDA kernel suite (**0.5%** developer fee on Pearl `PRL` and **2.0%** on supported altcoins), co-resident spatial co-mining (`--co-coin`), `:4068/dashboard` live clock/power/thermal-fan tuning (`--live-apply`, `--profit-scan`, `--desktop-yield`), and native `x64` Windows desktop workstation (`POWCOINS-Desktop-2.3.1-win64-setup.exe` and `POWCOINS-Desktop-2.3.1-win64-clean.zip`). Seamless backward compatibility with existing `/etc/xenith/config.json` and Windows `%LOCALAPPDATA%\POWCOINS\config.json`.

---

### Downloads

| Platform | Package / Image | Size | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-2.3.1-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.1/xenith-2.3.1-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.1/xenith-2.3.1-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.1/xenith-2.3.1-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.1/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 43.9 MiB<br>1007.5 KiB | `e3a9b3ae9a6e0313117d255fb9d76c3549187c073c2cf9cc477ec04673ab816e`<br>`132aa802497ce4dc5e7dd2261f8afaa988b2f8bde3b05e54169ca111375b60bb` |
| **HiveOS**<br>Custom Miner | [`xenith-2.3.1.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.1/xenith-2.3.1.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.1/xenith-2.3.1.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.1/xenith-2.3.1.tar.gz.sha256) | 49.1 MiB | `60dbeacbaf853cc880c633911e887065b151b27f4f891142c910832badfdb6ab` |
| **Windows 10 / 11 (`x64`)**<br>POWCOINS Desktop 2.3.1 | [`POWCOINS-Desktop-2.3.1-win64-setup.exe`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.1/POWCOINS-Desktop-2.3.1-win64-setup.exe) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.1/POWCOINS-Desktop-2.3.1-win64-setup.exe.sha256)<br>Portable ZIP: [`POWCOINS-Desktop-2.3.1-win64-clean.zip`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.1/POWCOINS-Desktop-2.3.1-win64-clean.zip) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.1/POWCOINS-Desktop-2.3.1-win64-clean.zip.sha256) | 195.9 MiB<br>202.1 MiB | `3a15fdeb1e1587456862885aa491428a033eb50d8b282550f19d2db4c8dd59c6`<br>`e014affc5dc0f2473e220613e08c51ed74730296603192b763353c0176ef1be9` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:2.3.1` · [Cloud Templates](https://github.com/AICoder-xx/xenith/tree/v2.3.1/docker/templates) | — | — |

[Web Configurator & Benchmarks](https://powcoins.ai/xenith) · Partner Pools: [K1Pool](https://k1pool.com/invite/7e95852fa3) · [Kryptex Pool](https://pool.kryptex.com/?ref=f2dbe7c4) · Docs: [English](https://github.com/AICoder-xx/xenith/blob/v2.3.1/README.md) · [简体中文](https://github.com/AICoder-xx/xenith/blob/v2.3.1/docs/README.zh-CN.md) · [繁體中文](https://github.com/AICoder-xx/xenith/blob/v2.3.1/docs/README.zh-TW.md) · [日本語](https://github.com/AICoder-xx/xenith/blob/v2.3.1/docs/README.ja.md) · [한국어](https://github.com/AICoder-xx/xenith/blob/v2.3.1/docs/README.ko.md) · [Full CLI Reference](https://github.com/AICoder-xx/xenith/blob/v2.3.1/docs/PARAMETERS.md)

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
  --pool 'tls://hk.pool.peryn.ai:3443' \
  --pool 'singapore.pool.peryn.ai:3333' \
  --wallet '<YOUR_PRL_WALLET>' \
  --worker 'rig01' \
  --auto-tune
```

**HiveOS Custom Miner:**

- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.3.1/xenith-2.3.1.tar.gz`
- **Hash algorithm**: `pearlhash` · **Template**: `%WAL%.%WORKER_NAME%` · **Extra args**: `--auto-tune` (or `--rig-power-cap 1550`)

**Docker & Cloud GPUs:**

```bash
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3443' \
  -e AUTO_TUNE='1' \
  ghcr.io/aicoder-xx/xenith:2.3.1
```
