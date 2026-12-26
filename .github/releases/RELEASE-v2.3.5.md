Multi-coin NVIDIA CUDA GPU miner (**35 PoW GPU coins**, including **Pearl `PRL` / `pearlhash`** and **Bitcoin III `BC3` / `bc3hash`**) for **Linux**, **HiveOS**, **Docker**, and **Windows 10 / 11 (`POWCOINS Desktop 2.3.5`)**.

---

## English Release Notes (`v2.3.5`)

### 1. Major Highlights

* **16 Missing Consumer GPUs Physically Benchmarked on Live Pools (RTX 50 / 40 / 30 / 20 Full Coverage)**: Completed real-hardware Pearl (`PRL`) pool benchmarks across 16 customer-requested GPUs (`RTX 5070`, `RTX 5060 Ti 16GB`, `RTX 5060`, `RTX 4080 SUPER`, `RTX 4080`, `RTX 4070 Ti SUPER`, `RTX 4070 Ti`, `RTX 4070 SUPER`, `RTX 4070`, `RTX 3090`, `RTX 3080 10GB`, `RTX 3080 Ti`, `RTX 3070 Ti`, `RTX 3070`, `RTX 3060 Ti`, and Turing `RTX 2080 Ti`, plus `RTX 4060`), expanding built-in `810 MHz` 3-tier (`quiet` / `balanced` / `turbo`) reference presets to **12 multi-tier SKUs** and **41 GPU matrix entries**.
* **35 GPU PoW Coins (`Bitcoin III / BC3`), Quantus Zero-Spill Kernel & Proxima `5.38 GH/s` Acceleration**:
  * Added **Bitcoin III (`BC3` / `bc3hash`)** as the 35th supported GPU PoW coin across Linux, HiveOS, Docker, and Windows `POWCOINS Desktop 2.3.5`.
  * Shipped a 21-round immediate-constant zero-spill CUDA kernel for **Quantus (`QNT` / `qpow_poseidon2`)** with 32x faster async ZPS scouting & non-blocking initial-job Stratum failover, **`5.38 GH/s`** kernel optimization & persistent scan cache for **Proxima (`PROX`)**, full Windows PIP-3 FP8 (`cert_version=4`) Pearl hot-switch parity, and `danusha v0.2.9` + `kobold v1.2.1` Stratum compatibility upgrades.
* **Decimal-Exact `--dual-factor auto` Pareto Co-Mining Calibration, Tidal Slot-Switch Verification & Multi-GPU Fault Quarantine**:
  * Wired live `--dual-factor auto` (`auto` / ratio / `%`) exact Decimal Pareto auto-calibration across both Linux and Windows live co-mining workers, plus `--benchmark <SEC> --tidal-standby-coin` 3-phase tidal slot-switch verification (`--tidal-mode`) and zero-exit GPU compute pause/resume control.
  * Added per-GPU fault quarantine on multi-card rigs so an isolated bus or Xid fault quarantines only the affected GPU while all healthy cards continue hashing uninterrupted, `40`-character worker names, and Windows `POWCOINS Desktop 2.3.5` stale-vs-rejected share telemetry split (`Acc / Stale / Rej`).

### 2. Verified Real-GPU Pearl (`PRL`) Benchmarks (`v2.3.5`, Net After `0.5%` Fee)

| GPU (Arch) | Profile | Xenith v2.3.5 Net (TH/s) | Board Power (W) | Net Efficiency (TH/W) | Stock / Turbo Net Range (TH/s) |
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

---

## 中文发布说明 (`v2.3.5`)

### 1. 核心升级亮点

* **补全客户反馈缺失的 16 款主力显卡真机矿池实测（RTX 50 / 40 / 30 / 20 全代际覆盖）**：全部上物理真机直连公共矿池稳态实测（`0` 拒绝份额，扣除 `0.5%` 开发者费率后到手净算力），一次性补全 `RTX 5070`、`RTX 5060 Ti 16GB`、`RTX 5060`、`RTX 4080 SUPER`、`RTX 4080`、`RTX 4070 Ti SUPER`、`RTX 4070 Ti`、`RTX 4070 SUPER`、`RTX 4070`、`RTX 3090`、`RTX 3080 10GB`、`RTX 3080 Ti`、`RTX 3070 Ti`、`RTX 3070`、`RTX 3060 Ti` 与图灵架构 `RTX 2080 Ti`（以及 `RTX 4060`）真实算力与功耗回执，内置 `810 MHz` 三档（静音 / 甜点 / 满血）免测直用预设扩充至 **12 款主力型号**、官网收益矩阵覆盖 **41 款显卡**。
* **支持币种扩充至 35 种（全平台新增 `Bitcoin III / BC3`）、Quantus 零溢出与 Proxima `5.38 GH/s` 核函数提速**：
  * 全平台（Linux、HiveOS、Docker 与 Windows `POWCOINS Desktop 2.3.5` 界面）同步新增第 35 种 GPU PoW 矿币 **Bitcoin III（`BC3` / `bc3hash`）**。
  * 上线 **Quantus（`QNT`）** 21 轮立即数零寄存器溢出 CUDA 核函数（配合 32 倍异步探测与无阻塞秒级主备切池）、**Proxima（`PROX`）** `5.38 GH/s` 高吞吐核函数与常驻扫描缓存、Windows 端 Pearl PIP-3 FP8（`cert_version=4`）不断连热切换，并同步适配 `danusha v0.2.9` 与 `kobold v1.2.1` 最新矿池协议。
