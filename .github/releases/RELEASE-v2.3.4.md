Multi-coin NVIDIA CUDA GPU miner (**34 PoW GPU coins** + **Pearl `PRL` / `pearlhash`**) for **Linux**, **HiveOS**, **Docker**, and **Windows 10 / 11 (`POWCOINS Desktop 2.3.4`)**.

---

## English Release Notes (`v2.3.4`)

### 1. Major Highlights & Root-Cause Fix

* **RTX 30 & 40 Series Kernel Pipeline Bug Fix (`+10% to +14%` Net Hashrate) & RTX 50 Dynamic Power Reduction**: Resolved a CUDA kernel pipeline scheduling bug on Ampere (`sm_86`, RTX 30 series) and Ada (`sm_89`, RTX 40 series) GPUs. In earlier builds, this scheduling defect left Tensor Cores under-fed and caused abnormally low board power draw on RTX 30/40 cards — a pipeline scheduling bug rather than any limitation of Xenith's native engine architecture. With full 128-bit zero-spill Tensor Core utilization restored (**`98.9%–99.6%` of the hardware dense physical throughput ceiling**), RTX 30 & 40 series net pool-side hashrate jumps **`+10% to +14%`**. On Blackwell (`sm_120a`, RTX 50 series), barrier-free warp scheduling further reduces locked-clock dynamic core power alongside built-in `810 MHz` memory-lock sweet-spot presets (`balanced` / `turbo`).
* **Native Diskless PXE / NFS Farm & Netcafe Fleet Support (Linux + Windows)**:
  * **Linux Diskless Rigs**: Added `--tune-profile-url` (`XENITH_TUNE_PROFILE_URL`) for automatic per-machine HTTP/HTTPS autotune curve pull and push keyed by `{mac}`, `{mac_hex}`, `{hostname}`, or `{worker}`, `--tune-model-fallback` same-model conservative warm-start (`-30 MHz` core-offset guardband), `--export-oc-config` one-command mother-image OC template export, and read-only NFS / `root_squash` shared cache compatibility.
  * **Windows Diskless Netcafes (`POWCOINS Desktop 2.3.4` & `xenith.exe`)**: Automatically seeds from read-only game-disk mother templates (`diskless.config.json`, `portable_data\config.json`, or `<app_dir>\config.json`) whenever the local C-drive resets on reboot (zero write-permission errors, cross-machine SID tolerant in diskless mode), expands `{HOST}`, `{MAC}`, `{MAC_HEX}`, and `%COMPUTERNAME%` worker templates dynamically, and matches `gpuTuning` profiles by GPU model name (`RTX 3060`, `RTX 4060 Ti`, `RTX 4090`, `RTX 5080`, etc.).
* **Custom Stratum Proxy `wallet.worker` Pass-Through & Primary Failback Parity**: Preserves full `wallet.worker` login formatting (`--pool-format auto|kryptex|split|v1`) across custom TCP/TLS Stratum proxies and secondary-to-primary pool failback probes.
* **Hashrate-Priority Auto-Tune Mode (`--hashrate-priority` / `--tune-mode max`) & Windows `~6s` Live-Streaming V3 Benchmark**:
  * **Hashrate-Priority Mode (Linux + Windows + Web Generator)**: Added `--hashrate-priority` (`--tune-mode max` / `--scan-objective hashrate` / Docker `TUNE_MODE=max`) and Windows `OC Auto-Tune` **Max Hashrate / Net Profit / Efficiency** instant re-ranking, prioritizing maximum stable throughput within your thermal target (`tempTargetC`) alongside full-TDP `turbo` kernel scheduling.
  * **Windows Instant Pearl V3 Quick Benchmark & Linux-Parity Auto-Tune**: Upgraded Windows Quick Benchmark to run the full production Pearl V3 `compact-b8a3` 2-stream pipeline in **`~6 seconds`** with real-time hashrate & active NVML wattage streaming (first live reading in `~3.6s`), and aligned Windows presets (`Eco` / `Balanced` / `Max`) and `OC Auto-Tune` with Linux `--auto-tune` uncapped V/F boost (removing legacy `1470–1890 MHz` core clock ceilings on RTX 40/50 GPUs).
