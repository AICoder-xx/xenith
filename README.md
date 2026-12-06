[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.1.1

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9) ![Auto-Tune](https://img.shields.io/badge/Per--Die%20Auto--Tune-S%2FA%2FB%2FC%20Silicon%20Grading-10b981)

High-efficiency Linux `x86_64`, HiveOS & Docker NVIDIA CUDA Tensor miner for **Pearl (`PRL` / `pearlhash`)**, spanning **B200 / H200 / H100 / A100** datacenter accelerators and **GeForce RTX 50 / 40 / 30** GPUs.

## What's New in v1.1.1

- **Official Docker Image (`ghcr.io/aicoder-xx/xenith:1.1.1`) & Vast.ai / RunPod / Clore One-Click Templates**:
  - Pull-and-mine container for bare-metal Docker and rental GPU clouds with `tini` PID 1 supervision, `/opt/xenith` self-contained runtime, and HTTP healthcheck (`127.0.0.1:4068`).
  - **Shared-Host Wallet Privacy**: Pipes `WALLET` via `--wallet-stdin` and unsets environment variables before exec so `ps aux` and `/proc/<pid>/cmdline` never expose payout addresses on multi-tenant cloud nodes.
  - **Auto Cloud Worker Naming & Ready-to-Import Templates**: Automatically names workers from `VAST_CONTAINERLABEL`, `RUNPOD_POD_ID`, or `CLORE_ORDER_ID` when `WORKER=auto`. Prebuilt templates are included in [`./docker/templates/`](./docker/templates/).
- **In-Process Resident NVML & GDDR6X / GDDR7 `MemTemp` Protection (`--mem-temp-target`)**:
  - Eliminates `nvidia-smi` subprocess polling across GPU discovery, clock guarding, and daemon telemetry so a degraded riser or hung GPU never stalls rig-wide monitoring.
  - Adds accurate 64-bit `NVML_FI_DEV_MEMORY_TEMP` VRAM junction temperature monitoring, HiveOS `mtemp` reporting, and dual Core + Memory thermal protection (`--mem-temp-target`, default `95°C`) inside `--auto-tune` calibration and 24/7 thermal self-healing.
- **TUI `POOL HR (1h / 6h / 24h)` Credited Hashrate Bar**:
  - Displays pool-credited net hashrate over `1h / 6h / 24h` windows alongside live `Pool/Local` realization ratio and `Peak` Core / VRAM temperatures directly in the terminal dashboard.
- **Pre-Submit `<180x` Wire Expansion Self-Check & Pearl `certificate-v4` (PIP-3 FP8) Reserve**:
  - Verifies lossless decompression round-trip integrity and enforces a `<180x` wire expansion ratio guard (`zstd -> gzip -> none` automatic step-down) before every Stratum share submission.
  - Ships sealed native FP8 (`E4M3FN`) Tensor Core kernels across `sm_89` (RTX 40 / Ada), `sm_90a` (H100 / H200), `sm_100a` (B200), and `sm_120a` (RTX 50) for seamless readiness when Pearl activates `certificate-v4` (`--fp8-v4-selftest`, `--enable-cert-v4`).
- **Includes All `v1.1.0` Per-Die Silicon Auto-Tune & Datacenter Tensor Core Engines**:
  - **`--auto-tune` (`S / A / B / C` Wafer Grading)**: Cuts RTX 5080 power by **`45%–52%`** (`162–186 W`, up to **`1.186 TH/W`**) in `efficiency` mode, boosts a `32 × RTX 5080` fleet by **`+177.4 TH/s`** (`7,714 TH/s @ 8,304.5 W`) via KKT allocation in `cap` mode, and clips dead `Vmax` wattage in `profit` mode (`< 0.06 ms` cached re-solve).
  - **Native Datacenter Engines**: **`872.4 TH/s @ 984 W`** on **NVIDIA B200** (`tcgen05.mma` + `256 KB` TMEM, `+138.3%`), **`544.3 TH/s`** on **H100 SXM**, **`535.2 TH/s`** on **H200 SXM**, **`426.3 TH/s`** on **H200 NVL**, **`322.0 TH/s`** on **H100 NVL**, and **`193.0 TH/s`** on **A100 SXM4**.

## Downloads & SHA-256 Verification

Identical signed binaries are distributed on both official channels, accompanied by detached `.sha256` files.

[Release Page & Configurator](https://powcoins.ai/xenith) · [GitHub Release v1.1.1](https://github.com/AICoder-xx/xenith/releases/tag/v1.1.1) · [Checksum Manifest](./SHA256SUMS.txt)

| File | POWCOINS Mirror | GitHub Release |
| --- | --- | --- |
| `xenith-1.1.1-linux-x86_64.tar.zst` | [Download](https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1-linux-x86_64.tar.zst) · [Checksum](https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1-linux-x86_64.tar.zst.sha256) | [Download](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/xenith-1.1.1-linux-x86_64.tar.zst) · [Checksum](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/xenith-1.1.1-linux-x86_64.tar.zst.sha256) |
| `xenith-1.1.1-hiveos.tar.gz` | [Download](https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1-hiveos.tar.gz) · [Checksum](https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1-hiveos.tar.gz.sha256) | [Download](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/xenith-1.1.1-hiveos.tar.gz) · [Checksum](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/xenith-1.1.1-hiveos.tar.gz.sha256) |
| `install.sh` | [Download](https://powcoins.ai/xenith/install.sh) | [Download](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/install.sh) |

| File | Size | SHA-256 |
| --- | --- | --- |
| `xenith-1.1.1-linux-x86_64.tar.zst` | 175.2 MiB | `7f034868629d91c90314ad73fb6c7d8746d0b2820279719e18659def5490d7e3` |
| `xenith-1.1.1-hiveos.tar.gz` | 197.6 MiB | `48d2bab94727735292c15bfae03b8dcba9316c41be1b44b624e6b99f7af215a2` |
| `install.sh` | 999.7 KiB | `ef84f1eb1b8215e349a16b3285991fe631b9480187570fb000b3718e9e86e6da` |

```sh
sha256sum -c SHA256SUMS.txt
```

## Multi-Architecture Hardware Benchmark Matrix

Measured live across **118 physical GPUs spanning 38 NVIDIA models** on production Stratum pools (`PearlHash` / `K = 65,536`):

| GPU Model | Arch / SMs | Stock Baseline | `--auto-tune` / Native Tensor Engine | Best Board Efficiency | Max Power Cut | Peak Output (`v1.1.1`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **NVIDIA B200 (180GB HBM3e)** | `sm_100a` / 148 | `863.4–872.4 TH/s @ 984 W` | **5th-Gen `tcgen05` + `256 KB` TMEM (`+138%` vs `mma.sync`)** | **`0.887 TH/W`** | — | **`872.4 TH/s`** |
| **NVIDIA H100 SXM (80GB HBM3)** | `sm_90a` / 132 | `539.7–544.3 TH/s @ 699 W` | **Native Warpgroup `wgmma` + TMA (`+59%` vs `mma.sync`)** | **`0.778 TH/W`** | — | **`544.3 TH/s`** |
| **NVIDIA H200 SXM (141GB HBM3e)** | `sm_90a` / 132 | `508.0–535.2 TH/s @ 696 W` | **Native Warpgroup `wgmma` + TMA (`+61%` vs `mma.sync`)** | **`0.769 TH/W`** | — | **`535.2 TH/s`** |
| **RTX PRO 6000 Blackwell WS** | `sm_120a` / 188 | `510.6 TH/s @ 600 W` | — | `0.90 TH/W` | — | **`510.6 TH/s`** |
| **GeForce RTX 5090** | `sm_120a` / 170 | `465.8 TH/s @ 569 W` | **`376.1 TH/s @ 351 W`** | **`1.142 TH/W`** | **`-52.7%`** | **`469.6 TH/s`** |
| **NVIDIA H200 NVL (141GB PCIe)** | `sm_90a` / 132 | `421.8–426.3 TH/s @ 597 W` | **Native Warpgroup `wgmma` + TMA (`+44%` vs `mma.sync`)** | `0.713 TH/W` | — | **`426.3 TH/s`** |
| **NVIDIA H100 NVL (94GB PCIe)** | `sm_90a` / 132 | `303.9–322.0 TH/s @ 399 W` | **Native Warpgroup `wgmma` + TMA** | **`0.806 TH/W`** | — | **`322.0 TH/s`** |
| **L40S** | `sm_89` / 142 | `310.2 TH/s @ 350 W` | — | `0.887 TH/W` | — | **`312.2 TH/s`** |
| **RTX 6000 Ada Generation** | `sm_89` / 142 | `301.4 TH/s @ 300 W` | **`268.4 TH/s @ 260 W`** | **`1.033 TH/W`** | **`-13.3%`** | **`302.9 TH/s`** |
| **GeForce RTX 4090** | `sm_89` / 128 | `288.8–316.5 TH/s @ 349–446 W` | **`272.8 TH/s @ 240 W`** | **`1.229 TH/W`** | **`-50.2%`** | **`323.7 TH/s` (`+5.5%`)** |
| **RTX PRO 5000 Blackwell** | `sm_120a` / 110 | `278.1 TH/s @ 300 W` | — | `0.927 TH/W` | — | **`278.1 TH/s`** |
| **GeForce RTX 5080 (32-GPU Fleet)** | `sm_120a` / 84 | `224–232 TH/s @ 320–355 W` | **`198–212 TH/s @ 162–186 W`** | **`1.186 TH/W`** | **`-51.2%`** | **`267.1 TH/s` (`+17.1%`)** |
| **RTX 5000 Ada Generation** | `sm_89` / 100 | `226.7 TH/s @ 250 W` | **`201.5 TH/s @ 160 W`** | **`1.261 TH/W`** | **`-36.0%`** | **`238.1 TH/s` (`+5.0%`)** |
| **GeForce RTX 5070 Ti** | `sm_120a` / 70 | `200.4 TH/s @ 263 W` | **`153.9 TH/s @ 118 W`** | **`1.322 TH/W`** | **`-55.1%`** | **`219.3 TH/s` (`+10.8%`)** |
| **NVIDIA A100 SXM4 / PCIe** | `sm_80` / 108 | `185.5–193.0 TH/s @ 234–252 W` | **In-SMEM `b8a3` Tensor Engine** | `0.766–0.793 TH/W` | — | **`193.0 TH/s`** |
| **GeForce RTX 4080 SUPER / 4080** | `sm_89` / 80–76 | `190.1–197.9 TH/s @ 269–296 W` | — | `0.708 TH/W` | — | **`197.9 TH/s`** |
| **GeForce RTX 4070 Ti SUPER** | `sm_89` / 66 | `167.1 TH/s @ 257 W` | **`136.0 TH/s @ 137 W`** | **`0.992 TH/W`** | **`-46.7%`** | **`174.1 TH/s` (`+4.2%`)** |
| **GeForce RTX 5070** | `sm_120a` / 48 | `142.0 TH/s @ 228 W` | **`118.7 TH/s @ 105 W`** | **`1.135 TH/W`** | **`-54.0%`** | **`148.4 TH/s` (`+4.5%`)** |
| **GeForce RTX 3090 / 3080 Ti** | `sm_86` / 82–80 | `117.2–132.8 TH/s @ 245–349 W` | **`111.5 TH/s @ 156 W`** | **`0.714 TH/W`** | **`-53.0%`** | **`135.2 TH/s`** |
| **GeForce RTX 3080** | `sm_86` / 68 | `112.1 TH/s @ 301 W` | **`93.4 TH/s @ 143 W`** | **`0.655 TH/W`** | **`-55.3%`** | **`121.5 TH/s` (`+10.6%`)** |
| **GeForce RTX 5060 Ti / 5060** | `sm_120a` / 36–30 | `82.4–101.2 TH/s @ 136–141 W` | **`81.7 TH/s @ 65.8 W`** | **`1.360 TH/W`** | **`-61.0%`** | **`110.0 TH/s` (`+11.6%`)** |
| **GeForce RTX 3070 Ti / 3070** | `sm_86` / 48–46 | `79.6–85.7 TH/s @ 219–263 W` | **`53.8 TH/s @ 66.8 W`** | **`0.827 TH/W`** | **`-69.6%`** | **`86.3 TH/s` (`+9.7%`)** |
| **GeForce RTX 3060 Ti / 3060** | `sm_86` / 38–28 | `49.1–63.2 TH/s @ 162–170 W` | **`37.2 TH/s @ 53.0 W`** | **`0.702 TH/W`** | **`-67.3%`** | **`53.9–63.7 TH/s` (`+9.8%`)** |

## Quick Start

### Web Configurator

Select your pool region, TLS preference, and Auto-Tune or manual clock preset on [powcoins.ai/xenith](https://powcoins.ai/xenith) to generate a one-line Linux installer command, Official Docker / Cloud GPU template, or HiveOS Flight Sheet.

### Official Docker & Cloud GPU Rental (Vast.ai / RunPod / Clore)

Run directly on any NVIDIA Container Toolkit host or GPU cloud instance (`B200` / `H200` / `H100` / `RTX 5090` / `RTX 4090`):

```sh
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  -e AUTO_TUNE='1' \
  -e TUNE_MODE='efficiency' \
  -e TEMP_TARGET='83' \
  -e MEM_TEMP_TARGET='95' \
  ghcr.io/aicoder-xx/xenith:1.1.1
```

One-click cloud marketplace templates: [Vast.ai JSON](./docker/templates/vastai-template.json) · [RunPod JSON](./docker/templates/runpod-template.json) · [Clore.ai JSON](./docker/templates/clore-template.json)

### Linux System Service (`systemd`)

Replace `<YOUR_PRL_WALLET>` with your public Pearl payout address and `rig01` with your worker name. The installer verifies the archive SHA-256, writes `/etc/xenith/config.json` (`0600`), and starts `xenith.service`:

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443' \
  --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' \
  --mclock 810 --auto-tune
```

Common Auto-Tune modes:

```sh
# 1) Maximum Efficiency (-45%~52% power on RTX 5080 @ 162-186 W, up to 1.186 TH/W)
sudo /opt/xenith/bin/xenith --url 'tls://hk.pool.peryn.ai:3443' --user '<YOUR_PRL_WALLET>' --worker 'rig01' --auto-tune --tune-mode efficiency

# 2) Multi-GPU Breaker / Power-Strip Cap (KKT optimal allocation across 6x GPUs under 1560 W)
sudo /opt/xenith/bin/xenith --url 'tls://hk.pool.peryn.ai:3443' --user '<YOUR_PRL_WALLET>' --worker 'rig01' --auto-tune --tune-mode cap --rig-power-cap 1560 --temp-target 83 --mem-temp-target 95

# 3) Net Daily Profit Maximization (electricity per kWh & daily revenue per TH/s in same currency)
sudo /opt/xenith/bin/xenith --url 'tls://hk.pool.peryn.ai:3443' --user '<YOUR_PRL_WALLET>' --worker 'rig01' --auto-tune --tune-mode profit --elec-price 0.08 --revenue-per-th-day 0.09
```

### Direct Command-Line Execution & CLI Options

```sh
sudo bash ./install.sh --archive ./xenith-1.1.1-linux-x86_64.tar.zst
sudo /opt/xenith/bin/xenith --algo pearlhash \
  --url 'tls://hk.pool.peryn.ai:3443' --url 'singapore.pool.peryn.ai:3333' \
  --user '<YOUR_PRL_WALLET>' --worker 'rig01' --pass 'x' --auto-tune
```

| Option | Purpose |
| --- | --- |
| `--algo pearlhash` | Select the PearlHash algorithm. |
| `--url` | Primary pool URL; repeat in priority order for failover pools (`tls://` enables TLS). |
| `--user` / `--worker` / `--pass` | Public Pearl payout address, worker name, and pool password (typically `x`). |
| `--auto-tune` | Enable online per-GPU silicon calibration, `/etc/xenith/autotune.json` caching, and 24/7 thermal/fault self-healing. |
| `--re-tune` | Ignore cached Auto-Tune curves and recalibrate live. |
| `--tune-mode` | Auto-Tune objective: `efficiency` (default), `cap` (requires `--rig-power-cap`), or `profit`. |
| `--rig-power-cap` | Total rig GPU power budget in Watts for KKT cross-card optimization. |
| `--temp-target` / `--mem-temp-target` | Per-GPU core (`°C`, default `83`) and GDDR6X/GDDR7 VRAM (`°C`, default `95`) thermal ceilings. |
| `--elec-price` / `--revenue-per-th-day` | Electricity cost per kWh and daily revenue per TH/s for `--tune-mode profit`. |
| `--mclock` / `--cclock` | Lock memory or core clock in MHz (`810` recommended on RTX 50; `405` optional on supported RTX 30/40/CMP). |
| `--coff` / `--moff` | Core and memory clock offsets in MHz (single value or comma-separated list; `*` skips a slot). |
| `--pl` / `--oc-delay` | Board power limit in Watts and optional post-startup delay in seconds before applying clocks/power. |
| `--reset-oc` | Restore clocks, offsets, and power limits to saved or driver defaults and exit. |
| `--api-control` | Enable Bearer-authenticated live policy updates (`POST /v1/autotune/recompute`). |
| `--enable-cert-v4` | Enable standby `certificate-v4` (PIP-3 FP8) Stratum hot-switching (`pearl-5080 --fp8-v4-selftest --out /tmp/v4.json` runs the offline self-test). |

### HiveOS Custom Miner

In **Flight Sheets → Custom → Setup Miner Config** (or copy the JSON below via **Flight Sheets → Import from Clipboard**):

| Field | Value |
| --- | --- |
| Miner name | `xenith` |
| Installation URL | `https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1-hiveos.tar.gz` (or GitHub Release URL) |
| Hash algorithm | `pearlhash` |
| Wallet and worker template | `%WAL%.%WORKER_NAME%` |
| Pool URL | `hk.pool.peryn.ai:3333`, `singapore.pool.peryn.ai:3333` (or `tls://hk.pool.peryn.ai:3443`) |
| Pass | `x` |
| Extra config arguments | `--mclock 810 --auto-tune` (or `--auto-tune --tune-mode cap --rig-power-cap 1560`, or manual `--mclock 810 --pl 260 --coff 300`) |

[Download the importable Flight Sheet JSON](./hiveos/pearl.json)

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
        "install_url": "https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1-hiveos.tar.gz",
        "user_config": "--mclock 810"
      },
      "pool_geo": []
    }
  ]
}
```

### Upgrading an Existing Linux Service

Re-run the installer without `--user` to verify the new SHA-256, preserve `/etc/xenith/config.json`, and restart `xenith.service`:

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

## Supported Platforms & Developer Fee

Supports NVIDIA **Blackwell** (`B200 sm_100a`, `RTX 50 / RTX PRO sm_120a`), **Hopper** (`H200 / H100 sm_90a`), **Ada Lovelace** (`RTX 40 / L40S / RTX Ada sm_89`), and **Ampere** (`A100 sm_80`, `RTX 30 / RTX A-series sm_86`) GPUs on `x86_64` Ubuntu 20.04 / 22.04 / 24.04 LTS, HiveOS, and NVIDIA Container Toolkit Docker hosts (`glibc >= 2.31` host; bundled ELF binaries require at most `GLIBC_2.30`).

**0.5% Promotional Launch Fee.** Current promotional developer fee is **0.5%** (standard fee capped at 1.0%; signed configuration updates bounded within 0.25%–1.0%). Pool fees are set separately by each pool.

## Peryn Pool Comparative Benchmarks

Net user hashrate is measured from work credited by Peryn Pool divided by elapsed time, reflecting each miner's developer fee. Net board efficiency divides the same credited work by measured GPU board power (`1 TH/s` = `10^12` multiply-add operations/s).

| GPU | Miner | Dev Fee | Net User Hashrate (TH/s) | Net Board Efficiency (TH/W) |
| --- | --- | --- | --- | --- |
| RTX 5090 | `Xenith` | 0.5% | 443.8 | 0.894 |
| RTX 5090 | `OneZ***Miner 1.8.7` | 1% | 382.2 | 0.764 |
| RTX 5090 | `Pe*kMiner 2.22.3` | 2% | 427.6 | 0.855 |
| RTX 5090 | `B*Miner 100.90` | 2% | 329.9 | 0.660 |
| RTX 4090 | `Xenith` | 0.5% | 365.5 | 0.880 |
| RTX 4090 | `OneZ***Miner 1.8.7` | 1% | 365.5 | 0.813 |
| RTX 4090 | `Pe*kMiner 2.22.3` | 2% | 352.5 | 0.785 |
| RTX 4090 | `B*Miner 100.90` | 2% | 339.4 | 0.755 |
| RTX 5080 | `Xenith` | 0.5% | 227.8 | 0.884 |
| RTX 5080 | `OneZ***Miner 1.8.7` | 1% | 205.7 | 0.800 |
| RTX 5080 | `Pe*kMiner 2.22.1` | 2% | 201.9 | 0.785 |
| RTX 5080 | `B*Miner 100.90` | 2% | 198.9 | 0.771 |

![Net User Hashrate by GPU](./assets/benchmark-hashrate.png)

![Net Board Efficiency by GPU](./assets/benchmark-efficiency.png)

## Pool Connection Endpoints

| Pool | Regional Host | TCP Port | TLS Port | Verified Accepted Shares |
| --- | --- | --- | --- | --- |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.herominers.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | Unconfirmed | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |

## Fleet Management & Reporting Problems

Connect rigs to the [GPU OS](https://powcoins.ai/xenith) agent to monitor fleets on desktop or mobile, switch pools in bulk, tune cards in 3D, and track net profit after electricity in real time.

When reporting an issue, include your OS and kernel version, GPU model(s) and NVIDIA driver version, pool endpoint, `xenith --dry-run` output (if applicable), and the first ~40 lines of `/var/log/xenith/miner.log` (`/var/log/miner/custom/xenith.log` on HiveOS).

## License & Third-Party Notices

Xenith is distributed as a proprietary commercial binary package. See [LICENSE](./LICENSE) and [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md) for usage terms and bundled component notices.
