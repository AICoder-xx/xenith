Multi-coin GPU miner (**38 PoW GPU coins**, including **Pearl `PRL` / `pearlhash`**, **Tenrai `TRAI`**, **QUBIQOIN `QBQ`**, **PowMachina `POWM`**, **Bitcoin III `BC3`**, and **Nember `NEMB`**) for **Linux**, **HiveOS**, **Docker**, and **Windows 10 / 11 (`POWCOINS Desktop 2.4.0`)** with NVIDIA CUDA plus cross-vendor AMD Radeon (HIP / OpenCL) and Intel Arc (OpenCL) backends.

---

## English Release Notes (`v2.4.0`)

### 1. Major Highlights

* **38 GPU PoW Coins, ForgeMiner v2.3.0 Host Parity, Multi-Vendor AMD / Intel & LAN Stratum Proxy**:
  * Expanded full-platform GPU PoW support from 35 to **38 coins**, adding **Tenrai (`TRAI` / `tenq`)**, **QUBIQOIN (`QBQ` / `kryptohash`)**, and **PowMachina (`POWM` / `powm`)** alongside **Bitcoin III (`BC3`)** and **Nember (`NEMB`)**.
  * Ported ForgeMiner v2.3.0 host-side features including Tenrai TLS pool presets, NEB legacy aliases, `--cclk-mode`, and `--dag-reset-mclock`.
  * Added native **AMD Radeon** (`ROCm HIP` & `OpenCL`, RDNA 2/3/4 & CDNA 3) and **Intel Arc** (`Xe-HPG` / `Xe2` OpenCL) cross-vendor GPU backends with hardware temperature/power telemetry, plus a clean-room asyncio LAN Stratum/TLS aggregator proxy for multi-rig farms.
* **Pearl `B02+` Kernel Acceleration, Turing RTX 20 / CMP 30HX–170HX Unlock & Four-Architecture Pearl V4 FP8**:
  * Rolled out persistent-SMEM scheduling, de-bursted `sm_86`/`sm_89` SASS, and the ChaseV2 single-scan-stream pipeline: verified physical net hashrate reaches **244.5 TH/s @ 288 W** on **RTX 5080** (turbo **261.2 TH/s** at **3.4 W** lower board power) and **54.6 TH/s @ 135 W** on **RTX 3060 12GB** (turbo **57.0 TH/s**, **+0.79%** net efficiency).
  * Rebuilt Turing **RTX 20-series** (`sm_75`) and unlocked **CMP 30HX / 40HX / 50HX / 170HX** kernels, shipped **H100 / B200 / GB10** datacenter kernels, and landed four-architecture **Pearl V4 FP8** (`QMMA.SF` / `WGMMA` / `tcgen05` / 2-CTA) native plus 100% bit-exact 3-IMMA / dual-mode kernels verified live on **RTX 4080 Laptop** (`0 B` spill).
* **Altcoin Speedups (`NEB v2 +36.8%`, `POWM 0.8268 MH/s`), 7-Arch Zero-Spill & Precision OC Guardrails**:
  * Accelerated **Nebius (`NEB` / `neb_v2`)** screening throughput by **+36.8%** (warp-ring `screen_fast` + 8-CTA `K=16` fused miner) while achieving **0 B register spill across all 7 CUDA architectures (429 native kernels)**.
  * Boosted **PowMachina (`POWM`)** throughput to **0.8268 MH/s** (`0.4723 MH/GHz`) via `cp.async` MLP-16 and a Tier-1 L1 compact-record engine.
  * Added `405 MHz` memory-clock protection, dual-rail undervolt probing, isolated per-GPU clock rollback, and accurate multi-GPU total wattage reporting.
* **POWCOINS Desktop 2.4.0 Fleet Command Center & Five-Language UI**:
  * Windows Desktop adds a LAN multi-rig fleet command center (`:4068` aggregation), an interactive 4-point visual fan curve editor, 1-click pool latency ranking, read-only wallet balance lookup, AMD & Intel GPU detection, 5 UI languages (`ZH-CN` / `ZH-TW` / `EN` / `JA` / `KO`), 3-tier `810 MHz` OC presets, automatic Pareto dual-mining calibration, and automatic pause/resume yield for gaming & AI workloads.
