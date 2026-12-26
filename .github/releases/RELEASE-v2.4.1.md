Multi-coin GPU miner (**38 PoW GPU coins**, including **Pearl `PRL` / `pearlhash`**, **Tenrai `TRAI`**, **QUBIQOIN `QBQ`**, **PowMachina `POWM`**, **Bitcoin III `BC3`**, and **Nember `NEMB`**) for **Linux**, **HiveOS**, **Docker**, and **Windows 10 / 11 (`POWCOINS Desktop 2.4.1`)** with NVIDIA CUDA plus cross-vendor AMD Radeon (HIP / OpenCL) and Intel Arc (OpenCL) backends.

---

## English Release Notes (`v2.4.1` Hotfix & Stability Release)

### 1. Critical Hotfix & Highlights

* **Critical Linux & HiveOS Startup Hotfix (Upgrade Recommended for All `v2.4.0` Rigs)**:
  * Fixed a `v2.4.0` Linux / HiveOS packaging regression where the bundled Python runtime stripped stdlib `asyncio`, causing immediate `ModuleNotFoundError: No module named 'asyncio'` on startup.
  * Welded real packaged binary startup, LAN proxy (`asyncio`), and multi-coin `--dry-run` verification directly into both the build pipeline and release shell verification gates so broken runtime packaging can never ship again.
* **Multi-Coin Live Worker & Quantus Stability Hardening (`TRAI` / `QBQ` / `POWM` / `QNT`)**:
  * Resolved live-worker crashes, share accounting, and OOM edge cases on **Tenrai (`TRAI`)**, **QUBIQOIN (`QBQ`)**, and **PowMachina (`POWM`)** plus cross-module call signature checks.
  * Added **Quantus (`QNT`)** CUDA 12.3+ conditional graph gating and zero/malformed target & stale-job resilience (WildRig NG 1.0.16 parity).
  * Hardened the bundled LAN Stratum/TLS proxy with DNS-over-HTTPS (`DoH`) resolution and private-IP SSRF guards.
* **DNS-over-HTTPS (`DoH`), `pps:` / `+nock` Merged Pearl Wallets & Precision OC Guardrails**:
  * Wired `--doh auto|on` directly into regional latency ranking (`--region-rtt-rank`) and TCP pool failover to bypass ISP DNS blocking, with bracketed IPv6 literal support.
  * Added full `pps:` wallet prefix and merged `+nock` Pearl wallet parity across Stratum, daemon, LAN proxy, and Windows Desktop.
  * Added `--power-profile perf-watt` (desktop RTX 5090 `1800 MHz` core lock), Blackwell `405 -> 810 MHz` memory-clock fallback protection, `450 mV` live VCore floor, and exact `0 MHz` clock-offset reset readback verification.
* **Installer, Privacy Redaction & POWCOINS Desktop 2.4.1 Parity**:
  * Updated `install.sh` with full `v2.4` CLI flag parity (`--power-profile perf-watt`, `--doh`, `--cclk-mode`, `--dag-reset-mclock`, `--dual-factor`, `--vendor`, alert flags) and expanded alert/diagnostic Bech32m wallet redaction for all 38 coins.
  * Synced **POWCOINS Desktop 2.4.1 (`win64`)** with `pps:` / `+nock` validation, `perf-watt` profile, isolated DoH sessions, and 100% lossless in-place upgrades while keeping the lowest **0.5%** developer fee on Pearl (`PRL`) and **2.0%** on supported altcoins.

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

## 中文发布说明 (`v2.4.1` 紧急热修与稳定性加固版)

### 1. 紧急修复与核心更新

* **紧急修复 Linux / HiveOS 启动报错（所有 `v2.4.0` 矿机强烈建议立即升级）**：
  * 修复 `v2.4.0` Linux / HiveOS 打包环境误裁内置标准库 `asyncio`，导致矿机启动立即触发 `ModuleNotFoundError: No module named 'asyncio'` 的严重问题。
  * 已将打包态真机启动、局域网代理（`asyncio`）与多币种 `--dry-run` 全链路自检直接焊死进构建与发版商业壳门禁，杜绝同源缺陷再次流出。
* **Tenrai / QUBIQOIN / PowMachina 与 Quantus 实盘稳定性加固**：
  * 修复 **Tenrai（`TRAI`）**、**QUBIQOIN（`QBQ`）**、**PowMachina（`POWM`）** 三大新币种在实盘挖矿、份额回报与局域网代理下的多处异常退出与内存占用问题。
  * 新增 **Quantus（`QNT`）** 的 CUDA 12.3+ 条件图门控与畸形任务 / 陈旧作业容错（对齐 WildRig NG 1.0.16），并为局域网 Stratum/TLS 代理接入加密域名解析与 SSRF 内网防护。
