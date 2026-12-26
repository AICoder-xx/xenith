**English** | [简体中文](./docs/README.zh-CN.md) | [繁體中文](./docs/README.zh-TW.md) | [日本語](./docs/README.ja.md) | [한국어](./docs/README.ko.md)

# Xenith v2.4.1

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

High-efficiency multi-coin NVIDIA CUDA miner supporting **38 PoW GPU coins** (including **Pearl `PRL` / `pearlhash`**) and co-resident dual mining (`--co-coin`) on Linux `x86_64`, HiveOS, Docker, and Windows 10 / 11 (`POWCOINS Desktop 2.4.1`) — built for GeForce RTX 50 / 40 / 30 and B200 / H200 / H100 / A100 GPUs.
Developer fee: **0.5%** on Pearl (`PRL`) and **2.0%** on supported altcoins. **[Web Configurator & Live Benchmarks (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[Latest Releases](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. Downloads

| Platform | Package / Image | Size |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.4.1-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/xenith-2.4.1-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/install.sh) | 56.2 MiB |
| **HiveOS Custom Miner** | [`xenith-2.4.1.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/xenith-2.4.1.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1.tar.gz) | 62.5 MiB |
| **Docker & Cloud GPUs** | `ghcr.io/aicoder-xx/xenith:2.4.1` · [Cloud Templates](./docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.4.1 (`win64`)** installer and portable ZIP on [GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.4.1) & [powcoins.ai/xenith](https://powcoins.ai/xenith). | — |

<details>
<summary>SHA-256 Checksums (v2.4.1)</summary>

```text
0fffdc9b3f1555395d90b0e3954511c12fe3e6f76375961493f30e5f5dfdc19f  xenith-2.4.1-linux-x86_64.tar.zst
8b10929dba94af887ed708b51a57fefcfce7df9aaaabc84daf4d91ac49e98009  xenith-2.4.1.tar.gz
0a334c8a12f553a676027796586dc7f6c77cae3ed5fe2b8118e609ad1595ec89  install.sh
```

Verify with `sha256sum -c SHA256SUMS.txt` ([`SHA256SUMS.txt`](./SHA256SUMS.txt)).

</details>

## 2. Quick Start

**Linux (`systemd` install & 1-line upgrade):**

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s --   --algo pearlhash --pool 'tls://hk.pool.peryn.ai:3443'   --pool 'singapore.pool.peryn.ai:3333' --wallet '<YOUR_PRL_WALLET>' --worker 'rig01' --auto-tune

# Upgrade existing rig (keeps /etc/xenith/config.json):
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

**HiveOS Custom Miner** ([`hiveos/pearl.json`](./hiveos/pearl.json)):
- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1.tar.gz`
- **Hash algorithm**: `pearlhash` · **Miner name**: `xenith`
- **Template**: `%WAL%.%WORKER_NAME%` · **Pool URL**: `hk.pool.peryn.ai:3333`
- **Extra args**: `--auto-tune` (or `--rig-power-cap <W>`)

**Docker & Cloud GPUs** ([Vast.ai](./docker/templates/vastai-template.json) · [RunPod](./docker/templates/runpod-template.json) · [Clore.ai](./docker/templates/clore-template.json)):

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.4.1
```

## 3. Common Options

| Flag | Description |
| :--- | :--- |
| `--pool` | Pool endpoint (repeat in priority order for failover; `tls://` enables TLS). |
| `--wallet` / `--worker` | Pearl payout address and worker name (`--pass` defaults to `x`). |
| `--auto-tune` / `--re-tune` | Per-GPU online tuning (cached in `/etc/xenith/autotune.json`); `--re-tune` recalibrates. |
| `--rig-power-cap <W>` | Whole-rig power budget in watts (allocates watts across mixed GPUs). |
| `--mem-lock` / `--core-lock` / `--core-offset` / `--power-limit` | Lock memory/core clocks (MHz), core offset (MHz), and power limit (W). Requires `sudo`. |
| `--temp-target` / `--mem-temp-target` | Core (`°C`, default `83`) and VRAM (`°C`, default `95`) thermal ceilings. |
| `-x` / `--proxy` | Fail-closed SOCKS5 proxy for Stratum and probes (`socks5://host:1080`, RFC 1929 auth). |

## 4. Benchmarks (RTX 50 / 40 / 30 Empirical Net Hashrate)

Verified single-GPU and fleet net hashrate after `0.5%` developer fee (`1 TH/s` = `10^12` MAC/s; `--mem-lock 810` sweet-spot profile plus stock & turbo ranges from physical Vast / Peryn / fleet receipts):

| GPU (Arch) | Profile | Xenith v2.4.1 Net (TH/s) | Board Power (W) | Net Efficiency (TH/W) | Stock / Turbo Net Range (TH/s) |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **RTX 5090** (`sm_120`) | `810 MHz` / Peryn `500 W` | **451.9** (443.8 Peryn) | 460 W (496 W) | **0.983** (0.894) | 452.3 stock / **479.8** turbo |
| **RTX 5080** (`sm_120`) | `810 MHz` (`260–288 W`) | **246.6** (227.8 Peryn) | 260 W (258 W) | **0.948** (0.884) | 237.4 stock / **261.6** turbo |
| **RTX 5070 Ti** (`sm_120`) | `810 MHz` (`250 W`) | **211.1** | 250 W | **0.844** | 198.8 stock / **214.3** turbo |
| **RTX 5070** (`sm_120`) | Stock Verified | **136.8** | 180 W | **0.759** | **136.8** stock |
| **RTX 5060 Ti 16GB** (`sm_120`) | `810 MHz` (`150 W`) | **109.6** | 142 W | **0.770** | 100.9 stock / **111.6** turbo |
| **RTX 5060** (`sm_120`) | `810 MHz` (`123 W`) | **85.7** | 113 W | **0.756** | 79.3 stock / **88.4** turbo |
| **RTX 4090** (`sm_89`) | `810 MHz` (`360 W`) | **345.8** | 359 W | **0.963** | 340.4 stock / **369.9** turbo |
| **RTX 4080 SUPER** (`sm_89`) | Stock Verified | **223.9** | 296 W | **0.756** | **223.9** stock |
| **RTX 4080** (`sm_89`) | Stock Verified | **210.1** | 269 W | **0.781** | **210.1** stock |
| **RTX 4070 Ti SUPER** (`sm_89`) | Stock Verified | **185.8** | 282 W | **0.658** | **185.8** stock |
| **RTX 4070 Ti** (`sm_89`) | Stock Verified | **166.7** | 260 W | **0.641** | **166.7** stock |
| **RTX 4070 SUPER** (`sm_89`) | Stock Verified | **153.0** | 220 W | **0.697** | **153.0** stock |
| **RTX 4070** (`sm_89`) | Stock Verified | **126.1** | 180 W | **0.700** | **126.1** stock |
| **RTX 4060 Ti** (`sm_89`) | `810 MHz` (`132 W`) | **101.3** | 132 W | **0.769** | 96.6 stock / **104.3** turbo |
| **RTX 3090** (`sm_86`) | Stock Verified | **146.0** | 348 W | **0.419** | **146.0** stock |
| **RTX 3080 10GB** (`sm_86`) | Stock Verified | **133.3** | 378 W | **0.352** | **133.3** stock |
| **RTX 3080 Ti** (`sm_86`) | `260 W` Host Cap | **121.7** | 259 W | **0.471** | **121.7** (`260 W` cap) |
| **RTX 3070 Ti** (`sm_86`) | Stock Verified | **97.6** | 308 W | **0.317** | **97.6** stock |
| **RTX 3070** (`sm_86`) | `810 MHz` (`192 W`) | **86.7** | 191 W | **0.454** | 84.2 stock / **94.6** turbo |
| **RTX 3060 Ti** (`sm_86`) | Stock Verified | **67.8** | 187 W | **0.363** | **67.8** stock |
| **RTX 3060 12GB** (`sm_86`) | `810 MHz` (`136 W`) | **54.4** | 136 W | **0.401** | 50.3 stock / **56.3** turbo |
| **RTX 2080 Ti** (`sm_75`) | Stock Verified | **55.0** | 248 W | **0.222** | **55.0** stock |

![Net User Hashrate by GPU](./docs/assets/benchmark-hashrate.png)

![Net Board Efficiency by GPU](./docs/assets/benchmark-efficiency.png)

Full 41-GPU reference benchmarks and live pool presets: **[powcoins.ai/xenith](https://powcoins.ai/xenith)**.

## 5. Changelog (v2.4.1)

- **Critical Linux / HiveOS Startup Hotfix, Multi-Coin Worker Hardening, DoH Failover & POWCOINS Desktop 2.4.1 (`v2.4.1`)**: Fixed a `v2.4.0` Linux / HiveOS packaging regression where bundled stdlib `asyncio` was stripped on launch (`ModuleNotFoundError`), and welded packaged CLI/proxy/multi-coin dry-run smoke checks directly into build and release shell verification. Fixed live-worker crashes on **Tenrai (`TRAI`)**, **QUBIQOIN (`QBQ`)**, and **PowMachina (`POWM`)**, added **Quantus (`QNT`)** CUDA 12.3+ conditional graph gating & malformed-job resilience, hardened LAN Stratum proxy SSRF & DNS-over-HTTPS (`DoH`) routing, wired `--doh auto|on` into regional latency ranking & pool failover, added `pps:` / `+nock` merged Pearl wallet parity, `--power-profile perf-watt` (RTX 5090 1800 MHz), Blackwell `405 -> 810 MHz` fallback guard, exact `0 MHz` clock-offset reset readback, full `v2.4` CLI parity in `install.sh`, 38-coin alert/log wallet redaction, and synced **POWCOINS Desktop 2.4.1**.
- **38 GPU PoW Coins (`TRAI` / `QBQ` / `POWM`), Multi-Vendor AMD / Intel, LAN Proxy, Pearl `B02+` / V4 FP8 & POWCOINS Desktop 2.4.0 Command Center (`v2.4.0`)**: Expanded GPU support to **38 coins** with **Tenrai (`TRAI`)**, **QUBIQOIN (`QBQ`)**, and **PowMachina (`POWM` `0.8268 MH/s`)**, ported ForgeMiner v2.3.0 host features (`--cclk-mode`, `--dag-reset-mclock`, Tenrai TLS pools, NEB aliases), added native **AMD Radeon (ROCm HIP / OpenCL)** & **Intel Arc (OpenCL)** backends and a bundled asyncio LAN Stratum/TLS proxy. Accelerated **Nebius (`NEB` / `neb_v2`)** screening by **+36.8%** with **0 B register spill across all 7 CUDA architectures (429 native kernels)**, rebuilt Turing RTX 20 & unlocked CMP 30HX–170HX kernels, shipped H100 / B200 / GB10 & 4-arch Pearl V4 FP8 native/dual-mode kernels (verified live on RTX 4080 Laptop), and rolled out Pearl `B02+` persistent-SMEM + single-stream scheduling (**RTX 5080** `244.5 TH/s` net @ `288 W` / `261.2 TH/s` turbo at `3.4 W` lower draw; **RTX 3060** `54.6 TH/s` net @ `135 W` / `57.0 TH/s` turbo, `+0.79%` efficiency). Added `405 MHz` VRAM guard, dual-rail undervolt probing, isolated per-GPU clock rollback, and Windows **POWCOINS Desktop 2.4.0** LAN fleet monitoring, 4-point fan curve editor, 1-click pool latency ranking, read-only wallet balance lookup, 5 UI languages, 3-tier `810 MHz` presets, Pareto auto dual-mining, and gaming/AI yield.
- **Full RTX 50 / 40 / 30 / 20 Empirical Pearl Benchmark Expansion, 38 GPU PoW Coins (`BC3`), Quantus Zero-Spill & Proxima `5.38 GH/s` Kernels (`v2.3.5`)**: Added 16 newly verified physical GPU Pearl (`PRL`) benchmark profiles and `12` built-in 3-tier (`quiet` / `balanced` / `turbo`) `810 MHz` presets (**RTX 5070** `136.8 TH/s` @ `180 W`, **RTX 5060 Ti 16GB** `109.6 TH/s` @ `142 W`, **RTX 5060** `85.7 TH/s` @ `113 W`, **RTX 4080 SUPER** `223.9 TH/s` @ `296 W`, **RTX 4080** `210.1 TH/s` @ `269 W`, **RTX 4070 Ti SUPER** `185.8 TH/s` @ `282 W`, **RTX 4070 Ti** `166.7 TH/s` @ `260 W`, **RTX 4070 SUPER** `153.0 TH/s` @ `220 W`, **RTX 4070** `126.1 TH/s` @ `180 W`, **RTX 3090** `146.0 TH/s` @ `348 W`, **RTX 3080** `133.3 TH/s` @ `378 W`, **RTX 3080 Ti** `121.7 TH/s` @ `259 W`, **RTX 3070 Ti** `97.6 TH/s` @ `308 W`, **RTX 3070** `86.7 TH/s` @ `191 W`, **RTX 3060 Ti** `67.8 TH/s` @ `187 W`, **RTX 2080 Ti** `55.0 TH/s` @ `248 W`). Added **Bitcoin III (`BC3` / `bc3hash`)** as the 35th GPU PoW coin across Linux & Windows Desktop, a 21-round zero-spill **Quantus (`QNT`)** Poseidon2 kernel with 32x faster async ZPS scouting & non-blocking pool failover, **`5.38 GH/s` Proxima (`PROX`)** kernel, Pearl PIP-3 FP8 (`cert_version=4`) hot-switch parity on Windows, `danusha v0.2.9` & `kobold v1.2.1` Stratum upgrades, Decimal-exact `--dual-factor auto` Pareto co-mining calibration & 3-phase `--benchmark <SEC> --tidal-standby-coin` tidal slot-switch verification, per-GPU multi-card fault quarantine, `40`-character worker names, and Windows `POWCOINS Desktop 2.4.0` stale-vs-rejected share split (`Acc / Stale / Rej`).
- **RTX 30 & 40 Series Pearl Kernel Pipeline Bug Fix (`+10%..+14%` Net Hashrate) & Native Diskless Fleet Support (`v2.3.4`)**: Fixed an `sm_86`/`sm_89` CUDA kernel pipeline scheduling bug that previously under-fed Tensor Cores and caused abnormally low board power draw on RTX 30/40 GPUs (restoring `98.9%–99.6%` dense physical ceiling utilization: **RTX 4090** `345.8 TH/s` net @ `359 W` `810 MHz` / `369.9 TH/s` net turbo; **RTX 4060 Ti** `96.6 TH/s` stock / `101.3 TH/s` @ `132 W` / `104.3 TH/s` turbo; **RTX 3060 12GB** `50.3 TH/s` stock / `54.4 TH/s` @ `136 W` / `56.3 TH/s` turbo after `0.5%` fee) while cutting locked-clock dynamic power on RTX 50 GPUs. Added Linux `--tune-profile-url` per-MAC HTTP/HTTPS curve pull/push, `--tune-model-fallback`, `--export-oc-config`, read-only NFS compatibility, Windows diskless read-only game-disk template seeding with `{HOST}`/`{MAC}` worker expansion and model-name OC lookup, custom Stratum proxy `--pool-format` `wallet.worker` pass-through, and Windows `zstd` share verification + live `--compute-quota` slider throttling.
- **Parano1d (`NOID` / Poseidon2b) `+3.39%` Kernel Optimization & Epic Cash (`EPIC`) Stratum Upgrade**: Higher Poseidon2b GPU throughput across RTX 50/40/30 and Hopper/Blackwell GPUs, full upstream `EpicCash/epic` Stratum compatibility (`pre_pow` hashing, 63-bit multi-GPU nonce partitions, `Epicbox` `address@domain#worker` logins, idle `keepalive`), hardened host-device share integrity, and `4096`-character post-quantum wallet validation.
- **Interactive Zero-CDN Web Console (`--ui-console`) & Power Profiles (`--power-profile quiet|balanced|turbo`)**: Built-in `:4068/dashboard` telemetry & live hardware tuning console (`--live-apply`) plus one-shot `--re-tune` / `--profit-scan` digest caching (`--bypass-tune-cache` to override).
- **Net-Profit Clock & Voltage Scanner (`--profit-scan [fast|deep]`, `--apply-scan`)**: Crash-resumable grid search ranking operating points by net electricity-adjusted profit with periodic re-evaluation (`--reprice-interval`).
- **Precision Clock, Thermal Fan-Curve & Rail-Topology Tuning**: Native NVML locked-clock, V/F offset, power, and hysteresis thermal fan-curve control (`--core-lock`, `--core-offset`, `--mem-lock`, `--power-limit`, `--thermal-fan 60C@25-75`, `--fan-response`), rail-topology validation (`--core-mv`, `--undervolt-seek`, `--fabric-scale`, `--fabric-floor-mv`, `--fabric-cap-mhz`, `--sram-floor-mv`, gracefully reporting `driver_locked` on PMU-locked Linux drivers), and `--fault-trace` crash forensics.
- **Desktop Co-Existence & Regional TLS Failover**: Automatic desktop/3D workload yield (`--desktop-yield`, `--compute-quota`, `--vram-cap`, `--hold-mem-lock`), latency-ranked regional failover (`--region-rtt-rank`, `--primary-hold-sec`), and SPKI public-key pinning (`--cert-pin-first`, `--cert-pubkey-sha256`).
- **38 GPU PoW Coins, Co-Mining (`--co-coin`) & POWCOINS Desktop 2.3.5 (`win64`)**: Full 38-coin CUDA kernel suite (0.5% developer fee on Pearl `PRL`, 2.0% on supported altcoins) with seamless backward compatibility for existing `/etc/xenith/config.json`, `autotune.json`, and `v2.0.x` CLI scripts; see [docs/PARAMETERS.md](./docs/PARAMETERS.md).

## 6. Support & License

- **Runtime**: Self-contained Linux `x86_64` (`glibc >= 2.30`) — no Python, `zstd`, or CUDA Toolkit required.
- **Bug Reports**: Attach OS/kernel, GPU & driver version, pool URL, and the first ~40 lines of `/var/log/xenith/miner.log` (`/var/log/miner/custom/xenith.log` on HiveOS).
- **License**: Proprietary binary release — see [LICENSE](./LICENSE) and [THIRD_PARTY_NOTICES.md](./docs/THIRD_PARTY_NOTICES.md).