* **Windows `zstd` Share Verification, Live Compute-Cap Throttling & `45s` Cold-Start Resilience**: Validates `zstd`-compressed Pearl share proofs in-process (fixing `zstd` pool submissions such as Peryn out of the box), wires live `--compute-quota` (`10..100%`) background slider wattage throttling without restarting, and extends the first-run cold-start handshake timeout to `45s`.
* **34 GPU PoW Coins, Co-Mining (`--co-coin`) & Lowest `0.5%` PRL Fee**: **0.5%** developer fee on Pearl (`PRL`) and **2.0%** on supported altcoins, built-in offline 12-word recovery phrase `prl1p...` wallet generator, and 100% lossless upgrades for existing configs.

### 2. Objective Real-GPU Pearl (`PRL`) Benchmarks (`v2.3.4`, Net After `0.5%` Fee)

Measured on dedicated bare-metal/KVM GPUs connected to live public Pearl pools (steady-state mean, `0` rejected shares; dense Tensor Core physical ceiling = `1.024 TH/GHz/SM`):

| GPU Model | Profile | Gross (`TH/s`) | Net After `0.5%` Fee (`TH/s`) | Board Power (`W`) | Net Efficiency (`GH/W`) | Dense Ceiling Utilization & Uplift vs `v2.3.3` |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| **RTX 4090** (`sm_89`) | `810 MHz` Sweet Spot (`360W` PL) | `347.5` | **`345.8 TH/s`** | `359 W` | **`962.8 GH/W` (`0.963 TH/W`)** | **`99.3%` physical ceiling** (`+9.5%` net) |
| **RTX 4090** (`sm_89`) | Core OC Turbo (`810 MHz` VRAM, `+250` Core) | `371.7` | **`369.9 TH/s`** | `458 W` | `808.0 GH/W` | **`+34.7 TH/s` (`+10.3%` net)**; Stock `449W`: **`340.4 TH/s`** net (`+12.9%` IPC) |
| **RTX 4060 Ti** (`sm_89`) | Stock / `810 MHz` Sweet Spot / Turbo | `97.1` / `101.8` / `104.8` | **`96.6` / `101.3` / `104.3 TH/s`** | `159` / `132` / `157 W` | **`769.4 GH/W`** (Sweet Spot) | **`98.9%` physical ceiling** (**`+13.2%` net** at stock) |
| **RTX 3060 12GB** (`sm_86`) | Stock / `810 MHz` Sweet Spot / Turbo | `50.5` / `54.7` / `56.6` | **`50.3` / `54.4` / `56.3 TH/s`** | `169` / `136` / `166 W` | **`400.9 GH/W`** (Sweet Spot) | **`99.6%` physical ceiling** (**`+12.2%` net / `+14.0%` IPC** at stock) |
| **RTX 5080** (`sm_120a`) | `810 MHz` Sweet Spot (`288W`) / Turbo | `243.5` / `262.9` | **`242.3` / `261.6 TH/s`** | `288` / `359 W` | **`841.4 GH/W`** (Sweet Spot) | **`99.3%` physical ceiling**, `-2.0W..-3.2W` lower locked-clock power |

---

## 中文发布说明 (`v2.3.4`)

### 1. 核心升级与 30 / 40 系低功耗 Bug 修复说明

* **修复 RTX 30 / 40 系内核管线调度 Bug（池端净算力直接提升 `+10% ~ +14%`）& 50 系动态功耗再降**：定位并修复了此前版本在 RTX 30 系（Ampere `sm_86`）与 RTX 40 系（Ada `sm_89`）上的一个 CUDA 内核管线调度 Bug。此前版本中，正是由于该管线调度缺陷导致 30 / 40 系显卡 Tensor Core 未能吃满算力、整卡运行功耗明显偏低，**并非 Xenith 原生底层引擎架构的问题**。修复后显卡恢复正常满载算力释放，单频计算效率直达硬件稠密 Tensor Core 物理极限的 **`98.9%–99.6%`**，30 / 40 系池端到手净算力大幅提升 **`10%–14%`**；同时 RTX 50 系（Blackwell `sm_120a`）在同锁频下的动态核心功耗进一步下降，配合内置 `810 MHz` 显存锁频甜点预设（`balanced` / `turbo`）整卡能效比全面跃升。
* **无盘矿场（PXE / NFS）与无盘网吧机群双端原生支持**：
  * **Linux 无盘机群**：新增 `--tune-profile-url`（或环境变量 `XENITH_TUNE_PROFILE_URL`），支持按网卡 `{mac}`、`{mac_hex}`、`{hostname}`、`{worker}` 通过内网 HTTP/HTTPS 自动拉取与回传每张显卡的标定甜点曲线（无盘重启免重测）；支持 `--tune-model-fallback` 同型号 `-30 MHz` 安全余量快速热启动、`--export-oc-config` 一键导出同型号通用母盘超频模板，并完整兼容只读 NFS / `root_squash` 共享缓存目录。
  * **Windows 无盘网吧与机房（`POWCOINS Desktop 2.3.4` & `xenith.exe`）**：支持在只读游戏盘放置母版配置（`diskless.config.json`、`portable_data\config.json` 或程序同级 `config.json`），客户机重启还原 C 盘后自动载入收款地址与调优模板（零写入权限报错、自动兼容跨机器 SID）；矿工名原生支持 `{HOST}`、`{MAC}`、`{MAC_HEX}`、`%COMPUTERNAME%` 按机号动态展开，超频配置支持按显卡型号名（如 `RTX 3060`、`RTX 4060 Ti`、`RTX 4090`、`RTX 5080`）自动匹配。