* **抗劫持 DoH 解析、Pearl `pps:` / `+nock` 合并钱包与精准超频护栏**：
  * 全链路在区域延迟测速（`--region-rtt-rank`）与主备切池中接入 `--doh auto|on` 加密域名解析以绕过运营商 DNS 劫持，并完整兼容 IPv6 方括号地址。
  * 跨 Linux 矿工、代理与 Windows 桌面端完整支持 Pearl `pps:` 前缀与 `+nock` 合并挖矿钱包格式。
  * 新增 `--power-profile perf-watt`（桌面 RTX 5090 `1800 MHz` 高能效锁频档）、Blackwell `405 -> 810 MHz` 显存回退保护、`450 mV` 降压下限与超频复位精确 `0 MHz` 回读校验。
* **一键脚本、全 38 币种日志脱敏与 POWCOINS Desktop 2.4.1 同步对齐**：
  * `install.sh` 补齐全部 `v2.4` CLI 参数，告警与诊断日志全面覆盖全部 38 币种 Bech32m 钱包脱敏。
  * **POWCOINS Desktop 2.4.1（`win64`）** 同步升级 `pps:` / `+nock` 校验、`perf-watt` 档位与 DoH 会话隔离；Pearl（`PRL`）维持全网最低 **0.5%** 开发者费率（其余支持小币种 **2.0%**），全平台无损平滑升级保留既有配置。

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
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-2.4.1-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/xenith-2.4.1-linux-x86_64.tar.zst) · [Mirror](https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/xenith-2.4.1-linux-x86_64.tar.zst.sha256)<br>1-line installer: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/install.sh) · [Mirror](https://powcoins.ai/xenith/install.sh) | 56.2 MiB<br>1013.8 KiB | `0fffdc9b3f1555395d90b0e3954511c12fe3e6f76375961493f30e5f5dfdc19f`<br>`0a334c8a12f553a676027796586dc7f6c77cae3ed5fe2b8118e609ad1595ec89` |
| **HiveOS**<br>Custom Miner | [`xenith-2.4.1.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/xenith-2.4.1.tar.gz) · [Mirror](https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/xenith-2.4.1.tar.gz.sha256) | 62.5 MiB | `8b10929dba94af887ed708b51a57fefcfce7df9aaaabc84daf4d91ac49e98009` |
| **Windows 10 / 11 (`x64`)**<br>POWCOINS Desktop 2.4.1 | [`POWCOINS-Desktop-2.4.1-win64-setup.exe`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/POWCOINS-Desktop-2.4.1-win64-setup.exe) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/POWCOINS-Desktop-2.4.1-win64-setup.exe.sha256)<br>Portable ZIP: [`POWCOINS-Desktop-2.4.1-win64-clean.zip`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/POWCOINS-Desktop-2.4.1-win64-clean.zip) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/POWCOINS-Desktop-2.4.1-win64-clean.zip.sha256) | 239.9 MiB<br>247.2 MiB | `5daf63537e0958873db48683f4ff12b5c6f9d44ad68b07cbea77aa2abe61d347`<br>`2fb50154ba90c00f4afb304a063368ca5ccc3c083d51a53e03fff886b1e69e5e` |
| **Docker & Cloud GPUs**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:2.4.1` · [Cloud Templates](https://github.com/AICoder-xx/xenith/tree/v2.4.1/docker/templates) | — | — |

[Web Configurator & Benchmarks](https://powcoins.ai/xenith) · Partner Pools: [K1Pool](https://k1pool.com/invite/7e95852fa3) · [Kryptex Pool](https://pool.kryptex.com/?ref=f2dbe7c4) · Docs: [English](https://github.com/AICoder-xx/xenith/blob/v2.4.1/README.md) · [简体中文](https://github.com/AICoder-xx/xenith/blob/v2.4.1/docs/README.zh-CN.md) · [繁體中文](https://github.com/AICoder-xx/xenith/blob/v2.4.1/docs/README.zh-TW.md) · [日本語](https://github.com/AICoder-xx/xenith/blob/v2.4.1/docs/README.ja.md) · [한국어](https://github.com/AICoder-xx/xenith/blob/v2.4.1/docs/README.ko.md) · [Full CLI Reference](https://github.com/AICoder-xx/xenith/blob/v2.4.1/docs/PARAMETERS.md)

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

- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1.tar.gz`
- **Hash algorithm**: `pearlhash` · **Template**: `%WAL%.%WORKER_NAME%` · **Extra args**: *(leave blank to use HiveOS Flight Sheet OC, or add optional `--auto-tune` / custom flags)*

**Docker & Cloud GPUs:**

```bash
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  ghcr.io/aicoder-xx/xenith:2.4.1
```
