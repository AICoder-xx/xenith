Multi-coin NVIDIA CUDA GPU miner (**33 PoW GPU coins** + **Pearl `PRL` / `pearlhash`**) for **Linux**, **HiveOS**, **Docker**, and **Windows 10 / 11 (`POWCOINS Desktop 2.3.0`)**.

### Major Highlights (`v2.3.0`)

* **Parano1d (`NOID` / Poseidon2b) `+3.39%` CUDA Kernel Acceleration**: Optimized 58-round Observer Canonical Form Poseidon2b kernel delivering `+3.39%` higher GPU throughput across GeForce RTX 50 / 40 / 30 and Hopper / Blackwell architectures with zero register spill.
* **Smooth 24h Desktop Telemetry & Built-In SHA-256 Updater (`POWCOINS Desktop 2.3.0`)**: Eliminated transient `0 H/s` dips on the 24-hour history chart and compact 3-value stat-card truncation, added release update notifications, idle SHA-256 verified auto-updates, and optional Windows Startup launch (with fullscreen 3D auto-pause off by default so office/browser apps never pause mining).
* **Epic Cash (`EPIC` / `epic_progpow`) Stratum & Listener Wallet Compatibility**: Full upstream `EpicCash/epic` Stratum alignment including direct `pre_pow` header hashing, 63-bit signed-safe multi-GPU nonce partitioning, `Epicbox` `address@domain#worker` and `http(s)://` wallet listener login routing, and automatic idle JSON-RPC `keepalive` heartbeats.
* **Host-Device Pipeline Integrity & Post-Quantum Wallet Readiness**: Hardened host-device nonce/work integrity verification with zero hashrate overhead, expanded verified TLS pool connectivity (including `Parano1d` and `CSD`), and `4096`-character address validation for post-quantum wallets.
* **33 GPU PoW Coins, Co-Mining (`--co-coin`) & Zero-CDN Web Console (`--ui-console`)**: Full 33-coin CUDA kernel suite (**0.5%** developer fee on Pearl `PRL` and **2.0%** on supported altcoins), co-resident spatial co-mining (`--co-coin`), `:4068/dashboard` live clock/power/thermal-fan tuning (`--live-apply`, `--profit-scan`, `--desktop-yield`), and native `x64` Windows desktop workstation (`POWCOINS-Desktop-2.3.0-win64-setup.exe` and `POWCOINS-Desktop-2.3.0-win64-clean.zip`). Seamless backward compatibility with existing `/etc/xenith/config.json` and Windows `%LOCALAPPDATA%\POWCOINS\config.json`.

---

### Downloads

| Platform | Package / Image | Size | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-2.3.0-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.0/xenith-2.3.0-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.0/xenith-2.3.0-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.0/xenith-2.3.0-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.0/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 40.7 MiB<br>1007.5 KiB | `87157ffb127fa72bd422e37729561a40350446d26e0d955104f753602a7ad2c7`<br>`fead22743fc616f7b0175d2750c45e8adc35c4e67094d171cb819ac3ded98a1b` |
| **HiveOS**<br>Custom Miner | [`xenith-2.3.0.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.0/xenith-2.3.0.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.0/xenith-2.3.0.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.0/xenith-2.3.0.tar.gz.sha256) | 48.9 MiB | `889c177df31c801ecd663ee075c09584daffa359a90cde7256b414f704c6df2b` |
| **Windows 10 / 11 (`x64`)**<br>POWCOINS Desktop 2.3.0 | [`POWCOINS-Desktop-2.3.0-win64-setup.exe`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.0/POWCOINS-Desktop-2.3.0-win64-setup.exe) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.0/POWCOINS-Desktop-2.3.0-win64-setup.exe.sha256)<br>Portable ZIP: [`POWCOINS-Desktop-2.3.0-win64-clean.zip`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.0/POWCOINS-Desktop-2.3.0-win64-clean.zip) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.0/POWCOINS-Desktop-2.3.0-win64-clean.zip.sha256) | 195.8 MiB<br>202.0 MiB | `4f3b22241fdce4e7b1212854d48dd41e90f63d41edfbde4bf3524d4d6fc5adce`<br>`b858e932217003dc863db0ccf5ac561b754fe2127d249dde800212b84dc4eee8` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:2.3.0` · [Cloud Templates](https://github.com/AICoder-xx/xenith/tree/v2.3.0/docker/templates) | — | — |

[Web Configurator & Benchmarks](https://powcoins.ai/xenith) · Partner Pools: [K1Pool](https://k1pool.com/invite/7e95852fa3) · [Kryptex Pool](https://pool.kryptex.com/?ref=f2dbe7c4) · Docs: [English](https://github.com/AICoder-xx/xenith/blob/v2.3.0/README.md) · [简体中文](https://github.com/AICoder-xx/xenith/blob/v2.3.0/docs/README.zh-CN.md) · [繁體中文](https://github.com/AICoder-xx/xenith/blob/v2.3.0/docs/README.zh-TW.md) · [日本語](https://github.com/AICoder-xx/xenith/blob/v2.3.0/docs/README.ja.md) · [한국어](https://github.com/AICoder-xx/xenith/blob/v2.3.0/docs/README.ko.md) · [Full CLI Reference](https://github.com/AICoder-xx/xenith/blob/v2.3.0/docs/PARAMETERS.md)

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

- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.3.0/xenith-2.3.0.tar.gz`
- **Hash algorithm**: `pearlhash` · **Template**: `%WAL%.%WORKER_NAME%` · **Extra args**: `--auto-tune` (or `--rig-power-cap 1550`)

**Docker & Cloud GPUs:**

```bash
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  -e AUTO_TUNE='1' \
  ghcr.io/aicoder-xx/xenith:2.3.0
```