* **高精度 `--dual-factor auto` 双挖自动配比寻优、潮汐切槽基准验证与多卡单槽故障隔离**：
  * 双端实盘双挖工作进程完整打通 `--dual-factor auto` 十进制帕累托自动配比寻优（主挖算力损耗受控的前提下自动测算最优辅币配额），并支持 `--benchmark <SEC> --tidal-standby-coin` 三阶段潮汐切槽基准验证及零退出算力暂停/恢复控制。
  * 新增多卡矿机单卡异常隔离机制（单张显卡异常仅冻结该卡槽位，其余健康显卡算力不断流）、`40` 字符长矿工名支持，以及 Windows `POWCOINS Desktop 2.3.5` 有效 / 陈旧 / 拒绝份额独立拆分统计。

### 2. 全系物理真卡 Pearl (`PRL`) 实测净算力表（扣除 `0.5%` 费率后到手净值）

| 显卡（架构） | 测试档位 | Xenith v2.3.5 净算力 (TH/s) | 板卡功耗 (W) | 整卡净能效 (TH/W) | 默认档 / 超频档净算力 (TH/s) |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **RTX 5090** (`sm_120`) | `810 MHz` / Peryn `500 W` | **451.9**（Peryn 443.8） | 460 W（496 W） | **0.983**（0.894） | 默认 452.3 / 超频 **479.8** |
| **RTX 5080** (`sm_120`) | `810 MHz`（`260–288 W`） | **246.6**（Peryn 227.8） | 260 W（258 W） | **0.948**（0.884） | 默认 237.4 / 超频 **261.6** |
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
| **RTX 3060 12GB** (`sm_86`) | `810 MHz`（`136 W`） | **54.4** | 136 W | **0.401** | 默认 50.3 / 超频 **56.3** |
| **RTX 2080 Ti** (`sm_75`) | 默认档真卡实测 | **55.0** | 248 W | **0.222** | 默认 **55.0** |

---

### Downloads / 下载地址

| Platform | Package / Image | Size | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-2.3.5-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.5/xenith-2.3.5-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.5/xenith-2.3.5-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.5/xenith-2.3.5-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.5/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 52.7 MiB<br>1010.9 KiB | `724770b1408e3f07581dfd839d4fe2213c46acb9065dda7f01bf8492519867a3`<br>`b571b78a626a773c12d76286f9ba06282ebd14ca75913c780e65f7a23721258f` |
| **HiveOS**<br>Custom Miner | [`xenith-2.3.5.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.5/xenith-2.3.5.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.5/xenith-2.3.5.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.5/xenith-2.3.5.tar.gz.sha256) | 58.4 MiB | `b9117f3e9c099ca98d7b434251c8b77becbb7654b056da0b79116dd5bd410cec` |
| **Windows 10 / 11 (`x64`)**<br>POWCOINS Desktop 2.3.5 | [`POWCOINS-Desktop-2.3.5-win64-setup.exe`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.5/POWCOINS-Desktop-2.3.5-win64-setup.exe) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.5/POWCOINS-Desktop-2.3.5-win64-setup.exe.sha256)<br>Portable ZIP: [`POWCOINS-Desktop-2.3.5-win64-clean.zip`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.5/POWCOINS-Desktop-2.3.5-win64-clean.zip) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.5/POWCOINS-Desktop-2.3.5-win64-clean.zip.sha256) | 233.9 MiB<br>240.8 MiB | `cf6f9cbe8b69947c84fc298cb285c4608339fdd804c43ccfac5de2f3c7bd4640`<br>`a44d1c21dc55309c5b88479014df89c3c5c089fc444d761df115522c18cfc7da` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:2.3.5` · [Cloud Templates](https://github.com/AICoder-xx/xenith/tree/v2.3.5/docker/templates) | — | — |

[Web Configurator & Benchmarks](https://powcoins.ai/xenith) · Partner Pools: [K1Pool](https://k1pool.com/invite/7e95852fa3) · [Kryptex Pool](https://pool.kryptex.com/?ref=f2dbe7c4) · Docs: [English](https://github.com/AICoder-xx/xenith/blob/v2.3.5/README.md) · [简体中文](https://github.com/AICoder-xx/xenith/blob/v2.3.5/docs/README.zh-CN.md) · [繁體中文](https://github.com/AICoder-xx/xenith/blob/v2.3.5/docs/README.zh-TW.md) · [日本語](https://github.com/AICoder-xx/xenith/blob/v2.3.5/docs/README.ja.md) · [한국어](https://github.com/AICoder-xx/xenith/blob/v2.3.5/docs/README.ko.md) · [Full CLI Reference](https://github.com/AICoder-xx/xenith/blob/v2.3.5/docs/PARAMETERS.md)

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

- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.3.5/xenith-2.3.5.tar.gz`
- **Hash algorithm**: `pearlhash` · **Template**: `%WAL%.%WORKER_NAME%` · **Extra args**: *(leave blank to use HiveOS Flight Sheet OC, or add optional `--auto-tune` / custom flags)*

**Docker & Cloud GPUs:**

```bash
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3443' \
  ghcr.io/aicoder-xx/xenith:2.3.5
```