* **自建中转代理 `wallet.worker` 完整透传与主池平滑回切**：新增 `--pool-format auto|kryptex|split|v1`，自建 TCP/TLS 中转代理完整保留 `钱包.矿工名` 后缀，主池恢复时协议探测与回切零掉线。
* **「算力优先」自动寻优模式（`--hashrate-priority` / `--tune-mode max`）& Windows `6 秒`实时算力测试与 Linux 同源自动寻优**：
  * **全平台「算力优先」模式**：Linux / HiveOS / Docker（`TUNE_MODE=max`）与官网命令生成器新增 `--hashrate-priority`（`--tune-mode max`），Windows 桌面端 `OC 自动寻优` 新增 **算力优先 / 净收益优先 / 能效优先** 三目标秒切重排，在安全温控上限内直接锁定满血最高稳定算力点。
  * **Windows 秒级 V3 算力测试与 Linux 同源释放 Boost**：Windows 桌面端「快速算力测试」升级为完整生产级 Pearl V3 `compact-b8a3` 双流管线（**`~6 秒`测完、`~3.6 秒`即实时跳动算力与真实满载功耗**），并全面对齐 Linux `--auto-tune` 不锁死核心 Boost 频率的功耗/核心偏移实测逻辑（彻底移除旧版 `1470–1890 MHz` 锁频上限对 RTX 40/50 系算力的压制）。
* **Windows 版压缩矿池直通与实时功耗滑块修复**：内置 `zstd` 份额解压校验（彻底解决直连 Peryn 等压缩池交份额报错），拖动后台算力上限滑块无需重启即可实时降功耗降温，首次解压冷启动握手等待延长至 `45 秒`。
* **34 种显卡币种与 `0.5%` 全网最低 PRL 费率**：Pearl（`PRL`）维持 **0.5%** 开发者费率（其余支持小币种 2.0%），内置离线 12 词助记词钱包生成，旧版直接升级 100% 无损保留本地配置。

### 2. RTX 30 / 40 / 50 系真卡连接真实矿池客观实测成绩（扣除 `0.5%` 费率后净算力）

以下数据均在直通物理真卡连接公共矿池稳态实测（`0` 拒绝份额，每组 SM 稠密物理极限 `1.024 TH/GHz/SM`）：

| 显卡型号 | 测试档位 | 毛算力 (`TH/s`) | 扣 `0.5%` 费后净算力 (`TH/s`) | 实测功耗 (`W`) | 到手净能效 (`GH/W`) | 物理极限达成率与相比 `v2.3.3` 提升 |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| **RTX 4090** (`sm_89`) | `810 MHz` 锁显存甜点档 (`360W` 功耗墙) | `347.5` | **`345.8 TH/s`** | `359 W` | **`962.8 GH/W` (`0.963 TH/W`)** | **`99.3%` 物理稠密极限**（净算力 `+9.5%`） |
| **RTX 4090** (`sm_89`) | 核心超频满血档 (`810 MHz` 显存, `+250` 核心) | `371.7` | **`369.9 TH/s`** | `458 W` | `808.0 GH/W` | **单卡净增 `+34.7 TH/s` (`+10.3%`)**；默认档 `449W` 净 **`340.4 TH/s`** (`+12.9%` IPC) |
| **RTX 4060 Ti** (`sm_89`) | 默认档 / `810 MHz` 甜点档 / 超频档 | `97.1` / `101.8` / `104.8` | **`96.6` / `101.3` / `104.3 TH/s`** | `159` / `132` / `157 W` | **`769.4 GH/W`** (甜点档) | **`98.9%` 物理稠密极限**（默认档净算力 **`+13.2%`**） |
| **RTX 3060 12GB** (`sm_86`) | 默认档 / `810 MHz` 甜点档 / 超频档 | `50.5` / `54.7` / `56.6` | **`50.3` / `54.4` / `56.3 TH/s`** | `169` / `136` / `166 W` | **`400.9 GH/W`** (甜点档) | **`99.6%` 物理稠密极限**（默认档净算力 **`+12.2%` / 单频 IPC `+14.0%`**） |
| **RTX 5080** (`sm_120a`) | `810 MHz` 甜点档 (`288W`) / 超频档 | `243.5` / `262.9` | **`242.3` / `261.6 TH/s`** | `288` / `359 W` | **`841.4 GH/W`** (甜点档) | **`99.3%` 物理稠密极限**，同锁频动态功耗再降 `2.0W–3.2W` |

