Multi-coin NVIDIA CUDA GPU miner (**34 PoW GPU coins** + **Pearl `PRL` / `pearlhash`**) for **Linux**, **HiveOS**, **Docker**, and **Windows 10 / 11 (`POWCOINS Desktop 2.3.2`)**.

### Major Highlights (`v2.3.2`)

* **34 GPU PoW Coins — Added Nember (`NEMB` / `emberpow`), `z0` (`z01...` Bech32m) & Expanded Pool Presets**: Full 34-coin CUDA kernel suite across Linux and Windows (`POWCOINS Desktop 2.3.2`), adding Nember (`emberpow` on Miners Haven), BIP-350 `z01...` Bech32m wallet validation for Quantus / z0, Peryn TLS (`:3443`), F2Pool (`PRL` / `QTC` / `CFX SSL`), HimPool (`QTC`), 2Miners TLS, and HeroMiners `solo:<WALLET>` support while cleaning up retired third-party GPU endpoints.
* **Windows NVML `ClockOffsets` v1 & Persistent `ClockBroker` Tuning (`POWCOINS Desktop 2.3.2`)**: Native NVML `v1` core/memory offset and power-limit control across RTX 30 / 40 / 50 GPUs with continuous `ClockBroker` keepalive across Simple, Pro, and External Miner modes plus automatic stock clock restoration on exit.
* **Broader Stratum & Windows Intermediate CA Compatibility**: Upgraded live Xelis (`xel/v3` 112-byte work assembly), Beam (`beam_rpc` nonce-prefix & ACK handling), F2Pool Pearl v2 handshake, Kryptex `email/worker` login formatting, and automatic Windows intermediate CA certificate store loading for regional SSL/TLS endpoints.
* **First-Class Custom Pool / Solo Node Controls & 3-Locale Desktop UI**: Per-coin saved custom pools, backup endpoints, worker names, and `-p` pool passwords across Simple, Directory, and Pro views, 1-click Stratum TCP/TLS handshake & latency test, deterministic PCIe Bus ID multi-GPU ordering, and native Simplified Chinese, Traditional Chinese (`繁體中文`), and English UI.
* **Co-Mining (`--co-coin`), Live Web Console (`--ui-console`) & Lossless Upgrade**: **0.5%** developer fee on Pearl `PRL` and **2.0%** on supported altcoins, co-resident spatial co-mining (`--co-coin`), `:4068/dashboard` live tuning (`--live-apply`, `--profit-scan`, `--desktop-yield`), and 100% preservation of existing `/etc/xenith/config.json` and Windows `%LOCALAPPDATA%\POWCOINS\config.json`.

---

### Downloads

| Platform | Package / Image | Size | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-2.3.2-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.2/xenith-2.3.2-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.2/xenith-2.3.2-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.2/xenith-2.3.2-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.2/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 44.0 MiB<br>1007.5 KiB | `a8eea90614b2090e1458754bbbb1e99c7239da7265b6491336bfb39239a9595c`<br>`137a09c2e995bbc328ce9f9f623954bb2251c6bc6d99999e5b8506c1fc035c68` |
| **HiveOS**<br>Custom Miner | [`xenith-2.3.2.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.2/xenith-2.3.2.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.2/xenith-2.3.2.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.2/xenith-2.3.2.tar.gz.sha256) | 49.2 MiB | `b2a9b8a5d9c3a079b5d1b979cc203bb880861124fbcc6363af7878a6f0f3646c` |
| **Windows 10 / 11 (`x64`)**<br>POWCOINS Desktop 2.3.2 | [`POWCOINS-Desktop-2.3.2-win64-setup.exe`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.2/POWCOINS-Desktop-2.3.2-win64-setup.exe) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.2/POWCOINS-Desktop-2.3.2-win64-setup.exe.sha256)<br>Portable ZIP: [`POWCOINS-Desktop-2.3.2-win64-clean.zip`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.2/POWCOINS-Desktop-2.3.2-win64-clean.zip) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.2/POWCOINS-Desktop-2.3.2-win64-clean.zip.sha256) | 196.0 MiB<br>202.2 MiB | `8c6956c7b0f7fa9bae0f37a05ccaa9cdb294bb4676cac8e4e5def20bb4ca0c38`<br>`b55dad2b937ffc12433137d5646f698cddbaafa316c1388152ac9c4506027e93` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:2.3.2` · [Cloud Templates](https://github.com/AICoder-xx/xenith/tree/v2.3.2/docker/templates) | — | — |

[Web Configurator & Benchmarks](https://powcoins.ai/xenith) · Partner Pools: [K1Pool](https://k1pool.com/invite/7e95852fa3) · [Kryptex Pool](https://pool.kryptex.com/?ref=f2dbe7c4) · Docs: [English](https://github.com/AICoder-xx/xenith/blob/v2.3.2/README.md) · [简体中文](https://github.com/AICoder-xx/xenith/blob/v2.3.2/docs/README.zh-CN.md) · [繁體中文](https://github.com/AICoder-xx/xenith/blob/v2.3.2/docs/README.zh-TW.md) · [日本語](https://github.com/AICoder-xx/xenith/blob/v2.3.2/docs/README.ja.md) · [한국어](https://github.com/AICoder-xx/xenith/blob/v2.3.2/docs/README.ko.md) · [Full CLI Reference](https://github.com/AICoder-xx/xenith/blob/v2.3.2/docs/PARAMETERS.md)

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

- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.3.2/xenith-2.3.2.tar.gz`
- **Hash algorithm**: `pearlhash` · **Template**: `%WAL%.%WORKER_NAME%` · **Extra args**: `--auto-tune` (or `--rig-power-cap 1550`)

**Docker & Cloud GPUs:**

```bash
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='tls://singapore.pool.peryn.ai:3443' \
  -e AUTO_TUNE='1' \
  ghcr.io/aicoder-xx/xenith:2.3.2
```
