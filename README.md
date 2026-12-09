[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.1.3

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

High-efficiency NVIDIA CUDA miner for **Pearl (`PRL` / `pearlhash`)** on **Linux `x86_64`**, **HiveOS**, and **Docker** — supporting **GeForce RTX 50 / 40 / 30** and **B200 / H200 / H100 / A100** GPUs.

> **Interactive Web Configurator:** Generate ready-to-paste Linux, HiveOS, or Docker commands at **[powcoins.ai/xenith](https://powcoins.ai/xenith)**.

## 1. Downloads (Choose Your Platform)

| Platform | Download / Image | Size | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-1.1.3-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v1.1.3/xenith-1.1.3-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 176.0 MiB<br>1000.9 KiB | `8c2c72047016906a8605ce3c801c7b97882a06f10d3d31e036b6e399e8b0427b`<br>`aa8b1a2e462d2adc5640df434945e50662eb875e725ed1bfaefa1ea29ecb6888` |
| **HiveOS**<br>Custom Miner | [`xenith-1.1.3.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v1.1.3/xenith-1.1.3.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3.tar.gz.sha256)<br>*(Named `xenith-1.1.3.tar.gz` as required by HiveOS `custom-get`)* | 198.0 MiB | `43efad0cadcd78197868e76aeb6d8cbfe753bfa687a301b14262e249d16f8bf7` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:1.1.3` · [Cloud Templates](./docker/templates/) | — | [RELEASE-v1.1.3.md](./RELEASE-v1.1.3.md) |
| **Windows 10 / 11** | No standalone `.exe` — run the **Linux** or **Docker** version inside **WSL2 (Ubuntu)** with your standard Windows NVIDIA driver. | — | — |

Verify downloaded files against [SHA256SUMS.txt](./SHA256SUMS.txt): `sha256sum -c SHA256SUMS.txt`

## 2. Quick Start

### Linux (`systemd` Service)

Replace `<YOUR_PRL_WALLET>` with your Pearl payout address and `rig01` with your worker name:

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443' \
  --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' \
  --auto-tune

systemctl status xenith --no-pager
journalctl -u xenith -f
```

**Upgrade an existing Linux service** (preserves `/etc/xenith/config.json`):

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

### HiveOS Custom Miner

Open **Flight Sheets → Custom → Setup Miner Config**, or import [hiveos/pearl.json](./hiveos/pearl.json) from clipboard:

| Field | Value |
| :--- | :--- |
| **Miner name** | `xenith` |
| **Installation URL** | `https://dl.powcoins.ai/xenith/v1.1.3/xenith-1.1.3.tar.gz` (or GitHub Release URL) |
| **Hash algorithm** | `pearlhash` |
| **Wallet & worker template** | `%WAL%.%WORKER_NAME%` |
| **Pool URL** | `hk.pool.peryn.ai:3333` and `singapore.pool.peryn.ai:3333` (or `tls://hk.pool.peryn.ai:3443`) |
| **Pass** | `x` |
| **Extra config arguments** | `--auto-tune` (or manual `--mclock 810 --pl 260 --coff 300`) |

<details>
<summary><b>Click to expand importable HiveOS Flight Sheet JSON</b></summary>

```json
{
  "name": "PRL_XENITH_CUSTOM",
  "isFavorite": false,
  "items": [
    {
      "coin": "PRL",
      "pool_ssl": false,
      "pool_urls": [
        "hk.pool.peryn.ai:3333",
        "singapore.pool.peryn.ai:3333"
      ],
      "dpool_ssl": false,
      "miner": "custom",
      "miner_alt": "xenith",
      "miner_config": {
        "url": "hk.pool.peryn.ai:3333\nsingapore.pool.peryn.ai:3333",
        "algo": "pearlhash",
        "pass": "x",
        "miner": "xenith",
        "template": "%WAL%.%WORKER_NAME%",
        "install_url": "https://dl.powcoins.ai/xenith/v1.1.3/xenith-1.1.3.tar.gz",
        "user_config": "--auto-tune"
      },
      "pool_geo": []
    }
  ]
}
```

</details>

### Docker & Cloud GPUs (Vast.ai / RunPod / Clore)

```sh
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  -e AUTO_TUNE='1' \
  ghcr.io/aicoder-xx/xenith:1.1.3
```

One-click cloud templates: [Vast.ai](./docker/templates/vastai-template.json) · [RunPod](./docker/templates/runpod-template.json) · [Clore.ai](./docker/templates/clore-template.json)

### Direct CLI & Common Flags

```sh
sudo bash ./install.sh --archive ./xenith-1.1.3-linux-x86_64.tar.zst
sudo /opt/xenith/bin/xenith --algo pearlhash \
  --url 'tls://hk.pool.peryn.ai:3443' --url 'singapore.pool.peryn.ai:3333' \
  --user '<YOUR_PRL_WALLET>' --worker 'rig01' --pass 'x' --auto-tune
```

| Flag | Description |
| :--- | :--- |
| `--url` | Pool endpoint (repeat in priority order for failover; `tls://` enables TLS). |
| `--user` / `--worker` / `--pass` | Pearl payout address, worker name, and pool password (default `x`). |
| `-x` / `--proxy` / `--socks5` | Route all outbound Stratum & health-probe traffic over SOCKS5 (`socks5://host:1080`, RFC 1929 auth & remote DNS supported; fail-closed). |
| `--auto-tune` / `--re-tune` | Online per-GPU silicon tuning (cached in `/etc/xenith/autotune.json`); `--re-tune` forces recalibration. |
| `--tune-mode` | `efficiency` (default), `cap` (with `--rig-power-cap <W>`), or `profit` (with `--elec-price` & `--revenue-per-th-day`). |
| `--temp-target` / `--mem-temp-target` | Core (`°C`, default `83`) and GDDR6X/GDDR7 VRAM (`°C`, default `95`) thermal ceilings. |
| `--mclock` / `--cclock` | Lock memory or core clock in MHz (`810` recommended on RTX 50; `405` optional on RTX 30/40/CMP). |
| `--coff` / `--moff` / `--pl` | Core/memory offsets (MHz, `*` skips a card) and power limit (W). Requires `sudo`. |
| `--oc-delay` / `--reset-oc` | Delay OC application after startup (seconds), or reset clocks/power to defaults and exit. |

## 3. Benchmarks

### Peryn Pool Net Hashrate & Efficiency

Measured from share work credited by Peryn Pool after each miner's developer fee (`1 TH/s` = `10^12` MAC/s):

| GPU | Miner | Dev Fee | Net User Hashrate (TH/s) | Net Board Efficiency (TH/W) |
| :--- | :--- | :--- | :--- | :--- |
| RTX 5090 | `Xenith` | 0.5% | **443.8** | **0.894** |
| RTX 5090 | `OneZ***Miner 1.8.7` | 1% | 382.2 | 0.764 |
| RTX 5090 | `Pe*kMiner 2.22.3` | 2% | 427.6 | 0.855 |
| RTX 5090 | `B*Miner 100.90` | 2% | 329.9 | 0.660 |
| RTX 4090 | `Xenith` | 0.5% | **365.5** | **0.880** |
| RTX 4090 | `OneZ***Miner 1.8.7` | 1% | 365.5 | 0.813 |
| RTX 4090 | `Pe*kMiner 2.22.3` | 2% | 352.5 | 0.785 |
| RTX 4090 | `B*Miner 100.90` | 2% | 339.4 | 0.755 |
| RTX 5080 | `Xenith` | 0.5% | **227.8** | **0.884** |
| RTX 5080 | `OneZ***Miner 1.8.7` | 1% | 205.7 | 0.800 |
| RTX 5080 | `Pe*kMiner 2.22.1` | 2% | 201.9 | 0.785 |
| RTX 5080 | `B*Miner 100.90` | 2% | 198.9 | 0.771 |

![Net User Hashrate by GPU](./assets/benchmark-hashrate.png)

![Net Board Efficiency by GPU](./assets/benchmark-efficiency.png)

<details>
<summary><b>Click to expand Multi-GPU Reference Matrix (B200, H200, H100, RTX 50 / 40 / 30 — 38 Models)</b></summary>

| GPU Model | Stock Baseline | `--auto-tune` / Tensor Engine | Best Efficiency | Peak Output (`v1.1.1`) |
| :--- | :--- | :--- | :---: | :---: |
| **NVIDIA B200 (180GB)** | `863.4–872.4 TH/s @ 984 W` | 5th-Gen `tcgen05` (`+138%`) | `0.887 TH/W` | **`872.4 TH/s`** |
| **NVIDIA H100 SXM** | `539.7–544.3 TH/s @ 699 W` | Native `wgmma` + TMA (`+59%`) | `0.778 TH/W` | **`544.3 TH/s`** |
| **NVIDIA H200 SXM** | `508.0–535.2 TH/s @ 696 W` | Native `wgmma` + TMA (`+61%`) | `0.769 TH/W` | **`535.2 TH/s`** |
| **RTX PRO 6000 Blackwell** | `510.6 TH/s @ 600 W` | — | `0.900 TH/W` | **`510.6 TH/s`** |
| **GeForce RTX 5090** | `465.8 TH/s @ 569 W` | `376.1 TH/s @ 351 W` (`-52.7%` max cut) | **`1.142 TH/W`** | **`469.6 TH/s`** |
| **NVIDIA H200 NVL / H100 NVL** | `303.9–426.3 TH/s @ 399–597 W` | Native `wgmma` + TMA | `0.713–0.806 TH/W` | **`322.0–426.3 TH/s`** |
| **L40S / RTX 6000 Ada** | `301.4–310.2 TH/s @ 300–350 W` | `268.4 TH/s @ 260 W` | `1.033 TH/W` | **`302.9–312.2 TH/s`** |
| **GeForce RTX 4090** | `288.8–316.5 TH/s @ 349–446 W` | `272.8 TH/s @ 240 W` (`-50.2%` max cut) | **`1.229 TH/W`** | **`323.7 TH/s`** |
| **GeForce RTX 5080** | `224–232 TH/s @ 320–355 W` | `198–212 TH/s @ 162–186 W` (`-51.2%` cut) | **`1.186 TH/W`** | **`267.1 TH/s`** |
| **GeForce RTX 5070 Ti** | `200.4 TH/s @ 263 W` | `153.9 TH/s @ 118 W` (`-55.1%` cut) | **`1.322 TH/W`** | **`219.3 TH/s`** |
| **NVIDIA A100 SXM4 / PCIe** | `185.5–193.0 TH/s @ 234–252 W` | SMEM `b8a3` Tensor Engine | `0.793 TH/W` | **`193.0 TH/s`** |
| **RTX 4080 SUPER / 4070 Ti S** | `167.1–197.9 TH/s @ 257–296 W` | `136.0 TH/s @ 137 W` | `0.992 TH/W` | **`174.1–197.9 TH/s`** |
| **RTX 5070 / 5060 Ti / 5060** | `82.4–142.0 TH/s @ 136–228 W` | `81.7–118.7 TH/s @ 66–105 W` | **`1.360 TH/W`** | **`110.0–148.4 TH/s`** |
| **RTX 3090 / 3080 Ti / 3080** | `112.1–132.8 TH/s @ 245–349 W` | `93.4–111.5 TH/s @ 143–156 W` | `0.714 TH/W` | **`121.5–135.2 TH/s`** |
| **RTX 3070 Ti / 3070 / 3060 Ti** | `49.1–85.7 TH/s @ 162–263 W` | `37.2–53.8 TH/s @ 53–67 W` | `0.827 TH/W` | **`53.9–86.3 TH/s`** |

</details>

## 4. Pool Endpoints

| Pool | Regional Host | TCP Port | TLS Port | Verified Shares |
| :--- | :--- | :---: | :---: | :---: |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.herominers.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | Unconfirmed | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |
| [Pearlhash](https://pearlhash.io/coins/pearl) | `pearl-hk-1.pearlhash.io` | 9000 | 9443 | TCP, TLS |

## 5. What's New in v1.1.3

- **Smooth 30s Local Hashrate Telemetry & Async Stratum TLS Pre-Warming**: Unified per-GPU sliding-window work accounting across high-frequency Stratum job transitions and moved upstream TLS session handshakes onto a non-blocking background thread, eliminating transient rolling-window dips in `:4068`, HiveOS, TUI, and fleet dashboards.
- **RTX 40 / `4070m` (`sm_89`) Hashrate & Mobile Ada `P5` Protection**: Restores `sm_89` default routing to broadcast-reordered `compact-b8a3` with SM-proportional wave sizing (`<= 400 ms/scan` on `24–46 SM` cards such as `RTX 4070m` / `RTX 4060`), delivering `+6.8%` `TH/s/GHz` under `5s` job rotation vs `v1.1.1`'s `38,016`-row `compact-k6x32` at lower power, and updates HiveOS `pearl.json` + `--auto-tune` memory probing to prevent `-10%` to `-15%` `P5` core-clock drops under `--mclock 810`.
- **SOCKS5 Proxy Support (`-x` / `--proxy` / `--socks5`)**: Routes all upstream Stratum, failover, and recovery-probe connections via RFC 1928/1929 SOCKS5 with remote DNS (`ATYP=0x03`, zero direct fallback), scrubbing credentials from worker `cmdline`, logs, and TUI (`Proxy: socks5h://***@...`), plus Docker (`-e PROXY=...`) and HiveOS support.
- **V3 Compressed Proof Fix & `PearlHash.io` Presets**: Scopes `SAFE_EXPANSION_GUARD` to `cert_version=4` so V3 `zstd` proofs stay ~5.3 KB instead of falling back to 3.38 MB uncompressed frames, and updates `pearlhash-tls` / `pearlhash-*-proxy(-tls)` aliases for `pearlhash.io`.
- **Previous `v1.1.1` Features Retained**: Official Docker/cloud templates, `xenith-<ver>.tar.gz` HiveOS naming, resident NVML with `--mem-temp-target`, live `POOL HR (1h / 6h / 24h)` bar, and standby `certificate-v4` readiness.

## 6. Platforms, Fee, GPU OS & License

- **Supported Hosts**: `x86_64` Ubuntu 20.04 / 22.04 / 24.04+ LTS (`glibc >= 2.31`), HiveOS, NVIDIA Docker containers, and Windows 10/11 via WSL2. Self-contained runtime requires no Python, Docker, `zstd`, or CUDA Toolkit installation on Linux.
- **Developer Fee**: **0.5%** launch developer fee (standard maximum cap 1.0%). Pool fees are set separately by each pool.
- **Fleet Management ([GPU OS](https://powcoins.ai/xenith))**: Monitor rigs on desktop/mobile, switch pools in bulk, tune GPUs in 3D, and track real-time net profit after electricity at [powcoins.ai/xenith](https://powcoins.ai/xenith).
- **Support & License**: When reporting issues, include OS/kernel, GPU & NVIDIA driver version, pool URL, and the first ~40 lines of `/var/log/xenith/miner.log` (`/var/log/miner/custom/xenith.log` on HiveOS). Proprietary binary release — see [LICENSE](./LICENSE) and [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md).