* **Lowest `0.5%` Pearl Fee & Lossless Upgrades**: Maintains the **0.5%** developer fee on Pearl (`PRL`) and **2.0%** on supported altcoins, with 100% lossless in-place upgrades across Linux, HiveOS, Docker, and Windows Desktop.

### 2. Verified Real-GPU Pearl (`PRL`) Benchmarks (Net After `0.5%` Fee)

| GPU (Arch) | Profile | Xenith Net (TH/s) | Board Power (W) | Net Efficiency (TH/W) | Stock / Turbo Net Range (TH/s) |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **RTX 5090** (`sm_120`) | `810 MHz` / Peryn `500 W` | **451.9** (443.8 Peryn) | 460 W (496 W) | **0.983** (0.894) | 452.3 stock / **479.8** turbo |
| **RTX 5080** (`sm_120`) | `810 MHz` (`260–288 W`) | **246.6** (`244.5` B02+ @ `288 W`) | 260 W (`288 W`) | **0.948** (`0.849`) | 237.4 stock / **261.2–261.6** turbo |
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
| **RTX 3060 12GB** (`sm_86`) | `810 MHz` (`135–136 W`) | **54.6** (B02+) | 135 W | **0.404** | 50.3 stock / **57.0** turbo |
| **RTX 2080 Ti** (`sm_75`) | Stock Verified | **55.0** | 248 W | **0.222** | **55.0** stock |

---

## 中文发布说明 (`v2.4.0`)

### 1. 核心升级亮点

* **全平台扩充至 38 种 GPU 矿币、ForgeMiner v2.3.0 宿主参数对齐、AMD / Intel 跨厂商后端与局域网中转代理**：
  * 全平台（Linux、HiveOS、Docker 与 Windows `POWCOINS Desktop 2.4.0`）同步上线 **Tenrai（`TRAI` / `tenq`）**、**QUBIQOIN（`QBQ` / `kryptohash`）** 与 **PowMachina（`POWM` / `powm`）** 三大新币种（连同 **Bitcoin III `BC3`** 与 **Nember `NEMB`**，GPU 支持总数扩充至 **38 种**）。
  * 完整对齐 ForgeMiner v2.3.0 宿主特性：内置 Tenrai TLS 矿池预设、NEB 历史别名兼容，以及 `--cclk-mode` 与 `--dag-reset-mclock` 显存/核心调度参数。
  * 新增 **AMD Radeon**（`ROCm HIP` 与 `OpenCL`，覆盖 RDNA 2/3/4 与 CDNA 3）及 **Intel Arc**（`Xe-HPG` / `Xe2` OpenCL）跨厂商后端与温度功耗遥测，并同步内置开源局域网 Stratum/TLS 中转代理方便多机房统一汇聚连接。
* **Pearl `B02+` 内核专项提速、20 系 / 矿卡解封与四代 Pearl V4 FP8 核心**：
  * 实装全新显存常驻调度、`sm_86`/`sm_89` 去突发 SASS 排布与 ChaseV2 单流追赶流水线：**RTX 5080** 真机实测净算力达 **244.5 TH/s @ 288 W**（满载 **261.2 TH/s**，同频功耗再降 **3.4 W**），**RTX 3060 12GB** 实测净算力达 **54.6 TH/s @ 135 W**（满载 **57.0 TH/s**，净能效提升 **+0.79%**）。
  * 重构图灵 **RTX 20 系**（`sm_75`）与破解 **CMP 30HX / 40HX / 50HX / 170HX** 专用核心，补齐 **H100 / B200 / GB10** 数据中心核心，并完整落地四代架构 **Pearl V4 FP8**（`QMMA.SF` / `WGMMA` / `tcgen05` / 2-CTA）原生核心与 **RTX 4080 Laptop** 真机验证 `100%` 比特精确 3-IMMA / 双模核心（`0 B` 溢出）。
* **多币种算力跃升（`NEB v2 +36.8%`、`POWM 0.8268 MH/s`）、全七代架构零溢出与精细超频护栏**：
  * **Nebius（`NEB` / `neb_v2`）** 筛查核函数实测提速 **+36.8%**，并达成 **429 个原生 CUDA 内核全七代架构 0 B 寄存器溢出**。
  * **PowMachina（`POWM`）** 吞吐突破 **0.8268 MH/s**（单频 `0.4723 MH/GHz`）。
  * 新增 `405 MHz` 显存锁频保护、双轨降压探针、单卡超频独立回退与多卡真实总功耗校准。
