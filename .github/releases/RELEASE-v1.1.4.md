NVIDIA GPU miner for **Pearl (`PRL` / `pearlhash`)** on **Linux**, **HiveOS**, and **Docker**.

### Changelog

* (`pearlhash`) Improve `--auto-tune` and `--rig-power-cap <W>`: better power allocation on mixed-GPU rigs, plus automatic post-warmup fine-tuning for slightly higher hashrate within the same power limit
* Keep saved `--auto-tune` profiles when upgrading from `v1.1.3` (no re-tuning needed)
* Reduce Linux/HiveOS package size to ~25–31 MB for faster updates and lower RAM usage on 4 GB multi-GPU rigs

### Bug fixes

* Fix occasional GPU crash (`Xid 62`) when locking memory clock or changing OC settings on RTX 50 / 40 cards
* Fix slow miner stop/restart on multi-GPU rigs
* Fix GPU index order shifting on mixed rigs (GPUs now always follow PCI bus order)

---

### Downloads

| Platform | Package / Image | Size | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-1.1.4-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/xenith-1.1.4-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/xenith-1.1.4-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 24.6 MiB<br>1000.9 KiB | `7dfbe3417e3c30bc823dccee5a58fe9b8b62834b05720550ef4b913bf83ffa1b`<br>`49a97337decfb1ade7d3df83dbef6b0822c465ebd4e054644d553802c5f113e4` |
| **HiveOS**<br>Custom Miner | [`xenith-1.1.4.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/xenith-1.1.4.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/xenith-1.1.4.tar.gz.sha256) | 31.4 MiB | `d0492fe3a1b635d035e3d687bfb02d75b674743177a492c6e94d02206965ebc9` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:1.1.4` · [Cloud Templates](https://github.com/AICoder-xx/xenith/tree/v1.1.4/docker/templates) | — | — |
| **Windows 10 / 11** | Run the Linux or Docker build inside **WSL2 (Ubuntu)** with your standard Windows NVIDIA driver (native Windows build in progress). | — | — |

[Web Configurator & Benchmarks](https://powcoins.ai/xenith) · Docs: [English](https://github.com/AICoder-xx/xenith/blob/v1.1.4/README.md) · [简体中文](https://github.com/AICoder-xx/xenith/blob/v1.1.4/docs/README.zh-CN.md) · [繁體中文](https://github.com/AICoder-xx/xenith/blob/v1.1.4/docs/README.zh-TW.md) · [日本語](https://github.com/AICoder-xx/xenith/blob/v1.1.4/docs/README.ja.md) · [한국어](https://github.com/AICoder-xx/xenith/blob/v1.1.4/docs/README.ko.md)

---

### Quick Start

**Linux (upgrade existing rig, keeps `/etc/xenith/config.json`):**

```bash
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

**Linux (fresh `systemd` install):**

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

- **Installation URL**: `https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4.tar.gz`
- **Hash algorithm**: `pearlhash` · **Template**: `%WAL%.%WORKER_NAME%` · **Extra args**: `--auto-tune` (or `--rig-power-cap 1550`)

**Docker & Cloud GPUs:**

```bash
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  -e AUTO_TUNE='1' \
  ghcr.io/aicoder-xx/xenith:1.1.4
```
