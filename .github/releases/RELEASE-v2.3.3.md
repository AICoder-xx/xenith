Multi-coin NVIDIA CUDA GPU miner (**34 PoW GPU coins** + **Pearl `PRL` / `pearlhash`**) for **Linux**, **HiveOS**, **Docker**, and **Windows 10 / 11 (`POWCOINS Desktop 2.3.3`)**.

### Major Highlights (`v2.3.3`)

* **100% User-Controlled Optional GPU Tuning Across Windows & Linux**: Built-in GPU clock and power tuning is now strictly opt-in so external tools (MSI Afterburner, HiveOS Flight Sheet OC, or driver defaults) stay untouched until explicitly enabled. Users can freely choose exact power limits (`W`), core clock ceilings or offsets (`MHz`), arbitrary memory clock locks (`stock` / `0` or `100..25000 MHz`), memory offsets (`--mem-offset` / `moff` in both Desktop UI and `:4068/dashboard`), V/F voltage targets (`--core-mv`), and background compute duty-cycle quotas (`--compute-quota 10..100` across Pearl and all altcoins).
* **Cross-Driver NVML P-State Compatibility & Split-Token UAC Reliability**: Added automatic NVML P-State bounds fallback (`nvmlDeviceGetMinMaxClockOfPState` / supported clock tables), PLL step-quantization tolerance on V/F offsets, independent per-domain soft-skip (so an unsupported core lock never rolls back an applied power limit), and dual-SID Named Pipe permissions for Windows cross-account UAC elevation.
* **Beginner 1-Click Offline Wallet Creator & Interactive Spotlight Tutorial (`POWCOINS Desktop 2.3.3`)**: Built-in zero-network BIP-39 (12-word recovery phrase) + BIP-86 Taproot `prl1p...` Pearl wallet generator with copy/save backup confirmation, paired with a 4-step interactive spotlight onboarding tour.
* **Foolproof Address & Coin-Pool Compatibility Guardrails**: Blocks accidental `0x...` Ethereum/BSC wallet addresses on Pearl (`PRL`) and non-EVM coins across CLI, Desktop UI, and Web Configurator, validates pool-specific account formats (F2Pool sub-account vs Peryn `prl1...` vs Kryptex email vs K1Pool `Kr...`), and halts immediately with a clear actionable diagnostic banner on permanent Stratum pool authorization rejection.
* **34 GPU PoW Coins, Co-Mining (`--co-coin`) & Lossless Upgrade**: **0.5%** developer fee on Pearl `PRL` and **2.0%** on supported altcoins, co-resident spatial co-mining (`--co-coin`), and 100% preservation of existing `/etc/xenith/config.json` and Windows `%LOCALAPPDATA%\POWCOINS\config.json`.

---

### Downloads

| Platform | Package / Image | Size | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-2.3.3-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.3/xenith-2.3.3-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.3/xenith-2.3.3-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.3/xenith-2.3.3-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.3/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 43.8 MiB<br>1009.6 KiB | `1f0ec49ab463477e110cd1a5beb478a86bee3d0b695e54a8ee31f451fdba4b62`<br>`3075e95e23d4baf96938d77fb85339dfdf20d0ead81458f2d8109cc5dd436ff6` |
| **HiveOS**<br>Custom Miner | [`xenith-2.3.3.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.3/xenith-2.3.3.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.3/xenith-2.3.3.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.3/xenith-2.3.3.tar.gz.sha256) | 48.9 MiB | `4aecaa38222ab3eb82caa6dfc7268356e3d5e3f2083026e1e3334aab5e878868` |
| **Windows 10 / 11 (`x64`)**<br>POWCOINS Desktop 2.3.3 | [`POWCOINS-Desktop-2.3.3-win64-setup.exe`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.3/POWCOINS-Desktop-2.3.3-win64-setup.exe) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.3/POWCOINS-Desktop-2.3.3-win64-setup.exe.sha256)<br>Portable ZIP: [`POWCOINS-Desktop-2.3.3-win64-clean.zip`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.3/POWCOINS-Desktop-2.3.3-win64-clean.zip) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.3/POWCOINS-Desktop-2.3.3-win64-clean.zip.sha256) | 196.2 MiB<br>202.5 MiB | `0f4a5fd4b168e7703db75cf62827d4249ac477bb87da36cead79a6fe3ff1ed1a`<br>`12b38e6aa62510f3b033f3d8fe5478a13a102523fc15bb29b42b69eff4ae24ad` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:2.3.3` · [Cloud Templates](https://github.com/AICoder-xx/xenith/tree/v2.3.3/docker/templates) | — | — |

[Web Configurator & Benchmarks](https://powcoins.ai/xenith) · Partner Pools: [K1Pool](https://k1pool.com/invite/7e95852fa3) · [Kryptex Pool](https://pool.kryptex.com/?ref=f2dbe7c4) · Docs: [English](https://github.com/AICoder-xx/xenith/blob/v2.3.3/README.md) · [简体中文](https://github.com/AICoder-xx/xenith/blob/v2.3.3/docs/README.zh-CN.md) · [繁體中文](https://github.com/AICoder-xx/xenith/blob/v2.3.3/docs/README.zh-TW.md) · [日本語](https://github.com/AICoder-xx/xenith/blob/v2.3.3/docs/README.ja.md) · [한국어](https://github.com/AICoder-xx/xenith/blob/v2.3.3/docs/README.ko.md) · [Full CLI Reference](https://github.com/AICoder-xx/xenith/blob/v2.3.3/docs/PARAMETERS.md)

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
  --pool 'tls://singapore.pool.peryn.ai:3443' \
  --wallet '<YOUR_PRL_WALLET>' \
  --worker 'rig01'
# Optional GPU tuning: append --auto-tune or custom --power-limit / --core-lock / --mem-lock flags
```

**HiveOS Custom Miner:**

- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.3.3/xenith-2.3.3.tar.gz`
- **Hash algorithm**: `pearlhash` · **Template**: `%WAL%.%WORKER_NAME%` · **Extra args**: *(leave blank to use HiveOS Flight Sheet OC, or add optional `--auto-tune` / custom flags)*

**Docker & Cloud GPUs:**

```bash
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='tls://singapore.pool.peryn.ai:3443' \
  ghcr.io/aicoder-xx/xenith:2.3.3
```