---

### Downloads / 下载地址

| Platform | Package / Image | Size | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-2.3.4-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/xenith-2.3.4-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/xenith-2.3.4-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 44.5 MiB<br>1010.9 KiB | `63c79a795fe3cde2c21b1c4e551e68b9130a927fa8b3d9d984bbba4422e32287`<br>`b15080ae66c35bc4093a15fa61a8aa57a3ec42a17f6e88af5c1af5ea89425bbd` |
| **HiveOS**<br>Custom Miner | [`xenith-2.3.4.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/xenith-2.3.4.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/xenith-2.3.4.tar.gz.sha256) | 49.8 MiB | `03777f029a20e8d7779d9ebab10a941fb7c6537c6820303d3d7c1aa447969329` |
| **Windows 10 / 11 (`x64`)**<br>POWCOINS Desktop 2.3.4 | [`POWCOINS-Desktop-2.3.4-win64-setup.exe`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/POWCOINS-Desktop-2.3.4-win64-setup.exe) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/POWCOINS-Desktop-2.3.4-win64-setup.exe.sha256)<br>Portable ZIP: [`POWCOINS-Desktop-2.3.4-win64-clean.zip`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/POWCOINS-Desktop-2.3.4-win64-clean.zip) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/POWCOINS-Desktop-2.3.4-win64-clean.zip.sha256) | 196.9 MiB<br>203.3 MiB | `046a55db62392634c7d092884f2763870cfd3ac171cc655eb11c4ebe6efab708`<br>`56452715dedb308cbf51b3fd93c5417d0142bd41d77d40696ea82f41c75b8ca1` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:2.3.4` · [Cloud Templates](https://github.com/AICoder-xx/xenith/tree/v2.3.4/docker/templates) | — | — |

[Web Configurator & Benchmarks](https://powcoins.ai/xenith) · Partner Pools: [K1Pool](https://k1pool.com/invite/7e95852fa3) · [Kryptex Pool](https://pool.kryptex.com/?ref=f2dbe7c4) · Docs: [English](https://github.com/AICoder-xx/xenith/blob/v2.3.4/README.md) · [简体中文](https://github.com/AICoder-xx/xenith/blob/v2.3.4/docs/README.zh-CN.md) · [繁體中文](https://github.com/AICoder-xx/xenith/blob/v2.3.4/docs/README.zh-TW.md) · [日本語](https://github.com/AICoder-xx/xenith/blob/v2.3.4/docs/README.ja.md) · [한국어](https://github.com/AICoder-xx/xenith/blob/v2.3.4/docs/README.ko.md) · [Full CLI Reference](https://github.com/AICoder-xx/xenith/blob/v2.3.4/docs/PARAMETERS.md)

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
# Optional GPU tuning: append --auto-tune (on diskless PXE rigs set XENITH_TUNE_PROFILE_URL=http://<server>/autotune/{mac}.json)
```

**HiveOS Custom Miner:**

- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4.tar.gz`
- **Hash algorithm**: `pearlhash` · **Template**: `%WAL%.%WORKER_NAME%` · **Extra args**: *(leave blank to use HiveOS Flight Sheet OC, or add optional `--auto-tune` / custom flags)*

**Docker & Cloud GPUs:**

```bash
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='tls://singapore.pool.peryn.ai:3443' \
  ghcr.io/aicoder-xx/xenith:2.3.4
```