* **POWCOINS Desktop 2.4.0 矿场指挥舱与五语种界面**：
  * Win 桌面版上线局域网多机舰队聚合面板（`:4068` 聚合）、四点可视化风扇曲线编辑、矿池一键测速择优、只读钱包余额查询、AMD 与 Intel 显卡识别、简繁英日韩五语种界面、三档 `810 MHz` 超频预设直选、帕累托自动双挖配比以及游戏与 AI 软件自动暂停让渡。
* **全网最低 `0.5%` 珍珠费率与无损升级**：Pearl（`PRL`）维持 **0.5%** 开发者费率（其余已支持小币种 **2.0%**），Linux、HiveOS、Docker 与 Win 桌面版覆盖升级 `100%` 无损保留原有钱包、矿池与调优配置。

### 2. 全系物理真卡 Pearl (`PRL`) 实测净算力表（扣除 `0.5%` 费率后到手净值）

| 显卡（架构） | 测试档位 | Xenith 净算力 (TH/s) | 板卡功耗 (W) | 整卡净能效 (TH/W) | 默认档 / 超频档净算力 (TH/s) |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **RTX 5090** (`sm_120`) | `810 MHz` / Peryn `500 W` | **451.9**（Peryn 443.8） | 460 W（496 W） | **0.983**（0.894） | 默认 452.3 / 超频 **479.8** |
| **RTX 5080** (`sm_120`) | `810 MHz`（`260–288 W`） | **246.6**（B02+ `244.5` @ `288 W`） | 260 W（`288 W`） | **0.948**（`0.849`） | 默认 237.4 / 超频 **261.2–261.6** |
| **RTX 5070 Ti** (`sm_120`) | `810 MHz`（`250 W`） | **211.1** | 250 W | **0.844** | 默认 198.8 / 超频 **214.3** |
| **RTX 5070** (`sm_120`) | 默认档真卡实测 | **136.8** | 180 W | **0.759** | 默认 **136.8** |
| **RTX 5060 Ti 16GB** (`sm_120`) | `810 MHz`（`150 W`） | **109.6** | 142 W | **0.770** | 默认 100.9 / 超频 **111.6** |
| **RTX 5060** (`sm_120`) | `810 MHz`（`123 W`） | **85.7** | 113 W | **0.756** | 默认 79.3 / 超频 **88.4** |
| **RTX 4090** (`sm_89`) | `810 MHz`（`360 W`） | **345.8** | 359 W | **0.963** | 默认 340.4 / 超频 **369.9** |
| **RTX 4080 SUPER** (`sm_89`) | 默认档真卡实测 | **223.9** | 296 W | **0.756** | 默认 **223.9** |
| **RTX 4080** (`sm_89`) | 默认档真卡实测 | **210.1** | 269 W | **0.781** | 默认 **210.1** |
| **RTX 4070 Ti SUPER** (`sm_89`) | 默认档真卡实测 | **185.8** | 282 W | **0.658** | 默认 **185.8** |
| **RTX 4070 Ti** (`sm_89`) | 默认档真卡实测 | **166.7** | 260 W | **0.641** | 默认 **166.7** |
| **RTX 4070 SUPER** (`sm_89`) | 默认档真卡实测 | **153.0** | 220 W | **0.697** | 默认 **153.0** |
| **RTX 4070** (`sm_89`) | 默认档真卡实测 | **126.1** | 180 W | **0.700** | 默认 **126.1** |
| **RTX 4060 Ti** (`sm_89`) | `810 MHz`（`132 W`） | **101.3** | 132 W | **0.769** | 默认 96.6 / 超频 **104.3** |
| **RTX 3090** (`sm_86`) | 默认档真卡实测 | **146.0** | 348 W | **0.419** | 默认 **146.0** |
| **RTX 3080 10GB** (`sm_86`) | 默认档真卡实测 | **133.3** | 378 W | **0.352** | 默认 **133.3** |
| **RTX 3080 Ti** (`sm_86`) | `260 W` 限功实测 | **121.7** | 259 W | **0.471** | `260 W` 限功 **121.7** |
| **RTX 3070 Ti** (`sm_86`) | 默认档真卡实测 | **97.6** | 308 W | **0.317** | 默认 **97.6** |
| **RTX 3070** (`sm_86`) | `810 MHz`（`192 W`） | **86.7** | 191 W | **0.454** | 默认 84.2 / 超频 **94.6** |
| **RTX 3060 Ti** (`sm_86`) | 默认档真卡实测 | **67.8** | 187 W | **0.363** | 默认 **67.8** |
| **RTX 3060 12GB** (`sm_86`) | `810 MHz`（`135–136 W`） | **54.6**（B02+） | 135 W | **0.404** | 默认 50.3 / 超频 **57.0** |
| **RTX 2080 Ti** (`sm_75`) | 默认档真卡实测 | **55.0** | 248 W | **0.222** | 默认 **55.0** |

