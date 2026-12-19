Multi-coin NVIDIA CUDA GPU miner (**33 PoW GPU coins** + **Pearl `PRL` / `pearlhash`**) for **Linux**, **HiveOS**, **Docker**, and **Windows 10 / 11 (`POWCOINS Desktop 2.2.0`)**.

### Major Highlights (`v2.2.0`)

* **Interactive Zero-CDN Web Console (`--ui-console`) & Power Profiles (`--power-profile quiet|balanced|turbo`)**: Built-in `:4068/dashboard` telemetry and live hardware tuning console (`--live-apply`) with zero external CDN dependencies, plus one-shot `--re-tune` / `--profit-scan` digest caching (`--bypass-tune-cache` to override).
* **Net-Profit Clock & Voltage Scanner (`--profit-scan [fast|deep]`, `--apply-scan`)**: Crash-resumable grid search (`--scan-core-grid`, `--scan-offset-grid`, `--scan-mem-tiers`, `--scan-volt-grid`, `--scan-watt-grid`) ranking GPU operating points by electricity-adjusted net yield with periodic re-evaluation (`--reprice-interval`).
* **Precision Clock, Thermal Fan-Curve & Rail-Topology Tuning**: Native NVML locked-clock, V/F offset, power, and hysteresis thermal fan-curve control (`--core-lock`, `--core-offset`, `--mem-lock`, `--power-limit`, `--thermal-fan 60C@25-75`, `--fan-response`), rail-topology validation (`--core-mv`, `--undervolt-seek`, `--fabric-scale`, `--fabric-floor-mv`, `--fabric-cap-mhz`, `--sram-floor-mv`, gracefully reporting `driver_locked` on PMU-locked Linux drivers), and `--fault-trace` crash forensics.
* **Desktop Co-Existence & Regional TLS Failover**: Automatic desktop/3D workload yield (`--desktop-yield`, `--compute-quota`, `--vram-cap`, `--hold-mem-lock`), latency-ranked regional failover (`--region-rtt-rank`, `--primary-hold-sec`), and SPKI public-key pinning (`--cert-pin-first`, `--cert-pubkey-sha256`).
* **33 GPU PoW Coins, Co-Mining (`--co-coin`) & Native Windows Workstation (`POWCOINS Desktop 2.2.0`)**: Full 33-coin CUDA kernel suite (**0.5%** developer fee on Pearl `PRL` and **2.0%** on supported altcoins), co-resident spatial co-mining (`--co-coin`), and native `x64` Windows desktop workstation (`POWCOINS-Desktop-2.2.0-win64-setup.exe` and `POWCOINS-Desktop-2.2.0-win64-clean.zip`). Seamless backward compatibility with existing `/etc/xenith/config.json`, `autotune.json`, and `v2.0.x` CLI flags.

---

### Downloads

| Platform | Package / Image | Size | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-2.2.0-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.2.0/xenith-2.2.0-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.2.0/xenith-2.2.0-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.2.0/xenith-2.2.0-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.2.0/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 39.9 MiB<br>1007.5 KiB | `0fb2fa5369ac3656a9ac96e3da4e9a8239f75e8892df6f00bdf160bc98c77560`<br>`a021e8a8c5914f6c14e5bb00bdd574ae3a1c1f611410505a897c24f069bcd9af` |
| **HiveOS**<br>Custom Miner | [`xenith-2.2.0.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.2.0/xenith-2.2.0.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.2.0/xenith-2.2.0.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.2.0/xenith-2.2.0.tar.gz.sha256) | 48.1 MiB | `3cb7b3e47ddbb61b9e77acd426cac64ff08a19d2696d1aa7a163d835aac15e23` |
| **Windows 10 / 11 (`x64`)**<br>POWCOINS Desktop 2.2.0 | [`POWCOINS-Desktop-2.2.0-win64-setup.exe`](https://github.com/AICoder-xx/xenith/releases/download/v2.2.0/POWCOINS-Desktop-2.2.0-win64-setup.exe) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.2.0/POWCOINS-Desktop-2.2.0-win64-setup.exe.sha256)<br>Portable ZIP: [`POWCOINS-Desktop-2.2.0-win64-clean.zip`](https://github.com/AICoder-xx/xenith/releases/download/v2.2.0/POWCOINS-Desktop-2.2.0-win64-clean.zip) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.2.0/POWCOINS-Desktop-2.2.0-win64-clean.zip.sha256) | 193.2 MiB<br>199.4 MiB | `6cb13d5711087e0ea3b3bc57fb3a19a630fa6c7d5e6f679515485718ac9fadaf`<br>`47e89cc0265fab2f8dbdc9cc803674331ae1a8051e0f6f8b314a9f6aa9123827` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:2.2.0` · [Cloud Templates](https://github.com/AICoder-xx/xenith/tree/v2.2.0/docker/templates) | — | — |

[Web Configurator & Benchmarks](https://powcoins.ai/xenith) · Partner Pools: [K1Pool](https://k1pool.com/invite/7e95852fa3) · [Kryptex Pool](https://pool.kryptex.com/?ref=f2dbe7c4) · Docs: [English](https://github.com/AICoder-xx/xenith/blob/v2.2.0/README.md) · [简体中文](https://github.com/AICoder-xx/xenith/blob/v2.2.0/docs/README.zh-CN.md) · [繁體中文](https://github.com/AICoder-xx/xenith/blob/v2.2.0/docs/README.zh-TW.md) · [日本語](https://github.com/AICoder-xx/xenith/blob/v2.2.0/docs/README.ja.md) · [한국어](https://github.com/AICoder-xx/xenith/blob/v2.2.0/docs/README.ko.md) · [Full CLI Reference](https://github.com/AICoder-xx/xenith/blob/v2.2.0/docs/PARAMETERS.md)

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

- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.2.0/xenith-2.2.0.tar.gz`
- **Hash algorithm**: `pearlhash` · **Template**: `%WAL%.%WORKER_NAME%` · **Extra args**: `--auto-tune` (or `--rig-power-cap 1550`)

**Docker & Cloud GPUs:**

```bash
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  -e AUTO_TUNE='1' \
  ghcr.io/aicoder-xx/xenith:2.2.0
```