---

### Downloads / 下载地址

| Platform | Package / Image | Size | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-2.4.0-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.0/xenith-2.4.0-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.4.0/xenith-2.4.0-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.0/xenith-2.4.0-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.0/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 55.8 MiB<br>1010.9 KiB | `c87f6c8fc797133dac1b81e9f2493c1321529c6c5641967d5434f12f0a113aba`<br>`daea1a5fe36650a1fa482f6562935692da2f67af1f998d32631ecd00018773d9` |
| **HiveOS**<br>Custom Miner | [`xenith-2.4.0.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.0/xenith-2.4.0.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.4.0/xenith-2.4.0.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.0/xenith-2.4.0.tar.gz.sha256) | 62.1 MiB | `84417749bbdc94e1b213ee83dbc332ac057158d45afdc0b590c3e577d1a84c56` |
| **Windows 10 / 11 (`x64`)**<br>POWCOINS Desktop 2.4.0 | [`POWCOINS-Desktop-2.4.0-win64-setup.exe`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.0/POWCOINS-Desktop-2.4.0-win64-setup.exe) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.0/POWCOINS-Desktop-2.4.0-win64-setup.exe.sha256)<br>Portable ZIP: [`POWCOINS-Desktop-2.4.0-win64-clean.zip`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.0/POWCOINS-Desktop-2.4.0-win64-clean.zip) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.0/POWCOINS-Desktop-2.4.0-win64-clean.zip.sha256) | 239.7 MiB<br>247.0 MiB | `62b76c052952556c8baf434ef4d6ccd169439d313ee3e9eeac4623a9f5e102bc`<br>`27916df32b330c82ef111b18a8fba03883fdbf2da870be5d0d9ebd927cc6c496` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:2.4.0` · [Cloud Templates](https://github.com/AICoder-xx/xenith/tree/v2.4.0/docker/templates) | — | — |

[Web Configurator & Benchmarks](https://powcoins.ai/xenith) · Partner Pools: [K1Pool](https://k1pool.com/invite/7e95852fa3) · [Kryptex Pool](https://pool.kryptex.com/?ref=f2dbe7c4) · Docs: [English](https://github.com/AICoder-xx/xenith/blob/v2.4.0/README.md) · [简体中文](https://github.com/AICoder-xx/xenith/blob/v2.4.0/docs/README.zh-CN.md) · [繁體中文](https://github.com/AICoder-xx/xenith/blob/v2.4.0/docs/README.zh-TW.md) · [日本語](https://github.com/AICoder-xx/xenith/blob/v2.4.0/docs/README.ja.md) · [한국어](https://github.com/AICoder-xx/xenith/blob/v2.4.0/docs/README.ko.md) · [Full CLI Reference](https://github.com/AICoder-xx/xenith/blob/v2.4.0/docs/PARAMETERS.md)

---

### Quick Start / 快速上手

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
```

**HiveOS Custom Miner:**

- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.4.0/xenith-2.4.0.tar.gz`
- **Hash algorithm**: `pearlhash` · **Template**: `%WAL%.%WORKER_NAME%` · **Extra args**: *(leave blank to use HiveOS Flight Sheet OC, or add optional `--auto-tune` / custom flags)*

**Docker & Cloud GPUs:**

```bash
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  ghcr.io/aicoder-xx/xenith:2.4.0
```
